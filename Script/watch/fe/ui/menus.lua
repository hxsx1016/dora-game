-- [ts]: menus.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayFindIndex = ____lualib.__TS__ArrayFindIndex -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__StringSlice = ____lualib.__TS__StringSlice -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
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
local ____target = require("Script.watch.target") -- 30
local getActiveTarget = ____target.getActiveTarget -- 30
local ____dialogues = require("Script.watch.dialogues") -- 31
local HISTORY_CARDS = ____dialogues.HISTORY_CARDS -- 31
local ____assets = require("Script.watch.fe.assets") -- 33
local ASSET_SLOTS = ____assets.ASSET_SLOTS -- 33
local ____theme = require("Script.watch.fe.theme") -- 35
local PALETTE = ____theme.PALETTE -- 36
local drawBlossomDot = ____theme.drawBlossomDot -- 38
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 39
local drawHairline = ____theme.drawHairline -- 40
local drawLoneSeal = ____theme.drawLoneSeal -- 41
local drawMistCurve = ____theme.drawMistCurve -- 42
local drawSilkKeycap = ____theme.drawSilkKeycap -- 43
local drawSilkRibbon = ____theme.drawSilkRibbon -- 44
local drawSilkVeil = ____theme.drawSilkVeil -- 45
local fillHGradRect = ____theme.fillHGradRect -- 46
local fillRadialGlow = ____theme.fillRadialGlow -- 47
local fillVGradRect = ____theme.fillVGradRect -- 48
local themeOf = ____theme.themeOf -- 49
local toColor = ____theme.toColor -- 50
local visualTextWidth = ____theme.visualTextWidth -- 51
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
local function drawDiamond(draw, cx, cy, r, fill, borderW, borderCol) -- 488
	if borderW == nil then -- 488
		borderW = 0 -- 494
	end -- 494
	local pts = { -- 497
		Vec2(cx, cy + r), -- 498
		Vec2(cx + r, cy), -- 499
		Vec2(cx, cy - r), -- 500
		Vec2(cx - r, cy) -- 501
	} -- 501
	if borderW > 0 and borderCol ~= nil then -- 501
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 504
	else -- 504
		draw:drawPolygon(pts, fill) -- 506
	end -- 506
end -- 488
local function drawDashedSegment(draw, x0, y0, x1, y1, width, color, dash, gap) -- 510
	if dash == nil then -- 510
		dash = 6 -- 518
	end -- 518
	if gap == nil then -- 518
		gap = 5 -- 519
	end -- 519
	local dx = x1 - x0 -- 521
	local dy = y1 - y0 -- 522
	local len = math.sqrt(dx * dx + dy * dy) -- 523
	if len < 1 then -- 523
		return -- 525
	end -- 525
	local ux = dx / len -- 527
	local uy = dy / len -- 528
	local d = 0 -- 529
	while d < len do -- 529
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
				if c.track ~= track then -- 567
					goto __continue33 -- 569
				end -- 569
				local dist = math.abs(c.col - col) -- 571
				if dist < bestDist then -- 571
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
	self.settingsClearConfirm = false -- 670
	self.settingsClearSel = 1 -- 671
	self.saveConfirmKind = "" -- 673
	self.saveConfirmSlot = 1 -- 674
	self.saveConfirmSel = 1 -- 675
	self.controlsTabManual = false -- 676
	self.queuedKeys = {} -- 677
	self.queuedBack = false -- 678
	self.queuedSkip = false -- 679
	self.queuedPrevTab = false -- 680
	self.queuedNextTab = false -- 681
	self.splashTime = 0 -- 682
	self.splashGuardT = 0 -- 683
	self.time = 0 -- 684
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
	if index < 0 or index >= #CHAPTERS then -- 627
		return nil -- 629
	end -- 629
	local ____opt_0 = computeChapterLayout(w, h, safe).stations[index + 1] -- 629
	return ____opt_0 and ____opt_0.box -- 631
end -- 627
function MenuRenderer.prototype.emitSound(self, kind) -- 650
	if self.onUiSound ~= nil then -- 650
		self:onUiSound(kind) -- 652
	end -- 652
end -- 650
function MenuRenderer.prototype.resetSplash(self) -- 686
	self.splashTime = 0 -- 687
	self.splashGuardT = 0 -- 688
	self.queuedSkip = false -- 689
	self:resetInput() -- 690
end -- 686
function MenuRenderer.prototype.focusQuit(self, screen) -- 694
	if screen == "title" then -- 694
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 696
			TITLE_ITEMS, -- 698
			function(____, it) return it.id ~= "quit" end -- 698
		) -- 698
		local items = self.hasSession and ({ -- 699
			{id = "continue", zh = "继续游戏"}, -- 700
			table.unpack(baseItems) -- 700
		}) or baseItems -- 700
		local qIdx = __TS__ArrayFindIndex( -- 702
			items, -- 702
			function(____, it) return it.id == "quit" end -- 702
		) -- 702
		if qIdx >= 0 then -- 702
			self.selected = qIdx -- 704
		end -- 704
		self.titleConfirmNewGame = false -- 706
	elseif screen == "play" then -- 706
		self.unsavedExit = nil -- 708
		self.pauseShowControls = false -- 709
		self.pauseShowSettings = false -- 710
		self.pauseShowSaves = false -- 711
		self.saveConfirmKind = "" -- 712
		local allowFs = canToggleFullscreen() -- 713
		local allowQuit = canQuitApp() -- 714
		local pauseItems = __TS__ArrayFilter( -- 715
			PAUSE_ITEMS, -- 715
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 715
		) -- 715
		local qIdx = __TS__ArrayFindIndex( -- 720
			pauseItems, -- 720
			function(____, item) return item.id == "quit" end -- 720
		) -- 720
		if qIdx >= 0 then -- 720
			self.pauseSelected = qIdx -- 722
		end -- 722
	end -- 722
	self:resetInput() -- 725
end -- 694
function MenuRenderer.prototype.isShowingPauseControls(self) -- 728
	return self.pauseShowControls -- 729
end -- 728
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 732
	return self.pauseShowSettings -- 733
end -- 732
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 736
	return self.pauseShowSaves -- 737
end -- 736
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 740
	return self.titleConfirmNewGame -- 741
end -- 740
function MenuRenderer.prototype.isShowingTitleTutorialPrompt(self) -- 744
	return self.titleTutorialPrompt -- 745
end -- 744
function MenuRenderer.prototype.isShowingChapterMuseumConfirm(self) -- 748
	return self.chapterMuseumConfirm -- 749
end -- 748
function MenuRenderer.prototype.refreshSaveSlots(self) -- 752
	self.saveSlots = listSaveSlots() -- 753
	local best -- 755
	local i = 0 -- 756
	do -- 756
		i = 0 -- 757
		while i < #self.saveSlots do -- 757
			do -- 757
				local slot = self.saveSlots[i + 1] -- 758
				if not slot.exists then -- 758
					goto __continue62 -- 760
				end -- 760
				if best == nil or slot.savedAt > best.savedAt then -- 760
					best = slot -- 763
				end -- 763
			end -- 763
			::__continue62:: -- 763
			i = i + 1 -- 757
		end -- 757
	end -- 757
	self.hasSession = best ~= nil -- 766
	self.sessionRoute = best ~= nil and best.route or "" -- 767
	self:setSessionRoomKey(best ~= nil and best.roomKey or "") -- 768
end -- 752
function MenuRenderer.prototype.openSaves(self, fromPause) -- 771
	if fromPause == nil then -- 771
		fromPause = false -- 771
	end -- 771
	self:refreshSaveSlots() -- 772
	self.saveSelected = fromPause and 1 or 0 -- 773
	self.saveActionSelected = 0 -- 774
	self.saveConfirmKind = "" -- 775
	self.saveConfirmSel = 1 -- 776
	self.pauseShowControls = false -- 777
	self.pauseShowSettings = false -- 778
	self.pauseShowSaves = fromPause -- 779
	self:resetInput() -- 780
end -- 771
function MenuRenderer.prototype.openSettings(self) -- 783
	self.settingsSelected = 0 -- 784
	self.settingsClearConfirm = false -- 785
	self.settingsClearSel = 1 -- 786
	self.titleConfirmNewGame = false -- 787
	self:resetInput() -- 788
end -- 783
function MenuRenderer.prototype.openPauseSettings(self) -- 791
	self.pauseShowControls = false -- 792
	self.pauseShowSaves = false -- 793
	self.pauseShowSettings = true -- 794
	self.settingsSelected = 0 -- 795
	self:resetInput() -- 796
end -- 791
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 799
	return self.chaptersFromPause -- 800
end -- 799
function MenuRenderer.prototype.openChapters(self, roomIndex, route, zoneIdx) -- 803
	if route == nil then -- 803
		route = "" -- 803
	end -- 803
	self.unsavedExit = nil -- 804
	self.chaptersFromPause = roomIndex ~= nil -- 805
	self.chapterMuseumConfirm = false -- 806
	self.chapterMuseumConfirmSel = 1 -- 807
	local targetKey = roomIndex ~= nil and ROOMS[roomIndex + 1] ~= nil and ROOMS[roomIndex + 1].key or "" -- 808
	local desiredRoute = route ~= "" and route or (targetKey == "tower" and "child" or "") -- 809
	local found = __TS__ArrayFindIndex( -- 812
		CHAPTERS, -- 812
		function(____, chapter) return chapter.roomIndex == roomIndex and (zoneIdx == nil or chapter.zoneIdx == nil or chapter.zoneIdx == zoneIdx) and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 812
	) -- 812
	if found < 0 and roomIndex ~= nil then -- 812
		found = __TS__ArrayFindIndex( -- 816
			CHAPTERS, -- 816
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 816
		) -- 816
	end -- 816
	self.chapterSelected = math.max(0, found) -- 819
	local ____opt_2 = CHAPTERS[self.chapterSelected + 1] -- 819
	if ____opt_2 and ____opt_2.isEnding then -- 819
		self.lastEndingSelected = self.chapterSelected -- 821
	end -- 821
	self.pauseShowControls = false -- 823
	self.pauseShowSettings = false -- 824
	self.pauseShowSaves = false -- 825
	self.titleConfirmNewGame = false -- 826
	self:resetInput() -- 827
end -- 803
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 830
	self.unsavedExit = action -- 831
	self.unsavedExitSel = 1 -- 832
	self.chapterMuseumConfirm = false -- 833
	self.chapterMuseumConfirmSel = 1 -- 834
	self:resetInput() -- 835
end -- 830
function MenuRenderer.prototype.openPause(self) -- 838
	self.unsavedExit = nil -- 839
	self.chapterMuseumConfirm = false -- 840
	self.chapterMuseumConfirmSel = 1 -- 841
	self.pauseSelected = 0 -- 842
	self.pauseShowControls = false -- 843
	self.pauseShowSettings = false -- 844
	self.pauseShowSaves = false -- 845
	self.saveConfirmKind = "" -- 846
	self:resetInput() -- 847
end -- 838
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 850
	if ending == nil then -- 850
		ending = "lamp" -- 850
	end -- 850
	if bothCleared == nil then -- 850
		bothCleared = false -- 850
	end -- 850
	self.epilogueEnding = ending -- 851
	self.epilogueBothCleared = bothCleared -- 852
	self.epilogueSelected = 0 -- 853
	self:resetInput() -- 854
end -- 850
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 857
	if fromEpilogue == nil then -- 857
		fromEpilogue = true -- 857
	end -- 857
	self.historyFromEpilogue = fromEpilogue -- 858
	self.historyCardIndex = 0 -- 859
	self:resetInput() -- 860
end -- 857
function MenuRenderer.prototype.triggerBack(self) -- 864
	self.queuedBack = true -- 865
end -- 864
function MenuRenderer.prototype.resetInput(self) -- 869
	self.queuedKeys = {} -- 870
	self.queuedBack = false -- 871
	self.queuedSkip = false -- 872
	self.queuedPrevTab = false -- 873
	self.queuedNextTab = false -- 874
	self.controlsTabManual = false -- 875
	self.touchPressActive = false -- 876
	self.touchMovedDist = 0 -- 877
end -- 869
function MenuRenderer.prototype.onKeyEvent(self, key) -- 881
	self.queuedSkip = true -- 882
	if key == "Up" or key == "W" then -- 882
		self.queuedKeys.up = true -- 884
	elseif key == "Down" or key == "S" then -- 884
		self.queuedKeys.down = true -- 886
	elseif key == "Left" or key == "A" then -- 886
		self.queuedKeys.left = true -- 888
	elseif key == "Right" or key == "D" then -- 888
		self.queuedKeys.right = true -- 890
	elseif key == "Return" or key == "Space" then -- 890
		self.queuedKeys.confirm = true -- 892
	elseif key == "Escape" then -- 892
		self.queuedBack = true -- 894
	elseif key == "Q" or key == "Tab" then -- 894
		self.queuedPrevTab = true -- 896
	elseif key == "E" then -- 896
		self.queuedNextTab = true -- 898
	end -- 898
end -- 881
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 902
	local queued = self.queuedKeys -- 903
	local guarded = self.splashGuardT > 0 -- 904
	local touchMode = input:isTouchMode() -- 907
	local useUiPtr = input.uiInside or input.uiPressed or input.uiReleased -- 908
	local rawX = useUiPtr and input.uiX or input.mx -- 909
	local rawY = useUiPtr and input.uiY or input.my -- 910
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 911
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 912
	local ____useUiPtr_4 -- 913
	if useUiPtr then -- 913
		____useUiPtr_4 = input.uiInside -- 913
	else -- 913
		____useUiPtr_4 = input.inside -- 913
	end -- 913
	local inside = ____useUiPtr_4 -- 913
	local ptrX = rawX / scale -- 914
	local ptrY = rawY / scale -- 915
	local click = false -- 917
	local swipeLeft = false -- 918
	local swipeRight = false -- 919
	if touchMode and useUiPtr then -- 919
		if input.uiPressed then -- 919
			self.touchPressActive = true -- 923
			self.touchStartX = ptrX -- 924
			self.touchStartY = ptrY -- 925
			self.touchMovedDist = 0 -- 926
		end -- 926
		if input.uiHeld and self.touchPressActive then -- 926
			local d = math.sqrt((ptrX - self.touchStartX) * (ptrX - self.touchStartX) + (ptrY - self.touchStartY) * (ptrY - self.touchStartY)) -- 929
			if d > self.touchMovedDist then -- 929
				self.touchMovedDist = d -- 931
			end -- 931
		end -- 931
		if input.uiReleased then -- 931
			local sdx = ptrX - self.touchStartX -- 935
			local sdy = ptrY - self.touchStartY -- 936
			if self.touchPressActive and math.abs(sdx) >= 56 and math.abs(sdx) > math.abs(sdy) * 1.4 then -- 936
				swipeLeft = sdx < 0 -- 938
				swipeRight = sdx > 0 -- 939
			elseif not self.touchPressActive or self.touchMovedDist <= 26 then -- 939
				click = input.uiInside -- 941
			end -- 941
			self.touchPressActive = false -- 943
			self.touchMovedDist = 0 -- 944
		end -- 944
	else -- 944
		local ____useUiPtr_5 -- 947
		if useUiPtr then -- 947
			____useUiPtr_5 = input.uiInside and input.uiPressed -- 947
		else -- 947
			____useUiPtr_5 = input.inside and input.fire.pressed -- 947
		end -- 947
		click = ____useUiPtr_5 -- 947
	end -- 947
	local frame = { -- 950
		keys = { -- 951
			up = queued.up == true or input.navUp, -- 952
			down = queued.down == true or input.navDown, -- 953
			left = queued.left == true or input.navLeft, -- 954
			right = queued.right == true or input.navRight, -- 955
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 956
		}, -- 956
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 958
		prevTab = self.queuedPrevTab or input.navPrevTab, -- 959
		nextTab = self.queuedNextTab or input.navNextTab, -- 960
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 961
		pointer = Vec2(ptrX, ptrY), -- 962
		inside = inside, -- 963
		click = not guarded and click, -- 964
		rightClick = not guarded and input.uiRightPressed, -- 965
		wheelY = input.uiWheelY, -- 966
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 967
		touchHeld = touchMode and input.uiHeld and inside, -- 968
		swipeLeft = not guarded and swipeLeft, -- 969
		swipeRight = not guarded and swipeRight, -- 970
		mode = input.inputMode, -- 971
		layout = input.gamepadLayout, -- 972
		safe = safe -- 973
	} -- 973
	self.queuedKeys = {} -- 975
	self.queuedBack = false -- 976
	self.queuedSkip = false -- 977
	self.queuedPrevTab = false -- 978
	self.queuedNextTab = false -- 979
	return frame -- 980
