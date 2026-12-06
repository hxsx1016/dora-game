-- [ts]: menus.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayFindIndex = ____lualib.__TS__ArrayFindIndex -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__StringSlice = ____lualib.__TS__StringSlice -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 11
local App = ____Dora.App -- 11
local Color = ____Dora.Color -- 11
local Rect = ____Dora.Rect -- 11
local Vec2 = ____Dora.Vec2 -- 11
local ____rooms = require("Script.watch.rooms") -- 12
local ROOMS = ____rooms.ROOMS -- 12
local roomIndexByKey = ____rooms.roomIndexByKey -- 12
local ____controls_config = require("Script.watch.controls_config") -- 15
local saveControlSettings = ____controls_config.saveControlSettings -- 15
local ____tutorial_book = require("Script.watch.fe.ui.tutorial_book") -- 16
local TutorialBookRenderer = ____tutorial_book.TutorialBookRenderer -- 16
local ____save = require("Script.watch.save") -- 17
local formatPlayDuration = ____save.formatPlayDuration -- 20
local formatSavedAt = ____save.formatSavedAt -- 21
local listSaveSlots = ____save.listSaveSlots -- 22
local ____platform = require("Script.watch.platform") -- 24
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS -- 26
local canQuitApp = ____platform.canQuitApp -- 27
local canToggleFullscreen = ____platform.canToggleFullscreen -- 28
local getReleaseConfig = ____platform.getReleaseConfig -- 29
local ____target = require("Script.watch.target") -- 31
local getActiveTarget = ____target.getActiveTarget -- 31
local ____dialogues = require("Script.watch.dialogues") -- 32
local HISTORY_CARDS = ____dialogues.HISTORY_CARDS -- 32
local ____text_layout = require("Script.watch.fe.ui.text_layout") -- 34
local wrapBlock = ____text_layout.wrapBlock -- 34
local ____assets = require("Script.watch.fe.assets") -- 35
local ASSET_SLOTS = ____assets.ASSET_SLOTS -- 35
local ____theme = require("Script.watch.fe.theme") -- 37
local PALETTE = ____theme.PALETTE -- 38
local drawBlossomDot = ____theme.drawBlossomDot -- 40
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 41
local drawHairline = ____theme.drawHairline -- 42
local drawLoneSeal = ____theme.drawLoneSeal -- 43
local drawMistCurve = ____theme.drawMistCurve -- 44
local drawSilkKeycap = ____theme.drawSilkKeycap -- 45
local drawSilkRibbon = ____theme.drawSilkRibbon -- 46
local drawSilkVeil = ____theme.drawSilkVeil -- 47
local fillHGradRect = ____theme.fillHGradRect -- 48
local fillRadialGlow = ____theme.fillRadialGlow -- 49
local fillVGradRect = ____theme.fillVGradRect -- 50
local themeOf = ____theme.themeOf -- 51
local toColor = ____theme.toColor -- 52
local visualTextWidth = ____theme.visualTextWidth -- 53
local TITLE_ITEMS = { -- 98
	{id = "start", zh = "开始游戏"}, -- 99
	{id = "chapters", zh = "选择章节"}, -- 100
	{id = "controls", zh = "新手教程"}, -- 101
	{id = "saves", zh = "读取存档"}, -- 102
	{id = "settings", zh = "游戏设置"}, -- 103
	{id = "quit", zh = "退出游戏"} -- 104
} -- 104
local CHAPTER_BLUEPRINTS = { -- 155
	{ -- 157
		key = "city_night", -- 158
		zoneIdx = 0, -- 158
		track = "common", -- 158
		col = 0, -- 158
		visualMode = "2d", -- 158
		actCodeOverride = "序章", -- 159
		titleOverride = "序章 · 周宅夜起", -- 160
		shortNameOverride = "周宅夜起", -- 161
		lineTagOverride = "共通", -- 162
		volumeTagOverride = "共通篇 · 孤城夜行", -- 162
		whisperOverride = "周戍交付宁村所铜腰牌与家书，推门步入火光映照的青石院。", -- 163
		ruleHint = "无缝长卷起点：从屋内交托一镜走穿西市、官仓直抵北城门，血量全程继承。", -- 164
		previewSlotOverride = "bgFar_prologue" -- 165
	}, -- 165
	{ -- 167
		key = "city_night", -- 168
		zoneIdx = 1, -- 168
		track = "common", -- 168
		col = 2, -- 168
		visualMode = "2d", -- 168
		actCodeOverride = "城中·一", -- 169
		titleOverride = "城中 · 西市街市", -- 170
		shortNameOverride = "西市街市", -- 171
		lineTagOverride = "共通", -- 172
		volumeTagOverride = "共通篇 · 孤城夜行", -- 172
		whisperOverride = "酒旗与干货布招在夜风里翻飞，兄妹借摊架穿出西市。", -- 173
		ruleHint = "无缝长卷中段：清开商铺街流寇后直通牌楼过道与官仓，无切房黑屏。", -- 174
		previewSlotOverride = "bgFar_crossroad_drygoods" -- 175
	}, -- 175
	{ -- 177
		key = "city_night", -- 178
		zoneIdx = 2, -- 178
		track = "common", -- 178
		col = 4, -- 178
		visualMode = "2d", -- 178
		actCodeOverride = "城中·二", -- 179
		titleOverride = "城中 · 牌楼官仓", -- 180
		shortNameOverride = "牌楼官仓", -- 181
		lineTagOverride = "共通", -- 182
		volumeTagOverride = "共通篇 · 孤城夜行", -- 182
		whisperOverride = "断门闩、推红布粮车护住小满，穿过官仓直抵北城门下。", -- 183
		ruleHint = "无缝长卷后段：推车破门后无缝步入北城门广场，保持满血可进双人线。", -- 184
		previewSlotOverride = "bgFar_granary" -- 185
	}, -- 185
	{ -- 187
		key = "city_night", -- 188
		zoneIdx = 3, -- 188
		track = "common", -- 188
		col = 6, -- 188
		visualMode = "2d", -- 188
		isHub = true, -- 188
		actCodeOverride = "分叉枢纽", -- 189
		titleOverride = "城门 · 四十五秒", -- 190
		shortNameOverride = "北城门", -- 191
		lineTagOverride = "分叉枢纽", -- 192
		volumeTagOverride = "共通终章 · 血量分叉枢纽", -- 192
		whisperOverride = "摇起绞盘、死守四十五秒；城门升起之时，生死去路由此分岔。", -- 193
		ruleHint = "分叉判定：守满 45 秒结束时满血(≥80%)入双人 2D 线，受伤(<80%)入小满 3D 线。", -- 194
		previewSlotOverride = "bgFar_gate" -- 195
	}, -- 195
	{ -- 198
		key = "north_road", -- 199
		zoneIdx = 0, -- 199
		track = "soldier", -- 199
		col = 0, -- 199
		visualMode = "2d", -- 199
		actCodeOverride = "双人·一", -- 200
		titleOverride = "北道 · 城外入山", -- 201
		shortNameOverride = "城外北道", -- 202
		lineTagOverride = "双人线", -- 203
		volumeTagOverride = "双人同行线 · 北山长道", -- 203
		whisperOverride = "回身牵起小满的手出北门，踏上山阶即背起她边护边退。", -- 204
		ruleHint = "分支条件：城门满血(≥80%)牵手出城，一镜走穿城外山阶、风灯棚与破晓绝壁。", -- 205
		previewSlotOverride = "bgFar_outside" -- 206
	}, -- 206
	{ -- 208
		key = "north_road", -- 209
		zoneIdx = 1, -- 209
		track = "soldier", -- 209
		col = 2, -- 209
		visualMode = "2d", -- 209
		actCodeOverride = "双人·二", -- 210
		titleOverride = "北道 · 山腰风灯棚", -- 211
		shortNameOverride = "山腰风灯棚", -- 212
		lineTagOverride = "双人线", -- 213
		volumeTagOverride = "双人同行线 · 北山长道", -- 213
		whisperOverride = "暂歇风灯棚下，与小满言明去处并在工台改制护身火铳。", -- 214
		ruleHint = "分支条件：山腰歇脚互动对话后可在工台改制长铳，章节直达已预置材料。", -- 215
		previewSlotOverride = "slide_m02_lantern_gun" -- 216
	}, -- 216
	{ -- 218
		key = "north_road", -- 219
		zoneIdx = 2, -- 219
		track = "soldier", -- 219
		col = 4, -- 219
		visualMode = "2d", -- 219
		actCodeOverride = "双人·三", -- 220
		titleOverride = "北道 · 破晓绝壁", -- 221
		shortNameOverride = "破晓绝壁", -- 222
		lineTagOverride = "双人线", -- 223
		volumeTagOverride = "双人同行线 · 北山长道", -- 223
		whisperOverride = "东天渐白、北塔西窗灯火近在眼前，闯过最后一程山道。", -- 224
		ruleHint = "分支条件：城门满血(≥80%)开启，闯过破晓绝壁即可抵达「北塔·团圆」。", -- 225
		previewSlotOverride = "bgFar_escort_ridge" -- 226
	}, -- 226
	{ -- 228
		key = "tower", -- 229
		track = "soldier", -- 229
		col = 6, -- 229
		visualMode = "2d", -- 229
		route = "soldier", -- 229
		isEnding = true, -- 229
		titleOverride = "终章 · 北塔团圆", -- 230
		shortNameOverride = "北塔·团圆", -- 231
		lineTagOverride = "双人终章", -- 232
		volumeTagOverride = "双人同行线 · 终章", -- 233
		whisperOverride = "兄妹并肩跨过塔门，两行姓名同落登记簿。", -- 234
		ruleHint = "双人线结局（2D 像素）：正式局由此线抵达北塔，即记入「团圆」通关档案。", -- 235
		previewSlotOverride = "slide_tower_room_m03_warm" -- 236
	}, -- 236
	{ -- 239
		key = "outside", -- 240
		track = "child", -- 240
		col = 0, -- 240
		visualMode = "3d", -- 240
		lineTagOverride = "小满线", -- 241
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 241
		ruleHint = "分支条件：城门守点结束血量 < 80%（默认掉血即入），视角切换为真 3D。" -- 242
	}, -- 242
	{ -- 244
		key = "village", -- 245
		track = "child", -- 245
		col = 2, -- 245
		visualMode = "3d", -- 245
		lineTagOverride = "小满线", -- 246
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 246
		ruleHint = "分支条件：城门受伤(<80%)进入小满 3D 独行线，掷瓶引响潜过夜村。" -- 247
	}, -- 247
	{ -- 249
		key = "forest", -- 250
		track = "child", -- 250
		col = 4, -- 250
		visualMode = "3d", -- 250
		lineTagOverride = "小满线", -- 251
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 251
		ruleHint = "分支条件：城门受伤(<80%)进入小满 3D 独行线，伏草听风避犬前行。" -- 252
	}, -- 252
	{ -- 254
		key = "tower", -- 255
		track = "child", -- 255
		col = 6, -- 255
		visualMode = "3d", -- 255
		route = "child", -- 255
		isEnding = true, -- 255
		titleOverride = "终章 · 北塔留灯", -- 256
		shortNameOverride = "北塔·留灯", -- 257
		lineTagOverride = "小满终章", -- 258
		volumeTagOverride = "小满独行线 · 终章", -- 259
		whisperOverride = "孤身叩响北塔门，西窗留一盏向西的灯。", -- 260
		ruleHint = "小满线结局（真 3D）：正式局由此线抵达北塔，即记入「留灯」通关档案。", -- 261
		previewSlotOverride = "slide_tower_room_f03_lit" -- 262
	}, -- 262
	{ -- 265
		key = "museum", -- 266
		track = "extra", -- 266
		col = 7, -- 266
		visualMode = "2d", -- 266
		isMuseum = true, -- 266
		titleOverride = "番外 · 博物馆西厅", -- 267
		shortNameOverride = "博物馆", -- 268
		lineTagOverride = "双通关番外", -- 269
		volumeTagOverride = "双结局汇流 · 番外", -- 270
		whisperOverride = "玻璃柜静立晨光之中，那枚宁村所铜腰牌仍在等待回响。", -- 271
		previewSlotOverride = "bgFar_museum" -- 272
	} -- 272
} -- 272
local CHAPTERS = (function() -- 276
	local out = {} -- 277
	local i = 0 -- 278
	do -- 278
		i = 0 -- 279
		while i < #CHAPTER_BLUEPRINTS do -- 279
			local bp = CHAPTER_BLUEPRINTS[i + 1] -- 280
			local idx = roomIndexByKey(bp.key) -- 281
			if idx >= 0 and ROOMS[idx + 1] ~= nil then -- 281
				out[#out + 1] = { -- 283
					room = ROOMS[idx + 1], -- 284
					roomIndex = idx, -- 285
					zoneIdx = bp.zoneIdx, -- 286
					track = bp.track, -- 287
					col = bp.col, -- 288
					route = bp.route, -- 289
					visualMode = bp.visualMode, -- 290
					isHub = bp.isHub, -- 291
					isEnding = bp.isEnding, -- 292
					isMuseum = bp.isMuseum, -- 293
					actCodeOverride = bp.actCodeOverride, -- 294
					titleOverride = bp.titleOverride, -- 295
					shortNameOverride = bp.shortNameOverride, -- 296
					lineTagOverride = bp.lineTagOverride, -- 297
					volumeTagOverride = bp.volumeTagOverride, -- 298
					whisperOverride = bp.whisperOverride, -- 299
					ruleHint = bp.ruleHint, -- 300
					previewSlotOverride = bp.previewSlotOverride -- 301
				} -- 301
			end -- 301
			i = i + 1 -- 279
		end -- 279
	end -- 279
	return out -- 305
end)() -- 276
local COMMON_START = 0 -- 308
local GATE_CHAPTER_IDX = __TS__ArrayFindIndex( -- 309
	CHAPTERS, -- 309
	function(____, c) return c.isHub == true end -- 309
) -- 309
local SOLDIER_START = __TS__ArrayFindIndex( -- 310
	CHAPTERS, -- 310
	function(____, c) return c.track == "soldier" end -- 310
) -- 310
local SOLDIER_END_IDX = __TS__ArrayFindIndex( -- 311
	CHAPTERS, -- 311
	function(____, c) return c.track == "soldier" and c.isEnding == true end -- 311
) -- 311
local CHILD_START = __TS__ArrayFindIndex( -- 312
	CHAPTERS, -- 312
	function(____, c) return c.track == "child" end -- 312
) -- 312
local CHILD_END_IDX = __TS__ArrayFindIndex( -- 313
	CHAPTERS, -- 313
	function(____, c) return c.track == "child" and c.isEnding == true end -- 313
) -- 313
local MUSEUM_CHAPTER_IDX = __TS__ArrayFindIndex( -- 314
	CHAPTERS, -- 314
	function(____, c) return c.isMuseum == true end -- 314
) -- 314
local PAUSE_ITEMS = { -- 317
	{id = "resume", zh = "继续游戏"}, -- 318
	{id = "retry", zh = "重试检查点"}, -- 319
	{id = "controls", zh = "新手教程"}, -- 320
	{id = "assist", zh = "游戏辅助：开"}, -- 321
	{id = "fullscreen", zh = "显示：窗口"}, -- 322
	{id = "chapters", zh = "选择章节"}, -- 323
	{id = "title", zh = "返回标题"}, -- 324
	{id = "quit", zh = "退出游戏"}, -- 325
	{id = "settings", zh = "操控设置"}, -- 326
	{id = "ledger", zh = "行军札记"}, -- 327
	{id = "saves", zh = "存取档案"} -- 328
} -- 328
local VERTICAL_TITLE = {"向", "西", "守", "望"} -- 331
local EPIGRAPH_RIGHT = { -- 332
	"城", -- 332
	"破", -- 332
	"那", -- 332
	"天", -- 332
	"", -- 332
	"他", -- 332
	"留", -- 332
	"下", -- 332
	"断", -- 332
	"后" -- 332
} -- 332
local EPIGRAPH_LEFT = { -- 333
	"她", -- 333
	"独", -- 333
	"自", -- 333
	"走", -- 333
	"向", -- 333
	"北", -- 333
	"塔" -- 333
} -- 333
local function hitIndex(boxes, pointer, inside) -- 363
	if not inside then -- 363
		return -1 -- 365
	end -- 365
	return __TS__ArrayFindIndex( -- 367
		boxes, -- 367
		function(____, box) return box:containsPoint(pointer) end -- 367
	) -- 367
end -- 363
local function computeChapterLayout(w, h, safe) -- 398
	local extraH = math.max(0, h - 720) -- 399
	local marginX = math.max( -- 400
		80, -- 400
		48 + math.max(safe.left, safe.right) -- 400
	) -- 400
	local usableW = math.max(640, w - marginX * 2) -- 401
	local headerW = math.min( -- 402
		174, -- 402
		math.max(142, usableW * 0.16) -- 402
	) -- 402
	local extraColW = math.min( -- 403
		112, -- 403
		math.max(84, usableW * 0.1) -- 403
	) -- 403
	local headerX = marginX -- 404
	local spineX = headerX + headerW + 14 -- 405
	local trackX0 = spineX + 46 -- 406
	local trackX1 = w - marginX - extraColW - 14 -- 407
	local stepX = (trackX1 - trackX0) / 6 -- 408
	local museumX = w - marginX - extraColW * 0.36 -- 409
	local joinX = trackX1 + (museumX - trackX1) * 0.48 -- 410
	local mapShiftY = extraH * 0.26 + safe.bottom * 0.35 -- 412
	local row2Y = 132 + mapShiftY -- 413
	local row1Y = 216 + mapShiftY -- 414
	local row0Y = 302 + mapShiftY -- 415
	local conduitY = 260 + mapShiftY -- 416
	local museumY = (row1Y + row2Y) * 0.5 -- 417
	local veilY = row2Y - 46 -- 418
	local veilH = row0Y + 46 - veilY -- 419
	local winX = marginX -- 421
	local winY = math.max(veilY + veilH + 16, 362 + extraH * 0.45) -- 422
	local topHeadY = h - 54 - safe.top * 0.35 -- 423
	local maxWinH = math.max(196, topHeadY - 42 - winY) -- 424
	local winH = math.min(248, maxWinH) -- 425
	local winW = math.min( -- 426
		462, -- 426
		math.max(336, usableW * 0.415) -- 426
	) -- 426
	local stations = {} -- 428
	local i = 0 -- 429
	do -- 429
		i = 0 -- 430
		while i < #CHAPTERS do -- 430
			local entry = CHAPTERS[i + 1] -- 431
			local sx = trackX0 -- 432
			local sy = row0Y -- 433
			local hitW = math.min(118, stepX * 0.9) -- 434
			local hitH = 62 -- 435
			if entry.track == "common" then -- 435
				sx = trackX0 + entry.col * stepX -- 437
				sy = row0Y -- 438
				hitW = math.min(148, stepX * 1.35) -- 439
			elseif entry.track == "soldier" then -- 439
				sx = trackX0 + entry.col * stepX -- 441
				sy = row1Y -- 442
				hitW = math.min(148, stepX * 1.35) -- 443
			elseif entry.track == "child" then -- 443
				sx = trackX0 + entry.col * stepX -- 445
				sy = row2Y -- 446
				hitW = math.min(148, stepX * 1.35) -- 447
			else -- 447
				sx = museumX -- 449
				sy = museumY -- 450
				hitW = math.max(76, extraColW * 0.86) -- 451
				hitH = 74 -- 452
			end -- 452
			if entry.track ~= "extra" and entry.col == 6 then -- 452
				hitW = math.min( -- 455
					hitW, -- 455
					math.max(36, (joinX - 3 - sx) * 2) -- 455
				) -- 455
			elseif entry.track == "extra" then -- 455
				hitW = math.min( -- 457
					hitW, -- 457
					math.max(36, (sx - (joinX + 3)) * 2) -- 457
				) -- 457
			end -- 457
			stations[#stations + 1] = { -- 459
				x = sx, -- 460
				y = sy, -- 461
				box = Rect(sx - hitW * 0.5, sy - hitH * 0.5, hitW, hitH) -- 462
			} -- 462
			i = i + 1 -- 430
		end -- 430
	end -- 430
	return { -- 466
		marginX = marginX, -- 467
		headerX = headerX, -- 468
		headerW = headerW, -- 469
		spineX = spineX, -- 470
		trackX0 = trackX0, -- 471
		trackX1 = trackX1, -- 472
		stepX = stepX, -- 473
		rowY = {row0Y, row1Y, row2Y}, -- 474
		conduitY = conduitY, -- 475
		joinX = joinX, -- 476
		museumX = museumX, -- 477
		museumY = museumY, -- 478
		veilY = veilY, -- 479
		veilH = veilH, -- 480
		winX = winX, -- 481
		winY = winY, -- 482
		winW = winW, -- 483
		winH = winH, -- 484
		stations = stations -- 485
	} -- 485
end -- 398
--- 竖屏全屏画布门槛（与 platform_mobile.computeAdaptiveViewport 的 portraitUi 门槛一致）。
local function isPortraitCanvas(w, h) -- 490
	return h >= w * 1.35 -- 491
end -- 490
--- 按视觉宽度裁剪单行文本（超宽补「…」），竖屏窄画布下替代整行溢出。
local function fitVisualText(text, maxWidth, fontSize) -- 495
	if visualTextWidth(text, fontSize) <= maxWidth then -- 495
		return text -- 497
	end -- 497
	local ellipse = "…" -- 499
	local out = "" -- 500
	local i = 0 -- 501
	while i < #text do -- 501
		local b = __TS__StringCharCodeAt(text, i) -- 503
		local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 504
		local next = out .. __TS__StringSlice(text, i, i + step) -- 505
		if visualTextWidth(next .. ellipse, fontSize) > maxWidth then -- 505
			break -- 507
		end -- 507
		out = next -- 509
		i = i + step -- 510
	end -- 510
	return out .. ellipse -- 512
end -- 495
--- 竖屏底部预留：触摸 overlay（方向键/确认/返回 + 提示条）绘制在菜单之上，
-- 其纵向占用约 168dp ≈ 252 设计单位，正文与页脚一律不占用此区。
local PORTRAIT_BOTTOM_RESERVE = 268 -- 519
local function computePortraitFrame(w, h, safe) -- 531
	local marginX = math.max( -- 532
		18, -- 532
		math.min( -- 532
			44, -- 532
			10 + math.max(safe.left, safe.right) -- 532
		) -- 532
	) -- 532
	local topY = h - math.max(10, safe.top * 0.55) - 26 -- 533
	local bottomY = PORTRAIT_BOTTOM_RESERVE + math.max(0, safe.bottom * 0.4) -- 534
	return { -- 535
		marginX = marginX, -- 536
		centerX = w * 0.5, -- 537
		contentW = w - marginX * 2, -- 538
		topY = topY, -- 539
		bottomY = bottomY -- 540
	} -- 540
end -- 531
local function computeChapterPortraitLayout(w, h, safe) -- 567
	local fr = computePortraitFrame(w, h, safe) -- 568
	local m = fr.marginX -- 569
	local headerY = fr.topY -- 570
	local winMaxW = w - m * 2 -- 571
	local winTop = headerY - 34 -- 572
	local winHMax = math.floor(winMaxW * 9 / 16 + 0.5) -- 573
	local actionH = math.max( -- 574
		96, -- 574
		math.min( -- 574
			128, -- 574
			math.floor(h * 0.1 + 0.5) -- 574
		) -- 574
	) -- 574
	local listBottomFixed = fr.bottomY + actionH + 6 -- 575
	local winH = winHMax -- 577
	local listTop = 0 -- 578
	local space = 0 -- 579
	local rowH = 0 -- 580
	local guard = 0 -- 581
	while guard < 14 do -- 581
		local winY = winTop - winH -- 583
		local infoTitleY = winY - 26 -- 584
		local infoVolY = infoTitleY - 26 -- 585
		local infoWhisperY = infoVolY - 24 -- 586
		local infoRuleY = infoWhisperY - 24 -- 587
		listTop = infoRuleY - 42 -- 588
		space = math.max(60, listTop - listBottomFixed) -- 589
		rowH = math.floor(space / 9) -- 590
		if rowH >= 40 or winH <= 150 then -- 590
			break -- 592
		end -- 592
		winH = math.max(150, winH - 16) -- 594
		guard = guard + 1 -- 595
	end -- 595
	local winW = math.min( -- 597
		winMaxW, -- 597
		math.floor(winH * 16 / 9 + 0.5) -- 597
	) -- 597
	local winX = m + math.floor((winMaxW - winW) * 0.5 + 0.5) -- 598
	local winY = winTop - winH -- 599
	local infoTitleY = winY - 26 -- 600
	local infoVolY = infoTitleY - 26 -- 601
	local infoWhisperY = infoVolY - 24 -- 602
	local infoRuleY = infoWhisperY - 24 -- 603
	rowH = math.max( -- 604
		20, -- 604
		math.min(58, rowH) -- 604
	) -- 604
	local rowsSlack = math.max(0, space - rowH * 9) -- 605
	local top = listTop - math.floor(rowsSlack * 0.5) -- 606
	local rows = { -- 607
		top - rowH * 0.5, -- 608
		top - rowH * 1.5, -- 609
		top - rowH * 2.5, -- 610
		top - rowH * 3.5, -- 611
		top - rowH * 4.5, -- 612
		top - rowH * 5.5, -- 613
		top - rowH * 6.5, -- 614
		top - rowH * 7.5, -- 615
		top - rowH * 8.5 -- 616
	} -- 616
	local halfW = winMaxW * 0.5 -- 618
	local stations = {} -- 619
	local i = 0 -- 620
	do -- 620
		i = 0 -- 621
		while i < #CHAPTERS do -- 621
			local entry = CHAPTERS[i + 1] -- 622
			local rowIdx = 0 -- 623
			local boxX = m -- 624
			local boxW = winMaxW -- 625
			if entry.track == "soldier" then -- 625
				rowIdx = 4 + math.min( -- 627
					3, -- 627
					math.floor(entry.col / 2) -- 627
				) -- 627
				boxX = m -- 628
				boxW = halfW -- 629
			elseif entry.track == "child" then -- 629
				rowIdx = 4 + math.min( -- 631
					3, -- 631
					math.floor(entry.col / 2) -- 631
				) -- 631
				boxX = m + halfW -- 632
				boxW = halfW -- 633
			elseif entry.track == "extra" then -- 633
				rowIdx = 8 -- 635
			else -- 635
				rowIdx = math.min( -- 637
					3, -- 637
					math.floor(entry.col / 2) -- 637
				) -- 637
			end -- 637
			local cy = rows[rowIdx + 1] -- 639
			stations[#stations + 1] = { -- 640
				x = boxX + 26, -- 641
				y = cy, -- 642
				box = Rect(boxX, cy - rowH * 0.5, boxW, rowH) -- 643
			} -- 643
			i = i + 1 -- 621
		end -- 621
	end -- 621
	return { -- 646
		marginX = m, -- 647
		headerY = headerY, -- 648
		winX = winX, -- 649
		winY = winY, -- 650
		winW = winW, -- 651
		winH = winH, -- 652
		infoTitleY = infoTitleY, -- 653
		infoVolY = infoVolY, -- 654
		infoWhisperY = infoWhisperY, -- 655
		infoRuleY = infoRuleY, -- 656
		listTop = top, -- 657
		listBottom = listBottomFixed, -- 658
		rowH = rowH, -- 659
		rowY = rows, -- 660
		halfW = halfW, -- 661
		actionY = fr.bottomY + 6, -- 662
		actionH = actionH, -- 663
		stations = stations -- 664
	} -- 664
end -- 567
local function drawDiamond(draw, cx, cy, r, fill, borderW, borderCol) -- 668
	if borderW == nil then -- 668
		borderW = 0 -- 674
	end -- 674
	local pts = { -- 677
		Vec2(cx, cy + r), -- 678
		Vec2(cx + r, cy), -- 679
		Vec2(cx, cy - r), -- 680
		Vec2(cx - r, cy) -- 681
	} -- 681
	if borderW > 0 and borderCol ~= nil then -- 681
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 684
	else -- 684
		draw:drawPolygon(pts, fill) -- 686
	end -- 686
end -- 668
local function drawDashedSegment(draw, x0, y0, x1, y1, width, color, dash, gap) -- 690
	if dash == nil then -- 690
		dash = 6 -- 698
	end -- 698
	if gap == nil then -- 698
		gap = 5 -- 699
	end -- 699
	local dx = x1 - x0 -- 701
	local dy = y1 - y0 -- 702
	local len = math.sqrt(dx * dx + dy * dy) -- 703
	if len < 1 then -- 703
		return -- 705
	end -- 705
	local ux = dx / len -- 707
	local uy = dy / len -- 708
	local d = 0 -- 709
	while d < len do -- 709
		local ____end = math.min(len, d + dash) -- 711
		draw:drawSegment( -- 712
			Vec2(x0 + ux * d, y0 + uy * d), -- 713
			Vec2(x0 + ux * ____end, y0 + uy * ____end), -- 714
			width, -- 715
			color -- 716
		) -- 716
		d = d + (dash + gap) -- 718
	end -- 718
end -- 690
local function drawChevron(draw, cx, cy, size, dirX, dirY, width, color) -- 722
	local px = -dirY -- 733
	local py = dirX -- 734
	local tip = Vec2(cx + dirX * size * 0.55, cy + dirY * size * 0.55) -- 735
	local wingA = Vec2(cx - dirX * size * 0.45 + px * size * 0.55, cy - dirY * size * 0.45 + py * size * 0.55) -- 736
	local wingB = Vec2(cx - dirX * size * 0.45 - px * size * 0.55, cy - dirY * size * 0.45 - py * size * 0.55) -- 737
	draw:drawSegment(wingA, tip, width, color) -- 738
	draw:drawSegment(wingB, tip, width, color) -- 739
end -- 722
local function nearestOnTrack(track, col) -- 742
	local best = -1 -- 743
	local bestDist = 999 -- 744
	local i = 0 -- 745
	do -- 745
		i = 0 -- 746
		while i < #CHAPTERS do -- 746
			do -- 746
				local c = CHAPTERS[i + 1] -- 747
				if c.track ~= track then -- 747
					goto __continue48 -- 749
				end -- 749
				local dist = math.abs(c.col - col) -- 751
				if dist < bestDist then -- 751
					bestDist = dist -- 753
					best = i -- 754
				end -- 754
			end -- 754
			::__continue48:: -- 754
			i = i + 1 -- 746
		end -- 746
	end -- 746
	return best -- 757
end -- 742
____exports.MenuRenderer = __TS__Class() -- 760
local MenuRenderer = ____exports.MenuRenderer -- 760
MenuRenderer.name = "MenuRenderer" -- 760
function MenuRenderer.prototype.____constructor(self) -- 760
	self.selected = 0 -- 761
	self.chapterSelected = 0 -- 762
	self.gatePreviewPreset = "full" -- 764
	self.pauseSelected = 0 -- 765
	self.settingsSelected = 0 -- 766
	self.saveSelected = 0 -- 767
	self.saveActionSelected = 0 -- 768
	self.epilogueSelected = 0 -- 769
	self.epilogueEnding = "lamp" -- 770
	self.epilogueBothCleared = false -- 771
	self.historyCardIndex = 0 -- 772
	self.historyFromEpilogue = false -- 773
	self.touchPressActive = false -- 774
	self.touchStartX = 0 -- 775
	self.touchStartY = 0 -- 776
	self.touchMovedDist = 0 -- 777
	self.hasSession = false -- 779
	self.sessionLabel = "" -- 781
	self.sessionRoomKey = "" -- 783
	self.sessionRoute = "" -- 784
	self.archiveChildCleared = false -- 786
	self.archiveSoldierCleared = false -- 787
	self.archiveMuseumSeen = false -- 788
	self.saveSlots = {} -- 790
	self.tutorialBook = __TS__New(TutorialBookRenderer) -- 817
	self.controlsTab = "kbm" -- 819
	self.chaptersFromPause = false -- 839
	self.lastEndingSelected = SOLDIER_END_IDX >= 0 and SOLDIER_END_IDX or 0 -- 840
	self.chapterMuseumConfirm = false -- 841
	self.chapterMuseumConfirmSel = 1 -- 842
	self.pauseShowControls = false -- 843
	self.pauseShowSettings = false -- 844
	self.pauseShowSaves = false -- 845
	self.unsavedExitSel = 1 -- 847
	self.titleConfirmNewGame = false -- 848
	self.titleConfirmSel = 1 -- 849
	self.titleTutorialPrompt = false -- 850
	self.titleTutorialSel = 0 -- 851
	self.saveConfirmKind = "" -- 852
	self.saveConfirmSlot = 1 -- 853
	self.saveConfirmSel = 1 -- 854
	self.controlsTabManual = false -- 855
	self.queuedKeys = {} -- 856
	self.queuedBack = false -- 857
	self.queuedSkip = false -- 858
	self.queuedPrevTab = false -- 859
	self.queuedNextTab = false -- 860
	self.splashTime = 0 -- 861
	self.splashGuardT = 0 -- 862
	self.time = 0 -- 863
