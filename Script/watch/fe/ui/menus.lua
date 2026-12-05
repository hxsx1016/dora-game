-- [ts]: menus.ts
local ____lualib = require("lualib_bundle")
local __TS__ArrayFindIndex = ____lualib.__TS__ArrayFindIndex
local __TS__Class = ____lualib.__TS__Class
local __TS__New = ____lualib.__TS__New
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign
local __TS__StringSlice = ____lualib.__TS__StringSlice
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt
local ____exports = {}
local ____Dora = require("Dora")
local App = ____Dora.App
local Color = ____Dora.Color
local Rect = ____Dora.Rect
local Vec2 = ____Dora.Vec2
local ____rooms = require("Script.watch.rooms")
local ROOMS = ____rooms.ROOMS
local roomIndexByKey = ____rooms.roomIndexByKey
local ____controls_config = require("Script.watch.controls_config")
local saveControlSettings = ____controls_config.saveControlSettings
local ____tutorial_book = require("Script.watch.fe.ui.tutorial_book")
local TutorialBookRenderer = ____tutorial_book.TutorialBookRenderer
local ____save = require("Script.watch.save")
local formatPlayDuration = ____save.formatPlayDuration
local formatSavedAt = ____save.formatSavedAt
local listSaveSlots = ____save.listSaveSlots
local ____platform = require("Script.watch.platform")
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS
local canQuitApp = ____platform.canQuitApp
local canToggleFullscreen = ____platform.canToggleFullscreen
local getReleaseConfig = ____platform.getReleaseConfig
local ____target = require("Script.watch.target")
local getActiveTarget = ____target.getActiveTarget
local ____dialogues = require("Script.watch.dialogues")
local HISTORY_CARDS = ____dialogues.HISTORY_CARDS
local ____assets = require("Script.watch.fe.assets")
local ASSET_SLOTS = ____assets.ASSET_SLOTS
local ____theme = require("Script.watch.fe.theme")
local PALETTE = ____theme.PALETTE
local drawBlossomDot = ____theme.drawBlossomDot
local drawFiligreeCorners = ____theme.drawFiligreeCorners
local drawHairline = ____theme.drawHairline
local drawLoneSeal = ____theme.drawLoneSeal
local drawMistCurve = ____theme.drawMistCurve
local drawSilkKeycap = ____theme.drawSilkKeycap
local drawSilkRibbon = ____theme.drawSilkRibbon
local drawSilkVeil = ____theme.drawSilkVeil
local fillHGradRect = ____theme.fillHGradRect
local fillRadialGlow = ____theme.fillRadialGlow
local fillVGradRect = ____theme.fillVGradRect
local themeOf = ____theme.themeOf
local toColor = ____theme.toColor
local visualTextWidth = ____theme.visualTextWidth
local TITLE_ITEMS = {
	{id = "start", zh = "开始游戏"},
	{id = "chapters", zh = "选择章节"},
	{id = "controls", zh = "新手教程"},
	{id = "saves", zh = "读取存档"},
	{id = "settings", zh = "游戏设置"},
	{id = "quit", zh = "退出游戏"}
}
local CHAPTER_BLUEPRINTS = {
	{
		key = "city_night",
		zoneIdx = 0,
		track = "common",
		col = 0,
		visualMode = "2d",
		actCodeOverride = "序章",
		titleOverride = "序章 · 周宅夜起",
		shortNameOverride = "周宅夜起",
		lineTagOverride = "共通",
		volumeTagOverride = "共通篇 · 孤城夜行",
		whisperOverride = "周戍交付宁村所铜腰牌与家书，推门步入火光映照的青石院。",
		ruleHint = "无缝长卷起点：从屋内交托一镜走穿西市、官仓直抵北城门，血量全程继承。",
		previewSlotOverride = "bgFar_prologue"
	},
	{
		key = "city_night",
		zoneIdx = 1,
		track = "common",
		col = 2,
		visualMode = "2d",
		actCodeOverride = "城中·一",
		titleOverride = "城中 · 西市街市",
		shortNameOverride = "西市街市",
		lineTagOverride = "共通",
		volumeTagOverride = "共通篇 · 孤城夜行",
		whisperOverride = "酒旗与干货布招在夜风里翻飞，兄妹借摊架穿出西市。",
		ruleHint = "无缝长卷中段：清开商铺街流寇后直通牌楼过道与官仓，无切房黑屏。",
		previewSlotOverride = "bgFar_crossroad_drygoods"
	},
	{
		key = "city_night",
		zoneIdx = 2,
		track = "common",
		col = 4,
		visualMode = "2d",
		actCodeOverride = "城中·二",
		titleOverride = "城中 · 牌楼官仓",
		shortNameOverride = "牌楼官仓",
		lineTagOverride = "共通",
		volumeTagOverride = "共通篇 · 孤城夜行",
		whisperOverride = "断门闩、推红布粮车护住小满，穿过官仓直抵北城门下。",
		ruleHint = "无缝长卷后段：推车破门后无缝步入北城门广场，保持满血可进双人线。",
		previewSlotOverride = "bgFar_granary"
	},
	{
		key = "city_night",
		zoneIdx = 3,
		track = "common",
		col = 6,
		visualMode = "2d",
		isHub = true,
		actCodeOverride = "分叉枢纽",
		titleOverride = "城门 · 四十五秒",
		shortNameOverride = "北城门",
		lineTagOverride = "分叉枢纽",
		volumeTagOverride = "共通终章 · 血量分叉枢纽",
		whisperOverride = "摇起绞盘、死守四十五秒；城门升起之时，生死去路由此分岔。",
		ruleHint = "分叉判定：守满 45 秒结束时满血(≥80%)入双人 2D 线，受伤(<80%)入小满 3D 线。",
		previewSlotOverride = "bgFar_gate"
	},
	{
		key = "north_road",
		zoneIdx = 0,
		track = "soldier",
		col = 0,
		visualMode = "2d",
		actCodeOverride = "双人·一",
		titleOverride = "北道 · 城外入山",
		shortNameOverride = "城外北道",
		lineTagOverride = "双人线",
		volumeTagOverride = "双人同行线 · 北山长道",
		whisperOverride = "回身牵起小满的手出北门，踏上山阶即背起她边护边退。",
		ruleHint = "分支条件：城门满血(≥80%)牵手出城，一镜走穿城外山阶、风灯棚与破晓绝壁。",
		previewSlotOverride = "bgFar_outside"
	},
	{
		key = "north_road",
		zoneIdx = 1,
		track = "soldier",
		col = 2,
		visualMode = "2d",
		actCodeOverride = "双人·二",
		titleOverride = "北道 · 山腰风灯棚",
		shortNameOverride = "山腰风灯棚",
		lineTagOverride = "双人线",
		volumeTagOverride = "双人同行线 · 北山长道",
		whisperOverride = "暂歇风灯棚下，与小满言明去处并在工台改制护身火铳。",
		ruleHint = "分支条件：山腰歇脚互动对话后可在工台改制长铳，章节直达已预置材料。",
		previewSlotOverride = "slide_m02_lantern_gun"
	},
	{
		key = "north_road",
		zoneIdx = 2,
		track = "soldier",
		col = 4,
		visualMode = "2d",
		actCodeOverride = "双人·三",
		titleOverride = "北道 · 破晓绝壁",
		shortNameOverride = "破晓绝壁",
		lineTagOverride = "双人线",
		volumeTagOverride = "双人同行线 · 北山长道",
		whisperOverride = "东天渐白、北塔西窗灯火近在眼前，闯过最后一程山道。",
		ruleHint = "分支条件：城门满血(≥80%)开启，闯过破晓绝壁即可抵达「北塔·团圆」。",
		previewSlotOverride = "bgFar_escort_ridge"
	},
	{
		key = "tower",
		track = "soldier",
		col = 6,
		visualMode = "2d",
		route = "soldier",
		isEnding = true,
		titleOverride = "终章 · 北塔团圆",
		shortNameOverride = "北塔·团圆",
		lineTagOverride = "双人终章",
		volumeTagOverride = "双人同行线 · 终章",
		whisperOverride = "兄妹并肩跨过塔门，两行姓名同落登记簿。",
		ruleHint = "双人线结局（2D 像素）：正式局由此线抵达北塔，即记入「团圆」通关档案。",
		previewSlotOverride = "slide_tower_room_m03_warm"
	},
	{
		key = "outside",
		track = "child",
		col = 0,
		visualMode = "3d",
		lineTagOverride = "小满线",
		volumeTagOverride = "小满独行线 · 独赴北塔",
		ruleHint = "分支条件：城门守点结束血量 < 80%（默认掉血即入），视角切换为真 3D。"
	},
	{
		key = "village",
		track = "child",
		col = 2,
		visualMode = "3d",
		lineTagOverride = "小满线",
		volumeTagOverride = "小满独行线 · 独赴北塔",
		ruleHint = "分支条件：城门受伤(<80%)进入小满 3D 独行线，掷瓶引响潜过夜村。"
	},
	{
		key = "forest",
		track = "child",
		col = 4,
		visualMode = "3d",
		lineTagOverride = "小满线",
		volumeTagOverride = "小满独行线 · 独赴北塔",
		ruleHint = "分支条件：城门受伤(<80%)进入小满 3D 独行线，伏草听风避犬前行。"
	},
	{
		key = "tower",
		track = "child",
		col = 6,
		visualMode = "3d",
		route = "child",
		isEnding = true,
		titleOverride = "终章 · 北塔留灯",
		shortNameOverride = "北塔·留灯",
		lineTagOverride = "小满终章",
		volumeTagOverride = "小满独行线 · 终章",
		whisperOverride = "孤身叩响北塔门，西窗留一盏向西的灯。",
		ruleHint = "小满线结局（真 3D）：正式局由此线抵达北塔，即记入「留灯」通关档案。",
		previewSlotOverride = "slide_tower_room_f03_lit"
	},
	{
		key = "museum",
		track = "extra",
		col = 7,
		visualMode = "2d",
		isMuseum = true,
		titleOverride = "番外 · 博物馆西厅",
		shortNameOverride = "博物馆",
		lineTagOverride = "双通关番外",
		volumeTagOverride = "双结局汇流 · 番外",
		whisperOverride = "玻璃柜静立晨光之中，那枚宁村所铜腰牌仍在等待回响。",
		previewSlotOverride = "bgFar_museum"
	}
}
local CHAPTERS = (function()
	local out = {}
	local i = 0
	do
		i = 0
		while i < #CHAPTER_BLUEPRINTS do
			local bp = CHAPTER_BLUEPRINTS[i + 1]
			local idx = roomIndexByKey(bp.key)
			if idx >= 0 and ROOMS[idx + 1] ~= nil then
				out[#out + 1] = {
					room = ROOMS[idx + 1],
					roomIndex = idx,
					zoneIdx = bp.zoneIdx,
					track = bp.track,
					col = bp.col,
					route = bp.route,
					visualMode = bp.visualMode,
					isHub = bp.isHub,
					isEnding = bp.isEnding,
					isMuseum = bp.isMuseum,
					actCodeOverride = bp.actCodeOverride,
					titleOverride = bp.titleOverride,
					shortNameOverride = bp.shortNameOverride,
					lineTagOverride = bp.lineTagOverride,
					volumeTagOverride = bp.volumeTagOverride,
					whisperOverride = bp.whisperOverride,
					ruleHint = bp.ruleHint,
					previewSlotOverride = bp.previewSlotOverride
				}
			end
			i = i + 1
		end
	end
	return out
end)()
local COMMON_START = 0
local GATE_CHAPTER_IDX = __TS__ArrayFindIndex(
	CHAPTERS,
	function(____, c) return c.isHub == true end
)
local SOLDIER_START = __TS__ArrayFindIndex(
	CHAPTERS,
	function(____, c) return c.track == "soldier" end
)
local SOLDIER_END_IDX = __TS__ArrayFindIndex(
	CHAPTERS,
	function(____, c) return c.track == "soldier" and c.isEnding == true end
)
local CHILD_START = __TS__ArrayFindIndex(
	CHAPTERS,
	function(____, c) return c.track == "child" end
)
local CHILD_END_IDX = __TS__ArrayFindIndex(
	CHAPTERS,
	function(____, c) return c.track == "child" and c.isEnding == true end
)
local MUSEUM_CHAPTER_IDX = __TS__ArrayFindIndex(
	CHAPTERS,
	function(____, c) return c.isMuseum == true end
)
local PAUSE_ITEMS = {
	{id = "resume", zh = "继续游戏"},
	{id = "retry", zh = "重试检查点"},
	{id = "controls", zh = "新手教程"},
	{id = "assist", zh = "游戏辅助：开"},
	{id = "fullscreen", zh = "显示：窗口"},
	{id = "chapters", zh = "选择章节"},
	{id = "title", zh = "返回标题"},
	{id = "quit", zh = "退出游戏"},
	{id = "settings", zh = "操控设置"},
	{id = "ledger", zh = "行军札记"},
	{id = "saves", zh = "存取档案"}
}
local VERTICAL_TITLE = {"向", "西", "守", "望"}
local EPIGRAPH_RIGHT = {
	"城",
	"破",
	"那",
	"天",
	"",
	"他",
	"留",
	"下",
	"断",
	"后"
}
local EPIGRAPH_LEFT = {
	"她",
	"独",
	"自",
	"走",
	"向",
	"北",
	"塔"
}
local function hitIndex(boxes, pointer, inside)
	if not inside then
		return -1
	end
	return __TS__ArrayFindIndex(
		boxes,
		function(____, box) return box:containsPoint(pointer) end
	)
end
local function computeChapterLayout(w, h, safe)
	local extraH = math.max(0, h - 720)
	local marginX = math.max(
		80,
		48 + math.max(safe.left, safe.right)
	)
	local usableW = math.max(640, w - marginX * 2)
	local headerW = math.min(
		174,
		math.max(142, usableW * 0.16)
	)
	local extraColW = math.min(
		112,
		math.max(84, usableW * 0.1)
	)
	local headerX = marginX
	local spineX = headerX + headerW + 14
	local trackX0 = spineX + 46
	local trackX1 = w - marginX - extraColW - 14
	local stepX = (trackX1 - trackX0) / 6
	local museumX = w - marginX - extraColW * 0.36
	local joinX = trackX1 + (museumX - trackX1) * 0.48
	local mapShiftY = extraH * 0.26 + safe.bottom * 0.35
	local row2Y = 132 + mapShiftY
	local row1Y = 216 + mapShiftY
	local row0Y = 302 + mapShiftY
	local conduitY = 260 + mapShiftY
	local museumY = (row1Y + row2Y) * 0.5
	local veilY = row2Y - 46
	local veilH = row0Y + 46 - veilY
	local winX = marginX
	local winY = math.max(veilY + veilH + 16, 362 + extraH * 0.45)
	local topHeadY = h - 54 - safe.top * 0.35
	local maxWinH = math.max(196, topHeadY - 42 - winY)
	local winH = math.min(248, maxWinH)
	local winW = math.min(
		462,
		math.max(336, usableW * 0.415)
	)
	local stations = {}
	local i = 0
	do
		i = 0
		while i < #CHAPTERS do
			local entry = CHAPTERS[i + 1]
			local sx = trackX0
			local sy = row0Y
			local hitW = math.min(118, stepX * 0.9)
			local hitH = 62
			if entry.track == "common" then
				sx = trackX0 + entry.col * stepX
				sy = row0Y
				hitW = math.min(148, stepX * 1.35)
			elseif entry.track == "soldier" then
				sx = trackX0 + entry.col * stepX
				sy = row1Y
				hitW = math.min(148, stepX * 1.35)
			elseif entry.track == "child" then
				sx = trackX0 + entry.col * stepX
				sy = row2Y
				hitW = math.min(148, stepX * 1.35)
			else
				sx = museumX
				sy = museumY
				hitW = math.max(76, extraColW * 0.86)
				hitH = 74
			end
			if entry.track ~= "extra" and entry.col == 6 then
				hitW = math.min(
					hitW,
					math.max(36, (joinX - 3 - sx) * 2)
				)
			elseif entry.track == "extra" then
				hitW = math.min(
					hitW,
					math.max(36, (sx - (joinX + 3)) * 2)
				)
			end
			stations[#stations + 1] = {
				x = sx,
				y = sy,
				box = Rect(sx - hitW * 0.5, sy - hitH * 0.5, hitW, hitH)
			}
			i = i + 1
		end
	end
	return {
		marginX = marginX,
		headerX = headerX,
		headerW = headerW,
		spineX = spineX,
		trackX0 = trackX0,
		trackX1 = trackX1,
		stepX = stepX,
		rowY = {row0Y, row1Y, row2Y},
		conduitY = conduitY,
		joinX = joinX,
		museumX = museumX,
		museumY = museumY,
		veilY = veilY,
		veilH = veilH,
		winX = winX,
		winY = winY,
		winW = winW,
		winH = winH,
		stations = stations
	}