end -- 902
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 983
	if allowWheel == nil then -- 983
		allowWheel = true -- 983
	end -- 983
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 984
	if (frame.click or frame.touchHeld) and hit >= 0 then -- 984
		return hit -- 986
	end -- 986
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 986
		return (selected + #boxes - 1) % #boxes -- 989
	end -- 989
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 989
		return (selected + 1) % #boxes -- 992
	end -- 992
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 994
end -- 983
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 997
	if safeUi == nil then -- 997
		safeUi = ZERO_SAFE_INSETS -- 1013
	end -- 1013
	self.time = self.time + dt -- 1015
	if self.splashGuardT > 0 then -- 1015
		self.splashGuardT = math.max( -- 1017
			0, -- 1017
			self.splashGuardT - math.min( -- 1017
				0.05, -- 1017
				math.max(0, dt) -- 1017
			) -- 1017
		) -- 1017
	end -- 1017
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 1019
	if screen ~= "splash" or splashDissolving then -- 1019
		local artW = math.max(w, h * 16 / 9) -- 1021
		local artH = artW * 9 / 16 -- 1022
		if not backdropArt:tryPlace( -- 1022
			"title_backdrop", -- 1023
			"menu_landscape", -- 1023
			w * 0.5, -- 1023
			(h - artH) * 0.5, -- 1023
			artW, -- 1023
			artH -- 1023
		) then -- 1023
			stage:drawMenuBackdrop( -- 1024
				bgDraw, -- 1024
				bgGlow, -- 1024
				w, -- 1024
				h, -- 1024
				self.time -- 1024
			) -- 1024
		end -- 1024
	end -- 1024
	local frame = self:readFrame(input, uiScale, safeUi) -- 1028
	w = w / uiScale -- 1029
	h = h / uiScale -- 1030
	if screen == "splash" then -- 1030
		return self:drawSplash( -- 1033
			dt, -- 1033
			frame, -- 1033
			uiDraw, -- 1033
			uiArt, -- 1033
			texts, -- 1033
			w, -- 1033
			h -- 1033
		) -- 1033
	end -- 1033
	if screen == "title" then -- 1033
		return self:drawTitle( -- 1036
			frame, -- 1036
			input, -- 1036
			uiDraw, -- 1036
			uiInkDraw, -- 1036
			uiArt, -- 1036
			uiGlow, -- 1036
			texts, -- 1036
			w, -- 1036
			h -- 1036
		) -- 1036
	end -- 1036
	if screen == "chapters" then -- 1036
		if self.unsavedExit ~= nil then -- 1036
			return self:drawUnsavedExit( -- 1040
				self.unsavedExit, -- 1040
				frame, -- 1040
				uiDraw, -- 1040
				uiInkDraw, -- 1040
				uiArt, -- 1040
				texts, -- 1040
				w, -- 1040
				h -- 1040
			) -- 1040
		end -- 1040
		return self:drawChapters( -- 1042
			frame, -- 1042
			uiDraw, -- 1042
			uiInkDraw, -- 1042
			uiArt, -- 1042
			uiGlow, -- 1042
			texts, -- 1042
			w, -- 1042
			h -- 1042
		) -- 1042
	end -- 1042
	if screen == "saves" then -- 1042
		return self:drawSavesPanel( -- 1045
			frame, -- 1045
			uiDraw, -- 1045
			uiInkDraw, -- 1045
			uiArt, -- 1045
			uiGlow, -- 1045
			texts, -- 1045
			w, -- 1045
			h, -- 1045
			false, -- 1045
			false -- 1045
		) -- 1045
	end -- 1045
	if screen == "settings" then -- 1045
		if self:drawPauseSettings( -- 1045
			frame, -- 1048
			input, -- 1048
			uiDraw, -- 1048
			uiInkDraw, -- 1048
			uiArt, -- 1048
			uiGlow, -- 1048
			texts, -- 1048
			w, -- 1048
			h, -- 1048
			true -- 1048
		) then -- 1048
			return {type = "backTitle"} -- 1049
		end -- 1049
		return {type = "none"} -- 1051
	end -- 1051
	if screen == "epilogue" then -- 1051
		return self:drawEpilogue( -- 1054
			frame, -- 1054
			uiDraw, -- 1054
			uiInkDraw, -- 1054
			uiArt, -- 1054
			uiGlow, -- 1054
			texts, -- 1054
			w, -- 1054
			h -- 1054
		) -- 1054
	end -- 1054
	if screen == "history" then -- 1054
		return self:drawHistory( -- 1057
			frame, -- 1057
			uiDraw, -- 1057
			uiInkDraw, -- 1057
			uiArt, -- 1057
			uiGlow, -- 1057
			texts, -- 1057
			w, -- 1057
			h -- 1057
		) -- 1057
	end -- 1057
	return self:drawControls( -- 1059
		dt, -- 1059
		frame, -- 1059
		uiDraw, -- 1059
		uiInkDraw, -- 1059
		uiArt, -- 1059
		uiGlow, -- 1059
		texts, -- 1059
		w, -- 1059
		h, -- 1059
		"返回标题", -- 1059
		true -- 1059
	) -- 1059
end -- 997
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 1068
	local safeDt = math.min( -- 1077
		0.1, -- 1077
		math.max(0, dt) -- 1077
	) -- 1077
	self.splashTime = self.splashTime + safeDt -- 1078
	local t = self.splashTime -- 1079
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 1081
	if wantSkip or t >= 4.65 then -- 1081
		self.splashTime = 0 -- 1083
		if wantSkip then -- 1083
			self.splashGuardT = 0.18 -- 1085
		end -- 1085
		return {type = "splashDone"} -- 1087
	end -- 1087
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 1090
	local bgR = t < 2.2 and 13 or 11 -- 1091
	local bgG = t < 2.2 and 16 or 13 -- 1092
	local bgB = t < 2.2 and 24 or 19 -- 1093
	uiDraw:drawRect( -- 1094
		Rect(0, 0, w, h), -- 1094
		Color( -- 1094
			bgR, -- 1094
			bgG, -- 1094
			bgB, -- 1094
			math.floor(255 * fadeOutCurtain + 0.5) -- 1094
		) -- 1094
	) -- 1094
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 1096
		if localT <= 0 or localT >= endT then -- 1096
			return 0 -- 1097
		end -- 1097
		if localT < fadeIn then -- 1097
			local u = localT / fadeIn -- 1099
			return u * u * (3 - 2 * u) -- 1100
		end -- 1100
		if localT <= holdEnd then -- 1100
			return 1 -- 1102
		end -- 1102
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 1103
		return 1 - u * u * (3 - 2 * u) -- 1104
	end -- 1096
	if t < 2.2 then -- 1096
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 1108
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 1109
		local logoH = math.min(384, h * 0.54) * scaleBreath -- 1110
		if not uiArt:tryPlace( -- 1110
			"brand_team_logo", -- 1111
			"splash_team_logo", -- 1111
			w * 0.5, -- 1111
			h * 0.54, -- 1111
			logoH * 2, -- 1111
			logoH, -- 1111
			{opacity = alpha, layer = 2} -- 1111
		) then -- 1111
			texts:put( -- 1112
				"banner", -- 1112
				"OUTSIDER", -- 1112
				w * 0.5, -- 1112
				h * 0.52, -- 1112
				toColor(PALETTE.textBright), -- 1112
				0.5, -- 1112
				0.5, -- 1112
				"Center", -- 1112
				6, -- 1112
				alpha, -- 1112
				0 -- 1112
			) -- 1112
		end -- 1112
		texts:put( -- 1114
			"xs", -- 1114
			"Powered by Dora SSR", -- 1114
			w * 0.5, -- 1114
			58 + frame.safe.bottom * 0.4, -- 1114
			toColor(PALETTE.textDim), -- 1114
			0.5, -- 1114
			0.5, -- 1114
			"Center", -- 1114
			1.8, -- 1114
			alpha * 0.62, -- 1114
			0 -- 1114
		) -- 1114
	elseif t < 4.25 then -- 1114
		local localT = t - 2.2 -- 1116
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 1117
		local sway = math.sin(localT * 1.1) * 8 -- 1118
		drawMistCurve( -- 1119
			uiArt, -- 1119
			"splash_game_mist", -- 1119
			w * 0.5 + sway, -- 1119
			h * 0.46, -- 1119
			560, -- 1119
			110, -- 1119
			PALETTE.jadeMist, -- 1119
			0.16 * alpha, -- 1119
			1 -- 1119
		) -- 1119
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 1120
		local logoH = math.min(310, h * 0.44) * scaleBreath -- 1121
		if not uiArt:tryPlace( -- 1121
			"brand_game_logo_h", -- 1122
			"splash_game_logo", -- 1122
			w * 0.5, -- 1122
			h * 0.52, -- 1122
			logoH * 2.4, -- 1122
			logoH, -- 1122
			{opacity = alpha, layer = 2} -- 1122
		) then -- 1122
			texts:put( -- 1123
				"title", -- 1123
				"向西守望", -- 1123
				w * 0.5, -- 1123
				h * 0.52, -- 1123
				toColor(PALETTE.textBright), -- 1123
				0.5, -- 1123
				0.5, -- 1123
				"Center", -- 1123
				8, -- 1123
				alpha, -- 1123
				0 -- 1123
			) -- 1123
		end -- 1123
	end -- 1123
	if t >= 0.35 and t < 4.15 then -- 1123
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 1128
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 1129
		texts:put( -- 1130
			"xs", -- 1130
			skipText, -- 1130
			w - 48 - frame.safe.right * 0.6, -- 1130
			36 + frame.safe.bottom * 0.4, -- 1130
			toColor(PALETTE.textDim), -- 1130
			1, -- 1130
			0.5, -- 1130
			"Right", -- 1130
			1.4, -- 1130
			hintA, -- 1130
			0 -- 1130
		) -- 1130
	end -- 1130
	return {type = "none"} -- 1133
end -- 1068
function MenuRenderer.prototype.drawTitle(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1136
	fillHGradRect( -- 1147
		uiDraw, -- 1147
		0, -- 1147
		0, -- 1147
		w * 0.22 + frame.safe.left * 0.5, -- 1147
		h, -- 1147
		Color(9, 11, 18, 192), -- 1147
		Color(9, 11, 18, 116) -- 1147
	) -- 1147
	fillHGradRect( -- 1148
		uiDraw, -- 1148
		w * 0.22 + frame.safe.left * 0.5, -- 1148
		0, -- 1148
		w * 0.28, -- 1148
		h, -- 1148
		Color(9, 11, 18, 116), -- 1148
		Color(9, 11, 18, 0) -- 1148
	) -- 1148
	fillVGradRect( -- 1149
		uiDraw, -- 1149
		0, -- 1149
		0, -- 1149
		w, -- 1149
		78, -- 1149
		Color(8, 10, 16, 138), -- 1149
		Color(8, 10, 16, 0) -- 1149
	) -- 1149
	local extraH = math.max(0, h - 720) -- 1151
	local titleX = 148 + frame.safe.left * 0.6 -- 1152
	local topY = h - 104 - frame.safe.top * 0.4 -- 1153
	local charStep = 66 -- 1154
	local sway = math.sin(self.time * 0.7) * 5 -- 1155
	drawMistCurve( -- 1156
		uiArt, -- 1156
		"title_mist_wisp", -- 1156
		titleX + 86 + sway, -- 1156
		topY - 122, -- 1156
		340, -- 1156
		82, -- 1156
		PALETTE.jadeMist, -- 1156
		0.2, -- 1156
		-1 -- 1156
	) -- 1156
	uiArt:tryPlace( -- 1157
		"ink_petal_mist", -- 1157
		"title_petals", -- 1157
		titleX + 12, -- 1157
		topY - 102, -- 1157
		230, -- 1157
		210, -- 1157
		{ -- 1157
			color = toColor(PALETTE.inkMist), -- 1158
			opacity = 0.4, -- 1158
			layer = -1 -- 1158
		} -- 1158
	) -- 1158
	local placedBrandTitle = uiArt:tryPlace( -- 1162
		"brand_game_logo_v", -- 1162
		"title_brand_v", -- 1162
		titleX + 22, -- 1162
		topY - 106, -- 1162
		240, -- 1162
		304, -- 1162
		{opacity = 0.98, layer = 3} -- 1162
	) -- 1162
	if not placedBrandTitle then -- 1162
		uiArt:tryPlace( -- 1166
			"ink_vstream", -- 1166
			"title_vstream", -- 1166
			titleX - 48, -- 1166
			topY - 100, -- 1166
			34, -- 1166
			290, -- 1166
			{ -- 1166
				color = toColor(PALETTE.silkDim), -- 1167
				opacity = 0.48, -- 1167
				layer = 1 -- 1167
			} -- 1167
		) -- 1167
		local c = 0 -- 1169
		do -- 1169
			c = 0 -- 1170
			while c < #VERTICAL_TITLE do -- 1170
				texts:put( -- 1171
					"title", -- 1172
					VERTICAL_TITLE[c + 1], -- 1173
					titleX, -- 1174
					topY - c * charStep, -- 1175
					toColor(PALETTE.textBright), -- 1176
					0.5, -- 1177
					0.5, -- 1178
					"Center", -- 1179
					0, -- 1180
					0.98, -- 1181
					0.1, -- 1182
					Color(8, 10, 16, 210) -- 1183
				) -- 1183
				c = c + 1 -- 1170
			end -- 1170
		end -- 1170
		drawLoneSeal( -- 1186
			uiInkDraw, -- 1187
			uiArt, -- 1188
			texts, -- 1189
			"title_lone_seal", -- 1190
			titleX + 46, -- 1191
			topY - 3 * charStep + 8, -- 1192
			26, -- 1193
			52, -- 1194
			"守", -- 1195
			"望", -- 1196
			PALETTE.sealRed, -- 1197
			PALETTE.sealText, -- 1198
			0.94, -- 1199
			4 -- 1200
		) -- 1200
	end -- 1200
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 1205
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 1206
	local poemStep = 22 -- 1207
	local p = 0 -- 1208
	do -- 1208
		p = 0 -- 1209
		while p < #EPIGRAPH_RIGHT do -- 1209
			local ch = EPIGRAPH_RIGHT[p + 1] -- 1210
			if ch ~= "" then -- 1210
				texts:put( -- 1212
					"xs", -- 1212
					ch, -- 1212
					colRightX, -- 1212
					topY - 22 - p * poemStep, -- 1212
					toColor(PALETTE.textMid), -- 1212
					0.5, -- 1212
					0.5, -- 1212
					"Center", -- 1212
					0, -- 1212
					0.86, -- 1212
					0.08 -- 1212
				) -- 1212
			end -- 1212
			p = p + 1 -- 1209
		end -- 1209
	end -- 1209
	do -- 1209
		p = 0 -- 1215
		while p < #EPIGRAPH_LEFT do -- 1215
			texts:put( -- 1216
				"xs", -- 1216
				EPIGRAPH_LEFT[p + 1], -- 1216
				colLeftX, -- 1216
				topY - 68 - p * poemStep, -- 1216
				toColor(PALETTE.amberCore), -- 1216
				0.5, -- 1216
				0.5, -- 1216
				"Center", -- 1216
				0, -- 1216
				0.9, -- 1216
				0.08 -- 1216
			) -- 1216
			p = p + 1 -- 1215
		end -- 1215
	end -- 1215
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1220
		TITLE_ITEMS, -- 1222
		function(____, it) return it.id ~= "quit" end -- 1222
	) -- 1222
	local items = self.hasSession and ({ -- 1223
		{id = "continue", zh = "继续游戏"}, -- 1224
		table.unpack(baseItems) -- 1224
	}) or baseItems -- 1224
	if self.selected >= #items then -- 1224
		self.selected = 0 -- 1227
	end -- 1227
	local denseTitle = #items >= 6 -- 1229
	local veryDenseTitle = #items >= 7 -- 1230
	local menuX = 112 + frame.safe.left * 0.6 -- 1231
	local btnW = 280 -- 1232
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 1233
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 1234
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 1235
	local boxes = {} -- 1236
	local i = 0 -- 1237
	do -- 1237
		i = 0 -- 1238
		while i < #items do -- 1238
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 1239
			i = i + 1 -- 1238
		end -- 1238
	end -- 1238
	if not self.titleConfirmNewGame then -- 1238
		local prevTitleSel = self.selected -- 1243
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1244
		if self.selected ~= prevTitleSel then -- 1244
			self:emitSound("hover") -- 1246
		end -- 1246
	end -- 1246
	do -- 1246
		i = 0 -- 1250
		while i < #items do -- 1250
			local by = boxes[i + 1].y -- 1251
			local active = not self.titleConfirmNewGame and self.selected == i -- 1252
			local cy = by + btnH * 0.5 -- 1253
			local shiftX = active and 10 or 0 -- 1254
			if active then -- 1254
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1257
				drawSilkRibbon( -- 1258
					uiDraw, -- 1258
					uiArt, -- 1258
					"title_rib_red_" .. tostring(i), -- 1258
					menuX + 124, -- 1258
					cy, -- 1258
					290, -- 1258
					btnH, -- 1258
					PALETTE.rougeSoft, -- 1258
					0.52 * breathe, -- 1258
					0 -- 1258
				) -- 1258
				drawHairline( -- 1259
					uiInkDraw, -- 1259
					uiArt, -- 1259
					"title_rib_line_" .. tostring(i), -- 1259
					menuX + 114, -- 1259
					by + 4, -- 1259
					230, -- 1259
					PALETTE.silkLine, -- 1259
					0.42 * breathe, -- 1259
					false, -- 1259
					2 -- 1259
				) -- 1259
				drawBlossomDot( -- 1260
					uiInkDraw, -- 1260
					uiArt, -- 1260
					"title_dot_" .. tostring(i), -- 1260
					menuX + 14, -- 1260
					cy, -- 1260
					15, -- 1260
					PALETTE.rouge, -- 1260
					0.96, -- 1260
					4 -- 1260
				) -- 1260
				fillRadialGlow( -- 1261
					uiGlow, -- 1261
					menuX + 14, -- 1261
					cy, -- 1261
					22, -- 1261
					16, -- 1261
					toColor(PALETTE.rouge, 28 * breathe), -- 1261
					Color(182, 58, 56, 0), -- 1261
					10 -- 1261
				) -- 1261
			else -- 1261
				drawBlossomDot( -- 1263
					uiInkDraw, -- 1263
					uiArt, -- 1263
					"title_dot_" .. tostring(i), -- 1263
					menuX + 14, -- 1263
					cy, -- 1263
					8, -- 1263
					PALETTE.silkDim, -- 1263
					0.4, -- 1263
					3 -- 1263
				) -- 1263
			end -- 1263
			texts:put( -- 1266
				veryDenseTitle and "sm" or "md", -- 1267
				items[i + 1].zh, -- 1268
				menuX + 34 + shiftX, -- 1269
				cy, -- 1270
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1271
				0, -- 1272
				0.5, -- 1273
				"Left", -- 1274
				active and 4 or 2.6, -- 1275
				active and 1 or 0.88, -- 1276
				0.1 -- 1277
			) -- 1277
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1277
				texts:put( -- 1280
					"xs", -- 1281
					"· " .. self.sessionLabel, -- 1282
					menuX + 168 + shiftX, -- 1283
					cy, -- 1284
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1285
					0, -- 1286
					0.5, -- 1287
					"Left", -- 1288
					1.2, -- 1289
					active and 0.92 or 0.72, -- 1290
					0.08 -- 1291
				) -- 1291
			end -- 1291
			i = i + 1 -- 1250
		end -- 1250
	end -- 1250
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1296
	texts:put( -- 1297
		"xs", -- 1297
		titleHint, -- 1297
		menuX + 12, -- 1297
		34 + frame.safe.bottom * 0.45, -- 1297
		toColor(PALETTE.textDim), -- 1297
		0, -- 1297
		0.5, -- 1297
		"Left", -- 1297
		1.4, -- 1297
		0.88, -- 1297
		0.08 -- 1297
	) -- 1297
	local badgeRight = w - frame.safe.right * 0.5 -- 1300
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 1301
	fillHGradRect( -- 1302
		uiDraw, -- 1302
		badgeRight - 270, -- 1302
		0, -- 1302
		270 + frame.safe.right * 0.5, -- 1302
		86, -- 1302
		Color(8, 10, 16, 0), -- 1302
		Color(8, 10, 16, 204) -- 1302
	) -- 1302
	uiArt:tryPlace( -- 1303
		"brand_team_badge", -- 1303
		"title_team_badge", -- 1303
		badgeRight - 118, -- 1303
		badgeY, -- 1303
		168, -- 1303
		54, -- 1303
		{opacity = 0.95, layer = 3} -- 1303
	) -- 1303
	if self.titleConfirmNewGame then -- 1303
		local dlgRes = self:drawConfirmDialog( -- 1308
			frame, -- 1309
			uiDraw, -- 1310
			uiInkDraw, -- 1311
			uiArt, -- 1312
			texts, -- 1313
			w, -- 1314
			h, -- 1315
			"开启新旅程", -- 1316
			"开始新游戏会从序章重新开始并覆盖自动存档；手动槽位与已解锁内容（通关记录、时间穿梭器、博物馆）保留。", -- 1317
			"确认开始", -- 1318
			"取消返回", -- 1319
			self.titleConfirmSel, -- 1320
			function(sel) -- 1321
				self.titleConfirmSel = sel -- 1322
			end -- 1321
		) -- 1321
		if dlgRes == "confirm" then -- 1321
			self.titleConfirmNewGame = false -- 1326
			self:emitSound("start") -- 1327
			self:resetInput() -- 1328
			return {type = "start"} -- 1329
		end -- 1329
		if dlgRes == "cancel" then -- 1329
			self.titleConfirmNewGame = false -- 1332
			self:emitSound("back") -- 1333
			self:resetInput() -- 1334
		end -- 1334
		return {type = "none"} -- 1336
	end -- 1336
	if self.titleTutorialPrompt then -- 1336
		return self:drawFirstStartTutorialPrompt( -- 1340
			frame, -- 1340
			input, -- 1340
			uiDraw, -- 1340
			uiInkDraw, -- 1340
			uiArt, -- 1340
			uiGlow, -- 1340
			texts, -- 1340
			w, -- 1340
			h -- 1340
		) -- 1340
	end -- 1340
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1343
	if hit >= 0 or frame.keys.confirm then -- 1343
		local idx = hit >= 0 and hit or self.selected -- 1345
		local id = items[idx + 1].id -- 1346
		if id == "continue" then -- 1346
			self:emitSound("start") -- 1347
			return {type = "continue"} -- 1347
		end -- 1347
		if id == "start" then -- 1347
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1347
				self.titleConfirmNewGame = true -- 1350
				self.titleConfirmSel = 1 -- 1351
				self:emitSound("confirm") -- 1352
				self:resetInput() -- 1353
				return {type = "none"} -- 1354
			end -- 1354
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then -- 1354
				self.titleTutorialPrompt = true -- 1357
				self.titleTutorialSel = 0 -- 1358
				self:emitSound("confirm") -- 1359
				self:resetInput() -- 1360
				return {type = "none"} -- 1361
			end -- 1361
			self:emitSound("start") -- 1363
			return {type = "start"} -- 1364
		end -- 1364
		if id == "chapters" then -- 1364
			self:emitSound("confirm") -- 1366
			return {type = "openChapters"} -- 1366
		end -- 1366
		if id == "saves" then -- 1366
			self:openSaves(false) -- 1368
			self:emitSound("confirm") -- 1369
			return {type = "openSaves"} -- 1370
		end -- 1370
		if id == "settings" then -- 1370
			self:openSettings() -- 1373
			self:emitSound("confirm") -- 1374
			return {type = "openSettings"} -- 1375
		end -- 1375
		if id == "quit" then -- 1375
			self:emitSound("back") -- 1377
			return {type = "quit"} -- 1377
		end -- 1377
		self.tutorialBook:reset(frame.mode) -- 1378
		self.controlsTab = self.tutorialBook.modeTab -- 1379
		self.controlsTabManual = false -- 1380
		self:emitSound("confirm") -- 1381
		return {type = "openControls"} -- 1382
	end -- 1382
	return {type = "none"} -- 1384
end -- 1136
function MenuRenderer.prototype.drawFirstStartTutorialPrompt(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1388
	if frame.back or frame.rightClick then -- 1388
		self.titleTutorialPrompt = false -- 1400
		self:emitSound("back") -- 1401
		self:resetInput() -- 1402
		return {type = "none"} -- 1403
	end -- 1403
	local dlgW = math.min(620, w - 96) -- 1405
	local dlgH = 278 -- 1406
	local dlgX = (w - dlgW) * 0.5 -- 1407
	local dlgY = (h - dlgH) * 0.5 -- 1408
	local btnW = dlgW - 88 -- 1409
	local btnH = 40 -- 1410
	local btnGap = 10 -- 1411
	local btnX = dlgX + 44 -- 1412
	local firstBtnY = dlgY + 124 -- 1413
	local boxes = { -- 1414
		Rect(btnX, firstBtnY, btnW, btnH), -- 1415
		Rect(btnX, firstBtnY - (btnH + btnGap), btnW, btnH), -- 1416
		Rect(btnX, firstBtnY - (btnH + btnGap) * 2, btnW, btnH) -- 1417
	} -- 1417
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1420
	local cur = self.titleTutorialSel -- 1421
	if frame.click and hit >= 0 then -- 1421
		cur = hit -- 1423
	elseif frame.keys.up or frame.keys.left or frame.wheelY > 0.25 then -- 1423
		cur = (cur + 2) % 3 -- 1425
	elseif frame.keys.down or frame.keys.right or frame.wheelY < -0.25 then -- 1425
		cur = (cur + 1) % 3 -- 1427
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1427
		cur = hit -- 1429
	end -- 1429
	if cur ~= self.titleTutorialSel then -- 1429
		self.titleTutorialSel = cur -- 1432
		self:emitSound("hover") -- 1433
	end -- 1433
	uiDraw:drawRect( -- 1436
		Rect(0, 0, w, h), -- 1436
		Color(6, 8, 14, 194) -- 1436
	) -- 1436
	uiDraw:drawRect( -- 1437
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1437
		Color(14, 18, 28, 246) -- 1437
	) -- 1437
	drawFiligreeCorners( -- 1438
		uiInkDraw, -- 1438
		uiArt, -- 1438
		"tut_prompt_frame", -- 1438
		dlgX, -- 1438
		dlgY, -- 1438
		dlgW, -- 1438
		dlgH, -- 1438
		PALETTE.amberCore, -- 1438
		0.85, -- 1438
		28, -- 1438
		true, -- 1438
		5 -- 1438
	) -- 1438
	texts:put( -- 1439
		"lg", -- 1439
		"初次启程 · 先熟悉操控与玩法？", -- 1439
		w * 0.5, -- 1439
		dlgY + dlgH - 38, -- 1439
		toColor(PALETTE.textBright), -- 1439
		0.5, -- 1439
		0.5, -- 1439
		"Center", -- 1439
		2.2, -- 1439
		0.98, -- 1439
		0.1 -- 1439
	) -- 1439
	drawHairline( -- 1440
		uiInkDraw, -- 1440
		uiArt, -- 1440
		"tut_prompt_div", -- 1440
		w * 0.5, -- 1440
		dlgY + dlgH - 64, -- 1440
		dlgW - 88, -- 1440
		PALETTE.silkDim, -- 1440
		0.58, -- 1440
		true, -- 1440
		4 -- 1440
	) -- 1440
	texts:put( -- 1441
		"xs", -- 1441
		"实战演练约 1 分钟，不留存档；随时可在标题页「新手教程」重看。", -- 1441
		w * 0.5, -- 1441
		dlgY + dlgH - 86, -- 1441
		toColor(PALETTE.textMid), -- 1441
		0.5, -- 1441
		0.5, -- 1441
		"Center", -- 1441
		0.5, -- 1441
		0.92, -- 1441
		0.08 -- 1441
	) -- 1441
	local options = {{label = "进入新手演练（1 分钟上手 · 推荐）", accent = PALETTE.rouge, primary = true}, {label = "先看 4 页动态图解", accent = PALETTE.amberCore}, {label = "直接进入正篇", accent = PALETTE.silkLine}} -- 1443
	local bi = 0 -- 1448
	do -- 1448
		bi = 0 -- 1449
		while bi < 3 do -- 1449
			local bx = boxes[bi + 1] -- 1450
			local opt = options[bi + 1] -- 1451
			local isSel = cur == bi -- 1452
			if isSel and opt.primary then -- 1452
				fillRadialGlow( -- 1454
					uiGlow, -- 1454
					bx.x + bx.width * 0.5, -- 1454
					bx.y + bx.height * 0.5, -- 1454
					bx.width * 0.48, -- 1454
					28, -- 1454
					toColor(PALETTE.rouge, 52), -- 1454
					Color(182, 58, 56, 0), -- 1454
					12 -- 1454
				) -- 1454
			end -- 1454
			local fillCol = isSel and (opt.primary and toColor(PALETTE.rougeSoft, 210) or Color(28, 36, 52, 224)) or Color(18, 22, 32, 175) -- 1456
			uiInkDraw:drawRect( -- 1459
				bx, -- 1459
				fillCol, -- 1459
				isSel and 1.3 or 0.85, -- 1459
				toColor(isSel and opt.accent or PALETTE.silkDim, isSel and 235 or 140) -- 1459
			) -- 1459
			texts:put( -- 1460
				"sm", -- 1461
				opt.label, -- 1462
				bx.x + bx.width * 0.5, -- 1463
				bx.y + bx.height * 0.5, -- 1464
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 1465
				0.5, -- 1466
				0.5, -- 1467
				"Center", -- 1468
				1.4, -- 1469
				isSel and 1 or 0.86, -- 1470
				0.08 -- 1471
			) -- 1471
			bi = bi + 1 -- 1449
		end -- 1449
	end -- 1449
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1449
		self.titleTutorialPrompt = false -- 1476
		input.settings.tutorialPrompted = true -- 1477
		saveControlSettings(input.settings) -- 1478
		self:resetInput() -- 1479
		if cur == 0 then -- 1479
			self:emitSound("start") -- 1481
			return {type = "startTutorial"} -- 1482
		end -- 1482
		if cur == 1 then -- 1482
			self.tutorialBook:reset(frame.mode) -- 1485
			self.controlsTab = self.tutorialBook.modeTab -- 1486
			self.controlsTabManual = false -- 1487
			self:emitSound("confirm") -- 1488
			return {type = "openControls"} -- 1489
		end -- 1489
		self:emitSound("start") -- 1491
		return {type = "start"} -- 1492
	end -- 1492
	return {type = "none"} -- 1494
end -- 1388
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected, subMessage) -- 1498
	if frame.back or frame.rightClick then -- 1498
		return "cancel" -- 1515
	end -- 1515
	local hasSub = subMessage ~= nil and subMessage ~= "" -- 1517
	local dlgW = math.min(540, w - 120) -- 1518
	local dlgH = hasSub and 248 or 224 -- 1519
	local dlgX = (w - dlgW) * 0.5 -- 1520
	local dlgY = (h - dlgH) * 0.5 -- 1521
	local btnW = 166 -- 1522
	local btnH = 40 -- 1523
	local btnGap = 28 -- 1524
	local btnY = dlgY + 28 -- 1525
	local btn0X = w * 0.5 - btnW - btnGap * 0.5 -- 1526
	local btn1X = w * 0.5 + btnGap * 0.5 -- 1527
	local boxes = { -- 1528
		Rect(btn0X, btnY, btnW, btnH), -- 1528
		Rect(btn1X, btnY, btnW, btnH) -- 1528
	} -- 1528
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1530
	local cur = selected -- 1531
	if frame.click and hit >= 0 then -- 1531
		cur = hit -- 1533
	elseif frame.keys.left or frame.keys.up then -- 1533
		cur = 0 -- 1535
	elseif frame.keys.right or frame.keys.down then -- 1535
		cur = 1 -- 1537
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1537
		cur = hit -- 1539
	end -- 1539
	if cur ~= selected then -- 1539
		setSelected(cur) -- 1542
		self:emitSound("hover") -- 1543
	end -- 1543
	uiDraw:drawRect( -- 1546
		Rect(0, 0, w, h), -- 1546
		Color(6, 8, 14, 186) -- 1546
	) -- 1546
	uiDraw:drawRect( -- 1547
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1547
		Color(14, 17, 26, 244) -- 1547
	) -- 1547
	drawFiligreeCorners( -- 1548
		uiInkDraw, -- 1548
		uiArt, -- 1548
		"confirm_dlg_frame", -- 1548
		dlgX, -- 1548
		dlgY, -- 1548
		dlgW, -- 1548
		dlgH, -- 1548
		PALETTE.silkLine, -- 1548
		0.85, -- 1548
		28, -- 1548
		true, -- 1548
		5 -- 1548
	) -- 1548
	texts:put( -- 1549
		"lg", -- 1549
		heading, -- 1549
		w * 0.5, -- 1549
		dlgY + dlgH - 44, -- 1549
		toColor(PALETTE.textBright), -- 1549
		0.5, -- 1549
		0.5, -- 1549
		"Center", -- 1549
		3, -- 1549
		0.98, -- 1549
		0.1 -- 1549
	) -- 1549
	drawHairline( -- 1550
		uiInkDraw, -- 1550
		uiArt, -- 1550
		"confirm_dlg_div", -- 1550
		w * 0.5, -- 1550
		dlgY + dlgH - 72, -- 1550
		dlgW - 84, -- 1550
		PALETTE.silkDim, -- 1550
		0.56, -- 1550
		true, -- 1550
		4 -- 1550
	) -- 1550
	if hasSub then -- 1550
		texts:put( -- 1552
			"sm", -- 1552
			message, -- 1552
			w * 0.5, -- 1552
			dlgY + dlgH - 104, -- 1552
			toColor(PALETTE.textBright), -- 1552
			0.5, -- 1552
			0.5, -- 1552
			"Center", -- 1552
			0.8, -- 1552
			0.96, -- 1552
			0.08 -- 1552
		) -- 1552
		texts:put( -- 1553
			"xs", -- 1553
			subMessage, -- 1553
			w * 0.5, -- 1553
			dlgY + dlgH - 136, -- 1553
			toColor(PALETTE.textDim), -- 1553
			0.5, -- 1553
			0.5, -- 1553
			"Center", -- 1553
			0.6, -- 1553
			0.9, -- 1553
			0.08 -- 1553
		) -- 1553
	else -- 1553
		texts:put( -- 1555
			"sm", -- 1555
			message, -- 1555
			w * 0.5, -- 1555
			dlgY + dlgH - 110, -- 1555
			toColor(PALETTE.textMid), -- 1555
			0.5, -- 1555
			0.5, -- 1555
			"Center", -- 1555
			0.8, -- 1555
			0.94, -- 1555
			0.08 -- 1555
		) -- 1555
	end -- 1555
	local labels = {confirmLabel, cancelLabel} -- 1558
	local bi = 0 -- 1559
	do -- 1559
		bi = 0 -- 1560
		while bi < 2 do -- 1560
			local bx = boxes[bi + 1] -- 1561
			local isSel = cur == bi -- 1562
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 1563
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1566
			uiInkDraw:drawRect( -- 1569
				bx, -- 1569
				fillCol, -- 1569
				1.1, -- 1569
				toColor(borderCol, isSel and 235 or 145) -- 1569
			) -- 1569
			texts:put( -- 1570
				"sm", -- 1571
				labels[bi + 1], -- 1572
				bx.x + bx.width * 0.5, -- 1573
				bx.y + bx.height * 0.5, -- 1574
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 1575
				0.5, -- 1576
				0.5, -- 1577
				"Center", -- 1578
				2, -- 1579
				isSel and 1 or 0.84, -- 1580
				0.08 -- 1581
			) -- 1581
			bi = bi + 1 -- 1560
		end -- 1560
	end -- 1560
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1560
		return cur == 0 and "confirm" or "cancel" -- 1586
	end -- 1586
	return "none" -- 1588
end -- 1498
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 1591
	local label = "仍要返回标题" -- 1595
	if action.type == "quit" then -- 1595
		label = "仍要退出" -- 1596
	end -- 1596
	if action.type == "jump" then -- 1596
		label = "仍要进入章节" -- 1597
	end -- 1597
	local decision = self:drawConfirmDialog( -- 1598
		frame, -- 1599
		uiDraw, -- 1599
		uiInkDraw, -- 1599
		uiArt, -- 1599
		texts, -- 1599
		w, -- 1599
		h, -- 1599
		"自动存档失败", -- 1600
		"现在离开会丢失上次存档后的进度。", -- 1600
		label, -- 1600
		"留在游戏", -- 1600
		self.unsavedExitSel, -- 1601
		function(sel) -- 1601
			self.unsavedExitSel = sel -- 1601
		end -- 1601
	) -- 1601
	if decision ~= "none" then -- 1601
		self.unsavedExit = nil -- 1604
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 1605
		self:resetInput() -- 1606
	end -- 1606
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 1608
end -- 1591
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 1612
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 1624
	if #self.saveSlots == 0 then -- 1624
		self:refreshSaveSlots() -- 1626
	end -- 1626
	local slots = self.saveSlots -- 1628
	if self.saveSelected >= #slots then -- 1628
		self.saveSelected = 0 -- 1630
	end -- 1630
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 1630
		self:emitSound("back") -- 1634
		return backAction -- 1635
	end -- 1635
	uiDraw:drawRect( -- 1638
		Rect(0, 0, w, h), -- 1638
		Color(10, 12, 19, 208) -- 1638
	) -- 1638
	local target = getActiveTarget() -- 1640
	local marginX = math.max( -- 1641
		96, -- 1641
		56 + math.max(frame.safe.left, frame.safe.right) -- 1641
	) -- 1641
	local topHeadY = h - 58 - frame.safe.top * 0.35 -- 1642
	texts:put( -- 1643
		"lg", -- 1643
		fromPause and "存取档案" or "读取存档", -- 1643
		marginX, -- 1643
		topHeadY, -- 1643
		toColor(PALETTE.textBright), -- 1643
		0, -- 1643
		0.5, -- 1643
		"Left", -- 1643
		4, -- 1643
		0.98, -- 1643
		0.1 -- 1643
	) -- 1643
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or "存档保存在本机 · 支持自动存档与三处独立槽位" -- 1644
	texts:put( -- 1647
		"xs", -- 1647
		subDesc, -- 1647
		marginX + 168, -- 1647
		topHeadY - 2, -- 1647
		toColor(PALETTE.amberCore), -- 1647
		0, -- 1647
		0.5, -- 1647
		"Left", -- 1647
		1.2, -- 1647
		0.86, -- 1647
		0.08 -- 1647
	) -- 1647
	drawHairline( -- 1648
		uiInkDraw, -- 1648
		uiArt, -- 1648
		"saves_top_line", -- 1648
		w * 0.5, -- 1648
		topHeadY - 30, -- 1648
		w - marginX * 2, -- 1648
		PALETTE.silkDim, -- 1648
		0.6, -- 1648
		true, -- 1648
		2 -- 1648
	) -- 1648
	local panelW = math.min(880, w - marginX * 2) -- 1650
	local panelX = (w - panelW) * 0.5 -- 1651
	local cardH = 92 -- 1652
	local cardGap = 16 -- 1653
	local firstTop = topHeadY - 58 -- 1654
	local cardBoxes = {} -- 1655
	local i = 0 -- 1656
	do -- 1656
		i = 0 -- 1657
		while i < #slots do -- 1657
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 1658
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 1659
			i = i + 1 -- 1657
		end -- 1657
	end -- 1657
	local function actionsForSlot(slot) -- 1662
		local acts = {} -- 1663
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 1663
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 1665
		end -- 1665
		if slot.exists then -- 1665
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 1668
		end -- 1668
		if slot.status ~= "missing" then -- 1668
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 1671
		end -- 1671
		return acts -- 1673
	end -- 1662
	if self.saveConfirmKind == "" then -- 1662
		local prevSel = self.saveSelected -- 1677
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 1678
		if self.saveSelected ~= prevSel then -- 1678
			self.saveActionSelected = 0 -- 1680
			self:emitSound("hover") -- 1681
		end -- 1681
	end -- 1681
	local function slotTitleOf(id) -- 1685
		if id == "auto" then -- 1685
			return "自动存档" -- 1686
		end -- 1686
		if id == 1 then -- 1686
			return "档案一" -- 1687
		end -- 1687
		if id == 2 then -- 1687
			return "档案二" -- 1688
		end -- 1688
		return "档案三" -- 1689
	end -- 1685
	local activeActionBoxes = {} -- 1692
	local activeActions = {} -- 1693
	do -- 1693
		i = 0 -- 1695
		while i < #slots do -- 1695
			local slot = slots[i + 1] -- 1696
			local box = cardBoxes[i + 1] -- 1697
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 1698
			local acts = actionsForSlot(slot) -- 1699
			if self.saveSelected == i then -- 1699
				activeActions = acts -- 1701
				if self.saveActionSelected >= #acts then -- 1701
					self.saveActionSelected = 0 -- 1703
				end -- 1703
			end -- 1703
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 1707
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 1708
			uiInkDraw:drawRect( -- 1709
				box, -- 1709
				cardBg, -- 1709
				active and 1.3 or 0.8, -- 1709
				toColor(cardBorder, active and 225 or 120) -- 1709
			) -- 1709
			if active then -- 1709
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1711
				drawSilkRibbon( -- 1712
					uiDraw, -- 1712
					uiArt, -- 1712
					"save_rib_" .. tostring(i), -- 1712
					panelX + panelW * 0.5, -- 1712
					box.y + box.height * 0.5, -- 1712
					panelW + 10, -- 1712
					box.height - 6, -- 1712
					PALETTE.rougeSoft, -- 1712
					0.24 * breathe, -- 1712
					0 -- 1712
				) -- 1712
				drawBlossomDot( -- 1713
					uiInkDraw, -- 1713
					uiArt, -- 1713
					"save_dot_" .. tostring(i), -- 1713
					box.x + 22, -- 1713
					box.y + box.height - 28, -- 1713
					13, -- 1713
					PALETTE.rouge, -- 1713
					0.96, -- 1713
					4 -- 1713
				) -- 1713
				fillRadialGlow( -- 1714
					uiGlow, -- 1714
					box.x + 22, -- 1714
					box.y + box.height - 28, -- 1714
					18, -- 1714
					14, -- 1714
					toColor(PALETTE.rouge, 24 * breathe), -- 1714
					Color(182, 58, 56, 0), -- 1714
					10 -- 1714
				) -- 1714
			else -- 1714
				drawBlossomDot( -- 1716
					uiInkDraw, -- 1716
					uiArt, -- 1716
					"save_dot_" .. tostring(i), -- 1716
					box.x + 22, -- 1716
					box.y + box.height - 28, -- 1716
					7, -- 1716
					PALETTE.silkDim, -- 1716
					0.48, -- 1716
					3 -- 1716
				) -- 1716
			end -- 1716
			local titleX = box.x + 44 -- 1719
			local titleY = box.y + box.height - 28 -- 1720
			texts:put( -- 1721
				"md", -- 1721
				slotTitleOf(slot.id), -- 1721
				titleX, -- 1721
				titleY, -- 1721
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1721
				0, -- 1721
				0.5, -- 1721
				"Left", -- 1721
				2.2, -- 1721
				active and 1 or 0.88, -- 1721
				0.08 -- 1721
			) -- 1721
			if slot.exists then -- 1721
				local rt = themeOf(slot.roomKey) -- 1724
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 1725
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 1726
				texts:put( -- 1727
					"sm", -- 1727
					chapTag, -- 1727
					titleX + 118, -- 1727
					titleY, -- 1727
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 1727
					0, -- 1727
					0.5, -- 1727
					"Left", -- 1727
					1.4, -- 1727
					0.94, -- 1727
					0.08 -- 1727
				) -- 1727
				local parts = {} -- 1729
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 1730
				local dur = formatPlayDuration(slot.playSeconds) -- 1731
				if dur ~= "" then -- 1731
					parts[#parts + 1] = "时长 " .. dur -- 1733
				end -- 1733
				local savedStr = formatSavedAt(slot.savedAt) -- 1735
				if savedStr ~= "" then -- 1735
					parts[#parts + 1] = "保存于 " .. savedStr -- 1737
				end -- 1737
				if slot.recovered then -- 1737
					parts[#parts + 1] = "备份恢复" -- 1740
				end -- 1740
				texts:put( -- 1742
					"xs", -- 1742
					table.concat(parts, "   ·   "), -- 1742
					titleX, -- 1742
					box.y + 26, -- 1742
					toColor(PALETTE.textDim), -- 1742
					0, -- 1742
					0.5, -- 1742
					"Left", -- 1742
					0.8, -- 1742
					0.88, -- 1742
					0.08 -- 1742
				) -- 1742
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 1742
				texts:put( -- 1744
					"sm", -- 1744
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 1744
					titleX + 118, -- 1744
					titleY, -- 1744
					toColor(PALETTE.rouge), -- 1744
					0, -- 1744
					0.5, -- 1744
					"Left", -- 1744
					1.4, -- 1744
					0.94, -- 1744
					0.08 -- 1744
				) -- 1744
				texts:put( -- 1745
					"xs", -- 1745
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 1745
					titleX, -- 1745
					box.y + 26, -- 1745
					toColor(PALETTE.textDim), -- 1745
					0, -- 1745
					0.5, -- 1745
					"Left", -- 1745
					0.8, -- 1745
					0.82, -- 1745
					0.08 -- 1745
				) -- 1745
			else -- 1745
				texts:put( -- 1747
					"sm", -- 1747
					"空档", -- 1747
					titleX + 118, -- 1747
					titleY, -- 1747
					toColor(PALETTE.textDim), -- 1747
					0, -- 1747
					0.5, -- 1747
					"Left", -- 1747
					1.4, -- 1747
					0.72, -- 1747
					0.08 -- 1747
				) -- 1747
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and "轻触右侧「存入此档」保存当前进度" or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 或点右侧「存入此档」保存进度" or "按回车或点击右侧「存入此档」保存当前进度")) or "游玩中可在暂歇菜单手动保存") -- 1748
				texts:put( -- 1757
					"xs", -- 1757
					emptyTip, -- 1757
					titleX, -- 1757
					box.y + 26, -- 1757
					toColor(PALETTE.textDim), -- 1757
					0, -- 1757
					0.5, -- 1757
					"Left", -- 1757
					0.8, -- 1757
					0.7, -- 1757
					0.08 -- 1757
				) -- 1757
			end -- 1757
			local touchBtn = frame.mode == "touch" -- 1761
			local btnW = touchBtn and 102 or 88 -- 1762
			local btnH = touchBtn and 38 or 30 -- 1763
			local btnGap = touchBtn and 10 or 8 -- 1764
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 1765
			local actStartX = box.x + box.width - 18 - totalActW -- 1766
			local actY = box.y + (box.height - btnH) * 0.5 -- 1767
			local rowBtnBoxes = {} -- 1768
			local ai = 0 -- 1769
			do -- 1769
				ai = 0 -- 1770
				while ai < #acts do -- 1770
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH) -- 1771
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 1772
					local btnFocused = active and self.saveActionSelected == ai -- 1773
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 1774
					local highlight = btnFocused or btnHover -- 1775
					local isDel = acts[ai + 1].id == "delete" -- 1776
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 1777
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1780
					uiInkDraw:drawRect( -- 1783
						bx, -- 1783
						bg, -- 1783
						1, -- 1783
						toColor(bd, highlight and 235 or 135) -- 1783
					) -- 1783
					texts:put( -- 1784
						"xs", -- 1785
						acts[ai + 1].zh, -- 1786
						bx.x + bx.width * 0.5, -- 1787
						bx.y + bx.height * 0.5, -- 1788
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 1789
						0.5, -- 1790
						0.5, -- 1791
						"Center", -- 1792
						0.8, -- 1793
						highlight and 1 or 0.86, -- 1794
						0.08 -- 1795
					) -- 1795
					ai = ai + 1 -- 1770
				end -- 1770
			end -- 1770
			if self.saveSelected == i then -- 1770
				activeActionBoxes = rowBtnBoxes -- 1799
			end -- 1799
			i = i + 1 -- 1695
		end -- 1695
	end -- 1695
	local backX = marginX -- 1803
	local backY = 38 + frame.safe.bottom * 0.45 -- 1804
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 1805
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 1806
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 1807
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 1810
	drawSilkKeycap( -- 1811
		uiInkDraw, -- 1811
		texts, -- 1811
		backX, -- 1811
		backY + 4, -- 1811
		savesKeyW, -- 1811
		24, -- 1811
		savesBackKey, -- 1811
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1811
		0.92, -- 1811
		backHover -- 1811
	) -- 1811
	texts:put( -- 1812
		"sm", -- 1812
		fromPause and "返回暂停" or "返回标题", -- 1812
		backX + savesKeyW + 12, -- 1812
		backY + 16, -- 1812
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1812
		0, -- 1812
		0.5, -- 1812
		"Left", -- 1812
		1.8, -- 1812
		0.9, -- 1812
		0.08 -- 1812
	) -- 1812
	local savesRightHint = frame.mode == "touch" and "轻触槽位或右侧按钮操作" or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 1813
	texts:put( -- 1818
		"xs", -- 1818
		savesRightHint, -- 1818
		w - marginX, -- 1818
		backY + 16, -- 1818
		toColor(PALETTE.textDim), -- 1818
		1, -- 1818
		0.5, -- 1818
		"Right", -- 1818
		1.2, -- 1818
		0.78, -- 1818
		0.08 -- 1818
	) -- 1818
	if self.saveConfirmKind ~= "" then -- 1818
		local isDel = self.saveConfirmKind == "delete" -- 1821
		local dlgRes = self:drawConfirmDialog( -- 1822
			frame, -- 1823
			uiDraw, -- 1824
			uiInkDraw, -- 1825
			uiArt, -- 1826
			texts, -- 1827
			w, -- 1828
			h, -- 1829
			isDel and "删除存档" or "覆盖存档", -- 1830
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 1831
			isDel and "确认删除" or "确认覆盖", -- 1834
			"取消", -- 1835
			self.saveConfirmSel, -- 1836
			function(sel) -- 1837
				self.saveConfirmSel = sel -- 1838
			end -- 1837
		) -- 1837
		if dlgRes == "confirm" then -- 1837
			local kind = self.saveConfirmKind -- 1842
			local slotId = self.saveConfirmSlot -- 1843
			self.saveConfirmKind = "" -- 1844
			self:resetInput() -- 1845
			self:emitSound(kind == "delete" and "back" or "confirm") -- 1846
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 1847
		end -- 1847
		if dlgRes == "cancel" then -- 1847
			self.saveConfirmKind = "" -- 1850
			self:emitSound("back") -- 1851
			self:resetInput() -- 1852
		end -- 1852
		return {type = "none"} -- 1854
	end -- 1854
	if frame.click and backHover then -- 1854
		self:emitSound("back") -- 1858
		return backAction -- 1859
	end -- 1859
	if #activeActions > 0 then -- 1859
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 1863
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 1863
			self.saveActionSelected = hitAct -- 1865
			self:emitSound("hover") -- 1866
		end -- 1866
		if frame.keys.left then -- 1866
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 1869
			self:emitSound("hover") -- 1870
		elseif frame.keys.right then -- 1870
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 1872
			self:emitSound("hover") -- 1873
		end -- 1873
		local triggerIdx = -1 -- 1876
		if frame.click and hitAct >= 0 then -- 1876
			self.saveActionSelected = hitAct -- 1878
			triggerIdx = hitAct -- 1879
		elseif frame.keys.confirm then -- 1879
			triggerIdx = self.saveActionSelected -- 1881
		end -- 1881
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 1881
			local chosen = activeActions[triggerIdx + 1] -- 1885
			local slot = slots[self.saveSelected + 1] -- 1886
			if chosen.id == "load" then -- 1886
				self:emitSound("start") -- 1888
				self:resetInput() -- 1889
				return {type = "loadSlot", slot = slot.id} -- 1890
			end -- 1890
			if chosen.id == "save" then -- 1890
				if slot.status ~= "missing" then -- 1890
					self.saveConfirmKind = "overwrite" -- 1894
					self.saveConfirmSlot = slot.id -- 1895
					self.saveConfirmSel = 1 -- 1896
					self:emitSound("confirm") -- 1897
					self:resetInput() -- 1898
					return {type = "none"} -- 1899
				end -- 1899
				self:emitSound("confirm") -- 1901
				self:resetInput() -- 1902
				return {type = "saveSlot", slot = slot.id} -- 1903
			end -- 1903
			if chosen.id == "delete" then -- 1903
				self.saveConfirmKind = "delete" -- 1906
				self.saveConfirmSlot = slot.id -- 1907
				self.saveConfirmSel = 1 -- 1908
				self:emitSound("confirm") -- 1909
				self:resetInput() -- 1910
				return {type = "none"} -- 1911
			end -- 1911
		end -- 1911
	end -- 1911
	return {type = "none"} -- 1916
end -- 1612
function MenuRenderer.prototype.navigateChapter(self, cur, keys) -- 1919
	local entry = CHAPTERS[cur + 1] -- 1920
	if entry == nil then -- 1920
		return 0 -- 1922
	end -- 1922
	if keys.left then -- 1922
		if cur == COMMON_START then -- 1922
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 1922
				return MUSEUM_CHAPTER_IDX -- 1927
			end -- 1927
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 1929
		end -- 1929
		if cur == SOLDIER_START or cur == CHILD_START then -- 1929
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 1932
		end -- 1932
		if cur == MUSEUM_CHAPTER_IDX then -- 1932
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 1935
		end -- 1935
		return math.max(0, cur - 1) -- 1937
	end -- 1937
	if keys.right then -- 1937
		if cur == GATE_CHAPTER_IDX then -- 1937
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 1937
				return CHILD_START -- 1942
			end -- 1942
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 1944
		end -- 1944
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 1944
			self.lastEndingSelected = cur -- 1947
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 1948
		end -- 1948
		if cur == MUSEUM_CHAPTER_IDX then -- 1948
			return COMMON_START -- 1951
		end -- 1951
		return math.min(#CHAPTERS - 1, cur + 1) -- 1953
	end -- 1953
	if keys.down then -- 1953
		if entry.track == "common" then -- 1953
			local next = nearestOnTrack("soldier", entry.col) -- 1957
			return next >= 0 and next or cur -- 1958
		end -- 1958
		if entry.track == "soldier" then -- 1958
			local next = nearestOnTrack("child", entry.col) -- 1961
			return next >= 0 and next or cur -- 1962
		end -- 1962
		if entry.track == "extra" and CHILD_END_IDX >= 0 then -- 1962
			return CHILD_END_IDX -- 1965
		end -- 1965
		return cur -- 1967
	end -- 1967
	if keys.up then -- 1967
		if entry.track == "child" then -- 1967
			local next = nearestOnTrack("soldier", entry.col) -- 1971
			return next >= 0 and next or cur -- 1972
		end -- 1972
		if entry.track == "soldier" then -- 1972
			local next = nearestOnTrack("common", entry.col) -- 1975
			return next >= 0 and next or cur -- 1976
		end -- 1976
		if entry.track == "extra" and SOLDIER_END_IDX >= 0 then -- 1976
			return SOLDIER_END_IDX -- 1979
		end -- 1979
		return cur -- 1981
	end -- 1981
	return cur -- 1983
end -- 1919
function MenuRenderer.prototype.isSessionChapter(self, entry) -- 1986
	if not self.hasSession or self.sessionRoomKey == "" or entry.room.key ~= self.sessionRoomKey then -- 1986
		return false -- 1988
	end -- 1988
	if entry.zoneIdx ~= nil and entry.zoneIdx ~= 0 then -- 1988
		return false -- 1991
	end -- 1991
	if entry.route == nil then -- 1991
		return true -- 1994
	end -- 1994
	if self.sessionRoute == "" then -- 1994
		return entry.route == "child" -- 1997
	end -- 1997
	return entry.route == self.sessionRoute -- 1999
end -- 1986
function MenuRenderer.prototype.isEntryCleared(self, entry) -- 2002
	if entry.isMuseum then -- 2002
		return self.archiveMuseumSeen -- 2004
	end -- 2004
	if entry.isEnding and entry.route == "soldier" then -- 2004
		return self.archiveSoldierCleared -- 2007
	end -- 2007
	if entry.isEnding and entry.route == "child" then -- 2007
		return self.archiveChildCleared -- 2010
	end -- 2010
	return false -- 2012
end -- 2002
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2015
	if self.chapterMuseumConfirm then -- 2015
		local museumEntry = CHAPTERS[self.chapterSelected + 1] -- 2026
		if museumEntry == nil or not museumEntry.isMuseum then -- 2026
			self.chapterMuseumConfirm = false -- 2028
		else -- 2028
			local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2030
			local hiddenMsg = bothCleared and "这是隐藏关卡，是否直接进入体验？" or "这是双结局隐藏关卡，是否直接进入体验？" -- 2031
			local hiddenSub = bothCleared and "也可从正式序章旧井触发 · 章节试玩不写入正式档案" or "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案" -- 2034
			local dlgRes = self:drawConfirmDialog( -- 2037
				frame, -- 2038
				uiDraw, -- 2039
				uiInkDraw, -- 2040
				uiArt, -- 2041
				texts, -- 2042
				w, -- 2043
				h, -- 2044
				"进入隐藏关卡", -- 2045
				hiddenMsg, -- 2046
				"进入隐藏关", -- 2047
				"暂不进入", -- 2048
				self.chapterMuseumConfirmSel, -- 2049
				function(sel) -- 2050
					self.chapterMuseumConfirmSel = sel -- 2051
				end, -- 2050
				hiddenSub -- 2053
			) -- 2053
			if dlgRes == "confirm" then -- 2053
				self.chapterMuseumConfirm = false -- 2056
				self:emitSound("start") -- 2057
				self:resetInput() -- 2058
				return {type = "jump", roomIndex = museumEntry.roomIndex, route = museumEntry.route} -- 2059
			end -- 2059
			if dlgRes == "cancel" then -- 2059
				self.chapterMuseumConfirm = false -- 2066
				self:emitSound("back") -- 2067
				self:resetInput() -- 2068
			end -- 2068
			return {type = "none"} -- 2070
		end -- 2070
	end -- 2070
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 2074
	if frame.back or frame.rightClick then -- 2074
		self:emitSound("back") -- 2076
		return back -- 2077
	end -- 2077
	local layout = computeChapterLayout(w, h, frame.safe) -- 2080
	local stationBoxes = {} -- 2081
	local s = 0 -- 2082
	do -- 2082
		s = 0 -- 2083
		while s < #layout.stations do -- 2083
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 2084
			s = s + 1 -- 2083
		end -- 2083
	end -- 2083
	local prevSelected = self.chapterSelected -- 2087
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 2088
	local keys = frame.keys -- 2089
	if frame.click and hitStation >= 0 then -- 2089
		self.chapterSelected = hitStation -- 2091
	elseif keys.left or keys.right or keys.up or keys.down then -- 2091
		self.chapterSelected = self:navigateChapter(self.chapterSelected, keys) -- 2093
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 2093
		local step = frame.wheelY > 0.1 and -1 or 1 -- 2095
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 2096
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 2096
		self.chapterSelected = hitStation -- 2098
	end -- 2098
	if self.chapterSelected ~= prevSelected then -- 2098
		local ____opt_6 = CHAPTERS[self.chapterSelected + 1] -- 2098
		if ____opt_6 and ____opt_6.isEnding then -- 2098
			self.lastEndingSelected = self.chapterSelected -- 2102
		end -- 2102
		self:emitSound("hover") -- 2104
	end -- 2104
	uiDraw:drawRect( -- 2107
		Rect(0, 0, w, h), -- 2107
		Color(10, 12, 19, 206) -- 2107
	) -- 2107
	local marginX = layout.marginX -- 2109
	local topHeadY = h - 54 - frame.safe.top * 0.35 -- 2110
	texts:put( -- 2111
		"banner", -- 2111
		"选择章节", -- 2111
		marginX, -- 2111
		topHeadY, -- 2111
		toColor(PALETTE.textBright), -- 2111
		0, -- 2111
		0.5, -- 2111
		"Left", -- 2111
		4.5, -- 2111
		0.96, -- 2111
		0.1 -- 2111
	) -- 2111
	local badgeW = 114 -- 2114
	local badgeH = 24 -- 2115
	local badgeGap = 10 -- 2116
	local badgeY = topHeadY - 14 -- 2117
	local lampBadgeX = w - marginX - badgeW -- 2118
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 2119
	local function drawEndingBadge(bx, label, cleared, col) -- 2120
		uiInkDraw:drawRect( -- 2121
			Rect(bx, badgeY, badgeW, badgeH), -- 2122
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 2123
			cleared and 1.1 or 0.7, -- 2124
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 2125
		) -- 2125
		local dotX = bx + 14 -- 2127
		local dotY = badgeY + badgeH * 0.5 -- 2128
		if cleared then -- 2128
			drawDiamond( -- 2130
				uiInkDraw, -- 2130
				dotX, -- 2130
				dotY, -- 2130
				4.5, -- 2130
				toColor(col, 240) -- 2130
			) -- 2130
		else -- 2130
			drawDiamond( -- 2132
				uiInkDraw, -- 2132
				dotX, -- 2132
				dotY, -- 2132
				4.2, -- 2132
				Color(0, 0, 0, 0), -- 2132
				1, -- 2132
				toColor(PALETTE.silkDim, 140) -- 2132
			) -- 2132
		end -- 2132
		texts:put( -- 2134
			"xs", -- 2135
			label, -- 2136
			bx + 26, -- 2137
			dotY, -- 2138
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 2139
			0, -- 2140
			0.5, -- 2141
			"Left", -- 2142
			1, -- 2143
			cleared and 0.96 or 0.72, -- 2144
			0.08 -- 2145
		) -- 2145
	end -- 2120
	drawEndingBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan) -- 2148
	drawEndingBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber) -- 2149
	drawHairline( -- 2151
		uiInkDraw, -- 2151
		uiArt, -- 2151
		"chap_top_line", -- 2151
		w * 0.5, -- 2151
		topHeadY - 30, -- 2151
		w - marginX * 2, -- 2151
		PALETTE.silkDim, -- 2151
		0.58, -- 2151
		true, -- 2151
		2 -- 2151
	) -- 2151
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 2153
	local activeRoom = activeEntry.room -- 2154
	local theme = themeOf(activeRoom.key) -- 2155
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 2156
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 2157
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 2158
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 2159
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2160
	local museumHidden = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 2161
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素" -- 2162
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 2163
	local winX = layout.winX -- 2173
	local winY = layout.winY -- 2174
	local winW = layout.winW -- 2175
	local winH = layout.winH -- 2176
	local winBox = Rect(winX, winY, winW, winH) -- 2177
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 2178
	uiArt:tryPlace( -- 2180
		"ink_frame_mask", -- 2180
		"chap_win_shadow", -- 2180
		winX + winW * 0.5, -- 2180
		winY + winH * 0.5, -- 2180
		winW + 38, -- 2180
		winH + 30, -- 2180
		{ -- 2180
			color = toColor(PALETTE.inkVoid), -- 2181
			opacity = 0.88, -- 2181
			layer = -2 -- 2181
		} -- 2181
	) -- 2181
	local bgSlot = museumHidden and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key)) -- 2183
	local ____opt_8 = ASSET_SLOTS[bgSlot] -- 2183
	local slotAnchorY = ____opt_8 and ____opt_8.anchorY or 0 -- 2186
	local artH = winH - 8 -- 2187
	uiArt:tryPlace( -- 2188
		bgSlot, -- 2188
		"chap_win_art", -- 2188
		winX + winW * 0.5, -- 2188
		winY + 4 + artH * slotAnchorY, -- 2188
		winW - 8, -- 2188
		artH, -- 2188
		{opacity = museumHidden and 0.62 or 0.94, layer = -1} -- 2188
	) -- 2188
	fillVGradRect( -- 2191
		uiInkDraw, -- 2191
		winX, -- 2191
		winY, -- 2191
		winW, -- 2191
		56, -- 2191
		Color(10, 12, 19, 210), -- 2191
		Color(10, 12, 19, 0) -- 2191
	) -- 2191
	fillVGradRect( -- 2192
		uiInkDraw, -- 2192
		winX, -- 2192
		winY + winH - 42, -- 2192
		winW, -- 2192
		42, -- 2192
		Color(10, 12, 19, 0), -- 2192
		Color(10, 12, 19, 155) -- 2192
	) -- 2192
	fillHGradRect( -- 2193
		uiInkDraw, -- 2193
		winX, -- 2193
		winY, -- 2193
		30, -- 2193
		winH, -- 2193
		Color(10, 12, 19, 130), -- 2193
		Color(10, 12, 19, 0) -- 2193
	) -- 2193
	fillHGradRect( -- 2194
		uiInkDraw, -- 2194
		winX + winW - 30, -- 2194
		winY, -- 2194
		30, -- 2194
		winH, -- 2194
		Color(10, 12, 19, 0), -- 2194
		Color(10, 12, 19, 130) -- 2194
	) -- 2194
	drawFiligreeCorners( -- 2195
		uiInkDraw, -- 2195
		uiArt, -- 2195
		"chap_win_frame", -- 2195
		winX, -- 2195
		winY, -- 2195
		winW, -- 2195
		winH, -- 2195
		winHover and PALETTE.textBright or trackAccent, -- 2195
		winHover and 0.92 or 0.72, -- 2195
		30, -- 2195
		true, -- 2195
		3 -- 2195
	) -- 2195
	texts:put( -- 2197
		"xs", -- 2198
		((((activeEntry.actCodeOverride or theme.actCode) .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 2199
		winX + 18, -- 2200
		winY + 20, -- 2201
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid), -- 2202
		0, -- 2203
		0.5, -- 2204
		"Left", -- 2205
		1.4, -- 2206
		0.94, -- 2207
		0.08 -- 2208
	) -- 2208
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 2212
	local isCleared = self:isEntryCleared(activeEntry) -- 2213
	local winStatusLabel = "" -- 2214
	local winStatusCol = PALETTE.silkLine -- 2215
	if isCurrentSess then -- 2215
		winStatusLabel = "当前存档" -- 2217
		winStatusCol = PALETTE.cyanCore -- 2218
	elseif museumHidden then -- 2218
		winStatusLabel = bothCleared and "旧井可启" or "隐藏关卡" -- 2220
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 2221
	elseif isCleared then -- 2221
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 2223
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 2224
	end -- 2224
	if winStatusLabel ~= "" then -- 2224
		local stW = math.max( -- 2227
			76, -- 2227
			visualTextWidth(winStatusLabel, 15) + 22 -- 2227
		) -- 2227
		local stX = winX + winW - stW - 14 -- 2228
		local stY = winY + winH - 34 -- 2229
		uiInkDraw:drawRect( -- 2230
			Rect(stX, stY, stW, 22), -- 2230
			Color(12, 16, 24, 210), -- 2230
			0.9, -- 2230
			toColor(winStatusCol, 200) -- 2230
		) -- 2230
		texts:put( -- 2231
			"xs", -- 2231
			winStatusLabel, -- 2231
			stX + stW * 0.5, -- 2231
			stY + 11, -- 2231
			toColor(winStatusCol), -- 2231
			0.5, -- 2231
			0.5, -- 2231
			"Center", -- 2231
			1, -- 2231
			0.96, -- 2231
			0.06 -- 2231
		) -- 2231
	end -- 2231
	local infoX = winX + winW + 36 -- 2234
	local infoW = math.max(260, w - marginX - infoX) -- 2235
	local infoCenterY = winY + winH * 0.5 -- 2236
	drawMistCurve( -- 2237
		uiArt, -- 2237
		"chap_info_mist", -- 2237
		infoX + infoW * 0.5, -- 2237
		infoCenterY + 34, -- 2237
		math.min(440, infoW + 20), -- 2237
		82, -- 2237
		trackAccent, -- 2237
		0.22, -- 2237
		-1 -- 2237
	) -- 2237
	local volTagY = winY + winH - 16 -- 2239
	texts:put( -- 2240
		"xs", -- 2240
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 2240
		infoX, -- 2240
		volTagY, -- 2240
		toColor(trackAccent), -- 2240
		0, -- 2240
		0.5, -- 2240
		"Left", -- 2240
		2, -- 2240
		0.95, -- 2240
		0.08 -- 2240
	) -- 2240
	local sep = " · " -- 2243
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 2244
	local titleY = winY + winH - 60 -- 2245
	if sIdx > 0 then -- 2245
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 2247
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 2248
		local xlLW = visualTextWidth(leftPart, 44) -- 2249
		local xlRW = visualTextWidth(rightPart, 44) -- 2250
		local useXl = xlLW + xlRW + 40 <= infoW -- 2251
		local titleBucket = useXl and "xl" or "lg" -- 2252
		local lw = useXl and xlLW or visualTextWidth(leftPart, 28) -- 2253
		local dotGap = useXl and 18 or 13 -- 2254
		texts:put( -- 2255
			titleBucket, -- 2255
			leftPart, -- 2255
			infoX, -- 2255
			titleY, -- 2255
			toColor(PALETTE.textBright), -- 2255
			0, -- 2255
			0.5, -- 2255
			"Left", -- 2255
			useXl and 1.8 or 1.4, -- 2255
			1, -- 2255
			0.1 -- 2255
		) -- 2255
		drawBlossomDot( -- 2256
			uiInkDraw, -- 2256
			uiArt, -- 2256
			"chap_title_dot", -- 2256
			infoX + lw + dotGap, -- 2256
			titleY - 1, -- 2256
			useXl and 11 or 8, -- 2256
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 2256
			0.92, -- 2256
			4 -- 2256
		) -- 2256
		texts:put( -- 2257
			titleBucket, -- 2257
			rightPart, -- 2257
			infoX + lw + dotGap * 2, -- 2257
			titleY, -- 2257
			toColor(PALETTE.textBright), -- 2257
			0, -- 2257
			0.5, -- 2257
			"Left", -- 2257
			useXl and 1.8 or 1.4, -- 2257
			1, -- 2257
			0.1 -- 2257
		) -- 2257
	else -- 2257
		local useXl = visualTextWidth(activeTitleZh, 44) <= infoW -- 2259
		texts:put( -- 2260
			useXl and "xl" or "lg", -- 2260
			activeTitleZh, -- 2260
			infoX, -- 2260
			titleY, -- 2260
			toColor(PALETTE.textBright), -- 2260
			0, -- 2260
			0.5, -- 2260
			"Left", -- 2260
			1.8, -- 2260
			1, -- 2260
			0.1 -- 2260
		) -- 2260
	end -- 2260
	local divY = titleY - 30 -- 2263
	drawHairline( -- 2264
		uiInkDraw, -- 2264
		uiArt, -- 2264
		"chap_info_line", -- 2264
		infoX + math.min(210, infoW * 0.5), -- 2264
		divY, -- 2264
		math.min(420, infoW), -- 2264
		PALETTE.silkDim, -- 2264
		0.56, -- 2264
		false, -- 2264
		2 -- 2264
	) -- 2264
	local whisperY = divY - 24 -- 2266
	local displayWhisper = museumHidden and (bothCleared and "双结局已成，序章旧井微光已现，亦可由此入关。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 2267
	texts:put( -- 2270
		"sm", -- 2270
		displayWhisper, -- 2270
		infoX, -- 2270
		whisperY, -- 2270
		toColor(PALETTE.textMid), -- 2270
		0, -- 2270
		0.5, -- 2270
		"Left", -- 2270
		0.6, -- 2270
		0.95, -- 2270
		0.08 -- 2270
	) -- 2270
	local ruleY = whisperY - 28 -- 2272
	local ruleText = activeEntry.ruleHint or "" -- 2273
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 2274
	if activeEntry.isMuseum then -- 2274
		if self.archiveMuseumSeen then -- 2274
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 2283
			ruleCol = PALETTE.emerald -- 2284
		elseif bothCleared then -- 2284
			ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。" -- 2286
			ruleCol = PALETTE.amber -- 2287
		else -- 2287
			ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。" -- 2289
			ruleCol = PALETTE.amberDim -- 2290
		end -- 2290
	end -- 2290
	if ruleText ~= "" then -- 2290
		texts:put( -- 2294
			"xs", -- 2294
			ruleText, -- 2294
			infoX, -- 2294
			ruleY, -- 2294
			toColor(ruleCol), -- 2294
			0, -- 2294
			0.5, -- 2294
			"Left", -- 2294
			0.4, -- 2294
			0.94, -- 2294
			0.08 -- 2294
		) -- 2294
	end -- 2294
	local presetClicked = false -- 2298
	local isGateHub = activeEntry.isHub == true -- 2299
	local goY = winY + 8 -- 2300
	local goH = 40 -- 2301
	if isGateHub then -- 2301
		local presetY = goY + goH + 14 -- 2303
		local presetH = 28 -- 2304
		local lblW = 70 -- 2305
		local pillGap = 10 -- 2306
		local keyHintW = frame.mode == "touch" and 0 or 72 -- 2307
		local pillW = math.min( -- 2308
			186, -- 2308
			math.max( -- 2308
				132, -- 2308
				math.floor((infoW - lblW - pillGap * 2 - keyHintW) / 2) -- 2308
			) -- 2308
		) -- 2308
		local pill0X = infoX + lblW + 6 -- 2309
		local pill1X = pill0X + pillW + pillGap -- 2310
		local pillBoxes = { -- 2311
			Rect(pill0X, presetY, pillW, presetH), -- 2311
			Rect(pill1X, presetY, pillW, presetH) -- 2311
		} -- 2311
		if frame.prevTab or frame.nextTab then -- 2311
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 2314
			self:emitSound("toggle") -- 2315
		end -- 2315
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 2317
		if hitPreset >= 0 then -- 2317
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 2319
			if self.gatePreviewPreset ~= nextPreset then -- 2319
				self.gatePreviewPreset = nextPreset -- 2321
				self:emitSound("toggle") -- 2322
			end -- 2322
			presetClicked = true -- 2324
		end -- 2324
		texts:put( -- 2327
			"xs", -- 2327
			"起手血量", -- 2327
			infoX, -- 2327
			presetY + presetH * 0.5, -- 2327
			toColor(PALETTE.textMid), -- 2327
			0, -- 2327
			0.5, -- 2327
			"Left", -- 2327
			0.8, -- 2327
			0.9, -- 2327
			0.08 -- 2327
		) -- 2327
		local function drawPresetPill(box, label, selected, col) -- 2329
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 2330
			uiInkDraw:drawRect( -- 2331
				box, -- 2332
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 2333
				selected and 1.3 or 0.8, -- 2334
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 2335
			) -- 2335
			texts:put( -- 2337
				"xs", -- 2338
				label, -- 2339
				box.x + box.width * 0.5, -- 2340
				box.y + box.height * 0.5, -- 2341
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 2342
				0.5, -- 2343
				0.5, -- 2344
				"Center", -- 2345
				0.6, -- 2346
				selected and 1 or 0.8, -- 2347
				0.08 -- 2348
			) -- 2348
		end -- 2329
		drawPresetPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan) -- 2351
		drawPresetPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber) -- 2352
		if frame.mode ~= "touch" and pill1X + pillW + 64 <= infoX + infoW then -- 2352
			local toggleHint = frame.mode == "gamepad" and "LB/RB" or "Q/E 切换" -- 2354
			texts:put( -- 2355
				"xs", -- 2355
				toggleHint, -- 2355
				pill1X + pillW + 10, -- 2355
				presetY + presetH * 0.5, -- 2355
				toColor(PALETTE.textDim), -- 2355
				0, -- 2355
				0.5, -- 2355
				"Left", -- 2355
				0.6, -- 2355
				0.72, -- 2355
				0.06 -- 2355
			) -- 2355
		end -- 2355
	end -- 2355
	local goX = infoX -- 2359
	local goW = museumHidden and 228 or 206 -- 2360
	local goBox = Rect(goX, goY, goW, goH) -- 2361
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 2362
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2363
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 2364
	local goLabel = museumHidden and "进入隐藏关" or (activeEntry.isMuseum and "重温西厅" or "入此卷章") -- 2365
	local goRibbonW = museumHidden and 260 or 238 -- 2366
	local goRibbonX = goX + (museumHidden and 112 or 100) -- 2367
	local goLineW = museumHidden and 206 or 184 -- 2368
	local goLineX = goX + (museumHidden and 102 or 90) -- 2369
	local goTagX = goX + (museumHidden and 168 or 152) -- 2370
	local goDotCol = museumHidden and PALETTE.amber or PALETTE.rouge -- 2371
	local goRibCol = museumHidden and (goHover and PALETTE.amber or PALETTE.amberDim) or (goHover and PALETTE.rouge or PALETTE.rougeSoft) -- 2372
	drawSilkRibbon( -- 2375
		uiDraw, -- 2375
		uiArt, -- 2375
		"chap_go_rib", -- 2375
		goRibbonX, -- 2375
		goY + goH * 0.5, -- 2375
		goRibbonW, -- 2375
		38, -- 2375
		goRibCol, -- 2375
		(goHover and 0.68 or 0.46) * breathe, -- 2375
		0 -- 2375
	) -- 2375
	drawHairline( -- 2376
		uiInkDraw, -- 2376
		uiArt, -- 2376
		"chap_go_line", -- 2376
		goLineX, -- 2376
		goY + 3, -- 2376
		goLineW, -- 2376
		PALETTE.silkLine, -- 2376
		goHover and 0.68 or 0.4, -- 2376
		false, -- 2376
		2 -- 2376
	) -- 2376
	drawBlossomDot( -- 2377
		uiInkDraw, -- 2377
		uiArt, -- 2377
		"chap_go_dot", -- 2377
		goX + 14, -- 2377
		goY + goH * 0.5, -- 2377
		14, -- 2377
		goDotCol, -- 2377
		0.96, -- 2377
		4 -- 2377
	) -- 2377
	texts:put( -- 2378
		"md", -- 2378
		goLabel, -- 2378
		goX + 34, -- 2378
		goY + goH * 0.5, -- 2378
		toColor(PALETTE.textBright), -- 2378
		0, -- 2378
		0.5, -- 2378
		"Left", -- 2378
		3.4, -- 2378
		1, -- 2378
		0.1 -- 2378
	) -- 2378
	texts:put( -- 2379
		"xs", -- 2379
		chapConfirmTag, -- 2379
		goTagX, -- 2379
		goY + goH * 0.5, -- 2379
		toColor(PALETTE.textDim), -- 2379
		0, -- 2379
		0.5, -- 2379
		"Left", -- 2379
		1, -- 2379
		0.82, -- 2379
		0.08 -- 2379
	) -- 2379
	local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 2380
	if goX + goW + 170 <= infoX + infoW then -- 2380
		texts:put( -- 2384
			"xs", -- 2384
			previewHint, -- 2384
			goX + goW + 18, -- 2384
			goY + goH * 0.5, -- 2384
			toColor(PALETTE.textDim), -- 2384
			0, -- 2384
			0.5, -- 2384
			"Left", -- 2384
			0.6, -- 2384
			0.78, -- 2384
			0.08 -- 2384
		) -- 2384
	end -- 2384
	local veilCenterY = layout.veilY + layout.veilH * 0.5 -- 2388
	drawSilkVeil( -- 2389
		uiDraw, -- 2389
		uiArt, -- 2389
		"chap_track_veil", -- 2389
		w * 0.5, -- 2389
		veilCenterY, -- 2389
		w - marginX * 1.1, -- 2389
		layout.veilH, -- 2389
		PALETTE.inkWash, -- 2389
		0.78, -- 2389
		-2 -- 2389
	) -- 2389
	drawHairline( -- 2390
		uiInkDraw, -- 2390
		uiArt, -- 2390
		"chap_map_top", -- 2390
		w * 0.5, -- 2390
		layout.veilY + layout.veilH - 1, -- 2390
		w - marginX * 1.4, -- 2390
		PALETTE.silkDim, -- 2390
		0.28, -- 2390
		false, -- 2390
		1 -- 2390
	) -- 2390
	drawHairline( -- 2391
		uiInkDraw, -- 2391
		uiArt, -- 2391
		"chap_map_bot", -- 2391
		w * 0.5, -- 2391
		layout.veilY + 1, -- 2391
		w - marginX * 1.4, -- 2391
		PALETTE.silkDim, -- 2391
		0.28, -- 2391
		false, -- 2391
		1 -- 2391
	) -- 2391
	local row0Y = layout.rowY[1] -- 2393
	local row1Y = layout.rowY[2] -- 2394
	local row2Y = layout.rowY[3] -- 2395
	local spineX = layout.spineX -- 2396
	local trackX0 = layout.trackX0 -- 2397
	local trackX1 = layout.trackX1 -- 2398
	local conduitY = layout.conduitY -- 2399
	local soldierHighlight = activeEntry.track == "soldier" or isGateHub and self.gatePreviewPreset == "full" -- 2401
	local childHighlight = activeEntry.track == "child" or isGateHub and self.gatePreviewPreset == "injured" -- 2402
	local commonAlpha = activeEntry.track == "common" and 195 or 135 -- 2403
	local soldierAlpha = soldierHighlight and 225 or 125 -- 2404
	local childAlpha = childHighlight and 225 or 125 -- 2405
	local forkAlpha = isGateHub and 225 or 165 -- 2406
	local function drawTrackHeader(y, title, sub, col, bright) -- 2409
		uiInkDraw:drawRect( -- 2410
			Rect(layout.headerX, y - 16, 3, 32), -- 2411
			toColor(col, bright and 235 or 135) -- 2412
		) -- 2412
		texts:put( -- 2414
			"sm", -- 2414
			title, -- 2414
			layout.headerX + 12, -- 2414
			y + 7, -- 2414
			toColor(bright and PALETTE.textBright or col), -- 2414
			0, -- 2414
			0.5, -- 2414
			"Left", -- 2414
			1.4, -- 2414
			bright and 0.98 or 0.84, -- 2414
			0.08 -- 2414
		) -- 2414
		texts:put( -- 2415
			"xs", -- 2415
			sub, -- 2415
			layout.headerX + 12, -- 2415
			y - 12, -- 2415
			toColor(bright and col or PALETTE.textDim), -- 2415
			0, -- 2415
			0.5, -- 2415
			"Left", -- 2415
			0.4, -- 2415
			bright and 0.94 or 0.78, -- 2415
			0.08 -- 2415
		) -- 2415
	end -- 2409
	drawTrackHeader( -- 2417
		row0Y, -- 2417
		"共通篇", -- 2417
		"2D 像素 · 血量继承", -- 2417
		PALETTE.silkLine, -- 2417
		activeEntry.track == "common" -- 2417
	) -- 2417
	drawTrackHeader( -- 2418
		row1Y, -- 2418
		"双人同行线", -- 2418
		"满血 ≥80% · 2D 像素", -- 2418
		PALETTE.cyan, -- 2418
		soldierHighlight -- 2418
	) -- 2418
	drawTrackHeader( -- 2419
		row2Y, -- 2419
		"小满独行线", -- 2419
		"受伤 <80% · 真 3D", -- 2419
		PALETTE.amber, -- 2419
		childHighlight -- 2419
	) -- 2419
	uiInkDraw:drawSegment( -- 2422
		Vec2(trackX0, row0Y), -- 2422
		Vec2(trackX1, row0Y), -- 2422
		1.15, -- 2422
		toColor(PALETTE.silkLine, commonAlpha) -- 2422
	) -- 2422
	local forkCol = toColor(PALETTE.rouge, forkAlpha) -- 2425
	uiInkDraw:drawSegment( -- 2426
		Vec2(trackX1, row0Y - 12), -- 2426
		Vec2(trackX1, conduitY), -- 2426
		1.15, -- 2426
		forkCol -- 2426
	) -- 2426
	drawChevron( -- 2427
		uiInkDraw, -- 2427
		trackX1, -- 2427
		(row0Y - 12 + conduitY) * 0.5, -- 2427
		7, -- 2427
		0, -- 2427
		-1, -- 2427
		1, -- 2427
		forkCol -- 2427
	) -- 2427
	local midConduitX = (spineX + trackX1) * 0.5 -- 2428
	local conduitGapHalf = 88 -- 2429
	if midConduitX - conduitGapHalf > spineX + 12 then -- 2429
		uiInkDraw:drawSegment( -- 2431
			Vec2(trackX1, conduitY), -- 2431
			Vec2(midConduitX + conduitGapHalf, conduitY), -- 2431
			1.1, -- 2431
			forkCol -- 2431
		) -- 2431
		uiInkDraw:drawSegment( -- 2432
			Vec2(midConduitX - conduitGapHalf, conduitY), -- 2432
			Vec2(spineX, conduitY), -- 2432
			1.1, -- 2432
			forkCol -- 2432
		) -- 2432
		drawChevron( -- 2433
			uiInkDraw, -- 2433
			(trackX1 + midConduitX + conduitGapHalf) * 0.5, -- 2433
			conduitY, -- 2433
			7, -- 2433
			-1, -- 2433
			0, -- 2433
			1, -- 2433
			forkCol -- 2433
		) -- 2433
		drawChevron( -- 2434
			uiInkDraw, -- 2434
			(spineX + midConduitX - conduitGapHalf) * 0.5, -- 2434
			conduitY, -- 2434
			7, -- 2434
			-1, -- 2434
			0, -- 2434
			1, -- 2434
			forkCol -- 2434
		) -- 2434
	else -- 2434
		uiInkDraw:drawSegment( -- 2436
			Vec2(trackX1, conduitY), -- 2436
			Vec2(spineX, conduitY), -- 2436
			1.1, -- 2436
			forkCol -- 2436
		) -- 2436
	end -- 2436
	texts:put( -- 2438
		"xs", -- 2438
		"城门 80% 血量分线", -- 2438
		midConduitX, -- 2438
		conduitY, -- 2438
		toColor(isGateHub and PALETTE.crimsonCore or PALETTE.rouge), -- 2438
		0.5, -- 2438
		0.5, -- 2438
		"Center", -- 2438
		1, -- 2438
		isGateHub and 0.98 or 0.86, -- 2438
		0.08 -- 2438
	) -- 2438
	drawDiamond( -- 2439
		uiInkDraw, -- 2439
		spineX, -- 2439
		conduitY, -- 2439
		4.2, -- 2439
		toColor(PALETTE.rouge, forkAlpha) -- 2439
	) -- 2439
	local soldierLineCol = toColor(PALETTE.cyan, soldierAlpha) -- 2442
	uiInkDraw:drawSegment( -- 2443
		Vec2(spineX, conduitY - 4), -- 2443
		Vec2(spineX, row1Y), -- 2443
		1.15, -- 2443
		soldierLineCol -- 2443
	) -- 2443
	uiInkDraw:drawSegment( -- 2444
		Vec2(spineX, row1Y), -- 2444
		Vec2(trackX1, row1Y), -- 2444
		1.15, -- 2444
		soldierLineCol -- 2444
	) -- 2444
	drawChevron( -- 2445
		uiInkDraw, -- 2445
		spineX + 18, -- 2445
		row1Y, -- 2445
		7, -- 2445
		1, -- 2445
		0, -- 2445
		1, -- 2445
		soldierLineCol -- 2445
	) -- 2445
	local childLineCol = toColor(PALETTE.amber, childAlpha) -- 2448
	uiInkDraw:drawSegment( -- 2449
		Vec2(spineX, row1Y - 2), -- 2449
		Vec2(spineX, row2Y), -- 2449
		1.15, -- 2449
		childLineCol -- 2449
	) -- 2449
	uiInkDraw:drawSegment( -- 2450
		Vec2(spineX, row2Y), -- 2450
		Vec2(trackX1, row2Y), -- 2450
		1.15, -- 2450
		childLineCol -- 2450
	) -- 2450
	drawChevron( -- 2451
		uiInkDraw, -- 2451
		spineX + 18, -- 2451
		row2Y, -- 2451
		7, -- 2451
		1, -- 2451
		0, -- 2451
		1, -- 2451
		childLineCol -- 2451
	) -- 2451
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 195 or (bothCleared and 165 or 105)) -- 2454
	drawDashedSegment( -- 2458
		uiInkDraw, -- 2458
		trackX1 + 12, -- 2458
		row1Y, -- 2458
		layout.joinX, -- 2458
		row1Y, -- 2458
		0.95, -- 2458
		museumLineCol, -- 2458
		5, -- 2458
		4 -- 2458
	) -- 2458
	drawDashedSegment( -- 2459
		uiInkDraw, -- 2459
		trackX1 + 12, -- 2459
		row2Y, -- 2459
		layout.joinX, -- 2459
		row2Y, -- 2459
		0.95, -- 2459
		museumLineCol, -- 2459
		5, -- 2459
		4 -- 2459
	) -- 2459
	drawDashedSegment( -- 2460
		uiInkDraw, -- 2460
		layout.joinX, -- 2460
		row1Y, -- 2460
		layout.joinX, -- 2460
		row2Y, -- 2460
		0.95, -- 2460
		museumLineCol, -- 2460
		5, -- 2460
		4 -- 2460
	) -- 2460
	drawDashedSegment( -- 2461
		uiInkDraw, -- 2461
		layout.joinX, -- 2461
		layout.museumY, -- 2461
		layout.museumX - 13, -- 2461
		layout.museumY, -- 2461
		0.95, -- 2461
		museumLineCol, -- 2461
		5, -- 2461
		4 -- 2461
	) -- 2461
	drawChevron( -- 2462
		uiInkDraw, -- 2462
		layout.museumX - 18, -- 2462
		layout.museumY, -- 2462
		6.5, -- 2462
		1, -- 2462
		0, -- 2462
		0.95, -- 2462
		museumLineCol -- 2462
	) -- 2462
	local i = 0 -- 2465
	do -- 2465
		i = 0 -- 2466
		while i < #CHAPTERS do -- 2466
			local st = layout.stations[i + 1] -- 2467
			local sx = st.x -- 2468
			local sy = st.y -- 2469
			local entry = CHAPTERS[i + 1] -- 2470
			local rt = themeOf(entry.room.key) -- 2471
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 2472
			local active = self.chapterSelected == i -- 2473
			local cleared = self:isEntryCleared(entry) -- 2474
			local isSess = self:isSessionChapter(entry) -- 2475
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 2476
			if isSess and not active then -- 2476
				uiArt:tryPlace( -- 2487
					"ink_enso_fine", -- 2487
					"chap_st_sess_" .. tostring(i), -- 2487
					sx, -- 2487
					sy, -- 2487
					24, -- 2487
					24, -- 2487
					{ -- 2487
						color = toColor(PALETTE.cyanCore), -- 2488
						opacity = 0.52 + 0.2 * math.sin(self.time * 3), -- 2488
						layer = 2 -- 2488
					} -- 2488
				) -- 2488
			end -- 2488
			if active then -- 2488
				fillRadialGlow( -- 2493
					uiGlow, -- 2493
					sx, -- 2493
					sy, -- 2493
					25, -- 2493
					25, -- 2493
					toColor(PALETTE.rouge, 38 * breathe), -- 2493
					Color(182, 58, 56, 0), -- 2493
					12 -- 2493
				) -- 2493
				uiArt:tryPlace( -- 2494
					"ink_enso_fine", -- 2494
					"chap_st_ring_" .. tostring(i), -- 2494
					sx, -- 2494
					sy, -- 2494
					31, -- 2494
					31, -- 2494
					{ -- 2494
						color = toColor(PALETTE.silkLine), -- 2495
						opacity = 0.82, -- 2495
						angle = self.time * 18, -- 2495
						layer = 3 -- 2495
					} -- 2495
				) -- 2495
				if entry.isHub or entry.isMuseum then -- 2495
					drawDiamond( -- 2498
						uiInkDraw, -- 2498
						sx, -- 2498
						sy, -- 2498
						8.5, -- 2498
						toColor(PALETTE.rouge, 245), -- 2498
						1.3, -- 2498
						toColor(PALETTE.textBright, 220) -- 2498
					) -- 2498
				else -- 2498
					drawBlossomDot( -- 2500
						uiInkDraw, -- 2500
						uiArt, -- 2500
						"chap_st_dot_" .. tostring(i), -- 2500
						sx, -- 2500
						sy, -- 2500
						16, -- 2500
						PALETTE.rouge, -- 2500
						0.98, -- 2500
						4 -- 2500
					) -- 2500
				end -- 2500
			elseif entry.isHub then -- 2500
				fillRadialGlow( -- 2503
					uiGlow, -- 2503
					sx, -- 2503
					sy, -- 2503
					18, -- 2503
					18, -- 2503
					toColor(PALETTE.rouge, 24 * breathe), -- 2503
					Color(182, 58, 56, 0), -- 2503
					10 -- 2503
				) -- 2503
				drawDiamond( -- 2504
					uiInkDraw, -- 2504
					sx, -- 2504
					sy, -- 2504
					8.2, -- 2504
					Color(26, 14, 18, 240), -- 2504
					1.4, -- 2504
					toColor(PALETTE.rouge, 235) -- 2504
				) -- 2504
				drawDiamond( -- 2505
					uiInkDraw, -- 2505
					sx, -- 2505
					sy, -- 2505
					3.6, -- 2505
					toColor(PALETTE.crimsonCore, 235) -- 2505
				) -- 2505
			elseif entry.isMuseum then -- 2505
				local hiddenNode = not self.archiveMuseumSeen -- 2507
				drawDiamond( -- 2508
					uiInkDraw, -- 2509
					sx, -- 2510
					sy, -- 2511
					8, -- 2512
					hiddenNode and Color(14, 18, 26, 225) or toColor(PALETTE.emerald, 195), -- 2513
					1.3, -- 2514
					toColor(baseCol, hiddenNode and (bothCleared and 225 or 175) or 235) -- 2515
				) -- 2515
				drawDiamond( -- 2517
					uiInkDraw, -- 2518
					sx, -- 2519
					sy, -- 2520
					3.2, -- 2521
					toColor(hiddenNode and (bothCleared and PALETTE.amberCore or PALETTE.amberDim) or PALETTE.textBright, hiddenNode and (bothCleared and 225 or 185) or 225) -- 2522
				) -- 2522
			elseif entry.isEnding then -- 2522
				if cleared then -- 2522
					fillRadialGlow( -- 2526
						uiGlow, -- 2526
						sx, -- 2526
						sy, -- 2526
						18, -- 2526
						18, -- 2526
						toColor(baseCol, 28 * breathe), -- 2526
						Color(baseCol.r, baseCol.g, baseCol.b, 0), -- 2526
						10 -- 2526
					) -- 2526
				end -- 2526
				uiArt:tryPlace( -- 2528
					"ink_enso_fine", -- 2528
					"chap_st_ring_" .. tostring(i), -- 2528
					sx, -- 2528
					sy, -- 2528
					21, -- 2528
					21, -- 2528
					{ -- 2528
						color = toColor(baseCol), -- 2529
						opacity = cleared and 0.94 or 0.72, -- 2529
						layer = 3 -- 2529
					} -- 2529
				) -- 2529
				drawDiamond( -- 2531
					uiInkDraw, -- 2532
					sx, -- 2533
					sy, -- 2534
					5.4, -- 2535
					cleared and toColor(baseCol, 240) or Color(16, 20, 30, 230), -- 2536
					1.1, -- 2537
					toColor(baseCol, 225) -- 2538
				) -- 2538
			else -- 2538
				uiArt:tryPlace( -- 2541
					"ink_enso_fine", -- 2541
					"chap_st_ring_" .. tostring(i), -- 2541
					sx, -- 2541
					sy, -- 2541
					17, -- 2541
					17, -- 2541
					{ -- 2541
						color = toColor(baseCol), -- 2542
						opacity = 0.82, -- 2542
						layer = 3 -- 2542
					} -- 2542
				) -- 2542
				drawBlossomDot( -- 2544
					uiInkDraw, -- 2544
					uiArt, -- 2544
					"chap_st_dot_" .. tostring(i), -- 2544
					sx, -- 2544
					sy, -- 2544
					7.5, -- 2544
					baseCol, -- 2544
					0.88, -- 2544
					4 -- 2544
				) -- 2544
			end -- 2544
			local labelY = entry.track == "common" and sy + 24 or sy - 23 -- 2548
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 2549
			texts:put( -- 2554
				"xs", -- 2554
				entryShortName, -- 2554
				sx, -- 2554
				labelY, -- 2554
				toColor(labelCol), -- 2554
				0.5, -- 2554
				0.5, -- 2554
				"Center", -- 2554
				0.8, -- 2554
				active and 1 or 0.88, -- 2554
				0.08 -- 2554
			) -- 2554
			if entry.isMuseum then -- 2554
				local subTag = self.archiveMuseumSeen and "可重温" or (bothCleared and "旧井可启" or "隐藏关卡") -- 2556
				texts:put( -- 2557
					"xs", -- 2557
					subTag, -- 2557
					sx, -- 2557
					sy + 22, -- 2557
					toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.amberDim)), -- 2557
					0.5, -- 2557
					0.5, -- 2557
					"Center", -- 2557
					0.4, -- 2557
					0.86, -- 2557
					0.06 -- 2557
				) -- 2557
			end -- 2557
			i = i + 1 -- 2466
		end -- 2466
	end -- 2466
	local backX = marginX -- 2561
	local backY = 34 + frame.safe.bottom * 0.45 -- 2562
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 2563
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 2564
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 2565
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 2566
	drawSilkKeycap( -- 2567
		uiInkDraw, -- 2567
		texts, -- 2567
		backX, -- 2567
		backY + 4, -- 2567
		48, -- 2567
		24, -- 2567
		chapBackTag, -- 2567
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 2567
		0.92, -- 2567
		backHover -- 2567
	) -- 2567
	texts:put( -- 2568
		"sm", -- 2568
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 2568
		backX + 60, -- 2568
		backY + 16, -- 2568
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 2568
		0, -- 2568
		0.5, -- 2568
		"Left", -- 2568
		1.8, -- 2568
		0.9, -- 2568
		0.08 -- 2568
	) -- 2568
	texts:put( -- 2569
		"xs", -- 2569
		chapFooter, -- 2569
		w - marginX, -- 2569
		backY + 16, -- 2569
		toColor(PALETTE.textDim), -- 2569
		1, -- 2569
		0.5, -- 2569
		"Right", -- 2569
		1, -- 2569
		0.76, -- 2569
		0.08 -- 2569
	) -- 2569
	if frame.click and backHover then -- 2569
		self:emitSound("back") -- 2572
		return back -- 2573
	end -- 2573
	local ____temp_10 -- 2576
	if frame.mode == "touch" then -- 2576
		____temp_10 = hitStation >= 0 and hitStation == prevSelected -- 2577
	else -- 2577
		____temp_10 = hitStation >= 0 -- 2578
	end -- 2578
	local stationConfirmed = ____temp_10 -- 2576
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 2576
		if museumHidden then -- 2576
			self.chapterMuseumConfirm = true -- 2581
			self.chapterMuseumConfirmSel = 1 -- 2582
			self:emitSound("confirm") -- 2583
			self:resetInput() -- 2584
			return {type = "none"} -- 2585
		end -- 2585
		self:emitSound("start") -- 2587
		return { -- 2588
			type = "jump", -- 2589
			roomIndex = activeEntry.roomIndex, -- 2590
			zoneIdx = activeEntry.zoneIdx, -- 2591
			route = activeEntry.route, -- 2592
			gatePreset = isGateHub and self.gatePreviewPreset or nil -- 2593
		} -- 2593
	end -- 2593
	return {type = "none"} -- 2596
