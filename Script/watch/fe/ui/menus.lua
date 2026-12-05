-- [ts]: menus.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayFindIndex = ____lualib.__TS__ArrayFindIndex -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__StringSlice = ____lualib.__TS__StringSlice -- 1
local __TS__StringCharCodeAt = ____lualib.__TS__StringCharCodeAt -- 1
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
			if idx >= 0 and ROOMS[idx + 1] ~= nil then -- 281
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
	if not inside then -- 363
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
			if entry.track == "common" then -- 435
				sx = trackX0 + entry.col * stepX -- 436
				sy = row0Y -- 437
				hitW = math.min(148, stepX * 1.35) -- 438
			elseif entry.track == "soldier" then -- 439
				sx = trackX0 + entry.col * stepX -- 440
				sy = row1Y -- 441
				hitW = math.min(148, stepX * 1.35) -- 442
			elseif entry.track == "child" then -- 443
				sx = trackX0 + entry.col * stepX -- 444
				sy = row2Y -- 445
				hitW = math.min(148, stepX * 1.35) -- 446
			else -- 446
				sx = museumX -- 448
				sy = museumY -- 449
				hitW = math.max(76, extraColW * 0.86) -- 450
				hitH = 74 -- 451
			end -- 451
			if entry.track ~= "extra" and entry.col == 6 then -- 453
				hitW = math.min( -- 454
					hitW, -- 454
					math.max(36, (joinX - 3 - sx) * 2) -- 454
				) -- 454
			elseif entry.track == "extra" then -- 455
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
local function drawDiamond(draw, cx, cy, r, fill, borderW, borderCol) -- 488
	if borderW == nil then -- 494
		borderW = 0 -- 494
	end -- 494
	local pts = { -- 497
		Vec2(cx, cy + r), -- 498
		Vec2(cx + r, cy), -- 499
		Vec2(cx, cy - r), -- 500
		Vec2(cx - r, cy) -- 501
	} -- 501
	if borderW > 0 and borderCol ~= nil then -- 503
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 504
	else -- 504
		draw:drawPolygon(pts, fill) -- 506
	end -- 506
end -- 488
local function drawDashedSegment(draw, x0, y0, x1, y1, width, color, dash, gap) -- 510
	if dash == nil then -- 518
		dash = 6 -- 518
	end -- 518
	if gap == nil then -- 519
		gap = 5 -- 519
	end -- 519
	local dx = x1 - x0 -- 521
	local dy = y1 - y0 -- 522
	local len = math.sqrt(dx * dx + dy * dy) -- 523
	if len < 1 then -- 524
		return -- 525
	end -- 525
	local ux = dx / len -- 527
	local uy = dy / len -- 528
	local d = 0 -- 529
	while d < len do -- 530
		local ____end = math.min(len, d + dash) -- 531
		draw:drawSegment( -- 532
			Vec2(x0 + ux * d, y0 + uy * d), -- 533
			Vec2(x0 + ux * ____end, y0 + uy * ____end), -- 534
			width, -- 535
			color -- 536
		) -- 536
		d = d + (dash + gap) -- 538
	end -- 538
end -- 510
local function drawChevron(draw, cx, cy, size, dirX, dirY, width, color) -- 542
	local px = -dirY -- 553
	local py = dirX -- 554
	local tip = Vec2(cx + dirX * size * 0.55, cy + dirY * size * 0.55) -- 555
	local wingA = Vec2(cx - dirX * size * 0.45 + px * size * 0.55, cy - dirY * size * 0.45 + py * size * 0.55) -- 556
	local wingB = Vec2(cx - dirX * size * 0.45 - px * size * 0.55, cy - dirY * size * 0.45 - py * size * 0.55) -- 557
	draw:drawSegment(wingA, tip, width, color) -- 558
	draw:drawSegment(wingB, tip, width, color) -- 559
end -- 542
local function nearestOnTrack(track, col) -- 562
	local best = -1 -- 563
	local bestDist = 999 -- 564
	local i = 0 -- 565
	do -- 565
		i = 0 -- 566
		while i < #CHAPTERS do -- 566
			do -- 566
				local c = CHAPTERS[i + 1] -- 567
				if c.track ~= track then -- 568
					goto __continue33 -- 569
				end -- 569
				local dist = math.abs(c.col - col) -- 571
				if dist < bestDist then -- 572
					bestDist = dist -- 573
					best = i -- 574
				end -- 574
			end -- 574
			::__continue33:: -- 574
			i = i + 1 -- 566
		end -- 566
	end -- 566
	return best -- 577
end -- 562
____exports.MenuRenderer = __TS__Class() -- 580
local MenuRenderer = ____exports.MenuRenderer -- 580
MenuRenderer.name = "MenuRenderer" -- 580
function MenuRenderer.prototype.____constructor(self) -- 580
	self.selected = 0 -- 581
	self.chapterSelected = 0 -- 582
	self.gatePreviewPreset = "full" -- 584
	self.pauseSelected = 0 -- 585
	self.settingsSelected = 0 -- 586
	self.saveSelected = 0 -- 587
	self.saveActionSelected = 0 -- 588
	self.epilogueSelected = 0 -- 589
	self.epilogueEnding = "lamp" -- 590
	self.epilogueBothCleared = false -- 591
	self.historyCardIndex = 0 -- 592
	self.historyFromEpilogue = false -- 593
	self.touchPressActive = false -- 594
	self.touchStartX = 0 -- 595
	self.touchStartY = 0 -- 596
	self.touchMovedDist = 0 -- 597
	self.hasSession = false -- 599
	self.sessionLabel = "" -- 601
	self.sessionRoomKey = "" -- 603
	self.sessionRoute = "" -- 604
	self.archiveChildCleared = false -- 606
	self.archiveSoldierCleared = false -- 607
	self.archiveMuseumSeen = false -- 608
	self.saveSlots = {} -- 610
	self.tutorialBook = __TS__New(TutorialBookRenderer) -- 634
	self.controlsTab = "kbm" -- 636
	self.chaptersFromPause = false -- 656
	self.lastEndingSelected = SOLDIER_END_IDX >= 0 and SOLDIER_END_IDX or 0 -- 657
	self.chapterMuseumConfirm = false -- 658
	self.chapterMuseumConfirmSel = 1 -- 659
	self.pauseShowControls = false -- 660
	self.pauseShowSettings = false -- 661
	self.pauseShowSaves = false -- 662
	self.unsavedExitSel = 1 -- 664
	self.titleConfirmNewGame = false -- 665
	self.titleConfirmSel = 1 -- 666
	self.titleTutorialPrompt = false -- 667
	self.titleTutorialSel = 0 -- 668
	self.saveConfirmKind = "" -- 669
	self.saveConfirmSlot = 1 -- 670
	self.saveConfirmSel = 1 -- 671
	self.controlsTabManual = false -- 672
	self.queuedKeys = {} -- 673
	self.queuedBack = false -- 674
	self.queuedSkip = false -- 675
	self.queuedPrevTab = false -- 676
	self.queuedNextTab = false -- 677
	self.splashTime = 0 -- 678
	self.splashGuardT = 0 -- 679
	self.time = 0 -- 680
end -- 580
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 612
	self.sessionRoomKey = roomKey -- 613
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 614
end -- 612
function MenuRenderer.prototype.setArchiveState(self, archive) -- 617
	self.archiveChildCleared = archive.childCleared == true -- 618
	self.archiveSoldierCleared = archive.soldierCleared == true -- 619
	self.archiveMuseumSeen = archive.museumSeen == true -- 620
end -- 617
function MenuRenderer.prototype.getChapterCount(self) -- 623
	return #CHAPTERS -- 624
end -- 623
function MenuRenderer.prototype.getChapterStationBox(self, index, w, h, safe) -- 627
	if safe == nil then -- 627
		safe = ZERO_SAFE_INSETS -- 627
	end -- 627
	if index < 0 or index >= #CHAPTERS then -- 628
		return nil -- 629
	end -- 629
	local ____opt_0 = computeChapterLayout(w, h, safe).stations[index + 1] -- 631
	return ____opt_0 and ____opt_0.box -- 631
end -- 627
function MenuRenderer.prototype.emitSound(self, kind) -- 650
	if self.onUiSound ~= nil then -- 651
		self:onUiSound(kind) -- 652
	end -- 652
end -- 650
function MenuRenderer.prototype.resetSplash(self) -- 682
	self.splashTime = 0 -- 683
	self.splashGuardT = 0 -- 684
	self.queuedSkip = false -- 685
	self:resetInput() -- 686
end -- 682
function MenuRenderer.prototype.focusQuit(self, screen) -- 690
	if screen == "title" then -- 691
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 692
			TITLE_ITEMS, -- 694
			function(____, it) return it.id ~= "quit" end -- 694
		) -- 694
		local items = self.hasSession and ({ -- 695
			{id = "continue", zh = "继续游戏"}, -- 696
			table.unpack(baseItems) -- 696
		}) or baseItems -- 697
		local qIdx = __TS__ArrayFindIndex( -- 698
			items, -- 698
			function(____, it) return it.id == "quit" end -- 698
		) -- 698
		if qIdx >= 0 then -- 699
			self.selected = qIdx -- 700
		end -- 700
		self.titleConfirmNewGame = false -- 702
	elseif screen == "play" then -- 703
		self.unsavedExit = nil -- 704
		self.pauseShowControls = false -- 705
		self.pauseShowSettings = false -- 706
		self.pauseShowSaves = false -- 707
		self.saveConfirmKind = "" -- 708
		local allowFs = canToggleFullscreen() -- 709
		local allowQuit = canQuitApp() -- 710
		local pauseItems = __TS__ArrayFilter( -- 711
			PAUSE_ITEMS, -- 711
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 711
		) -- 711
		local qIdx = __TS__ArrayFindIndex( -- 716
			pauseItems, -- 716
			function(____, item) return item.id == "quit" end -- 716
		) -- 716
		if qIdx >= 0 then -- 717
			self.pauseSelected = qIdx -- 718
		end -- 718
	end -- 718
	self:resetInput() -- 721
end -- 690
function MenuRenderer.prototype.isShowingPauseControls(self) -- 724
	return self.pauseShowControls -- 725
end -- 724
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 728
	return self.pauseShowSettings -- 729
end -- 728
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 732
	return self.pauseShowSaves -- 733
end -- 732
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 736
	return self.titleConfirmNewGame -- 737
end -- 736
function MenuRenderer.prototype.isShowingTitleTutorialPrompt(self) -- 740
	return self.titleTutorialPrompt -- 741
end -- 740
function MenuRenderer.prototype.isShowingChapterMuseumConfirm(self) -- 744
	return self.chapterMuseumConfirm -- 745
end -- 744
function MenuRenderer.prototype.refreshSaveSlots(self) -- 748
	self.saveSlots = listSaveSlots() -- 749
	local auto = self.saveSlots[1] -- 750
	self.hasSession = auto.exists -- 751
	self.sessionRoute = auto.exists and auto.route or "" -- 752
	self:setSessionRoomKey(auto.exists and auto.roomKey or "") -- 753
end -- 748
function MenuRenderer.prototype.openSaves(self, fromPause) -- 756
	if fromPause == nil then -- 756
		fromPause = false -- 756
	end -- 756
	self:refreshSaveSlots() -- 757
	self.saveSelected = fromPause and 1 or 0 -- 758
	self.saveActionSelected = 0 -- 759
	self.saveConfirmKind = "" -- 760
	self.saveConfirmSel = 1 -- 761
	self.pauseShowControls = false -- 762
	self.pauseShowSettings = false -- 763
	self.pauseShowSaves = fromPause -- 764
	self:resetInput() -- 765
end -- 756
function MenuRenderer.prototype.openSettings(self) -- 768
	self.settingsSelected = 0 -- 769
	self.titleConfirmNewGame = false -- 770
	self:resetInput() -- 771
end -- 768
function MenuRenderer.prototype.openPauseSettings(self) -- 774
	self.pauseShowControls = false -- 775
	self.pauseShowSaves = false -- 776
	self.pauseShowSettings = true -- 777
	self.settingsSelected = 0 -- 778
	self:resetInput() -- 779
end -- 774
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 782
	return self.chaptersFromPause -- 783
end -- 782
function MenuRenderer.prototype.openChapters(self, roomIndex, route, zoneIdx) -- 786
	if route == nil then -- 786
		route = "" -- 786
	end -- 786
	self.unsavedExit = nil -- 787
	self.chaptersFromPause = roomIndex ~= nil -- 788
	self.chapterMuseumConfirm = false -- 789
	self.chapterMuseumConfirmSel = 1 -- 790
	local targetKey = roomIndex ~= nil and ROOMS[roomIndex + 1] ~= nil and ROOMS[roomIndex + 1].key or "" -- 791
	local desiredRoute = route ~= "" and route or (targetKey == "tower" and "child" or "") -- 792
	local found = __TS__ArrayFindIndex( -- 795
		CHAPTERS, -- 795
		function(____, chapter) return chapter.roomIndex == roomIndex and (zoneIdx == nil or chapter.zoneIdx == nil or chapter.zoneIdx == zoneIdx) and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 795
	) -- 795
	if found < 0 and roomIndex ~= nil then -- 798
		found = __TS__ArrayFindIndex( -- 799
			CHAPTERS, -- 799
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 799
		) -- 799
	end -- 799
	self.chapterSelected = math.max(0, found) -- 802
	local ____opt_2 = CHAPTERS[self.chapterSelected + 1] -- 803
	if ____opt_2 and ____opt_2.isEnding then -- 803
		self.lastEndingSelected = self.chapterSelected -- 804
	end -- 804
	self.pauseShowControls = false -- 806
	self.pauseShowSettings = false -- 807
	self.pauseShowSaves = false -- 808
	self.titleConfirmNewGame = false -- 809
	self:resetInput() -- 810
end -- 786
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 813
	self.unsavedExit = action -- 814
	self.unsavedExitSel = 1 -- 815
	self.chapterMuseumConfirm = false -- 816
	self.chapterMuseumConfirmSel = 1 -- 817
	self:resetInput() -- 818
end -- 813
function MenuRenderer.prototype.openPause(self) -- 821
	self.unsavedExit = nil -- 822
	self.chapterMuseumConfirm = false -- 823
	self.chapterMuseumConfirmSel = 1 -- 824
	self.pauseSelected = 0 -- 825
	self.pauseShowControls = false -- 826
	self.pauseShowSettings = false -- 827
	self.pauseShowSaves = false -- 828
	self.saveConfirmKind = "" -- 829
	self:resetInput() -- 830
end -- 821
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 833
	if ending == nil then -- 833
		ending = "lamp" -- 833
	end -- 833
	if bothCleared == nil then -- 833
		bothCleared = false -- 833
	end -- 833
	self.epilogueEnding = ending -- 834
	self.epilogueBothCleared = bothCleared -- 835
	self.epilogueSelected = 0 -- 836
	self:resetInput() -- 837
end -- 833
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 840
	if fromEpilogue == nil then -- 840
		fromEpilogue = true -- 840
	end -- 840
	self.historyFromEpilogue = fromEpilogue -- 841
	self.historyCardIndex = 0 -- 842
	self:resetInput() -- 843
end -- 840
function MenuRenderer.prototype.triggerBack(self) -- 847
	self.queuedBack = true -- 848
end -- 847
function MenuRenderer.prototype.resetInput(self) -- 852
	self.queuedKeys = {} -- 853
	self.queuedBack = false -- 854
	self.queuedSkip = false -- 855
	self.queuedPrevTab = false -- 856
	self.queuedNextTab = false -- 857
	self.controlsTabManual = false -- 858
	self.touchPressActive = false -- 859
	self.touchMovedDist = 0 -- 860
end -- 852
function MenuRenderer.prototype.onKeyEvent(self, key) -- 864
	self.queuedSkip = true -- 865
	if key == "Up" or key == "W" then -- 866
		self.queuedKeys.up = true -- 867
	elseif key == "Down" or key == "S" then -- 868
		self.queuedKeys.down = true -- 869
	elseif key == "Left" or key == "A" then -- 870
		self.queuedKeys.left = true -- 871
	elseif key == "Right" or key == "D" then -- 872
		self.queuedKeys.right = true -- 873
	elseif key == "Return" or key == "Space" then -- 874
		self.queuedKeys.confirm = true -- 875
	elseif key == "Escape" then -- 876
		self.queuedBack = true -- 877
	elseif key == "Q" or key == "Tab" then -- 878
		self.queuedPrevTab = true -- 879
	elseif key == "E" then -- 880
		self.queuedNextTab = true -- 881
	end -- 881
end -- 864
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 885
	local queued = self.queuedKeys -- 886
	local guarded = self.splashGuardT > 0 -- 887
	local touchMode = input:isTouchMode() -- 890
	local useUiPtr = input.uiInside or input.uiPressed or input.uiReleased -- 891
	local rawX = useUiPtr and input.uiX or input.mx -- 892
	local rawY = useUiPtr and input.uiY or input.my -- 893
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 894
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 895
	local ____useUiPtr_4 -- 896
	if useUiPtr then -- 896
		____useUiPtr_4 = input.uiInside -- 896
	else -- 896
		____useUiPtr_4 = input.inside -- 896
	end -- 896
	local inside = ____useUiPtr_4 -- 896
	local ptrX = rawX / scale -- 897
	local ptrY = rawY / scale -- 898
	local click = false -- 900
	local swipeLeft = false -- 901
	local swipeRight = false -- 902
	if touchMode and useUiPtr then -- 903
		if input.uiPressed then -- 905
			self.touchPressActive = true -- 906
			self.touchStartX = ptrX -- 907
			self.touchStartY = ptrY -- 908
			self.touchMovedDist = 0 -- 909
		end -- 909
		if input.uiHeld and self.touchPressActive then -- 911
			local d = math.sqrt((ptrX - self.touchStartX) * (ptrX - self.touchStartX) + (ptrY - self.touchStartY) * (ptrY - self.touchStartY)) -- 912
			if d > self.touchMovedDist then -- 913
				self.touchMovedDist = d -- 914
			end -- 914
		end -- 914
		if input.uiReleased then -- 917
			local sdx = ptrX - self.touchStartX -- 918
			local sdy = ptrY - self.touchStartY -- 919
			if self.touchPressActive and math.abs(sdx) >= 56 and math.abs(sdx) > math.abs(sdy) * 1.4 then -- 920
				swipeLeft = sdx < 0 -- 921
				swipeRight = sdx > 0 -- 922
			elseif not self.touchPressActive or self.touchMovedDist <= 26 then -- 923
				click = input.uiInside -- 924
			end -- 924
			self.touchPressActive = false -- 926
			self.touchMovedDist = 0 -- 927
		end -- 927
	else -- 927
		local ____useUiPtr_5 -- 930
		if useUiPtr then -- 930
			____useUiPtr_5 = input.uiInside and input.uiPressed -- 930
		else -- 930
			____useUiPtr_5 = input.inside and input.fire.pressed -- 930
		end -- 930
		click = ____useUiPtr_5 -- 930
	end -- 930
	local frame = { -- 933
		keys = { -- 934
			up = queued.up == true or input.navUp, -- 935
			down = queued.down == true or input.navDown, -- 936
			left = queued.left == true or input.navLeft, -- 937
			right = queued.right == true or input.navRight, -- 938
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 939
		}, -- 939
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 941
		prevTab = self.queuedPrevTab or input.navPrevTab, -- 942
		nextTab = self.queuedNextTab or input.navNextTab, -- 943
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 944
		pointer = Vec2(ptrX, ptrY), -- 945
		inside = inside, -- 946
		click = not guarded and click, -- 947
		rightClick = not guarded and input.uiRightPressed, -- 948
		wheelY = input.uiWheelY, -- 949
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 950
		touchHeld = touchMode and input.uiHeld and inside, -- 951
		swipeLeft = not guarded and swipeLeft, -- 952
		swipeRight = not guarded and swipeRight, -- 953
		mode = input.inputMode, -- 954
		layout = input.gamepadLayout, -- 955
		safe = safe -- 956
	} -- 956
	self.queuedKeys = {} -- 958
	self.queuedBack = false -- 959
	self.queuedSkip = false -- 960
	self.queuedPrevTab = false -- 961
	self.queuedNextTab = false -- 962
	return frame -- 963
