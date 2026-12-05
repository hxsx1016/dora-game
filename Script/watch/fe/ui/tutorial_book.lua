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
}}, {shortTag = "灯·穿墙", title = "过灯纹 → 穿透掩体破障", col = PALETTE.amberCore, cells = { -- 100
	0, -- 100
	1, -- 100
	2, -- 100
	5, -- 100
	8 -- 100
}}, {shortTag = "推·击退", title = "绕边缘 → 强力击退破阵", col = PALETTE.rouge, cells = { -- 101
	0, -- 101
	3, -- 101
	6, -- 101
	7, -- 101
	8 -- 101
}}} -- 101
local function hitRectIndex(boxes, ptr, inside) -- 104
	if not inside then -- 105
		return -1 -- 105
	end -- 105
	local i = 0 -- 106
	do -- 106
		i = 0 -- 107
		while i < #boxes do -- 107
			if boxes[i + 1]:containsPoint(ptr) then -- 108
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
	if width == nil then -- 155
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
	if len < 4 then -- 161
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
	if alpha == nil then -- 210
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
	if ok then -- 216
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
	if pulse == nil then -- 232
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
			if frac <= 0.01 then -- 309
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
			if cid == 4 then -- 321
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
			elseif cid == 2 then -- 323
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
			elseif cid == 6 then -- 325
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
			elseif cid == 0 then -- 327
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
			elseif cid == 8 then -- 330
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
	if mode == "touch" then -- 338
		return "换弹钮" -- 338
	end -- 338
	if mode == "gamepad" then -- 339
		return layout == "nintendo" and "A / R3" or "B / R3" -- 339
	end -- 339
	return "Q / 右键" -- 340
