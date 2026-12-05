-- [ts]: tutorial_book.ts
local ____lualib = require("lualib_bundle")
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf
local __TS__Class = ____lualib.__TS__Class
local __TS__ArrayFindIndex = ____lualib.__TS__ArrayFindIndex
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread
local ____exports = {}
local ____Dora = require("Dora")
local Color = ____Dora.Color
local Rect = ____Dora.Rect
local Vec2 = ____Dora.Vec2
local ____theme = require("Script.watch.fe.theme")
local PALETTE = ____theme.PALETTE
local drawDiamond = ____theme.drawDiamond
local drawFiligreeCorners = ____theme.drawFiligreeCorners
local drawHairline = ____theme.drawHairline
local drawSilkKeycap = ____theme.drawSilkKeycap
local fillRadialGlow = ____theme.fillRadialGlow
local toColor = ____theme.toColor
local ____reload_glyph = require("Script.watch.fe.ui.reload_glyph")
local drawReloadPatternGlyph = ____reload_glyph.drawReloadPatternGlyph
local ____target = require("Script.watch.target")
local getActiveTarget = ____target.getActiveTarget
____exports.TUTORIAL_BOOK_PAGES = {{id = "controls", shortTitle = "一 按键", fullTitle = "按键速查 · 点击或悬停看动作"}, {id = "basics", shortTitle = "二 走位", fullTitle = "切道绕路与看懂路标"}, {id = "combat", shortTitle = "三 周戍", fullTitle = "挡枪、反击与照看小满"}, {id = "stealth", shortTitle = "四 小满", fullTitle = "轻步钻桌与丢瓶引怪"}}
local ACTION_SPECS = {
	{id = "move", title = "移动与切道", shortNote = "左右赶路 · 上下绕障", accent = PALETTE.cyanCore},
	{id = "cover", title = "贴掩体 / 轻步", shortNote = "周戍挡枪 · 小满放轻步", accent = PALETTE.emerald},
	{id = "fire", title = "射击 / 丢瓶", shortNote = "瞄准击敌 · 投瓶声诱", accent = PALETTE.rouge},
	{id = "interact", title = "交互 / 安抚", shortNote = "推车拾瓶 · 连按安抚", accent = PALETTE.amberCore},
	{id = "jump", title = "翻滚 / 跳跃", shortNote = "翻滚躲红线 · 翻越矮台", accent = PALETTE.cyan},
	{id = "crouch", title = "蹲下钻低处", shortNote = "小满静音钻桌底矮洞", accent = PALETTE.emerald}
}
local RELOAD_DEMO_PATHS = {{shortTag = "铃·震晕", title = "过铃纹 → 震慑周围敌兵", col = PALETTE.cyanCore, cells = {
	0,
	3,
	4,
	5,
	8
}}, {shortTag = "灯·穿墙", title = "过灯纹 → 穿透掩体破障", col = PALETTE.amberCore, cells = {
	0,
	1,
	2,
	5,
	8
}}, {shortTag = "推·击退", title = "绕边缘 → 强力击退破阵", col = PALETTE.rouge, cells = {
	0,
	3,
	6,
	7,
	8
}}}
local function hitRectIndex(boxes, ptr, inside)
	if not inside then
		return -1
	end
	local i = 0
	do
		i = 0
		while i < #boxes do
			if boxes[i + 1]:containsPoint(ptr) then
				return i
			end
			i = i + 1
		end
	end
	return -1
end
local function drawKeyBox(bgDraw, borderDraw, texts, x, y, w, h, label, accent, active)
	local bg = active and Color(34, 46, 64, 240) or Color(16, 20, 30, 224)
	bgDraw:drawRect(
		Rect(x, y, w, h),
		bg
	)
	borderDraw:drawRect(
		Rect(x, y, w, h),
		Color(0, 0, 0, 0),
		active and 1.8 or 0.9,
		toColor(accent, active and 250 or 155)
	)
	texts:put(
		"xs",
		label,
		x + w * 0.5,
		y + h * 0.5,
		toColor(active and PALETTE.textBright or PALETTE.textMid),
		0.5,
		0.5,
		"Center",
		0,
		active and 1 or 0.92,
		0.08
	)
end
local function drawArrowSegment(draw, x0, y0, x1, y1, col, width)
	if width == nil then
		width = 1.6
	end
	draw:drawSegment(
		Vec2(x0, y0),
		Vec2(x1, y1),
		width,
		col
	)
	local dx = x1 - x0
	local dy = y1 - y0
	local len = math.sqrt(dx * dx + dy * dy)
	if len < 4 then
		return
	end
	local ux = dx / len
	local uy = dy / len
	local px = -uy
	local py = ux
	local head = 7
	draw:drawPolygon(
		{
			Vec2(x1, y1),
			Vec2(x1 - ux * head + px * 4.5, y1 - uy * head + py * 4.5),
			Vec2(x1 - ux * head - px * 4.5, y1 - uy * head - py * 4.5)
		},
		col
	)
end
--- 细锐单边空心环（直接填充极薄环带且 borderWidth=0，避免 Dora drawRing 双边加粗成厚圈）
local function drawThinRing(draw, center, radius, thickness, col)
	local inner = math.max(0.5, radius - thickness * 0.5)
	local outer = radius + thickness * 0.5
	draw:drawRing(
		center,
		inner,
		outer,
		col,
		0
	)
end
--- 矢量绿色对勾（零缺字风险，清晰醒目）
local function drawCheckMark(draw, cx, cy, r, col)
	draw:drawSegment(
		Vec2(cx - r * 0.85, cy - r * 0.05),
		Vec2(cx - r * 0.18, cy - r * 0.72),
		2.4,
		col
	)
	draw:drawSegment(
		Vec2(cx - r * 0.18, cy - r * 0.72),
		Vec2(cx + r * 0.92, cy + r * 0.72),
		2.4,
		col
	)
end
--- 矢量朱砂叉号（零缺字风险）
local function drawCrossMark(draw, cx, cy, r, col)
	draw:drawSegment(
		Vec2(cx - r * 0.72, cy - r * 0.72),
		Vec2(cx + r * 0.72, cy + r * 0.72),
		2.3,
		col
	)
	draw:drawSegment(
		Vec2(cx - r * 0.72, cy + r * 0.72),
		Vec2(cx + r * 0.72, cy - r * 0.72),
		2.3,
		col
	)
end
--- 绘制带图标的对/错小徽章
local function drawVerdictBadge(uiDraw, uiInkDraw, texts, x, y, w, h, ok, label, alpha)
	if alpha == nil then
		alpha = 1
	end
	local col = ok and PALETTE.emerald or PALETTE.rouge
	local bg = ok and Color(
		18,
		34,
		28,
		math.floor(225 * alpha + 0.5)
	) or Color(
		42,
		18,
		22,
		math.floor(228 * alpha + 0.5)
	)
	uiDraw:drawRect(
		Rect(x, y, w, h),
		bg
	)
	uiInkDraw:drawRect(
		Rect(x, y, w, h),
		Color(0, 0, 0, 0),
		1.2,
		toColor(
			col,
			math.floor(235 * alpha + 0.5)
		)
	)
	if ok then
		drawCheckMark(
			uiInkDraw,
			x + 15,
			y + h * 0.5,
			6.5,
			toColor(
				col,
				math.floor(248 * alpha + 0.5)
			)
		)
	else
		drawCrossMark(
			uiInkDraw,
			x + 15,
			y + h * 0.5,
			6,
			toColor(
				col,
				math.floor(248 * alpha + 0.5)
			)
		)
	end
	texts:put(
		"xs",
		label,
		x + 28,
		y + h * 0.5,
		toColor(
			ok and PALETTE.textBright or PALETTE.crimsonCore,
			math.floor(248 * alpha + 0.5)
		),
		0,
		0.5,
		"Left",
		0.4,
		0.96,
		0.08
	)