end -- 885
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 966
	if allowWheel == nil then -- 966
		allowWheel = true -- 966
	end -- 966
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 967
	if (frame.click or frame.touchHeld) and hit >= 0 then -- 968
		return hit -- 969
	end -- 969
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 971
		return (selected + #boxes - 1) % #boxes -- 972
	end -- 972
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 974
		return (selected + 1) % #boxes -- 975
	end -- 975
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 977
end -- 966
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 980
	if safeUi == nil then -- 996
		safeUi = ZERO_SAFE_INSETS -- 996
	end -- 996
	self.time = self.time + dt -- 998
	if self.splashGuardT > 0 then -- 999
		self.splashGuardT = math.max( -- 1000
			0, -- 1000
			self.splashGuardT - math.min( -- 1000
				0.05, -- 1000
				math.max(0, dt) -- 1000
			) -- 1000
		) -- 1000
	end -- 1000
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 1002
	if screen ~= "splash" or splashDissolving then -- 1003
		local artW = math.max(w, h * 16 / 9) -- 1004
		local artH = artW * 9 / 16 -- 1005
		if not backdropArt:tryPlace( -- 1006
			"title_backdrop", -- 1006
			"menu_landscape", -- 1006
			w * 0.5, -- 1006
			(h - artH) * 0.5, -- 1006
			artW, -- 1006
			artH -- 1006
		) then -- 1006
			stage:drawMenuBackdrop( -- 1007
				bgDraw, -- 1007
				bgGlow, -- 1007
				w, -- 1007
				h, -- 1007
				self.time -- 1007
			) -- 1007
		end -- 1007
	end -- 1007
	local frame = self:readFrame(input, uiScale, safeUi) -- 1011
	w = w / uiScale -- 1012
	h = h / uiScale -- 1013
	if screen == "splash" then -- 1015
		return self:drawSplash( -- 1016
			dt, -- 1016
			frame, -- 1016
			uiDraw, -- 1016
			uiArt, -- 1016
			texts, -- 1016
			w, -- 1016
			h -- 1016
		) -- 1016
	end -- 1016
	if screen == "title" then -- 1018
		return self:drawTitle( -- 1019
			frame, -- 1019
			input, -- 1019
			uiDraw, -- 1019
			uiInkDraw, -- 1019
			uiArt, -- 1019
			uiGlow, -- 1019
			texts, -- 1019
			w, -- 1019
			h -- 1019
		) -- 1019
	end -- 1019
	if screen == "chapters" then -- 1021
		if self.unsavedExit ~= nil then -- 1022
			return self:drawUnsavedExit( -- 1023
				self.unsavedExit, -- 1023
				frame, -- 1023
				uiDraw, -- 1023
				uiInkDraw, -- 1023
				uiArt, -- 1023
				texts, -- 1023
				w, -- 1023
				h -- 1023
			) -- 1023
		end -- 1023
		return self:drawChapters( -- 1025
			frame, -- 1025
			uiDraw, -- 1025
			uiInkDraw, -- 1025
			uiArt, -- 1025
			uiGlow, -- 1025
			texts, -- 1025
			w, -- 1025
			h -- 1025
		) -- 1025
	end -- 1025
	if screen == "saves" then -- 1027
		return self:drawSavesPanel( -- 1028
			frame, -- 1028
			uiDraw, -- 1028
			uiInkDraw, -- 1028
			uiArt, -- 1028
			uiGlow, -- 1028
			texts, -- 1028
			w, -- 1028
			h, -- 1028
			false, -- 1028
			false -- 1028
		) -- 1028
	end -- 1028
	if screen == "settings" then -- 1030
		if self:drawPauseSettings( -- 1031
			frame, -- 1031
			input, -- 1031
			uiDraw, -- 1031
			uiInkDraw, -- 1031
			uiArt, -- 1031
			uiGlow, -- 1031
			texts, -- 1031
			w, -- 1031
			h -- 1031
		) then -- 1031
			return {type = "backTitle"} -- 1032
		end -- 1032
		return {type = "none"} -- 1034
	end -- 1034
	if screen == "epilogue" then -- 1036
		return self:drawEpilogue( -- 1037
			frame, -- 1037
			uiDraw, -- 1037
			uiInkDraw, -- 1037
			uiArt, -- 1037
			uiGlow, -- 1037
			texts, -- 1037
			w, -- 1037
			h -- 1037
		) -- 1037
	end -- 1037
	if screen == "history" then -- 1039
		return self:drawHistory( -- 1040
			frame, -- 1040
			uiDraw, -- 1040
			uiInkDraw, -- 1040
			uiArt, -- 1040
			uiGlow, -- 1040
			texts, -- 1040
			w, -- 1040
			h -- 1040
		) -- 1040
	end -- 1040
	return self:drawControls( -- 1042
		dt, -- 1042
		frame, -- 1042
		uiDraw, -- 1042
		uiInkDraw, -- 1042
		uiArt, -- 1042
		uiGlow, -- 1042
		texts, -- 1042
		w, -- 1042
		h, -- 1042
		"返回标题", -- 1042
		true -- 1042
	) -- 1042
end -- 980
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 1051
	local safeDt = math.min( -- 1060
		0.1, -- 1060
		math.max(0, dt) -- 1060
	) -- 1060
	self.splashTime = self.splashTime + safeDt -- 1061
	local t = self.splashTime -- 1062
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 1064
	if wantSkip or t >= 4.65 then -- 1065
		self.splashTime = 0 -- 1066
		if wantSkip then -- 1067
			self.splashGuardT = 0.18 -- 1068
		end -- 1068
		return {type = "splashDone"} -- 1070
	end -- 1070
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 1073
	local bgR = t < 2.2 and 13 or 11 -- 1074
	local bgG = t < 2.2 and 16 or 13 -- 1075
	local bgB = t < 2.2 and 24 or 19 -- 1076
	uiDraw:drawRect( -- 1077
		Rect(0, 0, w, h), -- 1077
		Color( -- 1077
			bgR, -- 1077
			bgG, -- 1077
			bgB, -- 1077
			math.floor(255 * fadeOutCurtain + 0.5) -- 1077
		) -- 1077
	) -- 1077
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 1079
		if localT <= 0 or localT >= endT then -- 1080
			return 0 -- 1080
		end -- 1080
		if localT < fadeIn then -- 1081
			local u = localT / fadeIn -- 1082
			return u * u * (3 - 2 * u) -- 1083
		end -- 1083
		if localT <= holdEnd then -- 1085
			return 1 -- 1085
		end -- 1085
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 1086
		return 1 - u * u * (3 - 2 * u) -- 1087
	end -- 1079
	if t < 2.2 then -- 1090
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 1091
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 1092
		local logoH = math.min(384, h * 0.54) * scaleBreath -- 1093
		if not uiArt:tryPlace( -- 1094
			"brand_team_logo", -- 1094
			"splash_team_logo", -- 1094
			w * 0.5, -- 1094
			h * 0.54, -- 1094
			logoH * 2, -- 1094
			logoH, -- 1094
			{opacity = alpha, layer = 2} -- 1094
		) then -- 1094
			texts:put( -- 1095
				"banner", -- 1095
				"OUTSIDER", -- 1095
				w * 0.5, -- 1095
				h * 0.52, -- 1095
				toColor(PALETTE.textBright), -- 1095
				0.5, -- 1095
				0.5, -- 1095
				"Center", -- 1095
				6, -- 1095
				alpha, -- 1095
				0 -- 1095
			) -- 1095
		end -- 1095
		texts:put( -- 1097
			"xs", -- 1097
			"Powered by Dora SSR", -- 1097
			w * 0.5, -- 1097
			58 + frame.safe.bottom * 0.4, -- 1097
			toColor(PALETTE.textDim), -- 1097
			0.5, -- 1097
			0.5, -- 1097
			"Center", -- 1097
			1.8, -- 1097
			alpha * 0.62, -- 1097
			0 -- 1097
		) -- 1097
	elseif t < 4.25 then -- 1098
		local localT = t - 2.2 -- 1099
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 1100
		local sway = math.sin(localT * 1.1) * 8 -- 1101
		drawMistCurve( -- 1102
			uiArt, -- 1102
			"splash_game_mist", -- 1102
			w * 0.5 + sway, -- 1102
			h * 0.46, -- 1102
			560, -- 1102
			110, -- 1102
			PALETTE.jadeMist, -- 1102
			0.16 * alpha, -- 1102
			1 -- 1102
		) -- 1102
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 1103
		local logoH = math.min(310, h * 0.44) * scaleBreath -- 1104
		if not uiArt:tryPlace( -- 1105
			"brand_game_logo_h", -- 1105
			"splash_game_logo", -- 1105
			w * 0.5, -- 1105
			h * 0.52, -- 1105
			logoH * 2.4, -- 1105
			logoH, -- 1105
			{opacity = alpha, layer = 2} -- 1105
		) then -- 1105
			texts:put( -- 1106
				"title", -- 1106
				"向西守望", -- 1106
				w * 0.5, -- 1106
				h * 0.52, -- 1106
				toColor(PALETTE.textBright), -- 1106
				0.5, -- 1106
				0.5, -- 1106
				"Center", -- 1106
				8, -- 1106
				alpha, -- 1106
				0 -- 1106
			) -- 1106
		end -- 1106
	end -- 1106
	if t >= 0.35 and t < 4.15 then -- 1110
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 1111
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 1112
		texts:put( -- 1113
			"xs", -- 1113
			skipText, -- 1113
			w - 48 - frame.safe.right * 0.6, -- 1113
			36 + frame.safe.bottom * 0.4, -- 1113
			toColor(PALETTE.textDim), -- 1113
			1, -- 1113
			0.5, -- 1113
			"Right", -- 1113
			1.4, -- 1113
			hintA, -- 1113
			0 -- 1113
		) -- 1113
	end -- 1113
	return {type = "none"} -- 1116
end -- 1051
function MenuRenderer.prototype.drawTitle(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1119
	fillHGradRect( -- 1130
		uiDraw, -- 1130
		0, -- 1130
		0, -- 1130
		w * 0.22 + frame.safe.left * 0.5, -- 1130
		h, -- 1130
		Color(9, 11, 18, 192), -- 1130
		Color(9, 11, 18, 116) -- 1130
	) -- 1130
	fillHGradRect( -- 1131
		uiDraw, -- 1131
		w * 0.22 + frame.safe.left * 0.5, -- 1131
		0, -- 1131
		w * 0.28, -- 1131
		h, -- 1131
		Color(9, 11, 18, 116), -- 1131
		Color(9, 11, 18, 0) -- 1131
	) -- 1131
	fillVGradRect( -- 1132
		uiDraw, -- 1132
		0, -- 1132
		0, -- 1132
		w, -- 1132
		78, -- 1132
		Color(8, 10, 16, 138), -- 1132
		Color(8, 10, 16, 0) -- 1132
	) -- 1132
	local extraH = math.max(0, h - 720) -- 1134
	local titleX = 148 + frame.safe.left * 0.6 -- 1135
	local topY = h - 104 - frame.safe.top * 0.4 -- 1136
	local charStep = 66 -- 1137
	local sway = math.sin(self.time * 0.7) * 5 -- 1138
	drawMistCurve( -- 1139
		uiArt, -- 1139
		"title_mist_wisp", -- 1139
		titleX + 86 + sway, -- 1139
		topY - 122, -- 1139
		340, -- 1139
		82, -- 1139
		PALETTE.jadeMist, -- 1139
		0.2, -- 1139
		-1 -- 1139
	) -- 1139
	uiArt:tryPlace( -- 1140
		"ink_petal_mist", -- 1140
		"title_petals", -- 1140
		titleX + 12, -- 1140
		topY - 102, -- 1140
		230, -- 1140
		210, -- 1140
		{ -- 1140
			color = toColor(PALETTE.inkMist), -- 1141
			opacity = 0.4, -- 1141
			layer = -1 -- 1141
		} -- 1141
	) -- 1141
	local placedBrandTitle = uiArt:tryPlace( -- 1145
		"brand_game_logo_v", -- 1145
		"title_brand_v", -- 1145
		titleX + 22, -- 1145
		topY - 106, -- 1145
		240, -- 1145
		304, -- 1145
		{opacity = 0.98, layer = 3} -- 1145
	) -- 1145
	if not placedBrandTitle then -- 1148
		uiArt:tryPlace( -- 1149
			"ink_vstream", -- 1149
			"title_vstream", -- 1149
			titleX - 48, -- 1149
			topY - 100, -- 1149
			34, -- 1149
			290, -- 1149
			{ -- 1149
				color = toColor(PALETTE.silkDim), -- 1150
				opacity = 0.48, -- 1150
				layer = 1 -- 1150
			} -- 1150
		) -- 1150
		local c = 0 -- 1152
		do -- 1152
			c = 0 -- 1153
			while c < #VERTICAL_TITLE do -- 1153
				texts:put( -- 1154
					"title", -- 1155
					VERTICAL_TITLE[c + 1], -- 1156
					titleX, -- 1157
					topY - c * charStep, -- 1158
					toColor(PALETTE.textBright), -- 1159
					0.5, -- 1160
					0.5, -- 1161
					"Center", -- 1162
					0, -- 1163
					0.98, -- 1164
					0.1, -- 1165
					Color(8, 10, 16, 210) -- 1166
				) -- 1166
				c = c + 1 -- 1153
			end -- 1153
		end -- 1153
		drawLoneSeal( -- 1169
			uiInkDraw, -- 1170
			uiArt, -- 1171
			texts, -- 1172
			"title_lone_seal", -- 1173
			titleX + 46, -- 1174
			topY - 3 * charStep + 8, -- 1175
			26, -- 1176
			52, -- 1177
			"守", -- 1178
			"望", -- 1179
			PALETTE.sealRed, -- 1180
			PALETTE.sealText, -- 1181
			0.94, -- 1182
			4 -- 1183
		) -- 1183
	end -- 1183
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 1188
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 1189
	local poemStep = 22 -- 1190
	local p = 0 -- 1191
	do -- 1191
		p = 0 -- 1192
		while p < #EPIGRAPH_RIGHT do -- 1192
			local ch = EPIGRAPH_RIGHT[p + 1] -- 1193
			if ch ~= "" then -- 1194
				texts:put( -- 1195
					"xs", -- 1195
					ch, -- 1195
					colRightX, -- 1195
					topY - 22 - p * poemStep, -- 1195
					toColor(PALETTE.textMid), -- 1195
					0.5, -- 1195
					0.5, -- 1195
					"Center", -- 1195
					0, -- 1195
					0.86, -- 1195
					0.08 -- 1195
				) -- 1195
			end -- 1195
			p = p + 1 -- 1192
		end -- 1192
	end -- 1192
	do -- 1192
		p = 0 -- 1198
		while p < #EPIGRAPH_LEFT do -- 1198
			texts:put( -- 1199
				"xs", -- 1199
				EPIGRAPH_LEFT[p + 1], -- 1199
				colLeftX, -- 1199
				topY - 68 - p * poemStep, -- 1199
				toColor(PALETTE.amberCore), -- 1199
				0.5, -- 1199
				0.5, -- 1199
				"Center", -- 1199
				0, -- 1199
				0.9, -- 1199
				0.08 -- 1199
			) -- 1199
			p = p + 1 -- 1198
		end -- 1198
	end -- 1198
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1203
		TITLE_ITEMS, -- 1205
		function(____, it) return it.id ~= "quit" end -- 1205
	) -- 1205
	local items = self.hasSession and ({ -- 1206
		{id = "continue", zh = "继续游戏"}, -- 1207
		table.unpack(baseItems) -- 1207
	}) or baseItems -- 1208
	if self.selected >= #items then -- 1209
		self.selected = 0 -- 1210
	end -- 1210
	local denseTitle = #items >= 6 -- 1212
	local veryDenseTitle = #items >= 7 -- 1213
	local menuX = 112 + frame.safe.left * 0.6 -- 1214
	local btnW = 280 -- 1215
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 1216
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 1217
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 1218
	local boxes = {} -- 1219
	local i = 0 -- 1220
	do -- 1220
		i = 0 -- 1221
		while i < #items do -- 1221
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 1222
			i = i + 1 -- 1221
		end -- 1221
	end -- 1221
	if not self.titleConfirmNewGame then -- 1225
		local prevTitleSel = self.selected -- 1226
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1227
		if self.selected ~= prevTitleSel then -- 1228
			self:emitSound("hover") -- 1229
		end -- 1229
	end -- 1229
	do -- 1229
		i = 0 -- 1233
		while i < #items do -- 1233
			local by = boxes[i + 1].y -- 1234
			local active = not self.titleConfirmNewGame and self.selected == i -- 1235
			local cy = by + btnH * 0.5 -- 1236
			local shiftX = active and 10 or 0 -- 1237
			if active then -- 1239
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1240
				drawSilkRibbon( -- 1241
					uiDraw, -- 1241
					uiArt, -- 1241
					"title_rib_red_" .. tostring(i), -- 1241
					menuX + 124, -- 1241
					cy, -- 1241
					290, -- 1241
					btnH, -- 1241
					PALETTE.rougeSoft, -- 1241
					0.52 * breathe, -- 1241
					0 -- 1241
				) -- 1241
				drawHairline( -- 1242
					uiInkDraw, -- 1242
					uiArt, -- 1242
					"title_rib_line_" .. tostring(i), -- 1242
					menuX + 114, -- 1242
					by + 4, -- 1242
					230, -- 1242
					PALETTE.silkLine, -- 1242
					0.42 * breathe, -- 1242
					false, -- 1242
					2 -- 1242
				) -- 1242
				drawBlossomDot( -- 1243
					uiInkDraw, -- 1243
					uiArt, -- 1243
					"title_dot_" .. tostring(i), -- 1243
					menuX + 14, -- 1243
					cy, -- 1243
					15, -- 1243
					PALETTE.rouge, -- 1243
					0.96, -- 1243
					4 -- 1243
				) -- 1243
				fillRadialGlow( -- 1244
					uiGlow, -- 1244
					menuX + 14, -- 1244
					cy, -- 1244
					22, -- 1244
					16, -- 1244
					toColor(PALETTE.rouge, 28 * breathe), -- 1244
					Color(182, 58, 56, 0), -- 1244
					10 -- 1244
				) -- 1244
			else -- 1244
				drawBlossomDot( -- 1246
					uiInkDraw, -- 1246
					uiArt, -- 1246
					"title_dot_" .. tostring(i), -- 1246
					menuX + 14, -- 1246
					cy, -- 1246
					8, -- 1246
					PALETTE.silkDim, -- 1246
					0.4, -- 1246
					3 -- 1246
				) -- 1246
			end -- 1246
			texts:put( -- 1249
				veryDenseTitle and "sm" or "md", -- 1250
				items[i + 1].zh, -- 1251
				menuX + 34 + shiftX, -- 1252
				cy, -- 1253
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1254
				0, -- 1255
				0.5, -- 1256
				"Left", -- 1257
				active and 4 or 2.6, -- 1258
				active and 1 or 0.88, -- 1259
				0.1 -- 1260
			) -- 1260
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1262
				texts:put( -- 1263
					"xs", -- 1264
					"· " .. self.sessionLabel, -- 1265
					menuX + 168 + shiftX, -- 1266
					cy, -- 1267
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1268
					0, -- 1269
					0.5, -- 1270
					"Left", -- 1271
					1.2, -- 1272
					active and 0.92 or 0.72, -- 1273
					0.08 -- 1274
				) -- 1274
			end -- 1274
			i = i + 1 -- 1233
		end -- 1233
	end -- 1233
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1279
	texts:put( -- 1280
		"xs", -- 1280
		titleHint, -- 1280
		menuX + 12, -- 1280
		34 + frame.safe.bottom * 0.45, -- 1280
		toColor(PALETTE.textDim), -- 1280
		0, -- 1280
		0.5, -- 1280
		"Left", -- 1280
		1.4, -- 1280
		0.88, -- 1280
		0.08 -- 1280
	) -- 1280
	local badgeRight = w - frame.safe.right * 0.5 -- 1283
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 1284
	fillHGradRect( -- 1285
		uiDraw, -- 1285
		badgeRight - 270, -- 1285
		0, -- 1285
		270 + frame.safe.right * 0.5, -- 1285
		86, -- 1285
		Color(8, 10, 16, 0), -- 1285
		Color(8, 10, 16, 204) -- 1285
	) -- 1285
	uiArt:tryPlace( -- 1286
		"brand_team_badge", -- 1286
		"title_team_badge", -- 1286
		badgeRight - 118, -- 1286
		badgeY, -- 1286
		168, -- 1286
		54, -- 1286
		{opacity = 0.95, layer = 3} -- 1286
	) -- 1286
	if self.titleConfirmNewGame then -- 1290
		local dlgRes = self:drawConfirmDialog( -- 1291
			frame, -- 1292
			uiDraw, -- 1293
			uiInkDraw, -- 1294
			uiArt, -- 1295
			texts, -- 1296
			w, -- 1297
			h, -- 1298
			"开启新旅程", -- 1299
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 1300
			"确认开始", -- 1301
			"取消返回", -- 1302
			self.titleConfirmSel, -- 1303
			function(sel) -- 1304
				self.titleConfirmSel = sel -- 1305
			end -- 1304
		) -- 1304
		if dlgRes == "confirm" then -- 1308
			self.titleConfirmNewGame = false -- 1309
			self:emitSound("start") -- 1310
			self:resetInput() -- 1311
			return {type = "start"} -- 1312
		end -- 1312
		if dlgRes == "cancel" then -- 1314
			self.titleConfirmNewGame = false -- 1315
			self:emitSound("back") -- 1316
			self:resetInput() -- 1317
		end -- 1317
		return {type = "none"} -- 1319
	end -- 1319
	if self.titleTutorialPrompt then -- 1322
		return self:drawFirstStartTutorialPrompt( -- 1323
			frame, -- 1323
			input, -- 1323
			uiDraw, -- 1323
			uiInkDraw, -- 1323
			uiArt, -- 1323
			uiGlow, -- 1323
			texts, -- 1323
			w, -- 1323
			h -- 1323
		) -- 1323
	end -- 1323
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1326
	if hit >= 0 or frame.keys.confirm then -- 1327
		local idx = hit >= 0 and hit or self.selected -- 1328
		local id = items[idx + 1].id -- 1329
		if id == "continue" then -- 1330
			self:emitSound("start") -- 1330
			return {type = "continue"} -- 1330
		end -- 1330
		if id == "start" then -- 1331
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1332
				self.titleConfirmNewGame = true -- 1333
				self.titleConfirmSel = 1 -- 1334
				self:emitSound("confirm") -- 1335
				self:resetInput() -- 1336
				return {type = "none"} -- 1337
			end -- 1337
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then -- 1339
				self.titleTutorialPrompt = true -- 1340
				self.titleTutorialSel = 0 -- 1341
				self:emitSound("confirm") -- 1342
				self:resetInput() -- 1343
				return {type = "none"} -- 1344
			end -- 1344
			self:emitSound("start") -- 1346
			return {type = "start"} -- 1347
		end -- 1347
		if id == "chapters" then -- 1349
			self:emitSound("confirm") -- 1349
			return {type = "openChapters"} -- 1349
		end -- 1349
		if id == "saves" then -- 1350
			self:openSaves(false) -- 1351
			self:emitSound("confirm") -- 1352
			return {type = "openSaves"} -- 1353
		end -- 1353
		if id == "settings" then -- 1355
			self:openSettings() -- 1356
			self:emitSound("confirm") -- 1357
			return {type = "openSettings"} -- 1358
		end -- 1358
		if id == "quit" then -- 1360
			self:emitSound("back") -- 1360
			return {type = "quit"} -- 1360
		end -- 1360
		self.tutorialBook:reset(frame.mode) -- 1361
		self.controlsTab = self.tutorialBook.modeTab -- 1362
		self.controlsTabManual = false -- 1363
		self:emitSound("confirm") -- 1364
		return {type = "openControls"} -- 1365
	end -- 1365
	return {type = "none"} -- 1367
end -- 1119
function MenuRenderer.prototype.drawFirstStartTutorialPrompt(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1371
	if frame.back or frame.rightClick then -- 1382
		self.titleTutorialPrompt = false -- 1383
		self:emitSound("back") -- 1384
		self:resetInput() -- 1385
		return {type = "none"} -- 1386
	end -- 1386
	local dlgW = math.min(620, w - 96) -- 1388
	local dlgH = 278 -- 1389
	local dlgX = (w - dlgW) * 0.5 -- 1390
	local dlgY = (h - dlgH) * 0.5 -- 1391
	local btnW = dlgW - 88 -- 1392
	local btnH = 40 -- 1393
	local btnGap = 10 -- 1394
	local btnX = dlgX + 44 -- 1395
	local firstBtnY = dlgY + 124 -- 1396
	local boxes = { -- 1397
		Rect(btnX, firstBtnY, btnW, btnH), -- 1398
		Rect(btnX, firstBtnY - (btnH + btnGap), btnW, btnH), -- 1399
		Rect(btnX, firstBtnY - (btnH + btnGap) * 2, btnW, btnH) -- 1400
	} -- 1400
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1403
	local cur = self.titleTutorialSel -- 1404
	if frame.click and hit >= 0 then -- 1405
		cur = hit -- 1406
	elseif frame.keys.up or frame.keys.left or frame.wheelY > 0.25 then -- 1407
		cur = (cur + 2) % 3 -- 1408
	elseif frame.keys.down or frame.keys.right or frame.wheelY < -0.25 then -- 1409
		cur = (cur + 1) % 3 -- 1410
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1411
		cur = hit -- 1412
	end -- 1412
	if cur ~= self.titleTutorialSel then -- 1414
		self.titleTutorialSel = cur -- 1415
		self:emitSound("hover") -- 1416
	end -- 1416
	uiDraw:drawRect( -- 1419
		Rect(0, 0, w, h), -- 1419
		Color(6, 8, 14, 194) -- 1419
	) -- 1419
	uiDraw:drawRect( -- 1420
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1420
		Color(14, 18, 28, 246) -- 1420
	) -- 1420
	drawFiligreeCorners( -- 1421
		uiInkDraw, -- 1421
		uiArt, -- 1421
		"tut_prompt_frame", -- 1421
		dlgX, -- 1421
		dlgY, -- 1421
		dlgW, -- 1421
		dlgH, -- 1421
		PALETTE.amberCore, -- 1421
		0.85, -- 1421
		28, -- 1421
		true, -- 1421
		5 -- 1421
	) -- 1421
	texts:put( -- 1422
		"lg", -- 1422
		"初次启程 · 先熟悉操控与玩法？", -- 1422
		w * 0.5, -- 1422
		dlgY + dlgH - 38, -- 1422
		toColor(PALETTE.textBright), -- 1422
		0.5, -- 1422
		0.5, -- 1422
		"Center", -- 1422
		2.2, -- 1422
		0.98, -- 1422
		0.1 -- 1422
	) -- 1422
	drawHairline( -- 1423
		uiInkDraw, -- 1423
		uiArt, -- 1423
		"tut_prompt_div", -- 1423
		w * 0.5, -- 1423
		dlgY + dlgH - 64, -- 1423
		dlgW - 88, -- 1423
		PALETTE.silkDim, -- 1423
		0.58, -- 1423
		true, -- 1423
		4 -- 1423
	) -- 1423
	texts:put( -- 1424
		"xs", -- 1424
		"实战演练约 1 分钟，不留存档；随时可在标题页「新手教程」重看。", -- 1424
		w * 0.5, -- 1424
		dlgY + dlgH - 86, -- 1424
		toColor(PALETTE.textMid), -- 1424
		0.5, -- 1424
		0.5, -- 1424
		"Center", -- 1424
		0.5, -- 1424
		0.92, -- 1424
		0.08 -- 1424
	) -- 1424
	local options = {{label = "进入新手演练（1 分钟上手 · 推荐）", accent = PALETTE.rouge, primary = true}, {label = "先看 4 页动态图解", accent = PALETTE.amberCore}, {label = "直接进入正篇", accent = PALETTE.silkLine}} -- 1426
	local bi = 0 -- 1431
	do -- 1431
		bi = 0 -- 1432
		while bi < 3 do -- 1432
			local bx = boxes[bi + 1] -- 1433
			local opt = options[bi + 1] -- 1434
			local isSel = cur == bi -- 1435
			if isSel and opt.primary then -- 1436
				fillRadialGlow( -- 1437
					uiGlow, -- 1437
					bx.x + bx.width * 0.5, -- 1437
					bx.y + bx.height * 0.5, -- 1437
					bx.width * 0.48, -- 1437
					28, -- 1437
					toColor(PALETTE.rouge, 52), -- 1437
					Color(182, 58, 56, 0), -- 1437
					12 -- 1437
				) -- 1437
			end -- 1437
			local fillCol = isSel and (opt.primary and toColor(PALETTE.rougeSoft, 210) or Color(28, 36, 52, 224)) or Color(18, 22, 32, 175) -- 1439
			uiInkDraw:drawRect( -- 1442
				bx, -- 1442
				fillCol, -- 1442
				isSel and 1.3 or 0.85, -- 1442
				toColor(isSel and opt.accent or PALETTE.silkDim, isSel and 235 or 140) -- 1442
			) -- 1442
			texts:put( -- 1443
				"sm", -- 1444
				opt.label, -- 1445
				bx.x + bx.width * 0.5, -- 1446
				bx.y + bx.height * 0.5, -- 1447
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 1448
				0.5, -- 1449
				0.5, -- 1450
				"Center", -- 1451
				1.4, -- 1452
				isSel and 1 or 0.86, -- 1453
				0.08 -- 1454
			) -- 1454
			bi = bi + 1 -- 1432
		end -- 1432
	end -- 1432
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1458
		self.titleTutorialPrompt = false -- 1459
		input.settings.tutorialPrompted = true -- 1460
		saveControlSettings(input.settings) -- 1461
		self:resetInput() -- 1462
		if cur == 0 then -- 1463
			self:emitSound("start") -- 1464
			return {type = "startTutorial"} -- 1465
		end -- 1465
		if cur == 1 then -- 1467
			self.tutorialBook:reset(frame.mode) -- 1468
			self.controlsTab = self.tutorialBook.modeTab -- 1469
			self.controlsTabManual = false -- 1470
			self:emitSound("confirm") -- 1471
			return {type = "openControls"} -- 1472
		end -- 1472
		self:emitSound("start") -- 1474
		return {type = "start"} -- 1475
	end -- 1475
	return {type = "none"} -- 1477
end -- 1371
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected, subMessage) -- 1481
	if frame.back or frame.rightClick then -- 1497
		return "cancel" -- 1498
	end -- 1498
	local hasSub = subMessage ~= nil and subMessage ~= "" -- 1500
	local dlgW = math.min(540, w - 120) -- 1501
	local dlgH = hasSub and 248 or 224 -- 1502
	local dlgX = (w - dlgW) * 0.5 -- 1503
	local dlgY = (h - dlgH) * 0.5 -- 1504
	local btnW = 166 -- 1505
	local btnH = 40 -- 1506
	local btnGap = 28 -- 1507
	local btnY = dlgY + 28 -- 1508
	local btn0X = w * 0.5 - btnW - btnGap * 0.5 -- 1509
	local btn1X = w * 0.5 + btnGap * 0.5 -- 1510
	local boxes = { -- 1511
		Rect(btn0X, btnY, btnW, btnH), -- 1511
		Rect(btn1X, btnY, btnW, btnH) -- 1511
	} -- 1511
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1513
	local cur = selected -- 1514
	if frame.click and hit >= 0 then -- 1515
		cur = hit -- 1516
	elseif frame.keys.left or frame.keys.up then -- 1517
		cur = 0 -- 1518
	elseif frame.keys.right or frame.keys.down then -- 1519
		cur = 1 -- 1520
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1521
		cur = hit -- 1522
	end -- 1522
	if cur ~= selected then -- 1524
		setSelected(cur) -- 1525
		self:emitSound("hover") -- 1526
	end -- 1526
	uiDraw:drawRect( -- 1529
		Rect(0, 0, w, h), -- 1529
		Color(6, 8, 14, 186) -- 1529
	) -- 1529
	uiDraw:drawRect( -- 1530
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1530
		Color(14, 17, 26, 244) -- 1530
	) -- 1530
	drawFiligreeCorners( -- 1531
		uiInkDraw, -- 1531
		uiArt, -- 1531
		"confirm_dlg_frame", -- 1531
		dlgX, -- 1531
		dlgY, -- 1531
		dlgW, -- 1531
		dlgH, -- 1531
		PALETTE.silkLine, -- 1531
		0.85, -- 1531
		28, -- 1531
		true, -- 1531
		5 -- 1531
	) -- 1531
	texts:put( -- 1532
		"lg", -- 1532
		heading, -- 1532
		w * 0.5, -- 1532
		dlgY + dlgH - 44, -- 1532
		toColor(PALETTE.textBright), -- 1532
		0.5, -- 1532
		0.5, -- 1532
		"Center", -- 1532
		3, -- 1532
		0.98, -- 1532
		0.1 -- 1532
	) -- 1532
	drawHairline( -- 1533
		uiInkDraw, -- 1533
		uiArt, -- 1533
		"confirm_dlg_div", -- 1533
		w * 0.5, -- 1533
		dlgY + dlgH - 72, -- 1533
		dlgW - 84, -- 1533
		PALETTE.silkDim, -- 1533
		0.56, -- 1533
		true, -- 1533
		4 -- 1533
	) -- 1533
	if hasSub then -- 1534
		texts:put( -- 1535
			"sm", -- 1535
			message, -- 1535
			w * 0.5, -- 1535
			dlgY + dlgH - 104, -- 1535
			toColor(PALETTE.textBright), -- 1535
			0.5, -- 1535
			0.5, -- 1535
			"Center", -- 1535
			0.8, -- 1535
			0.96, -- 1535
			0.08 -- 1535
		) -- 1535
		texts:put( -- 1536
			"xs", -- 1536
			subMessage, -- 1536
			w * 0.5, -- 1536
			dlgY + dlgH - 136, -- 1536
			toColor(PALETTE.textDim), -- 1536
			0.5, -- 1536
			0.5, -- 1536
			"Center", -- 1536
			0.6, -- 1536
			0.9, -- 1536
			0.08 -- 1536
		) -- 1536
	else -- 1536
		texts:put( -- 1538
			"sm", -- 1538
			message, -- 1538
			w * 0.5, -- 1538
			dlgY + dlgH - 110, -- 1538
			toColor(PALETTE.textMid), -- 1538
			0.5, -- 1538
			0.5, -- 1538
			"Center", -- 1538
			0.8, -- 1538
			0.94, -- 1538
			0.08 -- 1538
		) -- 1538
	end -- 1538
	local labels = {confirmLabel, cancelLabel} -- 1541
	local bi = 0 -- 1542
	do -- 1542
		bi = 0 -- 1543
		while bi < 2 do -- 1543
			local bx = boxes[bi + 1] -- 1544
			local isSel = cur == bi -- 1545
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 1546
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1549
			uiInkDraw:drawRect( -- 1552
				bx, -- 1552
				fillCol, -- 1552
				1.1, -- 1552
				toColor(borderCol, isSel and 235 or 145) -- 1552
			) -- 1552
			texts:put( -- 1553
				"sm", -- 1554
				labels[bi + 1], -- 1555
				bx.x + bx.width * 0.5, -- 1556
				bx.y + bx.height * 0.5, -- 1557
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 1558
				0.5, -- 1559
				0.5, -- 1560
				"Center", -- 1561
				2, -- 1562
				isSel and 1 or 0.84, -- 1563
				0.08 -- 1564
			) -- 1564
			bi = bi + 1 -- 1543
		end -- 1543
	end -- 1543
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1568
		return cur == 0 and "confirm" or "cancel" -- 1569
	end -- 1569
	return "none" -- 1571
end -- 1481
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 1574
	local label = "仍要返回标题" -- 1578
	if action.type == "quit" then -- 1579
		label = "仍要退出" -- 1579
	end -- 1579
	if action.type == "jump" then -- 1580
		label = "仍要进入章节" -- 1580
	end -- 1580
	local decision = self:drawConfirmDialog( -- 1581
		frame, -- 1582
		uiDraw, -- 1582
		uiInkDraw, -- 1582
		uiArt, -- 1582
		texts, -- 1582
		w, -- 1582
		h, -- 1582
		"自动存档失败", -- 1583
		"现在离开会丢失上次存档后的进度。", -- 1583
		label, -- 1583
		"留在游戏", -- 1583
		self.unsavedExitSel, -- 1584
		function(sel) -- 1584
			self.unsavedExitSel = sel -- 1584
		end -- 1584
	) -- 1584
	if decision ~= "none" then -- 1586
		self.unsavedExit = nil -- 1587
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 1588
		self:resetInput() -- 1589
	end -- 1589
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 1591
end -- 1574
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 1595
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 1607
	if #self.saveSlots == 0 then -- 1608
		self:refreshSaveSlots() -- 1609
	end -- 1609
	local slots = self.saveSlots -- 1611
	if self.saveSelected >= #slots then -- 1612
		self.saveSelected = 0 -- 1613
	end -- 1613
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 1616
		self:emitSound("back") -- 1617
		return backAction -- 1618
	end -- 1618
	uiDraw:drawRect( -- 1621
		Rect(0, 0, w, h), -- 1621
		Color(10, 12, 19, 208) -- 1621
	) -- 1621
	local target = getActiveTarget() -- 1623
	local ____opt_6 = getReleaseConfig() -- 1624
	local isPortableSave = (____opt_6 and ____opt_6.saveLayout) == "portable" -- 1624
	local marginX = math.max( -- 1625
		96, -- 1625
		56 + math.max(frame.safe.left, frame.safe.right) -- 1625
	) -- 1625
	local topHeadY = h - 58 - frame.safe.top * 0.35 -- 1626
	texts:put( -- 1627
		"lg", -- 1627
		fromPause and "存取档案" or "读取存档", -- 1627
		marginX, -- 1627
		topHeadY, -- 1627
		toColor(PALETTE.textBright), -- 1627
		0, -- 1627
		0.5, -- 1627
		"Left", -- 1627
		4, -- 1627
		0.98, -- 1627
		0.1 -- 1627
	) -- 1627
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or (isPortableSave and "便携目录 saves/ · 支持自动存档与三处独立槽位" or "本机存档 · 支持自动存档与三处独立槽位") -- 1628
	texts:put( -- 1633
		"xs", -- 1633
		subDesc, -- 1633
		marginX + 168, -- 1633
		topHeadY - 2, -- 1633
		toColor(PALETTE.amberCore), -- 1633
		0, -- 1633
		0.5, -- 1633
		"Left", -- 1633
		1.2, -- 1633
		0.86, -- 1633
		0.08 -- 1633
	) -- 1633
	drawHairline( -- 1634
		uiInkDraw, -- 1634
		uiArt, -- 1634
		"saves_top_line", -- 1634
		w * 0.5, -- 1634
		topHeadY - 30, -- 1634
		w - marginX * 2, -- 1634
		PALETTE.silkDim, -- 1634
		0.6, -- 1634
		true, -- 1634
		2 -- 1634
	) -- 1634
	local panelW = math.min(880, w - marginX * 2) -- 1636
	local panelX = (w - panelW) * 0.5 -- 1637
	local cardH = 92 -- 1638
	local cardGap = 16 -- 1639
	local firstTop = topHeadY - 58 -- 1640
	local cardBoxes = {} -- 1641
	local i = 0 -- 1642
	do -- 1642
		i = 0 -- 1643
		while i < #slots do -- 1643
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 1644
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 1645
			i = i + 1 -- 1643
		end -- 1643
	end -- 1643
	local function actionsForSlot(slot) -- 1648
		local acts = {} -- 1649
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 1650
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 1651
		end -- 1651
		if slot.exists then -- 1653
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 1654
		end -- 1654
		if slot.status ~= "missing" then -- 1656
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 1657
		end -- 1657
		return acts -- 1659
	end -- 1648
	if self.saveConfirmKind == "" then -- 1662
		local prevSel = self.saveSelected -- 1663
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 1664
		if self.saveSelected ~= prevSel then -- 1665
			self.saveActionSelected = 0 -- 1666
			self:emitSound("hover") -- 1667
		end -- 1667
	end -- 1667
	local function slotTitleOf(id) -- 1671
		if id == "auto" then -- 1672
			return "自动存档" -- 1672
		end -- 1672
		if id == 1 then -- 1673
			return "档案一" -- 1673
		end -- 1673
		if id == 2 then -- 1674
			return "档案二" -- 1674
		end -- 1674
		return "档案三" -- 1675
	end -- 1671
	local activeActionBoxes = {} -- 1678
	local activeActions = {} -- 1679
	do -- 1679
		i = 0 -- 1681
		while i < #slots do -- 1681
			local slot = slots[i + 1] -- 1682
			local box = cardBoxes[i + 1] -- 1683
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 1684
			local acts = actionsForSlot(slot) -- 1685
			if self.saveSelected == i then -- 1686
				activeActions = acts -- 1687
				if self.saveActionSelected >= #acts then -- 1688
					self.saveActionSelected = 0 -- 1689
				end -- 1689
			end -- 1689
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 1693
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 1694
			uiInkDraw:drawRect( -- 1695
				box, -- 1695
				cardBg, -- 1695
				active and 1.3 or 0.8, -- 1695
				toColor(cardBorder, active and 225 or 120) -- 1695
			) -- 1695
			if active then -- 1696
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1697
				drawSilkRibbon( -- 1698
					uiDraw, -- 1698
					uiArt, -- 1698
					"save_rib_" .. tostring(i), -- 1698
					panelX + panelW * 0.5, -- 1698
					box.y + box.height * 0.5, -- 1698
					panelW + 10, -- 1698
					box.height - 6, -- 1698
					PALETTE.rougeSoft, -- 1698
					0.24 * breathe, -- 1698
					0 -- 1698
				) -- 1698
				drawBlossomDot( -- 1699
					uiInkDraw, -- 1699
					uiArt, -- 1699
					"save_dot_" .. tostring(i), -- 1699
					box.x + 22, -- 1699
					box.y + box.height - 28, -- 1699
					13, -- 1699
					PALETTE.rouge, -- 1699
					0.96, -- 1699
					4 -- 1699
				) -- 1699
				fillRadialGlow( -- 1700
					uiGlow, -- 1700
					box.x + 22, -- 1700
					box.y + box.height - 28, -- 1700
					18, -- 1700
					14, -- 1700
					toColor(PALETTE.rouge, 24 * breathe), -- 1700
					Color(182, 58, 56, 0), -- 1700
					10 -- 1700
				) -- 1700
			else -- 1700
				drawBlossomDot( -- 1702
					uiInkDraw, -- 1702
					uiArt, -- 1702
					"save_dot_" .. tostring(i), -- 1702
					box.x + 22, -- 1702
					box.y + box.height - 28, -- 1702
					7, -- 1702
					PALETTE.silkDim, -- 1702
					0.48, -- 1702
					3 -- 1702
				) -- 1702
			end -- 1702
			local titleX = box.x + 44 -- 1705
			local titleY = box.y + box.height - 28 -- 1706
			texts:put( -- 1707
				"md", -- 1707
				slotTitleOf(slot.id), -- 1707
				titleX, -- 1707
				titleY, -- 1707
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1707
				0, -- 1707
				0.5, -- 1707
				"Left", -- 1707
				2.2, -- 1707
				active and 1 or 0.88, -- 1707
				0.08 -- 1707
			) -- 1707
			if slot.exists then -- 1709
				local rt = themeOf(slot.roomKey) -- 1710
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 1711
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 1712
				texts:put( -- 1713
					"sm", -- 1713
					chapTag, -- 1713
					titleX + 118, -- 1713
					titleY, -- 1713
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 1713
					0, -- 1713
					0.5, -- 1713
					"Left", -- 1713
					1.4, -- 1713
					0.94, -- 1713
					0.08 -- 1713
				) -- 1713
				local parts = {} -- 1715
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 1716
				local dur = formatPlayDuration(slot.playSeconds) -- 1717
				if dur ~= "" then -- 1718
					parts[#parts + 1] = "时长 " .. dur -- 1719
				end -- 1719
				local savedStr = formatSavedAt(slot.savedAt) -- 1721
				if savedStr ~= "" then -- 1722
					parts[#parts + 1] = "保存于 " .. savedStr -- 1723
				end -- 1723
				if slot.recovered then -- 1725
					parts[#parts + 1] = "备份恢复" -- 1726
				end -- 1726
				texts:put( -- 1728
					"xs", -- 1728
					table.concat(parts, "   ·   "), -- 1728
					titleX, -- 1728
					box.y + 26, -- 1728
					toColor(PALETTE.textDim), -- 1728
					0, -- 1728
					0.5, -- 1728
					"Left", -- 1728
					0.8, -- 1728
					0.88, -- 1728
					0.08 -- 1728
				) -- 1728
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 1729
				texts:put( -- 1730
					"sm", -- 1730
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 1730
					titleX + 118, -- 1730
					titleY, -- 1730
					toColor(PALETTE.rouge), -- 1730
					0, -- 1730
					0.5, -- 1730
					"Left", -- 1730
					1.4, -- 1730
					0.94, -- 1730
					0.08 -- 1730
				) -- 1730
				texts:put( -- 1731
					"xs", -- 1731
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 1731
					titleX, -- 1731
					box.y + 26, -- 1731
					toColor(PALETTE.textDim), -- 1731
					0, -- 1731
					0.5, -- 1731
					"Left", -- 1731
					0.8, -- 1731
					0.82, -- 1731
					0.08 -- 1731
				) -- 1731
			else -- 1731
				texts:put( -- 1733
					"sm", -- 1733
					"空档", -- 1733
					titleX + 118, -- 1733
					titleY, -- 1733
					toColor(PALETTE.textDim), -- 1733
					0, -- 1733
					0.5, -- 1733
					"Left", -- 1733
					1.4, -- 1733
					0.72, -- 1733
					0.08 -- 1733
				) -- 1733
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and "轻触右侧「存入此档」保存当前进度" or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 或点右侧「存入此档」保存进度" or "按回车或点击右侧「存入此档」保存当前进度")) or "游玩中可在暂歇菜单手动保存") -- 1734
				texts:put( -- 1743
					"xs", -- 1743
					emptyTip, -- 1743
					titleX, -- 1743
					box.y + 26, -- 1743
					toColor(PALETTE.textDim), -- 1743
					0, -- 1743
					0.5, -- 1743
					"Left", -- 1743
					0.8, -- 1743
					0.7, -- 1743
					0.08 -- 1743
				) -- 1743
			end -- 1743
			local touchBtn = frame.mode == "touch" -- 1747
			local btnW = touchBtn and 102 or 88 -- 1748
			local btnH = touchBtn and 38 or 30 -- 1749
			local btnGap = touchBtn and 10 or 8 -- 1750
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 1751
			local actStartX = box.x + box.width - 18 - totalActW -- 1752
			local actY = box.y + (box.height - btnH) * 0.5 -- 1753
			local rowBtnBoxes = {} -- 1754
			local ai = 0 -- 1755
			do -- 1755
				ai = 0 -- 1756
				while ai < #acts do -- 1756
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH) -- 1757
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 1758
					local btnFocused = active and self.saveActionSelected == ai -- 1759
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 1760
					local highlight = btnFocused or btnHover -- 1761
					local isDel = acts[ai + 1].id == "delete" -- 1762
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 1763
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1766
					uiInkDraw:drawRect( -- 1769
						bx, -- 1769
						bg, -- 1769
						1, -- 1769
						toColor(bd, highlight and 235 or 135) -- 1769
					) -- 1769
					texts:put( -- 1770
						"xs", -- 1771
						acts[ai + 1].zh, -- 1772
						bx.x + bx.width * 0.5, -- 1773
						bx.y + bx.height * 0.5, -- 1774
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 1775
						0.5, -- 1776
						0.5, -- 1777
						"Center", -- 1778
						0.8, -- 1779
						highlight and 1 or 0.86, -- 1780
						0.08 -- 1781
					) -- 1781
					ai = ai + 1 -- 1756
				end -- 1756
			end -- 1756
			if self.saveSelected == i then -- 1784
				activeActionBoxes = rowBtnBoxes -- 1785
			end -- 1785
			i = i + 1 -- 1681
		end -- 1681
	end -- 1681
	local backX = marginX -- 1789
	local backY = 38 + frame.safe.bottom * 0.45 -- 1790
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 1791
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 1792
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 1793
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 1796
	drawSilkKeycap( -- 1797
		uiInkDraw, -- 1797
		texts, -- 1797
		backX, -- 1797
		backY + 4, -- 1797
		savesKeyW, -- 1797
		24, -- 1797
		savesBackKey, -- 1797
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1797
		0.92, -- 1797
		backHover -- 1797
	) -- 1797
	texts:put( -- 1798
		"sm", -- 1798
		fromPause and "返回暂停" or "返回标题", -- 1798
		backX + savesKeyW + 12, -- 1798
		backY + 16, -- 1798
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1798
		0, -- 1798
		0.5, -- 1798
		"Left", -- 1798
		1.8, -- 1798
		0.9, -- 1798
		0.08 -- 1798
	) -- 1798
	local savesRightHint = frame.mode == "touch" and "轻触槽位或右侧按钮操作" or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 1799
	texts:put( -- 1804
		"xs", -- 1804
		savesRightHint, -- 1804
		w - marginX, -- 1804
		backY + 16, -- 1804
		toColor(PALETTE.textDim), -- 1804
		1, -- 1804
		0.5, -- 1804
		"Right", -- 1804
		1.2, -- 1804
		0.78, -- 1804
		0.08 -- 1804
	) -- 1804
	if self.saveConfirmKind ~= "" then -- 1806
		local isDel = self.saveConfirmKind == "delete" -- 1807
		local dlgRes = self:drawConfirmDialog( -- 1808
			frame, -- 1809
			uiDraw, -- 1810
			uiInkDraw, -- 1811
			uiArt, -- 1812
			texts, -- 1813
			w, -- 1814
			h, -- 1815
			isDel and "删除存档" or "覆盖存档", -- 1816
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 1817
			isDel and "确认删除" or "确认覆盖", -- 1820
			"取消", -- 1821
			self.saveConfirmSel, -- 1822
			function(sel) -- 1823
				self.saveConfirmSel = sel -- 1824
			end -- 1823
		) -- 1823
		if dlgRes == "confirm" then -- 1827
			local kind = self.saveConfirmKind -- 1828
			local slotId = self.saveConfirmSlot -- 1829
			self.saveConfirmKind = "" -- 1830
			self:resetInput() -- 1831
			self:emitSound(kind == "delete" and "back" or "confirm") -- 1832
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 1833
		end -- 1833
		if dlgRes == "cancel" then -- 1835
			self.saveConfirmKind = "" -- 1836
			self:emitSound("back") -- 1837
			self:resetInput() -- 1838
		end -- 1838
		return {type = "none"} -- 1840
	end -- 1840
	if frame.click and backHover then -- 1843
		self:emitSound("back") -- 1844
		return backAction -- 1845
	end -- 1845
	if #activeActions > 0 then -- 1848
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 1849
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 1850
			self.saveActionSelected = hitAct -- 1851
			self:emitSound("hover") -- 1852
		end -- 1852
		if frame.keys.left then -- 1854
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 1855
			self:emitSound("hover") -- 1856
		elseif frame.keys.right then -- 1857
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 1858
			self:emitSound("hover") -- 1859
		end -- 1859
		local triggerIdx = -1 -- 1862
		if frame.click and hitAct >= 0 then -- 1863
			self.saveActionSelected = hitAct -- 1864
			triggerIdx = hitAct -- 1865
		elseif frame.keys.confirm then -- 1866
			triggerIdx = self.saveActionSelected -- 1867
		end -- 1867
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 1870
			local chosen = activeActions[triggerIdx + 1] -- 1871
			local slot = slots[self.saveSelected + 1] -- 1872
			if chosen.id == "load" then -- 1873
				self:emitSound("start") -- 1874
				self:resetInput() -- 1875
				return {type = "loadSlot", slot = slot.id} -- 1876
			end -- 1876
			if chosen.id == "save" then -- 1878
				if slot.status ~= "missing" then -- 1879
					self.saveConfirmKind = "overwrite" -- 1880
					self.saveConfirmSlot = slot.id -- 1881
					self.saveConfirmSel = 1 -- 1882
					self:emitSound("confirm") -- 1883
					self:resetInput() -- 1884
					return {type = "none"} -- 1885
				end -- 1885
				self:emitSound("confirm") -- 1887
				self:resetInput() -- 1888
				return {type = "saveSlot", slot = slot.id} -- 1889
			end -- 1889
			if chosen.id == "delete" then -- 1891
				self.saveConfirmKind = "delete" -- 1892
				self.saveConfirmSlot = slot.id -- 1893
				self.saveConfirmSel = 1 -- 1894
				self:emitSound("confirm") -- 1895
				self:resetInput() -- 1896
				return {type = "none"} -- 1897
			end -- 1897
		end -- 1897
	end -- 1897
	return {type = "none"} -- 1902
end -- 1595
function MenuRenderer.prototype.navigateChapter(self, cur, keys) -- 1905
	local entry = CHAPTERS[cur + 1] -- 1906
	if entry == nil then -- 1907
		return 0 -- 1908
	end -- 1908
	if keys.left then -- 1910
		if cur == COMMON_START then -- 1911
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 1912
				return MUSEUM_CHAPTER_IDX -- 1913
			end -- 1913
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 1915
		end -- 1915
		if cur == SOLDIER_START or cur == CHILD_START then -- 1917
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 1918
		end -- 1918
		if cur == MUSEUM_CHAPTER_IDX then -- 1920
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 1921
		end -- 1921
		return math.max(0, cur - 1) -- 1923
	end -- 1923
	if keys.right then -- 1925
		if cur == GATE_CHAPTER_IDX then -- 1926
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 1927
				return CHILD_START -- 1928
			end -- 1928
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 1930
		end -- 1930
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 1932
			self.lastEndingSelected = cur -- 1933
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 1934
		end -- 1934
		if cur == MUSEUM_CHAPTER_IDX then -- 1936
			return COMMON_START -- 1937
		end -- 1937
		return math.min(#CHAPTERS - 1, cur + 1) -- 1939
	end -- 1939
	if keys.down then -- 1941
		if entry.track == "common" then -- 1942
			local next = nearestOnTrack("soldier", entry.col) -- 1943
			return next >= 0 and next or cur -- 1944
		end -- 1944
		if entry.track == "soldier" then -- 1946
			local next = nearestOnTrack("child", entry.col) -- 1947
			return next >= 0 and next or cur -- 1948
		end -- 1948
		if entry.track == "extra" and CHILD_END_IDX >= 0 then -- 1950
			return CHILD_END_IDX -- 1951
		end -- 1951
		return cur -- 1953
	end -- 1953
	if keys.up then -- 1955
		if entry.track == "child" then -- 1956
			local next = nearestOnTrack("soldier", entry.col) -- 1957
			return next >= 0 and next or cur -- 1958
		end -- 1958
		if entry.track == "soldier" then -- 1960
			local next = nearestOnTrack("common", entry.col) -- 1961
			return next >= 0 and next or cur -- 1962
		end -- 1962
		if entry.track == "extra" and SOLDIER_END_IDX >= 0 then -- 1964
			return SOLDIER_END_IDX -- 1965
		end -- 1965
		return cur -- 1967
	end -- 1967
	return cur -- 1969
end -- 1905
function MenuRenderer.prototype.isSessionChapter(self, entry) -- 1972
	if not self.hasSession or self.sessionRoomKey == "" or entry.room.key ~= self.sessionRoomKey then -- 1973
		return false -- 1974
	end -- 1974
	if entry.zoneIdx ~= nil and entry.zoneIdx ~= 0 then -- 1976
		return false -- 1977
	end -- 1977
	if entry.route == nil then -- 1979
		return true -- 1980
	end -- 1980
	if self.sessionRoute == "" then -- 1982
		return entry.route == "child" -- 1983
	end -- 1983
	return entry.route == self.sessionRoute -- 1985
end -- 1972
function MenuRenderer.prototype.isEntryCleared(self, entry) -- 1988
	if entry.isMuseum then -- 1989
		return self.archiveMuseumSeen -- 1990
	end -- 1990
	if entry.isEnding and entry.route == "soldier" then -- 1992
		return self.archiveSoldierCleared -- 1993
	end -- 1993
	if entry.isEnding and entry.route == "child" then -- 1995
		return self.archiveChildCleared -- 1996
	end -- 1996
	return false -- 1998
end -- 1988
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2001
	if self.chapterMuseumConfirm then -- 2011
		local museumEntry = CHAPTERS[self.chapterSelected + 1] -- 2012
		if museumEntry == nil or not museumEntry.isMuseum then -- 2013
			self.chapterMuseumConfirm = false -- 2014
		else -- 2014
			local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2016
			local hiddenMsg = bothCleared and "这是隐藏关卡，是否直接进入体验？" or "这是双结局隐藏关卡，是否直接进入体验？" -- 2017
			local hiddenSub = bothCleared and "也可从正式序章旧井触发 · 章节试玩不写入正式档案" or "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案" -- 2020
			local dlgRes = self:drawConfirmDialog( -- 2023
				frame, -- 2024
				uiDraw, -- 2025
				uiInkDraw, -- 2026
				uiArt, -- 2027
				texts, -- 2028
				w, -- 2029
				h, -- 2030
				"进入隐藏关卡", -- 2031
				hiddenMsg, -- 2032
				"进入隐藏关", -- 2033
				"暂不进入", -- 2034
				self.chapterMuseumConfirmSel, -- 2035
				function(sel) -- 2036
					self.chapterMuseumConfirmSel = sel -- 2037
				end, -- 2036
				hiddenSub -- 2039
			) -- 2039
			if dlgRes == "confirm" then -- 2041
				self.chapterMuseumConfirm = false -- 2042
				self:emitSound("start") -- 2043
				self:resetInput() -- 2044
				return {type = "jump", roomIndex = museumEntry.roomIndex, route = museumEntry.route} -- 2045
			end -- 2045
			if dlgRes == "cancel" then -- 2051
				self.chapterMuseumConfirm = false -- 2052
				self:emitSound("back") -- 2053
				self:resetInput() -- 2054
			end -- 2054
			return {type = "none"} -- 2056
		end -- 2056
	end -- 2056
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 2060
	if frame.back or frame.rightClick then -- 2061
		self:emitSound("back") -- 2062
		return back -- 2063
	end -- 2063
	local layout = computeChapterLayout(w, h, frame.safe) -- 2066
	local stationBoxes = {} -- 2067
	local s = 0 -- 2068
	do -- 2068
		s = 0 -- 2069
		while s < #layout.stations do -- 2069
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 2070
			s = s + 1 -- 2069
		end -- 2069
	end -- 2069
	local prevSelected = self.chapterSelected -- 2073
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 2074
	local keys = frame.keys -- 2075
	if frame.click and hitStation >= 0 then -- 2076
		self.chapterSelected = hitStation -- 2077
	elseif keys.left or keys.right or keys.up or keys.down then -- 2078
		self.chapterSelected = self:navigateChapter(self.chapterSelected, keys) -- 2079
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 2080
		local step = frame.wheelY > 0.1 and -1 or 1 -- 2081
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 2082
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 2083
		self.chapterSelected = hitStation -- 2084
	end -- 2084
	if self.chapterSelected ~= prevSelected then -- 2086
		local ____opt_8 = CHAPTERS[self.chapterSelected + 1] -- 2087
		if ____opt_8 and ____opt_8.isEnding then -- 2087
			self.lastEndingSelected = self.chapterSelected -- 2088
		end -- 2088
		self:emitSound("hover") -- 2090
	end -- 2090
	uiDraw:drawRect( -- 2093
		Rect(0, 0, w, h), -- 2093
		Color(10, 12, 19, 206) -- 2093
	) -- 2093
	local marginX = layout.marginX -- 2095
	local topHeadY = h - 54 - frame.safe.top * 0.35 -- 2096
	texts:put( -- 2097
		"banner", -- 2097
		"选择章节", -- 2097
		marginX, -- 2097
		topHeadY, -- 2097
		toColor(PALETTE.textBright), -- 2097
		0, -- 2097
		0.5, -- 2097
		"Left", -- 2097
		4.5, -- 2097
		0.96, -- 2097
		0.1 -- 2097
	) -- 2097
	local badgeW = 114 -- 2100
	local badgeH = 24 -- 2101
	local badgeGap = 10 -- 2102
	local badgeY = topHeadY - 14 -- 2103
	local lampBadgeX = w - marginX - badgeW -- 2104
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 2105
	local function drawEndingBadge(bx, label, cleared, col) -- 2106
		uiInkDraw:drawRect( -- 2107
			Rect(bx, badgeY, badgeW, badgeH), -- 2108
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 2109
			cleared and 1.1 or 0.7, -- 2110
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 2111
		) -- 2111
		local dotX = bx + 14 -- 2113
		local dotY = badgeY + badgeH * 0.5 -- 2114
		if cleared then -- 2115
			drawDiamond( -- 2116
				uiInkDraw, -- 2116
				dotX, -- 2116
				dotY, -- 2116
				4.5, -- 2116
				toColor(col, 240) -- 2116
			) -- 2116
		else -- 2116
			drawDiamond( -- 2118
				uiInkDraw, -- 2118
				dotX, -- 2118
				dotY, -- 2118
				4.2, -- 2118
				Color(0, 0, 0, 0), -- 2118
				1, -- 2118
				toColor(PALETTE.silkDim, 140) -- 2118
			) -- 2118
		end -- 2118
		texts:put( -- 2120
			"xs", -- 2121
			label, -- 2122
			bx + 26, -- 2123
			dotY, -- 2124
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 2125
			0, -- 2126
			0.5, -- 2127
			"Left", -- 2128
			1, -- 2129
			cleared and 0.96 or 0.72, -- 2130
			0.08 -- 2131
		) -- 2131
	end -- 2106
	drawEndingBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan) -- 2134
	drawEndingBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber) -- 2135
	drawHairline( -- 2137
		uiInkDraw, -- 2137
		uiArt, -- 2137
		"chap_top_line", -- 2137
		w * 0.5, -- 2137
		topHeadY - 30, -- 2137
		w - marginX * 2, -- 2137
		PALETTE.silkDim, -- 2137
		0.58, -- 2137
		true, -- 2137
		2 -- 2137
	) -- 2137
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 2139
	local activeRoom = activeEntry.room -- 2140
	local theme = themeOf(activeRoom.key) -- 2141
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 2142
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 2143
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 2144
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 2145
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2146
	local museumHidden = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 2147
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素" -- 2148
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 2149
	local winX = layout.winX -- 2159
	local winY = layout.winY -- 2160
	local winW = layout.winW -- 2161
	local winH = layout.winH -- 2162
	local winBox = Rect(winX, winY, winW, winH) -- 2163
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 2164
	uiArt:tryPlace( -- 2166
		"ink_frame_mask", -- 2166
		"chap_win_shadow", -- 2166
		winX + winW * 0.5, -- 2166
		winY + winH * 0.5, -- 2166
		winW + 38, -- 2166
		winH + 30, -- 2166
		{ -- 2166
			color = toColor(PALETTE.inkVoid), -- 2167
			opacity = 0.88, -- 2167
			layer = -2 -- 2167
		} -- 2167
	) -- 2167
	local bgSlot = museumHidden and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key)) -- 2169
	local ____opt_10 = ASSET_SLOTS[bgSlot] -- 2172
	local slotAnchorY = ____opt_10 and ____opt_10.anchorY or 0 -- 2172
	local artH = winH - 8 -- 2173
	uiArt:tryPlace( -- 2174
		bgSlot, -- 2174
		"chap_win_art", -- 2174
		winX + winW * 0.5, -- 2174
		winY + 4 + artH * slotAnchorY, -- 2174
		winW - 8, -- 2174
		artH, -- 2174
		{opacity = museumHidden and 0.62 or 0.94, layer = -1} -- 2174
	) -- 2174
	fillVGradRect( -- 2177
		uiInkDraw, -- 2177
		winX, -- 2177
		winY, -- 2177
		winW, -- 2177
		56, -- 2177
		Color(10, 12, 19, 210), -- 2177
		Color(10, 12, 19, 0) -- 2177
	) -- 2177
	fillVGradRect( -- 2178
		uiInkDraw, -- 2178
		winX, -- 2178
		winY + winH - 42, -- 2178
		winW, -- 2178
		42, -- 2178
		Color(10, 12, 19, 0), -- 2178
		Color(10, 12, 19, 155) -- 2178
	) -- 2178
	fillHGradRect( -- 2179
		uiInkDraw, -- 2179
		winX, -- 2179
		winY, -- 2179
		30, -- 2179
		winH, -- 2179
		Color(10, 12, 19, 130), -- 2179
		Color(10, 12, 19, 0) -- 2179
	) -- 2179
	fillHGradRect( -- 2180
		uiInkDraw, -- 2180
		winX + winW - 30, -- 2180
		winY, -- 2180
		30, -- 2180
		winH, -- 2180
		Color(10, 12, 19, 0), -- 2180
		Color(10, 12, 19, 130) -- 2180
	) -- 2180
	drawFiligreeCorners( -- 2181
		uiInkDraw, -- 2181
		uiArt, -- 2181
		"chap_win_frame", -- 2181
		winX, -- 2181
		winY, -- 2181
		winW, -- 2181
		winH, -- 2181
		winHover and PALETTE.textBright or trackAccent, -- 2181
		winHover and 0.92 or 0.72, -- 2181
		30, -- 2181
		true, -- 2181
		3 -- 2181
	) -- 2181
	texts:put( -- 2183
		"xs", -- 2184
		((((activeEntry.actCodeOverride or theme.actCode) .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 2185
		winX + 18, -- 2186
		winY + 20, -- 2187
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid), -- 2188
		0, -- 2189
		0.5, -- 2190
		"Left", -- 2191
		1.4, -- 2192
		0.94, -- 2193
		0.08 -- 2194
	) -- 2194
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 2198
	local isCleared = self:isEntryCleared(activeEntry) -- 2199
	local winStatusLabel = "" -- 2200
	local winStatusCol = PALETTE.silkLine -- 2201
	if isCurrentSess then -- 2202
		winStatusLabel = "当前存档" -- 2203
		winStatusCol = PALETTE.cyanCore -- 2204
	elseif museumHidden then -- 2205
		winStatusLabel = bothCleared and "旧井可启" or "隐藏关卡" -- 2206
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 2207
	elseif isCleared then -- 2208
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 2209
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 2210
	end -- 2210
	if winStatusLabel ~= "" then -- 2212
		local stW = math.max( -- 2213
			76, -- 2213
			visualTextWidth(winStatusLabel, 15) + 22 -- 2213
		) -- 2213
		local stX = winX + winW - stW - 14 -- 2214
		local stY = winY + winH - 34 -- 2215
		uiInkDraw:drawRect( -- 2216
			Rect(stX, stY, stW, 22), -- 2216
			Color(12, 16, 24, 210), -- 2216
			0.9, -- 2216
			toColor(winStatusCol, 200) -- 2216
		) -- 2216
		texts:put( -- 2217
			"xs", -- 2217
			winStatusLabel, -- 2217
			stX + stW * 0.5, -- 2217
			stY + 11, -- 2217
			toColor(winStatusCol), -- 2217
			0.5, -- 2217
			0.5, -- 2217
			"Center", -- 2217
			1, -- 2217
			0.96, -- 2217
			0.06 -- 2217
		) -- 2217
	end -- 2217
	local infoX = winX + winW + 36 -- 2220
	local infoW = math.max(260, w - marginX - infoX) -- 2221
	local infoCenterY = winY + winH * 0.5 -- 2222
	drawMistCurve( -- 2223
		uiArt, -- 2223
		"chap_info_mist", -- 2223
		infoX + infoW * 0.5, -- 2223
		infoCenterY + 34, -- 2223
		math.min(440, infoW + 20), -- 2223
		82, -- 2223
		trackAccent, -- 2223
		0.22, -- 2223
		-1 -- 2223
	) -- 2223
	local volTagY = winY + winH - 16 -- 2225
	texts:put( -- 2226
		"xs", -- 2226
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 2226
		infoX, -- 2226
		volTagY, -- 2226
		toColor(trackAccent), -- 2226
		0, -- 2226
		0.5, -- 2226
		"Left", -- 2226
		2, -- 2226
		0.95, -- 2226
		0.08 -- 2226
	) -- 2226
	local sep = " · " -- 2229
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 2230
	local titleY = winY + winH - 60 -- 2231
	if sIdx > 0 then -- 2232
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 2233
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 2234
		local xlLW = visualTextWidth(leftPart, 44) -- 2235
		local xlRW = visualTextWidth(rightPart, 44) -- 2236
		local useXl = xlLW + xlRW + 40 <= infoW -- 2237
		local titleBucket = useXl and "xl" or "lg" -- 2238
		local lw = useXl and xlLW or visualTextWidth(leftPart, 28) -- 2239
		local dotGap = useXl and 18 or 13 -- 2240
		texts:put( -- 2241
			titleBucket, -- 2241
			leftPart, -- 2241
			infoX, -- 2241
			titleY, -- 2241
			toColor(PALETTE.textBright), -- 2241
			0, -- 2241
			0.5, -- 2241
			"Left", -- 2241
			useXl and 1.8 or 1.4, -- 2241
			1, -- 2241
			0.1 -- 2241
		) -- 2241
		drawBlossomDot( -- 2242
			uiInkDraw, -- 2242
			uiArt, -- 2242
			"chap_title_dot", -- 2242
			infoX + lw + dotGap, -- 2242
			titleY - 1, -- 2242
			useXl and 11 or 8, -- 2242
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 2242
			0.92, -- 2242
			4 -- 2242
		) -- 2242
		texts:put( -- 2243
			titleBucket, -- 2243
			rightPart, -- 2243
			infoX + lw + dotGap * 2, -- 2243
			titleY, -- 2243
			toColor(PALETTE.textBright), -- 2243
			0, -- 2243
			0.5, -- 2243
			"Left", -- 2243
			useXl and 1.8 or 1.4, -- 2243
			1, -- 2243
			0.1 -- 2243
		) -- 2243
	else -- 2243
		local useXl = visualTextWidth(activeTitleZh, 44) <= infoW -- 2245
		texts:put( -- 2246
			useXl and "xl" or "lg", -- 2246
			activeTitleZh, -- 2246
			infoX, -- 2246
			titleY, -- 2246
			toColor(PALETTE.textBright), -- 2246
			0, -- 2246
			0.5, -- 2246
			"Left", -- 2246
			1.8, -- 2246
			1, -- 2246
			0.1 -- 2246
		) -- 2246
	end -- 2246
	local divY = titleY - 30 -- 2249
	drawHairline( -- 2250
		uiInkDraw, -- 2250
		uiArt, -- 2250
		"chap_info_line", -- 2250
		infoX + math.min(210, infoW * 0.5), -- 2250
		divY, -- 2250
		math.min(420, infoW), -- 2250
		PALETTE.silkDim, -- 2250
		0.56, -- 2250
		false, -- 2250
		2 -- 2250
	) -- 2250
	local whisperY = divY - 24 -- 2252
	local displayWhisper = museumHidden and (bothCleared and "双结局已成，序章旧井微光已现，亦可由此入关。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 2253
	texts:put( -- 2256
		"sm", -- 2256
		displayWhisper, -- 2256
		infoX, -- 2256
		whisperY, -- 2256
		toColor(PALETTE.textMid), -- 2256
		0, -- 2256
		0.5, -- 2256
		"Left", -- 2256
		0.6, -- 2256
		0.95, -- 2256
		0.08 -- 2256
	) -- 2256
	local ruleY = whisperY - 28 -- 2258
	local ruleText = activeEntry.ruleHint or "" -- 2259
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 2260
	if activeEntry.isMuseum then -- 2267
		if self.archiveMuseumSeen then -- 2268
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 2269
			ruleCol = PALETTE.emerald -- 2270
		elseif bothCleared then -- 2271
			ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。" -- 2272
			ruleCol = PALETTE.amber -- 2273
		else -- 2273
			ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。" -- 2275
			ruleCol = PALETTE.amberDim -- 2276
		end -- 2276
	end -- 2276
	if ruleText ~= "" then -- 2279
		texts:put( -- 2280
			"xs", -- 2280
			ruleText, -- 2280
			infoX, -- 2280
			ruleY, -- 2280
			toColor(ruleCol), -- 2280
			0, -- 2280
			0.5, -- 2280
			"Left", -- 2280
			0.4, -- 2280
			0.94, -- 2280
			0.08 -- 2280
		) -- 2280
	end -- 2280
	local presetClicked = false -- 2284
	local isGateHub = activeEntry.isHub == true -- 2285
	local goY = winY + 8 -- 2286
	local goH = 40 -- 2287
	if isGateHub then -- 2288
		local presetY = goY + goH + 14 -- 2289
		local presetH = 28 -- 2290
		local lblW = 70 -- 2291
		local pillGap = 10 -- 2292
		local keyHintW = frame.mode == "touch" and 0 or 72 -- 2293
		local pillW = math.min( -- 2294
			186, -- 2294
			math.max( -- 2294
				132, -- 2294
				math.floor((infoW - lblW - pillGap * 2 - keyHintW) / 2) -- 2294
			) -- 2294
		) -- 2294
		local pill0X = infoX + lblW + 6 -- 2295
		local pill1X = pill0X + pillW + pillGap -- 2296
		local pillBoxes = { -- 2297
			Rect(pill0X, presetY, pillW, presetH), -- 2297
			Rect(pill1X, presetY, pillW, presetH) -- 2297
		} -- 2297
		if frame.prevTab or frame.nextTab then -- 2299
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 2300
			self:emitSound("toggle") -- 2301
		end -- 2301
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 2303
		if hitPreset >= 0 then -- 2304
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 2305
			if self.gatePreviewPreset ~= nextPreset then -- 2306
				self.gatePreviewPreset = nextPreset -- 2307
				self:emitSound("toggle") -- 2308
			end -- 2308
			presetClicked = true -- 2310
		end -- 2310
		texts:put( -- 2313
			"xs", -- 2313
			"起手血量", -- 2313
			infoX, -- 2313
			presetY + presetH * 0.5, -- 2313
			toColor(PALETTE.textMid), -- 2313
			0, -- 2313
			0.5, -- 2313
			"Left", -- 2313
			0.8, -- 2313
			0.9, -- 2313
			0.08 -- 2313
		) -- 2313
		local function drawPresetPill(box, label, selected, col) -- 2315
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 2316
			uiInkDraw:drawRect( -- 2317
				box, -- 2318
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 2319
				selected and 1.3 or 0.8, -- 2320
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 2321
			) -- 2321
			texts:put( -- 2323
				"xs", -- 2324
				label, -- 2325
				box.x + box.width * 0.5, -- 2326
				box.y + box.height * 0.5, -- 2327
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 2328
				0.5, -- 2329
				0.5, -- 2330
				"Center", -- 2331
				0.6, -- 2332
				selected and 1 or 0.8, -- 2333
				0.08 -- 2334
			) -- 2334
		end -- 2315
		drawPresetPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan) -- 2337
		drawPresetPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber) -- 2338
		if frame.mode ~= "touch" and pill1X + pillW + 64 <= infoX + infoW then -- 2339
			local toggleHint = frame.mode == "gamepad" and "LB/RB" or "Q/E 切换" -- 2340
			texts:put( -- 2341
				"xs", -- 2341
				toggleHint, -- 2341
				pill1X + pillW + 10, -- 2341
				presetY + presetH * 0.5, -- 2341
				toColor(PALETTE.textDim), -- 2341
				0, -- 2341
				0.5, -- 2341
				"Left", -- 2341
				0.6, -- 2341
				0.72, -- 2341
				0.06 -- 2341
			) -- 2341
		end -- 2341
	end -- 2341
	local goX = infoX -- 2345
	local goW = museumHidden and 228 or 206 -- 2346
	local goBox = Rect(goX, goY, goW, goH) -- 2347
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 2348
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2349
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 2350
	local goLabel = museumHidden and "进入隐藏关" or (activeEntry.isMuseum and "重温西厅" or "入此卷章") -- 2351
	local goRibbonW = museumHidden and 260 or 238 -- 2352
	local goRibbonX = goX + (museumHidden and 112 or 100) -- 2353
	local goLineW = museumHidden and 206 or 184 -- 2354
	local goLineX = goX + (museumHidden and 102 or 90) -- 2355
	local goTagX = goX + (museumHidden and 168 or 152) -- 2356
	local goDotCol = museumHidden and PALETTE.amber or PALETTE.rouge -- 2357
	local goRibCol = museumHidden and (goHover and PALETTE.amber or PALETTE.amberDim) or (goHover and PALETTE.rouge or PALETTE.rougeSoft) -- 2358
	drawSilkRibbon( -- 2361
		uiDraw, -- 2361
		uiArt, -- 2361
		"chap_go_rib", -- 2361
		goRibbonX, -- 2361
		goY + goH * 0.5, -- 2361
		goRibbonW, -- 2361
		38, -- 2361
		goRibCol, -- 2361
		(goHover and 0.68 or 0.46) * breathe, -- 2361
		0 -- 2361
	) -- 2361
	drawHairline( -- 2362
		uiInkDraw, -- 2362
		uiArt, -- 2362
		"chap_go_line", -- 2362
		goLineX, -- 2362
		goY + 3, -- 2362
		goLineW, -- 2362
		PALETTE.silkLine, -- 2362
		goHover and 0.68 or 0.4, -- 2362
		false, -- 2362
		2 -- 2362
	) -- 2362
	drawBlossomDot( -- 2363
		uiInkDraw, -- 2363
		uiArt, -- 2363
		"chap_go_dot", -- 2363
		goX + 14, -- 2363
		goY + goH * 0.5, -- 2363
		14, -- 2363
		goDotCol, -- 2363
		0.96, -- 2363
		4 -- 2363
	) -- 2363
	texts:put( -- 2364
		"md", -- 2364
		goLabel, -- 2364
		goX + 34, -- 2364
		goY + goH * 0.5, -- 2364
		toColor(PALETTE.textBright), -- 2364
		0, -- 2364
		0.5, -- 2364
		"Left", -- 2364
		3.4, -- 2364
		1, -- 2364
		0.1 -- 2364
	) -- 2364
	texts:put( -- 2365
		"xs", -- 2365
		chapConfirmTag, -- 2365
		goTagX, -- 2365
		goY + goH * 0.5, -- 2365
		toColor(PALETTE.textDim), -- 2365
		0, -- 2365
		0.5, -- 2365
		"Left", -- 2365
		1, -- 2365
		0.82, -- 2365
		0.08 -- 2365
	) -- 2365
	local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 2366
	if goX + goW + 170 <= infoX + infoW then -- 2369
		texts:put( -- 2370
			"xs", -- 2370
			previewHint, -- 2370
			goX + goW + 18, -- 2370
			goY + goH * 0.5, -- 2370
			toColor(PALETTE.textDim), -- 2370
			0, -- 2370
			0.5, -- 2370
			"Left", -- 2370
			0.6, -- 2370
			0.78, -- 2370
			0.08 -- 2370
		) -- 2370
	end -- 2370
	local veilCenterY = layout.veilY + layout.veilH * 0.5 -- 2374
	drawSilkVeil( -- 2375
		uiDraw, -- 2375
		uiArt, -- 2375
		"chap_track_veil", -- 2375
		w * 0.5, -- 2375
		veilCenterY, -- 2375
		w - marginX * 1.1, -- 2375
		layout.veilH, -- 2375
		PALETTE.inkWash, -- 2375
		0.78, -- 2375
		-2 -- 2375
	) -- 2375
	drawHairline( -- 2376
		uiInkDraw, -- 2376
		uiArt, -- 2376
		"chap_map_top", -- 2376
		w * 0.5, -- 2376
		layout.veilY + layout.veilH - 1, -- 2376
		w - marginX * 1.4, -- 2376
		PALETTE.silkDim, -- 2376
		0.28, -- 2376
		false, -- 2376
		1 -- 2376
	) -- 2376
	drawHairline( -- 2377
		uiInkDraw, -- 2377
		uiArt, -- 2377
		"chap_map_bot", -- 2377
		w * 0.5, -- 2377
		layout.veilY + 1, -- 2377
		w - marginX * 1.4, -- 2377
		PALETTE.silkDim, -- 2377
		0.28, -- 2377
		false, -- 2377
		1 -- 2377
	) -- 2377
	local row0Y = layout.rowY[1] -- 2379
	local row1Y = layout.rowY[2] -- 2380
	local row2Y = layout.rowY[3] -- 2381
	local spineX = layout.spineX -- 2382
	local trackX0 = layout.trackX0 -- 2383
	local trackX1 = layout.trackX1 -- 2384
	local conduitY = layout.conduitY -- 2385
	local soldierHighlight = activeEntry.track == "soldier" or isGateHub and self.gatePreviewPreset == "full" -- 2387
	local childHighlight = activeEntry.track == "child" or isGateHub and self.gatePreviewPreset == "injured" -- 2388
	local commonAlpha = activeEntry.track == "common" and 195 or 135 -- 2389
	local soldierAlpha = soldierHighlight and 225 or 125 -- 2390
	local childAlpha = childHighlight and 225 or 125 -- 2391
	local forkAlpha = isGateHub and 225 or 165 -- 2392
	local function drawTrackHeader(y, title, sub, col, bright) -- 2395
		uiInkDraw:drawRect( -- 2396
			Rect(layout.headerX, y - 16, 3, 32), -- 2397
			toColor(col, bright and 235 or 135) -- 2398
		) -- 2398
		texts:put( -- 2400
			"sm", -- 2400
			title, -- 2400
			layout.headerX + 12, -- 2400
			y + 7, -- 2400
			toColor(bright and PALETTE.textBright or col), -- 2400
			0, -- 2400
			0.5, -- 2400
			"Left", -- 2400
			1.4, -- 2400
			bright and 0.98 or 0.84, -- 2400
			0.08 -- 2400
		) -- 2400
		texts:put( -- 2401
			"xs", -- 2401
			sub, -- 2401
			layout.headerX + 12, -- 2401
			y - 12, -- 2401
			toColor(bright and col or PALETTE.textDim), -- 2401
			0, -- 2401
			0.5, -- 2401
			"Left", -- 2401
			0.4, -- 2401
			bright and 0.94 or 0.78, -- 2401
			0.08 -- 2401
		) -- 2401
	end -- 2395
	drawTrackHeader( -- 2403
		row0Y, -- 2403
		"共通篇", -- 2403
		"2D 像素 · 血量继承", -- 2403
		PALETTE.silkLine, -- 2403
		activeEntry.track == "common" -- 2403
	) -- 2403
	drawTrackHeader( -- 2404
		row1Y, -- 2404
		"双人同行线", -- 2404
		"满血 ≥80% · 2D 像素", -- 2404
		PALETTE.cyan, -- 2404
		soldierHighlight -- 2404
	) -- 2404
	drawTrackHeader( -- 2405
		row2Y, -- 2405
		"小满独行线", -- 2405
		"受伤 <80% · 真 3D", -- 2405
		PALETTE.amber, -- 2405
		childHighlight -- 2405
	) -- 2405
	uiInkDraw:drawSegment( -- 2408
		Vec2(trackX0, row0Y), -- 2408
		Vec2(trackX1, row0Y), -- 2408
		1.15, -- 2408
		toColor(PALETTE.silkLine, commonAlpha) -- 2408
	) -- 2408
	local forkCol = toColor(PALETTE.rouge, forkAlpha) -- 2411
	uiInkDraw:drawSegment( -- 2412
		Vec2(trackX1, row0Y - 12), -- 2412
		Vec2(trackX1, conduitY), -- 2412
		1.15, -- 2412
		forkCol -- 2412
	) -- 2412
	drawChevron( -- 2413
		uiInkDraw, -- 2413
		trackX1, -- 2413
		(row0Y - 12 + conduitY) * 0.5, -- 2413
		7, -- 2413
		0, -- 2413
		-1, -- 2413
		1, -- 2413
		forkCol -- 2413
	) -- 2413
	local midConduitX = (spineX + trackX1) * 0.5 -- 2414
	local conduitGapHalf = 88 -- 2415
	if midConduitX - conduitGapHalf > spineX + 12 then -- 2416
		uiInkDraw:drawSegment( -- 2417
			Vec2(trackX1, conduitY), -- 2417
			Vec2(midConduitX + conduitGapHalf, conduitY), -- 2417
			1.1, -- 2417
			forkCol -- 2417
		) -- 2417
		uiInkDraw:drawSegment( -- 2418
			Vec2(midConduitX - conduitGapHalf, conduitY), -- 2418
			Vec2(spineX, conduitY), -- 2418
			1.1, -- 2418
			forkCol -- 2418
		) -- 2418
		drawChevron( -- 2419
			uiInkDraw, -- 2419
			(trackX1 + midConduitX + conduitGapHalf) * 0.5, -- 2419
			conduitY, -- 2419
			7, -- 2419
			-1, -- 2419
			0, -- 2419
			1, -- 2419
			forkCol -- 2419
		) -- 2419
		drawChevron( -- 2420
			uiInkDraw, -- 2420
			(spineX + midConduitX - conduitGapHalf) * 0.5, -- 2420
			conduitY, -- 2420
			7, -- 2420
			-1, -- 2420
			0, -- 2420
			1, -- 2420
			forkCol -- 2420
		) -- 2420
	else -- 2420
		uiInkDraw:drawSegment( -- 2422
			Vec2(trackX1, conduitY), -- 2422
			Vec2(spineX, conduitY), -- 2422
			1.1, -- 2422
			forkCol -- 2422
		) -- 2422
	end -- 2422
	texts:put( -- 2424
		"xs", -- 2424
		"城门 80% 血量分线", -- 2424
		midConduitX, -- 2424
		conduitY, -- 2424
		toColor(isGateHub and PALETTE.crimsonCore or PALETTE.rouge), -- 2424
		0.5, -- 2424
		0.5, -- 2424
		"Center", -- 2424
		1, -- 2424
		isGateHub and 0.98 or 0.86, -- 2424
		0.08 -- 2424
	) -- 2424
	drawDiamond( -- 2425
		uiInkDraw, -- 2425
		spineX, -- 2425
		conduitY, -- 2425
		4.2, -- 2425
		toColor(PALETTE.rouge, forkAlpha) -- 2425
	) -- 2425
	local soldierLineCol = toColor(PALETTE.cyan, soldierAlpha) -- 2428
	uiInkDraw:drawSegment( -- 2429
		Vec2(spineX, conduitY - 4), -- 2429
		Vec2(spineX, row1Y), -- 2429
		1.15, -- 2429
		soldierLineCol -- 2429
	) -- 2429
	uiInkDraw:drawSegment( -- 2430
		Vec2(spineX, row1Y), -- 2430
		Vec2(trackX1, row1Y), -- 2430
		1.15, -- 2430
		soldierLineCol -- 2430
	) -- 2430
	drawChevron( -- 2431
		uiInkDraw, -- 2431
		spineX + 18, -- 2431
		row1Y, -- 2431
		7, -- 2431
		1, -- 2431
		0, -- 2431
		1, -- 2431
		soldierLineCol -- 2431
	) -- 2431
	local childLineCol = toColor(PALETTE.amber, childAlpha) -- 2434
	uiInkDraw:drawSegment( -- 2435
		Vec2(spineX, row1Y - 2), -- 2435
		Vec2(spineX, row2Y), -- 2435
		1.15, -- 2435
		childLineCol -- 2435
	) -- 2435
	uiInkDraw:drawSegment( -- 2436
		Vec2(spineX, row2Y), -- 2436
		Vec2(trackX1, row2Y), -- 2436
		1.15, -- 2436
		childLineCol -- 2436
	) -- 2436
	drawChevron( -- 2437
		uiInkDraw, -- 2437
		spineX + 18, -- 2437
		row2Y, -- 2437
		7, -- 2437
		1, -- 2437
		0, -- 2437
		1, -- 2437
		childLineCol -- 2437
	) -- 2437
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 195 or (bothCleared and 165 or 105)) -- 2440
	drawDashedSegment( -- 2444
		uiInkDraw, -- 2444
		trackX1 + 12, -- 2444
		row1Y, -- 2444
		layout.joinX, -- 2444
		row1Y, -- 2444
		0.95, -- 2444
		museumLineCol, -- 2444
		5, -- 2444
		4 -- 2444
	) -- 2444
	drawDashedSegment( -- 2445
		uiInkDraw, -- 2445
		trackX1 + 12, -- 2445
		row2Y, -- 2445
		layout.joinX, -- 2445
		row2Y, -- 2445
		0.95, -- 2445
		museumLineCol, -- 2445
		5, -- 2445
		4 -- 2445
	) -- 2445
	drawDashedSegment( -- 2446
		uiInkDraw, -- 2446
		layout.joinX, -- 2446
		row1Y, -- 2446
		layout.joinX, -- 2446
		row2Y, -- 2446
		0.95, -- 2446
		museumLineCol, -- 2446
		5, -- 2446
		4 -- 2446
	) -- 2446
	drawDashedSegment( -- 2447
		uiInkDraw, -- 2447
		layout.joinX, -- 2447
		layout.museumY, -- 2447
		layout.museumX - 13, -- 2447
		layout.museumY, -- 2447
		0.95, -- 2447
		museumLineCol, -- 2447
		5, -- 2447
		4 -- 2447
	) -- 2447
	drawChevron( -- 2448
		uiInkDraw, -- 2448
		layout.museumX - 18, -- 2448
		layout.museumY, -- 2448
		6.5, -- 2448
		1, -- 2448
		0, -- 2448
		0.95, -- 2448
		museumLineCol -- 2448
	) -- 2448
	local i = 0 -- 2451
	do -- 2451
		i = 0 -- 2452
		while i < #CHAPTERS do -- 2452
			local st = layout.stations[i + 1] -- 2453
			local sx = st.x -- 2454
			local sy = st.y -- 2455
			local entry = CHAPTERS[i + 1] -- 2456
			local rt = themeOf(entry.room.key) -- 2457
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 2458
			local active = self.chapterSelected == i -- 2459
			local cleared = self:isEntryCleared(entry) -- 2460
			local isSess = self:isSessionChapter(entry) -- 2461
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 2462
			if isSess and not active then -- 2472
				uiArt:tryPlace( -- 2473
					"ink_enso_fine", -- 2473
					"chap_st_sess_" .. tostring(i), -- 2473
					sx, -- 2473
					sy, -- 2473
					24, -- 2473
					24, -- 2473
					{ -- 2473
						color = toColor(PALETTE.cyanCore), -- 2474
						opacity = 0.52 + 0.2 * math.sin(self.time * 3), -- 2474
						layer = 2 -- 2474
					} -- 2474
				) -- 2474
			end -- 2474
			if active then -- 2478
				fillRadialGlow( -- 2479
					uiGlow, -- 2479
					sx, -- 2479
					sy, -- 2479
					25, -- 2479
					25, -- 2479
					toColor(PALETTE.rouge, 38 * breathe), -- 2479
					Color(182, 58, 56, 0), -- 2479
					12 -- 2479
				) -- 2479
				uiArt:tryPlace( -- 2480
					"ink_enso_fine", -- 2480
					"chap_st_ring_" .. tostring(i), -- 2480
					sx, -- 2480
					sy, -- 2480
					31, -- 2480
					31, -- 2480
					{ -- 2480
						color = toColor(PALETTE.silkLine), -- 2481
						opacity = 0.82, -- 2481
						angle = self.time * 18, -- 2481
						layer = 3 -- 2481
					} -- 2481
				) -- 2481
				if entry.isHub or entry.isMuseum then -- 2483
					drawDiamond( -- 2484
						uiInkDraw, -- 2484
						sx, -- 2484
						sy, -- 2484
						8.5, -- 2484
						toColor(PALETTE.rouge, 245), -- 2484
						1.3, -- 2484
						toColor(PALETTE.textBright, 220) -- 2484
					) -- 2484
				else -- 2484
					drawBlossomDot( -- 2486
						uiInkDraw, -- 2486
						uiArt, -- 2486
						"chap_st_dot_" .. tostring(i), -- 2486
						sx, -- 2486
						sy, -- 2486
						16, -- 2486
						PALETTE.rouge, -- 2486
						0.98, -- 2486
						4 -- 2486
					) -- 2486
				end -- 2486
			elseif entry.isHub then -- 2488
				fillRadialGlow( -- 2489
					uiGlow, -- 2489
					sx, -- 2489
					sy, -- 2489
					18, -- 2489
					18, -- 2489
					toColor(PALETTE.rouge, 24 * breathe), -- 2489
					Color(182, 58, 56, 0), -- 2489
					10 -- 2489
				) -- 2489
				drawDiamond( -- 2490
					uiInkDraw, -- 2490
					sx, -- 2490
					sy, -- 2490
					8.2, -- 2490
					Color(26, 14, 18, 240), -- 2490
					1.4, -- 2490
					toColor(PALETTE.rouge, 235) -- 2490
				) -- 2490
				drawDiamond( -- 2491
					uiInkDraw, -- 2491
					sx, -- 2491
					sy, -- 2491
					3.6, -- 2491
					toColor(PALETTE.crimsonCore, 235) -- 2491
				) -- 2491
			elseif entry.isMuseum then -- 2492
				local hiddenNode = not self.archiveMuseumSeen -- 2493
				drawDiamond( -- 2494
					uiInkDraw, -- 2495
					sx, -- 2496
					sy, -- 2497
					8, -- 2498
					hiddenNode and Color(14, 18, 26, 225) or toColor(PALETTE.emerald, 195), -- 2499
					1.3, -- 2500
					toColor(baseCol, hiddenNode and (bothCleared and 225 or 175) or 235) -- 2501
				) -- 2501
				drawDiamond( -- 2503
					uiInkDraw, -- 2504
					sx, -- 2505
					sy, -- 2506
					3.2, -- 2507
					toColor(hiddenNode and (bothCleared and PALETTE.amberCore or PALETTE.amberDim) or PALETTE.textBright, hiddenNode and (bothCleared and 225 or 185) or 225) -- 2508
				) -- 2508
			elseif entry.isEnding then -- 2510
				if cleared then -- 2511
					fillRadialGlow( -- 2512
						uiGlow, -- 2512
						sx, -- 2512
						sy, -- 2512
						18, -- 2512
						18, -- 2512
						toColor(baseCol, 28 * breathe), -- 2512
						Color(baseCol.r, baseCol.g, baseCol.b, 0), -- 2512
						10 -- 2512
					) -- 2512
				end -- 2512
				uiArt:tryPlace( -- 2514
					"ink_enso_fine", -- 2514
					"chap_st_ring_" .. tostring(i), -- 2514
					sx, -- 2514
					sy, -- 2514
					21, -- 2514
					21, -- 2514
					{ -- 2514
						color = toColor(baseCol), -- 2515
						opacity = cleared and 0.94 or 0.72, -- 2515
						layer = 3 -- 2515
					} -- 2515
				) -- 2515
				drawDiamond( -- 2517
					uiInkDraw, -- 2518
					sx, -- 2519
					sy, -- 2520
					5.4, -- 2521
					cleared and toColor(baseCol, 240) or Color(16, 20, 30, 230), -- 2522
					1.1, -- 2523
					toColor(baseCol, 225) -- 2524
				) -- 2524
			else -- 2524
				uiArt:tryPlace( -- 2527
					"ink_enso_fine", -- 2527
					"chap_st_ring_" .. tostring(i), -- 2527
					sx, -- 2527
					sy, -- 2527
					17, -- 2527
					17, -- 2527
					{ -- 2527
						color = toColor(baseCol), -- 2528
						opacity = 0.82, -- 2528
						layer = 3 -- 2528
					} -- 2528
				) -- 2528
				drawBlossomDot( -- 2530
					uiInkDraw, -- 2530
					uiArt, -- 2530
					"chap_st_dot_" .. tostring(i), -- 2530
					sx, -- 2530
					sy, -- 2530
					7.5, -- 2530
					baseCol, -- 2530
					0.88, -- 2530
					4 -- 2530
				) -- 2530
			end -- 2530
			local labelY = entry.track == "common" and sy + 24 or sy - 23 -- 2534
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 2535
			texts:put( -- 2540
				"xs", -- 2540
				entryShortName, -- 2540
				sx, -- 2540
				labelY, -- 2540
				toColor(labelCol), -- 2540
				0.5, -- 2540
				0.5, -- 2540
				"Center", -- 2540
				0.8, -- 2540
				active and 1 or 0.88, -- 2540
				0.08 -- 2540
			) -- 2540
			if entry.isMuseum then -- 2541
				local subTag = self.archiveMuseumSeen and "可重温" or (bothCleared and "旧井可启" or "隐藏关卡") -- 2542
				texts:put( -- 2543
					"xs", -- 2543
					subTag, -- 2543
					sx, -- 2543
					sy + 22, -- 2543
					toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.amberDim)), -- 2543
					0.5, -- 2543
					0.5, -- 2543
					"Center", -- 2543
					0.4, -- 2543
					0.86, -- 2543
					0.06 -- 2543
				) -- 2543
			end -- 2543
			i = i + 1 -- 2452
		end -- 2452
	end -- 2452
	local backX = marginX -- 2547
	local backY = 34 + frame.safe.bottom * 0.45 -- 2548
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 2549
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 2550
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 2551
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 2552
	drawSilkKeycap( -- 2553
		uiInkDraw, -- 2553
		texts, -- 2553
		backX, -- 2553
		backY + 4, -- 2553
		48, -- 2553
		24, -- 2553
		chapBackTag, -- 2553
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 2553
		0.92, -- 2553
		backHover -- 2553
	) -- 2553
	texts:put( -- 2554
		"sm", -- 2554
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 2554
		backX + 60, -- 2554
		backY + 16, -- 2554
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 2554
		0, -- 2554
		0.5, -- 2554
		"Left", -- 2554
		1.8, -- 2554
		0.9, -- 2554
		0.08 -- 2554
	) -- 2554
	texts:put( -- 2555
		"xs", -- 2555
		chapFooter, -- 2555
		w - marginX, -- 2555
		backY + 16, -- 2555
		toColor(PALETTE.textDim), -- 2555
		1, -- 2555
		0.5, -- 2555
		"Right", -- 2555
		1, -- 2555
		0.76, -- 2555
		0.08 -- 2555
	) -- 2555
	if frame.click and backHover then -- 2557
		self:emitSound("back") -- 2558
		return back -- 2559
	end -- 2559
	local ____temp_12 -- 2562
	if frame.mode == "touch" then -- 2562
		____temp_12 = hitStation >= 0 and hitStation == prevSelected -- 2563
	else -- 2563
		____temp_12 = hitStation >= 0 -- 2564
	end -- 2564
	local stationConfirmed = ____temp_12 -- 2562
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 2565
		if museumHidden then -- 2566
			self.chapterMuseumConfirm = true -- 2567
			self.chapterMuseumConfirmSel = 1 -- 2568
			self:emitSound("confirm") -- 2569
			self:resetInput() -- 2570
			return {type = "none"} -- 2571
		end -- 2571
		self:emitSound("start") -- 2573
		return { -- 2574
			type = "jump", -- 2575
			roomIndex = activeEntry.roomIndex, -- 2576
			zoneIdx = activeEntry.zoneIdx, -- 2577
			route = activeEntry.route, -- 2578
			gatePreset = isGateHub and self.gatePreviewPreset or nil -- 2579
		} -- 2579
	end -- 2579
	return {type = "none"} -- 2582