end
local function drawDiamond(draw, cx, cy, r, fill, borderW, borderCol)
	if borderW == nil then
		borderW = 0
	end
	local pts = {
		Vec2(cx, cy + r),
		Vec2(cx + r, cy),
		Vec2(cx, cy - r),
		Vec2(cx - r, cy)
	}
	if borderW > 0 and borderCol ~= nil then
		draw:drawPolygon(pts, fill, borderW, borderCol)
	else
		draw:drawPolygon(pts, fill)
	end
end
local function drawDashedSegment(draw, x0, y0, x1, y1, width, color, dash, gap)
	if dash == nil then
		dash = 6
	end
	if gap == nil then
		gap = 5
	end
	local dx = x1 - x0
	local dy = y1 - y0
	local len = math.sqrt(dx * dx + dy * dy)
	if len < 1 then
		return
	end
	local ux = dx / len
	local uy = dy / len
	local d = 0
	while d < len do
		local ____end = math.min(len, d + dash)
		draw:drawSegment(
			Vec2(x0 + ux * d, y0 + uy * d),
			Vec2(x0 + ux * ____end, y0 + uy * ____end),
			width,
			color
		)
		d = d + (dash + gap)
	end
end
local function drawChevron(draw, cx, cy, size, dirX, dirY, width, color)
	local px = -dirY
	local py = dirX
	local tip = Vec2(cx + dirX * size * 0.55, cy + dirY * size * 0.55)
	local wingA = Vec2(cx - dirX * size * 0.45 + px * size * 0.55, cy - dirY * size * 0.45 + py * size * 0.55)
	local wingB = Vec2(cx - dirX * size * 0.45 - px * size * 0.55, cy - dirY * size * 0.45 - py * size * 0.55)
	draw:drawSegment(wingA, tip, width, color)
	draw:drawSegment(wingB, tip, width, color)
end
local function nearestOnTrack(track, col)
	local best = -1
	local bestDist = 999
	local i = 0
	do
		i = 0
		while i < #CHAPTERS do
			do
				local c = CHAPTERS[i + 1]
				if c.track ~= track then
					goto __continue33
				end
				local dist = math.abs(c.col - col)
				if dist < bestDist then
					bestDist = dist
					best = i
				end
			end
			::__continue33::
			i = i + 1
		end
	end
	return best
end
____exports.MenuRenderer = __TS__Class()
local MenuRenderer = ____exports.MenuRenderer
MenuRenderer.name = "MenuRenderer"
function MenuRenderer.prototype.____constructor(self)
	self.selected = 0
	self.chapterSelected = 0
	self.gatePreviewPreset = "full"
	self.pauseSelected = 0
	self.settingsSelected = 0
	self.saveSelected = 0
	self.saveActionSelected = 0
	self.epilogueSelected = 0
	self.epilogueEnding = "lamp"
	self.epilogueBothCleared = false
	self.historyCardIndex = 0
	self.historyFromEpilogue = false
	self.touchPressActive = false
	self.touchStartX = 0
	self.touchStartY = 0
	self.touchMovedDist = 0
	self.hasSession = false
	self.sessionLabel = ""
	self.sessionRoomKey = ""
	self.sessionRoute = ""
	self.archiveChildCleared = false
	self.archiveSoldierCleared = false
	self.archiveMuseumSeen = false
	self.saveSlots = {}
	self.tutorialBook = __TS__New(TutorialBookRenderer)
	self.controlsTab = "kbm"
	self.chaptersFromPause = false
	self.lastEndingSelected = SOLDIER_END_IDX >= 0 and SOLDIER_END_IDX or 0
	self.chapterMuseumConfirm = false
	self.chapterMuseumConfirmSel = 1
	self.pauseShowControls = false
	self.pauseShowSettings = false
	self.pauseShowSaves = false
	self.unsavedExitSel = 1
	self.titleConfirmNewGame = false
	self.titleConfirmSel = 1
	self.titleTutorialPrompt = false
	self.titleTutorialSel = 0
	self.saveConfirmKind = ""
	self.saveConfirmSlot = 1
	self.saveConfirmSel = 1
	self.controlsTabManual = false
	self.queuedKeys = {}
	self.queuedBack = false
	self.queuedSkip = false
	self.queuedPrevTab = false
	self.queuedNextTab = false
	self.splashTime = 0
	self.splashGuardT = 0
	self.time = 0
end
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey)
	self.sessionRoomKey = roomKey
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or ""
end
function MenuRenderer.prototype.setArchiveState(self, archive)
	self.archiveChildCleared = archive.childCleared == true
	self.archiveSoldierCleared = archive.soldierCleared == true
	self.archiveMuseumSeen = archive.museumSeen == true
end
function MenuRenderer.prototype.getChapterCount(self)
	return #CHAPTERS
end
function MenuRenderer.prototype.getChapterStationBox(self, index, w, h, safe)
	if safe == nil then
		safe = ZERO_SAFE_INSETS
	end
	if index < 0 or index >= #CHAPTERS then
		return nil
	end
	local ____opt_0 = computeChapterLayout(w, h, safe).stations[index + 1]
	return ____opt_0 and ____opt_0.box
end
function MenuRenderer.prototype.emitSound(self, kind)
	if self.onUiSound ~= nil then
		self:onUiSound(kind)
	end
end
function MenuRenderer.prototype.resetSplash(self)
	self.splashTime = 0
	self.splashGuardT = 0
	self.queuedSkip = false
	self:resetInput()
end
function MenuRenderer.prototype.focusQuit(self, screen)
	if screen == "title" then
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter(
			TITLE_ITEMS,
			function(____, it) return it.id ~= "quit" end
		)
		local items = self.hasSession and ({
			{id = "continue", zh = "继续游戏"},
			table.unpack(baseItems)
		}) or baseItems
		local qIdx = __TS__ArrayFindIndex(
			items,
			function(____, it) return it.id == "quit" end
		)
		if qIdx >= 0 then
			self.selected = qIdx
		end
		self.titleConfirmNewGame = false
	elseif screen == "play" then
		self.unsavedExit = nil
		self.pauseShowControls = false
		self.pauseShowSettings = false
		self.pauseShowSaves = false
		self.saveConfirmKind = ""
		local allowFs = canToggleFullscreen()
		local allowQuit = canQuitApp()
		local pauseItems = __TS__ArrayFilter(
			PAUSE_ITEMS,
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end
		)
		local qIdx = __TS__ArrayFindIndex(
			pauseItems,
			function(____, item) return item.id == "quit" end
		)
		if qIdx >= 0 then
			self.pauseSelected = qIdx
		end
	end
	self:resetInput()
end
function MenuRenderer.prototype.isShowingPauseControls(self)
	return self.pauseShowControls
end
function MenuRenderer.prototype.isShowingPauseSettings(self)
	return self.pauseShowSettings
end
function MenuRenderer.prototype.isShowingPauseSaves(self)
	return self.pauseShowSaves
end
function MenuRenderer.prototype.isShowingTitleConfirm(self)
	return self.titleConfirmNewGame
end
function MenuRenderer.prototype.isShowingTitleTutorialPrompt(self)
	return self.titleTutorialPrompt
end
function MenuRenderer.prototype.isShowingChapterMuseumConfirm(self)
	return self.chapterMuseumConfirm
end
function MenuRenderer.prototype.refreshSaveSlots(self)
	self.saveSlots = listSaveSlots()
	local auto = self.saveSlots[1]
	self.hasSession = auto.exists
	self.sessionRoute = auto.exists and auto.route or ""
	self:setSessionRoomKey(auto.exists and auto.roomKey or "")
end
function MenuRenderer.prototype.openSaves(self, fromPause)
	if fromPause == nil then
		fromPause = false
	end
	self:refreshSaveSlots()
	self.saveSelected = fromPause and 1 or 0
	self.saveActionSelected = 0
	self.saveConfirmKind = ""
	self.saveConfirmSel = 1
	self.pauseShowControls = false
	self.pauseShowSettings = false
	self.pauseShowSaves = fromPause
	self:resetInput()
end
function MenuRenderer.prototype.openSettings(self)
	self.settingsSelected = 0
	self.titleConfirmNewGame = false
	self:resetInput()
end
function MenuRenderer.prototype.openPauseSettings(self)
	self.pauseShowControls = false
	self.pauseShowSaves = false
	self.pauseShowSettings = true
	self.settingsSelected = 0
	self:resetInput()
end
function MenuRenderer.prototype.isChoosingChapterFromPause(self)
	return self.chaptersFromPause
end
function MenuRenderer.prototype.openChapters(self, roomIndex, route, zoneIdx)
	if route == nil then
		route = ""
	end
	self.unsavedExit = nil
	self.chaptersFromPause = roomIndex ~= nil
	self.chapterMuseumConfirm = false
	self.chapterMuseumConfirmSel = 1
	local targetKey = roomIndex ~= nil and ROOMS[roomIndex + 1] ~= nil and ROOMS[roomIndex + 1].key or ""
	local desiredRoute = route ~= "" and route or (targetKey == "tower" and "child" or "")
	local found = __TS__ArrayFindIndex(
		CHAPTERS,
		function(____, chapter) return chapter.roomIndex == roomIndex and (zoneIdx == nil or chapter.zoneIdx == nil or chapter.zoneIdx == zoneIdx) and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end
	)
	if found < 0 and roomIndex ~= nil then
		found = __TS__ArrayFindIndex(
			CHAPTERS,
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end
		)
	end
	self.chapterSelected = math.max(0, found)
	local ____opt_2 = CHAPTERS[self.chapterSelected + 1]
	if ____opt_2 and ____opt_2.isEnding then
		self.lastEndingSelected = self.chapterSelected
	end
	self.pauseShowControls = false
	self.pauseShowSettings = false
	self.pauseShowSaves = false
	self.titleConfirmNewGame = false
	self:resetInput()
end
function MenuRenderer.prototype.confirmUnsavedExit(self, action)
	self.unsavedExit = action
	self.unsavedExitSel = 1
	self.chapterMuseumConfirm = false
	self.chapterMuseumConfirmSel = 1
	self:resetInput()
end
function MenuRenderer.prototype.openPause(self)
	self.unsavedExit = nil
	self.chapterMuseumConfirm = false
	self.chapterMuseumConfirmSel = 1
	self.pauseSelected = 0
	self.pauseShowControls = false
	self.pauseShowSettings = false
	self.pauseShowSaves = false
	self.saveConfirmKind = ""
	self:resetInput()
end
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared)
	if ending == nil then
		ending = "lamp"
	end
	if bothCleared == nil then
		bothCleared = false
	end
	self.epilogueEnding = ending
	self.epilogueBothCleared = bothCleared
	self.epilogueSelected = 0
	self:resetInput()
end
function MenuRenderer.prototype.openHistory(self, fromEpilogue)
	if fromEpilogue == nil then
		fromEpilogue = true
	end
	self.historyFromEpilogue = fromEpilogue
	self.historyCardIndex = 0
	self:resetInput()
end
function MenuRenderer.prototype.triggerBack(self)
	self.queuedBack = true
end
function MenuRenderer.prototype.resetInput(self)
	self.queuedKeys = {}
	self.queuedBack = false
	self.queuedSkip = false
	self.queuedPrevTab = false
	self.queuedNextTab = false
	self.controlsTabManual = false
	self.touchPressActive = false
	self.touchMovedDist = 0
end
function MenuRenderer.prototype.onKeyEvent(self, key)
	self.queuedSkip = true
	if key == "Up" or key == "W" then
		self.queuedKeys.up = true
	elseif key == "Down" or key == "S" then
		self.queuedKeys.down = true
	elseif key == "Left" or key == "A" then
		self.queuedKeys.left = true
	elseif key == "Right" or key == "D" then
		self.queuedKeys.right = true
	elseif key == "Return" or key == "Space" then
		self.queuedKeys.confirm = true
	elseif key == "Escape" then
		self.queuedBack = true
	elseif key == "Q" or key == "Tab" then
		self.queuedPrevTab = true
	elseif key == "E" then
		self.queuedNextTab = true
	end
end
function MenuRenderer.prototype.readFrame(self, input, scale, safe)
	local queued = self.queuedKeys
	local guarded = self.splashGuardT > 0
	local touchMode = input:isTouchMode()
	local useUiPtr = input.uiInside or input.uiPressed or input.uiReleased
	local rawX = useUiPtr and input.uiX or input.mx
	local rawY = useUiPtr and input.uiY or input.my
	local rawDx = useUiPtr and input.uiDx or input.mdx
	local rawDy = useUiPtr and input.uiDy or input.mdy
	local ____useUiPtr_4
	if useUiPtr then
		____useUiPtr_4 = input.uiInside
	else
		____useUiPtr_4 = input.inside
	end
	local inside = ____useUiPtr_4
	local ptrX = rawX / scale
	local ptrY = rawY / scale
	local click = false
	local swipeLeft = false
	local swipeRight = false
	if touchMode and useUiPtr then
		if input.uiPressed then
			self.touchPressActive = true
			self.touchStartX = ptrX
			self.touchStartY = ptrY
			self.touchMovedDist = 0
		end
		if input.uiHeld and self.touchPressActive then
			local d = math.sqrt((ptrX - self.touchStartX) * (ptrX - self.touchStartX) + (ptrY - self.touchStartY) * (ptrY - self.touchStartY))
			if d > self.touchMovedDist then
				self.touchMovedDist = d
			end
		end
		if input.uiReleased then
			local sdx = ptrX - self.touchStartX
			local sdy = ptrY - self.touchStartY
			if self.touchPressActive and math.abs(sdx) >= 56 and math.abs(sdx) > math.abs(sdy) * 1.4 then
				swipeLeft = sdx < 0
				swipeRight = sdx > 0
			elseif not self.touchPressActive or self.touchMovedDist <= 26 then
				click = input.uiInside
			end
			self.touchPressActive = false
			self.touchMovedDist = 0
		end
	else
		local ____useUiPtr_5
		if useUiPtr then
			____useUiPtr_5 = input.uiInside and input.uiPressed
		else
			____useUiPtr_5 = input.inside and input.fire.pressed
		end
		click = ____useUiPtr_5
	end
	local frame = {
		keys = {
			up = queued.up == true or input.navUp,
			down = queued.down == true or input.navDown,
			left = queued.left == true or input.navLeft,
			right = queued.right == true or input.navRight,
			confirm = not guarded and (queued.confirm == true or input.navConfirm)
		},
		back = self.queuedBack or input.pause.pressed or input.navBack,
		prevTab = self.queuedPrevTab or input.navPrevTab,
		nextTab = self.queuedNextTab or input.navNextTab,
		skipInput = self.queuedSkip or input.splashSkipPressed,
		pointer = Vec2(ptrX, ptrY),
		inside = inside,
		click = not guarded and click,
		rightClick = not guarded and input.uiRightPressed,
		wheelY = input.uiWheelY,
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale,
		touchHeld = touchMode and input.uiHeld and inside,
		swipeLeft = not guarded and swipeLeft,
		swipeRight = not guarded and swipeRight,
		mode = input.inputMode,
		layout = input.gamepadLayout,
		safe = safe
	}
	self.queuedKeys = {}
	self.queuedBack = false
	self.queuedSkip = false
	self.queuedPrevTab = false
	self.queuedNextTab = false
	return frame
