-- [ts]: tutorial_book.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArrayFindIndex = ____lualib.__TS__ArrayFindIndex -- 1
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew -- 1
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush -- 1
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 18
local Color = ____Dora.Color -- 18
local Rect = ____Dora.Rect -- 18
local Vec2 = ____Dora.Vec2 -- 18
local ____theme = require("Script.watch.fe.theme") -- 20
local PALETTE = ____theme.PALETTE -- 21
local drawDiamond = ____theme.drawDiamond -- 23
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 24
local drawHairline = ____theme.drawHairline -- 25
local drawSilkKeycap = ____theme.drawSilkKeycap -- 26
local fillRadialGlow = ____theme.fillRadialGlow -- 27
local toColor = ____theme.toColor -- 28
local ____reload_glyph = require("Script.watch.fe.ui.reload_glyph") -- 30
local drawReloadPatternGlyph = ____reload_glyph.drawReloadPatternGlyph -- 30
local ____target = require("Script.watch.target") -- 32
local getActiveTarget = ____target.getActiveTarget -- 32
____exports.TUTORIAL_BOOK_PAGES = {{id = "controls", shortTitle = "一 按键", fullTitle = "按键速查 · 点击或悬停看动作"}, {id = "basics", shortTitle = "二 走位", fullTitle = "切道绕路与看懂路标"}, {id = "combat", shortTitle = "三 周戍", fullTitle = "挡枪、反击与照看小满"}, {id = "stealth", shortTitle = "四 小满", fullTitle = "轻步钻桌与丢瓶引怪"}} -- 63
local ACTION_SPECS = { -- 77
	{id = "move", title = "移动与切道", shortNote = "左右赶路 · 上下绕障", accent = PALETTE.cyanCore}, -- 78
	{id = "cover", title = "贴掩体 / 轻步", shortNote = "周戍挡枪 · 小满放轻步", accent = PALETTE.emerald}, -- 79
	{id = "fire", title = "射击 / 丢瓶", shortNote = "瞄准击敌 · 投瓶声诱", accent = PALETTE.rouge}, -- 80
	{id = "interact", title = "交互 / 安抚", shortNote = "推车拾瓶 · 连按安抚", accent = PALETTE.amberCore}, -- 81
	{id = "jump", title = "翻滚 / 跳跃", shortNote = "翻滚躲红线 · 翻越矮台", accent = PALETTE.cyan}, -- 82
	{id = "crouch", title = "蹲下钻低处", shortNote = "小满静音钻桌底矮洞", accent = PALETTE.emerald} -- 83
} -- 83
local RELOAD_DEMO_PATHS = {{shortTag = "铃·震晕", title = "过铃纹 → 震慑周围敌兵", col = PALETTE.cyanCore, cells = { -- 98
	0, -- 99
	3, -- 99
	4, -- 99
	5, -- 99
	8 -- 99
}}, {shortTag = "灯·穿墙", title = "过灯纹 → 穿透掩体破障", col = PALETTE.amberCore, cells = { -- 99
	0, -- 100
	1, -- 100
	2, -- 100
	5, -- 100
	8 -- 100
}}, {shortTag = "推·击退", title = "绕边缘 → 强力击退破阵", col = PALETTE.rouge, cells = { -- 100
	0, -- 101
	3, -- 101
	6, -- 101
	7, -- 101
	8 -- 101
}}} -- 101
local function hitRectIndex(boxes, ptr, inside) -- 104
	if not inside then -- 104
		return -1 -- 105
	end -- 105
	local i = 0 -- 106
	do -- 106
		i = 0 -- 107
		while i < #boxes do -- 107
			if boxes[i + 1]:containsPoint(ptr) then -- 107
				return i -- 108
			end -- 108
			i = i + 1 -- 107
		end -- 107
	end -- 107
	return -1 -- 110
end -- 104
local function drawKeyBox(bgDraw, borderDraw, texts, x, y, w, h, label, accent, active) -- 113
	local bg = active and Color(34, 46, 64, 240) or Color(16, 20, 30, 224) -- 125
	bgDraw:drawRect( -- 126
		Rect(x, y, w, h), -- 126
		bg -- 126
	) -- 126
	borderDraw:drawRect( -- 127
		Rect(x, y, w, h), -- 128
		Color(0, 0, 0, 0), -- 129
		active and 1.8 or 0.9, -- 130
		toColor(accent, active and 250 or 155) -- 131
	) -- 131
	texts:put( -- 133
		"xs", -- 134
		label, -- 135
		x + w * 0.5, -- 136
		y + h * 0.5, -- 137
		toColor(active and PALETTE.textBright or PALETTE.textMid), -- 138
		0.5, -- 139
		0.5, -- 140
		"Center", -- 141
		0, -- 142
		active and 1 or 0.92, -- 143
		0.08 -- 144
	) -- 144
end -- 113
local function drawArrowSegment(draw, x0, y0, x1, y1, col, width) -- 148
	if width == nil then -- 148
		width = 1.6 -- 155
	end -- 155
	draw:drawSegment( -- 157
		Vec2(x0, y0), -- 157
		Vec2(x1, y1), -- 157
		width, -- 157
		col -- 157
	) -- 157
	local dx = x1 - x0 -- 158
	local dy = y1 - y0 -- 159
	local len = math.sqrt(dx * dx + dy * dy) -- 160
	if len < 4 then -- 160
		return -- 161
	end -- 161
	local ux = dx / len -- 162
	local uy = dy / len -- 163
	local px = -uy -- 164
	local py = ux -- 165
	local head = 7 -- 166
	draw:drawPolygon( -- 167
		{ -- 167
			Vec2(x1, y1), -- 168
			Vec2(x1 - ux * head + px * 4.5, y1 - uy * head + py * 4.5), -- 169
			Vec2(x1 - ux * head - px * 4.5, y1 - uy * head - py * 4.5) -- 170
		}, -- 170
		col -- 171
	) -- 171
end -- 148
--- 细锐单边空心环（直接填充极薄环带且 borderWidth=0，避免 Dora drawRing 双边加粗成厚圈）
local function drawThinRing(draw, center, radius, thickness, col) -- 175
	local inner = math.max(0.5, radius - thickness * 0.5) -- 182
	local outer = radius + thickness * 0.5 -- 183
	draw:drawRing( -- 184
		center, -- 184
		inner, -- 184
		outer, -- 184
		col, -- 184
		0 -- 184
	) -- 184
end -- 175
--- 矢量绿色对勾（零缺字风险，清晰醒目）
local function drawCheckMark(draw, cx, cy, r, col) -- 188
	draw:drawSegment( -- 189
		Vec2(cx - r * 0.85, cy - r * 0.05), -- 189
		Vec2(cx - r * 0.18, cy - r * 0.72), -- 189
		2.4, -- 189
		col -- 189
	) -- 189
	draw:drawSegment( -- 190
		Vec2(cx - r * 0.18, cy - r * 0.72), -- 190
		Vec2(cx + r * 0.92, cy + r * 0.72), -- 190
		2.4, -- 190
		col -- 190
	) -- 190
end -- 188
--- 矢量朱砂叉号（零缺字风险）
local function drawCrossMark(draw, cx, cy, r, col) -- 194
	draw:drawSegment( -- 195
		Vec2(cx - r * 0.72, cy - r * 0.72), -- 195
		Vec2(cx + r * 0.72, cy + r * 0.72), -- 195
		2.3, -- 195
		col -- 195
	) -- 195
	draw:drawSegment( -- 196
		Vec2(cx - r * 0.72, cy + r * 0.72), -- 196
		Vec2(cx + r * 0.72, cy - r * 0.72), -- 196
		2.3, -- 196
		col -- 196
	) -- 196
end -- 194
--- 绘制带图标的对/错小徽章
local function drawVerdictBadge(uiDraw, uiInkDraw, texts, x, y, w, h, ok, label, alpha) -- 200
	if alpha == nil then -- 200
		alpha = 1 -- 210
	end -- 210
	local col = ok and PALETTE.emerald or PALETTE.rouge -- 212
	local bg = ok and Color( -- 213
		18, -- 213
		34, -- 213
		28, -- 213
		math.floor(225 * alpha + 0.5) -- 213
	) or Color( -- 213
		42, -- 213
		18, -- 213
		22, -- 213
		math.floor(228 * alpha + 0.5) -- 213
	) -- 213
	uiDraw:drawRect( -- 214
		Rect(x, y, w, h), -- 214
		bg -- 214
	) -- 214
	uiInkDraw:drawRect( -- 215
		Rect(x, y, w, h), -- 215
		Color(0, 0, 0, 0), -- 215
		1.2, -- 215
		toColor( -- 215
			col, -- 215
			math.floor(235 * alpha + 0.5) -- 215
		) -- 215
	) -- 215
	if ok then -- 215
		drawCheckMark( -- 217
			uiInkDraw, -- 217
			x + 15, -- 217
			y + h * 0.5, -- 217
			6.5, -- 217
			toColor( -- 217
				col, -- 217
				math.floor(248 * alpha + 0.5) -- 217
			) -- 217
		) -- 217
	else -- 217
		drawCrossMark( -- 219
			uiInkDraw, -- 219
			x + 15, -- 219
			y + h * 0.5, -- 219
			6, -- 219
			toColor( -- 219
				col, -- 219
				math.floor(248 * alpha + 0.5) -- 219
			) -- 219
		) -- 219
	end -- 219
	texts:put( -- 221
		"xs", -- 221
		label, -- 221
		x + 28, -- 221
		y + h * 0.5, -- 221
		toColor( -- 221
			ok and PALETTE.textBright or PALETTE.crimsonCore, -- 221
			math.floor(248 * alpha + 0.5) -- 221
		), -- 221
		0, -- 221
		0.5, -- 221
		"Left", -- 221
		0.4, -- 221
		0.96, -- 221
		0.08 -- 221
	) -- 221
end -- 200
--- 明代《武备志》木刻墨线小人（取代旧 2D 像素贴片，用于图解动态演练）
local function drawInkTacticalFigure(bgDraw, inkDraw, x, y, h, role, pose, facing, alpha, stepPhase) -- 225
	if pose == nil then -- 225
		pose = "idle" -- 232
	end -- 232
	if facing == nil then -- 232
		facing = 1 -- 233
	end -- 233
	if alpha == nil then -- 233
		alpha = 1 -- 234
	end -- 234
	if stepPhase == nil then -- 234
		stepPhase = 0 -- 235
	end -- 235
	local a = math.floor(240 * math.max( -- 237
		0.15, -- 237
		math.min(1, alpha) -- 237
	) + 0.5) -- 237
	local accent = role == "zhoushu" and PALETTE.cyanCore or (role == "xiaoman" and PALETTE.amberCore or (role == "scavenger" and PALETTE.amber or PALETTE.rouge)) -- 238
	local fillCol = role == "zhoushu" and Color( -- 245
		24, -- 246
		38, -- 246
		52, -- 246
		math.floor(220 * alpha + 0.5) -- 246
	) or (role == "xiaoman" and Color( -- 246
		42, -- 248
		30, -- 248
		26, -- 248
		math.floor(220 * alpha + 0.5) -- 248
	) or Color( -- 248
		34, -- 249
		22, -- 249
		26, -- 249
		math.floor(220 * alpha + 0.5) -- 249
	)) -- 249
	local lineCol = toColor(pose == "hit" and PALETTE.rouge or accent, a) -- 250
	local f = facing >= 0 and 1 or -1 -- 251
	if pose == "down" then -- 251
		bgDraw:drawRect( -- 254
			Rect(x - h * 0.42, y + 3, h * 0.84, h * 0.18), -- 254
			fillCol -- 254
		) -- 254
		inkDraw:drawRect( -- 255
			Rect(x - h * 0.42, y + 3, h * 0.84, h * 0.18), -- 255
			Color(0, 0, 0, 0), -- 255
			1.3, -- 255
			lineCol -- 255
		) -- 255
		inkDraw:drawDot( -- 256
			Vec2(x + f * h * 0.34, y + h * 0.15), -- 256
			h * 0.1, -- 256
			lineCol -- 256
		) -- 256
		return -- 257
	end -- 257
	if pose == "roll" then -- 257
		bgDraw:drawDot( -- 260
			Vec2(x, y + h * 0.28), -- 260
			h * 0.24, -- 260
			fillCol -- 260
		) -- 260
		drawThinRing( -- 261
			inkDraw, -- 261
			Vec2(x, y + h * 0.28), -- 261
			h * 0.24, -- 261
			1.8, -- 261
			lineCol -- 261
		) -- 261
		inkDraw:drawArc( -- 262
			Vec2(x, y + h * 0.28), -- 262
			h * 0.32, -- 262
			-40, -- 262
			120, -- 262
			1.4, -- 262
			toColor( -- 262
				PALETTE.cyanCore, -- 262
				math.floor(180 * alpha + 0.5) -- 262
			) -- 262
		) -- 262
		return -- 263
	end -- 263
	local crouchScale = (pose == "crouch" or pose == "cover" or pose == "fear") and 0.68 or 1 -- 266
	local hh = h * crouchScale -- 267
	local bodyW = h * (role == "xiaoman" and 0.28 or 0.3) -- 268
	local headR = h * (role == "xiaoman" and 0.125 or 0.115) -- 269
	local hipY = y + hh * 0.34 -- 270
	local shY = y + hh * 0.72 -- 271
	local headY = y + hh * 0.88 -- 272
	local stride = (pose == "run" or pose == "push") and math.sin(stepPhase * math.pi * 2) * h * 0.14 or h * 0.08 -- 273
	inkDraw:drawSegment( -- 276
		Vec2(x - bodyW * 0.2, hipY), -- 276
		Vec2(x - stride, y + 2), -- 276
		2.1, -- 276
		lineCol -- 276
	) -- 276
	inkDraw:drawSegment( -- 277
		Vec2(x + bodyW * 0.2, hipY), -- 277
		Vec2(x + stride, y + 2), -- 277
		2.1, -- 277
		lineCol -- 277
	) -- 277
	bgDraw:drawPolygon( -- 279
		{ -- 279
			Vec2(x - bodyW * 0.52, hipY - hh * 0.06), -- 280
			Vec2(x + bodyW * 0.52, hipY - hh * 0.06), -- 281
			Vec2(x + bodyW * 0.42, shY), -- 282
			Vec2(x - bodyW * 0.42, shY) -- 283
		}, -- 283
		fillCol -- 284
	) -- 284
	inkDraw:drawSegment( -- 285
		Vec2(x - bodyW * 0.48, hipY - hh * 0.04), -- 285
		Vec2(x - bodyW * 0.4, shY), -- 285
		1.5, -- 285
		lineCol -- 285
	) -- 285
	inkDraw:drawSegment( -- 286
		Vec2(x + bodyW * 0.48, hipY - hh * 0.04), -- 286
		Vec2(x + bodyW * 0.4, shY), -- 286
		1.5, -- 286
		lineCol -- 286
	) -- 286
	inkDraw:drawSegment( -- 287
		Vec2(x - bodyW * 0.42, shY), -- 287
		Vec2(x + bodyW * 0.42, shY), -- 287
		1.5, -- 287
		lineCol -- 287
	) -- 287
	if role == "xiaoman" then -- 287
		bgDraw:drawRect( -- 290
			Rect(x - f * bodyW * 0.56 - 4, hipY + hh * 0.06, 8, 9), -- 290
			toColor(PALETTE.rouge, a) -- 290
		) -- 290
	end -- 290
	bgDraw:drawDot( -- 293
		Vec2(x, headY), -- 293
		headR, -- 293
		fillCol -- 293
	) -- 293
	drawThinRing( -- 294
		inkDraw, -- 294
		Vec2(x, headY), -- 294
		headR, -- 294
		1.5, -- 294
		lineCol -- 294
	) -- 294
	if role == "enemy" then -- 294
		inkDraw:drawSegment( -- 296
			Vec2(x - headR * 1.45, headY + headR * 0.45), -- 296
			Vec2(x + headR * 1.45, headY + headR * 0.45), -- 296
			1.8, -- 296
			lineCol -- 296
		) -- 296
	end -- 296
	if pose == "fire" then -- 296
		inkDraw:drawSegment( -- 300
			Vec2(x + f * bodyW * 0.2, shY - 2), -- 300
			Vec2(x + f * h * 0.56, shY + 1), -- 300
			2.4, -- 300
			toColor(PALETTE.amberCore, a) -- 300
		) -- 300
	elseif pose == "push" or pose == "knock" then -- 300
		inkDraw:drawSegment( -- 302
			Vec2(x + f * bodyW * 0.25, shY - 2), -- 302
			Vec2(x + f * h * 0.36, shY - 4), -- 302
			2, -- 302
			lineCol -- 302
		) -- 302
	elseif role == "scavenger" then -- 302
		inkDraw:drawSegment( -- 304
			Vec2(x + f * bodyW * 0.3, shY - 3), -- 304
			Vec2(x + f * h * 0.32, shY - 10), -- 304
			1.6, -- 304
			lineCol -- 304
		) -- 304
		inkDraw:drawDot( -- 305
			Vec2(x + f * h * 0.32, shY - 15), -- 305
			4.2, -- 305
			toColor(PALETTE.amberCore, a) -- 305
		) -- 305
	end -- 305
end -- 225
--- 明代木刻道具图解（石掩体、木栏、红布车、长木桌、瓶架、铁盆）
local function drawInkTacticalProp(bgDraw, inkDraw, x, y, w, h, kind) -- 310
	if kind == "stone" or kind == "wood" then -- 310
		local col = kind == "stone" and Color(48, 56, 68, 232) or Color(66, 46, 30, 232) -- 320
		local bd = kind == "stone" and PALETTE.silkLine or PALETTE.amber -- 321
		bgDraw:drawRect( -- 322
			Rect(x - w * 0.5, y, w, h), -- 322
			col -- 322
		) -- 322
		inkDraw:drawRect( -- 323
			Rect(x - w * 0.5, y, w, h), -- 323
			Color(0, 0, 0, 0), -- 323
			1.4, -- 323
			toColor(bd, 215) -- 323
		) -- 323
		inkDraw:drawSegment( -- 324
			Vec2(x - w * 0.42, y + h * 0.5), -- 324
			Vec2(x + w * 0.42, y + h * 0.5), -- 324
			0.9, -- 324
			toColor(bd, 125) -- 324
		) -- 324
	elseif kind == "cart" then -- 324
		bgDraw:drawRect( -- 326
			Rect(x - w * 0.45, y + h * 0.24, w * 0.9, h * 0.52), -- 326
			Color(62, 42, 28, 230) -- 326
		) -- 326
		bgDraw:drawPolygon( -- 327
			{ -- 327
				Vec2(x - w * 0.42, y + h * 0.72), -- 328
				Vec2(x + w * 0.42, y + h * 0.72), -- 329
				Vec2(x + w * 0.34, y + h * 1.02), -- 330
				Vec2(x - w * 0.32, y + h * 0.98) -- 331
			}, -- 331
			toColor(PALETTE.rouge, 232) -- 332
		) -- 332
		inkDraw:drawRect( -- 333
			Rect(x - w * 0.45, y + h * 0.24, w * 0.9, h * 0.52), -- 333
			Color(0, 0, 0, 0), -- 333
			1.3, -- 333
			toColor(PALETTE.amberCore, 220) -- 333
		) -- 333
		drawThinRing( -- 334
			inkDraw, -- 334
			Vec2(x - w * 0.24, y + h * 0.18), -- 334
			h * 0.18, -- 334
			1.8, -- 334
			toColor(PALETTE.silkLine, 225) -- 334
		) -- 334
		drawThinRing( -- 335
			inkDraw, -- 335
			Vec2(x + w * 0.24, y + h * 0.18), -- 335
			h * 0.18, -- 335
			1.8, -- 335
			toColor(PALETTE.silkLine, 225) -- 335
		) -- 335
	elseif kind == "table" then -- 335
		bgDraw:drawRect( -- 337
			Rect(x - w * 0.5, y + h * 0.76, w, h * 0.22), -- 337
			Color(64, 46, 32, 234) -- 337
		) -- 337
		inkDraw:drawRect( -- 338
			Rect(x - w * 0.5, y + h * 0.76, w, h * 0.22), -- 338
			Color(0, 0, 0, 0), -- 338
			1.3, -- 338
			toColor(PALETTE.amber, 215) -- 338
		) -- 338
		inkDraw:drawSegment( -- 339
			Vec2(x - w * 0.42, y), -- 339
			Vec2(x - w * 0.42, y + h * 0.76), -- 339
			2.6, -- 339
			toColor(PALETTE.amber, 205) -- 339
		) -- 339
		inkDraw:drawSegment( -- 340
			Vec2(x + w * 0.42, y), -- 340
			Vec2(x + w * 0.42, y + h * 0.76), -- 340
			2.6, -- 340
			toColor(PALETTE.amber, 205) -- 340
		) -- 340
	elseif kind == "rack" then -- 340
		bgDraw:drawRect( -- 342
			Rect(x - w * 0.4, y - h * 0.4, w * 0.8, h * 0.8), -- 342
			Color(46, 36, 28, 220) -- 342
		) -- 342
		inkDraw:drawRect( -- 343
			Rect(x - w * 0.4, y - h * 0.4, w * 0.8, h * 0.8), -- 343
			Color(0, 0, 0, 0), -- 343
			1.2, -- 343
			toColor(PALETTE.amberCore, 200) -- 343
		) -- 343
		inkDraw:drawDot( -- 344
			Vec2(x - 5, y), -- 344
			3.2, -- 344
			toColor(PALETTE.cyanCore, 220) -- 344
		) -- 344
		inkDraw:drawDot( -- 345
			Vec2(x + 5, y), -- 345
			3.2, -- 345
			toColor(PALETTE.cyanCore, 220) -- 345
		) -- 345
	elseif kind == "basin" or kind == "basin_tilt" then -- 345
		local tilt = kind == "basin_tilt" and 6 or 0 -- 347
		bgDraw:drawPolygon( -- 348
			{ -- 348
				Vec2(x - w * 0.44, y + tilt), -- 349
				Vec2(x + w * 0.44, y - tilt), -- 350
				Vec2(x + w * 0.34, y - h * 0.42 - tilt * 0.4), -- 351
				Vec2(x - w * 0.34, y - h * 0.42 + tilt * 0.4) -- 352
			}, -- 352
			Color(72, 76, 86, 232) -- 353
		) -- 353
		inkDraw:drawSegment( -- 354
			Vec2(x - w * 0.44, y + tilt), -- 354
			Vec2(x + w * 0.44, y - tilt), -- 354
			2, -- 354
			toColor(PALETTE.amberCore, 235) -- 354
		) -- 354
	elseif kind == "bottle" then -- 354
		bgDraw:drawDot( -- 356
			Vec2(x, y), -- 356
			5.5, -- 356
			toColor(PALETTE.cyanCore, 235) -- 356
		) -- 356
		inkDraw:drawSegment( -- 357
			Vec2(x, y + 3), -- 357
			Vec2(x + 3, y + 9), -- 357
			2.2, -- 357
			toColor(PALETTE.textBright, 240) -- 357
		) -- 357
	elseif kind == "soft" or kind == "brick" then -- 357
		local col = kind == "soft" and Color(48, 56, 42, 220) or Color(64, 68, 78, 226) -- 359
		bgDraw:drawRect( -- 360
			Rect(x - w * 0.5, y - h * 0.5, w, h), -- 360
			col -- 360
		) -- 360
		inkDraw:drawRect( -- 361
			Rect(x - w * 0.5, y - h * 0.5, w, h), -- 361
			Color(0, 0, 0, 0), -- 361
			0.9, -- 361
			toColor(kind == "soft" and PALETTE.emeraldDim or PALETTE.silkDim, 180) -- 361
		) -- 361
	end -- 361
