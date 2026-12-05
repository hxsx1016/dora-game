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
	if showReloadBtn and inp.click and reloadBtnHover then -- 516
		self.showReloadOverlay = true -- 519
		self.reloadDemoManual = false -- 520
		if onSound ~= nil then -- 520
			onSound("confirm") -- 521
		end -- 521
		return "none" -- 522
	end -- 522
	if inp.click and hitPage >= 0 then -- 522
		if self.page ~= hitPage and onSound ~= nil then -- 522
			onSound("hover") -- 525
		end -- 525
		self.page = hitPage -- 526
	elseif inp.left or inp.swipeRight or inp.wheelY > 0.25 or inp.click and prevHover then -- 526
		self.page = (self.page + pageCount - 1) % pageCount -- 528
		if onSound ~= nil then -- 528
			onSound("hover") -- 529
		end -- 529
	elseif inp.right or inp.swipeLeft or inp.wheelY < -0.25 or inp.click and nextHover then -- 529
		self.page = (self.page + 1) % pageCount -- 531
		if onSound ~= nil then -- 531
			onSound("hover") -- 532
		end -- 532
	elseif inp.confirm and not (inp.click and (hitMode >= 0 or hitPage >= 0 or prevHover or nextHover or ctaHover or reloadBtnHover)) then -- 532
		local suppressPage1ClickConfirm = self.page == 0 and inp.click -- 535
		if not suppressPage1ClickConfirm then -- 535
			if self.page < pageCount - 1 then -- 535
				self.page = self.page + 1 -- 538
				if onSound ~= nil then -- 538
					onSound("hover") -- 539
				end -- 539
			elseif canLaunchStage then -- 539
				if onSound ~= nil then -- 539
					onSound("start") -- 541
				end -- 541
				return "startTutorial" -- 542
			else -- 542
				if onSound ~= nil then -- 542
					onSound("back") -- 544
				end -- 544
				return "back" -- 545
			end -- 545
		end -- 545
	end -- 545
	uiDraw:drawRect( -- 551
		Rect(0, 0, w, h), -- 551
		Color(9, 12, 19, 228) -- 551
	) -- 551
	texts:put( -- 552
		"banner", -- 552
		"新手教程", -- 552
		marginX, -- 552
		topHeadY, -- 552
		toColor(PALETTE.textBright), -- 552
		0, -- 552
		0.5, -- 552
		"Left", -- 552
		portrait and 2.6 or 4, -- 552
		0.98, -- 552
		0.1 -- 552
	) -- 552
	local curPageMeta = ____exports.TUTORIAL_BOOK_PAGES[self.page + 1] -- 553
	if portrait then -- 553
		texts:put( -- 555
			"xs", -- 555
			curPageMeta.fullTitle, -- 555
			marginX, -- 555
			topHeadY - (portrait and 24 or 30), -- 555
			toColor(PALETTE.amberCore), -- 555
			0, -- 555
			0.5, -- 555
			"Left", -- 555
			1, -- 555
			0.92, -- 555
			0.08 -- 555
		) -- 555
	else -- 555
		texts:put( -- 557
			"xs", -- 557
			curPageMeta.fullTitle, -- 557
			marginX + 208, -- 557
			topHeadY - 3, -- 557
			toColor(PALETTE.amberCore), -- 557
			0, -- 557
			0.5, -- 557
			"Left", -- 557
			1, -- 557
			0.92, -- 557
			0.08 -- 557
		) -- 557
	end -- 557
	drawHairline( -- 559
		uiInkDraw, -- 559
		uiArt, -- 559
		"tut_top_line", -- 559
		w * 0.5, -- 559
		topHeadY - (portrait and 56 or 23), -- 559
		w - marginX * 2, -- 559
		PALETTE.silkDim, -- 559
		0.55, -- 559
		false, -- 559
		2 -- 559
	) -- 559
	if hasMultiModes then -- 559
		local ti = 0 -- 563
		do -- 563
			ti = 0 -- 564
			while ti < #modeBoxes do -- 564
				local tb = modeBoxes[ti + 1] -- 565
				local active = self.modeTab == modeTabs[ti + 1].mode -- 566
				local hover = hitMode == ti -- 567
				uiDraw:drawRect( -- 568
					tb, -- 568
					active and toColor(PALETTE.cyanDim, 145) or Color(14, 18, 28, hover and 190 or 135) -- 568
				) -- 568
				uiInkDraw:drawRect( -- 569
					tb, -- 570
					Color(0, 0, 0, 0), -- 571
					0.95, -- 572
					toColor(active and PALETTE.cyanCore or (hover and PALETTE.textBright or PALETTE.silkDim), active and 235 or 150) -- 573
				) -- 573
				texts:put( -- 575
					"xs", -- 575
					modeTabs[ti + 1].label, -- 575
					tb.x + tb.width * 0.5, -- 575
					tb.y + tb.height * 0.5, -- 575
					toColor(active and PALETTE.textBright or PALETTE.textMid), -- 575
					0.5, -- 575
					0.5, -- 575
					"Center", -- 575
					0.6, -- 575
					active and 0.98 or 0.84, -- 575
					0.08 -- 575
				) -- 575
				ti = ti + 1 -- 564
			end -- 564
		end -- 564
	end -- 564
	if canLaunchStage then -- 564
		local breathe = 0.78 + 0.22 * math.sin(self.time * 3) -- 581
		fillRadialGlow( -- 582
			uiGlow, -- 582
			ctaX + ctaW * 0.5, -- 582
			ctaY + ctaH * 0.5, -- 582
			ctaW * 0.62, -- 582
			28, -- 582
			toColor(PALETTE.rouge, (ctaHover and 88 or 50) * breathe), -- 582
			Color(182, 58, 56, 0), -- 582
			12 -- 582
		) -- 582
		uiDraw:drawRect( -- 583
			ctaBox, -- 583
			toColor(ctaHover and PALETTE.rouge or PALETTE.rougeSoft, ctaHover and 238 or 208) -- 583
		) -- 583
		uiInkDraw:drawRect( -- 584
			ctaBox, -- 584
			Color(0, 0, 0, 0), -- 584
			1.25, -- 584
			toColor(PALETTE.crimsonCore, 238) -- 584
		) -- 584
		texts:put( -- 585
			"sm", -- 585
			"开始新手演练", -- 585
			ctaX + ctaW * 0.5, -- 585
			ctaY + ctaH * 0.5, -- 585
			toColor(PALETTE.sealText), -- 585
			0.5, -- 585
			0.5, -- 585
			"Center", -- 585
			1.4, -- 585
			1, -- 585
			0.08 -- 585
		) -- 585
	end -- 585
	do -- 585
		pi = 0 -- 589
		while pi < pageCount do -- 589
			local pb = pageBoxes[pi + 1] -- 590
			local active = self.page == pi -- 591
			local hover = hitPage == pi -- 592
			uiDraw:drawRect( -- 593
				pb, -- 593
				active and toColor(PALETTE.rougeSoft, 168) or Color(14, 18, 28, hover and 185 or 138) -- 593
			) -- 593
			uiInkDraw:drawRect( -- 594
				pb, -- 595
				Color(0, 0, 0, 0), -- 596
				active and 1.3 or 0.8, -- 597
				toColor(active and PALETTE.rouge or (hover and PALETTE.silkLine or PALETTE.silkDim), active and 240 or 145) -- 598
			) -- 598
			texts:put( -- 600
				"xs", -- 600
				____exports.TUTORIAL_BOOK_PAGES[pi + 1].shortTitle, -- 600
				pb.x + pb.width * 0.5, -- 600
				pb.y + pb.height * 0.5, -- 600
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 600
				0.5, -- 600
				0.5, -- 600
				"Center", -- 600
				0.8, -- 600
				active and 1 or 0.86, -- 600
				0.08 -- 600
			) -- 600
			pi = pi + 1 -- 589
		end -- 589
	end -- 589
	local areaY = portrait and backRowY + 50 or 78 + inp.safe.bottom * 0.4 -- 604
	local areaH = math.max(portrait and 380 or 300, pageBarY - (portrait and 10 or 12) - areaY) -- 605
	local areaW = w - marginX * 2 -- 606
	local stageRect = Rect(marginX, areaY, areaW, areaH) -- 607
	if self.page == 0 then -- 607
		self:drawPage1Controls( -- 610
			inp, -- 610
			uiDraw, -- 610
			uiInkDraw, -- 610
			uiArt, -- 610
			uiGlow, -- 610
			texts, -- 610
			stageRect, -- 610
			self.modeTab, -- 610
			inp.layout, -- 610
			onSound, -- 610
			portrait -- 610
		) -- 610
	elseif self.page == 1 then -- 610
		self:drawPage2Basics( -- 612
			uiDraw, -- 612
			uiInkDraw, -- 612
			uiArt, -- 612
			uiGlow, -- 612
			texts, -- 612
			stageRect, -- 612
			self.modeTab, -- 612
			portrait -- 612
		) -- 612
	elseif self.page == 2 then -- 612
		self:drawPage3Combat( -- 614
			uiDraw, -- 614
			uiInkDraw, -- 614
			uiArt, -- 614
			uiGlow, -- 614
			texts, -- 614
			stageRect, -- 614
			self.modeTab, -- 614
			inp.layout, -- 614
			portrait -- 614
		) -- 614
	else -- 614
		self:drawPage4Stealth( -- 616
			uiDraw, -- 616
			uiInkDraw, -- 616
			uiArt, -- 616
			uiGlow, -- 616
			texts, -- 616
			stageRect, -- 616
			self.modeTab, -- 616
			inp.layout, -- 616
			portrait -- 616
		) -- 616
	end -- 616
	local backKey = inp.mode == "gamepad" and target:keyTagFor("back", "gamepad", inp.layout) or (inp.mode == "touch" and "返回" or "ESC / 右键") -- 620
	local backKeyW = inp.mode == "touch" and 64 or 96 -- 623
	local backTextY = portrait and backRowY + 13 or footerY + 13 -- 624
	drawSilkKeycap( -- 625
		uiInkDraw, -- 625
		texts, -- 625
		marginX, -- 625
		backRowY + 1, -- 625
		backKeyW, -- 625
		24, -- 625
		backKey, -- 625
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 625
		0.94, -- 625
		backHover -- 625
	) -- 625
	texts:put( -- 626
		"sm", -- 626
		backLabel, -- 626
		marginX + backKeyW + 10, -- 626
		backTextY, -- 626
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 626
		0, -- 626
		0.5, -- 626
		"Left", -- 626
		1.2, -- 626
		0.94, -- 626
		0.08 -- 626
	) -- 626
	uiDraw:drawRect( -- 628
		prevBox, -- 628
		Color(16, 20, 30, prevHover and 220 or 165) -- 628
	) -- 628
	uiInkDraw:drawRect( -- 629
		prevBox, -- 629
		Color(0, 0, 0, 0), -- 629
		0.9, -- 629
		toColor(prevHover and PALETTE.amberCore or PALETTE.silkDim, prevHover and 225 or 145) -- 629
	) -- 629
	texts:put( -- 630
		"xs", -- 630
		"< 上一页", -- 630
		prevBox.x + prevBox.width * 0.5, -- 630
		prevBox.y + prevBox.height * 0.5, -- 630
		toColor(prevHover and PALETTE.amberCore or PALETTE.textMid), -- 630
		0.5, -- 630
		0.5, -- 630
		"Center", -- 630
		0.6, -- 630
		0.95, -- 630
		0.08 -- 630
	) -- 630
	if portrait then -- 630
		uiDraw:drawRect( -- 633
			Rect(prevBox.x + prevBox.width + 10, footerY, navBtnW, navBtnH), -- 633
			Color(16, 20, 30, 200) -- 633
		) -- 633
		uiInkDraw:drawRect( -- 634
			Rect(prevBox.x + prevBox.width + 10, footerY, navBtnW, navBtnH), -- 634
			Color(0, 0, 0, 0), -- 634
			0.9, -- 634
			toColor(PALETTE.silkDim, 175) -- 634
		) -- 634
		texts:put( -- 635
			"sm", -- 635
			(tostring(self.page + 1) .. " / ") .. tostring(pageCount), -- 635
			prevBox.x + prevBox.width + 10 + navBtnW * 0.5, -- 635
			footerY + navBtnH * 0.5, -- 635
			toColor(PALETTE.textBright), -- 635
			0.5, -- 635
			0.5, -- 635
			"Center", -- 635
			0.8, -- 635
			0.95, -- 635
			0.08 -- 635
		) -- 635
	else -- 635
		texts:put( -- 637
			"sm", -- 637
			(tostring(self.page + 1) .. " / ") .. tostring(pageCount), -- 637
			w * 0.5, -- 637
			footerY + 13, -- 637
			toColor(PALETTE.textBright), -- 637
			0.5, -- 637
			0.5, -- 637
			"Center", -- 637
			0.8, -- 637
			0.95, -- 637
			0.08 -- 637
		) -- 637
	end -- 637
	uiDraw:drawRect( -- 639
		nextBox, -- 639
		Color(16, 20, 30, nextHover and 220 or 165) -- 639
	) -- 639
	uiInkDraw:drawRect( -- 640
		nextBox, -- 640
		Color(0, 0, 0, 0), -- 640
		0.9, -- 640
		toColor(nextHover and PALETTE.amberCore or PALETTE.silkDim, nextHover and 225 or 145) -- 640
	) -- 640
	texts:put( -- 641
		"xs", -- 641
		"下一页 >", -- 641
		nextBox.x + nextBox.width * 0.5, -- 641
		nextBox.y + nextBox.height * 0.5, -- 641
		toColor(nextHover and PALETTE.amberCore or PALETTE.textMid), -- 641
		0.5, -- 641
		0.5, -- 641
		"Center", -- 641
		0.6, -- 641
		0.95, -- 641
		0.08 -- 641
	) -- 641
	if showReloadBtn then -- 641
		uiDraw:drawRect( -- 644
			reloadBtnBox, -- 644
			Color(26, 24, 20, reloadBtnHover and 235 or 190) -- 644
		) -- 644
		uiInkDraw:drawRect( -- 645
			reloadBtnBox, -- 645
			Color(0, 0, 0, 0), -- 645
			1, -- 645
			toColor(reloadBtnHover and PALETTE.amberCore or PALETTE.amber, 220) -- 645
		) -- 645
		texts:put( -- 646
			"xs", -- 646
			"3×3 换弹图解", -- 646
			reloadBtnBox.x + reloadBtnBox.width * 0.5, -- 646
			reloadBtnBox.y + reloadBtnBox.height * 0.5, -- 646
			toColor(PALETTE.amberCore), -- 646
			0.5, -- 646
			0.5, -- 646
			"Center", -- 646
			0.4, -- 646
			0.96, -- 646
			0.08 -- 646
		) -- 646
	elseif portrait then -- 646
		texts:put( -- 648
			"xs", -- 648
			canLaunchStage and "左右翻页 · 顶部页签直选" or "暂歇可随时查阅", -- 648
			w - marginX, -- 648
			backTextY, -- 648
			toColor(PALETTE.textDim), -- 648
			1, -- 648
			0.5, -- 648
			"Right", -- 648
			0.5, -- 648
			0.86, -- 648
			0.08 -- 648
		) -- 648
	else -- 648
		local rightNote = canLaunchStage and (hasMultiModes and "左右翻页 · LB/RB 切端 · 随时点右上实操" or "左右键或滚轮翻页 · 点右上立刻实操") or "暂歇可随时查阅 · 返回标题可进演练" -- 650
		texts:put( -- 653
			"xs", -- 653
			rightNote, -- 653
			w - marginX, -- 653
			footerY + 13, -- 653
			toColor(PALETTE.textDim), -- 653
			1, -- 653
			0.5, -- 653
			"Right", -- 653
			0.5, -- 653
			0.86, -- 653
			0.08 -- 653
		) -- 653
	end -- 653
	return "none" -- 656