end
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel)
	if allowWheel == nil then
		allowWheel = true
	end
	local hit = hitIndex(boxes, frame.pointer, frame.inside)
	if (frame.click or frame.touchHeld) and hit >= 0 then
		return hit
	end
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then
		return (selected + #boxes - 1) % #boxes
	end
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then
		return (selected + 1) % #boxes
	end
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected
end
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi)
	if safeUi == nil then
		safeUi = ZERO_SAFE_INSETS
	end
	self.time = self.time + dt
	if self.splashGuardT > 0 then
		self.splashGuardT = math.max(
			0,
			self.splashGuardT - math.min(
				0.05,
				math.max(0, dt)
			)
		)
	end
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15
	if screen ~= "splash" or splashDissolving then
		local artW = math.max(w, h * 16 / 9)
		local artH = artW * 9 / 16
		if not backdropArt:tryPlace(
			"title_backdrop",
			"menu_landscape",
			w * 0.5,
			(h - artH) * 0.5,
			artW,
			artH
		) then
			stage:drawMenuBackdrop(
				bgDraw,
				bgGlow,
				w,
				h,
				self.time
			)
		end
	end
	local frame = self:readFrame(input, uiScale, safeUi)
	w = w / uiScale
	h = h / uiScale
	if screen == "splash" then
		return self:drawSplash(
			dt,
			frame,
			uiDraw,
			uiArt,
			texts,
			w,
			h
		)
	end
	if screen == "title" then
		return self:drawTitle(
			frame,
			input,
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			w,
			h
		)
	end
	if screen == "chapters" then
		if self.unsavedExit ~= nil then
			return self:drawUnsavedExit(
				self.unsavedExit,
				frame,
				uiDraw,
				uiInkDraw,
				uiArt,
				texts,
				w,
				h
			)
		end
		return self:drawChapters(
			frame,
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			w,
			h
		)
	end
	if screen == "saves" then
		return self:drawSavesPanel(
			frame,
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			w,
			h,
			false,
			false
		)
	end
	if screen == "settings" then
		if self:drawPauseSettings(
			frame,
			input,
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			w,
			h
		) then
			return {type = "backTitle"}
		end
		return {type = "none"}
	end
	if screen == "epilogue" then
		return self:drawEpilogue(
			frame,
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			w,
			h
		)
	end
	if screen == "history" then
		return self:drawHistory(
			frame,
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			w,
			h
		)
	end
	return self:drawControls(
		dt,
		frame,
		uiDraw,
		uiInkDraw,
		uiArt,
		uiGlow,
		texts,
		w,
		h,
		"返回标题",
		true
	)
end
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h)
	local safeDt = math.min(
		0.1,
		math.max(0, dt)
	)
	self.splashTime = self.splashTime + safeDt
	local t = self.splashTime
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back)
	if wantSkip or t >= 4.65 then
		self.splashTime = 0
		if wantSkip then
			self.splashGuardT = 0.18
		end
		return {type = "splashDone"}
	end
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1
	local bgR = t < 2.2 and 13 or 11
	local bgG = t < 2.2 and 16 or 13
	local bgB = t < 2.2 and 24 or 19
	uiDraw:drawRect(
		Rect(0, 0, w, h),
		Color(
			bgR,
			bgG,
			bgB,
			math.floor(255 * fadeOutCurtain + 0.5)
		)
	)
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT)
		if localT <= 0 or localT >= endT then
			return 0
		end
		if localT < fadeIn then
			local u = localT / fadeIn
			return u * u * (3 - 2 * u)
		end
		if localT <= holdEnd then
			return 1
		end
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd)
		return 1 - u * u * (3 - 2 * u)
	end
	if t < 2.2 then
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2)
		local scaleBreath = 0.985 + 0.03 * (t / 2.2)
		local logoH = math.min(384, h * 0.54) * scaleBreath
		if not uiArt:tryPlace(
			"brand_team_logo",
			"splash_team_logo",
			w * 0.5,
			h * 0.54,
			logoH * 2,
			logoH,
			{opacity = alpha, layer = 2}
		) then
			texts:put(
				"banner",
				"OUTSIDER",
				w * 0.5,
				h * 0.52,
				toColor(PALETTE.textBright),
				0.5,
				0.5,
				"Center",
				6,
				alpha,
				0
			)
		end
		texts:put(
			"xs",
			"Powered by Dora SSR",
			w * 0.5,
			58 + frame.safe.bottom * 0.4,
			toColor(PALETTE.textDim),
			0.5,
			0.5,
			"Center",
			1.8,
			alpha * 0.62,
			0
		)
	elseif t < 4.25 then
		local localT = t - 2.2
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05)
		local sway = math.sin(localT * 1.1) * 8
		drawMistCurve(
			uiArt,
			"splash_game_mist",
			w * 0.5 + sway,
			h * 0.46,
			560,
			110,
			PALETTE.jadeMist,
			0.16 * alpha,
			1
		)
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05)
		local logoH = math.min(310, h * 0.44) * scaleBreath
		if not uiArt:tryPlace(
			"brand_game_logo_h",
			"splash_game_logo",
			w * 0.5,
			h * 0.52,
			logoH * 2.4,
			logoH,
			{opacity = alpha, layer = 2}
		) then
			texts:put(
				"title",
				"向西守望",
				w * 0.5,
				h * 0.52,
				toColor(PALETTE.textBright),
				0.5,
				0.5,
				"Center",
				8,
				alpha,
				0
			)
		end
	end
	if t >= 0.35 and t < 4.15 then
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout)
		texts:put(
			"xs",
			skipText,
			w - 48 - frame.safe.right * 0.6,
			36 + frame.safe.bottom * 0.4,
			toColor(PALETTE.textDim),
			1,
			0.5,
			"Right",
			1.4,
			hintA,
			0
		)
	end
	return {type = "none"}
end
function MenuRenderer.prototype.drawTitle(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h)
	fillHGradRect(
		uiDraw,
		0,
		0,
		w * 0.22 + frame.safe.left * 0.5,
		h,
		Color(9, 11, 18, 192),
		Color(9, 11, 18, 116)
	)
	fillHGradRect(
		uiDraw,
		w * 0.22 + frame.safe.left * 0.5,
		0,
		w * 0.28,
		h,
		Color(9, 11, 18, 116),
		Color(9, 11, 18, 0)
	)
	fillVGradRect(
		uiDraw,
		0,
		0,
		w,
		78,
		Color(8, 10, 16, 138),
		Color(8, 10, 16, 0)
	)
	local extraH = math.max(0, h - 720)
	local titleX = 148 + frame.safe.left * 0.6
	local topY = h - 104 - frame.safe.top * 0.4
	local charStep = 66
	local sway = math.sin(self.time * 0.7) * 5
	drawMistCurve(
		uiArt,
		"title_mist_wisp",
		titleX + 86 + sway,
		topY - 122,
		340,
		82,
		PALETTE.jadeMist,
		0.2,
		-1
	)
	uiArt:tryPlace(
		"ink_petal_mist",
		"title_petals",
		titleX + 12,
		topY - 102,
		230,
		210,
		{
			color = toColor(PALETTE.inkMist),
			opacity = 0.4,
			layer = -1
		}
	)
	local placedBrandTitle = uiArt:tryPlace(
		"brand_game_logo_v",
		"title_brand_v",
		titleX + 22,
		topY - 106,
		240,
		304,
		{opacity = 0.98, layer = 3}
	)
	if not placedBrandTitle then
		uiArt:tryPlace(
			"ink_vstream",
			"title_vstream",
			titleX - 48,
			topY - 100,
			34,
			290,
			{
				color = toColor(PALETTE.silkDim),
				opacity = 0.48,
				layer = 1
			}
		)
		local c = 0
		do
			c = 0
			while c < #VERTICAL_TITLE do
				texts:put(
					"title",
					VERTICAL_TITLE[c + 1],
					titleX,
					topY - c * charStep,
					toColor(PALETTE.textBright),
					0.5,
					0.5,
					"Center",
					0,
					0.98,
					0.1,
					Color(8, 10, 16, 210)
				)
				c = c + 1
			end
		end
		drawLoneSeal(
			uiInkDraw,
			uiArt,
			texts,
			"title_lone_seal",
			titleX + 46,
			topY - 3 * charStep + 8,
			26,
			52,
			"守",
			"望",
			PALETTE.sealRed,
			PALETTE.sealText,
			0.94,
			4
		)
	end
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102
	local poemStep = 22
	local p = 0
	do
		p = 0
		while p < #EPIGRAPH_RIGHT do
			local ch = EPIGRAPH_RIGHT[p + 1]
			if ch ~= "" then
				texts:put(
					"xs",
					ch,
					colRightX,
					topY - 22 - p * poemStep,
					toColor(PALETTE.textMid),
					0.5,
					0.5,
					"Center",
					0,
					0.86,
					0.08
				)
			end
			p = p + 1
		end
	end
	do
		p = 0
		while p < #EPIGRAPH_LEFT do
			texts:put(
				"xs",
				EPIGRAPH_LEFT[p + 1],
				colLeftX,
				topY - 68 - p * poemStep,
				toColor(PALETTE.amberCore),
				0.5,
				0.5,
				"Center",
				0,
				0.9,
				0.08
			)
			p = p + 1
		end
	end
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter(
		TITLE_ITEMS,
		function(____, it) return it.id ~= "quit" end
	)
	local items = self.hasSession and ({
		{id = "continue", zh = "继续游戏"},
		table.unpack(baseItems)
	}) or baseItems
	if self.selected >= #items then
		self.selected = 0
	end
	local denseTitle = #items >= 6
	local veryDenseTitle = #items >= 7
	local menuX = 112 + frame.safe.left * 0.6
	local btnW = 280
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40))
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8)
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35
	local boxes = {}
	local i = 0
	do
		i = 0
		while i < #items do
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH)
			i = i + 1
		end
	end
	if not self.titleConfirmNewGame then
		local prevTitleSel = self.selected
		self.selected = self:verticalSelection(self.selected, boxes, frame)
		if self.selected ~= prevTitleSel then
			self:emitSound("hover")
		end
	end
	do
		i = 0
		while i < #items do
			local by = boxes[i + 1].y
			local active = not self.titleConfirmNewGame and self.selected == i
			local cy = by + btnH * 0.5
			local shiftX = active and 10 or 0
			if active then
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2)
				drawSilkRibbon(
					uiDraw,
					uiArt,
					"title_rib_red_" .. tostring(i),
					menuX + 124,
					cy,
					290,
					btnH,
					PALETTE.rougeSoft,
					0.52 * breathe,
					0
				)
				drawHairline(
					uiInkDraw,
					uiArt,
					"title_rib_line_" .. tostring(i),
					menuX + 114,
					by + 4,
					230,
					PALETTE.silkLine,
					0.42 * breathe,
					false,
					2
				)
				drawBlossomDot(
					uiInkDraw,
					uiArt,
					"title_dot_" .. tostring(i),
					menuX + 14,
					cy,
					15,
					PALETTE.rouge,
					0.96,
					4
				)
				fillRadialGlow(
					uiGlow,
					menuX + 14,
					cy,
					22,
					16,
					toColor(PALETTE.rouge, 28 * breathe),
					Color(182, 58, 56, 0),
					10
				)
			else
				drawBlossomDot(
					uiInkDraw,
					uiArt,
					"title_dot_" .. tostring(i),
					menuX + 14,
					cy,
					8,
					PALETTE.silkDim,
					0.4,
					3
				)
			end
			texts:put(
				veryDenseTitle and "sm" or "md",
				items[i + 1].zh,
				menuX + 34 + shiftX,
				cy,
				toColor(active and PALETTE.textBright or PALETTE.textMid),
				0,
				0.5,
				"Left",
				active and 4 or 2.6,
				active and 1 or 0.88,
				0.1
			)
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then
				texts:put(
					"xs",
					"· " .. self.sessionLabel,
					menuX + 168 + shiftX,
					cy,
					toColor(active and PALETTE.amberCore or PALETTE.textDim),
					0,
					0.5,
					"Left",
					1.2,
					active and 0.92 or 0.72,
					0.08
				)
			end
			i = i + 1
		end
	end
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout)
	texts:put(
		"xs",
		titleHint,
		menuX + 12,
		34 + frame.safe.bottom * 0.45,
		toColor(PALETTE.textDim),
		0,
		0.5,
		"Left",
		1.4,
		0.88,
		0.08
	)
	local badgeRight = w - frame.safe.right * 0.5
	local badgeY = 42 + frame.safe.bottom * 0.4
	fillHGradRect(
		uiDraw,
		badgeRight - 270,
		0,
		270 + frame.safe.right * 0.5,
		86,
		Color(8, 10, 16, 0),
		Color(8, 10, 16, 204)
	)
	uiArt:tryPlace(
		"brand_team_badge",
		"title_team_badge",
		badgeRight - 118,
		badgeY,
		168,
		54,
		{opacity = 0.95, layer = 3}
	)
	if self.titleConfirmNewGame then
		local dlgRes = self:drawConfirmDialog(
			frame,
			uiDraw,
			uiInkDraw,
			uiArt,
			texts,
			w,
			h,
			"开启新旅程",
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。",
			"确认开始",
			"取消返回",
			self.titleConfirmSel,
			function(sel)
				self.titleConfirmSel = sel
			end
		)
		if dlgRes == "confirm" then
			self.titleConfirmNewGame = false
			self:emitSound("start")
			self:resetInput()
			return {type = "start"}
		end
		if dlgRes == "cancel" then
			self.titleConfirmNewGame = false
			self:emitSound("back")
			self:resetInput()
		end
		return {type = "none"}
	end
	if self.titleTutorialPrompt then
		return self:drawFirstStartTutorialPrompt(
			frame,
			input,
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			w,
			h
		)
	end
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1
	if hit >= 0 or frame.keys.confirm then
		local idx = hit >= 0 and hit or self.selected
		local id = items[idx + 1].id
		if id == "continue" then
			self:emitSound("start")
			return {type = "continue"}
		end
		if id == "start" then
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then
				self.titleConfirmNewGame = true
				self.titleConfirmSel = 1
				self:emitSound("confirm")
				self:resetInput()
				return {type = "none"}
			end
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then
				self.titleTutorialPrompt = true
				self.titleTutorialSel = 0
				self:emitSound("confirm")
				self:resetInput()
				return {type = "none"}
			end
			self:emitSound("start")
			return {type = "start"}
		end
		if id == "chapters" then
			self:emitSound("confirm")
			return {type = "openChapters"}
		end
		if id == "saves" then
			self:openSaves(false)
			self:emitSound("confirm")
			return {type = "openSaves"}
		end
		if id == "settings" then
			self:openSettings()
			self:emitSound("confirm")
			return {type = "openSettings"}
		end
		if id == "quit" then
			self:emitSound("back")
			return {type = "quit"}
		end
		self.tutorialBook:reset(frame.mode)
		self.controlsTab = self.tutorialBook.modeTab
		self.controlsTabManual = false
		self:emitSound("confirm")
		return {type = "openControls"}
	end
	return {type = "none"}