end -- 760
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 792
	self.sessionRoomKey = roomKey -- 793
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 794
end -- 792
function MenuRenderer.prototype.setArchiveState(self, archive) -- 797
	self.archiveChildCleared = archive.childCleared == true -- 798
	self.archiveSoldierCleared = archive.soldierCleared == true -- 799
	self.archiveMuseumSeen = archive.museumSeen == true -- 800
end -- 797
function MenuRenderer.prototype.getChapterCount(self) -- 803
	return #CHAPTERS -- 804
end -- 803
function MenuRenderer.prototype.getChapterStationBox(self, index, w, h, safe) -- 807
	if safe == nil then -- 807
		safe = ZERO_SAFE_INSETS -- 807
	end -- 807
	if index < 0 or index >= #CHAPTERS then -- 807
		return nil -- 809
	end -- 809
	if isPortraitCanvas(w, h) then -- 809
		local ____opt_0 = computeChapterPortraitLayout(w, h, safe).stations[index + 1] -- 809
		return ____opt_0 and ____opt_0.box -- 812
	end -- 812
	local ____opt_2 = computeChapterLayout(w, h, safe).stations[index + 1] -- 812
	return ____opt_2 and ____opt_2.box -- 814
end -- 807
function MenuRenderer.prototype.emitSound(self, kind) -- 833
	if self.onUiSound ~= nil then -- 833
		self:onUiSound(kind) -- 835
	end -- 835
end -- 833
function MenuRenderer.prototype.resetSplash(self) -- 865
	self.splashTime = 0 -- 866
	self.splashGuardT = 0 -- 867
	self.queuedSkip = false -- 868
	self:resetInput() -- 869
end -- 865
function MenuRenderer.prototype.focusQuit(self, screen) -- 873
	if screen == "title" then -- 873
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 875
			TITLE_ITEMS, -- 877
			function(____, it) return it.id ~= "quit" end -- 877
		) -- 877
		local items = self.hasSession and ({ -- 878
			{id = "continue", zh = "继续游戏"}, -- 879
			table.unpack(baseItems) -- 879
		}) or baseItems -- 879
		local qIdx = __TS__ArrayFindIndex( -- 881
			items, -- 881
			function(____, it) return it.id == "quit" end -- 881
		) -- 881
		if qIdx >= 0 then -- 881
			self.selected = qIdx -- 883
		end -- 883
		self.titleConfirmNewGame = false -- 885
	elseif screen == "play" then -- 885
		self.unsavedExit = nil -- 887
		self.pauseShowControls = false -- 888
		self.pauseShowSettings = false -- 889
		self.pauseShowSaves = false -- 890
		self.saveConfirmKind = "" -- 891
		local allowFs = canToggleFullscreen() -- 892
		local allowQuit = canQuitApp() -- 893
		local pauseItems = __TS__ArrayFilter( -- 894
			PAUSE_ITEMS, -- 894
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 894
		) -- 894
		local qIdx = __TS__ArrayFindIndex( -- 899
			pauseItems, -- 899
			function(____, item) return item.id == "quit" end -- 899
		) -- 899
		if qIdx >= 0 then -- 899
			self.pauseSelected = qIdx -- 901
		end -- 901
	end -- 901
	self:resetInput() -- 904
end -- 873
function MenuRenderer.prototype.isShowingPauseControls(self) -- 907
	return self.pauseShowControls -- 908
end -- 907
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 911
	return self.pauseShowSettings -- 912
end -- 911
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 915
	return self.pauseShowSaves -- 916
end -- 915
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 919
	return self.titleConfirmNewGame -- 920
end -- 919
function MenuRenderer.prototype.isShowingTitleTutorialPrompt(self) -- 923
	return self.titleTutorialPrompt -- 924
end -- 923
function MenuRenderer.prototype.isShowingChapterMuseumConfirm(self) -- 927
	return self.chapterMuseumConfirm -- 928
end -- 927
function MenuRenderer.prototype.refreshSaveSlots(self) -- 931
	self.saveSlots = listSaveSlots() -- 932
	local auto = self.saveSlots[1] -- 933
	self.hasSession = auto.exists -- 934
	self.sessionRoute = auto.exists and auto.route or "" -- 935
	self:setSessionRoomKey(auto.exists and auto.roomKey or "") -- 936
end -- 931
function MenuRenderer.prototype.openSaves(self, fromPause) -- 939
	if fromPause == nil then -- 939
		fromPause = false -- 939
	end -- 939
	self:refreshSaveSlots() -- 940
	self.saveSelected = fromPause and 1 or 0 -- 941
	self.saveActionSelected = 0 -- 942
	self.saveConfirmKind = "" -- 943
	self.saveConfirmSel = 1 -- 944
	self.pauseShowControls = false -- 945
	self.pauseShowSettings = false -- 946
	self.pauseShowSaves = fromPause -- 947
	self:resetInput() -- 948
end -- 939
function MenuRenderer.prototype.openSettings(self) -- 951
	self.settingsSelected = 0 -- 952
	self.titleConfirmNewGame = false -- 953
	self:resetInput() -- 954
end -- 951
function MenuRenderer.prototype.openPauseSettings(self) -- 957
	self.pauseShowControls = false -- 958
	self.pauseShowSaves = false -- 959
	self.pauseShowSettings = true -- 960
	self.settingsSelected = 0 -- 961
	self:resetInput() -- 962
end -- 957
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 965
	return self.chaptersFromPause -- 966
end -- 965
function MenuRenderer.prototype.openChapters(self, roomIndex, route, zoneIdx) -- 969
	if route == nil then -- 969
		route = "" -- 969
	end -- 969
	self.unsavedExit = nil -- 970
	self.chaptersFromPause = roomIndex ~= nil -- 971
	self.chapterMuseumConfirm = false -- 972
	self.chapterMuseumConfirmSel = 1 -- 973
	local targetKey = roomIndex ~= nil and ROOMS[roomIndex + 1] ~= nil and ROOMS[roomIndex + 1].key or "" -- 974
	local desiredRoute = route ~= "" and route or (targetKey == "tower" and "child" or "") -- 975
	local found = __TS__ArrayFindIndex( -- 978
		CHAPTERS, -- 978
		function(____, chapter) return chapter.roomIndex == roomIndex and (zoneIdx == nil or chapter.zoneIdx == nil or chapter.zoneIdx == zoneIdx) and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 978
	) -- 978
	if found < 0 and roomIndex ~= nil then -- 978
		found = __TS__ArrayFindIndex( -- 982
			CHAPTERS, -- 982
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 982
		) -- 982
	end -- 982
	self.chapterSelected = math.max(0, found) -- 985
	local ____opt_4 = CHAPTERS[self.chapterSelected + 1] -- 985
	if ____opt_4 and ____opt_4.isEnding then -- 985
		self.lastEndingSelected = self.chapterSelected -- 987
	end -- 987
	self.pauseShowControls = false -- 989
	self.pauseShowSettings = false -- 990
	self.pauseShowSaves = false -- 991
	self.titleConfirmNewGame = false -- 992
	self:resetInput() -- 993
end -- 969
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 996
	self.unsavedExit = action -- 997
	self.unsavedExitSel = 1 -- 998
	self.chapterMuseumConfirm = false -- 999
	self.chapterMuseumConfirmSel = 1 -- 1000
	self:resetInput() -- 1001
end -- 996
function MenuRenderer.prototype.openPause(self) -- 1004
	self.unsavedExit = nil -- 1005
	self.chapterMuseumConfirm = false -- 1006
	self.chapterMuseumConfirmSel = 1 -- 1007
	self.pauseSelected = 0 -- 1008
	self.pauseShowControls = false -- 1009
	self.pauseShowSettings = false -- 1010
	self.pauseShowSaves = false -- 1011
	self.saveConfirmKind = "" -- 1012
	self:resetInput() -- 1013
end -- 1004
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 1016
	if ending == nil then -- 1016
		ending = "lamp" -- 1016
	end -- 1016
	if bothCleared == nil then -- 1016
		bothCleared = false -- 1016
	end -- 1016
	self.epilogueEnding = ending -- 1017
	self.epilogueBothCleared = bothCleared -- 1018
	self.epilogueSelected = 0 -- 1019
	self:resetInput() -- 1020
end -- 1016
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 1023
	if fromEpilogue == nil then -- 1023
		fromEpilogue = true -- 1023
	end -- 1023
	self.historyFromEpilogue = fromEpilogue -- 1024
	self.historyCardIndex = 0 -- 1025
	self:resetInput() -- 1026
end -- 1023
function MenuRenderer.prototype.triggerBack(self) -- 1030
	self.queuedBack = true -- 1031
end -- 1030
function MenuRenderer.prototype.resetInput(self) -- 1035
	self.queuedKeys = {} -- 1036
	self.queuedBack = false -- 1037
	self.queuedSkip = false -- 1038
	self.queuedPrevTab = false -- 1039
	self.queuedNextTab = false -- 1040
	self.controlsTabManual = false -- 1041
	self.touchPressActive = false -- 1042
	self.touchMovedDist = 0 -- 1043
end -- 1035
function MenuRenderer.prototype.onKeyEvent(self, key) -- 1047
	self.queuedSkip = true -- 1048
	if key == "Up" or key == "W" then -- 1048
		self.queuedKeys.up = true -- 1050
	elseif key == "Down" or key == "S" then -- 1050
		self.queuedKeys.down = true -- 1052
	elseif key == "Left" or key == "A" then -- 1052
		self.queuedKeys.left = true -- 1054
	elseif key == "Right" or key == "D" then -- 1054
		self.queuedKeys.right = true -- 1056
	elseif key == "Return" or key == "Space" then -- 1056
		self.queuedKeys.confirm = true -- 1058
	elseif key == "Escape" then -- 1058
		self.queuedBack = true -- 1060
	elseif key == "Q" or key == "Tab" then -- 1060
		self.queuedPrevTab = true -- 1062
	elseif key == "E" then -- 1062
		self.queuedNextTab = true -- 1064
	end -- 1064
end -- 1047
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 1068
	local queued = self.queuedKeys -- 1069
	local guarded = self.splashGuardT > 0 -- 1070
	local touchMode = input:isTouchMode() -- 1073
	local useUiPtr = input.uiInside or input.uiPressed or input.uiReleased -- 1074
	local rawX = useUiPtr and input.uiX or input.mx -- 1075
	local rawY = useUiPtr and input.uiY or input.my -- 1076
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 1077
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 1078
	local ____useUiPtr_6 -- 1079
	if useUiPtr then -- 1079
		____useUiPtr_6 = input.uiInside -- 1079
	else -- 1079
		____useUiPtr_6 = input.inside -- 1079
	end -- 1079
	local inside = ____useUiPtr_6 -- 1079
	local ptrX = rawX / scale -- 1080
	local ptrY = rawY / scale -- 1081
	local click = false -- 1083
	local swipeLeft = false -- 1084
	local swipeRight = false -- 1085
	if touchMode and useUiPtr then -- 1085
		if input.uiPressed then -- 1085
			self.touchPressActive = true -- 1089
			self.touchStartX = ptrX -- 1090
			self.touchStartY = ptrY -- 1091
			self.touchMovedDist = 0 -- 1092
		end -- 1092
		if input.uiHeld and self.touchPressActive then -- 1092
			local d = math.sqrt((ptrX - self.touchStartX) * (ptrX - self.touchStartX) + (ptrY - self.touchStartY) * (ptrY - self.touchStartY)) -- 1095
			if d > self.touchMovedDist then -- 1095
				self.touchMovedDist = d -- 1097
			end -- 1097
		end -- 1097
		if input.uiReleased then -- 1097
			local sdx = ptrX - self.touchStartX -- 1101
			local sdy = ptrY - self.touchStartY -- 1102
			if self.touchPressActive and math.abs(sdx) >= 56 and math.abs(sdx) > math.abs(sdy) * 1.4 then -- 1102
				swipeLeft = sdx < 0 -- 1104
				swipeRight = sdx > 0 -- 1105
			elseif not self.touchPressActive or self.touchMovedDist <= 26 then -- 1105
				click = input.uiInside -- 1107
			end -- 1107
			self.touchPressActive = false -- 1109
			self.touchMovedDist = 0 -- 1110
		end -- 1110
	else -- 1110
		local ____useUiPtr_7 -- 1113
		if useUiPtr then -- 1113
			____useUiPtr_7 = input.uiInside and input.uiPressed -- 1113
		else -- 1113
			____useUiPtr_7 = input.inside and input.fire.pressed -- 1113
		end -- 1113
		click = ____useUiPtr_7 -- 1113
	end -- 1113
	local frame = { -- 1116
		keys = { -- 1117
			up = queued.up == true or input.navUp, -- 1118
			down = queued.down == true or input.navDown, -- 1119
			left = queued.left == true or input.navLeft, -- 1120
			right = queued.right == true or input.navRight, -- 1121
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 1122
		}, -- 1122
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 1124
		prevTab = self.queuedPrevTab or input.navPrevTab, -- 1125
		nextTab = self.queuedNextTab or input.navNextTab, -- 1126
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 1127
		pointer = Vec2(ptrX, ptrY), -- 1128
		inside = inside, -- 1129
		click = not guarded and click, -- 1130
		rightClick = not guarded and input.uiRightPressed, -- 1131
		wheelY = input.uiWheelY, -- 1132
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 1133
		touchHeld = touchMode and input.uiHeld and inside, -- 1134
		swipeLeft = not guarded and swipeLeft, -- 1135
		swipeRight = not guarded and swipeRight, -- 1136
		mode = input.inputMode, -- 1137
		layout = input.gamepadLayout, -- 1138
		safe = safe -- 1139
	} -- 1139
	self.queuedKeys = {} -- 1141
	self.queuedBack = false -- 1142
	self.queuedSkip = false -- 1143
	self.queuedPrevTab = false -- 1144
	self.queuedNextTab = false -- 1145
	return frame -- 1146