end -- 2015
function MenuRenderer.prototype.drawControls(self, dt, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, backLabel, canLaunchStage, allowReloadCheatSheet) -- 2600
	if backLabel == nil then -- 2600
		backLabel = "返回标题" -- 2610
	end -- 2610
	if canLaunchStage == nil then -- 2610
		canLaunchStage = true -- 2611
	end -- 2611
	if allowReloadCheatSheet == nil then -- 2611
		allowReloadCheatSheet = false -- 2612
	end -- 2612
	self.tutorialBook.modeTab = self.controlsTab -- 2614
	self.tutorialBook.modeTabManual = self.controlsTabManual -- 2615
	local res = self.tutorialBook:updateAndDraw( -- 2616
		{ -- 2617
			dt = dt, -- 2618
			left = frame.keys.left, -- 2619
			right = frame.keys.right, -- 2620
			up = frame.keys.up, -- 2621
			down = frame.keys.down, -- 2622
			confirm = frame.keys.confirm, -- 2623
			back = frame.back, -- 2624
			prevTab = frame.prevTab, -- 2625
			nextTab = frame.nextTab, -- 2626
			click = frame.click, -- 2627
			rightClick = frame.rightClick, -- 2628
			inside = frame.inside, -- 2629
			pointer = frame.pointer, -- 2630
			wheelY = frame.wheelY, -- 2631
			swipeLeft = frame.swipeLeft, -- 2632
			swipeRight = frame.swipeRight, -- 2633
			mode = frame.mode, -- 2634
			layout = frame.layout, -- 2635
			safe = frame.safe, -- 2636
			allowReloadCheatSheet = allowReloadCheatSheet -- 2637
		}, -- 2637
		uiDraw, -- 2639
		uiInkDraw, -- 2640
		uiArt, -- 2641
		uiGlow, -- 2642
		texts, -- 2643
		w, -- 2644
		h, -- 2645
		canLaunchStage, -- 2646
		backLabel, -- 2647
		function(kind) return self:emitSound(kind) end -- 2648
	) -- 2648
	self.controlsTab = self.tutorialBook.modeTab -- 2650
	self.controlsTabManual = self.tutorialBook.modeTabManual -- 2651
	if res == "back" then -- 2651
		return {type = "backTitle"} -- 2653
	end -- 2653
	if res == "startTutorial" then -- 2653
		return {type = "startTutorial"} -- 2656
	end -- 2656
	return {type = "none"} -- 2658