end
function MenuRenderer.prototype.drawFirstStartTutorialPrompt(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h)
	if frame.back or frame.rightClick then
		self.titleTutorialPrompt = false
		self:emitSound("back")
		self:resetInput()
		return {type = "none"}
	end
	local dlgW = math.min(620, w - 96)
	local dlgH = 278
	local dlgX = (w - dlgW) * 0.5
	local dlgY = (h - dlgH) * 0.5
	local btnW = dlgW - 88
	local btnH = 40
	local btnGap = 10
	local btnX = dlgX + 44
	local firstBtnY = dlgY + 124
	local boxes = {
		Rect(btnX, firstBtnY, btnW, btnH),
		Rect(btnX, firstBtnY - (btnH + btnGap), btnW, btnH),
		Rect(btnX, firstBtnY - (btnH + btnGap) * 2, btnW, btnH)
	}
	local hit = hitIndex(boxes, frame.pointer, frame.inside)
	local cur = self.titleTutorialSel
	if frame.click and hit >= 0 then
		cur = hit
	elseif frame.keys.up or frame.keys.left or frame.wheelY > 0.25 then
		cur = (cur + 2) % 3
	elseif frame.keys.down or frame.keys.right or frame.wheelY < -0.25 then
		cur = (cur + 1) % 3
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then
		cur = hit
	end
	if cur ~= self.titleTutorialSel then
		self.titleTutorialSel = cur
		self:emitSound("hover")
	end
	uiDraw:drawRect(
		Rect(0, 0, w, h),
		Color(6, 8, 14, 194)
	)
	uiDraw:drawRect(
		Rect(dlgX, dlgY, dlgW, dlgH),
		Color(14, 18, 28, 246)
	)
	drawFiligreeCorners(
		uiInkDraw,
		uiArt,
		"tut_prompt_frame",
		dlgX,
		dlgY,
		dlgW,
		dlgH,
		PALETTE.amberCore,
		0.85,
		28,
		true,
		5
	)
	texts:put(
		"lg",
		"初次启程 · 先熟悉操控与玩法？",
		w * 0.5,
		dlgY + dlgH - 38,
		toColor(PALETTE.textBright),
		0.5,
		0.5,
		"Center",
		2.2,
		0.98,
		0.1
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"tut_prompt_div",
		w * 0.5,
		dlgY + dlgH - 64,
		dlgW - 88,
		PALETTE.silkDim,
		0.58,
		true,
		4
	)
	texts:put(
		"xs",
		"实战演练约 1 分钟，不留存档；随时可在标题页「新手教程」重看。",
		w * 0.5,
		dlgY + dlgH - 86,
		toColor(PALETTE.textMid),
		0.5,
		0.5,
		"Center",
		0.5,
		0.92,
		0.08
	)
	local options = {{label = "进入新手演练（1 分钟上手 · 推荐）", accent = PALETTE.rouge, primary = true}, {label = "先看 4 页动态图解", accent = PALETTE.amberCore}, {label = "直接进入正篇", accent = PALETTE.silkLine}}
	local bi = 0
	do
		bi = 0
		while bi < 3 do
			local bx = boxes[bi + 1]
			local opt = options[bi + 1]
			local isSel = cur == bi
			if isSel and opt.primary then
				fillRadialGlow(
					uiGlow,
					bx.x + bx.width * 0.5,
					bx.y + bx.height * 0.5,
					bx.width * 0.48,
					28,
					toColor(PALETTE.rouge, 52),
					Color(182, 58, 56, 0),
					12
				)
			end
			local fillCol = isSel and (opt.primary and toColor(PALETTE.rougeSoft, 210) or Color(28, 36, 52, 224)) or Color(18, 22, 32, 175)
			uiInkDraw:drawRect(
				bx,
				fillCol,
				isSel and 1.3 or 0.85,
				toColor(isSel and opt.accent or PALETTE.silkDim, isSel and 235 or 140)
			)
			texts:put(
				"sm",
				opt.label,
				bx.x + bx.width * 0.5,
				bx.y + bx.height * 0.5,
				toColor(isSel and PALETTE.textBright or PALETTE.textMid),
				0.5,
				0.5,
				"Center",
				1.4,
				isSel and 1 or 0.86,
				0.08
			)
			bi = bi + 1
		end
	end
	if frame.click and hit >= 0 or frame.keys.confirm then
		self.titleTutorialPrompt = false
		input.settings.tutorialPrompted = true
		saveControlSettings(input.settings)
		self:resetInput()
		if cur == 0 then
			self:emitSound("start")
			return {type = "startTutorial"}
		end
		if cur == 1 then
			self.tutorialBook:reset(frame.mode)
			self.controlsTab = self.tutorialBook.modeTab
			self.controlsTabManual = false
			self:emitSound("confirm")
			return {type = "openControls"}
		end
		self:emitSound("start")
		return {type = "start"}
	end
	return {type = "none"}
end
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected, subMessage)
	if frame.back or frame.rightClick then
		return "cancel"
	end
	local hasSub = subMessage ~= nil and subMessage ~= ""
	local dlgW = math.min(540, w - 120)
	local dlgH = hasSub and 248 or 224
	local dlgX = (w - dlgW) * 0.5
	local dlgY = (h - dlgH) * 0.5
	local btnW = 166
	local btnH = 40
	local btnGap = 28
	local btnY = dlgY + 28
	local btn0X = w * 0.5 - btnW - btnGap * 0.5
	local btn1X = w * 0.5 + btnGap * 0.5
	local boxes = {
		Rect(btn0X, btnY, btnW, btnH),
		Rect(btn1X, btnY, btnW, btnH)
	}
	local hit = hitIndex(boxes, frame.pointer, frame.inside)
	local cur = selected
	if frame.click and hit >= 0 then
		cur = hit
	elseif frame.keys.left or frame.keys.up then
		cur = 0
	elseif frame.keys.right or frame.keys.down then
		cur = 1
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then
		cur = hit
	end
	if cur ~= selected then
		setSelected(cur)
		self:emitSound("hover")
	end
	uiDraw:drawRect(
		Rect(0, 0, w, h),
		Color(6, 8, 14, 186)
	)
	uiDraw:drawRect(
		Rect(dlgX, dlgY, dlgW, dlgH),
		Color(14, 17, 26, 244)
	)
	drawFiligreeCorners(
		uiInkDraw,
		uiArt,
		"confirm_dlg_frame",
		dlgX,
		dlgY,
		dlgW,
		dlgH,
		PALETTE.silkLine,
		0.85,
		28,
		true,
		5
	)
	texts:put(
		"lg",
		heading,
		w * 0.5,
		dlgY + dlgH - 44,
		toColor(PALETTE.textBright),
		0.5,
		0.5,
		"Center",
		3,
		0.98,
		0.1
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"confirm_dlg_div",
		w * 0.5,
		dlgY + dlgH - 72,
		dlgW - 84,
		PALETTE.silkDim,
		0.56,
		true,
		4
	)
	if hasSub then
		texts:put(
			"sm",
			message,
			w * 0.5,
			dlgY + dlgH - 104,
			toColor(PALETTE.textBright),
			0.5,
			0.5,
			"Center",
			0.8,
			0.96,
			0.08
		)
		texts:put(
			"xs",
			subMessage,
			w * 0.5,
			dlgY + dlgH - 136,
			toColor(PALETTE.textDim),
			0.5,
			0.5,
			"Center",
			0.6,
			0.9,
			0.08
		)
	else
		texts:put(
			"sm",
			message,
			w * 0.5,
			dlgY + dlgH - 110,
			toColor(PALETTE.textMid),
			0.5,
			0.5,
			"Center",
			0.8,
			0.94,
			0.08
		)
	end
	local labels = {confirmLabel, cancelLabel}
	local bi = 0
	do
		bi = 0
		while bi < 2 do
			local bx = boxes[bi + 1]
			local isSel = cur == bi
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165)
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim
			uiInkDraw:drawRect(
				bx,
				fillCol,
				1.1,
				toColor(borderCol, isSel and 235 or 145)
			)
			texts:put(
				"sm",
				labels[bi + 1],
				bx.x + bx.width * 0.5,
				bx.y + bx.height * 0.5,
				toColor(isSel and PALETTE.textBright or PALETTE.textMid),
				0.5,
				0.5,
				"Center",
				2,
				isSel and 1 or 0.84,
				0.08
			)
			bi = bi + 1
		end
	end
	if frame.click and hit >= 0 or frame.keys.confirm then
		return cur == 0 and "confirm" or "cancel"
	end
	return "none"
end
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h)
	local label = "仍要返回标题"
	if action.type == "quit" then
		label = "仍要退出"
	end
	if action.type == "jump" then
		label = "仍要进入章节"
	end
	local decision = self:drawConfirmDialog(
		frame,
		uiDraw,
		uiInkDraw,
		uiArt,
		texts,
		w,
		h,
		"自动存档失败",
		"现在离开会丢失上次存档后的进度。",
		label,
		"留在游戏",
		self.unsavedExitSel,
		function(sel)
			self.unsavedExitSel = sel
		end
	)
	if decision ~= "none" then
		self.unsavedExit = nil
		self:emitSound(decision == "confirm" and "confirm" or "back")
		self:resetInput()
	end
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"})
end
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave)
	local backAction = {type = fromPause and "backPause" or "backTitle"}
	if #self.saveSlots == 0 then
		self:refreshSaveSlots()
	end
	local slots = self.saveSlots
	if self.saveSelected >= #slots then
		self.saveSelected = 0
	end
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then
		self:emitSound("back")
		return backAction
	end
	uiDraw:drawRect(
		Rect(0, 0, w, h),
		Color(10, 12, 19, 208)
	)
	local target = getActiveTarget()
	local ____opt_6 = getReleaseConfig()
	local isPortableSave = (____opt_6 and ____opt_6.saveLayout) == "portable"
	local marginX = math.max(
		96,
		56 + math.max(frame.safe.left, frame.safe.right)
	)
	local topHeadY = h - 58 - frame.safe.top * 0.35
	texts:put(
		"lg",
		fromPause and "存取档案" or "读取存档",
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
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or (isPortableSave and "便携目录 saves/ · 支持自动存档与三处独立槽位" or "本机存档 · 支持自动存档与三处独立槽位")
	texts:put(
		"xs",
		subDesc,
		marginX + 168,
		topHeadY - 2,
		toColor(PALETTE.amberCore),
		0,
		0.5,
		"Left",
		1.2,
		0.86,
		0.08
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"saves_top_line",
		w * 0.5,
		topHeadY - 30,
		w - marginX * 2,
		PALETTE.silkDim,
		0.6,
		true,
		2
	)
	local panelW = math.min(880, w - marginX * 2)
	local panelX = (w - panelW) * 0.5
	local cardH = 92
	local cardGap = 16
	local firstTop = topHeadY - 58
	local cardBoxes = {}
	local i = 0
	do
		i = 0
		while i < #slots do
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH)
			i = i + 1
		end
	end
	local function actionsForSlot(slot)
		local acts = {}
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"}
		end
		if slot.exists then
			acts[#acts + 1] = {id = "load", zh = "读取"}
		end
		if slot.status ~= "missing" then
			acts[#acts + 1] = {id = "delete", zh = "删除"}
		end
		return acts
	end
	if self.saveConfirmKind == "" then
		local prevSel = self.saveSelected
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame)
		if self.saveSelected ~= prevSel then
			self.saveActionSelected = 0
			self:emitSound("hover")
		end
	end
	local function slotTitleOf(id)
		if id == "auto" then
			return "自动存档"
		end
		if id == 1 then
			return "档案一"
		end
		if id == 2 then
			return "档案二"
		end
		return "档案三"
	end
	local activeActionBoxes = {}
	local activeActions = {}
	do
		i = 0
		while i < #slots do
			local slot = slots[i + 1]
			local box = cardBoxes[i + 1]
			local active = self.saveSelected == i and self.saveConfirmKind == ""
			local acts = actionsForSlot(slot)
			if self.saveSelected == i then
				activeActions = acts
				if self.saveActionSelected >= #acts then
					self.saveActionSelected = 0
				end
			end
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182)
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim
			uiInkDraw:drawRect(
				box,
				cardBg,
				active and 1.3 or 0.8,
				toColor(cardBorder, active and 225 or 120)
			)
			if active then
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2)
				drawSilkRibbon(
					uiDraw,
					uiArt,
					"save_rib_" .. tostring(i),
					panelX + panelW * 0.5,
					box.y + box.height * 0.5,
					panelW + 10,
					box.height - 6,
					PALETTE.rougeSoft,
					0.24 * breathe,
					0
				)
				drawBlossomDot(
					uiInkDraw,
					uiArt,
					"save_dot_" .. tostring(i),
					box.x + 22,
					box.y + box.height - 28,
					13,
					PALETTE.rouge,
					0.96,
					4
				)
				fillRadialGlow(
					uiGlow,
					box.x + 22,
					box.y + box.height - 28,
					18,
					14,
					toColor(PALETTE.rouge, 24 * breathe),
					Color(182, 58, 56, 0),
					10
				)
			else
				drawBlossomDot(
					uiInkDraw,
					uiArt,
					"save_dot_" .. tostring(i),
					box.x + 22,
					box.y + box.height - 28,
					7,
					PALETTE.silkDim,
					0.48,
					3
				)
			end
			local titleX = box.x + 44
			local titleY = box.y + box.height - 28
			texts:put(
				"md",
				slotTitleOf(slot.id),
				titleX,
				titleY,
				toColor(active and PALETTE.textBright or PALETTE.textMid),
				0,
				0.5,
				"Left",
				2.2,
				active and 1 or 0.88,
				0.08
			)
			if slot.exists then
				local rt = themeOf(slot.roomKey)
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章")
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh
				texts:put(
					"sm",
					chapTag,
					titleX + 118,
					titleY,
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore),
					0,
					0.5,
					"Left",
					1.4,
					0.94,
					0.08
				)
				local parts = {}
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp)
				local dur = formatPlayDuration(slot.playSeconds)
				if dur ~= "" then
					parts[#parts + 1] = "时长 " .. dur
				end
				local savedStr = formatSavedAt(slot.savedAt)
				if savedStr ~= "" then
					parts[#parts + 1] = "保存于 " .. savedStr
				end
				if slot.recovered then
					parts[#parts + 1] = "备份恢复"
				end
				texts:put(
					"xs",
					table.concat(parts, "   ·   "),
					titleX,
					box.y + 26,
					toColor(PALETTE.textDim),
					0,
					0.5,
					"Left",
					0.8,
					0.88,
					0.08
				)
			elseif slot.status == "corrupt" or slot.status == "unsupported" then
				texts:put(
					"sm",
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容",
					titleX + 118,
					titleY,
					toColor(PALETTE.rouge),
					0,
					0.5,
					"Left",
					1.4,
					0.94,
					0.08
				)
				texts:put(
					"xs",
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存",
					titleX,
					box.y + 26,
					toColor(PALETTE.textDim),
					0,
					0.5,
					"Left",
					0.8,
					0.82,
					0.08
				)
			else
				texts:put(
					"sm",
					"空档",
					titleX + 118,
					titleY,
					toColor(PALETTE.textDim),
					0,
					0.5,
					"Left",
					1.4,
					0.72,
					0.08
				)
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and "轻触右侧「存入此档」保存当前进度" or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 或点右侧「存入此档」保存进度" or "按回车或点击右侧「存入此档」保存当前进度")) or "游玩中可在暂歇菜单手动保存")
				texts:put(
					"xs",
					emptyTip,
					titleX,
					box.y + 26,
					toColor(PALETTE.textDim),
					0,
					0.5,
					"Left",
					0.8,
					0.7,
					0.08
				)
			end
			local touchBtn = frame.mode == "touch"
			local btnW = touchBtn and 102 or 88
			local btnH = touchBtn and 38 or 30
			local btnGap = touchBtn and 10 or 8
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0
			local actStartX = box.x + box.width - 18 - totalActW
			local actY = box.y + (box.height - btnH) * 0.5
			local rowBtnBoxes = {}
			local ai = 0
			do
				ai = 0
				while ai < #acts do
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH)
					rowBtnBoxes[#rowBtnBoxes + 1] = bx
					local btnFocused = active and self.saveActionSelected == ai
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer)
					local highlight = btnFocused or btnHover
					local isDel = acts[ai + 1].id == "delete"
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168)
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim
					uiInkDraw:drawRect(
						bx,
						bg,
						1,
						toColor(bd, highlight and 235 or 135)
					)
					texts:put(
						"xs",
						acts[ai + 1].zh,
						bx.x + bx.width * 0.5,
						bx.y + bx.height * 0.5,
						toColor(highlight and PALETTE.textBright or PALETTE.textMid),
						0.5,
						0.5,
						"Center",
						0.8,
						highlight and 1 or 0.86,
						0.08
					)
					ai = ai + 1
				end
			end
			if self.saveSelected == i then
				activeActionBoxes = rowBtnBoxes
			end
			i = i + 1
		end
	end
	local backX = marginX
	local backY = 38 + frame.safe.bottom * 0.45
	local backBox = Rect(backX - 6, backY - 6, 210, 44)
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer)
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC")
	local savesKeyW = frame.mode == "touch" and 58 or 52
	drawSilkKeycap(
		uiInkDraw,
		texts,
		backX,
		backY + 4,
		savesKeyW,
		24,
		savesBackKey,
		backHover and PALETTE.rouge or PALETTE.silkDim,
		0.92,
		backHover
	)
	texts:put(
		"sm",
		fromPause and "返回暂停" or "返回标题",
		backX + savesKeyW + 12,
		backY + 16,
		toColor(backHover and PALETTE.textBright or PALETTE.textMid),
		0,
		0.5,
		"Left",
		1.8,
		0.9,
		0.08
	)
	local savesRightHint = frame.mode == "touch" and "轻触槽位或右侧按钮操作" or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认")
	texts:put(
		"xs",
		savesRightHint,
		w - marginX,
		backY + 16,
		toColor(PALETTE.textDim),
		1,
		0.5,
		"Right",
		1.2,
		0.78,
		0.08
	)
	if self.saveConfirmKind ~= "" then
		local isDel = self.saveConfirmKind == "delete"
		local dlgRes = self:drawConfirmDialog(
			frame,
			uiDraw,
			uiInkDraw,
			uiArt,
			texts,
			w,
			h,
			isDel and "删除存档" or "覆盖存档",
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。",
			isDel and "确认删除" or "确认覆盖",
			"取消",
			self.saveConfirmSel,
			function(sel)
				self.saveConfirmSel = sel
			end
		)
		if dlgRes == "confirm" then
			local kind = self.saveConfirmKind
			local slotId = self.saveConfirmSlot
			self.saveConfirmKind = ""
			self:resetInput()
			self:emitSound(kind == "delete" and "back" or "confirm")
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId}
		end
		if dlgRes == "cancel" then
			self.saveConfirmKind = ""
			self:emitSound("back")
			self:resetInput()
		end
		return {type = "none"}
	end
	if frame.click and backHover then
		self:emitSound("back")
		return backAction
	end
	if #activeActions > 0 then
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside)
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then
			self.saveActionSelected = hitAct
			self:emitSound("hover")
		end
		if frame.keys.left then
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions
			self:emitSound("hover")
		elseif frame.keys.right then
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions
			self:emitSound("hover")
		end
		local triggerIdx = -1
		if frame.click and hitAct >= 0 then
			self.saveActionSelected = hitAct
			triggerIdx = hitAct
		elseif frame.keys.confirm then
			triggerIdx = self.saveActionSelected
		end
		if triggerIdx >= 0 and triggerIdx < #activeActions then
			local chosen = activeActions[triggerIdx + 1]
			local slot = slots[self.saveSelected + 1]
			if chosen.id == "load" then
				self:emitSound("start")
				self:resetInput()
				return {type = "loadSlot", slot = slot.id}
			end
			if chosen.id == "save" then
				if slot.status ~= "missing" then
					self.saveConfirmKind = "overwrite"
					self.saveConfirmSlot = slot.id
					self.saveConfirmSel = 1
					self:emitSound("confirm")
					self:resetInput()
					return {type = "none"}
				end
				self:emitSound("confirm")
				self:resetInput()
				return {type = "saveSlot", slot = slot.id}
			end
			if chosen.id == "delete" then
				self.saveConfirmKind = "delete"
				self.saveConfirmSlot = slot.id
				self.saveConfirmSel = 1
				self:emitSound("confirm")
				self:resetInput()
				return {type = "none"}
			end
		end
	end
	return {type = "none"}