end -- 337
local function actionKeyTextFor(action, mode, layout) -- 343
	local target = getActiveTarget() -- 344
	if action == "move" then -- 345
		return mode == "kbm" and "WASD" or "左摇杆" -- 345
	end -- 345
	if action == "cover" then -- 346
		if mode == "touch" then -- 347
			return "掩体 / 内圈" -- 347
		end -- 347
		return target:keyTagFor("cover", mode, layout) -- 348
	end -- 348
	if action == "fire" then -- 350
		if mode == "kbm" then -- 351
			return "鼠标左键" -- 351
		end -- 351
		if mode == "touch" then -- 352
			return "拖屏 / 开火" -- 352
		end -- 352
		return target:keyTagFor("fire", mode, layout) -- 353
	end -- 353
	if action == "interact" then -- 355
		return target:keyTagFor("interact", mode, layout) -- 355
	end -- 355
	if action == "jump" then -- 356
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
	if defaultMode ~= nil then -- 379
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
	if backLabel == nil then -- 400
		backLabel = "返回标题" -- 400
	end -- 400
	self.time = self.time + math.min( -- 403
		0.05, -- 403
		math.max(0, inp.dt) -- 403
	) -- 403
	local target = getActiveTarget() -- 404
	local modeTabs = target.controlsGuideTabs -- 405
	local hasMultiModes = #modeTabs > 1 -- 406
	if not self.modeTabManual or __TS__ArrayFindIndex( -- 407
		modeTabs, -- 407
		function(____, t) return t.mode == self.modeTab end -- 407
	) < 0 then -- 407
		self.modeTab = __TS__ArrayFindIndex( -- 408
			modeTabs, -- 408
			function(____, t) return t.mode == inp.mode end -- 408
		) >= 0 and inp.mode or modeTabs[1].mode -- 408
	end -- 408
	if self.showReloadOverlay then -- 412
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
	local marginX = math.max( -- 417
		56, -- 417
		44 + math.max(inp.safe.left, inp.safe.right) -- 417
	) -- 417
	local topHeadY = h - 50 - inp.safe.top * 0.35 -- 418
	local modeTabW = 72 -- 421
	local modeTabH = 26 -- 422
	local modeTabGap = 8 -- 423
	local modeBoxes = {} -- 424
	local ctaW = canLaunchStage and 162 or 0 -- 425
	local ctaH = 34 -- 426
	local ctaX = w - marginX - ctaW -- 427
	local ctaY = topHeadY - ctaH * 0.5 -- 428
	local ctaBox = Rect(ctaX, ctaY, ctaW, ctaH) -- 429
	local ctaHover = canLaunchStage and inp.inside and ctaBox:containsPoint(inp.pointer) -- 430
	if hasMultiModes then -- 432
		local totalModeW = modeTabW * #modeTabs + modeTabGap * (#modeTabs - 1) -- 433
		local rightAnchor = canLaunchStage and ctaX - 16 or w - marginX -- 434
		local modeStartX = rightAnchor - totalModeW -- 435
		local modeY = topHeadY - modeTabH * 0.5 -- 436
		local k = 0 -- 437
		do -- 437
			k = 0 -- 438
			while k < #modeTabs do -- 438
				modeBoxes[#modeBoxes + 1] = Rect(modeStartX + (modeTabW + modeTabGap) * k, modeY, modeTabW, modeTabH) -- 439
				k = k + 1 -- 438
			end -- 438
		end -- 438
	end -- 438
	local hitMode = hitRectIndex(modeBoxes, inp.pointer, inp.inside) -- 442
	if hasMultiModes then -- 443
		if inp.click and hitMode >= 0 then -- 444
			if self.modeTab ~= modeTabs[hitMode + 1].mode and onSound ~= nil then -- 445
				onSound("toggle") -- 445
			end -- 445
			self.modeTab = modeTabs[hitMode + 1].mode -- 446
			self.modeTabManual = true -- 447
		elseif inp.prevTab then -- 448
			local cur = __TS__ArrayFindIndex( -- 449
				modeTabs, -- 449
				function(____, t) return t.mode == self.modeTab end -- 449
			) -- 449
			self.modeTab = modeTabs[((cur >= 0 and cur or 0) + #modeTabs - 1) % #modeTabs + 1].mode -- 450
			self.modeTabManual = true -- 451
			if onSound ~= nil then -- 452
				onSound("toggle") -- 452
			end -- 452
		elseif inp.nextTab then -- 453
			local cur = __TS__ArrayFindIndex( -- 454
				modeTabs, -- 454
				function(____, t) return t.mode == self.modeTab end -- 454
			) -- 454
			self.modeTab = modeTabs[((cur >= 0 and cur or 0) + 1) % #modeTabs + 1].mode -- 455
			self.modeTabManual = true -- 456
			if onSound ~= nil then -- 457
				onSound("toggle") -- 457
			end -- 457
		end -- 457
	end -- 457
	local pageBarY = topHeadY - 56 -- 462
	local pageCount = #____exports.TUTORIAL_BOOK_PAGES -- 463
	local pageGap = 12 -- 464
	local pageBarW = math.min(w - marginX * 2, 640) -- 465
	local pageTabW = (pageBarW - pageGap * (pageCount - 1)) / pageCount -- 466
	local pageStartX = marginX -- 467
	local pageBoxes = {} -- 468
	local pi = 0 -- 469
	do -- 469
		pi = 0 -- 470
		while pi < pageCount do -- 470
			pageBoxes[#pageBoxes + 1] = Rect(pageStartX + pi * (pageTabW + pageGap), pageBarY, pageTabW, 30) -- 471
			pi = pi + 1 -- 470
		end -- 470
	end -- 470
	local hitPage = hitRectIndex(pageBoxes, inp.pointer, inp.inside) -- 473
	local footerY = 32 + inp.safe.bottom * 0.4 -- 476
	local backBox = Rect(marginX - 4, footerY - 6, 210, 38) -- 477
	local backHover = inp.inside and backBox:containsPoint(inp.pointer) -- 478
	local navBtnW = 104 -- 479
	local navBtnH = 30 -- 480
	local prevBox = Rect(w * 0.5 - navBtnW - 34, footerY - 2, navBtnW, navBtnH) -- 481
	local nextBox = Rect(w * 0.5 + 34, footerY - 2, navBtnW, navBtnH) -- 482
	local prevHover = inp.inside and prevBox:containsPoint(inp.pointer) -- 483
	local nextHover = inp.inside and nextBox:containsPoint(inp.pointer) -- 484
	local showReloadBtn = not canLaunchStage and inp.allowReloadCheatSheet == true -- 487
	local reloadBtnW = 122 -- 488
	local reloadBtnBox = Rect(w - marginX - reloadBtnW, footerY - 2, reloadBtnW, 30) -- 489
	local reloadBtnHover = showReloadBtn and inp.inside and reloadBtnBox:containsPoint(inp.pointer) -- 490
	if inp.back or inp.rightClick or inp.click and backHover then -- 493
		if onSound ~= nil then -- 494
			onSound("back") -- 494
		end -- 494
		return "back" -- 495
	end -- 495
	if canLaunchStage and inp.click and ctaHover then -- 497
		if onSound ~= nil then -- 498
			onSound("start") -- 498
		end -- 498
		return "startTutorial" -- 499
	end -- 499
	if showReloadBtn and inp.click and reloadBtnHover then -- 501
		self.showReloadOverlay = true -- 502
		self.reloadDemoManual = false -- 503
		if onSound ~= nil then -- 504
			onSound("confirm") -- 504
		end -- 504
		return "none" -- 505
	end -- 505
	if inp.click and hitPage >= 0 then -- 507
		if self.page ~= hitPage and onSound ~= nil then -- 508
			onSound("hover") -- 508
		end -- 508
		self.page = hitPage -- 509
	elseif inp.left or inp.swipeRight or inp.wheelY > 0.25 or inp.click and prevHover then -- 510
		self.page = (self.page + pageCount - 1) % pageCount -- 511
		if onSound ~= nil then -- 512
			onSound("hover") -- 512
		end -- 512
	elseif inp.right or inp.swipeLeft or inp.wheelY < -0.25 or inp.click and nextHover then -- 513
		self.page = (self.page + 1) % pageCount -- 514
		if onSound ~= nil then -- 515
			onSound("hover") -- 515
		end -- 515
	elseif inp.confirm and not (inp.click and (hitMode >= 0 or hitPage >= 0 or prevHover or nextHover or ctaHover or reloadBtnHover)) then -- 516
		local suppressPage1ClickConfirm = self.page == 0 and inp.click -- 518
		if not suppressPage1ClickConfirm then -- 519
			if self.page < pageCount - 1 then -- 520
				self.page = self.page + 1 -- 521
				if onSound ~= nil then -- 522
					onSound("hover") -- 522
				end -- 522
			elseif canLaunchStage then -- 523
				if onSound ~= nil then -- 524
					onSound("start") -- 524
				end -- 524
				return "startTutorial" -- 525
			else -- 525
				if onSound ~= nil then -- 527
					onSound("back") -- 527
				end -- 527
				return "back" -- 528
			end -- 528
		end -- 528
	end -- 528
	uiDraw:drawRect( -- 534
		Rect(0, 0, w, h), -- 534
		Color(9, 12, 19, 228) -- 534
	) -- 534
	texts:put( -- 535
		"banner", -- 535
		"新手教程", -- 535
		marginX, -- 535
		topHeadY, -- 535
		toColor(PALETTE.textBright), -- 535
		0, -- 535
		0.5, -- 535
		"Left", -- 535
		4, -- 535
		0.98, -- 535
		0.1 -- 535
	) -- 535
	local curPageMeta = ____exports.TUTORIAL_BOOK_PAGES[self.page + 1] -- 536
	texts:put( -- 537
		"xs", -- 537
		curPageMeta.fullTitle, -- 537
		marginX + 208, -- 537
		topHeadY - 3, -- 537
		toColor(PALETTE.amberCore), -- 537
		0, -- 537
		0.5, -- 537
		"Left", -- 537
		1, -- 537
		0.92, -- 537
		0.08 -- 537
	) -- 537
	drawHairline( -- 538
		uiInkDraw, -- 538
		uiArt, -- 538
		"tut_top_line", -- 538
		w * 0.5, -- 538
		topHeadY - 23, -- 538
		w - marginX * 2, -- 538
		PALETTE.silkDim, -- 538
		0.55, -- 538
		false, -- 538
		2 -- 538
	) -- 538
	if hasMultiModes then -- 541
		local ti = 0 -- 542
		do -- 542
			ti = 0 -- 543
			while ti < #modeBoxes do -- 543
				local tb = modeBoxes[ti + 1] -- 544
				local active = self.modeTab == modeTabs[ti + 1].mode -- 545
				local hover = hitMode == ti -- 546
				uiDraw:drawRect( -- 547
					tb, -- 547
					active and toColor(PALETTE.cyanDim, 145) or Color(14, 18, 28, hover and 190 or 135) -- 547
				) -- 547
				uiInkDraw:drawRect( -- 548
					tb, -- 549
					Color(0, 0, 0, 0), -- 550
					0.95, -- 551
					toColor(active and PALETTE.cyanCore or (hover and PALETTE.textBright or PALETTE.silkDim), active and 235 or 150) -- 552
				) -- 552
				texts:put( -- 554
					"xs", -- 554
					modeTabs[ti + 1].label, -- 554
					tb.x + tb.width * 0.5, -- 554
					tb.y + tb.height * 0.5, -- 554
					toColor(active and PALETTE.textBright or PALETTE.textMid), -- 554
					0.5, -- 554
					0.5, -- 554
					"Center", -- 554
					0.6, -- 554
					active and 0.98 or 0.84, -- 554
					0.08 -- 554
				) -- 554
				ti = ti + 1 -- 543
			end -- 543
		end -- 543
	end -- 543
	if canLaunchStage then -- 559
		local breathe = 0.78 + 0.22 * math.sin(self.time * 3) -- 560
		fillRadialGlow( -- 561
			uiGlow, -- 561
			ctaX + ctaW * 0.5, -- 561
			ctaY + ctaH * 0.5, -- 561
			ctaW * 0.62, -- 561
			28, -- 561
			toColor(PALETTE.rouge, (ctaHover and 88 or 50) * breathe), -- 561
			Color(182, 58, 56, 0), -- 561
			12 -- 561
		) -- 561
		uiDraw:drawRect( -- 562
			ctaBox, -- 562
			toColor(ctaHover and PALETTE.rouge or PALETTE.rougeSoft, ctaHover and 238 or 208) -- 562
		) -- 562
		uiInkDraw:drawRect( -- 563
			ctaBox, -- 563
			Color(0, 0, 0, 0), -- 563
			1.25, -- 563
			toColor(PALETTE.crimsonCore, 238) -- 563
		) -- 563
		texts:put( -- 564
			"sm", -- 564
			"开始新手演练", -- 564
			ctaX + ctaW * 0.5, -- 564
			ctaY + ctaH * 0.5, -- 564
			toColor(PALETTE.sealText), -- 564
			0.5, -- 564
			0.5, -- 564
			"Center", -- 564
			1.4, -- 564
			1, -- 564
			0.08 -- 564
		) -- 564
	end -- 564
	do -- 564
		pi = 0 -- 568
		while pi < pageCount do -- 568
			local pb = pageBoxes[pi + 1] -- 569
			local active = self.page == pi -- 570
			local hover = hitPage == pi -- 571
			uiDraw:drawRect( -- 572
				pb, -- 572
				active and toColor(PALETTE.rougeSoft, 168) or Color(14, 18, 28, hover and 185 or 138) -- 572
			) -- 572
			uiInkDraw:drawRect( -- 573
				pb, -- 574
				Color(0, 0, 0, 0), -- 575
				active and 1.3 or 0.8, -- 576
				toColor(active and PALETTE.rouge or (hover and PALETTE.silkLine or PALETTE.silkDim), active and 240 or 145) -- 577
			) -- 577
			texts:put( -- 579
				"xs", -- 579
				____exports.TUTORIAL_BOOK_PAGES[pi + 1].shortTitle, -- 579
				pb.x + pb.width * 0.5, -- 579
				pb.y + pb.height * 0.5, -- 579
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 579
				0.5, -- 579
				0.5, -- 579
				"Center", -- 579
				0.8, -- 579
				active and 1 or 0.86, -- 579
				0.08 -- 579
			) -- 579
			pi = pi + 1 -- 568
		end -- 568
	end -- 568
	local areaY = 78 + inp.safe.bottom * 0.4 -- 583
	local areaH = math.max(300, pageBarY - 12 - areaY) -- 584
	local areaW = w - marginX * 2 -- 585
	local stageRect = Rect(marginX, areaY, areaW, areaH) -- 586
	if self.page == 0 then -- 588
		self:drawPage1Controls( -- 589
			inp, -- 589
			uiDraw, -- 589
			uiInkDraw, -- 589
			uiArt, -- 589
			uiGlow, -- 589
			texts, -- 589
			stageRect, -- 589
			self.modeTab, -- 589
			inp.layout, -- 589
			onSound -- 589
		) -- 589
	elseif self.page == 1 then -- 590
		self:drawPage2Basics( -- 591
			uiDraw, -- 591
			uiInkDraw, -- 591
			uiArt, -- 591
			uiGlow, -- 591
			texts, -- 591
			stageRect, -- 591
			self.modeTab -- 591
		) -- 591
	elseif self.page == 2 then -- 592
		self:drawPage3Combat( -- 593
			uiDraw, -- 593
			uiInkDraw, -- 593
			uiArt, -- 593
			uiGlow, -- 593
			texts, -- 593
			stageRect, -- 593
			self.modeTab, -- 593
			inp.layout -- 593
		) -- 593
	else -- 593
		self:drawPage4Stealth( -- 595
			uiDraw, -- 595
			uiInkDraw, -- 595
			uiArt, -- 595
			uiGlow, -- 595
			texts, -- 595
			stageRect, -- 595
			self.modeTab, -- 595
			inp.layout -- 595
		) -- 595
	end -- 595
	local backKey = inp.mode == "gamepad" and target:keyTagFor("back", "gamepad", inp.layout) or (inp.mode == "touch" and "返回" or "ESC / 右键") -- 599
	local backKeyW = inp.mode == "touch" and 64 or 96 -- 602
	drawSilkKeycap( -- 603
		uiInkDraw, -- 603
		texts, -- 603
		marginX, -- 603
		footerY + 1, -- 603
		backKeyW, -- 603
		24, -- 603
		backKey, -- 603
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 603
		0.94, -- 603
		backHover -- 603
	) -- 603
	texts:put( -- 604
		"sm", -- 604
		backLabel, -- 604
		marginX + backKeyW + 10, -- 604
		footerY + 13, -- 604
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 604
		0, -- 604
		0.5, -- 604
		"Left", -- 604
		1.2, -- 604
		0.94, -- 604
		0.08 -- 604
	) -- 604
	uiDraw:drawRect( -- 606
		prevBox, -- 606
		Color(16, 20, 30, prevHover and 220 or 165) -- 606
	) -- 606
	uiInkDraw:drawRect( -- 607
		prevBox, -- 607
		Color(0, 0, 0, 0), -- 607
		0.9, -- 607
		toColor(prevHover and PALETTE.amberCore or PALETTE.silkDim, prevHover and 225 or 145) -- 607
	) -- 607
	texts:put( -- 608
		"xs", -- 608
		"< 上一页", -- 608
		prevBox.x + prevBox.width * 0.5, -- 608
		prevBox.y + prevBox.height * 0.5, -- 608
		toColor(prevHover and PALETTE.amberCore or PALETTE.textMid), -- 608
		0.5, -- 608
		0.5, -- 608
		"Center", -- 608
		0.6, -- 608
		0.95, -- 608
		0.08 -- 608
	) -- 608
	texts:put( -- 609
		"sm", -- 609
		(tostring(self.page + 1) .. " / ") .. tostring(pageCount), -- 609
		w * 0.5, -- 609
		footerY + 13, -- 609
		toColor(PALETTE.textBright), -- 609
		0.5, -- 609
		0.5, -- 609
		"Center", -- 609
		0.8, -- 609
		0.95, -- 609
		0.08 -- 609
	) -- 609
	uiDraw:drawRect( -- 610
		nextBox, -- 610
		Color(16, 20, 30, nextHover and 220 or 165) -- 610
	) -- 610
	uiInkDraw:drawRect( -- 611
		nextBox, -- 611
		Color(0, 0, 0, 0), -- 611
		0.9, -- 611
		toColor(nextHover and PALETTE.amberCore or PALETTE.silkDim, nextHover and 225 or 145) -- 611
	) -- 611
	texts:put( -- 612
		"xs", -- 612
		"下一页 >", -- 612
		nextBox.x + nextBox.width * 0.5, -- 612
		nextBox.y + nextBox.height * 0.5, -- 612
		toColor(nextHover and PALETTE.amberCore or PALETTE.textMid), -- 612
		0.5, -- 612
		0.5, -- 612
		"Center", -- 612
		0.6, -- 612
		0.95, -- 612
		0.08 -- 612
	) -- 612
	if showReloadBtn then -- 614
		uiDraw:drawRect( -- 615
			reloadBtnBox, -- 615
			Color(26, 24, 20, reloadBtnHover and 235 or 190) -- 615
		) -- 615
		uiInkDraw:drawRect( -- 616
			reloadBtnBox, -- 616
			Color(0, 0, 0, 0), -- 616
			1, -- 616
			toColor(reloadBtnHover and PALETTE.amberCore or PALETTE.amber, 220) -- 616
		) -- 616
		texts:put( -- 617
			"xs", -- 617
			"3×3 换弹图解", -- 617
			reloadBtnBox.x + reloadBtnBox.width * 0.5, -- 617
			reloadBtnBox.y + reloadBtnBox.height * 0.5, -- 617
			toColor(PALETTE.amberCore), -- 617
			0.5, -- 617
			0.5, -- 617
			"Center", -- 617
			0.4, -- 617
			0.96, -- 617
			0.08 -- 617
		) -- 617
	else -- 617
		local rightNote = canLaunchStage and (hasMultiModes and "左右翻页 · LB/RB 切端 · 随时点右上实操" or "左右键或滚轮翻页 · 点右上立刻实操") or "暂歇可随时查阅 · 返回标题可进演练" -- 619
		texts:put( -- 622
			"xs", -- 622
			rightNote, -- 622
			w - marginX, -- 622
			footerY + 13, -- 622
			toColor(PALETTE.textDim), -- 622
			1, -- 622
			0.5, -- 622
			"Right", -- 622
			0.5, -- 622
			0.86, -- 622
			0.08 -- 622
		) -- 622
	end -- 622
	return "none" -- 625
end -- 390
function TutorialBookRenderer.prototype.drawReloadCheatSheetOverlay(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, onSound) -- 629
	local cardW = math.min(620, w - 96) -- 640
	local cardH = math.min(390, h - 120) -- 641
	local cx = (w - cardW) * 0.5 -- 642
	local cy = (h - cardH) * 0.5 -- 643
	local closeBox = Rect(cx + cardW - 102, cy + cardH - 46, 82, 28) -- 644
	local closeHover = inp.inside and closeBox:containsPoint(inp.pointer) -- 645
	local pillW = math.floor((cardW - 88) / 3) -- 648
	local pillH = 30 -- 649
	local pillY = cy + 62 -- 650
	local pillBoxes = {} -- 651
	local i = 0 -- 652
	do -- 652
		i = 0 -- 653
		while i < #RELOAD_DEMO_PATHS do -- 653
			pillBoxes[#pillBoxes + 1] = Rect(cx + 32 + i * (pillW + 12), pillY, pillW, pillH) -- 654
			i = i + 1 -- 653
		end -- 653
	end -- 653
	local hitPill = hitRectIndex(pillBoxes, inp.pointer, inp.inside) -- 656
	if inp.back or inp.rightClick or inp.click and closeHover then -- 658
		self.showReloadOverlay = false -- 659
		if onSound ~= nil then -- 660
			onSound("back") -- 660
		end -- 660
		return -- 661
	end -- 661
	if inp.click and hitPill >= 0 then -- 663
		self.reloadDemoIdx = hitPill -- 664
		self.reloadDemoManual = true -- 665
		if onSound ~= nil then -- 666
			onSound("hover") -- 666
		end -- 666
	elseif inp.left then -- 667
		self.reloadDemoIdx = (self.reloadDemoIdx + #RELOAD_DEMO_PATHS - 1) % #RELOAD_DEMO_PATHS -- 668
		self.reloadDemoManual = true -- 669
		if onSound ~= nil then -- 670
			onSound("hover") -- 670
		end -- 670
	elseif inp.right then -- 671
		self.reloadDemoIdx = (self.reloadDemoIdx + 1) % #RELOAD_DEMO_PATHS -- 672
		self.reloadDemoManual = true -- 673
		if onSound ~= nil then -- 674
			onSound("hover") -- 674
		end -- 674
	end -- 674
	local cycle = 2.8 -- 677
	if not self.reloadDemoManual then -- 678
		self.reloadDemoIdx = math.floor(self.time / cycle) % #RELOAD_DEMO_PATHS -- 679
	end -- 679
	local demoProg = self.time % cycle / cycle -- 681
	local activeDemo = RELOAD_DEMO_PATHS[self.reloadDemoIdx + 1] -- 682
	uiDraw:drawRect( -- 684
		Rect(0, 0, w, h), -- 684
		Color(7, 10, 16, 210) -- 684
	) -- 684
	uiDraw:drawRect( -- 685
		Rect(cx, cy, cardW, cardH), -- 685
		Color(14, 18, 28, 246) -- 685
	) -- 685
	drawFiligreeCorners( -- 686
		uiInkDraw, -- 686
		uiArt, -- 686
		"tut_reload_ov", -- 686
		cx, -- 686
		cy, -- 686
		cardW, -- 686
		cardH, -- 686
		PALETTE.amberCore, -- 686
		0.85, -- 686
		26, -- 686
		true, -- 686
		5 -- 686
	) -- 686
	texts:put( -- 688
		"md", -- 688
		"慢时 3×3 换弹盘速查", -- 688
		cx + 28, -- 688
		cy + cardH - 32, -- 688
		toColor(PALETTE.textBright), -- 688
		0, -- 688
		0.5, -- 688
		"Left", -- 688
		1.4, -- 688
		0.98, -- 688
		0.08 -- 688
	) -- 688
	uiDraw:drawRect( -- 689
		closeBox, -- 689
		Color(24, 28, 40, closeHover and 235 or 185) -- 689
	) -- 689
	uiInkDraw:drawRect( -- 690
		closeBox, -- 690
		Color(0, 0, 0, 0), -- 690
		0.95, -- 690
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 220) -- 690
	) -- 690
	texts:put( -- 691
		"xs", -- 691
		"返回图解", -- 691
		closeBox.x + closeBox.width * 0.5, -- 691
		closeBox.y + closeBox.height * 0.5, -- 691
		toColor(PALETTE.textBright), -- 691
		0.5, -- 691
		0.5, -- 691
		"Center", -- 691
		0.4, -- 691
		0.94, -- 691
		0.08 -- 691
	) -- 691
	drawHairline( -- 692
		uiInkDraw, -- 692
		uiArt, -- 692
		"tut_reload_div", -- 692
		w * 0.5, -- 692
		cy + cardH - 54, -- 692
		cardW - 56, -- 692
		PALETTE.silkDim, -- 692
		0.55, -- 692
		false, -- 692
		2 -- 692
	) -- 692
	texts:put( -- 695
		"sm", -- 695
		activeDemo.title, -- 695
		w * 0.5, -- 695
		cy + cardH - 78, -- 695
		toColor(activeDemo.col), -- 695
		0.5, -- 695
		0.5, -- 695
		"Center", -- 695
		0.6, -- 695
		0.98, -- 695
		0.08 -- 695
	) -- 695
	drawReloadGridDemo( -- 696
		uiDraw, -- 696
		uiInkDraw, -- 696
		uiArt, -- 696
		uiGlow, -- 696
		texts, -- 696
		w * 0.5, -- 696
		cy + cardH * 0.5 + 4, -- 696
		46, -- 696
		self.reloadDemoIdx, -- 696
		demoProg, -- 696
		"tut_ov_gl" -- 696
	) -- 696
	do -- 696
		i = 0 -- 699
		while i < #RELOAD_DEMO_PATHS do -- 699
			local pb = pillBoxes[i + 1] -- 700
			local active = i == self.reloadDemoIdx -- 701
			local d = RELOAD_DEMO_PATHS[i + 1] -- 702
			uiDraw:drawRect( -- 703
				pb, -- 703
				active and Color(28, 34, 48, 238) or Color(16, 20, 30, 190) -- 703
			) -- 703
			uiInkDraw:drawRect( -- 704
				pb, -- 704
				Color(0, 0, 0, 0), -- 704
				active and 1.35 or 0.85, -- 704
				toColor(d.col, active and 240 or 135) -- 704
			) -- 704
			texts:put( -- 705
				"xs", -- 705
				d.shortTag, -- 705
				pb.x + pb.width * 0.5, -- 705
				pb.y + pb.height * 0.5, -- 705
				toColor(active and PALETTE.textBright or d.col), -- 705
				0.5, -- 705
				0.5, -- 705
				"Center", -- 705
				0.4, -- 705
				0.96, -- 705
				0.08 -- 705
			) -- 705
			i = i + 1 -- 699
		end -- 699
	end -- 699
	local rKey = reloadKeyTextFor(self.modeTab, inp.layout) -- 708
	texts:put( -- 709
		"xs", -- 709
		("按 [" .. rKey) .. "] 开盘降速 · 一笔从左下连至右上", -- 709
		w * 0.5, -- 709
		cy + 28, -- 709
		toColor(PALETTE.textMid), -- 709
		0.5, -- 709
		0.5, -- 709
		"Center", -- 709
		0.4, -- 709
		0.92, -- 709
		0.08 -- 709
	) -- 709
end -- 629
function TutorialBookRenderer.prototype.drawPage1Controls(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout, onSound) -- 713
	local gap = 18 -- 725
	local leftW = math.floor(stage.width * 0.64 + 0.5) -- 726
	local rightW = stage.width - leftW - gap -- 727
	local left = Rect(stage.x, stage.y, leftW, stage.height) -- 728
	local right = Rect(stage.x + leftW + gap, stage.y, rightW, stage.height) -- 729
	if inp.up then -- 732
		self.selectedActionIdx = (self.selectedActionIdx + #ACTION_SPECS - 1) % #ACTION_SPECS -- 733
		self.actionManual = true -- 734
		if onSound ~= nil then -- 735
			onSound("hover") -- 735
		end -- 735
	elseif inp.down then -- 736
		self.selectedActionIdx = (self.selectedActionIdx + 1) % #ACTION_SPECS -- 737
		self.actionManual = true -- 738
		if onSound ~= nil then -- 739
			onSound("hover") -- 739
		end -- 739
	elseif not self.actionManual then -- 740
		self.selectedActionIdx = math.floor(self.time / 3.4) % #ACTION_SPECS -- 741
	end -- 741
	uiDraw:drawRect( -- 745
		left, -- 745
		Color(14, 18, 27, 224) -- 745
	) -- 745
	drawFiligreeCorners( -- 746
		uiInkDraw, -- 746
		uiArt, -- 746
		"tut_p1_l", -- 746
		left.x, -- 746
		left.y, -- 746
		left.width, -- 746
		left.height, -- 746
		PALETTE.silkDim, -- 746
		0.65, -- 746
		22, -- 746
		true, -- 746
		2 -- 746
	) -- 746
	uiDraw:drawRect( -- 747
		right, -- 747
		Color(14, 18, 27, 232) -- 747
	) -- 747
	drawFiligreeCorners( -- 748
		uiInkDraw, -- 748
		uiArt, -- 748
		"tut_p1_r", -- 748
		right.x, -- 748
		right.y, -- 748
		right.width, -- 748
		right.height, -- 748
		PALETTE.amberDim, -- 748
		0.72, -- 748
		22, -- 748
		true, -- 748
		2 -- 748
	) -- 748
	local hotspots = {} -- 750
	local cx = left.x + left.width * 0.5 -- 751
	local cy = left.y + left.height * 0.5 -- 752
	if mode == "kbm" then -- 755
		local ks = math.max( -- 756
			40, -- 756
			math.min( -- 756
				50, -- 756
				math.floor(left.width * 0.068) -- 756
			) -- 756
		) -- 756
		local kg = 8 -- 757
		local kbX = left.x + math.max( -- 758
			28, -- 758
			math.floor(left.width * 0.06 + 0.5) -- 758
		) -- 758
		local kbY = cy - ks * 1.45 -- 759
		local wasdRect = Rect(kbX, kbY + ks + kg, (ks + kg) * 3 - kg, (ks + kg) * 2 - kg) -- 760
		local eRect = Rect(kbX + (ks + kg) * 2, kbY + (ks + kg) * 2, ks, ks) -- 761
		local fRect = Rect(kbX + (ks + kg) * 3, kbY + ks + kg, ks, ks) -- 762
		local shiftRect = Rect( -- 763
			kbX, -- 763
			kbY, -- 763
			math.floor(ks * 1.55 + 0.5), -- 763
			ks - 4 -- 763
		) -- 763
		local ctrlRect = Rect( -- 764
			kbX + math.floor(ks * 1.55 + 0.5) + kg, -- 764
			kbY, -- 764
			math.floor(ks * 1.25 + 0.5), -- 764
			ks - 4 -- 764
		) -- 764
		local spaceRect = Rect( -- 765
			kbX + math.floor(ks * 2.8 + 0.5) + kg * 2, -- 765
			kbY, -- 765
			math.floor(ks * 1.5 + 0.5), -- 765
			ks - 4 -- 765
		) -- 765
		local mx = left.x + left.width - math.max( -- 766
			194, -- 766
			math.floor(left.width * 0.28 + 0.5) -- 766
		) -- 766
		local my = cy - 68 -- 767
		local mw = 96 -- 768
		local mh = 142 -- 769
		local lmbRect = Rect(mx + 2, my + mh * 0.5, mw * 0.5 - 3, mh * 0.48) -- 770
		local rmbRect = Rect(mx + mw * 0.5 + 1, my + mh * 0.5, mw * 0.5 - 3, mh * 0.48) -- 771
		hotspots[#hotspots + 1] = {rect = eRect, actionIdx = 3} -- 774
		hotspots[#hotspots + 1] = {rect = fRect, actionIdx = 2} -- 775
		hotspots[#hotspots + 1] = {rect = wasdRect, actionIdx = 0} -- 776
		hotspots[#hotspots + 1] = {rect = shiftRect, actionIdx = 1} -- 777
		hotspots[#hotspots + 1] = {rect = ctrlRect, actionIdx = 5} -- 778
		hotspots[#hotspots + 1] = {rect = spaceRect, actionIdx = 4} -- 779
		hotspots[#hotspots + 1] = {rect = lmbRect, actionIdx = 2} -- 780
		hotspots[#hotspots + 1] = {rect = rmbRect, actionIdx = 3} -- 781
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 783
		local sel = self.selectedActionIdx -- 784
		local moveOn = sel == 0 -- 787
		local covOn = sel == 1 -- 788
		local fireOn = sel == 2 -- 789
		local intOn = sel == 3 -- 790
		local jmpOn = sel == 4 -- 791
		local crcOn = sel == 5 -- 792
		drawKeyBox( -- 794
			uiDraw, -- 794
			uiInkDraw, -- 794
			texts, -- 794
			kbX + ks + kg, -- 794
			kbY + (ks + kg) * 2, -- 794
			ks, -- 794
			ks, -- 794
			"W", -- 794
			PALETTE.cyanCore, -- 794
			moveOn -- 794
		) -- 794
		drawKeyBox( -- 795
			uiDraw, -- 795
			uiInkDraw, -- 795
			texts, -- 795
			kbX, -- 795
			kbY + ks + kg, -- 795
			ks, -- 795
			ks, -- 795
			"A", -- 795
			PALETTE.cyanCore, -- 795
			moveOn -- 795
		) -- 795
		drawKeyBox( -- 796
			uiDraw, -- 796
			uiInkDraw, -- 796
			texts, -- 796
			kbX + ks + kg, -- 796
			kbY + ks + kg, -- 796
			ks, -- 796
			ks, -- 796
			"S", -- 796
			PALETTE.cyanCore, -- 796
			moveOn -- 796
		) -- 796
		drawKeyBox( -- 797
			uiDraw, -- 797
			uiInkDraw, -- 797
			texts, -- 797
			kbX + (ks + kg) * 2, -- 797
			kbY + ks + kg, -- 797
			ks, -- 797
			ks, -- 797
			"D", -- 797
			PALETTE.cyanCore, -- 797
			moveOn -- 797
		) -- 797
		drawKeyBox( -- 798
			uiDraw, -- 798
			uiInkDraw, -- 798
			texts, -- 798
			eRect.x, -- 798
			eRect.y, -- 798
			eRect.width, -- 798
			eRect.height, -- 798
			"E", -- 798
			PALETTE.amberCore, -- 798
			intOn -- 798
		) -- 798
		drawKeyBox( -- 799
			uiDraw, -- 799
			uiInkDraw, -- 799
			texts, -- 799
			fRect.x, -- 799
			fRect.y, -- 799
			fRect.width, -- 799
			fRect.height, -- 799
			"F", -- 799
			PALETTE.rouge, -- 799
			fireOn -- 799
		) -- 799
		drawKeyBox( -- 800
			uiDraw, -- 800
			uiInkDraw, -- 800
			texts, -- 800
			shiftRect.x, -- 800
			shiftRect.y, -- 800
			shiftRect.width, -- 800
			shiftRect.height, -- 800
			"SHIFT", -- 800
			PALETTE.emerald, -- 800
			covOn -- 800
		) -- 800
		drawKeyBox( -- 801
			uiDraw, -- 801
			uiInkDraw, -- 801
			texts, -- 801
			ctrlRect.x, -- 801
			ctrlRect.y, -- 801
			ctrlRect.width, -- 801
			ctrlRect.height, -- 801
			"CTRL", -- 801
			PALETTE.emerald, -- 801
			crcOn -- 801
		) -- 801
		drawKeyBox( -- 802
			uiDraw, -- 802
			uiInkDraw, -- 802
			texts, -- 802
			spaceRect.x, -- 802
			spaceRect.y, -- 802
			spaceRect.width, -- 802
			spaceRect.height, -- 802
			"SPACE", -- 802
			PALETTE.cyan, -- 802
			jmpOn -- 802
		) -- 802
		uiDraw:drawRect( -- 805
			Rect(mx, my, mw, mh), -- 805
			Color(20, 25, 36, 228) -- 805
		) -- 805
		uiInkDraw:drawRect( -- 806
			Rect(mx, my, mw, mh), -- 806
			Color(0, 0, 0, 0), -- 806
			1.3, -- 806
			toColor(PALETTE.silkLine, 190) -- 806
		) -- 806
		uiDraw:drawRect( -- 807
			lmbRect, -- 807
			toColor(fireOn and PALETTE.rouge or PALETTE.rougeSoft, fireOn and 205 or 130) -- 807
		) -- 807
		uiInkDraw:drawRect( -- 808
			lmbRect, -- 808
			Color(0, 0, 0, 0), -- 808
			fireOn and 1.8 or 1, -- 808
			toColor(PALETTE.rouge, fireOn and 250 or 195) -- 808
		) -- 808
		uiDraw:drawRect( -- 809
			rmbRect, -- 809
			toColor(PALETTE.amberDim, 105) -- 809
		) -- 809
		uiInkDraw:drawRect( -- 810
			rmbRect, -- 810
			Color(0, 0, 0, 0), -- 810
			1, -- 810
			toColor(PALETTE.amberCore, 185) -- 810
		) -- 810
		uiDraw:drawRect( -- 811
			Rect(mx + mw * 0.5 - 3, my + mh * 0.72, 6, 18), -- 811
			Color(12, 15, 22, 238) -- 811
		) -- 811
		uiInkDraw:drawRect( -- 812
			Rect(mx + mw * 0.5 - 3, my + mh * 0.72, 6, 18), -- 812
			Color(0, 0, 0, 0), -- 812
			0.9, -- 812
			toColor(PALETTE.silkLine, 200) -- 812
		) -- 812
		texts:put( -- 813
			"xs", -- 813
			"左键", -- 813
			lmbRect.x + lmbRect.width * 0.44, -- 813
			lmbRect.y + lmbRect.height * 0.44, -- 813
			toColor(PALETTE.sealText), -- 813
			0.5, -- 813
			0.5, -- 813
			"Center", -- 813
			0, -- 813
			0.95, -- 813
			0.08 -- 813
		) -- 813
		texts:put( -- 814
			"xs", -- 814
			"右键", -- 814
			rmbRect.x + rmbRect.width * 0.56, -- 814
			rmbRect.y + rmbRect.height * 0.44, -- 814
			toColor(PALETTE.amberCore), -- 814
			0.5, -- 814
			0.5, -- 814
			"Center", -- 814
			0, -- 814
			0.92, -- 814
			0.08 -- 814
		) -- 814
		texts:put( -- 815
			"xs", -- 815
			"移动瞄准", -- 815
			mx + mw * 0.5, -- 815
			my + 28, -- 815
			toColor(PALETTE.textMid), -- 815
			0.5, -- 815
			0.5, -- 815
			"Center", -- 815
			0, -- 815
			0.9, -- 815
			0.08 -- 815
		) -- 815
		drawLeaderCallout( -- 818
			uiInkDraw, -- 818
			texts, -- 818
			kbX + ks * 1.5 + kg, -- 818
			kbY + (ks + kg) * 3 - 4, -- 818
			kbX + ks * 1.5 + kg, -- 818
			kbY + (ks + kg) * 3 + 36, -- 818
			"移动 · 上下切道", -- 818
			PALETTE.cyanCore, -- 818
			"Center", -- 818
			moveOn -- 818
		) -- 818
		drawLeaderCallout( -- 819
			uiInkDraw, -- 819
			texts, -- 819
			eRect.x + eRect.width * 0.5, -- 819
			eRect.y + eRect.height, -- 819
			eRect.x + eRect.width + 24, -- 819
			eRect.y + eRect.height + 30, -- 819
			"交互 · 推车 · 安抚", -- 819
			PALETTE.amberCore, -- 819
			"Left", -- 819
			intOn -- 819
		) -- 819
		drawLeaderCallout( -- 820
			uiInkDraw, -- 820
			texts, -- 820
			shiftRect.x + shiftRect.width * 0.45, -- 820
			shiftRect.y, -- 820
			shiftRect.x + shiftRect.width * 0.45, -- 820
			shiftRect.y - 38, -- 820
			"贴掩体 / 轻步", -- 820
			PALETTE.emerald, -- 820
			"Center", -- 820
			covOn -- 820
		) -- 820
		drawLeaderCallout( -- 821
			uiInkDraw, -- 821
			texts, -- 821
			ctrlRect.x + ctrlRect.width * 0.5, -- 821
			ctrlRect.y, -- 821
			ctrlRect.x + ctrlRect.width * 0.5, -- 821
			ctrlRect.y - 68, -- 821
			"蹲下钻桌底", -- 821
			PALETTE.emerald, -- 821
			"Center", -- 821
			crcOn -- 821
		) -- 821
		drawLeaderCallout( -- 822
			uiInkDraw, -- 822
			texts, -- 822
			spaceRect.x + spaceRect.width * 0.5, -- 822
			spaceRect.y, -- 822
			spaceRect.x + spaceRect.width * 0.5, -- 822
			spaceRect.y - 38, -- 822
			"翻滚 / 跳跃", -- 822
			PALETTE.cyan, -- 822
			"Center", -- 822
			jmpOn -- 822
		) -- 822
		drawLeaderCallout( -- 823
			uiInkDraw, -- 823
			texts, -- 823
			lmbRect.x + lmbRect.width * 0.5, -- 823
			lmbRect.y + lmbRect.height, -- 823
			mx + 20, -- 823
			my + mh + 36, -- 823
			"射击 / 丢瓶", -- 823
			PALETTE.rouge, -- 823
			"Center", -- 823
			fireOn -- 823
		) -- 823
		drawLeaderCallout( -- 824
			uiInkDraw, -- 824
			texts, -- 824
			rmbRect.x + rmbRect.width * 0.72, -- 824
			my, -- 824
			mx + mw * 0.65, -- 824
			my - 34, -- 824
			"取消 / 换弹", -- 824
			PALETTE.amberCore, -- 824
			"Center", -- 824
			false -- 824
		) -- 824
		texts:put( -- 826
			"xs", -- 826
			"长按 R 重试检查点 · ESC 暂歇", -- 826
			cx, -- 826
			left.y + 22, -- 826
			toColor(PALETTE.textDim), -- 826
			0.5, -- 826
			0.5, -- 826
			"Center", -- 826
			0.4, -- 826
			0.86, -- 826
			0.08 -- 826
		) -- 826
	elseif mode == "gamepad" then -- 827
		local isNin = layout == "nintendo" -- 828
		local gw = math.max( -- 829
			250, -- 829
			math.min(316, left.width - 230) -- 829
		) -- 829
		local gh = 152 -- 830
		local gx = cx - gw * 0.5 -- 831
		local gy = cy - gh * 0.5 - 6 -- 832
		local ltRect = Rect(gx + 16, gy + gh + 6, 94, 26) -- 834
		local rtRect = Rect(gx + gw - 110, gy + gh + 6, 94, 26) -- 835
		local lStickRect = Rect(gx + 38, gy + 56, 68, 68) -- 836
		local rStickRect = Rect(cx + 8, gy + 24, 58, 58) -- 837
		local fx = gx + gw - 66 -- 838
		local fy = gy + 94 -- 839
		local yRect = Rect(fx - 15, fy + 18, 30, 24) -- 840
		local xRect = Rect(fx - 47, fy - 10, 30, 24) -- 841
		local bRect = Rect(fx + 17, fy - 10, 30, 24) -- 842
		local aRect = Rect(fx - 15, fy - 38, 30, 24) -- 843
		hotspots[#hotspots + 1] = {rect = lStickRect, actionIdx = 0} -- 845
		hotspots[#hotspots + 1] = {rect = ltRect, actionIdx = 1} -- 846
		hotspots[#hotspots + 1] = {rect = rtRect, actionIdx = 2} -- 847
		hotspots[#hotspots + 1] = {rect = rStickRect, actionIdx = 2} -- 848
		hotspots[#hotspots + 1] = {rect = yRect, actionIdx = 3} -- 849
		hotspots[#hotspots + 1] = {rect = xRect, actionIdx = 3} -- 850
		hotspots[#hotspots + 1] = {rect = isNin and bRect or aRect, actionIdx = 4} -- 851
		hotspots[#hotspots + 1] = {rect = isNin and aRect or bRect, actionIdx = 5} -- 852
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 854
		local sel = self.selectedActionIdx -- 855
		uiDraw:drawRect( -- 858
			Rect(gx, gy + 22, gw, gh - 22), -- 858
			Color(20, 25, 36, 228) -- 858
		) -- 858
		uiInkDraw:drawRect( -- 859
			Rect(gx, gy + 22, gw, gh - 22), -- 859
			Color(0, 0, 0, 0), -- 859
			1.3, -- 859
			toColor(PALETTE.silkLine, 185) -- 859
		) -- 859
		drawKeyBox( -- 860
			uiDraw, -- 860
			uiInkDraw, -- 860
			texts, -- 860
			ltRect.x, -- 860
			ltRect.y, -- 860
			ltRect.width, -- 860
			ltRect.height, -- 860
			"LT / LB", -- 860
			PALETTE.emerald, -- 860
			sel == 1 -- 860
		) -- 860
		drawKeyBox( -- 861
			uiDraw, -- 861
			uiInkDraw, -- 861
			texts, -- 861
			rtRect.x, -- 861
			rtRect.y, -- 861
			rtRect.width, -- 861
			rtRect.height, -- 861
			"RT", -- 861
			PALETTE.rouge, -- 861
			sel == 2 -- 861
		) -- 861
		local lsx = lStickRect.x + lStickRect.width * 0.5 -- 864
		local lsy = lStickRect.y + lStickRect.height * 0.5 -- 865
		drawThinRing( -- 866
			uiInkDraw, -- 866
			Vec2(lsx, lsy), -- 866
			28, -- 866
			sel == 0 and 2.4 or 1.6, -- 866
			toColor(PALETTE.cyanCore, sel == 0 and 250 or 210) -- 866
		) -- 866
		drawThinRing( -- 867
			uiInkDraw, -- 867
			Vec2(lsx, lsy), -- 867
			13, -- 867
			1.3, -- 867
			toColor(PALETTE.emerald, 195) -- 867
		) -- 867
		texts:put( -- 868
			"xs", -- 868
			"L", -- 868
			lsx, -- 868
			lsy, -- 868
			toColor(PALETTE.textBright), -- 868
			0.5, -- 868
			0.5, -- 868
			"Center", -- 868
			0, -- 868
			0.94, -- 868
			0.08 -- 868
		) -- 868
		local rsx = rStickRect.x + rStickRect.width * 0.5 -- 871
		local rsy = rStickRect.y + rStickRect.height * 0.5 -- 872
		drawThinRing( -- 873
			uiInkDraw, -- 873
			Vec2(rsx, rsy), -- 873
			22, -- 873
			sel == 2 and 2.2 or 1.5, -- 873
			toColor(PALETTE.amberCore, sel == 2 and 245 or 200) -- 873
		) -- 873
		texts:put( -- 874
			"xs", -- 874
			"R", -- 874
			rsx, -- 874
			rsy, -- 874
			toColor(PALETTE.amberCore), -- 874
			0.5, -- 874
			0.5, -- 874
			"Center", -- 874
			0, -- 874
			0.92, -- 874
			0.08 -- 874
		) -- 874
		drawKeyBox( -- 877
			uiDraw, -- 877
			uiInkDraw, -- 877
			texts, -- 877
			yRect.x, -- 877
			yRect.y, -- 877
			yRect.width, -- 877
			yRect.height, -- 877
			"Y", -- 877
			PALETTE.amberCore, -- 877
			sel == 3 -- 877
		) -- 877
		drawKeyBox( -- 878
			uiDraw, -- 878
			uiInkDraw, -- 878
			texts, -- 878
			xRect.x, -- 878
			xRect.y, -- 878
			xRect.width, -- 878
			xRect.height, -- 878
			"X", -- 878
			PALETTE.amber, -- 878
			sel == 3 -- 878
		) -- 878
		local ____drawKeyBox_2 = drawKeyBox -- 879
		local ____array_1 = __TS__SparseArrayNew( -- 879
			uiDraw, -- 879
			uiInkDraw, -- 879
			texts, -- 879
			bRect.x, -- 879
			bRect.y, -- 879
			bRect.width, -- 879
			bRect.height, -- 879
			"B", -- 879
			isNin and PALETTE.cyan or PALETTE.emerald -- 879
		) -- 879
		local ____isNin_0 -- 879
		if isNin then -- 879
			____isNin_0 = sel == 4 -- 879
		else -- 879
			____isNin_0 = sel == 5 -- 879
		end -- 879
		__TS__SparseArrayPush(____array_1, ____isNin_0) -- 879
		____drawKeyBox_2(__TS__SparseArraySpread(____array_1)) -- 879
		local ____drawKeyBox_5 = drawKeyBox -- 880
		local ____array_4 = __TS__SparseArrayNew( -- 880
			uiDraw, -- 880
			uiInkDraw, -- 880
			texts, -- 880
			aRect.x, -- 880
			aRect.y, -- 880
			aRect.width, -- 880
			aRect.height, -- 880
			"A", -- 880
			isNin and PALETTE.emerald or PALETTE.cyan -- 880
		) -- 880
		local ____isNin_3 -- 880
		if isNin then -- 880
			____isNin_3 = sel == 5 -- 880
		else -- 880
			____isNin_3 = sel == 4 -- 880
		end -- 880
		__TS__SparseArrayPush(____array_4, ____isNin_3) -- 880
		____drawKeyBox_5(__TS__SparseArraySpread(____array_4)) -- 880
		drawLeaderCallout( -- 883
			uiInkDraw, -- 883
			texts, -- 883
			ltRect.x + ltRect.width * 0.5, -- 883
			ltRect.y + ltRect.height, -- 883
			ltRect.x + ltRect.width * 0.5, -- 883
			ltRect.y + ltRect.height + 34, -- 883
			"贴掩体 / 轻步", -- 883
			PALETTE.emerald, -- 883
			"Center", -- 883
			sel == 1 -- 883
		) -- 883
		drawLeaderCallout( -- 884
			uiInkDraw, -- 884
			texts, -- 884
			rtRect.x + rtRect.width * 0.5, -- 884
			rtRect.y + rtRect.height, -- 884
			rtRect.x + rtRect.width * 0.5, -- 884
			rtRect.y + rtRect.height + 34, -- 884
			"射击 / 丢瓶", -- 884
			PALETTE.rouge, -- 884
			"Center", -- 884
			sel == 2 -- 884
		) -- 884
		drawLeaderCallout( -- 885
			uiInkDraw, -- 885
			texts, -- 885
			lsx - 28, -- 885
			lsy, -- 885
			gx - 26, -- 885
			lsy, -- 885
			"移动 / 轻推慢走", -- 885
			PALETTE.cyanCore, -- 885
			"Right", -- 885
			sel == 0 -- 885
		) -- 885
		drawLeaderCallout( -- 886
			uiInkDraw, -- 886
			texts, -- 886
			rsx, -- 886
			rsy - 24, -- 886
			rsx, -- 886
			gy - 24, -- 886
			"右摇杆瞄准", -- 886
			PALETTE.amberCore, -- 886
			"Center", -- 886
			sel == 2 -- 886
		) -- 886
		drawLeaderCallout( -- 887
			uiInkDraw, -- 887
			texts, -- 887
			yRect.x + yRect.width, -- 887
			yRect.y + 12, -- 887
			gx + gw + 22, -- 887
			yRect.y + 20, -- 887
			"Y/RB 交互安抚", -- 887
			PALETTE.amberCore, -- 887
			"Left", -- 887
			sel == 3 -- 887
		) -- 887
		if isNin then -- 888
			drawLeaderCallout( -- 889
				uiInkDraw, -- 889
				texts, -- 889
				bRect.x + bRect.width, -- 889
				bRect.y + 12, -- 889
				gx + gw + 22, -- 889
				bRect.y + 10, -- 889
				"B 翻滚/跳", -- 889
				PALETTE.cyan, -- 889
				"Left", -- 889
				sel == 4 -- 889
			) -- 889
			drawLeaderCallout( -- 890
				uiInkDraw, -- 890
				texts, -- 890
				aRect.x + aRect.width, -- 890
				aRect.y + 12, -- 890
				gx + gw + 22, -- 890
				aRect.y - 6, -- 890
				"A 蹲伏/换弹", -- 890
				PALETTE.emerald, -- 890
				"Left", -- 890
				sel == 5 -- 890
			) -- 890
		else -- 890
			drawLeaderCallout( -- 892
				uiInkDraw, -- 892
				texts, -- 892
				bRect.x + bRect.width, -- 892
				bRect.y + 12, -- 892
				gx + gw + 22, -- 892
				bRect.y + 10, -- 892
				"B 蹲伏/换弹", -- 892
				PALETTE.emerald, -- 892
				"Left", -- 892
				sel == 5 -- 892
			) -- 892
			drawLeaderCallout( -- 893
				uiInkDraw, -- 893
				texts, -- 893
				aRect.x + aRect.width, -- 893
				aRect.y + 12, -- 893
				gx + gw + 22, -- 893
				aRect.y - 6, -- 893
				"A 翻滚/跳", -- 893
				PALETTE.cyan, -- 893
				"Left", -- 893
				sel == 4 -- 893
			) -- 893
		end -- 893
		texts:put( -- 896
			"xs", -- 896
			(isNin and "日系布局" or "标准布局") .. " · START 暂歇 · 长按 BACK 重试", -- 896
			cx, -- 896
			left.y + 22, -- 896
			toColor(PALETTE.textDim), -- 896
			0.5, -- 896
			0.5, -- 896
			"Center", -- 896
			0.4, -- 896
			0.86, -- 896
			0.08 -- 896
		) -- 896
	else -- 896
		local sx = left.x + 28 -- 899
		local sy = left.y + 62 -- 900
		local sw = left.width - 56 -- 901
		local sh = left.height - 110 -- 902
		uiDraw:drawRect( -- 903
			Rect(sx, sy, sw, sh), -- 903
			Color(12, 16, 24, 232) -- 903
		) -- 903
		uiInkDraw:drawRect( -- 904
			Rect(sx, sy, sw, sh), -- 904
			Color(0, 0, 0, 0), -- 904
			1.2, -- 904
			toColor(PALETTE.silkDim, 175) -- 904
		) -- 904
		local jx = sx + math.max(92, sw * 0.18) -- 906
		local jy = sy + math.max(82, sh * 0.34) -- 907
		local aimX = sx + sw * 0.52 -- 908
		local aimY = sy + sh * 0.64 -- 909
		local bx = sx + sw - math.max(76, sw * 0.13) -- 910
		local by = sy + math.max(62, sh * 0.24) -- 911
		local joyRect = Rect(jx - 50, jy - 50, 100, 100) -- 913
		local aimRect = Rect(aimX - 68, aimY - 36, 136, 72) -- 914
		local fireBtnRect = Rect(bx - 30, by - 30, 60, 60) -- 915
		local intBtnRect = Rect(bx - 92, by - 6, 48, 48) -- 916
		local covBtnRect = Rect(bx - 42, by + 48, 48, 48) -- 917
		local jmpBtnRect = Rect(bx - 102, by + 56, 48, 48) -- 918
		hotspots[#hotspots + 1] = {rect = joyRect, actionIdx = 0} -- 920
		hotspots[#hotspots + 1] = {rect = aimRect, actionIdx = 2} -- 921
		hotspots[#hotspots + 1] = {rect = fireBtnRect, actionIdx = 2} -- 922
		hotspots[#hotspots + 1] = {rect = intBtnRect, actionIdx = 3} -- 923
		hotspots[#hotspots + 1] = {rect = covBtnRect, actionIdx = 1} -- 924
		hotspots[#hotspots + 1] = {rect = jmpBtnRect, actionIdx = 4} -- 925
		self:applyPage1Hotspots(inp, hotspots, onSound) -- 927
		local sel = self.selectedActionIdx -- 928
		drawThinRing( -- 931
			uiInkDraw, -- 931
			Vec2(jx, jy), -- 931
			46, -- 931
			sel == 0 and 2.4 or 1.6, -- 931
			toColor(PALETTE.cyanCore, sel == 0 and 248 or 210) -- 931
		) -- 931
		drawThinRing( -- 932
			uiInkDraw, -- 932
			Vec2(jx, jy), -- 932
			23, -- 932
			1.4, -- 932
			toColor(PALETTE.emerald, 195) -- 932
		) -- 932
		uiInkDraw:drawDot( -- 933
			Vec2(jx + 10, jy + 6), -- 933
			11, -- 933
			toColor(PALETTE.cyanCore, 230) -- 933
		) -- 933
		drawLeaderCallout( -- 934
			uiInkDraw, -- 934
			texts, -- 934
			jx, -- 934
			jy + 48, -- 934
			jx, -- 934
			jy + 82, -- 934
			"内圈轻步 · 外圈奔跑", -- 934
			PALETTE.cyanCore, -- 934
			"Center", -- 934
			sel == 0 -- 934
		) -- 934
		fillRadialGlow( -- 937
			uiGlow, -- 937
			aimX, -- 937
			aimY, -- 937
			38, -- 937
			26, -- 937
			toColor(PALETTE.rouge, sel == 2 and 78 or 48), -- 937
			Color(182, 58, 56, 0), -- 937
			10 -- 937
		) -- 937
		drawArrowSegment( -- 938
			uiInkDraw, -- 938
			aimX - 36, -- 938
			aimY - 14, -- 938
			aimX + 38, -- 938
			aimY + 14, -- 938
			toColor(PALETTE.amberCore, 235), -- 938
			1.8 -- 938
		) -- 938
		texts:put( -- 939
			"xs", -- 939
			"拖屏瞄准 · 滑入取消圈放弃", -- 939
			aimX, -- 939
			aimY + 34, -- 939
			toColor(sel == 2 and PALETTE.textBright or PALETTE.amberCore), -- 939
			0.5, -- 939
			0.5, -- 939
			"Center", -- 939
			0.3, -- 939
			0.94, -- 939
			0.08 -- 939
		) -- 939
		uiDraw:drawDot( -- 942
			Vec2(bx, by), -- 942
			28, -- 942
			toColor(PALETTE.rougeSoft, sel == 2 and 205 or 150) -- 942
		) -- 942
		drawThinRing( -- 943
			uiInkDraw, -- 943
			Vec2(bx, by), -- 943
			28, -- 943
			sel == 2 and 2.2 or 1.5, -- 943
			toColor(PALETTE.rouge, 240) -- 943
		) -- 943
		texts:put( -- 944
			"xs", -- 944
			"射/投", -- 944
			bx, -- 944
			by, -- 944
			toColor(PALETTE.sealText), -- 944
			0.5, -- 944
			0.5, -- 944
			"Center", -- 944
			0, -- 944
			0.96, -- 944
			0.08 -- 944
		) -- 944
		uiDraw:drawDot( -- 946
			Vec2(bx - 72, by + 18), -- 946
			23, -- 946
			Color(20, 26, 38, sel == 3 and 240 or 205) -- 946
		) -- 946
		drawThinRing( -- 947
			uiInkDraw, -- 947
			Vec2(bx - 72, by + 18), -- 947
			23, -- 947
			sel == 3 and 2 or 1.4, -- 947
			toColor(PALETTE.amberCore, 225) -- 947
		) -- 947
		texts:put( -- 948
			"xs", -- 948
			"交互", -- 948
			bx - 72, -- 948
			by + 18, -- 948
			toColor(PALETTE.amberCore), -- 948
			0.5, -- 948
			0.5, -- 948
			"Center", -- 948
			0, -- 948
			0.94, -- 948
			0.08 -- 948
		) -- 948
		uiDraw:drawDot( -- 950
			Vec2(bx - 16, by + 76), -- 950
			24, -- 950
			Color(20, 26, 38, (sel == 1 or sel == 5) and 240 or 205) -- 950
		) -- 950
		drawThinRing( -- 951
			uiInkDraw, -- 951
			Vec2(bx - 16, by + 76), -- 951
			24, -- 951
			(sel == 1 or sel == 5) and 2 or 1.4, -- 951
			toColor(PALETTE.emerald, 225) -- 951
		) -- 951
		texts:put( -- 952
			"xs", -- 952
			"掩/蹲", -- 952
			bx - 16, -- 952
			by + 76, -- 952
			toColor(PALETTE.emerald), -- 952
			0.5, -- 952
			0.5, -- 952
			"Center", -- 952
			0, -- 952
			0.94, -- 952
			0.08 -- 952
		) -- 952
		uiDraw:drawDot( -- 954
			Vec2(bx - 82, by + 84), -- 954
			24, -- 954
			Color(20, 26, 38, sel == 4 and 240 or 205) -- 954
		) -- 954
		drawThinRing( -- 955
			uiInkDraw, -- 955
			Vec2(bx - 82, by + 84), -- 955
			24, -- 955
			sel == 4 and 2 or 1.4, -- 955
			toColor(PALETTE.cyan, 225) -- 955
		) -- 955
		texts:put( -- 956
			"xs", -- 956
			"滚/跳", -- 956
			bx - 82, -- 956
			by + 84, -- 956
			toColor(PALETTE.cyanCore), -- 956
			0.5, -- 956
			0.5, -- 956
			"Center", -- 956
			0, -- 956
			0.94, -- 956
			0.08 -- 956
		) -- 956
		texts:put( -- 958
			"xs", -- 958
			"竖屏自动切为上画面 + 下掌机台 · 推车点一次即锁柄", -- 958
			cx, -- 958
			left.y + 24, -- 958
			toColor(PALETTE.textDim), -- 958
			0.5, -- 958
			0.5, -- 958
			"Center", -- 958
			0.3, -- 958
			0.88, -- 958
			0.08 -- 958
		) -- 958
	end -- 958
	self:drawPage1ActionPreview( -- 962
		inp, -- 962
		uiDraw, -- 962
		uiInkDraw, -- 962
		uiArt, -- 962
		uiGlow, -- 962
		texts, -- 962
		right, -- 962
		mode, -- 962
		layout, -- 962
		onSound -- 962
	) -- 962
end -- 713
function TutorialBookRenderer.prototype.applyPage1Hotspots(self, inp, hotspots, onSound) -- 965
	if not inp.inside then -- 970
		return -- 970
	end -- 970
	local i = 0 -- 971
	do -- 971
		i = 0 -- 972
		while i < #hotspots do -- 972
			if hotspots[i + 1].rect:containsPoint(inp.pointer) then -- 973
				local nextIdx = hotspots[i + 1].actionIdx -- 974
				if nextIdx ~= self.selectedActionIdx then -- 975
					self.selectedActionIdx = nextIdx -- 976
					if onSound ~= nil then -- 977
						onSound("hover") -- 977
					end -- 977
				end -- 977
				self.actionManual = true -- 979
				return -- 980
			end -- 980
			i = i + 1 -- 972
		end -- 972
	end -- 972
end -- 965
function TutorialBookRenderer.prototype.drawPage1ActionPreview(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, box, mode, layout, onSound) -- 985
	local spec = ACTION_SPECS[self.selectedActionIdx + 1] -- 997
	local keyStr = actionKeyTextFor(spec.id, mode, layout) -- 998
	local cx = box.x + box.width * 0.5 -- 999
	local topY = box.y + box.height - 34 -- 1002
	drawFloatingKeyBadge( -- 1003
		uiInkDraw, -- 1003
		texts, -- 1003
		cx, -- 1003
		topY, -- 1003
		keyStr, -- 1003
		spec.accent, -- 1003
		1 -- 1003
	) -- 1003
	texts:put( -- 1004
		"md", -- 1004
		spec.title, -- 1004
		cx, -- 1004
		topY - 34, -- 1004
		toColor(PALETTE.textBright), -- 1004
		0.5, -- 1004
		0.5, -- 1004
		"Center", -- 1004
		1.2, -- 1004
		0.98, -- 1004
		0.08 -- 1004
	) -- 1004
	local stagePad = 18 -- 1007
	local stX = box.x + stagePad -- 1008
	local stY = box.y + 92 -- 1009
	local stW = box.width - stagePad * 2 -- 1010
	local stH = math.max(150, topY - 56 - stY) -- 1011
	uiDraw:drawRect( -- 1012
		Rect(stX, stY, stW, stH), -- 1012
		Color(10, 14, 22, 238) -- 1012
	) -- 1012
	uiInkDraw:drawRect( -- 1013
		Rect(stX, stY, stW, stH), -- 1013
		Color(0, 0, 0, 0), -- 1013
		0.9, -- 1013
		toColor(spec.accent, 140) -- 1013
	) -- 1013
	local gY = stY + 26 -- 1015
	uiInkDraw:drawSegment( -- 1016
		Vec2(stX + 10, gY), -- 1016
		Vec2(stX + stW - 10, gY), -- 1016
		1.1, -- 1016
		toColor(PALETTE.silkDim, 145) -- 1016
	) -- 1016
	local t = self.time % 2.4 / 2.4 -- 1018
	local runFrame = math.floor(self.time * 6) % 2 -- 1019
	if spec.id == "move" then -- 1021
		local walkX = stX + stW * (0.24 + 0.52 * (0.5 - 0.5 * math.cos(t * math.pi * 2))) -- 1023
		local facing = t < 0.5 and 1 or -1 -- 1024
		local depthShift = t > 0.35 and t < 0.75 and 20 or 0 -- 1025
		local scale = depthShift > 0 and 0.88 or 1 -- 1026
		uiInkDraw:drawSegment( -- 1027
			Vec2(stX + 18, gY + 22), -- 1027
			Vec2(stX + stW - 18, gY + 22), -- 1027
			0.7, -- 1027
			toColor(PALETTE.cyanDim, 110) -- 1027
		) -- 1027
		uiArt:tryPlace( -- 1028
			"soldier_run", -- 1028
			"p1_act_move", -- 1028
			walkX, -- 1028
			gY + depthShift, -- 1028
			84 * scale, -- 1028
			108 * scale, -- 1028
			{frame = runFrame, facing = facing, layer = 4} -- 1028
		) -- 1028
		if depthShift > 0 then -- 1029
			drawArrowSegment( -- 1030
				uiInkDraw, -- 1030
				walkX, -- 1030
				gY + 6, -- 1030
				walkX, -- 1030
				gY + 24, -- 1030
				toColor(PALETTE.cyanCore, 220), -- 1030
				1.6 -- 1030
			) -- 1030
		end -- 1030
	elseif spec.id == "cover" then -- 1032
		local covX = cx + 8 -- 1033
		uiArt:tryPlace( -- 1034
			"cover_stone", -- 1034
			"p1_act_cov_st", -- 1034
			covX, -- 1034
			gY, -- 1034
			54, -- 1034
			48, -- 1034
			{layer = 2} -- 1034
		) -- 1034
		uiArt:tryPlace( -- 1035
			"soldier_cover", -- 1035
			"p1_act_cov_zs", -- 1035
			covX - 38, -- 1035
			gY, -- 1035
			84, -- 1035
			104, -- 1035
			{facing = 1, layer = 4} -- 1035
		) -- 1035
		if t > 0.35 and t < 0.75 then -- 1036
			drawArrowSegment( -- 1037
				uiInkDraw, -- 1037
				stX + stW - 14, -- 1037
				gY + 34, -- 1037
				covX + 26, -- 1037
				gY + 34, -- 1037
				toColor(PALETTE.rouge, 235), -- 1037
				2 -- 1037
			) -- 1037
			fillRadialGlow( -- 1038
				uiGlow, -- 1038
				covX + 24, -- 1038
				gY + 34, -- 1038
				18, -- 1038
				18, -- 1038
				toColor(PALETTE.amberCore, 110), -- 1038
				Color(244, 234, 214, 0), -- 1038
				8 -- 1038
			) -- 1038
			uiArt:tryPlace( -- 1039
				"fe_vfx_hit_spark", -- 1039
				"p1_act_cov_sp", -- 1039
				covX + 24, -- 1039
				gY + 34, -- 1039
				24, -- 1039
				24, -- 1039
				{layer = 5} -- 1039
			) -- 1039
		end -- 1039
		uiInkDraw:drawArc( -- 1041
			Vec2(covX - 10, gY + 32), -- 1041
			24, -- 1041
			-55, -- 1041
			55, -- 1041
			2, -- 1041
			toColor(PALETTE.emerald, 235) -- 1041
		) -- 1041
	elseif spec.id == "fire" then -- 1042
		local sx = stX + stW * 0.3 -- 1043
		local ex = stX + stW * 0.76 -- 1044
		local firing = t > 0.35 and t < 0.72 -- 1045
		local enemyDown = t > 0.52 -- 1046
		uiArt:tryPlace( -- 1047
			firing and "soldier_fire" or "soldier_idle", -- 1047
			"p1_act_fire_zs", -- 1047
			sx, -- 1047
			gY, -- 1047
			90, -- 1047
			108, -- 1047
			{facing = 1, layer = 4} -- 1047
		) -- 1047
		uiArt:tryPlace( -- 1048
			enemyDown and "enemy_down" or "enemy_aim", -- 1048
			"p1_act_fire_en", -- 1048
			ex, -- 1048
			gY, -- 1048
			72, -- 1048
			100, -- 1048
			{facing = -1, layer = 3, refHeight = 63} -- 1048
		) -- 1048
		if firing then -- 1049
			uiArt:tryPlace( -- 1050
				"fe_vfx_muzzle", -- 1050
				"p1_act_fire_mz", -- 1050
				sx + 54, -- 1050
				gY + 72, -- 1050
				24, -- 1050
				16, -- 1050
				{layer = 5} -- 1050
			) -- 1050
			uiInkDraw:drawSegment( -- 1051
				Vec2(sx + 58, gY + 72), -- 1051
				Vec2(ex - 12, gY + (enemyDown and 26 or 68)), -- 1051
				2, -- 1051
				toColor(PALETTE.amberCore, 235) -- 1051
			) -- 1051
			fillRadialGlow( -- 1052
				uiGlow, -- 1052
				sx + 56, -- 1052
				gY + 72, -- 1052
				18, -- 1052
				14, -- 1052
				toColor(PALETTE.amberCore, 95), -- 1052
				Color(244, 234, 214, 0), -- 1052
				8 -- 1052
			) -- 1052
		end -- 1052
	elseif spec.id == "interact" then -- 1054
		local pushPhase = t < 0.5 -- 1055
		if pushPhase then -- 1056
			local shift = t / 0.5 * 44 -- 1057
			uiArt:tryPlace( -- 1058
				"prop_cart", -- 1058
				"p1_act_int_cart", -- 1058
				stX + stW * 0.44 + shift, -- 1058
				gY, -- 1058
				64, -- 1058
				46, -- 1058
				{layer = 3} -- 1058
			) -- 1058
			uiArt:tryPlace( -- 1059
				"soldier_push", -- 1059
				"p1_act_int_zs", -- 1059
				stX + stW * 0.25 + shift, -- 1059
				gY, -- 1059
				84, -- 1059
				104, -- 1059
				{frame = runFrame, facing = 1, layer = 4} -- 1059
			) -- 1059
		else -- 1059
			local sub = (t - 0.5) / 0.5 -- 1061
			uiArt:tryPlace( -- 1062
				"soldier_knock", -- 1062
				"p1_act_int_kn", -- 1062
				cx - 28, -- 1062
				gY, -- 1062
				82, -- 1062
				104, -- 1062
				{ -- 1062
					frame = math.floor(sub * 4) % 2, -- 1062
					facing = 1, -- 1062
					layer = 4 -- 1062
				} -- 1062
			) -- 1062
			uiArt:tryPlace( -- 1063
				sub > 0.6 and "child_idle" or "child_fear", -- 1063
				"p1_act_int_xm", -- 1063
				cx + 28, -- 1063
				gY, -- 1063
				56, -- 1063
				78, -- 1063
				{facing = -1, layer = 4} -- 1063
			) -- 1063
			if sub > 0.6 then -- 1064
				drawCheckMark( -- 1065
					uiInkDraw, -- 1065
					cx + 28, -- 1065
					gY + 90, -- 1065
					7, -- 1065
					toColor(PALETTE.emerald, 240) -- 1065
				) -- 1065
			end -- 1065
		end -- 1065
	elseif spec.id == "jump" then -- 1068
		local dash = t < 0.6 and t / 0.6 or 1 -- 1069
		local px = stX + stW * (0.24 + 0.48 * dash) -- 1070
		local rolling = t > 0.12 and t < 0.58 -- 1071
		uiArt:tryPlace( -- 1072
			rolling and "soldier_roll" or "soldier_idle", -- 1072
			"p1_act_jmp_zs", -- 1072
			px, -- 1072
			gY, -- 1072
			86, -- 1072
			104, -- 1072
			{facing = 1, layer = 4} -- 1072
		) -- 1072
		if rolling then -- 1073
			uiInkDraw:drawSegment( -- 1074
				Vec2(stX + 18, gY + 64), -- 1074
				Vec2(stX + stW - 18, gY + 64), -- 1074
				1.6, -- 1074
				toColor(PALETTE.rouge, 210) -- 1074
			) -- 1074
		end -- 1074
	else -- 1074
		uiArt:tryPlace( -- 1078
			"prop_table", -- 1078
			"p1_act_crc_tb", -- 1078
			cx, -- 1078
			gY, -- 1078
			106, -- 1078
			62, -- 1078
			{layer = 2} -- 1078
		) -- 1078
		local px = stX + stW * (0.16 + 0.68 * t) -- 1079
		local under = px > cx - 64 and px < cx + 64 -- 1080
		uiArt:tryPlace( -- 1081
			under and "child_crouch" or "child_run", -- 1081
			"p1_act_crc_xm", -- 1081
			px, -- 1081
			gY, -- 1081
			64, -- 1081
			78, -- 1081
			{frame = runFrame, facing = 1, layer = 4} -- 1081
		) -- 1081
		drawThinRing( -- 1082
			uiInkDraw, -- 1082
			Vec2(px, gY + 8), -- 1082
			under and 15 or 25, -- 1082
			1.5, -- 1082
			toColor(PALETTE.emerald, 205) -- 1082
		) -- 1082
	end -- 1082
	texts:put( -- 1086
		"sm", -- 1086
		spec.shortNote, -- 1086
		cx, -- 1086
		box.y + 62, -- 1086
		toColor(PALETTE.amberCore), -- 1086
		0.5, -- 1086
		0.5, -- 1086
		"Center", -- 1086
		0.6, -- 1086
		0.96, -- 1086
		0.08 -- 1086
	) -- 1086
	local dotGap = 24 -- 1089
	local dotStartX = cx - (#ACTION_SPECS - 1) * dotGap * 0.5 -- 1090
	local dotY = box.y + 26 -- 1091
	local di = 0 -- 1092
	do -- 1092
		di = 0 -- 1093
		while di < #ACTION_SPECS do -- 1093
			local dx = dotStartX + di * dotGap -- 1094
			local dBox = Rect(dx - 10, dotY - 10, 20, 20) -- 1095
			local dHit = inp.inside and dBox:containsPoint(inp.pointer) -- 1096
			if inp.click and dHit then -- 1097
				self.selectedActionIdx = di -- 1098
				self.actionManual = true -- 1099
				if onSound ~= nil then -- 1100
					onSound("hover") -- 1100
				end -- 1100
			end -- 1100
			local active = di == self.selectedActionIdx -- 1102
			local col = ACTION_SPECS[di + 1].accent -- 1103
			if active then -- 1104
				uiInkDraw:drawDot( -- 1105
					Vec2(dx, dotY), -- 1105
					5.5, -- 1105
					toColor(col, 245) -- 1105
				) -- 1105
			else -- 1105
				drawThinRing( -- 1107
					uiInkDraw, -- 1107
					Vec2(dx, dotY), -- 1107
					4.2, -- 1107
					1.4, -- 1107
					toColor(dHit and PALETTE.textBright or PALETTE.silkDim, 195) -- 1107
				) -- 1107
			end -- 1107
			di = di + 1 -- 1093
		end -- 1093
	end -- 1093
end -- 985
function TutorialBookRenderer.prototype.drawPage2Basics(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode) -- 1113
	local gap = 16 -- 1122
	local topH = math.floor(stage.height * 0.64 + 0.5) -- 1123
	local botH = stage.height - topH - gap -- 1124
	local topRect = Rect(stage.x, stage.y + botH + gap, stage.width, topH) -- 1125
	uiDraw:drawRect( -- 1128
		topRect, -- 1128
		Color(13, 17, 26, 232) -- 1128
	) -- 1128
	drawFiligreeCorners( -- 1129
		uiInkDraw, -- 1129
		uiArt, -- 1129
		"tut_p2_top", -- 1129
		topRect.x, -- 1129
		topRect.y, -- 1129
		topRect.width, -- 1129
		topRect.height, -- 1129
		PALETTE.cyanDim, -- 1129
		0.7, -- 1129
		24, -- 1129
		true, -- 1129
		2 -- 1129
	) -- 1129
	local depthKey = mode == "kbm" and "W / S" or "左摇杆上下" -- 1131
	texts:put( -- 1132
		"md", -- 1132
		("遇障挡路 · 按 [" .. depthKey) .. "] 往里侧绕过", -- 1132
		topRect.x + 26, -- 1132
		topRect.y + topRect.height - 28, -- 1132
		toColor(PALETTE.textBright), -- 1132
		0, -- 1132
		0.5, -- 1132
		"Left", -- 1132
		1.2, -- 1132
		0.98, -- 1132
		0.08 -- 1132
	) -- 1132
	local roadBot = topRect.y + 26 -- 1135
	local roadH = math.min(186, topRect.height - 96) -- 1136
	local roadTop = roadBot + roadH -- 1137
	local inset = math.min(82, topRect.width * 0.08) -- 1138
	local rL = topRect.x + 36 -- 1139
	local rR = topRect.x + topRect.width - 36 -- 1140
	uiDraw:drawPolygon( -- 1142
		{ -- 1142
			Vec2(rL, roadBot), -- 1143
			Vec2(rR, roadBot), -- 1144
			Vec2(rR - inset, roadTop), -- 1145
			Vec2(rL + inset, roadTop) -- 1146
		}, -- 1146
		Color(22, 26, 36, 220), -- 1147
		1, -- 1147
		toColor(PALETTE.silkDim, 120) -- 1147
	) -- 1147
	local yMidLine = roadBot + roadH * 0.36 -- 1149
	local yFarLine = roadBot + roadH * 0.68 -- 1150
	uiInkDraw:drawSegment( -- 1151
		Vec2(rL + inset * 0.36, yMidLine), -- 1151
		Vec2(rR - inset * 0.36, yMidLine), -- 1151
		0.85, -- 1151
		toColor(PALETTE.silkDim, 110) -- 1151
	) -- 1151
	uiInkDraw:drawSegment( -- 1152
		Vec2(rL + inset * 0.68, yFarLine), -- 1152
		Vec2(rR - inset * 0.68, yFarLine), -- 1152
		0.85, -- 1152
		toColor(PALETTE.cyanDim, 130) -- 1152
	) -- 1152
	texts:put( -- 1155
		"xs", -- 1155
		"里侧", -- 1155
		rL + inset * 0.82 + 12, -- 1155
		(yFarLine + roadTop) * 0.5, -- 1155
		toColor(PALETTE.amberCore), -- 1155
		0, -- 1155
		0.5, -- 1155
		"Left", -- 1155
		0.4, -- 1155
		0.94, -- 1155
		0.08 -- 1155
	) -- 1155
	texts:put( -- 1156
		"xs", -- 1156
		"主路", -- 1156
		rL + inset * 0.52 + 12, -- 1156
		(yMidLine + yFarLine) * 0.5, -- 1156
		toColor(PALETTE.textMid), -- 1156
		0, -- 1156
		0.5, -- 1156
		"Left", -- 1156
		0.4, -- 1156
		0.86, -- 1156
		0.08 -- 1156
	) -- 1156
	texts:put( -- 1157
		"xs", -- 1157
		"外侧", -- 1157
		rL + inset * 0.18 + 12, -- 1157
		(roadBot + yMidLine) * 0.5, -- 1157
		toColor(PALETTE.textDim), -- 1157
		0, -- 1157
		0.5, -- 1157
		"Left", -- 1157
		0.4, -- 1157
		0.8, -- 1157
		0.08 -- 1157
	) -- 1157
	local laneMidY = (yMidLine + yFarLine) * 0.5 - 6 -- 1160
	local laneFarY = (yFarLine + roadTop) * 0.5 - 4 -- 1161
	local barX = topRect.x + topRect.width * 0.47 -- 1162
	local goalX = topRect.x + topRect.width * 0.74 -- 1163
	uiArt:tryPlace( -- 1165
		"cover_wood", -- 1165
		"tut_p2_bar", -- 1165
		barX, -- 1165
		laneMidY, -- 1165
		74, -- 1165
		56, -- 1165
		{layer = 4} -- 1165
	) -- 1165
	local pulse = 0.72 + 0.28 * math.sin(self.time * 4.2) -- 1167
	fillRadialGlow( -- 1168
		uiGlow, -- 1168
		goalX, -- 1168
		laneFarY + 26, -- 1168
		30 * pulse, -- 1168
		24 * pulse, -- 1168
		toColor(PALETTE.amberCore, 72), -- 1168
		Color(244, 234, 214, 0), -- 1168
		10 -- 1168
	) -- 1168
	drawThinRing( -- 1169
		uiInkDraw, -- 1169
		Vec2(goalX, laneFarY + 4), -- 1169
		21, -- 1169
		1.8, -- 1169
		toColor(PALETTE.amberCore, 220) -- 1169
	) -- 1169
	drawDiamond( -- 1170
		uiInkDraw, -- 1170
		goalX, -- 1170
		laneFarY + 42, -- 1170
		10, -- 1170
		10, -- 1170
		Color(14, 18, 26, 225), -- 1170
		1.4, -- 1170
		toColor(PALETTE.amberCore, 248) -- 1170
	) -- 1170
	drawDiamond( -- 1171
		uiInkDraw, -- 1171
		goalX, -- 1171
		laneFarY + 42, -- 1171
		4.5, -- 1171
		4.5, -- 1171
		toColor(PALETTE.amberCore, 250) -- 1171
	) -- 1171
	local startX = topRect.x + topRect.width * 0.22 -- 1174
	local turnX = barX - 96 -- 1175
	uiInkDraw:drawSegment( -- 1176
		Vec2(startX, laneMidY + 6), -- 1176
		Vec2(turnX, laneMidY + 6), -- 1176
		1.2, -- 1176
		toColor(PALETTE.cyanDim, 130) -- 1176
	) -- 1176
	uiInkDraw:drawSegment( -- 1177
		Vec2(turnX, laneMidY + 6), -- 1177
		Vec2(turnX + 36, laneFarY + 6), -- 1177
		1.4, -- 1177
		toColor(PALETTE.cyan, 185) -- 1177
	) -- 1177
	drawArrowSegment( -- 1178
		uiInkDraw, -- 1178
		turnX + 36, -- 1178
		laneFarY + 6, -- 1178
		goalX - 24, -- 1178
		laneFarY + 6, -- 1178
		toColor(PALETTE.cyan, 195), -- 1178
		1.4 -- 1178
	) -- 1178
	local p = self.time % 4.2 / 4.2 -- 1181
	local runFrame = math.floor(self.time * 7) % 2 -- 1182
	local zx = startX -- 1183
	local zy = laneMidY -- 1184
	local zScale = 1 -- 1185
	local moving = true -- 1186
	local showUpKey = false -- 1187
	local reached = false -- 1188
	if p < 0.24 then -- 1190
		local k = p / 0.24 -- 1191
		zx = startX + (turnX - startX) * k -- 1192
		zy = laneMidY -- 1193
	elseif p < 0.42 then -- 1194
		local k = (p - 0.24) / 0.18 -- 1195
		zx = turnX + 36 * k -- 1196
		zy = laneMidY + (laneFarY - laneMidY) * k -- 1197
		zScale = 1 - 0.14 * k -- 1198
		showUpKey = true -- 1199
	elseif p < 0.78 then -- 1200
		local k = (p - 0.42) / 0.36 -- 1201
		zx = turnX + 36 + (goalX - (turnX + 36)) * k -- 1202
		zy = laneFarY -- 1203
		zScale = 0.86 -- 1204
	else -- 1204
		zx = goalX -- 1206
		zy = laneFarY -- 1207
		zScale = 0.86 -- 1208
		moving = false -- 1209
		reached = true -- 1210
	end -- 1210
	local zsLayer = zy > laneMidY + 10 and 3 or 5 -- 1214
	uiArt:tryPlace( -- 1215
		moving and "soldier_run" or "soldier_idle", -- 1215
		"tut_p2_hero", -- 1215
		zx, -- 1215
		zy, -- 1215
		86 * zScale, -- 1215
		108 * zScale, -- 1215
		{frame = runFrame, facing = 1, layer = zsLayer} -- 1215
	) -- 1215
	if showUpKey then -- 1217
		drawFloatingKeyBadge( -- 1218
			uiInkDraw, -- 1218
			texts, -- 1218
			zx, -- 1218
			zy + 114 * zScale, -- 1218
			mode == "kbm" and "按 W 切里侧" or "上推切里侧", -- 1218
			PALETTE.cyanCore, -- 1218
			1 -- 1218
		) -- 1218
	end -- 1218
	if reached then -- 1220
		drawVerdictBadge( -- 1221
			uiDraw, -- 1221
			uiInkDraw, -- 1221
			texts, -- 1221
			goalX - 50, -- 1221
			laneFarY + 88, -- 1221
			100, -- 1221
			26, -- 1221
			true, -- 1221
			"绕过抵达" -- 1221
		) -- 1221
	end -- 1221
	local cardGap = 16 -- 1225
	local cardW = (stage.width - cardGap * 2) / 3 -- 1226
	local by = stage.y -- 1227
	local c1 = Rect(stage.x, by, cardW, botH) -- 1230
	uiDraw:drawRect( -- 1231
		c1, -- 1231
		Color(14, 18, 28, 224) -- 1231
	) -- 1231
	uiInkDraw:drawRect( -- 1232
		c1, -- 1232
		Color(0, 0, 0, 0), -- 1232
		0.9, -- 1232
		toColor(PALETTE.cyanDim, 155) -- 1232
	) -- 1232
	local roleFlip = math.floor(self.time / 2.2) % 2 == 0 -- 1233
	uiArt:tryPlace( -- 1234
		"soldier_idle", -- 1234
		"tut_p2_zs_mini", -- 1234
		c1.x + 48, -- 1234
		c1.y + 24, -- 1234
		52, -- 1234
		74, -- 1234
		{opacity = roleFlip and 1 or 0.45, layer = 4} -- 1234
	) -- 1234
	uiArt:tryPlace( -- 1235
		"child_idle", -- 1235
		"tut_p2_xm_mini", -- 1235
		c1.x + 98, -- 1235
		c1.y + 24, -- 1235
		42, -- 1235
		60, -- 1235
		{opacity = roleFlip and 0.45 or 1, layer = 4} -- 1235
	) -- 1235
	local sealX = c1.x + 144 -- 1237
	local sealY = c1.y + botH - 44 -- 1238
	uiDraw:drawRect( -- 1239
		Rect(sealX, sealY - 13, 26, 26), -- 1239
		toColor(roleFlip and PALETTE.cyanDim or PALETTE.amberDim, 185) -- 1239
	) -- 1239
	uiInkDraw:drawRect( -- 1240
		Rect(sealX, sealY - 13, 26, 26), -- 1240
		Color(0, 0, 0, 0), -- 1240
		1.1, -- 1240
		toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore, 240) -- 1240
	) -- 1240
	texts:put( -- 1241
		"xs", -- 1241
		roleFlip and "戍" or "满", -- 1241
		sealX + 13, -- 1241
		sealY, -- 1241
		toColor(PALETTE.textBright), -- 1241
		0.5, -- 1241
		0.5, -- 1241
		"Center", -- 1241
		0, -- 1241
		1, -- 1241
		0.08 -- 1241
	) -- 1241
	texts:put( -- 1242
		"sm", -- 1242
		roleFlip and "当前控周戍" or "当前控小满", -- 1242
		sealX + 36, -- 1242
		sealY, -- 1242
		toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore), -- 1242
		0, -- 1242
		0.5, -- 1242
		"Left", -- 1242
		0.6, -- 1242
		0.98, -- 1242
		0.08 -- 1242
	) -- 1242
	texts:put( -- 1243
		"xs", -- 1243
		"顶栏印章标当前主角", -- 1243
		sealX, -- 1243
		c1.y + 42, -- 1243
		toColor(PALETTE.textMid), -- 1243
		0, -- 1243
		0.5, -- 1243
		"Left", -- 1243
		0.3, -- 1243
		0.9, -- 1243
		0.08 -- 1243
	) -- 1243
	local c2 = Rect(stage.x + cardW + cardGap, by, cardW, botH) -- 1246
	uiDraw:drawRect( -- 1247
		c2, -- 1247
		Color(14, 18, 28, 224) -- 1247
	) -- 1247
	uiInkDraw:drawRect( -- 1248
		c2, -- 1248
		Color(0, 0, 0, 0), -- 1248
		0.9, -- 1248
		toColor(PALETTE.amberDim, 160) -- 1248
	) -- 1248
	local m2x = c2.x + 54 -- 1249
	local m2y = c2.y + botH * 0.54 -- 1250
	fillRadialGlow( -- 1251
		uiGlow, -- 1251
		m2x, -- 1251
		m2y, -- 1251
		24 * pulse, -- 1251
		24 * pulse, -- 1251
		toColor(PALETTE.amberCore, 65), -- 1251
		Color(244, 234, 214, 0), -- 1251
		10 -- 1251
	) -- 1251
	drawDiamond( -- 1252
		uiInkDraw, -- 1252
		m2x, -- 1252
		m2y, -- 1252
		12, -- 1252
		12, -- 1252
		Color(14, 18, 26, 225), -- 1252
		1.4, -- 1252
		toColor(PALETTE.amberCore, 245) -- 1252
	) -- 1252
	drawDiamond( -- 1253
		uiInkDraw, -- 1253
		m2x, -- 1253
		m2y, -- 1253
		5, -- 1253
		5, -- 1253
		toColor(PALETTE.amberCore, 250) -- 1253
	) -- 1253
	texts:put( -- 1254
		"sm", -- 1254
		"画面内 · 青铜菱标", -- 1254
		c2.x + 96, -- 1254
		c2.y + botH - 44, -- 1254
		toColor(PALETTE.amberCore), -- 1254
		0, -- 1254
		0.5, -- 1254
		"Left", -- 1254
		0.6, -- 1254
		0.98, -- 1254
		0.08 -- 1254
	) -- 1254
	texts:put( -- 1255
		"xs", -- 1255
		"走到发光处即可交互", -- 1255
		c2.x + 96, -- 1255
		c2.y + 42, -- 1255
		toColor(PALETTE.textMid), -- 1255
		0, -- 1255
		0.5, -- 1255
		"Left", -- 1255
		0.3, -- 1255
		0.9, -- 1255
		0.08 -- 1255
	) -- 1255
	local c3 = Rect(stage.x + (cardW + cardGap) * 2, by, cardW, botH) -- 1258
	uiDraw:drawRect( -- 1259
		c3, -- 1259
		Color(14, 18, 28, 224) -- 1259
	) -- 1259
	uiInkDraw:drawRect( -- 1260
		c3, -- 1260
		Color(0, 0, 0, 0), -- 1260
		0.9, -- 1260
		toColor(PALETTE.cyanDim, 160) -- 1260
	) -- 1260
	local m3x = c3.x + 48 -- 1261
	local m3y = c3.y + botH * 0.54 -- 1262
	local nudge = math.sin(self.time * 4.5) * 4 -- 1263
	drawDiamond( -- 1264
		uiInkDraw, -- 1264
		m3x - 8, -- 1264
		m3y, -- 1264
		11, -- 1264
		11, -- 1264
		Color(14, 18, 26, 225), -- 1264
		1.3, -- 1264
		toColor(PALETTE.cyanCore, 235) -- 1264
	) -- 1264
	drawArrowSegment( -- 1265
		uiInkDraw, -- 1265
		m3x + 6, -- 1265
		m3y, -- 1265
		m3x + 30 + nudge, -- 1265
		m3y, -- 1265
		toColor(PALETTE.cyanCore, 245), -- 1265
		2 -- 1265
	) -- 1265
	texts:put( -- 1266
		"sm", -- 1266
		"画面外 · 约 12 步", -- 1266
		c3.x + 96, -- 1266
		c3.y + botH - 44, -- 1266
		toColor(PALETTE.cyanCore), -- 1266
		0, -- 1266
		0.5, -- 1266
		"Left", -- 1266
		0.6, -- 1266
		0.98, -- 1266
		0.08 -- 1266
	) -- 1266
	texts:put( -- 1267
		"xs", -- 1267
		"暂歇可随时开关辅助", -- 1267
		c3.x + 96, -- 1267
		c3.y + 42, -- 1267
		toColor(PALETTE.textMid), -- 1267
		0, -- 1267
		0.5, -- 1267
		"Left", -- 1267
		0.3, -- 1267
		0.88, -- 1267
		0.08 -- 1267
	) -- 1267
end -- 1113
function TutorialBookRenderer.prototype.drawPage3Combat(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout) -- 1271
	local target = getActiveTarget() -- 1281
	local coverKey = target:keyTagFor("cover", mode, layout) -- 1282
	local fireKey = target:keyTagFor("fire", mode, layout) -- 1283
	local jumpKey = target:keyTagFor("jump", mode, layout) -- 1284
	local interKey = target:keyTagFor("interact", mode, layout) -- 1285
	local gap = 18 -- 1287
	local leftW = math.floor(stage.width * 0.53 + 0.5) -- 1288
	local rightW = stage.width - leftW - gap -- 1289
	local left = Rect(stage.x, stage.y, leftW, stage.height) -- 1290
	local halfH = math.floor((stage.height - gap) * 0.5) -- 1291
	local rTop = Rect(stage.x + leftW + gap, stage.y + halfH + gap, rightW, stage.height - halfH - gap) -- 1292
	local rBot = Rect(stage.x + leftW + gap, stage.y, rightW, halfH) -- 1293
	uiDraw:drawRect( -- 1296
		left, -- 1296
		Color(13, 17, 26, 232) -- 1296
	) -- 1296
	drawFiligreeCorners( -- 1297
		uiInkDraw, -- 1297
		uiArt, -- 1297
		"tut_p3_l", -- 1297
		left.x, -- 1297
		left.y, -- 1297
		left.width, -- 1297
		left.height, -- 1297
		PALETTE.cyanDim, -- 1297
		0.72, -- 1297
		22, -- 1297
		true, -- 1297
		2 -- 1297
	) -- 1297
	texts:put( -- 1298
		"md", -- 1298
		"红线亮起 · 背靠掩体挡枪", -- 1298
		left.x + 22, -- 1298
		left.y + left.height - 26, -- 1298
		toColor(PALETTE.textBright), -- 1298
		0, -- 1298
		0.5, -- 1298
		"Left", -- 1298
		1, -- 1298
		0.98, -- 1298
		0.08 -- 1298
	) -- 1298
	local cyc = self.time % 3.4 / 3.4 -- 1300
	local aiming = cyc < 0.48 -- 1301
	local firing = cyc >= 0.48 and cyc < 0.66 -- 1302
	local hitPhase = cyc >= 0.54 -- 1303
	local pad = 20 -- 1305
	local innerW = left.width - pad * 2 -- 1306
	local sceneH = math.floor((left.height - 102) * 0.5) -- 1307
	local topSceneY = left.y + 46 + sceneH + 12 -- 1308
	local botSceneY = left.y + 46 -- 1309
	uiDraw:drawRect( -- 1312
		Rect(left.x + pad, topSceneY, innerW, sceneH), -- 1312
		Color(12, 22, 22, 220) -- 1312
	) -- 1312
	uiInkDraw:drawRect( -- 1313
		Rect(left.x + pad, topSceneY, innerW, sceneH), -- 1313
		Color(0, 0, 0, 0), -- 1313
		1, -- 1313
		toColor(PALETTE.emeraldDim, 180) -- 1313
	) -- 1313
	local gTop = topSceneY + 18 -- 1314
	uiInkDraw:drawSegment( -- 1315
		Vec2(left.x + pad + 10, gTop), -- 1315
		Vec2(left.x + pad + innerW - 10, gTop), -- 1315
		1, -- 1315
		toColor(PALETTE.silkDim, 130) -- 1315
	) -- 1315
	local covX1 = left.x + pad + innerW * 0.46 -- 1317
	local enX1 = left.x + pad + innerW * 0.84 -- 1318
	local zsX1 = covX1 - 44 -- 1319
	uiArt:tryPlace( -- 1320
		"cover_stone", -- 1320
		"tut_p3_cov1", -- 1320
		covX1, -- 1320
		gTop, -- 1320
		56, -- 1320
		52, -- 1320
		{layer = 3} -- 1320
	) -- 1320
	uiArt:tryPlace( -- 1321
		"soldier_cover", -- 1321
		"tut_p3_zs1", -- 1321
		zsX1, -- 1321
		gTop, -- 1321
		82, -- 1321
		102, -- 1321
		{facing = 1, layer = 4} -- 1321
	) -- 1321
	uiArt:tryPlace( -- 1322
		"enemy_aim", -- 1322
		"tut_p3_en1", -- 1322
		enX1, -- 1322
		gTop, -- 1322
		74, -- 1322
		98, -- 1322
		{facing = -1, layer = 3} -- 1322
	) -- 1322
	if aiming then -- 1324
		uiInkDraw:drawSegment( -- 1325
			Vec2(enX1 - 32, gTop + 70), -- 1325
			Vec2(covX1 + 26, gTop + 38), -- 1325
			1.5, -- 1325
			toColor(PALETTE.rouge, 215) -- 1325
		) -- 1325
	elseif firing then -- 1326
		uiArt:tryPlace( -- 1327
			"fe_vfx_muzzle", -- 1327
			"tut_p3_mz1", -- 1327
			enX1 - 36, -- 1327
			gTop + 70, -- 1327
			26, -- 1327
			18, -- 1327
			{facing = -1, layer = 5} -- 1327
		) -- 1327
		uiInkDraw:drawSegment( -- 1328
			Vec2(enX1 - 34, gTop + 70), -- 1328
			Vec2(covX1 + 26, gTop + 38), -- 1328
			2.4, -- 1328
			toColor(PALETTE.amberCore, 245) -- 1328
		) -- 1328
		uiArt:tryPlace( -- 1329
			"fe_vfx_hit_spark", -- 1329
			"tut_p3_sp1", -- 1329
			covX1 + 24, -- 1329
			gTop + 38, -- 1329
			28, -- 1329
			28, -- 1329
			{layer = 5} -- 1329
		) -- 1329
		fillRadialGlow( -- 1330
			uiGlow, -- 1330
			covX1 + 24, -- 1330
			gTop + 38, -- 1330
			22, -- 1330
			22, -- 1330
			toColor(PALETTE.amberCore, 120), -- 1330
			Color(244, 234, 214, 0), -- 1330
			8 -- 1330
		) -- 1330
	end -- 1330
	uiInkDraw:drawArc( -- 1332
		Vec2(covX1 - 12, gTop + 36), -- 1332
		24, -- 1332
		-55, -- 1332
		55, -- 1332
		2.2, -- 1332
		toColor(PALETTE.emerald, hitPhase and 250 or 175) -- 1332
	) -- 1332
	drawFloatingKeyBadge( -- 1333
		uiInkDraw, -- 1333
		texts, -- 1333
		zsX1, -- 1333
		gTop + 106, -- 1333
		coverKey, -- 1333
		PALETTE.emerald, -- 1333
		aiming and 1 or 0.4 -- 1333
	) -- 1333
	drawVerdictBadge( -- 1334
		uiDraw, -- 1334
		uiInkDraw, -- 1334
		texts, -- 1334
		left.x + pad + 10, -- 1334
		topSceneY + sceneH - 34, -- 1334
		118, -- 1334
		26, -- 1334
		true, -- 1334
		"背面挡住", -- 1334
		hitPhase and 1 or 0.78 -- 1334
	) -- 1334
	uiDraw:drawRect( -- 1337
		Rect(left.x + pad, botSceneY, innerW, sceneH), -- 1337
		Color(24, 14, 18, 220) -- 1337
	) -- 1337
	uiInkDraw:drawRect( -- 1338
		Rect(left.x + pad, botSceneY, innerW, sceneH), -- 1338
		Color(0, 0, 0, 0), -- 1338
		1, -- 1338
		toColor(PALETTE.rougeSoft, 185) -- 1338
	) -- 1338
	local gBot = botSceneY + 18 -- 1339
	uiInkDraw:drawSegment( -- 1340
		Vec2(left.x + pad + 10, gBot), -- 1340
		Vec2(left.x + pad + innerW - 10, gBot), -- 1340
		1, -- 1340
		toColor(PALETTE.silkDim, 130) -- 1340
	) -- 1340
	local covX2 = left.x + pad + innerW * 0.34 -- 1342
	local zsX2 = covX2 + 46 -- 1343
	local enX2 = left.x + pad + innerW * 0.84 -- 1344
	uiArt:tryPlace( -- 1345
		"cover_stone", -- 1345
		"tut_p3_cov2", -- 1345
		covX2, -- 1345
		gBot, -- 1345
		56, -- 1345
		52, -- 1345
		{layer = 3} -- 1345
	) -- 1345
	uiArt:tryPlace( -- 1346
		hitPhase and "soldier_hit" or "soldier_cover", -- 1346
		"tut_p3_zs2", -- 1346
		zsX2, -- 1346
		gBot, -- 1346
		82, -- 1346
		102, -- 1346
		{facing = 1, layer = 4} -- 1346
	) -- 1346
	uiArt:tryPlace( -- 1347
		"enemy_aim", -- 1347
		"tut_p3_en2", -- 1347
		enX2, -- 1347
		gBot, -- 1347
		74, -- 1347
		98, -- 1347
		{facing = -1, layer = 3} -- 1347
	) -- 1347
	if aiming then -- 1349
		uiInkDraw:drawSegment( -- 1350
			Vec2(enX2 - 32, gBot + 70), -- 1350
			Vec2(zsX2 + 12, gBot + 60), -- 1350
			1.6, -- 1350
			toColor(PALETTE.rouge, 235) -- 1350
		) -- 1350
	elseif firing then -- 1351
		uiArt:tryPlace( -- 1352
			"fe_vfx_muzzle", -- 1352
			"tut_p3_mz2", -- 1352
			enX2 - 36, -- 1352
			gBot + 70, -- 1352
			26, -- 1352
			18, -- 1352
			{facing = -1, layer = 5} -- 1352
		) -- 1352
		uiInkDraw:drawSegment( -- 1353
			Vec2(enX2 - 34, gBot + 70), -- 1353
			Vec2(zsX2 + 10, gBot + 60), -- 1353
			2.6, -- 1353
			toColor(PALETTE.rouge, 250) -- 1353
		) -- 1353
		fillRadialGlow( -- 1354
			uiGlow, -- 1354
			zsX2 + 8, -- 1354
			gBot + 60, -- 1354
			26, -- 1354
			26, -- 1354
			toColor(PALETTE.rouge, 140), -- 1354
			Color(182, 58, 56, 0), -- 1354
			8 -- 1354
		) -- 1354
	end -- 1354
	drawVerdictBadge( -- 1356
		uiDraw, -- 1356
		uiInkDraw, -- 1356
		texts, -- 1356
		left.x + pad + 10, -- 1356
		botSceneY + sceneH - 34, -- 1356
		118, -- 1356
		26, -- 1356
		false, -- 1356
		"正面挨枪", -- 1356
		hitPhase and 1 or 0.78 -- 1356
	) -- 1356
	texts:put( -- 1358
		"xs", -- 1358
		("站掩体背面按 [" .. coverKey) .. "] 贴靠", -- 1358
		left.x + left.width * 0.5, -- 1358
		left.y + 22, -- 1358
		toColor(PALETTE.amberCore), -- 1358
		0.5, -- 1358
		0.5, -- 1358
		"Center", -- 1358
		0.4, -- 1358
		0.94, -- 1358
		0.08 -- 1358
	) -- 1358
	uiDraw:drawRect( -- 1361
		rTop, -- 1361
		Color(13, 17, 26, 232) -- 1361
	) -- 1361
	drawFiligreeCorners( -- 1362
		uiInkDraw, -- 1362
		uiArt, -- 1362
		"tut_p3_rt", -- 1362
		rTop.x, -- 1362
		rTop.y, -- 1362
		rTop.width, -- 1362
		rTop.height, -- 1362
		PALETTE.rougeSoft, -- 1362
		0.72, -- 1362
		18, -- 1362
		true, -- 1362
		2 -- 1362
	) -- 1362
	texts:put( -- 1363
		"sm", -- 1363
		"翻滚躲红线 · 瞄准反击", -- 1363
		rTop.x + 20, -- 1363
		rTop.y + rTop.height - 24, -- 1363
		toColor(PALETTE.textBright), -- 1363
		0, -- 1363
		0.5, -- 1363
		"Left", -- 1363
		0.8, -- 1363
		0.98, -- 1363
		0.08 -- 1363
	) -- 1363
	local gRT = rTop.y + 46 -- 1365
	uiInkDraw:drawSegment( -- 1366
		Vec2(rTop.x + 20, gRT), -- 1366
		Vec2(rTop.x + rTop.width - 20, gRT), -- 1366
		1, -- 1366
		toColor(PALETTE.silkDim, 130) -- 1366
	) -- 1366
	local rc = self.time % 3.6 / 3.6 -- 1367
	local rEnX = rTop.x + rTop.width * 0.78 -- 1368
	local rZsX = rTop.x + rTop.width * 0.24 -- 1369
	if rc < 0.26 then -- 1370
		uiInkDraw:drawSegment( -- 1371
			Vec2(rEnX - 30, gRT + 70), -- 1371
			Vec2(rZsX + 12, gRT + 70), -- 1371
			1.6, -- 1371
			toColor(PALETTE.rouge, 225) -- 1371
		) -- 1371
		uiArt:tryPlace( -- 1372
			"soldier_idle", -- 1372
			"tut_p3_rzs", -- 1372
			rZsX, -- 1372
			gRT, -- 1372
			82, -- 1372
			102, -- 1372
			{facing = 1, layer = 4} -- 1372
		) -- 1372
		uiArt:tryPlace( -- 1373
			"enemy_aim", -- 1373
			"tut_p3_ren", -- 1373
			rEnX, -- 1373
			gRT, -- 1373
			74, -- 1373
			98, -- 1373
			{facing = -1, layer = 3, refHeight = 63} -- 1373
		) -- 1373
		drawFloatingKeyBadge( -- 1374
			uiInkDraw, -- 1374
			texts, -- 1374
			rZsX, -- 1374
			gRT + 108, -- 1374
			jumpKey, -- 1374
			PALETTE.cyan, -- 1374
			1 -- 1374
		) -- 1374
	elseif rc < 0.54 then -- 1375
		local k = (rc - 0.26) / 0.28 -- 1376
		rZsX = rTop.x + rTop.width * (0.24 + 0.18 * k) -- 1377
		uiInkDraw:drawSegment( -- 1378
			Vec2(rEnX - 30, gRT + 70), -- 1378
			Vec2(rTop.x + 26, gRT + 70), -- 1378
			1.4, -- 1378
			toColor(PALETTE.rouge, 170) -- 1378
		) -- 1378
		uiArt:tryPlace( -- 1379
			"soldier_roll", -- 1379
			"tut_p3_rzs", -- 1379
			rZsX, -- 1379
			gRT, -- 1379
			84, -- 1379
			96, -- 1379
			{facing = 1, layer = 4} -- 1379
		) -- 1379
		uiArt:tryPlace( -- 1380
			"enemy_aim", -- 1380
			"tut_p3_ren", -- 1380
			rEnX, -- 1380
			gRT, -- 1380
			74, -- 1380
			98, -- 1380
			{facing = -1, layer = 3, refHeight = 63} -- 1380
		) -- 1380
	else -- 1380
		rZsX = rTop.x + rTop.width * 0.42 -- 1382
		local shot = rc < 0.74 -- 1383
		local down = rc > 0.64 -- 1384
		uiArt:tryPlace( -- 1385
			shot and "soldier_fire" or "soldier_idle", -- 1385
			"tut_p3_rzs", -- 1385
			rZsX, -- 1385
			gRT, -- 1385
			86, -- 1385
			102, -- 1385
			{facing = 1, layer = 4} -- 1385
		) -- 1385
		uiArt:tryPlace( -- 1386
			down and "enemy_down" or "enemy_aim", -- 1386
			"tut_p3_ren", -- 1386
			rEnX, -- 1386
			gRT, -- 1386
			74, -- 1386
			98, -- 1386
			{facing = -1, layer = 3, refHeight = 63} -- 1386
		) -- 1386
		if shot then -- 1387
			uiArt:tryPlace( -- 1388
				"fe_vfx_muzzle", -- 1388
				"tut_p3_rmz", -- 1388
				rZsX + 50, -- 1388
				gRT + 68, -- 1388
				24, -- 1388
				16, -- 1388
				{layer = 5} -- 1388
			) -- 1388
			uiInkDraw:drawSegment( -- 1389
				Vec2(rZsX + 54, gRT + 68), -- 1389
				Vec2(rEnX - 12, gRT + (down and 24 or 66)), -- 1389
				2.2, -- 1389
				toColor(PALETTE.amberCore, 245) -- 1389
			) -- 1389
		end -- 1389
		drawFloatingKeyBadge( -- 1391
			uiInkDraw, -- 1391
			texts, -- 1391
			rZsX, -- 1391
			gRT + 108, -- 1391
			fireKey, -- 1391
			PALETTE.rouge, -- 1391
			shot and 1 or 0.4 -- 1391
		) -- 1391
	end -- 1391
	texts:put( -- 1393
		"xs", -- 1393
		((("[" .. jumpKey) .. "] 翻滚/翻越  ·  [") .. fireKey) .. "] 瞄射", -- 1393
		rTop.x + rTop.width * 0.5, -- 1393
		rTop.y + 20, -- 1393
		toColor(PALETTE.textMid), -- 1393
		0.5, -- 1393
		0.5, -- 1393
		"Center", -- 1393
		0.4, -- 1393
		0.92, -- 1393
		0.08 -- 1393
	) -- 1393
	uiDraw:drawRect( -- 1396
		rBot, -- 1396
		Color(13, 17, 26, 232) -- 1396
	) -- 1396
	drawFiligreeCorners( -- 1397
		uiInkDraw, -- 1397
		uiArt, -- 1397
		"tut_p3_rb", -- 1397
		rBot.x, -- 1397
		rBot.y, -- 1397
		rBot.width, -- 1397
		rBot.height, -- 1397
		PALETTE.amberDim, -- 1397
		0.72, -- 1397
		18, -- 1397
		true, -- 1397
		2 -- 1397
	) -- 1397
	local subGap = 12 -- 1398
	local subW = (rBot.width - 32 - subGap) * 0.5 -- 1399
	local subX1 = rBot.x + 16 -- 1400
	local subX2 = subX1 + subW + subGap -- 1401
	local gRB = rBot.y + 46 -- 1402
	uiInkDraw:drawSegment( -- 1403
		Vec2(subX1 + subW + subGap * 0.5, rBot.y + 16), -- 1403
		Vec2(subX1 + subW + subGap * 0.5, rBot.y + rBot.height - 16), -- 1403
		0.8, -- 1403
		toColor(PALETTE.silkDim, 110) -- 1403
	) -- 1403
	texts:put( -- 1406
		"sm", -- 1406
		"推红布车入窝", -- 1406
		subX1 + subW * 0.5, -- 1406
		rBot.y + rBot.height - 22, -- 1406
		toColor(PALETTE.amberCore), -- 1406
		0.5, -- 1406
		0.5, -- 1406
		"Center", -- 1406
		0.6, -- 1406
		0.96, -- 1406
		0.08 -- 1406
	) -- 1406
	uiInkDraw:drawSegment( -- 1407
		Vec2(subX1 + 8, gRB), -- 1407
		Vec2(subX1 + subW - 8, gRB), -- 1407
		1, -- 1407
		toColor(PALETTE.silkDim, 130) -- 1407
	) -- 1407
	local pc = self.time % 3.2 / 3.2 -- 1408
	local pushFrac = math.min(1, pc / 0.68) -- 1409
	local dockX = subX1 + subW * 0.76 -- 1410
	drawThinRing( -- 1411
		uiInkDraw, -- 1411
		Vec2(dockX, gRB + 8), -- 1411
		15, -- 1411
		1.6, -- 1411
		toColor(PALETTE.amberCore, 215) -- 1411
	) -- 1411
	local cartX = subX1 + subW * 0.44 + (dockX - (subX1 + subW * 0.44)) * pushFrac -- 1412
	uiArt:tryPlace( -- 1413
		"prop_cart", -- 1413
		"tut_p3_cart", -- 1413
		cartX, -- 1413
		gRB, -- 1413
		58, -- 1413
		42, -- 1413
		{layer = 3} -- 1413
	) -- 1413
	uiArt:tryPlace( -- 1414
		"soldier_push", -- 1414
		"tut_p3_pzs", -- 1414
		cartX - 42, -- 1414
		gRB, -- 1414
		76, -- 1414
		94, -- 1414
		{ -- 1414
			frame = math.floor(self.time * 6) % 2, -- 1414
			facing = 1, -- 1414
			layer = 4 -- 1414
		} -- 1414
	) -- 1414
	if pushFrac >= 0.98 then -- 1415
		drawCheckMark( -- 1416
			uiInkDraw, -- 1416
			dockX, -- 1416
			gRB + 58, -- 1416
			7, -- 1416
			toColor(PALETTE.emerald, 245) -- 1416
		) -- 1416
	end -- 1416
	texts:put( -- 1418
		"xs", -- 1418
		("握柄 [" .. interKey) .. "] 推入", -- 1418
		subX1 + subW * 0.5, -- 1418
		rBot.y + 20, -- 1418
		toColor(PALETTE.textMid), -- 1418
		0.5, -- 1418
		0.5, -- 1418
		"Center", -- 1418
		0.3, -- 1418
		0.9, -- 1418
		0.08 -- 1418
	) -- 1418
	texts:put( -- 1421
		"sm", -- 1421
		"安抚受惊小满", -- 1421
		subX2 + subW * 0.5, -- 1421
		rBot.y + rBot.height - 22, -- 1421
		toColor(PALETTE.emerald), -- 1421
		0.5, -- 1421
		0.5, -- 1421
		"Center", -- 1421
		0.6, -- 1421
		0.96, -- 1421
		0.08 -- 1421
	) -- 1421
	uiInkDraw:drawSegment( -- 1422
		Vec2(subX2 + 8, gRB), -- 1422
		Vec2(subX2 + subW - 8, gRB), -- 1422
		1, -- 1422
		toColor(PALETTE.silkDim, 130) -- 1422
	) -- 1422
	local cc = self.time % 3.2 / 3.2 -- 1423
	local calmed = cc > 0.65 -- 1424
	local xmX = subX2 + subW * 0.68 -- 1425
	local czsX = subX2 + subW * 0.32 -- 1426
	uiArt:tryPlace( -- 1427
		calmed and "child_idle" or "child_fear", -- 1427
		"tut_p3_cxm", -- 1427
		xmX, -- 1427
		gRB, -- 1427
		52, -- 1427
		72, -- 1427
		{facing = -1, layer = 4} -- 1427
	) -- 1427
	uiArt:tryPlace( -- 1428
		calmed and "soldier_idle" or "soldier_knock", -- 1428
		"tut_p3_czs", -- 1428
		czsX, -- 1428
		gRB, -- 1428
		76, -- 1428
		94, -- 1428
		{ -- 1428
			frame = math.floor(self.time * 5) % 2, -- 1428
			facing = 1, -- 1428
			layer = 4 -- 1428
		} -- 1428
	) -- 1428
	if not calmed then -- 1429
		local d = 0 -- 1430
		do -- 1430
			d = 0 -- 1431
			while d < 3 do -- 1431
				drawDiamond( -- 1432
					uiInkDraw, -- 1432
					xmX - 16 + d * 16, -- 1432
					gRB + 86, -- 1432
					4.5, -- 1432
					4.5, -- 1432
					toColor(PALETTE.rouge, 235) -- 1432
				) -- 1432
				d = d + 1 -- 1431
			end -- 1431
		end -- 1431
		local tapFlash = math.floor(cc * 10) % 2 == 0 and 1 or 0.3 -- 1434
		drawFloatingKeyBadge( -- 1435
			uiInkDraw, -- 1435
			texts, -- 1435
			czsX + 18, -- 1435
			gRB + 104, -- 1435
			interKey .. " x2", -- 1435
			PALETTE.amberCore, -- 1435
			tapFlash -- 1435
		) -- 1435
	else -- 1435
		drawCheckMark( -- 1437
			uiInkDraw, -- 1437
			xmX, -- 1437
			gRB + 86, -- 1437
			7.5, -- 1437
			toColor(PALETTE.emerald, 245) -- 1437
		) -- 1437
	end -- 1437
	texts:put( -- 1439
		"xs", -- 1439
		("走近连按两下 [" .. interKey) .. "]", -- 1439
		subX2 + subW * 0.5, -- 1439
		rBot.y + 20, -- 1439
		toColor(PALETTE.textMid), -- 1439
		0.5, -- 1439
		0.5, -- 1439
		"Center", -- 1439
		0.3, -- 1439
		0.9, -- 1439
		0.08 -- 1439
	) -- 1439
end -- 1271
function TutorialBookRenderer.prototype.drawPage4Stealth(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout) -- 1443
	local target = getActiveTarget() -- 1453
	local crouchKey = target:keyTagFor("crouch", mode, layout) -- 1454
	local interKey = target:keyTagFor("interact", mode, layout) -- 1455
	local aimKey = target:keyTagFor("aim", mode, layout) -- 1456
	local gap = 18 -- 1458
	local halfW = math.floor((stage.width - gap) * 0.5) -- 1459
	local left = Rect(stage.x, stage.y, halfW, stage.height) -- 1460
	local right = Rect(stage.x + halfW + gap, stage.y, stage.width - halfW - gap, stage.height) -- 1461
	uiDraw:drawRect( -- 1464
		left, -- 1464
		Color(13, 17, 26, 232) -- 1464
	) -- 1464
	drawFiligreeCorners( -- 1465
		uiInkDraw, -- 1465
		uiArt, -- 1465
		"tut_p4_l", -- 1465
		left.x, -- 1465
		left.y, -- 1465
		left.width, -- 1465
		left.height, -- 1465
		PALETTE.emeraldDim, -- 1465
		0.72, -- 1465
		22, -- 1465
		true, -- 1465
		2 -- 1465
	) -- 1465
	texts:put( -- 1466
		"md", -- 1466
		"压低脚步 · 蹲下钻低处", -- 1466
		left.x + 22, -- 1466
		left.y + left.height - 26, -- 1466
		toColor(PALETTE.textBright), -- 1466
		0, -- 1466
		0.5, -- 1466
		"Left", -- 1466
		1, -- 1466
		0.98, -- 1466
		0.08 -- 1466
	) -- 1466
	local pad = 20 -- 1469
	local innerW = left.width - pad * 2 -- 1470
	local topSubH = math.floor((left.height - 96) * 0.48) -- 1471
	local topSubY = left.y + left.height - 50 - topSubH -- 1472
	uiDraw:drawRect( -- 1473
		Rect(left.x + pad, topSubY, innerW, topSubH), -- 1473
		Color(11, 15, 22, 224) -- 1473
	) -- 1473
	uiInkDraw:drawRect( -- 1474
		Rect(left.x + pad, topSubY, innerW, topSubH), -- 1474
		Color(0, 0, 0, 0), -- 1474
		0.9, -- 1474
		toColor(PALETTE.emeraldDim, 145) -- 1474
	) -- 1474
	local gNoise = topSubY + 56 -- 1476
	local activePose = math.floor(self.time / 1.4) % 3 -- 1477
	local pulse = 0.85 + 0.15 * math.sin(self.time * 6) -- 1478
	local colW = innerW / 3 -- 1479
	local poses = {{slot = "child_run", r = 34, col = PALETTE.rouge, label = "跑 · 易惊敌"}, {slot = "child_idle", r = 22, col = PALETTE.amber, label = mode == "kbm" and "SHIFT 轻步" or "轻推摇杆"}, {slot = "child_crouch", r = 12, col = PALETTE.emerald, label = crouchKey .. " 蹲走"}} -- 1480
	local pi = 0 -- 1485
	do -- 1485
		pi = 0 -- 1486
		while pi < 3 do -- 1486
			local pSpec = poses[pi + 1] -- 1487
			local px = left.x + pad + colW * (pi + 0.5) -- 1488
			local focus = pi == activePose -- 1489
			local rr = pSpec.r * (focus and pulse or 0.92) -- 1490
			drawThinRing( -- 1491
				uiInkDraw, -- 1491
				Vec2(px, gNoise + 6), -- 1491
				rr, -- 1491
				focus and 2 or 1.3, -- 1491
				toColor(pSpec.col, focus and 245 or 140) -- 1491
			) -- 1491
			uiArt:tryPlace( -- 1492
				pSpec.slot, -- 1492
				"tut_p4_pose_" .. tostring(pi), -- 1492
				px, -- 1492
				gNoise + 4, -- 1492
				58, -- 1492
				72, -- 1492
				{ -- 1492
					frame = math.floor(self.time * 5) % 2, -- 1492
					facing = 1, -- 1492
					opacity = focus and 1 or 0.62, -- 1492
					layer = 4 -- 1492
				} -- 1492
			) -- 1492
			texts:put( -- 1493
				"xs", -- 1493
				pSpec.label, -- 1493
				px, -- 1493
				topSubY + 14, -- 1493
				toColor(focus and PALETTE.textBright or pSpec.col), -- 1493
				0.5, -- 1493
				0.5, -- 1493
				"Center", -- 1493
				0.2, -- 1493
				focus and 0.98 or 0.86, -- 1493
				0.08 -- 1493
			) -- 1493
			pi = pi + 1 -- 1486
		end -- 1486
	end -- 1486
	local botSubY = left.y + 44 -- 1497
	local botSubH = topSubY - botSubY - 14 -- 1498
	uiDraw:drawRect( -- 1499
		Rect(left.x + pad, botSubY, innerW, botSubH), -- 1499
		Color(11, 15, 22, 224) -- 1499
	) -- 1499
	uiInkDraw:drawRect( -- 1500
		Rect(left.x + pad, botSubY, innerW, botSubH), -- 1500
		Color(0, 0, 0, 0), -- 1500
		0.9, -- 1500
		toColor(PALETTE.cyanDim, 145) -- 1500
	) -- 1500
	local gDuck = botSubY + 26 -- 1502
	local tableCx = left.x + left.width * 0.5 -- 1503
	uiInkDraw:drawSegment( -- 1504
		Vec2(left.x + pad + 14, gDuck), -- 1504
		Vec2(left.x + pad + innerW - 14, gDuck), -- 1504
		1, -- 1504
		toColor(PALETTE.silkDim, 130) -- 1504
	) -- 1504
	uiArt:tryPlace( -- 1505
		"prop_table", -- 1505
		"tut_p4_table", -- 1505
		tableCx, -- 1505
		gDuck, -- 1505
		140, -- 1505
		74, -- 1505
		{layer = 2} -- 1505
	) -- 1505
	local dc = self.time % 3.6 / 3.6 -- 1507
	local xStart = left.x + pad + 54 -- 1508
	local xEnd = left.x + pad + innerW - 54 -- 1509
	local mx = xStart + (xEnd - xStart) * math.min(1, dc / 0.82) -- 1510
	local under = mx > tableCx - 86 and mx < tableCx + 86 -- 1511
	uiArt:tryPlace( -- 1512
		under and "child_crouch" or "child_run", -- 1512
		"tut_p4_duck_xm", -- 1512
		mx, -- 1512
		gDuck, -- 1512
		66, -- 1512
		78, -- 1512
		{ -- 1512
			frame = math.floor(self.time * 7) % 2, -- 1512
			facing = 1, -- 1512
			layer = 4 -- 1512
		} -- 1512
	) -- 1512
	if under then -- 1513
		drawFloatingKeyBadge( -- 1514
			uiInkDraw, -- 1514
			texts, -- 1514
			mx, -- 1514
			gDuck + 88, -- 1514
			crouchKey, -- 1514
			PALETTE.emerald, -- 1514
			1 -- 1514
		) -- 1514
	elseif dc >= 0.82 then -- 1515
		drawCheckMark( -- 1516
			uiInkDraw, -- 1516
			mx, -- 1516
			gDuck + 92, -- 1516
			7.5, -- 1516
			toColor(PALETTE.emerald, 245) -- 1516
		) -- 1516
	end -- 1516
	texts:put( -- 1519
		"xs", -- 1519
		("按 [" .. crouchKey) .. "] 蹲下钻桌底 / 矮洞，避开敌人视线", -- 1519
		left.x + left.width * 0.5, -- 1519
		left.y + 20, -- 1519
		toColor(PALETTE.amberCore), -- 1519
		0.5, -- 1519
		0.5, -- 1519
		"Center", -- 1519
		0.3, -- 1519
		0.92, -- 1519
		0.08 -- 1519
	) -- 1519
	uiDraw:drawRect( -- 1522
		right, -- 1522
		Color(13, 17, 26, 232) -- 1522
	) -- 1522
	drawFiligreeCorners( -- 1523
		uiInkDraw, -- 1523
		uiArt, -- 1523
		"tut_p4_r", -- 1523
		right.x, -- 1523
		right.y, -- 1523
		right.width, -- 1523
		right.height, -- 1523
		PALETTE.amberDim, -- 1523
		0.72, -- 1523
		22, -- 1523
		true, -- 1523
		2 -- 1523
	) -- 1523
	texts:put( -- 1524
		"md", -- 1524
		"丢瓶砸铁盆 · 声东击西", -- 1524
		right.x + 22, -- 1524
		right.y + right.height - 26, -- 1524
		toColor(PALETTE.textBright), -- 1524
		0, -- 1524
		0.5, -- 1524
		"Left", -- 1524
		1, -- 1524
		0.98, -- 1524
		0.08 -- 1524
	) -- 1524
	local rPad = 20 -- 1526
	local rInW = right.width - rPad * 2 -- 1527
	local sceneY = right.y + 114 -- 1528
	local sceneH = right.height - 166 -- 1529
	uiDraw:drawRect( -- 1530
		Rect(right.x + rPad, sceneY, rInW, sceneH), -- 1530
		Color(11, 15, 22, 224) -- 1530
	) -- 1530
	uiInkDraw:drawRect( -- 1531
		Rect(right.x + rPad, sceneY, rInW, sceneH), -- 1531
		Color(0, 0, 0, 0), -- 1531
		0.9, -- 1531
		toColor(PALETTE.amberDim, 150) -- 1531
	) -- 1531
	local gThrow = sceneY + 38 -- 1533
	uiInkDraw:drawSegment( -- 1534
		Vec2(right.x + rPad + 12, gThrow), -- 1534
		Vec2(right.x + rPad + rInW - 12, gThrow), -- 1534
		1.1, -- 1534
		toColor(PALETTE.silkDim, 145) -- 1534
	) -- 1534
	local xmX = right.x + rPad + rInW * 0.14 -- 1536
	local softX = right.x + rPad + rInW * 0.34 -- 1537
	local brickX = right.x + rPad + rInW * 0.51 -- 1538
	local basinX = right.x + rPad + rInW * 0.68 -- 1539
	local guardHomeX = right.x + rPad + rInW * 0.87 -- 1540
	uiArt:tryPlace( -- 1543
		"fe_bottle_rack", -- 1543
		"tut_p4_rack", -- 1543
		xmX - 28, -- 1543
		gThrow + 16, -- 1543
		36, -- 1543
		32, -- 1543
		{layer = 2} -- 1543
	) -- 1543
	uiArt:tryPlace( -- 1544
		"fe_ground_soft", -- 1544
		"tut_p4_soft", -- 1544
		softX, -- 1544
		gThrow - 2, -- 1544
		54, -- 1544
		14, -- 1544
		{layer = 2} -- 1544
	) -- 1544
	uiArt:tryPlace( -- 1545
		"fe_ground_brick", -- 1545
		"tut_p4_brick", -- 1545
		brickX, -- 1545
		gThrow - 2, -- 1545
		54, -- 1545
		14, -- 1545
		{layer = 2} -- 1545
	) -- 1545
	local tc = self.time % 4.4 / 4.4 -- 1547
	local landed = tc >= 0.46 -- 1548
	uiArt:tryPlace( -- 1549
		landed and "fe_basin_tilt" or "fe_basin_flat", -- 1549
		"tut_p4_basin", -- 1549
		basinX, -- 1549
		gThrow + 10, -- 1549
		48, -- 1549
		28, -- 1549
		{layer = 3} -- 1549
	) -- 1549
	local arcPeak = math.min(130, sceneH - 96) -- 1552
	local k = 0 -- 1553
	do -- 1553
		k = 0 -- 1554
		while k < 12 do -- 1554
			do -- 1554
				if k % 2 ~= 0 then -- 1555
					goto __continue177 -- 1555
				end -- 1555
				local t0 = k / 12 -- 1556
				local t1 = (k + 1) / 12 -- 1557
				local px0 = xmX + 16 + (basinX - (xmX + 16)) * t0 -- 1558
				local py0 = gThrow + 46 + math.sin(t0 * math.pi) * arcPeak -- 1559
				local px1 = xmX + 16 + (basinX - (xmX + 16)) * t1 -- 1560
				local py1 = gThrow + 46 + math.sin(t1 * math.pi) * arcPeak -- 1561
				uiInkDraw:drawSegment( -- 1562
					Vec2(px0, py0), -- 1562
					Vec2(px1, py1), -- 1562
					1.4, -- 1562
					toColor(PALETTE.amberCore, tc < 0.46 and 215 or 80) -- 1562
				) -- 1562
			end -- 1562
			::__continue177:: -- 1562
			k = k + 1 -- 1554
		end -- 1554
	end -- 1554
	if tc < 0.24 then -- 1566
		uiArt:tryPlace( -- 1567
			"child_aim", -- 1567
			"tut_p4_txm", -- 1567
			xmX, -- 1567
			gThrow, -- 1567
			64, -- 1567
			78, -- 1567
			{facing = 1, layer = 4} -- 1567
		) -- 1567
		drawFloatingKeyBadge( -- 1568
			uiInkDraw, -- 1568
			texts, -- 1568
			xmX + 24, -- 1568
			gThrow + 96, -- 1568
			aimKey, -- 1568
			PALETTE.amberCore, -- 1568
			1 -- 1568
		) -- 1568
	elseif tc < 0.46 then -- 1569
		uiArt:tryPlace( -- 1570
			"child_throw", -- 1570
			"tut_p4_txm", -- 1570
			xmX, -- 1570
			gThrow, -- 1570
			64, -- 1570
			78, -- 1570
			{facing = 1, layer = 4} -- 1570
		) -- 1570
		local fly = (tc - 0.24) / 0.22 -- 1571
		local bx = xmX + 16 + (basinX - (xmX + 16)) * fly -- 1572
		local by = gThrow + 46 + math.sin(fly * math.pi) * arcPeak -- 1573
		uiArt:tryPlace( -- 1574
			"prop_bottle", -- 1574
			"tut_p4_bot", -- 1574
			bx, -- 1574
			by, -- 1574
			18, -- 1574
			24, -- 1574
			{angle = fly * 420, layer = 5} -- 1574
		) -- 1574
	else -- 1574
		uiArt:tryPlace( -- 1576
			"child_crouch", -- 1576
			"tut_p4_txm", -- 1576
			xmX + 20 * math.min(1, (tc - 0.46) / 0.35), -- 1576
			gThrow, -- 1576
			64, -- 1576
			78, -- 1576
			{ -- 1576
				frame = math.floor(self.time * 6) % 2, -- 1576
				facing = 1, -- 1576
				layer = 4 -- 1576
			} -- 1576
		) -- 1576
		local ringT = math.min(1, (tc - 0.46) / 0.4) -- 1578
		local r1 = 12 + ringT * 38 -- 1579
		local r2 = 6 + math.max(0, ringT - 0.22) * 34 -- 1580
		local alpha = math.floor(235 * (1 - ringT * 0.72) + 0.5) -- 1581
		fillRadialGlow( -- 1582
			uiGlow, -- 1582
			basinX, -- 1582
			gThrow + 12, -- 1582
			34, -- 1582
			24, -- 1582
			toColor( -- 1582
				PALETTE.amberCore, -- 1582
				math.floor(95 * (1 - ringT * 0.6) + 0.5) -- 1582
			), -- 1582
			Color(244, 234, 214, 0), -- 1582
			10 -- 1582
		) -- 1582
		drawThinRing( -- 1583
			uiInkDraw, -- 1583
			Vec2(basinX, gThrow + 12), -- 1583
			r1, -- 1583
			2, -- 1583
			toColor(PALETTE.amberCore, alpha) -- 1583
		) -- 1583
		if ringT > 0.22 then -- 1584
			drawThinRing( -- 1585
				uiInkDraw, -- 1585
				Vec2(basinX, gThrow + 12), -- 1585
				r2, -- 1585
				1.6, -- 1585
				toColor(PALETTE.amber, alpha) -- 1585
			) -- 1585
		end -- 1585
	end -- 1585
	local gX = guardHomeX -- 1590
	local gFrame = 0 -- 1591
	local gFacing = -1 -- 1592
	if tc >= 0.52 and tc < 0.66 then -- 1593
		gFrame = 2 -- 1594
		texts:put( -- 1595
			"md", -- 1595
			"?", -- 1595
			gX, -- 1595
			gThrow + 104, -- 1595
			toColor(PALETTE.amberCore), -- 1595
			0.5, -- 1595
			0.5, -- 1595
			"Center", -- 1595
			0, -- 1595
			1, -- 1595
			0.08 -- 1595
		) -- 1595
	elseif tc >= 0.66 then -- 1596
		local walk = math.min(1, (tc - 0.66) / 0.28) -- 1597
		gX = guardHomeX - (guardHomeX - (basinX + 34)) * walk -- 1598
		gFrame = 1 -- 1599
		texts:put( -- 1600
			"sm", -- 1600
			"?", -- 1600
			gX, -- 1600
			gThrow + 104, -- 1600
			toColor(PALETTE.amberCore), -- 1600
			0.5, -- 1600
			0.5, -- 1600
			"Center", -- 1600
			0, -- 1600
			0.92, -- 1600
			0.08 -- 1600
		) -- 1600
	end -- 1600
	uiArt:tryPlace( -- 1602
		"scavenger", -- 1602
		"tut_p4_scav", -- 1602
		gX, -- 1602
		gThrow, -- 1602
		68, -- 1602
		92, -- 1602
		{frame = gFrame, facing = gFacing, layer = 4} -- 1602
	) -- 1602
	local legY = right.y + 68 -- 1605
	local legW = (rInW - 16) / 3 -- 1606
	local function drawMatPill(idx, title, accent, best) -- 1607
		local px = right.x + rPad + idx * (legW + 8) -- 1608
		uiDraw:drawRect( -- 1609
			Rect(px, legY, legW, 34), -- 1609
			best and Color(34, 28, 18, 232) or Color(16, 20, 30, 210) -- 1609
		) -- 1609
		uiInkDraw:drawRect( -- 1610
			Rect(px, legY, legW, 34), -- 1610
			Color(0, 0, 0, 0), -- 1610
			best and 1.35 or 0.85, -- 1610
			toColor(accent, best and 240 or 145) -- 1610
		) -- 1610
		texts:put( -- 1611
			"xs", -- 1611
			title, -- 1611
			px + legW * 0.5, -- 1611
			legY + 17, -- 1611
			toColor(best and PALETTE.amberCore or accent), -- 1611
			0.5, -- 1611
			0.5, -- 1611
			"Center", -- 1611
			0.3, -- 1611
			best and 0.98 or 0.9, -- 1611
			0.08 -- 1611
		) -- 1611
	end -- 1607
	drawMatPill(0, "软土 · 无声", PALETTE.textDim, false) -- 1613
	drawMatPill(1, "砖地 · 响一声", PALETTE.cyanCore, false) -- 1614
	drawMatPill(2, "铁盆 · 双响最久", PALETTE.amberCore, true) -- 1615
	texts:put( -- 1617
		"xs", -- 1617
		((("[" .. interKey) .. "] 拾瓶  ·  按住 [") .. aimKey) .. "] 瞄准松手投出", -- 1617
		right.x + right.width * 0.5, -- 1617
		right.y + 26, -- 1617
		toColor(PALETTE.amberCore), -- 1617
		0.5, -- 1617
		0.5, -- 1617
		"Center", -- 1617
		0.3, -- 1617
		0.94, -- 1617
		0.08 -- 1617
	) -- 1617
end -- 1443
____exports.JitTipCardRenderer = __TS__Class() -- 1639
local JitTipCardRenderer = ____exports.JitTipCardRenderer -- 1639
JitTipCardRenderer.name = "JitTipCardRenderer" -- 1639
function JitTipCardRenderer.prototype.____constructor(self) -- 1639
	self.activeKind = nil -- 1640
	self.elapsed = 0 -- 1641
	self.demoIdx = 0 -- 1642
	self.demoManual = false -- 1643
end -- 1639
function JitTipCardRenderer.prototype.show(self, kind) -- 1645
	if self.activeKind == kind then -- 1646
		return -- 1646
	end -- 1646
	self.activeKind = kind -- 1647
	self.elapsed = 0 -- 1648
	self.demoIdx = 0 -- 1649
	self.demoManual = false -- 1650
end -- 1645
function JitTipCardRenderer.prototype.dismiss(self) -- 1653
	self.activeKind = nil -- 1654
	self.elapsed = 0 -- 1655
end -- 1653
function JitTipCardRenderer.prototype.updateAndDraw(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, uiW, uiH, onSound) -- 1658
	if self.activeKind == nil then -- 1669
		return "none" -- 1669
	end -- 1669
	self.elapsed = self.elapsed + math.min( -- 1671
		0.05, -- 1671
		math.max(0, inp.dt) -- 1671
	) -- 1671
	if self.elapsed >= 18 then -- 1673
		self:dismiss() -- 1674
		return "dismissed" -- 1675
	end -- 1675
	local isReload = self.activeKind == "reload" -- 1678
	local cardW = 316 -- 1679
	local cardH = isReload and 252 or 220 -- 1680
	local slideT = math.min(1, self.elapsed / 0.24) -- 1681
	local ease = 1 - (1 - slideT) * (1 - slideT) -- 1682
	local targetX = uiW - cardW - 22 - inp.safe.right -- 1683
	local cardX = targetX + (1 - ease) * 72 -- 1684
	local cardY = uiH - 76 - inp.safe.top - cardH -- 1685
	local cardRect = Rect(cardX, cardY, cardW, cardH) -- 1686
	local closeBox = Rect(cardX + cardW - 74, cardY + cardH - 34, 62, 22) -- 1688
	local closeHover = inp.inside and closeBox:containsPoint(inp.pointer) -- 1689
	if inp.click and closeHover then -- 1691
		if onSound ~= nil then -- 1692
			onSound("confirm") -- 1692
		end -- 1692
		self:dismiss() -- 1693
		return "dismissed" -- 1694
	end -- 1694
	uiDraw:drawRect( -- 1698
		cardRect, -- 1698
		Color(13, 17, 27, 236) -- 1698
	) -- 1698
	drawFiligreeCorners( -- 1699
		uiInkDraw, -- 1699
		uiArt, -- 1699
		"jit_tip_frame", -- 1699
		cardX, -- 1699
		cardY, -- 1699
		cardW, -- 1699
		cardH, -- 1699
		PALETTE.amberCore, -- 1699
		0.82, -- 1699
		18, -- 1699
		true, -- 1699
		5 -- 1699
	) -- 1699
	uiDraw:drawRect( -- 1702
		closeBox, -- 1702
		Color(26, 32, 46, closeHover and 240 or 195) -- 1702
	) -- 1702
	uiInkDraw:drawRect( -- 1703
		closeBox, -- 1703
		Color(0, 0, 0, 0), -- 1703
		0.9, -- 1703
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 220) -- 1703
	) -- 1703
	texts:put( -- 1704
		"xs", -- 1704
		"知道了", -- 1704
		closeBox.x + closeBox.width * 0.5, -- 1704
		closeBox.y + closeBox.height * 0.5, -- 1704
		toColor(closeHover and PALETTE.amberCore or PALETTE.textBright), -- 1704
		0.5, -- 1704
		0.5, -- 1704
		"Center", -- 1704
		0.2, -- 1704
		0.92, -- 1704
		0.08 -- 1704
	) -- 1704
	if isReload then -- 1706
		texts:put( -- 1707
			"sm", -- 1707
			"新招 · 慢时换弹", -- 1707
			cardX + 16, -- 1707
			cardY + cardH - 23, -- 1707
			toColor(PALETTE.amberCore), -- 1707
			0, -- 1707
			0.5, -- 1707
			"Left", -- 1707
			0.8, -- 1707
			0.98, -- 1707
			0.08 -- 1707
		) -- 1707
		drawHairline( -- 1708
			uiInkDraw, -- 1708
			uiArt, -- 1708
			"jit_div", -- 1708
			cardX + cardW * 0.5, -- 1708
			cardY + cardH - 42, -- 1708
			cardW - 28, -- 1708
			PALETTE.silkDim, -- 1708
			0.5, -- 1708
			false, -- 1708
			2 -- 1708
		) -- 1708
		local pillW = math.floor((cardW - 40) / 3) -- 1710
		local pillY = cardY + 42 -- 1711
		local pillBoxes = {} -- 1712
		local i = 0 -- 1713
		do -- 1713
			i = 0 -- 1714
			while i < #RELOAD_DEMO_PATHS do -- 1714
				pillBoxes[#pillBoxes + 1] = Rect(cardX + 14 + i * (pillW + 6), pillY, pillW, 24) -- 1715
				i = i + 1 -- 1714
			end -- 1714
		end -- 1714
		local hitPill = hitRectIndex(pillBoxes, inp.pointer, inp.inside) -- 1717
		local consumed = false -- 1718
		if inp.click and hitPill >= 0 then -- 1719
			self.demoIdx = hitPill -- 1720
			self.demoManual = true -- 1721
			consumed = true -- 1722
			if onSound ~= nil then -- 1723
				onSound("hover") -- 1723
			end -- 1723
		end -- 1723
		local cycle = 2.6 -- 1726
		if not self.demoManual then -- 1727
			self.demoIdx = math.floor(self.elapsed / cycle) % #RELOAD_DEMO_PATHS -- 1728
		end -- 1728
		local demoProg = self.elapsed % cycle / cycle -- 1730
		drawReloadGridDemo( -- 1732
			uiDraw, -- 1732
			uiInkDraw, -- 1732
			uiArt, -- 1732
			uiGlow, -- 1732
			texts, -- 1732
			cardX + cardW * 0.5, -- 1732
			cardY + 134, -- 1732
			36, -- 1732
			self.demoIdx, -- 1732
			demoProg, -- 1732
			"jit_gl" -- 1732
		) -- 1732
		do -- 1732
			i = 0 -- 1734
			while i < #RELOAD_DEMO_PATHS do -- 1734
				local pb = pillBoxes[i + 1] -- 1735
				local d = RELOAD_DEMO_PATHS[i + 1] -- 1736
				local active = i == self.demoIdx -- 1737
				uiDraw:drawRect( -- 1738
					pb, -- 1738
					active and Color(28, 34, 48, 238) or Color(16, 20, 30, 195) -- 1738
				) -- 1738
				uiInkDraw:drawRect( -- 1739
					pb, -- 1739
					Color(0, 0, 0, 0), -- 1739
					active and 1.25 or 0.8, -- 1739
					toColor(d.col, active and 240 or 140) -- 1739
				) -- 1739
				texts:put( -- 1740
					"xs", -- 1740
					d.shortTag, -- 1740
					pb.x + pb.width * 0.5, -- 1740
					pb.y + pb.height * 0.5, -- 1740
					toColor(active and PALETTE.textBright or d.col), -- 1740
					0.5, -- 1740
					0.5, -- 1740
					"Center", -- 1740
					0.2, -- 1740
					0.94, -- 1740
					0.08 -- 1740
				) -- 1740
				i = i + 1 -- 1734
			end -- 1734
		end -- 1734
		local rKey = reloadKeyTextFor(inp.mode, inp.layout) -- 1743
		texts:put( -- 1744
			"xs", -- 1744
			("按 [" .. rKey) .. "] 开盘 · 左下连到右上", -- 1744
			cardX + cardW * 0.5, -- 1744
			cardY + 20, -- 1744
			toColor(PALETTE.textMid), -- 1744
			0.5, -- 1744
			0.5, -- 1744
			"Center", -- 1744
			0.3, -- 1744
			0.92, -- 1744
			0.08 -- 1744
		) -- 1744
		if consumed or inp.click and inp.inside and cardRect:containsPoint(inp.pointer) then -- 1745
			return "consumed" -- 1746
		end -- 1746
		return "none" -- 1748
	end -- 1748
	texts:put( -- 1752
		"sm", -- 1752
		"山腰工台 · 改制火铳", -- 1752
		cardX + 16, -- 1752
		cardY + cardH - 23, -- 1752
		toColor(PALETTE.amberCore), -- 1752
		0, -- 1752
		0.5, -- 1752
		"Left", -- 1752
		0.8, -- 1752
		0.98, -- 1752
		0.08 -- 1752
	) -- 1752
	drawHairline( -- 1753
		uiInkDraw, -- 1753
		uiArt, -- 1753
		"jit_div", -- 1753
		cardX + cardW * 0.5, -- 1753
		cardY + cardH - 42, -- 1753
		cardW - 28, -- 1753
		PALETTE.silkDim, -- 1753
		0.5, -- 1753
		false, -- 1753
		2 -- 1753
	) -- 1753
	local row1Y = cardY + cardH - 86 -- 1755
	local row2Y = cardY + cardH - 144 -- 1756
	local function drawRecipeRow(ry, matSlot, wepSlot, label, accent, key) -- 1757
		uiDraw:drawRect( -- 1758
			Rect(cardX + 14, ry - 22, cardW - 28, 46), -- 1758
			Color(18, 22, 32, 220) -- 1758
		) -- 1758
		uiInkDraw:drawRect( -- 1759
			Rect(cardX + 14, ry - 22, cardW - 28, 46), -- 1759
			Color(0, 0, 0, 0), -- 1759
			0.9, -- 1759
			toColor(accent, 155) -- 1759
		) -- 1759
		uiArt:tryPlace( -- 1760
			matSlot, -- 1760
			key .. "_m", -- 1760
			cardX + 38, -- 1760
			ry, -- 1760
			24, -- 1760
			30, -- 1760
			{layer = 4} -- 1760
		) -- 1760
		drawArrowSegment( -- 1761
			uiInkDraw, -- 1761
			cardX + 58, -- 1761
			ry, -- 1761
			cardX + 82, -- 1761
			ry, -- 1761
			toColor(accent, 230), -- 1761
			1.6 -- 1761
		) -- 1761
		uiArt:tryPlace( -- 1762
			wepSlot, -- 1762
			key .. "_w", -- 1762
			cardX + 124, -- 1762
			ry, -- 1762
			64, -- 1762
			24, -- 1762
			{layer = 4} -- 1762
		) -- 1762
		texts:put( -- 1763
			"xs", -- 1763
			label, -- 1763
			cardX + 168, -- 1763
			ry, -- 1763
			toColor(accent), -- 1763
			0, -- 1763
			0.5, -- 1763
			"Left", -- 1763
			0.3, -- 1763
			0.96, -- 1763
			0.08 -- 1763
		) -- 1763
	end -- 1757
	drawRecipeRow( -- 1765
		row1Y, -- 1765
		"fe_icon_wood_tally", -- 1765
		"fe_weapon_lantern_gun", -- 1765
		"引路灯铳 · 强灯纹", -- 1765
		PALETTE.amberCore, -- 1765
		"jit_cr_1" -- 1765
	) -- 1765
	drawRecipeRow( -- 1766
		row2Y, -- 1766
		"fe_icon_bell_tally", -- 1766
		"fe_weapon_echo_gun", -- 1766
		"回声铳 · 强铃纹", -- 1766
		PALETTE.cyanCore, -- 1766
		"jit_cr_2" -- 1766
	) -- 1766
	local interKey = getActiveTarget():keyTagFor("interact", inp.mode, inp.layout) -- 1768
	texts:put( -- 1769
		"xs", -- 1769
		("走近工台按 [" .. interKey) .. "] 改制并当场试射", -- 1769
		cardX + cardW * 0.5, -- 1769
		cardY + 24, -- 1769
		toColor(PALETTE.textMid), -- 1769
		0.5, -- 1769
		0.5, -- 1769
		"Center", -- 1769
		0.3, -- 1769
		0.92, -- 1769
		0.08 -- 1769
	) -- 1769
	if inp.click and inp.inside and cardRect:containsPoint(inp.pointer) then -- 1771
		return "consumed" -- 1772
	end -- 1772
	return "none" -- 1774
end -- 1658
return ____exports -- 1658
