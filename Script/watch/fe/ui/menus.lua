-- [ts]: menus.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayFindIndex = ____lualib.__TS__ArrayFindIndex -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
local __TS__StringSlice = ____lualib.__TS__StringSlice -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local __TS__ArraySplice = ____lualib.__TS__ArraySplice -- 1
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
local ____target = require("Script.watch.target") -- 30
local getActiveTarget = ____target.getActiveTarget -- 30
local ____dialogues = require("Script.watch.dialogues") -- 31
local HISTORY_CARDS = ____dialogues.HISTORY_CARDS -- 31
local ____text_layout = require("Script.watch.fe.ui.text_layout") -- 33
local wrapBlock = ____text_layout.wrapBlock -- 33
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
	self.tutorialBook = __TS__New(TutorialBookRenderer) -- 819
	self.controlsTab = "kbm" -- 821
	self.chaptersFromPause = false -- 841
	self.lastEndingSelected = SOLDIER_END_IDX >= 0 and SOLDIER_END_IDX or 0 -- 842
	self.chapterMuseumConfirm = false -- 843
	self.chapterMuseumConfirmSel = 1 -- 844
	self.pauseShowControls = false -- 845
	self.pauseShowSettings = false -- 846
	self.pauseShowSaves = false -- 847
	self.unsavedExitSel = 1 -- 849
	self.archiveMuseumInProgress = false -- 850
	self.titleConfirmNewGame = false -- 851
	self.titleConfirmSel = 1 -- 852
	self.titleTutorialPrompt = false -- 853
	self.titleTutorialSel = 0 -- 854
	self.settingsClearConfirm = false -- 856
	self.settingsClearSel = 1 -- 857
	self.saveConfirmKind = "" -- 859
	self.saveConfirmSlot = 1 -- 860
	self.saveConfirmSel = 1 -- 861
	self.controlsTabManual = false -- 862
	self.queuedKeys = {} -- 863
	self.queuedBack = false -- 864
	self.queuedSkip = false -- 865
	self.queuedPrevTab = false -- 866
	self.queuedNextTab = false -- 867
	self.splashTime = 0 -- 868
	self.splashGuardT = 0 -- 869
	self.time = 0 -- 870
end -- 759
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 791
	self.sessionRoomKey = roomKey -- 792
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 793
end -- 791
function MenuRenderer.prototype.setArchiveState(self, archive) -- 796
	self.archiveChildCleared = archive.childCleared == true -- 797
	self.archiveSoldierCleared = archive.soldierCleared == true -- 798
	self.archiveMuseumSeen = archive.museumSeen == true -- 799
	local mp = archive.museumPhase -- 800
	self.archiveMuseumInProgress = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 801
	self:syncContinueState() -- 802
end -- 796
function MenuRenderer.prototype.getChapterCount(self) -- 805
	return #CHAPTERS -- 806
end -- 805
function MenuRenderer.prototype.getChapterStationBox(self, index, w, h, safe) -- 809
	if safe == nil then -- 809
		safe = ZERO_SAFE_INSETS -- 809
	end -- 809
	if index < 0 or index >= #CHAPTERS then -- 809
		return nil -- 811
	end -- 811
	if isPortraitCanvas(w, h) then -- 811
		local ____opt_0 = computeChapterPortraitLayout(w, h, safe).stations[index + 1] -- 811
		return ____opt_0 and ____opt_0.box -- 814
	end -- 814
	local ____opt_2 = computeChapterLayout(w, h, safe).stations[index + 1] -- 814
	return ____opt_2 and ____opt_2.box -- 816
end -- 809
function MenuRenderer.prototype.emitSound(self, kind) -- 835
	if self.onUiSound ~= nil then -- 835
		self:onUiSound(kind) -- 837
	end -- 837
end -- 835
function MenuRenderer.prototype.resetSplash(self) -- 872
	self.splashTime = 0 -- 873
	self.splashGuardT = 0 -- 874
	self.queuedSkip = false -- 875
	self:resetInput() -- 876
end -- 872
function MenuRenderer.prototype.focusQuit(self, screen) -- 880
	if screen == "title" then -- 880
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 882
			TITLE_ITEMS, -- 884
			function(____, it) return it.id ~= "quit" end -- 884
		) -- 884
		local items = self.hasSession and ({ -- 885
			{id = "continue", zh = "继续游戏"}, -- 886
			table.unpack(baseItems) -- 886
		}) or baseItems -- 886
		local qIdx = __TS__ArrayFindIndex( -- 888
			items, -- 888
			function(____, it) return it.id == "quit" end -- 888
		) -- 888
		if qIdx >= 0 then -- 888
			self.selected = qIdx -- 890
		end -- 890
		self.titleConfirmNewGame = false -- 892
	elseif screen == "play" then -- 892
		self.unsavedExit = nil -- 894
		self.pauseShowControls = false -- 895
		self.pauseShowSettings = false -- 896
		self.pauseShowSaves = false -- 897
		self.saveConfirmKind = "" -- 898
		local allowFs = canToggleFullscreen() -- 899
		local allowQuit = canQuitApp() -- 900
		local pauseItems = __TS__ArrayFilter( -- 901
			PAUSE_ITEMS, -- 901
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 901
		) -- 901
		local qIdx = __TS__ArrayFindIndex( -- 906
			pauseItems, -- 906
			function(____, item) return item.id == "quit" end -- 906
		) -- 906
		if qIdx >= 0 then -- 906
			self.pauseSelected = qIdx -- 908
		end -- 908
	end -- 908
	self:resetInput() -- 911
end -- 880
function MenuRenderer.prototype.isShowingPauseControls(self) -- 914
	return self.pauseShowControls -- 915
end -- 914
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 918
	return self.pauseShowSettings -- 919
end -- 918
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 922
	return self.pauseShowSaves -- 923
end -- 922
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 926
	return self.titleConfirmNewGame -- 927
end -- 926
function MenuRenderer.prototype.isShowingTitleTutorialPrompt(self) -- 930
	return self.titleTutorialPrompt -- 931
end -- 930
function MenuRenderer.prototype.isShowingChapterMuseumConfirm(self) -- 934
	return self.chapterMuseumConfirm -- 935
end -- 934
function MenuRenderer.prototype.syncContinueState(self) -- 938
	local best -- 940
	local i = 0 -- 941
	do -- 941
		i = 0 -- 942
		while i < #self.saveSlots do -- 942
			do -- 942
				local slot = self.saveSlots[i + 1] -- 943
				if not slot.exists then -- 943
					goto __continue78 -- 945
				end -- 945
				if best == nil or slot.savedAt > best.savedAt then -- 945
					best = slot -- 948
				end -- 948
			end -- 948
			::__continue78:: -- 948
			i = i + 1 -- 942
		end -- 942
	end -- 942
	if best ~= nil then -- 942
		self.hasSession = true -- 952
		self.sessionRoute = best.route -- 953
		self:setSessionRoomKey(best.roomKey) -- 954
	elseif self.archiveMuseumInProgress then -- 954
		self.hasSession = true -- 956
		self.sessionRoute = "" -- 957
		self:setSessionRoomKey("museum") -- 958
	else -- 958
		self.hasSession = false -- 960
		self.sessionRoute = "" -- 961
		self:setSessionRoomKey("") -- 962
	end -- 962
end -- 938
function MenuRenderer.prototype.refreshSaveSlots(self) -- 966
	self.saveSlots = listSaveSlots() -- 967
	self:syncContinueState() -- 968
end -- 966
function MenuRenderer.prototype.openSaves(self, fromPause) -- 971
	if fromPause == nil then -- 971
		fromPause = false -- 971
	end -- 971
	self:refreshSaveSlots() -- 972
	self.saveSelected = fromPause and 1 or 0 -- 973
	self.saveActionSelected = 0 -- 974
	self.saveConfirmKind = "" -- 975
	self.saveConfirmSel = 1 -- 976
	self.pauseShowControls = false -- 977
	self.pauseShowSettings = false -- 978
	self.pauseShowSaves = fromPause -- 979
	self:resetInput() -- 980
end -- 971
function MenuRenderer.prototype.openSettings(self) -- 983
	self.settingsSelected = 0 -- 984
	self.settingsClearConfirm = false -- 985
	self.settingsClearSel = 1 -- 986
	self.titleConfirmNewGame = false -- 987
	self:resetInput() -- 988
end -- 983
function MenuRenderer.prototype.openPauseSettings(self) -- 991
	self.pauseShowControls = false -- 992
	self.pauseShowSaves = false -- 993
	self.pauseShowSettings = true -- 994
	self.settingsSelected = 0 -- 995
	self:resetInput() -- 996
end -- 991
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 999
	return self.chaptersFromPause -- 1000
end -- 999
function MenuRenderer.prototype.openChapters(self, roomIndex, route, zoneIdx) -- 1003
	if route == nil then -- 1003
		route = "" -- 1003
	end -- 1003
	self.unsavedExit = nil -- 1004
	self.chaptersFromPause = roomIndex ~= nil -- 1005
	self.chapterMuseumConfirm = false -- 1006
	self.chapterMuseumConfirmSel = 1 -- 1007
	local targetKey = roomIndex ~= nil and ROOMS[roomIndex + 1] ~= nil and ROOMS[roomIndex + 1].key or "" -- 1008
	local desiredRoute = route ~= "" and route or (targetKey == "tower" and "child" or "") -- 1009
	local found = __TS__ArrayFindIndex( -- 1012
		CHAPTERS, -- 1012
		function(____, chapter) return chapter.roomIndex == roomIndex and (zoneIdx == nil or chapter.zoneIdx == nil or chapter.zoneIdx == zoneIdx) and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 1012
	) -- 1012
	if found < 0 and roomIndex ~= nil then -- 1012
		found = __TS__ArrayFindIndex( -- 1016
			CHAPTERS, -- 1016
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 1016
		) -- 1016
	end -- 1016
	self.chapterSelected = math.max(0, found) -- 1019
	local ____opt_4 = CHAPTERS[self.chapterSelected + 1] -- 1019
	if ____opt_4 and ____opt_4.isEnding then -- 1019
		self.lastEndingSelected = self.chapterSelected -- 1021
	end -- 1021
	self.pauseShowControls = false -- 1023
	self.pauseShowSettings = false -- 1024
	self.pauseShowSaves = false -- 1025
	self.titleConfirmNewGame = false -- 1026
	self:resetInput() -- 1027
end -- 1003
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 1030
	self.unsavedExit = action -- 1031
	self.unsavedExitSel = 1 -- 1032
	self.chapterMuseumConfirm = false -- 1033
	self.chapterMuseumConfirmSel = 1 -- 1034
	self:resetInput() -- 1035
end -- 1030
function MenuRenderer.prototype.openPause(self) -- 1038
	self.unsavedExit = nil -- 1039
	self.chapterMuseumConfirm = false -- 1040
	self.chapterMuseumConfirmSel = 1 -- 1041
	self.pauseSelected = 0 -- 1042
	self.pauseShowControls = false -- 1043
	self.pauseShowSettings = false -- 1044
	self.pauseShowSaves = false -- 1045
	self.saveConfirmKind = "" -- 1046
	self:resetInput() -- 1047
end -- 1038
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 1050
	if ending == nil then -- 1050
		ending = "lamp" -- 1050
	end -- 1050
	if bothCleared == nil then -- 1050
		bothCleared = false -- 1050
	end -- 1050
	self.epilogueEnding = ending -- 1051
	self.epilogueBothCleared = bothCleared -- 1052
	self.epilogueSelected = 0 -- 1053
	self:resetInput() -- 1054
end -- 1050
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 1057
	if fromEpilogue == nil then -- 1057
		fromEpilogue = true -- 1057
	end -- 1057
	self.historyFromEpilogue = fromEpilogue -- 1058
	self.historyCardIndex = 0 -- 1059
	self:resetInput() -- 1060
end -- 1057
function MenuRenderer.prototype.triggerBack(self) -- 1064
	self.queuedBack = true -- 1065
end -- 1064
function MenuRenderer.prototype.resetInput(self) -- 1069
	self.queuedKeys = {} -- 1070
	self.queuedBack = false -- 1071
	self.queuedSkip = false -- 1072
	self.queuedPrevTab = false -- 1073
	self.queuedNextTab = false -- 1074
	self.controlsTabManual = false -- 1075
	self.touchPressActive = false -- 1076
	self.touchMovedDist = 0 -- 1077
end -- 1069
function MenuRenderer.prototype.onKeyEvent(self, key) -- 1081
	self.queuedSkip = true -- 1082
	if key == "Up" or key == "W" then -- 1082
		self.queuedKeys.up = true -- 1084
	elseif key == "Down" or key == "S" then -- 1084
		self.queuedKeys.down = true -- 1086
	elseif key == "Left" or key == "A" then -- 1086
		self.queuedKeys.left = true -- 1088
	elseif key == "Right" or key == "D" then -- 1088
		self.queuedKeys.right = true -- 1090
	elseif key == "Return" or key == "Space" then -- 1090
		self.queuedKeys.confirm = true -- 1092
	elseif key == "Escape" then -- 1092
		self.queuedBack = true -- 1094
	elseif key == "Q" or key == "Tab" then -- 1094
		self.queuedPrevTab = true -- 1096
	elseif key == "E" then -- 1096
		self.queuedNextTab = true -- 1098
	end -- 1098
end -- 1081
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 1102
	local queued = self.queuedKeys -- 1103
	local guarded = self.splashGuardT > 0 -- 1104
	local touchMode = input:isTouchMode() -- 1107
	local useUiPtr = input.uiInside or input.uiPressed or input.uiReleased -- 1108
	local rawX = useUiPtr and input.uiX or input.mx -- 1109
	local rawY = useUiPtr and input.uiY or input.my -- 1110
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 1111
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 1112
	local ____useUiPtr_6 -- 1113
	if useUiPtr then -- 1113
		____useUiPtr_6 = input.uiInside -- 1113
	else -- 1113
		____useUiPtr_6 = input.inside -- 1113
	end -- 1113
	local inside = ____useUiPtr_6 -- 1113
	local ptrX = rawX / scale -- 1114
	local ptrY = rawY / scale -- 1115
	local click = false -- 1117
	local swipeLeft = false -- 1118
	local swipeRight = false -- 1119
	if touchMode and useUiPtr then -- 1119
		if input.uiPressed then -- 1119
			self.touchPressActive = true -- 1123
			self.touchStartX = ptrX -- 1124
			self.touchStartY = ptrY -- 1125
			self.touchMovedDist = 0 -- 1126
		end -- 1126
		if input.uiHeld and self.touchPressActive then -- 1126
			local d = math.sqrt((ptrX - self.touchStartX) * (ptrX - self.touchStartX) + (ptrY - self.touchStartY) * (ptrY - self.touchStartY)) -- 1129
			if d > self.touchMovedDist then -- 1129
				self.touchMovedDist = d -- 1131
			end -- 1131
		end -- 1131
		if input.uiReleased then -- 1131
			local sdx = ptrX - self.touchStartX -- 1135
			local sdy = ptrY - self.touchStartY -- 1136
			if self.touchPressActive and math.abs(sdx) >= 56 and math.abs(sdx) > math.abs(sdy) * 1.4 then -- 1136
				swipeLeft = sdx < 0 -- 1138
				swipeRight = sdx > 0 -- 1139
			elseif not self.touchPressActive or self.touchMovedDist <= 26 then -- 1139
				click = input.uiInside -- 1141
			end -- 1141
			self.touchPressActive = false -- 1143
			self.touchMovedDist = 0 -- 1144
		end -- 1144
	else -- 1144
		local ____useUiPtr_7 -- 1147
		if useUiPtr then -- 1147
			____useUiPtr_7 = input.uiInside and input.uiPressed -- 1147
		else -- 1147
			____useUiPtr_7 = input.inside and input.fire.pressed -- 1147
		end -- 1147
		click = ____useUiPtr_7 -- 1147
	end -- 1147
	local frame = { -- 1150
		keys = { -- 1151
			up = queued.up == true or input.navUp, -- 1152
			down = queued.down == true or input.navDown, -- 1153
			left = queued.left == true or input.navLeft, -- 1154
			right = queued.right == true or input.navRight, -- 1155
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 1156
		}, -- 1156
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 1158
		prevTab = self.queuedPrevTab or input.navPrevTab, -- 1159
		nextTab = self.queuedNextTab or input.navNextTab, -- 1160
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 1161
		pointer = Vec2(ptrX, ptrY), -- 1162
		inside = inside, -- 1163
		click = not guarded and click, -- 1164
		rightClick = not guarded and input.uiRightPressed, -- 1165
		wheelY = input.uiWheelY, -- 1166
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 1167
		touchHeld = touchMode and input.uiHeld and inside, -- 1168
		swipeLeft = not guarded and swipeLeft, -- 1169
		swipeRight = not guarded and swipeRight, -- 1170
		mode = input.inputMode, -- 1171
		layout = input.gamepadLayout, -- 1172
		safe = safe -- 1173
	} -- 1173
	self.queuedKeys = {} -- 1175
	self.queuedBack = false -- 1176
	self.queuedSkip = false -- 1177
	self.queuedPrevTab = false -- 1178
	self.queuedNextTab = false -- 1179
	return frame -- 1180