end -- 2001
function MenuRenderer.prototype.drawControls(self, dt, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, backLabel, canLaunchStage, allowReloadCheatSheet) -- 2586
	if backLabel == nil then -- 2596
		backLabel = "返回标题" -- 2596
	end -- 2596
	if canLaunchStage == nil then -- 2597
		canLaunchStage = true -- 2597
	end -- 2597
	if allowReloadCheatSheet == nil then -- 2598
		allowReloadCheatSheet = false -- 2598
	end -- 2598
	self.tutorialBook.modeTab = self.controlsTab -- 2600
	self.tutorialBook.modeTabManual = self.controlsTabManual -- 2601
	local res = self.tutorialBook:updateAndDraw( -- 2602
		{ -- 2603
			dt = dt, -- 2604
			left = frame.keys.left, -- 2605
			right = frame.keys.right, -- 2606
			up = frame.keys.up, -- 2607
			down = frame.keys.down, -- 2608
			confirm = frame.keys.confirm, -- 2609
			back = frame.back, -- 2610
			prevTab = frame.prevTab, -- 2611
			nextTab = frame.nextTab, -- 2612
			click = frame.click, -- 2613
			rightClick = frame.rightClick, -- 2614
			inside = frame.inside, -- 2615
			pointer = frame.pointer, -- 2616
			wheelY = frame.wheelY, -- 2617
			swipeLeft = frame.swipeLeft, -- 2618
			swipeRight = frame.swipeRight, -- 2619
			mode = frame.mode, -- 2620
			layout = frame.layout, -- 2621
			safe = frame.safe, -- 2622
			allowReloadCheatSheet = allowReloadCheatSheet -- 2623
		}, -- 2623
		uiDraw, -- 2625
		uiInkDraw, -- 2626
		uiArt, -- 2627
		uiGlow, -- 2628
		texts, -- 2629
		w, -- 2630
		h, -- 2631
		canLaunchStage, -- 2632
		backLabel, -- 2633
		function(kind) return self:emitSound(kind) end -- 2634
	) -- 2634
	self.controlsTab = self.tutorialBook.modeTab -- 2636
	self.controlsTabManual = self.tutorialBook.modeTabManual -- 2637
	if res == "back" then -- 2638
		return {type = "backTitle"} -- 2639
	end -- 2639
	if res == "startTutorial" then -- 2641
		return {type = "startTutorial"} -- 2642
	end -- 2642
	return {type = "none"} -- 2644