end -- 1068
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 1149
	if allowWheel == nil then -- 1149
		allowWheel = true -- 1149
	end -- 1149
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1150
	if (frame.click or frame.touchHeld) and hit >= 0 then -- 1150
		return hit -- 1152
	end -- 1152
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 1152
		return (selected + #boxes - 1) % #boxes -- 1155
	end -- 1155
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 1155
		return (selected + 1) % #boxes -- 1158
	end -- 1158
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 1160
end -- 1149
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 1163
	if safeUi == nil then -- 1163
		safeUi = ZERO_SAFE_INSETS -- 1179
	end -- 1179
	self.time = self.time + dt -- 1181
	if self.splashGuardT > 0 then -- 1181
		self.splashGuardT = math.max( -- 1183
			0, -- 1183
			self.splashGuardT - math.min( -- 1183
				0.05, -- 1183
				math.max(0, dt) -- 1183
			) -- 1183
		) -- 1183
	end -- 1183
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 1185
	if screen ~= "splash" or splashDissolving then -- 1185
		if isPortraitCanvas(w, h) then -- 1185
			local artW = w -- 1189
			local artH = math.floor(artW * 9 / 16 + 0.5) -- 1190
			local artCy = h - math.max(0, safeUi.top * uiScale) - artH * 0.5 -- 1191
			if not backdropArt:tryPlace( -- 1191
				"title_backdrop", -- 1192
				"menu_landscape", -- 1192
				w * 0.5, -- 1192
				artCy, -- 1192
				artW, -- 1192
				artH -- 1192
			) then -- 1192
				stage:drawMenuBackdrop( -- 1193
					bgDraw, -- 1193
					bgGlow, -- 1193
					w, -- 1193
					h, -- 1193
					self.time -- 1193
				) -- 1193
			end -- 1193
			local inkBottom = math.max(0, artCy - artH * 0.5) -- 1195
			fillVGradRect( -- 1196
				bgDraw, -- 1196
				0, -- 1196
				0, -- 1196
				w, -- 1196
				inkBottom + artH * 0.2, -- 1196
				Color(8, 10, 16, 242), -- 1196
				Color(8, 10, 16, 0) -- 1196
			) -- 1196
		else -- 1196
			local artW = math.max(w, h * 16 / 9) -- 1198
			local artH = artW * 9 / 16 -- 1199
			if not backdropArt:tryPlace( -- 1199
				"title_backdrop", -- 1200
				"menu_landscape", -- 1200
				w * 0.5, -- 1200
				(h - artH) * 0.5, -- 1200
				artW, -- 1200
				artH -- 1200
			) then -- 1200
				stage:drawMenuBackdrop( -- 1201
					bgDraw, -- 1201
					bgGlow, -- 1201
					w, -- 1201
					h, -- 1201
					self.time -- 1201
				) -- 1201
			end -- 1201
		end -- 1201
	end -- 1201
	local frame = self:readFrame(input, uiScale, safeUi) -- 1206
	w = w / uiScale -- 1207
	h = h / uiScale -- 1208
	if screen == "splash" then -- 1208
		return self:drawSplash( -- 1211
			dt, -- 1211
			frame, -- 1211
			uiDraw, -- 1211
			uiArt, -- 1211
			texts, -- 1211
			w, -- 1211
			h -- 1211
		) -- 1211
	end -- 1211
	if screen == "title" then -- 1211
		return self:drawTitle( -- 1214
			frame, -- 1214
			input, -- 1214
			uiDraw, -- 1214
			uiInkDraw, -- 1214
			uiArt, -- 1214
			uiGlow, -- 1214
			texts, -- 1214
			w, -- 1214
			h -- 1214
		) -- 1214
	end -- 1214
	if screen == "chapters" then -- 1214
		if self.unsavedExit ~= nil then -- 1214
			return self:drawUnsavedExit( -- 1218
				self.unsavedExit, -- 1218
				frame, -- 1218
				uiDraw, -- 1218
				uiInkDraw, -- 1218
				uiArt, -- 1218
				texts, -- 1218
				w, -- 1218
				h -- 1218
			) -- 1218
		end -- 1218
		return self:drawChapters( -- 1220
			frame, -- 1220
			uiDraw, -- 1220
			uiInkDraw, -- 1220
			uiArt, -- 1220
			uiGlow, -- 1220
			texts, -- 1220
			w, -- 1220
			h -- 1220
		) -- 1220
	end -- 1220
	if screen == "saves" then -- 1220
		return self:drawSavesPanel( -- 1223
			frame, -- 1223
			uiDraw, -- 1223
			uiInkDraw, -- 1223
			uiArt, -- 1223
			uiGlow, -- 1223
			texts, -- 1223
			w, -- 1223
			h, -- 1223
			false, -- 1223
			false -- 1223
		) -- 1223
	end -- 1223
	if screen == "settings" then -- 1223
		if self:drawPauseSettings( -- 1223
			frame, -- 1226
			input, -- 1226
			uiDraw, -- 1226
			uiInkDraw, -- 1226
			uiArt, -- 1226
			uiGlow, -- 1226
			texts, -- 1226
			w, -- 1226
			h -- 1226
		) then -- 1226
			return {type = "backTitle"} -- 1227
		end -- 1227
		return {type = "none"} -- 1229
	end -- 1229
	if screen == "epilogue" then -- 1229
		return self:drawEpilogue( -- 1232
			frame, -- 1232
			uiDraw, -- 1232
			uiInkDraw, -- 1232
			uiArt, -- 1232
			uiGlow, -- 1232
			texts, -- 1232
			w, -- 1232
			h -- 1232
		) -- 1232
	end -- 1232
	if screen == "history" then -- 1232
		return self:drawHistory( -- 1235
			frame, -- 1235
			uiDraw, -- 1235
			uiInkDraw, -- 1235
			uiArt, -- 1235
			uiGlow, -- 1235
			texts, -- 1235
			w, -- 1235
			h -- 1235
		) -- 1235
	end -- 1235
	return self:drawControls( -- 1237
		dt, -- 1237
		frame, -- 1237
		uiDraw, -- 1237
		uiInkDraw, -- 1237
		uiArt, -- 1237
		uiGlow, -- 1237
		texts, -- 1237
		w, -- 1237
		h, -- 1237
		"返回标题", -- 1237
		true -- 1237
	) -- 1237
end -- 1163
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 1246
	local safeDt = math.min( -- 1255
		0.1, -- 1255
		math.max(0, dt) -- 1255
	) -- 1255
	self.splashTime = self.splashTime + safeDt -- 1256
	local t = self.splashTime -- 1257
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 1259
	if wantSkip or t >= 4.65 then -- 1259
		self.splashTime = 0 -- 1261
		if wantSkip then -- 1261
			self.splashGuardT = 0.18 -- 1263
		end -- 1263
		return {type = "splashDone"} -- 1265
	end -- 1265
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 1268
	local bgR = t < 2.2 and 13 or 11 -- 1269
	local bgG = t < 2.2 and 16 or 13 -- 1270
	local bgB = t < 2.2 and 24 or 19 -- 1271
	uiDraw:drawRect( -- 1272
		Rect(0, 0, w, h), -- 1272
		Color( -- 1272
			bgR, -- 1272
			bgG, -- 1272
			bgB, -- 1272
			math.floor(255 * fadeOutCurtain + 0.5) -- 1272
		) -- 1272
	) -- 1272
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 1274
		if localT <= 0 or localT >= endT then -- 1274
			return 0 -- 1275
		end -- 1275
		if localT < fadeIn then -- 1275
			local u = localT / fadeIn -- 1277
			return u * u * (3 - 2 * u) -- 1278
		end -- 1278
		if localT <= holdEnd then -- 1278
			return 1 -- 1280
		end -- 1280
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 1281
		return 1 - u * u * (3 - 2 * u) -- 1282
	end -- 1274
	local portrait = isPortraitCanvas(w, h) -- 1285
	local mistW = portrait and math.min(w * 0.86, 520) or 560 -- 1286
	if t < 2.2 then -- 1286
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 1288
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 1289
		local logoH = (portrait and math.min(384, h * 0.5, w * 0.92 * 0.5) or math.min(384, h * 0.54)) * scaleBreath -- 1291
		if not uiArt:tryPlace( -- 1291
			"brand_team_logo", -- 1292
			"splash_team_logo", -- 1292
			w * 0.5, -- 1292
			h * 0.54, -- 1292
			logoH * 2, -- 1292
			logoH, -- 1292
			{opacity = alpha, layer = 2} -- 1292
		) then -- 1292
			texts:put( -- 1293
				"banner", -- 1293
				"OUTSIDER", -- 1293
				w * 0.5, -- 1293
				h * 0.52, -- 1293
				toColor(PALETTE.textBright), -- 1293
				0.5, -- 1293
				0.5, -- 1293
				"Center", -- 1293
				6, -- 1293
				alpha, -- 1293
				0 -- 1293
			) -- 1293
		end -- 1293
		texts:put( -- 1295
			"xs", -- 1295
			"Powered by Dora SSR", -- 1295
			w * 0.5, -- 1295
			portrait and 184 + frame.safe.bottom * 0.4 or 58 + frame.safe.bottom * 0.4, -- 1295
			toColor(PALETTE.textDim), -- 1295
			0.5, -- 1295
			0.5, -- 1295
			"Center", -- 1295
			1.8, -- 1295
			alpha * 0.62, -- 1295
			0 -- 1295
		) -- 1295
	elseif t < 4.25 then -- 1295
		local localT = t - 2.2 -- 1297
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 1298
		local sway = math.sin(localT * 1.1) * (portrait and 5 or 8) -- 1299
		drawMistCurve( -- 1300
			uiArt, -- 1300
			"splash_game_mist", -- 1300
			w * 0.5 + sway, -- 1300
			h * 0.46, -- 1300
			mistW, -- 1300
			110, -- 1300
			PALETTE.jadeMist, -- 1300
			0.16 * alpha, -- 1300
			1 -- 1300
		) -- 1300
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 1301
		local logoH = (portrait and math.min(310, h * 0.44, w * 0.92 / 2.4) or math.min(310, h * 0.44)) * scaleBreath -- 1302
		if not uiArt:tryPlace( -- 1302
			"brand_game_logo_h", -- 1305
			"splash_game_logo", -- 1305
			w * 0.5, -- 1305
			h * 0.52, -- 1305
			logoH * 2.4, -- 1305
			logoH, -- 1305
			{opacity = alpha, layer = 2} -- 1305
		) then -- 1305
			texts:put( -- 1306
				"title", -- 1306
				"向西守望", -- 1306
				w * 0.5, -- 1306
				h * 0.52, -- 1306
				toColor(PALETTE.textBright), -- 1306
				0.5, -- 1306
				0.5, -- 1306
				"Center", -- 1306
				8, -- 1306
				alpha, -- 1306
				0 -- 1306
			) -- 1306
		end -- 1306
	end -- 1306
	if t >= 0.35 and t < 4.15 then -- 1306
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 1311
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 1312
		if portrait then -- 1312
			texts:put( -- 1314
				"xs", -- 1314
				skipText, -- 1314
				w * 0.5, -- 1314
				120 + frame.safe.bottom * 0.4, -- 1314
				toColor(PALETTE.textDim), -- 1314
				0.5, -- 1314
				0.5, -- 1314
				"Center", -- 1314
				1.4, -- 1314
				hintA, -- 1314
				0 -- 1314
			) -- 1314
		else -- 1314
			texts:put( -- 1316
				"xs", -- 1316
				skipText, -- 1316
				w - 48 - frame.safe.right * 0.6, -- 1316
				36 + frame.safe.bottom * 0.4, -- 1316
				toColor(PALETTE.textDim), -- 1316
				1, -- 1316
				0.5, -- 1316
				"Right", -- 1316
				1.4, -- 1316
				hintA, -- 1316
				0 -- 1316
			) -- 1316
		end -- 1316
	end -- 1316
	return {type = "none"} -- 1320
end -- 1246
function MenuRenderer.prototype.drawTitle(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1323
	if isPortraitCanvas(w, h) then -- 1323
		return self:drawTitlePortrait( -- 1335
			frame, -- 1335
			input, -- 1335
			uiDraw, -- 1335
			uiInkDraw, -- 1335
			uiArt, -- 1335
			uiGlow, -- 1335
			texts, -- 1335
			w, -- 1335
			h -- 1335
		) -- 1335
	end -- 1335
	fillHGradRect( -- 1337
		uiDraw, -- 1337
		0, -- 1337
		0, -- 1337
		w * 0.22 + frame.safe.left * 0.5, -- 1337
		h, -- 1337
		Color(9, 11, 18, 192), -- 1337
		Color(9, 11, 18, 116) -- 1337
	) -- 1337
	fillHGradRect( -- 1338
		uiDraw, -- 1338
		w * 0.22 + frame.safe.left * 0.5, -- 1338
		0, -- 1338
		w * 0.28, -- 1338
		h, -- 1338
		Color(9, 11, 18, 116), -- 1338
		Color(9, 11, 18, 0) -- 1338
	) -- 1338
	fillVGradRect( -- 1339
		uiDraw, -- 1339
		0, -- 1339
		0, -- 1339
		w, -- 1339
		78, -- 1339
		Color(8, 10, 16, 138), -- 1339
		Color(8, 10, 16, 0) -- 1339
	) -- 1339
	local extraH = math.max(0, h - 720) -- 1341
	local titleX = 148 + frame.safe.left * 0.6 -- 1342
	local topY = h - 104 - frame.safe.top * 0.4 -- 1343
	local charStep = 66 -- 1344
	local sway = math.sin(self.time * 0.7) * 5 -- 1345
	drawMistCurve( -- 1346
		uiArt, -- 1346
		"title_mist_wisp", -- 1346
		titleX + 86 + sway, -- 1346
		topY - 122, -- 1346
		340, -- 1346
		82, -- 1346
		PALETTE.jadeMist, -- 1346
		0.2, -- 1346
		-1 -- 1346
	) -- 1346
	uiArt:tryPlace( -- 1347
		"ink_petal_mist", -- 1347
		"title_petals", -- 1347
		titleX + 12, -- 1347
		topY - 102, -- 1347
		230, -- 1347
		210, -- 1347
		{ -- 1347
			color = toColor(PALETTE.inkMist), -- 1348
			opacity = 0.4, -- 1348
			layer = -1 -- 1348
		} -- 1348
	) -- 1348
	local placedBrandTitle = uiArt:tryPlace( -- 1352
		"brand_game_logo_v", -- 1352
		"title_brand_v", -- 1352
		titleX + 22, -- 1352
		topY - 106, -- 1352
		240, -- 1352
		304, -- 1352
		{opacity = 0.98, layer = 3} -- 1352
	) -- 1352
	if not placedBrandTitle then -- 1352
		uiArt:tryPlace( -- 1356
			"ink_vstream", -- 1356
			"title_vstream", -- 1356
			titleX - 48, -- 1356
			topY - 100, -- 1356
			34, -- 1356
			290, -- 1356
			{ -- 1356
				color = toColor(PALETTE.silkDim), -- 1357
				opacity = 0.48, -- 1357
				layer = 1 -- 1357
			} -- 1357
		) -- 1357
		local c = 0 -- 1359
		do -- 1359
			c = 0 -- 1360
			while c < #VERTICAL_TITLE do -- 1360
				texts:put( -- 1361
					"title", -- 1362
					VERTICAL_TITLE[c + 1], -- 1363
					titleX, -- 1364
					topY - c * charStep, -- 1365
					toColor(PALETTE.textBright), -- 1366
					0.5, -- 1367
					0.5, -- 1368
					"Center", -- 1369
					0, -- 1370
					0.98, -- 1371
					0.1, -- 1372
					Color(8, 10, 16, 210) -- 1373
				) -- 1373
				c = c + 1 -- 1360
			end -- 1360
		end -- 1360
		drawLoneSeal( -- 1376
			uiInkDraw, -- 1377
			uiArt, -- 1378
			texts, -- 1379
			"title_lone_seal", -- 1380
			titleX + 46, -- 1381
			topY - 3 * charStep + 8, -- 1382
			26, -- 1383
			52, -- 1384
			"守", -- 1385
			"望", -- 1386
			PALETTE.sealRed, -- 1387
			PALETTE.sealText, -- 1388
			0.94, -- 1389
			4 -- 1390
		) -- 1390
	end -- 1390
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 1395
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 1396
	local poemStep = 22 -- 1397
	local p = 0 -- 1398
	do -- 1398
		p = 0 -- 1399
		while p < #EPIGRAPH_RIGHT do -- 1399
			local ch = EPIGRAPH_RIGHT[p + 1] -- 1400
			if ch ~= "" then -- 1400
				texts:put( -- 1402
					"xs", -- 1402
					ch, -- 1402
					colRightX, -- 1402
					topY - 22 - p * poemStep, -- 1402
					toColor(PALETTE.textMid), -- 1402
					0.5, -- 1402
					0.5, -- 1402
					"Center", -- 1402
					0, -- 1402
					0.86, -- 1402
					0.08 -- 1402
				) -- 1402
			end -- 1402
			p = p + 1 -- 1399
		end -- 1399
	end -- 1399
	do -- 1399
		p = 0 -- 1405
		while p < #EPIGRAPH_LEFT do -- 1405
			texts:put( -- 1406
				"xs", -- 1406
				EPIGRAPH_LEFT[p + 1], -- 1406
				colLeftX, -- 1406
				topY - 68 - p * poemStep, -- 1406
				toColor(PALETTE.amberCore), -- 1406
				0.5, -- 1406
				0.5, -- 1406
				"Center", -- 1406
				0, -- 1406
				0.9, -- 1406
				0.08 -- 1406
			) -- 1406
			p = p + 1 -- 1405
		end -- 1405
	end -- 1405
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1410
		TITLE_ITEMS, -- 1412
		function(____, it) return it.id ~= "quit" end -- 1412
	) -- 1412
	local items = self.hasSession and ({ -- 1413
		{id = "continue", zh = "继续游戏"}, -- 1414
		table.unpack(baseItems) -- 1414
	}) or baseItems -- 1414
	if self.selected >= #items then -- 1414
		self.selected = 0 -- 1417
	end -- 1417
	local denseTitle = #items >= 6 -- 1419
	local veryDenseTitle = #items >= 7 -- 1420
	local menuX = 112 + frame.safe.left * 0.6 -- 1421
	local btnW = 280 -- 1422
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 1423
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 1424
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 1425
	local boxes = {} -- 1426
	local i = 0 -- 1427
	do -- 1427
		i = 0 -- 1428
		while i < #items do -- 1428
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 1429
			i = i + 1 -- 1428
		end -- 1428
	end -- 1428
	if not self.titleConfirmNewGame then -- 1428
		local prevTitleSel = self.selected -- 1433
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1434
		if self.selected ~= prevTitleSel then -- 1434
			self:emitSound("hover") -- 1436
		end -- 1436
	end -- 1436
	do -- 1436
		i = 0 -- 1440
		while i < #items do -- 1440
			local by = boxes[i + 1].y -- 1441
			local active = not self.titleConfirmNewGame and self.selected == i -- 1442
			local cy = by + btnH * 0.5 -- 1443
			local shiftX = active and 10 or 0 -- 1444
			if active then -- 1444
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1447
				drawSilkRibbon( -- 1448
					uiDraw, -- 1448
					uiArt, -- 1448
					"title_rib_red_" .. tostring(i), -- 1448
					menuX + 124, -- 1448
					cy, -- 1448
					290, -- 1448
					btnH, -- 1448
					PALETTE.rougeSoft, -- 1448
					0.52 * breathe, -- 1448
					0 -- 1448
				) -- 1448
				drawHairline( -- 1449
					uiInkDraw, -- 1449
					uiArt, -- 1449
					"title_rib_line_" .. tostring(i), -- 1449
					menuX + 114, -- 1449
					by + 4, -- 1449
					230, -- 1449
					PALETTE.silkLine, -- 1449
					0.42 * breathe, -- 1449
					false, -- 1449
					2 -- 1449
				) -- 1449
				drawBlossomDot( -- 1450
					uiInkDraw, -- 1450
					uiArt, -- 1450
					"title_dot_" .. tostring(i), -- 1450
					menuX + 14, -- 1450
					cy, -- 1450
					15, -- 1450
					PALETTE.rouge, -- 1450
					0.96, -- 1450
					4 -- 1450
				) -- 1450
				fillRadialGlow( -- 1451
					uiGlow, -- 1451
					menuX + 14, -- 1451
					cy, -- 1451
					22, -- 1451
					16, -- 1451
					toColor(PALETTE.rouge, 28 * breathe), -- 1451
					Color(182, 58, 56, 0), -- 1451
					10 -- 1451
				) -- 1451
			else -- 1451
				drawBlossomDot( -- 1453
					uiInkDraw, -- 1453
					uiArt, -- 1453
					"title_dot_" .. tostring(i), -- 1453
					menuX + 14, -- 1453
					cy, -- 1453
					8, -- 1453
					PALETTE.silkDim, -- 1453
					0.4, -- 1453
					3 -- 1453
				) -- 1453
			end -- 1453
			texts:put( -- 1456
				veryDenseTitle and "sm" or "md", -- 1457
				items[i + 1].zh, -- 1458
				menuX + 34 + shiftX, -- 1459
				cy, -- 1460
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1461
				0, -- 1462
				0.5, -- 1463
				"Left", -- 1464
				active and 4 or 2.6, -- 1465
				active and 1 or 0.88, -- 1466
				0.1 -- 1467
			) -- 1467
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1467
				texts:put( -- 1470
					"xs", -- 1471
					"· " .. self.sessionLabel, -- 1472
					menuX + 168 + shiftX, -- 1473
					cy, -- 1474
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1475
					0, -- 1476
					0.5, -- 1477
					"Left", -- 1478
					1.2, -- 1479
					active and 0.92 or 0.72, -- 1480
					0.08 -- 1481
				) -- 1481
			end -- 1481
			i = i + 1 -- 1440
		end -- 1440
	end -- 1440
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1486
	texts:put( -- 1487
		"xs", -- 1487
		titleHint, -- 1487
		menuX + 12, -- 1487
		34 + frame.safe.bottom * 0.45, -- 1487
		toColor(PALETTE.textDim), -- 1487
		0, -- 1487
		0.5, -- 1487
		"Left", -- 1487
		1.4, -- 1487
		0.88, -- 1487
		0.08 -- 1487
	) -- 1487
	local badgeRight = w - frame.safe.right * 0.5 -- 1490
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 1491
	fillHGradRect( -- 1492
		uiDraw, -- 1492
		badgeRight - 270, -- 1492
		0, -- 1492
		270 + frame.safe.right * 0.5, -- 1492
		86, -- 1492
		Color(8, 10, 16, 0), -- 1492
		Color(8, 10, 16, 204) -- 1492
	) -- 1492
	uiArt:tryPlace( -- 1493
		"brand_team_badge", -- 1493
		"title_team_badge", -- 1493
		badgeRight - 118, -- 1493
		badgeY, -- 1493
		168, -- 1493
		54, -- 1493
		{opacity = 0.95, layer = 3} -- 1493
	) -- 1493
	if self.titleConfirmNewGame then -- 1493
		local dlgRes = self:drawConfirmDialog( -- 1498
			frame, -- 1499
			uiDraw, -- 1500
			uiInkDraw, -- 1501
			uiArt, -- 1502
			texts, -- 1503
			w, -- 1504
			h, -- 1505
			"开启新旅程", -- 1506
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 1507
			"确认开始", -- 1508
			"取消返回", -- 1509
			self.titleConfirmSel, -- 1510
			function(sel) -- 1511
				self.titleConfirmSel = sel -- 1512
			end -- 1511
		) -- 1511
		if dlgRes == "confirm" then -- 1511
			self.titleConfirmNewGame = false -- 1516
			self:emitSound("start") -- 1517
			self:resetInput() -- 1518
			return {type = "start"} -- 1519
		end -- 1519
		if dlgRes == "cancel" then -- 1519
			self.titleConfirmNewGame = false -- 1522
			self:emitSound("back") -- 1523
			self:resetInput() -- 1524
		end -- 1524
		return {type = "none"} -- 1526
	end -- 1526
	if self.titleTutorialPrompt then -- 1526
		return self:drawFirstStartTutorialPrompt( -- 1530
			frame, -- 1530
			input, -- 1530
			uiDraw, -- 1530
			uiInkDraw, -- 1530
			uiArt, -- 1530
			uiGlow, -- 1530
			texts, -- 1530
			w, -- 1530
			h -- 1530
		) -- 1530
	end -- 1530
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1533
	if hit >= 0 or frame.keys.confirm then -- 1533
		local idx = hit >= 0 and hit or self.selected -- 1535
		local id = items[idx + 1].id -- 1536
		if id == "continue" then -- 1536
			self:emitSound("start") -- 1537
			return {type = "continue"} -- 1537
		end -- 1537
		if id == "start" then -- 1537
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1537
				self.titleConfirmNewGame = true -- 1540
				self.titleConfirmSel = 1 -- 1541
				self:emitSound("confirm") -- 1542
				self:resetInput() -- 1543
				return {type = "none"} -- 1544
			end -- 1544
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then -- 1544
				self.titleTutorialPrompt = true -- 1547
				self.titleTutorialSel = 0 -- 1548
				self:emitSound("confirm") -- 1549
				self:resetInput() -- 1550
				return {type = "none"} -- 1551
			end -- 1551
			self:emitSound("start") -- 1553
			return {type = "start"} -- 1554
		end -- 1554
		if id == "chapters" then -- 1554
			self:emitSound("confirm") -- 1556
			return {type = "openChapters"} -- 1556
		end -- 1556
		if id == "saves" then -- 1556
			self:openSaves(false) -- 1558
			self:emitSound("confirm") -- 1559
			return {type = "openSaves"} -- 1560
		end -- 1560
		if id == "settings" then -- 1560
			self:openSettings() -- 1563
			self:emitSound("confirm") -- 1564
			return {type = "openSettings"} -- 1565
		end -- 1565
		if id == "quit" then -- 1565
			self:emitSound("back") -- 1567
			return {type = "quit"} -- 1567
		end -- 1567
		self.tutorialBook:reset(frame.mode) -- 1568
		self.controlsTab = self.tutorialBook.modeTab -- 1569
		self.controlsTabManual = false -- 1570
		self:emitSound("confirm") -- 1571
		return {type = "openControls"} -- 1572
	end -- 1572
	return {type = "none"} -- 1574
end -- 1323
function MenuRenderer.prototype.drawTitlePortrait(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1578
	local fr = computePortraitFrame(w, h, frame.safe) -- 1589
	local cx = fr.centerX -- 1590
	local marginX = fr.marginX -- 1591
	fillVGradRect( -- 1593
		uiDraw, -- 1593
		0, -- 1593
		0, -- 1593
		w, -- 1593
		h * 0.58, -- 1593
		Color(9, 11, 18, 232), -- 1593
		Color(9, 11, 18, 0) -- 1593
	) -- 1593
	fillVGradRect( -- 1594
		uiDraw, -- 1594
		0, -- 1594
		h - 96, -- 1594
		w, -- 1594
		96, -- 1594
		Color(8, 10, 16, 150), -- 1594
		Color(8, 10, 16, 0) -- 1594
	) -- 1594
	local shortCanvas = h < 900 -- 1596
	local charStep = math.min(66, h * 0.052) -- 1597
	local titleTop = h - math.max(16, frame.safe.top * 0.55) - (shortCanvas and 70 or 96) -- 1598
	local sway = math.sin(self.time * 0.7) * 5 -- 1599
	drawMistCurve( -- 1600
		uiArt, -- 1600
		"title_mist_wisp", -- 1600
		cx + sway, -- 1600
		titleTop - charStep * 1.8, -- 1600
		math.min(w * 0.82, 360), -- 1600
		92, -- 1600
		PALETTE.jadeMist, -- 1600
		0.2, -- 1600
		-1 -- 1600
	) -- 1600
	uiArt:tryPlace( -- 1601
		"ink_petal_mist", -- 1601
		"title_petals", -- 1601
		cx, -- 1601
		titleTop - charStep * 2.2, -- 1601
		240, -- 1601
		230, -- 1601
		{ -- 1601
			color = toColor(PALETTE.inkMist), -- 1602
			opacity = 0.36, -- 1602
			layer = -1 -- 1602
		} -- 1602
	) -- 1602
	local brandW = math.min( -- 1606
		240, -- 1606
		w * 0.52, -- 1606
		shortCanvas and math.max( -- 1606
			150, -- 1606
			math.floor(h * 0.19 + 0.5) -- 1606
		) or 240 -- 1606
	) -- 1606
	local brandH = math.floor(brandW * 304 / 240 + 0.5) -- 1607
	local brandCy = titleTop - charStep * 1.5 -- 1608
	local placedBrandTitle = uiArt:tryPlace( -- 1609
		"brand_game_logo_v", -- 1609
		"title_brand_v", -- 1609
		cx, -- 1609
		brandCy, -- 1609
		brandW, -- 1609
		brandH, -- 1609
		{opacity = 0.98, layer = 3} -- 1609
	) -- 1609
	if not placedBrandTitle then -- 1609
		local c = 0 -- 1613
		do -- 1613
			c = 0 -- 1614
			while c < #VERTICAL_TITLE do -- 1614
				texts:put( -- 1615
					"title", -- 1616
					VERTICAL_TITLE[c + 1], -- 1617
					cx, -- 1618
					titleTop - c * charStep, -- 1619
					toColor(PALETTE.textBright), -- 1620
					0.5, -- 1621
					0.5, -- 1622
					"Center", -- 1623
					0, -- 1624
					0.98, -- 1625
					0.1, -- 1626
					Color(8, 10, 16, 210) -- 1627
				) -- 1627
				c = c + 1 -- 1614
			end -- 1614
		end -- 1614
		drawLoneSeal( -- 1630
			uiInkDraw, -- 1631
			uiArt, -- 1632
			texts, -- 1633
			"title_lone_seal_p", -- 1634
			cx + math.min(48, w * 0.1), -- 1635
			titleTop - 3 * charStep - 28, -- 1636
			26, -- 1637
			52, -- 1638
			"守", -- 1639
			"望", -- 1640
			PALETTE.sealRed, -- 1641
			PALETTE.sealText, -- 1642
			0.94, -- 1643
			4 -- 1644
		) -- 1644
	end -- 1644
	local titleAreaBottom = placedBrandTitle and brandCy - brandH * 0.5 - 18 or titleTop - 3 * charStep - 92 -- 1649
	if w >= 600 then -- 1649
		local colRightX = cx + math.min(150, w * 0.22) -- 1653
		local colLeftX = cx - math.min(150, w * 0.22) -- 1654
		local poemStep = 22 -- 1655
		local p = 0 -- 1656
		do -- 1656
			p = 0 -- 1657
			while p < #EPIGRAPH_RIGHT do -- 1657
				local ch = EPIGRAPH_RIGHT[p + 1] -- 1658
				if ch ~= "" then -- 1658
					texts:put( -- 1660
						"xs", -- 1660
						ch, -- 1660
						colRightX, -- 1660
						titleTop - 22 - p * poemStep, -- 1660
						toColor(PALETTE.textMid), -- 1660
						0.5, -- 1660
						0.5, -- 1660
						"Center", -- 1660
						0, -- 1660
						0.86, -- 1660
						0.08 -- 1660
					) -- 1660
				end -- 1660
				p = p + 1 -- 1657
			end -- 1657
		end -- 1657
		do -- 1657
			p = 0 -- 1663
			while p < #EPIGRAPH_LEFT do -- 1663
				texts:put( -- 1664
					"xs", -- 1664
					EPIGRAPH_LEFT[p + 1], -- 1664
					colLeftX, -- 1664
					titleTop - 68 - p * poemStep, -- 1664
					toColor(PALETTE.amberCore), -- 1664
					0.5, -- 1664
					0.5, -- 1664
					"Center", -- 1664
					0, -- 1664
					0.9, -- 1664
					0.08 -- 1664
				) -- 1664
				p = p + 1 -- 1663
			end -- 1663
		end -- 1663
	end -- 1663
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1669
		TITLE_ITEMS, -- 1671
		function(____, it) return it.id ~= "quit" end -- 1671
	) -- 1671
	local items = self.hasSession and ({ -- 1672
		{id = "continue", zh = "继续游戏"}, -- 1673
		table.unpack(baseItems) -- 1673
	}) or baseItems -- 1673
	if self.selected >= #items then -- 1673
		self.selected = 0 -- 1676
	end -- 1676
	local footerY = fr.bottomY + 18 -- 1678
	local minBottom = footerY + 40 -- 1679
	local maxTop = titleAreaBottom - 18 -- 1680
	local itemGap = math.max( -- 1681
		6, -- 1681
		math.min( -- 1681
			14, -- 1681
			math.floor(h * 0.011 + 0.5) -- 1681
		) -- 1681
	) -- 1681
	local fitH = math.floor((maxTop - minBottom - itemGap * (#items - 1)) / math.max(1, #items)) -- 1682
	local btnH = math.max( -- 1683
		30, -- 1683
		math.min(64, fitH) -- 1683
	) -- 1683
	local totalH = #items * btnH + (#items - 1) * itemGap -- 1684
	local slack = math.max(0, maxTop - minBottom - totalH) -- 1685
	local listTop = maxTop - math.floor(slack * 0.45) -- 1686
	local btnX = marginX -- 1687
	local btnW = w - marginX * 2 -- 1688
	local boxes = {} -- 1689
	local i = 0 -- 1690
	do -- 1690
		i = 0 -- 1691
		while i < #items do -- 1691
			boxes[#boxes + 1] = Rect(btnX, listTop - (i + 1) * btnH - i * itemGap, btnW, btnH) -- 1692
			i = i + 1 -- 1691
		end -- 1691
	end -- 1691
	local titleModalOpen = self.titleConfirmNewGame or self.titleTutorialPrompt -- 1695
	if not titleModalOpen then -- 1695
		local prevTitleSel = self.selected -- 1697
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1698
		if self.selected ~= prevTitleSel then -- 1698
			self:emitSound("hover") -- 1700
		end -- 1700
	end -- 1700
	do -- 1700
		i = 0 -- 1704
		while i < #items do -- 1704
			local box = boxes[i + 1] -- 1705
			local active = not titleModalOpen and self.selected == i -- 1706
			local cy = box.y + btnH * 0.5 -- 1707
			if active then -- 1707
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1709
				drawSilkRibbon( -- 1710
					uiDraw, -- 1710
					uiArt, -- 1710
					"title_rib_p_" .. tostring(i), -- 1710
					cx, -- 1710
					cy, -- 1710
					btnW + 20, -- 1710
					btnH - 4, -- 1710
					PALETTE.rougeSoft, -- 1710
					0.52 * breathe, -- 1710
					0 -- 1710
				) -- 1710
				drawHairline( -- 1711
					uiInkDraw, -- 1711
					uiArt, -- 1711
					"title_rib_line_p_" .. tostring(i), -- 1711
					cx, -- 1711
					box.y + 5, -- 1711
					btnW - 60, -- 1711
					PALETTE.silkLine, -- 1711
					0.42 * breathe, -- 1711
					false, -- 1711
					2 -- 1711
				) -- 1711
				drawBlossomDot( -- 1712
					uiInkDraw, -- 1712
					uiArt, -- 1712
					"title_dot_p_" .. tostring(i), -- 1712
					box.x + 28, -- 1712
					cy, -- 1712
					15, -- 1712
					PALETTE.rouge, -- 1712
					0.96, -- 1712
					4 -- 1712
				) -- 1712
				fillRadialGlow( -- 1713
					uiGlow, -- 1713
					box.x + 28, -- 1713
					cy, -- 1713
					22, -- 1713
					16, -- 1713
					toColor(PALETTE.rouge, 28 * breathe), -- 1713
					Color(182, 58, 56, 0), -- 1713
					10 -- 1713
				) -- 1713
			else -- 1713
				drawBlossomDot( -- 1715
					uiInkDraw, -- 1715
					uiArt, -- 1715
					"title_dot_p_" .. tostring(i), -- 1715
					box.x + 28, -- 1715
					cy, -- 1715
					8, -- 1715
					PALETTE.silkDim, -- 1715
					0.4, -- 1715
					3 -- 1715
				) -- 1715
			end -- 1715
			texts:put( -- 1717
				"md", -- 1718
				items[i + 1].zh, -- 1719
				box.x + 54, -- 1720
				cy, -- 1721
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1722
				0, -- 1723
				0.5, -- 1724
				"Left", -- 1725
				active and 4 or 2.6, -- 1726
				active and 1 or 0.88, -- 1727
				0.1 -- 1728
			) -- 1728
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1728
				texts:put( -- 1731
					"xs", -- 1732
					"· " .. self.sessionLabel, -- 1733
					box.x + btnW - 18, -- 1734
					cy, -- 1735
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1736
					1, -- 1737
					0.5, -- 1738
					"Right", -- 1739
					1.2, -- 1740
					active and 0.92 or 0.72, -- 1741
					0.08 -- 1742
				) -- 1742
			end -- 1742
			i = i + 1 -- 1704
		end -- 1704
	end -- 1704
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1747
	local badgeW = math.min(150, w * 0.28) -- 1748
	local badgeH = math.floor(badgeW * 54 / 168 + 0.5) -- 1749
	texts:put( -- 1750
		"xs", -- 1751
		fitVisualText(titleHint, w - marginX * 2 - badgeW - 24, 15), -- 1752
		marginX, -- 1753
		footerY, -- 1754
		toColor(PALETTE.textDim), -- 1755
		0, -- 1756
		0.5, -- 1757
		"Left", -- 1758
		1.2, -- 1759
		0.88, -- 1760
		0.08 -- 1761
	) -- 1761
	uiArt:tryPlace( -- 1764
		"brand_team_badge", -- 1764
		"title_team_badge", -- 1764
		w - marginX - badgeW * 0.5, -- 1764
		footerY, -- 1764
		badgeW, -- 1764
		badgeH, -- 1764
		{opacity = 0.92, layer = 3} -- 1764
	) -- 1764
	if self.titleConfirmNewGame then -- 1764
		local dlgRes = self:drawConfirmDialog( -- 1769
			frame, -- 1770
			uiDraw, -- 1771
			uiInkDraw, -- 1772
			uiArt, -- 1773
			texts, -- 1774
			w, -- 1775
			h, -- 1776
			"开启新旅程", -- 1777
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 1778
			"确认开始", -- 1779
			"取消返回", -- 1780
			self.titleConfirmSel, -- 1781
			function(sel) -- 1782
				self.titleConfirmSel = sel -- 1783
			end -- 1782
		) -- 1782
		if dlgRes == "confirm" then -- 1782
			self.titleConfirmNewGame = false -- 1787
			self:emitSound("start") -- 1788
			self:resetInput() -- 1789
			return {type = "start"} -- 1790
		end -- 1790
		if dlgRes == "cancel" then -- 1790
			self.titleConfirmNewGame = false -- 1793
			self:emitSound("back") -- 1794
			self:resetInput() -- 1795
		end -- 1795
		return {type = "none"} -- 1797
	end -- 1797
	if self.titleTutorialPrompt then -- 1797
		return self:drawFirstStartTutorialPrompt( -- 1801
			frame, -- 1801
			input, -- 1801
			uiDraw, -- 1801
			uiInkDraw, -- 1801
			uiArt, -- 1801
			uiGlow, -- 1801
			texts, -- 1801
			w, -- 1801
			h -- 1801
		) -- 1801
	end -- 1801
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1804
	if hit >= 0 or frame.keys.confirm then -- 1804
		local idx = hit >= 0 and hit or self.selected -- 1806
		local id = items[idx + 1].id -- 1807
		if id == "continue" then -- 1807
			self:emitSound("start") -- 1808
			return {type = "continue"} -- 1808
		end -- 1808
		if id == "start" then -- 1808
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1808
				self.titleConfirmNewGame = true -- 1811
				self.titleConfirmSel = 1 -- 1812
				self:emitSound("confirm") -- 1813
				self:resetInput() -- 1814
				return {type = "none"} -- 1815
			end -- 1815
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then -- 1815
				self.titleTutorialPrompt = true -- 1818
				self.titleTutorialSel = 0 -- 1819
				self:emitSound("confirm") -- 1820
				self:resetInput() -- 1821
				return {type = "none"} -- 1822
			end -- 1822
			self:emitSound("start") -- 1824
			return {type = "start"} -- 1825
		end -- 1825
		if id == "chapters" then -- 1825
			self:emitSound("confirm") -- 1827
			return {type = "openChapters"} -- 1827
		end -- 1827
		if id == "saves" then -- 1827
			self:openSaves(false) -- 1829
			self:emitSound("confirm") -- 1830
			return {type = "openSaves"} -- 1831
		end -- 1831
		if id == "settings" then -- 1831
			self:openSettings() -- 1834
			self:emitSound("confirm") -- 1835
			return {type = "openSettings"} -- 1836
		end -- 1836
		if id == "quit" then -- 1836
			self:emitSound("back") -- 1838
			return {type = "quit"} -- 1838
		end -- 1838
		self.tutorialBook:reset(frame.mode) -- 1839
		self.controlsTab = self.tutorialBook.modeTab -- 1840
		self.controlsTabManual = false -- 1841
		self:emitSound("confirm") -- 1842
		return {type = "openControls"} -- 1843
	end -- 1843
	return {type = "none"} -- 1845
end -- 1578
function MenuRenderer.prototype.drawFirstStartTutorialPrompt(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1849
	if frame.back or frame.rightClick then -- 1849
		self.titleTutorialPrompt = false -- 1861
		self:emitSound("back") -- 1862
		self:resetInput() -- 1863
		return {type = "none"} -- 1864
	end -- 1864
	local portrait = isPortraitCanvas(w, h) -- 1866
	local dlgW = portrait and w - math.max( -- 1867
		48, -- 1868
		math.min( -- 1868
			120, -- 1868
			math.max(frame.safe.left, frame.safe.right) * 2 -- 1868
		) -- 1868
	) or math.min(620, w - 96) -- 1868
	local dlgH = portrait and 384 or 278 -- 1870
	local dlgX = (w - dlgW) * 0.5 -- 1871
	local dlgY = (h - dlgH) * 0.5 -- 1872
	local btnW = portrait and dlgW - 48 or dlgW - 88 -- 1873
	local btnH = portrait and 52 or 40 -- 1874
	local btnGap = portrait and 12 or 10 -- 1875
	local btnX = portrait and dlgX + 24 or dlgX + 44 -- 1876
	local firstBtnY = portrait and dlgY + 30 + (btnH + btnGap) * 2 or dlgY + 124 -- 1877
	local boxes = { -- 1878
		Rect(btnX, firstBtnY, btnW, btnH), -- 1879
		Rect(btnX, firstBtnY - (btnH + btnGap), btnW, btnH), -- 1880
		Rect(btnX, firstBtnY - (btnH + btnGap) * 2, btnW, btnH) -- 1881
	} -- 1881
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1884
	local cur = self.titleTutorialSel -- 1885
	if frame.click and hit >= 0 then -- 1885
		cur = hit -- 1887
	elseif frame.keys.up or frame.keys.left or frame.wheelY > 0.25 then -- 1887
		cur = (cur + 2) % 3 -- 1889
	elseif frame.keys.down or frame.keys.right or frame.wheelY < -0.25 then -- 1889
		cur = (cur + 1) % 3 -- 1891
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1891
		cur = hit -- 1893
	end -- 1893
	if cur ~= self.titleTutorialSel then -- 1893
		self.titleTutorialSel = cur -- 1896
		self:emitSound("hover") -- 1897
	end -- 1897
	uiDraw:drawRect( -- 1900
		Rect(0, 0, w, h), -- 1900
		Color(6, 8, 14, 194) -- 1900
	) -- 1900
	uiDraw:drawRect( -- 1901
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1901
		Color(14, 18, 28, 246) -- 1901
	) -- 1901
	drawFiligreeCorners( -- 1902
		uiInkDraw, -- 1902
		uiArt, -- 1902
		"tut_prompt_frame", -- 1902
		dlgX, -- 1902
		dlgY, -- 1902
		dlgW, -- 1902
		dlgH, -- 1902
		PALETTE.amberCore, -- 1902
		0.85, -- 1902
		28, -- 1902
		true, -- 1902
		5 -- 1902
	) -- 1902
	local promptTitle = portrait and "初次启程 · 先熟悉操控？" or "初次启程 · 先熟悉操控与玩法？" -- 1903
	texts:put( -- 1904
		"lg", -- 1904
		promptTitle, -- 1904
		w * 0.5, -- 1904
		dlgY + dlgH - (portrait and 48 or 38), -- 1904
		toColor(PALETTE.textBright), -- 1904
		0.5, -- 1904
		0.5, -- 1904
		"Center", -- 1904
		2.2, -- 1904
		0.98, -- 1904
		0.1 -- 1904
	) -- 1904
	drawHairline( -- 1905
		uiInkDraw, -- 1905
		uiArt, -- 1905
		"tut_prompt_div", -- 1905
		w * 0.5, -- 1905
		dlgY + dlgH - (portrait and 76 or 64), -- 1905
		dlgW - 88, -- 1905
		PALETTE.silkDim, -- 1905
		0.58, -- 1905
		true, -- 1905
		4 -- 1905
	) -- 1905
	if portrait then -- 1905
		texts:put( -- 1907
			"xs", -- 1907
			"实战演练约 1 分钟，不留存档", -- 1907
			w * 0.5, -- 1907
			dlgY + dlgH - 104, -- 1907
			toColor(PALETTE.textMid), -- 1907
			0.5, -- 1907
			0.5, -- 1907
			"Center", -- 1907
			0.5, -- 1907
			0.92, -- 1907
			0.08 -- 1907
		) -- 1907
		texts:put( -- 1908
			"xs", -- 1908
			"随时可在标题页「新手教程」重看", -- 1908
			w * 0.5, -- 1908
			dlgY + dlgH - 126, -- 1908
			toColor(PALETTE.textDim), -- 1908
			0.5, -- 1908
			0.5, -- 1908
			"Center", -- 1908
			0.5, -- 1908
			0.86, -- 1908
			0.08 -- 1908
		) -- 1908
	else -- 1908
		texts:put( -- 1910
			"xs", -- 1910
			"实战演练约 1 分钟，不留存档；随时可在标题页「新手教程」重看。", -- 1910
			w * 0.5, -- 1910
			dlgY + dlgH - 86, -- 1910
			toColor(PALETTE.textMid), -- 1910
			0.5, -- 1910
			0.5, -- 1910
			"Center", -- 1910
			0.5, -- 1910
			0.92, -- 1910
			0.08 -- 1910
		) -- 1910
	end -- 1910
	local options = {{label = "进入新手演练（1 分钟上手 · 推荐）", accent = PALETTE.rouge, primary = true}, {label = "先看 4 页动态图解", accent = PALETTE.amberCore}, {label = "直接进入正篇", accent = PALETTE.silkLine}} -- 1913
	local bi = 0 -- 1918
	do -- 1918
		bi = 0 -- 1919
		while bi < 3 do -- 1919
			local bx = boxes[bi + 1] -- 1920
			local opt = options[bi + 1] -- 1921
			local isSel = cur == bi -- 1922
			if isSel and opt.primary then -- 1922
				fillRadialGlow( -- 1924
					uiGlow, -- 1924
					bx.x + bx.width * 0.5, -- 1924
					bx.y + bx.height * 0.5, -- 1924
					bx.width * 0.48, -- 1924
					28, -- 1924
					toColor(PALETTE.rouge, 52), -- 1924
					Color(182, 58, 56, 0), -- 1924
					12 -- 1924
				) -- 1924
			end -- 1924
			local fillCol = isSel and (opt.primary and toColor(PALETTE.rougeSoft, 210) or Color(28, 36, 52, 224)) or Color(18, 22, 32, 175) -- 1926
			uiInkDraw:drawRect( -- 1929
				bx, -- 1929
				fillCol, -- 1929
				isSel and 1.3 or 0.85, -- 1929
				toColor(isSel and opt.accent or PALETTE.silkDim, isSel and 235 or 140) -- 1929
			) -- 1929
			texts:put( -- 1930
				"sm", -- 1931
				opt.label, -- 1932
				bx.x + bx.width * 0.5, -- 1933
				bx.y + bx.height * 0.5, -- 1934
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 1935
				0.5, -- 1936
				0.5, -- 1937
				"Center", -- 1938
				1.4, -- 1939
				isSel and 1 or 0.86, -- 1940
				0.08 -- 1941
			) -- 1941
			bi = bi + 1 -- 1919
		end -- 1919
	end -- 1919
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1919
		self.titleTutorialPrompt = false -- 1946
		input.settings.tutorialPrompted = true -- 1947
		saveControlSettings(input.settings) -- 1948
		self:resetInput() -- 1949
		if cur == 0 then -- 1949
			self:emitSound("start") -- 1951
			return {type = "startTutorial"} -- 1952
		end -- 1952
		if cur == 1 then -- 1952
			self.tutorialBook:reset(frame.mode) -- 1955
			self.controlsTab = self.tutorialBook.modeTab -- 1956
			self.controlsTabManual = false -- 1957
			self:emitSound("confirm") -- 1958
			return {type = "openControls"} -- 1959
		end -- 1959
		self:emitSound("start") -- 1961
		return {type = "start"} -- 1962
	end -- 1962
	return {type = "none"} -- 1964
end -- 1849
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected, subMessage) -- 1968
	if frame.back or frame.rightClick then -- 1968
		return "cancel" -- 1985
	end -- 1985
	local hasSub = subMessage ~= nil and subMessage ~= "" -- 1987
	local portrait = isPortraitCanvas(w, h) -- 1988
	local dlgW = portrait and w - math.max( -- 1989
		48, -- 1990
		math.min( -- 1990
			120, -- 1990
			math.max(frame.safe.left, frame.safe.right) * 2 -- 1990
		) -- 1990
	) or math.min(540, w - 120) -- 1990
	local dlgH = portrait and (hasSub and 328 or 292) or (hasSub and 248 or 224) -- 1992
	local dlgX = (w - dlgW) * 0.5 -- 1993
	local dlgY = (h - dlgH) * 0.5 -- 1994
	local btnW = portrait and dlgW - 56 or 166 -- 1995
	local btnH = portrait and 52 or 40 -- 1996
	local btnGap = portrait and 12 or 28 -- 1997
	local btnY = portrait and dlgY + 26 or dlgY + 28 -- 1998
	local btn0X = portrait and dlgX + 28 or w * 0.5 - btnW - btnGap * 0.5 -- 1999
	local btn1X = portrait and dlgX + 28 or w * 0.5 + btnGap * 0.5 -- 2000
	local btn0Y = portrait and btnY + btnH + btnGap or btnY -- 2002
	local boxes = { -- 2003
		Rect(btn0X, btn0Y, btnW, btnH), -- 2003
		Rect(btn1X, btnY, btnW, btnH) -- 2003
	} -- 2003
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 2005
	local cur = selected -- 2006
	if frame.click and hit >= 0 then -- 2006
		cur = hit -- 2008
	elseif frame.keys.left or frame.keys.up then -- 2008
		cur = 0 -- 2010
	elseif frame.keys.right or frame.keys.down then -- 2010
		cur = 1 -- 2012
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 2012
		cur = hit -- 2014
	end -- 2014
	if cur ~= selected then -- 2014
		setSelected(cur) -- 2017
		self:emitSound("hover") -- 2018
	end -- 2018
	uiDraw:drawRect( -- 2021
		Rect(0, 0, w, h), -- 2021
		Color(6, 8, 14, 186) -- 2021
	) -- 2021
	uiDraw:drawRect( -- 2022
		Rect(dlgX, dlgY, dlgW, dlgH), -- 2022
		Color(14, 17, 26, 244) -- 2022
	) -- 2022
	drawFiligreeCorners( -- 2023
		uiInkDraw, -- 2023
		uiArt, -- 2023
		"confirm_dlg_frame", -- 2023
		dlgX, -- 2023
		dlgY, -- 2023
		dlgW, -- 2023
		dlgH, -- 2023
		PALETTE.silkLine, -- 2023
		0.85, -- 2023
		28, -- 2023
		true, -- 2023
		5 -- 2023
	) -- 2023
	local headY = portrait and dlgY + dlgH - 52 or dlgY + dlgH - 44 -- 2024
	texts:put( -- 2025
		portrait and "lg" or "lg", -- 2025
		heading, -- 2025
		w * 0.5, -- 2025
		headY, -- 2025
		toColor(PALETTE.textBright), -- 2025
		0.5, -- 2025
		0.5, -- 2025
		"Center", -- 2025
		portrait and 1.6 or 3, -- 2025
		0.98, -- 2025
		0.1 -- 2025
	) -- 2025
	drawHairline( -- 2026
		uiInkDraw, -- 2026
		uiArt, -- 2026
		"confirm_dlg_div", -- 2026
		w * 0.5, -- 2026
		headY - 28, -- 2026
		dlgW - 84, -- 2026
		PALETTE.silkDim, -- 2026
		0.56, -- 2026
		true, -- 2026
		4 -- 2026
	) -- 2026
	if hasSub then -- 2026
		if portrait then -- 2026
			local msgWrap = wrapBlock(message, dlgW - 56, 18, 0.8) -- 2029
			local mi = 0 -- 2030
			do -- 2030
				mi = 0 -- 2031
				while mi < #msgWrap.lines do -- 2031
					texts:put( -- 2032
						"sm", -- 2032
						msgWrap.lines[mi + 1], -- 2032
						w * 0.5, -- 2032
						headY - 56 - mi * 23, -- 2032
						toColor(PALETTE.textBright), -- 2032
						0.5, -- 2032
						0.5, -- 2032
						"Center", -- 2032
						0.8, -- 2032
						0.96, -- 2032
						0.08 -- 2032
					) -- 2032
					mi = mi + 1 -- 2031
				end -- 2031
			end -- 2031
			local subWrap = wrapBlock(subMessage, dlgW - 56, 15, 0.6) -- 2034
			local subStartY = headY - 56 - #msgWrap.lines * 23 - 6 -- 2035
			do -- 2035
				mi = 0 -- 2036
				while mi < #subWrap.lines do -- 2036
					texts:put( -- 2037
						"xs", -- 2037
						subWrap.lines[mi + 1], -- 2037
						w * 0.5, -- 2037
						subStartY - mi * 19, -- 2037
						toColor(PALETTE.textDim), -- 2037
						0.5, -- 2037
						0.5, -- 2037
						"Center", -- 2037
						0.6, -- 2037
						0.9, -- 2037
						0.08 -- 2037
					) -- 2037
					mi = mi + 1 -- 2036
				end -- 2036
			end -- 2036
		else -- 2036
			texts:put( -- 2040
				"sm", -- 2040
				message, -- 2040
				w * 0.5, -- 2040
				dlgY + dlgH - 104, -- 2040
				toColor(PALETTE.textBright), -- 2040
				0.5, -- 2040
				0.5, -- 2040
				"Center", -- 2040
				0.8, -- 2040
				0.96, -- 2040
				0.08 -- 2040
			) -- 2040
			texts:put( -- 2041
				"xs", -- 2041
				subMessage, -- 2041
				w * 0.5, -- 2041
				dlgY + dlgH - 136, -- 2041
				toColor(PALETTE.textDim), -- 2041
				0.5, -- 2041
				0.5, -- 2041
				"Center", -- 2041
				0.6, -- 2041
				0.9, -- 2041
				0.08 -- 2041
			) -- 2041
		end -- 2041
	else -- 2041
		if portrait then -- 2041
			local msgWrap = wrapBlock(message, dlgW - 56, 18, 0.8) -- 2045
			local startY = headY - (#msgWrap.lines > 1 and 58 or 66) -- 2046
			local mi = 0 -- 2047
			do -- 2047
				mi = 0 -- 2048
				while mi < #msgWrap.lines do -- 2048
					texts:put( -- 2049
						"sm", -- 2049
						msgWrap.lines[mi + 1], -- 2049
						w * 0.5, -- 2049
						startY - mi * 24, -- 2049
						toColor(PALETTE.textBright), -- 2049
						0.5, -- 2049
						0.5, -- 2049
						"Center", -- 2049
						0.8, -- 2049
						0.94, -- 2049
						0.08 -- 2049
					) -- 2049
					mi = mi + 1 -- 2048
				end -- 2048
			end -- 2048
		else -- 2048
			texts:put( -- 2052
				"sm", -- 2052
				message, -- 2052
				w * 0.5, -- 2052
				dlgY + dlgH - 110, -- 2052
				toColor(PALETTE.textMid), -- 2052
				0.5, -- 2052
				0.5, -- 2052
				"Center", -- 2052
				0.8, -- 2052
				0.94, -- 2052
				0.08 -- 2052
			) -- 2052
		end -- 2052
	end -- 2052
	local labels = {confirmLabel, cancelLabel} -- 2056
	local bi = 0 -- 2057
	do -- 2057
		bi = 0 -- 2058
		while bi < 2 do -- 2058
			local bx = boxes[bi + 1] -- 2059
			local isSel = cur == bi -- 2060
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 2061
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 2064
			uiInkDraw:drawRect( -- 2067
				bx, -- 2067
				fillCol, -- 2067
				1.1, -- 2067
				toColor(borderCol, isSel and 235 or 145) -- 2067
			) -- 2067
			texts:put( -- 2068
				"sm", -- 2069
				labels[bi + 1], -- 2070
				bx.x + bx.width * 0.5, -- 2071
				bx.y + bx.height * 0.5, -- 2072
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 2073
				0.5, -- 2074
				0.5, -- 2075
				"Center", -- 2076
				2, -- 2077
				isSel and 1 or 0.84, -- 2078
				0.08 -- 2079
			) -- 2079
			bi = bi + 1 -- 2058
		end -- 2058
	end -- 2058
	if frame.click and hit >= 0 or frame.keys.confirm then -- 2058
		return cur == 0 and "confirm" or "cancel" -- 2084
	end -- 2084
	return "none" -- 2086
end -- 1968
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 2089
	local label = "仍要返回标题" -- 2093
	if action.type == "quit" then -- 2093
		label = "仍要退出" -- 2094
	end -- 2094
	if action.type == "jump" then -- 2094
		label = "仍要进入章节" -- 2095
	end -- 2095
	local decision = self:drawConfirmDialog( -- 2096
		frame, -- 2097
		uiDraw, -- 2097
		uiInkDraw, -- 2097
		uiArt, -- 2097
		texts, -- 2097
		w, -- 2097
		h, -- 2097
		"自动存档失败", -- 2098
		"现在离开会丢失上次存档后的进度。", -- 2098
		label, -- 2098
		"留在游戏", -- 2098
		self.unsavedExitSel, -- 2099
		function(sel) -- 2099
			self.unsavedExitSel = sel -- 2099
		end -- 2099
	) -- 2099
	if decision ~= "none" then -- 2099
		self.unsavedExit = nil -- 2102
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 2103
		self:resetInput() -- 2104
	end -- 2104
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 2106
end -- 2089
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 2110
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 2122
	if #self.saveSlots == 0 then -- 2122
		self:refreshSaveSlots() -- 2124
	end -- 2124
	local slots = self.saveSlots -- 2126
	if self.saveSelected >= #slots then -- 2126
		self.saveSelected = 0 -- 2128
	end -- 2128
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 2128
		self:emitSound("back") -- 2132
		return backAction -- 2133
	end -- 2133
	uiDraw:drawRect( -- 2136
		Rect(0, 0, w, h), -- 2136
		Color(10, 12, 19, 208) -- 2136
	) -- 2136
	local target = getActiveTarget() -- 2138
	local ____opt_8 = getReleaseConfig() -- 2138
	local isPortableSave = (____opt_8 and ____opt_8.saveLayout) == "portable" -- 2139
	local portrait = isPortraitCanvas(w, h) -- 2140
	local pfr = computePortraitFrame(w, h, frame.safe) -- 2141
	local marginX = portrait and pfr.marginX or math.max( -- 2142
		96, -- 2142
		56 + math.max(frame.safe.left, frame.safe.right) -- 2142
	) -- 2142
	local topHeadY = portrait and pfr.topY or h - 58 - frame.safe.top * 0.35 -- 2143
	texts:put( -- 2144
		"lg", -- 2144
		fromPause and "存取档案" or "读取存档", -- 2144
		marginX, -- 2144
		topHeadY, -- 2144
		toColor(PALETTE.textBright), -- 2144
		0, -- 2144
		0.5, -- 2144
		"Left", -- 2144
		4, -- 2144
		0.98, -- 2144
		0.1 -- 2144
	) -- 2144
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or (isPortableSave and "便携目录 saves/ · 支持自动存档与三处独立槽位" or "本机存档 · 支持自动存档与三处独立槽位") -- 2145
	if portrait then -- 2145
		texts:put( -- 2151
			"xs", -- 2151
			subDesc, -- 2151
			marginX, -- 2151
			topHeadY - 28, -- 2151
			toColor(PALETTE.amberCore), -- 2151
			0, -- 2151
			0.5, -- 2151
			"Left", -- 2151
			1.2, -- 2151
			0.86, -- 2151
			0.08 -- 2151
		) -- 2151
	else -- 2151
		texts:put( -- 2153
			"xs", -- 2153
			subDesc, -- 2153
			marginX + 168, -- 2153
			topHeadY - 2, -- 2153
			toColor(PALETTE.amberCore), -- 2153
			0, -- 2153
			0.5, -- 2153
			"Left", -- 2153
			1.2, -- 2153
			0.86, -- 2153
			0.08 -- 2153
		) -- 2153
	end -- 2153
	drawHairline( -- 2155
		uiInkDraw, -- 2155
		uiArt, -- 2155
		"saves_top_line", -- 2155
		w * 0.5, -- 2155
		topHeadY - (portrait and 48 or 30), -- 2155
		w - marginX * 2, -- 2155
		PALETTE.silkDim, -- 2155
		0.6, -- 2155
		true, -- 2155
		2 -- 2155
	) -- 2155
	local panelW = portrait and w - marginX * 2 or math.min(880, w - marginX * 2) -- 2157
	local panelX = (w - panelW) * 0.5 -- 2158
	local cardGap = portrait and 14 or 16 -- 2159
	local footerBase = portrait and pfr.bottomY + 10 or 38 + frame.safe.bottom * 0.45 -- 2160
	local listTop = portrait and topHeadY - 66 or topHeadY - 58 -- 2161
	local listBottom = portrait and footerBase + 72 or 0 -- 2162
	local cardH = 92 -- 2163
	if portrait then -- 2163
		local avail = math.max(#slots * 104, listTop - listBottom) -- 2165
		cardH = math.max( -- 2166
			104, -- 2166
			math.min( -- 2166
				168, -- 2166
				math.floor((avail - cardGap * (#slots - 1)) / math.max(1, #slots)) -- 2166
			) -- 2166
		) -- 2166
	end -- 2166
	local cardsTotalH = #slots * cardH + math.max(0, #slots - 1) * cardGap -- 2168
	local cardsSlack = portrait and math.max(0, listTop - listBottom - cardsTotalH) or 0 -- 2169
	local firstTop = listTop - math.floor(cardsSlack * 0.5) -- 2170
	local cardBoxes = {} -- 2171
	local i = 0 -- 2172
	do -- 2172
		i = 0 -- 2173
		while i < #slots do -- 2173
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 2174
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 2175
			i = i + 1 -- 2173
		end -- 2173
	end -- 2173
	local function actionsForSlot(slot) -- 2178
		local acts = {} -- 2179
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 2179
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 2181
		end -- 2181
		if slot.exists then -- 2181
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 2184
		end -- 2184
		if slot.status ~= "missing" then -- 2184
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 2187
		end -- 2187
		return acts -- 2189
	end -- 2178
	if self.saveConfirmKind == "" then -- 2178
		local prevSel = self.saveSelected -- 2193
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 2194
		if self.saveSelected ~= prevSel then -- 2194
			self.saveActionSelected = 0 -- 2196
			self:emitSound("hover") -- 2197
		end -- 2197
	end -- 2197
	local function slotTitleOf(id) -- 2201
		if id == "auto" then -- 2201
			return "自动存档" -- 2202
		end -- 2202
		if id == 1 then -- 2202
			return "档案一" -- 2203
		end -- 2203
		if id == 2 then -- 2203
			return "档案二" -- 2204
		end -- 2204
		return "档案三" -- 2205
	end -- 2201
	local activeActionBoxes = {} -- 2208
	local activeActions = {} -- 2209
	do -- 2209
		i = 0 -- 2211
		while i < #slots do -- 2211
			local slot = slots[i + 1] -- 2212
			local box = cardBoxes[i + 1] -- 2213
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 2214
			local acts = actionsForSlot(slot) -- 2215
			if self.saveSelected == i then -- 2215
				activeActions = acts -- 2217
				if self.saveActionSelected >= #acts then -- 2217
					self.saveActionSelected = 0 -- 2219
				end -- 2219
			end -- 2219
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 2223
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 2224
			uiInkDraw:drawRect( -- 2225
				box, -- 2225
				cardBg, -- 2225
				active and 1.3 or 0.8, -- 2225
				toColor(cardBorder, active and 225 or 120) -- 2225
			) -- 2225
			local touchBtn = frame.mode == "touch" -- 2227
			local portraitBtnH = math.max( -- 2228
				32, -- 2228
				math.min( -- 2228
					touchBtn and 44 or 36, -- 2228
					math.floor(cardH * 0.28 + 0.5) -- 2228
				) -- 2228
			) -- 2228
			local portraitActY = box.y + 8 -- 2229
			local portraitTitleY = box.y + cardH - math.floor(cardH * 0.26 + 0.5) -- 2230
			local portraitPartsY = portrait and portraitActY + portraitBtnH + 14 or box.y + 26 -- 2231
			local dotY = portrait and portraitTitleY or box.y + box.height - 28 -- 2232
			if active then -- 2232
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 2234
				drawSilkRibbon( -- 2235
					uiDraw, -- 2235
					uiArt, -- 2235
					"save_rib_" .. tostring(i), -- 2235
					panelX + panelW * 0.5, -- 2235
					box.y + box.height * 0.5, -- 2235
					panelW + 10, -- 2235
					box.height - 6, -- 2235
					PALETTE.rougeSoft, -- 2235
					0.24 * breathe, -- 2235
					0 -- 2235
				) -- 2235
				drawBlossomDot( -- 2236
					uiInkDraw, -- 2236
					uiArt, -- 2236
					"save_dot_" .. tostring(i), -- 2236
					box.x + 22, -- 2236
					dotY, -- 2236
					13, -- 2236
					PALETTE.rouge, -- 2236
					0.96, -- 2236
					4 -- 2236
				) -- 2236
				fillRadialGlow( -- 2237
					uiGlow, -- 2237
					box.x + 22, -- 2237
					dotY, -- 2237
					18, -- 2237
					14, -- 2237
					toColor(PALETTE.rouge, 24 * breathe), -- 2237
					Color(182, 58, 56, 0), -- 2237
					10 -- 2237
				) -- 2237
			else -- 2237
				drawBlossomDot( -- 2239
					uiInkDraw, -- 2239
					uiArt, -- 2239
					"save_dot_" .. tostring(i), -- 2239
					box.x + 22, -- 2239
					dotY, -- 2239
					7, -- 2239
					PALETTE.silkDim, -- 2239
					0.48, -- 2239
					3 -- 2239
				) -- 2239
			end -- 2239
			local titleX = box.x + 44 -- 2242
			local titleY = portrait and portraitTitleY or box.y + box.height - 28 -- 2243
			local tagX = portrait and box.x + math.min(170, panelW * 0.36) or titleX + 118 -- 2244
			texts:put( -- 2245
				"md", -- 2245
				slotTitleOf(slot.id), -- 2245
				titleX, -- 2245
				titleY, -- 2245
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2245
				0, -- 2245
				0.5, -- 2245
				"Left", -- 2245
				2.2, -- 2245
				active and 1 or 0.88, -- 2245
				0.08 -- 2245
			) -- 2245
			if slot.exists then -- 2245
				local rt = themeOf(slot.roomKey) -- 2248
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 2249
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 2250
				texts:put( -- 2251
					"sm", -- 2251
					chapTag, -- 2251
					tagX, -- 2251
					titleY, -- 2251
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 2251
					0, -- 2251
					0.5, -- 2251
					"Left", -- 2251
					1.4, -- 2251
					0.94, -- 2251
					0.08 -- 2251
				) -- 2251
				local parts = {} -- 2253
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 2254
				local dur = formatPlayDuration(slot.playSeconds) -- 2255
				if dur ~= "" then -- 2255
					parts[#parts + 1] = "时长 " .. dur -- 2257
				end -- 2257
				local savedStr = formatSavedAt(slot.savedAt) -- 2259
				if savedStr ~= "" then -- 2259
					parts[#parts + 1] = "保存于 " .. savedStr -- 2261
				end -- 2261
				if slot.recovered then -- 2261
					parts[#parts + 1] = "备份恢复" -- 2264
				end -- 2264
				local partsStr = table.concat(parts, "   ·   ") -- 2266
				texts:put( -- 2267
					"xs", -- 2267
					portrait and fitVisualText(partsStr, panelW - 88, 15) or partsStr, -- 2267
					titleX, -- 2267
					portraitPartsY, -- 2267
					toColor(PALETTE.textDim), -- 2267
					0, -- 2267
					0.5, -- 2267
					"Left", -- 2267
					0.8, -- 2267
					0.88, -- 2267
					0.08 -- 2267
				) -- 2267
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 2267
				texts:put( -- 2269
					"sm", -- 2269
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 2269
					tagX, -- 2269
					titleY, -- 2269
					toColor(PALETTE.rouge), -- 2269
					0, -- 2269
					0.5, -- 2269
					"Left", -- 2269
					1.4, -- 2269
					0.94, -- 2269
					0.08 -- 2269
				) -- 2269
				texts:put( -- 2270
					"xs", -- 2270
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 2270
					titleX, -- 2270
					portraitPartsY, -- 2270
					toColor(PALETTE.textDim), -- 2270
					0, -- 2270
					0.5, -- 2270
					"Left", -- 2270
					0.8, -- 2270
					0.82, -- 2270
					0.08 -- 2270
				) -- 2270
			else -- 2270
				texts:put( -- 2272
					"sm", -- 2272
					"空档", -- 2272
					tagX, -- 2272
					titleY, -- 2272
					toColor(PALETTE.textDim), -- 2272
					0, -- 2272
					0.5, -- 2272
					"Left", -- 2272
					1.4, -- 2272
					0.72, -- 2272
					0.08 -- 2272
				) -- 2272
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and (portrait and "轻触下方「存入此档」保存当前进度" or "轻触右侧「存入此档」保存当前进度") or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. (portrait and " 或点下方「存入此档」保存进度" or " 或点右侧「存入此档」保存进度") or (portrait and "按回车或点击下方「存入此档」保存当前进度" or "按回车或点击右侧「存入此档」保存当前进度"))) or "游玩中可在暂歇菜单手动保存") -- 2273
				texts:put( -- 2282
					"xs", -- 2282
					emptyTip, -- 2282
					titleX, -- 2282
					portraitPartsY, -- 2282
					toColor(PALETTE.textDim), -- 2282
					0, -- 2282
					0.5, -- 2282
					"Left", -- 2282
					0.8, -- 2282
					0.7, -- 2282
					0.08 -- 2282
				) -- 2282
			end -- 2282
			local btnW = touchBtn and 102 or 88 -- 2286
			local btnH = touchBtn and 38 or 30 -- 2287
			local btnGap = touchBtn and 10 or 8 -- 2288
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 2289
			local actStartX = portrait and box.x + math.floor(panelW * 0.04 + 0.5) or box.x + box.width - 18 - totalActW -- 2290
			local actY = portrait and portraitActY or box.y + (box.height - btnH) * 0.5 -- 2293
			local portraitColW = math.floor((panelW - math.floor(panelW * 0.08 + 0.5) - 20) / 3) -- 2294
			local rowBtnBoxes = {} -- 2295
			local ai = 0 -- 2296
			do -- 2296
				ai = 0 -- 2297
				while ai < #acts do -- 2297
					local bx = Rect(portrait and actStartX + ai * (portraitColW + 10) or actStartX + ai * (btnW + btnGap), actY, portrait and portraitColW or btnW, portrait and portraitBtnH or btnH) -- 2298
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 2304
					local btnFocused = active and self.saveActionSelected == ai -- 2305
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 2306
					local highlight = btnFocused or btnHover -- 2307
					local isDel = acts[ai + 1].id == "delete" -- 2308
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 2309
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 2312
					uiInkDraw:drawRect( -- 2315
						bx, -- 2315
						bg, -- 2315
						1, -- 2315
						toColor(bd, highlight and 235 or 135) -- 2315
					) -- 2315
					texts:put( -- 2316
						"xs", -- 2317
						acts[ai + 1].zh, -- 2318
						bx.x + bx.width * 0.5, -- 2319
						bx.y + bx.height * 0.5, -- 2320
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 2321
						0.5, -- 2322
						0.5, -- 2323
						"Center", -- 2324
						0.8, -- 2325
						highlight and 1 or 0.86, -- 2326
						0.08 -- 2327
					) -- 2327
					ai = ai + 1 -- 2297
				end -- 2297
			end -- 2297
			if self.saveSelected == i then -- 2297
				activeActionBoxes = rowBtnBoxes -- 2331
			end -- 2331
			i = i + 1 -- 2211
		end -- 2211
	end -- 2211
	local backX = marginX -- 2335
	local backY = portrait and footerBase or 38 + frame.safe.bottom * 0.45 -- 2336
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 2337
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 2338
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 2339
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 2342
	drawSilkKeycap( -- 2343
		uiInkDraw, -- 2343
		texts, -- 2343
		backX, -- 2343
		backY + 4, -- 2343
		savesKeyW, -- 2343
		24, -- 2343
		savesBackKey, -- 2343
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 2343
		0.92, -- 2343
		backHover -- 2343
	) -- 2343
	texts:put( -- 2344
		"sm", -- 2344
		fromPause and "返回暂停" or "返回标题", -- 2344
		backX + savesKeyW + 12, -- 2344
		backY + 16, -- 2344
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 2344
		0, -- 2344
		0.5, -- 2344
		"Left", -- 2344
		1.8, -- 2344
		0.9, -- 2344
		0.08 -- 2344
	) -- 2344
	local savesRightHint = frame.mode == "touch" and (portrait and "轻触槽位或下方按钮操作" or "轻触槽位或右侧按钮操作") or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 2345
	if portrait then -- 2345
		texts:put( -- 2352
			"xs", -- 2352
			savesRightHint, -- 2352
			marginX, -- 2352
			backY + 46, -- 2352
			toColor(PALETTE.textDim), -- 2352
			0, -- 2352
			0.5, -- 2352
			"Left", -- 2352
			1.2, -- 2352
			0.78, -- 2352
			0.08 -- 2352
		) -- 2352
	else -- 2352
		texts:put( -- 2354
			"xs", -- 2354
			savesRightHint, -- 2354
			w - marginX, -- 2354
			backY + 16, -- 2354
			toColor(PALETTE.textDim), -- 2354
			1, -- 2354
			0.5, -- 2354
			"Right", -- 2354
			1.2, -- 2354
			0.78, -- 2354
			0.08 -- 2354
		) -- 2354
	end -- 2354
	if self.saveConfirmKind ~= "" then -- 2354
		local isDel = self.saveConfirmKind == "delete" -- 2358
		local dlgRes = self:drawConfirmDialog( -- 2359
			frame, -- 2360
			uiDraw, -- 2361
			uiInkDraw, -- 2362
			uiArt, -- 2363
			texts, -- 2364
			w, -- 2365
			h, -- 2366
			isDel and "删除存档" or "覆盖存档", -- 2367
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 2368
			isDel and "确认删除" or "确认覆盖", -- 2371
			"取消", -- 2372
			self.saveConfirmSel, -- 2373
			function(sel) -- 2374
				self.saveConfirmSel = sel -- 2375
			end -- 2374
		) -- 2374
		if dlgRes == "confirm" then -- 2374
			local kind = self.saveConfirmKind -- 2379
			local slotId = self.saveConfirmSlot -- 2380
			self.saveConfirmKind = "" -- 2381
			self:resetInput() -- 2382
			self:emitSound(kind == "delete" and "back" or "confirm") -- 2383
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 2384
		end -- 2384
		if dlgRes == "cancel" then -- 2384
			self.saveConfirmKind = "" -- 2387
			self:emitSound("back") -- 2388
			self:resetInput() -- 2389
		end -- 2389
		return {type = "none"} -- 2391
	end -- 2391
	if frame.click and backHover then -- 2391
		self:emitSound("back") -- 2395
		return backAction -- 2396
	end -- 2396
	if #activeActions > 0 then -- 2396
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 2400
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 2400
			self.saveActionSelected = hitAct -- 2402
			self:emitSound("hover") -- 2403
		end -- 2403
		if frame.keys.left then -- 2403
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 2406
			self:emitSound("hover") -- 2407
		elseif frame.keys.right then -- 2407
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 2409
			self:emitSound("hover") -- 2410
		end -- 2410
		local triggerIdx = -1 -- 2413
		if frame.click and hitAct >= 0 then -- 2413
			self.saveActionSelected = hitAct -- 2415
			triggerIdx = hitAct -- 2416
		elseif frame.keys.confirm then -- 2416
			triggerIdx = self.saveActionSelected -- 2418
		end -- 2418
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 2418
			local chosen = activeActions[triggerIdx + 1] -- 2422
			local slot = slots[self.saveSelected + 1] -- 2423
			if chosen.id == "load" then -- 2423
				self:emitSound("start") -- 2425
				self:resetInput() -- 2426
				return {type = "loadSlot", slot = slot.id} -- 2427
			end -- 2427
			if chosen.id == "save" then -- 2427
				if slot.status ~= "missing" then -- 2427
					self.saveConfirmKind = "overwrite" -- 2431
					self.saveConfirmSlot = slot.id -- 2432
					self.saveConfirmSel = 1 -- 2433
					self:emitSound("confirm") -- 2434
					self:resetInput() -- 2435
					return {type = "none"} -- 2436
				end -- 2436
				self:emitSound("confirm") -- 2438
				self:resetInput() -- 2439
				return {type = "saveSlot", slot = slot.id} -- 2440
			end -- 2440
			if chosen.id == "delete" then -- 2440
				self.saveConfirmKind = "delete" -- 2443
				self.saveConfirmSlot = slot.id -- 2444
				self.saveConfirmSel = 1 -- 2445
				self:emitSound("confirm") -- 2446
				self:resetInput() -- 2447
				return {type = "none"} -- 2448
			end -- 2448
		end -- 2448
	end -- 2448
	return {type = "none"} -- 2453
end -- 2110
function MenuRenderer.prototype.navigateChapter(self, cur, keys) -- 2456
	local entry = CHAPTERS[cur + 1] -- 2457
	if entry == nil then -- 2457
		return 0 -- 2459
	end -- 2459
	if keys.left then -- 2459
		if cur == COMMON_START then -- 2459
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 2459
				return MUSEUM_CHAPTER_IDX -- 2464
			end -- 2464
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 2466
		end -- 2466
		if cur == SOLDIER_START or cur == CHILD_START then -- 2466
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 2469
		end -- 2469
		if cur == MUSEUM_CHAPTER_IDX then -- 2469
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 2472
		end -- 2472
		return math.max(0, cur - 1) -- 2474
	end -- 2474
	if keys.right then -- 2474
		if cur == GATE_CHAPTER_IDX then -- 2474
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 2474
				return CHILD_START -- 2479
			end -- 2479
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 2481
		end -- 2481
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 2481
			self.lastEndingSelected = cur -- 2484
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 2485
		end -- 2485
		if cur == MUSEUM_CHAPTER_IDX then -- 2485
			return COMMON_START -- 2488
		end -- 2488
		return math.min(#CHAPTERS - 1, cur + 1) -- 2490
	end -- 2490
	if keys.down then -- 2490
		if entry.track == "common" then -- 2490
			local next = nearestOnTrack("soldier", entry.col) -- 2494
			return next >= 0 and next or cur -- 2495
		end -- 2495
		if entry.track == "soldier" then -- 2495
			local next = nearestOnTrack("child", entry.col) -- 2498
			return next >= 0 and next or cur -- 2499
		end -- 2499
		if entry.track == "extra" and CHILD_END_IDX >= 0 then -- 2499
			return CHILD_END_IDX -- 2502
		end -- 2502
		return cur -- 2504
	end -- 2504
	if keys.up then -- 2504
		if entry.track == "child" then -- 2504
			local next = nearestOnTrack("soldier", entry.col) -- 2508
			return next >= 0 and next or cur -- 2509
		end -- 2509
		if entry.track == "soldier" then -- 2509
			local next = nearestOnTrack("common", entry.col) -- 2512
			return next >= 0 and next or cur -- 2513
		end -- 2513
		if entry.track == "extra" and SOLDIER_END_IDX >= 0 then -- 2513
			return SOLDIER_END_IDX -- 2516
		end -- 2516
		return cur -- 2518
	end -- 2518
	return cur -- 2520
end -- 2456
function MenuRenderer.prototype.navigateChapterPortrait(self, cur, keys) -- 2524
	local entry = CHAPTERS[cur + 1] -- 2525
	if entry == nil then -- 2525
		return 0 -- 2527
	end -- 2527
	if keys.up then -- 2527
		if cur == COMMON_START then -- 2527
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 2527
				return MUSEUM_CHAPTER_IDX -- 2532
			end -- 2532
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 2534
		end -- 2534
		if cur == SOLDIER_START or cur == CHILD_START then -- 2534
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 2537
		end -- 2537
		if cur == MUSEUM_CHAPTER_IDX then -- 2537
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 2540
		end -- 2540
		return math.max(0, cur - 1) -- 2542
	end -- 2542
	if keys.down then -- 2542
		if cur == GATE_CHAPTER_IDX then -- 2542
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 2542
				return CHILD_START -- 2547
			end -- 2547
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 2549
		end -- 2549
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 2549
			self.lastEndingSelected = cur -- 2552
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 2553
		end -- 2553
		if cur == MUSEUM_CHAPTER_IDX then -- 2553
			return COMMON_START -- 2556
		end -- 2556
		return math.min(#CHAPTERS - 1, cur + 1) -- 2558
	end -- 2558
	if keys.right and entry.track == "soldier" then -- 2558
		local next = nearestOnTrack("child", entry.col) -- 2561
		return next >= 0 and next or cur -- 2562
	end -- 2562
	if keys.left and entry.track == "child" then -- 2562
		local next = nearestOnTrack("soldier", entry.col) -- 2565
		return next >= 0 and next or cur -- 2566
	end -- 2566
	return cur -- 2568
end -- 2524
function MenuRenderer.prototype.isSessionChapter(self, entry) -- 2571
	if not self.hasSession or self.sessionRoomKey == "" or entry.room.key ~= self.sessionRoomKey then -- 2571
		return false -- 2573
	end -- 2573
	if entry.zoneIdx ~= nil and entry.zoneIdx ~= 0 then -- 2573
		return false -- 2576
	end -- 2576
	if entry.route == nil then -- 2576
		return true -- 2579
	end -- 2579
	if self.sessionRoute == "" then -- 2579
		return entry.route == "child" -- 2582
	end -- 2582
	return entry.route == self.sessionRoute -- 2584
end -- 2571
function MenuRenderer.prototype.isEntryCleared(self, entry) -- 2587
	if entry.isMuseum then -- 2587
		return self.archiveMuseumSeen -- 2589
	end -- 2589
	if entry.isEnding and entry.route == "soldier" then -- 2589
		return self.archiveSoldierCleared -- 2592
	end -- 2592
	if entry.isEnding and entry.route == "child" then -- 2592
		return self.archiveChildCleared -- 2595
	end -- 2595
	return false -- 2597
end -- 2587
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2600
	if isPortraitCanvas(w, h) then -- 2600
		return self:drawChaptersPortrait( -- 2611
			frame, -- 2611
			uiDraw, -- 2611
			uiInkDraw, -- 2611
			uiArt, -- 2611
			uiGlow, -- 2611
			texts, -- 2611
			w, -- 2611
			h -- 2611
		) -- 2611
	end -- 2611
	if self.chapterMuseumConfirm then -- 2611
		local museumEntry = CHAPTERS[self.chapterSelected + 1] -- 2614
		if museumEntry == nil or not museumEntry.isMuseum then -- 2614
			self.chapterMuseumConfirm = false -- 2616
		else -- 2616
			local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2618
			local hiddenMsg = bothCleared and "这是隐藏关卡，是否直接进入体验？" or "这是双结局隐藏关卡，是否直接进入体验？" -- 2619
			local hiddenSub = bothCleared and "也可从正式序章旧井触发 · 章节试玩不写入正式档案" or "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案" -- 2622
			local dlgRes = self:drawConfirmDialog( -- 2625
				frame, -- 2626
				uiDraw, -- 2627
				uiInkDraw, -- 2628
				uiArt, -- 2629
				texts, -- 2630
				w, -- 2631
				h, -- 2632
				"进入隐藏关卡", -- 2633
				hiddenMsg, -- 2634
				"进入隐藏关", -- 2635
				"暂不进入", -- 2636
				self.chapterMuseumConfirmSel, -- 2637
				function(sel) -- 2638
					self.chapterMuseumConfirmSel = sel -- 2639
				end, -- 2638
				hiddenSub -- 2641
			) -- 2641
			if dlgRes == "confirm" then -- 2641
				self.chapterMuseumConfirm = false -- 2644
				self:emitSound("start") -- 2645
				self:resetInput() -- 2646
				return {type = "jump", roomIndex = museumEntry.roomIndex, route = museumEntry.route} -- 2647
			end -- 2647
			if dlgRes == "cancel" then -- 2647
				self.chapterMuseumConfirm = false -- 2654
				self:emitSound("back") -- 2655
				self:resetInput() -- 2656
			end -- 2656
			return {type = "none"} -- 2658
		end -- 2658
	end -- 2658
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 2662
	if frame.back or frame.rightClick then -- 2662
		self:emitSound("back") -- 2664
		return back -- 2665
	end -- 2665
	local layout = computeChapterLayout(w, h, frame.safe) -- 2668
	local stationBoxes = {} -- 2669
	local s = 0 -- 2670
	do -- 2670
		s = 0 -- 2671
		while s < #layout.stations do -- 2671
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 2672
			s = s + 1 -- 2671
		end -- 2671
	end -- 2671
	local prevSelected = self.chapterSelected -- 2675
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 2676
	local keys = frame.keys -- 2677
	if frame.click and hitStation >= 0 then -- 2677
		self.chapterSelected = hitStation -- 2679
	elseif keys.left or keys.right or keys.up or keys.down then -- 2679
		self.chapterSelected = self:navigateChapterPortrait(self.chapterSelected, keys) -- 2681
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 2681
		local step = frame.wheelY > 0.1 and -1 or 1 -- 2683
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 2684
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 2684
		self.chapterSelected = hitStation -- 2686
	end -- 2686
	if self.chapterSelected ~= prevSelected then -- 2686
		local ____opt_10 = CHAPTERS[self.chapterSelected + 1] -- 2686
		if ____opt_10 and ____opt_10.isEnding then -- 2686
			self.lastEndingSelected = self.chapterSelected -- 2690
		end -- 2690
		self:emitSound("hover") -- 2692
	end -- 2692
	uiDraw:drawRect( -- 2695
		Rect(0, 0, w, h), -- 2695
		Color(10, 12, 19, 206) -- 2695
	) -- 2695
	local marginX = layout.marginX -- 2697
	local topHeadY = h - 54 - frame.safe.top * 0.35 -- 2698
	texts:put( -- 2699
		"banner", -- 2699
		"选择章节", -- 2699
		marginX, -- 2699
		topHeadY, -- 2699
		toColor(PALETTE.textBright), -- 2699
		0, -- 2699
		0.5, -- 2699
		"Left", -- 2699
		4.5, -- 2699
		0.96, -- 2699
		0.1 -- 2699
	) -- 2699
	local badgeW = 114 -- 2702
	local badgeH = 24 -- 2703
	local badgeGap = 10 -- 2704
	local badgeY = topHeadY - 14 -- 2705
	local lampBadgeX = w - marginX - badgeW -- 2706
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 2707
	local function drawEndingBadge(bx, label, cleared, col) -- 2708
		uiInkDraw:drawRect( -- 2709
			Rect(bx, badgeY, badgeW, badgeH), -- 2710
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 2711
			cleared and 1.1 or 0.7, -- 2712
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 2713
		) -- 2713
		local dotX = bx + 14 -- 2715
		local dotY = badgeY + badgeH * 0.5 -- 2716
		if cleared then -- 2716
			drawDiamond( -- 2718
				uiInkDraw, -- 2718
				dotX, -- 2718
				dotY, -- 2718
				4.5, -- 2718
				toColor(col, 240) -- 2718
			) -- 2718
		else -- 2718
			drawDiamond( -- 2720
				uiInkDraw, -- 2720
				dotX, -- 2720
				dotY, -- 2720
				4.2, -- 2720
				Color(0, 0, 0, 0), -- 2720
				1, -- 2720
				toColor(PALETTE.silkDim, 140) -- 2720
			) -- 2720
		end -- 2720
		texts:put( -- 2722
			"xs", -- 2723
			label, -- 2724
			bx + 26, -- 2725
			dotY, -- 2726
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 2727
			0, -- 2728
			0.5, -- 2729
			"Left", -- 2730
			1, -- 2731
			cleared and 0.96 or 0.72, -- 2732
			0.08 -- 2733
		) -- 2733
	end -- 2708
	drawEndingBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan) -- 2736
	drawEndingBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber) -- 2737
	drawHairline( -- 2739
		uiInkDraw, -- 2739
		uiArt, -- 2739
		"chap_top_line", -- 2739
		w * 0.5, -- 2739
		topHeadY - 30, -- 2739
		w - marginX * 2, -- 2739
		PALETTE.silkDim, -- 2739
		0.58, -- 2739
		true, -- 2739
		2 -- 2739
	) -- 2739
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 2741
	local activeRoom = activeEntry.room -- 2742
	local theme = themeOf(activeRoom.key) -- 2743
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 2744
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 2745
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 2746
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 2747
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2748
	local museumHidden = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 2749
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素" -- 2750
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 2751
	local winX = layout.winX -- 2761
	local winY = layout.winY -- 2762
	local winW = layout.winW -- 2763
	local winH = layout.winH -- 2764
	local winBox = Rect(winX, winY, winW, winH) -- 2765
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 2766
	uiArt:tryPlace( -- 2768
		"ink_frame_mask", -- 2768
		"chap_win_shadow", -- 2768
		winX + winW * 0.5, -- 2768
		winY + winH * 0.5, -- 2768
		winW + 38, -- 2768
		winH + 30, -- 2768
		{ -- 2768
			color = toColor(PALETTE.inkVoid), -- 2769
			opacity = 0.88, -- 2769
			layer = -2 -- 2769
		} -- 2769
	) -- 2769
	local bgSlot = museumHidden and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key)) -- 2771
	local ____opt_12 = ASSET_SLOTS[bgSlot] -- 2771
	local slotAnchorY = ____opt_12 and ____opt_12.anchorY or 0 -- 2774
	local artH = winH - 8 -- 2775
	uiArt:tryPlace( -- 2776
		bgSlot, -- 2776
		"chap_win_art", -- 2776
		winX + winW * 0.5, -- 2776
		winY + 4 + artH * slotAnchorY, -- 2776
		winW - 8, -- 2776
		artH, -- 2776
		{opacity = museumHidden and 0.62 or 0.94, layer = -1} -- 2776
	) -- 2776
	fillVGradRect( -- 2779
		uiInkDraw, -- 2779
		winX, -- 2779
		winY, -- 2779
		winW, -- 2779
		56, -- 2779
		Color(10, 12, 19, 210), -- 2779
		Color(10, 12, 19, 0) -- 2779
	) -- 2779
	fillVGradRect( -- 2780
		uiInkDraw, -- 2780
		winX, -- 2780
		winY + winH - 42, -- 2780
		winW, -- 2780
		42, -- 2780
		Color(10, 12, 19, 0), -- 2780
		Color(10, 12, 19, 155) -- 2780
	) -- 2780
	fillHGradRect( -- 2781
		uiInkDraw, -- 2781
		winX, -- 2781
		winY, -- 2781
		30, -- 2781
		winH, -- 2781
		Color(10, 12, 19, 130), -- 2781
		Color(10, 12, 19, 0) -- 2781
	) -- 2781
	fillHGradRect( -- 2782
		uiInkDraw, -- 2782
		winX + winW - 30, -- 2782
		winY, -- 2782
		30, -- 2782
		winH, -- 2782
		Color(10, 12, 19, 0), -- 2782
		Color(10, 12, 19, 130) -- 2782
	) -- 2782
	drawFiligreeCorners( -- 2783
		uiInkDraw, -- 2783
		uiArt, -- 2783
		"chap_win_frame", -- 2783
		winX, -- 2783
		winY, -- 2783
		winW, -- 2783
		winH, -- 2783
		winHover and PALETTE.textBright or trackAccent, -- 2783
		winHover and 0.92 or 0.72, -- 2783
		30, -- 2783
		true, -- 2783
		3 -- 2783
	) -- 2783
	texts:put( -- 2785
		"xs", -- 2786
		((((activeEntry.actCodeOverride or theme.actCode) .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 2787
		winX + 18, -- 2788
		winY + 20, -- 2789
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid), -- 2790
		0, -- 2791
		0.5, -- 2792
		"Left", -- 2793
		1.4, -- 2794
		0.94, -- 2795
		0.08 -- 2796
	) -- 2796
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 2800
	local isCleared = self:isEntryCleared(activeEntry) -- 2801
	local winStatusLabel = "" -- 2802
	local winStatusCol = PALETTE.silkLine -- 2803
	if isCurrentSess then -- 2803
		winStatusLabel = "当前存档" -- 2805
		winStatusCol = PALETTE.cyanCore -- 2806
	elseif museumHidden then -- 2806
		winStatusLabel = bothCleared and "旧井可启" or "隐藏关卡" -- 2808
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 2809
	elseif isCleared then -- 2809
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 2811
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 2812
	end -- 2812
	if winStatusLabel ~= "" then -- 2812
		local stW = math.max( -- 2815
			76, -- 2815
			visualTextWidth(winStatusLabel, 15) + 22 -- 2815
		) -- 2815
		local stX = winX + winW - stW - 14 -- 2816
		local stY = winY + winH - 34 -- 2817
		uiInkDraw:drawRect( -- 2818
			Rect(stX, stY, stW, 22), -- 2818
			Color(12, 16, 24, 210), -- 2818
			0.9, -- 2818
			toColor(winStatusCol, 200) -- 2818
		) -- 2818
		texts:put( -- 2819
			"xs", -- 2819
			winStatusLabel, -- 2819
			stX + stW * 0.5, -- 2819
			stY + 11, -- 2819
			toColor(winStatusCol), -- 2819
			0.5, -- 2819
			0.5, -- 2819
			"Center", -- 2819
			1, -- 2819
			0.96, -- 2819
			0.06 -- 2819
		) -- 2819
	end -- 2819
	local infoX = winX + winW + 36 -- 2822
	local infoW = math.max(260, w - marginX - infoX) -- 2823
	local infoCenterY = winY + winH * 0.5 -- 2824
	drawMistCurve( -- 2825
		uiArt, -- 2825
		"chap_info_mist", -- 2825
		infoX + infoW * 0.5, -- 2825
		infoCenterY + 34, -- 2825
		math.min(440, infoW + 20), -- 2825
		82, -- 2825
		trackAccent, -- 2825
		0.22, -- 2825
		-1 -- 2825
	) -- 2825
	local volTagY = winY + winH - 16 -- 2827
	texts:put( -- 2828
		"xs", -- 2828
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 2828
		infoX, -- 2828
		volTagY, -- 2828
		toColor(trackAccent), -- 2828
		0, -- 2828
		0.5, -- 2828
		"Left", -- 2828
		2, -- 2828
		0.95, -- 2828
		0.08 -- 2828
	) -- 2828
	local sep = " · " -- 2831
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 2832
	local titleY = winY + winH - 60 -- 2833
	if sIdx > 0 then -- 2833
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 2835
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 2836
		local xlLW = visualTextWidth(leftPart, 44) -- 2837
		local xlRW = visualTextWidth(rightPart, 44) -- 2838
		local useXl = xlLW + xlRW + 40 <= infoW -- 2839
		local titleBucket = useXl and "xl" or "lg" -- 2840
		local lw = useXl and xlLW or visualTextWidth(leftPart, 28) -- 2841
		local dotGap = useXl and 18 or 13 -- 2842
		texts:put( -- 2843
			titleBucket, -- 2843
			leftPart, -- 2843
			infoX, -- 2843
			titleY, -- 2843
			toColor(PALETTE.textBright), -- 2843
			0, -- 2843
			0.5, -- 2843
			"Left", -- 2843
			useXl and 1.8 or 1.4, -- 2843
			1, -- 2843
			0.1 -- 2843
		) -- 2843
		drawBlossomDot( -- 2844
			uiInkDraw, -- 2844
			uiArt, -- 2844
			"chap_title_dot", -- 2844
			infoX + lw + dotGap, -- 2844
			titleY - 1, -- 2844
			useXl and 11 or 8, -- 2844
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 2844
			0.92, -- 2844
			4 -- 2844
		) -- 2844
		texts:put( -- 2845
			titleBucket, -- 2845
			rightPart, -- 2845
			infoX + lw + dotGap * 2, -- 2845
			titleY, -- 2845
			toColor(PALETTE.textBright), -- 2845
			0, -- 2845
			0.5, -- 2845
			"Left", -- 2845
			useXl and 1.8 or 1.4, -- 2845
			1, -- 2845
			0.1 -- 2845
		) -- 2845
	else -- 2845
		local useXl = visualTextWidth(activeTitleZh, 44) <= infoW -- 2847
		texts:put( -- 2848
			useXl and "xl" or "lg", -- 2848
			activeTitleZh, -- 2848
			infoX, -- 2848
			titleY, -- 2848
			toColor(PALETTE.textBright), -- 2848
			0, -- 2848
			0.5, -- 2848
			"Left", -- 2848
			1.8, -- 2848
			1, -- 2848
			0.1 -- 2848
		) -- 2848
	end -- 2848
	local divY = titleY - 30 -- 2851
	drawHairline( -- 2852
		uiInkDraw, -- 2852
		uiArt, -- 2852
		"chap_info_line", -- 2852
		infoX + math.min(210, infoW * 0.5), -- 2852
		divY, -- 2852
		math.min(420, infoW), -- 2852
		PALETTE.silkDim, -- 2852
		0.56, -- 2852
		false, -- 2852
		2 -- 2852
	) -- 2852
	local whisperY = divY - 24 -- 2854
	local displayWhisper = museumHidden and (bothCleared and "双结局已成，序章旧井微光已现，亦可由此入关。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 2855
	texts:put( -- 2858
		"sm", -- 2858
		displayWhisper, -- 2858
		infoX, -- 2858
		whisperY, -- 2858
		toColor(PALETTE.textMid), -- 2858
		0, -- 2858
		0.5, -- 2858
		"Left", -- 2858
		0.6, -- 2858
		0.95, -- 2858
		0.08 -- 2858
	) -- 2858
	local ruleY = whisperY - 28 -- 2860
	local ruleText = activeEntry.ruleHint or "" -- 2861
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 2862
	if activeEntry.isMuseum then -- 2862
		if self.archiveMuseumSeen then -- 2862
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 2871
			ruleCol = PALETTE.emerald -- 2872
		elseif bothCleared then -- 2872
			ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。" -- 2874
			ruleCol = PALETTE.amber -- 2875
		else -- 2875
			ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。" -- 2877
			ruleCol = PALETTE.amberDim -- 2878
		end -- 2878
	end -- 2878
	if ruleText ~= "" then -- 2878
		texts:put( -- 2882
			"xs", -- 2882
			ruleText, -- 2882
			infoX, -- 2882
			ruleY, -- 2882
			toColor(ruleCol), -- 2882
			0, -- 2882
			0.5, -- 2882
			"Left", -- 2882
			0.4, -- 2882
			0.94, -- 2882
			0.08 -- 2882
		) -- 2882
	end -- 2882
	local presetClicked = false -- 2886
	local isGateHub = activeEntry.isHub == true -- 2887
	local goY = winY + 8 -- 2888
	local goH = 40 -- 2889
	if isGateHub then -- 2889
		local presetY = goY + goH + 14 -- 2891
		local presetH = 28 -- 2892
		local lblW = 70 -- 2893
		local pillGap = 10 -- 2894
		local keyHintW = frame.mode == "touch" and 0 or 72 -- 2895
		local pillW = math.min( -- 2896
			186, -- 2896
			math.max( -- 2896
				132, -- 2896
				math.floor((infoW - lblW - pillGap * 2 - keyHintW) / 2) -- 2896
			) -- 2896
		) -- 2896
		local pill0X = infoX + lblW + 6 -- 2897
		local pill1X = pill0X + pillW + pillGap -- 2898
		local pillBoxes = { -- 2899
			Rect(pill0X, presetY, pillW, presetH), -- 2899
			Rect(pill1X, presetY, pillW, presetH) -- 2899
		} -- 2899
		if frame.prevTab or frame.nextTab then -- 2899
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 2902
			self:emitSound("toggle") -- 2903
		end -- 2903
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 2905
		if hitPreset >= 0 then -- 2905
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 2907
			if self.gatePreviewPreset ~= nextPreset then -- 2907
				self.gatePreviewPreset = nextPreset -- 2909
				self:emitSound("toggle") -- 2910
			end -- 2910
			presetClicked = true -- 2912
		end -- 2912
		texts:put( -- 2915
			"xs", -- 2915
			"起手血量", -- 2915
			infoX, -- 2915
			presetY + presetH * 0.5, -- 2915
			toColor(PALETTE.textMid), -- 2915
			0, -- 2915
			0.5, -- 2915
			"Left", -- 2915
			0.8, -- 2915
			0.9, -- 2915
			0.08 -- 2915
		) -- 2915
		local function drawPresetPill(box, label, selected, col) -- 2917
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 2918
			uiInkDraw:drawRect( -- 2919
				box, -- 2920
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 2921
				selected and 1.3 or 0.8, -- 2922
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 2923
			) -- 2923
			texts:put( -- 2925
				"xs", -- 2926
				label, -- 2927
				box.x + box.width * 0.5, -- 2928
				box.y + box.height * 0.5, -- 2929
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 2930
				0.5, -- 2931
				0.5, -- 2932
				"Center", -- 2933
				0.6, -- 2934
				selected and 1 or 0.8, -- 2935
				0.08 -- 2936
			) -- 2936
		end -- 2917
		drawPresetPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan) -- 2939
		drawPresetPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber) -- 2940
		if frame.mode ~= "touch" and pill1X + pillW + 64 <= infoX + infoW then -- 2940
			local toggleHint = frame.mode == "gamepad" and "LB/RB" or "Q/E 切换" -- 2942
			texts:put( -- 2943
				"xs", -- 2943
				toggleHint, -- 2943
				pill1X + pillW + 10, -- 2943
				presetY + presetH * 0.5, -- 2943
				toColor(PALETTE.textDim), -- 2943
				0, -- 2943
				0.5, -- 2943
				"Left", -- 2943
				0.6, -- 2943
				0.72, -- 2943
				0.06 -- 2943
			) -- 2943
		end -- 2943
	end -- 2943
	local goX = infoX -- 2947
	local goW = museumHidden and 228 or 206 -- 2948
	local goBox = Rect(goX, goY, goW, goH) -- 2949
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 2950
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2951
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 2952
	local goLabel = museumHidden and "进入隐藏关" or (activeEntry.isMuseum and "重温西厅" or "入此卷章") -- 2953
	local goRibbonW = museumHidden and 260 or 238 -- 2954
	local goRibbonX = goX + (museumHidden and 112 or 100) -- 2955
	local goLineW = museumHidden and 206 or 184 -- 2956
	local goLineX = goX + (museumHidden and 102 or 90) -- 2957
	local goTagX = goX + (museumHidden and 168 or 152) -- 2958
	local goDotCol = museumHidden and PALETTE.amber or PALETTE.rouge -- 2959
	local goRibCol = museumHidden and (goHover and PALETTE.amber or PALETTE.amberDim) or (goHover and PALETTE.rouge or PALETTE.rougeSoft) -- 2960
	drawSilkRibbon( -- 2963
		uiDraw, -- 2963
		uiArt, -- 2963
		"chap_go_rib", -- 2963
		goRibbonX, -- 2963
		goY + goH * 0.5, -- 2963
		goRibbonW, -- 2963
		38, -- 2963
		goRibCol, -- 2963
		(goHover and 0.68 or 0.46) * breathe, -- 2963
		0 -- 2963
	) -- 2963
	drawHairline( -- 2964
		uiInkDraw, -- 2964
		uiArt, -- 2964
		"chap_go_line", -- 2964
		goLineX, -- 2964
		goY + 3, -- 2964
		goLineW, -- 2964
		PALETTE.silkLine, -- 2964
		goHover and 0.68 or 0.4, -- 2964
		false, -- 2964
		2 -- 2964
	) -- 2964
	drawBlossomDot( -- 2965
		uiInkDraw, -- 2965
		uiArt, -- 2965
		"chap_go_dot", -- 2965
		goX + 14, -- 2965
		goY + goH * 0.5, -- 2965
		14, -- 2965
		goDotCol, -- 2965
		0.96, -- 2965
		4 -- 2965
	) -- 2965
	texts:put( -- 2966
		"md", -- 2966
		goLabel, -- 2966
		goX + 34, -- 2966
		goY + goH * 0.5, -- 2966
		toColor(PALETTE.textBright), -- 2966
		0, -- 2966
		0.5, -- 2966
		"Left", -- 2966
		3.4, -- 2966
		1, -- 2966
		0.1 -- 2966
	) -- 2966
	texts:put( -- 2967
		"xs", -- 2967
		chapConfirmTag, -- 2967
		goTagX, -- 2967
		goY + goH * 0.5, -- 2967
		toColor(PALETTE.textDim), -- 2967
		0, -- 2967
		0.5, -- 2967
		"Left", -- 2967
		1, -- 2967
		0.82, -- 2967
		0.08 -- 2967
	) -- 2967
	local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 2968
	if goX + goW + 170 <= infoX + infoW then -- 2968
		texts:put( -- 2972
			"xs", -- 2972
			previewHint, -- 2972
			goX + goW + 18, -- 2972
			goY + goH * 0.5, -- 2972
			toColor(PALETTE.textDim), -- 2972
			0, -- 2972
			0.5, -- 2972
			"Left", -- 2972
			0.6, -- 2972
			0.78, -- 2972
			0.08 -- 2972
		) -- 2972
	end -- 2972
	local veilCenterY = layout.veilY + layout.veilH * 0.5 -- 2976
	drawSilkVeil( -- 2977
		uiDraw, -- 2977
		uiArt, -- 2977
		"chap_track_veil", -- 2977
		w * 0.5, -- 2977
		veilCenterY, -- 2977
		w - marginX * 1.1, -- 2977
		layout.veilH, -- 2977
		PALETTE.inkWash, -- 2977
		0.78, -- 2977
		-2 -- 2977
	) -- 2977
	drawHairline( -- 2978
		uiInkDraw, -- 2978
		uiArt, -- 2978
		"chap_map_top", -- 2978
		w * 0.5, -- 2978
		layout.veilY + layout.veilH - 1, -- 2978
		w - marginX * 1.4, -- 2978
		PALETTE.silkDim, -- 2978
		0.28, -- 2978
		false, -- 2978
		1 -- 2978
	) -- 2978
	drawHairline( -- 2979
		uiInkDraw, -- 2979
		uiArt, -- 2979
		"chap_map_bot", -- 2979
		w * 0.5, -- 2979
		layout.veilY + 1, -- 2979
		w - marginX * 1.4, -- 2979
		PALETTE.silkDim, -- 2979
		0.28, -- 2979
		false, -- 2979
		1 -- 2979
	) -- 2979
	local row0Y = layout.rowY[1] -- 2981
	local row1Y = layout.rowY[2] -- 2982
	local row2Y = layout.rowY[3] -- 2983
	local spineX = layout.spineX -- 2984
	local trackX0 = layout.trackX0 -- 2985
	local trackX1 = layout.trackX1 -- 2986
	local conduitY = layout.conduitY -- 2987
	local soldierHighlight = activeEntry.track == "soldier" or isGateHub and self.gatePreviewPreset == "full" -- 2989
	local childHighlight = activeEntry.track == "child" or isGateHub and self.gatePreviewPreset == "injured" -- 2990
	local commonAlpha = activeEntry.track == "common" and 195 or 135 -- 2991
	local soldierAlpha = soldierHighlight and 225 or 125 -- 2992
	local childAlpha = childHighlight and 225 or 125 -- 2993
	local forkAlpha = isGateHub and 225 or 165 -- 2994
	local function drawTrackHeader(y, title, sub, col, bright) -- 2997
		uiInkDraw:drawRect( -- 2998
			Rect(layout.headerX, y - 16, 3, 32), -- 2999
			toColor(col, bright and 235 or 135) -- 3000
		) -- 3000
		texts:put( -- 3002
			"sm", -- 3002
			title, -- 3002
			layout.headerX + 12, -- 3002
			y + 7, -- 3002
			toColor(bright and PALETTE.textBright or col), -- 3002
			0, -- 3002
			0.5, -- 3002
			"Left", -- 3002
			1.4, -- 3002
			bright and 0.98 or 0.84, -- 3002
			0.08 -- 3002
		) -- 3002
		texts:put( -- 3003
			"xs", -- 3003
			sub, -- 3003
			layout.headerX + 12, -- 3003
			y - 12, -- 3003
			toColor(bright and col or PALETTE.textDim), -- 3003
			0, -- 3003
			0.5, -- 3003
			"Left", -- 3003
			0.4, -- 3003
			bright and 0.94 or 0.78, -- 3003
			0.08 -- 3003
		) -- 3003
	end -- 2997
	drawTrackHeader( -- 3005
		row0Y, -- 3005
		"共通篇", -- 3005
		"2D 像素 · 血量继承", -- 3005
		PALETTE.silkLine, -- 3005
		activeEntry.track == "common" -- 3005
	) -- 3005
	drawTrackHeader( -- 3006
		row1Y, -- 3006
		"双人同行线", -- 3006
		"满血 ≥80% · 2D 像素", -- 3006
		PALETTE.cyan, -- 3006
		soldierHighlight -- 3006
	) -- 3006
	drawTrackHeader( -- 3007
		row2Y, -- 3007
		"小满独行线", -- 3007
		"受伤 <80% · 真 3D", -- 3007
		PALETTE.amber, -- 3007
		childHighlight -- 3007
	) -- 3007
	uiInkDraw:drawSegment( -- 3010
		Vec2(trackX0, row0Y), -- 3010
		Vec2(trackX1, row0Y), -- 3010
		1.15, -- 3010
		toColor(PALETTE.silkLine, commonAlpha) -- 3010
	) -- 3010
	local forkCol = toColor(PALETTE.rouge, forkAlpha) -- 3013
	uiInkDraw:drawSegment( -- 3014
		Vec2(trackX1, row0Y - 12), -- 3014
		Vec2(trackX1, conduitY), -- 3014
		1.15, -- 3014
		forkCol -- 3014
	) -- 3014
	drawChevron( -- 3015
		uiInkDraw, -- 3015
		trackX1, -- 3015
		(row0Y - 12 + conduitY) * 0.5, -- 3015
		7, -- 3015
		0, -- 3015
		-1, -- 3015
		1, -- 3015
		forkCol -- 3015
	) -- 3015
	local midConduitX = (spineX + trackX1) * 0.5 -- 3016
	local conduitGapHalf = 88 -- 3017
	if midConduitX - conduitGapHalf > spineX + 12 then -- 3017
		uiInkDraw:drawSegment( -- 3019
			Vec2(trackX1, conduitY), -- 3019
			Vec2(midConduitX + conduitGapHalf, conduitY), -- 3019
			1.1, -- 3019
			forkCol -- 3019
		) -- 3019
		uiInkDraw:drawSegment( -- 3020
			Vec2(midConduitX - conduitGapHalf, conduitY), -- 3020
			Vec2(spineX, conduitY), -- 3020
			1.1, -- 3020
			forkCol -- 3020
		) -- 3020
		drawChevron( -- 3021
			uiInkDraw, -- 3021
			(trackX1 + midConduitX + conduitGapHalf) * 0.5, -- 3021
			conduitY, -- 3021
			7, -- 3021
			-1, -- 3021
			0, -- 3021
			1, -- 3021
			forkCol -- 3021
		) -- 3021
		drawChevron( -- 3022
			uiInkDraw, -- 3022
			(spineX + midConduitX - conduitGapHalf) * 0.5, -- 3022
			conduitY, -- 3022
			7, -- 3022
			-1, -- 3022
			0, -- 3022
			1, -- 3022
			forkCol -- 3022
		) -- 3022
	else -- 3022
		uiInkDraw:drawSegment( -- 3024
			Vec2(trackX1, conduitY), -- 3024
			Vec2(spineX, conduitY), -- 3024
			1.1, -- 3024
			forkCol -- 3024
		) -- 3024
	end -- 3024
	texts:put( -- 3026
		"xs", -- 3026
		"城门 80% 血量分线", -- 3026
		midConduitX, -- 3026
		conduitY, -- 3026
		toColor(isGateHub and PALETTE.crimsonCore or PALETTE.rouge), -- 3026
		0.5, -- 3026
		0.5, -- 3026
		"Center", -- 3026
		1, -- 3026
		isGateHub and 0.98 or 0.86, -- 3026
		0.08 -- 3026
	) -- 3026
	drawDiamond( -- 3027
		uiInkDraw, -- 3027
		spineX, -- 3027
		conduitY, -- 3027
		4.2, -- 3027
		toColor(PALETTE.rouge, forkAlpha) -- 3027
	) -- 3027
	local soldierLineCol = toColor(PALETTE.cyan, soldierAlpha) -- 3030
	uiInkDraw:drawSegment( -- 3031
		Vec2(spineX, conduitY - 4), -- 3031
		Vec2(spineX, row1Y), -- 3031
		1.15, -- 3031
		soldierLineCol -- 3031
	) -- 3031
	uiInkDraw:drawSegment( -- 3032
		Vec2(spineX, row1Y), -- 3032
		Vec2(trackX1, row1Y), -- 3032
		1.15, -- 3032
		soldierLineCol -- 3032
	) -- 3032
	drawChevron( -- 3033
		uiInkDraw, -- 3033
		spineX + 18, -- 3033
		row1Y, -- 3033
		7, -- 3033
		1, -- 3033
		0, -- 3033
		1, -- 3033
		soldierLineCol -- 3033
	) -- 3033
	local childLineCol = toColor(PALETTE.amber, childAlpha) -- 3036
	uiInkDraw:drawSegment( -- 3037
		Vec2(spineX, row1Y - 2), -- 3037
		Vec2(spineX, row2Y), -- 3037
		1.15, -- 3037
		childLineCol -- 3037
	) -- 3037
	uiInkDraw:drawSegment( -- 3038
		Vec2(spineX, row2Y), -- 3038
		Vec2(trackX1, row2Y), -- 3038
		1.15, -- 3038
		childLineCol -- 3038
	) -- 3038
	drawChevron( -- 3039
		uiInkDraw, -- 3039
		spineX + 18, -- 3039
		row2Y, -- 3039
		7, -- 3039
		1, -- 3039
		0, -- 3039
		1, -- 3039
		childLineCol -- 3039
	) -- 3039
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 195 or (bothCleared and 165 or 105)) -- 3042
	drawDashedSegment( -- 3046
		uiInkDraw, -- 3046
		trackX1 + 12, -- 3046
		row1Y, -- 3046
		layout.joinX, -- 3046
		row1Y, -- 3046
		0.95, -- 3046
		museumLineCol, -- 3046
		5, -- 3046
		4 -- 3046
	) -- 3046
	drawDashedSegment( -- 3047
		uiInkDraw, -- 3047
		trackX1 + 12, -- 3047
		row2Y, -- 3047
		layout.joinX, -- 3047
		row2Y, -- 3047
		0.95, -- 3047
		museumLineCol, -- 3047
		5, -- 3047
		4 -- 3047
	) -- 3047
	drawDashedSegment( -- 3048
		uiInkDraw, -- 3048
		layout.joinX, -- 3048
		row1Y, -- 3048
		layout.joinX, -- 3048
		row2Y, -- 3048
		0.95, -- 3048
		museumLineCol, -- 3048
		5, -- 3048
		4 -- 3048
	) -- 3048
	drawDashedSegment( -- 3049
		uiInkDraw, -- 3049
		layout.joinX, -- 3049
		layout.museumY, -- 3049
		layout.museumX - 13, -- 3049
		layout.museumY, -- 3049
		0.95, -- 3049
		museumLineCol, -- 3049
		5, -- 3049
		4 -- 3049
	) -- 3049
	drawChevron( -- 3050
		uiInkDraw, -- 3050
		layout.museumX - 18, -- 3050
		layout.museumY, -- 3050
		6.5, -- 3050
		1, -- 3050
		0, -- 3050
		0.95, -- 3050
		museumLineCol -- 3050
	) -- 3050
	local i = 0 -- 3053
	do -- 3053
		i = 0 -- 3054
		while i < #CHAPTERS do -- 3054
			local st = layout.stations[i + 1] -- 3055
			local sx = st.x -- 3056
			local sy = st.y -- 3057
			local entry = CHAPTERS[i + 1] -- 3058
			local rt = themeOf(entry.room.key) -- 3059
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 3060
			local active = self.chapterSelected == i -- 3061
			local cleared = self:isEntryCleared(entry) -- 3062
			local isSess = self:isSessionChapter(entry) -- 3063
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 3064
			if isSess and not active then -- 3064
				uiArt:tryPlace( -- 3075
					"ink_enso_fine", -- 3075
					"chap_st_sess_" .. tostring(i), -- 3075
					sx, -- 3075
					sy, -- 3075
					24, -- 3075
					24, -- 3075
					{ -- 3075
						color = toColor(PALETTE.cyanCore), -- 3076
						opacity = 0.52 + 0.2 * math.sin(self.time * 3), -- 3076
						layer = 2 -- 3076
					} -- 3076
				) -- 3076
			end -- 3076
			if active then -- 3076
				fillRadialGlow( -- 3081
					uiGlow, -- 3081
					sx, -- 3081
					sy, -- 3081
					25, -- 3081
					25, -- 3081
					toColor(PALETTE.rouge, 38 * breathe), -- 3081
					Color(182, 58, 56, 0), -- 3081
					12 -- 3081
				) -- 3081
				uiArt:tryPlace( -- 3082
					"ink_enso_fine", -- 3082
					"chap_st_ring_" .. tostring(i), -- 3082
					sx, -- 3082
					sy, -- 3082
					31, -- 3082
					31, -- 3082
					{ -- 3082
						color = toColor(PALETTE.silkLine), -- 3083
						opacity = 0.82, -- 3083
						angle = self.time * 18, -- 3083
						layer = 3 -- 3083
					} -- 3083
				) -- 3083
				if entry.isHub or entry.isMuseum then -- 3083
					drawDiamond( -- 3086
						uiInkDraw, -- 3086
						sx, -- 3086
						sy, -- 3086
						8.5, -- 3086
						toColor(PALETTE.rouge, 245), -- 3086
						1.3, -- 3086
						toColor(PALETTE.textBright, 220) -- 3086
					) -- 3086
				else -- 3086
					drawBlossomDot( -- 3088
						uiInkDraw, -- 3088
						uiArt, -- 3088
						"chap_st_dot_" .. tostring(i), -- 3088
						sx, -- 3088
						sy, -- 3088
						16, -- 3088
						PALETTE.rouge, -- 3088
						0.98, -- 3088
						4 -- 3088
					) -- 3088
				end -- 3088
			elseif entry.isHub then -- 3088
				fillRadialGlow( -- 3091
					uiGlow, -- 3091
					sx, -- 3091
					sy, -- 3091
					18, -- 3091
					18, -- 3091
					toColor(PALETTE.rouge, 24 * breathe), -- 3091
					Color(182, 58, 56, 0), -- 3091
					10 -- 3091
				) -- 3091
				drawDiamond( -- 3092
					uiInkDraw, -- 3092
					sx, -- 3092
					sy, -- 3092
					8.2, -- 3092
					Color(26, 14, 18, 240), -- 3092
					1.4, -- 3092
					toColor(PALETTE.rouge, 235) -- 3092
				) -- 3092
				drawDiamond( -- 3093
					uiInkDraw, -- 3093
					sx, -- 3093
					sy, -- 3093
					3.6, -- 3093
					toColor(PALETTE.crimsonCore, 235) -- 3093
				) -- 3093
			elseif entry.isMuseum then -- 3093
				local hiddenNode = not self.archiveMuseumSeen -- 3095
				drawDiamond( -- 3096
					uiInkDraw, -- 3097
					sx, -- 3098
					sy, -- 3099
					8, -- 3100
					hiddenNode and Color(14, 18, 26, 225) or toColor(PALETTE.emerald, 195), -- 3101
					1.3, -- 3102
					toColor(baseCol, hiddenNode and (bothCleared and 225 or 175) or 235) -- 3103
				) -- 3103
				drawDiamond( -- 3105
					uiInkDraw, -- 3106
					sx, -- 3107
					sy, -- 3108
					3.2, -- 3109
					toColor(hiddenNode and (bothCleared and PALETTE.amberCore or PALETTE.amberDim) or PALETTE.textBright, hiddenNode and (bothCleared and 225 or 185) or 225) -- 3110
				) -- 3110
			elseif entry.isEnding then -- 3110
				if cleared then -- 3110
					fillRadialGlow( -- 3114
						uiGlow, -- 3114
						sx, -- 3114
						sy, -- 3114
						18, -- 3114
						18, -- 3114
						toColor(baseCol, 28 * breathe), -- 3114
						Color(baseCol.r, baseCol.g, baseCol.b, 0), -- 3114
						10 -- 3114
					) -- 3114
				end -- 3114
				uiArt:tryPlace( -- 3116
					"ink_enso_fine", -- 3116
					"chap_st_ring_" .. tostring(i), -- 3116
					sx, -- 3116
					sy, -- 3116
					21, -- 3116
					21, -- 3116
					{ -- 3116
						color = toColor(baseCol), -- 3117
						opacity = cleared and 0.94 or 0.72, -- 3117
						layer = 3 -- 3117
					} -- 3117
				) -- 3117
				drawDiamond( -- 3119
					uiInkDraw, -- 3120
					sx, -- 3121
					sy, -- 3122
					5.4, -- 3123
					cleared and toColor(baseCol, 240) or Color(16, 20, 30, 230), -- 3124
					1.1, -- 3125
					toColor(baseCol, 225) -- 3126
				) -- 3126
			else -- 3126
				uiArt:tryPlace( -- 3129
					"ink_enso_fine", -- 3129
					"chap_st_ring_" .. tostring(i), -- 3129
					sx, -- 3129
					sy, -- 3129
					17, -- 3129
					17, -- 3129
					{ -- 3129
						color = toColor(baseCol), -- 3130
						opacity = 0.82, -- 3130
						layer = 3 -- 3130
					} -- 3130
				) -- 3130
				drawBlossomDot( -- 3132
					uiInkDraw, -- 3132
					uiArt, -- 3132
					"chap_st_dot_" .. tostring(i), -- 3132
					sx, -- 3132
					sy, -- 3132
					7.5, -- 3132
					baseCol, -- 3132
					0.88, -- 3132
					4 -- 3132
				) -- 3132
			end -- 3132
			local labelY = entry.track == "common" and sy + 24 or sy - 23 -- 3136
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 3137
			texts:put( -- 3142
				"xs", -- 3142
				entryShortName, -- 3142
				sx, -- 3142
				labelY, -- 3142
				toColor(labelCol), -- 3142
				0.5, -- 3142
				0.5, -- 3142
				"Center", -- 3142
				0.8, -- 3142
				active and 1 or 0.88, -- 3142
				0.08 -- 3142
			) -- 3142
			if entry.isMuseum then -- 3142
				local subTag = self.archiveMuseumSeen and "可重温" or (bothCleared and "旧井可启" or "隐藏关卡") -- 3144
				texts:put( -- 3145
					"xs", -- 3145
					subTag, -- 3145
					sx, -- 3145
					sy + 22, -- 3145
					toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.amberDim)), -- 3145
					0.5, -- 3145
					0.5, -- 3145
					"Center", -- 3145
					0.4, -- 3145
					0.86, -- 3145
					0.06 -- 3145
				) -- 3145
			end -- 3145
			i = i + 1 -- 3054
		end -- 3054
	end -- 3054
	local backX = marginX -- 3149
	local backY = 34 + frame.safe.bottom * 0.45 -- 3150
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 3151
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 3152
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 3153
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 3154
	drawSilkKeycap( -- 3155
		uiInkDraw, -- 3155
		texts, -- 3155
		backX, -- 3155
		backY + 4, -- 3155
		48, -- 3155
		24, -- 3155
		chapBackTag, -- 3155
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 3155
		0.92, -- 3155
		backHover -- 3155
	) -- 3155
	texts:put( -- 3156
		"sm", -- 3156
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 3156
		backX + 60, -- 3156
		backY + 16, -- 3156
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 3156
		0, -- 3156
		0.5, -- 3156
		"Left", -- 3156
		1.8, -- 3156
		0.9, -- 3156
		0.08 -- 3156
	) -- 3156
	texts:put( -- 3157
		"xs", -- 3157
		chapFooter, -- 3157
		w - marginX, -- 3157
		backY + 16, -- 3157
		toColor(PALETTE.textDim), -- 3157
		1, -- 3157
		0.5, -- 3157
		"Right", -- 3157
		1, -- 3157
		0.76, -- 3157
		0.08 -- 3157
	) -- 3157
	if frame.click and backHover then -- 3157
		self:emitSound("back") -- 3160
		return back -- 3161
	end -- 3161
	local ____temp_14 -- 3164
	if frame.mode == "touch" then -- 3164
		____temp_14 = hitStation >= 0 and hitStation == prevSelected -- 3165
	else -- 3165
		____temp_14 = hitStation >= 0 -- 3166
	end -- 3166
	local stationConfirmed = ____temp_14 -- 3164
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 3164
		if museumHidden then -- 3164
			self.chapterMuseumConfirm = true -- 3169
			self.chapterMuseumConfirmSel = 1 -- 3170
			self:emitSound("confirm") -- 3171
			self:resetInput() -- 3172
			return {type = "none"} -- 3173
		end -- 3173
		self:emitSound("start") -- 3175
		return { -- 3176
			type = "jump", -- 3177
			roomIndex = activeEntry.roomIndex, -- 3178
			zoneIdx = activeEntry.zoneIdx, -- 3179
			route = activeEntry.route, -- 3180
			gatePreset = isGateHub and self.gatePreviewPreset or nil -- 3181
		} -- 3181
	end -- 3181
	return {type = "none"} -- 3184
end -- 2600
function MenuRenderer.prototype.drawChaptersPortrait(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3188
	if self.chapterMuseumConfirm then -- 3188
		local museumEntry = CHAPTERS[self.chapterSelected + 1] -- 3199
		if museumEntry == nil or not museumEntry.isMuseum then -- 3199
			self.chapterMuseumConfirm = false -- 3201
		else -- 3201
			local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 3203
			local hiddenMsg = bothCleared and "这是隐藏关卡，是否直接进入体验？" or "这是双结局隐藏关卡，是否直接进入体验？" -- 3204
			local hiddenSub = bothCleared and "也可从正式序章旧井触发 · 章节试玩不写入正式档案" or "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案" -- 3207
			local dlgRes = self:drawConfirmDialog( -- 3210
				frame, -- 3211
				uiDraw, -- 3212
				uiInkDraw, -- 3213
				uiArt, -- 3214
				texts, -- 3215
				w, -- 3216
				h, -- 3217
				"进入隐藏关卡", -- 3218
				hiddenMsg, -- 3219
				"进入隐藏关", -- 3220
				"暂不进入", -- 3221
				self.chapterMuseumConfirmSel, -- 3222
				function(sel) -- 3223
					self.chapterMuseumConfirmSel = sel -- 3224
				end, -- 3223
				hiddenSub -- 3226
			) -- 3226
			if dlgRes == "confirm" then -- 3226
				self.chapterMuseumConfirm = false -- 3229
				self:emitSound("start") -- 3230
				self:resetInput() -- 3231
				return {type = "jump", roomIndex = museumEntry.roomIndex, route = museumEntry.route} -- 3232
			end -- 3232
			if dlgRes == "cancel" then -- 3232
				self.chapterMuseumConfirm = false -- 3235
				self:emitSound("back") -- 3236
				self:resetInput() -- 3237
			end -- 3237
			return {type = "none"} -- 3239
		end -- 3239
	end -- 3239
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 3243
	if frame.back or frame.rightClick then -- 3243
		self:emitSound("back") -- 3245
		return back -- 3246
	end -- 3246
	local fr = computePortraitFrame(w, h, frame.safe) -- 3249
	local layout = computeChapterPortraitLayout(w, h, frame.safe) -- 3250
	local marginX = layout.marginX -- 3251
	local cx = w * 0.5 -- 3252
	local stationBoxes = {} -- 3253
	local s = 0 -- 3254
	do -- 3254
		s = 0 -- 3255
		while s < #layout.stations do -- 3255
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 3256
			s = s + 1 -- 3255
		end -- 3255
	end -- 3255
	local prevSelected = self.chapterSelected -- 3259
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 3260
	local keys = frame.keys -- 3261
	if frame.click and hitStation >= 0 then -- 3261
		self.chapterSelected = hitStation -- 3263
	elseif keys.left or keys.right or keys.up or keys.down then -- 3263
		self.chapterSelected = self:navigateChapterPortrait(self.chapterSelected, keys) -- 3265
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 3265
		local step = frame.wheelY > 0.1 and -1 or 1 -- 3267
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 3268
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 3268
		self.chapterSelected = hitStation -- 3270
	end -- 3270
	if self.chapterSelected ~= prevSelected then -- 3270
		local ____opt_15 = CHAPTERS[self.chapterSelected + 1] -- 3270
		if ____opt_15 and ____opt_15.isEnding then -- 3270
			self.lastEndingSelected = self.chapterSelected -- 3274
		end -- 3274
		self:emitSound("hover") -- 3276
	end -- 3276
	uiDraw:drawRect( -- 3279
		Rect(0, 0, w, h), -- 3279
		Color(10, 12, 19, 206) -- 3279
	) -- 3279
	local headerY = layout.headerY -- 3282
	texts:put( -- 3283
		"banner", -- 3283
		"选择章节", -- 3283
		marginX, -- 3283
		headerY, -- 3283
		toColor(PALETTE.textBright), -- 3283
		0, -- 3283
		0.5, -- 3283
		"Left", -- 3283
		3, -- 3283
		0.96, -- 3283
		0.1 -- 3283
	) -- 3283
	local badgeH = 22 -- 3284
	local badgeGap = 8 -- 3285
	local badgeW = math.min( -- 3286
		112, -- 3286
		math.floor((w - marginX * 2 - 186) / 2 - badgeGap * 0.5) -- 3286
	) -- 3286
	local badgeY = headerY - badgeH * 0.5 -- 3287
	local lampBadgeX = w - marginX - badgeW -- 3288
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 3289
	local function drawBadge(bx, label, cleared, col) -- 3290
		uiInkDraw:drawRect( -- 3291
			Rect(bx, badgeY, badgeW, badgeH), -- 3292
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 3293
			cleared and 1.1 or 0.7, -- 3294
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 3295
		) -- 3295
		local dotX = bx + 12 -- 3297
		local dotY = badgeY + badgeH * 0.5 -- 3298
		if cleared then -- 3298
			drawDiamond( -- 3300
				uiInkDraw, -- 3300
				dotX, -- 3300
				dotY, -- 3300
				4, -- 3300
				toColor(col, 240) -- 3300
			) -- 3300
		else -- 3300
			drawDiamond( -- 3302
				uiInkDraw, -- 3302
				dotX, -- 3302
				dotY, -- 3302
				3.8, -- 3302
				Color(0, 0, 0, 0), -- 3302
				1, -- 3302
				toColor(PALETTE.silkDim, 140) -- 3302
			) -- 3302
		end -- 3302
		texts:put( -- 3304
			"xs", -- 3304
			label, -- 3304
			bx + 22, -- 3304
			dotY, -- 3304
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 3304
			0, -- 3304
			0.5, -- 3304
			"Left", -- 3304
			0.8, -- 3304
			cleared and 0.96 or 0.72, -- 3304
			0.08 -- 3304
		) -- 3304
	end -- 3290
	if badgeW >= 66 then -- 3290
		drawBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan) -- 3307
		drawBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber) -- 3308
	end -- 3308
	drawHairline( -- 3310
		uiInkDraw, -- 3310
		uiArt, -- 3310
		"chap_top_line_p", -- 3310
		cx, -- 3310
		headerY - 24, -- 3310
		w - marginX * 2, -- 3310
		PALETTE.silkDim, -- 3310
		0.58, -- 3310
		true, -- 3310
		2 -- 3310
	) -- 3310
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 3312
	local activeRoom = activeEntry.room -- 3313
	local theme = themeOf(activeRoom.key) -- 3314
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 3315
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 3316
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 3317
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 3318
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 3319
	local museumHidden = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 3320
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素" -- 3321
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 3322
	local winX = layout.winX -- 3333
	local winY = layout.winY -- 3334
	local winW = layout.winW -- 3335
	local winH = layout.winH -- 3336
	local winBox = Rect(winX, winY, winW, winH) -- 3337
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 3338
	uiArt:tryPlace( -- 3339
		"ink_frame_mask", -- 3339
		"chap_win_shadow_p", -- 3339
		winX + winW * 0.5, -- 3339
		winY + winH * 0.5, -- 3339
		winW + 24, -- 3339
		winH + 20, -- 3339
		{ -- 3339
			color = toColor(PALETTE.inkVoid), -- 3340
			opacity = 0.88, -- 3340
			layer = -2 -- 3340
		} -- 3340
	) -- 3340
	local bgSlot = museumHidden and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key)) -- 3342
	local ____opt_17 = ASSET_SLOTS[bgSlot] -- 3342
	local slotAnchorY = ____opt_17 and ____opt_17.anchorY or 0 -- 3345
	local artH = winH - 8 -- 3346
	uiArt:tryPlace( -- 3347
		bgSlot, -- 3347
		"chap_win_art_p", -- 3347
		winX + winW * 0.5, -- 3347
		winY + 4 + artH * slotAnchorY, -- 3347
		winW - 8, -- 3347
		artH, -- 3347
		{opacity = museumHidden and 0.62 or 0.94, layer = -1} -- 3347
	) -- 3347
	fillVGradRect( -- 3350
		uiInkDraw, -- 3350
		winX, -- 3350
		winY, -- 3350
		winW, -- 3350
		48, -- 3350
		Color(10, 12, 19, 214), -- 3350
		Color(10, 12, 19, 0) -- 3350
	) -- 3350
	fillVGradRect( -- 3351
		uiInkDraw, -- 3351
		winX, -- 3351
		winY + winH - 40, -- 3351
		winW, -- 3351
		40, -- 3351
		Color(10, 12, 19, 0), -- 3351
		Color(10, 12, 19, 160) -- 3351
	) -- 3351
	fillHGradRect( -- 3352
		uiInkDraw, -- 3352
		winX, -- 3352
		winY, -- 3352
		26, -- 3352
		winH, -- 3352
		Color(10, 12, 19, 130), -- 3352
		Color(10, 12, 19, 0) -- 3352
	) -- 3352
	fillHGradRect( -- 3353
		uiInkDraw, -- 3353
		winX + winW - 26, -- 3353
		winY, -- 3353
		26, -- 3353
		winH, -- 3353
		Color(10, 12, 19, 0), -- 3353
		Color(10, 12, 19, 130) -- 3353
	) -- 3353
	drawFiligreeCorners( -- 3354
		uiInkDraw, -- 3354
		uiArt, -- 3354
		"chap_win_frame_p", -- 3354
		winX, -- 3354
		winY, -- 3354
		winW, -- 3354
		winH, -- 3354
		winHover and PALETTE.textBright or trackAccent, -- 3354
		winHover and 0.92 or 0.72, -- 3354
		26, -- 3354
		true, -- 3354
		3 -- 3354
	) -- 3354
	texts:put( -- 3355
		"xs", -- 3356
		((((activeEntry.actCodeOverride or theme.actCode) .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 3357
		winX + 16, -- 3358
		winY + winH - 18, -- 3359
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid), -- 3360
		0, -- 3361
		0.5, -- 3362
		"Left", -- 3363
		1.2, -- 3364
		0.94, -- 3365
		0.08 -- 3366
	) -- 3366
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 3368
	local isCleared = self:isEntryCleared(activeEntry) -- 3369
	local winStatusLabel = "" -- 3370
	local winStatusCol = PALETTE.silkLine -- 3371
	if isCurrentSess then -- 3371
		winStatusLabel = "当前存档" -- 3373
		winStatusCol = PALETTE.cyanCore -- 3374
	elseif museumHidden then -- 3374
		winStatusLabel = bothCleared and "旧井可启" or "隐藏关卡" -- 3376
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 3377
	elseif isCleared then -- 3377
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 3379
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 3380
	end -- 3380
	if winStatusLabel ~= "" then -- 3380
		local stW = math.max( -- 3383
			72, -- 3383
			visualTextWidth(winStatusLabel, 15) + 20 -- 3383
		) -- 3383
		local stX = winX + winW - stW - 12 -- 3384
		local stY = winY + winH - 40 -- 3385
		uiInkDraw:drawRect( -- 3386
			Rect(stX, stY, stW, 20), -- 3386
			Color(12, 16, 24, 210), -- 3386
			0.9, -- 3386
			toColor(winStatusCol, 200) -- 3386
		) -- 3386
		texts:put( -- 3387
			"xs", -- 3387
			winStatusLabel, -- 3387
			stX + stW * 0.5, -- 3387
			stY + 10, -- 3387
			toColor(winStatusCol), -- 3387
			0.5, -- 3387
			0.5, -- 3387
			"Center", -- 3387
			1, -- 3387
			0.96, -- 3387
			0.06 -- 3387
		) -- 3387
	end -- 3387
	local sep = " · " -- 3391
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 3392
	local titleY = layout.infoTitleY -- 3393
	if sIdx > 0 then -- 3393
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 3395
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 3396
		local xlW = visualTextWidth(leftPart, 44) + visualTextWidth(rightPart, 44) + 40 -- 3397
		local useXlFinal = xlW <= w - marginX * 2 -- 3398
		local bucket = useXlFinal and "xl" or "lg" -- 3399
		local size = useXlFinal and 44 or 28 -- 3400
		local lw = visualTextWidth(leftPart, size) -- 3401
		local dotGap = useXlFinal and 16 or 12 -- 3402
		texts:put( -- 3403
			bucket, -- 3403
			leftPart, -- 3403
			marginX, -- 3403
			titleY, -- 3403
			toColor(PALETTE.textBright), -- 3403
			0, -- 3403
			0.5, -- 3403
			"Left", -- 3403
			useXlFinal and 1.8 or 1.4, -- 3403
			1, -- 3403
			0.1 -- 3403
		) -- 3403
		drawBlossomDot( -- 3404
			uiInkDraw, -- 3404
			uiArt, -- 3404
			"chap_title_dot_p", -- 3404
			marginX + lw + dotGap, -- 3404
			titleY - 1, -- 3404
			useXlFinal and 10 or 8, -- 3404
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 3404
			0.92, -- 3404
			4 -- 3404
		) -- 3404
		texts:put( -- 3405
			bucket, -- 3405
			rightPart, -- 3405
			marginX + lw + dotGap * 2, -- 3405
			titleY, -- 3405
			toColor(PALETTE.textBright), -- 3405
			0, -- 3405
			0.5, -- 3405
			"Left", -- 3405
			useXlFinal and 1.8 or 1.4, -- 3405
			1, -- 3405
			0.1 -- 3405
		) -- 3405
	else -- 3405
		local useXl = visualTextWidth(activeTitleZh, 44) <= w - marginX * 2 -- 3407
		texts:put( -- 3408
			useXl and "xl" or "lg", -- 3408
			activeTitleZh, -- 3408
			marginX, -- 3408
			titleY, -- 3408
			toColor(PALETTE.textBright), -- 3408
			0, -- 3408
			0.5, -- 3408
			"Left", -- 3408
			1.8, -- 3408
			1, -- 3408
			0.1 -- 3408
		) -- 3408
	end -- 3408
	texts:put( -- 3410
		"xs", -- 3410
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 3410
		marginX, -- 3410
		layout.infoVolY, -- 3410
		toColor(trackAccent), -- 3410
		0, -- 3410
		0.5, -- 3410
		"Left", -- 3410
		1.6, -- 3410
		0.95, -- 3410
		0.08 -- 3410
	) -- 3410
	local displayWhisper = museumHidden and (bothCleared and "双结局已成，序章旧井微光已现，亦可由此入关。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 3412
	texts:put( -- 3415
		"sm", -- 3415
		fitVisualText(displayWhisper, w - marginX * 2, 18), -- 3415
		marginX, -- 3415
		layout.infoWhisperY, -- 3415
		toColor(PALETTE.textMid), -- 3415
		0, -- 3415
		0.5, -- 3415
		"Left", -- 3415
		0.6, -- 3415
		0.95, -- 3415
		0.08 -- 3415
	) -- 3415
	local ruleText = activeEntry.ruleHint or "" -- 3417
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 3418
	if activeEntry.isMuseum then -- 3418
		if self.archiveMuseumSeen then -- 3418
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 3427
			ruleCol = PALETTE.emerald -- 3428
		elseif bothCleared then -- 3428
			ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。" -- 3430
			ruleCol = PALETTE.amber -- 3431
		else -- 3431
			ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。" -- 3433
			ruleCol = PALETTE.amberDim -- 3434
		end -- 3434
	end -- 3434
	if ruleText ~= "" then -- 3434
		texts:put( -- 3438
			"xs", -- 3438
			fitVisualText(ruleText, w - marginX * 2, 15), -- 3438
			marginX, -- 3438
			layout.infoRuleY, -- 3438
			toColor(ruleCol), -- 3438
			0, -- 3438
			0.5, -- 3438
			"Left", -- 3438
			0.4, -- 3438
			0.94, -- 3438
			0.08 -- 3438
		) -- 3438
	end -- 3438
	local rowH = layout.rowH -- 3442
	local rowsTop = layout.rowY[1] + rowH * 0.5 -- 3443
	local rowsBottom = layout.rowY[9] - rowH * 0.5 -- 3444
	drawSilkVeil( -- 3445
		uiDraw, -- 3445
		uiArt, -- 3445
		"chap_list_veil_p", -- 3445
		cx, -- 3445
		(rowsTop + rowsBottom) * 0.5, -- 3445
		w - marginX * 0.6, -- 3445
		rowsTop - rowsBottom + 10, -- 3445
		PALETTE.inkWash, -- 3445
		0.62, -- 3445
		-2 -- 3445
	) -- 3445
	drawHairline( -- 3446
		uiInkDraw, -- 3446
		uiArt, -- 3446
		"chap_list_top_p", -- 3446
		cx, -- 3446
		rowsTop + 2, -- 3446
		w - marginX * 1.2, -- 3446
		PALETTE.silkDim, -- 3446
		0.3, -- 3446
		false, -- 3446
		1 -- 3446
	) -- 3446
	drawHairline( -- 3447
		uiInkDraw, -- 3447
		uiArt, -- 3447
		"chap_list_bot_p", -- 3447
		cx, -- 3447
		rowsBottom - 2, -- 3447
		w - marginX * 1.2, -- 3447
		PALETTE.silkDim, -- 3447
		0.3, -- 3447
		false, -- 3447
		1 -- 3447
	) -- 3447
	local halfW = layout.halfW -- 3449
	local function nodeXOf(idx) -- 3450
		local entry = CHAPTERS[idx + 1] -- 3451
		local col = entry.col -- 3452
		if entry.track == "child" then -- 3452
			return marginX + halfW + 16 + col * 6 -- 3454
		end -- 3454
		return marginX + 16 + col * 6 -- 3456
	end -- 3450
	local li = 0 -- 3459
	do -- 3459
		li = 0 -- 3460
		while li < 3 do -- 3460
			uiInkDraw:drawSegment( -- 3461
				Vec2( -- 3462
					nodeXOf(li), -- 3462
					layout.rowY[li + 1] - 4 -- 3462
				), -- 3462
				Vec2( -- 3463
					nodeXOf(li + 1), -- 3463
					layout.rowY[li + 1 + 1] + 4 -- 3463
				), -- 3463
				1, -- 3464
				toColor(PALETTE.silkLine, 150) -- 3465
			) -- 3465
			li = li + 1 -- 3460
		end -- 3460
	end -- 3460
	uiInkDraw:drawSegment( -- 3468
		Vec2( -- 3468
			nodeXOf(3), -- 3468
			layout.rowY[4] - 4 -- 3468
		), -- 3468
		Vec2( -- 3468
			nodeXOf(4), -- 3468
			layout.rowY[5] + 6 -- 3468
		), -- 3468
		1, -- 3468
		toColor(PALETTE.rouge, 165) -- 3468
	) -- 3468
	uiInkDraw:drawSegment( -- 3469
		Vec2( -- 3469
			nodeXOf(3), -- 3469
			layout.rowY[4] - 4 -- 3469
		), -- 3469
		Vec2( -- 3469
			nodeXOf(8), -- 3469
			layout.rowY[5] + 6 -- 3469
		), -- 3469
		1, -- 3469
		toColor(PALETTE.rouge, 165) -- 3469
	) -- 3469
	do -- 3469
		li = 4 -- 3470
		while li < 7 do -- 3470
			uiInkDraw:drawSegment( -- 3471
				Vec2( -- 3471
					nodeXOf(li), -- 3471
					layout.rowY[li + 1] - 4 -- 3471
				), -- 3471
				Vec2( -- 3471
					nodeXOf(li + 1), -- 3471
					layout.rowY[li + 1 + 1] + 4 -- 3471
				), -- 3471
				1, -- 3471
				toColor(PALETTE.cyan, 155) -- 3471
			) -- 3471
			li = li + 1 -- 3470
		end -- 3470
	end -- 3470
	do -- 3470
		li = 8 -- 3473
		while li < 11 do -- 3473
			uiInkDraw:drawSegment( -- 3474
				Vec2( -- 3474
					nodeXOf(li), -- 3474
					layout.rowY[li - 4 + 1] - 4 -- 3474
				), -- 3474
				Vec2( -- 3474
					nodeXOf(li + 1), -- 3474
					layout.rowY[li - 3 + 1] + 4 -- 3474
				), -- 3474
				1, -- 3474
				toColor(PALETTE.amber, 155) -- 3474
			) -- 3474
			li = li + 1 -- 3473
		end -- 3473
	end -- 3473
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 185 or (bothCleared and 160 or 105)) -- 3476
	drawDashedSegment( -- 3480
		uiInkDraw, -- 3480
		nodeXOf(7), -- 3480
		layout.rowY[8] - 6, -- 3480
		nodeXOf(12), -- 3480
		layout.rowY[9] + 6, -- 3480
		0.9, -- 3480
		museumLineCol, -- 3480
		5, -- 3480
		4 -- 3480
	) -- 3480
	drawDashedSegment( -- 3481
		uiInkDraw, -- 3481
		nodeXOf(11), -- 3481
		layout.rowY[8] - 6, -- 3481
		nodeXOf(12), -- 3481
		layout.rowY[9] + 6, -- 3481
		0.9, -- 3481
		museumLineCol, -- 3481
		5, -- 3481
		4 -- 3481
	) -- 3481
	do -- 3481
		li = 0 -- 3483
		while li < #CHAPTERS do -- 3483
			local entry = CHAPTERS[li + 1] -- 3484
			local rowIdx = (entry.track == "soldier" or entry.track == "child") and 4 + math.min( -- 3485
				3, -- 3486
				math.floor(entry.col / 2) -- 3486
			) or (entry.track == "extra" and 8 or math.min( -- 3486
				3, -- 3487
				math.floor(entry.col / 2) -- 3487
			)) -- 3487
			local rowCy = layout.rowY[rowIdx + 1] -- 3488
			local nx = nodeXOf(li) -- 3489
			local active = self.chapterSelected == li -- 3490
			local cleared = self:isEntryCleared(entry) -- 3491
			local isSess = self:isSessionChapter(entry) -- 3492
			local rt = themeOf(entry.room.key) -- 3493
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 3494
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 3495
			local rowBoxX = entry.track == "child" and marginX + halfW or marginX -- 3504
			local rowBoxW = (entry.track == "soldier" or entry.track == "child") and halfW or w - marginX * 2 -- 3505
			if active then -- 3505
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 3507
				drawSilkRibbon( -- 3508
					uiDraw, -- 3508
					uiArt, -- 3508
					"chap_row_rib_p_" .. tostring(li), -- 3508
					rowBoxX + rowBoxW * 0.5, -- 3508
					rowCy, -- 3508
					rowBoxW - 6, -- 3508
					rowH - 4, -- 3508
					PALETTE.rougeSoft, -- 3508
					0.36 * breathe, -- 3508
					0 -- 3508
				) -- 3508
				fillRadialGlow( -- 3509
					uiGlow, -- 3509
					nx, -- 3509
					rowCy, -- 3509
					20, -- 3509
					16, -- 3509
					toColor(PALETTE.rouge, 34 * breathe), -- 3509
					Color(182, 58, 56, 0), -- 3509
					10 -- 3509
				) -- 3509
			end -- 3509
			if entry.isHub or entry.isMuseum then -- 3509
				drawDiamond( -- 3512
					uiInkDraw, -- 3512
					nx, -- 3512
					rowCy, -- 3512
					active and 7.5 or 6, -- 3512
					toColor(baseCol, active and 245 or 205), -- 3512
					1.1, -- 3512
					toColor(active and PALETTE.textBright or baseCol, 220) -- 3512
				) -- 3512
			elseif active then -- 3512
				drawBlossomDot( -- 3514
					uiInkDraw, -- 3514
					uiArt, -- 3514
					"chap_row_dot_p_" .. tostring(li), -- 3514
					nx, -- 3514
					rowCy, -- 3514
					15, -- 3514
					PALETTE.rouge, -- 3514
					0.98, -- 3514
					4 -- 3514
				) -- 3514
			else -- 3514
				drawBlossomDot( -- 3516
					uiInkDraw, -- 3516
					uiArt, -- 3516
					"chap_row_dot_p_" .. tostring(li), -- 3516
					nx, -- 3516
					rowCy, -- 3516
					9, -- 3516
					baseCol, -- 3516
					isSess and 0.94 or 0.74, -- 3516
					4 -- 3516
				) -- 3516
			end -- 3516
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 3518
			texts:put( -- 3523
				active and "md" or "sm", -- 3524
				entryShortName, -- 3525
				nx + 18, -- 3526
				rowCy, -- 3527
				toColor(labelCol), -- 3528
				0, -- 3529
				0.5, -- 3530
				"Left", -- 3531
				0.8, -- 3532
				active and 1 or 0.88, -- 3533
				0.08 -- 3534
			) -- 3534
			local stLabel = "" -- 3537
			local stCol = PALETTE.textDim -- 3538
			if isSess then -- 3538
				stLabel = "当前" -- 3540
				stCol = PALETTE.cyanCore -- 3541
			elseif entry.isMuseum and not self.archiveMuseumSeen then -- 3541
				stLabel = bothCleared and "可启" or "隐藏" -- 3543
				stCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 3544
			elseif cleared then -- 3544
				stLabel = "已通" -- 3546
				stCol = entry.track == "soldier" and PALETTE.cyan or PALETTE.amber -- 3547
			end -- 3547
			if stLabel ~= "" then -- 3547
				texts:put( -- 3550
					"xs", -- 3550
					stLabel, -- 3550
					rowBoxX + rowBoxW - 12, -- 3550
					rowCy, -- 3550
					toColor(stCol), -- 3550
					1, -- 3550
					0.5, -- 3550
					"Right", -- 3550
					0.4, -- 3550
					0.9, -- 3550
					0.06 -- 3550
				) -- 3550
			end -- 3550
			li = li + 1 -- 3483
		end -- 3483
	end -- 3483
	local baseY = fr.bottomY + 6 -- 3555
	local actionTop = baseY + layout.actionH -- 3556
	drawHairline( -- 3557
		uiInkDraw, -- 3557
		uiArt, -- 3557
		"chap_action_line_p", -- 3557
		cx, -- 3557
		actionTop, -- 3557
		w - marginX * 1.2, -- 3557
		PALETTE.silkDim, -- 3557
		0.32, -- 3557
		false, -- 3557
		1 -- 3557
	) -- 3557
	local isGateHub = activeEntry.isHub == true -- 3558
	local goH = 44 -- 3559
	local backAreaW = 116 -- 3560
	local goW = w - marginX * 2 - backAreaW - 10 -- 3561
	local goY = baseY + 10 -- 3562
	local goBox = Rect(marginX, goY, goW, goH) -- 3563
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 3564
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 3565
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 3566
	local goLabel = museumHidden and "进入隐藏关" or (activeEntry.isMuseum and "重温西厅" or "入此卷章") -- 3567
	local goRibCol = museumHidden and (goHover and PALETTE.amber or PALETTE.amberDim) or (goHover and PALETTE.rouge or PALETTE.rougeSoft) -- 3568
	drawSilkRibbon( -- 3571
		uiDraw, -- 3571
		uiArt, -- 3571
		"chap_go_rib_p", -- 3571
		marginX + goW * 0.5, -- 3571
		goY + goH * 0.5, -- 3571
		goW - 6, -- 3571
		goH - 4, -- 3571
		goRibCol, -- 3571
		(goHover and 0.66 or 0.44) * breathe, -- 3571
		0 -- 3571
	) -- 3571
	drawBlossomDot( -- 3572
		uiInkDraw, -- 3572
		uiArt, -- 3572
		"chap_go_dot_p", -- 3572
		marginX + 16, -- 3572
		goY + goH * 0.5, -- 3572
		13, -- 3572
		museumHidden and PALETTE.amber or PALETTE.rouge, -- 3572
		0.96, -- 3572
		4 -- 3572
	) -- 3572
	texts:put( -- 3573
		"md", -- 3573
		goLabel, -- 3573
		marginX + 34, -- 3573
		goY + goH * 0.5, -- 3573
		toColor(PALETTE.textBright), -- 3573
		0, -- 3573
		0.5, -- 3573
		"Left", -- 3573
		3, -- 3573
		1, -- 3573
		0.1 -- 3573
	) -- 3573
	texts:put( -- 3574
		"xs", -- 3574
		chapConfirmTag, -- 3574
		marginX + 34 + visualTextWidth(goLabel, 21) + 14, -- 3574
		goY + goH * 0.5, -- 3574
		toColor(PALETTE.textDim), -- 3574
		0, -- 3574
		0.5, -- 3574
		"Left", -- 3574
		1, -- 3574
		0.82, -- 3574
		0.08 -- 3574
	) -- 3574
	local backKeyW = frame.mode == "touch" and 54 or 46 -- 3576
	local backKeyX = w - marginX - backAreaW -- 3577
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 3578
	local backY = goY + 10 -- 3579
	local backBox = Rect(backKeyX - 6, goY - 4, backAreaW, goH + 8) -- 3580
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 3581
	drawSilkKeycap( -- 3582
		uiInkDraw, -- 3582
		texts, -- 3582
		backKeyX, -- 3582
		backY, -- 3582
		backKeyW, -- 3582
		24, -- 3582
		chapBackTag, -- 3582
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 3582
		0.92, -- 3582
		backHover -- 3582
	) -- 3582
	texts:put( -- 3583
		"xs", -- 3583
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 3583
		backKeyX + backKeyW + 8, -- 3583
		backY + 12, -- 3583
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 3583
		0, -- 3583
		0.5, -- 3583
		"Left", -- 3583
		0.8, -- 3583
		0.88, -- 3583
		0.08 -- 3583
	) -- 3583
	local presetClicked = false -- 3585
	if isGateHub then -- 3585
		local presetY = goY + goH + 10 -- 3587
		local presetH = 30 -- 3588
		local pillGap = 10 -- 3589
		local lblW = 64 -- 3590
		local pillW = math.max( -- 3591
			120, -- 3591
			math.floor((w - marginX * 2 - lblW - pillGap - 6) / 2) -- 3591
		) -- 3591
		local pill0X = marginX + lblW + 6 -- 3592
		local pill1X = pill0X + pillW + pillGap -- 3593
		local pillBoxes = { -- 3594
			Rect(pill0X, presetY, pillW, presetH), -- 3594
			Rect(pill1X, presetY, pillW, presetH) -- 3594
		} -- 3594
		texts:put( -- 3595
			"xs", -- 3595
			"起手血量", -- 3595
			marginX, -- 3595
			presetY + presetH * 0.5, -- 3595
			toColor(PALETTE.textMid), -- 3595
			0, -- 3595
			0.5, -- 3595
			"Left", -- 3595
			0.6, -- 3595
			0.9, -- 3595
			0.08 -- 3595
		) -- 3595
		if frame.prevTab or frame.nextTab then -- 3595
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 3597
			self:emitSound("toggle") -- 3598
		end -- 3598
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 3600
		if hitPreset >= 0 then -- 3600
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 3602
			if self.gatePreviewPreset ~= nextPreset then -- 3602
				self.gatePreviewPreset = nextPreset -- 3604
				self:emitSound("toggle") -- 3605
			end -- 3605
			presetClicked = true -- 3607
		end -- 3607
		local function drawPill(box, label, selected, col) -- 3609
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 3610
			uiInkDraw:drawRect( -- 3611
				box, -- 3612
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 3613
				selected and 1.3 or 0.8, -- 3614
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 3615
			) -- 3615
			texts:put( -- 3617
				"xs", -- 3617
				label, -- 3617
				box.x + box.width * 0.5, -- 3617
				box.y + box.height * 0.5, -- 3617
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 3617
				0.5, -- 3617
				0.5, -- 3617
				"Center", -- 3617
				0.4, -- 3617
				selected and 1 or 0.8, -- 3617
				0.08 -- 3617
			) -- 3617
		end -- 3609
		drawPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan) -- 3619
		drawPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber) -- 3620
	else -- 3620
		local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 3622
		texts:put( -- 3625
			"xs", -- 3625
			previewHint, -- 3625
			marginX, -- 3625
			goY + goH + 18, -- 3625
			toColor(PALETTE.textDim), -- 3625
			0, -- 3625
			0.5, -- 3625
			"Left", -- 3625
			0.6, -- 3625
			0.78, -- 3625
			0.08 -- 3625
		) -- 3625
	end -- 3625
	if frame.click and backHover then -- 3625
		self:emitSound("back") -- 3629
		return back -- 3630
	end -- 3630
	local ____temp_19 -- 3632
	if frame.mode == "touch" then -- 3632
		____temp_19 = hitStation >= 0 and hitStation == prevSelected -- 3633
	else -- 3633
		____temp_19 = hitStation >= 0 -- 3634
	end -- 3634
	local stationConfirmed = ____temp_19 -- 3632
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 3632
		if museumHidden then -- 3632
			self.chapterMuseumConfirm = true -- 3637
			self.chapterMuseumConfirmSel = 1 -- 3638
			self:emitSound("confirm") -- 3639
			self:resetInput() -- 3640
			return {type = "none"} -- 3641
		end -- 3641
		self:emitSound("start") -- 3643
		return { -- 3644
			type = "jump", -- 3645
			roomIndex = activeEntry.roomIndex, -- 3646
			zoneIdx = activeEntry.zoneIdx, -- 3647
			route = activeEntry.route, -- 3648
			gatePreset = isGateHub and self.gatePreviewPreset or nil -- 3649
		} -- 3649
	end -- 3649
	return {type = "none"} -- 3652
end -- 3188
function MenuRenderer.prototype.drawControls(self, dt, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, backLabel, canLaunchStage, allowReloadCheatSheet) -- 3656
	if backLabel == nil then -- 3656
		backLabel = "返回标题" -- 3666
	end -- 3666
	if canLaunchStage == nil then -- 3666
		canLaunchStage = true -- 3667
	end -- 3667
	if allowReloadCheatSheet == nil then -- 3667
		allowReloadCheatSheet = false -- 3668
	end -- 3668
	self.tutorialBook.modeTab = self.controlsTab -- 3670
	self.tutorialBook.modeTabManual = self.controlsTabManual -- 3671
	local res = self.tutorialBook:updateAndDraw( -- 3672
		{ -- 3673
			dt = dt, -- 3674
			left = frame.keys.left, -- 3675
			right = frame.keys.right, -- 3676
			up = frame.keys.up, -- 3677
			down = frame.keys.down, -- 3678
			confirm = frame.keys.confirm, -- 3679
			back = frame.back, -- 3680
			prevTab = frame.prevTab, -- 3681
			nextTab = frame.nextTab, -- 3682
			click = frame.click, -- 3683
			rightClick = frame.rightClick, -- 3684
			inside = frame.inside, -- 3685
			pointer = frame.pointer, -- 3686
			wheelY = frame.wheelY, -- 3687
			swipeLeft = frame.swipeLeft, -- 3688
			swipeRight = frame.swipeRight, -- 3689
			mode = frame.mode, -- 3690
			layout = frame.layout, -- 3691
			safe = frame.safe, -- 3692
			allowReloadCheatSheet = allowReloadCheatSheet -- 3693
		}, -- 3693
		uiDraw, -- 3695
		uiInkDraw, -- 3696
		uiArt, -- 3697
		uiGlow, -- 3698
		texts, -- 3699
		w, -- 3700
		h, -- 3701
		canLaunchStage, -- 3702
		backLabel, -- 3703
		function(kind) return self:emitSound(kind) end -- 3704
	) -- 3704
	self.controlsTab = self.tutorialBook.modeTab -- 3706
	self.controlsTabManual = self.tutorialBook.modeTabManual -- 3707
	if res == "back" then -- 3707
		return {type = "backTitle"} -- 3709
	end -- 3709
	if res == "startTutorial" then -- 3709
		return {type = "startTutorial"} -- 3712
	end -- 3712
	return {type = "none"} -- 3714
end -- 3656
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3718
	if frame.back then -- 3718
		self:emitSound("back") -- 3730
		return true -- 3731
	end -- 3731
	local target = getActiveTarget() -- 3734
	local rows = target:settingsRows() -- 3735
	local s = input.settings -- 3736
	if self.settingsSelected >= #rows then -- 3736
		self.settingsSelected = 0 -- 3738
	end -- 3738
	uiDraw:drawRect( -- 3741
		Rect(0, 0, w, h), -- 3741
		Color(10, 12, 19, 206) -- 3741
	) -- 3741
	local portrait = isPortraitCanvas(w, h) -- 3743
	local pfr = computePortraitFrame(w, h, frame.safe) -- 3744
	local marginX = portrait and pfr.marginX or math.max( -- 3745
		96, -- 3745
		56 + math.max(frame.safe.left, frame.safe.right) -- 3745
	) -- 3745
	local topHeadY = portrait and pfr.topY or h - 52 - frame.safe.top * 0.35 -- 3746
	local topLineY = topHeadY - (portrait and 52 or 28) -- 3747
	texts:put( -- 3748
		portrait and "lg" or "banner", -- 3748
		target:settingsHeaderTitle(), -- 3748
		marginX, -- 3748
		topHeadY, -- 3748
		toColor(PALETTE.textBright), -- 3748
		0, -- 3748
		0.5, -- 3748
		"Left", -- 3748
		4, -- 3748
		0.96, -- 3748
		0.1 -- 3748
	) -- 3748
	local curSummary = target:settingsHeaderSummary(input.inputMode, s) -- 3749
	if portrait then -- 3749
		texts:put( -- 3751
			"xs", -- 3751
			fitVisualText(curSummary, w - marginX * 2, 15), -- 3751
			marginX, -- 3751
			topHeadY - 30, -- 3751
			toColor(PALETTE.amberCore), -- 3751
			0, -- 3751
			0.5, -- 3751
			"Left", -- 3751
			1.2, -- 3751
			0.88, -- 3751
			0.08 -- 3751
		) -- 3751
	else -- 3751
		texts:put( -- 3753
			"xs", -- 3753
			curSummary, -- 3753
			marginX + 224, -- 3753
			topHeadY - 4, -- 3753
			toColor(PALETTE.amberCore), -- 3753
			0, -- 3753
			0.5, -- 3753
			"Left", -- 3753
			1.4, -- 3753
			0.88, -- 3753
			0.08 -- 3753
		) -- 3753
	end -- 3753
	drawHairline( -- 3755
		uiInkDraw, -- 3755
		uiArt, -- 3755
		"set_top_line", -- 3755
		w * 0.5, -- 3755
		topLineY, -- 3755
		w - marginX * 2, -- 3755
		PALETTE.silkDim, -- 3755
		0.6, -- 3755
		true, -- 3755
		2 -- 3755
	) -- 3755
	local panelW = portrait and w - marginX * 2 or math.min(760, w - marginX * 2) -- 3757
	local panelX = (w - panelW) * 0.5 -- 3758
	local touchRows = frame.mode == "touch" -- 3759
	local baseRowH = portrait and 46 or (touchRows and 38 or 34) -- 3760
	local defaultStep = portrait and 56 or (#rows <= 6 and 48 or (touchRows and 41 or 39)) -- 3761
	local topListY = topLineY - (portrait and 14 or 12) -- 3763
	local footerClearY = portrait and pfr.bottomY + 34 or 42 + frame.safe.bottom * 0.45 + 22 -- 3764
	local availListH = math.max(140, topListY - footerClearY) -- 3767
	local rowStep = #rows > 0 and math.min( -- 3768
		defaultStep, -- 3769
		math.floor(availListH / #rows) -- 3769
	) or defaultStep -- 3769
	local rowH = math.min( -- 3771
		baseRowH, -- 3771
		math.max(portrait and 32 or 25, rowStep - (portrait and 6 or 4)) -- 3771
	) -- 3771
	local listSlack = portrait and math.max(0, availListH - rowStep * #rows) or 0 -- 3772
	local firstY = topListY - rowH - math.floor(listSlack * 0.12) -- 3773
	local boxes = {} -- 3775
	local i = 0 -- 3776
	do -- 3776
		i = 0 -- 3777
		while i < #rows do -- 3777
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 3778
			i = i + 1 -- 3777
		end -- 3777
	end -- 3777
	local decMinX = portrait and panelX + panelW - 118 or panelX + panelW - (touchRows and 286 or 210) -- 3781
	local incMinX = portrait and panelX + panelW - 62 or panelX + panelW - (touchRows and 145 or 96) -- 3784
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 3787
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 3788
	local prevSetSel = self.settingsSelected -- 3789
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 3790
	if self.settingsSelected ~= prevSetSel then -- 3790
		self:emitSound("hover") -- 3792
	end -- 3792
	local function applyDelta(rowId, delta) -- 3795
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 3796
		if res == "back" then -- 3796
			self:emitSound("back") -- 3798
			return true -- 3799
		end -- 3799
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 3799
			self:onAudioSettingsChanged(input) -- 3802
		end -- 3802
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 3802
			self:onAssistSettingsChanged(input) -- 3805
		end -- 3805
		if res == "control" and self.onControlSettingsChanged ~= nil then -- 3805
			self:onControlSettingsChanged(input, rowId) -- 3808
		end -- 3808
		if res == "viewport" and self.onViewportSettingsChanged ~= nil then -- 3808
			self:onViewportSettingsChanged(input) -- 3811
		end -- 3811
		if res == "display" then -- 3811
			if self.onToggleFullscreen ~= nil then -- 3811
				self:onToggleFullscreen() -- 3815
			elseif canToggleFullscreen() then -- 3815
				do -- 3815
					pcall(function() -- 3815
						App.fullScreen = not App.fullScreen -- 3818
					end) -- 3818
				end -- 3818
			end -- 3818
		end -- 3818
		if res ~= "none" then -- 3818
			self:emitSound("toggle") -- 3825
		end -- 3825
		return false -- 3827
	end -- 3795
	do -- 3795
		i = 0 -- 3830
		while i < #rows do -- 3830
			local row = rows[i + 1] -- 3831
			local box = boxes[i + 1] -- 3832
			local cy = box.y + box.height * 0.5 -- 3833
			local active = self.settingsSelected == i -- 3834
			local valBucket = portrait and "sm" or "sm" -- 3836
			local signBucket = portrait and "xs" or "sm" -- 3837
			if active then -- 3837
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 3840
				drawSilkRibbon( -- 3841
					uiDraw, -- 3841
					uiArt, -- 3841
					"set_rib_" .. tostring(i), -- 3841
					panelX + panelW * 0.5, -- 3841
					cy, -- 3841
					panelW + 24, -- 3841
					rowH, -- 3841
					PALETTE.rougeSoft, -- 3841
					0.48 * breathe, -- 3841
					0 -- 3841
				) -- 3841
				drawHairline( -- 3842
					uiInkDraw, -- 3842
					uiArt, -- 3842
					"set_line_" .. tostring(i), -- 3842
					panelX + panelW * 0.5, -- 3842
					box.y + 3, -- 3842
					panelW - 24, -- 3842
					PALETTE.silkLine, -- 3842
					0.42 * breathe, -- 3842
					false, -- 3842
					2 -- 3842
				) -- 3842
				drawBlossomDot( -- 3843
					uiInkDraw, -- 3843
					uiArt, -- 3843
					"set_dot_" .. tostring(i), -- 3843
					panelX + 18, -- 3843
					cy, -- 3843
					14, -- 3843
					PALETTE.rouge, -- 3843
					0.96, -- 3843
					4 -- 3843
				) -- 3843
				fillRadialGlow( -- 3844
					uiGlow, -- 3844
					panelX + 18, -- 3844
					cy, -- 3844
					20, -- 3844
					14, -- 3844
					toColor(PALETTE.rouge, 24 * breathe), -- 3844
					Color(182, 58, 56, 0), -- 3844
					10 -- 3844
				) -- 3844
			else -- 3844
				drawBlossomDot( -- 3846
					uiInkDraw, -- 3846
					uiArt, -- 3846
					"set_dot_" .. tostring(i), -- 3846
					panelX + 18, -- 3846
					cy, -- 3846
					7, -- 3846
					PALETTE.silkDim, -- 3846
					0.42, -- 3846
					3 -- 3846
				) -- 3846
			end -- 3846
			local titleMaxW = portrait and panelW - 268 or panelW -- 3849
			local rowTitle = portrait and row.id == "aspectMode" and row.title .. "（横屏）" or row.title -- 3850
			texts:put( -- 3851
				"sm", -- 3852
				portrait and fitVisualText(rowTitle, titleMaxW, 18) or rowTitle, -- 3853
				panelX + (portrait and 22 or 42), -- 3854
				cy, -- 3855
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 3856
				0, -- 3857
				0.5, -- 3858
				"Left", -- 3859
				active and 2.4 or 1.6, -- 3860
				active and 1 or 0.88, -- 3861
				0.08 -- 3862
			) -- 3862
			local rawVal = target:settingsValueText(row.id, s, input.inputMode) -- 3865
			local val = rawVal -- 3867
			if val ~= "" then -- 3867
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 3869
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 3870
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 3871
				if frame.mode == "touch" then -- 3871
					local decRect = portrait and Rect(decMinX - 6, box.y + 2, 48, box.height - 4) or Rect(decMinX, box.y + 2, 46, box.height - 4) -- 3873
					local incRect = portrait and Rect(incMinX - 4, box.y + 2, 48, box.height - 4) or Rect(panelX + panelW - 50, box.y + 2, 46, box.height - 4) -- 3876
					uiInkDraw:drawRect( -- 3879
						decRect, -- 3879
						hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 3879
						0.9, -- 3879
						toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 3879
					) -- 3879
					uiInkDraw:drawRect( -- 3880
						incRect, -- 3880
						hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 3880
						0.9, -- 3880
						toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 3880
					) -- 3880
					texts:put( -- 3881
						signBucket, -- 3881
						"-", -- 3881
						decRect.x + decRect.width * 0.5, -- 3881
						cy, -- 3881
						toColor(PALETTE.textBright), -- 3881
						0.5, -- 3881
						0.5, -- 3881
						"Center", -- 3881
						0.4, -- 3881
						0.95, -- 3881
						0.06 -- 3881
					) -- 3881
					texts:put( -- 3882
						signBucket, -- 3882
						"+", -- 3882
						incRect.x + incRect.width * 0.5, -- 3882
						cy, -- 3882
						toColor(PALETTE.textBright), -- 3882
						0.5, -- 3882
						0.5, -- 3882
						"Center", -- 3882
						0.4, -- 3882
						0.95, -- 3882
						0.06 -- 3882
					) -- 3882
					local valCenterX = portrait and decRect.x - 62 or (decRect.x + decRect.width + incRect.x) * 0.5 -- 3883
					local valStr = portrait and fitVisualText(val, 124, 18) or val -- 3884
					texts:put( -- 3885
						valBucket, -- 3885
						valStr, -- 3885
						valCenterX, -- 3885
						cy, -- 3885
						toColor(valCol), -- 3885
						0.5, -- 3885
						0.5, -- 3885
						"Center", -- 3885
						0.8, -- 3885
						active and 1 or 0.88, -- 3885
						0.08 -- 3885
					) -- 3885
				else -- 3885
					if hoverDec then -- 3885
						uiInkDraw:drawRect( -- 3888
							Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 3888
							toColor(PALETTE.rougeSoft, 90), -- 3888
							0.8, -- 3888
							toColor(PALETTE.amberCore, 165) -- 3888
						) -- 3888
					elseif hoverInc then -- 3888
						uiInkDraw:drawRect( -- 3890
							Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 3890
							toColor(PALETTE.rougeSoft, 90), -- 3890
							0.8, -- 3890
							toColor(PALETTE.amberCore, 165) -- 3890
						) -- 3890
					end -- 3890
					local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 3892
					texts:put( -- 3893
						valBucket, -- 3893
						decorated, -- 3893
						panelX + panelW - (portrait and 16 or 24), -- 3893
						cy, -- 3893
						toColor(valCol), -- 3893
						1, -- 3893
						0.5, -- 3893
						"Right", -- 3893
						1, -- 3893
						active and 1 or 0.86, -- 3893
						0.08 -- 3893
					) -- 3893
				end -- 3893
			end -- 3893
			i = i + 1 -- 3830
		end -- 3830
	end -- 3830
	local backY = portrait and pfr.bottomY + 10 or 40 + frame.safe.bottom * 0.45 -- 3898
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 3899
	texts:put( -- 3900
		"xs", -- 3900
		portrait and fitVisualText(hint, w - marginX * 2, 15) or hint, -- 3900
		w * 0.5, -- 3900
		portrait and backY + 8 or backY + 14, -- 3900
		toColor(PALETTE.textDim), -- 3900
		0.5, -- 3900
		0.5, -- 3900
		"Center", -- 3900
		1.2, -- 3900
		0.84, -- 3900
		0.08 -- 3900
	) -- 3900
	local clampStepRowIds = { -- 3903
		"masterVol", -- 3903
		"bgmVol", -- 3903
		"sfxVol", -- 3903
		"voiceVol", -- 3903
		"deadzone", -- 3903
		"touchOpacity", -- 3903
		"touchScale" -- 3903
	} -- 3903
	local function isClampStepRow(id) -- 3904
		return __TS__ArrayIndexOf(clampStepRowIds, id) >= 0 -- 3904
	end -- 3904
	if frame.rightClick then -- 3904
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 3904
			self.settingsSelected = hoverRow -- 3908
			applyDelta(rows[hoverRow + 1].id, -1) -- 3909
			self:resetInput() -- 3910
			return false -- 3911
		end -- 3911
		self:emitSound("back") -- 3913
		return true -- 3914
	end -- 3914
	if wheelOnValueRow then -- 3914
		self.settingsSelected = hoverRow -- 3917
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 3918
		self:resetInput() -- 3919
		return false -- 3920
	end -- 3920
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 3923
	if hit >= 0 then -- 3923
		self.settingsSelected = hit -- 3925
		local rowId = rows[hit + 1].id -- 3926
		local clickDelta = isClampStepRow(rowId) and 1 or 2 -- 3927
		if rowId ~= "back" then -- 3927
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 3927
				clickDelta = -1 -- 3930
			elseif frame.pointer.x >= incMinX then -- 3930
				clickDelta = 1 -- 3932
			end -- 3932
		end -- 3932
		if applyDelta(rowId, clickDelta) then -- 3932
			return true -- 3936
		end -- 3936
		self:resetInput() -- 3938
		return false -- 3939
	end -- 3939
	if frame.keys.left or frame.prevTab then -- 3939
		local id = rows[self.settingsSelected + 1].id -- 3942
		if id ~= "back" then -- 3942
			applyDelta(id, -1) -- 3944
			self:resetInput() -- 3945
		end -- 3945
		return false -- 3947
	end -- 3947
	if frame.keys.right or frame.nextTab then -- 3947
		local id = rows[self.settingsSelected + 1].id -- 3950
		if id ~= "back" then -- 3950
			applyDelta(id, 1) -- 3952
			self:resetInput() -- 3953
		end -- 3953
		return false -- 3955
	end -- 3955
	if frame.keys.confirm then -- 3955
		local id = rows[self.settingsSelected + 1].id -- 3958
		if applyDelta( -- 3958
			id, -- 3959
			isClampStepRow(id) and 1 or 2 -- 3959
		) then -- 3959
			return true -- 3960
		end -- 3960
		self:resetInput() -- 3962
		return false -- 3963
	end -- 3963
	return false -- 3965
end -- 3718
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots, isTutorialStage) -- 3973
	if assistHintsEnabled == nil then -- 3973
		assistHintsEnabled = true -- 3984
	end -- 3984
	if safeUi == nil then -- 3984
		safeUi = ZERO_SAFE_INSETS -- 3986
	end -- 3986
	if isMaleRoguelike == nil then -- 3986
		isMaleRoguelike = false -- 3987
	end -- 3987
	if showLedgerEntry == nil then -- 3987
		showLedgerEntry = false -- 3988
	end -- 3988
	if canSaveSlots == nil then -- 3988
		canSaveSlots = false -- 3990
	end -- 3990
	if isTutorialStage == nil then -- 3990
		isTutorialStage = false -- 3991
	end -- 3991
	self.time = self.time + dt -- 3993
	local frame = self:readFrame(input, uiScale, safeUi) -- 3994
	if self.unsavedExit ~= nil then -- 3994
		return self:drawUnsavedExit( -- 3997
			self.unsavedExit, -- 3997
			frame, -- 3997
			uiDraw, -- 3997
			uiInkDraw, -- 3997
			uiArt, -- 3997
			texts, -- 3997
			w, -- 3997
			h -- 3997
		) -- 3997
	end -- 3997
	if self.pauseShowControls then -- 3997
		local allowReload = isMaleRoguelike or input.settings.reloadTipSeen -- 4001
		local ctrlAct = self:drawControls( -- 4002
			dt, -- 4002
			frame, -- 4002
			uiDraw, -- 4002
			uiInkDraw, -- 4002
			uiArt, -- 4002
			uiGlow, -- 4002
			texts, -- 4002
			w, -- 4002
			h, -- 4002
			"返回暂停", -- 4002
			false, -- 4002
			allowReload -- 4002
		) -- 4002
		if ctrlAct.type == "backTitle" then -- 4002
			self.pauseShowControls = false -- 4004
			self:resetInput() -- 4005
		end -- 4005
		return {type = "none"} -- 4007
	end -- 4007
	if self.pauseShowSettings then -- 4007
		if self:drawPauseSettings( -- 4007
			frame, -- 4011
			input, -- 4011
			uiDraw, -- 4011
			uiInkDraw, -- 4011
			uiArt, -- 4011
			uiGlow, -- 4011
			texts, -- 4011
			w, -- 4011
			h -- 4011
		) then -- 4011
			self.pauseShowSettings = false -- 4012
			self:resetInput() -- 4013
		end -- 4013
		return {type = "none"} -- 4015
	end -- 4015
	if self.pauseShowSaves then -- 4015
		local saveAct = self:drawSavesPanel( -- 4019
			frame, -- 4019
			uiDraw, -- 4019
			uiInkDraw, -- 4019
			uiArt, -- 4019
			uiGlow, -- 4019
			texts, -- 4019
			w, -- 4019
			h, -- 4019
			true, -- 4019
			canSaveSlots -- 4019
		) -- 4019
		if saveAct.type == "backPause" then -- 4019
			self.pauseShowSaves = false -- 4021
			self:resetInput() -- 4022
			return {type = "none"} -- 4023
		end -- 4023
		if saveAct.type == "loadSlot" then -- 4023
			self.pauseShowSaves = false -- 4026
			return saveAct -- 4027
		end -- 4027
		return saveAct -- 4029
	end -- 4029
	if frame.back or frame.rightClick then -- 4029
		self.pauseShowControls = false -- 4033
		self.pauseShowSettings = false -- 4034
		self.pauseShowSaves = false -- 4035
		self:emitSound("pauseClose") -- 4036
		return {type = "resume"} -- 4037
	end -- 4037
	local allowFs = canToggleFullscreen() -- 4040
	local allowQuit = canQuitApp() -- 4041
	local pauseItems = __TS__ArrayFilter( -- 4042
		PAUSE_ITEMS, -- 4042
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) and (not isTutorialStage or item.id ~= "saves") end -- 4042
	) -- 4042
	if self.pauseSelected >= #pauseItems then -- 4042
		self.pauseSelected = 0 -- 4049
	end -- 4049
	local portrait = isPortraitCanvas(w, h) -- 4052
	local pfr = computePortraitFrame(w, h, frame.safe) -- 4053
	uiDraw:drawRect( -- 4054
		Rect(0, 0, w, h), -- 4054
		Color(8, 10, 16, 102) -- 4054
	) -- 4054
	if portrait then -- 4054
		fillVGradRect( -- 4056
			uiDraw, -- 4056
			0, -- 4056
			0, -- 4056
			w, -- 4056
			h * 0.68, -- 4056
			Color(9, 11, 18, 238), -- 4056
			Color(10, 13, 21, 0) -- 4056
		) -- 4056
	else -- 4056
		fillHGradRect( -- 4058
			uiDraw, -- 4058
			0, -- 4058
			0, -- 4058
			w * 0.27 + frame.safe.left, -- 4058
			h, -- 4058
			Color(9, 11, 18, 232), -- 4058
			Color(10, 13, 21, 198) -- 4058
		) -- 4058
		fillHGradRect( -- 4059
			uiDraw, -- 4059
			w * 0.27 + frame.safe.left, -- 4059
			0, -- 4059
			w * 0.21, -- 4059
			h, -- 4059
			Color(10, 13, 21, 198), -- 4059
			Color(10, 13, 21, 0) -- 4059
		) -- 4059
	end -- 4059
	local menuX = portrait and pfr.marginX or 110 + frame.safe.left * 0.6 -- 4062
	local veryCompact = #pauseItems >= 10 -- 4063
	local compact = #pauseItems > 8 -- 4064
	local headY = portrait and pfr.topY or (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 4065
	if portrait then -- 4065
		drawSilkVeil( -- 4069
			uiDraw, -- 4069
			uiArt, -- 4069
			"pause_veil_p", -- 4069
			w * 0.5, -- 4069
			headY - 60, -- 4069
			w - pfr.marginX * 0.8, -- 4069
			96, -- 4069
			PALETTE.inkWash, -- 4069
			0.42, -- 4069
			0 -- 4069
		) -- 4069
	else -- 4069
		uiArt:tryPlace( -- 4071
			"ink_vstream", -- 4071
			"pause_vstream", -- 4071
			menuX - 32, -- 4071
			h * 0.5, -- 4071
			34, -- 4071
			h * 0.78, -- 4071
			{ -- 4071
				color = toColor(PALETTE.silkDim), -- 4072
				opacity = 0.48, -- 4072
				layer = 1 -- 4072
			} -- 4072
		) -- 4072
		drawMistCurve( -- 4074
			uiArt, -- 4074
			"pause_mist", -- 4074
			menuX + 118, -- 4074
			headY - 8, -- 4074
			290, -- 4074
			72, -- 4074
			PALETTE.jadeMist, -- 4074
			0.2, -- 4074
			-1 -- 4074
		) -- 4074
	end -- 4074
	texts:put( -- 4077
		"banner", -- 4077
		"暂歇", -- 4077
		menuX + (portrait and 0 or 16), -- 4077
		headY, -- 4077
		toColor(PALETTE.textBright), -- 4077
		0, -- 4077
		0.5, -- 4077
		"Left", -- 4077
		portrait and 5 or 10, -- 4077
		0.98, -- 4077
		0.1 -- 4077
	) -- 4077
	texts:put( -- 4078
		"xs", -- 4078
		"月夜暂驻 · 卷页留痕", -- 4078
		menuX + (portrait and 2 or 18), -- 4078
		headY - (portrait and 34 or 36), -- 4078
		toColor(PALETTE.textDim), -- 4078
		0, -- 4078
		0.5, -- 4078
		"Left", -- 4078
		1.6, -- 4078
		0.8, -- 4078
		0.08 -- 4078
	) -- 4078
	drawHairline( -- 4079
		uiInkDraw, -- 4079
		uiArt, -- 4079
		"pause_div", -- 4079
		portrait and w * 0.5 or menuX + 124, -- 4079
		headY - (portrait and 50 or 56), -- 4079
		portrait and w - menuX * 2 or 240, -- 4079
		PALETTE.silkDim, -- 4079
		0.58, -- 4079
		true, -- 4079
		2 -- 4079
	) -- 4079
	local touchPause = frame.mode == "touch" -- 4081
	local portraitRowH = 56 -- 4082
	local rowStep = veryCompact and (touchPause and 39 or 37) or (compact and 42 or 46) -- 4083
	local rowH = veryCompact and (touchPause and 36 or 32) or (compact and (touchPause and 40 or 36) or 38) -- 4084
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 4085
	if portrait then -- 4085
		local listTop = headY - 86 -- 4087
		local listBottom = pfr.bottomY + 46 -- 4088
		local avail = math.max(#pauseItems * 48, listTop - listBottom) -- 4089
		rowStep = math.min( -- 4090
			62, -- 4090
			math.floor(avail / #pauseItems) -- 4090
		) -- 4090
		rowH = math.min(portraitRowH, rowStep - 6) -- 4091
		firstY = listTop - rowH -- 4092
	end -- 4092
	local rowW = portrait and w - menuX * 2 or 286 -- 4094
	local boxes = {} -- 4095
	local i = 0 -- 4096
	do -- 4096
		i = 0 -- 4097
		while i < #pauseItems do -- 4097
			boxes[#boxes + 1] = Rect(portrait and menuX or menuX - 10, firstY - i * rowStep, rowW, rowH) -- 4098
			i = i + 1 -- 4097
		end -- 4097
	end -- 4097
	local prevPauseSel = self.pauseSelected -- 4100
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 4101
	if self.pauseSelected ~= prevPauseSel then -- 4101
		self:emitSound("hover") -- 4103
	end -- 4103
	do -- 4103
		i = 0 -- 4106
		while i < #pauseItems do -- 4106
			local iy = boxes[i + 1].y -- 4107
			local active = self.pauseSelected == i -- 4108
			local cy = iy + rowH * 0.5 -- 4109
			local shiftX = active and 10 or 0 -- 4110
			local item = pauseItems[i + 1] -- 4111
			local label = item.zh -- 4112
			if item.id == "retry" and isTutorialStage then -- 4112
				label = "重练当前小节" -- 4114
			elseif item.id == "chapters" and isTutorialStage then -- 4114
				label = "跳过当前小节" -- 4116
			elseif item.id == "retry" and isMaleRoguelike then -- 4116
				label = "重开本轮护送" -- 4118
			elseif item.id == "assist" then -- 4118
				label = assistHintsEnabled and "游戏辅助：开" or "游戏辅助：关" -- 4120
			elseif item.id == "fullscreen" then -- 4120
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 4122
			elseif item.id == "settings" then -- 4122
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 4124
			end -- 4124
			if active then -- 4124
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 4128
				drawSilkRibbon( -- 4129
					uiDraw, -- 4129
					uiArt, -- 4129
					"pause_rib_" .. tostring(i), -- 4129
					portrait and menuX + rowW * 0.5 or menuX + 116, -- 4129
					cy, -- 4129
					portrait and rowW - 8 or 282, -- 4129
					rowH, -- 4129
					PALETTE.rougeSoft, -- 4129
					0.54 * breathe, -- 4129
					0 -- 4129
				) -- 4129
				drawHairline( -- 4130
					uiInkDraw, -- 4130
					uiArt, -- 4130
					"pause_line_" .. tostring(i), -- 4130
					portrait and w * 0.5 or menuX + 106, -- 4130
					iy + 3, -- 4130
					portrait and rowW - 70 or 210, -- 4130
					PALETTE.silkLine, -- 4130
					0.42 * breathe, -- 4130
					false, -- 4130
					2 -- 4130
				) -- 4130
				drawBlossomDot( -- 4131
					uiInkDraw, -- 4131
					uiArt, -- 4131
					"pause_dot_" .. tostring(i), -- 4131
					menuX + (portrait and 16 or 12), -- 4131
					cy, -- 4131
					15, -- 4131
					PALETTE.rouge, -- 4131
					0.96, -- 4131
					4 -- 4131
				) -- 4131
				fillRadialGlow( -- 4132
					uiGlow, -- 4132
					menuX + (portrait and 16 or 12), -- 4132
					cy, -- 4132
					22, -- 4132
					16, -- 4132
					toColor(PALETTE.rouge, 26 * breathe), -- 4132
					Color(182, 58, 56, 0), -- 4132
					10 -- 4132
				) -- 4132
			else -- 4132
				drawBlossomDot( -- 4134
					uiInkDraw, -- 4134
					uiArt, -- 4134
					"pause_dot_" .. tostring(i), -- 4134
					menuX + (portrait and 16 or 12), -- 4134
					cy, -- 4134
					8, -- 4134
					PALETTE.silkDim, -- 4134
					0.4, -- 4134
					3 -- 4134
				) -- 4134
			end -- 4134
			texts:put( -- 4137
				compact and not portrait and "sm" or "md", -- 4138
				label, -- 4139
				menuX + (portrait and 44 or 32) + shiftX, -- 4140
				cy, -- 4141
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 4142
				0, -- 4143
				0.5, -- 4144
				"Left", -- 4145
				active and 3.4 or 2.2, -- 4146
				active and 1 or 0.88, -- 4147
				0.1 -- 4148
			) -- 4148
			i = i + 1 -- 4106
		end -- 4106
	end -- 4106
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 4152
	if portrait then -- 4152
		texts:put( -- 4154
			"xs", -- 4154
			fitVisualText(pauseFooter, w - menuX * 2, 15), -- 4154
			w * 0.5, -- 4154
			pfr.bottomY + 14, -- 4154
			toColor(PALETTE.textDim), -- 4154
			0.5, -- 4154
			0.5, -- 4154
			"Center", -- 4154
			1.2, -- 4154
			0.86, -- 4154
			0.08 -- 4154
		) -- 4154
	else -- 4154
		texts:put( -- 4156
			"xs", -- 4156
			pauseFooter, -- 4156
			menuX + 12, -- 4156
			38 + frame.safe.bottom * 0.4, -- 4156
			toColor(PALETTE.textDim), -- 4156
			0, -- 4156
			0.5, -- 4156
			"Left", -- 4156
			1.2, -- 4156
			0.86, -- 4156
			0.08 -- 4156
		) -- 4156
	end -- 4156
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 4159
	if hit >= 0 or frame.keys.confirm then -- 4159
		local idx = hit >= 0 and hit or self.pauseSelected -- 4161
		local id = pauseItems[idx + 1].id -- 4162
		if id == "controls" then -- 4162
			self.tutorialBook:reset(frame.mode) -- 4164
			self.controlsTab = self.tutorialBook.modeTab -- 4165
			self.controlsTabManual = false -- 4166
			self.pauseShowControls = true -- 4167
			self:emitSound("confirm") -- 4168
			self:resetInput() -- 4169
			return {type = "none"} -- 4170
		end -- 4170
		if id == "settings" then -- 4170
			self:openPauseSettings() -- 4173
			self:emitSound("confirm") -- 4174
			return {type = "none"} -- 4175
		end -- 4175
		if id == "saves" then -- 4175
			self:openSaves(true) -- 4178
			self:emitSound("confirm") -- 4179
			return {type = "none"} -- 4180
		end -- 4180
		if id == "ledger" then -- 4180
			if onOpenLedger ~= nil then -- 4180
				onOpenLedger() -- 4184
			end -- 4184
			self.pauseShowControls = false -- 4186
			self.pauseShowSettings = false -- 4187
			self:emitSound("confirm") -- 4188
			return {type = "resume"} -- 4189
		end -- 4189
		if id == "assist" then -- 4189
			if onToggleAssist ~= nil then -- 4189
				onToggleAssist() -- 4193
			end -- 4193
			self:emitSound("toggle") -- 4195
			self:resetInput() -- 4196
			return {type = "none"} -- 4197
		end -- 4197
		if id == "fullscreen" then -- 4197
			self:emitSound("toggle") -- 4200
			self:resetInput() -- 4201
			return {type = "toggleFullscreen"} -- 4202
		end -- 4202
		self.pauseShowControls = false -- 4204
		self.pauseShowSettings = false -- 4205
		if id == "resume" then -- 4205
			self:emitSound("pauseClose") -- 4206
			return {type = "resume"} -- 4206
		end -- 4206
		if id == "retry" then -- 4206
			self:emitSound("confirm") -- 4208
			return {type = isTutorialStage and "tutorialResetStep" or "retry"} -- 4209
		end -- 4209
		if id == "chapters" then -- 4209
			self:emitSound("confirm") -- 4212
			return {type = isTutorialStage and "tutorialSkipStep" or "openChapters"} -- 4213
		end -- 4213
		if id == "quit" then -- 4213
			self:emitSound("back") -- 4215
			return {type = "quit"} -- 4215
		end -- 4215
		self:emitSound("back") -- 4216
		return {type = "toTitle"} -- 4217
	end -- 4217
	return {type = "none"} -- 4219
end -- 3973
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 4226
	if frame.back or frame.rightClick then -- 4226
		self:emitSound("back") -- 4237
		return {type = "backTitle"} -- 4238
	end -- 4238
	uiDraw:drawRect( -- 4242
		Rect(0, 0, w, h), -- 4242
		Color(7, 9, 15, 214) -- 4242
	) -- 4242
	local cx = w * 0.5 -- 4243
	local portrait = isPortraitCanvas(w, h) -- 4244
	local pfr = computePortraitFrame(w, h, frame.safe) -- 4245
	local reunion = self.epilogueEnding == "reunion" -- 4246
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 4247
	drawMistCurve( -- 4248
		uiArt, -- 4248
		"ep_mist", -- 4248
		cx, -- 4248
		h * (portrait and 0.7 or 0.62), -- 4248
		portrait and math.min(w * 0.9, 520) or 620, -- 4248
		portrait and 100 or 120, -- 4248
		accentCol, -- 4248
		0.2, -- 4248
		0 -- 4248
	) -- 4248
	fillRadialGlow( -- 4249
		uiGlow, -- 4249
		cx, -- 4249
		h * (portrait and 0.76 or 0.68), -- 4249
		portrait and 190 or 220, -- 4249
		portrait and 120 or 140, -- 4249
		toColor(accentCol, 28), -- 4249
		Color(10, 14, 22, 0), -- 4249
		18 -- 4249
	) -- 4249
	local titleY = portrait and h * 0.78 or h * 0.72 -- 4252
	local titleCx = portrait and cx - math.min(90, w * 0.17) or cx - 18 -- 4253
	texts:put( -- 4254
		"title", -- 4254
		"向西守望", -- 4254
		titleCx, -- 4254
		titleY, -- 4254
		toColor(PALETTE.textBright), -- 4254
		0.5, -- 4254
		0.5, -- 4254
		"Center", -- 4254
		portrait and 8 or 12, -- 4254
		0.98, -- 4254
		0.12 -- 4254
	) -- 4254
	drawLoneSeal( -- 4255
		uiInkDraw, -- 4255
		uiArt, -- 4255
		texts, -- 4255
		"ep_seal", -- 4255
		cx + (portrait and math.min(120, w * 0.24) or 148), -- 4255
		titleY - 2, -- 4255
		24, -- 4255
		46, -- 4255
		"守", -- 4255
		"望", -- 4255
		PALETTE.sealRed, -- 4255
		PALETTE.sealText, -- 4255
		0.94, -- 4255
		4 -- 4255
	) -- 4255
	drawHairline( -- 4256
		uiInkDraw, -- 4256
		uiArt, -- 4256
		"ep_div", -- 4256
		cx, -- 4256
		titleY - (portrait and 50 or 46), -- 4256
		portrait and math.min(w * 0.72, 360) or 360, -- 4256
		PALETTE.silkDim, -- 4256
		0.62, -- 4256
		true, -- 4256
		2 -- 4256
	) -- 4256
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 4258
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 4259
	texts:put( -- 4262
		"md", -- 4262
		endingTitle, -- 4262
		cx, -- 4262
		titleY - 76, -- 4262
		toColor(PALETTE.amberCore), -- 4262
		0.5, -- 4262
		0.5, -- 4262
		"Center", -- 4262
		3.2, -- 4262
		0.96, -- 4262
		0.08 -- 4262
	) -- 4262
	local verseBottomY = titleY - 114 -- 4263
	if portrait then -- 4263
		local verseWrap = wrapBlock(verse, w - pfr.marginX * 2, 18, 1) -- 4265
		local vi = 0 -- 4266
		do -- 4266
			vi = 0 -- 4267
			while vi < #verseWrap.lines do -- 4267
				texts:put( -- 4268
					"sm", -- 4268
					verseWrap.lines[vi + 1], -- 4268
					cx, -- 4268
					titleY - 110 - vi * 24, -- 4268
					toColor(PALETTE.textMid), -- 4268
					0.5, -- 4268
					0.5, -- 4268
					"Center", -- 4268
					1, -- 4268
					0.92, -- 4268
					0.08 -- 4268
				) -- 4268
				vi = vi + 1 -- 4267
			end -- 4267
		end -- 4267
		verseBottomY = titleY - 110 - (#verseWrap.lines - 1) * 24 -- 4270
	else -- 4270
		texts:put( -- 4272
			"sm", -- 4272
			verse, -- 4272
			cx, -- 4272
			titleY - 114, -- 4272
			toColor(PALETTE.textMid), -- 4272
			0.5, -- 4272
			0.5, -- 4272
			"Center", -- 4272
			1, -- 4272
			0.92, -- 4272
			0.08 -- 4272
		) -- 4272
	end -- 4272
	if self.epilogueBothCleared then -- 4272
		local wellW = portrait and w - pfr.marginX * 2 or 560 -- 4276
		local wellText = "双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光" -- 4277
		if portrait then -- 4277
			local wellWrap = wrapBlock(wellText, wellW - 24, 15, 1) -- 4279
			local veilH = 26 + (#wellWrap.lines - 1) * 20 -- 4280
			local veilY = verseBottomY - 26 - veilH * 0.5 -- 4281
			drawSilkVeil( -- 4282
				uiDraw, -- 4282
				uiArt, -- 4282
				"ep_well_veil", -- 4282
				cx, -- 4282
				veilY, -- 4282
				wellW, -- 4282
				veilH, -- 4282
				PALETTE.inkWarm, -- 4282
				0.68, -- 4282
				0 -- 4282
			) -- 4282
			local firstY = veilY + (#wellWrap.lines - 1) * 10 -- 4283
			local wi = 0 -- 4284
			do -- 4284
				wi = 0 -- 4285
				while wi < #wellWrap.lines do -- 4285
					texts:put( -- 4286
						"xs", -- 4286
						wellWrap.lines[wi + 1], -- 4286
						cx, -- 4286
						firstY - wi * 20, -- 4286
						toColor(PALETTE.cyanCore), -- 4286
						0.5, -- 4286
						0.5, -- 4286
						"Center", -- 4286
						1, -- 4286
						0.9, -- 4286
						0.08 -- 4286
					) -- 4286
					wi = wi + 1 -- 4285
				end -- 4285
			end -- 4285
		else -- 4285
			drawSilkVeil( -- 4289
				uiDraw, -- 4289
				uiArt, -- 4289
				"ep_well_veil", -- 4289
				cx, -- 4289
				titleY - 152, -- 4289
				wellW, -- 4289
				30, -- 4289
				PALETTE.inkWarm, -- 4289
				0.68, -- 4289
				0 -- 4289
			) -- 4289
			texts:put( -- 4290
				"xs", -- 4290
				wellText, -- 4290
				cx, -- 4290
				titleY - 152, -- 4290
				toColor(PALETTE.cyanCore), -- 4290
				0.5, -- 4290
				0.5, -- 4290
				"Center", -- 4290
				1, -- 4290
				0.9, -- 4290
				0.08 -- 4290
			) -- 4290
		end -- 4290
	end -- 4290
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 4294
	local btnW = portrait and w - pfr.marginX * 2 or 286 -- 4299
	local btnH = portrait and 58 or 44 -- 4300
	local gap = portrait and 14 or 14 -- 4301
	local minBaseY = portrait and pfr.bottomY + 48 + (#items - 1) * (btnH + gap) or math.max(150, h * 0.34) -- 4302
	local baseY = portrait and math.max(minBaseY, h * 0.34) or math.max(150, h * 0.34) -- 4305
	local boxes = {} -- 4306
	local i = 0 -- 4307
	do -- 4307
		i = 0 -- 4308
		while i < #items do -- 4308
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 4309
			i = i + 1 -- 4308
		end -- 4308
	end -- 4308
	local prevEpSel = self.epilogueSelected -- 4311
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 4312
	if self.epilogueSelected ~= prevEpSel then -- 4312
		self:emitSound("hover") -- 4314
	end -- 4314
	do -- 4314
		i = 0 -- 4317
		while i < #items do -- 4317
			local box = boxes[i + 1] -- 4318
			local active = self.epilogueSelected == i -- 4319
			local cy = box.y + box.height * 0.5 -- 4320
			if active then -- 4320
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 4322
				drawSilkRibbon( -- 4323
					uiDraw, -- 4323
					uiArt, -- 4323
					"ep_rib_" .. tostring(i), -- 4323
					cx, -- 4323
					cy, -- 4323
					btnW + 24, -- 4323
					btnH, -- 4323
					PALETTE.rougeSoft, -- 4323
					0.62 * breathe, -- 4323
					0 -- 4323
				) -- 4323
				drawHairline( -- 4324
					uiInkDraw, -- 4324
					uiArt, -- 4324
					"ep_line_" .. tostring(i), -- 4324
					cx, -- 4324
					box.y + 3, -- 4324
					btnW - 44, -- 4324
					PALETTE.silkLine, -- 4324
					0.48 * breathe, -- 4324
					false, -- 4324
					2 -- 4324
				) -- 4324
				drawBlossomDot( -- 4325
					uiInkDraw, -- 4325
					uiArt, -- 4325
					"ep_dot_" .. tostring(i), -- 4325
					box.x + (portrait and 30 or 22), -- 4325
					cy, -- 4325
					13, -- 4325
					PALETTE.rouge, -- 4325
					0.96, -- 4325
					4 -- 4325
				) -- 4325
			else -- 4325
				drawSilkVeil( -- 4327
					uiDraw, -- 4327
					uiArt, -- 4327
					"ep_idle_" .. tostring(i), -- 4327
					cx, -- 4327
					cy, -- 4327
					btnW, -- 4327
					btnH - 2, -- 4327
					PALETTE.inkWash, -- 4327
					0.58, -- 4327
					0 -- 4327
				) -- 4327
				drawBlossomDot( -- 4328
					uiInkDraw, -- 4328
					uiArt, -- 4328
					"ep_dot_" .. tostring(i), -- 4328
					box.x + (portrait and 30 or 22), -- 4328
					cy, -- 4328
					8, -- 4328
					PALETTE.silkDim, -- 4328
					0.42, -- 4328
					3 -- 4328
				) -- 4328
			end -- 4328
			texts:put( -- 4330
				"sm", -- 4331
				items[i + 1].zh, -- 4332
				cx + 6, -- 4333
				cy, -- 4334
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 4335
				0.5, -- 4336
				0.5, -- 4337
				"Center", -- 4338
				active and 2.6 or 1.6, -- 4339
				active and 1 or 0.88, -- 4340
				0.08 -- 4341
			) -- 4341
			i = i + 1 -- 4317
		end -- 4317
	end -- 4317
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 4345
	if portrait then -- 4345
		texts:put( -- 4347
			"xs", -- 4347
			fitVisualText(footer, w - pfr.marginX * 2, 15), -- 4347
			cx, -- 4347
			pfr.bottomY + 16, -- 4347
			toColor(PALETTE.textDim), -- 4347
			0.5, -- 4347
			0.5, -- 4347
			"Center", -- 4347
			1.2, -- 4347
			0.84, -- 4347
			0.08 -- 4347
		) -- 4347
	else -- 4347
		texts:put( -- 4349
			"xs", -- 4349
			footer, -- 4349
			cx, -- 4349
			38 + frame.safe.bottom * 0.4, -- 4349
			toColor(PALETTE.textDim), -- 4349
			0.5, -- 4349
			0.5, -- 4349
			"Center", -- 4349
			1.2, -- 4349
			0.84, -- 4349
			0.08 -- 4349
		) -- 4349
	end -- 4349
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 4352
	if hit >= 0 or frame.keys.confirm then -- 4352
		local idx = hit >= 0 and hit or self.epilogueSelected -- 4354
		local id = items[idx + 1].id -- 4355
		if id == "history" then -- 4355
			self:emitSound("confirm") -- 4356
			return {type = "openHistory"} -- 4356
		end -- 4356
		if id == "replay" then -- 4356
			self:emitSound("start") -- 4357
			return {type = "replayStory"} -- 4357
		end -- 4357
		self:emitSound("back") -- 4358
		return {type = "backTitle"} -- 4359
	end -- 4359
	return {type = "none"} -- 4361
end -- 4226
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 4368
	if frame.back or frame.rightClick then -- 4368
		self:emitSound("back") -- 4379
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4380
	end -- 4380
	local total = #HISTORY_CARDS -- 4383
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 or frame.swipeRight then -- 4383
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 4385
		self:emitSound("toggle") -- 4386
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 or frame.swipeLeft then -- 4386
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 4388
		self:emitSound("toggle") -- 4389
	end -- 4389
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 4391
	uiDraw:drawRect( -- 4393
		Rect(0, 0, w, h), -- 4393
		Color(7, 9, 15, 206) -- 4393
	) -- 4393
	local cx = w * 0.5 -- 4394
	local portrait = isPortraitCanvas(w, h) -- 4395
	local pfr = computePortraitFrame(w, h, frame.safe) -- 4396
	local touchNavP = frame.mode == "touch" -- 4397
	local navHp = portrait and (touchNavP and 44 or 38) or 34 -- 4398
	local navYp = portrait and pfr.bottomY + 10 or 0 -- 4399
	local pageW = portrait and w - pfr.marginX * 2 or math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 4400
	local pageH = portrait and math.max(360, pfr.topY + 8 - (navYp + navHp + 16)) or math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 4403
	local px = cx - pageW * 0.5 -- 4406
	local py = portrait and navYp + navHp + 16 or (h - pageH) * 0.5 + 14 -- 4407
	local midY = py + pageH * 0.5 -- 4408
	uiArt:tryPlace( -- 4410
		"ink_frame_mask", -- 4410
		"hist_shadow", -- 4410
		cx, -- 4410
		midY - 6, -- 4410
		pageW + 52, -- 4410
		pageH + 46, -- 4410
		{ -- 4410
			color = toColor(PALETTE.voidDark), -- 4411
			opacity = 0.84, -- 4411
			layer = -1 -- 4411
		} -- 4411
	) -- 4411
	if not uiArt:tryPlace( -- 4411
		"ink_song_paper", -- 4413
		"hist_paper", -- 4413
		cx, -- 4413
		midY, -- 4413
		pageW, -- 4413
		pageH, -- 4413
		{opacity = 0.98, layer = 1} -- 4413
	) then -- 4413
		uiDraw:drawRect( -- 4414
			Rect(px, py, pageW, pageH), -- 4414
			toColor(PALETTE.xuanPaper, 248), -- 4414
			1, -- 4414
			toColor(PALETTE.silkDim, 180) -- 4414
		) -- 4414
	end -- 4414
	fillRadialGlow( -- 4416
		uiGlow, -- 4416
		cx, -- 4416
		midY + 40, -- 4416
		260, -- 4416
		140, -- 4416
		Color(236, 224, 202, 16), -- 4416
		Color(236, 224, 202, 0), -- 4416
		14 -- 4416
	) -- 4416
	local inX = px + 42 -- 4419
	local inY = py + 32 -- 4420
	local inW = pageW - 84 -- 4421
	local inH = pageH - 64 -- 4422
	local redSilk = toColor(PALETTE.rouge, 118) -- 4423
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 4424
	uiInkDraw:drawRect( -- 4425
		Rect(inX, inY, inW, inH), -- 4425
		Color(0, 0, 0, 0), -- 4425
		0.95, -- 4425
		redSilk -- 4425
	) -- 4425
	uiInkDraw:drawRect( -- 4426
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 4426
		Color(0, 0, 0, 0), -- 4426
		0.55, -- 4426
		redSilkFaint -- 4426
	) -- 4426
	local headY = inY + inH - 30 -- 4429
	texts:put( -- 4430
		"md", -- 4430
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 4430
		inX + 20, -- 4430
		headY, -- 4430
		toColor(PALETTE.xuanInk), -- 4430
		0, -- 4430
		0.5, -- 4430
		"Left", -- 4430
		2, -- 4430
		0.96, -- 4430
		0 -- 4430
	) -- 4430
	texts:put( -- 4431
		"xs", -- 4431
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 4431
		inX + inW - 20, -- 4431
		headY, -- 4431
		toColor(PALETTE.rouge), -- 4431
		1, -- 4431
		0.5, -- 4431
		"Right", -- 4431
		1.8, -- 4431
		0.88, -- 4431
		0 -- 4431
	) -- 4431
	uiInkDraw:drawSegment( -- 4432
		Vec2(inX + 14, headY - 22), -- 4432
		Vec2(inX + inW - 14, headY - 22), -- 4432
		0.85, -- 4432
		redSilk -- 4432
	) -- 4432
	texts:put( -- 4435
		"xs", -- 4435
		card.subtitle, -- 4435
		inX + 20, -- 4435
		headY - 42, -- 4435
		toColor(PALETTE.xuanInkSub), -- 4435
		0, -- 4435
		0.5, -- 4435
		"Left", -- 4435
		1.4, -- 4435
		0.86, -- 4435
		0 -- 4435
	) -- 4435
	local function wrapZh(src, maxUnits) -- 4438
		local out = {} -- 4439
		local buf = "" -- 4440
		local units = 0 -- 4441
		local ci = 0 -- 4442
		while ci < #src do -- 4442
			local b = __TS__StringCharCodeAt(src, ci) -- 4444
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 4445
			local ch = __TS__StringSlice(src, ci, ci + step) -- 4446
			local u = b < 128 and 0.56 or 1.02 -- 4447
			if units + u > maxUnits and buf ~= "" then -- 4447
				out[#out + 1] = buf -- 4449
				buf = ch -- 4450
				units = u -- 4451
			else -- 4451
				buf = buf .. ch -- 4453
				units = units + u -- 4454
			end -- 4454
			ci = ci + step -- 4456
		end -- 4456
		if buf ~= "" then -- 4456
			out[#out + 1] = buf -- 4459
		end -- 4459
		return out -- 4461
	end -- 4438
	local charsPerLine = portrait and math.max( -- 4464
		14, -- 4465
		math.floor((inW - 44) / 20) -- 4465
	) or math.max( -- 4465
		24, -- 4466
		math.floor((inW - 44) / 20) -- 4466
	) -- 4466
	local cursorY = headY - (portrait and 84 or 76) -- 4467
	local pi = 0 -- 4468
	do -- 4468
		pi = 0 -- 4469
		while pi < #card.paragraphs do -- 4469
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 4470
			local li = 0 -- 4471
			do -- 4471
				li = 0 -- 4472
				while li < #lines do -- 4472
					texts:put( -- 4473
						"sm", -- 4473
						lines[li + 1], -- 4473
						inX + 22, -- 4473
						cursorY, -- 4473
						toColor(PALETTE.xuanInk), -- 4473
						0, -- 4473
						0.5, -- 4473
						"Left", -- 4473
						0.6, -- 4473
						0.94, -- 4473
						0 -- 4473
					) -- 4473
					cursorY = cursorY - (portrait and 28 or 30) -- 4474
					li = li + 1 -- 4472
				end -- 4472
			end -- 4472
			cursorY = cursorY - 12 -- 4476
			pi = pi + 1 -- 4469
		end -- 4469
	end -- 4469
	local footY = inY + 26 -- 4480
	uiInkDraw:drawSegment( -- 4481
		Vec2(inX + 14, footY + 20), -- 4481
		Vec2(inX + inW - 14, footY + 20), -- 4481
		0.6, -- 4481
		redSilkFaint -- 4481
	) -- 4481
	texts:put( -- 4482
		"xs", -- 4482
		card.footnote, -- 4482
		inX + 20, -- 4482
		footY, -- 4482
		toColor(PALETTE.xuanInkSub), -- 4482
		0, -- 4482
		0.5, -- 4482
		"Left", -- 4482
		0.4, -- 4482
		0.84, -- 4482
		0 -- 4482
	) -- 4482
	local touchNav = frame.mode == "touch" -- 4485
	local navH = portrait and navHp or (touchNav and 44 or 34) -- 4486
	local navY = portrait and navYp or math.max(24, py - (navH + 12)) -- 4487
	local navGap = portrait and 10 or 0 -- 4488
	local navW = portrait and math.floor((w - pfr.marginX * 2 - navGap * 2) / 3) or (touchNav and 152 or 132) -- 4489
	local prevBox = portrait and Rect(pfr.marginX, navY, navW, navH) or Rect(cx - navW - 158, navY, navW, navH) -- 4492
	local backBox = portrait and Rect(pfr.marginX + navW + navGap, navY, navW, navH) or Rect(cx - 94, navY, 188, navH) -- 4495
	local nextBox = portrait and Rect(pfr.marginX + (navW + navGap) * 2, navY, navW, navH) or Rect(cx + 158, navY, navW, navH) -- 4498
	local function drawNavBtn(box, tag, label) -- 4502
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 4503
		drawSilkVeil( -- 4504
			uiDraw, -- 4504
			uiArt, -- 4504
			"hist_btn_" .. tag, -- 4504
			box.x + box.width * 0.5, -- 4504
			box.y + box.height * 0.5, -- 4504
			box.width, -- 4504
			box.height, -- 4504
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 4504
			hover and 0.86 or 0.72, -- 4504
			2 -- 4504
		) -- 4504
		texts:put( -- 4505
			"xs", -- 4505
			label, -- 4505
			box.x + box.width * 0.5, -- 4505
			box.y + box.height * 0.5, -- 4505
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 4505
			0.5, -- 4505
			0.5, -- 4505
			"Center", -- 4505
			1.4, -- 4505
			0.94, -- 4505
			0.08 -- 4505
		) -- 4505
		return hover and frame.click -- 4506
	end -- 4502
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 4502
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 4510
		self:emitSound("toggle") -- 4511
	end -- 4511
	if drawNavBtn(nextBox, "next", "下一篇") then -- 4511
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 4514
		self:emitSound("toggle") -- 4515
	end -- 4515
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 4515
		self:emitSound("back") -- 4518
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4519
	end -- 4519
	if frame.keys.confirm then -- 4519
		if self.historyCardIndex + 1 < total then -- 4519
			self.historyCardIndex = self.historyCardIndex + 1 -- 4524
			self:emitSound("toggle") -- 4525
		else -- 4525
			self:emitSound("back") -- 4527
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4528
		end -- 4528
	end -- 4528
	return {type = "none"} -- 4531
end -- 4368
return ____exports -- 4368