end -- 390
function TutorialBookRenderer.prototype.drawReloadCheatSheetOverlay(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, onSound) -- 660
	local cardW = math.min(620, w - 96) -- 671
	local cardH = math.min(390, h - 120) -- 672
	local cx = (w - cardW) * 0.5 -- 673
	local cy = (h - cardH) * 0.5 -- 674
	local closeBox = Rect(cx + cardW - 102, cy + cardH - 46, 82, 28) -- 675
	local closeHover = inp.inside and closeBox:containsPoint(inp.pointer) -- 676
	local pillW = math.floor((cardW - 88) / 3) -- 679
	local pillH = 30 -- 680
	local pillY = cy + 62 -- 681
	local pillBoxes = {} -- 682
	local i = 0 -- 683
	do -- 683
		i = 0 -- 684
		while i < #RELOAD_DEMO_PATHS do -- 684
			pillBoxes[#pillBoxes + 1] = Rect(cx + 32 + i * (pillW + 12), pillY, pillW, pillH) -- 685
			i = i + 1 -- 684
		end -- 684
	end -- 684
	local hitPill = hitRectIndex(pillBoxes, inp.pointer, inp.inside) -- 687
	if inp.back or inp.rightClick or inp.click and closeHover then -- 687
		self.showReloadOverlay = false -- 690
		if onSound ~= nil then -- 690
			onSound("back") -- 691
		end -- 691
		return -- 692
	end -- 692
	if inp.click and hitPill >= 0 then -- 692
		self.reloadDemoIdx = hitPill -- 695
		self.reloadDemoManual = true -- 696
		if onSound ~= nil then -- 696
			onSound("hover") -- 697
		end -- 697
	elseif inp.left then -- 697
		self.reloadDemoIdx = (self.reloadDemoIdx + #RELOAD_DEMO_PATHS - 1) % #RELOAD_DEMO_PATHS -- 699
		self.reloadDemoManual = true -- 700
		if onSound ~= nil then -- 700
			onSound("hover") -- 701
		end -- 701
	elseif inp.right then -- 701
		self.reloadDemoIdx = (self.reloadDemoIdx + 1) % #RELOAD_DEMO_PATHS -- 703
		self.reloadDemoManual = true -- 704
		if onSound ~= nil then -- 704
			onSound("hover") -- 705
		end -- 705
	end -- 705
	local cycle = 2.8 -- 708
	if not self.reloadDemoManual then -- 708
		self.reloadDemoIdx = math.floor(self.time / cycle) % #RELOAD_DEMO_PATHS -- 710
	end -- 710
	local demoProg = self.time % cycle / cycle -- 712
	local activeDemo = RELOAD_DEMO_PATHS[self.reloadDemoIdx + 1] -- 713
	uiDraw:drawRect( -- 715
		Rect(0, 0, w, h), -- 715
		Color(7, 10, 16, 210) -- 715
	) -- 715
	uiDraw:drawRect( -- 716
		Rect(cx, cy, cardW, cardH), -- 716
		Color(14, 18, 28, 246) -- 716
	) -- 716
	drawFiligreeCorners( -- 717
		uiInkDraw, -- 717
		uiArt, -- 717
		"tut_reload_ov", -- 717
		cx, -- 717
		cy, -- 717
		cardW, -- 717
		cardH, -- 717
		PALETTE.amberCore, -- 717
		0.85, -- 717
		26, -- 717
		true, -- 717
		5 -- 717
	) -- 717
	texts:put( -- 719
		"md", -- 719
		"慢时 3×3 换弹盘速查", -- 719
		cx + 28, -- 719
		cy + cardH - 32, -- 719
		toColor(PALETTE.textBright), -- 719
		0, -- 719
		0.5, -- 719
		"Left", -- 719
		1.4, -- 719
		0.98, -- 719
		0.08 -- 719
	) -- 719
	uiDraw:drawRect( -- 720
		closeBox, -- 720
		Color(24, 28, 40, closeHover and 235 or 185) -- 720
	) -- 720
	uiInkDraw:drawRect( -- 721
		closeBox, -- 721
		Color(0, 0, 0, 0), -- 721
		0.95, -- 721
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 220) -- 721
	) -- 721
	texts:put( -- 722
		"xs", -- 722
		"返回图解", -- 722
		closeBox.x + closeBox.width * 0.5, -- 722
		closeBox.y + closeBox.height * 0.5, -- 722
		toColor(PALETTE.textBright), -- 722
		0.5, -- 722
		0.5, -- 722
		"Center", -- 722
		0.4, -- 722
		0.94, -- 722
		0.08 -- 722
	) -- 722
	drawHairline( -- 723
		uiInkDraw, -- 723
		uiArt, -- 723
		"tut_reload_div", -- 723
		w * 0.5, -- 723
		cy + cardH - 54, -- 723
		cardW - 56, -- 723
		PALETTE.silkDim, -- 723
		0.55, -- 723
		false, -- 723
		2 -- 723
	) -- 723
	texts:put( -- 726
		"sm", -- 726
		activeDemo.title, -- 726
		w * 0.5, -- 726
		cy + cardH - 78, -- 726
		toColor(activeDemo.col), -- 726
		0.5, -- 726
		0.5, -- 726
		"Center", -- 726
		0.6, -- 726
		0.98, -- 726
		0.08 -- 726
	) -- 726
	drawReloadGridDemo( -- 727
		uiDraw, -- 727
		uiInkDraw, -- 727
		uiArt, -- 727
		uiGlow, -- 727
		texts, -- 727
		w * 0.5, -- 727
		cy + cardH * 0.5 + 4, -- 727
		46, -- 727
		self.reloadDemoIdx, -- 727
		demoProg, -- 727
		"tut_ov_gl" -- 727
	) -- 727
	do -- 727
		i = 0 -- 730
		while i < #RELOAD_DEMO_PATHS do -- 730
			local pb = pillBoxes[i + 1] -- 731
			local active = i == self.reloadDemoIdx -- 732
			local d = RELOAD_DEMO_PATHS[i + 1] -- 733
			uiDraw:drawRect( -- 734
				pb, -- 734
				active and Color(28, 34, 48, 238) or Color(16, 20, 30, 190) -- 734
			) -- 734
			uiInkDraw:drawRect( -- 735
				pb, -- 735
				Color(0, 0, 0, 0), -- 735
				active and 1.35 or 0.85, -- 735
				toColor(d.col, active and 240 or 135) -- 735
			) -- 735
			texts:put( -- 736
				"xs", -- 736
				d.shortTag, -- 736
				pb.x + pb.width * 0.5, -- 736
				pb.y + pb.height * 0.5, -- 736
				toColor(active and PALETTE.textBright or d.col), -- 736
				0.5, -- 736
				0.5, -- 736
				"Center", -- 736
				0.4, -- 736
				0.96, -- 736
				0.08 -- 736
			) -- 736
			i = i + 1 -- 730
		end -- 730
	end -- 730
	local rKey = reloadKeyTextFor(self.modeTab, inp.layout) -- 739
	texts:put( -- 740
		"xs", -- 740
		("按 [" .. rKey) .. "] 开盘降速 · 一笔从左下连至右上", -- 740
		w * 0.5, -- 740
		cy + 28, -- 740
		toColor(PALETTE.textMid), -- 740
		0.5, -- 740
		0.5, -- 740
		"Center", -- 740
		0.4, -- 740
		0.92, -- 740
		0.08 -- 740
	) -- 740
end -- 660
function TutorialBookRenderer.prototype.drawPage1Controls(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout, onSound, portrait) -- 744
	if portrait == nil then -- 744
		portrait = false -- 755
	end -- 755
	local gap = 18 -- 757
	local left -- 758
	local right -- 759
	if portrait then -- 759
		local topH = math.floor(stage.height * 0.56 + 0.5) -- 762
		left = Rect(stage.x, stage.y + stage.height - topH, stage.width, topH) -- 763
		right = Rect(stage.x, stage.y, stage.width, stage.height - topH - gap) -- 764
	else -- 764
		local leftW = math.floor(stage.width * 0.64 + 0.5) -- 766
		local rightW = stage.width - leftW - gap -- 767
		left = Rect(stage.x, stage.y, leftW, stage.height) -- 768
		right = Rect(stage.x + leftW + gap, stage.y, rightW, stage.height) -- 769
	end -- 769
	if inp.up then -- 769
		self.selectedActionIdx = (self.selectedActionIdx + #ACTION_SPECS - 1) % #ACTION_SPECS -- 774
		self.actionManual = true -- 775
		if onSound ~= nil then -- 775
			onSound("hover") -- 776
		end -- 776
	elseif inp.down then -- 776
		self.selectedActionIdx = (self.selectedActionIdx + 1) % #ACTION_SPECS -- 778
		self.actionManual = true -- 779
		if onSound ~= nil then -- 779
			onSound("hover") -- 780
		end -- 780
	elseif not self.actionManual then -- 780
		self.selectedActionIdx = math.floor(self.time / 3.4) % #ACTION_SPECS -- 782
	end -- 782
	uiDraw:drawRect( -- 786
		left, -- 786
		Color(14, 18, 27, 224) -- 786
	) -- 786
	drawFiligreeCorners( -- 787
		uiInkDraw, -- 787
		uiArt, -- 787
		"tut_p1_l", -- 787
		left.x, -- 787
		left.y, -- 787
		left.width, -- 787
		left.height, -- 787
		PALETTE.silkDim, -- 787
		0.65, -- 787
		22, -- 787
		true, -- 787
		2 -- 787
	) -- 787
	uiDraw:drawRect( -- 788
		right, -- 788
		Color(14, 18, 27, 232) -- 788
	) -- 788
	drawFiligreeCorners( -- 789
		uiInkDraw, -- 789
		uiArt, -- 789
		"tut_p1_r", -- 789
		right.x, -- 789
		right.y, -- 789
		right.width, -- 789
		right.height, -- 789
		PALETTE.amberDim, -- 789
		0.72, -- 789
		22, -- 789
		true, -- 789
		2 -- 789
	) -- 789
	local hotspots = {} -- 791
	local cx = left.x + left.width * 0.5 -- 792
	local cy = left.y + left.height * 0.5 -- 793
	if mode == "kbm" then -- 793
		local ks = math.max( -- 797
			40, -- 797
			math.min( -- 797
				50, -- 797
				math.floor(left.width * 0.068) -- 797
			) -- 797
		) -- 797
		local kg = 8 -- 798
		local kbX = left.x + math.max( -- 799
			28, -- 799
			math.floor(left.width * 0.06 + 0.5) -- 799
		) -- 799
		local kbY = cy - ks * 1.45 -- 800
		local wasdRect = Rect(kbX, kbY + ks + kg, (ks + kg) * 3 - kg, (ks + kg) * 2 - kg) -- 801
		local eRect = Rect(kbX + (ks + kg) * 2, kbY + (ks + kg) * 2, ks, ks) -- 802
		local fRect = Rect(kbX + (ks + kg) * 3, kbY + ks + kg, ks, ks) -- 803
		local shiftRect = Rect( -- 804
			kbX, -- 804
			kbY, -- 804
			math.floor(ks * 1.55 + 0.5), -- 804
			ks - 4 -- 804
		) -- 804
		local ctrlRect = Rect( -- 805
			kbX + math.floor(ks * 1.55 + 0.5) + kg, -- 805
			kbY, -- 805
			math.floor(ks * 1.25 + 0.5), -- 805
			ks - 4 -- 805
		) -- 805
		local spaceRect = Rect( -- 806
			kbX + math.floor(ks * 2.8 + 0.5) + kg * 2, -- 806
			kbY, -- 806
			math.floor(ks * 1.5 + 0.5), -- 806
			ks - 4 -- 806
		) -- 806
		local mx = left.x + left.width - math.max( -- 807
			194, -- 807
			math.floor(left.width * 0.28 + 0.5) -- 807
		) -- 807
		local my = cy - 68 -- 808
		local mw = 96 -- 809
		local mh = 142 -- 810
		local lmbRect = Rect(mx + 2, my + mh * 0.5, mw * 0.5 - 3, mh * 0.48) -- 811
		local rmbRect = Rect(mx + mw * 0.5 + 1, my + mh * 0.5, mw * 0.5 - 3, mh * 0.48) -- 812
		hotspots[#hotspots + 1] = {rect = eRect, actionIdx = 3} -- 815
		hotspots[#hotspots + 1] = {rect = fRect, actionIdx = 2} -- 816
		hotspots[#hotspots + 1] = {rect = wasdRect, actionIdx = 0} -- 817
		hotspots[#hotspots + 1] = {rect = shiftRect, actionIdx = 1} -- 818
		hotspots[#hotspots + 1] = {rect = ctrlRect, actionIdx = 5} -- 819
		hotspots[#hotspots + 1] = {rect = spaceRect, actionIdx = 4} -- 820
		hotspots[#hotspots + 1] = {rect = lmbRect, actionIdx = 2} -- 821
		hotspots[#hotspots + 1] = {rect = rmbRect, actionIdx = 3} -- 822
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 824
		local sel = self.selectedActionIdx -- 825
		local moveOn = sel == 0 -- 828
		local covOn = sel == 1 -- 829
		local fireOn = sel == 2 -- 830
		local intOn = sel == 3 -- 831
		local jmpOn = sel == 4 -- 832
		local crcOn = sel == 5 -- 833
		drawKeyBox( -- 835
			uiDraw, -- 835
			uiInkDraw, -- 835
			texts, -- 835
			kbX + ks + kg, -- 835
			kbY + (ks + kg) * 2, -- 835
			ks, -- 835
			ks, -- 835
			"W", -- 835
			PALETTE.cyanCore, -- 835
			moveOn -- 835
		) -- 835
		drawKeyBox( -- 836
			uiDraw, -- 836
			uiInkDraw, -- 836
			texts, -- 836
			kbX, -- 836
			kbY + ks + kg, -- 836
			ks, -- 836
			ks, -- 836
			"A", -- 836
			PALETTE.cyanCore, -- 836
			moveOn -- 836
		) -- 836
		drawKeyBox( -- 837
			uiDraw, -- 837
			uiInkDraw, -- 837
			texts, -- 837
			kbX + ks + kg, -- 837
			kbY + ks + kg, -- 837
			ks, -- 837
			ks, -- 837
			"S", -- 837
			PALETTE.cyanCore, -- 837
			moveOn -- 837
		) -- 837
		drawKeyBox( -- 838
			uiDraw, -- 838
			uiInkDraw, -- 838
			texts, -- 838
			kbX + (ks + kg) * 2, -- 838
			kbY + ks + kg, -- 838
			ks, -- 838
			ks, -- 838
			"D", -- 838
			PALETTE.cyanCore, -- 838
			moveOn -- 838
		) -- 838
		drawKeyBox( -- 839
			uiDraw, -- 839
			uiInkDraw, -- 839
			texts, -- 839
			eRect.x, -- 839
			eRect.y, -- 839
			eRect.width, -- 839
			eRect.height, -- 839
			"E", -- 839
			PALETTE.amberCore, -- 839
			intOn -- 839
		) -- 839
		drawKeyBox( -- 840
			uiDraw, -- 840
			uiInkDraw, -- 840
			texts, -- 840
			fRect.x, -- 840
			fRect.y, -- 840
			fRect.width, -- 840
			fRect.height, -- 840
			"F", -- 840
			PALETTE.rouge, -- 840
			fireOn -- 840
		) -- 840
		drawKeyBox( -- 841
			uiDraw, -- 841
			uiInkDraw, -- 841
			texts, -- 841
			shiftRect.x, -- 841
			shiftRect.y, -- 841
			shiftRect.width, -- 841
			shiftRect.height, -- 841
			"SHIFT", -- 841
			PALETTE.emerald, -- 841
			covOn -- 841
		) -- 841
		drawKeyBox( -- 842
			uiDraw, -- 842
			uiInkDraw, -- 842
			texts, -- 842
			ctrlRect.x, -- 842
			ctrlRect.y, -- 842
			ctrlRect.width, -- 842
			ctrlRect.height, -- 842
			"CTRL", -- 842
			PALETTE.emerald, -- 842
			crcOn -- 842
		) -- 842
		drawKeyBox( -- 843
			uiDraw, -- 843
			uiInkDraw, -- 843
			texts, -- 843
			spaceRect.x, -- 843
			spaceRect.y, -- 843
			spaceRect.width, -- 843
			spaceRect.height, -- 843
			"SPACE", -- 843
			PALETTE.cyan, -- 843
			jmpOn -- 843
		) -- 843
		uiDraw:drawRect( -- 846
			Rect(mx, my, mw, mh), -- 846
			Color(20, 25, 36, 228) -- 846
		) -- 846
		uiInkDraw:drawRect( -- 847
			Rect(mx, my, mw, mh), -- 847
			Color(0, 0, 0, 0), -- 847
			1.3, -- 847
			toColor(PALETTE.silkLine, 190) -- 847
		) -- 847
		uiDraw:drawRect( -- 848
			lmbRect, -- 848
			toColor(fireOn and PALETTE.rouge or PALETTE.rougeSoft, fireOn and 205 or 130) -- 848
		) -- 848
		uiInkDraw:drawRect( -- 849
			lmbRect, -- 849
			Color(0, 0, 0, 0), -- 849
			fireOn and 1.8 or 1, -- 849
			toColor(PALETTE.rouge, fireOn and 250 or 195) -- 849
		) -- 849
		uiDraw:drawRect( -- 850
			rmbRect, -- 850
			toColor(PALETTE.amberDim, 105) -- 850
		) -- 850
		uiInkDraw:drawRect( -- 851
			rmbRect, -- 851
			Color(0, 0, 0, 0), -- 851
			1, -- 851
			toColor(PALETTE.amberCore, 185) -- 851
		) -- 851
		uiDraw:drawRect( -- 852
			Rect(mx + mw * 0.5 - 3, my + mh * 0.72, 6, 18), -- 852
			Color(12, 15, 22, 238) -- 852
		) -- 852
		uiInkDraw:drawRect( -- 853
			Rect(mx + mw * 0.5 - 3, my + mh * 0.72, 6, 18), -- 853
			Color(0, 0, 0, 0), -- 853
			0.9, -- 853
			toColor(PALETTE.silkLine, 200) -- 853
		) -- 853
		texts:put( -- 854
			"xs", -- 854
			"左键", -- 854
			lmbRect.x + lmbRect.width * 0.44, -- 854
			lmbRect.y + lmbRect.height * 0.44, -- 854
			toColor(PALETTE.sealText), -- 854
			0.5, -- 854
			0.5, -- 854
			"Center", -- 854
			0, -- 854
			0.95, -- 854
			0.08 -- 854
		) -- 854
		texts:put( -- 855
			"xs", -- 855
			"右键", -- 855
			rmbRect.x + rmbRect.width * 0.56, -- 855
			rmbRect.y + rmbRect.height * 0.44, -- 855
			toColor(PALETTE.amberCore), -- 855
			0.5, -- 855
			0.5, -- 855
			"Center", -- 855
			0, -- 855
			0.92, -- 855
			0.08 -- 855
		) -- 855
		texts:put( -- 856
			"xs", -- 856
			"移动瞄准", -- 856
			mx + mw * 0.5, -- 856
			my + 28, -- 856
			toColor(PALETTE.textMid), -- 856
			0.5, -- 856
			0.5, -- 856
			"Center", -- 856
			0, -- 856
			0.9, -- 856
			0.08 -- 856
		) -- 856
		drawLeaderCallout( -- 859
			uiInkDraw, -- 859
			texts, -- 859
			kbX + ks * 1.5 + kg, -- 859
			kbY + (ks + kg) * 3 - 4, -- 859
			kbX + ks * 1.5 + kg, -- 859
			kbY + (ks + kg) * 3 + 36, -- 859
			"移动 · 上下切道", -- 859
			PALETTE.cyanCore, -- 859
			"Center", -- 859
			moveOn -- 859
		) -- 859
		drawLeaderCallout( -- 860
			uiInkDraw, -- 860
			texts, -- 860
			eRect.x + eRect.width * 0.5, -- 860
			eRect.y + eRect.height, -- 860
			eRect.x + eRect.width + 24, -- 860
			eRect.y + eRect.height + 30, -- 860
			"交互 · 推车 · 安抚", -- 860
			PALETTE.amberCore, -- 860
			"Left", -- 860
			intOn -- 860
		) -- 860
		drawLeaderCallout( -- 861
			uiInkDraw, -- 861
			texts, -- 861
			shiftRect.x + shiftRect.width * 0.45, -- 861
			shiftRect.y, -- 861
			shiftRect.x + shiftRect.width * 0.45, -- 861
			shiftRect.y - 38, -- 861
			"贴掩体 / 轻步", -- 861
			PALETTE.emerald, -- 861
			"Center", -- 861
			covOn -- 861
		) -- 861
		drawLeaderCallout( -- 862
			uiInkDraw, -- 862
			texts, -- 862
			ctrlRect.x + ctrlRect.width * 0.5, -- 862
			ctrlRect.y, -- 862
			ctrlRect.x + ctrlRect.width * 0.5, -- 862
			ctrlRect.y - 68, -- 862
			"蹲下钻桌底", -- 862
			PALETTE.emerald, -- 862
			"Center", -- 862
			crcOn -- 862
		) -- 862
		drawLeaderCallout( -- 863
			uiInkDraw, -- 863
			texts, -- 863
			spaceRect.x + spaceRect.width * 0.5, -- 863
			spaceRect.y, -- 863
			spaceRect.x + spaceRect.width * 0.5, -- 863
			spaceRect.y - 38, -- 863
			"翻滚 / 跳跃", -- 863
			PALETTE.cyan, -- 863
			"Center", -- 863
			jmpOn -- 863
		) -- 863
		drawLeaderCallout( -- 864
			uiInkDraw, -- 864
			texts, -- 864
			lmbRect.x + lmbRect.width * 0.5, -- 864
			lmbRect.y + lmbRect.height, -- 864
			mx + 20, -- 864
			my + mh + 36, -- 864
			"射击 / 丢瓶", -- 864
			PALETTE.rouge, -- 864
			"Center", -- 864
			fireOn -- 864
		) -- 864
		drawLeaderCallout( -- 865
			uiInkDraw, -- 865
			texts, -- 865
			rmbRect.x + rmbRect.width * 0.72, -- 865
			my, -- 865
			mx + mw * 0.65, -- 865
			my - 34, -- 865
			"取消 / 换弹", -- 865
			PALETTE.amberCore, -- 865
			"Center", -- 865
			false -- 865
		) -- 865
		texts:put( -- 867
			"xs", -- 867
			"长按 R 重试检查点 · ESC 暂歇", -- 867
			cx, -- 867
			left.y + 22, -- 867
			toColor(PALETTE.textDim), -- 867
			0.5, -- 867
			0.5, -- 867
			"Center", -- 867
			0.4, -- 867
			0.86, -- 867
			0.08 -- 867
		) -- 867
	elseif mode == "gamepad" then -- 867
		local isNin = layout == "nintendo" -- 869
		local gw = math.max( -- 870
			250, -- 870
			math.min(316, left.width - 230) -- 870
		) -- 870
		local gh = 152 -- 871
		local gx = cx - gw * 0.5 -- 872
		local gy = cy - gh * 0.5 - 6 -- 873
		local ltRect = Rect(gx + 16, gy + gh + 6, 94, 26) -- 875
		local rtRect = Rect(gx + gw - 110, gy + gh + 6, 94, 26) -- 876
		local lStickRect = Rect(gx + 38, gy + 56, 68, 68) -- 877
		local rStickRect = Rect(cx + 8, gy + 24, 58, 58) -- 878
		local fx = gx + gw - 66 -- 879
		local fy = gy + 94 -- 880
		local yRect = Rect(fx - 15, fy + 18, 30, 24) -- 881
		local xRect = Rect(fx - 47, fy - 10, 30, 24) -- 882
		local bRect = Rect(fx + 17, fy - 10, 30, 24) -- 883
		local aRect = Rect(fx - 15, fy - 38, 30, 24) -- 884
		hotspots[#hotspots + 1] = {rect = lStickRect, actionIdx = 0} -- 886
		hotspots[#hotspots + 1] = {rect = ltRect, actionIdx = 1} -- 887
		hotspots[#hotspots + 1] = {rect = rtRect, actionIdx = 2} -- 888
		hotspots[#hotspots + 1] = {rect = rStickRect, actionIdx = 2} -- 889
		hotspots[#hotspots + 1] = {rect = yRect, actionIdx = 3} -- 890
		hotspots[#hotspots + 1] = {rect = xRect, actionIdx = 3} -- 891
		hotspots[#hotspots + 1] = {rect = isNin and bRect or aRect, actionIdx = 4} -- 892
		hotspots[#hotspots + 1] = {rect = isNin and aRect or bRect, actionIdx = 5} -- 893
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 895
		local sel = self.selectedActionIdx -- 896
		uiDraw:drawRect( -- 899
			Rect(gx, gy + 22, gw, gh - 22), -- 899
			Color(20, 25, 36, 228) -- 899
		) -- 899
		uiInkDraw:drawRect( -- 900
			Rect(gx, gy + 22, gw, gh - 22), -- 900
			Color(0, 0, 0, 0), -- 900
			1.3, -- 900
			toColor(PALETTE.silkLine, 185) -- 900
		) -- 900
		drawKeyBox( -- 901
			uiDraw, -- 901
			uiInkDraw, -- 901
			texts, -- 901
			ltRect.x, -- 901
			ltRect.y, -- 901
			ltRect.width, -- 901
			ltRect.height, -- 901
			"LT / LB", -- 901
			PALETTE.emerald, -- 901
			sel == 1 -- 901
		) -- 901
		drawKeyBox( -- 902
			uiDraw, -- 902
			uiInkDraw, -- 902
			texts, -- 902
			rtRect.x, -- 902
			rtRect.y, -- 902
			rtRect.width, -- 902
			rtRect.height, -- 902
			"RT", -- 902
			PALETTE.rouge, -- 902
			sel == 2 -- 902
		) -- 902
		local lsx = lStickRect.x + lStickRect.width * 0.5 -- 905
		local lsy = lStickRect.y + lStickRect.height * 0.5 -- 906
		drawThinRing( -- 907
			uiInkDraw, -- 907
			Vec2(lsx, lsy), -- 907
			28, -- 907
			sel == 0 and 2.4 or 1.6, -- 907
			toColor(PALETTE.cyanCore, sel == 0 and 250 or 210) -- 907
		) -- 907
		drawThinRing( -- 908
			uiInkDraw, -- 908
			Vec2(lsx, lsy), -- 908
			13, -- 908
			1.3, -- 908
			toColor(PALETTE.emerald, 195) -- 908
		) -- 908
		texts:put( -- 909
			"xs", -- 909
			"L", -- 909
			lsx, -- 909
			lsy, -- 909
			toColor(PALETTE.textBright), -- 909
			0.5, -- 909
			0.5, -- 909
			"Center", -- 909
			0, -- 909
			0.94, -- 909
			0.08 -- 909
		) -- 909
		local rsx = rStickRect.x + rStickRect.width * 0.5 -- 912
		local rsy = rStickRect.y + rStickRect.height * 0.5 -- 913
		drawThinRing( -- 914
			uiInkDraw, -- 914
			Vec2(rsx, rsy), -- 914
			22, -- 914
			sel == 2 and 2.2 or 1.5, -- 914
			toColor(PALETTE.amberCore, sel == 2 and 245 or 200) -- 914
		) -- 914
		texts:put( -- 915
			"xs", -- 915
			"R", -- 915
			rsx, -- 915
			rsy, -- 915
			toColor(PALETTE.amberCore), -- 915
			0.5, -- 915
			0.5, -- 915
			"Center", -- 915
			0, -- 915
			0.92, -- 915
			0.08 -- 915
		) -- 915
		drawKeyBox( -- 918
			uiDraw, -- 918
			uiInkDraw, -- 918
			texts, -- 918
			yRect.x, -- 918
			yRect.y, -- 918
			yRect.width, -- 918
			yRect.height, -- 918
			"Y", -- 918
			PALETTE.amberCore, -- 918
			sel == 3 -- 918
		) -- 918
		drawKeyBox( -- 919
			uiDraw, -- 919
			uiInkDraw, -- 919
			texts, -- 919
			xRect.x, -- 919
			xRect.y, -- 919
			xRect.width, -- 919
			xRect.height, -- 919
			"X", -- 919
			PALETTE.amber, -- 919
			sel == 3 -- 919
		) -- 919
		local ____drawKeyBox_2 = drawKeyBox -- 920
		local ____array_1 = __TS__SparseArrayNew( -- 920
			uiDraw, -- 920
			uiInkDraw, -- 920
			texts, -- 920
			bRect.x, -- 920
			bRect.y, -- 920
			bRect.width, -- 920
			bRect.height, -- 920
			"B", -- 920
			isNin and PALETTE.cyan or PALETTE.emerald -- 920
		) -- 920
		local ____isNin_0 -- 920
		if isNin then -- 920
			____isNin_0 = sel == 4 -- 920
		else -- 920
			____isNin_0 = sel == 5 -- 920
		end -- 920
		__TS__SparseArrayPush(____array_1, ____isNin_0) -- 920
		____drawKeyBox_2(__TS__SparseArraySpread(____array_1)) -- 920
		local ____drawKeyBox_5 = drawKeyBox -- 921
		local ____array_4 = __TS__SparseArrayNew( -- 921
			uiDraw, -- 921
			uiInkDraw, -- 921
			texts, -- 921
			aRect.x, -- 921
			aRect.y, -- 921
			aRect.width, -- 921
			aRect.height, -- 921
			"A", -- 921
			isNin and PALETTE.emerald or PALETTE.cyan -- 921
		) -- 921
		local ____isNin_3 -- 921
		if isNin then -- 921
			____isNin_3 = sel == 5 -- 921
		else -- 921
			____isNin_3 = sel == 4 -- 921
		end -- 921
		__TS__SparseArrayPush(____array_4, ____isNin_3) -- 921
		____drawKeyBox_5(__TS__SparseArraySpread(____array_4)) -- 921
		drawLeaderCallout( -- 924
			uiInkDraw, -- 924
			texts, -- 924
			ltRect.x + ltRect.width * 0.5, -- 924
			ltRect.y + ltRect.height, -- 924
			ltRect.x + ltRect.width * 0.5, -- 924
			ltRect.y + ltRect.height + 34, -- 924
			"贴掩体 / 轻步", -- 924
			PALETTE.emerald, -- 924
			"Center", -- 924
			sel == 1 -- 924
		) -- 924
		drawLeaderCallout( -- 925
			uiInkDraw, -- 925
			texts, -- 925
			rtRect.x + rtRect.width * 0.5, -- 925
			rtRect.y + rtRect.height, -- 925
			rtRect.x + rtRect.width * 0.5, -- 925
			rtRect.y + rtRect.height + 34, -- 925
			"射击 / 丢瓶", -- 925
			PALETTE.rouge, -- 925
			"Center", -- 925
			sel == 2 -- 925
		) -- 925
		drawLeaderCallout( -- 926
			uiInkDraw, -- 926
			texts, -- 926
			lsx - 28, -- 926
			lsy, -- 926
			gx - 26, -- 926
			lsy, -- 926
			"移动 / 轻推慢走", -- 926
			PALETTE.cyanCore, -- 926
			"Right", -- 926
			sel == 0 -- 926
		) -- 926
		drawLeaderCallout( -- 927
			uiInkDraw, -- 927
			texts, -- 927
			rsx, -- 927
			rsy - 24, -- 927
			rsx, -- 927
			gy - 24, -- 927
			"右摇杆瞄准", -- 927
			PALETTE.amberCore, -- 927
			"Center", -- 927
			sel == 2 -- 927
		) -- 927
		drawLeaderCallout( -- 928
			uiInkDraw, -- 928
			texts, -- 928
			yRect.x + yRect.width, -- 928
			yRect.y + 12, -- 928
			gx + gw + 22, -- 928
			yRect.y + 20, -- 928
			"Y/RB 交互安抚", -- 928
			PALETTE.amberCore, -- 928
			"Left", -- 928
			sel == 3 -- 928
		) -- 928
		if isNin then -- 928
			drawLeaderCallout( -- 930
				uiInkDraw, -- 930
				texts, -- 930
				bRect.x + bRect.width, -- 930
				bRect.y + 12, -- 930
				gx + gw + 22, -- 930
				bRect.y + 10, -- 930
				"B 翻滚/跳", -- 930
				PALETTE.cyan, -- 930
				"Left", -- 930
				sel == 4 -- 930
			) -- 930
			drawLeaderCallout( -- 931
				uiInkDraw, -- 931
				texts, -- 931
				aRect.x + aRect.width, -- 931
				aRect.y + 12, -- 931
				gx + gw + 22, -- 931
				aRect.y - 6, -- 931
				"A 蹲伏/换弹", -- 931
				PALETTE.emerald, -- 931
				"Left", -- 931
				sel == 5 -- 931
			) -- 931
		else -- 931
			drawLeaderCallout( -- 933
				uiInkDraw, -- 933
				texts, -- 933
				bRect.x + bRect.width, -- 933
				bRect.y + 12, -- 933
				gx + gw + 22, -- 933
				bRect.y + 10, -- 933
				"B 蹲伏/换弹", -- 933
				PALETTE.emerald, -- 933
				"Left", -- 933
				sel == 5 -- 933
			) -- 933
			drawLeaderCallout( -- 934
				uiInkDraw, -- 934
				texts, -- 934
				aRect.x + aRect.width, -- 934
				aRect.y + 12, -- 934
				gx + gw + 22, -- 934
				aRect.y - 6, -- 934
				"A 翻滚/跳", -- 934
				PALETTE.cyan, -- 934
				"Left", -- 934
				sel == 4 -- 934
			) -- 934
		end -- 934
		texts:put( -- 937
			"xs", -- 937
			(isNin and "日系布局" or "标准布局") .. " · START 暂歇 · 长按 BACK 重试", -- 937
			cx, -- 937
			left.y + 22, -- 937
			toColor(PALETTE.textDim), -- 937
			0.5, -- 937
			0.5, -- 937
			"Center", -- 937
			0.4, -- 937
			0.86, -- 937
			0.08 -- 937
		) -- 937
	else -- 937
		local sx = left.x + 28 -- 940
		local sy = left.y + 62 -- 941
		local sw = left.width - 56 -- 942
		local sh = left.height - 110 -- 943
		uiDraw:drawRect( -- 944
			Rect(sx, sy, sw, sh), -- 944
			Color(12, 16, 24, 232) -- 944
		) -- 944
		uiInkDraw:drawRect( -- 945
			Rect(sx, sy, sw, sh), -- 945
			Color(0, 0, 0, 0), -- 945
			1.2, -- 945
			toColor(PALETTE.silkDim, 175) -- 945
		) -- 945
		local jx = sx + math.max(92, sw * 0.18) -- 947
		local jy = sy + math.max(82, sh * 0.34) -- 948
		local aimX = sx + sw * 0.52 -- 949
		local aimY = sy + sh * 0.64 -- 950
		local bx = sx + sw - math.max(76, sw * 0.13) -- 951
		local by = sy + math.max(62, sh * 0.24) -- 952
		local joyRect = Rect(jx - 50, jy - 50, 100, 100) -- 954
		local aimRect = Rect(aimX - 68, aimY - 36, 136, 72) -- 955
		local fireBtnRect = Rect(bx - 30, by - 30, 60, 60) -- 956
		local intBtnRect = Rect(bx - 92, by - 6, 48, 48) -- 957
		local covBtnRect = Rect(bx - 42, by + 48, 48, 48) -- 958
		local jmpBtnRect = Rect(bx - 102, by + 56, 48, 48) -- 959
		hotspots[#hotspots + 1] = {rect = joyRect, actionIdx = 0} -- 961
		hotspots[#hotspots + 1] = {rect = aimRect, actionIdx = 2} -- 962
		hotspots[#hotspots + 1] = {rect = fireBtnRect, actionIdx = 2} -- 963
		hotspots[#hotspots + 1] = {rect = intBtnRect, actionIdx = 3} -- 964
		hotspots[#hotspots + 1] = {rect = covBtnRect, actionIdx = 1} -- 965
		hotspots[#hotspots + 1] = {rect = jmpBtnRect, actionIdx = 4} -- 966
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 968
		local sel = self.selectedActionIdx -- 969
		drawThinRing( -- 972
			uiInkDraw, -- 972
			Vec2(jx, jy), -- 972
			46, -- 972
			sel == 0 and 2.4 or 1.6, -- 972
			toColor(PALETTE.cyanCore, sel == 0 and 248 or 210) -- 972
		) -- 972
		drawThinRing( -- 973
			uiInkDraw, -- 973
			Vec2(jx, jy), -- 973
			23, -- 973
			1.4, -- 973
			toColor(PALETTE.emerald, 195) -- 973
		) -- 973
		uiInkDraw:drawDot( -- 974
			Vec2(jx + 10, jy + 6), -- 974
			11, -- 974
			toColor(PALETTE.cyanCore, 230) -- 974
		) -- 974
		drawLeaderCallout( -- 975
			uiInkDraw, -- 975
			texts, -- 975
			jx, -- 975
			jy + 48, -- 975
			jx, -- 975
			jy + 82, -- 975
			"内圈轻步 · 外圈奔跑", -- 975
			PALETTE.cyanCore, -- 975
			"Center", -- 975
			sel == 0 -- 975
		) -- 975
		fillRadialGlow( -- 978
			uiGlow, -- 978
			aimX, -- 978
			aimY, -- 978
			38, -- 978
			26, -- 978
			toColor(PALETTE.rouge, sel == 2 and 78 or 48), -- 978
			Color(182, 58, 56, 0), -- 978
			10 -- 978
		) -- 978
		drawArrowSegment( -- 979
			uiInkDraw, -- 979
			aimX - 36, -- 979
			aimY - 14, -- 979
			aimX + 38, -- 979
			aimY + 14, -- 979
			toColor(PALETTE.amberCore, 235), -- 979
			1.8 -- 979
		) -- 979
		texts:put( -- 980
			"xs", -- 980
			"拖屏瞄准 · 滑入取消圈放弃", -- 980
			aimX, -- 980
			aimY + 34, -- 980
			toColor(sel == 2 and PALETTE.textBright or PALETTE.amberCore), -- 980
			0.5, -- 980
			0.5, -- 980
			"Center", -- 980
			0.3, -- 980
			0.94, -- 980
			0.08 -- 980
		) -- 980
		uiDraw:drawDot( -- 983
			Vec2(bx, by), -- 983
			28, -- 983
			toColor(PALETTE.rougeSoft, sel == 2 and 205 or 150) -- 983
		) -- 983
		drawThinRing( -- 984
			uiInkDraw, -- 984
			Vec2(bx, by), -- 984
			28, -- 984
			sel == 2 and 2.2 or 1.5, -- 984
			toColor(PALETTE.rouge, 240) -- 984
		) -- 984
		texts:put( -- 985
			"xs", -- 985
			"射/投", -- 985
			bx, -- 985
			by, -- 985
			toColor(PALETTE.sealText), -- 985
			0.5, -- 985
			0.5, -- 985
			"Center", -- 985
			0, -- 985
			0.96, -- 985
			0.08 -- 985
		) -- 985
		uiDraw:drawDot( -- 987
			Vec2(bx - 72, by + 18), -- 987
			23, -- 987
			Color(20, 26, 38, sel == 3 and 240 or 205) -- 987
		) -- 987
		drawThinRing( -- 988
			uiInkDraw, -- 988
			Vec2(bx - 72, by + 18), -- 988
			23, -- 988
			sel == 3 and 2 or 1.4, -- 988
			toColor(PALETTE.amberCore, 225) -- 988
		) -- 988
		texts:put( -- 989
			"xs", -- 989
			"交互", -- 989
			bx - 72, -- 989
			by + 18, -- 989
			toColor(PALETTE.amberCore), -- 989
			0.5, -- 989
			0.5, -- 989
			"Center", -- 989
			0, -- 989
			0.94, -- 989
			0.08 -- 989
		) -- 989
		uiDraw:drawDot( -- 991
			Vec2(bx - 16, by + 76), -- 991
			24, -- 991
			Color(20, 26, 38, (sel == 1 or sel == 5) and 240 or 205) -- 991
		) -- 991
		drawThinRing( -- 992
			uiInkDraw, -- 992
			Vec2(bx - 16, by + 76), -- 992
			24, -- 992
			(sel == 1 or sel == 5) and 2 or 1.4, -- 992
			toColor(PALETTE.emerald, 225) -- 992
		) -- 992
		texts:put( -- 993
			"xs", -- 993
			"掩/蹲", -- 993
			bx - 16, -- 993
			by + 76, -- 993
			toColor(PALETTE.emerald), -- 993
			0.5, -- 993
			0.5, -- 993
			"Center", -- 993
			0, -- 993
			0.94, -- 993
			0.08 -- 993
		) -- 993
		uiDraw:drawDot( -- 995
			Vec2(bx - 82, by + 84), -- 995
			24, -- 995
			Color(20, 26, 38, sel == 4 and 240 or 205) -- 995
		) -- 995
		drawThinRing( -- 996
			uiInkDraw, -- 996
			Vec2(bx - 82, by + 84), -- 996
			24, -- 996
			sel == 4 and 2 or 1.4, -- 996
			toColor(PALETTE.cyan, 225) -- 996
		) -- 996
		texts:put( -- 997
			"xs", -- 997
			"滚/跳", -- 997
			bx - 82, -- 997
			by + 84, -- 997
			toColor(PALETTE.cyanCore), -- 997
			0.5, -- 997
			0.5, -- 997
			"Center", -- 997
			0, -- 997
			0.94, -- 997
			0.08 -- 997
		) -- 997
		texts:put( -- 999
			"xs", -- 999
			"竖屏自动切为上画面 + 下掌机台 · 推车点一次即锁柄", -- 999
			cx, -- 999
			left.y + 24, -- 999
			toColor(PALETTE.textDim), -- 999
			0.5, -- 999
			0.5, -- 999
			"Center", -- 999
			0.3, -- 999
			0.88, -- 999
			0.08 -- 999
		) -- 999
	end -- 999
	self:drawPage1ActionPreview( -- 1003
		inp, -- 1003
		uiDraw, -- 1003
		uiInkDraw, -- 1003
		uiArt, -- 1003
		uiGlow, -- 1003
		texts, -- 1003
		right, -- 1003
		mode, -- 1003
		layout, -- 1003
		onSound, -- 1003
		portrait -- 1003
	) -- 1003
end -- 744
function TutorialBookRenderer.prototype.applyPage1Hotspots(self, inp, hotspots, onSound) -- 1006
	if not inp.inside then -- 1006
		return -- 1011
	end -- 1011
	local i = 0 -- 1012
	do -- 1012
		i = 0 -- 1013
		while i < #hotspots do -- 1013
			if hotspots[i + 1].rect:containsPoint(inp.pointer) then -- 1013
				local nextIdx = hotspots[i + 1].actionIdx -- 1015
				if nextIdx ~= self.selectedActionIdx then -- 1015
					self.selectedActionIdx = nextIdx -- 1017
					if onSound ~= nil then -- 1017
						onSound("hover") -- 1018
					end -- 1018
				end -- 1018
				self.actionManual = true -- 1020
				return -- 1021
			end -- 1021
			i = i + 1 -- 1013
		end -- 1013
	end -- 1013
end -- 1006
function TutorialBookRenderer.prototype.drawPage1ActionPreview(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, box, mode, layout, onSound, portrait) -- 1026
	if portrait == nil then -- 1026
		portrait = false -- 1037
	end -- 1037
	local spec = ACTION_SPECS[self.selectedActionIdx + 1] -- 1039
	local keyStr = actionKeyTextFor(spec.id, mode, layout) -- 1040
	local cx = box.x + box.width * 0.5 -- 1041
	local topY = box.y + box.height - (portrait and 26 or 34) -- 1044
	drawFloatingKeyBadge( -- 1045
		uiInkDraw, -- 1045
		texts, -- 1045
		cx, -- 1045
		topY, -- 1045
		keyStr, -- 1045
		spec.accent, -- 1045
		1 -- 1045
	) -- 1045
	texts:put( -- 1046
		"md", -- 1046
		spec.title, -- 1046
		cx, -- 1046
		topY - (portrait and 28 or 34), -- 1046
		toColor(PALETTE.textBright), -- 1046
		0.5, -- 1046
		0.5, -- 1046
		"Center", -- 1046
		1.2, -- 1046
		0.98, -- 1046
		0.08 -- 1046
	) -- 1046
	local stagePad = 18 -- 1049
	local stX = box.x + stagePad -- 1050
	local stY = box.y + (portrait and 66 or 92) -- 1051
	local stW = box.width - stagePad * 2 -- 1052
	local stH = math.max(portrait and 132 or 150, topY - (portrait and 44 or 56) - stY) -- 1053
	uiDraw:drawRect( -- 1054
		Rect(stX, stY, stW, stH), -- 1054
		Color(10, 14, 22, 238) -- 1054
	) -- 1054
	uiInkDraw:drawRect( -- 1055
		Rect(stX, stY, stW, stH), -- 1055
		Color(0, 0, 0, 0), -- 1055
		0.9, -- 1055
		toColor(spec.accent, 140) -- 1055
	) -- 1055
	local gY = stY + 26 -- 1057
	uiInkDraw:drawSegment( -- 1058
		Vec2(stX + 10, gY), -- 1058
		Vec2(stX + stW - 10, gY), -- 1058
		1.1, -- 1058
		toColor(PALETTE.silkDim, 145) -- 1058
	) -- 1058
	local t = self.time % 2.4 / 2.4 -- 1060
	local runFrame = math.floor(self.time * 6) % 2 -- 1061
	if spec.id == "move" then -- 1061
		local walkX = stX + stW * (0.24 + 0.52 * (0.5 - 0.5 * math.cos(t * math.pi * 2))) -- 1065
		local facing = t < 0.5 and 1 or -1 -- 1066
		local depthShift = t > 0.35 and t < 0.75 and 20 or 0 -- 1067
		local scale = depthShift > 0 and 0.88 or 1 -- 1068
		uiInkDraw:drawSegment( -- 1069
			Vec2(stX + 18, gY + 22), -- 1069
			Vec2(stX + stW - 18, gY + 22), -- 1069
			0.7, -- 1069
			toColor(PALETTE.cyanDim, 110) -- 1069
		) -- 1069
		uiArt:tryPlace( -- 1070
			"soldier_run", -- 1070
			"p1_act_move", -- 1070
			walkX, -- 1070
			gY + depthShift, -- 1070
			84 * scale, -- 1070
			108 * scale, -- 1070
			{frame = runFrame, facing = facing, layer = 4} -- 1070
		) -- 1070
		if depthShift > 0 then -- 1070
			drawArrowSegment( -- 1072
				uiInkDraw, -- 1072
				walkX, -- 1072
				gY + 6, -- 1072
				walkX, -- 1072
				gY + 24, -- 1072
				toColor(PALETTE.cyanCore, 220), -- 1072
				1.6 -- 1072
			) -- 1072
		end -- 1072
	elseif spec.id == "cover" then -- 1072
		local covX = cx + 8 -- 1075
		uiArt:tryPlace( -- 1076
			"cover_stone", -- 1076
			"p1_act_cov_st", -- 1076
			covX, -- 1076
			gY, -- 1076
			54, -- 1076
			48, -- 1076
			{layer = 2} -- 1076
		) -- 1076
		uiArt:tryPlace( -- 1077
			"soldier_cover", -- 1077
			"p1_act_cov_zs", -- 1077
			covX - 38, -- 1077
			gY, -- 1077
			84, -- 1077
			104, -- 1077
			{facing = 1, layer = 4} -- 1077
		) -- 1077
		if t > 0.35 and t < 0.75 then -- 1077
			drawArrowSegment( -- 1079
				uiInkDraw, -- 1079
				stX + stW - 14, -- 1079
				gY + 34, -- 1079
				covX + 26, -- 1079
				gY + 34, -- 1079
				toColor(PALETTE.rouge, 235), -- 1079
				2 -- 1079
			) -- 1079
			fillRadialGlow( -- 1080
				uiGlow, -- 1080
				covX + 24, -- 1080
				gY + 34, -- 1080
				18, -- 1080
				18, -- 1080
				toColor(PALETTE.amberCore, 110), -- 1080
				Color(244, 234, 214, 0), -- 1080
				8 -- 1080
			) -- 1080
			uiArt:tryPlace( -- 1081
				"fe_vfx_hit_spark", -- 1081
				"p1_act_cov_sp", -- 1081
				covX + 24, -- 1081
				gY + 34, -- 1081
				24, -- 1081
				24, -- 1081
				{layer = 5} -- 1081
			) -- 1081
		end -- 1081
		uiInkDraw:drawArc( -- 1083
			Vec2(covX - 10, gY + 32), -- 1083
			24, -- 1083
			-55, -- 1083
			55, -- 1083
			2, -- 1083
			toColor(PALETTE.emerald, 235) -- 1083
		) -- 1083
	elseif spec.id == "fire" then -- 1083
		local sx = stX + stW * 0.3 -- 1085
		local ex = stX + stW * 0.76 -- 1086
		local firing = t > 0.35 and t < 0.72 -- 1087
		local enemyDown = t > 0.52 -- 1088
		uiArt:tryPlace( -- 1089
			firing and "soldier_fire" or "soldier_idle", -- 1089
			"p1_act_fire_zs", -- 1089
			sx, -- 1089
			gY, -- 1089
			90, -- 1089
			108, -- 1089
			{facing = 1, layer = 4} -- 1089
		) -- 1089
		uiArt:tryPlace( -- 1090
			enemyDown and "enemy_down" or "enemy_aim", -- 1090
			"p1_act_fire_en", -- 1090
			ex, -- 1090
			gY, -- 1090
			72, -- 1090
			100, -- 1090
			{facing = -1, layer = 3, refHeight = 63} -- 1090
		) -- 1090
		if firing then -- 1090
			uiArt:tryPlace( -- 1092
				"fe_vfx_muzzle", -- 1092
				"p1_act_fire_mz", -- 1092
				sx + 54, -- 1092
				gY + 72, -- 1092
				24, -- 1092
				16, -- 1092
				{layer = 5} -- 1092
			) -- 1092
			uiInkDraw:drawSegment( -- 1093
				Vec2(sx + 58, gY + 72), -- 1093
				Vec2(ex - 12, gY + (enemyDown and 26 or 68)), -- 1093
				2, -- 1093
				toColor(PALETTE.amberCore, 235) -- 1093
			) -- 1093
			fillRadialGlow( -- 1094
				uiGlow, -- 1094
				sx + 56, -- 1094
				gY + 72, -- 1094
				18, -- 1094
				14, -- 1094
				toColor(PALETTE.amberCore, 95), -- 1094
				Color(244, 234, 214, 0), -- 1094
				8 -- 1094
			) -- 1094
		end -- 1094
	elseif spec.id == "interact" then -- 1094
		local pushPhase = t < 0.5 -- 1097
		if pushPhase then -- 1097
			local shift = t / 0.5 * 44 -- 1099
			uiArt:tryPlace( -- 1100
				"prop_cart", -- 1100
				"p1_act_int_cart", -- 1100
				stX + stW * 0.44 + shift, -- 1100
				gY, -- 1100
				64, -- 1100
				46, -- 1100
				{layer = 3} -- 1100
			) -- 1100
			uiArt:tryPlace( -- 1101
				"soldier_push", -- 1101
				"p1_act_int_zs", -- 1101
				stX + stW * 0.25 + shift, -- 1101
				gY, -- 1101
				84, -- 1101
				104, -- 1101
				{frame = runFrame, facing = 1, layer = 4} -- 1101
			) -- 1101
		else -- 1101
			local sub = (t - 0.5) / 0.5 -- 1103
			uiArt:tryPlace( -- 1104
				"soldier_knock", -- 1104
				"p1_act_int_kn", -- 1104
				cx - 28, -- 1104
				gY, -- 1104
				82, -- 1104
				104, -- 1104
				{ -- 1104
					frame = math.floor(sub * 4) % 2, -- 1104
					facing = 1, -- 1104
					layer = 4 -- 1104
				} -- 1104
			) -- 1104
			uiArt:tryPlace( -- 1105
				sub > 0.6 and "child_idle" or "child_fear", -- 1105
				"p1_act_int_xm", -- 1105
				cx + 28, -- 1105
				gY, -- 1105
				56, -- 1105
				78, -- 1105
				{facing = -1, layer = 4} -- 1105
			) -- 1105
			if sub > 0.6 then -- 1105
				drawCheckMark( -- 1107
					uiInkDraw, -- 1107
					cx + 28, -- 1107
					gY + 90, -- 1107
					7, -- 1107
					toColor(PALETTE.emerald, 240) -- 1107
				) -- 1107
			end -- 1107
		end -- 1107
	elseif spec.id == "jump" then -- 1107
		local dash = t < 0.6 and t / 0.6 or 1 -- 1111
		local px = stX + stW * (0.24 + 0.48 * dash) -- 1112
		local rolling = t > 0.12 and t < 0.58 -- 1113
		uiArt:tryPlace( -- 1114
			rolling and "soldier_roll" or "soldier_idle", -- 1114
			"p1_act_jmp_zs", -- 1114
			px, -- 1114
			gY, -- 1114
			86, -- 1114
			104, -- 1114
			{facing = 1, layer = 4} -- 1114
		) -- 1114
		if rolling then -- 1114
			uiInkDraw:drawSegment( -- 1116
				Vec2(stX + 18, gY + 64), -- 1116
				Vec2(stX + stW - 18, gY + 64), -- 1116
				1.6, -- 1116
				toColor(PALETTE.rouge, 210) -- 1116
			) -- 1116
		end -- 1116
	else -- 1116
		uiArt:tryPlace( -- 1120
			"prop_table", -- 1120
			"p1_act_crc_tb", -- 1120
			cx, -- 1120
			gY, -- 1120
			106, -- 1120
			62, -- 1120
			{layer = 2} -- 1120
		) -- 1120
		local px = stX + stW * (0.16 + 0.68 * t) -- 1121
		local under = px > cx - 64 and px < cx + 64 -- 1122
		uiArt:tryPlace( -- 1123
			under and "child_crouch" or "child_run", -- 1123
			"p1_act_crc_xm", -- 1123
			px, -- 1123
			gY, -- 1123
			64, -- 1123
			78, -- 1123
			{frame = runFrame, facing = 1, layer = 4} -- 1123
		) -- 1123
		drawThinRing( -- 1124
			uiInkDraw, -- 1124
			Vec2(px, gY + 8), -- 1124
			under and 15 or 25, -- 1124
			1.5, -- 1124
			toColor(PALETTE.emerald, 205) -- 1124
		) -- 1124
	end -- 1124
	texts:put( -- 1128
		"sm", -- 1128
		spec.shortNote, -- 1128
		cx, -- 1128
		box.y + (portrait and 48 or 62), -- 1128
		toColor(PALETTE.amberCore), -- 1128
		0.5, -- 1128
		0.5, -- 1128
		"Center", -- 1128
		0.6, -- 1128
		0.96, -- 1128
		0.08 -- 1128
	) -- 1128
	local dotGap = 24 -- 1131
	local dotStartX = cx - (#ACTION_SPECS - 1) * dotGap * 0.5 -- 1132
	local dotY = box.y + (portrait and 22 or 26) -- 1133
	local di = 0 -- 1134
	do -- 1134
		di = 0 -- 1135
		while di < #ACTION_SPECS do -- 1135
			local dx = dotStartX + di * dotGap -- 1136
			local dBox = Rect(dx - 10, dotY - 10, 20, 20) -- 1137
			local dHit = inp.inside and dBox:containsPoint(inp.pointer) -- 1138
			if inp.click and dHit then -- 1138
				self.selectedActionIdx = di -- 1140
				self.actionManual = true -- 1141
				if onSound ~= nil then -- 1141
					onSound("hover") -- 1142
				end -- 1142
			end -- 1142
			local active = di == self.selectedActionIdx -- 1144
			local col = ACTION_SPECS[di + 1].accent -- 1145
			if active then -- 1145
				uiInkDraw:drawDot( -- 1147
					Vec2(dx, dotY), -- 1147
					5.5, -- 1147
					toColor(col, 245) -- 1147
				) -- 1147
			else -- 1147
				drawThinRing( -- 1149
					uiInkDraw, -- 1149
					Vec2(dx, dotY), -- 1149
					4.2, -- 1149
					1.4, -- 1149
					toColor(dHit and PALETTE.textBright or PALETTE.silkDim, 195) -- 1149
				) -- 1149
			end -- 1149
			di = di + 1 -- 1135
		end -- 1135
	end -- 1135
end -- 1026
function TutorialBookRenderer.prototype.drawPage2Basics(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, portrait) -- 1155
	if portrait == nil then -- 1155
		portrait = false -- 1163
	end -- 1163
	local gap = 16 -- 1165
	local topH = math.floor(stage.height * (portrait and 0.58 or 0.64) + 0.5) -- 1166
	local botH = stage.height - topH - gap -- 1167
	local topRect = Rect(stage.x, stage.y + botH + gap, stage.width, topH) -- 1168
	uiDraw:drawRect( -- 1171
		topRect, -- 1171
		Color(13, 17, 26, 232) -- 1171
	) -- 1171
	drawFiligreeCorners( -- 1172
		uiInkDraw, -- 1172
		uiArt, -- 1172
		"tut_p2_top", -- 1172
		topRect.x, -- 1172
		topRect.y, -- 1172
		topRect.width, -- 1172
		topRect.height, -- 1172
		PALETTE.cyanDim, -- 1172
		0.7, -- 1172
		24, -- 1172
		true, -- 1172
		2 -- 1172
	) -- 1172
	local depthKey = mode == "kbm" and "W / S" or "左摇杆上下" -- 1174
	texts:put( -- 1175
		"md", -- 1175
		("遇障挡路 · 按 [" .. depthKey) .. "] 往里侧绕过", -- 1175
		topRect.x + 26, -- 1175
		topRect.y + topRect.height - 28, -- 1175
		toColor(PALETTE.textBright), -- 1175
		0, -- 1175
		0.5, -- 1175
		"Left", -- 1175
		1.2, -- 1175
		0.98, -- 1175
		0.08 -- 1175
	) -- 1175
	local roadBot = topRect.y + 26 -- 1178
	local roadH = math.min(186, topRect.height - 96) -- 1179
	local roadTop = roadBot + roadH -- 1180
	local inset = math.min(82, topRect.width * 0.08) -- 1181
	local rL = topRect.x + 36 -- 1182
	local rR = topRect.x + topRect.width - 36 -- 1183
	uiDraw:drawPolygon( -- 1185
		{ -- 1185
			Vec2(rL, roadBot), -- 1186
			Vec2(rR, roadBot), -- 1187
			Vec2(rR - inset, roadTop), -- 1188
			Vec2(rL + inset, roadTop) -- 1189
		}, -- 1189
		Color(22, 26, 36, 220), -- 1190
		1, -- 1190
		toColor(PALETTE.silkDim, 120) -- 1190
	) -- 1190
	local yMidLine = roadBot + roadH * 0.36 -- 1192
	local yFarLine = roadBot + roadH * 0.68 -- 1193
	uiInkDraw:drawSegment( -- 1194
		Vec2(rL + inset * 0.36, yMidLine), -- 1194
		Vec2(rR - inset * 0.36, yMidLine), -- 1194
		0.85, -- 1194
		toColor(PALETTE.silkDim, 110) -- 1194
	) -- 1194
	uiInkDraw:drawSegment( -- 1195
		Vec2(rL + inset * 0.68, yFarLine), -- 1195
		Vec2(rR - inset * 0.68, yFarLine), -- 1195
		0.85, -- 1195
		toColor(PALETTE.cyanDim, 130) -- 1195
	) -- 1195
	texts:put( -- 1198
		"xs", -- 1198
		"里侧", -- 1198
		rL + inset * 0.82 + 12, -- 1198
		(yFarLine + roadTop) * 0.5, -- 1198
		toColor(PALETTE.amberCore), -- 1198
		0, -- 1198
		0.5, -- 1198
		"Left", -- 1198
		0.4, -- 1198
		0.94, -- 1198
		0.08 -- 1198
	) -- 1198
	texts:put( -- 1199
		"xs", -- 1199
		"主路", -- 1199
		rL + inset * 0.52 + 12, -- 1199
		(yMidLine + yFarLine) * 0.5, -- 1199
		toColor(PALETTE.textMid), -- 1199
		0, -- 1199
		0.5, -- 1199
		"Left", -- 1199
		0.4, -- 1199
		0.86, -- 1199
		0.08 -- 1199
	) -- 1199
	texts:put( -- 1200
		"xs", -- 1200
		"外侧", -- 1200
		rL + inset * 0.18 + 12, -- 1200
		(roadBot + yMidLine) * 0.5, -- 1200
		toColor(PALETTE.textDim), -- 1200
		0, -- 1200
		0.5, -- 1200
		"Left", -- 1200
		0.4, -- 1200
		0.8, -- 1200
		0.08 -- 1200
	) -- 1200
	local laneMidY = (yMidLine + yFarLine) * 0.5 - 6 -- 1203
	local laneFarY = (yFarLine + roadTop) * 0.5 - 4 -- 1204
	local barX = topRect.x + topRect.width * 0.47 -- 1205
	local goalX = topRect.x + topRect.width * 0.74 -- 1206
	uiArt:tryPlace( -- 1208
		"cover_wood", -- 1208
		"tut_p2_bar", -- 1208
		barX, -- 1208
		laneMidY, -- 1208
		74, -- 1208
		56, -- 1208
		{layer = 4} -- 1208
	) -- 1208
	local pulse = 0.72 + 0.28 * math.sin(self.time * 4.2) -- 1210
	fillRadialGlow( -- 1211
		uiGlow, -- 1211
		goalX, -- 1211
		laneFarY + 26, -- 1211
		30 * pulse, -- 1211
		24 * pulse, -- 1211
		toColor(PALETTE.amberCore, 72), -- 1211
		Color(244, 234, 214, 0), -- 1211
		10 -- 1211
	) -- 1211
	drawThinRing( -- 1212
		uiInkDraw, -- 1212
		Vec2(goalX, laneFarY + 4), -- 1212
		21, -- 1212
		1.8, -- 1212
		toColor(PALETTE.amberCore, 220) -- 1212
	) -- 1212
	drawDiamond( -- 1213
		uiInkDraw, -- 1213
		goalX, -- 1213
		laneFarY + 42, -- 1213
		10, -- 1213
		10, -- 1213
		Color(14, 18, 26, 225), -- 1213
		1.4, -- 1213
		toColor(PALETTE.amberCore, 248) -- 1213
	) -- 1213
	drawDiamond( -- 1214
		uiInkDraw, -- 1214
		goalX, -- 1214
		laneFarY + 42, -- 1214
		4.5, -- 1214
		4.5, -- 1214
		toColor(PALETTE.amberCore, 250) -- 1214
	) -- 1214
	local startX = topRect.x + topRect.width * 0.22 -- 1217
	local turnX = barX - 96 -- 1218
	uiInkDraw:drawSegment( -- 1219
		Vec2(startX, laneMidY + 6), -- 1219
		Vec2(turnX, laneMidY + 6), -- 1219
		1.2, -- 1219
		toColor(PALETTE.cyanDim, 130) -- 1219
	) -- 1219
	uiInkDraw:drawSegment( -- 1220
		Vec2(turnX, laneMidY + 6), -- 1220
		Vec2(turnX + 36, laneFarY + 6), -- 1220
		1.4, -- 1220
		toColor(PALETTE.cyan, 185) -- 1220
	) -- 1220
	drawArrowSegment( -- 1221
		uiInkDraw, -- 1221
		turnX + 36, -- 1221
		laneFarY + 6, -- 1221
		goalX - 24, -- 1221
		laneFarY + 6, -- 1221
		toColor(PALETTE.cyan, 195), -- 1221
		1.4 -- 1221
	) -- 1221
	local p = self.time % 4.2 / 4.2 -- 1224
	local runFrame = math.floor(self.time * 7) % 2 -- 1225
	local zx = startX -- 1226
	local zy = laneMidY -- 1227
	local zScale = 1 -- 1228
	local moving = true -- 1229
	local showUpKey = false -- 1230
	local reached = false -- 1231
	if p < 0.24 then -- 1231
		local k = p / 0.24 -- 1234
		zx = startX + (turnX - startX) * k -- 1235
		zy = laneMidY -- 1236
	elseif p < 0.42 then -- 1236
		local k = (p - 0.24) / 0.18 -- 1238
		zx = turnX + 36 * k -- 1239
		zy = laneMidY + (laneFarY - laneMidY) * k -- 1240
		zScale = 1 - 0.14 * k -- 1241
		showUpKey = true -- 1242
	elseif p < 0.78 then -- 1242
		local k = (p - 0.42) / 0.36 -- 1244
		zx = turnX + 36 + (goalX - (turnX + 36)) * k -- 1245
		zy = laneFarY -- 1246
		zScale = 0.86 -- 1247
	else -- 1247
		zx = goalX -- 1249
		zy = laneFarY -- 1250
		zScale = 0.86 -- 1251
		moving = false -- 1252
		reached = true -- 1253
	end -- 1253
	local zsLayer = zy > laneMidY + 10 and 3 or 5 -- 1257
	uiArt:tryPlace( -- 1258
		moving and "soldier_run" or "soldier_idle", -- 1258
		"tut_p2_hero", -- 1258
		zx, -- 1258
		zy, -- 1258
		86 * zScale, -- 1258
		108 * zScale, -- 1258
		{frame = runFrame, facing = 1, layer = zsLayer} -- 1258
	) -- 1258
	if showUpKey then -- 1258
		drawFloatingKeyBadge( -- 1261
			uiInkDraw, -- 1261
			texts, -- 1261
			zx, -- 1261
			zy + 114 * zScale, -- 1261
			mode == "kbm" and "按 W 切里侧" or "上推切里侧", -- 1261
			PALETTE.cyanCore, -- 1261
			1 -- 1261
		) -- 1261
	end -- 1261
	if reached then -- 1261
		drawVerdictBadge( -- 1264
			uiDraw, -- 1264
			uiInkDraw, -- 1264
			texts, -- 1264
			goalX - 50, -- 1264
			laneFarY + 88, -- 1264
			100, -- 1264
			26, -- 1264
			true, -- 1264
			"绕过抵达" -- 1264
		) -- 1264
	end -- 1264
	local cardGap = 16 -- 1268
	local cardW = (stage.width - cardGap * 2) / 3 -- 1269
	local by = stage.y -- 1270
	if portrait then -- 1270
		local rowGap = 10 -- 1272
		local rowH = math.floor((botH - rowGap * 2) / 3) -- 1273
		local rowW = stage.width -- 1274
		local bi = 0 -- 1275
		do -- 1275
			bi = 0 -- 1276
			while bi < 3 do -- 1276
				local ry = stage.y + (2 - bi) * (rowH + rowGap) -- 1277
				local rowBox = Rect(stage.x, ry, rowW, rowH) -- 1278
				uiDraw:drawRect( -- 1279
					rowBox, -- 1279
					Color(14, 18, 28, 224) -- 1279
				) -- 1279
				uiInkDraw:drawRect( -- 1280
					rowBox, -- 1280
					Color(0, 0, 0, 0), -- 1280
					0.9, -- 1280
					toColor(bi == 0 and PALETTE.cyanDim or (bi == 1 and PALETTE.amberDim or PALETTE.cyanDim), 158) -- 1280
				) -- 1280
				local icy = ry + rowH * 0.46 -- 1281
				if bi == 0 then -- 1281
					local roleFlip = math.floor(self.time / 2.2) % 2 == 0 -- 1283
					uiArt:tryPlace( -- 1284
						"soldier_idle", -- 1284
						"tut_p2_zs_mini_p", -- 1284
						stage.x + 40, -- 1284
						icy - 6, -- 1284
						46, -- 1284
						64, -- 1284
						{opacity = roleFlip and 1 or 0.42, layer = 4} -- 1284
					) -- 1284
					uiArt:tryPlace( -- 1285
						"child_idle", -- 1285
						"tut_p2_xm_mini_p", -- 1285
						stage.x + 82, -- 1285
						icy - 6, -- 1285
						34, -- 1285
						48, -- 1285
						{opacity = roleFlip and 0.42 or 1, layer = 4} -- 1285
					) -- 1285
					texts:put( -- 1286
						"sm", -- 1286
						roleFlip and "当前控周戍" or "当前控小满", -- 1286
						stage.x + 118, -- 1286
						icy + 12, -- 1286
						toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore), -- 1286
						0, -- 1286
						0.5, -- 1286
						"Left", -- 1286
						0.6, -- 1286
						0.98, -- 1286
						0.08 -- 1286
					) -- 1286
					texts:put( -- 1287
						"xs", -- 1287
						"顶栏印章标当前主角", -- 1287
						stage.x + 118, -- 1287
						icy - 12, -- 1287
						toColor(PALETTE.textMid), -- 1287
						0, -- 1287
						0.5, -- 1287
						"Left", -- 1287
						0.3, -- 1287
						0.9, -- 1287
						0.08 -- 1287
					) -- 1287
				elseif bi == 1 then -- 1287
					local m2x = stage.x + 52 -- 1289
					fillRadialGlow( -- 1290
						uiGlow, -- 1290
						m2x, -- 1290
						icy, -- 1290
						24 * pulse, -- 1290
						24 * pulse, -- 1290
						toColor(PALETTE.amberCore, 65), -- 1290
						Color(244, 234, 214, 0), -- 1290
						10 -- 1290
					) -- 1290
					drawDiamond( -- 1291
						uiInkDraw, -- 1291
						m2x, -- 1291
						icy, -- 1291
						11, -- 1291
						11, -- 1291
						Color(14, 18, 26, 225), -- 1291
						1.4, -- 1291
						toColor(PALETTE.amberCore, 245) -- 1291
					) -- 1291
					drawDiamond( -- 1292
						uiInkDraw, -- 1292
						m2x, -- 1292
						icy, -- 1292
						4.5, -- 1292
						4.5, -- 1292
						toColor(PALETTE.amberCore, 250) -- 1292
					) -- 1292
					texts:put( -- 1293
						"sm", -- 1293
						"画面内 · 青铜菱标", -- 1293
						stage.x + 88, -- 1293
						icy + 12, -- 1293
						toColor(PALETTE.amberCore), -- 1293
						0, -- 1293
						0.5, -- 1293
						"Left", -- 1293
						0.6, -- 1293
						0.98, -- 1293
						0.08 -- 1293
					) -- 1293
					texts:put( -- 1294
						"xs", -- 1294
						"走到发光处即可交互", -- 1294
						stage.x + 88, -- 1294
						icy - 12, -- 1294
						toColor(PALETTE.textMid), -- 1294
						0, -- 1294
						0.5, -- 1294
						"Left", -- 1294
						0.3, -- 1294
						0.9, -- 1294
						0.08 -- 1294
					) -- 1294
				else -- 1294
					local m3x = stage.x + 46 -- 1296
					local nudge = math.sin(self.time * 4.5) * 4 -- 1297
					drawDiamond( -- 1298
						uiInkDraw, -- 1298
						m3x - 8, -- 1298
						icy, -- 1298
						10, -- 1298
						10, -- 1298
						Color(14, 18, 26, 225), -- 1298
						1.3, -- 1298
						toColor(PALETTE.cyanCore, 235) -- 1298
					) -- 1298
					drawArrowSegment( -- 1299
						uiInkDraw, -- 1299
						m3x + 6, -- 1299
						icy, -- 1299
						m3x + 30 + nudge, -- 1299
						icy, -- 1299
						toColor(PALETTE.cyanCore, 245), -- 1299
						2 -- 1299
					) -- 1299
					texts:put( -- 1300
						"sm", -- 1300
						"画面外 · 约 12 步", -- 1300
						stage.x + 88, -- 1300
						icy + 12, -- 1300
						toColor(PALETTE.cyanCore), -- 1300
						0, -- 1300
						0.5, -- 1300
						"Left", -- 1300
						0.6, -- 1300
						0.98, -- 1300
						0.08 -- 1300
					) -- 1300
					texts:put( -- 1301
						"xs", -- 1301
						"暂歇可随时开关辅助", -- 1301
						stage.x + 88, -- 1301
						icy - 12, -- 1301
						toColor(PALETTE.textMid), -- 1301
						0, -- 1301
						0.5, -- 1301
						"Left", -- 1301
						0.3, -- 1301
						0.88, -- 1301
						0.08 -- 1301
					) -- 1301
				end -- 1301
				bi = bi + 1 -- 1276
			end -- 1276
		end -- 1276
		return -- 1304
	end -- 1304
	local c1 = Rect(stage.x, by, cardW, botH) -- 1308
	uiDraw:drawRect( -- 1309
		c1, -- 1309
		Color(14, 18, 28, 224) -- 1309
	) -- 1309
	uiInkDraw:drawRect( -- 1310
		c1, -- 1310
		Color(0, 0, 0, 0), -- 1310
		0.9, -- 1310
		toColor(PALETTE.cyanDim, 155) -- 1310
	) -- 1310
	local roleFlip = math.floor(self.time / 2.2) % 2 == 0 -- 1311
	uiArt:tryPlace( -- 1312
		"soldier_idle", -- 1312
		"tut_p2_zs_mini", -- 1312
		c1.x + 48, -- 1312
		c1.y + 24, -- 1312
		52, -- 1312
		74, -- 1312
		{opacity = roleFlip and 1 or 0.45, layer = 4} -- 1312
	) -- 1312
	uiArt:tryPlace( -- 1313
		"child_idle", -- 1313
		"tut_p2_xm_mini", -- 1313
		c1.x + 98, -- 1313
		c1.y + 24, -- 1313
		42, -- 1313
		60, -- 1313
		{opacity = roleFlip and 0.45 or 1, layer = 4} -- 1313
	) -- 1313
	local sealX = c1.x + 144 -- 1315
	local sealY = c1.y + botH - 44 -- 1316
	uiDraw:drawRect( -- 1317
		Rect(sealX, sealY - 13, 26, 26), -- 1317
		toColor(roleFlip and PALETTE.cyanDim or PALETTE.amberDim, 185) -- 1317
	) -- 1317
	uiInkDraw:drawRect( -- 1318
		Rect(sealX, sealY - 13, 26, 26), -- 1318
		Color(0, 0, 0, 0), -- 1318
		1.1, -- 1318
		toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore, 240) -- 1318
	) -- 1318
	texts:put( -- 1319
		"xs", -- 1319
		roleFlip and "戍" or "满", -- 1319
		sealX + 13, -- 1319
		sealY, -- 1319
		toColor(PALETTE.textBright), -- 1319
		0.5, -- 1319
		0.5, -- 1319
		"Center", -- 1319
		0, -- 1319
		1, -- 1319
		0.08 -- 1319
	) -- 1319
	texts:put( -- 1320
		"sm", -- 1320
		roleFlip and "当前控周戍" or "当前控小满", -- 1320
		sealX + 36, -- 1320
		sealY, -- 1320
		toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore), -- 1320
		0, -- 1320
		0.5, -- 1320
		"Left", -- 1320
		0.6, -- 1320
		0.98, -- 1320
		0.08 -- 1320
	) -- 1320
	texts:put( -- 1321
		"xs", -- 1321
		"顶栏印章标当前主角", -- 1321
		sealX, -- 1321
		c1.y + 42, -- 1321
		toColor(PALETTE.textMid), -- 1321
		0, -- 1321
		0.5, -- 1321
		"Left", -- 1321
		0.3, -- 1321
		0.9, -- 1321
		0.08 -- 1321
	) -- 1321
	local c2 = Rect(stage.x + cardW + cardGap, by, cardW, botH) -- 1324
	uiDraw:drawRect( -- 1325
		c2, -- 1325
		Color(14, 18, 28, 224) -- 1325
	) -- 1325
	uiInkDraw:drawRect( -- 1326
		c2, -- 1326
		Color(0, 0, 0, 0), -- 1326
		0.9, -- 1326
		toColor(PALETTE.amberDim, 160) -- 1326
	) -- 1326
	local m2x = c2.x + 54 -- 1327
	local m2y = c2.y + botH * 0.54 -- 1328
	fillRadialGlow( -- 1329
		uiGlow, -- 1329
		m2x, -- 1329
		m2y, -- 1329
		24 * pulse, -- 1329
		24 * pulse, -- 1329
		toColor(PALETTE.amberCore, 65), -- 1329
		Color(244, 234, 214, 0), -- 1329
		10 -- 1329
	) -- 1329
	drawDiamond( -- 1330
		uiInkDraw, -- 1330
		m2x, -- 1330
		m2y, -- 1330
		12, -- 1330
		12, -- 1330
		Color(14, 18, 26, 225), -- 1330
		1.4, -- 1330
		toColor(PALETTE.amberCore, 245) -- 1330
	) -- 1330
	drawDiamond( -- 1331
		uiInkDraw, -- 1331
		m2x, -- 1331
		m2y, -- 1331
		5, -- 1331
		5, -- 1331
		toColor(PALETTE.amberCore, 250) -- 1331
	) -- 1331
	texts:put( -- 1332
		"sm", -- 1332
		"画面内 · 青铜菱标", -- 1332
		c2.x + 96, -- 1332
		c2.y + botH - 44, -- 1332
		toColor(PALETTE.amberCore), -- 1332
		0, -- 1332
		0.5, -- 1332
		"Left", -- 1332
		0.6, -- 1332
		0.98, -- 1332
		0.08 -- 1332
	) -- 1332
	texts:put( -- 1333
		"xs", -- 1333
		"走到发光处即可交互", -- 1333
		c2.x + 96, -- 1333
		c2.y + 42, -- 1333
		toColor(PALETTE.textMid), -- 1333
		0, -- 1333
		0.5, -- 1333
		"Left", -- 1333
		0.3, -- 1333
		0.9, -- 1333
		0.08 -- 1333
	) -- 1333
	local c3 = Rect(stage.x + (cardW + cardGap) * 2, by, cardW, botH) -- 1336
	uiDraw:drawRect( -- 1337
		c3, -- 1337
		Color(14, 18, 28, 224) -- 1337
	) -- 1337
	uiInkDraw:drawRect( -- 1338
		c3, -- 1338
		Color(0, 0, 0, 0), -- 1338
		0.9, -- 1338
		toColor(PALETTE.cyanDim, 160) -- 1338
	) -- 1338
	local m3x = c3.x + 48 -- 1339
	local m3y = c3.y + botH * 0.54 -- 1340
	local nudge = math.sin(self.time * 4.5) * 4 -- 1341
	drawDiamond( -- 1342
		uiInkDraw, -- 1342
		m3x - 8, -- 1342
		m3y, -- 1342
		11, -- 1342
		11, -- 1342
		Color(14, 18, 26, 225), -- 1342
		1.3, -- 1342
		toColor(PALETTE.cyanCore, 235) -- 1342
	) -- 1342
	drawArrowSegment( -- 1343
		uiInkDraw, -- 1343
		m3x + 6, -- 1343
		m3y, -- 1343
		m3x + 30 + nudge, -- 1343
		m3y, -- 1343
		toColor(PALETTE.cyanCore, 245), -- 1343
		2 -- 1343
	) -- 1343
	texts:put( -- 1344
		"sm", -- 1344
		"画面外 · 约 12 步", -- 1344
		c3.x + 96, -- 1344
		c3.y + botH - 44, -- 1344
		toColor(PALETTE.cyanCore), -- 1344
		0, -- 1344
		0.5, -- 1344
		"Left", -- 1344
		0.6, -- 1344
		0.98, -- 1344
		0.08 -- 1344
	) -- 1344
	texts:put( -- 1345
		"xs", -- 1345
		"暂歇可随时开关辅助", -- 1345
		c3.x + 96, -- 1345
		c3.y + 42, -- 1345
		toColor(PALETTE.textMid), -- 1345
		0, -- 1345
		0.5, -- 1345
		"Left", -- 1345
		0.3, -- 1345
		0.88, -- 1345
		0.08 -- 1345
	) -- 1345
end -- 1155
function TutorialBookRenderer.prototype.drawPage3Combat(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout, portrait) -- 1349
	if portrait == nil then -- 1349
		portrait = false -- 1358
	end -- 1358
	local target = getActiveTarget() -- 1360
	local coverKey = target:keyTagFor("cover", mode, layout) -- 1361
	local fireKey = target:keyTagFor("fire", mode, layout) -- 1362
	local jumpKey = target:keyTagFor("jump", mode, layout) -- 1363
	local interKey = target:keyTagFor("interact", mode, layout) -- 1364
	local gap = portrait and 14 or 18 -- 1366
	local left -- 1367
	local rTop -- 1368
	local rBot -- 1369
	if portrait then -- 1369
		local topH = math.floor(stage.height * 0.46 + 0.5) -- 1372
		local rest = stage.height - topH - gap * 2 -- 1373
		local midH = math.floor(rest * 0.5) -- 1374
		left = Rect(stage.x, stage.y + stage.height - topH, stage.width, topH) -- 1375
		rTop = Rect(stage.x, stage.y + stage.height - topH - gap - midH, stage.width, midH) -- 1376
		rBot = Rect(stage.x, stage.y, stage.width, midH) -- 1377
	else -- 1377
		local leftW = math.floor(stage.width * 0.53 + 0.5) -- 1379
		local rightW = stage.width - leftW - gap -- 1380
		left = Rect(stage.x, stage.y, leftW, stage.height) -- 1381
		local halfH = math.floor((stage.height - gap) * 0.5) -- 1382
		rTop = Rect(stage.x + leftW + gap, stage.y + halfH + gap, rightW, stage.height - halfH - gap) -- 1383
		rBot = Rect(stage.x + leftW + gap, stage.y, rightW, halfH) -- 1384
	end -- 1384
	uiDraw:drawRect( -- 1388
		left, -- 1388
		Color(13, 17, 26, 232) -- 1388
	) -- 1388
	drawFiligreeCorners( -- 1389
		uiInkDraw, -- 1389
		uiArt, -- 1389
		"tut_p3_l", -- 1389
		left.x, -- 1389
		left.y, -- 1389
		left.width, -- 1389
		left.height, -- 1389
		PALETTE.cyanDim, -- 1389
		0.72, -- 1389
		22, -- 1389
		true, -- 1389
		2 -- 1389
	) -- 1389
	texts:put( -- 1390
		"md", -- 1390
		"红线亮起 · 背靠掩体挡枪", -- 1390
		left.x + 22, -- 1390
		left.y + left.height - 26, -- 1390
		toColor(PALETTE.textBright), -- 1390
		0, -- 1390
		0.5, -- 1390
		"Left", -- 1390
		1, -- 1390
		0.98, -- 1390
		0.08 -- 1390
	) -- 1390
	local cyc = self.time % 3.4 / 3.4 -- 1392
	local aiming = cyc < 0.48 -- 1393
	local firing = cyc >= 0.48 and cyc < 0.66 -- 1394
	local hitPhase = cyc >= 0.54 -- 1395
	local pad = 20 -- 1397
	local innerW = left.width - pad * 2 -- 1398
	local sceneH = math.floor((left.height - 102) * 0.5) -- 1399
	local topSceneY = left.y + 46 + sceneH + 12 -- 1400
	local botSceneY = left.y + 46 -- 1401
	uiDraw:drawRect( -- 1404
		Rect(left.x + pad, topSceneY, innerW, sceneH), -- 1404
		Color(12, 22, 22, 220) -- 1404
	) -- 1404
	uiInkDraw:drawRect( -- 1405
		Rect(left.x + pad, topSceneY, innerW, sceneH), -- 1405
		Color(0, 0, 0, 0), -- 1405
		1, -- 1405
		toColor(PALETTE.emeraldDim, 180) -- 1405
	) -- 1405
	local gTop = topSceneY + 18 -- 1406
	uiInkDraw:drawSegment( -- 1407
		Vec2(left.x + pad + 10, gTop), -- 1407
		Vec2(left.x + pad + innerW - 10, gTop), -- 1407
		1, -- 1407
		toColor(PALETTE.silkDim, 130) -- 1407
	) -- 1407
	local covX1 = left.x + pad + innerW * 0.46 -- 1409
	local enX1 = left.x + pad + innerW * 0.84 -- 1410
	local zsX1 = covX1 - 44 -- 1411
	uiArt:tryPlace( -- 1412
		"cover_stone", -- 1412
		"tut_p3_cov1", -- 1412
		covX1, -- 1412
		gTop, -- 1412
		56, -- 1412
		52, -- 1412
		{layer = 3} -- 1412
	) -- 1412
	uiArt:tryPlace( -- 1413
		"soldier_cover", -- 1413
		"tut_p3_zs1", -- 1413
		zsX1, -- 1413
		gTop, -- 1413
		82, -- 1413
		102, -- 1413
		{facing = 1, layer = 4} -- 1413
	) -- 1413
	uiArt:tryPlace( -- 1414
		"enemy_aim", -- 1414
		"tut_p3_en1", -- 1414
		enX1, -- 1414
		gTop, -- 1414
		74, -- 1414
		98, -- 1414
		{facing = -1, layer = 3} -- 1414
	) -- 1414
	if aiming then -- 1414
		uiInkDraw:drawSegment( -- 1417
			Vec2(enX1 - 32, gTop + 70), -- 1417
			Vec2(covX1 + 26, gTop + 38), -- 1417
			1.5, -- 1417
			toColor(PALETTE.rouge, 215) -- 1417
		) -- 1417
	elseif firing then -- 1417
		uiArt:tryPlace( -- 1419
			"fe_vfx_muzzle", -- 1419
			"tut_p3_mz1", -- 1419
			enX1 - 36, -- 1419
			gTop + 70, -- 1419
			26, -- 1419
			18, -- 1419
			{facing = -1, layer = 5} -- 1419
		) -- 1419
		uiInkDraw:drawSegment( -- 1420
			Vec2(enX1 - 34, gTop + 70), -- 1420
			Vec2(covX1 + 26, gTop + 38), -- 1420
			2.4, -- 1420
			toColor(PALETTE.amberCore, 245) -- 1420
		) -- 1420
		uiArt:tryPlace( -- 1421
			"fe_vfx_hit_spark", -- 1421
			"tut_p3_sp1", -- 1421
			covX1 + 24, -- 1421
			gTop + 38, -- 1421
			28, -- 1421
			28, -- 1421
			{layer = 5} -- 1421
		) -- 1421
		fillRadialGlow( -- 1422
			uiGlow, -- 1422
			covX1 + 24, -- 1422
			gTop + 38, -- 1422
			22, -- 1422
			22, -- 1422
			toColor(PALETTE.amberCore, 120), -- 1422
			Color(244, 234, 214, 0), -- 1422
			8 -- 1422
		) -- 1422
	end -- 1422
	uiInkDraw:drawArc( -- 1424
		Vec2(covX1 - 12, gTop + 36), -- 1424
		24, -- 1424
		-55, -- 1424
		55, -- 1424
		2.2, -- 1424
		toColor(PALETTE.emerald, hitPhase and 250 or 175) -- 1424
	) -- 1424
	drawFloatingKeyBadge( -- 1425
		uiInkDraw, -- 1425
		texts, -- 1425
		zsX1, -- 1425
		gTop + 106, -- 1425
		coverKey, -- 1425
		PALETTE.emerald, -- 1425
		aiming and 1 or 0.4 -- 1425
	) -- 1425
	drawVerdictBadge( -- 1426
		uiDraw, -- 1426
		uiInkDraw, -- 1426
		texts, -- 1426
		left.x + pad + 10, -- 1426
		topSceneY + sceneH - 34, -- 1426
		118, -- 1426
		26, -- 1426
		true, -- 1426
		"背面挡住", -- 1426
		hitPhase and 1 or 0.78 -- 1426
	) -- 1426
	uiDraw:drawRect( -- 1429
		Rect(left.x + pad, botSceneY, innerW, sceneH), -- 1429
		Color(24, 14, 18, 220) -- 1429
	) -- 1429
	uiInkDraw:drawRect( -- 1430
		Rect(left.x + pad, botSceneY, innerW, sceneH), -- 1430
		Color(0, 0, 0, 0), -- 1430
		1, -- 1430
		toColor(PALETTE.rougeSoft, 185) -- 1430
	) -- 1430
	local gBot = botSceneY + 18 -- 1431
	uiInkDraw:drawSegment( -- 1432
		Vec2(left.x + pad + 10, gBot), -- 1432
		Vec2(left.x + pad + innerW - 10, gBot), -- 1432
		1, -- 1432
		toColor(PALETTE.silkDim, 130) -- 1432
	) -- 1432
	local covX2 = left.x + pad + innerW * 0.34 -- 1434
	local zsX2 = covX2 + 46 -- 1435
	local enX2 = left.x + pad + innerW * 0.84 -- 1436
	uiArt:tryPlace( -- 1437
		"cover_stone", -- 1437
		"tut_p3_cov2", -- 1437
		covX2, -- 1437
		gBot, -- 1437
		56, -- 1437
		52, -- 1437
		{layer = 3} -- 1437
	) -- 1437
	uiArt:tryPlace( -- 1438
		hitPhase and "soldier_hit" or "soldier_cover", -- 1438
		"tut_p3_zs2", -- 1438
		zsX2, -- 1438
		gBot, -- 1438
		82, -- 1438
		102, -- 1438
		{facing = 1, layer = 4} -- 1438
	) -- 1438
	uiArt:tryPlace( -- 1439
		"enemy_aim", -- 1439
		"tut_p3_en2", -- 1439
		enX2, -- 1439
		gBot, -- 1439
		74, -- 1439
		98, -- 1439
		{facing = -1, layer = 3} -- 1439
	) -- 1439
	if aiming then -- 1439
		uiInkDraw:drawSegment( -- 1442
			Vec2(enX2 - 32, gBot + 70), -- 1442
			Vec2(zsX2 + 12, gBot + 60), -- 1442
			1.6, -- 1442
			toColor(PALETTE.rouge, 235) -- 1442
		) -- 1442
	elseif firing then -- 1442
		uiArt:tryPlace( -- 1444
			"fe_vfx_muzzle", -- 1444
			"tut_p3_mz2", -- 1444
			enX2 - 36, -- 1444
			gBot + 70, -- 1444
			26, -- 1444
			18, -- 1444
			{facing = -1, layer = 5} -- 1444
		) -- 1444
		uiInkDraw:drawSegment( -- 1445
			Vec2(enX2 - 34, gBot + 70), -- 1445
			Vec2(zsX2 + 10, gBot + 60), -- 1445
			2.6, -- 1445
			toColor(PALETTE.rouge, 250) -- 1445
		) -- 1445
		fillRadialGlow( -- 1446
			uiGlow, -- 1446
			zsX2 + 8, -- 1446
			gBot + 60, -- 1446
			26, -- 1446
			26, -- 1446
			toColor(PALETTE.rouge, 140), -- 1446
			Color(182, 58, 56, 0), -- 1446
			8 -- 1446
		) -- 1446
	end -- 1446
	drawVerdictBadge( -- 1448
		uiDraw, -- 1448
		uiInkDraw, -- 1448
		texts, -- 1448
		left.x + pad + 10, -- 1448
		botSceneY + sceneH - 34, -- 1448
		118, -- 1448
		26, -- 1448
		false, -- 1448
		"正面挨枪", -- 1448
		hitPhase and 1 or 0.78 -- 1448
	) -- 1448
	texts:put( -- 1450
		"xs", -- 1450
		("站掩体背面按 [" .. coverKey) .. "] 贴靠", -- 1450
		left.x + left.width * 0.5, -- 1450
		left.y + 22, -- 1450
		toColor(PALETTE.amberCore), -- 1450
		0.5, -- 1450
		0.5, -- 1450
		"Center", -- 1450
		0.4, -- 1450
		0.94, -- 1450
		0.08 -- 1450
	) -- 1450
	uiDraw:drawRect( -- 1453
		rTop, -- 1453
		Color(13, 17, 26, 232) -- 1453
	) -- 1453
	drawFiligreeCorners( -- 1454
		uiInkDraw, -- 1454
		uiArt, -- 1454
		"tut_p3_rt", -- 1454
		rTop.x, -- 1454
		rTop.y, -- 1454
		rTop.width, -- 1454
		rTop.height, -- 1454
		PALETTE.rougeSoft, -- 1454
		0.72, -- 1454
		18, -- 1454
		true, -- 1454
		2 -- 1454
	) -- 1454
	texts:put( -- 1455
		"sm", -- 1455
		"翻滚躲红线 · 瞄准反击", -- 1455
		rTop.x + 20, -- 1455
		rTop.y + rTop.height - 24, -- 1455
		toColor(PALETTE.textBright), -- 1455
		0, -- 1455
		0.5, -- 1455
		"Left", -- 1455
		0.8, -- 1455
		0.98, -- 1455
		0.08 -- 1455
	) -- 1455
	local gRT = rTop.y + 46 -- 1457
	uiInkDraw:drawSegment( -- 1458
		Vec2(rTop.x + 20, gRT), -- 1458
		Vec2(rTop.x + rTop.width - 20, gRT), -- 1458
		1, -- 1458
		toColor(PALETTE.silkDim, 130) -- 1458
	) -- 1458
	local rc = self.time % 3.6 / 3.6 -- 1459
	local rEnX = rTop.x + rTop.width * 0.78 -- 1460
	local rZsX = rTop.x + rTop.width * 0.24 -- 1461
	if rc < 0.26 then -- 1461
		uiInkDraw:drawSegment( -- 1463
			Vec2(rEnX - 30, gRT + 70), -- 1463
			Vec2(rZsX + 12, gRT + 70), -- 1463
			1.6, -- 1463
			toColor(PALETTE.rouge, 225) -- 1463
		) -- 1463
		uiArt:tryPlace( -- 1464
			"soldier_idle", -- 1464
			"tut_p3_rzs", -- 1464
			rZsX, -- 1464
			gRT, -- 1464
			82, -- 1464
			102, -- 1464
			{facing = 1, layer = 4} -- 1464
		) -- 1464
		uiArt:tryPlace( -- 1465
			"enemy_aim", -- 1465
			"tut_p3_ren", -- 1465
			rEnX, -- 1465
			gRT, -- 1465
			74, -- 1465
			98, -- 1465
			{facing = -1, layer = 3, refHeight = 63} -- 1465
		) -- 1465
		drawFloatingKeyBadge( -- 1466
			uiInkDraw, -- 1466
			texts, -- 1466
			rZsX, -- 1466
			gRT + 108, -- 1466
			jumpKey, -- 1466
			PALETTE.cyan, -- 1466
			1 -- 1466
		) -- 1466
	elseif rc < 0.54 then -- 1466
		local k = (rc - 0.26) / 0.28 -- 1468
		rZsX = rTop.x + rTop.width * (0.24 + 0.18 * k) -- 1469
		uiInkDraw:drawSegment( -- 1470
			Vec2(rEnX - 30, gRT + 70), -- 1470
			Vec2(rTop.x + 26, gRT + 70), -- 1470
			1.4, -- 1470
			toColor(PALETTE.rouge, 170) -- 1470
		) -- 1470
		uiArt:tryPlace( -- 1471
			"soldier_roll", -- 1471
			"tut_p3_rzs", -- 1471
			rZsX, -- 1471
			gRT, -- 1471
			84, -- 1471
			96, -- 1471
			{facing = 1, layer = 4} -- 1471
		) -- 1471
		uiArt:tryPlace( -- 1472
			"enemy_aim", -- 1472
			"tut_p3_ren", -- 1472
			rEnX, -- 1472
			gRT, -- 1472
			74, -- 1472
			98, -- 1472
			{facing = -1, layer = 3, refHeight = 63} -- 1472
		) -- 1472
	else -- 1472
		rZsX = rTop.x + rTop.width * 0.42 -- 1474
		local shot = rc < 0.74 -- 1475
		local down = rc > 0.64 -- 1476
		uiArt:tryPlace( -- 1477
			shot and "soldier_fire" or "soldier_idle", -- 1477
			"tut_p3_rzs", -- 1477
			rZsX, -- 1477
			gRT, -- 1477
			86, -- 1477
			102, -- 1477
			{facing = 1, layer = 4} -- 1477
		) -- 1477
		uiArt:tryPlace( -- 1478
			down and "enemy_down" or "enemy_aim", -- 1478
			"tut_p3_ren", -- 1478
			rEnX, -- 1478
			gRT, -- 1478
			74, -- 1478
			98, -- 1478
			{facing = -1, layer = 3, refHeight = 63} -- 1478
		) -- 1478
		if shot then -- 1478
			uiArt:tryPlace( -- 1480
				"fe_vfx_muzzle", -- 1480
				"tut_p3_rmz", -- 1480
				rZsX + 50, -- 1480
				gRT + 68, -- 1480
				24, -- 1480
				16, -- 1480
				{layer = 5} -- 1480
			) -- 1480
			uiInkDraw:drawSegment( -- 1481
				Vec2(rZsX + 54, gRT + 68), -- 1481
				Vec2(rEnX - 12, gRT + (down and 24 or 66)), -- 1481
				2.2, -- 1481
				toColor(PALETTE.amberCore, 245) -- 1481
			) -- 1481
		end -- 1481
		drawFloatingKeyBadge( -- 1483
			uiInkDraw, -- 1483
			texts, -- 1483
			rZsX, -- 1483
			gRT + 108, -- 1483
			fireKey, -- 1483
			PALETTE.rouge, -- 1483
			shot and 1 or 0.4 -- 1483
		) -- 1483
	end -- 1483
	texts:put( -- 1485
		"xs", -- 1485
		((("[" .. jumpKey) .. "] 翻滚/翻越  ·  [") .. fireKey) .. "] 瞄射", -- 1485
		rTop.x + rTop.width * 0.5, -- 1485
		rTop.y + 20, -- 1485
		toColor(PALETTE.textMid), -- 1485
		0.5, -- 1485
		0.5, -- 1485
		"Center", -- 1485
		0.4, -- 1485
		0.92, -- 1485
		0.08 -- 1485
	) -- 1485
	uiDraw:drawRect( -- 1488
		rBot, -- 1488
		Color(13, 17, 26, 232) -- 1488
	) -- 1488
	drawFiligreeCorners( -- 1489
		uiInkDraw, -- 1489
		uiArt, -- 1489
		"tut_p3_rb", -- 1489
		rBot.x, -- 1489
		rBot.y, -- 1489
		rBot.width, -- 1489
		rBot.height, -- 1489
		PALETTE.amberDim, -- 1489
		0.72, -- 1489
		18, -- 1489
		true, -- 1489
		2 -- 1489
	) -- 1489
	local subGap = 12 -- 1490
	local subW = (rBot.width - 32 - subGap) * 0.5 -- 1491
	local subX1 = rBot.x + 16 -- 1492
	local subX2 = subX1 + subW + subGap -- 1493
	local gRB = rBot.y + 46 -- 1494
	uiInkDraw:drawSegment( -- 1495
		Vec2(subX1 + subW + subGap * 0.5, rBot.y + 16), -- 1495
		Vec2(subX1 + subW + subGap * 0.5, rBot.y + rBot.height - 16), -- 1495
		0.8, -- 1495
		toColor(PALETTE.silkDim, 110) -- 1495
	) -- 1495
	texts:put( -- 1498
		"sm", -- 1498
		"推红布车入窝", -- 1498
		subX1 + subW * 0.5, -- 1498
		rBot.y + rBot.height - 22, -- 1498
		toColor(PALETTE.amberCore), -- 1498
		0.5, -- 1498
		0.5, -- 1498
		"Center", -- 1498
		0.6, -- 1498
		0.96, -- 1498
		0.08 -- 1498
	) -- 1498
	uiInkDraw:drawSegment( -- 1499
		Vec2(subX1 + 8, gRB), -- 1499
		Vec2(subX1 + subW - 8, gRB), -- 1499
		1, -- 1499
		toColor(PALETTE.silkDim, 130) -- 1499
	) -- 1499
	local pc = self.time % 3.2 / 3.2 -- 1500
	local pushFrac = math.min(1, pc / 0.68) -- 1501
	local dockX = subX1 + subW * 0.76 -- 1502
	drawThinRing( -- 1503
		uiInkDraw, -- 1503
		Vec2(dockX, gRB + 8), -- 1503
		15, -- 1503
		1.6, -- 1503
		toColor(PALETTE.amberCore, 215) -- 1503
	) -- 1503
	local cartX = subX1 + subW * 0.44 + (dockX - (subX1 + subW * 0.44)) * pushFrac -- 1504
	uiArt:tryPlace( -- 1505
		"prop_cart", -- 1505
		"tut_p3_cart", -- 1505
		cartX, -- 1505
		gRB, -- 1505
		58, -- 1505
		42, -- 1505
		{layer = 3} -- 1505
	) -- 1505
	uiArt:tryPlace( -- 1506
		"soldier_push", -- 1506
		"tut_p3_pzs", -- 1506
		cartX - 42, -- 1506
		gRB, -- 1506
		76, -- 1506
		94, -- 1506
		{ -- 1506
			frame = math.floor(self.time * 6) % 2, -- 1506
			facing = 1, -- 1506
			layer = 4 -- 1506
		} -- 1506
	) -- 1506
	if pushFrac >= 0.98 then -- 1506
		drawCheckMark( -- 1508
			uiInkDraw, -- 1508
			dockX, -- 1508
			gRB + 58, -- 1508
			7, -- 1508
			toColor(PALETTE.emerald, 245) -- 1508
		) -- 1508
	end -- 1508
	texts:put( -- 1510
		"xs", -- 1510
		("握柄 [" .. interKey) .. "] 推入", -- 1510
		subX1 + subW * 0.5, -- 1510
		rBot.y + 20, -- 1510
		toColor(PALETTE.textMid), -- 1510
		0.5, -- 1510
		0.5, -- 1510
		"Center", -- 1510
		0.3, -- 1510
		0.9, -- 1510
		0.08 -- 1510
	) -- 1510
	texts:put( -- 1513
		"sm", -- 1513
		"安抚受惊小满", -- 1513
		subX2 + subW * 0.5, -- 1513
		rBot.y + rBot.height - 22, -- 1513
		toColor(PALETTE.emerald), -- 1513
		0.5, -- 1513
		0.5, -- 1513
		"Center", -- 1513
		0.6, -- 1513
		0.96, -- 1513
		0.08 -- 1513
	) -- 1513
	uiInkDraw:drawSegment( -- 1514
		Vec2(subX2 + 8, gRB), -- 1514
		Vec2(subX2 + subW - 8, gRB), -- 1514
		1, -- 1514
		toColor(PALETTE.silkDim, 130) -- 1514
	) -- 1514
	local cc = self.time % 3.2 / 3.2 -- 1515
	local calmed = cc > 0.65 -- 1516
	local xmX = subX2 + subW * 0.68 -- 1517
	local czsX = subX2 + subW * 0.32 -- 1518
	uiArt:tryPlace( -- 1519
		calmed and "child_idle" or "child_fear", -- 1519
		"tut_p3_cxm", -- 1519
		xmX, -- 1519
		gRB, -- 1519
		52, -- 1519
		72, -- 1519
		{facing = -1, layer = 4} -- 1519
	) -- 1519
	uiArt:tryPlace( -- 1520
		calmed and "soldier_idle" or "soldier_knock", -- 1520
		"tut_p3_czs", -- 1520
		czsX, -- 1520
		gRB, -- 1520
		76, -- 1520
		94, -- 1520
		{ -- 1520
			frame = math.floor(self.time * 5) % 2, -- 1520
			facing = 1, -- 1520
			layer = 4 -- 1520
		} -- 1520
	) -- 1520
	if not calmed then -- 1520
		local d = 0 -- 1522
		do -- 1522
			d = 0 -- 1523
			while d < 3 do -- 1523
				drawDiamond( -- 1524
					uiInkDraw, -- 1524
					xmX - 16 + d * 16, -- 1524
					gRB + 86, -- 1524
					4.5, -- 1524
					4.5, -- 1524
					toColor(PALETTE.rouge, 235) -- 1524
				) -- 1524
				d = d + 1 -- 1523
			end -- 1523
		end -- 1523
		local tapFlash = math.floor(cc * 10) % 2 == 0 and 1 or 0.3 -- 1526
		drawFloatingKeyBadge( -- 1527
			uiInkDraw, -- 1527
			texts, -- 1527
			czsX + 18, -- 1527
			gRB + 104, -- 1527
			interKey .. " x2", -- 1527
			PALETTE.amberCore, -- 1527
			tapFlash -- 1527
		) -- 1527
	else -- 1527
		drawCheckMark( -- 1529
			uiInkDraw, -- 1529
			xmX, -- 1529
			gRB + 86, -- 1529
			7.5, -- 1529
			toColor(PALETTE.emerald, 245) -- 1529
		) -- 1529
	end -- 1529
	texts:put( -- 1531
		"xs", -- 1531
		("走近连按两下 [" .. interKey) .. "]", -- 1531
		subX2 + subW * 0.5, -- 1531
		rBot.y + 20, -- 1531
		toColor(PALETTE.textMid), -- 1531
		0.5, -- 1531
		0.5, -- 1531
		"Center", -- 1531
		0.3, -- 1531
		0.9, -- 1531
		0.08 -- 1531
	) -- 1531
end -- 1349
function TutorialBookRenderer.prototype.drawPage4Stealth(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout, portrait) -- 1535
	if portrait == nil then -- 1535
		portrait = false -- 1544
	end -- 1544
	local target = getActiveTarget() -- 1546
	local crouchKey = target:keyTagFor("crouch", mode, layout) -- 1547
	local interKey = target:keyTagFor("interact", mode, layout) -- 1548
	local aimKey = target:keyTagFor("aim", mode, layout) -- 1549
	local gap = 18 -- 1551
	local left -- 1552
	local right -- 1553
	if portrait then -- 1553
		local halfH = math.floor((stage.height - gap) * 0.5) -- 1556
		left = Rect(stage.x, stage.y + halfH + gap, stage.width, stage.height - halfH - gap) -- 1557
		right = Rect(stage.x, stage.y, stage.width, halfH) -- 1558
	else -- 1558
		local halfW = math.floor((stage.width - gap) * 0.5) -- 1560
		left = Rect(stage.x, stage.y, halfW, stage.height) -- 1561
		right = Rect(stage.x + halfW + gap, stage.y, stage.width - halfW - gap, stage.height) -- 1562
	end -- 1562
	uiDraw:drawRect( -- 1566
		left, -- 1566
		Color(13, 17, 26, 232) -- 1566
	) -- 1566
	drawFiligreeCorners( -- 1567
		uiInkDraw, -- 1567
		uiArt, -- 1567
		"tut_p4_l", -- 1567
		left.x, -- 1567
		left.y, -- 1567
		left.width, -- 1567
		left.height, -- 1567
		PALETTE.emeraldDim, -- 1567
		0.72, -- 1567
		22, -- 1567
		true, -- 1567
		2 -- 1567
	) -- 1567
	texts:put( -- 1568
		"md", -- 1568
		"压低脚步 · 蹲下钻低处", -- 1568
		left.x + 22, -- 1568
		left.y + left.height - 26, -- 1568
		toColor(PALETTE.textBright), -- 1568
		0, -- 1568
		0.5, -- 1568
		"Left", -- 1568
		1, -- 1568
		0.98, -- 1568
		0.08 -- 1568
	) -- 1568
	local pad = 20 -- 1571
	local innerW = left.width - pad * 2 -- 1572
	local topSubH = math.floor((left.height - 96) * 0.48) -- 1573
	local topSubY = left.y + left.height - 50 - topSubH -- 1574
	uiDraw:drawRect( -- 1575
		Rect(left.x + pad, topSubY, innerW, topSubH), -- 1575
		Color(11, 15, 22, 224) -- 1575
	) -- 1575
	uiInkDraw:drawRect( -- 1576
		Rect(left.x + pad, topSubY, innerW, topSubH), -- 1576
		Color(0, 0, 0, 0), -- 1576
		0.9, -- 1576
		toColor(PALETTE.emeraldDim, 145) -- 1576
	) -- 1576
	local gNoise = topSubY + 56 -- 1578
	local activePose = math.floor(self.time / 1.4) % 3 -- 1579
	local pulse = 0.85 + 0.15 * math.sin(self.time * 6) -- 1580
	local colW = innerW / 3 -- 1581
	local poses = {{slot = "child_run", r = 34, col = PALETTE.rouge, label = "跑 · 易惊敌"}, {slot = "child_idle", r = 22, col = PALETTE.amber, label = mode == "kbm" and "SHIFT 轻步" or "轻推摇杆"}, {slot = "child_crouch", r = 12, col = PALETTE.emerald, label = crouchKey .. " 蹲走"}} -- 1582
	local pi = 0 -- 1587
	do -- 1587
		pi = 0 -- 1588
		while pi < 3 do -- 1588
			local pSpec = poses[pi + 1] -- 1589
			local px = left.x + pad + colW * (pi + 0.5) -- 1590
			local focus = pi == activePose -- 1591
			local rr = pSpec.r * (focus and pulse or 0.92) -- 1592
			drawThinRing( -- 1593
				uiInkDraw, -- 1593
				Vec2(px, gNoise + 6), -- 1593
				rr, -- 1593
				focus and 2 or 1.3, -- 1593
				toColor(pSpec.col, focus and 245 or 140) -- 1593
			) -- 1593
			uiArt:tryPlace( -- 1594
				pSpec.slot, -- 1594
				"tut_p4_pose_" .. tostring(pi), -- 1594
				px, -- 1594
				gNoise + 4, -- 1594
				58, -- 1594
				72, -- 1594
				{ -- 1594
					frame = math.floor(self.time * 5) % 2, -- 1594
					facing = 1, -- 1594
					opacity = focus and 1 or 0.62, -- 1594
					layer = 4 -- 1594
				} -- 1594
			) -- 1594
			texts:put( -- 1595
				"xs", -- 1595
				pSpec.label, -- 1595
				px, -- 1595
				topSubY + 14, -- 1595
				toColor(focus and PALETTE.textBright or pSpec.col), -- 1595
				0.5, -- 1595
				0.5, -- 1595
				"Center", -- 1595
				0.2, -- 1595
				focus and 0.98 or 0.86, -- 1595
				0.08 -- 1595
			) -- 1595
			pi = pi + 1 -- 1588
		end -- 1588
	end -- 1588
	local botSubY = left.y + 44 -- 1599
	local botSubH = topSubY - botSubY - 14 -- 1600
	uiDraw:drawRect( -- 1601
		Rect(left.x + pad, botSubY, innerW, botSubH), -- 1601
		Color(11, 15, 22, 224) -- 1601
	) -- 1601
	uiInkDraw:drawRect( -- 1602
		Rect(left.x + pad, botSubY, innerW, botSubH), -- 1602
		Color(0, 0, 0, 0), -- 1602
		0.9, -- 1602
		toColor(PALETTE.cyanDim, 145) -- 1602
	) -- 1602
	local gDuck = botSubY + 26 -- 1604
	local tableCx = left.x + left.width * 0.5 -- 1605
	uiInkDraw:drawSegment( -- 1606
		Vec2(left.x + pad + 14, gDuck), -- 1606
		Vec2(left.x + pad + innerW - 14, gDuck), -- 1606
		1, -- 1606
		toColor(PALETTE.silkDim, 130) -- 1606
	) -- 1606
	uiArt:tryPlace( -- 1607
		"prop_table", -- 1607
		"tut_p4_table", -- 1607
		tableCx, -- 1607
		gDuck, -- 1607
		140, -- 1607
		74, -- 1607
		{layer = 2} -- 1607
	) -- 1607
	local dc = self.time % 3.6 / 3.6 -- 1609
	local xStart = left.x + pad + 54 -- 1610
	local xEnd = left.x + pad + innerW - 54 -- 1611
	local mx = xStart + (xEnd - xStart) * math.min(1, dc / 0.82) -- 1612
	local under = mx > tableCx - 86 and mx < tableCx + 86 -- 1613
	uiArt:tryPlace( -- 1614
		under and "child_crouch" or "child_run", -- 1614
		"tut_p4_duck_xm", -- 1614
		mx, -- 1614
		gDuck, -- 1614
		66, -- 1614
		78, -- 1614
		{ -- 1614
			frame = math.floor(self.time * 7) % 2, -- 1614
			facing = 1, -- 1614
			layer = 4 -- 1614
		} -- 1614
	) -- 1614
	if under then -- 1614
		drawFloatingKeyBadge( -- 1616
			uiInkDraw, -- 1616
			texts, -- 1616
			mx, -- 1616
			gDuck + 88, -- 1616
			crouchKey, -- 1616
			PALETTE.emerald, -- 1616
			1 -- 1616
		) -- 1616
	elseif dc >= 0.82 then -- 1616
		drawCheckMark( -- 1618
			uiInkDraw, -- 1618
			mx, -- 1618
			gDuck + 92, -- 1618
			7.5, -- 1618
			toColor(PALETTE.emerald, 245) -- 1618
		) -- 1618
	end -- 1618
	texts:put( -- 1621
		"xs", -- 1621
		("按 [" .. crouchKey) .. "] 蹲下钻桌底 / 矮洞，避开敌人视线", -- 1621
		left.x + left.width * 0.5, -- 1621
		left.y + 20, -- 1621
		toColor(PALETTE.amberCore), -- 1621
		0.5, -- 1621
		0.5, -- 1621
		"Center", -- 1621
		0.3, -- 1621
		0.92, -- 1621
		0.08 -- 1621
	) -- 1621
	uiDraw:drawRect( -- 1624
		right, -- 1624
		Color(13, 17, 26, 232) -- 1624
	) -- 1624
	drawFiligreeCorners( -- 1625
		uiInkDraw, -- 1625
		uiArt, -- 1625
		"tut_p4_r", -- 1625
		right.x, -- 1625
		right.y, -- 1625
		right.width, -- 1625
		right.height, -- 1625
		PALETTE.amberDim, -- 1625
		0.72, -- 1625
		22, -- 1625
		true, -- 1625
		2 -- 1625
	) -- 1625
	texts:put( -- 1626
		"md", -- 1626
		"丢瓶砸铁盆 · 声东击西", -- 1626
		right.x + 22, -- 1626
		right.y + right.height - 26, -- 1626
		toColor(PALETTE.textBright), -- 1626
		0, -- 1626
		0.5, -- 1626
		"Left", -- 1626
		1, -- 1626
		0.98, -- 1626
		0.08 -- 1626
	) -- 1626
	local rPad = 20 -- 1628
	local rInW = right.width - rPad * 2 -- 1629
	local sceneY = right.y + 114 -- 1630
	local sceneH = right.height - 166 -- 1631
	uiDraw:drawRect( -- 1632
		Rect(right.x + rPad, sceneY, rInW, sceneH), -- 1632
		Color(11, 15, 22, 224) -- 1632
	) -- 1632
	uiInkDraw:drawRect( -- 1633
		Rect(right.x + rPad, sceneY, rInW, sceneH), -- 1633
		Color(0, 0, 0, 0), -- 1633
		0.9, -- 1633
		toColor(PALETTE.amberDim, 150) -- 1633
	) -- 1633
	local gThrow = sceneY + 38 -- 1635
	uiInkDraw:drawSegment( -- 1636
		Vec2(right.x + rPad + 12, gThrow), -- 1636
		Vec2(right.x + rPad + rInW - 12, gThrow), -- 1636
		1.1, -- 1636
		toColor(PALETTE.silkDim, 145) -- 1636
	) -- 1636
	local xmX = right.x + rPad + rInW * 0.14 -- 1638
	local softX = right.x + rPad + rInW * 0.34 -- 1639
	local brickX = right.x + rPad + rInW * 0.51 -- 1640
	local basinX = right.x + rPad + rInW * 0.68 -- 1641
	local guardHomeX = right.x + rPad + rInW * 0.87 -- 1642
	uiArt:tryPlace( -- 1645
		"fe_bottle_rack", -- 1645
		"tut_p4_rack", -- 1645
		xmX - 28, -- 1645
		gThrow + 16, -- 1645
		36, -- 1645
		32, -- 1645
		{layer = 2} -- 1645
	) -- 1645
	uiArt:tryPlace( -- 1646
		"fe_ground_soft", -- 1646
		"tut_p4_soft", -- 1646
		softX, -- 1646
		gThrow - 2, -- 1646
		54, -- 1646
		14, -- 1646
		{layer = 2} -- 1646
	) -- 1646
	uiArt:tryPlace( -- 1647
		"fe_ground_brick", -- 1647
		"tut_p4_brick", -- 1647
		brickX, -- 1647
		gThrow - 2, -- 1647
		54, -- 1647
		14, -- 1647
		{layer = 2} -- 1647
	) -- 1647
	local tc = self.time % 4.4 / 4.4 -- 1649
	local landed = tc >= 0.46 -- 1650
	uiArt:tryPlace( -- 1651
		landed and "fe_basin_tilt" or "fe_basin_flat", -- 1651
		"tut_p4_basin", -- 1651
		basinX, -- 1651
		gThrow + 10, -- 1651
		48, -- 1651
		28, -- 1651
		{layer = 3} -- 1651
	) -- 1651
	local arcPeak = math.min(130, sceneH - 96) -- 1654
	local k = 0 -- 1655
	do -- 1655
		k = 0 -- 1656
		while k < 12 do -- 1656
			do -- 1656
				if k % 2 ~= 0 then -- 1656
					goto __continue194 -- 1657
				end -- 1657
				local t0 = k / 12 -- 1658
				local t1 = (k + 1) / 12 -- 1659
				local px0 = xmX + 16 + (basinX - (xmX + 16)) * t0 -- 1660
				local py0 = gThrow + 46 + math.sin(t0 * math.pi) * arcPeak -- 1661
				local px1 = xmX + 16 + (basinX - (xmX + 16)) * t1 -- 1662
				local py1 = gThrow + 46 + math.sin(t1 * math.pi) * arcPeak -- 1663
				uiInkDraw:drawSegment( -- 1664
					Vec2(px0, py0), -- 1664
					Vec2(px1, py1), -- 1664
					1.4, -- 1664
					toColor(PALETTE.amberCore, tc < 0.46 and 215 or 80) -- 1664
				) -- 1664
			end -- 1664
			::__continue194:: -- 1664
			k = k + 1 -- 1656
		end -- 1656
	end -- 1656
	if tc < 0.24 then -- 1656
		uiArt:tryPlace( -- 1669
			"child_aim", -- 1669
			"tut_p4_txm", -- 1669
			xmX, -- 1669
			gThrow, -- 1669
			64, -- 1669
			78, -- 1669
			{facing = 1, layer = 4} -- 1669
		) -- 1669
		drawFloatingKeyBadge( -- 1670
			uiInkDraw, -- 1670
			texts, -- 1670
			xmX + 24, -- 1670
			gThrow + 96, -- 1670
			aimKey, -- 1670
			PALETTE.amberCore, -- 1670
			1 -- 1670
		) -- 1670
	elseif tc < 0.46 then -- 1670
		uiArt:tryPlace( -- 1672
			"child_throw", -- 1672
			"tut_p4_txm", -- 1672
			xmX, -- 1672
			gThrow, -- 1672
			64, -- 1672
			78, -- 1672
			{facing = 1, layer = 4} -- 1672
		) -- 1672
		local fly = (tc - 0.24) / 0.22 -- 1673
		local bx = xmX + 16 + (basinX - (xmX + 16)) * fly -- 1674
		local by = gThrow + 46 + math.sin(fly * math.pi) * arcPeak -- 1675
		uiArt:tryPlace( -- 1676
			"prop_bottle", -- 1676
			"tut_p4_bot", -- 1676
			bx, -- 1676
			by, -- 1676
			18, -- 1676
			24, -- 1676
			{angle = fly * 420, layer = 5} -- 1676
		) -- 1676
	else -- 1676
		uiArt:tryPlace( -- 1678
			"child_crouch", -- 1678
			"tut_p4_txm", -- 1678
			xmX + 20 * math.min(1, (tc - 0.46) / 0.35), -- 1678
			gThrow, -- 1678
			64, -- 1678
			78, -- 1678
			{ -- 1678
				frame = math.floor(self.time * 6) % 2, -- 1678
				facing = 1, -- 1678
				layer = 4 -- 1678
			} -- 1678
		) -- 1678
		local ringT = math.min(1, (tc - 0.46) / 0.4) -- 1680
		local r1 = 12 + ringT * 38 -- 1681
		local r2 = 6 + math.max(0, ringT - 0.22) * 34 -- 1682
		local alpha = math.floor(235 * (1 - ringT * 0.72) + 0.5) -- 1683
		fillRadialGlow( -- 1684
			uiGlow, -- 1684
			basinX, -- 1684
			gThrow + 12, -- 1684
			34, -- 1684
			24, -- 1684
			toColor( -- 1684
				PALETTE.amberCore, -- 1684
				math.floor(95 * (1 - ringT * 0.6) + 0.5) -- 1684
			), -- 1684
			Color(244, 234, 214, 0), -- 1684
			10 -- 1684
		) -- 1684
		drawThinRing( -- 1685
			uiInkDraw, -- 1685
			Vec2(basinX, gThrow + 12), -- 1685
			r1, -- 1685
			2, -- 1685
			toColor(PALETTE.amberCore, alpha) -- 1685
		) -- 1685
		if ringT > 0.22 then -- 1685
			drawThinRing( -- 1687
				uiInkDraw, -- 1687
				Vec2(basinX, gThrow + 12), -- 1687
				r2, -- 1687
				1.6, -- 1687
				toColor(PALETTE.amber, alpha) -- 1687
			) -- 1687
		end -- 1687
	end -- 1687
	local gX = guardHomeX -- 1692
	local gFrame = 0 -- 1693
	local gFacing = -1 -- 1694
	if tc >= 0.52 and tc < 0.66 then -- 1694
		gFrame = 2 -- 1696
		texts:put( -- 1697
			"md", -- 1697
			"?", -- 1697
			gX, -- 1697
			gThrow + 104, -- 1697
			toColor(PALETTE.amberCore), -- 1697
			0.5, -- 1697
			0.5, -- 1697
			"Center", -- 1697
			0, -- 1697
			1, -- 1697
			0.08 -- 1697
		) -- 1697
	elseif tc >= 0.66 then -- 1697
		local walk = math.min(1, (tc - 0.66) / 0.28) -- 1699
		gX = guardHomeX - (guardHomeX - (basinX + 34)) * walk -- 1700
		gFrame = 1 -- 1701
		texts:put( -- 1702
			"sm", -- 1702
			"?", -- 1702
			gX, -- 1702
			gThrow + 104, -- 1702
			toColor(PALETTE.amberCore), -- 1702
			0.5, -- 1702
			0.5, -- 1702
			"Center", -- 1702
			0, -- 1702
			0.92, -- 1702
			0.08 -- 1702
		) -- 1702
	end -- 1702
	uiArt:tryPlace( -- 1704
		"scavenger", -- 1704
		"tut_p4_scav", -- 1704
		gX, -- 1704
		gThrow, -- 1704
		68, -- 1704
		92, -- 1704
		{frame = gFrame, facing = gFacing, layer = 4} -- 1704
	) -- 1704
	local legY = right.y + 68 -- 1707
	local legW = (rInW - 16) / 3 -- 1708
	local function drawMatPill(idx, title, accent, best) -- 1709
		local px = right.x + rPad + idx * (legW + 8) -- 1710
		uiDraw:drawRect( -- 1711
			Rect(px, legY, legW, 34), -- 1711
			best and Color(34, 28, 18, 232) or Color(16, 20, 30, 210) -- 1711
		) -- 1711
		uiInkDraw:drawRect( -- 1712
			Rect(px, legY, legW, 34), -- 1712
			Color(0, 0, 0, 0), -- 1712
			best and 1.35 or 0.85, -- 1712
			toColor(accent, best and 240 or 145) -- 1712
		) -- 1712
		texts:put( -- 1713
			"xs", -- 1713
			title, -- 1713
			px + legW * 0.5, -- 1713
			legY + 17, -- 1713
			toColor(best and PALETTE.amberCore or accent), -- 1713
			0.5, -- 1713
			0.5, -- 1713
			"Center", -- 1713
			0.3, -- 1713
			best and 0.98 or 0.9, -- 1713
			0.08 -- 1713
		) -- 1713
	end -- 1709
	drawMatPill(0, "软土 · 无声", PALETTE.textDim, false) -- 1715
	drawMatPill(1, "砖地 · 响一声", PALETTE.cyanCore, false) -- 1716
	drawMatPill(2, "铁盆 · 双响最久", PALETTE.amberCore, true) -- 1717
	texts:put( -- 1719
		"xs", -- 1719
		((("[" .. interKey) .. "] 拾瓶  ·  按住 [") .. aimKey) .. "] 瞄准松手投出", -- 1719
		right.x + right.width * 0.5, -- 1719
		right.y + 26, -- 1719
		toColor(PALETTE.amberCore), -- 1719
		0.5, -- 1719
		0.5, -- 1719
		"Center", -- 1719
		0.3, -- 1719
		0.94, -- 1719
		0.08 -- 1719
	) -- 1719
end -- 1535
____exports.JitTipCardRenderer = __TS__Class() -- 1741
local JitTipCardRenderer = ____exports.JitTipCardRenderer -- 1741
JitTipCardRenderer.name = "JitTipCardRenderer" -- 1741
function JitTipCardRenderer.prototype.____constructor(self) -- 1741
	self.activeKind = nil -- 1742
	self.elapsed = 0 -- 1743
	self.demoIdx = 0 -- 1744
	self.demoManual = false -- 1745
end -- 1741
function JitTipCardRenderer.prototype.show(self, kind) -- 1747
	if self.activeKind == kind then -- 1747
		return -- 1748
	end -- 1748
	self.activeKind = kind -- 1749
	self.elapsed = 0 -- 1750
	self.demoIdx = 0 -- 1751
	self.demoManual = false -- 1752
end -- 1747
function JitTipCardRenderer.prototype.dismiss(self) -- 1755
	self.activeKind = nil -- 1756
	self.elapsed = 0 -- 1757
end -- 1755
function JitTipCardRenderer.prototype.updateAndDraw(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, uiW, uiH, onSound) -- 1760
	if self.activeKind == nil then -- 1760
		return "none" -- 1771
	end -- 1771
	self.elapsed = self.elapsed + math.min( -- 1773
		0.05, -- 1773
		math.max(0, inp.dt) -- 1773
	) -- 1773
	if self.elapsed >= 18 then -- 1773
		self:dismiss() -- 1776
		return "dismissed" -- 1777
	end -- 1777
	local isReload = self.activeKind == "reload" -- 1780
	local cardW = 316 -- 1781
	local cardH = isReload and 252 or 220 -- 1782
	local slideT = math.min(1, self.elapsed / 0.24) -- 1783
	local ease = 1 - (1 - slideT) * (1 - slideT) -- 1784
	local targetX = uiW - cardW - 22 - inp.safe.right -- 1785
	local cardX = targetX + (1 - ease) * 72 -- 1786
	local cardY = uiH - 76 - inp.safe.top - cardH -- 1787
	local cardRect = Rect(cardX, cardY, cardW, cardH) -- 1788
	local closeBox = Rect(cardX + cardW - 74, cardY + cardH - 34, 62, 22) -- 1790
	local closeHover = inp.inside and closeBox:containsPoint(inp.pointer) -- 1791
	if inp.click and closeHover then -- 1791
		if onSound ~= nil then -- 1791
			onSound("confirm") -- 1794
		end -- 1794
		self:dismiss() -- 1795
		return "dismissed" -- 1796
	end -- 1796
	uiDraw:drawRect( -- 1800
		cardRect, -- 1800
		Color(13, 17, 27, 236) -- 1800
	) -- 1800
	drawFiligreeCorners( -- 1801
		uiInkDraw, -- 1801
		uiArt, -- 1801
		"jit_tip_frame", -- 1801
		cardX, -- 1801
		cardY, -- 1801
		cardW, -- 1801
		cardH, -- 1801
		PALETTE.amberCore, -- 1801
		0.82, -- 1801
		18, -- 1801
		true, -- 1801
		5 -- 1801
	) -- 1801
	uiDraw:drawRect( -- 1804
		closeBox, -- 1804
		Color(26, 32, 46, closeHover and 240 or 195) -- 1804
	) -- 1804
	uiInkDraw:drawRect( -- 1805
		closeBox, -- 1805
		Color(0, 0, 0, 0), -- 1805
		0.9, -- 1805
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 220) -- 1805
	) -- 1805
	texts:put( -- 1806
		"xs", -- 1806
		"知道了", -- 1806
		closeBox.x + closeBox.width * 0.5, -- 1806
		closeBox.y + closeBox.height * 0.5, -- 1806
		toColor(closeHover and PALETTE.amberCore or PALETTE.textBright), -- 1806
		0.5, -- 1806
		0.5, -- 1806
		"Center", -- 1806
		0.2, -- 1806
		0.92, -- 1806
		0.08 -- 1806
	) -- 1806
	if isReload then -- 1806
		texts:put( -- 1809
			"sm", -- 1809
			"新招 · 慢时换弹", -- 1809
			cardX + 16, -- 1809
			cardY + cardH - 23, -- 1809
			toColor(PALETTE.amberCore), -- 1809
			0, -- 1809
			0.5, -- 1809
			"Left", -- 1809
			0.8, -- 1809
			0.98, -- 1809
			0.08 -- 1809
		) -- 1809
		drawHairline( -- 1810
			uiInkDraw, -- 1810
			uiArt, -- 1810
			"jit_div", -- 1810
			cardX + cardW * 0.5, -- 1810
			cardY + cardH - 42, -- 1810
			cardW - 28, -- 1810
			PALETTE.silkDim, -- 1810
			0.5, -- 1810
			false, -- 1810
			2 -- 1810
		) -- 1810
		local pillW = math.floor((cardW - 40) / 3) -- 1812
		local pillY = cardY + 42 -- 1813
		local pillBoxes = {} -- 1814
		local i = 0 -- 1815
		do -- 1815
			i = 0 -- 1816
			while i < #RELOAD_DEMO_PATHS do -- 1816
				pillBoxes[#pillBoxes + 1] = Rect(cardX + 14 + i * (pillW + 6), pillY, pillW, 24) -- 1817
				i = i + 1 -- 1816
			end -- 1816
		end -- 1816
		local hitPill = hitRectIndex(pillBoxes, inp.pointer, inp.inside) -- 1819
		local consumed = false -- 1820
		if inp.click and hitPill >= 0 then -- 1820
			self.demoIdx = hitPill -- 1822
			self.demoManual = true -- 1823
			consumed = true -- 1824
			if onSound ~= nil then -- 1824
				onSound("hover") -- 1825
			end -- 1825
		end -- 1825
		local cycle = 2.6 -- 1828
		if not self.demoManual then -- 1828
			self.demoIdx = math.floor(self.elapsed / cycle) % #RELOAD_DEMO_PATHS -- 1830
		end -- 1830
		local demoProg = self.elapsed % cycle / cycle -- 1832
		drawReloadGridDemo( -- 1834
			uiDraw, -- 1834
			uiInkDraw, -- 1834
			uiArt, -- 1834
			uiGlow, -- 1834
			texts, -- 1834
			cardX + cardW * 0.5, -- 1834
			cardY + 134, -- 1834
			36, -- 1834
			self.demoIdx, -- 1834
			demoProg, -- 1834
			"jit_gl" -- 1834
		) -- 1834
		do -- 1834
			i = 0 -- 1836
			while i < #RELOAD_DEMO_PATHS do -- 1836
				local pb = pillBoxes[i + 1] -- 1837
				local d = RELOAD_DEMO_PATHS[i + 1] -- 1838
				local active = i == self.demoIdx -- 1839
				uiDraw:drawRect( -- 1840
					pb, -- 1840
					active and Color(28, 34, 48, 238) or Color(16, 20, 30, 195) -- 1840
				) -- 1840
				uiInkDraw:drawRect( -- 1841
					pb, -- 1841
					Color(0, 0, 0, 0), -- 1841
					active and 1.25 or 0.8, -- 1841
					toColor(d.col, active and 240 or 140) -- 1841
				) -- 1841
				texts:put( -- 1842
					"xs", -- 1842
					d.shortTag, -- 1842
					pb.x + pb.width * 0.5, -- 1842
					pb.y + pb.height * 0.5, -- 1842
					toColor(active and PALETTE.textBright or d.col), -- 1842
					0.5, -- 1842
					0.5, -- 1842
					"Center", -- 1842
					0.2, -- 1842
					0.94, -- 1842
					0.08 -- 1842
				) -- 1842
				i = i + 1 -- 1836
			end -- 1836
		end -- 1836
		local rKey = reloadKeyTextFor(inp.mode, inp.layout) -- 1845
		texts:put( -- 1846
			"xs", -- 1846
			("按 [" .. rKey) .. "] 开盘 · 左下连到右上", -- 1846
			cardX + cardW * 0.5, -- 1846
			cardY + 20, -- 1846
			toColor(PALETTE.textMid), -- 1846
			0.5, -- 1846
			0.5, -- 1846
			"Center", -- 1846
			0.3, -- 1846
			0.92, -- 1846
			0.08 -- 1846
		) -- 1846
		if consumed or inp.click and inp.inside and cardRect:containsPoint(inp.pointer) then -- 1846
			return "consumed" -- 1848
		end -- 1848
		return "none" -- 1850
	end -- 1850
	texts:put( -- 1854
		"sm", -- 1854
		"山腰工台 · 改制火铳", -- 1854
		cardX + 16, -- 1854
		cardY + cardH - 23, -- 1854
		toColor(PALETTE.amberCore), -- 1854
		0, -- 1854
		0.5, -- 1854
		"Left", -- 1854
		0.8, -- 1854
		0.98, -- 1854
		0.08 -- 1854
	) -- 1854
	drawHairline( -- 1855
		uiInkDraw, -- 1855
		uiArt, -- 1855
		"jit_div", -- 1855
		cardX + cardW * 0.5, -- 1855
		cardY + cardH - 42, -- 1855
		cardW - 28, -- 1855
		PALETTE.silkDim, -- 1855
		0.5, -- 1855
		false, -- 1855
		2 -- 1855
	) -- 1855
	local row1Y = cardY + cardH - 86 -- 1857
	local row2Y = cardY + cardH - 144 -- 1858
	local function drawRecipeRow(ry, matSlot, wepSlot, label, accent, key) -- 1859
		uiDraw:drawRect( -- 1860
			Rect(cardX + 14, ry - 22, cardW - 28, 46), -- 1860
			Color(18, 22, 32, 220) -- 1860
		) -- 1860
		uiInkDraw:drawRect( -- 1861
			Rect(cardX + 14, ry - 22, cardW - 28, 46), -- 1861
			Color(0, 0, 0, 0), -- 1861
			0.9, -- 1861
			toColor(accent, 155) -- 1861
		) -- 1861
		uiArt:tryPlace( -- 1862
			matSlot, -- 1862
			key .. "_m", -- 1862
			cardX + 38, -- 1862
			ry, -- 1862
			24, -- 1862
			30, -- 1862
			{layer = 4} -- 1862
		) -- 1862
		drawArrowSegment( -- 1863
			uiInkDraw, -- 1863
			cardX + 58, -- 1863
			ry, -- 1863
			cardX + 82, -- 1863
			ry, -- 1863
			toColor(accent, 230), -- 1863
			1.6 -- 1863
		) -- 1863
		uiArt:tryPlace( -- 1864
			wepSlot, -- 1864
			key .. "_w", -- 1864
			cardX + 124, -- 1864
			ry, -- 1864
			64, -- 1864
			24, -- 1864
			{layer = 4} -- 1864
		) -- 1864
		texts:put( -- 1865
			"xs", -- 1865
			label, -- 1865
			cardX + 168, -- 1865
			ry, -- 1865
			toColor(accent), -- 1865
			0, -- 1865
			0.5, -- 1865
			"Left", -- 1865
			0.3, -- 1865
			0.96, -- 1865
			0.08 -- 1865
		) -- 1865
	end -- 1859
	drawRecipeRow( -- 1867
		row1Y, -- 1867
		"fe_icon_wood_tally", -- 1867
		"fe_weapon_lantern_gun", -- 1867
		"引路灯铳 · 强灯纹", -- 1867
		PALETTE.amberCore, -- 1867
		"jit_cr_1" -- 1867
	) -- 1867
	drawRecipeRow( -- 1868
		row2Y, -- 1868
		"fe_icon_bell_tally", -- 1868
		"fe_weapon_echo_gun", -- 1868
		"回声铳 · 强铃纹", -- 1868
		PALETTE.cyanCore, -- 1868
		"jit_cr_2" -- 1868
	) -- 1868
	local interKey = getActiveTarget():keyTagFor("interact", inp.mode, inp.layout) -- 1870
	texts:put( -- 1871
		"xs", -- 1871
		("走近工台按 [" .. interKey) .. "] 改制并当场试射", -- 1871
		cardX + cardW * 0.5, -- 1871
		cardY + 24, -- 1871
		toColor(PALETTE.textMid), -- 1871
		0.5, -- 1871
		0.5, -- 1871
		"Center", -- 1871
		0.3, -- 1871
		0.92, -- 1871
		0.08 -- 1871
	) -- 1871
	if inp.click and inp.inside and cardRect:containsPoint(inp.pointer) then -- 1871
		return "consumed" -- 1874
	end -- 1874
	return "none" -- 1876
end -- 1760
return ____exports -- 1760