end -- 2600
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, allowClearAll) -- 2662
	if allowClearAll == nil then -- 2662
		allowClearAll = false -- 2672
	end -- 2672
	if self.settingsClearConfirm then -- 2672
		return self:drawSettingsClearConfirm( -- 2675
			frame, -- 2675
			uiDraw, -- 2675
			uiInkDraw, -- 2675
			uiArt, -- 2675
			texts, -- 2675
			w, -- 2675
			h -- 2675
		) -- 2675
	end -- 2675
	if frame.back then -- 2675
		self:emitSound("back") -- 2678
		return true -- 2679
	end -- 2679
	local target = getActiveTarget() -- 2682
	local rows = __TS__ArraySlice(target:settingsRows()) -- 2683
	if allowClearAll then -- 2683
		rows[#rows + 1] = {id = "clearSaves", title = "清除全部存档"} -- 2686
	end -- 2686
	local s = input.settings -- 2688
	if self.settingsSelected >= #rows then -- 2688
		self.settingsSelected = 0 -- 2690
	end -- 2690
	uiDraw:drawRect( -- 2693
		Rect(0, 0, w, h), -- 2693
		Color(10, 12, 19, 206) -- 2693
	) -- 2693
	local marginX = math.max( -- 2695
		96, -- 2695
		56 + math.max(frame.safe.left, frame.safe.right) -- 2695
	) -- 2695
	local topHeadY = h - 52 - frame.safe.top * 0.35 -- 2696
	local topLineY = topHeadY - 28 -- 2697
	texts:put( -- 2698
		"banner", -- 2698
		target:settingsHeaderTitle(), -- 2698
		marginX, -- 2698
		topHeadY, -- 2698
		toColor(PALETTE.textBright), -- 2698
		0, -- 2698
		0.5, -- 2698
		"Left", -- 2698
		4, -- 2698
		0.96, -- 2698
		0.1 -- 2698
	) -- 2698
	local curSummary = target:settingsHeaderSummary(input.inputMode, s) -- 2699
	texts:put( -- 2700
		"xs", -- 2700
		curSummary, -- 2700
		marginX + 224, -- 2700
		topHeadY - 4, -- 2700
		toColor(PALETTE.amberCore), -- 2700
		0, -- 2700
		0.5, -- 2700
		"Left", -- 2700
		1.4, -- 2700
		0.88, -- 2700
		0.08 -- 2700
	) -- 2700
	drawHairline( -- 2701
		uiInkDraw, -- 2701
		uiArt, -- 2701
		"set_top_line", -- 2701
		w * 0.5, -- 2701
		topLineY, -- 2701
		w - marginX * 2, -- 2701
		PALETTE.silkDim, -- 2701
		0.6, -- 2701
		true, -- 2701
		2 -- 2701
	) -- 2701
	local panelW = math.min(760, w - marginX * 2) -- 2703
	local panelX = (w - panelW) * 0.5 -- 2704
	local touchRows = frame.mode == "touch" -- 2705
	local baseRowH = touchRows and 38 or 34 -- 2706
	local defaultStep = #rows <= 6 and 48 or (touchRows and 41 or 39) -- 2707
	local topListY = topLineY - 12 -- 2709
	local footerClearY = 42 + frame.safe.bottom * 0.45 + 22 -- 2710
	local availListH = math.max(140, topListY - footerClearY) -- 2711
	local rowStep = #rows > 0 and math.min( -- 2712
		defaultStep, -- 2713
		math.floor(availListH / #rows) -- 2713
	) or defaultStep -- 2713
	local rowH = math.min( -- 2715
		baseRowH, -- 2715
		math.max(25, rowStep - 4) -- 2715
	) -- 2715
	local firstY = topListY - rowH -- 2716
	local boxes = {} -- 2718
	local i = 0 -- 2719
	do -- 2719
		i = 0 -- 2720
		while i < #rows do -- 2720
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 2721
			i = i + 1 -- 2720
		end -- 2720
	end -- 2720
	local decMinX = panelX + panelW - (touchRows and 286 or 210) -- 2723
	local incMinX = panelX + panelW - (touchRows and 145 or 96) -- 2724
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 2725
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 2726
	local prevSetSel = self.settingsSelected -- 2727
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 2728
	if self.settingsSelected ~= prevSetSel then -- 2728
		self:emitSound("hover") -- 2730
	end -- 2730
	local function applyDelta(rowId, delta) -- 2733
		if rowId == "clearSaves" then -- 2733
			self.settingsClearConfirm = true -- 2735
			self.settingsClearSel = 1 -- 2736
			self:emitSound("confirm") -- 2737
			self:resetInput() -- 2738
			return false -- 2739
		end -- 2739
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 2741
		if res == "back" then -- 2741
			self:emitSound("back") -- 2743
			return true -- 2744
		end -- 2744
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 2744
			self:onAudioSettingsChanged(input) -- 2747
		end -- 2747
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 2747
			self:onAssistSettingsChanged(input) -- 2750
		end -- 2750
		if res == "control" and self.onControlSettingsChanged ~= nil then -- 2750
			self:onControlSettingsChanged(input, rowId) -- 2753
		end -- 2753
		if res == "viewport" and self.onViewportSettingsChanged ~= nil then -- 2753
			self:onViewportSettingsChanged(input) -- 2756
		end -- 2756
		if res == "display" then -- 2756
			if self.onToggleFullscreen ~= nil then -- 2756
				self:onToggleFullscreen() -- 2760
			elseif canToggleFullscreen() then -- 2760
				do -- 2760
					pcall(function() -- 2760
						App.fullScreen = not App.fullScreen -- 2763
					end) -- 2763
				end -- 2763
			end -- 2763
		end -- 2763
		if res ~= "none" then -- 2763
			self:emitSound("toggle") -- 2770
		end -- 2770
		return false -- 2772
	end -- 2733
	do -- 2733
		i = 0 -- 2775
		while i < #rows do -- 2775
			local row = rows[i + 1] -- 2776
			local box = boxes[i + 1] -- 2777
			local cy = box.y + box.height * 0.5 -- 2778
			local active = self.settingsSelected == i -- 2779
			if active then -- 2779
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2782
				drawSilkRibbon( -- 2783
					uiDraw, -- 2783
					uiArt, -- 2783
					"set_rib_" .. tostring(i), -- 2783
					panelX + panelW * 0.5, -- 2783
					cy, -- 2783
					panelW + 24, -- 2783
					rowH, -- 2783
					PALETTE.rougeSoft, -- 2783
					0.48 * breathe, -- 2783
					0 -- 2783
				) -- 2783
				drawHairline( -- 2784
					uiInkDraw, -- 2784
					uiArt, -- 2784
					"set_line_" .. tostring(i), -- 2784
					panelX + panelW * 0.5, -- 2784
					box.y + 3, -- 2784
					panelW - 24, -- 2784
					PALETTE.silkLine, -- 2784
					0.42 * breathe, -- 2784
					false, -- 2784
					2 -- 2784
				) -- 2784
				drawBlossomDot( -- 2785
					uiInkDraw, -- 2785
					uiArt, -- 2785
					"set_dot_" .. tostring(i), -- 2785
					panelX + 18, -- 2785
					cy, -- 2785
					14, -- 2785
					PALETTE.rouge, -- 2785
					0.96, -- 2785
					4 -- 2785
				) -- 2785
				fillRadialGlow( -- 2786
					uiGlow, -- 2786
					panelX + 18, -- 2786
					cy, -- 2786
					20, -- 2786
					14, -- 2786
					toColor(PALETTE.rouge, 24 * breathe), -- 2786
					Color(182, 58, 56, 0), -- 2786
					10 -- 2786
				) -- 2786
			else -- 2786
				drawBlossomDot( -- 2788
					uiInkDraw, -- 2788
					uiArt, -- 2788
					"set_dot_" .. tostring(i), -- 2788
					panelX + 18, -- 2788
					cy, -- 2788
					7, -- 2788
					PALETTE.silkDim, -- 2788
					0.42, -- 2788
					3 -- 2788
				) -- 2788
			end -- 2788
			texts:put( -- 2791
				"sm", -- 2792
				row.title, -- 2793
				panelX + 42, -- 2794
				cy, -- 2795
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2796
				0, -- 2797
				0.5, -- 2798
				"Left", -- 2799
				active and 2.4 or 1.6, -- 2800
				active and 1 or 0.88, -- 2801
				0.08 -- 2802
			) -- 2802
			local rawVal = row.id == "clearSaves" and "清除" or target:settingsValueText(row.id, s, input.inputMode) -- 2805
			local val = row.id == "aspectMode" and input:getStageViewport().isPortrait and rawVal .. "（横屏生效）" or rawVal -- 2808
			if val ~= "" then -- 2808
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 2812
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 2813
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 2814
				if frame.mode == "touch" then -- 2814
					local decRect = Rect(decMinX, box.y + 2, 46, box.height - 4) -- 2816
					local incRect = Rect(panelX + panelW - 50, box.y + 2, 46, box.height - 4) -- 2817
					uiInkDraw:drawRect( -- 2818
						decRect, -- 2818
						hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 2818
						0.9, -- 2818
						toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 2818
					) -- 2818
					uiInkDraw:drawRect( -- 2819
						incRect, -- 2819
						hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 2819
						0.9, -- 2819
						toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 2819
					) -- 2819
					texts:put( -- 2820
						"sm", -- 2820
						"-", -- 2820
						decRect.x + decRect.width * 0.5, -- 2820
						cy, -- 2820
						toColor(PALETTE.textBright), -- 2820
						0.5, -- 2820
						0.5, -- 2820
						"Center", -- 2820
						0.4, -- 2820
						0.95, -- 2820
						0.06 -- 2820
					) -- 2820
					texts:put( -- 2821
						"sm", -- 2821
						"+", -- 2821
						incRect.x + incRect.width * 0.5, -- 2821
						cy, -- 2821
						toColor(PALETTE.textBright), -- 2821
						0.5, -- 2821
						0.5, -- 2821
						"Center", -- 2821
						0.4, -- 2821
						0.95, -- 2821
						0.06 -- 2821
					) -- 2821
					local valCenterX = (decRect.x + decRect.width + incRect.x) * 0.5 -- 2822
					texts:put( -- 2823
						"sm", -- 2823
						val, -- 2823
						valCenterX, -- 2823
						cy, -- 2823
						toColor(valCol), -- 2823
						0.5, -- 2823
						0.5, -- 2823
						"Center", -- 2823
						0.8, -- 2823
						active and 1 or 0.88, -- 2823
						0.08 -- 2823
					) -- 2823
				else -- 2823
					if hoverDec then -- 2823
						uiInkDraw:drawRect( -- 2826
							Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 2826
							toColor(PALETTE.rougeSoft, 90), -- 2826
							0.8, -- 2826
							toColor(PALETTE.amberCore, 165) -- 2826
						) -- 2826
					elseif hoverInc then -- 2826
						uiInkDraw:drawRect( -- 2828
							Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 2828
							toColor(PALETTE.rougeSoft, 90), -- 2828
							0.8, -- 2828
							toColor(PALETTE.amberCore, 165) -- 2828
						) -- 2828
					end -- 2828
					local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 2830
					texts:put( -- 2831
						"sm", -- 2831
						decorated, -- 2831
						panelX + panelW - 24, -- 2831
						cy, -- 2831
						toColor(valCol), -- 2831
						1, -- 2831
						0.5, -- 2831
						"Right", -- 2831
						1, -- 2831
						active and 1 or 0.86, -- 2831
						0.08 -- 2831
					) -- 2831
				end -- 2831
			end -- 2831
			i = i + 1 -- 2775
		end -- 2775
	end -- 2775
	local backY = 40 + frame.safe.bottom * 0.45 -- 2836
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 2837
	texts:put( -- 2838
		"xs", -- 2838
		hint, -- 2838
		w * 0.5, -- 2838
		backY + 14, -- 2838
		toColor(PALETTE.textDim), -- 2838
		0.5, -- 2838
		0.5, -- 2838
		"Center", -- 2838
		1.2, -- 2838
		0.84, -- 2838
		0.08 -- 2838
	) -- 2838
	local clampStepRowIds = { -- 2841
		"masterVol", -- 2841
		"bgmVol", -- 2841
		"sfxVol", -- 2841
		"voiceVol", -- 2841
		"touchOpacity", -- 2841
		"touchScale" -- 2841
	} -- 2841
	local function isClampStepRow(id) -- 2842
		return __TS__ArrayIndexOf(clampStepRowIds, id) >= 0 -- 2842
	end -- 2842
	if frame.rightClick then -- 2842
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 2842
			self.settingsSelected = hoverRow -- 2846
			applyDelta(rows[hoverRow + 1].id, -1) -- 2847
			self:resetInput() -- 2848
			return false -- 2849
		end -- 2849
		self:emitSound("back") -- 2851
		return true -- 2852
	end -- 2852
	if wheelOnValueRow then -- 2852
		self.settingsSelected = hoverRow -- 2855
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 2856
		self:resetInput() -- 2857
		return false -- 2858
	end -- 2858
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2861
	if hit >= 0 then -- 2861
		self.settingsSelected = hit -- 2863
		local rowId = rows[hit + 1].id -- 2864
		local clickDelta = isClampStepRow(rowId) and 1 or 2 -- 2865
		if rowId ~= "back" then -- 2865
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 2865
				clickDelta = -1 -- 2868
			elseif frame.pointer.x >= incMinX then -- 2868
				clickDelta = 1 -- 2870
			end -- 2870
		end -- 2870
		if applyDelta(rowId, clickDelta) then -- 2870
			return true -- 2874
		end -- 2874
		self:resetInput() -- 2876
		return false -- 2877
	end -- 2877
	if frame.keys.left or frame.prevTab then -- 2877
		local id = rows[self.settingsSelected + 1].id -- 2880
		if id ~= "back" then -- 2880
			applyDelta(id, -1) -- 2882
			self:resetInput() -- 2883
		end -- 2883
		return false -- 2885
	end -- 2885
	if frame.keys.right or frame.nextTab then -- 2885
		local id = rows[self.settingsSelected + 1].id -- 2888
		if id ~= "back" then -- 2888
			applyDelta(id, 1) -- 2890
			self:resetInput() -- 2891
		end -- 2891
		return false -- 2893
	end -- 2893
	if frame.keys.confirm then -- 2893
		local id = rows[self.settingsSelected + 1].id -- 2896
		if applyDelta( -- 2896
			id, -- 2897
			isClampStepRow(id) and 1 or 2 -- 2897
		) then -- 2897
			return true -- 2898
		end -- 2898
		self:resetInput() -- 2900
		return false -- 2901
	end -- 2901
	return false -- 2903
end -- 2662
function MenuRenderer.prototype.drawSettingsClearConfirm(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 2907
	local res = self:drawConfirmDialog( -- 2916
		frame, -- 2917
		uiDraw, -- 2918
		uiInkDraw, -- 2919
		uiArt, -- 2920
		texts, -- 2921
		w, -- 2922
		h, -- 2923
		"清除全部存档", -- 2924
		"将先备份再清空跨局档案、自动存档与三个手动槽位。清除后回到序章，已解锁内容一并重置。", -- 2925
		"确认清除", -- 2926
		"取消", -- 2927
		self.settingsClearSel, -- 2928
		function(sel) -- 2929
			self.settingsClearSel = sel -- 2930
		end -- 2929
	) -- 2929
	if res == "confirm" then -- 2929
		self.settingsClearConfirm = false -- 2934
		self:emitSound("back") -- 2935
		self:resetInput() -- 2936
		if self.onClearAllSaves ~= nil then -- 2936
			self:onClearAllSaves() -- 2938
		end -- 2938
		return true -- 2940
	end -- 2940
	if res == "cancel" then -- 2940
		self.settingsClearConfirm = false -- 2943
		self:emitSound("back") -- 2944
		self:resetInput() -- 2945
	end -- 2945
	return false -- 2947
end -- 2907
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots, isTutorialStage) -- 2955
	if assistHintsEnabled == nil then -- 2955
		assistHintsEnabled = true -- 2966
	end -- 2966
	if safeUi == nil then -- 2966
		safeUi = ZERO_SAFE_INSETS -- 2968
	end -- 2968
	if isMaleRoguelike == nil then -- 2968
		isMaleRoguelike = false -- 2969
	end -- 2969
	if showLedgerEntry == nil then -- 2969
		showLedgerEntry = false -- 2970
	end -- 2970
	if canSaveSlots == nil then -- 2970
		canSaveSlots = false -- 2972
	end -- 2972
	if isTutorialStage == nil then -- 2972
		isTutorialStage = false -- 2973
	end -- 2973
	self.time = self.time + dt -- 2975
	local frame = self:readFrame(input, uiScale, safeUi) -- 2976
	if self.unsavedExit ~= nil then -- 2976
		return self:drawUnsavedExit( -- 2979
			self.unsavedExit, -- 2979
			frame, -- 2979
			uiDraw, -- 2979
			uiInkDraw, -- 2979
			uiArt, -- 2979
			texts, -- 2979
			w, -- 2979
			h -- 2979
		) -- 2979
	end -- 2979
	if self.pauseShowControls then -- 2979
		local allowReload = isMaleRoguelike or input.settings.reloadTipSeen -- 2983
		local ctrlAct = self:drawControls( -- 2984
			dt, -- 2984
			frame, -- 2984
			uiDraw, -- 2984
			uiInkDraw, -- 2984
			uiArt, -- 2984
			uiGlow, -- 2984
			texts, -- 2984
			w, -- 2984
			h, -- 2984
			"返回暂停", -- 2984
			false, -- 2984
			allowReload -- 2984
		) -- 2984
		if ctrlAct.type == "backTitle" then -- 2984
			self.pauseShowControls = false -- 2986
			self:resetInput() -- 2987
		end -- 2987
		return {type = "none"} -- 2989
	end -- 2989
	if self.pauseShowSettings then -- 2989
		if self:drawPauseSettings( -- 2989
			frame, -- 2993
			input, -- 2993
			uiDraw, -- 2993
			uiInkDraw, -- 2993
			uiArt, -- 2993
			uiGlow, -- 2993
			texts, -- 2993
			w, -- 2993
			h -- 2993
		) then -- 2993
			self.pauseShowSettings = false -- 2994
			self:resetInput() -- 2995
		end -- 2995
		return {type = "none"} -- 2997
	end -- 2997
	if self.pauseShowSaves then -- 2997
		local saveAct = self:drawSavesPanel( -- 3001
			frame, -- 3001
			uiDraw, -- 3001
			uiInkDraw, -- 3001
			uiArt, -- 3001
			uiGlow, -- 3001
			texts, -- 3001
			w, -- 3001
			h, -- 3001
			true, -- 3001
			canSaveSlots -- 3001
		) -- 3001
		if saveAct.type == "backPause" then -- 3001
			self.pauseShowSaves = false -- 3003
			self:resetInput() -- 3004
			return {type = "none"} -- 3005
		end -- 3005
		if saveAct.type == "loadSlot" then -- 3005
			self.pauseShowSaves = false -- 3008
			return saveAct -- 3009
		end -- 3009
		return saveAct -- 3011
	end -- 3011
	if frame.back or frame.rightClick then -- 3011
		self.pauseShowControls = false -- 3015
		self.pauseShowSettings = false -- 3016
		self.pauseShowSaves = false -- 3017
		self:emitSound("pauseClose") -- 3018
		return {type = "resume"} -- 3019
	end -- 3019
	local allowFs = canToggleFullscreen() -- 3022
	local allowQuit = canQuitApp() -- 3023
	local pauseItems = __TS__ArrayFilter( -- 3024
		PAUSE_ITEMS, -- 3024
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) and (not isTutorialStage or item.id ~= "saves") end -- 3024
	) -- 3024
	if self.pauseSelected >= #pauseItems then -- 3024
		self.pauseSelected = 0 -- 3031
	end -- 3031
	uiDraw:drawRect( -- 3034
		Rect(0, 0, w, h), -- 3034
		Color(8, 10, 16, 102) -- 3034
	) -- 3034
	fillHGradRect( -- 3035
		uiDraw, -- 3035
		0, -- 3035
		0, -- 3035
		w * 0.27 + frame.safe.left, -- 3035
		h, -- 3035
		Color(9, 11, 18, 232), -- 3035
		Color(10, 13, 21, 198) -- 3035
	) -- 3035
	fillHGradRect( -- 3036
		uiDraw, -- 3036
		w * 0.27 + frame.safe.left, -- 3036
		0, -- 3036
		w * 0.21, -- 3036
		h, -- 3036
		Color(10, 13, 21, 198), -- 3036
		Color(10, 13, 21, 0) -- 3036
	) -- 3036
	local menuX = 110 + frame.safe.left * 0.6 -- 3038
	local veryCompact = #pauseItems >= 10 -- 3039
	local compact = #pauseItems > 8 -- 3040
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 3041
	uiArt:tryPlace( -- 3042
		"ink_vstream", -- 3042
		"pause_vstream", -- 3042
		menuX - 32, -- 3042
		h * 0.5, -- 3042
		34, -- 3042
		h * 0.78, -- 3042
		{ -- 3042
			color = toColor(PALETTE.silkDim), -- 3043
			opacity = 0.48, -- 3043
			layer = 1 -- 3043
		} -- 3043
	) -- 3043
	drawMistCurve( -- 3045
		uiArt, -- 3045
		"pause_mist", -- 3045
		menuX + 118, -- 3045
		headY - 8, -- 3045
		290, -- 3045
		72, -- 3045
		PALETTE.jadeMist, -- 3045
		0.2, -- 3045
		-1 -- 3045
	) -- 3045
	texts:put( -- 3047
		"banner", -- 3047
		"暂歇", -- 3047
		menuX + 16, -- 3047
		headY, -- 3047
		toColor(PALETTE.textBright), -- 3047
		0, -- 3047
		0.5, -- 3047
		"Left", -- 3047
		10, -- 3047
		0.98, -- 3047
		0.1 -- 3047
	) -- 3047
	texts:put( -- 3048
		"xs", -- 3048
		"月夜暂驻 · 卷页留痕", -- 3048
		menuX + 18, -- 3048
		headY - 36, -- 3048
		toColor(PALETTE.textDim), -- 3048
		0, -- 3048
		0.5, -- 3048
		"Left", -- 3048
		2, -- 3048
		0.8, -- 3048
		0.08 -- 3048
	) -- 3048
	drawHairline( -- 3049
		uiInkDraw, -- 3049
		uiArt, -- 3049
		"pause_div", -- 3049
		menuX + 124, -- 3049
		headY - 56, -- 3049
		240, -- 3049
		PALETTE.silkDim, -- 3049
		0.58, -- 3049
		true, -- 3049
		2 -- 3049
	) -- 3049
	local touchPause = frame.mode == "touch" -- 3051
	local rowStep = veryCompact and (touchPause and 39 or 37) or (compact and 42 or 46) -- 3052
	local rowH = veryCompact and (touchPause and 36 or 32) or (compact and (touchPause and 40 or 36) or 38) -- 3053
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 3054
	local boxes = {} -- 3055
	local i = 0 -- 3056
	do -- 3056
		i = 0 -- 3057
		while i < #pauseItems do -- 3057
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH) -- 3058
			i = i + 1 -- 3057
		end -- 3057
	end -- 3057
	local prevPauseSel = self.pauseSelected -- 3060
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 3061
	if self.pauseSelected ~= prevPauseSel then -- 3061
		self:emitSound("hover") -- 3063
	end -- 3063
	do -- 3063
		i = 0 -- 3066
		while i < #pauseItems do -- 3066
			local iy = boxes[i + 1].y -- 3067
			local active = self.pauseSelected == i -- 3068
			local cy = iy + rowH * 0.5 -- 3069
			local shiftX = active and 10 or 0 -- 3070
			local item = pauseItems[i + 1] -- 3071
			local label = item.zh -- 3072
			if item.id == "retry" and isTutorialStage then -- 3072
				label = "重练当前小节" -- 3074
			elseif item.id == "chapters" and isTutorialStage then -- 3074
				label = "跳过当前小节" -- 3076
			elseif item.id == "retry" and isMaleRoguelike then -- 3076
				label = "重开本轮护送" -- 3078
			elseif item.id == "assist" then -- 3078
				label = assistHintsEnabled and "游戏辅助：开" or "游戏辅助：关" -- 3080
			elseif item.id == "fullscreen" then -- 3080
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 3082
			elseif item.id == "settings" then -- 3082
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 3084
			end -- 3084
			if active then -- 3084
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 3088
				drawSilkRibbon( -- 3089
					uiDraw, -- 3089
					uiArt, -- 3089
					"pause_rib_" .. tostring(i), -- 3089
					menuX + 116, -- 3089
					cy, -- 3089
					282, -- 3089
					rowH, -- 3089
					PALETTE.rougeSoft, -- 3089
					0.54 * breathe, -- 3089
					0 -- 3089
				) -- 3089
				drawHairline( -- 3090
					uiInkDraw, -- 3090
					uiArt, -- 3090
					"pause_line_" .. tostring(i), -- 3090
					menuX + 106, -- 3090
					iy + 3, -- 3090
					210, -- 3090
					PALETTE.silkLine, -- 3090
					0.42 * breathe, -- 3090
					false, -- 3090
					2 -- 3090
				) -- 3090
				drawBlossomDot( -- 3091
					uiInkDraw, -- 3091
					uiArt, -- 3091
					"pause_dot_" .. tostring(i), -- 3091
					menuX + 12, -- 3091
					cy, -- 3091
					15, -- 3091
					PALETTE.rouge, -- 3091
					0.96, -- 3091
					4 -- 3091
				) -- 3091
				fillRadialGlow( -- 3092
					uiGlow, -- 3092
					menuX + 12, -- 3092
					cy, -- 3092
					22, -- 3092
					16, -- 3092
					toColor(PALETTE.rouge, 26 * breathe), -- 3092
					Color(182, 58, 56, 0), -- 3092
					10 -- 3092
				) -- 3092
			else -- 3092
				drawBlossomDot( -- 3094
					uiInkDraw, -- 3094
					uiArt, -- 3094
					"pause_dot_" .. tostring(i), -- 3094
					menuX + 12, -- 3094
					cy, -- 3094
					8, -- 3094
					PALETTE.silkDim, -- 3094
					0.4, -- 3094
					3 -- 3094
				) -- 3094
			end -- 3094
			texts:put( -- 3097
				compact and "sm" or "md", -- 3098
				label, -- 3099
				menuX + 32 + shiftX, -- 3100
				cy, -- 3101
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 3102
				0, -- 3103
				0.5, -- 3104
				"Left", -- 3105
				active and 3.4 or 2.2, -- 3106
				active and 1 or 0.88, -- 3107
				0.1 -- 3108
			) -- 3108
			i = i + 1 -- 3066
		end -- 3066
	end -- 3066
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 3112
	texts:put( -- 3113
		"xs", -- 3113
		pauseFooter, -- 3113
		menuX + 12, -- 3113
		38 + frame.safe.bottom * 0.4, -- 3113
		toColor(PALETTE.textDim), -- 3113
		0, -- 3113
		0.5, -- 3113
		"Left", -- 3113
		1.2, -- 3113
		0.86, -- 3113
		0.08 -- 3113
	) -- 3113
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 3115
	if hit >= 0 or frame.keys.confirm then -- 3115
		local idx = hit >= 0 and hit or self.pauseSelected -- 3117
		local id = pauseItems[idx + 1].id -- 3118
		if id == "controls" then -- 3118
			self.tutorialBook:reset(frame.mode) -- 3120
			self.controlsTab = self.tutorialBook.modeTab -- 3121
			self.controlsTabManual = false -- 3122
			self.pauseShowControls = true -- 3123
			self:emitSound("confirm") -- 3124
			self:resetInput() -- 3125
			return {type = "none"} -- 3126
		end -- 3126
		if id == "settings" then -- 3126
			self:openPauseSettings() -- 3129
			self:emitSound("confirm") -- 3130
			return {type = "none"} -- 3131
		end -- 3131
		if id == "saves" then -- 3131
			self:openSaves(true) -- 3134
			self:emitSound("confirm") -- 3135
			return {type = "none"} -- 3136
		end -- 3136
		if id == "ledger" then -- 3136
			if onOpenLedger ~= nil then -- 3136
				onOpenLedger() -- 3140
			end -- 3140
			self.pauseShowControls = false -- 3142
			self.pauseShowSettings = false -- 3143
			self:emitSound("confirm") -- 3144
			return {type = "resume"} -- 3145
		end -- 3145
		if id == "assist" then -- 3145
			if onToggleAssist ~= nil then -- 3145
				onToggleAssist() -- 3149
			end -- 3149
			self:emitSound("toggle") -- 3151
			self:resetInput() -- 3152
			return {type = "none"} -- 3153
		end -- 3153
		if id == "fullscreen" then -- 3153
			self:emitSound("toggle") -- 3156
			self:resetInput() -- 3157
			return {type = "toggleFullscreen"} -- 3158
		end -- 3158
		self.pauseShowControls = false -- 3160
		self.pauseShowSettings = false -- 3161
		if id == "resume" then -- 3161
			self:emitSound("pauseClose") -- 3162
			return {type = "resume"} -- 3162
		end -- 3162
		if id == "retry" then -- 3162
			self:emitSound("confirm") -- 3164
			return {type = isTutorialStage and "tutorialResetStep" or "retry"} -- 3165
		end -- 3165
		if id == "chapters" then -- 3165
			self:emitSound("confirm") -- 3168
			return {type = isTutorialStage and "tutorialSkipStep" or "openChapters"} -- 3169
		end -- 3169
		if id == "quit" then -- 3169
			self:emitSound("back") -- 3171
			return {type = "quit"} -- 3171
		end -- 3171
		self:emitSound("back") -- 3172
		return {type = "toTitle"} -- 3173
	end -- 3173
	return {type = "none"} -- 3175