end -- 310
--- 迷你浮空键帽标签（绘制在 uiInkDraw + texts 上）
local function drawFloatingKeyBadge(uiInkDraw, texts, cx, cy, label, accent, pulse) -- 366
	if pulse == nil then -- 366
		pulse = 1 -- 373
	end -- 373
	local w = math.max( -- 375
		36, -- 375
		math.min(118, #label * 11 + 18) -- 375
	) -- 375
	local h = 23 -- 376
	drawSilkKeycap( -- 377
		uiInkDraw, -- 377
		texts, -- 377
		cx - w * 0.5, -- 377
		cy - h * 0.5, -- 377
		w, -- 377
		h, -- 377
		label, -- 377
		accent, -- 377
		0.95, -- 377
		pulse > 0.55 -- 377
	) -- 377
end -- 366
local function drawLeaderCallout(uiInkDraw, texts, ax, ay, tx, ty, label, accent, align, active) -- 380
	local col = toColor(accent, active and 245 or 175) -- 392
	uiInkDraw:drawDot( -- 393
		Vec2(ax, ay), -- 393
		active and 3.2 or 2.2, -- 393
		col -- 393
	) -- 393
	uiInkDraw:drawSegment( -- 394
		Vec2(ax, ay), -- 394
		Vec2(tx, ty), -- 394
		active and 1.5 or 0.95, -- 394
		col -- 394
	) -- 394
	local anchorX = align == "Left" and 0 or (align == "Right" and 1 or 0.5) -- 395
	local ox = align == "Left" and 6 or (align == "Right" and -6 or 0) -- 396
	local oy = align == "Center" and (ty >= ay and 10 or -10) or 0 -- 397
	texts:put( -- 398
		"xs", -- 399
		label, -- 400
		tx + ox, -- 401
		ty + oy, -- 402
		toColor(active and PALETTE.textBright or accent, active and 255 or 225), -- 403
		anchorX, -- 404
		0.5, -- 405
		align, -- 406
		0.4, -- 407
		active and 1 or 0.9, -- 408
		0.08 -- 409
	) -- 409
end -- 380
--- 绘制通用 3×3 动态连线换弹盘（供局内轻示范卡与暂歇速查浮层共用）
local function drawReloadGridDemo(uiDraw, uiInkDraw, uiArt, uiGlow, texts, gcx, gcy, gridStep, demoIdx, demoProg, keyPrefix) -- 414
	local activeDemo = RELOAD_DEMO_PATHS[demoIdx % #RELOAD_DEMO_PATHS + 1] -- 427
	local function cellPos(id) -- 428
		local col = id % 3 -- 429
		local row = math.floor(id / 3) -- 430
		return {x = gcx + (col - 1) * gridStep, y = gcy + (row - 1) * gridStep} -- 431
	end -- 428
	local cid = 0 -- 435
	do -- 435
		cid = 0 -- 436
		while cid < 9 do -- 436
			local pt = cellPos(cid) -- 437
			local inPath = __TS__ArrayIndexOf(activeDemo.cells, cid) >= 0 -- 438
			local col = cid == 0 and PALETTE.emerald or (cid == 8 and PALETTE.amberCore or (inPath and activeDemo.col or PALETTE.silkDim)) -- 439
			uiDraw:drawRect( -- 440
				Rect(pt.x - 14, pt.y - 14, 28, 28), -- 440
				Color(16, 20, 30, 232) -- 440
			) -- 440
			uiInkDraw:drawRect( -- 441
				Rect(pt.x - 14, pt.y - 14, 28, 28), -- 441
				Color(0, 0, 0, 0), -- 441
				inPath and 1.4 or 0.85, -- 441
				toColor(col, inPath and 240 or 140) -- 441
			) -- 441
			cid = cid + 1 -- 436
		end -- 436
	end -- 436
	local segTotal = #activeDemo.cells - 1 -- 445
	local drawnSegs = math.min(segTotal, demoProg * (segTotal + 1.15)) -- 446
	local s = 0 -- 447
	do -- 447
		s = 0 -- 448
		while s < segTotal do -- 448
			local frac = math.max( -- 449
				0, -- 449
				math.min(1, drawnSegs - s) -- 449
			) -- 449
			if frac <= 0.01 then -- 449
				break -- 450
			end -- 450
			local p0 = cellPos(activeDemo.cells[s + 1]) -- 451
			local p1 = cellPos(activeDemo.cells[s + 1 + 1]) -- 452
			local ex = p0.x + (p1.x - p0.x) * frac -- 453
			local ey = p0.y + (p1.y - p0.y) * frac -- 454
			uiInkDraw:drawSegment( -- 455
				Vec2(p0.x, p0.y), -- 455
				Vec2(ex, ey), -- 455
				2.8, -- 455
				toColor(activeDemo.col, 240) -- 455
			) -- 455
			fillRadialGlow( -- 456
				uiGlow, -- 456
				ex, -- 456
				ey, -- 456
				14, -- 456
				14, -- 456
				toColor(activeDemo.col, 68), -- 456
				Color(244, 234, 214, 0), -- 456
				8 -- 456
			) -- 456
			s = s + 1 -- 448
		end -- 448
	end -- 448
	do -- 448
		cid = 0 -- 460
		while cid < 9 do -- 460
			local pt = cellPos(cid) -- 461
			if cid == 4 then -- 461
				drawReloadPatternGlyph( -- 463
					uiInkDraw, -- 463
					pt.x, -- 463
					pt.y, -- 463
					9.5, -- 463
					"echo", -- 463
					PALETTE.cyanCore, -- 463
					0.96, -- 463
					uiArt, -- 463
					keyPrefix .. "_bell", -- 463
					5 -- 463
				) -- 463
			elseif cid == 2 then -- 463
				drawReloadPatternGlyph( -- 465
					uiInkDraw, -- 465
					pt.x, -- 465
					pt.y, -- 465
					9.5, -- 465
					"light", -- 465
					PALETTE.amberCore, -- 465
					0.96, -- 465
					uiArt, -- 465
					keyPrefix .. "_lamp", -- 465
					5 -- 465
				) -- 465
			elseif cid == 6 then -- 465
				drawReloadPatternGlyph( -- 467
					uiInkDraw, -- 467
					pt.x, -- 467
					pt.y, -- 467
					9.5, -- 467
					"knockback", -- 467
					PALETTE.rouge, -- 467
					0.96, -- 467
					uiArt, -- 467
					keyPrefix .. "_push", -- 467
					5 -- 467
				) -- 467
			elseif cid == 0 then -- 467
				drawDiamond( -- 469
					uiInkDraw, -- 469
					pt.x, -- 469
					pt.y, -- 469
					5, -- 469
					5, -- 469
					toColor(PALETTE.emerald, 245) -- 469
				) -- 469
				texts:put( -- 470
					"xs", -- 470
					"起", -- 470
					pt.x - 22, -- 470
					pt.y, -- 470
					toColor(PALETTE.emerald), -- 470
					1, -- 470
					0.5, -- 470
					"Right", -- 470
					0, -- 470
					0.9, -- 470
					0.08 -- 470
				) -- 470
			elseif cid == 8 then -- 470
				drawDiamond( -- 472
					uiInkDraw, -- 472
					pt.x, -- 472
					pt.y, -- 472
					5, -- 472
					5, -- 472
					toColor(PALETTE.amberCore, 245) -- 472
				) -- 472
				texts:put( -- 473
					"xs", -- 473
					"终", -- 473
					pt.x + 22, -- 473
					pt.y, -- 473
					toColor(PALETTE.amberCore), -- 473
					0, -- 473
					0.5, -- 473
					"Left", -- 473
					0, -- 473
					0.9, -- 473
					0.08 -- 473
				) -- 473
			end -- 473
			cid = cid + 1 -- 460
		end -- 460
	end -- 460
end -- 414
local function reloadKeyTextFor(mode, layout) -- 478
	if mode == "touch" then -- 478
		return "换弹钮" -- 479
	end -- 479
	if mode == "gamepad" then -- 479
		return layout == "nintendo" and "A / R3" or "B / R3" -- 480
	end -- 480
	return "Q / 右键" -- 481
end -- 478
local function actionKeyTextFor(action, mode, layout) -- 484
	local target = getActiveTarget() -- 485
	if action == "move" then -- 485
		return mode == "kbm" and "WASD" or "左摇杆" -- 486
	end -- 486
	if action == "cover" then -- 486
		if mode == "touch" then -- 486
			return "掩体 / 内圈" -- 488
		end -- 488
		return target:keyTagFor("cover", mode, layout) -- 489
	end -- 489
	if action == "fire" then -- 489
		if mode == "kbm" then -- 489
			return "鼠标左键" -- 492
		end -- 492
		if mode == "touch" then -- 492
			return "拖屏 / 开火" -- 493
		end -- 493
		return target:keyTagFor("fire", mode, layout) -- 494
	end -- 494
	if action == "interact" then -- 494
		return target:keyTagFor("interact", mode, layout) -- 496
	end -- 496
	if action == "jump" then -- 496
		return target:keyTagFor("jump", mode, layout) -- 497
	end -- 497
	return target:keyTagFor("crouch", mode, layout) -- 498
end -- 484
____exports.TutorialBookRenderer = __TS__Class() -- 505
local TutorialBookRenderer = ____exports.TutorialBookRenderer -- 505
TutorialBookRenderer.name = "TutorialBookRenderer" -- 505
function TutorialBookRenderer.prototype.____constructor(self) -- 505
	self.page = 0 -- 506
	self.modeTab = "kbm" -- 507
	self.modeTabManual = false -- 508
	self.selectedActionIdx = 0 -- 510
	self.actionManual = false -- 511
	self.showReloadOverlay = false -- 513
	self.reloadDemoIdx = 0 -- 514
	self.reloadDemoManual = false -- 515
	self.time = 0 -- 516
end -- 505
function TutorialBookRenderer.prototype.reset(self, defaultMode) -- 518
	self.page = 0 -- 519
	if defaultMode ~= nil then -- 519
		self.modeTab = defaultMode -- 521
	end -- 521
	self.modeTabManual = false -- 523
	self.selectedActionIdx = 0 -- 524
	self.actionManual = false -- 525
	self.showReloadOverlay = false -- 526
	self.reloadDemoIdx = 0 -- 527
	self.reloadDemoManual = false -- 528
end -- 518
function TutorialBookRenderer.prototype.updateAndDraw(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, canLaunchStage, backLabel, onSound) -- 531
	if backLabel == nil then -- 531
		backLabel = "返回标题" -- 541
	end -- 541
	self.time = self.time + math.min( -- 544
		0.05, -- 544
		math.max(0, inp.dt) -- 544
	) -- 544
	local target = getActiveTarget() -- 545
	local modeTabs = target.controlsGuideTabs -- 546
	local hasMultiModes = #modeTabs > 1 -- 547
	if not self.modeTabManual or __TS__ArrayFindIndex( -- 547
		modeTabs, -- 548
		function(____, t) return t.mode == self.modeTab end -- 548
	) < 0 then -- 548
		self.modeTab = __TS__ArrayFindIndex( -- 549
			modeTabs, -- 549
			function(____, t) return t.mode == inp.mode end -- 549
		) >= 0 and inp.mode or modeTabs[1].mode -- 549
	end -- 549
	if self.showReloadOverlay then -- 549
		self:drawReloadCheatSheetOverlay( -- 554
			inp, -- 554
			uiDraw, -- 554
			uiInkDraw, -- 554
			uiArt, -- 554
			uiGlow, -- 554
			texts, -- 554
			w, -- 554
			h, -- 554
			onSound -- 554
		) -- 554
		return "none" -- 555
	end -- 555
	local portrait = h >= w * 1.35 -- 558
	local marginX = portrait and math.max( -- 559
		18, -- 560
		math.min( -- 560
			44, -- 560
			10 + math.max(inp.safe.left, inp.safe.right) -- 560
		) -- 560
	) or math.max( -- 560
		56, -- 561
		44 + math.max(inp.safe.left, inp.safe.right) -- 561
	) -- 561
	local topHeadY = portrait and h - math.max(10, inp.safe.top * 0.55) - 26 or h - 50 - inp.safe.top * 0.35 -- 562
	local modeTabW = portrait and 0 or 72 -- 565
	local modeTabH = portrait and 30 or 26 -- 566
	local modeTabGap = portrait and 8 or 8 -- 567
	local modeBoxes = {} -- 568
	local ctaW = canLaunchStage and (portrait and math.min( -- 569
		150, -- 569
		math.floor(w * 0.3) -- 569
	) or 162) or 0 -- 569
	local ctaH = portrait and 36 or 34 -- 570
	local ctaX = w - marginX - ctaW -- 571
	local ctaY = topHeadY - ctaH * 0.5 -- 572
	local ctaBox = Rect(ctaX, ctaY, ctaW, ctaH) -- 573
	local ctaHover = canLaunchStage and inp.inside and ctaBox:containsPoint(inp.pointer) -- 574
	if hasMultiModes then -- 574
		local n = #modeTabs -- 577
		local portraitTabW = math.floor((w - marginX * 2 - modeTabGap * (n - 1)) / n) -- 578
		local totalModeW = portrait and portraitTabW * n + modeTabGap * (n - 1) or modeTabW * n + modeTabGap * (n - 1) -- 579
		local rightAnchor = portrait and marginX + totalModeW or (canLaunchStage and ctaX - 16 or w - marginX) -- 582
		local modeStartX = portrait and marginX or rightAnchor - totalModeW -- 583
		local modeY = topHeadY - (portrait and 84 or modeTabH * 0.5) -- 584
		local k = 0 -- 585
		do -- 585
			k = 0 -- 586
			while k < n do -- 586
				modeBoxes[#modeBoxes + 1] = Rect(modeStartX + ((portrait and portraitTabW or modeTabW) + modeTabGap) * k, modeY, portrait and portraitTabW or modeTabW, modeTabH) -- 587
				k = k + 1 -- 586
			end -- 586
		end -- 586
	end -- 586
	local hitMode = hitRectIndex(modeBoxes, inp.pointer, inp.inside) -- 590
	if hasMultiModes then -- 590
		if inp.click and hitMode >= 0 then -- 590
			if self.modeTab ~= modeTabs[hitMode + 1].mode and onSound ~= nil then -- 590
				onSound("toggle") -- 593
			end -- 593
			self.modeTab = modeTabs[hitMode + 1].mode -- 594
			self.modeTabManual = true -- 595
		elseif inp.prevTab then -- 595
			local cur = __TS__ArrayFindIndex( -- 597
				modeTabs, -- 597
				function(____, t) return t.mode == self.modeTab end -- 597
			) -- 597
			self.modeTab = modeTabs[((cur >= 0 and cur or 0) + #modeTabs - 1) % #modeTabs + 1].mode -- 598
			self.modeTabManual = true -- 599
			if onSound ~= nil then -- 599
				onSound("toggle") -- 600
			end -- 600
		elseif inp.nextTab then -- 600
			local cur = __TS__ArrayFindIndex( -- 602
				modeTabs, -- 602
				function(____, t) return t.mode == self.modeTab end -- 602
			) -- 602
			self.modeTab = modeTabs[((cur >= 0 and cur or 0) + 1) % #modeTabs + 1].mode -- 603
			self.modeTabManual = true -- 604
			if onSound ~= nil then -- 604
				onSound("toggle") -- 605
			end -- 605
		end -- 605
	end -- 605
	local pageBarY = topHeadY - (portrait and 138 or 56) -- 610
	local pageCount = #____exports.TUTORIAL_BOOK_PAGES -- 611
	local pageGap = portrait and 8 or 12 -- 612
	local pageBarW = portrait and w - marginX * 2 or math.min(w - marginX * 2, 640) -- 613
	local pageTabW = (pageBarW - pageGap * (pageCount - 1)) / pageCount -- 614
	local pageStartX = marginX -- 615
	local pageTabH = portrait and 34 or 30 -- 616
	local pageBoxes = {} -- 617
	local pi = 0 -- 618
	do -- 618
		pi = 0 -- 619
		while pi < pageCount do -- 619
			pageBoxes[#pageBoxes + 1] = Rect(pageStartX + pi * (pageTabW + pageGap), pageBarY, pageTabW, pageTabH) -- 620
			pi = pi + 1 -- 619
		end -- 619
	end -- 619
	local hitPage = hitRectIndex(pageBoxes, inp.pointer, inp.inside) -- 622
	local footerY = portrait and math.max(268, inp.safe.bottom + 268) + 8 or 32 + inp.safe.bottom * 0.4 -- 625
	local backRowY = portrait and footerY + 56 or footerY -- 628
	local backBox = Rect(marginX - 4, backRowY - 6, 210, 38) -- 629
	local backHover = inp.inside and backBox:containsPoint(inp.pointer) -- 630
	local navBtnW = portrait and math.floor((w - marginX * 2 - 20) / 3) or 104 -- 631
	local navBtnH = portrait and 44 or 30 -- 632
	local prevBox = portrait and Rect(marginX, footerY, navBtnW, navBtnH) or Rect(w * 0.5 - navBtnW - 34, footerY - 2, navBtnW, navBtnH) -- 633
	local nextBox = portrait and Rect(w - marginX - navBtnW, footerY, navBtnW, navBtnH) or Rect(w * 0.5 + 34, footerY - 2, navBtnW, navBtnH) -- 636
	local prevHover = inp.inside and prevBox:containsPoint(inp.pointer) -- 639
	local nextHover = inp.inside and nextBox:containsPoint(inp.pointer) -- 640
	local showReloadBtn = not canLaunchStage and inp.allowReloadCheatSheet == true -- 643
	local reloadBtnW = portrait and 128 or 122 -- 644
	local reloadBtnBox = portrait and Rect(w - marginX - reloadBtnW, backRowY - 2, reloadBtnW, 30) or Rect(w - marginX - reloadBtnW, footerY - 2, reloadBtnW, 30) -- 645
	local reloadBtnHover = showReloadBtn and inp.inside and reloadBtnBox:containsPoint(inp.pointer) -- 648
	if inp.back or inp.rightClick or inp.click and backHover then -- 648
		if onSound ~= nil then -- 648
			onSound("back") -- 652
		end -- 652
		return "back" -- 653
	end -- 653
	if canLaunchStage and inp.click and ctaHover then -- 653
		if onSound ~= nil then -- 653
			onSound("start") -- 656
		end -- 656
		return "startTutorial" -- 657
	end -- 657
	if showReloadBtn and (inp.click and reloadBtnHover or inp.up) then -- 657
		self.showReloadOverlay = true -- 661
		self.reloadDemoManual = false -- 662
		if onSound ~= nil then -- 662
			onSound("confirm") -- 663
		end -- 663
		return "none" -- 664
	end -- 664
	if inp.click and hitPage >= 0 then -- 664
		if self.page ~= hitPage and onSound ~= nil then -- 664
			onSound("hover") -- 667
		end -- 667
		self.page = hitPage -- 668
	elseif inp.left or inp.swipeRight or inp.wheelY > 0.25 or inp.click and prevHover then -- 668
		self.page = (self.page + pageCount - 1) % pageCount -- 670
		if onSound ~= nil then -- 670
			onSound("hover") -- 671
		end -- 671
	elseif inp.right or inp.swipeLeft or inp.wheelY < -0.25 or inp.click and nextHover then -- 671
		self.page = (self.page + 1) % pageCount -- 673
		if onSound ~= nil then -- 673
			onSound("hover") -- 674
		end -- 674
	elseif inp.confirm and not (inp.click and (hitMode >= 0 or hitPage >= 0 or prevHover or nextHover or ctaHover or reloadBtnHover)) then -- 674
		local suppressPage1ClickConfirm = self.page == 0 and inp.click -- 677
		if not suppressPage1ClickConfirm then -- 677
			if self.page < pageCount - 1 then -- 677
				self.page = self.page + 1 -- 680
				if onSound ~= nil then -- 680
					onSound("hover") -- 681
				end -- 681
			elseif canLaunchStage then -- 681
				if onSound ~= nil then -- 681
					onSound("start") -- 683
				end -- 683
				return "startTutorial" -- 684
			else -- 684
				if onSound ~= nil then -- 684
					onSound("back") -- 686
				end -- 686
				return "back" -- 687
			end -- 687
		end -- 687
	end -- 687
	uiDraw:drawRect( -- 693
		Rect(0, 0, w, h), -- 693
		Color(9, 12, 19, 228) -- 693
	) -- 693
	texts:put( -- 694
		"banner", -- 694
		"新手教程", -- 694
		marginX, -- 694
		topHeadY, -- 694
		toColor(PALETTE.textBright), -- 694
		0, -- 694
		0.5, -- 694
		"Left", -- 694
		portrait and 2.6 or 4, -- 694
		0.98, -- 694
		0.1 -- 694
	) -- 694
	local curPageMeta = ____exports.TUTORIAL_BOOK_PAGES[self.page + 1] -- 695
	if portrait then -- 695
		texts:put( -- 697
			"xs", -- 697
			curPageMeta.fullTitle, -- 697
			marginX, -- 697
			topHeadY - (portrait and 24 or 30), -- 697
			toColor(PALETTE.amberCore), -- 697
			0, -- 697
			0.5, -- 697
			"Left", -- 697
			1, -- 697
			0.92, -- 697
			0.08 -- 697
		) -- 697
	else -- 697
		texts:put( -- 699
			"xs", -- 699
			curPageMeta.fullTitle, -- 699
			marginX + 208, -- 699
			topHeadY - 3, -- 699
			toColor(PALETTE.amberCore), -- 699
			0, -- 699
			0.5, -- 699
			"Left", -- 699
			1, -- 699
			0.92, -- 699
			0.08 -- 699
		) -- 699
	end -- 699
	drawHairline( -- 701
		uiInkDraw, -- 701
		uiArt, -- 701
		"tut_top_line", -- 701
		w * 0.5, -- 701
		topHeadY - (portrait and 56 or 23), -- 701
		w - marginX * 2, -- 701
		PALETTE.silkDim, -- 701
		0.55, -- 701
		false, -- 701
		2 -- 701
	) -- 701
	if hasMultiModes then -- 701
		local ti = 0 -- 705
		do -- 705
			ti = 0 -- 706
			while ti < #modeBoxes do -- 706
				local tb = modeBoxes[ti + 1] -- 707
				local active = self.modeTab == modeTabs[ti + 1].mode -- 708
				local hover = hitMode == ti -- 709
				uiDraw:drawRect( -- 710
					tb, -- 710
					active and toColor(PALETTE.cyanDim, 145) or Color(14, 18, 28, hover and 190 or 135) -- 710
				) -- 710
				uiInkDraw:drawRect( -- 711
					tb, -- 712
					Color(0, 0, 0, 0), -- 713
					0.95, -- 714
					toColor(active and PALETTE.cyanCore or (hover and PALETTE.textBright or PALETTE.silkDim), active and 235 or 150) -- 715
				) -- 715
				texts:put( -- 717
					"xs", -- 717
					modeTabs[ti + 1].label, -- 717
					tb.x + tb.width * 0.5, -- 717
					tb.y + tb.height * 0.5, -- 717
					toColor(active and PALETTE.textBright or PALETTE.textMid), -- 717
					0.5, -- 717
					0.5, -- 717
					"Center", -- 717
					0.6, -- 717
					active and 0.98 or 0.84, -- 717
					0.08 -- 717
				) -- 717
				ti = ti + 1 -- 706
			end -- 706
		end -- 706
	end -- 706
	if canLaunchStage then -- 706
		local breathe = 0.78 + 0.22 * math.sin(self.time * 3) -- 723
		fillRadialGlow( -- 724
			uiGlow, -- 724
			ctaX + ctaW * 0.5, -- 724
			ctaY + ctaH * 0.5, -- 724
			ctaW * 0.62, -- 724
			28, -- 724
			toColor(PALETTE.rouge, (ctaHover and 88 or 50) * breathe), -- 724
			Color(182, 58, 56, 0), -- 724
			12 -- 724
		) -- 724
		uiDraw:drawRect( -- 725
			ctaBox, -- 725
			toColor(ctaHover and PALETTE.rouge or PALETTE.rougeSoft, ctaHover and 238 or 208) -- 725
		) -- 725
		uiInkDraw:drawRect( -- 726
			ctaBox, -- 726
			Color(0, 0, 0, 0), -- 726
			1.25, -- 726
			toColor(PALETTE.crimsonCore, 238) -- 726
		) -- 726
		texts:put( -- 727
			"sm", -- 727
			"开始新手演练", -- 727
			ctaX + ctaW * 0.5, -- 727
			ctaY + ctaH * 0.5, -- 727
			toColor(PALETTE.sealText), -- 727
			0.5, -- 727
			0.5, -- 727
			"Center", -- 727
			1.4, -- 727
			1, -- 727
			0.08 -- 727
		) -- 727
	end -- 727
	do -- 727
		pi = 0 -- 731
		while pi < pageCount do -- 731
			local pb = pageBoxes[pi + 1] -- 732
			local active = self.page == pi -- 733
			local hover = hitPage == pi -- 734
			uiDraw:drawRect( -- 735
				pb, -- 735
				active and toColor(PALETTE.rougeSoft, 168) or Color(14, 18, 28, hover and 185 or 138) -- 735
			) -- 735
			uiInkDraw:drawRect( -- 736
				pb, -- 737
				Color(0, 0, 0, 0), -- 738
				active and 1.3 or 0.8, -- 739
				toColor(active and PALETTE.rouge or (hover and PALETTE.silkLine or PALETTE.silkDim), active and 240 or 145) -- 740
			) -- 740
			texts:put( -- 742
				"xs", -- 742
				____exports.TUTORIAL_BOOK_PAGES[pi + 1].shortTitle, -- 742
				pb.x + pb.width * 0.5, -- 742
				pb.y + pb.height * 0.5, -- 742
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 742
				0.5, -- 742
				0.5, -- 742
				"Center", -- 742
				0.8, -- 742
				active and 1 or 0.86, -- 742
				0.08 -- 742
			) -- 742
			pi = pi + 1 -- 731
		end -- 731
	end -- 731
	local areaY = portrait and backRowY + 50 or 78 + inp.safe.bottom * 0.4 -- 746
	local areaH = math.max(portrait and 220 or 300, pageBarY - (portrait and 10 or 12) - areaY) -- 747
	local areaW = w - marginX * 2 -- 748
	local stageRect = Rect(marginX, areaY, areaW, areaH) -- 749
	if self.page == 0 then -- 749
		self:drawPage1Controls( -- 752
			inp, -- 752
			uiDraw, -- 752
			uiInkDraw, -- 752
			uiArt, -- 752
			uiGlow, -- 752
			texts, -- 752
			stageRect, -- 752
			self.modeTab, -- 752
			inp.layout, -- 752
			onSound, -- 752
			portrait -- 752
		) -- 752
	elseif self.page == 1 then -- 752
		self:drawPage2Basics( -- 754
			uiDraw, -- 754
			uiInkDraw, -- 754
			uiArt, -- 754
			uiGlow, -- 754
			texts, -- 754
			stageRect, -- 754
			self.modeTab, -- 754
			portrait -- 754
		) -- 754
	elseif self.page == 2 then -- 754
		self:drawPage3Combat( -- 756
			uiDraw, -- 756
			uiInkDraw, -- 756
			uiArt, -- 756
			uiGlow, -- 756
			texts, -- 756
			stageRect, -- 756
			self.modeTab, -- 756
			inp.layout, -- 756
			portrait -- 756
		) -- 756
	else -- 756
		self:drawPage4Stealth( -- 758
			uiDraw, -- 758
			uiInkDraw, -- 758
			uiArt, -- 758
			uiGlow, -- 758
			texts, -- 758
			stageRect, -- 758
			self.modeTab, -- 758
			inp.layout, -- 758
			portrait -- 758
		) -- 758
	end -- 758
	local backKey = inp.mode == "gamepad" and target:keyTagFor("back", "gamepad", inp.layout) or (inp.mode == "touch" and "返回" or "ESC / 右键") -- 762
	local backKeyW = inp.mode == "touch" and 64 or 96 -- 765
	local backTextY = portrait and backRowY + 13 or footerY + 13 -- 766
	drawSilkKeycap( -- 767
		uiInkDraw, -- 767
		texts, -- 767
		marginX, -- 767
		backRowY + 1, -- 767
		backKeyW, -- 767
		24, -- 767
		backKey, -- 767
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 767
		0.94, -- 767
		backHover -- 767
	) -- 767
	texts:put( -- 768
		"sm", -- 768
		backLabel, -- 768
		marginX + backKeyW + 10, -- 768
		backTextY, -- 768
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 768
		0, -- 768
		0.5, -- 768
		"Left", -- 768
		1.2, -- 768
		0.94, -- 768
		0.08 -- 768
	) -- 768
	uiDraw:drawRect( -- 770
		prevBox, -- 770
		Color(16, 20, 30, prevHover and 220 or 165) -- 770
	) -- 770
	uiInkDraw:drawRect( -- 771
		prevBox, -- 771
		Color(0, 0, 0, 0), -- 771
		0.9, -- 771
		toColor(prevHover and PALETTE.amberCore or PALETTE.silkDim, prevHover and 225 or 145) -- 771
	) -- 771
	texts:put( -- 772
		"xs", -- 772
		"< 上一页", -- 772
		prevBox.x + prevBox.width * 0.5, -- 772
		prevBox.y + prevBox.height * 0.5, -- 772
		toColor(prevHover and PALETTE.amberCore or PALETTE.textMid), -- 772
		0.5, -- 772
		0.5, -- 772
		"Center", -- 772
		0.6, -- 772
		0.95, -- 772
		0.08 -- 772
	) -- 772
	if portrait then -- 772
		uiDraw:drawRect( -- 775
			Rect(prevBox.x + prevBox.width + 10, footerY, navBtnW, navBtnH), -- 775
			Color(16, 20, 30, 200) -- 775
		) -- 775
		uiInkDraw:drawRect( -- 776
			Rect(prevBox.x + prevBox.width + 10, footerY, navBtnW, navBtnH), -- 776
			Color(0, 0, 0, 0), -- 776
			0.9, -- 776
			toColor(PALETTE.silkDim, 175) -- 776
		) -- 776
		texts:put( -- 777
			"sm", -- 777
			(tostring(self.page + 1) .. " / ") .. tostring(pageCount), -- 777
			prevBox.x + prevBox.width + 10 + navBtnW * 0.5, -- 777
			footerY + navBtnH * 0.5, -- 777
			toColor(PALETTE.textBright), -- 777
			0.5, -- 777
			0.5, -- 777
			"Center", -- 777
			0.8, -- 777
			0.95, -- 777
			0.08 -- 777
		) -- 777
	else -- 777
		texts:put( -- 779
			"sm", -- 779
			(tostring(self.page + 1) .. " / ") .. tostring(pageCount), -- 779
			w * 0.5, -- 779
			footerY + 13, -- 779
			toColor(PALETTE.textBright), -- 779
			0.5, -- 779
			0.5, -- 779
			"Center", -- 779
			0.8, -- 779
			0.95, -- 779
			0.08 -- 779
		) -- 779
	end -- 779
	uiDraw:drawRect( -- 781
		nextBox, -- 781
		Color(16, 20, 30, nextHover and 220 or 165) -- 781
	) -- 781
	uiInkDraw:drawRect( -- 782
		nextBox, -- 782
		Color(0, 0, 0, 0), -- 782
		0.9, -- 782
		toColor(nextHover and PALETTE.amberCore or PALETTE.silkDim, nextHover and 225 or 145) -- 782
	) -- 782
	texts:put( -- 783
		"xs", -- 783
		"下一页 >", -- 783
		nextBox.x + nextBox.width * 0.5, -- 783
		nextBox.y + nextBox.height * 0.5, -- 783
		toColor(nextHover and PALETTE.amberCore or PALETTE.textMid), -- 783
		0.5, -- 783
		0.5, -- 783
		"Center", -- 783
		0.6, -- 783
		0.95, -- 783
		0.08 -- 783
	) -- 783
	if showReloadBtn then -- 783
		uiDraw:drawRect( -- 786
			reloadBtnBox, -- 786
			Color(26, 24, 20, reloadBtnHover and 235 or 190) -- 786
		) -- 786
		uiInkDraw:drawRect( -- 787
			reloadBtnBox, -- 787
			Color(0, 0, 0, 0), -- 787
			1, -- 787
			toColor(reloadBtnHover and PALETTE.amberCore or PALETTE.amber, 220) -- 787
		) -- 787
		local reloadBtnLabel = inp.mode == "touch" and "3×3 换弹图解" or "↑ 换弹图解" -- 788
		texts:put( -- 789
			"xs", -- 789
			reloadBtnLabel, -- 789
			reloadBtnBox.x + reloadBtnBox.width * 0.5, -- 789
			reloadBtnBox.y + reloadBtnBox.height * 0.5, -- 789
			toColor(PALETTE.amberCore), -- 789
			0.5, -- 789
			0.5, -- 789
			"Center", -- 789
			0.4, -- 789
			0.96, -- 789
			0.08 -- 789
		) -- 789
	elseif portrait then -- 789
		texts:put( -- 791
			"xs", -- 791
			canLaunchStage and "左右翻页 · 顶部页签直选" or "暂歇可随时查阅", -- 791
			w - marginX, -- 791
			backTextY, -- 791
			toColor(PALETTE.textDim), -- 791
			1, -- 791
			0.5, -- 791
			"Right", -- 791
			0.5, -- 791
			0.86, -- 791
			0.08 -- 791
		) -- 791
	else -- 791
		local rightNote = canLaunchStage and (hasMultiModes and "左右翻页 · LB/RB 切端 · 随时点右上实操" or "左右键或滚轮翻页 · 点右上立刻实操") or "暂歇可随时查阅 · 返回标题可进演练" -- 793
		texts:put( -- 796
			"xs", -- 796
			rightNote, -- 796
			w - marginX, -- 796
			footerY + 13, -- 796
			toColor(PALETTE.textDim), -- 796
			1, -- 796
			0.5, -- 796
			"Right", -- 796
			0.5, -- 796
			0.86, -- 796
			0.08 -- 796
		) -- 796
	end -- 796
	return "none" -- 799
end -- 531
function TutorialBookRenderer.prototype.drawReloadCheatSheetOverlay(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, onSound) -- 803
	local cardW = math.min(620, w - 96) -- 814
	local cardH = math.min(390, h - 120) -- 815
	local cx = (w - cardW) * 0.5 -- 816
	local cy = (h - cardH) * 0.5 -- 817
	local closeBox = Rect(cx + cardW - 102, cy + cardH - 46, 82, 28) -- 818
	local closeHover = inp.inside and closeBox:containsPoint(inp.pointer) -- 819
	local pillW = math.floor((cardW - 88) / 3) -- 822
	local pillH = 30 -- 823
	local pillY = cy + 62 -- 824
	local pillBoxes = {} -- 825
	local i = 0 -- 826
	do -- 826
		i = 0 -- 827
		while i < #RELOAD_DEMO_PATHS do -- 827
			pillBoxes[#pillBoxes + 1] = Rect(cx + 32 + i * (pillW + 12), pillY, pillW, pillH) -- 828
			i = i + 1 -- 827
		end -- 827
	end -- 827
	local hitPill = hitRectIndex(pillBoxes, inp.pointer, inp.inside) -- 830
	if inp.back or inp.rightClick or inp.click and closeHover then -- 830
		self.showReloadOverlay = false -- 833
		if onSound ~= nil then -- 833
			onSound("back") -- 834
		end -- 834
		return -- 835
	end -- 835
	if inp.click and hitPill >= 0 then -- 835
		self.reloadDemoIdx = hitPill -- 838
		self.reloadDemoManual = true -- 839
		if onSound ~= nil then -- 839
			onSound("hover") -- 840
		end -- 840
	elseif inp.left then -- 840
		self.reloadDemoIdx = (self.reloadDemoIdx + #RELOAD_DEMO_PATHS - 1) % #RELOAD_DEMO_PATHS -- 842
		self.reloadDemoManual = true -- 843
		if onSound ~= nil then -- 843
			onSound("hover") -- 844
		end -- 844
	elseif inp.right then -- 844
		self.reloadDemoIdx = (self.reloadDemoIdx + 1) % #RELOAD_DEMO_PATHS -- 846
		self.reloadDemoManual = true -- 847
		if onSound ~= nil then -- 847
			onSound("hover") -- 848
		end -- 848
	end -- 848
	local cycle = 2.8 -- 851
	if not self.reloadDemoManual then -- 851
		self.reloadDemoIdx = math.floor(self.time / cycle) % #RELOAD_DEMO_PATHS -- 853
	end -- 853
	local demoProg = self.time % cycle / cycle -- 855
	local activeDemo = RELOAD_DEMO_PATHS[self.reloadDemoIdx + 1] -- 856
	uiDraw:drawRect( -- 858
		Rect(0, 0, w, h), -- 858
		Color(7, 10, 16, 210) -- 858
	) -- 858
	uiDraw:drawRect( -- 859
		Rect(cx, cy, cardW, cardH), -- 859
		Color(14, 18, 28, 246) -- 859
	) -- 859
	drawFiligreeCorners( -- 860
		uiInkDraw, -- 860
		uiArt, -- 860
		"tut_reload_ov", -- 860
		cx, -- 860
		cy, -- 860
		cardW, -- 860
		cardH, -- 860
		PALETTE.amberCore, -- 860
		0.85, -- 860
		26, -- 860
		true, -- 860
		5 -- 860
	) -- 860
	texts:put( -- 862
		"md", -- 862
		"慢时 3×3 换弹盘速查", -- 862
		cx + 28, -- 862
		cy + cardH - 32, -- 862
		toColor(PALETTE.textBright), -- 862
		0, -- 862
		0.5, -- 862
		"Left", -- 862
		1.4, -- 862
		0.98, -- 862
		0.08 -- 862
	) -- 862
	uiDraw:drawRect( -- 863
		closeBox, -- 863
		Color(24, 28, 40, closeHover and 235 or 185) -- 863
	) -- 863
	uiInkDraw:drawRect( -- 864
		closeBox, -- 864
		Color(0, 0, 0, 0), -- 864
		0.95, -- 864
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 220) -- 864
	) -- 864
	texts:put( -- 865
		"xs", -- 865
		"返回图解", -- 865
		closeBox.x + closeBox.width * 0.5, -- 865
		closeBox.y + closeBox.height * 0.5, -- 865
		toColor(PALETTE.textBright), -- 865
		0.5, -- 865
		0.5, -- 865
		"Center", -- 865
		0.4, -- 865
		0.94, -- 865
		0.08 -- 865
	) -- 865
	drawHairline( -- 866
		uiInkDraw, -- 866
		uiArt, -- 866
		"tut_reload_div", -- 866
		w * 0.5, -- 866
		cy + cardH - 54, -- 866
		cardW - 56, -- 866
		PALETTE.silkDim, -- 866
		0.55, -- 866
		false, -- 866
		2 -- 866
	) -- 866
	texts:put( -- 869
		"sm", -- 869
		activeDemo.title, -- 869
		w * 0.5, -- 869
		cy + cardH - 78, -- 869
		toColor(activeDemo.col), -- 869
		0.5, -- 869
		0.5, -- 869
		"Center", -- 869
		0.6, -- 869
		0.98, -- 869
		0.08 -- 869
	) -- 869
	drawReloadGridDemo( -- 870
		uiDraw, -- 870
		uiInkDraw, -- 870
		uiArt, -- 870
		uiGlow, -- 870
		texts, -- 870
		w * 0.5, -- 870
		cy + cardH * 0.5 + 4, -- 870
		46, -- 870
		self.reloadDemoIdx, -- 870
		demoProg, -- 870
		"tut_ov_gl" -- 870
	) -- 870
	do -- 870
		i = 0 -- 873
		while i < #RELOAD_DEMO_PATHS do -- 873
			local pb = pillBoxes[i + 1] -- 874
			local active = i == self.reloadDemoIdx -- 875
			local d = RELOAD_DEMO_PATHS[i + 1] -- 876
			uiDraw:drawRect( -- 877
				pb, -- 877
				active and Color(28, 34, 48, 238) or Color(16, 20, 30, 190) -- 877
			) -- 877
			uiInkDraw:drawRect( -- 878
				pb, -- 878
				Color(0, 0, 0, 0), -- 878
				active and 1.35 or 0.85, -- 878
				toColor(d.col, active and 240 or 135) -- 878
			) -- 878
			texts:put( -- 879
				"xs", -- 879
				d.shortTag, -- 879
				pb.x + pb.width * 0.5, -- 879
				pb.y + pb.height * 0.5, -- 879
				toColor(active and PALETTE.textBright or d.col), -- 879
				0.5, -- 879
				0.5, -- 879
				"Center", -- 879
				0.4, -- 879
				0.96, -- 879
				0.08 -- 879
			) -- 879
			i = i + 1 -- 873
		end -- 873
	end -- 873
	local rKey = reloadKeyTextFor(self.modeTab, inp.layout) -- 882
	texts:put( -- 883
		"xs", -- 883
		("按 [" .. rKey) .. "] 开盘降速 · 一笔从左下连至右上", -- 883
		w * 0.5, -- 883
		cy + 28, -- 883
		toColor(PALETTE.textMid), -- 883
		0.5, -- 883
		0.5, -- 883
		"Center", -- 883
		0.4, -- 883
		0.92, -- 883
		0.08 -- 883
	) -- 883
end -- 803
function TutorialBookRenderer.prototype.drawPage1Controls(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout, onSound, portrait) -- 887
	if portrait == nil then -- 887
		portrait = false -- 898
	end -- 898
	local gap = 18 -- 900
	local left -- 901
	local right -- 902
	if portrait then -- 902
		local topH = math.floor(stage.height * 0.56 + 0.5) -- 905
		left = Rect(stage.x, stage.y + stage.height - topH, stage.width, topH) -- 906
		right = Rect(stage.x, stage.y, stage.width, stage.height - topH - gap) -- 907
	else -- 907
		local leftW = math.floor(stage.width * 0.64 + 0.5) -- 909
		local rightW = stage.width - leftW - gap -- 910
		left = Rect(stage.x, stage.y, leftW, stage.height) -- 911
		right = Rect(stage.x + leftW + gap, stage.y, rightW, stage.height) -- 912
	end -- 912
	if inp.up then -- 912
		self.selectedActionIdx = (self.selectedActionIdx + #ACTION_SPECS - 1) % #ACTION_SPECS -- 917
		self.actionManual = true -- 918
		if onSound ~= nil then -- 918
			onSound("hover") -- 919
		end -- 919
	elseif inp.down then -- 919
		self.selectedActionIdx = (self.selectedActionIdx + 1) % #ACTION_SPECS -- 921
		self.actionManual = true -- 922
		if onSound ~= nil then -- 922
			onSound("hover") -- 923
		end -- 923
	elseif not self.actionManual then -- 923
		self.selectedActionIdx = math.floor(self.time / 3.4) % #ACTION_SPECS -- 925
	end -- 925
	uiDraw:drawRect( -- 929
		left, -- 929
		Color(14, 18, 27, 224) -- 929
	) -- 929
	drawFiligreeCorners( -- 930
		uiInkDraw, -- 930
		uiArt, -- 930
		"tut_p1_l", -- 930
		left.x, -- 930
		left.y, -- 930
		left.width, -- 930
		left.height, -- 930
		PALETTE.silkDim, -- 930
		0.65, -- 930
		22, -- 930
		true, -- 930
		2 -- 930
	) -- 930
	uiDraw:drawRect( -- 931
		right, -- 931
		Color(14, 18, 27, 232) -- 931
	) -- 931
	drawFiligreeCorners( -- 932
		uiInkDraw, -- 932
		uiArt, -- 932
		"tut_p1_r", -- 932
		right.x, -- 932
		right.y, -- 932
		right.width, -- 932
		right.height, -- 932
		PALETTE.amberDim, -- 932
		0.72, -- 932
		22, -- 932
		true, -- 932
		2 -- 932
	) -- 932
	local hotspots = {} -- 934
	local cx = left.x + left.width * 0.5 -- 935
	local cy = left.y + left.height * 0.5 -- 936
	if mode == "kbm" then -- 936
		local ks = math.max( -- 940
			40, -- 940
			math.min( -- 940
				50, -- 940
				math.floor(left.width * 0.068) -- 940
			) -- 940
		) -- 940
		local kg = 8 -- 941
		local kbX = left.x + math.max( -- 942
			28, -- 942
			math.floor(left.width * 0.06 + 0.5) -- 942
		) -- 942
		local kbY = cy - ks * 1.45 -- 943
		local wasdRect = Rect(kbX, kbY + ks + kg, (ks + kg) * 3 - kg, (ks + kg) * 2 - kg) -- 944
		local eRect = Rect(kbX + (ks + kg) * 2, kbY + (ks + kg) * 2, ks, ks) -- 945
		local fRect = Rect(kbX + (ks + kg) * 3, kbY + ks + kg, ks, ks) -- 946
		local shiftRect = Rect( -- 947
			kbX, -- 947
			kbY, -- 947
			math.floor(ks * 1.55 + 0.5), -- 947
			ks - 4 -- 947
		) -- 947
		local ctrlRect = Rect( -- 948
			kbX + math.floor(ks * 1.55 + 0.5) + kg, -- 948
			kbY, -- 948
			math.floor(ks * 1.25 + 0.5), -- 948
			ks - 4 -- 948
		) -- 948
		local spaceRect = Rect( -- 949
			kbX + math.floor(ks * 2.8 + 0.5) + kg * 2, -- 949
			kbY, -- 949
			math.floor(ks * 1.5 + 0.5), -- 949
			ks - 4 -- 949
		) -- 949
		local mx = left.x + left.width - math.max( -- 950
			194, -- 950
			math.floor(left.width * 0.28 + 0.5) -- 950
		) -- 950
		local my = cy - 68 -- 951
		local mw = 96 -- 952
		local mh = 142 -- 953
		local lmbRect = Rect(mx + 2, my + mh * 0.5, mw * 0.5 - 3, mh * 0.48) -- 954
		local rmbRect = Rect(mx + mw * 0.5 + 1, my + mh * 0.5, mw * 0.5 - 3, mh * 0.48) -- 955
		hotspots[#hotspots + 1] = {rect = eRect, actionIdx = 3} -- 958
		hotspots[#hotspots + 1] = {rect = fRect, actionIdx = 2} -- 959
		hotspots[#hotspots + 1] = {rect = wasdRect, actionIdx = 0} -- 960
		hotspots[#hotspots + 1] = {rect = shiftRect, actionIdx = 1} -- 961
		hotspots[#hotspots + 1] = {rect = ctrlRect, actionIdx = 5} -- 962
		hotspots[#hotspots + 1] = {rect = spaceRect, actionIdx = 4} -- 963
		hotspots[#hotspots + 1] = {rect = lmbRect, actionIdx = 2} -- 964
		hotspots[#hotspots + 1] = {rect = rmbRect, actionIdx = 3} -- 965
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 967
		local sel = self.selectedActionIdx -- 968
		local moveOn = sel == 0 -- 971
		local covOn = sel == 1 -- 972
		local fireOn = sel == 2 -- 973
		local intOn = sel == 3 -- 974
		local jmpOn = sel == 4 -- 975
		local crcOn = sel == 5 -- 976
		drawKeyBox( -- 978
			uiDraw, -- 978
			uiInkDraw, -- 978
			texts, -- 978
			kbX + ks + kg, -- 978
			kbY + (ks + kg) * 2, -- 978
			ks, -- 978
			ks, -- 978
			"W", -- 978
			PALETTE.cyanCore, -- 978
			moveOn -- 978
		) -- 978
		drawKeyBox( -- 979
			uiDraw, -- 979
			uiInkDraw, -- 979
			texts, -- 979
			kbX, -- 979
			kbY + ks + kg, -- 979
			ks, -- 979
			ks, -- 979
			"A", -- 979
			PALETTE.cyanCore, -- 979
			moveOn -- 979
		) -- 979
		drawKeyBox( -- 980
			uiDraw, -- 980
			uiInkDraw, -- 980
			texts, -- 980
			kbX + ks + kg, -- 980
			kbY + ks + kg, -- 980
			ks, -- 980
			ks, -- 980
			"S", -- 980
			PALETTE.cyanCore, -- 980
			moveOn -- 980
		) -- 980
		drawKeyBox( -- 981
			uiDraw, -- 981
			uiInkDraw, -- 981
			texts, -- 981
			kbX + (ks + kg) * 2, -- 981
			kbY + ks + kg, -- 981
			ks, -- 981
			ks, -- 981
			"D", -- 981
			PALETTE.cyanCore, -- 981
			moveOn -- 981
		) -- 981
		drawKeyBox( -- 982
			uiDraw, -- 982
			uiInkDraw, -- 982
			texts, -- 982
			eRect.x, -- 982
			eRect.y, -- 982
			eRect.width, -- 982
			eRect.height, -- 982
			"E", -- 982
			PALETTE.amberCore, -- 982
			intOn -- 982
		) -- 982
		drawKeyBox( -- 983
			uiDraw, -- 983
			uiInkDraw, -- 983
			texts, -- 983
			fRect.x, -- 983
			fRect.y, -- 983
			fRect.width, -- 983
			fRect.height, -- 983
			"F", -- 983
			PALETTE.rouge, -- 983
			fireOn -- 983
		) -- 983
		drawKeyBox( -- 984
			uiDraw, -- 984
			uiInkDraw, -- 984
			texts, -- 984
			shiftRect.x, -- 984
			shiftRect.y, -- 984
			shiftRect.width, -- 984
			shiftRect.height, -- 984
			"SHIFT", -- 984
			PALETTE.emerald, -- 984
			covOn -- 984
		) -- 984
		drawKeyBox( -- 985
			uiDraw, -- 985
			uiInkDraw, -- 985
			texts, -- 985
			ctrlRect.x, -- 985
			ctrlRect.y, -- 985
			ctrlRect.width, -- 985
			ctrlRect.height, -- 985
			"CTRL", -- 985
			PALETTE.emerald, -- 985
			crcOn -- 985
		) -- 985
		drawKeyBox( -- 986
			uiDraw, -- 986
			uiInkDraw, -- 986
			texts, -- 986
			spaceRect.x, -- 986
			spaceRect.y, -- 986
			spaceRect.width, -- 986
			spaceRect.height, -- 986
			"SPACE", -- 986
			PALETTE.cyan, -- 986
			jmpOn -- 986
		) -- 986
		uiDraw:drawRect( -- 989
			Rect(mx, my, mw, mh), -- 989
			Color(20, 25, 36, 228) -- 989
		) -- 989
		uiInkDraw:drawRect( -- 990
			Rect(mx, my, mw, mh), -- 990
			Color(0, 0, 0, 0), -- 990
			1.3, -- 990
			toColor(PALETTE.silkLine, 190) -- 990
		) -- 990
		uiDraw:drawRect( -- 991
			lmbRect, -- 991
			toColor(fireOn and PALETTE.rouge or PALETTE.rougeSoft, fireOn and 205 or 130) -- 991
		) -- 991
		uiInkDraw:drawRect( -- 992
			lmbRect, -- 992
			Color(0, 0, 0, 0), -- 992
			fireOn and 1.8 or 1, -- 992
			toColor(PALETTE.rouge, fireOn and 250 or 195) -- 992
		) -- 992
		uiDraw:drawRect( -- 993
			rmbRect, -- 993
			toColor(PALETTE.amberDim, 105) -- 993
		) -- 993
		uiInkDraw:drawRect( -- 994
			rmbRect, -- 994
			Color(0, 0, 0, 0), -- 994
			1, -- 994
			toColor(PALETTE.amberCore, 185) -- 994
		) -- 994
		uiDraw:drawRect( -- 995
			Rect(mx + mw * 0.5 - 3, my + mh * 0.72, 6, 18), -- 995
			Color(12, 15, 22, 238) -- 995
		) -- 995
		uiInkDraw:drawRect( -- 996
			Rect(mx + mw * 0.5 - 3, my + mh * 0.72, 6, 18), -- 996
			Color(0, 0, 0, 0), -- 996
			0.9, -- 996
			toColor(PALETTE.silkLine, 200) -- 996
		) -- 996
		texts:put( -- 997
			"xs", -- 997
			"左键", -- 997
			lmbRect.x + lmbRect.width * 0.44, -- 997
			lmbRect.y + lmbRect.height * 0.44, -- 997
			toColor(PALETTE.sealText), -- 997
			0.5, -- 997
			0.5, -- 997
			"Center", -- 997
			0, -- 997
			0.95, -- 997
			0.08 -- 997
		) -- 997
		texts:put( -- 998
			"xs", -- 998
			"右键", -- 998
			rmbRect.x + rmbRect.width * 0.56, -- 998
			rmbRect.y + rmbRect.height * 0.44, -- 998
			toColor(PALETTE.amberCore), -- 998
			0.5, -- 998
			0.5, -- 998
			"Center", -- 998
			0, -- 998
			0.92, -- 998
			0.08 -- 998
		) -- 998
		texts:put( -- 999
			"xs", -- 999
			"移动瞄准", -- 999
			mx + mw * 0.5, -- 999
			my + 28, -- 999
			toColor(PALETTE.textMid), -- 999
			0.5, -- 999
			0.5, -- 999
			"Center", -- 999
			0, -- 999
			0.9, -- 999
			0.08 -- 999
		) -- 999
		drawLeaderCallout( -- 1002
			uiInkDraw, -- 1002
			texts, -- 1002
			kbX + ks * 1.5 + kg, -- 1002
			kbY + (ks + kg) * 3 - 4, -- 1002
			kbX + ks * 1.5 + kg, -- 1002
			kbY + (ks + kg) * 3 + 36, -- 1002
			"移动 · 上下切道", -- 1002
			PALETTE.cyanCore, -- 1002
			"Center", -- 1002
			moveOn -- 1002
		) -- 1002
		drawLeaderCallout( -- 1003
			uiInkDraw, -- 1003
			texts, -- 1003
			eRect.x + eRect.width * 0.5, -- 1003
			eRect.y + eRect.height, -- 1003
			eRect.x + eRect.width + 24, -- 1003
			eRect.y + eRect.height + 30, -- 1003
			"交互 · 推车 · 安抚", -- 1003
			PALETTE.amberCore, -- 1003
			"Left", -- 1003
			intOn -- 1003
		) -- 1003
		drawLeaderCallout( -- 1004
			uiInkDraw, -- 1004
			texts, -- 1004
			shiftRect.x + shiftRect.width * 0.45, -- 1004
			shiftRect.y, -- 1004
			shiftRect.x + shiftRect.width * 0.45, -- 1004
			shiftRect.y - 38, -- 1004
			"贴掩体 / 轻步", -- 1004
			PALETTE.emerald, -- 1004
			"Center", -- 1004
			covOn -- 1004
		) -- 1004
		drawLeaderCallout( -- 1005
			uiInkDraw, -- 1005
			texts, -- 1005
			ctrlRect.x + ctrlRect.width * 0.5, -- 1005
			ctrlRect.y, -- 1005
			ctrlRect.x + ctrlRect.width * 0.5, -- 1005
			ctrlRect.y - 68, -- 1005
			"蹲下钻桌底", -- 1005
			PALETTE.emerald, -- 1005
			"Center", -- 1005
			crcOn -- 1005
		) -- 1005
		drawLeaderCallout( -- 1006
			uiInkDraw, -- 1006
			texts, -- 1006
			spaceRect.x + spaceRect.width * 0.5, -- 1006
			spaceRect.y, -- 1006
			spaceRect.x + spaceRect.width * 0.5, -- 1006
			spaceRect.y - 38, -- 1006
			"翻滚 / 跳跃", -- 1006
			PALETTE.cyan, -- 1006
			"Center", -- 1006
			jmpOn -- 1006
		) -- 1006
		drawLeaderCallout( -- 1007
			uiInkDraw, -- 1007
			texts, -- 1007
			lmbRect.x + lmbRect.width * 0.5, -- 1007
			lmbRect.y + lmbRect.height, -- 1007
			mx + 20, -- 1007
			my + mh + 36, -- 1007
			"射击 / 丢瓶", -- 1007
			PALETTE.rouge, -- 1007
			"Center", -- 1007
			fireOn -- 1007
		) -- 1007
		drawLeaderCallout( -- 1008
			uiInkDraw, -- 1008
			texts, -- 1008
			rmbRect.x + rmbRect.width * 0.72, -- 1008
			my, -- 1008
			mx + mw * 0.65, -- 1008
			my - 34, -- 1008
			"取消 / 换弹", -- 1008
			PALETTE.amberCore, -- 1008
			"Center", -- 1008
			false -- 1008
		) -- 1008
		texts:put( -- 1010
			"xs", -- 1010
			"长按 R 重试检查点 · ESC 暂歇", -- 1010
			cx, -- 1010
			left.y + 22, -- 1010
			toColor(PALETTE.textDim), -- 1010
			0.5, -- 1010
			0.5, -- 1010
			"Center", -- 1010
			0.4, -- 1010
			0.86, -- 1010
			0.08 -- 1010
		) -- 1010
	elseif mode == "gamepad" then -- 1010
		local isNin = layout == "nintendo" -- 1012
		local gw = math.max( -- 1013
			250, -- 1013
			math.min(316, left.width - 230) -- 1013
		) -- 1013
		local gh = 152 -- 1014
		local gx = cx - gw * 0.5 -- 1015
		local gy = cy - gh * 0.5 - 6 -- 1016
		local ltRect = Rect(gx + 16, gy + gh + 6, 94, 26) -- 1018
		local rtRect = Rect(gx + gw - 110, gy + gh + 6, 94, 26) -- 1019
		local lStickRect = Rect(gx + 38, gy + 56, 68, 68) -- 1020
		local rStickRect = Rect(cx + 8, gy + 24, 58, 58) -- 1021
		local fx = gx + gw - 66 -- 1022
		local fy = gy + 94 -- 1023
		local yRect = Rect(fx - 15, fy + 18, 30, 24) -- 1024
		local xRect = Rect(fx - 47, fy - 10, 30, 24) -- 1025
		local bRect = Rect(fx + 17, fy - 10, 30, 24) -- 1026
		local aRect = Rect(fx - 15, fy - 38, 30, 24) -- 1027
		hotspots[#hotspots + 1] = {rect = lStickRect, actionIdx = 0} -- 1029
		hotspots[#hotspots + 1] = {rect = ltRect, actionIdx = 1} -- 1030
		hotspots[#hotspots + 1] = {rect = rtRect, actionIdx = 2} -- 1031
		hotspots[#hotspots + 1] = {rect = rStickRect, actionIdx = 2} -- 1032
		hotspots[#hotspots + 1] = {rect = yRect, actionIdx = 3} -- 1033
		hotspots[#hotspots + 1] = {rect = xRect, actionIdx = 3} -- 1034
		hotspots[#hotspots + 1] = {rect = isNin and bRect or aRect, actionIdx = 4} -- 1035
		hotspots[#hotspots + 1] = {rect = isNin and aRect or bRect, actionIdx = 5} -- 1036
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 1038
		local sel = self.selectedActionIdx -- 1039
		uiDraw:drawRect( -- 1042
			Rect(gx, gy + 22, gw, gh - 22), -- 1042
			Color(20, 25, 36, 228) -- 1042
		) -- 1042
		uiInkDraw:drawRect( -- 1043
			Rect(gx, gy + 22, gw, gh - 22), -- 1043
			Color(0, 0, 0, 0), -- 1043
			1.3, -- 1043
			toColor(PALETTE.silkLine, 185) -- 1043
		) -- 1043
		drawKeyBox( -- 1044
			uiDraw, -- 1044
			uiInkDraw, -- 1044
			texts, -- 1044
			ltRect.x, -- 1044
			ltRect.y, -- 1044
			ltRect.width, -- 1044
			ltRect.height, -- 1044
			"LT / LB", -- 1044
			PALETTE.emerald, -- 1044
			sel == 1 -- 1044
		) -- 1044
		drawKeyBox( -- 1045
			uiDraw, -- 1045
			uiInkDraw, -- 1045
			texts, -- 1045
			rtRect.x, -- 1045
			rtRect.y, -- 1045
			rtRect.width, -- 1045
			rtRect.height, -- 1045
			"RT", -- 1045
			PALETTE.rouge, -- 1045
			sel == 2 -- 1045
		) -- 1045
		local lsx = lStickRect.x + lStickRect.width * 0.5 -- 1048
		local lsy = lStickRect.y + lStickRect.height * 0.5 -- 1049
		drawThinRing( -- 1050
			uiInkDraw, -- 1050
			Vec2(lsx, lsy), -- 1050
			28, -- 1050
			sel == 0 and 2.4 or 1.6, -- 1050
			toColor(PALETTE.cyanCore, sel == 0 and 250 or 210) -- 1050
		) -- 1050
		drawThinRing( -- 1051
			uiInkDraw, -- 1051
			Vec2(lsx, lsy), -- 1051
			13, -- 1051
			1.3, -- 1051
			toColor(PALETTE.emerald, 195) -- 1051
		) -- 1051
		texts:put( -- 1052
			"xs", -- 1052
			"L", -- 1052
			lsx, -- 1052
			lsy, -- 1052
			toColor(PALETTE.textBright), -- 1052
			0.5, -- 1052
			0.5, -- 1052
			"Center", -- 1052
			0, -- 1052
			0.94, -- 1052
			0.08 -- 1052
		) -- 1052
		local rsx = rStickRect.x + rStickRect.width * 0.5 -- 1055
		local rsy = rStickRect.y + rStickRect.height * 0.5 -- 1056
		drawThinRing( -- 1057
			uiInkDraw, -- 1057
			Vec2(rsx, rsy), -- 1057
			22, -- 1057
			sel == 2 and 2.2 or 1.5, -- 1057
			toColor(PALETTE.amberCore, sel == 2 and 245 or 200) -- 1057
		) -- 1057
		texts:put( -- 1058
			"xs", -- 1058
			"R", -- 1058
			rsx, -- 1058
			rsy, -- 1058
			toColor(PALETTE.amberCore), -- 1058
			0.5, -- 1058
			0.5, -- 1058
			"Center", -- 1058
			0, -- 1058
			0.92, -- 1058
			0.08 -- 1058
		) -- 1058
		drawKeyBox( -- 1061
			uiDraw, -- 1061
			uiInkDraw, -- 1061
			texts, -- 1061
			yRect.x, -- 1061
			yRect.y, -- 1061
			yRect.width, -- 1061
			yRect.height, -- 1061
			"Y", -- 1061
			PALETTE.amberCore, -- 1061
			sel == 3 -- 1061
		) -- 1061
		drawKeyBox( -- 1062
			uiDraw, -- 1062
			uiInkDraw, -- 1062
			texts, -- 1062
			xRect.x, -- 1062
			xRect.y, -- 1062
			xRect.width, -- 1062
			xRect.height, -- 1062
			"X", -- 1062
			PALETTE.amber, -- 1062
			sel == 3 -- 1062
		) -- 1062
		local ____drawKeyBox_2 = drawKeyBox -- 1063
		local ____array_1 = __TS__SparseArrayNew( -- 1063
			uiDraw, -- 1063
			uiInkDraw, -- 1063
			texts, -- 1063
			bRect.x, -- 1063
			bRect.y, -- 1063
			bRect.width, -- 1063
			bRect.height, -- 1063
			"B", -- 1063
			isNin and PALETTE.cyan or PALETTE.emerald -- 1063
		) -- 1063
		local ____isNin_0 -- 1063
		if isNin then -- 1063
			____isNin_0 = sel == 4 -- 1063
		else -- 1063
			____isNin_0 = sel == 5 -- 1063
		end -- 1063
		__TS__SparseArrayPush(____array_1, ____isNin_0) -- 1063
		____drawKeyBox_2(__TS__SparseArraySpread(____array_1)) -- 1063
		local ____drawKeyBox_5 = drawKeyBox -- 1064
		local ____array_4 = __TS__SparseArrayNew( -- 1064
			uiDraw, -- 1064
			uiInkDraw, -- 1064
			texts, -- 1064
			aRect.x, -- 1064
			aRect.y, -- 1064
			aRect.width, -- 1064
			aRect.height, -- 1064
			"A", -- 1064
			isNin and PALETTE.emerald or PALETTE.cyan -- 1064
		) -- 1064
		local ____isNin_3 -- 1064
		if isNin then -- 1064
			____isNin_3 = sel == 5 -- 1064
		else -- 1064
			____isNin_3 = sel == 4 -- 1064
		end -- 1064
		__TS__SparseArrayPush(____array_4, ____isNin_3) -- 1064
		____drawKeyBox_5(__TS__SparseArraySpread(____array_4)) -- 1064
		local callLeftX = portrait and math.max(left.x + 110, gx - 12) or gx - 26 -- 1067
		local callRightX = portrait and math.min(left.x + left.width - 104, gx + gw + 12) or gx + gw + 22 -- 1068
		drawLeaderCallout( -- 1069
			uiInkDraw, -- 1069
			texts, -- 1069
			ltRect.x + ltRect.width * 0.5, -- 1069
			ltRect.y + ltRect.height, -- 1069
			ltRect.x + ltRect.width * 0.5, -- 1069
			ltRect.y + ltRect.height + (portrait and 24 or 34), -- 1069
			"贴掩体 / 轻步", -- 1069
			PALETTE.emerald, -- 1069
			"Center", -- 1069
			sel == 1 -- 1069
		) -- 1069
		drawLeaderCallout( -- 1070
			uiInkDraw, -- 1070
			texts, -- 1070
			rtRect.x + rtRect.width * 0.5, -- 1070
			rtRect.y + rtRect.height, -- 1070
			rtRect.x + rtRect.width * 0.5, -- 1070
			rtRect.y + rtRect.height + (portrait and 24 or 34), -- 1070
			"射击 / 丢瓶", -- 1070
			PALETTE.rouge, -- 1070
			"Center", -- 1070
			sel == 2 -- 1070
		) -- 1070
		drawLeaderCallout( -- 1071
			uiInkDraw, -- 1071
			texts, -- 1071
			lsx - 28, -- 1071
			lsy, -- 1071
			callLeftX, -- 1071
			lsy, -- 1071
			"移动 / 轻推慢走", -- 1071
			PALETTE.cyanCore, -- 1071
			"Right", -- 1071
			sel == 0 -- 1071
		) -- 1071
		drawLeaderCallout( -- 1072
			uiInkDraw, -- 1072
			texts, -- 1072
			rsx, -- 1072
			rsy - 24, -- 1072
			rsx, -- 1072
			gy - 24, -- 1072
			"右摇杆瞄准", -- 1072
			PALETTE.amberCore, -- 1072
			"Center", -- 1072
			sel == 2 -- 1072
		) -- 1072
		drawLeaderCallout( -- 1073
			uiInkDraw, -- 1073
			texts, -- 1073
			yRect.x + yRect.width, -- 1073
			yRect.y + 12, -- 1073
			callRightX, -- 1073
			yRect.y + 20, -- 1073
			"Y/RB 交互安抚", -- 1073
			PALETTE.amberCore, -- 1073
			"Left", -- 1073
			sel == 3 -- 1073
		) -- 1073
		if isNin then -- 1073
			drawLeaderCallout( -- 1075
				uiInkDraw, -- 1075
				texts, -- 1075
				bRect.x + bRect.width, -- 1075
				bRect.y + 12, -- 1075
				callRightX, -- 1075
				bRect.y + 10, -- 1075
				"B 翻滚/跳", -- 1075
				PALETTE.cyan, -- 1075
				"Left", -- 1075
				sel == 4 -- 1075
			) -- 1075
			drawLeaderCallout( -- 1076
				uiInkDraw, -- 1076
				texts, -- 1076
				aRect.x + aRect.width, -- 1076
				aRect.y + 12, -- 1076
				callRightX, -- 1076
				aRect.y - 6, -- 1076
				"A 蹲伏/换弹", -- 1076
				PALETTE.emerald, -- 1076
				"Left", -- 1076
				sel == 5 -- 1076
			) -- 1076
		else -- 1076
			drawLeaderCallout( -- 1078
				uiInkDraw, -- 1078
				texts, -- 1078
				bRect.x + bRect.width, -- 1078
				bRect.y + 12, -- 1078
				callRightX, -- 1078
				bRect.y + 10, -- 1078
				"B 蹲伏/换弹", -- 1078
				PALETTE.emerald, -- 1078
				"Left", -- 1078
				sel == 5 -- 1078
			) -- 1078
			drawLeaderCallout( -- 1079
				uiInkDraw, -- 1079
				texts, -- 1079
				aRect.x + aRect.width, -- 1079
				aRect.y + 12, -- 1079
				callRightX, -- 1079
				aRect.y - 6, -- 1079
				"A 翻滚/跳", -- 1079
				PALETTE.cyan, -- 1079
				"Left", -- 1079
				sel == 4 -- 1079
			) -- 1079
		end -- 1079
		texts:put( -- 1082
			"xs", -- 1082
			(isNin and "日系布局" or "标准布局") .. " · START 暂歇 · 长按 BACK 重试", -- 1082
			cx, -- 1082
			left.y + 22, -- 1082
			toColor(PALETTE.textDim), -- 1082
			0.5, -- 1082
			0.5, -- 1082
			"Center", -- 1082
			0.4, -- 1082
			0.86, -- 1082
			0.08 -- 1082
		) -- 1082
	else -- 1082
		local sx = left.x + 28 -- 1085
		local sy = left.y + 62 -- 1086
		local sw = left.width - 56 -- 1087
		local sh = left.height - 110 -- 1088
		uiDraw:drawRect( -- 1089
			Rect(sx, sy, sw, sh), -- 1089
			Color(12, 16, 24, 232) -- 1089
		) -- 1089
		uiInkDraw:drawRect( -- 1090
			Rect(sx, sy, sw, sh), -- 1090
			Color(0, 0, 0, 0), -- 1090
			1.2, -- 1090
			toColor(PALETTE.silkDim, 175) -- 1090
		) -- 1090
		local jx = sx + math.max(92, sw * 0.18) -- 1092
		local jy = sy + math.max(82, sh * 0.34) -- 1093
		local aimX = sx + sw * 0.52 -- 1094
		local aimY = sy + sh * 0.64 -- 1095
		local bx = sx + sw - math.max(76, sw * 0.13) -- 1096
		local by = sy + math.max(62, sh * 0.24) -- 1097
		local joyRect = Rect(jx - 50, jy - 50, 100, 100) -- 1099
		local aimRect = Rect(aimX - 68, aimY - 36, 136, 72) -- 1100
		local fireBtnRect = Rect(bx - 30, by - 30, 60, 60) -- 1101
		local intBtnRect = Rect(bx - 92, by - 6, 48, 48) -- 1102
		local covBtnRect = Rect(bx - 42, by + 48, 48, 48) -- 1103
		local jmpBtnRect = Rect(bx - 102, by + 56, 48, 48) -- 1104
		hotspots[#hotspots + 1] = {rect = joyRect, actionIdx = 0} -- 1106
		hotspots[#hotspots + 1] = {rect = aimRect, actionIdx = 2} -- 1107
		hotspots[#hotspots + 1] = {rect = fireBtnRect, actionIdx = 2} -- 1108
		hotspots[#hotspots + 1] = {rect = intBtnRect, actionIdx = 3} -- 1109
		hotspots[#hotspots + 1] = {rect = covBtnRect, actionIdx = 1} -- 1110
		hotspots[#hotspots + 1] = {rect = jmpBtnRect, actionIdx = 4} -- 1111
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 1113
		local sel = self.selectedActionIdx -- 1114
		drawThinRing( -- 1117
			uiInkDraw, -- 1117
			Vec2(jx, jy), -- 1117
			46, -- 1117
			sel == 0 and 2.4 or 1.6, -- 1117
			toColor(PALETTE.cyanCore, sel == 0 and 248 or 210) -- 1117
		) -- 1117
		drawThinRing( -- 1118
			uiInkDraw, -- 1118
			Vec2(jx, jy), -- 1118
			23, -- 1118
			1.4, -- 1118
			toColor(PALETTE.emerald, 195) -- 1118
		) -- 1118
		uiInkDraw:drawDot( -- 1119
			Vec2(jx + 10, jy + 6), -- 1119
			11, -- 1119
			toColor(PALETTE.cyanCore, 230) -- 1119
		) -- 1119
		drawLeaderCallout( -- 1120
			uiInkDraw, -- 1120
			texts, -- 1120
			jx, -- 1120
			jy + 48, -- 1120
			jx, -- 1120
			jy + 82, -- 1120
			"内圈轻步 · 外圈奔跑", -- 1120
			PALETTE.cyanCore, -- 1120
			"Center", -- 1120
			sel == 0 -- 1120
		) -- 1120
		fillRadialGlow( -- 1123
			uiGlow, -- 1123
			aimX, -- 1123
			aimY, -- 1123
			38, -- 1123
			26, -- 1123
			toColor(PALETTE.rouge, sel == 2 and 78 or 48), -- 1123
			Color(182, 58, 56, 0), -- 1123
			10 -- 1123
		) -- 1123
		drawArrowSegment( -- 1124
			uiInkDraw, -- 1124
			aimX - 36, -- 1124
			aimY - 14, -- 1124
			aimX + 38, -- 1124
			aimY + 14, -- 1124
			toColor(PALETTE.amberCore, 235), -- 1124
			1.8 -- 1124
		) -- 1124
		texts:put( -- 1125
			"xs", -- 1125
			"拖屏瞄准 · 滑入取消圈放弃", -- 1125
			aimX, -- 1125
			aimY + 34, -- 1125
			toColor(sel == 2 and PALETTE.textBright or PALETTE.amberCore), -- 1125
			0.5, -- 1125
			0.5, -- 1125
			"Center", -- 1125
			0.3, -- 1125
			0.94, -- 1125
			0.08 -- 1125
		) -- 1125
		uiDraw:drawDot( -- 1128
			Vec2(bx, by), -- 1128
			28, -- 1128
			toColor(PALETTE.rougeSoft, sel == 2 and 205 or 150) -- 1128
		) -- 1128
		drawThinRing( -- 1129
			uiInkDraw, -- 1129
			Vec2(bx, by), -- 1129
			28, -- 1129
			sel == 2 and 2.2 or 1.5, -- 1129
			toColor(PALETTE.rouge, 240) -- 1129
		) -- 1129
		texts:put( -- 1130
			"xs", -- 1130
			"射/投", -- 1130
			bx, -- 1130
			by, -- 1130
			toColor(PALETTE.sealText), -- 1130
			0.5, -- 1130
			0.5, -- 1130
			"Center", -- 1130
			0, -- 1130
			0.96, -- 1130
			0.08 -- 1130
		) -- 1130
		uiDraw:drawDot( -- 1132
			Vec2(bx - 72, by + 18), -- 1132
			23, -- 1132
			Color(20, 26, 38, sel == 3 and 240 or 205) -- 1132
		) -- 1132
		drawThinRing( -- 1133
			uiInkDraw, -- 1133
			Vec2(bx - 72, by + 18), -- 1133
			23, -- 1133
			sel == 3 and 2 or 1.4, -- 1133
			toColor(PALETTE.amberCore, 225) -- 1133
		) -- 1133
		texts:put( -- 1134
			"xs", -- 1134
			"交互", -- 1134
			bx - 72, -- 1134
			by + 18, -- 1134
			toColor(PALETTE.amberCore), -- 1134
			0.5, -- 1134
			0.5, -- 1134
			"Center", -- 1134
			0, -- 1134
			0.94, -- 1134
			0.08 -- 1134
		) -- 1134
		uiDraw:drawDot( -- 1136
			Vec2(bx - 16, by + 76), -- 1136
			24, -- 1136
			Color(20, 26, 38, (sel == 1 or sel == 5) and 240 or 205) -- 1136
		) -- 1136
		drawThinRing( -- 1137
			uiInkDraw, -- 1137
			Vec2(bx - 16, by + 76), -- 1137
			24, -- 1137
			(sel == 1 or sel == 5) and 2 or 1.4, -- 1137
			toColor(PALETTE.emerald, 225) -- 1137
		) -- 1137
		texts:put( -- 1138
			"xs", -- 1138
			"掩/蹲", -- 1138
			bx - 16, -- 1138
			by + 76, -- 1138
			toColor(PALETTE.emerald), -- 1138
			0.5, -- 1138
			0.5, -- 1138
			"Center", -- 1138
			0, -- 1138
			0.94, -- 1138
			0.08 -- 1138
		) -- 1138
		uiDraw:drawDot( -- 1140
			Vec2(bx - 82, by + 84), -- 1140
			24, -- 1140
			Color(20, 26, 38, sel == 4 and 240 or 205) -- 1140
		) -- 1140
		drawThinRing( -- 1141
			uiInkDraw, -- 1141
			Vec2(bx - 82, by + 84), -- 1141
			24, -- 1141
			sel == 4 and 2 or 1.4, -- 1141
			toColor(PALETTE.cyan, 225) -- 1141
		) -- 1141
		texts:put( -- 1142
			"xs", -- 1142
			"滚/跳", -- 1142
			bx - 82, -- 1142
			by + 84, -- 1142
			toColor(PALETTE.cyanCore), -- 1142
			0.5, -- 1142
			0.5, -- 1142
			"Center", -- 1142
			0, -- 1142
			0.94, -- 1142
			0.08 -- 1142
		) -- 1142
		texts:put( -- 1144
			"xs", -- 1144
			"竖屏自动切为上画面 + 下掌机台 · 推车点一次即锁柄", -- 1144
			cx, -- 1144
			left.y + 24, -- 1144
			toColor(PALETTE.textDim), -- 1144
			0.5, -- 1144
			0.5, -- 1144
			"Center", -- 1144
			0.3, -- 1144
			0.88, -- 1144
			0.08 -- 1144
		) -- 1144
	end -- 1144
	self:drawPage1ActionPreview( -- 1148
		inp, -- 1148
		uiDraw, -- 1148
		uiInkDraw, -- 1148
		uiArt, -- 1148
		uiGlow, -- 1148
		texts, -- 1148
		right, -- 1148
		mode, -- 1148
		layout, -- 1148
		onSound, -- 1148
		portrait -- 1148
	) -- 1148
end -- 887
function TutorialBookRenderer.prototype.applyPage1Hotspots(self, inp, hotspots, onSound) -- 1151
	if not inp.inside then -- 1151
		return -- 1156
	end -- 1156
	local i = 0 -- 1157
	do -- 1157
		i = 0 -- 1158
		while i < #hotspots do -- 1158
			if hotspots[i + 1].rect:containsPoint(inp.pointer) then -- 1158
				local nextIdx = hotspots[i + 1].actionIdx -- 1160
				if nextIdx ~= self.selectedActionIdx then -- 1160
					self.selectedActionIdx = nextIdx -- 1162
					if onSound ~= nil then -- 1162
						onSound("hover") -- 1163
					end -- 1163
				end -- 1163
				self.actionManual = true -- 1165
				return -- 1166
			end -- 1166
			i = i + 1 -- 1158
		end -- 1158
	end -- 1158
end -- 1151
function TutorialBookRenderer.prototype.drawPage1ActionPreview(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, box, mode, layout, onSound, portrait) -- 1171
	if portrait == nil then -- 1171
		portrait = false -- 1182
	end -- 1182
	local spec = ACTION_SPECS[self.selectedActionIdx + 1] -- 1184
	local keyStr = actionKeyTextFor(spec.id, mode, layout) -- 1185
	local cx = box.x + box.width * 0.5 -- 1186
	local topY = box.y + box.height - (portrait and 26 or 34) -- 1189
	drawFloatingKeyBadge( -- 1190
		uiInkDraw, -- 1190
		texts, -- 1190
		cx, -- 1190
		topY, -- 1190
		keyStr, -- 1190
		spec.accent, -- 1190
		1 -- 1190
	) -- 1190
	texts:put( -- 1191
		"md", -- 1191
		spec.title, -- 1191
		cx, -- 1191
		topY - (portrait and 28 or 34), -- 1191
		toColor(PALETTE.textBright), -- 1191
		0.5, -- 1191
		0.5, -- 1191
		"Center", -- 1191
		1.2, -- 1191
		0.98, -- 1191
		0.08 -- 1191
	) -- 1191
	local stagePad = 18 -- 1194
	local stX = box.x + stagePad -- 1195
	local stY = box.y + (portrait and 66 or 92) -- 1196
	local stW = box.width - stagePad * 2 -- 1197
	local stH = math.max(portrait and 132 or 150, topY - (portrait and 44 or 56) - stY) -- 1198
	uiDraw:drawRect( -- 1199
		Rect(stX, stY, stW, stH), -- 1199
		Color(10, 14, 22, 238) -- 1199
	) -- 1199
	uiInkDraw:drawRect( -- 1200
		Rect(stX, stY, stW, stH), -- 1200
		Color(0, 0, 0, 0), -- 1200
		0.9, -- 1200
		toColor(spec.accent, 140) -- 1200
	) -- 1200
	local gY = stY + 26 -- 1202
	uiInkDraw:drawSegment( -- 1203
		Vec2(stX + 10, gY), -- 1203
		Vec2(stX + stW - 10, gY), -- 1203
		1.1, -- 1203
		toColor(PALETTE.silkDim, 145) -- 1203
	) -- 1203
	local t = self.time % 2.4 / 2.4 -- 1205
	local runFrame = math.floor(self.time * 6) % 2 -- 1206
	if spec.id == "move" then -- 1206
		local walkX = stX + stW * (0.24 + 0.52 * (0.5 - 0.5 * math.cos(t * math.pi * 2))) -- 1210
		local facing = t < 0.5 and 1 or -1 -- 1211
		local depthShift = t > 0.35 and t < 0.75 and 20 or 0 -- 1212
		local scale = depthShift > 0 and 0.88 or 1 -- 1213
		uiInkDraw:drawSegment( -- 1214
			Vec2(stX + 18, gY + 22), -- 1214
			Vec2(stX + stW - 18, gY + 22), -- 1214
			0.7, -- 1214
			toColor(PALETTE.cyanDim, 110) -- 1214
		) -- 1214
		drawInkTacticalFigure( -- 1215
			uiDraw, -- 1215
			uiInkDraw, -- 1215
			walkX, -- 1215
			gY + depthShift, -- 1215
			86 * scale, -- 1215
			"zhoushu", -- 1215
			"run", -- 1215
			facing, -- 1215
			1, -- 1215
			self.time * 1.6 -- 1215
		) -- 1215
		if depthShift > 0 then -- 1215
			drawArrowSegment( -- 1217
				uiInkDraw, -- 1217
				walkX, -- 1217
				gY + 6, -- 1217
				walkX, -- 1217
				gY + 24, -- 1217
				toColor(PALETTE.cyanCore, 220), -- 1217
				1.6 -- 1217
			) -- 1217
		end -- 1217
	elseif spec.id == "cover" then -- 1217
		local covX = cx + 8 -- 1220
		drawInkTacticalProp( -- 1221
			uiDraw, -- 1221
			uiInkDraw, -- 1221
			covX, -- 1221
			gY, -- 1221
			50, -- 1221
			44, -- 1221
			"stone" -- 1221
		) -- 1221
		drawInkTacticalFigure( -- 1222
			uiDraw, -- 1222
			uiInkDraw, -- 1222
			covX - 38, -- 1222
			gY, -- 1222
			84, -- 1222
			"zhoushu", -- 1222
			"cover", -- 1222
			1 -- 1222
		) -- 1222
		if t > 0.35 and t < 0.75 then -- 1222
			drawArrowSegment( -- 1224
				uiInkDraw, -- 1224
				stX + stW - 14, -- 1224
				gY + 34, -- 1224
				covX + 26, -- 1224
				gY + 34, -- 1224
				toColor(PALETTE.rouge, 235), -- 1224
				2 -- 1224
			) -- 1224
			fillRadialGlow( -- 1225
				uiGlow, -- 1225
				covX + 24, -- 1225
				gY + 34, -- 1225
				18, -- 1225
				18, -- 1225
				toColor(PALETTE.amberCore, 110), -- 1225
				Color(244, 234, 214, 0), -- 1225
				8 -- 1225
			) -- 1225
			drawDiamond( -- 1226
				uiInkDraw, -- 1226
				covX + 24, -- 1226
				gY + 34, -- 1226
				7, -- 1226
				7, -- 1226
				toColor(PALETTE.amberCore, 240) -- 1226
			) -- 1226
		end -- 1226
		uiInkDraw:drawArc( -- 1228
			Vec2(covX - 10, gY + 32), -- 1228
			24, -- 1228
			-55, -- 1228
			55, -- 1228
			2, -- 1228
			toColor(PALETTE.emerald, 235) -- 1228
		) -- 1228
	elseif spec.id == "fire" then -- 1228
		local sx = stX + stW * 0.3 -- 1230
		local ex = stX + stW * 0.76 -- 1231
		local firing = t > 0.35 and t < 0.72 -- 1232
		local enemyDown = t > 0.52 -- 1233
		drawInkTacticalFigure( -- 1234
			uiDraw, -- 1234
			uiInkDraw, -- 1234
			sx, -- 1234
			gY, -- 1234
			86, -- 1234
			"zhoushu", -- 1234
			firing and "fire" or "idle", -- 1234
			1 -- 1234
		) -- 1234
		drawInkTacticalFigure( -- 1235
			uiDraw, -- 1235
			uiInkDraw, -- 1235
			ex, -- 1235
			gY, -- 1235
			82, -- 1235
			"enemy", -- 1235
			enemyDown and "down" or "fire", -- 1235
			-1 -- 1235
		) -- 1235
		if firing then -- 1235
			drawDiamond( -- 1237
				uiInkDraw, -- 1237
				sx + 48, -- 1237
				gY + 62, -- 1237
				6, -- 1237
				4, -- 1237
				toColor(PALETTE.amberCore, 245) -- 1237
			) -- 1237
			uiInkDraw:drawSegment( -- 1238
				Vec2(sx + 50, gY + 62), -- 1238
				Vec2(ex - 12, gY + (enemyDown and 20 or 58)), -- 1238
				2, -- 1238
				toColor(PALETTE.amberCore, 235) -- 1238
			) -- 1238
			fillRadialGlow( -- 1239
				uiGlow, -- 1239
				sx + 48, -- 1239
				gY + 62, -- 1239
				18, -- 1239
				14, -- 1239
				toColor(PALETTE.amberCore, 95), -- 1239
				Color(244, 234, 214, 0), -- 1239
				8 -- 1239
			) -- 1239
		end -- 1239
	elseif spec.id == "interact" then -- 1239
		local pushPhase = t < 0.5 -- 1242
		if pushPhase then -- 1242
			local shift = t / 0.5 * 44 -- 1244
			drawInkTacticalProp( -- 1245
				uiDraw, -- 1245
				uiInkDraw, -- 1245
				stX + stW * 0.44 + shift, -- 1245
				gY, -- 1245
				58, -- 1245
				42, -- 1245
				"cart" -- 1245
			) -- 1245
			drawInkTacticalFigure( -- 1246
				uiDraw, -- 1246
				uiInkDraw, -- 1246
				stX + stW * 0.25 + shift, -- 1246
				gY, -- 1246
				84, -- 1246
				"zhoushu", -- 1246
				"push", -- 1246
				1, -- 1246
				1, -- 1246
				self.time * 1.4 -- 1246
			) -- 1246
		else -- 1246
			local sub = (t - 0.5) / 0.5 -- 1248
			drawInkTacticalFigure( -- 1249
				uiDraw, -- 1249
				uiInkDraw, -- 1249
				cx - 28, -- 1249
				gY, -- 1249
				84, -- 1249
				"zhoushu", -- 1249
				"knock", -- 1249
				1 -- 1249
			) -- 1249
			drawInkTacticalFigure( -- 1250
				uiDraw, -- 1250
				uiInkDraw, -- 1250
				cx + 28, -- 1250
				gY, -- 1250
				64, -- 1250
				"xiaoman", -- 1250
				sub > 0.6 and "idle" or "fear", -- 1250
				-1 -- 1250
			) -- 1250
			if sub > 0.6 then -- 1250
				drawCheckMark( -- 1252
					uiInkDraw, -- 1252
					cx + 28, -- 1252
					gY + 74, -- 1252
					7, -- 1252
					toColor(PALETTE.emerald, 240) -- 1252
				) -- 1252
			end -- 1252
		end -- 1252
	elseif spec.id == "jump" then -- 1252
		local dash = t < 0.6 and t / 0.6 or 1 -- 1256
		local px = stX + stW * (0.24 + 0.48 * dash) -- 1257
		local rolling = t > 0.12 and t < 0.58 -- 1258
		drawInkTacticalFigure( -- 1259
			uiDraw, -- 1259
			uiInkDraw, -- 1259
			px, -- 1259
			gY, -- 1259
			84, -- 1259
			"zhoushu", -- 1259
			rolling and "roll" or "idle", -- 1259
			1 -- 1259
		) -- 1259
		if rolling then -- 1259
			uiInkDraw:drawSegment( -- 1261
				Vec2(stX + 18, gY + 56), -- 1261
				Vec2(stX + stW - 18, gY + 56), -- 1261
				1.6, -- 1261
				toColor(PALETTE.rouge, 210) -- 1261
			) -- 1261
		end -- 1261
	else -- 1261
		drawInkTacticalProp( -- 1265
			uiDraw, -- 1265
			uiInkDraw, -- 1265
			cx, -- 1265
			gY, -- 1265
			106, -- 1265
			56, -- 1265
			"table" -- 1265
		) -- 1265
		local px = stX + stW * (0.16 + 0.68 * t) -- 1266
		local under = px > cx - 64 and px < cx + 64 -- 1267
		drawInkTacticalFigure( -- 1268
			uiDraw, -- 1268
			uiInkDraw, -- 1268
			px, -- 1268
			gY, -- 1268
			64, -- 1268
			"xiaoman", -- 1268
			under and "crouch" or "run", -- 1268
			1, -- 1268
			1, -- 1268
			self.time * 1.8 -- 1268
		) -- 1268
		drawThinRing( -- 1269
			uiInkDraw, -- 1269
			Vec2(px, gY + 8), -- 1269
			under and 15 or 25, -- 1269
			1.5, -- 1269
			toColor(PALETTE.emerald, 205) -- 1269
		) -- 1269
	end -- 1269
	texts:put( -- 1273
		"sm", -- 1273
		spec.shortNote, -- 1273
		cx, -- 1273
		box.y + (portrait and 48 or 62), -- 1273
		toColor(PALETTE.amberCore), -- 1273
		0.5, -- 1273
		0.5, -- 1273
		"Center", -- 1273
		0.6, -- 1273
		0.96, -- 1273
		0.08 -- 1273
	) -- 1273
	local dotGap = 24 -- 1276
	local dotStartX = cx - (#ACTION_SPECS - 1) * dotGap * 0.5 -- 1277
	local dotY = box.y + (portrait and 22 or 26) -- 1278
	local di = 0 -- 1279
	do -- 1279
		di = 0 -- 1280
		while di < #ACTION_SPECS do -- 1280
			local dx = dotStartX + di * dotGap -- 1281
			local dBox = Rect(dx - 10, dotY - 10, 20, 20) -- 1282
			local dHit = inp.inside and dBox:containsPoint(inp.pointer) -- 1283
			if inp.click and dHit then -- 1283
				self.selectedActionIdx = di -- 1285
				self.actionManual = true -- 1286
				if onSound ~= nil then -- 1286
					onSound("hover") -- 1287
				end -- 1287
			end -- 1287
			local active = di == self.selectedActionIdx -- 1289
			local col = ACTION_SPECS[di + 1].accent -- 1290
			if active then -- 1290
				uiInkDraw:drawDot( -- 1292
					Vec2(dx, dotY), -- 1292
					5.5, -- 1292
					toColor(col, 245) -- 1292
				) -- 1292
			else -- 1292
				drawThinRing( -- 1294
					uiInkDraw, -- 1294
					Vec2(dx, dotY), -- 1294
					4.2, -- 1294
					1.4, -- 1294
					toColor(dHit and PALETTE.textBright or PALETTE.silkDim, 195) -- 1294
				) -- 1294
			end -- 1294
			di = di + 1 -- 1280
		end -- 1280
	end -- 1280
end -- 1171
function TutorialBookRenderer.prototype.drawPage2Basics(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, portrait) -- 1300
	if portrait == nil then -- 1300
		portrait = false -- 1308
	end -- 1308
	local gap = 16 -- 1310
	local topH = math.floor(stage.height * (portrait and 0.58 or 0.64) + 0.5) -- 1311
	local botH = stage.height - topH - gap -- 1312
	local topRect = Rect(stage.x, stage.y + botH + gap, stage.width, topH) -- 1313
	uiDraw:drawRect( -- 1316
		topRect, -- 1316
		Color(13, 17, 26, 232) -- 1316
	) -- 1316
	drawFiligreeCorners( -- 1317
		uiInkDraw, -- 1317
		uiArt, -- 1317
		"tut_p2_top", -- 1317
		topRect.x, -- 1317
		topRect.y, -- 1317
		topRect.width, -- 1317
		topRect.height, -- 1317
		PALETTE.cyanDim, -- 1317
		0.7, -- 1317
		24, -- 1317
		true, -- 1317
		2 -- 1317
	) -- 1317
	local depthKey = mode == "kbm" and "W / S" or "左摇杆上下" -- 1319
	texts:put( -- 1320
		"md", -- 1320
		("遇障挡路 · 按 [" .. depthKey) .. "] 往里侧绕过", -- 1320
		topRect.x + 26, -- 1320
		topRect.y + topRect.height - 28, -- 1320
		toColor(PALETTE.textBright), -- 1320
		0, -- 1320
		0.5, -- 1320
		"Left", -- 1320
		1.2, -- 1320
		0.98, -- 1320
		0.08 -- 1320
	) -- 1320
	local roadBot = topRect.y + 26 -- 1323
	local roadH = math.min(186, topRect.height - 96) -- 1324
	local roadTop = roadBot + roadH -- 1325
	local inset = math.min(82, topRect.width * 0.08) -- 1326
	local rL = topRect.x + 36 -- 1327
	local rR = topRect.x + topRect.width - 36 -- 1328
	uiDraw:drawPolygon( -- 1330
		{ -- 1330
			Vec2(rL, roadBot), -- 1331
			Vec2(rR, roadBot), -- 1332
			Vec2(rR - inset, roadTop), -- 1333
			Vec2(rL + inset, roadTop) -- 1334
		}, -- 1334
		Color(22, 26, 36, 220), -- 1335
		1, -- 1335
		toColor(PALETTE.silkDim, 120) -- 1335
	) -- 1335
	local yMidLine = roadBot + roadH * 0.36 -- 1337
	local yFarLine = roadBot + roadH * 0.68 -- 1338
	uiInkDraw:drawSegment( -- 1339
		Vec2(rL + inset * 0.36, yMidLine), -- 1339
		Vec2(rR - inset * 0.36, yMidLine), -- 1339
		0.85, -- 1339
		toColor(PALETTE.silkDim, 110) -- 1339
	) -- 1339
	uiInkDraw:drawSegment( -- 1340
		Vec2(rL + inset * 0.68, yFarLine), -- 1340
		Vec2(rR - inset * 0.68, yFarLine), -- 1340
		0.85, -- 1340
		toColor(PALETTE.cyanDim, 130) -- 1340
	) -- 1340
	texts:put( -- 1343
		"xs", -- 1343
		"里侧", -- 1343
		rL + inset * 0.82 + 12, -- 1343
		(yFarLine + roadTop) * 0.5, -- 1343
		toColor(PALETTE.amberCore), -- 1343
		0, -- 1343
		0.5, -- 1343
		"Left", -- 1343
		0.4, -- 1343
		0.94, -- 1343
		0.08 -- 1343
	) -- 1343
	texts:put( -- 1344
		"xs", -- 1344
		"主路", -- 1344
		rL + inset * 0.52 + 12, -- 1344
		(yMidLine + yFarLine) * 0.5, -- 1344
		toColor(PALETTE.textMid), -- 1344
		0, -- 1344
		0.5, -- 1344
		"Left", -- 1344
		0.4, -- 1344
		0.86, -- 1344
		0.08 -- 1344
	) -- 1344
	texts:put( -- 1345
		"xs", -- 1345
		"外侧", -- 1345
		rL + inset * 0.18 + 12, -- 1345
		(roadBot + yMidLine) * 0.5, -- 1345
		toColor(PALETTE.textDim), -- 1345
		0, -- 1345
		0.5, -- 1345
		"Left", -- 1345
		0.4, -- 1345
		0.8, -- 1345
		0.08 -- 1345
	) -- 1345
	local laneMidY = (yMidLine + yFarLine) * 0.5 - 6 -- 1348
	local laneFarY = (yFarLine + roadTop) * 0.5 - 4 -- 1349
	local barX = topRect.x + topRect.width * 0.47 -- 1350
	local goalX = topRect.x + topRect.width * 0.74 -- 1351
	drawInkTacticalProp( -- 1353
		uiDraw, -- 1353
		uiInkDraw, -- 1353
		barX, -- 1353
		laneMidY, -- 1353
		68, -- 1353
		48, -- 1353
		"wood" -- 1353
	) -- 1353
	local pulse = 0.72 + 0.28 * math.sin(self.time * 4.2) -- 1355
	fillRadialGlow( -- 1356
		uiGlow, -- 1356
		goalX, -- 1356
		laneFarY + 26, -- 1356
		30 * pulse, -- 1356
		24 * pulse, -- 1356
		toColor(PALETTE.amberCore, 72), -- 1356
		Color(244, 234, 214, 0), -- 1356
		10 -- 1356
	) -- 1356
	drawThinRing( -- 1357
		uiInkDraw, -- 1357
		Vec2(goalX, laneFarY + 4), -- 1357
		21, -- 1357
		1.8, -- 1357
		toColor(PALETTE.amberCore, 220) -- 1357
	) -- 1357
	drawDiamond( -- 1358
		uiInkDraw, -- 1358
		goalX, -- 1358
		laneFarY + 42, -- 1358
		10, -- 1358
		10, -- 1358
		Color(14, 18, 26, 225), -- 1358
		1.4, -- 1358
		toColor(PALETTE.amberCore, 248) -- 1358
	) -- 1358
	drawDiamond( -- 1359
		uiInkDraw, -- 1359
		goalX, -- 1359
		laneFarY + 42, -- 1359
		4.5, -- 1359
		4.5, -- 1359
		toColor(PALETTE.amberCore, 250) -- 1359
	) -- 1359
	local startX = topRect.x + topRect.width * 0.22 -- 1362
	local turnX = barX - 96 -- 1363
	uiInkDraw:drawSegment( -- 1364
		Vec2(startX, laneMidY + 6), -- 1364
		Vec2(turnX, laneMidY + 6), -- 1364
		1.2, -- 1364
		toColor(PALETTE.cyanDim, 130) -- 1364
	) -- 1364
	uiInkDraw:drawSegment( -- 1365
		Vec2(turnX, laneMidY + 6), -- 1365
		Vec2(turnX + 36, laneFarY + 6), -- 1365
		1.4, -- 1365
		toColor(PALETTE.cyan, 185) -- 1365
	) -- 1365
	drawArrowSegment( -- 1366
		uiInkDraw, -- 1366
		turnX + 36, -- 1366
		laneFarY + 6, -- 1366
		goalX - 24, -- 1366
		laneFarY + 6, -- 1366
		toColor(PALETTE.cyan, 195), -- 1366
		1.4 -- 1366
	) -- 1366
	local p = self.time % 4.2 / 4.2 -- 1369
	local runFrame = math.floor(self.time * 7) % 2 -- 1370
	local zx = startX -- 1371
	local zy = laneMidY -- 1372
	local zScale = 1 -- 1373
	local moving = true -- 1374
	local showUpKey = false -- 1375
	local reached = false -- 1376
	if p < 0.24 then -- 1376
		local k = p / 0.24 -- 1379
		zx = startX + (turnX - startX) * k -- 1380
		zy = laneMidY -- 1381
	elseif p < 0.42 then -- 1381
		local k = (p - 0.24) / 0.18 -- 1383
		zx = turnX + 36 * k -- 1384
		zy = laneMidY + (laneFarY - laneMidY) * k -- 1385
		zScale = 1 - 0.14 * k -- 1386
		showUpKey = true -- 1387
	elseif p < 0.78 then -- 1387
		local k = (p - 0.42) / 0.36 -- 1389
		zx = turnX + 36 + (goalX - (turnX + 36)) * k -- 1390
		zy = laneFarY -- 1391
		zScale = 0.86 -- 1392
	else -- 1392
		zx = goalX -- 1394
		zy = laneFarY -- 1395
		zScale = 0.86 -- 1396
		moving = false -- 1397
		reached = true -- 1398
	end -- 1398
	drawInkTacticalFigure( -- 1401
		uiDraw, -- 1401
		uiInkDraw, -- 1401
		zx, -- 1401
		zy, -- 1401
		88 * zScale, -- 1401
		"zhoushu", -- 1401
		moving and "run" or "idle", -- 1401
		1, -- 1401
		1, -- 1401
		self.time * 1.7 -- 1401
	) -- 1401
	if showUpKey then -- 1401
		drawFloatingKeyBadge( -- 1404
			uiInkDraw, -- 1404
			texts, -- 1404
			zx, -- 1404
			zy + 114 * zScale, -- 1404
			mode == "kbm" and "按 W 切里侧" or "上推切里侧", -- 1404
			PALETTE.cyanCore, -- 1404
			1 -- 1404
		) -- 1404
	end -- 1404
	if reached then -- 1404
		drawVerdictBadge( -- 1407
			uiDraw, -- 1407
			uiInkDraw, -- 1407
			texts, -- 1407
			goalX - 50, -- 1407
			laneFarY + 88, -- 1407
			100, -- 1407
			26, -- 1407
			true, -- 1407
			"绕过抵达" -- 1407
		) -- 1407
	end -- 1407
	local cardGap = 16 -- 1411
	local cardW = (stage.width - cardGap * 2) / 3 -- 1412
	local by = stage.y -- 1413
	if portrait then -- 1413
		local rowGap = 10 -- 1415
		local rowH = math.floor((botH - rowGap * 2) / 3) -- 1416
		local rowW = stage.width -- 1417
		local bi = 0 -- 1418
		do -- 1418
			bi = 0 -- 1419
			while bi < 3 do -- 1419
				local ry = stage.y + (2 - bi) * (rowH + rowGap) -- 1420
				local rowBox = Rect(stage.x, ry, rowW, rowH) -- 1421
				uiDraw:drawRect( -- 1422
					rowBox, -- 1422
					Color(14, 18, 28, 224) -- 1422
				) -- 1422
				uiInkDraw:drawRect( -- 1423
					rowBox, -- 1423
					Color(0, 0, 0, 0), -- 1423
					0.9, -- 1423
					toColor(bi == 0 and PALETTE.cyanDim or (bi == 1 and PALETTE.amberDim or PALETTE.cyanDim), 158) -- 1423
				) -- 1423
				local icy = ry + rowH * 0.46 -- 1424
				if bi == 0 then -- 1424
					local roleFlip = math.floor(self.time / 2.2) % 2 == 0 -- 1426
					drawInkTacticalFigure( -- 1427
						uiDraw, -- 1427
						uiInkDraw, -- 1427
						stage.x + 40, -- 1427
						icy - 20, -- 1427
						48, -- 1427
						"zhoushu", -- 1427
						"idle", -- 1427
						1, -- 1427
						roleFlip and 1 or 0.42 -- 1427
					) -- 1427
					drawInkTacticalFigure( -- 1428
						uiDraw, -- 1428
						uiInkDraw, -- 1428
						stage.x + 82, -- 1428
						icy - 18, -- 1428
						38, -- 1428
						"xiaoman", -- 1428
						"idle", -- 1428
						1, -- 1428
						roleFlip and 0.42 or 1 -- 1428
					) -- 1428
					texts:put( -- 1429
						"sm", -- 1429
						roleFlip and "当前控周戍" or "当前控小满", -- 1429
						stage.x + 118, -- 1429
						icy + 12, -- 1429
						toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore), -- 1429
						0, -- 1429
						0.5, -- 1429
						"Left", -- 1429
						0.6, -- 1429
						0.98, -- 1429
						0.08 -- 1429
					) -- 1429
					texts:put( -- 1430
						"xs", -- 1430
						"顶栏印章标当前主角", -- 1430
						stage.x + 118, -- 1430
						icy - 12, -- 1430
						toColor(PALETTE.textMid), -- 1430
						0, -- 1430
						0.5, -- 1430
						"Left", -- 1430
						0.3, -- 1430
						0.9, -- 1430
						0.08 -- 1430
					) -- 1430
				elseif bi == 1 then -- 1430
					local m2x = stage.x + 52 -- 1432
					fillRadialGlow( -- 1433
						uiGlow, -- 1433
						m2x, -- 1433
						icy, -- 1433
						24 * pulse, -- 1433
						24 * pulse, -- 1433
						toColor(PALETTE.amberCore, 65), -- 1433
						Color(244, 234, 214, 0), -- 1433
						10 -- 1433
					) -- 1433
					drawDiamond( -- 1434
						uiInkDraw, -- 1434
						m2x, -- 1434
						icy, -- 1434
						11, -- 1434
						11, -- 1434
						Color(14, 18, 26, 225), -- 1434
						1.4, -- 1434
						toColor(PALETTE.amberCore, 245) -- 1434
					) -- 1434
					drawDiamond( -- 1435
						uiInkDraw, -- 1435
						m2x, -- 1435
						icy, -- 1435
						4.5, -- 1435
						4.5, -- 1435
						toColor(PALETTE.amberCore, 250) -- 1435
					) -- 1435
					texts:put( -- 1436
						"sm", -- 1436
						"画面内 · 青铜菱标", -- 1436
						stage.x + 88, -- 1436
						icy + 12, -- 1436
						toColor(PALETTE.amberCore), -- 1436
						0, -- 1436
						0.5, -- 1436
						"Left", -- 1436
						0.6, -- 1436
						0.98, -- 1436
						0.08 -- 1436
					) -- 1436
					texts:put( -- 1437
						"xs", -- 1437
						"走到发光处即可交互", -- 1437
						stage.x + 88, -- 1437
						icy - 12, -- 1437
						toColor(PALETTE.textMid), -- 1437
						0, -- 1437
						0.5, -- 1437
						"Left", -- 1437
						0.3, -- 1437
						0.9, -- 1437
						0.08 -- 1437
					) -- 1437
				else -- 1437
					local m3x = stage.x + 46 -- 1439
					local nudge = math.sin(self.time * 4.5) * 4 -- 1440
					drawDiamond( -- 1441
						uiInkDraw, -- 1441
						m3x - 8, -- 1441
						icy, -- 1441
						10, -- 1441
						10, -- 1441
						Color(14, 18, 26, 225), -- 1441
						1.3, -- 1441
						toColor(PALETTE.cyanCore, 235) -- 1441
					) -- 1441
					drawArrowSegment( -- 1442
						uiInkDraw, -- 1442
						m3x + 6, -- 1442
						icy, -- 1442
						m3x + 30 + nudge, -- 1442
						icy, -- 1442
						toColor(PALETTE.cyanCore, 245), -- 1442
						2 -- 1442
					) -- 1442
					texts:put( -- 1443
						"sm", -- 1443
						"画面外 · 约 12 步", -- 1443
						stage.x + 88, -- 1443
						icy + 12, -- 1443
						toColor(PALETTE.cyanCore), -- 1443
						0, -- 1443
						0.5, -- 1443
						"Left", -- 1443
						0.6, -- 1443
						0.98, -- 1443
						0.08 -- 1443
					) -- 1443
					texts:put( -- 1444
						"xs", -- 1444
						"暂歇可随时开关辅助", -- 1444
						stage.x + 88, -- 1444
						icy - 12, -- 1444
						toColor(PALETTE.textMid), -- 1444
						0, -- 1444
						0.5, -- 1444
						"Left", -- 1444
						0.3, -- 1444
						0.88, -- 1444
						0.08 -- 1444
					) -- 1444
				end -- 1444
				bi = bi + 1 -- 1419
			end -- 1419
		end -- 1419
		return -- 1447
	end -- 1447
	local c1 = Rect(stage.x, by, cardW, botH) -- 1451
	uiDraw:drawRect( -- 1452
		c1, -- 1452
		Color(14, 18, 28, 224) -- 1452
	) -- 1452
	uiInkDraw:drawRect( -- 1453
		c1, -- 1453
		Color(0, 0, 0, 0), -- 1453
		0.9, -- 1453
		toColor(PALETTE.cyanDim, 155) -- 1453
	) -- 1453
	local roleFlip = math.floor(self.time / 2.2) % 2 == 0 -- 1454
	drawInkTacticalFigure( -- 1455
		uiDraw, -- 1455
		uiInkDraw, -- 1455
		c1.x + 48, -- 1455
		c1.y + 20, -- 1455
		58, -- 1455
		"zhoushu", -- 1455
		"idle", -- 1455
		1, -- 1455
		roleFlip and 1 or 0.45 -- 1455
	) -- 1455
	drawInkTacticalFigure( -- 1456
		uiDraw, -- 1456
		uiInkDraw, -- 1456
		c1.x + 98, -- 1456
		c1.y + 20, -- 1456
		46, -- 1456
		"xiaoman", -- 1456
		"idle", -- 1456
		1, -- 1456
		roleFlip and 0.45 or 1 -- 1456
	) -- 1456
	local sealX = c1.x + 144 -- 1458
	local sealY = c1.y + botH - 44 -- 1459
	uiDraw:drawRect( -- 1460
		Rect(sealX, sealY - 13, 26, 26), -- 1460
		toColor(roleFlip and PALETTE.cyanDim or PALETTE.amberDim, 185) -- 1460
	) -- 1460
	uiInkDraw:drawRect( -- 1461
		Rect(sealX, sealY - 13, 26, 26), -- 1461
		Color(0, 0, 0, 0), -- 1461
		1.1, -- 1461
		toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore, 240) -- 1461
	) -- 1461
	texts:put( -- 1462
		"xs", -- 1462
		roleFlip and "戍" or "满", -- 1462
		sealX + 13, -- 1462
		sealY, -- 1462
		toColor(PALETTE.textBright), -- 1462
		0.5, -- 1462
		0.5, -- 1462
		"Center", -- 1462
		0, -- 1462
		1, -- 1462
		0.08 -- 1462
	) -- 1462
	texts:put( -- 1463
		"sm", -- 1463
		roleFlip and "当前控周戍" or "当前控小满", -- 1463
		sealX + 36, -- 1463
		sealY, -- 1463
		toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore), -- 1463
		0, -- 1463
		0.5, -- 1463
		"Left", -- 1463
		0.6, -- 1463
		0.98, -- 1463
		0.08 -- 1463
	) -- 1463
	texts:put( -- 1464
		"xs", -- 1464
		"顶栏印章标当前主角", -- 1464
		sealX, -- 1464
		c1.y + 42, -- 1464
		toColor(PALETTE.textMid), -- 1464
		0, -- 1464
		0.5, -- 1464
		"Left", -- 1464
		0.3, -- 1464
		0.9, -- 1464
		0.08 -- 1464
	) -- 1464
	local c2 = Rect(stage.x + cardW + cardGap, by, cardW, botH) -- 1467
	uiDraw:drawRect( -- 1468
		c2, -- 1468
		Color(14, 18, 28, 224) -- 1468
	) -- 1468
	uiInkDraw:drawRect( -- 1469
		c2, -- 1469
		Color(0, 0, 0, 0), -- 1469
		0.9, -- 1469
		toColor(PALETTE.amberDim, 160) -- 1469
	) -- 1469
	local m2x = c2.x + 54 -- 1470
	local m2y = c2.y + botH * 0.54 -- 1471
	fillRadialGlow( -- 1472
		uiGlow, -- 1472
		m2x, -- 1472
		m2y, -- 1472
		24 * pulse, -- 1472
		24 * pulse, -- 1472
		toColor(PALETTE.amberCore, 65), -- 1472
		Color(244, 234, 214, 0), -- 1472
		10 -- 1472
	) -- 1472
	drawDiamond( -- 1473
		uiInkDraw, -- 1473
		m2x, -- 1473
		m2y, -- 1473
		12, -- 1473
		12, -- 1473
		Color(14, 18, 26, 225), -- 1473
		1.4, -- 1473
		toColor(PALETTE.amberCore, 245) -- 1473
	) -- 1473
	drawDiamond( -- 1474
		uiInkDraw, -- 1474
		m2x, -- 1474
		m2y, -- 1474
		5, -- 1474
		5, -- 1474
		toColor(PALETTE.amberCore, 250) -- 1474
	) -- 1474
	texts:put( -- 1475
		"sm", -- 1475
		"画面内 · 青铜菱标", -- 1475
		c2.x + 96, -- 1475
		c2.y + botH - 44, -- 1475
		toColor(PALETTE.amberCore), -- 1475
		0, -- 1475
		0.5, -- 1475
		"Left", -- 1475
		0.6, -- 1475
		0.98, -- 1475
		0.08 -- 1475
	) -- 1475
	texts:put( -- 1476
		"xs", -- 1476
		"走到发光处即可交互", -- 1476
		c2.x + 96, -- 1476
		c2.y + 42, -- 1476
		toColor(PALETTE.textMid), -- 1476
		0, -- 1476
		0.5, -- 1476
		"Left", -- 1476
		0.3, -- 1476
		0.9, -- 1476
		0.08 -- 1476
	) -- 1476
	local c3 = Rect(stage.x + (cardW + cardGap) * 2, by, cardW, botH) -- 1479
	uiDraw:drawRect( -- 1480
		c3, -- 1480
		Color(14, 18, 28, 224) -- 1480
	) -- 1480
	uiInkDraw:drawRect( -- 1481
		c3, -- 1481
		Color(0, 0, 0, 0), -- 1481
		0.9, -- 1481
		toColor(PALETTE.cyanDim, 160) -- 1481
	) -- 1481
	local m3x = c3.x + 48 -- 1482
	local m3y = c3.y + botH * 0.54 -- 1483
	local nudge = math.sin(self.time * 4.5) * 4 -- 1484
	drawDiamond( -- 1485
		uiInkDraw, -- 1485
		m3x - 8, -- 1485
		m3y, -- 1485
		11, -- 1485
		11, -- 1485
		Color(14, 18, 26, 225), -- 1485
		1.3, -- 1485
		toColor(PALETTE.cyanCore, 235) -- 1485
	) -- 1485
	drawArrowSegment( -- 1486
		uiInkDraw, -- 1486
		m3x + 6, -- 1486
		m3y, -- 1486
		m3x + 30 + nudge, -- 1486
		m3y, -- 1486
		toColor(PALETTE.cyanCore, 245), -- 1486
		2 -- 1486
	) -- 1486
	texts:put( -- 1487
		"sm", -- 1487
		"画面外 · 约 12 步", -- 1487
		c3.x + 96, -- 1487
		c3.y + botH - 44, -- 1487
		toColor(PALETTE.cyanCore), -- 1487
		0, -- 1487
		0.5, -- 1487
		"Left", -- 1487
		0.6, -- 1487
		0.98, -- 1487
		0.08 -- 1487
	) -- 1487
	texts:put( -- 1488
		"xs", -- 1488
		"暂歇可随时开关辅助", -- 1488
		c3.x + 96, -- 1488
		c3.y + 42, -- 1488
		toColor(PALETTE.textMid), -- 1488
		0, -- 1488
		0.5, -- 1488
		"Left", -- 1488
		0.3, -- 1488
		0.88, -- 1488
		0.08 -- 1488
	) -- 1488
end -- 1300
function TutorialBookRenderer.prototype.drawPage3Combat(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout, portrait) -- 1492
	if portrait == nil then -- 1492
		portrait = false -- 1501
	end -- 1501
	local target = getActiveTarget() -- 1503
	local coverKey = target:keyTagFor("cover", mode, layout) -- 1504
	local fireKey = target:keyTagFor("fire", mode, layout) -- 1505
	local jumpKey = target:keyTagFor("jump", mode, layout) -- 1506
	local interKey = target:keyTagFor("interact", mode, layout) -- 1507
	local gap = portrait and 14 or 18 -- 1509
	local left -- 1510
	local rTop -- 1511
	local rBot -- 1512
	if portrait then -- 1512
		local topH = math.floor(stage.height * 0.46 + 0.5) -- 1515
		local rest = stage.height - topH - gap * 2 -- 1516
		local midH = math.floor(rest * 0.5) -- 1517
		left = Rect(stage.x, stage.y + stage.height - topH, stage.width, topH) -- 1518
		rTop = Rect(stage.x, stage.y + stage.height - topH - gap - midH, stage.width, midH) -- 1519
		rBot = Rect(stage.x, stage.y, stage.width, midH) -- 1520
	else -- 1520
		local leftW = math.floor(stage.width * 0.53 + 0.5) -- 1522
		local rightW = stage.width - leftW - gap -- 1523
		left = Rect(stage.x, stage.y, leftW, stage.height) -- 1524
		local halfH = math.floor((stage.height - gap) * 0.5) -- 1525
		rTop = Rect(stage.x + leftW + gap, stage.y + halfH + gap, rightW, stage.height - halfH - gap) -- 1526
		rBot = Rect(stage.x + leftW + gap, stage.y, rightW, halfH) -- 1527
	end -- 1527
	uiDraw:drawRect( -- 1531
		left, -- 1531
		Color(13, 17, 26, 232) -- 1531
	) -- 1531
	drawFiligreeCorners( -- 1532
		uiInkDraw, -- 1532
		uiArt, -- 1532
		"tut_p3_l", -- 1532
		left.x, -- 1532
		left.y, -- 1532
		left.width, -- 1532
		left.height, -- 1532
		PALETTE.cyanDim, -- 1532
		0.72, -- 1532
		22, -- 1532
		true, -- 1532
		2 -- 1532
	) -- 1532
	texts:put( -- 1533
		"md", -- 1533
		"红线亮起 · 背靠掩体挡枪", -- 1533
		left.x + 22, -- 1533
		left.y + left.height - 26, -- 1533
		toColor(PALETTE.textBright), -- 1533
		0, -- 1533
		0.5, -- 1533
		"Left", -- 1533
		1, -- 1533
		0.98, -- 1533
		0.08 -- 1533
	) -- 1533
	local cyc = self.time % 3.4 / 3.4 -- 1535
	local aiming = cyc < 0.48 -- 1536
	local firing = cyc >= 0.48 and cyc < 0.66 -- 1537
	local hitPhase = cyc >= 0.54 -- 1538
	local pad = 20 -- 1540
	local innerW = left.width - pad * 2 -- 1541
	local sceneH = math.floor((left.height - 102) * 0.5) -- 1542
	local topSceneY = left.y + 46 + sceneH + 12 -- 1543
	local botSceneY = left.y + 46 -- 1544
	uiDraw:drawRect( -- 1547
		Rect(left.x + pad, topSceneY, innerW, sceneH), -- 1547
		Color(12, 22, 22, 220) -- 1547
	) -- 1547
	uiInkDraw:drawRect( -- 1548
		Rect(left.x + pad, topSceneY, innerW, sceneH), -- 1548
		Color(0, 0, 0, 0), -- 1548
		1, -- 1548
		toColor(PALETTE.emeraldDim, 180) -- 1548
	) -- 1548
	local gTop = topSceneY + 18 -- 1549
	uiInkDraw:drawSegment( -- 1550
		Vec2(left.x + pad + 10, gTop), -- 1550
		Vec2(left.x + pad + innerW - 10, gTop), -- 1550
		1, -- 1550
		toColor(PALETTE.silkDim, 130) -- 1550
	) -- 1550
	local covX1 = left.x + pad + innerW * 0.46 -- 1552
	local enX1 = left.x + pad + innerW * 0.84 -- 1553
	local zsX1 = covX1 - 44 -- 1554
	drawInkTacticalProp( -- 1555
		uiDraw, -- 1555
		uiInkDraw, -- 1555
		covX1, -- 1555
		gTop, -- 1555
		52, -- 1555
		46, -- 1555
		"stone" -- 1555
	) -- 1555
	drawInkTacticalFigure( -- 1556
		uiDraw, -- 1556
		uiInkDraw, -- 1556
		zsX1, -- 1556
		gTop, -- 1556
		82, -- 1556
		"zhoushu", -- 1556
		"cover", -- 1556
		1 -- 1556
	) -- 1556
	drawInkTacticalFigure( -- 1557
		uiDraw, -- 1557
		uiInkDraw, -- 1557
		enX1, -- 1557
		gTop, -- 1557
		78, -- 1557
		"enemy", -- 1557
		"fire", -- 1557
		-1 -- 1557
	) -- 1557
	if aiming then -- 1557
		uiInkDraw:drawSegment( -- 1560
			Vec2(enX1 - 32, gTop + 56), -- 1560
			Vec2(covX1 + 26, gTop + 34), -- 1560
			1.5, -- 1560
			toColor(PALETTE.rouge, 215) -- 1560
		) -- 1560
	elseif firing then -- 1560
		drawDiamond( -- 1562
			uiInkDraw, -- 1562
			enX1 - 34, -- 1562
			gTop + 56, -- 1562
			6, -- 1562
			4, -- 1562
			toColor(PALETTE.amberCore, 245) -- 1562
		) -- 1562
		uiInkDraw:drawSegment( -- 1563
			Vec2(enX1 - 34, gTop + 56), -- 1563
			Vec2(covX1 + 26, gTop + 34), -- 1563
			2.4, -- 1563
			toColor(PALETTE.amberCore, 245) -- 1563
		) -- 1563
		drawDiamond( -- 1564
			uiInkDraw, -- 1564
			covX1 + 24, -- 1564
			gTop + 34, -- 1564
			7, -- 1564
			7, -- 1564
			toColor(PALETTE.amberCore, 240) -- 1564
		) -- 1564
		fillRadialGlow( -- 1565
			uiGlow, -- 1565
			covX1 + 24, -- 1565
			gTop + 34, -- 1565
			22, -- 1565
			22, -- 1565
			toColor(PALETTE.amberCore, 120), -- 1565
			Color(244, 234, 214, 0), -- 1565
			8 -- 1565
		) -- 1565
	end -- 1565
	uiInkDraw:drawArc( -- 1567
		Vec2(covX1 - 12, gTop + 36), -- 1567
		24, -- 1567
		-55, -- 1567
		55, -- 1567
		2.2, -- 1567
		toColor(PALETTE.emerald, hitPhase and 250 or 175) -- 1567
	) -- 1567
	drawFloatingKeyBadge( -- 1568
		uiInkDraw, -- 1568
		texts, -- 1568
		zsX1, -- 1568
		gTop + 88, -- 1568
		coverKey, -- 1568
		PALETTE.emerald, -- 1568
		aiming and 1 or 0.4 -- 1568
	) -- 1568
	drawVerdictBadge( -- 1569
		uiDraw, -- 1569
		uiInkDraw, -- 1569
		texts, -- 1569
		left.x + pad + 10, -- 1569
		topSceneY + sceneH - 34, -- 1569
		118, -- 1569
		26, -- 1569
		true, -- 1569
		"背面挡住", -- 1569
		hitPhase and 1 or 0.78 -- 1569
	) -- 1569
	uiDraw:drawRect( -- 1572
		Rect(left.x + pad, botSceneY, innerW, sceneH), -- 1572
		Color(24, 14, 18, 220) -- 1572
	) -- 1572
	uiInkDraw:drawRect( -- 1573
		Rect(left.x + pad, botSceneY, innerW, sceneH), -- 1573
		Color(0, 0, 0, 0), -- 1573
		1, -- 1573
		toColor(PALETTE.rougeSoft, 185) -- 1573
	) -- 1573
	local gBot = botSceneY + 18 -- 1574
	uiInkDraw:drawSegment( -- 1575
		Vec2(left.x + pad + 10, gBot), -- 1575
		Vec2(left.x + pad + innerW - 10, gBot), -- 1575
		1, -- 1575
		toColor(PALETTE.silkDim, 130) -- 1575
	) -- 1575
	local covX2 = left.x + pad + innerW * 0.34 -- 1577
	local zsX2 = covX2 + 46 -- 1578
	local enX2 = left.x + pad + innerW * 0.84 -- 1579
	drawInkTacticalProp( -- 1580
		uiDraw, -- 1580
		uiInkDraw, -- 1580
		covX2, -- 1580
		gBot, -- 1580
		52, -- 1580
		46, -- 1580
		"stone" -- 1580
	) -- 1580
	drawInkTacticalFigure( -- 1581
		uiDraw, -- 1581
		uiInkDraw, -- 1581
		zsX2, -- 1581
		gBot, -- 1581
		82, -- 1581
		"zhoushu", -- 1581
		hitPhase and "hit" or "cover", -- 1581
		1 -- 1581
	) -- 1581
	drawInkTacticalFigure( -- 1582
		uiDraw, -- 1582
		uiInkDraw, -- 1582
		enX2, -- 1582
		gBot, -- 1582
		78, -- 1582
		"enemy", -- 1582
		"fire", -- 1582
		-1 -- 1582
	) -- 1582
	if aiming then -- 1582
		uiInkDraw:drawSegment( -- 1585
			Vec2(enX2 - 32, gBot + 56), -- 1585
			Vec2(zsX2 + 12, gBot + 48), -- 1585
			1.6, -- 1585
			toColor(PALETTE.rouge, 235) -- 1585
		) -- 1585
	elseif firing then -- 1585
		drawDiamond( -- 1587
			uiInkDraw, -- 1587
			enX2 - 34, -- 1587
			gBot + 56, -- 1587
			6, -- 1587
			4, -- 1587
			toColor(PALETTE.amberCore, 245) -- 1587
		) -- 1587
		uiInkDraw:drawSegment( -- 1588
			Vec2(enX2 - 34, gBot + 56), -- 1588
			Vec2(zsX2 + 10, gBot + 48), -- 1588
			2.6, -- 1588
			toColor(PALETTE.rouge, 250) -- 1588
		) -- 1588
		fillRadialGlow( -- 1589
			uiGlow, -- 1589
			zsX2 + 8, -- 1589
			gBot + 48, -- 1589
			26, -- 1589
			26, -- 1589
			toColor(PALETTE.rouge, 140), -- 1589
			Color(182, 58, 56, 0), -- 1589
			8 -- 1589
		) -- 1589
	end -- 1589
	drawVerdictBadge( -- 1591
		uiDraw, -- 1591
		uiInkDraw, -- 1591
		texts, -- 1591
		left.x + pad + 10, -- 1591
		botSceneY + sceneH - 34, -- 1591
		118, -- 1591
		26, -- 1591
		false, -- 1591
		"正面挨枪", -- 1591
		hitPhase and 1 or 0.78 -- 1591
	) -- 1591
	texts:put( -- 1593
		"xs", -- 1593
		("站掩体背面按 [" .. coverKey) .. "] 贴靠 · 城门守住 4/5 血入双人线", -- 1593
		left.x + left.width * 0.5, -- 1593
		left.y + 22, -- 1593
		toColor(PALETTE.amberCore), -- 1593
		0.5, -- 1593
		0.5, -- 1593
		"Center", -- 1593
		0.4, -- 1593
		0.94, -- 1593
		0.08 -- 1593
	) -- 1593
	uiDraw:drawRect( -- 1596
		rTop, -- 1596
		Color(13, 17, 26, 232) -- 1596
	) -- 1596
	drawFiligreeCorners( -- 1597
		uiInkDraw, -- 1597
		uiArt, -- 1597
		"tut_p3_rt", -- 1597
		rTop.x, -- 1597
		rTop.y, -- 1597
		rTop.width, -- 1597
		rTop.height, -- 1597
		PALETTE.rougeSoft, -- 1597
		0.72, -- 1597
		18, -- 1597
		true, -- 1597
		2 -- 1597
	) -- 1597
	texts:put( -- 1598
		"sm", -- 1598
		"全向翻滚躲线 · 3D 瞄准反击", -- 1598
		rTop.x + 20, -- 1598
		rTop.y + rTop.height - 24, -- 1598
		toColor(PALETTE.textBright), -- 1598
		0, -- 1598
		0.5, -- 1598
		"Left", -- 1598
		0.8, -- 1598
		0.98, -- 1598
		0.08 -- 1598
	) -- 1598
	local gRT = rTop.y + 46 -- 1600
	uiInkDraw:drawSegment( -- 1601
		Vec2(rTop.x + 20, gRT), -- 1601
		Vec2(rTop.x + rTop.width - 20, gRT), -- 1601
		1, -- 1601
		toColor(PALETTE.silkDim, 130) -- 1601
	) -- 1601
	local rc = self.time % 3.6 / 3.6 -- 1602
	local rEnX = rTop.x + rTop.width * 0.78 -- 1603
	local rZsX = rTop.x + rTop.width * 0.24 -- 1604
	if rc < 0.26 then -- 1604
		uiInkDraw:drawSegment( -- 1606
			Vec2(rEnX - 30, gRT + 56), -- 1606
			Vec2(rZsX + 12, gRT + 56), -- 1606
			1.6, -- 1606
			toColor(PALETTE.rouge, 225) -- 1606
		) -- 1606
		drawInkTacticalFigure( -- 1607
			uiDraw, -- 1607
			uiInkDraw, -- 1607
			rZsX, -- 1607
			gRT, -- 1607
			80, -- 1607
			"zhoushu", -- 1607
			"idle", -- 1607
			1 -- 1607
		) -- 1607
		drawInkTacticalFigure( -- 1608
			uiDraw, -- 1608
			uiInkDraw, -- 1608
			rEnX, -- 1608
			gRT, -- 1608
			76, -- 1608
			"enemy", -- 1608
			"fire", -- 1608
			-1 -- 1608
		) -- 1608
		drawFloatingKeyBadge( -- 1609
			uiInkDraw, -- 1609
			texts, -- 1609
			rZsX, -- 1609
			gRT + 94, -- 1609
			jumpKey, -- 1609
			PALETTE.cyan, -- 1609
			1 -- 1609
		) -- 1609
	elseif rc < 0.54 then -- 1609
		local k = (rc - 0.26) / 0.28 -- 1611
		rZsX = rTop.x + rTop.width * (0.24 + 0.18 * k) -- 1612
		uiInkDraw:drawSegment( -- 1613
			Vec2(rEnX - 30, gRT + 56), -- 1613
			Vec2(rTop.x + 26, gRT + 56), -- 1613
			1.4, -- 1613
			toColor(PALETTE.rouge, 170) -- 1613
		) -- 1613
		drawInkTacticalFigure( -- 1614
			uiDraw, -- 1614
			uiInkDraw, -- 1614
			rZsX, -- 1614
			gRT, -- 1614
			80, -- 1614
			"zhoushu", -- 1614
			"roll", -- 1614
			1 -- 1614
		) -- 1614
		drawInkTacticalFigure( -- 1615
			uiDraw, -- 1615
			uiInkDraw, -- 1615
			rEnX, -- 1615
			gRT, -- 1615
			76, -- 1615
			"enemy", -- 1615
			"fire", -- 1615
			-1 -- 1615
		) -- 1615
	else -- 1615
		rZsX = rTop.x + rTop.width * 0.42 -- 1617
		local shot = rc < 0.74 -- 1618
		local down = rc > 0.64 -- 1619
		drawInkTacticalFigure( -- 1620
			uiDraw, -- 1620
			uiInkDraw, -- 1620
			rZsX, -- 1620
			gRT, -- 1620
			80, -- 1620
			"zhoushu", -- 1620
			shot and "fire" or "idle", -- 1620
			1 -- 1620
		) -- 1620
		drawInkTacticalFigure( -- 1621
			uiDraw, -- 1621
			uiInkDraw, -- 1621
			rEnX, -- 1621
			gRT, -- 1621
			76, -- 1621
			"enemy", -- 1621
			down and "down" or "fire", -- 1621
			-1 -- 1621
		) -- 1621
		if shot then -- 1621
			drawDiamond( -- 1623
				uiInkDraw, -- 1623
				rZsX + 46, -- 1623
				gRT + 56, -- 1623
				6, -- 1623
				4, -- 1623
				toColor(PALETTE.amberCore, 245) -- 1623
			) -- 1623
			uiInkDraw:drawSegment( -- 1624
				Vec2(rZsX + 48, gRT + 56), -- 1624
				Vec2(rEnX - 12, gRT + (down and 20 or 54)), -- 1624
				2.2, -- 1624
				toColor(PALETTE.amberCore, 245) -- 1624
			) -- 1624
		end -- 1624
		drawFloatingKeyBadge( -- 1626
			uiInkDraw, -- 1626
			texts, -- 1626
			rZsX, -- 1626
			gRT + 94, -- 1626
			fireKey, -- 1626
			PALETTE.rouge, -- 1626
			shot and 1 or 0.4 -- 1626
		) -- 1626
	end -- 1626
	texts:put( -- 1628
		"xs", -- 1628
		((("[" .. jumpKey) .. "] 无敌翻滚  ·  [") .. fireKey) .. "] 瞄射敌兵/火药桶", -- 1628
		rTop.x + rTop.width * 0.5, -- 1628
		rTop.y + 20, -- 1628
		toColor(PALETTE.textMid), -- 1628
		0.5, -- 1628
		0.5, -- 1628
		"Center", -- 1628
		0.4, -- 1628
		0.92, -- 1628
		0.08 -- 1628
	) -- 1628
	uiDraw:drawRect( -- 1631
		rBot, -- 1631
		Color(13, 17, 26, 232) -- 1631
	) -- 1631
	drawFiligreeCorners( -- 1632
		uiInkDraw, -- 1632
		uiArt, -- 1632
		"tut_p3_rb", -- 1632
		rBot.x, -- 1632
		rBot.y, -- 1632
		rBot.width, -- 1632
		rBot.height, -- 1632
		PALETTE.amberDim, -- 1632
		0.72, -- 1632
		18, -- 1632
		true, -- 1632
		2 -- 1632
	) -- 1632
	local subGap = 12 -- 1633
	local subW = (rBot.width - 32 - subGap) * 0.5 -- 1634
	local subX1 = rBot.x + 16 -- 1635
	local subX2 = subX1 + subW + subGap -- 1636
	local gRB = rBot.y + 46 -- 1637
	uiInkDraw:drawSegment( -- 1638
		Vec2(subX1 + subW + subGap * 0.5, rBot.y + 16), -- 1638
		Vec2(subX1 + subW + subGap * 0.5, rBot.y + rBot.height - 16), -- 1638
		0.8, -- 1638
		toColor(PALETTE.silkDim, 110) -- 1638
	) -- 1638
	texts:put( -- 1641
		"sm", -- 1641
		"推红布车入窝", -- 1641
		subX1 + subW * 0.5, -- 1641
		rBot.y + rBot.height - 22, -- 1641
		toColor(PALETTE.amberCore), -- 1641
		0.5, -- 1641
		0.5, -- 1641
		"Center", -- 1641
		0.6, -- 1641
		0.96, -- 1641
		0.08 -- 1641
	) -- 1641
	uiInkDraw:drawSegment( -- 1642
		Vec2(subX1 + 8, gRB), -- 1642
		Vec2(subX1 + subW - 8, gRB), -- 1642
		1, -- 1642
		toColor(PALETTE.silkDim, 130) -- 1642
	) -- 1642
	local pc = self.time % 3.2 / 3.2 -- 1643
	local pushFrac = math.min(1, pc / 0.68) -- 1644
	local dockX = subX1 + subW * 0.76 -- 1645
	drawThinRing( -- 1646
		uiInkDraw, -- 1646
		Vec2(dockX, gRB + 8), -- 1646
		15, -- 1646
		1.6, -- 1646
		toColor(PALETTE.amberCore, 215) -- 1646
	) -- 1646
	local cartX = subX1 + subW * 0.44 + (dockX - (subX1 + subW * 0.44)) * pushFrac -- 1647
	drawInkTacticalProp( -- 1648
		uiDraw, -- 1648
		uiInkDraw, -- 1648
		cartX, -- 1648
		gRB, -- 1648
		54, -- 1648
		38, -- 1648
		"cart" -- 1648
	) -- 1648
	drawInkTacticalFigure( -- 1649
		uiDraw, -- 1649
		uiInkDraw, -- 1649
		cartX - 38, -- 1649
		gRB, -- 1649
		74, -- 1649
		"zhoushu", -- 1649
		"push", -- 1649
		1, -- 1649
		1, -- 1649
		self.time * 1.4 -- 1649
	) -- 1649
	if pushFrac >= 0.98 then -- 1649
		drawCheckMark( -- 1651
			uiInkDraw, -- 1651
			dockX, -- 1651
			gRB + 54, -- 1651
			7, -- 1651
			toColor(PALETTE.emerald, 245) -- 1651
		) -- 1651
	end -- 1651
	texts:put( -- 1653
		"xs", -- 1653
		("握柄 [" .. interKey) .. "] 推入", -- 1653
		subX1 + subW * 0.5, -- 1653
		rBot.y + 20, -- 1653
		toColor(PALETTE.textMid), -- 1653
		0.5, -- 1653
		0.5, -- 1653
		"Center", -- 1653
		0.3, -- 1653
		0.9, -- 1653
		0.08 -- 1653
	) -- 1653
	texts:put( -- 1656
		"sm", -- 1656
		"安抚受惊小满", -- 1656
		subX2 + subW * 0.5, -- 1656
		rBot.y + rBot.height - 22, -- 1656
		toColor(PALETTE.emerald), -- 1656
		0.5, -- 1656
		0.5, -- 1656
		"Center", -- 1656
		0.6, -- 1656
		0.96, -- 1656
		0.08 -- 1656
	) -- 1656
	uiInkDraw:drawSegment( -- 1657
		Vec2(subX2 + 8, gRB), -- 1657
		Vec2(subX2 + subW - 8, gRB), -- 1657
		1, -- 1657
		toColor(PALETTE.silkDim, 130) -- 1657
	) -- 1657
	local cc = self.time % 3.2 / 3.2 -- 1658
	local calmed = cc > 0.65 -- 1659
	local xmX = subX2 + subW * 0.68 -- 1660
	local czsX = subX2 + subW * 0.32 -- 1661
	drawInkTacticalFigure( -- 1662
		uiDraw, -- 1662
		uiInkDraw, -- 1662
		xmX, -- 1662
		gRB, -- 1662
		56, -- 1662
		"xiaoman", -- 1662
		calmed and "idle" or "fear", -- 1662
		-1 -- 1662
	) -- 1662
	drawInkTacticalFigure( -- 1663
		uiDraw, -- 1663
		uiInkDraw, -- 1663
		czsX, -- 1663
		gRB, -- 1663
		74, -- 1663
		"zhoushu", -- 1663
		calmed and "idle" or "knock", -- 1663
		1 -- 1663
	) -- 1663
	if not calmed then -- 1663
		local d = 0 -- 1665
		do -- 1665
			d = 0 -- 1666
			while d < 3 do -- 1666
				drawDiamond( -- 1667
					uiInkDraw, -- 1667
					xmX - 16 + d * 16, -- 1667
					gRB + 86, -- 1667
					4.5, -- 1667
					4.5, -- 1667
					toColor(PALETTE.rouge, 235) -- 1667
				) -- 1667
				d = d + 1 -- 1666
			end -- 1666
		end -- 1666
		local tapFlash = math.floor(cc * 10) % 2 == 0 and 1 or 0.3 -- 1669
		drawFloatingKeyBadge( -- 1670
			uiInkDraw, -- 1670
			texts, -- 1670
			czsX + 18, -- 1670
			gRB + 104, -- 1670
			interKey .. " x2", -- 1670
			PALETTE.amberCore, -- 1670
			tapFlash -- 1670
		) -- 1670
	else -- 1670
		drawCheckMark( -- 1672
			uiInkDraw, -- 1672
			xmX, -- 1672
			gRB + 86, -- 1672
			7.5, -- 1672
			toColor(PALETTE.emerald, 245) -- 1672
		) -- 1672
	end -- 1672
	texts:put( -- 1674
		"xs", -- 1674
		("走近连按两下 [" .. interKey) .. "]", -- 1674
		subX2 + subW * 0.5, -- 1674
		rBot.y + 20, -- 1674
		toColor(PALETTE.textMid), -- 1674
		0.5, -- 1674
		0.5, -- 1674
		"Center", -- 1674
		0.3, -- 1674
		0.9, -- 1674
		0.08 -- 1674
	) -- 1674
end -- 1492
function TutorialBookRenderer.prototype.drawPage4Stealth(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout, portrait) -- 1678
	if portrait == nil then -- 1678
		portrait = false -- 1687
	end -- 1687
	local target = getActiveTarget() -- 1689
	local crouchKey = target:keyTagFor("crouch", mode, layout) -- 1690
	local interKey = target:keyTagFor("interact", mode, layout) -- 1691
	local aimKey = target:keyTagFor("aim", mode, layout) -- 1692
	local gap = 18 -- 1694
	local left -- 1695
	local right -- 1696
	if portrait then -- 1696
		local halfH = math.floor((stage.height - gap) * 0.5) -- 1699
		left = Rect(stage.x, stage.y + halfH + gap, stage.width, stage.height - halfH - gap) -- 1700
		right = Rect(stage.x, stage.y, stage.width, halfH) -- 1701
	else -- 1701
		local halfW = math.floor((stage.width - gap) * 0.5) -- 1703
		left = Rect(stage.x, stage.y, halfW, stage.height) -- 1704
		right = Rect(stage.x + halfW + gap, stage.y, stage.width - halfW - gap, stage.height) -- 1705
	end -- 1705
	uiDraw:drawRect( -- 1709
		left, -- 1709
		Color(13, 17, 26, 232) -- 1709
	) -- 1709
	drawFiligreeCorners( -- 1710
		uiInkDraw, -- 1710
		uiArt, -- 1710
		"tut_p4_l", -- 1710
		left.x, -- 1710
		left.y, -- 1710
		left.width, -- 1710
		left.height, -- 1710
		PALETTE.emeraldDim, -- 1710
		0.72, -- 1710
		22, -- 1710
		true, -- 1710
		2 -- 1710
	) -- 1710
	texts:put( -- 1711
		"md", -- 1711
		"压低脚步 · 蹲下钻低处", -- 1711
		left.x + 22, -- 1711
		left.y + left.height - 26, -- 1711
		toColor(PALETTE.textBright), -- 1711
		0, -- 1711
		0.5, -- 1711
		"Left", -- 1711
		1, -- 1711
		0.98, -- 1711
		0.08 -- 1711
	) -- 1711
	local pad = 20 -- 1714
	local innerW = left.width - pad * 2 -- 1715
	local topSubH = math.floor((left.height - 96) * 0.48) -- 1716
	local topSubY = left.y + left.height - 50 - topSubH -- 1717
	uiDraw:drawRect( -- 1718
		Rect(left.x + pad, topSubY, innerW, topSubH), -- 1718
		Color(11, 15, 22, 224) -- 1718
	) -- 1718
	uiInkDraw:drawRect( -- 1719
		Rect(left.x + pad, topSubY, innerW, topSubH), -- 1719
		Color(0, 0, 0, 0), -- 1719
		0.9, -- 1719
		toColor(PALETTE.emeraldDim, 145) -- 1719
	) -- 1719
	local gNoise = topSubY + 56 -- 1721
	local activePose = math.floor(self.time / 1.4) % 3 -- 1722
	local pulse = 0.85 + 0.15 * math.sin(self.time * 6) -- 1723
	local colW = innerW / 3 -- 1724
	local poses = {{pose = "run", r = 34, col = PALETTE.rouge, label = "跑 · 易惊敌"}, {pose = "idle", r = 22, col = PALETTE.amber, label = mode == "kbm" and "SHIFT 轻步" or "轻推摇杆"}, {pose = "crouch", r = 12, col = PALETTE.emerald, label = crouchKey .. " 蹲走"}} -- 1725
	local pi = 0 -- 1730
	do -- 1730
		pi = 0 -- 1731
		while pi < 3 do -- 1731
			local pSpec = poses[pi + 1] -- 1732
			local px = left.x + pad + colW * (pi + 0.5) -- 1733
			local focus = pi == activePose -- 1734
			local rr = pSpec.r * (focus and pulse or 0.92) -- 1735
			drawThinRing( -- 1736
				uiInkDraw, -- 1736
				Vec2(px, gNoise + 6), -- 1736
				rr, -- 1736
				focus and 2 or 1.3, -- 1736
				toColor(pSpec.col, focus and 245 or 140) -- 1736
			) -- 1736
			drawInkTacticalFigure( -- 1737
				uiDraw, -- 1737
				uiInkDraw, -- 1737
				px, -- 1737
				gNoise + 4, -- 1737
				56, -- 1737
				"xiaoman", -- 1737
				pSpec.pose, -- 1737
				1, -- 1737
				focus and 1 or 0.62, -- 1737
				self.time * 1.5 -- 1737
			) -- 1737
			texts:put( -- 1738
				"xs", -- 1738
				pSpec.label, -- 1738
				px, -- 1738
				topSubY + 14, -- 1738
				toColor(focus and PALETTE.textBright or pSpec.col), -- 1738
				0.5, -- 1738
				0.5, -- 1738
				"Center", -- 1738
				0.2, -- 1738
				focus and 0.98 or 0.86, -- 1738
				0.08 -- 1738
			) -- 1738
			pi = pi + 1 -- 1731
		end -- 1731
	end -- 1731
	local botSubY = left.y + 44 -- 1742
	local botSubH = topSubY - botSubY - 14 -- 1743
	uiDraw:drawRect( -- 1744
		Rect(left.x + pad, botSubY, innerW, botSubH), -- 1744
		Color(11, 15, 22, 224) -- 1744
	) -- 1744
	uiInkDraw:drawRect( -- 1745
		Rect(left.x + pad, botSubY, innerW, botSubH), -- 1745
		Color(0, 0, 0, 0), -- 1745
		0.9, -- 1745
		toColor(PALETTE.cyanDim, 145) -- 1745
	) -- 1745
	local gDuck = botSubY + 26 -- 1747
	local tableCx = left.x + left.width * 0.5 -- 1748
	uiInkDraw:drawSegment( -- 1749
		Vec2(left.x + pad + 14, gDuck), -- 1749
		Vec2(left.x + pad + innerW - 14, gDuck), -- 1749
		1, -- 1749
		toColor(PALETTE.silkDim, 130) -- 1749
	) -- 1749
	drawInkTacticalProp( -- 1750
		uiDraw, -- 1750
		uiInkDraw, -- 1750
		tableCx, -- 1750
		gDuck, -- 1750
		136, -- 1750
		66, -- 1750
		"table" -- 1750
	) -- 1750
	local dc = self.time % 3.6 / 3.6 -- 1752
	local xStart = left.x + pad + 54 -- 1753
	local xEnd = left.x + pad + innerW - 54 -- 1754
	local mx = xStart + (xEnd - xStart) * math.min(1, dc / 0.82) -- 1755
	local under = mx > tableCx - 86 and mx < tableCx + 86 -- 1756
	drawInkTacticalFigure( -- 1757
		uiDraw, -- 1757
		uiInkDraw, -- 1757
		mx, -- 1757
		gDuck, -- 1757
		62, -- 1757
		"xiaoman", -- 1757
		under and "crouch" or "run", -- 1757
		1, -- 1757
		1, -- 1757
		self.time * 1.8 -- 1757
	) -- 1757
	if under then -- 1757
		drawFloatingKeyBadge( -- 1759
			uiInkDraw, -- 1759
			texts, -- 1759
			mx, -- 1759
			gDuck + 82, -- 1759
			crouchKey, -- 1759
			PALETTE.emerald, -- 1759
			1 -- 1759
		) -- 1759
	elseif dc >= 0.82 then -- 1759
		drawCheckMark( -- 1761
			uiInkDraw, -- 1761
			mx, -- 1761
			gDuck + 86, -- 1761
			7.5, -- 1761
			toColor(PALETTE.emerald, 245) -- 1761
		) -- 1761
	end -- 1761
	texts:put( -- 1764
		"xs", -- 1764
		("按 [" .. crouchKey) .. "] 蹲下钻桌底 / 矮洞，避开敌人视线", -- 1764
		left.x + left.width * 0.5, -- 1764
		left.y + 20, -- 1764
		toColor(PALETTE.amberCore), -- 1764
		0.5, -- 1764
		0.5, -- 1764
		"Center", -- 1764
		0.3, -- 1764
		0.92, -- 1764
		0.08 -- 1764
	) -- 1764
	uiDraw:drawRect( -- 1767
		right, -- 1767
		Color(13, 17, 26, 232) -- 1767
	) -- 1767
	drawFiligreeCorners( -- 1768
		uiInkDraw, -- 1768
		uiArt, -- 1768
		"tut_p4_r", -- 1768
		right.x, -- 1768
		right.y, -- 1768
		right.width, -- 1768
		right.height, -- 1768
		PALETTE.amberDim, -- 1768
		0.72, -- 1768
		22, -- 1768
		true, -- 1768
		2 -- 1768
	) -- 1768
	texts:put( -- 1769
		"md", -- 1769
		"丢瓶砸铁盆 · 声东击西", -- 1769
		right.x + 22, -- 1769
		right.y + right.height - 26, -- 1769
		toColor(PALETTE.textBright), -- 1769
		0, -- 1769
		0.5, -- 1769
		"Left", -- 1769
		1, -- 1769
		0.98, -- 1769
		0.08 -- 1769
	) -- 1769
	local rPad = 20 -- 1771
	local rInW = right.width - rPad * 2 -- 1772
	local sceneY = right.y + 114 -- 1773
	local sceneH = right.height - 166 -- 1774
	uiDraw:drawRect( -- 1775
		Rect(right.x + rPad, sceneY, rInW, sceneH), -- 1775
		Color(11, 15, 22, 224) -- 1775
	) -- 1775
	uiInkDraw:drawRect( -- 1776
		Rect(right.x + rPad, sceneY, rInW, sceneH), -- 1776
		Color(0, 0, 0, 0), -- 1776
		0.9, -- 1776
		toColor(PALETTE.amberDim, 150) -- 1776
	) -- 1776
	local gThrow = sceneY + 38 -- 1778
	uiInkDraw:drawSegment( -- 1779
		Vec2(right.x + rPad + 12, gThrow), -- 1779
		Vec2(right.x + rPad + rInW - 12, gThrow), -- 1779
		1.1, -- 1779
		toColor(PALETTE.silkDim, 145) -- 1779
	) -- 1779
	local xmX = right.x + rPad + rInW * 0.14 -- 1781
	local softX = right.x + rPad + rInW * 0.34 -- 1782
	local brickX = right.x + rPad + rInW * 0.51 -- 1783
	local basinX = right.x + rPad + rInW * 0.68 -- 1784
	local guardHomeX = right.x + rPad + rInW * 0.87 -- 1785
	drawInkTacticalProp( -- 1788
		uiDraw, -- 1788
		uiInkDraw, -- 1788
		xmX - 28, -- 1788
		gThrow + 16, -- 1788
		32, -- 1788
		28, -- 1788
		"rack" -- 1788
	) -- 1788
	drawInkTacticalProp( -- 1789
		uiDraw, -- 1789
		uiInkDraw, -- 1789
		softX, -- 1789
		gThrow - 2, -- 1789
		52, -- 1789
		12, -- 1789
		"soft" -- 1789
	) -- 1789
	drawInkTacticalProp( -- 1790
		uiDraw, -- 1790
		uiInkDraw, -- 1790
		brickX, -- 1790
		gThrow - 2, -- 1790
		52, -- 1790
		12, -- 1790
		"brick" -- 1790
	) -- 1790
	local tc = self.time % 4.4 / 4.4 -- 1792
	local landed = tc >= 0.46 -- 1793
	drawInkTacticalProp( -- 1794
		uiDraw, -- 1794
		uiInkDraw, -- 1794
		basinX, -- 1794
		gThrow + 10, -- 1794
		44, -- 1794
		24, -- 1794
		landed and "basin_tilt" or "basin" -- 1794
	) -- 1794
	local arcPeak = math.min(130, sceneH - 96) -- 1797
	local k = 0 -- 1798
	do -- 1798
		k = 0 -- 1799
		while k < 12 do -- 1799
			do -- 1799
				if k % 2 ~= 0 then -- 1799
					goto __continue210 -- 1800
				end -- 1800
				local t0 = k / 12 -- 1801
				local t1 = (k + 1) / 12 -- 1802
				local px0 = xmX + 16 + (basinX - (xmX + 16)) * t0 -- 1803
				local py0 = gThrow + 46 + math.sin(t0 * math.pi) * arcPeak -- 1804
				local px1 = xmX + 16 + (basinX - (xmX + 16)) * t1 -- 1805
				local py1 = gThrow + 46 + math.sin(t1 * math.pi) * arcPeak -- 1806
				uiInkDraw:drawSegment( -- 1807
					Vec2(px0, py0), -- 1807
					Vec2(px1, py1), -- 1807
					1.4, -- 1807
					toColor(PALETTE.amberCore, tc < 0.46 and 215 or 80) -- 1807
				) -- 1807
			end -- 1807
			::__continue210:: -- 1807
			k = k + 1 -- 1799
		end -- 1799
	end -- 1799
	if tc < 0.24 then -- 1799
		drawInkTacticalFigure( -- 1812
			uiDraw, -- 1812
			uiInkDraw, -- 1812
			xmX, -- 1812
			gThrow, -- 1812
			62, -- 1812
			"xiaoman", -- 1812
			"idle", -- 1812
			1 -- 1812
		) -- 1812
		drawFloatingKeyBadge( -- 1813
			uiInkDraw, -- 1813
			texts, -- 1813
			xmX + 24, -- 1813
			gThrow + 84, -- 1813
			aimKey, -- 1813
			PALETTE.amberCore, -- 1813
			1 -- 1813
		) -- 1813
	elseif tc < 0.46 then -- 1813
		drawInkTacticalFigure( -- 1815
			uiDraw, -- 1815
			uiInkDraw, -- 1815
			xmX, -- 1815
			gThrow, -- 1815
			62, -- 1815
			"xiaoman", -- 1815
			"fire", -- 1815
			1 -- 1815
		) -- 1815
		local fly = (tc - 0.24) / 0.22 -- 1816
		local bx = xmX + 16 + (basinX - (xmX + 16)) * fly -- 1817
		local by = gThrow + 46 + math.sin(fly * math.pi) * arcPeak -- 1818
		drawInkTacticalProp( -- 1819
			uiDraw, -- 1819
			uiInkDraw, -- 1819
			bx, -- 1819
			by, -- 1819
			14, -- 1819
			18, -- 1819
			"bottle" -- 1819
		) -- 1819
	else -- 1819
		drawInkTacticalFigure( -- 1821
			uiDraw, -- 1821
			uiInkDraw, -- 1821
			xmX + 20 * math.min(1, (tc - 0.46) / 0.35), -- 1821
			gThrow, -- 1821
			62, -- 1821
			"xiaoman", -- 1821
			"crouch", -- 1821
			1, -- 1821
			1, -- 1821
			self.time * 1.6 -- 1821
		) -- 1821
		local ringT = math.min(1, (tc - 0.46) / 0.4) -- 1823
		local r1 = 12 + ringT * 38 -- 1824
		local r2 = 6 + math.max(0, ringT - 0.22) * 34 -- 1825
		local alpha = math.floor(235 * (1 - ringT * 0.72) + 0.5) -- 1826
		fillRadialGlow( -- 1827
			uiGlow, -- 1827
			basinX, -- 1827
			gThrow + 12, -- 1827
			34, -- 1827
			24, -- 1827
			toColor( -- 1827
				PALETTE.amberCore, -- 1827
				math.floor(95 * (1 - ringT * 0.6) + 0.5) -- 1827
			), -- 1827
			Color(244, 234, 214, 0), -- 1827
			10 -- 1827
		) -- 1827
		drawThinRing( -- 1828
			uiInkDraw, -- 1828
			Vec2(basinX, gThrow + 12), -- 1828
			r1, -- 1828
			2, -- 1828
			toColor(PALETTE.amberCore, alpha) -- 1828
		) -- 1828
		if ringT > 0.22 then -- 1828
			drawThinRing( -- 1830
				uiInkDraw, -- 1830
				Vec2(basinX, gThrow + 12), -- 1830
				r2, -- 1830
				1.6, -- 1830
				toColor(PALETTE.amber, alpha) -- 1830
			) -- 1830
		end -- 1830
	end -- 1830
	local gX = guardHomeX -- 1835
	local gPose = "idle" -- 1836
	local gFacing = -1 -- 1837
	if tc >= 0.52 and tc < 0.66 then -- 1837
		texts:put( -- 1839
			"md", -- 1839
			"?", -- 1839
			gX, -- 1839
			gThrow + 92, -- 1839
			toColor(PALETTE.amberCore), -- 1839
			0.5, -- 1839
			0.5, -- 1839
			"Center", -- 1839
			0, -- 1839
			1, -- 1839
			0.08 -- 1839
		) -- 1839
	elseif tc >= 0.66 then -- 1839
		local walk = math.min(1, (tc - 0.66) / 0.28) -- 1841
		gX = guardHomeX - (guardHomeX - (basinX + 34)) * walk -- 1842
		gPose = "run" -- 1843
		texts:put( -- 1844
			"sm", -- 1844
			"?", -- 1844
			gX, -- 1844
			gThrow + 92, -- 1844
			toColor(PALETTE.amberCore), -- 1844
			0.5, -- 1844
			0.5, -- 1844
			"Center", -- 1844
			0, -- 1844
			0.92, -- 1844
			0.08 -- 1844
		) -- 1844
	end -- 1844
	drawInkTacticalFigure( -- 1846
		uiDraw, -- 1846
		uiInkDraw, -- 1846
		gX, -- 1846
		gThrow, -- 1846
		74, -- 1846
		"scavenger", -- 1846
		gPose, -- 1846
		gFacing, -- 1846
		1, -- 1846
		self.time * 1.4 -- 1846
	) -- 1846
	local legY = right.y + 68 -- 1849
	local legW = (rInW - 16) / 3 -- 1850
	local function drawMatPill(idx, title, accent, best) -- 1851
		local px = right.x + rPad + idx * (legW + 8) -- 1852
		uiDraw:drawRect( -- 1853
			Rect(px, legY, legW, 34), -- 1853
			best and Color(34, 28, 18, 232) or Color(16, 20, 30, 210) -- 1853
		) -- 1853
		uiInkDraw:drawRect( -- 1854
			Rect(px, legY, legW, 34), -- 1854
			Color(0, 0, 0, 0), -- 1854
			best and 1.35 or 0.85, -- 1854
			toColor(accent, best and 240 or 145) -- 1854
		) -- 1854
		texts:put( -- 1855
			"xs", -- 1855
			title, -- 1855
			px + legW * 0.5, -- 1855
			legY + 17, -- 1855
			toColor(best and PALETTE.amberCore or accent), -- 1855
			0.5, -- 1855
			0.5, -- 1855
			"Center", -- 1855
			0.3, -- 1855
			best and 0.98 or 0.9, -- 1855
			0.08 -- 1855
		) -- 1855
	end -- 1851
	drawMatPill(0, "软土 · 无声", PALETTE.textDim, false) -- 1857
	drawMatPill(1, "砖地 · 响一声", PALETTE.cyanCore, false) -- 1858
	drawMatPill(2, "铁盆 · 双响最久", PALETTE.amberCore, true) -- 1859
	texts:put( -- 1861
		"xs", -- 1861
		((("[" .. interKey) .. "] 拾瓶  ·  按住 [") .. aimKey) .. "] 瞄准松手投出", -- 1861
		right.x + right.width * 0.5, -- 1861
		right.y + 26, -- 1861
		toColor(PALETTE.amberCore), -- 1861
		0.5, -- 1861
		0.5, -- 1861
		"Center", -- 1861
		0.3, -- 1861
		0.94, -- 1861
		0.08 -- 1861
	) -- 1861
end -- 1678
--- 随用随教轻示范卡「知道了」按钮的舞台 UI 坐标矩形（供绘制与触屏直点热区共用同一几何）。
function ____exports.computeJitTipCloseRect(uiW, uiH, safe, kind) -- 1872
	local cardW = 316 -- 1873
	local cardH = kind == "reload" and 252 or 220 -- 1874
	local cardX = uiW - cardW - 22 - safe.right -- 1875
	local cardY = uiH - 76 - safe.top - cardH -- 1876
	return Rect(cardX + cardW - 74, cardY + cardH - 34, 62, 22) -- 1877
end -- 1872
____exports.JitTipCardRenderer = __TS__Class() -- 1892
local JitTipCardRenderer = ____exports.JitTipCardRenderer -- 1892
JitTipCardRenderer.name = "JitTipCardRenderer" -- 1892
function JitTipCardRenderer.prototype.____constructor(self) -- 1892
	self.activeKind = nil -- 1893
	self.elapsed = 0 -- 1894
	self.demoIdx = 0 -- 1895
	self.demoManual = false -- 1896
end -- 1892
function JitTipCardRenderer.prototype.show(self, kind) -- 1898
	if self.activeKind == kind then -- 1898
		return -- 1899
	end -- 1899
	self.activeKind = kind -- 1900
	self.elapsed = 0 -- 1901
	self.demoIdx = 0 -- 1902
	self.demoManual = false -- 1903
end -- 1898
function JitTipCardRenderer.prototype.dismiss(self) -- 1906
	self.activeKind = nil -- 1907
	self.elapsed = 0 -- 1908
end -- 1906
function JitTipCardRenderer.prototype.updateAndDraw(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, uiW, uiH, onSound) -- 1911
	if self.activeKind == nil then -- 1911
		return "none" -- 1922
	end -- 1922
	self.elapsed = self.elapsed + math.min( -- 1924
		0.05, -- 1924
		math.max(0, inp.dt) -- 1924
	) -- 1924
	if self.elapsed >= 18 then -- 1924
		self:dismiss() -- 1927
		return "dismissed" -- 1928
	end -- 1928
	local isReload = self.activeKind == "reload" -- 1931
	local cardW = 316 -- 1932
	local cardH = isReload and 252 or 220 -- 1933
	local slideT = math.min(1, self.elapsed / 0.24) -- 1934
	local ease = 1 - (1 - slideT) * (1 - slideT) -- 1935
	local targetX = uiW - cardW - 22 - inp.safe.right -- 1936
	local cardX = targetX + (1 - ease) * 72 -- 1937
	local cardY = uiH - 76 - inp.safe.top - cardH -- 1938
	local cardRect = Rect(cardX, cardY, cardW, cardH) -- 1939
	local closeBox = ____exports.computeJitTipCloseRect(uiW, uiH, inp.safe, self.activeKind) -- 1941
	local closeHover = inp.inside and closeBox:containsPoint(inp.pointer) -- 1942
	if inp.click and closeHover then -- 1942
		if onSound ~= nil then -- 1942
			onSound("confirm") -- 1945
		end -- 1945
		self:dismiss() -- 1946
		return "dismissed" -- 1947
	end -- 1947
	uiDraw:drawRect( -- 1951
		cardRect, -- 1951
		Color(13, 17, 27, 236) -- 1951
	) -- 1951
	drawFiligreeCorners( -- 1952
		uiInkDraw, -- 1952
		uiArt, -- 1952
		"jit_tip_frame", -- 1952
		cardX, -- 1952
		cardY, -- 1952
		cardW, -- 1952
		cardH, -- 1952
		PALETTE.amberCore, -- 1952
		0.82, -- 1952
		18, -- 1952
		true, -- 1952
		5 -- 1952
	) -- 1952
	uiDraw:drawRect( -- 1955
		closeBox, -- 1955
		Color(26, 32, 46, closeHover and 240 or 195) -- 1955
	) -- 1955
	uiInkDraw:drawRect( -- 1956
		closeBox, -- 1956
		Color(0, 0, 0, 0), -- 1956
		0.9, -- 1956
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 220) -- 1956
	) -- 1956
	texts:put( -- 1957
		"xs", -- 1957
		"知道了", -- 1957
		closeBox.x + closeBox.width * 0.5, -- 1957
		closeBox.y + closeBox.height * 0.5, -- 1957
		toColor(closeHover and PALETTE.amberCore or PALETTE.textBright), -- 1957
		0.5, -- 1957
		0.5, -- 1957
		"Center", -- 1957
		0.2, -- 1957
		0.92, -- 1957
		0.08 -- 1957
	) -- 1957
	if isReload then -- 1957
		texts:put( -- 1960
			"sm", -- 1960
			"新招 · 慢时换弹", -- 1960
			cardX + 16, -- 1960
			cardY + cardH - 23, -- 1960
			toColor(PALETTE.amberCore), -- 1960
			0, -- 1960
			0.5, -- 1960
			"Left", -- 1960
			0.8, -- 1960
			0.98, -- 1960
			0.08 -- 1960
		) -- 1960
		drawHairline( -- 1961
			uiInkDraw, -- 1961
			uiArt, -- 1961
			"jit_div", -- 1961
			cardX + cardW * 0.5, -- 1961
			cardY + cardH - 42, -- 1961
			cardW - 28, -- 1961
			PALETTE.silkDim, -- 1961
			0.5, -- 1961
			false, -- 1961
			2 -- 1961
		) -- 1961
		local pillW = math.floor((cardW - 40) / 3) -- 1963
		local pillY = cardY + 42 -- 1964
		local pillBoxes = {} -- 1965
		local i = 0 -- 1966
		do -- 1966
			i = 0 -- 1967
			while i < #RELOAD_DEMO_PATHS do -- 1967
				pillBoxes[#pillBoxes + 1] = Rect(cardX + 14 + i * (pillW + 6), pillY, pillW, 24) -- 1968
				i = i + 1 -- 1967
			end -- 1967
		end -- 1967
		local hitPill = hitRectIndex(pillBoxes, inp.pointer, inp.inside) -- 1970
		local consumed = false -- 1971
		if inp.click and hitPill >= 0 then -- 1971
			self.demoIdx = hitPill -- 1973
			self.demoManual = true -- 1974
			consumed = true -- 1975
			if onSound ~= nil then -- 1975
				onSound("hover") -- 1976
			end -- 1976
		end -- 1976
		local cycle = 2.6 -- 1979
		if not self.demoManual then -- 1979
			self.demoIdx = math.floor(self.elapsed / cycle) % #RELOAD_DEMO_PATHS -- 1981
		end -- 1981
		local demoProg = self.elapsed % cycle / cycle -- 1983
		drawReloadGridDemo( -- 1985
			uiDraw, -- 1985
			uiInkDraw, -- 1985
			uiArt, -- 1985
			uiGlow, -- 1985
			texts, -- 1985
			cardX + cardW * 0.5, -- 1985
			cardY + 134, -- 1985
			36, -- 1985
			self.demoIdx, -- 1985
			demoProg, -- 1985
			"jit_gl" -- 1985
		) -- 1985
		do -- 1985
			i = 0 -- 1987
			while i < #RELOAD_DEMO_PATHS do -- 1987
				local pb = pillBoxes[i + 1] -- 1988
				local d = RELOAD_DEMO_PATHS[i + 1] -- 1989
				local active = i == self.demoIdx -- 1990
				uiDraw:drawRect( -- 1991
					pb, -- 1991
					active and Color(28, 34, 48, 238) or Color(16, 20, 30, 195) -- 1991
				) -- 1991
				uiInkDraw:drawRect( -- 1992
					pb, -- 1992
					Color(0, 0, 0, 0), -- 1992
					active and 1.25 or 0.8, -- 1992
					toColor(d.col, active and 240 or 140) -- 1992
				) -- 1992
				texts:put( -- 1993
					"xs", -- 1993
					d.shortTag, -- 1993
					pb.x + pb.width * 0.5, -- 1993
					pb.y + pb.height * 0.5, -- 1993
					toColor(active and PALETTE.textBright or d.col), -- 1993
					0.5, -- 1993
					0.5, -- 1993
					"Center", -- 1993
					0.2, -- 1993
					0.94, -- 1993
					0.08 -- 1993
				) -- 1993
				i = i + 1 -- 1987
			end -- 1987
		end -- 1987
		local rKey = reloadKeyTextFor(inp.mode, inp.layout) -- 1996
		texts:put( -- 1997
			"xs", -- 1997
			("按 [" .. rKey) .. "] 开盘 · 左下连到右上", -- 1997
			cardX + cardW * 0.5, -- 1997
			cardY + 20, -- 1997
			toColor(PALETTE.textMid), -- 1997
			0.5, -- 1997
			0.5, -- 1997
			"Center", -- 1997
			0.3, -- 1997
			0.92, -- 1997
			0.08 -- 1997
		) -- 1997
		if consumed or inp.click and inp.inside and cardRect:containsPoint(inp.pointer) then -- 1997
			return "consumed" -- 1999
		end -- 1999
		return "none" -- 2001
	end -- 2001
	texts:put( -- 2005
		"sm", -- 2005
		"山腰工台 · 改制火铳", -- 2005
		cardX + 16, -- 2005
		cardY + cardH - 23, -- 2005
		toColor(PALETTE.amberCore), -- 2005
		0, -- 2005
		0.5, -- 2005
		"Left", -- 2005
		0.8, -- 2005
		0.98, -- 2005
		0.08 -- 2005
	) -- 2005
	drawHairline( -- 2006
		uiInkDraw, -- 2006
		uiArt, -- 2006
		"jit_div", -- 2006
		cardX + cardW * 0.5, -- 2006
		cardY + cardH - 42, -- 2006
		cardW - 28, -- 2006
		PALETTE.silkDim, -- 2006
		0.5, -- 2006
		false, -- 2006
		2 -- 2006
	) -- 2006
	local row1Y = cardY + cardH - 86 -- 2008
	local row2Y = cardY + cardH - 144 -- 2009
	local function drawRecipeRow(ry, matGlyph, tag, label, accent, key) -- 2010
		uiDraw:drawRect( -- 2011
			Rect(cardX + 14, ry - 22, cardW - 28, 46), -- 2011
			Color(18, 22, 32, 220) -- 2011
		) -- 2011
		uiInkDraw:drawRect( -- 2012
			Rect(cardX + 14, ry - 22, cardW - 28, 46), -- 2012
			Color(0, 0, 0, 0), -- 2012
			0.9, -- 2012
			toColor(accent, 155) -- 2012
		) -- 2012
		drawReloadPatternGlyph( -- 2013
			uiInkDraw, -- 2013
			cardX + 38, -- 2013
			ry, -- 2013
			10, -- 2013
			matGlyph, -- 2013
			accent, -- 2013
			0.96, -- 2013
			uiArt, -- 2013
			key .. "_m", -- 2013
			4 -- 2013
		) -- 2013
		drawArrowSegment( -- 2014
			uiInkDraw, -- 2014
			cardX + 58, -- 2014
			ry, -- 2014
			cardX + 82, -- 2014
			ry, -- 2014
			toColor(accent, 230), -- 2014
			1.6 -- 2014
		) -- 2014
		uiInkDraw:drawSegment( -- 2016
			Vec2(cardX + 94, ry - 2), -- 2016
			Vec2(cardX + 148, ry + 1), -- 2016
			3, -- 2016
			toColor(accent, 230) -- 2016
		) -- 2016
		uiInkDraw:drawSegment( -- 2017
			Vec2(cardX + 94, ry - 2), -- 2017
			Vec2(cardX + 88, ry - 9), -- 2017
			2.8, -- 2017
			toColor(PALETTE.amber, 210) -- 2017
		) -- 2017
		texts:put( -- 2018
			"xs", -- 2018
			tag, -- 2018
			cardX + 122, -- 2018
			ry + 11, -- 2018
			toColor(PALETTE.textDim), -- 2018
			0.5, -- 2018
			0.5, -- 2018
			"Center", -- 2018
			0.2, -- 2018
			0.85, -- 2018
			0.06 -- 2018
		) -- 2018
		texts:put( -- 2019
			"xs", -- 2019
			label, -- 2019
			cardX + 162, -- 2019
			ry, -- 2019
			toColor(accent), -- 2019
			0, -- 2019
			0.5, -- 2019
			"Left", -- 2019
			0.3, -- 2019
			0.96, -- 2019
			0.08 -- 2019
		) -- 2019
	end -- 2010
	drawRecipeRow( -- 2021
		row1Y, -- 2021
		"light", -- 2021
		"木筹", -- 2021
		"引路灯铳 · 强灯纹", -- 2021
		PALETTE.amberCore, -- 2021
		"jit_cr_1" -- 2021
	) -- 2021
	drawRecipeRow( -- 2022
		row2Y, -- 2022
		"echo", -- 2022
		"铃筹", -- 2022
		"回声铳 · 强铃纹", -- 2022
		PALETTE.cyanCore, -- 2022
		"jit_cr_2" -- 2022
	) -- 2022
	local interKey = getActiveTarget():keyTagFor("interact", inp.mode, inp.layout) -- 2024
	texts:put( -- 2025
		"xs", -- 2025
		("走近工台按 [" .. interKey) .. "] 改制并当场试射", -- 2025
		cardX + cardW * 0.5, -- 2025
		cardY + 24, -- 2025
		toColor(PALETTE.textMid), -- 2025
		0.5, -- 2025
		0.5, -- 2025
		"Center", -- 2025
		0.3, -- 2025
		0.92, -- 2025
		0.08 -- 2025
	) -- 2025
	if inp.click and inp.inside and cardRect:containsPoint(inp.pointer) then -- 2025
		return "consumed" -- 2028
	end -- 2028
	return "none" -- 2030
end -- 1911
return ____exports -- 1911