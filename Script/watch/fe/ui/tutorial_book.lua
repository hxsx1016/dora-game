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
	local areaH = math.max(portrait and 380 or 300, pageBarY - (portrait and 10 or 12) - areaY) -- 606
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
		texts:put( -- 647
			"xs", -- 647
			"3×3 换弹图解", -- 647
			reloadBtnBox.x + reloadBtnBox.width * 0.5, -- 647
			reloadBtnBox.y + reloadBtnBox.height * 0.5, -- 647
			toColor(PALETTE.amberCore), -- 647
			0.5, -- 647
			0.5, -- 647
			"Center", -- 647
			0.4, -- 647
			0.96, -- 647
			0.08 -- 647
		) -- 647
	elseif portrait then -- 647
		texts:put( -- 649
			"xs", -- 649
			canLaunchStage and "左右翻页 · 顶部页签直选" or "暂歇可随时查阅", -- 649
			w - marginX, -- 649
			backTextY, -- 649
			toColor(PALETTE.textDim), -- 649
			1, -- 649
			0.5, -- 649
			"Right", -- 649
			0.5, -- 649
			0.86, -- 649
			0.08 -- 649
		) -- 649
	else -- 649
		local rightNote = canLaunchStage and (hasMultiModes and "左右翻页 · LB/RB 切端 · 随时点右上实操" or "左右键或滚轮翻页 · 点右上立刻实操") or "暂歇可随时查阅 · 返回标题可进演练" -- 651
		texts:put( -- 654
			"xs", -- 654
			rightNote, -- 654
			w - marginX, -- 654
			footerY + 13, -- 654
			toColor(PALETTE.textDim), -- 654
			1, -- 654
			0.5, -- 654
			"Right", -- 654
			0.5, -- 654
			0.86, -- 654
			0.08 -- 654
		) -- 654
	end -- 654
	return "none" -- 657
