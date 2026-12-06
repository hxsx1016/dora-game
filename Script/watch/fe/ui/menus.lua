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
		key = "xiaoman_journey", -- 239
		zoneIdx = 0, -- 239
		track = "child", -- 239
		col = 0, -- 239
		visualMode = "3d", -- 239
		route = "child", -- 239
		actCodeOverride = "独行·一", -- 240
		titleOverride = "城外 · 栈台与低拱", -- 241
		shortNameOverride = "城外栈台", -- 242
		lineTagOverride = "小满线", -- 243
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 243
		whisperOverride = "城门已合。跨过木栈道上石阶拉车抬栓，一镜走入荒村与密林。", -- 244
		ruleHint = "分支条件：城门守点结束血量 < 80%（默认掉血即入），视角切换为无缝真 3D 大世界。", -- 245
		previewSlotOverride = "bgFar_outside" -- 246
	}, -- 246
	{ -- 248
		key = "xiaoman_journey", -- 249
		zoneIdx = 1, -- 249
		track = "child", -- 249
		col = 2, -- 249
		visualMode = "3d", -- 249
		route = "child", -- 249
		actCodeOverride = "独行·二", -- 250
		titleOverride = "空村 · 桌下与暗渠", -- 251
		shortNameOverride = "废弃空村", -- 252
		lineTagOverride = "小满线", -- 253
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 253
		whisperOverride = "掷瓶引开拾荒者，俯身钻过木桌与右墙砖拱暗渠，直出北塔密林。", -- 254
		ruleHint = "分支条件：城门受伤(<80%)进入小满 3D 无缝独行线，掷瓶引响钻过右墙暗渠。", -- 255
		previewSlotOverride = "bgFar_village" -- 256
	}, -- 256
	{ -- 258
		key = "xiaoman_journey", -- 259
		zoneIdx = 2, -- 259
		track = "child", -- 259
		col = 4, -- 259
		visualMode = "3d", -- 259
		route = "child", -- 259
		actCodeOverride = "独行·三", -- 260
		titleOverride = "密林 · 夜松与溪湾", -- 261
		shortNameOverride = "北塔密林", -- 262
		lineTagOverride = "小满线", -- 263
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 263
		whisperOverride = "伏草听风避开林中猎犬，过溪湾松窗遥望北塔暖灯。", -- 264
		ruleHint = "分支条件：城门受伤(<80%)进入小满 3D 无缝独行线，伏草听风避犬前行直上塔道。", -- 265
		previewSlotOverride = "bgFar_forest" -- 266
	}, -- 266
	{ -- 268
		key = "xiaoman_journey", -- 269
		zoneIdx = 3, -- 269
		track = "child", -- 269
		col = 6, -- 269
		visualMode = "3d", -- 269
		route = "child", -- 269
		isEnding = true, -- 269
		actCodeOverride = "独行·终", -- 270
		titleOverride = "终章 · 北塔留灯", -- 271
		shortNameOverride = "北塔·留灯", -- 272
		lineTagOverride = "小满终章", -- 273
		volumeTagOverride = "小满独行线 · 终章", -- 274
		whisperOverride = "孤身叩响北塔门，西窗留一盏向西的灯。", -- 275
		ruleHint = "小满线结局（真 3D）：正式局由此线抵达北塔，即记入「留灯」通关档案。", -- 276
		previewSlotOverride = "slide_tower_room_f03_lit" -- 277
	}, -- 277
	{ -- 280
		key = "museum", -- 281
		track = "extra", -- 281
		col = 7, -- 281
		visualMode = "2d", -- 281
		isMuseum = true, -- 281
		titleOverride = "番外 · 博物馆西厅", -- 282
		shortNameOverride = "博物馆", -- 283
		lineTagOverride = "双通关番外", -- 284
		volumeTagOverride = "双结局汇流 · 番外", -- 285
		whisperOverride = "玻璃柜静立晨光之中，那枚宁村所铜腰牌仍在等待回响。", -- 286
		previewSlotOverride = "bgFar_museum" -- 287
	} -- 287
} -- 287
local CHAPTERS = (function() -- 291
	local out = {} -- 292
	local i = 0 -- 293
	do -- 293
		i = 0 -- 294
		while i < #CHAPTER_BLUEPRINTS do -- 294
			local bp = CHAPTER_BLUEPRINTS[i + 1] -- 295
			local idx = roomIndexByKey(bp.key) -- 296
			if idx >= 0 and ROOMS[idx + 1] ~= nil then -- 296
				out[#out + 1] = { -- 298
					room = ROOMS[idx + 1], -- 299
					roomIndex = idx, -- 300
					zoneIdx = bp.zoneIdx, -- 301
					track = bp.track, -- 302
					col = bp.col, -- 303
					route = bp.route, -- 304
					visualMode = bp.visualMode, -- 305
					isHub = bp.isHub, -- 306
					isEnding = bp.isEnding, -- 307
					isMuseum = bp.isMuseum, -- 308
					actCodeOverride = bp.actCodeOverride, -- 309
					titleOverride = bp.titleOverride, -- 310
					shortNameOverride = bp.shortNameOverride, -- 311
					lineTagOverride = bp.lineTagOverride, -- 312
					volumeTagOverride = bp.volumeTagOverride, -- 313
					whisperOverride = bp.whisperOverride, -- 314
					ruleHint = bp.ruleHint, -- 315
					previewSlotOverride = bp.previewSlotOverride -- 316
				} -- 316
			end -- 316
			i = i + 1 -- 294
		end -- 294
	end -- 294
	return out -- 320
end)() -- 291
local COMMON_START = 0 -- 323
local GATE_CHAPTER_IDX = __TS__ArrayFindIndex( -- 324
	CHAPTERS, -- 324
	function(____, c) return c.isHub == true end -- 324
) -- 324
local SOLDIER_START = __TS__ArrayFindIndex( -- 325
	CHAPTERS, -- 325
	function(____, c) return c.track == "soldier" end -- 325
) -- 325
local SOLDIER_END_IDX = __TS__ArrayFindIndex( -- 326
	CHAPTERS, -- 326
	function(____, c) return c.track == "soldier" and c.isEnding == true end -- 326
) -- 326
local CHILD_START = __TS__ArrayFindIndex( -- 327
	CHAPTERS, -- 327
	function(____, c) return c.track == "child" end -- 327
) -- 327
local CHILD_END_IDX = __TS__ArrayFindIndex( -- 328
	CHAPTERS, -- 328
	function(____, c) return c.track == "child" and c.isEnding == true end -- 328
) -- 328
local MUSEUM_CHAPTER_IDX = __TS__ArrayFindIndex( -- 329
	CHAPTERS, -- 329
	function(____, c) return c.isMuseum == true end -- 329
) -- 329
local PAUSE_ITEMS = { -- 332
	{id = "resume", zh = "继续游戏"}, -- 333
	{id = "retry", zh = "重试检查点"}, -- 334
	{id = "controls", zh = "新手教程"}, -- 335
	{id = "assist", zh = "游戏辅助：开"}, -- 336
	{id = "fullscreen", zh = "显示：窗口"}, -- 337
	{id = "chapters", zh = "选择章节"}, -- 338
	{id = "title", zh = "返回标题"}, -- 339
	{id = "quit", zh = "退出游戏"}, -- 340
	{id = "settings", zh = "操控设置"}, -- 341
	{id = "ledger", zh = "行军札记"}, -- 342
	{id = "saves", zh = "存取档案"} -- 343
} -- 343
local VERTICAL_TITLE = {"向", "西", "守", "望"} -- 346
local EPIGRAPH_RIGHT = { -- 347
	"城", -- 347
	"破", -- 347
	"那", -- 347
	"天", -- 347
	"", -- 347
	"他", -- 347
	"留", -- 347
	"下", -- 347
	"断", -- 347
	"后" -- 347
} -- 347
local EPIGRAPH_LEFT = { -- 348
	"她", -- 348
	"独", -- 348
	"自", -- 348
	"走", -- 348
	"向", -- 348
	"北", -- 348
	"塔" -- 348
} -- 348
local function hitIndex(boxes, pointer, inside) -- 378
	if not inside then -- 378
		return -1 -- 380
	end -- 380
	return __TS__ArrayFindIndex( -- 382
		boxes, -- 382
		function(____, box) return box:containsPoint(pointer) end -- 382
	) -- 382
end -- 378
local function computeChapterLayout(w, h, safe) -- 413
	local extraH = math.max(0, h - 720) -- 414
	local marginX = math.max( -- 415
		80, -- 415
		48 + math.max(safe.left, safe.right) -- 415
	) -- 415
	local usableW = math.max(640, w - marginX * 2) -- 416
	local headerW = math.min( -- 417
		174, -- 417
		math.max(142, usableW * 0.16) -- 417
	) -- 417
	local extraColW = math.min( -- 418
		112, -- 418
		math.max(84, usableW * 0.1) -- 418
	) -- 418
	local headerX = marginX -- 419
	local spineX = headerX + headerW + 14 -- 420
	local trackX0 = spineX + 46 -- 421
	local trackX1 = w - marginX - extraColW - 14 -- 422
	local stepX = (trackX1 - trackX0) / 6 -- 423
	local museumX = w - marginX - extraColW * 0.36 -- 424
	local joinX = trackX1 + (museumX - trackX1) * 0.48 -- 425
	local mapShiftY = extraH * 0.26 + safe.bottom * 0.35 -- 427
	local row2Y = 132 + mapShiftY -- 428
	local row1Y = 216 + mapShiftY -- 429
	local row0Y = 302 + mapShiftY -- 430
	local conduitY = 260 + mapShiftY -- 431
	local museumY = (row1Y + row2Y) * 0.5 -- 432
	local veilY = row2Y - 46 -- 433
	local veilH = row0Y + 46 - veilY -- 434
	local winX = marginX -- 436
	local winY = math.max(veilY + veilH + 16, 362 + extraH * 0.45) -- 437
	local topHeadY = h - 54 - safe.top * 0.35 -- 438
	local maxWinH = math.max(196, topHeadY - 42 - winY) -- 439
	local winH = math.min(248, maxWinH) -- 440
	local winW = math.min( -- 441
		462, -- 441
		math.max(336, usableW * 0.415) -- 441
	) -- 441
	local stations = {} -- 443
	local i = 0 -- 444
	do -- 444
		i = 0 -- 445
		while i < #CHAPTERS do -- 445
			local entry = CHAPTERS[i + 1] -- 446
			local sx = trackX0 -- 447
			local sy = row0Y -- 448
			local hitW = math.min(118, stepX * 0.9) -- 449
			local hitH = 62 -- 450
			if entry.track == "common" then -- 450
				sx = trackX0 + entry.col * stepX -- 452
				sy = row0Y -- 453
				hitW = math.min(148, stepX * 1.35) -- 454
			elseif entry.track == "soldier" then -- 454
				sx = trackX0 + entry.col * stepX -- 456
				sy = row1Y -- 457
				hitW = math.min(148, stepX * 1.35) -- 458
			elseif entry.track == "child" then -- 458
				sx = trackX0 + entry.col * stepX -- 460
				sy = row2Y -- 461
				hitW = math.min(148, stepX * 1.35) -- 462
			else -- 462
				sx = museumX -- 464
				sy = museumY -- 465
				hitW = math.max(76, extraColW * 0.86) -- 466
				hitH = 74 -- 467
			end -- 467
			if entry.track ~= "extra" and entry.col == 6 then -- 467
				hitW = math.min( -- 470
					hitW, -- 470
					math.max(36, (joinX - 3 - sx) * 2) -- 470
				) -- 470
			elseif entry.track == "extra" then -- 470
				hitW = math.min( -- 472
					hitW, -- 472
					math.max(36, (sx - (joinX + 3)) * 2) -- 472
				) -- 472
			end -- 472
			stations[#stations + 1] = { -- 474
				x = sx, -- 475
				y = sy, -- 476
				box = Rect(sx - hitW * 0.5, sy - hitH * 0.5, hitW, hitH) -- 477
			} -- 477
			i = i + 1 -- 445
		end -- 445
	end -- 445
	return { -- 481
		marginX = marginX, -- 482
		headerX = headerX, -- 483
		headerW = headerW, -- 484
		spineX = spineX, -- 485
		trackX0 = trackX0, -- 486
		trackX1 = trackX1, -- 487
		stepX = stepX, -- 488
		rowY = {row0Y, row1Y, row2Y}, -- 489
		conduitY = conduitY, -- 490
		joinX = joinX, -- 491
		museumX = museumX, -- 492
		museumY = museumY, -- 493
		veilY = veilY, -- 494
		veilH = veilH, -- 495
		winX = winX, -- 496
		winY = winY, -- 497
		winW = winW, -- 498
		winH = winH, -- 499
		stations = stations -- 500
	} -- 500
end -- 413
--- 竖屏全屏画布门槛（与 platform_mobile.computeAdaptiveViewport 的 portraitUi 门槛一致）。
local function isPortraitCanvas(w, h) -- 505
	return h >= w * 1.35 -- 506
end -- 505
--- 按视觉宽度裁剪单行文本（超宽补「…」），竖屏窄画布下替代整行溢出。
local function fitVisualText(text, maxWidth, fontSize) -- 510
	if visualTextWidth(text, fontSize) <= maxWidth then -- 510
		return text -- 512
	end -- 512
	local ellipse = "…" -- 514
	local out = "" -- 515
	local i = 0 -- 516
	while i < #text do -- 516
		local b = __TS__StringCharCodeAt(text, i) -- 518
		local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 519
		local next = out .. __TS__StringSlice(text, i, i + step) -- 520
		if visualTextWidth(next .. ellipse, fontSize) > maxWidth then -- 520
			break -- 522
		end -- 522
		out = next -- 524
		i = i + step -- 525
	end -- 525
	return out .. ellipse -- 527
end -- 510
--- 竖屏底部预留：触摸 overlay（方向键/确认/返回 + 提示条）绘制在菜单之上，
-- 其纵向占用约 168dp ≈ 252 设计单位，正文与页脚一律不占用此区。
local PORTRAIT_BOTTOM_RESERVE = 268 -- 534
local function computePortraitFrame(w, h, safe) -- 546
	local marginX = math.max( -- 547
		18, -- 547
		math.min( -- 547
			44, -- 547
			10 + math.max(safe.left, safe.right) -- 547
		) -- 547
	) -- 547
	local topY = h - math.max(10, safe.top * 0.55) - 26 -- 548
	local bottomY = PORTRAIT_BOTTOM_RESERVE + math.max(0, safe.bottom * 0.4) -- 549
	return { -- 550
		marginX = marginX, -- 551
		centerX = w * 0.5, -- 552
		contentW = w - marginX * 2, -- 553
		topY = topY, -- 554
		bottomY = bottomY -- 555
	} -- 555
end -- 546
local function computeChapterPortraitLayout(w, h, safe) -- 582
	local fr = computePortraitFrame(w, h, safe) -- 583
	local m = fr.marginX -- 584
	local headerY = fr.topY -- 585
	local winMaxW = w - m * 2 -- 586
	local winTop = headerY - 34 -- 587
	local winHMax = math.floor(winMaxW * 9 / 16 + 0.5) -- 588
	local actionH = math.max( -- 589
		96, -- 589
		math.min( -- 589
			128, -- 589
			math.floor(h * 0.1 + 0.5) -- 589
		) -- 589
	) -- 589
	local listBottomFixed = fr.bottomY + actionH + 6 -- 590
	local winH = winHMax -- 592
	local listTop = 0 -- 593
	local space = 0 -- 594
	local rowH = 0 -- 595
	local guard = 0 -- 596
	while guard < 14 do -- 596
		local winY = winTop - winH -- 598
		local infoTitleY = winY - 26 -- 599
		local infoVolY = infoTitleY - 26 -- 600
		local infoWhisperY = infoVolY - 24 -- 601
		local infoRuleY = infoWhisperY - 24 -- 602
		listTop = infoRuleY - 42 -- 603
		space = math.max(60, listTop - listBottomFixed) -- 604
		rowH = math.floor(space / 9) -- 605
		if rowH >= 40 or winH <= 150 then -- 605
			break -- 607
		end -- 607
		winH = math.max(150, winH - 16) -- 609
		guard = guard + 1 -- 610
	end -- 610
	local winW = math.min( -- 612
		winMaxW, -- 612
		math.floor(winH * 16 / 9 + 0.5) -- 612
	) -- 612
	local winX = m + math.floor((winMaxW - winW) * 0.5 + 0.5) -- 613
	local winY = winTop - winH -- 614
	local infoTitleY = winY - 26 -- 615
	local infoVolY = infoTitleY - 26 -- 616
	local infoWhisperY = infoVolY - 24 -- 617
	local infoRuleY = infoWhisperY - 24 -- 618
	rowH = math.max( -- 619
		20, -- 619
		math.min(58, rowH) -- 619
	) -- 619
	local rowsSlack = math.max(0, space - rowH * 9) -- 620
	local top = listTop - math.floor(rowsSlack * 0.5) -- 621
	local rows = { -- 622
		top - rowH * 0.5, -- 623
		top - rowH * 1.5, -- 624
		top - rowH * 2.5, -- 625
		top - rowH * 3.5, -- 626
		top - rowH * 4.5, -- 627
		top - rowH * 5.5, -- 628
		top - rowH * 6.5, -- 629
		top - rowH * 7.5, -- 630
		top - rowH * 8.5 -- 631
	} -- 631
	local halfW = winMaxW * 0.5 -- 633
	local stations = {} -- 634
	local i = 0 -- 635
	do -- 635
		i = 0 -- 636
		while i < #CHAPTERS do -- 636
			local entry = CHAPTERS[i + 1] -- 637
			local rowIdx = 0 -- 638
			local boxX = m -- 639
			local boxW = winMaxW -- 640
			if entry.track == "soldier" then -- 640
				rowIdx = 4 + math.min( -- 642
					3, -- 642
					math.floor(entry.col / 2) -- 642
				) -- 642
				boxX = m -- 643
				boxW = halfW -- 644
			elseif entry.track == "child" then -- 644
				rowIdx = 4 + math.min( -- 646
					3, -- 646
					math.floor(entry.col / 2) -- 646
				) -- 646
				boxX = m + halfW -- 647
				boxW = halfW -- 648
			elseif entry.track == "extra" then -- 648
				rowIdx = 8 -- 650
			else -- 650
				rowIdx = math.min( -- 652
					3, -- 652
					math.floor(entry.col / 2) -- 652
				) -- 652
			end -- 652
			local cy = rows[rowIdx + 1] -- 654
			stations[#stations + 1] = { -- 655
				x = boxX + 26, -- 656
				y = cy, -- 657
				box = Rect(boxX, cy - rowH * 0.5, boxW, rowH) -- 658
			} -- 658
			i = i + 1 -- 636
		end -- 636
	end -- 636
	return { -- 661
		marginX = m, -- 662
		headerY = headerY, -- 663
		winX = winX, -- 664
		winY = winY, -- 665
		winW = winW, -- 666
		winH = winH, -- 667
		infoTitleY = infoTitleY, -- 668
		infoVolY = infoVolY, -- 669
		infoWhisperY = infoWhisperY, -- 670
		infoRuleY = infoRuleY, -- 671
		listTop = top, -- 672
		listBottom = listBottomFixed, -- 673
		rowH = rowH, -- 674
		rowY = rows, -- 675
		halfW = halfW, -- 676
		actionY = fr.bottomY + 6, -- 677
		actionH = actionH, -- 678
		stations = stations -- 679
	} -- 679
end -- 582
local function drawDiamond(draw, cx, cy, r, fill, borderW, borderCol) -- 683
	if borderW == nil then -- 683
		borderW = 0 -- 689
	end -- 689
	local pts = { -- 692
		Vec2(cx, cy + r), -- 693
		Vec2(cx + r, cy), -- 694
		Vec2(cx, cy - r), -- 695
		Vec2(cx - r, cy) -- 696
	} -- 696
	if borderW > 0 and borderCol ~= nil then -- 696
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 699
	else -- 699
		draw:drawPolygon(pts, fill) -- 701
	end -- 701
end -- 683
local function drawDashedSegment(draw, x0, y0, x1, y1, width, color, dash, gap) -- 705
	if dash == nil then -- 705
		dash = 6 -- 713
	end -- 713
	if gap == nil then -- 713
		gap = 5 -- 714
	end -- 714
	local dx = x1 - x0 -- 716
	local dy = y1 - y0 -- 717
	local len = math.sqrt(dx * dx + dy * dy) -- 718
	if len < 1 then -- 718
		return -- 720
	end -- 720
	local ux = dx / len -- 722
	local uy = dy / len -- 723
	local d = 0 -- 724
	while d < len do -- 724
		local ____end = math.min(len, d + dash) -- 726
		draw:drawSegment( -- 727
			Vec2(x0 + ux * d, y0 + uy * d), -- 728
			Vec2(x0 + ux * ____end, y0 + uy * ____end), -- 729
			width, -- 730
			color -- 731
		) -- 731
		d = d + (dash + gap) -- 733
	end -- 733
end -- 705
local function drawChevron(draw, cx, cy, size, dirX, dirY, width, color) -- 737
	local px = -dirY -- 748
	local py = dirX -- 749
	local tip = Vec2(cx + dirX * size * 0.55, cy + dirY * size * 0.55) -- 750
	local wingA = Vec2(cx - dirX * size * 0.45 + px * size * 0.55, cy - dirY * size * 0.45 + py * size * 0.55) -- 751
	local wingB = Vec2(cx - dirX * size * 0.45 - px * size * 0.55, cy - dirY * size * 0.45 - py * size * 0.55) -- 752
	draw:drawSegment(wingA, tip, width, color) -- 753
	draw:drawSegment(wingB, tip, width, color) -- 754
end -- 737
local function nearestOnTrack(track, col) -- 757
	local best = -1 -- 758
	local bestDist = 999 -- 759
	local i = 0 -- 760
	do -- 760
		i = 0 -- 761
		while i < #CHAPTERS do -- 761
			do -- 761
				local c = CHAPTERS[i + 1] -- 762
				if c.track ~= track then -- 762
					goto __continue48 -- 764
				end -- 764
				local dist = math.abs(c.col - col) -- 766
				if dist < bestDist then -- 766
					bestDist = dist -- 768
					best = i -- 769
				end -- 769
			end -- 769
			::__continue48:: -- 769
			i = i + 1 -- 761
		end -- 761
	end -- 761
	return best -- 772
end -- 757
____exports.MenuRenderer = __TS__Class() -- 775
local MenuRenderer = ____exports.MenuRenderer -- 775
MenuRenderer.name = "MenuRenderer" -- 775
function MenuRenderer.prototype.____constructor(self) -- 775
	self.selected = 0 -- 776
	self.chapterSelected = 0 -- 777
	self.gatePreviewPreset = "full" -- 779
	self.pauseSelected = 0 -- 780
	self.settingsSelected = 0 -- 781
	self.saveSelected = 0 -- 782
	self.saveActionSelected = 0 -- 783
	self.epilogueSelected = 0 -- 784
	self.epilogueEnding = "lamp" -- 785
	self.epilogueBothCleared = false -- 786
	self.historyCardIndex = 0 -- 787
	self.historyFromEpilogue = false -- 788
	self.touchPressActive = false -- 789
	self.touchStartX = 0 -- 790
	self.touchStartY = 0 -- 791
	self.touchMovedDist = 0 -- 792
	self.hasSession = false -- 794
	self.sessionLabel = "" -- 796
	self.sessionRoomKey = "" -- 798
	self.sessionRoute = "" -- 799
	self.archiveChildCleared = false -- 801
	self.archiveSoldierCleared = false -- 802
	self.archiveMuseumSeen = false -- 803
	self.saveSlots = {} -- 805
	self.tutorialBook = __TS__New(TutorialBookRenderer) -- 835
	self.controlsTab = "kbm" -- 837
	self.chaptersFromPause = false -- 857
	self.lastEndingSelected = SOLDIER_END_IDX >= 0 and SOLDIER_END_IDX or 0 -- 858
	self.chapterMuseumConfirm = false -- 859
	self.chapterMuseumConfirmSel = 1 -- 860
	self.pauseShowControls = false -- 861
	self.pauseShowSettings = false -- 862
	self.pauseShowSaves = false -- 863
	self.unsavedExitSel = 1 -- 865
	self.archiveMuseumInProgress = false -- 866
	self.titleConfirmNewGame = false -- 867
	self.titleConfirmSel = 1 -- 868
	self.titleTutorialPrompt = false -- 869
	self.titleTutorialSel = 0 -- 870
	self.settingsClearConfirm = false -- 872
	self.settingsClearSel = 1 -- 873
	self.saveConfirmKind = "" -- 875
	self.saveConfirmSlot = 1 -- 876
	self.saveConfirmSel = 1 -- 877
	self.controlsTabManual = false -- 878
	self.queuedKeys = {} -- 879
	self.queuedBack = false -- 880
	self.queuedSkip = false -- 881
	self.queuedPrevTab = false -- 882
	self.queuedNextTab = false -- 883
	self.splashTime = 0 -- 884
	self.splashGuardT = 0 -- 885
	self.time = 0 -- 886
end -- 775
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 807
	self.sessionRoomKey = roomKey -- 808
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 809
end -- 807
function MenuRenderer.prototype.setArchiveState(self, archive) -- 812
	self.archiveChildCleared = archive.childCleared == true -- 813
	self.archiveSoldierCleared = archive.soldierCleared == true -- 814
	self.archiveMuseumSeen = archive.museumSeen == true -- 815
	local mp = archive.museumPhase -- 816
	self.archiveMuseumInProgress = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 817
	self:syncContinueState() -- 818
end -- 812
function MenuRenderer.prototype.getChapterCount(self) -- 821
	return #CHAPTERS -- 822
end -- 821
function MenuRenderer.prototype.getChapterStationBox(self, index, w, h, safe) -- 825
	if safe == nil then -- 825
		safe = ZERO_SAFE_INSETS -- 825
	end -- 825
	if index < 0 or index >= #CHAPTERS then -- 825
		return nil -- 827
	end -- 827
	if isPortraitCanvas(w, h) then -- 827
		local ____opt_0 = computeChapterPortraitLayout(w, h, safe).stations[index + 1] -- 827
		return ____opt_0 and ____opt_0.box -- 830
	end -- 830
	local ____opt_2 = computeChapterLayout(w, h, safe).stations[index + 1] -- 830
	return ____opt_2 and ____opt_2.box -- 832
end -- 825
function MenuRenderer.prototype.emitSound(self, kind) -- 851
	if self.onUiSound ~= nil then -- 851
		self:onUiSound(kind) -- 853
	end -- 853
end -- 851
function MenuRenderer.prototype.resetSplash(self) -- 888
	self.splashTime = 0 -- 889
	self.splashGuardT = 0 -- 890
	self.queuedSkip = false -- 891
	self:resetInput() -- 892
end -- 888
function MenuRenderer.prototype.focusQuit(self, screen) -- 896
	if screen == "title" then -- 896
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 898
			TITLE_ITEMS, -- 900
			function(____, it) return it.id ~= "quit" end -- 900
		) -- 900
		local items = self.hasSession and ({ -- 901
			{id = "continue", zh = "继续游戏"}, -- 902
			table.unpack(baseItems) -- 902
		}) or baseItems -- 902
		local qIdx = __TS__ArrayFindIndex( -- 904
			items, -- 904
			function(____, it) return it.id == "quit" end -- 904
		) -- 904
		if qIdx >= 0 then -- 904
			self.selected = qIdx -- 906
		end -- 906
		self.titleConfirmNewGame = false -- 908
	elseif screen == "play" then -- 908
		self.unsavedExit = nil -- 910
		self.pauseShowControls = false -- 911
		self.pauseShowSettings = false -- 912
		self.pauseShowSaves = false -- 913
		self.saveConfirmKind = "" -- 914
		local allowFs = canToggleFullscreen() -- 915
		local allowQuit = canQuitApp() -- 916
		local pauseItems = __TS__ArrayFilter( -- 917
			PAUSE_ITEMS, -- 917
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 917
		) -- 917
		local qIdx = __TS__ArrayFindIndex( -- 922
			pauseItems, -- 922
			function(____, item) return item.id == "quit" end -- 922
		) -- 922
		if qIdx >= 0 then -- 922
			self.pauseSelected = qIdx -- 924
		end -- 924
	end -- 924
	self:resetInput() -- 927
end -- 896
function MenuRenderer.prototype.isShowingPauseControls(self) -- 930
	return self.pauseShowControls -- 931
end -- 930
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 934
	return self.pauseShowSettings -- 935
end -- 934
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 938
	return self.pauseShowSaves -- 939
end -- 938
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 942
	return self.titleConfirmNewGame -- 943
end -- 942
function MenuRenderer.prototype.isShowingTitleTutorialPrompt(self) -- 946
	return self.titleTutorialPrompt -- 947
end -- 946
function MenuRenderer.prototype.isShowingChapterMuseumConfirm(self) -- 950
	return self.chapterMuseumConfirm -- 951
end -- 950
function MenuRenderer.prototype.syncContinueState(self) -- 954
	local best -- 956
	local i = 0 -- 957
	do -- 957
		i = 0 -- 958
		while i < #self.saveSlots do -- 958
			do -- 958
				local slot = self.saveSlots[i + 1] -- 959
				if not slot.exists then -- 959
					goto __continue78 -- 961
				end -- 961
				if best == nil or slot.savedAt > best.savedAt then -- 961
					best = slot -- 964
				end -- 964
			end -- 964
			::__continue78:: -- 964
			i = i + 1 -- 958
		end -- 958
	end -- 958
	if best ~= nil then -- 958
		self.hasSession = true -- 968
		self.sessionRoute = best.route -- 969
		self:setSessionRoomKey(best.roomKey) -- 970
	elseif self.archiveMuseumInProgress then -- 970
		self.hasSession = true -- 972
		self.sessionRoute = "" -- 973
		self:setSessionRoomKey("museum") -- 974
	else -- 974
		self.hasSession = false -- 976
		self.sessionRoute = "" -- 977
		self:setSessionRoomKey("") -- 978
	end -- 978
end -- 954
function MenuRenderer.prototype.refreshSaveSlots(self) -- 982
	self.saveSlots = listSaveSlots() -- 983
	self:syncContinueState() -- 984
end -- 982
function MenuRenderer.prototype.openSaves(self, fromPause) -- 987
	if fromPause == nil then -- 987
		fromPause = false -- 987
	end -- 987
	self:refreshSaveSlots() -- 988
	self.saveSelected = fromPause and 1 or 0 -- 989
	self.saveActionSelected = 0 -- 990
	self.saveConfirmKind = "" -- 991
	self.saveConfirmSel = 1 -- 992
	self.pauseShowControls = false -- 993
	self.pauseShowSettings = false -- 994
	self.pauseShowSaves = fromPause -- 995
	self:resetInput() -- 996
end -- 987
function MenuRenderer.prototype.openSettings(self) -- 999
	self.settingsSelected = 0 -- 1000
	self.settingsClearConfirm = false -- 1001
	self.settingsClearSel = 1 -- 1002
	self.titleConfirmNewGame = false -- 1003
	self:resetInput() -- 1004
end -- 999
function MenuRenderer.prototype.openPauseSettings(self) -- 1007
	self.pauseShowControls = false -- 1008
	self.pauseShowSaves = false -- 1009
	self.pauseShowSettings = true -- 1010
	self.settingsSelected = 0 -- 1011
	self:resetInput() -- 1012
end -- 1007
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 1015
	return self.chaptersFromPause -- 1016