end -- 2586
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2648
	if frame.back then -- 2659
		self:emitSound("back") -- 2660
		return true -- 2661
	end -- 2661
	local target = getActiveTarget() -- 2664
	local rows = target:settingsRows() -- 2665
	local s = input.settings -- 2666
	if self.settingsSelected >= #rows then -- 2667
		self.settingsSelected = 0 -- 2668
	end -- 2668
	uiDraw:drawRect( -- 2671
		Rect(0, 0, w, h), -- 2671
		Color(10, 12, 19, 206) -- 2671
	) -- 2671
	local marginX = math.max( -- 2673
		96, -- 2673
		56 + math.max(frame.safe.left, frame.safe.right) -- 2673
	) -- 2673
	local topHeadY = h - 52 - frame.safe.top * 0.35 -- 2674
	local topLineY = topHeadY - 28 -- 2675
	texts:put( -- 2676
		"banner", -- 2676
		target:settingsHeaderTitle(), -- 2676
		marginX, -- 2676
		topHeadY, -- 2676
		toColor(PALETTE.textBright), -- 2676
		0, -- 2676
		0.5, -- 2676
		"Left", -- 2676
		4, -- 2676
		0.96, -- 2676
		0.1 -- 2676
	) -- 2676
	local curSummary = target:settingsHeaderSummary(input.inputMode, s) -- 2677
	texts:put( -- 2678
		"xs", -- 2678
		curSummary, -- 2678
		marginX + 224, -- 2678
		topHeadY - 4, -- 2678
		toColor(PALETTE.amberCore), -- 2678
		0, -- 2678
		0.5, -- 2678
		"Left", -- 2678
		1.4, -- 2678
		0.88, -- 2678
		0.08 -- 2678
	) -- 2678
	drawHairline( -- 2679
		uiInkDraw, -- 2679
		uiArt, -- 2679
		"set_top_line", -- 2679
		w * 0.5, -- 2679
		topLineY, -- 2679
		w - marginX * 2, -- 2679
		PALETTE.silkDim, -- 2679
		0.6, -- 2679
		true, -- 2679
		2 -- 2679
	) -- 2679
	local panelW = math.min(760, w - marginX * 2) -- 2681
	local panelX = (w - panelW) * 0.5 -- 2682
	local touchRows = frame.mode == "touch" -- 2683
	local baseRowH = touchRows and 38 or 34 -- 2684
	local defaultStep = #rows <= 6 and 48 or (touchRows and 41 or 39) -- 2685
	local topListY = topLineY - 12 -- 2687
	local footerClearY = 42 + frame.safe.bottom * 0.45 + 22 -- 2688
	local availListH = math.max(140, topListY - footerClearY) -- 2689
	local rowStep = #rows > 0 and math.min( -- 2690
		defaultStep, -- 2691
		math.floor(availListH / #rows) -- 2691
	) or defaultStep -- 2692
	local rowH = math.min( -- 2693
		baseRowH, -- 2693
		math.max(25, rowStep - 4) -- 2693
	) -- 2693
	local firstY = topListY - rowH -- 2694
	local boxes = {} -- 2696
	local i = 0 -- 2697
	do -- 2697
		i = 0 -- 2698
		while i < #rows do -- 2698
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 2699
			i = i + 1 -- 2698
		end -- 2698
	end -- 2698
	local decMinX = panelX + panelW - (touchRows and 286 or 210) -- 2701
	local incMinX = panelX + panelW - (touchRows and 145 or 96) -- 2702
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 2703
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 2704
	local prevSetSel = self.settingsSelected -- 2705
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 2706
	if self.settingsSelected ~= prevSetSel then -- 2707
		self:emitSound("hover") -- 2708
	end -- 2708
	local function applyDelta(rowId, delta) -- 2711
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 2712
		if res == "back" then -- 2713
			self:emitSound("back") -- 2714
			return true -- 2715
		end -- 2715
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 2717
			self:onAudioSettingsChanged(input) -- 2718
		end -- 2718
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 2720
			self:onAssistSettingsChanged(input) -- 2721
		end -- 2721
		if res == "control" and self.onControlSettingsChanged ~= nil then -- 2723
			self:onControlSettingsChanged(input, rowId) -- 2724
		end -- 2724
		if res == "viewport" and self.onViewportSettingsChanged ~= nil then -- 2726
			self:onViewportSettingsChanged(input) -- 2727
		end -- 2727
		if res == "display" then -- 2729
			if self.onToggleFullscreen ~= nil then -- 2730
				self:onToggleFullscreen() -- 2731
			elseif canToggleFullscreen() then -- 2732
				do -- 2732
					pcall(function() -- 2732
						App.fullScreen = not App.fullScreen -- 2734
					end) -- 2734
				end -- 2734
			end -- 2734
		end -- 2734
		if res ~= "none" then -- 2740
			self:emitSound("toggle") -- 2741
		end -- 2741
		return false -- 2743
	end -- 2711
	do -- 2711
		i = 0 -- 2746
		while i < #rows do -- 2746
			local row = rows[i + 1] -- 2747
			local box = boxes[i + 1] -- 2748
			local cy = box.y + box.height * 0.5 -- 2749
			local active = self.settingsSelected == i -- 2750
			if active then -- 2752
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2753
				drawSilkRibbon( -- 2754
					uiDraw, -- 2754
					uiArt, -- 2754
					"set_rib_" .. tostring(i), -- 2754
					panelX + panelW * 0.5, -- 2754
					cy, -- 2754
					panelW + 24, -- 2754
					rowH, -- 2754
					PALETTE.rougeSoft, -- 2754
					0.48 * breathe, -- 2754
					0 -- 2754
				) -- 2754
				drawHairline( -- 2755
					uiInkDraw, -- 2755
					uiArt, -- 2755
					"set_line_" .. tostring(i), -- 2755
					panelX + panelW * 0.5, -- 2755
					box.y + 3, -- 2755
					panelW - 24, -- 2755
					PALETTE.silkLine, -- 2755
					0.42 * breathe, -- 2755
					false, -- 2755
					2 -- 2755
				) -- 2755
				drawBlossomDot( -- 2756
					uiInkDraw, -- 2756
					uiArt, -- 2756
					"set_dot_" .. tostring(i), -- 2756
					panelX + 18, -- 2756
					cy, -- 2756
					14, -- 2756
					PALETTE.rouge, -- 2756
					0.96, -- 2756
					4 -- 2756
				) -- 2756
				fillRadialGlow( -- 2757
					uiGlow, -- 2757
					panelX + 18, -- 2757
					cy, -- 2757
					20, -- 2757
					14, -- 2757
					toColor(PALETTE.rouge, 24 * breathe), -- 2757
					Color(182, 58, 56, 0), -- 2757
					10 -- 2757
				) -- 2757
			else -- 2757
				drawBlossomDot( -- 2759
					uiInkDraw, -- 2759
					uiArt, -- 2759
					"set_dot_" .. tostring(i), -- 2759
					panelX + 18, -- 2759
					cy, -- 2759
					7, -- 2759
					PALETTE.silkDim, -- 2759
					0.42, -- 2759
					3 -- 2759
				) -- 2759
			end -- 2759
			texts:put( -- 2762
				"sm", -- 2763
				row.title, -- 2764
				panelX + 42, -- 2765
				cy, -- 2766
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2767
				0, -- 2768
				0.5, -- 2769
				"Left", -- 2770
				active and 2.4 or 1.6, -- 2771
				active and 1 or 0.88, -- 2772
				0.08 -- 2773
			) -- 2773
			local rawVal = target:settingsValueText(row.id, s, input.inputMode) -- 2776
			local val = row.id == "aspectMode" and input:getStageViewport().isPortrait and rawVal .. "（横屏生效）" or rawVal -- 2777
			if val ~= "" then -- 2780
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 2781
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 2782
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 2783
				if frame.mode == "touch" then -- 2784
					local decRect = Rect(decMinX, box.y + 2, 46, box.height - 4) -- 2785
					local incRect = Rect(panelX + panelW - 50, box.y + 2, 46, box.height - 4) -- 2786
					uiInkDraw:drawRect( -- 2787
						decRect, -- 2787
						hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 2787
						0.9, -- 2787
						toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 2787
					) -- 2787
					uiInkDraw:drawRect( -- 2788
						incRect, -- 2788
						hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 2788
						0.9, -- 2788
						toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 2788
					) -- 2788
					texts:put( -- 2789
						"sm", -- 2789
						"-", -- 2789
						decRect.x + decRect.width * 0.5, -- 2789
						cy, -- 2789
						toColor(PALETTE.textBright), -- 2789
						0.5, -- 2789
						0.5, -- 2789
						"Center", -- 2789
						0.4, -- 2789
						0.95, -- 2789
						0.06 -- 2789
					) -- 2789
					texts:put( -- 2790
						"sm", -- 2790
						"+", -- 2790
						incRect.x + incRect.width * 0.5, -- 2790
						cy, -- 2790
						toColor(PALETTE.textBright), -- 2790
						0.5, -- 2790
						0.5, -- 2790
						"Center", -- 2790
						0.4, -- 2790
						0.95, -- 2790
						0.06 -- 2790
					) -- 2790
					local valCenterX = (decRect.x + decRect.width + incRect.x) * 0.5 -- 2791
					texts:put( -- 2792
						"sm", -- 2792
						val, -- 2792
						valCenterX, -- 2792
						cy, -- 2792
						toColor(valCol), -- 2792
						0.5, -- 2792
						0.5, -- 2792
						"Center", -- 2792
						0.8, -- 2792
						active and 1 or 0.88, -- 2792
						0.08 -- 2792
					) -- 2792
				else -- 2792
					if hoverDec then -- 2794
						uiInkDraw:drawRect( -- 2795
							Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 2795
							toColor(PALETTE.rougeSoft, 90), -- 2795
							0.8, -- 2795
							toColor(PALETTE.amberCore, 165) -- 2795
						) -- 2795
					elseif hoverInc then -- 2796
						uiInkDraw:drawRect( -- 2797
							Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 2797
							toColor(PALETTE.rougeSoft, 90), -- 2797
							0.8, -- 2797
							toColor(PALETTE.amberCore, 165) -- 2797
						) -- 2797
					end -- 2797
					local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 2799
					texts:put( -- 2800
						"sm", -- 2800
						decorated, -- 2800
						panelX + panelW - 24, -- 2800
						cy, -- 2800
						toColor(valCol), -- 2800
						1, -- 2800
						0.5, -- 2800
						"Right", -- 2800
						1, -- 2800
						active and 1 or 0.86, -- 2800
						0.08 -- 2800
					) -- 2800
				end -- 2800
			end -- 2800
			i = i + 1 -- 2746
		end -- 2746
	end -- 2746
	local backY = 40 + frame.safe.bottom * 0.45 -- 2805
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 2806
	texts:put( -- 2807
		"xs", -- 2807
		hint, -- 2807
		w * 0.5, -- 2807
		backY + 14, -- 2807
		toColor(PALETTE.textDim), -- 2807
		0.5, -- 2807
		0.5, -- 2807
		"Center", -- 2807
		1.2, -- 2807
		0.84, -- 2807
		0.08 -- 2807
	) -- 2807
	if frame.rightClick then -- 2809
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 2810
			self.settingsSelected = hoverRow -- 2811
			applyDelta(rows[hoverRow + 1].id, -1) -- 2812
			self:resetInput() -- 2813
			return false -- 2814
		end -- 2814
		self:emitSound("back") -- 2816
		return true -- 2817
	end -- 2817
	if wheelOnValueRow then -- 2819
		self.settingsSelected = hoverRow -- 2820
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 2821
		self:resetInput() -- 2822
		return false -- 2823
	end -- 2823
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2826
	if hit >= 0 then -- 2827
		self.settingsSelected = hit -- 2828
		local rowId = rows[hit + 1].id -- 2829
		local clickDelta = 2 -- 2830
		if rowId ~= "back" then -- 2831
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 2832
				clickDelta = -1 -- 2833
			elseif frame.pointer.x >= incMinX then -- 2834
				clickDelta = 1 -- 2835
			end -- 2835
		end -- 2835
		if applyDelta(rowId, clickDelta) then -- 2838
			return true -- 2839
		end -- 2839
		self:resetInput() -- 2841
		return false -- 2842
	end -- 2842
	if frame.keys.left or frame.prevTab then -- 2844
		local id = rows[self.settingsSelected + 1].id -- 2845
		if id ~= "back" then -- 2846
			applyDelta(id, -1) -- 2847
			self:resetInput() -- 2848
		end -- 2848
		return false -- 2850
	end -- 2850
	if frame.keys.right or frame.nextTab then -- 2852
		local id = rows[self.settingsSelected + 1].id -- 2853
		if id ~= "back" then -- 2854
			applyDelta(id, 1) -- 2855
			self:resetInput() -- 2856
		end -- 2856
		return false -- 2858
	end -- 2858
	if frame.keys.confirm then -- 2860
		local id = rows[self.settingsSelected + 1].id -- 2861
		if applyDelta(id, 2) then -- 2862
			return true -- 2863
		end -- 2863
		self:resetInput() -- 2865
		return false -- 2866
	end -- 2866
	return false -- 2868
