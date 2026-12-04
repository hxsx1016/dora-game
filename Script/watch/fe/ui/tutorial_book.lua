-- [ts]: tutorial_book.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArrayFindIndex = ____lualib.__TS__ArrayFindIndex -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 16
local Color = ____Dora.Color -- 16
local Rect = ____Dora.Rect -- 16
local Vec2 = ____Dora.Vec2 -- 16
local ____theme = require("Script.watch.fe.theme") -- 18
local PALETTE = ____theme.PALETTE -- 19
local drawDiamond = ____theme.drawDiamond -- 22
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 23
local drawHairline = ____theme.drawHairline -- 24
local drawSilkKeycap = ____theme.drawSilkKeycap -- 25
local fillRadialGlow = ____theme.fillRadialGlow -- 28
local toColor = ____theme.toColor -- 29
local ____reload_glyph = require("Script.watch.fe.ui.reload_glyph") -- 32
local drawReloadPatternGlyph = ____reload_glyph.drawReloadPatternGlyph -- 32
local ____target = require("Script.watch.target") -- 34
local getActiveTarget = ____target.getActiveTarget -- 34
____exports.TUTORIAL_BOOK_PAGES = { -- 61
	{id = "controls", shortTitle = "一 操控", fullTitle = "操控模式全览"}, -- 62
	{id = "basics", shortTitle = "二 纵深", fullTitle = "双主角、纵深与游戏辅助"}, -- 63
	{id = "combat", shortTitle = "三 交锋", fullTitle = "周戍 · 掩体交锋与护送"}, -- 64
	{id = "stealth", shortTitle = "四 潜行", fullTitle = "小满 · 潜行声响与投瓶"}, -- 65
	{id = "advanced", shortTitle = "五 进阶", fullTitle = "换弹盘、工台与双线分叉"} -- 66
} -- 66
local function hitRectIndex(boxes, ptr, inside) -- 76
	if not inside then -- 76
		return -1 -- 77
	end -- 77
	local i = 0 -- 78
	do -- 78
		i = 0 -- 79
		while i < #boxes do -- 79
			if boxes[i + 1]:containsPoint(ptr) then -- 79
				return i -- 80
			end -- 80
			i = i + 1 -- 79
		end -- 79
	end -- 79
	return -1 -- 82
end -- 76
local function drawKeyBox(draw, texts, x, y, w, h, label, accent, highlight) -- 85
	if highlight == nil then -- 85
		highlight = false -- 94
	end -- 94
	local bg = highlight and Color(34, 42, 56, 232) or Color(16, 20, 30, 218) -- 96
	draw:drawRect( -- 97
		Rect(x, y, w, h), -- 97
		bg, -- 97
		highlight and 1.3 or 0.85, -- 97
		toColor(accent, highlight and 235 or 155) -- 97
	) -- 97
	texts:put( -- 98
		"xs", -- 98
		label, -- 98
		x + w * 0.5, -- 98
		y + h * 0.5, -- 98
		toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 98
		0.5, -- 98
		0.5, -- 98
		"Center", -- 98
		0, -- 98
		0.96, -- 98
		0.08 -- 98
	) -- 98
end -- 85
local function drawArrowSegment(draw, x0, y0, x1, y1, col, width) -- 101
	if width == nil then -- 101
		width = 1.6 -- 108
	end -- 108
	draw:drawSegment( -- 110
		Vec2(x0, y0), -- 110
		Vec2(x1, y1), -- 110
		width, -- 110
		col -- 110
	) -- 110
	local dx = x1 - x0 -- 111
	local dy = y1 - y0 -- 112
	local len = math.sqrt(dx * dx + dy * dy) -- 113
	if len < 4 then -- 113
		return -- 114
	end -- 114
	local ux = dx / len -- 115
	local uy = dy / len -- 116
	local px = -uy -- 117
	local py = ux -- 118
	local head = 7 -- 119
	draw:drawPolygon( -- 120
		{ -- 120
			Vec2(x1, y1), -- 121
			Vec2(x1 - ux * head + px * 4.5, y1 - uy * head + py * 4.5), -- 122
			Vec2(x1 - ux * head - px * 4.5, y1 - uy * head - py * 4.5) -- 123
		}, -- 123
		col -- 124
	) -- 124
end -- 101
____exports.TutorialBookRenderer = __TS__Class() -- 127
local TutorialBookRenderer = ____exports.TutorialBookRenderer -- 127
TutorialBookRenderer.name = "TutorialBookRenderer" -- 127
function TutorialBookRenderer.prototype.____constructor(self) -- 127
	self.page = 0 -- 128
	self.modeTab = "kbm" -- 129
	self.modeTabManual = false -- 130
	self.time = 0 -- 131
end -- 127
function TutorialBookRenderer.prototype.reset(self, defaultMode) -- 133
	self.page = 0 -- 134
	if defaultMode ~= nil then -- 134
		self.modeTab = defaultMode -- 136
	end -- 136
	self.modeTabManual = false -- 138
