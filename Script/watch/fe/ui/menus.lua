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
local ____assets = require("Script.watch.fe.assets") -- 34
local ASSET_SLOTS = ____assets.ASSET_SLOTS -- 34
local ____theme = require("Script.watch.fe.theme") -- 36
local PALETTE = ____theme.PALETTE -- 37
local drawBlossomDot = ____theme.drawBlossomDot -- 39
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 40
local drawHairline = ____theme.drawHairline -- 41
local drawLoneSeal = ____theme.drawLoneSeal -- 42
local drawMistCurve = ____theme.drawMistCurve -- 43
local drawSilkKeycap = ____theme.drawSilkKeycap -- 44
local drawSilkRibbon = ____theme.drawSilkRibbon -- 45
local drawSilkVeil = ____theme.drawSilkVeil -- 46
local fillHGradRect = ____theme.fillHGradRect -- 47
local fillRadialGlow = ____theme.fillRadialGlow -- 48
local fillVGradRect = ____theme.fillVGradRect -- 49
local themeOf = ____theme.themeOf -- 50
local toColor = ____theme.toColor -- 51
local visualTextWidth = ____theme.visualTextWidth -- 52
local TITLE_ITEMS = { -- 97
	{id = "start", zh = "开始游戏"}, -- 98
	{id = "chapters", zh = "选择章节"}, -- 99
	{id = "controls", zh = "新手教程"}, -- 100
	{id = "saves", zh = "读取存档"}, -- 101
	{id = "settings", zh = "游戏设置"}, -- 102
	{id = "quit", zh = "退出游戏"} -- 103
} -- 103
local CHAPTER_BLUEPRINTS = { -- 154
	{ -- 156
		key = "city_night", -- 157
		zoneIdx = 0, -- 157
		track = "common", -- 157
		col = 0, -- 157
		visualMode = "2d", -- 157
		actCodeOverride = "序章", -- 158
		titleOverride = "序章 · 周宅夜起", -- 159
		shortNameOverride = "周宅夜起", -- 160
		lineTagOverride = "共通", -- 161
		volumeTagOverride = "共通篇 · 孤城夜行", -- 161
		whisperOverride = "周戍交付宁村所铜腰牌与家书，推门步入火光映照的青石院。", -- 162
		ruleHint = "无缝长卷起点：从屋内交托一镜走穿西市、官仓直抵北城门，血量全程继承。", -- 163
		previewSlotOverride = "bgFar_prologue" -- 164
	}, -- 164
	{ -- 166
		key = "city_night", -- 167
		zoneIdx = 1, -- 167
		track = "common", -- 167
		col = 2, -- 167
		visualMode = "2d", -- 167
		actCodeOverride = "城中·一", -- 168
		titleOverride = "城中 · 西市街市", -- 169
		shortNameOverride = "西市街市", -- 170
		lineTagOverride = "共通", -- 171
		volumeTagOverride = "共通篇 · 孤城夜行", -- 171
		whisperOverride = "酒旗与干货布招在夜风里翻飞，兄妹借摊架穿出西市。", -- 172
		ruleHint = "无缝长卷中段：清开商铺街流寇后直通牌楼过道与官仓，无切房黑屏。", -- 173
		previewSlotOverride = "bgFar_crossroad_drygoods" -- 174
	}, -- 174
	{ -- 176
		key = "city_night", -- 177
		zoneIdx = 2, -- 177
		track = "common", -- 177
		col = 4, -- 177
		visualMode = "2d", -- 177
		actCodeOverride = "城中·二", -- 178
		titleOverride = "城中 · 牌楼官仓", -- 179
		shortNameOverride = "牌楼官仓", -- 180
		lineTagOverride = "共通", -- 181
		volumeTagOverride = "共通篇 · 孤城夜行", -- 181
		whisperOverride = "断门闩、推红布粮车护住小满，穿过官仓直抵北城门下。", -- 182
		ruleHint = "无缝长卷后段：推车破门后无缝步入北城门广场，保持满血可进双人线。", -- 183
		previewSlotOverride = "bgFar_granary" -- 184
	}, -- 184
	{ -- 186
		key = "city_night", -- 187
		zoneIdx = 3, -- 187
		track = "common", -- 187
		col = 6, -- 187
		visualMode = "2d", -- 187
		isHub = true, -- 187
		actCodeOverride = "分叉枢纽", -- 188
		titleOverride = "城门 · 四十五秒", -- 189
		shortNameOverride = "北城门", -- 190
		lineTagOverride = "分叉枢纽", -- 191
		volumeTagOverride = "共通终章 · 血量分叉枢纽", -- 191
		whisperOverride = "摇起绞盘、死守四十五秒；城门升起之时，生死去路由此分岔。", -- 192
		ruleHint = "分叉判定：守满 45 秒结束时满血(≥80%)入双人 2D 线，受伤(<80%)入小满 3D 线。", -- 193
		previewSlotOverride = "bgFar_gate" -- 194
	}, -- 194
	{ -- 197
		key = "north_road", -- 198
		zoneIdx = 0, -- 198
		track = "soldier", -- 198
		col = 0, -- 198
		visualMode = "2d", -- 198
		actCodeOverride = "双人·一", -- 199
		titleOverride = "北道 · 城外入山", -- 200
		shortNameOverride = "城外北道", -- 201
		lineTagOverride = "双人线", -- 202
		volumeTagOverride = "双人同行线 · 北山长道", -- 202
		whisperOverride = "回身牵起小满的手出北门，踏上山阶即背起她边护边退。", -- 203
		ruleHint = "分支条件：城门满血(≥80%)牵手出城，一镜走穿城外山阶、风灯棚与破晓绝壁。", -- 204
		previewSlotOverride = "bgFar_outside" -- 205
	}, -- 205
	{ -- 207
		key = "north_road", -- 208
		zoneIdx = 1, -- 208
		track = "soldier", -- 208
		col = 2, -- 208
		visualMode = "2d", -- 208
		actCodeOverride = "双人·二", -- 209
		titleOverride = "北道 · 山腰风灯棚", -- 210
		shortNameOverride = "山腰风灯棚", -- 211
		lineTagOverride = "双人线", -- 212
		volumeTagOverride = "双人同行线 · 北山长道", -- 212
		whisperOverride = "暂歇风灯棚下，与小满言明去处并在工台改制护身火铳。", -- 213
		ruleHint = "分支条件：山腰歇脚互动对话后可在工台改制长铳，章节直达已预置材料。", -- 214
		previewSlotOverride = "slide_m02_lantern_gun" -- 215
	}, -- 215
	{ -- 217
		key = "north_road", -- 218
		zoneIdx = 2, -- 218
		track = "soldier", -- 218
		col = 4, -- 218
		visualMode = "2d", -- 218
		actCodeOverride = "双人·三", -- 219
		titleOverride = "北道 · 破晓绝壁", -- 220
		shortNameOverride = "破晓绝壁", -- 221
		lineTagOverride = "双人线", -- 222
		volumeTagOverride = "双人同行线 · 北山长道", -- 222
		whisperOverride = "东天渐白、北塔西窗灯火近在眼前，闯过最后一程山道。", -- 223
		ruleHint = "分支条件：城门满血(≥80%)开启，闯过破晓绝壁即可抵达「北塔·团圆」。", -- 224
		previewSlotOverride = "bgFar_escort_ridge" -- 225
	}, -- 225
	{ -- 227
		key = "tower", -- 228
		track = "soldier", -- 228
		col = 6, -- 228
		visualMode = "2d", -- 228
		route = "soldier", -- 228
		isEnding = true, -- 228
		titleOverride = "终章 · 北塔团圆", -- 229
		shortNameOverride = "北塔·团圆", -- 230
		lineTagOverride = "双人终章", -- 231
		volumeTagOverride = "双人同行线 · 终章", -- 232
		whisperOverride = "兄妹并肩跨过塔门，两行姓名同落登记簿。", -- 233
		ruleHint = "双人线结局（2D 像素）：正式局由此线抵达北塔，即记入「团圆」通关档案。", -- 234
		previewSlotOverride = "slide_tower_room_m03_warm" -- 235
	}, -- 235
	{ -- 238
		key = "outside", -- 239
		track = "child", -- 239
		col = 0, -- 239
		visualMode = "3d", -- 239
		lineTagOverride = "小满线", -- 240
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 240
		ruleHint = "分支条件：城门守点结束血量 < 80%（默认掉血即入），视角切换为真 3D。" -- 241
	}, -- 241
	{ -- 243
		key = "village", -- 244
		track = "child", -- 244
		col = 2, -- 244
		visualMode = "3d", -- 244
		lineTagOverride = "小满线", -- 245
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 245
		ruleHint = "分支条件：城门受伤(<80%)进入小满 3D 独行线，掷瓶引响潜过夜村。" -- 246
	}, -- 246
	{ -- 248
		key = "forest", -- 249
		track = "child", -- 249
		col = 4, -- 249
		visualMode = "3d", -- 249
		lineTagOverride = "小满线", -- 250
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 250
		ruleHint = "分支条件：城门受伤(<80%)进入小满 3D 独行线，伏草听风避犬前行。" -- 251
	}, -- 251
	{ -- 253
		key = "tower", -- 254
		track = "child", -- 254
		col = 6, -- 254
		visualMode = "3d", -- 254
		route = "child", -- 254
		isEnding = true, -- 254
		titleOverride = "终章 · 北塔留灯", -- 255
		shortNameOverride = "北塔·留灯", -- 256
		lineTagOverride = "小满终章", -- 257
		volumeTagOverride = "小满独行线 · 终章", -- 258
		whisperOverride = "孤身叩响北塔门，西窗留一盏向西的灯。", -- 259
		ruleHint = "小满线结局（真 3D）：正式局由此线抵达北塔，即记入「留灯」通关档案。", -- 260
		previewSlotOverride = "slide_tower_room_f03_lit" -- 261
	}, -- 261
	{ -- 264
		key = "museum", -- 265
		track = "extra", -- 265
		col = 7, -- 265
		visualMode = "2d", -- 265
		isMuseum = true, -- 265
		titleOverride = "番外 · 博物馆西厅", -- 266
		shortNameOverride = "博物馆", -- 267
		lineTagOverride = "双通关番外", -- 268
		volumeTagOverride = "双结局汇流 · 番外", -- 269
		whisperOverride = "玻璃柜静立晨光之中，那枚宁村所铜腰牌仍在等待回响。", -- 270
		previewSlotOverride = "bgFar_museum" -- 271
	} -- 271
} -- 271
local CHAPTERS = (function() -- 275
	local out = {} -- 276
	local i = 0 -- 277
	do -- 277
		i = 0 -- 278
		while i < #CHAPTER_BLUEPRINTS do -- 278
			local bp = CHAPTER_BLUEPRINTS[i + 1] -- 279
			local idx = roomIndexByKey(bp.key) -- 280
			if idx >= 0 and ROOMS[idx + 1] ~= nil then -- 280
				out[#out + 1] = { -- 282
					room = ROOMS[idx + 1], -- 283
					roomIndex = idx, -- 284
					zoneIdx = bp.zoneIdx, -- 285
					track = bp.track, -- 286
					col = bp.col, -- 287
					route = bp.route, -- 288
					visualMode = bp.visualMode, -- 289
					isHub = bp.isHub, -- 290
					isEnding = bp.isEnding, -- 291
					isMuseum = bp.isMuseum, -- 292
					actCodeOverride = bp.actCodeOverride, -- 293
					titleOverride = bp.titleOverride, -- 294
					shortNameOverride = bp.shortNameOverride, -- 295
					lineTagOverride = bp.lineTagOverride, -- 296
					volumeTagOverride = bp.volumeTagOverride, -- 297
					whisperOverride = bp.whisperOverride, -- 298
					ruleHint = bp.ruleHint, -- 299
					previewSlotOverride = bp.previewSlotOverride -- 300
				} -- 300
			end -- 300
			i = i + 1 -- 278
		end -- 278
	end -- 278
	return out -- 304
end)() -- 275
local COMMON_START = 0 -- 307
local GATE_CHAPTER_IDX = __TS__ArrayFindIndex( -- 308
	CHAPTERS, -- 308
	function(____, c) return c.isHub == true end -- 308
) -- 308
local SOLDIER_START = __TS__ArrayFindIndex( -- 309
	CHAPTERS, -- 309
	function(____, c) return c.track == "soldier" end -- 309
) -- 309
local SOLDIER_END_IDX = __TS__ArrayFindIndex( -- 310
	CHAPTERS, -- 310
	function(____, c) return c.track == "soldier" and c.isEnding == true end -- 310
) -- 310
local CHILD_START = __TS__ArrayFindIndex( -- 311
	CHAPTERS, -- 311
	function(____, c) return c.track == "child" end -- 311
) -- 311
local CHILD_END_IDX = __TS__ArrayFindIndex( -- 312
	CHAPTERS, -- 312
	function(____, c) return c.track == "child" and c.isEnding == true end -- 312
) -- 312
local MUSEUM_CHAPTER_IDX = __TS__ArrayFindIndex( -- 313
	CHAPTERS, -- 313
	function(____, c) return c.isMuseum == true end -- 313
) -- 313
local PAUSE_ITEMS = { -- 316
	{id = "resume", zh = "继续游戏"}, -- 317
	{id = "retry", zh = "重试检查点"}, -- 318
	{id = "controls", zh = "新手教程"}, -- 319
	{id = "assist", zh = "游戏辅助：开"}, -- 320
	{id = "fullscreen", zh = "显示：窗口"}, -- 321
	{id = "chapters", zh = "选择章节"}, -- 322
	{id = "title", zh = "返回标题"}, -- 323
	{id = "quit", zh = "退出游戏"}, -- 324
	{id = "settings", zh = "操控设置"}, -- 325
	{id = "ledger", zh = "行军札记"}, -- 326
	{id = "saves", zh = "存取档案"} -- 327
} -- 327
local VERTICAL_TITLE = {"向", "西", "守", "望"} -- 330
local EPIGRAPH_RIGHT = { -- 331
	"城", -- 331
	"破", -- 331
	"那", -- 331
	"天", -- 331
	"", -- 331
	"他", -- 331
	"留", -- 331
	"下", -- 331
	"断", -- 331
	"后" -- 331
} -- 331
local EPIGRAPH_LEFT = { -- 332
	"她", -- 332
	"独", -- 332
	"自", -- 332
	"走", -- 332
	"向", -- 332
	"北", -- 332
	"塔" -- 332
} -- 332
local function hitIndex(boxes, pointer, inside) -- 362
	if not inside then -- 362
		return -1 -- 364
	end -- 364
	return __TS__ArrayFindIndex( -- 366
		boxes, -- 366
		function(____, box) return box:containsPoint(pointer) end -- 366
	) -- 366
end -- 362
local function computeChapterLayout(w, h, safe) -- 397
	local extraH = math.max(0, h - 720) -- 398
	local marginX = math.max( -- 399
		80, -- 399
		48 + math.max(safe.left, safe.right) -- 399
	) -- 399
	local usableW = math.max(640, w - marginX * 2) -- 400
	local headerW = math.min( -- 401
		174, -- 401
		math.max(142, usableW * 0.16) -- 401
	) -- 401
	local extraColW = math.min( -- 402
		112, -- 402
		math.max(84, usableW * 0.1) -- 402
	) -- 402
	local headerX = marginX -- 403
	local spineX = headerX + headerW + 14 -- 404
	local trackX0 = spineX + 46 -- 405
	local trackX1 = w - marginX - extraColW - 14 -- 406
	local stepX = (trackX1 - trackX0) / 6 -- 407
	local museumX = w - marginX - extraColW * 0.36 -- 408
	local joinX = trackX1 + (museumX - trackX1) * 0.48 -- 409
	local mapShiftY = extraH * 0.26 + safe.bottom * 0.35 -- 411
	local row2Y = 132 + mapShiftY -- 412
	local row1Y = 216 + mapShiftY -- 413
	local row0Y = 302 + mapShiftY -- 414
	local conduitY = 260 + mapShiftY -- 415
	local museumY = (row1Y + row2Y) * 0.5 -- 416
	local veilY = row2Y - 46 -- 417
	local veilH = row0Y + 46 - veilY -- 418
	local winX = marginX -- 420
	local winY = math.max(veilY + veilH + 16, 362 + extraH * 0.45) -- 421
	local topHeadY = h - 54 - safe.top * 0.35 -- 422
	local maxWinH = math.max(196, topHeadY - 42 - winY) -- 423
	local winH = math.min(248, maxWinH) -- 424
	local winW = math.min( -- 425
		462, -- 425
		math.max(336, usableW * 0.415) -- 425
	) -- 425
	local stations = {} -- 427
	local i = 0 -- 428
	do -- 428
		i = 0 -- 429
		while i < #CHAPTERS do -- 429
			local entry = CHAPTERS[i + 1] -- 430
			local sx = trackX0 -- 431
			local sy = row0Y -- 432
			local hitW = math.min(118, stepX * 0.9) -- 433
			local hitH = 62 -- 434
			if entry.track == "common" then -- 434
				sx = trackX0 + entry.col * stepX -- 436
				sy = row0Y -- 437
				hitW = math.min(148, stepX * 1.35) -- 438
			elseif entry.track == "soldier" then -- 438
				sx = trackX0 + entry.col * stepX -- 440
				sy = row1Y -- 441
				hitW = math.min(148, stepX * 1.35) -- 442
			elseif entry.track == "child" then -- 442
				sx = trackX0 + entry.col * stepX -- 444
				sy = row2Y -- 445
				hitW = math.min(148, stepX * 1.35) -- 446
			else -- 446
				sx = museumX -- 448
				sy = museumY -- 449
				hitW = math.max(76, extraColW * 0.86) -- 450
				hitH = 74 -- 451
			end -- 451
			if entry.track ~= "extra" and entry.col == 6 then -- 451
				hitW = math.min( -- 454
					hitW, -- 454
					math.max(36, (joinX - 3 - sx) * 2) -- 454
				) -- 454
			elseif entry.track == "extra" then -- 454
				hitW = math.min( -- 456
					hitW, -- 456
					math.max(36, (sx - (joinX + 3)) * 2) -- 456
				) -- 456
			end -- 456
			stations[#stations + 1] = { -- 458
				x = sx, -- 459
				y = sy, -- 460
				box = Rect(sx - hitW * 0.5, sy - hitH * 0.5, hitW, hitH) -- 461
			} -- 461
			i = i + 1 -- 429
		end -- 429
	end -- 429
	return { -- 465
		marginX = marginX, -- 466
		headerX = headerX, -- 467
		headerW = headerW, -- 468
		spineX = spineX, -- 469
		trackX0 = trackX0, -- 470
		trackX1 = trackX1, -- 471
		stepX = stepX, -- 472
		rowY = {row0Y, row1Y, row2Y}, -- 473
		conduitY = conduitY, -- 474
		joinX = joinX, -- 475
		museumX = museumX, -- 476
		museumY = museumY, -- 477
		veilY = veilY, -- 478
		veilH = veilH, -- 479
		winX = winX, -- 480
		winY = winY, -- 481
		winW = winW, -- 482
		winH = winH, -- 483
		stations = stations -- 484
	} -- 484
end -- 397
--- 竖屏全屏画布门槛（与 platform_mobile.computeAdaptiveViewport 的 portraitUi 门槛一致）。
local function isPortraitCanvas(w, h) -- 489
	return h >= w * 1.35 -- 490
end -- 489
--- 按视觉宽度裁剪单行文本（超宽补「…」），竖屏窄画布下替代整行溢出。
local function fitVisualText(text, maxWidth, fontSize) -- 494
	if visualTextWidth(text, fontSize) <= maxWidth then -- 494
		return text -- 496
	end -- 496
	local ellipse = "…" -- 498
	local out = "" -- 499
	local i = 0 -- 500
	while i < #text do -- 500
		local b = __TS__StringCharCodeAt(text, i) -- 502
		local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 503
		local next = out .. __TS__StringSlice(text, i, i + step) -- 504
		if visualTextWidth(next .. ellipse, fontSize) > maxWidth then -- 504
			break -- 506
		end -- 506
		out = next -- 508
		i = i + step -- 509
	end -- 509
	return out .. ellipse -- 511
end -- 494
--- 竖屏底部预留：触摸 overlay（方向键/确认/返回 + 提示条）绘制在菜单之上，
-- 其纵向占用约 168dp ≈ 252 设计单位，正文与页脚一律不占用此区。
local PORTRAIT_BOTTOM_RESERVE = 268 -- 518
local function computePortraitFrame(w, h, safe) -- 530
	local marginX = math.max( -- 531
		18, -- 531
		math.min( -- 531
			44, -- 531
			10 + math.max(safe.left, safe.right) -- 531
		) -- 531
	) -- 531
	local topY = h - math.max(10, safe.top * 0.55) - 26 -- 532
	local bottomY = PORTRAIT_BOTTOM_RESERVE + math.max(0, safe.bottom * 0.4) -- 533
	return { -- 534
		marginX = marginX, -- 535
		centerX = w * 0.5, -- 536
		contentW = w - marginX * 2, -- 537
		topY = topY, -- 538
		bottomY = bottomY -- 539
	} -- 539
end -- 530
local function computeChapterPortraitLayout(w, h, safe) -- 566
	local fr = computePortraitFrame(w, h, safe) -- 567
	local m = fr.marginX -- 568
	local headerY = fr.topY -- 569
	local winMaxW = w - m * 2 -- 570
	local winTop = headerY - 34 -- 571
	local winHMax = math.floor(winMaxW * 9 / 16 + 0.5) -- 572
	local actionH = math.max( -- 573
		96, -- 573
		math.min( -- 573
			128, -- 573
			math.floor(h * 0.1 + 0.5) -- 573
		) -- 573
	) -- 573
	local listBottomFixed = fr.bottomY + actionH + 6 -- 574
	local winH = winHMax -- 576
	local listTop = 0 -- 577
	local space = 0 -- 578
	local rowH = 0 -- 579
	local guard = 0 -- 580
	while guard < 14 do -- 580
		local winY = winTop - winH -- 582
		local infoTitleY = winY - 26 -- 583
		local infoVolY = infoTitleY - 26 -- 584
		local infoWhisperY = infoVolY - 24 -- 585
		local infoRuleY = infoWhisperY - 24 -- 586
		listTop = infoRuleY - 42 -- 587
		space = math.max(60, listTop - listBottomFixed) -- 588
		rowH = math.floor(space / 9) -- 589
		if rowH >= 40 or winH <= 150 then -- 589
			break -- 591
		end -- 591
		winH = math.max(150, winH - 16) -- 593
		guard = guard + 1 -- 594
	end -- 594
	local winW = math.min( -- 596
		winMaxW, -- 596
		math.floor(winH * 16 / 9 + 0.5) -- 596
	) -- 596
	local winX = m + math.floor((winMaxW - winW) * 0.5 + 0.5) -- 597
	local winY = winTop - winH -- 598
	local infoTitleY = winY - 26 -- 599
	local infoVolY = infoTitleY - 26 -- 600
	local infoWhisperY = infoVolY - 24 -- 601
	local infoRuleY = infoWhisperY - 24 -- 602
	rowH = math.max( -- 603
		20, -- 603
		math.min(58, rowH) -- 603
	) -- 603
	local rowsSlack = math.max(0, space - rowH * 9) -- 604
	local top = listTop - math.floor(rowsSlack * 0.5) -- 605
	local rows = { -- 606
		top - rowH * 0.5, -- 607
		top - rowH * 1.5, -- 608
		top - rowH * 2.5, -- 609
		top - rowH * 3.5, -- 610
		top - rowH * 4.5, -- 611
		top - rowH * 5.5, -- 612
		top - rowH * 6.5, -- 613
		top - rowH * 7.5, -- 614
		top - rowH * 8.5 -- 615
	} -- 615
	local halfW = winMaxW * 0.5 -- 617
	local stations = {} -- 618
	local i = 0 -- 619
	do -- 619
		i = 0 -- 620
		while i < #CHAPTERS do -- 620
			local entry = CHAPTERS[i + 1] -- 621
			local rowIdx = 0 -- 622
			local boxX = m -- 623
			local boxW = winMaxW -- 624
			if entry.track == "soldier" then -- 624
				rowIdx = 4 + math.min( -- 626
					3, -- 626
					math.floor(entry.col / 2) -- 626
				) -- 626
				boxX = m -- 627
				boxW = halfW -- 628
			elseif entry.track == "child" then -- 628
				rowIdx = 4 + math.min( -- 630
					3, -- 630
					math.floor(entry.col / 2) -- 630
				) -- 630
				boxX = m + halfW -- 631
				boxW = halfW -- 632
			elseif entry.track == "extra" then -- 632
				rowIdx = 8 -- 634
			else -- 634
				rowIdx = math.min( -- 636
					3, -- 636
					math.floor(entry.col / 2) -- 636
				) -- 636
			end -- 636
			local cy = rows[rowIdx + 1] -- 638
			stations[#stations + 1] = { -- 639
				x = boxX + 26, -- 640
				y = cy, -- 641
				box = Rect(boxX, cy - rowH * 0.5, boxW, rowH) -- 642
			} -- 642
			i = i + 1 -- 620
		end -- 620
	end -- 620
	return { -- 645
		marginX = m, -- 646
		headerY = headerY, -- 647
		winX = winX, -- 648
		winY = winY, -- 649
		winW = winW, -- 650
		winH = winH, -- 651
		infoTitleY = infoTitleY, -- 652
		infoVolY = infoVolY, -- 653
		infoWhisperY = infoWhisperY, -- 654
		infoRuleY = infoRuleY, -- 655
		listTop = top, -- 656
		listBottom = listBottomFixed, -- 657
		rowH = rowH, -- 658
		rowY = rows, -- 659
		halfW = halfW, -- 660
		actionY = fr.bottomY + 6, -- 661
		actionH = actionH, -- 662
		stations = stations -- 663
	} -- 663
end -- 566
local function drawDiamond(draw, cx, cy, r, fill, borderW, borderCol) -- 667
	if borderW == nil then -- 667
		borderW = 0 -- 673
	end -- 673
	local pts = { -- 676
		Vec2(cx, cy + r), -- 677
		Vec2(cx + r, cy), -- 678
		Vec2(cx, cy - r), -- 679
		Vec2(cx - r, cy) -- 680
	} -- 680
	if borderW > 0 and borderCol ~= nil then -- 680
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 683
	else -- 683
		draw:drawPolygon(pts, fill) -- 685
	end -- 685
end -- 667
local function drawDashedSegment(draw, x0, y0, x1, y1, width, color, dash, gap) -- 689
	if dash == nil then -- 689
		dash = 6 -- 697
	end -- 697
	if gap == nil then -- 697
		gap = 5 -- 698
	end -- 698
	local dx = x1 - x0 -- 700
	local dy = y1 - y0 -- 701
	local len = math.sqrt(dx * dx + dy * dy) -- 702
	if len < 1 then -- 702
		return -- 704
	end -- 704
	local ux = dx / len -- 706
	local uy = dy / len -- 707
	local d = 0 -- 708
	while d < len do -- 708
		local ____end = math.min(len, d + dash) -- 710
		draw:drawSegment( -- 711
			Vec2(x0 + ux * d, y0 + uy * d), -- 712
			Vec2(x0 + ux * ____end, y0 + uy * ____end), -- 713
			width, -- 714
			color -- 715
		) -- 715
		d = d + (dash + gap) -- 717
	end -- 717
end -- 689
local function drawChevron(draw, cx, cy, size, dirX, dirY, width, color) -- 721
	local px = -dirY -- 732
	local py = dirX -- 733
	local tip = Vec2(cx + dirX * size * 0.55, cy + dirY * size * 0.55) -- 734
	local wingA = Vec2(cx - dirX * size * 0.45 + px * size * 0.55, cy - dirY * size * 0.45 + py * size * 0.55) -- 735
	local wingB = Vec2(cx - dirX * size * 0.45 - px * size * 0.55, cy - dirY * size * 0.45 - py * size * 0.55) -- 736
	draw:drawSegment(wingA, tip, width, color) -- 737
	draw:drawSegment(wingB, tip, width, color) -- 738
end -- 721
local function nearestOnTrack(track, col) -- 741
	local best = -1 -- 742
	local bestDist = 999 -- 743
	local i = 0 -- 744
	do -- 744
		i = 0 -- 745
		while i < #CHAPTERS do -- 745
			do -- 745
				local c = CHAPTERS[i + 1] -- 746
				if c.track ~= track then -- 746
					goto __continue48 -- 748
				end -- 748
				local dist = math.abs(c.col - col) -- 750
				if dist < bestDist then -- 750
					bestDist = dist -- 752
					best = i -- 753
				end -- 753
			end -- 753
			::__continue48:: -- 753
			i = i + 1 -- 745
		end -- 745
	end -- 745
	return best -- 756
end -- 741
____exports.MenuRenderer = __TS__Class() -- 759
local MenuRenderer = ____exports.MenuRenderer -- 759
MenuRenderer.name = "MenuRenderer" -- 759
function MenuRenderer.prototype.____constructor(self) -- 759
	self.selected = 0 -- 760
	self.chapterSelected = 0 -- 761
	self.gatePreviewPreset = "full" -- 763
	self.pauseSelected = 0 -- 764
	self.settingsSelected = 0 -- 765
	self.saveSelected = 0 -- 766
	self.saveActionSelected = 0 -- 767
	self.epilogueSelected = 0 -- 768
	self.epilogueEnding = "lamp" -- 769
	self.epilogueBothCleared = false -- 770
	self.historyCardIndex = 0 -- 771
	self.historyFromEpilogue = false -- 772
	self.touchPressActive = false -- 773
	self.touchStartX = 0 -- 774
	self.touchStartY = 0 -- 775
	self.touchMovedDist = 0 -- 776
	self.hasSession = false -- 778
	self.sessionLabel = "" -- 780
	self.sessionRoomKey = "" -- 782
	self.sessionRoute = "" -- 783
	self.archiveChildCleared = false -- 785
	self.archiveSoldierCleared = false -- 786
	self.archiveMuseumSeen = false -- 787
	self.saveSlots = {} -- 789
	self.tutorialBook = __TS__New(TutorialBookRenderer) -- 816
	self.controlsTab = "kbm" -- 818
	self.chaptersFromPause = false -- 838
	self.lastEndingSelected = SOLDIER_END_IDX >= 0 and SOLDIER_END_IDX or 0 -- 839
	self.chapterMuseumConfirm = false -- 840
	self.chapterMuseumConfirmSel = 1 -- 841
	self.pauseShowControls = false -- 842
	self.pauseShowSettings = false -- 843
	self.pauseShowSaves = false -- 844
	self.unsavedExitSel = 1 -- 846
	self.titleConfirmNewGame = false -- 847
	self.titleConfirmSel = 1 -- 848
	self.titleTutorialPrompt = false -- 849
	self.titleTutorialSel = 0 -- 850
	self.saveConfirmKind = "" -- 851
	self.saveConfirmSlot = 1 -- 852
	self.saveConfirmSel = 1 -- 853
	self.controlsTabManual = false -- 854
	self.queuedKeys = {} -- 855
	self.queuedBack = false -- 856
	self.queuedSkip = false -- 857
	self.queuedPrevTab = false -- 858
	self.queuedNextTab = false -- 859
	self.splashTime = 0 -- 860
	self.splashGuardT = 0 -- 861
	self.time = 0 -- 862
end -- 759
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 791
	self.sessionRoomKey = roomKey -- 792
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 793
end -- 791
function MenuRenderer.prototype.setArchiveState(self, archive) -- 796
	self.archiveChildCleared = archive.childCleared == true -- 797
	self.archiveSoldierCleared = archive.soldierCleared == true -- 798
	self.archiveMuseumSeen = archive.museumSeen == true -- 799
end -- 796
function MenuRenderer.prototype.getChapterCount(self) -- 802
	return #CHAPTERS -- 803