end -- 2648
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots, isTutorialStage) -- 2876
	if assistHintsEnabled == nil then -- 2887
		assistHintsEnabled = true -- 2887
	end -- 2887
	if safeUi == nil then -- 2889
		safeUi = ZERO_SAFE_INSETS -- 2889
	end -- 2889
	if isMaleRoguelike == nil then -- 2890
		isMaleRoguelike = false -- 2890
	end -- 2890
	if showLedgerEntry == nil then -- 2891
		showLedgerEntry = false -- 2891
	end -- 2891
	if canSaveSlots == nil then -- 2893
		canSaveSlots = false -- 2893
	end -- 2893
	if isTutorialStage == nil then -- 2894
		isTutorialStage = false -- 2894
	end -- 2894
	self.time = self.time + dt -- 2896
	local frame = self:readFrame(input, uiScale, safeUi) -- 2897
	if self.unsavedExit ~= nil then -- 2899
		return self:drawUnsavedExit( -- 2900
			self.unsavedExit, -- 2900
			frame, -- 2900
			uiDraw, -- 2900
			uiInkDraw, -- 2900
			uiArt, -- 2900
			texts, -- 2900
			w, -- 2900
			h -- 2900
		) -- 2900
	end -- 2900
	if self.pauseShowControls then -- 2903
		local allowReload = isMaleRoguelike or input.settings.reloadTipSeen -- 2904
		local ctrlAct = self:drawControls( -- 2905
			dt, -- 2905
			frame, -- 2905
			uiDraw, -- 2905
			uiInkDraw, -- 2905
			uiArt, -- 2905
			uiGlow, -- 2905
			texts, -- 2905
			w, -- 2905
			h, -- 2905
			"返回暂停", -- 2905
			false, -- 2905
			allowReload -- 2905
		) -- 2905
		if ctrlAct.type == "backTitle" then -- 2906
			self.pauseShowControls = false -- 2907
			self:resetInput() -- 2908
		end -- 2908
		return {type = "none"} -- 2910
	end -- 2910
	if self.pauseShowSettings then -- 2913
		if self:drawPauseSettings( -- 2914
			frame, -- 2914
			input, -- 2914
			uiDraw, -- 2914
			uiInkDraw, -- 2914
			uiArt, -- 2914
			uiGlow, -- 2914
			texts, -- 2914
			w, -- 2914
			h -- 2914
		) then -- 2914
			self.pauseShowSettings = false -- 2915
			self:resetInput() -- 2916
		end -- 2916
		return {type = "none"} -- 2918
	end -- 2918
	if self.pauseShowSaves then -- 2921
		local saveAct = self:drawSavesPanel( -- 2922
			frame, -- 2922
			uiDraw, -- 2922
			uiInkDraw, -- 2922
			uiArt, -- 2922
			uiGlow, -- 2922
			texts, -- 2922
			w, -- 2922
			h, -- 2922
			true, -- 2922
			canSaveSlots -- 2922
		) -- 2922
		if saveAct.type == "backPause" then -- 2923
			self.pauseShowSaves = false -- 2924
			self:resetInput() -- 2925
			return {type = "none"} -- 2926
		end -- 2926
		if saveAct.type == "loadSlot" then -- 2928
			self.pauseShowSaves = false -- 2929
			return saveAct -- 2930
		end -- 2930
		return saveAct -- 2932
	end -- 2932
	if frame.back or frame.rightClick then -- 2935
		self.pauseShowControls = false -- 2936
		self.pauseShowSettings = false -- 2937
		self.pauseShowSaves = false -- 2938
		self:emitSound("pauseClose") -- 2939
		return {type = "resume"} -- 2940
	end -- 2940
	local allowFs = canToggleFullscreen() -- 2943
	local allowQuit = canQuitApp() -- 2944
	local pauseItems = __TS__ArrayFilter( -- 2945
		PAUSE_ITEMS, -- 2945
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) and (not isTutorialStage or item.id ~= "saves") end -- 2945
	) -- 2945
	if self.pauseSelected >= #pauseItems then -- 2951
		self.pauseSelected = 0 -- 2952
	end -- 2952
	uiDraw:drawRect( -- 2955
		Rect(0, 0, w, h), -- 2955
		Color(8, 10, 16, 102) -- 2955
	) -- 2955
	fillHGradRect( -- 2956
		uiDraw, -- 2956
		0, -- 2956
		0, -- 2956
		w * 0.27 + frame.safe.left, -- 2956
		h, -- 2956
		Color(9, 11, 18, 232), -- 2956
		Color(10, 13, 21, 198) -- 2956
	) -- 2956
	fillHGradRect( -- 2957
		uiDraw, -- 2957
		w * 0.27 + frame.safe.left, -- 2957
		0, -- 2957
		w * 0.21, -- 2957
		h, -- 2957
		Color(10, 13, 21, 198), -- 2957
		Color(10, 13, 21, 0) -- 2957
	) -- 2957
	local menuX = 110 + frame.safe.left * 0.6 -- 2959
	local veryCompact = #pauseItems >= 10 -- 2960
	local compact = #pauseItems > 8 -- 2961
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 2962
	uiArt:tryPlace( -- 2963
		"ink_vstream", -- 2963
		"pause_vstream", -- 2963
		menuX - 32, -- 2963
		h * 0.5, -- 2963
		34, -- 2963
		h * 0.78, -- 2963
		{ -- 2963
			color = toColor(PALETTE.silkDim), -- 2964
			opacity = 0.48, -- 2964
			layer = 1 -- 2964
		} -- 2964
	) -- 2964
	drawMistCurve( -- 2966
		uiArt, -- 2966
		"pause_mist", -- 2966
		menuX + 118, -- 2966
		headY - 8, -- 2966
		290, -- 2966
		72, -- 2966
		PALETTE.jadeMist, -- 2966
		0.2, -- 2966
		-1 -- 2966
	) -- 2966
	texts:put( -- 2968
		"banner", -- 2968
		"暂歇", -- 2968
		menuX + 16, -- 2968
		headY, -- 2968
		toColor(PALETTE.textBright), -- 2968
		0, -- 2968
		0.5, -- 2968
		"Left", -- 2968
		10, -- 2968
		0.98, -- 2968
		0.1 -- 2968
	) -- 2968
	texts:put( -- 2969
		"xs", -- 2969
		"月夜暂驻 · 卷页留痕", -- 2969
		menuX + 18, -- 2969
		headY - 36, -- 2969
		toColor(PALETTE.textDim), -- 2969
		0, -- 2969
		0.5, -- 2969
		"Left", -- 2969
		2, -- 2969
		0.8, -- 2969
		0.08 -- 2969
	) -- 2969
	drawHairline( -- 2970
		uiInkDraw, -- 2970
		uiArt, -- 2970
		"pause_div", -- 2970
		menuX + 124, -- 2970
		headY - 56, -- 2970
		240, -- 2970
		PALETTE.silkDim, -- 2970
		0.58, -- 2970
		true, -- 2970
		2 -- 2970
	) -- 2970
	local touchPause = frame.mode == "touch" -- 2972
	local rowStep = veryCompact and (touchPause and 39 or 37) or (compact and 42 or 46) -- 2973
	local rowH = veryCompact and (touchPause and 36 or 32) or (compact and (touchPause and 40 or 36) or 38) -- 2974
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 2975
	local boxes = {} -- 2976
	local i = 0 -- 2977
	do -- 2977
		i = 0 -- 2978
		while i < #pauseItems do -- 2978
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH) -- 2979
			i = i + 1 -- 2978
		end -- 2978
	end -- 2978
	local prevPauseSel = self.pauseSelected -- 2981
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 2982
	if self.pauseSelected ~= prevPauseSel then -- 2983
		self:emitSound("hover") -- 2984
	end -- 2984
	do -- 2984
		i = 0 -- 2987
		while i < #pauseItems do -- 2987
			local iy = boxes[i + 1].y -- 2988
			local active = self.pauseSelected == i -- 2989
			local cy = iy + rowH * 0.5 -- 2990
			local shiftX = active and 10 or 0 -- 2991
			local item = pauseItems[i + 1] -- 2992
			local label = item.zh -- 2993
			if item.id == "retry" and isTutorialStage then -- 2994
				label = "重练当前小节" -- 2995
			elseif item.id == "chapters" and isTutorialStage then -- 2996
				label = "跳过当前小节" -- 2997
			elseif item.id == "retry" and isMaleRoguelike then -- 2998
				label = "重开本轮护送" -- 2999
			elseif item.id == "assist" then -- 3000
				label = assistHintsEnabled and "游戏辅助：开" or "游戏辅助：关" -- 3001
			elseif item.id == "fullscreen" then -- 3002
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 3003
			elseif item.id == "settings" then -- 3004
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 3005
			end -- 3005
			if active then -- 3008
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 3009
				drawSilkRibbon( -- 3010
					uiDraw, -- 3010
					uiArt, -- 3010
					"pause_rib_" .. tostring(i), -- 3010
					menuX + 116, -- 3010
					cy, -- 3010
					282, -- 3010
					rowH, -- 3010
					PALETTE.rougeSoft, -- 3010
					0.54 * breathe, -- 3010
					0 -- 3010
				) -- 3010
				drawHairline( -- 3011
					uiInkDraw, -- 3011
					uiArt, -- 3011
					"pause_line_" .. tostring(i), -- 3011
					menuX + 106, -- 3011
					iy + 3, -- 3011
					210, -- 3011
					PALETTE.silkLine, -- 3011
					0.42 * breathe, -- 3011
					false, -- 3011
					2 -- 3011
				) -- 3011
				drawBlossomDot( -- 3012
					uiInkDraw, -- 3012
					uiArt, -- 3012
					"pause_dot_" .. tostring(i), -- 3012
					menuX + 12, -- 3012
					cy, -- 3012
					15, -- 3012
					PALETTE.rouge, -- 3012
					0.96, -- 3012
					4 -- 3012
				) -- 3012
				fillRadialGlow( -- 3013
					uiGlow, -- 3013
					menuX + 12, -- 3013
					cy, -- 3013
					22, -- 3013
					16, -- 3013
					toColor(PALETTE.rouge, 26 * breathe), -- 3013
					Color(182, 58, 56, 0), -- 3013
					10 -- 3013
				) -- 3013
			else -- 3013
				drawBlossomDot( -- 3015
					uiInkDraw, -- 3015
					uiArt, -- 3015
					"pause_dot_" .. tostring(i), -- 3015
					menuX + 12, -- 3015
					cy, -- 3015
					8, -- 3015
					PALETTE.silkDim, -- 3015
					0.4, -- 3015
					3 -- 3015
				) -- 3015
			end -- 3015
			texts:put( -- 3018
				compact and "sm" or "md", -- 3019
				label, -- 3020
				menuX + 32 + shiftX, -- 3021
				cy, -- 3022
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 3023
				0, -- 3024
				0.5, -- 3025
				"Left", -- 3026
				active and 3.4 or 2.2, -- 3027
				active and 1 or 0.88, -- 3028
				0.1 -- 3029
			) -- 3029
			i = i + 1 -- 2987
		end -- 2987
	end -- 2987
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 3033
	texts:put( -- 3034
		"xs", -- 3034
		pauseFooter, -- 3034
		menuX + 12, -- 3034
		38 + frame.safe.bottom * 0.4, -- 3034
		toColor(PALETTE.textDim), -- 3034
		0, -- 3034
		0.5, -- 3034
		"Left", -- 3034
		1.2, -- 3034
		0.86, -- 3034
		0.08 -- 3034
	) -- 3034
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 3036
	if hit >= 0 or frame.keys.confirm then -- 3037
		local idx = hit >= 0 and hit or self.pauseSelected -- 3038
		local id = pauseItems[idx + 1].id -- 3039
		if id == "controls" then -- 3040
			self.tutorialBook:reset(frame.mode) -- 3041
			self.controlsTab = self.tutorialBook.modeTab -- 3042
			self.controlsTabManual = false -- 3043
			self.pauseShowControls = true -- 3044
			self:emitSound("confirm") -- 3045
			self:resetInput() -- 3046
			return {type = "none"} -- 3047
		end -- 3047
		if id == "settings" then -- 3049
			self:openPauseSettings() -- 3050
			self:emitSound("confirm") -- 3051
			return {type = "none"} -- 3052
		end -- 3052
		if id == "saves" then -- 3054
			self:openSaves(true) -- 3055
			self:emitSound("confirm") -- 3056
			return {type = "none"} -- 3057
		end -- 3057
		if id == "ledger" then -- 3059
			if onOpenLedger ~= nil then -- 3060
				onOpenLedger() -- 3061
			end -- 3061
			self.pauseShowControls = false -- 3063
			self.pauseShowSettings = false -- 3064
			self:emitSound("confirm") -- 3065
			return {type = "resume"} -- 3066
		end -- 3066
		if id == "assist" then -- 3068
			if onToggleAssist ~= nil then -- 3069
				onToggleAssist() -- 3070
			end -- 3070
			self:emitSound("toggle") -- 3072
			self:resetInput() -- 3073
			return {type = "none"} -- 3074
		end -- 3074
		if id == "fullscreen" then -- 3076
			self:emitSound("toggle") -- 3077
			self:resetInput() -- 3078
			return {type = "toggleFullscreen"} -- 3079
		end -- 3079
		self.pauseShowControls = false -- 3081
		self.pauseShowSettings = false -- 3082
		if id == "resume" then -- 3083
			self:emitSound("pauseClose") -- 3083
			return {type = "resume"} -- 3083
		end -- 3083
		if id == "retry" then -- 3084
			self:emitSound("confirm") -- 3085
			return {type = isTutorialStage and "tutorialResetStep" or "retry"} -- 3086
		end -- 3086
		if id == "chapters" then -- 3088
			self:emitSound("confirm") -- 3089
			return {type = isTutorialStage and "tutorialSkipStep" or "openChapters"} -- 3090
		end -- 3090
		if id == "quit" then -- 3092
			self:emitSound("back") -- 3092
			return {type = "quit"} -- 3092
		end -- 3092
		self:emitSound("back") -- 3093
		return {type = "toTitle"} -- 3094
	end -- 3094
	return {type = "none"} -- 3096