end
--- 迷你浮空键帽标签（绘制在 uiInkDraw + texts 上，位于实机精灵上方）
local function drawFloatingKeyBadge(uiInkDraw, texts, cx, cy, label, accent, pulse)
	if pulse == nil then
		pulse = 1
	end
	local w = math.max(
		36,
		math.min(118, #label * 11 + 18)
	)
	local h = 23
	drawSilkKeycap(
		uiInkDraw,
		texts,
		cx - w * 0.5,
		cy - h * 0.5,
		w,
		h,
		label,
		accent,
		0.95,
		pulse > 0.55
	)
end
local function drawLeaderCallout(uiInkDraw, texts, ax, ay, tx, ty, label, accent, align, active)
	local col = toColor(accent, active and 245 or 175)
	uiInkDraw:drawDot(
		Vec2(ax, ay),
		active and 3.2 or 2.2,
		col
	)
	uiInkDraw:drawSegment(
		Vec2(ax, ay),
		Vec2(tx, ty),
		active and 1.5 or 0.95,
		col
	)
	local anchorX = align == "Left" and 0 or (align == "Right" and 1 or 0.5)
	local ox = align == "Left" and 6 or (align == "Right" and -6 or 0)
	local oy = align == "Center" and (ty >= ay and 10 or -10) or 0
	texts:put(
		"xs",
		label,
		tx + ox,
		ty + oy,
		toColor(active and PALETTE.textBright or accent, active and 255 or 225),
		anchorX,
		0.5,
		align,
		0.4,
		active and 1 or 0.9,
		0.08
	)
end
--- 绘制通用 3×3 动态连线换弹盘（供局内轻示范卡与暂歇速查浮层共用）
local function drawReloadGridDemo(uiDraw, uiInkDraw, uiArt, uiGlow, texts, gcx, gcy, gridStep, demoIdx, demoProg, keyPrefix)
	local activeDemo = RELOAD_DEMO_PATHS[demoIdx % #RELOAD_DEMO_PATHS + 1]
	local function cellPos(id)
		local col = id % 3
		local row = math.floor(id / 3)
		return {x = gcx + (col - 1) * gridStep, y = gcy + (row - 1) * gridStep}
	end
	local cid = 0
	do
		cid = 0
		while cid < 9 do
			local pt = cellPos(cid)
			local inPath = __TS__ArrayIndexOf(activeDemo.cells, cid) >= 0
			local col = cid == 0 and PALETTE.emerald or (cid == 8 and PALETTE.amberCore or (inPath and activeDemo.col or PALETTE.silkDim))
			uiDraw:drawRect(
				Rect(pt.x - 14, pt.y - 14, 28, 28),
				Color(16, 20, 30, 232)
			)
			uiInkDraw:drawRect(
				Rect(pt.x - 14, pt.y - 14, 28, 28),
				Color(0, 0, 0, 0),
				inPath and 1.4 or 0.85,
				toColor(col, inPath and 240 or 140)
			)
			cid = cid + 1
		end
	end
	local segTotal = #activeDemo.cells - 1
	local drawnSegs = math.min(segTotal, demoProg * (segTotal + 1.15))
	local s = 0
	do
		s = 0
		while s < segTotal do
			local frac = math.max(
				0,
				math.min(1, drawnSegs - s)
			)
			if frac <= 0.01 then
				break
			end
			local p0 = cellPos(activeDemo.cells[s + 1])
			local p1 = cellPos(activeDemo.cells[s + 1 + 1])
			local ex = p0.x + (p1.x - p0.x) * frac
			local ey = p0.y + (p1.y - p0.y) * frac
			uiInkDraw:drawSegment(
				Vec2(p0.x, p0.y),
				Vec2(ex, ey),
				2.8,
				toColor(activeDemo.col, 240)
			)
			fillRadialGlow(
				uiGlow,
				ex,
				ey,
				14,
				14,
				toColor(activeDemo.col, 68),
				Color(244, 234, 214, 0),
				8
			)
			s = s + 1
		end
	end
	do
		cid = 0
		while cid < 9 do
			local pt = cellPos(cid)
			if cid == 4 then
				drawReloadPatternGlyph(
					uiInkDraw,
					pt.x,
					pt.y,
					9.5,
					"echo",
					PALETTE.cyanCore,
					0.96,
					uiArt,
					keyPrefix .. "_bell",
					5
				)
			elseif cid == 2 then
				drawReloadPatternGlyph(
					uiInkDraw,
					pt.x,
					pt.y,
					9.5,
					"light",
					PALETTE.amberCore,
					0.96,
					uiArt,
					keyPrefix .. "_lamp",
					5
				)
			elseif cid == 6 then
				drawReloadPatternGlyph(
					uiInkDraw,
					pt.x,
					pt.y,
					9.5,
					"knockback",
					PALETTE.rouge,
					0.96,
					uiArt,
					keyPrefix .. "_push",
					5
				)
			elseif cid == 0 then
				drawDiamond(
					uiInkDraw,
					pt.x,
					pt.y,
					5,
					5,
					toColor(PALETTE.emerald, 245)
				)
				texts:put(
					"xs",
					"起",
					pt.x - 22,
					pt.y,
					toColor(PALETTE.emerald),
					1,
					0.5,
					"Right",
					0,
					0.9,
					0.08
				)
			elseif cid == 8 then
				drawDiamond(
					uiInkDraw,
					pt.x,
					pt.y,
					5,
					5,
					toColor(PALETTE.amberCore, 245)
				)
				texts:put(
					"xs",
					"终",
					pt.x + 22,
					pt.y,
					toColor(PALETTE.amberCore),
					0,
					0.5,
					"Left",
					0,
					0.9,
					0.08
				)
			end
			cid = cid + 1
		end
	end
end
local function reloadKeyTextFor(mode, layout)
	if mode == "touch" then
		return "换弹钮"
	end
	if mode == "gamepad" then
		return layout == "nintendo" and "A / R3" or "B / R3"
	end
	return "Q / 右键"
end
local function actionKeyTextFor(action, mode, layout)
	local target = getActiveTarget()
	if action == "move" then
		return mode == "kbm" and "WASD" or "左摇杆"
	end
	if action == "cover" then
		if mode == "touch" then
			return "掩体 / 内圈"
		end
		return target:keyTagFor("cover", mode, layout)
	end
	if action == "fire" then
		if mode == "kbm" then
			return "鼠标左键"
		end
		if mode == "touch" then
			return "拖屏 / 开火"
		end
		return target:keyTagFor("fire", mode, layout)
	end
	if action == "interact" then
		return target:keyTagFor("interact", mode, layout)
	end
	if action == "jump" then
		return target:keyTagFor("jump", mode, layout)
	end
	return target:keyTagFor("crouch", mode, layout)
end
____exports.TutorialBookRenderer = __TS__Class()
local TutorialBookRenderer = ____exports.TutorialBookRenderer
TutorialBookRenderer.name = "TutorialBookRenderer"
function TutorialBookRenderer.prototype.____constructor(self)
	self.page = 0
	self.modeTab = "kbm"
	self.modeTabManual = false
	self.selectedActionIdx = 0
	self.actionManual = false
	self.showReloadOverlay = false
	self.reloadDemoIdx = 0
	self.reloadDemoManual = false
	self.time = 0
end
function TutorialBookRenderer.prototype.reset(self, defaultMode)
	self.page = 0
	if defaultMode ~= nil then
		self.modeTab = defaultMode
	end
	self.modeTabManual = false
	self.selectedActionIdx = 0
	self.actionManual = false
	self.showReloadOverlay = false
	self.reloadDemoIdx = 0
	self.reloadDemoManual = false
end
function TutorialBookRenderer.prototype.updateAndDraw(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, canLaunchStage, backLabel, onSound)
	if backLabel == nil then
		backLabel = "返回标题"
	end
	self.time = self.time + math.min(
		0.05,
		math.max(0, inp.dt)
	)
	local target = getActiveTarget()
	local modeTabs = target.controlsGuideTabs
	local hasMultiModes = #modeTabs > 1
	if not self.modeTabManual or __TS__ArrayFindIndex(
		modeTabs,
		function(____, t) return t.mode == self.modeTab end
	) < 0 then
		self.modeTab = __TS__ArrayFindIndex(
			modeTabs,
			function(____, t) return t.mode == inp.mode end
		) >= 0 and inp.mode or modeTabs[1].mode
	end
	if self.showReloadOverlay then
		self:drawReloadCheatSheetOverlay(
			inp,
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			w,
			h,
			onSound
		)
		return "none"
	end
	local marginX = math.max(
		56,
		44 + math.max(inp.safe.left, inp.safe.right)
	)
	local topHeadY = h - 50 - inp.safe.top * 0.35
	local modeTabW = 72
	local modeTabH = 26
	local modeTabGap = 8
	local modeBoxes = {}
	local ctaW = canLaunchStage and 162 or 0
	local ctaH = 34
	local ctaX = w - marginX - ctaW
	local ctaY = topHeadY - ctaH * 0.5
	local ctaBox = Rect(ctaX, ctaY, ctaW, ctaH)
	local ctaHover = canLaunchStage and inp.inside and ctaBox:containsPoint(inp.pointer)
	if hasMultiModes then
		local totalModeW = modeTabW * #modeTabs + modeTabGap * (#modeTabs - 1)
		local rightAnchor = canLaunchStage and ctaX - 16 or w - marginX
		local modeStartX = rightAnchor - totalModeW
		local modeY = topHeadY - modeTabH * 0.5
		local k = 0
		do
			k = 0
			while k < #modeTabs do
				modeBoxes[#modeBoxes + 1] = Rect(modeStartX + (modeTabW + modeTabGap) * k, modeY, modeTabW, modeTabH)
				k = k + 1
			end
		end
	end
	local hitMode = hitRectIndex(modeBoxes, inp.pointer, inp.inside)
	if hasMultiModes then
		if inp.click and hitMode >= 0 then
			if self.modeTab ~= modeTabs[hitMode + 1].mode and onSound ~= nil then
				onSound("toggle")
			end
			self.modeTab = modeTabs[hitMode + 1].mode
			self.modeTabManual = true
		elseif inp.prevTab then
			local cur = __TS__ArrayFindIndex(
				modeTabs,
				function(____, t) return t.mode == self.modeTab end
			)
			self.modeTab = modeTabs[((cur >= 0 and cur or 0) + #modeTabs - 1) % #modeTabs + 1].mode
			self.modeTabManual = true
			if onSound ~= nil then
				onSound("toggle")
			end
		elseif inp.nextTab then
			local cur = __TS__ArrayFindIndex(
				modeTabs,
				function(____, t) return t.mode == self.modeTab end
			)
			self.modeTab = modeTabs[((cur >= 0 and cur or 0) + 1) % #modeTabs + 1].mode
			self.modeTabManual = true
			if onSound ~= nil then
				onSound("toggle")
			end
		end
	end
	local pageBarY = topHeadY - 56
	local pageCount = #____exports.TUTORIAL_BOOK_PAGES
	local pageGap = 12
	local pageBarW = math.min(w - marginX * 2, 640)
	local pageTabW = (pageBarW - pageGap * (pageCount - 1)) / pageCount
	local pageStartX = marginX
	local pageBoxes = {}
	local pi = 0
	do
		pi = 0
		while pi < pageCount do
			pageBoxes[#pageBoxes + 1] = Rect(pageStartX + pi * (pageTabW + pageGap), pageBarY, pageTabW, 30)
			pi = pi + 1
		end
	end
	local hitPage = hitRectIndex(pageBoxes, inp.pointer, inp.inside)
	local footerY = 32 + inp.safe.bottom * 0.4
	local backBox = Rect(marginX - 4, footerY - 6, 210, 38)
	local backHover = inp.inside and backBox:containsPoint(inp.pointer)
	local navBtnW = 104
	local navBtnH = 30
	local prevBox = Rect(w * 0.5 - navBtnW - 34, footerY - 2, navBtnW, navBtnH)
	local nextBox = Rect(w * 0.5 + 34, footerY - 2, navBtnW, navBtnH)
	local prevHover = inp.inside and prevBox:containsPoint(inp.pointer)
	local nextHover = inp.inside and nextBox:containsPoint(inp.pointer)
	local showReloadBtn = not canLaunchStage and inp.allowReloadCheatSheet == true
	local reloadBtnW = 122
	local reloadBtnBox = Rect(w - marginX - reloadBtnW, footerY - 2, reloadBtnW, 30)
	local reloadBtnHover = showReloadBtn and inp.inside and reloadBtnBox:containsPoint(inp.pointer)
	if inp.back or inp.rightClick or inp.click and backHover then
		if onSound ~= nil then
			onSound("back")
		end
		return "back"
	end
	if canLaunchStage and inp.click and ctaHover then
		if onSound ~= nil then
			onSound("start")
		end
		return "startTutorial"
	end
	if showReloadBtn and (inp.click and reloadBtnHover or inp.up) then
		self.showReloadOverlay = true
		self.reloadDemoManual = false
		if onSound ~= nil then
			onSound("confirm")
		end
		return "none"
	end
	if inp.click and hitPage >= 0 then
		if self.page ~= hitPage and onSound ~= nil then
			onSound("hover")
		end
		self.page = hitPage
	elseif inp.left or inp.swipeRight or inp.wheelY > 0.25 or inp.click and prevHover then
		self.page = (self.page + pageCount - 1) % pageCount
		if onSound ~= nil then
			onSound("hover")
		end
	elseif inp.right or inp.swipeLeft or inp.wheelY < -0.25 or inp.click and nextHover then
		self.page = (self.page + 1) % pageCount
		if onSound ~= nil then
			onSound("hover")
		end
	elseif inp.confirm and not (inp.click and (hitMode >= 0 or hitPage >= 0 or prevHover or nextHover or ctaHover or reloadBtnHover)) then
		local suppressPage1ClickConfirm = self.page == 0 and inp.click
		if not suppressPage1ClickConfirm then
			if self.page < pageCount - 1 then
				self.page = self.page + 1
				if onSound ~= nil then
					onSound("hover")
				end
			elseif canLaunchStage then
				if onSound ~= nil then
					onSound("start")
				end
				return "startTutorial"
			else
				if onSound ~= nil then
					onSound("back")
				end
				return "back"
			end
		end
	end
	uiDraw:drawRect(
		Rect(0, 0, w, h),
		Color(9, 12, 19, 228)
	)
	texts:put(
		"banner",
		"新手教程",
		marginX,
		topHeadY,
		toColor(PALETTE.textBright),
		0,
		0.5,
		"Left",
		4,
		0.98,
		0.1
	)
	local curPageMeta = ____exports.TUTORIAL_BOOK_PAGES[self.page + 1]
	texts:put(
		"xs",
		curPageMeta.fullTitle,
		marginX + 208,
		topHeadY - 3,
		toColor(PALETTE.amberCore),
		0,
		0.5,
		"Left",
		1,
		0.92,
		0.08
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"tut_top_line",
		w * 0.5,
		topHeadY - 23,
		w - marginX * 2,
		PALETTE.silkDim,
		0.55,
		false,
		2
	)
	if hasMultiModes then
		local ti = 0
		do
			ti = 0
			while ti < #modeBoxes do
				local tb = modeBoxes[ti + 1]
				local active = self.modeTab == modeTabs[ti + 1].mode
				local hover = hitMode == ti
				uiDraw:drawRect(
					tb,
					active and toColor(PALETTE.cyanDim, 145) or Color(14, 18, 28, hover and 190 or 135)
				)
				uiInkDraw:drawRect(
					tb,
					Color(0, 0, 0, 0),
					0.95,
					toColor(active and PALETTE.cyanCore or (hover and PALETTE.textBright or PALETTE.silkDim), active and 235 or 150)
				)
				texts:put(
					"xs",
					modeTabs[ti + 1].label,
					tb.x + tb.width * 0.5,
					tb.y + tb.height * 0.5,
					toColor(active and PALETTE.textBright or PALETTE.textMid),
					0.5,
					0.5,
					"Center",
					0.6,
					active and 0.98 or 0.84,
					0.08
				)
				ti = ti + 1
			end
		end
	end
	if canLaunchStage then
		local breathe = 0.78 + 0.22 * math.sin(self.time * 3)
		fillRadialGlow(
			uiGlow,
			ctaX + ctaW * 0.5,
			ctaY + ctaH * 0.5,
			ctaW * 0.62,
			28,
			toColor(PALETTE.rouge, (ctaHover and 88 or 50) * breathe),
			Color(182, 58, 56, 0),
			12
		)
		uiDraw:drawRect(
			ctaBox,
			toColor(ctaHover and PALETTE.rouge or PALETTE.rougeSoft, ctaHover and 238 or 208)
		)
		uiInkDraw:drawRect(
			ctaBox,
			Color(0, 0, 0, 0),
			1.25,
			toColor(PALETTE.crimsonCore, 238)
		)
		texts:put(
			"sm",
			"开始新手演练",
			ctaX + ctaW * 0.5,
			ctaY + ctaH * 0.5,
			toColor(PALETTE.sealText),
			0.5,
			0.5,
			"Center",
			1.4,
			1,
			0.08
		)
	end
	do
		pi = 0
		while pi < pageCount do
			local pb = pageBoxes[pi + 1]
			local active = self.page == pi
			local hover = hitPage == pi
			uiDraw:drawRect(
				pb,
				active and toColor(PALETTE.rougeSoft, 168) or Color(14, 18, 28, hover and 185 or 138)
			)
			uiInkDraw:drawRect(
				pb,
				Color(0, 0, 0, 0),
				active and 1.3 or 0.8,
				toColor(active and PALETTE.rouge or (hover and PALETTE.silkLine or PALETTE.silkDim), active and 240 or 145)
			)
			texts:put(
				"xs",
				____exports.TUTORIAL_BOOK_PAGES[pi + 1].shortTitle,
				pb.x + pb.width * 0.5,
				pb.y + pb.height * 0.5,
				toColor(active and PALETTE.textBright or PALETTE.textMid),
				0.5,
				0.5,
				"Center",
				0.8,
				active and 1 or 0.86,
				0.08
			)
			pi = pi + 1
		end
	end
	local areaY = 78 + inp.safe.bottom * 0.4
	local areaH = math.max(300, pageBarY - 12 - areaY)
	local areaW = w - marginX * 2
	local stageRect = Rect(marginX, areaY, areaW, areaH)
	if self.page == 0 then
		self:drawPage1Controls(
			inp,
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			stageRect,
			self.modeTab,
			inp.layout,
			onSound
		)
	elseif self.page == 1 then
		self:drawPage2Basics(
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			stageRect,
			self.modeTab
		)
	elseif self.page == 2 then
		self:drawPage3Combat(
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			stageRect,
			self.modeTab,
			inp.layout
		)
	else
		self:drawPage4Stealth(
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			stageRect,
			self.modeTab,
			inp.layout
		)
	end
	local backKey = inp.mode == "gamepad" and target:keyTagFor("back", "gamepad", inp.layout) or (inp.mode == "touch" and "返回" or "ESC / 右键")
	local backKeyW = inp.mode == "touch" and 64 or 96
	drawSilkKeycap(
		uiInkDraw,
		texts,
		marginX,
		footerY + 1,
		backKeyW,
		24,
		backKey,
		backHover and PALETTE.rouge or PALETTE.silkDim,
		0.94,
		backHover
	)
	texts:put(
		"sm",
		backLabel,
		marginX + backKeyW + 10,
		footerY + 13,
		toColor(backHover and PALETTE.textBright or PALETTE.textMid),
		0,
		0.5,
		"Left",
		1.2,
		0.94,
		0.08
	)
	uiDraw:drawRect(
		prevBox,
		Color(16, 20, 30, prevHover and 220 or 165)
	)
	uiInkDraw:drawRect(
		prevBox,
		Color(0, 0, 0, 0),
		0.9,
		toColor(prevHover and PALETTE.amberCore or PALETTE.silkDim, prevHover and 225 or 145)
	)
	texts:put(
		"xs",
		"< 上一页",
		prevBox.x + prevBox.width * 0.5,
		prevBox.y + prevBox.height * 0.5,
		toColor(prevHover and PALETTE.amberCore or PALETTE.textMid),
		0.5,
		0.5,
		"Center",
		0.6,
		0.95,
		0.08
	)
	texts:put(
		"sm",
		(tostring(self.page + 1) .. " / ") .. tostring(pageCount),
		w * 0.5,
		footerY + 13,
		toColor(PALETTE.textBright),
		0.5,
		0.5,
		"Center",
		0.8,
		0.95,
		0.08
	)
	uiDraw:drawRect(
		nextBox,
		Color(16, 20, 30, nextHover and 220 or 165)
	)
	uiInkDraw:drawRect(
		nextBox,
		Color(0, 0, 0, 0),
		0.9,
		toColor(nextHover and PALETTE.amberCore or PALETTE.silkDim, nextHover and 225 or 145)
	)
	texts:put(
		"xs",
		"下一页 >",
		nextBox.x + nextBox.width * 0.5,
		nextBox.y + nextBox.height * 0.5,
		toColor(nextHover and PALETTE.amberCore or PALETTE.textMid),
		0.5,
		0.5,
		"Center",
		0.6,
		0.95,
		0.08
	)
	if showReloadBtn then
		uiDraw:drawRect(
			reloadBtnBox,
			Color(26, 24, 20, reloadBtnHover and 235 or 190)
		)
		uiInkDraw:drawRect(
			reloadBtnBox,
			Color(0, 0, 0, 0),
			1,
			toColor(reloadBtnHover and PALETTE.amberCore or PALETTE.amber, 220)
		)
		texts:put(
			"xs",
			"3×3 换弹图解",
			reloadBtnBox.x + reloadBtnBox.width * 0.5,
			reloadBtnBox.y + reloadBtnBox.height * 0.5,
			toColor(PALETTE.amberCore),
			0.5,
			0.5,
			"Center",
			0.4,
			0.96,
			0.08
		)
	else
		local rightNote = canLaunchStage and (hasMultiModes and "左右翻页 · LB/RB 切端 · 随时点右上实操" or "左右键或滚轮翻页 · 点右上立刻实操") or "暂歇可随时查阅 · 返回标题可进演练"
		texts:put(
			"xs",
			rightNote,
			w - marginX,
			footerY + 13,
			toColor(PALETTE.textDim),
			1,
			0.5,
			"Right",
			0.5,
			0.86,
			0.08
		)
	end
	return "none"
end
function TutorialBookRenderer.prototype.drawReloadCheatSheetOverlay(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, onSound)
	local cardW = math.min(620, w - 96)
	local cardH = math.min(390, h - 120)
	local cx = (w - cardW) * 0.5
	local cy = (h - cardH) * 0.5
	local closeBox = Rect(cx + cardW - 102, cy + cardH - 46, 82, 28)
	local closeHover = inp.inside and closeBox:containsPoint(inp.pointer)
	local pillW = math.floor((cardW - 88) / 3)
	local pillH = 30
	local pillY = cy + 62
	local pillBoxes = {}
	local i = 0
	do
		i = 0
		while i < #RELOAD_DEMO_PATHS do
			pillBoxes[#pillBoxes + 1] = Rect(cx + 32 + i * (pillW + 12), pillY, pillW, pillH)
			i = i + 1
		end
	end
	local hitPill = hitRectIndex(pillBoxes, inp.pointer, inp.inside)
	if inp.back or inp.rightClick or inp.click and closeHover then
		self.showReloadOverlay = false
		if onSound ~= nil then
			onSound("back")
		end
		return
	end
	if inp.click and hitPill >= 0 then
		self.reloadDemoIdx = hitPill
		self.reloadDemoManual = true
		if onSound ~= nil then
			onSound("hover")
		end
	elseif inp.left then
		self.reloadDemoIdx = (self.reloadDemoIdx + #RELOAD_DEMO_PATHS - 1) % #RELOAD_DEMO_PATHS
		self.reloadDemoManual = true
		if onSound ~= nil then
			onSound("hover")
		end
	elseif inp.right then
		self.reloadDemoIdx = (self.reloadDemoIdx + 1) % #RELOAD_DEMO_PATHS
		self.reloadDemoManual = true
		if onSound ~= nil then
			onSound("hover")
		end
	end
	local cycle = 2.8
	if not self.reloadDemoManual then
		self.reloadDemoIdx = math.floor(self.time / cycle) % #RELOAD_DEMO_PATHS
	end
	local demoProg = self.time % cycle / cycle
	local activeDemo = RELOAD_DEMO_PATHS[self.reloadDemoIdx + 1]
	uiDraw:drawRect(
		Rect(0, 0, w, h),
		Color(7, 10, 16, 210)
	)
	uiDraw:drawRect(
		Rect(cx, cy, cardW, cardH),
		Color(14, 18, 28, 246)
	)
	drawFiligreeCorners(
		uiInkDraw,
		uiArt,
		"tut_reload_ov",
		cx,
		cy,
		cardW,
		cardH,
		PALETTE.amberCore,
		0.85,
		26,
		true,
		5
	)
	texts:put(
		"md",
		"慢时 3×3 换弹盘速查",
		cx + 28,
		cy + cardH - 32,
		toColor(PALETTE.textBright),
		0,
		0.5,
		"Left",
		1.4,
		0.98,
		0.08
	)
	uiDraw:drawRect(
		closeBox,
		Color(24, 28, 40, closeHover and 235 or 185)
	)
	uiInkDraw:drawRect(
		closeBox,
		Color(0, 0, 0, 0),
		0.95,
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 220)
	)
	texts:put(
		"xs",
		"返回图解",
		closeBox.x + closeBox.width * 0.5,
		closeBox.y + closeBox.height * 0.5,
		toColor(PALETTE.textBright),
		0.5,
		0.5,
		"Center",
		0.4,
		0.94,
		0.08
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"tut_reload_div",
		w * 0.5,
		cy + cardH - 54,
		cardW - 56,
		PALETTE.silkDim,
		0.55,
		false,
		2
	)
	texts:put(
		"sm",
		activeDemo.title,
		w * 0.5,
		cy + cardH - 78,
		toColor(activeDemo.col),
		0.5,
		0.5,
		"Center",
		0.6,
		0.98,
		0.08
	)
	drawReloadGridDemo(
		uiDraw,
		uiInkDraw,
		uiArt,
		uiGlow,
		texts,
		w * 0.5,
		cy + cardH * 0.5 + 4,
		46,
		self.reloadDemoIdx,
		demoProg,
		"tut_ov_gl"
	)
	do
		i = 0
		while i < #RELOAD_DEMO_PATHS do
			local pb = pillBoxes[i + 1]
			local active = i == self.reloadDemoIdx
			local d = RELOAD_DEMO_PATHS[i + 1]
			uiDraw:drawRect(
				pb,
				active and Color(28, 34, 48, 238) or Color(16, 20, 30, 190)
			)
			uiInkDraw:drawRect(
				pb,
				Color(0, 0, 0, 0),
				active and 1.35 or 0.85,
				toColor(d.col, active and 240 or 135)
			)
			texts:put(
				"xs",
				d.shortTag,
				pb.x + pb.width * 0.5,
				pb.y + pb.height * 0.5,
				toColor(active and PALETTE.textBright or d.col),
				0.5,
				0.5,
				"Center",
				0.4,
				0.96,
				0.08
			)
			i = i + 1
		end
	end
	local rKey = reloadKeyTextFor(self.modeTab, inp.layout)
	texts:put(
		"xs",
		("按 [" .. rKey) .. "] 开盘降速 · 一笔从左下连至右上",
		w * 0.5,
		cy + 28,
		toColor(PALETTE.textMid),
		0.5,
		0.5,
		"Center",
		0.4,
		0.92,
		0.08
	)
end
function TutorialBookRenderer.prototype.drawPage1Controls(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout, onSound)
	local gap = 18
	local leftW = math.floor(stage.width * 0.64 + 0.5)
	local rightW = stage.width - leftW - gap
	local left = Rect(stage.x, stage.y, leftW, stage.height)
	local right = Rect(stage.x + leftW + gap, stage.y, rightW, stage.height)
	if inp.up then
		self.selectedActionIdx = (self.selectedActionIdx + #ACTION_SPECS - 1) % #ACTION_SPECS
		self.actionManual = true
		if onSound ~= nil then
			onSound("hover")
		end
	elseif inp.down then
		self.selectedActionIdx = (self.selectedActionIdx + 1) % #ACTION_SPECS
		self.actionManual = true
		if onSound ~= nil then
			onSound("hover")
		end
	elseif not self.actionManual then
		self.selectedActionIdx = math.floor(self.time / 3.4) % #ACTION_SPECS
	end
	uiDraw:drawRect(
		left,
		Color(14, 18, 27, 224)
	)
	drawFiligreeCorners(
		uiInkDraw,
		uiArt,
		"tut_p1_l",
		left.x,
		left.y,
		left.width,
		left.height,
		PALETTE.silkDim,
		0.65,
		22,
		true,
		2
	)
	uiDraw:drawRect(
		right,
		Color(14, 18, 27, 232)
	)
	drawFiligreeCorners(
		uiInkDraw,
		uiArt,
		"tut_p1_r",
		right.x,
		right.y,
		right.width,
		right.height,
		PALETTE.amberDim,
		0.72,
		22,
		true,
		2
	)
	local hotspots = {}
	local cx = left.x + left.width * 0.5
	local cy = left.y + left.height * 0.5
	if mode == "kbm" then
		local ks = math.max(
			40,
			math.min(
				50,
				math.floor(left.width * 0.068)
			)
		)
		local kg = 8
		local kbX = left.x + math.max(
			28,
			math.floor(left.width * 0.06 + 0.5)
		)
		local kbY = cy - ks * 1.45
		local wasdRect = Rect(kbX, kbY + ks + kg, (ks + kg) * 3 - kg, (ks + kg) * 2 - kg)
		local eRect = Rect(kbX + (ks + kg) * 2, kbY + (ks + kg) * 2, ks, ks)
		local fRect = Rect(kbX + (ks + kg) * 3, kbY + ks + kg, ks, ks)
		local shiftRect = Rect(
			kbX,
			kbY,
			math.floor(ks * 1.55 + 0.5),
			ks - 4
		)
		local ctrlRect = Rect(
			kbX + math.floor(ks * 1.55 + 0.5) + kg,
			kbY,
			math.floor(ks * 1.25 + 0.5),
			ks - 4
		)
		local spaceRect = Rect(
			kbX + math.floor(ks * 2.8 + 0.5) + kg * 2,
			kbY,
			math.floor(ks * 1.5 + 0.5),
			ks - 4
		)
		local mx = left.x + left.width - math.max(
			194,
			math.floor(left.width * 0.28 + 0.5)
		)
		local my = cy - 68
		local mw = 96
		local mh = 142
		local lmbRect = Rect(mx + 2, my + mh * 0.5, mw * 0.5 - 3, mh * 0.48)
		local rmbRect = Rect(mx + mw * 0.5 + 1, my + mh * 0.5, mw * 0.5 - 3, mh * 0.48)
		hotspots[#hotspots + 1] = {rect = eRect, actionIdx = 3}
		hotspots[#hotspots + 1] = {rect = fRect, actionIdx = 2}
		hotspots[#hotspots + 1] = {rect = wasdRect, actionIdx = 0}
		hotspots[#hotspots + 1] = {rect = shiftRect, actionIdx = 1}
		hotspots[#hotspots + 1] = {rect = ctrlRect, actionIdx = 5}
		hotspots[#hotspots + 1] = {rect = spaceRect, actionIdx = 4}
		hotspots[#hotspots + 1] = {rect = lmbRect, actionIdx = 2}
		hotspots[#hotspots + 1] = {rect = rmbRect, actionIdx = 3}
		self:applyPage1Hotspots(inp, hotspots, onSound)
		local sel = self.selectedActionIdx
		local moveOn = sel == 0
		local covOn = sel == 1
		local fireOn = sel == 2
		local intOn = sel == 3
		local jmpOn = sel == 4
		local crcOn = sel == 5
		drawKeyBox(
			uiDraw,
			uiInkDraw,
			texts,
			kbX + ks + kg,
			kbY + (ks + kg) * 2,
			ks,
			ks,
			"W",
			PALETTE.cyanCore,
			moveOn
		)
		drawKeyBox(
			uiDraw,
			uiInkDraw,
			texts,
			kbX,
			kbY + ks + kg,
			ks,
			ks,
			"A",
			PALETTE.cyanCore,
			moveOn
		)
		drawKeyBox(
			uiDraw,
			uiInkDraw,
			texts,
			kbX + ks + kg,
			kbY + ks + kg,
			ks,
			ks,
			"S",
			PALETTE.cyanCore,
			moveOn
		)
		drawKeyBox(
			uiDraw,
			uiInkDraw,
			texts,
			kbX + (ks + kg) * 2,
			kbY + ks + kg,
			ks,
			ks,
			"D",
			PALETTE.cyanCore,
			moveOn
		)
		drawKeyBox(
			uiDraw,
			uiInkDraw,
			texts,
			eRect.x,
			eRect.y,
			eRect.width,
			eRect.height,
			"E",
			PALETTE.amberCore,
			intOn
		)
		drawKeyBox(
			uiDraw,
			uiInkDraw,
			texts,
			fRect.x,
			fRect.y,
			fRect.width,
			fRect.height,
			"F",
			PALETTE.rouge,
			fireOn
		)
		drawKeyBox(
			uiDraw,
			uiInkDraw,
			texts,
			shiftRect.x,
			shiftRect.y,
			shiftRect.width,
			shiftRect.height,
			"SHIFT",
			PALETTE.emerald,
			covOn
		)
		drawKeyBox(
			uiDraw,
			uiInkDraw,
			texts,
			ctrlRect.x,
			ctrlRect.y,
			ctrlRect.width,
			ctrlRect.height,
			"CTRL",
			PALETTE.emerald,
			crcOn
		)
		drawKeyBox(
			uiDraw,
			uiInkDraw,
			texts,
			spaceRect.x,
			spaceRect.y,
			spaceRect.width,
			spaceRect.height,
			"SPACE",
			PALETTE.cyan,
			jmpOn
		)
		uiDraw:drawRect(
			Rect(mx, my, mw, mh),
			Color(20, 25, 36, 228)
		)
		uiInkDraw:drawRect(
			Rect(mx, my, mw, mh),
			Color(0, 0, 0, 0),
			1.3,
			toColor(PALETTE.silkLine, 190)
		)
		uiDraw:drawRect(
			lmbRect,
			toColor(fireOn and PALETTE.rouge or PALETTE.rougeSoft, fireOn and 205 or 130)
		)
		uiInkDraw:drawRect(
			lmbRect,
			Color(0, 0, 0, 0),
			fireOn and 1.8 or 1,
			toColor(PALETTE.rouge, fireOn and 250 or 195)
		)
		uiDraw:drawRect(
			rmbRect,
			toColor(PALETTE.amberDim, 105)
		)
		uiInkDraw:drawRect(
			rmbRect,
			Color(0, 0, 0, 0),
			1,
			toColor(PALETTE.amberCore, 185)
		)
		uiDraw:drawRect(
			Rect(mx + mw * 0.5 - 3, my + mh * 0.72, 6, 18),
			Color(12, 15, 22, 238)
		)
		uiInkDraw:drawRect(
			Rect(mx + mw * 0.5 - 3, my + mh * 0.72, 6, 18),
			Color(0, 0, 0, 0),
			0.9,
			toColor(PALETTE.silkLine, 200)
		)
		texts:put(
			"xs",
			"左键",
			lmbRect.x + lmbRect.width * 0.44,
			lmbRect.y + lmbRect.height * 0.44,
			toColor(PALETTE.sealText),
			0.5,
			0.5,
			"Center",
			0,
			0.95,
			0.08
		)
		texts:put(
			"xs",
			"右键",
			rmbRect.x + rmbRect.width * 0.56,
			rmbRect.y + rmbRect.height * 0.44,
			toColor(PALETTE.amberCore),
			0.5,
			0.5,
			"Center",
			0,
			0.92,
			0.08
		)
		texts:put(
			"xs",
			"移动瞄准",
			mx + mw * 0.5,
			my + 28,
			toColor(PALETTE.textMid),
			0.5,
			0.5,
			"Center",
			0,
			0.9,
			0.08
		)
		drawLeaderCallout(
			uiInkDraw,
			texts,
			kbX + ks * 1.5 + kg,
			kbY + (ks + kg) * 3 - 4,
			kbX + ks * 1.5 + kg,
			kbY + (ks + kg) * 3 + 36,
			"移动 · 上下切道",
			PALETTE.cyanCore,
			"Center",
			moveOn
		)
		drawLeaderCallout(
			uiInkDraw,
			texts,
			eRect.x + eRect.width * 0.5,
			eRect.y + eRect.height,
			eRect.x + eRect.width + 24,
			eRect.y + eRect.height + 30,
			"交互 · 推车 · 安抚",
			PALETTE.amberCore,
			"Left",
			intOn
		)
		drawLeaderCallout(
			uiInkDraw,
			texts,
			shiftRect.x + shiftRect.width * 0.45,
			shiftRect.y,
			shiftRect.x + shiftRect.width * 0.45,
			shiftRect.y - 38,
			"贴掩体 / 轻步",
			PALETTE.emerald,
			"Center",
			covOn
		)
		drawLeaderCallout(
			uiInkDraw,
			texts,
			ctrlRect.x + ctrlRect.width * 0.5,
			ctrlRect.y,
			ctrlRect.x + ctrlRect.width * 0.5,
			ctrlRect.y - 68,
			"蹲下钻桌底",
			PALETTE.emerald,
			"Center",
			crcOn
		)
		drawLeaderCallout(
			uiInkDraw,
			texts,
			spaceRect.x + spaceRect.width * 0.5,
			spaceRect.y,
			spaceRect.x + spaceRect.width * 0.5,
			spaceRect.y - 38,
			"翻滚 / 跳跃",
			PALETTE.cyan,
			"Center",
			jmpOn
		)
		drawLeaderCallout(
			uiInkDraw,
			texts,
			lmbRect.x + lmbRect.width * 0.5,
			lmbRect.y + lmbRect.height,
			mx + 20,
			my + mh + 36,
			"射击 / 丢瓶",
			PALETTE.rouge,
			"Center",
			fireOn
		)
		drawLeaderCallout(
			uiInkDraw,
			texts,
			rmbRect.x + rmbRect.width * 0.72,
			my,
			mx + mw * 0.65,
			my - 34,
			"取消 / 换弹",
			PALETTE.amberCore,
			"Center",
			false
		)
		texts:put(
			"xs",
			"长按 R 重试检查点 · ESC 暂歇",
			cx,
			left.y + 22,
			toColor(PALETTE.textDim),
			0.5,
			0.5,
			"Center",
			0.4,
			0.86,
			0.08
		)
	elseif mode == "gamepad" then
		local isNin = layout == "nintendo"
		local gw = math.max(
			250,
			math.min(316, left.width - 230)
		)
		local gh = 152
		local gx = cx - gw * 0.5
		local gy = cy - gh * 0.5 - 6
		local ltRect = Rect(gx + 16, gy + gh + 6, 94, 26)
		local rtRect = Rect(gx + gw - 110, gy + gh + 6, 94, 26)
		local lStickRect = Rect(gx + 38, gy + 56, 68, 68)
		local rStickRect = Rect(cx + 8, gy + 24, 58, 58)
		local fx = gx + gw - 66
		local fy = gy + 94
		local yRect = Rect(fx - 15, fy + 18, 30, 24)
		local xRect = Rect(fx - 47, fy - 10, 30, 24)
		local bRect = Rect(fx + 17, fy - 10, 30, 24)
		local aRect = Rect(fx - 15, fy - 38, 30, 24)
		hotspots[#hotspots + 1] = {rect = lStickRect, actionIdx = 0}
		hotspots[#hotspots + 1] = {rect = ltRect, actionIdx = 1}
		hotspots[#hotspots + 1] = {rect = rtRect, actionIdx = 2}
		hotspots[#hotspots + 1] = {rect = rStickRect, actionIdx = 2}
		hotspots[#hotspots + 1] = {rect = yRect, actionIdx = 3}
		hotspots[#hotspots + 1] = {rect = xRect, actionIdx = 3}
		hotspots[#hotspots + 1] = {rect = isNin and bRect or aRect, actionIdx = 4}
		hotspots[#hotspots + 1] = {rect = isNin and aRect or bRect, actionIdx = 5}
		self:applyPage1Hotspots(inp, hotspots, onSound)
		local sel = self.selectedActionIdx
		uiDraw:drawRect(
			Rect(gx, gy + 22, gw, gh - 22),
			Color(20, 25, 36, 228)
		)
		uiInkDraw:drawRect(
			Rect(gx, gy + 22, gw, gh - 22),
			Color(0, 0, 0, 0),
			1.3,
			toColor(PALETTE.silkLine, 185)
		)
		drawKeyBox(
			uiDraw,
			uiInkDraw,
			texts,
			ltRect.x,
			ltRect.y,
			ltRect.width,
			ltRect.height,
			"LT / LB",
			PALETTE.emerald,
			sel == 1
		)
		drawKeyBox(
			uiDraw,
			uiInkDraw,
			texts,
			rtRect.x,
			rtRect.y,
			rtRect.width,
			rtRect.height,
			"RT",
			PALETTE.rouge,
			sel == 2
		)
		local lsx = lStickRect.x + lStickRect.width * 0.5
		local lsy = lStickRect.y + lStickRect.height * 0.5
		drawThinRing(
			uiInkDraw,
			Vec2(lsx, lsy),
			28,
			sel == 0 and 2.4 or 1.6,
			toColor(PALETTE.cyanCore, sel == 0 and 250 or 210)
		)
		drawThinRing(
			uiInkDraw,
			Vec2(lsx, lsy),
			13,
			1.3,
			toColor(PALETTE.emerald, 195)
		)
		texts:put(
			"xs",
			"L",
			lsx,
			lsy,
			toColor(PALETTE.textBright),
			0.5,
			0.5,
			"Center",
			0,
			0.94,
			0.08
		)
		local rsx = rStickRect.x + rStickRect.width * 0.5
		local rsy = rStickRect.y + rStickRect.height * 0.5
		drawThinRing(
			uiInkDraw,
			Vec2(rsx, rsy),
			22,
			sel == 2 and 2.2 or 1.5,
			toColor(PALETTE.amberCore, sel == 2 and 245 or 200)
		)
		texts:put(
			"xs",
			"R",
			rsx,
			rsy,
			toColor(PALETTE.amberCore),
			0.5,
			0.5,
			"Center",
			0,
			0.92,
			0.08
		)
		drawKeyBox(
			uiDraw,
			uiInkDraw,
			texts,
			yRect.x,
			yRect.y,
			yRect.width,
			yRect.height,
			"Y",
			PALETTE.amberCore,
			sel == 3
		)
		drawKeyBox(
			uiDraw,
			uiInkDraw,
			texts,
			xRect.x,
			xRect.y,
			xRect.width,
			xRect.height,
			"X",
			PALETTE.amber,
			sel == 3
		)
		local ____drawKeyBox_2 = drawKeyBox
		local ____array_1 = __TS__SparseArrayNew(
			uiDraw,
			uiInkDraw,
			texts,
			bRect.x,
			bRect.y,
			bRect.width,
			bRect.height,
			"B",
			isNin and PALETTE.cyan or PALETTE.emerald
		)
		local ____isNin_0
		if isNin then
			____isNin_0 = sel == 4
		else
			____isNin_0 = sel == 5
		end
		__TS__SparseArrayPush(____array_1, ____isNin_0)
		____drawKeyBox_2(__TS__SparseArraySpread(____array_1))
		local ____drawKeyBox_5 = drawKeyBox
		local ____array_4 = __TS__SparseArrayNew(
			uiDraw,
			uiInkDraw,
			texts,
			aRect.x,
			aRect.y,
			aRect.width,
			aRect.height,
			"A",
			isNin and PALETTE.emerald or PALETTE.cyan
		)
		local ____isNin_3
		if isNin then
			____isNin_3 = sel == 5
		else
			____isNin_3 = sel == 4
		end
		__TS__SparseArrayPush(____array_4, ____isNin_3)
		____drawKeyBox_5(__TS__SparseArraySpread(____array_4))
		drawLeaderCallout(
			uiInkDraw,
			texts,
			ltRect.x + ltRect.width * 0.5,
			ltRect.y + ltRect.height,
			ltRect.x + ltRect.width * 0.5,
			ltRect.y + ltRect.height + 34,
			"贴掩体 / 轻步",
			PALETTE.emerald,
			"Center",
			sel == 1
		)
		drawLeaderCallout(
			uiInkDraw,
			texts,
			rtRect.x + rtRect.width * 0.5,
			rtRect.y + rtRect.height,
			rtRect.x + rtRect.width * 0.5,
			rtRect.y + rtRect.height + 34,
			"射击 / 丢瓶",
			PALETTE.rouge,
			"Center",
			sel == 2
		)
		drawLeaderCallout(
			uiInkDraw,
			texts,
			lsx - 28,
			lsy,
			gx - 26,
			lsy,
			"移动 / 轻推慢走",
			PALETTE.cyanCore,
			"Right",
			sel == 0
		)
		drawLeaderCallout(
			uiInkDraw,
			texts,
			rsx,
			rsy - 24,
			rsx,
			gy - 24,
			"右摇杆瞄准",
			PALETTE.amberCore,
			"Center",
			sel == 2
		)
		drawLeaderCallout(
			uiInkDraw,
			texts,
			yRect.x + yRect.width,
			yRect.y + 12,
			gx + gw + 22,
			yRect.y + 20,
			"Y/RB 交互安抚",
			PALETTE.amberCore,
			"Left",
			sel == 3
		)
		if isNin then
			drawLeaderCallout(
				uiInkDraw,
				texts,
				bRect.x + bRect.width,
				bRect.y + 12,
				gx + gw + 22,
				bRect.y + 10,
				"B 翻滚/跳",
				PALETTE.cyan,
				"Left",
				sel == 4
			)
			drawLeaderCallout(
				uiInkDraw,
				texts,
				aRect.x + aRect.width,
				aRect.y + 12,
				gx + gw + 22,
				aRect.y - 6,
				"A 蹲伏/换弹",
				PALETTE.emerald,
				"Left",
				sel == 5
			)
		else
			drawLeaderCallout(
				uiInkDraw,
				texts,
				bRect.x + bRect.width,
				bRect.y + 12,
				gx + gw + 22,
				bRect.y + 10,
				"B 蹲伏/换弹",
				PALETTE.emerald,
				"Left",
				sel == 5
			)
			drawLeaderCallout(
				uiInkDraw,
				texts,
				aRect.x + aRect.width,
				aRect.y + 12,
				gx + gw + 22,
				aRect.y - 6,
				"A 翻滚/跳",
				PALETTE.cyan,
				"Left",
				sel == 4
			)
		end
		texts:put(
			"xs",
			(isNin and "日系布局" or "标准布局") .. " · START 暂歇 · 长按 BACK 重试",
			cx,
			left.y + 22,
			toColor(PALETTE.textDim),
			0.5,
			0.5,
			"Center",
			0.4,
			0.86,
			0.08
		)
	else
		local sx = left.x + 28
		local sy = left.y + 62
		local sw = left.width - 56
		local sh = left.height - 110
		uiDraw:drawRect(
			Rect(sx, sy, sw, sh),
			Color(12, 16, 24, 232)
		)
		uiInkDraw:drawRect(
			Rect(sx, sy, sw, sh),
			Color(0, 0, 0, 0),
			1.2,
			toColor(PALETTE.silkDim, 175)
		)
		local jx = sx + math.max(92, sw * 0.18)
		local jy = sy + math.max(82, sh * 0.34)
		local aimX = sx + sw * 0.52
		local aimY = sy + sh * 0.64
		local bx = sx + sw - math.max(76, sw * 0.13)
		local by = sy + math.max(62, sh * 0.24)
		local joyRect = Rect(jx - 50, jy - 50, 100, 100)
		local aimRect = Rect(aimX - 68, aimY - 36, 136, 72)
		local fireBtnRect = Rect(bx - 30, by - 30, 60, 60)
		local intBtnRect = Rect(bx - 92, by - 6, 48, 48)
		local covBtnRect = Rect(bx - 42, by + 48, 48, 48)
		local jmpBtnRect = Rect(bx - 102, by + 56, 48, 48)
		hotspots[#hotspots + 1] = {rect = joyRect, actionIdx = 0}
		hotspots[#hotspots + 1] = {rect = aimRect, actionIdx = 2}
		hotspots[#hotspots + 1] = {rect = fireBtnRect, actionIdx = 2}
		hotspots[#hotspots + 1] = {rect = intBtnRect, actionIdx = 3}
		hotspots[#hotspots + 1] = {rect = covBtnRect, actionIdx = 1}
		hotspots[#hotspots + 1] = {rect = jmpBtnRect, actionIdx = 4}
		self:applyPage1Hotspots(inp, hotspots, onSound)
		local sel = self.selectedActionIdx
		drawThinRing(
			uiInkDraw,
			Vec2(jx, jy),
			46,
			sel == 0 and 2.4 or 1.6,
			toColor(PALETTE.cyanCore, sel == 0 and 248 or 210)
		)
		drawThinRing(
			uiInkDraw,
			Vec2(jx, jy),
			23,
			1.4,
			toColor(PALETTE.emerald, 195)
		)
		uiInkDraw:drawDot(
			Vec2(jx + 10, jy + 6),
			11,
			toColor(PALETTE.cyanCore, 230)
		)
		drawLeaderCallout(
			uiInkDraw,
			texts,
			jx,
			jy + 48,
			jx,
			jy + 82,
			"内圈轻步 · 外圈奔跑",
			PALETTE.cyanCore,
			"Center",
			sel == 0
		)
		fillRadialGlow(
			uiGlow,
			aimX,
			aimY,
			38,
			26,
			toColor(PALETTE.rouge, sel == 2 and 78 or 48),
			Color(182, 58, 56, 0),
			10
		)
		drawArrowSegment(
			uiInkDraw,
			aimX - 36,
			aimY - 14,
			aimX + 38,
			aimY + 14,
			toColor(PALETTE.amberCore, 235),
			1.8
		)
		texts:put(
			"xs",
			"拖屏瞄准 · 滑入取消圈放弃",
			aimX,
			aimY + 34,
			toColor(sel == 2 and PALETTE.textBright or PALETTE.amberCore),
			0.5,
			0.5,
			"Center",
			0.3,
			0.94,
			0.08
		)
		uiDraw:drawDot(
			Vec2(bx, by),
			28,
			toColor(PALETTE.rougeSoft, sel == 2 and 205 or 150)
		)
		drawThinRing(
			uiInkDraw,
			Vec2(bx, by),
			28,
			sel == 2 and 2.2 or 1.5,
			toColor(PALETTE.rouge, 240)
		)
		texts:put(
			"xs",
			"射/投",
			bx,
			by,
			toColor(PALETTE.sealText),
			0.5,
			0.5,
			"Center",
			0,
			0.96,
			0.08
		)
		uiDraw:drawDot(
			Vec2(bx - 72, by + 18),
			23,
			Color(20, 26, 38, sel == 3 and 240 or 205)
		)
		drawThinRing(
			uiInkDraw,
			Vec2(bx - 72, by + 18),
			23,
			sel == 3 and 2 or 1.4,
			toColor(PALETTE.amberCore, 225)
		)
		texts:put(
			"xs",
			"交互",
			bx - 72,
			by + 18,
			toColor(PALETTE.amberCore),
			0.5,
			0.5,
			"Center",
			0,
			0.94,
			0.08
		)
		uiDraw:drawDot(
			Vec2(bx - 16, by + 76),
			24,
			Color(20, 26, 38, (sel == 1 or sel == 5) and 240 or 205)
		)
		drawThinRing(
			uiInkDraw,
			Vec2(bx - 16, by + 76),
			24,
			(sel == 1 or sel == 5) and 2 or 1.4,
			toColor(PALETTE.emerald, 225)
		)
		texts:put(
			"xs",
			"掩/蹲",
			bx - 16,
			by + 76,
			toColor(PALETTE.emerald),
			0.5,
			0.5,
			"Center",
			0,
			0.94,
			0.08
		)
		uiDraw:drawDot(
			Vec2(bx - 82, by + 84),
			24,
			Color(20, 26, 38, sel == 4 and 240 or 205)
		)
		drawThinRing(
			uiInkDraw,
			Vec2(bx - 82, by + 84),
			24,
			sel == 4 and 2 or 1.4,
			toColor(PALETTE.cyan, 225)
		)
		texts:put(
			"xs",
			"滚/跳",
			bx - 82,
			by + 84,
			toColor(PALETTE.cyanCore),
			0.5,
			0.5,
			"Center",
			0,
			0.94,
			0.08
		)
		texts:put(
			"xs",
			"竖屏自动切为上画面 + 下掌机台 · 推车点一次即锁柄",
			cx,
			left.y + 24,
			toColor(PALETTE.textDim),
			0.5,
			0.5,
			"Center",
			0.3,
			0.88,
			0.08
		)
	end
	self:drawPage1ActionPreview(
		inp,
		uiDraw,
		uiInkDraw,
		uiArt,
		uiGlow,
		texts,
		right,
		mode,
		layout,
		onSound
	)
end
function TutorialBookRenderer.prototype.applyPage1Hotspots(self, inp, hotspots, onSound)
	if not inp.inside then
		return
	end
	local i = 0
	do
		i = 0
		while i < #hotspots do
			if hotspots[i + 1].rect:containsPoint(inp.pointer) then
				local nextIdx = hotspots[i + 1].actionIdx
				if nextIdx ~= self.selectedActionIdx then
					self.selectedActionIdx = nextIdx
					if onSound ~= nil then
						onSound("hover")
					end
				end
				self.actionManual = true
				return
			end
			i = i + 1
		end
	end
end
function TutorialBookRenderer.prototype.drawPage1ActionPreview(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, box, mode, layout, onSound)
	local spec = ACTION_SPECS[self.selectedActionIdx + 1]
	local keyStr = actionKeyTextFor(spec.id, mode, layout)
	local cx = box.x + box.width * 0.5
	local topY = box.y + box.height - 34
	drawFloatingKeyBadge(
		uiInkDraw,
		texts,
		cx,
		topY,
		keyStr,
		spec.accent,
		1
	)
	texts:put(
		"md",
		spec.title,
		cx,
		topY - 34,
		toColor(PALETTE.textBright),
		0.5,
		0.5,
		"Center",
		1.2,
		0.98,
		0.08
	)
	local stagePad = 18
	local stX = box.x + stagePad
	local stY = box.y + 92
	local stW = box.width - stagePad * 2
	local stH = math.max(150, topY - 56 - stY)
	uiDraw:drawRect(
		Rect(stX, stY, stW, stH),
		Color(10, 14, 22, 238)
	)
	uiInkDraw:drawRect(
		Rect(stX, stY, stW, stH),
		Color(0, 0, 0, 0),
		0.9,
		toColor(spec.accent, 140)
	)
	local gY = stY + 26
	uiInkDraw:drawSegment(
		Vec2(stX + 10, gY),
		Vec2(stX + stW - 10, gY),
		1.1,
		toColor(PALETTE.silkDim, 145)
	)
	local t = self.time % 2.4 / 2.4
	local runFrame = math.floor(self.time * 6) % 2
	if spec.id == "move" then
		local walkX = stX + stW * (0.24 + 0.52 * (0.5 - 0.5 * math.cos(t * math.pi * 2)))
		local facing = t < 0.5 and 1 or -1
		local depthShift = t > 0.35 and t < 0.75 and 20 or 0
		local scale = depthShift > 0 and 0.88 or 1
		uiInkDraw:drawSegment(
			Vec2(stX + 18, gY + 22),
			Vec2(stX + stW - 18, gY + 22),
			0.7,
			toColor(PALETTE.cyanDim, 110)
		)
		uiArt:tryPlace(
			"soldier_run",
			"p1_act_move",
			walkX,
			gY + depthShift,
			84 * scale,
			108 * scale,
			{frame = runFrame, facing = facing, layer = 4}
		)
		if depthShift > 0 then
			drawArrowSegment(
				uiInkDraw,
				walkX,
				gY + 6,
				walkX,
				gY + 24,
				toColor(PALETTE.cyanCore, 220),
				1.6
			)
		end
	elseif spec.id == "cover" then
		local covX = cx + 8
		uiArt:tryPlace(
			"cover_stone",
			"p1_act_cov_st",
			covX,
			gY,
			54,
			48,
			{layer = 2}
		)
		uiArt:tryPlace(
			"soldier_cover",
			"p1_act_cov_zs",
			covX - 38,
			gY,
			84,
			104,
			{facing = 1, layer = 4}
		)
		if t > 0.35 and t < 0.75 then
			drawArrowSegment(
				uiInkDraw,
				stX + stW - 14,
				gY + 34,
				covX + 26,
				gY + 34,
				toColor(PALETTE.rouge, 235),
				2
			)
			fillRadialGlow(
				uiGlow,
				covX + 24,
				gY + 34,
				18,
				18,
				toColor(PALETTE.amberCore, 110),
				Color(244, 234, 214, 0),
				8
			)
			uiArt:tryPlace(
				"fe_vfx_hit_spark",
				"p1_act_cov_sp",
				covX + 24,
				gY + 34,
				24,
				24,
				{layer = 5}
			)
		end
		uiInkDraw:drawArc(
			Vec2(covX - 10, gY + 32),
			24,
			-55,
			55,
			2,
			toColor(PALETTE.emerald, 235)
		)
	elseif spec.id == "fire" then
		local sx = stX + stW * 0.3
		local ex = stX + stW * 0.76
		local firing = t > 0.35 and t < 0.72
		local enemyDown = t > 0.52
		uiArt:tryPlace(
			firing and "soldier_fire" or "soldier_idle",
			"p1_act_fire_zs",
			sx,
			gY,
			90,
			108,
			{facing = 1, layer = 4}
		)
		uiArt:tryPlace(
			enemyDown and "enemy_down" or "enemy_aim",
			"p1_act_fire_en",
			ex,
			gY,
			72,
			100,
			{facing = -1, layer = 3, refHeight = 63}
		)
		if firing then
			uiArt:tryPlace(
				"fe_vfx_muzzle",
				"p1_act_fire_mz",
				sx + 54,
				gY + 72,
				24,
				16,
				{layer = 5}
			)
			uiInkDraw:drawSegment(
				Vec2(sx + 58, gY + 72),
				Vec2(ex - 12, gY + (enemyDown and 26 or 68)),
				2,
				toColor(PALETTE.amberCore, 235)
			)
			fillRadialGlow(
				uiGlow,
				sx + 56,
				gY + 72,
				18,
				14,
				toColor(PALETTE.amberCore, 95),
				Color(244, 234, 214, 0),
				8
			)
		end
	elseif spec.id == "interact" then
		local pushPhase = t < 0.5
		if pushPhase then
			local shift = t / 0.5 * 44
			uiArt:tryPlace(
				"prop_cart",
				"p1_act_int_cart",
				stX + stW * 0.44 + shift,
				gY,
				64,
				46,
				{layer = 3}
			)
			uiArt:tryPlace(
				"soldier_push",
				"p1_act_int_zs",
				stX + stW * 0.25 + shift,
				gY,
				84,
				104,
				{frame = runFrame, facing = 1, layer = 4}
			)
		else
			local sub = (t - 0.5) / 0.5
			uiArt:tryPlace(
				"soldier_knock",
				"p1_act_int_kn",
				cx - 28,
				gY,
				82,
				104,
				{
					frame = math.floor(sub * 4) % 2,
					facing = 1,
					layer = 4
				}
			)
			uiArt:tryPlace(
				sub > 0.6 and "child_idle" or "child_fear",
				"p1_act_int_xm",
				cx + 28,
				gY,
				56,
				78,
				{facing = -1, layer = 4}
			)
			if sub > 0.6 then
				drawCheckMark(
					uiInkDraw,
					cx + 28,
					gY + 90,
					7,
					toColor(PALETTE.emerald, 240)
				)
			end
		end
	elseif spec.id == "jump" then
		local dash = t < 0.6 and t / 0.6 or 1
		local px = stX + stW * (0.24 + 0.48 * dash)
		local rolling = t > 0.12 and t < 0.58
		uiArt:tryPlace(
			rolling and "soldier_roll" or "soldier_idle",
			"p1_act_jmp_zs",
			px,
			gY,
			86,
			104,
			{facing = 1, layer = 4}
		)
		if rolling then
			uiInkDraw:drawSegment(
				Vec2(stX + 18, gY + 64),
				Vec2(stX + stW - 18, gY + 64),
				1.6,
				toColor(PALETTE.rouge, 210)
			)
		end
	else
		uiArt:tryPlace(
			"prop_table",
			"p1_act_crc_tb",
			cx,
			gY,
			106,
			62,
			{layer = 2}
		)
		local px = stX + stW * (0.16 + 0.68 * t)
		local under = px > cx - 64 and px < cx + 64
		uiArt:tryPlace(
			under and "child_crouch" or "child_run",
			"p1_act_crc_xm",
			px,
			gY,
			64,
			78,
			{frame = runFrame, facing = 1, layer = 4}
		)
		drawThinRing(
			uiInkDraw,
			Vec2(px, gY + 8),
			under and 15 or 25,
			1.5,
			toColor(PALETTE.emerald, 205)
		)
	end
	texts:put(
		"sm",
		spec.shortNote,
		cx,
		box.y + 62,
		toColor(PALETTE.amberCore),
		0.5,
		0.5,
		"Center",
		0.6,
		0.96,
		0.08
	)
	local dotGap = 24
	local dotStartX = cx - (#ACTION_SPECS - 1) * dotGap * 0.5
	local dotY = box.y + 26
	local di = 0
	do
		di = 0
		while di < #ACTION_SPECS do
			local dx = dotStartX + di * dotGap
			local dBox = Rect(dx - 10, dotY - 10, 20, 20)
			local dHit = inp.inside and dBox:containsPoint(inp.pointer)
			if inp.click and dHit then
				self.selectedActionIdx = di
				self.actionManual = true
				if onSound ~= nil then
					onSound("hover")
				end
			end
			local active = di == self.selectedActionIdx
			local col = ACTION_SPECS[di + 1].accent
			if active then
				uiInkDraw:drawDot(
					Vec2(dx, dotY),
					5.5,
					toColor(col, 245)
				)
			else
				drawThinRing(
					uiInkDraw,
					Vec2(dx, dotY),
					4.2,
					1.4,
					toColor(dHit and PALETTE.textBright or PALETTE.silkDim, 195)
				)
			end
			di = di + 1
		end
	end
end
function TutorialBookRenderer.prototype.drawPage2Basics(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode)
	local gap = 16
	local topH = math.floor(stage.height * 0.64 + 0.5)
	local botH = stage.height - topH - gap
	local topRect = Rect(stage.x, stage.y + botH + gap, stage.width, topH)
	uiDraw:drawRect(
		topRect,
		Color(13, 17, 26, 232)
	)
	drawFiligreeCorners(
		uiInkDraw,
		uiArt,
		"tut_p2_top",
		topRect.x,
		topRect.y,
		topRect.width,
		topRect.height,
		PALETTE.cyanDim,
		0.7,
		24,
		true,
		2
	)
	local depthKey = mode == "kbm" and "W / S" or "左摇杆上下"
	texts:put(
		"md",
		("遇障挡路 · 按 [" .. depthKey) .. "] 往里侧绕过",
		topRect.x + 26,
		topRect.y + topRect.height - 28,
		toColor(PALETTE.textBright),
		0,
		0.5,
		"Left",
		1.2,
		0.98,
		0.08
	)
	local roadBot = topRect.y + 26
	local roadH = math.min(186, topRect.height - 96)
	local roadTop = roadBot + roadH
	local inset = math.min(82, topRect.width * 0.08)
	local rL = topRect.x + 36
	local rR = topRect.x + topRect.width - 36
	uiDraw:drawPolygon(
		{
			Vec2(rL, roadBot),
			Vec2(rR, roadBot),
			Vec2(rR - inset, roadTop),
			Vec2(rL + inset, roadTop)
		},
		Color(22, 26, 36, 220),
		1,
		toColor(PALETTE.silkDim, 120)
	)
	local yMidLine = roadBot + roadH * 0.36
	local yFarLine = roadBot + roadH * 0.68
	uiInkDraw:drawSegment(
		Vec2(rL + inset * 0.36, yMidLine),
		Vec2(rR - inset * 0.36, yMidLine),
		0.85,
		toColor(PALETTE.silkDim, 110)
	)
	uiInkDraw:drawSegment(
		Vec2(rL + inset * 0.68, yFarLine),
		Vec2(rR - inset * 0.68, yFarLine),
		0.85,
		toColor(PALETTE.cyanDim, 130)
	)
	texts:put(
		"xs",
		"里侧",
		rL + inset * 0.82 + 12,
		(yFarLine + roadTop) * 0.5,
		toColor(PALETTE.amberCore),
		0,
		0.5,
		"Left",
		0.4,
		0.94,
		0.08
	)
	texts:put(
		"xs",
		"主路",
		rL + inset * 0.52 + 12,
		(yMidLine + yFarLine) * 0.5,
		toColor(PALETTE.textMid),
		0,
		0.5,
		"Left",
		0.4,
		0.86,
		0.08
	)
	texts:put(
		"xs",
		"外侧",
		rL + inset * 0.18 + 12,
		(roadBot + yMidLine) * 0.5,
		toColor(PALETTE.textDim),
		0,
		0.5,
		"Left",
		0.4,
		0.8,
		0.08
	)
	local laneMidY = (yMidLine + yFarLine) * 0.5 - 6
	local laneFarY = (yFarLine + roadTop) * 0.5 - 4
	local barX = topRect.x + topRect.width * 0.47
	local goalX = topRect.x + topRect.width * 0.74
	uiArt:tryPlace(
		"cover_wood",
		"tut_p2_bar",
		barX,
		laneMidY,
		74,
		56,
		{layer = 4}
	)
	local pulse = 0.72 + 0.28 * math.sin(self.time * 4.2)
	fillRadialGlow(
		uiGlow,
		goalX,
		laneFarY + 26,
		30 * pulse,
		24 * pulse,
		toColor(PALETTE.amberCore, 72),
		Color(244, 234, 214, 0),
		10
	)
	drawThinRing(
		uiInkDraw,
		Vec2(goalX, laneFarY + 4),
		21,
		1.8,
		toColor(PALETTE.amberCore, 220)
	)
	drawDiamond(
		uiInkDraw,
		goalX,
		laneFarY + 42,
		10,
		10,
		Color(14, 18, 26, 225),
		1.4,
		toColor(PALETTE.amberCore, 248)
	)
	drawDiamond(
		uiInkDraw,
		goalX,
		laneFarY + 42,
		4.5,
		4.5,
		toColor(PALETTE.amberCore, 250)
	)
	local startX = topRect.x + topRect.width * 0.22
	local turnX = barX - 96
	uiInkDraw:drawSegment(
		Vec2(startX, laneMidY + 6),
		Vec2(turnX, laneMidY + 6),
		1.2,
		toColor(PALETTE.cyanDim, 130)
	)
	uiInkDraw:drawSegment(
		Vec2(turnX, laneMidY + 6),
		Vec2(turnX + 36, laneFarY + 6),
		1.4,
		toColor(PALETTE.cyan, 185)
	)
	drawArrowSegment(
		uiInkDraw,
		turnX + 36,
		laneFarY + 6,
		goalX - 24,
		laneFarY + 6,
		toColor(PALETTE.cyan, 195),
		1.4
	)
	local p = self.time % 4.2 / 4.2
	local runFrame = math.floor(self.time * 7) % 2
	local zx = startX
	local zy = laneMidY
	local zScale = 1
	local moving = true
	local showUpKey = false
	local reached = false
	if p < 0.24 then
		local k = p / 0.24
		zx = startX + (turnX - startX) * k
		zy = laneMidY
	elseif p < 0.42 then
		local k = (p - 0.24) / 0.18
		zx = turnX + 36 * k
		zy = laneMidY + (laneFarY - laneMidY) * k
		zScale = 1 - 0.14 * k
		showUpKey = true
	elseif p < 0.78 then
		local k = (p - 0.42) / 0.36
		zx = turnX + 36 + (goalX - (turnX + 36)) * k
		zy = laneFarY
		zScale = 0.86
	else
		zx = goalX
		zy = laneFarY
		zScale = 0.86
		moving = false
		reached = true
	end
	local zsLayer = zy > laneMidY + 10 and 3 or 5
	uiArt:tryPlace(
		moving and "soldier_run" or "soldier_idle",
		"tut_p2_hero",
		zx,
		zy,
		86 * zScale,
		108 * zScale,
		{frame = runFrame, facing = 1, layer = zsLayer}
	)
	if showUpKey then
		drawFloatingKeyBadge(
			uiInkDraw,
			texts,
			zx,
			zy + 114 * zScale,
			mode == "kbm" and "按 W 切里侧" or "上推切里侧",
			PALETTE.cyanCore,
			1
		)
	end
	if reached then
		drawVerdictBadge(
			uiDraw,
			uiInkDraw,
			texts,
			goalX - 50,
			laneFarY + 88,
			100,
			26,
			true,
			"绕过抵达"
		)
	end
	local cardGap = 16
	local cardW = (stage.width - cardGap * 2) / 3
	local by = stage.y
	local c1 = Rect(stage.x, by, cardW, botH)
	uiDraw:drawRect(
		c1,
		Color(14, 18, 28, 224)
	)
	uiInkDraw:drawRect(
		c1,
		Color(0, 0, 0, 0),
		0.9,
		toColor(PALETTE.cyanDim, 155)
	)
	local roleFlip = math.floor(self.time / 2.2) % 2 == 0
	uiArt:tryPlace(
		"soldier_idle",
		"tut_p2_zs_mini",
		c1.x + 48,
		c1.y + 24,
		52,
		74,
		{opacity = roleFlip and 1 or 0.45, layer = 4}
	)
	uiArt:tryPlace(
		"child_idle",
		"tut_p2_xm_mini",
		c1.x + 98,
		c1.y + 24,
		42,
		60,
		{opacity = roleFlip and 0.45 or 1, layer = 4}
	)
	local sealX = c1.x + 144
	local sealY = c1.y + botH - 44
	uiDraw:drawRect(
		Rect(sealX, sealY - 13, 26, 26),
		toColor(roleFlip and PALETTE.cyanDim or PALETTE.amberDim, 185)
	)
	uiInkDraw:drawRect(
		Rect(sealX, sealY - 13, 26, 26),
		Color(0, 0, 0, 0),
		1.1,
		toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore, 240)
	)
	texts:put(
		"xs",
		roleFlip and "戍" or "满",
		sealX + 13,
		sealY,
		toColor(PALETTE.textBright),
		0.5,
		0.5,
		"Center",
		0,
		1,
		0.08
	)
	texts:put(
		"sm",
		roleFlip and "当前控周戍" or "当前控小满",
		sealX + 36,
		sealY,
		toColor(roleFlip and PALETTE.cyanCore or PALETTE.amberCore),
		0,
		0.5,
		"Left",
		0.6,
		0.98,
		0.08
	)
	texts:put(
		"xs",
		"顶栏印章标当前主角",
		sealX,
		c1.y + 42,
		toColor(PALETTE.textMid),
		0,
		0.5,
		"Left",
		0.3,
		0.9,
		0.08
	)
	local c2 = Rect(stage.x + cardW + cardGap, by, cardW, botH)
	uiDraw:drawRect(
		c2,
		Color(14, 18, 28, 224)
	)
	uiInkDraw:drawRect(
		c2,
		Color(0, 0, 0, 0),
		0.9,
		toColor(PALETTE.amberDim, 160)
	)
	local m2x = c2.x + 54
	local m2y = c2.y + botH * 0.54
	fillRadialGlow(
		uiGlow,
		m2x,
		m2y,
		24 * pulse,
		24 * pulse,
		toColor(PALETTE.amberCore, 65),
		Color(244, 234, 214, 0),
		10
	)
	drawDiamond(
		uiInkDraw,
		m2x,
		m2y,
		12,
		12,
		Color(14, 18, 26, 225),
		1.4,
		toColor(PALETTE.amberCore, 245)
	)
	drawDiamond(
		uiInkDraw,
		m2x,
		m2y,
		5,
		5,
		toColor(PALETTE.amberCore, 250)
	)
	texts:put(
		"sm",
		"画面内 · 青铜菱标",
		c2.x + 96,
		c2.y + botH - 44,
		toColor(PALETTE.amberCore),
		0,
		0.5,
		"Left",
		0.6,
		0.98,
		0.08
	)
	texts:put(
		"xs",
		"走到发光处即可交互",
		c2.x + 96,
		c2.y + 42,
		toColor(PALETTE.textMid),
		0,
		0.5,
		"Left",
		0.3,
		0.9,
		0.08
	)
	local c3 = Rect(stage.x + (cardW + cardGap) * 2, by, cardW, botH)
	uiDraw:drawRect(
		c3,
		Color(14, 18, 28, 224)
	)
	uiInkDraw:drawRect(
		c3,
		Color(0, 0, 0, 0),
		0.9,
		toColor(PALETTE.cyanDim, 160)
	)
	local m3x = c3.x + 48
	local m3y = c3.y + botH * 0.54
	local nudge = math.sin(self.time * 4.5) * 4
	drawDiamond(
		uiInkDraw,
		m3x - 8,
		m3y,
		11,
		11,
		Color(14, 18, 26, 225),
		1.3,
		toColor(PALETTE.cyanCore, 235)
	)
	drawArrowSegment(
		uiInkDraw,
		m3x + 6,
		m3y,
		m3x + 30 + nudge,
		m3y,
		toColor(PALETTE.cyanCore, 245),
		2
	)
	texts:put(
		"sm",
		"画面外 · 约 12 步",
		c3.x + 96,
		c3.y + botH - 44,
		toColor(PALETTE.cyanCore),
		0,
		0.5,
		"Left",
		0.6,
		0.98,
		0.08
	)
	texts:put(
		"xs",
		"暂歇可随时开关辅助",
		c3.x + 96,
		c3.y + 42,
		toColor(PALETTE.textMid),
		0,
		0.5,
		"Left",
		0.3,
		0.88,
		0.08
	)
end
function TutorialBookRenderer.prototype.drawPage3Combat(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout)
	local target = getActiveTarget()
	local coverKey = target:keyTagFor("cover", mode, layout)
	local fireKey = target:keyTagFor("fire", mode, layout)
	local jumpKey = target:keyTagFor("jump", mode, layout)
	local interKey = target:keyTagFor("interact", mode, layout)
	local gap = 18
	local leftW = math.floor(stage.width * 0.53 + 0.5)
	local rightW = stage.width - leftW - gap
	local left = Rect(stage.x, stage.y, leftW, stage.height)
	local halfH = math.floor((stage.height - gap) * 0.5)
	local rTop = Rect(stage.x + leftW + gap, stage.y + halfH + gap, rightW, stage.height - halfH - gap)
	local rBot = Rect(stage.x + leftW + gap, stage.y, rightW, halfH)
	uiDraw:drawRect(
		left,
		Color(13, 17, 26, 232)
	)
	drawFiligreeCorners(
		uiInkDraw,
		uiArt,
		"tut_p3_l",
		left.x,
		left.y,
		left.width,
		left.height,
		PALETTE.cyanDim,
		0.72,
		22,
		true,
		2
	)
	texts:put(
		"md",
		"红线亮起 · 背靠掩体挡枪",
		left.x + 22,
		left.y + left.height - 26,
		toColor(PALETTE.textBright),
		0,
		0.5,
		"Left",
		1,
		0.98,
		0.08
	)
	local cyc = self.time % 3.4 / 3.4
	local aiming = cyc < 0.48
	local firing = cyc >= 0.48 and cyc < 0.66
	local hitPhase = cyc >= 0.54
	local pad = 20
	local innerW = left.width - pad * 2
	local sceneH = math.floor((left.height - 102) * 0.5)
	local topSceneY = left.y + 46 + sceneH + 12
	local botSceneY = left.y + 46
	uiDraw:drawRect(
		Rect(left.x + pad, topSceneY, innerW, sceneH),
		Color(12, 22, 22, 220)
	)
	uiInkDraw:drawRect(
		Rect(left.x + pad, topSceneY, innerW, sceneH),
		Color(0, 0, 0, 0),
		1,
		toColor(PALETTE.emeraldDim, 180)
	)
	local gTop = topSceneY + 18
	uiInkDraw:drawSegment(
		Vec2(left.x + pad + 10, gTop),
		Vec2(left.x + pad + innerW - 10, gTop),
		1,
		toColor(PALETTE.silkDim, 130)
	)
	local covX1 = left.x + pad + innerW * 0.46
	local enX1 = left.x + pad + innerW * 0.84
	local zsX1 = covX1 - 44
	uiArt:tryPlace(
		"cover_stone",
		"tut_p3_cov1",
		covX1,
		gTop,
		56,
		52,
		{layer = 3}
	)
	uiArt:tryPlace(
		"soldier_cover",
		"tut_p3_zs1",
		zsX1,
		gTop,
		82,
		102,
		{facing = 1, layer = 4}
	)
	uiArt:tryPlace(
		"enemy_aim",
		"tut_p3_en1",
		enX1,
		gTop,
		74,
		98,
		{facing = -1, layer = 3}
	)
	if aiming then
		uiInkDraw:drawSegment(
			Vec2(enX1 - 32, gTop + 70),
			Vec2(covX1 + 26, gTop + 38),
			1.5,
			toColor(PALETTE.rouge, 215)
		)
	elseif firing then
		uiArt:tryPlace(
			"fe_vfx_muzzle",
			"tut_p3_mz1",
			enX1 - 36,
			gTop + 70,
			26,
			18,
			{facing = -1, layer = 5}
		)
		uiInkDraw:drawSegment(
			Vec2(enX1 - 34, gTop + 70),
			Vec2(covX1 + 26, gTop + 38),
			2.4,
			toColor(PALETTE.amberCore, 245)
		)
		uiArt:tryPlace(
			"fe_vfx_hit_spark",
			"tut_p3_sp1",
			covX1 + 24,
			gTop + 38,
			28,
			28,
			{layer = 5}
		)
		fillRadialGlow(
			uiGlow,
			covX1 + 24,
			gTop + 38,
			22,
			22,
			toColor(PALETTE.amberCore, 120),
			Color(244, 234, 214, 0),
			8
		)
	end
	uiInkDraw:drawArc(
		Vec2(covX1 - 12, gTop + 36),
		24,
		-55,
		55,
		2.2,
		toColor(PALETTE.emerald, hitPhase and 250 or 175)
	)
	drawFloatingKeyBadge(
		uiInkDraw,
		texts,
		zsX1,
		gTop + 106,
		coverKey,
		PALETTE.emerald,
		aiming and 1 or 0.4
	)
	drawVerdictBadge(
		uiDraw,
		uiInkDraw,
		texts,
		left.x + pad + 10,
		topSceneY + sceneH - 34,
		118,
		26,
		true,
		"背面挡住",
		hitPhase and 1 or 0.78
	)
	uiDraw:drawRect(
		Rect(left.x + pad, botSceneY, innerW, sceneH),
		Color(24, 14, 18, 220)
	)
	uiInkDraw:drawRect(
		Rect(left.x + pad, botSceneY, innerW, sceneH),
		Color(0, 0, 0, 0),
		1,
		toColor(PALETTE.rougeSoft, 185)
	)
	local gBot = botSceneY + 18
	uiInkDraw:drawSegment(
		Vec2(left.x + pad + 10, gBot),
		Vec2(left.x + pad + innerW - 10, gBot),
		1,
		toColor(PALETTE.silkDim, 130)
	)
	local covX2 = left.x + pad + innerW * 0.34
	local zsX2 = covX2 + 46
	local enX2 = left.x + pad + innerW * 0.84
	uiArt:tryPlace(
		"cover_stone",
		"tut_p3_cov2",
		covX2,
		gBot,
		56,
		52,
		{layer = 3}
	)
	uiArt:tryPlace(
		hitPhase and "soldier_hit" or "soldier_cover",
		"tut_p3_zs2",
		zsX2,
		gBot,
		82,
		102,
		{facing = 1, layer = 4}
	)
	uiArt:tryPlace(
		"enemy_aim",
		"tut_p3_en2",
		enX2,
		gBot,
		74,
		98,
		{facing = -1, layer = 3}
	)
	if aiming then
		uiInkDraw:drawSegment(
			Vec2(enX2 - 32, gBot + 70),
			Vec2(zsX2 + 12, gBot + 60),
			1.6,
			toColor(PALETTE.rouge, 235)
		)
	elseif firing then
		uiArt:tryPlace(
			"fe_vfx_muzzle",
			"tut_p3_mz2",
			enX2 - 36,
			gBot + 70,
			26,
			18,
			{facing = -1, layer = 5}
		)
		uiInkDraw:drawSegment(
			Vec2(enX2 - 34, gBot + 70),
			Vec2(zsX2 + 10, gBot + 60),
			2.6,
			toColor(PALETTE.rouge, 250)
		)
		fillRadialGlow(
			uiGlow,
			zsX2 + 8,
			gBot + 60,
			26,
			26,
			toColor(PALETTE.rouge, 140),
			Color(182, 58, 56, 0),
			8
		)
	end
	drawVerdictBadge(
		uiDraw,
		uiInkDraw,
		texts,
		left.x + pad + 10,
		botSceneY + sceneH - 34,
		118,
		26,
		false,
		"正面挨枪",
		hitPhase and 1 or 0.78
	)
	texts:put(
		"xs",
		("站掩体背面按 [" .. coverKey) .. "] 贴靠",
		left.x + left.width * 0.5,
		left.y + 22,
		toColor(PALETTE.amberCore),
		0.5,
		0.5,
		"Center",
		0.4,
		0.94,
		0.08
	)
	uiDraw:drawRect(
		rTop,
		Color(13, 17, 26, 232)
	)
	drawFiligreeCorners(
		uiInkDraw,
		uiArt,
		"tut_p3_rt",
		rTop.x,
		rTop.y,
		rTop.width,
		rTop.height,
		PALETTE.rougeSoft,
		0.72,
		18,
		true,
		2
	)
	texts:put(
		"sm",
		"翻滚躲红线 · 瞄准反击",
		rTop.x + 20,
		rTop.y + rTop.height - 24,
		toColor(PALETTE.textBright),
		0,
		0.5,
		"Left",
		0.8,
		0.98,
		0.08
	)
	local gRT = rTop.y + 46
	uiInkDraw:drawSegment(
		Vec2(rTop.x + 20, gRT),
		Vec2(rTop.x + rTop.width - 20, gRT),
		1,
		toColor(PALETTE.silkDim, 130)
	)
	local rc = self.time % 3.6 / 3.6
	local rEnX = rTop.x + rTop.width * 0.78
	local rZsX = rTop.x + rTop.width * 0.24
	if rc < 0.26 then
		uiInkDraw:drawSegment(
			Vec2(rEnX - 30, gRT + 70),
			Vec2(rZsX + 12, gRT + 70),
			1.6,
			toColor(PALETTE.rouge, 225)
		)
		uiArt:tryPlace(
			"soldier_idle",
			"tut_p3_rzs",
			rZsX,
			gRT,
			82,
			102,
			{facing = 1, layer = 4}
		)
		uiArt:tryPlace(
			"enemy_aim",
			"tut_p3_ren",
			rEnX,
			gRT,
			74,
			98,
			{facing = -1, layer = 3, refHeight = 63}
		)
		drawFloatingKeyBadge(
			uiInkDraw,
			texts,
			rZsX,
			gRT + 108,
			jumpKey,
			PALETTE.cyan,
			1
		)
	elseif rc < 0.54 then
		local k = (rc - 0.26) / 0.28
		rZsX = rTop.x + rTop.width * (0.24 + 0.18 * k)
		uiInkDraw:drawSegment(
			Vec2(rEnX - 30, gRT + 70),
			Vec2(rTop.x + 26, gRT + 70),
			1.4,
			toColor(PALETTE.rouge, 170)
		)
		uiArt:tryPlace(
			"soldier_roll",
			"tut_p3_rzs",
			rZsX,
			gRT,
			84,
			96,
			{facing = 1, layer = 4}
		)
		uiArt:tryPlace(
			"enemy_aim",
			"tut_p3_ren",
			rEnX,
			gRT,
			74,
			98,
			{facing = -1, layer = 3, refHeight = 63}
		)
	else
		rZsX = rTop.x + rTop.width * 0.42
		local shot = rc < 0.74
		local down = rc > 0.64
		uiArt:tryPlace(
			shot and "soldier_fire" or "soldier_idle",
			"tut_p3_rzs",
			rZsX,
			gRT,
			86,
			102,
			{facing = 1, layer = 4}
		)
		uiArt:tryPlace(
			down and "enemy_down" or "enemy_aim",
			"tut_p3_ren",
			rEnX,
			gRT,
			74,
			98,
			{facing = -1, layer = 3, refHeight = 63}
		)
		if shot then
			uiArt:tryPlace(
				"fe_vfx_muzzle",
				"tut_p3_rmz",
				rZsX + 50,
				gRT + 68,
				24,
				16,
				{layer = 5}
			)
			uiInkDraw:drawSegment(
				Vec2(rZsX + 54, gRT + 68),
				Vec2(rEnX - 12, gRT + (down and 24 or 66)),
				2.2,
				toColor(PALETTE.amberCore, 245)
			)
		end
		drawFloatingKeyBadge(
			uiInkDraw,
			texts,
			rZsX,
			gRT + 108,
			fireKey,
			PALETTE.rouge,
			shot and 1 or 0.4
		)
	end
	texts:put(
		"xs",
		((("[" .. jumpKey) .. "] 翻滚/翻越  ·  [") .. fireKey) .. "] 瞄射",
		rTop.x + rTop.width * 0.5,
		rTop.y + 20,
		toColor(PALETTE.textMid),
		0.5,
		0.5,
		"Center",
		0.4,
		0.92,
		0.08
	)
	uiDraw:drawRect(
		rBot,
		Color(13, 17, 26, 232)
	)
	drawFiligreeCorners(
		uiInkDraw,
		uiArt,
		"tut_p3_rb",
		rBot.x,
		rBot.y,
		rBot.width,
		rBot.height,
		PALETTE.amberDim,
		0.72,
		18,
		true,
		2
	)
	local subGap = 12
	local subW = (rBot.width - 32 - subGap) * 0.5
	local subX1 = rBot.x + 16
	local subX2 = subX1 + subW + subGap
	local gRB = rBot.y + 46
	uiInkDraw:drawSegment(
		Vec2(subX1 + subW + subGap * 0.5, rBot.y + 16),
		Vec2(subX1 + subW + subGap * 0.5, rBot.y + rBot.height - 16),
		0.8,
		toColor(PALETTE.silkDim, 110)
	)
	texts:put(
		"sm",
		"推红布车入窝",
		subX1 + subW * 0.5,
		rBot.y + rBot.height - 22,
		toColor(PALETTE.amberCore),
		0.5,
		0.5,
		"Center",
		0.6,
		0.96,
		0.08
	)
	uiInkDraw:drawSegment(
		Vec2(subX1 + 8, gRB),
		Vec2(subX1 + subW - 8, gRB),
		1,
		toColor(PALETTE.silkDim, 130)
	)
	local pc = self.time % 3.2 / 3.2
	local pushFrac = math.min(1, pc / 0.68)
	local dockX = subX1 + subW * 0.76
	drawThinRing(
		uiInkDraw,
		Vec2(dockX, gRB + 8),
		15,
		1.6,
		toColor(PALETTE.amberCore, 215)
	)
	local cartX = subX1 + subW * 0.44 + (dockX - (subX1 + subW * 0.44)) * pushFrac
	uiArt:tryPlace(
		"prop_cart",
		"tut_p3_cart",
		cartX,
		gRB,
		58,
		42,
		{layer = 3}
	)
	uiArt:tryPlace(
		"soldier_push",
		"tut_p3_pzs",
		cartX - 42,
		gRB,
		76,
		94,
		{
			frame = math.floor(self.time * 6) % 2,
			facing = 1,
			layer = 4
		}
	)
	if pushFrac >= 0.98 then
		drawCheckMark(
			uiInkDraw,
			dockX,
			gRB + 58,
			7,
			toColor(PALETTE.emerald, 245)
		)
	end
	texts:put(
		"xs",
		("握柄 [" .. interKey) .. "] 推入",
		subX1 + subW * 0.5,
		rBot.y + 20,
		toColor(PALETTE.textMid),
		0.5,
		0.5,
		"Center",
		0.3,
		0.9,
		0.08
	)
	texts:put(
		"sm",
		"安抚受惊小满",
		subX2 + subW * 0.5,
		rBot.y + rBot.height - 22,
		toColor(PALETTE.emerald),
		0.5,
		0.5,
		"Center",
		0.6,
		0.96,
		0.08
	)
	uiInkDraw:drawSegment(
		Vec2(subX2 + 8, gRB),
		Vec2(subX2 + subW - 8, gRB),
		1,
		toColor(PALETTE.silkDim, 130)
	)
	local cc = self.time % 3.2 / 3.2
	local calmed = cc > 0.65
	local xmX = subX2 + subW * 0.68
	local czsX = subX2 + subW * 0.32
	uiArt:tryPlace(
		calmed and "child_idle" or "child_fear",
		"tut_p3_cxm",
		xmX,
		gRB,
		52,
		72,
		{facing = -1, layer = 4}
	)
	uiArt:tryPlace(
		calmed and "soldier_idle" or "soldier_knock",
		"tut_p3_czs",
		czsX,
		gRB,
		76,
		94,
		{
			frame = math.floor(self.time * 5) % 2,
			facing = 1,
			layer = 4
		}
	)
	if not calmed then
		local d = 0
		do
			d = 0
			while d < 3 do
				drawDiamond(
					uiInkDraw,
					xmX - 16 + d * 16,
					gRB + 86,
					4.5,
					4.5,
					toColor(PALETTE.rouge, 235)
				)
				d = d + 1
			end
		end
		local tapFlash = math.floor(cc * 10) % 2 == 0 and 1 or 0.3
		drawFloatingKeyBadge(
			uiInkDraw,
			texts,
			czsX + 18,
			gRB + 104,
			interKey .. " x2",
			PALETTE.amberCore,
			tapFlash
		)
	else
		drawCheckMark(
			uiInkDraw,
			xmX,
			gRB + 86,
			7.5,
			toColor(PALETTE.emerald, 245)
		)
	end
	texts:put(
		"xs",
		("走近连按两下 [" .. interKey) .. "]",
		subX2 + subW * 0.5,
		rBot.y + 20,
		toColor(PALETTE.textMid),
		0.5,
		0.5,
		"Center",
		0.3,
		0.9,
		0.08
	)
end
function TutorialBookRenderer.prototype.drawPage4Stealth(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, stage, mode, layout)
	local target = getActiveTarget()
	local crouchKey = target:keyTagFor("crouch", mode, layout)
	local interKey = target:keyTagFor("interact", mode, layout)
	local aimKey = target:keyTagFor("aim", mode, layout)
	local gap = 18
	local halfW = math.floor((stage.width - gap) * 0.5)
	local left = Rect(stage.x, stage.y, halfW, stage.height)
	local right = Rect(stage.x + halfW + gap, stage.y, stage.width - halfW - gap, stage.height)
	uiDraw:drawRect(
		left,
		Color(13, 17, 26, 232)
	)
	drawFiligreeCorners(
		uiInkDraw,
		uiArt,
		"tut_p4_l",
		left.x,
		left.y,
		left.width,
		left.height,
		PALETTE.emeraldDim,
		0.72,
		22,
		true,
		2
	)
	texts:put(
		"md",
		"压低脚步 · 蹲下钻低处",
		left.x + 22,
		left.y + left.height - 26,
		toColor(PALETTE.textBright),
		0,
		0.5,
		"Left",
		1,
		0.98,
		0.08
	)
	local pad = 20
	local innerW = left.width - pad * 2
	local topSubH = math.floor((left.height - 96) * 0.48)
	local topSubY = left.y + left.height - 50 - topSubH
	uiDraw:drawRect(
		Rect(left.x + pad, topSubY, innerW, topSubH),
		Color(11, 15, 22, 224)
	)
	uiInkDraw:drawRect(
		Rect(left.x + pad, topSubY, innerW, topSubH),
		Color(0, 0, 0, 0),
		0.9,
		toColor(PALETTE.emeraldDim, 145)
	)
	local gNoise = topSubY + 56
	local activePose = math.floor(self.time / 1.4) % 3
	local pulse = 0.85 + 0.15 * math.sin(self.time * 6)
	local colW = innerW / 3
	local poses = {{slot = "child_run", r = 34, col = PALETTE.rouge, label = "跑 · 易惊敌"}, {slot = "child_idle", r = 22, col = PALETTE.amber, label = mode == "kbm" and "SHIFT 轻步" or "轻推摇杆"}, {slot = "child_crouch", r = 12, col = PALETTE.emerald, label = crouchKey .. " 蹲走"}}
	local pi = 0
	do
		pi = 0
		while pi < 3 do
			local pSpec = poses[pi + 1]
			local px = left.x + pad + colW * (pi + 0.5)
			local focus = pi == activePose
			local rr = pSpec.r * (focus and pulse or 0.92)
			drawThinRing(
				uiInkDraw,
				Vec2(px, gNoise + 6),
				rr,
				focus and 2 or 1.3,
				toColor(pSpec.col, focus and 245 or 140)
			)
			uiArt:tryPlace(
				pSpec.slot,
				"tut_p4_pose_" .. tostring(pi),
				px,
				gNoise + 4,
				58,
				72,
				{
					frame = math.floor(self.time * 5) % 2,
					facing = 1,
					opacity = focus and 1 or 0.62,
					layer = 4
				}
			)
			texts:put(
				"xs",
				pSpec.label,
				px,
				topSubY + 14,
				toColor(focus and PALETTE.textBright or pSpec.col),
				0.5,
				0.5,
				"Center",
				0.2,
				focus and 0.98 or 0.86,
				0.08
			)
			pi = pi + 1
		end
	end
	local botSubY = left.y + 44
	local botSubH = topSubY - botSubY - 14
	uiDraw:drawRect(
		Rect(left.x + pad, botSubY, innerW, botSubH),
		Color(11, 15, 22, 224)
	)
	uiInkDraw:drawRect(
		Rect(left.x + pad, botSubY, innerW, botSubH),
		Color(0, 0, 0, 0),
		0.9,
		toColor(PALETTE.cyanDim, 145)
	)
	local gDuck = botSubY + 26
	local tableCx = left.x + left.width * 0.5
	uiInkDraw:drawSegment(
		Vec2(left.x + pad + 14, gDuck),
		Vec2(left.x + pad + innerW - 14, gDuck),
		1,
		toColor(PALETTE.silkDim, 130)
	)
	uiArt:tryPlace(
		"prop_table",
		"tut_p4_table",
		tableCx,
		gDuck,
		140,
		74,
		{layer = 2}
	)
	local dc = self.time % 3.6 / 3.6
	local xStart = left.x + pad + 54
	local xEnd = left.x + pad + innerW - 54
	local mx = xStart + (xEnd - xStart) * math.min(1, dc / 0.82)
	local under = mx > tableCx - 86 and mx < tableCx + 86
	uiArt:tryPlace(
		under and "child_crouch" or "child_run",
		"tut_p4_duck_xm",
		mx,
		gDuck,
		66,
		78,
		{
			frame = math.floor(self.time * 7) % 2,
			facing = 1,
			layer = 4
		}
	)
	if under then
		drawFloatingKeyBadge(
			uiInkDraw,
			texts,
			mx,
			gDuck + 88,
			crouchKey,
			PALETTE.emerald,
			1
		)
	elseif dc >= 0.82 then
		drawCheckMark(
			uiInkDraw,
			mx,
			gDuck + 92,
			7.5,
			toColor(PALETTE.emerald, 245)
		)
	end
	texts:put(
		"xs",
		("按 [" .. crouchKey) .. "] 蹲下钻桌底 / 矮洞，避开敌人视线",
		left.x + left.width * 0.5,
		left.y + 20,
		toColor(PALETTE.amberCore),
		0.5,
		0.5,
		"Center",
		0.3,
		0.92,
		0.08
	)
	uiDraw:drawRect(
		right,
		Color(13, 17, 26, 232)
	)
	drawFiligreeCorners(
		uiInkDraw,
		uiArt,
		"tut_p4_r",
		right.x,
		right.y,
		right.width,
		right.height,
		PALETTE.amberDim,
		0.72,
		22,
		true,
		2
	)
	texts:put(
		"md",
		"丢瓶砸铁盆 · 声东击西",
		right.x + 22,
		right.y + right.height - 26,
		toColor(PALETTE.textBright),
		0,
		0.5,
		"Left",
		1,
		0.98,
		0.08
	)
	local rPad = 20
	local rInW = right.width - rPad * 2
	local sceneY = right.y + 114
	local sceneH = right.height - 166
	uiDraw:drawRect(
		Rect(right.x + rPad, sceneY, rInW, sceneH),
		Color(11, 15, 22, 224)
	)
	uiInkDraw:drawRect(
		Rect(right.x + rPad, sceneY, rInW, sceneH),
		Color(0, 0, 0, 0),
		0.9,
		toColor(PALETTE.amberDim, 150)
	)
	local gThrow = sceneY + 38
	uiInkDraw:drawSegment(
		Vec2(right.x + rPad + 12, gThrow),
		Vec2(right.x + rPad + rInW - 12, gThrow),
		1.1,
		toColor(PALETTE.silkDim, 145)
	)
	local xmX = right.x + rPad + rInW * 0.14
	local softX = right.x + rPad + rInW * 0.34
	local brickX = right.x + rPad + rInW * 0.51
	local basinX = right.x + rPad + rInW * 0.68
	local guardHomeX = right.x + rPad + rInW * 0.87
	uiArt:tryPlace(
		"fe_bottle_rack",
		"tut_p4_rack",
		xmX - 28,
		gThrow + 16,
		36,
		32,
		{layer = 2}
	)
	uiArt:tryPlace(
		"fe_ground_soft",
		"tut_p4_soft",
		softX,
		gThrow - 2,
		54,
		14,
		{layer = 2}
	)
	uiArt:tryPlace(
		"fe_ground_brick",
		"tut_p4_brick",
		brickX,
		gThrow - 2,
		54,
		14,
		{layer = 2}
	)
	local tc = self.time % 4.4 / 4.4
	local landed = tc >= 0.46
	uiArt:tryPlace(
		landed and "fe_basin_tilt" or "fe_basin_flat",
		"tut_p4_basin",
		basinX,
		gThrow + 10,
		48,
		28,
		{layer = 3}
	)
	local arcPeak = math.min(130, sceneH - 96)
	local k = 0
	do
		k = 0
		while k < 12 do
			do
				if k % 2 ~= 0 then
					goto __continue177
				end
				local t0 = k / 12
				local t1 = (k + 1) / 12
				local px0 = xmX + 16 + (basinX - (xmX + 16)) * t0
				local py0 = gThrow + 46 + math.sin(t0 * math.pi) * arcPeak
				local px1 = xmX + 16 + (basinX - (xmX + 16)) * t1
				local py1 = gThrow + 46 + math.sin(t1 * math.pi) * arcPeak
				uiInkDraw:drawSegment(
					Vec2(px0, py0),
					Vec2(px1, py1),
					1.4,
					toColor(PALETTE.amberCore, tc < 0.46 and 215 or 80)
				)
			end
			::__continue177::
			k = k + 1
		end
	end
	if tc < 0.24 then
		uiArt:tryPlace(
			"child_aim",
			"tut_p4_txm",
			xmX,
			gThrow,
			64,
			78,
			{facing = 1, layer = 4}
		)
		drawFloatingKeyBadge(
			uiInkDraw,
			texts,
			xmX + 24,
			gThrow + 96,
			aimKey,
			PALETTE.amberCore,
			1
		)
	elseif tc < 0.46 then
		uiArt:tryPlace(
			"child_throw",
			"tut_p4_txm",
			xmX,
			gThrow,
			64,
			78,
			{facing = 1, layer = 4}
		)
		local fly = (tc - 0.24) / 0.22
		local bx = xmX + 16 + (basinX - (xmX + 16)) * fly
		local by = gThrow + 46 + math.sin(fly * math.pi) * arcPeak
		uiArt:tryPlace(
			"prop_bottle",
			"tut_p4_bot",
			bx,
			by,
			18,
			24,
			{angle = fly * 420, layer = 5}
		)
	else
		uiArt:tryPlace(
			"child_crouch",
			"tut_p4_txm",
			xmX + 20 * math.min(1, (tc - 0.46) / 0.35),
			gThrow,
			64,
			78,
			{
				frame = math.floor(self.time * 6) % 2,
				facing = 1,
				layer = 4
			}
		)
		local ringT = math.min(1, (tc - 0.46) / 0.4)
		local r1 = 12 + ringT * 38
		local r2 = 6 + math.max(0, ringT - 0.22) * 34
		local alpha = math.floor(235 * (1 - ringT * 0.72) + 0.5)
		fillRadialGlow(
			uiGlow,
			basinX,
			gThrow + 12,
			34,
			24,
			toColor(
				PALETTE.amberCore,
				math.floor(95 * (1 - ringT * 0.6) + 0.5)
			),
			Color(244, 234, 214, 0),
			10
		)
		drawThinRing(
			uiInkDraw,
			Vec2(basinX, gThrow + 12),
			r1,
			2,
			toColor(PALETTE.amberCore, alpha)
		)
		if ringT > 0.22 then
			drawThinRing(
				uiInkDraw,
				Vec2(basinX, gThrow + 12),
				r2,
				1.6,
				toColor(PALETTE.amber, alpha)
			)
		end
	end
	local gX = guardHomeX
	local gFrame = 0
	local gFacing = -1
	if tc >= 0.52 and tc < 0.66 then
		gFrame = 2
		texts:put(
			"md",
			"?",
			gX,
			gThrow + 104,
			toColor(PALETTE.amberCore),
			0.5,
			0.5,
			"Center",
			0,
			1,
			0.08
		)
	elseif tc >= 0.66 then
		local walk = math.min(1, (tc - 0.66) / 0.28)
		gX = guardHomeX - (guardHomeX - (basinX + 34)) * walk
		gFrame = 1
		texts:put(
			"sm",
			"?",
			gX,
			gThrow + 104,
			toColor(PALETTE.amberCore),
			0.5,
			0.5,
			"Center",
			0,
			0.92,
			0.08
		)
	end
	uiArt:tryPlace(
		"scavenger",
		"tut_p4_scav",
		gX,
		gThrow,
		68,
		92,
		{frame = gFrame, facing = gFacing, layer = 4}
	)
	local legY = right.y + 68
	local legW = (rInW - 16) / 3
	local function drawMatPill(idx, title, accent, best)
		local px = right.x + rPad + idx * (legW + 8)
		uiDraw:drawRect(
			Rect(px, legY, legW, 34),
			best and Color(34, 28, 18, 232) or Color(16, 20, 30, 210)
		)
		uiInkDraw:drawRect(
			Rect(px, legY, legW, 34),
			Color(0, 0, 0, 0),
			best and 1.35 or 0.85,
			toColor(accent, best and 240 or 145)
		)
		texts:put(
			"xs",
			title,
			px + legW * 0.5,
			legY + 17,
			toColor(best and PALETTE.amberCore or accent),
			0.5,
			0.5,
			"Center",
			0.3,
			best and 0.98 or 0.9,
			0.08
		)
	end
	drawMatPill(0, "软土 · 无声", PALETTE.textDim, false)
	drawMatPill(1, "砖地 · 响一声", PALETTE.cyanCore, false)
	drawMatPill(2, "铁盆 · 双响最久", PALETTE.amberCore, true)
	texts:put(
		"xs",
		((("[" .. interKey) .. "] 拾瓶  ·  按住 [") .. aimKey) .. "] 瞄准松手投出",
		right.x + right.width * 0.5,
		right.y + 26,
		toColor(PALETTE.amberCore),
		0.5,
		0.5,
		"Center",
		0.3,
		0.94,
		0.08
	)
end
--- 随用随教轻示范卡「知道了」按钮的舞台 UI 坐标矩形（供绘制与触屏直点热区共用同一几何）。
function ____exports.computeJitTipCloseRect(uiW, uiH, safe, kind)
	local cardW = 316
	local cardH = kind == "reload" and 252 or 220
	local cardX = uiW - cardW - 22 - safe.right
	local cardY = uiH - 76 - safe.top - cardH
	return Rect(cardX + cardW - 74, cardY + cardH - 34, 62, 22)
end
____exports.JitTipCardRenderer = __TS__Class()
local JitTipCardRenderer = ____exports.JitTipCardRenderer
JitTipCardRenderer.name = "JitTipCardRenderer"
function JitTipCardRenderer.prototype.____constructor(self)
	self.activeKind = nil
	self.elapsed = 0
	self.demoIdx = 0
	self.demoManual = false
end
function JitTipCardRenderer.prototype.show(self, kind)
	if self.activeKind == kind then
		return
	end
	self.activeKind = kind
	self.elapsed = 0
	self.demoIdx = 0
	self.demoManual = false
end
function JitTipCardRenderer.prototype.dismiss(self)
	self.activeKind = nil
	self.elapsed = 0
end
function JitTipCardRenderer.prototype.updateAndDraw(self, inp, uiDraw, uiInkDraw, uiArt, uiGlow, texts, uiW, uiH, onSound)
	if self.activeKind == nil then
		return "none"
	end
	self.elapsed = self.elapsed + math.min(
		0.05,
		math.max(0, inp.dt)
	)
	if self.elapsed >= 18 then
		self:dismiss()
		return "dismissed"
	end
	local isReload = self.activeKind == "reload"
	local cardW = 316
	local cardH = isReload and 252 or 220
	local slideT = math.min(1, self.elapsed / 0.24)
	local ease = 1 - (1 - slideT) * (1 - slideT)
	local targetX = uiW - cardW - 22 - inp.safe.right
	local cardX = targetX + (1 - ease) * 72
	local cardY = uiH - 76 - inp.safe.top - cardH
	local cardRect = Rect(cardX, cardY, cardW, cardH)
	local closeBox = ____exports.computeJitTipCloseRect(uiW, uiH, inp.safe, self.activeKind)
	local closeHover = inp.inside and closeBox:containsPoint(inp.pointer)
	if inp.click and closeHover then
		if onSound ~= nil then
			onSound("confirm")
		end
		self:dismiss()
		return "dismissed"
	end
	uiDraw:drawRect(
		cardRect,
		Color(13, 17, 27, 236)
	)
	drawFiligreeCorners(
		uiInkDraw,
		uiArt,
		"jit_tip_frame",
		cardX,
		cardY,
		cardW,
		cardH,
		PALETTE.amberCore,
		0.82,
		18,
		true,
		5
	)
	uiDraw:drawRect(
		closeBox,
		Color(26, 32, 46, closeHover and 240 or 195)
	)
	uiInkDraw:drawRect(
		closeBox,
		Color(0, 0, 0, 0),
		0.9,
		toColor(closeHover and PALETTE.amberCore or PALETTE.silkDim, 220)
	)
	texts:put(
		"xs",
		"知道了",
		closeBox.x + closeBox.width * 0.5,
		closeBox.y + closeBox.height * 0.5,
		toColor(closeHover and PALETTE.amberCore or PALETTE.textBright),
		0.5,
		0.5,
		"Center",
		0.2,
		0.92,
		0.08
	)
	if isReload then
		texts:put(
			"sm",
			"新招 · 慢时换弹",
			cardX + 16,
			cardY + cardH - 23,
			toColor(PALETTE.amberCore),
			0,
			0.5,
			"Left",
			0.8,
			0.98,
			0.08
		)
		drawHairline(
			uiInkDraw,
			uiArt,
			"jit_div",
			cardX + cardW * 0.5,
			cardY + cardH - 42,
			cardW - 28,
			PALETTE.silkDim,
			0.5,
			false,
			2
		)
		local pillW = math.floor((cardW - 40) / 3)
		local pillY = cardY + 42
		local pillBoxes = {}
		local i = 0
		do
			i = 0
			while i < #RELOAD_DEMO_PATHS do
				pillBoxes[#pillBoxes + 1] = Rect(cardX + 14 + i * (pillW + 6), pillY, pillW, 24)
				i = i + 1
			end
		end
		local hitPill = hitRectIndex(pillBoxes, inp.pointer, inp.inside)
		local consumed = false
		if inp.click and hitPill >= 0 then
			self.demoIdx = hitPill
			self.demoManual = true
			consumed = true
			if onSound ~= nil then
				onSound("hover")
			end
		end
		local cycle = 2.6
		if not self.demoManual then
			self.demoIdx = math.floor(self.elapsed / cycle) % #RELOAD_DEMO_PATHS
		end
		local demoProg = self.elapsed % cycle / cycle
		drawReloadGridDemo(
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			cardX + cardW * 0.5,
			cardY + 134,
			36,
			self.demoIdx,
			demoProg,
			"jit_gl"
		)
		do
			i = 0
			while i < #RELOAD_DEMO_PATHS do
				local pb = pillBoxes[i + 1]
				local d = RELOAD_DEMO_PATHS[i + 1]
				local active = i == self.demoIdx
				uiDraw:drawRect(
					pb,
					active and Color(28, 34, 48, 238) or Color(16, 20, 30, 195)
				)
				uiInkDraw:drawRect(
					pb,
					Color(0, 0, 0, 0),
					active and 1.25 or 0.8,
					toColor(d.col, active and 240 or 140)
				)
				texts:put(
					"xs",
					d.shortTag,
					pb.x + pb.width * 0.5,
					pb.y + pb.height * 0.5,
					toColor(active and PALETTE.textBright or d.col),
					0.5,
					0.5,
					"Center",
					0.2,
					0.94,
					0.08
				)
				i = i + 1
			end
		end
		local rKey = reloadKeyTextFor(inp.mode, inp.layout)
		texts:put(
			"xs",
			("按 [" .. rKey) .. "] 开盘 · 左下连到右上",
			cardX + cardW * 0.5,
			cardY + 20,
			toColor(PALETTE.textMid),
			0.5,
			0.5,
			"Center",
			0.3,
			0.92,
			0.08
		)
		if consumed or inp.click and inp.inside and cardRect:containsPoint(inp.pointer) then
			return "consumed"
		end
		return "none"
	end
	texts:put(
		"sm",
		"山腰工台 · 改制火铳",
		cardX + 16,
		cardY + cardH - 23,
		toColor(PALETTE.amberCore),
		0,
		0.5,
		"Left",
		0.8,
		0.98,
		0.08
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"jit_div",
		cardX + cardW * 0.5,
		cardY + cardH - 42,
		cardW - 28,
		PALETTE.silkDim,
		0.5,
		false,
		2
	)
	local row1Y = cardY + cardH - 86
	local row2Y = cardY + cardH - 144
	local function drawRecipeRow(ry, matSlot, wepSlot, label, accent, key)
		uiDraw:drawRect(
			Rect(cardX + 14, ry - 22, cardW - 28, 46),
			Color(18, 22, 32, 220)
		)
		uiInkDraw:drawRect(
			Rect(cardX + 14, ry - 22, cardW - 28, 46),
			Color(0, 0, 0, 0),
			0.9,
			toColor(accent, 155)
		)
		uiArt:tryPlace(
			matSlot,
			key .. "_m",
			cardX + 38,
			ry,
			24,
			30,
			{layer = 4}
		)
		drawArrowSegment(
			uiInkDraw,
			cardX + 58,
			ry,
			cardX + 82,
			ry,
			toColor(accent, 230),
			1.6
		)
		uiArt:tryPlace(
			wepSlot,
			key .. "_w",
			cardX + 124,
			ry,
			64,
			24,
			{layer = 4}
		)
		texts:put(
			"xs",
			label,
			cardX + 168,
			ry,
			toColor(accent),
			0,
			0.5,
			"Left",
			0.3,
			0.96,
			0.08
		)
	end
	drawRecipeRow(
		row1Y,
		"fe_icon_wood_tally",
		"fe_weapon_lantern_gun",
		"引路灯铳 · 强灯纹",
		PALETTE.amberCore,
		"jit_cr_1"
	)
	drawRecipeRow(
		row2Y,
		"fe_icon_bell_tally",
		"fe_weapon_echo_gun",
		"回声铳 · 强铃纹",
		PALETTE.cyanCore,
		"jit_cr_2"
	)
	local interKey = getActiveTarget():keyTagFor("interact", inp.mode, inp.layout)
	texts:put(
		"xs",
		("走近工台按 [" .. interKey) .. "] 改制并当场试射",
		cardX + cardW * 0.5,
		cardY + 24,
		toColor(PALETTE.textMid),
		0.5,
		0.5,
		"Center",
		0.3,
		0.92,
		0.08
	)
	if inp.click and inp.inside and cardRect:containsPoint(inp.pointer) then
		return "consumed"
	end
	return "none"
end
return ____exports