end -- 133
function TutorialBookRenderer.prototype.updateAndDraw(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, canLaunchStage, backLabel, onSound) -- 141
	if backLabel == nil then -- 141
		backLabel = "返回标题" -- 151
	end -- 151
	self.time = self.time + math.min( -- 154
		0.05, -- 154
		math.max(0, inp.dt) -- 154
	) -- 154
	local target = getActiveTarget() -- 155
	local modeTabs = target.controlsGuideTabs -- 156
	local hasMultiModes = #modeTabs > 1 -- 157
	if not self.modeTabManual or __TS__ArrayFindIndex( -- 157
		modeTabs, -- 158
		function(____, t) return t.mode == self.modeTab end -- 158
	) < 0 then -- 158
		self.modeTab = __TS__ArrayFindIndex( -- 159
			modeTabs, -- 159
			function(____, t) return t.mode == inp.mode end -- 159
		) >= 0 and inp.mode or modeTabs[1].mode -- 159
	end -- 159
	local marginX = math.max( -- 162
		64, -- 162
		48 + math.max(inp.safe.left, inp.safe.right) -- 162
	) -- 162
	local topHeadY = h - 54 - inp.safe.top * 0.35 -- 163
	local modeTabW = 74 -- 166
	local modeTabH = 26 -- 167
	local modeTabGap = 8 -- 168
	local modeBoxes = {} -- 169
	local ctaW = canLaunchStage and 156 or 0 -- 170
	local ctaH = 34 -- 171
	local ctaX = w - marginX - ctaW -- 172
	local ctaY = topHeadY - ctaH * 0.5 -- 173
	local ctaBox = Rect(ctaX, ctaY, ctaW, ctaH) -- 174
	local ctaHover = canLaunchStage and inp.inside and ctaBox:containsPoint(inp.pointer) -- 175
	if hasMultiModes then -- 175
		local totalModeW = modeTabW * #modeTabs + modeTabGap * (#modeTabs - 1) -- 178
		local rightAnchor = canLaunchStage and ctaX - 18 or w - marginX -- 179
		local modeStartX = rightAnchor - totalModeW -- 180
		local modeY = topHeadY - modeTabH * 0.5 -- 181
		local k = 0 -- 182
		do -- 182
			k = 0 -- 183
			while k < #modeTabs do -- 183
				modeBoxes[#modeBoxes + 1] = Rect(modeStartX + (modeTabW + modeTabGap) * k, modeY, modeTabW, modeTabH) -- 184
				k = k + 1 -- 183
			end -- 183
		end -- 183
	end -- 183
	local hitMode = hitRectIndex(modeBoxes, inp.pointer, inp.inside) -- 187
	if hasMultiModes then -- 187
		if inp.click and hitMode >= 0 then -- 187
			if self.modeTab ~= modeTabs[hitMode + 1].mode and onSound ~= nil then -- 187
				onSound("toggle") -- 190
			end -- 190
			self.modeTab = modeTabs[hitMode + 1].mode -- 191
			self.modeTabManual = true -- 192
		elseif inp.prevTab then -- 192
			local cur = __TS__ArrayFindIndex( -- 194
				modeTabs, -- 194
				function(____, t) return t.mode == self.modeTab end -- 194
			) -- 194
			self.modeTab = modeTabs[((cur >= 0 and cur or 0) + #modeTabs - 1) % #modeTabs + 1].mode -- 195
			self.modeTabManual = true -- 196
			if onSound ~= nil then -- 196
				onSound("toggle") -- 197
			end -- 197
		elseif inp.nextTab then -- 197
			local cur = __TS__ArrayFindIndex( -- 199
				modeTabs, -- 199
				function(____, t) return t.mode == self.modeTab end -- 199
			) -- 199
			self.modeTab = modeTabs[((cur >= 0 and cur or 0) + 1) % #modeTabs + 1].mode -- 200
			self.modeTabManual = true -- 201
			if onSound ~= nil then -- 201
				onSound("toggle") -- 202
			end -- 202
		end -- 202
	end -- 202
	local pageBarY = topHeadY - 58 -- 207
	local pageCount = #____exports.TUTORIAL_BOOK_PAGES -- 208
	local pageGap = 10 -- 209
	local pageBarW = math.min(w - marginX * 2, 760) -- 210
	local pageTabW = (pageBarW - pageGap * (pageCount - 1)) / pageCount -- 211
	local pageStartX = marginX -- 212
	local pageBoxes = {} -- 213
	local pi = 0 -- 214
	do -- 214
		pi = 0 -- 215
		while pi < pageCount do -- 215
			pageBoxes[#pageBoxes + 1] = Rect(pageStartX + pi * (pageTabW + pageGap), pageBarY, pageTabW, 30) -- 216
			pi = pi + 1 -- 215
		end -- 215
	end -- 215
	local hitPage = hitRectIndex(pageBoxes, inp.pointer, inp.inside) -- 218
	local footerY = 34 + inp.safe.bottom * 0.4 -- 221
	local backBox = Rect(marginX - 4, footerY - 6, 216, 40) -- 222
	local backHover = inp.inside and backBox:containsPoint(inp.pointer) -- 223
	local navBtnW = 108 -- 224
	local navBtnH = 32 -- 225
	local prevBox = Rect(w * 0.5 - navBtnW - 36, footerY - 2, navBtnW, navBtnH) -- 226
	local nextBox = Rect(w * 0.5 + 36, footerY - 2, navBtnW, navBtnH) -- 227
	local prevHover = inp.inside and prevBox:containsPoint(inp.pointer) -- 228
	local nextHover = inp.inside and nextBox:containsPoint(inp.pointer) -- 229
	if inp.back or inp.rightClick or inp.click and backHover then -- 229
		if onSound ~= nil then -- 229
			onSound("back") -- 233
		end -- 233
		return "back" -- 234
	end -- 234
	if canLaunchStage and inp.click and ctaHover then -- 234
		if onSound ~= nil then -- 234
			onSound("start") -- 237
		end -- 237
		return "startTutorial" -- 238
	end -- 238
	if inp.click and hitPage >= 0 then -- 238
		if self.page ~= hitPage and onSound ~= nil then -- 238
			onSound("hover") -- 241
		end -- 241
		self.page = hitPage -- 242
	elseif inp.left or inp.swipeRight or inp.wheelY > 0.25 or inp.click and prevHover then -- 242
		self.page = (self.page + pageCount - 1) % pageCount -- 244
		if onSound ~= nil then -- 244
			onSound("hover") -- 245
		end -- 245
	elseif inp.right or inp.swipeLeft or inp.wheelY < -0.25 or inp.click and nextHover then -- 245
		self.page = (self.page + 1) % pageCount -- 247
		if onSound ~= nil then -- 247
			onSound("hover") -- 248
		end -- 248
	elseif inp.confirm and not (inp.click and (hitMode >= 0 or hitPage >= 0 or prevHover or nextHover or ctaHover)) then -- 248
		if self.page < pageCount - 1 then -- 248
			self.page = self.page + 1 -- 251
			if onSound ~= nil then -- 251
				onSound("hover") -- 252
			end -- 252
		elseif canLaunchStage then -- 252
			if onSound ~= nil then -- 252
				onSound("start") -- 254
			end -- 254
			return "startTutorial" -- 255
		else -- 255
			if onSound ~= nil then -- 255
				onSound("back") -- 257
			end -- 257
			return "back" -- 258
		end -- 258
	end -- 258
	uiDraw:drawRect( -- 263
		Rect(0, 0, w, h), -- 263
		Color(9, 12, 19, 224) -- 263
	) -- 263
	texts:put( -- 264
		"banner", -- 264
		"新手教程", -- 264
		marginX, -- 264
		topHeadY, -- 264
		toColor(PALETTE.textBright), -- 264
		0, -- 264
		0.5, -- 264
		"Left", -- 264
		4, -- 264
		0.98, -- 264
		0.1 -- 264
	) -- 264
	local curPageMeta = ____exports.TUTORIAL_BOOK_PAGES[self.page + 1] -- 265
	local modeCaption = self.modeTab == "touch" and "触屏" or (self.modeTab == "gamepad" and "手柄" or "键鼠") -- 266
	texts:put( -- 267
		"xs", -- 268
		(curPageMeta.fullTitle .. " · 当前图解：") .. modeCaption, -- 269
		marginX + 190, -- 270
		topHeadY - 3, -- 271
		toColor(PALETTE.amberCore), -- 272
		0, -- 273
		0.5, -- 274
		"Left", -- 275
		1.2, -- 276
		0.9, -- 277
		0.08 -- 278
	) -- 278
	drawHairline( -- 280
		uiInkDraw, -- 280
		uiArt, -- 280
		"tut_top_line", -- 280
		w * 0.5, -- 280
		topHeadY - 24, -- 280
		w - marginX * 2, -- 280
		PALETTE.silkDim, -- 280
		0.55, -- 280
		false, -- 280
		2 -- 280
	) -- 280
	if hasMultiModes then -- 280
		local ti = 0 -- 284
		do -- 284
			ti = 0 -- 285
			while ti < #modeBoxes do -- 285
				local tb = modeBoxes[ti + 1] -- 286
				local active = self.modeTab == modeTabs[ti + 1].mode -- 287
				local hover = hitMode == ti -- 288
				uiInkDraw:drawRect( -- 289
					tb, -- 290
					active and toColor(PALETTE.cyanDim, 145) or Color(14, 18, 28, hover and 190 or 135), -- 291
					0.9, -- 292
					toColor(active and PALETTE.cyanCore or (hover and PALETTE.textBright or PALETTE.silkDim), active and 230 or 150) -- 293
				) -- 293
				texts:put( -- 295
					"xs", -- 295
					modeTabs[ti + 1].label, -- 295
					tb.x + tb.width * 0.5, -- 295
					tb.y + tb.height * 0.5, -- 295
					toColor(active and PALETTE.textBright or PALETTE.textMid), -- 295
					0.5, -- 295
					0.5, -- 295
					"Center", -- 295
					0.6, -- 295
					active and 0.98 or 0.84, -- 295
					0.08 -- 295
				) -- 295
				ti = ti + 1 -- 285
			end -- 285
		end -- 285
	end -- 285
	if canLaunchStage then -- 285
		local breathe = 0.78 + 0.22 * math.sin(self.time * 3) -- 301
		fillRadialGlow( -- 302
			uiGlow, -- 302
			ctaX + ctaW * 0.5, -- 302
			ctaY + ctaH * 0.5, -- 302
			ctaW * 0.62, -- 302
			28, -- 302
			toColor(PALETTE.rouge, (ctaHover and 85 or 48) * breathe), -- 302
			Color(182, 58, 56, 0), -- 302
			12 -- 302
		) -- 302
		uiDraw:drawRect( -- 303
			ctaBox, -- 303
			toColor(ctaHover and PALETTE.rouge or PALETTE.rougeSoft, ctaHover and 235 or 205), -- 303
			1.2, -- 303
			toColor(PALETTE.crimsonCore, 235) -- 303
		) -- 303
		texts:put( -- 304
			"sm", -- 304
			"开始新手演练", -- 304
			ctaX + ctaW * 0.5, -- 304
			ctaY + ctaH * 0.5, -- 304
			toColor(PALETTE.sealText), -- 304
			0.5, -- 304
			0.5, -- 304
			"Center", -- 304
			1.4, -- 304
			1, -- 304
			0.08 -- 304
		) -- 304
	end -- 304
	do -- 304
		pi = 0 -- 308
		while pi < pageCount do -- 308
			local pb = pageBoxes[pi + 1] -- 309
			local active = self.page == pi -- 310
			local hover = hitPage == pi -- 311
			uiDraw:drawRect( -- 312
				pb, -- 313
				active and toColor(PALETTE.rougeSoft, 160) or Color(14, 18, 28, hover and 185 or 138), -- 314
				active and 1.2 or 0.8, -- 315
				toColor(active and PALETTE.rouge or (hover and PALETTE.silkLine or PALETTE.silkDim), active and 235 or 145) -- 316
			) -- 316
			texts:put( -- 318
				"xs", -- 318
				____exports.TUTORIAL_BOOK_PAGES[pi + 1].shortTitle, -- 318
				pb.x + pb.width * 0.5, -- 318
				pb.y + pb.height * 0.5, -- 318
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 318
				0.5, -- 318
				0.5, -- 318
				"Center", -- 318
				0.8, -- 318
				active and 1 or 0.84, -- 318
				0.08 -- 318
			) -- 318
			pi = pi + 1 -- 308
		end -- 308
	end -- 308
	local areaY = 86 + inp.safe.bottom * 0.4 -- 322
	local areaH = math.max(300, pageBarY - 14 - areaY) -- 323
	local areaW = w - marginX * 2 -- 324
	local leftW = math.floor(areaW * 0.48 + 0.5) -- 325
	local gapW = 24 -- 326
	local rightW = areaW - leftW - gapW -- 327
	local leftRect = Rect(marginX, areaY, leftW, areaH) -- 328
	local rightRect = Rect(marginX + leftW + gapW, areaY, rightW, areaH) -- 329
	uiDraw:drawRect( -- 332
		leftRect, -- 332
		Color(15, 19, 28, 224) -- 332
	) -- 332
	drawFiligreeCorners( -- 333
		uiInkDraw, -- 333
		uiArt, -- 333
		"tut_left_box", -- 333
		leftRect.x, -- 333
		leftRect.y, -- 333
		leftRect.width, -- 333
		leftRect.height, -- 333
		PALETTE.silkDim, -- 333
		0.65, -- 333
		24, -- 333
		true, -- 333
		2 -- 333
	) -- 333
	if self.page == 0 then -- 333
		self:drawPage1Controls( -- 336
			uiDraw, -- 336
			uiInkDraw, -- 336
			uiArt, -- 336
			uiGlow, -- 336
			texts, -- 336
			leftRect, -- 336
			rightRect, -- 336
			self.modeTab, -- 336
			inp.layout, -- 336
			hasMultiModes -- 336
		) -- 336
	elseif self.page == 1 then -- 336
		self:drawPage2Basics( -- 338
			uiDraw, -- 338
			uiInkDraw, -- 338
			uiArt, -- 338
			uiGlow, -- 338
			texts, -- 338
			leftRect, -- 338
			rightRect, -- 338
			self.modeTab -- 338
		) -- 338
	elseif self.page == 2 then -- 338
		self:drawPage3Combat( -- 340
			uiDraw, -- 340
			uiInkDraw, -- 340
			uiArt, -- 340
			uiGlow, -- 340
			texts, -- 340
			leftRect, -- 340
			rightRect, -- 340
			self.modeTab, -- 340
			inp.layout -- 340
		) -- 340
	elseif self.page == 3 then -- 340
		self:drawPage4Stealth( -- 342
			uiDraw, -- 342
			uiInkDraw, -- 342
			uiArt, -- 342
			uiGlow, -- 342
			texts, -- 342
			leftRect, -- 342
			rightRect, -- 342
			self.modeTab, -- 342
			inp.layout -- 342
		) -- 342
	else -- 342
		self:drawPage5Advanced( -- 344
			uiDraw, -- 344
			uiInkDraw, -- 344
			uiArt, -- 344
			uiGlow, -- 344
			texts, -- 344
			leftRect, -- 344
			rightRect, -- 344
			self.modeTab, -- 344
			inp.layout -- 344
		) -- 344
	end -- 344
	local backKey = inp.mode == "gamepad" and target:keyTagFor("back", "gamepad", inp.layout) or (inp.mode == "touch" and "返回" or "ESC / 右键") -- 348
	local backKeyW = inp.mode == "touch" and 64 or 96 -- 351
	drawSilkKeycap( -- 352
		uiInkDraw, -- 352
		texts, -- 352
		marginX, -- 352
		footerY + 2, -- 352
		backKeyW, -- 352
		24, -- 352
		backKey, -- 352
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 352
		0.94, -- 352
		backHover -- 352
	) -- 352
	texts:put( -- 353
		"sm", -- 353
		backLabel, -- 353
		marginX + backKeyW + 10, -- 353
		footerY + 14, -- 353
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 353
		0, -- 353
		0.5, -- 353
		"Left", -- 353
		1.4, -- 353
		0.94, -- 353
		0.08 -- 353
	) -- 353
	uiInkDraw:drawRect( -- 356
		prevBox, -- 356
		Color(16, 20, 30, prevHover and 220 or 165), -- 356
		0.9, -- 356
		toColor(prevHover and PALETTE.amberCore or PALETTE.silkDim, prevHover and 225 or 145) -- 356
	) -- 356
	texts:put( -- 357
		"xs", -- 357
		"< 上一页", -- 357
		prevBox.x + prevBox.width * 0.5, -- 357
		prevBox.y + prevBox.height * 0.5, -- 357
		toColor(prevHover and PALETTE.amberCore or PALETTE.textMid), -- 357
		0.5, -- 357
		0.5, -- 357
		"Center", -- 357
		0.6, -- 357
		0.95, -- 357
		0.08 -- 357
	) -- 357
	texts:put( -- 358
		"sm", -- 358
		(tostring(self.page + 1) .. " / ") .. tostring(pageCount), -- 358
		w * 0.5, -- 358
		footerY + 14, -- 358
		toColor(PALETTE.textBright), -- 358
		0.5, -- 358
		0.5, -- 358
		"Center", -- 358
		0.8, -- 358
		0.95, -- 358
		0.08 -- 358
	) -- 358
	uiInkDraw:drawRect( -- 359
		nextBox, -- 359
		Color(16, 20, 30, nextHover and 220 or 165), -- 359
		0.9, -- 359
		toColor(nextHover and PALETTE.amberCore or PALETTE.silkDim, nextHover and 225 or 145) -- 359
	) -- 359
	texts:put( -- 360
		"xs", -- 360
		"下一页 >", -- 360
		nextBox.x + nextBox.width * 0.5, -- 360
		nextBox.y + nextBox.height * 0.5, -- 360
		toColor(nextHover and PALETTE.amberCore or PALETTE.textMid), -- 360
		0.5, -- 360
		0.5, -- 360
		"Center", -- 360
		0.6, -- 360
		0.95, -- 360
		0.08 -- 360
	) -- 360
	local rightNote = canLaunchStage and (hasMultiModes and "左右键翻页 · LB/RB 切端 · 随时点右上进入实操" or "左右键或滚轮翻页 · 随时点右上进入实操演练") or "暂停中可随时查阅 · 返回标题页可进入实操演练" -- 362
	texts:put( -- 365
		"xs", -- 365
		rightNote, -- 365
		w - marginX, -- 365
		footerY + 14, -- 365
		toColor(PALETTE.textDim), -- 365
		1, -- 365
		0.5, -- 365
		"Right", -- 365
		0.6, -- 365
		0.86, -- 365
		0.08 -- 365
	) -- 365
	return "none" -- 367
end -- 141
function TutorialBookRenderer.prototype.drawRightCards(self, uiDraw, uiInkDraw, texts, box, sectionTitle, cards) -- 371
	local topY = box.y + box.height - 16 -- 379
	texts:put( -- 380
		"md", -- 380
		sectionTitle, -- 380
		box.x + 6, -- 380
		topY, -- 380
		toColor(PALETTE.textBright), -- 380
		0, -- 380
		0.5, -- 380
		"Left", -- 380
		1.8, -- 380
		0.98, -- 380
		0.08 -- 380
	) -- 380
	local listTop = topY - 28 -- 381
	local availH = math.max(220, listTop - box.y) -- 382
	local gap = 12 -- 383
	local cardH = math.floor((availH - gap * (#cards - 1)) / #cards) -- 384
	local i = 0 -- 386
	do -- 386
		i = 0 -- 387
		while i < #cards do -- 387
			local c = cards[i + 1] -- 388
			local cy = listTop - (i + 1) * cardH - i * gap -- 389
			uiDraw:drawRect( -- 390
				Rect(box.x, cy, box.width, cardH), -- 390
				Color(15, 19, 29, 214), -- 390
				0.85, -- 390
				toColor(c.accent, 118) -- 390
			) -- 390
			uiDraw:drawRect( -- 391
				Rect(box.x, cy, 3.5, cardH), -- 391
				toColor(c.accent, 235) -- 391
			) -- 391
			local titleY = cy + cardH - 22 -- 392
			local line1Y = cy + cardH * 0.44 -- 393
			local line2Y = cy + 20 -- 394
			drawDiamond( -- 395
				uiInkDraw, -- 395
				box.x + 17, -- 395
				titleY, -- 395
				4.2, -- 395
				4.2, -- 395
				toColor(c.accent, 235) -- 395
			) -- 395
			texts:put( -- 396
				"sm", -- 396
				c.title, -- 396
				box.x + 28, -- 396
				titleY, -- 396
				toColor(c.accent), -- 396
				0, -- 396
				0.5, -- 396
				"Left", -- 396
				0.8, -- 396
				0.98, -- 396
				0.08 -- 396
			) -- 396
			texts:put( -- 397
				"xs", -- 397
				c.line1, -- 397
				box.x + 16, -- 397
				line1Y, -- 397
				toColor(PALETTE.textBright), -- 397
				0, -- 397
				0.5, -- 397
				"Left", -- 397
				0.4, -- 397
				0.94, -- 397
				0.08 -- 397
			) -- 397
			if c.line2 ~= "" then -- 397
				texts:put( -- 399
					"xs", -- 399
					c.line2, -- 399
					box.x + 16, -- 399
					line2Y, -- 399
					toColor(PALETTE.textMid), -- 399
					0, -- 399
					0.5, -- 399
					"Left", -- 399
					0.4, -- 399
					0.88, -- 399
					0.08 -- 399
				) -- 399
			end -- 399
			i = i + 1 -- 387
		end -- 387
	end -- 387
end -- 371
function TutorialBookRenderer.prototype.drawPage1Controls(self, uiDraw, uiInkDraw, _uiArt, uiGlow, texts, left, right, mode, layout, hasMultiModes) -- 405
	local cx = left.x + left.width * 0.5 -- 417
	local cy = left.y + left.height * 0.5 -- 418
	if mode == "kbm" then -- 418
		texts:put( -- 421
			"sm", -- 421
			"键鼠区位示意图（左手位移机关 · 右手瞄射换弹）", -- 421
			cx, -- 421
			left.y + left.height - 26, -- 421
			toColor(PALETTE.cyanCore), -- 421
			0.5, -- 421
			0.5, -- 421
			"Center", -- 421
			0.8, -- 421
			0.96, -- 421
			0.08 -- 421
		) -- 421
		local kbX = left.x + 28 -- 424
		local kbY = cy - 66 -- 425
		local ks = 44 -- 426
		local kg = 7 -- 427
		drawKeyBox( -- 428
			uiInkDraw, -- 428
			texts, -- 428
			kbX, -- 428
			kbY + (ks + kg) * 2, -- 428
			ks, -- 428
			ks, -- 428
			"Q", -- 428
			PALETTE.amber, -- 428
			true -- 428
		) -- 428
		drawKeyBox( -- 429
			uiInkDraw, -- 429
			texts, -- 429
			kbX + ks + kg, -- 429
			kbY + (ks + kg) * 2, -- 429
			ks, -- 429
			ks, -- 429
			"W", -- 429
			PALETTE.cyanCore, -- 429
			true -- 429
		) -- 429
		drawKeyBox( -- 430
			uiInkDraw, -- 430
			texts, -- 430
			kbX + (ks + kg) * 2, -- 430
			kbY + (ks + kg) * 2, -- 430
			ks, -- 430
			ks, -- 430
			"E", -- 430
			PALETTE.amberCore, -- 430
			true -- 430
		) -- 430
		drawKeyBox( -- 431
			uiInkDraw, -- 431
			texts, -- 431
			kbX + (ks + kg) * 3, -- 431
			kbY + (ks + kg) * 2, -- 431
			ks, -- 431
			ks, -- 431
			"R", -- 431
			PALETTE.silkDim, -- 431
			false -- 431
		) -- 431
		drawKeyBox( -- 433
			uiInkDraw, -- 433
			texts, -- 433
			kbX, -- 433
			kbY + ks + kg, -- 433
			ks, -- 433
			ks, -- 433
			"A", -- 433
			PALETTE.cyanCore, -- 433
			true -- 433
		) -- 433
		drawKeyBox( -- 434
			uiInkDraw, -- 434
			texts, -- 434
			kbX + ks + kg, -- 434
			kbY + ks + kg, -- 434
			ks, -- 434
			ks, -- 434
			"S", -- 434
			PALETTE.cyanCore, -- 434
			true -- 434
		) -- 434
		drawKeyBox( -- 435
			uiInkDraw, -- 435
			texts, -- 435
			kbX + (ks + kg) * 2, -- 435
			kbY + ks + kg, -- 435
			ks, -- 435
			ks, -- 435
			"D", -- 435
			PALETTE.cyanCore, -- 435
			true -- 435
		) -- 435
		drawKeyBox( -- 436
			uiInkDraw, -- 436
			texts, -- 436
			kbX + (ks + kg) * 3, -- 436
			kbY + ks + kg, -- 436
			ks, -- 436
			ks, -- 436
			"F", -- 436
			PALETTE.amber, -- 436
			true -- 436
		) -- 436
		drawKeyBox( -- 438
			uiInkDraw, -- 438
			texts, -- 438
			kbX, -- 438
			kbY, -- 438
			ks * 1.45, -- 438
			ks - 4, -- 438
			"SHIFT", -- 438
			PALETTE.cyan, -- 438
			true -- 438
		) -- 438
		drawKeyBox( -- 439
			uiInkDraw, -- 439
			texts, -- 439
			kbX + ks * 1.45 + kg, -- 439
			kbY, -- 439
			ks * 1.15, -- 439
			ks - 4, -- 439
			"CTRL", -- 439
			PALETTE.emerald, -- 439
			true -- 439
		) -- 439
		drawKeyBox( -- 440
			uiInkDraw, -- 440
			texts, -- 440
			kbX + ks * 2.6 + kg * 2, -- 440
			kbY, -- 440
			ks * 1.4, -- 440
			ks - 4, -- 440
			"SPACE", -- 440
			PALETTE.silkLine, -- 440
			true -- 440
		) -- 440
		local mx = left.x + left.width - 134 -- 443
		local my = cy - 42 -- 444
		local mw = 86 -- 445
		local mh = 128 -- 446
		uiDraw:drawRect( -- 447
			Rect(mx, my, mw, mh), -- 447
			Color(20, 25, 36, 224), -- 447
			1.3, -- 447
			toColor(PALETTE.silkLine, 195) -- 447
		) -- 447
		uiDraw:drawRect( -- 448
			Rect(mx + 2, my + mh * 0.52, mw * 0.5 - 3, mh * 0.46), -- 448
			toColor(PALETTE.rougeSoft, 145), -- 448
			1, -- 448
			toColor(PALETTE.rouge, 225) -- 448
		) -- 448
		uiDraw:drawRect( -- 449
			Rect(mx + mw * 0.5 + 1, my + mh * 0.52, mw * 0.5 - 3, mh * 0.46), -- 449
			toColor(PALETTE.amberDim, 125), -- 449
			1, -- 449
			toColor(PALETTE.amberCore, 210) -- 449
		) -- 449
		uiInkDraw:drawRect( -- 450
			Rect(mx + mw * 0.5 - 5, my + mh * 0.68, 10, 22), -- 450
			Color(12, 15, 22, 235), -- 450
			1, -- 450
			toColor(PALETTE.silkLine, 210) -- 450
		) -- 450
		texts:put( -- 451
			"xs", -- 451
			"左射/投", -- 451
			mx + mw * 0.25, -- 451
			my + mh * 0.74, -- 451
			toColor(PALETTE.sealText), -- 451
			0.5, -- 451
			0.5, -- 451
			"Center", -- 451
			0, -- 451
			0.96, -- 451
			0.08 -- 451
		) -- 451
		texts:put( -- 452
			"xs", -- 452
			"右换弹", -- 452
			mx + mw * 0.75, -- 452
			my + mh * 0.74, -- 452
			toColor(PALETTE.amberCore), -- 452
			0.5, -- 452
			0.5, -- 452
			"Center", -- 452
			0, -- 452
			0.96, -- 452
			0.08 -- 452
		) -- 452
		texts:put( -- 453
			"xs", -- 453
			"移动准星", -- 453
			mx + mw * 0.5, -- 453
			my + 26, -- 453
			toColor(PALETTE.textMid), -- 453
			0.5, -- 453
			0.5, -- 453
			"Center", -- 453
			0, -- 453
			0.9, -- 453
			0.08 -- 453
		) -- 453
		texts:put( -- 456
			"xs", -- 456
			"WASD 左右与里外纵深  ·  E 交互/推车  ·  Q/右键 换弹盘", -- 456
			cx, -- 456
			left.y + 48, -- 456
			toColor(PALETTE.amberCore), -- 456
			0.5, -- 456
			0.5, -- 456
			"Center", -- 456
			0.5, -- 456
			0.92, -- 456
			0.08 -- 456
		) -- 456
		texts:put( -- 457
			"xs", -- 457
			"SHIFT 掩体/轻步  ·  CTRL/C 蹲伏  ·  SPACE 翻滚/跳  ·  长按 R 重试", -- 457
			cx, -- 457
			left.y + 24, -- 457
			toColor(PALETTE.textDim), -- 457
			0.5, -- 457
			0.5, -- 457
			"Center", -- 457
			0.4, -- 457
			0.88, -- 457
			0.08 -- 457
		) -- 457
	elseif mode == "gamepad" then -- 457
		local isNin = layout == "nintendo" -- 459
		local confirmBtn = isNin and "B" or "A" -- 460
		local cancelBtn = isNin and "A" or "B" -- 461
		texts:put( -- 462
			"sm", -- 462
			("手柄区位示意图（" .. (isNin and "日系 B确认" or "标准 A确认")) .. "）", -- 462
			cx, -- 462
			left.y + left.height - 26, -- 462
			toColor(PALETTE.cyanCore), -- 462
			0.5, -- 462
			0.5, -- 462
			"Center", -- 462
			0.8, -- 462
			0.96, -- 462
			0.08 -- 462
		) -- 462
		local gx = cx - 156 -- 465
		local gy = cy - 68 -- 466
		local gw = 312 -- 467
		local gh = 148 -- 468
		uiDraw:drawRect( -- 469
			Rect(gx, gy + 26, gw, gh - 26), -- 469
			Color(22, 27, 38, 224), -- 469
			1.3, -- 469
			toColor(PALETTE.silkLine, 185) -- 469
		) -- 469
		uiDraw:drawRect( -- 470
			Rect(gx + 14, gy + gh + 4, 86, 22), -- 470
			Color(24, 34, 48, 220), -- 470
			1, -- 470
			toColor(PALETTE.cyan, 210) -- 470
		) -- 470
		uiDraw:drawRect( -- 471
			Rect(gx + gw - 100, gy + gh + 4, 86, 22), -- 471
			toColor(PALETTE.rougeSoft, 180), -- 471
			1, -- 471
			toColor(PALETTE.rouge, 225) -- 471
		) -- 471
		texts:put( -- 472
			"xs", -- 472
			"LT/LB 掩体/轻步", -- 472
			gx + 57, -- 472
			gy + gh + 15, -- 472
			toColor(PALETTE.cyanCore), -- 472
			0.5, -- 472
			0.5, -- 472
			"Center", -- 472
			0, -- 472
			0.95, -- 472
			0.08 -- 472
		) -- 472
		texts:put( -- 473
			"xs", -- 473
			"RT 开火/投瓶", -- 473
			gx + gw - 57, -- 473
			gy + gh + 15, -- 473
			toColor(PALETTE.sealText), -- 473
			0.5, -- 473
			0.5, -- 473
			"Center", -- 473
			0, -- 473
			0.95, -- 473
			0.08 -- 473
		) -- 473
		uiInkDraw:drawRing( -- 476
			Vec2(gx + 70, gy + 88), -- 476
			24, -- 476
			28, -- 476
			Color(0, 0, 0, 0), -- 476
			1.4, -- 476
			toColor(PALETTE.cyanCore, 225) -- 476
		) -- 476
		uiInkDraw:drawRing( -- 477
			Vec2(gx + 70, gy + 88), -- 477
			11, -- 477
			13, -- 477
			Color(0, 0, 0, 0), -- 477
			1, -- 477
			toColor(PALETTE.emerald, 175) -- 477
		) -- 477
		texts:put( -- 478
			"xs", -- 478
			"左摇杆", -- 478
			gx + 70, -- 478
			gy + 44, -- 478
			toColor(PALETTE.cyanCore), -- 478
			0.5, -- 478
			0.5, -- 478
			"Center", -- 478
			0, -- 478
			0.94, -- 478
			0.08 -- 478
		) -- 478
		uiInkDraw:drawRing( -- 481
			Vec2(cx + 38, gy + 58), -- 481
			20, -- 481
			24, -- 481
			Color(0, 0, 0, 0), -- 481
			1.3, -- 481
			toColor(PALETTE.amberCore, 215) -- 481
		) -- 481
		texts:put( -- 482
			"xs", -- 482
			"右摇杆瞄", -- 482
			cx + 38, -- 482
			gy + 24, -- 482
			toColor(PALETTE.amberCore), -- 482
			0.5, -- 482
			0.5, -- 482
			"Center", -- 482
			0, -- 482
			0.92, -- 482
			0.08 -- 482
		) -- 482
		local fx = gx + gw - 62 -- 485
		local fy = gy + 94 -- 486
		drawKeyBox( -- 487
			uiInkDraw, -- 487
			texts, -- 487
			fx - 14, -- 487
			fy + 16, -- 487
			28, -- 487
			22, -- 487
			"Y", -- 487
			PALETTE.amberCore, -- 487
			true -- 487
		) -- 487
		drawKeyBox( -- 488
			uiInkDraw, -- 488
			texts, -- 488
			fx - 44, -- 488
			fy - 10, -- 488
			28, -- 488
			22, -- 488
			"X", -- 488
			PALETTE.rouge, -- 488
			true -- 488
		) -- 488
		drawKeyBox( -- 489
			uiInkDraw, -- 489
			texts, -- 489
			fx + 16, -- 489
			fy - 10, -- 489
			28, -- 489
			22, -- 489
			"B", -- 489
			isNin and PALETTE.cyanCore or PALETTE.emerald, -- 489
			true -- 489
		) -- 489
		drawKeyBox( -- 490
			uiInkDraw, -- 490
			texts, -- 490
			fx - 14, -- 490
			fy - 36, -- 490
			28, -- 490
			22, -- 490
			"A", -- 490
			isNin and PALETTE.emerald or PALETTE.cyanCore, -- 490
			true -- 490
		) -- 490
		texts:put( -- 492
			"xs", -- 492
			((("Y/RB 交互安抚  ·  " .. confirmBtn) .. " 翻滚/跳  ·  ") .. cancelBtn) .. " 蹲伏/换弹", -- 492
			cx, -- 492
			left.y + 48, -- 492
			toColor(PALETTE.amberCore), -- 492
			0.5, -- 492
			0.5, -- 492
			"Center", -- 492
			0.4, -- 492
			0.94, -- 492
			0.08 -- 492
		) -- 492
		texts:put( -- 493
			"xs", -- 493
			"左摇杆轻推内圈自动轻步  ·  START 暂歇  ·  长按 BACK 重试", -- 493
			cx, -- 493
			left.y + 24, -- 493
			toColor(PALETTE.textDim), -- 493
			0.5, -- 493
			0.5, -- 493
			"Center", -- 493
			0.4, -- 493
			0.88, -- 493
			0.08 -- 493
		) -- 493
	else -- 493
		texts:put( -- 495
			"sm", -- 495
			"触屏水墨掌机布局示意图（左手走位 · 右手瞄射交互）", -- 495
			cx, -- 495
			left.y + left.height - 26, -- 495
			toColor(PALETTE.amberCore), -- 495
			0.5, -- 495
			0.5, -- 495
			"Center", -- 495
			0.8, -- 495
			0.96, -- 495
			0.08 -- 495
		) -- 495
		local sx = left.x + 26 -- 496
		local sy = left.y + 72 -- 497
		local sw = left.width - 52 -- 498
		local sh = left.height - 122 -- 499
		uiDraw:drawRect( -- 500
			Rect(sx, sy, sw, sh), -- 500
			Color(12, 16, 24, 232), -- 500
			1.2, -- 500
			toColor(PALETTE.silkDim, 170) -- 500
		) -- 500
		local jx = sx + 74 -- 502
		local jy = sy + 64 -- 503
		uiInkDraw:drawRing( -- 504
			Vec2(jx, jy), -- 504
			42, -- 504
			46, -- 504
			Color(0, 0, 0, 0), -- 504
			1.3, -- 504
			toColor(PALETTE.cyanCore, 210) -- 504
		) -- 504
		uiInkDraw:drawRing( -- 505
			Vec2(jx, jy), -- 505
			20, -- 505
			22, -- 505
			Color(0, 0, 0, 0), -- 505
			1, -- 505
			toColor(PALETTE.emerald, 180) -- 505
		) -- 505
		uiInkDraw:drawDot( -- 506
			Vec2(jx + 10, jy + 6), -- 506
			11, -- 506
			toColor(PALETTE.cyanCore, 220) -- 506
		) -- 506
		texts:put( -- 507
			"xs", -- 507
			"内圈轻步/外圈跑", -- 507
			jx, -- 507
			sy + 122, -- 507
			toColor(PALETTE.cyanCore), -- 507
			0.5, -- 507
			0.5, -- 507
			"Center", -- 507
			0, -- 507
			0.92, -- 507
			0.08 -- 507
		) -- 507
		local ax = sx + sw * 0.56 -- 510
		local ay = sy + sh * 0.62 -- 511
		fillRadialGlow( -- 512
			uiGlow, -- 512
			ax, -- 512
			ay, -- 512
			34, -- 512
			24, -- 512
			toColor(PALETTE.rouge, 56), -- 512
			Color(182, 58, 56, 0), -- 512
			10 -- 512
		) -- 512
		drawArrowSegment( -- 513
			uiInkDraw, -- 513
			ax - 32, -- 513
			ay - 14, -- 513
			ax + 34, -- 513
			ay + 16, -- 513
			toColor(PALETTE.amberCore, 225), -- 513
			1.5 -- 513
		) -- 513
		texts:put( -- 514
			"xs", -- 514
			"拖屏瞄准松手射/投", -- 514
			ax, -- 514
			ay + 30, -- 514
			toColor(PALETTE.amberCore), -- 514
			0.5, -- 514
			0.5, -- 514
			"Center", -- 514
			0, -- 514
			0.92, -- 514
			0.08 -- 514
		) -- 514
		local bx = sx + sw - 66 -- 517
		local by = sy + 52 -- 518
		uiInkDraw:drawRing( -- 519
			Vec2(bx, by), -- 519
			24, -- 519
			27, -- 519
			toColor(PALETTE.rougeSoft, 155), -- 519
			1.2, -- 519
			toColor(PALETTE.rouge, 235) -- 519
		) -- 519
		texts:put( -- 520
			"xs", -- 520
			"开火/投", -- 520
			bx, -- 520
			by, -- 520
			toColor(PALETTE.sealText), -- 520
			0.5, -- 520
			0.5, -- 520
			"Center", -- 520
			0, -- 520
			0.96, -- 520
			0.08 -- 520
		) -- 520
		uiInkDraw:drawRing( -- 521
			Vec2(bx - 56, by + 18), -- 521
			18, -- 521
			20, -- 521
			Color(20, 26, 38, 210), -- 521
			1, -- 521
			toColor(PALETTE.amberCore, 220) -- 521
		) -- 521
		texts:put( -- 522
			"xs", -- 522
			"交互", -- 522
			bx - 56, -- 522
			by + 18, -- 522
			toColor(PALETTE.amberCore), -- 522
			0.5, -- 522
			0.5, -- 522
			"Center", -- 522
			0, -- 522
			0.94, -- 522
			0.08 -- 522
		) -- 522
		uiInkDraw:drawRing( -- 523
			Vec2(bx - 16, by + 58), -- 523
			17, -- 523
			19, -- 523
			Color(20, 26, 38, 210), -- 523
			1, -- 523
			toColor(PALETTE.cyan, 210) -- 523
		) -- 523
		texts:put( -- 524
			"xs", -- 524
			"掩体/蹲", -- 524
			bx - 16, -- 524
			by + 58, -- 524
			toColor(PALETTE.cyanCore), -- 524
			0.5, -- 524
			0.5, -- 524
			"Center", -- 524
			0, -- 524
			0.94, -- 524
			0.08 -- 524
		) -- 524
		texts:put( -- 526
			"xs", -- 526
			"竖屏手机自动切为「上画面 + 下掌机台」 · 推车点一次即可锁柄", -- 526
			cx, -- 526
			left.y + 44, -- 526
			toColor(PALETTE.amberCore), -- 526
			0.5, -- 526
			0.5, -- 526
			"Center", -- 526
			0.4, -- 526
			0.92, -- 526
			0.08 -- 526
		) -- 526
		texts:put( -- 527
			"xs", -- 527
			"拖瞄时滑入取消圈可放弃发射/投瓶，零误触消耗", -- 527
			cx, -- 527
			left.y + 22, -- 527
			toColor(PALETTE.textDim), -- 527
			0.5, -- 527
			0.5, -- 527
			"Center", -- 527
			0.4, -- 527
			0.88, -- 527
			0.08 -- 527
		) -- 527
	end -- 527
	local guide = getActiveTarget():controlsGuideRows(mode) -- 531
	local cards = {{title = "周戍核心操作（战斗 · 掩体 · 机关）", line1 = (guide.soldierRows[1][1] .. "：") .. guide.soldierRows[1][2], line2 = (guide.soldierRows[2][1] .. "：") .. guide.soldierRows[2][2], accent = PALETTE.cyan}, {title = "掩体、翻滚与交互", line1 = (guide.soldierRows[3][1] .. "：") .. guide.soldierRows[3][2], line2 = (guide.soldierRows[4][1] .. "：") .. guide.soldierRows[4][2], accent = PALETTE.amber}, {title = "小满潜行操作（轻步 · 蹲伏 · 投瓶）", line1 = ((guide.childRows[2][1] .. " / ") .. guide.childRows[3][1]) .. "：轻步控声与蹲伏钻行", line2 = ((guide.childRows[5][1] .. " / ") .. guide.childRows[6][1]) .. "：拾瓶瞄投与交互拉车", accent = PALETTE.emerald}, {title = hasMultiModes and "多模式热切换与自定义" or "桌面端专属手感优化", line1 = hasMultiModes and "支持触屏 / 手柄 / 键鼠随时直接操作切换，或去「操控设置」锁定" or "已自动防 Shift 弹中文输入法；可在「游戏设置」切换蹲伏点按/按住", line2 = "右上「开始新手演练」可立刻进场实操，练完不污染任何正式存档", accent = PALETTE.rouge}} -- 532
	self:drawRightCards( -- 560
		uiDraw, -- 560
		uiInkDraw, -- 560
		texts, -- 560
		right, -- 560
		"当前操控要诀", -- 560
		cards -- 560
	) -- 560
end -- 405
function TutorialBookRenderer.prototype.drawPage2Basics(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, left, right, mode) -- 564
	local cx = left.x + left.width * 0.5 -- 574
	local topY = left.y + left.height - 70 -- 576
	local cardW = (left.width - 54) * 0.5 -- 577
	local leftCardX = left.x + 20 -- 578
	local rightCardX = leftCardX + cardW + 14 -- 579
	uiDraw:drawRect( -- 580
		Rect(leftCardX, topY - 40, cardW, 92), -- 580
		Color(18, 24, 34, 215), -- 580
		1, -- 580
		toColor(PALETTE.cyan, 165) -- 580
	) -- 580
	uiArt:tryPlacePath( -- 581
		"assets/art/actors-hd.clip|soldier_idle", -- 581
		"tut_p2_zs", -- 581
		leftCardX + 36, -- 581
		topY + 6, -- 581
		40, -- 581
		74, -- 581
		{opacity = 0.96, layer = 4, smooth = false} -- 581
	) -- 581
	texts:put( -- 582
		"sm", -- 582
		"周戍（守城兵）", -- 582
		leftCardX + 68, -- 582
		topY + 20, -- 582
		toColor(PALETTE.cyanCore), -- 582
		0, -- 582
		0.5, -- 582
		"Left", -- 582
		0.8, -- 582
		0.98, -- 582
		0.08 -- 582
	) -- 582
	texts:put( -- 583
		"xs", -- 583
		"掩体挡弹 · 火铳交锋", -- 583
		leftCardX + 68, -- 583
		topY - 6, -- 583
		toColor(PALETTE.textMid), -- 583
		0, -- 583
		0.5, -- 583
		"Left", -- 583
		0.4, -- 583
		0.9, -- 583
		0.08 -- 583
	) -- 583
	texts:put( -- 584
		"xs", -- 584
		"推车抬闩 · 护送小满", -- 584
		leftCardX + 68, -- 584
		topY - 26, -- 584
		toColor(PALETTE.textDim), -- 584
		0, -- 584
		0.5, -- 584
		"Left", -- 584
		0.4, -- 584
		0.86, -- 584
		0.08 -- 584
	) -- 584
	uiDraw:drawRect( -- 586
		Rect(rightCardX, topY - 40, cardW, 92), -- 586
		Color(26, 22, 20, 215), -- 586
		1, -- 586
		toColor(PALETTE.amber, 165) -- 586
	) -- 586
	uiArt:tryPlacePath( -- 587
		"assets/art/actors-hd.clip|child_idle", -- 587
		"tut_p2_xm", -- 587
		rightCardX + 36, -- 587
		topY + 2, -- 587
		34, -- 587
		62, -- 587
		{opacity = 0.96, layer = 4, smooth = false} -- 587
	) -- 587
	texts:put( -- 588
		"sm", -- 588
		"小满（八岁童）", -- 588
		rightCardX + 66, -- 588
		topY + 20, -- 588
		toColor(PALETTE.amberCore), -- 588
		0, -- 588
		0.5, -- 588
		"Left", -- 588
		0.8, -- 588
		0.98, -- 588
		0.08 -- 588
	) -- 588
	texts:put( -- 589
		"xs", -- 589
		"轻步蹲伏 · 钻桌穿拱", -- 589
		rightCardX + 66, -- 589
		topY - 6, -- 589
		toColor(PALETTE.textMid), -- 589
		0, -- 589
		0.5, -- 589
		"Left", -- 589
		0.4, -- 589
		0.9, -- 589
		0.08 -- 589
	) -- 589
	texts:put( -- 590
		"xs", -- 590
		"投瓶声诱 · 独赴北塔", -- 590
		rightCardX + 66, -- 590
		topY - 26, -- 590
		toColor(PALETTE.textDim), -- 590
		0, -- 590
		0.5, -- 590
		"Left", -- 590
		0.4, -- 590
		0.86, -- 590
		0.08 -- 590
	) -- 590
	local laneTop = topY - 62 -- 593
	local laneH = 114 -- 594
	local laneX = left.x + 20 -- 595
	local laneW = left.width - 40 -- 596
	local laneY = laneTop - laneH -- 597
	uiDraw:drawRect( -- 598
		Rect(laneX, laneY, laneW, laneH), -- 598
		Color(13, 17, 25, 224), -- 598
		0.9, -- 598
		toColor(PALETTE.silkDim, 125) -- 598
	) -- 598
	local rowH = laneH / 3 -- 599
	uiInkDraw:drawSegment( -- 600
		Vec2(laneX + 6, laneY + rowH), -- 600
		Vec2(laneX + laneW - 6, laneY + rowH), -- 600
		0.7, -- 600
		toColor(PALETTE.silkDim, 90) -- 600
	) -- 600
	uiInkDraw:drawSegment( -- 601
		Vec2(laneX + 6, laneY + rowH * 2), -- 601
		Vec2(laneX + laneW - 6, laneY + rowH * 2), -- 601
		0.7, -- 601
		toColor(PALETTE.silkDim, 90) -- 601
	) -- 601
	texts:put( -- 602
		"xs", -- 602
		"远道（里）", -- 602
		laneX + 12, -- 602
		laneY + rowH * 2.5, -- 602
		toColor(PALETTE.amberCore), -- 602
		0, -- 602
		0.5, -- 602
		"Left", -- 602
		0.4, -- 602
		0.92, -- 602
		0.08 -- 602
	) -- 602
	texts:put( -- 603
		"xs", -- 603
		"中道（主路）", -- 603
		laneX + 12, -- 603
		laneY + rowH * 1.5, -- 603
		toColor(PALETTE.textMid), -- 603
		0, -- 603
		0.5, -- 603
		"Left", -- 603
		0.4, -- 603
		0.88, -- 603
		0.08 -- 603
	) -- 603
	texts:put( -- 604
		"xs", -- 604
		"近道（外）", -- 604
		laneX + 12, -- 604
		laneY + rowH * 0.5, -- 604
		toColor(PALETTE.textDim), -- 604
		0, -- 604
		0.5, -- 604
		"Left", -- 604
		0.4, -- 604
		0.84, -- 604
		0.08 -- 604
	) -- 604
	local obsX = laneX + laneW * 0.46 -- 607
	uiDraw:drawRect( -- 608
		Rect(obsX, laneY + rowH + 6, 62, rowH - 12), -- 608
		Color(74, 52, 38, 225), -- 608
		1, -- 608
		toColor(PALETTE.amber, 195) -- 608
	) -- 608
	texts:put( -- 609
		"xs", -- 609
		"倒柜/粮袋", -- 609
		obsX + 31, -- 609
		laneY + rowH * 1.5, -- 609
		toColor(PALETTE.textBright), -- 609
		0.5, -- 609
		0.5, -- 609
		"Center", -- 609
		0, -- 609
		0.92, -- 609
		0.08 -- 609
	) -- 609
	local startX = obsX - 52 -- 610
	local midY = laneY + rowH * 1.5 -- 611
	local farY = laneY + rowH * 2.5 -- 612
	local endX = obsX + 114 -- 613
	uiInkDraw:drawSegment( -- 614
		Vec2(startX, midY), -- 614
		Vec2(obsX - 18, farY), -- 614
		1.7, -- 614
		toColor(PALETTE.cyanCore, 235) -- 614
	) -- 614
	drawArrowSegment( -- 615
		uiInkDraw, -- 615
		obsX - 18, -- 615
		farY, -- 615
		endX, -- 615
		farY, -- 615
		toColor(PALETTE.cyanCore, 235), -- 615
		1.7 -- 615
	) -- 615
	drawDiamond( -- 616
		uiInkDraw, -- 616
		endX + 16, -- 616
		farY, -- 616
		8, -- 616
		8, -- 616
		Color(16, 20, 30, 220), -- 616
		1.2, -- 616
		toColor(PALETTE.amberCore, 240) -- 616
	) -- 616
	texts:put( -- 617
		"xs", -- 617
		"机关/暗渠", -- 617
		endX + 28, -- 617
		farY, -- 617
		toColor(PALETTE.amberCore), -- 617
		0, -- 617
		0.5, -- 617
		"Left", -- 617
		0, -- 617
		0.94, -- 617
		0.08 -- 617
	) -- 617
	local legY = left.y + 44 -- 620
	local colW = (left.width - 36) / 3 -- 621
	local x1 = left.x + 18 + colW * 0.5 -- 622
	local x2 = x1 + colW -- 623
	local x3 = x2 + colW -- 624
	fillRadialGlow( -- 626
		uiGlow, -- 626
		x1, -- 626
		legY + 18, -- 626
		18, -- 626
		18, -- 626
		toColor(PALETTE.amberCore, 52), -- 626
		Color(244, 234, 214, 0), -- 626
		10 -- 626
	) -- 626
	drawDiamond( -- 627
		uiInkDraw, -- 627
		x1, -- 627
		legY + 18, -- 627
		10, -- 627
		10, -- 627
		Color(14, 18, 26, 220), -- 627
		1.3, -- 627
		toColor(PALETTE.amberCore, 240) -- 627
	) -- 627
	drawDiamond( -- 628
		uiInkDraw, -- 628
		x1, -- 628
		legY + 18, -- 628
		4.5, -- 628
		4.5, -- 628
		toColor(PALETTE.amberCore, 245) -- 628
	) -- 628
	texts:put( -- 629
		"xs", -- 629
		"视野内目标标", -- 629
		x1, -- 629
		legY - 12, -- 629
		toColor(PALETTE.textBright), -- 629
		0.5, -- 629
		0.5, -- 629
		"Center", -- 629
		0.3, -- 629
		0.92, -- 629
		0.08 -- 629
	) -- 629
	drawDiamond( -- 631
		uiInkDraw, -- 631
		x2 - 14, -- 631
		legY + 18, -- 631
		11, -- 631
		11, -- 631
		Color(14, 18, 26, 220), -- 631
		1.3, -- 631
		toColor(PALETTE.cyanCore, 235) -- 631
	) -- 631
	drawArrowSegment( -- 632
		uiInkDraw, -- 632
		x2 - 2, -- 632
		legY + 18, -- 632
		x2 + 22, -- 632
		legY + 18, -- 632
		toColor(PALETTE.cyanCore, 240), -- 632
		1.8 -- 632
	) -- 632
	texts:put( -- 633
		"xs", -- 633
		"视野外 · 约12步", -- 633
		x2, -- 633
		legY - 12, -- 633
		toColor(PALETTE.cyanCore), -- 633
		0.5, -- 633
		0.5, -- 633
		"Center", -- 633
		0.3, -- 633
		0.92, -- 633
		0.08 -- 633
	) -- 633
	uiDraw:drawRect( -- 635
		Rect(x3 - 46, legY + 7, 92, 22), -- 635
		Color(14, 18, 26, 226), -- 635
		1, -- 635
		toColor(PALETTE.amberCore, 210) -- 635
	) -- 635
	uiInkDraw:drawPolygon( -- 636
		{ -- 636
			Vec2(x3 - 34, legY + 23), -- 636
			Vec2(x3 - 39, legY + 14), -- 636
			Vec2(x3 - 29, legY + 14) -- 636
		}, -- 636
		toColor(PALETTE.amberCore, 240) -- 636
	) -- 636
	texts:put( -- 637
		"xs", -- 637
		mode == "kbm" and "按 W 里道" or "上推里道", -- 637
		x3 + 8, -- 637
		legY + 18, -- 637
		toColor(PALETTE.amberCore), -- 637
		0.5, -- 637
		0.5, -- 637
		"Center", -- 637
		0, -- 637
		0.94, -- 637
		0.08 -- 637
	) -- 637
	texts:put( -- 638
		"xs", -- 638
		"纵深错位提示", -- 638
		x3, -- 638
		legY - 12, -- 638
		toColor(PALETTE.amberCore), -- 638
		0.5, -- 638
		0.5, -- 638
		"Center", -- 638
		0.3, -- 638
		0.92, -- 638
		0.08 -- 638
	) -- 638
	local depthKey = mode == "kbm" and "W / S（或上下方向键）" or "左摇杆上下推" -- 640
	self:drawRightCards( -- 641
		uiDraw, -- 641
		uiInkDraw, -- 641
		texts, -- 641
		right, -- 641
		"怎么看懂这款游戏", -- 641
		{{title = "双线交互叙事玩法", line1 = "本作融合了「机关解谜、掩体交锋、潜行声诱」与双主角叙事。", line2 = "顶部目标卡左侧印章（戍·周戍 / 满·小满）会实时标明你正操控谁。", accent = PALETTE.cyan}, {title = "善用前后三道纵深绕行", line1 = ("按 " .. depthKey) .. " 可在近道、中道、远道间自由穿行。", line2 = "许多窗板、门背横闩、粮袋绕路与暗渠都藏在远道，走不进时试着切道！", accent = PALETTE.amber}, {title = "「游戏辅助」全程空间引路", line1 = "默认开启：目标在视野内亮起铜针菱标，在视野外贴边显示箭头与步距。", line2 = "走到目标横坐标附近但前后纵深不对时，还会自动弹出里道/近道提醒。", accent = PALETTE.emerald}, {title = "随时切换沉浸模式", line1 = "熟悉玩法后，可在「暂歇菜单 → 游戏辅助」或「设置」中随时关闭。", line2 = "关闭后隐藏空间信标与按键胶囊，只留纯粹宋明水墨画面与对白。", accent = PALETTE.silkLine}} -- 641
	) -- 641
end -- 564
function TutorialBookRenderer.prototype.drawPage3Combat(self, uiDraw, uiInkDraw, _uiArt, uiGlow, texts, left, right, mode, layout) -- 670
	local cx = left.x + left.width * 0.5 -- 681
	local pad = 20 -- 682
	local innerW = left.width - pad * 2 -- 683
	local covY = left.y + left.height - 146 -- 686
	local covH = 120 -- 687
	uiDraw:drawRect( -- 688
		Rect(left.x + pad, covY, innerW, covH), -- 688
		Color(13, 17, 25, 224), -- 688
		0.9, -- 688
		toColor(PALETTE.cyanDim, 145) -- 688
	) -- 688
	texts:put( -- 689
		"xs", -- 689
		"掩体朝向判定：站在来敌相反一侧贴靠才挡弹", -- 689
		cx, -- 689
		covY + covH - 16, -- 689
		toColor(PALETTE.cyanCore), -- 689
		0.5, -- 689
		0.5, -- 689
		"Center", -- 689
		0.4, -- 689
		0.94, -- 689
		0.08 -- 689
	) -- 689
	local barX = cx - 22 -- 690
	local barY = covY + 20 -- 691
	uiDraw:drawRect( -- 692
		Rect(barX, barY, 44, 48), -- 692
		Color(78, 84, 92, 235), -- 692
		1.1, -- 692
		toColor(PALETTE.silkLine, 195) -- 692
	) -- 692
	texts:put( -- 693
		"xs", -- 693
		"石垒", -- 693
		cx, -- 693
		barY + 24, -- 693
		toColor(PALETTE.textBright), -- 693
		0.5, -- 693
		0.5, -- 693
		"Center", -- 693
		0, -- 693
		0.92, -- 693
		0.08 -- 693
	) -- 693
	drawArrowSegment( -- 695
		uiInkDraw, -- 695
		left.x + left.width - 36, -- 695
		barY + 34, -- 695
		barX + 48, -- 695
		barY + 34, -- 695
		toColor(PALETTE.rouge, 240), -- 695
		2 -- 695
	) -- 695
	texts:put( -- 696
		"xs", -- 696
		"敌方火铳", -- 696
		left.x + left.width - 66, -- 696
		barY + 52, -- 696
		toColor(PALETTE.crimsonCore), -- 696
		0.5, -- 696
		0.5, -- 696
		"Center", -- 696
		0, -- 696
		0.92, -- 696
		0.08 -- 696
	) -- 696
	uiInkDraw:drawArc( -- 698
		Vec2(barX - 18, barY + 24), -- 698
		22, -- 698
		-60, -- 698
		60, -- 698
		2.2, -- 698
		toColor(PALETTE.emerald, 240) -- 698
	) -- 698
	texts:put( -- 699
		"xs", -- 699
		"正面挡弹", -- 699
		barX - 58, -- 699
		barY + 24, -- 699
		toColor(PALETTE.emerald), -- 699
		0.5, -- 699
		0.5, -- 699
		"Center", -- 699
		0, -- 699
		0.95, -- 699
		0.08 -- 699
	) -- 699
	local badX = barX + 66 -- 701
	uiInkDraw:drawSegment( -- 702
		Vec2(badX - 8, barY + 8), -- 702
		Vec2(badX + 8, barY + 22), -- 702
		1.8, -- 702
		toColor(PALETTE.rouge, 235) -- 702
	) -- 702
	uiInkDraw:drawSegment( -- 703
		Vec2(badX - 8, barY + 22), -- 703
		Vec2(badX + 8, barY + 8), -- 703
		1.8, -- 703
		toColor(PALETTE.rouge, 235) -- 703
	) -- 703
	texts:put( -- 704
		"xs", -- 704
		"暴露无效", -- 704
		badX + 42, -- 704
		barY + 14, -- 704
		toColor(PALETTE.crimsonCore), -- 704
		0.5, -- 704
		0.5, -- 704
		"Center", -- 704
		0, -- 704
		0.9, -- 704
		0.08 -- 704
	) -- 704
	local subY = left.y + 22 -- 707
	local subH = covY - subY - 14 -- 708
	local halfW = (innerW - 12) * 0.5 -- 709
	uiDraw:drawRect( -- 711
		Rect(left.x + pad, subY, halfW, subH), -- 711
		Color(24, 18, 22, 220), -- 711
		0.9, -- 711
		toColor(PALETTE.rougeSoft, 155) -- 711
	) -- 711
	local lx = left.x + pad + halfW * 0.5 -- 712
	texts:put( -- 713
		"sm", -- 713
		"安抚受惊小满", -- 713
		lx, -- 713
		subY + subH - 22, -- 713
		toColor(PALETTE.amberCore), -- 713
		0.5, -- 713
		0.5, -- 713
		"Center", -- 713
		0.6, -- 713
		0.96, -- 713
		0.08 -- 713
	) -- 713
	local d = 0 -- 714
	do -- 714
		d = 0 -- 715
		while d < 3 do -- 715
			drawDiamond( -- 716
				uiInkDraw, -- 716
				lx - 22 + d * 22, -- 716
				subY + subH * 0.54, -- 716
				6, -- 716
				6, -- 716
				toColor(PALETTE.rouge, 230) -- 716
			) -- 716
			d = d + 1 -- 715
		end -- 715
	end -- 715
	fillRadialGlow( -- 718
		uiGlow, -- 718
		lx, -- 718
		subY + subH * 0.54, -- 718
		34, -- 718
		14, -- 718
		toColor(PALETTE.rouge, 38), -- 718
		Color(182, 58, 56, 0), -- 718
		10 -- 718
	) -- 718
	texts:put( -- 719
		"xs", -- 719
		"枪声惊吓满 3 点会停步", -- 719
		lx, -- 719
		subY + 42, -- 719
		toColor(PALETTE.textBright), -- 719
		0.5, -- 719
		0.5, -- 719
		"Center", -- 719
		0.3, -- 719
		0.92, -- 719
		0.08 -- 719
	) -- 719
	texts:put( -- 720
		"xs", -- 720
		"走近轻敲两下交互即安抚", -- 720
		lx, -- 720
		subY + 20, -- 720
		toColor(PALETTE.emerald), -- 720
		0.5, -- 720
		0.5, -- 720
		"Center", -- 720
		0.3, -- 720
		0.92, -- 720
		0.08 -- 720
	) -- 720
	local rxBox = left.x + pad + halfW + 12 -- 723
	uiDraw:drawRect( -- 724
		Rect(rxBox, subY, halfW, subH), -- 724
		Color(16, 21, 30, 220), -- 724
		0.9, -- 724
		toColor(PALETTE.amberDim, 155) -- 724
	) -- 724
	local rx = rxBox + halfW * 0.5 -- 725
	texts:put( -- 726
		"sm", -- 726
		"随身战备与推车", -- 726
		rx, -- 726
		subY + subH - 22, -- 726
		toColor(PALETTE.cyanCore), -- 726
		0.5, -- 726
		0.5, -- 726
		"Center", -- 726
		0.6, -- 726
		0.96, -- 726
		0.08 -- 726
	) -- 726
	texts:put( -- 727
		"xs", -- 727
		"木楔：加固薄木挡多扛枪", -- 727
		rx, -- 727
		subY + subH * 0.56, -- 727
		toColor(PALETTE.amberCore), -- 727
		0.5, -- 727
		0.5, -- 727
		"Center", -- 727
		0.3, -- 727
		0.92, -- 727
		0.08 -- 727
	) -- 727
	texts:put( -- 728
		"xs", -- 728
		"残盾：开阔处临时挡一弹", -- 728
		rx, -- 728
		subY + 42, -- 728
		toColor(PALETTE.textBright), -- 728
		0.5, -- 728
		0.5, -- 728
		"Center", -- 728
		0.3, -- 728
		0.9, -- 728
		0.08 -- 728
	) -- 728
	texts:put( -- 729
		"xs", -- 729
		"红布车：握车柄推入轮窝", -- 729
		rx, -- 729
		subY + 20, -- 729
		toColor(PALETTE.textMid), -- 729
		0.5, -- 729
		0.5, -- 729
		"Center", -- 729
		0.3, -- 729
		0.88, -- 729
		0.08 -- 729
	) -- 729
	local target = getActiveTarget() -- 731
	local coverKey = target:keyTagFor("cover", mode, layout) -- 732
	local fireKey = target:keyTagFor("fire", mode, layout) -- 733
	local jumpKey = target:keyTagFor("jump", mode, layout) -- 734
	local interKey = target:keyTagFor("interact", mode, layout) -- 735
	self:drawRightCards( -- 736
		uiDraw, -- 736
		uiInkDraw, -- 736
		texts, -- 736
		right, -- 736
		"周戍战斗与护送要诀", -- 736
		{{title = "看红线预警 · 正面贴掩体挡弹", line1 = ("敌兵举铳前会亮起红线预警，靠近掩体用「" .. coverKey) .. "」贴靠即可挡弹。", line2 = "切记站在来敌相反一侧——背向敌兵贴掩体无法挡下子弹！", accent = PALETTE.cyan}, {title = "翻滚闪避与矮柜翻越", line1 = ("按「" .. jumpKey) .. "」在平地可迅速翻滚躲开红线，贴近矮栏/柜台则直接翻越。", line2 = ("用「" .. fireKey) .. "」瞄准击倒举铳敌兵，击倒持盾/破障敌兵会掉落战备。", accent = PALETTE.rouge}, {title = "推车机关与门背横闩", line1 = ("遇到红布板车，走到车柄处按「" .. interKey) .. "」握柄推动至轮窝落锁。", line2 = ("木帘、窗板、门背横闩走近亮起交互提示后按「" .. interKey) .. "」触发。", accent = PALETTE.amber}, {title = "照看小满 · 两下轻敲安抚", line1 = "密集交火会让小满受惊停步，此时顶部与视野边缘都会出现红色警标。", line2 = ("快步回到她身旁，连按两次「" .. interKey) .. "」轻敲安抚后即可继续同行。", accent = PALETTE.emerald}} -- 736
	) -- 736
end -- 670
function TutorialBookRenderer.prototype.drawPage4Stealth(self, uiDraw, uiInkDraw, _uiArt, uiGlow, texts, left, right, mode, layout) -- 765
	local cx = left.x + left.width * 0.5 -- 776
	local pad = 20 -- 777
	local innerW = left.width - pad * 2 -- 778
	local topH = 128 -- 781
	local topY = left.y + left.height - 20 - topH -- 782
	uiDraw:drawRect( -- 783
		Rect(left.x + pad, topY, innerW, topH), -- 783
		Color(13, 17, 25, 224), -- 783
		0.9, -- 783
		toColor(PALETTE.emeraldDim, 165) -- 783
	) -- 783
	texts:put( -- 784
		"xs", -- 784
		"脚步声波范围与低矮通道（净高 44 仅蹲伏可过）", -- 784
		cx, -- 784
		topY + topH - 16, -- 784
		toColor(PALETTE.emerald), -- 784
		0.5, -- 784
		0.5, -- 784
		"Center", -- 784
		0.4, -- 784
		0.94, -- 784
		0.08 -- 784
	) -- 784
	local rx1 = left.x + pad + innerW * 0.25 -- 785
	local ry = topY + 52 -- 786
	uiInkDraw:drawRing( -- 787
		Vec2(rx1, ry), -- 787
		38, -- 787
		40, -- 787
		Color(0, 0, 0, 0), -- 787
		1.1, -- 787
		toColor(PALETTE.rouge, 185) -- 787
	) -- 787
	uiInkDraw:drawRing( -- 788
		Vec2(rx1, ry), -- 788
		24, -- 788
		26, -- 788
		Color(0, 0, 0, 0), -- 788
		1.1, -- 788
		toColor(PALETTE.amber, 200) -- 788
	) -- 788
	uiInkDraw:drawRing( -- 789
		Vec2(rx1, ry), -- 789
		11, -- 789
		13, -- 789
		Color(0, 0, 0, 0), -- 789
		1.2, -- 789
		toColor(PALETTE.emerald, 235) -- 789
	) -- 789
	texts:put( -- 790
		"xs", -- 790
		"跑(大) · 轻(中) · 蹲(静)", -- 790
		rx1, -- 790
		topY + 14, -- 790
		toColor(PALETTE.textMid), -- 790
		0.5, -- 790
		0.5, -- 790
		"Center", -- 790
		0.2, -- 790
		0.9, -- 790
		0.08 -- 790
	) -- 790
	local ax0 = left.x + pad + innerW * 0.58 -- 793
	local aw = innerW * 0.34 -- 794
	uiDraw:drawRect( -- 795
		Rect(ax0, topY + 58, aw, 18), -- 795
		Color(86, 62, 44, 230), -- 795
		1, -- 795
		toColor(PALETTE.amber, 200) -- 795
	) -- 795
	uiDraw:drawRect( -- 796
		Rect(ax0 + 4, topY + 24, 8, 34), -- 796
		Color(66, 48, 36, 220) -- 796
	) -- 796
	uiDraw:drawRect( -- 797
		Rect(ax0 + aw - 12, topY + 24, 8, 34), -- 797
		Color(66, 48, 36, 220) -- 797
	) -- 797
	drawArrowSegment( -- 798
		uiInkDraw, -- 798
		ax0 - 16, -- 798
		topY + 38, -- 798
		ax0 + aw + 16, -- 798
		topY + 38, -- 798
		toColor(PALETTE.emerald, 235), -- 798
		1.6 -- 798
	) -- 798
	texts:put( -- 799
		"xs", -- 799
		"蹲伏穿桌底/矮拱", -- 799
		ax0 + aw * 0.5, -- 799
		topY + 14, -- 799
		toColor(PALETTE.amberCore), -- 799
		0.5, -- 799
		0.5, -- 799
		"Center", -- 799
		0.2, -- 799
		0.94, -- 799
		0.08 -- 799
	) -- 799
	local botY = left.y + 22 -- 802
	local botH = topY - botY - 14 -- 803
	uiDraw:drawRect( -- 804
		Rect(left.x + pad, botY, innerW, botH), -- 804
		Color(15, 19, 28, 224), -- 804
		0.9, -- 804
		toColor(PALETTE.amberDim, 160) -- 804
	) -- 804
	texts:put( -- 805
		"xs", -- 805
		"投瓶抛物线与三材质声响对比", -- 805
		cx, -- 805
		botY + botH - 18, -- 805
		toColor(PALETTE.amberCore), -- 805
		0.5, -- 805
		0.5, -- 805
		"Center", -- 805
		0.4, -- 805
		0.94, -- 805
		0.08 -- 805
	) -- 805
	local groundY = botY + 46 -- 807
	local startX = left.x + pad + 32 -- 808
	local sxSoft = left.x + pad + innerW * 0.36 -- 809
	local sxBrick = left.x + pad + innerW * 0.62 -- 810
	local sxIron = left.x + pad + innerW * 0.85 -- 811
	uiInkDraw:drawSegment( -- 812
		Vec2(left.x + pad + 12, groundY), -- 812
		Vec2(left.x + pad + innerW - 12, groundY), -- 812
		1.1, -- 812
		toColor(PALETTE.silkDim, 145) -- 812
	) -- 812
	local arcSteps = 12 -- 815
	local k = 0 -- 816
	do -- 816
		k = 0 -- 817
		while k < arcSteps do -- 817
			local t0 = k / arcSteps -- 818
			local t1 = (k + 1) / arcSteps -- 819
			local px0 = startX + (sxIron - startX) * t0 -- 820
			local py0 = groundY + 18 + math.sin(t0 * math.pi) * (botH - 96) -- 821
			local px1 = startX + (sxIron - startX) * t1 -- 822
			local py1 = groundY + 18 + math.sin(t1 * math.pi) * (botH - 96) -- 823
			if k % 2 == 0 then -- 823
				uiInkDraw:drawSegment( -- 825
					Vec2(px0, py0), -- 825
					Vec2(px1, py1), -- 825
					1.6, -- 825
					toColor(PALETTE.amberCore, 215) -- 825
				) -- 825
			end -- 825
			k = k + 1 -- 817
		end -- 817
	end -- 817
	uiDraw:drawRect( -- 829
		Rect(sxSoft - 24, groundY - 6, 48, 8), -- 829
		Color(72, 62, 52, 220) -- 829
	) -- 829
	texts:put( -- 830
		"xs", -- 830
		"软土 · 无声", -- 830
		sxSoft, -- 830
		groundY - 22, -- 830
		toColor(PALETTE.textDim), -- 830
		0.5, -- 830
		0.5, -- 830
		"Center", -- 830
		0, -- 830
		0.86, -- 830
		0.08 -- 830
	) -- 830
	uiDraw:drawRect( -- 832
		Rect(sxBrick - 24, groundY - 6, 48, 8), -- 832
		Color(110, 114, 122, 230) -- 832
	) -- 832
	uiInkDraw:drawRing( -- 833
		Vec2(sxBrick, groundY + 6), -- 833
		12, -- 833
		14, -- 833
		Color(0, 0, 0, 0), -- 833
		1.1, -- 833
		toColor(PALETTE.cyan, 195) -- 833
	) -- 833
	texts:put( -- 834
		"xs", -- 834
		"砖地 · 单响", -- 834
		sxBrick, -- 834
		groundY - 22, -- 834
		toColor(PALETTE.cyanCore), -- 834
		0.5, -- 834
		0.5, -- 834
		"Center", -- 834
		0, -- 834
		0.92, -- 834
		0.08 -- 834
	) -- 834
	uiDraw:drawRect( -- 836
		Rect(sxIron - 22, groundY - 4, 44, 14), -- 836
		Color(138, 124, 102, 235), -- 836
		1, -- 836
		toColor(PALETTE.amberCore, 230) -- 836
	) -- 836
	fillRadialGlow( -- 837
		uiGlow, -- 837
		sxIron, -- 837
		groundY + 8, -- 837
		28, -- 837
		22, -- 837
		toColor(PALETTE.amberCore, 65), -- 837
		Color(244, 234, 214, 0), -- 837
		10 -- 837
	) -- 837
	uiInkDraw:drawRing( -- 838
		Vec2(sxIron, groundY + 8), -- 838
		16, -- 838
		18, -- 838
		Color(0, 0, 0, 0), -- 838
		1.2, -- 838
		toColor(PALETTE.amberCore, 230) -- 838
	) -- 838
	uiInkDraw:drawRing( -- 839
		Vec2(sxIron, groundY + 8), -- 839
		25, -- 839
		27, -- 839
		Color(0, 0, 0, 0), -- 839
		0.9, -- 839
		toColor(PALETTE.amber, 165) -- 839
	) -- 839
	texts:put( -- 840
		"xs", -- 840
		"铁盆 · 双响最久", -- 840
		sxIron, -- 840
		groundY - 22, -- 840
		toColor(PALETTE.amberCore), -- 840
		0.5, -- 840
		0.5, -- 840
		"Center", -- 840
		0, -- 840
		0.98, -- 840
		0.08 -- 840
	) -- 840
	local target = getActiveTarget() -- 842
	local crouchKey = target:keyTagFor("crouch", mode, layout) -- 843
	local interKey = target:keyTagFor("interact", mode, layout) -- 844
	local aimKey = target:keyTagFor("aim", mode, layout) -- 845
	self:drawRightCards( -- 846
		uiDraw, -- 846
		uiInkDraw, -- 846
		texts, -- 846
		right, -- 846
		"小满潜行与诱敌要诀", -- 846
		{{title = "控声避耳 · 轻步与蹲伏", line1 = ("拾荒者与巡逻猎犬对脚步声极敏感，靠近时放慢步子或按「" .. crouchKey) .. "」伏低。", line2 = "猎犬竖耳警觉时立刻蹲伏不动，等它回线再稳步穿过林径。", accent = PALETTE.emerald}, {title = "钻桌底、穿矮拱与后墙暗渠", line1 = "所有净高 44 的木桌底、石拱、树根窄洞与后墙暗渠必须蹲伏才能钻过。", line2 = "遇到进不去的暗渠，先看信标上的里道提示，走到后墙深处再蹲伏！", accent = PALETTE.cyan}, {title = "拾瓶瞄投 · 巧用铁盆双响", line1 = ((("在瓶架旁按「" .. interKey) .. "」拾起陶瓶，按住「") .. aimKey) .. "」瞄准落点松手投出。", line2 = "软土砸不出声；砖地引开片刻；砸中铁盆双响余振最久，最易脱身。", accent = PALETTE.amber}, {title = "取消投掷与脱险保底", line1 = mode == "kbm" and "瞄准时点击右键可取消投瓶；若被拾荒者追击，速按蹲伏钻入桌底甩开视线。" or (mode == "touch" and "拖瞄时滑入取消圈可放弃投瓶；被追击时立刻点蹲伏钻入桌底。" or "瞄准时按取消键可放弃投瓶；被追击时立刻蹲伏钻入桌底甩开视线。"), line2 = "小满篇（城外/村庄/森林/北塔）为真 3D 视角，同样支持全程空间信标。", accent = PALETTE.rouge}} -- 846
	) -- 846
end -- 765
function TutorialBookRenderer.prototype.drawPage5Advanced(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, left, right, mode, layout) -- 879
	local cx = left.x + left.width * 0.5 -- 890
	local pad = 20 -- 891
	local innerW = left.width - pad * 2 -- 892
	local wheelH = 162 -- 895
	local wheelY = left.y + left.height - 20 - wheelH -- 896
	uiDraw:drawRect( -- 897
		Rect(left.x + pad, wheelY, innerW, wheelH), -- 897
		Color(13, 17, 26, 228), -- 897
		0.9, -- 897
		toColor(PALETTE.amberDim, 165) -- 897
	) -- 897
	local demoCycle = 3 -- 899
	local demoIdx = math.floor(self.time / demoCycle) % 3 -- 900
	local demoProg = self.time % demoCycle / demoCycle -- 901
	local demoPaths = {{name = "演示一：经灯纹 → 穿掩体破障弹", col = PALETTE.amberCore, cells = { -- 902
		0, -- 903
		1, -- 903
		2, -- 903
		5, -- 903
		8 -- 903
	}}, {name = "演示二：经铃纹 → 声波震慑回声弹", col = PALETTE.cyanCore, cells = { -- 903
		0, -- 904
		3, -- 904
		4, -- 904
		5, -- 904
		8 -- 904
	}}, {name = "演示三：经推退 → 强击击退弹", col = PALETTE.rouge, cells = { -- 904
		0, -- 905
		3, -- 905
		6, -- 905
		7, -- 905
		8 -- 905
	}}} -- 905
	local activeDemo = demoPaths[demoIdx + 1] -- 907
	texts:put( -- 908
		"xs", -- 908
		activeDemo.name, -- 908
		cx, -- 908
		wheelY + wheelH - 16, -- 908
		toColor(activeDemo.col), -- 908
		0.5, -- 908
		0.5, -- 908
		"Center", -- 908
		0.4, -- 908
		0.96, -- 908
		0.08 -- 908
	) -- 908
	local gridStep = 40 -- 911
	local gcx = left.x + pad + 92 -- 912
	local gcy = wheelY + wheelH * 0.46 -- 913
	local function cellPos(id) -- 914
		local col = id % 3 -- 915
		local row = math.floor(id / 3) -- 916
		return {x = gcx + (col - 1) * gridStep, y = gcy + (row - 1) * gridStep} -- 917
	end -- 914
	local segTotal = #activeDemo.cells - 1 -- 921
	local drawnSegs = math.min(segTotal, demoProg * (segTotal + 1.2)) -- 922
	local s = 0 -- 923
	do -- 923
		s = 0 -- 924
		while s < segTotal do -- 924
			local frac = math.max( -- 925
				0, -- 925
				math.min(1, drawnSegs - s) -- 925
			) -- 925
			if frac <= 0.01 then -- 925
				break -- 926
			end -- 926
			local p0 = cellPos(activeDemo.cells[s + 1]) -- 927
			local p1 = cellPos(activeDemo.cells[s + 1 + 1]) -- 928
			local ex = p0.x + (p1.x - p0.x) * frac -- 929
			local ey = p0.y + (p1.y - p0.y) * frac -- 930
			uiInkDraw:drawSegment( -- 931
				Vec2(p0.x, p0.y), -- 931
				Vec2(ex, ey), -- 931
				2.8, -- 931
				toColor(activeDemo.col, 235) -- 931
			) -- 931
			fillRadialGlow( -- 932
				uiGlow, -- 932
				ex, -- 932
				ey, -- 932
				14, -- 932
				14, -- 932
				toColor(activeDemo.col, 62), -- 932
				Color(244, 234, 214, 0), -- 932
				8 -- 932
			) -- 932
			s = s + 1 -- 924
		end -- 924
	end -- 924
	local cid = 0 -- 936
	do -- 936
		cid = 0 -- 937
		while cid < 9 do -- 937
			local pt = cellPos(cid) -- 938
			local inPath = __TS__ArrayIndexOf(activeDemo.cells, cid) >= 0 -- 939
			local col = cid == 0 and PALETTE.emerald or (cid == 8 and PALETTE.amberCore or (inPath and activeDemo.col or PALETTE.silkDim)) -- 940
			uiDraw:drawRect( -- 941
				Rect(pt.x - 13, pt.y - 13, 26, 26), -- 941
				Color(16, 20, 30, 230), -- 941
				inPath and 1.3 or 0.8, -- 941
				toColor(col, inPath and 235 or 135) -- 941
			) -- 941
			if cid == 4 then -- 941
				drawReloadPatternGlyph( -- 943
					uiInkDraw, -- 943
					pt.x, -- 943
					pt.y, -- 943
					10, -- 943
					"echo", -- 943
					PALETTE.cyanCore, -- 943
					0.95, -- 943
					uiArt, -- 943
					"tut_gl_echo", -- 943
					5 -- 943
				) -- 943
			elseif cid == 2 then -- 943
				drawReloadPatternGlyph( -- 945
					uiInkDraw, -- 945
					pt.x, -- 945
					pt.y, -- 945
					10, -- 945
					"light", -- 945
					PALETTE.amberCore, -- 945
					0.95, -- 945
					uiArt, -- 945
					"tut_gl_light", -- 945
					5 -- 945
				) -- 945
			elseif cid == 6 then -- 945
				drawReloadPatternGlyph( -- 947
					uiInkDraw, -- 947
					pt.x, -- 947
					pt.y, -- 947
					10, -- 947
					"knockback", -- 947
					PALETTE.rouge, -- 947
					0.95, -- 947
					uiArt, -- 947
					"tut_gl_push", -- 947
					5 -- 947
				) -- 947
			elseif cid == 0 or cid == 8 then -- 947
				drawDiamond( -- 949
					uiInkDraw, -- 949
					pt.x, -- 949
					pt.y, -- 949
					4.5, -- 949
					4.5, -- 949
					toColor(col, 240) -- 949
				) -- 949
			end -- 949
			cid = cid + 1 -- 937
		end -- 937
	end -- 937
	local lx = gcx + 82 -- 954
	texts:put( -- 955
		"xs", -- 955
		"左下起笔 → 一笔连至右上", -- 955
		lx, -- 955
		wheelY + wheelH - 46, -- 955
		toColor(PALETTE.textBright), -- 955
		0, -- 955
		0.5, -- 955
		"Left", -- 955
		0.3, -- 955
		0.94, -- 955
		0.08 -- 955
	) -- 955
	texts:put( -- 956
		"xs", -- 956
		"铃纹（中）：震慑敌兵", -- 956
		lx, -- 956
		wheelY + wheelH - 76, -- 956
		toColor(PALETTE.cyanCore), -- 956
		0, -- 956
		0.5, -- 956
		"Left", -- 956
		0.3, -- 956
		0.92, -- 956
		0.08 -- 956
	) -- 956
	texts:put( -- 957
		"xs", -- 957
		"灯纹（右下）：穿透掩体", -- 957
		lx, -- 957
		wheelY + wheelH - 104, -- 957
		toColor(PALETTE.amberCore), -- 957
		0, -- 957
		0.5, -- 957
		"Left", -- 957
		0.3, -- 957
		0.92, -- 957
		0.08 -- 957
	) -- 957
	texts:put( -- 958
		"xs", -- 958
		"推退（左上）：击退破阵", -- 958
		lx, -- 958
		wheelY + wheelH - 132, -- 958
		toColor(PALETTE.crimsonCore), -- 958
		0, -- 958
		0.5, -- 958
		"Left", -- 958
		0.3, -- 958
		0.92, -- 958
		0.08 -- 958
	) -- 958
	local forkY = left.y + 22 -- 961
	local forkH = wheelY - forkY - 14 -- 962
	uiDraw:drawRect( -- 963
		Rect(left.x + pad, forkY, innerW, forkH), -- 963
		Color(15, 19, 28, 224), -- 963
		0.9, -- 963
		toColor(PALETTE.rougeSoft, 155) -- 963
	) -- 963
	texts:put( -- 964
		"xs", -- 964
		"城门 45 秒守点 · 血量决定双线走向", -- 964
		cx, -- 964
		forkY + forkH - 16, -- 964
		toColor(PALETTE.textBright), -- 964
		0.5, -- 964
		0.5, -- 964
		"Center", -- 964
		0.4, -- 964
		0.94, -- 964
		0.08 -- 964
	) -- 964
	local hubX = left.x + pad + 56 -- 966
	local hubY = forkY + forkH * 0.44 -- 967
	uiDraw:drawRect( -- 968
		Rect(hubX - 42, hubY - 18, 84, 36), -- 968
		toColor(PALETTE.rougeSoft, 165), -- 968
		1.1, -- 968
		toColor(PALETTE.rouge, 230) -- 968
	) -- 968
	texts:put( -- 969
		"xs", -- 969
		"城门守点", -- 969
		hubX, -- 969
		hubY, -- 969
		toColor(PALETTE.sealText), -- 969
		0.5, -- 969
		0.5, -- 969
		"Center", -- 969
		0, -- 969
		0.96, -- 969
		0.08 -- 969
	) -- 969
	local branchX = hubX + 76 -- 971
	local upY = hubY + 26 -- 972
	local dnY = hubY - 26 -- 973
	drawArrowSegment( -- 974
		uiInkDraw, -- 974
		hubX + 42, -- 974
		hubY + 6, -- 974
		branchX, -- 974
		upY, -- 974
		toColor(PALETTE.cyanCore, 220), -- 974
		1.5 -- 974
	) -- 974
	drawArrowSegment( -- 975
		uiInkDraw, -- 975
		hubX + 42, -- 975
		hubY - 6, -- 975
		branchX, -- 975
		dnY, -- 975
		toColor(PALETTE.amberCore, 220), -- 975
		1.5 -- 975
	) -- 975
	local boxW = math.max(150, left.x + pad + innerW - branchX - 18) -- 977
	uiDraw:drawRect( -- 978
		Rect(branchX + 6, upY - 15, boxW, 30), -- 978
		Color(18, 28, 38, 220), -- 978
		0.9, -- 978
		toColor(PALETTE.cyan, 195) -- 978
	) -- 978
	texts:put( -- 979
		"xs", -- 979
		"满血(>=80%) → 双人同行(2D)", -- 979
		branchX + 14, -- 979
		upY, -- 979
		toColor(PALETTE.cyanCore), -- 979
		0, -- 979
		0.5, -- 979
		"Left", -- 979
		0.2, -- 979
		0.94, -- 979
		0.08 -- 979
	) -- 979
	uiDraw:drawRect( -- 980
		Rect(branchX + 6, dnY - 15, boxW, 30), -- 980
		Color(32, 24, 18, 220), -- 980
		0.9, -- 980
		toColor(PALETTE.amber, 195) -- 980
	) -- 980
	texts:put( -- 981
		"xs", -- 981
		"负伤(<80%) → 小满独行(3D)", -- 981
		branchX + 14, -- 981
		dnY, -- 981
		toColor(PALETTE.amberCore), -- 981
		0, -- 981
		0.5, -- 981
		"Left", -- 981
		0.2, -- 981
		0.94, -- 981
		0.08 -- 981
	) -- 981
	local reloadKey = mode == "kbm" and "Q 或鼠标右键" or (mode == "touch" and "换弹钮" or (layout == "nintendo" and "A / R3" or "B / R3")) -- 983
	self:drawRightCards( -- 986
		uiDraw, -- 986
		uiInkDraw, -- 986
		texts, -- 986
		right, -- 986
		"护送进阶与双线机制", -- 986
		{{title = "慢时 3×3 连线换弹（护送段启用）", line1 = ("进入城外护送段后，按「" .. reloadKey) .. "」展开 3×3 盘，世界立即降速至 1/4。", line2 = "从左下起笔一笔相邻连到右上，经过铃纹/灯纹/推退即可强化下一发火铳！", accent = PALETTE.amber}, {title = "沿途取材与安全工台改制", line1 = "护送第二段（粮棚）沿途收集木纹筹与铃纹筹，抵达第三段山腰工台。", line2 = "按交互打开工台，可改制「引路灯铳」或「回声铳」并当场试射体验。", accent = PALETTE.cyan}, {title = "城门守点双线分叉", line1 = "共通篇抵达城门后，周戍需贴街垒挡弹并守满 45 秒。", line2 = "满血（80% 以上）触发牵手走 2D 双人护送；负伤则进入 3D 小满独行线。", accent = PALETTE.rouge}, {title = "双线通关开启隐藏终章", line1 = "任意通关一条路线后，可直接在「选择章节」城门枢纽一键选血量体验另一线。", line2 = "双线皆通关后，序章后院旧井将开启隐藏纪念厅番外篇！", accent = PALETTE.emerald}} -- 986
	) -- 986
end -- 879
return ____exports -- 879