end -- 390
function TutorialBookRenderer.prototype.drawReloadCheatSheetOverlay(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, onSound) -- 661
	local cardW = math.min(620, w - 96) -- 672
	local cardH = math.min(390, h - 120) -- 673
	local cx = (w - cardW) * 0.5 -- 674
	local cy = (h - cardH) * 0.5 -- 675
	local closeBox = Rect(cx + cardW - 102, cy + cardH - 46, 82, 28) -- 676
	local closeHover = inp.inside and closeBox:containsPoint(inp.pointer) -- 677
	local pillW = math.floor((cardW - 88) / 3) -- 680
	local pillH = 30 -- 681
	local pillY = cy + 62 -- 682
	local pillBoxes = {} -- 683
	local i = 0 -- 684
	do -- 684
		i = 0 -- 685
		while i < #RELOAD_DEMO_PATHS do -- 685
			pillBoxes[#pillBoxes + 1] = Rect(cx + 32 + i * (pillW + 12), pillY, pillW, pillH) -- 686
			i = i + 1 -- 685
		end -- 685
	end -- 685
	local hitPill = hitRectIndex(pillBoxes, inp.pointer, inp.inside) -- 688
	if inp.back or inp.rightClick or inp.click and closeHover then -- 688
		self.showReloadOverlay = false -- 691
		if onSound ~= nil then -- 691
			onSound("back") -- 692
		end -- 692
		return -- 693
	end -- 693
	if inp.click and hitPill >= 0 then -- 693
		self.reloadDemoIdx = hitPill -- 696
		self.reloadDemoManual = true -- 697
		if onSound ~= nil then -- 697
			onSound("hover") -- 698
		end -- 698
	elseif inp.left then -- 698
		self.reloadDemoIdx = (self.reloadDemoIdx + #RELOAD_DEMO_PATHS - 1) % #RELOAD_DEMO_PATHS -- 700
		self.reloadDemoManual = true -- 701
		if onSound ~= nil then -- 701
			onSound("hover") -- 702
		end -- 702
	elseif inp.right then -- 702
		self.reloadDemoIdx = (self.reloadDemoIdx + 1) % #RELOAD_DEMO_PATHS -- 704
		self.reloadDemoManual = true -- 705
		if onSound ~= nil then -- 705
			onSound("hover") -- 706
		end -- 706
	end -- 706
	local cycle = 2.8 -- 709
	if not self.reloadDemoManual then -- 709
		self.reloadDemoIdx = math.floor(self.time / cycle) % #RELOAD_DEMO_PATHS -- 711
	end -- 711
	local demoProg = self.time % cycle / cycle -- 713
	local activeDemo = RELOAD_DEMO_PATHS[self.reloadDemoIdx + 1] -- 714
	uiDraw:drawRect( -- 716
		Rect(0, 0, w, h), -- 716
		Color(7, 10, 16, 210) -- 716
	) -- 716
	uiDraw:drawRect( -- 717
		Rect(cx, cy, cardW, cardH), -- 717
		Color(14, 18, 28, 246) -- 717
	) -- 717
	drawFiligreeCorners( -- 718
		uiInkDraw, -- 718
		uiArt, -- 718
		"tut_reload_ov", -- 718
		cx, -- 718
		cy, -- 718
		cardW, -- 718
		cardH, -- 718
		PALETTE.amberCore, -- 718
		0.85, -- 718
		26, -- 718
		true, -- 718
		5 -- 718
	) -- 718
	texts:put( -- 720
		"md", -- 720
		"慢时 3×3 换弹盘速查", -- 720
		cx + 28, -- 720
		cy + cardH - 32, -- 720
		toColor(PALETTE.textBright), -- 720
		0, -- 720
		0.5, -- 720
		"Left", -- 720
		1.4, -- 720
		0.98, -- 720
		0.08 -- 720
	) -- 720
	uiDraw:drawRect( -- 721
		closeBox, -- 721
		Color(24, 28, 40, closeHover and 235 or 185) -- 721
	) -- 721
	uiInkDraw:drawRect( -- 722
		closeBox, -- 722
		Color(0, 0, 0, 0), -- 722
		0.95, -- 722
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 220) -- 722
	) -- 722
	texts:put( -- 723
		"xs", -- 723
		"返回图解", -- 723
		closeBox.x + closeBox.width * 0.5, -- 723
		closeBox.y + closeBox.height * 0.5, -- 723
		toColor(PALETTE.textBright), -- 723
		0.5, -- 723
		0.5, -- 723
		"Center", -- 723
		0.4, -- 723
		0.94, -- 723
		0.08 -- 723
	) -- 723
	drawHairline( -- 724
		uiInkDraw, -- 724
		uiArt, -- 724
		"tut_reload_div", -- 724
		w * 0.5, -- 724
		cy + cardH - 54, -- 724
		cardW - 56, -- 724
		PALETTE.silkDim, -- 724
		0.55, -- 724
		false, -- 724
		2 -- 724
	) -- 724
	texts:put( -- 727
		"sm", -- 727
		activeDemo.title, -- 727
		w * 0.5, -- 727
		cy + cardH - 78, -- 727
		toColor(activeDemo.col), -- 727
		0.5, -- 727
		0.5, -- 727
		"Center", -- 727
		0.6, -- 727
		0.98, -- 727
		0.08 -- 727
	) -- 727
	drawReloadGridDemo( -- 728
		uiDraw, -- 728
		uiInkDraw, -- 728
		uiArt, -- 728
		uiGlow, -- 728
		texts, -- 728
		w * 0.5, -- 728
		cy + cardH * 0.5 + 4, -- 728
		46, -- 728
		self.reloadDemoIdx, -- 728
		demoProg, -- 728
		"tut_ov_gl" -- 728
	) -- 728
	do -- 728
		i = 0 -- 731
		while i < #RELOAD_DEMO_PATHS do -- 731
			local pb = pillBoxes[i + 1] -- 732
			local active = i == self.reloadDemoIdx -- 733
			local d = RELOAD_DEMO_PATHS[i + 1] -- 734
			uiDraw:drawRect( -- 735
				pb, -- 735
				active and Color(28, 34, 48, 238) or Color(16, 20, 30, 190) -- 735
			) -- 735
			uiInkDraw:drawRect( -- 736
				pb, -- 736
				Color(0, 0, 0, 0), -- 736
				active and 1.35 or 0.85, -- 736
				toColor(d.col, active and 240 or 135) -- 736
			) -- 736
			texts:put( -- 737
				"xs", -- 737
				d.shortTag, -- 737
				pb.x + pb.width * 0.5, -- 737
				pb.y + pb.height * 0.5, -- 737
				toColor(active and PALETTE.textBright or d.col), -- 737
				0.5, -- 737
				0.5, -- 737
				"Center", -- 737
				0.4, -- 737
				0.96, -- 737
				0.08 -- 737
			) -- 737
			i = i + 1 -- 731
		end -- 731
	end -- 731
	local rKey = reloadKeyTextFor(self.modeTab, inp.layout) -- 740
	texts:put( -- 741
		"xs", -- 741
		("按 [" .. rKey) .. "] 开盘降速 · 一笔从左下连至右上", -- 741
		w * 0.5, -- 741
		cy + 28, -- 741
		toColor(PALETTE.textMid), -- 741
		0.5, -- 741
		0.5, -- 741
		"Center", -- 741
		0.4, -- 741
		0.92, -- 741
		0.08 -- 741
	) -- 741
end -- 661
function TutorialBookRenderer.prototype.drawPage1Controls(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout, onSound, portrait) -- 745
	if portrait == nil then -- 745
		portrait = false -- 756
	end -- 756
	local gap = 18 -- 758
	local left -- 759
	local right -- 760
	if portrait then -- 760
		local topH = math.floor(stage.height * 0.56 + 0.5) -- 763
		left = Rect(stage.x, stage.y + stage.height - topH, stage.width, topH) -- 764
		right = Rect(stage.x, stage.y, stage.width, stage.height - topH - gap) -- 765
	else -- 765
		local leftW = math.floor(stage.width * 0.64 + 0.5) -- 767
		local rightW = stage.width - leftW - gap -- 768
		left = Rect(stage.x, stage.y, leftW, stage.height) -- 769
		right = Rect(stage.x + leftW + gap, stage.y, rightW, stage.height) -- 770
	end -- 770
	if inp.up then -- 770
		self.selectedActionIdx = (self.selectedActionIdx + #ACTION_SPECS - 1) % #ACTION_SPECS -- 775
		self.actionManual = true -- 776
		if onSound ~= nil then -- 776
			onSound("hover") -- 777
		end -- 777
	elseif inp.down then -- 777
		self.selectedActionIdx = (self.selectedActionIdx + 1) % #ACTION_SPECS -- 779
		self.actionManual = true -- 780
		if onSound ~= nil then -- 780
			onSound("hover") -- 781
		end -- 781
	elseif not self.actionManual then -- 781
		self.selectedActionIdx = math.floor(self.time / 3.4) % #ACTION_SPECS -- 783
	end -- 783
	uiDraw:drawRect( -- 787
		left, -- 787
		Color(14, 18, 27, 224) -- 787
	) -- 787
	drawFiligreeCorners( -- 788
		uiInkDraw, -- 788
		uiArt, -- 788
		"tut_p1_l", -- 788
		left.x, -- 788
		left.y, -- 788
		left.width, -- 788
		left.height, -- 788
		PALETTE.silkDim, -- 788
		0.65, -- 788
		22, -- 788
		true, -- 788
		2 -- 788
	) -- 788
	uiDraw:drawRect( -- 789
		right, -- 789
		Color(14, 18, 27, 232) -- 789
	) -- 789
	drawFiligreeCorners( -- 790
		uiInkDraw, -- 790
		uiArt, -- 790
		"tut_p1_r", -- 790
		right.x, -- 790
		right.y, -- 790
		right.width, -- 790
		right.height, -- 790
		PALETTE.amberDim, -- 790
		0.72, -- 790
		22, -- 790
		true, -- 790
		2 -- 790
	) -- 790
	local hotspots = {} -- 792
	local cx = left.x + left.width * 0.5 -- 793
	local cy = left.y + left.height * 0.5 -- 794
	if mode == "kbm" then -- 794
		local ks = math.max( -- 798
			40, -- 798
			math.min( -- 798
				50, -- 798
				math.floor(left.width * 0.068) -- 798
			) -- 798
		) -- 798
		local kg = 8 -- 799
		local kbX = left.x + math.max( -- 800
			28, -- 800
			math.floor(left.width * 0.06 + 0.5) -- 800
		) -- 800
		local kbY = cy - ks * 1.45 -- 801
		local wasdRect = Rect(kbX, kbY + ks + kg, (ks + kg) * 3 - kg, (ks + kg) * 2 - kg) -- 802
		local eRect = Rect(kbX + (ks + kg) * 2, kbY + (ks + kg) * 2, ks, ks) -- 803
		local fRect = Rect(kbX + (ks + kg) * 3, kbY + ks + kg, ks, ks) -- 804
		local shiftRect = Rect( -- 805
			kbX, -- 805
			kbY, -- 805
			math.floor(ks * 1.55 + 0.5), -- 805
			ks - 4 -- 805
		) -- 805
		local ctrlRect = Rect( -- 806
			kbX + math.floor(ks * 1.55 + 0.5) + kg, -- 806
			kbY, -- 806
			math.floor(ks * 1.25 + 0.5), -- 806
			ks - 4 -- 806
		) -- 806
		local spaceRect = Rect( -- 807
			kbX + math.floor(ks * 2.8 + 0.5) + kg * 2, -- 807
			kbY, -- 807
			math.floor(ks * 1.5 + 0.5), -- 807
			ks - 4 -- 807
		) -- 807
		local mx = left.x + left.width - math.max( -- 808
			194, -- 808
			math.floor(left.width * 0.28 + 0.5) -- 808
		) -- 808
		local my = cy - 68 -- 809
		local mw = 96 -- 810
		local mh = 142 -- 811
		local lmbRect = Rect(mx + 2, my + mh * 0.5, mw * 0.5 - 3, mh * 0.48) -- 812
		local rmbRect = Rect(mx + mw * 0.5 + 1, my + mh * 0.5, mw * 0.5 - 3, mh * 0.48) -- 813
		hotspots[#hotspots + 1] = {rect = eRect, actionIdx = 3} -- 816
		hotspots[#hotspots + 1] = {rect = fRect, actionIdx = 2} -- 817
		hotspots[#hotspots + 1] = {rect = wasdRect, actionIdx = 0} -- 818
		hotspots[#hotspots + 1] = {rect = shiftRect, actionIdx = 1} -- 819
		hotspots[#hotspots + 1] = {rect = ctrlRect, actionIdx = 5} -- 820
		hotspots[#hotspots + 1] = {rect = spaceRect, actionIdx = 4} -- 821
		hotspots[#hotspots + 1] = {rect = lmbRect, actionIdx = 2} -- 822
		hotspots[#hotspots + 1] = {rect = rmbRect, actionIdx = 3} -- 823
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 825
		local sel = self.selectedActionIdx -- 826
		local moveOn = sel == 0 -- 829
		local covOn = sel == 1 -- 830
		local fireOn = sel == 2 -- 831
		local intOn = sel == 3 -- 832
		local jmpOn = sel == 4 -- 833
		local crcOn = sel == 5 -- 834
		drawKeyBox( -- 836
			uiDraw, -- 836
			uiInkDraw, -- 836
			texts, -- 836
			kbX + ks + kg, -- 836
			kbY + (ks + kg) * 2, -- 836
			ks, -- 836
			ks, -- 836
			"W", -- 836
			PALETTE.cyanCore, -- 836
			moveOn -- 836
		) -- 836
		drawKeyBox( -- 837
			uiDraw, -- 837
			uiInkDraw, -- 837
			texts, -- 837
			kbX, -- 837
			kbY + ks + kg, -- 837
			ks, -- 837
			ks, -- 837
			"A", -- 837
			PALETTE.cyanCore, -- 837
			moveOn -- 837
		) -- 837
		drawKeyBox( -- 838
			uiDraw, -- 838
			uiInkDraw, -- 838
			texts, -- 838
			kbX + ks + kg, -- 838
			kbY + ks + kg, -- 838
			ks, -- 838
			ks, -- 838
			"S", -- 838
			PALETTE.cyanCore, -- 838
			moveOn -- 838
		) -- 838
		drawKeyBox( -- 839
			uiDraw, -- 839
			uiInkDraw, -- 839
			texts, -- 839
			kbX + (ks + kg) * 2, -- 839
			kbY + ks + kg, -- 839
			ks, -- 839
			ks, -- 839
			"D", -- 839
			PALETTE.cyanCore, -- 839
			moveOn -- 839
		) -- 839
		drawKeyBox( -- 840
			uiDraw, -- 840
			uiInkDraw, -- 840
			texts, -- 840
			eRect.x, -- 840
			eRect.y, -- 840
			eRect.width, -- 840
			eRect.height, -- 840
			"E", -- 840
			PALETTE.amberCore, -- 840
			intOn -- 840
		) -- 840
		drawKeyBox( -- 841
			uiDraw, -- 841
			uiInkDraw, -- 841
			texts, -- 841
			fRect.x, -- 841
			fRect.y, -- 841
			fRect.width, -- 841
			fRect.height, -- 841
			"F", -- 841
			PALETTE.rouge, -- 841
			fireOn -- 841
		) -- 841
		drawKeyBox( -- 842
			uiDraw, -- 842
			uiInkDraw, -- 842
			texts, -- 842
			shiftRect.x, -- 842
			shiftRect.y, -- 842
			shiftRect.width, -- 842
			shiftRect.height, -- 842
			"SHIFT", -- 842
			PALETTE.emerald, -- 842
			covOn -- 842
		) -- 842
		drawKeyBox( -- 843
			uiDraw, -- 843
			uiInkDraw, -- 843
			texts, -- 843
			ctrlRect.x, -- 843
			ctrlRect.y, -- 843
			ctrlRect.width, -- 843
			ctrlRect.height, -- 843
			"CTRL", -- 843
			PALETTE.emerald, -- 843
			crcOn -- 843
		) -- 843
		drawKeyBox( -- 844
			uiDraw, -- 844
			uiInkDraw, -- 844
			texts, -- 844
			spaceRect.x, -- 844
			spaceRect.y, -- 844
			spaceRect.width, -- 844
			spaceRect.height, -- 844
			"SPACE", -- 844
			PALETTE.cyan, -- 844
			jmpOn -- 844
		) -- 844
		uiDraw:drawRect( -- 847
			Rect(mx, my, mw, mh), -- 847
			Color(20, 25, 36, 228) -- 847
		) -- 847
		uiInkDraw:drawRect( -- 848
			Rect(mx, my, mw, mh), -- 848
			Color(0, 0, 0, 0), -- 848
			1.3, -- 848
			toColor(PALETTE.silkLine, 190) -- 848
		) -- 848
		uiDraw:drawRect( -- 849
			lmbRect, -- 849
			toColor(fireOn and PALETTE.rouge or PALETTE.rougeSoft, fireOn and 205 or 130) -- 849
		) -- 849
		uiInkDraw:drawRect( -- 850
			lmbRect, -- 850
			Color(0, 0, 0, 0), -- 850
			fireOn and 1.8 or 1, -- 850
			toColor(PALETTE.rouge, fireOn and 250 or 195) -- 850
		) -- 850
		uiDraw:drawRect( -- 851
			rmbRect, -- 851
			toColor(PALETTE.amberDim, 105) -- 851
		) -- 851
		uiInkDraw:drawRect( -- 852
			rmbRect, -- 852
			Color(0, 0, 0, 0), -- 852
			1, -- 852
			toColor(PALETTE.amberCore, 185) -- 852
		) -- 852
		uiDraw:drawRect( -- 853
			Rect(mx + mw * 0.5 - 3, my + mh * 0.72, 6, 18), -- 853
			Color(12, 15, 22, 238) -- 853
		) -- 853
		uiInkDraw:drawRect( -- 854
			Rect(mx + mw * 0.5 - 3, my + mh * 0.72, 6, 18), -- 854
			Color(0, 0, 0, 0), -- 854
			0.9, -- 854
			toColor(PALETTE.silkLine, 200) -- 854
		) -- 854
		texts:put( -- 855
			"xs", -- 855
			"左键", -- 855
			lmbRect.x + lmbRect.width * 0.44, -- 855
			lmbRect.y + lmbRect.height * 0.44, -- 855
			toColor(PALETTE.sealText), -- 855
			0.5, -- 855
			0.5, -- 855
			"Center", -- 855
			0, -- 855
			0.95, -- 855
			0.08 -- 855
		) -- 855
		texts:put( -- 856
			"xs", -- 856
			"右键", -- 856
			rmbRect.x + rmbRect.width * 0.56, -- 856
			rmbRect.y + rmbRect.height * 0.44, -- 856
			toColor(PALETTE.amberCore), -- 856
			0.5, -- 856
			0.5, -- 856
			"Center", -- 856
			0, -- 856
			0.92, -- 856
			0.08 -- 856
		) -- 856
		texts:put( -- 857
			"xs", -- 857
			"移动瞄准", -- 857
			mx + mw * 0.5, -- 857
			my + 28, -- 857
			toColor(PALETTE.textMid), -- 857
			0.5, -- 857
			0.5, -- 857
			"Center", -- 857
			0, -- 857
			0.9, -- 857
			0.08 -- 857
		) -- 857
		drawLeaderCallout( -- 860
			uiInkDraw, -- 860
			texts, -- 860
			kbX + ks * 1.5 + kg, -- 860
			kbY + (ks + kg) * 3 - 4, -- 860
			kbX + ks * 1.5 + kg, -- 860
			kbY + (ks + kg) * 3 + 36, -- 860
			"移动 · 上下切道", -- 860
			PALETTE.cyanCore, -- 860
			"Center", -- 860
			moveOn -- 860
		) -- 860
		drawLeaderCallout( -- 861
			uiInkDraw, -- 861
			texts, -- 861
			eRect.x + eRect.width * 0.5, -- 861
			eRect.y + eRect.height, -- 861
			eRect.x + eRect.width + 24, -- 861
			eRect.y + eRect.height + 30, -- 861
			"交互 · 推车 · 安抚", -- 861
			PALETTE.amberCore, -- 861
			"Left", -- 861
			intOn -- 861
		) -- 861
		drawLeaderCallout( -- 862
			uiInkDraw, -- 862
			texts, -- 862
			shiftRect.x + shiftRect.width * 0.45, -- 862
			shiftRect.y, -- 862
			shiftRect.x + shiftRect.width * 0.45, -- 862
			shiftRect.y - 38, -- 862
			"贴掩体 / 轻步", -- 862
			PALETTE.emerald, -- 862
			"Center", -- 862
			covOn -- 862
		) -- 862
		drawLeaderCallout( -- 863
			uiInkDraw, -- 863
			texts, -- 863
			ctrlRect.x + ctrlRect.width * 0.5, -- 863
			ctrlRect.y, -- 863
			ctrlRect.x + ctrlRect.width * 0.5, -- 863
			ctrlRect.y - 68, -- 863
			"蹲下钻桌底", -- 863
			PALETTE.emerald, -- 863
			"Center", -- 863
			crcOn -- 863
		) -- 863
		drawLeaderCallout( -- 864
			uiInkDraw, -- 864
			texts, -- 864
			spaceRect.x + spaceRect.width * 0.5, -- 864
			spaceRect.y, -- 864
			spaceRect.x + spaceRect.width * 0.5, -- 864
			spaceRect.y - 38, -- 864
			"翻滚 / 跳跃", -- 864
			PALETTE.cyan, -- 864
			"Center", -- 864
			jmpOn -- 864
		) -- 864
		drawLeaderCallout( -- 865
			uiInkDraw, -- 865
			texts, -- 865
			lmbRect.x + lmbRect.width * 0.5, -- 865
			lmbRect.y + lmbRect.height, -- 865
			mx + 20, -- 865
			my + mh + 36, -- 865
			"射击 / 丢瓶", -- 865
			PALETTE.rouge, -- 865
			"Center", -- 865
			fireOn -- 865
		) -- 865
		drawLeaderCallout( -- 866
			uiInkDraw, -- 866
			texts, -- 866
			rmbRect.x + rmbRect.width * 0.72, -- 866
			my, -- 866
			mx + mw * 0.65, -- 866
			my - 34, -- 866
			"取消 / 换弹", -- 866
			PALETTE.amberCore, -- 866
			"Center", -- 866
			false -- 866
		) -- 866
		texts:put( -- 868
			"xs", -- 868
			"长按 R 重试检查点 · ESC 暂歇", -- 868
			cx, -- 868
			left.y + 22, -- 868
			toColor(PALETTE.textDim), -- 868
			0.5, -- 868
			0.5, -- 868
			"Center", -- 868
			0.4, -- 868
			0.86, -- 868
			0.08 -- 868
		) -- 868
	elseif mode == "gamepad" then -- 868
		local isNin = layout == "nintendo" -- 870
		local gw = math.max( -- 871
			250, -- 871
			math.min(316, left.width - 230) -- 871
		) -- 871
		local gh = 152 -- 872
		local gx = cx - gw * 0.5 -- 873
		local gy = cy - gh * 0.5 - 6 -- 874
		local ltRect = Rect(gx + 16, gy + gh + 6, 94, 26) -- 876
		local rtRect = Rect(gx + gw - 110, gy + gh + 6, 94, 26) -- 877
		local lStickRect = Rect(gx + 38, gy + 56, 68, 68) -- 878
		local rStickRect = Rect(cx + 8, gy + 24, 58, 58) -- 879
		local fx = gx + gw - 66 -- 880
		local fy = gy + 94 -- 881
		local yRect = Rect(fx - 15, fy + 18, 30, 24) -- 882
		local xRect = Rect(fx - 47, fy - 10, 30, 24) -- 883
		local bRect = Rect(fx + 17, fy - 10, 30, 24) -- 884
		local aRect = Rect(fx - 15, fy - 38, 30, 24) -- 885
		hotspots[#hotspots + 1] = {rect = lStickRect, actionIdx = 0} -- 887
		hotspots[#hotspots + 1] = {rect = ltRect, actionIdx = 1} -- 888
		hotspots[#hotspots + 1] = {rect = rtRect, actionIdx = 2} -- 889
		hotspots[#hotspots + 1] = {rect = rStickRect, actionIdx = 2} -- 890
		hotspots[#hotspots + 1] = {rect = yRect, actionIdx = 3} -- 891
		hotspots[#hotspots + 1] = {rect = xRect, actionIdx = 3} -- 892
		hotspots[#hotspots + 1] = {rect = isNin and bRect or aRect, actionIdx = 4} -- 893
		hotspots[#hotspots + 1] = {rect = isNin and aRect or bRect, actionIdx = 5} -- 894
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 896
		local sel = self.selectedActionIdx -- 897
		uiDraw:drawRect( -- 900
			Rect(gx, gy + 22, gw, gh - 22), -- 900
			Color(20, 25, 36, 228) -- 900
		) -- 900
		uiInkDraw:drawRect( -- 901
			Rect(gx, gy + 22, gw, gh - 22), -- 901
			Color(0, 0, 0, 0), -- 901
			1.3, -- 901
			toColor(PALETTE.silkLine, 185) -- 901
		) -- 901
		drawKeyBox( -- 902
			uiDraw, -- 902
			uiInkDraw, -- 902
			texts, -- 902
			ltRect.x, -- 902
			ltRect.y, -- 902
			ltRect.width, -- 902
			ltRect.height, -- 902
			"LT / LB", -- 902
			PALETTE.emerald, -- 902
			sel == 1 -- 902
		) -- 902
		drawKeyBox( -- 903
			uiDraw, -- 903
			uiInkDraw, -- 903
			texts, -- 903
			rtRect.x, -- 903
			rtRect.y, -- 903
			rtRect.width, -- 903
			rtRect.height, -- 903
			"RT", -- 903
			PALETTE.rouge, -- 903
			sel == 2 -- 903
		) -- 903
		local lsx = lStickRect.x + lStickRect.width * 0.5 -- 906
		local lsy = lStickRect.y + lStickRect.height * 0.5 -- 907
		drawThinRing( -- 908
			uiInkDraw, -- 908
			Vec2(lsx, lsy), -- 908
			28, -- 908
			sel == 0 and 2.4 or 1.6, -- 908
			toColor(PALETTE.cyanCore, sel == 0 and 250 or 210) -- 908
		) -- 908
		drawThinRing( -- 909
			uiInkDraw, -- 909
			Vec2(lsx, lsy), -- 909
			13, -- 909
			1.3, -- 909
			toColor(PALETTE.emerald, 195) -- 909
		) -- 909
		texts:put( -- 910
			"xs", -- 910
			"L", -- 910
			lsx, -- 910
			lsy, -- 910
			toColor(PALETTE.textBright), -- 910
			0.5, -- 910
			0.5, -- 910
			"Center", -- 910
			0, -- 910
			0.94, -- 910
			0.08 -- 910
		) -- 910
		local rsx = rStickRect.x + rStickRect.width * 0.5 -- 913
		local rsy = rStickRect.y + rStickRect.height * 0.5 -- 914
		drawThinRing( -- 915
			uiInkDraw, -- 915
			Vec2(rsx, rsy), -- 915
			22, -- 915
			sel == 2 and 2.2 or 1.5, -- 915
			toColor(PALETTE.amberCore, sel == 2 and 245 or 200) -- 915
		) -- 915
		texts:put( -- 916
			"xs", -- 916
			"R", -- 916
			rsx, -- 916
			rsy, -- 916
			toColor(PALETTE.amberCore), -- 916
			0.5, -- 916
			0.5, -- 916
			"Center", -- 916
			0, -- 916
			0.92, -- 916
			0.08 -- 916
		) -- 916
		drawKeyBox( -- 919
			uiDraw, -- 919
			uiInkDraw, -- 919
			texts, -- 919
			yRect.x, -- 919
			yRect.y, -- 919
			yRect.width, -- 919
			yRect.height, -- 919
			"Y", -- 919
			PALETTE.amberCore, -- 919
			sel == 3 -- 919
		) -- 919
		drawKeyBox( -- 920
			uiDraw, -- 920
			uiInkDraw, -- 920
			texts, -- 920
			xRect.x, -- 920
			xRect.y, -- 920
			xRect.width, -- 920
			xRect.height, -- 920
			"X", -- 920
			PALETTE.amber, -- 920
			sel == 3 -- 920
		) -- 920
		local ____drawKeyBox_2 = drawKeyBox -- 921
		local ____array_1 = __TS__SparseArrayNew( -- 921
			uiDraw, -- 921
			uiInkDraw, -- 921
			texts, -- 921
			bRect.x, -- 921
			bRect.y, -- 921
			bRect.width, -- 921
			bRect.height, -- 921
			"B", -- 921
			isNin and PALETTE.cyan or PALETTE.emerald -- 921
		) -- 921
		local ____isNin_0 -- 921
		if isNin then -- 921
			____isNin_0 = sel == 4 -- 921
		else -- 921
			____isNin_0 = sel == 5 -- 921
		end -- 921
		__TS__SparseArrayPush(____array_1, ____isNin_0) -- 921
		____drawKeyBox_2(__TS__SparseArraySpread(____array_1)) -- 921
		local ____drawKeyBox_5 = drawKeyBox -- 922
		local ____array_4 = __TS__SparseArrayNew( -- 922
			uiDraw, -- 922
			uiInkDraw, -- 922
			texts, -- 922
			aRect.x, -- 922
			aRect.y, -- 922
			aRect.width, -- 922
			aRect.height, -- 922
			"A", -- 922
			isNin and PALETTE.emerald or PALETTE.cyan -- 922
		) -- 922
		local ____isNin_3 -- 922
		if isNin then -- 922
			____isNin_3 = sel == 5 -- 922
		else -- 922
			____isNin_3 = sel == 4 -- 922
		end -- 922
		__TS__SparseArrayPush(____array_4, ____isNin_3) -- 922
		____drawKeyBox_5(__TS__SparseArraySpread(____array_4)) -- 922
		drawLeaderCallout( -- 925
			uiInkDraw, -- 925
			texts, -- 925
			ltRect.x + ltRect.width * 0.5, -- 925
			ltRect.y + ltRect.height, -- 925
			ltRect.x + ltRect.width * 0.5, -- 925
			ltRect.y + ltRect.height + 34, -- 925
			"贴掩体 / 轻步", -- 925
			PALETTE.emerald, -- 925
			"Center", -- 925
			sel == 1 -- 925
		) -- 925
		drawLeaderCallout( -- 926
			uiInkDraw, -- 926
			texts, -- 926
			rtRect.x + rtRect.width * 0.5, -- 926
			rtRect.y + rtRect.height, -- 926
			rtRect.x + rtRect.width * 0.5, -- 926
			rtRect.y + rtRect.height + 34, -- 926
			"射击 / 丢瓶", -- 926
			PALETTE.rouge, -- 926
			"Center", -- 926
			sel == 2 -- 926
		) -- 926
		drawLeaderCallout( -- 927
			uiInkDraw, -- 927
			texts, -- 927
			lsx - 28, -- 927
			lsy, -- 927
			gx - 26, -- 927
			lsy, -- 927
			"移动 / 轻推慢走", -- 927
			PALETTE.cyanCore, -- 927
			"Right", -- 927
			sel == 0 -- 927
		) -- 927
		drawLeaderCallout( -- 928
			uiInkDraw, -- 928
			texts, -- 928
			rsx, -- 928
			rsy - 24, -- 928
			rsx, -- 928
			gy - 24, -- 928
			"右摇杆瞄准", -- 928
			PALETTE.amberCore, -- 928
			"Center", -- 928
			sel == 2 -- 928
		) -- 928
		drawLeaderCallout( -- 929
			uiInkDraw, -- 929
			texts, -- 929
			yRect.x + yRect.width, -- 929
			yRect.y + 12, -- 929
			gx + gw + 22, -- 929
			yRect.y + 20, -- 929
			"Y/RB 交互安抚", -- 929
			PALETTE.amberCore, -- 929
			"Left", -- 929
			sel == 3 -- 929
		) -- 929
		if isNin then -- 929
			drawLeaderCallout( -- 931
				uiInkDraw, -- 931
				texts, -- 931
				bRect.x + bRect.width, -- 931
				bRect.y + 12, -- 931
				gx + gw + 22, -- 931
				bRect.y + 10, -- 931
				"B 翻滚/跳", -- 931
				PALETTE.cyan, -- 931
				"Left", -- 931
				sel == 4 -- 931
			) -- 931
			drawLeaderCallout( -- 932
				uiInkDraw, -- 932
				texts, -- 932
				aRect.x + aRect.width, -- 932
				aRect.y + 12, -- 932
				gx + gw + 22, -- 932
				aRect.y - 6, -- 932
				"A 蹲伏/换弹", -- 932
				PALETTE.emerald, -- 932
				"Left", -- 932
				sel == 5 -- 932
			) -- 932
		else -- 932
			drawLeaderCallout( -- 934
				uiInkDraw, -- 934
				texts, -- 934
				bRect.x + bRect.width, -- 934
				bRect.y + 12, -- 934
				gx + gw + 22, -- 934
				bRect.y + 10, -- 934
				"B 蹲伏/换弹", -- 934
				PALETTE.emerald, -- 934
				"Left", -- 934
				sel == 5 -- 934
			) -- 934
			drawLeaderCallout( -- 935
				uiInkDraw, -- 935
				texts, -- 935
				aRect.x + aRect.width, -- 935
				aRect.y + 12, -- 935
				gx + gw + 22, -- 935
				aRect.y - 6, -- 935
				"A 翻滚/跳", -- 935
				PALETTE.cyan, -- 935
				"Left", -- 935
				sel == 4 -- 935
			) -- 935
		end -- 935
		texts:put( -- 938
			"xs", -- 938
			(isNin and "日系布局" or "标准布局") .. " · START 暂歇 · 长按 BACK 重试", -- 938
			cx, -- 938
			left.y + 22, -- 938
			toColor(PALETTE.textDim), -- 938
			0.5, -- 938
			0.5, -- 938
			"Center", -- 938
			0.4, -- 938
			0.86, -- 938
			0.08 -- 938
		) -- 938
	else -- 938
		local sx = left.x + 28 -- 941
		local sy = left.y + 62 -- 942
		local sw = left.width - 56 -- 943
		local sh = left.height - 110 -- 944
		uiDraw:drawRect( -- 945
			Rect(sx, sy, sw, sh), -- 945
			Color(12, 16, 24, 232) -- 945
		) -- 945
		uiInkDraw:drawRect( -- 946
			Rect(sx, sy, sw, sh), -- 946
			Color(0, 0, 0, 0), -- 946
			1.2, -- 946
			toColor(PALETTE.silkDim, 175) -- 946
		) -- 946
		local jx = sx + math.max(92, sw * 0.18) -- 948
		local jy = sy + math.max(82, sh * 0.34) -- 949
		local aimX = sx + sw * 0.52 -- 950
		local aimY = sy + sh * 0.64 -- 951
		local bx = sx + sw - math.max(76, sw * 0.13) -- 952
		local by = sy + math.max(62, sh * 0.24) -- 953
		local joyRect = Rect(jx - 50, jy - 50, 100, 100) -- 955
		local aimRect = Rect(aimX - 68, aimY - 36, 136, 72) -- 956
		local fireBtnRect = Rect(bx - 30, by - 30, 60, 60) -- 957
		local intBtnRect = Rect(bx - 92, by - 6, 48, 48) -- 958
		local covBtnRect = Rect(bx - 42, by + 48, 48, 48) -- 959
		local jmpBtnRect = Rect(bx - 102, by + 56, 48, 48) -- 960
		hotspots[#hotspots + 1] = {rect = joyRect, actionIdx = 0} -- 962
		hotspots[#hotspots + 1] = {rect = aimRect, actionIdx = 2} -- 963
		hotspots[#hotspots + 1] = {rect = fireBtnRect, actionIdx = 2} -- 964
		hotspots[#hotspots + 1] = {rect = intBtnRect, actionIdx = 3} -- 965
		hotspots[#hotspots + 1] = {rect = covBtnRect, actionIdx = 1} -- 966
		hotspots[#hotspots + 1] = {rect = jmpBtnRect, actionIdx = 4} -- 967
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 969
		local sel = self.selectedActionIdx -- 970
		drawThinRing( -- 973
			uiInkDraw, -- 973
			Vec2(jx, jy), -- 973
			46, -- 973
			sel == 0 and 2.4 or 1.6, -- 973
			toColor(PALETTE.cyanCore, sel == 0 and 248 or 210) -- 973
		) -- 973
		drawThinRing( -- 974
			uiInkDraw, -- 974
			Vec2(jx, jy), -- 974
			23, -- 974
			1.4, -- 974
			toColor(PALETTE.emerald, 195) -- 974
		) -- 974
		uiInkDraw:drawDot( -- 975
			Vec2(jx + 10, jy + 6), -- 975
			11, -- 975
			toColor(PALETTE.cyanCore, 230) -- 975
		) -- 975
		drawLeaderCallout( -- 976
			uiInkDraw, -- 976
			texts, -- 976
			jx, -- 976
			jy + 48, -- 976
			jx, -- 976
			jy + 82, -- 976
			"内圈轻步 · 外圈奔跑", -- 976
			PALETTE.cyanCore, -- 976
			"Center", -- 976
			sel == 0 -- 976
		) -- 976
		fillRadialGlow( -- 979
			uiGlow, -- 979
			aimX, -- 979
			aimY, -- 979
			38, -- 979
			26, -- 979
			toColor(PALETTE.rouge, sel == 2 and 78 or 48), -- 979
			Color(182, 58, 56, 0), -- 979
			10 -- 979
		) -- 979
		drawArrowSegment( -- 980
			uiInkDraw, -- 980
			aimX - 36, -- 980
			aimY - 14, -- 980
			aimX + 38, -- 980
			aimY + 14, -- 980
			toColor(PALETTE.amberCore, 235), -- 980
			1.8 -- 980
		) -- 980
		texts:put( -- 981
			"xs", -- 981
			"拖屏瞄准 · 滑入取消圈放弃", -- 981
			aimX, -- 981
			aimY + 34, -- 981
			toColor(sel == 2 and PALETTE.textBright or PALETTE.amberCore), -- 981
			0.5, -- 981
			0.5, -- 981
			"Center", -- 981
			0.3, -- 981
			0.94, -- 981
			0.08 -- 981
		) -- 981
		uiDraw:drawDot( -- 984
			Vec2(bx, by), -- 984
			28, -- 984
			toColor(PALETTE.rougeSoft, sel == 2 and 205 or 150) -- 984
		) -- 984
		drawThinRing( -- 985
			uiInkDraw, -- 985
			Vec2(bx, by), -- 985
			28, -- 985
			sel == 2 and 2.2 or 1.5, -- 985
			toColor(PALETTE.rouge, 240) -- 985
		) -- 985
		texts:put( -- 986
			"xs", -- 986
			"射/投", -- 986
			bx, -- 986
			by, -- 986
			toColor(PALETTE.sealText), -- 986
			0.5, -- 986
			0.5, -- 986
			"Center", -- 986
			0, -- 986
			0.96, -- 986
			0.08 -- 986
		) -- 986
		uiDraw:drawDot( -- 988
			Vec2(bx - 72, by + 18), -- 988
			23, -- 988
			Color(20, 26, 38, sel == 3 and 240 or 205) -- 988
		) -- 988
		drawThinRing( -- 989
			uiInkDraw, -- 989
			Vec2(bx - 72, by + 18), -- 989
			23, -- 989
			sel == 3 and 2 or 1.4, -- 989
			toColor(PALETTE.amberCore, 225) -- 989
		) -- 989
		texts:put( -- 990
			"xs", -- 990
			"交互", -- 990
			bx - 72, -- 990
			by + 18, -- 990
			toColor(PALETTE.amberCore), -- 990
			0.5, -- 990
			0.5, -- 990
			"Center", -- 990
			0, -- 990
			0.94, -- 990
			0.08 -- 990
		) -- 990
		uiDraw:drawDot( -- 992
			Vec2(bx - 16, by + 76), -- 992
			24, -- 992
			Color(20, 26, 38, (sel == 1 or sel == 5) and 240 or 205) -- 992
		) -- 992
		drawThinRing( -- 993
			uiInkDraw, -- 993
			Vec2(bx - 16, by + 76), -- 993
			24, -- 993
			(sel == 1 or sel == 5) and 2 or 1.4, -- 993
			toColor(PALETTE.emerald, 225) -- 993
		) -- 993
		texts:put( -- 994
			"xs", -- 994
			"掩/蹲", -- 994
			bx - 16, -- 994
			by + 76, -- 994
			toColor(PALETTE.emerald), -- 994
			0.5, -- 994
			0.5, -- 994
			"Center", -- 994
			0, -- 994
			0.94, -- 994
			0.08 -- 994
		) -- 994
		uiDraw:drawDot( -- 996
			Vec2(bx - 82, by + 84), -- 996
			24, -- 996
			Color(20, 26, 38, sel == 4 and 240 or 205) -- 996
		) -- 996
		drawThinRing( -- 997
			uiInkDraw, -- 997
			Vec2(bx - 82, by + 84), -- 997
			24, -- 997
			sel == 4 and 2 or 1.4, -- 997
			toColor(PALETTE.cyan, 225) -- 997
		) -- 997
		texts:put( -- 998
			"xs", -- 998
			"滚/跳", -- 998
			bx - 82, -- 998
			by + 84, -- 998
			toColor(PALETTE.cyanCore), -- 998
			0.5, -- 998
			0.5, -- 998
			"Center", -- 998
			0, -- 998
			0.94, -- 998
			0.08 -- 998
		) -- 998
		texts:put( -- 1000
			"xs", -- 1000
			"竖屏自动切为上画面 + 下掌机台 · 推车点一次即锁柄", -- 1000
			cx, -- 1000
			left.y + 24, -- 1000
			toColor(PALETTE.textDim), -- 1000
			0.5, -- 1000
			0.5, -- 1000
			"Center", -- 1000
			0.3, -- 1000
			0.88, -- 1000
			0.08 -- 1000
		) -- 1000
	end -- 1000
	self:drawPage1ActionPreview( -- 1004
		inp, -- 1004
		uiDraw, -- 1004
		uiInkDraw, -- 1004
		uiArt, -- 1004
		uiGlow, -- 1004
		texts, -- 1004
		right, -- 1004
		mode, -- 1004
		layout, -- 1004
		onSound, -- 1004
		portrait -- 1004
	) -- 1004
end -- 745
function TutorialBookRenderer.prototype.applyPage1Hotspots(self, inp, hotspots, onSound) -- 1007
	if not inp.inside then -- 1007
		return -- 1012
	end -- 1012
	local i = 0 -- 1013
	do -- 1013
		i = 0 -- 1014
		while i < #hotspots do -- 1014
			if hotspots[i + 1].rect:containsPoint(inp.pointer) then -- 1014
				local nextIdx = hotspots[i + 1].actionIdx -- 1016
				if nextIdx ~= self.selectedActionIdx then -- 1016
					self.selectedActionIdx = nextIdx -- 1018
					if onSound ~= nil then -- 1018
						onSound("hover") -- 1019
					end -- 1019
				end -- 1019
				self.actionManual = true -- 1021
				return -- 1022
			end -- 1022
			i = i + 1 -- 1014
		end -- 1014
	end -- 1014
end -- 1007
function TutorialBookRenderer.prototype.drawPage1ActionPreview(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, box, mode, layout, onSound, portrait) -- 1027
	if portrait == nil then -- 1027
		portrait = false -- 1038
	end -- 1038
	local spec = ACTION_SPECS[self.selectedActionIdx + 1] -- 1040
	local keyStr = actionKeyTextFor(spec.id, mode, layout) -- 1041
	local cx = box.x + box.width * 0.5 -- 1042
	local topY = box.y + box.height - (portrait and 26 or 34) -- 1045
	drawFloatingKeyBadge( -- 1046
		uiInkDraw, -- 1046
		texts, -- 1046
		cx, -- 1046
		topY, -- 1046
		keyStr, -- 1046
		spec.accent, -- 1046
		1 -- 1046
	) -- 1046
	texts:put( -- 1047
		"md", -- 1047
		spec.title, -- 1047
		cx, -- 1047
		topY - (portrait and 28 or 34), -- 1047
		toColor(PALETTE.textBright), -- 1047
		0.5, -- 1047
		0.5, -- 1047
		"Center", -- 1047
		1.2, -- 1047
		0.98, -- 1047
		0.08 -- 1047
	) -- 1047
	local stagePad = 18 -- 1050
	local stX = box.x + stagePad -- 1051
	local stY = box.y + (portrait and 66 or 92) -- 1052
	local stW = box.width - stagePad * 2 -- 1053
	local stH = math.max(portrait and 132 or 150, topY - (portrait and 44 or 56) - stY) -- 1054
	uiDraw:drawRect( -- 1055
		Rect(stX, stY, stW, stH), -- 1055
		Color(10, 14, 22, 238) -- 1055
	) -- 1055
	uiInkDraw:drawRect( -- 1056
		Rect(stX, stY, stW, stH), -- 1056
		Color(0, 0, 0, 0), -- 1056
		0.9, -- 1056
		toColor(spec.accent, 140) -- 1056
	) -- 1056
	local gY = stY + 26 -- 1058
	uiInkDraw:drawSegment( -- 1059
		Vec2(stX + 10, gY), -- 1059
		Vec2(stX + stW - 10, gY), -- 1059
		1.1, -- 1059
		toColor(PALETTE.silkDim, 145) -- 1059
	) -- 1059
	local t = self.time % 2.4 / 2.4 -- 1061
	local runFrame = math.floor(self.time * 6) % 2 -- 1062
	if spec.id == "move" then -- 1062
		local walkX = stX + stW * (0.24 + 0.52 * (0.5 - 0.5 * math.cos(t * math.pi * 2))) -- 1066
		local facing = t < 0.5 and 1 or -1 -- 1067
		local depthShift = t > 0.35 and t < 0.75 and 20 or 0 -- 1068
		local scale = depthShift > 0 and 0.88 or 1 -- 1069
		uiInkDraw:drawSegment( -- 1070
			Vec2(stX + 18, gY + 22), -- 1070
			Vec2(stX + stW - 18, gY + 22), -- 1070
			0.7, -- 1070
			toColor(PALETTE.cyanDim, 110) -- 1070
		) -- 1070
		uiArt:tryPlace( -- 1071
			"soldier_run", -- 1071
			"p1_act_move", -- 1071
			walkX, -- 1071
			gY + depthShift, -- 1071
			84 * scale, -- 1071
			108 * scale, -- 1071
			{frame = runFrame, facing = facing, layer = 4} -- 1071
		) -- 1071
		if depthShift > 0 then -- 1071
			drawArrowSegment( -- 1073
				uiInkDraw, -- 1073
				walkX, -- 1073
				gY + 6, -- 1073
				walkX, -- 1073
				gY + 24, -- 1073
				toColor(PALETTE.cyanCore, 220), -- 1073
				1.6 -- 1073
			) -- 1073
		end -- 1073
	elseif spec.id == "cover" then -- 1073
		local covX = cx + 8 -- 1076
		uiArt:tryPlace( -- 1077
			"cover_stone", -- 1077
			"p1_act_cov_st", -- 1077
			covX, -- 1077
			gY, -- 1077
			54, -- 1077
			48, -- 1077
			{layer = 2} -- 1077
		) -- 1077
		uiArt:tryPlace( -- 1078
			"soldier_cover", -- 1078
			"p1_act_cov_zs", -- 1078
			covX - 38, -- 1078
			gY, -- 1078
			84, -- 1078
			104, -- 1078
			{facing = 1, layer = 4} -- 1078
		) -- 1078
		if t > 0.35 and t < 0.75 then -- 1078
			drawArrowSegment( -- 1080
				uiInkDraw, -- 1080
				stX + stW - 14, -- 1080
				gY + 34, -- 1080
				covX + 26, -- 1080
				gY + 34, -- 1080
				toColor(PALETTE.rouge, 235), -- 1080
				2 -- 1080
			) -- 1080
			fillRadialGlow( -- 1081
				uiGlow, -- 1081
				covX + 24, -- 1081
				gY + 34, -- 1081
				18, -- 1081
				18, -- 1081
				toColor(PALETTE.amberCore, 110), -- 1081
				Color(244, 234, 214, 0), -- 1081
				8 -- 1081
			) -- 1081
			uiArt:tryPlace( -- 1082
				"fe_vfx_hit_spark", -- 1082
				"p1_act_cov_sp", -- 1082
				covX + 24, -- 1082
				gY + 34, -- 1082
				24, -- 1082
				24, -- 1082
				{layer = 5} -- 1082
			) -- 1082
		end -- 1082
		uiInkDraw:drawArc( -- 1084
			Vec2(covX - 10, gY + 32), -- 1084
			24, -- 1084
			-55, -- 1084
			55, -- 1084
			2, -- 1084
			toColor(PALETTE.emerald, 235) -- 1084
		) -- 1084
	elseif spec.id == "fire" then -- 1084
		local sx = stX + stW * 0.3 -- 1086
		local ex = stX + stW * 0.76 -- 1087
		local firing = t > 0.35 and t < 0.72 -- 1088
		local enemyDown = t > 0.52 -- 1089
		uiArt:tryPlace( -- 1090
			firing and "soldier_fire" or "soldier_idle", -- 1090
			"p1_act_fire_zs", -- 1090
			sx, -- 1090
			gY, -- 1090
			90, -- 1090
			108, -- 1090
			{facing = 1, layer = 4} -- 1090
		) -- 1090
		uiArt:tryPlace( -- 1091
			enemyDown and "enemy_down" or "enemy_aim", -- 1091
			"p1_act_fire_en", -- 1091
			ex, -- 1091
			gY, -- 1091
			72, -- 1091
			100, -- 1091
			{facing = -1, layer = 3, refHeight = 63} -- 1091
		) -- 1091
		if firing then -- 1091
			uiArt:tryPlace( -- 1093
				"fe_vfx_muzzle", -- 1093
				"p1_act_fire_mz", -- 1093
				sx + 54, -- 1093
				gY + 72, -- 1093
				24, -- 1093
				16, -- 1093
				{layer = 5} -- 1093
			) -- 1093
			uiInkDraw:drawSegment( -- 1094
				Vec2(sx + 58, gY + 72), -- 1094
				Vec2(ex - 12, gY + (enemyDown and 26 or 68)), -- 1094
				2, -- 1094
				toColor(PALETTE.amberCore, 235) -- 1094
			) -- 1094
			fillRadialGlow( -- 1095
				uiGlow, -- 1095
				sx + 56, -- 1095
				gY + 72, -- 1095
				18, -- 1095
				14, -- 1095
				toColor(PALETTE.amberCore, 95), -- 1095
				Color(244, 234, 214, 0), -- 1095
				8 -- 1095
			) -- 1095
		end -- 1095
	elseif spec.id == "interact" then -- 1095
		local pushPhase = t < 0.5 -- 1098
		if pushPhase then -- 1098
			local shift = t / 0.5 * 44 -- 1100
			uiArt:tryPlace( -- 1101
				"prop_cart", -- 1101
				"p1_act_int_cart", -- 1101
				stX + stW * 0.44 + shift, -- 1101
				gY, -- 1101
				64, -- 1101
				46, -- 1101
				{layer = 3} -- 1101
			) -- 1101
			uiArt:tryPlace( -- 1102
				"soldier_push", -- 1102
				"p1_act_int_zs", -- 1102
				stX + stW * 0.25 + shift, -- 1102
				gY, -- 1102
				84, -- 1102
				104, -- 1102
				{frame = runFrame, facing = 1, layer = 4} -- 1102
			) -- 1102
		else -- 1102
			local sub = (t - 0.5) / 0.5 -- 1104
			uiArt:tryPlace( -- 1105
				"soldier_knock", -- 1105
				"p1_act_int_kn", -- 1105
				cx - 28, -- 1105
				gY, -- 1105
				82, -- 1105
				104, -- 1105
				{ -- 1105
					frame = math.floor(sub * 4) % 2, -- 1105
					facing = 1, -- 1105
					layer = 4 -- 1105
				} -- 1105
			) -- 1105
			uiArt:tryPlace( -- 1106
				sub > 0.6 and "child_idle" or "child_fear", -- 1106
				"p1_act_int_xm", -- 1106
				cx + 28, -- 1106
				gY, -- 1106
				56, -- 1106
				78, -- 1106
				{facing = -1, layer = 4} -- 1106
			) -- 1106
			if sub > 0.6 then -- 1106
				drawCheckMark( -- 1108
					uiInkDraw, -- 1108
					cx + 28, -- 1108
					gY + 90, -- 1108
					7, -- 1108
					toColor(PALETTE.emerald, 240) -- 1108
				) -- 1108
			end -- 1108
		end -- 1108
	elseif spec.id == "jump" then -- 1108
		local dash = t < 0.6 and t / 0.6 or 1 -- 1112
		local px = stX + stW * (0.24 + 0.48 * dash) -- 1113
		local rolling = t > 0.12 and t < 0.58 -- 1114
		uiArt:tryPlace( -- 1115
			rolling and "soldier_roll" or "soldier_idle", -- 1115
			"p1_act_jmp_zs", -- 1115
			px, -- 1115
			gY, -- 1115
			86, -- 1115
			104, -- 1115
			{facing = 1, layer = 4} -- 1115
		) -- 1115
		if rolling then -- 1115
			uiInkDraw:drawSegment( -- 1117
				Vec2(stX + 18, gY + 64), -- 1117
				Vec2(stX + stW - 18, gY + 64), -- 1117
				1.6, -- 1117
				toColor(PALETTE.rouge, 210) -- 1117
			) -- 1117
		end -- 1117
	else -- 1117
		uiArt:tryPlace( -- 1121
			"prop_table", -- 1121
			"p1_act_crc_tb", -- 1121
			cx, -- 1121
			gY, -- 1121
			106, -- 1121
			62, -- 1121
			{layer = 2} -- 1121
		) -- 1121
		local px = stX + stW * (0.16 + 0.68 * t) -- 1122
		local under = px > cx - 64 and px < cx + 64 -- 1123
		uiArt:tryPlace( -- 1124
			under and "child_crouch" or "child_run", -- 1124
			"p1_act_crc_xm", -- 1124
			px, -- 1124
			gY, -- 1124
			64, -- 1124
			78, -- 1124
			{frame = runFrame, facing = 1, layer = 4} -- 1124
		) -- 1124
		drawThinRing( -- 1125
			uiInkDraw, -- 1125
			Vec2(px, gY + 8), -- 1125
			under and 15 or 25, -- 1125
			1.5, -- 1125
			toColor(PALETTE.emerald, 205) -- 1125
		) -- 1125
	end -- 1125
	texts:put( -- 1129
		"sm", -- 1129
		spec.shortNote, -- 1129
		cx, -- 1129
		box.y + (portrait and 48 or 62), -- 1129
		toColor(PALETTE.amberCore), -- 1129
		0.5, -- 1129
		0.5, -- 1129
		"Center", -- 1129
		0.6, -- 1129
		0.96, -- 1129
		0.08 -- 1129
	) -- 1129
	local dotGap = 24 -- 1132
	local dotStartX = cx - (#ACTION_SPECS - 1) * dotGap * 0.5 -- 1133
	local dotY = box.y + (portrait and 22 or 26) -- 1134
	local di = 0 -- 1135
	do -- 1135
		di = 0 -- 1136
		while di < #ACTION_SPECS do -- 1136
			local dx = dotStartX + di * dotGap -- 1137
			local dBox = Rect(dx - 10, dotY - 10, 20, 20) -- 1138
			local dHit = inp.inside and dBox:containsPoint(inp.pointer) -- 1139
			if inp.click and dHit then -- 1139
				self.selectedActionIdx = di -- 1141
				self.actionManual = true -- 1142
				if onSound ~= nil then -- 1142
					onSound("hover") -- 1143
				end -- 1143
			end -- 1143
			local active = di == self.selectedActionIdx -- 1145
			local col = ACTION_SPECS[di + 1].accent -- 1146
			if active then -- 1146
				uiInkDraw:drawDot( -- 1148
					Vec2(dx, dotY), -- 1148
					5.5, -- 1148
					toColor(col, 245) -- 1148
				) -- 1148
			else -- 1148
				drawThinRing( -- 1150
					uiInkDraw, -- 1150
					Vec2(dx, dotY), -- 1150
					4.2, -- 1150
					1.4, -- 1150
					toColor(dHit and PALETTE.textBright or PALETTE.silkDim, 195) -- 1150
				) -- 1150
			end -- 1150
			di = di + 1 -- 1136
		end -- 1136
	end -- 1136
end -- 1027
function TutorialBookRenderer.prototype.drawPage2Basics(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, portrait) -- 1156
	if portrait == nil then -- 1156
		portrait = false -- 1164
	end -- 1164
	local gap = 16 -- 1166
	local topH = math.floor(stage.height * (portrait and 0.58 or 0.64) + 0.5) -- 1167
	local botH = stage.height - topH - gap -- 1168
	local topRect = Rect(stage.x, stage.y + botH + gap, stage.width, topH) -- 1169
	uiDraw:drawRect( -- 1172
		topRect, -- 1172
		Color(13, 17, 26, 232) -- 1172
	) -- 1172
	drawFiligreeCorners( -- 1173
		uiInkDraw, -- 1173
		uiArt, -- 1173
		"tut_p2_top", -- 1173
		topRect.x, -- 1173
		topRect.y, -- 1173
		topRect.width, -- 1173
		topRect.height, -- 1173
		PALETTE.cyanDim, -- 1173
		0.7, -- 1173
		24, -- 1173
		true, -- 1173
		2 -- 1173
	) -- 1173
	local depthKey = mode == "kbm" and "W / S" or "左摇杆上下" -- 1175
	texts:put( -- 1176
		"md", -- 1176
		("遇障挡路 · 按 [" .. depthKey) .. "] 往里侧绕过", -- 1176
		topRect.x + 26, -- 1176
		topRect.y + topRect.height - 28, -- 1176
		toColor(PALETTE.textBright), -- 1176
		0, -- 1176
		0.5, -- 1176
		"Left", -- 1176
		1.2, -- 1176
		0.98, -- 1176
		0.08 -- 1176
	) -- 1176
	local roadBot = topRect.y + 26 -- 1179
	local roadH = math.min(186, topRect.height - 96) -- 1180
	local roadTop = roadBot + roadH -- 1181
	local inset = math.min(82, topRect.width * 0.08) -- 1182
	local rL = topRect.x + 36 -- 1183
	local rR = topRect.x + topRect.width - 36 -- 1184
	uiDraw:drawPolygon( -- 1186
		{ -- 1186
			Vec2(rL, roadBot), -- 1187
			Vec2(rR, roadBot), -- 1188
			Vec2(rR - inset, roadTop), -- 1189
			Vec2(rL + inset, roadTop) -- 1190
		}, -- 1190
		Color(22, 26, 36, 220), -- 1191
		1, -- 1191
		toColor(PALETTE.silkDim, 120) -- 1191
	) -- 1191
	local yMidLine = roadBot + roadH * 0.36 -- 1193
	local yFarLine = roadBot + roadH * 0.68 -- 1194
	uiInkDraw:drawSegment( -- 1195
		Vec2(rL + inset * 0.36, yMidLine), -- 1195
		Vec2(rR - inset * 0.36, yMidLine), -- 1195
		0.85, -- 1195
		toColor(PALETTE.silkDim, 110) -- 1195
	) -- 1195
	uiInkDraw:drawSegment( -- 1196
		Vec2(rL + inset * 0.68, yFarLine), -- 1196
		Vec2(rR - inset * 0.68, yFarLine), -- 1196
		0.85, -- 1196
		toColor(PALETTE.cyanDim, 130) -- 1196
	) -- 1196
	texts:put( -- 1199
		"xs", -- 1199
		"里侧", -- 1199
		rL + inset * 0.82 + 12, -- 1199
		(yFarLine + roadTop) * 0.5, -- 1199
		toColor(PALETTE.amberCore), -- 1199
		0, -- 1199
		0.5, -- 1199
		"Left", -- 1199
		0.4, -- 1199
		0.94, -- 1199
		0.08 -- 1199
	) -- 1199
	texts:put( -- 1200
		"xs", -- 1200
		"主路", -- 1200
		rL + inset * 0.52 + 12, -- 1200
		(yMidLine + yFarLine) * 0.5, -- 1200
		toColor(PALETTE.textMid), -- 1200
		0, -- 1200
		0.5, -- 1200
		"Left", -- 1200
		0.4, -- 1200
		0.86, -- 1200
		0.08 -- 1200
	) -- 1200
	texts:put( -- 1201
		"xs", -- 1201
		"外侧", -- 1201
		rL + inset * 0.18 + 12, -- 1201
		(roadBot + yMidLine) * 0.5, -- 1201
		toColor(PALETTE.textDim), -- 1201
		0, -- 1201
		0.5, -- 1201
		"Left", -- 1201
		0.4, -- 1201
		0.8, -- 1201
		0.08 -- 1201
	) -- 1201
	local laneMidY = (yMidLine + yFarLine) * 0.5 - 6 -- 1204
	local laneFarY = (yFarLine + roadTop) * 0.5 - 4 -- 1205
	local barX = topRect.x + topRect.width * 0.47 -- 1206
	local goalX = topRect.x + topRect.width * 0.74 -- 1207
	uiArt:tryPlace( -- 1209
		"cover_wood", -- 1209
		"tut_p2_bar", -- 1209
		barX, -- 1209
		laneMidY, -- 1209
		74, -- 1209
		56, -- 1209
		{layer = 4} -- 1209
	) -- 1209
	local pulse = 0.72 + 0.28 * math.sin(self.time * 4.2) -- 1211
	fillRadialGlow( -- 1212
		uiGlow, -- 1212
		goalX, -- 1212
		laneFarY + 26, -- 1212
		30 * pulse, -- 1212
		24 * pulse, -- 1212
		toColor(PALETTE.amberCore, 72), -- 1212
		Color(244, 234, 214, 0), -- 1212
		10 -- 1212
	) -- 1212
	drawThinRing( -- 1213
		uiInkDraw, -- 1213
		Vec2(goalX, laneFarY + 4), -- 1213
		21, -- 1213
		1.8, -- 1213
		toColor(PALETTE.amberCore, 220) -- 1213
	) -- 1213
	drawDiamond( -- 1214
		uiInkDraw, -- 1214
		goalX, -- 1214
		laneFarY + 42, -- 1214
		10, -- 1214
		10, -- 1214
		Color(14, 18, 26, 225), -- 1214
		1.4, -- 1214
		toColor(PALETTE.amberCore, 248) -- 1214
	) -- 1214
	drawDiamond( -- 1215
		uiInkDraw, -- 1215
		goalX, -- 1215
		laneFarY + 42, -- 1215
		4.5, -- 1215
		4.5, -- 1215
		toColor(PALETTE.amberCore, 250) -- 1215
	) -- 1215
	local startX = topRect.x + topRect.width * 0.22 -- 1218
	local turnX = barX - 96 -- 1219
	uiInkDraw:drawSegment( -- 1220
		Vec2(startX, laneMidY + 6), -- 1220
		Vec2(turnX, laneMidY + 6), -- 1220
		1.2, -- 1220
		toColor(PALETTE.cyanDim, 130) -- 1220
	) -- 1220
	uiInkDraw:drawSegment( -- 1221
		Vec2(turnX, laneMidY + 6), -- 1221
		Vec2(turnX + 36, laneFarY + 6), -- 1221
		1.4, -- 1221
		toColor(PALETTE.cyan, 185) -- 1221
	) -- 1221
	drawArrowSegment( -- 1222
		uiInkDraw, -- 1222
		turnX + 36, -- 1222
		laneFarY + 6, -- 1222
		goalX - 24, -- 1222
		laneFarY + 6, -- 1222
		toColor(PALETTE.cyan, 195), -- 1222
		1.4 -- 1222
	) -- 1222
	local p = self.time % 4.2 / 4.2 -- 1225
	local runFrame = math.floor(self.time * 7) % 2 -- 1226
	local zx = startX -- 1227
	local zy = laneMidY -- 1228
	local zScale = 1 -- 1229
	local moving = true -- 1230
	local showUpKey = false -- 1231
	local reached = false -- 1232
	if p < 0.24 then -- 1232
		local k = p / 0.24 -- 1235
		zx = startX + (turnX - startX) * k -- 1236
		zy = laneMidY -- 1237
	elseif p < 0.42 then -- 1237
		local k = (p - 0.24) / 0.18 -- 1239
		zx = turnX + 36 * k -- 1240
		zy = laneMidY + (laneFarY - laneMidY) * k -- 1241
		zScale = 1 - 0.14 * k -- 1242
		showUpKey = true -- 1243
	elseif p < 0.78 then -- 1243
		local k = (p - 0.42) / 0.36 -- 1245
		zx = turnX + 36 + (goalX - (turnX + 36)) * k -- 1246
		zy = laneFarY -- 1247
		zScale = 0.86 -- 1248
	else -- 1248
		zx = goalX -- 1250
		zy = laneFarY -- 1251
		zScale = 0.86 -- 1252
		moving = false -- 1253
		reached = true -- 1254
	end -- 1254
	local zsLayer = zy > laneMidY + 10 and 3 or 5 -- 1258
	uiArt:tryPlace( -- 1259
		moving and "soldier_run" or "soldier_idle", -- 1259
		"tut_p2_hero", -- 1259
		zx, -- 1259
		zy, -- 1259
		86 * zScale, -- 1259
		108 * zScale, -- 1259
		{frame = runFrame, facing = 1, layer = zsLayer} -- 1259
	) -- 1259
	if showUpKey then -- 1259
		drawFloatingKeyBadge( -- 1262
			uiInkDraw, -- 1262
			texts, -- 1262
			zx, -- 1262
			zy + 114 * zScale, -- 1262
			mode == "kbm" and "按 W 切里侧" or "上推切里侧", -- 1262
			PALETTE.cyanCore, -- 1262
			1 -- 1262
		) -- 1262
	end -- 1262
	if reached then -- 1262
		drawVerdictBadge( -- 1265
			uiDraw, -- 1265
			uiInkDraw, -- 1265
			texts, -- 1265
			goalX - 50, -- 1265
			laneFarY + 88, -- 1265
			100, -- 1265
			26, -- 1265
			true, -- 1265
			"绕过抵达" -- 1265
		) -- 1265
	end -- 1265
	local cardGap = 16 -- 1269
	local cardW = (stage.width - cardGap * 2) / 3 -- 1270
	local by = stage.y -- 1271
	if portrait then -- 1271
		local rowGap = 10 -- 1273
		local rowH = math.floor((botH - rowGap * 2) / 3) -- 1274
		local rowW = stage.width -- 1275
		local bi = 0 -- 1276
		do -- 1276
			bi = 0 -- 1277
			while bi < 3 do -- 1277
				local ry = stage.y + (2 - bi) * (rowH + rowGap) -- 1278
				local rowBox = Rect(stage.x, ry, rowW, rowH) -- 1279
				uiDraw:drawRect( -- 1280
					rowBox, -- 1280
					Color(14, 18, 28, 224) -- 1280
				) -- 1280
				uiInkDraw:drawRect( -- 1281
					rowBox, -- 1281
					Color(0, 0, 0, 0), -- 1281
					0.9, -- 1281
					toColor(bi == 0 and PALETTE.cyanDim or (bi == 1 and PALETTE.amberDim or PALETTE.cyanDim), 158) -- 1281
				) -- 1281
				local icy = ry + rowH * 0.46 -- 1282
				if bi == 0 then -- 1282
					local roleFlip = math.floor(self.time / 2.2) % 2 == 0 -- 1284
					uiArt:tryPlace( -- 1285
						"soldier_idle", -- 1285
						"tut_p2_zs_mini_p", -- 1285
						stage.x + 40, -- 1285
						icy - 6, -- 1285
						46, -- 1285
						64, -- 1285
						{opacity = roleFlip and 1 or 0.42, layer = 4} -- 1285
					) -- 1285
					uiArt:tryPlace( -- 1286
						"child_idle", -- 1286
						"tut_p2_xm_mini_p", -- 1286
						stage.x + 82, -- 1286
						icy - 6, -- 1286
						34, -- 1286
						48, -- 1286
						{opacity = roleFlip and 0.42 or 1, layer = 4} -- 1286
					) -- 1286
					texts:put( -- 1287
						"sm", -- 1287
						roleFlip and "当前控周戍" or "当前控小满", -- 1287
						stage.x + 118, -- 1287
						icy + 12, -- 1287
						toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore), -- 1287
						0, -- 1287
						0.5, -- 1287
						"Left", -- 1287
						0.6, -- 1287
						0.98, -- 1287
						0.08 -- 1287
					) -- 1287
					texts:put( -- 1288
						"xs", -- 1288
						"顶栏印章标当前主角", -- 1288
						stage.x + 118, -- 1288
						icy - 12, -- 1288
						toColor(PALETTE.textMid), -- 1288
						0, -- 1288
						0.5, -- 1288
						"Left", -- 1288
						0.3, -- 1288
						0.9, -- 1288
						0.08 -- 1288
					) -- 1288
				elseif bi == 1 then -- 1288
					local m2x = stage.x + 52 -- 1290
					fillRadialGlow( -- 1291
						uiGlow, -- 1291
						m2x, -- 1291
						icy, -- 1291
						24 * pulse, -- 1291
						24 * pulse, -- 1291
						toColor(PALETTE.amberCore, 65), -- 1291
						Color(244, 234, 214, 0), -- 1291
						10 -- 1291
					) -- 1291
					drawDiamond( -- 1292
						uiInkDraw, -- 1292
						m2x, -- 1292
						icy, -- 1292
						11, -- 1292
						11, -- 1292
						Color(14, 18, 26, 225), -- 1292
						1.4, -- 1292
						toColor(PALETTE.amberCore, 245) -- 1292
					) -- 1292
					drawDiamond( -- 1293
						uiInkDraw, -- 1293
						m2x, -- 1293
						icy, -- 1293
						4.5, -- 1293
						4.5, -- 1293
						toColor(PALETTE.amberCore, 250) -- 1293
					) -- 1293
					texts:put( -- 1294
						"sm", -- 1294
						"画面内 · 青铜菱标", -- 1294
						stage.x + 88, -- 1294
						icy + 12, -- 1294
						toColor(PALETTE.amberCore), -- 1294
						0, -- 1294
						0.5, -- 1294
						"Left", -- 1294
						0.6, -- 1294
						0.98, -- 1294
						0.08 -- 1294
					) -- 1294
					texts:put( -- 1295
						"xs", -- 1295
						"走到发光处即可交互", -- 1295
						stage.x + 88, -- 1295
						icy - 12, -- 1295
						toColor(PALETTE.textMid), -- 1295
						0, -- 1295
						0.5, -- 1295
						"Left", -- 1295
						0.3, -- 1295
						0.9, -- 1295
						0.08 -- 1295
					) -- 1295
				else -- 1295
					local m3x = stage.x + 46 -- 1297
					local nudge = math.sin(self.time * 4.5) * 4 -- 1298
					drawDiamond( -- 1299
						uiInkDraw, -- 1299
						m3x - 8, -- 1299
						icy, -- 1299
						10, -- 1299
						10, -- 1299
						Color(14, 18, 26, 225), -- 1299
						1.3, -- 1299
						toColor(PALETTE.cyanCore, 235) -- 1299
					) -- 1299
					drawArrowSegment( -- 1300
						uiInkDraw, -- 1300
						m3x + 6, -- 1300
						icy, -- 1300
						m3x + 30 + nudge, -- 1300
						icy, -- 1300
						toColor(PALETTE.cyanCore, 245), -- 1300
						2 -- 1300
					) -- 1300
					texts:put( -- 1301
						"sm", -- 1301
						"画面外 · 约 12 步", -- 1301
						stage.x + 88, -- 1301
						icy + 12, -- 1301
						toColor(PALETTE.cyanCore), -- 1301
						0, -- 1301
						0.5, -- 1301
						"Left", -- 1301
						0.6, -- 1301
						0.98, -- 1301
						0.08 -- 1301
					) -- 1301
					texts:put( -- 1302
						"xs", -- 1302
						"暂歇可随时开关辅助", -- 1302
						stage.x + 88, -- 1302
						icy - 12, -- 1302
						toColor(PALETTE.textMid), -- 1302
						0, -- 1302
						0.5, -- 1302
						"Left", -- 1302
						0.3, -- 1302
						0.88, -- 1302
						0.08 -- 1302
					) -- 1302
				end -- 1302
				bi = bi + 1 -- 1277
			end -- 1277
		end -- 1277
		return -- 1305
	end -- 1305
	local c1 = Rect(stage.x, by, cardW, botH) -- 1309
	uiDraw:drawRect( -- 1310
		c1, -- 1310
		Color(14, 18, 28, 224) -- 1310
	) -- 1310
	uiInkDraw:drawRect( -- 1311
		c1, -- 1311
		Color(0, 0, 0, 0), -- 1311
		0.9, -- 1311
		toColor(PALETTE.cyanDim, 155) -- 1311
	) -- 1311
	local roleFlip = math.floor(self.time / 2.2) % 2 == 0 -- 1312
	uiArt:tryPlace( -- 1313
		"soldier_idle", -- 1313
		"tut_p2_zs_mini", -- 1313
		c1.x + 48, -- 1313
		c1.y + 24, -- 1313
		52, -- 1313
		74, -- 1313
		{opacity = roleFlip and 1 or 0.45, layer = 4} -- 1313
	) -- 1313
	uiArt:tryPlace( -- 1314
		"child_idle", -- 1314
		"tut_p2_xm_mini", -- 1314
		c1.x + 98, -- 1314
		c1.y + 24, -- 1314
		42, -- 1314
		60, -- 1314
		{opacity = roleFlip and 0.45 or 1, layer = 4} -- 1314
	) -- 1314
	local sealX = c1.x + 144 -- 1316
	local sealY = c1.y + botH - 44 -- 1317
	uiDraw:drawRect( -- 1318
		Rect(sealX, sealY - 13, 26, 26), -- 1318
		toColor(roleFlip and PALETTE.cyanDim or PALETTE.amberDim, 185) -- 1318
	) -- 1318
	uiInkDraw:drawRect( -- 1319
		Rect(sealX, sealY - 13, 26, 26), -- 1319
		Color(0, 0, 0, 0), -- 1319
		1.1, -- 1319
		toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore, 240) -- 1319
	) -- 1319
	texts:put( -- 1320
		"xs", -- 1320
		roleFlip and "戍" or "满", -- 1320
		sealX + 13, -- 1320
		sealY, -- 1320
		toColor(PALETTE.textBright), -- 1320
		0.5, -- 1320
		0.5, -- 1320
		"Center", -- 1320
		0, -- 1320
		1, -- 1320
		0.08 -- 1320
	) -- 1320
	texts:put( -- 1321
		"sm", -- 1321
		roleFlip and "当前控周戍" or "当前控小满", -- 1321
		sealX + 36, -- 1321
		sealY, -- 1321
		toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore), -- 1321
		0, -- 1321
		0.5, -- 1321
		"Left", -- 1321
		0.6, -- 1321
		0.98, -- 1321
		0.08 -- 1321
	) -- 1321
	texts:put( -- 1322
		"xs", -- 1322
		"顶栏印章标当前主角", -- 1322
		sealX, -- 1322
		c1.y + 42, -- 1322
		toColor(PALETTE.textMid), -- 1322
		0, -- 1322
		0.5, -- 1322
		"Left", -- 1322
		0.3, -- 1322
		0.9, -- 1322
		0.08 -- 1322
	) -- 1322
	local c2 = Rect(stage.x + cardW + cardGap, by, cardW, botH) -- 1325
	uiDraw:drawRect( -- 1326
		c2, -- 1326
		Color(14, 18, 28, 224) -- 1326
	) -- 1326
	uiInkDraw:drawRect( -- 1327
		c2, -- 1327
		Color(0, 0, 0, 0), -- 1327
		0.9, -- 1327
		toColor(PALETTE.amberDim, 160) -- 1327
	) -- 1327
	local m2x = c2.x + 54 -- 1328
	local m2y = c2.y + botH * 0.54 -- 1329
	fillRadialGlow( -- 1330
		uiGlow, -- 1330
		m2x, -- 1330
		m2y, -- 1330
		24 * pulse, -- 1330
		24 * pulse, -- 1330
		toColor(PALETTE.amberCore, 65), -- 1330
		Color(244, 234, 214, 0), -- 1330
		10 -- 1330
	) -- 1330
	drawDiamond( -- 1331
		uiInkDraw, -- 1331
		m2x, -- 1331
		m2y, -- 1331
		12, -- 1331
		12, -- 1331
		Color(14, 18, 26, 225), -- 1331
		1.4, -- 1331
		toColor(PALETTE.amberCore, 245) -- 1331
	) -- 1331
	drawDiamond( -- 1332
		uiInkDraw, -- 1332
		m2x, -- 1332
		m2y, -- 1332
		5, -- 1332
		5, -- 1332
		toColor(PALETTE.amberCore, 250) -- 1332
	) -- 1332
	texts:put( -- 1333
		"sm", -- 1333
		"画面内 · 青铜菱标", -- 1333
		c2.x + 96, -- 1333
		c2.y + botH - 44, -- 1333
		toColor(PALETTE.amberCore), -- 1333
		0, -- 1333
		0.5, -- 1333
		"Left", -- 1333
		0.6, -- 1333
		0.98, -- 1333
		0.08 -- 1333
	) -- 1333
	texts:put( -- 1334
		"xs", -- 1334
		"走到发光处即可交互", -- 1334
		c2.x + 96, -- 1334
		c2.y + 42, -- 1334
		toColor(PALETTE.textMid), -- 1334
		0, -- 1334
		0.5, -- 1334
		"Left", -- 1334
		0.3, -- 1334
		0.9, -- 1334
		0.08 -- 1334
	) -- 1334
	local c3 = Rect(stage.x + (cardW + cardGap) * 2, by, cardW, botH) -- 1337
	uiDraw:drawRect( -- 1338
		c3, -- 1338
		Color(14, 18, 28, 224) -- 1338
	) -- 1338
	uiInkDraw:drawRect( -- 1339
		c3, -- 1339
		Color(0, 0, 0, 0), -- 1339
		0.9, -- 1339
		toColor(PALETTE.cyanDim, 160) -- 1339
	) -- 1339
	local m3x = c3.x + 48 -- 1340
	local m3y = c3.y + botH * 0.54 -- 1341
	local nudge = math.sin(self.time * 4.5) * 4 -- 1342
	drawDiamond( -- 1343
		uiInkDraw, -- 1343
		m3x - 8, -- 1343
		m3y, -- 1343
		11, -- 1343
		11, -- 1343
		Color(14, 18, 26, 225), -- 1343
		1.3, -- 1343
		toColor(PALETTE.cyanCore, 235) -- 1343
	) -- 1343
	drawArrowSegment( -- 1344
		uiInkDraw, -- 1344
		m3x + 6, -- 1344
		m3y, -- 1344
		m3x + 30 + nudge, -- 1344
		m3y, -- 1344
		toColor(PALETTE.cyanCore, 245), -- 1344
		2 -- 1344
	) -- 1344
	texts:put( -- 1345
		"sm", -- 1345
		"画面外 · 约 12 步", -- 1345
		c3.x + 96, -- 1345
		c3.y + botH - 44, -- 1345
		toColor(PALETTE.cyanCore), -- 1345
		0, -- 1345
		0.5, -- 1345
		"Left", -- 1345
		0.6, -- 1345
		0.98, -- 1345
		0.08 -- 1345
	) -- 1345
	texts:put( -- 1346
		"xs", -- 1346
		"暂歇可随时开关辅助", -- 1346
		c3.x + 96, -- 1346
		c3.y + 42, -- 1346
		toColor(PALETTE.textMid), -- 1346
		0, -- 1346
		0.5, -- 1346
		"Left", -- 1346
		0.3, -- 1346
		0.88, -- 1346
		0.08 -- 1346
	) -- 1346
end -- 1156
function TutorialBookRenderer.prototype.drawPage3Combat(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout, portrait) -- 1350
	if portrait == nil then -- 1350
		portrait = false -- 1359
	end -- 1359
	local target = getActiveTarget() -- 1361
	local coverKey = target:keyTagFor("cover", mode, layout) -- 1362
	local fireKey = target:keyTagFor("fire", mode, layout) -- 1363
	local jumpKey = target:keyTagFor("jump", mode, layout) -- 1364
	local interKey = target:keyTagFor("interact", mode, layout) -- 1365
	local gap = portrait and 14 or 18 -- 1367
	local left -- 1368
	local rTop -- 1369
	local rBot -- 1370
	if portrait then -- 1370
		local topH = math.floor(stage.height * 0.46 + 0.5) -- 1373
		local rest = stage.height - topH - gap * 2 -- 1374
		local midH = math.floor(rest * 0.5) -- 1375
		left = Rect(stage.x, stage.y + stage.height - topH, stage.width, topH) -- 1376
		rTop = Rect(stage.x, stage.y + stage.height - topH - gap - midH, stage.width, midH) -- 1377
		rBot = Rect(stage.x, stage.y, stage.width, midH) -- 1378
	else -- 1378
		local leftW = math.floor(stage.width * 0.53 + 0.5) -- 1380
		local rightW = stage.width - leftW - gap -- 1381
		left = Rect(stage.x, stage.y, leftW, stage.height) -- 1382
		local halfH = math.floor((stage.height - gap) * 0.5) -- 1383
		rTop = Rect(stage.x + leftW + gap, stage.y + halfH + gap, rightW, stage.height - halfH - gap) -- 1384
		rBot = Rect(stage.x + leftW + gap, stage.y, rightW, halfH) -- 1385
	end -- 1385
	uiDraw:drawRect( -- 1389
		left, -- 1389
		Color(13, 17, 26, 232) -- 1389
	) -- 1389
	drawFiligreeCorners( -- 1390
		uiInkDraw, -- 1390
		uiArt, -- 1390
		"tut_p3_l", -- 1390
		left.x, -- 1390
		left.y, -- 1390
		left.width, -- 1390
		left.height, -- 1390
		PALETTE.cyanDim, -- 1390
		0.72, -- 1390
		22, -- 1390
		true, -- 1390
		2 -- 1390
	) -- 1390
	texts:put( -- 1391
		"md", -- 1391
		"红线亮起 · 背靠掩体挡枪", -- 1391
		left.x + 22, -- 1391
		left.y + left.height - 26, -- 1391
		toColor(PALETTE.textBright), -- 1391
		0, -- 1391
		0.5, -- 1391
		"Left", -- 1391
		1, -- 1391
		0.98, -- 1391
		0.08 -- 1391
	) -- 1391
	local cyc = self.time % 3.4 / 3.4 -- 1393
	local aiming = cyc < 0.48 -- 1394
	local firing = cyc >= 0.48 and cyc < 0.66 -- 1395
	local hitPhase = cyc >= 0.54 -- 1396
	local pad = 20 -- 1398
	local innerW = left.width - pad * 2 -- 1399
	local sceneH = math.floor((left.height - 102) * 0.5) -- 1400
	local topSceneY = left.y + 46 + sceneH + 12 -- 1401
	local botSceneY = left.y + 46 -- 1402
	uiDraw:drawRect( -- 1405
		Rect(left.x + pad, topSceneY, innerW, sceneH), -- 1405
		Color(12, 22, 22, 220) -- 1405
	) -- 1405
	uiInkDraw:drawRect( -- 1406
		Rect(left.x + pad, topSceneY, innerW, sceneH), -- 1406
		Color(0, 0, 0, 0), -- 1406
		1, -- 1406
		toColor(PALETTE.emeraldDim, 180) -- 1406
	) -- 1406
	local gTop = topSceneY + 18 -- 1407
	uiInkDraw:drawSegment( -- 1408
		Vec2(left.x + pad + 10, gTop), -- 1408
		Vec2(left.x + pad + innerW - 10, gTop), -- 1408
		1, -- 1408
		toColor(PALETTE.silkDim, 130) -- 1408
	) -- 1408
	local covX1 = left.x + pad + innerW * 0.46 -- 1410
	local enX1 = left.x + pad + innerW * 0.84 -- 1411
	local zsX1 = covX1 - 44 -- 1412
	uiArt:tryPlace( -- 1413
		"cover_stone", -- 1413
		"tut_p3_cov1", -- 1413
		covX1, -- 1413
		gTop, -- 1413
		56, -- 1413
		52, -- 1413
		{layer = 3} -- 1413
	) -- 1413
	uiArt:tryPlace( -- 1414
		"soldier_cover", -- 1414
		"tut_p3_zs1", -- 1414
		zsX1, -- 1414
		gTop, -- 1414
		82, -- 1414
		102, -- 1414
		{facing = 1, layer = 4} -- 1414
	) -- 1414
	uiArt:tryPlace( -- 1415
		"enemy_aim", -- 1415
		"tut_p3_en1", -- 1415
		enX1, -- 1415
		gTop, -- 1415
		74, -- 1415
		98, -- 1415
		{facing = -1, layer = 3} -- 1415
	) -- 1415
	if aiming then -- 1415
		uiInkDraw:drawSegment( -- 1418
			Vec2(enX1 - 32, gTop + 70), -- 1418
			Vec2(covX1 + 26, gTop + 38), -- 1418
			1.5, -- 1418
			toColor(PALETTE.rouge, 215) -- 1418
		) -- 1418
	elseif firing then -- 1418
		uiArt:tryPlace( -- 1420
			"fe_vfx_muzzle", -- 1420
			"tut_p3_mz1", -- 1420
			enX1 - 36, -- 1420
			gTop + 70, -- 1420
			26, -- 1420
			18, -- 1420
			{facing = -1, layer = 5} -- 1420
		) -- 1420
		uiInkDraw:drawSegment( -- 1421
			Vec2(enX1 - 34, gTop + 70), -- 1421
			Vec2(covX1 + 26, gTop + 38), -- 1421
			2.4, -- 1421
			toColor(PALETTE.amberCore, 245) -- 1421
		) -- 1421
		uiArt:tryPlace( -- 1422
			"fe_vfx_hit_spark", -- 1422
			"tut_p3_sp1", -- 1422
			covX1 + 24, -- 1422
			gTop + 38, -- 1422
			28, -- 1422
			28, -- 1422
			{layer = 5} -- 1422
		) -- 1422
		fillRadialGlow( -- 1423
			uiGlow, -- 1423
			covX1 + 24, -- 1423
			gTop + 38, -- 1423
			22, -- 1423
			22, -- 1423
			toColor(PALETTE.amberCore, 120), -- 1423
			Color(244, 234, 214, 0), -- 1423
			8 -- 1423
		) -- 1423
	end -- 1423
	uiInkDraw:drawArc( -- 1425
		Vec2(covX1 - 12, gTop + 36), -- 1425
		24, -- 1425
		-55, -- 1425
		55, -- 1425
		2.2, -- 1425
		toColor(PALETTE.emerald, hitPhase and 250 or 175) -- 1425
	) -- 1425
	drawFloatingKeyBadge( -- 1426
		uiInkDraw, -- 1426
		texts, -- 1426
		zsX1, -- 1426
		gTop + 106, -- 1426
		coverKey, -- 1426
		PALETTE.emerald, -- 1426
		aiming and 1 or 0.4 -- 1426
	) -- 1426
	drawVerdictBadge( -- 1427
		uiDraw, -- 1427
		uiInkDraw, -- 1427
		texts, -- 1427
		left.x + pad + 10, -- 1427
		topSceneY + sceneH - 34, -- 1427
		118, -- 1427
		26, -- 1427
		true, -- 1427
		"背面挡住", -- 1427
		hitPhase and 1 or 0.78 -- 1427
	) -- 1427
	uiDraw:drawRect( -- 1430
		Rect(left.x + pad, botSceneY, innerW, sceneH), -- 1430
		Color(24, 14, 18, 220) -- 1430
	) -- 1430
	uiInkDraw:drawRect( -- 1431
		Rect(left.x + pad, botSceneY, innerW, sceneH), -- 1431
		Color(0, 0, 0, 0), -- 1431
		1, -- 1431
		toColor(PALETTE.rougeSoft, 185) -- 1431
	) -- 1431
	local gBot = botSceneY + 18 -- 1432
	uiInkDraw:drawSegment( -- 1433
		Vec2(left.x + pad + 10, gBot), -- 1433
		Vec2(left.x + pad + innerW - 10, gBot), -- 1433
		1, -- 1433
		toColor(PALETTE.silkDim, 130) -- 1433
	) -- 1433
	local covX2 = left.x + pad + innerW * 0.34 -- 1435
	local zsX2 = covX2 + 46 -- 1436
	local enX2 = left.x + pad + innerW * 0.84 -- 1437
	uiArt:tryPlace( -- 1438
		"cover_stone", -- 1438
		"tut_p3_cov2", -- 1438
		covX2, -- 1438
		gBot, -- 1438
		56, -- 1438
		52, -- 1438
		{layer = 3} -- 1438
	) -- 1438
	uiArt:tryPlace( -- 1439
		hitPhase and "soldier_hit" or "soldier_cover", -- 1439
		"tut_p3_zs2", -- 1439
		zsX2, -- 1439
		gBot, -- 1439
		82, -- 1439
		102, -- 1439
		{facing = 1, layer = 4} -- 1439
	) -- 1439
	uiArt:tryPlace( -- 1440
		"enemy_aim", -- 1440
		"tut_p3_en2", -- 1440
		enX2, -- 1440
		gBot, -- 1440
		74, -- 1440
		98, -- 1440
		{facing = -1, layer = 3} -- 1440
	) -- 1440
	if aiming then -- 1440
		uiInkDraw:drawSegment( -- 1443
			Vec2(enX2 - 32, gBot + 70), -- 1443
			Vec2(zsX2 + 12, gBot + 60), -- 1443
			1.6, -- 1443
			toColor(PALETTE.rouge, 235) -- 1443
		) -- 1443
	elseif firing then -- 1443
		uiArt:tryPlace( -- 1445
			"fe_vfx_muzzle", -- 1445
			"tut_p3_mz2", -- 1445
			enX2 - 36, -- 1445
			gBot + 70, -- 1445
			26, -- 1445
			18, -- 1445
			{facing = -1, layer = 5} -- 1445
		) -- 1445
		uiInkDraw:drawSegment( -- 1446
			Vec2(enX2 - 34, gBot + 70), -- 1446
			Vec2(zsX2 + 10, gBot + 60), -- 1446
			2.6, -- 1446
			toColor(PALETTE.rouge, 250) -- 1446
		) -- 1446
		fillRadialGlow( -- 1447
			uiGlow, -- 1447
			zsX2 + 8, -- 1447
			gBot + 60, -- 1447
			26, -- 1447
			26, -- 1447
			toColor(PALETTE.rouge, 140), -- 1447
			Color(182, 58, 56, 0), -- 1447
			8 -- 1447
		) -- 1447
	end -- 1447
	drawVerdictBadge( -- 1449
		uiDraw, -- 1449
		uiInkDraw, -- 1449
		texts, -- 1449
		left.x + pad + 10, -- 1449
		botSceneY + sceneH - 34, -- 1449
		118, -- 1449
		26, -- 1449
		false, -- 1449
		"正面挨枪", -- 1449
		hitPhase and 1 or 0.78 -- 1449
	) -- 1449
	texts:put( -- 1451
		"xs", -- 1451
		("站掩体背面按 [" .. coverKey) .. "] 贴靠", -- 1451
		left.x + left.width * 0.5, -- 1451
		left.y + 22, -- 1451
		toColor(PALETTE.amberCore), -- 1451
		0.5, -- 1451
		0.5, -- 1451
		"Center", -- 1451
		0.4, -- 1451
		0.94, -- 1451
		0.08 -- 1451
	) -- 1451
	uiDraw:drawRect( -- 1454
		rTop, -- 1454
		Color(13, 17, 26, 232) -- 1454
	) -- 1454
	drawFiligreeCorners( -- 1455
		uiInkDraw, -- 1455
		uiArt, -- 1455
		"tut_p3_rt", -- 1455
		rTop.x, -- 1455
		rTop.y, -- 1455
		rTop.width, -- 1455
		rTop.height, -- 1455
		PALETTE.rougeSoft, -- 1455
		0.72, -- 1455
		18, -- 1455
		true, -- 1455
		2 -- 1455
	) -- 1455
	texts:put( -- 1456
		"sm", -- 1456
		"翻滚躲红线 · 瞄准反击", -- 1456
		rTop.x + 20, -- 1456
		rTop.y + rTop.height - 24, -- 1456
		toColor(PALETTE.textBright), -- 1456
		0, -- 1456
		0.5, -- 1456
		"Left", -- 1456
		0.8, -- 1456
		0.98, -- 1456
		0.08 -- 1456
	) -- 1456
	local gRT = rTop.y + 46 -- 1458
	uiInkDraw:drawSegment( -- 1459
		Vec2(rTop.x + 20, gRT), -- 1459
		Vec2(rTop.x + rTop.width - 20, gRT), -- 1459
		1, -- 1459
		toColor(PALETTE.silkDim, 130) -- 1459
	) -- 1459
	local rc = self.time % 3.6 / 3.6 -- 1460
	local rEnX = rTop.x + rTop.width * 0.78 -- 1461
	local rZsX = rTop.x + rTop.width * 0.24 -- 1462
	if rc < 0.26 then -- 1462
		uiInkDraw:drawSegment( -- 1464
			Vec2(rEnX - 30, gRT + 70), -- 1464
			Vec2(rZsX + 12, gRT + 70), -- 1464
			1.6, -- 1464
			toColor(PALETTE.rouge, 225) -- 1464
		) -- 1464
		uiArt:tryPlace( -- 1465
			"soldier_idle", -- 1465
			"tut_p3_rzs", -- 1465
			rZsX, -- 1465
			gRT, -- 1465
			82, -- 1465
			102, -- 1465
			{facing = 1, layer = 4} -- 1465
		) -- 1465
		uiArt:tryPlace( -- 1466
			"enemy_aim", -- 1466
			"tut_p3_ren", -- 1466
			rEnX, -- 1466
			gRT, -- 1466
			74, -- 1466
			98, -- 1466
			{facing = -1, layer = 3, refHeight = 63} -- 1466
		) -- 1466
		drawFloatingKeyBadge( -- 1467
			uiInkDraw, -- 1467
			texts, -- 1467
			rZsX, -- 1467
			gRT + 108, -- 1467
			jumpKey, -- 1467
			PALETTE.cyan, -- 1467
			1 -- 1467
		) -- 1467
	elseif rc < 0.54 then -- 1467
		local k = (rc - 0.26) / 0.28 -- 1469
		rZsX = rTop.x + rTop.width * (0.24 + 0.18 * k) -- 1470
		uiInkDraw:drawSegment( -- 1471
			Vec2(rEnX - 30, gRT + 70), -- 1471
			Vec2(rTop.x + 26, gRT + 70), -- 1471
			1.4, -- 1471
			toColor(PALETTE.rouge, 170) -- 1471
		) -- 1471
		uiArt:tryPlace( -- 1472
			"soldier_roll", -- 1472
			"tut_p3_rzs", -- 1472
			rZsX, -- 1472
			gRT, -- 1472
			84, -- 1472
			96, -- 1472
			{facing = 1, layer = 4} -- 1472
		) -- 1472
		uiArt:tryPlace( -- 1473
			"enemy_aim", -- 1473
			"tut_p3_ren", -- 1473
			rEnX, -- 1473
			gRT, -- 1473
			74, -- 1473
			98, -- 1473
			{facing = -1, layer = 3, refHeight = 63} -- 1473
		) -- 1473
	else -- 1473
		rZsX = rTop.x + rTop.width * 0.42 -- 1475
		local shot = rc < 0.74 -- 1476
		local down = rc > 0.64 -- 1477
		uiArt:tryPlace( -- 1478
			shot and "soldier_fire" or "soldier_idle", -- 1478
			"tut_p3_rzs", -- 1478
			rZsX, -- 1478
			gRT, -- 1478
			86, -- 1478
			102, -- 1478
			{facing = 1, layer = 4} -- 1478
		) -- 1478
		uiArt:tryPlace( -- 1479
			down and "enemy_down" or "enemy_aim", -- 1479
			"tut_p3_ren", -- 1479
			rEnX, -- 1479
			gRT, -- 1479
			74, -- 1479
			98, -- 1479
			{facing = -1, layer = 3, refHeight = 63} -- 1479
		) -- 1479
		if shot then -- 1479
			uiArt:tryPlace( -- 1481
				"fe_vfx_muzzle", -- 1481
				"tut_p3_rmz", -- 1481
				rZsX + 50, -- 1481
				gRT + 68, -- 1481
				24, -- 1481
				16, -- 1481
				{layer = 5} -- 1481
			) -- 1481
			uiInkDraw:drawSegment( -- 1482
				Vec2(rZsX + 54, gRT + 68), -- 1482
				Vec2(rEnX - 12, gRT + (down and 24 or 66)), -- 1482
				2.2, -- 1482
				toColor(PALETTE.amberCore, 245) -- 1482
			) -- 1482
		end -- 1482
		drawFloatingKeyBadge( -- 1484
			uiInkDraw, -- 1484
			texts, -- 1484
			rZsX, -- 1484
			gRT + 108, -- 1484
			fireKey, -- 1484
			PALETTE.rouge, -- 1484
			shot and 1 or 0.4 -- 1484
		) -- 1484
	end -- 1484
	texts:put( -- 1486
		"xs", -- 1486
		((("[" .. jumpKey) .. "] 翻滚/翻越  ·  [") .. fireKey) .. "] 瞄射", -- 1486
		rTop.x + rTop.width * 0.5, -- 1486
		rTop.y + 20, -- 1486
		toColor(PALETTE.textMid), -- 1486
		0.5, -- 1486
		0.5, -- 1486
		"Center", -- 1486
		0.4, -- 1486
		0.92, -- 1486
		0.08 -- 1486
	) -- 1486
	uiDraw:drawRect( -- 1489
		rBot, -- 1489
		Color(13, 17, 26, 232) -- 1489
	) -- 1489
	drawFiligreeCorners( -- 1490
		uiInkDraw, -- 1490
		uiArt, -- 1490
		"tut_p3_rb", -- 1490
		rBot.x, -- 1490
		rBot.y, -- 1490
		rBot.width, -- 1490
		rBot.height, -- 1490
		PALETTE.amberDim, -- 1490
		0.72, -- 1490
		18, -- 1490
		true, -- 1490
		2 -- 1490
	) -- 1490
	local subGap = 12 -- 1491
	local subW = (rBot.width - 32 - subGap) * 0.5 -- 1492
	local subX1 = rBot.x + 16 -- 1493
	local subX2 = subX1 + subW + subGap -- 1494
	local gRB = rBot.y + 46 -- 1495
	uiInkDraw:drawSegment( -- 1496
		Vec2(subX1 + subW + subGap * 0.5, rBot.y + 16), -- 1496
		Vec2(subX1 + subW + subGap * 0.5, rBot.y + rBot.height - 16), -- 1496
		0.8, -- 1496
		toColor(PALETTE.silkDim, 110) -- 1496
	) -- 1496
	texts:put( -- 1499
		"sm", -- 1499
		"推红布车入窝", -- 1499
		subX1 + subW * 0.5, -- 1499
		rBot.y + rBot.height - 22, -- 1499
		toColor(PALETTE.amberCore), -- 1499
		0.5, -- 1499
		0.5, -- 1499
		"Center", -- 1499
		0.6, -- 1499
		0.96, -- 1499
		0.08 -- 1499
	) -- 1499
	uiInkDraw:drawSegment( -- 1500
		Vec2(subX1 + 8, gRB), -- 1500
		Vec2(subX1 + subW - 8, gRB), -- 1500
		1, -- 1500
		toColor(PALETTE.silkDim, 130) -- 1500
	) -- 1500
	local pc = self.time % 3.2 / 3.2 -- 1501
	local pushFrac = math.min(1, pc / 0.68) -- 1502
	local dockX = subX1 + subW * 0.76 -- 1503
	drawThinRing( -- 1504
		uiInkDraw, -- 1504
		Vec2(dockX, gRB + 8), -- 1504
		15, -- 1504
		1.6, -- 1504
		toColor(PALETTE.amberCore, 215) -- 1504
	) -- 1504
	local cartX = subX1 + subW * 0.44 + (dockX - (subX1 + subW * 0.44)) * pushFrac -- 1505
	uiArt:tryPlace( -- 1506
		"prop_cart", -- 1506
		"tut_p3_cart", -- 1506
		cartX, -- 1506
		gRB, -- 1506
		58, -- 1506
		42, -- 1506
		{layer = 3} -- 1506
	) -- 1506
	uiArt:tryPlace( -- 1507
		"soldier_push", -- 1507
		"tut_p3_pzs", -- 1507
		cartX - 42, -- 1507
		gRB, -- 1507
		76, -- 1507
		94, -- 1507
		{ -- 1507
			frame = math.floor(self.time * 6) % 2, -- 1507
			facing = 1, -- 1507
			layer = 4 -- 1507
		} -- 1507
	) -- 1507
	if pushFrac >= 0.98 then -- 1507
		drawCheckMark( -- 1509
			uiInkDraw, -- 1509
			dockX, -- 1509
			gRB + 58, -- 1509
			7, -- 1509
			toColor(PALETTE.emerald, 245) -- 1509
		) -- 1509
	end -- 1509
	texts:put( -- 1511
		"xs", -- 1511
		("握柄 [" .. interKey) .. "] 推入", -- 1511
		subX1 + subW * 0.5, -- 1511
		rBot.y + 20, -- 1511
		toColor(PALETTE.textMid), -- 1511
		0.5, -- 1511
		0.5, -- 1511
		"Center", -- 1511
		0.3, -- 1511
		0.9, -- 1511
		0.08 -- 1511
	) -- 1511
	texts:put( -- 1514
		"sm", -- 1514
		"安抚受惊小满", -- 1514
		subX2 + subW * 0.5, -- 1514
		rBot.y + rBot.height - 22, -- 1514
		toColor(PALETTE.emerald), -- 1514
		0.5, -- 1514
		0.5, -- 1514
		"Center", -- 1514
		0.6, -- 1514
		0.96, -- 1514
		0.08 -- 1514
	) -- 1514
	uiInkDraw:drawSegment( -- 1515
		Vec2(subX2 + 8, gRB), -- 1515
		Vec2(subX2 + subW - 8, gRB), -- 1515
		1, -- 1515
		toColor(PALETTE.silkDim, 130) -- 1515
	) -- 1515
	local cc = self.time % 3.2 / 3.2 -- 1516
	local calmed = cc > 0.65 -- 1517
	local xmX = subX2 + subW * 0.68 -- 1518
	local czsX = subX2 + subW * 0.32 -- 1519
	uiArt:tryPlace( -- 1520
		calmed and "child_idle" or "child_fear", -- 1520
		"tut_p3_cxm", -- 1520
		xmX, -- 1520
		gRB, -- 1520
		52, -- 1520
		72, -- 1520
		{facing = -1, layer = 4} -- 1520
	) -- 1520
	uiArt:tryPlace( -- 1521
		calmed and "soldier_idle" or "soldier_knock", -- 1521
		"tut_p3_czs", -- 1521
		czsX, -- 1521
		gRB, -- 1521
		76, -- 1521
		94, -- 1521
		{ -- 1521
			frame = math.floor(self.time * 5) % 2, -- 1521
			facing = 1, -- 1521
			layer = 4 -- 1521
		} -- 1521
	) -- 1521
	if not calmed then -- 1521
		local d = 0 -- 1523
		do -- 1523
			d = 0 -- 1524
			while d < 3 do -- 1524
				drawDiamond( -- 1525
					uiInkDraw, -- 1525
					xmX - 16 + d * 16, -- 1525
					gRB + 86, -- 1525
					4.5, -- 1525
					4.5, -- 1525
					toColor(PALETTE.rouge, 235) -- 1525
				) -- 1525
				d = d + 1 -- 1524
			end -- 1524
		end -- 1524
		local tapFlash = math.floor(cc * 10) % 2 == 0 and 1 or 0.3 -- 1527
		drawFloatingKeyBadge( -- 1528
			uiInkDraw, -- 1528
			texts, -- 1528
			czsX + 18, -- 1528
			gRB + 104, -- 1528
			interKey .. " x2", -- 1528
			PALETTE.amberCore, -- 1528
			tapFlash -- 1528
		) -- 1528
	else -- 1528
		drawCheckMark( -- 1530
			uiInkDraw, -- 1530
			xmX, -- 1530
			gRB + 86, -- 1530
			7.5, -- 1530
			toColor(PALETTE.emerald, 245) -- 1530
		) -- 1530
	end -- 1530
	texts:put( -- 1532
		"xs", -- 1532
		("走近连按两下 [" .. interKey) .. "]", -- 1532
		subX2 + subW * 0.5, -- 1532
		rBot.y + 20, -- 1532
		toColor(PALETTE.textMid), -- 1532
		0.5, -- 1532
		0.5, -- 1532
		"Center", -- 1532
		0.3, -- 1532
		0.9, -- 1532
		0.08 -- 1532
	) -- 1532
end -- 1350
function TutorialBookRenderer.prototype.drawPage4Stealth(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout, portrait) -- 1536
	if portrait == nil then -- 1536
		portrait = false -- 1545
	end -- 1545
	local target = getActiveTarget() -- 1547
	local crouchKey = target:keyTagFor("crouch", mode, layout) -- 1548
	local interKey = target:keyTagFor("interact", mode, layout) -- 1549
	local aimKey = target:keyTagFor("aim", mode, layout) -- 1550
	local gap = 18 -- 1552
	local left -- 1553
	local right -- 1554
	if portrait then -- 1554
		local halfH = math.floor((stage.height - gap) * 0.5) -- 1557
		left = Rect(stage.x, stage.y + halfH + gap, stage.width, stage.height - halfH - gap) -- 1558
		right = Rect(stage.x, stage.y, stage.width, halfH) -- 1559
	else -- 1559
		local halfW = math.floor((stage.width - gap) * 0.5) -- 1561
		left = Rect(stage.x, stage.y, halfW, stage.height) -- 1562
		right = Rect(stage.x + halfW + gap, stage.y, stage.width - halfW - gap, stage.height) -- 1563
	end -- 1563
	uiDraw:drawRect( -- 1567
		left, -- 1567
		Color(13, 17, 26, 232) -- 1567
	) -- 1567
	drawFiligreeCorners( -- 1568
		uiInkDraw, -- 1568
		uiArt, -- 1568
		"tut_p4_l", -- 1568
		left.x, -- 1568
		left.y, -- 1568
		left.width, -- 1568
		left.height, -- 1568
		PALETTE.emeraldDim, -- 1568
		0.72, -- 1568
		22, -- 1568
		true, -- 1568
		2 -- 1568
	) -- 1568
	texts:put( -- 1569
		"md", -- 1569
		"压低脚步 · 蹲下钻低处", -- 1569
		left.x + 22, -- 1569
		left.y + left.height - 26, -- 1569
		toColor(PALETTE.textBright), -- 1569
		0, -- 1569
		0.5, -- 1569
		"Left", -- 1569
		1, -- 1569
		0.98, -- 1569
		0.08 -- 1569
	) -- 1569
	local pad = 20 -- 1572
	local innerW = left.width - pad * 2 -- 1573
	local topSubH = math.floor((left.height - 96) * 0.48) -- 1574
	local topSubY = left.y + left.height - 50 - topSubH -- 1575
	uiDraw:drawRect( -- 1576
		Rect(left.x + pad, topSubY, innerW, topSubH), -- 1576
		Color(11, 15, 22, 224) -- 1576
	) -- 1576
	uiInkDraw:drawRect( -- 1577
		Rect(left.x + pad, topSubY, innerW, topSubH), -- 1577
		Color(0, 0, 0, 0), -- 1577
		0.9, -- 1577
		toColor(PALETTE.emeraldDim, 145) -- 1577
	) -- 1577
	local gNoise = topSubY + 56 -- 1579
	local activePose = math.floor(self.time / 1.4) % 3 -- 1580
	local pulse = 0.85 + 0.15 * math.sin(self.time * 6) -- 1581
	local colW = innerW / 3 -- 1582
	local poses = {{slot = "child_run", r = 34, col = PALETTE.rouge, label = "跑 · 易惊敌"}, {slot = "child_idle", r = 22, col = PALETTE.amber, label = mode == "kbm" and "SHIFT 轻步" or "轻推摇杆"}, {slot = "child_crouch", r = 12, col = PALETTE.emerald, label = crouchKey .. " 蹲走"}} -- 1583
	local pi = 0 -- 1588
	do -- 1588
		pi = 0 -- 1589
		while pi < 3 do -- 1589
			local pSpec = poses[pi + 1] -- 1590
			local px = left.x + pad + colW * (pi + 0.5) -- 1591
			local focus = pi == activePose -- 1592
			local rr = pSpec.r * (focus and pulse or 0.92) -- 1593
			drawThinRing( -- 1594
				uiInkDraw, -- 1594
				Vec2(px, gNoise + 6), -- 1594
				rr, -- 1594
				focus and 2 or 1.3, -- 1594
				toColor(pSpec.col, focus and 245 or 140) -- 1594
			) -- 1594
			uiArt:tryPlace( -- 1595
				pSpec.slot, -- 1595
				"tut_p4_pose_" .. tostring(pi), -- 1595
				px, -- 1595
				gNoise + 4, -- 1595
				58, -- 1595
				72, -- 1595
				{ -- 1595
					frame = math.floor(self.time * 5) % 2, -- 1595
					facing = 1, -- 1595
					opacity = focus and 1 or 0.62, -- 1595
					layer = 4 -- 1595
				} -- 1595
			) -- 1595
			texts:put( -- 1596
				"xs", -- 1596
				pSpec.label, -- 1596
				px, -- 1596
				topSubY + 14, -- 1596
				toColor(focus and PALETTE.textBright or pSpec.col), -- 1596
				0.5, -- 1596
				0.5, -- 1596
				"Center", -- 1596
				0.2, -- 1596
				focus and 0.98 or 0.86, -- 1596
				0.08 -- 1596
			) -- 1596
			pi = pi + 1 -- 1589
		end -- 1589
	end -- 1589
	local botSubY = left.y + 44 -- 1600
	local botSubH = topSubY - botSubY - 14 -- 1601
	uiDraw:drawRect( -- 1602
		Rect(left.x + pad, botSubY, innerW, botSubH), -- 1602
		Color(11, 15, 22, 224) -- 1602
	) -- 1602
	uiInkDraw:drawRect( -- 1603
		Rect(left.x + pad, botSubY, innerW, botSubH), -- 1603
		Color(0, 0, 0, 0), -- 1603
		0.9, -- 1603
		toColor(PALETTE.cyanDim, 145) -- 1603
	) -- 1603
	local gDuck = botSubY + 26 -- 1605
	local tableCx = left.x + left.width * 0.5 -- 1606
	uiInkDraw:drawSegment( -- 1607
		Vec2(left.x + pad + 14, gDuck), -- 1607
		Vec2(left.x + pad + innerW - 14, gDuck), -- 1607
		1, -- 1607
		toColor(PALETTE.silkDim, 130) -- 1607
	) -- 1607
	uiArt:tryPlace( -- 1608
		"prop_table", -- 1608
		"tut_p4_table", -- 1608
		tableCx, -- 1608
		gDuck, -- 1608
		140, -- 1608
		74, -- 1608
		{layer = 2} -- 1608
	) -- 1608
	local dc = self.time % 3.6 / 3.6 -- 1610
	local xStart = left.x + pad + 54 -- 1611
	local xEnd = left.x + pad + innerW - 54 -- 1612
	local mx = xStart + (xEnd - xStart) * math.min(1, dc / 0.82) -- 1613
	local under = mx > tableCx - 86 and mx < tableCx + 86 -- 1614
	uiArt:tryPlace( -- 1615
		under and "child_crouch" or "child_run", -- 1615
		"tut_p4_duck_xm", -- 1615
		mx, -- 1615
		gDuck, -- 1615
		66, -- 1615
		78, -- 1615
		{ -- 1615
			frame = math.floor(self.time * 7) % 2, -- 1615
			facing = 1, -- 1615
			layer = 4 -- 1615
		} -- 1615
	) -- 1615
	if under then -- 1615
		drawFloatingKeyBadge( -- 1617
			uiInkDraw, -- 1617
			texts, -- 1617
			mx, -- 1617
			gDuck + 88, -- 1617
			crouchKey, -- 1617
			PALETTE.emerald, -- 1617
			1 -- 1617
		) -- 1617
	elseif dc >= 0.82 then -- 1617
		drawCheckMark( -- 1619
			uiInkDraw, -- 1619
			mx, -- 1619
			gDuck + 92, -- 1619
			7.5, -- 1619
			toColor(PALETTE.emerald, 245) -- 1619
		) -- 1619
	end -- 1619
	texts:put( -- 1622
		"xs", -- 1622
		("按 [" .. crouchKey) .. "] 蹲下钻桌底 / 矮洞，避开敌人视线", -- 1622
		left.x + left.width * 0.5, -- 1622
		left.y + 20, -- 1622
		toColor(PALETTE.amberCore), -- 1622
		0.5, -- 1622
		0.5, -- 1622
		"Center", -- 1622
		0.3, -- 1622
		0.92, -- 1622
		0.08 -- 1622
	) -- 1622
	uiDraw:drawRect( -- 1625
		right, -- 1625
		Color(13, 17, 26, 232) -- 1625
	) -- 1625
	drawFiligreeCorners( -- 1626
		uiInkDraw, -- 1626
		uiArt, -- 1626
		"tut_p4_r", -- 1626
		right.x, -- 1626
		right.y, -- 1626
		right.width, -- 1626
		right.height, -- 1626
		PALETTE.amberDim, -- 1626
		0.72, -- 1626
		22, -- 1626
		true, -- 1626
		2 -- 1626
	) -- 1626
	texts:put( -- 1627
		"md", -- 1627
		"丢瓶砸铁盆 · 声东击西", -- 1627
		right.x + 22, -- 1627
		right.y + right.height - 26, -- 1627
		toColor(PALETTE.textBright), -- 1627
		0, -- 1627
		0.5, -- 1627
		"Left", -- 1627
		1, -- 1627
		0.98, -- 1627
		0.08 -- 1627
	) -- 1627
	local rPad = 20 -- 1629
	local rInW = right.width - rPad * 2 -- 1630
	local sceneY = right.y + 114 -- 1631
	local sceneH = right.height - 166 -- 1632
	uiDraw:drawRect( -- 1633
		Rect(right.x + rPad, sceneY, rInW, sceneH), -- 1633
		Color(11, 15, 22, 224) -- 1633
	) -- 1633
	uiInkDraw:drawRect( -- 1634
		Rect(right.x + rPad, sceneY, rInW, sceneH), -- 1634
		Color(0, 0, 0, 0), -- 1634
		0.9, -- 1634
		toColor(PALETTE.amberDim, 150) -- 1634
	) -- 1634
	local gThrow = sceneY + 38 -- 1636
	uiInkDraw:drawSegment( -- 1637
		Vec2(right.x + rPad + 12, gThrow), -- 1637
		Vec2(right.x + rPad + rInW - 12, gThrow), -- 1637
		1.1, -- 1637
		toColor(PALETTE.silkDim, 145) -- 1637
	) -- 1637
	local xmX = right.x + rPad + rInW * 0.14 -- 1639
	local softX = right.x + rPad + rInW * 0.34 -- 1640
	local brickX = right.x + rPad + rInW * 0.51 -- 1641
	local basinX = right.x + rPad + rInW * 0.68 -- 1642
	local guardHomeX = right.x + rPad + rInW * 0.87 -- 1643
	uiArt:tryPlace( -- 1646
		"fe_bottle_rack", -- 1646
		"tut_p4_rack", -- 1646
		xmX - 28, -- 1646
		gThrow + 16, -- 1646
		36, -- 1646
		32, -- 1646
		{layer = 2} -- 1646
	) -- 1646
	uiArt:tryPlace( -- 1647
		"fe_ground_soft", -- 1647
		"tut_p4_soft", -- 1647
		softX, -- 1647
		gThrow - 2, -- 1647
		54, -- 1647
		14, -- 1647
		{layer = 2} -- 1647
	) -- 1647
	uiArt:tryPlace( -- 1648
		"fe_ground_brick", -- 1648
		"tut_p4_brick", -- 1648
		brickX, -- 1648
		gThrow - 2, -- 1648
		54, -- 1648
		14, -- 1648
		{layer = 2} -- 1648
	) -- 1648
	local tc = self.time % 4.4 / 4.4 -- 1650
	local landed = tc >= 0.46 -- 1651
	uiArt:tryPlace( -- 1652
		landed and "fe_basin_tilt" or "fe_basin_flat", -- 1652
		"tut_p4_basin", -- 1652
		basinX, -- 1652
		gThrow + 10, -- 1652
		48, -- 1652
		28, -- 1652
		{layer = 3} -- 1652
	) -- 1652
	local arcPeak = math.min(130, sceneH - 96) -- 1655
	local k = 0 -- 1656
	do -- 1656
		k = 0 -- 1657
		while k < 12 do -- 1657
			do -- 1657
				if k % 2 ~= 0 then -- 1657
					goto __continue194 -- 1658
				end -- 1658
				local t0 = k / 12 -- 1659
				local t1 = (k + 1) / 12 -- 1660
				local px0 = xmX + 16 + (basinX - (xmX + 16)) * t0 -- 1661
				local py0 = gThrow + 46 + math.sin(t0 * math.pi) * arcPeak -- 1662
				local px1 = xmX + 16 + (basinX - (xmX + 16)) * t1 -- 1663
				local py1 = gThrow + 46 + math.sin(t1 * math.pi) * arcPeak -- 1664
				uiInkDraw:drawSegment( -- 1665
					Vec2(px0, py0), -- 1665
					Vec2(px1, py1), -- 1665
					1.4, -- 1665
					toColor(PALETTE.amberCore, tc < 0.46 and 215 or 80) -- 1665
				) -- 1665
			end -- 1665
			::__continue194:: -- 1665
			k = k + 1 -- 1657
		end -- 1657
	end -- 1657
	if tc < 0.24 then -- 1657
		uiArt:tryPlace( -- 1670
			"child_aim", -- 1670
			"tut_p4_txm", -- 1670
			xmX, -- 1670
			gThrow, -- 1670
			64, -- 1670
			78, -- 1670
			{facing = 1, layer = 4} -- 1670
		) -- 1670
		drawFloatingKeyBadge( -- 1671
			uiInkDraw, -- 1671
			texts, -- 1671
			xmX + 24, -- 1671
			gThrow + 96, -- 1671
			aimKey, -- 1671
			PALETTE.amberCore, -- 1671
			1 -- 1671
		) -- 1671
	elseif tc < 0.46 then -- 1671
		uiArt:tryPlace( -- 1673
			"child_throw", -- 1673
			"tut_p4_txm", -- 1673
			xmX, -- 1673
			gThrow, -- 1673
			64, -- 1673
			78, -- 1673
			{facing = 1, layer = 4} -- 1673
		) -- 1673
		local fly = (tc - 0.24) / 0.22 -- 1674
		local bx = xmX + 16 + (basinX - (xmX + 16)) * fly -- 1675
		local by = gThrow + 46 + math.sin(fly * math.pi) * arcPeak -- 1676
		uiArt:tryPlace( -- 1677
			"prop_bottle", -- 1677
			"tut_p4_bot", -- 1677
			bx, -- 1677
			by, -- 1677
			18, -- 1677
			24, -- 1677
			{angle = fly * 420, layer = 5} -- 1677
		) -- 1677
	else -- 1677
		uiArt:tryPlace( -- 1679
			"child_crouch", -- 1679
			"tut_p4_txm", -- 1679
			xmX + 20 * math.min(1, (tc - 0.46) / 0.35), -- 1679
			gThrow, -- 1679
			64, -- 1679
			78, -- 1679
			{ -- 1679
				frame = math.floor(self.time * 6) % 2, -- 1679
				facing = 1, -- 1679
				layer = 4 -- 1679
			} -- 1679
		) -- 1679
		local ringT = math.min(1, (tc - 0.46) / 0.4) -- 1681
		local r1 = 12 + ringT * 38 -- 1682
		local r2 = 6 + math.max(0, ringT - 0.22) * 34 -- 1683
		local alpha = math.floor(235 * (1 - ringT * 0.72) + 0.5) -- 1684
		fillRadialGlow( -- 1685
			uiGlow, -- 1685
			basinX, -- 1685
			gThrow + 12, -- 1685
			34, -- 1685
			24, -- 1685
			toColor( -- 1685
				PALETTE.amberCore, -- 1685
				math.floor(95 * (1 - ringT * 0.6) + 0.5) -- 1685
			), -- 1685
			Color(244, 234, 214, 0), -- 1685
			10 -- 1685
		) -- 1685
		drawThinRing( -- 1686
			uiInkDraw, -- 1686
			Vec2(basinX, gThrow + 12), -- 1686
			r1, -- 1686
			2, -- 1686
			toColor(PALETTE.amberCore, alpha) -- 1686
		) -- 1686
		if ringT > 0.22 then -- 1686
			drawThinRing( -- 1688
				uiInkDraw, -- 1688
				Vec2(basinX, gThrow + 12), -- 1688
				r2, -- 1688
				1.6, -- 1688
				toColor(PALETTE.amber, alpha) -- 1688
			) -- 1688
		end -- 1688
	end -- 1688
	local gX = guardHomeX -- 1693
	local gFrame = 0 -- 1694
	local gFacing = -1 -- 1695
	if tc >= 0.52 and tc < 0.66 then -- 1695
		gFrame = 2 -- 1697
		texts:put( -- 1698
			"md", -- 1698
			"?", -- 1698
			gX, -- 1698
			gThrow + 104, -- 1698
			toColor(PALETTE.amberCore), -- 1698
			0.5, -- 1698
			0.5, -- 1698
			"Center", -- 1698
			0, -- 1698
			1, -- 1698
			0.08 -- 1698
		) -- 1698
	elseif tc >= 0.66 then -- 1698
		local walk = math.min(1, (tc - 0.66) / 0.28) -- 1700
		gX = guardHomeX - (guardHomeX - (basinX + 34)) * walk -- 1701
		gFrame = 1 -- 1702
		texts:put( -- 1703
			"sm", -- 1703
			"?", -- 1703
			gX, -- 1703
			gThrow + 104, -- 1703
			toColor(PALETTE.amberCore), -- 1703
			0.5, -- 1703
			0.5, -- 1703
			"Center", -- 1703
			0, -- 1703
			0.92, -- 1703
			0.08 -- 1703
		) -- 1703
	end -- 1703
	uiArt:tryPlace( -- 1705
		"scavenger", -- 1705
		"tut_p4_scav", -- 1705
		gX, -- 1705
		gThrow, -- 1705
		68, -- 1705
		92, -- 1705
		{frame = gFrame, facing = gFacing, layer = 4} -- 1705
	) -- 1705
	local legY = right.y + 68 -- 1708
	local legW = (rInW - 16) / 3 -- 1709
	local function drawMatPill(idx, title, accent, best) -- 1710
		local px = right.x + rPad + idx * (legW + 8) -- 1711
		uiDraw:drawRect( -- 1712
			Rect(px, legY, legW, 34), -- 1712
			best and Color(34, 28, 18, 232) or Color(16, 20, 30, 210) -- 1712
		) -- 1712
		uiInkDraw:drawRect( -- 1713
			Rect(px, legY, legW, 34), -- 1713
			Color(0, 0, 0, 0), -- 1713
			best and 1.35 or 0.85, -- 1713
			toColor(accent, best and 240 or 145) -- 1713
		) -- 1713
		texts:put( -- 1714
			"xs", -- 1714
			title, -- 1714
			px + legW * 0.5, -- 1714
			legY + 17, -- 1714
			toColor(best and PALETTE.amberCore or accent), -- 1714
			0.5, -- 1714
			0.5, -- 1714
			"Center", -- 1714
			0.3, -- 1714
			best and 0.98 or 0.9, -- 1714
			0.08 -- 1714
		) -- 1714
	end -- 1710
	drawMatPill(0, "软土 · 无声", PALETTE.textDim, false) -- 1716
	drawMatPill(1, "砖地 · 响一声", PALETTE.cyanCore, false) -- 1717
	drawMatPill(2, "铁盆 · 双响最久", PALETTE.amberCore, true) -- 1718
	texts:put( -- 1720
		"xs", -- 1720
		((("[" .. interKey) .. "] 拾瓶  ·  按住 [") .. aimKey) .. "] 瞄准松手投出", -- 1720
		right.x + right.width * 0.5, -- 1720
		right.y + 26, -- 1720
		toColor(PALETTE.amberCore), -- 1720
		0.5, -- 1720
		0.5, -- 1720
		"Center", -- 1720
		0.3, -- 1720
		0.94, -- 1720
		0.08 -- 1720
	) -- 1720
end -- 1536
--- 随用随教轻示范卡「知道了」按钮的舞台 UI 坐标矩形（供绘制与触屏直点热区共用同一几何）。
function ____exports.computeJitTipCloseRect(uiW, uiH, safe, kind) -- 1731
	local cardW = 316 -- 1732
	local cardH = kind == "reload" and 252 or 220 -- 1733
	local cardX = uiW - cardW - 22 - safe.right -- 1734
	local cardY = uiH - 76 - safe.top - cardH -- 1735
	return Rect(cardX + cardW - 74, cardY + cardH - 34, 62, 22) -- 1736
end -- 1731
____exports.JitTipCardRenderer = __TS__Class() -- 1751
local JitTipCardRenderer = ____exports.JitTipCardRenderer -- 1751
JitTipCardRenderer.name = "JitTipCardRenderer" -- 1751
function JitTipCardRenderer.prototype.____constructor(self) -- 1751
	self.activeKind = nil -- 1752
	self.elapsed = 0 -- 1753
	self.demoIdx = 0 -- 1754
	self.demoManual = false -- 1755
end -- 1751
function JitTipCardRenderer.prototype.show(self, kind) -- 1757
	if self.activeKind == kind then -- 1757
		return -- 1758
	end -- 1758
	self.activeKind = kind -- 1759
	self.elapsed = 0 -- 1760
	self.demoIdx = 0 -- 1761
	self.demoManual = false -- 1762
end -- 1757
function JitTipCardRenderer.prototype.dismiss(self) -- 1765
	self.activeKind = nil -- 1766
	self.elapsed = 0 -- 1767
end -- 1765
function JitTipCardRenderer.prototype.updateAndDraw(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, uiW, uiH, onSound) -- 1770
	if self.activeKind == nil then -- 1770
		return "none" -- 1781
	end -- 1781
	self.elapsed = self.elapsed + math.min( -- 1783
		0.05, -- 1783
		math.max(0, inp.dt) -- 1783
	) -- 1783
	if self.elapsed >= 18 then -- 1783
		self:dismiss() -- 1786
		return "dismissed" -- 1787
	end -- 1787
	local isReload = self.activeKind == "reload" -- 1790
	local cardW = 316 -- 1791
	local cardH = isReload and 252 or 220 -- 1792
	local slideT = math.min(1, self.elapsed / 0.24) -- 1793
	local ease = 1 - (1 - slideT) * (1 - slideT) -- 1794
	local targetX = uiW - cardW - 22 - inp.safe.right -- 1795
	local cardX = targetX + (1 - ease) * 72 -- 1796
	local cardY = uiH - 76 - inp.safe.top - cardH -- 1797
	local cardRect = Rect(cardX, cardY, cardW, cardH) -- 1798
	local closeBox = ____exports.computeJitTipCloseRect(uiW, uiH, inp.safe, self.activeKind) -- 1800
	local closeHover = inp.inside and closeBox:containsPoint(inp.pointer) -- 1801
	if inp.click and closeHover then -- 1801
		if onSound ~= nil then -- 1801
			onSound("confirm") -- 1804
		end -- 1804
		self:dismiss() -- 1805
		return "dismissed" -- 1806
	end -- 1806
	uiDraw:drawRect( -- 1810
		cardRect, -- 1810
		Color(13, 17, 27, 236) -- 1810
	) -- 1810
	drawFiligreeCorners( -- 1811
		uiInkDraw, -- 1811
		uiArt, -- 1811
		"jit_tip_frame", -- 1811
		cardX, -- 1811
		cardY, -- 1811
		cardW, -- 1811
		cardH, -- 1811
		PALETTE.amberCore, -- 1811
		0.82, -- 1811
		18, -- 1811
		true, -- 1811
		5 -- 1811
	) -- 1811
	uiDraw:drawRect( -- 1814
		closeBox, -- 1814
		Color(26, 32, 46, closeHover and 240 or 195) -- 1814
	) -- 1814
	uiInkDraw:drawRect( -- 1815
		closeBox, -- 1815
		Color(0, 0, 0, 0), -- 1815
		0.9, -- 1815
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 220) -- 1815
	) -- 1815
	texts:put( -- 1816
		"xs", -- 1816
		"知道了", -- 1816
		closeBox.x + closeBox.width * 0.5, -- 1816
		closeBox.y + closeBox.height * 0.5, -- 1816
		toColor(closeHover and PALETTE.amberCore or PALETTE.textBright), -- 1816
		0.5, -- 1816
		0.5, -- 1816
		"Center", -- 1816
		0.2, -- 1816
		0.92, -- 1816
		0.08 -- 1816
	) -- 1816
	if isReload then -- 1816
		texts:put( -- 1819
			"sm", -- 1819
			"新招 · 慢时换弹", -- 1819
			cardX + 16, -- 1819
			cardY + cardH - 23, -- 1819
			toColor(PALETTE.amberCore), -- 1819
			0, -- 1819
			0.5, -- 1819
			"Left", -- 1819
			0.8, -- 1819
			0.98, -- 1819
			0.08 -- 1819
		) -- 1819
		drawHairline( -- 1820
			uiInkDraw, -- 1820
			uiArt, -- 1820
			"jit_div", -- 1820
			cardX + cardW * 0.5, -- 1820
			cardY + cardH - 42, -- 1820
			cardW - 28, -- 1820
			PALETTE.silkDim, -- 1820
			0.5, -- 1820
			false, -- 1820
			2 -- 1820
		) -- 1820
		local pillW = math.floor((cardW - 40) / 3) -- 1822
		local pillY = cardY + 42 -- 1823
		local pillBoxes = {} -- 1824
		local i = 0 -- 1825
		do -- 1825
			i = 0 -- 1826
			while i < #RELOAD_DEMO_PATHS do -- 1826
				pillBoxes[#pillBoxes + 1] = Rect(cardX + 14 + i * (pillW + 6), pillY, pillW, 24) -- 1827
				i = i + 1 -- 1826
			end -- 1826
		end -- 1826
		local hitPill = hitRectIndex(pillBoxes, inp.pointer, inp.inside) -- 1829
		local consumed = false -- 1830
		if inp.click and hitPill >= 0 then -- 1830
			self.demoIdx = hitPill -- 1832
			self.demoManual = true -- 1833
			consumed = true -- 1834
			if onSound ~= nil then -- 1834
				onSound("hover") -- 1835
			end -- 1835
		end -- 1835
		local cycle = 2.6 -- 1838
		if not self.demoManual then -- 1838
			self.demoIdx = math.floor(self.elapsed / cycle) % #RELOAD_DEMO_PATHS -- 1840
		end -- 1840
		local demoProg = self.elapsed % cycle / cycle -- 1842
		drawReloadGridDemo( -- 1844
			uiDraw, -- 1844
			uiInkDraw, -- 1844
			uiArt, -- 1844
			uiGlow, -- 1844
			texts, -- 1844
			cardX + cardW * 0.5, -- 1844
			cardY + 134, -- 1844
			36, -- 1844
			self.demoIdx, -- 1844
			demoProg, -- 1844
			"jit_gl" -- 1844
		) -- 1844
		do -- 1844
			i = 0 -- 1846
			while i < #RELOAD_DEMO_PATHS do -- 1846
				local pb = pillBoxes[i + 1] -- 1847
				local d = RELOAD_DEMO_PATHS[i + 1] -- 1848
				local active = i == self.demoIdx -- 1849
				uiDraw:drawRect( -- 1850
					pb, -- 1850
					active and Color(28, 34, 48, 238) or Color(16, 20, 30, 195) -- 1850
				) -- 1850
				uiInkDraw:drawRect( -- 1851
					pb, -- 1851
					Color(0, 0, 0, 0), -- 1851
					active and 1.25 or 0.8, -- 1851
					toColor(d.col, active and 240 or 140) -- 1851
				) -- 1851
				texts:put( -- 1852
					"xs", -- 1852
					d.shortTag, -- 1852
					pb.x + pb.width * 0.5, -- 1852
					pb.y + pb.height * 0.5, -- 1852
					toColor(active and PALETTE.textBright or d.col), -- 1852
					0.5, -- 1852
					0.5, -- 1852
					"Center", -- 1852
					0.2, -- 1852
					0.94, -- 1852
					0.08 -- 1852
				) -- 1852
				i = i + 1 -- 1846
			end -- 1846
		end -- 1846
		local rKey = reloadKeyTextFor(inp.mode, inp.layout) -- 1855
		texts:put( -- 1856
			"xs", -- 1856
			("按 [" .. rKey) .. "] 开盘 · 左下连到右上", -- 1856
			cardX + cardW * 0.5, -- 1856
			cardY + 20, -- 1856
			toColor(PALETTE.textMid), -- 1856
			0.5, -- 1856
			0.5, -- 1856
			"Center", -- 1856
			0.3, -- 1856
			0.92, -- 1856
			0.08 -- 1856
		) -- 1856
		if consumed or inp.click and inp.inside and cardRect:containsPoint(inp.pointer) then -- 1856
			return "consumed" -- 1858
		end -- 1858
		return "none" -- 1860
	end -- 1860
	texts:put( -- 1864
		"sm", -- 1864
		"山腰工台 · 改制火铳", -- 1864
		cardX + 16, -- 1864
		cardY + cardH - 23, -- 1864
		toColor(PALETTE.amberCore), -- 1864
		0, -- 1864
		0.5, -- 1864
		"Left", -- 1864
		0.8, -- 1864
		0.98, -- 1864
		0.08 -- 1864
	) -- 1864
	drawHairline( -- 1865
		uiInkDraw, -- 1865
		uiArt, -- 1865
		"jit_div", -- 1865
		cardX + cardW * 0.5, -- 1865
		cardY + cardH - 42, -- 1865
		cardW - 28, -- 1865
		PALETTE.silkDim, -- 1865
		0.5, -- 1865
		false, -- 1865
		2 -- 1865
	) -- 1865
	local row1Y = cardY + cardH - 86 -- 1867
	local row2Y = cardY + cardH - 144 -- 1868
	local function drawRecipeRow(ry, matSlot, wepSlot, label, accent, key) -- 1869
		uiDraw:drawRect( -- 1870
			Rect(cardX + 14, ry - 22, cardW - 28, 46), -- 1870
			Color(18, 22, 32, 220) -- 1870
		) -- 1870
		uiInkDraw:drawRect( -- 1871
			Rect(cardX + 14, ry - 22, cardW - 28, 46), -- 1871
			Color(0, 0, 0, 0), -- 1871
			0.9, -- 1871
			toColor(accent, 155) -- 1871
		) -- 1871
		uiArt:tryPlace( -- 1872
			matSlot, -- 1872
			key .. "_m", -- 1872
			cardX + 38, -- 1872
			ry, -- 1872
			24, -- 1872
			30, -- 1872
			{layer = 4} -- 1872
		) -- 1872
		drawArrowSegment( -- 1873
			uiInkDraw, -- 1873
			cardX + 58, -- 1873
			ry, -- 1873
			cardX + 82, -- 1873
			ry, -- 1873
			toColor(accent, 230), -- 1873
			1.6 -- 1873
		) -- 1873
		uiArt:tryPlace( -- 1874
			wepSlot, -- 1874
			key .. "_w", -- 1874
			cardX + 124, -- 1874
			ry, -- 1874
			64, -- 1874
			24, -- 1874
			{layer = 4} -- 1874
		) -- 1874
		texts:put( -- 1875
			"xs", -- 1875
			label, -- 1875
			cardX + 168, -- 1875
			ry, -- 1875
			toColor(accent), -- 1875
			0, -- 1875
			0.5, -- 1875
			"Left", -- 1875
			0.3, -- 1875
			0.96, -- 1875
			0.08 -- 1875
		) -- 1875
	end -- 1869
	drawRecipeRow( -- 1877
		row1Y, -- 1877
		"fe_icon_wood_tally", -- 1877
		"fe_weapon_lantern_gun", -- 1877
		"引路灯铳 · 强灯纹", -- 1877
		PALETTE.amberCore, -- 1877
		"jit_cr_1" -- 1877
	) -- 1877
	drawRecipeRow( -- 1878
		row2Y, -- 1878
		"fe_icon_bell_tally", -- 1878
		"fe_weapon_echo_gun", -- 1878
		"回声铳 · 强铃纹", -- 1878
		PALETTE.cyanCore, -- 1878
		"jit_cr_2" -- 1878
	) -- 1878
	local interKey = getActiveTarget():keyTagFor("interact", inp.mode, inp.layout) -- 1880
	texts:put( -- 1881
		"xs", -- 1881
		("走近工台按 [" .. interKey) .. "] 改制并当场试射", -- 1881
		cardX + cardW * 0.5, -- 1881
		cardY + 24, -- 1881
		toColor(PALETTE.textMid), -- 1881
		0.5, -- 1881
		0.5, -- 1881
		"Center", -- 1881
		0.3, -- 1881
		0.92, -- 1881
		0.08 -- 1881
	) -- 1881
	if inp.click and inp.inside and cardRect:containsPoint(inp.pointer) then -- 1881
		return "consumed" -- 1884
	end -- 1884
	return "none" -- 1886
end -- 1770
return ____exports -- 1770