end -- 802
function MenuRenderer.prototype.getChapterStationBox(self, index, w, h, safe) -- 806
	if safe == nil then -- 806
		safe = ZERO_SAFE_INSETS -- 806
	end -- 806
	if index < 0 or index >= #CHAPTERS then -- 806
		return nil -- 808
	end -- 808
	if isPortraitCanvas(w, h) then -- 808
		local ____opt_0 = computeChapterPortraitLayout(w, h, safe).stations[index + 1] -- 808
		return ____opt_0 and ____opt_0.box -- 811
	end -- 811
	local ____opt_2 = computeChapterLayout(w, h, safe).stations[index + 1] -- 811
	return ____opt_2 and ____opt_2.box -- 813
end -- 806
function MenuRenderer.prototype.emitSound(self, kind) -- 832
	if self.onUiSound ~= nil then -- 832
		self:onUiSound(kind) -- 834
	end -- 834
end -- 832
function MenuRenderer.prototype.resetSplash(self) -- 864
	self.splashTime = 0 -- 865
	self.splashGuardT = 0 -- 866
	self.queuedSkip = false -- 867
	self:resetInput() -- 868
end -- 864
function MenuRenderer.prototype.focusQuit(self, screen) -- 872
	if screen == "title" then -- 872
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 874
			TITLE_ITEMS, -- 876
			function(____, it) return it.id ~= "quit" end -- 876
		) -- 876
		local items = self.hasSession and ({ -- 877
			{id = "continue", zh = "继续游戏"}, -- 878
			table.unpack(baseItems) -- 878
		}) or baseItems -- 878
		local qIdx = __TS__ArrayFindIndex( -- 880
			items, -- 880
			function(____, it) return it.id == "quit" end -- 880
		) -- 880
		if qIdx >= 0 then -- 880
			self.selected = qIdx -- 882
		end -- 882
		self.titleConfirmNewGame = false -- 884
	elseif screen == "play" then -- 884
		self.unsavedExit = nil -- 886
		self.pauseShowControls = false -- 887
		self.pauseShowSettings = false -- 888
		self.pauseShowSaves = false -- 889
		self.saveConfirmKind = "" -- 890
		local allowFs = canToggleFullscreen() -- 891
		local allowQuit = canQuitApp() -- 892
		local pauseItems = __TS__ArrayFilter( -- 893
			PAUSE_ITEMS, -- 893
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 893
		) -- 893
		local qIdx = __TS__ArrayFindIndex( -- 898
			pauseItems, -- 898
			function(____, item) return item.id == "quit" end -- 898
		) -- 898
		if qIdx >= 0 then -- 898
			self.pauseSelected = qIdx -- 900
		end -- 900
	end -- 900
	self:resetInput() -- 903
end -- 872
function MenuRenderer.prototype.isShowingPauseControls(self) -- 906
	return self.pauseShowControls -- 907
end -- 906
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 910
	return self.pauseShowSettings -- 911
end -- 910
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 914
	return self.pauseShowSaves -- 915
end -- 914
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 918
	return self.titleConfirmNewGame -- 919
end -- 918
function MenuRenderer.prototype.isShowingTitleTutorialPrompt(self) -- 922
	return self.titleTutorialPrompt -- 923
end -- 922
function MenuRenderer.prototype.isShowingChapterMuseumConfirm(self) -- 926
	return self.chapterMuseumConfirm -- 927
end -- 926
function MenuRenderer.prototype.refreshSaveSlots(self) -- 930
	self.saveSlots = listSaveSlots() -- 931
	local auto = self.saveSlots[1] -- 932
	self.hasSession = auto.exists -- 933
	self.sessionRoute = auto.exists and auto.route or "" -- 934
	self:setSessionRoomKey(auto.exists and auto.roomKey or "") -- 935
end -- 930
function MenuRenderer.prototype.openSaves(self, fromPause) -- 938
	if fromPause == nil then -- 938
		fromPause = false -- 938
	end -- 938
	self:refreshSaveSlots() -- 939
	self.saveSelected = fromPause and 1 or 0 -- 940
	self.saveActionSelected = 0 -- 941
	self.saveConfirmKind = "" -- 942
	self.saveConfirmSel = 1 -- 943
	self.pauseShowControls = false -- 944
	self.pauseShowSettings = false -- 945
	self.pauseShowSaves = fromPause -- 946
	self:resetInput() -- 947
end -- 938
function MenuRenderer.prototype.openSettings(self) -- 950
	self.settingsSelected = 0 -- 951
	self.titleConfirmNewGame = false -- 952
	self:resetInput() -- 953
end -- 950
function MenuRenderer.prototype.openPauseSettings(self) -- 956
	self.pauseShowControls = false -- 957
	self.pauseShowSaves = false -- 958
	self.pauseShowSettings = true -- 959
	self.settingsSelected = 0 -- 960
	self:resetInput() -- 961
end -- 956
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 964
	return self.chaptersFromPause -- 965
end -- 964
function MenuRenderer.prototype.openChapters(self, roomIndex, route, zoneIdx) -- 968
	if route == nil then -- 968
		route = "" -- 968
	end -- 968
	self.unsavedExit = nil -- 969
	self.chaptersFromPause = roomIndex ~= nil -- 970
	self.chapterMuseumConfirm = false -- 971
	self.chapterMuseumConfirmSel = 1 -- 972
	local targetKey = roomIndex ~= nil and ROOMS[roomIndex + 1] ~= nil and ROOMS[roomIndex + 1].key or "" -- 973
	local desiredRoute = route ~= "" and route or (targetKey == "tower" and "child" or "") -- 974
	local found = __TS__ArrayFindIndex( -- 977
		CHAPTERS, -- 977
		function(____, chapter) return chapter.roomIndex == roomIndex and (zoneIdx == nil or chapter.zoneIdx == nil or chapter.zoneIdx == zoneIdx) and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 977
	) -- 977
	if found < 0 and roomIndex ~= nil then -- 977
		found = __TS__ArrayFindIndex( -- 981
			CHAPTERS, -- 981
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 981
		) -- 981
	end -- 981
	self.chapterSelected = math.max(0, found) -- 984
	local ____opt_4 = CHAPTERS[self.chapterSelected + 1] -- 984
	if ____opt_4 and ____opt_4.isEnding then -- 984
		self.lastEndingSelected = self.chapterSelected -- 986
	end -- 986
	self.pauseShowControls = false -- 988
	self.pauseShowSettings = false -- 989
	self.pauseShowSaves = false -- 990
	self.titleConfirmNewGame = false -- 991
	self:resetInput() -- 992
end -- 968
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 995
	self.unsavedExit = action -- 996
	self.unsavedExitSel = 1 -- 997
	self.chapterMuseumConfirm = false -- 998
	self.chapterMuseumConfirmSel = 1 -- 999
	self:resetInput() -- 1000
end -- 995
function MenuRenderer.prototype.openPause(self) -- 1003
	self.unsavedExit = nil -- 1004
	self.chapterMuseumConfirm = false -- 1005
	self.chapterMuseumConfirmSel = 1 -- 1006
	self.pauseSelected = 0 -- 1007
	self.pauseShowControls = false -- 1008
	self.pauseShowSettings = false -- 1009
	self.pauseShowSaves = false -- 1010
	self.saveConfirmKind = "" -- 1011
	self:resetInput() -- 1012
end -- 1003
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 1015
	if ending == nil then -- 1015
		ending = "lamp" -- 1015
	end -- 1015
	if bothCleared == nil then -- 1015
		bothCleared = false -- 1015
	end -- 1015
	self.epilogueEnding = ending -- 1016
	self.epilogueBothCleared = bothCleared -- 1017
	self.epilogueSelected = 0 -- 1018
	self:resetInput() -- 1019
end -- 1015
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 1022
	if fromEpilogue == nil then -- 1022
		fromEpilogue = true -- 1022
	end -- 1022
	self.historyFromEpilogue = fromEpilogue -- 1023
	self.historyCardIndex = 0 -- 1024
	self:resetInput() -- 1025
end -- 1022
function MenuRenderer.prototype.triggerBack(self) -- 1029
	self.queuedBack = true -- 1030
end -- 1029
function MenuRenderer.prototype.resetInput(self) -- 1034
	self.queuedKeys = {} -- 1035
	self.queuedBack = false -- 1036
	self.queuedSkip = false -- 1037
	self.queuedPrevTab = false -- 1038
	self.queuedNextTab = false -- 1039
	self.controlsTabManual = false -- 1040
	self.touchPressActive = false -- 1041
	self.touchMovedDist = 0 -- 1042
end -- 1034
function MenuRenderer.prototype.onKeyEvent(self, key) -- 1046
	self.queuedSkip = true -- 1047
	if key == "Up" or key == "W" then -- 1047
		self.queuedKeys.up = true -- 1049
	elseif key == "Down" or key == "S" then -- 1049
		self.queuedKeys.down = true -- 1051
	elseif key == "Left" or key == "A" then -- 1051
		self.queuedKeys.left = true -- 1053
	elseif key == "Right" or key == "D" then -- 1053
		self.queuedKeys.right = true -- 1055
	elseif key == "Return" or key == "Space" then -- 1055
		self.queuedKeys.confirm = true -- 1057
	elseif key == "Escape" then -- 1057
		self.queuedBack = true -- 1059
	elseif key == "Q" or key == "Tab" then -- 1059
		self.queuedPrevTab = true -- 1061
	elseif key == "E" then -- 1061
		self.queuedNextTab = true -- 1063
	end -- 1063
end -- 1046
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 1067
	local queued = self.queuedKeys -- 1068
	local guarded = self.splashGuardT > 0 -- 1069
	local touchMode = input:isTouchMode() -- 1072
	local useUiPtr = input.uiInside or input.uiPressed or input.uiReleased -- 1073
	local rawX = useUiPtr and input.uiX or input.mx -- 1074
	local rawY = useUiPtr and input.uiY or input.my -- 1075
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 1076
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 1077
	local ____useUiPtr_6 -- 1078
	if useUiPtr then -- 1078
		____useUiPtr_6 = input.uiInside -- 1078
	else -- 1078
		____useUiPtr_6 = input.inside -- 1078
	end -- 1078
	local inside = ____useUiPtr_6 -- 1078
	local ptrX = rawX / scale -- 1079
	local ptrY = rawY / scale -- 1080
	local click = false -- 1082
	local swipeLeft = false -- 1083
	local swipeRight = false -- 1084
	if touchMode and useUiPtr then -- 1084
		if input.uiPressed then -- 1084
			self.touchPressActive = true -- 1088
			self.touchStartX = ptrX -- 1089
			self.touchStartY = ptrY -- 1090
			self.touchMovedDist = 0 -- 1091
		end -- 1091
		if input.uiHeld and self.touchPressActive then -- 1091
			local d = math.sqrt((ptrX - self.touchStartX) * (ptrX - self.touchStartX) + (ptrY - self.touchStartY) * (ptrY - self.touchStartY)) -- 1094
			if d > self.touchMovedDist then -- 1094
				self.touchMovedDist = d -- 1096
			end -- 1096
		end -- 1096
		if input.uiReleased then -- 1096
			local sdx = ptrX - self.touchStartX -- 1100
			local sdy = ptrY - self.touchStartY -- 1101
			if self.touchPressActive and math.abs(sdx) >= 56 and math.abs(sdx) > math.abs(sdy) * 1.4 then -- 1101
				swipeLeft = sdx < 0 -- 1103
				swipeRight = sdx > 0 -- 1104
			elseif not self.touchPressActive or self.touchMovedDist <= 26 then -- 1104
				click = input.uiInside -- 1106
			end -- 1106
			self.touchPressActive = false -- 1108
			self.touchMovedDist = 0 -- 1109
		end -- 1109
	else -- 1109
		local ____useUiPtr_7 -- 1112
		if useUiPtr then -- 1112
			____useUiPtr_7 = input.uiInside and input.uiPressed -- 1112
		else -- 1112
			____useUiPtr_7 = input.inside and input.fire.pressed -- 1112
		end -- 1112
		click = ____useUiPtr_7 -- 1112
	end -- 1112
	local frame = { -- 1115
		keys = { -- 1116
			up = queued.up == true or input.navUp, -- 1117
			down = queued.down == true or input.navDown, -- 1118
			left = queued.left == true or input.navLeft, -- 1119
			right = queued.right == true or input.navRight, -- 1120
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 1121
		}, -- 1121
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 1123
		prevTab = self.queuedPrevTab or input.navPrevTab, -- 1124
		nextTab = self.queuedNextTab or input.navNextTab, -- 1125
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 1126
		pointer = Vec2(ptrX, ptrY), -- 1127
		inside = inside, -- 1128
		click = not guarded and click, -- 1129
		rightClick = not guarded and input.uiRightPressed, -- 1130
		wheelY = input.uiWheelY, -- 1131
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 1132
		touchHeld = touchMode and input.uiHeld and inside, -- 1133
		swipeLeft = not guarded and swipeLeft, -- 1134
		swipeRight = not guarded and swipeRight, -- 1135
		mode = input.inputMode, -- 1136
		layout = input.gamepadLayout, -- 1137
		safe = safe -- 1138
	} -- 1138
	self.queuedKeys = {} -- 1140
	self.queuedBack = false -- 1141
	self.queuedSkip = false -- 1142
	self.queuedPrevTab = false -- 1143
	self.queuedNextTab = false -- 1144
	return frame -- 1145