end -- 1102
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 1183
	if allowWheel == nil then -- 1183
		allowWheel = true -- 1183
	end -- 1183
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1184
	if (frame.click or frame.touchHeld) and hit >= 0 then -- 1184
		return hit -- 1186
	end -- 1186
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 1186
		return (selected + #boxes - 1) % #boxes -- 1189
	end -- 1189
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 1189
		return (selected + 1) % #boxes -- 1192
	end -- 1192
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 1194
end -- 1183
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 1197
	if safeUi == nil then -- 1197
		safeUi = ZERO_SAFE_INSETS -- 1213
	end -- 1213
	self.time = self.time + dt -- 1215
	if self.splashGuardT > 0 then -- 1215
		self.splashGuardT = math.max( -- 1217
			0, -- 1217
			self.splashGuardT - math.min( -- 1217
				0.05, -- 1217
				math.max(0, dt) -- 1217
			) -- 1217
		) -- 1217
	end -- 1217
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 1219
	if screen ~= "splash" or splashDissolving then -- 1219
		if isPortraitCanvas(w, h) then -- 1219
			local artW = w -- 1223
			local artH = math.floor(artW * 9 / 16 + 0.5) -- 1224
			local artCy = h - math.max(0, safeUi.top * uiScale) - artH * 0.5 -- 1225
			if not backdropArt:tryPlace( -- 1225
				"title_backdrop", -- 1226
				"menu_landscape", -- 1226
				w * 0.5, -- 1226
				artCy, -- 1226
				artW, -- 1226
				artH -- 1226
			) then -- 1226
				stage:drawMenuBackdrop( -- 1227
					bgDraw, -- 1227
					bgGlow, -- 1227
					w, -- 1227
					h, -- 1227
					self.time -- 1227
				) -- 1227
			end -- 1227
			local inkBottom = math.max(0, artCy - artH * 0.5) -- 1229
			fillVGradRect( -- 1230
				bgDraw, -- 1230
				0, -- 1230
				0, -- 1230
				w, -- 1230
				inkBottom + artH * 0.2, -- 1230
				Color(8, 10, 16, 242), -- 1230
				Color(8, 10, 16, 0) -- 1230
			) -- 1230
		else -- 1230
			local artW = math.max(w, h * 16 / 9) -- 1232
			local artH = artW * 9 / 16 -- 1233
			if not backdropArt:tryPlace( -- 1233
				"title_backdrop", -- 1234
				"menu_landscape", -- 1234
				w * 0.5, -- 1234
				(h - artH) * 0.5, -- 1234
				artW, -- 1234
				artH -- 1234
			) then -- 1234
				stage:drawMenuBackdrop( -- 1235
					bgDraw, -- 1235
					bgGlow, -- 1235
					w, -- 1235
					h, -- 1235
					self.time -- 1235
				) -- 1235
			end -- 1235
		end -- 1235
	end -- 1235
	local frame = self:readFrame(input, uiScale, safeUi) -- 1240
	w = w / uiScale -- 1241
	h = h / uiScale -- 1242
	if screen == "splash" then -- 1242
		return self:drawSplash( -- 1245
			dt, -- 1245
			frame, -- 1245
			uiDraw, -- 1245
			uiArt, -- 1245
			texts, -- 1245
			w, -- 1245
			h -- 1245
		) -- 1245
	end -- 1245
	if screen == "title" then -- 1245
		return self:drawTitle( -- 1248
			frame, -- 1248
			input, -- 1248
			uiDraw, -- 1248
			uiInkDraw, -- 1248
			uiArt, -- 1248
			uiGlow, -- 1248
			texts, -- 1248
			w, -- 1248
			h -- 1248
		) -- 1248
	end -- 1248
	if screen == "chapters" then -- 1248
		if self.unsavedExit ~= nil then -- 1248
			return self:drawUnsavedExit( -- 1252
				self.unsavedExit, -- 1252
				frame, -- 1252
				uiDraw, -- 1252
				uiInkDraw, -- 1252
				uiArt, -- 1252
				texts, -- 1252
				w, -- 1252
				h -- 1252
			) -- 1252
		end -- 1252
		return self:drawChapters( -- 1254
			frame, -- 1254
			uiDraw, -- 1254
			uiInkDraw, -- 1254
			uiArt, -- 1254
			uiGlow, -- 1254
			texts, -- 1254
			w, -- 1254
			h -- 1254
		) -- 1254
	end -- 1254
	if screen == "saves" then -- 1254
		return self:drawSavesPanel( -- 1257
			frame, -- 1257
			uiDraw, -- 1257
			uiInkDraw, -- 1257
			uiArt, -- 1257
			uiGlow, -- 1257
			texts, -- 1257
			w, -- 1257
			h, -- 1257
			false, -- 1257
			false -- 1257
		) -- 1257
	end -- 1257
	if screen == "settings" then -- 1257
		if self:drawPauseSettings( -- 1257
			frame, -- 1260
			input, -- 1260
			uiDraw, -- 1260
			uiInkDraw, -- 1260
			uiArt, -- 1260
			uiGlow, -- 1260
			texts, -- 1260
			w, -- 1260
			h, -- 1260
			true -- 1260
		) then -- 1260
			return {type = "backTitle"} -- 1261
		end -- 1261
		return {type = "none"} -- 1263
	end -- 1263
	if screen == "epilogue" then -- 1263
		return self:drawEpilogue( -- 1266
			frame, -- 1266
			uiDraw, -- 1266
			uiInkDraw, -- 1266
			uiArt, -- 1266
			uiGlow, -- 1266
			texts, -- 1266
			w, -- 1266
			h -- 1266
		) -- 1266
	end -- 1266
	if screen == "history" then -- 1266
		return self:drawHistory( -- 1269
			frame, -- 1269
			uiDraw, -- 1269
			uiInkDraw, -- 1269
			uiArt, -- 1269
			uiGlow, -- 1269
			texts, -- 1269
			w, -- 1269
			h -- 1269
		) -- 1269
	end -- 1269
	return self:drawControls( -- 1271
		dt, -- 1271
		frame, -- 1271
		uiDraw, -- 1271
		uiInkDraw, -- 1271
		uiArt, -- 1271
		uiGlow, -- 1271
		texts, -- 1271
		w, -- 1271
		h, -- 1271
		"返回标题", -- 1271
		true -- 1271
	) -- 1271
end -- 1197
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 1280
	local safeDt = math.min( -- 1289
		0.1, -- 1289
		math.max(0, dt) -- 1289
	) -- 1289
	self.splashTime = self.splashTime + safeDt -- 1290
	local t = self.splashTime -- 1291
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 1293
	if wantSkip or t >= 4.65 then -- 1293
		self.splashTime = 0 -- 1295
		if wantSkip then -- 1295
			self.splashGuardT = 0.18 -- 1297
		end -- 1297
		return {type = "splashDone"} -- 1299
	end -- 1299
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 1302
	local bgR = t < 2.2 and 13 or 11 -- 1303
	local bgG = t < 2.2 and 16 or 13 -- 1304
	local bgB = t < 2.2 and 24 or 19 -- 1305
	uiDraw:drawRect( -- 1306
		Rect(0, 0, w, h), -- 1306
		Color( -- 1306
			bgR, -- 1306
			bgG, -- 1306
			bgB, -- 1306
			math.floor(255 * fadeOutCurtain + 0.5) -- 1306
		) -- 1306
	) -- 1306
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 1308
		if localT <= 0 or localT >= endT then -- 1308
			return 0 -- 1309
		end -- 1309
		if localT < fadeIn then -- 1309
			local u = localT / fadeIn -- 1311
			return u * u * (3 - 2 * u) -- 1312
		end -- 1312
		if localT <= holdEnd then -- 1312
			return 1 -- 1314
		end -- 1314
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 1315
		return 1 - u * u * (3 - 2 * u) -- 1316
	end -- 1308
	local portrait = isPortraitCanvas(w, h) -- 1319
	local mistW = portrait and math.min(w * 0.86, 520) or 560 -- 1320
	if t < 2.2 then -- 1320
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 1322
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 1323
		local logoH = (portrait and math.min(384, h * 0.5, w * 0.92 * 0.5) or math.min(384, h * 0.54)) * scaleBreath -- 1325
		if not uiArt:tryPlace( -- 1325
			"brand_team_logo", -- 1326
			"splash_team_logo", -- 1326
			w * 0.5, -- 1326
			h * 0.54, -- 1326
			logoH * 2, -- 1326
			logoH, -- 1326
			{opacity = alpha, layer = 2} -- 1326
		) then -- 1326
			texts:put( -- 1327
				"banner", -- 1327
				"OUTSIDER", -- 1327
				w * 0.5, -- 1327
				h * 0.52, -- 1327
				toColor(PALETTE.textBright), -- 1327
				0.5, -- 1327
				0.5, -- 1327
				"Center", -- 1327
				6, -- 1327
				alpha, -- 1327
				0 -- 1327
			) -- 1327
		end -- 1327
		texts:put( -- 1329
			"xs", -- 1329
			"Powered by Dora SSR", -- 1329
			w * 0.5, -- 1329
			portrait and 184 + frame.safe.bottom * 0.4 or 58 + frame.safe.bottom * 0.4, -- 1329
			toColor(PALETTE.textDim), -- 1329
			0.5, -- 1329
			0.5, -- 1329
			"Center", -- 1329
			1.8, -- 1329
			alpha * 0.62, -- 1329
			0 -- 1329
		) -- 1329
	elseif t < 4.25 then -- 1329
		local localT = t - 2.2 -- 1331
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 1332
		local sway = math.sin(localT * 1.1) * (portrait and 5 or 8) -- 1333
		drawMistCurve( -- 1334
			uiArt, -- 1334
			"splash_game_mist", -- 1334
			w * 0.5 + sway, -- 1334
			h * 0.46, -- 1334
			mistW, -- 1334
			110, -- 1334
			PALETTE.jadeMist, -- 1334
			0.16 * alpha, -- 1334
			1 -- 1334
		) -- 1334
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 1335
		local logoH = (portrait and math.min(310, h * 0.44, w * 0.92 / 2.4) or math.min(310, h * 0.44)) * scaleBreath -- 1336
		if not uiArt:tryPlace( -- 1336
			"brand_game_logo_h", -- 1339
			"splash_game_logo", -- 1339
			w * 0.5, -- 1339
			h * 0.52, -- 1339
			logoH * 2.4, -- 1339
			logoH, -- 1339
			{opacity = alpha, layer = 2} -- 1339
		) then -- 1339
			texts:put( -- 1340
				"title", -- 1340
				"向西守望", -- 1340
				w * 0.5, -- 1340
				h * 0.52, -- 1340
				toColor(PALETTE.textBright), -- 1340
				0.5, -- 1340
				0.5, -- 1340
				"Center", -- 1340
				8, -- 1340
				alpha, -- 1340
				0 -- 1340
			) -- 1340
		end -- 1340
	end -- 1340
	if t >= 0.35 and t < 4.15 then -- 1340
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 1345
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 1346
		if portrait then -- 1346
			texts:put( -- 1348
				"xs", -- 1348
				skipText, -- 1348
				w * 0.5, -- 1348
				120 + frame.safe.bottom * 0.4, -- 1348
				toColor(PALETTE.textDim), -- 1348
				0.5, -- 1348
				0.5, -- 1348
				"Center", -- 1348
				1.4, -- 1348
				hintA, -- 1348
				0 -- 1348
			) -- 1348
		else -- 1348
			texts:put( -- 1350
				"xs", -- 1350
				skipText, -- 1350
				w - 48 - frame.safe.right * 0.6, -- 1350
				36 + frame.safe.bottom * 0.4, -- 1350
				toColor(PALETTE.textDim), -- 1350
				1, -- 1350
				0.5, -- 1350
				"Right", -- 1350
				1.4, -- 1350
				hintA, -- 1350
				0 -- 1350
			) -- 1350
		end -- 1350
	end -- 1350
	return {type = "none"} -- 1354
end -- 1280
function MenuRenderer.prototype.drawTitle(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1357
	if isPortraitCanvas(w, h) then -- 1357
		return self:drawTitlePortrait( -- 1369
			frame, -- 1369
			input, -- 1369
			uiDraw, -- 1369
			uiInkDraw, -- 1369
			uiArt, -- 1369
			uiGlow, -- 1369
			texts, -- 1369
			w, -- 1369
			h -- 1369
		) -- 1369
	end -- 1369
	fillHGradRect( -- 1371
		uiDraw, -- 1371
		0, -- 1371
		0, -- 1371
		w * 0.22 + frame.safe.left * 0.5, -- 1371
		h, -- 1371
		Color(9, 11, 18, 192), -- 1371
		Color(9, 11, 18, 116) -- 1371
	) -- 1371
	fillHGradRect( -- 1372
		uiDraw, -- 1372
		w * 0.22 + frame.safe.left * 0.5, -- 1372
		0, -- 1372
		w * 0.28, -- 1372
		h, -- 1372
		Color(9, 11, 18, 116), -- 1372
		Color(9, 11, 18, 0) -- 1372
	) -- 1372
	fillVGradRect( -- 1373
		uiDraw, -- 1373
		0, -- 1373
		0, -- 1373
		w, -- 1373
		78, -- 1373
		Color(8, 10, 16, 138), -- 1373
		Color(8, 10, 16, 0) -- 1373
	) -- 1373
	local extraH = math.max(0, h - 720) -- 1375
	local titleX = 148 + frame.safe.left * 0.6 -- 1376
	local topY = h - 104 - frame.safe.top * 0.4 -- 1377
	local charStep = 66 -- 1378
	local sway = math.sin(self.time * 0.7) * 5 -- 1379
	drawMistCurve( -- 1380
		uiArt, -- 1380
		"title_mist_wisp", -- 1380
		titleX + 86 + sway, -- 1380
		topY - 122, -- 1380
		340, -- 1380
		82, -- 1380
		PALETTE.jadeMist, -- 1380
		0.2, -- 1380
		-1 -- 1380
	) -- 1380
	uiArt:tryPlace( -- 1381
		"ink_petal_mist", -- 1381
		"title_petals", -- 1381
		titleX + 12, -- 1381
		topY - 102, -- 1381
		230, -- 1381
		210, -- 1381
		{ -- 1381
			color = toColor(PALETTE.inkMist), -- 1382
			opacity = 0.4, -- 1382
			layer = -1 -- 1382
		} -- 1382
	) -- 1382
	local placedBrandTitle = uiArt:tryPlace( -- 1386
		"brand_game_logo_v", -- 1386
		"title_brand_v", -- 1386
		titleX + 22, -- 1386
		topY - 106, -- 1386
		240, -- 1386
		304, -- 1386
		{opacity = 0.98, layer = 3} -- 1386
	) -- 1386
	if not placedBrandTitle then -- 1386
		uiArt:tryPlace( -- 1390
			"ink_vstream", -- 1390
			"title_vstream", -- 1390
			titleX - 48, -- 1390
			topY - 100, -- 1390
			34, -- 1390
			290, -- 1390
			{ -- 1390
				color = toColor(PALETTE.silkDim), -- 1391
				opacity = 0.48, -- 1391
				layer = 1 -- 1391
			} -- 1391
		) -- 1391
		local c = 0 -- 1393
		do -- 1393
			c = 0 -- 1394
			while c < #VERTICAL_TITLE do -- 1394
				texts:put( -- 1395
					"title", -- 1396
					VERTICAL_TITLE[c + 1], -- 1397
					titleX, -- 1398
					topY - c * charStep, -- 1399
					toColor(PALETTE.textBright), -- 1400
					0.5, -- 1401
					0.5, -- 1402
					"Center", -- 1403
					0, -- 1404
					0.98, -- 1405
					0.1, -- 1406
					Color(8, 10, 16, 210) -- 1407
				) -- 1407
				c = c + 1 -- 1394
			end -- 1394
		end -- 1394
		drawLoneSeal( -- 1410
			uiInkDraw, -- 1411
			uiArt, -- 1412
			texts, -- 1413
			"title_lone_seal", -- 1414
			titleX + 46, -- 1415
			topY - 3 * charStep + 8, -- 1416
			26, -- 1417
			52, -- 1418
			"守", -- 1419
			"望", -- 1420
			PALETTE.sealRed, -- 1421
			PALETTE.sealText, -- 1422
			0.94, -- 1423
			4 -- 1424
		) -- 1424
	end -- 1424
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 1429
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 1430
	local poemStep = 22 -- 1431
	local p = 0 -- 1432
	do -- 1432
		p = 0 -- 1433
		while p < #EPIGRAPH_RIGHT do -- 1433
			local ch = EPIGRAPH_RIGHT[p + 1] -- 1434
			if ch ~= "" then -- 1434
				texts:put( -- 1436
					"xs", -- 1436
					ch, -- 1436
					colRightX, -- 1436
					topY - 22 - p * poemStep, -- 1436
					toColor(PALETTE.textMid), -- 1436
					0.5, -- 1436
					0.5, -- 1436
					"Center", -- 1436
					0, -- 1436
					0.86, -- 1436
					0.08 -- 1436
				) -- 1436
			end -- 1436
			p = p + 1 -- 1433
		end -- 1433
	end -- 1433
	do -- 1433
		p = 0 -- 1439
		while p < #EPIGRAPH_LEFT do -- 1439
			texts:put( -- 1440
				"xs", -- 1440
				EPIGRAPH_LEFT[p + 1], -- 1440
				colLeftX, -- 1440
				topY - 68 - p * poemStep, -- 1440
				toColor(PALETTE.amberCore), -- 1440
				0.5, -- 1440
				0.5, -- 1440
				"Center", -- 1440
				0, -- 1440
				0.9, -- 1440
				0.08 -- 1440
			) -- 1440
			p = p + 1 -- 1439
		end -- 1439
	end -- 1439
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1444
		TITLE_ITEMS, -- 1446
		function(____, it) return it.id ~= "quit" end -- 1446
	) -- 1446
	local items = self.hasSession and ({ -- 1447
		{id = "continue", zh = "继续游戏"}, -- 1448
		table.unpack(baseItems) -- 1448
	}) or baseItems -- 1448
	if self.selected >= #items then -- 1448
		self.selected = 0 -- 1451
	end -- 1451
	local denseTitle = #items >= 6 -- 1453
	local veryDenseTitle = #items >= 7 -- 1454
	local menuX = 112 + frame.safe.left * 0.6 -- 1455
	local btnW = 280 -- 1456
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 1457
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 1458
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 1459
	local boxes = {} -- 1460
	local i = 0 -- 1461
	do -- 1461
		i = 0 -- 1462
		while i < #items do -- 1462
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 1463
			i = i + 1 -- 1462
		end -- 1462
	end -- 1462
	if not self.titleConfirmNewGame then -- 1462
		local prevTitleSel = self.selected -- 1467
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1468
		if self.selected ~= prevTitleSel then -- 1468
			self:emitSound("hover") -- 1470
		end -- 1470
	end -- 1470
	do -- 1470
		i = 0 -- 1474
		while i < #items do -- 1474
			local by = boxes[i + 1].y -- 1475
			local active = not self.titleConfirmNewGame and self.selected == i -- 1476
			local cy = by + btnH * 0.5 -- 1477
			local shiftX = active and 10 or 0 -- 1478
			if active then -- 1478
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1481
				drawSilkRibbon( -- 1482
					uiDraw, -- 1482
					uiArt, -- 1482
					"title_rib_red_" .. tostring(i), -- 1482
					menuX + 124, -- 1482
					cy, -- 1482
					290, -- 1482
					btnH, -- 1482
					PALETTE.rougeSoft, -- 1482
					0.52 * breathe, -- 1482
					0 -- 1482
				) -- 1482
				drawHairline( -- 1483
					uiInkDraw, -- 1483
					uiArt, -- 1483
					"title_rib_line_" .. tostring(i), -- 1483
					menuX + 114, -- 1483
					by + 4, -- 1483
					230, -- 1483
					PALETTE.silkLine, -- 1483
					0.42 * breathe, -- 1483
					false, -- 1483
					2 -- 1483
				) -- 1483
				drawBlossomDot( -- 1484
					uiInkDraw, -- 1484
					uiArt, -- 1484
					"title_dot_" .. tostring(i), -- 1484
					menuX + 14, -- 1484
					cy, -- 1484
					15, -- 1484
					PALETTE.rouge, -- 1484
					0.96, -- 1484
					4 -- 1484
				) -- 1484
				fillRadialGlow( -- 1485
					uiGlow, -- 1485
					menuX + 14, -- 1485
					cy, -- 1485
					22, -- 1485
					16, -- 1485
					toColor(PALETTE.rouge, 28 * breathe), -- 1485
					Color(182, 58, 56, 0), -- 1485
					10 -- 1485
				) -- 1485
			else -- 1485
				drawBlossomDot( -- 1487
					uiInkDraw, -- 1487
					uiArt, -- 1487
					"title_dot_" .. tostring(i), -- 1487
					menuX + 14, -- 1487
					cy, -- 1487
					8, -- 1487
					PALETTE.silkDim, -- 1487
					0.4, -- 1487
					3 -- 1487
				) -- 1487
			end -- 1487
			texts:put( -- 1490
				veryDenseTitle and "sm" or "md", -- 1491
				items[i + 1].zh, -- 1492
				menuX + 34 + shiftX, -- 1493
				cy, -- 1494
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1495
				0, -- 1496
				0.5, -- 1497
				"Left", -- 1498
				active and 4 or 2.6, -- 1499
				active and 1 or 0.88, -- 1500
				0.1 -- 1501
			) -- 1501
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1501
				texts:put( -- 1504
					"xs", -- 1505
					"· " .. self.sessionLabel, -- 1506
					menuX + 168 + shiftX, -- 1507
					cy, -- 1508
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1509
					0, -- 1510
					0.5, -- 1511
					"Left", -- 1512
					1.2, -- 1513
					active and 0.92 or 0.72, -- 1514
					0.08 -- 1515
				) -- 1515
			end -- 1515
			i = i + 1 -- 1474
		end -- 1474
	end -- 1474
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1520
	texts:put( -- 1521
		"xs", -- 1521
		titleHint, -- 1521
		menuX + 12, -- 1521
		34 + frame.safe.bottom * 0.45, -- 1521
		toColor(PALETTE.textDim), -- 1521
		0, -- 1521
		0.5, -- 1521
		"Left", -- 1521
		1.4, -- 1521
		0.88, -- 1521
		0.08 -- 1521
	) -- 1521
	local badgeRight = w - frame.safe.right * 0.5 -- 1524
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 1525
	fillHGradRect( -- 1526
		uiDraw, -- 1526
		badgeRight - 270, -- 1526
		0, -- 1526
		270 + frame.safe.right * 0.5, -- 1526
		86, -- 1526
		Color(8, 10, 16, 0), -- 1526
		Color(8, 10, 16, 204) -- 1526
	) -- 1526
	uiArt:tryPlace( -- 1527
		"brand_team_badge", -- 1527
		"title_team_badge", -- 1527
		badgeRight - 118, -- 1527
		badgeY, -- 1527
		168, -- 1527
		54, -- 1527
		{opacity = 0.95, layer = 3} -- 1527
	) -- 1527
	if self.titleConfirmNewGame then -- 1527
		local dlgRes = self:drawConfirmDialog( -- 1532
			frame, -- 1533
			uiDraw, -- 1534
			uiInkDraw, -- 1535
			uiArt, -- 1536
			texts, -- 1537
			w, -- 1538
			h, -- 1539
			"开启新旅程", -- 1540
			"开始新游戏会从序章重新开始并覆盖自动存档；手动槽位与已解锁内容（通关记录、时间穿梭器、博物馆）保留。", -- 1541
			"确认开始", -- 1542
			"取消返回", -- 1543
			self.titleConfirmSel, -- 1544
			function(sel) -- 1545
				self.titleConfirmSel = sel -- 1546
			end -- 1545
		) -- 1545
		if dlgRes == "confirm" then -- 1545
			self.titleConfirmNewGame = false -- 1550
			self:emitSound("start") -- 1551
			self:resetInput() -- 1552
			return {type = "start"} -- 1553
		end -- 1553
		if dlgRes == "cancel" then -- 1553
			self.titleConfirmNewGame = false -- 1556
			self:emitSound("back") -- 1557
			self:resetInput() -- 1558
		end -- 1558
		return {type = "none"} -- 1560
	end -- 1560
	if self.titleTutorialPrompt then -- 1560
		return self:drawFirstStartTutorialPrompt( -- 1564
			frame, -- 1564
			input, -- 1564
			uiDraw, -- 1564
			uiInkDraw, -- 1564
			uiArt, -- 1564
			uiGlow, -- 1564
			texts, -- 1564
			w, -- 1564
			h -- 1564
		) -- 1564
	end -- 1564
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1567
	if hit >= 0 or frame.keys.confirm then -- 1567
		local idx = hit >= 0 and hit or self.selected -- 1569
		local id = items[idx + 1].id -- 1570
		if id == "continue" then -- 1570
			self:emitSound("start") -- 1571
			return {type = "continue"} -- 1571
		end -- 1571
		if id == "start" then -- 1571
			if #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1571
				self.titleConfirmNewGame = true -- 1574
				self.titleConfirmSel = 1 -- 1575
				self:emitSound("confirm") -- 1576
				self:resetInput() -- 1577
				return {type = "none"} -- 1578
			end -- 1578
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then -- 1578
				self.titleTutorialPrompt = true -- 1581
				self.titleTutorialSel = 0 -- 1582
				self:emitSound("confirm") -- 1583
				self:resetInput() -- 1584
				return {type = "none"} -- 1585
			end -- 1585
			self:emitSound("start") -- 1587
			return {type = "start"} -- 1588
		end -- 1588
		if id == "chapters" then -- 1588
			self:emitSound("confirm") -- 1590
			return {type = "openChapters"} -- 1590
		end -- 1590
		if id == "saves" then -- 1590
			self:openSaves(false) -- 1592
			self:emitSound("confirm") -- 1593
			return {type = "openSaves"} -- 1594
		end -- 1594
		if id == "settings" then -- 1594
			self:openSettings() -- 1597
			self:emitSound("confirm") -- 1598
			return {type = "openSettings"} -- 1599
		end -- 1599
		if id == "quit" then -- 1599
			self:emitSound("back") -- 1601
			return {type = "quit"} -- 1601
		end -- 1601
		self.tutorialBook:reset(frame.mode) -- 1602
		self.controlsTab = self.tutorialBook.modeTab -- 1603
		self.controlsTabManual = false -- 1604
		self:emitSound("confirm") -- 1605
		return {type = "openControls"} -- 1606
	end -- 1606
	return {type = "none"} -- 1608
end -- 1357
function MenuRenderer.prototype.drawTitlePortrait(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1612
	local fr = computePortraitFrame(w, h, frame.safe) -- 1623
	local cx = fr.centerX -- 1624
	local marginX = fr.marginX -- 1625
	fillVGradRect( -- 1627
		uiDraw, -- 1627
		0, -- 1627
		0, -- 1627
		w, -- 1627
		h * 0.58, -- 1627
		Color(9, 11, 18, 232), -- 1627
		Color(9, 11, 18, 0) -- 1627
	) -- 1627
	fillVGradRect( -- 1628
		uiDraw, -- 1628
		0, -- 1628
		h - 96, -- 1628
		w, -- 1628
		96, -- 1628
		Color(8, 10, 16, 150), -- 1628
		Color(8, 10, 16, 0) -- 1628
	) -- 1628
	local shortCanvas = h < 900 -- 1630
	local charStep = math.min(66, h * 0.052) -- 1631
	local titleTop = h - math.max(16, frame.safe.top * 0.55) - (shortCanvas and 70 or 96) -- 1632
	local sway = math.sin(self.time * 0.7) * 5 -- 1633
	drawMistCurve( -- 1634
		uiArt, -- 1634
		"title_mist_wisp", -- 1634
		cx + sway, -- 1634
		titleTop - charStep * 1.8, -- 1634
		math.min(w * 0.82, 360), -- 1634
		92, -- 1634
		PALETTE.jadeMist, -- 1634
		0.2, -- 1634
		-1 -- 1634
	) -- 1634
	uiArt:tryPlace( -- 1635
		"ink_petal_mist", -- 1635
		"title_petals", -- 1635
		cx, -- 1635
		titleTop - charStep * 2.2, -- 1635
		240, -- 1635
		230, -- 1635
		{ -- 1635
			color = toColor(PALETTE.inkMist), -- 1636
			opacity = 0.36, -- 1636
			layer = -1 -- 1636
		} -- 1636
	) -- 1636
	local brandW = math.min( -- 1640
		240, -- 1640
		w * 0.52, -- 1640
		shortCanvas and math.max( -- 1640
			150, -- 1640
			math.floor(h * 0.19 + 0.5) -- 1640
		) or 240 -- 1640
	) -- 1640
	local brandH = math.floor(brandW * 304 / 240 + 0.5) -- 1641
	local brandCy = titleTop - charStep * 1.5 -- 1642
	local placedBrandTitle = uiArt:tryPlace( -- 1643
		"brand_game_logo_v", -- 1643
		"title_brand_v", -- 1643
		cx, -- 1643
		brandCy, -- 1643
		brandW, -- 1643
		brandH, -- 1643
		{opacity = 0.98, layer = 3} -- 1643
	) -- 1643
	if not placedBrandTitle then -- 1643
		local c = 0 -- 1647
		do -- 1647
			c = 0 -- 1648
			while c < #VERTICAL_TITLE do -- 1648
				texts:put( -- 1649
					"title", -- 1650
					VERTICAL_TITLE[c + 1], -- 1651
					cx, -- 1652
					titleTop - c * charStep, -- 1653
					toColor(PALETTE.textBright), -- 1654
					0.5, -- 1655
					0.5, -- 1656
					"Center", -- 1657
					0, -- 1658
					0.98, -- 1659
					0.1, -- 1660
					Color(8, 10, 16, 210) -- 1661
				) -- 1661
				c = c + 1 -- 1648
			end -- 1648
		end -- 1648
		drawLoneSeal( -- 1664
			uiInkDraw, -- 1665
			uiArt, -- 1666
			texts, -- 1667
			"title_lone_seal_p", -- 1668
			cx + math.min(48, w * 0.1), -- 1669
			titleTop - 3 * charStep - 28, -- 1670
			26, -- 1671
			52, -- 1672
			"守", -- 1673
			"望", -- 1674
			PALETTE.sealRed, -- 1675
			PALETTE.sealText, -- 1676
			0.94, -- 1677
			4 -- 1678
		) -- 1678
	end -- 1678
	local titleAreaBottom = placedBrandTitle and brandCy - brandH * 0.5 - 18 or titleTop - 3 * charStep - 92 -- 1683
	if w >= 600 then -- 1683
		local colRightX = cx + math.min(150, w * 0.22) -- 1687
		local colLeftX = cx - math.min(150, w * 0.22) -- 1688
		local poemStep = 22 -- 1689
		local p = 0 -- 1690
		do -- 1690
			p = 0 -- 1691
			while p < #EPIGRAPH_RIGHT do -- 1691
				local ch = EPIGRAPH_RIGHT[p + 1] -- 1692
				if ch ~= "" then -- 1692
					texts:put( -- 1694
						"xs", -- 1694
						ch, -- 1694
						colRightX, -- 1694
						titleTop - 22 - p * poemStep, -- 1694
						toColor(PALETTE.textMid), -- 1694
						0.5, -- 1694
						0.5, -- 1694
						"Center", -- 1694
						0, -- 1694
						0.86, -- 1694
						0.08 -- 1694
					) -- 1694
				end -- 1694
				p = p + 1 -- 1691
			end -- 1691
		end -- 1691
		do -- 1691
			p = 0 -- 1697
			while p < #EPIGRAPH_LEFT do -- 1697
				texts:put( -- 1698
					"xs", -- 1698
					EPIGRAPH_LEFT[p + 1], -- 1698
					colLeftX, -- 1698
					titleTop - 68 - p * poemStep, -- 1698
					toColor(PALETTE.amberCore), -- 1698
					0.5, -- 1698
					0.5, -- 1698
					"Center", -- 1698
					0, -- 1698
					0.9, -- 1698
					0.08 -- 1698
				) -- 1698
				p = p + 1 -- 1697
			end -- 1697
		end -- 1697
	end -- 1697
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1703
		TITLE_ITEMS, -- 1705
		function(____, it) return it.id ~= "quit" end -- 1705
	) -- 1705
	local items = self.hasSession and ({ -- 1706
		{id = "continue", zh = "继续游戏"}, -- 1707
		table.unpack(baseItems) -- 1707
	}) or baseItems -- 1707
	if self.selected >= #items then -- 1707
		self.selected = 0 -- 1710
	end -- 1710
	local footerY = fr.bottomY + 18 -- 1712
	local minBottom = footerY + 40 -- 1713
	local maxTop = titleAreaBottom - 18 -- 1714
	local itemGap = math.max( -- 1715
		6, -- 1715
		math.min( -- 1715
			14, -- 1715
			math.floor(h * 0.011 + 0.5) -- 1715
		) -- 1715
	) -- 1715
	local fitH = math.floor((maxTop - minBottom - itemGap * (#items - 1)) / math.max(1, #items)) -- 1716
	local btnH = math.max( -- 1717
		30, -- 1717
		math.min(64, fitH) -- 1717
	) -- 1717
	local totalH = #items * btnH + (#items - 1) * itemGap -- 1718
	local slack = math.max(0, maxTop - minBottom - totalH) -- 1719
	local listTop = maxTop - math.floor(slack * 0.45) -- 1720
	local btnX = marginX -- 1721
	local btnW = w - marginX * 2 -- 1722
	local boxes = {} -- 1723
	local i = 0 -- 1724
	do -- 1724
		i = 0 -- 1725
		while i < #items do -- 1725
			boxes[#boxes + 1] = Rect(btnX, listTop - (i + 1) * btnH - i * itemGap, btnW, btnH) -- 1726
			i = i + 1 -- 1725
		end -- 1725
	end -- 1725
	local titleModalOpen = self.titleConfirmNewGame or self.titleTutorialPrompt -- 1729
	if not titleModalOpen then -- 1729
		local prevTitleSel = self.selected -- 1731
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1732
		if self.selected ~= prevTitleSel then -- 1732
			self:emitSound("hover") -- 1734
		end -- 1734
	end -- 1734
	do -- 1734
		i = 0 -- 1738
		while i < #items do -- 1738
			local box = boxes[i + 1] -- 1739
			local active = not titleModalOpen and self.selected == i -- 1740
			local cy = box.y + btnH * 0.5 -- 1741
			if active then -- 1741
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1743
				drawSilkRibbon( -- 1744
					uiDraw, -- 1744
					uiArt, -- 1744
					"title_rib_p_" .. tostring(i), -- 1744
					cx, -- 1744
					cy, -- 1744
					btnW + 20, -- 1744
					btnH - 4, -- 1744
					PALETTE.rougeSoft, -- 1744
					0.52 * breathe, -- 1744
					0 -- 1744
				) -- 1744
				drawHairline( -- 1745
					uiInkDraw, -- 1745
					uiArt, -- 1745
					"title_rib_line_p_" .. tostring(i), -- 1745
					cx, -- 1745
					box.y + 5, -- 1745
					btnW - 60, -- 1745
					PALETTE.silkLine, -- 1745
					0.42 * breathe, -- 1745
					false, -- 1745
					2 -- 1745
				) -- 1745
				drawBlossomDot( -- 1746
					uiInkDraw, -- 1746
					uiArt, -- 1746
					"title_dot_p_" .. tostring(i), -- 1746
					box.x + 28, -- 1746
					cy, -- 1746
					15, -- 1746
					PALETTE.rouge, -- 1746
					0.96, -- 1746
					4 -- 1746
				) -- 1746
				fillRadialGlow( -- 1747
					uiGlow, -- 1747
					box.x + 28, -- 1747
					cy, -- 1747
					22, -- 1747
					16, -- 1747
					toColor(PALETTE.rouge, 28 * breathe), -- 1747
					Color(182, 58, 56, 0), -- 1747
					10 -- 1747
				) -- 1747
			else -- 1747
				drawBlossomDot( -- 1749
					uiInkDraw, -- 1749
					uiArt, -- 1749
					"title_dot_p_" .. tostring(i), -- 1749
					box.x + 28, -- 1749
					cy, -- 1749
					8, -- 1749
					PALETTE.silkDim, -- 1749
					0.4, -- 1749
					3 -- 1749
				) -- 1749
			end -- 1749
			texts:put( -- 1751
				"md", -- 1752
				items[i + 1].zh, -- 1753
				box.x + 54, -- 1754
				cy, -- 1755
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1756
				0, -- 1757
				0.5, -- 1758
				"Left", -- 1759
				active and 4 or 2.6, -- 1760
				active and 1 or 0.88, -- 1761
				0.1 -- 1762
			) -- 1762
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1762
				texts:put( -- 1765
					"xs", -- 1766
					"· " .. self.sessionLabel, -- 1767
					box.x + btnW - 18, -- 1768
					cy, -- 1769
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1770
					1, -- 1771
					0.5, -- 1772
					"Right", -- 1773
					1.2, -- 1774
					active and 0.92 or 0.72, -- 1775
					0.08 -- 1776
				) -- 1776
			end -- 1776
			i = i + 1 -- 1738
		end -- 1738
	end -- 1738
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1781
	local badgeW = math.min(150, w * 0.28) -- 1782
	local badgeH = math.floor(badgeW * 54 / 168 + 0.5) -- 1783
	texts:put( -- 1784
		"xs", -- 1785
		fitVisualText(titleHint, w - marginX * 2 - badgeW - 24, 15), -- 1786
		marginX, -- 1787
		footerY, -- 1788
		toColor(PALETTE.textDim), -- 1789
		0, -- 1790
		0.5, -- 1791
		"Left", -- 1792
		1.2, -- 1793
		0.88, -- 1794
		0.08 -- 1795
	) -- 1795
	uiArt:tryPlace( -- 1798
		"brand_team_badge", -- 1798
		"title_team_badge", -- 1798
		w - marginX - badgeW * 0.5, -- 1798
		footerY, -- 1798
		badgeW, -- 1798
		badgeH, -- 1798
		{opacity = 0.92, layer = 3} -- 1798
	) -- 1798
	if self.titleConfirmNewGame then -- 1798
		local dlgRes = self:drawConfirmDialog( -- 1803
			frame, -- 1804
			uiDraw, -- 1805
			uiInkDraw, -- 1806
			uiArt, -- 1807
			texts, -- 1808
			w, -- 1809
			h, -- 1810
			"开启新旅程", -- 1811
			"开始新游戏会从序章重新开始并覆盖自动存档；手动槽位与已解锁内容（通关记录、时间穿梭器、博物馆）保留。", -- 1812
			"确认开始", -- 1813
			"取消返回", -- 1814
			self.titleConfirmSel, -- 1815
			function(sel) -- 1816
				self.titleConfirmSel = sel -- 1817
			end -- 1816
		) -- 1816
		if dlgRes == "confirm" then -- 1816
			self.titleConfirmNewGame = false -- 1821
			self:emitSound("start") -- 1822
			self:resetInput() -- 1823
			return {type = "start"} -- 1824
		end -- 1824
		if dlgRes == "cancel" then -- 1824
			self.titleConfirmNewGame = false -- 1827
			self:emitSound("back") -- 1828
			self:resetInput() -- 1829
		end -- 1829
		return {type = "none"} -- 1831
	end -- 1831
	if self.titleTutorialPrompt then -- 1831
		return self:drawFirstStartTutorialPrompt( -- 1835
			frame, -- 1835
			input, -- 1835
			uiDraw, -- 1835
			uiInkDraw, -- 1835
			uiArt, -- 1835
			uiGlow, -- 1835
			texts, -- 1835
			w, -- 1835
			h -- 1835
		) -- 1835
	end -- 1835
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1838
	if hit >= 0 or frame.keys.confirm then -- 1838
		local idx = hit >= 0 and hit or self.selected -- 1840
		local id = items[idx + 1].id -- 1841
		if id == "continue" then -- 1841
			self:emitSound("start") -- 1842
			return {type = "continue"} -- 1842
		end -- 1842
		if id == "start" then -- 1842
			if #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1842
				self.titleConfirmNewGame = true -- 1845
				self.titleConfirmSel = 1 -- 1846
				self:emitSound("confirm") -- 1847
				self:resetInput() -- 1848
				return {type = "none"} -- 1849
			end -- 1849
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then -- 1849
				self.titleTutorialPrompt = true -- 1852
				self.titleTutorialSel = 0 -- 1853
				self:emitSound("confirm") -- 1854
				self:resetInput() -- 1855
				return {type = "none"} -- 1856
			end -- 1856
			self:emitSound("start") -- 1858
			return {type = "start"} -- 1859
		end -- 1859
		if id == "chapters" then -- 1859
			self:emitSound("confirm") -- 1861
			return {type = "openChapters"} -- 1861
		end -- 1861
		if id == "saves" then -- 1861
			self:openSaves(false) -- 1863
			self:emitSound("confirm") -- 1864
			return {type = "openSaves"} -- 1865
		end -- 1865
		if id == "settings" then -- 1865
			self:openSettings() -- 1868
			self:emitSound("confirm") -- 1869
			return {type = "openSettings"} -- 1870
		end -- 1870
		if id == "quit" then -- 1870
			self:emitSound("back") -- 1872
			return {type = "quit"} -- 1872
		end -- 1872
		self.tutorialBook:reset(frame.mode) -- 1873
		self.controlsTab = self.tutorialBook.modeTab -- 1874
		self.controlsTabManual = false -- 1875
		self:emitSound("confirm") -- 1876
		return {type = "openControls"} -- 1877
	end -- 1877
	return {type = "none"} -- 1879
end -- 1612
function MenuRenderer.prototype.drawFirstStartTutorialPrompt(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1883
	if frame.back or frame.rightClick then -- 1883
		self.titleTutorialPrompt = false -- 1895
		self:emitSound("back") -- 1896
		self:resetInput() -- 1897
		return {type = "none"} -- 1898
	end -- 1898
	local portrait = isPortraitCanvas(w, h) -- 1900
	local dlgW = portrait and w - math.max( -- 1901
		48, -- 1902
		math.min( -- 1902
			120, -- 1902
			math.max(frame.safe.left, frame.safe.right) * 2 -- 1902
		) -- 1902
	) or math.min(620, w - 96) -- 1902
	local dlgH = portrait and 384 or 278 -- 1904
	local dlgX = (w - dlgW) * 0.5 -- 1905
	local dlgY = (h - dlgH) * 0.5 -- 1906
	local btnW = portrait and dlgW - 48 or dlgW - 88 -- 1907
	local btnH = portrait and 52 or 40 -- 1908
	local btnGap = portrait and 12 or 10 -- 1909
	local btnX = portrait and dlgX + 24 or dlgX + 44 -- 1910
	local firstBtnY = portrait and dlgY + 30 + (btnH + btnGap) * 2 or dlgY + 124 -- 1911
	local boxes = { -- 1912
		Rect(btnX, firstBtnY, btnW, btnH), -- 1913
		Rect(btnX, firstBtnY - (btnH + btnGap), btnW, btnH), -- 1914
		Rect(btnX, firstBtnY - (btnH + btnGap) * 2, btnW, btnH) -- 1915
	} -- 1915
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1918
	local cur = self.titleTutorialSel -- 1919
	if frame.click and hit >= 0 then -- 1919
		cur = hit -- 1921
	elseif frame.keys.up or frame.keys.left or frame.wheelY > 0.25 then -- 1921
		cur = (cur + 2) % 3 -- 1923
	elseif frame.keys.down or frame.keys.right or frame.wheelY < -0.25 then -- 1923
		cur = (cur + 1) % 3 -- 1925
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1925
		cur = hit -- 1927
	end -- 1927
	if cur ~= self.titleTutorialSel then -- 1927
		self.titleTutorialSel = cur -- 1930
		self:emitSound("hover") -- 1931
	end -- 1931
	uiDraw:drawRect( -- 1934
		Rect(0, 0, w, h), -- 1934
		Color(6, 8, 14, 194) -- 1934
	) -- 1934
	uiDraw:drawRect( -- 1935
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1935
		Color(14, 18, 28, 246) -- 1935
	) -- 1935
	drawFiligreeCorners( -- 1936
		uiInkDraw, -- 1936
		uiArt, -- 1936
		"tut_prompt_frame", -- 1936
		dlgX, -- 1936
		dlgY, -- 1936
		dlgW, -- 1936
		dlgH, -- 1936
		PALETTE.amberCore, -- 1936
		0.85, -- 1936
		28, -- 1936
		true, -- 1936
		5 -- 1936
	) -- 1936
	local promptTitle = portrait and "初次启程 · 先熟悉操控？" or "初次启程 · 先熟悉操控与玩法？" -- 1937
	texts:put( -- 1938
		"lg", -- 1938
		promptTitle, -- 1938
		w * 0.5, -- 1938
		dlgY + dlgH - (portrait and 48 or 38), -- 1938
		toColor(PALETTE.textBright), -- 1938
		0.5, -- 1938
		0.5, -- 1938
		"Center", -- 1938
		2.2, -- 1938
		0.98, -- 1938
		0.1 -- 1938
	) -- 1938
	drawHairline( -- 1939
		uiInkDraw, -- 1939
		uiArt, -- 1939
		"tut_prompt_div", -- 1939
		w * 0.5, -- 1939
		dlgY + dlgH - (portrait and 76 or 64), -- 1939
		dlgW - 88, -- 1939
		PALETTE.silkDim, -- 1939
		0.58, -- 1939
		true, -- 1939
		4 -- 1939
	) -- 1939
	if portrait then -- 1939
		texts:put( -- 1941
			"xs", -- 1941
			"实战演练约 1 分钟，不留存档", -- 1941
			w * 0.5, -- 1941
			dlgY + dlgH - 104, -- 1941
			toColor(PALETTE.textMid), -- 1941
			0.5, -- 1941
			0.5, -- 1941
			"Center", -- 1941
			0.5, -- 1941
			0.92, -- 1941
			0.08 -- 1941
		) -- 1941
		texts:put( -- 1942
			"xs", -- 1942
			"随时可在标题页「新手教程」重看", -- 1942
			w * 0.5, -- 1942
			dlgY + dlgH - 126, -- 1942
			toColor(PALETTE.textDim), -- 1942
			0.5, -- 1942
			0.5, -- 1942
			"Center", -- 1942
			0.5, -- 1942
			0.86, -- 1942
			0.08 -- 1942
		) -- 1942
	else -- 1942
		texts:put( -- 1944
			"xs", -- 1944
			"实战演练约 1 分钟，不留存档；随时可在标题页「新手教程」重看。", -- 1944
			w * 0.5, -- 1944
			dlgY + dlgH - 86, -- 1944
			toColor(PALETTE.textMid), -- 1944
			0.5, -- 1944
			0.5, -- 1944
			"Center", -- 1944
			0.5, -- 1944
			0.92, -- 1944
			0.08 -- 1944
		) -- 1944
	end -- 1944
	local options = {{label = "进入新手演练（1 分钟上手 · 推荐）", accent = PALETTE.rouge, primary = true}, {label = "先看 4 页动态图解", accent = PALETTE.amberCore}, {label = "直接进入正篇", accent = PALETTE.silkLine}} -- 1947
	local bi = 0 -- 1952
	do -- 1952
		bi = 0 -- 1953
		while bi < 3 do -- 1953
			local bx = boxes[bi + 1] -- 1954
			local opt = options[bi + 1] -- 1955
			local isSel = cur == bi -- 1956
			if isSel and opt.primary then -- 1956
				fillRadialGlow( -- 1958
					uiGlow, -- 1958
					bx.x + bx.width * 0.5, -- 1958
					bx.y + bx.height * 0.5, -- 1958
					bx.width * 0.48, -- 1958
					28, -- 1958
					toColor(PALETTE.rouge, 52), -- 1958
					Color(182, 58, 56, 0), -- 1958
					12 -- 1958
				) -- 1958
			end -- 1958
			local fillCol = isSel and (opt.primary and toColor(PALETTE.rougeSoft, 210) or Color(28, 36, 52, 224)) or Color(18, 22, 32, 175) -- 1960
			uiInkDraw:drawRect( -- 1963
				bx, -- 1963
				fillCol, -- 1963
				isSel and 1.3 or 0.85, -- 1963
				toColor(isSel and opt.accent or PALETTE.silkDim, isSel and 235 or 140) -- 1963
			) -- 1963
			texts:put( -- 1964
				"sm", -- 1965
				opt.label, -- 1966
				bx.x + bx.width * 0.5, -- 1967
				bx.y + bx.height * 0.5, -- 1968
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 1969
				0.5, -- 1970
				0.5, -- 1971
				"Center", -- 1972
				1.4, -- 1973
				isSel and 1 or 0.86, -- 1974
				0.08 -- 1975
			) -- 1975
			bi = bi + 1 -- 1953
		end -- 1953
	end -- 1953
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1953
		self.titleTutorialPrompt = false -- 1980
		input.settings.tutorialPrompted = true -- 1981
		saveControlSettings(input.settings) -- 1982
		self:resetInput() -- 1983
		if cur == 0 then -- 1983
			self:emitSound("start") -- 1985
			return {type = "startTutorial"} -- 1986
		end -- 1986
		if cur == 1 then -- 1986
			self.tutorialBook:reset(frame.mode) -- 1989
			self.controlsTab = self.tutorialBook.modeTab -- 1990
			self.controlsTabManual = false -- 1991
			self:emitSound("confirm") -- 1992
			return {type = "openControls"} -- 1993
		end -- 1993
		self:emitSound("start") -- 1995
		return {type = "start"} -- 1996
	end -- 1996
	return {type = "none"} -- 1998
end -- 1883
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected, subMessage) -- 2002
	if frame.back or frame.rightClick then -- 2002
		return "cancel" -- 2019
	end -- 2019
	local hasSub = subMessage ~= nil and subMessage ~= "" -- 2021
	local portrait = isPortraitCanvas(w, h) -- 2022
	local dlgW = portrait and w - math.max( -- 2023
		48, -- 2024
		math.min( -- 2024
			120, -- 2024
			math.max(frame.safe.left, frame.safe.right) * 2 -- 2024
		) -- 2024
	) or math.min(540, w - 120) -- 2024
	local dlgH = portrait and (hasSub and 328 or 292) or (hasSub and 248 or 224) -- 2026
	local dlgX = (w - dlgW) * 0.5 -- 2027
	local dlgY = (h - dlgH) * 0.5 -- 2028
	local btnW = portrait and dlgW - 56 or 166 -- 2029
	local btnH = portrait and 52 or 40 -- 2030
	local btnGap = portrait and 12 or 28 -- 2031
	local btnY = portrait and dlgY + 26 or dlgY + 28 -- 2032
	local btn0X = portrait and dlgX + 28 or w * 0.5 - btnW - btnGap * 0.5 -- 2033
	local btn1X = portrait and dlgX + 28 or w * 0.5 + btnGap * 0.5 -- 2034
	local btn0Y = portrait and btnY + btnH + btnGap or btnY -- 2036
	local boxes = { -- 2037
		Rect(btn0X, btn0Y, btnW, btnH), -- 2037
		Rect(btn1X, btnY, btnW, btnH) -- 2037
	} -- 2037
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 2039
	local cur = selected -- 2040
	if frame.click and hit >= 0 then -- 2040
		cur = hit -- 2042
	elseif frame.keys.left or frame.keys.up then -- 2042
		cur = 0 -- 2044
	elseif frame.keys.right or frame.keys.down then -- 2044
		cur = 1 -- 2046
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 2046
		cur = hit -- 2048
	end -- 2048
	if cur ~= selected then -- 2048
		setSelected(cur) -- 2051
		self:emitSound("hover") -- 2052
	end -- 2052
	uiDraw:drawRect( -- 2055
		Rect(0, 0, w, h), -- 2055
		Color(6, 8, 14, 186) -- 2055
	) -- 2055
	uiDraw:drawRect( -- 2056
		Rect(dlgX, dlgY, dlgW, dlgH), -- 2056
		Color(14, 17, 26, 244) -- 2056
	) -- 2056
	drawFiligreeCorners( -- 2057
		uiInkDraw, -- 2057
		uiArt, -- 2057
		"confirm_dlg_frame", -- 2057
		dlgX, -- 2057
		dlgY, -- 2057
		dlgW, -- 2057
		dlgH, -- 2057
		PALETTE.silkLine, -- 2057
		0.85, -- 2057
		28, -- 2057
		true, -- 2057
		5 -- 2057
	) -- 2057
	local headY = portrait and dlgY + dlgH - 52 or dlgY + dlgH - 44 -- 2058
	texts:put( -- 2059
		portrait and "lg" or "lg", -- 2059
		heading, -- 2059
		w * 0.5, -- 2059
		headY, -- 2059
		toColor(PALETTE.textBright), -- 2059
		0.5, -- 2059
		0.5, -- 2059
		"Center", -- 2059
		portrait and 1.6 or 3, -- 2059
		0.98, -- 2059
		0.1 -- 2059
	) -- 2059
	drawHairline( -- 2060
		uiInkDraw, -- 2060
		uiArt, -- 2060
		"confirm_dlg_div", -- 2060
		w * 0.5, -- 2060
		headY - 28, -- 2060
		dlgW - 84, -- 2060
		PALETTE.silkDim, -- 2060
		0.56, -- 2060
		true, -- 2060
		4 -- 2060
	) -- 2060
	if hasSub then -- 2060
		if portrait then -- 2060
			local msgWrap = wrapBlock(message, dlgW - 56, 18, 0.8) -- 2063
			local mi = 0 -- 2064
			do -- 2064
				mi = 0 -- 2065
				while mi < #msgWrap.lines do -- 2065
					texts:put( -- 2066
						"sm", -- 2066
						msgWrap.lines[mi + 1], -- 2066
						w * 0.5, -- 2066
						headY - 56 - mi * 23, -- 2066
						toColor(PALETTE.textBright), -- 2066
						0.5, -- 2066
						0.5, -- 2066
						"Center", -- 2066
						0.8, -- 2066
						0.96, -- 2066
						0.08 -- 2066
					) -- 2066
					mi = mi + 1 -- 2065
				end -- 2065
			end -- 2065
			local subWrap = wrapBlock(subMessage, dlgW - 56, 15, 0.6) -- 2068
			local subStartY = headY - 56 - #msgWrap.lines * 23 - 6 -- 2069
			do -- 2069
				mi = 0 -- 2070
				while mi < #subWrap.lines do -- 2070
					texts:put( -- 2071
						"xs", -- 2071
						subWrap.lines[mi + 1], -- 2071
						w * 0.5, -- 2071
						subStartY - mi * 19, -- 2071
						toColor(PALETTE.textDim), -- 2071
						0.5, -- 2071
						0.5, -- 2071
						"Center", -- 2071
						0.6, -- 2071
						0.9, -- 2071
						0.08 -- 2071
					) -- 2071
					mi = mi + 1 -- 2070
				end -- 2070
			end -- 2070
		else -- 2070
			texts:put( -- 2074
				"sm", -- 2074
				message, -- 2074
				w * 0.5, -- 2074
				dlgY + dlgH - 104, -- 2074
				toColor(PALETTE.textBright), -- 2074
				0.5, -- 2074
				0.5, -- 2074
				"Center", -- 2074
				0.8, -- 2074
				0.96, -- 2074
				0.08 -- 2074
			) -- 2074
			texts:put( -- 2075
				"xs", -- 2075
				subMessage, -- 2075
				w * 0.5, -- 2075
				dlgY + dlgH - 136, -- 2075
				toColor(PALETTE.textDim), -- 2075
				0.5, -- 2075
				0.5, -- 2075
				"Center", -- 2075
				0.6, -- 2075
				0.9, -- 2075
				0.08 -- 2075
			) -- 2075
		end -- 2075
	else -- 2075
		if portrait then -- 2075
			local msgWrap = wrapBlock(message, dlgW - 56, 18, 0.8) -- 2079
			local startY = headY - (#msgWrap.lines > 1 and 58 or 66) -- 2080
			local mi = 0 -- 2081
			do -- 2081
				mi = 0 -- 2082
				while mi < #msgWrap.lines do -- 2082
					texts:put( -- 2083
						"sm", -- 2083
						msgWrap.lines[mi + 1], -- 2083
						w * 0.5, -- 2083
						startY - mi * 24, -- 2083
						toColor(PALETTE.textBright), -- 2083
						0.5, -- 2083
						0.5, -- 2083
						"Center", -- 2083
						0.8, -- 2083
						0.94, -- 2083
						0.08 -- 2083
					) -- 2083
					mi = mi + 1 -- 2082
				end -- 2082
			end -- 2082
		else -- 2082
			texts:put( -- 2086
				"sm", -- 2086
				message, -- 2086
				w * 0.5, -- 2086
				dlgY + dlgH - 110, -- 2086
				toColor(PALETTE.textMid), -- 2086
				0.5, -- 2086
				0.5, -- 2086
				"Center", -- 2086
				0.8, -- 2086
				0.94, -- 2086
				0.08 -- 2086
			) -- 2086
		end -- 2086
	end -- 2086
	local labels = {confirmLabel, cancelLabel} -- 2090
	local bi = 0 -- 2091
	do -- 2091
		bi = 0 -- 2092
		while bi < 2 do -- 2092
			local bx = boxes[bi + 1] -- 2093
			local isSel = cur == bi -- 2094
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 2095
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 2098
			uiInkDraw:drawRect( -- 2101
				bx, -- 2101
				fillCol, -- 2101
				1.1, -- 2101
				toColor(borderCol, isSel and 235 or 145) -- 2101
			) -- 2101
			texts:put( -- 2102
				"sm", -- 2103
				labels[bi + 1], -- 2104
				bx.x + bx.width * 0.5, -- 2105
				bx.y + bx.height * 0.5, -- 2106
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 2107
				0.5, -- 2108
				0.5, -- 2109
				"Center", -- 2110
				2, -- 2111
				isSel and 1 or 0.84, -- 2112
				0.08 -- 2113
			) -- 2113
			bi = bi + 1 -- 2092
		end -- 2092
	end -- 2092
	if frame.click and hit >= 0 or frame.keys.confirm then -- 2092
		return cur == 0 and "confirm" or "cancel" -- 2118
	end -- 2118
	return "none" -- 2120
end -- 2002
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 2123
	local label = "仍要返回标题" -- 2127
	if action.type == "quit" then -- 2127
		label = "仍要退出" -- 2128
	end -- 2128
	if action.type == "jump" then -- 2128
		label = "仍要进入章节" -- 2129
	end -- 2129
	local decision = self:drawConfirmDialog( -- 2130
		frame, -- 2131
		uiDraw, -- 2131
		uiInkDraw, -- 2131
		uiArt, -- 2131
		texts, -- 2131
		w, -- 2131
		h, -- 2131
		"自动存档失败", -- 2132
		"现在离开会丢失上次存档后的进度。", -- 2132
		label, -- 2132
		"留在游戏", -- 2132
		self.unsavedExitSel, -- 2133
		function(sel) -- 2133
			self.unsavedExitSel = sel -- 2133
		end -- 2133
	) -- 2133
	if decision ~= "none" then -- 2133
		self.unsavedExit = nil -- 2136
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 2137
		self:resetInput() -- 2138
	end -- 2138
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 2140
end -- 2123
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 2144
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 2156
	if #self.saveSlots == 0 then -- 2156
		self:refreshSaveSlots() -- 2158
	end -- 2158
	local slots = self.saveSlots -- 2160
	if self.saveSelected >= #slots then -- 2160
		self.saveSelected = 0 -- 2162
	end -- 2162
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 2162
		self:emitSound("back") -- 2166
		return backAction -- 2167
	end -- 2167
	uiDraw:drawRect( -- 2170
		Rect(0, 0, w, h), -- 2170
		Color(10, 12, 19, 208) -- 2170
	) -- 2170
	local target = getActiveTarget() -- 2172
	local portrait = isPortraitCanvas(w, h) -- 2173
	local pfr = computePortraitFrame(w, h, frame.safe) -- 2174
	local marginX = portrait and pfr.marginX or math.max( -- 2175
		96, -- 2175
		56 + math.max(frame.safe.left, frame.safe.right) -- 2175
	) -- 2175
	local topHeadY = portrait and pfr.topY or h - 58 - frame.safe.top * 0.35 -- 2176
	texts:put( -- 2177
		"lg", -- 2177
		fromPause and "存取档案" or "读取存档", -- 2177
		marginX, -- 2177
		topHeadY, -- 2177
		toColor(PALETTE.textBright), -- 2177
		0, -- 2177
		0.5, -- 2177
		"Left", -- 2177
		4, -- 2177
		0.98, -- 2177
		0.1 -- 2177
	) -- 2177
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or "存档保存在本机 · 支持自动存档与三处独立槽位" -- 2178
	if portrait then -- 2178
		texts:put( -- 2182
			"xs", -- 2182
			subDesc, -- 2182
			marginX, -- 2182
			topHeadY - 28, -- 2182
			toColor(PALETTE.amberCore), -- 2182
			0, -- 2182
			0.5, -- 2182
			"Left", -- 2182
			1.2, -- 2182
			0.86, -- 2182
			0.08 -- 2182
		) -- 2182
	else -- 2182
		texts:put( -- 2184
			"xs", -- 2184
			subDesc, -- 2184
			marginX + 168, -- 2184
			topHeadY - 2, -- 2184
			toColor(PALETTE.amberCore), -- 2184
			0, -- 2184
			0.5, -- 2184
			"Left", -- 2184
			1.2, -- 2184
			0.86, -- 2184
			0.08 -- 2184
		) -- 2184
	end -- 2184
	drawHairline( -- 2186
		uiInkDraw, -- 2186
		uiArt, -- 2186
		"saves_top_line", -- 2186
		w * 0.5, -- 2186
		topHeadY - (portrait and 48 or 30), -- 2186
		w - marginX * 2, -- 2186
		PALETTE.silkDim, -- 2186
		0.6, -- 2186
		true, -- 2186
		2 -- 2186
	) -- 2186
	local panelW = portrait and w - marginX * 2 or math.min(880, w - marginX * 2) -- 2188
	local panelX = (w - panelW) * 0.5 -- 2189
	local cardGap = portrait and 14 or 16 -- 2190
	local footerBase = portrait and pfr.bottomY + 10 or 38 + frame.safe.bottom * 0.45 -- 2191
	local listTop = portrait and topHeadY - 66 or topHeadY - 58 -- 2192
	local listBottom = portrait and footerBase + 72 or 0 -- 2193
	local cardH = 92 -- 2194
	if portrait then -- 2194
		local avail = math.max(#slots * 104, listTop - listBottom) -- 2196
		cardH = math.max( -- 2197
			104, -- 2197
			math.min( -- 2197
				168, -- 2197
				math.floor((avail - cardGap * (#slots - 1)) / math.max(1, #slots)) -- 2197
			) -- 2197
		) -- 2197
	end -- 2197
	local cardsTotalH = #slots * cardH + math.max(0, #slots - 1) * cardGap -- 2199
	local cardsSlack = portrait and math.max(0, listTop - listBottom - cardsTotalH) or 0 -- 2200
	local firstTop = listTop - math.floor(cardsSlack * 0.5) -- 2201
	local cardBoxes = {} -- 2202
	local i = 0 -- 2203
	do -- 2203
		i = 0 -- 2204
		while i < #slots do -- 2204
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 2205
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 2206
			i = i + 1 -- 2204
		end -- 2204
	end -- 2204
	local function actionsForSlot(slot) -- 2209
		local acts = {} -- 2210
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 2210
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 2212
		end -- 2212
		if slot.exists then -- 2212
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 2215
		end -- 2215
		if slot.status ~= "missing" then -- 2215
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 2218
		end -- 2218
		return acts -- 2220
	end -- 2209
	if self.saveConfirmKind == "" then -- 2209
		local prevSel = self.saveSelected -- 2224
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 2225
		if self.saveSelected ~= prevSel then -- 2225
			self.saveActionSelected = 0 -- 2227
			self:emitSound("hover") -- 2228
		end -- 2228
	end -- 2228
	local function slotTitleOf(id) -- 2232
		if id == "auto" then -- 2232
			return "自动存档" -- 2233
		end -- 2233
		if id == 1 then -- 2233
			return "档案一" -- 2234
		end -- 2234
		if id == 2 then -- 2234
			return "档案二" -- 2235
		end -- 2235
		return "档案三" -- 2236
	end -- 2232
	local activeActionBoxes = {} -- 2239
	local activeActions = {} -- 2240
	do -- 2240
		i = 0 -- 2242
		while i < #slots do -- 2242
			local slot = slots[i + 1] -- 2243
			local box = cardBoxes[i + 1] -- 2244
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 2245
			local acts = actionsForSlot(slot) -- 2246
			if self.saveSelected == i then -- 2246
				activeActions = acts -- 2248
				if self.saveActionSelected >= #acts then -- 2248
					self.saveActionSelected = 0 -- 2250
				end -- 2250
			end -- 2250
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 2254
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 2255
			uiInkDraw:drawRect( -- 2256
				box, -- 2256
				cardBg, -- 2256
				active and 1.3 or 0.8, -- 2256
				toColor(cardBorder, active and 225 or 120) -- 2256
			) -- 2256
			local touchBtn = frame.mode == "touch" -- 2258
			local portraitBtnH = math.max( -- 2259
				32, -- 2259
				math.min( -- 2259
					touchBtn and 44 or 36, -- 2259
					math.floor(cardH * 0.28 + 0.5) -- 2259
				) -- 2259
			) -- 2259
			local portraitActY = box.y + 8 -- 2260
			local portraitTitleY = box.y + cardH - math.floor(cardH * 0.26 + 0.5) -- 2261
			local portraitPartsY = portrait and portraitActY + portraitBtnH + 14 or box.y + 26 -- 2262
			local dotY = portrait and portraitTitleY or box.y + box.height - 28 -- 2263
			if active then -- 2263
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 2265
				drawSilkRibbon( -- 2266
					uiDraw, -- 2266
					uiArt, -- 2266
					"save_rib_" .. tostring(i), -- 2266
					panelX + panelW * 0.5, -- 2266
					box.y + box.height * 0.5, -- 2266
					panelW + 10, -- 2266
					box.height - 6, -- 2266
					PALETTE.rougeSoft, -- 2266
					0.24 * breathe, -- 2266
					0 -- 2266
				) -- 2266
				drawBlossomDot( -- 2267
					uiInkDraw, -- 2267
					uiArt, -- 2267
					"save_dot_" .. tostring(i), -- 2267
					box.x + 22, -- 2267
					dotY, -- 2267
					13, -- 2267
					PALETTE.rouge, -- 2267
					0.96, -- 2267
					4 -- 2267
				) -- 2267
				fillRadialGlow( -- 2268
					uiGlow, -- 2268
					box.x + 22, -- 2268
					dotY, -- 2268
					18, -- 2268
					14, -- 2268
					toColor(PALETTE.rouge, 24 * breathe), -- 2268
					Color(182, 58, 56, 0), -- 2268
					10 -- 2268
				) -- 2268
			else -- 2268
				drawBlossomDot( -- 2270
					uiInkDraw, -- 2270
					uiArt, -- 2270
					"save_dot_" .. tostring(i), -- 2270
					box.x + 22, -- 2270
					dotY, -- 2270
					7, -- 2270
					PALETTE.silkDim, -- 2270
					0.48, -- 2270
					3 -- 2270
				) -- 2270
			end -- 2270
			local titleX = box.x + 44 -- 2273
			local titleY = portrait and portraitTitleY or box.y + box.height - 28 -- 2274
			local tagX = portrait and box.x + math.min(170, panelW * 0.36) or titleX + 118 -- 2275
			texts:put( -- 2276
				"md", -- 2276
				slotTitleOf(slot.id), -- 2276
				titleX, -- 2276
				titleY, -- 2276
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2276
				0, -- 2276
				0.5, -- 2276
				"Left", -- 2276
				2.2, -- 2276
				active and 1 or 0.88, -- 2276
				0.08 -- 2276
			) -- 2276
			if slot.exists then -- 2276
				local rt = themeOf(slot.roomKey) -- 2279
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 2280
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 2281
				texts:put( -- 2282
					"sm", -- 2282
					chapTag, -- 2282
					tagX, -- 2282
					titleY, -- 2282
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 2282
					0, -- 2282
					0.5, -- 2282
					"Left", -- 2282
					1.4, -- 2282
					0.94, -- 2282
					0.08 -- 2282
				) -- 2282
				local parts = {} -- 2284
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 2285
				local dur = formatPlayDuration(slot.playSeconds) -- 2286
				if dur ~= "" then -- 2286
					parts[#parts + 1] = "时长 " .. dur -- 2288
				end -- 2288
				local savedStr = formatSavedAt(slot.savedAt) -- 2290
				if savedStr ~= "" then -- 2290
					parts[#parts + 1] = "保存于 " .. savedStr -- 2292
				end -- 2292
				if slot.recovered then -- 2292
					parts[#parts + 1] = "备份恢复" -- 2295
				end -- 2295
				local partsStr = table.concat(parts, "   ·   ") -- 2297
				texts:put( -- 2298
					"xs", -- 2298
					portrait and fitVisualText(partsStr, panelW - 88, 15) or partsStr, -- 2298
					titleX, -- 2298
					portraitPartsY, -- 2298
					toColor(PALETTE.textDim), -- 2298
					0, -- 2298
					0.5, -- 2298
					"Left", -- 2298
					0.8, -- 2298
					0.88, -- 2298
					0.08 -- 2298
				) -- 2298
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 2298
				texts:put( -- 2300
					"sm", -- 2300
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 2300
					tagX, -- 2300
					titleY, -- 2300
					toColor(PALETTE.rouge), -- 2300
					0, -- 2300
					0.5, -- 2300
					"Left", -- 2300
					1.4, -- 2300
					0.94, -- 2300
					0.08 -- 2300
				) -- 2300
				texts:put( -- 2301
					"xs", -- 2301
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 2301
					titleX, -- 2301
					portraitPartsY, -- 2301
					toColor(PALETTE.textDim), -- 2301
					0, -- 2301
					0.5, -- 2301
					"Left", -- 2301
					0.8, -- 2301
					0.82, -- 2301
					0.08 -- 2301
				) -- 2301
			else -- 2301
				texts:put( -- 2303
					"sm", -- 2303
					"空档", -- 2303
					tagX, -- 2303
					titleY, -- 2303
					toColor(PALETTE.textDim), -- 2303
					0, -- 2303
					0.5, -- 2303
					"Left", -- 2303
					1.4, -- 2303
					0.72, -- 2303
					0.08 -- 2303
				) -- 2303
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and (portrait and "轻触下方「存入此档」保存当前进度" or "轻触右侧「存入此档」保存当前进度") or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. (portrait and " 或点下方「存入此档」保存进度" or " 或点右侧「存入此档」保存进度") or (portrait and "按回车或点击下方「存入此档」保存当前进度" or "按回车或点击右侧「存入此档」保存当前进度"))) or "游玩中可在暂歇菜单手动保存") -- 2304
				texts:put( -- 2313
					"xs", -- 2313
					emptyTip, -- 2313
					titleX, -- 2313
					portraitPartsY, -- 2313
					toColor(PALETTE.textDim), -- 2313
					0, -- 2313
					0.5, -- 2313
					"Left", -- 2313
					0.8, -- 2313
					0.7, -- 2313
					0.08 -- 2313
				) -- 2313
			end -- 2313
			local btnW = touchBtn and 102 or 88 -- 2317
			local btnH = touchBtn and 38 or 30 -- 2318
			local btnGap = touchBtn and 10 or 8 -- 2319
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 2320
			local actStartX = portrait and box.x + math.floor(panelW * 0.04 + 0.5) or box.x + box.width - 18 - totalActW -- 2321
			local actY = portrait and portraitActY or box.y + (box.height - btnH) * 0.5 -- 2324
			local portraitColW = math.floor((panelW - math.floor(panelW * 0.08 + 0.5) - 20) / 3) -- 2325
			local rowBtnBoxes = {} -- 2326
			local ai = 0 -- 2327
			do -- 2327
				ai = 0 -- 2328
				while ai < #acts do -- 2328
					local bx = Rect(portrait and actStartX + ai * (portraitColW + 10) or actStartX + ai * (btnW + btnGap), actY, portrait and portraitColW or btnW, portrait and portraitBtnH or btnH) -- 2329
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 2335
					local btnFocused = active and self.saveActionSelected == ai -- 2336
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 2337
					local highlight = btnFocused or btnHover -- 2338
					local isDel = acts[ai + 1].id == "delete" -- 2339
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 2340
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 2343
					uiInkDraw:drawRect( -- 2346
						bx, -- 2346
						bg, -- 2346
						1, -- 2346
						toColor(bd, highlight and 235 or 135) -- 2346
					) -- 2346
					texts:put( -- 2347
						"xs", -- 2348
						acts[ai + 1].zh, -- 2349
						bx.x + bx.width * 0.5, -- 2350
						bx.y + bx.height * 0.5, -- 2351
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 2352
						0.5, -- 2353
						0.5, -- 2354
						"Center", -- 2355
						0.8, -- 2356
						highlight and 1 or 0.86, -- 2357
						0.08 -- 2358
					) -- 2358
					ai = ai + 1 -- 2328
				end -- 2328
			end -- 2328
			if self.saveSelected == i then -- 2328
				activeActionBoxes = rowBtnBoxes -- 2362
			end -- 2362
			i = i + 1 -- 2242
		end -- 2242
	end -- 2242
	local backX = marginX -- 2366
	local backY = portrait and footerBase or 38 + frame.safe.bottom * 0.45 -- 2367
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 2368
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 2369
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 2370
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 2373
	drawSilkKeycap( -- 2374
		uiInkDraw, -- 2374
		texts, -- 2374
		backX, -- 2374
		backY + 4, -- 2374
		savesKeyW, -- 2374
		24, -- 2374
		savesBackKey, -- 2374
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 2374
		0.92, -- 2374
		backHover -- 2374
	) -- 2374
	texts:put( -- 2375
		"sm", -- 2375
		fromPause and "返回暂停" or "返回标题", -- 2375
		backX + savesKeyW + 12, -- 2375
		backY + 16, -- 2375
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 2375
		0, -- 2375
		0.5, -- 2375
		"Left", -- 2375
		1.8, -- 2375
		0.9, -- 2375
		0.08 -- 2375
	) -- 2375
	local savesRightHint = frame.mode == "touch" and (portrait and "轻触槽位或下方按钮操作" or "轻触槽位或右侧按钮操作") or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 2376
	if portrait then -- 2376
		texts:put( -- 2383
			"xs", -- 2383
			savesRightHint, -- 2383
			marginX, -- 2383
			backY + 46, -- 2383
			toColor(PALETTE.textDim), -- 2383
			0, -- 2383
			0.5, -- 2383
			"Left", -- 2383
			1.2, -- 2383
			0.78, -- 2383
			0.08 -- 2383
		) -- 2383
	else -- 2383
		texts:put( -- 2385
			"xs", -- 2385
			savesRightHint, -- 2385
			w - marginX, -- 2385
			backY + 16, -- 2385
			toColor(PALETTE.textDim), -- 2385
			1, -- 2385
			0.5, -- 2385
			"Right", -- 2385
			1.2, -- 2385
			0.78, -- 2385
			0.08 -- 2385
		) -- 2385
	end -- 2385
	if self.saveConfirmKind ~= "" then -- 2385
		local isDel = self.saveConfirmKind == "delete" -- 2389
		local dlgRes = self:drawConfirmDialog( -- 2390
			frame, -- 2391
			uiDraw, -- 2392
			uiInkDraw, -- 2393
			uiArt, -- 2394
			texts, -- 2395
			w, -- 2396
			h, -- 2397
			isDel and "删除存档" or "覆盖存档", -- 2398
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 2399
			isDel and "确认删除" or "确认覆盖", -- 2402
			"取消", -- 2403
			self.saveConfirmSel, -- 2404
			function(sel) -- 2405
				self.saveConfirmSel = sel -- 2406
			end -- 2405
		) -- 2405
		if dlgRes == "confirm" then -- 2405
			local kind = self.saveConfirmKind -- 2410
			local slotId = self.saveConfirmSlot -- 2411
			self.saveConfirmKind = "" -- 2412
			self:resetInput() -- 2413
			self:emitSound(kind == "delete" and "back" or "confirm") -- 2414
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 2415
		end -- 2415
		if dlgRes == "cancel" then -- 2415
			self.saveConfirmKind = "" -- 2418
			self:emitSound("back") -- 2419
			self:resetInput() -- 2420
		end -- 2420
		return {type = "none"} -- 2422
	end -- 2422
	if frame.click and backHover then -- 2422
		self:emitSound("back") -- 2426
		return backAction -- 2427
	end -- 2427
	if #activeActions > 0 then -- 2427
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 2431
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 2431
			self.saveActionSelected = hitAct -- 2433
			self:emitSound("hover") -- 2434
		end -- 2434
		if frame.keys.left then -- 2434
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 2437
			self:emitSound("hover") -- 2438
		elseif frame.keys.right then -- 2438
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 2440
			self:emitSound("hover") -- 2441
		end -- 2441
		local triggerIdx = -1 -- 2444
		if frame.click and hitAct >= 0 then -- 2444
			self.saveActionSelected = hitAct -- 2446
			triggerIdx = hitAct -- 2447
		elseif frame.keys.confirm then -- 2447
			triggerIdx = self.saveActionSelected -- 2449
		end -- 2449
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 2449
			local chosen = activeActions[triggerIdx + 1] -- 2453
			local slot = slots[self.saveSelected + 1] -- 2454
			if chosen.id == "load" then -- 2454
				self:emitSound("start") -- 2456
				self:resetInput() -- 2457
				return {type = "loadSlot", slot = slot.id} -- 2458
			end -- 2458
			if chosen.id == "save" then -- 2458
				if slot.status ~= "missing" then -- 2458
					self.saveConfirmKind = "overwrite" -- 2462
					self.saveConfirmSlot = slot.id -- 2463
					self.saveConfirmSel = 1 -- 2464
					self:emitSound("confirm") -- 2465
					self:resetInput() -- 2466
					return {type = "none"} -- 2467
				end -- 2467
				self:emitSound("confirm") -- 2469
				self:resetInput() -- 2470
				return {type = "saveSlot", slot = slot.id} -- 2471
			end -- 2471
			if chosen.id == "delete" then -- 2471
				self.saveConfirmKind = "delete" -- 2474
				self.saveConfirmSlot = slot.id -- 2475
				self.saveConfirmSel = 1 -- 2476
				self:emitSound("confirm") -- 2477
				self:resetInput() -- 2478
				return {type = "none"} -- 2479
			end -- 2479
		end -- 2479
	end -- 2479
	return {type = "none"} -- 2484
end -- 2144
function MenuRenderer.prototype.navigateChapter(self, cur, keys) -- 2487
	local entry = CHAPTERS[cur + 1] -- 2488
	if entry == nil then -- 2488
		return 0 -- 2490
	end -- 2490
	if keys.left then -- 2490
		if cur == COMMON_START then -- 2490
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 2490
				return MUSEUM_CHAPTER_IDX -- 2495
			end -- 2495
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 2497
		end -- 2497
		if cur == SOLDIER_START or cur == CHILD_START then -- 2497
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 2500
		end -- 2500
		if cur == MUSEUM_CHAPTER_IDX then -- 2500
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 2503
		end -- 2503
		return math.max(0, cur - 1) -- 2505
	end -- 2505
	if keys.right then -- 2505
		if cur == GATE_CHAPTER_IDX then -- 2505
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 2505
				return CHILD_START -- 2510
			end -- 2510
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 2512
		end -- 2512
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 2512
			self.lastEndingSelected = cur -- 2515
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 2516
		end -- 2516
		if cur == MUSEUM_CHAPTER_IDX then -- 2516
			return COMMON_START -- 2519
		end -- 2519
		return math.min(#CHAPTERS - 1, cur + 1) -- 2521
	end -- 2521
	if keys.down then -- 2521
		if entry.track == "common" then -- 2521
			local next = nearestOnTrack("soldier", entry.col) -- 2525
			return next >= 0 and next or cur -- 2526
		end -- 2526
		if entry.track == "soldier" then -- 2526
			local next = nearestOnTrack("child", entry.col) -- 2529
			return next >= 0 and next or cur -- 2530
		end -- 2530
		if entry.track == "extra" and CHILD_END_IDX >= 0 then -- 2530
			return CHILD_END_IDX -- 2533
		end -- 2533
		return cur -- 2535
	end -- 2535
	if keys.up then -- 2535
		if entry.track == "child" then -- 2535
			local next = nearestOnTrack("soldier", entry.col) -- 2539
			return next >= 0 and next or cur -- 2540
		end -- 2540
		if entry.track == "soldier" then -- 2540
			local next = nearestOnTrack("common", entry.col) -- 2543
			return next >= 0 and next or cur -- 2544
		end -- 2544
		if entry.track == "extra" and SOLDIER_END_IDX >= 0 then -- 2544
			return SOLDIER_END_IDX -- 2547
		end -- 2547
		return cur -- 2549
	end -- 2549
	return cur -- 2551
end -- 2487
function MenuRenderer.prototype.navigateChapterPortrait(self, cur, keys) -- 2555
	local entry = CHAPTERS[cur + 1] -- 2556
	if entry == nil then -- 2556
		return 0 -- 2558
	end -- 2558
	if keys.up then -- 2558
		if cur == COMMON_START then -- 2558
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 2558
				return MUSEUM_CHAPTER_IDX -- 2563
			end -- 2563
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 2565
		end -- 2565
		if cur == SOLDIER_START or cur == CHILD_START then -- 2565
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 2568
		end -- 2568
		if cur == MUSEUM_CHAPTER_IDX then -- 2568
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 2571
		end -- 2571
		return math.max(0, cur - 1) -- 2573
	end -- 2573
	if keys.down then -- 2573
		if cur == GATE_CHAPTER_IDX then -- 2573
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 2573
				return CHILD_START -- 2578
			end -- 2578
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 2580
		end -- 2580
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 2580
			self.lastEndingSelected = cur -- 2583
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 2584
		end -- 2584
		if cur == MUSEUM_CHAPTER_IDX then -- 2584
			return COMMON_START -- 2587
		end -- 2587
		return math.min(#CHAPTERS - 1, cur + 1) -- 2589
	end -- 2589
	if keys.right and entry.track == "soldier" then -- 2589
		local next = nearestOnTrack("child", entry.col) -- 2592
		return next >= 0 and next or cur -- 2593
	end -- 2593
	if keys.left and entry.track == "child" then -- 2593
		local next = nearestOnTrack("soldier", entry.col) -- 2596
		return next >= 0 and next or cur -- 2597
	end -- 2597
	return cur -- 2599
end -- 2555
function MenuRenderer.prototype.isSessionChapter(self, entry) -- 2602
	if not self.hasSession or self.sessionRoomKey == "" or entry.room.key ~= self.sessionRoomKey then -- 2602
		return false -- 2604
	end -- 2604
	if entry.zoneIdx ~= nil and entry.zoneIdx ~= 0 then -- 2604
		return false -- 2607
	end -- 2607
	if entry.route == nil then -- 2607
		return true -- 2610
	end -- 2610
	if self.sessionRoute == "" then -- 2610
		return entry.route == "child" -- 2613
	end -- 2613
	return entry.route == self.sessionRoute -- 2615
end -- 2602
function MenuRenderer.prototype.isEntryCleared(self, entry) -- 2618
	if entry.isMuseum then -- 2618
		return self.archiveMuseumSeen -- 2620
	end -- 2620
	if entry.isEnding and entry.route == "soldier" then -- 2620
		return self.archiveSoldierCleared -- 2623
	end -- 2623
	if entry.isEnding and entry.route == "child" then -- 2623
		return self.archiveChildCleared -- 2626
	end -- 2626
	return false -- 2628
end -- 2618
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2631
	if isPortraitCanvas(w, h) then -- 2631
		return self:drawChaptersPortrait( -- 2642
			frame, -- 2642
			uiDraw, -- 2642
			uiInkDraw, -- 2642
			uiArt, -- 2642
			uiGlow, -- 2642
			texts, -- 2642
			w, -- 2642
			h -- 2642
		) -- 2642
	end -- 2642
	if self.chapterMuseumConfirm then -- 2642
		local museumEntry = CHAPTERS[self.chapterSelected + 1] -- 2645
		if museumEntry == nil or not museumEntry.isMuseum then -- 2645
			self.chapterMuseumConfirm = false -- 2647
		else -- 2647
			local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2649
			local hiddenMsg = bothCleared and "这是隐藏关卡，是否直接进入体验？" or "这是双结局隐藏关卡，是否直接进入体验？" -- 2650
			local hiddenSub = bothCleared and "也可从正式序章旧井触发 · 章节试玩不写入正式档案" or "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案" -- 2653
			local dlgRes = self:drawConfirmDialog( -- 2656
				frame, -- 2657
				uiDraw, -- 2658
				uiInkDraw, -- 2659
				uiArt, -- 2660
				texts, -- 2661
				w, -- 2662
				h, -- 2663
				"进入隐藏关卡", -- 2664
				hiddenMsg, -- 2665
				"进入隐藏关", -- 2666
				"暂不进入", -- 2667
				self.chapterMuseumConfirmSel, -- 2668
				function(sel) -- 2669
					self.chapterMuseumConfirmSel = sel -- 2670
				end, -- 2669
				hiddenSub -- 2672
			) -- 2672
			if dlgRes == "confirm" then -- 2672
				self.chapterMuseumConfirm = false -- 2675
				self:emitSound("start") -- 2676
				self:resetInput() -- 2677
				return {type = "jump", roomIndex = museumEntry.roomIndex, route = museumEntry.route} -- 2678
			end -- 2678
			if dlgRes == "cancel" then -- 2678
				self.chapterMuseumConfirm = false -- 2685
				self:emitSound("back") -- 2686
				self:resetInput() -- 2687
			end -- 2687
			return {type = "none"} -- 2689
		end -- 2689
	end -- 2689
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 2693
	if frame.back or frame.rightClick then -- 2693
		self:emitSound("back") -- 2695
		return back -- 2696
	end -- 2696
	local layout = computeChapterLayout(w, h, frame.safe) -- 2699
	local stationBoxes = {} -- 2700
	local s = 0 -- 2701
	do -- 2701
		s = 0 -- 2702
		while s < #layout.stations do -- 2702
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 2703
			s = s + 1 -- 2702
		end -- 2702
	end -- 2702
	local prevSelected = self.chapterSelected -- 2706
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 2707
	local keys = frame.keys -- 2708
	if frame.click and hitStation >= 0 then -- 2708
		self.chapterSelected = hitStation -- 2710
	elseif keys.left or keys.right or keys.up or keys.down then -- 2710
		self.chapterSelected = self:navigateChapter(self.chapterSelected, keys) -- 2712
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 2712
		local step = frame.wheelY > 0.1 and -1 or 1 -- 2714
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 2715
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 2715
		self.chapterSelected = hitStation -- 2717
	end -- 2717
	if self.chapterSelected ~= prevSelected then -- 2717
		local ____opt_8 = CHAPTERS[self.chapterSelected + 1] -- 2717
		if ____opt_8 and ____opt_8.isEnding then -- 2717
			self.lastEndingSelected = self.chapterSelected -- 2721
		end -- 2721
		self:emitSound("hover") -- 2723
	end -- 2723
	uiDraw:drawRect( -- 2726
		Rect(0, 0, w, h), -- 2726
		Color(10, 12, 19, 206) -- 2726
	) -- 2726
	local marginX = layout.marginX -- 2728
	local topHeadY = h - 54 - frame.safe.top * 0.35 -- 2729
	texts:put( -- 2730
		"banner", -- 2730
		"选择章节", -- 2730
		marginX, -- 2730
		topHeadY, -- 2730
		toColor(PALETTE.textBright), -- 2730
		0, -- 2730
		0.5, -- 2730
		"Left", -- 2730
		4.5, -- 2730
		0.96, -- 2730
		0.1 -- 2730
	) -- 2730
	local badgeW = 114 -- 2733
	local badgeH = 24 -- 2734
	local badgeGap = 10 -- 2735
	local badgeY = topHeadY - 14 -- 2736
	local lampBadgeX = w - marginX - badgeW -- 2737
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 2738
	local function drawEndingBadge(bx, label, cleared, col) -- 2739
		uiInkDraw:drawRect( -- 2740
			Rect(bx, badgeY, badgeW, badgeH), -- 2741
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 2742
			cleared and 1.1 or 0.7, -- 2743
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 2744
		) -- 2744
		local dotX = bx + 14 -- 2746
		local dotY = badgeY + badgeH * 0.5 -- 2747
		if cleared then -- 2747
			drawDiamond( -- 2749
				uiInkDraw, -- 2749
				dotX, -- 2749
				dotY, -- 2749
				4.5, -- 2749
				toColor(col, 240) -- 2749
			) -- 2749
		else -- 2749
			drawDiamond( -- 2751
				uiInkDraw, -- 2751
				dotX, -- 2751
				dotY, -- 2751
				4.2, -- 2751
				Color(0, 0, 0, 0), -- 2751
				1, -- 2751
				toColor(PALETTE.silkDim, 140) -- 2751
			) -- 2751
		end -- 2751
		texts:put( -- 2753
			"xs", -- 2754
			label, -- 2755
			bx + 26, -- 2756
			dotY, -- 2757
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 2758
			0, -- 2759
			0.5, -- 2760
			"Left", -- 2761
			1, -- 2762
			cleared and 0.96 or 0.72, -- 2763
			0.08 -- 2764
		) -- 2764
	end -- 2739
	drawEndingBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan) -- 2767
	drawEndingBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber) -- 2768
	drawHairline( -- 2770
		uiInkDraw, -- 2770
		uiArt, -- 2770
		"chap_top_line", -- 2770
		w * 0.5, -- 2770
		topHeadY - 30, -- 2770
		w - marginX * 2, -- 2770
		PALETTE.silkDim, -- 2770
		0.58, -- 2770
		true, -- 2770
		2 -- 2770
	) -- 2770
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 2772
	local activeRoom = activeEntry.room -- 2773
	local theme = themeOf(activeRoom.key) -- 2774
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 2775
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 2776
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 2777
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 2778
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2779
	local museumHidden = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 2780
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素" -- 2781
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 2782
	local winX = layout.winX -- 2792
	local winY = layout.winY -- 2793
	local winW = layout.winW -- 2794
	local winH = layout.winH -- 2795
	local winBox = Rect(winX, winY, winW, winH) -- 2796
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 2797
	uiArt:tryPlace( -- 2799
		"ink_frame_mask", -- 2799
		"chap_win_shadow", -- 2799
		winX + winW * 0.5, -- 2799
		winY + winH * 0.5, -- 2799
		winW + 38, -- 2799
		winH + 30, -- 2799
		{ -- 2799
			color = toColor(PALETTE.inkVoid), -- 2800
			opacity = 0.88, -- 2800
			layer = -2 -- 2800
		} -- 2800
	) -- 2800
	local bgSlot = museumHidden and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key)) -- 2802
	local ____opt_10 = ASSET_SLOTS[bgSlot] -- 2802
	local slotAnchorY = ____opt_10 and ____opt_10.anchorY or 0 -- 2805
	local artH = winH - 8 -- 2806
	uiArt:tryPlace( -- 2807
		bgSlot, -- 2807
		"chap_win_art", -- 2807
		winX + winW * 0.5, -- 2807
		winY + 4 + artH * slotAnchorY, -- 2807
		winW - 8, -- 2807
		artH, -- 2807
		{opacity = museumHidden and 0.62 or 0.94, layer = -1} -- 2807
	) -- 2807
	fillVGradRect( -- 2810
		uiInkDraw, -- 2810
		winX, -- 2810
		winY, -- 2810
		winW, -- 2810
		56, -- 2810
		Color(10, 12, 19, 210), -- 2810
		Color(10, 12, 19, 0) -- 2810
	) -- 2810
	fillVGradRect( -- 2811
		uiInkDraw, -- 2811
		winX, -- 2811
		winY + winH - 42, -- 2811
		winW, -- 2811
		42, -- 2811
		Color(10, 12, 19, 0), -- 2811
		Color(10, 12, 19, 155) -- 2811
	) -- 2811
	fillHGradRect( -- 2812
		uiInkDraw, -- 2812
		winX, -- 2812
		winY, -- 2812
		30, -- 2812
		winH, -- 2812
		Color(10, 12, 19, 130), -- 2812
		Color(10, 12, 19, 0) -- 2812
	) -- 2812
	fillHGradRect( -- 2813
		uiInkDraw, -- 2813
		winX + winW - 30, -- 2813
		winY, -- 2813
		30, -- 2813
		winH, -- 2813
		Color(10, 12, 19, 0), -- 2813
		Color(10, 12, 19, 130) -- 2813
	) -- 2813
	drawFiligreeCorners( -- 2814
		uiInkDraw, -- 2814
		uiArt, -- 2814
		"chap_win_frame", -- 2814
		winX, -- 2814
		winY, -- 2814
		winW, -- 2814
		winH, -- 2814
		winHover and PALETTE.textBright or trackAccent, -- 2814
		winHover and 0.92 or 0.72, -- 2814
		30, -- 2814
		true, -- 2814
		3 -- 2814
	) -- 2814
	texts:put( -- 2816
		"xs", -- 2817
		((((activeEntry.actCodeOverride or theme.actCode) .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 2818
		winX + 18, -- 2819
		winY + 20, -- 2820
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid), -- 2821
		0, -- 2822
		0.5, -- 2823
		"Left", -- 2824
		1.4, -- 2825
		0.94, -- 2826
		0.08 -- 2827
	) -- 2827
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 2831
	local isCleared = self:isEntryCleared(activeEntry) -- 2832
	local winStatusLabel = "" -- 2833
	local winStatusCol = PALETTE.silkLine -- 2834
	if isCurrentSess then -- 2834
		winStatusLabel = "当前存档" -- 2836
		winStatusCol = PALETTE.cyanCore -- 2837
	elseif museumHidden then -- 2837
		winStatusLabel = bothCleared and "旧井可启" or "隐藏关卡" -- 2839
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 2840
	elseif isCleared then -- 2840
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 2842
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 2843
	end -- 2843
	if winStatusLabel ~= "" then -- 2843
		local stW = math.max( -- 2846
			76, -- 2846
			visualTextWidth(winStatusLabel, 15) + 22 -- 2846
		) -- 2846
		local stX = winX + winW - stW - 14 -- 2847
		local stY = winY + winH - 34 -- 2848
		uiInkDraw:drawRect( -- 2849
			Rect(stX, stY, stW, 22), -- 2849
			Color(12, 16, 24, 210), -- 2849
			0.9, -- 2849
			toColor(winStatusCol, 200) -- 2849
		) -- 2849
		texts:put( -- 2850
			"xs", -- 2850
			winStatusLabel, -- 2850
			stX + stW * 0.5, -- 2850
			stY + 11, -- 2850
			toColor(winStatusCol), -- 2850
			0.5, -- 2850
			0.5, -- 2850
			"Center", -- 2850
			1, -- 2850
			0.96, -- 2850
			0.06 -- 2850
		) -- 2850
	end -- 2850
	local infoX = winX + winW + 36 -- 2853
	local infoW = math.max(260, w - marginX - infoX) -- 2854
	local infoCenterY = winY + winH * 0.5 -- 2855
	drawMistCurve( -- 2856
		uiArt, -- 2856
		"chap_info_mist", -- 2856
		infoX + infoW * 0.5, -- 2856
		infoCenterY + 34, -- 2856
		math.min(440, infoW + 20), -- 2856
		82, -- 2856
		trackAccent, -- 2856
		0.22, -- 2856
		-1 -- 2856
	) -- 2856
	local volTagY = winY + winH - 16 -- 2858
	texts:put( -- 2859
		"xs", -- 2859
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 2859
		infoX, -- 2859
		volTagY, -- 2859
		toColor(trackAccent), -- 2859
		0, -- 2859
		0.5, -- 2859
		"Left", -- 2859
		2, -- 2859
		0.95, -- 2859
		0.08 -- 2859
	) -- 2859
	local sep = " · " -- 2862
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 2863
	local titleY = winY + winH - 60 -- 2864
	if sIdx > 0 then -- 2864
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 2866
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 2867
		local xlLW = visualTextWidth(leftPart, 44) -- 2868
		local xlRW = visualTextWidth(rightPart, 44) -- 2869
		local useXl = xlLW + xlRW + 40 <= infoW -- 2870
		local titleBucket = useXl and "xl" or "lg" -- 2871
		local lw = useXl and xlLW or visualTextWidth(leftPart, 28) -- 2872
		local dotGap = useXl and 18 or 13 -- 2873
		texts:put( -- 2874
			titleBucket, -- 2874
			leftPart, -- 2874
			infoX, -- 2874
			titleY, -- 2874
			toColor(PALETTE.textBright), -- 2874
			0, -- 2874
			0.5, -- 2874
			"Left", -- 2874
			useXl and 1.8 or 1.4, -- 2874
			1, -- 2874
			0.1 -- 2874
		) -- 2874
		drawBlossomDot( -- 2875
			uiInkDraw, -- 2875
			uiArt, -- 2875
			"chap_title_dot", -- 2875
			infoX + lw + dotGap, -- 2875
			titleY - 1, -- 2875
			useXl and 11 or 8, -- 2875
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 2875
			0.92, -- 2875
			4 -- 2875
		) -- 2875
		texts:put( -- 2876
			titleBucket, -- 2876
			rightPart, -- 2876
			infoX + lw + dotGap * 2, -- 2876
			titleY, -- 2876
			toColor(PALETTE.textBright), -- 2876
			0, -- 2876
			0.5, -- 2876
			"Left", -- 2876
			useXl and 1.8 or 1.4, -- 2876
			1, -- 2876
			0.1 -- 2876
		) -- 2876
	else -- 2876
		local useXl = visualTextWidth(activeTitleZh, 44) <= infoW -- 2878
		texts:put( -- 2879
			useXl and "xl" or "lg", -- 2879
			activeTitleZh, -- 2879
			infoX, -- 2879
			titleY, -- 2879
			toColor(PALETTE.textBright), -- 2879
			0, -- 2879
			0.5, -- 2879
			"Left", -- 2879
			1.8, -- 2879
			1, -- 2879
			0.1 -- 2879
		) -- 2879
	end -- 2879
	local divY = titleY - 30 -- 2882
	drawHairline( -- 2883
		uiInkDraw, -- 2883
		uiArt, -- 2883
		"chap_info_line", -- 2883
		infoX + math.min(210, infoW * 0.5), -- 2883
		divY, -- 2883
		math.min(420, infoW), -- 2883
		PALETTE.silkDim, -- 2883
		0.56, -- 2883
		false, -- 2883
		2 -- 2883
	) -- 2883
	local whisperY = divY - 24 -- 2885
	local displayWhisper = museumHidden and (bothCleared and "双结局已成，序章旧井微光已现，亦可由此入关。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 2886
	texts:put( -- 2889
		"sm", -- 2889
		displayWhisper, -- 2889
		infoX, -- 2889
		whisperY, -- 2889
		toColor(PALETTE.textMid), -- 2889
		0, -- 2889
		0.5, -- 2889
		"Left", -- 2889
		0.6, -- 2889
		0.95, -- 2889
		0.08 -- 2889
	) -- 2889
	local ruleY = whisperY - 28 -- 2891
	local ruleText = activeEntry.ruleHint or "" -- 2892
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 2893
	if activeEntry.isMuseum then -- 2893
		if self.archiveMuseumSeen then -- 2893
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 2902
			ruleCol = PALETTE.emerald -- 2903
		elseif bothCleared then -- 2903
			ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。" -- 2905
			ruleCol = PALETTE.amber -- 2906
		else -- 2906
			ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。" -- 2908
			ruleCol = PALETTE.amberDim -- 2909
		end -- 2909
	end -- 2909
	if ruleText ~= "" then -- 2909
		texts:put( -- 2913
			"xs", -- 2913
			ruleText, -- 2913
			infoX, -- 2913
			ruleY, -- 2913
			toColor(ruleCol), -- 2913
			0, -- 2913
			0.5, -- 2913
			"Left", -- 2913
			0.4, -- 2913
			0.94, -- 2913
			0.08 -- 2913
		) -- 2913
	end -- 2913
	local presetClicked = false -- 2917
	local isGateHub = activeEntry.isHub == true -- 2918
	local goY = winY + 8 -- 2919
	local goH = 40 -- 2920
	if isGateHub then -- 2920
		local presetY = goY + goH + 14 -- 2922
		local presetH = 28 -- 2923
		local lblW = 70 -- 2924
		local pillGap = 10 -- 2925
		local keyHintW = frame.mode == "touch" and 0 or 72 -- 2926
		local pillW = math.min( -- 2927
			186, -- 2927
			math.max( -- 2927
				132, -- 2927
				math.floor((infoW - lblW - pillGap * 2 - keyHintW) / 2) -- 2927
			) -- 2927
		) -- 2927
		local pill0X = infoX + lblW + 6 -- 2928
		local pill1X = pill0X + pillW + pillGap -- 2929
		local pillBoxes = { -- 2930
			Rect(pill0X, presetY, pillW, presetH), -- 2930
			Rect(pill1X, presetY, pillW, presetH) -- 2930
		} -- 2930
		if frame.prevTab or frame.nextTab then -- 2930
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 2933
			self:emitSound("toggle") -- 2934
		end -- 2934
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 2936
		if hitPreset >= 0 then -- 2936
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 2938
			if self.gatePreviewPreset ~= nextPreset then -- 2938
				self.gatePreviewPreset = nextPreset -- 2940
				self:emitSound("toggle") -- 2941
			end -- 2941
			presetClicked = true -- 2943
		end -- 2943
		texts:put( -- 2946
			"xs", -- 2946
			"起手血量", -- 2946
			infoX, -- 2946
			presetY + presetH * 0.5, -- 2946
			toColor(PALETTE.textMid), -- 2946
			0, -- 2946
			0.5, -- 2946
			"Left", -- 2946
			0.8, -- 2946
			0.9, -- 2946
			0.08 -- 2946
		) -- 2946
		local function drawPresetPill(box, label, selected, col) -- 2948
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 2949
			uiInkDraw:drawRect( -- 2950
				box, -- 2951
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 2952
				selected and 1.3 or 0.8, -- 2953
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 2954
			) -- 2954
			texts:put( -- 2956
				"xs", -- 2957
				label, -- 2958
				box.x + box.width * 0.5, -- 2959
				box.y + box.height * 0.5, -- 2960
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 2961
				0.5, -- 2962
				0.5, -- 2963
				"Center", -- 2964
				0.6, -- 2965
				selected and 1 or 0.8, -- 2966
				0.08 -- 2967
			) -- 2967
		end -- 2948
		drawPresetPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan) -- 2970
		drawPresetPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber) -- 2971
		if frame.mode ~= "touch" and pill1X + pillW + 64 <= infoX + infoW then -- 2971
			local toggleHint = frame.mode == "gamepad" and "LB/RB" or "Q/E 切换" -- 2973
			texts:put( -- 2974
				"xs", -- 2974
				toggleHint, -- 2974
				pill1X + pillW + 10, -- 2974
				presetY + presetH * 0.5, -- 2974
				toColor(PALETTE.textDim), -- 2974
				0, -- 2974
				0.5, -- 2974
				"Left", -- 2974
				0.6, -- 2974
				0.72, -- 2974
				0.06 -- 2974
			) -- 2974
		end -- 2974
	end -- 2974
	local goX = infoX -- 2978
	local goW = museumHidden and 228 or 206 -- 2979
	local goBox = Rect(goX, goY, goW, goH) -- 2980
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 2981
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2982
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 2983
	local goLabel = museumHidden and "进入隐藏关" or (activeEntry.isMuseum and "重温西厅" or "入此卷章") -- 2984
	local goRibbonW = museumHidden and 260 or 238 -- 2985
	local goRibbonX = goX + (museumHidden and 112 or 100) -- 2986
	local goLineW = museumHidden and 206 or 184 -- 2987
	local goLineX = goX + (museumHidden and 102 or 90) -- 2988
	local goTagX = goX + (museumHidden and 168 or 152) -- 2989
	local goDotCol = museumHidden and PALETTE.amber or PALETTE.rouge -- 2990
	local goRibCol = museumHidden and (goHover and PALETTE.amber or PALETTE.amberDim) or (goHover and PALETTE.rouge or PALETTE.rougeSoft) -- 2991
	drawSilkRibbon( -- 2994
		uiDraw, -- 2994
		uiArt, -- 2994
		"chap_go_rib", -- 2994
		goRibbonX, -- 2994
		goY + goH * 0.5, -- 2994
		goRibbonW, -- 2994
		38, -- 2994
		goRibCol, -- 2994
		(goHover and 0.68 or 0.46) * breathe, -- 2994
		0 -- 2994
	) -- 2994
	drawHairline( -- 2995
		uiInkDraw, -- 2995
		uiArt, -- 2995
		"chap_go_line", -- 2995
		goLineX, -- 2995
		goY + 3, -- 2995
		goLineW, -- 2995
		PALETTE.silkLine, -- 2995
		goHover and 0.68 or 0.4, -- 2995
		false, -- 2995
		2 -- 2995
	) -- 2995
	drawBlossomDot( -- 2996
		uiInkDraw, -- 2996
		uiArt, -- 2996
		"chap_go_dot", -- 2996
		goX + 14, -- 2996
		goY + goH * 0.5, -- 2996
		14, -- 2996
		goDotCol, -- 2996
		0.96, -- 2996
		4 -- 2996
	) -- 2996
	texts:put( -- 2997
		"md", -- 2997
		goLabel, -- 2997
		goX + 34, -- 2997
		goY + goH * 0.5, -- 2997
		toColor(PALETTE.textBright), -- 2997
		0, -- 2997
		0.5, -- 2997
		"Left", -- 2997
		3.4, -- 2997
		1, -- 2997
		0.1 -- 2997
	) -- 2997
	texts:put( -- 2998
		"xs", -- 2998
		chapConfirmTag, -- 2998
		goTagX, -- 2998
		goY + goH * 0.5, -- 2998
		toColor(PALETTE.textDim), -- 2998
		0, -- 2998
		0.5, -- 2998
		"Left", -- 2998
		1, -- 2998
		0.82, -- 2998
		0.08 -- 2998
	) -- 2998
	local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 2999
	if goX + goW + 170 <= infoX + infoW then -- 2999
		texts:put( -- 3003
			"xs", -- 3003
			previewHint, -- 3003
			goX + goW + 18, -- 3003
			goY + goH * 0.5, -- 3003
			toColor(PALETTE.textDim), -- 3003
			0, -- 3003
			0.5, -- 3003
			"Left", -- 3003
			0.6, -- 3003
			0.78, -- 3003
			0.08 -- 3003
		) -- 3003
	end -- 3003
	local veilCenterY = layout.veilY + layout.veilH * 0.5 -- 3007
	drawSilkVeil( -- 3008
		uiDraw, -- 3008
		uiArt, -- 3008
		"chap_track_veil", -- 3008
		w * 0.5, -- 3008
		veilCenterY, -- 3008
		w - marginX * 1.1, -- 3008
		layout.veilH, -- 3008
		PALETTE.inkWash, -- 3008
		0.78, -- 3008
		-2 -- 3008
	) -- 3008
	drawHairline( -- 3009
		uiInkDraw, -- 3009
		uiArt, -- 3009
		"chap_map_top", -- 3009
		w * 0.5, -- 3009
		layout.veilY + layout.veilH - 1, -- 3009
		w - marginX * 1.4, -- 3009
		PALETTE.silkDim, -- 3009
		0.28, -- 3009
		false, -- 3009
		1 -- 3009
	) -- 3009
	drawHairline( -- 3010
		uiInkDraw, -- 3010
		uiArt, -- 3010
		"chap_map_bot", -- 3010
		w * 0.5, -- 3010
		layout.veilY + 1, -- 3010
		w - marginX * 1.4, -- 3010
		PALETTE.silkDim, -- 3010
		0.28, -- 3010
		false, -- 3010
		1 -- 3010
	) -- 3010
	local row0Y = layout.rowY[1] -- 3012
	local row1Y = layout.rowY[2] -- 3013
	local row2Y = layout.rowY[3] -- 3014
	local spineX = layout.spineX -- 3015
	local trackX0 = layout.trackX0 -- 3016
	local trackX1 = layout.trackX1 -- 3017
	local conduitY = layout.conduitY -- 3018
	local soldierHighlight = activeEntry.track == "soldier" or isGateHub and self.gatePreviewPreset == "full" -- 3020
	local childHighlight = activeEntry.track == "child" or isGateHub and self.gatePreviewPreset == "injured" -- 3021
	local commonAlpha = activeEntry.track == "common" and 195 or 135 -- 3022
	local soldierAlpha = soldierHighlight and 225 or 125 -- 3023
	local childAlpha = childHighlight and 225 or 125 -- 3024
	local forkAlpha = isGateHub and 225 or 165 -- 3025
	local function drawTrackHeader(y, title, sub, col, bright) -- 3028
		uiInkDraw:drawRect( -- 3029
			Rect(layout.headerX, y - 16, 3, 32), -- 3030
			toColor(col, bright and 235 or 135) -- 3031
		) -- 3031
		texts:put( -- 3033
			"sm", -- 3033
			title, -- 3033
			layout.headerX + 12, -- 3033
			y + 7, -- 3033
			toColor(bright and PALETTE.textBright or col), -- 3033
			0, -- 3033
			0.5, -- 3033
			"Left", -- 3033
			1.4, -- 3033
			bright and 0.98 or 0.84, -- 3033
			0.08 -- 3033
		) -- 3033
		texts:put( -- 3034
			"xs", -- 3034
			sub, -- 3034
			layout.headerX + 12, -- 3034
			y - 12, -- 3034
			toColor(bright and col or PALETTE.textDim), -- 3034
			0, -- 3034
			0.5, -- 3034
			"Left", -- 3034
			0.4, -- 3034
			bright and 0.94 or 0.78, -- 3034
			0.08 -- 3034
		) -- 3034
	end -- 3028
	drawTrackHeader( -- 3036
		row0Y, -- 3036
		"共通篇", -- 3036
		"2D 像素 · 血量继承", -- 3036
		PALETTE.silkLine, -- 3036
		activeEntry.track == "common" -- 3036
	) -- 3036
	drawTrackHeader( -- 3037
		row1Y, -- 3037
		"双人同行线", -- 3037
		"满血 ≥80% · 2D 像素", -- 3037
		PALETTE.cyan, -- 3037
		soldierHighlight -- 3037
	) -- 3037
	drawTrackHeader( -- 3038
		row2Y, -- 3038
		"小满独行线", -- 3038
		"受伤 <80% · 真 3D", -- 3038
		PALETTE.amber, -- 3038
		childHighlight -- 3038
	) -- 3038
	uiInkDraw:drawSegment( -- 3041
		Vec2(trackX0, row0Y), -- 3041
		Vec2(trackX1, row0Y), -- 3041
		1.15, -- 3041
		toColor(PALETTE.silkLine, commonAlpha) -- 3041
	) -- 3041
	local forkCol = toColor(PALETTE.rouge, forkAlpha) -- 3044
	uiInkDraw:drawSegment( -- 3045
		Vec2(trackX1, row0Y - 12), -- 3045
		Vec2(trackX1, conduitY), -- 3045
		1.15, -- 3045
		forkCol -- 3045
	) -- 3045
	drawChevron( -- 3046
		uiInkDraw, -- 3046
		trackX1, -- 3046
		(row0Y - 12 + conduitY) * 0.5, -- 3046
		7, -- 3046
		0, -- 3046
		-1, -- 3046
		1, -- 3046
		forkCol -- 3046
	) -- 3046
	local midConduitX = (spineX + trackX1) * 0.5 -- 3047
	local conduitGapHalf = 88 -- 3048
	if midConduitX - conduitGapHalf > spineX + 12 then -- 3048
		uiInkDraw:drawSegment( -- 3050
			Vec2(trackX1, conduitY), -- 3050
			Vec2(midConduitX + conduitGapHalf, conduitY), -- 3050
			1.1, -- 3050
			forkCol -- 3050
		) -- 3050
		uiInkDraw:drawSegment( -- 3051
			Vec2(midConduitX - conduitGapHalf, conduitY), -- 3051
			Vec2(spineX, conduitY), -- 3051
			1.1, -- 3051
			forkCol -- 3051
		) -- 3051
		drawChevron( -- 3052
			uiInkDraw, -- 3052
			(trackX1 + midConduitX + conduitGapHalf) * 0.5, -- 3052
			conduitY, -- 3052
			7, -- 3052
			-1, -- 3052
			0, -- 3052
			1, -- 3052
			forkCol -- 3052
		) -- 3052
		drawChevron( -- 3053
			uiInkDraw, -- 3053
			(spineX + midConduitX - conduitGapHalf) * 0.5, -- 3053
			conduitY, -- 3053
			7, -- 3053
			-1, -- 3053
			0, -- 3053
			1, -- 3053
			forkCol -- 3053
		) -- 3053
	else -- 3053
		uiInkDraw:drawSegment( -- 3055
			Vec2(trackX1, conduitY), -- 3055
			Vec2(spineX, conduitY), -- 3055
			1.1, -- 3055
			forkCol -- 3055
		) -- 3055
	end -- 3055
	texts:put( -- 3057
		"xs", -- 3057
		"城门 80% 血量分线", -- 3057
		midConduitX, -- 3057
		conduitY, -- 3057
		toColor(isGateHub and PALETTE.crimsonCore or PALETTE.rouge), -- 3057
		0.5, -- 3057
		0.5, -- 3057
		"Center", -- 3057
		1, -- 3057
		isGateHub and 0.98 or 0.86, -- 3057
		0.08 -- 3057
	) -- 3057
	drawDiamond( -- 3058
		uiInkDraw, -- 3058
		spineX, -- 3058
		conduitY, -- 3058
		4.2, -- 3058
		toColor(PALETTE.rouge, forkAlpha) -- 3058
	) -- 3058
	local soldierLineCol = toColor(PALETTE.cyan, soldierAlpha) -- 3061
	uiInkDraw:drawSegment( -- 3062
		Vec2(spineX, conduitY - 4), -- 3062
		Vec2(spineX, row1Y), -- 3062
		1.15, -- 3062
		soldierLineCol -- 3062
	) -- 3062
	uiInkDraw:drawSegment( -- 3063
		Vec2(spineX, row1Y), -- 3063
		Vec2(trackX1, row1Y), -- 3063
		1.15, -- 3063
		soldierLineCol -- 3063
	) -- 3063
	drawChevron( -- 3064
		uiInkDraw, -- 3064
		spineX + 18, -- 3064
		row1Y, -- 3064
		7, -- 3064
		1, -- 3064
		0, -- 3064
		1, -- 3064
		soldierLineCol -- 3064
	) -- 3064
	local childLineCol = toColor(PALETTE.amber, childAlpha) -- 3067
	uiInkDraw:drawSegment( -- 3068
		Vec2(spineX, row1Y - 2), -- 3068
		Vec2(spineX, row2Y), -- 3068
		1.15, -- 3068
		childLineCol -- 3068
	) -- 3068
	uiInkDraw:drawSegment( -- 3069
		Vec2(spineX, row2Y), -- 3069
		Vec2(trackX1, row2Y), -- 3069
		1.15, -- 3069
		childLineCol -- 3069
	) -- 3069
	drawChevron( -- 3070
		uiInkDraw, -- 3070
		spineX + 18, -- 3070
		row2Y, -- 3070
		7, -- 3070
		1, -- 3070
		0, -- 3070
		1, -- 3070
		childLineCol -- 3070
	) -- 3070
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 195 or (bothCleared and 165 or 105)) -- 3073
	drawDashedSegment( -- 3077
		uiInkDraw, -- 3077
		trackX1 + 12, -- 3077
		row1Y, -- 3077
		layout.joinX, -- 3077
		row1Y, -- 3077
		0.95, -- 3077
		museumLineCol, -- 3077
		5, -- 3077
		4 -- 3077
	) -- 3077
	drawDashedSegment( -- 3078
		uiInkDraw, -- 3078
		trackX1 + 12, -- 3078
		row2Y, -- 3078
		layout.joinX, -- 3078
		row2Y, -- 3078
		0.95, -- 3078
		museumLineCol, -- 3078
		5, -- 3078
		4 -- 3078
	) -- 3078
	drawDashedSegment( -- 3079
		uiInkDraw, -- 3079
		layout.joinX, -- 3079
		row1Y, -- 3079
		layout.joinX, -- 3079
		row2Y, -- 3079
		0.95, -- 3079
		museumLineCol, -- 3079
		5, -- 3079
		4 -- 3079
	) -- 3079
	drawDashedSegment( -- 3080
		uiInkDraw, -- 3080
		layout.joinX, -- 3080
		layout.museumY, -- 3080
		layout.museumX - 13, -- 3080
		layout.museumY, -- 3080
		0.95, -- 3080
		museumLineCol, -- 3080
		5, -- 3080
		4 -- 3080
	) -- 3080
	drawChevron( -- 3081
		uiInkDraw, -- 3081
		layout.museumX - 18, -- 3081
		layout.museumY, -- 3081
		6.5, -- 3081
		1, -- 3081
		0, -- 3081
		0.95, -- 3081
		museumLineCol -- 3081
	) -- 3081
	local i = 0 -- 3084
	do -- 3084
		i = 0 -- 3085
		while i < #CHAPTERS do -- 3085
			local st = layout.stations[i + 1] -- 3086
			local sx = st.x -- 3087
			local sy = st.y -- 3088
			local entry = CHAPTERS[i + 1] -- 3089
			local rt = themeOf(entry.room.key) -- 3090
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 3091
			local active = self.chapterSelected == i -- 3092
			local cleared = self:isEntryCleared(entry) -- 3093
			local isSess = self:isSessionChapter(entry) -- 3094
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 3095
			if isSess and not active then -- 3095
				uiArt:tryPlace( -- 3106
					"ink_enso_fine", -- 3106
					"chap_st_sess_" .. tostring(i), -- 3106
					sx, -- 3106
					sy, -- 3106
					24, -- 3106
					24, -- 3106
					{ -- 3106
						color = toColor(PALETTE.cyanCore), -- 3107
						opacity = 0.52 + 0.2 * math.sin(self.time * 3), -- 3107
						layer = 2 -- 3107
					} -- 3107
				) -- 3107
			end -- 3107
			if active then -- 3107
				fillRadialGlow( -- 3112
					uiGlow, -- 3112
					sx, -- 3112
					sy, -- 3112
					25, -- 3112
					25, -- 3112
					toColor(PALETTE.rouge, 38 * breathe), -- 3112
					Color(182, 58, 56, 0), -- 3112
					12 -- 3112
				) -- 3112
				uiArt:tryPlace( -- 3113
					"ink_enso_fine", -- 3113
					"chap_st_ring_" .. tostring(i), -- 3113
					sx, -- 3113
					sy, -- 3113
					31, -- 3113
					31, -- 3113
					{ -- 3113
						color = toColor(PALETTE.silkLine), -- 3114
						opacity = 0.82, -- 3114
						angle = self.time * 18, -- 3114
						layer = 3 -- 3114
					} -- 3114
				) -- 3114
				if entry.isHub or entry.isMuseum then -- 3114
					drawDiamond( -- 3117
						uiInkDraw, -- 3117
						sx, -- 3117
						sy, -- 3117
						8.5, -- 3117
						toColor(PALETTE.rouge, 245), -- 3117
						1.3, -- 3117
						toColor(PALETTE.textBright, 220) -- 3117
					) -- 3117
				else -- 3117
					drawBlossomDot( -- 3119
						uiInkDraw, -- 3119
						uiArt, -- 3119
						"chap_st_dot_" .. tostring(i), -- 3119
						sx, -- 3119
						sy, -- 3119
						16, -- 3119
						PALETTE.rouge, -- 3119
						0.98, -- 3119
						4 -- 3119
					) -- 3119
				end -- 3119
			elseif entry.isHub then -- 3119
				fillRadialGlow( -- 3122
					uiGlow, -- 3122
					sx, -- 3122
					sy, -- 3122
					18, -- 3122
					18, -- 3122
					toColor(PALETTE.rouge, 24 * breathe), -- 3122
					Color(182, 58, 56, 0), -- 3122
					10 -- 3122
				) -- 3122
				drawDiamond( -- 3123
					uiInkDraw, -- 3123
					sx, -- 3123
					sy, -- 3123
					8.2, -- 3123
					Color(26, 14, 18, 240), -- 3123
					1.4, -- 3123
					toColor(PALETTE.rouge, 235) -- 3123
				) -- 3123
				drawDiamond( -- 3124
					uiInkDraw, -- 3124
					sx, -- 3124
					sy, -- 3124
					3.6, -- 3124
					toColor(PALETTE.crimsonCore, 235) -- 3124
				) -- 3124
			elseif entry.isMuseum then -- 3124
				local hiddenNode = not self.archiveMuseumSeen -- 3126
				drawDiamond( -- 3127
					uiInkDraw, -- 3128
					sx, -- 3129
					sy, -- 3130
					8, -- 3131
					hiddenNode and Color(14, 18, 26, 225) or toColor(PALETTE.emerald, 195), -- 3132
					1.3, -- 3133
					toColor(baseCol, hiddenNode and (bothCleared and 225 or 175) or 235) -- 3134
				) -- 3134
				drawDiamond( -- 3136
					uiInkDraw, -- 3137
					sx, -- 3138
					sy, -- 3139
					3.2, -- 3140
					toColor(hiddenNode and (bothCleared and PALETTE.amberCore or PALETTE.amberDim) or PALETTE.textBright, hiddenNode and (bothCleared and 225 or 185) or 225) -- 3141
				) -- 3141
			elseif entry.isEnding then -- 3141
				if cleared then -- 3141
					fillRadialGlow( -- 3145
						uiGlow, -- 3145
						sx, -- 3145
						sy, -- 3145
						18, -- 3145
						18, -- 3145
						toColor(baseCol, 28 * breathe), -- 3145
						Color(baseCol.r, baseCol.g, baseCol.b, 0), -- 3145
						10 -- 3145
					) -- 3145
				end -- 3145
				uiArt:tryPlace( -- 3147
					"ink_enso_fine", -- 3147
					"chap_st_ring_" .. tostring(i), -- 3147
					sx, -- 3147
					sy, -- 3147
					21, -- 3147
					21, -- 3147
					{ -- 3147
						color = toColor(baseCol), -- 3148
						opacity = cleared and 0.94 or 0.72, -- 3148
						layer = 3 -- 3148
					} -- 3148
				) -- 3148
				drawDiamond( -- 3150
					uiInkDraw, -- 3151
					sx, -- 3152
					sy, -- 3153
					5.4, -- 3154
					cleared and toColor(baseCol, 240) or Color(16, 20, 30, 230), -- 3155
					1.1, -- 3156
					toColor(baseCol, 225) -- 3157
				) -- 3157
			else -- 3157
				uiArt:tryPlace( -- 3160
					"ink_enso_fine", -- 3160
					"chap_st_ring_" .. tostring(i), -- 3160
					sx, -- 3160
					sy, -- 3160
					17, -- 3160
					17, -- 3160
					{ -- 3160
						color = toColor(baseCol), -- 3161
						opacity = 0.82, -- 3161
						layer = 3 -- 3161
					} -- 3161
				) -- 3161
				drawBlossomDot( -- 3163
					uiInkDraw, -- 3163
					uiArt, -- 3163
					"chap_st_dot_" .. tostring(i), -- 3163
					sx, -- 3163
					sy, -- 3163
					7.5, -- 3163
					baseCol, -- 3163
					0.88, -- 3163
					4 -- 3163
				) -- 3163
			end -- 3163
			local labelY = entry.track == "common" and sy + 24 or sy - 23 -- 3167
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 3168
			texts:put( -- 3173
				"xs", -- 3173
				entryShortName, -- 3173
				sx, -- 3173
				labelY, -- 3173
				toColor(labelCol), -- 3173
				0.5, -- 3173
				0.5, -- 3173
				"Center", -- 3173
				0.8, -- 3173
				active and 1 or 0.88, -- 3173
				0.08 -- 3173
			) -- 3173
			if entry.isMuseum then -- 3173
				local subTag = self.archiveMuseumSeen and "可重温" or (bothCleared and "旧井可启" or "隐藏关卡") -- 3175
				texts:put( -- 3176
					"xs", -- 3176
					subTag, -- 3176
					sx, -- 3176
					sy + 22, -- 3176
					toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.amberDim)), -- 3176
					0.5, -- 3176
					0.5, -- 3176
					"Center", -- 3176
					0.4, -- 3176
					0.86, -- 3176
					0.06 -- 3176
				) -- 3176
			end -- 3176
			i = i + 1 -- 3085
		end -- 3085
	end -- 3085
	local backX = marginX -- 3180
	local backY = 34 + frame.safe.bottom * 0.45 -- 3181
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 3182
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 3183
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 3184
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 3185
	drawSilkKeycap( -- 3186
		uiInkDraw, -- 3186
		texts, -- 3186
		backX, -- 3186
		backY + 4, -- 3186
		48, -- 3186
		24, -- 3186
		chapBackTag, -- 3186
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 3186
		0.92, -- 3186
		backHover -- 3186
	) -- 3186
	texts:put( -- 3187
		"sm", -- 3187
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 3187
		backX + 60, -- 3187
		backY + 16, -- 3187
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 3187
		0, -- 3187
		0.5, -- 3187
		"Left", -- 3187
		1.8, -- 3187
		0.9, -- 3187
		0.08 -- 3187
	) -- 3187
	texts:put( -- 3188
		"xs", -- 3188
		chapFooter, -- 3188
		w - marginX, -- 3188
		backY + 16, -- 3188
		toColor(PALETTE.textDim), -- 3188
		1, -- 3188
		0.5, -- 3188
		"Right", -- 3188
		1, -- 3188
		0.76, -- 3188
		0.08 -- 3188
	) -- 3188
	if frame.click and backHover then -- 3188
		self:emitSound("back") -- 3191
		return back -- 3192
	end -- 3192
	local ____temp_12 -- 3195
	if frame.mode == "touch" then -- 3195
		____temp_12 = hitStation >= 0 and hitStation == prevSelected -- 3196
	else -- 3196
		____temp_12 = hitStation >= 0 -- 3197
	end -- 3197
	local stationConfirmed = ____temp_12 -- 3195
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 3195
		if museumHidden then -- 3195
			self.chapterMuseumConfirm = true -- 3200
			self.chapterMuseumConfirmSel = 1 -- 3201
			self:emitSound("confirm") -- 3202
			self:resetInput() -- 3203
			return {type = "none"} -- 3204
		end -- 3204
		self:emitSound("start") -- 3206
		return { -- 3207
			type = "jump", -- 3208
			roomIndex = activeEntry.roomIndex, -- 3209
			zoneIdx = activeEntry.zoneIdx, -- 3210
			route = activeEntry.route, -- 3211
			gatePreset = isGateHub and self.gatePreviewPreset or nil -- 3212
		} -- 3212
	end -- 3212
	return {type = "none"} -- 3215
end -- 2631
function MenuRenderer.prototype.drawChaptersPortrait(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3219
	if self.chapterMuseumConfirm then -- 3219
		local museumEntry = CHAPTERS[self.chapterSelected + 1] -- 3230
		if museumEntry == nil or not museumEntry.isMuseum then -- 3230
			self.chapterMuseumConfirm = false -- 3232
		else -- 3232
			local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 3234
			local hiddenMsg = bothCleared and "这是隐藏关卡，是否直接进入体验？" or "这是双结局隐藏关卡，是否直接进入体验？" -- 3235
			local hiddenSub = bothCleared and "也可从正式序章旧井触发 · 章节试玩不写入正式档案" or "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案" -- 3238
			local dlgRes = self:drawConfirmDialog( -- 3241
				frame, -- 3242
				uiDraw, -- 3243
				uiInkDraw, -- 3244
				uiArt, -- 3245
				texts, -- 3246
				w, -- 3247
				h, -- 3248
				"进入隐藏关卡", -- 3249
				hiddenMsg, -- 3250
				"进入隐藏关", -- 3251
				"暂不进入", -- 3252
				self.chapterMuseumConfirmSel, -- 3253
				function(sel) -- 3254
					self.chapterMuseumConfirmSel = sel -- 3255
				end, -- 3254
				hiddenSub -- 3257
			) -- 3257
			if dlgRes == "confirm" then -- 3257
				self.chapterMuseumConfirm = false -- 3260
				self:emitSound("start") -- 3261
				self:resetInput() -- 3262
				return {type = "jump", roomIndex = museumEntry.roomIndex, route = museumEntry.route} -- 3263
			end -- 3263
			if dlgRes == "cancel" then -- 3263
				self.chapterMuseumConfirm = false -- 3266
				self:emitSound("back") -- 3267
				self:resetInput() -- 3268
			end -- 3268
			return {type = "none"} -- 3270
		end -- 3270
	end -- 3270
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 3274
	if frame.back or frame.rightClick then -- 3274
		self:emitSound("back") -- 3276
		return back -- 3277
	end -- 3277
	local fr = computePortraitFrame(w, h, frame.safe) -- 3280
	local layout = computeChapterPortraitLayout(w, h, frame.safe) -- 3281
	local marginX = layout.marginX -- 3282
	local cx = w * 0.5 -- 3283
	local stationBoxes = {} -- 3284
	local s = 0 -- 3285
	do -- 3285
		s = 0 -- 3286
		while s < #layout.stations do -- 3286
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 3287
			s = s + 1 -- 3286
		end -- 3286
	end -- 3286
	local prevSelected = self.chapterSelected -- 3290
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 3291
	local keys = frame.keys -- 3292
	if frame.click and hitStation >= 0 then -- 3292
		self.chapterSelected = hitStation -- 3294
	elseif keys.left or keys.right or keys.up or keys.down then -- 3294
		self.chapterSelected = self:navigateChapterPortrait(self.chapterSelected, keys) -- 3296
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 3296
		local step = frame.wheelY > 0.1 and -1 or 1 -- 3298
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 3299
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 3299
		self.chapterSelected = hitStation -- 3301
	end -- 3301
	if self.chapterSelected ~= prevSelected then -- 3301
		local ____opt_13 = CHAPTERS[self.chapterSelected + 1] -- 3301
		if ____opt_13 and ____opt_13.isEnding then -- 3301
			self.lastEndingSelected = self.chapterSelected -- 3305
		end -- 3305
		self:emitSound("hover") -- 3307
	end -- 3307
	uiDraw:drawRect( -- 3310
		Rect(0, 0, w, h), -- 3310
		Color(10, 12, 19, 206) -- 3310
	) -- 3310
	local headerY = layout.headerY -- 3313
	texts:put( -- 3314
		"banner", -- 3314
		"选择章节", -- 3314
		marginX, -- 3314
		headerY, -- 3314
		toColor(PALETTE.textBright), -- 3314
		0, -- 3314
		0.5, -- 3314
		"Left", -- 3314
		3, -- 3314
		0.96, -- 3314
		0.1 -- 3314
	) -- 3314
	local badgeH = 22 -- 3315
	local badgeGap = 8 -- 3316
	local badgeW = math.min( -- 3317
		112, -- 3317
		math.floor((w - marginX * 2 - 186) / 2 - badgeGap * 0.5) -- 3317
	) -- 3317
	local badgeY = headerY - badgeH * 0.5 -- 3318
	local lampBadgeX = w - marginX - badgeW -- 3319
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 3320
	local function drawBadge(bx, label, cleared, col) -- 3321
		uiInkDraw:drawRect( -- 3322
			Rect(bx, badgeY, badgeW, badgeH), -- 3323
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 3324
			cleared and 1.1 or 0.7, -- 3325
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 3326
		) -- 3326
		local dotX = bx + 12 -- 3328
		local dotY = badgeY + badgeH * 0.5 -- 3329
		if cleared then -- 3329
			drawDiamond( -- 3331
				uiInkDraw, -- 3331
				dotX, -- 3331
				dotY, -- 3331
				4, -- 3331
				toColor(col, 240) -- 3331
			) -- 3331
		else -- 3331
			drawDiamond( -- 3333
				uiInkDraw, -- 3333
				dotX, -- 3333
				dotY, -- 3333
				3.8, -- 3333
				Color(0, 0, 0, 0), -- 3333
				1, -- 3333
				toColor(PALETTE.silkDim, 140) -- 3333
			) -- 3333
		end -- 3333
		texts:put( -- 3335
			"xs", -- 3335
			label, -- 3335
			bx + 22, -- 3335
			dotY, -- 3335
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 3335
			0, -- 3335
			0.5, -- 3335
			"Left", -- 3335
			0.8, -- 3335
			cleared and 0.96 or 0.72, -- 3335
			0.08 -- 3335
		) -- 3335
	end -- 3321
	if badgeW >= 66 then -- 3321
		drawBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan) -- 3338
		drawBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber) -- 3339
	end -- 3339
	drawHairline( -- 3341
		uiInkDraw, -- 3341
		uiArt, -- 3341
		"chap_top_line_p", -- 3341
		cx, -- 3341
		headerY - 24, -- 3341
		w - marginX * 2, -- 3341
		PALETTE.silkDim, -- 3341
		0.58, -- 3341
		true, -- 3341
		2 -- 3341
	) -- 3341
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 3343
	local activeRoom = activeEntry.room -- 3344
	local theme = themeOf(activeRoom.key) -- 3345
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 3346
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 3347
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 3348
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 3349
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 3350
	local museumHidden = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 3351
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素" -- 3352
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 3353
	local winX = layout.winX -- 3364
	local winY = layout.winY -- 3365
	local winW = layout.winW -- 3366
	local winH = layout.winH -- 3367
	local winBox = Rect(winX, winY, winW, winH) -- 3368
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 3369
	uiArt:tryPlace( -- 3370
		"ink_frame_mask", -- 3370
		"chap_win_shadow_p", -- 3370
		winX + winW * 0.5, -- 3370
		winY + winH * 0.5, -- 3370
		winW + 24, -- 3370
		winH + 20, -- 3370
		{ -- 3370
			color = toColor(PALETTE.inkVoid), -- 3371
			opacity = 0.88, -- 3371
			layer = -2 -- 3371
		} -- 3371
	) -- 3371
	local bgSlot = museumHidden and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key)) -- 3373
	local ____opt_15 = ASSET_SLOTS[bgSlot] -- 3373
	local slotAnchorY = ____opt_15 and ____opt_15.anchorY or 0 -- 3376
	local artH = winH - 8 -- 3377
	uiArt:tryPlace( -- 3378
		bgSlot, -- 3378
		"chap_win_art_p", -- 3378
		winX + winW * 0.5, -- 3378
		winY + 4 + artH * slotAnchorY, -- 3378
		winW - 8, -- 3378
		artH, -- 3378
		{opacity = museumHidden and 0.62 or 0.94, layer = -1} -- 3378
	) -- 3378
	fillVGradRect( -- 3381
		uiInkDraw, -- 3381
		winX, -- 3381
		winY, -- 3381
		winW, -- 3381
		48, -- 3381
		Color(10, 12, 19, 214), -- 3381
		Color(10, 12, 19, 0) -- 3381
	) -- 3381
	fillVGradRect( -- 3382
		uiInkDraw, -- 3382
		winX, -- 3382
		winY + winH - 40, -- 3382
		winW, -- 3382
		40, -- 3382
		Color(10, 12, 19, 0), -- 3382
		Color(10, 12, 19, 160) -- 3382
	) -- 3382
	fillHGradRect( -- 3383
		uiInkDraw, -- 3383
		winX, -- 3383
		winY, -- 3383
		26, -- 3383
		winH, -- 3383
		Color(10, 12, 19, 130), -- 3383
		Color(10, 12, 19, 0) -- 3383
	) -- 3383
	fillHGradRect( -- 3384
		uiInkDraw, -- 3384
		winX + winW - 26, -- 3384
		winY, -- 3384
		26, -- 3384
		winH, -- 3384
		Color(10, 12, 19, 0), -- 3384
		Color(10, 12, 19, 130) -- 3384
	) -- 3384
	drawFiligreeCorners( -- 3385
		uiInkDraw, -- 3385
		uiArt, -- 3385
		"chap_win_frame_p", -- 3385
		winX, -- 3385
		winY, -- 3385
		winW, -- 3385
		winH, -- 3385
		winHover and PALETTE.textBright or trackAccent, -- 3385
		winHover and 0.92 or 0.72, -- 3385
		26, -- 3385
		true, -- 3385
		3 -- 3385
	) -- 3385
	texts:put( -- 3386
		"xs", -- 3387
		((((activeEntry.actCodeOverride or theme.actCode) .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 3388
		winX + 16, -- 3389
		winY + winH - 18, -- 3390
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid), -- 3391
		0, -- 3392
		0.5, -- 3393
		"Left", -- 3394
		1.2, -- 3395
		0.94, -- 3396
		0.08 -- 3397
	) -- 3397
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 3399
	local isCleared = self:isEntryCleared(activeEntry) -- 3400
	local winStatusLabel = "" -- 3401
	local winStatusCol = PALETTE.silkLine -- 3402
	if isCurrentSess then -- 3402
		winStatusLabel = "当前存档" -- 3404
		winStatusCol = PALETTE.cyanCore -- 3405
	elseif museumHidden then -- 3405
		winStatusLabel = bothCleared and "旧井可启" or "隐藏关卡" -- 3407
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 3408
	elseif isCleared then -- 3408
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 3410
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 3411
	end -- 3411
	if winStatusLabel ~= "" then -- 3411
		local stW = math.max( -- 3414
			72, -- 3414
			visualTextWidth(winStatusLabel, 15) + 20 -- 3414
		) -- 3414
		local stX = winX + winW - stW - 12 -- 3415
		local stY = winY + winH - 40 -- 3416
		uiInkDraw:drawRect( -- 3417
			Rect(stX, stY, stW, 20), -- 3417
			Color(12, 16, 24, 210), -- 3417
			0.9, -- 3417
			toColor(winStatusCol, 200) -- 3417
		) -- 3417
		texts:put( -- 3418
			"xs", -- 3418
			winStatusLabel, -- 3418
			stX + stW * 0.5, -- 3418
			stY + 10, -- 3418
			toColor(winStatusCol), -- 3418
			0.5, -- 3418
			0.5, -- 3418
			"Center", -- 3418
			1, -- 3418
			0.96, -- 3418
			0.06 -- 3418
		) -- 3418
	end -- 3418
	local sep = " · " -- 3422
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 3423
	local titleY = layout.infoTitleY -- 3424
	if sIdx > 0 then -- 3424
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 3426
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 3427
		local xlW = visualTextWidth(leftPart, 44) + visualTextWidth(rightPart, 44) + 40 -- 3428
		local useXlFinal = xlW <= w - marginX * 2 -- 3429
		local bucket = useXlFinal and "xl" or "lg" -- 3430
		local size = useXlFinal and 44 or 28 -- 3431
		local lw = visualTextWidth(leftPart, size) -- 3432
		local dotGap = useXlFinal and 16 or 12 -- 3433
		texts:put( -- 3434
			bucket, -- 3434
			leftPart, -- 3434
			marginX, -- 3434
			titleY, -- 3434
			toColor(PALETTE.textBright), -- 3434
			0, -- 3434
			0.5, -- 3434
			"Left", -- 3434
			useXlFinal and 1.8 or 1.4, -- 3434
			1, -- 3434
			0.1 -- 3434
		) -- 3434
		drawBlossomDot( -- 3435
			uiInkDraw, -- 3435
			uiArt, -- 3435
			"chap_title_dot_p", -- 3435
			marginX + lw + dotGap, -- 3435
			titleY - 1, -- 3435
			useXlFinal and 10 or 8, -- 3435
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 3435
			0.92, -- 3435
			4 -- 3435
		) -- 3435
		texts:put( -- 3436
			bucket, -- 3436
			rightPart, -- 3436
			marginX + lw + dotGap * 2, -- 3436
			titleY, -- 3436
			toColor(PALETTE.textBright), -- 3436
			0, -- 3436
			0.5, -- 3436
			"Left", -- 3436
			useXlFinal and 1.8 or 1.4, -- 3436
			1, -- 3436
			0.1 -- 3436
		) -- 3436
	else -- 3436
		local useXl = visualTextWidth(activeTitleZh, 44) <= w - marginX * 2 -- 3438
		texts:put( -- 3439
			useXl and "xl" or "lg", -- 3439
			activeTitleZh, -- 3439
			marginX, -- 3439
			titleY, -- 3439
			toColor(PALETTE.textBright), -- 3439
			0, -- 3439
			0.5, -- 3439
			"Left", -- 3439
			1.8, -- 3439
			1, -- 3439
			0.1 -- 3439
		) -- 3439
	end -- 3439
	texts:put( -- 3441
		"xs", -- 3441
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 3441
		marginX, -- 3441
		layout.infoVolY, -- 3441
		toColor(trackAccent), -- 3441
		0, -- 3441
		0.5, -- 3441
		"Left", -- 3441
		1.6, -- 3441
		0.95, -- 3441
		0.08 -- 3441
	) -- 3441
	local displayWhisper = museumHidden and (bothCleared and "双结局已成，序章旧井微光已现，亦可由此入关。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 3443
	texts:put( -- 3446
		"sm", -- 3446
		fitVisualText(displayWhisper, w - marginX * 2, 18), -- 3446
		marginX, -- 3446
		layout.infoWhisperY, -- 3446
		toColor(PALETTE.textMid), -- 3446
		0, -- 3446
		0.5, -- 3446
		"Left", -- 3446
		0.6, -- 3446
		0.95, -- 3446
		0.08 -- 3446
	) -- 3446
	local ruleText = activeEntry.ruleHint or "" -- 3448
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 3449
	if activeEntry.isMuseum then -- 3449
		if self.archiveMuseumSeen then -- 3449
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 3458
			ruleCol = PALETTE.emerald -- 3459
		elseif bothCleared then -- 3459
			ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。" -- 3461
			ruleCol = PALETTE.amber -- 3462
		else -- 3462
			ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。" -- 3464
			ruleCol = PALETTE.amberDim -- 3465
		end -- 3465
	end -- 3465
	if ruleText ~= "" then -- 3465
		texts:put( -- 3469
			"xs", -- 3469
			fitVisualText(ruleText, w - marginX * 2, 15), -- 3469
			marginX, -- 3469
			layout.infoRuleY, -- 3469
			toColor(ruleCol), -- 3469
			0, -- 3469
			0.5, -- 3469
			"Left", -- 3469
			0.4, -- 3469
			0.94, -- 3469
			0.08 -- 3469
		) -- 3469
	end -- 3469
	local rowH = layout.rowH -- 3473
	local rowsTop = layout.rowY[1] + rowH * 0.5 -- 3474
	local rowsBottom = layout.rowY[9] - rowH * 0.5 -- 3475
	drawSilkVeil( -- 3476
		uiDraw, -- 3476
		uiArt, -- 3476
		"chap_list_veil_p", -- 3476
		cx, -- 3476
		(rowsTop + rowsBottom) * 0.5, -- 3476
		w - marginX * 0.6, -- 3476
		rowsTop - rowsBottom + 10, -- 3476
		PALETTE.inkWash, -- 3476
		0.62, -- 3476
		-2 -- 3476
	) -- 3476
	drawHairline( -- 3477
		uiInkDraw, -- 3477
		uiArt, -- 3477
		"chap_list_top_p", -- 3477
		cx, -- 3477
		rowsTop + 2, -- 3477
		w - marginX * 1.2, -- 3477
		PALETTE.silkDim, -- 3477
		0.3, -- 3477
		false, -- 3477
		1 -- 3477
	) -- 3477
	drawHairline( -- 3478
		uiInkDraw, -- 3478
		uiArt, -- 3478
		"chap_list_bot_p", -- 3478
		cx, -- 3478
		rowsBottom - 2, -- 3478
		w - marginX * 1.2, -- 3478
		PALETTE.silkDim, -- 3478
		0.3, -- 3478
		false, -- 3478
		1 -- 3478
	) -- 3478
	local halfW = layout.halfW -- 3480
	local function nodeXOf(idx) -- 3481
		local entry = CHAPTERS[idx + 1] -- 3482
		local col = entry.col -- 3483
		if entry.track == "child" then -- 3483
			return marginX + halfW + 16 + col * 6 -- 3485
		end -- 3485
		return marginX + 16 + col * 6 -- 3487
	end -- 3481
	local li = 0 -- 3490
	do -- 3490
		li = 0 -- 3491
		while li < 3 do -- 3491
			uiInkDraw:drawSegment( -- 3492
				Vec2( -- 3493
					nodeXOf(li), -- 3493
					layout.rowY[li + 1] - 4 -- 3493
				), -- 3493
				Vec2( -- 3494
					nodeXOf(li + 1), -- 3494
					layout.rowY[li + 1 + 1] + 4 -- 3494
				), -- 3494
				1, -- 3495
				toColor(PALETTE.silkLine, 150) -- 3496
			) -- 3496
			li = li + 1 -- 3491
		end -- 3491
	end -- 3491
	uiInkDraw:drawSegment( -- 3499
		Vec2( -- 3499
			nodeXOf(3), -- 3499
			layout.rowY[4] - 4 -- 3499
		), -- 3499
		Vec2( -- 3499
			nodeXOf(4), -- 3499
			layout.rowY[5] + 6 -- 3499
		), -- 3499
		1, -- 3499
		toColor(PALETTE.rouge, 165) -- 3499
	) -- 3499
	uiInkDraw:drawSegment( -- 3500
		Vec2( -- 3500
			nodeXOf(3), -- 3500
			layout.rowY[4] - 4 -- 3500
		), -- 3500
		Vec2( -- 3500
			nodeXOf(8), -- 3500
			layout.rowY[5] + 6 -- 3500
		), -- 3500
		1, -- 3500
		toColor(PALETTE.rouge, 165) -- 3500
	) -- 3500
	do -- 3500
		li = 4 -- 3501
		while li < 7 do -- 3501
			uiInkDraw:drawSegment( -- 3502
				Vec2( -- 3502
					nodeXOf(li), -- 3502
					layout.rowY[li + 1] - 4 -- 3502
				), -- 3502
				Vec2( -- 3502
					nodeXOf(li + 1), -- 3502
					layout.rowY[li + 1 + 1] + 4 -- 3502
				), -- 3502
				1, -- 3502
				toColor(PALETTE.cyan, 155) -- 3502
			) -- 3502
			li = li + 1 -- 3501
		end -- 3501
	end -- 3501
	do -- 3501
		li = 8 -- 3504
		while li < 11 do -- 3504
			uiInkDraw:drawSegment( -- 3505
				Vec2( -- 3505
					nodeXOf(li), -- 3505
					layout.rowY[li - 4 + 1] - 4 -- 3505
				), -- 3505
				Vec2( -- 3505
					nodeXOf(li + 1), -- 3505
					layout.rowY[li - 3 + 1] + 4 -- 3505
				), -- 3505
				1, -- 3505
				toColor(PALETTE.amber, 155) -- 3505
			) -- 3505
			li = li + 1 -- 3504
		end -- 3504
	end -- 3504
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 185 or (bothCleared and 160 or 105)) -- 3507
	drawDashedSegment( -- 3511
		uiInkDraw, -- 3511
		nodeXOf(7), -- 3511
		layout.rowY[8] - 6, -- 3511
		nodeXOf(12), -- 3511
		layout.rowY[9] + 6, -- 3511
		0.9, -- 3511
		museumLineCol, -- 3511
		5, -- 3511
		4 -- 3511
	) -- 3511
	drawDashedSegment( -- 3512
		uiInkDraw, -- 3512
		nodeXOf(11), -- 3512
		layout.rowY[8] - 6, -- 3512
		nodeXOf(12), -- 3512
		layout.rowY[9] + 6, -- 3512
		0.9, -- 3512
		museumLineCol, -- 3512
		5, -- 3512
		4 -- 3512
	) -- 3512
	do -- 3512
		li = 0 -- 3514
		while li < #CHAPTERS do -- 3514
			local entry = CHAPTERS[li + 1] -- 3515
			local rowIdx = (entry.track == "soldier" or entry.track == "child") and 4 + math.min( -- 3516
				3, -- 3517
				math.floor(entry.col / 2) -- 3517
			) or (entry.track == "extra" and 8 or math.min( -- 3517
				3, -- 3518
				math.floor(entry.col / 2) -- 3518
			)) -- 3518
			local rowCy = layout.rowY[rowIdx + 1] -- 3519
			local nx = nodeXOf(li) -- 3520
			local active = self.chapterSelected == li -- 3521
			local cleared = self:isEntryCleared(entry) -- 3522
			local isSess = self:isSessionChapter(entry) -- 3523
			local rt = themeOf(entry.room.key) -- 3524
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 3525
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 3526
			local rowBoxX = entry.track == "child" and marginX + halfW or marginX -- 3535
			local rowBoxW = (entry.track == "soldier" or entry.track == "child") and halfW or w - marginX * 2 -- 3536
			if active then -- 3536
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 3538
				drawSilkRibbon( -- 3539
					uiDraw, -- 3539
					uiArt, -- 3539
					"chap_row_rib_p_" .. tostring(li), -- 3539
					rowBoxX + rowBoxW * 0.5, -- 3539
					rowCy, -- 3539
					rowBoxW - 6, -- 3539
					rowH - 4, -- 3539
					PALETTE.rougeSoft, -- 3539
					0.36 * breathe, -- 3539
					0 -- 3539
				) -- 3539
				fillRadialGlow( -- 3540
					uiGlow, -- 3540
					nx, -- 3540
					rowCy, -- 3540
					20, -- 3540
					16, -- 3540
					toColor(PALETTE.rouge, 34 * breathe), -- 3540
					Color(182, 58, 56, 0), -- 3540
					10 -- 3540
				) -- 3540
			end -- 3540
			if entry.isHub or entry.isMuseum then -- 3540
				drawDiamond( -- 3543
					uiInkDraw, -- 3543
					nx, -- 3543
					rowCy, -- 3543
					active and 7.5 or 6, -- 3543
					toColor(baseCol, active and 245 or 205), -- 3543
					1.1, -- 3543
					toColor(active and PALETTE.textBright or baseCol, 220) -- 3543
				) -- 3543
			elseif active then -- 3543
				drawBlossomDot( -- 3545
					uiInkDraw, -- 3545
					uiArt, -- 3545
					"chap_row_dot_p_" .. tostring(li), -- 3545
					nx, -- 3545
					rowCy, -- 3545
					15, -- 3545
					PALETTE.rouge, -- 3545
					0.98, -- 3545
					4 -- 3545
				) -- 3545
			else -- 3545
				drawBlossomDot( -- 3547
					uiInkDraw, -- 3547
					uiArt, -- 3547
					"chap_row_dot_p_" .. tostring(li), -- 3547
					nx, -- 3547
					rowCy, -- 3547
					9, -- 3547
					baseCol, -- 3547
					isSess and 0.94 or 0.74, -- 3547
					4 -- 3547
				) -- 3547
			end -- 3547
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 3549
			texts:put( -- 3554
				active and "md" or "sm", -- 3555
				entryShortName, -- 3556
				nx + 18, -- 3557
				rowCy, -- 3558
				toColor(labelCol), -- 3559
				0, -- 3560
				0.5, -- 3561
				"Left", -- 3562
				0.8, -- 3563
				active and 1 or 0.88, -- 3564
				0.08 -- 3565
			) -- 3565
			local stLabel = "" -- 3568
			local stCol = PALETTE.textDim -- 3569
			if isSess then -- 3569
				stLabel = "当前" -- 3571
				stCol = PALETTE.cyanCore -- 3572
			elseif entry.isMuseum and not self.archiveMuseumSeen then -- 3572
				stLabel = bothCleared and "可启" or "隐藏" -- 3574
				stCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 3575
			elseif cleared then -- 3575
				stLabel = "已通" -- 3577
				stCol = entry.track == "soldier" and PALETTE.cyan or PALETTE.amber -- 3578
			end -- 3578
			if stLabel ~= "" then -- 3578
				texts:put( -- 3581
					"xs", -- 3581
					stLabel, -- 3581
					rowBoxX + rowBoxW - 12, -- 3581
					rowCy, -- 3581
					toColor(stCol), -- 3581
					1, -- 3581
					0.5, -- 3581
					"Right", -- 3581
					0.4, -- 3581
					0.9, -- 3581
					0.06 -- 3581
				) -- 3581
			end -- 3581
			li = li + 1 -- 3514
		end -- 3514
	end -- 3514
	local baseY = fr.bottomY + 6 -- 3586
	local actionTop = baseY + layout.actionH -- 3587
	drawHairline( -- 3588
		uiInkDraw, -- 3588
		uiArt, -- 3588
		"chap_action_line_p", -- 3588
		cx, -- 3588
		actionTop, -- 3588
		w - marginX * 1.2, -- 3588
		PALETTE.silkDim, -- 3588
		0.32, -- 3588
		false, -- 3588
		1 -- 3588
	) -- 3588
	local isGateHub = activeEntry.isHub == true -- 3589
	local goH = 44 -- 3590
	local backAreaW = 116 -- 3591
	local goW = w - marginX * 2 - backAreaW - 10 -- 3592
	local goY = baseY + 10 -- 3593
	local goBox = Rect(marginX, goY, goW, goH) -- 3594
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 3595
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 3596
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 3597
	local goLabel = museumHidden and "进入隐藏关" or (activeEntry.isMuseum and "重温西厅" or "入此卷章") -- 3598
	local goRibCol = museumHidden and (goHover and PALETTE.amber or PALETTE.amberDim) or (goHover and PALETTE.rouge or PALETTE.rougeSoft) -- 3599
	drawSilkRibbon( -- 3602
		uiDraw, -- 3602
		uiArt, -- 3602
		"chap_go_rib_p", -- 3602
		marginX + goW * 0.5, -- 3602
		goY + goH * 0.5, -- 3602
		goW - 6, -- 3602
		goH - 4, -- 3602
		goRibCol, -- 3602
		(goHover and 0.66 or 0.44) * breathe, -- 3602
		0 -- 3602
	) -- 3602
	drawBlossomDot( -- 3603
		uiInkDraw, -- 3603
		uiArt, -- 3603
		"chap_go_dot_p", -- 3603
		marginX + 16, -- 3603
		goY + goH * 0.5, -- 3603
		13, -- 3603
		museumHidden and PALETTE.amber or PALETTE.rouge, -- 3603
		0.96, -- 3603
		4 -- 3603
	) -- 3603
	texts:put( -- 3604
		"md", -- 3604
		goLabel, -- 3604
		marginX + 34, -- 3604
		goY + goH * 0.5, -- 3604
		toColor(PALETTE.textBright), -- 3604
		0, -- 3604
		0.5, -- 3604
		"Left", -- 3604
		3, -- 3604
		1, -- 3604
		0.1 -- 3604
	) -- 3604
	texts:put( -- 3605
		"xs", -- 3605
		chapConfirmTag, -- 3605
		marginX + 34 + visualTextWidth(goLabel, 21) + 14, -- 3605
		goY + goH * 0.5, -- 3605
		toColor(PALETTE.textDim), -- 3605
		0, -- 3605
		0.5, -- 3605
		"Left", -- 3605
		1, -- 3605
		0.82, -- 3605
		0.08 -- 3605
	) -- 3605
	local backKeyW = frame.mode == "touch" and 54 or 46 -- 3607
	local backKeyX = w - marginX - backAreaW -- 3608
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 3609
	local backY = goY + 10 -- 3610
	local backBox = Rect(backKeyX - 6, goY - 4, backAreaW, goH + 8) -- 3611
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 3612
	drawSilkKeycap( -- 3613
		uiInkDraw, -- 3613
		texts, -- 3613
		backKeyX, -- 3613
		backY, -- 3613
		backKeyW, -- 3613
		24, -- 3613
		chapBackTag, -- 3613
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 3613
		0.92, -- 3613
		backHover -- 3613
	) -- 3613
	texts:put( -- 3614
		"xs", -- 3614
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 3614
		backKeyX + backKeyW + 8, -- 3614
		backY + 12, -- 3614
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 3614
		0, -- 3614
		0.5, -- 3614
		"Left", -- 3614
		0.8, -- 3614
		0.88, -- 3614
		0.08 -- 3614
	) -- 3614
	local presetClicked = false -- 3616
	if isGateHub then -- 3616
		local presetY = goY + goH + 10 -- 3618
		local presetH = 30 -- 3619
		local pillGap = 10 -- 3620
		local lblW = 64 -- 3621
		local pillW = math.max( -- 3622
			120, -- 3622
			math.floor((w - marginX * 2 - lblW - pillGap - 6) / 2) -- 3622
		) -- 3622
		local pill0X = marginX + lblW + 6 -- 3623
		local pill1X = pill0X + pillW + pillGap -- 3624
		local pillBoxes = { -- 3625
			Rect(pill0X, presetY, pillW, presetH), -- 3625
			Rect(pill1X, presetY, pillW, presetH) -- 3625
		} -- 3625
		texts:put( -- 3626
			"xs", -- 3626
			"起手血量", -- 3626
			marginX, -- 3626
			presetY + presetH * 0.5, -- 3626
			toColor(PALETTE.textMid), -- 3626
			0, -- 3626
			0.5, -- 3626
			"Left", -- 3626
			0.6, -- 3626
			0.9, -- 3626
			0.08 -- 3626
		) -- 3626
		if frame.prevTab or frame.nextTab then -- 3626
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 3628
			self:emitSound("toggle") -- 3629
		end -- 3629
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 3631
		if hitPreset >= 0 then -- 3631
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 3633
			if self.gatePreviewPreset ~= nextPreset then -- 3633
				self.gatePreviewPreset = nextPreset -- 3635
				self:emitSound("toggle") -- 3636
			end -- 3636
			presetClicked = true -- 3638
		end -- 3638
		local function drawPill(box, label, selected, col) -- 3640
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 3641
			uiInkDraw:drawRect( -- 3642
				box, -- 3643
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 3644
				selected and 1.3 or 0.8, -- 3645
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 3646
			) -- 3646
			texts:put( -- 3648
				"xs", -- 3648
				label, -- 3648
				box.x + box.width * 0.5, -- 3648
				box.y + box.height * 0.5, -- 3648
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 3648
				0.5, -- 3648
				0.5, -- 3648
				"Center", -- 3648
				0.4, -- 3648
				selected and 1 or 0.8, -- 3648
				0.08 -- 3648
			) -- 3648
		end -- 3640
		drawPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan) -- 3650
		drawPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber) -- 3651
	else -- 3651
		local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 3653
		texts:put( -- 3656
			"xs", -- 3656
			previewHint, -- 3656
			marginX, -- 3656
			goY + goH + 18, -- 3656
			toColor(PALETTE.textDim), -- 3656
			0, -- 3656
			0.5, -- 3656
			"Left", -- 3656
			0.6, -- 3656
			0.78, -- 3656
			0.08 -- 3656
		) -- 3656
	end -- 3656
	if frame.click and backHover then -- 3656
		self:emitSound("back") -- 3660
		return back -- 3661
	end -- 3661
	local ____temp_17 -- 3663
	if frame.mode == "touch" then -- 3663
		____temp_17 = hitStation >= 0 and hitStation == prevSelected -- 3664
	else -- 3664
		____temp_17 = hitStation >= 0 -- 3665
	end -- 3665
	local stationConfirmed = ____temp_17 -- 3663
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 3663
		if museumHidden then -- 3663
			self.chapterMuseumConfirm = true -- 3668
			self.chapterMuseumConfirmSel = 1 -- 3669
			self:emitSound("confirm") -- 3670
			self:resetInput() -- 3671
			return {type = "none"} -- 3672
		end -- 3672
		self:emitSound("start") -- 3674
		return { -- 3675
			type = "jump", -- 3676
			roomIndex = activeEntry.roomIndex, -- 3677
			zoneIdx = activeEntry.zoneIdx, -- 3678
			route = activeEntry.route, -- 3679
			gatePreset = isGateHub and self.gatePreviewPreset or nil -- 3680
		} -- 3680
	end -- 3680
	return {type = "none"} -- 3683
end -- 3219
function MenuRenderer.prototype.drawControls(self, dt, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, backLabel, canLaunchStage, allowReloadCheatSheet) -- 3687
	if backLabel == nil then -- 3687
		backLabel = "返回标题" -- 3697
	end -- 3697
	if canLaunchStage == nil then -- 3697
		canLaunchStage = true -- 3698
	end -- 3698
	if allowReloadCheatSheet == nil then -- 3698
		allowReloadCheatSheet = false -- 3699
	end -- 3699
	self.tutorialBook.modeTab = self.controlsTab -- 3701
	self.tutorialBook.modeTabManual = self.controlsTabManual -- 3702
	local res = self.tutorialBook:updateAndDraw( -- 3703
		{ -- 3704
			dt = dt, -- 3705
			left = frame.keys.left, -- 3706
			right = frame.keys.right, -- 3707
			up = frame.keys.up, -- 3708
			down = frame.keys.down, -- 3709
			confirm = frame.keys.confirm, -- 3710
			back = frame.back, -- 3711
			prevTab = frame.prevTab, -- 3712
			nextTab = frame.nextTab, -- 3713
			click = frame.click, -- 3714
			rightClick = frame.rightClick, -- 3715
			inside = frame.inside, -- 3716
			pointer = frame.pointer, -- 3717
			wheelY = frame.wheelY, -- 3718
			swipeLeft = frame.swipeLeft, -- 3719
			swipeRight = frame.swipeRight, -- 3720
			mode = frame.mode, -- 3721
			layout = frame.layout, -- 3722
			safe = frame.safe, -- 3723
			allowReloadCheatSheet = allowReloadCheatSheet -- 3724
		}, -- 3724
		uiDraw, -- 3726
		uiInkDraw, -- 3727
		uiArt, -- 3728
		uiGlow, -- 3729
		texts, -- 3730
		w, -- 3731
		h, -- 3732
		canLaunchStage, -- 3733
		backLabel, -- 3734
		function(kind) return self:emitSound(kind) end -- 3735
	) -- 3735
	self.controlsTab = self.tutorialBook.modeTab -- 3737
	self.controlsTabManual = self.tutorialBook.modeTabManual -- 3738
	if res == "back" then -- 3738
		return {type = "backTitle"} -- 3740
	end -- 3740
	if res == "startTutorial" then -- 3740
		return {type = "startTutorial"} -- 3743
	end -- 3743
	return {type = "none"} -- 3745
end -- 3687
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, allowClearAll) -- 3749
	if allowClearAll == nil then -- 3749
		allowClearAll = false -- 3759
	end -- 3759
	if self.settingsClearConfirm then -- 3759
		return self:drawSettingsClearConfirm( -- 3762
			frame, -- 3762
			uiDraw, -- 3762
			uiInkDraw, -- 3762
			uiArt, -- 3762
			texts, -- 3762
			w, -- 3762
			h -- 3762
		) -- 3762
	end -- 3762
	if frame.back then -- 3762
		self:emitSound("back") -- 3765
		return true -- 3766
	end -- 3766
	local target = getActiveTarget() -- 3769
	local rows = __TS__ArraySlice(target:settingsRows()) -- 3770
	if allowClearAll then -- 3770
		local backIdx = __TS__ArrayFindIndex( -- 3773
			rows, -- 3773
			function(____, r) return r.id == "back" end -- 3773
		) -- 3773
		local clearRow = {id = "clearSaves", title = "清除全部存档"} -- 3774
		if backIdx >= 0 then -- 3774
			__TS__ArraySplice(rows, backIdx, 0, clearRow) -- 3776
		else -- 3776
			rows[#rows + 1] = clearRow -- 3778
		end -- 3778
	end -- 3778
	local function isActionRow(id) -- 3781
		return id == "back" or id == "clearSaves" -- 3781
	end -- 3781
	local s = input.settings -- 3782
	if self.settingsSelected >= #rows then -- 3782
		self.settingsSelected = 0 -- 3784
	end -- 3784
	uiDraw:drawRect( -- 3787
		Rect(0, 0, w, h), -- 3787
		Color(10, 12, 19, 206) -- 3787
	) -- 3787
	local portrait = isPortraitCanvas(w, h) -- 3789
	local pfr = computePortraitFrame(w, h, frame.safe) -- 3790
	local marginX = portrait and pfr.marginX or math.max( -- 3791
		96, -- 3791
		56 + math.max(frame.safe.left, frame.safe.right) -- 3791
	) -- 3791
	local topHeadY = portrait and pfr.topY or h - 52 - frame.safe.top * 0.35 -- 3792
	local topLineY = topHeadY - (portrait and 52 or 28) -- 3793
	texts:put( -- 3794
		portrait and "lg" or "banner", -- 3794
		target:settingsHeaderTitle(), -- 3794
		marginX, -- 3794
		topHeadY, -- 3794
		toColor(PALETTE.textBright), -- 3794
		0, -- 3794
		0.5, -- 3794
		"Left", -- 3794
		4, -- 3794
		0.96, -- 3794
		0.1 -- 3794
	) -- 3794
	local curSummary = target:settingsHeaderSummary(input.inputMode, s) -- 3795
	if portrait then -- 3795
		texts:put( -- 3797
			"xs", -- 3797
			fitVisualText(curSummary, w - marginX * 2, 15), -- 3797
			marginX, -- 3797
			topHeadY - 30, -- 3797
			toColor(PALETTE.amberCore), -- 3797
			0, -- 3797
			0.5, -- 3797
			"Left", -- 3797
			1.2, -- 3797
			0.88, -- 3797
			0.08 -- 3797
		) -- 3797
	else -- 3797
		texts:put( -- 3799
			"xs", -- 3799
			curSummary, -- 3799
			marginX + 224, -- 3799
			topHeadY - 4, -- 3799
			toColor(PALETTE.amberCore), -- 3799
			0, -- 3799
			0.5, -- 3799
			"Left", -- 3799
			1.4, -- 3799
			0.88, -- 3799
			0.08 -- 3799
		) -- 3799
	end -- 3799
	drawHairline( -- 3801
		uiInkDraw, -- 3801
		uiArt, -- 3801
		"set_top_line", -- 3801
		w * 0.5, -- 3801
		topLineY, -- 3801
		w - marginX * 2, -- 3801
		PALETTE.silkDim, -- 3801
		0.6, -- 3801
		true, -- 3801
		2 -- 3801
	) -- 3801
	local panelW = portrait and w - marginX * 2 or math.min(760, w - marginX * 2) -- 3803
	local panelX = (w - panelW) * 0.5 -- 3804
	local touchRows = frame.mode == "touch" -- 3805
	local baseRowH = portrait and 46 or (touchRows and 38 or 34) -- 3806
	local defaultStep = portrait and 56 or (#rows <= 6 and 48 or (touchRows and 41 or 39)) -- 3807
	local topListY = topLineY - (portrait and 14 or 12) -- 3809
	local footerClearY = portrait and pfr.bottomY + 34 or 42 + frame.safe.bottom * 0.45 + 22 -- 3810
	local availListH = math.max(140, topListY - footerClearY) -- 3813
	local rowStep = #rows > 0 and math.min( -- 3814
		defaultStep, -- 3815
		math.floor(availListH / #rows) -- 3815
	) or defaultStep -- 3815
	local rowH = math.min( -- 3817
		baseRowH, -- 3817
		math.max(portrait and 32 or 25, rowStep - (portrait and 6 or 4)) -- 3817
	) -- 3817
	local listSlack = portrait and math.max(0, availListH - rowStep * #rows) or 0 -- 3818
	local firstY = topListY - rowH - math.floor(listSlack * 0.12) -- 3819
	local boxes = {} -- 3821
	local i = 0 -- 3822
	do -- 3822
		i = 0 -- 3823
		while i < #rows do -- 3823
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 3824
			i = i + 1 -- 3823
		end -- 3823
	end -- 3823
	local decMinX = portrait and panelX + panelW - 118 or panelX + panelW - (touchRows and 286 or 210) -- 3827
	local incMinX = portrait and panelX + panelW - 62 or panelX + panelW - (touchRows and 145 or 96) -- 3830
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 3833
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and not isActionRow(rows[hoverRow + 1].id) -- 3834
	local prevSetSel = self.settingsSelected -- 3835
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 3836
	if self.settingsSelected ~= prevSetSel then -- 3836
		self:emitSound("hover") -- 3838
	end -- 3838
	local function applyDelta(rowId, delta) -- 3841
		if rowId == "clearSaves" then -- 3841
			self.settingsClearConfirm = true -- 3843
			self.settingsClearSel = 1 -- 3844
			self:emitSound("confirm") -- 3845
			self:resetInput() -- 3846
			return false -- 3847
		end -- 3847
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 3849
		if res == "back" then -- 3849
			self:emitSound("back") -- 3851
			return true -- 3852
		end -- 3852
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 3852
			self:onAudioSettingsChanged(input) -- 3855
		end -- 3855
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 3855
			self:onAssistSettingsChanged(input) -- 3858
		end -- 3858
		if res == "control" and self.onControlSettingsChanged ~= nil then -- 3858
			self:onControlSettingsChanged(input, rowId) -- 3861
		end -- 3861
		if res == "viewport" and self.onViewportSettingsChanged ~= nil then -- 3861
			self:onViewportSettingsChanged(input) -- 3864
		end -- 3864
		if res == "display" then -- 3864
			if self.onToggleFullscreen ~= nil then -- 3864
				self:onToggleFullscreen() -- 3868
			elseif canToggleFullscreen() then -- 3868
				do -- 3868
					pcall(function() -- 3868
						App.fullScreen = not App.fullScreen -- 3871
					end) -- 3871
				end -- 3871
			end -- 3871
		end -- 3871
		if res ~= "none" then -- 3871
			self:emitSound("toggle") -- 3878
		end -- 3878
		return false -- 3880
	end -- 3841
	do -- 3841
		i = 0 -- 3883
		while i < #rows do -- 3883
			local row = rows[i + 1] -- 3884
			local box = boxes[i + 1] -- 3885
			local cy = box.y + box.height * 0.5 -- 3886
			local active = self.settingsSelected == i -- 3887
			local valBucket = portrait and "sm" or "sm" -- 3889
			local signBucket = portrait and "xs" or "sm" -- 3890
			if active then -- 3890
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 3893
				drawSilkRibbon( -- 3894
					uiDraw, -- 3894
					uiArt, -- 3894
					"set_rib_" .. tostring(i), -- 3894
					panelX + panelW * 0.5, -- 3894
					cy, -- 3894
					panelW + 24, -- 3894
					rowH, -- 3894
					PALETTE.rougeSoft, -- 3894
					0.48 * breathe, -- 3894
					0 -- 3894
				) -- 3894
				drawHairline( -- 3895
					uiInkDraw, -- 3895
					uiArt, -- 3895
					"set_line_" .. tostring(i), -- 3895
					panelX + panelW * 0.5, -- 3895
					box.y + 3, -- 3895
					panelW - 24, -- 3895
					PALETTE.silkLine, -- 3895
					0.42 * breathe, -- 3895
					false, -- 3895
					2 -- 3895
				) -- 3895
				drawBlossomDot( -- 3896
					uiInkDraw, -- 3896
					uiArt, -- 3896
					"set_dot_" .. tostring(i), -- 3896
					panelX + 18, -- 3896
					cy, -- 3896
					14, -- 3896
					PALETTE.rouge, -- 3896
					0.96, -- 3896
					4 -- 3896
				) -- 3896
				fillRadialGlow( -- 3897
					uiGlow, -- 3897
					panelX + 18, -- 3897
					cy, -- 3897
					20, -- 3897
					14, -- 3897
					toColor(PALETTE.rouge, 24 * breathe), -- 3897
					Color(182, 58, 56, 0), -- 3897
					10 -- 3897
				) -- 3897
			else -- 3897
				drawBlossomDot( -- 3899
					uiInkDraw, -- 3899
					uiArt, -- 3899
					"set_dot_" .. tostring(i), -- 3899
					panelX + 18, -- 3899
					cy, -- 3899
					7, -- 3899
					PALETTE.silkDim, -- 3899
					0.42, -- 3899
					3 -- 3899
				) -- 3899
			end -- 3899
			local titleMaxW = portrait and panelW - 268 or panelW -- 3902
			local rowTitle = portrait and row.id == "aspectMode" and row.title .. "（横屏）" or row.title -- 3903
			texts:put( -- 3904
				"sm", -- 3905
				portrait and fitVisualText(rowTitle, titleMaxW, 18) or rowTitle, -- 3906
				panelX + (portrait and 22 or 42), -- 3907
				cy, -- 3908
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 3909
				0, -- 3910
				0.5, -- 3911
				"Left", -- 3912
				active and 2.4 or 1.6, -- 3913
				active and 1 or 0.88, -- 3914
				0.08 -- 3915
			) -- 3915
			if row.id == "clearSaves" then -- 3915
				local btnCol = (active or hoverRow == i) and PALETTE.rouge or PALETTE.textDim -- 3920
				texts:put( -- 3921
					valBucket, -- 3921
					"清除", -- 3921
					panelX + panelW - (portrait and 16 or 24), -- 3921
					cy, -- 3921
					toColor(btnCol), -- 3921
					1, -- 3921
					0.5, -- 3921
					"Right", -- 3921
					1, -- 3921
					active and 1 or 0.86, -- 3921
					0.08 -- 3921
				) -- 3921
			else -- 3921
				local rawVal = target:settingsValueText(row.id, s, input.inputMode) -- 3923
				local val = rawVal -- 3925
				if val ~= "" then -- 3925
					local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 3927
					local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 3928
					local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 3929
					if frame.mode == "touch" then -- 3929
						local decRect = portrait and Rect(decMinX - 6, box.y + 2, 48, box.height - 4) or Rect(decMinX, box.y + 2, 46, box.height - 4) -- 3931
						local incRect = portrait and Rect(incMinX - 4, box.y + 2, 48, box.height - 4) or Rect(panelX + panelW - 50, box.y + 2, 46, box.height - 4) -- 3934
						uiInkDraw:drawRect( -- 3937
							decRect, -- 3937
							hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 3937
							0.9, -- 3937
							toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 3937
						) -- 3937
						uiInkDraw:drawRect( -- 3938
							incRect, -- 3938
							hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 3938
							0.9, -- 3938
							toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 3938
						) -- 3938
						texts:put( -- 3939
							signBucket, -- 3939
							"-", -- 3939
							decRect.x + decRect.width * 0.5, -- 3939
							cy, -- 3939
							toColor(PALETTE.textBright), -- 3939
							0.5, -- 3939
							0.5, -- 3939
							"Center", -- 3939
							0.4, -- 3939
							0.95, -- 3939
							0.06 -- 3939
						) -- 3939
						texts:put( -- 3940
							signBucket, -- 3940
							"+", -- 3940
							incRect.x + incRect.width * 0.5, -- 3940
							cy, -- 3940
							toColor(PALETTE.textBright), -- 3940
							0.5, -- 3940
							0.5, -- 3940
							"Center", -- 3940
							0.4, -- 3940
							0.95, -- 3940
							0.06 -- 3940
						) -- 3940
						local valCenterX = portrait and decRect.x - 62 or (decRect.x + decRect.width + incRect.x) * 0.5 -- 3941
						local valStr = portrait and fitVisualText(val, 124, 18) or val -- 3942
						texts:put( -- 3943
							valBucket, -- 3943
							valStr, -- 3943
							valCenterX, -- 3943
							cy, -- 3943
							toColor(valCol), -- 3943
							0.5, -- 3943
							0.5, -- 3943
							"Center", -- 3943
							0.8, -- 3943
							active and 1 or 0.88, -- 3943
							0.08 -- 3943
						) -- 3943
					else -- 3943
						if hoverDec then -- 3943
							uiInkDraw:drawRect( -- 3946
								Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 3946
								toColor(PALETTE.rougeSoft, 90), -- 3946
								0.8, -- 3946
								toColor(PALETTE.amberCore, 165) -- 3946
							) -- 3946
						elseif hoverInc then -- 3946
							uiInkDraw:drawRect( -- 3948
								Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 3948
								toColor(PALETTE.rougeSoft, 90), -- 3948
								0.8, -- 3948
								toColor(PALETTE.amberCore, 165) -- 3948
							) -- 3948
						end -- 3948
						local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 3950
						texts:put( -- 3951
							valBucket, -- 3951
							decorated, -- 3951
							panelX + panelW - (portrait and 16 or 24), -- 3951
							cy, -- 3951
							toColor(valCol), -- 3951
							1, -- 3951
							0.5, -- 3951
							"Right", -- 3951
							1, -- 3951
							active and 1 or 0.86, -- 3951
							0.08 -- 3951
						) -- 3951
					end -- 3951
				end -- 3951
			end -- 3951
			i = i + 1 -- 3883
		end -- 3883
	end -- 3883
	local backY = portrait and pfr.bottomY + 10 or 40 + frame.safe.bottom * 0.45 -- 3957
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 3958
	texts:put( -- 3959
		"xs", -- 3959
		portrait and fitVisualText(hint, w - marginX * 2, 15) or hint, -- 3959
		w * 0.5, -- 3959
		portrait and backY + 8 or backY + 14, -- 3959
		toColor(PALETTE.textDim), -- 3959
		0.5, -- 3959
		0.5, -- 3959
		"Center", -- 3959
		1.2, -- 3959
		0.84, -- 3959
		0.08 -- 3959
	) -- 3959
	local clampStepRowIds = { -- 3962
		"masterVol", -- 3962
		"bgmVol", -- 3962
		"sfxVol", -- 3962
		"voiceVol", -- 3962
		"deadzone", -- 3962
		"touchOpacity", -- 3962
		"touchScale" -- 3962
	} -- 3962
	local function isClampStepRow(id) -- 3963
		return __TS__ArrayIndexOf(clampStepRowIds, id) >= 0 -- 3963
	end -- 3963
	if frame.rightClick then -- 3963
		if hoverRow >= 0 and not isActionRow(rows[hoverRow + 1].id) then -- 3963
			self.settingsSelected = hoverRow -- 3967
			applyDelta(rows[hoverRow + 1].id, -1) -- 3968
			self:resetInput() -- 3969
			return false -- 3970
		end -- 3970
		self:emitSound("back") -- 3972
		return true -- 3973
	end -- 3973
	if wheelOnValueRow then -- 3973
		self.settingsSelected = hoverRow -- 3976
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 3977
		self:resetInput() -- 3978
		return false -- 3979
	end -- 3979
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 3982
	if hit >= 0 then -- 3982
		self.settingsSelected = hit -- 3984
		local rowId = rows[hit + 1].id -- 3985
		local clickDelta = isActionRow(rowId) and 0 or (isClampStepRow(rowId) and 1 or 2) -- 3986
		if not isActionRow(rowId) then -- 3986
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 3986
				clickDelta = -1 -- 3989
			elseif frame.pointer.x >= incMinX then -- 3989
				clickDelta = 1 -- 3991
			end -- 3991
		end -- 3991
		if applyDelta(rowId, clickDelta) then -- 3991
			return true -- 3995
		end -- 3995
		self:resetInput() -- 3997
		return false -- 3998
	end -- 3998
	if frame.keys.left or frame.prevTab then -- 3998
		local id = rows[self.settingsSelected + 1].id -- 4001
		if not isActionRow(id) then -- 4001
			applyDelta(id, -1) -- 4003
			self:resetInput() -- 4004
		end -- 4004
		return false -- 4006
	end -- 4006
	if frame.keys.right or frame.nextTab then -- 4006
		local id = rows[self.settingsSelected + 1].id -- 4009
		if not isActionRow(id) then -- 4009
			applyDelta(id, 1) -- 4011
			self:resetInput() -- 4012
		end -- 4012
		return false -- 4014
	end -- 4014
	if frame.keys.confirm then -- 4014
		local id = rows[self.settingsSelected + 1].id -- 4017
		if applyDelta( -- 4017
			id, -- 4018
			isActionRow(id) and 0 or (isClampStepRow(id) and 1 or 2) -- 4018
		) then -- 4018
			return true -- 4019
		end -- 4019
		self:resetInput() -- 4021
		return false -- 4022
	end -- 4022
	return false -- 4024
end -- 3749
function MenuRenderer.prototype.drawSettingsClearConfirm(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 4028
	local res = self:drawConfirmDialog( -- 4037
		frame, -- 4038
		uiDraw, -- 4039
		uiInkDraw, -- 4040
		uiArt, -- 4041
		texts, -- 4042
		w, -- 4043
		h, -- 4044
		"清除全部存档", -- 4045
		"将先备份再清空跨局档案、自动存档与三个手动槽位。清除后回到序章，已解锁内容一并重置。", -- 4046
		"确认清除", -- 4047
		"取消", -- 4048
		self.settingsClearSel, -- 4049
		function(sel) -- 4050
			self.settingsClearSel = sel -- 4051
		end -- 4050
	) -- 4050
	if res == "confirm" then -- 4050
		self.settingsClearConfirm = false -- 4055
		self:emitSound("back") -- 4056
		self:resetInput() -- 4057
		if self.onClearAllSaves ~= nil then -- 4057
			self:onClearAllSaves() -- 4059
		end -- 4059
		return true -- 4061
	end -- 4061
	if res == "cancel" then -- 4061
		self.settingsClearConfirm = false -- 4064
		self:emitSound("back") -- 4065
		self:resetInput() -- 4066
	end -- 4066
	return false -- 4068
end -- 4028
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots, isTutorialStage) -- 4076
	if assistHintsEnabled == nil then -- 4076
		assistHintsEnabled = true -- 4087
	end -- 4087
	if safeUi == nil then -- 4087
		safeUi = ZERO_SAFE_INSETS -- 4089
	end -- 4089
	if isMaleRoguelike == nil then -- 4089
		isMaleRoguelike = false -- 4090
	end -- 4090
	if showLedgerEntry == nil then -- 4090
		showLedgerEntry = false -- 4091
	end -- 4091
	if canSaveSlots == nil then -- 4091
		canSaveSlots = false -- 4093
	end -- 4093
	if isTutorialStage == nil then -- 4093
		isTutorialStage = false -- 4094
	end -- 4094
	self.time = self.time + dt -- 4096
	local frame = self:readFrame(input, uiScale, safeUi) -- 4097
	if self.unsavedExit ~= nil then -- 4097
		return self:drawUnsavedExit( -- 4100
			self.unsavedExit, -- 4100
			frame, -- 4100
			uiDraw, -- 4100
			uiInkDraw, -- 4100
			uiArt, -- 4100
			texts, -- 4100
			w, -- 4100
			h -- 4100
		) -- 4100
	end -- 4100
	if self.pauseShowControls then -- 4100
		local allowReload = isMaleRoguelike or input.settings.reloadTipSeen -- 4104
		local ctrlAct = self:drawControls( -- 4105
			dt, -- 4105
			frame, -- 4105
			uiDraw, -- 4105
			uiInkDraw, -- 4105
			uiArt, -- 4105
			uiGlow, -- 4105
			texts, -- 4105
			w, -- 4105
			h, -- 4105
			"返回暂停", -- 4105
			false, -- 4105
			allowReload -- 4105
		) -- 4105
		if ctrlAct.type == "backTitle" then -- 4105
			self.pauseShowControls = false -- 4107
			self:resetInput() -- 4108
		end -- 4108
		return {type = "none"} -- 4110
	end -- 4110
	if self.pauseShowSettings then -- 4110
		if self:drawPauseSettings( -- 4110
			frame, -- 4114
			input, -- 4114
			uiDraw, -- 4114
			uiInkDraw, -- 4114
			uiArt, -- 4114
			uiGlow, -- 4114
			texts, -- 4114
			w, -- 4114
			h -- 4114
		) then -- 4114
			self.pauseShowSettings = false -- 4115
			self:resetInput() -- 4116
		end -- 4116
		return {type = "none"} -- 4118
	end -- 4118
	if self.pauseShowSaves then -- 4118
		local saveAct = self:drawSavesPanel( -- 4122
			frame, -- 4122
			uiDraw, -- 4122
			uiInkDraw, -- 4122
			uiArt, -- 4122
			uiGlow, -- 4122
			texts, -- 4122
			w, -- 4122
			h, -- 4122
			true, -- 4122
			canSaveSlots -- 4122
		) -- 4122
		if saveAct.type == "backPause" then -- 4122
			self.pauseShowSaves = false -- 4124
			self:resetInput() -- 4125
			return {type = "none"} -- 4126
		end -- 4126
		if saveAct.type == "loadSlot" then -- 4126
			self.pauseShowSaves = false -- 4129
			return saveAct -- 4130
		end -- 4130
		return saveAct -- 4132
	end -- 4132
	if frame.back or frame.rightClick then -- 4132
		self.pauseShowControls = false -- 4136
		self.pauseShowSettings = false -- 4137
		self.pauseShowSaves = false -- 4138
		self:emitSound("pauseClose") -- 4139
		return {type = "resume"} -- 4140
	end -- 4140
	local allowFs = canToggleFullscreen() -- 4143
	local allowQuit = canQuitApp() -- 4144
	local pauseItems = __TS__ArrayFilter( -- 4145
		PAUSE_ITEMS, -- 4145
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) and (not isTutorialStage or item.id ~= "saves") end -- 4145
	) -- 4145
	if self.pauseSelected >= #pauseItems then -- 4145
		self.pauseSelected = 0 -- 4152
	end -- 4152
	local portrait = isPortraitCanvas(w, h) -- 4155
	local pfr = computePortraitFrame(w, h, frame.safe) -- 4156
	uiDraw:drawRect( -- 4157
		Rect(0, 0, w, h), -- 4157
		Color(8, 10, 16, 102) -- 4157
	) -- 4157
	if portrait then -- 4157
		fillVGradRect( -- 4159
			uiDraw, -- 4159
			0, -- 4159
			0, -- 4159
			w, -- 4159
			h * 0.68, -- 4159
			Color(9, 11, 18, 238), -- 4159
			Color(10, 13, 21, 0) -- 4159
		) -- 4159
	else -- 4159
		fillHGradRect( -- 4161
			uiDraw, -- 4161
			0, -- 4161
			0, -- 4161
			w * 0.27 + frame.safe.left, -- 4161
			h, -- 4161
			Color(9, 11, 18, 232), -- 4161
			Color(10, 13, 21, 198) -- 4161
		) -- 4161
		fillHGradRect( -- 4162
			uiDraw, -- 4162
			w * 0.27 + frame.safe.left, -- 4162
			0, -- 4162
			w * 0.21, -- 4162
			h, -- 4162
			Color(10, 13, 21, 198), -- 4162
			Color(10, 13, 21, 0) -- 4162
		) -- 4162
	end -- 4162
	local menuX = portrait and pfr.marginX or 110 + frame.safe.left * 0.6 -- 4165
	local veryCompact = #pauseItems >= 10 -- 4166
	local compact = #pauseItems > 8 -- 4167
	local headY = portrait and pfr.topY or (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 4168
	if portrait then -- 4168
		drawSilkVeil( -- 4172
			uiDraw, -- 4172
			uiArt, -- 4172
			"pause_veil_p", -- 4172
			w * 0.5, -- 4172
			headY - 60, -- 4172
			w - pfr.marginX * 0.8, -- 4172
			96, -- 4172
			PALETTE.inkWash, -- 4172
			0.42, -- 4172
			0 -- 4172
		) -- 4172
	else -- 4172
		uiArt:tryPlace( -- 4174
			"ink_vstream", -- 4174
			"pause_vstream", -- 4174
			menuX - 32, -- 4174
			h * 0.5, -- 4174
			34, -- 4174
			h * 0.78, -- 4174
			{ -- 4174
				color = toColor(PALETTE.silkDim), -- 4175
				opacity = 0.48, -- 4175
				layer = 1 -- 4175
			} -- 4175
		) -- 4175
		drawMistCurve( -- 4177
			uiArt, -- 4177
			"pause_mist", -- 4177
			menuX + 118, -- 4177
			headY - 8, -- 4177
			290, -- 4177
			72, -- 4177
			PALETTE.jadeMist, -- 4177
			0.2, -- 4177
			-1 -- 4177
		) -- 4177
	end -- 4177
	texts:put( -- 4180
		"banner", -- 4180
		"暂歇", -- 4180
		menuX + (portrait and 0 or 16), -- 4180
		headY, -- 4180
		toColor(PALETTE.textBright), -- 4180
		0, -- 4180
		0.5, -- 4180
		"Left", -- 4180
		portrait and 5 or 10, -- 4180
		0.98, -- 4180
		0.1 -- 4180
	) -- 4180
	texts:put( -- 4181
		"xs", -- 4181
		"月夜暂驻 · 卷页留痕", -- 4181
		menuX + (portrait and 2 or 18), -- 4181
		headY - (portrait and 34 or 36), -- 4181
		toColor(PALETTE.textDim), -- 4181
		0, -- 4181
		0.5, -- 4181
		"Left", -- 4181
		1.6, -- 4181
		0.8, -- 4181
		0.08 -- 4181
	) -- 4181
	drawHairline( -- 4182
		uiInkDraw, -- 4182
		uiArt, -- 4182
		"pause_div", -- 4182
		portrait and w * 0.5 or menuX + 124, -- 4182
		headY - (portrait and 50 or 56), -- 4182
		portrait and w - menuX * 2 or 240, -- 4182
		PALETTE.silkDim, -- 4182
		0.58, -- 4182
		true, -- 4182
		2 -- 4182
	) -- 4182
	local touchPause = frame.mode == "touch" -- 4184
	local portraitRowH = 56 -- 4185
	local rowStep = veryCompact and (touchPause and 39 or 37) or (compact and 42 or 46) -- 4186
	local rowH = veryCompact and (touchPause and 36 or 32) or (compact and (touchPause and 40 or 36) or 38) -- 4187
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 4188
	if portrait then -- 4188
		local listTop = headY - 86 -- 4190
		local listBottom = pfr.bottomY + 46 -- 4191
		local avail = math.max(#pauseItems * 48, listTop - listBottom) -- 4192
		rowStep = math.min( -- 4193
			62, -- 4193
			math.floor(avail / #pauseItems) -- 4193
		) -- 4193
		rowH = math.min(portraitRowH, rowStep - 6) -- 4194
		firstY = listTop - rowH -- 4195
	end -- 4195
	local rowW = portrait and w - menuX * 2 or 286 -- 4197
	local boxes = {} -- 4198
	local i = 0 -- 4199
	do -- 4199
		i = 0 -- 4200
		while i < #pauseItems do -- 4200
			boxes[#boxes + 1] = Rect(portrait and menuX or menuX - 10, firstY - i * rowStep, rowW, rowH) -- 4201
			i = i + 1 -- 4200
		end -- 4200
	end -- 4200
	local prevPauseSel = self.pauseSelected -- 4203
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 4204
	if self.pauseSelected ~= prevPauseSel then -- 4204
		self:emitSound("hover") -- 4206
	end -- 4206
	do -- 4206
		i = 0 -- 4209
		while i < #pauseItems do -- 4209
			local iy = boxes[i + 1].y -- 4210
			local active = self.pauseSelected == i -- 4211
			local cy = iy + rowH * 0.5 -- 4212
			local shiftX = active and 10 or 0 -- 4213
			local item = pauseItems[i + 1] -- 4214
			local label = item.zh -- 4215
			if item.id == "retry" and isTutorialStage then -- 4215
				label = "重练当前小节" -- 4217
			elseif item.id == "chapters" and isTutorialStage then -- 4217
				label = "跳过当前小节" -- 4219
			elseif item.id == "retry" and isMaleRoguelike then -- 4219
				label = "重开本轮护送" -- 4221
			elseif item.id == "assist" then -- 4221
				label = assistHintsEnabled and "游戏辅助：开" or "游戏辅助：关" -- 4223
			elseif item.id == "fullscreen" then -- 4223
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 4225
			elseif item.id == "settings" then -- 4225
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 4227
			end -- 4227
			if active then -- 4227
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 4231
				drawSilkRibbon( -- 4232
					uiDraw, -- 4232
					uiArt, -- 4232
					"pause_rib_" .. tostring(i), -- 4232
					portrait and menuX + rowW * 0.5 or menuX + 116, -- 4232
					cy, -- 4232
					portrait and rowW - 8 or 282, -- 4232
					rowH, -- 4232
					PALETTE.rougeSoft, -- 4232
					0.54 * breathe, -- 4232
					0 -- 4232
				) -- 4232
				drawHairline( -- 4233
					uiInkDraw, -- 4233
					uiArt, -- 4233
					"pause_line_" .. tostring(i), -- 4233
					portrait and w * 0.5 or menuX + 106, -- 4233
					iy + 3, -- 4233
					portrait and rowW - 70 or 210, -- 4233
					PALETTE.silkLine, -- 4233
					0.42 * breathe, -- 4233
					false, -- 4233
					2 -- 4233
				) -- 4233
				drawBlossomDot( -- 4234
					uiInkDraw, -- 4234
					uiArt, -- 4234
					"pause_dot_" .. tostring(i), -- 4234
					menuX + (portrait and 16 or 12), -- 4234
					cy, -- 4234
					15, -- 4234
					PALETTE.rouge, -- 4234
					0.96, -- 4234
					4 -- 4234
				) -- 4234
				fillRadialGlow( -- 4235
					uiGlow, -- 4235
					menuX + (portrait and 16 or 12), -- 4235
					cy, -- 4235
					22, -- 4235
					16, -- 4235
					toColor(PALETTE.rouge, 26 * breathe), -- 4235
					Color(182, 58, 56, 0), -- 4235
					10 -- 4235
				) -- 4235
			else -- 4235
				drawBlossomDot( -- 4237
					uiInkDraw, -- 4237
					uiArt, -- 4237
					"pause_dot_" .. tostring(i), -- 4237
					menuX + (portrait and 16 or 12), -- 4237
					cy, -- 4237
					8, -- 4237
					PALETTE.silkDim, -- 4237
					0.4, -- 4237
					3 -- 4237
				) -- 4237
			end -- 4237
			texts:put( -- 4240
				compact and not portrait and "sm" or "md", -- 4241
				label, -- 4242
				menuX + (portrait and 44 or 32) + shiftX, -- 4243
				cy, -- 4244
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 4245
				0, -- 4246
				0.5, -- 4247
				"Left", -- 4248
				active and 3.4 or 2.2, -- 4249
				active and 1 or 0.88, -- 4250
				0.1 -- 4251
			) -- 4251
			i = i + 1 -- 4209
		end -- 4209
	end -- 4209
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 4255
	if portrait then -- 4255
		texts:put( -- 4257
			"xs", -- 4257
			fitVisualText(pauseFooter, w - menuX * 2, 15), -- 4257
			w * 0.5, -- 4257
			pfr.bottomY + 14, -- 4257
			toColor(PALETTE.textDim), -- 4257
			0.5, -- 4257
			0.5, -- 4257
			"Center", -- 4257
			1.2, -- 4257
			0.86, -- 4257
			0.08 -- 4257
		) -- 4257
	else -- 4257
		texts:put( -- 4259
			"xs", -- 4259
			pauseFooter, -- 4259
			menuX + 12, -- 4259
			38 + frame.safe.bottom * 0.4, -- 4259
			toColor(PALETTE.textDim), -- 4259
			0, -- 4259
			0.5, -- 4259
			"Left", -- 4259
			1.2, -- 4259
			0.86, -- 4259
			0.08 -- 4259
		) -- 4259
	end -- 4259
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 4262
	if hit >= 0 or frame.keys.confirm then -- 4262
		local idx = hit >= 0 and hit or self.pauseSelected -- 4264
		local id = pauseItems[idx + 1].id -- 4265
		if id == "controls" then -- 4265
			self.tutorialBook:reset(frame.mode) -- 4267
			self.controlsTab = self.tutorialBook.modeTab -- 4268
			self.controlsTabManual = false -- 4269
			self.pauseShowControls = true -- 4270
			self:emitSound("confirm") -- 4271
			self:resetInput() -- 4272
			return {type = "none"} -- 4273
		end -- 4273
		if id == "settings" then -- 4273
			self:openPauseSettings() -- 4276
			self:emitSound("confirm") -- 4277
			return {type = "none"} -- 4278
		end -- 4278
		if id == "saves" then -- 4278
			self:openSaves(true) -- 4281
			self:emitSound("confirm") -- 4282
			return {type = "none"} -- 4283
		end -- 4283
		if id == "ledger" then -- 4283
			if onOpenLedger ~= nil then -- 4283
				onOpenLedger() -- 4287
			end -- 4287
			self.pauseShowControls = false -- 4289
			self.pauseShowSettings = false -- 4290
			self:emitSound("confirm") -- 4291
			return {type = "resume"} -- 4292
		end -- 4292
		if id == "assist" then -- 4292
			if onToggleAssist ~= nil then -- 4292
				onToggleAssist() -- 4296
			end -- 4296
			self:emitSound("toggle") -- 4298
			self:resetInput() -- 4299
			return {type = "none"} -- 4300
		end -- 4300
		if id == "fullscreen" then -- 4300
			self:emitSound("toggle") -- 4303
			self:resetInput() -- 4304
			return {type = "toggleFullscreen"} -- 4305
		end -- 4305
		self.pauseShowControls = false -- 4307
		self.pauseShowSettings = false -- 4308
		if id == "resume" then -- 4308
			self:emitSound("pauseClose") -- 4309
			return {type = "resume"} -- 4309
		end -- 4309
		if id == "retry" then -- 4309
			self:emitSound("confirm") -- 4311
			return {type = isTutorialStage and "tutorialResetStep" or "retry"} -- 4312
		end -- 4312
		if id == "chapters" then -- 4312
			self:emitSound("confirm") -- 4315
			return {type = isTutorialStage and "tutorialSkipStep" or "openChapters"} -- 4316
		end -- 4316
		if id == "quit" then -- 4316
			self:emitSound("back") -- 4318
			return {type = "quit"} -- 4318
		end -- 4318
		self:emitSound("back") -- 4319
		return {type = "toTitle"} -- 4320
	end -- 4320
	return {type = "none"} -- 4322
end -- 4076
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 4329
	if frame.back or frame.rightClick then -- 4329
		self:emitSound("back") -- 4340
		return {type = "backTitle"} -- 4341
	end -- 4341
	uiDraw:drawRect( -- 4345
		Rect(0, 0, w, h), -- 4345
		Color(7, 9, 15, 214) -- 4345
	) -- 4345
	local cx = w * 0.5 -- 4346
	local portrait = isPortraitCanvas(w, h) -- 4347
	local pfr = computePortraitFrame(w, h, frame.safe) -- 4348
	local reunion = self.epilogueEnding == "reunion" -- 4349
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 4350
	drawMistCurve( -- 4351
		uiArt, -- 4351
		"ep_mist", -- 4351
		cx, -- 4351
		h * (portrait and 0.7 or 0.62), -- 4351
		portrait and math.min(w * 0.9, 520) or 620, -- 4351
		portrait and 100 or 120, -- 4351
		accentCol, -- 4351
		0.2, -- 4351
		0 -- 4351
	) -- 4351
	fillRadialGlow( -- 4352
		uiGlow, -- 4352
		cx, -- 4352
		h * (portrait and 0.76 or 0.68), -- 4352
		portrait and 190 or 220, -- 4352
		portrait and 120 or 140, -- 4352
		toColor(accentCol, 28), -- 4352
		Color(10, 14, 22, 0), -- 4352
		18 -- 4352
	) -- 4352
	local titleY = portrait and h * 0.78 or h * 0.72 -- 4355
	local titleCx = portrait and cx - math.min(90, w * 0.17) or cx - 18 -- 4356
	texts:put( -- 4357
		"title", -- 4357
		"向西守望", -- 4357
		titleCx, -- 4357
		titleY, -- 4357
		toColor(PALETTE.textBright), -- 4357
		0.5, -- 4357
		0.5, -- 4357
		"Center", -- 4357
		portrait and 8 or 12, -- 4357
		0.98, -- 4357
		0.12 -- 4357
	) -- 4357
	drawLoneSeal( -- 4358
		uiInkDraw, -- 4358
		uiArt, -- 4358
		texts, -- 4358
		"ep_seal", -- 4358
		cx + (portrait and math.min(120, w * 0.24) or 148), -- 4358
		titleY - 2, -- 4358
		24, -- 4358
		46, -- 4358
		"守", -- 4358
		"望", -- 4358
		PALETTE.sealRed, -- 4358
		PALETTE.sealText, -- 4358
		0.94, -- 4358
		4 -- 4358
	) -- 4358
	drawHairline( -- 4359
		uiInkDraw, -- 4359
		uiArt, -- 4359
		"ep_div", -- 4359
		cx, -- 4359
		titleY - (portrait and 50 or 46), -- 4359
		portrait and math.min(w * 0.72, 360) or 360, -- 4359
		PALETTE.silkDim, -- 4359
		0.62, -- 4359
		true, -- 4359
		2 -- 4359
	) -- 4359
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 4361
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 4362
	texts:put( -- 4365
		"md", -- 4365
		endingTitle, -- 4365
		cx, -- 4365
		titleY - 76, -- 4365
		toColor(PALETTE.amberCore), -- 4365
		0.5, -- 4365
		0.5, -- 4365
		"Center", -- 4365
		3.2, -- 4365
		0.96, -- 4365
		0.08 -- 4365
	) -- 4365
	local verseBottomY = titleY - 114 -- 4366
	if portrait then -- 4366
		local verseWrap = wrapBlock(verse, w - pfr.marginX * 2, 18, 1) -- 4368
		local vi = 0 -- 4369
		do -- 4369
			vi = 0 -- 4370
			while vi < #verseWrap.lines do -- 4370
				texts:put( -- 4371
					"sm", -- 4371
					verseWrap.lines[vi + 1], -- 4371
					cx, -- 4371
					titleY - 110 - vi * 24, -- 4371
					toColor(PALETTE.textMid), -- 4371
					0.5, -- 4371
					0.5, -- 4371
					"Center", -- 4371
					1, -- 4371
					0.92, -- 4371
					0.08 -- 4371
				) -- 4371
				vi = vi + 1 -- 4370
			end -- 4370
		end -- 4370
		verseBottomY = titleY - 110 - (#verseWrap.lines - 1) * 24 -- 4373
	else -- 4373
		texts:put( -- 4375
			"sm", -- 4375
			verse, -- 4375
			cx, -- 4375
			titleY - 114, -- 4375
			toColor(PALETTE.textMid), -- 4375
			0.5, -- 4375
			0.5, -- 4375
			"Center", -- 4375
			1, -- 4375
			0.92, -- 4375
			0.08 -- 4375
		) -- 4375
	end -- 4375
	if self.epilogueBothCleared then -- 4375
		local wellW = portrait and w - pfr.marginX * 2 or 560 -- 4379
		local wellText = "双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光" -- 4380
		if portrait then -- 4380
			local wellWrap = wrapBlock(wellText, wellW - 24, 15, 1) -- 4382
			local veilH = 26 + (#wellWrap.lines - 1) * 20 -- 4383
			local veilY = verseBottomY - 26 - veilH * 0.5 -- 4384
			drawSilkVeil( -- 4385
				uiDraw, -- 4385
				uiArt, -- 4385
				"ep_well_veil", -- 4385
				cx, -- 4385
				veilY, -- 4385
				wellW, -- 4385
				veilH, -- 4385
				PALETTE.inkWarm, -- 4385
				0.68, -- 4385
				0 -- 4385
			) -- 4385
			local firstY = veilY + (#wellWrap.lines - 1) * 10 -- 4386
			local wi = 0 -- 4387
			do -- 4387
				wi = 0 -- 4388
				while wi < #wellWrap.lines do -- 4388
					texts:put( -- 4389
						"xs", -- 4389
						wellWrap.lines[wi + 1], -- 4389
						cx, -- 4389
						firstY - wi * 20, -- 4389
						toColor(PALETTE.cyanCore), -- 4389
						0.5, -- 4389
						0.5, -- 4389
						"Center", -- 4389
						1, -- 4389
						0.9, -- 4389
						0.08 -- 4389
					) -- 4389
					wi = wi + 1 -- 4388
				end -- 4388
			end -- 4388
		else -- 4388
			drawSilkVeil( -- 4392
				uiDraw, -- 4392
				uiArt, -- 4392
				"ep_well_veil", -- 4392
				cx, -- 4392
				titleY - 152, -- 4392
				wellW, -- 4392
				30, -- 4392
				PALETTE.inkWarm, -- 4392
				0.68, -- 4392
				0 -- 4392
			) -- 4392
			texts:put( -- 4393
				"xs", -- 4393
				wellText, -- 4393
				cx, -- 4393
				titleY - 152, -- 4393
				toColor(PALETTE.cyanCore), -- 4393
				0.5, -- 4393
				0.5, -- 4393
				"Center", -- 4393
				1, -- 4393
				0.9, -- 4393
				0.08 -- 4393
			) -- 4393
		end -- 4393
	end -- 4393
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 4397
	local btnW = portrait and w - pfr.marginX * 2 or 286 -- 4402
	local btnH = portrait and 58 or 44 -- 4403
	local gap = portrait and 14 or 14 -- 4404
	local minBaseY = portrait and pfr.bottomY + 48 + (#items - 1) * (btnH + gap) or math.max(150, h * 0.34) -- 4405
	local baseY = portrait and math.max(minBaseY, h * 0.34) or math.max(150, h * 0.34) -- 4408
	local boxes = {} -- 4409
	local i = 0 -- 4410
	do -- 4410
		i = 0 -- 4411
		while i < #items do -- 4411
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 4412
			i = i + 1 -- 4411
		end -- 4411
	end -- 4411
	local prevEpSel = self.epilogueSelected -- 4414
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 4415
	if self.epilogueSelected ~= prevEpSel then -- 4415
		self:emitSound("hover") -- 4417
	end -- 4417
	do -- 4417
		i = 0 -- 4420
		while i < #items do -- 4420
			local box = boxes[i + 1] -- 4421
			local active = self.epilogueSelected == i -- 4422
			local cy = box.y + box.height * 0.5 -- 4423
			if active then -- 4423
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 4425
				drawSilkRibbon( -- 4426
					uiDraw, -- 4426
					uiArt, -- 4426
					"ep_rib_" .. tostring(i), -- 4426
					cx, -- 4426
					cy, -- 4426
					btnW + 24, -- 4426
					btnH, -- 4426
					PALETTE.rougeSoft, -- 4426
					0.62 * breathe, -- 4426
					0 -- 4426
				) -- 4426
				drawHairline( -- 4427
					uiInkDraw, -- 4427
					uiArt, -- 4427
					"ep_line_" .. tostring(i), -- 4427
					cx, -- 4427
					box.y + 3, -- 4427
					btnW - 44, -- 4427
					PALETTE.silkLine, -- 4427
					0.48 * breathe, -- 4427
					false, -- 4427
					2 -- 4427
				) -- 4427
				drawBlossomDot( -- 4428
					uiInkDraw, -- 4428
					uiArt, -- 4428
					"ep_dot_" .. tostring(i), -- 4428
					box.x + (portrait and 30 or 22), -- 4428
					cy, -- 4428
					13, -- 4428
					PALETTE.rouge, -- 4428
					0.96, -- 4428
					4 -- 4428
				) -- 4428
			else -- 4428
				drawSilkVeil( -- 4430
					uiDraw, -- 4430
					uiArt, -- 4430
					"ep_idle_" .. tostring(i), -- 4430
					cx, -- 4430
					cy, -- 4430
					btnW, -- 4430
					btnH - 2, -- 4430
					PALETTE.inkWash, -- 4430
					0.58, -- 4430
					0 -- 4430
				) -- 4430
				drawBlossomDot( -- 4431
					uiInkDraw, -- 4431
					uiArt, -- 4431
					"ep_dot_" .. tostring(i), -- 4431
					box.x + (portrait and 30 or 22), -- 4431
					cy, -- 4431
					8, -- 4431
					PALETTE.silkDim, -- 4431
					0.42, -- 4431
					3 -- 4431
				) -- 4431
			end -- 4431
			texts:put( -- 4433
				"sm", -- 4434
				items[i + 1].zh, -- 4435
				cx + 6, -- 4436
				cy, -- 4437
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 4438
				0.5, -- 4439
				0.5, -- 4440
				"Center", -- 4441
				active and 2.6 or 1.6, -- 4442
				active and 1 or 0.88, -- 4443
				0.08 -- 4444
			) -- 4444
			i = i + 1 -- 4420
		end -- 4420
	end -- 4420
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 4448
	if portrait then -- 4448
		texts:put( -- 4450
			"xs", -- 4450
			fitVisualText(footer, w - pfr.marginX * 2, 15), -- 4450
			cx, -- 4450
			pfr.bottomY + 16, -- 4450
			toColor(PALETTE.textDim), -- 4450
			0.5, -- 4450
			0.5, -- 4450
			"Center", -- 4450
			1.2, -- 4450
			0.84, -- 4450
			0.08 -- 4450
		) -- 4450
	else -- 4450
		texts:put( -- 4452
			"xs", -- 4452
			footer, -- 4452
			cx, -- 4452
			38 + frame.safe.bottom * 0.4, -- 4452
			toColor(PALETTE.textDim), -- 4452
			0.5, -- 4452
			0.5, -- 4452
			"Center", -- 4452
			1.2, -- 4452
			0.84, -- 4452
			0.08 -- 4452
		) -- 4452
	end -- 4452
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 4455
	if hit >= 0 or frame.keys.confirm then -- 4455
		local idx = hit >= 0 and hit or self.epilogueSelected -- 4457
		local id = items[idx + 1].id -- 4458
		if id == "history" then -- 4458
			self:emitSound("confirm") -- 4459
			return {type = "openHistory"} -- 4459
		end -- 4459
		if id == "replay" then -- 4459
			self:emitSound("start") -- 4460
			return {type = "replayStory"} -- 4460
		end -- 4460
		self:emitSound("back") -- 4461
		return {type = "backTitle"} -- 4462
	end -- 4462
	return {type = "none"} -- 4464
end -- 4329
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 4471
	if frame.back or frame.rightClick then -- 4471
		self:emitSound("back") -- 4482
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4483
	end -- 4483
	local total = #HISTORY_CARDS -- 4486
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 or frame.swipeRight then -- 4486
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 4488
		self:emitSound("toggle") -- 4489
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 or frame.swipeLeft then -- 4489
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 4491
		self:emitSound("toggle") -- 4492
	end -- 4492
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 4494
	uiDraw:drawRect( -- 4496
		Rect(0, 0, w, h), -- 4496
		Color(7, 9, 15, 206) -- 4496
	) -- 4496
	local cx = w * 0.5 -- 4497
	local portrait = isPortraitCanvas(w, h) -- 4498
	local pfr = computePortraitFrame(w, h, frame.safe) -- 4499
	local touchNavP = frame.mode == "touch" -- 4500
	local navHp = portrait and (touchNavP and 44 or 38) or 34 -- 4501
	local navYp = portrait and pfr.bottomY + 10 or 0 -- 4502
	local pageW = portrait and w - pfr.marginX * 2 or math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 4503
	local pageH = portrait and math.max(360, pfr.topY + 8 - (navYp + navHp + 16)) or math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 4506
	local px = cx - pageW * 0.5 -- 4509
	local py = portrait and navYp + navHp + 16 or (h - pageH) * 0.5 + 14 -- 4510
	local midY = py + pageH * 0.5 -- 4511
	uiArt:tryPlace( -- 4513
		"ink_frame_mask", -- 4513
		"hist_shadow", -- 4513
		cx, -- 4513
		midY - 6, -- 4513
		pageW + 52, -- 4513
		pageH + 46, -- 4513
		{ -- 4513
			color = toColor(PALETTE.voidDark), -- 4514
			opacity = 0.84, -- 4514
			layer = -1 -- 4514
		} -- 4514
	) -- 4514
	if not uiArt:tryPlace( -- 4514
		"ink_song_paper", -- 4516
		"hist_paper", -- 4516
		cx, -- 4516
		midY, -- 4516
		pageW, -- 4516
		pageH, -- 4516
		{opacity = 0.98, layer = 1} -- 4516
	) then -- 4516
		uiDraw:drawRect( -- 4517
			Rect(px, py, pageW, pageH), -- 4517
			toColor(PALETTE.xuanPaper, 248), -- 4517
			1, -- 4517
			toColor(PALETTE.silkDim, 180) -- 4517
		) -- 4517
	end -- 4517
	fillRadialGlow( -- 4519
		uiGlow, -- 4519
		cx, -- 4519
		midY + 40, -- 4519
		260, -- 4519
		140, -- 4519
		Color(236, 224, 202, 16), -- 4519
		Color(236, 224, 202, 0), -- 4519
		14 -- 4519
	) -- 4519
	local inX = px + 42 -- 4522
	local inY = py + 32 -- 4523
	local inW = pageW - 84 -- 4524
	local inH = pageH - 64 -- 4525
	local redSilk = toColor(PALETTE.rouge, 118) -- 4526
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 4527
	uiInkDraw:drawRect( -- 4528
		Rect(inX, inY, inW, inH), -- 4528
		Color(0, 0, 0, 0), -- 4528
		0.95, -- 4528
		redSilk -- 4528
	) -- 4528
	uiInkDraw:drawRect( -- 4529
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 4529
		Color(0, 0, 0, 0), -- 4529
		0.55, -- 4529
		redSilkFaint -- 4529
	) -- 4529
	local headY = inY + inH - 30 -- 4532
	texts:put( -- 4533
		"md", -- 4533
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 4533
		inX + 20, -- 4533
		headY, -- 4533
		toColor(PALETTE.xuanInk), -- 4533
		0, -- 4533
		0.5, -- 4533
		"Left", -- 4533
		2, -- 4533
		0.96, -- 4533
		0 -- 4533
	) -- 4533
	texts:put( -- 4534
		"xs", -- 4534
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 4534
		inX + inW - 20, -- 4534
		headY, -- 4534
		toColor(PALETTE.rouge), -- 4534
		1, -- 4534
		0.5, -- 4534
		"Right", -- 4534
		1.8, -- 4534
		0.88, -- 4534
		0 -- 4534
	) -- 4534
	uiInkDraw:drawSegment( -- 4535
		Vec2(inX + 14, headY - 22), -- 4535
		Vec2(inX + inW - 14, headY - 22), -- 4535
		0.85, -- 4535
		redSilk -- 4535
	) -- 4535
	texts:put( -- 4538
		"xs", -- 4538
		card.subtitle, -- 4538
		inX + 20, -- 4538
		headY - 42, -- 4538
		toColor(PALETTE.xuanInkSub), -- 4538
		0, -- 4538
		0.5, -- 4538
		"Left", -- 4538
		1.4, -- 4538
		0.86, -- 4538
		0 -- 4538
	) -- 4538
	local function wrapZh(src, maxUnits) -- 4541
		local out = {} -- 4542
		local buf = "" -- 4543
		local units = 0 -- 4544
		local ci = 0 -- 4545
		while ci < #src do -- 4545
			local b = __TS__StringCharCodeAt(src, ci) -- 4547
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 4548
			local ch = __TS__StringSlice(src, ci, ci + step) -- 4549
			local u = b < 128 and 0.56 or 1.02 -- 4550
			if units + u > maxUnits and buf ~= "" then -- 4550
				out[#out + 1] = buf -- 4552
				buf = ch -- 4553
				units = u -- 4554
			else -- 4554
				buf = buf .. ch -- 4556
				units = units + u -- 4557
			end -- 4557
			ci = ci + step -- 4559
		end -- 4559
		if buf ~= "" then -- 4559
			out[#out + 1] = buf -- 4562
		end -- 4562
		return out -- 4564
	end -- 4541
	local charsPerLine = portrait and math.max( -- 4567
		14, -- 4568
		math.floor((inW - 44) / 20) -- 4568
	) or math.max( -- 4568
		24, -- 4569
		math.floor((inW - 44) / 20) -- 4569
	) -- 4569
	local cursorY = headY - (portrait and 84 or 76) -- 4570
	local pi = 0 -- 4571
	do -- 4571
		pi = 0 -- 4572
		while pi < #card.paragraphs do -- 4572
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 4573
			local li = 0 -- 4574
			do -- 4574
				li = 0 -- 4575
				while li < #lines do -- 4575
					texts:put( -- 4576
						"sm", -- 4576
						lines[li + 1], -- 4576
						inX + 22, -- 4576
						cursorY, -- 4576
						toColor(PALETTE.xuanInk), -- 4576
						0, -- 4576
						0.5, -- 4576
						"Left", -- 4576
						0.6, -- 4576
						0.94, -- 4576
						0 -- 4576
					) -- 4576
					cursorY = cursorY - (portrait and 28 or 30) -- 4577
					li = li + 1 -- 4575
				end -- 4575
			end -- 4575
			cursorY = cursorY - 12 -- 4579
			pi = pi + 1 -- 4572
		end -- 4572
	end -- 4572
	local footY = inY + 26 -- 4583
	uiInkDraw:drawSegment( -- 4584
		Vec2(inX + 14, footY + 20), -- 4584
		Vec2(inX + inW - 14, footY + 20), -- 4584
		0.6, -- 4584
		redSilkFaint -- 4584
	) -- 4584
	texts:put( -- 4585
		"xs", -- 4585
		card.footnote, -- 4585
		inX + 20, -- 4585
		footY, -- 4585
		toColor(PALETTE.xuanInkSub), -- 4585
		0, -- 4585
		0.5, -- 4585
		"Left", -- 4585
		0.4, -- 4585
		0.84, -- 4585
		0 -- 4585
	) -- 4585
	local touchNav = frame.mode == "touch" -- 4588
	local navH = portrait and navHp or (touchNav and 44 or 34) -- 4589
	local navY = portrait and navYp or math.max(24, py - (navH + 12)) -- 4590
	local navGap = portrait and 10 or 0 -- 4591
	local navW = portrait and math.floor((w - pfr.marginX * 2 - navGap * 2) / 3) or (touchNav and 152 or 132) -- 4592
	local prevBox = portrait and Rect(pfr.marginX, navY, navW, navH) or Rect(cx - navW - 158, navY, navW, navH) -- 4595
	local backBox = portrait and Rect(pfr.marginX + navW + navGap, navY, navW, navH) or Rect(cx - 94, navY, 188, navH) -- 4598
	local nextBox = portrait and Rect(pfr.marginX + (navW + navGap) * 2, navY, navW, navH) or Rect(cx + 158, navY, navW, navH) -- 4601
	local function drawNavBtn(box, tag, label) -- 4605
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 4606
		drawSilkVeil( -- 4607
			uiDraw, -- 4607
			uiArt, -- 4607
			"hist_btn_" .. tag, -- 4607
			box.x + box.width * 0.5, -- 4607
			box.y + box.height * 0.5, -- 4607
			box.width, -- 4607
			box.height, -- 4607
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 4607
			hover and 0.86 or 0.72, -- 4607
			2 -- 4607
		) -- 4607
		texts:put( -- 4608
			"xs", -- 4608
			label, -- 4608
			box.x + box.width * 0.5, -- 4608
			box.y + box.height * 0.5, -- 4608
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 4608
			0.5, -- 4608
			0.5, -- 4608
			"Center", -- 4608
			1.4, -- 4608
			0.94, -- 4608
			0.08 -- 4608
		) -- 4608
		return hover and frame.click -- 4609
	end -- 4605
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 4605
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 4613
		self:emitSound("toggle") -- 4614
	end -- 4614
	if drawNavBtn(nextBox, "next", "下一篇") then -- 4614
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 4617
		self:emitSound("toggle") -- 4618
	end -- 4618
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 4618
		self:emitSound("back") -- 4621
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4622
	end -- 4622
	if frame.keys.confirm then -- 4622
		if self.historyCardIndex + 1 < total then -- 4622
			self.historyCardIndex = self.historyCardIndex + 1 -- 4627
			self:emitSound("toggle") -- 4628
		else -- 4628
			self:emitSound("back") -- 4630
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4631
		end -- 4631
	end -- 4631
	return {type = "none"} -- 4634
end -- 4471
return ____exports -- 4471