end
function MenuRenderer.prototype.navigateChapter(self, cur, keys)
	local entry = CHAPTERS[cur + 1]
	if entry == nil then
		return 0
	end
	if keys.left then
		if cur == COMMON_START then
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then
				return MUSEUM_CHAPTER_IDX
			end
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1
		end
		if cur == SOLDIER_START or cur == CHILD_START then
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1)
		end
		if cur == MUSEUM_CHAPTER_IDX then
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1)
		end
		return math.max(0, cur - 1)
	end
	if keys.right then
		if cur == GATE_CHAPTER_IDX then
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then
				return CHILD_START
			end
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1)
		end
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then
			self.lastEndingSelected = cur
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START
		end
		if cur == MUSEUM_CHAPTER_IDX then
			return COMMON_START
		end
		return math.min(#CHAPTERS - 1, cur + 1)
	end
	if keys.down then
		if entry.track == "common" then
			local next = nearestOnTrack("soldier", entry.col)
			return next >= 0 and next or cur
		end
		if entry.track == "soldier" then
			local next = nearestOnTrack("child", entry.col)
			return next >= 0 and next or cur
		end
		if entry.track == "extra" and CHILD_END_IDX >= 0 then
			return CHILD_END_IDX
		end
		return cur
	end
	if keys.up then
		if entry.track == "child" then
			local next = nearestOnTrack("soldier", entry.col)
			return next >= 0 and next or cur
		end
		if entry.track == "soldier" then
			local next = nearestOnTrack("common", entry.col)
			return next >= 0 and next or cur
		end
		if entry.track == "extra" and SOLDIER_END_IDX >= 0 then
			return SOLDIER_END_IDX
		end
		return cur
	end
	return cur
end
function MenuRenderer.prototype.isSessionChapter(self, entry)
	if not self.hasSession or self.sessionRoomKey == "" or entry.room.key ~= self.sessionRoomKey then
		return false
	end
	if entry.zoneIdx ~= nil and entry.zoneIdx ~= 0 then
		return false
	end
	if entry.route == nil then
		return true
	end
	if self.sessionRoute == "" then
		return entry.route == "child"
	end
	return entry.route == self.sessionRoute
end
function MenuRenderer.prototype.isEntryCleared(self, entry)
	if entry.isMuseum then
		return self.archiveMuseumSeen
	end
	if entry.isEnding and entry.route == "soldier" then
		return self.archiveSoldierCleared
	end
	if entry.isEnding and entry.route == "child" then
		return self.archiveChildCleared
	end
	return false
end
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h)
	if self.chapterMuseumConfirm then
		local museumEntry = CHAPTERS[self.chapterSelected + 1]
		if museumEntry == nil or not museumEntry.isMuseum then
			self.chapterMuseumConfirm = false
		else
			local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared
			local hiddenMsg = bothCleared and "这是隐藏关卡，是否直接进入体验？" or "这是双结局隐藏关卡，是否直接进入体验？"
			local hiddenSub = bothCleared and "也可从正式序章旧井触发 · 章节试玩不写入正式档案" or "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案"
			local dlgRes = self:drawConfirmDialog(
				frame,
				uiDraw,
				uiInkDraw,
				uiArt,
				texts,
				w,
				h,
				"进入隐藏关卡",
				hiddenMsg,
				"进入隐藏关",
				"暂不进入",
				self.chapterMuseumConfirmSel,
				function(sel)
					self.chapterMuseumConfirmSel = sel
				end,
				hiddenSub
			)
			if dlgRes == "confirm" then
				self.chapterMuseumConfirm = false
				self:emitSound("start")
				self:resetInput()
				return {type = "jump", roomIndex = museumEntry.roomIndex, route = museumEntry.route}
			end
			if dlgRes == "cancel" then
				self.chapterMuseumConfirm = false
				self:emitSound("back")
				self:resetInput()
			end
			return {type = "none"}
		end
	end
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"}
	if frame.back or frame.rightClick then
		self:emitSound("back")
		return back
	end
	local layout = computeChapterLayout(w, h, frame.safe)
	local stationBoxes = {}
	local s = 0
	do
		s = 0
		while s < #layout.stations do
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box
			s = s + 1
		end
	end
	local prevSelected = self.chapterSelected
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside)
	local keys = frame.keys
	if frame.click and hitStation >= 0 then
		self.chapterSelected = hitStation
	elseif keys.left or keys.right or keys.up or keys.down then
		self.chapterSelected = self:navigateChapter(self.chapterSelected, keys)
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then
		local step = frame.wheelY > 0.1 and -1 or 1
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then
		self.chapterSelected = hitStation
	end
	if self.chapterSelected ~= prevSelected then
		local ____opt_8 = CHAPTERS[self.chapterSelected + 1]
		if ____opt_8 and ____opt_8.isEnding then
			self.lastEndingSelected = self.chapterSelected
		end
		self:emitSound("hover")
	end
	uiDraw:drawRect(
		Rect(0, 0, w, h),
		Color(10, 12, 19, 206)
	)
	local marginX = layout.marginX
	local topHeadY = h - 54 - frame.safe.top * 0.35
	texts:put(
		"banner",
		"选择章节",
		marginX,
		topHeadY,
		toColor(PALETTE.textBright),
		0,
		0.5,
		"Left",
		4.5,
		0.96,
		0.1
	)
	local badgeW = 114
	local badgeH = 24
	local badgeGap = 10
	local badgeY = topHeadY - 14
	local lampBadgeX = w - marginX - badgeW
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW
	local function drawEndingBadge(bx, label, cleared, col)
		uiInkDraw:drawRect(
			Rect(bx, badgeY, badgeW, badgeH),
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165),
			cleared and 1.1 or 0.7,
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105)
		)
		local dotX = bx + 14
		local dotY = badgeY + badgeH * 0.5
		if cleared then
			drawDiamond(
				uiInkDraw,
				dotX,
				dotY,
				4.5,
				toColor(col, 240)
			)
		else
			drawDiamond(
				uiInkDraw,
				dotX,
				dotY,
				4.2,
				Color(0, 0, 0, 0),
				1,
				toColor(PALETTE.silkDim, 140)
			)
		end
		texts:put(
			"xs",
			label,
			bx + 26,
			dotY,
			toColor(cleared and PALETTE.textBright or PALETTE.textDim),
			0,
			0.5,
			"Left",
			1,
			cleared and 0.96 or 0.72,
			0.08
		)
	end
	drawEndingBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan)
	drawEndingBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber)
	drawHairline(
		uiInkDraw,
		uiArt,
		"chap_top_line",
		w * 0.5,
		topHeadY - 30,
		w - marginX * 2,
		PALETTE.silkDim,
		0.58,
		true,
		2
	)
	local activeEntry = CHAPTERS[self.chapterSelected + 1]
	local activeRoom = activeEntry.room
	local theme = themeOf(activeRoom.key)
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared
	local museumHidden = activeEntry.isMuseum == true and not self.archiveMuseumSeen
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素"
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine)))
	local winX = layout.winX
	local winY = layout.winY
	local winW = layout.winW
	local winH = layout.winH
	local winBox = Rect(winX, winY, winW, winH)
	local winHover = frame.inside and winBox:containsPoint(frame.pointer)
	uiArt:tryPlace(
		"ink_frame_mask",
		"chap_win_shadow",
		winX + winW * 0.5,
		winY + winH * 0.5,
		winW + 38,
		winH + 30,
		{
			color = toColor(PALETTE.inkVoid),
			opacity = 0.88,
			layer = -2
		}
	)
	local bgSlot = museumHidden and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key))
	local ____opt_10 = ASSET_SLOTS[bgSlot]
	local slotAnchorY = ____opt_10 and ____opt_10.anchorY or 0
	local artH = winH - 8
	uiArt:tryPlace(
		bgSlot,
		"chap_win_art",
		winX + winW * 0.5,
		winY + 4 + artH * slotAnchorY,
		winW - 8,
		artH,
		{opacity = museumHidden and 0.62 or 0.94, layer = -1}
	)
	fillVGradRect(
		uiInkDraw,
		winX,
		winY,
		winW,
		56,
		Color(10, 12, 19, 210),
		Color(10, 12, 19, 0)
	)
	fillVGradRect(
		uiInkDraw,
		winX,
		winY + winH - 42,
		winW,
		42,
		Color(10, 12, 19, 0),
		Color(10, 12, 19, 155)
	)
	fillHGradRect(
		uiInkDraw,
		winX,
		winY,
		30,
		winH,
		Color(10, 12, 19, 130),
		Color(10, 12, 19, 0)
	)
	fillHGradRect(
		uiInkDraw,
		winX + winW - 30,
		winY,
		30,
		winH,
		Color(10, 12, 19, 0),
		Color(10, 12, 19, 130)
	)
	drawFiligreeCorners(
		uiInkDraw,
		uiArt,
		"chap_win_frame",
		winX,
		winY,
		winW,
		winH,
		winHover and PALETTE.textBright or trackAccent,
		winHover and 0.92 or 0.72,
		30,
		true,
		3
	)
	texts:put(
		"xs",
		((((activeEntry.actCodeOverride or theme.actCode) .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag,
		winX + 18,
		winY + 20,
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid),
		0,
		0.5,
		"Left",
		1.4,
		0.94,
		0.08
	)
	local isCurrentSess = self:isSessionChapter(activeEntry)
	local isCleared = self:isEntryCleared(activeEntry)
	local winStatusLabel = ""
	local winStatusCol = PALETTE.silkLine
	if isCurrentSess then
		winStatusLabel = "当前存档"
		winStatusCol = PALETTE.cyanCore
	elseif museumHidden then
		winStatusLabel = bothCleared and "旧井可启" or "隐藏关卡"
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.amberDim
	elseif isCleared then
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关"
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber)
	end
	if winStatusLabel ~= "" then
		local stW = math.max(
			76,
			visualTextWidth(winStatusLabel, 15) + 22
		)
		local stX = winX + winW - stW - 14
		local stY = winY + winH - 34
		uiInkDraw:drawRect(
			Rect(stX, stY, stW, 22),
			Color(12, 16, 24, 210),
			0.9,
			toColor(winStatusCol, 200)
		)
		texts:put(
			"xs",
			winStatusLabel,
			stX + stW * 0.5,
			stY + 11,
			toColor(winStatusCol),
			0.5,
			0.5,
			"Center",
			1,
			0.96,
			0.06
		)
	end
	local infoX = winX + winW + 36
	local infoW = math.max(260, w - marginX - infoX)
	local infoCenterY = winY + winH * 0.5
	drawMistCurve(
		uiArt,
		"chap_info_mist",
		infoX + infoW * 0.5,
		infoCenterY + 34,
		math.min(440, infoW + 20),
		82,
		trackAccent,
		0.22,
		-1
	)
	local volTagY = winY + winH - 16
	texts:put(
		"xs",
		(activeVolumeTag .. "   ·   ") .. visualTag,
		infoX,
		volTagY,
		toColor(trackAccent),
		0,
		0.5,
		"Left",
		2,
		0.95,
		0.08
	)
	local sep = " · "
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1
	local titleY = winY + winH - 60
	if sIdx > 0 then
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx)
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep)
		local xlLW = visualTextWidth(leftPart, 44)
		local xlRW = visualTextWidth(rightPart, 44)
		local useXl = xlLW + xlRW + 40 <= infoW
		local titleBucket = useXl and "xl" or "lg"
		local lw = useXl and xlLW or visualTextWidth(leftPart, 28)
		local dotGap = useXl and 18 or 13
		texts:put(
			titleBucket,
			leftPart,
			infoX,
			titleY,
			toColor(PALETTE.textBright),
			0,
			0.5,
			"Left",
			useXl and 1.8 or 1.4,
			1,
			0.1
		)
		drawBlossomDot(
			uiInkDraw,
			uiArt,
			"chap_title_dot",
			infoX + lw + dotGap,
			titleY - 1,
			useXl and 11 or 8,
			activeEntry.isHub and PALETTE.rouge or trackAccent,
			0.92,
			4
		)
		texts:put(
			titleBucket,
			rightPart,
			infoX + lw + dotGap * 2,
			titleY,
			toColor(PALETTE.textBright),
			0,
			0.5,
			"Left",
			useXl and 1.8 or 1.4,
			1,
			0.1
		)
	else
		local useXl = visualTextWidth(activeTitleZh, 44) <= infoW
		texts:put(
			useXl and "xl" or "lg",
			activeTitleZh,
			infoX,
			titleY,
			toColor(PALETTE.textBright),
			0,
			0.5,
			"Left",
			1.8,
			1,
			0.1
		)
	end
	local divY = titleY - 30
	drawHairline(
		uiInkDraw,
		uiArt,
		"chap_info_line",
		infoX + math.min(210, infoW * 0.5),
		divY,
		math.min(420, infoW),
		PALETTE.silkDim,
		0.56,
		false,
		2
	)
	local whisperY = divY - 24
	local displayWhisper = museumHidden and (bothCleared and "双结局已成，序章旧井微光已现，亦可由此入关。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper
	texts:put(
		"sm",
		displayWhisper,
		infoX,
		whisperY,
		toColor(PALETTE.textMid),
		0,
		0.5,
		"Left",
		0.6,
		0.95,
		0.08
	)
	local ruleY = whisperY - 28
	local ruleText = activeEntry.ruleHint or ""
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim))
	if activeEntry.isMuseum then
		if self.archiveMuseumSeen then
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。"
			ruleCol = PALETTE.emerald
		elseif bothCleared then
			ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。"
			ruleCol = PALETTE.amber
		else
			ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。"
			ruleCol = PALETTE.amberDim
		end
	end
	if ruleText ~= "" then
		texts:put(
			"xs",
			ruleText,
			infoX,
			ruleY,
			toColor(ruleCol),
			0,
			0.5,
			"Left",
			0.4,
			0.94,
			0.08
		)
	end
	local presetClicked = false
	local isGateHub = activeEntry.isHub == true
	local goY = winY + 8
	local goH = 40
	if isGateHub then
		local presetY = goY + goH + 14
		local presetH = 28
		local lblW = 70
		local pillGap = 10
		local keyHintW = frame.mode == "touch" and 0 or 72
		local pillW = math.min(
			186,
			math.max(
				132,
				math.floor((infoW - lblW - pillGap * 2 - keyHintW) / 2)
			)
		)
		local pill0X = infoX + lblW + 6
		local pill1X = pill0X + pillW + pillGap
		local pillBoxes = {
			Rect(pill0X, presetY, pillW, presetH),
			Rect(pill1X, presetY, pillW, presetH)
		}
		if frame.prevTab or frame.nextTab then
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full"
			self:emitSound("toggle")
		end
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1
		if hitPreset >= 0 then
			local nextPreset = hitPreset == 0 and "full" or "injured"
			if self.gatePreviewPreset ~= nextPreset then
				self.gatePreviewPreset = nextPreset
				self:emitSound("toggle")
			end
			presetClicked = true
		end
		texts:put(
			"xs",
			"起手血量",
			infoX,
			presetY + presetH * 0.5,
			toColor(PALETTE.textMid),
			0,
			0.5,
			"Left",
			0.8,
			0.9,
			0.08
		)
		local function drawPresetPill(box, label, selected, col)
			local hover = frame.inside and box:containsPoint(frame.pointer)
			uiInkDraw:drawRect(
				box,
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165),
				selected and 1.3 or 0.8,
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130)
			)
			texts:put(
				"xs",
				label,
				box.x + box.width * 0.5,
				box.y + box.height * 0.5,
				toColor(selected and PALETTE.textBright or PALETTE.textMid),
				0.5,
				0.5,
				"Center",
				0.6,
				selected and 1 or 0.8,
				0.08
			)
		end
		drawPresetPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan)
		drawPresetPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber)
		if frame.mode ~= "touch" and pill1X + pillW + 64 <= infoX + infoW then
			local toggleHint = frame.mode == "gamepad" and "LB/RB" or "Q/E 切换"
			texts:put(
				"xs",
				toggleHint,
				pill1X + pillW + 10,
				presetY + presetH * 0.5,
				toColor(PALETTE.textDim),
				0,
				0.5,
				"Left",
				0.6,
				0.72,
				0.06
			)
		end
	end
	local goX = infoX
	local goW = museumHidden and 228 or 206
	local goBox = Rect(goX, goY, goW, goH)
	local goHover = frame.inside and goBox:containsPoint(frame.pointer)
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4)
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout)
	local goLabel = museumHidden and "进入隐藏关" or (activeEntry.isMuseum and "重温西厅" or "入此卷章")
	local goRibbonW = museumHidden and 260 or 238
	local goRibbonX = goX + (museumHidden and 112 or 100)
	local goLineW = museumHidden and 206 or 184
	local goLineX = goX + (museumHidden and 102 or 90)
	local goTagX = goX + (museumHidden and 168 or 152)
	local goDotCol = museumHidden and PALETTE.amber or PALETTE.rouge
	local goRibCol = museumHidden and (goHover and PALETTE.amber or PALETTE.amberDim) or (goHover and PALETTE.rouge or PALETTE.rougeSoft)
	drawSilkRibbon(
		uiDraw,
		uiArt,
		"chap_go_rib",
		goRibbonX,
		goY + goH * 0.5,
		goRibbonW,
		38,
		goRibCol,
		(goHover and 0.68 or 0.46) * breathe,
		0
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"chap_go_line",
		goLineX,
		goY + 3,
		goLineW,
		PALETTE.silkLine,
		goHover and 0.68 or 0.4,
		false,
		2
	)
	drawBlossomDot(
		uiInkDraw,
		uiArt,
		"chap_go_dot",
		goX + 14,
		goY + goH * 0.5,
		14,
		goDotCol,
		0.96,
		4
	)
	texts:put(
		"md",
		goLabel,
		goX + 34,
		goY + goH * 0.5,
		toColor(PALETTE.textBright),
		0,
		0.5,
		"Left",
		3.4,
		1,
		0.1
	)
	texts:put(
		"xs",
		chapConfirmTag,
		goTagX,
		goY + goH * 0.5,
		toColor(PALETTE.textDim),
		0,
		0.5,
		"Left",
		1,
		0.82,
		0.08
	)
	local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档"
	if goX + goW + 170 <= infoX + infoW then
		texts:put(
			"xs",
			previewHint,
			goX + goW + 18,
			goY + goH * 0.5,
			toColor(PALETTE.textDim),
			0,
			0.5,
			"Left",
			0.6,
			0.78,
			0.08
		)
	end
	local veilCenterY = layout.veilY + layout.veilH * 0.5
	drawSilkVeil(
		uiDraw,
		uiArt,
		"chap_track_veil",
		w * 0.5,
		veilCenterY,
		w - marginX * 1.1,
		layout.veilH,
		PALETTE.inkWash,
		0.78,
		-2
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"chap_map_top",
		w * 0.5,
		layout.veilY + layout.veilH - 1,
		w - marginX * 1.4,
		PALETTE.silkDim,
		0.28,
		false,
		1
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"chap_map_bot",
		w * 0.5,
		layout.veilY + 1,
		w - marginX * 1.4,
		PALETTE.silkDim,
		0.28,
		false,
		1
	)
	local row0Y = layout.rowY[1]
	local row1Y = layout.rowY[2]
	local row2Y = layout.rowY[3]
	local spineX = layout.spineX
	local trackX0 = layout.trackX0
	local trackX1 = layout.trackX1
	local conduitY = layout.conduitY
	local soldierHighlight = activeEntry.track == "soldier" or isGateHub and self.gatePreviewPreset == "full"
	local childHighlight = activeEntry.track == "child" or isGateHub and self.gatePreviewPreset == "injured"
	local commonAlpha = activeEntry.track == "common" and 195 or 135
	local soldierAlpha = soldierHighlight and 225 or 125
	local childAlpha = childHighlight and 225 or 125
	local forkAlpha = isGateHub and 225 or 165
	local function drawTrackHeader(y, title, sub, col, bright)
		uiInkDraw:drawRect(
			Rect(layout.headerX, y - 16, 3, 32),
			toColor(col, bright and 235 or 135)
		)
		texts:put(
			"sm",
			title,
			layout.headerX + 12,
			y + 7,
			toColor(bright and PALETTE.textBright or col),
			0,
			0.5,
			"Left",
			1.4,
			bright and 0.98 or 0.84,
			0.08
		)
		texts:put(
			"xs",
			sub,
			layout.headerX + 12,
			y - 12,
			toColor(bright and col or PALETTE.textDim),
			0,
			0.5,
			"Left",
			0.4,
			bright and 0.94 or 0.78,
			0.08
		)
	end
	drawTrackHeader(
		row0Y,
		"共通篇",
		"2D 像素 · 血量继承",
		PALETTE.silkLine,
		activeEntry.track == "common"
	)
	drawTrackHeader(
		row1Y,
		"双人同行线",
		"满血 ≥80% · 2D 像素",
		PALETTE.cyan,
		soldierHighlight
	)
	drawTrackHeader(
		row2Y,
		"小满独行线",
		"受伤 <80% · 真 3D",
		PALETTE.amber,
		childHighlight
	)
	uiInkDraw:drawSegment(
		Vec2(trackX0, row0Y),
		Vec2(trackX1, row0Y),
		1.15,
		toColor(PALETTE.silkLine, commonAlpha)
	)
	local forkCol = toColor(PALETTE.rouge, forkAlpha)
	uiInkDraw:drawSegment(
		Vec2(trackX1, row0Y - 12),
		Vec2(trackX1, conduitY),
		1.15,
		forkCol
	)
	drawChevron(
		uiInkDraw,
		trackX1,
		(row0Y - 12 + conduitY) * 0.5,
		7,
		0,
		-1,
		1,
		forkCol
	)
	local midConduitX = (spineX + trackX1) * 0.5
	local conduitGapHalf = 88
	if midConduitX - conduitGapHalf > spineX + 12 then
		uiInkDraw:drawSegment(
			Vec2(trackX1, conduitY),
			Vec2(midConduitX + conduitGapHalf, conduitY),
			1.1,
			forkCol
		)
		uiInkDraw:drawSegment(
			Vec2(midConduitX - conduitGapHalf, conduitY),
			Vec2(spineX, conduitY),
			1.1,
			forkCol
		)
		drawChevron(
			uiInkDraw,
			(trackX1 + midConduitX + conduitGapHalf) * 0.5,
			conduitY,
			7,
			-1,
			0,
			1,
			forkCol
		)
		drawChevron(
			uiInkDraw,
			(spineX + midConduitX - conduitGapHalf) * 0.5,
			conduitY,
			7,
			-1,
			0,
			1,
			forkCol
		)
	else
		uiInkDraw:drawSegment(
			Vec2(trackX1, conduitY),
			Vec2(spineX, conduitY),
			1.1,
			forkCol
		)
	end
	texts:put(
		"xs",
		"城门 80% 血量分线",
		midConduitX,
		conduitY,
		toColor(isGateHub and PALETTE.crimsonCore or PALETTE.rouge),
		0.5,
		0.5,
		"Center",
		1,
		isGateHub and 0.98 or 0.86,
		0.08
	)
	drawDiamond(
		uiInkDraw,
		spineX,
		conduitY,
		4.2,
		toColor(PALETTE.rouge, forkAlpha)
	)
	local soldierLineCol = toColor(PALETTE.cyan, soldierAlpha)
	uiInkDraw:drawSegment(
		Vec2(spineX, conduitY - 4),
		Vec2(spineX, row1Y),
		1.15,
		soldierLineCol
	)
	uiInkDraw:drawSegment(
		Vec2(spineX, row1Y),
		Vec2(trackX1, row1Y),
		1.15,
		soldierLineCol
	)
	drawChevron(
		uiInkDraw,
		spineX + 18,
		row1Y,
		7,
		1,
		0,
		1,
		soldierLineCol
	)
	local childLineCol = toColor(PALETTE.amber, childAlpha)
	uiInkDraw:drawSegment(
		Vec2(spineX, row1Y - 2),
		Vec2(spineX, row2Y),
		1.15,
		childLineCol
	)
	uiInkDraw:drawSegment(
		Vec2(spineX, row2Y),
		Vec2(trackX1, row2Y),
		1.15,
		childLineCol
	)
	drawChevron(
		uiInkDraw,
		spineX + 18,
		row2Y,
		7,
		1,
		0,
		1,
		childLineCol
	)
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 195 or (bothCleared and 165 or 105))
	drawDashedSegment(
		uiInkDraw,
		trackX1 + 12,
		row1Y,
		layout.joinX,
		row1Y,
		0.95,
		museumLineCol,
		5,
		4
	)
	drawDashedSegment(
		uiInkDraw,
		trackX1 + 12,
		row2Y,
		layout.joinX,
		row2Y,
		0.95,
		museumLineCol,
		5,
		4
	)
	drawDashedSegment(
		uiInkDraw,
		layout.joinX,
		row1Y,
		layout.joinX,
		row2Y,
		0.95,
		museumLineCol,
		5,
		4
	)
	drawDashedSegment(
		uiInkDraw,
		layout.joinX,
		layout.museumY,
		layout.museumX - 13,
		layout.museumY,
		0.95,
		museumLineCol,
		5,
		4
	)
	drawChevron(
		uiInkDraw,
		layout.museumX - 18,
		layout.museumY,
		6.5,
		1,
		0,
		0.95,
		museumLineCol
	)
	local i = 0
	do
		i = 0
		while i < #CHAPTERS do
			local st = layout.stations[i + 1]
			local sx = st.x
			local sy = st.y
			local entry = CHAPTERS[i + 1]
			local rt = themeOf(entry.room.key)
			local entryShortName = entry.shortNameOverride or rt.shortNameZh
			local active = self.chapterSelected == i
			local cleared = self:isEntryCleared(entry)
			local isSess = self:isSessionChapter(entry)
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine)))
			if isSess and not active then
				uiArt:tryPlace(
					"ink_enso_fine",
					"chap_st_sess_" .. tostring(i),
					sx,
					sy,
					24,
					24,
					{
						color = toColor(PALETTE.cyanCore),
						opacity = 0.52 + 0.2 * math.sin(self.time * 3),
						layer = 2
					}
				)
			end
			if active then
				fillRadialGlow(
					uiGlow,
					sx,
					sy,
					25,
					25,
					toColor(PALETTE.rouge, 38 * breathe),
					Color(182, 58, 56, 0),
					12
				)
				uiArt:tryPlace(
					"ink_enso_fine",
					"chap_st_ring_" .. tostring(i),
					sx,
					sy,
					31,
					31,
					{
						color = toColor(PALETTE.silkLine),
						opacity = 0.82,
						angle = self.time * 18,
						layer = 3
					}
				)
				if entry.isHub or entry.isMuseum then
					drawDiamond(
						uiInkDraw,
						sx,
						sy,
						8.5,
						toColor(PALETTE.rouge, 245),
						1.3,
						toColor(PALETTE.textBright, 220)
					)
				else
					drawBlossomDot(
						uiInkDraw,
						uiArt,
						"chap_st_dot_" .. tostring(i),
						sx,
						sy,
						16,
						PALETTE.rouge,
						0.98,
						4
					)
				end
			elseif entry.isHub then
				fillRadialGlow(
					uiGlow,
					sx,
					sy,
					18,
					18,
					toColor(PALETTE.rouge, 24 * breathe),
					Color(182, 58, 56, 0),
					10
				)
				drawDiamond(
					uiInkDraw,
					sx,
					sy,
					8.2,
					Color(26, 14, 18, 240),
					1.4,
					toColor(PALETTE.rouge, 235)
				)
				drawDiamond(
					uiInkDraw,
					sx,
					sy,
					3.6,
					toColor(PALETTE.crimsonCore, 235)
				)
			elseif entry.isMuseum then
				local hiddenNode = not self.archiveMuseumSeen
				drawDiamond(
					uiInkDraw,
					sx,
					sy,
					8,
					hiddenNode and Color(14, 18, 26, 225) or toColor(PALETTE.emerald, 195),
					1.3,
					toColor(baseCol, hiddenNode and (bothCleared and 225 or 175) or 235)
				)
				drawDiamond(
					uiInkDraw,
					sx,
					sy,
					3.2,
					toColor(hiddenNode and (bothCleared and PALETTE.amberCore or PALETTE.amberDim) or PALETTE.textBright, hiddenNode and (bothCleared and 225 or 185) or 225)
				)
			elseif entry.isEnding then
				if cleared then
					fillRadialGlow(
						uiGlow,
						sx,
						sy,
						18,
						18,
						toColor(baseCol, 28 * breathe),
						Color(baseCol.r, baseCol.g, baseCol.b, 0),
						10
					)
				end
				uiArt:tryPlace(
					"ink_enso_fine",
					"chap_st_ring_" .. tostring(i),
					sx,
					sy,
					21,
					21,
					{
						color = toColor(baseCol),
						opacity = cleared and 0.94 or 0.72,
						layer = 3
					}
				)
				drawDiamond(
					uiInkDraw,
					sx,
					sy,
					5.4,
					cleared and toColor(baseCol, 240) or Color(16, 20, 30, 230),
					1.1,
					toColor(baseCol, 225)
				)
			else
				uiArt:tryPlace(
					"ink_enso_fine",
					"chap_st_ring_" .. tostring(i),
					sx,
					sy,
					17,
					17,
					{
						color = toColor(baseCol),
						opacity = 0.82,
						layer = 3
					}
				)
				drawBlossomDot(
					uiInkDraw,
					uiArt,
					"chap_st_dot_" .. tostring(i),
					sx,
					sy,
					7.5,
					baseCol,
					0.88,
					4
				)
			end
			local labelY = entry.track == "common" and sy + 24 or sy - 23
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid))
			texts:put(
				"xs",
				entryShortName,
				sx,
				labelY,
				toColor(labelCol),
				0.5,
				0.5,
				"Center",
				0.8,
				active and 1 or 0.88,
				0.08
			)
			if entry.isMuseum then
				local subTag = self.archiveMuseumSeen and "可重温" or (bothCleared and "旧井可启" or "隐藏关卡")
				texts:put(
					"xs",
					subTag,
					sx,
					sy + 22,
					toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.amberDim)),
					0.5,
					0.5,
					"Center",
					0.4,
					0.86,
					0.06
				)
			end
			i = i + 1
		end
	end
	local backX = marginX
	local backY = 34 + frame.safe.bottom * 0.45
	local backBox = Rect(backX - 6, backY - 6, 210, 44)
	local backHover = frame.inside and backBox:containsPoint(frame.pointer)
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout)
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag)
	drawSilkKeycap(
		uiInkDraw,
		texts,
		backX,
		backY + 4,
		48,
		24,
		chapBackTag,
		backHover and PALETTE.rouge or PALETTE.silkDim,
		0.92,
		backHover
	)
	texts:put(
		"sm",
		self.chaptersFromPause and "返回暂停" or "返回标题",
		backX + 60,
		backY + 16,
		toColor(backHover and PALETTE.textBright or PALETTE.textMid),
		0,
		0.5,
		"Left",
		1.8,
		0.9,
		0.08
	)
	texts:put(
		"xs",
		chapFooter,
		w - marginX,
		backY + 16,
		toColor(PALETTE.textDim),
		1,
		0.5,
		"Right",
		1,
		0.76,
		0.08
	)
	if frame.click and backHover then
		self:emitSound("back")
		return back
	end
	local ____temp_12
	if frame.mode == "touch" then
		____temp_12 = hitStation >= 0 and hitStation == prevSelected
	else
		____temp_12 = hitStation >= 0
	end
	local stationConfirmed = ____temp_12
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then
		if museumHidden then
			self.chapterMuseumConfirm = true
			self.chapterMuseumConfirmSel = 1
			self:emitSound("confirm")
			self:resetInput()
			return {type = "none"}
		end
		self:emitSound("start")
		return {
			type = "jump",
			roomIndex = activeEntry.roomIndex,
			zoneIdx = activeEntry.zoneIdx,
			route = activeEntry.route,
			gatePreset = isGateHub and self.gatePreviewPreset or nil
		}
	end
	return {type = "none"}