end -- 2876
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3103
	if frame.back or frame.rightClick then -- 3113
		self:emitSound("back") -- 3114
		return {type = "backTitle"} -- 3115
	end -- 3115
	uiDraw:drawRect( -- 3119
		Rect(0, 0, w, h), -- 3119
		Color(7, 9, 15, 214) -- 3119
	) -- 3119
	local cx = w * 0.5 -- 3120
	local reunion = self.epilogueEnding == "reunion" -- 3121
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 3122
	drawMistCurve( -- 3123
		uiArt, -- 3123
		"ep_mist", -- 3123
		cx, -- 3123
		h * 0.62, -- 3123
		620, -- 3123
		120, -- 3123
		accentCol, -- 3123
		0.2, -- 3123
		0 -- 3123
	) -- 3123
	fillRadialGlow( -- 3124
		uiGlow, -- 3124
		cx, -- 3124
		h * 0.68, -- 3124
		220, -- 3124
		140, -- 3124
		toColor(accentCol, 28), -- 3124
		Color(10, 14, 22, 0), -- 3124
		18 -- 3124
	) -- 3124
	local titleY = h * 0.72 -- 3127
	texts:put( -- 3128
		"title", -- 3128
		"向西守望", -- 3128
		cx - 18, -- 3128
		titleY, -- 3128
		toColor(PALETTE.textBright), -- 3128
		0.5, -- 3128
		0.5, -- 3128
		"Center", -- 3128
		12, -- 3128
		0.98, -- 3128
		0.12 -- 3128
	) -- 3128
	drawLoneSeal( -- 3129
		uiInkDraw, -- 3129
		uiArt, -- 3129
		texts, -- 3129
		"ep_seal", -- 3129
		cx + 148, -- 3129
		titleY - 2, -- 3129
		24, -- 3129
		46, -- 3129
		"守", -- 3129
		"望", -- 3129
		PALETTE.sealRed, -- 3129
		PALETTE.sealText, -- 3129
		0.94, -- 3129
		4 -- 3129
	) -- 3129
	drawHairline( -- 3130
		uiInkDraw, -- 3130
		uiArt, -- 3130
		"ep_div", -- 3130
		cx, -- 3130
		titleY - 46, -- 3130
		360, -- 3130
		PALETTE.silkDim, -- 3130
		0.62, -- 3130
		true, -- 3130
		2 -- 3130
	) -- 3130
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 3132
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 3133
	texts:put( -- 3136
		"md", -- 3136
		endingTitle, -- 3136
		cx, -- 3136
		titleY - 76, -- 3136
		toColor(PALETTE.amberCore), -- 3136
		0.5, -- 3136
		0.5, -- 3136
		"Center", -- 3136
		3.2, -- 3136
		0.96, -- 3136
		0.08 -- 3136
	) -- 3136
	texts:put( -- 3137
		"sm", -- 3137
		verse, -- 3137
		cx, -- 3137
		titleY - 114, -- 3137
		toColor(PALETTE.textMid), -- 3137
		0.5, -- 3137
		0.5, -- 3137
		"Center", -- 3137
		1, -- 3137
		0.92, -- 3137
		0.08 -- 3137
	) -- 3137
	if self.epilogueBothCleared then -- 3139
		drawSilkVeil( -- 3140
			uiDraw, -- 3140
			uiArt, -- 3140
			"ep_well_veil", -- 3140
			cx, -- 3140
			titleY - 152, -- 3140
			560, -- 3140
			30, -- 3140
			PALETTE.inkWarm, -- 3140
			0.68, -- 3140
			0 -- 3140
		) -- 3140
		texts:put( -- 3141
			"xs", -- 3141
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光", -- 3141
			cx, -- 3141
			titleY - 152, -- 3141
			toColor(PALETTE.cyanCore), -- 3141
			0.5, -- 3141
			0.5, -- 3141
			"Center", -- 3141
			1, -- 3141
			0.9, -- 3141
			0.08 -- 3141
		) -- 3141
	end -- 3141
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 3144
	local btnW = 286 -- 3149
	local btnH = 44 -- 3150
	local gap = 14 -- 3151
	local baseY = math.max(150, h * 0.34) -- 3152
	local boxes = {} -- 3153
	local i = 0 -- 3154
	do -- 3154
		i = 0 -- 3155
		while i < #items do -- 3155
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 3156
			i = i + 1 -- 3155
		end -- 3155
	end -- 3155
	local prevEpSel = self.epilogueSelected -- 3158
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 3159
	if self.epilogueSelected ~= prevEpSel then -- 3160
		self:emitSound("hover") -- 3161
	end -- 3161
	do -- 3161
		i = 0 -- 3164
		while i < #items do -- 3164
			local box = boxes[i + 1] -- 3165
			local active = self.epilogueSelected == i -- 3166
			local cy = box.y + box.height * 0.5 -- 3167
			if active then -- 3168
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 3169
				drawSilkRibbon( -- 3170
					uiDraw, -- 3170
					uiArt, -- 3170
					"ep_rib_" .. tostring(i), -- 3170
					cx, -- 3170
					cy, -- 3170
					btnW + 24, -- 3170
					btnH, -- 3170
					PALETTE.rougeSoft, -- 3170
					0.62 * breathe, -- 3170
					0 -- 3170
				) -- 3170
				drawHairline( -- 3171
					uiInkDraw, -- 3171
					uiArt, -- 3171
					"ep_line_" .. tostring(i), -- 3171
					cx, -- 3171
					box.y + 3, -- 3171
					btnW - 44, -- 3171
					PALETTE.silkLine, -- 3171
					0.48 * breathe, -- 3171
					false, -- 3171
					2 -- 3171
				) -- 3171
				drawBlossomDot( -- 3172
					uiInkDraw, -- 3172
					uiArt, -- 3172
					"ep_dot_" .. tostring(i), -- 3172
					box.x + 22, -- 3172
					cy, -- 3172
					13, -- 3172
					PALETTE.rouge, -- 3172
					0.96, -- 3172
					4 -- 3172
				) -- 3172
			else -- 3172
				drawSilkVeil( -- 3174
					uiDraw, -- 3174
					uiArt, -- 3174
					"ep_idle_" .. tostring(i), -- 3174
					cx, -- 3174
					cy, -- 3174
					btnW, -- 3174
					btnH - 2, -- 3174
					PALETTE.inkWash, -- 3174
					0.58, -- 3174
					0 -- 3174
				) -- 3174
				drawBlossomDot( -- 3175
					uiInkDraw, -- 3175
					uiArt, -- 3175
					"ep_dot_" .. tostring(i), -- 3175
					box.x + 22, -- 3175
					cy, -- 3175
					8, -- 3175
					PALETTE.silkDim, -- 3175
					0.42, -- 3175
					3 -- 3175
				) -- 3175
			end -- 3175
			texts:put( -- 3177
				"sm", -- 3178
				items[i + 1].zh, -- 3179
				cx + 6, -- 3180
				cy, -- 3181
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 3182
				0.5, -- 3183
				0.5, -- 3184
				"Center", -- 3185
				active and 2.6 or 1.6, -- 3186
				active and 1 or 0.88, -- 3187
				0.08 -- 3188
			) -- 3188
			i = i + 1 -- 3164
		end -- 3164
	end -- 3164
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 3192
	texts:put( -- 3193
		"xs", -- 3193
		footer, -- 3193
		cx, -- 3193
		38 + frame.safe.bottom * 0.4, -- 3193
		toColor(PALETTE.textDim), -- 3193
		0.5, -- 3193
		0.5, -- 3193
		"Center", -- 3193
		1.2, -- 3193
		0.84, -- 3193
		0.08 -- 3193
	) -- 3193
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 3195
	if hit >= 0 or frame.keys.confirm then -- 3196
		local idx = hit >= 0 and hit or self.epilogueSelected -- 3197
		local id = items[idx + 1].id -- 3198
		if id == "history" then -- 3199
			self:emitSound("confirm") -- 3199
			return {type = "openHistory"} -- 3199
		end -- 3199
		if id == "replay" then -- 3200
			self:emitSound("start") -- 3200
			return {type = "replayStory"} -- 3200
		end -- 3200
		self:emitSound("back") -- 3201
		return {type = "backTitle"} -- 3202
	end -- 3202
	return {type = "none"} -- 3204