end -- 1067
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 1148
	if allowWheel == nil then -- 1148
		allowWheel = true -- 1148
	end -- 1148
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1149
	if (frame.click or frame.touchHeld) and hit >= 0 then -- 1149
		return hit -- 1151
	end -- 1151
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 1151
		return (selected + #boxes - 1) % #boxes -- 1154
	end -- 1154
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 1154
		return (selected + 1) % #boxes -- 1157
	end -- 1157
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 1159
end -- 1148
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 1162
	if safeUi == nil then -- 1162
		safeUi = ZERO_SAFE_INSETS -- 1178
	end -- 1178
	self.time = self.time + dt -- 1180
	if self.splashGuardT > 0 then -- 1180
		self.splashGuardT = math.max( -- 1182
			0, -- 1182
			self.splashGuardT - math.min( -- 1182
				0.05, -- 1182
				math.max(0, dt) -- 1182
			) -- 1182
		) -- 1182
	end -- 1182
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 1184
	if screen ~= "splash" or splashDissolving then -- 1184
		if isPortraitCanvas(w, h) then -- 1184
			local artW = w -- 1188
			local artH = math.floor(artW * 9 / 16 + 0.5) -- 1189
			local artCy = h - math.max(0, safeUi.top * uiScale) - artH * 0.5 -- 1190
			if not backdropArt:tryPlace( -- 1190
				"title_backdrop", -- 1191
				"menu_landscape", -- 1191
				w * 0.5, -- 1191
				artCy, -- 1191
				artW, -- 1191
				artH -- 1191
			) then -- 1191
				stage:drawMenuBackdrop( -- 1192
					bgDraw, -- 1192
					bgGlow, -- 1192
					w, -- 1192
					h, -- 1192
					self.time -- 1192
				) -- 1192
			end -- 1192
			local inkBottom = math.max(0, artCy - artH * 0.5) -- 1194
			fillVGradRect( -- 1195
				bgDraw, -- 1195
				0, -- 1195
				0, -- 1195
				w, -- 1195
				inkBottom + artH * 0.2, -- 1195
				Color(8, 10, 16, 242), -- 1195
				Color(8, 10, 16, 0) -- 1195
			) -- 1195
		else -- 1195
			local artW = math.max(w, h * 16 / 9) -- 1197
			local artH = artW * 9 / 16 -- 1198
			if not backdropArt:tryPlace( -- 1198
				"title_backdrop", -- 1199
				"menu_landscape", -- 1199
				w * 0.5, -- 1199
				(h - artH) * 0.5, -- 1199
				artW, -- 1199
				artH -- 1199
			) then -- 1199
				stage:drawMenuBackdrop( -- 1200
					bgDraw, -- 1200
					bgGlow, -- 1200
					w, -- 1200
					h, -- 1200
					self.time -- 1200
				) -- 1200
			end -- 1200
		end -- 1200
	end -- 1200
	local frame = self:readFrame(input, uiScale, safeUi) -- 1205
	w = w / uiScale -- 1206
	h = h / uiScale -- 1207
	if screen == "splash" then -- 1207
		return self:drawSplash( -- 1210
			dt, -- 1210
			frame, -- 1210
			uiDraw, -- 1210
			uiArt, -- 1210
			texts, -- 1210
			w, -- 1210
			h -- 1210
		) -- 1210
	end -- 1210
	if screen == "title" then -- 1210
		return self:drawTitle( -- 1213
			frame, -- 1213
			input, -- 1213
			uiDraw, -- 1213
			uiInkDraw, -- 1213
			uiArt, -- 1213
			uiGlow, -- 1213
			texts, -- 1213
			w, -- 1213
			h -- 1213
		) -- 1213
	end -- 1213
	if screen == "chapters" then -- 1213
		if self.unsavedExit ~= nil then -- 1213
			return self:drawUnsavedExit( -- 1217
				self.unsavedExit, -- 1217
				frame, -- 1217
				uiDraw, -- 1217
				uiInkDraw, -- 1217
				uiArt, -- 1217
				texts, -- 1217
				w, -- 1217
				h -- 1217
			) -- 1217
		end -- 1217
		return self:drawChapters( -- 1219
			frame, -- 1219
			uiDraw, -- 1219
			uiInkDraw, -- 1219
			uiArt, -- 1219
			uiGlow, -- 1219
			texts, -- 1219
			w, -- 1219
			h -- 1219
		) -- 1219
	end -- 1219
	if screen == "saves" then -- 1219
		return self:drawSavesPanel( -- 1222
			frame, -- 1222
			uiDraw, -- 1222
			uiInkDraw, -- 1222
			uiArt, -- 1222
			uiGlow, -- 1222
			texts, -- 1222
			w, -- 1222
			h, -- 1222
			false, -- 1222
			false -- 1222
		) -- 1222
	end -- 1222
	if screen == "settings" then -- 1222
		if self:drawPauseSettings( -- 1222
			frame, -- 1225
			input, -- 1225
			uiDraw, -- 1225
			uiInkDraw, -- 1225
			uiArt, -- 1225
			uiGlow, -- 1225
			texts, -- 1225
			w, -- 1225
			h -- 1225
		) then -- 1225
			return {type = "backTitle"} -- 1226
		end -- 1226
		return {type = "none"} -- 1228
	end -- 1228
	if screen == "epilogue" then -- 1228
		return self:drawEpilogue( -- 1231
			frame, -- 1231
			uiDraw, -- 1231
			uiInkDraw, -- 1231
			uiArt, -- 1231
			uiGlow, -- 1231
			texts, -- 1231
			w, -- 1231
			h -- 1231
		) -- 1231
	end -- 1231
	if screen == "history" then -- 1231
		return self:drawHistory( -- 1234
			frame, -- 1234
			uiDraw, -- 1234
			uiInkDraw, -- 1234
			uiArt, -- 1234
			uiGlow, -- 1234
			texts, -- 1234
			w, -- 1234
			h -- 1234
		) -- 1234
	end -- 1234
	return self:drawControls( -- 1236
		dt, -- 1236
		frame, -- 1236
		uiDraw, -- 1236
		uiInkDraw, -- 1236
		uiArt, -- 1236
		uiGlow, -- 1236
		texts, -- 1236
		w, -- 1236
		h, -- 1236
		"返回标题", -- 1236
		true -- 1236
	) -- 1236
end -- 1162
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 1245
	local safeDt = math.min( -- 1254
		0.1, -- 1254
		math.max(0, dt) -- 1254
	) -- 1254
	self.splashTime = self.splashTime + safeDt -- 1255
	local t = self.splashTime -- 1256
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 1258
	if wantSkip or t >= 4.65 then -- 1258
		self.splashTime = 0 -- 1260
		if wantSkip then -- 1260
			self.splashGuardT = 0.18 -- 1262
		end -- 1262
		return {type = "splashDone"} -- 1264
	end -- 1264
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 1267
	local bgR = t < 2.2 and 13 or 11 -- 1268
	local bgG = t < 2.2 and 16 or 13 -- 1269
	local bgB = t < 2.2 and 24 or 19 -- 1270
	uiDraw:drawRect( -- 1271
		Rect(0, 0, w, h), -- 1271
		Color( -- 1271
			bgR, -- 1271
			bgG, -- 1271
			bgB, -- 1271
			math.floor(255 * fadeOutCurtain + 0.5) -- 1271
		) -- 1271
	) -- 1271
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 1273
		if localT <= 0 or localT >= endT then -- 1273
			return 0 -- 1274
		end -- 1274
		if localT < fadeIn then -- 1274
			local u = localT / fadeIn -- 1276
			return u * u * (3 - 2 * u) -- 1277
		end -- 1277
		if localT <= holdEnd then -- 1277
			return 1 -- 1279
		end -- 1279
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 1280
		return 1 - u * u * (3 - 2 * u) -- 1281
	end -- 1273
	local portrait = isPortraitCanvas(w, h) -- 1284
	local mistW = portrait and math.min(w * 0.86, 520) or 560 -- 1285
	if t < 2.2 then -- 1285
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 1287
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 1288
		local logoH = (portrait and math.min(384, h * 0.5, w * 0.92 * 0.5) or math.min(384, h * 0.54)) * scaleBreath -- 1290
		if not uiArt:tryPlace( -- 1290
			"brand_team_logo", -- 1291
			"splash_team_logo", -- 1291
			w * 0.5, -- 1291
			h * 0.54, -- 1291
			logoH * 2, -- 1291
			logoH, -- 1291
			{opacity = alpha, layer = 2} -- 1291
		) then -- 1291
			texts:put( -- 1292
				"banner", -- 1292
				"OUTSIDER", -- 1292
				w * 0.5, -- 1292
				h * 0.52, -- 1292
				toColor(PALETTE.textBright), -- 1292
				0.5, -- 1292
				0.5, -- 1292
				"Center", -- 1292
				6, -- 1292
				alpha, -- 1292
				0 -- 1292
			) -- 1292
		end -- 1292
		texts:put( -- 1294
			"xs", -- 1294
			"Powered by Dora SSR", -- 1294
			w * 0.5, -- 1294
			portrait and 166 + frame.safe.bottom * 0.4 or 58 + frame.safe.bottom * 0.4, -- 1294
			toColor(PALETTE.textDim), -- 1294
			0.5, -- 1294
			0.5, -- 1294
			"Center", -- 1294
			1.8, -- 1294
			alpha * 0.62, -- 1294
			0 -- 1294
		) -- 1294
	elseif t < 4.25 then -- 1294
		local localT = t - 2.2 -- 1296
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 1297
		local sway = math.sin(localT * 1.1) * (portrait and 5 or 8) -- 1298
		drawMistCurve( -- 1299
			uiArt, -- 1299
			"splash_game_mist", -- 1299
			w * 0.5 + sway, -- 1299
			h * 0.46, -- 1299
			mistW, -- 1299
			110, -- 1299
			PALETTE.jadeMist, -- 1299
			0.16 * alpha, -- 1299
			1 -- 1299
		) -- 1299
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 1300
		local logoH = (portrait and math.min(310, h * 0.44, w * 0.92 / 2.4) or math.min(310, h * 0.44)) * scaleBreath -- 1301
		if not uiArt:tryPlace( -- 1301
			"brand_game_logo_h", -- 1304
			"splash_game_logo", -- 1304
			w * 0.5, -- 1304
			h * 0.52, -- 1304
			logoH * 2.4, -- 1304
			logoH, -- 1304
			{opacity = alpha, layer = 2} -- 1304
		) then -- 1304
			texts:put( -- 1305
				"title", -- 1305
				"向西守望", -- 1305
				w * 0.5, -- 1305
				h * 0.52, -- 1305
				toColor(PALETTE.textBright), -- 1305
				0.5, -- 1305
				0.5, -- 1305
				"Center", -- 1305
				8, -- 1305
				alpha, -- 1305
				0 -- 1305
			) -- 1305
		end -- 1305
	end -- 1305
	if t >= 0.35 and t < 4.15 then -- 1305
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 1310
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 1311
		if portrait then -- 1311
			texts:put( -- 1313
				"xs", -- 1313
				skipText, -- 1313
				w * 0.5, -- 1313
				154 + frame.safe.bottom * 0.4, -- 1313
				toColor(PALETTE.textDim), -- 1313
				0.5, -- 1313
				0.5, -- 1313
				"Center", -- 1313
				1.4, -- 1313
				hintA, -- 1313
				0 -- 1313
			) -- 1313
		else -- 1313
			texts:put( -- 1315
				"xs", -- 1315
				skipText, -- 1315
				w - 48 - frame.safe.right * 0.6, -- 1315
				36 + frame.safe.bottom * 0.4, -- 1315
				toColor(PALETTE.textDim), -- 1315
				1, -- 1315
				0.5, -- 1315
				"Right", -- 1315
				1.4, -- 1315
				hintA, -- 1315
				0 -- 1315
			) -- 1315
		end -- 1315
	end -- 1315
	return {type = "none"} -- 1319
end -- 1245
function MenuRenderer.prototype.drawTitle(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1322
	if isPortraitCanvas(w, h) then -- 1322
		return self:drawTitlePortrait( -- 1334
			frame, -- 1334
			input, -- 1334
			uiDraw, -- 1334
			uiInkDraw, -- 1334
			uiArt, -- 1334
			uiGlow, -- 1334
			texts, -- 1334
			w, -- 1334
			h -- 1334
		) -- 1334
	end -- 1334
	fillHGradRect( -- 1336
		uiDraw, -- 1336
		0, -- 1336
		0, -- 1336
		w * 0.22 + frame.safe.left * 0.5, -- 1336
		h, -- 1336
		Color(9, 11, 18, 192), -- 1336
		Color(9, 11, 18, 116) -- 1336
	) -- 1336
	fillHGradRect( -- 1337
		uiDraw, -- 1337
		w * 0.22 + frame.safe.left * 0.5, -- 1337
		0, -- 1337
		w * 0.28, -- 1337
		h, -- 1337
		Color(9, 11, 18, 116), -- 1337
		Color(9, 11, 18, 0) -- 1337
	) -- 1337
	fillVGradRect( -- 1338
		uiDraw, -- 1338
		0, -- 1338
		0, -- 1338
		w, -- 1338
		78, -- 1338
		Color(8, 10, 16, 138), -- 1338
		Color(8, 10, 16, 0) -- 1338
	) -- 1338
	local extraH = math.max(0, h - 720) -- 1340
	local titleX = 148 + frame.safe.left * 0.6 -- 1341
	local topY = h - 104 - frame.safe.top * 0.4 -- 1342
	local charStep = 66 -- 1343
	local sway = math.sin(self.time * 0.7) * 5 -- 1344
	drawMistCurve( -- 1345
		uiArt, -- 1345
		"title_mist_wisp", -- 1345
		titleX + 86 + sway, -- 1345
		topY - 122, -- 1345
		340, -- 1345
		82, -- 1345
		PALETTE.jadeMist, -- 1345
		0.2, -- 1345
		-1 -- 1345
	) -- 1345
	uiArt:tryPlace( -- 1346
		"ink_petal_mist", -- 1346
		"title_petals", -- 1346
		titleX + 12, -- 1346
		topY - 102, -- 1346
		230, -- 1346
		210, -- 1346
		{ -- 1346
			color = toColor(PALETTE.inkMist), -- 1347
			opacity = 0.4, -- 1347
			layer = -1 -- 1347
		} -- 1347
	) -- 1347
	local placedBrandTitle = uiArt:tryPlace( -- 1351
		"brand_game_logo_v", -- 1351
		"title_brand_v", -- 1351
		titleX + 22, -- 1351
		topY - 106, -- 1351
		240, -- 1351
		304, -- 1351
		{opacity = 0.98, layer = 3} -- 1351
	) -- 1351
	if not placedBrandTitle then -- 1351
		uiArt:tryPlace( -- 1355
			"ink_vstream", -- 1355
			"title_vstream", -- 1355
			titleX - 48, -- 1355
			topY - 100, -- 1355
			34, -- 1355
			290, -- 1355
			{ -- 1355
				color = toColor(PALETTE.silkDim), -- 1356
				opacity = 0.48, -- 1356
				layer = 1 -- 1356
			} -- 1356
		) -- 1356
		local c = 0 -- 1358
		do -- 1358
			c = 0 -- 1359
			while c < #VERTICAL_TITLE do -- 1359
				texts:put( -- 1360
					"title", -- 1361
					VERTICAL_TITLE[c + 1], -- 1362
					titleX, -- 1363
					topY - c * charStep, -- 1364
					toColor(PALETTE.textBright), -- 1365
					0.5, -- 1366
					0.5, -- 1367
					"Center", -- 1368
					0, -- 1369
					0.98, -- 1370
					0.1, -- 1371
					Color(8, 10, 16, 210) -- 1372
				) -- 1372
				c = c + 1 -- 1359
			end -- 1359
		end -- 1359
		drawLoneSeal( -- 1375
			uiInkDraw, -- 1376
			uiArt, -- 1377
			texts, -- 1378
			"title_lone_seal", -- 1379
			titleX + 46, -- 1380
			topY - 3 * charStep + 8, -- 1381
			26, -- 1382
			52, -- 1383
			"守", -- 1384
			"望", -- 1385
			PALETTE.sealRed, -- 1386
			PALETTE.sealText, -- 1387
			0.94, -- 1388
			4 -- 1389
		) -- 1389
	end -- 1389
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 1394
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 1395
	local poemStep = 22 -- 1396
	local p = 0 -- 1397
	do -- 1397
		p = 0 -- 1398
		while p < #EPIGRAPH_RIGHT do -- 1398
			local ch = EPIGRAPH_RIGHT[p + 1] -- 1399
			if ch ~= "" then -- 1399
				texts:put( -- 1401
					"xs", -- 1401
					ch, -- 1401
					colRightX, -- 1401
					topY - 22 - p * poemStep, -- 1401
					toColor(PALETTE.textMid), -- 1401
					0.5, -- 1401
					0.5, -- 1401
					"Center", -- 1401
					0, -- 1401
					0.86, -- 1401
					0.08 -- 1401
				) -- 1401
			end -- 1401
			p = p + 1 -- 1398
		end -- 1398
	end -- 1398
	do -- 1398
		p = 0 -- 1404
		while p < #EPIGRAPH_LEFT do -- 1404
			texts:put( -- 1405
				"xs", -- 1405
				EPIGRAPH_LEFT[p + 1], -- 1405
				colLeftX, -- 1405
				topY - 68 - p * poemStep, -- 1405
				toColor(PALETTE.amberCore), -- 1405
				0.5, -- 1405
				0.5, -- 1405
				"Center", -- 1405
				0, -- 1405
				0.9, -- 1405
				0.08 -- 1405
			) -- 1405
			p = p + 1 -- 1404
		end -- 1404
	end -- 1404
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1409
		TITLE_ITEMS, -- 1411
		function(____, it) return it.id ~= "quit" end -- 1411
	) -- 1411
	local items = self.hasSession and ({ -- 1412
		{id = "continue", zh = "继续游戏"}, -- 1413
		table.unpack(baseItems) -- 1413
	}) or baseItems -- 1413
	if self.selected >= #items then -- 1413
		self.selected = 0 -- 1416
	end -- 1416
	local denseTitle = #items >= 6 -- 1418
	local veryDenseTitle = #items >= 7 -- 1419
	local menuX = 112 + frame.safe.left * 0.6 -- 1420
	local btnW = 280 -- 1421
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 1422
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 1423
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 1424
	local boxes = {} -- 1425
	local i = 0 -- 1426
	do -- 1426
		i = 0 -- 1427
		while i < #items do -- 1427
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 1428
			i = i + 1 -- 1427
		end -- 1427
	end -- 1427
	if not self.titleConfirmNewGame then -- 1427
		local prevTitleSel = self.selected -- 1432
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1433
		if self.selected ~= prevTitleSel then -- 1433
			self:emitSound("hover") -- 1435
		end -- 1435
	end -- 1435
	do -- 1435
		i = 0 -- 1439
		while i < #items do -- 1439
			local by = boxes[i + 1].y -- 1440
			local active = not self.titleConfirmNewGame and self.selected == i -- 1441
			local cy = by + btnH * 0.5 -- 1442
			local shiftX = active and 10 or 0 -- 1443
			if active then -- 1443
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1446
				drawSilkRibbon( -- 1447
					uiDraw, -- 1447
					uiArt, -- 1447
					"title_rib_red_" .. tostring(i), -- 1447
					menuX + 124, -- 1447
					cy, -- 1447
					290, -- 1447
					btnH, -- 1447
					PALETTE.rougeSoft, -- 1447
					0.52 * breathe, -- 1447
					0 -- 1447
				) -- 1447
				drawHairline( -- 1448
					uiInkDraw, -- 1448
					uiArt, -- 1448
					"title_rib_line_" .. tostring(i), -- 1448
					menuX + 114, -- 1448
					by + 4, -- 1448
					230, -- 1448
					PALETTE.silkLine, -- 1448
					0.42 * breathe, -- 1448
					false, -- 1448
					2 -- 1448
				) -- 1448
				drawBlossomDot( -- 1449
					uiInkDraw, -- 1449
					uiArt, -- 1449
					"title_dot_" .. tostring(i), -- 1449
					menuX + 14, -- 1449
					cy, -- 1449
					15, -- 1449
					PALETTE.rouge, -- 1449
					0.96, -- 1449
					4 -- 1449
				) -- 1449
				fillRadialGlow( -- 1450
					uiGlow, -- 1450
					menuX + 14, -- 1450
					cy, -- 1450
					22, -- 1450
					16, -- 1450
					toColor(PALETTE.rouge, 28 * breathe), -- 1450
					Color(182, 58, 56, 0), -- 1450
					10 -- 1450
				) -- 1450
			else -- 1450
				drawBlossomDot( -- 1452
					uiInkDraw, -- 1452
					uiArt, -- 1452
					"title_dot_" .. tostring(i), -- 1452
					menuX + 14, -- 1452
					cy, -- 1452
					8, -- 1452
					PALETTE.silkDim, -- 1452
					0.4, -- 1452
					3 -- 1452
				) -- 1452
			end -- 1452
			texts:put( -- 1455
				veryDenseTitle and "sm" or "md", -- 1456
				items[i + 1].zh, -- 1457
				menuX + 34 + shiftX, -- 1458
				cy, -- 1459
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1460
				0, -- 1461
				0.5, -- 1462
				"Left", -- 1463
				active and 4 or 2.6, -- 1464
				active and 1 or 0.88, -- 1465
				0.1 -- 1466
			) -- 1466
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1466
				texts:put( -- 1469
					"xs", -- 1470
					"· " .. self.sessionLabel, -- 1471
					menuX + 168 + shiftX, -- 1472
					cy, -- 1473
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1474
					0, -- 1475
					0.5, -- 1476
					"Left", -- 1477
					1.2, -- 1478
					active and 0.92 or 0.72, -- 1479
					0.08 -- 1480
				) -- 1480
			end -- 1480
			i = i + 1 -- 1439
		end -- 1439
	end -- 1439
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1485
	texts:put( -- 1486
		"xs", -- 1486
		titleHint, -- 1486
		menuX + 12, -- 1486
		34 + frame.safe.bottom * 0.45, -- 1486
		toColor(PALETTE.textDim), -- 1486
		0, -- 1486
		0.5, -- 1486
		"Left", -- 1486
		1.4, -- 1486
		0.88, -- 1486
		0.08 -- 1486
	) -- 1486
	local badgeRight = w - frame.safe.right * 0.5 -- 1489
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 1490
	fillHGradRect( -- 1491
		uiDraw, -- 1491
		badgeRight - 270, -- 1491
		0, -- 1491
		270 + frame.safe.right * 0.5, -- 1491
		86, -- 1491
		Color(8, 10, 16, 0), -- 1491
		Color(8, 10, 16, 204) -- 1491
	) -- 1491
	uiArt:tryPlace( -- 1492
		"brand_team_badge", -- 1492
		"title_team_badge", -- 1492
		badgeRight - 118, -- 1492
		badgeY, -- 1492
		168, -- 1492
		54, -- 1492
		{opacity = 0.95, layer = 3} -- 1492
	) -- 1492
	if self.titleConfirmNewGame then -- 1492
		local dlgRes = self:drawConfirmDialog( -- 1497
			frame, -- 1498
			uiDraw, -- 1499
			uiInkDraw, -- 1500
			uiArt, -- 1501
			texts, -- 1502
			w, -- 1503
			h, -- 1504
			"开启新旅程", -- 1505
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 1506
			"确认开始", -- 1507
			"取消返回", -- 1508
			self.titleConfirmSel, -- 1509
			function(sel) -- 1510
				self.titleConfirmSel = sel -- 1511
			end -- 1510
		) -- 1510
		if dlgRes == "confirm" then -- 1510
			self.titleConfirmNewGame = false -- 1515
			self:emitSound("start") -- 1516
			self:resetInput() -- 1517
			return {type = "start"} -- 1518
		end -- 1518
		if dlgRes == "cancel" then -- 1518
			self.titleConfirmNewGame = false -- 1521
			self:emitSound("back") -- 1522
			self:resetInput() -- 1523
		end -- 1523
		return {type = "none"} -- 1525
	end -- 1525
	if self.titleTutorialPrompt then -- 1525
		return self:drawFirstStartTutorialPrompt( -- 1529
			frame, -- 1529
			input, -- 1529
			uiDraw, -- 1529
			uiInkDraw, -- 1529
			uiArt, -- 1529
			uiGlow, -- 1529
			texts, -- 1529
			w, -- 1529
			h -- 1529
		) -- 1529
	end -- 1529
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1532
	if hit >= 0 or frame.keys.confirm then -- 1532
		local idx = hit >= 0 and hit or self.selected -- 1534
		local id = items[idx + 1].id -- 1535
		if id == "continue" then -- 1535
			self:emitSound("start") -- 1536
			return {type = "continue"} -- 1536
		end -- 1536
		if id == "start" then -- 1536
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1536
				self.titleConfirmNewGame = true -- 1539
				self.titleConfirmSel = 1 -- 1540
				self:emitSound("confirm") -- 1541
				self:resetInput() -- 1542
				return {type = "none"} -- 1543
			end -- 1543
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then -- 1543
				self.titleTutorialPrompt = true -- 1546
				self.titleTutorialSel = 0 -- 1547
				self:emitSound("confirm") -- 1548
				self:resetInput() -- 1549
				return {type = "none"} -- 1550
			end -- 1550
			self:emitSound("start") -- 1552
			return {type = "start"} -- 1553
		end -- 1553
		if id == "chapters" then -- 1553
			self:emitSound("confirm") -- 1555
			return {type = "openChapters"} -- 1555
		end -- 1555
		if id == "saves" then -- 1555
			self:openSaves(false) -- 1557
			self:emitSound("confirm") -- 1558
			return {type = "openSaves"} -- 1559
		end -- 1559
		if id == "settings" then -- 1559
			self:openSettings() -- 1562
			self:emitSound("confirm") -- 1563
			return {type = "openSettings"} -- 1564
		end -- 1564
		if id == "quit" then -- 1564
			self:emitSound("back") -- 1566
			return {type = "quit"} -- 1566
		end -- 1566
		self.tutorialBook:reset(frame.mode) -- 1567
		self.controlsTab = self.tutorialBook.modeTab -- 1568
		self.controlsTabManual = false -- 1569
		self:emitSound("confirm") -- 1570
		return {type = "openControls"} -- 1571
	end -- 1571
	return {type = "none"} -- 1573
end -- 1322
function MenuRenderer.prototype.drawTitlePortrait(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1577
	local fr = computePortraitFrame(w, h, frame.safe) -- 1588
	local cx = fr.centerX -- 1589
	local marginX = fr.marginX -- 1590
	fillVGradRect( -- 1592
		uiDraw, -- 1592
		0, -- 1592
		0, -- 1592
		w, -- 1592
		h * 0.58, -- 1592
		Color(9, 11, 18, 232), -- 1592
		Color(9, 11, 18, 0) -- 1592
	) -- 1592
	fillVGradRect( -- 1593
		uiDraw, -- 1593
		0, -- 1593
		h - 96, -- 1593
		w, -- 1593
		96, -- 1593
		Color(8, 10, 16, 150), -- 1593
		Color(8, 10, 16, 0) -- 1593
	) -- 1593
	local shortCanvas = h < 900 -- 1595
	local charStep = math.min(66, h * 0.052) -- 1596
	local titleTop = h - math.max(16, frame.safe.top * 0.55) - (shortCanvas and 70 or 96) -- 1597
	local sway = math.sin(self.time * 0.7) * 5 -- 1598
	drawMistCurve( -- 1599
		uiArt, -- 1599
		"title_mist_wisp", -- 1599
		cx + sway, -- 1599
		titleTop - charStep * 1.8, -- 1599
		math.min(w * 0.82, 360), -- 1599
		92, -- 1599
		PALETTE.jadeMist, -- 1599
		0.2, -- 1599
		-1 -- 1599
	) -- 1599
	uiArt:tryPlace( -- 1600
		"ink_petal_mist", -- 1600
		"title_petals", -- 1600
		cx, -- 1600
		titleTop - charStep * 2.2, -- 1600
		240, -- 1600
		230, -- 1600
		{ -- 1600
			color = toColor(PALETTE.inkMist), -- 1601
			opacity = 0.36, -- 1601
			layer = -1 -- 1601
		} -- 1601
	) -- 1601
	local brandW = math.min( -- 1605
		240, -- 1605
		w * 0.52, -- 1605
		shortCanvas and math.max( -- 1605
			150, -- 1605
			math.floor(h * 0.19 + 0.5) -- 1605
		) or 240 -- 1605
	) -- 1605
	local brandH = math.floor(brandW * 304 / 240 + 0.5) -- 1606
	local brandCy = titleTop - charStep * 1.5 -- 1607
	local placedBrandTitle = uiArt:tryPlace( -- 1608
		"brand_game_logo_v", -- 1608
		"title_brand_v", -- 1608
		cx, -- 1608
		brandCy, -- 1608
		brandW, -- 1608
		brandH, -- 1608
		{opacity = 0.98, layer = 3} -- 1608
	) -- 1608
	if not placedBrandTitle then -- 1608
		local c = 0 -- 1612
		do -- 1612
			c = 0 -- 1613
			while c < #VERTICAL_TITLE do -- 1613
				texts:put( -- 1614
					"title", -- 1615
					VERTICAL_TITLE[c + 1], -- 1616
					cx, -- 1617
					titleTop - c * charStep, -- 1618
					toColor(PALETTE.textBright), -- 1619
					0.5, -- 1620
					0.5, -- 1621
					"Center", -- 1622
					0, -- 1623
					0.98, -- 1624
					0.1, -- 1625
					Color(8, 10, 16, 210) -- 1626
				) -- 1626
				c = c + 1 -- 1613
			end -- 1613
		end -- 1613
		drawLoneSeal( -- 1629
			uiInkDraw, -- 1630
			uiArt, -- 1631
			texts, -- 1632
			"title_lone_seal_p", -- 1633
			cx + math.min(48, w * 0.1), -- 1634
			titleTop - 3 * charStep - 28, -- 1635
			26, -- 1636
			52, -- 1637
			"守", -- 1638
			"望", -- 1639
			PALETTE.sealRed, -- 1640
			PALETTE.sealText, -- 1641
			0.94, -- 1642
			4 -- 1643
		) -- 1643
	end -- 1643
	local titleAreaBottom = placedBrandTitle and brandCy - brandH * 0.5 - 18 or titleTop - 3 * charStep - 92 -- 1648
	if w >= 600 then -- 1648
		local colRightX = cx + math.min(150, w * 0.22) -- 1652
		local colLeftX = cx - math.min(150, w * 0.22) -- 1653
		local poemStep = 22 -- 1654
		local p = 0 -- 1655
		do -- 1655
			p = 0 -- 1656
			while p < #EPIGRAPH_RIGHT do -- 1656
				local ch = EPIGRAPH_RIGHT[p + 1] -- 1657
				if ch ~= "" then -- 1657
					texts:put( -- 1659
						"xs", -- 1659
						ch, -- 1659
						colRightX, -- 1659
						titleTop - 22 - p * poemStep, -- 1659
						toColor(PALETTE.textMid), -- 1659
						0.5, -- 1659
						0.5, -- 1659
						"Center", -- 1659
						0, -- 1659
						0.86, -- 1659
						0.08 -- 1659
					) -- 1659
				end -- 1659
				p = p + 1 -- 1656
			end -- 1656
		end -- 1656
		do -- 1656
			p = 0 -- 1662
			while p < #EPIGRAPH_LEFT do -- 1662
				texts:put( -- 1663
					"xs", -- 1663
					EPIGRAPH_LEFT[p + 1], -- 1663
					colLeftX, -- 1663
					titleTop - 68 - p * poemStep, -- 1663
					toColor(PALETTE.amberCore), -- 1663
					0.5, -- 1663
					0.5, -- 1663
					"Center", -- 1663
					0, -- 1663
					0.9, -- 1663
					0.08 -- 1663
				) -- 1663
				p = p + 1 -- 1662
			end -- 1662
		end -- 1662
	end -- 1662
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1668
		TITLE_ITEMS, -- 1670
		function(____, it) return it.id ~= "quit" end -- 1670
	) -- 1670
	local items = self.hasSession and ({ -- 1671
		{id = "continue", zh = "继续游戏"}, -- 1672
		table.unpack(baseItems) -- 1672
	}) or baseItems -- 1672
	if self.selected >= #items then -- 1672
		self.selected = 0 -- 1675
	end -- 1675
	local footerY = fr.bottomY + 18 -- 1677
	local minBottom = footerY + 40 -- 1678
	local maxTop = titleAreaBottom - 18 -- 1679
	local itemGap = math.max( -- 1680
		6, -- 1680
		math.min( -- 1680
			14, -- 1680
			math.floor(h * 0.011 + 0.5) -- 1680
		) -- 1680
	) -- 1680
	local fitH = math.floor((maxTop - minBottom - itemGap * (#items - 1)) / math.max(1, #items)) -- 1681
	local btnH = math.max( -- 1682
		38, -- 1682
		math.min(64, fitH) -- 1682
	) -- 1682
	local totalH = #items * btnH + (#items - 1) * itemGap -- 1683
	local slack = math.max(0, maxTop - minBottom - totalH) -- 1684
	local listTop = maxTop - math.floor(slack * 0.45) -- 1685
	local btnX = marginX -- 1686
	local btnW = w - marginX * 2 -- 1687
	local boxes = {} -- 1688
	local i = 0 -- 1689
	do -- 1689
		i = 0 -- 1690
		while i < #items do -- 1690
			boxes[#boxes + 1] = Rect(btnX, listTop - (i + 1) * btnH - i * itemGap, btnW, btnH) -- 1691
			i = i + 1 -- 1690
		end -- 1690
	end -- 1690
	if not self.titleConfirmNewGame then -- 1690
		local prevTitleSel = self.selected -- 1695
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1696
		if self.selected ~= prevTitleSel then -- 1696
			self:emitSound("hover") -- 1698
		end -- 1698
	end -- 1698
	do -- 1698
		i = 0 -- 1702
		while i < #items do -- 1702
			local box = boxes[i + 1] -- 1703
			local active = not self.titleConfirmNewGame and self.selected == i -- 1704
			local cy = box.y + btnH * 0.5 -- 1705
			if active then -- 1705
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1707
				drawSilkRibbon( -- 1708
					uiDraw, -- 1708
					uiArt, -- 1708
					"title_rib_p_" .. tostring(i), -- 1708
					cx, -- 1708
					cy, -- 1708
					btnW + 20, -- 1708
					btnH - 4, -- 1708
					PALETTE.rougeSoft, -- 1708
					0.52 * breathe, -- 1708
					0 -- 1708
				) -- 1708
				drawHairline( -- 1709
					uiInkDraw, -- 1709
					uiArt, -- 1709
					"title_rib_line_p_" .. tostring(i), -- 1709
					cx, -- 1709
					box.y + 5, -- 1709
					btnW - 60, -- 1709
					PALETTE.silkLine, -- 1709
					0.42 * breathe, -- 1709
					false, -- 1709
					2 -- 1709
				) -- 1709
				drawBlossomDot( -- 1710
					uiInkDraw, -- 1710
					uiArt, -- 1710
					"title_dot_p_" .. tostring(i), -- 1710
					box.x + 28, -- 1710
					cy, -- 1710
					15, -- 1710
					PALETTE.rouge, -- 1710
					0.96, -- 1710
					4 -- 1710
				) -- 1710
				fillRadialGlow( -- 1711
					uiGlow, -- 1711
					box.x + 28, -- 1711
					cy, -- 1711
					22, -- 1711
					16, -- 1711
					toColor(PALETTE.rouge, 28 * breathe), -- 1711
					Color(182, 58, 56, 0), -- 1711
					10 -- 1711
				) -- 1711
			else -- 1711
				drawBlossomDot( -- 1713
					uiInkDraw, -- 1713
					uiArt, -- 1713
					"title_dot_p_" .. tostring(i), -- 1713
					box.x + 28, -- 1713
					cy, -- 1713
					8, -- 1713
					PALETTE.silkDim, -- 1713
					0.4, -- 1713
					3 -- 1713
				) -- 1713
			end -- 1713
			texts:put( -- 1715
				"md", -- 1716
				items[i + 1].zh, -- 1717
				box.x + 54, -- 1718
				cy, -- 1719
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1720
				0, -- 1721
				0.5, -- 1722
				"Left", -- 1723
				active and 4 or 2.6, -- 1724
				active and 1 or 0.88, -- 1725
				0.1 -- 1726
			) -- 1726
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1726
				texts:put( -- 1729
					"xs", -- 1730
					"· " .. self.sessionLabel, -- 1731
					box.x + btnW - 18, -- 1732
					cy, -- 1733
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1734
					1, -- 1735
					0.5, -- 1736
					"Right", -- 1737
					1.2, -- 1738
					active and 0.92 or 0.72, -- 1739
					0.08 -- 1740
				) -- 1740
			end -- 1740
			i = i + 1 -- 1702
		end -- 1702
	end -- 1702
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1745
	local badgeW = math.min(150, w * 0.28) -- 1746
	local badgeH = math.floor(badgeW * 54 / 168 + 0.5) -- 1747
	texts:put( -- 1748
		"xs", -- 1749
		fitVisualText(titleHint, w - marginX * 2 - badgeW - 24, 15), -- 1750
		marginX, -- 1751
		footerY, -- 1752
		toColor(PALETTE.textDim), -- 1753
		0, -- 1754
		0.5, -- 1755
		"Left", -- 1756
		1.2, -- 1757
		0.88, -- 1758
		0.08 -- 1759
	) -- 1759
	uiArt:tryPlace( -- 1762
		"brand_team_badge", -- 1762
		"title_team_badge", -- 1762
		w - marginX - badgeW * 0.5, -- 1762
		footerY, -- 1762
		badgeW, -- 1762
		badgeH, -- 1762
		{opacity = 0.92, layer = 3} -- 1762
	) -- 1762
	if self.titleConfirmNewGame then -- 1762
		local dlgRes = self:drawConfirmDialog( -- 1767
			frame, -- 1768
			uiDraw, -- 1769
			uiInkDraw, -- 1770
			uiArt, -- 1771
			texts, -- 1772
			w, -- 1773
			h, -- 1774
			"开启新旅程", -- 1775
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 1776
			"确认开始", -- 1777
			"取消返回", -- 1778
			self.titleConfirmSel, -- 1779
			function(sel) -- 1780
				self.titleConfirmSel = sel -- 1781
			end -- 1780
		) -- 1780
		if dlgRes == "confirm" then -- 1780
			self.titleConfirmNewGame = false -- 1785
			self:emitSound("start") -- 1786
			self:resetInput() -- 1787
			return {type = "start"} -- 1788
		end -- 1788
		if dlgRes == "cancel" then -- 1788
			self.titleConfirmNewGame = false -- 1791
			self:emitSound("back") -- 1792
			self:resetInput() -- 1793
		end -- 1793
		return {type = "none"} -- 1795
	end -- 1795
	if self.titleTutorialPrompt then -- 1795
		return self:drawFirstStartTutorialPrompt( -- 1799
			frame, -- 1799
			input, -- 1799
			uiDraw, -- 1799
			uiInkDraw, -- 1799
			uiArt, -- 1799
			uiGlow, -- 1799
			texts, -- 1799
			w, -- 1799
			h -- 1799
		) -- 1799
	end -- 1799
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1802
	if hit >= 0 or frame.keys.confirm then -- 1802
		local idx = hit >= 0 and hit or self.selected -- 1804
		local id = items[idx + 1].id -- 1805
		if id == "continue" then -- 1805
			self:emitSound("start") -- 1806
			return {type = "continue"} -- 1806
		end -- 1806
		if id == "start" then -- 1806
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1806
				self.titleConfirmNewGame = true -- 1809
				self.titleConfirmSel = 1 -- 1810
				self:emitSound("confirm") -- 1811
				self:resetInput() -- 1812
				return {type = "none"} -- 1813
			end -- 1813
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then -- 1813
				self.titleTutorialPrompt = true -- 1816
				self.titleTutorialSel = 0 -- 1817
				self:emitSound("confirm") -- 1818
				self:resetInput() -- 1819
				return {type = "none"} -- 1820
			end -- 1820
			self:emitSound("start") -- 1822
			return {type = "start"} -- 1823
		end -- 1823
		if id == "chapters" then -- 1823
			self:emitSound("confirm") -- 1825
			return {type = "openChapters"} -- 1825
		end -- 1825
		if id == "saves" then -- 1825
			self:openSaves(false) -- 1827
			self:emitSound("confirm") -- 1828
			return {type = "openSaves"} -- 1829
		end -- 1829
		if id == "settings" then -- 1829
			self:openSettings() -- 1832
			self:emitSound("confirm") -- 1833
			return {type = "openSettings"} -- 1834
		end -- 1834
		if id == "quit" then -- 1834
			self:emitSound("back") -- 1836
			return {type = "quit"} -- 1836
		end -- 1836
		self.tutorialBook:reset(frame.mode) -- 1837
		self.controlsTab = self.tutorialBook.modeTab -- 1838
		self.controlsTabManual = false -- 1839
		self:emitSound("confirm") -- 1840
		return {type = "openControls"} -- 1841
	end -- 1841
	return {type = "none"} -- 1843
end -- 1577
function MenuRenderer.prototype.drawFirstStartTutorialPrompt(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1847
	if frame.back or frame.rightClick then -- 1847
		self.titleTutorialPrompt = false -- 1859
		self:emitSound("back") -- 1860
		self:resetInput() -- 1861
		return {type = "none"} -- 1862
	end -- 1862
	local portrait = isPortraitCanvas(w, h) -- 1864
	local dlgW = portrait and w - math.max( -- 1865
		48, -- 1866
		math.min( -- 1866
			120, -- 1866
			math.max(frame.safe.left, frame.safe.right) * 2 -- 1866
		) -- 1866
	) or math.min(620, w - 96) -- 1866
	local dlgH = portrait and 384 or 278 -- 1868
	local dlgX = (w - dlgW) * 0.5 -- 1869
	local dlgY = (h - dlgH) * 0.5 -- 1870
	local btnW = portrait and dlgW - 48 or dlgW - 88 -- 1871
	local btnH = portrait and 52 or 40 -- 1872
	local btnGap = portrait and 12 or 10 -- 1873
	local btnX = portrait and dlgX + 24 or dlgX + 44 -- 1874
	local firstBtnY = portrait and dlgY + 30 + (btnH + btnGap) * 2 or dlgY + 124 -- 1875
	local boxes = { -- 1876
		Rect(btnX, firstBtnY, btnW, btnH), -- 1877
		Rect(btnX, firstBtnY - (btnH + btnGap), btnW, btnH), -- 1878
		Rect(btnX, firstBtnY - (btnH + btnGap) * 2, btnW, btnH) -- 1879
	} -- 1879
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1882
	local cur = self.titleTutorialSel -- 1883
	if frame.click and hit >= 0 then -- 1883
		cur = hit -- 1885
	elseif frame.keys.up or frame.keys.left or frame.wheelY > 0.25 then -- 1885
		cur = (cur + 2) % 3 -- 1887
	elseif frame.keys.down or frame.keys.right or frame.wheelY < -0.25 then -- 1887
		cur = (cur + 1) % 3 -- 1889
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1889
		cur = hit -- 1891
	end -- 1891
	if cur ~= self.titleTutorialSel then -- 1891
		self.titleTutorialSel = cur -- 1894
		self:emitSound("hover") -- 1895
	end -- 1895
	uiDraw:drawRect( -- 1898
		Rect(0, 0, w, h), -- 1898
		Color(6, 8, 14, 194) -- 1898
	) -- 1898
	uiDraw:drawRect( -- 1899
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1899
		Color(14, 18, 28, 246) -- 1899
	) -- 1899
	drawFiligreeCorners( -- 1900
		uiInkDraw, -- 1900
		uiArt, -- 1900
		"tut_prompt_frame", -- 1900
		dlgX, -- 1900
		dlgY, -- 1900
		dlgW, -- 1900
		dlgH, -- 1900
		PALETTE.amberCore, -- 1900
		0.85, -- 1900
		28, -- 1900
		true, -- 1900
		5 -- 1900
	) -- 1900
	local promptTitle = portrait and "初次启程 · 先熟悉操控？" or "初次启程 · 先熟悉操控与玩法？" -- 1901
	texts:put( -- 1902
		"lg", -- 1902
		promptTitle, -- 1902
		w * 0.5, -- 1902
		dlgY + dlgH - (portrait and 48 or 38), -- 1902
		toColor(PALETTE.textBright), -- 1902
		0.5, -- 1902
		0.5, -- 1902
		"Center", -- 1902
		2.2, -- 1902
		0.98, -- 1902
		0.1 -- 1902
	) -- 1902
	drawHairline( -- 1903
		uiInkDraw, -- 1903
		uiArt, -- 1903
		"tut_prompt_div", -- 1903
		w * 0.5, -- 1903
		dlgY + dlgH - (portrait and 76 or 64), -- 1903
		dlgW - 88, -- 1903
		PALETTE.silkDim, -- 1903
		0.58, -- 1903
		true, -- 1903
		4 -- 1903
	) -- 1903
	if portrait then -- 1903
		texts:put( -- 1905
			"xs", -- 1905
			"实战演练约 1 分钟，不留存档", -- 1905
			w * 0.5, -- 1905
			dlgY + dlgH - 104, -- 1905
			toColor(PALETTE.textMid), -- 1905
			0.5, -- 1905
			0.5, -- 1905
			"Center", -- 1905
			0.5, -- 1905
			0.92, -- 1905
			0.08 -- 1905
		) -- 1905
		texts:put( -- 1906
			"xs", -- 1906
			"随时可在标题页「新手教程」重看", -- 1906
			w * 0.5, -- 1906
			dlgY + dlgH - 126, -- 1906
			toColor(PALETTE.textDim), -- 1906
			0.5, -- 1906
			0.5, -- 1906
			"Center", -- 1906
			0.5, -- 1906
			0.86, -- 1906
			0.08 -- 1906
		) -- 1906
	else -- 1906
		texts:put( -- 1908
			"xs", -- 1908
			"实战演练约 1 分钟，不留存档；随时可在标题页「新手教程」重看。", -- 1908
			w * 0.5, -- 1908
			dlgY + dlgH - 86, -- 1908
			toColor(PALETTE.textMid), -- 1908
			0.5, -- 1908
			0.5, -- 1908
			"Center", -- 1908
			0.5, -- 1908
			0.92, -- 1908
			0.08 -- 1908
		) -- 1908
	end -- 1908
	local options = {{label = "进入新手演练（1 分钟上手 · 推荐）", accent = PALETTE.rouge, primary = true}, {label = "先看 4 页动态图解", accent = PALETTE.amberCore}, {label = "直接进入正篇", accent = PALETTE.silkLine}} -- 1911
	local bi = 0 -- 1916
	do -- 1916
		bi = 0 -- 1917
		while bi < 3 do -- 1917
			local bx = boxes[bi + 1] -- 1918
			local opt = options[bi + 1] -- 1919
			local isSel = cur == bi -- 1920
			if isSel and opt.primary then -- 1920
				fillRadialGlow( -- 1922
					uiGlow, -- 1922
					bx.x + bx.width * 0.5, -- 1922
					bx.y + bx.height * 0.5, -- 1922
					bx.width * 0.48, -- 1922
					28, -- 1922
					toColor(PALETTE.rouge, 52), -- 1922
					Color(182, 58, 56, 0), -- 1922
					12 -- 1922
				) -- 1922
			end -- 1922
			local fillCol = isSel and (opt.primary and toColor(PALETTE.rougeSoft, 210) or Color(28, 36, 52, 224)) or Color(18, 22, 32, 175) -- 1924
			uiInkDraw:drawRect( -- 1927
				bx, -- 1927
				fillCol, -- 1927
				isSel and 1.3 or 0.85, -- 1927
				toColor(isSel and opt.accent or PALETTE.silkDim, isSel and 235 or 140) -- 1927
			) -- 1927
			texts:put( -- 1928
				"sm", -- 1929
				opt.label, -- 1930
				bx.x + bx.width * 0.5, -- 1931
				bx.y + bx.height * 0.5, -- 1932
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 1933
				0.5, -- 1934
				0.5, -- 1935
				"Center", -- 1936
				1.4, -- 1937
				isSel and 1 or 0.86, -- 1938
				0.08 -- 1939
			) -- 1939
			bi = bi + 1 -- 1917
		end -- 1917
	end -- 1917
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1917
		self.titleTutorialPrompt = false -- 1944
		input.settings.tutorialPrompted = true -- 1945
		saveControlSettings(input.settings) -- 1946
		self:resetInput() -- 1947
		if cur == 0 then -- 1947
			self:emitSound("start") -- 1949
			return {type = "startTutorial"} -- 1950
		end -- 1950
		if cur == 1 then -- 1950
			self.tutorialBook:reset(frame.mode) -- 1953
			self.controlsTab = self.tutorialBook.modeTab -- 1954
			self.controlsTabManual = false -- 1955
			self:emitSound("confirm") -- 1956
			return {type = "openControls"} -- 1957
		end -- 1957
		self:emitSound("start") -- 1959
		return {type = "start"} -- 1960
	end -- 1960
	return {type = "none"} -- 1962
end -- 1847
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected, subMessage) -- 1966
	if frame.back or frame.rightClick then -- 1966
		return "cancel" -- 1983
	end -- 1983
	local hasSub = subMessage ~= nil and subMessage ~= "" -- 1985
	local portrait = isPortraitCanvas(w, h) -- 1986
	local dlgW = portrait and w - math.max( -- 1987
		48, -- 1988
		math.min( -- 1988
			120, -- 1988
			math.max(frame.safe.left, frame.safe.right) * 2 -- 1988
		) -- 1988
	) or math.min(540, w - 120) -- 1988
	local dlgH = portrait and (hasSub and 328 or 292) or (hasSub and 248 or 224) -- 1990
	local dlgX = (w - dlgW) * 0.5 -- 1991
	local dlgY = (h - dlgH) * 0.5 -- 1992
	local btnW = portrait and dlgW - 56 or 166 -- 1993
	local btnH = portrait and 52 or 40 -- 1994
	local btnGap = portrait and 12 or 28 -- 1995
	local btnY = portrait and dlgY + 26 or dlgY + 28 -- 1996
	local btn0X = portrait and dlgX + 28 or w * 0.5 - btnW - btnGap * 0.5 -- 1997
	local btn1X = portrait and dlgX + 28 or w * 0.5 + btnGap * 0.5 -- 1998
	local btn0Y = portrait and btnY + btnH + btnGap or btnY -- 2000
	local boxes = { -- 2001
		Rect(btn0X, btn0Y, btnW, btnH), -- 2001
		Rect(btn1X, btnY, btnW, btnH) -- 2001
	} -- 2001
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 2003
	local cur = selected -- 2004
	if frame.click and hit >= 0 then -- 2004
		cur = hit -- 2006
	elseif frame.keys.left or frame.keys.up then -- 2006
		cur = 0 -- 2008
	elseif frame.keys.right or frame.keys.down then -- 2008
		cur = 1 -- 2010
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 2010
		cur = hit -- 2012
	end -- 2012
	if cur ~= selected then -- 2012
		setSelected(cur) -- 2015
		self:emitSound("hover") -- 2016
	end -- 2016
	uiDraw:drawRect( -- 2019
		Rect(0, 0, w, h), -- 2019
		Color(6, 8, 14, 186) -- 2019
	) -- 2019
	uiDraw:drawRect( -- 2020
		Rect(dlgX, dlgY, dlgW, dlgH), -- 2020
		Color(14, 17, 26, 244) -- 2020
	) -- 2020
	drawFiligreeCorners( -- 2021
		uiInkDraw, -- 2021
		uiArt, -- 2021
		"confirm_dlg_frame", -- 2021
		dlgX, -- 2021
		dlgY, -- 2021
		dlgW, -- 2021
		dlgH, -- 2021
		PALETTE.silkLine, -- 2021
		0.85, -- 2021
		28, -- 2021
		true, -- 2021
		5 -- 2021
	) -- 2021
	local headY = portrait and dlgY + dlgH - 52 or dlgY + dlgH - 44 -- 2022
	texts:put( -- 2023
		portrait and "lg" or "lg", -- 2023
		heading, -- 2023
		w * 0.5, -- 2023
		headY, -- 2023
		toColor(PALETTE.textBright), -- 2023
		0.5, -- 2023
		0.5, -- 2023
		"Center", -- 2023
		portrait and 1.6 or 3, -- 2023
		0.98, -- 2023
		0.1 -- 2023
	) -- 2023
	drawHairline( -- 2024
		uiInkDraw, -- 2024
		uiArt, -- 2024
		"confirm_dlg_div", -- 2024
		w * 0.5, -- 2024
		headY - 28, -- 2024
		dlgW - 84, -- 2024
		PALETTE.silkDim, -- 2024
		0.56, -- 2024
		true, -- 2024
		4 -- 2024
	) -- 2024
	if hasSub then -- 2024
		if portrait then -- 2024
			texts:put( -- 2027
				"sm", -- 2027
				fitVisualText(message, dlgW - 56, 18), -- 2027
				w * 0.5, -- 2027
				headY - 60, -- 2027
				toColor(PALETTE.textBright), -- 2027
				0.5, -- 2027
				0.5, -- 2027
				"Center", -- 2027
				0.8, -- 2027
				0.96, -- 2027
				0.08 -- 2027
			) -- 2027
			texts:put( -- 2028
				"xs", -- 2028
				fitVisualText(subMessage, dlgW - 56, 15), -- 2028
				w * 0.5, -- 2028
				headY - 88, -- 2028
				toColor(PALETTE.textDim), -- 2028
				0.5, -- 2028
				0.5, -- 2028
				"Center", -- 2028
				0.6, -- 2028
				0.9, -- 2028
				0.08 -- 2028
			) -- 2028
		else -- 2028
			texts:put( -- 2030
				"sm", -- 2030
				message, -- 2030
				w * 0.5, -- 2030
				dlgY + dlgH - 104, -- 2030
				toColor(PALETTE.textBright), -- 2030
				0.5, -- 2030
				0.5, -- 2030
				"Center", -- 2030
				0.8, -- 2030
				0.96, -- 2030
				0.08 -- 2030
			) -- 2030
			texts:put( -- 2031
				"xs", -- 2031
				subMessage, -- 2031
				w * 0.5, -- 2031
				dlgY + dlgH - 136, -- 2031
				toColor(PALETTE.textDim), -- 2031
				0.5, -- 2031
				0.5, -- 2031
				"Center", -- 2031
				0.6, -- 2031
				0.9, -- 2031
				0.08 -- 2031
			) -- 2031
		end -- 2031
	else -- 2031
		local msgY = portrait and headY - 64 or dlgY + dlgH - 110 -- 2034
		texts:put( -- 2035
			"sm", -- 2035
			portrait and fitVisualText(message, dlgW - 56, 18) or message, -- 2035
			w * 0.5, -- 2035
			msgY, -- 2035
			toColor(portrait and PALETTE.textBright or PALETTE.textMid), -- 2035
			0.5, -- 2035
			0.5, -- 2035
			"Center", -- 2035
			0.8, -- 2035
			0.94, -- 2035
			0.08 -- 2035
		) -- 2035
	end -- 2035
	local labels = {confirmLabel, cancelLabel} -- 2038
	local bi = 0 -- 2039
	do -- 2039
		bi = 0 -- 2040
		while bi < 2 do -- 2040
			local bx = boxes[bi + 1] -- 2041
			local isSel = cur == bi -- 2042
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 2043
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 2046
			uiInkDraw:drawRect( -- 2049
				bx, -- 2049
				fillCol, -- 2049
				1.1, -- 2049
				toColor(borderCol, isSel and 235 or 145) -- 2049
			) -- 2049
			texts:put( -- 2050
				"sm", -- 2051
				labels[bi + 1], -- 2052
				bx.x + bx.width * 0.5, -- 2053
				bx.y + bx.height * 0.5, -- 2054
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 2055
				0.5, -- 2056
				0.5, -- 2057
				"Center", -- 2058
				2, -- 2059
				isSel and 1 or 0.84, -- 2060
				0.08 -- 2061
			) -- 2061
			bi = bi + 1 -- 2040
		end -- 2040
	end -- 2040
	if frame.click and hit >= 0 or frame.keys.confirm then -- 2040
		return cur == 0 and "confirm" or "cancel" -- 2066
	end -- 2066
	return "none" -- 2068
end -- 1966
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 2071
	local label = "仍要返回标题" -- 2075
	if action.type == "quit" then -- 2075
		label = "仍要退出" -- 2076
	end -- 2076
	if action.type == "jump" then -- 2076
		label = "仍要进入章节" -- 2077
	end -- 2077
	local decision = self:drawConfirmDialog( -- 2078
		frame, -- 2079
		uiDraw, -- 2079
		uiInkDraw, -- 2079
		uiArt, -- 2079
		texts, -- 2079
		w, -- 2079
		h, -- 2079
		"自动存档失败", -- 2080
		"现在离开会丢失上次存档后的进度。", -- 2080
		label, -- 2080
		"留在游戏", -- 2080
		self.unsavedExitSel, -- 2081
		function(sel) -- 2081
			self.unsavedExitSel = sel -- 2081
		end -- 2081
	) -- 2081
	if decision ~= "none" then -- 2081
		self.unsavedExit = nil -- 2084
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 2085
		self:resetInput() -- 2086
	end -- 2086
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 2088
end -- 2071
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 2092
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 2104
	if #self.saveSlots == 0 then -- 2104
		self:refreshSaveSlots() -- 2106
	end -- 2106
	local slots = self.saveSlots -- 2108
	if self.saveSelected >= #slots then -- 2108
		self.saveSelected = 0 -- 2110
	end -- 2110
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 2110
		self:emitSound("back") -- 2114
		return backAction -- 2115
	end -- 2115
	uiDraw:drawRect( -- 2118
		Rect(0, 0, w, h), -- 2118
		Color(10, 12, 19, 208) -- 2118
	) -- 2118
	local target = getActiveTarget() -- 2120
	local ____opt_8 = getReleaseConfig() -- 2120
	local isPortableSave = (____opt_8 and ____opt_8.saveLayout) == "portable" -- 2121
	local portrait = isPortraitCanvas(w, h) -- 2122
	local pfr = computePortraitFrame(w, h, frame.safe) -- 2123
	local marginX = portrait and pfr.marginX or math.max( -- 2124
		96, -- 2124
		56 + math.max(frame.safe.left, frame.safe.right) -- 2124
	) -- 2124
	local topHeadY = portrait and pfr.topY or h - 58 - frame.safe.top * 0.35 -- 2125
	texts:put( -- 2126
		"lg", -- 2126
		fromPause and "存取档案" or "读取存档", -- 2126
		marginX, -- 2126
		topHeadY, -- 2126
		toColor(PALETTE.textBright), -- 2126
		0, -- 2126
		0.5, -- 2126
		"Left", -- 2126
		4, -- 2126
		0.98, -- 2126
		0.1 -- 2126
	) -- 2126
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or (isPortableSave and "便携目录 saves/ · 支持自动存档与三处独立槽位" or "本机存档 · 支持自动存档与三处独立槽位") -- 2127
	if portrait then -- 2127
		texts:put( -- 2133
			"xs", -- 2133
			subDesc, -- 2133
			marginX, -- 2133
			topHeadY - 28, -- 2133
			toColor(PALETTE.amberCore), -- 2133
			0, -- 2133
			0.5, -- 2133
			"Left", -- 2133
			1.2, -- 2133
			0.86, -- 2133
			0.08 -- 2133
		) -- 2133
	else -- 2133
		texts:put( -- 2135
			"xs", -- 2135
			subDesc, -- 2135
			marginX + 168, -- 2135
			topHeadY - 2, -- 2135
			toColor(PALETTE.amberCore), -- 2135
			0, -- 2135
			0.5, -- 2135
			"Left", -- 2135
			1.2, -- 2135
			0.86, -- 2135
			0.08 -- 2135
		) -- 2135
	end -- 2135
	drawHairline( -- 2137
		uiInkDraw, -- 2137
		uiArt, -- 2137
		"saves_top_line", -- 2137
		w * 0.5, -- 2137
		topHeadY - (portrait and 48 or 30), -- 2137
		w - marginX * 2, -- 2137
		PALETTE.silkDim, -- 2137
		0.6, -- 2137
		true, -- 2137
		2 -- 2137
	) -- 2137
	local panelW = portrait and w - marginX * 2 or math.min(880, w - marginX * 2) -- 2139
	local panelX = (w - panelW) * 0.5 -- 2140
	local cardGap = portrait and 14 or 16 -- 2141
	local footerBase = portrait and pfr.bottomY + 10 or 38 + frame.safe.bottom * 0.45 -- 2142
	local listTop = portrait and topHeadY - 66 or topHeadY - 58 -- 2143
	local listBottom = portrait and footerBase + 72 or 0 -- 2144
	local cardH = 92 -- 2145
	if portrait then -- 2145
		local avail = math.max(#slots * 104, listTop - listBottom) -- 2147
		cardH = math.max( -- 2148
			104, -- 2148
			math.min( -- 2148
				168, -- 2148
				math.floor((avail - cardGap * (#slots - 1)) / math.max(1, #slots)) -- 2148
			) -- 2148
		) -- 2148
	end -- 2148
	local cardsTotalH = #slots * cardH + math.max(0, #slots - 1) * cardGap -- 2150
	local cardsSlack = portrait and math.max(0, listTop - listBottom - cardsTotalH) or 0 -- 2151
	local firstTop = listTop - math.floor(cardsSlack * 0.5) -- 2152
	local cardBoxes = {} -- 2153
	local i = 0 -- 2154
	do -- 2154
		i = 0 -- 2155
		while i < #slots do -- 2155
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 2156
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 2157
			i = i + 1 -- 2155
		end -- 2155
	end -- 2155
	local function actionsForSlot(slot) -- 2160
		local acts = {} -- 2161
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 2161
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 2163
		end -- 2163
		if slot.exists then -- 2163
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 2166
		end -- 2166
		if slot.status ~= "missing" then -- 2166
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 2169
		end -- 2169
		return acts -- 2171
	end -- 2160
	if self.saveConfirmKind == "" then -- 2160
		local prevSel = self.saveSelected -- 2175
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 2176
		if self.saveSelected ~= prevSel then -- 2176
			self.saveActionSelected = 0 -- 2178
			self:emitSound("hover") -- 2179
		end -- 2179
	end -- 2179
	local function slotTitleOf(id) -- 2183
		if id == "auto" then -- 2183
			return "自动存档" -- 2184
		end -- 2184
		if id == 1 then -- 2184
			return "档案一" -- 2185
		end -- 2185
		if id == 2 then -- 2185
			return "档案二" -- 2186
		end -- 2186
		return "档案三" -- 2187
	end -- 2183
	local activeActionBoxes = {} -- 2190
	local activeActions = {} -- 2191
	do -- 2191
		i = 0 -- 2193
		while i < #slots do -- 2193
			local slot = slots[i + 1] -- 2194
			local box = cardBoxes[i + 1] -- 2195
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 2196
			local acts = actionsForSlot(slot) -- 2197
			if self.saveSelected == i then -- 2197
				activeActions = acts -- 2199
				if self.saveActionSelected >= #acts then -- 2199
					self.saveActionSelected = 0 -- 2201
				end -- 2201
			end -- 2201
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 2205
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 2206
			uiInkDraw:drawRect( -- 2207
				box, -- 2207
				cardBg, -- 2207
				active and 1.3 or 0.8, -- 2207
				toColor(cardBorder, active and 225 or 120) -- 2207
			) -- 2207
			local touchBtn = frame.mode == "touch" -- 2209
			local portraitBtnH = math.max( -- 2210
				32, -- 2210
				math.min( -- 2210
					touchBtn and 44 or 36, -- 2210
					math.floor(cardH * 0.28 + 0.5) -- 2210
				) -- 2210
			) -- 2210
			local portraitActY = box.y + 8 -- 2211
			local portraitTitleY = box.y + cardH - math.floor(cardH * 0.26 + 0.5) -- 2212
			local portraitPartsY = portrait and portraitActY + portraitBtnH + 14 or box.y + 26 -- 2213
			local dotY = portrait and portraitTitleY or box.y + box.height - 28 -- 2214
			if active then -- 2214
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 2216
				drawSilkRibbon( -- 2217
					uiDraw, -- 2217
					uiArt, -- 2217
					"save_rib_" .. tostring(i), -- 2217
					panelX + panelW * 0.5, -- 2217
					box.y + box.height * 0.5, -- 2217
					panelW + 10, -- 2217
					box.height - 6, -- 2217
					PALETTE.rougeSoft, -- 2217
					0.24 * breathe, -- 2217
					0 -- 2217
				) -- 2217
				drawBlossomDot( -- 2218
					uiInkDraw, -- 2218
					uiArt, -- 2218
					"save_dot_" .. tostring(i), -- 2218
					box.x + 22, -- 2218
					dotY, -- 2218
					13, -- 2218
					PALETTE.rouge, -- 2218
					0.96, -- 2218
					4 -- 2218
				) -- 2218
				fillRadialGlow( -- 2219
					uiGlow, -- 2219
					box.x + 22, -- 2219
					dotY, -- 2219
					18, -- 2219
					14, -- 2219
					toColor(PALETTE.rouge, 24 * breathe), -- 2219
					Color(182, 58, 56, 0), -- 2219
					10 -- 2219
				) -- 2219
			else -- 2219
				drawBlossomDot( -- 2221
					uiInkDraw, -- 2221
					uiArt, -- 2221
					"save_dot_" .. tostring(i), -- 2221
					box.x + 22, -- 2221
					dotY, -- 2221
					7, -- 2221
					PALETTE.silkDim, -- 2221
					0.48, -- 2221
					3 -- 2221
				) -- 2221
			end -- 2221
			local titleX = box.x + 44 -- 2224
			local titleY = portrait and portraitTitleY or box.y + box.height - 28 -- 2225
			local tagX = portrait and box.x + math.min(170, panelW * 0.36) or titleX + 118 -- 2226
			texts:put( -- 2227
				"md", -- 2227
				slotTitleOf(slot.id), -- 2227
				titleX, -- 2227
				titleY, -- 2227
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2227
				0, -- 2227
				0.5, -- 2227
				"Left", -- 2227
				2.2, -- 2227
				active and 1 or 0.88, -- 2227
				0.08 -- 2227
			) -- 2227
			if slot.exists then -- 2227
				local rt = themeOf(slot.roomKey) -- 2230
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 2231
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 2232
				texts:put( -- 2233
					"sm", -- 2233
					chapTag, -- 2233
					tagX, -- 2233
					titleY, -- 2233
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 2233
					0, -- 2233
					0.5, -- 2233
					"Left", -- 2233
					1.4, -- 2233
					0.94, -- 2233
					0.08 -- 2233
				) -- 2233
				local parts = {} -- 2235
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 2236
				local dur = formatPlayDuration(slot.playSeconds) -- 2237
				if dur ~= "" then -- 2237
					parts[#parts + 1] = "时长 " .. dur -- 2239
				end -- 2239
				local savedStr = formatSavedAt(slot.savedAt) -- 2241
				if savedStr ~= "" then -- 2241
					parts[#parts + 1] = "保存于 " .. savedStr -- 2243
				end -- 2243
				if slot.recovered then -- 2243
					parts[#parts + 1] = "备份恢复" -- 2246
				end -- 2246
				local partsStr = table.concat(parts, "   ·   ") -- 2248
				texts:put( -- 2249
					"xs", -- 2249
					portrait and fitVisualText(partsStr, panelW - 88, 15) or partsStr, -- 2249
					titleX, -- 2249
					portraitPartsY, -- 2249
					toColor(PALETTE.textDim), -- 2249
					0, -- 2249
					0.5, -- 2249
					"Left", -- 2249
					0.8, -- 2249
					0.88, -- 2249
					0.08 -- 2249
				) -- 2249
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 2249
				texts:put( -- 2251
					"sm", -- 2251
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 2251
					tagX, -- 2251
					titleY, -- 2251
					toColor(PALETTE.rouge), -- 2251
					0, -- 2251
					0.5, -- 2251
					"Left", -- 2251
					1.4, -- 2251
					0.94, -- 2251
					0.08 -- 2251
				) -- 2251
				texts:put( -- 2252
					"xs", -- 2252
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 2252
					titleX, -- 2252
					portraitPartsY, -- 2252
					toColor(PALETTE.textDim), -- 2252
					0, -- 2252
					0.5, -- 2252
					"Left", -- 2252
					0.8, -- 2252
					0.82, -- 2252
					0.08 -- 2252
				) -- 2252
			else -- 2252
				texts:put( -- 2254
					"sm", -- 2254
					"空档", -- 2254
					tagX, -- 2254
					titleY, -- 2254
					toColor(PALETTE.textDim), -- 2254
					0, -- 2254
					0.5, -- 2254
					"Left", -- 2254
					1.4, -- 2254
					0.72, -- 2254
					0.08 -- 2254
				) -- 2254
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and (portrait and "轻触下方「存入此档」保存当前进度" or "轻触右侧「存入此档」保存当前进度") or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. (portrait and " 或点下方「存入此档」保存进度" or " 或点右侧「存入此档」保存进度") or (portrait and "按回车或点击下方「存入此档」保存当前进度" or "按回车或点击右侧「存入此档」保存当前进度"))) or "游玩中可在暂歇菜单手动保存") -- 2255
				texts:put( -- 2264
					"xs", -- 2264
					emptyTip, -- 2264
					titleX, -- 2264
					portraitPartsY, -- 2264
					toColor(PALETTE.textDim), -- 2264
					0, -- 2264
					0.5, -- 2264
					"Left", -- 2264
					0.8, -- 2264
					0.7, -- 2264
					0.08 -- 2264
				) -- 2264
			end -- 2264
			local btnW = touchBtn and 102 or 88 -- 2268
			local btnH = touchBtn and 38 or 30 -- 2269
			local btnGap = touchBtn and 10 or 8 -- 2270
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 2271
			local actStartX = portrait and box.x + math.floor(panelW * 0.04 + 0.5) or box.x + box.width - 18 - totalActW -- 2272
			local actY = portrait and portraitActY or box.y + (box.height - btnH) * 0.5 -- 2275
			local portraitColW = math.floor((panelW - math.floor(panelW * 0.08 + 0.5) - 20) / 3) -- 2276
			local rowBtnBoxes = {} -- 2277
			local ai = 0 -- 2278
			do -- 2278
				ai = 0 -- 2279
				while ai < #acts do -- 2279
					local bx = Rect(portrait and actStartX + ai * (portraitColW + 10) or actStartX + ai * (btnW + btnGap), actY, portrait and portraitColW or btnW, portrait and portraitBtnH or btnH) -- 2280
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 2286
					local btnFocused = active and self.saveActionSelected == ai -- 2287
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 2288
					local highlight = btnFocused or btnHover -- 2289
					local isDel = acts[ai + 1].id == "delete" -- 2290
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 2291
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 2294
					uiInkDraw:drawRect( -- 2297
						bx, -- 2297
						bg, -- 2297
						1, -- 2297
						toColor(bd, highlight and 235 or 135) -- 2297
					) -- 2297
					texts:put( -- 2298
						"xs", -- 2299
						acts[ai + 1].zh, -- 2300
						bx.x + bx.width * 0.5, -- 2301
						bx.y + bx.height * 0.5, -- 2302
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 2303
						0.5, -- 2304
						0.5, -- 2305
						"Center", -- 2306
						0.8, -- 2307
						highlight and 1 or 0.86, -- 2308
						0.08 -- 2309
					) -- 2309
					ai = ai + 1 -- 2279
				end -- 2279
			end -- 2279
			if self.saveSelected == i then -- 2279
				activeActionBoxes = rowBtnBoxes -- 2313
			end -- 2313
			i = i + 1 -- 2193
		end -- 2193
	end -- 2193
	local backX = marginX -- 2317
	local backY = portrait and footerBase or 38 + frame.safe.bottom * 0.45 -- 2318
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 2319
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 2320
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 2321
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 2324
	drawSilkKeycap( -- 2325
		uiInkDraw, -- 2325
		texts, -- 2325
		backX, -- 2325
		backY + 4, -- 2325
		savesKeyW, -- 2325
		24, -- 2325
		savesBackKey, -- 2325
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 2325
		0.92, -- 2325
		backHover -- 2325
	) -- 2325
	texts:put( -- 2326
		"sm", -- 2326
		fromPause and "返回暂停" or "返回标题", -- 2326
		backX + savesKeyW + 12, -- 2326
		backY + 16, -- 2326
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 2326
		0, -- 2326
		0.5, -- 2326
		"Left", -- 2326
		1.8, -- 2326
		0.9, -- 2326
		0.08 -- 2326
	) -- 2326
	local savesRightHint = frame.mode == "touch" and (portrait and "轻触槽位或下方按钮操作" or "轻触槽位或右侧按钮操作") or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 2327
	if portrait then -- 2327
		texts:put( -- 2334
			"xs", -- 2334
			savesRightHint, -- 2334
			marginX, -- 2334
			backY + 46, -- 2334
			toColor(PALETTE.textDim), -- 2334
			0, -- 2334
			0.5, -- 2334
			"Left", -- 2334
			1.2, -- 2334
			0.78, -- 2334
			0.08 -- 2334
		) -- 2334
	else -- 2334
		texts:put( -- 2336
			"xs", -- 2336
			savesRightHint, -- 2336
			w - marginX, -- 2336
			backY + 16, -- 2336
			toColor(PALETTE.textDim), -- 2336
			1, -- 2336
			0.5, -- 2336
			"Right", -- 2336
			1.2, -- 2336
			0.78, -- 2336
			0.08 -- 2336
		) -- 2336
	end -- 2336
	if self.saveConfirmKind ~= "" then -- 2336
		local isDel = self.saveConfirmKind == "delete" -- 2340
		local dlgRes = self:drawConfirmDialog( -- 2341
			frame, -- 2342
			uiDraw, -- 2343
			uiInkDraw, -- 2344
			uiArt, -- 2345
			texts, -- 2346
			w, -- 2347
			h, -- 2348
			isDel and "删除存档" or "覆盖存档", -- 2349
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 2350
			isDel and "确认删除" or "确认覆盖", -- 2353
			"取消", -- 2354
			self.saveConfirmSel, -- 2355
			function(sel) -- 2356
				self.saveConfirmSel = sel -- 2357
			end -- 2356
		) -- 2356
		if dlgRes == "confirm" then -- 2356
			local kind = self.saveConfirmKind -- 2361
			local slotId = self.saveConfirmSlot -- 2362
			self.saveConfirmKind = "" -- 2363
			self:resetInput() -- 2364
			self:emitSound(kind == "delete" and "back" or "confirm") -- 2365
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 2366
		end -- 2366
		if dlgRes == "cancel" then -- 2366
			self.saveConfirmKind = "" -- 2369
			self:emitSound("back") -- 2370
			self:resetInput() -- 2371
		end -- 2371
		return {type = "none"} -- 2373
	end -- 2373
	if frame.click and backHover then -- 2373
		self:emitSound("back") -- 2377
		return backAction -- 2378
	end -- 2378
	if #activeActions > 0 then -- 2378
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 2382
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 2382
			self.saveActionSelected = hitAct -- 2384
			self:emitSound("hover") -- 2385
		end -- 2385
		if frame.keys.left then -- 2385
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 2388
			self:emitSound("hover") -- 2389
		elseif frame.keys.right then -- 2389
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 2391
			self:emitSound("hover") -- 2392
		end -- 2392
		local triggerIdx = -1 -- 2395
		if frame.click and hitAct >= 0 then -- 2395
			self.saveActionSelected = hitAct -- 2397
			triggerIdx = hitAct -- 2398
		elseif frame.keys.confirm then -- 2398
			triggerIdx = self.saveActionSelected -- 2400
		end -- 2400
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 2400
			local chosen = activeActions[triggerIdx + 1] -- 2404
			local slot = slots[self.saveSelected + 1] -- 2405
			if chosen.id == "load" then -- 2405
				self:emitSound("start") -- 2407
				self:resetInput() -- 2408
				return {type = "loadSlot", slot = slot.id} -- 2409
			end -- 2409
			if chosen.id == "save" then -- 2409
				if slot.status ~= "missing" then -- 2409
					self.saveConfirmKind = "overwrite" -- 2413
					self.saveConfirmSlot = slot.id -- 2414
					self.saveConfirmSel = 1 -- 2415
					self:emitSound("confirm") -- 2416
					self:resetInput() -- 2417
					return {type = "none"} -- 2418
				end -- 2418
				self:emitSound("confirm") -- 2420
				self:resetInput() -- 2421
				return {type = "saveSlot", slot = slot.id} -- 2422
			end -- 2422
			if chosen.id == "delete" then -- 2422
				self.saveConfirmKind = "delete" -- 2425
				self.saveConfirmSlot = slot.id -- 2426
				self.saveConfirmSel = 1 -- 2427
				self:emitSound("confirm") -- 2428
				self:resetInput() -- 2429
				return {type = "none"} -- 2430
			end -- 2430
		end -- 2430
	end -- 2430
	return {type = "none"} -- 2435
end -- 2092
function MenuRenderer.prototype.navigateChapter(self, cur, keys) -- 2438
	local entry = CHAPTERS[cur + 1] -- 2439
	if entry == nil then -- 2439
		return 0 -- 2441
	end -- 2441
	if keys.left then -- 2441
		if cur == COMMON_START then -- 2441
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 2441
				return MUSEUM_CHAPTER_IDX -- 2446
			end -- 2446
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 2448
		end -- 2448
		if cur == SOLDIER_START or cur == CHILD_START then -- 2448
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 2451
		end -- 2451
		if cur == MUSEUM_CHAPTER_IDX then -- 2451
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 2454
		end -- 2454
		return math.max(0, cur - 1) -- 2456
	end -- 2456
	if keys.right then -- 2456
		if cur == GATE_CHAPTER_IDX then -- 2456
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 2456
				return CHILD_START -- 2461
			end -- 2461
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 2463
		end -- 2463
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 2463
			self.lastEndingSelected = cur -- 2466
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 2467
		end -- 2467
		if cur == MUSEUM_CHAPTER_IDX then -- 2467
			return COMMON_START -- 2470
		end -- 2470
		return math.min(#CHAPTERS - 1, cur + 1) -- 2472
	end -- 2472
	if keys.down then -- 2472
		if entry.track == "common" then -- 2472
			local next = nearestOnTrack("soldier", entry.col) -- 2476
			return next >= 0 and next or cur -- 2477
		end -- 2477
		if entry.track == "soldier" then -- 2477
			local next = nearestOnTrack("child", entry.col) -- 2480
			return next >= 0 and next or cur -- 2481
		end -- 2481
		if entry.track == "extra" and CHILD_END_IDX >= 0 then -- 2481
			return CHILD_END_IDX -- 2484
		end -- 2484
		return cur -- 2486
	end -- 2486
	if keys.up then -- 2486
		if entry.track == "child" then -- 2486
			local next = nearestOnTrack("soldier", entry.col) -- 2490
			return next >= 0 and next or cur -- 2491
		end -- 2491
		if entry.track == "soldier" then -- 2491
			local next = nearestOnTrack("common", entry.col) -- 2494
			return next >= 0 and next or cur -- 2495
		end -- 2495
		if entry.track == "extra" and SOLDIER_END_IDX >= 0 then -- 2495
			return SOLDIER_END_IDX -- 2498
		end -- 2498
		return cur -- 2500
	end -- 2500
	return cur -- 2502
end -- 2438
function MenuRenderer.prototype.isSessionChapter(self, entry) -- 2505
	if not self.hasSession or self.sessionRoomKey == "" or entry.room.key ~= self.sessionRoomKey then -- 2505
		return false -- 2507
	end -- 2507
	if entry.zoneIdx ~= nil and entry.zoneIdx ~= 0 then -- 2507
		return false -- 2510
	end -- 2510
	if entry.route == nil then -- 2510
		return true -- 2513
	end -- 2513
	if self.sessionRoute == "" then -- 2513
		return entry.route == "child" -- 2516
	end -- 2516
	return entry.route == self.sessionRoute -- 2518
end -- 2505
function MenuRenderer.prototype.isEntryCleared(self, entry) -- 2521
	if entry.isMuseum then -- 2521
		return self.archiveMuseumSeen -- 2523
	end -- 2523
	if entry.isEnding and entry.route == "soldier" then -- 2523
		return self.archiveSoldierCleared -- 2526
	end -- 2526
	if entry.isEnding and entry.route == "child" then -- 2526
		return self.archiveChildCleared -- 2529
	end -- 2529
	return false -- 2531
end -- 2521
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2534
	if isPortraitCanvas(w, h) then -- 2534
		return self:drawChaptersPortrait( -- 2545
			frame, -- 2545
			uiDraw, -- 2545
			uiInkDraw, -- 2545
			uiArt, -- 2545
			uiGlow, -- 2545
			texts, -- 2545
			w, -- 2545
			h -- 2545
		) -- 2545
	end -- 2545
	if self.chapterMuseumConfirm then -- 2545
		local museumEntry = CHAPTERS[self.chapterSelected + 1] -- 2548
		if museumEntry == nil or not museumEntry.isMuseum then -- 2548
			self.chapterMuseumConfirm = false -- 2550
		else -- 2550
			local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2552
			local hiddenMsg = bothCleared and "这是隐藏关卡，是否直接进入体验？" or "这是双结局隐藏关卡，是否直接进入体验？" -- 2553
			local hiddenSub = bothCleared and "也可从正式序章旧井触发 · 章节试玩不写入正式档案" or "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案" -- 2556
			local dlgRes = self:drawConfirmDialog( -- 2559
				frame, -- 2560
				uiDraw, -- 2561
				uiInkDraw, -- 2562
				uiArt, -- 2563
				texts, -- 2564
				w, -- 2565
				h, -- 2566
				"进入隐藏关卡", -- 2567
				hiddenMsg, -- 2568
				"进入隐藏关", -- 2569
				"暂不进入", -- 2570
				self.chapterMuseumConfirmSel, -- 2571
				function(sel) -- 2572
					self.chapterMuseumConfirmSel = sel -- 2573
				end, -- 2572
				hiddenSub -- 2575
			) -- 2575
			if dlgRes == "confirm" then -- 2575
				self.chapterMuseumConfirm = false -- 2578
				self:emitSound("start") -- 2579
				self:resetInput() -- 2580
				return {type = "jump", roomIndex = museumEntry.roomIndex, route = museumEntry.route} -- 2581
			end -- 2581
			if dlgRes == "cancel" then -- 2581
				self.chapterMuseumConfirm = false -- 2588
				self:emitSound("back") -- 2589
				self:resetInput() -- 2590
			end -- 2590
			return {type = "none"} -- 2592
		end -- 2592
	end -- 2592
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 2596
	if frame.back or frame.rightClick then -- 2596
		self:emitSound("back") -- 2598
		return back -- 2599
	end -- 2599
	local layout = computeChapterLayout(w, h, frame.safe) -- 2602
	local stationBoxes = {} -- 2603
	local s = 0 -- 2604
	do -- 2604
		s = 0 -- 2605
		while s < #layout.stations do -- 2605
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 2606
			s = s + 1 -- 2605
		end -- 2605
	end -- 2605
	local prevSelected = self.chapterSelected -- 2609
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 2610
	local keys = frame.keys -- 2611
	if frame.click and hitStation >= 0 then -- 2611
		self.chapterSelected = hitStation -- 2613
	elseif keys.left or keys.right or keys.up or keys.down then -- 2613
		self.chapterSelected = self:navigateChapter(self.chapterSelected, keys) -- 2615
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 2615
		local step = frame.wheelY > 0.1 and -1 or 1 -- 2617
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 2618
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 2618
		self.chapterSelected = hitStation -- 2620
	end -- 2620
	if self.chapterSelected ~= prevSelected then -- 2620
		local ____opt_10 = CHAPTERS[self.chapterSelected + 1] -- 2620
		if ____opt_10 and ____opt_10.isEnding then -- 2620
			self.lastEndingSelected = self.chapterSelected -- 2624
		end -- 2624
		self:emitSound("hover") -- 2626
	end -- 2626
	uiDraw:drawRect( -- 2629
		Rect(0, 0, w, h), -- 2629
		Color(10, 12, 19, 206) -- 2629
	) -- 2629
	local marginX = layout.marginX -- 2631
	local topHeadY = h - 54 - frame.safe.top * 0.35 -- 2632
	texts:put( -- 2633
		"banner", -- 2633
		"选择章节", -- 2633
		marginX, -- 2633
		topHeadY, -- 2633
		toColor(PALETTE.textBright), -- 2633
		0, -- 2633
		0.5, -- 2633
		"Left", -- 2633
		4.5, -- 2633
		0.96, -- 2633
		0.1 -- 2633
	) -- 2633
	local badgeW = 114 -- 2636
	local badgeH = 24 -- 2637
	local badgeGap = 10 -- 2638
	local badgeY = topHeadY - 14 -- 2639
	local lampBadgeX = w - marginX - badgeW -- 2640
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 2641
	local function drawEndingBadge(bx, label, cleared, col) -- 2642
		uiInkDraw:drawRect( -- 2643
			Rect(bx, badgeY, badgeW, badgeH), -- 2644
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 2645
			cleared and 1.1 or 0.7, -- 2646
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 2647
		) -- 2647
		local dotX = bx + 14 -- 2649
		local dotY = badgeY + badgeH * 0.5 -- 2650
		if cleared then -- 2650
			drawDiamond( -- 2652
				uiInkDraw, -- 2652
				dotX, -- 2652
				dotY, -- 2652
				4.5, -- 2652
				toColor(col, 240) -- 2652
			) -- 2652
		else -- 2652
			drawDiamond( -- 2654
				uiInkDraw, -- 2654
				dotX, -- 2654
				dotY, -- 2654
				4.2, -- 2654
				Color(0, 0, 0, 0), -- 2654
				1, -- 2654
				toColor(PALETTE.silkDim, 140) -- 2654
			) -- 2654
		end -- 2654
		texts:put( -- 2656
			"xs", -- 2657
			label, -- 2658
			bx + 26, -- 2659
			dotY, -- 2660
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 2661
			0, -- 2662
			0.5, -- 2663
			"Left", -- 2664
			1, -- 2665
			cleared and 0.96 or 0.72, -- 2666
			0.08 -- 2667
		) -- 2667
	end -- 2642
	drawEndingBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan) -- 2670
	drawEndingBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber) -- 2671
	drawHairline( -- 2673
		uiInkDraw, -- 2673
		uiArt, -- 2673
		"chap_top_line", -- 2673
		w * 0.5, -- 2673
		topHeadY - 30, -- 2673
		w - marginX * 2, -- 2673
		PALETTE.silkDim, -- 2673
		0.58, -- 2673
		true, -- 2673
		2 -- 2673
	) -- 2673
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 2675
	local activeRoom = activeEntry.room -- 2676
	local theme = themeOf(activeRoom.key) -- 2677
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 2678
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 2679
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 2680
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 2681
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2682
	local museumHidden = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 2683
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素" -- 2684
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 2685
	local winX = layout.winX -- 2695
	local winY = layout.winY -- 2696
	local winW = layout.winW -- 2697
	local winH = layout.winH -- 2698
	local winBox = Rect(winX, winY, winW, winH) -- 2699
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 2700
	uiArt:tryPlace( -- 2702
		"ink_frame_mask", -- 2702
		"chap_win_shadow", -- 2702
		winX + winW * 0.5, -- 2702
		winY + winH * 0.5, -- 2702
		winW + 38, -- 2702
		winH + 30, -- 2702
		{ -- 2702
			color = toColor(PALETTE.inkVoid), -- 2703
			opacity = 0.88, -- 2703
			layer = -2 -- 2703
		} -- 2703
	) -- 2703
	local bgSlot = museumHidden and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key)) -- 2705
	local ____opt_12 = ASSET_SLOTS[bgSlot] -- 2705
	local slotAnchorY = ____opt_12 and ____opt_12.anchorY or 0 -- 2708
	local artH = winH - 8 -- 2709
	uiArt:tryPlace( -- 2710
		bgSlot, -- 2710
		"chap_win_art", -- 2710
		winX + winW * 0.5, -- 2710
		winY + 4 + artH * slotAnchorY, -- 2710
		winW - 8, -- 2710
		artH, -- 2710
		{opacity = museumHidden and 0.62 or 0.94, layer = -1} -- 2710
	) -- 2710
	fillVGradRect( -- 2713
		uiInkDraw, -- 2713
		winX, -- 2713
		winY, -- 2713
		winW, -- 2713
		56, -- 2713
		Color(10, 12, 19, 210), -- 2713
		Color(10, 12, 19, 0) -- 2713
	) -- 2713
	fillVGradRect( -- 2714
		uiInkDraw, -- 2714
		winX, -- 2714
		winY + winH - 42, -- 2714
		winW, -- 2714
		42, -- 2714
		Color(10, 12, 19, 0), -- 2714
		Color(10, 12, 19, 155) -- 2714
	) -- 2714
	fillHGradRect( -- 2715
		uiInkDraw, -- 2715
		winX, -- 2715
		winY, -- 2715
		30, -- 2715
		winH, -- 2715
		Color(10, 12, 19, 130), -- 2715
		Color(10, 12, 19, 0) -- 2715
	) -- 2715
	fillHGradRect( -- 2716
		uiInkDraw, -- 2716
		winX + winW - 30, -- 2716
		winY, -- 2716
		30, -- 2716
		winH, -- 2716
		Color(10, 12, 19, 0), -- 2716
		Color(10, 12, 19, 130) -- 2716
	) -- 2716
	drawFiligreeCorners( -- 2717
		uiInkDraw, -- 2717
		uiArt, -- 2717
		"chap_win_frame", -- 2717
		winX, -- 2717
		winY, -- 2717
		winW, -- 2717
		winH, -- 2717
		winHover and PALETTE.textBright or trackAccent, -- 2717
		winHover and 0.92 or 0.72, -- 2717
		30, -- 2717
		true, -- 2717
		3 -- 2717
	) -- 2717
	texts:put( -- 2719
		"xs", -- 2720
		((((activeEntry.actCodeOverride or theme.actCode) .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 2721
		winX + 18, -- 2722
		winY + 20, -- 2723
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid), -- 2724
		0, -- 2725
		0.5, -- 2726
		"Left", -- 2727
		1.4, -- 2728
		0.94, -- 2729
		0.08 -- 2730
	) -- 2730
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 2734
	local isCleared = self:isEntryCleared(activeEntry) -- 2735
	local winStatusLabel = "" -- 2736
	local winStatusCol = PALETTE.silkLine -- 2737
	if isCurrentSess then -- 2737
		winStatusLabel = "当前存档" -- 2739
		winStatusCol = PALETTE.cyanCore -- 2740
	elseif museumHidden then -- 2740
		winStatusLabel = bothCleared and "旧井可启" or "隐藏关卡" -- 2742
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 2743
	elseif isCleared then -- 2743
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 2745
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 2746
	end -- 2746
	if winStatusLabel ~= "" then -- 2746
		local stW = math.max( -- 2749
			76, -- 2749
			visualTextWidth(winStatusLabel, 15) + 22 -- 2749
		) -- 2749
		local stX = winX + winW - stW - 14 -- 2750
		local stY = winY + winH - 34 -- 2751
		uiInkDraw:drawRect( -- 2752
			Rect(stX, stY, stW, 22), -- 2752
			Color(12, 16, 24, 210), -- 2752
			0.9, -- 2752
			toColor(winStatusCol, 200) -- 2752
		) -- 2752
		texts:put( -- 2753
			"xs", -- 2753
			winStatusLabel, -- 2753
			stX + stW * 0.5, -- 2753
			stY + 11, -- 2753
			toColor(winStatusCol), -- 2753
			0.5, -- 2753
			0.5, -- 2753
			"Center", -- 2753
			1, -- 2753
			0.96, -- 2753
			0.06 -- 2753
		) -- 2753
	end -- 2753
	local infoX = winX + winW + 36 -- 2756
	local infoW = math.max(260, w - marginX - infoX) -- 2757
	local infoCenterY = winY + winH * 0.5 -- 2758
	drawMistCurve( -- 2759
		uiArt, -- 2759
		"chap_info_mist", -- 2759
		infoX + infoW * 0.5, -- 2759
		infoCenterY + 34, -- 2759
		math.min(440, infoW + 20), -- 2759
		82, -- 2759
		trackAccent, -- 2759
		0.22, -- 2759
		-1 -- 2759
	) -- 2759
	local volTagY = winY + winH - 16 -- 2761
	texts:put( -- 2762
		"xs", -- 2762
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 2762
		infoX, -- 2762
		volTagY, -- 2762
		toColor(trackAccent), -- 2762
		0, -- 2762
		0.5, -- 2762
		"Left", -- 2762
		2, -- 2762
		0.95, -- 2762
		0.08 -- 2762
	) -- 2762
	local sep = " · " -- 2765
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 2766
	local titleY = winY + winH - 60 -- 2767
	if sIdx > 0 then -- 2767
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 2769
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 2770
		local xlLW = visualTextWidth(leftPart, 44) -- 2771
		local xlRW = visualTextWidth(rightPart, 44) -- 2772
		local useXl = xlLW + xlRW + 40 <= infoW -- 2773
		local titleBucket = useXl and "xl" or "lg" -- 2774
		local lw = useXl and xlLW or visualTextWidth(leftPart, 28) -- 2775
		local dotGap = useXl and 18 or 13 -- 2776
		texts:put( -- 2777
			titleBucket, -- 2777
			leftPart, -- 2777
			infoX, -- 2777
			titleY, -- 2777
			toColor(PALETTE.textBright), -- 2777
			0, -- 2777
			0.5, -- 2777
			"Left", -- 2777
			useXl and 1.8 or 1.4, -- 2777
			1, -- 2777
			0.1 -- 2777
		) -- 2777
		drawBlossomDot( -- 2778
			uiInkDraw, -- 2778
			uiArt, -- 2778
			"chap_title_dot", -- 2778
			infoX + lw + dotGap, -- 2778
			titleY - 1, -- 2778
			useXl and 11 or 8, -- 2778
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 2778
			0.92, -- 2778
			4 -- 2778
		) -- 2778
		texts:put( -- 2779
			titleBucket, -- 2779
			rightPart, -- 2779
			infoX + lw + dotGap * 2, -- 2779
			titleY, -- 2779
			toColor(PALETTE.textBright), -- 2779
			0, -- 2779
			0.5, -- 2779
			"Left", -- 2779
			useXl and 1.8 or 1.4, -- 2779
			1, -- 2779
			0.1 -- 2779
		) -- 2779
	else -- 2779
		local useXl = visualTextWidth(activeTitleZh, 44) <= infoW -- 2781
		texts:put( -- 2782
			useXl and "xl" or "lg", -- 2782
			activeTitleZh, -- 2782
			infoX, -- 2782
			titleY, -- 2782
			toColor(PALETTE.textBright), -- 2782
			0, -- 2782
			0.5, -- 2782
			"Left", -- 2782
			1.8, -- 2782
			1, -- 2782
			0.1 -- 2782
		) -- 2782
	end -- 2782
	local divY = titleY - 30 -- 2785
	drawHairline( -- 2786
		uiInkDraw, -- 2786
		uiArt, -- 2786
		"chap_info_line", -- 2786
		infoX + math.min(210, infoW * 0.5), -- 2786
		divY, -- 2786
		math.min(420, infoW), -- 2786
		PALETTE.silkDim, -- 2786
		0.56, -- 2786
		false, -- 2786
		2 -- 2786
	) -- 2786
	local whisperY = divY - 24 -- 2788
	local displayWhisper = museumHidden and (bothCleared and "双结局已成，序章旧井微光已现，亦可由此入关。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 2789
	texts:put( -- 2792
		"sm", -- 2792
		displayWhisper, -- 2792
		infoX, -- 2792
		whisperY, -- 2792
		toColor(PALETTE.textMid), -- 2792
		0, -- 2792
		0.5, -- 2792
		"Left", -- 2792
		0.6, -- 2792
		0.95, -- 2792
		0.08 -- 2792
	) -- 2792
	local ruleY = whisperY - 28 -- 2794
	local ruleText = activeEntry.ruleHint or "" -- 2795
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 2796
	if activeEntry.isMuseum then -- 2796
		if self.archiveMuseumSeen then -- 2796
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 2805
			ruleCol = PALETTE.emerald -- 2806
		elseif bothCleared then -- 2806
			ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。" -- 2808
			ruleCol = PALETTE.amber -- 2809
		else -- 2809
			ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。" -- 2811
			ruleCol = PALETTE.amberDim -- 2812
		end -- 2812
	end -- 2812
	if ruleText ~= "" then -- 2812
		texts:put( -- 2816
			"xs", -- 2816
			ruleText, -- 2816
			infoX, -- 2816
			ruleY, -- 2816
			toColor(ruleCol), -- 2816
			0, -- 2816
			0.5, -- 2816
			"Left", -- 2816
			0.4, -- 2816
			0.94, -- 2816
			0.08 -- 2816
		) -- 2816
	end -- 2816
	local presetClicked = false -- 2820
	local isGateHub = activeEntry.isHub == true -- 2821
	local goY = winY + 8 -- 2822
	local goH = 40 -- 2823
	if isGateHub then -- 2823
		local presetY = goY + goH + 14 -- 2825
		local presetH = 28 -- 2826
		local lblW = 70 -- 2827
		local pillGap = 10 -- 2828
		local keyHintW = frame.mode == "touch" and 0 or 72 -- 2829
		local pillW = math.min( -- 2830
			186, -- 2830
			math.max( -- 2830
				132, -- 2830
				math.floor((infoW - lblW - pillGap * 2 - keyHintW) / 2) -- 2830
			) -- 2830
		) -- 2830
		local pill0X = infoX + lblW + 6 -- 2831
		local pill1X = pill0X + pillW + pillGap -- 2832
		local pillBoxes = { -- 2833
			Rect(pill0X, presetY, pillW, presetH), -- 2833
			Rect(pill1X, presetY, pillW, presetH) -- 2833
		} -- 2833
		if frame.prevTab or frame.nextTab then -- 2833
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 2836
			self:emitSound("toggle") -- 2837
		end -- 2837
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 2839
		if hitPreset >= 0 then -- 2839
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 2841
			if self.gatePreviewPreset ~= nextPreset then -- 2841
				self.gatePreviewPreset = nextPreset -- 2843
				self:emitSound("toggle") -- 2844
			end -- 2844
			presetClicked = true -- 2846
		end -- 2846
		texts:put( -- 2849
			"xs", -- 2849
			"起手血量", -- 2849
			infoX, -- 2849
			presetY + presetH * 0.5, -- 2849
			toColor(PALETTE.textMid), -- 2849
			0, -- 2849
			0.5, -- 2849
			"Left", -- 2849
			0.8, -- 2849
			0.9, -- 2849
			0.08 -- 2849
		) -- 2849
		local function drawPresetPill(box, label, selected, col) -- 2851
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 2852
			uiInkDraw:drawRect( -- 2853
				box, -- 2854
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 2855
				selected and 1.3 or 0.8, -- 2856
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 2857
			) -- 2857
			texts:put( -- 2859
				"xs", -- 2860
				label, -- 2861
				box.x + box.width * 0.5, -- 2862
				box.y + box.height * 0.5, -- 2863
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 2864
				0.5, -- 2865
				0.5, -- 2866
				"Center", -- 2867
				0.6, -- 2868
				selected and 1 or 0.8, -- 2869
				0.08 -- 2870
			) -- 2870
		end -- 2851
		drawPresetPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan) -- 2873
		drawPresetPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber) -- 2874
		if frame.mode ~= "touch" and pill1X + pillW + 64 <= infoX + infoW then -- 2874
			local toggleHint = frame.mode == "gamepad" and "LB/RB" or "Q/E 切换" -- 2876
			texts:put( -- 2877
				"xs", -- 2877
				toggleHint, -- 2877
				pill1X + pillW + 10, -- 2877
				presetY + presetH * 0.5, -- 2877
				toColor(PALETTE.textDim), -- 2877
				0, -- 2877
				0.5, -- 2877
				"Left", -- 2877
				0.6, -- 2877
				0.72, -- 2877
				0.06 -- 2877
			) -- 2877
		end -- 2877
	end -- 2877
	local goX = infoX -- 2881
	local goW = museumHidden and 228 or 206 -- 2882
	local goBox = Rect(goX, goY, goW, goH) -- 2883
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 2884
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2885
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 2886
	local goLabel = museumHidden and "进入隐藏关" or (activeEntry.isMuseum and "重温西厅" or "入此卷章") -- 2887
	local goRibbonW = museumHidden and 260 or 238 -- 2888
	local goRibbonX = goX + (museumHidden and 112 or 100) -- 2889
	local goLineW = museumHidden and 206 or 184 -- 2890
	local goLineX = goX + (museumHidden and 102 or 90) -- 2891
	local goTagX = goX + (museumHidden and 168 or 152) -- 2892
	local goDotCol = museumHidden and PALETTE.amber or PALETTE.rouge -- 2893
	local goRibCol = museumHidden and (goHover and PALETTE.amber or PALETTE.amberDim) or (goHover and PALETTE.rouge or PALETTE.rougeSoft) -- 2894
	drawSilkRibbon( -- 2897
		uiDraw, -- 2897
		uiArt, -- 2897
		"chap_go_rib", -- 2897
		goRibbonX, -- 2897
		goY + goH * 0.5, -- 2897
		goRibbonW, -- 2897
		38, -- 2897
		goRibCol, -- 2897
		(goHover and 0.68 or 0.46) * breathe, -- 2897
		0 -- 2897
	) -- 2897
	drawHairline( -- 2898
		uiInkDraw, -- 2898
		uiArt, -- 2898
		"chap_go_line", -- 2898
		goLineX, -- 2898
		goY + 3, -- 2898
		goLineW, -- 2898
		PALETTE.silkLine, -- 2898
		goHover and 0.68 or 0.4, -- 2898
		false, -- 2898
		2 -- 2898
	) -- 2898
	drawBlossomDot( -- 2899
		uiInkDraw, -- 2899
		uiArt, -- 2899
		"chap_go_dot", -- 2899
		goX + 14, -- 2899
		goY + goH * 0.5, -- 2899
		14, -- 2899
		goDotCol, -- 2899
		0.96, -- 2899
		4 -- 2899
	) -- 2899
	texts:put( -- 2900
		"md", -- 2900
		goLabel, -- 2900
		goX + 34, -- 2900
		goY + goH * 0.5, -- 2900
		toColor(PALETTE.textBright), -- 2900
		0, -- 2900
		0.5, -- 2900
		"Left", -- 2900
		3.4, -- 2900
		1, -- 2900
		0.1 -- 2900
	) -- 2900
	texts:put( -- 2901
		"xs", -- 2901
		chapConfirmTag, -- 2901
		goTagX, -- 2901
		goY + goH * 0.5, -- 2901
		toColor(PALETTE.textDim), -- 2901
		0, -- 2901
		0.5, -- 2901
		"Left", -- 2901
		1, -- 2901
		0.82, -- 2901
		0.08 -- 2901
	) -- 2901
	local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 2902
	if goX + goW + 170 <= infoX + infoW then -- 2902
		texts:put( -- 2906
			"xs", -- 2906
			previewHint, -- 2906
			goX + goW + 18, -- 2906
			goY + goH * 0.5, -- 2906
			toColor(PALETTE.textDim), -- 2906
			0, -- 2906
			0.5, -- 2906
			"Left", -- 2906
			0.6, -- 2906
			0.78, -- 2906
			0.08 -- 2906
		) -- 2906
	end -- 2906
	local veilCenterY = layout.veilY + layout.veilH * 0.5 -- 2910
	drawSilkVeil( -- 2911
		uiDraw, -- 2911
		uiArt, -- 2911
		"chap_track_veil", -- 2911
		w * 0.5, -- 2911
		veilCenterY, -- 2911
		w - marginX * 1.1, -- 2911
		layout.veilH, -- 2911
		PALETTE.inkWash, -- 2911
		0.78, -- 2911
		-2 -- 2911
	) -- 2911
	drawHairline( -- 2912
		uiInkDraw, -- 2912
		uiArt, -- 2912
		"chap_map_top", -- 2912
		w * 0.5, -- 2912
		layout.veilY + layout.veilH - 1, -- 2912
		w - marginX * 1.4, -- 2912
		PALETTE.silkDim, -- 2912
		0.28, -- 2912
		false, -- 2912
		1 -- 2912
	) -- 2912
	drawHairline( -- 2913
		uiInkDraw, -- 2913
		uiArt, -- 2913
		"chap_map_bot", -- 2913
		w * 0.5, -- 2913
		layout.veilY + 1, -- 2913
		w - marginX * 1.4, -- 2913
		PALETTE.silkDim, -- 2913
		0.28, -- 2913
		false, -- 2913
		1 -- 2913
	) -- 2913
	local row0Y = layout.rowY[1] -- 2915
	local row1Y = layout.rowY[2] -- 2916
	local row2Y = layout.rowY[3] -- 2917
	local spineX = layout.spineX -- 2918
	local trackX0 = layout.trackX0 -- 2919
	local trackX1 = layout.trackX1 -- 2920
	local conduitY = layout.conduitY -- 2921
	local soldierHighlight = activeEntry.track == "soldier" or isGateHub and self.gatePreviewPreset == "full" -- 2923
	local childHighlight = activeEntry.track == "child" or isGateHub and self.gatePreviewPreset == "injured" -- 2924
	local commonAlpha = activeEntry.track == "common" and 195 or 135 -- 2925
	local soldierAlpha = soldierHighlight and 225 or 125 -- 2926
	local childAlpha = childHighlight and 225 or 125 -- 2927
	local forkAlpha = isGateHub and 225 or 165 -- 2928
	local function drawTrackHeader(y, title, sub, col, bright) -- 2931
		uiInkDraw:drawRect( -- 2932
			Rect(layout.headerX, y - 16, 3, 32), -- 2933
			toColor(col, bright and 235 or 135) -- 2934
		) -- 2934
		texts:put( -- 2936
			"sm", -- 2936
			title, -- 2936
			layout.headerX + 12, -- 2936
			y + 7, -- 2936
			toColor(bright and PALETTE.textBright or col), -- 2936
			0, -- 2936
			0.5, -- 2936
			"Left", -- 2936
			1.4, -- 2936
			bright and 0.98 or 0.84, -- 2936
			0.08 -- 2936
		) -- 2936
		texts:put( -- 2937
			"xs", -- 2937
			sub, -- 2937
			layout.headerX + 12, -- 2937
			y - 12, -- 2937
			toColor(bright and col or PALETTE.textDim), -- 2937
			0, -- 2937
			0.5, -- 2937
			"Left", -- 2937
			0.4, -- 2937
			bright and 0.94 or 0.78, -- 2937
			0.08 -- 2937
		) -- 2937
	end -- 2931
	drawTrackHeader( -- 2939
		row0Y, -- 2939
		"共通篇", -- 2939
		"2D 像素 · 血量继承", -- 2939
		PALETTE.silkLine, -- 2939
		activeEntry.track == "common" -- 2939
	) -- 2939
	drawTrackHeader( -- 2940
		row1Y, -- 2940
		"双人同行线", -- 2940
		"满血 ≥80% · 2D 像素", -- 2940
		PALETTE.cyan, -- 2940
		soldierHighlight -- 2940
	) -- 2940
	drawTrackHeader( -- 2941
		row2Y, -- 2941
		"小满独行线", -- 2941
		"受伤 <80% · 真 3D", -- 2941
		PALETTE.amber, -- 2941
		childHighlight -- 2941
	) -- 2941
	uiInkDraw:drawSegment( -- 2944
		Vec2(trackX0, row0Y), -- 2944
		Vec2(trackX1, row0Y), -- 2944
		1.15, -- 2944
		toColor(PALETTE.silkLine, commonAlpha) -- 2944
	) -- 2944
	local forkCol = toColor(PALETTE.rouge, forkAlpha) -- 2947
	uiInkDraw:drawSegment( -- 2948
		Vec2(trackX1, row0Y - 12), -- 2948
		Vec2(trackX1, conduitY), -- 2948
		1.15, -- 2948
		forkCol -- 2948
	) -- 2948
	drawChevron( -- 2949
		uiInkDraw, -- 2949
		trackX1, -- 2949
		(row0Y - 12 + conduitY) * 0.5, -- 2949
		7, -- 2949
		0, -- 2949
		-1, -- 2949
		1, -- 2949
		forkCol -- 2949
	) -- 2949
	local midConduitX = (spineX + trackX1) * 0.5 -- 2950
	local conduitGapHalf = 88 -- 2951
	if midConduitX - conduitGapHalf > spineX + 12 then -- 2951
		uiInkDraw:drawSegment( -- 2953
			Vec2(trackX1, conduitY), -- 2953
			Vec2(midConduitX + conduitGapHalf, conduitY), -- 2953
			1.1, -- 2953
			forkCol -- 2953
		) -- 2953
		uiInkDraw:drawSegment( -- 2954
			Vec2(midConduitX - conduitGapHalf, conduitY), -- 2954
			Vec2(spineX, conduitY), -- 2954
			1.1, -- 2954
			forkCol -- 2954
		) -- 2954
		drawChevron( -- 2955
			uiInkDraw, -- 2955
			(trackX1 + midConduitX + conduitGapHalf) * 0.5, -- 2955
			conduitY, -- 2955
			7, -- 2955
			-1, -- 2955
			0, -- 2955
			1, -- 2955
			forkCol -- 2955
		) -- 2955
		drawChevron( -- 2956
			uiInkDraw, -- 2956
			(spineX + midConduitX - conduitGapHalf) * 0.5, -- 2956
			conduitY, -- 2956
			7, -- 2956
			-1, -- 2956
			0, -- 2956
			1, -- 2956
			forkCol -- 2956
		) -- 2956
	else -- 2956
		uiInkDraw:drawSegment( -- 2958
			Vec2(trackX1, conduitY), -- 2958
			Vec2(spineX, conduitY), -- 2958
			1.1, -- 2958
			forkCol -- 2958
		) -- 2958
	end -- 2958
	texts:put( -- 2960
		"xs", -- 2960
		"城门 80% 血量分线", -- 2960
		midConduitX, -- 2960
		conduitY, -- 2960
		toColor(isGateHub and PALETTE.crimsonCore or PALETTE.rouge), -- 2960
		0.5, -- 2960
		0.5, -- 2960
		"Center", -- 2960
		1, -- 2960
		isGateHub and 0.98 or 0.86, -- 2960
		0.08 -- 2960
	) -- 2960
	drawDiamond( -- 2961
		uiInkDraw, -- 2961
		spineX, -- 2961
		conduitY, -- 2961
		4.2, -- 2961
		toColor(PALETTE.rouge, forkAlpha) -- 2961
	) -- 2961
	local soldierLineCol = toColor(PALETTE.cyan, soldierAlpha) -- 2964
	uiInkDraw:drawSegment( -- 2965
		Vec2(spineX, conduitY - 4), -- 2965
		Vec2(spineX, row1Y), -- 2965
		1.15, -- 2965
		soldierLineCol -- 2965
	) -- 2965
	uiInkDraw:drawSegment( -- 2966
		Vec2(spineX, row1Y), -- 2966
		Vec2(trackX1, row1Y), -- 2966
		1.15, -- 2966
		soldierLineCol -- 2966
	) -- 2966
	drawChevron( -- 2967
		uiInkDraw, -- 2967
		spineX + 18, -- 2967
		row1Y, -- 2967
		7, -- 2967
		1, -- 2967
		0, -- 2967
		1, -- 2967
		soldierLineCol -- 2967
	) -- 2967
	local childLineCol = toColor(PALETTE.amber, childAlpha) -- 2970
	uiInkDraw:drawSegment( -- 2971
		Vec2(spineX, row1Y - 2), -- 2971
		Vec2(spineX, row2Y), -- 2971
		1.15, -- 2971
		childLineCol -- 2971
	) -- 2971
	uiInkDraw:drawSegment( -- 2972
		Vec2(spineX, row2Y), -- 2972
		Vec2(trackX1, row2Y), -- 2972
		1.15, -- 2972
		childLineCol -- 2972
	) -- 2972
	drawChevron( -- 2973
		uiInkDraw, -- 2973
		spineX + 18, -- 2973
		row2Y, -- 2973
		7, -- 2973
		1, -- 2973
		0, -- 2973
		1, -- 2973
		childLineCol -- 2973
	) -- 2973
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 195 or (bothCleared and 165 or 105)) -- 2976
	drawDashedSegment( -- 2980
		uiInkDraw, -- 2980
		trackX1 + 12, -- 2980
		row1Y, -- 2980
		layout.joinX, -- 2980
		row1Y, -- 2980
		0.95, -- 2980
		museumLineCol, -- 2980
		5, -- 2980
		4 -- 2980
	) -- 2980
	drawDashedSegment( -- 2981
		uiInkDraw, -- 2981
		trackX1 + 12, -- 2981
		row2Y, -- 2981
		layout.joinX, -- 2981
		row2Y, -- 2981
		0.95, -- 2981
		museumLineCol, -- 2981
		5, -- 2981
		4 -- 2981
	) -- 2981
	drawDashedSegment( -- 2982
		uiInkDraw, -- 2982
		layout.joinX, -- 2982
		row1Y, -- 2982
		layout.joinX, -- 2982
		row2Y, -- 2982
		0.95, -- 2982
		museumLineCol, -- 2982
		5, -- 2982
		4 -- 2982
	) -- 2982
	drawDashedSegment( -- 2983
		uiInkDraw, -- 2983
		layout.joinX, -- 2983
		layout.museumY, -- 2983
		layout.museumX - 13, -- 2983
		layout.museumY, -- 2983
		0.95, -- 2983
		museumLineCol, -- 2983
		5, -- 2983
		4 -- 2983
	) -- 2983
	drawChevron( -- 2984
		uiInkDraw, -- 2984
		layout.museumX - 18, -- 2984
		layout.museumY, -- 2984
		6.5, -- 2984
		1, -- 2984
		0, -- 2984
		0.95, -- 2984
		museumLineCol -- 2984
	) -- 2984
	local i = 0 -- 2987
	do -- 2987
		i = 0 -- 2988
		while i < #CHAPTERS do -- 2988
			local st = layout.stations[i + 1] -- 2989
			local sx = st.x -- 2990
			local sy = st.y -- 2991
			local entry = CHAPTERS[i + 1] -- 2992
			local rt = themeOf(entry.room.key) -- 2993
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 2994
			local active = self.chapterSelected == i -- 2995
			local cleared = self:isEntryCleared(entry) -- 2996
			local isSess = self:isSessionChapter(entry) -- 2997
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 2998
			if isSess and not active then -- 2998
				uiArt:tryPlace( -- 3009
					"ink_enso_fine", -- 3009
					"chap_st_sess_" .. tostring(i), -- 3009
					sx, -- 3009
					sy, -- 3009
					24, -- 3009
					24, -- 3009
					{ -- 3009
						color = toColor(PALETTE.cyanCore), -- 3010
						opacity = 0.52 + 0.2 * math.sin(self.time * 3), -- 3010
						layer = 2 -- 3010
					} -- 3010
				) -- 3010
			end -- 3010
			if active then -- 3010
				fillRadialGlow( -- 3015
					uiGlow, -- 3015
					sx, -- 3015
					sy, -- 3015
					25, -- 3015
					25, -- 3015
					toColor(PALETTE.rouge, 38 * breathe), -- 3015
					Color(182, 58, 56, 0), -- 3015
					12 -- 3015
				) -- 3015
				uiArt:tryPlace( -- 3016
					"ink_enso_fine", -- 3016
					"chap_st_ring_" .. tostring(i), -- 3016
					sx, -- 3016
					sy, -- 3016
					31, -- 3016
					31, -- 3016
					{ -- 3016
						color = toColor(PALETTE.silkLine), -- 3017
						opacity = 0.82, -- 3017
						angle = self.time * 18, -- 3017
						layer = 3 -- 3017
					} -- 3017
				) -- 3017
				if entry.isHub or entry.isMuseum then -- 3017
					drawDiamond( -- 3020
						uiInkDraw, -- 3020
						sx, -- 3020
						sy, -- 3020
						8.5, -- 3020
						toColor(PALETTE.rouge, 245), -- 3020
						1.3, -- 3020
						toColor(PALETTE.textBright, 220) -- 3020
					) -- 3020
				else -- 3020
					drawBlossomDot( -- 3022
						uiInkDraw, -- 3022
						uiArt, -- 3022
						"chap_st_dot_" .. tostring(i), -- 3022
						sx, -- 3022
						sy, -- 3022
						16, -- 3022
						PALETTE.rouge, -- 3022
						0.98, -- 3022
						4 -- 3022
					) -- 3022
				end -- 3022
			elseif entry.isHub then -- 3022
				fillRadialGlow( -- 3025
					uiGlow, -- 3025
					sx, -- 3025
					sy, -- 3025
					18, -- 3025
					18, -- 3025
					toColor(PALETTE.rouge, 24 * breathe), -- 3025
					Color(182, 58, 56, 0), -- 3025
					10 -- 3025
				) -- 3025
				drawDiamond( -- 3026
					uiInkDraw, -- 3026
					sx, -- 3026
					sy, -- 3026
					8.2, -- 3026
					Color(26, 14, 18, 240), -- 3026
					1.4, -- 3026
					toColor(PALETTE.rouge, 235) -- 3026
				) -- 3026
				drawDiamond( -- 3027
					uiInkDraw, -- 3027
					sx, -- 3027
					sy, -- 3027
					3.6, -- 3027
					toColor(PALETTE.crimsonCore, 235) -- 3027
				) -- 3027
			elseif entry.isMuseum then -- 3027
				local hiddenNode = not self.archiveMuseumSeen -- 3029
				drawDiamond( -- 3030
					uiInkDraw, -- 3031
					sx, -- 3032
					sy, -- 3033
					8, -- 3034
					hiddenNode and Color(14, 18, 26, 225) or toColor(PALETTE.emerald, 195), -- 3035
					1.3, -- 3036
					toColor(baseCol, hiddenNode and (bothCleared and 225 or 175) or 235) -- 3037
				) -- 3037
				drawDiamond( -- 3039
					uiInkDraw, -- 3040
					sx, -- 3041
					sy, -- 3042
					3.2, -- 3043
					toColor(hiddenNode and (bothCleared and PALETTE.amberCore or PALETTE.amberDim) or PALETTE.textBright, hiddenNode and (bothCleared and 225 or 185) or 225) -- 3044
				) -- 3044
			elseif entry.isEnding then -- 3044
				if cleared then -- 3044
					fillRadialGlow( -- 3048
						uiGlow, -- 3048
						sx, -- 3048
						sy, -- 3048
						18, -- 3048
						18, -- 3048
						toColor(baseCol, 28 * breathe), -- 3048
						Color(baseCol.r, baseCol.g, baseCol.b, 0), -- 3048
						10 -- 3048
					) -- 3048
				end -- 3048
				uiArt:tryPlace( -- 3050
					"ink_enso_fine", -- 3050
					"chap_st_ring_" .. tostring(i), -- 3050
					sx, -- 3050
					sy, -- 3050
					21, -- 3050
					21, -- 3050
					{ -- 3050
						color = toColor(baseCol), -- 3051
						opacity = cleared and 0.94 or 0.72, -- 3051
						layer = 3 -- 3051
					} -- 3051
				) -- 3051
				drawDiamond( -- 3053
					uiInkDraw, -- 3054
					sx, -- 3055
					sy, -- 3056
					5.4, -- 3057
					cleared and toColor(baseCol, 240) or Color(16, 20, 30, 230), -- 3058
					1.1, -- 3059
					toColor(baseCol, 225) -- 3060
				) -- 3060
			else -- 3060
				uiArt:tryPlace( -- 3063
					"ink_enso_fine", -- 3063
					"chap_st_ring_" .. tostring(i), -- 3063
					sx, -- 3063
					sy, -- 3063
					17, -- 3063
					17, -- 3063
					{ -- 3063
						color = toColor(baseCol), -- 3064
						opacity = 0.82, -- 3064
						layer = 3 -- 3064
					} -- 3064
				) -- 3064
				drawBlossomDot( -- 3066
					uiInkDraw, -- 3066
					uiArt, -- 3066
					"chap_st_dot_" .. tostring(i), -- 3066
					sx, -- 3066
					sy, -- 3066
					7.5, -- 3066
					baseCol, -- 3066
					0.88, -- 3066
					4 -- 3066
				) -- 3066
			end -- 3066
			local labelY = entry.track == "common" and sy + 24 or sy - 23 -- 3070
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 3071
			texts:put( -- 3076
				"xs", -- 3076
				entryShortName, -- 3076
				sx, -- 3076
				labelY, -- 3076
				toColor(labelCol), -- 3076
				0.5, -- 3076
				0.5, -- 3076
				"Center", -- 3076
				0.8, -- 3076
				active and 1 or 0.88, -- 3076
				0.08 -- 3076
			) -- 3076
			if entry.isMuseum then -- 3076
				local subTag = self.archiveMuseumSeen and "可重温" or (bothCleared and "旧井可启" or "隐藏关卡") -- 3078
				texts:put( -- 3079
					"xs", -- 3079
					subTag, -- 3079
					sx, -- 3079
					sy + 22, -- 3079
					toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.amberDim)), -- 3079
					0.5, -- 3079
					0.5, -- 3079
					"Center", -- 3079
					0.4, -- 3079
					0.86, -- 3079
					0.06 -- 3079
				) -- 3079
			end -- 3079
			i = i + 1 -- 2988
		end -- 2988
	end -- 2988
	local backX = marginX -- 3083
	local backY = 34 + frame.safe.bottom * 0.45 -- 3084
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 3085
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 3086
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 3087
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 3088
	drawSilkKeycap( -- 3089
		uiInkDraw, -- 3089
		texts, -- 3089
		backX, -- 3089
		backY + 4, -- 3089
		48, -- 3089
		24, -- 3089
		chapBackTag, -- 3089
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 3089
		0.92, -- 3089
		backHover -- 3089
	) -- 3089
	texts:put( -- 3090
		"sm", -- 3090
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 3090
		backX + 60, -- 3090
		backY + 16, -- 3090
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 3090
		0, -- 3090
		0.5, -- 3090
		"Left", -- 3090
		1.8, -- 3090
		0.9, -- 3090
		0.08 -- 3090
	) -- 3090
	texts:put( -- 3091
		"xs", -- 3091
		chapFooter, -- 3091
		w - marginX, -- 3091
		backY + 16, -- 3091
		toColor(PALETTE.textDim), -- 3091
		1, -- 3091
		0.5, -- 3091
		"Right", -- 3091
		1, -- 3091
		0.76, -- 3091
		0.08 -- 3091
	) -- 3091
	if frame.click and backHover then -- 3091
		self:emitSound("back") -- 3094
		return back -- 3095
	end -- 3095
	local ____temp_14 -- 3098
	if frame.mode == "touch" then -- 3098
		____temp_14 = hitStation >= 0 and hitStation == prevSelected -- 3099
	else -- 3099
		____temp_14 = hitStation >= 0 -- 3100
	end -- 3100
	local stationConfirmed = ____temp_14 -- 3098
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 3098
		if museumHidden then -- 3098
			self.chapterMuseumConfirm = true -- 3103
			self.chapterMuseumConfirmSel = 1 -- 3104
			self:emitSound("confirm") -- 3105
			self:resetInput() -- 3106
			return {type = "none"} -- 3107
		end -- 3107
		self:emitSound("start") -- 3109
		return { -- 3110
			type = "jump", -- 3111
			roomIndex = activeEntry.roomIndex, -- 3112
			zoneIdx = activeEntry.zoneIdx, -- 3113
			route = activeEntry.route, -- 3114
			gatePreset = isGateHub and self.gatePreviewPreset or nil -- 3115
		} -- 3115
	end -- 3115
	return {type = "none"} -- 3118
end -- 2534
function MenuRenderer.prototype.drawChaptersPortrait(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3122
	if self.chapterMuseumConfirm then -- 3122
		local museumEntry = CHAPTERS[self.chapterSelected + 1] -- 3133
		if museumEntry == nil or not museumEntry.isMuseum then -- 3133
			self.chapterMuseumConfirm = false -- 3135
		else -- 3135
			local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 3137
			local hiddenMsg = bothCleared and "这是隐藏关卡，是否直接进入体验？" or "这是双结局隐藏关卡，是否直接进入体验？" -- 3138
			local hiddenSub = bothCleared and "也可从正式序章旧井触发 · 章节试玩不写入正式档案" or "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案" -- 3141
			local dlgRes = self:drawConfirmDialog( -- 3144
				frame, -- 3145
				uiDraw, -- 3146
				uiInkDraw, -- 3147
				uiArt, -- 3148
				texts, -- 3149
				w, -- 3150
				h, -- 3151
				"进入隐藏关卡", -- 3152
				hiddenMsg, -- 3153
				"进入隐藏关", -- 3154
				"暂不进入", -- 3155
				self.chapterMuseumConfirmSel, -- 3156
				function(sel) -- 3157
					self.chapterMuseumConfirmSel = sel -- 3158
				end, -- 3157
				hiddenSub -- 3160
			) -- 3160
			if dlgRes == "confirm" then -- 3160
				self.chapterMuseumConfirm = false -- 3163
				self:emitSound("start") -- 3164
				self:resetInput() -- 3165
				return {type = "jump", roomIndex = museumEntry.roomIndex, route = museumEntry.route} -- 3166
			end -- 3166
			if dlgRes == "cancel" then -- 3166
				self.chapterMuseumConfirm = false -- 3169
				self:emitSound("back") -- 3170
				self:resetInput() -- 3171
			end -- 3171
			return {type = "none"} -- 3173
		end -- 3173
	end -- 3173
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 3177
	if frame.back or frame.rightClick then -- 3177
		self:emitSound("back") -- 3179
		return back -- 3180
	end -- 3180
	local fr = computePortraitFrame(w, h, frame.safe) -- 3183
	local layout = computeChapterPortraitLayout(w, h, frame.safe) -- 3184
	local marginX = layout.marginX -- 3185
	local cx = w * 0.5 -- 3186
	local stationBoxes = {} -- 3187
	local s = 0 -- 3188
	do -- 3188
		s = 0 -- 3189
		while s < #layout.stations do -- 3189
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 3190
			s = s + 1 -- 3189
		end -- 3189
	end -- 3189
	local prevSelected = self.chapterSelected -- 3193
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 3194
	local keys = frame.keys -- 3195
	if frame.click and hitStation >= 0 then -- 3195
		self.chapterSelected = hitStation -- 3197
	elseif keys.left or keys.right or keys.up or keys.down then -- 3197
		self.chapterSelected = self:navigateChapter(self.chapterSelected, keys) -- 3199
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 3199
		local step = frame.wheelY > 0.1 and -1 or 1 -- 3201
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 3202
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 3202
		self.chapterSelected = hitStation -- 3204
	end -- 3204
	if self.chapterSelected ~= prevSelected then -- 3204
		local ____opt_15 = CHAPTERS[self.chapterSelected + 1] -- 3204
		if ____opt_15 and ____opt_15.isEnding then -- 3204
			self.lastEndingSelected = self.chapterSelected -- 3208
		end -- 3208
		self:emitSound("hover") -- 3210
	end -- 3210
	uiDraw:drawRect( -- 3213
		Rect(0, 0, w, h), -- 3213
		Color(10, 12, 19, 206) -- 3213
	) -- 3213
	local headerY = layout.headerY -- 3216
	texts:put( -- 3217
		"banner", -- 3217
		"选择章节", -- 3217
		marginX, -- 3217
		headerY, -- 3217
		toColor(PALETTE.textBright), -- 3217
		0, -- 3217
		0.5, -- 3217
		"Left", -- 3217
		3, -- 3217
		0.96, -- 3217
		0.1 -- 3217
	) -- 3217
	local badgeH = 22 -- 3218
	local badgeGap = 8 -- 3219
	local badgeW = math.min( -- 3220
		112, -- 3220
		math.floor((w - marginX * 2 - 186) / 2 - badgeGap * 0.5) -- 3220
	) -- 3220
	local badgeY = headerY - badgeH * 0.5 -- 3221
	local lampBadgeX = w - marginX - badgeW -- 3222
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 3223
	local function drawBadge(bx, label, cleared, col) -- 3224
		uiInkDraw:drawRect( -- 3225
			Rect(bx, badgeY, badgeW, badgeH), -- 3226
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 3227
			cleared and 1.1 or 0.7, -- 3228
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 3229
		) -- 3229
		local dotX = bx + 12 -- 3231
		local dotY = badgeY + badgeH * 0.5 -- 3232
		if cleared then -- 3232
			drawDiamond( -- 3234
				uiInkDraw, -- 3234
				dotX, -- 3234
				dotY, -- 3234
				4, -- 3234
				toColor(col, 240) -- 3234
			) -- 3234
		else -- 3234
			drawDiamond( -- 3236
				uiInkDraw, -- 3236
				dotX, -- 3236
				dotY, -- 3236
				3.8, -- 3236
				Color(0, 0, 0, 0), -- 3236
				1, -- 3236
				toColor(PALETTE.silkDim, 140) -- 3236
			) -- 3236
		end -- 3236
		texts:put( -- 3238
			"xs", -- 3238
			label, -- 3238
			bx + 22, -- 3238
			dotY, -- 3238
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 3238
			0, -- 3238
			0.5, -- 3238
			"Left", -- 3238
			0.8, -- 3238
			cleared and 0.96 or 0.72, -- 3238
			0.08 -- 3238
		) -- 3238
	end -- 3224
	if badgeW >= 66 then -- 3224
		drawBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan) -- 3241
		drawBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber) -- 3242
	end -- 3242
	drawHairline( -- 3244
		uiInkDraw, -- 3244
		uiArt, -- 3244
		"chap_top_line_p", -- 3244
		cx, -- 3244
		headerY - 24, -- 3244
		w - marginX * 2, -- 3244
		PALETTE.silkDim, -- 3244
		0.58, -- 3244
		true, -- 3244
		2 -- 3244
	) -- 3244
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 3246
	local activeRoom = activeEntry.room -- 3247
	local theme = themeOf(activeRoom.key) -- 3248
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 3249
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 3250
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 3251
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 3252
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 3253
	local museumHidden = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 3254
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素" -- 3255
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 3256
	local winX = layout.winX -- 3267
	local winY = layout.winY -- 3268
	local winW = layout.winW -- 3269
	local winH = layout.winH -- 3270
	local winBox = Rect(winX, winY, winW, winH) -- 3271
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 3272
	uiArt:tryPlace( -- 3273
		"ink_frame_mask", -- 3273
		"chap_win_shadow_p", -- 3273
		winX + winW * 0.5, -- 3273
		winY + winH * 0.5, -- 3273
		winW + 24, -- 3273
		winH + 20, -- 3273
		{ -- 3273
			color = toColor(PALETTE.inkVoid), -- 3274
			opacity = 0.88, -- 3274
			layer = -2 -- 3274
		} -- 3274
	) -- 3274
	local bgSlot = museumHidden and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key)) -- 3276
	local ____opt_17 = ASSET_SLOTS[bgSlot] -- 3276
	local slotAnchorY = ____opt_17 and ____opt_17.anchorY or 0 -- 3279
	local artH = winH - 8 -- 3280
	uiArt:tryPlace( -- 3281
		bgSlot, -- 3281
		"chap_win_art_p", -- 3281
		winX + winW * 0.5, -- 3281
		winY + 4 + artH * slotAnchorY, -- 3281
		winW - 8, -- 3281
		artH, -- 3281
		{opacity = museumHidden and 0.62 or 0.94, layer = -1} -- 3281
	) -- 3281
	fillVGradRect( -- 3284
		uiInkDraw, -- 3284
		winX, -- 3284
		winY, -- 3284
		winW, -- 3284
		48, -- 3284
		Color(10, 12, 19, 214), -- 3284
		Color(10, 12, 19, 0) -- 3284
	) -- 3284
	fillVGradRect( -- 3285
		uiInkDraw, -- 3285
		winX, -- 3285
		winY + winH - 40, -- 3285
		winW, -- 3285
		40, -- 3285
		Color(10, 12, 19, 0), -- 3285
		Color(10, 12, 19, 160) -- 3285
	) -- 3285
	fillHGradRect( -- 3286
		uiInkDraw, -- 3286
		winX, -- 3286
		winY, -- 3286
		26, -- 3286
		winH, -- 3286
		Color(10, 12, 19, 130), -- 3286
		Color(10, 12, 19, 0) -- 3286
	) -- 3286
	fillHGradRect( -- 3287
		uiInkDraw, -- 3287
		winX + winW - 26, -- 3287
		winY, -- 3287
		26, -- 3287
		winH, -- 3287
		Color(10, 12, 19, 0), -- 3287
		Color(10, 12, 19, 130) -- 3287
	) -- 3287
	drawFiligreeCorners( -- 3288
		uiInkDraw, -- 3288
		uiArt, -- 3288
		"chap_win_frame_p", -- 3288
		winX, -- 3288
		winY, -- 3288
		winW, -- 3288
		winH, -- 3288
		winHover and PALETTE.textBright or trackAccent, -- 3288
		winHover and 0.92 or 0.72, -- 3288
		26, -- 3288
		true, -- 3288
		3 -- 3288
	) -- 3288
	texts:put( -- 3289
		"xs", -- 3290
		((((activeEntry.actCodeOverride or theme.actCode) .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 3291
		winX + 16, -- 3292
		winY + winH - 18, -- 3293
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid), -- 3294
		0, -- 3295
		0.5, -- 3296
		"Left", -- 3297
		1.2, -- 3298
		0.94, -- 3299
		0.08 -- 3300
	) -- 3300
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 3302
	local isCleared = self:isEntryCleared(activeEntry) -- 3303
	local winStatusLabel = "" -- 3304
	local winStatusCol = PALETTE.silkLine -- 3305
	if isCurrentSess then -- 3305
		winStatusLabel = "当前存档" -- 3307
		winStatusCol = PALETTE.cyanCore -- 3308
	elseif museumHidden then -- 3308
		winStatusLabel = bothCleared and "旧井可启" or "隐藏关卡" -- 3310
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 3311
	elseif isCleared then -- 3311
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 3313
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 3314
	end -- 3314
	if winStatusLabel ~= "" then -- 3314
		local stW = math.max( -- 3317
			72, -- 3317
			visualTextWidth(winStatusLabel, 15) + 20 -- 3317
		) -- 3317
		local stX = winX + winW - stW - 12 -- 3318
		local stY = winY + winH - 40 -- 3319
		uiInkDraw:drawRect( -- 3320
			Rect(stX, stY, stW, 20), -- 3320
			Color(12, 16, 24, 210), -- 3320
			0.9, -- 3320
			toColor(winStatusCol, 200) -- 3320
		) -- 3320
		texts:put( -- 3321
			"xs", -- 3321
			winStatusLabel, -- 3321
			stX + stW * 0.5, -- 3321
			stY + 10, -- 3321
			toColor(winStatusCol), -- 3321
			0.5, -- 3321
			0.5, -- 3321
			"Center", -- 3321
			1, -- 3321
			0.96, -- 3321
			0.06 -- 3321
		) -- 3321
	end -- 3321
	local sep = " · " -- 3325
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 3326
	local titleY = layout.infoTitleY -- 3327
	if sIdx > 0 then -- 3327
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 3329
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 3330
		local xlW = visualTextWidth(leftPart, 44) + visualTextWidth(rightPart, 44) + 40 -- 3331
		local useXlFinal = xlW <= w - marginX * 2 -- 3332
		local bucket = useXlFinal and "xl" or "lg" -- 3333
		local size = useXlFinal and 44 or 28 -- 3334
		local lw = visualTextWidth(leftPart, size) -- 3335
		local dotGap = useXlFinal and 16 or 12 -- 3336
		texts:put( -- 3337
			bucket, -- 3337
			leftPart, -- 3337
			marginX, -- 3337
			titleY, -- 3337
			toColor(PALETTE.textBright), -- 3337
			0, -- 3337
			0.5, -- 3337
			"Left", -- 3337
			useXlFinal and 1.8 or 1.4, -- 3337
			1, -- 3337
			0.1 -- 3337
		) -- 3337
		drawBlossomDot( -- 3338
			uiInkDraw, -- 3338
			uiArt, -- 3338
			"chap_title_dot_p", -- 3338
			marginX + lw + dotGap, -- 3338
			titleY - 1, -- 3338
			useXlFinal and 10 or 8, -- 3338
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 3338
			0.92, -- 3338
			4 -- 3338
		) -- 3338
		texts:put( -- 3339
			bucket, -- 3339
			rightPart, -- 3339
			marginX + lw + dotGap * 2, -- 3339
			titleY, -- 3339
			toColor(PALETTE.textBright), -- 3339
			0, -- 3339
			0.5, -- 3339
			"Left", -- 3339
			useXlFinal and 1.8 or 1.4, -- 3339
			1, -- 3339
			0.1 -- 3339
		) -- 3339
	else -- 3339
		local useXl = visualTextWidth(activeTitleZh, 44) <= w - marginX * 2 -- 3341
		texts:put( -- 3342
			useXl and "xl" or "lg", -- 3342
			activeTitleZh, -- 3342
			marginX, -- 3342
			titleY, -- 3342
			toColor(PALETTE.textBright), -- 3342
			0, -- 3342
			0.5, -- 3342
			"Left", -- 3342
			1.8, -- 3342
			1, -- 3342
			0.1 -- 3342
		) -- 3342
	end -- 3342
	texts:put( -- 3344
		"xs", -- 3344
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 3344
		marginX, -- 3344
		layout.infoVolY, -- 3344
		toColor(trackAccent), -- 3344
		0, -- 3344
		0.5, -- 3344
		"Left", -- 3344
		1.6, -- 3344
		0.95, -- 3344
		0.08 -- 3344
	) -- 3344
	local displayWhisper = museumHidden and (bothCleared and "双结局已成，序章旧井微光已现，亦可由此入关。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 3346
	texts:put( -- 3349
		"sm", -- 3349
		fitVisualText(displayWhisper, w - marginX * 2, 18), -- 3349
		marginX, -- 3349
		layout.infoWhisperY, -- 3349
		toColor(PALETTE.textMid), -- 3349
		0, -- 3349
		0.5, -- 3349
		"Left", -- 3349
		0.6, -- 3349
		0.95, -- 3349
		0.08 -- 3349
	) -- 3349
	local ruleText = activeEntry.ruleHint or "" -- 3351
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 3352
	if activeEntry.isMuseum then -- 3352
		if self.archiveMuseumSeen then -- 3352
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 3361
			ruleCol = PALETTE.emerald -- 3362
		elseif bothCleared then -- 3362
			ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。" -- 3364
			ruleCol = PALETTE.amber -- 3365
		else -- 3365
			ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。" -- 3367
			ruleCol = PALETTE.amberDim -- 3368
		end -- 3368
	end -- 3368
	if ruleText ~= "" then -- 3368
		texts:put( -- 3372
			"xs", -- 3372
			fitVisualText(ruleText, w - marginX * 2, 15), -- 3372
			marginX, -- 3372
			layout.infoRuleY, -- 3372
			toColor(ruleCol), -- 3372
			0, -- 3372
			0.5, -- 3372
			"Left", -- 3372
			0.4, -- 3372
			0.94, -- 3372
			0.08 -- 3372
		) -- 3372
	end -- 3372
	local rowH = layout.rowH -- 3376
	local rowsTop = layout.rowY[1] + rowH * 0.5 -- 3377
	local rowsBottom = layout.rowY[9] - rowH * 0.5 -- 3378
	drawSilkVeil( -- 3379
		uiDraw, -- 3379
		uiArt, -- 3379
		"chap_list_veil_p", -- 3379
		cx, -- 3379
		(rowsTop + rowsBottom) * 0.5, -- 3379
		w - marginX * 0.6, -- 3379
		rowsTop - rowsBottom + 10, -- 3379
		PALETTE.inkWash, -- 3379
		0.62, -- 3379
		-2 -- 3379
	) -- 3379
	drawHairline( -- 3380
		uiInkDraw, -- 3380
		uiArt, -- 3380
		"chap_list_top_p", -- 3380
		cx, -- 3380
		rowsTop + 2, -- 3380
		w - marginX * 1.2, -- 3380
		PALETTE.silkDim, -- 3380
		0.3, -- 3380
		false, -- 3380
		1 -- 3380
	) -- 3380
	drawHairline( -- 3381
		uiInkDraw, -- 3381
		uiArt, -- 3381
		"chap_list_bot_p", -- 3381
		cx, -- 3381
		rowsBottom - 2, -- 3381
		w - marginX * 1.2, -- 3381
		PALETTE.silkDim, -- 3381
		0.3, -- 3381
		false, -- 3381
		1 -- 3381
	) -- 3381
	local halfW = layout.halfW -- 3383
	local function nodeXOf(idx) -- 3384
		local entry = CHAPTERS[idx + 1] -- 3385
		local col = entry.col -- 3386
		if entry.track == "child" then -- 3386
			return marginX + halfW + 16 + col * 6 -- 3388
		end -- 3388
		return marginX + 16 + col * 6 -- 3390
	end -- 3384
	local li = 0 -- 3393
	do -- 3393
		li = 0 -- 3394
		while li < 3 do -- 3394
			uiInkDraw:drawSegment( -- 3395
				Vec2( -- 3396
					nodeXOf(li), -- 3396
					layout.rowY[li + 1] - 4 -- 3396
				), -- 3396
				Vec2( -- 3397
					nodeXOf(li + 1), -- 3397
					layout.rowY[li + 1 + 1] + 4 -- 3397
				), -- 3397
				1, -- 3398
				toColor(PALETTE.silkLine, 150) -- 3399
			) -- 3399
			li = li + 1 -- 3394
		end -- 3394
	end -- 3394
	uiInkDraw:drawSegment( -- 3402
		Vec2( -- 3402
			nodeXOf(3), -- 3402
			layout.rowY[4] - 4 -- 3402
		), -- 3402
		Vec2( -- 3402
			nodeXOf(4), -- 3402
			layout.rowY[5] + 6 -- 3402
		), -- 3402
		1, -- 3402
		toColor(PALETTE.rouge, 165) -- 3402
	) -- 3402
	uiInkDraw:drawSegment( -- 3403
		Vec2( -- 3403
			nodeXOf(3), -- 3403
			layout.rowY[4] - 4 -- 3403
		), -- 3403
		Vec2( -- 3403
			nodeXOf(8), -- 3403
			layout.rowY[5] + 6 -- 3403
		), -- 3403
		1, -- 3403
		toColor(PALETTE.rouge, 165) -- 3403
	) -- 3403
	do -- 3403
		li = 4 -- 3404
		while li < 7 do -- 3404
			uiInkDraw:drawSegment( -- 3405
				Vec2( -- 3405
					nodeXOf(li), -- 3405
					layout.rowY[li + 1] - 4 -- 3405
				), -- 3405
				Vec2( -- 3405
					nodeXOf(li + 1), -- 3405
					layout.rowY[li + 1 + 1] + 4 -- 3405
				), -- 3405
				1, -- 3405
				toColor(PALETTE.cyan, 155) -- 3405
			) -- 3405
			li = li + 1 -- 3404
		end -- 3404
	end -- 3404
	do -- 3404
		li = 8 -- 3407
		while li < 11 do -- 3407
			uiInkDraw:drawSegment( -- 3408
				Vec2( -- 3408
					nodeXOf(li), -- 3408
					layout.rowY[li - 4 + 1] - 4 -- 3408
				), -- 3408
				Vec2( -- 3408
					nodeXOf(li + 1), -- 3408
					layout.rowY[li - 3 + 1] + 4 -- 3408
				), -- 3408
				1, -- 3408
				toColor(PALETTE.amber, 155) -- 3408
			) -- 3408
			li = li + 1 -- 3407
		end -- 3407
	end -- 3407
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 185 or (bothCleared and 160 or 105)) -- 3410
	drawDashedSegment( -- 3414
		uiInkDraw, -- 3414
		nodeXOf(7), -- 3414
		layout.rowY[8] - 6, -- 3414
		nodeXOf(12), -- 3414
		layout.rowY[9] + 6, -- 3414
		0.9, -- 3414
		museumLineCol, -- 3414
		5, -- 3414
		4 -- 3414
	) -- 3414
	drawDashedSegment( -- 3415
		uiInkDraw, -- 3415
		nodeXOf(11), -- 3415
		layout.rowY[8] - 6, -- 3415
		nodeXOf(12), -- 3415
		layout.rowY[9] + 6, -- 3415
		0.9, -- 3415
		museumLineCol, -- 3415
		5, -- 3415
		4 -- 3415
	) -- 3415
	do -- 3415
		li = 0 -- 3417
		while li < #CHAPTERS do -- 3417
			local entry = CHAPTERS[li + 1] -- 3418
			local rowIdx = (entry.track == "soldier" or entry.track == "child") and 4 + math.min( -- 3419
				3, -- 3420
				math.floor(entry.col / 2) -- 3420
			) or (entry.track == "extra" and 8 or math.min( -- 3420
				3, -- 3421
				math.floor(entry.col / 2) -- 3421
			)) -- 3421
			local rowCy = layout.rowY[rowIdx + 1] -- 3422
			local nx = nodeXOf(li) -- 3423
			local active = self.chapterSelected == li -- 3424
			local cleared = self:isEntryCleared(entry) -- 3425
			local isSess = self:isSessionChapter(entry) -- 3426
			local rt = themeOf(entry.room.key) -- 3427
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 3428
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 3429
			local rowBoxX = entry.track == "child" and marginX + halfW or marginX -- 3438
			local rowBoxW = (entry.track == "soldier" or entry.track == "child") and halfW or w - marginX * 2 -- 3439
			if active then -- 3439
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 3441
				drawSilkRibbon( -- 3442
					uiDraw, -- 3442
					uiArt, -- 3442
					"chap_row_rib_p_" .. tostring(li), -- 3442
					rowBoxX + rowBoxW * 0.5, -- 3442
					rowCy, -- 3442
					rowBoxW - 6, -- 3442
					rowH - 4, -- 3442
					PALETTE.rougeSoft, -- 3442
					0.36 * breathe, -- 3442
					0 -- 3442
				) -- 3442
				fillRadialGlow( -- 3443
					uiGlow, -- 3443
					nx, -- 3443
					rowCy, -- 3443
					20, -- 3443
					16, -- 3443
					toColor(PALETTE.rouge, 34 * breathe), -- 3443
					Color(182, 58, 56, 0), -- 3443
					10 -- 3443
				) -- 3443
			end -- 3443
			if entry.isHub or entry.isMuseum then -- 3443
				drawDiamond( -- 3446
					uiInkDraw, -- 3446
					nx, -- 3446
					rowCy, -- 3446
					active and 7.5 or 6, -- 3446
					toColor(baseCol, active and 245 or 205), -- 3446
					1.1, -- 3446
					toColor(active and PALETTE.textBright or baseCol, 220) -- 3446
				) -- 3446
			elseif active then -- 3446
				drawBlossomDot( -- 3448
					uiInkDraw, -- 3448
					uiArt, -- 3448
					"chap_row_dot_p_" .. tostring(li), -- 3448
					nx, -- 3448
					rowCy, -- 3448
					15, -- 3448
					PALETTE.rouge, -- 3448
					0.98, -- 3448
					4 -- 3448
				) -- 3448
			else -- 3448
				drawBlossomDot( -- 3450
					uiInkDraw, -- 3450
					uiArt, -- 3450
					"chap_row_dot_p_" .. tostring(li), -- 3450
					nx, -- 3450
					rowCy, -- 3450
					9, -- 3450
					baseCol, -- 3450
					isSess and 0.94 or 0.74, -- 3450
					4 -- 3450
				) -- 3450
			end -- 3450
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 3452
			texts:put( -- 3457
				active and "md" or "sm", -- 3458
				entryShortName, -- 3459
				nx + 18, -- 3460
				rowCy, -- 3461
				toColor(labelCol), -- 3462
				0, -- 3463
				0.5, -- 3464
				"Left", -- 3465
				0.8, -- 3466
				active and 1 or 0.88, -- 3467
				0.08 -- 3468
			) -- 3468
			local stLabel = "" -- 3471
			local stCol = PALETTE.textDim -- 3472
			if isSess then -- 3472
				stLabel = "当前" -- 3474
				stCol = PALETTE.cyanCore -- 3475
			elseif entry.isMuseum and not self.archiveMuseumSeen then -- 3475
				stLabel = bothCleared and "可启" or "隐藏" -- 3477
				stCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 3478
			elseif cleared then -- 3478
				stLabel = "已通" -- 3480
				stCol = entry.track == "soldier" and PALETTE.cyan or PALETTE.amber -- 3481
			end -- 3481
			if stLabel ~= "" then -- 3481
				texts:put( -- 3484
					"xs", -- 3484
					stLabel, -- 3484
					rowBoxX + rowBoxW - 12, -- 3484
					rowCy, -- 3484
					toColor(stCol), -- 3484
					1, -- 3484
					0.5, -- 3484
					"Right", -- 3484
					0.4, -- 3484
					0.9, -- 3484
					0.06 -- 3484
				) -- 3484
			end -- 3484
			li = li + 1 -- 3417
		end -- 3417
	end -- 3417
	local baseY = fr.bottomY + 6 -- 3489
	local actionTop = baseY + layout.actionH -- 3490
	drawHairline( -- 3491
		uiInkDraw, -- 3491
		uiArt, -- 3491
		"chap_action_line_p", -- 3491
		cx, -- 3491
		actionTop, -- 3491
		w - marginX * 1.2, -- 3491
		PALETTE.silkDim, -- 3491
		0.32, -- 3491
		false, -- 3491
		1 -- 3491
	) -- 3491
	local isGateHub = activeEntry.isHub == true -- 3492
	local goH = 44 -- 3493
	local backAreaW = 116 -- 3494
	local goW = w - marginX * 2 - backAreaW - 10 -- 3495
	local goY = baseY + 10 -- 3496
	local goBox = Rect(marginX, goY, goW, goH) -- 3497
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 3498
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 3499
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 3500
	local goLabel = museumHidden and "进入隐藏关" or (activeEntry.isMuseum and "重温西厅" or "入此卷章") -- 3501
	local goRibCol = museumHidden and (goHover and PALETTE.amber or PALETTE.amberDim) or (goHover and PALETTE.rouge or PALETTE.rougeSoft) -- 3502
	drawSilkRibbon( -- 3505
		uiDraw, -- 3505
		uiArt, -- 3505
		"chap_go_rib_p", -- 3505
		marginX + goW * 0.5, -- 3505
		goY + goH * 0.5, -- 3505
		goW - 6, -- 3505
		goH - 4, -- 3505
		goRibCol, -- 3505
		(goHover and 0.66 or 0.44) * breathe, -- 3505
		0 -- 3505
	) -- 3505
	drawBlossomDot( -- 3506
		uiInkDraw, -- 3506
		uiArt, -- 3506
		"chap_go_dot_p", -- 3506
		marginX + 16, -- 3506
		goY + goH * 0.5, -- 3506
		13, -- 3506
		museumHidden and PALETTE.amber or PALETTE.rouge, -- 3506
		0.96, -- 3506
		4 -- 3506
	) -- 3506
	texts:put( -- 3507
		"md", -- 3507
		goLabel, -- 3507
		marginX + 34, -- 3507
		goY + goH * 0.5, -- 3507
		toColor(PALETTE.textBright), -- 3507
		0, -- 3507
		0.5, -- 3507
		"Left", -- 3507
		3, -- 3507
		1, -- 3507
		0.1 -- 3507
	) -- 3507
	texts:put( -- 3508
		"xs", -- 3508
		chapConfirmTag, -- 3508
		marginX + 34 + visualTextWidth(goLabel, 21) + 14, -- 3508
		goY + goH * 0.5, -- 3508
		toColor(PALETTE.textDim), -- 3508
		0, -- 3508
		0.5, -- 3508
		"Left", -- 3508
		1, -- 3508
		0.82, -- 3508
		0.08 -- 3508
	) -- 3508
	local backKeyW = frame.mode == "touch" and 54 or 46 -- 3510
	local backKeyX = w - marginX - backAreaW -- 3511
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 3512
	local backY = goY + 10 -- 3513
	local backBox = Rect(backKeyX - 6, goY - 4, backAreaW, goH + 8) -- 3514
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 3515
	drawSilkKeycap( -- 3516
		uiInkDraw, -- 3516
		texts, -- 3516
		backKeyX, -- 3516
		backY, -- 3516
		backKeyW, -- 3516
		24, -- 3516
		chapBackTag, -- 3516
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 3516
		0.92, -- 3516
		backHover -- 3516
	) -- 3516
	texts:put( -- 3517
		"xs", -- 3517
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 3517
		backKeyX + backKeyW + 8, -- 3517
		backY + 12, -- 3517
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 3517
		0, -- 3517
		0.5, -- 3517
		"Left", -- 3517
		0.8, -- 3517
		0.88, -- 3517
		0.08 -- 3517
	) -- 3517
	local presetClicked = false -- 3519
	if isGateHub then -- 3519
		local presetY = goY + goH + 10 -- 3521
		local presetH = 30 -- 3522
		local pillGap = 10 -- 3523
		local lblW = 64 -- 3524
		local pillW = math.max( -- 3525
			120, -- 3525
			math.floor((w - marginX * 2 - lblW - pillGap - 6) / 2) -- 3525
		) -- 3525
		local pill0X = marginX + lblW + 6 -- 3526
		local pill1X = pill0X + pillW + pillGap -- 3527
		local pillBoxes = { -- 3528
			Rect(pill0X, presetY, pillW, presetH), -- 3528
			Rect(pill1X, presetY, pillW, presetH) -- 3528
		} -- 3528
		texts:put( -- 3529
			"xs", -- 3529
			"起手血量", -- 3529
			marginX, -- 3529
			presetY + presetH * 0.5, -- 3529
			toColor(PALETTE.textMid), -- 3529
			0, -- 3529
			0.5, -- 3529
			"Left", -- 3529
			0.6, -- 3529
			0.9, -- 3529
			0.08 -- 3529
		) -- 3529
		if frame.prevTab or frame.nextTab then -- 3529
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 3531
			self:emitSound("toggle") -- 3532
		end -- 3532
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 3534
		if hitPreset >= 0 then -- 3534
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 3536
			if self.gatePreviewPreset ~= nextPreset then -- 3536
				self.gatePreviewPreset = nextPreset -- 3538
				self:emitSound("toggle") -- 3539
			end -- 3539
			presetClicked = true -- 3541
		end -- 3541
		local function drawPill(box, label, selected, col) -- 3543
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 3544
			uiInkDraw:drawRect( -- 3545
				box, -- 3546
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 3547
				selected and 1.3 or 0.8, -- 3548
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 3549
			) -- 3549
			texts:put( -- 3551
				"xs", -- 3551
				label, -- 3551
				box.x + box.width * 0.5, -- 3551
				box.y + box.height * 0.5, -- 3551
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 3551
				0.5, -- 3551
				0.5, -- 3551
				"Center", -- 3551
				0.4, -- 3551
				selected and 1 or 0.8, -- 3551
				0.08 -- 3551
			) -- 3551
		end -- 3543
		drawPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan) -- 3553
		drawPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber) -- 3554
	else -- 3554
		local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 3556
		texts:put( -- 3559
			"xs", -- 3559
			previewHint, -- 3559
			marginX, -- 3559
			goY + goH + 18, -- 3559
			toColor(PALETTE.textDim), -- 3559
			0, -- 3559
			0.5, -- 3559
			"Left", -- 3559
			0.6, -- 3559
			0.78, -- 3559
			0.08 -- 3559
		) -- 3559
	end -- 3559
	if frame.click and backHover then -- 3559
		self:emitSound("back") -- 3563
		return back -- 3564
	end -- 3564
	local ____temp_19 -- 3566
	if frame.mode == "touch" then -- 3566
		____temp_19 = hitStation >= 0 and hitStation == prevSelected -- 3567
	else -- 3567
		____temp_19 = hitStation >= 0 -- 3568
	end -- 3568
	local stationConfirmed = ____temp_19 -- 3566
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 3566
		if museumHidden then -- 3566
			self.chapterMuseumConfirm = true -- 3571
			self.chapterMuseumConfirmSel = 1 -- 3572
			self:emitSound("confirm") -- 3573
			self:resetInput() -- 3574
			return {type = "none"} -- 3575
		end -- 3575
		self:emitSound("start") -- 3577
		return { -- 3578
			type = "jump", -- 3579
			roomIndex = activeEntry.roomIndex, -- 3580
			zoneIdx = activeEntry.zoneIdx, -- 3581
			route = activeEntry.route, -- 3582
			gatePreset = isGateHub and self.gatePreviewPreset or nil -- 3583
		} -- 3583
	end -- 3583
	return {type = "none"} -- 3586
end -- 3122
function MenuRenderer.prototype.drawControls(self, dt, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, backLabel, canLaunchStage, allowReloadCheatSheet) -- 3590
	if backLabel == nil then -- 3590
		backLabel = "返回标题" -- 3600
	end -- 3600
	if canLaunchStage == nil then -- 3600
		canLaunchStage = true -- 3601
	end -- 3601
	if allowReloadCheatSheet == nil then -- 3601
		allowReloadCheatSheet = false -- 3602
	end -- 3602
	self.tutorialBook.modeTab = self.controlsTab -- 3604
	self.tutorialBook.modeTabManual = self.controlsTabManual -- 3605
	local res = self.tutorialBook:updateAndDraw( -- 3606
		{ -- 3607
			dt = dt, -- 3608
			left = frame.keys.left, -- 3609
			right = frame.keys.right, -- 3610
			up = frame.keys.up, -- 3611
			down = frame.keys.down, -- 3612
			confirm = frame.keys.confirm, -- 3613
			back = frame.back, -- 3614
			prevTab = frame.prevTab, -- 3615
			nextTab = frame.nextTab, -- 3616
			click = frame.click, -- 3617
			rightClick = frame.rightClick, -- 3618
			inside = frame.inside, -- 3619
			pointer = frame.pointer, -- 3620
			wheelY = frame.wheelY, -- 3621
			swipeLeft = frame.swipeLeft, -- 3622
			swipeRight = frame.swipeRight, -- 3623
			mode = frame.mode, -- 3624
			layout = frame.layout, -- 3625
			safe = frame.safe, -- 3626
			allowReloadCheatSheet = allowReloadCheatSheet -- 3627
		}, -- 3627
		uiDraw, -- 3629
		uiInkDraw, -- 3630
		uiArt, -- 3631
		uiGlow, -- 3632
		texts, -- 3633
		w, -- 3634
		h, -- 3635
		canLaunchStage, -- 3636
		backLabel, -- 3637
		function(kind) return self:emitSound(kind) end -- 3638
	) -- 3638
	self.controlsTab = self.tutorialBook.modeTab -- 3640
	self.controlsTabManual = self.tutorialBook.modeTabManual -- 3641
	if res == "back" then -- 3641
		return {type = "backTitle"} -- 3643
	end -- 3643
	if res == "startTutorial" then -- 3643
		return {type = "startTutorial"} -- 3646
	end -- 3646
	return {type = "none"} -- 3648
end -- 3590
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3652
	if frame.back then -- 3652
		self:emitSound("back") -- 3664
		return true -- 3665
	end -- 3665
	local target = getActiveTarget() -- 3668
	local rows = target:settingsRows() -- 3669
	local s = input.settings -- 3670
	if self.settingsSelected >= #rows then -- 3670
		self.settingsSelected = 0 -- 3672
	end -- 3672
	uiDraw:drawRect( -- 3675
		Rect(0, 0, w, h), -- 3675
		Color(10, 12, 19, 206) -- 3675
	) -- 3675
	local portrait = isPortraitCanvas(w, h) -- 3677
	local pfr = computePortraitFrame(w, h, frame.safe) -- 3678
	local marginX = portrait and pfr.marginX or math.max( -- 3679
		96, -- 3679
		56 + math.max(frame.safe.left, frame.safe.right) -- 3679
	) -- 3679
	local topHeadY = portrait and pfr.topY or h - 52 - frame.safe.top * 0.35 -- 3680
	local topLineY = topHeadY - (portrait and 52 or 28) -- 3681
	texts:put( -- 3682
		portrait and "lg" or "banner", -- 3682
		target:settingsHeaderTitle(), -- 3682
		marginX, -- 3682
		topHeadY, -- 3682
		toColor(PALETTE.textBright), -- 3682
		0, -- 3682
		0.5, -- 3682
		"Left", -- 3682
		4, -- 3682
		0.96, -- 3682
		0.1 -- 3682
	) -- 3682
	local curSummary = target:settingsHeaderSummary(input.inputMode, s) -- 3683
	if portrait then -- 3683
		texts:put( -- 3685
			"xs", -- 3685
			fitVisualText(curSummary, w - marginX * 2, 15), -- 3685
			marginX, -- 3685
			topHeadY - 30, -- 3685
			toColor(PALETTE.amberCore), -- 3685
			0, -- 3685
			0.5, -- 3685
			"Left", -- 3685
			1.2, -- 3685
			0.88, -- 3685
			0.08 -- 3685
		) -- 3685
	else -- 3685
		texts:put( -- 3687
			"xs", -- 3687
			curSummary, -- 3687
			marginX + 224, -- 3687
			topHeadY - 4, -- 3687
			toColor(PALETTE.amberCore), -- 3687
			0, -- 3687
			0.5, -- 3687
			"Left", -- 3687
			1.4, -- 3687
			0.88, -- 3687
			0.08 -- 3687
		) -- 3687
	end -- 3687
	drawHairline( -- 3689
		uiInkDraw, -- 3689
		uiArt, -- 3689
		"set_top_line", -- 3689
		w * 0.5, -- 3689
		topLineY, -- 3689
		w - marginX * 2, -- 3689
		PALETTE.silkDim, -- 3689
		0.6, -- 3689
		true, -- 3689
		2 -- 3689
	) -- 3689
	local panelW = portrait and w - marginX * 2 or math.min(760, w - marginX * 2) -- 3691
	local panelX = (w - panelW) * 0.5 -- 3692
	local touchRows = frame.mode == "touch" -- 3693
	local baseRowH = portrait and 46 or (touchRows and 38 or 34) -- 3694
	local defaultStep = portrait and 56 or (#rows <= 6 and 48 or (touchRows and 41 or 39)) -- 3695
	local topListY = topLineY - (portrait and 14 or 12) -- 3697
	local footerClearY = portrait and pfr.bottomY + 34 or 42 + frame.safe.bottom * 0.45 + 22 -- 3698
	local availListH = math.max(140, topListY - footerClearY) -- 3701
	local rowStep = #rows > 0 and math.min( -- 3702
		defaultStep, -- 3703
		math.floor(availListH / #rows) -- 3703
	) or defaultStep -- 3703
	local rowH = math.min( -- 3705
		baseRowH, -- 3705
		math.max(portrait and 32 or 25, rowStep - (portrait and 6 or 4)) -- 3705
	) -- 3705
	local listSlack = portrait and math.max(0, availListH - rowStep * #rows) or 0 -- 3706
	local firstY = topListY - rowH - math.floor(listSlack * 0.12) -- 3707
	local boxes = {} -- 3709
	local i = 0 -- 3710
	do -- 3710
		i = 0 -- 3711
		while i < #rows do -- 3711
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 3712
			i = i + 1 -- 3711
		end -- 3711
	end -- 3711
	local decMinX = portrait and panelX + panelW - 118 or panelX + panelW - (touchRows and 286 or 210) -- 3715
	local incMinX = portrait and panelX + panelW - 62 or panelX + panelW - (touchRows and 145 or 96) -- 3718
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 3721
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 3722
	local prevSetSel = self.settingsSelected -- 3723
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 3724
	if self.settingsSelected ~= prevSetSel then -- 3724
		self:emitSound("hover") -- 3726
	end -- 3726
	local function applyDelta(rowId, delta) -- 3729
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 3730
		if res == "back" then -- 3730
			self:emitSound("back") -- 3732
			return true -- 3733
		end -- 3733
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 3733
			self:onAudioSettingsChanged(input) -- 3736
		end -- 3736
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 3736
			self:onAssistSettingsChanged(input) -- 3739
		end -- 3739
		if res == "control" and self.onControlSettingsChanged ~= nil then -- 3739
			self:onControlSettingsChanged(input, rowId) -- 3742
		end -- 3742
		if res == "viewport" and self.onViewportSettingsChanged ~= nil then -- 3742
			self:onViewportSettingsChanged(input) -- 3745
		end -- 3745
		if res == "display" then -- 3745
			if self.onToggleFullscreen ~= nil then -- 3745
				self:onToggleFullscreen() -- 3749
			elseif canToggleFullscreen() then -- 3749
				do -- 3749
					pcall(function() -- 3749
						App.fullScreen = not App.fullScreen -- 3752
					end) -- 3752
				end -- 3752
			end -- 3752
		end -- 3752
		if res ~= "none" then -- 3752
			self:emitSound("toggle") -- 3759
		end -- 3759
		return false -- 3761
	end -- 3729
	do -- 3729
		i = 0 -- 3764
		while i < #rows do -- 3764
			local row = rows[i + 1] -- 3765
			local box = boxes[i + 1] -- 3766
			local cy = box.y + box.height * 0.5 -- 3767
			local active = self.settingsSelected == i -- 3768
			local valBucket = portrait and "sm" or "sm" -- 3770
			local signBucket = portrait and "xs" or "sm" -- 3771
			if active then -- 3771
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 3774
				drawSilkRibbon( -- 3775
					uiDraw, -- 3775
					uiArt, -- 3775
					"set_rib_" .. tostring(i), -- 3775
					panelX + panelW * 0.5, -- 3775
					cy, -- 3775
					panelW + 24, -- 3775
					rowH, -- 3775
					PALETTE.rougeSoft, -- 3775
					0.48 * breathe, -- 3775
					0 -- 3775
				) -- 3775
				drawHairline( -- 3776
					uiInkDraw, -- 3776
					uiArt, -- 3776
					"set_line_" .. tostring(i), -- 3776
					panelX + panelW * 0.5, -- 3776
					box.y + 3, -- 3776
					panelW - 24, -- 3776
					PALETTE.silkLine, -- 3776
					0.42 * breathe, -- 3776
					false, -- 3776
					2 -- 3776
				) -- 3776
				drawBlossomDot( -- 3777
					uiInkDraw, -- 3777
					uiArt, -- 3777
					"set_dot_" .. tostring(i), -- 3777
					panelX + 18, -- 3777
					cy, -- 3777
					14, -- 3777
					PALETTE.rouge, -- 3777
					0.96, -- 3777
					4 -- 3777
				) -- 3777
				fillRadialGlow( -- 3778
					uiGlow, -- 3778
					panelX + 18, -- 3778
					cy, -- 3778
					20, -- 3778
					14, -- 3778
					toColor(PALETTE.rouge, 24 * breathe), -- 3778
					Color(182, 58, 56, 0), -- 3778
					10 -- 3778
				) -- 3778
			else -- 3778
				drawBlossomDot( -- 3780
					uiInkDraw, -- 3780
					uiArt, -- 3780
					"set_dot_" .. tostring(i), -- 3780
					panelX + 18, -- 3780
					cy, -- 3780
					7, -- 3780
					PALETTE.silkDim, -- 3780
					0.42, -- 3780
					3 -- 3780
				) -- 3780
			end -- 3780
			local titleMaxW = portrait and panelW - 268 or panelW -- 3783
			local rowTitle = portrait and row.id == "aspectMode" and row.title .. "（横屏）" or row.title -- 3784
			texts:put( -- 3785
				"sm", -- 3786
				portrait and fitVisualText(rowTitle, titleMaxW, 18) or rowTitle, -- 3787
				panelX + (portrait and 22 or 42), -- 3788
				cy, -- 3789
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 3790
				0, -- 3791
				0.5, -- 3792
				"Left", -- 3793
				active and 2.4 or 1.6, -- 3794
				active and 1 or 0.88, -- 3795
				0.08 -- 3796
			) -- 3796
			local rawVal = target:settingsValueText(row.id, s, input.inputMode) -- 3799
			local val = rawVal -- 3801
			if val ~= "" then -- 3801
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 3803
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 3804
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 3805
				if frame.mode == "touch" then -- 3805
					local decRect = portrait and Rect(decMinX - 6, box.y + 2, 48, box.height - 4) or Rect(decMinX, box.y + 2, 46, box.height - 4) -- 3807
					local incRect = portrait and Rect(incMinX - 4, box.y + 2, 48, box.height - 4) or Rect(panelX + panelW - 50, box.y + 2, 46, box.height - 4) -- 3810
					uiInkDraw:drawRect( -- 3813
						decRect, -- 3813
						hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 3813
						0.9, -- 3813
						toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 3813
					) -- 3813
					uiInkDraw:drawRect( -- 3814
						incRect, -- 3814
						hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 3814
						0.9, -- 3814
						toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 3814
					) -- 3814
					texts:put( -- 3815
						signBucket, -- 3815
						"-", -- 3815
						decRect.x + decRect.width * 0.5, -- 3815
						cy, -- 3815
						toColor(PALETTE.textBright), -- 3815
						0.5, -- 3815
						0.5, -- 3815
						"Center", -- 3815
						0.4, -- 3815
						0.95, -- 3815
						0.06 -- 3815
					) -- 3815
					texts:put( -- 3816
						signBucket, -- 3816
						"+", -- 3816
						incRect.x + incRect.width * 0.5, -- 3816
						cy, -- 3816
						toColor(PALETTE.textBright), -- 3816
						0.5, -- 3816
						0.5, -- 3816
						"Center", -- 3816
						0.4, -- 3816
						0.95, -- 3816
						0.06 -- 3816
					) -- 3816
					local valCenterX = portrait and decRect.x - 62 or (decRect.x + decRect.width + incRect.x) * 0.5 -- 3817
					local valStr = portrait and fitVisualText(val, 124, 18) or val -- 3818
					texts:put( -- 3819
						valBucket, -- 3819
						valStr, -- 3819
						valCenterX, -- 3819
						cy, -- 3819
						toColor(valCol), -- 3819
						0.5, -- 3819
						0.5, -- 3819
						"Center", -- 3819
						0.8, -- 3819
						active and 1 or 0.88, -- 3819
						0.08 -- 3819
					) -- 3819
				else -- 3819
					if hoverDec then -- 3819
						uiInkDraw:drawRect( -- 3822
							Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 3822
							toColor(PALETTE.rougeSoft, 90), -- 3822
							0.8, -- 3822
							toColor(PALETTE.amberCore, 165) -- 3822
						) -- 3822
					elseif hoverInc then -- 3822
						uiInkDraw:drawRect( -- 3824
							Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 3824
							toColor(PALETTE.rougeSoft, 90), -- 3824
							0.8, -- 3824
							toColor(PALETTE.amberCore, 165) -- 3824
						) -- 3824
					end -- 3824
					local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 3826
					texts:put( -- 3827
						valBucket, -- 3827
						decorated, -- 3827
						panelX + panelW - (portrait and 16 or 24), -- 3827
						cy, -- 3827
						toColor(valCol), -- 3827
						1, -- 3827
						0.5, -- 3827
						"Right", -- 3827
						1, -- 3827
						active and 1 or 0.86, -- 3827
						0.08 -- 3827
					) -- 3827
				end -- 3827
			end -- 3827
			i = i + 1 -- 3764
		end -- 3764
	end -- 3764
	local backY = portrait and pfr.bottomY + 10 or 40 + frame.safe.bottom * 0.45 -- 3832
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 3833
	texts:put( -- 3834
		"xs", -- 3834
		portrait and fitVisualText(hint, w - marginX * 2, 15) or hint, -- 3834
		w * 0.5, -- 3834
		portrait and backY + 8 or backY + 14, -- 3834
		toColor(PALETTE.textDim), -- 3834
		0.5, -- 3834
		0.5, -- 3834
		"Center", -- 3834
		1.2, -- 3834
		0.84, -- 3834
		0.08 -- 3834
	) -- 3834
	local clampStepRowIds = { -- 3837
		"masterVol", -- 3837
		"bgmVol", -- 3837
		"sfxVol", -- 3837
		"voiceVol", -- 3837
		"touchOpacity", -- 3837
		"touchScale" -- 3837
	} -- 3837
	local function isClampStepRow(id) -- 3838
		return __TS__ArrayIndexOf(clampStepRowIds, id) >= 0 -- 3838
	end -- 3838
	if frame.rightClick then -- 3838
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 3838
			self.settingsSelected = hoverRow -- 3842
			applyDelta(rows[hoverRow + 1].id, -1) -- 3843
			self:resetInput() -- 3844
			return false -- 3845
		end -- 3845
		self:emitSound("back") -- 3847
		return true -- 3848
	end -- 3848
	if wheelOnValueRow then -- 3848
		self.settingsSelected = hoverRow -- 3851
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 3852
		self:resetInput() -- 3853
		return false -- 3854
	end -- 3854
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 3857
	if hit >= 0 then -- 3857
		self.settingsSelected = hit -- 3859
		local rowId = rows[hit + 1].id -- 3860
		local clickDelta = isClampStepRow(rowId) and 1 or 2 -- 3861
		if rowId ~= "back" then -- 3861
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 3861
				clickDelta = -1 -- 3864
			elseif frame.pointer.x >= incMinX then -- 3864
				clickDelta = 1 -- 3866
			end -- 3866
		end -- 3866
		if applyDelta(rowId, clickDelta) then -- 3866
			return true -- 3870
		end -- 3870
		self:resetInput() -- 3872
		return false -- 3873
	end -- 3873
	if frame.keys.left or frame.prevTab then -- 3873
		local id = rows[self.settingsSelected + 1].id -- 3876
		if id ~= "back" then -- 3876
			applyDelta(id, -1) -- 3878
			self:resetInput() -- 3879
		end -- 3879
		return false -- 3881
	end -- 3881
	if frame.keys.right or frame.nextTab then -- 3881
		local id = rows[self.settingsSelected + 1].id -- 3884
		if id ~= "back" then -- 3884
			applyDelta(id, 1) -- 3886
			self:resetInput() -- 3887
		end -- 3887
		return false -- 3889
	end -- 3889
	if frame.keys.confirm then -- 3889
		local id = rows[self.settingsSelected + 1].id -- 3892
		if applyDelta( -- 3892
			id, -- 3893
			isClampStepRow(id) and 1 or 2 -- 3893
		) then -- 3893
			return true -- 3894
		end -- 3894
		self:resetInput() -- 3896
		return false -- 3897
	end -- 3897
	return false -- 3899
end -- 3652
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots, isTutorialStage) -- 3907
	if assistHintsEnabled == nil then -- 3907
		assistHintsEnabled = true -- 3918
	end -- 3918
	if safeUi == nil then -- 3918
		safeUi = ZERO_SAFE_INSETS -- 3920
	end -- 3920
	if isMaleRoguelike == nil then -- 3920
		isMaleRoguelike = false -- 3921
	end -- 3921
	if showLedgerEntry == nil then -- 3921
		showLedgerEntry = false -- 3922
	end -- 3922
	if canSaveSlots == nil then -- 3922
		canSaveSlots = false -- 3924
	end -- 3924
	if isTutorialStage == nil then -- 3924
		isTutorialStage = false -- 3925
	end -- 3925
	self.time = self.time + dt -- 3927
	local frame = self:readFrame(input, uiScale, safeUi) -- 3928
	if self.unsavedExit ~= nil then -- 3928
		return self:drawUnsavedExit( -- 3931
			self.unsavedExit, -- 3931
			frame, -- 3931
			uiDraw, -- 3931
			uiInkDraw, -- 3931
			uiArt, -- 3931
			texts, -- 3931
			w, -- 3931
			h -- 3931
		) -- 3931
	end -- 3931
	if self.pauseShowControls then -- 3931
		local allowReload = isMaleRoguelike or input.settings.reloadTipSeen -- 3935
		local ctrlAct = self:drawControls( -- 3936
			dt, -- 3936
			frame, -- 3936
			uiDraw, -- 3936
			uiInkDraw, -- 3936
			uiArt, -- 3936
			uiGlow, -- 3936
			texts, -- 3936
			w, -- 3936
			h, -- 3936
			"返回暂停", -- 3936
			false, -- 3936
			allowReload -- 3936
		) -- 3936
		if ctrlAct.type == "backTitle" then -- 3936
			self.pauseShowControls = false -- 3938
			self:resetInput() -- 3939
		end -- 3939
		return {type = "none"} -- 3941
	end -- 3941
	if self.pauseShowSettings then -- 3941
		if self:drawPauseSettings( -- 3941
			frame, -- 3945
			input, -- 3945
			uiDraw, -- 3945
			uiInkDraw, -- 3945
			uiArt, -- 3945
			uiGlow, -- 3945
			texts, -- 3945
			w, -- 3945
			h -- 3945
		) then -- 3945
			self.pauseShowSettings = false -- 3946
			self:resetInput() -- 3947
		end -- 3947
		return {type = "none"} -- 3949
	end -- 3949
	if self.pauseShowSaves then -- 3949
		local saveAct = self:drawSavesPanel( -- 3953
			frame, -- 3953
			uiDraw, -- 3953
			uiInkDraw, -- 3953
			uiArt, -- 3953
			uiGlow, -- 3953
			texts, -- 3953
			w, -- 3953
			h, -- 3953
			true, -- 3953
			canSaveSlots -- 3953
		) -- 3953
		if saveAct.type == "backPause" then -- 3953
			self.pauseShowSaves = false -- 3955
			self:resetInput() -- 3956
			return {type = "none"} -- 3957
		end -- 3957
		if saveAct.type == "loadSlot" then -- 3957
			self.pauseShowSaves = false -- 3960
			return saveAct -- 3961
		end -- 3961
		return saveAct -- 3963
	end -- 3963
	if frame.back or frame.rightClick then -- 3963
		self.pauseShowControls = false -- 3967
		self.pauseShowSettings = false -- 3968
		self.pauseShowSaves = false -- 3969
		self:emitSound("pauseClose") -- 3970
		return {type = "resume"} -- 3971
	end -- 3971
	local allowFs = canToggleFullscreen() -- 3974
	local allowQuit = canQuitApp() -- 3975
	local pauseItems = __TS__ArrayFilter( -- 3976
		PAUSE_ITEMS, -- 3976
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) and (not isTutorialStage or item.id ~= "saves") end -- 3976
	) -- 3976
	if self.pauseSelected >= #pauseItems then -- 3976
		self.pauseSelected = 0 -- 3983
	end -- 3983
	local portrait = isPortraitCanvas(w, h) -- 3986
	local pfr = computePortraitFrame(w, h, frame.safe) -- 3987
	uiDraw:drawRect( -- 3988
		Rect(0, 0, w, h), -- 3988
		Color(8, 10, 16, 102) -- 3988
	) -- 3988
	if portrait then -- 3988
		fillVGradRect( -- 3990
			uiDraw, -- 3990
			0, -- 3990
			0, -- 3990
			w, -- 3990
			h * 0.68, -- 3990
			Color(9, 11, 18, 238), -- 3990
			Color(10, 13, 21, 0) -- 3990
		) -- 3990
	else -- 3990
		fillHGradRect( -- 3992
			uiDraw, -- 3992
			0, -- 3992
			0, -- 3992
			w * 0.27 + frame.safe.left, -- 3992
			h, -- 3992
			Color(9, 11, 18, 232), -- 3992
			Color(10, 13, 21, 198) -- 3992
		) -- 3992
		fillHGradRect( -- 3993
			uiDraw, -- 3993
			w * 0.27 + frame.safe.left, -- 3993
			0, -- 3993
			w * 0.21, -- 3993
			h, -- 3993
			Color(10, 13, 21, 198), -- 3993
			Color(10, 13, 21, 0) -- 3993
		) -- 3993
	end -- 3993
	local menuX = portrait and pfr.marginX or 110 + frame.safe.left * 0.6 -- 3996
	local veryCompact = #pauseItems >= 10 -- 3997
	local compact = #pauseItems > 8 -- 3998
	local headY = portrait and pfr.topY or (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 3999
	if portrait then -- 3999
		drawSilkVeil( -- 4003
			uiDraw, -- 4003
			uiArt, -- 4003
			"pause_veil_p", -- 4003
			w * 0.5, -- 4003
			headY - 60, -- 4003
			w - pfr.marginX * 0.8, -- 4003
			96, -- 4003
			PALETTE.inkWash, -- 4003
			0.42, -- 4003
			0 -- 4003
		) -- 4003
	else -- 4003
		uiArt:tryPlace( -- 4005
			"ink_vstream", -- 4005
			"pause_vstream", -- 4005
			menuX - 32, -- 4005
			h * 0.5, -- 4005
			34, -- 4005
			h * 0.78, -- 4005
			{ -- 4005
				color = toColor(PALETTE.silkDim), -- 4006
				opacity = 0.48, -- 4006
				layer = 1 -- 4006
			} -- 4006
		) -- 4006
		drawMistCurve( -- 4008
			uiArt, -- 4008
			"pause_mist", -- 4008
			menuX + 118, -- 4008
			headY - 8, -- 4008
			290, -- 4008
			72, -- 4008
			PALETTE.jadeMist, -- 4008
			0.2, -- 4008
			-1 -- 4008
		) -- 4008
	end -- 4008
	texts:put( -- 4011
		"banner", -- 4011
		"暂歇", -- 4011
		menuX + (portrait and 0 or 16), -- 4011
		headY, -- 4011
		toColor(PALETTE.textBright), -- 4011
		0, -- 4011
		0.5, -- 4011
		"Left", -- 4011
		portrait and 5 or 10, -- 4011
		0.98, -- 4011
		0.1 -- 4011
	) -- 4011
	texts:put( -- 4012
		"xs", -- 4012
		"月夜暂驻 · 卷页留痕", -- 4012
		menuX + (portrait and 2 or 18), -- 4012
		headY - (portrait and 34 or 36), -- 4012
		toColor(PALETTE.textDim), -- 4012
		0, -- 4012
		0.5, -- 4012
		"Left", -- 4012
		1.6, -- 4012
		0.8, -- 4012
		0.08 -- 4012
	) -- 4012
	drawHairline( -- 4013
		uiInkDraw, -- 4013
		uiArt, -- 4013
		"pause_div", -- 4013
		portrait and w * 0.5 or menuX + 124, -- 4013
		headY - (portrait and 50 or 56), -- 4013
		portrait and w - menuX * 2 or 240, -- 4013
		PALETTE.silkDim, -- 4013
		0.58, -- 4013
		true, -- 4013
		2 -- 4013
	) -- 4013
	local touchPause = frame.mode == "touch" -- 4015
	local portraitRowH = 56 -- 4016
	local rowStep = veryCompact and (touchPause and 39 or 37) or (compact and 42 or 46) -- 4017
	local rowH = veryCompact and (touchPause and 36 or 32) or (compact and (touchPause and 40 or 36) or 38) -- 4018
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 4019
	if portrait then -- 4019
		local listTop = headY - 86 -- 4021
		local listBottom = pfr.bottomY + 46 -- 4022
		local avail = math.max(#pauseItems * 48, listTop - listBottom) -- 4023
		rowStep = math.min( -- 4024
			62, -- 4024
			math.floor(avail / #pauseItems) -- 4024
		) -- 4024
		rowH = math.min(portraitRowH, rowStep - 6) -- 4025
		firstY = listTop - rowH -- 4026
	end -- 4026
	local rowW = portrait and w - menuX * 2 or 286 -- 4028
	local boxes = {} -- 4029
	local i = 0 -- 4030
	do -- 4030
		i = 0 -- 4031
		while i < #pauseItems do -- 4031
			boxes[#boxes + 1] = Rect(portrait and menuX or menuX - 10, firstY - i * rowStep, rowW, rowH) -- 4032
			i = i + 1 -- 4031
		end -- 4031
	end -- 4031
	local prevPauseSel = self.pauseSelected -- 4034
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 4035
	if self.pauseSelected ~= prevPauseSel then -- 4035
		self:emitSound("hover") -- 4037
	end -- 4037
	do -- 4037
		i = 0 -- 4040
		while i < #pauseItems do -- 4040
			local iy = boxes[i + 1].y -- 4041
			local active = self.pauseSelected == i -- 4042
			local cy = iy + rowH * 0.5 -- 4043
			local shiftX = active and 10 or 0 -- 4044
			local item = pauseItems[i + 1] -- 4045
			local label = item.zh -- 4046
			if item.id == "retry" and isTutorialStage then -- 4046
				label = "重练当前小节" -- 4048
			elseif item.id == "chapters" and isTutorialStage then -- 4048
				label = "跳过当前小节" -- 4050
			elseif item.id == "retry" and isMaleRoguelike then -- 4050
				label = "重开本轮护送" -- 4052
			elseif item.id == "assist" then -- 4052
				label = assistHintsEnabled and "游戏辅助：开" or "游戏辅助：关" -- 4054
			elseif item.id == "fullscreen" then -- 4054
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 4056
			elseif item.id == "settings" then -- 4056
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 4058
			end -- 4058
			if active then -- 4058
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 4062
				drawSilkRibbon( -- 4063
					uiDraw, -- 4063
					uiArt, -- 4063
					"pause_rib_" .. tostring(i), -- 4063
					portrait and menuX + rowW * 0.5 or menuX + 116, -- 4063
					cy, -- 4063
					portrait and rowW - 8 or 282, -- 4063
					rowH, -- 4063
					PALETTE.rougeSoft, -- 4063
					0.54 * breathe, -- 4063
					0 -- 4063
				) -- 4063
				drawHairline( -- 4064
					uiInkDraw, -- 4064
					uiArt, -- 4064
					"pause_line_" .. tostring(i), -- 4064
					portrait and w * 0.5 or menuX + 106, -- 4064
					iy + 3, -- 4064
					portrait and rowW - 70 or 210, -- 4064
					PALETTE.silkLine, -- 4064
					0.42 * breathe, -- 4064
					false, -- 4064
					2 -- 4064
				) -- 4064
				drawBlossomDot( -- 4065
					uiInkDraw, -- 4065
					uiArt, -- 4065
					"pause_dot_" .. tostring(i), -- 4065
					menuX + (portrait and 16 or 12), -- 4065
					cy, -- 4065
					15, -- 4065
					PALETTE.rouge, -- 4065
					0.96, -- 4065
					4 -- 4065
				) -- 4065
				fillRadialGlow( -- 4066
					uiGlow, -- 4066
					menuX + (portrait and 16 or 12), -- 4066
					cy, -- 4066
					22, -- 4066
					16, -- 4066
					toColor(PALETTE.rouge, 26 * breathe), -- 4066
					Color(182, 58, 56, 0), -- 4066
					10 -- 4066
				) -- 4066
			else -- 4066
				drawBlossomDot( -- 4068
					uiInkDraw, -- 4068
					uiArt, -- 4068
					"pause_dot_" .. tostring(i), -- 4068
					menuX + (portrait and 16 or 12), -- 4068
					cy, -- 4068
					8, -- 4068
					PALETTE.silkDim, -- 4068
					0.4, -- 4068
					3 -- 4068
				) -- 4068
			end -- 4068
			texts:put( -- 4071
				compact and not portrait and "sm" or "md", -- 4072
				label, -- 4073
				menuX + (portrait and 44 or 32) + shiftX, -- 4074
				cy, -- 4075
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 4076
				0, -- 4077
				0.5, -- 4078
				"Left", -- 4079
				active and 3.4 or 2.2, -- 4080
				active and 1 or 0.88, -- 4081
				0.1 -- 4082
			) -- 4082
			i = i + 1 -- 4040
		end -- 4040
	end -- 4040
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 4086
	if portrait then -- 4086
		texts:put( -- 4088
			"xs", -- 4088
			fitVisualText(pauseFooter, w - menuX * 2, 15), -- 4088
			w * 0.5, -- 4088
			pfr.bottomY + 14, -- 4088
			toColor(PALETTE.textDim), -- 4088
			0.5, -- 4088
			0.5, -- 4088
			"Center", -- 4088
			1.2, -- 4088
			0.86, -- 4088
			0.08 -- 4088
		) -- 4088
	else -- 4088
		texts:put( -- 4090
			"xs", -- 4090
			pauseFooter, -- 4090
			menuX + 12, -- 4090
			38 + frame.safe.bottom * 0.4, -- 4090
			toColor(PALETTE.textDim), -- 4090
			0, -- 4090
			0.5, -- 4090
			"Left", -- 4090
			1.2, -- 4090
			0.86, -- 4090
			0.08 -- 4090
		) -- 4090
	end -- 4090
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 4093
	if hit >= 0 or frame.keys.confirm then -- 4093
		local idx = hit >= 0 and hit or self.pauseSelected -- 4095
		local id = pauseItems[idx + 1].id -- 4096
		if id == "controls" then -- 4096
			self.tutorialBook:reset(frame.mode) -- 4098
			self.controlsTab = self.tutorialBook.modeTab -- 4099
			self.controlsTabManual = false -- 4100
			self.pauseShowControls = true -- 4101
			self:emitSound("confirm") -- 4102
			self:resetInput() -- 4103
			return {type = "none"} -- 4104
		end -- 4104
		if id == "settings" then -- 4104
			self:openPauseSettings() -- 4107
			self:emitSound("confirm") -- 4108
			return {type = "none"} -- 4109
		end -- 4109
		if id == "saves" then -- 4109
			self:openSaves(true) -- 4112
			self:emitSound("confirm") -- 4113
			return {type = "none"} -- 4114
		end -- 4114
		if id == "ledger" then -- 4114
			if onOpenLedger ~= nil then -- 4114
				onOpenLedger() -- 4118
			end -- 4118
			self.pauseShowControls = false -- 4120
			self.pauseShowSettings = false -- 4121
			self:emitSound("confirm") -- 4122
			return {type = "resume"} -- 4123
		end -- 4123
		if id == "assist" then -- 4123
			if onToggleAssist ~= nil then -- 4123
				onToggleAssist() -- 4127
			end -- 4127
			self:emitSound("toggle") -- 4129
			self:resetInput() -- 4130
			return {type = "none"} -- 4131
		end -- 4131
		if id == "fullscreen" then -- 4131
			self:emitSound("toggle") -- 4134
			self:resetInput() -- 4135
			return {type = "toggleFullscreen"} -- 4136
		end -- 4136
		self.pauseShowControls = false -- 4138
		self.pauseShowSettings = false -- 4139
		if id == "resume" then -- 4139
			self:emitSound("pauseClose") -- 4140
			return {type = "resume"} -- 4140
		end -- 4140
		if id == "retry" then -- 4140
			self:emitSound("confirm") -- 4142
			return {type = isTutorialStage and "tutorialResetStep" or "retry"} -- 4143
		end -- 4143
		if id == "chapters" then -- 4143
			self:emitSound("confirm") -- 4146
			return {type = isTutorialStage and "tutorialSkipStep" or "openChapters"} -- 4147
		end -- 4147
		if id == "quit" then -- 4147
			self:emitSound("back") -- 4149
			return {type = "quit"} -- 4149
		end -- 4149
		self:emitSound("back") -- 4150
		return {type = "toTitle"} -- 4151
	end -- 4151
	return {type = "none"} -- 4153
end -- 3907
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 4160
	if frame.back or frame.rightClick then -- 4160
		self:emitSound("back") -- 4171
		return {type = "backTitle"} -- 4172
	end -- 4172
	uiDraw:drawRect( -- 4176
		Rect(0, 0, w, h), -- 4176
		Color(7, 9, 15, 214) -- 4176
	) -- 4176
	local cx = w * 0.5 -- 4177
	local portrait = isPortraitCanvas(w, h) -- 4178
	local pfr = computePortraitFrame(w, h, frame.safe) -- 4179
	local reunion = self.epilogueEnding == "reunion" -- 4180
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 4181
	drawMistCurve( -- 4182
		uiArt, -- 4182
		"ep_mist", -- 4182
		cx, -- 4182
		h * (portrait and 0.7 or 0.62), -- 4182
		portrait and math.min(w * 0.9, 520) or 620, -- 4182
		portrait and 100 or 120, -- 4182
		accentCol, -- 4182
		0.2, -- 4182
		0 -- 4182
	) -- 4182
	fillRadialGlow( -- 4183
		uiGlow, -- 4183
		cx, -- 4183
		h * (portrait and 0.76 or 0.68), -- 4183
		portrait and 190 or 220, -- 4183
		portrait and 120 or 140, -- 4183
		toColor(accentCol, 28), -- 4183
		Color(10, 14, 22, 0), -- 4183
		18 -- 4183
	) -- 4183
	local titleY = portrait and h * 0.78 or h * 0.72 -- 4186
	local titleCx = portrait and cx - math.min(90, w * 0.17) or cx - 18 -- 4187
	texts:put( -- 4188
		"title", -- 4188
		"向西守望", -- 4188
		titleCx, -- 4188
		titleY, -- 4188
		toColor(PALETTE.textBright), -- 4188
		0.5, -- 4188
		0.5, -- 4188
		"Center", -- 4188
		portrait and 8 or 12, -- 4188
		0.98, -- 4188
		0.12 -- 4188
	) -- 4188
	drawLoneSeal( -- 4189
		uiInkDraw, -- 4189
		uiArt, -- 4189
		texts, -- 4189
		"ep_seal", -- 4189
		cx + (portrait and math.min(120, w * 0.24) or 148), -- 4189
		titleY - 2, -- 4189
		24, -- 4189
		46, -- 4189
		"守", -- 4189
		"望", -- 4189
		PALETTE.sealRed, -- 4189
		PALETTE.sealText, -- 4189
		0.94, -- 4189
		4 -- 4189
	) -- 4189
	drawHairline( -- 4190
		uiInkDraw, -- 4190
		uiArt, -- 4190
		"ep_div", -- 4190
		cx, -- 4190
		titleY - (portrait and 50 or 46), -- 4190
		portrait and math.min(w * 0.72, 360) or 360, -- 4190
		PALETTE.silkDim, -- 4190
		0.62, -- 4190
		true, -- 4190
		2 -- 4190
	) -- 4190
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 4192
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 4193
	texts:put( -- 4196
		"md", -- 4196
		endingTitle, -- 4196
		cx, -- 4196
		titleY - 76, -- 4196
		toColor(PALETTE.amberCore), -- 4196
		0.5, -- 4196
		0.5, -- 4196
		"Center", -- 4196
		3.2, -- 4196
		0.96, -- 4196
		0.08 -- 4196
	) -- 4196
	texts:put( -- 4197
		"sm", -- 4197
		portrait and fitVisualText(verse, w - pfr.marginX * 2, 18) or verse, -- 4197
		cx, -- 4197
		titleY - 114, -- 4197
		toColor(PALETTE.textMid), -- 4197
		0.5, -- 4197
		0.5, -- 4197
		"Center", -- 4197
		1, -- 4197
		0.92, -- 4197
		0.08 -- 4197
	) -- 4197
	if self.epilogueBothCleared then -- 4197
		local wellW = portrait and w - pfr.marginX * 2 or 560 -- 4200
		drawSilkVeil( -- 4201
			uiDraw, -- 4201
			uiArt, -- 4201
			"ep_well_veil", -- 4201
			cx, -- 4201
			titleY - 152, -- 4201
			wellW, -- 4201
			30, -- 4201
			PALETTE.inkWarm, -- 4201
			0.68, -- 4201
			0 -- 4201
		) -- 4201
		local wellText = "双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光" -- 4202
		texts:put( -- 4203
			"xs", -- 4203
			portrait and fitVisualText(wellText, wellW - 24, 15) or wellText, -- 4203
			cx, -- 4203
			titleY - 152, -- 4203
			toColor(PALETTE.cyanCore), -- 4203
			0.5, -- 4203
			0.5, -- 4203
			"Center", -- 4203
			1, -- 4203
			0.9, -- 4203
			0.08 -- 4203
		) -- 4203
	end -- 4203
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 4206
	local btnW = portrait and w - pfr.marginX * 2 or 286 -- 4211
	local btnH = portrait and 64 or 44 -- 4212
	local gap = portrait and 16 or 14 -- 4213
	local baseY = portrait and math.max(170, h * 0.3) or math.max(150, h * 0.34) -- 4214
	local boxes = {} -- 4215
	local i = 0 -- 4216
	do -- 4216
		i = 0 -- 4217
		while i < #items do -- 4217
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 4218
			i = i + 1 -- 4217
		end -- 4217
	end -- 4217
	local prevEpSel = self.epilogueSelected -- 4220
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 4221
	if self.epilogueSelected ~= prevEpSel then -- 4221
		self:emitSound("hover") -- 4223
	end -- 4223
	do -- 4223
		i = 0 -- 4226
		while i < #items do -- 4226
			local box = boxes[i + 1] -- 4227
			local active = self.epilogueSelected == i -- 4228
			local cy = box.y + box.height * 0.5 -- 4229
			if active then -- 4229
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 4231
				drawSilkRibbon( -- 4232
					uiDraw, -- 4232
					uiArt, -- 4232
					"ep_rib_" .. tostring(i), -- 4232
					cx, -- 4232
					cy, -- 4232
					btnW + 24, -- 4232
					btnH, -- 4232
					PALETTE.rougeSoft, -- 4232
					0.62 * breathe, -- 4232
					0 -- 4232
				) -- 4232
				drawHairline( -- 4233
					uiInkDraw, -- 4233
					uiArt, -- 4233
					"ep_line_" .. tostring(i), -- 4233
					cx, -- 4233
					box.y + 3, -- 4233
					btnW - 44, -- 4233
					PALETTE.silkLine, -- 4233
					0.48 * breathe, -- 4233
					false, -- 4233
					2 -- 4233
				) -- 4233
				drawBlossomDot( -- 4234
					uiInkDraw, -- 4234
					uiArt, -- 4234
					"ep_dot_" .. tostring(i), -- 4234
					box.x + (portrait and 30 or 22), -- 4234
					cy, -- 4234
					13, -- 4234
					PALETTE.rouge, -- 4234
					0.96, -- 4234
					4 -- 4234
				) -- 4234
			else -- 4234
				drawSilkVeil( -- 4236
					uiDraw, -- 4236
					uiArt, -- 4236
					"ep_idle_" .. tostring(i), -- 4236
					cx, -- 4236
					cy, -- 4236
					btnW, -- 4236
					btnH - 2, -- 4236
					PALETTE.inkWash, -- 4236
					0.58, -- 4236
					0 -- 4236
				) -- 4236
				drawBlossomDot( -- 4237
					uiInkDraw, -- 4237
					uiArt, -- 4237
					"ep_dot_" .. tostring(i), -- 4237
					box.x + (portrait and 30 or 22), -- 4237
					cy, -- 4237
					8, -- 4237
					PALETTE.silkDim, -- 4237
					0.42, -- 4237
					3 -- 4237
				) -- 4237
			end -- 4237
			texts:put( -- 4239
				"sm", -- 4240
				items[i + 1].zh, -- 4241
				cx + 6, -- 4242
				cy, -- 4243
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 4244
				0.5, -- 4245
				0.5, -- 4246
				"Center", -- 4247
				active and 2.6 or 1.6, -- 4248
				active and 1 or 0.88, -- 4249
				0.08 -- 4250
			) -- 4250
			i = i + 1 -- 4226
		end -- 4226
	end -- 4226
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 4254
	if portrait then -- 4254
		texts:put( -- 4256
			"xs", -- 4256
			fitVisualText(footer, w - pfr.marginX * 2, 15), -- 4256
			cx, -- 4256
			pfr.bottomY + 16, -- 4256
			toColor(PALETTE.textDim), -- 4256
			0.5, -- 4256
			0.5, -- 4256
			"Center", -- 4256
			1.2, -- 4256
			0.84, -- 4256
			0.08 -- 4256
		) -- 4256
	else -- 4256
		texts:put( -- 4258
			"xs", -- 4258
			footer, -- 4258
			cx, -- 4258
			38 + frame.safe.bottom * 0.4, -- 4258
			toColor(PALETTE.textDim), -- 4258
			0.5, -- 4258
			0.5, -- 4258
			"Center", -- 4258
			1.2, -- 4258
			0.84, -- 4258
			0.08 -- 4258
		) -- 4258
	end -- 4258
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 4261
	if hit >= 0 or frame.keys.confirm then -- 4261
		local idx = hit >= 0 and hit or self.epilogueSelected -- 4263
		local id = items[idx + 1].id -- 4264
		if id == "history" then -- 4264
			self:emitSound("confirm") -- 4265
			return {type = "openHistory"} -- 4265
		end -- 4265
		if id == "replay" then -- 4265
			self:emitSound("start") -- 4266
			return {type = "replayStory"} -- 4266
		end -- 4266
		self:emitSound("back") -- 4267
		return {type = "backTitle"} -- 4268
	end -- 4268
	return {type = "none"} -- 4270
end -- 4160
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 4277
	if frame.back or frame.rightClick then -- 4277
		self:emitSound("back") -- 4288
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4289
	end -- 4289
	local total = #HISTORY_CARDS -- 4292
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 or frame.swipeRight then -- 4292
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 4294
		self:emitSound("toggle") -- 4295
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 or frame.swipeLeft then -- 4295
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 4297
		self:emitSound("toggle") -- 4298
	end -- 4298
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 4300
	uiDraw:drawRect( -- 4302
		Rect(0, 0, w, h), -- 4302
		Color(7, 9, 15, 206) -- 4302
	) -- 4302
	local cx = w * 0.5 -- 4303
	local portrait = isPortraitCanvas(w, h) -- 4304
	local pfr = computePortraitFrame(w, h, frame.safe) -- 4305
	local touchNavP = frame.mode == "touch" -- 4306
	local navHp = portrait and (touchNavP and 44 or 38) or 34 -- 4307
	local navYp = portrait and pfr.bottomY + 10 or 0 -- 4308
	local pageW = portrait and w - pfr.marginX * 2 or math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 4309
	local pageH = portrait and math.max(360, pfr.topY + 8 - (navYp + navHp + 16)) or math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 4312
	local px = cx - pageW * 0.5 -- 4315
	local py = portrait and navYp + navHp + 16 or (h - pageH) * 0.5 + 14 -- 4316
	local midY = py + pageH * 0.5 -- 4317
	uiArt:tryPlace( -- 4319
		"ink_frame_mask", -- 4319
		"hist_shadow", -- 4319
		cx, -- 4319
		midY - 6, -- 4319
		pageW + 52, -- 4319
		pageH + 46, -- 4319
		{ -- 4319
			color = toColor(PALETTE.voidDark), -- 4320
			opacity = 0.84, -- 4320
			layer = -1 -- 4320
		} -- 4320
	) -- 4320
	if not uiArt:tryPlace( -- 4320
		"ink_song_paper", -- 4322
		"hist_paper", -- 4322
		cx, -- 4322
		midY, -- 4322
		pageW, -- 4322
		pageH, -- 4322
		{opacity = 0.98, layer = 1} -- 4322
	) then -- 4322
		uiDraw:drawRect( -- 4323
			Rect(px, py, pageW, pageH), -- 4323
			toColor(PALETTE.xuanPaper, 248), -- 4323
			1, -- 4323
			toColor(PALETTE.silkDim, 180) -- 4323
		) -- 4323
	end -- 4323
	fillRadialGlow( -- 4325
		uiGlow, -- 4325
		cx, -- 4325
		midY + 40, -- 4325
		260, -- 4325
		140, -- 4325
		Color(236, 224, 202, 16), -- 4325
		Color(236, 224, 202, 0), -- 4325
		14 -- 4325
	) -- 4325
	local inX = px + 42 -- 4328
	local inY = py + 32 -- 4329
	local inW = pageW - 84 -- 4330
	local inH = pageH - 64 -- 4331
	local redSilk = toColor(PALETTE.rouge, 118) -- 4332
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 4333
	uiInkDraw:drawRect( -- 4334
		Rect(inX, inY, inW, inH), -- 4334
		Color(0, 0, 0, 0), -- 4334
		0.95, -- 4334
		redSilk -- 4334
	) -- 4334
	uiInkDraw:drawRect( -- 4335
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 4335
		Color(0, 0, 0, 0), -- 4335
		0.55, -- 4335
		redSilkFaint -- 4335
	) -- 4335
	local headY = inY + inH - 30 -- 4338
	texts:put( -- 4339
		"md", -- 4339
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 4339
		inX + 20, -- 4339
		headY, -- 4339
		toColor(PALETTE.xuanInk), -- 4339
		0, -- 4339
		0.5, -- 4339
		"Left", -- 4339
		2, -- 4339
		0.96, -- 4339
		0 -- 4339
	) -- 4339
	texts:put( -- 4340
		"xs", -- 4340
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 4340
		inX + inW - 20, -- 4340
		headY, -- 4340
		toColor(PALETTE.rouge), -- 4340
		1, -- 4340
		0.5, -- 4340
		"Right", -- 4340
		1.8, -- 4340
		0.88, -- 4340
		0 -- 4340
	) -- 4340
	uiInkDraw:drawSegment( -- 4341
		Vec2(inX + 14, headY - 22), -- 4341
		Vec2(inX + inW - 14, headY - 22), -- 4341
		0.85, -- 4341
		redSilk -- 4341
	) -- 4341
	texts:put( -- 4344
		"xs", -- 4344
		card.subtitle, -- 4344
		inX + 20, -- 4344
		headY - 42, -- 4344
		toColor(PALETTE.xuanInkSub), -- 4344
		0, -- 4344
		0.5, -- 4344
		"Left", -- 4344
		1.4, -- 4344
		0.86, -- 4344
		0 -- 4344
	) -- 4344
	local function wrapZh(src, maxUnits) -- 4347
		local out = {} -- 4348
		local buf = "" -- 4349
		local units = 0 -- 4350
		local ci = 0 -- 4351
		while ci < #src do -- 4351
			local b = __TS__StringCharCodeAt(src, ci) -- 4353
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 4354
			local ch = __TS__StringSlice(src, ci, ci + step) -- 4355
			local u = b < 128 and 0.56 or 1.02 -- 4356
			if units + u > maxUnits and buf ~= "" then -- 4356
				out[#out + 1] = buf -- 4358
				buf = ch -- 4359
				units = u -- 4360
			else -- 4360
				buf = buf .. ch -- 4362
				units = units + u -- 4363
			end -- 4363
			ci = ci + step -- 4365
		end -- 4365
		if buf ~= "" then -- 4365
			out[#out + 1] = buf -- 4368
		end -- 4368
		return out -- 4370
	end -- 4347
	local charsPerLine = portrait and math.max( -- 4373
		14, -- 4374
		math.floor((inW - 44) / 20) -- 4374
	) or math.max( -- 4374
		24, -- 4375
		math.floor((inW - 44) / 20) -- 4375
	) -- 4375
	local cursorY = headY - (portrait and 84 or 76) -- 4376
	local pi = 0 -- 4377
	do -- 4377
		pi = 0 -- 4378
		while pi < #card.paragraphs do -- 4378
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 4379
			local li = 0 -- 4380
			do -- 4380
				li = 0 -- 4381
				while li < #lines do -- 4381
					texts:put( -- 4382
						"sm", -- 4382
						lines[li + 1], -- 4382
						inX + 22, -- 4382
						cursorY, -- 4382
						toColor(PALETTE.xuanInk), -- 4382
						0, -- 4382
						0.5, -- 4382
						"Left", -- 4382
						0.6, -- 4382
						0.94, -- 4382
						0 -- 4382
					) -- 4382
					cursorY = cursorY - (portrait and 28 or 30) -- 4383
					li = li + 1 -- 4381
				end -- 4381
			end -- 4381
			cursorY = cursorY - 12 -- 4385
			pi = pi + 1 -- 4378
		end -- 4378
	end -- 4378
	local footY = inY + 26 -- 4389
	uiInkDraw:drawSegment( -- 4390
		Vec2(inX + 14, footY + 20), -- 4390
		Vec2(inX + inW - 14, footY + 20), -- 4390
		0.6, -- 4390
		redSilkFaint -- 4390
	) -- 4390
	texts:put( -- 4391
		"xs", -- 4391
		card.footnote, -- 4391
		inX + 20, -- 4391
		footY, -- 4391
		toColor(PALETTE.xuanInkSub), -- 4391
		0, -- 4391
		0.5, -- 4391
		"Left", -- 4391
		0.4, -- 4391
		0.84, -- 4391
		0 -- 4391
	) -- 4391
	local touchNav = frame.mode == "touch" -- 4394
	local navH = portrait and navHp or (touchNav and 44 or 34) -- 4395
	local navY = portrait and navYp or math.max(24, py - (navH + 12)) -- 4396
	local navGap = portrait and 10 or 0 -- 4397
	local navW = portrait and math.floor((w - pfr.marginX * 2 - navGap * 2) / 3) or (touchNav and 152 or 132) -- 4398
	local prevBox = portrait and Rect(pfr.marginX, navY, navW, navH) or Rect(cx - navW - 158, navY, navW, navH) -- 4401
	local backBox = portrait and Rect(pfr.marginX + navW + navGap, navY, navW, navH) or Rect(cx - 94, navY, 188, navH) -- 4404
	local nextBox = portrait and Rect(pfr.marginX + (navW + navGap) * 2, navY, navW, navH) or Rect(cx + 158, navY, navW, navH) -- 4407
	local function drawNavBtn(box, tag, label) -- 4411
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 4412
		drawSilkVeil( -- 4413
			uiDraw, -- 4413
			uiArt, -- 4413
			"hist_btn_" .. tag, -- 4413
			box.x + box.width * 0.5, -- 4413
			box.y + box.height * 0.5, -- 4413
			box.width, -- 4413
			box.height, -- 4413
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 4413
			hover and 0.86 or 0.72, -- 4413
			2 -- 4413
		) -- 4413
		texts:put( -- 4414
			"xs", -- 4414
			label, -- 4414
			box.x + box.width * 0.5, -- 4414
			box.y + box.height * 0.5, -- 4414
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 4414
			0.5, -- 4414
			0.5, -- 4414
			"Center", -- 4414
			1.4, -- 4414
			0.94, -- 4414
			0.08 -- 4414
		) -- 4414
		return hover and frame.click -- 4415
	end -- 4411
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 4411
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 4419
		self:emitSound("toggle") -- 4420
	end -- 4420
	if drawNavBtn(nextBox, "next", "下一篇") then -- 4420
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 4423
		self:emitSound("toggle") -- 4424
	end -- 4424
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 4424
		self:emitSound("back") -- 4427
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4428
	end -- 4428
	if frame.keys.confirm then -- 4428
		if self.historyCardIndex + 1 < total then -- 4428
			self.historyCardIndex = self.historyCardIndex + 1 -- 4433
			self:emitSound("toggle") -- 4434
		else -- 4434
			self:emitSound("back") -- 4436
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4437
		end -- 4437
	end -- 4437
	return {type = "none"} -- 4440
end -- 4277
return ____exports -- 4277