end
function MenuRenderer.prototype.drawControls(self, dt, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, backLabel, canLaunchStage, allowReloadCheatSheet)
	if backLabel == nil then
		backLabel = "返回标题"
	end
	if canLaunchStage == nil then
		canLaunchStage = true
	end
	if allowReloadCheatSheet == nil then
		allowReloadCheatSheet = false
	end
	self.tutorialBook.modeTab = self.controlsTab
	self.tutorialBook.modeTabManual = self.controlsTabManual
	local res = self.tutorialBook:updateAndDraw(
		{
			dt = dt,
			left = frame.keys.left,
			right = frame.keys.right,
			up = frame.keys.up,
			down = frame.keys.down,
			confirm = frame.keys.confirm,
			back = frame.back,
			prevTab = frame.prevTab,
			nextTab = frame.nextTab,
			click = frame.click,
			rightClick = frame.rightClick,
			inside = frame.inside,
			pointer = frame.pointer,
			wheelY = frame.wheelY,
			swipeLeft = frame.swipeLeft,
			swipeRight = frame.swipeRight,
			mode = frame.mode,
			layout = frame.layout,
			safe = frame.safe,
			allowReloadCheatSheet = allowReloadCheatSheet
		},
		uiDraw,
		uiInkDraw,
		uiArt,
		uiGlow,
		texts,
		w,
		h,
		canLaunchStage,
		backLabel,
		function(kind) return self:emitSound(kind) end
	)
	self.controlsTab = self.tutorialBook.modeTab
	self.controlsTabManual = self.tutorialBook.modeTabManual
	if res == "back" then
		return {type = "backTitle"}
	end
	if res == "startTutorial" then
		return {type = "startTutorial"}
	end
	return {type = "none"}