end -- 1015
function MenuRenderer.prototype.openChapters(self, roomIndex, route, zoneIdx) -- 1019
	if route == nil then -- 1019
		route = "" -- 1019
	end -- 1019
	self.unsavedExit = nil -- 1020
	self.chaptersFromPause = roomIndex ~= nil -- 1021
	self.chapterMuseumConfirm = false -- 1022
	self.chapterMuseumConfirmSel = 1 -- 1023
	local targetKey = roomIndex ~= nil and ROOMS[roomIndex + 1] ~= nil and ROOMS[roomIndex + 1].key or "" -- 1024
	local desiredRoute = route ~= "" and route or ((targetKey == "tower" or targetKey == "xiaoman_journey") and "child" or "") -- 1025
	local lookupRoomIndex = roomIndex -- 1028
	local lookupZoneIdx = zoneIdx -- 1029
	if targetKey == "outside" then -- 1029
		lookupRoomIndex = roomIndexByKey("xiaoman_journey") -- 1031
		lookupZoneIdx = 0 -- 1032
	elseif targetKey == "village" then -- 1032
		lookupRoomIndex = roomIndexByKey("xiaoman_journey") -- 1034
		lookupZoneIdx = 1 -- 1035
	elseif targetKey == "forest" then -- 1035
		lookupRoomIndex = roomIndexByKey("xiaoman_journey") -- 1037
		lookupZoneIdx = 2 -- 1038
	elseif targetKey == "tower" and desiredRoute == "child" then -- 1038
		lookupRoomIndex = roomIndexByKey("xiaoman_journey") -- 1040
		lookupZoneIdx = 3 -- 1041
	end -- 1041
	local found = __TS__ArrayFindIndex( -- 1043
		CHAPTERS, -- 1043
		function(____, chapter) return chapter.roomIndex == lookupRoomIndex and (lookupZoneIdx == nil or chapter.zoneIdx == nil or chapter.zoneIdx == lookupZoneIdx) and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 1043
	) -- 1043
	if found < 0 and lookupRoomIndex ~= nil then -- 1043
		found = __TS__ArrayFindIndex( -- 1047
			CHAPTERS, -- 1047
			function(____, chapter) return chapter.roomIndex == lookupRoomIndex and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 1047
		) -- 1047
	end -- 1047
	self.chapterSelected = math.max(0, found) -- 1050
	local ____opt_4 = CHAPTERS[self.chapterSelected + 1] -- 1050
	if ____opt_4 and ____opt_4.isEnding then -- 1050
		self.lastEndingSelected = self.chapterSelected -- 1052
	end -- 1052
	self.pauseShowControls = false -- 1054
	self.pauseShowSettings = false -- 1055
	self.pauseShowSaves = false -- 1056
	self.titleConfirmNewGame = false -- 1057
	self:resetInput() -- 1058
end -- 1019
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 1061
	self.unsavedExit = action -- 1062
	self.unsavedExitSel = 1 -- 1063
	self.chapterMuseumConfirm = false -- 1064
	self.chapterMuseumConfirmSel = 1 -- 1065
	self:resetInput() -- 1066
end -- 1061
function MenuRenderer.prototype.openPause(self) -- 1069
	self.unsavedExit = nil -- 1070
	self.chapterMuseumConfirm = false -- 1071
	self.chapterMuseumConfirmSel = 1 -- 1072
	self.pauseSelected = 0 -- 1073
	self.pauseShowControls = false -- 1074
	self.pauseShowSettings = false -- 1075
	self.pauseShowSaves = false -- 1076
	self.saveConfirmKind = "" -- 1077
	self:resetInput() -- 1078
end -- 1069
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 1081
	if ending == nil then -- 1081
		ending = "lamp" -- 1081
	end -- 1081
	if bothCleared == nil then -- 1081
		bothCleared = false -- 1081
	end -- 1081
	self.epilogueEnding = ending -- 1082
	self.epilogueBothCleared = bothCleared -- 1083
	self.epilogueSelected = 0 -- 1084
	self:resetInput() -- 1085
end -- 1081
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 1088
	if fromEpilogue == nil then -- 1088
		fromEpilogue = true -- 1088
	end -- 1088
	self.historyFromEpilogue = fromEpilogue -- 1089
	self.historyCardIndex = 0 -- 1090
	self:resetInput() -- 1091
end -- 1088
function MenuRenderer.prototype.triggerBack(self) -- 1095
	self.queuedBack = true -- 1096
end -- 1095
function MenuRenderer.prototype.resetInput(self) -- 1100
	self.queuedKeys = {} -- 1101
	self.queuedBack = false -- 1102
	self.queuedSkip = false -- 1103
	self.queuedPrevTab = false -- 1104
	self.queuedNextTab = false -- 1105
	self.controlsTabManual = false -- 1106
	self.touchPressActive = false -- 1107
	self.touchMovedDist = 0 -- 1108
end -- 1100
function MenuRenderer.prototype.onKeyEvent(self, key) -- 1112
	self.queuedSkip = true -- 1113
	if key == "Up" or key == "W" then -- 1113
		self.queuedKeys.up = true -- 1115
	elseif key == "Down" or key == "S" then -- 1115
		self.queuedKeys.down = true -- 1117
	elseif key == "Left" or key == "A" then -- 1117
		self.queuedKeys.left = true -- 1119
	elseif key == "Right" or key == "D" then -- 1119
		self.queuedKeys.right = true -- 1121
	elseif key == "Return" or key == "Space" then -- 1121
		self.queuedKeys.confirm = true -- 1123
	elseif key == "Escape" then -- 1123
		self.queuedBack = true -- 1125
	elseif key == "Q" or key == "Tab" then -- 1125
		self.queuedPrevTab = true -- 1127
	elseif key == "E" then -- 1127
		self.queuedNextTab = true -- 1129
	end -- 1129
end -- 1112
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 1133
	local queued = self.queuedKeys -- 1134
	local guarded = self.splashGuardT > 0 -- 1135
	local touchMode = input:isTouchMode() -- 1138
	local useUiPtr = input.uiInside or input.uiPressed or input.uiReleased -- 1139
	local rawX = useUiPtr and input.uiX or input.mx -- 1140
	local rawY = useUiPtr and input.uiY or input.my -- 1141
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 1142
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 1143
	local ____useUiPtr_6 -- 1144
	if useUiPtr then -- 1144
		____useUiPtr_6 = input.uiInside -- 1144
	else -- 1144
		____useUiPtr_6 = input.inside -- 1144
	end -- 1144
	local inside = ____useUiPtr_6 -- 1144
	local ptrX = rawX / scale -- 1145
	local ptrY = rawY / scale -- 1146
	local click = false -- 1148
	local swipeLeft = false -- 1149
	local swipeRight = false -- 1150
	if touchMode and useUiPtr then -- 1150
		if input.uiPressed then -- 1150
			self.touchPressActive = true -- 1154
			self.touchStartX = ptrX -- 1155
			self.touchStartY = ptrY -- 1156
			self.touchMovedDist = 0 -- 1157
		end -- 1157
		if input.uiHeld and self.touchPressActive then -- 1157
			local d = math.sqrt((ptrX - self.touchStartX) * (ptrX - self.touchStartX) + (ptrY - self.touchStartY) * (ptrY - self.touchStartY)) -- 1160
			if d > self.touchMovedDist then -- 1160
				self.touchMovedDist = d -- 1162
			end -- 1162
		end -- 1162
		if input.uiReleased then -- 1162
			local sdx = ptrX - self.touchStartX -- 1166
			local sdy = ptrY - self.touchStartY -- 1167
			if self.touchPressActive and math.abs(sdx) >= 56 and math.abs(sdx) > math.abs(sdy) * 1.4 then -- 1167
				swipeLeft = sdx < 0 -- 1169
				swipeRight = sdx > 0 -- 1170
			elseif not self.touchPressActive or self.touchMovedDist <= 26 then -- 1170
				click = input.uiInside -- 1172
			end -- 1172
			self.touchPressActive = false -- 1174
			self.touchMovedDist = 0 -- 1175
		end -- 1175
	else -- 1175
		local ____useUiPtr_7 -- 1178
		if useUiPtr then -- 1178
			____useUiPtr_7 = input.uiInside and input.uiPressed -- 1178
		else -- 1178
			____useUiPtr_7 = input.inside and input.fire.pressed -- 1178
		end -- 1178
		click = ____useUiPtr_7 -- 1178
	end -- 1178
	local frame = { -- 1181
		keys = { -- 1182
			up = queued.up == true or input.navUp, -- 1183
			down = queued.down == true or input.navDown, -- 1184
			left = queued.left == true or input.navLeft, -- 1185
			right = queued.right == true or input.navRight, -- 1186
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 1187
		}, -- 1187
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 1189
		prevTab = self.queuedPrevTab or input.navPrevTab, -- 1190
		nextTab = self.queuedNextTab or input.navNextTab, -- 1191
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 1192
		pointer = Vec2(ptrX, ptrY), -- 1193
		inside = inside, -- 1194
		click = not guarded and click, -- 1195
		rightClick = not guarded and input.uiRightPressed, -- 1196
		wheelY = input.uiWheelY, -- 1197
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 1198
		touchHeld = touchMode and input.uiHeld and inside, -- 1199
		swipeLeft = not guarded and swipeLeft, -- 1200
		swipeRight = not guarded and swipeRight, -- 1201
		mode = input.inputMode, -- 1202
		layout = input.gamepadLayout, -- 1203
		safe = safe -- 1204
	} -- 1204
	self.queuedKeys = {} -- 1206
	self.queuedBack = false -- 1207
	self.queuedSkip = false -- 1208
	self.queuedPrevTab = false -- 1209
	self.queuedNextTab = false -- 1210
	return frame -- 1211