end -- 2955
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3182
	if frame.back or frame.rightClick then -- 3182
		self:emitSound("back") -- 3193
		return {type = "backTitle"} -- 3194
	end -- 3194
	uiDraw:drawRect( -- 3198
		Rect(0, 0, w, h), -- 3198
		Color(7, 9, 15, 214) -- 3198
	) -- 3198
	local cx = w * 0.5 -- 3199
	local reunion = self.epilogueEnding == "reunion" -- 3200
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 3201
	drawMistCurve( -- 3202
		uiArt, -- 3202
		"ep_mist", -- 3202
		cx, -- 3202
		h * 0.62, -- 3202
		620, -- 3202
		120, -- 3202
		accentCol, -- 3202
		0.2, -- 3202
		0 -- 3202
	) -- 3202
	fillRadialGlow( -- 3203
		uiGlow, -- 3203
		cx, -- 3203
		h * 0.68, -- 3203
		220, -- 3203
		140, -- 3203
		toColor(accentCol, 28), -- 3203
		Color(10, 14, 22, 0), -- 3203
		18 -- 3203
	) -- 3203
	local titleY = h * 0.72 -- 3206
	texts:put( -- 3207
		"title", -- 3207
		"向西守望", -- 3207
		cx - 18, -- 3207
		titleY, -- 3207
		toColor(PALETTE.textBright), -- 3207
		0.5, -- 3207
		0.5, -- 3207
		"Center", -- 3207
		12, -- 3207
		0.98, -- 3207
		0.12 -- 3207
	) -- 3207
	drawLoneSeal( -- 3208
		uiInkDraw, -- 3208
		uiArt, -- 3208
		texts, -- 3208
		"ep_seal", -- 3208
		cx + 148, -- 3208
		titleY - 2, -- 3208
		24, -- 3208
		46, -- 3208
		"守", -- 3208
		"望", -- 3208
		PALETTE.sealRed, -- 3208
		PALETTE.sealText, -- 3208
		0.94, -- 3208
		4 -- 3208
	) -- 3208
	drawHairline( -- 3209
		uiInkDraw, -- 3209
		uiArt, -- 3209
		"ep_div", -- 3209
		cx, -- 3209
		titleY - 46, -- 3209
		360, -- 3209
		PALETTE.silkDim, -- 3209
		0.62, -- 3209
		true, -- 3209
		2 -- 3209
	) -- 3209
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 3211
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 3212
	texts:put( -- 3215
		"md", -- 3215
		endingTitle, -- 3215
		cx, -- 3215
		titleY - 76, -- 3215
		toColor(PALETTE.amberCore), -- 3215
		0.5, -- 3215
		0.5, -- 3215
		"Center", -- 3215
		3.2, -- 3215
		0.96, -- 3215
		0.08 -- 3215
	) -- 3215
	texts:put( -- 3216
		"sm", -- 3216
		verse, -- 3216
		cx, -- 3216
		titleY - 114, -- 3216
		toColor(PALETTE.textMid), -- 3216
		0.5, -- 3216
		0.5, -- 3216
		"Center", -- 3216
		1, -- 3216
		0.92, -- 3216
		0.08 -- 3216
	) -- 3216
	if self.epilogueBothCleared then -- 3216
		drawSilkVeil( -- 3219
			uiDraw, -- 3219
			uiArt, -- 3219
			"ep_well_veil", -- 3219
			cx, -- 3219
			titleY - 152, -- 3219
			560, -- 3219
			30, -- 3219
			PALETTE.inkWarm, -- 3219
			0.68, -- 3219
			0 -- 3219
		) -- 3219
		texts:put( -- 3220
			"xs", -- 3220
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光", -- 3220
			cx, -- 3220
			titleY - 152, -- 3220
			toColor(PALETTE.cyanCore), -- 3220
			0.5, -- 3220
			0.5, -- 3220
			"Center", -- 3220
			1, -- 3220
			0.9, -- 3220
			0.08 -- 3220
		) -- 3220
	end -- 3220
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 3223
	local btnW = 286 -- 3228
	local btnH = 44 -- 3229
	local gap = 14 -- 3230
	local baseY = math.max(150, h * 0.34) -- 3231
	local boxes = {} -- 3232
	local i = 0 -- 3233
	do -- 3233
		i = 0 -- 3234
		while i < #items do -- 3234
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 3235
			i = i + 1 -- 3234
		end -- 3234
	end -- 3234
	local prevEpSel = self.epilogueSelected -- 3237
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 3238
	if self.epilogueSelected ~= prevEpSel then -- 3238
		self:emitSound("hover") -- 3240
	end -- 3240
	do -- 3240
		i = 0 -- 3243
		while i < #items do -- 3243
			local box = boxes[i + 1] -- 3244
			local active = self.epilogueSelected == i -- 3245
			local cy = box.y + box.height * 0.5 -- 3246
			if active then -- 3246
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 3248
				drawSilkRibbon( -- 3249
					uiDraw, -- 3249
					uiArt, -- 3249
					"ep_rib_" .. tostring(i), -- 3249
					cx, -- 3249
					cy, -- 3249
					btnW + 24, -- 3249
					btnH, -- 3249
					PALETTE.rougeSoft, -- 3249
					0.62 * breathe, -- 3249
					0 -- 3249
				) -- 3249
				drawHairline( -- 3250
					uiInkDraw, -- 3250
					uiArt, -- 3250
					"ep_line_" .. tostring(i), -- 3250
					cx, -- 3250
					box.y + 3, -- 3250
					btnW - 44, -- 3250
					PALETTE.silkLine, -- 3250
					0.48 * breathe, -- 3250
					false, -- 3250
					2 -- 3250
				) -- 3250
				drawBlossomDot( -- 3251
					uiInkDraw, -- 3251
					uiArt, -- 3251
					"ep_dot_" .. tostring(i), -- 3251
					box.x + 22, -- 3251
					cy, -- 3251
					13, -- 3251
					PALETTE.rouge, -- 3251
					0.96, -- 3251
					4 -- 3251
				) -- 3251
			else -- 3251
				drawSilkVeil( -- 3253
					uiDraw, -- 3253
					uiArt, -- 3253
					"ep_idle_" .. tostring(i), -- 3253
					cx, -- 3253
					cy, -- 3253
					btnW, -- 3253
					btnH - 2, -- 3253
					PALETTE.inkWash, -- 3253
					0.58, -- 3253
					0 -- 3253
				) -- 3253
				drawBlossomDot( -- 3254
					uiInkDraw, -- 3254
					uiArt, -- 3254
					"ep_dot_" .. tostring(i), -- 3254
					box.x + 22, -- 3254
					cy, -- 3254
					8, -- 3254
					PALETTE.silkDim, -- 3254
					0.42, -- 3254
					3 -- 3254
				) -- 3254
			end -- 3254
			texts:put( -- 3256
				"sm", -- 3257
				items[i + 1].zh, -- 3258
				cx + 6, -- 3259
				cy, -- 3260
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 3261
				0.5, -- 3262
				0.5, -- 3263
				"Center", -- 3264
				active and 2.6 or 1.6, -- 3265
				active and 1 or 0.88, -- 3266
				0.08 -- 3267
			) -- 3267
			i = i + 1 -- 3243
		end -- 3243
	end -- 3243
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 3271
	texts:put( -- 3272
		"xs", -- 3272
		footer, -- 3272
		cx, -- 3272
		38 + frame.safe.bottom * 0.4, -- 3272
		toColor(PALETTE.textDim), -- 3272
		0.5, -- 3272
		0.5, -- 3272
		"Center", -- 3272
		1.2, -- 3272
		0.84, -- 3272
		0.08 -- 3272
	) -- 3272
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 3274
	if hit >= 0 or frame.keys.confirm then -- 3274
		local idx = hit >= 0 and hit or self.epilogueSelected -- 3276
		local id = items[idx + 1].id -- 3277
		if id == "history" then -- 3277
			self:emitSound("confirm") -- 3278
			return {type = "openHistory"} -- 3278
		end -- 3278
		if id == "replay" then -- 3278
			self:emitSound("start") -- 3279
			return {type = "replayStory"} -- 3279
		end -- 3279
		self:emitSound("back") -- 3280
		return {type = "backTitle"} -- 3281
	end -- 3281
	return {type = "none"} -- 3283