end
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h)
	if frame.back then
		self:emitSound("back")
		return true
	end
	local target = getActiveTarget()
	local rows = target:settingsRows()
	local s = input.settings
	if self.settingsSelected >= #rows then
		self.settingsSelected = 0
	end
	uiDraw:drawRect(
		Rect(0, 0, w, h),
		Color(10, 12, 19, 206)
	)
	local marginX = math.max(
		96,
		56 + math.max(frame.safe.left, frame.safe.right)
	)
	local topHeadY = h - 52 - frame.safe.top * 0.35
	local topLineY = topHeadY - 28
	texts:put(
		"banner",
		target:settingsHeaderTitle(),
		marginX,
		topHeadY,
		toColor(PALETTE.textBright),
		0,
		0.5,
		"Left",
		4,
		0.96,
		0.1
	)
	local curSummary = target:settingsHeaderSummary(input.inputMode, s)
	texts:put(
		"xs",
		curSummary,
		marginX + 224,
		topHeadY - 4,
		toColor(PALETTE.amberCore),
		0,
		0.5,
		"Left",
		1.4,
		0.88,
		0.08
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"set_top_line",
		w * 0.5,
		topLineY,
		w - marginX * 2,
		PALETTE.silkDim,
		0.6,
		true,
		2
	)
	local panelW = math.min(760, w - marginX * 2)
	local panelX = (w - panelW) * 0.5
	local touchRows = frame.mode == "touch"
	local baseRowH = touchRows and 38 or 34
	local defaultStep = #rows <= 6 and 48 or (touchRows and 41 or 39)
	local topListY = topLineY - 12
	local footerClearY = 42 + frame.safe.bottom * 0.45 + 22
	local availListH = math.max(140, topListY - footerClearY)
	local rowStep = #rows > 0 and math.min(
		defaultStep,
		math.floor(availListH / #rows)
	) or defaultStep
	local rowH = math.min(
		baseRowH,
		math.max(25, rowStep - 4)
	)
	local firstY = topListY - rowH
	local boxes = {}
	local i = 0
	do
		i = 0
		while i < #rows do
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH)
			i = i + 1
		end
	end
	local decMinX = panelX + panelW - (touchRows and 286 or 210)
	local incMinX = panelX + panelW - (touchRows and 145 or 96)
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside)
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back"
	local prevSetSel = self.settingsSelected
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow)
	if self.settingsSelected ~= prevSetSel then
		self:emitSound("hover")
	end
	local function applyDelta(rowId, delta)
		local res = target:applySettingsDelta(rowId, delta, s, input)
		if res == "back" then
			self:emitSound("back")
			return true
		end
		if res == "audio" and self.onAudioSettingsChanged ~= nil then
			self:onAudioSettingsChanged(input)
		end
		if res == "assist" and self.onAssistSettingsChanged ~= nil then
			self:onAssistSettingsChanged(input)
		end
		if res == "control" and self.onControlSettingsChanged ~= nil then
			self:onControlSettingsChanged(input, rowId)
		end
		if res == "viewport" and self.onViewportSettingsChanged ~= nil then
			self:onViewportSettingsChanged(input)
		end
		if res == "display" then
			if self.onToggleFullscreen ~= nil then
				self:onToggleFullscreen()
			elseif canToggleFullscreen() then
				do
					pcall(function()
						App.fullScreen = not App.fullScreen
					end)
				end
			end
		end
		if res ~= "none" then
			self:emitSound("toggle")
		end
		return false
	end
	do
		i = 0
		while i < #rows do
			local row = rows[i + 1]
			local box = boxes[i + 1]
			local cy = box.y + box.height * 0.5
			local active = self.settingsSelected == i
			if active then
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4)
				drawSilkRibbon(
					uiDraw,
					uiArt,
					"set_rib_" .. tostring(i),
					panelX + panelW * 0.5,
					cy,
					panelW + 24,
					rowH,
					PALETTE.rougeSoft,
					0.48 * breathe,
					0
				)
				drawHairline(
					uiInkDraw,
					uiArt,
					"set_line_" .. tostring(i),
					panelX + panelW * 0.5,
					box.y + 3,
					panelW - 24,
					PALETTE.silkLine,
					0.42 * breathe,
					false,
					2
				)
				drawBlossomDot(
					uiInkDraw,
					uiArt,
					"set_dot_" .. tostring(i),
					panelX + 18,
					cy,
					14,
					PALETTE.rouge,
					0.96,
					4
				)
				fillRadialGlow(
					uiGlow,
					panelX + 18,
					cy,
					20,
					14,
					toColor(PALETTE.rouge, 24 * breathe),
					Color(182, 58, 56, 0),
					10
				)
			else
				drawBlossomDot(
					uiInkDraw,
					uiArt,
					"set_dot_" .. tostring(i),
					panelX + 18,
					cy,
					7,
					PALETTE.silkDim,
					0.42,
					3
				)
			end
			texts:put(
				"sm",
				row.title,
				panelX + 42,
				cy,
				toColor(active and PALETTE.textBright or PALETTE.textMid),
				0,
				0.5,
				"Left",
				active and 2.4 or 1.6,
				active and 1 or 0.88,
				0.08
			)
			local rawVal = target:settingsValueText(row.id, s, input.inputMode)
			local val = row.id == "aspectMode" and input:getStageViewport().isPortrait and rawVal .. "（横屏生效）" or rawVal
			if val ~= "" then
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore
				if frame.mode == "touch" then
					local decRect = Rect(decMinX, box.y + 2, 46, box.height - 4)
					local incRect = Rect(panelX + panelW - 50, box.y + 2, 46, box.height - 4)
					uiInkDraw:drawRect(
						decRect,
						hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165),
						0.9,
						toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125)
					)
					uiInkDraw:drawRect(
						incRect,
						hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165),
						0.9,
						toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125)
					)
					texts:put(
						"sm",
						"-",
						decRect.x + decRect.width * 0.5,
						cy,
						toColor(PALETTE.textBright),
						0.5,
						0.5,
						"Center",
						0.4,
						0.95,
						0.06
					)
					texts:put(
						"sm",
						"+",
						incRect.x + incRect.width * 0.5,
						cy,
						toColor(PALETTE.textBright),
						0.5,
						0.5,
						"Center",
						0.4,
						0.95,
						0.06
					)
					local valCenterX = (decRect.x + decRect.width + incRect.x) * 0.5
					texts:put(
						"sm",
						val,
						valCenterX,
						cy,
						toColor(valCol),
						0.5,
						0.5,
						"Center",
						0.8,
						active and 1 or 0.88,
						0.08
					)
				else
					if hoverDec then
						uiInkDraw:drawRect(
							Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8),
							toColor(PALETTE.rougeSoft, 90),
							0.8,
							toColor(PALETTE.amberCore, 165)
						)
					elseif hoverInc then
						uiInkDraw:drawRect(
							Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8),
							toColor(PALETTE.rougeSoft, 90),
							0.8,
							toColor(PALETTE.amberCore, 165)
						)
					end
					local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val
					texts:put(
						"sm",
						decorated,
						panelX + panelW - 24,
						cy,
						toColor(valCol),
						1,
						0.5,
						"Right",
						1,
						active and 1 or 0.86,
						0.08
					)
				end
			end
			i = i + 1
		end
	end
	local backY = 40 + frame.safe.bottom * 0.45
	local hint = target:settingsFooterHint(frame.mode, frame.layout)
	texts:put(
		"xs",
		hint,
		w * 0.5,
		backY + 14,
		toColor(PALETTE.textDim),
		0.5,
		0.5,
		"Center",
		1.2,
		0.84,
		0.08
	)
	local clampStepRowIds = {
		"masterVol",
		"bgmVol",
		"sfxVol",
		"voiceVol",
		"touchOpacity",
		"touchScale"
	}
	local function isClampStepRow(id)
		return __TS__ArrayIndexOf(clampStepRowIds, id) >= 0
	end
	if frame.rightClick then
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then
			self.settingsSelected = hoverRow
			applyDelta(rows[hoverRow + 1].id, -1)
			self:resetInput()
			return false
		end
		self:emitSound("back")
		return true
	end
	if wheelOnValueRow then
		self.settingsSelected = hoverRow
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1)
		self:resetInput()
		return false
	end
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1
	if hit >= 0 then
		self.settingsSelected = hit
		local rowId = rows[hit + 1].id
		local clickDelta = isClampStepRow(rowId) and 1 or 2
		if rowId ~= "back" then
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then
				clickDelta = -1
			elseif frame.pointer.x >= incMinX then
				clickDelta = 1
			end
		end
		if applyDelta(rowId, clickDelta) then
			return true
		end
		self:resetInput()
		return false
	end
	if frame.keys.left or frame.prevTab then
		local id = rows[self.settingsSelected + 1].id
		if id ~= "back" then
			applyDelta(id, -1)
			self:resetInput()
		end
		return false
	end
	if frame.keys.right or frame.nextTab then
		local id = rows[self.settingsSelected + 1].id
		if id ~= "back" then
			applyDelta(id, 1)
			self:resetInput()
		end
		return false
	end
	if frame.keys.confirm then
		local id = rows[self.settingsSelected + 1].id
		if applyDelta(
			id,
			isClampStepRow(id) and 1 or 2
		) then
			return true
		end
		self:resetInput()
		return false
	end
	return false