end -- 1133
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 1214
	if allowWheel == nil then -- 1214
		allowWheel = true -- 1214
	end -- 1214
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1215
	if (frame.click or frame.touchHeld) and hit >= 0 then -- 1215
		return hit -- 1217
	end -- 1217
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 1217
		return (selected + #boxes - 1) % #boxes -- 1220
	end -- 1220
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 1220
		return (selected + 1) % #boxes -- 1223
	end -- 1223
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 1225
end -- 1214
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 1228
	if safeUi == nil then -- 1228
		safeUi = ZERO_SAFE_INSETS -- 1244
	end -- 1244
	self.time = self.time + dt -- 1246
	if self.splashGuardT > 0 then -- 1246
		self.splashGuardT = math.max( -- 1248
			0, -- 1248
			self.splashGuardT - math.min( -- 1248
				0.05, -- 1248
				math.max(0, dt) -- 1248
			) -- 1248
		) -- 1248
	end -- 1248
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 1250
	if screen ~= "splash" or splashDissolving then -- 1250
		if isPortraitCanvas(w, h) then -- 1250
			local artW = w -- 1254
			local artH = math.floor(artW * 9 / 16 + 0.5) -- 1255
			local artCy = h - math.max(0, safeUi.top * uiScale) - artH * 0.5 -- 1256
			if not backdropArt:tryPlace( -- 1256
				"title_backdrop", -- 1257
				"menu_landscape", -- 1257
				w * 0.5, -- 1257
				artCy, -- 1257
				artW, -- 1257
				artH -- 1257
			) then -- 1257
				stage:drawMenuBackdrop( -- 1258
					bgDraw, -- 1258
					bgGlow, -- 1258
					w, -- 1258
					h, -- 1258
					self.time -- 1258
				) -- 1258
			end -- 1258
			local inkBottom = math.max(0, artCy - artH * 0.5) -- 1260
			fillVGradRect( -- 1261
				bgDraw, -- 1261
				0, -- 1261
				0, -- 1261
				w, -- 1261
				inkBottom + artH * 0.2, -- 1261
				Color(8, 10, 16, 242), -- 1261
				Color(8, 10, 16, 0) -- 1261
			) -- 1261
		else -- 1261
			local artW = math.max(w, h * 16 / 9) -- 1263
			local artH = artW * 9 / 16 -- 1264
			if not backdropArt:tryPlace( -- 1264
				"title_backdrop", -- 1265
				"menu_landscape", -- 1265
				w * 0.5, -- 1265
				(h - artH) * 0.5, -- 1265
				artW, -- 1265
				artH -- 1265
			) then -- 1265
				stage:drawMenuBackdrop( -- 1266
					bgDraw, -- 1266
					bgGlow, -- 1266
					w, -- 1266
					h, -- 1266
					self.time -- 1266
				) -- 1266
			end -- 1266
		end -- 1266
	end -- 1266
	local frame = self:readFrame(input, uiScale, safeUi) -- 1271
	w = w / uiScale -- 1272
	h = h / uiScale -- 1273
	if screen == "splash" then -- 1273
		return self:drawSplash( -- 1276
			dt, -- 1276
			frame, -- 1276
			uiDraw, -- 1276
			uiArt, -- 1276
			texts, -- 1276
			w, -- 1276
			h -- 1276
		) -- 1276
	end -- 1276
	if screen == "title" then -- 1276
		return self:drawTitle( -- 1279
			frame, -- 1279
			input, -- 1279
			uiDraw, -- 1279
			uiInkDraw, -- 1279
			uiArt, -- 1279
			uiGlow, -- 1279
			texts, -- 1279
			w, -- 1279
			h -- 1279
		) -- 1279
	end -- 1279
	if screen == "chapters" then -- 1279
		if self.unsavedExit ~= nil then -- 1279
			return self:drawUnsavedExit( -- 1283
				self.unsavedExit, -- 1283
				frame, -- 1283
				uiDraw, -- 1283
				uiInkDraw, -- 1283
				uiArt, -- 1283
				texts, -- 1283
				w, -- 1283
				h -- 1283
			) -- 1283
		end -- 1283
		return self:drawChapters( -- 1285
			frame, -- 1285
			uiDraw, -- 1285
			uiInkDraw, -- 1285
			uiArt, -- 1285
			uiGlow, -- 1285
			texts, -- 1285
			w, -- 1285
			h -- 1285
		) -- 1285
	end -- 1285
	if screen == "saves" then -- 1285
		return self:drawSavesPanel( -- 1288
			frame, -- 1288
			uiDraw, -- 1288
			uiInkDraw, -- 1288
			uiArt, -- 1288
			uiGlow, -- 1288
			texts, -- 1288
			w, -- 1288
			h, -- 1288
			false, -- 1288
			false -- 1288
		) -- 1288
	end -- 1288
	if screen == "settings" then -- 1288
		if self:drawPauseSettings( -- 1288
			frame, -- 1291
			input, -- 1291
			uiDraw, -- 1291
			uiInkDraw, -- 1291
			uiArt, -- 1291
			uiGlow, -- 1291
			texts, -- 1291
			w, -- 1291
			h, -- 1291
			true -- 1291
		) then -- 1291
			return {type = "backTitle"} -- 1292
		end -- 1292
		return {type = "none"} -- 1294
	end -- 1294
	if screen == "epilogue" then -- 1294
		return self:drawEpilogue( -- 1297
			frame, -- 1297
			uiDraw, -- 1297
			uiInkDraw, -- 1297
			uiArt, -- 1297
			uiGlow, -- 1297
			texts, -- 1297
			w, -- 1297
			h -- 1297
		) -- 1297
	end -- 1297
	if screen == "history" then -- 1297
		return self:drawHistory( -- 1300
			frame, -- 1300
			uiDraw, -- 1300
			uiInkDraw, -- 1300
			uiArt, -- 1300
			uiGlow, -- 1300
			texts, -- 1300
			w, -- 1300
			h -- 1300
		) -- 1300
	end -- 1300
	return self:drawControls( -- 1302
		dt, -- 1302
		frame, -- 1302
		uiDraw, -- 1302
		uiInkDraw, -- 1302
		uiArt, -- 1302
		uiGlow, -- 1302
		texts, -- 1302
		w, -- 1302
		h, -- 1302
		"返回标题", -- 1302
		true -- 1302
	) -- 1302
end -- 1228
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 1311
	local safeDt = math.min( -- 1320
		0.1, -- 1320
		math.max(0, dt) -- 1320
	) -- 1320
	self.splashTime = self.splashTime + safeDt -- 1321
	local t = self.splashTime -- 1322
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 1324
	if wantSkip or t >= 4.65 then -- 1324
		self.splashTime = 0 -- 1326
		if wantSkip then -- 1326
			self.splashGuardT = 0.18 -- 1328
		end -- 1328
		return {type = "splashDone"} -- 1330
	end -- 1330
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 1333
	local bgR = t < 2.2 and 13 or 11 -- 1334
	local bgG = t < 2.2 and 16 or 13 -- 1335
	local bgB = t < 2.2 and 24 or 19 -- 1336
	uiDraw:drawRect( -- 1337
		Rect(0, 0, w, h), -- 1337
		Color( -- 1337
			bgR, -- 1337
			bgG, -- 1337
			bgB, -- 1337
			math.floor(255 * fadeOutCurtain + 0.5) -- 1337
		) -- 1337
	) -- 1337
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 1339
		if localT <= 0 or localT >= endT then -- 1339
			return 0 -- 1340
		end -- 1340
		if localT < fadeIn then -- 1340
			local u = localT / fadeIn -- 1342
			return u * u * (3 - 2 * u) -- 1343
		end -- 1343
		if localT <= holdEnd then -- 1343
			return 1 -- 1345
		end -- 1345
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 1346
		return 1 - u * u * (3 - 2 * u) -- 1347
	end -- 1339
	local portrait = isPortraitCanvas(w, h) -- 1350
	local mistW = portrait and math.min(w * 0.86, 520) or 560 -- 1351
	if t < 2.2 then -- 1351
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 1353
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 1354
		local logoH = (portrait and math.min(384, h * 0.5, w * 0.92 * 0.5) or math.min(384, h * 0.54)) * scaleBreath -- 1356
		if not uiArt:tryPlace( -- 1356
			"brand_team_logo", -- 1357
			"splash_team_logo", -- 1357
			w * 0.5, -- 1357
			h * 0.54, -- 1357
			logoH * 2, -- 1357
			logoH, -- 1357
			{opacity = alpha, layer = 2} -- 1357
		) then -- 1357
			texts:put( -- 1358
				"banner", -- 1358
				"OUTSIDER", -- 1358
				w * 0.5, -- 1358
				h * 0.52, -- 1358
				toColor(PALETTE.textBright), -- 1358
				0.5, -- 1358
				0.5, -- 1358
				"Center", -- 1358
				6, -- 1358
				alpha, -- 1358
				0 -- 1358
			) -- 1358
		end -- 1358
		texts:put( -- 1360
			"xs", -- 1360
			"Powered by Dora SSR", -- 1360
			w * 0.5, -- 1360
			portrait and 184 + frame.safe.bottom * 0.4 or 58 + frame.safe.bottom * 0.4, -- 1360
			toColor(PALETTE.textDim), -- 1360
			0.5, -- 1360
			0.5, -- 1360
			"Center", -- 1360
			1.8, -- 1360
			alpha * 0.62, -- 1360
			0 -- 1360
		) -- 1360
	elseif t < 4.25 then -- 1360
		local localT = t - 2.2 -- 1362
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 1363
		local sway = math.sin(localT * 1.1) * (portrait and 5 or 8) -- 1364
		drawMistCurve( -- 1365
			uiArt, -- 1365
			"splash_game_mist", -- 1365
			w * 0.5 + sway, -- 1365
			h * 0.46, -- 1365
			mistW, -- 1365
			110, -- 1365
			PALETTE.jadeMist, -- 1365
			0.16 * alpha, -- 1365
			1 -- 1365
		) -- 1365
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 1366
		local logoH = (portrait and math.min(310, h * 0.44, w * 0.92 / 2.4) or math.min(310, h * 0.44)) * scaleBreath -- 1367
		if not uiArt:tryPlace( -- 1367
			"brand_game_logo_h", -- 1370
			"splash_game_logo", -- 1370
			w * 0.5, -- 1370
			h * 0.52, -- 1370
			logoH * 2.4, -- 1370
			logoH, -- 1370
			{opacity = alpha, layer = 2} -- 1370
		) then -- 1370
			texts:put( -- 1371
				"title", -- 1371
				"向西守望", -- 1371
				w * 0.5, -- 1371
				h * 0.52, -- 1371
				toColor(PALETTE.textBright), -- 1371
				0.5, -- 1371
				0.5, -- 1371
				"Center", -- 1371
				8, -- 1371
				alpha, -- 1371
				0 -- 1371
			) -- 1371
		end -- 1371
	end -- 1371
	if t >= 0.35 and t < 4.15 then -- 1371
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 1376
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 1377
		if portrait then -- 1377
			texts:put( -- 1379
				"xs", -- 1379
				skipText, -- 1379
				w * 0.5, -- 1379
				120 + frame.safe.bottom * 0.4, -- 1379
				toColor(PALETTE.textDim), -- 1379
				0.5, -- 1379
				0.5, -- 1379
				"Center", -- 1379
				1.4, -- 1379
				hintA, -- 1379
				0 -- 1379
			) -- 1379
		else -- 1379
			texts:put( -- 1381
				"xs", -- 1381
				skipText, -- 1381
				w - 48 - frame.safe.right * 0.6, -- 1381
				36 + frame.safe.bottom * 0.4, -- 1381
				toColor(PALETTE.textDim), -- 1381
				1, -- 1381
				0.5, -- 1381
				"Right", -- 1381
				1.4, -- 1381
				hintA, -- 1381
				0 -- 1381
			) -- 1381
		end -- 1381
	end -- 1381
	return {type = "none"} -- 1385
end -- 1311
function MenuRenderer.prototype.drawTitle(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1388
	if isPortraitCanvas(w, h) then -- 1388
		return self:drawTitlePortrait( -- 1400
			frame, -- 1400
			input, -- 1400
			uiDraw, -- 1400
			uiInkDraw, -- 1400
			uiArt, -- 1400
			uiGlow, -- 1400
			texts, -- 1400
			w, -- 1400
			h -- 1400
		) -- 1400
	end -- 1400
	fillHGradRect( -- 1402
		uiDraw, -- 1402
		0, -- 1402
		0, -- 1402
		w * 0.22 + frame.safe.left * 0.5, -- 1402
		h, -- 1402
		Color(9, 11, 18, 192), -- 1402
		Color(9, 11, 18, 116) -- 1402
	) -- 1402
	fillHGradRect( -- 1403
		uiDraw, -- 1403
		w * 0.22 + frame.safe.left * 0.5, -- 1403
		0, -- 1403
		w * 0.28, -- 1403
		h, -- 1403
		Color(9, 11, 18, 116), -- 1403
		Color(9, 11, 18, 0) -- 1403
	) -- 1403
	fillVGradRect( -- 1404
		uiDraw, -- 1404
		0, -- 1404
		0, -- 1404
		w, -- 1404
		78, -- 1404
		Color(8, 10, 16, 138), -- 1404
		Color(8, 10, 16, 0) -- 1404
	) -- 1404
	local extraH = math.max(0, h - 720) -- 1406
	local titleX = 148 + frame.safe.left * 0.6 -- 1407
	local topY = h - 104 - frame.safe.top * 0.4 -- 1408
	local charStep = 66 -- 1409
	local sway = math.sin(self.time * 0.7) * 5 -- 1410
	drawMistCurve( -- 1411
		uiArt, -- 1411
		"title_mist_wisp", -- 1411
		titleX + 86 + sway, -- 1411
		topY - 122, -- 1411
		340, -- 1411
		82, -- 1411
		PALETTE.jadeMist, -- 1411
		0.2, -- 1411
		-1 -- 1411
	) -- 1411
	uiArt:tryPlace( -- 1412
		"ink_petal_mist", -- 1412
		"title_petals", -- 1412
		titleX + 12, -- 1412
		topY - 102, -- 1412
		230, -- 1412
		210, -- 1412
		{ -- 1412
			color = toColor(PALETTE.inkMist), -- 1413
			opacity = 0.4, -- 1413
			layer = -1 -- 1413
		} -- 1413
	) -- 1413
	local placedBrandTitle = uiArt:tryPlace( -- 1417
		"brand_game_logo_v", -- 1417
		"title_brand_v", -- 1417
		titleX + 22, -- 1417
		topY - 106, -- 1417
		240, -- 1417
		304, -- 1417
		{opacity = 0.98, layer = 3} -- 1417
	) -- 1417
	if not placedBrandTitle then -- 1417
		uiArt:tryPlace( -- 1421
			"ink_vstream", -- 1421
			"title_vstream", -- 1421
			titleX - 48, -- 1421
			topY - 100, -- 1421
			34, -- 1421
			290, -- 1421
			{ -- 1421
				color = toColor(PALETTE.silkDim), -- 1422
				opacity = 0.48, -- 1422
				layer = 1 -- 1422
			} -- 1422
		) -- 1422
		local c = 0 -- 1424
		do -- 1424
			c = 0 -- 1425
			while c < #VERTICAL_TITLE do -- 1425
				texts:put( -- 1426
					"title", -- 1427
					VERTICAL_TITLE[c + 1], -- 1428
					titleX, -- 1429
					topY - c * charStep, -- 1430
					toColor(PALETTE.textBright), -- 1431
					0.5, -- 1432
					0.5, -- 1433
					"Center", -- 1434
					0, -- 1435
					0.98, -- 1436
					0.1, -- 1437
					Color(8, 10, 16, 210) -- 1438
				) -- 1438
				c = c + 1 -- 1425
			end -- 1425
		end -- 1425
		drawLoneSeal( -- 1441
			uiInkDraw, -- 1442
			uiArt, -- 1443
			texts, -- 1444
			"title_lone_seal", -- 1445
			titleX + 46, -- 1446
			topY - 3 * charStep + 8, -- 1447
			26, -- 1448
			52, -- 1449
			"守", -- 1450
			"望", -- 1451
			PALETTE.sealRed, -- 1452
			PALETTE.sealText, -- 1453
			0.94, -- 1454
			4 -- 1455
		) -- 1455
	end -- 1455
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 1460
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 1461
	local poemStep = 22 -- 1462
	local p = 0 -- 1463
	do -- 1463
		p = 0 -- 1464
		while p < #EPIGRAPH_RIGHT do -- 1464
			local ch = EPIGRAPH_RIGHT[p + 1] -- 1465
			if ch ~= "" then -- 1465
				texts:put( -- 1467
					"xs", -- 1467
					ch, -- 1467
					colRightX, -- 1467
					topY - 22 - p * poemStep, -- 1467
					toColor(PALETTE.textMid), -- 1467
					0.5, -- 1467
					0.5, -- 1467
					"Center", -- 1467
					0, -- 1467
					0.86, -- 1467
					0.08 -- 1467
				) -- 1467
			end -- 1467
			p = p + 1 -- 1464
		end -- 1464
	end -- 1464
	do -- 1464
		p = 0 -- 1470
		while p < #EPIGRAPH_LEFT do -- 1470
			texts:put( -- 1471
				"xs", -- 1471
				EPIGRAPH_LEFT[p + 1], -- 1471
				colLeftX, -- 1471
				topY - 68 - p * poemStep, -- 1471
				toColor(PALETTE.amberCore), -- 1471
				0.5, -- 1471
				0.5, -- 1471
				"Center", -- 1471
				0, -- 1471
				0.9, -- 1471
				0.08 -- 1471
			) -- 1471
			p = p + 1 -- 1470
		end -- 1470
	end -- 1470
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1475
		TITLE_ITEMS, -- 1477
		function(____, it) return it.id ~= "quit" end -- 1477
	) -- 1477
	local items = self.hasSession and ({ -- 1478
		{id = "continue", zh = "继续游戏"}, -- 1479
		table.unpack(baseItems) -- 1479
	}) or baseItems -- 1479
	if self.selected >= #items then -- 1479
		self.selected = 0 -- 1482
	end -- 1482
	local denseTitle = #items >= 6 -- 1484
	local veryDenseTitle = #items >= 7 -- 1485
	local menuX = 112 + frame.safe.left * 0.6 -- 1486
	local btnW = 280 -- 1487
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 1488
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 1489
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 1490
	local boxes = {} -- 1491
	local i = 0 -- 1492
	do -- 1492
		i = 0 -- 1493
		while i < #items do -- 1493
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 1494
			i = i + 1 -- 1493
		end -- 1493
	end -- 1493
	if not self.titleConfirmNewGame then -- 1493
		local prevTitleSel = self.selected -- 1498
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1499
		if self.selected ~= prevTitleSel then -- 1499
			self:emitSound("hover") -- 1501
		end -- 1501
	end -- 1501
	do -- 1501
		i = 0 -- 1505
		while i < #items do -- 1505
			local by = boxes[i + 1].y -- 1506
			local active = not self.titleConfirmNewGame and self.selected == i -- 1507
			local cy = by + btnH * 0.5 -- 1508
			local shiftX = active and 10 or 0 -- 1509
			if active then -- 1509
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1512
				drawSilkRibbon( -- 1513
					uiDraw, -- 1513
					uiArt, -- 1513
					"title_rib_red_" .. tostring(i), -- 1513
					menuX + 124, -- 1513
					cy, -- 1513
					290, -- 1513
					btnH, -- 1513
					PALETTE.rougeSoft, -- 1513
					0.52 * breathe, -- 1513
					0 -- 1513
				) -- 1513
				drawHairline( -- 1514
					uiInkDraw, -- 1514
					uiArt, -- 1514
					"title_rib_line_" .. tostring(i), -- 1514
					menuX + 114, -- 1514
					by + 4, -- 1514
					230, -- 1514
					PALETTE.silkLine, -- 1514
					0.42 * breathe, -- 1514
					false, -- 1514
					2 -- 1514
				) -- 1514
				drawBlossomDot( -- 1515
					uiInkDraw, -- 1515
					uiArt, -- 1515
					"title_dot_" .. tostring(i), -- 1515
					menuX + 14, -- 1515
					cy, -- 1515
					15, -- 1515
					PALETTE.rouge, -- 1515
					0.96, -- 1515
					4 -- 1515
				) -- 1515
				fillRadialGlow( -- 1516
					uiGlow, -- 1516
					menuX + 14, -- 1516
					cy, -- 1516
					22, -- 1516
					16, -- 1516
					toColor(PALETTE.rouge, 28 * breathe), -- 1516
					Color(182, 58, 56, 0), -- 1516
					10 -- 1516
				) -- 1516
			else -- 1516
				drawBlossomDot( -- 1518
					uiInkDraw, -- 1518
					uiArt, -- 1518
					"title_dot_" .. tostring(i), -- 1518
					menuX + 14, -- 1518
					cy, -- 1518
					8, -- 1518
					PALETTE.silkDim, -- 1518
					0.4, -- 1518
					3 -- 1518
				) -- 1518
			end -- 1518
			texts:put( -- 1521
				veryDenseTitle and "sm" or "md", -- 1522
				items[i + 1].zh, -- 1523
				menuX + 34 + shiftX, -- 1524
				cy, -- 1525
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1526
				0, -- 1527
				0.5, -- 1528
				"Left", -- 1529
				active and 4 or 2.6, -- 1530
				active and 1 or 0.88, -- 1531
				0.1 -- 1532
			) -- 1532
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1532
				texts:put( -- 1535
					"xs", -- 1536
					"· " .. self.sessionLabel, -- 1537
					menuX + 168 + shiftX, -- 1538
					cy, -- 1539
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1540
					0, -- 1541
					0.5, -- 1542
					"Left", -- 1543
					1.2, -- 1544
					active and 0.92 or 0.72, -- 1545
					0.08 -- 1546
				) -- 1546
			end -- 1546
			i = i + 1 -- 1505
		end -- 1505
	end -- 1505
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1551
	texts:put( -- 1552
		"xs", -- 1552
		titleHint, -- 1552
		menuX + 12, -- 1552
		34 + frame.safe.bottom * 0.45, -- 1552
		toColor(PALETTE.textDim), -- 1552
		0, -- 1552
		0.5, -- 1552
		"Left", -- 1552
		1.4, -- 1552
		0.88, -- 1552
		0.08 -- 1552
	) -- 1552
	local badgeRight = w - frame.safe.right * 0.5 -- 1555
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 1556
	fillHGradRect( -- 1557
		uiDraw, -- 1557
		badgeRight - 270, -- 1557
		0, -- 1557
		270 + frame.safe.right * 0.5, -- 1557
		86, -- 1557
		Color(8, 10, 16, 0), -- 1557
		Color(8, 10, 16, 204) -- 1557
	) -- 1557
	uiArt:tryPlace( -- 1558
		"brand_team_badge", -- 1558
		"title_team_badge", -- 1558
		badgeRight - 118, -- 1558
		badgeY, -- 1558
		168, -- 1558
		54, -- 1558
		{opacity = 0.95, layer = 3} -- 1558
	) -- 1558
	if self.titleConfirmNewGame then -- 1558
		local dlgRes = self:drawConfirmDialog( -- 1563
			frame, -- 1564
			uiDraw, -- 1565
			uiInkDraw, -- 1566
			uiArt, -- 1567
			texts, -- 1568
			w, -- 1569
			h, -- 1570
			"开启新旅程", -- 1571
			"开始新游戏会从序章重新开始并覆盖自动存档；手动槽位与已解锁内容（通关记录、时间穿梭器、博物馆）保留。", -- 1572
			"确认开始", -- 1573
			"取消返回", -- 1574
			self.titleConfirmSel, -- 1575
			function(sel) -- 1576
				self.titleConfirmSel = sel -- 1577
			end -- 1576
		) -- 1576
		if dlgRes == "confirm" then -- 1576
			self.titleConfirmNewGame = false -- 1581
			self:emitSound("start") -- 1582
			self:resetInput() -- 1583
			return {type = "start"} -- 1584
		end -- 1584
		if dlgRes == "cancel" then -- 1584
			self.titleConfirmNewGame = false -- 1587
			self:emitSound("back") -- 1588
			self:resetInput() -- 1589
		end -- 1589
		return {type = "none"} -- 1591
	end -- 1591
	if self.titleTutorialPrompt then -- 1591
		return self:drawFirstStartTutorialPrompt( -- 1595
			frame, -- 1595
			input, -- 1595
			uiDraw, -- 1595
			uiInkDraw, -- 1595
			uiArt, -- 1595
			uiGlow, -- 1595
			texts, -- 1595
			w, -- 1595
			h -- 1595
		) -- 1595
	end -- 1595
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1598
	if hit >= 0 or frame.keys.confirm then -- 1598
		local idx = hit >= 0 and hit or self.selected -- 1600
		local id = items[idx + 1].id -- 1601
		if id == "continue" then -- 1601
			self:emitSound("start") -- 1602
			return {type = "continue"} -- 1602
		end -- 1602
		if id == "start" then -- 1602
			if #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1602
				self.titleConfirmNewGame = true -- 1605
				self.titleConfirmSel = 1 -- 1606
				self:emitSound("confirm") -- 1607
				self:resetInput() -- 1608
				return {type = "none"} -- 1609
			end -- 1609
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then -- 1609
				self.titleTutorialPrompt = true -- 1612
				self.titleTutorialSel = 0 -- 1613
				self:emitSound("confirm") -- 1614
				self:resetInput() -- 1615
				return {type = "none"} -- 1616
			end -- 1616
			self:emitSound("start") -- 1618
			return {type = "start"} -- 1619
		end -- 1619
		if id == "chapters" then -- 1619
			self:emitSound("confirm") -- 1621
			return {type = "openChapters"} -- 1621
		end -- 1621
		if id == "saves" then -- 1621
			self:openSaves(false) -- 1623
			self:emitSound("confirm") -- 1624
			return {type = "openSaves"} -- 1625
		end -- 1625
		if id == "settings" then -- 1625
			self:openSettings() -- 1628
			self:emitSound("confirm") -- 1629
			return {type = "openSettings"} -- 1630
		end -- 1630
		if id == "quit" then -- 1630
			self:emitSound("back") -- 1632
			return {type = "quit"} -- 1632
		end -- 1632
		self.tutorialBook:reset(frame.mode) -- 1633
		self.controlsTab = self.tutorialBook.modeTab -- 1634
		self.controlsTabManual = false -- 1635
		self:emitSound("confirm") -- 1636
		return {type = "openControls"} -- 1637
	end -- 1637
	return {type = "none"} -- 1639
end -- 1388
function MenuRenderer.prototype.drawTitlePortrait(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1643
	local fr = computePortraitFrame(w, h, frame.safe) -- 1654
	local cx = fr.centerX -- 1655
	local marginX = fr.marginX -- 1656
	fillVGradRect( -- 1658
		uiDraw, -- 1658
		0, -- 1658
		0, -- 1658
		w, -- 1658
		h * 0.58, -- 1658
		Color(9, 11, 18, 232), -- 1658
		Color(9, 11, 18, 0) -- 1658
	) -- 1658
	fillVGradRect( -- 1659
		uiDraw, -- 1659
		0, -- 1659
		h - 96, -- 1659
		w, -- 1659
		96, -- 1659
		Color(8, 10, 16, 150), -- 1659
		Color(8, 10, 16, 0) -- 1659
	) -- 1659
	local shortCanvas = h < 900 -- 1661
	local charStep = math.min(66, h * 0.052) -- 1662
	local titleTop = h - math.max(16, frame.safe.top * 0.55) - (shortCanvas and 70 or 96) -- 1663
	local sway = math.sin(self.time * 0.7) * 5 -- 1664
	drawMistCurve( -- 1665
		uiArt, -- 1665
		"title_mist_wisp", -- 1665
		cx + sway, -- 1665
		titleTop - charStep * 1.8, -- 1665
		math.min(w * 0.82, 360), -- 1665
		92, -- 1665
		PALETTE.jadeMist, -- 1665
		0.2, -- 1665
		-1 -- 1665
	) -- 1665
	uiArt:tryPlace( -- 1666
		"ink_petal_mist", -- 1666
		"title_petals", -- 1666
		cx, -- 1666
		titleTop - charStep * 2.2, -- 1666
		240, -- 1666
		230, -- 1666
		{ -- 1666
			color = toColor(PALETTE.inkMist), -- 1667
			opacity = 0.36, -- 1667
			layer = -1 -- 1667
		} -- 1667
	) -- 1667
	local brandW = math.min( -- 1671
		240, -- 1671
		w * 0.52, -- 1671
		shortCanvas and math.max( -- 1671
			150, -- 1671
			math.floor(h * 0.19 + 0.5) -- 1671
		) or 240 -- 1671
	) -- 1671
	local brandH = math.floor(brandW * 304 / 240 + 0.5) -- 1672
	local brandCy = titleTop - charStep * 1.5 -- 1673
	local placedBrandTitle = uiArt:tryPlace( -- 1674
		"brand_game_logo_v", -- 1674
		"title_brand_v", -- 1674
		cx, -- 1674
		brandCy, -- 1674
		brandW, -- 1674
		brandH, -- 1674
		{opacity = 0.98, layer = 3} -- 1674
	) -- 1674
	if not placedBrandTitle then -- 1674
		local c = 0 -- 1678
		do -- 1678
			c = 0 -- 1679
			while c < #VERTICAL_TITLE do -- 1679
				texts:put( -- 1680
					"title", -- 1681
					VERTICAL_TITLE[c + 1], -- 1682
					cx, -- 1683
					titleTop - c * charStep, -- 1684
					toColor(PALETTE.textBright), -- 1685
					0.5, -- 1686
					0.5, -- 1687
					"Center", -- 1688
					0, -- 1689
					0.98, -- 1690
					0.1, -- 1691
					Color(8, 10, 16, 210) -- 1692
				) -- 1692
				c = c + 1 -- 1679
			end -- 1679
		end -- 1679
		drawLoneSeal( -- 1695
			uiInkDraw, -- 1696
			uiArt, -- 1697
			texts, -- 1698
			"title_lone_seal_p", -- 1699
			cx + math.min(48, w * 0.1), -- 1700
			titleTop - 3 * charStep - 28, -- 1701
			26, -- 1702
			52, -- 1703
			"守", -- 1704
			"望", -- 1705
			PALETTE.sealRed, -- 1706
			PALETTE.sealText, -- 1707
			0.94, -- 1708
			4 -- 1709
		) -- 1709
	end -- 1709
	local titleAreaBottom = placedBrandTitle and brandCy - brandH * 0.5 - 18 or titleTop - 3 * charStep - 92 -- 1714
	if w >= 600 then -- 1714
		local colRightX = cx + math.min(150, w * 0.22) -- 1718
		local colLeftX = cx - math.min(150, w * 0.22) -- 1719
		local poemStep = 22 -- 1720
		local p = 0 -- 1721
		do -- 1721
			p = 0 -- 1722
			while p < #EPIGRAPH_RIGHT do -- 1722
				local ch = EPIGRAPH_RIGHT[p + 1] -- 1723
				if ch ~= "" then -- 1723
					texts:put( -- 1725
						"xs", -- 1725
						ch, -- 1725
						colRightX, -- 1725
						titleTop - 22 - p * poemStep, -- 1725
						toColor(PALETTE.textMid), -- 1725
						0.5, -- 1725
						0.5, -- 1725
						"Center", -- 1725
						0, -- 1725
						0.86, -- 1725
						0.08 -- 1725
					) -- 1725
				end -- 1725
				p = p + 1 -- 1722
			end -- 1722
		end -- 1722
		do -- 1722
			p = 0 -- 1728
			while p < #EPIGRAPH_LEFT do -- 1728
				texts:put( -- 1729
					"xs", -- 1729
					EPIGRAPH_LEFT[p + 1], -- 1729
					colLeftX, -- 1729
					titleTop - 68 - p * poemStep, -- 1729
					toColor(PALETTE.amberCore), -- 1729
					0.5, -- 1729
					0.5, -- 1729
					"Center", -- 1729
					0, -- 1729
					0.9, -- 1729
					0.08 -- 1729
				) -- 1729
				p = p + 1 -- 1728
			end -- 1728
		end -- 1728
	end -- 1728
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1734
		TITLE_ITEMS, -- 1736
		function(____, it) return it.id ~= "quit" end -- 1736
	) -- 1736
	local items = self.hasSession and ({ -- 1737
		{id = "continue", zh = "继续游戏"}, -- 1738
		table.unpack(baseItems) -- 1738
	}) or baseItems -- 1738
	if self.selected >= #items then -- 1738
		self.selected = 0 -- 1741
	end -- 1741
	local footerY = fr.bottomY + 18 -- 1743
	local minBottom = footerY + 40 -- 1744
	local maxTop = titleAreaBottom - 18 -- 1745
	local itemGap = math.max( -- 1746
		6, -- 1746
		math.min( -- 1746
			14, -- 1746
			math.floor(h * 0.011 + 0.5) -- 1746
		) -- 1746
	) -- 1746
	local fitH = math.floor((maxTop - minBottom - itemGap * (#items - 1)) / math.max(1, #items)) -- 1747
	local btnH = math.max( -- 1748
		30, -- 1748
		math.min(64, fitH) -- 1748
	) -- 1748
	local totalH = #items * btnH + (#items - 1) * itemGap -- 1749
	local slack = math.max(0, maxTop - minBottom - totalH) -- 1750
	local listTop = maxTop - math.floor(slack * 0.45) -- 1751
	local btnX = marginX -- 1752
	local btnW = w - marginX * 2 -- 1753
	local boxes = {} -- 1754
	local i = 0 -- 1755
	do -- 1755
		i = 0 -- 1756
		while i < #items do -- 1756
			boxes[#boxes + 1] = Rect(btnX, listTop - (i + 1) * btnH - i * itemGap, btnW, btnH) -- 1757
			i = i + 1 -- 1756
		end -- 1756
	end -- 1756
	local titleModalOpen = self.titleConfirmNewGame or self.titleTutorialPrompt -- 1760
	if not titleModalOpen then -- 1760
		local prevTitleSel = self.selected -- 1762
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1763
		if self.selected ~= prevTitleSel then -- 1763
			self:emitSound("hover") -- 1765
		end -- 1765
	end -- 1765
	do -- 1765
		i = 0 -- 1769
		while i < #items do -- 1769
			local box = boxes[i + 1] -- 1770
			local active = not titleModalOpen and self.selected == i -- 1771
			local cy = box.y + btnH * 0.5 -- 1772
			if active then -- 1772
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1774
				drawSilkRibbon( -- 1775
					uiDraw, -- 1775
					uiArt, -- 1775
					"title_rib_p_" .. tostring(i), -- 1775
					cx, -- 1775
					cy, -- 1775
					btnW + 20, -- 1775
					btnH - 4, -- 1775
					PALETTE.rougeSoft, -- 1775
					0.52 * breathe, -- 1775
					0 -- 1775
				) -- 1775
				drawHairline( -- 1776
					uiInkDraw, -- 1776
					uiArt, -- 1776
					"title_rib_line_p_" .. tostring(i), -- 1776
					cx, -- 1776
					box.y + 5, -- 1776
					btnW - 60, -- 1776
					PALETTE.silkLine, -- 1776
					0.42 * breathe, -- 1776
					false, -- 1776
					2 -- 1776
				) -- 1776
				drawBlossomDot( -- 1777
					uiInkDraw, -- 1777
					uiArt, -- 1777
					"title_dot_p_" .. tostring(i), -- 1777
					box.x + 28, -- 1777
					cy, -- 1777
					15, -- 1777
					PALETTE.rouge, -- 1777
					0.96, -- 1777
					4 -- 1777
				) -- 1777
				fillRadialGlow( -- 1778
					uiGlow, -- 1778
					box.x + 28, -- 1778
					cy, -- 1778
					22, -- 1778
					16, -- 1778
					toColor(PALETTE.rouge, 28 * breathe), -- 1778
					Color(182, 58, 56, 0), -- 1778
					10 -- 1778
				) -- 1778
			else -- 1778
				drawBlossomDot( -- 1780
					uiInkDraw, -- 1780
					uiArt, -- 1780
					"title_dot_p_" .. tostring(i), -- 1780
					box.x + 28, -- 1780
					cy, -- 1780
					8, -- 1780
					PALETTE.silkDim, -- 1780
					0.4, -- 1780
					3 -- 1780
				) -- 1780
			end -- 1780
			texts:put( -- 1782
				"md", -- 1783
				items[i + 1].zh, -- 1784
				box.x + 54, -- 1785
				cy, -- 1786
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1787
				0, -- 1788
				0.5, -- 1789
				"Left", -- 1790
				active and 4 or 2.6, -- 1791
				active and 1 or 0.88, -- 1792
				0.1 -- 1793
			) -- 1793
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1793
				texts:put( -- 1796
					"xs", -- 1797
					"· " .. self.sessionLabel, -- 1798
					box.x + btnW - 18, -- 1799
					cy, -- 1800
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1801
					1, -- 1802
					0.5, -- 1803
					"Right", -- 1804
					1.2, -- 1805
					active and 0.92 or 0.72, -- 1806
					0.08 -- 1807
				) -- 1807
			end -- 1807
			i = i + 1 -- 1769
		end -- 1769
	end -- 1769
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1812
	local badgeW = math.min(150, w * 0.28) -- 1813
	local badgeH = math.floor(badgeW * 54 / 168 + 0.5) -- 1814
	texts:put( -- 1815
		"xs", -- 1816
		fitVisualText(titleHint, w - marginX * 2 - badgeW - 24, 15), -- 1817
		marginX, -- 1818
		footerY, -- 1819
		toColor(PALETTE.textDim), -- 1820
		0, -- 1821
		0.5, -- 1822
		"Left", -- 1823
		1.2, -- 1824
		0.88, -- 1825
		0.08 -- 1826
	) -- 1826
	uiArt:tryPlace( -- 1829
		"brand_team_badge", -- 1829
		"title_team_badge", -- 1829
		w - marginX - badgeW * 0.5, -- 1829
		footerY, -- 1829
		badgeW, -- 1829
		badgeH, -- 1829
		{opacity = 0.92, layer = 3} -- 1829
	) -- 1829
	if self.titleConfirmNewGame then -- 1829
		local dlgRes = self:drawConfirmDialog( -- 1834
			frame, -- 1835
			uiDraw, -- 1836
			uiInkDraw, -- 1837
			uiArt, -- 1838
			texts, -- 1839
			w, -- 1840
			h, -- 1841
			"开启新旅程", -- 1842
			"开始新游戏会从序章重新开始并覆盖自动存档；手动槽位与已解锁内容（通关记录、时间穿梭器、博物馆）保留。", -- 1843
			"确认开始", -- 1844
			"取消返回", -- 1845
			self.titleConfirmSel, -- 1846
			function(sel) -- 1847
				self.titleConfirmSel = sel -- 1848
			end -- 1847
		) -- 1847
		if dlgRes == "confirm" then -- 1847
			self.titleConfirmNewGame = false -- 1852
			self:emitSound("start") -- 1853
			self:resetInput() -- 1854
			return {type = "start"} -- 1855
		end -- 1855
		if dlgRes == "cancel" then -- 1855
			self.titleConfirmNewGame = false -- 1858
			self:emitSound("back") -- 1859
			self:resetInput() -- 1860
		end -- 1860
		return {type = "none"} -- 1862
	end -- 1862
	if self.titleTutorialPrompt then -- 1862
		return self:drawFirstStartTutorialPrompt( -- 1866
			frame, -- 1866
			input, -- 1866
			uiDraw, -- 1866
			uiInkDraw, -- 1866
			uiArt, -- 1866
			uiGlow, -- 1866
			texts, -- 1866
			w, -- 1866
			h -- 1866
		) -- 1866
	end -- 1866
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1869
	if hit >= 0 or frame.keys.confirm then -- 1869
		local idx = hit >= 0 and hit or self.selected -- 1871
		local id = items[idx + 1].id -- 1872
		if id == "continue" then -- 1872
			self:emitSound("start") -- 1873
			return {type = "continue"} -- 1873
		end -- 1873
		if id == "start" then -- 1873
			if #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1873
				self.titleConfirmNewGame = true -- 1876
				self.titleConfirmSel = 1 -- 1877
				self:emitSound("confirm") -- 1878
				self:resetInput() -- 1879
				return {type = "none"} -- 1880
			end -- 1880
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then -- 1880
				self.titleTutorialPrompt = true -- 1883
				self.titleTutorialSel = 0 -- 1884
				self:emitSound("confirm") -- 1885
				self:resetInput() -- 1886
				return {type = "none"} -- 1887
			end -- 1887
			self:emitSound("start") -- 1889
			return {type = "start"} -- 1890
		end -- 1890
		if id == "chapters" then -- 1890
			self:emitSound("confirm") -- 1892
			return {type = "openChapters"} -- 1892
		end -- 1892
		if id == "saves" then -- 1892
			self:openSaves(false) -- 1894
			self:emitSound("confirm") -- 1895
			return {type = "openSaves"} -- 1896
		end -- 1896
		if id == "settings" then -- 1896
			self:openSettings() -- 1899
			self:emitSound("confirm") -- 1900
			return {type = "openSettings"} -- 1901
		end -- 1901
		if id == "quit" then -- 1901
			self:emitSound("back") -- 1903
			return {type = "quit"} -- 1903
		end -- 1903
		self.tutorialBook:reset(frame.mode) -- 1904
		self.controlsTab = self.tutorialBook.modeTab -- 1905
		self.controlsTabManual = false -- 1906
		self:emitSound("confirm") -- 1907
		return {type = "openControls"} -- 1908
	end -- 1908
	return {type = "none"} -- 1910
end -- 1643
function MenuRenderer.prototype.drawFirstStartTutorialPrompt(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1914
	if frame.back or frame.rightClick then -- 1914
		self.titleTutorialPrompt = false -- 1926
		self:emitSound("back") -- 1927
		self:resetInput() -- 1928
		return {type = "none"} -- 1929
	end -- 1929
	local portrait = isPortraitCanvas(w, h) -- 1931
	local dlgW = portrait and w - math.max( -- 1932
		48, -- 1933
		math.min( -- 1933
			120, -- 1933
			math.max(frame.safe.left, frame.safe.right) * 2 -- 1933
		) -- 1933
	) or math.min(620, w - 96) -- 1933
	local dlgH = portrait and 384 or 278 -- 1935
	local dlgX = (w - dlgW) * 0.5 -- 1936
	local dlgY = (h - dlgH) * 0.5 -- 1937
	local btnW = portrait and dlgW - 48 or dlgW - 88 -- 1938
	local btnH = portrait and 52 or 40 -- 1939
	local btnGap = portrait and 12 or 10 -- 1940
	local btnX = portrait and dlgX + 24 or dlgX + 44 -- 1941
	local firstBtnY = portrait and dlgY + 30 + (btnH + btnGap) * 2 or dlgY + 124 -- 1942
	local boxes = { -- 1943
		Rect(btnX, firstBtnY, btnW, btnH), -- 1944
		Rect(btnX, firstBtnY - (btnH + btnGap), btnW, btnH), -- 1945
		Rect(btnX, firstBtnY - (btnH + btnGap) * 2, btnW, btnH) -- 1946
	} -- 1946
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1949
	local cur = self.titleTutorialSel -- 1950
	if frame.click and hit >= 0 then -- 1950
		cur = hit -- 1952
	elseif frame.keys.up or frame.keys.left or frame.wheelY > 0.25 then -- 1952
		cur = (cur + 2) % 3 -- 1954
	elseif frame.keys.down or frame.keys.right or frame.wheelY < -0.25 then -- 1954
		cur = (cur + 1) % 3 -- 1956
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1956
		cur = hit -- 1958
	end -- 1958
	if cur ~= self.titleTutorialSel then -- 1958
		self.titleTutorialSel = cur -- 1961
		self:emitSound("hover") -- 1962
	end -- 1962
	uiDraw:drawRect( -- 1965
		Rect(0, 0, w, h), -- 1965
		Color(6, 8, 14, 194) -- 1965
	) -- 1965
	uiDraw:drawRect( -- 1966
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1966
		Color(14, 18, 28, 246) -- 1966
	) -- 1966
	drawFiligreeCorners( -- 1967
		uiInkDraw, -- 1967
		uiArt, -- 1967
		"tut_prompt_frame", -- 1967
		dlgX, -- 1967
		dlgY, -- 1967
		dlgW, -- 1967
		dlgH, -- 1967
		PALETTE.amberCore, -- 1967
		0.85, -- 1967
		28, -- 1967
		true, -- 1967
		5 -- 1967
	) -- 1967
	local promptTitle = portrait and "初次启程 · 先熟悉操控？" or "初次启程 · 先熟悉操控与玩法？" -- 1968
	texts:put( -- 1969
		"lg", -- 1969
		promptTitle, -- 1969
		w * 0.5, -- 1969
		dlgY + dlgH - (portrait and 48 or 38), -- 1969
		toColor(PALETTE.textBright), -- 1969
		0.5, -- 1969
		0.5, -- 1969
		"Center", -- 1969
		2.2, -- 1969
		0.98, -- 1969
		0.1 -- 1969
	) -- 1969
	drawHairline( -- 1970
		uiInkDraw, -- 1970
		uiArt, -- 1970
		"tut_prompt_div", -- 1970
		w * 0.5, -- 1970
		dlgY + dlgH - (portrait and 76 or 64), -- 1970
		dlgW - 88, -- 1970
		PALETTE.silkDim, -- 1970
		0.58, -- 1970
		true, -- 1970
		4 -- 1970
	) -- 1970
	if portrait then -- 1970
		texts:put( -- 1972
			"xs", -- 1972
			"实战演练约 1 分钟，不留存档", -- 1972
			w * 0.5, -- 1972
			dlgY + dlgH - 104, -- 1972
			toColor(PALETTE.textMid), -- 1972
			0.5, -- 1972
			0.5, -- 1972
			"Center", -- 1972
			0.5, -- 1972
			0.92, -- 1972
			0.08 -- 1972
		) -- 1972
		texts:put( -- 1973
			"xs", -- 1973
			"随时可在标题页「新手教程」重看", -- 1973
			w * 0.5, -- 1973
			dlgY + dlgH - 126, -- 1973
			toColor(PALETTE.textDim), -- 1973
			0.5, -- 1973
			0.5, -- 1973
			"Center", -- 1973
			0.5, -- 1973
			0.86, -- 1973
			0.08 -- 1973
		) -- 1973
	else -- 1973
		texts:put( -- 1975
			"xs", -- 1975
			"实战演练约 1 分钟，不留存档；随时可在标题页「新手教程」重看。", -- 1975
			w * 0.5, -- 1975
			dlgY + dlgH - 86, -- 1975
			toColor(PALETTE.textMid), -- 1975
			0.5, -- 1975
			0.5, -- 1975
			"Center", -- 1975
			0.5, -- 1975
			0.92, -- 1975
			0.08 -- 1975
		) -- 1975
	end -- 1975
	local options = {{label = "进入新手演练（1 分钟上手 · 推荐）", accent = PALETTE.rouge, primary = true}, {label = "先看 4 页动态图解", accent = PALETTE.amberCore}, {label = "直接进入正篇", accent = PALETTE.silkLine}} -- 1978
	local bi = 0 -- 1983
	do -- 1983
		bi = 0 -- 1984
		while bi < 3 do -- 1984
			local bx = boxes[bi + 1] -- 1985
			local opt = options[bi + 1] -- 1986
			local isSel = cur == bi -- 1987
			if isSel and opt.primary then -- 1987
				fillRadialGlow( -- 1989
					uiGlow, -- 1989
					bx.x + bx.width * 0.5, -- 1989
					bx.y + bx.height * 0.5, -- 1989
					bx.width * 0.48, -- 1989
					28, -- 1989
					toColor(PALETTE.rouge, 52), -- 1989
					Color(182, 58, 56, 0), -- 1989
					12 -- 1989
				) -- 1989
			end -- 1989
			local fillCol = isSel and (opt.primary and toColor(PALETTE.rougeSoft, 210) or Color(28, 36, 52, 224)) or Color(18, 22, 32, 175) -- 1991
			uiInkDraw:drawRect( -- 1994
				bx, -- 1994
				fillCol, -- 1994
				isSel and 1.3 or 0.85, -- 1994
				toColor(isSel and opt.accent or PALETTE.silkDim, isSel and 235 or 140) -- 1994
			) -- 1994
			texts:put( -- 1995
				"sm", -- 1996
				opt.label, -- 1997
				bx.x + bx.width * 0.5, -- 1998
				bx.y + bx.height * 0.5, -- 1999
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 2000
				0.5, -- 2001
				0.5, -- 2002
				"Center", -- 2003
				1.4, -- 2004
				isSel and 1 or 0.86, -- 2005
				0.08 -- 2006
			) -- 2006
			bi = bi + 1 -- 1984
		end -- 1984
	end -- 1984
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1984
		self.titleTutorialPrompt = false -- 2011
		input.settings.tutorialPrompted = true -- 2012
		saveControlSettings(input.settings) -- 2013
		self:resetInput() -- 2014
		if cur == 0 then -- 2014
			self:emitSound("start") -- 2016
			return {type = "startTutorial"} -- 2017
		end -- 2017
		if cur == 1 then -- 2017
			self.tutorialBook:reset(frame.mode) -- 2020
			self.controlsTab = self.tutorialBook.modeTab -- 2021
			self.controlsTabManual = false -- 2022
			self:emitSound("confirm") -- 2023
			return {type = "openControls"} -- 2024
		end -- 2024
		self:emitSound("start") -- 2026
		return {type = "start"} -- 2027
	end -- 2027
	return {type = "none"} -- 2029
end -- 1914
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected, subMessage) -- 2033
	if frame.back or frame.rightClick then -- 2033
		return "cancel" -- 2050
	end -- 2050
	local hasSub = subMessage ~= nil and subMessage ~= "" -- 2052
	local portrait = isPortraitCanvas(w, h) -- 2053
	local dlgW = portrait and w - math.max( -- 2054
		48, -- 2055
		math.min( -- 2055
			120, -- 2055
			math.max(frame.safe.left, frame.safe.right) * 2 -- 2055
		) -- 2055
	) or math.min(540, w - 120) -- 2055
	local dlgH = portrait and (hasSub and 328 or 292) or (hasSub and 248 or 224) -- 2057
	local dlgX = (w - dlgW) * 0.5 -- 2058
	local dlgY = (h - dlgH) * 0.5 -- 2059
	local btnW = portrait and dlgW - 56 or 166 -- 2060
	local btnH = portrait and 52 or 40 -- 2061
	local btnGap = portrait and 12 or 28 -- 2062
	local btnY = portrait and dlgY + 26 or dlgY + 28 -- 2063
	local btn0X = portrait and dlgX + 28 or w * 0.5 - btnW - btnGap * 0.5 -- 2064
	local btn1X = portrait and dlgX + 28 or w * 0.5 + btnGap * 0.5 -- 2065
	local btn0Y = portrait and btnY + btnH + btnGap or btnY -- 2067
	local boxes = { -- 2068
		Rect(btn0X, btn0Y, btnW, btnH), -- 2068
		Rect(btn1X, btnY, btnW, btnH) -- 2068
	} -- 2068
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 2070
	local cur = selected -- 2071
	if frame.click and hit >= 0 then -- 2071
		cur = hit -- 2073
	elseif frame.keys.left or frame.keys.up then -- 2073
		cur = 0 -- 2075
	elseif frame.keys.right or frame.keys.down then -- 2075
		cur = 1 -- 2077
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 2077
		cur = hit -- 2079
	end -- 2079
	if cur ~= selected then -- 2079
		setSelected(cur) -- 2082
		self:emitSound("hover") -- 2083
	end -- 2083
	uiDraw:drawRect( -- 2086
		Rect(0, 0, w, h), -- 2086
		Color(6, 8, 14, 186) -- 2086
	) -- 2086
	uiDraw:drawRect( -- 2087
		Rect(dlgX, dlgY, dlgW, dlgH), -- 2087
		Color(14, 17, 26, 244) -- 2087
	) -- 2087
	drawFiligreeCorners( -- 2088
		uiInkDraw, -- 2088
		uiArt, -- 2088
		"confirm_dlg_frame", -- 2088
		dlgX, -- 2088
		dlgY, -- 2088
		dlgW, -- 2088
		dlgH, -- 2088
		PALETTE.silkLine, -- 2088
		0.85, -- 2088
		28, -- 2088
		true, -- 2088
		5 -- 2088
	) -- 2088
	local headY = portrait and dlgY + dlgH - 52 or dlgY + dlgH - 44 -- 2089
	texts:put( -- 2090
		portrait and "lg" or "lg", -- 2090
		heading, -- 2090
		w * 0.5, -- 2090
		headY, -- 2090
		toColor(PALETTE.textBright), -- 2090
		0.5, -- 2090
		0.5, -- 2090
		"Center", -- 2090
		portrait and 1.6 or 3, -- 2090
		0.98, -- 2090
		0.1 -- 2090
	) -- 2090
	drawHairline( -- 2091
		uiInkDraw, -- 2091
		uiArt, -- 2091
		"confirm_dlg_div", -- 2091
		w * 0.5, -- 2091
		headY - 28, -- 2091
		dlgW - 84, -- 2091
		PALETTE.silkDim, -- 2091
		0.56, -- 2091
		true, -- 2091
		4 -- 2091
	) -- 2091
	if hasSub then -- 2091
		if portrait then -- 2091
			local msgWrap = wrapBlock(message, dlgW - 56, 18, 0.8) -- 2094
			local mi = 0 -- 2095
			do -- 2095
				mi = 0 -- 2096
				while mi < #msgWrap.lines do -- 2096
					texts:put( -- 2097
						"sm", -- 2097
						msgWrap.lines[mi + 1], -- 2097
						w * 0.5, -- 2097
						headY - 56 - mi * 23, -- 2097
						toColor(PALETTE.textBright), -- 2097
						0.5, -- 2097
						0.5, -- 2097
						"Center", -- 2097
						0.8, -- 2097
						0.96, -- 2097
						0.08 -- 2097
					) -- 2097
					mi = mi + 1 -- 2096
				end -- 2096
			end -- 2096
			local subWrap = wrapBlock(subMessage, dlgW - 56, 15, 0.6) -- 2099
			local subStartY = headY - 56 - #msgWrap.lines * 23 - 6 -- 2100
			do -- 2100
				mi = 0 -- 2101
				while mi < #subWrap.lines do -- 2101
					texts:put( -- 2102
						"xs", -- 2102
						subWrap.lines[mi + 1], -- 2102
						w * 0.5, -- 2102
						subStartY - mi * 19, -- 2102
						toColor(PALETTE.textDim), -- 2102
						0.5, -- 2102
						0.5, -- 2102
						"Center", -- 2102
						0.6, -- 2102
						0.9, -- 2102
						0.08 -- 2102
					) -- 2102
					mi = mi + 1 -- 2101
				end -- 2101
			end -- 2101
		else -- 2101
			texts:put( -- 2105
				"sm", -- 2105
				message, -- 2105
				w * 0.5, -- 2105
				dlgY + dlgH - 104, -- 2105
				toColor(PALETTE.textBright), -- 2105
				0.5, -- 2105
				0.5, -- 2105
				"Center", -- 2105
				0.8, -- 2105
				0.96, -- 2105
				0.08 -- 2105
			) -- 2105
			texts:put( -- 2106
				"xs", -- 2106
				subMessage, -- 2106
				w * 0.5, -- 2106
				dlgY + dlgH - 136, -- 2106
				toColor(PALETTE.textDim), -- 2106
				0.5, -- 2106
				0.5, -- 2106
				"Center", -- 2106
				0.6, -- 2106
				0.9, -- 2106
				0.08 -- 2106
			) -- 2106
		end -- 2106
	else -- 2106
		if portrait then -- 2106
			local msgWrap = wrapBlock(message, dlgW - 56, 18, 0.8) -- 2110
			local startY = headY - (#msgWrap.lines > 1 and 58 or 66) -- 2111
			local mi = 0 -- 2112
			do -- 2112
				mi = 0 -- 2113
				while mi < #msgWrap.lines do -- 2113
					texts:put( -- 2114
						"sm", -- 2114
						msgWrap.lines[mi + 1], -- 2114
						w * 0.5, -- 2114
						startY - mi * 24, -- 2114
						toColor(PALETTE.textBright), -- 2114
						0.5, -- 2114
						0.5, -- 2114
						"Center", -- 2114
						0.8, -- 2114
						0.94, -- 2114
						0.08 -- 2114
					) -- 2114
					mi = mi + 1 -- 2113
				end -- 2113
			end -- 2113
		else -- 2113
			texts:put( -- 2117
				"sm", -- 2117
				message, -- 2117
				w * 0.5, -- 2117
				dlgY + dlgH - 110, -- 2117
				toColor(PALETTE.textMid), -- 2117
				0.5, -- 2117
				0.5, -- 2117
				"Center", -- 2117
				0.8, -- 2117
				0.94, -- 2117
				0.08 -- 2117
			) -- 2117
		end -- 2117
	end -- 2117
	local labels = {confirmLabel, cancelLabel} -- 2121
	local bi = 0 -- 2122
	do -- 2122
		bi = 0 -- 2123
		while bi < 2 do -- 2123
			local bx = boxes[bi + 1] -- 2124
			local isSel = cur == bi -- 2125
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 2126
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 2129
			uiInkDraw:drawRect( -- 2132
				bx, -- 2132
				fillCol, -- 2132
				1.1, -- 2132
				toColor(borderCol, isSel and 235 or 145) -- 2132
			) -- 2132
			texts:put( -- 2133
				"sm", -- 2134
				labels[bi + 1], -- 2135
				bx.x + bx.width * 0.5, -- 2136
				bx.y + bx.height * 0.5, -- 2137
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 2138
				0.5, -- 2139
				0.5, -- 2140
				"Center", -- 2141
				2, -- 2142
				isSel and 1 or 0.84, -- 2143
				0.08 -- 2144
			) -- 2144
			bi = bi + 1 -- 2123
		end -- 2123
	end -- 2123
	if frame.click and hit >= 0 or frame.keys.confirm then -- 2123
		return cur == 0 and "confirm" or "cancel" -- 2149
	end -- 2149
	return "none" -- 2151
end -- 2033
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 2154
	local label = "仍要返回标题" -- 2158
	if action.type == "quit" then -- 2158
		label = "仍要退出" -- 2159
	end -- 2159
	if action.type == "jump" then -- 2159
		label = "仍要进入章节" -- 2160
	end -- 2160
	local decision = self:drawConfirmDialog( -- 2161
		frame, -- 2162
		uiDraw, -- 2162
		uiInkDraw, -- 2162
		uiArt, -- 2162
		texts, -- 2162
		w, -- 2162
		h, -- 2162
		"自动存档失败", -- 2163
		"现在离开会丢失上次存档后的进度。", -- 2163
		label, -- 2163
		"留在游戏", -- 2163
		self.unsavedExitSel, -- 2164
		function(sel) -- 2164
			self.unsavedExitSel = sel -- 2164
		end -- 2164
	) -- 2164
	if decision ~= "none" then -- 2164
		self.unsavedExit = nil -- 2167
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 2168
		self:resetInput() -- 2169
	end -- 2169
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 2171
end -- 2154
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 2175
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 2187
	if #self.saveSlots == 0 then -- 2187
		self:refreshSaveSlots() -- 2189
	end -- 2189
	local slots = self.saveSlots -- 2191
	if self.saveSelected >= #slots then -- 2191
		self.saveSelected = 0 -- 2193
	end -- 2193
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 2193
		self:emitSound("back") -- 2197
		return backAction -- 2198
	end -- 2198
	uiDraw:drawRect( -- 2201
		Rect(0, 0, w, h), -- 2201
		Color(10, 12, 19, 208) -- 2201
	) -- 2201
	local target = getActiveTarget() -- 2203
	local portrait = isPortraitCanvas(w, h) -- 2204
	local pfr = computePortraitFrame(w, h, frame.safe) -- 2205
	local marginX = portrait and pfr.marginX or math.max( -- 2206
		96, -- 2206
		56 + math.max(frame.safe.left, frame.safe.right) -- 2206
	) -- 2206
	local topHeadY = portrait and pfr.topY or h - 58 - frame.safe.top * 0.35 -- 2207
	texts:put( -- 2208
		"lg", -- 2208
		fromPause and "存取档案" or "读取存档", -- 2208
		marginX, -- 2208
		topHeadY, -- 2208
		toColor(PALETTE.textBright), -- 2208
		0, -- 2208
		0.5, -- 2208
		"Left", -- 2208
		4, -- 2208
		0.98, -- 2208
		0.1 -- 2208
	) -- 2208
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or "存档保存在本机 · 支持自动存档与三处独立槽位" -- 2209
	if portrait then -- 2209
		texts:put( -- 2213
			"xs", -- 2213
			subDesc, -- 2213
			marginX, -- 2213
			topHeadY - 28, -- 2213
			toColor(PALETTE.amberCore), -- 2213
			0, -- 2213
			0.5, -- 2213
			"Left", -- 2213
			1.2, -- 2213
			0.86, -- 2213
			0.08 -- 2213
		) -- 2213
	else -- 2213
		texts:put( -- 2215
			"xs", -- 2215
			subDesc, -- 2215
			marginX + 168, -- 2215
			topHeadY - 2, -- 2215
			toColor(PALETTE.amberCore), -- 2215
			0, -- 2215
			0.5, -- 2215
			"Left", -- 2215
			1.2, -- 2215
			0.86, -- 2215
			0.08 -- 2215
		) -- 2215
	end -- 2215
	drawHairline( -- 2217
		uiInkDraw, -- 2217
		uiArt, -- 2217
		"saves_top_line", -- 2217
		w * 0.5, -- 2217
		topHeadY - (portrait and 48 or 30), -- 2217
		w - marginX * 2, -- 2217
		PALETTE.silkDim, -- 2217
		0.6, -- 2217
		true, -- 2217
		2 -- 2217
	) -- 2217
	local panelW = portrait and w - marginX * 2 or math.min(880, w - marginX * 2) -- 2219
	local panelX = (w - panelW) * 0.5 -- 2220
	local cardGap = portrait and 14 or 16 -- 2221
	local footerBase = portrait and pfr.bottomY + 10 or 38 + frame.safe.bottom * 0.45 -- 2222
	local listTop = portrait and topHeadY - 66 or topHeadY - 58 -- 2223
	local listBottom = portrait and footerBase + 72 or 0 -- 2224
	local cardH = 92 -- 2225
	if portrait then -- 2225
		local avail = math.max(#slots * 104, listTop - listBottom) -- 2227
		cardH = math.max( -- 2228
			104, -- 2228
			math.min( -- 2228
				168, -- 2228
				math.floor((avail - cardGap * (#slots - 1)) / math.max(1, #slots)) -- 2228
			) -- 2228
		) -- 2228
	end -- 2228
	local cardsTotalH = #slots * cardH + math.max(0, #slots - 1) * cardGap -- 2230
	local cardsSlack = portrait and math.max(0, listTop - listBottom - cardsTotalH) or 0 -- 2231
	local firstTop = listTop - math.floor(cardsSlack * 0.5) -- 2232
	local cardBoxes = {} -- 2233
	local i = 0 -- 2234
	do -- 2234
		i = 0 -- 2235
		while i < #slots do -- 2235
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 2236
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 2237
			i = i + 1 -- 2235
		end -- 2235
	end -- 2235
	local function actionsForSlot(slot) -- 2240
		local acts = {} -- 2241
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 2241
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 2243
		end -- 2243
		if slot.exists then -- 2243
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 2246
		end -- 2246
		if slot.status ~= "missing" then -- 2246
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 2249
		end -- 2249
		return acts -- 2251
	end -- 2240
	if self.saveConfirmKind == "" then -- 2240
		local prevSel = self.saveSelected -- 2255
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 2256
		if self.saveSelected ~= prevSel then -- 2256
			self.saveActionSelected = 0 -- 2258
			self:emitSound("hover") -- 2259
		end -- 2259
	end -- 2259
	local function slotTitleOf(id) -- 2263
		if id == "auto" then -- 2263
			return "自动存档" -- 2264
		end -- 2264
		if id == 1 then -- 2264
			return "档案一" -- 2265
		end -- 2265
		if id == 2 then -- 2265
			return "档案二" -- 2266
		end -- 2266
		return "档案三" -- 2267
	end -- 2263
	local activeActionBoxes = {} -- 2270
	local activeActions = {} -- 2271
	do -- 2271
		i = 0 -- 2273
		while i < #slots do -- 2273
			local slot = slots[i + 1] -- 2274
			local box = cardBoxes[i + 1] -- 2275
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 2276
			local acts = actionsForSlot(slot) -- 2277
			if self.saveSelected == i then -- 2277
				activeActions = acts -- 2279
				if self.saveActionSelected >= #acts then -- 2279
					self.saveActionSelected = 0 -- 2281
				end -- 2281
			end -- 2281
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 2285
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 2286
			uiInkDraw:drawRect( -- 2287
				box, -- 2287
				cardBg, -- 2287
				active and 1.3 or 0.8, -- 2287
				toColor(cardBorder, active and 225 or 120) -- 2287
			) -- 2287
			local touchBtn = frame.mode == "touch" -- 2289
			local portraitBtnH = math.max( -- 2290
				32, -- 2290
				math.min( -- 2290
					touchBtn and 44 or 36, -- 2290
					math.floor(cardH * 0.28 + 0.5) -- 2290
				) -- 2290
			) -- 2290
			local portraitActY = box.y + 8 -- 2291
			local portraitTitleY = box.y + cardH - math.floor(cardH * 0.26 + 0.5) -- 2292
			local portraitPartsY = portrait and portraitActY + portraitBtnH + 14 or box.y + 26 -- 2293
			local dotY = portrait and portraitTitleY or box.y + box.height - 28 -- 2294
			if active then -- 2294
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 2296
				drawSilkRibbon( -- 2297
					uiDraw, -- 2297
					uiArt, -- 2297
					"save_rib_" .. tostring(i), -- 2297
					panelX + panelW * 0.5, -- 2297
					box.y + box.height * 0.5, -- 2297
					panelW + 10, -- 2297
					box.height - 6, -- 2297
					PALETTE.rougeSoft, -- 2297
					0.24 * breathe, -- 2297
					0 -- 2297
				) -- 2297
				drawBlossomDot( -- 2298
					uiInkDraw, -- 2298
					uiArt, -- 2298
					"save_dot_" .. tostring(i), -- 2298
					box.x + 22, -- 2298
					dotY, -- 2298
					13, -- 2298
					PALETTE.rouge, -- 2298
					0.96, -- 2298
					4 -- 2298
				) -- 2298
				fillRadialGlow( -- 2299
					uiGlow, -- 2299
					box.x + 22, -- 2299
					dotY, -- 2299
					18, -- 2299
					14, -- 2299
					toColor(PALETTE.rouge, 24 * breathe), -- 2299
					Color(182, 58, 56, 0), -- 2299
					10 -- 2299
				) -- 2299
			else -- 2299
				drawBlossomDot( -- 2301
					uiInkDraw, -- 2301
					uiArt, -- 2301
					"save_dot_" .. tostring(i), -- 2301
					box.x + 22, -- 2301
					dotY, -- 2301
					7, -- 2301
					PALETTE.silkDim, -- 2301
					0.48, -- 2301
					3 -- 2301
				) -- 2301
			end -- 2301
			local titleX = box.x + 44 -- 2304
			local titleY = portrait and portraitTitleY or box.y + box.height - 28 -- 2305
			local tagX = portrait and box.x + math.min(170, panelW * 0.36) or titleX + 118 -- 2306
			texts:put( -- 2307
				"md", -- 2307
				slotTitleOf(slot.id), -- 2307
				titleX, -- 2307
				titleY, -- 2307
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2307
				0, -- 2307
				0.5, -- 2307
				"Left", -- 2307
				2.2, -- 2307
				active and 1 or 0.88, -- 2307
				0.08 -- 2307
			) -- 2307
			if slot.exists then -- 2307
				local rt = themeOf(slot.roomKey) -- 2310
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 2311
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 2312
				texts:put( -- 2313
					"sm", -- 2313
					chapTag, -- 2313
					tagX, -- 2313
					titleY, -- 2313
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 2313
					0, -- 2313
					0.5, -- 2313
					"Left", -- 2313
					1.4, -- 2313
					0.94, -- 2313
					0.08 -- 2313
				) -- 2313
				local parts = {} -- 2315
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 2316
				local dur = formatPlayDuration(slot.playSeconds) -- 2317
				if dur ~= "" then -- 2317
					parts[#parts + 1] = "时长 " .. dur -- 2319
				end -- 2319
				local savedStr = formatSavedAt(slot.savedAt) -- 2321
				if savedStr ~= "" then -- 2321
					parts[#parts + 1] = "保存于 " .. savedStr -- 2323
				end -- 2323
				if slot.recovered then -- 2323
					parts[#parts + 1] = "备份恢复" -- 2326
				end -- 2326
				local partsStr = table.concat(parts, "   ·   ") -- 2328
				texts:put( -- 2329
					"xs", -- 2329
					portrait and fitVisualText(partsStr, panelW - 88, 15) or partsStr, -- 2329
					titleX, -- 2329
					portraitPartsY, -- 2329
					toColor(PALETTE.textDim), -- 2329
					0, -- 2329
					0.5, -- 2329
					"Left", -- 2329
					0.8, -- 2329
					0.88, -- 2329
					0.08 -- 2329
				) -- 2329
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 2329
				texts:put( -- 2331
					"sm", -- 2331
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 2331
					tagX, -- 2331
					titleY, -- 2331
					toColor(PALETTE.rouge), -- 2331
					0, -- 2331
					0.5, -- 2331
					"Left", -- 2331
					1.4, -- 2331
					0.94, -- 2331
					0.08 -- 2331
				) -- 2331
				texts:put( -- 2332
					"xs", -- 2332
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 2332
					titleX, -- 2332
					portraitPartsY, -- 2332
					toColor(PALETTE.textDim), -- 2332
					0, -- 2332
					0.5, -- 2332
					"Left", -- 2332
					0.8, -- 2332
					0.82, -- 2332
					0.08 -- 2332
				) -- 2332
			else -- 2332
				texts:put( -- 2334
					"sm", -- 2334
					"空档", -- 2334
					tagX, -- 2334
					titleY, -- 2334
					toColor(PALETTE.textDim), -- 2334
					0, -- 2334
					0.5, -- 2334
					"Left", -- 2334
					1.4, -- 2334
					0.72, -- 2334
					0.08 -- 2334
				) -- 2334
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and (portrait and "轻触下方「存入此档」保存当前进度" or "轻触右侧「存入此档」保存当前进度") or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. (portrait and " 或点下方「存入此档」保存进度" or " 或点右侧「存入此档」保存进度") or (portrait and "按回车或点击下方「存入此档」保存当前进度" or "按回车或点击右侧「存入此档」保存当前进度"))) or "游玩中可在暂歇菜单手动保存") -- 2335
				texts:put( -- 2344
					"xs", -- 2344
					emptyTip, -- 2344
					titleX, -- 2344
					portraitPartsY, -- 2344
					toColor(PALETTE.textDim), -- 2344
					0, -- 2344
					0.5, -- 2344
					"Left", -- 2344
					0.8, -- 2344
					0.7, -- 2344
					0.08 -- 2344
				) -- 2344
			end -- 2344
			local btnW = touchBtn and 102 or 88 -- 2348
			local btnH = touchBtn and 38 or 30 -- 2349
			local btnGap = touchBtn and 10 or 8 -- 2350
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 2351
			local actStartX = portrait and box.x + math.floor(panelW * 0.04 + 0.5) or box.x + box.width - 18 - totalActW -- 2352
			local actY = portrait and portraitActY or box.y + (box.height - btnH) * 0.5 -- 2355
			local portraitColW = math.floor((panelW - math.floor(panelW * 0.08 + 0.5) - 20) / 3) -- 2356
			local rowBtnBoxes = {} -- 2357
			local ai = 0 -- 2358
			do -- 2358
				ai = 0 -- 2359
				while ai < #acts do -- 2359
					local bx = Rect(portrait and actStartX + ai * (portraitColW + 10) or actStartX + ai * (btnW + btnGap), actY, portrait and portraitColW or btnW, portrait and portraitBtnH or btnH) -- 2360
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 2366
					local btnFocused = active and self.saveActionSelected == ai -- 2367
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 2368
					local highlight = btnFocused or btnHover -- 2369
					local isDel = acts[ai + 1].id == "delete" -- 2370
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 2371
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 2374
					uiInkDraw:drawRect( -- 2377
						bx, -- 2377
						bg, -- 2377
						1, -- 2377
						toColor(bd, highlight and 235 or 135) -- 2377
					) -- 2377
					texts:put( -- 2378
						"xs", -- 2379
						acts[ai + 1].zh, -- 2380
						bx.x + bx.width * 0.5, -- 2381
						bx.y + bx.height * 0.5, -- 2382
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 2383
						0.5, -- 2384
						0.5, -- 2385
						"Center", -- 2386
						0.8, -- 2387
						highlight and 1 or 0.86, -- 2388
						0.08 -- 2389
					) -- 2389
					ai = ai + 1 -- 2359
				end -- 2359
			end -- 2359
			if self.saveSelected == i then -- 2359
				activeActionBoxes = rowBtnBoxes -- 2393
			end -- 2393
			i = i + 1 -- 2273
		end -- 2273
	end -- 2273
	local backX = marginX -- 2397
	local backY = portrait and footerBase or 38 + frame.safe.bottom * 0.45 -- 2398
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 2399
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 2400
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 2401
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 2404
	drawSilkKeycap( -- 2405
		uiInkDraw, -- 2405
		texts, -- 2405
		backX, -- 2405
		backY + 4, -- 2405
		savesKeyW, -- 2405
		24, -- 2405
		savesBackKey, -- 2405
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 2405
		0.92, -- 2405
		backHover -- 2405
	) -- 2405
	texts:put( -- 2406
		"sm", -- 2406
		fromPause and "返回暂停" or "返回标题", -- 2406
		backX + savesKeyW + 12, -- 2406
		backY + 16, -- 2406
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 2406
		0, -- 2406
		0.5, -- 2406
		"Left", -- 2406
		1.8, -- 2406
		0.9, -- 2406
		0.08 -- 2406
	) -- 2406
	local savesRightHint = frame.mode == "touch" and (portrait and "轻触槽位或下方按钮操作" or "轻触槽位或右侧按钮操作") or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 2407
	if portrait then -- 2407
		texts:put( -- 2414
			"xs", -- 2414
			savesRightHint, -- 2414
			marginX, -- 2414
			backY + 46, -- 2414
			toColor(PALETTE.textDim), -- 2414
			0, -- 2414
			0.5, -- 2414
			"Left", -- 2414
			1.2, -- 2414
			0.78, -- 2414
			0.08 -- 2414
		) -- 2414
	else -- 2414
		texts:put( -- 2416
			"xs", -- 2416
			savesRightHint, -- 2416
			w - marginX, -- 2416
			backY + 16, -- 2416
			toColor(PALETTE.textDim), -- 2416
			1, -- 2416
			0.5, -- 2416
			"Right", -- 2416
			1.2, -- 2416
			0.78, -- 2416
			0.08 -- 2416
		) -- 2416
	end -- 2416
	if self.saveConfirmKind ~= "" then -- 2416
		local isDel = self.saveConfirmKind == "delete" -- 2420
		local dlgRes = self:drawConfirmDialog( -- 2421
			frame, -- 2422
			uiDraw, -- 2423
			uiInkDraw, -- 2424
			uiArt, -- 2425
			texts, -- 2426
			w, -- 2427
			h, -- 2428
			isDel and "删除存档" or "覆盖存档", -- 2429
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 2430
			isDel and "确认删除" or "确认覆盖", -- 2433
			"取消", -- 2434
			self.saveConfirmSel, -- 2435
			function(sel) -- 2436
				self.saveConfirmSel = sel -- 2437
			end -- 2436
		) -- 2436
		if dlgRes == "confirm" then -- 2436
			local kind = self.saveConfirmKind -- 2441
			local slotId = self.saveConfirmSlot -- 2442
			self.saveConfirmKind = "" -- 2443
			self:resetInput() -- 2444
			self:emitSound(kind == "delete" and "back" or "confirm") -- 2445
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 2446
		end -- 2446
		if dlgRes == "cancel" then -- 2446
			self.saveConfirmKind = "" -- 2449
			self:emitSound("back") -- 2450
			self:resetInput() -- 2451
		end -- 2451
		return {type = "none"} -- 2453
	end -- 2453
	if frame.click and backHover then -- 2453
		self:emitSound("back") -- 2457
		return backAction -- 2458
	end -- 2458
	if #activeActions > 0 then -- 2458
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 2462
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 2462
			self.saveActionSelected = hitAct -- 2464
			self:emitSound("hover") -- 2465
		end -- 2465
		if frame.keys.left then -- 2465
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 2468
			self:emitSound("hover") -- 2469
		elseif frame.keys.right then -- 2469
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 2471
			self:emitSound("hover") -- 2472
		end -- 2472
		local triggerIdx = -1 -- 2475
		if frame.click and hitAct >= 0 then -- 2475
			self.saveActionSelected = hitAct -- 2477
			triggerIdx = hitAct -- 2478
		elseif frame.keys.confirm then -- 2478
			triggerIdx = self.saveActionSelected -- 2480
		end -- 2480
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 2480
			local chosen = activeActions[triggerIdx + 1] -- 2484
			local slot = slots[self.saveSelected + 1] -- 2485
			if chosen.id == "load" then -- 2485
				self:emitSound("start") -- 2487
				self:resetInput() -- 2488
				return {type = "loadSlot", slot = slot.id} -- 2489
			end -- 2489
			if chosen.id == "save" then -- 2489
				if slot.status ~= "missing" then -- 2489
					self.saveConfirmKind = "overwrite" -- 2493
					self.saveConfirmSlot = slot.id -- 2494
					self.saveConfirmSel = 1 -- 2495
					self:emitSound("confirm") -- 2496
					self:resetInput() -- 2497
					return {type = "none"} -- 2498
				end -- 2498
				self:emitSound("confirm") -- 2500
				self:resetInput() -- 2501
				return {type = "saveSlot", slot = slot.id} -- 2502
			end -- 2502
			if chosen.id == "delete" then -- 2502
				self.saveConfirmKind = "delete" -- 2505
				self.saveConfirmSlot = slot.id -- 2506
				self.saveConfirmSel = 1 -- 2507
				self:emitSound("confirm") -- 2508
				self:resetInput() -- 2509
				return {type = "none"} -- 2510
			end -- 2510
		end -- 2510
	end -- 2510
	return {type = "none"} -- 2515
end -- 2175
function MenuRenderer.prototype.navigateChapter(self, cur, keys) -- 2518
	local entry = CHAPTERS[cur + 1] -- 2519
	if entry == nil then -- 2519
		return 0 -- 2521
	end -- 2521
	if keys.left then -- 2521
		if cur == COMMON_START then -- 2521
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 2521
				return MUSEUM_CHAPTER_IDX -- 2526
			end -- 2526
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 2528
		end -- 2528
		if cur == SOLDIER_START or cur == CHILD_START then -- 2528
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 2531
		end -- 2531
		if cur == MUSEUM_CHAPTER_IDX then -- 2531
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 2534
		end -- 2534
		return math.max(0, cur - 1) -- 2536
	end -- 2536
	if keys.right then -- 2536
		if cur == GATE_CHAPTER_IDX then -- 2536
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 2536
				return CHILD_START -- 2541
			end -- 2541
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 2543
		end -- 2543
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 2543
			self.lastEndingSelected = cur -- 2546
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 2547
		end -- 2547
		if cur == MUSEUM_CHAPTER_IDX then -- 2547
			return COMMON_START -- 2550
		end -- 2550
		return math.min(#CHAPTERS - 1, cur + 1) -- 2552
	end -- 2552
	if keys.down then -- 2552
		if entry.track == "common" then -- 2552
			local next = nearestOnTrack("soldier", entry.col) -- 2556
			return next >= 0 and next or cur -- 2557
		end -- 2557
		if entry.track == "soldier" then -- 2557
			local next = nearestOnTrack("child", entry.col) -- 2560
			return next >= 0 and next or cur -- 2561
		end -- 2561
		if entry.track == "extra" and CHILD_END_IDX >= 0 then -- 2561
			return CHILD_END_IDX -- 2564
		end -- 2564
		return cur -- 2566
	end -- 2566
	if keys.up then -- 2566
		if entry.track == "child" then -- 2566
			local next = nearestOnTrack("soldier", entry.col) -- 2570
			return next >= 0 and next or cur -- 2571
		end -- 2571
		if entry.track == "soldier" then -- 2571
			local next = nearestOnTrack("common", entry.col) -- 2574
			return next >= 0 and next or cur -- 2575
		end -- 2575
		if entry.track == "extra" and SOLDIER_END_IDX >= 0 then -- 2575
			return SOLDIER_END_IDX -- 2578
		end -- 2578
		return cur -- 2580
	end -- 2580
	return cur -- 2582
end -- 2518
function MenuRenderer.prototype.navigateChapterPortrait(self, cur, keys) -- 2586
	local entry = CHAPTERS[cur + 1] -- 2587
	if entry == nil then -- 2587
		return 0 -- 2589
	end -- 2589
	if keys.up then -- 2589
		if cur == COMMON_START then -- 2589
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 2589
				return MUSEUM_CHAPTER_IDX -- 2594
			end -- 2594
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 2596
		end -- 2596
		if cur == SOLDIER_START or cur == CHILD_START then -- 2596
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 2599
		end -- 2599
		if cur == MUSEUM_CHAPTER_IDX then -- 2599
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 2602
		end -- 2602
		return math.max(0, cur - 1) -- 2604
	end -- 2604
	if keys.down then -- 2604
		if cur == GATE_CHAPTER_IDX then -- 2604
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 2604
				return CHILD_START -- 2609
			end -- 2609
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 2611
		end -- 2611
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 2611
			self.lastEndingSelected = cur -- 2614
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 2615
		end -- 2615
		if cur == MUSEUM_CHAPTER_IDX then -- 2615
			return COMMON_START -- 2618
		end -- 2618
		return math.min(#CHAPTERS - 1, cur + 1) -- 2620
	end -- 2620
	if keys.right and entry.track == "soldier" then -- 2620
		local next = nearestOnTrack("child", entry.col) -- 2623
		return next >= 0 and next or cur -- 2624
	end -- 2624
	if keys.left and entry.track == "child" then -- 2624
		local next = nearestOnTrack("soldier", entry.col) -- 2627
		return next >= 0 and next or cur -- 2628
	end -- 2628
	return cur -- 2630
end -- 2586
function MenuRenderer.prototype.isSessionChapter(self, entry) -- 2633
	if not self.hasSession or self.sessionRoomKey == "" or entry.room.key ~= self.sessionRoomKey then -- 2633
		return false -- 2635
	end -- 2635
	if entry.zoneIdx ~= nil and entry.zoneIdx ~= 0 then -- 2635
		return false -- 2638
	end -- 2638
	if entry.route == nil then -- 2638
		return true -- 2641
	end -- 2641
	if self.sessionRoute == "" then -- 2641
		return entry.route == "child" -- 2644
	end -- 2644
	return entry.route == self.sessionRoute -- 2646
end -- 2633
function MenuRenderer.prototype.isEntryCleared(self, entry) -- 2649
	if entry.isMuseum then -- 2649
		return self.archiveMuseumSeen -- 2651
	end -- 2651
	if entry.isEnding and entry.route == "soldier" then -- 2651
		return self.archiveSoldierCleared -- 2654
	end -- 2654
	if entry.isEnding and entry.route == "child" then -- 2654
		return self.archiveChildCleared -- 2657
	end -- 2657
	return false -- 2659
end -- 2649
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2662
	if isPortraitCanvas(w, h) then -- 2662
		return self:drawChaptersPortrait( -- 2673
			frame, -- 2673
			uiDraw, -- 2673
			uiInkDraw, -- 2673
			uiArt, -- 2673
			uiGlow, -- 2673
			texts, -- 2673
			w, -- 2673
			h -- 2673
		) -- 2673
	end -- 2673
	if self.chapterMuseumConfirm then -- 2673
		local museumEntry = CHAPTERS[self.chapterSelected + 1] -- 2676
		if museumEntry == nil or not museumEntry.isMuseum then -- 2676
			self.chapterMuseumConfirm = false -- 2678
		else -- 2678
			local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2680
			local hiddenMsg = bothCleared and "这是隐藏关卡，是否直接进入体验？" or "这是双结局隐藏关卡，是否直接进入体验？" -- 2681
			local hiddenSub = bothCleared and "也可从正式序章旧井触发 · 章节试玩不写入正式档案" or "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案" -- 2684
			local dlgRes = self:drawConfirmDialog( -- 2687
				frame, -- 2688
				uiDraw, -- 2689
				uiInkDraw, -- 2690
				uiArt, -- 2691
				texts, -- 2692
				w, -- 2693
				h, -- 2694
				"进入隐藏关卡", -- 2695
				hiddenMsg, -- 2696
				"进入隐藏关", -- 2697
				"暂不进入", -- 2698
				self.chapterMuseumConfirmSel, -- 2699
				function(sel) -- 2700
					self.chapterMuseumConfirmSel = sel -- 2701
				end, -- 2700
				hiddenSub -- 2703
			) -- 2703
			if dlgRes == "confirm" then -- 2703
				self.chapterMuseumConfirm = false -- 2706
				self:emitSound("start") -- 2707
				self:resetInput() -- 2708
				return {type = "jump", roomIndex = museumEntry.roomIndex, route = museumEntry.route} -- 2709
			end -- 2709
			if dlgRes == "cancel" then -- 2709
				self.chapterMuseumConfirm = false -- 2716
				self:emitSound("back") -- 2717
				self:resetInput() -- 2718
			end -- 2718
			return {type = "none"} -- 2720
		end -- 2720
	end -- 2720
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 2724
	if frame.back or frame.rightClick then -- 2724
		self:emitSound("back") -- 2726
		return back -- 2727
	end -- 2727
	local layout = computeChapterLayout(w, h, frame.safe) -- 2730
	local stationBoxes = {} -- 2731
	local s = 0 -- 2732
	do -- 2732
		s = 0 -- 2733
		while s < #layout.stations do -- 2733
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 2734
			s = s + 1 -- 2733
		end -- 2733
	end -- 2733
	local prevSelected = self.chapterSelected -- 2737
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 2738
	local keys = frame.keys -- 2739
	if frame.click and hitStation >= 0 then -- 2739
		self.chapterSelected = hitStation -- 2741
	elseif keys.left or keys.right or keys.up or keys.down then -- 2741
		self.chapterSelected = self:navigateChapter(self.chapterSelected, keys) -- 2743
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 2743
		local step = frame.wheelY > 0.1 and -1 or 1 -- 2745
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 2746
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 2746
		self.chapterSelected = hitStation -- 2748
	end -- 2748
	if self.chapterSelected ~= prevSelected then -- 2748
		local ____opt_8 = CHAPTERS[self.chapterSelected + 1] -- 2748
		if ____opt_8 and ____opt_8.isEnding then -- 2748
			self.lastEndingSelected = self.chapterSelected -- 2752
		end -- 2752
		self:emitSound("hover") -- 2754
	end -- 2754
	uiDraw:drawRect( -- 2757
		Rect(0, 0, w, h), -- 2757
		Color(10, 12, 19, 206) -- 2757
	) -- 2757
	local marginX = layout.marginX -- 2759
	local topHeadY = h - 54 - frame.safe.top * 0.35 -- 2760
	texts:put( -- 2761
		"banner", -- 2761
		"选择章节", -- 2761
		marginX, -- 2761
		topHeadY, -- 2761
		toColor(PALETTE.textBright), -- 2761
		0, -- 2761
		0.5, -- 2761
		"Left", -- 2761
		4.5, -- 2761
		0.96, -- 2761
		0.1 -- 2761
	) -- 2761
	local badgeW = 114 -- 2764
	local badgeH = 24 -- 2765
	local badgeGap = 10 -- 2766
	local badgeY = topHeadY - 14 -- 2767
	local lampBadgeX = w - marginX - badgeW -- 2768
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 2769
	local function drawEndingBadge(bx, label, cleared, col) -- 2770
		uiInkDraw:drawRect( -- 2771
			Rect(bx, badgeY, badgeW, badgeH), -- 2772
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 2773
			cleared and 1.1 or 0.7, -- 2774
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 2775
		) -- 2775
		local dotX = bx + 14 -- 2777
		local dotY = badgeY + badgeH * 0.5 -- 2778
		if cleared then -- 2778
			drawDiamond( -- 2780
				uiInkDraw, -- 2780
				dotX, -- 2780
				dotY, -- 2780
				4.5, -- 2780
				toColor(col, 240) -- 2780
			) -- 2780
		else -- 2780
			drawDiamond( -- 2782
				uiInkDraw, -- 2782
				dotX, -- 2782
				dotY, -- 2782
				4.2, -- 2782
				Color(0, 0, 0, 0), -- 2782
				1, -- 2782
				toColor(PALETTE.silkDim, 140) -- 2782
			) -- 2782
		end -- 2782
		texts:put( -- 2784
			"xs", -- 2785
			label, -- 2786
			bx + 26, -- 2787
			dotY, -- 2788
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 2789
			0, -- 2790
			0.5, -- 2791
			"Left", -- 2792
			1, -- 2793
			cleared and 0.96 or 0.72, -- 2794
			0.08 -- 2795
		) -- 2795
	end -- 2770
	drawEndingBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan) -- 2798
	drawEndingBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber) -- 2799
	drawHairline( -- 2801
		uiInkDraw, -- 2801
		uiArt, -- 2801
		"chap_top_line", -- 2801
		w * 0.5, -- 2801
		topHeadY - 30, -- 2801
		w - marginX * 2, -- 2801
		PALETTE.silkDim, -- 2801
		0.58, -- 2801
		true, -- 2801
		2 -- 2801
	) -- 2801
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 2803
	local activeRoom = activeEntry.room -- 2804
	local theme = themeOf(activeRoom.key) -- 2805
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 2806
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 2807
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 2808
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 2809
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2810
	local museumHidden = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 2811
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素" -- 2812
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 2813
	local winX = layout.winX -- 2823
	local winY = layout.winY -- 2824
	local winW = layout.winW -- 2825
	local winH = layout.winH -- 2826
	local winBox = Rect(winX, winY, winW, winH) -- 2827
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 2828
	uiArt:tryPlace( -- 2830
		"ink_frame_mask", -- 2830
		"chap_win_shadow", -- 2830
		winX + winW * 0.5, -- 2830
		winY + winH * 0.5, -- 2830
		winW + 38, -- 2830
		winH + 30, -- 2830
		{ -- 2830
			color = toColor(PALETTE.inkVoid), -- 2831
			opacity = 0.88, -- 2831
			layer = -2 -- 2831
		} -- 2831
	) -- 2831
	local bgSlot = museumHidden and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key)) -- 2833
	local ____opt_10 = ASSET_SLOTS[bgSlot] -- 2833
	local slotAnchorY = ____opt_10 and ____opt_10.anchorY or 0 -- 2836
	local artH = winH - 8 -- 2837
	uiArt:tryPlace( -- 2838
		bgSlot, -- 2838
		"chap_win_art", -- 2838
		winX + winW * 0.5, -- 2838
		winY + 4 + artH * slotAnchorY, -- 2838
		winW - 8, -- 2838
		artH, -- 2838
		{opacity = museumHidden and 0.62 or 0.94, layer = -1} -- 2838
	) -- 2838
	fillVGradRect( -- 2841
		uiInkDraw, -- 2841
		winX, -- 2841
		winY, -- 2841
		winW, -- 2841
		56, -- 2841
		Color(10, 12, 19, 210), -- 2841
		Color(10, 12, 19, 0) -- 2841
	) -- 2841
	fillVGradRect( -- 2842
		uiInkDraw, -- 2842
		winX, -- 2842
		winY + winH - 42, -- 2842
		winW, -- 2842
		42, -- 2842
		Color(10, 12, 19, 0), -- 2842
		Color(10, 12, 19, 155) -- 2842
	) -- 2842
	fillHGradRect( -- 2843
		uiInkDraw, -- 2843
		winX, -- 2843
		winY, -- 2843
		30, -- 2843
		winH, -- 2843
		Color(10, 12, 19, 130), -- 2843
		Color(10, 12, 19, 0) -- 2843
	) -- 2843
	fillHGradRect( -- 2844
		uiInkDraw, -- 2844
		winX + winW - 30, -- 2844
		winY, -- 2844
		30, -- 2844
		winH, -- 2844
		Color(10, 12, 19, 0), -- 2844
		Color(10, 12, 19, 130) -- 2844
	) -- 2844
	drawFiligreeCorners( -- 2845
		uiInkDraw, -- 2845
		uiArt, -- 2845
		"chap_win_frame", -- 2845
		winX, -- 2845
		winY, -- 2845
		winW, -- 2845
		winH, -- 2845
		winHover and PALETTE.textBright or trackAccent, -- 2845
		winHover and 0.92 or 0.72, -- 2845
		30, -- 2845
		true, -- 2845
		3 -- 2845
	) -- 2845
	texts:put( -- 2847
		"xs", -- 2848
		((((activeEntry.actCodeOverride or theme.actCode) .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 2849
		winX + 18, -- 2850
		winY + 20, -- 2851
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid), -- 2852
		0, -- 2853
		0.5, -- 2854
		"Left", -- 2855
		1.4, -- 2856
		0.94, -- 2857
		0.08 -- 2858
	) -- 2858
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 2862
	local isCleared = self:isEntryCleared(activeEntry) -- 2863
	local winStatusLabel = "" -- 2864
	local winStatusCol = PALETTE.silkLine -- 2865
	if isCurrentSess then -- 2865
		winStatusLabel = "当前存档" -- 2867
		winStatusCol = PALETTE.cyanCore -- 2868
	elseif museumHidden then -- 2868
		winStatusLabel = bothCleared and "旧井可启" or "隐藏关卡" -- 2870
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 2871
	elseif isCleared then -- 2871
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 2873
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 2874
	end -- 2874
	if winStatusLabel ~= "" then -- 2874
		local stW = math.max( -- 2877
			76, -- 2877
			visualTextWidth(winStatusLabel, 15) + 22 -- 2877
		) -- 2877
		local stX = winX + winW - stW - 14 -- 2878
		local stY = winY + winH - 34 -- 2879
		uiInkDraw:drawRect( -- 2880
			Rect(stX, stY, stW, 22), -- 2880
			Color(12, 16, 24, 210), -- 2880
			0.9, -- 2880
			toColor(winStatusCol, 200) -- 2880
		) -- 2880
		texts:put( -- 2881
			"xs", -- 2881
			winStatusLabel, -- 2881
			stX + stW * 0.5, -- 2881
			stY + 11, -- 2881
			toColor(winStatusCol), -- 2881
			0.5, -- 2881
			0.5, -- 2881
			"Center", -- 2881
			1, -- 2881
			0.96, -- 2881
			0.06 -- 2881
		) -- 2881
	end -- 2881
	local infoX = winX + winW + 36 -- 2884
	local infoW = math.max(260, w - marginX - infoX) -- 2885
	local infoCenterY = winY + winH * 0.5 -- 2886
	drawMistCurve( -- 2887
		uiArt, -- 2887
		"chap_info_mist", -- 2887
		infoX + infoW * 0.5, -- 2887
		infoCenterY + 34, -- 2887
		math.min(440, infoW + 20), -- 2887
		82, -- 2887
		trackAccent, -- 2887
		0.22, -- 2887
		-1 -- 2887
	) -- 2887
	local volTagY = winY + winH - 16 -- 2889
	texts:put( -- 2890
		"xs", -- 2890
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 2890
		infoX, -- 2890
		volTagY, -- 2890
		toColor(trackAccent), -- 2890
		0, -- 2890
		0.5, -- 2890
		"Left", -- 2890
		2, -- 2890
		0.95, -- 2890
		0.08 -- 2890
	) -- 2890
	local sep = " · " -- 2893
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 2894
	local titleY = winY + winH - 60 -- 2895
	if sIdx > 0 then -- 2895
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 2897
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 2898
		local xlLW = visualTextWidth(leftPart, 44) -- 2899
		local xlRW = visualTextWidth(rightPart, 44) -- 2900
		local useXl = xlLW + xlRW + 40 <= infoW -- 2901
		local titleBucket = useXl and "xl" or "lg" -- 2902
		local lw = useXl and xlLW or visualTextWidth(leftPart, 28) -- 2903
		local dotGap = useXl and 18 or 13 -- 2904
		texts:put( -- 2905
			titleBucket, -- 2905
			leftPart, -- 2905
			infoX, -- 2905
			titleY, -- 2905
			toColor(PALETTE.textBright), -- 2905
			0, -- 2905
			0.5, -- 2905
			"Left", -- 2905
			useXl and 1.8 or 1.4, -- 2905
			1, -- 2905
			0.1 -- 2905
		) -- 2905
		drawBlossomDot( -- 2906
			uiInkDraw, -- 2906
			uiArt, -- 2906
			"chap_title_dot", -- 2906
			infoX + lw + dotGap, -- 2906
			titleY - 1, -- 2906
			useXl and 11 or 8, -- 2906
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 2906
			0.92, -- 2906
			4 -- 2906
		) -- 2906
		texts:put( -- 2907
			titleBucket, -- 2907
			rightPart, -- 2907
			infoX + lw + dotGap * 2, -- 2907
			titleY, -- 2907
			toColor(PALETTE.textBright), -- 2907
			0, -- 2907
			0.5, -- 2907
			"Left", -- 2907
			useXl and 1.8 or 1.4, -- 2907
			1, -- 2907
			0.1 -- 2907
		) -- 2907
	else -- 2907
		local useXl = visualTextWidth(activeTitleZh, 44) <= infoW -- 2909
		texts:put( -- 2910
			useXl and "xl" or "lg", -- 2910
			activeTitleZh, -- 2910
			infoX, -- 2910
			titleY, -- 2910
			toColor(PALETTE.textBright), -- 2910
			0, -- 2910
			0.5, -- 2910
			"Left", -- 2910
			1.8, -- 2910
			1, -- 2910
			0.1 -- 2910
		) -- 2910
	end -- 2910
	local divY = titleY - 30 -- 2913
	drawHairline( -- 2914
		uiInkDraw, -- 2914
		uiArt, -- 2914
		"chap_info_line", -- 2914
		infoX + math.min(210, infoW * 0.5), -- 2914
		divY, -- 2914
		math.min(420, infoW), -- 2914
		PALETTE.silkDim, -- 2914
		0.56, -- 2914
		false, -- 2914
		2 -- 2914
	) -- 2914
	local whisperY = divY - 24 -- 2916
	local displayWhisper = museumHidden and (bothCleared and "双结局已成，序章旧井微光已现，亦可由此入关。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 2917
	texts:put( -- 2920
		"sm", -- 2920
		displayWhisper, -- 2920
		infoX, -- 2920
		whisperY, -- 2920
		toColor(PALETTE.textMid), -- 2920
		0, -- 2920
		0.5, -- 2920
		"Left", -- 2920
		0.6, -- 2920
		0.95, -- 2920
		0.08 -- 2920
	) -- 2920
	local ruleY = whisperY - 28 -- 2922
	local ruleText = activeEntry.ruleHint or "" -- 2923
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 2924
	if activeEntry.isMuseum then -- 2924
		if self.archiveMuseumSeen then -- 2924
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 2933
			ruleCol = PALETTE.emerald -- 2934
		elseif bothCleared then -- 2934
			ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。" -- 2936
			ruleCol = PALETTE.amber -- 2937
		else -- 2937
			ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。" -- 2939
			ruleCol = PALETTE.amberDim -- 2940
		end -- 2940
	end -- 2940
	if ruleText ~= "" then -- 2940
		texts:put( -- 2944
			"xs", -- 2944
			ruleText, -- 2944
			infoX, -- 2944
			ruleY, -- 2944
			toColor(ruleCol), -- 2944
			0, -- 2944
			0.5, -- 2944
			"Left", -- 2944
			0.4, -- 2944
			0.94, -- 2944
			0.08 -- 2944
		) -- 2944
	end -- 2944
	local presetClicked = false -- 2948
	local isGateHub = activeEntry.isHub == true -- 2949
	local goY = winY + 8 -- 2950
	local goH = 40 -- 2951
	if isGateHub then -- 2951
		local presetY = goY + goH + 14 -- 2953
		local presetH = 28 -- 2954
		local lblW = 70 -- 2955
		local pillGap = 10 -- 2956
		local keyHintW = frame.mode == "touch" and 0 or 72 -- 2957
		local pillW = math.min( -- 2958
			186, -- 2958
			math.max( -- 2958
				132, -- 2958
				math.floor((infoW - lblW - pillGap * 2 - keyHintW) / 2) -- 2958
			) -- 2958
		) -- 2958
		local pill0X = infoX + lblW + 6 -- 2959
		local pill1X = pill0X + pillW + pillGap -- 2960
		local pillBoxes = { -- 2961
			Rect(pill0X, presetY, pillW, presetH), -- 2961
			Rect(pill1X, presetY, pillW, presetH) -- 2961
		} -- 2961
		if frame.prevTab or frame.nextTab then -- 2961
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 2964
			self:emitSound("toggle") -- 2965
		end -- 2965
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 2967
		if hitPreset >= 0 then -- 2967
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 2969
			if self.gatePreviewPreset ~= nextPreset then -- 2969
				self.gatePreviewPreset = nextPreset -- 2971
				self:emitSound("toggle") -- 2972
			end -- 2972
			presetClicked = true -- 2974
		end -- 2974
		texts:put( -- 2977
			"xs", -- 2977
			"起手血量", -- 2977
			infoX, -- 2977
			presetY + presetH * 0.5, -- 2977
			toColor(PALETTE.textMid), -- 2977
			0, -- 2977
			0.5, -- 2977
			"Left", -- 2977
			0.8, -- 2977
			0.9, -- 2977
			0.08 -- 2977
		) -- 2977
		local function drawPresetPill(box, label, selected, col) -- 2979
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 2980
			uiInkDraw:drawRect( -- 2981
				box, -- 2982
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 2983
				selected and 1.3 or 0.8, -- 2984
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 2985
			) -- 2985
			texts:put( -- 2987
				"xs", -- 2988
				label, -- 2989
				box.x + box.width * 0.5, -- 2990
				box.y + box.height * 0.5, -- 2991
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 2992
				0.5, -- 2993
				0.5, -- 2994
				"Center", -- 2995
				0.6, -- 2996
				selected and 1 or 0.8, -- 2997
				0.08 -- 2998
			) -- 2998
		end -- 2979
		drawPresetPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan) -- 3001
		drawPresetPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber) -- 3002
		if frame.mode ~= "touch" and pill1X + pillW + 64 <= infoX + infoW then -- 3002
			local toggleHint = frame.mode == "gamepad" and "LB/RB" or "Q/E 切换" -- 3004
			texts:put( -- 3005
				"xs", -- 3005
				toggleHint, -- 3005
				pill1X + pillW + 10, -- 3005
				presetY + presetH * 0.5, -- 3005
				toColor(PALETTE.textDim), -- 3005
				0, -- 3005
				0.5, -- 3005
				"Left", -- 3005
				0.6, -- 3005
				0.72, -- 3005
				0.06 -- 3005
			) -- 3005
		end -- 3005
	end -- 3005
	local goX = infoX -- 3009
	local goW = museumHidden and 228 or 206 -- 3010
	local goBox = Rect(goX, goY, goW, goH) -- 3011
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 3012
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 3013
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 3014
	local goLabel = museumHidden and "进入隐藏关" or (activeEntry.isMuseum and "重温西厅" or "入此卷章") -- 3015
	local goRibbonW = museumHidden and 260 or 238 -- 3016
	local goRibbonX = goX + (museumHidden and 112 or 100) -- 3017
	local goLineW = museumHidden and 206 or 184 -- 3018
	local goLineX = goX + (museumHidden and 102 or 90) -- 3019
	local goTagX = goX + (museumHidden and 168 or 152) -- 3020
	local goDotCol = museumHidden and PALETTE.amber or PALETTE.rouge -- 3021
	local goRibCol = museumHidden and (goHover and PALETTE.amber or PALETTE.amberDim) or (goHover and PALETTE.rouge or PALETTE.rougeSoft) -- 3022
	drawSilkRibbon( -- 3025
		uiDraw, -- 3025
		uiArt, -- 3025
		"chap_go_rib", -- 3025
		goRibbonX, -- 3025
		goY + goH * 0.5, -- 3025
		goRibbonW, -- 3025
		38, -- 3025
		goRibCol, -- 3025
		(goHover and 0.68 or 0.46) * breathe, -- 3025
		0 -- 3025
	) -- 3025
	drawHairline( -- 3026
		uiInkDraw, -- 3026
		uiArt, -- 3026
		"chap_go_line", -- 3026
		goLineX, -- 3026
		goY + 3, -- 3026
		goLineW, -- 3026
		PALETTE.silkLine, -- 3026
		goHover and 0.68 or 0.4, -- 3026
		false, -- 3026
		2 -- 3026
	) -- 3026
	drawBlossomDot( -- 3027
		uiInkDraw, -- 3027
		uiArt, -- 3027
		"chap_go_dot", -- 3027
		goX + 14, -- 3027
		goY + goH * 0.5, -- 3027
		14, -- 3027
		goDotCol, -- 3027
		0.96, -- 3027
		4 -- 3027
	) -- 3027
	texts:put( -- 3028
		"md", -- 3028
		goLabel, -- 3028
		goX + 34, -- 3028
		goY + goH * 0.5, -- 3028
		toColor(PALETTE.textBright), -- 3028
		0, -- 3028
		0.5, -- 3028
		"Left", -- 3028
		3.4, -- 3028
		1, -- 3028
		0.1 -- 3028
	) -- 3028
	texts:put( -- 3029
		"xs", -- 3029
		chapConfirmTag, -- 3029
		goTagX, -- 3029
		goY + goH * 0.5, -- 3029
		toColor(PALETTE.textDim), -- 3029
		0, -- 3029
		0.5, -- 3029
		"Left", -- 3029
		1, -- 3029
		0.82, -- 3029
		0.08 -- 3029
	) -- 3029
	local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 3030
	if goX + goW + 170 <= infoX + infoW then -- 3030
		texts:put( -- 3034
			"xs", -- 3034
			previewHint, -- 3034
			goX + goW + 18, -- 3034
			goY + goH * 0.5, -- 3034
			toColor(PALETTE.textDim), -- 3034
			0, -- 3034
			0.5, -- 3034
			"Left", -- 3034
			0.6, -- 3034
			0.78, -- 3034
			0.08 -- 3034
		) -- 3034
	end -- 3034
	local veilCenterY = layout.veilY + layout.veilH * 0.5 -- 3038
	drawSilkVeil( -- 3039
		uiDraw, -- 3039
		uiArt, -- 3039
		"chap_track_veil", -- 3039
		w * 0.5, -- 3039
		veilCenterY, -- 3039
		w - marginX * 1.1, -- 3039
		layout.veilH, -- 3039
		PALETTE.inkWash, -- 3039
		0.78, -- 3039
		-2 -- 3039
	) -- 3039
	drawHairline( -- 3040
		uiInkDraw, -- 3040
		uiArt, -- 3040
		"chap_map_top", -- 3040
		w * 0.5, -- 3040
		layout.veilY + layout.veilH - 1, -- 3040
		w - marginX * 1.4, -- 3040
		PALETTE.silkDim, -- 3040
		0.28, -- 3040
		false, -- 3040
		1 -- 3040
	) -- 3040
	drawHairline( -- 3041
		uiInkDraw, -- 3041
		uiArt, -- 3041
		"chap_map_bot", -- 3041
		w * 0.5, -- 3041
		layout.veilY + 1, -- 3041
		w - marginX * 1.4, -- 3041
		PALETTE.silkDim, -- 3041
		0.28, -- 3041
		false, -- 3041
		1 -- 3041
	) -- 3041
	local row0Y = layout.rowY[1] -- 3043
	local row1Y = layout.rowY[2] -- 3044
	local row2Y = layout.rowY[3] -- 3045
	local spineX = layout.spineX -- 3046
	local trackX0 = layout.trackX0 -- 3047
	local trackX1 = layout.trackX1 -- 3048
	local conduitY = layout.conduitY -- 3049
	local soldierHighlight = activeEntry.track == "soldier" or isGateHub and self.gatePreviewPreset == "full" -- 3051
	local childHighlight = activeEntry.track == "child" or isGateHub and self.gatePreviewPreset == "injured" -- 3052
	local commonAlpha = activeEntry.track == "common" and 195 or 135 -- 3053
	local soldierAlpha = soldierHighlight and 225 or 125 -- 3054
	local childAlpha = childHighlight and 225 or 125 -- 3055
	local forkAlpha = isGateHub and 225 or 165 -- 3056
	local function drawTrackHeader(y, title, sub, col, bright) -- 3059
		uiInkDraw:drawRect( -- 3060
			Rect(layout.headerX, y - 16, 3, 32), -- 3061
			toColor(col, bright and 235 or 135) -- 3062
		) -- 3062
		texts:put( -- 3064
			"sm", -- 3064
			title, -- 3064
			layout.headerX + 12, -- 3064
			y + 7, -- 3064
			toColor(bright and PALETTE.textBright or col), -- 3064
			0, -- 3064
			0.5, -- 3064
			"Left", -- 3064
			1.4, -- 3064
			bright and 0.98 or 0.84, -- 3064
			0.08 -- 3064
		) -- 3064
		texts:put( -- 3065
			"xs", -- 3065
			sub, -- 3065
			layout.headerX + 12, -- 3065
			y - 12, -- 3065
			toColor(bright and col or PALETTE.textDim), -- 3065
			0, -- 3065
			0.5, -- 3065
			"Left", -- 3065
			0.4, -- 3065
			bright and 0.94 or 0.78, -- 3065
			0.08 -- 3065
		) -- 3065
	end -- 3059
	drawTrackHeader( -- 3067
		row0Y, -- 3067
		"共通篇", -- 3067
		"2D 像素 · 血量继承", -- 3067
		PALETTE.silkLine, -- 3067
		activeEntry.track == "common" -- 3067
	) -- 3067
	drawTrackHeader( -- 3068
		row1Y, -- 3068
		"双人同行线", -- 3068
		"满血 ≥80% · 2D 像素", -- 3068
		PALETTE.cyan, -- 3068
		soldierHighlight -- 3068
	) -- 3068
	drawTrackHeader( -- 3069
		row2Y, -- 3069
		"小满独行线", -- 3069
		"受伤 <80% · 真 3D", -- 3069
		PALETTE.amber, -- 3069
		childHighlight -- 3069
	) -- 3069
	uiInkDraw:drawSegment( -- 3072
		Vec2(trackX0, row0Y), -- 3072
		Vec2(trackX1, row0Y), -- 3072
		1.15, -- 3072
		toColor(PALETTE.silkLine, commonAlpha) -- 3072
	) -- 3072
	local forkCol = toColor(PALETTE.rouge, forkAlpha) -- 3075
	uiInkDraw:drawSegment( -- 3076
		Vec2(trackX1, row0Y - 12), -- 3076
		Vec2(trackX1, conduitY), -- 3076
		1.15, -- 3076
		forkCol -- 3076
	) -- 3076
	drawChevron( -- 3077
		uiInkDraw, -- 3077
		trackX1, -- 3077
		(row0Y - 12 + conduitY) * 0.5, -- 3077
		7, -- 3077
		0, -- 3077
		-1, -- 3077
		1, -- 3077
		forkCol -- 3077
	) -- 3077
	local midConduitX = (spineX + trackX1) * 0.5 -- 3078
	local conduitGapHalf = 88 -- 3079
	if midConduitX - conduitGapHalf > spineX + 12 then -- 3079
		uiInkDraw:drawSegment( -- 3081
			Vec2(trackX1, conduitY), -- 3081
			Vec2(midConduitX + conduitGapHalf, conduitY), -- 3081
			1.1, -- 3081
			forkCol -- 3081
		) -- 3081
		uiInkDraw:drawSegment( -- 3082
			Vec2(midConduitX - conduitGapHalf, conduitY), -- 3082
			Vec2(spineX, conduitY), -- 3082
			1.1, -- 3082
			forkCol -- 3082
		) -- 3082
		drawChevron( -- 3083
			uiInkDraw, -- 3083
			(trackX1 + midConduitX + conduitGapHalf) * 0.5, -- 3083
			conduitY, -- 3083
			7, -- 3083
			-1, -- 3083
			0, -- 3083
			1, -- 3083
			forkCol -- 3083
		) -- 3083
		drawChevron( -- 3084
			uiInkDraw, -- 3084
			(spineX + midConduitX - conduitGapHalf) * 0.5, -- 3084
			conduitY, -- 3084
			7, -- 3084
			-1, -- 3084
			0, -- 3084
			1, -- 3084
			forkCol -- 3084
		) -- 3084
	else -- 3084
		uiInkDraw:drawSegment( -- 3086
			Vec2(trackX1, conduitY), -- 3086
			Vec2(spineX, conduitY), -- 3086
			1.1, -- 3086
			forkCol -- 3086
		) -- 3086
	end -- 3086
	texts:put( -- 3088
		"xs", -- 3088
		"城门 80% 血量分线", -- 3088
		midConduitX, -- 3088
		conduitY, -- 3088
		toColor(isGateHub and PALETTE.crimsonCore or PALETTE.rouge), -- 3088
		0.5, -- 3088
		0.5, -- 3088
		"Center", -- 3088
		1, -- 3088
		isGateHub and 0.98 or 0.86, -- 3088
		0.08 -- 3088
	) -- 3088
	drawDiamond( -- 3089
		uiInkDraw, -- 3089
		spineX, -- 3089
		conduitY, -- 3089
		4.2, -- 3089
		toColor(PALETTE.rouge, forkAlpha) -- 3089
	) -- 3089
	local soldierLineCol = toColor(PALETTE.cyan, soldierAlpha) -- 3092
	uiInkDraw:drawSegment( -- 3093
		Vec2(spineX, conduitY - 4), -- 3093
		Vec2(spineX, row1Y), -- 3093
		1.15, -- 3093
		soldierLineCol -- 3093
	) -- 3093
	uiInkDraw:drawSegment( -- 3094
		Vec2(spineX, row1Y), -- 3094
		Vec2(trackX1, row1Y), -- 3094
		1.15, -- 3094
		soldierLineCol -- 3094
	) -- 3094
	drawChevron( -- 3095
		uiInkDraw, -- 3095
		spineX + 18, -- 3095
		row1Y, -- 3095
		7, -- 3095
		1, -- 3095
		0, -- 3095
		1, -- 3095
		soldierLineCol -- 3095
	) -- 3095
	local childLineCol = toColor(PALETTE.amber, childAlpha) -- 3098
	uiInkDraw:drawSegment( -- 3099
		Vec2(spineX, row1Y - 2), -- 3099
		Vec2(spineX, row2Y), -- 3099
		1.15, -- 3099
		childLineCol -- 3099
	) -- 3099
	uiInkDraw:drawSegment( -- 3100
		Vec2(spineX, row2Y), -- 3100
		Vec2(trackX1, row2Y), -- 3100
		1.15, -- 3100
		childLineCol -- 3100
	) -- 3100
	drawChevron( -- 3101
		uiInkDraw, -- 3101
		spineX + 18, -- 3101
		row2Y, -- 3101
		7, -- 3101
		1, -- 3101
		0, -- 3101
		1, -- 3101
		childLineCol -- 3101
	) -- 3101
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 195 or (bothCleared and 165 or 105)) -- 3104
	drawDashedSegment( -- 3108
		uiInkDraw, -- 3108
		trackX1 + 12, -- 3108
		row1Y, -- 3108
		layout.joinX, -- 3108
		row1Y, -- 3108
		0.95, -- 3108
		museumLineCol, -- 3108
		5, -- 3108
		4 -- 3108
	) -- 3108
	drawDashedSegment( -- 3109
		uiInkDraw, -- 3109
		trackX1 + 12, -- 3109
		row2Y, -- 3109
		layout.joinX, -- 3109
		row2Y, -- 3109
		0.95, -- 3109
		museumLineCol, -- 3109
		5, -- 3109
		4 -- 3109
	) -- 3109
	drawDashedSegment( -- 3110
		uiInkDraw, -- 3110
		layout.joinX, -- 3110
		row1Y, -- 3110
		layout.joinX, -- 3110
		row2Y, -- 3110
		0.95, -- 3110
		museumLineCol, -- 3110
		5, -- 3110
		4 -- 3110
	) -- 3110
	drawDashedSegment( -- 3111
		uiInkDraw, -- 3111
		layout.joinX, -- 3111
		layout.museumY, -- 3111
		layout.museumX - 13, -- 3111
		layout.museumY, -- 3111
		0.95, -- 3111
		museumLineCol, -- 3111
		5, -- 3111
		4 -- 3111
	) -- 3111
	drawChevron( -- 3112
		uiInkDraw, -- 3112
		layout.museumX - 18, -- 3112
		layout.museumY, -- 3112
		6.5, -- 3112
		1, -- 3112
		0, -- 3112
		0.95, -- 3112
		museumLineCol -- 3112
	) -- 3112
	local i = 0 -- 3115
	do -- 3115
		i = 0 -- 3116
		while i < #CHAPTERS do -- 3116
			local st = layout.stations[i + 1] -- 3117
			local sx = st.x -- 3118
			local sy = st.y -- 3119
			local entry = CHAPTERS[i + 1] -- 3120
			local rt = themeOf(entry.room.key) -- 3121
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 3122
			local active = self.chapterSelected == i -- 3123
			local cleared = self:isEntryCleared(entry) -- 3124
			local isSess = self:isSessionChapter(entry) -- 3125
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 3126
			if isSess and not active then -- 3126
				uiArt:tryPlace( -- 3137
					"ink_enso_fine", -- 3137
					"chap_st_sess_" .. tostring(i), -- 3137
					sx, -- 3137
					sy, -- 3137
					24, -- 3137
					24, -- 3137
					{ -- 3137
						color = toColor(PALETTE.cyanCore), -- 3138
						opacity = 0.52 + 0.2 * math.sin(self.time * 3), -- 3138
						layer = 2 -- 3138
					} -- 3138
				) -- 3138
			end -- 3138
			if active then -- 3138
				fillRadialGlow( -- 3143
					uiGlow, -- 3143
					sx, -- 3143
					sy, -- 3143
					25, -- 3143
					25, -- 3143
					toColor(PALETTE.rouge, 38 * breathe), -- 3143
					Color(182, 58, 56, 0), -- 3143
					12 -- 3143
				) -- 3143
				uiArt:tryPlace( -- 3144
					"ink_enso_fine", -- 3144
					"chap_st_ring_" .. tostring(i), -- 3144
					sx, -- 3144
					sy, -- 3144
					31, -- 3144
					31, -- 3144
					{ -- 3144
						color = toColor(PALETTE.silkLine), -- 3145
						opacity = 0.82, -- 3145
						angle = self.time * 18, -- 3145
						layer = 3 -- 3145
					} -- 3145
				) -- 3145
				if entry.isHub or entry.isMuseum then -- 3145
					drawDiamond( -- 3148
						uiInkDraw, -- 3148
						sx, -- 3148
						sy, -- 3148
						8.5, -- 3148
						toColor(PALETTE.rouge, 245), -- 3148
						1.3, -- 3148
						toColor(PALETTE.textBright, 220) -- 3148
					) -- 3148
				else -- 3148
					drawBlossomDot( -- 3150
						uiInkDraw, -- 3150
						uiArt, -- 3150
						"chap_st_dot_" .. tostring(i), -- 3150
						sx, -- 3150
						sy, -- 3150
						16, -- 3150
						PALETTE.rouge, -- 3150
						0.98, -- 3150
						4 -- 3150
					) -- 3150
				end -- 3150
			elseif entry.isHub then -- 3150
				fillRadialGlow( -- 3153
					uiGlow, -- 3153
					sx, -- 3153
					sy, -- 3153
					18, -- 3153
					18, -- 3153
					toColor(PALETTE.rouge, 24 * breathe), -- 3153
					Color(182, 58, 56, 0), -- 3153
					10 -- 3153
				) -- 3153
				drawDiamond( -- 3154
					uiInkDraw, -- 3154
					sx, -- 3154
					sy, -- 3154
					8.2, -- 3154
					Color(26, 14, 18, 240), -- 3154
					1.4, -- 3154
					toColor(PALETTE.rouge, 235) -- 3154
				) -- 3154
				drawDiamond( -- 3155
					uiInkDraw, -- 3155
					sx, -- 3155
					sy, -- 3155
					3.6, -- 3155
					toColor(PALETTE.crimsonCore, 235) -- 3155
				) -- 3155
			elseif entry.isMuseum then -- 3155
				local hiddenNode = not self.archiveMuseumSeen -- 3157
				drawDiamond( -- 3158
					uiInkDraw, -- 3159
					sx, -- 3160
					sy, -- 3161
					8, -- 3162
					hiddenNode and Color(14, 18, 26, 225) or toColor(PALETTE.emerald, 195), -- 3163
					1.3, -- 3164
					toColor(baseCol, hiddenNode and (bothCleared and 225 or 175) or 235) -- 3165
				) -- 3165
				drawDiamond( -- 3167
					uiInkDraw, -- 3168
					sx, -- 3169
					sy, -- 3170
					3.2, -- 3171
					toColor(hiddenNode and (bothCleared and PALETTE.amberCore or PALETTE.amberDim) or PALETTE.textBright, hiddenNode and (bothCleared and 225 or 185) or 225) -- 3172
				) -- 3172
			elseif entry.isEnding then -- 3172
				if cleared then -- 3172
					fillRadialGlow( -- 3176
						uiGlow, -- 3176
						sx, -- 3176
						sy, -- 3176
						18, -- 3176
						18, -- 3176
						toColor(baseCol, 28 * breathe), -- 3176
						Color(baseCol.r, baseCol.g, baseCol.b, 0), -- 3176
						10 -- 3176
					) -- 3176
				end -- 3176
				uiArt:tryPlace( -- 3178
					"ink_enso_fine", -- 3178
					"chap_st_ring_" .. tostring(i), -- 3178
					sx, -- 3178
					sy, -- 3178
					21, -- 3178
					21, -- 3178
					{ -- 3178
						color = toColor(baseCol), -- 3179
						opacity = cleared and 0.94 or 0.72, -- 3179
						layer = 3 -- 3179
					} -- 3179
				) -- 3179
				drawDiamond( -- 3181
					uiInkDraw, -- 3182
					sx, -- 3183
					sy, -- 3184
					5.4, -- 3185
					cleared and toColor(baseCol, 240) or Color(16, 20, 30, 230), -- 3186
					1.1, -- 3187
					toColor(baseCol, 225) -- 3188
				) -- 3188
			else -- 3188
				uiArt:tryPlace( -- 3191
					"ink_enso_fine", -- 3191
					"chap_st_ring_" .. tostring(i), -- 3191
					sx, -- 3191
					sy, -- 3191
					17, -- 3191
					17, -- 3191
					{ -- 3191
						color = toColor(baseCol), -- 3192
						opacity = 0.82, -- 3192
						layer = 3 -- 3192
					} -- 3192
				) -- 3192
				drawBlossomDot( -- 3194
					uiInkDraw, -- 3194
					uiArt, -- 3194
					"chap_st_dot_" .. tostring(i), -- 3194
					sx, -- 3194
					sy, -- 3194
					7.5, -- 3194
					baseCol, -- 3194
					0.88, -- 3194
					4 -- 3194
				) -- 3194
			end -- 3194
			local labelY = entry.track == "common" and sy + 24 or sy - 23 -- 3198
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 3199
			texts:put( -- 3204
				"xs", -- 3204
				entryShortName, -- 3204
				sx, -- 3204
				labelY, -- 3204
				toColor(labelCol), -- 3204
				0.5, -- 3204
				0.5, -- 3204
				"Center", -- 3204
				0.8, -- 3204
				active and 1 or 0.88, -- 3204
				0.08 -- 3204
			) -- 3204
			if entry.isMuseum then -- 3204
				local subTag = self.archiveMuseumSeen and "可重温" or (bothCleared and "旧井可启" or "隐藏关卡") -- 3206
				texts:put( -- 3207
					"xs", -- 3207
					subTag, -- 3207
					sx, -- 3207
					sy + 22, -- 3207
					toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.amberDim)), -- 3207
					0.5, -- 3207
					0.5, -- 3207
					"Center", -- 3207
					0.4, -- 3207
					0.86, -- 3207
					0.06 -- 3207
				) -- 3207
			end -- 3207
			i = i + 1 -- 3116
		end -- 3116
	end -- 3116
	local backX = marginX -- 3211
	local backY = 34 + frame.safe.bottom * 0.45 -- 3212
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 3213
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 3214
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 3215
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 3216
	drawSilkKeycap( -- 3217
		uiInkDraw, -- 3217
		texts, -- 3217
		backX, -- 3217
		backY + 4, -- 3217
		48, -- 3217
		24, -- 3217
		chapBackTag, -- 3217
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 3217
		0.92, -- 3217
		backHover -- 3217
	) -- 3217
	texts:put( -- 3218
		"sm", -- 3218
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 3218
		backX + 60, -- 3218
		backY + 16, -- 3218
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 3218
		0, -- 3218
		0.5, -- 3218
		"Left", -- 3218
		1.8, -- 3218
		0.9, -- 3218
		0.08 -- 3218
	) -- 3218
	texts:put( -- 3219
		"xs", -- 3219
		chapFooter, -- 3219
		w - marginX, -- 3219
		backY + 16, -- 3219
		toColor(PALETTE.textDim), -- 3219
		1, -- 3219
		0.5, -- 3219
		"Right", -- 3219
		1, -- 3219
		0.76, -- 3219
		0.08 -- 3219
	) -- 3219
	if frame.click and backHover then -- 3219
		self:emitSound("back") -- 3222
		return back -- 3223
	end -- 3223
	local ____temp_12 -- 3226
	if frame.mode == "touch" then -- 3226
		____temp_12 = hitStation >= 0 and hitStation == prevSelected -- 3227
	else -- 3227
		____temp_12 = hitStation >= 0 -- 3228
	end -- 3228
	local stationConfirmed = ____temp_12 -- 3226
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 3226
		if museumHidden then -- 3226
			self.chapterMuseumConfirm = true -- 3231
			self.chapterMuseumConfirmSel = 1 -- 3232
			self:emitSound("confirm") -- 3233
			self:resetInput() -- 3234
			return {type = "none"} -- 3235
		end -- 3235
		self:emitSound("start") -- 3237
		return { -- 3238
			type = "jump", -- 3239
			roomIndex = activeEntry.roomIndex, -- 3240
			zoneIdx = activeEntry.zoneIdx, -- 3241
			route = activeEntry.route, -- 3242
			gatePreset = isGateHub and self.gatePreviewPreset or nil -- 3243
		} -- 3243
	end -- 3243
	return {type = "none"} -- 3246
end -- 2662
function MenuRenderer.prototype.drawChaptersPortrait(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3250
	if self.chapterMuseumConfirm then -- 3250
		local museumEntry = CHAPTERS[self.chapterSelected + 1] -- 3261
		if museumEntry == nil or not museumEntry.isMuseum then -- 3261
			self.chapterMuseumConfirm = false -- 3263
		else -- 3263
			local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 3265
			local hiddenMsg = bothCleared and "这是隐藏关卡，是否直接进入体验？" or "这是双结局隐藏关卡，是否直接进入体验？" -- 3266
			local hiddenSub = bothCleared and "也可从正式序章旧井触发 · 章节试玩不写入正式档案" or "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案" -- 3269
			local dlgRes = self:drawConfirmDialog( -- 3272
				frame, -- 3273
				uiDraw, -- 3274
				uiInkDraw, -- 3275
				uiArt, -- 3276
				texts, -- 3277
				w, -- 3278
				h, -- 3279
				"进入隐藏关卡", -- 3280
				hiddenMsg, -- 3281
				"进入隐藏关", -- 3282
				"暂不进入", -- 3283
				self.chapterMuseumConfirmSel, -- 3284
				function(sel) -- 3285
					self.chapterMuseumConfirmSel = sel -- 3286
				end, -- 3285
				hiddenSub -- 3288
			) -- 3288
			if dlgRes == "confirm" then -- 3288
				self.chapterMuseumConfirm = false -- 3291
				self:emitSound("start") -- 3292
				self:resetInput() -- 3293
				return {type = "jump", roomIndex = museumEntry.roomIndex, route = museumEntry.route} -- 3294
			end -- 3294
			if dlgRes == "cancel" then -- 3294
				self.chapterMuseumConfirm = false -- 3297
				self:emitSound("back") -- 3298
				self:resetInput() -- 3299
			end -- 3299
			return {type = "none"} -- 3301
		end -- 3301
	end -- 3301
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 3305
	if frame.back or frame.rightClick then -- 3305
		self:emitSound("back") -- 3307
		return back -- 3308
	end -- 3308
	local fr = computePortraitFrame(w, h, frame.safe) -- 3311
	local layout = computeChapterPortraitLayout(w, h, frame.safe) -- 3312
	local marginX = layout.marginX -- 3313
	local cx = w * 0.5 -- 3314
	local stationBoxes = {} -- 3315
	local s = 0 -- 3316
	do -- 3316
		s = 0 -- 3317
		while s < #layout.stations do -- 3317
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 3318
			s = s + 1 -- 3317
		end -- 3317
	end -- 3317
	local prevSelected = self.chapterSelected -- 3321
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 3322
	local keys = frame.keys -- 3323
	if frame.click and hitStation >= 0 then -- 3323
		self.chapterSelected = hitStation -- 3325
	elseif keys.left or keys.right or keys.up or keys.down then -- 3325
		self.chapterSelected = self:navigateChapterPortrait(self.chapterSelected, keys) -- 3327
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 3327
		local step = frame.wheelY > 0.1 and -1 or 1 -- 3329
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 3330
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 3330
		self.chapterSelected = hitStation -- 3332
	end -- 3332
	if self.chapterSelected ~= prevSelected then -- 3332
		local ____opt_13 = CHAPTERS[self.chapterSelected + 1] -- 3332
		if ____opt_13 and ____opt_13.isEnding then -- 3332
			self.lastEndingSelected = self.chapterSelected -- 3336
		end -- 3336
		self:emitSound("hover") -- 3338
	end -- 3338
	uiDraw:drawRect( -- 3341
		Rect(0, 0, w, h), -- 3341
		Color(10, 12, 19, 206) -- 3341
	) -- 3341
	local headerY = layout.headerY -- 3344
	texts:put( -- 3345
		"banner", -- 3345
		"选择章节", -- 3345
		marginX, -- 3345
		headerY, -- 3345
		toColor(PALETTE.textBright), -- 3345
		0, -- 3345
		0.5, -- 3345
		"Left", -- 3345
		3, -- 3345
		0.96, -- 3345
		0.1 -- 3345
	) -- 3345
	local badgeH = 22 -- 3346
	local badgeGap = 8 -- 3347
	local badgeW = math.min( -- 3348
		112, -- 3348
		math.floor((w - marginX * 2 - 186) / 2 - badgeGap * 0.5) -- 3348
	) -- 3348
	local badgeY = headerY - badgeH * 0.5 -- 3349
	local lampBadgeX = w - marginX - badgeW -- 3350
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 3351
	local function drawBadge(bx, label, cleared, col) -- 3352
		uiInkDraw:drawRect( -- 3353
			Rect(bx, badgeY, badgeW, badgeH), -- 3354
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 3355
			cleared and 1.1 or 0.7, -- 3356
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 3357
		) -- 3357
		local dotX = bx + 12 -- 3359
		local dotY = badgeY + badgeH * 0.5 -- 3360
		if cleared then -- 3360
			drawDiamond( -- 3362
				uiInkDraw, -- 3362
				dotX, -- 3362
				dotY, -- 3362
				4, -- 3362
				toColor(col, 240) -- 3362
			) -- 3362
		else -- 3362
			drawDiamond( -- 3364
				uiInkDraw, -- 3364
				dotX, -- 3364
				dotY, -- 3364
				3.8, -- 3364
				Color(0, 0, 0, 0), -- 3364
				1, -- 3364
				toColor(PALETTE.silkDim, 140) -- 3364
			) -- 3364
		end -- 3364
		texts:put( -- 3366
			"xs", -- 3366
			label, -- 3366
			bx + 22, -- 3366
			dotY, -- 3366
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 3366
			0, -- 3366
			0.5, -- 3366
			"Left", -- 3366
			0.8, -- 3366
			cleared and 0.96 or 0.72, -- 3366
			0.08 -- 3366
		) -- 3366
	end -- 3352
	if badgeW >= 66 then -- 3352
		drawBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan) -- 3369
		drawBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber) -- 3370
	end -- 3370
	drawHairline( -- 3372
		uiInkDraw, -- 3372
		uiArt, -- 3372
		"chap_top_line_p", -- 3372
		cx, -- 3372
		headerY - 24, -- 3372
		w - marginX * 2, -- 3372
		PALETTE.silkDim, -- 3372
		0.58, -- 3372
		true, -- 3372
		2 -- 3372
	) -- 3372
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 3374
	local activeRoom = activeEntry.room -- 3375
	local theme = themeOf(activeRoom.key) -- 3376
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 3377
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 3378
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 3379
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 3380
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 3381
	local museumHidden = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 3382
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素" -- 3383
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 3384
	local winX = layout.winX -- 3395
	local winY = layout.winY -- 3396
	local winW = layout.winW -- 3397
	local winH = layout.winH -- 3398
	local winBox = Rect(winX, winY, winW, winH) -- 3399
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 3400
	uiArt:tryPlace( -- 3401
		"ink_frame_mask", -- 3401
		"chap_win_shadow_p", -- 3401
		winX + winW * 0.5, -- 3401
		winY + winH * 0.5, -- 3401
		winW + 24, -- 3401
		winH + 20, -- 3401
		{ -- 3401
			color = toColor(PALETTE.inkVoid), -- 3402
			opacity = 0.88, -- 3402
			layer = -2 -- 3402
		} -- 3402
	) -- 3402
	local bgSlot = museumHidden and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key)) -- 3404
	local ____opt_15 = ASSET_SLOTS[bgSlot] -- 3404
	local slotAnchorY = ____opt_15 and ____opt_15.anchorY or 0 -- 3407
	local artH = winH - 8 -- 3408
	uiArt:tryPlace( -- 3409
		bgSlot, -- 3409
		"chap_win_art_p", -- 3409
		winX + winW * 0.5, -- 3409
		winY + 4 + artH * slotAnchorY, -- 3409
		winW - 8, -- 3409
		artH, -- 3409
		{opacity = museumHidden and 0.62 or 0.94, layer = -1} -- 3409
	) -- 3409
	fillVGradRect( -- 3412
		uiInkDraw, -- 3412
		winX, -- 3412
		winY, -- 3412
		winW, -- 3412
		48, -- 3412
		Color(10, 12, 19, 214), -- 3412
		Color(10, 12, 19, 0) -- 3412
	) -- 3412
	fillVGradRect( -- 3413
		uiInkDraw, -- 3413
		winX, -- 3413
		winY + winH - 40, -- 3413
		winW, -- 3413
		40, -- 3413
		Color(10, 12, 19, 0), -- 3413
		Color(10, 12, 19, 160) -- 3413
	) -- 3413
	fillHGradRect( -- 3414
		uiInkDraw, -- 3414
		winX, -- 3414
		winY, -- 3414
		26, -- 3414
		winH, -- 3414
		Color(10, 12, 19, 130), -- 3414
		Color(10, 12, 19, 0) -- 3414
	) -- 3414
	fillHGradRect( -- 3415
		uiInkDraw, -- 3415
		winX + winW - 26, -- 3415
		winY, -- 3415
		26, -- 3415
		winH, -- 3415
		Color(10, 12, 19, 0), -- 3415
		Color(10, 12, 19, 130) -- 3415
	) -- 3415
	drawFiligreeCorners( -- 3416
		uiInkDraw, -- 3416
		uiArt, -- 3416
		"chap_win_frame_p", -- 3416
		winX, -- 3416
		winY, -- 3416
		winW, -- 3416
		winH, -- 3416
		winHover and PALETTE.textBright or trackAccent, -- 3416
		winHover and 0.92 or 0.72, -- 3416
		26, -- 3416
		true, -- 3416
		3 -- 3416
	) -- 3416
	texts:put( -- 3417
		"xs", -- 3418
		((((activeEntry.actCodeOverride or theme.actCode) .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 3419
		winX + 16, -- 3420
		winY + winH - 18, -- 3421
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid), -- 3422
		0, -- 3423
		0.5, -- 3424
		"Left", -- 3425
		1.2, -- 3426
		0.94, -- 3427
		0.08 -- 3428
	) -- 3428
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 3430
	local isCleared = self:isEntryCleared(activeEntry) -- 3431
	local winStatusLabel = "" -- 3432
	local winStatusCol = PALETTE.silkLine -- 3433
	if isCurrentSess then -- 3433
		winStatusLabel = "当前存档" -- 3435
		winStatusCol = PALETTE.cyanCore -- 3436
	elseif museumHidden then -- 3436
		winStatusLabel = bothCleared and "旧井可启" or "隐藏关卡" -- 3438
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 3439
	elseif isCleared then -- 3439
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 3441
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 3442
	end -- 3442
	if winStatusLabel ~= "" then -- 3442
		local stW = math.max( -- 3445
			72, -- 3445
			visualTextWidth(winStatusLabel, 15) + 20 -- 3445
		) -- 3445
		local stX = winX + winW - stW - 12 -- 3446
		local stY = winY + winH - 40 -- 3447
		uiInkDraw:drawRect( -- 3448
			Rect(stX, stY, stW, 20), -- 3448
			Color(12, 16, 24, 210), -- 3448
			0.9, -- 3448
			toColor(winStatusCol, 200) -- 3448
		) -- 3448
		texts:put( -- 3449
			"xs", -- 3449
			winStatusLabel, -- 3449
			stX + stW * 0.5, -- 3449
			stY + 10, -- 3449
			toColor(winStatusCol), -- 3449
			0.5, -- 3449
			0.5, -- 3449
			"Center", -- 3449
			1, -- 3449
			0.96, -- 3449
			0.06 -- 3449
		) -- 3449
	end -- 3449
	local sep = " · " -- 3453
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 3454
	local titleY = layout.infoTitleY -- 3455
	if sIdx > 0 then -- 3455
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 3457
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 3458
		local xlW = visualTextWidth(leftPart, 44) + visualTextWidth(rightPart, 44) + 40 -- 3459
		local useXlFinal = xlW <= w - marginX * 2 -- 3460
		local bucket = useXlFinal and "xl" or "lg" -- 3461
		local size = useXlFinal and 44 or 28 -- 3462
		local lw = visualTextWidth(leftPart, size) -- 3463
		local dotGap = useXlFinal and 16 or 12 -- 3464
		texts:put( -- 3465
			bucket, -- 3465
			leftPart, -- 3465
			marginX, -- 3465
			titleY, -- 3465
			toColor(PALETTE.textBright), -- 3465
			0, -- 3465
			0.5, -- 3465
			"Left", -- 3465
			useXlFinal and 1.8 or 1.4, -- 3465
			1, -- 3465
			0.1 -- 3465
		) -- 3465
		drawBlossomDot( -- 3466
			uiInkDraw, -- 3466
			uiArt, -- 3466
			"chap_title_dot_p", -- 3466
			marginX + lw + dotGap, -- 3466
			titleY - 1, -- 3466
			useXlFinal and 10 or 8, -- 3466
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 3466
			0.92, -- 3466
			4 -- 3466
		) -- 3466
		texts:put( -- 3467
			bucket, -- 3467
			rightPart, -- 3467
			marginX + lw + dotGap * 2, -- 3467
			titleY, -- 3467
			toColor(PALETTE.textBright), -- 3467
			0, -- 3467
			0.5, -- 3467
			"Left", -- 3467
			useXlFinal and 1.8 or 1.4, -- 3467
			1, -- 3467
			0.1 -- 3467
		) -- 3467
	else -- 3467
		local useXl = visualTextWidth(activeTitleZh, 44) <= w - marginX * 2 -- 3469
		texts:put( -- 3470
			useXl and "xl" or "lg", -- 3470
			activeTitleZh, -- 3470
			marginX, -- 3470
			titleY, -- 3470
			toColor(PALETTE.textBright), -- 3470
			0, -- 3470
			0.5, -- 3470
			"Left", -- 3470
			1.8, -- 3470
			1, -- 3470
			0.1 -- 3470
		) -- 3470
	end -- 3470
	texts:put( -- 3472
		"xs", -- 3472
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 3472
		marginX, -- 3472
		layout.infoVolY, -- 3472
		toColor(trackAccent), -- 3472
		0, -- 3472
		0.5, -- 3472
		"Left", -- 3472
		1.6, -- 3472
		0.95, -- 3472
		0.08 -- 3472
	) -- 3472
	local displayWhisper = museumHidden and (bothCleared and "双结局已成，序章旧井微光已现，亦可由此入关。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 3474
	texts:put( -- 3477
		"sm", -- 3477
		fitVisualText(displayWhisper, w - marginX * 2, 18), -- 3477
		marginX, -- 3477
		layout.infoWhisperY, -- 3477
		toColor(PALETTE.textMid), -- 3477
		0, -- 3477
		0.5, -- 3477
		"Left", -- 3477
		0.6, -- 3477
		0.95, -- 3477
		0.08 -- 3477
	) -- 3477
	local ruleText = activeEntry.ruleHint or "" -- 3479
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 3480
	if activeEntry.isMuseum then -- 3480
		if self.archiveMuseumSeen then -- 3480
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 3489
			ruleCol = PALETTE.emerald -- 3490
		elseif bothCleared then -- 3490
			ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。" -- 3492
			ruleCol = PALETTE.amber -- 3493
		else -- 3493
			ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。" -- 3495
			ruleCol = PALETTE.amberDim -- 3496
		end -- 3496
	end -- 3496
	if ruleText ~= "" then -- 3496
		texts:put( -- 3500
			"xs", -- 3500
			fitVisualText(ruleText, w - marginX * 2, 15), -- 3500
			marginX, -- 3500
			layout.infoRuleY, -- 3500
			toColor(ruleCol), -- 3500
			0, -- 3500
			0.5, -- 3500
			"Left", -- 3500
			0.4, -- 3500
			0.94, -- 3500
			0.08 -- 3500
		) -- 3500
	end -- 3500
	local rowH = layout.rowH -- 3504
	local rowsTop = layout.rowY[1] + rowH * 0.5 -- 3505
	local rowsBottom = layout.rowY[9] - rowH * 0.5 -- 3506
	drawSilkVeil( -- 3507
		uiDraw, -- 3507
		uiArt, -- 3507
		"chap_list_veil_p", -- 3507
		cx, -- 3507
		(rowsTop + rowsBottom) * 0.5, -- 3507
		w - marginX * 0.6, -- 3507
		rowsTop - rowsBottom + 10, -- 3507
		PALETTE.inkWash, -- 3507
		0.62, -- 3507
		-2 -- 3507
	) -- 3507
	drawHairline( -- 3508
		uiInkDraw, -- 3508
		uiArt, -- 3508
		"chap_list_top_p", -- 3508
		cx, -- 3508
		rowsTop + 2, -- 3508
		w - marginX * 1.2, -- 3508
		PALETTE.silkDim, -- 3508
		0.3, -- 3508
		false, -- 3508
		1 -- 3508
	) -- 3508
	drawHairline( -- 3509
		uiInkDraw, -- 3509
		uiArt, -- 3509
		"chap_list_bot_p", -- 3509
		cx, -- 3509
		rowsBottom - 2, -- 3509
		w - marginX * 1.2, -- 3509
		PALETTE.silkDim, -- 3509
		0.3, -- 3509
		false, -- 3509
		1 -- 3509
	) -- 3509
	local halfW = layout.halfW -- 3511
	local function nodeXOf(idx) -- 3512
		local entry = CHAPTERS[idx + 1] -- 3513
		local col = entry.col -- 3514
		if entry.track == "child" then -- 3514
			return marginX + halfW + 16 + col * 6 -- 3516
		end -- 3516
		return marginX + 16 + col * 6 -- 3518
	end -- 3512
	local li = 0 -- 3521
	do -- 3521
		li = 0 -- 3522
		while li < 3 do -- 3522
			uiInkDraw:drawSegment( -- 3523
				Vec2( -- 3524
					nodeXOf(li), -- 3524
					layout.rowY[li + 1] - 4 -- 3524
				), -- 3524
				Vec2( -- 3525
					nodeXOf(li + 1), -- 3525
					layout.rowY[li + 1 + 1] + 4 -- 3525
				), -- 3525
				1, -- 3526
				toColor(PALETTE.silkLine, 150) -- 3527
			) -- 3527
			li = li + 1 -- 3522
		end -- 3522
	end -- 3522
	uiInkDraw:drawSegment( -- 3530
		Vec2( -- 3530
			nodeXOf(3), -- 3530
			layout.rowY[4] - 4 -- 3530
		), -- 3530
		Vec2( -- 3530
			nodeXOf(4), -- 3530
			layout.rowY[5] + 6 -- 3530
		), -- 3530
		1, -- 3530
		toColor(PALETTE.rouge, 165) -- 3530
	) -- 3530
	uiInkDraw:drawSegment( -- 3531
		Vec2( -- 3531
			nodeXOf(3), -- 3531
			layout.rowY[4] - 4 -- 3531
		), -- 3531
		Vec2( -- 3531
			nodeXOf(8), -- 3531
			layout.rowY[5] + 6 -- 3531
		), -- 3531
		1, -- 3531
		toColor(PALETTE.rouge, 165) -- 3531
	) -- 3531
	do -- 3531
		li = 4 -- 3532
		while li < 7 do -- 3532
			uiInkDraw:drawSegment( -- 3533
				Vec2( -- 3533
					nodeXOf(li), -- 3533
					layout.rowY[li + 1] - 4 -- 3533
				), -- 3533
				Vec2( -- 3533
					nodeXOf(li + 1), -- 3533
					layout.rowY[li + 1 + 1] + 4 -- 3533
				), -- 3533
				1, -- 3533
				toColor(PALETTE.cyan, 155) -- 3533
			) -- 3533
			li = li + 1 -- 3532
		end -- 3532
	end -- 3532
	do -- 3532
		li = 8 -- 3535
		while li < 11 do -- 3535
			uiInkDraw:drawSegment( -- 3536
				Vec2( -- 3536
					nodeXOf(li), -- 3536
					layout.rowY[li - 4 + 1] - 4 -- 3536
				), -- 3536
				Vec2( -- 3536
					nodeXOf(li + 1), -- 3536
					layout.rowY[li - 3 + 1] + 4 -- 3536
				), -- 3536
				1, -- 3536
				toColor(PALETTE.amber, 155) -- 3536
			) -- 3536
			li = li + 1 -- 3535
		end -- 3535
	end -- 3535
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 185 or (bothCleared and 160 or 105)) -- 3538
	drawDashedSegment( -- 3542
		uiInkDraw, -- 3542
		nodeXOf(7), -- 3542
		layout.rowY[8] - 6, -- 3542
		nodeXOf(12), -- 3542
		layout.rowY[9] + 6, -- 3542
		0.9, -- 3542
		museumLineCol, -- 3542
		5, -- 3542
		4 -- 3542
	) -- 3542
	drawDashedSegment( -- 3543
		uiInkDraw, -- 3543
		nodeXOf(11), -- 3543
		layout.rowY[8] - 6, -- 3543
		nodeXOf(12), -- 3543
		layout.rowY[9] + 6, -- 3543
		0.9, -- 3543
		museumLineCol, -- 3543
		5, -- 3543
		4 -- 3543
	) -- 3543
	do -- 3543
		li = 0 -- 3545
		while li < #CHAPTERS do -- 3545
			local entry = CHAPTERS[li + 1] -- 3546
			local rowIdx = (entry.track == "soldier" or entry.track == "child") and 4 + math.min( -- 3547
				3, -- 3548
				math.floor(entry.col / 2) -- 3548
			) or (entry.track == "extra" and 8 or math.min( -- 3548
				3, -- 3549
				math.floor(entry.col / 2) -- 3549
			)) -- 3549
			local rowCy = layout.rowY[rowIdx + 1] -- 3550
			local nx = nodeXOf(li) -- 3551
			local active = self.chapterSelected == li -- 3552
			local cleared = self:isEntryCleared(entry) -- 3553
			local isSess = self:isSessionChapter(entry) -- 3554
			local rt = themeOf(entry.room.key) -- 3555
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 3556
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 3557
			local rowBoxX = entry.track == "child" and marginX + halfW or marginX -- 3566
			local rowBoxW = (entry.track == "soldier" or entry.track == "child") and halfW or w - marginX * 2 -- 3567
			if active then -- 3567
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 3569
				drawSilkRibbon( -- 3570
					uiDraw, -- 3570
					uiArt, -- 3570
					"chap_row_rib_p_" .. tostring(li), -- 3570
					rowBoxX + rowBoxW * 0.5, -- 3570
					rowCy, -- 3570
					rowBoxW - 6, -- 3570
					rowH - 4, -- 3570
					PALETTE.rougeSoft, -- 3570
					0.36 * breathe, -- 3570
					0 -- 3570
				) -- 3570
				fillRadialGlow( -- 3571
					uiGlow, -- 3571
					nx, -- 3571
					rowCy, -- 3571
					20, -- 3571
					16, -- 3571
					toColor(PALETTE.rouge, 34 * breathe), -- 3571
					Color(182, 58, 56, 0), -- 3571
					10 -- 3571
				) -- 3571
			end -- 3571
			if entry.isHub or entry.isMuseum then -- 3571
				drawDiamond( -- 3574
					uiInkDraw, -- 3574
					nx, -- 3574
					rowCy, -- 3574
					active and 7.5 or 6, -- 3574
					toColor(baseCol, active and 245 or 205), -- 3574
					1.1, -- 3574
					toColor(active and PALETTE.textBright or baseCol, 220) -- 3574
				) -- 3574
			elseif active then -- 3574
				drawBlossomDot( -- 3576
					uiInkDraw, -- 3576
					uiArt, -- 3576
					"chap_row_dot_p_" .. tostring(li), -- 3576
					nx, -- 3576
					rowCy, -- 3576
					15, -- 3576
					PALETTE.rouge, -- 3576
					0.98, -- 3576
					4 -- 3576
				) -- 3576
			else -- 3576
				drawBlossomDot( -- 3578
					uiInkDraw, -- 3578
					uiArt, -- 3578
					"chap_row_dot_p_" .. tostring(li), -- 3578
					nx, -- 3578
					rowCy, -- 3578
					9, -- 3578
					baseCol, -- 3578
					isSess and 0.94 or 0.74, -- 3578
					4 -- 3578
				) -- 3578
			end -- 3578
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 3580
			texts:put( -- 3585
				active and "md" or "sm", -- 3586
				entryShortName, -- 3587
				nx + 18, -- 3588
				rowCy, -- 3589
				toColor(labelCol), -- 3590
				0, -- 3591
				0.5, -- 3592
				"Left", -- 3593
				0.8, -- 3594
				active and 1 or 0.88, -- 3595
				0.08 -- 3596
			) -- 3596
			local stLabel = "" -- 3599
			local stCol = PALETTE.textDim -- 3600
			if isSess then -- 3600
				stLabel = "当前" -- 3602
				stCol = PALETTE.cyanCore -- 3603
			elseif entry.isMuseum and not self.archiveMuseumSeen then -- 3603
				stLabel = bothCleared and "可启" or "隐藏" -- 3605
				stCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 3606
			elseif cleared then -- 3606
				stLabel = "已通" -- 3608
				stCol = entry.track == "soldier" and PALETTE.cyan or PALETTE.amber -- 3609
			end -- 3609
			if stLabel ~= "" then -- 3609
				texts:put( -- 3612
					"xs", -- 3612
					stLabel, -- 3612
					rowBoxX + rowBoxW - 12, -- 3612
					rowCy, -- 3612
					toColor(stCol), -- 3612
					1, -- 3612
					0.5, -- 3612
					"Right", -- 3612
					0.4, -- 3612
					0.9, -- 3612
					0.06 -- 3612
				) -- 3612
			end -- 3612
			li = li + 1 -- 3545
		end -- 3545
	end -- 3545
	local baseY = fr.bottomY + 6 -- 3617
	local actionTop = baseY + layout.actionH -- 3618
	drawHairline( -- 3619
		uiInkDraw, -- 3619
		uiArt, -- 3619
		"chap_action_line_p", -- 3619
		cx, -- 3619
		actionTop, -- 3619
		w - marginX * 1.2, -- 3619
		PALETTE.silkDim, -- 3619
		0.32, -- 3619
		false, -- 3619
		1 -- 3619
	) -- 3619
	local isGateHub = activeEntry.isHub == true -- 3620
	local goH = 44 -- 3621
	local backAreaW = 116 -- 3622
	local goW = w - marginX * 2 - backAreaW - 10 -- 3623
	local goY = baseY + 10 -- 3624
	local goBox = Rect(marginX, goY, goW, goH) -- 3625
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 3626
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 3627
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 3628
	local goLabel = museumHidden and "进入隐藏关" or (activeEntry.isMuseum and "重温西厅" or "入此卷章") -- 3629
	local goRibCol = museumHidden and (goHover and PALETTE.amber or PALETTE.amberDim) or (goHover and PALETTE.rouge or PALETTE.rougeSoft) -- 3630
	drawSilkRibbon( -- 3633
		uiDraw, -- 3633
		uiArt, -- 3633
		"chap_go_rib_p", -- 3633
		marginX + goW * 0.5, -- 3633
		goY + goH * 0.5, -- 3633
		goW - 6, -- 3633
		goH - 4, -- 3633
		goRibCol, -- 3633
		(goHover and 0.66 or 0.44) * breathe, -- 3633
		0 -- 3633
	) -- 3633
	drawBlossomDot( -- 3634
		uiInkDraw, -- 3634
		uiArt, -- 3634
		"chap_go_dot_p", -- 3634
		marginX + 16, -- 3634
		goY + goH * 0.5, -- 3634
		13, -- 3634
		museumHidden and PALETTE.amber or PALETTE.rouge, -- 3634
		0.96, -- 3634
		4 -- 3634
	) -- 3634
	texts:put( -- 3635
		"md", -- 3635
		goLabel, -- 3635
		marginX + 34, -- 3635
		goY + goH * 0.5, -- 3635
		toColor(PALETTE.textBright), -- 3635
		0, -- 3635
		0.5, -- 3635
		"Left", -- 3635
		3, -- 3635
		1, -- 3635
		0.1 -- 3635
	) -- 3635
	texts:put( -- 3636
		"xs", -- 3636
		chapConfirmTag, -- 3636
		marginX + 34 + visualTextWidth(goLabel, 21) + 14, -- 3636
		goY + goH * 0.5, -- 3636
		toColor(PALETTE.textDim), -- 3636
		0, -- 3636
		0.5, -- 3636
		"Left", -- 3636
		1, -- 3636
		0.82, -- 3636
		0.08 -- 3636
	) -- 3636
	local backKeyW = frame.mode == "touch" and 54 or 46 -- 3638
	local backKeyX = w - marginX - backAreaW -- 3639
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 3640
	local backY = goY + 10 -- 3641
	local backBox = Rect(backKeyX - 6, goY - 4, backAreaW, goH + 8) -- 3642
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 3643
	drawSilkKeycap( -- 3644
		uiInkDraw, -- 3644
		texts, -- 3644
		backKeyX, -- 3644
		backY, -- 3644
		backKeyW, -- 3644
		24, -- 3644
		chapBackTag, -- 3644
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 3644
		0.92, -- 3644
		backHover -- 3644
	) -- 3644
	texts:put( -- 3645
		"xs", -- 3645
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 3645
		backKeyX + backKeyW + 8, -- 3645
		backY + 12, -- 3645
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 3645
		0, -- 3645
		0.5, -- 3645
		"Left", -- 3645
		0.8, -- 3645
		0.88, -- 3645
		0.08 -- 3645
	) -- 3645
	local presetClicked = false -- 3647
	if isGateHub then -- 3647
		local presetY = goY + goH + 10 -- 3649
		local presetH = 30 -- 3650
		local pillGap = 10 -- 3651
		local lblW = 64 -- 3652
		local pillW = math.max( -- 3653
			120, -- 3653
			math.floor((w - marginX * 2 - lblW - pillGap - 6) / 2) -- 3653
		) -- 3653
		local pill0X = marginX + lblW + 6 -- 3654
		local pill1X = pill0X + pillW + pillGap -- 3655
		local pillBoxes = { -- 3656
			Rect(pill0X, presetY, pillW, presetH), -- 3656
			Rect(pill1X, presetY, pillW, presetH) -- 3656
		} -- 3656
		texts:put( -- 3657
			"xs", -- 3657
			"起手血量", -- 3657
			marginX, -- 3657
			presetY + presetH * 0.5, -- 3657
			toColor(PALETTE.textMid), -- 3657
			0, -- 3657
			0.5, -- 3657
			"Left", -- 3657
			0.6, -- 3657
			0.9, -- 3657
			0.08 -- 3657
		) -- 3657
		if frame.prevTab or frame.nextTab then -- 3657
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 3659
			self:emitSound("toggle") -- 3660
		end -- 3660
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 3662
		if hitPreset >= 0 then -- 3662
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 3664
			if self.gatePreviewPreset ~= nextPreset then -- 3664
				self.gatePreviewPreset = nextPreset -- 3666
				self:emitSound("toggle") -- 3667
			end -- 3667
			presetClicked = true -- 3669
		end -- 3669
		local function drawPill(box, label, selected, col) -- 3671
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 3672
			uiInkDraw:drawRect( -- 3673
				box, -- 3674
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 3675
				selected and 1.3 or 0.8, -- 3676
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 3677
			) -- 3677
			texts:put( -- 3679
				"xs", -- 3679
				label, -- 3679
				box.x + box.width * 0.5, -- 3679
				box.y + box.height * 0.5, -- 3679
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 3679
				0.5, -- 3679
				0.5, -- 3679
				"Center", -- 3679
				0.4, -- 3679
				selected and 1 or 0.8, -- 3679
				0.08 -- 3679
			) -- 3679
		end -- 3671
		drawPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan) -- 3681
		drawPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber) -- 3682
	else -- 3682
		local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 3684
		texts:put( -- 3687
			"xs", -- 3687
			previewHint, -- 3687
			marginX, -- 3687
			goY + goH + 18, -- 3687
			toColor(PALETTE.textDim), -- 3687
			0, -- 3687
			0.5, -- 3687
			"Left", -- 3687
			0.6, -- 3687
			0.78, -- 3687
			0.08 -- 3687
		) -- 3687
	end -- 3687
	if frame.click and backHover then -- 3687
		self:emitSound("back") -- 3691
		return back -- 3692
	end -- 3692
	local ____temp_17 -- 3694
	if frame.mode == "touch" then -- 3694
		____temp_17 = hitStation >= 0 and hitStation == prevSelected -- 3695
	else -- 3695
		____temp_17 = hitStation >= 0 -- 3696
	end -- 3696
	local stationConfirmed = ____temp_17 -- 3694
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 3694
		if museumHidden then -- 3694
			self.chapterMuseumConfirm = true -- 3699
			self.chapterMuseumConfirmSel = 1 -- 3700
			self:emitSound("confirm") -- 3701
			self:resetInput() -- 3702
			return {type = "none"} -- 3703
		end -- 3703
		self:emitSound("start") -- 3705
		return { -- 3706
			type = "jump", -- 3707
			roomIndex = activeEntry.roomIndex, -- 3708
			zoneIdx = activeEntry.zoneIdx, -- 3709
			route = activeEntry.route, -- 3710
			gatePreset = isGateHub and self.gatePreviewPreset or nil -- 3711
		} -- 3711
	end -- 3711
	return {type = "none"} -- 3714
end -- 3250
function MenuRenderer.prototype.drawControls(self, dt, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, backLabel, canLaunchStage, allowReloadCheatSheet) -- 3718
	if backLabel == nil then -- 3718
		backLabel = "返回标题" -- 3728
	end -- 3728
	if canLaunchStage == nil then -- 3728
		canLaunchStage = true -- 3729
	end -- 3729
	if allowReloadCheatSheet == nil then -- 3729
		allowReloadCheatSheet = false -- 3730
	end -- 3730
	self.tutorialBook.modeTab = self.controlsTab -- 3732
	self.tutorialBook.modeTabManual = self.controlsTabManual -- 3733
	local res = self.tutorialBook:updateAndDraw( -- 3734
		{ -- 3735
			dt = dt, -- 3736
			left = frame.keys.left, -- 3737
			right = frame.keys.right, -- 3738
			up = frame.keys.up, -- 3739
			down = frame.keys.down, -- 3740
			confirm = frame.keys.confirm, -- 3741
			back = frame.back, -- 3742
			prevTab = frame.prevTab, -- 3743
			nextTab = frame.nextTab, -- 3744
			click = frame.click, -- 3745
			rightClick = frame.rightClick, -- 3746
			inside = frame.inside, -- 3747
			pointer = frame.pointer, -- 3748
			wheelY = frame.wheelY, -- 3749
			swipeLeft = frame.swipeLeft, -- 3750
			swipeRight = frame.swipeRight, -- 3751
			mode = frame.mode, -- 3752
			layout = frame.layout, -- 3753
			safe = frame.safe, -- 3754
			allowReloadCheatSheet = allowReloadCheatSheet -- 3755
		}, -- 3755
		uiDraw, -- 3757
		uiInkDraw, -- 3758
		uiArt, -- 3759
		uiGlow, -- 3760
		texts, -- 3761
		w, -- 3762
		h, -- 3763
		canLaunchStage, -- 3764
		backLabel, -- 3765
		function(kind) return self:emitSound(kind) end -- 3766
	) -- 3766
	self.controlsTab = self.tutorialBook.modeTab -- 3768
	self.controlsTabManual = self.tutorialBook.modeTabManual -- 3769
	if res == "back" then -- 3769
		return {type = "backTitle"} -- 3771
	end -- 3771
	if res == "startTutorial" then -- 3771
		return {type = "startTutorial"} -- 3774
	end -- 3774
	return {type = "none"} -- 3776
end -- 3718
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, allowClearAll) -- 3780
	if allowClearAll == nil then -- 3780
		allowClearAll = false -- 3790
	end -- 3790
	if self.settingsClearConfirm then -- 3790
		return self:drawSettingsClearConfirm( -- 3793
			frame, -- 3793
			uiDraw, -- 3793
			uiInkDraw, -- 3793
			uiArt, -- 3793
			texts, -- 3793
			w, -- 3793
			h -- 3793
		) -- 3793
	end -- 3793
	if frame.back then -- 3793
		self:emitSound("back") -- 3796
		return true -- 3797
	end -- 3797
	local target = getActiveTarget() -- 3800
	local rows = __TS__ArraySlice(target:settingsRows()) -- 3801
	if allowClearAll then -- 3801
		local backIdx = __TS__ArrayFindIndex( -- 3804
			rows, -- 3804
			function(____, r) return r.id == "back" end -- 3804
		) -- 3804
		local clearRow = {id = "clearSaves", title = "清除全部存档"} -- 3805
		if backIdx >= 0 then -- 3805
			__TS__ArraySplice(rows, backIdx, 0, clearRow) -- 3807
		else -- 3807
			rows[#rows + 1] = clearRow -- 3809
		end -- 3809
	end -- 3809
	local function isActionRow(id) -- 3812
		return id == "back" or id == "clearSaves" -- 3812
	end -- 3812
	local s = input.settings -- 3813
	if self.settingsSelected >= #rows then -- 3813
		self.settingsSelected = 0 -- 3815
	end -- 3815
	uiDraw:drawRect( -- 3818
		Rect(0, 0, w, h), -- 3818
		Color(10, 12, 19, 206) -- 3818
	) -- 3818
	local portrait = isPortraitCanvas(w, h) -- 3820
	local pfr = computePortraitFrame(w, h, frame.safe) -- 3821
	local marginX = portrait and pfr.marginX or math.max( -- 3822
		96, -- 3822
		56 + math.max(frame.safe.left, frame.safe.right) -- 3822
	) -- 3822
	local topHeadY = portrait and pfr.topY or h - 52 - frame.safe.top * 0.35 -- 3823
	local topLineY = topHeadY - (portrait and 52 or 28) -- 3824
	texts:put( -- 3825
		portrait and "lg" or "banner", -- 3825
		target:settingsHeaderTitle(), -- 3825
		marginX, -- 3825
		topHeadY, -- 3825
		toColor(PALETTE.textBright), -- 3825
		0, -- 3825
		0.5, -- 3825
		"Left", -- 3825
		4, -- 3825
		0.96, -- 3825
		0.1 -- 3825
	) -- 3825
	local curSummary = target:settingsHeaderSummary(input.inputMode, s) -- 3826
	if portrait then -- 3826
		texts:put( -- 3828
			"xs", -- 3828
			fitVisualText(curSummary, w - marginX * 2, 15), -- 3828
			marginX, -- 3828
			topHeadY - 30, -- 3828
			toColor(PALETTE.amberCore), -- 3828
			0, -- 3828
			0.5, -- 3828
			"Left", -- 3828
			1.2, -- 3828
			0.88, -- 3828
			0.08 -- 3828
		) -- 3828
	else -- 3828
		texts:put( -- 3830
			"xs", -- 3830
			curSummary, -- 3830
			marginX + 224, -- 3830
			topHeadY - 4, -- 3830
			toColor(PALETTE.amberCore), -- 3830
			0, -- 3830
			0.5, -- 3830
			"Left", -- 3830
			1.4, -- 3830
			0.88, -- 3830
			0.08 -- 3830
		) -- 3830
	end -- 3830
	drawHairline( -- 3832
		uiInkDraw, -- 3832
		uiArt, -- 3832
		"set_top_line", -- 3832
		w * 0.5, -- 3832
		topLineY, -- 3832
		w - marginX * 2, -- 3832
		PALETTE.silkDim, -- 3832
		0.6, -- 3832
		true, -- 3832
		2 -- 3832
	) -- 3832
	local panelW = portrait and w - marginX * 2 or math.min(760, w - marginX * 2) -- 3834
	local panelX = (w - panelW) * 0.5 -- 3835
	local touchRows = frame.mode == "touch" -- 3836
	local baseRowH = portrait and 46 or (touchRows and 38 or 34) -- 3837
	local defaultStep = portrait and 56 or (#rows <= 6 and 48 or (touchRows and 41 or 39)) -- 3838
	local topListY = topLineY - (portrait and 14 or 12) -- 3840
	local footerClearY = portrait and pfr.bottomY + 34 or 42 + frame.safe.bottom * 0.45 + 22 -- 3841
	local availListH = math.max(140, topListY - footerClearY) -- 3844
	local rowStep = #rows > 0 and math.min( -- 3845
		defaultStep, -- 3846
		math.floor(availListH / #rows) -- 3846
	) or defaultStep -- 3846
	local rowH = math.min( -- 3848
		baseRowH, -- 3848
		math.max(portrait and 32 or 25, rowStep - (portrait and 6 or 4)) -- 3848
	) -- 3848
	local listSlack = portrait and math.max(0, availListH - rowStep * #rows) or 0 -- 3849
	local firstY = topListY - rowH - math.floor(listSlack * 0.12) -- 3850
	local boxes = {} -- 3852
	local i = 0 -- 3853
	do -- 3853
		i = 0 -- 3854
		while i < #rows do -- 3854
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 3855
			i = i + 1 -- 3854
		end -- 3854
	end -- 3854
	local decMinX = portrait and panelX + panelW - 118 or panelX + panelW - (touchRows and 286 or 210) -- 3858
	local incMinX = portrait and panelX + panelW - 62 or panelX + panelW - (touchRows and 145 or 96) -- 3861
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 3864
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and not isActionRow(rows[hoverRow + 1].id) -- 3865
	local prevSetSel = self.settingsSelected -- 3866
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 3867
	if self.settingsSelected ~= prevSetSel then -- 3867
		self:emitSound("hover") -- 3869
	end -- 3869
	local function applyDelta(rowId, delta) -- 3872
		if rowId == "clearSaves" then -- 3872
			self.settingsClearConfirm = true -- 3874
			self.settingsClearSel = 1 -- 3875
			self:emitSound("confirm") -- 3876
			self:resetInput() -- 3877
			return false -- 3878
		end -- 3878
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 3880
		if res == "back" then -- 3880
			self:emitSound("back") -- 3882
			return true -- 3883
		end -- 3883
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 3883
			self:onAudioSettingsChanged(input) -- 3886
		end -- 3886
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 3886
			self:onAssistSettingsChanged(input) -- 3889
		end -- 3889
		if res == "control" and self.onControlSettingsChanged ~= nil then -- 3889
			self:onControlSettingsChanged(input, rowId) -- 3892
		end -- 3892
		if res == "viewport" and self.onViewportSettingsChanged ~= nil then -- 3892
			self:onViewportSettingsChanged(input) -- 3895
		end -- 3895
		if res == "display" then -- 3895
			if self.onToggleFullscreen ~= nil then -- 3895
				self:onToggleFullscreen() -- 3899
			elseif canToggleFullscreen() then -- 3899
				do -- 3899
					pcall(function() -- 3899
						App.fullScreen = not App.fullScreen -- 3902
					end) -- 3902
				end -- 3902
			end -- 3902
		end -- 3902
		if res ~= "none" then -- 3902
			self:emitSound("toggle") -- 3909
		end -- 3909
		return false -- 3911
	end -- 3872
	do -- 3872
		i = 0 -- 3914
		while i < #rows do -- 3914
			local row = rows[i + 1] -- 3915
			local box = boxes[i + 1] -- 3916
			local cy = box.y + box.height * 0.5 -- 3917
			local active = self.settingsSelected == i -- 3918
			local valBucket = portrait and "sm" or "sm" -- 3920
			local signBucket = portrait and "xs" or "sm" -- 3921
			if active then -- 3921
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 3924
				drawSilkRibbon( -- 3925
					uiDraw, -- 3925
					uiArt, -- 3925
					"set_rib_" .. tostring(i), -- 3925
					panelX + panelW * 0.5, -- 3925
					cy, -- 3925
					panelW + 24, -- 3925
					rowH, -- 3925
					PALETTE.rougeSoft, -- 3925
					0.48 * breathe, -- 3925
					0 -- 3925
				) -- 3925
				drawHairline( -- 3926
					uiInkDraw, -- 3926
					uiArt, -- 3926
					"set_line_" .. tostring(i), -- 3926
					panelX + panelW * 0.5, -- 3926
					box.y + 3, -- 3926
					panelW - 24, -- 3926
					PALETTE.silkLine, -- 3926
					0.42 * breathe, -- 3926
					false, -- 3926
					2 -- 3926
				) -- 3926
				drawBlossomDot( -- 3927
					uiInkDraw, -- 3927
					uiArt, -- 3927
					"set_dot_" .. tostring(i), -- 3927
					panelX + 18, -- 3927
					cy, -- 3927
					14, -- 3927
					PALETTE.rouge, -- 3927
					0.96, -- 3927
					4 -- 3927
				) -- 3927
				fillRadialGlow( -- 3928
					uiGlow, -- 3928
					panelX + 18, -- 3928
					cy, -- 3928
					20, -- 3928
					14, -- 3928
					toColor(PALETTE.rouge, 24 * breathe), -- 3928
					Color(182, 58, 56, 0), -- 3928
					10 -- 3928
				) -- 3928
			else -- 3928
				drawBlossomDot( -- 3930
					uiInkDraw, -- 3930
					uiArt, -- 3930
					"set_dot_" .. tostring(i), -- 3930
					panelX + 18, -- 3930
					cy, -- 3930
					7, -- 3930
					PALETTE.silkDim, -- 3930
					0.42, -- 3930
					3 -- 3930
				) -- 3930
			end -- 3930
			local titleMaxW = portrait and panelW - 268 or panelW -- 3933
			local rowTitle = portrait and row.id == "aspectMode" and row.title .. "（横屏）" or row.title -- 3934
			texts:put( -- 3935
				"sm", -- 3936
				portrait and fitVisualText(rowTitle, titleMaxW, 18) or rowTitle, -- 3937
				panelX + (portrait and 22 or 42), -- 3938
				cy, -- 3939
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 3940
				0, -- 3941
				0.5, -- 3942
				"Left", -- 3943
				active and 2.4 or 1.6, -- 3944
				active and 1 or 0.88, -- 3945
				0.08 -- 3946
			) -- 3946
			if row.id == "clearSaves" then -- 3946
				local btnCol = (active or hoverRow == i) and PALETTE.rouge or PALETTE.textDim -- 3951
				texts:put( -- 3952
					valBucket, -- 3952
					"清除", -- 3952
					panelX + panelW - (portrait and 16 or 24), -- 3952
					cy, -- 3952
					toColor(btnCol), -- 3952
					1, -- 3952
					0.5, -- 3952
					"Right", -- 3952
					1, -- 3952
					active and 1 or 0.86, -- 3952
					0.08 -- 3952
				) -- 3952
			else -- 3952
				local rawVal = target:settingsValueText(row.id, s, input.inputMode) -- 3954
				local val = rawVal -- 3956
				if val ~= "" then -- 3956
					local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 3958
					local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 3959
					local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 3960
					if frame.mode == "touch" then -- 3960
						local decRect = portrait and Rect(decMinX - 6, box.y + 2, 48, box.height - 4) or Rect(decMinX, box.y + 2, 46, box.height - 4) -- 3962
						local incRect = portrait and Rect(incMinX - 4, box.y + 2, 48, box.height - 4) or Rect(panelX + panelW - 50, box.y + 2, 46, box.height - 4) -- 3965
						uiInkDraw:drawRect( -- 3968
							decRect, -- 3968
							hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 3968
							0.9, -- 3968
							toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 3968
						) -- 3968
						uiInkDraw:drawRect( -- 3969
							incRect, -- 3969
							hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 3969
							0.9, -- 3969
							toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 3969
						) -- 3969
						texts:put( -- 3970
							signBucket, -- 3970
							"-", -- 3970
							decRect.x + decRect.width * 0.5, -- 3970
							cy, -- 3970
							toColor(PALETTE.textBright), -- 3970
							0.5, -- 3970
							0.5, -- 3970
							"Center", -- 3970
							0.4, -- 3970
							0.95, -- 3970
							0.06 -- 3970
						) -- 3970
						texts:put( -- 3971
							signBucket, -- 3971
							"+", -- 3971
							incRect.x + incRect.width * 0.5, -- 3971
							cy, -- 3971
							toColor(PALETTE.textBright), -- 3971
							0.5, -- 3971
							0.5, -- 3971
							"Center", -- 3971
							0.4, -- 3971
							0.95, -- 3971
							0.06 -- 3971
						) -- 3971
						local valCenterX = portrait and decRect.x - 62 or (decRect.x + decRect.width + incRect.x) * 0.5 -- 3972
						local valStr = portrait and fitVisualText(val, 124, 18) or val -- 3973
						texts:put( -- 3974
							valBucket, -- 3974
							valStr, -- 3974
							valCenterX, -- 3974
							cy, -- 3974
							toColor(valCol), -- 3974
							0.5, -- 3974
							0.5, -- 3974
							"Center", -- 3974
							0.8, -- 3974
							active and 1 or 0.88, -- 3974
							0.08 -- 3974
						) -- 3974
					else -- 3974
						if hoverDec then -- 3974
							uiInkDraw:drawRect( -- 3977
								Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 3977
								toColor(PALETTE.rougeSoft, 90), -- 3977
								0.8, -- 3977
								toColor(PALETTE.amberCore, 165) -- 3977
							) -- 3977
						elseif hoverInc then -- 3977
							uiInkDraw:drawRect( -- 3979
								Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 3979
								toColor(PALETTE.rougeSoft, 90), -- 3979
								0.8, -- 3979
								toColor(PALETTE.amberCore, 165) -- 3979
							) -- 3979
						end -- 3979
						local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 3981
						texts:put( -- 3982
							valBucket, -- 3982
							decorated, -- 3982
							panelX + panelW - (portrait and 16 or 24), -- 3982
							cy, -- 3982
							toColor(valCol), -- 3982
							1, -- 3982
							0.5, -- 3982
							"Right", -- 3982
							1, -- 3982
							active and 1 or 0.86, -- 3982
							0.08 -- 3982
						) -- 3982
					end -- 3982
				end -- 3982
			end -- 3982
			i = i + 1 -- 3914
		end -- 3914
	end -- 3914
	local backY = portrait and pfr.bottomY + 10 or 40 + frame.safe.bottom * 0.45 -- 3988
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 3989
	texts:put( -- 3990
		"xs", -- 3990
		portrait and fitVisualText(hint, w - marginX * 2, 15) or hint, -- 3990
		w * 0.5, -- 3990
		portrait and backY + 8 or backY + 14, -- 3990
		toColor(PALETTE.textDim), -- 3990
		0.5, -- 3990
		0.5, -- 3990
		"Center", -- 3990
		1.2, -- 3990
		0.84, -- 3990
		0.08 -- 3990
	) -- 3990
	local clampStepRowIds = { -- 3993
		"masterVol", -- 3993
		"bgmVol", -- 3993
		"sfxVol", -- 3993
		"voiceVol", -- 3993
		"deadzone", -- 3993
		"touchOpacity", -- 3993
		"touchScale" -- 3993
	} -- 3993
	local function isClampStepRow(id) -- 3994
		return __TS__ArrayIndexOf(clampStepRowIds, id) >= 0 -- 3994
	end -- 3994
	if frame.rightClick then -- 3994
		if hoverRow >= 0 and not isActionRow(rows[hoverRow + 1].id) then -- 3994
			self.settingsSelected = hoverRow -- 3998
			applyDelta(rows[hoverRow + 1].id, -1) -- 3999
			self:resetInput() -- 4000
			return false -- 4001
		end -- 4001
		self:emitSound("back") -- 4003
		return true -- 4004
	end -- 4004
	if wheelOnValueRow then -- 4004
		self.settingsSelected = hoverRow -- 4007
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 4008
		self:resetInput() -- 4009
		return false -- 4010
	end -- 4010
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 4013
	if hit >= 0 then -- 4013
		self.settingsSelected = hit -- 4015
		local rowId = rows[hit + 1].id -- 4016
		local clickDelta = isActionRow(rowId) and 0 or (isClampStepRow(rowId) and 1 or 2) -- 4017
		if not isActionRow(rowId) then -- 4017
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 4017
				clickDelta = -1 -- 4020
			elseif frame.pointer.x >= incMinX then -- 4020
				clickDelta = 1 -- 4022
			end -- 4022
		end -- 4022
		if applyDelta(rowId, clickDelta) then -- 4022
			return true -- 4026
		end -- 4026
		self:resetInput() -- 4028
		return false -- 4029
	end -- 4029
	if frame.keys.left or frame.prevTab then -- 4029
		local id = rows[self.settingsSelected + 1].id -- 4032
		if not isActionRow(id) then -- 4032
			applyDelta(id, -1) -- 4034
			self:resetInput() -- 4035
		end -- 4035
		return false -- 4037
	end -- 4037
	if frame.keys.right or frame.nextTab then -- 4037
		local id = rows[self.settingsSelected + 1].id -- 4040
		if not isActionRow(id) then -- 4040
			applyDelta(id, 1) -- 4042
			self:resetInput() -- 4043
		end -- 4043
		return false -- 4045
	end -- 4045
	if frame.keys.confirm then -- 4045
		local id = rows[self.settingsSelected + 1].id -- 4048
		if applyDelta( -- 4048
			id, -- 4049
			isActionRow(id) and 0 or (isClampStepRow(id) and 1 or 2) -- 4049
		) then -- 4049
			return true -- 4050
		end -- 4050
		self:resetInput() -- 4052
		return false -- 4053
	end -- 4053
	return false -- 4055
end -- 3780
function MenuRenderer.prototype.drawSettingsClearConfirm(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 4059
	local res = self:drawConfirmDialog( -- 4068
		frame, -- 4069
		uiDraw, -- 4070
		uiInkDraw, -- 4071
		uiArt, -- 4072
		texts, -- 4073
		w, -- 4074
		h, -- 4075
		"清除全部存档", -- 4076
		"将先备份再清空跨局档案、自动存档与三个手动槽位。清除后回到序章，已解锁内容一并重置。", -- 4077
		"确认清除", -- 4078
		"取消", -- 4079
		self.settingsClearSel, -- 4080
		function(sel) -- 4081
			self.settingsClearSel = sel -- 4082
		end -- 4081
	) -- 4081
	if res == "confirm" then -- 4081
		self.settingsClearConfirm = false -- 4086
		self:emitSound("back") -- 4087
		self:resetInput() -- 4088
		if self.onClearAllSaves ~= nil then -- 4088
			self:onClearAllSaves() -- 4090
		end -- 4090
		return true -- 4092
	end -- 4092
	if res == "cancel" then -- 4092
		self.settingsClearConfirm = false -- 4095
		self:emitSound("back") -- 4096
		self:resetInput() -- 4097
	end -- 4097
	return false -- 4099
end -- 4059
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots, isTutorialStage) -- 4107
	if assistHintsEnabled == nil then -- 4107
		assistHintsEnabled = true -- 4118
	end -- 4118
	if safeUi == nil then -- 4118
		safeUi = ZERO_SAFE_INSETS -- 4120
	end -- 4120
	if isMaleRoguelike == nil then -- 4120
		isMaleRoguelike = false -- 4121
	end -- 4121
	if showLedgerEntry == nil then -- 4121
		showLedgerEntry = false -- 4122
	end -- 4122
	if canSaveSlots == nil then -- 4122
		canSaveSlots = false -- 4124
	end -- 4124
	if isTutorialStage == nil then -- 4124
		isTutorialStage = false -- 4125
	end -- 4125
	self.time = self.time + dt -- 4127
	local frame = self:readFrame(input, uiScale, safeUi) -- 4128
	if self.unsavedExit ~= nil then -- 4128
		return self:drawUnsavedExit( -- 4131
			self.unsavedExit, -- 4131
			frame, -- 4131
			uiDraw, -- 4131
			uiInkDraw, -- 4131
			uiArt, -- 4131
			texts, -- 4131
			w, -- 4131
			h -- 4131
		) -- 4131
	end -- 4131
	if self.pauseShowControls then -- 4131
		local allowReload = isMaleRoguelike or input.settings.reloadTipSeen -- 4135
		local ctrlAct = self:drawControls( -- 4136
			dt, -- 4136
			frame, -- 4136
			uiDraw, -- 4136
			uiInkDraw, -- 4136
			uiArt, -- 4136
			uiGlow, -- 4136
			texts, -- 4136
			w, -- 4136
			h, -- 4136
			"返回暂停", -- 4136
			false, -- 4136
			allowReload -- 4136
		) -- 4136
		if ctrlAct.type == "backTitle" then -- 4136
			self.pauseShowControls = false -- 4138
			self:resetInput() -- 4139
		end -- 4139
		return {type = "none"} -- 4141
	end -- 4141
	if self.pauseShowSettings then -- 4141
		if self:drawPauseSettings( -- 4141
			frame, -- 4145
			input, -- 4145
			uiDraw, -- 4145
			uiInkDraw, -- 4145
			uiArt, -- 4145
			uiGlow, -- 4145
			texts, -- 4145
			w, -- 4145
			h -- 4145
		) then -- 4145
			self.pauseShowSettings = false -- 4146
			self:resetInput() -- 4147
		end -- 4147
		return {type = "none"} -- 4149
	end -- 4149
	if self.pauseShowSaves then -- 4149
		local saveAct = self:drawSavesPanel( -- 4153
			frame, -- 4153
			uiDraw, -- 4153
			uiInkDraw, -- 4153
			uiArt, -- 4153
			uiGlow, -- 4153
			texts, -- 4153
			w, -- 4153
			h, -- 4153
			true, -- 4153
			canSaveSlots -- 4153
		) -- 4153
		if saveAct.type == "backPause" then -- 4153
			self.pauseShowSaves = false -- 4155
			self:resetInput() -- 4156
			return {type = "none"} -- 4157
		end -- 4157
		if saveAct.type == "loadSlot" then -- 4157
			self.pauseShowSaves = false -- 4160
			return saveAct -- 4161
		end -- 4161
		return saveAct -- 4163
	end -- 4163
	if frame.back or frame.rightClick then -- 4163
		self.pauseShowControls = false -- 4167
		self.pauseShowSettings = false -- 4168
		self.pauseShowSaves = false -- 4169
		self:emitSound("pauseClose") -- 4170
		return {type = "resume"} -- 4171
	end -- 4171
	local allowFs = canToggleFullscreen() -- 4174
	local allowQuit = canQuitApp() -- 4175
	local pauseItems = __TS__ArrayFilter( -- 4176
		PAUSE_ITEMS, -- 4176
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) and (not isTutorialStage or item.id ~= "saves") end -- 4176
	) -- 4176
	if self.pauseSelected >= #pauseItems then -- 4176
		self.pauseSelected = 0 -- 4183
	end -- 4183
	local portrait = isPortraitCanvas(w, h) -- 4186
	local pfr = computePortraitFrame(w, h, frame.safe) -- 4187
	uiDraw:drawRect( -- 4188
		Rect(0, 0, w, h), -- 4188
		Color(8, 10, 16, 102) -- 4188
	) -- 4188
	if portrait then -- 4188
		fillVGradRect( -- 4190
			uiDraw, -- 4190
			0, -- 4190
			0, -- 4190
			w, -- 4190
			h * 0.68, -- 4190
			Color(9, 11, 18, 238), -- 4190
			Color(10, 13, 21, 0) -- 4190
		) -- 4190
	else -- 4190
		fillHGradRect( -- 4192
			uiDraw, -- 4192
			0, -- 4192
			0, -- 4192
			w * 0.27 + frame.safe.left, -- 4192
			h, -- 4192
			Color(9, 11, 18, 232), -- 4192
			Color(10, 13, 21, 198) -- 4192
		) -- 4192
		fillHGradRect( -- 4193
			uiDraw, -- 4193
			w * 0.27 + frame.safe.left, -- 4193
			0, -- 4193
			w * 0.21, -- 4193
			h, -- 4193
			Color(10, 13, 21, 198), -- 4193
			Color(10, 13, 21, 0) -- 4193
		) -- 4193
	end -- 4193
	local menuX = portrait and pfr.marginX or 110 + frame.safe.left * 0.6 -- 4196
	local veryCompact = #pauseItems >= 10 -- 4197
	local compact = #pauseItems > 8 -- 4198
	local headY = portrait and pfr.topY or (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 4199
	if portrait then -- 4199
		drawSilkVeil( -- 4203
			uiDraw, -- 4203
			uiArt, -- 4203
			"pause_veil_p", -- 4203
			w * 0.5, -- 4203
			headY - 60, -- 4203
			w - pfr.marginX * 0.8, -- 4203
			96, -- 4203
			PALETTE.inkWash, -- 4203
			0.42, -- 4203
			0 -- 4203
		) -- 4203
	else -- 4203
		uiArt:tryPlace( -- 4205
			"ink_vstream", -- 4205
			"pause_vstream", -- 4205
			menuX - 32, -- 4205
			h * 0.5, -- 4205
			34, -- 4205
			h * 0.78, -- 4205
			{ -- 4205
				color = toColor(PALETTE.silkDim), -- 4206
				opacity = 0.48, -- 4206
				layer = 1 -- 4206
			} -- 4206
		) -- 4206
		drawMistCurve( -- 4208
			uiArt, -- 4208
			"pause_mist", -- 4208
			menuX + 118, -- 4208
			headY - 8, -- 4208
			290, -- 4208
			72, -- 4208
			PALETTE.jadeMist, -- 4208
			0.2, -- 4208
			-1 -- 4208
		) -- 4208
	end -- 4208
	texts:put( -- 4211
		"banner", -- 4211
		"暂歇", -- 4211
		menuX + (portrait and 0 or 16), -- 4211
		headY, -- 4211
		toColor(PALETTE.textBright), -- 4211
		0, -- 4211
		0.5, -- 4211
		"Left", -- 4211
		portrait and 5 or 10, -- 4211
		0.98, -- 4211
		0.1 -- 4211
	) -- 4211
	texts:put( -- 4212
		"xs", -- 4212
		"月夜暂驻 · 卷页留痕", -- 4212
		menuX + (portrait and 2 or 18), -- 4212
		headY - (portrait and 34 or 36), -- 4212
		toColor(PALETTE.textDim), -- 4212
		0, -- 4212
		0.5, -- 4212
		"Left", -- 4212
		1.6, -- 4212
		0.8, -- 4212
		0.08 -- 4212
	) -- 4212
	drawHairline( -- 4213
		uiInkDraw, -- 4213
		uiArt, -- 4213
		"pause_div", -- 4213
		portrait and w * 0.5 or menuX + 124, -- 4213
		headY - (portrait and 50 or 56), -- 4213
		portrait and w - menuX * 2 or 240, -- 4213
		PALETTE.silkDim, -- 4213
		0.58, -- 4213
		true, -- 4213
		2 -- 4213
	) -- 4213
	local touchPause = frame.mode == "touch" -- 4215
	local portraitRowH = 56 -- 4216
	local rowStep = veryCompact and (touchPause and 39 or 37) or (compact and 42 or 46) -- 4217
	local rowH = veryCompact and (touchPause and 36 or 32) or (compact and (touchPause and 40 or 36) or 38) -- 4218
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 4219
	if portrait then -- 4219
		local listTop = headY - 86 -- 4221
		local listBottom = pfr.bottomY + 46 -- 4222
		local avail = math.max(#pauseItems * 48, listTop - listBottom) -- 4223
		rowStep = math.min( -- 4224
			62, -- 4224
			math.floor(avail / #pauseItems) -- 4224
		) -- 4224
		rowH = math.min(portraitRowH, rowStep - 6) -- 4225
		firstY = listTop - rowH -- 4226
	end -- 4226
	local rowW = portrait and w - menuX * 2 or 286 -- 4228
	local boxes = {} -- 4229
	local i = 0 -- 4230
	do -- 4230
		i = 0 -- 4231
		while i < #pauseItems do -- 4231
			boxes[#boxes + 1] = Rect(portrait and menuX or menuX - 10, firstY - i * rowStep, rowW, rowH) -- 4232
			i = i + 1 -- 4231
		end -- 4231
	end -- 4231
	local prevPauseSel = self.pauseSelected -- 4234
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 4235
	if self.pauseSelected ~= prevPauseSel then -- 4235
		self:emitSound("hover") -- 4237
	end -- 4237
	do -- 4237
		i = 0 -- 4240
		while i < #pauseItems do -- 4240
			local iy = boxes[i + 1].y -- 4241
			local active = self.pauseSelected == i -- 4242
			local cy = iy + rowH * 0.5 -- 4243
			local shiftX = active and 10 or 0 -- 4244
			local item = pauseItems[i + 1] -- 4245
			local label = item.zh -- 4246
			if item.id == "retry" and isTutorialStage then -- 4246
				label = "重练当前小节" -- 4248
			elseif item.id == "chapters" and isTutorialStage then -- 4248
				label = "跳过当前小节" -- 4250
			elseif item.id == "retry" and isMaleRoguelike then -- 4250
				label = "重开本轮护送" -- 4252
			elseif item.id == "assist" then -- 4252
				label = assistHintsEnabled and "游戏辅助：开" or "游戏辅助：关" -- 4254
			elseif item.id == "fullscreen" then -- 4254
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 4256
			elseif item.id == "settings" then -- 4256
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 4258
			end -- 4258
			if active then -- 4258
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 4262
				drawSilkRibbon( -- 4263
					uiDraw, -- 4263
					uiArt, -- 4263
					"pause_rib_" .. tostring(i), -- 4263
					portrait and menuX + rowW * 0.5 or menuX + 116, -- 4263
					cy, -- 4263
					portrait and rowW - 8 or 282, -- 4263
					rowH, -- 4263
					PALETTE.rougeSoft, -- 4263
					0.54 * breathe, -- 4263
					0 -- 4263
				) -- 4263
				drawHairline( -- 4264
					uiInkDraw, -- 4264
					uiArt, -- 4264
					"pause_line_" .. tostring(i), -- 4264
					portrait and w * 0.5 or menuX + 106, -- 4264
					iy + 3, -- 4264
					portrait and rowW - 70 or 210, -- 4264
					PALETTE.silkLine, -- 4264
					0.42 * breathe, -- 4264
					false, -- 4264
					2 -- 4264
				) -- 4264
				drawBlossomDot( -- 4265
					uiInkDraw, -- 4265
					uiArt, -- 4265
					"pause_dot_" .. tostring(i), -- 4265
					menuX + (portrait and 16 or 12), -- 4265
					cy, -- 4265
					15, -- 4265
					PALETTE.rouge, -- 4265
					0.96, -- 4265
					4 -- 4265
				) -- 4265
				fillRadialGlow( -- 4266
					uiGlow, -- 4266
					menuX + (portrait and 16 or 12), -- 4266
					cy, -- 4266
					22, -- 4266
					16, -- 4266
					toColor(PALETTE.rouge, 26 * breathe), -- 4266
					Color(182, 58, 56, 0), -- 4266
					10 -- 4266
				) -- 4266
			else -- 4266
				drawBlossomDot( -- 4268
					uiInkDraw, -- 4268
					uiArt, -- 4268
					"pause_dot_" .. tostring(i), -- 4268
					menuX + (portrait and 16 or 12), -- 4268
					cy, -- 4268
					8, -- 4268
					PALETTE.silkDim, -- 4268
					0.4, -- 4268
					3 -- 4268
				) -- 4268
			end -- 4268
			texts:put( -- 4271
				compact and not portrait and "sm" or "md", -- 4272
				label, -- 4273
				menuX + (portrait and 44 or 32) + shiftX, -- 4274
				cy, -- 4275
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 4276
				0, -- 4277
				0.5, -- 4278
				"Left", -- 4279
				active and 3.4 or 2.2, -- 4280
				active and 1 or 0.88, -- 4281
				0.1 -- 4282
			) -- 4282
			i = i + 1 -- 4240
		end -- 4240
	end -- 4240
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 4286
	if portrait then -- 4286
		texts:put( -- 4288
			"xs", -- 4288
			fitVisualText(pauseFooter, w - menuX * 2, 15), -- 4288
			w * 0.5, -- 4288
			pfr.bottomY + 14, -- 4288
			toColor(PALETTE.textDim), -- 4288
			0.5, -- 4288
			0.5, -- 4288
			"Center", -- 4288
			1.2, -- 4288
			0.86, -- 4288
			0.08 -- 4288
		) -- 4288
	else -- 4288
		texts:put( -- 4290
			"xs", -- 4290
			pauseFooter, -- 4290
			menuX + 12, -- 4290
			38 + frame.safe.bottom * 0.4, -- 4290
			toColor(PALETTE.textDim), -- 4290
			0, -- 4290
			0.5, -- 4290
			"Left", -- 4290
			1.2, -- 4290
			0.86, -- 4290
			0.08 -- 4290
		) -- 4290
	end -- 4290
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 4293
	if hit >= 0 or frame.keys.confirm then -- 4293
		local idx = hit >= 0 and hit or self.pauseSelected -- 4295
		local id = pauseItems[idx + 1].id -- 4296
		if id == "controls" then -- 4296
			self.tutorialBook:reset(frame.mode) -- 4298
			self.controlsTab = self.tutorialBook.modeTab -- 4299
			self.controlsTabManual = false -- 4300
			self.pauseShowControls = true -- 4301
			self:emitSound("confirm") -- 4302
			self:resetInput() -- 4303
			return {type = "none"} -- 4304
		end -- 4304
		if id == "settings" then -- 4304
			self:openPauseSettings() -- 4307
			self:emitSound("confirm") -- 4308
			return {type = "none"} -- 4309
		end -- 4309
		if id == "saves" then -- 4309
			self:openSaves(true) -- 4312
			self:emitSound("confirm") -- 4313
			return {type = "none"} -- 4314
		end -- 4314
		if id == "ledger" then -- 4314
			if onOpenLedger ~= nil then -- 4314
				onOpenLedger() -- 4318
			end -- 4318
			self.pauseShowControls = false -- 4320
			self.pauseShowSettings = false -- 4321
			self:emitSound("confirm") -- 4322
			return {type = "resume"} -- 4323
		end -- 4323
		if id == "assist" then -- 4323
			if onToggleAssist ~= nil then -- 4323
				onToggleAssist() -- 4327
			end -- 4327
			self:emitSound("toggle") -- 4329
			self:resetInput() -- 4330
			return {type = "none"} -- 4331
		end -- 4331
		if id == "fullscreen" then -- 4331
			self:emitSound("toggle") -- 4334
			self:resetInput() -- 4335
			return {type = "toggleFullscreen"} -- 4336
		end -- 4336
		self.pauseShowControls = false -- 4338
		self.pauseShowSettings = false -- 4339
		if id == "resume" then -- 4339
			self:emitSound("pauseClose") -- 4340
			return {type = "resume"} -- 4340
		end -- 4340
		if id == "retry" then -- 4340
			self:emitSound("confirm") -- 4342
			return {type = isTutorialStage and "tutorialResetStep" or "retry"} -- 4343
		end -- 4343
		if id == "chapters" then -- 4343
			self:emitSound("confirm") -- 4346
			return {type = isTutorialStage and "tutorialSkipStep" or "openChapters"} -- 4347
		end -- 4347
		if id == "quit" then -- 4347
			self:emitSound("back") -- 4349
			return {type = "quit"} -- 4349
		end -- 4349
		self:emitSound("back") -- 4350
		return {type = "toTitle"} -- 4351
	end -- 4351
	return {type = "none"} -- 4353
end -- 4107
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 4360
	if frame.back or frame.rightClick then -- 4360
		self:emitSound("back") -- 4371
		return {type = "backTitle"} -- 4372
	end -- 4372
	uiDraw:drawRect( -- 4376
		Rect(0, 0, w, h), -- 4376
		Color(7, 9, 15, 214) -- 4376
	) -- 4376
	local cx = w * 0.5 -- 4377
	local portrait = isPortraitCanvas(w, h) -- 4378
	local pfr = computePortraitFrame(w, h, frame.safe) -- 4379
	local reunion = self.epilogueEnding == "reunion" -- 4380
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 4381
	drawMistCurve( -- 4382
		uiArt, -- 4382
		"ep_mist", -- 4382
		cx, -- 4382
		h * (portrait and 0.7 or 0.62), -- 4382
		portrait and math.min(w * 0.9, 520) or 620, -- 4382
		portrait and 100 or 120, -- 4382
		accentCol, -- 4382
		0.2, -- 4382
		0 -- 4382
	) -- 4382
	fillRadialGlow( -- 4383
		uiGlow, -- 4383
		cx, -- 4383
		h * (portrait and 0.76 or 0.68), -- 4383
		portrait and 190 or 220, -- 4383
		portrait and 120 or 140, -- 4383
		toColor(accentCol, 28), -- 4383
		Color(10, 14, 22, 0), -- 4383
		18 -- 4383
	) -- 4383
	local titleY = portrait and h * 0.78 or h * 0.72 -- 4386
	local titleCx = portrait and cx - math.min(90, w * 0.17) or cx - 18 -- 4387
	texts:put( -- 4388
		"title", -- 4388
		"向西守望", -- 4388
		titleCx, -- 4388
		titleY, -- 4388
		toColor(PALETTE.textBright), -- 4388
		0.5, -- 4388
		0.5, -- 4388
		"Center", -- 4388
		portrait and 8 or 12, -- 4388
		0.98, -- 4388
		0.12 -- 4388
	) -- 4388
	drawLoneSeal( -- 4389
		uiInkDraw, -- 4389
		uiArt, -- 4389
		texts, -- 4389
		"ep_seal", -- 4389
		cx + (portrait and math.min(120, w * 0.24) or 148), -- 4389
		titleY - 2, -- 4389
		24, -- 4389
		46, -- 4389
		"守", -- 4389
		"望", -- 4389
		PALETTE.sealRed, -- 4389
		PALETTE.sealText, -- 4389
		0.94, -- 4389
		4 -- 4389
	) -- 4389
	drawHairline( -- 4390
		uiInkDraw, -- 4390
		uiArt, -- 4390
		"ep_div", -- 4390
		cx, -- 4390
		titleY - (portrait and 50 or 46), -- 4390
		portrait and math.min(w * 0.72, 360) or 360, -- 4390
		PALETTE.silkDim, -- 4390
		0.62, -- 4390
		true, -- 4390
		2 -- 4390
	) -- 4390
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 4392
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 4393
	texts:put( -- 4396
		"md", -- 4396
		endingTitle, -- 4396
		cx, -- 4396
		titleY - 76, -- 4396
		toColor(PALETTE.amberCore), -- 4396
		0.5, -- 4396
		0.5, -- 4396
		"Center", -- 4396
		3.2, -- 4396
		0.96, -- 4396
		0.08 -- 4396
	) -- 4396
	local verseBottomY = titleY - 114 -- 4397
	if portrait then -- 4397
		local verseWrap = wrapBlock(verse, w - pfr.marginX * 2, 18, 1) -- 4399
		local vi = 0 -- 4400
		do -- 4400
			vi = 0 -- 4401
			while vi < #verseWrap.lines do -- 4401
				texts:put( -- 4402
					"sm", -- 4402
					verseWrap.lines[vi + 1], -- 4402
					cx, -- 4402
					titleY - 110 - vi * 24, -- 4402
					toColor(PALETTE.textMid), -- 4402
					0.5, -- 4402
					0.5, -- 4402
					"Center", -- 4402
					1, -- 4402
					0.92, -- 4402
					0.08 -- 4402
				) -- 4402
				vi = vi + 1 -- 4401
			end -- 4401
		end -- 4401
		verseBottomY = titleY - 110 - (#verseWrap.lines - 1) * 24 -- 4404
	else -- 4404
		texts:put( -- 4406
			"sm", -- 4406
			verse, -- 4406
			cx, -- 4406
			titleY - 114, -- 4406
			toColor(PALETTE.textMid), -- 4406
			0.5, -- 4406
			0.5, -- 4406
			"Center", -- 4406
			1, -- 4406
			0.92, -- 4406
			0.08 -- 4406
		) -- 4406
	end -- 4406
	if self.epilogueBothCleared then -- 4406
		local wellW = portrait and w - pfr.marginX * 2 or 560 -- 4410
		local wellText = "双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光" -- 4411
		if portrait then -- 4411
			local wellWrap = wrapBlock(wellText, wellW - 24, 15, 1) -- 4413
			local veilH = 26 + (#wellWrap.lines - 1) * 20 -- 4414
			local veilY = verseBottomY - 26 - veilH * 0.5 -- 4415
			drawSilkVeil( -- 4416
				uiDraw, -- 4416
				uiArt, -- 4416
				"ep_well_veil", -- 4416
				cx, -- 4416
				veilY, -- 4416
				wellW, -- 4416
				veilH, -- 4416
				PALETTE.inkWarm, -- 4416
				0.68, -- 4416
				0 -- 4416
			) -- 4416
			local firstY = veilY + (#wellWrap.lines - 1) * 10 -- 4417
			local wi = 0 -- 4418
			do -- 4418
				wi = 0 -- 4419
				while wi < #wellWrap.lines do -- 4419
					texts:put( -- 4420
						"xs", -- 4420
						wellWrap.lines[wi + 1], -- 4420
						cx, -- 4420
						firstY - wi * 20, -- 4420
						toColor(PALETTE.cyanCore), -- 4420
						0.5, -- 4420
						0.5, -- 4420
						"Center", -- 4420
						1, -- 4420
						0.9, -- 4420
						0.08 -- 4420
					) -- 4420
					wi = wi + 1 -- 4419
				end -- 4419
			end -- 4419
		else -- 4419
			drawSilkVeil( -- 4423
				uiDraw, -- 4423
				uiArt, -- 4423
				"ep_well_veil", -- 4423
				cx, -- 4423
				titleY - 152, -- 4423
				wellW, -- 4423
				30, -- 4423
				PALETTE.inkWarm, -- 4423
				0.68, -- 4423
				0 -- 4423
			) -- 4423
			texts:put( -- 4424
				"xs", -- 4424
				wellText, -- 4424
				cx, -- 4424
				titleY - 152, -- 4424
				toColor(PALETTE.cyanCore), -- 4424
				0.5, -- 4424
				0.5, -- 4424
				"Center", -- 4424
				1, -- 4424
				0.9, -- 4424
				0.08 -- 4424
			) -- 4424
		end -- 4424
	end -- 4424
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 4428
	local btnW = portrait and w - pfr.marginX * 2 or 286 -- 4433
	local btnH = portrait and 58 or 44 -- 4434
	local gap = portrait and 14 or 14 -- 4435
	local minBaseY = portrait and pfr.bottomY + 48 + (#items - 1) * (btnH + gap) or math.max(150, h * 0.34) -- 4436
	local baseY = portrait and math.max(minBaseY, h * 0.34) or math.max(150, h * 0.34) -- 4439
	local boxes = {} -- 4440
	local i = 0 -- 4441
	do -- 4441
		i = 0 -- 4442
		while i < #items do -- 4442
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 4443
			i = i + 1 -- 4442
		end -- 4442
	end -- 4442
	local prevEpSel = self.epilogueSelected -- 4445
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 4446
	if self.epilogueSelected ~= prevEpSel then -- 4446
		self:emitSound("hover") -- 4448
	end -- 4448
	do -- 4448
		i = 0 -- 4451
		while i < #items do -- 4451
			local box = boxes[i + 1] -- 4452
			local active = self.epilogueSelected == i -- 4453
			local cy = box.y + box.height * 0.5 -- 4454
			if active then -- 4454
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 4456
				drawSilkRibbon( -- 4457
					uiDraw, -- 4457
					uiArt, -- 4457
					"ep_rib_" .. tostring(i), -- 4457
					cx, -- 4457
					cy, -- 4457
					btnW + 24, -- 4457
					btnH, -- 4457
					PALETTE.rougeSoft, -- 4457
					0.62 * breathe, -- 4457
					0 -- 4457
				) -- 4457
				drawHairline( -- 4458
					uiInkDraw, -- 4458
					uiArt, -- 4458
					"ep_line_" .. tostring(i), -- 4458
					cx, -- 4458
					box.y + 3, -- 4458
					btnW - 44, -- 4458
					PALETTE.silkLine, -- 4458
					0.48 * breathe, -- 4458
					false, -- 4458
					2 -- 4458
				) -- 4458
				drawBlossomDot( -- 4459
					uiInkDraw, -- 4459
					uiArt, -- 4459
					"ep_dot_" .. tostring(i), -- 4459
					box.x + (portrait and 30 or 22), -- 4459
					cy, -- 4459
					13, -- 4459
					PALETTE.rouge, -- 4459
					0.96, -- 4459
					4 -- 4459
				) -- 4459
			else -- 4459
				drawSilkVeil( -- 4461
					uiDraw, -- 4461
					uiArt, -- 4461
					"ep_idle_" .. tostring(i), -- 4461
					cx, -- 4461
					cy, -- 4461
					btnW, -- 4461
					btnH - 2, -- 4461
					PALETTE.inkWash, -- 4461
					0.58, -- 4461
					0 -- 4461
				) -- 4461
				drawBlossomDot( -- 4462
					uiInkDraw, -- 4462
					uiArt, -- 4462
					"ep_dot_" .. tostring(i), -- 4462
					box.x + (portrait and 30 or 22), -- 4462
					cy, -- 4462
					8, -- 4462
					PALETTE.silkDim, -- 4462
					0.42, -- 4462
					3 -- 4462
				) -- 4462
			end -- 4462
			texts:put( -- 4464
				"sm", -- 4465
				items[i + 1].zh, -- 4466
				cx + 6, -- 4467
				cy, -- 4468
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 4469
				0.5, -- 4470
				0.5, -- 4471
				"Center", -- 4472
				active and 2.6 or 1.6, -- 4473
				active and 1 or 0.88, -- 4474
				0.08 -- 4475
			) -- 4475
			i = i + 1 -- 4451
		end -- 4451
	end -- 4451
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 4479
	if portrait then -- 4479
		texts:put( -- 4481
			"xs", -- 4481
			fitVisualText(footer, w - pfr.marginX * 2, 15), -- 4481
			cx, -- 4481
			pfr.bottomY + 16, -- 4481
			toColor(PALETTE.textDim), -- 4481
			0.5, -- 4481
			0.5, -- 4481
			"Center", -- 4481
			1.2, -- 4481
			0.84, -- 4481
			0.08 -- 4481
		) -- 4481
	else -- 4481
		texts:put( -- 4483
			"xs", -- 4483
			footer, -- 4483
			cx, -- 4483
			38 + frame.safe.bottom * 0.4, -- 4483
			toColor(PALETTE.textDim), -- 4483
			0.5, -- 4483
			0.5, -- 4483
			"Center", -- 4483
			1.2, -- 4483
			0.84, -- 4483
			0.08 -- 4483
		) -- 4483
	end -- 4483
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 4486
	if hit >= 0 or frame.keys.confirm then -- 4486
		local idx = hit >= 0 and hit or self.epilogueSelected -- 4488
		local id = items[idx + 1].id -- 4489
		if id == "history" then -- 4489
			self:emitSound("confirm") -- 4490
			return {type = "openHistory"} -- 4490
		end -- 4490
		if id == "replay" then -- 4490
			self:emitSound("start") -- 4491
			return {type = "replayStory"} -- 4491
		end -- 4491
		self:emitSound("back") -- 4492
		return {type = "backTitle"} -- 4493
	end -- 4493
	return {type = "none"} -- 4495
end -- 4360
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 4502
	if frame.back or frame.rightClick then -- 4502
		self:emitSound("back") -- 4513
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4514
	end -- 4514
	local total = #HISTORY_CARDS -- 4517
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 or frame.swipeRight then -- 4517
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 4519
		self:emitSound("toggle") -- 4520
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 or frame.swipeLeft then -- 4520
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 4522
		self:emitSound("toggle") -- 4523
	end -- 4523
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 4525
	uiDraw:drawRect( -- 4527
		Rect(0, 0, w, h), -- 4527
		Color(7, 9, 15, 206) -- 4527
	) -- 4527
	local cx = w * 0.5 -- 4528
	local portrait = isPortraitCanvas(w, h) -- 4529
	local pfr = computePortraitFrame(w, h, frame.safe) -- 4530
	local touchNavP = frame.mode == "touch" -- 4531
	local navHp = portrait and (touchNavP and 44 or 38) or 34 -- 4532
	local navYp = portrait and pfr.bottomY + 10 or 0 -- 4533
	local pageW = portrait and w - pfr.marginX * 2 or math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 4534
	local pageH = portrait and math.max(360, pfr.topY + 8 - (navYp + navHp + 16)) or math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 4537
	local px = cx - pageW * 0.5 -- 4540
	local py = portrait and navYp + navHp + 16 or (h - pageH) * 0.5 + 14 -- 4541
	local midY = py + pageH * 0.5 -- 4542
	uiArt:tryPlace( -- 4544
		"ink_frame_mask", -- 4544
		"hist_shadow", -- 4544
		cx, -- 4544
		midY - 6, -- 4544
		pageW + 52, -- 4544
		pageH + 46, -- 4544
		{ -- 4544
			color = toColor(PALETTE.voidDark), -- 4545
			opacity = 0.84, -- 4545
			layer = -1 -- 4545
		} -- 4545
	) -- 4545
	if not uiArt:tryPlace( -- 4545
		"ink_song_paper", -- 4547
		"hist_paper", -- 4547
		cx, -- 4547
		midY, -- 4547
		pageW, -- 4547
		pageH, -- 4547
		{opacity = 0.98, layer = 1} -- 4547
	) then -- 4547
		uiDraw:drawRect( -- 4548
			Rect(px, py, pageW, pageH), -- 4548
			toColor(PALETTE.xuanPaper, 248), -- 4548
			1, -- 4548
			toColor(PALETTE.silkDim, 180) -- 4548
		) -- 4548
	end -- 4548
	fillRadialGlow( -- 4550
		uiGlow, -- 4550
		cx, -- 4550
		midY + 40, -- 4550
		260, -- 4550
		140, -- 4550
		Color(236, 224, 202, 16), -- 4550
		Color(236, 224, 202, 0), -- 4550
		14 -- 4550
	) -- 4550
	local inX = px + 42 -- 4553
	local inY = py + 32 -- 4554
	local inW = pageW - 84 -- 4555
	local inH = pageH - 64 -- 4556
	local redSilk = toColor(PALETTE.rouge, 118) -- 4557
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 4558
	uiInkDraw:drawRect( -- 4559
		Rect(inX, inY, inW, inH), -- 4559
		Color(0, 0, 0, 0), -- 4559
		0.95, -- 4559
		redSilk -- 4559
	) -- 4559
	uiInkDraw:drawRect( -- 4560
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 4560
		Color(0, 0, 0, 0), -- 4560
		0.55, -- 4560
		redSilkFaint -- 4560
	) -- 4560
	local headY = inY + inH - 30 -- 4563
	texts:put( -- 4564
		"md", -- 4564
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 4564
		inX + 20, -- 4564
		headY, -- 4564
		toColor(PALETTE.xuanInk), -- 4564
		0, -- 4564
		0.5, -- 4564
		"Left", -- 4564
		2, -- 4564
		0.96, -- 4564
		0 -- 4564
	) -- 4564
	texts:put( -- 4565
		"xs", -- 4565
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 4565
		inX + inW - 20, -- 4565
		headY, -- 4565
		toColor(PALETTE.rouge), -- 4565
		1, -- 4565
		0.5, -- 4565
		"Right", -- 4565
		1.8, -- 4565
		0.88, -- 4565
		0 -- 4565
	) -- 4565
	uiInkDraw:drawSegment( -- 4566
		Vec2(inX + 14, headY - 22), -- 4566
		Vec2(inX + inW - 14, headY - 22), -- 4566
		0.85, -- 4566
		redSilk -- 4566
	) -- 4566
	texts:put( -- 4569
		"xs", -- 4569
		card.subtitle, -- 4569
		inX + 20, -- 4569
		headY - 42, -- 4569
		toColor(PALETTE.xuanInkSub), -- 4569
		0, -- 4569
		0.5, -- 4569
		"Left", -- 4569
		1.4, -- 4569
		0.86, -- 4569
		0 -- 4569
	) -- 4569
	local function wrapZh(src, maxUnits) -- 4572
		local out = {} -- 4573
		local buf = "" -- 4574
		local units = 0 -- 4575
		local ci = 0 -- 4576
		while ci < #src do -- 4576
			local b = __TS__StringCharCodeAt(src, ci) -- 4578
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 4579
			local ch = __TS__StringSlice(src, ci, ci + step) -- 4580
			local u = b < 128 and 0.56 or 1.02 -- 4581
			if units + u > maxUnits and buf ~= "" then -- 4581
				out[#out + 1] = buf -- 4583
				buf = ch -- 4584
				units = u -- 4585
			else -- 4585
				buf = buf .. ch -- 4587
				units = units + u -- 4588
			end -- 4588
			ci = ci + step -- 4590
		end -- 4590
		if buf ~= "" then -- 4590
			out[#out + 1] = buf -- 4593
		end -- 4593
		return out -- 4595
	end -- 4572
	local charsPerLine = portrait and math.max( -- 4598
		14, -- 4599
		math.floor((inW - 44) / 20) -- 4599
	) or math.max( -- 4599
		24, -- 4600
		math.floor((inW - 44) / 20) -- 4600
	) -- 4600
	local cursorY = headY - (portrait and 84 or 76) -- 4601
	local pi = 0 -- 4602
	do -- 4602
		pi = 0 -- 4603
		while pi < #card.paragraphs do -- 4603
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 4604
			local li = 0 -- 4605
			do -- 4605
				li = 0 -- 4606
				while li < #lines do -- 4606
					texts:put( -- 4607
						"sm", -- 4607
						lines[li + 1], -- 4607
						inX + 22, -- 4607
						cursorY, -- 4607
						toColor(PALETTE.xuanInk), -- 4607
						0, -- 4607
						0.5, -- 4607
						"Left", -- 4607
						0.6, -- 4607
						0.94, -- 4607
						0 -- 4607
					) -- 4607
					cursorY = cursorY - (portrait and 28 or 30) -- 4608
					li = li + 1 -- 4606
				end -- 4606
			end -- 4606
			cursorY = cursorY - 12 -- 4610
			pi = pi + 1 -- 4603
		end -- 4603
	end -- 4603
	local footY = inY + 26 -- 4614
	uiInkDraw:drawSegment( -- 4615
		Vec2(inX + 14, footY + 20), -- 4615
		Vec2(inX + inW - 14, footY + 20), -- 4615
		0.6, -- 4615
		redSilkFaint -- 4615
	) -- 4615
	texts:put( -- 4616
		"xs", -- 4616
		card.footnote, -- 4616
		inX + 20, -- 4616
		footY, -- 4616
		toColor(PALETTE.xuanInkSub), -- 4616
		0, -- 4616
		0.5, -- 4616
		"Left", -- 4616
		0.4, -- 4616
		0.84, -- 4616
		0 -- 4616
	) -- 4616
	local touchNav = frame.mode == "touch" -- 4619
	local navH = portrait and navHp or (touchNav and 44 or 34) -- 4620
	local navY = portrait and navYp or math.max(24, py - (navH + 12)) -- 4621
	local navGap = portrait and 10 or 0 -- 4622
	local navW = portrait and math.floor((w - pfr.marginX * 2 - navGap * 2) / 3) or (touchNav and 152 or 132) -- 4623
	local prevBox = portrait and Rect(pfr.marginX, navY, navW, navH) or Rect(cx - navW - 158, navY, navW, navH) -- 4626
	local backBox = portrait and Rect(pfr.marginX + navW + navGap, navY, navW, navH) or Rect(cx - 94, navY, 188, navH) -- 4629
	local nextBox = portrait and Rect(pfr.marginX + (navW + navGap) * 2, navY, navW, navH) or Rect(cx + 158, navY, navW, navH) -- 4632
	local function drawNavBtn(box, tag, label) -- 4636
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 4637
		drawSilkVeil( -- 4638
			uiDraw, -- 4638
			uiArt, -- 4638
			"hist_btn_" .. tag, -- 4638
			box.x + box.width * 0.5, -- 4638
			box.y + box.height * 0.5, -- 4638
			box.width, -- 4638
			box.height, -- 4638
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 4638
			hover and 0.86 or 0.72, -- 4638
			2 -- 4638
		) -- 4638
		texts:put( -- 4639
			"xs", -- 4639
			label, -- 4639
			box.x + box.width * 0.5, -- 4639
			box.y + box.height * 0.5, -- 4639
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 4639
			0.5, -- 4639
			0.5, -- 4639
			"Center", -- 4639
			1.4, -- 4639
			0.94, -- 4639
			0.08 -- 4639
		) -- 4639
		return hover and frame.click -- 4640
	end -- 4636
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 4636
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 4644
		self:emitSound("toggle") -- 4645
	end -- 4645
	if drawNavBtn(nextBox, "next", "下一篇") then -- 4645
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 4648
		self:emitSound("toggle") -- 4649
	end -- 4649
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 4649
		self:emitSound("back") -- 4652
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4653
	end -- 4653
	if frame.keys.confirm then -- 4653
		if self.historyCardIndex + 1 < total then -- 4653
			self.historyCardIndex = self.historyCardIndex + 1 -- 4658
			self:emitSound("toggle") -- 4659
		else -- 4659
			self:emitSound("back") -- 4661
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4662
		end -- 4662
	end -- 4662
	return {type = "none"} -- 4665
end -- 4502
return ____exports -- 4502