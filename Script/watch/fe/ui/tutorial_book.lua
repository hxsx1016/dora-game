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
--- 迷你浮空键帽标签（绘制在 uiInkDraw + texts 上，位于实机精灵上方）
local function drawFloatingKeyBadge(uiInkDraw, texts, cx, cy, label, accent, pulse) -- 225
	if pulse == nil then -- 225
		pulse = 1 -- 232
	end -- 232
	local w = math.max( -- 234
		36, -- 234
		math.min(118, #label * 11 + 18) -- 234
	) -- 234
	local h = 23 -- 235
	drawSilkKeycap( -- 236
		uiInkDraw, -- 236
		texts, -- 236
		cx - w * 0.5, -- 236
		cy - h * 0.5, -- 236
		w, -- 236
		h, -- 236
		label, -- 236
		accent, -- 236
		0.95, -- 236
		pulse > 0.55 -- 236
	) -- 236
end -- 225
local function drawLeaderCallout(uiInkDraw, texts, ax, ay, tx, ty, label, accent, align, active) -- 239
	local col = toColor(accent, active and 245 or 175) -- 251
	uiInkDraw:drawDot( -- 252
		Vec2(ax, ay), -- 252
		active and 3.2 or 2.2, -- 252
		col -- 252
	) -- 252
	uiInkDraw:drawSegment( -- 253
		Vec2(ax, ay), -- 253
		Vec2(tx, ty), -- 253
		active and 1.5 or 0.95, -- 253
		col -- 253
	) -- 253
	local anchorX = align == "Left" and 0 or (align == "Right" and 1 or 0.5) -- 254
	local ox = align == "Left" and 6 or (align == "Right" and -6 or 0) -- 255
	local oy = align == "Center" and (ty >= ay and 10 or -10) or 0 -- 256
	texts:put( -- 257
		"xs", -- 258
		label, -- 259
		tx + ox, -- 260
		ty + oy, -- 261
		toColor(active and PALETTE.textBright or accent, active and 255 or 225), -- 262
		anchorX, -- 263
		0.5, -- 264
		align, -- 265
		0.4, -- 266
		active and 1 or 0.9, -- 267
		0.08 -- 268
	) -- 268
end -- 239
--- 绘制通用 3×3 动态连线换弹盘（供局内轻示范卡与暂歇速查浮层共用）
local function drawReloadGridDemo(uiDraw, uiInkDraw, uiArt, uiGlow, texts, gcx, gcy, gridStep, demoIdx, demoProg, keyPrefix) -- 273
	local activeDemo = RELOAD_DEMO_PATHS[demoIdx % #RELOAD_DEMO_PATHS + 1] -- 286
	local function cellPos(id) -- 287
		local col = id % 3 -- 288
		local row = math.floor(id / 3) -- 289
		return {x = gcx + (col - 1) * gridStep, y = gcy + (row - 1) * gridStep} -- 290
	end -- 287
	local cid = 0 -- 294
	do -- 294
		cid = 0 -- 295
		while cid < 9 do -- 295
			local pt = cellPos(cid) -- 296
			local inPath = __TS__ArrayIndexOf(activeDemo.cells, cid) >= 0 -- 297
			local col = cid == 0 and PALETTE.emerald or (cid == 8 and PALETTE.amberCore or (inPath and activeDemo.col or PALETTE.silkDim)) -- 298
			uiDraw:drawRect( -- 299
				Rect(pt.x - 14, pt.y - 14, 28, 28), -- 299
				Color(16, 20, 30, 232) -- 299
			) -- 299
			uiInkDraw:drawRect( -- 300
				Rect(pt.x - 14, pt.y - 14, 28, 28), -- 300
				Color(0, 0, 0, 0), -- 300
				inPath and 1.4 or 0.85, -- 300
				toColor(col, inPath and 240 or 140) -- 300
			) -- 300
			cid = cid + 1 -- 295
		end -- 295
	end -- 295
	local segTotal = #activeDemo.cells - 1 -- 304
	local drawnSegs = math.min(segTotal, demoProg * (segTotal + 1.15)) -- 305
	local s = 0 -- 306
	do -- 306
		s = 0 -- 307
		while s < segTotal do -- 307
			local frac = math.max( -- 308
				0, -- 308
				math.min(1, drawnSegs - s) -- 308
			) -- 308
			if frac <= 0.01 then -- 308
				break -- 309
			end -- 309
			local p0 = cellPos(activeDemo.cells[s + 1]) -- 310
			local p1 = cellPos(activeDemo.cells[s + 1 + 1]) -- 311
			local ex = p0.x + (p1.x - p0.x) * frac -- 312
			local ey = p0.y + (p1.y - p0.y) * frac -- 313
			uiInkDraw:drawSegment( -- 314
				Vec2(p0.x, p0.y), -- 314
				Vec2(ex, ey), -- 314
				2.8, -- 314
				toColor(activeDemo.col, 240) -- 314
			) -- 314
			fillRadialGlow( -- 315
				uiGlow, -- 315
				ex, -- 315
				ey, -- 315
				14, -- 315
				14, -- 315
				toColor(activeDemo.col, 68), -- 315
				Color(244, 234, 214, 0), -- 315
				8 -- 315
			) -- 315
			s = s + 1 -- 307
		end -- 307
	end -- 307
	do -- 307
		cid = 0 -- 319
		while cid < 9 do -- 319
			local pt = cellPos(cid) -- 320
			if cid == 4 then -- 320
				drawReloadPatternGlyph( -- 322
					uiInkDraw, -- 322
					pt.x, -- 322
					pt.y, -- 322
					9.5, -- 322
					"echo", -- 322
					PALETTE.cyanCore, -- 322
					0.96, -- 322
					uiArt, -- 322
					keyPrefix .. "_bell", -- 322
					5 -- 322
				) -- 322
			elseif cid == 2 then -- 322
				drawReloadPatternGlyph( -- 324
					uiInkDraw, -- 324
					pt.x, -- 324
					pt.y, -- 324
					9.5, -- 324
					"light", -- 324
					PALETTE.amberCore, -- 324
					0.96, -- 324
					uiArt, -- 324
					keyPrefix .. "_lamp", -- 324
					5 -- 324
				) -- 324
			elseif cid == 6 then -- 324
				drawReloadPatternGlyph( -- 326
					uiInkDraw, -- 326
					pt.x, -- 326
					pt.y, -- 326
					9.5, -- 326
					"knockback", -- 326
					PALETTE.rouge, -- 326
					0.96, -- 326
					uiArt, -- 326
					keyPrefix .. "_push", -- 326
					5 -- 326
				) -- 326
			elseif cid == 0 then -- 326
				drawDiamond( -- 328
					uiInkDraw, -- 328
					pt.x, -- 328
					pt.y, -- 328
					5, -- 328
					5, -- 328
					toColor(PALETTE.emerald, 245) -- 328
				) -- 328
				texts:put( -- 329
					"xs", -- 329
					"起", -- 329
					pt.x - 22, -- 329
					pt.y, -- 329
					toColor(PALETTE.emerald), -- 329
					1, -- 329
					0.5, -- 329
					"Right", -- 329
					0, -- 329
					0.9, -- 329
					0.08 -- 329
				) -- 329
			elseif cid == 8 then -- 329
				drawDiamond( -- 331
					uiInkDraw, -- 331
					pt.x, -- 331
					pt.y, -- 331
					5, -- 331
					5, -- 331
					toColor(PALETTE.amberCore, 245) -- 331
				) -- 331
				texts:put( -- 332
					"xs", -- 332
					"终", -- 332
					pt.x + 22, -- 332
					pt.y, -- 332
					toColor(PALETTE.amberCore), -- 332
					0, -- 332
					0.5, -- 332
					"Left", -- 332
					0, -- 332
					0.9, -- 332
					0.08 -- 332
				) -- 332
			end -- 332
			cid = cid + 1 -- 319
		end -- 319
	end -- 319
end -- 273
local function reloadKeyTextFor(mode, layout) -- 337
	if mode == "touch" then -- 337
		return "换弹钮" -- 338
	end -- 338
	if mode == "gamepad" then -- 338
		return layout == "nintendo" and "A / R3" or "B / R3" -- 339
	end -- 339
	return "Q / 右键" -- 340
end -- 337
local function actionKeyTextFor(action, mode, layout) -- 343
	local target = getActiveTarget() -- 344
	if action == "move" then -- 344
		return mode == "kbm" and "WASD" or "左摇杆" -- 345
	end -- 345
	if action == "cover" then -- 345
		if mode == "touch" then -- 345
			return "掩体 / 内圈" -- 347
		end -- 347
		return target:keyTagFor("cover", mode, layout) -- 348
	end -- 348
	if action == "fire" then -- 348
		if mode == "kbm" then -- 348
			return "鼠标左键" -- 351
		end -- 351
		if mode == "touch" then -- 351
			return "拖屏 / 开火" -- 352
		end -- 352
		return target:keyTagFor("fire", mode, layout) -- 353
	end -- 353
	if action == "interact" then -- 353
		return target:keyTagFor("interact", mode, layout) -- 355
	end -- 355
	if action == "jump" then -- 355
		return target:keyTagFor("jump", mode, layout) -- 356
	end -- 356
	return target:keyTagFor("crouch", mode, layout) -- 357
end -- 343
____exports.TutorialBookRenderer = __TS__Class() -- 364
local TutorialBookRenderer = ____exports.TutorialBookRenderer -- 364
TutorialBookRenderer.name = "TutorialBookRenderer" -- 364
function TutorialBookRenderer.prototype.____constructor(self) -- 364
	self.page = 0 -- 365
	self.modeTab = "kbm" -- 366
	self.modeTabManual = false -- 367
	self.selectedActionIdx = 0 -- 369
	self.actionManual = false -- 370
	self.showReloadOverlay = false -- 372
	self.reloadDemoIdx = 0 -- 373
	self.reloadDemoManual = false -- 374
	self.time = 0 -- 375
end -- 364
function TutorialBookRenderer.prototype.reset(self, defaultMode) -- 377
	self.page = 0 -- 378
	if defaultMode ~= nil then -- 378
		self.modeTab = defaultMode -- 380
	end -- 380
	self.modeTabManual = false -- 382
	self.selectedActionIdx = 0 -- 383
	self.actionManual = false -- 384
	self.showReloadOverlay = false -- 385
	self.reloadDemoIdx = 0 -- 386
	self.reloadDemoManual = false -- 387
end -- 377
function TutorialBookRenderer.prototype.updateAndDraw(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, canLaunchStage, backLabel, onSound) -- 390
	if backLabel == nil then -- 390
		backLabel = "返回标题" -- 400
	end -- 400
	self.time = self.time + math.min( -- 403
		0.05, -- 403
		math.max(0, inp.dt) -- 403
	) -- 403
	local target = getActiveTarget() -- 404
	local modeTabs = target.controlsGuideTabs -- 405
	local hasMultiModes = #modeTabs > 1 -- 406
	if not self.modeTabManual or __TS__ArrayFindIndex( -- 406
		modeTabs, -- 407
		function(____, t) return t.mode == self.modeTab end -- 407
	) < 0 then -- 407
		self.modeTab = __TS__ArrayFindIndex( -- 408
			modeTabs, -- 408
			function(____, t) return t.mode == inp.mode end -- 408
		) >= 0 and inp.mode or modeTabs[1].mode -- 408
	end -- 408
	if self.showReloadOverlay then -- 408
		self:drawReloadCheatSheetOverlay( -- 413
			inp, -- 413
			uiDraw, -- 413
			uiInkDraw, -- 413
			uiArt, -- 413
			uiGlow, -- 413
			texts, -- 413
			w, -- 413
			h, -- 413
			onSound -- 413
		) -- 413
		return "none" -- 414
	end -- 414
	local portrait = h >= w * 1.35 -- 417
	local marginX = portrait and math.max( -- 418
		18, -- 419
		math.min( -- 419
			44, -- 419
			10 + math.max(inp.safe.left, inp.safe.right) -- 419
		) -- 419
	) or math.max( -- 419
		56, -- 420
		44 + math.max(inp.safe.left, inp.safe.right) -- 420
	) -- 420
	local topHeadY = portrait and h - math.max(10, inp.safe.top * 0.55) - 26 or h - 50 - inp.safe.top * 0.35 -- 421
	local modeTabW = portrait and 0 or 72 -- 424
	local modeTabH = portrait and 30 or 26 -- 425
	local modeTabGap = portrait and 8 or 8 -- 426
	local modeBoxes = {} -- 427
	local ctaW = canLaunchStage and (portrait and math.min( -- 428
		150, -- 428
		math.floor(w * 0.3) -- 428
	) or 162) or 0 -- 428
	local ctaH = portrait and 36 or 34 -- 429
	local ctaX = w - marginX - ctaW -- 430
	local ctaY = topHeadY - ctaH * 0.5 -- 431
	local ctaBox = Rect(ctaX, ctaY, ctaW, ctaH) -- 432
	local ctaHover = canLaunchStage and inp.inside and ctaBox:containsPoint(inp.pointer) -- 433
	if hasMultiModes then -- 433
		local n = #modeTabs -- 436
		local portraitTabW = math.floor((w - marginX * 2 - modeTabGap * (n - 1)) / n) -- 437
		local totalModeW = portrait and portraitTabW * n + modeTabGap * (n - 1) or modeTabW * n + modeTabGap * (n - 1) -- 438
		local rightAnchor = portrait and marginX + totalModeW or (canLaunchStage and ctaX - 16 or w - marginX) -- 441
		local modeStartX = portrait and marginX or rightAnchor - totalModeW -- 442
		local modeY = topHeadY - (portrait and 84 or modeTabH * 0.5) -- 443
		local k = 0 -- 444
		do -- 444
			k = 0 -- 445
			while k < n do -- 445
				modeBoxes[#modeBoxes + 1] = Rect(modeStartX + ((portrait and portraitTabW or modeTabW) + modeTabGap) * k, modeY, portrait and portraitTabW or modeTabW, modeTabH) -- 446
				k = k + 1 -- 445
			end -- 445
		end -- 445
	end -- 445
	local hitMode = hitRectIndex(modeBoxes, inp.pointer, inp.inside) -- 449
	if hasMultiModes then -- 449
		if inp.click and hitMode >= 0 then -- 449
			if self.modeTab ~= modeTabs[hitMode + 1].mode and onSound ~= nil then -- 449
				onSound("toggle") -- 452
			end -- 452
			self.modeTab = modeTabs[hitMode + 1].mode -- 453
			self.modeTabManual = true -- 454
		elseif inp.prevTab then -- 454
			local cur = __TS__ArrayFindIndex( -- 456
				modeTabs, -- 456
				function(____, t) return t.mode == self.modeTab end -- 456
			) -- 456
			self.modeTab = modeTabs[((cur >= 0 and cur or 0) + #modeTabs - 1) % #modeTabs + 1].mode -- 457
			self.modeTabManual = true -- 458
			if onSound ~= nil then -- 458
				onSound("toggle") -- 459
			end -- 459
		elseif inp.nextTab then -- 459
			local cur = __TS__ArrayFindIndex( -- 461
				modeTabs, -- 461
				function(____, t) return t.mode == self.modeTab end -- 461
			) -- 461
			self.modeTab = modeTabs[((cur >= 0 and cur or 0) + 1) % #modeTabs + 1].mode -- 462
			self.modeTabManual = true -- 463
			if onSound ~= nil then -- 463
				onSound("toggle") -- 464
			end -- 464
		end -- 464
	end -- 464
	local pageBarY = topHeadY - (portrait and 138 or 56) -- 469
	local pageCount = #____exports.TUTORIAL_BOOK_PAGES -- 470
	local pageGap = portrait and 8 or 12 -- 471
	local pageBarW = portrait and w - marginX * 2 or math.min(w - marginX * 2, 640) -- 472
	local pageTabW = (pageBarW - pageGap * (pageCount - 1)) / pageCount -- 473
	local pageStartX = marginX -- 474
	local pageTabH = portrait and 34 or 30 -- 475
	local pageBoxes = {} -- 476
	local pi = 0 -- 477
	do -- 477
		pi = 0 -- 478
		while pi < pageCount do -- 478
			pageBoxes[#pageBoxes + 1] = Rect(pageStartX + pi * (pageTabW + pageGap), pageBarY, pageTabW, pageTabH) -- 479
			pi = pi + 1 -- 478
		end -- 478
	end -- 478
	local hitPage = hitRectIndex(pageBoxes, inp.pointer, inp.inside) -- 481
	local footerY = portrait and math.max(268, inp.safe.bottom + 268) + 8 or 32 + inp.safe.bottom * 0.4 -- 484
	local backRowY = portrait and footerY + 56 or footerY -- 487
	local backBox = Rect(marginX - 4, backRowY - 6, 210, 38) -- 488
	local backHover = inp.inside and backBox:containsPoint(inp.pointer) -- 489
	local navBtnW = portrait and math.floor((w - marginX * 2 - 20) / 3) or 104 -- 490
	local navBtnH = portrait and 44 or 30 -- 491
	local prevBox = portrait and Rect(marginX, footerY, navBtnW, navBtnH) or Rect(w * 0.5 - navBtnW - 34, footerY - 2, navBtnW, navBtnH) -- 492
	local nextBox = portrait and Rect(w - marginX - navBtnW, footerY, navBtnW, navBtnH) or Rect(w * 0.5 + 34, footerY - 2, navBtnW, navBtnH) -- 495
	local prevHover = inp.inside and prevBox:containsPoint(inp.pointer) -- 498
	local nextHover = inp.inside and nextBox:containsPoint(inp.pointer) -- 499
	local showReloadBtn = not canLaunchStage and inp.allowReloadCheatSheet == true -- 502
	local reloadBtnW = portrait and 128 or 122 -- 503
	local reloadBtnBox = portrait and Rect(w - marginX - reloadBtnW, backRowY - 2, reloadBtnW, 30) or Rect(w - marginX - reloadBtnW, footerY - 2, reloadBtnW, 30) -- 504
	local reloadBtnHover = showReloadBtn and inp.inside and reloadBtnBox:containsPoint(inp.pointer) -- 507
	if inp.back or inp.rightClick or inp.click and backHover then -- 507
		if onSound ~= nil then -- 507
			onSound("back") -- 511
		end -- 511
		return "back" -- 512
	end -- 512
	if canLaunchStage and inp.click and ctaHover then -- 512
		if onSound ~= nil then -- 512
			onSound("start") -- 515
		end -- 515
		return "startTutorial" -- 516
	end -- 516
	if showReloadBtn and (inp.click and reloadBtnHover or inp.up) then -- 516
		self.showReloadOverlay = true -- 520
		self.reloadDemoManual = false -- 521
		if onSound ~= nil then -- 521
			onSound("confirm") -- 522
		end -- 522
		return "none" -- 523
	end -- 523
	if inp.click and hitPage >= 0 then -- 523
		if self.page ~= hitPage and onSound ~= nil then -- 523
			onSound("hover") -- 526
		end -- 526
		self.page = hitPage -- 527
	elseif inp.left or inp.swipeRight or inp.wheelY > 0.25 or inp.click and prevHover then -- 527
		self.page = (self.page + pageCount - 1) % pageCount -- 529
		if onSound ~= nil then -- 529
			onSound("hover") -- 530
		end -- 530
	elseif inp.right or inp.swipeLeft or inp.wheelY < -0.25 or inp.click and nextHover then -- 530
		self.page = (self.page + 1) % pageCount -- 532
		if onSound ~= nil then -- 532
			onSound("hover") -- 533
		end -- 533
	elseif inp.confirm and not (inp.click and (hitMode >= 0 or hitPage >= 0 or prevHover or nextHover or ctaHover or reloadBtnHover)) then -- 533
		local suppressPage1ClickConfirm = self.page == 0 and inp.click -- 536
		if not suppressPage1ClickConfirm then -- 536
			if self.page < pageCount - 1 then -- 536
				self.page = self.page + 1 -- 539
				if onSound ~= nil then -- 539
					onSound("hover") -- 540
				end -- 540
			elseif canLaunchStage then -- 540
				if onSound ~= nil then -- 540
					onSound("start") -- 542
				end -- 542
				return "startTutorial" -- 543
			else -- 543
				if onSound ~= nil then -- 543
					onSound("back") -- 545
				end -- 545
				return "back" -- 546
			end -- 546
		end -- 546
	end -- 546
	uiDraw:drawRect( -- 552
		Rect(0, 0, w, h), -- 552
		Color(9, 12, 19, 228) -- 552
	) -- 552
	texts:put( -- 553
		"banner", -- 553
		"新手教程", -- 553
		marginX, -- 553
		topHeadY, -- 553
		toColor(PALETTE.textBright), -- 553
		0, -- 553
		0.5, -- 553
		"Left", -- 553
		portrait and 2.6 or 4, -- 553
		0.98, -- 553
		0.1 -- 553
	) -- 553
	local curPageMeta = ____exports.TUTORIAL_BOOK_PAGES[self.page + 1] -- 554
	if portrait then -- 554
		texts:put( -- 556
			"xs", -- 556
			curPageMeta.fullTitle, -- 556
			marginX, -- 556
			topHeadY - (portrait and 24 or 30), -- 556
			toColor(PALETTE.amberCore), -- 556
			0, -- 556
			0.5, -- 556
			"Left", -- 556
			1, -- 556
			0.92, -- 556
			0.08 -- 556
		) -- 556
	else -- 556
		texts:put( -- 558
			"xs", -- 558
			curPageMeta.fullTitle, -- 558
			marginX + 208, -- 558
			topHeadY - 3, -- 558
			toColor(PALETTE.amberCore), -- 558
			0, -- 558
			0.5, -- 558
			"Left", -- 558
			1, -- 558
			0.92, -- 558
			0.08 -- 558
		) -- 558
	end -- 558
	drawHairline( -- 560
		uiInkDraw, -- 560
		uiArt, -- 560
		"tut_top_line", -- 560
		w * 0.5, -- 560
		topHeadY - (portrait and 56 or 23), -- 560
		w - marginX * 2, -- 560
		PALETTE.silkDim, -- 560
		0.55, -- 560
		false, -- 560
		2 -- 560
	) -- 560
	if hasMultiModes then -- 560
		local ti = 0 -- 564
		do -- 564
			ti = 0 -- 565
			while ti < #modeBoxes do -- 565
				local tb = modeBoxes[ti + 1] -- 566
				local active = self.modeTab == modeTabs[ti + 1].mode -- 567
				local hover = hitMode == ti -- 568
				uiDraw:drawRect( -- 569
					tb, -- 569
					active and toColor(PALETTE.cyanDim, 145) or Color(14, 18, 28, hover and 190 or 135) -- 569
				) -- 569
				uiInkDraw:drawRect( -- 570
					tb, -- 571
					Color(0, 0, 0, 0), -- 572
					0.95, -- 573
					toColor(active and PALETTE.cyanCore or (hover and PALETTE.textBright or PALETTE.silkDim), active and 235 or 150) -- 574
				) -- 574
				texts:put( -- 576
					"xs", -- 576
					modeTabs[ti + 1].label, -- 576
					tb.x + tb.width * 0.5, -- 576
					tb.y + tb.height * 0.5, -- 576
					toColor(active and PALETTE.textBright or PALETTE.textMid), -- 576
					0.5, -- 576
					0.5, -- 576
					"Center", -- 576
					0.6, -- 576
					active and 0.98 or 0.84, -- 576
					0.08 -- 576
				) -- 576
				ti = ti + 1 -- 565
			end -- 565
		end -- 565
	end -- 565
	if canLaunchStage then -- 565
		local breathe = 0.78 + 0.22 * math.sin(self.time * 3) -- 582
		fillRadialGlow( -- 583
			uiGlow, -- 583
			ctaX + ctaW * 0.5, -- 583
			ctaY + ctaH * 0.5, -- 583
			ctaW * 0.62, -- 583
			28, -- 583
			toColor(PALETTE.rouge, (ctaHover and 88 or 50) * breathe), -- 583
			Color(182, 58, 56, 0), -- 583
			12 -- 583
		) -- 583
		uiDraw:drawRect( -- 584
			ctaBox, -- 584
			toColor(ctaHover and PALETTE.rouge or PALETTE.rougeSoft, ctaHover and 238 or 208) -- 584
		) -- 584
		uiInkDraw:drawRect( -- 585
			ctaBox, -- 585
			Color(0, 0, 0, 0), -- 585
			1.25, -- 585
			toColor(PALETTE.crimsonCore, 238) -- 585
		) -- 585
		texts:put( -- 586
			"sm", -- 586
			"开始新手演练", -- 586
			ctaX + ctaW * 0.5, -- 586
			ctaY + ctaH * 0.5, -- 586
			toColor(PALETTE.sealText), -- 586
			0.5, -- 586
			0.5, -- 586
			"Center", -- 586
			1.4, -- 586
			1, -- 586
			0.08 -- 586
		) -- 586
	end -- 586
	do -- 586
		pi = 0 -- 590
		while pi < pageCount do -- 590
			local pb = pageBoxes[pi + 1] -- 591
			local active = self.page == pi -- 592
			local hover = hitPage == pi -- 593
			uiDraw:drawRect( -- 594
				pb, -- 594
				active and toColor(PALETTE.rougeSoft, 168) or Color(14, 18, 28, hover and 185 or 138) -- 594
			) -- 594
			uiInkDraw:drawRect( -- 595
				pb, -- 596
				Color(0, 0, 0, 0), -- 597
				active and 1.3 or 0.8, -- 598
				toColor(active and PALETTE.rouge or (hover and PALETTE.silkLine or PALETTE.silkDim), active and 240 or 145) -- 599
			) -- 599
			texts:put( -- 601
				"xs", -- 601
				____exports.TUTORIAL_BOOK_PAGES[pi + 1].shortTitle, -- 601
				pb.x + pb.width * 0.5, -- 601
				pb.y + pb.height * 0.5, -- 601
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 601
				0.5, -- 601
				0.5, -- 601
				"Center", -- 601
				0.8, -- 601
				active and 1 or 0.86, -- 601
				0.08 -- 601
			) -- 601
			pi = pi + 1 -- 590
		end -- 590
	end -- 590
	local areaY = portrait and backRowY + 50 or 78 + inp.safe.bottom * 0.4 -- 605
	local areaH = math.max(portrait and 220 or 300, pageBarY - (portrait and 10 or 12) - areaY) -- 606
	local areaW = w - marginX * 2 -- 607
	local stageRect = Rect(marginX, areaY, areaW, areaH) -- 608
	if self.page == 0 then -- 608
		self:drawPage1Controls( -- 611
			inp, -- 611
			uiDraw, -- 611
			uiInkDraw, -- 611
			uiArt, -- 611
			uiGlow, -- 611
			texts, -- 611
			stageRect, -- 611
			self.modeTab, -- 611
			inp.layout, -- 611
			onSound, -- 611
			portrait -- 611
		) -- 611
	elseif self.page == 1 then -- 611
		self:drawPage2Basics( -- 613
			uiDraw, -- 613
			uiInkDraw, -- 613
			uiArt, -- 613
			uiGlow, -- 613
			texts, -- 613
			stageRect, -- 613
			self.modeTab, -- 613
			portrait -- 613
		) -- 613
	elseif self.page == 2 then -- 613
		self:drawPage3Combat( -- 615
			uiDraw, -- 615
			uiInkDraw, -- 615
			uiArt, -- 615
			uiGlow, -- 615
			texts, -- 615
			stageRect, -- 615
			self.modeTab, -- 615
			inp.layout, -- 615
			portrait -- 615
		) -- 615
	else -- 615
		self:drawPage4Stealth( -- 617
			uiDraw, -- 617
			uiInkDraw, -- 617
			uiArt, -- 617
			uiGlow, -- 617
			texts, -- 617
			stageRect, -- 617
			self.modeTab, -- 617
			inp.layout, -- 617
			portrait -- 617
		) -- 617
	end -- 617
	local backKey = inp.mode == "gamepad" and target:keyTagFor("back", "gamepad", inp.layout) or (inp.mode == "touch" and "返回" or "ESC / 右键") -- 621
	local backKeyW = inp.mode == "touch" and 64 or 96 -- 624
	local backTextY = portrait and backRowY + 13 or footerY + 13 -- 625
	drawSilkKeycap( -- 626
		uiInkDraw, -- 626
		texts, -- 626
		marginX, -- 626
		backRowY + 1, -- 626
		backKeyW, -- 626
		24, -- 626
		backKey, -- 626
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 626
		0.94, -- 626
		backHover -- 626
	) -- 626
	texts:put( -- 627
		"sm", -- 627
		backLabel, -- 627
		marginX + backKeyW + 10, -- 627
		backTextY, -- 627
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 627
		0, -- 627
		0.5, -- 627
		"Left", -- 627
		1.2, -- 627
		0.94, -- 627
		0.08 -- 627
	) -- 627
	uiDraw:drawRect( -- 629
		prevBox, -- 629
		Color(16, 20, 30, prevHover and 220 or 165) -- 629
	) -- 629
	uiInkDraw:drawRect( -- 630
		prevBox, -- 630
		Color(0, 0, 0, 0), -- 630
		0.9, -- 630
		toColor(prevHover and PALETTE.amberCore or PALETTE.silkDim, prevHover and 225 or 145) -- 630
	) -- 630
	texts:put( -- 631
		"xs", -- 631
		"< 上一页", -- 631
		prevBox.x + prevBox.width * 0.5, -- 631
		prevBox.y + prevBox.height * 0.5, -- 631
		toColor(prevHover and PALETTE.amberCore or PALETTE.textMid), -- 631
		0.5, -- 631
		0.5, -- 631
		"Center", -- 631
		0.6, -- 631
		0.95, -- 631
		0.08 -- 631
	) -- 631
	if portrait then -- 631
		uiDraw:drawRect( -- 634
			Rect(prevBox.x + prevBox.width + 10, footerY, navBtnW, navBtnH), -- 634
			Color(16, 20, 30, 200) -- 634
		) -- 634
		uiInkDraw:drawRect( -- 635
			Rect(prevBox.x + prevBox.width + 10, footerY, navBtnW, navBtnH), -- 635
			Color(0, 0, 0, 0), -- 635
			0.9, -- 635
			toColor(PALETTE.silkDim, 175) -- 635
		) -- 635
		texts:put( -- 636
			"sm", -- 636
			(tostring(self.page + 1) .. " / ") .. tostring(pageCount), -- 636
			prevBox.x + prevBox.width + 10 + navBtnW * 0.5, -- 636
			footerY + navBtnH * 0.5, -- 636
			toColor(PALETTE.textBright), -- 636
			0.5, -- 636
			0.5, -- 636
			"Center", -- 636
			0.8, -- 636
			0.95, -- 636
			0.08 -- 636
		) -- 636
	else -- 636
		texts:put( -- 638
			"sm", -- 638
			(tostring(self.page + 1) .. " / ") .. tostring(pageCount), -- 638
			w * 0.5, -- 638
			footerY + 13, -- 638
			toColor(PALETTE.textBright), -- 638
			0.5, -- 638
			0.5, -- 638
			"Center", -- 638
			0.8, -- 638
			0.95, -- 638
			0.08 -- 638
		) -- 638
	end -- 638
	uiDraw:drawRect( -- 640
		nextBox, -- 640
		Color(16, 20, 30, nextHover and 220 or 165) -- 640
	) -- 640
	uiInkDraw:drawRect( -- 641
		nextBox, -- 641
		Color(0, 0, 0, 0), -- 641
		0.9, -- 641
		toColor(nextHover and PALETTE.amberCore or PALETTE.silkDim, nextHover and 225 or 145) -- 641
	) -- 641
	texts:put( -- 642
		"xs", -- 642
		"下一页 >", -- 642
		nextBox.x + nextBox.width * 0.5, -- 642
		nextBox.y + nextBox.height * 0.5, -- 642
		toColor(nextHover and PALETTE.amberCore or PALETTE.textMid), -- 642
		0.5, -- 642
		0.5, -- 642
		"Center", -- 642
		0.6, -- 642
		0.95, -- 642
		0.08 -- 642
	) -- 642
	if showReloadBtn then -- 642
		uiDraw:drawRect( -- 645
			reloadBtnBox, -- 645
			Color(26, 24, 20, reloadBtnHover and 235 or 190) -- 645
		) -- 645
		uiInkDraw:drawRect( -- 646
			reloadBtnBox, -- 646
			Color(0, 0, 0, 0), -- 646
			1, -- 646
			toColor(reloadBtnHover and PALETTE.amberCore or PALETTE.amber, 220) -- 646
		) -- 646
		local reloadBtnLabel = inp.mode == "touch" and "3×3 换弹图解" or "↑ 换弹图解" -- 647
		texts:put( -- 648
			"xs", -- 648
			reloadBtnLabel, -- 648
			reloadBtnBox.x + reloadBtnBox.width * 0.5, -- 648
			reloadBtnBox.y + reloadBtnBox.height * 0.5, -- 648
			toColor(PALETTE.amberCore), -- 648
			0.5, -- 648
			0.5, -- 648
			"Center", -- 648
			0.4, -- 648
			0.96, -- 648
			0.08 -- 648
		) -- 648
	elseif portrait then -- 648
		texts:put( -- 650
			"xs", -- 650
			canLaunchStage and "左右翻页 · 顶部页签直选" or "暂歇可随时查阅", -- 650
			w - marginX, -- 650
			backTextY, -- 650
			toColor(PALETTE.textDim), -- 650
			1, -- 650
			0.5, -- 650
			"Right", -- 650
			0.5, -- 650
			0.86, -- 650
			0.08 -- 650
		) -- 650
	else -- 650
		local rightNote = canLaunchStage and (hasMultiModes and "左右翻页 · LB/RB 切端 · 随时点右上实操" or "左右键或滚轮翻页 · 点右上立刻实操") or "暂歇可随时查阅 · 返回标题可进演练" -- 652
		texts:put( -- 655
			"xs", -- 655
			rightNote, -- 655
			w - marginX, -- 655
			footerY + 13, -- 655
			toColor(PALETTE.textDim), -- 655
			1, -- 655
			0.5, -- 655
			"Right", -- 655
			0.5, -- 655
			0.86, -- 655
			0.08 -- 655
		) -- 655
	end -- 655
	return "none" -- 658
end -- 390
function TutorialBookRenderer.prototype.drawReloadCheatSheetOverlay(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, onSound) -- 662
	local cardW = math.min(620, w - 96) -- 673
	local cardH = math.min(390, h - 120) -- 674
	local cx = (w - cardW) * 0.5 -- 675
	local cy = (h - cardH) * 0.5 -- 676
	local closeBox = Rect(cx + cardW - 102, cy + cardH - 46, 82, 28) -- 677
	local closeHover = inp.inside and closeBox:containsPoint(inp.pointer) -- 678
	local pillW = math.floor((cardW - 88) / 3) -- 681
	local pillH = 30 -- 682
	local pillY = cy + 62 -- 683
	local pillBoxes = {} -- 684
	local i = 0 -- 685
	do -- 685
		i = 0 -- 686
		while i < #RELOAD_DEMO_PATHS do -- 686
			pillBoxes[#pillBoxes + 1] = Rect(cx + 32 + i * (pillW + 12), pillY, pillW, pillH) -- 687
			i = i + 1 -- 686
		end -- 686
	end -- 686
	local hitPill = hitRectIndex(pillBoxes, inp.pointer, inp.inside) -- 689
	if inp.back or inp.rightClick or inp.click and closeHover then -- 689
		self.showReloadOverlay = false -- 692
		if onSound ~= nil then -- 692
			onSound("back") -- 693
		end -- 693
		return -- 694
	end -- 694
	if inp.click and hitPill >= 0 then -- 694
		self.reloadDemoIdx = hitPill -- 697
		self.reloadDemoManual = true -- 698
		if onSound ~= nil then -- 698
			onSound("hover") -- 699
		end -- 699
	elseif inp.left then -- 699
		self.reloadDemoIdx = (self.reloadDemoIdx + #RELOAD_DEMO_PATHS - 1) % #RELOAD_DEMO_PATHS -- 701
		self.reloadDemoManual = true -- 702
		if onSound ~= nil then -- 702
			onSound("hover") -- 703
		end -- 703
	elseif inp.right then -- 703
		self.reloadDemoIdx = (self.reloadDemoIdx + 1) % #RELOAD_DEMO_PATHS -- 705
		self.reloadDemoManual = true -- 706
		if onSound ~= nil then -- 706
			onSound("hover") -- 707
		end -- 707
	end -- 707
	local cycle = 2.8 -- 710
	if not self.reloadDemoManual then -- 710
		self.reloadDemoIdx = math.floor(self.time / cycle) % #RELOAD_DEMO_PATHS -- 712
	end -- 712
	local demoProg = self.time % cycle / cycle -- 714
	local activeDemo = RELOAD_DEMO_PATHS[self.reloadDemoIdx + 1] -- 715
	uiDraw:drawRect( -- 717
		Rect(0, 0, w, h), -- 717
		Color(7, 10, 16, 210) -- 717
	) -- 717
	uiDraw:drawRect( -- 718
		Rect(cx, cy, cardW, cardH), -- 718
		Color(14, 18, 28, 246) -- 718
	) -- 718
	drawFiligreeCorners( -- 719
		uiInkDraw, -- 719
		uiArt, -- 719
		"tut_reload_ov", -- 719
		cx, -- 719
		cy, -- 719
		cardW, -- 719
		cardH, -- 719
		PALETTE.amberCore, -- 719
		0.85, -- 719
		26, -- 719
		true, -- 719
		5 -- 719
	) -- 719
	texts:put( -- 721
		"md", -- 721
		"慢时 3×3 换弹盘速查", -- 721
		cx + 28, -- 721
		cy + cardH - 32, -- 721
		toColor(PALETTE.textBright), -- 721
		0, -- 721
		0.5, -- 721
		"Left", -- 721
		1.4, -- 721
		0.98, -- 721
		0.08 -- 721
	) -- 721
	uiDraw:drawRect( -- 722
		closeBox, -- 722
		Color(24, 28, 40, closeHover and 235 or 185) -- 722
	) -- 722
	uiInkDraw:drawRect( -- 723
		closeBox, -- 723
		Color(0, 0, 0, 0), -- 723
		0.95, -- 723
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 220) -- 723
	) -- 723
	texts:put( -- 724
		"xs", -- 724
		"返回图解", -- 724
		closeBox.x + closeBox.width * 0.5, -- 724
		closeBox.y + closeBox.height * 0.5, -- 724
		toColor(PALETTE.textBright), -- 724
		0.5, -- 724
		0.5, -- 724
		"Center", -- 724
		0.4, -- 724
		0.94, -- 724
		0.08 -- 724
	) -- 724
	drawHairline( -- 725
		uiInkDraw, -- 725
		uiArt, -- 725
		"tut_reload_div", -- 725
		w * 0.5, -- 725
		cy + cardH - 54, -- 725
		cardW - 56, -- 725
		PALETTE.silkDim, -- 725
		0.55, -- 725
		false, -- 725
		2 -- 725
	) -- 725
	texts:put( -- 728
		"sm", -- 728
		activeDemo.title, -- 728
		w * 0.5, -- 728
		cy + cardH - 78, -- 728
		toColor(activeDemo.col), -- 728
		0.5, -- 728
		0.5, -- 728
		"Center", -- 728
		0.6, -- 728
		0.98, -- 728
		0.08 -- 728
	) -- 728
	drawReloadGridDemo( -- 729
		uiDraw, -- 729
		uiInkDraw, -- 729
		uiArt, -- 729
		uiGlow, -- 729
		texts, -- 729
		w * 0.5, -- 729
		cy + cardH * 0.5 + 4, -- 729
		46, -- 729
		self.reloadDemoIdx, -- 729
		demoProg, -- 729
		"tut_ov_gl" -- 729
	) -- 729
	do -- 729
		i = 0 -- 732
		while i < #RELOAD_DEMO_PATHS do -- 732
			local pb = pillBoxes[i + 1] -- 733
			local active = i == self.reloadDemoIdx -- 734
			local d = RELOAD_DEMO_PATHS[i + 1] -- 735
			uiDraw:drawRect( -- 736
				pb, -- 736
				active and Color(28, 34, 48, 238) or Color(16, 20, 30, 190) -- 736
			) -- 736
			uiInkDraw:drawRect( -- 737
				pb, -- 737
				Color(0, 0, 0, 0), -- 737
				active and 1.35 or 0.85, -- 737
				toColor(d.col, active and 240 or 135) -- 737
			) -- 737
			texts:put( -- 738
				"xs", -- 738
				d.shortTag, -- 738
				pb.x + pb.width * 0.5, -- 738
				pb.y + pb.height * 0.5, -- 738
				toColor(active and PALETTE.textBright or d.col), -- 738
				0.5, -- 738
				0.5, -- 738
				"Center", -- 738
				0.4, -- 738
				0.96, -- 738
				0.08 -- 738
			) -- 738
			i = i + 1 -- 732
		end -- 732
	end -- 732
	local rKey = reloadKeyTextFor(self.modeTab, inp.layout) -- 741
	texts:put( -- 742
		"xs", -- 742
		("按 [" .. rKey) .. "] 开盘降速 · 一笔从左下连至右上", -- 742
		w * 0.5, -- 742
		cy + 28, -- 742
		toColor(PALETTE.textMid), -- 742
		0.5, -- 742
		0.5, -- 742
		"Center", -- 742
		0.4, -- 742
		0.92, -- 742
		0.08 -- 742
	) -- 742
end -- 662
function TutorialBookRenderer.prototype.drawPage1Controls(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout, onSound, portrait) -- 746
	if portrait == nil then -- 746
		portrait = false -- 757
	end -- 757
	local gap = 18 -- 759
	local left -- 760
	local right -- 761
	if portrait then -- 761
		local topH = math.floor(stage.height * 0.56 + 0.5) -- 764
		left = Rect(stage.x, stage.y + stage.height - topH, stage.width, topH) -- 765
		right = Rect(stage.x, stage.y, stage.width, stage.height - topH - gap) -- 766
	else -- 766
		local leftW = math.floor(stage.width * 0.64 + 0.5) -- 768
		local rightW = stage.width - leftW - gap -- 769
		left = Rect(stage.x, stage.y, leftW, stage.height) -- 770
		right = Rect(stage.x + leftW + gap, stage.y, rightW, stage.height) -- 771
	end -- 771
	if inp.up then -- 771
		self.selectedActionIdx = (self.selectedActionIdx + #ACTION_SPECS - 1) % #ACTION_SPECS -- 776
		self.actionManual = true -- 777
		if onSound ~= nil then -- 777
			onSound("hover") -- 778
		end -- 778
	elseif inp.down then -- 778
		self.selectedActionIdx = (self.selectedActionIdx + 1) % #ACTION_SPECS -- 780
		self.actionManual = true -- 781
		if onSound ~= nil then -- 781
			onSound("hover") -- 782
		end -- 782
	elseif not self.actionManual then -- 782
		self.selectedActionIdx = math.floor(self.time / 3.4) % #ACTION_SPECS -- 784
	end -- 784
	uiDraw:drawRect( -- 788
		left, -- 788
		Color(14, 18, 27, 224) -- 788
	) -- 788
	drawFiligreeCorners( -- 789
		uiInkDraw, -- 789
		uiArt, -- 789
		"tut_p1_l", -- 789
		left.x, -- 789
		left.y, -- 789
		left.width, -- 789
		left.height, -- 789
		PALETTE.silkDim, -- 789
		0.65, -- 789
		22, -- 789
		true, -- 789
		2 -- 789
	) -- 789
	uiDraw:drawRect( -- 790
		right, -- 790
		Color(14, 18, 27, 232) -- 790
	) -- 790
	drawFiligreeCorners( -- 791
		uiInkDraw, -- 791
		uiArt, -- 791
		"tut_p1_r", -- 791
		right.x, -- 791
		right.y, -- 791
		right.width, -- 791
		right.height, -- 791
		PALETTE.amberDim, -- 791
		0.72, -- 791
		22, -- 791
		true, -- 791
		2 -- 791
	) -- 791
	local hotspots = {} -- 793
	local cx = left.x + left.width * 0.5 -- 794
	local cy = left.y + left.height * 0.5 -- 795
	if mode == "kbm" then -- 795
		local ks = math.max( -- 799
			40, -- 799
			math.min( -- 799
				50, -- 799
				math.floor(left.width * 0.068) -- 799
			) -- 799
		) -- 799
		local kg = 8 -- 800
		local kbX = left.x + math.max( -- 801
			28, -- 801
			math.floor(left.width * 0.06 + 0.5) -- 801
		) -- 801
		local kbY = cy - ks * 1.45 -- 802
		local wasdRect = Rect(kbX, kbY + ks + kg, (ks + kg) * 3 - kg, (ks + kg) * 2 - kg) -- 803
		local eRect = Rect(kbX + (ks + kg) * 2, kbY + (ks + kg) * 2, ks, ks) -- 804
		local fRect = Rect(kbX + (ks + kg) * 3, kbY + ks + kg, ks, ks) -- 805
		local shiftRect = Rect( -- 806
			kbX, -- 806
			kbY, -- 806
			math.floor(ks * 1.55 + 0.5), -- 806
			ks - 4 -- 806
		) -- 806
		local ctrlRect = Rect( -- 807
			kbX + math.floor(ks * 1.55 + 0.5) + kg, -- 807
			kbY, -- 807
			math.floor(ks * 1.25 + 0.5), -- 807
			ks - 4 -- 807
		) -- 807
		local spaceRect = Rect( -- 808
			kbX + math.floor(ks * 2.8 + 0.5) + kg * 2, -- 808
			kbY, -- 808
			math.floor(ks * 1.5 + 0.5), -- 808
			ks - 4 -- 808
		) -- 808
		local mx = left.x + left.width - math.max( -- 809
			194, -- 809
			math.floor(left.width * 0.28 + 0.5) -- 809
		) -- 809
		local my = cy - 68 -- 810
		local mw = 96 -- 811
		local mh = 142 -- 812
		local lmbRect = Rect(mx + 2, my + mh * 0.5, mw * 0.5 - 3, mh * 0.48) -- 813
		local rmbRect = Rect(mx + mw * 0.5 + 1, my + mh * 0.5, mw * 0.5 - 3, mh * 0.48) -- 814
		hotspots[#hotspots + 1] = {rect = eRect, actionIdx = 3} -- 817
		hotspots[#hotspots + 1] = {rect = fRect, actionIdx = 2} -- 818
		hotspots[#hotspots + 1] = {rect = wasdRect, actionIdx = 0} -- 819
		hotspots[#hotspots + 1] = {rect = shiftRect, actionIdx = 1} -- 820
		hotspots[#hotspots + 1] = {rect = ctrlRect, actionIdx = 5} -- 821
		hotspots[#hotspots + 1] = {rect = spaceRect, actionIdx = 4} -- 822
		hotspots[#hotspots + 1] = {rect = lmbRect, actionIdx = 2} -- 823
		hotspots[#hotspots + 1] = {rect = rmbRect, actionIdx = 3} -- 824
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 826
		local sel = self.selectedActionIdx -- 827
		local moveOn = sel == 0 -- 830
		local covOn = sel == 1 -- 831
		local fireOn = sel == 2 -- 832
		local intOn = sel == 3 -- 833
		local jmpOn = sel == 4 -- 834
		local crcOn = sel == 5 -- 835
		drawKeyBox( -- 837
			uiDraw, -- 837
			uiInkDraw, -- 837
			texts, -- 837
			kbX + ks + kg, -- 837
			kbY + (ks + kg) * 2, -- 837
			ks, -- 837
			ks, -- 837
			"W", -- 837
			PALETTE.cyanCore, -- 837
			moveOn -- 837
		) -- 837
		drawKeyBox( -- 838
			uiDraw, -- 838
			uiInkDraw, -- 838
			texts, -- 838
			kbX, -- 838
			kbY + ks + kg, -- 838
			ks, -- 838
			ks, -- 838
			"A", -- 838
			PALETTE.cyanCore, -- 838
			moveOn -- 838
		) -- 838
		drawKeyBox( -- 839
			uiDraw, -- 839
			uiInkDraw, -- 839
			texts, -- 839
			kbX + ks + kg, -- 839
			kbY + ks + kg, -- 839
			ks, -- 839
			ks, -- 839
			"S", -- 839
			PALETTE.cyanCore, -- 839
			moveOn -- 839
		) -- 839
		drawKeyBox( -- 840
			uiDraw, -- 840
			uiInkDraw, -- 840
			texts, -- 840
			kbX + (ks + kg) * 2, -- 840
			kbY + ks + kg, -- 840
			ks, -- 840
			ks, -- 840
			"D", -- 840
			PALETTE.cyanCore, -- 840
			moveOn -- 840
		) -- 840
		drawKeyBox( -- 841
			uiDraw, -- 841
			uiInkDraw, -- 841
			texts, -- 841
			eRect.x, -- 841
			eRect.y, -- 841
			eRect.width, -- 841
			eRect.height, -- 841
			"E", -- 841
			PALETTE.amberCore, -- 841
			intOn -- 841
		) -- 841
		drawKeyBox( -- 842
			uiDraw, -- 842
			uiInkDraw, -- 842
			texts, -- 842
			fRect.x, -- 842
			fRect.y, -- 842
			fRect.width, -- 842
			fRect.height, -- 842
			"F", -- 842
			PALETTE.rouge, -- 842
			fireOn -- 842
		) -- 842
		drawKeyBox( -- 843
			uiDraw, -- 843
			uiInkDraw, -- 843
			texts, -- 843
			shiftRect.x, -- 843
			shiftRect.y, -- 843
			shiftRect.width, -- 843
			shiftRect.height, -- 843
			"SHIFT", -- 843
			PALETTE.emerald, -- 843
			covOn -- 843
		) -- 843
		drawKeyBox( -- 844
			uiDraw, -- 844
			uiInkDraw, -- 844
			texts, -- 844
			ctrlRect.x, -- 844
			ctrlRect.y, -- 844
			ctrlRect.width, -- 844
			ctrlRect.height, -- 844
			"CTRL", -- 844
			PALETTE.emerald, -- 844
			crcOn -- 844
		) -- 844
		drawKeyBox( -- 845
			uiDraw, -- 845
			uiInkDraw, -- 845
			texts, -- 845
			spaceRect.x, -- 845
			spaceRect.y, -- 845
			spaceRect.width, -- 845
			spaceRect.height, -- 845
			"SPACE", -- 845
			PALETTE.cyan, -- 845
			jmpOn -- 845
		) -- 845
		uiDraw:drawRect( -- 848
			Rect(mx, my, mw, mh), -- 848
			Color(20, 25, 36, 228) -- 848
		) -- 848
		uiInkDraw:drawRect( -- 849
			Rect(mx, my, mw, mh), -- 849
			Color(0, 0, 0, 0), -- 849
			1.3, -- 849
			toColor(PALETTE.silkLine, 190) -- 849
		) -- 849
		uiDraw:drawRect( -- 850
			lmbRect, -- 850
			toColor(fireOn and PALETTE.rouge or PALETTE.rougeSoft, fireOn and 205 or 130) -- 850
		) -- 850
		uiInkDraw:drawRect( -- 851
			lmbRect, -- 851
			Color(0, 0, 0, 0), -- 851
			fireOn and 1.8 or 1, -- 851
			toColor(PALETTE.rouge, fireOn and 250 or 195) -- 851
		) -- 851
		uiDraw:drawRect( -- 852
			rmbRect, -- 852
			toColor(PALETTE.amberDim, 105) -- 852
		) -- 852
		uiInkDraw:drawRect( -- 853
			rmbRect, -- 853
			Color(0, 0, 0, 0), -- 853
			1, -- 853
			toColor(PALETTE.amberCore, 185) -- 853
		) -- 853
		uiDraw:drawRect( -- 854
			Rect(mx + mw * 0.5 - 3, my + mh * 0.72, 6, 18), -- 854
			Color(12, 15, 22, 238) -- 854
		) -- 854
		uiInkDraw:drawRect( -- 855
			Rect(mx + mw * 0.5 - 3, my + mh * 0.72, 6, 18), -- 855
			Color(0, 0, 0, 0), -- 855
			0.9, -- 855
			toColor(PALETTE.silkLine, 200) -- 855
		) -- 855
		texts:put( -- 856
			"xs", -- 856
			"左键", -- 856
			lmbRect.x + lmbRect.width * 0.44, -- 856
			lmbRect.y + lmbRect.height * 0.44, -- 856
			toColor(PALETTE.sealText), -- 856
			0.5, -- 856
			0.5, -- 856
			"Center", -- 856
			0, -- 856
			0.95, -- 856
			0.08 -- 856
		) -- 856
		texts:put( -- 857
			"xs", -- 857
			"右键", -- 857
			rmbRect.x + rmbRect.width * 0.56, -- 857
			rmbRect.y + rmbRect.height * 0.44, -- 857
			toColor(PALETTE.amberCore), -- 857
			0.5, -- 857
			0.5, -- 857
			"Center", -- 857
			0, -- 857
			0.92, -- 857
			0.08 -- 857
		) -- 857
		texts:put( -- 858
			"xs", -- 858
			"移动瞄准", -- 858
			mx + mw * 0.5, -- 858
			my + 28, -- 858
			toColor(PALETTE.textMid), -- 858
			0.5, -- 858
			0.5, -- 858
			"Center", -- 858
			0, -- 858
			0.9, -- 858
			0.08 -- 858
		) -- 858
		drawLeaderCallout( -- 861
			uiInkDraw, -- 861
			texts, -- 861
			kbX + ks * 1.5 + kg, -- 861
			kbY + (ks + kg) * 3 - 4, -- 861
			kbX + ks * 1.5 + kg, -- 861
			kbY + (ks + kg) * 3 + 36, -- 861
			"移动 · 上下切道", -- 861
			PALETTE.cyanCore, -- 861
			"Center", -- 861
			moveOn -- 861
		) -- 861
		drawLeaderCallout( -- 862
			uiInkDraw, -- 862
			texts, -- 862
			eRect.x + eRect.width * 0.5, -- 862
			eRect.y + eRect.height, -- 862
			eRect.x + eRect.width + 24, -- 862
			eRect.y + eRect.height + 30, -- 862
			"交互 · 推车 · 安抚", -- 862
			PALETTE.amberCore, -- 862
			"Left", -- 862
			intOn -- 862
		) -- 862
		drawLeaderCallout( -- 863
			uiInkDraw, -- 863
			texts, -- 863
			shiftRect.x + shiftRect.width * 0.45, -- 863
			shiftRect.y, -- 863
			shiftRect.x + shiftRect.width * 0.45, -- 863
			shiftRect.y - 38, -- 863
			"贴掩体 / 轻步", -- 863
			PALETTE.emerald, -- 863
			"Center", -- 863
			covOn -- 863
		) -- 863
		drawLeaderCallout( -- 864
			uiInkDraw, -- 864
			texts, -- 864
			ctrlRect.x + ctrlRect.width * 0.5, -- 864
			ctrlRect.y, -- 864
			ctrlRect.x + ctrlRect.width * 0.5, -- 864
			ctrlRect.y - 68, -- 864
			"蹲下钻桌底", -- 864
			PALETTE.emerald, -- 864
			"Center", -- 864
			crcOn -- 864
		) -- 864
		drawLeaderCallout( -- 865
			uiInkDraw, -- 865
			texts, -- 865
			spaceRect.x + spaceRect.width * 0.5, -- 865
			spaceRect.y, -- 865
			spaceRect.x + spaceRect.width * 0.5, -- 865
			spaceRect.y - 38, -- 865
			"翻滚 / 跳跃", -- 865
			PALETTE.cyan, -- 865
			"Center", -- 865
			jmpOn -- 865
		) -- 865
		drawLeaderCallout( -- 866
			uiInkDraw, -- 866
			texts, -- 866
			lmbRect.x + lmbRect.width * 0.5, -- 866
			lmbRect.y + lmbRect.height, -- 866
			mx + 20, -- 866
			my + mh + 36, -- 866
			"射击 / 丢瓶", -- 866
			PALETTE.rouge, -- 866
			"Center", -- 866
			fireOn -- 866
		) -- 866
		drawLeaderCallout( -- 867
			uiInkDraw, -- 867
			texts, -- 867
			rmbRect.x + rmbRect.width * 0.72, -- 867
			my, -- 867
			mx + mw * 0.65, -- 867
			my - 34, -- 867
			"取消 / 换弹", -- 867
			PALETTE.amberCore, -- 867
			"Center", -- 867
			false -- 867
		) -- 867
		texts:put( -- 869
			"xs", -- 869
			"长按 R 重试检查点 · ESC 暂歇", -- 869
			cx, -- 869
			left.y + 22, -- 869
			toColor(PALETTE.textDim), -- 869
			0.5, -- 869
			0.5, -- 869
			"Center", -- 869
			0.4, -- 869
			0.86, -- 869
			0.08 -- 869
		) -- 869
	elseif mode == "gamepad" then -- 869
		local isNin = layout == "nintendo" -- 871
		local gw = math.max( -- 872
			250, -- 872
			math.min(316, left.width - 230) -- 872
		) -- 872
		local gh = 152 -- 873
		local gx = cx - gw * 0.5 -- 874
		local gy = cy - gh * 0.5 - 6 -- 875
		local ltRect = Rect(gx + 16, gy + gh + 6, 94, 26) -- 877
		local rtRect = Rect(gx + gw - 110, gy + gh + 6, 94, 26) -- 878
		local lStickRect = Rect(gx + 38, gy + 56, 68, 68) -- 879
		local rStickRect = Rect(cx + 8, gy + 24, 58, 58) -- 880
		local fx = gx + gw - 66 -- 881
		local fy = gy + 94 -- 882
		local yRect = Rect(fx - 15, fy + 18, 30, 24) -- 883
		local xRect = Rect(fx - 47, fy - 10, 30, 24) -- 884
		local bRect = Rect(fx + 17, fy - 10, 30, 24) -- 885
		local aRect = Rect(fx - 15, fy - 38, 30, 24) -- 886
		hotspots[#hotspots + 1] = {rect = lStickRect, actionIdx = 0} -- 888
		hotspots[#hotspots + 1] = {rect = ltRect, actionIdx = 1} -- 889
		hotspots[#hotspots + 1] = {rect = rtRect, actionIdx = 2} -- 890
		hotspots[#hotspots + 1] = {rect = rStickRect, actionIdx = 2} -- 891
		hotspots[#hotspots + 1] = {rect = yRect, actionIdx = 3} -- 892
		hotspots[#hotspots + 1] = {rect = xRect, actionIdx = 3} -- 893
		hotspots[#hotspots + 1] = {rect = isNin and bRect or aRect, actionIdx = 4} -- 894
		hotspots[#hotspots + 1] = {rect = isNin and aRect or bRect, actionIdx = 5} -- 895
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 897
		local sel = self.selectedActionIdx -- 898
		uiDraw:drawRect( -- 901
			Rect(gx, gy + 22, gw, gh - 22), -- 901
			Color(20, 25, 36, 228) -- 901
		) -- 901
		uiInkDraw:drawRect( -- 902
			Rect(gx, gy + 22, gw, gh - 22), -- 902
			Color(0, 0, 0, 0), -- 902
			1.3, -- 902
			toColor(PALETTE.silkLine, 185) -- 902
		) -- 902
		drawKeyBox( -- 903
			uiDraw, -- 903
			uiInkDraw, -- 903
			texts, -- 903
			ltRect.x, -- 903
			ltRect.y, -- 903
			ltRect.width, -- 903
			ltRect.height, -- 903
			"LT / LB", -- 903
			PALETTE.emerald, -- 903
			sel == 1 -- 903
		) -- 903
		drawKeyBox( -- 904
			uiDraw, -- 904
			uiInkDraw, -- 904
			texts, -- 904
			rtRect.x, -- 904
			rtRect.y, -- 904
			rtRect.width, -- 904
			rtRect.height, -- 904
			"RT", -- 904
			PALETTE.rouge, -- 904
			sel == 2 -- 904
		) -- 904
		local lsx = lStickRect.x + lStickRect.width * 0.5 -- 907
		local lsy = lStickRect.y + lStickRect.height * 0.5 -- 908
		drawThinRing( -- 909
			uiInkDraw, -- 909
			Vec2(lsx, lsy), -- 909
			28, -- 909
			sel == 0 and 2.4 or 1.6, -- 909
			toColor(PALETTE.cyanCore, sel == 0 and 250 or 210) -- 909
		) -- 909
		drawThinRing( -- 910
			uiInkDraw, -- 910
			Vec2(lsx, lsy), -- 910
			13, -- 910
			1.3, -- 910
			toColor(PALETTE.emerald, 195) -- 910
		) -- 910
		texts:put( -- 911
			"xs", -- 911
			"L", -- 911
			lsx, -- 911
			lsy, -- 911
			toColor(PALETTE.textBright), -- 911
			0.5, -- 911
			0.5, -- 911
			"Center", -- 911
			0, -- 911
			0.94, -- 911
			0.08 -- 911
		) -- 911
		local rsx = rStickRect.x + rStickRect.width * 0.5 -- 914
		local rsy = rStickRect.y + rStickRect.height * 0.5 -- 915
		drawThinRing( -- 916
			uiInkDraw, -- 916
			Vec2(rsx, rsy), -- 916
			22, -- 916
			sel == 2 and 2.2 or 1.5, -- 916
			toColor(PALETTE.amberCore, sel == 2 and 245 or 200) -- 916
		) -- 916
		texts:put( -- 917
			"xs", -- 917
			"R", -- 917
			rsx, -- 917
			rsy, -- 917
			toColor(PALETTE.amberCore), -- 917
			0.5, -- 917
			0.5, -- 917
			"Center", -- 917
			0, -- 917
			0.92, -- 917
			0.08 -- 917
		) -- 917
		drawKeyBox( -- 920
			uiDraw, -- 920
			uiInkDraw, -- 920
			texts, -- 920
			yRect.x, -- 920
			yRect.y, -- 920
			yRect.width, -- 920
			yRect.height, -- 920
			"Y", -- 920
			PALETTE.amberCore, -- 920
			sel == 3 -- 920
		) -- 920
		drawKeyBox( -- 921
			uiDraw, -- 921
			uiInkDraw, -- 921
			texts, -- 921
			xRect.x, -- 921
			xRect.y, -- 921
			xRect.width, -- 921
			xRect.height, -- 921
			"X", -- 921
			PALETTE.amber, -- 921
			sel == 3 -- 921
		) -- 921
		local ____drawKeyBox_2 = drawKeyBox -- 922
		local ____array_1 = __TS__SparseArrayNew( -- 922
			uiDraw, -- 922
			uiInkDraw, -- 922
			texts, -- 922
			bRect.x, -- 922
			bRect.y, -- 922
			bRect.width, -- 922
			bRect.height, -- 922
			"B", -- 922
			isNin and PALETTE.cyan or PALETTE.emerald -- 922
		) -- 922
		local ____isNin_0 -- 922
		if isNin then -- 922
			____isNin_0 = sel == 4 -- 922
		else -- 922
			____isNin_0 = sel == 5 -- 922
		end -- 922
		__TS__SparseArrayPush(____array_1, ____isNin_0) -- 922
		____drawKeyBox_2(__TS__SparseArraySpread(____array_1)) -- 922
		local ____drawKeyBox_5 = drawKeyBox -- 923
		local ____array_4 = __TS__SparseArrayNew( -- 923
			uiDraw, -- 923
			uiInkDraw, -- 923
			texts, -- 923
			aRect.x, -- 923
			aRect.y, -- 923
			aRect.width, -- 923
			aRect.height, -- 923
			"A", -- 923
			isNin and PALETTE.emerald or PALETTE.cyan -- 923
		) -- 923
		local ____isNin_3 -- 923
		if isNin then -- 923
			____isNin_3 = sel == 5 -- 923
		else -- 923
			____isNin_3 = sel == 4 -- 923
		end -- 923
		__TS__SparseArrayPush(____array_4, ____isNin_3) -- 923
		____drawKeyBox_5(__TS__SparseArraySpread(____array_4)) -- 923
		local callLeftX = portrait and math.max(left.x + 110, gx - 12) or gx - 26 -- 926
		local callRightX = portrait and math.min(left.x + left.width - 104, gx + gw + 12) or gx + gw + 22 -- 927
		drawLeaderCallout( -- 928
			uiInkDraw, -- 928
			texts, -- 928
			ltRect.x + ltRect.width * 0.5, -- 928
			ltRect.y + ltRect.height, -- 928
			ltRect.x + ltRect.width * 0.5, -- 928
			ltRect.y + ltRect.height + (portrait and 24 or 34), -- 928
			"贴掩体 / 轻步", -- 928
			PALETTE.emerald, -- 928
			"Center", -- 928
			sel == 1 -- 928
		) -- 928
		drawLeaderCallout( -- 929
			uiInkDraw, -- 929
			texts, -- 929
			rtRect.x + rtRect.width * 0.5, -- 929
			rtRect.y + rtRect.height, -- 929
			rtRect.x + rtRect.width * 0.5, -- 929
			rtRect.y + rtRect.height + (portrait and 24 or 34), -- 929
			"射击 / 丢瓶", -- 929
			PALETTE.rouge, -- 929
			"Center", -- 929
			sel == 2 -- 929
		) -- 929
		drawLeaderCallout( -- 930
			uiInkDraw, -- 930
			texts, -- 930
			lsx - 28, -- 930
			lsy, -- 930
			callLeftX, -- 930
			lsy, -- 930
			"移动 / 轻推慢走", -- 930
			PALETTE.cyanCore, -- 930
			"Right", -- 930
			sel == 0 -- 930
		) -- 930
		drawLeaderCallout( -- 931
			uiInkDraw, -- 931
			texts, -- 931
			rsx, -- 931
			rsy - 24, -- 931
			rsx, -- 931
			gy - 24, -- 931
			"右摇杆瞄准", -- 931
			PALETTE.amberCore, -- 931
			"Center", -- 931
			sel == 2 -- 931
		) -- 931
		drawLeaderCallout( -- 932
			uiInkDraw, -- 932
			texts, -- 932
			yRect.x + yRect.width, -- 932
			yRect.y + 12, -- 932
			callRightX, -- 932
			yRect.y + 20, -- 932
			"Y/RB 交互安抚", -- 932
			PALETTE.amberCore, -- 932
			"Left", -- 932
			sel == 3 -- 932
		) -- 932
		if isNin then -- 932
			drawLeaderCallout( -- 934
				uiInkDraw, -- 934
				texts, -- 934
				bRect.x + bRect.width, -- 934
				bRect.y + 12, -- 934
				callRightX, -- 934
				bRect.y + 10, -- 934
				"B 翻滚/跳", -- 934
				PALETTE.cyan, -- 934
				"Left", -- 934
				sel == 4 -- 934
			) -- 934
			drawLeaderCallout( -- 935
				uiInkDraw, -- 935
				texts, -- 935
				aRect.x + aRect.width, -- 935
				aRect.y + 12, -- 935
				callRightX, -- 935
				aRect.y - 6, -- 935
				"A 蹲伏/换弹", -- 935
				PALETTE.emerald, -- 935
				"Left", -- 935
				sel == 5 -- 935
			) -- 935
		else -- 935
			drawLeaderCallout( -- 937
				uiInkDraw, -- 937
				texts, -- 937
				bRect.x + bRect.width, -- 937
				bRect.y + 12, -- 937
				callRightX, -- 937
				bRect.y + 10, -- 937
				"B 蹲伏/换弹", -- 937
				PALETTE.emerald, -- 937
				"Left", -- 937
				sel == 5 -- 937
			) -- 937
			drawLeaderCallout( -- 938
				uiInkDraw, -- 938
				texts, -- 938
				aRect.x + aRect.width, -- 938
				aRect.y + 12, -- 938
				callRightX, -- 938
				aRect.y - 6, -- 938
				"A 翻滚/跳", -- 938
				PALETTE.cyan, -- 938
				"Left", -- 938
				sel == 4 -- 938
			) -- 938
		end -- 938
		texts:put( -- 941
			"xs", -- 941
			(isNin and "日系布局" or "标准布局") .. " · START 暂歇 · 长按 BACK 重试", -- 941
			cx, -- 941
			left.y + 22, -- 941
			toColor(PALETTE.textDim), -- 941
			0.5, -- 941
			0.5, -- 941
			"Center", -- 941
			0.4, -- 941
			0.86, -- 941
			0.08 -- 941
		) -- 941
	else -- 941
		local sx = left.x + 28 -- 944
		local sy = left.y + 62 -- 945
		local sw = left.width - 56 -- 946
		local sh = left.height - 110 -- 947
		uiDraw:drawRect( -- 948
			Rect(sx, sy, sw, sh), -- 948
			Color(12, 16, 24, 232) -- 948
		) -- 948
		uiInkDraw:drawRect( -- 949
			Rect(sx, sy, sw, sh), -- 949
			Color(0, 0, 0, 0), -- 949
			1.2, -- 949
			toColor(PALETTE.silkDim, 175) -- 949
		) -- 949
		local jx = sx + math.max(92, sw * 0.18) -- 951
		local jy = sy + math.max(82, sh * 0.34) -- 952
		local aimX = sx + sw * 0.52 -- 953
		local aimY = sy + sh * 0.64 -- 954
		local bx = sx + sw - math.max(76, sw * 0.13) -- 955
		local by = sy + math.max(62, sh * 0.24) -- 956
		local joyRect = Rect(jx - 50, jy - 50, 100, 100) -- 958
		local aimRect = Rect(aimX - 68, aimY - 36, 136, 72) -- 959
		local fireBtnRect = Rect(bx - 30, by - 30, 60, 60) -- 960
		local intBtnRect = Rect(bx - 92, by - 6, 48, 48) -- 961
		local covBtnRect = Rect(bx - 42, by + 48, 48, 48) -- 962
		local jmpBtnRect = Rect(bx - 102, by + 56, 48, 48) -- 963
		hotspots[#hotspots + 1] = {rect = joyRect, actionIdx = 0} -- 965
		hotspots[#hotspots + 1] = {rect = aimRect, actionIdx = 2} -- 966
		hotspots[#hotspots + 1] = {rect = fireBtnRect, actionIdx = 2} -- 967
		hotspots[#hotspots + 1] = {rect = intBtnRect, actionIdx = 3} -- 968
		hotspots[#hotspots + 1] = {rect = covBtnRect, actionIdx = 1} -- 969
		hotspots[#hotspots + 1] = {rect = jmpBtnRect, actionIdx = 4} -- 970
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 972
		local sel = self.selectedActionIdx -- 973
		drawThinRing( -- 976
			uiInkDraw, -- 976
			Vec2(jx, jy), -- 976
			46, -- 976
			sel == 0 and 2.4 or 1.6, -- 976
			toColor(PALETTE.cyanCore, sel == 0 and 248 or 210) -- 976
		) -- 976
		drawThinRing( -- 977
			uiInkDraw, -- 977
			Vec2(jx, jy), -- 977
			23, -- 977
			1.4, -- 977
			toColor(PALETTE.emerald, 195) -- 977
		) -- 977
		uiInkDraw:drawDot( -- 978
			Vec2(jx + 10, jy + 6), -- 978
			11, -- 978
			toColor(PALETTE.cyanCore, 230) -- 978
		) -- 978
		drawLeaderCallout( -- 979
			uiInkDraw, -- 979
			texts, -- 979
			jx, -- 979
			jy + 48, -- 979
			jx, -- 979
			jy + 82, -- 979
			"内圈轻步 · 外圈奔跑", -- 979
			PALETTE.cyanCore, -- 979
			"Center", -- 979
			sel == 0 -- 979
		) -- 979
		fillRadialGlow( -- 982
			uiGlow, -- 982
			aimX, -- 982
			aimY, -- 982
			38, -- 982
			26, -- 982
			toColor(PALETTE.rouge, sel == 2 and 78 or 48), -- 982
			Color(182, 58, 56, 0), -- 982
			10 -- 982
		) -- 982
		drawArrowSegment( -- 983
			uiInkDraw, -- 983
			aimX - 36, -- 983
			aimY - 14, -- 983
			aimX + 38, -- 983
			aimY + 14, -- 983
			toColor(PALETTE.amberCore, 235), -- 983
			1.8 -- 983
		) -- 983
		texts:put( -- 984
			"xs", -- 984
			"拖屏瞄准 · 滑入取消圈放弃", -- 984
			aimX, -- 984
			aimY + 34, -- 984
			toColor(sel == 2 and PALETTE.textBright or PALETTE.amberCore), -- 984
			0.5, -- 984
			0.5, -- 984
			"Center", -- 984
			0.3, -- 984
			0.94, -- 984
			0.08 -- 984
		) -- 984
		uiDraw:drawDot( -- 987
			Vec2(bx, by), -- 987
			28, -- 987
			toColor(PALETTE.rougeSoft, sel == 2 and 205 or 150) -- 987
		) -- 987
		drawThinRing( -- 988
			uiInkDraw, -- 988
			Vec2(bx, by), -- 988
			28, -- 988
			sel == 2 and 2.2 or 1.5, -- 988
			toColor(PALETTE.rouge, 240) -- 988
		) -- 988
		texts:put( -- 989
			"xs", -- 989
			"射/投", -- 989
			bx, -- 989
			by, -- 989
			toColor(PALETTE.sealText), -- 989
			0.5, -- 989
			0.5, -- 989
			"Center", -- 989
			0, -- 989
			0.96, -- 989
			0.08 -- 989
		) -- 989
		uiDraw:drawDot( -- 991
			Vec2(bx - 72, by + 18), -- 991
			23, -- 991
			Color(20, 26, 38, sel == 3 and 240 or 205) -- 991
		) -- 991
		drawThinRing( -- 992
			uiInkDraw, -- 992
			Vec2(bx - 72, by + 18), -- 992
			23, -- 992
			sel == 3 and 2 or 1.4, -- 992
			toColor(PALETTE.amberCore, 225) -- 992
		) -- 992
		texts:put( -- 993
			"xs", -- 993
			"交互", -- 993
			bx - 72, -- 993
			by + 18, -- 993
			toColor(PALETTE.amberCore), -- 993
			0.5, -- 993
			0.5, -- 993
			"Center", -- 993
			0, -- 993
			0.94, -- 993
			0.08 -- 993
		) -- 993
		uiDraw:drawDot( -- 995
			Vec2(bx - 16, by + 76), -- 995
			24, -- 995
			Color(20, 26, 38, (sel == 1 or sel == 5) and 240 or 205) -- 995
		) -- 995
		drawThinRing( -- 996
			uiInkDraw, -- 996
			Vec2(bx - 16, by + 76), -- 996
			24, -- 996
			(sel == 1 or sel == 5) and 2 or 1.4, -- 996
			toColor(PALETTE.emerald, 225) -- 996
		) -- 996
		texts:put( -- 997
			"xs", -- 997
			"掩/蹲", -- 997
			bx - 16, -- 997
			by + 76, -- 997
			toColor(PALETTE.emerald), -- 997
			0.5, -- 997
			0.5, -- 997
			"Center", -- 997
			0, -- 997
			0.94, -- 997
			0.08 -- 997
		) -- 997
		uiDraw:drawDot( -- 999
			Vec2(bx - 82, by + 84), -- 999
			24, -- 999
			Color(20, 26, 38, sel == 4 and 240 or 205) -- 999
		) -- 999
		drawThinRing( -- 1000
			uiInkDraw, -- 1000
			Vec2(bx - 82, by + 84), -- 1000
			24, -- 1000
			sel == 4 and 2 or 1.4, -- 1000
			toColor(PALETTE.cyan, 225) -- 1000
		) -- 1000
		texts:put( -- 1001
			"xs", -- 1001
			"滚/跳", -- 1001
			bx - 82, -- 1001
			by + 84, -- 1001
			toColor(PALETTE.cyanCore), -- 1001
			0.5, -- 1001
			0.5, -- 1001
			"Center", -- 1001
			0, -- 1001
			0.94, -- 1001
			0.08 -- 1001
		) -- 1001
		texts:put( -- 1003
			"xs", -- 1003
			"竖屏自动切为上画面 + 下掌机台 · 推车点一次即锁柄", -- 1003
			cx, -- 1003
			left.y + 24, -- 1003
			toColor(PALETTE.textDim), -- 1003
			0.5, -- 1003
			0.5, -- 1003
			"Center", -- 1003
			0.3, -- 1003
			0.88, -- 1003
			0.08 -- 1003
		) -- 1003
	end -- 1003
	self:drawPage1ActionPreview( -- 1007
		inp, -- 1007
		uiDraw, -- 1007
		uiInkDraw, -- 1007
		uiArt, -- 1007
		uiGlow, -- 1007
		texts, -- 1007
		right, -- 1007
		mode, -- 1007
		layout, -- 1007
		onSound, -- 1007
		portrait -- 1007
	) -- 1007
end -- 746
function TutorialBookRenderer.prototype.applyPage1Hotspots(self, inp, hotspots, onSound) -- 1010
	if not inp.inside then -- 1010
		return -- 1015
	end -- 1015
	local i = 0 -- 1016
	do -- 1016
		i = 0 -- 1017
		while i < #hotspots do -- 1017
			if hotspots[i + 1].rect:containsPoint(inp.pointer) then -- 1017
				local nextIdx = hotspots[i + 1].actionIdx -- 1019
				if nextIdx ~= self.selectedActionIdx then -- 1019
					self.selectedActionIdx = nextIdx -- 1021
					if onSound ~= nil then -- 1021
						onSound("hover") -- 1022
					end -- 1022
				end -- 1022
				self.actionManual = true -- 1024
				return -- 1025
			end -- 1025
			i = i + 1 -- 1017
		end -- 1017
	end -- 1017
end -- 1010
function TutorialBookRenderer.prototype.drawPage1ActionPreview(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, box, mode, layout, onSound, portrait) -- 1030
	if portrait == nil then -- 1030
		portrait = false -- 1041
	end -- 1041
	local spec = ACTION_SPECS[self.selectedActionIdx + 1] -- 1043
	local keyStr = actionKeyTextFor(spec.id, mode, layout) -- 1044
	local cx = box.x + box.width * 0.5 -- 1045
	local topY = box.y + box.height - (portrait and 26 or 34) -- 1048
	drawFloatingKeyBadge( -- 1049
		uiInkDraw, -- 1049
		texts, -- 1049
		cx, -- 1049
		topY, -- 1049
		keyStr, -- 1049
		spec.accent, -- 1049
		1 -- 1049
	) -- 1049
	texts:put( -- 1050
		"md", -- 1050
		spec.title, -- 1050
		cx, -- 1050
		topY - (portrait and 28 or 34), -- 1050
		toColor(PALETTE.textBright), -- 1050
		0.5, -- 1050
		0.5, -- 1050
		"Center", -- 1050
		1.2, -- 1050
		0.98, -- 1050
		0.08 -- 1050
	) -- 1050
	local stagePad = 18 -- 1053
	local stX = box.x + stagePad -- 1054
	local stY = box.y + (portrait and 66 or 92) -- 1055
	local stW = box.width - stagePad * 2 -- 1056
	local stH = math.max(portrait and 132 or 150, topY - (portrait and 44 or 56) - stY) -- 1057
	uiDraw:drawRect( -- 1058
		Rect(stX, stY, stW, stH), -- 1058
		Color(10, 14, 22, 238) -- 1058
	) -- 1058
	uiInkDraw:drawRect( -- 1059
		Rect(stX, stY, stW, stH), -- 1059
		Color(0, 0, 0, 0), -- 1059
		0.9, -- 1059
		toColor(spec.accent, 140) -- 1059
	) -- 1059
	local gY = stY + 26 -- 1061
	uiInkDraw:drawSegment( -- 1062
		Vec2(stX + 10, gY), -- 1062
		Vec2(stX + stW - 10, gY), -- 1062
		1.1, -- 1062
		toColor(PALETTE.silkDim, 145) -- 1062
	) -- 1062
	local t = self.time % 2.4 / 2.4 -- 1064
	local runFrame = math.floor(self.time * 6) % 2 -- 1065
	if spec.id == "move" then -- 1065
		local walkX = stX + stW * (0.24 + 0.52 * (0.5 - 0.5 * math.cos(t * math.pi * 2))) -- 1069
		local facing = t < 0.5 and 1 or -1 -- 1070
		local depthShift = t > 0.35 and t < 0.75 and 20 or 0 -- 1071
		local scale = depthShift > 0 and 0.88 or 1 -- 1072
		uiInkDraw:drawSegment( -- 1073
			Vec2(stX + 18, gY + 22), -- 1073
			Vec2(stX + stW - 18, gY + 22), -- 1073
			0.7, -- 1073
			toColor(PALETTE.cyanDim, 110) -- 1073
		) -- 1073
		uiArt:tryPlace( -- 1074
			"soldier_run", -- 1074
			"p1_act_move", -- 1074
			walkX, -- 1074
			gY + depthShift, -- 1074
			84 * scale, -- 1074
			108 * scale, -- 1074
			{frame = runFrame, facing = facing, layer = 4} -- 1074
		) -- 1074
		if depthShift > 0 then -- 1074
			drawArrowSegment( -- 1076
				uiInkDraw, -- 1076
				walkX, -- 1076
				gY + 6, -- 1076
				walkX, -- 1076
				gY + 24, -- 1076
				toColor(PALETTE.cyanCore, 220), -- 1076
				1.6 -- 1076
			) -- 1076
		end -- 1076
	elseif spec.id == "cover" then -- 1076
		local covX = cx + 8 -- 1079
		uiArt:tryPlace( -- 1080
			"cover_stone", -- 1080
			"p1_act_cov_st", -- 1080
			covX, -- 1080
			gY, -- 1080
			54, -- 1080
			48, -- 1080
			{layer = 2} -- 1080
		) -- 1080
		uiArt:tryPlace( -- 1081
			"soldier_cover", -- 1081
			"p1_act_cov_zs", -- 1081
			covX - 38, -- 1081
			gY, -- 1081
			84, -- 1081
			104, -- 1081
			{facing = 1, layer = 4} -- 1081
		) -- 1081
		if t > 0.35 and t < 0.75 then -- 1081
			drawArrowSegment( -- 1083
				uiInkDraw, -- 1083
				stX + stW - 14, -- 1083
				gY + 34, -- 1083
				covX + 26, -- 1083
				gY + 34, -- 1083
				toColor(PALETTE.rouge, 235), -- 1083
				2 -- 1083
			) -- 1083
			fillRadialGlow( -- 1084
				uiGlow, -- 1084
				covX + 24, -- 1084
				gY + 34, -- 1084
				18, -- 1084
				18, -- 1084
				toColor(PALETTE.amberCore, 110), -- 1084
				Color(244, 234, 214, 0), -- 1084
				8 -- 1084
			) -- 1084
			uiArt:tryPlace( -- 1085
				"fe_vfx_hit_spark", -- 1085
				"p1_act_cov_sp", -- 1085
				covX + 24, -- 1085
				gY + 34, -- 1085
				24, -- 1085
				24, -- 1085
				{layer = 5} -- 1085
			) -- 1085
		end -- 1085
		uiInkDraw:drawArc( -- 1087
			Vec2(covX - 10, gY + 32), -- 1087
			24, -- 1087
			-55, -- 1087
			55, -- 1087
			2, -- 1087
			toColor(PALETTE.emerald, 235) -- 1087
		) -- 1087
	elseif spec.id == "fire" then -- 1087
		local sx = stX + stW * 0.3 -- 1089
		local ex = stX + stW * 0.76 -- 1090
		local firing = t > 0.35 and t < 0.72 -- 1091
		local enemyDown = t > 0.52 -- 1092
		uiArt:tryPlace( -- 1093
			firing and "soldier_fire" or "soldier_idle", -- 1093
			"p1_act_fire_zs", -- 1093
			sx, -- 1093
			gY, -- 1093
			90, -- 1093
			108, -- 1093
			{facing = 1, layer = 4} -- 1093
		) -- 1093
		uiArt:tryPlace( -- 1094
			enemyDown and "enemy_down" or "enemy_aim", -- 1094
			"p1_act_fire_en", -- 1094
			ex, -- 1094
			gY, -- 1094
			72, -- 1094
			100, -- 1094
			{facing = -1, layer = 3, refHeight = 63} -- 1094
		) -- 1094
		if firing then -- 1094
			uiArt:tryPlace( -- 1096
				"fe_vfx_muzzle", -- 1096
				"p1_act_fire_mz", -- 1096
				sx + 54, -- 1096
				gY + 72, -- 1096
				24, -- 1096
				16, -- 1096
				{layer = 5} -- 1096
			) -- 1096
			uiInkDraw:drawSegment( -- 1097
				Vec2(sx + 58, gY + 72), -- 1097
				Vec2(ex - 12, gY + (enemyDown and 26 or 68)), -- 1097
				2, -- 1097
				toColor(PALETTE.amberCore, 235) -- 1097
			) -- 1097
			fillRadialGlow( -- 1098
				uiGlow, -- 1098
				sx + 56, -- 1098
				gY + 72, -- 1098
				18, -- 1098
				14, -- 1098
				toColor(PALETTE.amberCore, 95), -- 1098
				Color(244, 234, 214, 0), -- 1098
				8 -- 1098
			) -- 1098
		end -- 1098
	elseif spec.id == "interact" then -- 1098
		local pushPhase = t < 0.5 -- 1101
		if pushPhase then -- 1101
			local shift = t / 0.5 * 44 -- 1103
			uiArt:tryPlace( -- 1104
				"prop_cart", -- 1104
				"p1_act_int_cart", -- 1104
				stX + stW * 0.44 + shift, -- 1104
				gY, -- 1104
				64, -- 1104
				46, -- 1104
				{layer = 3} -- 1104
			) -- 1104
			uiArt:tryPlace( -- 1105
				"soldier_push", -- 1105
				"p1_act_int_zs", -- 1105
				stX + stW * 0.25 + shift, -- 1105
				gY, -- 1105
				84, -- 1105
				104, -- 1105
				{frame = runFrame, facing = 1, layer = 4} -- 1105
			) -- 1105
		else -- 1105
			local sub = (t - 0.5) / 0.5 -- 1107
			uiArt:tryPlace( -- 1108
				"soldier_knock", -- 1108
				"p1_act_int_kn", -- 1108
				cx - 28, -- 1108
				gY, -- 1108
				82, -- 1108
				104, -- 1108
				{ -- 1108
					frame = math.floor(sub * 4) % 2, -- 1108
					facing = 1, -- 1108
					layer = 4 -- 1108
				} -- 1108
			) -- 1108
			uiArt:tryPlace( -- 1109
				sub > 0.6 and "child_idle" or "child_fear", -- 1109
				"p1_act_int_xm", -- 1109
				cx + 28, -- 1109
				gY, -- 1109
				56, -- 1109
				78, -- 1109
				{facing = -1, layer = 4} -- 1109
			) -- 1109
			if sub > 0.6 then -- 1109
				drawCheckMark( -- 1111
					uiInkDraw, -- 1111
					cx + 28, -- 1111
					gY + 90, -- 1111
					7, -- 1111
					toColor(PALETTE.emerald, 240) -- 1111
				) -- 1111
			end -- 1111
		end -- 1111
	elseif spec.id == "jump" then -- 1111
		local dash = t < 0.6 and t / 0.6 or 1 -- 1115
		local px = stX + stW * (0.24 + 0.48 * dash) -- 1116
		local rolling = t > 0.12 and t < 0.58 -- 1117
		uiArt:tryPlace( -- 1118
			rolling and "soldier_roll" or "soldier_idle", -- 1118
			"p1_act_jmp_zs", -- 1118
			px, -- 1118
			gY, -- 1118
			86, -- 1118
			104, -- 1118
			{facing = 1, layer = 4} -- 1118
		) -- 1118
		if rolling then -- 1118
			uiInkDraw:drawSegment( -- 1120
				Vec2(stX + 18, gY + 64), -- 1120
				Vec2(stX + stW - 18, gY + 64), -- 1120
				1.6, -- 1120
				toColor(PALETTE.rouge, 210) -- 1120
			) -- 1120
		end -- 1120
	else -- 1120
		uiArt:tryPlace( -- 1124
			"prop_table", -- 1124
			"p1_act_crc_tb", -- 1124
			cx, -- 1124
			gY, -- 1124
			106, -- 1124
			62, -- 1124
			{layer = 2} -- 1124
		) -- 1124
		local px = stX + stW * (0.16 + 0.68 * t) -- 1125
		local under = px > cx - 64 and px < cx + 64 -- 1126
		uiArt:tryPlace( -- 1127
			under and "child_crouch" or "child_run", -- 1127
			"p1_act_crc_xm", -- 1127
			px, -- 1127
			gY, -- 1127
			64, -- 1127
			78, -- 1127
			{frame = runFrame, facing = 1, layer = 4} -- 1127
		) -- 1127
		drawThinRing( -- 1128
			uiInkDraw, -- 1128
			Vec2(px, gY + 8), -- 1128
			under and 15 or 25, -- 1128
			1.5, -- 1128
			toColor(PALETTE.emerald, 205) -- 1128
		) -- 1128
	end -- 1128
	texts:put( -- 1132
		"sm", -- 1132
		spec.shortNote, -- 1132
		cx, -- 1132
		box.y + (portrait and 48 or 62), -- 1132
		toColor(PALETTE.amberCore), -- 1132
		0.5, -- 1132
		0.5, -- 1132
		"Center", -- 1132
		0.6, -- 1132
		0.96, -- 1132
		0.08 -- 1132
	) -- 1132
	local dotGap = 24 -- 1135
	local dotStartX = cx - (#ACTION_SPECS - 1) * dotGap * 0.5 -- 1136
	local dotY = box.y + (portrait and 22 or 26) -- 1137
	local di = 0 -- 1138
	do -- 1138
		di = 0 -- 1139
		while di < #ACTION_SPECS do -- 1139
			local dx = dotStartX + di * dotGap -- 1140
			local dBox = Rect(dx - 10, dotY - 10, 20, 20) -- 1141
			local dHit = inp.inside and dBox:containsPoint(inp.pointer) -- 1142
			if inp.click and dHit then -- 1142
				self.selectedActionIdx = di -- 1144
				self.actionManual = true -- 1145
				if onSound ~= nil then -- 1145
					onSound("hover") -- 1146
				end -- 1146
			end -- 1146
			local active = di == self.selectedActionIdx -- 1148
			local col = ACTION_SPECS[di + 1].accent -- 1149
			if active then -- 1149
				uiInkDraw:drawDot( -- 1151
					Vec2(dx, dotY), -- 1151
					5.5, -- 1151
					toColor(col, 245) -- 1151
				) -- 1151
			else -- 1151
				drawThinRing( -- 1153
					uiInkDraw, -- 1153
					Vec2(dx, dotY), -- 1153
					4.2, -- 1153
					1.4, -- 1153
					toColor(dHit and PALETTE.textBright or PALETTE.silkDim, 195) -- 1153
				) -- 1153
			end -- 1153
			di = di + 1 -- 1139
		end -- 1139
	end -- 1139
end -- 1030
function TutorialBookRenderer.prototype.drawPage2Basics(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, portrait) -- 1159
	if portrait == nil then -- 1159
		portrait = false -- 1167
	end -- 1167
	local gap = 16 -- 1169
	local topH = math.floor(stage.height * (portrait and 0.58 or 0.64) + 0.5) -- 1170
	local botH = stage.height - topH - gap -- 1171
	local topRect = Rect(stage.x, stage.y + botH + gap, stage.width, topH) -- 1172
	uiDraw:drawRect( -- 1175
		topRect, -- 1175
		Color(13, 17, 26, 232) -- 1175
	) -- 1175
	drawFiligreeCorners( -- 1176
		uiInkDraw, -- 1176
		uiArt, -- 1176
		"tut_p2_top", -- 1176
		topRect.x, -- 1176
		topRect.y, -- 1176
		topRect.width, -- 1176
		topRect.height, -- 1176
		PALETTE.cyanDim, -- 1176
		0.7, -- 1176
		24, -- 1176
		true, -- 1176
		2 -- 1176
	) -- 1176
	local depthKey = mode == "kbm" and "W / S" or "左摇杆上下" -- 1178
	texts:put( -- 1179
		"md", -- 1179
		("遇障挡路 · 按 [" .. depthKey) .. "] 往里侧绕过", -- 1179
		topRect.x + 26, -- 1179
		topRect.y + topRect.height - 28, -- 1179
		toColor(PALETTE.textBright), -- 1179
		0, -- 1179
		0.5, -- 1179
		"Left", -- 1179
		1.2, -- 1179
		0.98, -- 1179
		0.08 -- 1179
	) -- 1179
	local roadBot = topRect.y + 26 -- 1182
	local roadH = math.min(186, topRect.height - 96) -- 1183
	local roadTop = roadBot + roadH -- 1184
	local inset = math.min(82, topRect.width * 0.08) -- 1185
	local rL = topRect.x + 36 -- 1186
	local rR = topRect.x + topRect.width - 36 -- 1187
	uiDraw:drawPolygon( -- 1189
		{ -- 1189
			Vec2(rL, roadBot), -- 1190
			Vec2(rR, roadBot), -- 1191
			Vec2(rR - inset, roadTop), -- 1192
			Vec2(rL + inset, roadTop) -- 1193
		}, -- 1193
		Color(22, 26, 36, 220), -- 1194
		1, -- 1194
		toColor(PALETTE.silkDim, 120) -- 1194
	) -- 1194
	local yMidLine = roadBot + roadH * 0.36 -- 1196
	local yFarLine = roadBot + roadH * 0.68 -- 1197
	uiInkDraw:drawSegment( -- 1198
		Vec2(rL + inset * 0.36, yMidLine), -- 1198
		Vec2(rR - inset * 0.36, yMidLine), -- 1198
		0.85, -- 1198
		toColor(PALETTE.silkDim, 110) -- 1198
	) -- 1198
	uiInkDraw:drawSegment( -- 1199
		Vec2(rL + inset * 0.68, yFarLine), -- 1199
		Vec2(rR - inset * 0.68, yFarLine), -- 1199
		0.85, -- 1199
		toColor(PALETTE.cyanDim, 130) -- 1199
	) -- 1199
	texts:put( -- 1202
		"xs", -- 1202
		"里侧", -- 1202
		rL + inset * 0.82 + 12, -- 1202
		(yFarLine + roadTop) * 0.5, -- 1202
		toColor(PALETTE.amberCore), -- 1202
		0, -- 1202
		0.5, -- 1202
		"Left", -- 1202
		0.4, -- 1202
		0.94, -- 1202
		0.08 -- 1202
	) -- 1202
	texts:put( -- 1203
		"xs", -- 1203
		"主路", -- 1203
		rL + inset * 0.52 + 12, -- 1203
		(yMidLine + yFarLine) * 0.5, -- 1203
		toColor(PALETTE.textMid), -- 1203
		0, -- 1203
		0.5, -- 1203
		"Left", -- 1203
		0.4, -- 1203
		0.86, -- 1203
		0.08 -- 1203
	) -- 1203
	texts:put( -- 1204
		"xs", -- 1204
		"外侧", -- 1204
		rL + inset * 0.18 + 12, -- 1204
		(roadBot + yMidLine) * 0.5, -- 1204
		toColor(PALETTE.textDim), -- 1204
		0, -- 1204
		0.5, -- 1204
		"Left", -- 1204
		0.4, -- 1204
		0.8, -- 1204
		0.08 -- 1204
	) -- 1204
	local laneMidY = (yMidLine + yFarLine) * 0.5 - 6 -- 1207
	local laneFarY = (yFarLine + roadTop) * 0.5 - 4 -- 1208
	local barX = topRect.x + topRect.width * 0.47 -- 1209
	local goalX = topRect.x + topRect.width * 0.74 -- 1210
	uiArt:tryPlace( -- 1212
		"cover_wood", -- 1212
		"tut_p2_bar", -- 1212
		barX, -- 1212
		laneMidY, -- 1212
		74, -- 1212
		56, -- 1212
		{layer = 4} -- 1212
	) -- 1212
	local pulse = 0.72 + 0.28 * math.sin(self.time * 4.2) -- 1214
	fillRadialGlow( -- 1215
		uiGlow, -- 1215
		goalX, -- 1215
		laneFarY + 26, -- 1215
		30 * pulse, -- 1215
		24 * pulse, -- 1215
		toColor(PALETTE.amberCore, 72), -- 1215
		Color(244, 234, 214, 0), -- 1215
		10 -- 1215
	) -- 1215
	drawThinRing( -- 1216
		uiInkDraw, -- 1216
		Vec2(goalX, laneFarY + 4), -- 1216
		21, -- 1216
		1.8, -- 1216
		toColor(PALETTE.amberCore, 220) -- 1216
	) -- 1216
	drawDiamond( -- 1217
		uiInkDraw, -- 1217
		goalX, -- 1217
		laneFarY + 42, -- 1217
		10, -- 1217
		10, -- 1217
		Color(14, 18, 26, 225), -- 1217
		1.4, -- 1217
		toColor(PALETTE.amberCore, 248) -- 1217
	) -- 1217
	drawDiamond( -- 1218
		uiInkDraw, -- 1218
		goalX, -- 1218
		laneFarY + 42, -- 1218
		4.5, -- 1218
		4.5, -- 1218
		toColor(PALETTE.amberCore, 250) -- 1218
	) -- 1218
	local startX = topRect.x + topRect.width * 0.22 -- 1221
	local turnX = barX - 96 -- 1222
	uiInkDraw:drawSegment( -- 1223
		Vec2(startX, laneMidY + 6), -- 1223
		Vec2(turnX, laneMidY + 6), -- 1223
		1.2, -- 1223
		toColor(PALETTE.cyanDim, 130) -- 1223
	) -- 1223
	uiInkDraw:drawSegment( -- 1224
		Vec2(turnX, laneMidY + 6), -- 1224
		Vec2(turnX + 36, laneFarY + 6), -- 1224
		1.4, -- 1224
		toColor(PALETTE.cyan, 185) -- 1224
	) -- 1224
	drawArrowSegment( -- 1225
		uiInkDraw, -- 1225
		turnX + 36, -- 1225
		laneFarY + 6, -- 1225
		goalX - 24, -- 1225
		laneFarY + 6, -- 1225
		toColor(PALETTE.cyan, 195), -- 1225
		1.4 -- 1225
	) -- 1225
	local p = self.time % 4.2 / 4.2 -- 1228
	local runFrame = math.floor(self.time * 7) % 2 -- 1229
	local zx = startX -- 1230
	local zy = laneMidY -- 1231
	local zScale = 1 -- 1232
	local moving = true -- 1233
	local showUpKey = false -- 1234
	local reached = false -- 1235
	if p < 0.24 then -- 1235
		local k = p / 0.24 -- 1238
		zx = startX + (turnX - startX) * k -- 1239
		zy = laneMidY -- 1240
	elseif p < 0.42 then -- 1240
		local k = (p - 0.24) / 0.18 -- 1242
		zx = turnX + 36 * k -- 1243
		zy = laneMidY + (laneFarY - laneMidY) * k -- 1244
		zScale = 1 - 0.14 * k -- 1245
		showUpKey = true -- 1246
	elseif p < 0.78 then -- 1246
		local k = (p - 0.42) / 0.36 -- 1248
		zx = turnX + 36 + (goalX - (turnX + 36)) * k -- 1249
		zy = laneFarY -- 1250
		zScale = 0.86 -- 1251
	else -- 1251
		zx = goalX -- 1253
		zy = laneFarY -- 1254
		zScale = 0.86 -- 1255
		moving = false -- 1256
		reached = true -- 1257
	end -- 1257
	local zsLayer = zy > laneMidY + 10 and 3 or 5 -- 1261
	uiArt:tryPlace( -- 1262
		moving and "soldier_run" or "soldier_idle", -- 1262
		"tut_p2_hero", -- 1262
		zx, -- 1262
		zy, -- 1262
		86 * zScale, -- 1262
		108 * zScale, -- 1262
		{frame = runFrame, facing = 1, layer = zsLayer} -- 1262
	) -- 1262
	if showUpKey then -- 1262
		drawFloatingKeyBadge( -- 1265
			uiInkDraw, -- 1265
			texts, -- 1265
			zx, -- 1265
			zy + 114 * zScale, -- 1265
			mode == "kbm" and "按 W 切里侧" or "上推切里侧", -- 1265
			PALETTE.cyanCore, -- 1265
			1 -- 1265
		) -- 1265
	end -- 1265
	if reached then -- 1265
		drawVerdictBadge( -- 1268
			uiDraw, -- 1268
			uiInkDraw, -- 1268
			texts, -- 1268
			goalX - 50, -- 1268
			laneFarY + 88, -- 1268
			100, -- 1268
			26, -- 1268
			true, -- 1268
			"绕过抵达" -- 1268
		) -- 1268
	end -- 1268
	local cardGap = 16 -- 1272
	local cardW = (stage.width - cardGap * 2) / 3 -- 1273
	local by = stage.y -- 1274
	if portrait then -- 1274
		local rowGap = 10 -- 1276
		local rowH = math.floor((botH - rowGap * 2) / 3) -- 1277
		local rowW = stage.width -- 1278
		local bi = 0 -- 1279
		do -- 1279
			bi = 0 -- 1280
			while bi < 3 do -- 1280
				local ry = stage.y + (2 - bi) * (rowH + rowGap) -- 1281
				local rowBox = Rect(stage.x, ry, rowW, rowH) -- 1282
				uiDraw:drawRect( -- 1283
					rowBox, -- 1283
					Color(14, 18, 28, 224) -- 1283
				) -- 1283
				uiInkDraw:drawRect( -- 1284
					rowBox, -- 1284
					Color(0, 0, 0, 0), -- 1284
					0.9, -- 1284
					toColor(bi == 0 and PALETTE.cyanDim or (bi == 1 and PALETTE.amberDim or PALETTE.cyanDim), 158) -- 1284
				) -- 1284
				local icy = ry + rowH * 0.46 -- 1285
				if bi == 0 then -- 1285
					local roleFlip = math.floor(self.time / 2.2) % 2 == 0 -- 1287
					uiArt:tryPlace( -- 1288
						"soldier_idle", -- 1288
						"tut_p2_zs_mini_p", -- 1288
						stage.x + 40, -- 1288
						icy - 6, -- 1288
						46, -- 1288
						64, -- 1288
						{opacity = roleFlip and 1 or 0.42, layer = 4} -- 1288
					) -- 1288
					uiArt:tryPlace( -- 1289
						"child_idle", -- 1289
						"tut_p2_xm_mini_p", -- 1289
						stage.x + 82, -- 1289
						icy - 6, -- 1289
						34, -- 1289
						48, -- 1289
						{opacity = roleFlip and 0.42 or 1, layer = 4} -- 1289
					) -- 1289
					texts:put( -- 1290
						"sm", -- 1290
						roleFlip and "当前控周戍" or "当前控小满", -- 1290
						stage.x + 118, -- 1290
						icy + 12, -- 1290
						toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore), -- 1290
						0, -- 1290
						0.5, -- 1290
						"Left", -- 1290
						0.6, -- 1290
						0.98, -- 1290
						0.08 -- 1290
					) -- 1290
					texts:put( -- 1291
						"xs", -- 1291
						"顶栏印章标当前主角", -- 1291
						stage.x + 118, -- 1291
						icy - 12, -- 1291
						toColor(PALETTE.textMid), -- 1291
						0, -- 1291
						0.5, -- 1291
						"Left", -- 1291
						0.3, -- 1291
						0.9, -- 1291
						0.08 -- 1291
					) -- 1291
				elseif bi == 1 then -- 1291
					local m2x = stage.x + 52 -- 1293
					fillRadialGlow( -- 1294
						uiGlow, -- 1294
						m2x, -- 1294
						icy, -- 1294
						24 * pulse, -- 1294
						24 * pulse, -- 1294
						toColor(PALETTE.amberCore, 65), -- 1294
						Color(244, 234, 214, 0), -- 1294
						10 -- 1294
					) -- 1294
					drawDiamond( -- 1295
						uiInkDraw, -- 1295
						m2x, -- 1295
						icy, -- 1295
						11, -- 1295
						11, -- 1295
						Color(14, 18, 26, 225), -- 1295
						1.4, -- 1295
						toColor(PALETTE.amberCore, 245) -- 1295
					) -- 1295
					drawDiamond( -- 1296
						uiInkDraw, -- 1296
						m2x, -- 1296
						icy, -- 1296
						4.5, -- 1296
						4.5, -- 1296
						toColor(PALETTE.amberCore, 250) -- 1296
					) -- 1296
					texts:put( -- 1297
						"sm", -- 1297
						"画面内 · 青铜菱标", -- 1297
						stage.x + 88, -- 1297
						icy + 12, -- 1297
						toColor(PALETTE.amberCore), -- 1297
						0, -- 1297
						0.5, -- 1297
						"Left", -- 1297
						0.6, -- 1297
						0.98, -- 1297
						0.08 -- 1297
					) -- 1297
					texts:put( -- 1298
						"xs", -- 1298
						"走到发光处即可交互", -- 1298
						stage.x + 88, -- 1298
						icy - 12, -- 1298
						toColor(PALETTE.textMid), -- 1298
						0, -- 1298
						0.5, -- 1298
						"Left", -- 1298
						0.3, -- 1298
						0.9, -- 1298
						0.08 -- 1298
					) -- 1298
				else -- 1298
					local m3x = stage.x + 46 -- 1300
					local nudge = math.sin(self.time * 4.5) * 4 -- 1301
					drawDiamond( -- 1302
						uiInkDraw, -- 1302
						m3x - 8, -- 1302
						icy, -- 1302
						10, -- 1302
						10, -- 1302
						Color(14, 18, 26, 225), -- 1302
						1.3, -- 1302
						toColor(PALETTE.cyanCore, 235) -- 1302
					) -- 1302
					drawArrowSegment( -- 1303
						uiInkDraw, -- 1303
						m3x + 6, -- 1303
						icy, -- 1303
						m3x + 30 + nudge, -- 1303
						icy, -- 1303
						toColor(PALETTE.cyanCore, 245), -- 1303
						2 -- 1303
					) -- 1303
					texts:put( -- 1304
						"sm", -- 1304
						"画面外 · 约 12 步", -- 1304
						stage.x + 88, -- 1304
						icy + 12, -- 1304
						toColor(PALETTE.cyanCore), -- 1304
						0, -- 1304
						0.5, -- 1304
						"Left", -- 1304
						0.6, -- 1304
						0.98, -- 1304
						0.08 -- 1304
					) -- 1304
					texts:put( -- 1305
						"xs", -- 1305
						"暂歇可随时开关辅助", -- 1305
						stage.x + 88, -- 1305
						icy - 12, -- 1305
						toColor(PALETTE.textMid), -- 1305
						0, -- 1305
						0.5, -- 1305
						"Left", -- 1305
						0.3, -- 1305
						0.88, -- 1305
						0.08 -- 1305
					) -- 1305
				end -- 1305
				bi = bi + 1 -- 1280
			end -- 1280
		end -- 1280
		return -- 1308
	end -- 1308
	local c1 = Rect(stage.x, by, cardW, botH) -- 1312
	uiDraw:drawRect( -- 1313
		c1, -- 1313
		Color(14, 18, 28, 224) -- 1313
	) -- 1313
	uiInkDraw:drawRect( -- 1314
		c1, -- 1314
		Color(0, 0, 0, 0), -- 1314
		0.9, -- 1314
		toColor(PALETTE.cyanDim, 155) -- 1314
	) -- 1314
	local roleFlip = math.floor(self.time / 2.2) % 2 == 0 -- 1315
	uiArt:tryPlace( -- 1316
		"soldier_idle", -- 1316
		"tut_p2_zs_mini", -- 1316
		c1.x + 48, -- 1316
		c1.y + 24, -- 1316
		52, -- 1316
		74, -- 1316
		{opacity = roleFlip and 1 or 0.45, layer = 4} -- 1316
	) -- 1316
	uiArt:tryPlace( -- 1317
		"child_idle", -- 1317
		"tut_p2_xm_mini", -- 1317
		c1.x + 98, -- 1317
		c1.y + 24, -- 1317
		42, -- 1317
		60, -- 1317
		{opacity = roleFlip and 0.45 or 1, layer = 4} -- 1317
	) -- 1317
	local sealX = c1.x + 144 -- 1319
	local sealY = c1.y + botH - 44 -- 1320
	uiDraw:drawRect( -- 1321
		Rect(sealX, sealY - 13, 26, 26), -- 1321
		toColor(roleFlip and PALETTE.cyanDim or PALETTE.amberDim, 185) -- 1321
	) -- 1321
	uiInkDraw:drawRect( -- 1322
		Rect(sealX, sealY - 13, 26, 26), -- 1322
		Color(0, 0, 0, 0), -- 1322
		1.1, -- 1322
		toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore, 240) -- 1322
	) -- 1322
	texts:put( -- 1323
		"xs", -- 1323
		roleFlip and "戍" or "满", -- 1323
		sealX + 13, -- 1323
		sealY, -- 1323
		toColor(PALETTE.textBright), -- 1323
		0.5, -- 1323
		0.5, -- 1323
		"Center", -- 1323
		0, -- 1323
		1, -- 1323
		0.08 -- 1323
	) -- 1323
	texts:put( -- 1324
		"sm", -- 1324
		roleFlip and "当前控周戍" or "当前控小满", -- 1324
		sealX + 36, -- 1324
		sealY, -- 1324
		toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore), -- 1324
		0, -- 1324
		0.5, -- 1324
		"Left", -- 1324
		0.6, -- 1324
		0.98, -- 1324
		0.08 -- 1324
	) -- 1324
	texts:put( -- 1325
		"xs", -- 1325
		"顶栏印章标当前主角", -- 1325
		sealX, -- 1325
		c1.y + 42, -- 1325
		toColor(PALETTE.textMid), -- 1325
		0, -- 1325
		0.5, -- 1325
		"Left", -- 1325
		0.3, -- 1325
		0.9, -- 1325
		0.08 -- 1325
	) -- 1325
	local c2 = Rect(stage.x + cardW + cardGap, by, cardW, botH) -- 1328
	uiDraw:drawRect( -- 1329
		c2, -- 1329
		Color(14, 18, 28, 224) -- 1329
	) -- 1329
	uiInkDraw:drawRect( -- 1330
		c2, -- 1330
		Color(0, 0, 0, 0), -- 1330
		0.9, -- 1330
		toColor(PALETTE.amberDim, 160) -- 1330
	) -- 1330
	local m2x = c2.x + 54 -- 1331
	local m2y = c2.y + botH * 0.54 -- 1332
	fillRadialGlow( -- 1333
		uiGlow, -- 1333
		m2x, -- 1333
		m2y, -- 1333
		24 * pulse, -- 1333
		24 * pulse, -- 1333
		toColor(PALETTE.amberCore, 65), -- 1333
		Color(244, 234, 214, 0), -- 1333
		10 -- 1333
	) -- 1333
	drawDiamond( -- 1334
		uiInkDraw, -- 1334
		m2x, -- 1334
		m2y, -- 1334
		12, -- 1334
		12, -- 1334
		Color(14, 18, 26, 225), -- 1334
		1.4, -- 1334
		toColor(PALETTE.amberCore, 245) -- 1334
	) -- 1334
	drawDiamond( -- 1335
		uiInkDraw, -- 1335
		m2x, -- 1335
		m2y, -- 1335
		5, -- 1335
		5, -- 1335
		toColor(PALETTE.amberCore, 250) -- 1335
	) -- 1335
	texts:put( -- 1336
		"sm", -- 1336
		"画面内 · 青铜菱标", -- 1336
		c2.x + 96, -- 1336
		c2.y + botH - 44, -- 1336
		toColor(PALETTE.amberCore), -- 1336
		0, -- 1336
		0.5, -- 1336
		"Left", -- 1336
		0.6, -- 1336
		0.98, -- 1336
		0.08 -- 1336
	) -- 1336
	texts:put( -- 1337
		"xs", -- 1337
		"走到发光处即可交互", -- 1337
		c2.x + 96, -- 1337
		c2.y + 42, -- 1337
		toColor(PALETTE.textMid), -- 1337
		0, -- 1337
		0.5, -- 1337
		"Left", -- 1337
		0.3, -- 1337
		0.9, -- 1337
		0.08 -- 1337
	) -- 1337
	local c3 = Rect(stage.x + (cardW + cardGap) * 2, by, cardW, botH) -- 1340
	uiDraw:drawRect( -- 1341
		c3, -- 1341
		Color(14, 18, 28, 224) -- 1341
	) -- 1341
	uiInkDraw:drawRect( -- 1342
		c3, -- 1342
		Color(0, 0, 0, 0), -- 1342
		0.9, -- 1342
		toColor(PALETTE.cyanDim, 160) -- 1342
	) -- 1342
	local m3x = c3.x + 48 -- 1343
	local m3y = c3.y + botH * 0.54 -- 1344
	local nudge = math.sin(self.time * 4.5) * 4 -- 1345
	drawDiamond( -- 1346
		uiInkDraw, -- 1346
		m3x - 8, -- 1346
		m3y, -- 1346
		11, -- 1346
		11, -- 1346
		Color(14, 18, 26, 225), -- 1346
		1.3, -- 1346
		toColor(PALETTE.cyanCore, 235) -- 1346
	) -- 1346
	drawArrowSegment( -- 1347
		uiInkDraw, -- 1347
		m3x + 6, -- 1347
		m3y, -- 1347
		m3x + 30 + nudge, -- 1347
		m3y, -- 1347
		toColor(PALETTE.cyanCore, 245), -- 1347
		2 -- 1347
	) -- 1347
	texts:put( -- 1348
		"sm", -- 1348
		"画面外 · 约 12 步", -- 1348
		c3.x + 96, -- 1348
		c3.y + botH - 44, -- 1348
		toColor(PALETTE.cyanCore), -- 1348
		0, -- 1348
		0.5, -- 1348
		"Left", -- 1348
		0.6, -- 1348
		0.98, -- 1348
		0.08 -- 1348
	) -- 1348
	texts:put( -- 1349
		"xs", -- 1349
		"暂歇可随时开关辅助", -- 1349
		c3.x + 96, -- 1349
		c3.y + 42, -- 1349
		toColor(PALETTE.textMid), -- 1349
		0, -- 1349
		0.5, -- 1349
		"Left", -- 1349
		0.3, -- 1349
		0.88, -- 1349
		0.08 -- 1349
	) -- 1349
end -- 1159
function TutorialBookRenderer.prototype.drawPage3Combat(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout, portrait) -- 1353
	if portrait == nil then -- 1353
		portrait = false -- 1362
	end -- 1362
	local target = getActiveTarget() -- 1364
	local coverKey = target:keyTagFor("cover", mode, layout) -- 1365
	local fireKey = target:keyTagFor("fire", mode, layout) -- 1366
	local jumpKey = target:keyTagFor("jump", mode, layout) -- 1367
	local interKey = target:keyTagFor("interact", mode, layout) -- 1368
	local gap = portrait and 14 or 18 -- 1370
	local left -- 1371
	local rTop -- 1372
	local rBot -- 1373
	if portrait then -- 1373
		local topH = math.floor(stage.height * 0.46 + 0.5) -- 1376
		local rest = stage.height - topH - gap * 2 -- 1377
		local midH = math.floor(rest * 0.5) -- 1378
		left = Rect(stage.x, stage.y + stage.height - topH, stage.width, topH) -- 1379
		rTop = Rect(stage.x, stage.y + stage.height - topH - gap - midH, stage.width, midH) -- 1380
		rBot = Rect(stage.x, stage.y, stage.width, midH) -- 1381
	else -- 1381
		local leftW = math.floor(stage.width * 0.53 + 0.5) -- 1383
		local rightW = stage.width - leftW - gap -- 1384
		left = Rect(stage.x, stage.y, leftW, stage.height) -- 1385
		local halfH = math.floor((stage.height - gap) * 0.5) -- 1386
		rTop = Rect(stage.x + leftW + gap, stage.y + halfH + gap, rightW, stage.height - halfH - gap) -- 1387
		rBot = Rect(stage.x + leftW + gap, stage.y, rightW, halfH) -- 1388
	end -- 1388
	uiDraw:drawRect( -- 1392
		left, -- 1392
		Color(13, 17, 26, 232) -- 1392
	) -- 1392
	drawFiligreeCorners( -- 1393
		uiInkDraw, -- 1393
		uiArt, -- 1393
		"tut_p3_l", -- 1393
		left.x, -- 1393
		left.y, -- 1393
		left.width, -- 1393
		left.height, -- 1393
		PALETTE.cyanDim, -- 1393
		0.72, -- 1393
		22, -- 1393
		true, -- 1393
		2 -- 1393
	) -- 1393
	texts:put( -- 1394
		"md", -- 1394
		"红线亮起 · 背靠掩体挡枪", -- 1394
		left.x + 22, -- 1394
		left.y + left.height - 26, -- 1394
		toColor(PALETTE.textBright), -- 1394
		0, -- 1394
		0.5, -- 1394
		"Left", -- 1394
		1, -- 1394
		0.98, -- 1394
		0.08 -- 1394
	) -- 1394
	local cyc = self.time % 3.4 / 3.4 -- 1396
	local aiming = cyc < 0.48 -- 1397
	local firing = cyc >= 0.48 and cyc < 0.66 -- 1398
	local hitPhase = cyc >= 0.54 -- 1399
	local pad = 20 -- 1401
	local innerW = left.width - pad * 2 -- 1402
	local sceneH = math.floor((left.height - 102) * 0.5) -- 1403
	local topSceneY = left.y + 46 + sceneH + 12 -- 1404
	local botSceneY = left.y + 46 -- 1405
	uiDraw:drawRect( -- 1408
		Rect(left.x + pad, topSceneY, innerW, sceneH), -- 1408
		Color(12, 22, 22, 220) -- 1408
	) -- 1408
	uiInkDraw:drawRect( -- 1409
		Rect(left.x + pad, topSceneY, innerW, sceneH), -- 1409
		Color(0, 0, 0, 0), -- 1409
		1, -- 1409
		toColor(PALETTE.emeraldDim, 180) -- 1409
	) -- 1409
	local gTop = topSceneY + 18 -- 1410
	uiInkDraw:drawSegment( -- 1411
		Vec2(left.x + pad + 10, gTop), -- 1411
		Vec2(left.x + pad + innerW - 10, gTop), -- 1411
		1, -- 1411
		toColor(PALETTE.silkDim, 130) -- 1411
	) -- 1411
	local covX1 = left.x + pad + innerW * 0.46 -- 1413
	local enX1 = left.x + pad + innerW * 0.84 -- 1414
	local zsX1 = covX1 - 44 -- 1415
	uiArt:tryPlace( -- 1416
		"cover_stone", -- 1416
		"tut_p3_cov1", -- 1416
		covX1, -- 1416
		gTop, -- 1416
		56, -- 1416
		52, -- 1416
		{layer = 3} -- 1416
	) -- 1416
	uiArt:tryPlace( -- 1417
		"soldier_cover", -- 1417
		"tut_p3_zs1", -- 1417
		zsX1, -- 1417
		gTop, -- 1417
		82, -- 1417
		102, -- 1417
		{facing = 1, layer = 4} -- 1417
	) -- 1417
	uiArt:tryPlace( -- 1418
		"enemy_aim", -- 1418
		"tut_p3_en1", -- 1418
		enX1, -- 1418
		gTop, -- 1418
		74, -- 1418
		98, -- 1418
		{facing = -1, layer = 3} -- 1418
	) -- 1418
	if aiming then -- 1418
		uiInkDraw:drawSegment( -- 1421
			Vec2(enX1 - 32, gTop + 70), -- 1421
			Vec2(covX1 + 26, gTop + 38), -- 1421
			1.5, -- 1421
			toColor(PALETTE.rouge, 215) -- 1421
		) -- 1421
	elseif firing then -- 1421
		uiArt:tryPlace( -- 1423
			"fe_vfx_muzzle", -- 1423
			"tut_p3_mz1", -- 1423
			enX1 - 36, -- 1423
			gTop + 70, -- 1423
			26, -- 1423
			18, -- 1423
			{facing = -1, layer = 5} -- 1423
		) -- 1423
		uiInkDraw:drawSegment( -- 1424
			Vec2(enX1 - 34, gTop + 70), -- 1424
			Vec2(covX1 + 26, gTop + 38), -- 1424
			2.4, -- 1424
			toColor(PALETTE.amberCore, 245) -- 1424
		) -- 1424
		uiArt:tryPlace( -- 1425
			"fe_vfx_hit_spark", -- 1425
			"tut_p3_sp1", -- 1425
			covX1 + 24, -- 1425
			gTop + 38, -- 1425
			28, -- 1425
			28, -- 1425
			{layer = 5} -- 1425
		) -- 1425
		fillRadialGlow( -- 1426
			uiGlow, -- 1426
			covX1 + 24, -- 1426
			gTop + 38, -- 1426
			22, -- 1426
			22, -- 1426
			toColor(PALETTE.amberCore, 120), -- 1426
			Color(244, 234, 214, 0), -- 1426
			8 -- 1426
		) -- 1426
	end -- 1426
	uiInkDraw:drawArc( -- 1428
		Vec2(covX1 - 12, gTop + 36), -- 1428
		24, -- 1428
		-55, -- 1428
		55, -- 1428
		2.2, -- 1428
		toColor(PALETTE.emerald, hitPhase and 250 or 175) -- 1428
	) -- 1428
	drawFloatingKeyBadge( -- 1429
		uiInkDraw, -- 1429
		texts, -- 1429
		zsX1, -- 1429
		gTop + 106, -- 1429
		coverKey, -- 1429
		PALETTE.emerald, -- 1429
		aiming and 1 or 0.4 -- 1429
	) -- 1429
	drawVerdictBadge( -- 1430
		uiDraw, -- 1430
		uiInkDraw, -- 1430
		texts, -- 1430
		left.x + pad + 10, -- 1430
		topSceneY + sceneH - 34, -- 1430
		118, -- 1430
		26, -- 1430
		true, -- 1430
		"背面挡住", -- 1430
		hitPhase and 1 or 0.78 -- 1430
	) -- 1430
	uiDraw:drawRect( -- 1433
		Rect(left.x + pad, botSceneY, innerW, sceneH), -- 1433
		Color(24, 14, 18, 220) -- 1433
	) -- 1433
	uiInkDraw:drawRect( -- 1434
		Rect(left.x + pad, botSceneY, innerW, sceneH), -- 1434
		Color(0, 0, 0, 0), -- 1434
		1, -- 1434
		toColor(PALETTE.rougeSoft, 185) -- 1434
	) -- 1434
	local gBot = botSceneY + 18 -- 1435
	uiInkDraw:drawSegment( -- 1436
		Vec2(left.x + pad + 10, gBot), -- 1436
		Vec2(left.x + pad + innerW - 10, gBot), -- 1436
		1, -- 1436
		toColor(PALETTE.silkDim, 130) -- 1436
	) -- 1436
	local covX2 = left.x + pad + innerW * 0.34 -- 1438
	local zsX2 = covX2 + 46 -- 1439
	local enX2 = left.x + pad + innerW * 0.84 -- 1440
	uiArt:tryPlace( -- 1441
		"cover_stone", -- 1441
		"tut_p3_cov2", -- 1441
		covX2, -- 1441
		gBot, -- 1441
		56, -- 1441
		52, -- 1441
		{layer = 3} -- 1441
	) -- 1441
	uiArt:tryPlace( -- 1442
		hitPhase and "soldier_hit" or "soldier_cover", -- 1442
		"tut_p3_zs2", -- 1442
		zsX2, -- 1442
		gBot, -- 1442
		82, -- 1442
		102, -- 1442
		{facing = 1, layer = 4} -- 1442
	) -- 1442
	uiArt:tryPlace( -- 1443
		"enemy_aim", -- 1443
		"tut_p3_en2", -- 1443
		enX2, -- 1443
		gBot, -- 1443
		74, -- 1443
		98, -- 1443
		{facing = -1, layer = 3} -- 1443
	) -- 1443
	if aiming then -- 1443
		uiInkDraw:drawSegment( -- 1446
			Vec2(enX2 - 32, gBot + 70), -- 1446
			Vec2(zsX2 + 12, gBot + 60), -- 1446
			1.6, -- 1446
			toColor(PALETTE.rouge, 235) -- 1446
		) -- 1446
	elseif firing then -- 1446
		uiArt:tryPlace( -- 1448
			"fe_vfx_muzzle", -- 1448
			"tut_p3_mz2", -- 1448
			enX2 - 36, -- 1448
			gBot + 70, -- 1448
			26, -- 1448
			18, -- 1448
			{facing = -1, layer = 5} -- 1448
		) -- 1448
		uiInkDraw:drawSegment( -- 1449
			Vec2(enX2 - 34, gBot + 70), -- 1449
			Vec2(zsX2 + 10, gBot + 60), -- 1449
			2.6, -- 1449
			toColor(PALETTE.rouge, 250) -- 1449
		) -- 1449
		fillRadialGlow( -- 1450
			uiGlow, -- 1450
			zsX2 + 8, -- 1450
			gBot + 60, -- 1450
			26, -- 1450
			26, -- 1450
			toColor(PALETTE.rouge, 140), -- 1450
			Color(182, 58, 56, 0), -- 1450
			8 -- 1450
		) -- 1450
	end -- 1450
	drawVerdictBadge( -- 1452
		uiDraw, -- 1452
		uiInkDraw, -- 1452
		texts, -- 1452
		left.x + pad + 10, -- 1452
		botSceneY + sceneH - 34, -- 1452
		118, -- 1452
		26, -- 1452
		false, -- 1452
		"正面挨枪", -- 1452
		hitPhase and 1 or 0.78 -- 1452
	) -- 1452
	texts:put( -- 1454
		"xs", -- 1454
		("站掩体背面按 [" .. coverKey) .. "] 贴靠", -- 1454
		left.x + left.width * 0.5, -- 1454
		left.y + 22, -- 1454
		toColor(PALETTE.amberCore), -- 1454
		0.5, -- 1454
		0.5, -- 1454
		"Center", -- 1454
		0.4, -- 1454
		0.94, -- 1454
		0.08 -- 1454
	) -- 1454
	uiDraw:drawRect( -- 1457
		rTop, -- 1457
		Color(13, 17, 26, 232) -- 1457
	) -- 1457
	drawFiligreeCorners( -- 1458
		uiInkDraw, -- 1458
		uiArt, -- 1458
		"tut_p3_rt", -- 1458
		rTop.x, -- 1458
		rTop.y, -- 1458
		rTop.width, -- 1458
		rTop.height, -- 1458
		PALETTE.rougeSoft, -- 1458
		0.72, -- 1458
		18, -- 1458
		true, -- 1458
		2 -- 1458
	) -- 1458
	texts:put( -- 1459
		"sm", -- 1459
		"翻滚躲红线 · 瞄准反击", -- 1459
		rTop.x + 20, -- 1459
		rTop.y + rTop.height - 24, -- 1459
		toColor(PALETTE.textBright), -- 1459
		0, -- 1459
		0.5, -- 1459
		"Left", -- 1459
		0.8, -- 1459
		0.98, -- 1459
		0.08 -- 1459
	) -- 1459
	local gRT = rTop.y + 46 -- 1461
	uiInkDraw:drawSegment( -- 1462
		Vec2(rTop.x + 20, gRT), -- 1462
		Vec2(rTop.x + rTop.width - 20, gRT), -- 1462
		1, -- 1462
		toColor(PALETTE.silkDim, 130) -- 1462
	) -- 1462
	local rc = self.time % 3.6 / 3.6 -- 1463
	local rEnX = rTop.x + rTop.width * 0.78 -- 1464
	local rZsX = rTop.x + rTop.width * 0.24 -- 1465
	if rc < 0.26 then -- 1465
		uiInkDraw:drawSegment( -- 1467
			Vec2(rEnX - 30, gRT + 70), -- 1467
			Vec2(rZsX + 12, gRT + 70), -- 1467
			1.6, -- 1467
			toColor(PALETTE.rouge, 225) -- 1467
		) -- 1467
		uiArt:tryPlace( -- 1468
			"soldier_idle", -- 1468
			"tut_p3_rzs", -- 1468
			rZsX, -- 1468
			gRT, -- 1468
			82, -- 1468
			102, -- 1468
			{facing = 1, layer = 4} -- 1468
		) -- 1468
		uiArt:tryPlace( -- 1469
			"enemy_aim", -- 1469
			"tut_p3_ren", -- 1469
			rEnX, -- 1469
			gRT, -- 1469
			74, -- 1469
			98, -- 1469
			{facing = -1, layer = 3, refHeight = 63} -- 1469
		) -- 1469
		drawFloatingKeyBadge( -- 1470
			uiInkDraw, -- 1470
			texts, -- 1470
			rZsX, -- 1470
			gRT + 108, -- 1470
			jumpKey, -- 1470
			PALETTE.cyan, -- 1470
			1 -- 1470
		) -- 1470
	elseif rc < 0.54 then -- 1470
		local k = (rc - 0.26) / 0.28 -- 1472
		rZsX = rTop.x + rTop.width * (0.24 + 0.18 * k) -- 1473
		uiInkDraw:drawSegment( -- 1474
			Vec2(rEnX - 30, gRT + 70), -- 1474
			Vec2(rTop.x + 26, gRT + 70), -- 1474
			1.4, -- 1474
			toColor(PALETTE.rouge, 170) -- 1474
		) -- 1474
		uiArt:tryPlace( -- 1475
			"soldier_roll", -- 1475
			"tut_p3_rzs", -- 1475
			rZsX, -- 1475
			gRT, -- 1475
			84, -- 1475
			96, -- 1475
			{facing = 1, layer = 4} -- 1475
		) -- 1475
		uiArt:tryPlace( -- 1476
			"enemy_aim", -- 1476
			"tut_p3_ren", -- 1476
			rEnX, -- 1476
			gRT, -- 1476
			74, -- 1476
			98, -- 1476
			{facing = -1, layer = 3, refHeight = 63} -- 1476
		) -- 1476
	else -- 1476
		rZsX = rTop.x + rTop.width * 0.42 -- 1478
		local shot = rc < 0.74 -- 1479
		local down = rc > 0.64 -- 1480
		uiArt:tryPlace( -- 1481
			shot and "soldier_fire" or "soldier_idle", -- 1481
			"tut_p3_rzs", -- 1481
			rZsX, -- 1481
			gRT, -- 1481
			86, -- 1481
			102, -- 1481
			{facing = 1, layer = 4} -- 1481
		) -- 1481
		uiArt:tryPlace( -- 1482
			down and "enemy_down" or "enemy_aim", -- 1482
			"tut_p3_ren", -- 1482
			rEnX, -- 1482
			gRT, -- 1482
			74, -- 1482
			98, -- 1482
			{facing = -1, layer = 3, refHeight = 63} -- 1482
		) -- 1482
		if shot then -- 1482
			uiArt:tryPlace( -- 1484
				"fe_vfx_muzzle", -- 1484
				"tut_p3_rmz", -- 1484
				rZsX + 50, -- 1484
				gRT + 68, -- 1484
				24, -- 1484
				16, -- 1484
				{layer = 5} -- 1484
			) -- 1484
			uiInkDraw:drawSegment( -- 1485
				Vec2(rZsX + 54, gRT + 68), -- 1485
				Vec2(rEnX - 12, gRT + (down and 24 or 66)), -- 1485
				2.2, -- 1485
				toColor(PALETTE.amberCore, 245) -- 1485
			) -- 1485
		end -- 1485
		drawFloatingKeyBadge( -- 1487
			uiInkDraw, -- 1487
			texts, -- 1487
			rZsX, -- 1487
			gRT + 108, -- 1487
			fireKey, -- 1487
			PALETTE.rouge, -- 1487
			shot and 1 or 0.4 -- 1487
		) -- 1487
	end -- 1487
	texts:put( -- 1489
		"xs", -- 1489
		((("[" .. jumpKey) .. "] 翻滚/翻越  ·  [") .. fireKey) .. "] 瞄射", -- 1489
		rTop.x + rTop.width * 0.5, -- 1489
		rTop.y + 20, -- 1489
		toColor(PALETTE.textMid), -- 1489
		0.5, -- 1489
		0.5, -- 1489
		"Center", -- 1489
		0.4, -- 1489
		0.92, -- 1489
		0.08 -- 1489
	) -- 1489
	uiDraw:drawRect( -- 1492
		rBot, -- 1492
		Color(13, 17, 26, 232) -- 1492
	) -- 1492
	drawFiligreeCorners( -- 1493
		uiInkDraw, -- 1493
		uiArt, -- 1493
		"tut_p3_rb", -- 1493
		rBot.x, -- 1493
		rBot.y, -- 1493
		rBot.width, -- 1493
		rBot.height, -- 1493
		PALETTE.amberDim, -- 1493
		0.72, -- 1493
		18, -- 1493
		true, -- 1493
		2 -- 1493
	) -- 1493
	local subGap = 12 -- 1494
	local subW = (rBot.width - 32 - subGap) * 0.5 -- 1495
	local subX1 = rBot.x + 16 -- 1496
	local subX2 = subX1 + subW + subGap -- 1497
	local gRB = rBot.y + 46 -- 1498
	uiInkDraw:drawSegment( -- 1499
		Vec2(subX1 + subW + subGap * 0.5, rBot.y + 16), -- 1499
		Vec2(subX1 + subW + subGap * 0.5, rBot.y + rBot.height - 16), -- 1499
		0.8, -- 1499
		toColor(PALETTE.silkDim, 110) -- 1499
	) -- 1499
	texts:put( -- 1502
		"sm", -- 1502
		"推红布车入窝", -- 1502
		subX1 + subW * 0.5, -- 1502
		rBot.y + rBot.height - 22, -- 1502
		toColor(PALETTE.amberCore), -- 1502
		0.5, -- 1502
		0.5, -- 1502
		"Center", -- 1502
		0.6, -- 1502
		0.96, -- 1502
		0.08 -- 1502
	) -- 1502
	uiInkDraw:drawSegment( -- 1503
		Vec2(subX1 + 8, gRB), -- 1503
		Vec2(subX1 + subW - 8, gRB), -- 1503
		1, -- 1503
		toColor(PALETTE.silkDim, 130) -- 1503
	) -- 1503
	local pc = self.time % 3.2 / 3.2 -- 1504
	local pushFrac = math.min(1, pc / 0.68) -- 1505
	local dockX = subX1 + subW * 0.76 -- 1506
	drawThinRing( -- 1507
		uiInkDraw, -- 1507
		Vec2(dockX, gRB + 8), -- 1507
		15, -- 1507
		1.6, -- 1507
		toColor(PALETTE.amberCore, 215) -- 1507
	) -- 1507
	local cartX = subX1 + subW * 0.44 + (dockX - (subX1 + subW * 0.44)) * pushFrac -- 1508
	uiArt:tryPlace( -- 1509
		"prop_cart", -- 1509
		"tut_p3_cart", -- 1509
		cartX, -- 1509
		gRB, -- 1509
		58, -- 1509
		42, -- 1509
		{layer = 3} -- 1509
	) -- 1509
	uiArt:tryPlace( -- 1510
		"soldier_push", -- 1510
		"tut_p3_pzs", -- 1510
		cartX - 42, -- 1510
		gRB, -- 1510
		76, -- 1510
		94, -- 1510
		{ -- 1510
			frame = math.floor(self.time * 6) % 2, -- 1510
			facing = 1, -- 1510
			layer = 4 -- 1510
		} -- 1510
	) -- 1510
	if pushFrac >= 0.98 then -- 1510
		drawCheckMark( -- 1512
			uiInkDraw, -- 1512
			dockX, -- 1512
			gRB + 58, -- 1512
			7, -- 1512
			toColor(PALETTE.emerald, 245) -- 1512
		) -- 1512
	end -- 1512
	texts:put( -- 1514
		"xs", -- 1514
		("握柄 [" .. interKey) .. "] 推入", -- 1514
		subX1 + subW * 0.5, -- 1514
		rBot.y + 20, -- 1514
		toColor(PALETTE.textMid), -- 1514
		0.5, -- 1514
		0.5, -- 1514
		"Center", -- 1514
		0.3, -- 1514
		0.9, -- 1514
		0.08 -- 1514
	) -- 1514
	texts:put( -- 1517
		"sm", -- 1517
		"安抚受惊小满", -- 1517
		subX2 + subW * 0.5, -- 1517
		rBot.y + rBot.height - 22, -- 1517
		toColor(PALETTE.emerald), -- 1517
		0.5, -- 1517
		0.5, -- 1517
		"Center", -- 1517
		0.6, -- 1517
		0.96, -- 1517
		0.08 -- 1517
	) -- 1517
	uiInkDraw:drawSegment( -- 1518
		Vec2(subX2 + 8, gRB), -- 1518
		Vec2(subX2 + subW - 8, gRB), -- 1518
		1, -- 1518
		toColor(PALETTE.silkDim, 130) -- 1518
	) -- 1518
	local cc = self.time % 3.2 / 3.2 -- 1519
	local calmed = cc > 0.65 -- 1520
	local xmX = subX2 + subW * 0.68 -- 1521
	local czsX = subX2 + subW * 0.32 -- 1522
	uiArt:tryPlace( -- 1523
		calmed and "child_idle" or "child_fear", -- 1523
		"tut_p3_cxm", -- 1523
		xmX, -- 1523
		gRB, -- 1523
		52, -- 1523
		72, -- 1523
		{facing = -1, layer = 4} -- 1523
	) -- 1523
	uiArt:tryPlace( -- 1524
		calmed and "soldier_idle" or "soldier_knock", -- 1524
		"tut_p3_czs", -- 1524
		czsX, -- 1524
		gRB, -- 1524
		76, -- 1524
		94, -- 1524
		{ -- 1524
			frame = math.floor(self.time * 5) % 2, -- 1524
			facing = 1, -- 1524
			layer = 4 -- 1524
		} -- 1524
	) -- 1524
	if not calmed then -- 1524
		local d = 0 -- 1526
		do -- 1526
			d = 0 -- 1527
			while d < 3 do -- 1527
				drawDiamond( -- 1528
					uiInkDraw, -- 1528
					xmX - 16 + d * 16, -- 1528
					gRB + 86, -- 1528
					4.5, -- 1528
					4.5, -- 1528
					toColor(PALETTE.rouge, 235) -- 1528
				) -- 1528
				d = d + 1 -- 1527
			end -- 1527
		end -- 1527
		local tapFlash = math.floor(cc * 10) % 2 == 0 and 1 or 0.3 -- 1530
		drawFloatingKeyBadge( -- 1531
			uiInkDraw, -- 1531
			texts, -- 1531
			czsX + 18, -- 1531
			gRB + 104, -- 1531
			interKey .. " x2", -- 1531
			PALETTE.amberCore, -- 1531
			tapFlash -- 1531
		) -- 1531
	else -- 1531
		drawCheckMark( -- 1533
			uiInkDraw, -- 1533
			xmX, -- 1533
			gRB + 86, -- 1533
			7.5, -- 1533
			toColor(PALETTE.emerald, 245) -- 1533
		) -- 1533
	end -- 1533
	texts:put( -- 1535
		"xs", -- 1535
		("走近连按两下 [" .. interKey) .. "]", -- 1535
		subX2 + subW * 0.5, -- 1535
		rBot.y + 20, -- 1535
		toColor(PALETTE.textMid), -- 1535
		0.5, -- 1535
		0.5, -- 1535
		"Center", -- 1535
		0.3, -- 1535
		0.9, -- 1535
		0.08 -- 1535
	) -- 1535
end -- 1353
function TutorialBookRenderer.prototype.drawPage4Stealth(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout, portrait) -- 1539
	if portrait == nil then -- 1539
		portrait = false -- 1548
	end -- 1548
	local target = getActiveTarget() -- 1550
	local crouchKey = target:keyTagFor("crouch", mode, layout) -- 1551
	local interKey = target:keyTagFor("interact", mode, layout) -- 1552
	local aimKey = target:keyTagFor("aim", mode, layout) -- 1553
	local gap = 18 -- 1555
	local left -- 1556
	local right -- 1557
	if portrait then -- 1557
		local halfH = math.floor((stage.height - gap) * 0.5) -- 1560
		left = Rect(stage.x, stage.y + halfH + gap, stage.width, stage.height - halfH - gap) -- 1561
		right = Rect(stage.x, stage.y, stage.width, halfH) -- 1562
	else -- 1562
		local halfW = math.floor((stage.width - gap) * 0.5) -- 1564
		left = Rect(stage.x, stage.y, halfW, stage.height) -- 1565
		right = Rect(stage.x + halfW + gap, stage.y, stage.width - halfW - gap, stage.height) -- 1566
	end -- 1566
	uiDraw:drawRect( -- 1570
		left, -- 1570
		Color(13, 17, 26, 232) -- 1570
	) -- 1570
	drawFiligreeCorners( -- 1571
		uiInkDraw, -- 1571
		uiArt, -- 1571
		"tut_p4_l", -- 1571
		left.x, -- 1571
		left.y, -- 1571
		left.width, -- 1571
		left.height, -- 1571
		PALETTE.emeraldDim, -- 1571
		0.72, -- 1571
		22, -- 1571
		true, -- 1571
		2 -- 1571
	) -- 1571
	texts:put( -- 1572
		"md", -- 1572
		"压低脚步 · 蹲下钻低处", -- 1572
		left.x + 22, -- 1572
		left.y + left.height - 26, -- 1572
		toColor(PALETTE.textBright), -- 1572
		0, -- 1572
		0.5, -- 1572
		"Left", -- 1572
		1, -- 1572
		0.98, -- 1572
		0.08 -- 1572
	) -- 1572
	local pad = 20 -- 1575
	local innerW = left.width - pad * 2 -- 1576
	local topSubH = math.floor((left.height - 96) * 0.48) -- 1577
	local topSubY = left.y + left.height - 50 - topSubH -- 1578
	uiDraw:drawRect( -- 1579
		Rect(left.x + pad, topSubY, innerW, topSubH), -- 1579
		Color(11, 15, 22, 224) -- 1579
	) -- 1579
	uiInkDraw:drawRect( -- 1580
		Rect(left.x + pad, topSubY, innerW, topSubH), -- 1580
		Color(0, 0, 0, 0), -- 1580
		0.9, -- 1580
		toColor(PALETTE.emeraldDim, 145) -- 1580
	) -- 1580
	local gNoise = topSubY + 56 -- 1582
	local activePose = math.floor(self.time / 1.4) % 3 -- 1583
	local pulse = 0.85 + 0.15 * math.sin(self.time * 6) -- 1584
	local colW = innerW / 3 -- 1585
	local poses = {{slot = "child_run", r = 34, col = PALETTE.rouge, label = "跑 · 易惊敌"}, {slot = "child_idle", r = 22, col = PALETTE.amber, label = mode == "kbm" and "SHIFT 轻步" or "轻推摇杆"}, {slot = "child_crouch", r = 12, col = PALETTE.emerald, label = crouchKey .. " 蹲走"}} -- 1586
	local pi = 0 -- 1591
	do -- 1591
		pi = 0 -- 1592
		while pi < 3 do -- 1592
			local pSpec = poses[pi + 1] -- 1593
			local px = left.x + pad + colW * (pi + 0.5) -- 1594
			local focus = pi == activePose -- 1595
			local rr = pSpec.r * (focus and pulse or 0.92) -- 1596
			drawThinRing( -- 1597
				uiInkDraw, -- 1597
				Vec2(px, gNoise + 6), -- 1597
				rr, -- 1597
				focus and 2 or 1.3, -- 1597
				toColor(pSpec.col, focus and 245 or 140) -- 1597
			) -- 1597
			uiArt:tryPlace( -- 1598
				pSpec.slot, -- 1598
				"tut_p4_pose_" .. tostring(pi), -- 1598
				px, -- 1598
				gNoise + 4, -- 1598
				58, -- 1598
				72, -- 1598
				{ -- 1598
					frame = math.floor(self.time * 5) % 2, -- 1598
					facing = 1, -- 1598
					opacity = focus and 1 or 0.62, -- 1598
					layer = 4 -- 1598
				} -- 1598
			) -- 1598
			texts:put( -- 1599
				"xs", -- 1599
				pSpec.label, -- 1599
				px, -- 1599
				topSubY + 14, -- 1599
				toColor(focus and PALETTE.textBright or pSpec.col), -- 1599
				0.5, -- 1599
				0.5, -- 1599
				"Center", -- 1599
				0.2, -- 1599
				focus and 0.98 or 0.86, -- 1599
				0.08 -- 1599
			) -- 1599
			pi = pi + 1 -- 1592
		end -- 1592
	end -- 1592
	local botSubY = left.y + 44 -- 1603
	local botSubH = topSubY - botSubY - 14 -- 1604
	uiDraw:drawRect( -- 1605
		Rect(left.x + pad, botSubY, innerW, botSubH), -- 1605
		Color(11, 15, 22, 224) -- 1605
	) -- 1605
	uiInkDraw:drawRect( -- 1606
		Rect(left.x + pad, botSubY, innerW, botSubH), -- 1606
		Color(0, 0, 0, 0), -- 1606
		0.9, -- 1606
		toColor(PALETTE.cyanDim, 145) -- 1606
	) -- 1606
	local gDuck = botSubY + 26 -- 1608
	local tableCx = left.x + left.width * 0.5 -- 1609
	uiInkDraw:drawSegment( -- 1610
		Vec2(left.x + pad + 14, gDuck), -- 1610
		Vec2(left.x + pad + innerW - 14, gDuck), -- 1610
		1, -- 1610
		toColor(PALETTE.silkDim, 130) -- 1610
	) -- 1610
	uiArt:tryPlace( -- 1611
		"prop_table", -- 1611
		"tut_p4_table", -- 1611
		tableCx, -- 1611
		gDuck, -- 1611
		140, -- 1611
		74, -- 1611
		{layer = 2} -- 1611
	) -- 1611
	local dc = self.time % 3.6 / 3.6 -- 1613
	local xStart = left.x + pad + 54 -- 1614
	local xEnd = left.x + pad + innerW - 54 -- 1615
	local mx = xStart + (xEnd - xStart) * math.min(1, dc / 0.82) -- 1616
	local under = mx > tableCx - 86 and mx < tableCx + 86 -- 1617
	uiArt:tryPlace( -- 1618
		under and "child_crouch" or "child_run", -- 1618
		"tut_p4_duck_xm", -- 1618
		mx, -- 1618
		gDuck, -- 1618
		66, -- 1618
		78, -- 1618
		{ -- 1618
			frame = math.floor(self.time * 7) % 2, -- 1618
			facing = 1, -- 1618
			layer = 4 -- 1618
		} -- 1618
	) -- 1618
	if under then -- 1618
		drawFloatingKeyBadge( -- 1620
			uiInkDraw, -- 1620
			texts, -- 1620
			mx, -- 1620
			gDuck + 88, -- 1620
			crouchKey, -- 1620
			PALETTE.emerald, -- 1620
			1 -- 1620
		) -- 1620
	elseif dc >= 0.82 then -- 1620
		drawCheckMark( -- 1622
			uiInkDraw, -- 1622
			mx, -- 1622
			gDuck + 92, -- 1622
			7.5, -- 1622
			toColor(PALETTE.emerald, 245) -- 1622
		) -- 1622
	end -- 1622
	texts:put( -- 1625
		"xs", -- 1625
		("按 [" .. crouchKey) .. "] 蹲下钻桌底 / 矮洞，避开敌人视线", -- 1625
		left.x + left.width * 0.5, -- 1625
		left.y + 20, -- 1625
		toColor(PALETTE.amberCore), -- 1625
		0.5, -- 1625
		0.5, -- 1625
		"Center", -- 1625
		0.3, -- 1625
		0.92, -- 1625
		0.08 -- 1625
	) -- 1625
	uiDraw:drawRect( -- 1628
		right, -- 1628
		Color(13, 17, 26, 232) -- 1628
	) -- 1628
	drawFiligreeCorners( -- 1629
		uiInkDraw, -- 1629
		uiArt, -- 1629
		"tut_p4_r", -- 1629
		right.x, -- 1629
		right.y, -- 1629
		right.width, -- 1629
		right.height, -- 1629
		PALETTE.amberDim, -- 1629
		0.72, -- 1629
		22, -- 1629
		true, -- 1629
		2 -- 1629
	) -- 1629
	texts:put( -- 1630
		"md", -- 1630
		"丢瓶砸铁盆 · 声东击西", -- 1630
		right.x + 22, -- 1630
		right.y + right.height - 26, -- 1630
		toColor(PALETTE.textBright), -- 1630
		0, -- 1630
		0.5, -- 1630
		"Left", -- 1630
		1, -- 1630
		0.98, -- 1630
		0.08 -- 1630
	) -- 1630
	local rPad = 20 -- 1632
	local rInW = right.width - rPad * 2 -- 1633
	local sceneY = right.y + 114 -- 1634
	local sceneH = right.height - 166 -- 1635
	uiDraw:drawRect( -- 1636
		Rect(right.x + rPad, sceneY, rInW, sceneH), -- 1636
		Color(11, 15, 22, 224) -- 1636
	) -- 1636
	uiInkDraw:drawRect( -- 1637
		Rect(right.x + rPad, sceneY, rInW, sceneH), -- 1637
		Color(0, 0, 0, 0), -- 1637
		0.9, -- 1637
		toColor(PALETTE.amberDim, 150) -- 1637
	) -- 1637
	local gThrow = sceneY + 38 -- 1639
	uiInkDraw:drawSegment( -- 1640
		Vec2(right.x + rPad + 12, gThrow), -- 1640
		Vec2(right.x + rPad + rInW - 12, gThrow), -- 1640
		1.1, -- 1640
		toColor(PALETTE.silkDim, 145) -- 1640
	) -- 1640
	local xmX = right.x + rPad + rInW * 0.14 -- 1642
	local softX = right.x + rPad + rInW * 0.34 -- 1643
	local brickX = right.x + rPad + rInW * 0.51 -- 1644
	local basinX = right.x + rPad + rInW * 0.68 -- 1645
	local guardHomeX = right.x + rPad + rInW * 0.87 -- 1646
	uiArt:tryPlace( -- 1649
		"fe_bottle_rack", -- 1649
		"tut_p4_rack", -- 1649
		xmX - 28, -- 1649
		gThrow + 16, -- 1649
		36, -- 1649
		32, -- 1649
		{layer = 2} -- 1649
	) -- 1649
	uiArt:tryPlace( -- 1650
		"fe_ground_soft", -- 1650
		"tut_p4_soft", -- 1650
		softX, -- 1650
		gThrow - 2, -- 1650
		54, -- 1650
		14, -- 1650
		{layer = 2} -- 1650
	) -- 1650
	uiArt:tryPlace( -- 1651
		"fe_ground_brick", -- 1651
		"tut_p4_brick", -- 1651
		brickX, -- 1651
		gThrow - 2, -- 1651
		54, -- 1651
		14, -- 1651
		{layer = 2} -- 1651
	) -- 1651
	local tc = self.time % 4.4 / 4.4 -- 1653
	local landed = tc >= 0.46 -- 1654
	uiArt:tryPlace( -- 1655
		landed and "fe_basin_tilt" or "fe_basin_flat", -- 1655
		"tut_p4_basin", -- 1655
		basinX, -- 1655
		gThrow + 10, -- 1655
		48, -- 1655
		28, -- 1655
		{layer = 3} -- 1655
	) -- 1655
	local arcPeak = math.min(130, sceneH - 96) -- 1658
	local k = 0 -- 1659
	do -- 1659
		k = 0 -- 1660
		while k < 12 do -- 1660
			do -- 1660
				if k % 2 ~= 0 then -- 1660
					goto __continue194 -- 1661
				end -- 1661
				local t0 = k / 12 -- 1662
				local t1 = (k + 1) / 12 -- 1663
				local px0 = xmX + 16 + (basinX - (xmX + 16)) * t0 -- 1664
				local py0 = gThrow + 46 + math.sin(t0 * math.pi) * arcPeak -- 1665
				local px1 = xmX + 16 + (basinX - (xmX + 16)) * t1 -- 1666
				local py1 = gThrow + 46 + math.sin(t1 * math.pi) * arcPeak -- 1667
				uiInkDraw:drawSegment( -- 1668
					Vec2(px0, py0), -- 1668
					Vec2(px1, py1), -- 1668
					1.4, -- 1668
					toColor(PALETTE.amberCore, tc < 0.46 and 215 or 80) -- 1668
				) -- 1668
			end -- 1668
			::__continue194:: -- 1668
			k = k + 1 -- 1660
		end -- 1660
	end -- 1660
	if tc < 0.24 then -- 1660
		uiArt:tryPlace( -- 1673
			"child_aim", -- 1673
			"tut_p4_txm", -- 1673
			xmX, -- 1673
			gThrow, -- 1673
			64, -- 1673
			78, -- 1673
			{facing = 1, layer = 4} -- 1673
		) -- 1673
		drawFloatingKeyBadge( -- 1674
			uiInkDraw, -- 1674
			texts, -- 1674
			xmX + 24, -- 1674
			gThrow + 96, -- 1674
			aimKey, -- 1674
			PALETTE.amberCore, -- 1674
			1 -- 1674
		) -- 1674
	elseif tc < 0.46 then -- 1674
		uiArt:tryPlace( -- 1676
			"child_throw", -- 1676
			"tut_p4_txm", -- 1676
			xmX, -- 1676
			gThrow, -- 1676
			64, -- 1676
			78, -- 1676
			{facing = 1, layer = 4} -- 1676
		) -- 1676
		local fly = (tc - 0.24) / 0.22 -- 1677
		local bx = xmX + 16 + (basinX - (xmX + 16)) * fly -- 1678
		local by = gThrow + 46 + math.sin(fly * math.pi) * arcPeak -- 1679
		uiArt:tryPlace( -- 1680
			"prop_bottle", -- 1680
			"tut_p4_bot", -- 1680
			bx, -- 1680
			by, -- 1680
			18, -- 1680
			24, -- 1680
			{angle = fly * 420, layer = 5} -- 1680
		) -- 1680
	else -- 1680
		uiArt:tryPlace( -- 1682
			"child_crouch", -- 1682
			"tut_p4_txm", -- 1682
			xmX + 20 * math.min(1, (tc - 0.46) / 0.35), -- 1682
			gThrow, -- 1682
			64, -- 1682
			78, -- 1682
			{ -- 1682
				frame = math.floor(self.time * 6) % 2, -- 1682
				facing = 1, -- 1682
				layer = 4 -- 1682
			} -- 1682
		) -- 1682
		local ringT = math.min(1, (tc - 0.46) / 0.4) -- 1684
		local r1 = 12 + ringT * 38 -- 1685
		local r2 = 6 + math.max(0, ringT - 0.22) * 34 -- 1686
		local alpha = math.floor(235 * (1 - ringT * 0.72) + 0.5) -- 1687
		fillRadialGlow( -- 1688
			uiGlow, -- 1688
			basinX, -- 1688
			gThrow + 12, -- 1688
			34, -- 1688
			24, -- 1688
			toColor( -- 1688
				PALETTE.amberCore, -- 1688
				math.floor(95 * (1 - ringT * 0.6) + 0.5) -- 1688
			), -- 1688
			Color(244, 234, 214, 0), -- 1688
			10 -- 1688
		) -- 1688
		drawThinRing( -- 1689
			uiInkDraw, -- 1689
			Vec2(basinX, gThrow + 12), -- 1689
			r1, -- 1689
			2, -- 1689
			toColor(PALETTE.amberCore, alpha) -- 1689
		) -- 1689
		if ringT > 0.22 then -- 1689
			drawThinRing( -- 1691
				uiInkDraw, -- 1691
				Vec2(basinX, gThrow + 12), -- 1691
				r2, -- 1691
				1.6, -- 1691
				toColor(PALETTE.amber, alpha) -- 1691
			) -- 1691
		end -- 1691
	end -- 1691
	local gX = guardHomeX -- 1696
	local gFrame = 0 -- 1697
	local gFacing = -1 -- 1698
	if tc >= 0.52 and tc < 0.66 then -- 1698
		gFrame = 2 -- 1700
		texts:put( -- 1701
			"md", -- 1701
			"?", -- 1701
			gX, -- 1701
			gThrow + 104, -- 1701
			toColor(PALETTE.amberCore), -- 1701
			0.5, -- 1701
			0.5, -- 1701
			"Center", -- 1701
			0, -- 1701
			1, -- 1701
			0.08 -- 1701
		) -- 1701
	elseif tc >= 0.66 then -- 1701
		local walk = math.min(1, (tc - 0.66) / 0.28) -- 1703
		gX = guardHomeX - (guardHomeX - (basinX + 34)) * walk -- 1704
		gFrame = 1 -- 1705
		texts:put( -- 1706
			"sm", -- 1706
			"?", -- 1706
			gX, -- 1706
			gThrow + 104, -- 1706
			toColor(PALETTE.amberCore), -- 1706
			0.5, -- 1706
			0.5, -- 1706
			"Center", -- 1706
			0, -- 1706
			0.92, -- 1706
			0.08 -- 1706
		) -- 1706
	end -- 1706
	uiArt:tryPlace( -- 1708
		"scavenger", -- 1708
		"tut_p4_scav", -- 1708
		gX, -- 1708
		gThrow, -- 1708
		68, -- 1708
		92, -- 1708
		{frame = gFrame, facing = gFacing, layer = 4} -- 1708
	) -- 1708
	local legY = right.y + 68 -- 1711
	local legW = (rInW - 16) / 3 -- 1712
	local function drawMatPill(idx, title, accent, best) -- 1713
		local px = right.x + rPad + idx * (legW + 8) -- 1714
		uiDraw:drawRect( -- 1715
			Rect(px, legY, legW, 34), -- 1715
			best and Color(34, 28, 18, 232) or Color(16, 20, 30, 210) -- 1715
		) -- 1715
		uiInkDraw:drawRect( -- 1716
			Rect(px, legY, legW, 34), -- 1716
			Color(0, 0, 0, 0), -- 1716
			best and 1.35 or 0.85, -- 1716
			toColor(accent, best and 240 or 145) -- 1716
		) -- 1716
		texts:put( -- 1717
			"xs", -- 1717
			title, -- 1717
			px + legW * 0.5, -- 1717
			legY + 17, -- 1717
			toColor(best and PALETTE.amberCore or accent), -- 1717
			0.5, -- 1717
			0.5, -- 1717
			"Center", -- 1717
			0.3, -- 1717
			best and 0.98 or 0.9, -- 1717
			0.08 -- 1717
		) -- 1717
	end -- 1713
	drawMatPill(0, "软土 · 无声", PALETTE.textDim, false) -- 1719
	drawMatPill(1, "砖地 · 响一声", PALETTE.cyanCore, false) -- 1720
	drawMatPill(2, "铁盆 · 双响最久", PALETTE.amberCore, true) -- 1721
	texts:put( -- 1723
		"xs", -- 1723
		((("[" .. interKey) .. "] 拾瓶  ·  按住 [") .. aimKey) .. "] 瞄准松手投出", -- 1723
		right.x + right.width * 0.5, -- 1723
		right.y + 26, -- 1723
		toColor(PALETTE.amberCore), -- 1723
		0.5, -- 1723
		0.5, -- 1723
		"Center", -- 1723
		0.3, -- 1723
		0.94, -- 1723
		0.08 -- 1723
	) -- 1723
end -- 1539
--- 随用随教轻示范卡「知道了」按钮的舞台 UI 坐标矩形（供绘制与触屏直点热区共用同一几何）。
function ____exports.computeJitTipCloseRect(uiW, uiH, safe, kind) -- 1734
	local cardW = 316 -- 1735
	local cardH = kind == "reload" and 252 or 220 -- 1736
	local cardX = uiW - cardW - 22 - safe.right -- 1737
	local cardY = uiH - 76 - safe.top - cardH -- 1738
	return Rect(cardX + cardW - 74, cardY + cardH - 34, 62, 22) -- 1739
end -- 1734
____exports.JitTipCardRenderer = __TS__Class() -- 1754
local JitTipCardRenderer = ____exports.JitTipCardRenderer -- 1754
JitTipCardRenderer.name = "JitTipCardRenderer" -- 1754
function JitTipCardRenderer.prototype.____constructor(self) -- 1754
	self.activeKind = nil -- 1755
	self.elapsed = 0 -- 1756
	self.demoIdx = 0 -- 1757
	self.demoManual = false -- 1758
end -- 1754
function JitTipCardRenderer.prototype.show(self, kind) -- 1760
	if self.activeKind == kind then -- 1760
		return -- 1761
	end -- 1761
	self.activeKind = kind -- 1762
	self.elapsed = 0 -- 1763
	self.demoIdx = 0 -- 1764
	self.demoManual = false -- 1765
end -- 1760
function JitTipCardRenderer.prototype.dismiss(self) -- 1768
	self.activeKind = nil -- 1769
	self.elapsed = 0 -- 1770
end -- 1768
function JitTipCardRenderer.prototype.updateAndDraw(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, uiW, uiH, onSound) -- 1773
	if self.activeKind == nil then -- 1773
		return "none" -- 1784
	end -- 1784
	self.elapsed = self.elapsed + math.min( -- 1786
		0.05, -- 1786
		math.max(0, inp.dt) -- 1786
	) -- 1786
	if self.elapsed >= 18 then -- 1786
		self:dismiss() -- 1789
		return "dismissed" -- 1790
	end -- 1790
	local isReload = self.activeKind == "reload" -- 1793
	local cardW = 316 -- 1794
	local cardH = isReload and 252 or 220 -- 1795
	local slideT = math.min(1, self.elapsed / 0.24) -- 1796
	local ease = 1 - (1 - slideT) * (1 - slideT) -- 1797
	local targetX = uiW - cardW - 22 - inp.safe.right -- 1798
	local cardX = targetX + (1 - ease) * 72 -- 1799
	local cardY = uiH - 76 - inp.safe.top - cardH -- 1800
	local cardRect = Rect(cardX, cardY, cardW, cardH) -- 1801
	local closeBox = ____exports.computeJitTipCloseRect(uiW, uiH, inp.safe, self.activeKind) -- 1803
	local closeHover = inp.inside and closeBox:containsPoint(inp.pointer) -- 1804
	if inp.click and closeHover then -- 1804
		if onSound ~= nil then -- 1804
			onSound("confirm") -- 1807
		end -- 1807
		self:dismiss() -- 1808
		return "dismissed" -- 1809
	end -- 1809
	uiDraw:drawRect( -- 1813
		cardRect, -- 1813
		Color(13, 17, 27, 236) -- 1813
	) -- 1813
	drawFiligreeCorners( -- 1814
		uiInkDraw, -- 1814
		uiArt, -- 1814
		"jit_tip_frame", -- 1814
		cardX, -- 1814
		cardY, -- 1814
		cardW, -- 1814
		cardH, -- 1814
		PALETTE.amberCore, -- 1814
		0.82, -- 1814
		18, -- 1814
		true, -- 1814
		5 -- 1814
	) -- 1814
	uiDraw:drawRect( -- 1817
		closeBox, -- 1817
		Color(26, 32, 46, closeHover and 240 or 195) -- 1817
	) -- 1817
	uiInkDraw:drawRect( -- 1818
		closeBox, -- 1818
		Color(0, 0, 0, 0), -- 1818
		0.9, -- 1818
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 220) -- 1818
	) -- 1818
	texts:put( -- 1819
		"xs", -- 1819
		"知道了", -- 1819
		closeBox.x + closeBox.width * 0.5, -- 1819
		closeBox.y + closeBox.height * 0.5, -- 1819
		toColor(closeHover and PALETTE.amberCore or PALETTE.textBright), -- 1819
		0.5, -- 1819
		0.5, -- 1819
		"Center", -- 1819
		0.2, -- 1819
		0.92, -- 1819
		0.08 -- 1819
	) -- 1819
	if isReload then -- 1819
		texts:put( -- 1822
			"sm", -- 1822
			"新招 · 慢时换弹", -- 1822
			cardX + 16, -- 1822
			cardY + cardH - 23, -- 1822
			toColor(PALETTE.amberCore), -- 1822
			0, -- 1822
			0.5, -- 1822
			"Left", -- 1822
			0.8, -- 1822
			0.98, -- 1822
			0.08 -- 1822
		) -- 1822
		drawHairline( -- 1823
			uiInkDraw, -- 1823
			uiArt, -- 1823
			"jit_div", -- 1823
			cardX + cardW * 0.5, -- 1823
			cardY + cardH - 42, -- 1823
			cardW - 28, -- 1823
			PALETTE.silkDim, -- 1823
			0.5, -- 1823
			false, -- 1823
			2 -- 1823
		) -- 1823
		local pillW = math.floor((cardW - 40) / 3) -- 1825
		local pillY = cardY + 42 -- 1826
		local pillBoxes = {} -- 1827
		local i = 0 -- 1828
		do -- 1828
			i = 0 -- 1829
			while i < #RELOAD_DEMO_PATHS do -- 1829
				pillBoxes[#pillBoxes + 1] = Rect(cardX + 14 + i * (pillW + 6), pillY, pillW, 24) -- 1830
				i = i + 1 -- 1829
			end -- 1829
		end -- 1829
		local hitPill = hitRectIndex(pillBoxes, inp.pointer, inp.inside) -- 1832
		local consumed = false -- 1833
		if inp.click and hitPill >= 0 then -- 1833
			self.demoIdx = hitPill -- 1835
			self.demoManual = true -- 1836
			consumed = true -- 1837
			if onSound ~= nil then -- 1837
				onSound("hover") -- 1838
			end -- 1838
		end -- 1838
		local cycle = 2.6 -- 1841
		if not self.demoManual then -- 1841
			self.demoIdx = math.floor(self.elapsed / cycle) % #RELOAD_DEMO_PATHS -- 1843
		end -- 1843
		local demoProg = self.elapsed % cycle / cycle -- 1845
		drawReloadGridDemo( -- 1847
			uiDraw, -- 1847
			uiInkDraw, -- 1847
			uiArt, -- 1847
			uiGlow, -- 1847
			texts, -- 1847
			cardX + cardW * 0.5, -- 1847
			cardY + 134, -- 1847
			36, -- 1847
			self.demoIdx, -- 1847
			demoProg, -- 1847
			"jit_gl" -- 1847
		) -- 1847
		do -- 1847
			i = 0 -- 1849
			while i < #RELOAD_DEMO_PATHS do -- 1849
				local pb = pillBoxes[i + 1] -- 1850
				local d = RELOAD_DEMO_PATHS[i + 1] -- 1851
				local active = i == self.demoIdx -- 1852
				uiDraw:drawRect( -- 1853
					pb, -- 1853
					active and Color(28, 34, 48, 238) or Color(16, 20, 30, 195) -- 1853
				) -- 1853
				uiInkDraw:drawRect( -- 1854
					pb, -- 1854
					Color(0, 0, 0, 0), -- 1854
					active and 1.25 or 0.8, -- 1854
					toColor(d.col, active and 240 or 140) -- 1854
				) -- 1854
				texts:put( -- 1855
					"xs", -- 1855
					d.shortTag, -- 1855
					pb.x + pb.width * 0.5, -- 1855
					pb.y + pb.height * 0.5, -- 1855
					toColor(active and PALETTE.textBright or d.col), -- 1855
					0.5, -- 1855
					0.5, -- 1855
					"Center", -- 1855
					0.2, -- 1855
					0.94, -- 1855
					0.08 -- 1855
				) -- 1855
				i = i + 1 -- 1849
			end -- 1849
		end -- 1849
		local rKey = reloadKeyTextFor(inp.mode, inp.layout) -- 1858
		texts:put( -- 1859
			"xs", -- 1859
			("按 [" .. rKey) .. "] 开盘 · 左下连到右上", -- 1859
			cardX + cardW * 0.5, -- 1859
			cardY + 20, -- 1859
			toColor(PALETTE.textMid), -- 1859
			0.5, -- 1859
			0.5, -- 1859
			"Center", -- 1859
			0.3, -- 1859
			0.92, -- 1859
			0.08 -- 1859
		) -- 1859
		if consumed or inp.click and inp.inside and cardRect:containsPoint(inp.pointer) then -- 1859
			return "consumed" -- 1861
		end -- 1861
		return "none" -- 1863
	end -- 1863
	texts:put( -- 1867
		"sm", -- 1867
		"山腰工台 · 改制火铳", -- 1867
		cardX + 16, -- 1867
		cardY + cardH - 23, -- 1867
		toColor(PALETTE.amberCore), -- 1867
		0, -- 1867
		0.5, -- 1867
		"Left", -- 1867
		0.8, -- 1867
		0.98, -- 1867
		0.08 -- 1867
	) -- 1867
	drawHairline( -- 1868
		uiInkDraw, -- 1868
		uiArt, -- 1868
		"jit_div", -- 1868
		cardX + cardW * 0.5, -- 1868
		cardY + cardH - 42, -- 1868
		cardW - 28, -- 1868
		PALETTE.silkDim, -- 1868
		0.5, -- 1868
		false, -- 1868
		2 -- 1868
	) -- 1868
	local row1Y = cardY + cardH - 86 -- 1870
	local row2Y = cardY + cardH - 144 -- 1871
	local function drawRecipeRow(ry, matSlot, wepSlot, label, accent, key) -- 1872
		uiDraw:drawRect( -- 1873
			Rect(cardX + 14, ry - 22, cardW - 28, 46), -- 1873
			Color(18, 22, 32, 220) -- 1873
		) -- 1873
		uiInkDraw:drawRect( -- 1874
			Rect(cardX + 14, ry - 22, cardW - 28, 46), -- 1874
			Color(0, 0, 0, 0), -- 1874
			0.9, -- 1874
			toColor(accent, 155) -- 1874
		) -- 1874
		uiArt:tryPlace( -- 1875
			matSlot, -- 1875
			key .. "_m", -- 1875
			cardX + 38, -- 1875
			ry, -- 1875
			24, -- 1875
			30, -- 1875
			{layer = 4} -- 1875
		) -- 1875
		drawArrowSegment( -- 1876
			uiInkDraw, -- 1876
			cardX + 58, -- 1876
			ry, -- 1876
			cardX + 82, -- 1876
			ry, -- 1876
			toColor(accent, 230), -- 1876
			1.6 -- 1876
		) -- 1876
		uiArt:tryPlace( -- 1877
			wepSlot, -- 1877
			key .. "_w", -- 1877
			cardX + 124, -- 1877
			ry, -- 1877
			64, -- 1877
			24, -- 1877
			{layer = 4} -- 1877
		) -- 1877
		texts:put( -- 1878
			"xs", -- 1878
			label, -- 1878
			cardX + 168, -- 1878
			ry, -- 1878
			toColor(accent), -- 1878
			0, -- 1878
			0.5, -- 1878
			"Left", -- 1878
			0.3, -- 1878
			0.96, -- 1878
			0.08 -- 1878
		) -- 1878
	end -- 1872
	drawRecipeRow( -- 1880
		row1Y, -- 1880
		"fe_icon_wood_tally", -- 1880
		"fe_weapon_lantern_gun", -- 1880
		"引路灯铳 · 强灯纹", -- 1880
		PALETTE.amberCore, -- 1880
		"jit_cr_1" -- 1880
	) -- 1880
	drawRecipeRow( -- 1881
		row2Y, -- 1881
		"fe_icon_bell_tally", -- 1881
		"fe_weapon_echo_gun", -- 1881
		"回声铳 · 强铃纹", -- 1881
		PALETTE.cyanCore, -- 1881
		"jit_cr_2" -- 1881
	) -- 1881
	local interKey = getActiveTarget():keyTagFor("interact", inp.mode, inp.layout) -- 1883
	texts:put( -- 1884
		"xs", -- 1884
		("走近工台按 [" .. interKey) .. "] 改制并当场试射", -- 1884
		cardX + cardW * 0.5, -- 1884
		cardY + 24, -- 1884
		toColor(PALETTE.textMid), -- 1884
		0.5, -- 1884
		0.5, -- 1884
		"Center", -- 1884
		0.3, -- 1884
		0.92, -- 1884
		0.08 -- 1884
	) -- 1884
	if inp.click and inp.inside and cardRect:containsPoint(inp.pointer) then -- 1884
		return "consumed" -- 1887
	end -- 1887
	return "none" -- 1889
end -- 1773
return ____exports -- 1773