end
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots, isTutorialStage)
	if assistHintsEnabled == nil then
		assistHintsEnabled = true
	end
	if safeUi == nil then
		safeUi = ZERO_SAFE_INSETS
	end
	if isMaleRoguelike == nil then
		isMaleRoguelike = false
	end
	if showLedgerEntry == nil then
		showLedgerEntry = false
	end
	if canSaveSlots == nil then
		canSaveSlots = false
	end
	if isTutorialStage == nil then
		isTutorialStage = false
	end
	self.time = self.time + dt
	local frame = self:readFrame(input, uiScale, safeUi)
	if self.unsavedExit ~= nil then
		return self:drawUnsavedExit(
			self.unsavedExit,
			frame,
			uiDraw,
			uiInkDraw,
			uiArt,
			texts,
			w,
			h
		)
	end
	if self.pauseShowControls then
		local allowReload = isMaleRoguelike or input.settings.reloadTipSeen
		local ctrlAct = self:drawControls(
			dt,
			frame,
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			w,
			h,
			"返回暂停",
			false,
			allowReload
		)
		if ctrlAct.type == "backTitle" then
			self.pauseShowControls = false
			self:resetInput()
		end
		return {type = "none"}
	end
	if self.pauseShowSettings then
		if self:drawPauseSettings(
			frame,
			input,
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			w,
			h
		) then
			self.pauseShowSettings = false
			self:resetInput()
		end
		return {type = "none"}
	end
	if self.pauseShowSaves then
		local saveAct = self:drawSavesPanel(
			frame,
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			texts,
			w,
			h,
			true,
			canSaveSlots
		)
		if saveAct.type == "backPause" then
			self.pauseShowSaves = false
			self:resetInput()
			return {type = "none"}
		end
		if saveAct.type == "loadSlot" then
			self.pauseShowSaves = false
			return saveAct
		end
		return saveAct
	end
	if frame.back or frame.rightClick then
		self.pauseShowControls = false
		self.pauseShowSettings = false
		self.pauseShowSaves = false
		self:emitSound("pauseClose")
		return {type = "resume"}
	end
	local allowFs = canToggleFullscreen()
	local allowQuit = canQuitApp()
	local pauseItems = __TS__ArrayFilter(
		PAUSE_ITEMS,
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) and (not isTutorialStage or item.id ~= "saves") end
	)
	if self.pauseSelected >= #pauseItems then
		self.pauseSelected = 0
	end
	uiDraw:drawRect(
		Rect(0, 0, w, h),
		Color(8, 10, 16, 102)
	)
	fillHGradRect(
		uiDraw,
		0,
		0,
		w * 0.27 + frame.safe.left,
		h,
		Color(9, 11, 18, 232),
		Color(10, 13, 21, 198)
	)
	fillHGradRect(
		uiDraw,
		w * 0.27 + frame.safe.left,
		0,
		w * 0.21,
		h,
		Color(10, 13, 21, 198),
		Color(10, 13, 21, 0)
	)
	local menuX = 110 + frame.safe.left * 0.6
	local veryCompact = #pauseItems >= 10
	local compact = #pauseItems > 8
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35
	uiArt:tryPlace(
		"ink_vstream",
		"pause_vstream",
		menuX - 32,
		h * 0.5,
		34,
		h * 0.78,
		{
			color = toColor(PALETTE.silkDim),
			opacity = 0.48,
			layer = 1
		}
	)
	drawMistCurve(
		uiArt,
		"pause_mist",
		menuX + 118,
		headY - 8,
		290,
		72,
		PALETTE.jadeMist,
		0.2,
		-1
	)
	texts:put(
		"banner",
		"暂歇",
		menuX + 16,
		headY,
		toColor(PALETTE.textBright),
		0,
		0.5,
		"Left",
		10,
		0.98,
		0.1
	)
	texts:put(
		"xs",
		"月夜暂驻 · 卷页留痕",
		menuX + 18,
		headY - 36,
		toColor(PALETTE.textDim),
		0,
		0.5,
		"Left",
		2,
		0.8,
		0.08
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"pause_div",
		menuX + 124,
		headY - 56,
		240,
		PALETTE.silkDim,
		0.58,
		true,
		2
	)
	local touchPause = frame.mode == "touch"
	local rowStep = veryCompact and (touchPause and 39 or 37) or (compact and 42 or 46)
	local rowH = veryCompact and (touchPause and 36 or 32) or (compact and (touchPause and 40 or 36) or 38)
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120)
	local boxes = {}
	local i = 0
	do
		i = 0
		while i < #pauseItems do
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH)
			i = i + 1
		end
	end
	local prevPauseSel = self.pauseSelected
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame)
	if self.pauseSelected ~= prevPauseSel then
		self:emitSound("hover")
	end
	do
		i = 0
		while i < #pauseItems do
			local iy = boxes[i + 1].y
			local active = self.pauseSelected == i
			local cy = iy + rowH * 0.5
			local shiftX = active and 10 or 0
			local item = pauseItems[i + 1]
			local label = item.zh
			if item.id == "retry" and isTutorialStage then
				label = "重练当前小节"
			elseif item.id == "chapters" and isTutorialStage then
				label = "跳过当前小节"
			elseif item.id == "retry" and isMaleRoguelike then
				label = "重开本轮护送"
			elseif item.id == "assist" then
				label = assistHintsEnabled and "游戏辅助：开" or "游戏辅助：关"
			elseif item.id == "fullscreen" then
				label = App.fullScreen and "显示：全屏" or "显示：窗口"
			elseif item.id == "settings" then
				label = getActiveTarget():settingsPauseLabel(input.settings)
			end
			if active then
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4)
				drawSilkRibbon(
					uiDraw,
					uiArt,
					"pause_rib_" .. tostring(i),
					menuX + 116,
					cy,
					282,
					rowH,
					PALETTE.rougeSoft,
					0.54 * breathe,
					0
				)
				drawHairline(
					uiInkDraw,
					uiArt,
					"pause_line_" .. tostring(i),
					menuX + 106,
					iy + 3,
					210,
					PALETTE.silkLine,
					0.42 * breathe,
					false,
					2
				)
				drawBlossomDot(
					uiInkDraw,
					uiArt,
					"pause_dot_" .. tostring(i),
					menuX + 12,
					cy,
					15,
					PALETTE.rouge,
					0.96,
					4
				)
				fillRadialGlow(
					uiGlow,
					menuX + 12,
					cy,
					22,
					16,
					toColor(PALETTE.rouge, 26 * breathe),
					Color(182, 58, 56, 0),
					10
				)
			else
				drawBlossomDot(
					uiInkDraw,
					uiArt,
					"pause_dot_" .. tostring(i),
					menuX + 12,
					cy,
					8,
					PALETTE.silkDim,
					0.4,
					3
				)
			end
			texts:put(
				compact and "sm" or "md",
				label,
				menuX + 32 + shiftX,
				cy,
				toColor(active and PALETTE.textBright or PALETTE.textMid),
				0,
				0.5,
				"Left",
				active and 3.4 or 2.2,
				active and 1 or 0.88,
				0.1
			)
			i = i + 1
		end
	end
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout)
	texts:put(
		"xs",
		pauseFooter,
		menuX + 12,
		38 + frame.safe.bottom * 0.4,
		toColor(PALETTE.textDim),
		0,
		0.5,
		"Left",
		1.2,
		0.86,
		0.08
	)
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1
	if hit >= 0 or frame.keys.confirm then
		local idx = hit >= 0 and hit or self.pauseSelected
		local id = pauseItems[idx + 1].id
		if id == "controls" then
			self.tutorialBook:reset(frame.mode)
			self.controlsTab = self.tutorialBook.modeTab
			self.controlsTabManual = false
			self.pauseShowControls = true
			self:emitSound("confirm")
			self:resetInput()
			return {type = "none"}
		end
		if id == "settings" then
			self:openPauseSettings()
			self:emitSound("confirm")
			return {type = "none"}
		end
		if id == "saves" then
			self:openSaves(true)
			self:emitSound("confirm")
			return {type = "none"}
		end
		if id == "ledger" then
			if onOpenLedger ~= nil then
				onOpenLedger()
			end
			self.pauseShowControls = false
			self.pauseShowSettings = false
			self:emitSound("confirm")
			return {type = "resume"}
		end
		if id == "assist" then
			if onToggleAssist ~= nil then
				onToggleAssist()
			end
			self:emitSound("toggle")
			self:resetInput()
			return {type = "none"}
		end
		if id == "fullscreen" then
			self:emitSound("toggle")
			self:resetInput()
			return {type = "toggleFullscreen"}
		end
		self.pauseShowControls = false
		self.pauseShowSettings = false
		if id == "resume" then
			self:emitSound("pauseClose")
			return {type = "resume"}
		end
		if id == "retry" then
			self:emitSound("confirm")
			return {type = isTutorialStage and "tutorialResetStep" or "retry"}
		end
		if id == "chapters" then
			self:emitSound("confirm")
			return {type = isTutorialStage and "tutorialSkipStep" or "openChapters"}
		end
		if id == "quit" then
			self:emitSound("back")
			return {type = "quit"}
		end
		self:emitSound("back")
		return {type = "toTitle"}
	end
	return {type = "none"}
end
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h)
	if frame.back or frame.rightClick then
		self:emitSound("back")
		return {type = "backTitle"}
	end
	uiDraw:drawRect(
		Rect(0, 0, w, h),
		Color(7, 9, 15, 214)
	)
	local cx = w * 0.5
	local reunion = self.epilogueEnding == "reunion"
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan
	drawMistCurve(
		uiArt,
		"ep_mist",
		cx,
		h * 0.62,
		620,
		120,
		accentCol,
		0.2,
		0
	)
	fillRadialGlow(
		uiGlow,
		cx,
		h * 0.68,
		220,
		140,
		toColor(accentCol, 28),
		Color(10, 14, 22, 0),
		18
	)
	local titleY = h * 0.72
	texts:put(
		"title",
		"向西守望",
		cx - 18,
		titleY,
		toColor(PALETTE.textBright),
		0.5,
		0.5,
		"Center",
		12,
		0.98,
		0.12
	)
	drawLoneSeal(
		uiInkDraw,
		uiArt,
		texts,
		"ep_seal",
		cx + 148,
		titleY - 2,
		24,
		46,
		"守",
		"望",
		PALETTE.sealRed,
		PALETTE.sealText,
		0.94,
		4
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"ep_div",
		cx,
		titleY - 46,
		360,
		PALETTE.silkDim,
		0.62,
		true,
		2
	)
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯"
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。"
	texts:put(
		"md",
		endingTitle,
		cx,
		titleY - 76,
		toColor(PALETTE.amberCore),
		0.5,
		0.5,
		"Center",
		3.2,
		0.96,
		0.08
	)
	texts:put(
		"sm",
		verse,
		cx,
		titleY - 114,
		toColor(PALETTE.textMid),
		0.5,
		0.5,
		"Center",
		1,
		0.92,
		0.08
	)
	if self.epilogueBothCleared then
		drawSilkVeil(
			uiDraw,
			uiArt,
			"ep_well_veil",
			cx,
			titleY - 152,
			560,
			30,
			PALETTE.inkWarm,
			0.68,
			0
		)
		texts:put(
			"xs",
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光",
			cx,
			titleY - 152,
			toColor(PALETTE.cyanCore),
			0.5,
			0.5,
			"Center",
			1,
			0.9,
			0.08
		)
	end
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}}
	local btnW = 286
	local btnH = 44
	local gap = 14
	local baseY = math.max(150, h * 0.34)
	local boxes = {}
	local i = 0
	do
		i = 0
		while i < #items do
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH)
			i = i + 1
		end
	end
	local prevEpSel = self.epilogueSelected
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame)
	if self.epilogueSelected ~= prevEpSel then
		self:emitSound("hover")
	end
	do
		i = 0
		while i < #items do
			local box = boxes[i + 1]
			local active = self.epilogueSelected == i
			local cy = box.y + box.height * 0.5
			if active then
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4)
				drawSilkRibbon(
					uiDraw,
					uiArt,
					"ep_rib_" .. tostring(i),
					cx,
					cy,
					btnW + 24,
					btnH,
					PALETTE.rougeSoft,
					0.62 * breathe,
					0
				)
				drawHairline(
					uiInkDraw,
					uiArt,
					"ep_line_" .. tostring(i),
					cx,
					box.y + 3,
					btnW - 44,
					PALETTE.silkLine,
					0.48 * breathe,
					false,
					2
				)
				drawBlossomDot(
					uiInkDraw,
					uiArt,
					"ep_dot_" .. tostring(i),
					box.x + 22,
					cy,
					13,
					PALETTE.rouge,
					0.96,
					4
				)
			else
				drawSilkVeil(
					uiDraw,
					uiArt,
					"ep_idle_" .. tostring(i),
					cx,
					cy,
					btnW,
					btnH - 2,
					PALETTE.inkWash,
					0.58,
					0
				)
				drawBlossomDot(
					uiInkDraw,
					uiArt,
					"ep_dot_" .. tostring(i),
					box.x + 22,
					cy,
					8,
					PALETTE.silkDim,
					0.42,
					3
				)
			end
			texts:put(
				"sm",
				items[i + 1].zh,
				cx + 6,
				cy,
				toColor(active and PALETTE.textBright or PALETTE.textMid),
				0.5,
				0.5,
				"Center",
				active and 2.6 or 1.6,
				active and 1 or 0.88,
				0.08
			)
			i = i + 1
		end
	end
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout)
	texts:put(
		"xs",
		footer,
		cx,
		38 + frame.safe.bottom * 0.4,
		toColor(PALETTE.textDim),
		0.5,
		0.5,
		"Center",
		1.2,
		0.84,
		0.08
	)
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1
	if hit >= 0 or frame.keys.confirm then
		local idx = hit >= 0 and hit or self.epilogueSelected
		local id = items[idx + 1].id
		if id == "history" then
			self:emitSound("confirm")
			return {type = "openHistory"}
		end
		if id == "replay" then
			self:emitSound("start")
			return {type = "replayStory"}
		end
		self:emitSound("back")
		return {type = "backTitle"}
	end
	return {type = "none"}
end
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h)
	if frame.back or frame.rightClick then
		self:emitSound("back")
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"}
	end
	local total = #HISTORY_CARDS
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 or frame.swipeRight then
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total
		self:emitSound("toggle")
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 or frame.swipeLeft then
		self.historyCardIndex = (self.historyCardIndex + 1) % total
		self:emitSound("toggle")
	end
	local card = HISTORY_CARDS[self.historyCardIndex + 1]
	uiDraw:drawRect(
		Rect(0, 0, w, h),
		Color(7, 9, 15, 206)
	)
	local cx = w * 0.5
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860)
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500)
	local px = cx - pageW * 0.5
	local py = (h - pageH) * 0.5 + 14
	local midY = py + pageH * 0.5
	uiArt:tryPlace(
		"ink_frame_mask",
		"hist_shadow",
		cx,
		midY - 6,
		pageW + 52,
		pageH + 46,
		{
			color = toColor(PALETTE.voidDark),
			opacity = 0.84,
			layer = -1
		}
	)
	if not uiArt:tryPlace(
		"ink_song_paper",
		"hist_paper",
		cx,
		midY,
		pageW,
		pageH,
		{opacity = 0.98, layer = 1}
	) then
		uiDraw:drawRect(
			Rect(px, py, pageW, pageH),
			toColor(PALETTE.xuanPaper, 248),
			1,
			toColor(PALETTE.silkDim, 180)
		)
	end
	fillRadialGlow(
		uiGlow,
		cx,
		midY + 40,
		260,
		140,
		Color(236, 224, 202, 16),
		Color(236, 224, 202, 0),
		14
	)
	local inX = px + 42
	local inY = py + 32
	local inW = pageW - 84
	local inH = pageH - 64
	local redSilk = toColor(PALETTE.rouge, 118)
	local redSilkFaint = toColor(PALETTE.rouge, 58)
	uiInkDraw:drawRect(
		Rect(inX, inY, inW, inH),
		Color(0, 0, 0, 0),
		0.95,
		redSilk
	)
	uiInkDraw:drawRect(
		Rect(inX + 4, inY + 4, inW - 8, inH - 8),
		Color(0, 0, 0, 0),
		0.55,
		redSilkFaint
	)
	local headY = inY + inH - 30
	texts:put(
		"md",
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title,
		inX + 20,
		headY,
		toColor(PALETTE.xuanInk),
		0,
		0.5,
		"Left",
		2,
		0.96,
		0
	)
	texts:put(
		"xs",
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total),
		inX + inW - 20,
		headY,
		toColor(PALETTE.rouge),
		1,
		0.5,
		"Right",
		1.8,
		0.88,
		0
	)
	uiInkDraw:drawSegment(
		Vec2(inX + 14, headY - 22),
		Vec2(inX + inW - 14, headY - 22),
		0.85,
		redSilk
	)
	texts:put(
		"xs",
		card.subtitle,
		inX + 20,
		headY - 42,
		toColor(PALETTE.xuanInkSub),
		0,
		0.5,
		"Left",
		1.4,
		0.86,
		0
	)
	local function wrapZh(src, maxUnits)
		local out = {}
		local buf = ""
		local units = 0
		local ci = 0
		while ci < #src do
			local b = __TS__StringCharCodeAt(src, ci)
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4))
			local ch = __TS__StringSlice(src, ci, ci + step)
			local u = b < 128 and 0.56 or 1.02
			if units + u > maxUnits and buf ~= "" then
				out[#out + 1] = buf
				buf = ch
				units = u
			else
				buf = buf .. ch
				units = units + u
			end
			ci = ci + step
		end
		if buf ~= "" then
			out[#out + 1] = buf
		end
		return out
	end
	local charsPerLine = math.max(
		24,
		math.floor((inW - 44) / 20)
	)
	local cursorY = headY - 76
	local pi = 0
	do
		pi = 0
		while pi < #card.paragraphs do
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine)
			local li = 0
			do
				li = 0
				while li < #lines do
					texts:put(
						"sm",
						lines[li + 1],
						inX + 22,
						cursorY,
						toColor(PALETTE.xuanInk),
						0,
						0.5,
						"Left",
						0.6,
						0.94,
						0
					)
					cursorY = cursorY - 30
					li = li + 1
				end
			end
			cursorY = cursorY - 12
			pi = pi + 1
		end
	end
	local footY = inY + 26
	uiInkDraw:drawSegment(
		Vec2(inX + 14, footY + 20),
		Vec2(inX + inW - 14, footY + 20),
		0.6,
		redSilkFaint
	)
	texts:put(
		"xs",
		card.footnote,
		inX + 20,
		footY,
		toColor(PALETTE.xuanInkSub),
		0,
		0.5,
		"Left",
		0.4,
		0.84,
		0
	)
	local touchNav = frame.mode == "touch"
	local navH = touchNav and 44 or 34
	local navW = touchNav and 152 or 132
	local navY = math.max(24, py - (navH + 12))
	local prevBox = Rect(cx - navW - 158, navY, navW, navH)
	local nextBox = Rect(cx + 158, navY, navW, navH)
	local backBox = Rect(cx - 94, navY, 188, navH)
	local function drawNavBtn(box, tag, label)
		local hover = frame.inside and box:containsPoint(frame.pointer)
		drawSilkVeil(
			uiDraw,
			uiArt,
			"hist_btn_" .. tag,
			box.x + box.width * 0.5,
			box.y + box.height * 0.5,
			box.width,
			box.height,
			hover and PALETTE.rougeSoft or PALETTE.inkWash,
			hover and 0.86 or 0.72,
			2
		)
		texts:put(
			"xs",
			label,
			box.x + box.width * 0.5,
			box.y + box.height * 0.5,
			toColor(hover and PALETTE.textBright or PALETTE.textMid),
			0.5,
			0.5,
			"Center",
			1.4,
			0.94,
			0.08
		)
		return hover and frame.click
	end
	if drawNavBtn(prevBox, "prev", "上一篇") then
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total
		self:emitSound("toggle")
	end
	if drawNavBtn(nextBox, "next", "下一篇") then
		self.historyCardIndex = (self.historyCardIndex + 1) % total
		self:emitSound("toggle")
	end
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then
		self:emitSound("back")
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"}
	end
	if frame.keys.confirm then
		if self.historyCardIndex + 1 < total then
			self.historyCardIndex = self.historyCardIndex + 1
			self:emitSound("toggle")
		else
			self:emitSound("back")
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"}
		end
	end
	return {type = "none"}
end
return ____exports