end -- 3182
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3290
	if frame.back or frame.rightClick then -- 3290
		self:emitSound("back") -- 3301
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3302
	end -- 3302
	local total = #HISTORY_CARDS -- 3305
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 or frame.swipeRight then -- 3305
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 3307
		self:emitSound("toggle") -- 3308
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 or frame.swipeLeft then -- 3308
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 3310
		self:emitSound("toggle") -- 3311
	end -- 3311
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 3313
	uiDraw:drawRect( -- 3315
		Rect(0, 0, w, h), -- 3315
		Color(7, 9, 15, 206) -- 3315
	) -- 3315
	local cx = w * 0.5 -- 3316
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 3317
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 3318
	local px = cx - pageW * 0.5 -- 3319
	local py = (h - pageH) * 0.5 + 14 -- 3320
	local midY = py + pageH * 0.5 -- 3321
	uiArt:tryPlace( -- 3323
		"ink_frame_mask", -- 3323
		"hist_shadow", -- 3323
		cx, -- 3323
		midY - 6, -- 3323
		pageW + 52, -- 3323
		pageH + 46, -- 3323
		{ -- 3323
			color = toColor(PALETTE.voidDark), -- 3324
			opacity = 0.84, -- 3324
			layer = -1 -- 3324
		} -- 3324
	) -- 3324
	if not uiArt:tryPlace( -- 3324
		"ink_song_paper", -- 3326
		"hist_paper", -- 3326
		cx, -- 3326
		midY, -- 3326
		pageW, -- 3326
		pageH, -- 3326
		{opacity = 0.98, layer = 1} -- 3326
	) then -- 3326
		uiDraw:drawRect( -- 3327
			Rect(px, py, pageW, pageH), -- 3327
			toColor(PALETTE.xuanPaper, 248), -- 3327
			1, -- 3327
			toColor(PALETTE.silkDim, 180) -- 3327
		) -- 3327
	end -- 3327
	fillRadialGlow( -- 3329
		uiGlow, -- 3329
		cx, -- 3329
		midY + 40, -- 3329
		260, -- 3329
		140, -- 3329
		Color(236, 224, 202, 16), -- 3329
		Color(236, 224, 202, 0), -- 3329
		14 -- 3329
	) -- 3329
	local inX = px + 42 -- 3332
	local inY = py + 32 -- 3333
	local inW = pageW - 84 -- 3334
	local inH = pageH - 64 -- 3335
	local redSilk = toColor(PALETTE.rouge, 118) -- 3336
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 3337
	uiInkDraw:drawRect( -- 3338
		Rect(inX, inY, inW, inH), -- 3338
		Color(0, 0, 0, 0), -- 3338
		0.95, -- 3338
		redSilk -- 3338
	) -- 3338
	uiInkDraw:drawRect( -- 3339
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 3339
		Color(0, 0, 0, 0), -- 3339
		0.55, -- 3339
		redSilkFaint -- 3339
	) -- 3339
	local headY = inY + inH - 30 -- 3342
	texts:put( -- 3343
		"md", -- 3343
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 3343
		inX + 20, -- 3343
		headY, -- 3343
		toColor(PALETTE.xuanInk), -- 3343
		0, -- 3343
		0.5, -- 3343
		"Left", -- 3343
		2, -- 3343
		0.96, -- 3343
		0 -- 3343
	) -- 3343
	texts:put( -- 3344
		"xs", -- 3344
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 3344
		inX + inW - 20, -- 3344
		headY, -- 3344
		toColor(PALETTE.rouge), -- 3344
		1, -- 3344
		0.5, -- 3344
		"Right", -- 3344
		1.8, -- 3344
		0.88, -- 3344
		0 -- 3344
	) -- 3344
	uiInkDraw:drawSegment( -- 3345
		Vec2(inX + 14, headY - 22), -- 3345
		Vec2(inX + inW - 14, headY - 22), -- 3345
		0.85, -- 3345
		redSilk -- 3345
	) -- 3345
	texts:put( -- 3348
		"xs", -- 3348
		card.subtitle, -- 3348
		inX + 20, -- 3348
		headY - 42, -- 3348
		toColor(PALETTE.xuanInkSub), -- 3348
		0, -- 3348
		0.5, -- 3348
		"Left", -- 3348
		1.4, -- 3348
		0.86, -- 3348
		0 -- 3348
	) -- 3348
	local function wrapZh(src, maxUnits) -- 3351
		local out = {} -- 3352
		local buf = "" -- 3353
		local units = 0 -- 3354
		local ci = 0 -- 3355
		while ci < #src do -- 3355
			local b = __TS__StringCharCodeAt(src, ci) -- 3357
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 3358
			local ch = __TS__StringSlice(src, ci, ci + step) -- 3359
			local u = b < 128 and 0.56 or 1.02 -- 3360
			if units + u > maxUnits and buf ~= "" then -- 3360
				out[#out + 1] = buf -- 3362
				buf = ch -- 3363
				units = u -- 3364
			else -- 3364
				buf = buf .. ch -- 3366
				units = units + u -- 3367
			end -- 3367
			ci = ci + step -- 3369
		end -- 3369
		if buf ~= "" then -- 3369
			out[#out + 1] = buf -- 3372
		end -- 3372
		return out -- 3374
	end -- 3351
	local charsPerLine = math.max( -- 3377
		24, -- 3377
		math.floor((inW - 44) / 20) -- 3377
	) -- 3377
	local cursorY = headY - 76 -- 3378
	local pi = 0 -- 3379
	do -- 3379
		pi = 0 -- 3380
		while pi < #card.paragraphs do -- 3380
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 3381
			local li = 0 -- 3382
			do -- 3382
				li = 0 -- 3383
				while li < #lines do -- 3383
					texts:put( -- 3384
						"sm", -- 3384
						lines[li + 1], -- 3384
						inX + 22, -- 3384
						cursorY, -- 3384
						toColor(PALETTE.xuanInk), -- 3384
						0, -- 3384
						0.5, -- 3384
						"Left", -- 3384
						0.6, -- 3384
						0.94, -- 3384
						0 -- 3384
					) -- 3384
					cursorY = cursorY - 30 -- 3385
					li = li + 1 -- 3383
				end -- 3383
			end -- 3383
			cursorY = cursorY - 12 -- 3387
			pi = pi + 1 -- 3380
		end -- 3380
	end -- 3380
	local footY = inY + 26 -- 3391
	uiInkDraw:drawSegment( -- 3392
		Vec2(inX + 14, footY + 20), -- 3392
		Vec2(inX + inW - 14, footY + 20), -- 3392
		0.6, -- 3392
		redSilkFaint -- 3392
	) -- 3392
	texts:put( -- 3393
		"xs", -- 3393
		card.footnote, -- 3393
		inX + 20, -- 3393
		footY, -- 3393
		toColor(PALETTE.xuanInkSub), -- 3393
		0, -- 3393
		0.5, -- 3393
		"Left", -- 3393
		0.4, -- 3393
		0.84, -- 3393
		0 -- 3393
	) -- 3393
	local touchNav = frame.mode == "touch" -- 3396
	local navH = touchNav and 44 or 34 -- 3397
	local navW = touchNav and 152 or 132 -- 3398
	local navY = math.max(24, py - (navH + 12)) -- 3399
	local prevBox = Rect(cx - navW - 158, navY, navW, navH) -- 3400
	local nextBox = Rect(cx + 158, navY, navW, navH) -- 3401
	local backBox = Rect(cx - 94, navY, 188, navH) -- 3402
	local function drawNavBtn(box, tag, label) -- 3404
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 3405
		drawSilkVeil( -- 3406
			uiDraw, -- 3406
			uiArt, -- 3406
			"hist_btn_" .. tag, -- 3406
			box.x + box.width * 0.5, -- 3406
			box.y + box.height * 0.5, -- 3406
			box.width, -- 3406
			box.height, -- 3406
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 3406
			hover and 0.86 or 0.72, -- 3406
			2 -- 3406
		) -- 3406
		texts:put( -- 3407
			"xs", -- 3407
			label, -- 3407
			box.x + box.width * 0.5, -- 3407
			box.y + box.height * 0.5, -- 3407
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 3407
			0.5, -- 3407
			0.5, -- 3407
			"Center", -- 3407
			1.4, -- 3407
			0.94, -- 3407
			0.08 -- 3407
		) -- 3407
		return hover and frame.click -- 3408
	end -- 3404
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 3404
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 3412
		self:emitSound("toggle") -- 3413
	end -- 3413
	if drawNavBtn(nextBox, "next", "下一篇") then -- 3413
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 3416
		self:emitSound("toggle") -- 3417
	end -- 3417
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 3417
		self:emitSound("back") -- 3420
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3421
	end -- 3421
	if frame.keys.confirm then -- 3421
		if self.historyCardIndex + 1 < total then -- 3421
			self.historyCardIndex = self.historyCardIndex + 1 -- 3426
			self:emitSound("toggle") -- 3427
		else -- 3427
			self:emitSound("back") -- 3429
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3430
		end -- 3430
	end -- 3430
	return {type = "none"} -- 3433
end -- 3290
return ____exports -- 3290