end -- 3103
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3211
	if frame.back or frame.rightClick then -- 3221
		self:emitSound("back") -- 3222
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3223
	end -- 3223
	local total = #HISTORY_CARDS -- 3226
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 or frame.swipeRight then -- 3227
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 3228
		self:emitSound("toggle") -- 3229
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 or frame.swipeLeft then -- 3230
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 3231
		self:emitSound("toggle") -- 3232
	end -- 3232
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 3234
	uiDraw:drawRect( -- 3236
		Rect(0, 0, w, h), -- 3236
		Color(7, 9, 15, 206) -- 3236
	) -- 3236
	local cx = w * 0.5 -- 3237
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 3238
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 3239
	local px = cx - pageW * 0.5 -- 3240
	local py = (h - pageH) * 0.5 + 14 -- 3241
	local midY = py + pageH * 0.5 -- 3242
	uiArt:tryPlace( -- 3244
		"ink_frame_mask", -- 3244
		"hist_shadow", -- 3244
		cx, -- 3244
		midY - 6, -- 3244
		pageW + 52, -- 3244
		pageH + 46, -- 3244
		{ -- 3244
			color = toColor(PALETTE.voidDark), -- 3245
			opacity = 0.84, -- 3245
			layer = -1 -- 3245
		} -- 3245
	) -- 3245
	if not uiArt:tryPlace( -- 3247
		"ink_song_paper", -- 3247
		"hist_paper", -- 3247
		cx, -- 3247
		midY, -- 3247
		pageW, -- 3247
		pageH, -- 3247
		{opacity = 0.98, layer = 1} -- 3247
	) then -- 3247
		uiDraw:drawRect( -- 3248
			Rect(px, py, pageW, pageH), -- 3248
			toColor(PALETTE.xuanPaper, 248), -- 3248
			1, -- 3248
			toColor(PALETTE.silkDim, 180) -- 3248
		) -- 3248
	end -- 3248
	fillRadialGlow( -- 3250
		uiGlow, -- 3250
		cx, -- 3250
		midY + 40, -- 3250
		260, -- 3250
		140, -- 3250
		Color(236, 224, 202, 16), -- 3250
		Color(236, 224, 202, 0), -- 3250
		14 -- 3250
	) -- 3250
	local inX = px + 42 -- 3253
	local inY = py + 32 -- 3254
	local inW = pageW - 84 -- 3255
	local inH = pageH - 64 -- 3256
	local redSilk = toColor(PALETTE.rouge, 118) -- 3257
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 3258
	uiInkDraw:drawRect( -- 3259
		Rect(inX, inY, inW, inH), -- 3259
		Color(0, 0, 0, 0), -- 3259
		0.95, -- 3259
		redSilk -- 3259
	) -- 3259
	uiInkDraw:drawRect( -- 3260
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 3260
		Color(0, 0, 0, 0), -- 3260
		0.55, -- 3260
		redSilkFaint -- 3260
	) -- 3260
	local headY = inY + inH - 30 -- 3263
	texts:put( -- 3264
		"md", -- 3264
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 3264
		inX + 20, -- 3264
		headY, -- 3264
		toColor(PALETTE.xuanInk), -- 3264
		0, -- 3264
		0.5, -- 3264
		"Left", -- 3264
		2, -- 3264
		0.96, -- 3264
		0 -- 3264
	) -- 3264
	texts:put( -- 3265
		"xs", -- 3265
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 3265
		inX + inW - 20, -- 3265
		headY, -- 3265
		toColor(PALETTE.rouge), -- 3265
		1, -- 3265
		0.5, -- 3265
		"Right", -- 3265
		1.8, -- 3265
		0.88, -- 3265
		0 -- 3265
	) -- 3265
	uiInkDraw:drawSegment( -- 3266
		Vec2(inX + 14, headY - 22), -- 3266
		Vec2(inX + inW - 14, headY - 22), -- 3266
		0.85, -- 3266
		redSilk -- 3266
	) -- 3266
	texts:put( -- 3269
		"xs", -- 3269
		card.subtitle, -- 3269
		inX + 20, -- 3269
		headY - 42, -- 3269
		toColor(PALETTE.xuanInkSub), -- 3269
		0, -- 3269
		0.5, -- 3269
		"Left", -- 3269
		1.4, -- 3269
		0.86, -- 3269
		0 -- 3269
	) -- 3269
	local function wrapZh(src, maxUnits) -- 3272
		local out = {} -- 3273
		local buf = "" -- 3274
		local units = 0 -- 3275
		local ci = 0 -- 3276
		while ci < #src do -- 3277
			local b = __TS__StringCharCodeAt(src, ci) -- 3278
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 3279
			local ch = __TS__StringSlice(src, ci, ci + step) -- 3280
			local u = b < 128 and 0.56 or 1.02 -- 3281
			if units + u > maxUnits and buf ~= "" then -- 3282
				out[#out + 1] = buf -- 3283
				buf = ch -- 3284
				units = u -- 3285
			else -- 3285
				buf = buf .. ch -- 3287
				units = units + u -- 3288
			end -- 3288
			ci = ci + step -- 3290
		end -- 3290
		if buf ~= "" then -- 3292
			out[#out + 1] = buf -- 3293
		end -- 3293
		return out -- 3295
	end -- 3272
	local charsPerLine = math.max( -- 3298
		24, -- 3298
		math.floor((inW - 44) / 20) -- 3298
	) -- 3298
	local cursorY = headY - 76 -- 3299
	local pi = 0 -- 3300
	do -- 3300
		pi = 0 -- 3301
		while pi < #card.paragraphs do -- 3301
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 3302
			local li = 0 -- 3303
			do -- 3303
				li = 0 -- 3304
				while li < #lines do -- 3304
					texts:put( -- 3305
						"sm", -- 3305
						lines[li + 1], -- 3305
						inX + 22, -- 3305
						cursorY, -- 3305
						toColor(PALETTE.xuanInk), -- 3305
						0, -- 3305
						0.5, -- 3305
						"Left", -- 3305
						0.6, -- 3305
						0.94, -- 3305
						0 -- 3305
					) -- 3305
					cursorY = cursorY - 30 -- 3306
					li = li + 1 -- 3304
				end -- 3304
			end -- 3304
			cursorY = cursorY - 12 -- 3308
			pi = pi + 1 -- 3301
		end -- 3301
	end -- 3301
	local footY = inY + 26 -- 3312
	uiInkDraw:drawSegment( -- 3313
		Vec2(inX + 14, footY + 20), -- 3313
		Vec2(inX + inW - 14, footY + 20), -- 3313
		0.6, -- 3313
		redSilkFaint -- 3313
	) -- 3313
	texts:put( -- 3314
		"xs", -- 3314
		card.footnote, -- 3314
		inX + 20, -- 3314
		footY, -- 3314
		toColor(PALETTE.xuanInkSub), -- 3314
		0, -- 3314
		0.5, -- 3314
		"Left", -- 3314
		0.4, -- 3314
		0.84, -- 3314
		0 -- 3314
	) -- 3314
	local touchNav = frame.mode == "touch" -- 3317
	local navH = touchNav and 44 or 34 -- 3318
	local navW = touchNav and 152 or 132 -- 3319
	local navY = math.max(24, py - (navH + 12)) -- 3320
	local prevBox = Rect(cx - navW - 158, navY, navW, navH) -- 3321
	local nextBox = Rect(cx + 158, navY, navW, navH) -- 3322
	local backBox = Rect(cx - 94, navY, 188, navH) -- 3323
	local function drawNavBtn(box, tag, label) -- 3325
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 3326
		drawSilkVeil( -- 3327
			uiDraw, -- 3327
			uiArt, -- 3327
			"hist_btn_" .. tag, -- 3327
			box.x + box.width * 0.5, -- 3327
			box.y + box.height * 0.5, -- 3327
			box.width, -- 3327
			box.height, -- 3327
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 3327
			hover and 0.86 or 0.72, -- 3327
			2 -- 3327
		) -- 3327
		texts:put( -- 3328
			"xs", -- 3328
			label, -- 3328
			box.x + box.width * 0.5, -- 3328
			box.y + box.height * 0.5, -- 3328
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 3328
			0.5, -- 3328
			0.5, -- 3328
			"Center", -- 3328
			1.4, -- 3328
			0.94, -- 3328
			0.08 -- 3328
		) -- 3328
		return hover and frame.click -- 3329
	end -- 3325
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 3332
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 3333
		self:emitSound("toggle") -- 3334
	end -- 3334
	if drawNavBtn(nextBox, "next", "下一篇") then -- 3336
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 3337
		self:emitSound("toggle") -- 3338
	end -- 3338
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 3340
		self:emitSound("back") -- 3341
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3342
	end -- 3342
	if frame.keys.confirm then -- 3345
		if self.historyCardIndex + 1 < total then -- 3346
			self.historyCardIndex = self.historyCardIndex + 1 -- 3347
			self:emitSound("toggle") -- 3348
		else -- 3348
			self:emitSound("back") -- 3350
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3351
		end -- 3351
	end -- 3351
	return {type = "none"} -- 3354
end -- 3211
return ____exports -- 3211
