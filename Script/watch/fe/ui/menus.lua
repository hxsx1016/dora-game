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
local CHAPTER_BLUEPRINTS = { -- 152
	{ -- 154
		key = "city_night", -- 155
		zoneIdx = 0, -- 155
		track = "common", -- 155
		col = 0, -- 155
		visualMode = "3d", -- 155
		actCodeOverride = "序章", -- 156
		titleOverride = "序章 · 周宅夜起", -- 157
		shortNameOverride = "周宅夜起", -- 158
		lineTagOverride = "共通", -- 159
		volumeTagOverride = "共通篇 · 孤城夜行", -- 159
		whisperOverride = "周戍交付宁村所铜腰牌与红布包，推门步入火光映照的青石院。", -- 160
		ruleHint = "无缝 3D 起点：从屋内交托一镜走穿西市、官仓直抵北城门，血量全程继承。" -- 161
	}, -- 161
	{ -- 163
		key = "city_night", -- 164
		zoneIdx = 1, -- 164
		track = "common", -- 164
		col = 2, -- 164
		visualMode = "3d", -- 164
		actCodeOverride = "城中·一", -- 165
		titleOverride = "城中 · 西市街市", -- 166
		shortNameOverride = "西市街市", -- 167
		lineTagOverride = "共通", -- 168
		volumeTagOverride = "共通篇 · 孤城夜行", -- 168
		whisperOverride = "酒旗与干货布招在夜雨里翻飞，兄妹借摊架穿出西市。", -- 169
		ruleHint = "无缝 3D 中段：利用火药桶与全向翻滚清开商铺街流寇，直通牌楼过道与官仓。" -- 170
	}, -- 170
	{ -- 172
		key = "city_night", -- 173
		zoneIdx = 2, -- 173
		track = "common", -- 173
		col = 4, -- 173
		visualMode = "3d", -- 173
		actCodeOverride = "城中·二", -- 174
		titleOverride = "城中 · 牌楼官仓", -- 175
		shortNameOverride = "牌楼官仓", -- 176
		lineTagOverride = "共通", -- 177
		volumeTagOverride = "共通篇 · 孤城夜行", -- 177
		whisperOverride = "断门闩、推红布粮车护住小满，穿过官仓直抵北城门下。", -- 178
		ruleHint = "无缝 3D 后段：推车破门后步入北城门广场，守住 4 血以上可进双人线。" -- 179
	}, -- 179
	{ -- 181
		key = "city_night", -- 182
		zoneIdx = 3, -- 182
		track = "common", -- 182
		col = 6, -- 182
		visualMode = "3d", -- 182
		isHub = true, -- 182
		actCodeOverride = "分叉枢纽", -- 183
		titleOverride = "城门 · 三十五秒", -- 184
		shortNameOverride = "北城门", -- 185
		lineTagOverride = "分叉枢纽", -- 186
		volumeTagOverride = "共通终章 · 血量分叉枢纽", -- 186
		whisperOverride = "摇起绞盘、死守三十五秒；城门升起之时，生死去路由此分岔。", -- 187
		ruleHint = "分叉判定：守满 35 秒结束时血量 ≥80%(≥4/5)入双人线，<80%(≤3/5)入小满独行线。" -- 188
	}, -- 188
	{ -- 191
		key = "north_road", -- 192
		zoneIdx = 0, -- 192
		track = "soldier", -- 192
		col = 0, -- 192
		visualMode = "3d", -- 192
		actCodeOverride = "双人·一", -- 193
		titleOverride = "北道 · 城外入山", -- 194
		shortNameOverride = "城外北道", -- 195
		lineTagOverride = "双人线", -- 196
		volumeTagOverride = "双人同行线 · 北山长道", -- 196
		whisperOverride = "回身牵起小满的手出北门，踏上山阶即背起她边护边退。", -- 197
		ruleHint = "分支条件：城门 ≥80%(≥4 血)牵手出城，一镜走穿城外山阶、风灯棚与破晓绝壁。" -- 198
	}, -- 198
	{ -- 200
		key = "north_road", -- 201
		zoneIdx = 1, -- 201
		track = "soldier", -- 201
		col = 2, -- 201
		visualMode = "3d", -- 201
		actCodeOverride = "双人·二", -- 202
		titleOverride = "北道 · 山腰风灯棚", -- 203
		shortNameOverride = "山腰风灯棚", -- 204
		lineTagOverride = "双人线", -- 205
		volumeTagOverride = "双人同行线 · 北山长道", -- 205
		whisperOverride = "暂歇风灯棚下，与小满言明去处并在工台改制护身火铳。", -- 206
		ruleHint = "分支条件：山腰歇脚互动对话后可在工台改制长铳，章节直达已预置材料。" -- 207
	}, -- 207
	{ -- 209
		key = "north_road", -- 210
		zoneIdx = 2, -- 210
		track = "soldier", -- 210
		col = 4, -- 210
		visualMode = "3d", -- 210
		actCodeOverride = "双人·三", -- 211
		titleOverride = "北道 · 破晓绝壁", -- 212
		shortNameOverride = "破晓绝壁", -- 213
		lineTagOverride = "双人线", -- 214
		volumeTagOverride = "双人同行线 · 北山长道", -- 214
		whisperOverride = "东天渐白、北塔西窗灯火近在眼前，闯过最后一程山道。", -- 215
		ruleHint = "分支条件：城门 ≥80% 开启，闯过破晓绝壁即可抵达「北塔·团圆」。" -- 216
	}, -- 216
	{ -- 218
		key = "tower", -- 219
		track = "soldier", -- 219
		col = 6, -- 219
		visualMode = "3d", -- 219
		route = "soldier", -- 219
		isEnding = true, -- 219
		titleOverride = "终章 · 北塔团圆", -- 220
		shortNameOverride = "北塔·团圆", -- 221
		lineTagOverride = "双人终章", -- 222
		volumeTagOverride = "双人同行线 · 终章", -- 223
		whisperOverride = "兄妹并肩跨过塔门，两行姓名同落登记簿。", -- 224
		ruleHint = "双人线结局（3D 一镜到底）：正式局由此线抵达北塔，即记入「团圆」通关档案。" -- 225
	}, -- 225
	{ -- 228
		key = "outside", -- 229
		track = "child", -- 229
		col = 0, -- 229
		visualMode = "3d", -- 229
		lineTagOverride = "小满线", -- 230
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 230
		ruleHint = "分支条件：城门守点结束血量 <80%(≤3/5)，独身背红布包出城北行。" -- 231
	}, -- 231
	{ -- 233
		key = "village", -- 234
		track = "child", -- 234
		col = 2, -- 234
		visualMode = "3d", -- 234
		lineTagOverride = "小满线", -- 235
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 235
		ruleHint = "分支条件：城门受伤(<80%)进入小满独行线，掷瓶引响潜过夜村。" -- 236
	}, -- 236
	{ -- 238
		key = "forest", -- 239
		track = "child", -- 239
		col = 4, -- 239
		visualMode = "3d", -- 239
		lineTagOverride = "小满线", -- 240
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 240
		ruleHint = "分支条件：城门受伤(<80%)进入小满独行线，伏草听风避犬前行。" -- 241
	}, -- 241
	{ -- 243
		key = "tower", -- 244
		track = "child", -- 244
		col = 6, -- 244
		visualMode = "3d", -- 244
		route = "child", -- 244
		isEnding = true, -- 244
		titleOverride = "终章 · 北塔留灯", -- 245
		shortNameOverride = "北塔·留灯", -- 246
		lineTagOverride = "小满终章", -- 247
		volumeTagOverride = "小满独行线 · 终章", -- 248
		whisperOverride = "孤身叩响北塔门，西窗留一盏向西的灯。", -- 249
		ruleHint = "小满线结局（3D 一镜到底）：正式局由此线抵达北塔，即记入「留灯」通关档案。" -- 250
	}, -- 250
	{ -- 253
		key = "museum", -- 254
		track = "extra", -- 254
		col = 7, -- 254
		visualMode = "3d", -- 254
		isMuseum = true, -- 254
		titleOverride = "番外 · 博物馆西厅", -- 255
		shortNameOverride = "博物馆", -- 256
		lineTagOverride = "双通关番外", -- 257
		volumeTagOverride = "双结局汇流 · 番外", -- 258
		whisperOverride = "玻璃柜静立晨光之中，那枚宁村所铜腰牌仍在等待回响。" -- 259
	} -- 259
} -- 259
local CHAPTERS = (function() -- 263
	local out = {} -- 264
	local i = 0 -- 265
	do -- 265
		i = 0 -- 266
		while i < #CHAPTER_BLUEPRINTS do -- 266
			local bp = CHAPTER_BLUEPRINTS[i + 1] -- 267
			local idx = roomIndexByKey(bp.key) -- 268
			if idx >= 0 and ROOMS[idx + 1] ~= nil then -- 268
				out[#out + 1] = { -- 270
					room = ROOMS[idx + 1], -- 271
					roomIndex = idx, -- 272
					zoneIdx = bp.zoneIdx, -- 273
					track = bp.track, -- 274
					col = bp.col, -- 275
					route = bp.route, -- 276
					visualMode = bp.visualMode, -- 277
					isHub = bp.isHub, -- 278
					isEnding = bp.isEnding, -- 279
					isMuseum = bp.isMuseum, -- 280
					actCodeOverride = bp.actCodeOverride, -- 281
					titleOverride = bp.titleOverride, -- 282
					shortNameOverride = bp.shortNameOverride, -- 283
					lineTagOverride = bp.lineTagOverride, -- 284
					volumeTagOverride = bp.volumeTagOverride, -- 285
					whisperOverride = bp.whisperOverride, -- 286
					ruleHint = bp.ruleHint -- 287
				} -- 287
			end -- 287
			i = i + 1 -- 266
		end -- 266
	end -- 266
	return out -- 291
end)() -- 263
local COMMON_START = 0 -- 294
local GATE_CHAPTER_IDX = __TS__ArrayFindIndex( -- 295
	CHAPTERS, -- 295
	function(____, c) return c.isHub == true end -- 295
) -- 295
local SOLDIER_START = __TS__ArrayFindIndex( -- 296
	CHAPTERS, -- 296
	function(____, c) return c.track == "soldier" end -- 296
) -- 296
local SOLDIER_END_IDX = __TS__ArrayFindIndex( -- 297
	CHAPTERS, -- 297
	function(____, c) return c.track == "soldier" and c.isEnding == true end -- 297
) -- 297
local CHILD_START = __TS__ArrayFindIndex( -- 298
	CHAPTERS, -- 298
	function(____, c) return c.track == "child" end -- 298
) -- 298
local CHILD_END_IDX = __TS__ArrayFindIndex( -- 299
	CHAPTERS, -- 299
	function(____, c) return c.track == "child" and c.isEnding == true end -- 299
) -- 299
local MUSEUM_CHAPTER_IDX = __TS__ArrayFindIndex( -- 300
	CHAPTERS, -- 300
	function(____, c) return c.isMuseum == true end -- 300
) -- 300
local PAUSE_ITEMS = { -- 303
	{id = "resume", zh = "继续游戏"}, -- 304
	{id = "retry", zh = "重试检查点"}, -- 305
	{id = "controls", zh = "新手教程"}, -- 306
	{id = "assist", zh = "游戏辅助：开"}, -- 307
	{id = "fullscreen", zh = "显示：窗口"}, -- 308
	{id = "chapters", zh = "选择章节"}, -- 309
	{id = "title", zh = "返回标题"}, -- 310
	{id = "quit", zh = "退出游戏"}, -- 311
	{id = "settings", zh = "操控设置"}, -- 312
	{id = "ledger", zh = "行军札记"}, -- 313
	{id = "saves", zh = "存取档案"} -- 314
} -- 314
local VERTICAL_TITLE = {"向", "西", "守", "望"} -- 317
local EPIGRAPH_RIGHT = { -- 318
	"城", -- 318
	"破", -- 318
	"那", -- 318
	"天", -- 318
	"", -- 318
	"他", -- 318
	"留", -- 318
	"下", -- 318
	"断", -- 318
	"后" -- 318
} -- 318
local EPIGRAPH_LEFT = { -- 319
	"她", -- 319
	"独", -- 319
	"自", -- 319
	"走", -- 319
	"向", -- 319
	"北", -- 319
	"塔" -- 319
} -- 319
local function hitIndex(boxes, pointer, inside) -- 349
	if not inside then -- 349
		return -1 -- 351
	end -- 351
	return __TS__ArrayFindIndex( -- 353
		boxes, -- 353
		function(____, box) return box:containsPoint(pointer) end -- 353
	) -- 353
end -- 349
local function computeChapterLayout(w, h, safe) -- 384
	local extraH = math.max(0, h - 720) -- 385
	local marginX = math.max( -- 386
		80, -- 386
		48 + math.max(safe.left, safe.right) -- 386
	) -- 386
	local usableW = math.max(640, w - marginX * 2) -- 387
	local headerW = math.min( -- 388
		174, -- 388
		math.max(142, usableW * 0.16) -- 388
	) -- 388
	local extraColW = math.min( -- 389
		112, -- 389
		math.max(84, usableW * 0.1) -- 389
	) -- 389
	local headerX = marginX -- 390
	local spineX = headerX + headerW + 14 -- 391
	local trackX0 = spineX + 46 -- 392
	local trackX1 = w - marginX - extraColW - 14 -- 393
	local stepX = (trackX1 - trackX0) / 6 -- 394
	local museumX = w - marginX - extraColW * 0.36 -- 395
	local joinX = trackX1 + (museumX - trackX1) * 0.48 -- 396
	local mapShiftY = extraH * 0.26 + safe.bottom * 0.35 -- 398
	local row2Y = 132 + mapShiftY -- 399
	local row1Y = 216 + mapShiftY -- 400
	local row0Y = 302 + mapShiftY -- 401
	local conduitY = 260 + mapShiftY -- 402
	local museumY = (row1Y + row2Y) * 0.5 -- 403
	local veilY = row2Y - 46 -- 404
	local veilH = row0Y + 46 - veilY -- 405
	local winX = marginX -- 407
	local winY = math.max(veilY + veilH + 16, 362 + extraH * 0.45) -- 408
	local topHeadY = h - 54 - safe.top * 0.35 -- 409
	local maxWinH = math.max(196, topHeadY - 42 - winY) -- 410
	local winH = math.min(248, maxWinH) -- 411
	local winW = math.min( -- 412
		462, -- 412
		math.max(336, usableW * 0.415) -- 412
	) -- 412
	local stations = {} -- 414
	local i = 0 -- 415
	do -- 415
		i = 0 -- 416
		while i < #CHAPTERS do -- 416
			local entry = CHAPTERS[i + 1] -- 417
			local sx = trackX0 -- 418
			local sy = row0Y -- 419
			local hitW = math.min(118, stepX * 0.9) -- 420
			local hitH = 62 -- 421
			if entry.track == "common" then -- 421
				sx = trackX0 + entry.col * stepX -- 423
				sy = row0Y -- 424
				hitW = math.min(148, stepX * 1.35) -- 425
			elseif entry.track == "soldier" then -- 425
				sx = trackX0 + entry.col * stepX -- 427
				sy = row1Y -- 428
				hitW = math.min(148, stepX * 1.35) -- 429
			elseif entry.track == "child" then -- 429
				sx = trackX0 + entry.col * stepX -- 431
				sy = row2Y -- 432
				hitW = math.min(148, stepX * 1.35) -- 433
			else -- 433
				sx = museumX -- 435
				sy = museumY -- 436
				hitW = math.max(76, extraColW * 0.86) -- 437
				hitH = 74 -- 438
			end -- 438
			if entry.track ~= "extra" and entry.col == 6 then -- 438
				hitW = math.min( -- 441
					hitW, -- 441
					math.max(36, (joinX - 3 - sx) * 2) -- 441
				) -- 441
			elseif entry.track == "extra" then -- 441
				hitW = math.min( -- 443
					hitW, -- 443
					math.max(36, (sx - (joinX + 3)) * 2) -- 443
				) -- 443
			end -- 443
			stations[#stations + 1] = { -- 445
				x = sx, -- 446
				y = sy, -- 447
				box = Rect(sx - hitW * 0.5, sy - hitH * 0.5, hitW, hitH) -- 448
			} -- 448
			i = i + 1 -- 416
		end -- 416
	end -- 416
	return { -- 452
		marginX = marginX, -- 453
		headerX = headerX, -- 454
		headerW = headerW, -- 455
		spineX = spineX, -- 456
		trackX0 = trackX0, -- 457
		trackX1 = trackX1, -- 458
		stepX = stepX, -- 459
		rowY = {row0Y, row1Y, row2Y}, -- 460
		conduitY = conduitY, -- 461
		joinX = joinX, -- 462
		museumX = museumX, -- 463
		museumY = museumY, -- 464
		veilY = veilY, -- 465
		veilH = veilH, -- 466
		winX = winX, -- 467
		winY = winY, -- 468
		winW = winW, -- 469
		winH = winH, -- 470
		stations = stations -- 471
	} -- 471
end -- 384
--- 竖屏全屏画布门槛（与 platform_mobile.computeAdaptiveViewport 的 portraitUi 门槛一致）。
local function isPortraitCanvas(w, h) -- 476
	return h >= w * 1.35 -- 477
end -- 476
--- 按视觉宽度裁剪单行文本（超宽补「…」），竖屏窄画布下替代整行溢出。
local function fitVisualText(text, maxWidth, fontSize) -- 481
	if visualTextWidth(text, fontSize) <= maxWidth then -- 481
		return text -- 483
	end -- 483
	local ellipse = "…" -- 485
	local out = "" -- 486
	local i = 0 -- 487
	while i < #text do -- 487
		local b = __TS__StringCharCodeAt(text, i) -- 489
		local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 490
		local next = out .. __TS__StringSlice(text, i, i + step) -- 491
		if visualTextWidth(next .. ellipse, fontSize) > maxWidth then -- 491
			break -- 493
		end -- 493
		out = next -- 495
		i = i + step -- 496
	end -- 496
	return out .. ellipse -- 498
end -- 481
--- 竖屏底部预留：触摸 overlay（方向键/确认/返回 + 提示条）绘制在菜单之上，
-- 其纵向占用约 168dp ≈ 252 设计单位，正文与页脚一律不占用此区。
local PORTRAIT_BOTTOM_RESERVE = 268 -- 505
local function computePortraitFrame(w, h, safe) -- 517
	local marginX = math.max( -- 518
		18, -- 518
		math.min( -- 518
			44, -- 518
			10 + math.max(safe.left, safe.right) -- 518
		) -- 518
	) -- 518
	local topY = h - math.max(10, safe.top * 0.55) - 26 -- 519
	local bottomY = PORTRAIT_BOTTOM_RESERVE + math.max(0, safe.bottom * 0.4) -- 520
	return { -- 521
		marginX = marginX, -- 522
		centerX = w * 0.5, -- 523
		contentW = w - marginX * 2, -- 524
		topY = topY, -- 525
		bottomY = bottomY -- 526
	} -- 526
end -- 517
local function computeChapterPortraitLayout(w, h, safe) -- 553
	local fr = computePortraitFrame(w, h, safe) -- 554
	local m = fr.marginX -- 555
	local headerY = fr.topY -- 556
	local winMaxW = w - m * 2 -- 557
	local winTop = headerY - 34 -- 558
	local winHMax = math.floor(winMaxW * 9 / 16 + 0.5) -- 559
	local actionH = math.max( -- 560
		96, -- 560
		math.min( -- 560
			128, -- 560
			math.floor(h * 0.1 + 0.5) -- 560
		) -- 560
	) -- 560
	local listBottomFixed = fr.bottomY + actionH + 6 -- 561
	local winH = winHMax -- 563
	local listTop = 0 -- 564
	local space = 0 -- 565
	local rowH = 0 -- 566
	local guard = 0 -- 567
	while guard < 14 do -- 567
		local winY = winTop - winH -- 569
		local infoTitleY = winY - 26 -- 570
		local infoVolY = infoTitleY - 26 -- 571
		local infoWhisperY = infoVolY - 24 -- 572
		local infoRuleY = infoWhisperY - 24 -- 573
		listTop = infoRuleY - 42 -- 574
		space = math.max(60, listTop - listBottomFixed) -- 575
		rowH = math.floor(space / 9) -- 576
		if rowH >= 40 or winH <= 150 then -- 576
			break -- 578
		end -- 578
		winH = math.max(150, winH - 16) -- 580
		guard = guard + 1 -- 581
	end -- 581
	local winW = math.min( -- 583
		winMaxW, -- 583
		math.floor(winH * 16 / 9 + 0.5) -- 583
	) -- 583
	local winX = m + math.floor((winMaxW - winW) * 0.5 + 0.5) -- 584
	local winY = winTop - winH -- 585
	local infoTitleY = winY - 26 -- 586
	local infoVolY = infoTitleY - 26 -- 587
	local infoWhisperY = infoVolY - 24 -- 588
	local infoRuleY = infoWhisperY - 24 -- 589
	rowH = math.max( -- 590
		20, -- 590
		math.min(58, rowH) -- 590
	) -- 590
	local rowsSlack = math.max(0, space - rowH * 9) -- 591
	local top = listTop - math.floor(rowsSlack * 0.5) -- 592
	local rows = { -- 593
		top - rowH * 0.5, -- 594
		top - rowH * 1.5, -- 595
		top - rowH * 2.5, -- 596
		top - rowH * 3.5, -- 597
		top - rowH * 4.5, -- 598
		top - rowH * 5.5, -- 599
		top - rowH * 6.5, -- 600
		top - rowH * 7.5, -- 601
		top - rowH * 8.5 -- 602
	} -- 602
	local halfW = winMaxW * 0.5 -- 604
	local stations = {} -- 605
	local i = 0 -- 606
	do -- 606
		i = 0 -- 607
		while i < #CHAPTERS do -- 607
			local entry = CHAPTERS[i + 1] -- 608
			local rowIdx = 0 -- 609
			local boxX = m -- 610
			local boxW = winMaxW -- 611
			if entry.track == "soldier" then -- 611
				rowIdx = 4 + math.min( -- 613
					3, -- 613
					math.floor(entry.col / 2) -- 613
				) -- 613
				boxX = m -- 614
				boxW = halfW -- 615
			elseif entry.track == "child" then -- 615
				rowIdx = 4 + math.min( -- 617
					3, -- 617
					math.floor(entry.col / 2) -- 617
				) -- 617
				boxX = m + halfW -- 618
				boxW = halfW -- 619
			elseif entry.track == "extra" then -- 619
				rowIdx = 8 -- 621
			else -- 621
				rowIdx = math.min( -- 623
					3, -- 623
					math.floor(entry.col / 2) -- 623
				) -- 623
			end -- 623
			local cy = rows[rowIdx + 1] -- 625
			stations[#stations + 1] = { -- 626
				x = boxX + 26, -- 627
				y = cy, -- 628
				box = Rect(boxX, cy - rowH * 0.5, boxW, rowH) -- 629
			} -- 629
			i = i + 1 -- 607
		end -- 607
	end -- 607
	return { -- 632
		marginX = m, -- 633
		headerY = headerY, -- 634
		winX = winX, -- 635
		winY = winY, -- 636
		winW = winW, -- 637
		winH = winH, -- 638
		infoTitleY = infoTitleY, -- 639
		infoVolY = infoVolY, -- 640
		infoWhisperY = infoWhisperY, -- 641
		infoRuleY = infoRuleY, -- 642
		listTop = top, -- 643
		listBottom = listBottomFixed, -- 644
		rowH = rowH, -- 645
		rowY = rows, -- 646
		halfW = halfW, -- 647
		actionY = fr.bottomY + 6, -- 648
		actionH = actionH, -- 649
		stations = stations -- 650
	} -- 650
end -- 553
local function drawDiamond(draw, cx, cy, r, fill, borderW, borderCol) -- 654
	if borderW == nil then -- 654
		borderW = 0 -- 660
	end -- 660
	local pts = { -- 663
		Vec2(cx, cy + r), -- 664
		Vec2(cx + r, cy), -- 665
		Vec2(cx, cy - r), -- 666
		Vec2(cx - r, cy) -- 667
	} -- 667
	if borderW > 0 and borderCol ~= nil then -- 667
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 670
	else -- 670
		draw:drawPolygon(pts, fill) -- 672
	end -- 672
end -- 654
local function drawDashedSegment(draw, x0, y0, x1, y1, width, color, dash, gap) -- 676
	if dash == nil then -- 676
		dash = 6 -- 684
	end -- 684
	if gap == nil then -- 684
		gap = 5 -- 685
	end -- 685
	local dx = x1 - x0 -- 687
	local dy = y1 - y0 -- 688
	local len = math.sqrt(dx * dx + dy * dy) -- 689
	if len < 1 then -- 689
		return -- 691
	end -- 691
	local ux = dx / len -- 693
	local uy = dy / len -- 694
	local d = 0 -- 695
	while d < len do -- 695
		local ____end = math.min(len, d + dash) -- 697
		draw:drawSegment( -- 698
			Vec2(x0 + ux * d, y0 + uy * d), -- 699
			Vec2(x0 + ux * ____end, y0 + uy * ____end), -- 700
			width, -- 701
			color -- 702
		) -- 702
		d = d + (dash + gap) -- 704
	end -- 704
end -- 676
local function drawChevron(draw, cx, cy, size, dirX, dirY, width, color) -- 708
	local px = -dirY -- 719
	local py = dirX -- 720
	local tip = Vec2(cx + dirX * size * 0.55, cy + dirY * size * 0.55) -- 721
	local wingA = Vec2(cx - dirX * size * 0.45 + px * size * 0.55, cy - dirY * size * 0.45 + py * size * 0.55) -- 722
	local wingB = Vec2(cx - dirX * size * 0.45 - px * size * 0.55, cy - dirY * size * 0.45 - py * size * 0.55) -- 723
	draw:drawSegment(wingA, tip, width, color) -- 724
	draw:drawSegment(wingB, tip, width, color) -- 725
end -- 708
local function nearestOnTrack(track, col) -- 728
	local best = -1 -- 729
	local bestDist = 999 -- 730
	local i = 0 -- 731
	do -- 731
		i = 0 -- 732
		while i < #CHAPTERS do -- 732
			do -- 732
				local c = CHAPTERS[i + 1] -- 733
				if c.track ~= track then -- 733
					goto __continue48 -- 735
				end -- 735
				local dist = math.abs(c.col - col) -- 737
				if dist < bestDist then -- 737
					bestDist = dist -- 739
					best = i -- 740
				end -- 740
			end -- 740
			::__continue48:: -- 740
			i = i + 1 -- 732
		end -- 732
	end -- 732
	return best -- 743
end -- 728
____exports.MenuRenderer = __TS__Class() -- 746
local MenuRenderer = ____exports.MenuRenderer -- 746
MenuRenderer.name = "MenuRenderer" -- 746
function MenuRenderer.prototype.____constructor(self) -- 746
	self.selected = 0 -- 747
	self.chapterSelected = 0 -- 748
	self.gatePreviewPreset = "full" -- 750
	self.pauseSelected = 0 -- 751
	self.settingsSelected = 0 -- 752
	self.saveSelected = 0 -- 753
	self.saveActionSelected = 0 -- 754
	self.epilogueSelected = 0 -- 755
	self.epilogueEnding = "lamp" -- 756
	self.epilogueBothCleared = false -- 757
	self.historyCardIndex = 0 -- 758
	self.historyFromEpilogue = false -- 759
	self.touchPressActive = false -- 760
	self.touchStartX = 0 -- 761
	self.touchStartY = 0 -- 762
	self.touchMovedDist = 0 -- 763
	self.hasSession = false -- 765
	self.sessionLabel = "" -- 767
	self.sessionRoomKey = "" -- 769
	self.sessionRoute = "" -- 770
	self.archiveChildCleared = false -- 772
	self.archiveSoldierCleared = false -- 773
	self.archiveMuseumSeen = false -- 774
	self.saveSlots = {} -- 776
	self.tutorialBook = __TS__New(TutorialBookRenderer) -- 803
	self.controlsTab = "kbm" -- 805
	self.chaptersFromPause = false -- 825
	self.lastEndingSelected = SOLDIER_END_IDX >= 0 and SOLDIER_END_IDX or 0 -- 826
	self.chapterMuseumConfirm = false -- 827
	self.chapterMuseumConfirmSel = 1 -- 828
	self.pauseShowControls = false -- 829
	self.pauseShowSettings = false -- 830
	self.pauseShowSaves = false -- 831
	self.unsavedExitSel = 1 -- 833
	self.titleConfirmNewGame = false -- 834
	self.titleConfirmSel = 1 -- 835
	self.titleTutorialPrompt = false -- 836
	self.titleTutorialSel = 0 -- 837
	self.saveConfirmKind = "" -- 838
	self.saveConfirmSlot = 1 -- 839
	self.saveConfirmSel = 1 -- 840
	self.controlsTabManual = false -- 841
	self.queuedKeys = {} -- 842
	self.queuedBack = false -- 843
	self.queuedSkip = false -- 844
	self.queuedPrevTab = false -- 845
	self.queuedNextTab = false -- 846
	self.splashTime = 0 -- 847
	self.splashGuardT = 0 -- 848
	self.time = 0 -- 849
end -- 746
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 778
	self.sessionRoomKey = roomKey -- 779
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 780
end -- 778
function MenuRenderer.prototype.setArchiveState(self, archive) -- 783
	self.archiveChildCleared = archive.childCleared == true -- 784
	self.archiveSoldierCleared = archive.soldierCleared == true -- 785
	self.archiveMuseumSeen = archive.museumSeen == true -- 786
end -- 783
function MenuRenderer.prototype.getChapterCount(self) -- 789
	return #CHAPTERS -- 790
end -- 789
function MenuRenderer.prototype.getChapterStationBox(self, index, w, h, safe) -- 793
	if safe == nil then -- 793
		safe = ZERO_SAFE_INSETS -- 793
	end -- 793
	if index < 0 or index >= #CHAPTERS then -- 793
		return nil -- 795
	end -- 795
	if isPortraitCanvas(w, h) then -- 795
		local ____opt_0 = computeChapterPortraitLayout(w, h, safe).stations[index + 1] -- 795
		return ____opt_0 and ____opt_0.box -- 798
	end -- 798
	local ____opt_2 = computeChapterLayout(w, h, safe).stations[index + 1] -- 798
	return ____opt_2 and ____opt_2.box -- 800
end -- 793
function MenuRenderer.prototype.emitSound(self, kind) -- 819
	if self.onUiSound ~= nil then -- 819
		self:onUiSound(kind) -- 821
	end -- 821
end -- 819
function MenuRenderer.prototype.resetSplash(self) -- 851
	self.splashTime = 0 -- 852
	self.splashGuardT = 0 -- 853
	self.queuedSkip = false -- 854
	self:resetInput() -- 855
end -- 851
function MenuRenderer.prototype.focusQuit(self, screen) -- 859
	if screen == "title" then -- 859
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 861
			TITLE_ITEMS, -- 863
			function(____, it) return it.id ~= "quit" end -- 863
		) -- 863
		local items = self.hasSession and ({ -- 864
			{id = "continue", zh = "继续游戏"}, -- 865
			table.unpack(baseItems) -- 865
		}) or baseItems -- 865
		local qIdx = __TS__ArrayFindIndex( -- 867
			items, -- 867
			function(____, it) return it.id == "quit" end -- 867
		) -- 867
		if qIdx >= 0 then -- 867
			self.selected = qIdx -- 869
		end -- 869
		self.titleConfirmNewGame = false -- 871
	elseif screen == "play" then -- 871
		self.unsavedExit = nil -- 873
		self.pauseShowControls = false -- 874
		self.pauseShowSettings = false -- 875
		self.pauseShowSaves = false -- 876
		self.saveConfirmKind = "" -- 877
		local allowFs = canToggleFullscreen() -- 878
		local allowQuit = canQuitApp() -- 879
		local pauseItems = __TS__ArrayFilter( -- 880
			PAUSE_ITEMS, -- 880
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 880
		) -- 880
		local qIdx = __TS__ArrayFindIndex( -- 885
			pauseItems, -- 885
			function(____, item) return item.id == "quit" end -- 885
		) -- 885
		if qIdx >= 0 then -- 885
			self.pauseSelected = qIdx -- 887
		end -- 887
	end -- 887
	self:resetInput() -- 890
end -- 859
function MenuRenderer.prototype.isShowingPauseControls(self) -- 893
	return self.pauseShowControls -- 894
end -- 893
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 897
	return self.pauseShowSettings -- 898
end -- 897
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 901
	return self.pauseShowSaves -- 902
end -- 901
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 905
	return self.titleConfirmNewGame -- 906
end -- 905
function MenuRenderer.prototype.isShowingTitleTutorialPrompt(self) -- 909
	return self.titleTutorialPrompt -- 910
end -- 909
function MenuRenderer.prototype.isShowingChapterMuseumConfirm(self) -- 913
	return self.chapterMuseumConfirm -- 914
end -- 913
function MenuRenderer.prototype.refreshSaveSlots(self) -- 917
	self.saveSlots = listSaveSlots() -- 918
	local auto = self.saveSlots[1] -- 919
	self.hasSession = auto.exists -- 920
	self.sessionRoute = auto.exists and auto.route or "" -- 921
	self:setSessionRoomKey(auto.exists and auto.roomKey or "") -- 922
end -- 917
function MenuRenderer.prototype.openSaves(self, fromPause) -- 925
	if fromPause == nil then -- 925
		fromPause = false -- 925
	end -- 925
	self:refreshSaveSlots() -- 926
	self.saveSelected = fromPause and 1 or 0 -- 927
	self.saveActionSelected = 0 -- 928
	self.saveConfirmKind = "" -- 929
	self.saveConfirmSel = 1 -- 930
	self.pauseShowControls = false -- 931
	self.pauseShowSettings = false -- 932
	self.pauseShowSaves = fromPause -- 933
	self:resetInput() -- 934
end -- 925
function MenuRenderer.prototype.openSettings(self) -- 937
	self.settingsSelected = 0 -- 938
	self.titleConfirmNewGame = false -- 939
	self:resetInput() -- 940
end -- 937
function MenuRenderer.prototype.openPauseSettings(self) -- 943
	self.pauseShowControls = false -- 944
	self.pauseShowSaves = false -- 945
	self.pauseShowSettings = true -- 946
	self.settingsSelected = 0 -- 947
	self:resetInput() -- 948
end -- 943
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 951
	return self.chaptersFromPause -- 952
end -- 951
function MenuRenderer.prototype.openChapters(self, roomIndex, route, zoneIdx) -- 955
	if route == nil then -- 955
		route = "" -- 955
	end -- 955
	self.unsavedExit = nil -- 956
	self.chaptersFromPause = roomIndex ~= nil -- 957
	self.chapterMuseumConfirm = false -- 958
	self.chapterMuseumConfirmSel = 1 -- 959
	local targetKey = roomIndex ~= nil and ROOMS[roomIndex + 1] ~= nil and ROOMS[roomIndex + 1].key or "" -- 960
	local desiredRoute = route ~= "" and route or (targetKey == "tower" and "child" or "") -- 961
	local found = __TS__ArrayFindIndex( -- 964
		CHAPTERS, -- 964
		function(____, chapter) return chapter.roomIndex == roomIndex and (zoneIdx == nil or chapter.zoneIdx == nil or chapter.zoneIdx == zoneIdx) and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 964
	) -- 964
	if found < 0 and roomIndex ~= nil then -- 964
		found = __TS__ArrayFindIndex( -- 968
			CHAPTERS, -- 968
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 968
		) -- 968
	end -- 968
	self.chapterSelected = math.max(0, found) -- 971
	local ____opt_4 = CHAPTERS[self.chapterSelected + 1] -- 971
	if ____opt_4 and ____opt_4.isEnding then -- 971
		self.lastEndingSelected = self.chapterSelected -- 973
	end -- 973
	self.pauseShowControls = false -- 975
	self.pauseShowSettings = false -- 976
	self.pauseShowSaves = false -- 977
	self.titleConfirmNewGame = false -- 978
	self:resetInput() -- 979
end -- 955
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 982
	self.unsavedExit = action -- 983
	self.unsavedExitSel = 1 -- 984
	self.chapterMuseumConfirm = false -- 985
	self.chapterMuseumConfirmSel = 1 -- 986
	self:resetInput() -- 987
end -- 982
function MenuRenderer.prototype.openPause(self) -- 990
	self.unsavedExit = nil -- 991
	self.chapterMuseumConfirm = false -- 992
	self.chapterMuseumConfirmSel = 1 -- 993
	self.pauseSelected = 0 -- 994
	self.pauseShowControls = false -- 995
	self.pauseShowSettings = false -- 996
	self.pauseShowSaves = false -- 997
	self.saveConfirmKind = "" -- 998
	self:resetInput() -- 999
end -- 990
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 1002
	if ending == nil then -- 1002
		ending = "lamp" -- 1002
	end -- 1002
	if bothCleared == nil then -- 1002
		bothCleared = false -- 1002
	end -- 1002
	self.epilogueEnding = ending -- 1003
	self.epilogueBothCleared = bothCleared -- 1004
	self.epilogueSelected = 0 -- 1005
	self:resetInput() -- 1006
end -- 1002
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 1009
	if fromEpilogue == nil then -- 1009
		fromEpilogue = true -- 1009
	end -- 1009
	self.historyFromEpilogue = fromEpilogue -- 1010
	self.historyCardIndex = 0 -- 1011
	self:resetInput() -- 1012
end -- 1009
function MenuRenderer.prototype.triggerBack(self) -- 1016
	self.queuedBack = true -- 1017
end -- 1016
function MenuRenderer.prototype.resetInput(self) -- 1021
	self.queuedKeys = {} -- 1022
	self.queuedBack = false -- 1023
	self.queuedSkip = false -- 1024
	self.queuedPrevTab = false -- 1025
	self.queuedNextTab = false -- 1026
	self.controlsTabManual = false -- 1027
	self.touchPressActive = false -- 1028
	self.touchMovedDist = 0 -- 1029
end -- 1021
function MenuRenderer.prototype.onKeyEvent(self, key) -- 1033
	self.queuedSkip = true -- 1034
	if key == "Up" or key == "W" then -- 1034
		self.queuedKeys.up = true -- 1036
	elseif key == "Down" or key == "S" then -- 1036
		self.queuedKeys.down = true -- 1038
	elseif key == "Left" or key == "A" then -- 1038
		self.queuedKeys.left = true -- 1040
	elseif key == "Right" or key == "D" then -- 1040
		self.queuedKeys.right = true -- 1042
	elseif key == "Return" or key == "Space" then -- 1042
		self.queuedKeys.confirm = true -- 1044
	elseif key == "Escape" then -- 1044
		self.queuedBack = true -- 1046
	elseif key == "Q" or key == "Tab" then -- 1046
		self.queuedPrevTab = true -- 1048
	elseif key == "E" then -- 1048
		self.queuedNextTab = true -- 1050
	end -- 1050
end -- 1033
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 1054
	local queued = self.queuedKeys -- 1055
	local guarded = self.splashGuardT > 0 -- 1056
	local touchMode = input:isTouchMode() -- 1059
	local useUiPtr = input.uiInside or input.uiPressed or input.uiReleased -- 1060
	local rawX = useUiPtr and input.uiX or input.mx -- 1061
	local rawY = useUiPtr and input.uiY or input.my -- 1062
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 1063
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 1064
	local ____useUiPtr_6 -- 1065
	if useUiPtr then -- 1065
		____useUiPtr_6 = input.uiInside -- 1065
	else -- 1065
		____useUiPtr_6 = input.inside -- 1065
	end -- 1065
	local inside = ____useUiPtr_6 -- 1065
	local ptrX = rawX / scale -- 1066
	local ptrY = rawY / scale -- 1067
	local click = false -- 1069
	local swipeLeft = false -- 1070
	local swipeRight = false -- 1071
	if touchMode and useUiPtr then -- 1071
		if input.uiPressed then -- 1071
			self.touchPressActive = true -- 1075
			self.touchStartX = ptrX -- 1076
			self.touchStartY = ptrY -- 1077
			self.touchMovedDist = 0 -- 1078
		end -- 1078
		if input.uiHeld and self.touchPressActive then -- 1078
			local d = math.sqrt((ptrX - self.touchStartX) * (ptrX - self.touchStartX) + (ptrY - self.touchStartY) * (ptrY - self.touchStartY)) -- 1081
			if d > self.touchMovedDist then -- 1081
				self.touchMovedDist = d -- 1083
			end -- 1083
		end -- 1083
		if input.uiReleased then -- 1083
			local sdx = ptrX - self.touchStartX -- 1087
			local sdy = ptrY - self.touchStartY -- 1088
			if self.touchPressActive and math.abs(sdx) >= 56 and math.abs(sdx) > math.abs(sdy) * 1.4 then -- 1088
				swipeLeft = sdx < 0 -- 1090
				swipeRight = sdx > 0 -- 1091
			elseif not self.touchPressActive or self.touchMovedDist <= 26 then -- 1091
				click = input.uiInside -- 1093
			end -- 1093
			self.touchPressActive = false -- 1095
			self.touchMovedDist = 0 -- 1096
		end -- 1096
	else -- 1096
		local ____useUiPtr_7 -- 1099
		if useUiPtr then -- 1099
			____useUiPtr_7 = input.uiInside and input.uiPressed -- 1099
		else -- 1099
			____useUiPtr_7 = input.inside and input.fire.pressed -- 1099
		end -- 1099
		click = ____useUiPtr_7 -- 1099
	end -- 1099
	local frame = { -- 1102
		keys = { -- 1103
			up = queued.up == true or input.navUp, -- 1104
			down = queued.down == true or input.navDown, -- 1105
			left = queued.left == true or input.navLeft, -- 1106
			right = queued.right == true or input.navRight, -- 1107
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 1108
		}, -- 1108
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 1110
		prevTab = self.queuedPrevTab or input.navPrevTab, -- 1111
		nextTab = self.queuedNextTab or input.navNextTab, -- 1112
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 1113
		pointer = Vec2(ptrX, ptrY), -- 1114
		inside = inside, -- 1115
		click = not guarded and click, -- 1116
		rightClick = not guarded and input.uiRightPressed, -- 1117
		wheelY = input.uiWheelY, -- 1118
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 1119
		touchHeld = touchMode and input.uiHeld and inside, -- 1120
		swipeLeft = not guarded and swipeLeft, -- 1121
		swipeRight = not guarded and swipeRight, -- 1122
		mode = input.inputMode, -- 1123
		layout = input.gamepadLayout, -- 1124
		safe = safe -- 1125
	} -- 1125
	self.queuedKeys = {} -- 1127
	self.queuedBack = false -- 1128
	self.queuedSkip = false -- 1129
	self.queuedPrevTab = false -- 1130
	self.queuedNextTab = false -- 1131
	return frame -- 1132
end -- 1054
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 1135
	if allowWheel == nil then -- 1135
		allowWheel = true -- 1135
	end -- 1135
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1136
	if (frame.click or frame.touchHeld) and hit >= 0 then -- 1136
		return hit -- 1138
	end -- 1138
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 1138
		return (selected + #boxes - 1) % #boxes -- 1141
	end -- 1141
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 1141
		return (selected + 1) % #boxes -- 1144
	end -- 1144
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 1146
end -- 1135
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, bgDraw, _bgGlow, _backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 1149
	if safeUi == nil then -- 1149
		safeUi = ZERO_SAFE_INSETS -- 1164
	end -- 1164
	self.time = self.time + dt -- 1166
	if self.splashGuardT > 0 then -- 1166
		self.splashGuardT = math.max( -- 1168
			0, -- 1168
			self.splashGuardT - math.min( -- 1168
				0.05, -- 1168
				math.max(0, dt) -- 1168
			) -- 1168
		) -- 1168
	end -- 1168
	if screen ~= "splash" and screen ~= "title" then -- 1168
		bgDraw:drawRect( -- 1172
			Rect(0, 0, w, h), -- 1172
			Color(8, 10, 16, 178) -- 1172
		) -- 1172
	elseif screen == "title" and isPortraitCanvas(w, h) then -- 1172
		fillVGradRect( -- 1174
			bgDraw, -- 1174
			0, -- 1174
			0, -- 1174
			w, -- 1174
			h * 0.62, -- 1174
			Color(8, 10, 16, 224), -- 1174
			Color(8, 10, 16, 0) -- 1174
		) -- 1174
	end -- 1174
	local frame = self:readFrame(input, uiScale, safeUi) -- 1177
	w = w / uiScale -- 1178
	h = h / uiScale -- 1179
	if screen == "splash" then -- 1179
		return self:drawSplash( -- 1182
			dt, -- 1182
			frame, -- 1182
			uiDraw, -- 1182
			uiArt, -- 1182
			texts, -- 1182
			w, -- 1182
			h -- 1182
		) -- 1182
	end -- 1182
	if screen == "title" then -- 1182
		return self:drawTitle( -- 1185
			frame, -- 1185
			input, -- 1185
			uiDraw, -- 1185
			uiInkDraw, -- 1185
			uiArt, -- 1185
			uiGlow, -- 1185
			texts, -- 1185
			w, -- 1185
			h -- 1185
		) -- 1185
	end -- 1185
	if screen == "chapters" then -- 1185
		if self.unsavedExit ~= nil then -- 1185
			return self:drawUnsavedExit( -- 1189
				self.unsavedExit, -- 1189
				frame, -- 1189
				uiDraw, -- 1189
				uiInkDraw, -- 1189
				uiArt, -- 1189
				texts, -- 1189
				w, -- 1189
				h -- 1189
			) -- 1189
		end -- 1189
		return self:drawChapters( -- 1191
			frame, -- 1191
			uiDraw, -- 1191
			uiInkDraw, -- 1191
			uiArt, -- 1191
			uiGlow, -- 1191
			texts, -- 1191
			w, -- 1191
			h -- 1191
		) -- 1191
	end -- 1191
	if screen == "saves" then -- 1191
		return self:drawSavesPanel( -- 1194
			frame, -- 1194
			uiDraw, -- 1194
			uiInkDraw, -- 1194
			uiArt, -- 1194
			uiGlow, -- 1194
			texts, -- 1194
			w, -- 1194
			h, -- 1194
			false, -- 1194
			false -- 1194
		) -- 1194
	end -- 1194
	if screen == "settings" then -- 1194
		if self:drawPauseSettings( -- 1194
			frame, -- 1197
			input, -- 1197
			uiDraw, -- 1197
			uiInkDraw, -- 1197
			uiArt, -- 1197
			uiGlow, -- 1197
			texts, -- 1197
			w, -- 1197
			h -- 1197
		) then -- 1197
			return {type = "backTitle"} -- 1198
		end -- 1198
		return {type = "none"} -- 1200
	end -- 1200
	if screen == "epilogue" then -- 1200
		return self:drawEpilogue( -- 1203
			frame, -- 1203
			uiDraw, -- 1203
			uiInkDraw, -- 1203
			uiArt, -- 1203
			uiGlow, -- 1203
			texts, -- 1203
			w, -- 1203
			h -- 1203
		) -- 1203
	end -- 1203
	if screen == "history" then -- 1203
		return self:drawHistory( -- 1206
			frame, -- 1206
			uiDraw, -- 1206
			uiInkDraw, -- 1206
			uiArt, -- 1206
			uiGlow, -- 1206
			texts, -- 1206
			w, -- 1206
			h -- 1206
		) -- 1206
	end -- 1206
	return self:drawControls( -- 1208
		dt, -- 1208
		frame, -- 1208
		uiDraw, -- 1208
		uiInkDraw, -- 1208
		uiArt, -- 1208
		uiGlow, -- 1208
		texts, -- 1208
		w, -- 1208
		h, -- 1208
		"返回标题", -- 1208
		true -- 1208
	) -- 1208
end -- 1149
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 1217
	local safeDt = math.min( -- 1226
		0.1, -- 1226
		math.max(0, dt) -- 1226
	) -- 1226
	self.splashTime = self.splashTime + safeDt -- 1227
	local t = self.splashTime -- 1228
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 1230
	if wantSkip or t >= 4.65 then -- 1230
		self.splashTime = 0 -- 1232
		if wantSkip then -- 1232
			self.splashGuardT = 0.18 -- 1234
		end -- 1234
		return {type = "splashDone"} -- 1236
	end -- 1236
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 1239
	local bgR = t < 2.2 and 13 or 11 -- 1240
	local bgG = t < 2.2 and 16 or 13 -- 1241
	local bgB = t < 2.2 and 24 or 19 -- 1242
	uiDraw:drawRect( -- 1243
		Rect(0, 0, w, h), -- 1243
		Color( -- 1243
			bgR, -- 1243
			bgG, -- 1243
			bgB, -- 1243
			math.floor(255 * fadeOutCurtain + 0.5) -- 1243
		) -- 1243
	) -- 1243
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 1245
		if localT <= 0 or localT >= endT then -- 1245
			return 0 -- 1246
		end -- 1246
		if localT < fadeIn then -- 1246
			local u = localT / fadeIn -- 1248
			return u * u * (3 - 2 * u) -- 1249
		end -- 1249
		if localT <= holdEnd then -- 1249
			return 1 -- 1251
		end -- 1251
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 1252
		return 1 - u * u * (3 - 2 * u) -- 1253
	end -- 1245
	local portrait = isPortraitCanvas(w, h) -- 1256
	local mistW = portrait and math.min(w * 0.86, 520) or 560 -- 1257
	if t < 2.2 then -- 1257
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 1259
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 1260
		local logoH = (portrait and math.min(384, h * 0.5, w * 0.92 * 0.5) or math.min(384, h * 0.54)) * scaleBreath -- 1262
		if not uiArt:tryPlace( -- 1262
			"brand_team_logo", -- 1263
			"splash_team_logo", -- 1263
			w * 0.5, -- 1263
			h * 0.54, -- 1263
			logoH * 2, -- 1263
			logoH, -- 1263
			{opacity = alpha, layer = 2} -- 1263
		) then -- 1263
			texts:put( -- 1264
				"banner", -- 1264
				"OUTSIDER", -- 1264
				w * 0.5, -- 1264
				h * 0.52, -- 1264
				toColor(PALETTE.textBright), -- 1264
				0.5, -- 1264
				0.5, -- 1264
				"Center", -- 1264
				6, -- 1264
				alpha, -- 1264
				0 -- 1264
			) -- 1264
		end -- 1264
		texts:put( -- 1266
			"xs", -- 1266
			"Powered by Dora SSR", -- 1266
			w * 0.5, -- 1266
			portrait and 184 + frame.safe.bottom * 0.4 or 58 + frame.safe.bottom * 0.4, -- 1266
			toColor(PALETTE.textDim), -- 1266
			0.5, -- 1266
			0.5, -- 1266
			"Center", -- 1266
			1.8, -- 1266
			alpha * 0.62, -- 1266
			0 -- 1266
		) -- 1266
	elseif t < 4.25 then -- 1266
		local localT = t - 2.2 -- 1268
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 1269
		local sway = math.sin(localT * 1.1) * (portrait and 5 or 8) -- 1270
		drawMistCurve( -- 1271
			uiArt, -- 1271
			"splash_game_mist", -- 1271
			w * 0.5 + sway, -- 1271
			h * 0.46, -- 1271
			mistW, -- 1271
			110, -- 1271
			PALETTE.jadeMist, -- 1271
			0.16 * alpha, -- 1271
			1 -- 1271
		) -- 1271
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 1272
		local logoH = (portrait and math.min(310, h * 0.44, w * 0.92 / 2.4) or math.min(310, h * 0.44)) * scaleBreath -- 1273
		if not uiArt:tryPlace( -- 1273
			"brand_game_logo_h", -- 1276
			"splash_game_logo", -- 1276
			w * 0.5, -- 1276
			h * 0.52, -- 1276
			logoH * 2.4, -- 1276
			logoH, -- 1276
			{opacity = alpha, layer = 2} -- 1276
		) then -- 1276
			texts:put( -- 1277
				"title", -- 1277
				"向西守望", -- 1277
				w * 0.5, -- 1277
				h * 0.52, -- 1277
				toColor(PALETTE.textBright), -- 1277
				0.5, -- 1277
				0.5, -- 1277
				"Center", -- 1277
				8, -- 1277
				alpha, -- 1277
				0 -- 1277
			) -- 1277
		end -- 1277
	end -- 1277
	if t >= 0.35 and t < 4.15 then -- 1277
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 1282
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 1283
		if portrait then -- 1283
			texts:put( -- 1285
				"xs", -- 1285
				skipText, -- 1285
				w * 0.5, -- 1285
				120 + frame.safe.bottom * 0.4, -- 1285
				toColor(PALETTE.textDim), -- 1285
				0.5, -- 1285
				0.5, -- 1285
				"Center", -- 1285
				1.4, -- 1285
				hintA, -- 1285
				0 -- 1285
			) -- 1285
		else -- 1285
			texts:put( -- 1287
				"xs", -- 1287
				skipText, -- 1287
				w - 48 - frame.safe.right * 0.6, -- 1287
				36 + frame.safe.bottom * 0.4, -- 1287
				toColor(PALETTE.textDim), -- 1287
				1, -- 1287
				0.5, -- 1287
				"Right", -- 1287
				1.4, -- 1287
				hintA, -- 1287
				0 -- 1287
			) -- 1287
		end -- 1287
	end -- 1287
	return {type = "none"} -- 1291
end -- 1217
function MenuRenderer.prototype.drawTitle(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1294
	if isPortraitCanvas(w, h) then -- 1294
		return self:drawTitlePortrait( -- 1306
			frame, -- 1306
			input, -- 1306
			uiDraw, -- 1306
			uiInkDraw, -- 1306
			uiArt, -- 1306
			uiGlow, -- 1306
			texts, -- 1306
			w, -- 1306
			h -- 1306
		) -- 1306
	end -- 1306
	fillHGradRect( -- 1308
		uiDraw, -- 1308
		0, -- 1308
		0, -- 1308
		w * 0.22 + frame.safe.left * 0.5, -- 1308
		h, -- 1308
		Color(9, 11, 18, 192), -- 1308
		Color(9, 11, 18, 116) -- 1308
	) -- 1308
	fillHGradRect( -- 1309
		uiDraw, -- 1309
		w * 0.22 + frame.safe.left * 0.5, -- 1309
		0, -- 1309
		w * 0.28, -- 1309
		h, -- 1309
		Color(9, 11, 18, 116), -- 1309
		Color(9, 11, 18, 0) -- 1309
	) -- 1309
	fillVGradRect( -- 1310
		uiDraw, -- 1310
		0, -- 1310
		0, -- 1310
		w, -- 1310
		78, -- 1310
		Color(8, 10, 16, 138), -- 1310
		Color(8, 10, 16, 0) -- 1310
	) -- 1310
	local extraH = math.max(0, h - 720) -- 1312
	local titleX = 148 + frame.safe.left * 0.6 -- 1313
	local topY = h - 104 - frame.safe.top * 0.4 -- 1314
	local charStep = 66 -- 1315
	local sway = math.sin(self.time * 0.7) * 5 -- 1316
	drawMistCurve( -- 1317
		uiArt, -- 1317
		"title_mist_wisp", -- 1317
		titleX + 86 + sway, -- 1317
		topY - 122, -- 1317
		340, -- 1317
		82, -- 1317
		PALETTE.jadeMist, -- 1317
		0.2, -- 1317
		-1 -- 1317
	) -- 1317
	uiArt:tryPlace( -- 1318
		"ink_petal_mist", -- 1318
		"title_petals", -- 1318
		titleX + 12, -- 1318
		topY - 102, -- 1318
		230, -- 1318
		210, -- 1318
		{ -- 1318
			color = toColor(PALETTE.inkMist), -- 1319
			opacity = 0.4, -- 1319
			layer = -1 -- 1319
		} -- 1319
	) -- 1319
	local placedBrandTitle = uiArt:tryPlace( -- 1323
		"brand_game_logo_v", -- 1323
		"title_brand_v", -- 1323
		titleX + 22, -- 1323
		topY - 106, -- 1323
		240, -- 1323
		304, -- 1323
		{opacity = 0.98, layer = 3} -- 1323
	) -- 1323
	if not placedBrandTitle then -- 1323
		uiArt:tryPlace( -- 1327
			"ink_vstream", -- 1327
			"title_vstream", -- 1327
			titleX - 48, -- 1327
			topY - 100, -- 1327
			34, -- 1327
			290, -- 1327
			{ -- 1327
				color = toColor(PALETTE.silkDim), -- 1328
				opacity = 0.48, -- 1328
				layer = 1 -- 1328
			} -- 1328
		) -- 1328
		local c = 0 -- 1330
		do -- 1330
			c = 0 -- 1331
			while c < #VERTICAL_TITLE do -- 1331
				texts:put( -- 1332
					"title", -- 1333
					VERTICAL_TITLE[c + 1], -- 1334
					titleX, -- 1335
					topY - c * charStep, -- 1336
					toColor(PALETTE.textBright), -- 1337
					0.5, -- 1338
					0.5, -- 1339
					"Center", -- 1340
					0, -- 1341
					0.98, -- 1342
					0.1, -- 1343
					Color(8, 10, 16, 210) -- 1344
				) -- 1344
				c = c + 1 -- 1331
			end -- 1331
		end -- 1331
		drawLoneSeal( -- 1347
			uiInkDraw, -- 1348
			uiArt, -- 1349
			texts, -- 1350
			"title_lone_seal", -- 1351
			titleX + 46, -- 1352
			topY - 3 * charStep + 8, -- 1353
			26, -- 1354
			52, -- 1355
			"守", -- 1356
			"望", -- 1357
			PALETTE.sealRed, -- 1358
			PALETTE.sealText, -- 1359
			0.94, -- 1360
			4 -- 1361
		) -- 1361
	end -- 1361
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 1366
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 1367
	local poemStep = 22 -- 1368
	local p = 0 -- 1369
	do -- 1369
		p = 0 -- 1370
		while p < #EPIGRAPH_RIGHT do -- 1370
			local ch = EPIGRAPH_RIGHT[p + 1] -- 1371
			if ch ~= "" then -- 1371
				texts:put( -- 1373
					"xs", -- 1373
					ch, -- 1373
					colRightX, -- 1373
					topY - 22 - p * poemStep, -- 1373
					toColor(PALETTE.textMid), -- 1373
					0.5, -- 1373
					0.5, -- 1373
					"Center", -- 1373
					0, -- 1373
					0.86, -- 1373
					0.08 -- 1373
				) -- 1373
			end -- 1373
			p = p + 1 -- 1370
		end -- 1370
	end -- 1370
	do -- 1370
		p = 0 -- 1376
		while p < #EPIGRAPH_LEFT do -- 1376
			texts:put( -- 1377
				"xs", -- 1377
				EPIGRAPH_LEFT[p + 1], -- 1377
				colLeftX, -- 1377
				topY - 68 - p * poemStep, -- 1377
				toColor(PALETTE.amberCore), -- 1377
				0.5, -- 1377
				0.5, -- 1377
				"Center", -- 1377
				0, -- 1377
				0.9, -- 1377
				0.08 -- 1377
			) -- 1377
			p = p + 1 -- 1376
		end -- 1376
	end -- 1376
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1381
		TITLE_ITEMS, -- 1383
		function(____, it) return it.id ~= "quit" end -- 1383
	) -- 1383
	local items = self.hasSession and ({ -- 1384
		{id = "continue", zh = "继续游戏"}, -- 1385
		table.unpack(baseItems) -- 1385
	}) or baseItems -- 1385
	if self.selected >= #items then -- 1385
		self.selected = 0 -- 1388
	end -- 1388
	local denseTitle = #items >= 6 -- 1390
	local veryDenseTitle = #items >= 7 -- 1391
	local menuX = 112 + frame.safe.left * 0.6 -- 1392
	local btnW = 280 -- 1393
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 1394
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 1395
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 1396
	local boxes = {} -- 1397
	local i = 0 -- 1398
	do -- 1398
		i = 0 -- 1399
		while i < #items do -- 1399
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 1400
			i = i + 1 -- 1399
		end -- 1399
	end -- 1399
	if not self.titleConfirmNewGame then -- 1399
		local prevTitleSel = self.selected -- 1404
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1405
		if self.selected ~= prevTitleSel then -- 1405
			self:emitSound("hover") -- 1407
		end -- 1407
	end -- 1407
	do -- 1407
		i = 0 -- 1411
		while i < #items do -- 1411
			local by = boxes[i + 1].y -- 1412
			local active = not self.titleConfirmNewGame and self.selected == i -- 1413
			local cy = by + btnH * 0.5 -- 1414
			local shiftX = active and 10 or 0 -- 1415
			if active then -- 1415
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1418
				drawSilkRibbon( -- 1419
					uiDraw, -- 1419
					uiArt, -- 1419
					"title_rib_red_" .. tostring(i), -- 1419
					menuX + 124, -- 1419
					cy, -- 1419
					290, -- 1419
					btnH, -- 1419
					PALETTE.rougeSoft, -- 1419
					0.52 * breathe, -- 1419
					0 -- 1419
				) -- 1419
				drawHairline( -- 1420
					uiInkDraw, -- 1420
					uiArt, -- 1420
					"title_rib_line_" .. tostring(i), -- 1420
					menuX + 114, -- 1420
					by + 4, -- 1420
					230, -- 1420
					PALETTE.silkLine, -- 1420
					0.42 * breathe, -- 1420
					false, -- 1420
					2 -- 1420
				) -- 1420
				drawBlossomDot( -- 1421
					uiInkDraw, -- 1421
					uiArt, -- 1421
					"title_dot_" .. tostring(i), -- 1421
					menuX + 14, -- 1421
					cy, -- 1421
					15, -- 1421
					PALETTE.rouge, -- 1421
					0.96, -- 1421
					4 -- 1421
				) -- 1421
				fillRadialGlow( -- 1422
					uiGlow, -- 1422
					menuX + 14, -- 1422
					cy, -- 1422
					22, -- 1422
					16, -- 1422
					toColor(PALETTE.rouge, 28 * breathe), -- 1422
					Color(182, 58, 56, 0), -- 1422
					10 -- 1422
				) -- 1422
			else -- 1422
				drawBlossomDot( -- 1424
					uiInkDraw, -- 1424
					uiArt, -- 1424
					"title_dot_" .. tostring(i), -- 1424
					menuX + 14, -- 1424
					cy, -- 1424
					8, -- 1424
					PALETTE.silkDim, -- 1424
					0.4, -- 1424
					3 -- 1424
				) -- 1424
			end -- 1424
			texts:put( -- 1427
				veryDenseTitle and "sm" or "md", -- 1428
				items[i + 1].zh, -- 1429
				menuX + 34 + shiftX, -- 1430
				cy, -- 1431
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1432
				0, -- 1433
				0.5, -- 1434
				"Left", -- 1435
				active and 4 or 2.6, -- 1436
				active and 1 or 0.88, -- 1437
				0.1 -- 1438
			) -- 1438
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1438
				texts:put( -- 1441
					"xs", -- 1442
					"· " .. self.sessionLabel, -- 1443
					menuX + 168 + shiftX, -- 1444
					cy, -- 1445
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1446
					0, -- 1447
					0.5, -- 1448
					"Left", -- 1449
					1.2, -- 1450
					active and 0.92 or 0.72, -- 1451
					0.08 -- 1452
				) -- 1452
			end -- 1452
			i = i + 1 -- 1411
		end -- 1411
	end -- 1411
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1457
	texts:put( -- 1458
		"xs", -- 1458
		titleHint, -- 1458
		menuX + 12, -- 1458
		34 + frame.safe.bottom * 0.45, -- 1458
		toColor(PALETTE.textDim), -- 1458
		0, -- 1458
		0.5, -- 1458
		"Left", -- 1458
		1.4, -- 1458
		0.88, -- 1458
		0.08 -- 1458
	) -- 1458
	local badgeRight = w - frame.safe.right * 0.5 -- 1461
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 1462
	fillHGradRect( -- 1463
		uiDraw, -- 1463
		badgeRight - 270, -- 1463
		0, -- 1463
		270 + frame.safe.right * 0.5, -- 1463
		86, -- 1463
		Color(8, 10, 16, 0), -- 1463
		Color(8, 10, 16, 204) -- 1463
	) -- 1463
	uiArt:tryPlace( -- 1464
		"brand_team_badge", -- 1464
		"title_team_badge", -- 1464
		badgeRight - 118, -- 1464
		badgeY, -- 1464
		168, -- 1464
		54, -- 1464
		{opacity = 0.95, layer = 3} -- 1464
	) -- 1464
	if self.titleConfirmNewGame then -- 1464
		local dlgRes = self:drawConfirmDialog( -- 1469
			frame, -- 1470
			uiDraw, -- 1471
			uiInkDraw, -- 1472
			uiArt, -- 1473
			texts, -- 1474
			w, -- 1475
			h, -- 1476
			"开启新旅程", -- 1477
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 1478
			"确认开始", -- 1479
			"取消返回", -- 1480
			self.titleConfirmSel, -- 1481
			function(sel) -- 1482
				self.titleConfirmSel = sel -- 1483
			end -- 1482
		) -- 1482
		if dlgRes == "confirm" then -- 1482
			self.titleConfirmNewGame = false -- 1487
			self:emitSound("start") -- 1488
			self:resetInput() -- 1489
			return {type = "start"} -- 1490
		end -- 1490
		if dlgRes == "cancel" then -- 1490
			self.titleConfirmNewGame = false -- 1493
			self:emitSound("back") -- 1494
			self:resetInput() -- 1495
		end -- 1495
		return {type = "none"} -- 1497
	end -- 1497
	if self.titleTutorialPrompt then -- 1497
		return self:drawFirstStartTutorialPrompt( -- 1501
			frame, -- 1501
			input, -- 1501
			uiDraw, -- 1501
			uiInkDraw, -- 1501
			uiArt, -- 1501
			uiGlow, -- 1501
			texts, -- 1501
			w, -- 1501
			h -- 1501
		) -- 1501
	end -- 1501
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1504
	if hit >= 0 or frame.keys.confirm then -- 1504
		local idx = hit >= 0 and hit or self.selected -- 1506
		local id = items[idx + 1].id -- 1507
		if id == "continue" then -- 1507
			self:emitSound("start") -- 1508
			return {type = "continue"} -- 1508
		end -- 1508
		if id == "start" then -- 1508
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1508
				self.titleConfirmNewGame = true -- 1511
				self.titleConfirmSel = 1 -- 1512
				self:emitSound("confirm") -- 1513
				self:resetInput() -- 1514
				return {type = "none"} -- 1515
			end -- 1515
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then -- 1515
				self.titleTutorialPrompt = true -- 1518
				self.titleTutorialSel = 0 -- 1519
				self:emitSound("confirm") -- 1520
				self:resetInput() -- 1521
				return {type = "none"} -- 1522
			end -- 1522
			self:emitSound("start") -- 1524
			return {type = "start"} -- 1525
		end -- 1525
		if id == "chapters" then -- 1525
			self:emitSound("confirm") -- 1527
			return {type = "openChapters"} -- 1527
		end -- 1527
		if id == "saves" then -- 1527
			self:openSaves(false) -- 1529
			self:emitSound("confirm") -- 1530
			return {type = "openSaves"} -- 1531
		end -- 1531
		if id == "settings" then -- 1531
			self:openSettings() -- 1534
			self:emitSound("confirm") -- 1535
			return {type = "openSettings"} -- 1536
		end -- 1536
		if id == "quit" then -- 1536
			self:emitSound("back") -- 1538
			return {type = "quit"} -- 1538
		end -- 1538
		self.tutorialBook:reset(frame.mode) -- 1539
		self.controlsTab = self.tutorialBook.modeTab -- 1540
		self.controlsTabManual = false -- 1541
		self:emitSound("confirm") -- 1542
		return {type = "openControls"} -- 1543
	end -- 1543
	return {type = "none"} -- 1545
end -- 1294
function MenuRenderer.prototype.drawTitlePortrait(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1549
	local fr = computePortraitFrame(w, h, frame.safe) -- 1560
	local cx = fr.centerX -- 1561
	local marginX = fr.marginX -- 1562
	fillVGradRect( -- 1564
		uiDraw, -- 1564
		0, -- 1564
		0, -- 1564
		w, -- 1564
		h * 0.58, -- 1564
		Color(9, 11, 18, 232), -- 1564
		Color(9, 11, 18, 0) -- 1564
	) -- 1564
	fillVGradRect( -- 1565
		uiDraw, -- 1565
		0, -- 1565
		h - 96, -- 1565
		w, -- 1565
		96, -- 1565
		Color(8, 10, 16, 150), -- 1565
		Color(8, 10, 16, 0) -- 1565
	) -- 1565
	local shortCanvas = h < 900 -- 1567
	local charStep = math.min(66, h * 0.052) -- 1568
	local titleTop = h - math.max(16, frame.safe.top * 0.55) - (shortCanvas and 70 or 96) -- 1569
	local sway = math.sin(self.time * 0.7) * 5 -- 1570
	drawMistCurve( -- 1571
		uiArt, -- 1571
		"title_mist_wisp", -- 1571
		cx + sway, -- 1571
		titleTop - charStep * 1.8, -- 1571
		math.min(w * 0.82, 360), -- 1571
		92, -- 1571
		PALETTE.jadeMist, -- 1571
		0.2, -- 1571
		-1 -- 1571
	) -- 1571
	uiArt:tryPlace( -- 1572
		"ink_petal_mist", -- 1572
		"title_petals", -- 1572
		cx, -- 1572
		titleTop - charStep * 2.2, -- 1572
		240, -- 1572
		230, -- 1572
		{ -- 1572
			color = toColor(PALETTE.inkMist), -- 1573
			opacity = 0.36, -- 1573
			layer = -1 -- 1573
		} -- 1573
	) -- 1573
	local brandW = math.min( -- 1577
		240, -- 1577
		w * 0.52, -- 1577
		shortCanvas and math.max( -- 1577
			150, -- 1577
			math.floor(h * 0.19 + 0.5) -- 1577
		) or 240 -- 1577
	) -- 1577
	local brandH = math.floor(brandW * 304 / 240 + 0.5) -- 1578
	local brandCy = titleTop - charStep * 1.5 -- 1579
	local placedBrandTitle = uiArt:tryPlace( -- 1580
		"brand_game_logo_v", -- 1580
		"title_brand_v", -- 1580
		cx, -- 1580
		brandCy, -- 1580
		brandW, -- 1580
		brandH, -- 1580
		{opacity = 0.98, layer = 3} -- 1580
	) -- 1580
	if not placedBrandTitle then -- 1580
		local c = 0 -- 1584
		do -- 1584
			c = 0 -- 1585
			while c < #VERTICAL_TITLE do -- 1585
				texts:put( -- 1586
					"title", -- 1587
					VERTICAL_TITLE[c + 1], -- 1588
					cx, -- 1589
					titleTop - c * charStep, -- 1590
					toColor(PALETTE.textBright), -- 1591
					0.5, -- 1592
					0.5, -- 1593
					"Center", -- 1594
					0, -- 1595
					0.98, -- 1596
					0.1, -- 1597
					Color(8, 10, 16, 210) -- 1598
				) -- 1598
				c = c + 1 -- 1585
			end -- 1585
		end -- 1585
		drawLoneSeal( -- 1601
			uiInkDraw, -- 1602
			uiArt, -- 1603
			texts, -- 1604
			"title_lone_seal_p", -- 1605
			cx + math.min(48, w * 0.1), -- 1606
			titleTop - 3 * charStep - 28, -- 1607
			26, -- 1608
			52, -- 1609
			"守", -- 1610
			"望", -- 1611
			PALETTE.sealRed, -- 1612
			PALETTE.sealText, -- 1613
			0.94, -- 1614
			4 -- 1615
		) -- 1615
	end -- 1615
	local titleAreaBottom = placedBrandTitle and brandCy - brandH * 0.5 - 18 or titleTop - 3 * charStep - 92 -- 1620
	if w >= 600 then -- 1620
		local colRightX = cx + math.min(150, w * 0.22) -- 1624
		local colLeftX = cx - math.min(150, w * 0.22) -- 1625
		local poemStep = 22 -- 1626
		local p = 0 -- 1627
		do -- 1627
			p = 0 -- 1628
			while p < #EPIGRAPH_RIGHT do -- 1628
				local ch = EPIGRAPH_RIGHT[p + 1] -- 1629
				if ch ~= "" then -- 1629
					texts:put( -- 1631
						"xs", -- 1631
						ch, -- 1631
						colRightX, -- 1631
						titleTop - 22 - p * poemStep, -- 1631
						toColor(PALETTE.textMid), -- 1631
						0.5, -- 1631
						0.5, -- 1631
						"Center", -- 1631
						0, -- 1631
						0.86, -- 1631
						0.08 -- 1631
					) -- 1631
				end -- 1631
				p = p + 1 -- 1628
			end -- 1628
		end -- 1628
		do -- 1628
			p = 0 -- 1634
			while p < #EPIGRAPH_LEFT do -- 1634
				texts:put( -- 1635
					"xs", -- 1635
					EPIGRAPH_LEFT[p + 1], -- 1635
					colLeftX, -- 1635
					titleTop - 68 - p * poemStep, -- 1635
					toColor(PALETTE.amberCore), -- 1635
					0.5, -- 1635
					0.5, -- 1635
					"Center", -- 1635
					0, -- 1635
					0.9, -- 1635
					0.08 -- 1635
				) -- 1635
				p = p + 1 -- 1634
			end -- 1634
		end -- 1634
	end -- 1634
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1640
		TITLE_ITEMS, -- 1642
		function(____, it) return it.id ~= "quit" end -- 1642
	) -- 1642
	local items = self.hasSession and ({ -- 1643
		{id = "continue", zh = "继续游戏"}, -- 1644
		table.unpack(baseItems) -- 1644
	}) or baseItems -- 1644
	if self.selected >= #items then -- 1644
		self.selected = 0 -- 1647
	end -- 1647
	local footerY = fr.bottomY + 18 -- 1649
	local minBottom = footerY + 40 -- 1650
	local maxTop = titleAreaBottom - 18 -- 1651
	local itemGap = math.max( -- 1652
		6, -- 1652
		math.min( -- 1652
			14, -- 1652
			math.floor(h * 0.011 + 0.5) -- 1652
		) -- 1652
	) -- 1652
	local fitH = math.floor((maxTop - minBottom - itemGap * (#items - 1)) / math.max(1, #items)) -- 1653
	local btnH = math.max( -- 1654
		30, -- 1654
		math.min(64, fitH) -- 1654
	) -- 1654
	local totalH = #items * btnH + (#items - 1) * itemGap -- 1655
	local slack = math.max(0, maxTop - minBottom - totalH) -- 1656
	local listTop = maxTop - math.floor(slack * 0.45) -- 1657
	local btnX = marginX -- 1658
	local btnW = w - marginX * 2 -- 1659
	local boxes = {} -- 1660
	local i = 0 -- 1661
	do -- 1661
		i = 0 -- 1662
		while i < #items do -- 1662
			boxes[#boxes + 1] = Rect(btnX, listTop - (i + 1) * btnH - i * itemGap, btnW, btnH) -- 1663
			i = i + 1 -- 1662
		end -- 1662
	end -- 1662
	local titleModalOpen = self.titleConfirmNewGame or self.titleTutorialPrompt -- 1666
	if not titleModalOpen then -- 1666
		local prevTitleSel = self.selected -- 1668
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1669
		if self.selected ~= prevTitleSel then -- 1669
			self:emitSound("hover") -- 1671
		end -- 1671
	end -- 1671
	do -- 1671
		i = 0 -- 1675
		while i < #items do -- 1675
			local box = boxes[i + 1] -- 1676
			local active = not titleModalOpen and self.selected == i -- 1677
			local cy = box.y + btnH * 0.5 -- 1678
			if active then -- 1678
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1680
				drawSilkRibbon( -- 1681
					uiDraw, -- 1681
					uiArt, -- 1681
					"title_rib_p_" .. tostring(i), -- 1681
					cx, -- 1681
					cy, -- 1681
					btnW + 20, -- 1681
					btnH - 4, -- 1681
					PALETTE.rougeSoft, -- 1681
					0.52 * breathe, -- 1681
					0 -- 1681
				) -- 1681
				drawHairline( -- 1682
					uiInkDraw, -- 1682
					uiArt, -- 1682
					"title_rib_line_p_" .. tostring(i), -- 1682
					cx, -- 1682
					box.y + 5, -- 1682
					btnW - 60, -- 1682
					PALETTE.silkLine, -- 1682
					0.42 * breathe, -- 1682
					false, -- 1682
					2 -- 1682
				) -- 1682
				drawBlossomDot( -- 1683
					uiInkDraw, -- 1683
					uiArt, -- 1683
					"title_dot_p_" .. tostring(i), -- 1683
					box.x + 28, -- 1683
					cy, -- 1683
					15, -- 1683
					PALETTE.rouge, -- 1683
					0.96, -- 1683
					4 -- 1683
				) -- 1683
				fillRadialGlow( -- 1684
					uiGlow, -- 1684
					box.x + 28, -- 1684
					cy, -- 1684
					22, -- 1684
					16, -- 1684
					toColor(PALETTE.rouge, 28 * breathe), -- 1684
					Color(182, 58, 56, 0), -- 1684
					10 -- 1684
				) -- 1684
			else -- 1684
				drawBlossomDot( -- 1686
					uiInkDraw, -- 1686
					uiArt, -- 1686
					"title_dot_p_" .. tostring(i), -- 1686
					box.x + 28, -- 1686
					cy, -- 1686
					8, -- 1686
					PALETTE.silkDim, -- 1686
					0.4, -- 1686
					3 -- 1686
				) -- 1686
			end -- 1686
			texts:put( -- 1688
				"md", -- 1689
				items[i + 1].zh, -- 1690
				box.x + 54, -- 1691
				cy, -- 1692
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1693
				0, -- 1694
				0.5, -- 1695
				"Left", -- 1696
				active and 4 or 2.6, -- 1697
				active and 1 or 0.88, -- 1698
				0.1 -- 1699
			) -- 1699
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1699
				texts:put( -- 1702
					"xs", -- 1703
					"· " .. self.sessionLabel, -- 1704
					box.x + btnW - 18, -- 1705
					cy, -- 1706
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1707
					1, -- 1708
					0.5, -- 1709
					"Right", -- 1710
					1.2, -- 1711
					active and 0.92 or 0.72, -- 1712
					0.08 -- 1713
				) -- 1713
			end -- 1713
			i = i + 1 -- 1675
		end -- 1675
	end -- 1675
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1718
	local badgeW = math.min(150, w * 0.28) -- 1719
	local badgeH = math.floor(badgeW * 54 / 168 + 0.5) -- 1720
	texts:put( -- 1721
		"xs", -- 1722
		fitVisualText(titleHint, w - marginX * 2 - badgeW - 24, 15), -- 1723
		marginX, -- 1724
		footerY, -- 1725
		toColor(PALETTE.textDim), -- 1726
		0, -- 1727
		0.5, -- 1728
		"Left", -- 1729
		1.2, -- 1730
		0.88, -- 1731
		0.08 -- 1732
	) -- 1732
	uiArt:tryPlace( -- 1735
		"brand_team_badge", -- 1735
		"title_team_badge", -- 1735
		w - marginX - badgeW * 0.5, -- 1735
		footerY, -- 1735
		badgeW, -- 1735
		badgeH, -- 1735
		{opacity = 0.92, layer = 3} -- 1735
	) -- 1735
	if self.titleConfirmNewGame then -- 1735
		local dlgRes = self:drawConfirmDialog( -- 1740
			frame, -- 1741
			uiDraw, -- 1742
			uiInkDraw, -- 1743
			uiArt, -- 1744
			texts, -- 1745
			w, -- 1746
			h, -- 1747
			"开启新旅程", -- 1748
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 1749
			"确认开始", -- 1750
			"取消返回", -- 1751
			self.titleConfirmSel, -- 1752
			function(sel) -- 1753
				self.titleConfirmSel = sel -- 1754
			end -- 1753
		) -- 1753
		if dlgRes == "confirm" then -- 1753
			self.titleConfirmNewGame = false -- 1758
			self:emitSound("start") -- 1759
			self:resetInput() -- 1760
			return {type = "start"} -- 1761
		end -- 1761
		if dlgRes == "cancel" then -- 1761
			self.titleConfirmNewGame = false -- 1764
			self:emitSound("back") -- 1765
			self:resetInput() -- 1766
		end -- 1766
		return {type = "none"} -- 1768
	end -- 1768
	if self.titleTutorialPrompt then -- 1768
		return self:drawFirstStartTutorialPrompt( -- 1772
			frame, -- 1772
			input, -- 1772
			uiDraw, -- 1772
			uiInkDraw, -- 1772
			uiArt, -- 1772
			uiGlow, -- 1772
			texts, -- 1772
			w, -- 1772
			h -- 1772
		) -- 1772
	end -- 1772
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1775
	if hit >= 0 or frame.keys.confirm then -- 1775
		local idx = hit >= 0 and hit or self.selected -- 1777
		local id = items[idx + 1].id -- 1778
		if id == "continue" then -- 1778
			self:emitSound("start") -- 1779
			return {type = "continue"} -- 1779
		end -- 1779
		if id == "start" then -- 1779
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1779
				self.titleConfirmNewGame = true -- 1782
				self.titleConfirmSel = 1 -- 1783
				self:emitSound("confirm") -- 1784
				self:resetInput() -- 1785
				return {type = "none"} -- 1786
			end -- 1786
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then -- 1786
				self.titleTutorialPrompt = true -- 1789
				self.titleTutorialSel = 0 -- 1790
				self:emitSound("confirm") -- 1791
				self:resetInput() -- 1792
				return {type = "none"} -- 1793
			end -- 1793
			self:emitSound("start") -- 1795
			return {type = "start"} -- 1796
		end -- 1796
		if id == "chapters" then -- 1796
			self:emitSound("confirm") -- 1798
			return {type = "openChapters"} -- 1798
		end -- 1798
		if id == "saves" then -- 1798
			self:openSaves(false) -- 1800
			self:emitSound("confirm") -- 1801
			return {type = "openSaves"} -- 1802
		end -- 1802
		if id == "settings" then -- 1802
			self:openSettings() -- 1805
			self:emitSound("confirm") -- 1806
			return {type = "openSettings"} -- 1807
		end -- 1807
		if id == "quit" then -- 1807
			self:emitSound("back") -- 1809
			return {type = "quit"} -- 1809
		end -- 1809
		self.tutorialBook:reset(frame.mode) -- 1810
		self.controlsTab = self.tutorialBook.modeTab -- 1811
		self.controlsTabManual = false -- 1812
		self:emitSound("confirm") -- 1813
		return {type = "openControls"} -- 1814
	end -- 1814
	return {type = "none"} -- 1816
end -- 1549
function MenuRenderer.prototype.drawFirstStartTutorialPrompt(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1820
	if frame.back or frame.rightClick then -- 1820
		self.titleTutorialPrompt = false -- 1832
		self:emitSound("back") -- 1833
		self:resetInput() -- 1834
		return {type = "none"} -- 1835
	end -- 1835
	local portrait = isPortraitCanvas(w, h) -- 1837
	local dlgW = portrait and w - math.max( -- 1838
		48, -- 1839
		math.min( -- 1839
			120, -- 1839
			math.max(frame.safe.left, frame.safe.right) * 2 -- 1839
		) -- 1839
	) or math.min(620, w - 96) -- 1839
	local dlgH = portrait and 384 or 278 -- 1841
	local dlgX = (w - dlgW) * 0.5 -- 1842
	local dlgY = (h - dlgH) * 0.5 -- 1843
	local btnW = portrait and dlgW - 48 or dlgW - 88 -- 1844
	local btnH = portrait and 52 or 40 -- 1845
	local btnGap = portrait and 12 or 10 -- 1846
	local btnX = portrait and dlgX + 24 or dlgX + 44 -- 1847
	local firstBtnY = portrait and dlgY + 30 + (btnH + btnGap) * 2 or dlgY + 124 -- 1848
	local boxes = { -- 1849
		Rect(btnX, firstBtnY, btnW, btnH), -- 1850
		Rect(btnX, firstBtnY - (btnH + btnGap), btnW, btnH), -- 1851
		Rect(btnX, firstBtnY - (btnH + btnGap) * 2, btnW, btnH) -- 1852
	} -- 1852
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1855
	local cur = self.titleTutorialSel -- 1856
	if frame.click and hit >= 0 then -- 1856
		cur = hit -- 1858
	elseif frame.keys.up or frame.keys.left or frame.wheelY > 0.25 then -- 1858
		cur = (cur + 2) % 3 -- 1860
	elseif frame.keys.down or frame.keys.right or frame.wheelY < -0.25 then -- 1860
		cur = (cur + 1) % 3 -- 1862
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1862
		cur = hit -- 1864
	end -- 1864
	if cur ~= self.titleTutorialSel then -- 1864
		self.titleTutorialSel = cur -- 1867
		self:emitSound("hover") -- 1868
	end -- 1868
	uiDraw:drawRect( -- 1871
		Rect(0, 0, w, h), -- 1871
		Color(6, 8, 14, 194) -- 1871
	) -- 1871
	uiDraw:drawRect( -- 1872
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1872
		Color(14, 18, 28, 246) -- 1872
	) -- 1872
	drawFiligreeCorners( -- 1873
		uiInkDraw, -- 1873
		uiArt, -- 1873
		"tut_prompt_frame", -- 1873
		dlgX, -- 1873
		dlgY, -- 1873
		dlgW, -- 1873
		dlgH, -- 1873
		PALETTE.amberCore, -- 1873
		0.85, -- 1873
		28, -- 1873
		true, -- 1873
		5 -- 1873
	) -- 1873
	local promptTitle = portrait and "初次启程 · 先熟悉操控？" or "初次启程 · 先熟悉操控与玩法？" -- 1874
	texts:put( -- 1875
		"lg", -- 1875
		promptTitle, -- 1875
		w * 0.5, -- 1875
		dlgY + dlgH - (portrait and 48 or 38), -- 1875
		toColor(PALETTE.textBright), -- 1875
		0.5, -- 1875
		0.5, -- 1875
		"Center", -- 1875
		2.2, -- 1875
		0.98, -- 1875
		0.1 -- 1875
	) -- 1875
	drawHairline( -- 1876
		uiInkDraw, -- 1876
		uiArt, -- 1876
		"tut_prompt_div", -- 1876
		w * 0.5, -- 1876
		dlgY + dlgH - (portrait and 76 or 64), -- 1876
		dlgW - 88, -- 1876
		PALETTE.silkDim, -- 1876
		0.58, -- 1876
		true, -- 1876
		4 -- 1876
	) -- 1876
	if portrait then -- 1876
		texts:put( -- 1878
			"xs", -- 1878
			"实战演练约 1 分钟，不留存档", -- 1878
			w * 0.5, -- 1878
			dlgY + dlgH - 104, -- 1878
			toColor(PALETTE.textMid), -- 1878
			0.5, -- 1878
			0.5, -- 1878
			"Center", -- 1878
			0.5, -- 1878
			0.92, -- 1878
			0.08 -- 1878
		) -- 1878
		texts:put( -- 1879
			"xs", -- 1879
			"随时可在标题页「新手教程」重看", -- 1879
			w * 0.5, -- 1879
			dlgY + dlgH - 126, -- 1879
			toColor(PALETTE.textDim), -- 1879
			0.5, -- 1879
			0.5, -- 1879
			"Center", -- 1879
			0.5, -- 1879
			0.86, -- 1879
			0.08 -- 1879
		) -- 1879
	else -- 1879
		texts:put( -- 1881
			"xs", -- 1881
			"实战演练约 1 分钟，不留存档；随时可在标题页「新手教程」重看。", -- 1881
			w * 0.5, -- 1881
			dlgY + dlgH - 86, -- 1881
			toColor(PALETTE.textMid), -- 1881
			0.5, -- 1881
			0.5, -- 1881
			"Center", -- 1881
			0.5, -- 1881
			0.92, -- 1881
			0.08 -- 1881
		) -- 1881
	end -- 1881
	local options = {{label = "进入新手演练（1 分钟上手 · 推荐）", accent = PALETTE.rouge, primary = true}, {label = "先看 4 页动态图解", accent = PALETTE.amberCore}, {label = "直接进入正篇", accent = PALETTE.silkLine}} -- 1884
	local bi = 0 -- 1889
	do -- 1889
		bi = 0 -- 1890
		while bi < 3 do -- 1890
			local bx = boxes[bi + 1] -- 1891
			local opt = options[bi + 1] -- 1892
			local isSel = cur == bi -- 1893
			if isSel and opt.primary then -- 1893
				fillRadialGlow( -- 1895
					uiGlow, -- 1895
					bx.x + bx.width * 0.5, -- 1895
					bx.y + bx.height * 0.5, -- 1895
					bx.width * 0.48, -- 1895
					28, -- 1895
					toColor(PALETTE.rouge, 52), -- 1895
					Color(182, 58, 56, 0), -- 1895
					12 -- 1895
				) -- 1895
			end -- 1895
			local fillCol = isSel and (opt.primary and toColor(PALETTE.rougeSoft, 210) or Color(28, 36, 52, 224)) or Color(18, 22, 32, 175) -- 1897
			uiInkDraw:drawRect( -- 1900
				bx, -- 1900
				fillCol, -- 1900
				isSel and 1.3 or 0.85, -- 1900
				toColor(isSel and opt.accent or PALETTE.silkDim, isSel and 235 or 140) -- 1900
			) -- 1900
			texts:put( -- 1901
				"sm", -- 1902
				opt.label, -- 1903
				bx.x + bx.width * 0.5, -- 1904
				bx.y + bx.height * 0.5, -- 1905
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 1906
				0.5, -- 1907
				0.5, -- 1908
				"Center", -- 1909
				1.4, -- 1910
				isSel and 1 or 0.86, -- 1911
				0.08 -- 1912
			) -- 1912
			bi = bi + 1 -- 1890
		end -- 1890
	end -- 1890
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1890
		self.titleTutorialPrompt = false -- 1917
		input.settings.tutorialPrompted = true -- 1918
		saveControlSettings(input.settings) -- 1919
		self:resetInput() -- 1920
		if cur == 0 then -- 1920
			self:emitSound("start") -- 1922
			return {type = "startTutorial"} -- 1923
		end -- 1923
		if cur == 1 then -- 1923
			self.tutorialBook:reset(frame.mode) -- 1926
			self.controlsTab = self.tutorialBook.modeTab -- 1927
			self.controlsTabManual = false -- 1928
			self:emitSound("confirm") -- 1929
			return {type = "openControls"} -- 1930
		end -- 1930
		self:emitSound("start") -- 1932
		return {type = "start"} -- 1933
	end -- 1933
	return {type = "none"} -- 1935
end -- 1820
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected, subMessage) -- 1939
	if frame.back or frame.rightClick then -- 1939
		return "cancel" -- 1956
	end -- 1956
	local hasSub = subMessage ~= nil and subMessage ~= "" -- 1958
	local portrait = isPortraitCanvas(w, h) -- 1959
	local dlgW = portrait and w - math.max( -- 1960
		48, -- 1961
		math.min( -- 1961
			120, -- 1961
			math.max(frame.safe.left, frame.safe.right) * 2 -- 1961
		) -- 1961
	) or math.min(540, w - 120) -- 1961
	local dlgH = portrait and (hasSub and 328 or 292) or (hasSub and 248 or 224) -- 1963
	local dlgX = (w - dlgW) * 0.5 -- 1964
	local dlgY = (h - dlgH) * 0.5 -- 1965
	local btnW = portrait and dlgW - 56 or 166 -- 1966
	local btnH = portrait and 52 or 40 -- 1967
	local btnGap = portrait and 12 or 28 -- 1968
	local btnY = portrait and dlgY + 26 or dlgY + 28 -- 1969
	local btn0X = portrait and dlgX + 28 or w * 0.5 - btnW - btnGap * 0.5 -- 1970
	local btn1X = portrait and dlgX + 28 or w * 0.5 + btnGap * 0.5 -- 1971
	local btn0Y = portrait and btnY + btnH + btnGap or btnY -- 1973
	local boxes = { -- 1974
		Rect(btn0X, btn0Y, btnW, btnH), -- 1974
		Rect(btn1X, btnY, btnW, btnH) -- 1974
	} -- 1974
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1976
	local cur = selected -- 1977
	if frame.click and hit >= 0 then -- 1977
		cur = hit -- 1979
	elseif frame.keys.left or frame.keys.up then -- 1979
		cur = 0 -- 1981
	elseif frame.keys.right or frame.keys.down then -- 1981
		cur = 1 -- 1983
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1983
		cur = hit -- 1985
	end -- 1985
	if cur ~= selected then -- 1985
		setSelected(cur) -- 1988
		self:emitSound("hover") -- 1989
	end -- 1989
	uiDraw:drawRect( -- 1992
		Rect(0, 0, w, h), -- 1992
		Color(6, 8, 14, 186) -- 1992
	) -- 1992
	uiDraw:drawRect( -- 1993
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1993
		Color(14, 17, 26, 244) -- 1993
	) -- 1993
	drawFiligreeCorners( -- 1994
		uiInkDraw, -- 1994
		uiArt, -- 1994
		"confirm_dlg_frame", -- 1994
		dlgX, -- 1994
		dlgY, -- 1994
		dlgW, -- 1994
		dlgH, -- 1994
		PALETTE.silkLine, -- 1994
		0.85, -- 1994
		28, -- 1994
		true, -- 1994
		5 -- 1994
	) -- 1994
	local headY = portrait and dlgY + dlgH - 52 or dlgY + dlgH - 44 -- 1995
	texts:put( -- 1996
		portrait and "lg" or "lg", -- 1996
		heading, -- 1996
		w * 0.5, -- 1996
		headY, -- 1996
		toColor(PALETTE.textBright), -- 1996
		0.5, -- 1996
		0.5, -- 1996
		"Center", -- 1996
		portrait and 1.6 or 3, -- 1996
		0.98, -- 1996
		0.1 -- 1996
	) -- 1996
	drawHairline( -- 1997
		uiInkDraw, -- 1997
		uiArt, -- 1997
		"confirm_dlg_div", -- 1997
		w * 0.5, -- 1997
		headY - 28, -- 1997
		dlgW - 84, -- 1997
		PALETTE.silkDim, -- 1997
		0.56, -- 1997
		true, -- 1997
		4 -- 1997
	) -- 1997
	if hasSub then -- 1997
		if portrait then -- 1997
			local msgWrap = wrapBlock(message, dlgW - 56, 18, 0.8) -- 2000
			local mi = 0 -- 2001
			do -- 2001
				mi = 0 -- 2002
				while mi < #msgWrap.lines do -- 2002
					texts:put( -- 2003
						"sm", -- 2003
						msgWrap.lines[mi + 1], -- 2003
						w * 0.5, -- 2003
						headY - 56 - mi * 23, -- 2003
						toColor(PALETTE.textBright), -- 2003
						0.5, -- 2003
						0.5, -- 2003
						"Center", -- 2003
						0.8, -- 2003
						0.96, -- 2003
						0.08 -- 2003
					) -- 2003
					mi = mi + 1 -- 2002
				end -- 2002
			end -- 2002
			local subWrap = wrapBlock(subMessage, dlgW - 56, 15, 0.6) -- 2005
			local subStartY = headY - 56 - #msgWrap.lines * 23 - 6 -- 2006
			do -- 2006
				mi = 0 -- 2007
				while mi < #subWrap.lines do -- 2007
					texts:put( -- 2008
						"xs", -- 2008
						subWrap.lines[mi + 1], -- 2008
						w * 0.5, -- 2008
						subStartY - mi * 19, -- 2008
						toColor(PALETTE.textDim), -- 2008
						0.5, -- 2008
						0.5, -- 2008
						"Center", -- 2008
						0.6, -- 2008
						0.9, -- 2008
						0.08 -- 2008
					) -- 2008
					mi = mi + 1 -- 2007
				end -- 2007
			end -- 2007
		else -- 2007
			texts:put( -- 2011
				"sm", -- 2011
				message, -- 2011
				w * 0.5, -- 2011
				dlgY + dlgH - 104, -- 2011
				toColor(PALETTE.textBright), -- 2011
				0.5, -- 2011
				0.5, -- 2011
				"Center", -- 2011
				0.8, -- 2011
				0.96, -- 2011
				0.08 -- 2011
			) -- 2011
			texts:put( -- 2012
				"xs", -- 2012
				subMessage, -- 2012
				w * 0.5, -- 2012
				dlgY + dlgH - 136, -- 2012
				toColor(PALETTE.textDim), -- 2012
				0.5, -- 2012
				0.5, -- 2012
				"Center", -- 2012
				0.6, -- 2012
				0.9, -- 2012
				0.08 -- 2012
			) -- 2012
		end -- 2012
	else -- 2012
		if portrait then -- 2012
			local msgWrap = wrapBlock(message, dlgW - 56, 18, 0.8) -- 2016
			local startY = headY - (#msgWrap.lines > 1 and 58 or 66) -- 2017
			local mi = 0 -- 2018
			do -- 2018
				mi = 0 -- 2019
				while mi < #msgWrap.lines do -- 2019
					texts:put( -- 2020
						"sm", -- 2020
						msgWrap.lines[mi + 1], -- 2020
						w * 0.5, -- 2020
						startY - mi * 24, -- 2020
						toColor(PALETTE.textBright), -- 2020
						0.5, -- 2020
						0.5, -- 2020
						"Center", -- 2020
						0.8, -- 2020
						0.94, -- 2020
						0.08 -- 2020
					) -- 2020
					mi = mi + 1 -- 2019
				end -- 2019
			end -- 2019
		else -- 2019
			texts:put( -- 2023
				"sm", -- 2023
				message, -- 2023
				w * 0.5, -- 2023
				dlgY + dlgH - 110, -- 2023
				toColor(PALETTE.textMid), -- 2023
				0.5, -- 2023
				0.5, -- 2023
				"Center", -- 2023
				0.8, -- 2023
				0.94, -- 2023
				0.08 -- 2023
			) -- 2023
		end -- 2023
	end -- 2023
	local labels = {confirmLabel, cancelLabel} -- 2027
	local bi = 0 -- 2028
	do -- 2028
		bi = 0 -- 2029
		while bi < 2 do -- 2029
			local bx = boxes[bi + 1] -- 2030
			local isSel = cur == bi -- 2031
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 2032
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 2035
			uiInkDraw:drawRect( -- 2038
				bx, -- 2038
				fillCol, -- 2038
				1.1, -- 2038
				toColor(borderCol, isSel and 235 or 145) -- 2038
			) -- 2038
			texts:put( -- 2039
				"sm", -- 2040
				labels[bi + 1], -- 2041
				bx.x + bx.width * 0.5, -- 2042
				bx.y + bx.height * 0.5, -- 2043
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 2044
				0.5, -- 2045
				0.5, -- 2046
				"Center", -- 2047
				2, -- 2048
				isSel and 1 or 0.84, -- 2049
				0.08 -- 2050
			) -- 2050
			bi = bi + 1 -- 2029
		end -- 2029
	end -- 2029
	if frame.click and hit >= 0 or frame.keys.confirm then -- 2029
		return cur == 0 and "confirm" or "cancel" -- 2055
	end -- 2055
	return "none" -- 2057
end -- 1939
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 2060
	local label = "仍要返回标题" -- 2064
	if action.type == "quit" then -- 2064
		label = "仍要退出" -- 2065
	end -- 2065
	if action.type == "jump" then -- 2065
		label = "仍要进入章节" -- 2066
	end -- 2066
	local decision = self:drawConfirmDialog( -- 2067
		frame, -- 2068
		uiDraw, -- 2068
		uiInkDraw, -- 2068
		uiArt, -- 2068
		texts, -- 2068
		w, -- 2068
		h, -- 2068
		"自动存档失败", -- 2069
		"现在离开会丢失上次存档后的进度。", -- 2069
		label, -- 2069
		"留在游戏", -- 2069
		self.unsavedExitSel, -- 2070
		function(sel) -- 2070
			self.unsavedExitSel = sel -- 2070
		end -- 2070
	) -- 2070
	if decision ~= "none" then -- 2070
		self.unsavedExit = nil -- 2073
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 2074
		self:resetInput() -- 2075
	end -- 2075
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 2077
end -- 2060
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 2081
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 2093
	if #self.saveSlots == 0 then -- 2093
		self:refreshSaveSlots() -- 2095
	end -- 2095
	local slots = self.saveSlots -- 2097
	if self.saveSelected >= #slots then -- 2097
		self.saveSelected = 0 -- 2099
	end -- 2099
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 2099
		self:emitSound("back") -- 2103
		return backAction -- 2104
	end -- 2104
	uiDraw:drawRect( -- 2107
		Rect(0, 0, w, h), -- 2107
		Color(10, 12, 19, 208) -- 2107
	) -- 2107
	local target = getActiveTarget() -- 2109
	local ____opt_8 = getReleaseConfig() -- 2109
	local isPortableSave = (____opt_8 and ____opt_8.saveLayout) == "portable" -- 2110
	local portrait = isPortraitCanvas(w, h) -- 2111
	local pfr = computePortraitFrame(w, h, frame.safe) -- 2112
	local marginX = portrait and pfr.marginX or math.max( -- 2113
		96, -- 2113
		56 + math.max(frame.safe.left, frame.safe.right) -- 2113
	) -- 2113
	local topHeadY = portrait and pfr.topY or h - 58 - frame.safe.top * 0.35 -- 2114
	texts:put( -- 2115
		"lg", -- 2115
		fromPause and "存取档案" or "读取存档", -- 2115
		marginX, -- 2115
		topHeadY, -- 2115
		toColor(PALETTE.textBright), -- 2115
		0, -- 2115
		0.5, -- 2115
		"Left", -- 2115
		4, -- 2115
		0.98, -- 2115
		0.1 -- 2115
	) -- 2115
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or (isPortableSave and "便携目录 saves/ · 支持自动存档与三处独立槽位" or "本机存档 · 支持自动存档与三处独立槽位") -- 2116
	if portrait then -- 2116
		texts:put( -- 2122
			"xs", -- 2122
			subDesc, -- 2122
			marginX, -- 2122
			topHeadY - 28, -- 2122
			toColor(PALETTE.amberCore), -- 2122
			0, -- 2122
			0.5, -- 2122
			"Left", -- 2122
			1.2, -- 2122
			0.86, -- 2122
			0.08 -- 2122
		) -- 2122
	else -- 2122
		texts:put( -- 2124
			"xs", -- 2124
			subDesc, -- 2124
			marginX + 168, -- 2124
			topHeadY - 2, -- 2124
			toColor(PALETTE.amberCore), -- 2124
			0, -- 2124
			0.5, -- 2124
			"Left", -- 2124
			1.2, -- 2124
			0.86, -- 2124
			0.08 -- 2124
		) -- 2124
	end -- 2124
	drawHairline( -- 2126
		uiInkDraw, -- 2126
		uiArt, -- 2126
		"saves_top_line", -- 2126
		w * 0.5, -- 2126
		topHeadY - (portrait and 48 or 30), -- 2126
		w - marginX * 2, -- 2126
		PALETTE.silkDim, -- 2126
		0.6, -- 2126
		true, -- 2126
		2 -- 2126
	) -- 2126
	local panelW = portrait and w - marginX * 2 or math.min(880, w - marginX * 2) -- 2128
	local panelX = (w - panelW) * 0.5 -- 2129
	local cardGap = portrait and 14 or 16 -- 2130
	local footerBase = portrait and pfr.bottomY + 10 or 38 + frame.safe.bottom * 0.45 -- 2131
	local listTop = portrait and topHeadY - 66 or topHeadY - 58 -- 2132
	local listBottom = portrait and footerBase + 72 or 0 -- 2133
	local cardH = 92 -- 2134
	if portrait then -- 2134
		local avail = math.max(#slots * 104, listTop - listBottom) -- 2136
		cardH = math.max( -- 2137
			104, -- 2137
			math.min( -- 2137
				168, -- 2137
				math.floor((avail - cardGap * (#slots - 1)) / math.max(1, #slots)) -- 2137
			) -- 2137
		) -- 2137
	end -- 2137
	local cardsTotalH = #slots * cardH + math.max(0, #slots - 1) * cardGap -- 2139
	local cardsSlack = portrait and math.max(0, listTop - listBottom - cardsTotalH) or 0 -- 2140
	local firstTop = listTop - math.floor(cardsSlack * 0.5) -- 2141
	local cardBoxes = {} -- 2142
	local i = 0 -- 2143
	do -- 2143
		i = 0 -- 2144
		while i < #slots do -- 2144
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 2145
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 2146
			i = i + 1 -- 2144
		end -- 2144
	end -- 2144
	local function actionsForSlot(slot) -- 2149
		local acts = {} -- 2150
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 2150
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 2152
		end -- 2152
		if slot.exists then -- 2152
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 2155
		end -- 2155
		if slot.status ~= "missing" then -- 2155
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 2158
		end -- 2158
		return acts -- 2160
	end -- 2149
	if self.saveConfirmKind == "" then -- 2149
		local prevSel = self.saveSelected -- 2164
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 2165
		if self.saveSelected ~= prevSel then -- 2165
			self.saveActionSelected = 0 -- 2167
			self:emitSound("hover") -- 2168
		end -- 2168
	end -- 2168
	local function slotTitleOf(id) -- 2172
		if id == "auto" then -- 2172
			return "自动存档" -- 2173
		end -- 2173
		if id == 1 then -- 2173
			return "档案一" -- 2174
		end -- 2174
		if id == 2 then -- 2174
			return "档案二" -- 2175
		end -- 2175
		return "档案三" -- 2176
	end -- 2172
	local activeActionBoxes = {} -- 2179
	local activeActions = {} -- 2180
	do -- 2180
		i = 0 -- 2182
		while i < #slots do -- 2182
			local slot = slots[i + 1] -- 2183
			local box = cardBoxes[i + 1] -- 2184
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 2185
			local acts = actionsForSlot(slot) -- 2186
			if self.saveSelected == i then -- 2186
				activeActions = acts -- 2188
				if self.saveActionSelected >= #acts then -- 2188
					self.saveActionSelected = 0 -- 2190
				end -- 2190
			end -- 2190
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 2194
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 2195
			uiInkDraw:drawRect( -- 2196
				box, -- 2196
				cardBg, -- 2196
				active and 1.3 or 0.8, -- 2196
				toColor(cardBorder, active and 225 or 120) -- 2196
			) -- 2196
			local touchBtn = frame.mode == "touch" -- 2198
			local portraitBtnH = math.max( -- 2199
				32, -- 2199
				math.min( -- 2199
					touchBtn and 44 or 36, -- 2199
					math.floor(cardH * 0.28 + 0.5) -- 2199
				) -- 2199
			) -- 2199
			local portraitActY = box.y + 8 -- 2200
			local portraitTitleY = box.y + cardH - math.floor(cardH * 0.26 + 0.5) -- 2201
			local portraitPartsY = portrait and portraitActY + portraitBtnH + 14 or box.y + 26 -- 2202
			local dotY = portrait and portraitTitleY or box.y + box.height - 28 -- 2203
			if active then -- 2203
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 2205
				drawSilkRibbon( -- 2206
					uiDraw, -- 2206
					uiArt, -- 2206
					"save_rib_" .. tostring(i), -- 2206
					panelX + panelW * 0.5, -- 2206
					box.y + box.height * 0.5, -- 2206
					panelW + 10, -- 2206
					box.height - 6, -- 2206
					PALETTE.rougeSoft, -- 2206
					0.24 * breathe, -- 2206
					0 -- 2206
				) -- 2206
				drawBlossomDot( -- 2207
					uiInkDraw, -- 2207
					uiArt, -- 2207
					"save_dot_" .. tostring(i), -- 2207
					box.x + 22, -- 2207
					dotY, -- 2207
					13, -- 2207
					PALETTE.rouge, -- 2207
					0.96, -- 2207
					4 -- 2207
				) -- 2207
				fillRadialGlow( -- 2208
					uiGlow, -- 2208
					box.x + 22, -- 2208
					dotY, -- 2208
					18, -- 2208
					14, -- 2208
					toColor(PALETTE.rouge, 24 * breathe), -- 2208
					Color(182, 58, 56, 0), -- 2208
					10 -- 2208
				) -- 2208
			else -- 2208
				drawBlossomDot( -- 2210
					uiInkDraw, -- 2210
					uiArt, -- 2210
					"save_dot_" .. tostring(i), -- 2210
					box.x + 22, -- 2210
					dotY, -- 2210
					7, -- 2210
					PALETTE.silkDim, -- 2210
					0.48, -- 2210
					3 -- 2210
				) -- 2210
			end -- 2210
			local titleX = box.x + 44 -- 2213
			local titleY = portrait and portraitTitleY or box.y + box.height - 28 -- 2214
			local tagX = portrait and box.x + math.min(170, panelW * 0.36) or titleX + 118 -- 2215
			texts:put( -- 2216
				"md", -- 2216
				slotTitleOf(slot.id), -- 2216
				titleX, -- 2216
				titleY, -- 2216
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2216
				0, -- 2216
				0.5, -- 2216
				"Left", -- 2216
				2.2, -- 2216
				active and 1 or 0.88, -- 2216
				0.08 -- 2216
			) -- 2216
			if slot.exists then -- 2216
				local rt = themeOf(slot.roomKey) -- 2219
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 2220
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 2221
				texts:put( -- 2222
					"sm", -- 2222
					chapTag, -- 2222
					tagX, -- 2222
					titleY, -- 2222
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 2222
					0, -- 2222
					0.5, -- 2222
					"Left", -- 2222
					1.4, -- 2222
					0.94, -- 2222
					0.08 -- 2222
				) -- 2222
				local parts = {} -- 2224
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 2225
				local dur = formatPlayDuration(slot.playSeconds) -- 2226
				if dur ~= "" then -- 2226
					parts[#parts + 1] = "时长 " .. dur -- 2228
				end -- 2228
				local savedStr = formatSavedAt(slot.savedAt) -- 2230
				if savedStr ~= "" then -- 2230
					parts[#parts + 1] = "保存于 " .. savedStr -- 2232
				end -- 2232
				if slot.recovered then -- 2232
					parts[#parts + 1] = "备份恢复" -- 2235
				end -- 2235
				local partsStr = table.concat(parts, "   ·   ") -- 2237
				texts:put( -- 2238
					"xs", -- 2238
					portrait and fitVisualText(partsStr, panelW - 88, 15) or partsStr, -- 2238
					titleX, -- 2238
					portraitPartsY, -- 2238
					toColor(PALETTE.textDim), -- 2238
					0, -- 2238
					0.5, -- 2238
					"Left", -- 2238
					0.8, -- 2238
					0.88, -- 2238
					0.08 -- 2238
				) -- 2238
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 2238
				texts:put( -- 2240
					"sm", -- 2240
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 2240
					tagX, -- 2240
					titleY, -- 2240
					toColor(PALETTE.rouge), -- 2240
					0, -- 2240
					0.5, -- 2240
					"Left", -- 2240
					1.4, -- 2240
					0.94, -- 2240
					0.08 -- 2240
				) -- 2240
				texts:put( -- 2241
					"xs", -- 2241
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 2241
					titleX, -- 2241
					portraitPartsY, -- 2241
					toColor(PALETTE.textDim), -- 2241
					0, -- 2241
					0.5, -- 2241
					"Left", -- 2241
					0.8, -- 2241
					0.82, -- 2241
					0.08 -- 2241
				) -- 2241
			else -- 2241
				texts:put( -- 2243
					"sm", -- 2243
					"空档", -- 2243
					tagX, -- 2243
					titleY, -- 2243
					toColor(PALETTE.textDim), -- 2243
					0, -- 2243
					0.5, -- 2243
					"Left", -- 2243
					1.4, -- 2243
					0.72, -- 2243
					0.08 -- 2243
				) -- 2243
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and (portrait and "轻触下方「存入此档」保存当前进度" or "轻触右侧「存入此档」保存当前进度") or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. (portrait and " 或点下方「存入此档」保存进度" or " 或点右侧「存入此档」保存进度") or (portrait and "按回车或点击下方「存入此档」保存当前进度" or "按回车或点击右侧「存入此档」保存当前进度"))) or "游玩中可在暂歇菜单手动保存") -- 2244
				texts:put( -- 2253
					"xs", -- 2253
					emptyTip, -- 2253
					titleX, -- 2253
					portraitPartsY, -- 2253
					toColor(PALETTE.textDim), -- 2253
					0, -- 2253
					0.5, -- 2253
					"Left", -- 2253
					0.8, -- 2253
					0.7, -- 2253
					0.08 -- 2253
				) -- 2253
			end -- 2253
			local btnW = touchBtn and 102 or 88 -- 2257
			local btnH = touchBtn and 38 or 30 -- 2258
			local btnGap = touchBtn and 10 or 8 -- 2259
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 2260
			local actStartX = portrait and box.x + math.floor(panelW * 0.04 + 0.5) or box.x + box.width - 18 - totalActW -- 2261
			local actY = portrait and portraitActY or box.y + (box.height - btnH) * 0.5 -- 2264
			local portraitColW = math.floor((panelW - math.floor(panelW * 0.08 + 0.5) - 20) / 3) -- 2265
			local rowBtnBoxes = {} -- 2266
			local ai = 0 -- 2267
			do -- 2267
				ai = 0 -- 2268
				while ai < #acts do -- 2268
					local bx = Rect(portrait and actStartX + ai * (portraitColW + 10) or actStartX + ai * (btnW + btnGap), actY, portrait and portraitColW or btnW, portrait and portraitBtnH or btnH) -- 2269
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 2275
					local btnFocused = active and self.saveActionSelected == ai -- 2276
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 2277
					local highlight = btnFocused or btnHover -- 2278
					local isDel = acts[ai + 1].id == "delete" -- 2279
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 2280
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 2283
					uiInkDraw:drawRect( -- 2286
						bx, -- 2286
						bg, -- 2286
						1, -- 2286
						toColor(bd, highlight and 235 or 135) -- 2286
					) -- 2286
					texts:put( -- 2287
						"xs", -- 2288
						acts[ai + 1].zh, -- 2289
						bx.x + bx.width * 0.5, -- 2290
						bx.y + bx.height * 0.5, -- 2291
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 2292
						0.5, -- 2293
						0.5, -- 2294
						"Center", -- 2295
						0.8, -- 2296
						highlight and 1 or 0.86, -- 2297
						0.08 -- 2298
					) -- 2298
					ai = ai + 1 -- 2268
				end -- 2268
			end -- 2268
			if self.saveSelected == i then -- 2268
				activeActionBoxes = rowBtnBoxes -- 2302
			end -- 2302
			i = i + 1 -- 2182
		end -- 2182
	end -- 2182
	local backX = marginX -- 2306
	local backY = portrait and footerBase or 38 + frame.safe.bottom * 0.45 -- 2307
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 2308
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 2309
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 2310
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 2313
	drawSilkKeycap( -- 2314
		uiInkDraw, -- 2314
		texts, -- 2314
		backX, -- 2314
		backY + 4, -- 2314
		savesKeyW, -- 2314
		24, -- 2314
		savesBackKey, -- 2314
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 2314
		0.92, -- 2314
		backHover -- 2314
	) -- 2314
	texts:put( -- 2315
		"sm", -- 2315
		fromPause and "返回暂停" or "返回标题", -- 2315
		backX + savesKeyW + 12, -- 2315
		backY + 16, -- 2315
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 2315
		0, -- 2315
		0.5, -- 2315
		"Left", -- 2315
		1.8, -- 2315
		0.9, -- 2315
		0.08 -- 2315
	) -- 2315
	local savesRightHint = frame.mode == "touch" and (portrait and "轻触槽位或下方按钮操作" or "轻触槽位或右侧按钮操作") or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 2316
	if portrait then -- 2316
		texts:put( -- 2323
			"xs", -- 2323
			savesRightHint, -- 2323
			marginX, -- 2323
			backY + 46, -- 2323
			toColor(PALETTE.textDim), -- 2323
			0, -- 2323
			0.5, -- 2323
			"Left", -- 2323
			1.2, -- 2323
			0.78, -- 2323
			0.08 -- 2323
		) -- 2323
	else -- 2323
		texts:put( -- 2325
			"xs", -- 2325
			savesRightHint, -- 2325
			w - marginX, -- 2325
			backY + 16, -- 2325
			toColor(PALETTE.textDim), -- 2325
			1, -- 2325
			0.5, -- 2325
			"Right", -- 2325
			1.2, -- 2325
			0.78, -- 2325
			0.08 -- 2325
		) -- 2325
	end -- 2325
	if self.saveConfirmKind ~= "" then -- 2325
		local isDel = self.saveConfirmKind == "delete" -- 2329
		local dlgRes = self:drawConfirmDialog( -- 2330
			frame, -- 2331
			uiDraw, -- 2332
			uiInkDraw, -- 2333
			uiArt, -- 2334
			texts, -- 2335
			w, -- 2336
			h, -- 2337
			isDel and "删除存档" or "覆盖存档", -- 2338
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 2339
			isDel and "确认删除" or "确认覆盖", -- 2342
			"取消", -- 2343
			self.saveConfirmSel, -- 2344
			function(sel) -- 2345
				self.saveConfirmSel = sel -- 2346
			end -- 2345
		) -- 2345
		if dlgRes == "confirm" then -- 2345
			local kind = self.saveConfirmKind -- 2350
			local slotId = self.saveConfirmSlot -- 2351
			self.saveConfirmKind = "" -- 2352
			self:resetInput() -- 2353
			self:emitSound(kind == "delete" and "back" or "confirm") -- 2354
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 2355
		end -- 2355
		if dlgRes == "cancel" then -- 2355
			self.saveConfirmKind = "" -- 2358
			self:emitSound("back") -- 2359
			self:resetInput() -- 2360
		end -- 2360
		return {type = "none"} -- 2362
	end -- 2362
	if frame.click and backHover then -- 2362
		self:emitSound("back") -- 2366
		return backAction -- 2367
	end -- 2367
	if #activeActions > 0 then -- 2367
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 2371
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 2371
			self.saveActionSelected = hitAct -- 2373
			self:emitSound("hover") -- 2374
		end -- 2374
		if frame.keys.left then -- 2374
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 2377
			self:emitSound("hover") -- 2378
		elseif frame.keys.right then -- 2378
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 2380
			self:emitSound("hover") -- 2381
		end -- 2381
		local triggerIdx = -1 -- 2384
		if frame.click and hitAct >= 0 then -- 2384
			self.saveActionSelected = hitAct -- 2386
			triggerIdx = hitAct -- 2387
		elseif frame.keys.confirm then -- 2387
			triggerIdx = self.saveActionSelected -- 2389
		end -- 2389
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 2389
			local chosen = activeActions[triggerIdx + 1] -- 2393
			local slot = slots[self.saveSelected + 1] -- 2394
			if chosen.id == "load" then -- 2394
				self:emitSound("start") -- 2396
				self:resetInput() -- 2397
				return {type = "loadSlot", slot = slot.id} -- 2398
			end -- 2398
			if chosen.id == "save" then -- 2398
				if slot.status ~= "missing" then -- 2398
					self.saveConfirmKind = "overwrite" -- 2402
					self.saveConfirmSlot = slot.id -- 2403
					self.saveConfirmSel = 1 -- 2404
					self:emitSound("confirm") -- 2405
					self:resetInput() -- 2406
					return {type = "none"} -- 2407
				end -- 2407
				self:emitSound("confirm") -- 2409
				self:resetInput() -- 2410
				return {type = "saveSlot", slot = slot.id} -- 2411
			end -- 2411
			if chosen.id == "delete" then -- 2411
				self.saveConfirmKind = "delete" -- 2414
				self.saveConfirmSlot = slot.id -- 2415
				self.saveConfirmSel = 1 -- 2416
				self:emitSound("confirm") -- 2417
				self:resetInput() -- 2418
				return {type = "none"} -- 2419
			end -- 2419
		end -- 2419
	end -- 2419
	return {type = "none"} -- 2424
end -- 2081
function MenuRenderer.prototype.navigateChapter(self, cur, keys) -- 2427
	local entry = CHAPTERS[cur + 1] -- 2428
	if entry == nil then -- 2428
		return 0 -- 2430
	end -- 2430
	if keys.left then -- 2430
		if cur == COMMON_START then -- 2430
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 2430
				return MUSEUM_CHAPTER_IDX -- 2435
			end -- 2435
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 2437
		end -- 2437
		if cur == SOLDIER_START or cur == CHILD_START then -- 2437
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 2440
		end -- 2440
		if cur == MUSEUM_CHAPTER_IDX then -- 2440
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 2443
		end -- 2443
		return math.max(0, cur - 1) -- 2445
	end -- 2445
	if keys.right then -- 2445
		if cur == GATE_CHAPTER_IDX then -- 2445
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 2445
				return CHILD_START -- 2450
			end -- 2450
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 2452
		end -- 2452
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 2452
			self.lastEndingSelected = cur -- 2455
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 2456
		end -- 2456
		if cur == MUSEUM_CHAPTER_IDX then -- 2456
			return COMMON_START -- 2459
		end -- 2459
		return math.min(#CHAPTERS - 1, cur + 1) -- 2461
	end -- 2461
	if keys.down then -- 2461
		if entry.track == "common" then -- 2461
			local next = nearestOnTrack("soldier", entry.col) -- 2465
			return next >= 0 and next or cur -- 2466
		end -- 2466
		if entry.track == "soldier" then -- 2466
			local next = nearestOnTrack("child", entry.col) -- 2469
			return next >= 0 and next or cur -- 2470
		end -- 2470
		if entry.track == "extra" and CHILD_END_IDX >= 0 then -- 2470
			return CHILD_END_IDX -- 2473
		end -- 2473
		return cur -- 2475
	end -- 2475
	if keys.up then -- 2475
		if entry.track == "child" then -- 2475
			local next = nearestOnTrack("soldier", entry.col) -- 2479
			return next >= 0 and next or cur -- 2480
		end -- 2480
		if entry.track == "soldier" then -- 2480
			local next = nearestOnTrack("common", entry.col) -- 2483
			return next >= 0 and next or cur -- 2484
		end -- 2484
		if entry.track == "extra" and SOLDIER_END_IDX >= 0 then -- 2484
			return SOLDIER_END_IDX -- 2487
		end -- 2487
		return cur -- 2489
	end -- 2489
	return cur -- 2491
end -- 2427
function MenuRenderer.prototype.navigateChapterPortrait(self, cur, keys) -- 2495
	local entry = CHAPTERS[cur + 1] -- 2496
	if entry == nil then -- 2496
		return 0 -- 2498
	end -- 2498
	if keys.up then -- 2498
		if cur == COMMON_START then -- 2498
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 2498
				return MUSEUM_CHAPTER_IDX -- 2503
			end -- 2503
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 2505
		end -- 2505
		if cur == SOLDIER_START or cur == CHILD_START then -- 2505
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 2508
		end -- 2508
		if cur == MUSEUM_CHAPTER_IDX then -- 2508
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 2511
		end -- 2511
		return math.max(0, cur - 1) -- 2513
	end -- 2513
	if keys.down then -- 2513
		if cur == GATE_CHAPTER_IDX then -- 2513
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 2513
				return CHILD_START -- 2518
			end -- 2518
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 2520
		end -- 2520
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 2520
			self.lastEndingSelected = cur -- 2523
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 2524
		end -- 2524
		if cur == MUSEUM_CHAPTER_IDX then -- 2524
			return COMMON_START -- 2527
		end -- 2527
		return math.min(#CHAPTERS - 1, cur + 1) -- 2529
	end -- 2529
	if keys.right and entry.track == "soldier" then -- 2529
		local next = nearestOnTrack("child", entry.col) -- 2532
		return next >= 0 and next or cur -- 2533
	end -- 2533
	if keys.left and entry.track == "child" then -- 2533
		local next = nearestOnTrack("soldier", entry.col) -- 2536
		return next >= 0 and next or cur -- 2537
	end -- 2537
	return cur -- 2539
end -- 2495
function MenuRenderer.prototype.isSessionChapter(self, entry) -- 2542
	if not self.hasSession or self.sessionRoomKey == "" or entry.room.key ~= self.sessionRoomKey then -- 2542
		return false -- 2544
	end -- 2544
	if entry.zoneIdx ~= nil and entry.zoneIdx ~= 0 then -- 2544
		return false -- 2547
	end -- 2547
	if entry.route == nil then -- 2547
		return true -- 2550
	end -- 2550
	if self.sessionRoute == "" then -- 2550
		return entry.route == "child" -- 2553
	end -- 2553
	return entry.route == self.sessionRoute -- 2555
end -- 2542
function MenuRenderer.prototype.isEntryCleared(self, entry) -- 2558
	if entry.isMuseum then -- 2558
		return self.archiveMuseumSeen -- 2560
	end -- 2560
	if entry.isEnding and entry.route == "soldier" then -- 2560
		return self.archiveSoldierCleared -- 2563
	end -- 2563
	if entry.isEnding and entry.route == "child" then -- 2563
		return self.archiveChildCleared -- 2566
	end -- 2566
	return false -- 2568
end -- 2558
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2571
	if isPortraitCanvas(w, h) then -- 2571
		return self:drawChaptersPortrait( -- 2582
			frame, -- 2582
			uiDraw, -- 2582
			uiInkDraw, -- 2582
			uiArt, -- 2582
			uiGlow, -- 2582
			texts, -- 2582
			w, -- 2582
			h -- 2582
		) -- 2582
	end -- 2582
	if self.chapterMuseumConfirm then -- 2582
		local museumEntry = CHAPTERS[self.chapterSelected + 1] -- 2585
		if museumEntry == nil or not museumEntry.isMuseum then -- 2585
			self.chapterMuseumConfirm = false -- 2587
		else -- 2587
			local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2589
			local hiddenMsg = bothCleared and "这是隐藏关卡，是否直接进入体验？" or "这是双结局隐藏关卡，是否直接进入体验？" -- 2590
			local hiddenSub = bothCleared and "也可从正式序章旧井触发 · 章节试玩不写入正式档案" or "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案" -- 2593
			local dlgRes = self:drawConfirmDialog( -- 2596
				frame, -- 2597
				uiDraw, -- 2598
				uiInkDraw, -- 2599
				uiArt, -- 2600
				texts, -- 2601
				w, -- 2602
				h, -- 2603
				"进入隐藏关卡", -- 2604
				hiddenMsg, -- 2605
				"进入隐藏关", -- 2606
				"暂不进入", -- 2607
				self.chapterMuseumConfirmSel, -- 2608
				function(sel) -- 2609
					self.chapterMuseumConfirmSel = sel -- 2610
				end, -- 2609
				hiddenSub -- 2612
			) -- 2612
			if dlgRes == "confirm" then -- 2612
				self.chapterMuseumConfirm = false -- 2615
				self:emitSound("start") -- 2616
				self:resetInput() -- 2617
				return {type = "jump", roomIndex = museumEntry.roomIndex, route = museumEntry.route} -- 2618
			end -- 2618
			if dlgRes == "cancel" then -- 2618
				self.chapterMuseumConfirm = false -- 2625
				self:emitSound("back") -- 2626
				self:resetInput() -- 2627
			end -- 2627
			return {type = "none"} -- 2629
		end -- 2629
	end -- 2629
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 2633
	if frame.back or frame.rightClick then -- 2633
		self:emitSound("back") -- 2635
		return back -- 2636
	end -- 2636
	local layout = computeChapterLayout(w, h, frame.safe) -- 2639
	local stationBoxes = {} -- 2640
	local s = 0 -- 2641
	do -- 2641
		s = 0 -- 2642
		while s < #layout.stations do -- 2642
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 2643
			s = s + 1 -- 2642
		end -- 2642
	end -- 2642
	local prevSelected = self.chapterSelected -- 2646
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 2647
	local keys = frame.keys -- 2648
	if frame.click and hitStation >= 0 then -- 2648
		self.chapterSelected = hitStation -- 2650
	elseif keys.left or keys.right or keys.up or keys.down then -- 2650
		self.chapterSelected = self:navigateChapterPortrait(self.chapterSelected, keys) -- 2652
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 2652
		local step = frame.wheelY > 0.1 and -1 or 1 -- 2654
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 2655
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 2655
		self.chapterSelected = hitStation -- 2657
	end -- 2657
	if self.chapterSelected ~= prevSelected then -- 2657
		local ____opt_10 = CHAPTERS[self.chapterSelected + 1] -- 2657
		if ____opt_10 and ____opt_10.isEnding then -- 2657
			self.lastEndingSelected = self.chapterSelected -- 2661
		end -- 2661
		self:emitSound("hover") -- 2663
	end -- 2663
	uiDraw:drawRect( -- 2666
		Rect(0, 0, w, h), -- 2666
		Color(10, 12, 19, 206) -- 2666
	) -- 2666
	local marginX = layout.marginX -- 2668
	local topHeadY = h - 54 - frame.safe.top * 0.35 -- 2669
	texts:put( -- 2670
		"banner", -- 2670
		"选择章节", -- 2670
		marginX, -- 2670
		topHeadY, -- 2670
		toColor(PALETTE.textBright), -- 2670
		0, -- 2670
		0.5, -- 2670
		"Left", -- 2670
		4.5, -- 2670
		0.96, -- 2670
		0.1 -- 2670
	) -- 2670
	local badgeW = 114 -- 2673
	local badgeH = 24 -- 2674
	local badgeGap = 10 -- 2675
	local badgeY = topHeadY - 14 -- 2676
	local lampBadgeX = w - marginX - badgeW -- 2677
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 2678
	local function drawEndingBadge(bx, label, cleared, col) -- 2679
		uiInkDraw:drawRect( -- 2680
			Rect(bx, badgeY, badgeW, badgeH), -- 2681
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 2682
			cleared and 1.1 or 0.7, -- 2683
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 2684
		) -- 2684
		local dotX = bx + 14 -- 2686
		local dotY = badgeY + badgeH * 0.5 -- 2687
		if cleared then -- 2687
			drawDiamond( -- 2689
				uiInkDraw, -- 2689
				dotX, -- 2689
				dotY, -- 2689
				4.5, -- 2689
				toColor(col, 240) -- 2689
			) -- 2689
		else -- 2689
			drawDiamond( -- 2691
				uiInkDraw, -- 2691
				dotX, -- 2691
				dotY, -- 2691
				4.2, -- 2691
				Color(0, 0, 0, 0), -- 2691
				1, -- 2691
				toColor(PALETTE.silkDim, 140) -- 2691
			) -- 2691
		end -- 2691
		texts:put( -- 2693
			"xs", -- 2694
			label, -- 2695
			bx + 26, -- 2696
			dotY, -- 2697
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 2698
			0, -- 2699
			0.5, -- 2700
			"Left", -- 2701
			1, -- 2702
			cleared and 0.96 or 0.72, -- 2703
			0.08 -- 2704
		) -- 2704
	end -- 2679
	drawEndingBadge(reunionBadgeX, "团圆结局", self.archiveSoldierCleared, PALETTE.cyan) -- 2707
	drawEndingBadge(lampBadgeX, "留灯结局", self.archiveChildCleared, PALETTE.amber) -- 2708
	drawHairline( -- 2710
		uiInkDraw, -- 2710
		uiArt, -- 2710
		"chap_top_line", -- 2710
		w * 0.5, -- 2710
		topHeadY - 30, -- 2710
		w - marginX * 2, -- 2710
		PALETTE.silkDim, -- 2710
		0.58, -- 2710
		true, -- 2710
		2 -- 2710
	) -- 2710
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 2712
	local activeRoom = activeEntry.room -- 2713
	local theme = themeOf(activeRoom.key) -- 2714
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 2715
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 2716
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 2717
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 2718
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2719
	local museumHidden = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 2720
	local visualTag = "3D 实景" -- 2721
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 2722
	local winX = layout.winX -- 2732
	local winY = layout.winY -- 2733
	local winW = layout.winW -- 2734
	local winH = layout.winH -- 2735
	local winBox = Rect(winX, winY, winW, winH) -- 2736
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 2737
	uiArt:tryPlace( -- 2739
		"ink_frame_mask", -- 2739
		"chap_win_shadow", -- 2739
		winX + winW * 0.5, -- 2739
		winY + winH * 0.5, -- 2739
		winW + 38, -- 2739
		winH + 30, -- 2739
		{ -- 2739
			color = toColor(PALETTE.inkVoid), -- 2740
			opacity = 0.88, -- 2740
			layer = -2 -- 2740
		} -- 2740
	) -- 2740
	fillVGradRect( -- 2743
		uiDraw, -- 2743
		winX + 4, -- 2743
		winY + 4, -- 2743
		winW - 8, -- 2743
		winH - 8, -- 2743
		toColor(theme.skyHorizon, 232), -- 2743
		toColor(theme.skyTop, 244) -- 2743
	) -- 2743
	fillRadialGlow( -- 2744
		uiGlow, -- 2744
		winX + winW * 0.68, -- 2744
		winY + winH * 0.58, -- 2744
		winW * 0.45, -- 2744
		winH * 0.42, -- 2744
		toColor(trackAccent, museumHidden and 38 or 62), -- 2744
		Color(0, 0, 0, 0), -- 2744
		16 -- 2744
	) -- 2744
	drawMistCurve( -- 2745
		uiArt, -- 2745
		"chap_win_mist", -- 2745
		winX + winW * 0.5, -- 2745
		winY + winH * 0.36, -- 2745
		winW - 24, -- 2745
		winH * 0.46, -- 2745
		trackAccent, -- 2745
		museumHidden and 0.16 or 0.28, -- 2745
		0 -- 2745
	) -- 2745
	uiDraw:drawPolygon( -- 2747
		{ -- 2747
			Vec2(winX + 4, winY + 4), -- 2748
			Vec2(winX + 4, winY + winH * 0.36), -- 2749
			Vec2(winX + winW * 0.24, winY + winH * 0.46), -- 2750
			Vec2(winX + winW * 0.52, winY + winH * 0.31), -- 2751
			Vec2(winX + winW * 0.78, winY + winH * 0.52), -- 2752
			Vec2(winX + winW - 4, winY + winH * 0.4), -- 2753
			Vec2(winX + winW - 4, winY + 4) -- 2754
		}, -- 2754
		Color(10, 13, 21, 198) -- 2755
	) -- 2755
	texts:put( -- 2756
		"lg", -- 2757
		activeEntry.shortNameOverride or activeTitleZh, -- 2758
		winX + winW * 0.5, -- 2759
		winY + winH * 0.54, -- 2760
		toColor(PALETTE.textBright, museumHidden and 175 or 235), -- 2761
		0.5, -- 2762
		0.5, -- 2763
		"Center", -- 2764
		4, -- 2765
		0.96, -- 2766
		0.12 -- 2767
	) -- 2767
	fillVGradRect( -- 2769
		uiInkDraw, -- 2769
		winX, -- 2769
		winY, -- 2769
		winW, -- 2769
		56, -- 2769
		Color(10, 12, 19, 210), -- 2769
		Color(10, 12, 19, 0) -- 2769
	) -- 2769
	fillVGradRect( -- 2770
		uiInkDraw, -- 2770
		winX, -- 2770
		winY + winH - 42, -- 2770
		winW, -- 2770
		42, -- 2770
		Color(10, 12, 19, 0), -- 2770
		Color(10, 12, 19, 155) -- 2770
	) -- 2770
	fillHGradRect( -- 2771
		uiInkDraw, -- 2771
		winX, -- 2771
		winY, -- 2771
		30, -- 2771
		winH, -- 2771
		Color(10, 12, 19, 130), -- 2771
		Color(10, 12, 19, 0) -- 2771
	) -- 2771
	fillHGradRect( -- 2772
		uiInkDraw, -- 2772
		winX + winW - 30, -- 2772
		winY, -- 2772
		30, -- 2772
		winH, -- 2772
		Color(10, 12, 19, 0), -- 2772
		Color(10, 12, 19, 130) -- 2772
	) -- 2772
	drawFiligreeCorners( -- 2773
		uiInkDraw, -- 2773
		uiArt, -- 2773
		"chap_win_frame", -- 2773
		winX, -- 2773
		winY, -- 2773
		winW, -- 2773
		winH, -- 2773
		winHover and PALETTE.textBright or trackAccent, -- 2773
		winHover and 0.92 or 0.72, -- 2773
		30, -- 2773
		true, -- 2773
		3 -- 2773
	) -- 2773
	texts:put( -- 2775
		"xs", -- 2776
		((((activeEntry.actCodeOverride or theme.actCode) .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 2777
		winX + 18, -- 2778
		winY + 20, -- 2779
		toColor(PALETTE.amberCore), -- 2780
		0, -- 2781
		0.5, -- 2782
		"Left", -- 2783
		1.4, -- 2784
		0.94, -- 2785
		0.08 -- 2786
	) -- 2786
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 2790
	local isCleared = self:isEntryCleared(activeEntry) -- 2791
	local winStatusLabel = "" -- 2792
	local winStatusCol = PALETTE.silkLine -- 2793
	if isCurrentSess then -- 2793
		winStatusLabel = "当前存档" -- 2795
		winStatusCol = PALETTE.cyanCore -- 2796
	elseif museumHidden then -- 2796
		winStatusLabel = bothCleared and "旧井可启" or "隐藏关卡" -- 2798
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 2799
	elseif isCleared then -- 2799
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 2801
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 2802
	end -- 2802
	if winStatusLabel ~= "" then -- 2802
		local stW = math.max( -- 2805
			76, -- 2805
			visualTextWidth(winStatusLabel, 15) + 22 -- 2805
		) -- 2805
		local stX = winX + winW - stW - 14 -- 2806
		local stY = winY + winH - 34 -- 2807
		uiInkDraw:drawRect( -- 2808
			Rect(stX, stY, stW, 22), -- 2808
			Color(12, 16, 24, 210), -- 2808
			0.9, -- 2808
			toColor(winStatusCol, 200) -- 2808
		) -- 2808
		texts:put( -- 2809
			"xs", -- 2809
			winStatusLabel, -- 2809
			stX + stW * 0.5, -- 2809
			stY + 11, -- 2809
			toColor(winStatusCol), -- 2809
			0.5, -- 2809
			0.5, -- 2809
			"Center", -- 2809
			1, -- 2809
			0.96, -- 2809
			0.06 -- 2809
		) -- 2809
	end -- 2809
	local infoX = winX + winW + 36 -- 2812
	local infoW = math.max(260, w - marginX - infoX) -- 2813
	local infoCenterY = winY + winH * 0.5 -- 2814
	drawMistCurve( -- 2815
		uiArt, -- 2815
		"chap_info_mist", -- 2815
		infoX + infoW * 0.5, -- 2815
		infoCenterY + 34, -- 2815
		math.min(440, infoW + 20), -- 2815
		82, -- 2815
		trackAccent, -- 2815
		0.22, -- 2815
		-1 -- 2815
	) -- 2815
	local volTagY = winY + winH - 16 -- 2817
	texts:put( -- 2818
		"xs", -- 2818
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 2818
		infoX, -- 2818
		volTagY, -- 2818
		toColor(trackAccent), -- 2818
		0, -- 2818
		0.5, -- 2818
		"Left", -- 2818
		2, -- 2818
		0.95, -- 2818
		0.08 -- 2818
	) -- 2818
	local sep = " · " -- 2821
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 2822
	local titleY = winY + winH - 60 -- 2823
	if sIdx > 0 then -- 2823
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 2825
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 2826
		local xlLW = visualTextWidth(leftPart, 44) -- 2827
		local xlRW = visualTextWidth(rightPart, 44) -- 2828
		local useXl = xlLW + xlRW + 40 <= infoW -- 2829
		local titleBucket = useXl and "xl" or "lg" -- 2830
		local lw = useXl and xlLW or visualTextWidth(leftPart, 28) -- 2831
		local dotGap = useXl and 18 or 13 -- 2832
		texts:put( -- 2833
			titleBucket, -- 2833
			leftPart, -- 2833
			infoX, -- 2833
			titleY, -- 2833
			toColor(PALETTE.textBright), -- 2833
			0, -- 2833
			0.5, -- 2833
			"Left", -- 2833
			useXl and 1.8 or 1.4, -- 2833
			1, -- 2833
			0.1 -- 2833
		) -- 2833
		drawBlossomDot( -- 2834
			uiInkDraw, -- 2834
			uiArt, -- 2834
			"chap_title_dot", -- 2834
			infoX + lw + dotGap, -- 2834
			titleY - 1, -- 2834
			useXl and 11 or 8, -- 2834
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 2834
			0.92, -- 2834
			4 -- 2834
		) -- 2834
		texts:put( -- 2835
			titleBucket, -- 2835
			rightPart, -- 2835
			infoX + lw + dotGap * 2, -- 2835
			titleY, -- 2835
			toColor(PALETTE.textBright), -- 2835
			0, -- 2835
			0.5, -- 2835
			"Left", -- 2835
			useXl and 1.8 or 1.4, -- 2835
			1, -- 2835
			0.1 -- 2835
		) -- 2835
	else -- 2835
		local useXl = visualTextWidth(activeTitleZh, 44) <= infoW -- 2837
		texts:put( -- 2838
			useXl and "xl" or "lg", -- 2838
			activeTitleZh, -- 2838
			infoX, -- 2838
			titleY, -- 2838
			toColor(PALETTE.textBright), -- 2838
			0, -- 2838
			0.5, -- 2838
			"Left", -- 2838
			1.8, -- 2838
			1, -- 2838
			0.1 -- 2838
		) -- 2838
	end -- 2838
	local divY = titleY - 30 -- 2841
	drawHairline( -- 2842
		uiInkDraw, -- 2842
		uiArt, -- 2842
		"chap_info_line", -- 2842
		infoX + math.min(210, infoW * 0.5), -- 2842
		divY, -- 2842
		math.min(420, infoW), -- 2842
		PALETTE.silkDim, -- 2842
		0.56, -- 2842
		false, -- 2842
		2 -- 2842
	) -- 2842
	local whisperY = divY - 24 -- 2844
	local displayWhisper = museumHidden and (bothCleared and "双结局已成，序章旧井微光已现，亦可由此入关。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 2845
	texts:put( -- 2848
		"sm", -- 2848
		displayWhisper, -- 2848
		infoX, -- 2848
		whisperY, -- 2848
		toColor(PALETTE.textMid), -- 2848
		0, -- 2848
		0.5, -- 2848
		"Left", -- 2848
		0.6, -- 2848
		0.95, -- 2848
		0.08 -- 2848
	) -- 2848
	local ruleY = whisperY - 28 -- 2850
	local ruleText = activeEntry.ruleHint or "" -- 2851
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 2852
	if activeEntry.isMuseum then -- 2852
		if self.archiveMuseumSeen then -- 2852
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 2861
			ruleCol = PALETTE.emerald -- 2862
		elseif bothCleared then -- 2862
			ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。" -- 2864
			ruleCol = PALETTE.amber -- 2865
		else -- 2865
			ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。" -- 2867
			ruleCol = PALETTE.amberDim -- 2868
		end -- 2868
	end -- 2868
	if ruleText ~= "" then -- 2868
		texts:put( -- 2872
			"xs", -- 2872
			ruleText, -- 2872
			infoX, -- 2872
			ruleY, -- 2872
			toColor(ruleCol), -- 2872
			0, -- 2872
			0.5, -- 2872
			"Left", -- 2872
			0.4, -- 2872
			0.94, -- 2872
			0.08 -- 2872
		) -- 2872
	end -- 2872
	local presetClicked = false -- 2876
	local isGateHub = activeEntry.isHub == true -- 2877
	local goY = winY + 8 -- 2878
	local goH = 40 -- 2879
	if isGateHub then -- 2879
		local presetY = goY + goH + 14 -- 2881
		local presetH = 28 -- 2882
		local lblW = 70 -- 2883
		local pillGap = 10 -- 2884
		local keyHintW = frame.mode == "touch" and 0 or 72 -- 2885
		local pillW = math.min( -- 2886
			186, -- 2886
			math.max( -- 2886
				132, -- 2886
				math.floor((infoW - lblW - pillGap * 2 - keyHintW) / 2) -- 2886
			) -- 2886
		) -- 2886
		local pill0X = infoX + lblW + 6 -- 2887
		local pill1X = pill0X + pillW + pillGap -- 2888
		local pillBoxes = { -- 2889
			Rect(pill0X, presetY, pillW, presetH), -- 2889
			Rect(pill1X, presetY, pillW, presetH) -- 2889
		} -- 2889
		if frame.prevTab or frame.nextTab then -- 2889
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 2892
			self:emitSound("toggle") -- 2893
		end -- 2893
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 2895
		if hitPreset >= 0 then -- 2895
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 2897
			if self.gatePreviewPreset ~= nextPreset then -- 2897
				self.gatePreviewPreset = nextPreset -- 2899
				self:emitSound("toggle") -- 2900
			end -- 2900
			presetClicked = true -- 2902
		end -- 2902
		texts:put( -- 2905
			"xs", -- 2905
			"起手血量", -- 2905
			infoX, -- 2905
			presetY + presetH * 0.5, -- 2905
			toColor(PALETTE.textMid), -- 2905
			0, -- 2905
			0.5, -- 2905
			"Left", -- 2905
			0.8, -- 2905
			0.9, -- 2905
			0.08 -- 2905
		) -- 2905
		local function drawPresetPill(box, label, selected, col) -- 2907
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 2908
			uiInkDraw:drawRect( -- 2909
				box, -- 2910
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 2911
				selected and 1.3 or 0.8, -- 2912
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 2913
			) -- 2913
			texts:put( -- 2915
				"xs", -- 2916
				label, -- 2917
				box.x + box.width * 0.5, -- 2918
				box.y + box.height * 0.5, -- 2919
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 2920
				0.5, -- 2921
				0.5, -- 2922
				"Center", -- 2923
				0.6, -- 2924
				selected and 1 or 0.8, -- 2925
				0.08 -- 2926
			) -- 2926
		end -- 2907
		drawPresetPill(pillBoxes[1], "满血 5/5 · 双人线", self.gatePreviewPreset == "full", PALETTE.cyan) -- 2929
		drawPresetPill(pillBoxes[2], "负伤 3/5 · 小满线", self.gatePreviewPreset == "injured", PALETTE.amber) -- 2930
		if frame.mode ~= "touch" and pill1X + pillW + 64 <= infoX + infoW then -- 2930
			local toggleHint = frame.mode == "gamepad" and "LB/RB" or "Q/E 切换" -- 2932
			texts:put( -- 2933
				"xs", -- 2933
				toggleHint, -- 2933
				pill1X + pillW + 10, -- 2933
				presetY + presetH * 0.5, -- 2933
				toColor(PALETTE.textDim), -- 2933
				0, -- 2933
				0.5, -- 2933
				"Left", -- 2933
				0.6, -- 2933
				0.72, -- 2933
				0.06 -- 2933
			) -- 2933
		end -- 2933
	end -- 2933
	local goX = infoX -- 2937
	local goW = museumHidden and 228 or 206 -- 2938
	local goBox = Rect(goX, goY, goW, goH) -- 2939
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 2940
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2941
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 2942
	local goLabel = museumHidden and "进入隐藏关" or (activeEntry.isMuseum and "重温西厅" or "入此卷章") -- 2943
	local goRibbonW = museumHidden and 260 or 238 -- 2944
	local goRibbonX = goX + (museumHidden and 112 or 100) -- 2945
	local goLineW = museumHidden and 206 or 184 -- 2946
	local goLineX = goX + (museumHidden and 102 or 90) -- 2947
	local goTagX = goX + (museumHidden and 168 or 152) -- 2948
	local goDotCol = museumHidden and PALETTE.amber or PALETTE.rouge -- 2949
	local goRibCol = museumHidden and (goHover and PALETTE.amber or PALETTE.amberDim) or (goHover and PALETTE.rouge or PALETTE.rougeSoft) -- 2950
	drawSilkRibbon( -- 2953
		uiDraw, -- 2953
		uiArt, -- 2953
		"chap_go_rib", -- 2953
		goRibbonX, -- 2953
		goY + goH * 0.5, -- 2953
		goRibbonW, -- 2953
		38, -- 2953
		goRibCol, -- 2953
		(goHover and 0.68 or 0.46) * breathe, -- 2953
		0 -- 2953
	) -- 2953
	drawHairline( -- 2954
		uiInkDraw, -- 2954
		uiArt, -- 2954
		"chap_go_line", -- 2954
		goLineX, -- 2954
		goY + 3, -- 2954
		goLineW, -- 2954
		PALETTE.silkLine, -- 2954
		goHover and 0.68 or 0.4, -- 2954
		false, -- 2954
		2 -- 2954
	) -- 2954
	drawBlossomDot( -- 2955
		uiInkDraw, -- 2955
		uiArt, -- 2955
		"chap_go_dot", -- 2955
		goX + 14, -- 2955
		goY + goH * 0.5, -- 2955
		14, -- 2955
		goDotCol, -- 2955
		0.96, -- 2955
		4 -- 2955
	) -- 2955
	texts:put( -- 2956
		"md", -- 2956
		goLabel, -- 2956
		goX + 34, -- 2956
		goY + goH * 0.5, -- 2956
		toColor(PALETTE.textBright), -- 2956
		0, -- 2956
		0.5, -- 2956
		"Left", -- 2956
		3.4, -- 2956
		1, -- 2956
		0.1 -- 2956
	) -- 2956
	texts:put( -- 2957
		"xs", -- 2957
		chapConfirmTag, -- 2957
		goTagX, -- 2957
		goY + goH * 0.5, -- 2957
		toColor(PALETTE.textDim), -- 2957
		0, -- 2957
		0.5, -- 2957
		"Left", -- 2957
		1, -- 2957
		0.82, -- 2957
		0.08 -- 2957
	) -- 2957
	local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 2958
	if goX + goW + 170 <= infoX + infoW then -- 2958
		texts:put( -- 2962
			"xs", -- 2962
			previewHint, -- 2962
			goX + goW + 18, -- 2962
			goY + goH * 0.5, -- 2962
			toColor(PALETTE.textDim), -- 2962
			0, -- 2962
			0.5, -- 2962
			"Left", -- 2962
			0.6, -- 2962
			0.78, -- 2962
			0.08 -- 2962
		) -- 2962
	end -- 2962
	local veilCenterY = layout.veilY + layout.veilH * 0.5 -- 2966
	drawSilkVeil( -- 2967
		uiDraw, -- 2967
		uiArt, -- 2967
		"chap_track_veil", -- 2967
		w * 0.5, -- 2967
		veilCenterY, -- 2967
		w - marginX * 1.1, -- 2967
		layout.veilH, -- 2967
		PALETTE.inkWash, -- 2967
		0.78, -- 2967
		-2 -- 2967
	) -- 2967
	drawHairline( -- 2968
		uiInkDraw, -- 2968
		uiArt, -- 2968
		"chap_map_top", -- 2968
		w * 0.5, -- 2968
		layout.veilY + layout.veilH - 1, -- 2968
		w - marginX * 1.4, -- 2968
		PALETTE.silkDim, -- 2968
		0.28, -- 2968
		false, -- 2968
		1 -- 2968
	) -- 2968
	drawHairline( -- 2969
		uiInkDraw, -- 2969
		uiArt, -- 2969
		"chap_map_bot", -- 2969
		w * 0.5, -- 2969
		layout.veilY + 1, -- 2969
		w - marginX * 1.4, -- 2969
		PALETTE.silkDim, -- 2969
		0.28, -- 2969
		false, -- 2969
		1 -- 2969
	) -- 2969
	local row0Y = layout.rowY[1] -- 2971
	local row1Y = layout.rowY[2] -- 2972
	local row2Y = layout.rowY[3] -- 2973
	local spineX = layout.spineX -- 2974
	local trackX0 = layout.trackX0 -- 2975
	local trackX1 = layout.trackX1 -- 2976
	local conduitY = layout.conduitY -- 2977
	local soldierHighlight = activeEntry.track == "soldier" or isGateHub and self.gatePreviewPreset == "full" -- 2979
	local childHighlight = activeEntry.track == "child" or isGateHub and self.gatePreviewPreset == "injured" -- 2980
	local commonAlpha = activeEntry.track == "common" and 195 or 135 -- 2981
	local soldierAlpha = soldierHighlight and 225 or 125 -- 2982
	local childAlpha = childHighlight and 225 or 125 -- 2983
	local forkAlpha = isGateHub and 225 or 165 -- 2984
	local function drawTrackHeader(y, title, sub, col, bright) -- 2987
		uiInkDraw:drawRect( -- 2988
			Rect(layout.headerX, y - 16, 3, 32), -- 2989
			toColor(col, bright and 235 or 135) -- 2990
		) -- 2990
		texts:put( -- 2992
			"sm", -- 2992
			title, -- 2992
			layout.headerX + 12, -- 2992
			y + 7, -- 2992
			toColor(bright and PALETTE.textBright or col), -- 2992
			0, -- 2992
			0.5, -- 2992
			"Left", -- 2992
			1.4, -- 2992
			bright and 0.98 or 0.84, -- 2992
			0.08 -- 2992
		) -- 2992
		texts:put( -- 2993
			"xs", -- 2993
			sub, -- 2993
			layout.headerX + 12, -- 2993
			y - 12, -- 2993
			toColor(bright and col or PALETTE.textDim), -- 2993
			0, -- 2993
			0.5, -- 2993
			"Left", -- 2993
			0.4, -- 2993
			bright and 0.94 or 0.78, -- 2993
			0.08 -- 2993
		) -- 2993
	end -- 2987
	drawTrackHeader( -- 2995
		row0Y, -- 2995
		"共通篇", -- 2995
		"3D 实景 · 血量继承", -- 2995
		PALETTE.silkLine, -- 2995
		activeEntry.track == "common" -- 2995
	) -- 2995
	drawTrackHeader( -- 2996
		row1Y, -- 2996
		"双人同行线", -- 2996
		"血量 ≥80% (≥4/5)", -- 2996
		PALETTE.cyan, -- 2996
		soldierHighlight -- 2996
	) -- 2996
	drawTrackHeader( -- 2997
		row2Y, -- 2997
		"小满独行线", -- 2997
		"血量 <80% (≤3/5)", -- 2997
		PALETTE.amber, -- 2997
		childHighlight -- 2997
	) -- 2997
	uiInkDraw:drawSegment( -- 3000
		Vec2(trackX0, row0Y), -- 3000
		Vec2(trackX1, row0Y), -- 3000
		1.15, -- 3000
		toColor(PALETTE.silkLine, commonAlpha) -- 3000
	) -- 3000
	local forkCol = toColor(PALETTE.rouge, forkAlpha) -- 3003
	uiInkDraw:drawSegment( -- 3004
		Vec2(trackX1, row0Y - 12), -- 3004
		Vec2(trackX1, conduitY), -- 3004
		1.15, -- 3004
		forkCol -- 3004
	) -- 3004
	drawChevron( -- 3005
		uiInkDraw, -- 3005
		trackX1, -- 3005
		(row0Y - 12 + conduitY) * 0.5, -- 3005
		7, -- 3005
		0, -- 3005
		-1, -- 3005
		1, -- 3005
		forkCol -- 3005
	) -- 3005
	local midConduitX = (spineX + trackX1) * 0.5 -- 3006
	local conduitGapHalf = 88 -- 3007
	if midConduitX - conduitGapHalf > spineX + 12 then -- 3007
		uiInkDraw:drawSegment( -- 3009
			Vec2(trackX1, conduitY), -- 3009
			Vec2(midConduitX + conduitGapHalf, conduitY), -- 3009
			1.1, -- 3009
			forkCol -- 3009
		) -- 3009
		uiInkDraw:drawSegment( -- 3010
			Vec2(midConduitX - conduitGapHalf, conduitY), -- 3010
			Vec2(spineX, conduitY), -- 3010
			1.1, -- 3010
			forkCol -- 3010
		) -- 3010
		drawChevron( -- 3011
			uiInkDraw, -- 3011
			(trackX1 + midConduitX + conduitGapHalf) * 0.5, -- 3011
			conduitY, -- 3011
			7, -- 3011
			-1, -- 3011
			0, -- 3011
			1, -- 3011
			forkCol -- 3011
		) -- 3011
		drawChevron( -- 3012
			uiInkDraw, -- 3012
			(spineX + midConduitX - conduitGapHalf) * 0.5, -- 3012
			conduitY, -- 3012
			7, -- 3012
			-1, -- 3012
			0, -- 3012
			1, -- 3012
			forkCol -- 3012
		) -- 3012
	else -- 3012
		uiInkDraw:drawSegment( -- 3014
			Vec2(trackX1, conduitY), -- 3014
			Vec2(spineX, conduitY), -- 3014
			1.1, -- 3014
			forkCol -- 3014
		) -- 3014
	end -- 3014
	texts:put( -- 3016
		"xs", -- 3016
		"城门 80% 血量分线", -- 3016
		midConduitX, -- 3016
		conduitY, -- 3016
		toColor(isGateHub and PALETTE.crimsonCore or PALETTE.rouge), -- 3016
		0.5, -- 3016
		0.5, -- 3016
		"Center", -- 3016
		1, -- 3016
		isGateHub and 0.98 or 0.86, -- 3016
		0.08 -- 3016
	) -- 3016
	drawDiamond( -- 3017
		uiInkDraw, -- 3017
		spineX, -- 3017
		conduitY, -- 3017
		4.2, -- 3017
		toColor(PALETTE.rouge, forkAlpha) -- 3017
	) -- 3017
	local soldierLineCol = toColor(PALETTE.cyan, soldierAlpha) -- 3020
	uiInkDraw:drawSegment( -- 3021
		Vec2(spineX, conduitY - 4), -- 3021
		Vec2(spineX, row1Y), -- 3021
		1.15, -- 3021
		soldierLineCol -- 3021
	) -- 3021
	uiInkDraw:drawSegment( -- 3022
		Vec2(spineX, row1Y), -- 3022
		Vec2(trackX1, row1Y), -- 3022
		1.15, -- 3022
		soldierLineCol -- 3022
	) -- 3022
	drawChevron( -- 3023
		uiInkDraw, -- 3023
		spineX + 18, -- 3023
		row1Y, -- 3023
		7, -- 3023
		1, -- 3023
		0, -- 3023
		1, -- 3023
		soldierLineCol -- 3023
	) -- 3023
	local childLineCol = toColor(PALETTE.amber, childAlpha) -- 3026
	uiInkDraw:drawSegment( -- 3027
		Vec2(spineX, row1Y - 2), -- 3027
		Vec2(spineX, row2Y), -- 3027
		1.15, -- 3027
		childLineCol -- 3027
	) -- 3027
	uiInkDraw:drawSegment( -- 3028
		Vec2(spineX, row2Y), -- 3028
		Vec2(trackX1, row2Y), -- 3028
		1.15, -- 3028
		childLineCol -- 3028
	) -- 3028
	drawChevron( -- 3029
		uiInkDraw, -- 3029
		spineX + 18, -- 3029
		row2Y, -- 3029
		7, -- 3029
		1, -- 3029
		0, -- 3029
		1, -- 3029
		childLineCol -- 3029
	) -- 3029
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 195 or (bothCleared and 165 or 105)) -- 3032
	drawDashedSegment( -- 3036
		uiInkDraw, -- 3036
		trackX1 + 12, -- 3036
		row1Y, -- 3036
		layout.joinX, -- 3036
		row1Y, -- 3036
		0.95, -- 3036
		museumLineCol, -- 3036
		5, -- 3036
		4 -- 3036
	) -- 3036
	drawDashedSegment( -- 3037
		uiInkDraw, -- 3037
		trackX1 + 12, -- 3037
		row2Y, -- 3037
		layout.joinX, -- 3037
		row2Y, -- 3037
		0.95, -- 3037
		museumLineCol, -- 3037
		5, -- 3037
		4 -- 3037
	) -- 3037
	drawDashedSegment( -- 3038
		uiInkDraw, -- 3038
		layout.joinX, -- 3038
		row1Y, -- 3038
		layout.joinX, -- 3038
		row2Y, -- 3038
		0.95, -- 3038
		museumLineCol, -- 3038
		5, -- 3038
		4 -- 3038
	) -- 3038
	drawDashedSegment( -- 3039
		uiInkDraw, -- 3039
		layout.joinX, -- 3039
		layout.museumY, -- 3039
		layout.museumX - 13, -- 3039
		layout.museumY, -- 3039
		0.95, -- 3039
		museumLineCol, -- 3039
		5, -- 3039
		4 -- 3039
	) -- 3039
	drawChevron( -- 3040
		uiInkDraw, -- 3040
		layout.museumX - 18, -- 3040
		layout.museumY, -- 3040
		6.5, -- 3040
		1, -- 3040
		0, -- 3040
		0.95, -- 3040
		museumLineCol -- 3040
	) -- 3040
	local i = 0 -- 3043
	do -- 3043
		i = 0 -- 3044
		while i < #CHAPTERS do -- 3044
			local st = layout.stations[i + 1] -- 3045
			local sx = st.x -- 3046
			local sy = st.y -- 3047
			local entry = CHAPTERS[i + 1] -- 3048
			local rt = themeOf(entry.room.key) -- 3049
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 3050
			local active = self.chapterSelected == i -- 3051
			local cleared = self:isEntryCleared(entry) -- 3052
			local isSess = self:isSessionChapter(entry) -- 3053
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 3054
			if isSess and not active then -- 3054
				uiArt:tryPlace( -- 3065
					"ink_enso_fine", -- 3065
					"chap_st_sess_" .. tostring(i), -- 3065
					sx, -- 3065
					sy, -- 3065
					24, -- 3065
					24, -- 3065
					{ -- 3065
						color = toColor(PALETTE.cyanCore), -- 3066
						opacity = 0.52 + 0.2 * math.sin(self.time * 3), -- 3066
						layer = 2 -- 3066
					} -- 3066
				) -- 3066
			end -- 3066
			if active then -- 3066
				fillRadialGlow( -- 3071
					uiGlow, -- 3071
					sx, -- 3071
					sy, -- 3071
					25, -- 3071
					25, -- 3071
					toColor(PALETTE.rouge, 38 * breathe), -- 3071
					Color(182, 58, 56, 0), -- 3071
					12 -- 3071
				) -- 3071
				uiArt:tryPlace( -- 3072
					"ink_enso_fine", -- 3072
					"chap_st_ring_" .. tostring(i), -- 3072
					sx, -- 3072
					sy, -- 3072
					31, -- 3072
					31, -- 3072
					{ -- 3072
						color = toColor(PALETTE.silkLine), -- 3073
						opacity = 0.82, -- 3073
						angle = self.time * 18, -- 3073
						layer = 3 -- 3073
					} -- 3073
				) -- 3073
				if entry.isHub or entry.isMuseum then -- 3073
					drawDiamond( -- 3076
						uiInkDraw, -- 3076
						sx, -- 3076
						sy, -- 3076
						8.5, -- 3076
						toColor(PALETTE.rouge, 245), -- 3076
						1.3, -- 3076
						toColor(PALETTE.textBright, 220) -- 3076
					) -- 3076
				else -- 3076
					drawBlossomDot( -- 3078
						uiInkDraw, -- 3078
						uiArt, -- 3078
						"chap_st_dot_" .. tostring(i), -- 3078
						sx, -- 3078
						sy, -- 3078
						16, -- 3078
						PALETTE.rouge, -- 3078
						0.98, -- 3078
						4 -- 3078
					) -- 3078
				end -- 3078
			elseif entry.isHub then -- 3078
				fillRadialGlow( -- 3081
					uiGlow, -- 3081
					sx, -- 3081
					sy, -- 3081
					18, -- 3081
					18, -- 3081
					toColor(PALETTE.rouge, 24 * breathe), -- 3081
					Color(182, 58, 56, 0), -- 3081
					10 -- 3081
				) -- 3081
				drawDiamond( -- 3082
					uiInkDraw, -- 3082
					sx, -- 3082
					sy, -- 3082
					8.2, -- 3082
					Color(26, 14, 18, 240), -- 3082
					1.4, -- 3082
					toColor(PALETTE.rouge, 235) -- 3082
				) -- 3082
				drawDiamond( -- 3083
					uiInkDraw, -- 3083
					sx, -- 3083
					sy, -- 3083
					3.6, -- 3083
					toColor(PALETTE.crimsonCore, 235) -- 3083
				) -- 3083
			elseif entry.isMuseum then -- 3083
				local hiddenNode = not self.archiveMuseumSeen -- 3085
				drawDiamond( -- 3086
					uiInkDraw, -- 3087
					sx, -- 3088
					sy, -- 3089
					8, -- 3090
					hiddenNode and Color(14, 18, 26, 225) or toColor(PALETTE.emerald, 195), -- 3091
					1.3, -- 3092
					toColor(baseCol, hiddenNode and (bothCleared and 225 or 175) or 235) -- 3093
				) -- 3093
				drawDiamond( -- 3095
					uiInkDraw, -- 3096
					sx, -- 3097
					sy, -- 3098
					3.2, -- 3099
					toColor(hiddenNode and (bothCleared and PALETTE.amberCore or PALETTE.amberDim) or PALETTE.textBright, hiddenNode and (bothCleared and 225 or 185) or 225) -- 3100
				) -- 3100
			elseif entry.isEnding then -- 3100
				if cleared then -- 3100
					fillRadialGlow( -- 3104
						uiGlow, -- 3104
						sx, -- 3104
						sy, -- 3104
						18, -- 3104
						18, -- 3104
						toColor(baseCol, 28 * breathe), -- 3104
						Color(baseCol.r, baseCol.g, baseCol.b, 0), -- 3104
						10 -- 3104
					) -- 3104
				end -- 3104
				uiArt:tryPlace( -- 3106
					"ink_enso_fine", -- 3106
					"chap_st_ring_" .. tostring(i), -- 3106
					sx, -- 3106
					sy, -- 3106
					21, -- 3106
					21, -- 3106
					{ -- 3106
						color = toColor(baseCol), -- 3107
						opacity = cleared and 0.94 or 0.72, -- 3107
						layer = 3 -- 3107
					} -- 3107
				) -- 3107
				drawDiamond( -- 3109
					uiInkDraw, -- 3110
					sx, -- 3111
					sy, -- 3112
					5.4, -- 3113
					cleared and toColor(baseCol, 240) or Color(16, 20, 30, 230), -- 3114
					1.1, -- 3115
					toColor(baseCol, 225) -- 3116
				) -- 3116
			else -- 3116
				uiArt:tryPlace( -- 3119
					"ink_enso_fine", -- 3119
					"chap_st_ring_" .. tostring(i), -- 3119
					sx, -- 3119
					sy, -- 3119
					17, -- 3119
					17, -- 3119
					{ -- 3119
						color = toColor(baseCol), -- 3120
						opacity = 0.82, -- 3120
						layer = 3 -- 3120
					} -- 3120
				) -- 3120
				drawBlossomDot( -- 3122
					uiInkDraw, -- 3122
					uiArt, -- 3122
					"chap_st_dot_" .. tostring(i), -- 3122
					sx, -- 3122
					sy, -- 3122
					7.5, -- 3122
					baseCol, -- 3122
					0.88, -- 3122
					4 -- 3122
				) -- 3122
			end -- 3122
			local labelY = entry.track == "common" and sy + 24 or sy - 23 -- 3126
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 3127
			texts:put( -- 3132
				"xs", -- 3132
				entryShortName, -- 3132
				sx, -- 3132
				labelY, -- 3132
				toColor(labelCol), -- 3132
				0.5, -- 3132
				0.5, -- 3132
				"Center", -- 3132
				0.8, -- 3132
				active and 1 or 0.88, -- 3132
				0.08 -- 3132
			) -- 3132
			if entry.isMuseum then -- 3132
				local subTag = self.archiveMuseumSeen and "可重温" or (bothCleared and "旧井可启" or "隐藏关卡") -- 3134
				texts:put( -- 3135
					"xs", -- 3135
					subTag, -- 3135
					sx, -- 3135
					sy + 22, -- 3135
					toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.amberDim)), -- 3135
					0.5, -- 3135
					0.5, -- 3135
					"Center", -- 3135
					0.4, -- 3135
					0.86, -- 3135
					0.06 -- 3135
				) -- 3135
			end -- 3135
			i = i + 1 -- 3044
		end -- 3044
	end -- 3044
	local backX = marginX -- 3139
	local backY = 34 + frame.safe.bottom * 0.45 -- 3140
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 3141
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 3142
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 3143
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 3144
	drawSilkKeycap( -- 3145
		uiInkDraw, -- 3145
		texts, -- 3145
		backX, -- 3145
		backY + 4, -- 3145
		48, -- 3145
		24, -- 3145
		chapBackTag, -- 3145
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 3145
		0.92, -- 3145
		backHover -- 3145
	) -- 3145
	texts:put( -- 3146
		"sm", -- 3146
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 3146
		backX + 60, -- 3146
		backY + 16, -- 3146
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 3146
		0, -- 3146
		0.5, -- 3146
		"Left", -- 3146
		1.8, -- 3146
		0.9, -- 3146
		0.08 -- 3146
	) -- 3146
	texts:put( -- 3147
		"xs", -- 3147
		chapFooter, -- 3147
		w - marginX, -- 3147
		backY + 16, -- 3147
		toColor(PALETTE.textDim), -- 3147
		1, -- 3147
		0.5, -- 3147
		"Right", -- 3147
		1, -- 3147
		0.76, -- 3147
		0.08 -- 3147
	) -- 3147
	if frame.click and backHover then -- 3147
		self:emitSound("back") -- 3150
		return back -- 3151
	end -- 3151
	local ____temp_12 -- 3154
	if frame.mode == "touch" then -- 3154
		____temp_12 = hitStation >= 0 and hitStation == prevSelected -- 3155
	else -- 3155
		____temp_12 = hitStation >= 0 -- 3156
	end -- 3156
	local stationConfirmed = ____temp_12 -- 3154
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 3154
		if museumHidden then -- 3154
			self.chapterMuseumConfirm = true -- 3159
			self.chapterMuseumConfirmSel = 1 -- 3160
			self:emitSound("confirm") -- 3161
			self:resetInput() -- 3162
			return {type = "none"} -- 3163
		end -- 3163
		self:emitSound("start") -- 3165
		return { -- 3166
			type = "jump", -- 3167
			roomIndex = activeEntry.roomIndex, -- 3168
			zoneIdx = activeEntry.zoneIdx, -- 3169
			route = activeEntry.route, -- 3170
			gatePreset = isGateHub and self.gatePreviewPreset or nil -- 3171
		} -- 3171
	end -- 3171
	return {type = "none"} -- 3174
end -- 2571
function MenuRenderer.prototype.drawChaptersPortrait(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3178
	if self.chapterMuseumConfirm then -- 3178
		local museumEntry = CHAPTERS[self.chapterSelected + 1] -- 3189
		if museumEntry == nil or not museumEntry.isMuseum then -- 3189
			self.chapterMuseumConfirm = false -- 3191
		else -- 3191
			local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 3193
			local hiddenMsg = bothCleared and "这是隐藏关卡，是否直接进入体验？" or "这是双结局隐藏关卡，是否直接进入体验？" -- 3194
			local hiddenSub = bothCleared and "也可从正式序章旧井触发 · 章节试玩不写入正式档案" or "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案" -- 3197
			local dlgRes = self:drawConfirmDialog( -- 3200
				frame, -- 3201
				uiDraw, -- 3202
				uiInkDraw, -- 3203
				uiArt, -- 3204
				texts, -- 3205
				w, -- 3206
				h, -- 3207
				"进入隐藏关卡", -- 3208
				hiddenMsg, -- 3209
				"进入隐藏关", -- 3210
				"暂不进入", -- 3211
				self.chapterMuseumConfirmSel, -- 3212
				function(sel) -- 3213
					self.chapterMuseumConfirmSel = sel -- 3214
				end, -- 3213
				hiddenSub -- 3216
			) -- 3216
			if dlgRes == "confirm" then -- 3216
				self.chapterMuseumConfirm = false -- 3219
				self:emitSound("start") -- 3220
				self:resetInput() -- 3221
				return {type = "jump", roomIndex = museumEntry.roomIndex, route = museumEntry.route} -- 3222
			end -- 3222
			if dlgRes == "cancel" then -- 3222
				self.chapterMuseumConfirm = false -- 3225
				self:emitSound("back") -- 3226
				self:resetInput() -- 3227
			end -- 3227
			return {type = "none"} -- 3229
		end -- 3229
	end -- 3229
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 3233
	if frame.back or frame.rightClick then -- 3233
		self:emitSound("back") -- 3235
		return back -- 3236
	end -- 3236
	local fr = computePortraitFrame(w, h, frame.safe) -- 3239
	local layout = computeChapterPortraitLayout(w, h, frame.safe) -- 3240
	local marginX = layout.marginX -- 3241
	local cx = w * 0.5 -- 3242
	local stationBoxes = {} -- 3243
	local s = 0 -- 3244
	do -- 3244
		s = 0 -- 3245
		while s < #layout.stations do -- 3245
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 3246
			s = s + 1 -- 3245
		end -- 3245
	end -- 3245
	local prevSelected = self.chapterSelected -- 3249
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 3250
	local keys = frame.keys -- 3251
	if frame.click and hitStation >= 0 then -- 3251
		self.chapterSelected = hitStation -- 3253
	elseif keys.left or keys.right or keys.up or keys.down then -- 3253
		self.chapterSelected = self:navigateChapterPortrait(self.chapterSelected, keys) -- 3255
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 3255
		local step = frame.wheelY > 0.1 and -1 or 1 -- 3257
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 3258
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 3258
		self.chapterSelected = hitStation -- 3260
	end -- 3260
	if self.chapterSelected ~= prevSelected then -- 3260
		local ____opt_13 = CHAPTERS[self.chapterSelected + 1] -- 3260
		if ____opt_13 and ____opt_13.isEnding then -- 3260
			self.lastEndingSelected = self.chapterSelected -- 3264
		end -- 3264
		self:emitSound("hover") -- 3266
	end -- 3266
	uiDraw:drawRect( -- 3269
		Rect(0, 0, w, h), -- 3269
		Color(10, 12, 19, 206) -- 3269
	) -- 3269
	local headerY = layout.headerY -- 3272
	texts:put( -- 3273
		"banner", -- 3273
		"选择章节", -- 3273
		marginX, -- 3273
		headerY, -- 3273
		toColor(PALETTE.textBright), -- 3273
		0, -- 3273
		0.5, -- 3273
		"Left", -- 3273
		3, -- 3273
		0.96, -- 3273
		0.1 -- 3273
	) -- 3273
	local badgeH = 22 -- 3274
	local badgeGap = 8 -- 3275
	local badgeW = math.min( -- 3276
		112, -- 3276
		math.floor((w - marginX * 2 - 186) / 2 - badgeGap * 0.5) -- 3276
	) -- 3276
	local badgeY = headerY - badgeH * 0.5 -- 3277
	local lampBadgeX = w - marginX - badgeW -- 3278
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 3279
	local function drawBadge(bx, label, cleared, col) -- 3280
		uiInkDraw:drawRect( -- 3281
			Rect(bx, badgeY, badgeW, badgeH), -- 3282
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 3283
			cleared and 1.1 or 0.7, -- 3284
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 3285
		) -- 3285
		local dotX = bx + 12 -- 3287
		local dotY = badgeY + badgeH * 0.5 -- 3288
		if cleared then -- 3288
			drawDiamond( -- 3290
				uiInkDraw, -- 3290
				dotX, -- 3290
				dotY, -- 3290
				4, -- 3290
				toColor(col, 240) -- 3290
			) -- 3290
		else -- 3290
			drawDiamond( -- 3292
				uiInkDraw, -- 3292
				dotX, -- 3292
				dotY, -- 3292
				3.8, -- 3292
				Color(0, 0, 0, 0), -- 3292
				1, -- 3292
				toColor(PALETTE.silkDim, 140) -- 3292
			) -- 3292
		end -- 3292
		texts:put( -- 3294
			"xs", -- 3294
			label, -- 3294
			bx + 22, -- 3294
			dotY, -- 3294
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 3294
			0, -- 3294
			0.5, -- 3294
			"Left", -- 3294
			0.8, -- 3294
			cleared and 0.96 or 0.72, -- 3294
			0.08 -- 3294
		) -- 3294
	end -- 3280
	if badgeW >= 66 then -- 3280
		drawBadge(reunionBadgeX, "团圆结局", self.archiveSoldierCleared, PALETTE.cyan) -- 3297
		drawBadge(lampBadgeX, "留灯结局", self.archiveChildCleared, PALETTE.amber) -- 3298
	end -- 3298
	drawHairline( -- 3300
		uiInkDraw, -- 3300
		uiArt, -- 3300
		"chap_top_line_p", -- 3300
		cx, -- 3300
		headerY - 24, -- 3300
		w - marginX * 2, -- 3300
		PALETTE.silkDim, -- 3300
		0.58, -- 3300
		true, -- 3300
		2 -- 3300
	) -- 3300
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 3302
	local activeRoom = activeEntry.room -- 3303
	local theme = themeOf(activeRoom.key) -- 3304
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 3305
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 3306
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 3307
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 3308
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 3309
	local museumHidden = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 3310
	local visualTag = "3D 实景" -- 3311
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 3312
	local winX = layout.winX -- 3323
	local winY = layout.winY -- 3324
	local winW = layout.winW -- 3325
	local winH = layout.winH -- 3326
	local winBox = Rect(winX, winY, winW, winH) -- 3327
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 3328
	uiArt:tryPlace( -- 3329
		"ink_frame_mask", -- 3329
		"chap_win_shadow_p", -- 3329
		winX + winW * 0.5, -- 3329
		winY + winH * 0.5, -- 3329
		winW + 24, -- 3329
		winH + 20, -- 3329
		{ -- 3329
			color = toColor(PALETTE.inkVoid), -- 3330
			opacity = 0.88, -- 3330
			layer = -2 -- 3330
		} -- 3330
	) -- 3330
	fillVGradRect( -- 3332
		uiDraw, -- 3332
		winX + 4, -- 3332
		winY + 4, -- 3332
		winW - 8, -- 3332
		winH - 8, -- 3332
		toColor(theme.skyHorizon, 232), -- 3332
		toColor(theme.skyTop, 244) -- 3332
	) -- 3332
	fillRadialGlow( -- 3333
		uiGlow, -- 3333
		winX + winW * 0.68, -- 3333
		winY + winH * 0.58, -- 3333
		winW * 0.44, -- 3333
		winH * 0.4, -- 3333
		toColor(trackAccent, museumHidden and 38 or 62), -- 3333
		Color(0, 0, 0, 0), -- 3333
		14 -- 3333
	) -- 3333
	drawMistCurve( -- 3334
		uiArt, -- 3334
		"chap_win_mist_p", -- 3334
		winX + winW * 0.5, -- 3334
		winY + winH * 0.36, -- 3334
		winW - 20, -- 3334
		winH * 0.44, -- 3334
		trackAccent, -- 3334
		museumHidden and 0.16 or 0.28, -- 3334
		0 -- 3334
	) -- 3334
	uiDraw:drawPolygon( -- 3335
		{ -- 3335
			Vec2(winX + 4, winY + 4), -- 3336
			Vec2(winX + 4, winY + winH * 0.36), -- 3337
			Vec2(winX + winW * 0.24, winY + winH * 0.46), -- 3338
			Vec2(winX + winW * 0.52, winY + winH * 0.31), -- 3339
			Vec2(winX + winW * 0.78, winY + winH * 0.52), -- 3340
			Vec2(winX + winW - 4, winY + winH * 0.4), -- 3341
			Vec2(winX + winW - 4, winY + 4) -- 3342
		}, -- 3342
		Color(10, 13, 21, 198) -- 3343
	) -- 3343
	texts:put( -- 3344
		"lg", -- 3345
		activeEntry.shortNameOverride or activeTitleZh, -- 3346
		winX + winW * 0.5, -- 3347
		winY + winH * 0.54, -- 3348
		toColor(PALETTE.textBright, museumHidden and 175 or 235), -- 3349
		0.5, -- 3350
		0.5, -- 3351
		"Center", -- 3352
		3, -- 3353
		0.96, -- 3354
		0.1 -- 3355
	) -- 3355
	fillVGradRect( -- 3357
		uiInkDraw, -- 3357
		winX, -- 3357
		winY, -- 3357
		winW, -- 3357
		48, -- 3357
		Color(10, 12, 19, 214), -- 3357
		Color(10, 12, 19, 0) -- 3357
	) -- 3357
	fillVGradRect( -- 3358
		uiInkDraw, -- 3358
		winX, -- 3358
		winY + winH - 40, -- 3358
		winW, -- 3358
		40, -- 3358
		Color(10, 12, 19, 0), -- 3358
		Color(10, 12, 19, 160) -- 3358
	) -- 3358
	fillHGradRect( -- 3359
		uiInkDraw, -- 3359
		winX, -- 3359
		winY, -- 3359
		26, -- 3359
		winH, -- 3359
		Color(10, 12, 19, 130), -- 3359
		Color(10, 12, 19, 0) -- 3359
	) -- 3359
	fillHGradRect( -- 3360
		uiInkDraw, -- 3360
		winX + winW - 26, -- 3360
		winY, -- 3360
		26, -- 3360
		winH, -- 3360
		Color(10, 12, 19, 0), -- 3360
		Color(10, 12, 19, 130) -- 3360
	) -- 3360
	drawFiligreeCorners( -- 3361
		uiInkDraw, -- 3361
		uiArt, -- 3361
		"chap_win_frame_p", -- 3361
		winX, -- 3361
		winY, -- 3361
		winW, -- 3361
		winH, -- 3361
		winHover and PALETTE.textBright or trackAccent, -- 3361
		winHover and 0.92 or 0.72, -- 3361
		26, -- 3361
		true, -- 3361
		3 -- 3361
	) -- 3361
	texts:put( -- 3362
		"xs", -- 3363
		((((activeEntry.actCodeOverride or theme.actCode) .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 3364
		winX + 16, -- 3365
		winY + winH - 18, -- 3366
		toColor(PALETTE.amberCore), -- 3367
		0, -- 3368
		0.5, -- 3369
		"Left", -- 3370
		1.2, -- 3371
		0.94, -- 3372
		0.08 -- 3373
	) -- 3373
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 3375
	local isCleared = self:isEntryCleared(activeEntry) -- 3376
	local winStatusLabel = "" -- 3377
	local winStatusCol = PALETTE.silkLine -- 3378
	if isCurrentSess then -- 3378
		winStatusLabel = "当前存档" -- 3380
		winStatusCol = PALETTE.cyanCore -- 3381
	elseif museumHidden then -- 3381
		winStatusLabel = bothCleared and "旧井可启" or "隐藏关卡" -- 3383
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 3384
	elseif isCleared then -- 3384
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 3386
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 3387
	end -- 3387
	if winStatusLabel ~= "" then -- 3387
		local stW = math.max( -- 3390
			72, -- 3390
			visualTextWidth(winStatusLabel, 15) + 20 -- 3390
		) -- 3390
		local stX = winX + winW - stW - 12 -- 3391
		local stY = winY + winH - 40 -- 3392
		uiInkDraw:drawRect( -- 3393
			Rect(stX, stY, stW, 20), -- 3393
			Color(12, 16, 24, 210), -- 3393
			0.9, -- 3393
			toColor(winStatusCol, 200) -- 3393
		) -- 3393
		texts:put( -- 3394
			"xs", -- 3394
			winStatusLabel, -- 3394
			stX + stW * 0.5, -- 3394
			stY + 10, -- 3394
			toColor(winStatusCol), -- 3394
			0.5, -- 3394
			0.5, -- 3394
			"Center", -- 3394
			1, -- 3394
			0.96, -- 3394
			0.06 -- 3394
		) -- 3394
	end -- 3394
	local sep = " · " -- 3398
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 3399
	local titleY = layout.infoTitleY -- 3400
	if sIdx > 0 then -- 3400
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 3402
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 3403
		local xlW = visualTextWidth(leftPart, 44) + visualTextWidth(rightPart, 44) + 40 -- 3404
		local useXlFinal = xlW <= w - marginX * 2 -- 3405
		local bucket = useXlFinal and "xl" or "lg" -- 3406
		local size = useXlFinal and 44 or 28 -- 3407
		local lw = visualTextWidth(leftPart, size) -- 3408
		local dotGap = useXlFinal and 16 or 12 -- 3409
		texts:put( -- 3410
			bucket, -- 3410
			leftPart, -- 3410
			marginX, -- 3410
			titleY, -- 3410
			toColor(PALETTE.textBright), -- 3410
			0, -- 3410
			0.5, -- 3410
			"Left", -- 3410
			useXlFinal and 1.8 or 1.4, -- 3410
			1, -- 3410
			0.1 -- 3410
		) -- 3410
		drawBlossomDot( -- 3411
			uiInkDraw, -- 3411
			uiArt, -- 3411
			"chap_title_dot_p", -- 3411
			marginX + lw + dotGap, -- 3411
			titleY - 1, -- 3411
			useXlFinal and 10 or 8, -- 3411
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 3411
			0.92, -- 3411
			4 -- 3411
		) -- 3411
		texts:put( -- 3412
			bucket, -- 3412
			rightPart, -- 3412
			marginX + lw + dotGap * 2, -- 3412
			titleY, -- 3412
			toColor(PALETTE.textBright), -- 3412
			0, -- 3412
			0.5, -- 3412
			"Left", -- 3412
			useXlFinal and 1.8 or 1.4, -- 3412
			1, -- 3412
			0.1 -- 3412
		) -- 3412
	else -- 3412
		local useXl = visualTextWidth(activeTitleZh, 44) <= w - marginX * 2 -- 3414
		texts:put( -- 3415
			useXl and "xl" or "lg", -- 3415
			activeTitleZh, -- 3415
			marginX, -- 3415
			titleY, -- 3415
			toColor(PALETTE.textBright), -- 3415
			0, -- 3415
			0.5, -- 3415
			"Left", -- 3415
			1.8, -- 3415
			1, -- 3415
			0.1 -- 3415
		) -- 3415
	end -- 3415
	texts:put( -- 3417
		"xs", -- 3417
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 3417
		marginX, -- 3417
		layout.infoVolY, -- 3417
		toColor(trackAccent), -- 3417
		0, -- 3417
		0.5, -- 3417
		"Left", -- 3417
		1.6, -- 3417
		0.95, -- 3417
		0.08 -- 3417
	) -- 3417
	local displayWhisper = museumHidden and (bothCleared and "双结局已成，序章旧井微光已现，亦可由此入关。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 3419
	texts:put( -- 3422
		"sm", -- 3422
		fitVisualText(displayWhisper, w - marginX * 2, 18), -- 3422
		marginX, -- 3422
		layout.infoWhisperY, -- 3422
		toColor(PALETTE.textMid), -- 3422
		0, -- 3422
		0.5, -- 3422
		"Left", -- 3422
		0.6, -- 3422
		0.95, -- 3422
		0.08 -- 3422
	) -- 3422
	local ruleText = activeEntry.ruleHint or "" -- 3424
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 3425
	if activeEntry.isMuseum then -- 3425
		if self.archiveMuseumSeen then -- 3425
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 3434
			ruleCol = PALETTE.emerald -- 3435
		elseif bothCleared then -- 3435
			ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。" -- 3437
			ruleCol = PALETTE.amber -- 3438
		else -- 3438
			ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。" -- 3440
			ruleCol = PALETTE.amberDim -- 3441
		end -- 3441
	end -- 3441
	if ruleText ~= "" then -- 3441
		texts:put( -- 3445
			"xs", -- 3445
			fitVisualText(ruleText, w - marginX * 2, 15), -- 3445
			marginX, -- 3445
			layout.infoRuleY, -- 3445
			toColor(ruleCol), -- 3445
			0, -- 3445
			0.5, -- 3445
			"Left", -- 3445
			0.4, -- 3445
			0.94, -- 3445
			0.08 -- 3445
		) -- 3445
	end -- 3445
	local rowH = layout.rowH -- 3449
	local rowsTop = layout.rowY[1] + rowH * 0.5 -- 3450
	local rowsBottom = layout.rowY[9] - rowH * 0.5 -- 3451
	drawSilkVeil( -- 3452
		uiDraw, -- 3452
		uiArt, -- 3452
		"chap_list_veil_p", -- 3452
		cx, -- 3452
		(rowsTop + rowsBottom) * 0.5, -- 3452
		w - marginX * 0.6, -- 3452
		rowsTop - rowsBottom + 10, -- 3452
		PALETTE.inkWash, -- 3452
		0.62, -- 3452
		-2 -- 3452
	) -- 3452
	drawHairline( -- 3453
		uiInkDraw, -- 3453
		uiArt, -- 3453
		"chap_list_top_p", -- 3453
		cx, -- 3453
		rowsTop + 2, -- 3453
		w - marginX * 1.2, -- 3453
		PALETTE.silkDim, -- 3453
		0.3, -- 3453
		false, -- 3453
		1 -- 3453
	) -- 3453
	drawHairline( -- 3454
		uiInkDraw, -- 3454
		uiArt, -- 3454
		"chap_list_bot_p", -- 3454
		cx, -- 3454
		rowsBottom - 2, -- 3454
		w - marginX * 1.2, -- 3454
		PALETTE.silkDim, -- 3454
		0.3, -- 3454
		false, -- 3454
		1 -- 3454
	) -- 3454
	local halfW = layout.halfW -- 3456
	local function nodeXOf(idx) -- 3457
		local entry = CHAPTERS[idx + 1] -- 3458
		local col = entry.col -- 3459
		if entry.track == "child" then -- 3459
			return marginX + halfW + 16 + col * 6 -- 3461
		end -- 3461
		return marginX + 16 + col * 6 -- 3463
	end -- 3457
	local li = 0 -- 3466
	do -- 3466
		li = 0 -- 3467
		while li < 3 do -- 3467
			uiInkDraw:drawSegment( -- 3468
				Vec2( -- 3469
					nodeXOf(li), -- 3469
					layout.rowY[li + 1] - 4 -- 3469
				), -- 3469
				Vec2( -- 3470
					nodeXOf(li + 1), -- 3470
					layout.rowY[li + 1 + 1] + 4 -- 3470
				), -- 3470
				1, -- 3471
				toColor(PALETTE.silkLine, 150) -- 3472
			) -- 3472
			li = li + 1 -- 3467
		end -- 3467
	end -- 3467
	uiInkDraw:drawSegment( -- 3475
		Vec2( -- 3475
			nodeXOf(3), -- 3475
			layout.rowY[4] - 4 -- 3475
		), -- 3475
		Vec2( -- 3475
			nodeXOf(4), -- 3475
			layout.rowY[5] + 6 -- 3475
		), -- 3475
		1, -- 3475
		toColor(PALETTE.rouge, 165) -- 3475
	) -- 3475
	uiInkDraw:drawSegment( -- 3476
		Vec2( -- 3476
			nodeXOf(3), -- 3476
			layout.rowY[4] - 4 -- 3476
		), -- 3476
		Vec2( -- 3476
			nodeXOf(8), -- 3476
			layout.rowY[5] + 6 -- 3476
		), -- 3476
		1, -- 3476
		toColor(PALETTE.rouge, 165) -- 3476
	) -- 3476
	do -- 3476
		li = 4 -- 3477
		while li < 7 do -- 3477
			uiInkDraw:drawSegment( -- 3478
				Vec2( -- 3478
					nodeXOf(li), -- 3478
					layout.rowY[li + 1] - 4 -- 3478
				), -- 3478
				Vec2( -- 3478
					nodeXOf(li + 1), -- 3478
					layout.rowY[li + 1 + 1] + 4 -- 3478
				), -- 3478
				1, -- 3478
				toColor(PALETTE.cyan, 155) -- 3478
			) -- 3478
			li = li + 1 -- 3477
		end -- 3477
	end -- 3477
	do -- 3477
		li = 8 -- 3480
		while li < 11 do -- 3480
			uiInkDraw:drawSegment( -- 3481
				Vec2( -- 3481
					nodeXOf(li), -- 3481
					layout.rowY[li - 4 + 1] - 4 -- 3481
				), -- 3481
				Vec2( -- 3481
					nodeXOf(li + 1), -- 3481
					layout.rowY[li - 3 + 1] + 4 -- 3481
				), -- 3481
				1, -- 3481
				toColor(PALETTE.amber, 155) -- 3481
			) -- 3481
			li = li + 1 -- 3480
		end -- 3480
	end -- 3480
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 185 or (bothCleared and 160 or 105)) -- 3483
	drawDashedSegment( -- 3487
		uiInkDraw, -- 3487
		nodeXOf(7), -- 3487
		layout.rowY[8] - 6, -- 3487
		nodeXOf(12), -- 3487
		layout.rowY[9] + 6, -- 3487
		0.9, -- 3487
		museumLineCol, -- 3487
		5, -- 3487
		4 -- 3487
	) -- 3487
	drawDashedSegment( -- 3488
		uiInkDraw, -- 3488
		nodeXOf(11), -- 3488
		layout.rowY[8] - 6, -- 3488
		nodeXOf(12), -- 3488
		layout.rowY[9] + 6, -- 3488
		0.9, -- 3488
		museumLineCol, -- 3488
		5, -- 3488
		4 -- 3488
	) -- 3488
	do -- 3488
		li = 0 -- 3490
		while li < #CHAPTERS do -- 3490
			local entry = CHAPTERS[li + 1] -- 3491
			local rowIdx = (entry.track == "soldier" or entry.track == "child") and 4 + math.min( -- 3492
				3, -- 3493
				math.floor(entry.col / 2) -- 3493
			) or (entry.track == "extra" and 8 or math.min( -- 3493
				3, -- 3494
				math.floor(entry.col / 2) -- 3494
			)) -- 3494
			local rowCy = layout.rowY[rowIdx + 1] -- 3495
			local nx = nodeXOf(li) -- 3496
			local active = self.chapterSelected == li -- 3497
			local cleared = self:isEntryCleared(entry) -- 3498
			local isSess = self:isSessionChapter(entry) -- 3499
			local rt = themeOf(entry.room.key) -- 3500
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 3501
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 3502
			local rowBoxX = entry.track == "child" and marginX + halfW or marginX -- 3511
			local rowBoxW = (entry.track == "soldier" or entry.track == "child") and halfW or w - marginX * 2 -- 3512
			if active then -- 3512
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 3514
				drawSilkRibbon( -- 3515
					uiDraw, -- 3515
					uiArt, -- 3515
					"chap_row_rib_p_" .. tostring(li), -- 3515
					rowBoxX + rowBoxW * 0.5, -- 3515
					rowCy, -- 3515
					rowBoxW - 6, -- 3515
					rowH - 4, -- 3515
					PALETTE.rougeSoft, -- 3515
					0.36 * breathe, -- 3515
					0 -- 3515
				) -- 3515
				fillRadialGlow( -- 3516
					uiGlow, -- 3516
					nx, -- 3516
					rowCy, -- 3516
					20, -- 3516
					16, -- 3516
					toColor(PALETTE.rouge, 34 * breathe), -- 3516
					Color(182, 58, 56, 0), -- 3516
					10 -- 3516
				) -- 3516
			end -- 3516
			if entry.isHub or entry.isMuseum then -- 3516
				drawDiamond( -- 3519
					uiInkDraw, -- 3519
					nx, -- 3519
					rowCy, -- 3519
					active and 7.5 or 6, -- 3519
					toColor(baseCol, active and 245 or 205), -- 3519
					1.1, -- 3519
					toColor(active and PALETTE.textBright or baseCol, 220) -- 3519
				) -- 3519
			elseif active then -- 3519
				drawBlossomDot( -- 3521
					uiInkDraw, -- 3521
					uiArt, -- 3521
					"chap_row_dot_p_" .. tostring(li), -- 3521
					nx, -- 3521
					rowCy, -- 3521
					15, -- 3521
					PALETTE.rouge, -- 3521
					0.98, -- 3521
					4 -- 3521
				) -- 3521
			else -- 3521
				drawBlossomDot( -- 3523
					uiInkDraw, -- 3523
					uiArt, -- 3523
					"chap_row_dot_p_" .. tostring(li), -- 3523
					nx, -- 3523
					rowCy, -- 3523
					9, -- 3523
					baseCol, -- 3523
					isSess and 0.94 or 0.74, -- 3523
					4 -- 3523
				) -- 3523
			end -- 3523
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 3525
			texts:put( -- 3530
				active and "md" or "sm", -- 3531
				entryShortName, -- 3532
				nx + 18, -- 3533
				rowCy, -- 3534
				toColor(labelCol), -- 3535
				0, -- 3536
				0.5, -- 3537
				"Left", -- 3538
				0.8, -- 3539
				active and 1 or 0.88, -- 3540
				0.08 -- 3541
			) -- 3541
			local stLabel = "" -- 3544
			local stCol = PALETTE.textDim -- 3545
			if isSess then -- 3545
				stLabel = "当前" -- 3547
				stCol = PALETTE.cyanCore -- 3548
			elseif entry.isMuseum and not self.archiveMuseumSeen then -- 3548
				stLabel = bothCleared and "可启" or "隐藏" -- 3550
				stCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 3551
			elseif cleared then -- 3551
				stLabel = "已通" -- 3553
				stCol = entry.track == "soldier" and PALETTE.cyan or PALETTE.amber -- 3554
			end -- 3554
			if stLabel ~= "" then -- 3554
				texts:put( -- 3557
					"xs", -- 3557
					stLabel, -- 3557
					rowBoxX + rowBoxW - 12, -- 3557
					rowCy, -- 3557
					toColor(stCol), -- 3557
					1, -- 3557
					0.5, -- 3557
					"Right", -- 3557
					0.4, -- 3557
					0.9, -- 3557
					0.06 -- 3557
				) -- 3557
			end -- 3557
			li = li + 1 -- 3490
		end -- 3490
	end -- 3490
	local baseY = fr.bottomY + 6 -- 3562
	local actionTop = baseY + layout.actionH -- 3563
	drawHairline( -- 3564
		uiInkDraw, -- 3564
		uiArt, -- 3564
		"chap_action_line_p", -- 3564
		cx, -- 3564
		actionTop, -- 3564
		w - marginX * 1.2, -- 3564
		PALETTE.silkDim, -- 3564
		0.32, -- 3564
		false, -- 3564
		1 -- 3564
	) -- 3564
	local isGateHub = activeEntry.isHub == true -- 3565
	local goH = 44 -- 3566
	local backAreaW = 116 -- 3567
	local goW = w - marginX * 2 - backAreaW - 10 -- 3568
	local goY = baseY + 10 -- 3569
	local goBox = Rect(marginX, goY, goW, goH) -- 3570
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 3571
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 3572
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 3573
	local goLabel = museumHidden and "进入隐藏关" or (activeEntry.isMuseum and "重温西厅" or "入此卷章") -- 3574
	local goRibCol = museumHidden and (goHover and PALETTE.amber or PALETTE.amberDim) or (goHover and PALETTE.rouge or PALETTE.rougeSoft) -- 3575
	drawSilkRibbon( -- 3578
		uiDraw, -- 3578
		uiArt, -- 3578
		"chap_go_rib_p", -- 3578
		marginX + goW * 0.5, -- 3578
		goY + goH * 0.5, -- 3578
		goW - 6, -- 3578
		goH - 4, -- 3578
		goRibCol, -- 3578
		(goHover and 0.66 or 0.44) * breathe, -- 3578
		0 -- 3578
	) -- 3578
	drawBlossomDot( -- 3579
		uiInkDraw, -- 3579
		uiArt, -- 3579
		"chap_go_dot_p", -- 3579
		marginX + 16, -- 3579
		goY + goH * 0.5, -- 3579
		13, -- 3579
		museumHidden and PALETTE.amber or PALETTE.rouge, -- 3579
		0.96, -- 3579
		4 -- 3579
	) -- 3579
	texts:put( -- 3580
		"md", -- 3580
		goLabel, -- 3580
		marginX + 34, -- 3580
		goY + goH * 0.5, -- 3580
		toColor(PALETTE.textBright), -- 3580
		0, -- 3580
		0.5, -- 3580
		"Left", -- 3580
		3, -- 3580
		1, -- 3580
		0.1 -- 3580
	) -- 3580
	texts:put( -- 3581
		"xs", -- 3581
		chapConfirmTag, -- 3581
		marginX + 34 + visualTextWidth(goLabel, 21) + 14, -- 3581
		goY + goH * 0.5, -- 3581
		toColor(PALETTE.textDim), -- 3581
		0, -- 3581
		0.5, -- 3581
		"Left", -- 3581
		1, -- 3581
		0.82, -- 3581
		0.08 -- 3581
	) -- 3581
	local backKeyW = frame.mode == "touch" and 54 or 46 -- 3583
	local backKeyX = w - marginX - backAreaW -- 3584
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 3585
	local backY = goY + 10 -- 3586
	local backBox = Rect(backKeyX - 6, goY - 4, backAreaW, goH + 8) -- 3587
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 3588
	drawSilkKeycap( -- 3589
		uiInkDraw, -- 3589
		texts, -- 3589
		backKeyX, -- 3589
		backY, -- 3589
		backKeyW, -- 3589
		24, -- 3589
		chapBackTag, -- 3589
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 3589
		0.92, -- 3589
		backHover -- 3589
	) -- 3589
	texts:put( -- 3590
		"xs", -- 3590
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 3590
		backKeyX + backKeyW + 8, -- 3590
		backY + 12, -- 3590
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 3590
		0, -- 3590
		0.5, -- 3590
		"Left", -- 3590
		0.8, -- 3590
		0.88, -- 3590
		0.08 -- 3590
	) -- 3590
	local presetClicked = false -- 3592
	if isGateHub then -- 3592
		local presetY = goY + goH + 10 -- 3594
		local presetH = 30 -- 3595
		local pillGap = 10 -- 3596
		local lblW = 64 -- 3597
		local pillW = math.max( -- 3598
			120, -- 3598
			math.floor((w - marginX * 2 - lblW - pillGap - 6) / 2) -- 3598
		) -- 3598
		local pill0X = marginX + lblW + 6 -- 3599
		local pill1X = pill0X + pillW + pillGap -- 3600
		local pillBoxes = { -- 3601
			Rect(pill0X, presetY, pillW, presetH), -- 3601
			Rect(pill1X, presetY, pillW, presetH) -- 3601
		} -- 3601
		texts:put( -- 3602
			"xs", -- 3602
			"起手血量", -- 3602
			marginX, -- 3602
			presetY + presetH * 0.5, -- 3602
			toColor(PALETTE.textMid), -- 3602
			0, -- 3602
			0.5, -- 3602
			"Left", -- 3602
			0.6, -- 3602
			0.9, -- 3602
			0.08 -- 3602
		) -- 3602
		if frame.prevTab or frame.nextTab then -- 3602
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 3604
			self:emitSound("toggle") -- 3605
		end -- 3605
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 3607
		if hitPreset >= 0 then -- 3607
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 3609
			if self.gatePreviewPreset ~= nextPreset then -- 3609
				self.gatePreviewPreset = nextPreset -- 3611
				self:emitSound("toggle") -- 3612
			end -- 3612
			presetClicked = true -- 3614
		end -- 3614
		local function drawPill(box, label, selected, col) -- 3616
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 3617
			uiInkDraw:drawRect( -- 3618
				box, -- 3619
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 3620
				selected and 1.3 or 0.8, -- 3621
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 3622
			) -- 3622
			texts:put( -- 3624
				"xs", -- 3624
				label, -- 3624
				box.x + box.width * 0.5, -- 3624
				box.y + box.height * 0.5, -- 3624
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 3624
				0.5, -- 3624
				0.5, -- 3624
				"Center", -- 3624
				0.4, -- 3624
				selected and 1 or 0.8, -- 3624
				0.08 -- 3624
			) -- 3624
		end -- 3616
		drawPill(pillBoxes[1], "满血 5/5 · 双人线", self.gatePreviewPreset == "full", PALETTE.cyan) -- 3626
		drawPill(pillBoxes[2], "负伤 3/5 · 小满线", self.gatePreviewPreset == "injured", PALETTE.amber) -- 3627
	else -- 3627
		local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 3629
		texts:put( -- 3632
			"xs", -- 3632
			previewHint, -- 3632
			marginX, -- 3632
			goY + goH + 18, -- 3632
			toColor(PALETTE.textDim), -- 3632
			0, -- 3632
			0.5, -- 3632
			"Left", -- 3632
			0.6, -- 3632
			0.78, -- 3632
			0.08 -- 3632
		) -- 3632
	end -- 3632
	if frame.click and backHover then -- 3632
		self:emitSound("back") -- 3636
		return back -- 3637
	end -- 3637
	local ____temp_15 -- 3639
	if frame.mode == "touch" then -- 3639
		____temp_15 = hitStation >= 0 and hitStation == prevSelected -- 3640
	else -- 3640
		____temp_15 = hitStation >= 0 -- 3641
	end -- 3641
	local stationConfirmed = ____temp_15 -- 3639
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 3639
		if museumHidden then -- 3639
			self.chapterMuseumConfirm = true -- 3644
			self.chapterMuseumConfirmSel = 1 -- 3645
			self:emitSound("confirm") -- 3646
			self:resetInput() -- 3647
			return {type = "none"} -- 3648
		end -- 3648
		self:emitSound("start") -- 3650
		return { -- 3651
			type = "jump", -- 3652
			roomIndex = activeEntry.roomIndex, -- 3653
			zoneIdx = activeEntry.zoneIdx, -- 3654
			route = activeEntry.route, -- 3655
			gatePreset = isGateHub and self.gatePreviewPreset or nil -- 3656
		} -- 3656
	end -- 3656
	return {type = "none"} -- 3659
end -- 3178
function MenuRenderer.prototype.drawControls(self, dt, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, backLabel, canLaunchStage, allowReloadCheatSheet) -- 3663
	if backLabel == nil then -- 3663
		backLabel = "返回标题" -- 3673
	end -- 3673
	if canLaunchStage == nil then -- 3673
		canLaunchStage = true -- 3674
	end -- 3674
	if allowReloadCheatSheet == nil then -- 3674
		allowReloadCheatSheet = false -- 3675
	end -- 3675
	self.tutorialBook.modeTab = self.controlsTab -- 3677
	self.tutorialBook.modeTabManual = self.controlsTabManual -- 3678
	local res = self.tutorialBook:updateAndDraw( -- 3679
		{ -- 3680
			dt = dt, -- 3681
			left = frame.keys.left, -- 3682
			right = frame.keys.right, -- 3683
			up = frame.keys.up, -- 3684
			down = frame.keys.down, -- 3685
			confirm = frame.keys.confirm, -- 3686
			back = frame.back, -- 3687
			prevTab = frame.prevTab, -- 3688
			nextTab = frame.nextTab, -- 3689
			click = frame.click, -- 3690
			rightClick = frame.rightClick, -- 3691
			inside = frame.inside, -- 3692
			pointer = frame.pointer, -- 3693
			wheelY = frame.wheelY, -- 3694
			swipeLeft = frame.swipeLeft, -- 3695
			swipeRight = frame.swipeRight, -- 3696
			mode = frame.mode, -- 3697
			layout = frame.layout, -- 3698
			safe = frame.safe, -- 3699
			allowReloadCheatSheet = allowReloadCheatSheet -- 3700
		}, -- 3700
		uiDraw, -- 3702
		uiInkDraw, -- 3703
		uiArt, -- 3704
		uiGlow, -- 3705
		texts, -- 3706
		w, -- 3707
		h, -- 3708
		canLaunchStage, -- 3709
		backLabel, -- 3710
		function(kind) return self:emitSound(kind) end -- 3711
	) -- 3711
	self.controlsTab = self.tutorialBook.modeTab -- 3713
	self.controlsTabManual = self.tutorialBook.modeTabManual -- 3714
	if res == "back" then -- 3714
		return {type = "backTitle"} -- 3716
	end -- 3716
	if res == "startTutorial" then -- 3716
		return {type = "startTutorial"} -- 3719
	end -- 3719
	return {type = "none"} -- 3721
end -- 3663
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3725
	if frame.back then -- 3725
		self:emitSound("back") -- 3737
		return true -- 3738
	end -- 3738
	local target = getActiveTarget() -- 3741
	local rows = target:settingsRows() -- 3742
	local s = input.settings -- 3743
	if self.settingsSelected >= #rows then -- 3743
		self.settingsSelected = 0 -- 3745
	end -- 3745
	uiDraw:drawRect( -- 3748
		Rect(0, 0, w, h), -- 3748
		Color(10, 12, 19, 206) -- 3748
	) -- 3748
	local portrait = isPortraitCanvas(w, h) -- 3750
	local pfr = computePortraitFrame(w, h, frame.safe) -- 3751
	local marginX = portrait and pfr.marginX or math.max( -- 3752
		96, -- 3752
		56 + math.max(frame.safe.left, frame.safe.right) -- 3752
	) -- 3752
	local topHeadY = portrait and pfr.topY or h - 52 - frame.safe.top * 0.35 -- 3753
	local topLineY = topHeadY - (portrait and 52 or 28) -- 3754
	texts:put( -- 3755
		portrait and "lg" or "banner", -- 3755
		target:settingsHeaderTitle(), -- 3755
		marginX, -- 3755
		topHeadY, -- 3755
		toColor(PALETTE.textBright), -- 3755
		0, -- 3755
		0.5, -- 3755
		"Left", -- 3755
		4, -- 3755
		0.96, -- 3755
		0.1 -- 3755
	) -- 3755
	local curSummary = target:settingsHeaderSummary(input.inputMode, s) -- 3756
	if portrait then -- 3756
		texts:put( -- 3758
			"xs", -- 3758
			fitVisualText(curSummary, w - marginX * 2, 15), -- 3758
			marginX, -- 3758
			topHeadY - 30, -- 3758
			toColor(PALETTE.amberCore), -- 3758
			0, -- 3758
			0.5, -- 3758
			"Left", -- 3758
			1.2, -- 3758
			0.88, -- 3758
			0.08 -- 3758
		) -- 3758
	else -- 3758
		texts:put( -- 3760
			"xs", -- 3760
			curSummary, -- 3760
			marginX + 224, -- 3760
			topHeadY - 4, -- 3760
			toColor(PALETTE.amberCore), -- 3760
			0, -- 3760
			0.5, -- 3760
			"Left", -- 3760
			1.4, -- 3760
			0.88, -- 3760
			0.08 -- 3760
		) -- 3760
	end -- 3760
	drawHairline( -- 3762
		uiInkDraw, -- 3762
		uiArt, -- 3762
		"set_top_line", -- 3762
		w * 0.5, -- 3762
		topLineY, -- 3762
		w - marginX * 2, -- 3762
		PALETTE.silkDim, -- 3762
		0.6, -- 3762
		true, -- 3762
		2 -- 3762
	) -- 3762
	local panelW = portrait and w - marginX * 2 or math.min(760, w - marginX * 2) -- 3764
	local panelX = (w - panelW) * 0.5 -- 3765
	local touchRows = frame.mode == "touch" -- 3766
	local baseRowH = portrait and 46 or (touchRows and 38 or 34) -- 3767
	local defaultStep = portrait and 56 or (#rows <= 6 and 48 or (touchRows and 41 or 39)) -- 3768
	local topListY = topLineY - (portrait and 14 or 12) -- 3770
	local footerClearY = portrait and pfr.bottomY + 34 or 42 + frame.safe.bottom * 0.45 + 22 -- 3771
	local availListH = math.max(140, topListY - footerClearY) -- 3774
	local rowStep = #rows > 0 and math.min( -- 3775
		defaultStep, -- 3776
		math.floor(availListH / #rows) -- 3776
	) or defaultStep -- 3776
	local rowH = math.min( -- 3778
		baseRowH, -- 3778
		math.max(portrait and 32 or 25, rowStep - (portrait and 6 or 4)) -- 3778
	) -- 3778
	local listSlack = portrait and math.max(0, availListH - rowStep * #rows) or 0 -- 3779
	local firstY = topListY - rowH - math.floor(listSlack * 0.12) -- 3780
	local boxes = {} -- 3782
	local i = 0 -- 3783
	do -- 3783
		i = 0 -- 3784
		while i < #rows do -- 3784
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 3785
			i = i + 1 -- 3784
		end -- 3784
	end -- 3784
	local decMinX = portrait and panelX + panelW - 118 or panelX + panelW - (touchRows and 286 or 210) -- 3788
	local incMinX = portrait and panelX + panelW - 62 or panelX + panelW - (touchRows and 145 or 96) -- 3791
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 3794
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 3795
	local prevSetSel = self.settingsSelected -- 3796
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 3797
	if self.settingsSelected ~= prevSetSel then -- 3797
		self:emitSound("hover") -- 3799
	end -- 3799
	local function applyDelta(rowId, delta) -- 3802
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 3803
		if res == "back" then -- 3803
			self:emitSound("back") -- 3805
			return true -- 3806
		end -- 3806
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 3806
			self:onAudioSettingsChanged(input) -- 3809
		end -- 3809
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 3809
			self:onAssistSettingsChanged(input) -- 3812
		end -- 3812
		if res == "control" and self.onControlSettingsChanged ~= nil then -- 3812
			self:onControlSettingsChanged(input, rowId) -- 3815
		end -- 3815
		if res == "viewport" and self.onViewportSettingsChanged ~= nil then -- 3815
			self:onViewportSettingsChanged(input) -- 3818
		end -- 3818
		if res == "display" then -- 3818
			if self.onToggleFullscreen ~= nil then -- 3818
				self:onToggleFullscreen() -- 3822
			elseif canToggleFullscreen() then -- 3822
				do -- 3822
					pcall(function() -- 3822
						App.fullScreen = not App.fullScreen -- 3825
					end) -- 3825
				end -- 3825
			end -- 3825
		end -- 3825
		if res ~= "none" then -- 3825
			self:emitSound("toggle") -- 3832
		end -- 3832
		return false -- 3834
	end -- 3802
	do -- 3802
		i = 0 -- 3837
		while i < #rows do -- 3837
			local row = rows[i + 1] -- 3838
			local box = boxes[i + 1] -- 3839
			local cy = box.y + box.height * 0.5 -- 3840
			local active = self.settingsSelected == i -- 3841
			local valBucket = portrait and "sm" or "sm" -- 3843
			local signBucket = portrait and "xs" or "sm" -- 3844
			if active then -- 3844
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 3847
				drawSilkRibbon( -- 3848
					uiDraw, -- 3848
					uiArt, -- 3848
					"set_rib_" .. tostring(i), -- 3848
					panelX + panelW * 0.5, -- 3848
					cy, -- 3848
					panelW + 24, -- 3848
					rowH, -- 3848
					PALETTE.rougeSoft, -- 3848
					0.48 * breathe, -- 3848
					0 -- 3848
				) -- 3848
				drawHairline( -- 3849
					uiInkDraw, -- 3849
					uiArt, -- 3849
					"set_line_" .. tostring(i), -- 3849
					panelX + panelW * 0.5, -- 3849
					box.y + 3, -- 3849
					panelW - 24, -- 3849
					PALETTE.silkLine, -- 3849
					0.42 * breathe, -- 3849
					false, -- 3849
					2 -- 3849
				) -- 3849
				drawBlossomDot( -- 3850
					uiInkDraw, -- 3850
					uiArt, -- 3850
					"set_dot_" .. tostring(i), -- 3850
					panelX + 18, -- 3850
					cy, -- 3850
					14, -- 3850
					PALETTE.rouge, -- 3850
					0.96, -- 3850
					4 -- 3850
				) -- 3850
				fillRadialGlow( -- 3851
					uiGlow, -- 3851
					panelX + 18, -- 3851
					cy, -- 3851
					20, -- 3851
					14, -- 3851
					toColor(PALETTE.rouge, 24 * breathe), -- 3851
					Color(182, 58, 56, 0), -- 3851
					10 -- 3851
				) -- 3851
			else -- 3851
				drawBlossomDot( -- 3853
					uiInkDraw, -- 3853
					uiArt, -- 3853
					"set_dot_" .. tostring(i), -- 3853
					panelX + 18, -- 3853
					cy, -- 3853
					7, -- 3853
					PALETTE.silkDim, -- 3853
					0.42, -- 3853
					3 -- 3853
				) -- 3853
			end -- 3853
			local titleMaxW = portrait and panelW - 268 or panelW -- 3856
			local rowTitle = portrait and row.id == "aspectMode" and row.title .. "（横屏）" or row.title -- 3857
			texts:put( -- 3858
				"sm", -- 3859
				portrait and fitVisualText(rowTitle, titleMaxW, 18) or rowTitle, -- 3860
				panelX + (portrait and 22 or 42), -- 3861
				cy, -- 3862
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 3863
				0, -- 3864
				0.5, -- 3865
				"Left", -- 3866
				active and 2.4 or 1.6, -- 3867
				active and 1 or 0.88, -- 3868
				0.08 -- 3869
			) -- 3869
			local rawVal = target:settingsValueText(row.id, s, input.inputMode) -- 3872
			local val = rawVal -- 3874
			if val ~= "" then -- 3874
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 3876
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 3877
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 3878
				if frame.mode == "touch" then -- 3878
					local decRect = portrait and Rect(decMinX - 6, box.y + 2, 48, box.height - 4) or Rect(decMinX, box.y + 2, 46, box.height - 4) -- 3880
					local incRect = portrait and Rect(incMinX - 4, box.y + 2, 48, box.height - 4) or Rect(panelX + panelW - 50, box.y + 2, 46, box.height - 4) -- 3883
					uiInkDraw:drawRect( -- 3886
						decRect, -- 3886
						hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 3886
						0.9, -- 3886
						toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 3886
					) -- 3886
					uiInkDraw:drawRect( -- 3887
						incRect, -- 3887
						hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 3887
						0.9, -- 3887
						toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 3887
					) -- 3887
					texts:put( -- 3888
						signBucket, -- 3888
						"-", -- 3888
						decRect.x + decRect.width * 0.5, -- 3888
						cy, -- 3888
						toColor(PALETTE.textBright), -- 3888
						0.5, -- 3888
						0.5, -- 3888
						"Center", -- 3888
						0.4, -- 3888
						0.95, -- 3888
						0.06 -- 3888
					) -- 3888
					texts:put( -- 3889
						signBucket, -- 3889
						"+", -- 3889
						incRect.x + incRect.width * 0.5, -- 3889
						cy, -- 3889
						toColor(PALETTE.textBright), -- 3889
						0.5, -- 3889
						0.5, -- 3889
						"Center", -- 3889
						0.4, -- 3889
						0.95, -- 3889
						0.06 -- 3889
					) -- 3889
					local valCenterX = portrait and decRect.x - 62 or (decRect.x + decRect.width + incRect.x) * 0.5 -- 3890
					local valStr = portrait and fitVisualText(val, 124, 18) or val -- 3891
					texts:put( -- 3892
						valBucket, -- 3892
						valStr, -- 3892
						valCenterX, -- 3892
						cy, -- 3892
						toColor(valCol), -- 3892
						0.5, -- 3892
						0.5, -- 3892
						"Center", -- 3892
						0.8, -- 3892
						active and 1 or 0.88, -- 3892
						0.08 -- 3892
					) -- 3892
				else -- 3892
					if hoverDec then -- 3892
						uiInkDraw:drawRect( -- 3895
							Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 3895
							toColor(PALETTE.rougeSoft, 90), -- 3895
							0.8, -- 3895
							toColor(PALETTE.amberCore, 165) -- 3895
						) -- 3895
					elseif hoverInc then -- 3895
						uiInkDraw:drawRect( -- 3897
							Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 3897
							toColor(PALETTE.rougeSoft, 90), -- 3897
							0.8, -- 3897
							toColor(PALETTE.amberCore, 165) -- 3897
						) -- 3897
					end -- 3897
					local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 3899
					texts:put( -- 3900
						valBucket, -- 3900
						decorated, -- 3900
						panelX + panelW - (portrait and 16 or 24), -- 3900
						cy, -- 3900
						toColor(valCol), -- 3900
						1, -- 3900
						0.5, -- 3900
						"Right", -- 3900
						1, -- 3900
						active and 1 or 0.86, -- 3900
						0.08 -- 3900
					) -- 3900
				end -- 3900
			end -- 3900
			i = i + 1 -- 3837
		end -- 3837
	end -- 3837
	local backY = portrait and pfr.bottomY + 10 or 40 + frame.safe.bottom * 0.45 -- 3905
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 3906
	texts:put( -- 3907
		"xs", -- 3907
		portrait and fitVisualText(hint, w - marginX * 2, 15) or hint, -- 3907
		w * 0.5, -- 3907
		portrait and backY + 8 or backY + 14, -- 3907
		toColor(PALETTE.textDim), -- 3907
		0.5, -- 3907
		0.5, -- 3907
		"Center", -- 3907
		1.2, -- 3907
		0.84, -- 3907
		0.08 -- 3907
	) -- 3907
	local clampStepRowIds = { -- 3910
		"masterVol", -- 3910
		"bgmVol", -- 3910
		"sfxVol", -- 3910
		"voiceVol", -- 3910
		"deadzone", -- 3910
		"touchOpacity", -- 3910
		"touchScale" -- 3910
	} -- 3910
	local function isClampStepRow(id) -- 3911
		return __TS__ArrayIndexOf(clampStepRowIds, id) >= 0 -- 3911
	end -- 3911
	if frame.rightClick then -- 3911
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 3911
			self.settingsSelected = hoverRow -- 3915
			applyDelta(rows[hoverRow + 1].id, -1) -- 3916
			self:resetInput() -- 3917
			return false -- 3918
		end -- 3918
		self:emitSound("back") -- 3920
		return true -- 3921
	end -- 3921
	if wheelOnValueRow then -- 3921
		self.settingsSelected = hoverRow -- 3924
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 3925
		self:resetInput() -- 3926
		return false -- 3927
	end -- 3927
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 3930
	if hit >= 0 then -- 3930
		self.settingsSelected = hit -- 3932
		local rowId = rows[hit + 1].id -- 3933
		local clickDelta = isClampStepRow(rowId) and 1 or 2 -- 3934
		if rowId ~= "back" then -- 3934
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 3934
				clickDelta = -1 -- 3937
			elseif frame.pointer.x >= incMinX then -- 3937
				clickDelta = 1 -- 3939
			end -- 3939
		end -- 3939
		if applyDelta(rowId, clickDelta) then -- 3939
			return true -- 3943
		end -- 3943
		self:resetInput() -- 3945
		return false -- 3946
	end -- 3946
	if frame.keys.left or frame.prevTab then -- 3946
		local id = rows[self.settingsSelected + 1].id -- 3949
		if id ~= "back" then -- 3949
			applyDelta(id, -1) -- 3951
			self:resetInput() -- 3952
		end -- 3952
		return false -- 3954
	end -- 3954
	if frame.keys.right or frame.nextTab then -- 3954
		local id = rows[self.settingsSelected + 1].id -- 3957
		if id ~= "back" then -- 3957
			applyDelta(id, 1) -- 3959
			self:resetInput() -- 3960
		end -- 3960
		return false -- 3962
	end -- 3962
	if frame.keys.confirm then -- 3962
		local id = rows[self.settingsSelected + 1].id -- 3965
		if applyDelta( -- 3965
			id, -- 3966
			isClampStepRow(id) and 1 or 2 -- 3966
		) then -- 3966
			return true -- 3967
		end -- 3967
		self:resetInput() -- 3969
		return false -- 3970
	end -- 3970
	return false -- 3972
end -- 3725
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots, isTutorialStage) -- 3980
	if assistHintsEnabled == nil then -- 3980
		assistHintsEnabled = true -- 3991
	end -- 3991
	if safeUi == nil then -- 3991
		safeUi = ZERO_SAFE_INSETS -- 3993
	end -- 3993
	if isMaleRoguelike == nil then -- 3993
		isMaleRoguelike = false -- 3994
	end -- 3994
	if showLedgerEntry == nil then -- 3994
		showLedgerEntry = false -- 3995
	end -- 3995
	if canSaveSlots == nil then -- 3995
		canSaveSlots = false -- 3997
	end -- 3997
	if isTutorialStage == nil then -- 3997
		isTutorialStage = false -- 3998
	end -- 3998
	self.time = self.time + dt -- 4000
	local frame = self:readFrame(input, uiScale, safeUi) -- 4001
	if self.unsavedExit ~= nil then -- 4001
		return self:drawUnsavedExit( -- 4004
			self.unsavedExit, -- 4004
			frame, -- 4004
			uiDraw, -- 4004
			uiInkDraw, -- 4004
			uiArt, -- 4004
			texts, -- 4004
			w, -- 4004
			h -- 4004
		) -- 4004
	end -- 4004
	if self.pauseShowControls then -- 4004
		local allowReload = isMaleRoguelike or input.settings.reloadTipSeen -- 4008
		local ctrlAct = self:drawControls( -- 4009
			dt, -- 4009
			frame, -- 4009
			uiDraw, -- 4009
			uiInkDraw, -- 4009
			uiArt, -- 4009
			uiGlow, -- 4009
			texts, -- 4009
			w, -- 4009
			h, -- 4009
			"返回暂停", -- 4009
			false, -- 4009
			allowReload -- 4009
		) -- 4009
		if ctrlAct.type == "backTitle" then -- 4009
			self.pauseShowControls = false -- 4011
			self:resetInput() -- 4012
		end -- 4012
		return {type = "none"} -- 4014
	end -- 4014
	if self.pauseShowSettings then -- 4014
		if self:drawPauseSettings( -- 4014
			frame, -- 4018
			input, -- 4018
			uiDraw, -- 4018
			uiInkDraw, -- 4018
			uiArt, -- 4018
			uiGlow, -- 4018
			texts, -- 4018
			w, -- 4018
			h -- 4018
		) then -- 4018
			self.pauseShowSettings = false -- 4019
			self:resetInput() -- 4020
		end -- 4020
		return {type = "none"} -- 4022
	end -- 4022
	if self.pauseShowSaves then -- 4022
		local saveAct = self:drawSavesPanel( -- 4026
			frame, -- 4026
			uiDraw, -- 4026
			uiInkDraw, -- 4026
			uiArt, -- 4026
			uiGlow, -- 4026
			texts, -- 4026
			w, -- 4026
			h, -- 4026
			true, -- 4026
			canSaveSlots -- 4026
		) -- 4026
		if saveAct.type == "backPause" then -- 4026
			self.pauseShowSaves = false -- 4028
			self:resetInput() -- 4029
			return {type = "none"} -- 4030
		end -- 4030
		if saveAct.type == "loadSlot" then -- 4030
			self.pauseShowSaves = false -- 4033
			return saveAct -- 4034
		end -- 4034
		return saveAct -- 4036
	end -- 4036
	if frame.back or frame.rightClick then -- 4036
		self.pauseShowControls = false -- 4040
		self.pauseShowSettings = false -- 4041
		self.pauseShowSaves = false -- 4042
		self:emitSound("pauseClose") -- 4043
		return {type = "resume"} -- 4044
	end -- 4044
	local allowFs = canToggleFullscreen() -- 4047
	local allowQuit = canQuitApp() -- 4048
	local pauseItems = __TS__ArrayFilter( -- 4049
		PAUSE_ITEMS, -- 4049
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) and (not isTutorialStage or item.id ~= "saves") end -- 4049
	) -- 4049
	if self.pauseSelected >= #pauseItems then -- 4049
		self.pauseSelected = 0 -- 4056
	end -- 4056
	local portrait = isPortraitCanvas(w, h) -- 4059
	local pfr = computePortraitFrame(w, h, frame.safe) -- 4060
	uiDraw:drawRect( -- 4061
		Rect(0, 0, w, h), -- 4061
		Color(8, 10, 16, 102) -- 4061
	) -- 4061
	if portrait then -- 4061
		fillVGradRect( -- 4063
			uiDraw, -- 4063
			0, -- 4063
			0, -- 4063
			w, -- 4063
			h * 0.68, -- 4063
			Color(9, 11, 18, 238), -- 4063
			Color(10, 13, 21, 0) -- 4063
		) -- 4063
	else -- 4063
		fillHGradRect( -- 4065
			uiDraw, -- 4065
			0, -- 4065
			0, -- 4065
			w * 0.27 + frame.safe.left, -- 4065
			h, -- 4065
			Color(9, 11, 18, 232), -- 4065
			Color(10, 13, 21, 198) -- 4065
		) -- 4065
		fillHGradRect( -- 4066
			uiDraw, -- 4066
			w * 0.27 + frame.safe.left, -- 4066
			0, -- 4066
			w * 0.21, -- 4066
			h, -- 4066
			Color(10, 13, 21, 198), -- 4066
			Color(10, 13, 21, 0) -- 4066
		) -- 4066
	end -- 4066
	local menuX = portrait and pfr.marginX or 110 + frame.safe.left * 0.6 -- 4069
	local veryCompact = #pauseItems >= 10 -- 4070
	local compact = #pauseItems > 8 -- 4071
	local headY = portrait and pfr.topY or (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 4072
	if portrait then -- 4072
		drawSilkVeil( -- 4076
			uiDraw, -- 4076
			uiArt, -- 4076
			"pause_veil_p", -- 4076
			w * 0.5, -- 4076
			headY - 60, -- 4076
			w - pfr.marginX * 0.8, -- 4076
			96, -- 4076
			PALETTE.inkWash, -- 4076
			0.42, -- 4076
			0 -- 4076
		) -- 4076
	else -- 4076
		uiArt:tryPlace( -- 4078
			"ink_vstream", -- 4078
			"pause_vstream", -- 4078
			menuX - 32, -- 4078
			h * 0.5, -- 4078
			34, -- 4078
			h * 0.78, -- 4078
			{ -- 4078
				color = toColor(PALETTE.silkDim), -- 4079
				opacity = 0.48, -- 4079
				layer = 1 -- 4079
			} -- 4079
		) -- 4079
		drawMistCurve( -- 4081
			uiArt, -- 4081
			"pause_mist", -- 4081
			menuX + 118, -- 4081
			headY - 8, -- 4081
			290, -- 4081
			72, -- 4081
			PALETTE.jadeMist, -- 4081
			0.2, -- 4081
			-1 -- 4081
		) -- 4081
	end -- 4081
	texts:put( -- 4084
		"banner", -- 4084
		"暂歇", -- 4084
		menuX + (portrait and 0 or 16), -- 4084
		headY, -- 4084
		toColor(PALETTE.textBright), -- 4084
		0, -- 4084
		0.5, -- 4084
		"Left", -- 4084
		portrait and 5 or 10, -- 4084
		0.98, -- 4084
		0.1 -- 4084
	) -- 4084
	texts:put( -- 4085
		"xs", -- 4085
		"月夜暂驻 · 卷页留痕", -- 4085
		menuX + (portrait and 2 or 18), -- 4085
		headY - (portrait and 34 or 36), -- 4085
		toColor(PALETTE.textDim), -- 4085
		0, -- 4085
		0.5, -- 4085
		"Left", -- 4085
		1.6, -- 4085
		0.8, -- 4085
		0.08 -- 4085
	) -- 4085
	drawHairline( -- 4086
		uiInkDraw, -- 4086
		uiArt, -- 4086
		"pause_div", -- 4086
		portrait and w * 0.5 or menuX + 124, -- 4086
		headY - (portrait and 50 or 56), -- 4086
		portrait and w - menuX * 2 or 240, -- 4086
		PALETTE.silkDim, -- 4086
		0.58, -- 4086
		true, -- 4086
		2 -- 4086
	) -- 4086
	local touchPause = frame.mode == "touch" -- 4088
	local portraitRowH = 56 -- 4089
	local rowStep = veryCompact and (touchPause and 39 or 37) or (compact and 42 or 46) -- 4090
	local rowH = veryCompact and (touchPause and 36 or 32) or (compact and (touchPause and 40 or 36) or 38) -- 4091
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 4092
	if portrait then -- 4092
		local listTop = headY - 86 -- 4094
		local listBottom = pfr.bottomY + 46 -- 4095
		local avail = math.max(#pauseItems * 48, listTop - listBottom) -- 4096
		rowStep = math.min( -- 4097
			62, -- 4097
			math.floor(avail / #pauseItems) -- 4097
		) -- 4097
		rowH = math.min(portraitRowH, rowStep - 6) -- 4098
		firstY = listTop - rowH -- 4099
	end -- 4099
	local rowW = portrait and w - menuX * 2 or 286 -- 4101
	local boxes = {} -- 4102
	local i = 0 -- 4103
	do -- 4103
		i = 0 -- 4104
		while i < #pauseItems do -- 4104
			boxes[#boxes + 1] = Rect(portrait and menuX or menuX - 10, firstY - i * rowStep, rowW, rowH) -- 4105
			i = i + 1 -- 4104
		end -- 4104
	end -- 4104
	local prevPauseSel = self.pauseSelected -- 4107
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 4108
	if self.pauseSelected ~= prevPauseSel then -- 4108
		self:emitSound("hover") -- 4110
	end -- 4110
	do -- 4110
		i = 0 -- 4113
		while i < #pauseItems do -- 4113
			local iy = boxes[i + 1].y -- 4114
			local active = self.pauseSelected == i -- 4115
			local cy = iy + rowH * 0.5 -- 4116
			local shiftX = active and 10 or 0 -- 4117
			local item = pauseItems[i + 1] -- 4118
			local label = item.zh -- 4119
			if item.id == "retry" and isTutorialStage then -- 4119
				label = "重练当前小节" -- 4121
			elseif item.id == "chapters" and isTutorialStage then -- 4121
				label = "跳过当前小节" -- 4123
			elseif item.id == "retry" and isMaleRoguelike then -- 4123
				label = "重开本轮护送" -- 4125
			elseif item.id == "assist" then -- 4125
				label = assistHintsEnabled and "游戏辅助：开" or "游戏辅助：关" -- 4127
			elseif item.id == "fullscreen" then -- 4127
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 4129
			elseif item.id == "settings" then -- 4129
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 4131
			end -- 4131
			if active then -- 4131
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 4135
				drawSilkRibbon( -- 4136
					uiDraw, -- 4136
					uiArt, -- 4136
					"pause_rib_" .. tostring(i), -- 4136
					portrait and menuX + rowW * 0.5 or menuX + 116, -- 4136
					cy, -- 4136
					portrait and rowW - 8 or 282, -- 4136
					rowH, -- 4136
					PALETTE.rougeSoft, -- 4136
					0.54 * breathe, -- 4136
					0 -- 4136
				) -- 4136
				drawHairline( -- 4137
					uiInkDraw, -- 4137
					uiArt, -- 4137
					"pause_line_" .. tostring(i), -- 4137
					portrait and w * 0.5 or menuX + 106, -- 4137
					iy + 3, -- 4137
					portrait and rowW - 70 or 210, -- 4137
					PALETTE.silkLine, -- 4137
					0.42 * breathe, -- 4137
					false, -- 4137
					2 -- 4137
				) -- 4137
				drawBlossomDot( -- 4138
					uiInkDraw, -- 4138
					uiArt, -- 4138
					"pause_dot_" .. tostring(i), -- 4138
					menuX + (portrait and 16 or 12), -- 4138
					cy, -- 4138
					15, -- 4138
					PALETTE.rouge, -- 4138
					0.96, -- 4138
					4 -- 4138
				) -- 4138
				fillRadialGlow( -- 4139
					uiGlow, -- 4139
					menuX + (portrait and 16 or 12), -- 4139
					cy, -- 4139
					22, -- 4139
					16, -- 4139
					toColor(PALETTE.rouge, 26 * breathe), -- 4139
					Color(182, 58, 56, 0), -- 4139
					10 -- 4139
				) -- 4139
			else -- 4139
				drawBlossomDot( -- 4141
					uiInkDraw, -- 4141
					uiArt, -- 4141
					"pause_dot_" .. tostring(i), -- 4141
					menuX + (portrait and 16 or 12), -- 4141
					cy, -- 4141
					8, -- 4141
					PALETTE.silkDim, -- 4141
					0.4, -- 4141
					3 -- 4141
				) -- 4141
			end -- 4141
			texts:put( -- 4144
				compact and not portrait and "sm" or "md", -- 4145
				label, -- 4146
				menuX + (portrait and 44 or 32) + shiftX, -- 4147
				cy, -- 4148
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 4149
				0, -- 4150
				0.5, -- 4151
				"Left", -- 4152
				active and 3.4 or 2.2, -- 4153
				active and 1 or 0.88, -- 4154
				0.1 -- 4155
			) -- 4155
			i = i + 1 -- 4113
		end -- 4113
	end -- 4113
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 4159
	if portrait then -- 4159
		texts:put( -- 4161
			"xs", -- 4161
			fitVisualText(pauseFooter, w - menuX * 2, 15), -- 4161
			w * 0.5, -- 4161
			pfr.bottomY + 14, -- 4161
			toColor(PALETTE.textDim), -- 4161
			0.5, -- 4161
			0.5, -- 4161
			"Center", -- 4161
			1.2, -- 4161
			0.86, -- 4161
			0.08 -- 4161
		) -- 4161
	else -- 4161
		texts:put( -- 4163
			"xs", -- 4163
			pauseFooter, -- 4163
			menuX + 12, -- 4163
			38 + frame.safe.bottom * 0.4, -- 4163
			toColor(PALETTE.textDim), -- 4163
			0, -- 4163
			0.5, -- 4163
			"Left", -- 4163
			1.2, -- 4163
			0.86, -- 4163
			0.08 -- 4163
		) -- 4163
	end -- 4163
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 4166
	if hit >= 0 or frame.keys.confirm then -- 4166
		local idx = hit >= 0 and hit or self.pauseSelected -- 4168
		local id = pauseItems[idx + 1].id -- 4169
		if id == "controls" then -- 4169
			self.tutorialBook:reset(frame.mode) -- 4171
			self.controlsTab = self.tutorialBook.modeTab -- 4172
			self.controlsTabManual = false -- 4173
			self.pauseShowControls = true -- 4174
			self:emitSound("confirm") -- 4175
			self:resetInput() -- 4176
			return {type = "none"} -- 4177
		end -- 4177
		if id == "settings" then -- 4177
			self:openPauseSettings() -- 4180
			self:emitSound("confirm") -- 4181
			return {type = "none"} -- 4182
		end -- 4182
		if id == "saves" then -- 4182
			self:openSaves(true) -- 4185
			self:emitSound("confirm") -- 4186
			return {type = "none"} -- 4187
		end -- 4187
		if id == "ledger" then -- 4187
			if onOpenLedger ~= nil then -- 4187
				onOpenLedger() -- 4191
			end -- 4191
			self.pauseShowControls = false -- 4193
			self.pauseShowSettings = false -- 4194
			self:emitSound("confirm") -- 4195
			return {type = "resume"} -- 4196
		end -- 4196
		if id == "assist" then -- 4196
			if onToggleAssist ~= nil then -- 4196
				onToggleAssist() -- 4200
			end -- 4200
			self:emitSound("toggle") -- 4202
			self:resetInput() -- 4203
			return {type = "none"} -- 4204
		end -- 4204
		if id == "fullscreen" then -- 4204
			self:emitSound("toggle") -- 4207
			self:resetInput() -- 4208
			return {type = "toggleFullscreen"} -- 4209
		end -- 4209
		self.pauseShowControls = false -- 4211
		self.pauseShowSettings = false -- 4212
		if id == "resume" then -- 4212
			self:emitSound("pauseClose") -- 4213
			return {type = "resume"} -- 4213
		end -- 4213
		if id == "retry" then -- 4213
			self:emitSound("confirm") -- 4215
			return {type = isTutorialStage and "tutorialResetStep" or "retry"} -- 4216
		end -- 4216
		if id == "chapters" then -- 4216
			self:emitSound("confirm") -- 4219
			return {type = isTutorialStage and "tutorialSkipStep" or "openChapters"} -- 4220
		end -- 4220
		if id == "quit" then -- 4220
			self:emitSound("back") -- 4222
			return {type = "quit"} -- 4222
		end -- 4222
		self:emitSound("back") -- 4223
		return {type = "toTitle"} -- 4224
	end -- 4224
	return {type = "none"} -- 4226
end -- 3980
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 4233
	if frame.back or frame.rightClick then -- 4233
		self:emitSound("back") -- 4244
		return {type = "backTitle"} -- 4245
	end -- 4245
	uiDraw:drawRect( -- 4249
		Rect(0, 0, w, h), -- 4249
		Color(7, 9, 15, 214) -- 4249
	) -- 4249
	local cx = w * 0.5 -- 4250
	local portrait = isPortraitCanvas(w, h) -- 4251
	local pfr = computePortraitFrame(w, h, frame.safe) -- 4252
	local reunion = self.epilogueEnding == "reunion" -- 4253
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 4254
	drawMistCurve( -- 4255
		uiArt, -- 4255
		"ep_mist", -- 4255
		cx, -- 4255
		h * (portrait and 0.7 or 0.62), -- 4255
		portrait and math.min(w * 0.9, 520) or 620, -- 4255
		portrait and 100 or 120, -- 4255
		accentCol, -- 4255
		0.2, -- 4255
		0 -- 4255
	) -- 4255
	fillRadialGlow( -- 4256
		uiGlow, -- 4256
		cx, -- 4256
		h * (portrait and 0.76 or 0.68), -- 4256
		portrait and 190 or 220, -- 4256
		portrait and 120 or 140, -- 4256
		toColor(accentCol, 28), -- 4256
		Color(10, 14, 22, 0), -- 4256
		18 -- 4256
	) -- 4256
	local titleY = portrait and h * 0.78 or h * 0.72 -- 4259
	local titleCx = portrait and cx - math.min(90, w * 0.17) or cx - 18 -- 4260
	texts:put( -- 4261
		"title", -- 4261
		"向西守望", -- 4261
		titleCx, -- 4261
		titleY, -- 4261
		toColor(PALETTE.textBright), -- 4261
		0.5, -- 4261
		0.5, -- 4261
		"Center", -- 4261
		portrait and 8 or 12, -- 4261
		0.98, -- 4261
		0.12 -- 4261
	) -- 4261
	drawLoneSeal( -- 4262
		uiInkDraw, -- 4262
		uiArt, -- 4262
		texts, -- 4262
		"ep_seal", -- 4262
		cx + (portrait and math.min(120, w * 0.24) or 148), -- 4262
		titleY - 2, -- 4262
		24, -- 4262
		46, -- 4262
		"守", -- 4262
		"望", -- 4262
		PALETTE.sealRed, -- 4262
		PALETTE.sealText, -- 4262
		0.94, -- 4262
		4 -- 4262
	) -- 4262
	drawHairline( -- 4263
		uiInkDraw, -- 4263
		uiArt, -- 4263
		"ep_div", -- 4263
		cx, -- 4263
		titleY - (portrait and 50 or 46), -- 4263
		portrait and math.min(w * 0.72, 360) or 360, -- 4263
		PALETTE.silkDim, -- 4263
		0.62, -- 4263
		true, -- 4263
		2 -- 4263
	) -- 4263
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 4265
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 4266
	texts:put( -- 4269
		"md", -- 4269
		endingTitle, -- 4269
		cx, -- 4269
		titleY - 76, -- 4269
		toColor(PALETTE.amberCore), -- 4269
		0.5, -- 4269
		0.5, -- 4269
		"Center", -- 4269
		3.2, -- 4269
		0.96, -- 4269
		0.08 -- 4269
	) -- 4269
	local verseBottomY = titleY - 114 -- 4270
	if portrait then -- 4270
		local verseWrap = wrapBlock(verse, w - pfr.marginX * 2, 18, 1) -- 4272
		local vi = 0 -- 4273
		do -- 4273
			vi = 0 -- 4274
			while vi < #verseWrap.lines do -- 4274
				texts:put( -- 4275
					"sm", -- 4275
					verseWrap.lines[vi + 1], -- 4275
					cx, -- 4275
					titleY - 110 - vi * 24, -- 4275
					toColor(PALETTE.textMid), -- 4275
					0.5, -- 4275
					0.5, -- 4275
					"Center", -- 4275
					1, -- 4275
					0.92, -- 4275
					0.08 -- 4275
				) -- 4275
				vi = vi + 1 -- 4274
			end -- 4274
		end -- 4274
		verseBottomY = titleY - 110 - (#verseWrap.lines - 1) * 24 -- 4277
	else -- 4277
		texts:put( -- 4279
			"sm", -- 4279
			verse, -- 4279
			cx, -- 4279
			titleY - 114, -- 4279
			toColor(PALETTE.textMid), -- 4279
			0.5, -- 4279
			0.5, -- 4279
			"Center", -- 4279
			1, -- 4279
			0.92, -- 4279
			0.08 -- 4279
		) -- 4279
	end -- 4279
	if self.epilogueBothCleared then -- 4279
		local wellW = portrait and w - pfr.marginX * 2 or 560 -- 4283
		local wellText = "双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光" -- 4284
		if portrait then -- 4284
			local wellWrap = wrapBlock(wellText, wellW - 24, 15, 1) -- 4286
			local veilH = 26 + (#wellWrap.lines - 1) * 20 -- 4287
			local veilY = verseBottomY - 26 - veilH * 0.5 -- 4288
			drawSilkVeil( -- 4289
				uiDraw, -- 4289
				uiArt, -- 4289
				"ep_well_veil", -- 4289
				cx, -- 4289
				veilY, -- 4289
				wellW, -- 4289
				veilH, -- 4289
				PALETTE.inkWarm, -- 4289
				0.68, -- 4289
				0 -- 4289
			) -- 4289
			local firstY = veilY + (#wellWrap.lines - 1) * 10 -- 4290
			local wi = 0 -- 4291
			do -- 4291
				wi = 0 -- 4292
				while wi < #wellWrap.lines do -- 4292
					texts:put( -- 4293
						"xs", -- 4293
						wellWrap.lines[wi + 1], -- 4293
						cx, -- 4293
						firstY - wi * 20, -- 4293
						toColor(PALETTE.cyanCore), -- 4293
						0.5, -- 4293
						0.5, -- 4293
						"Center", -- 4293
						1, -- 4293
						0.9, -- 4293
						0.08 -- 4293
					) -- 4293
					wi = wi + 1 -- 4292
				end -- 4292
			end -- 4292
		else -- 4292
			drawSilkVeil( -- 4296
				uiDraw, -- 4296
				uiArt, -- 4296
				"ep_well_veil", -- 4296
				cx, -- 4296
				titleY - 152, -- 4296
				wellW, -- 4296
				30, -- 4296
				PALETTE.inkWarm, -- 4296
				0.68, -- 4296
				0 -- 4296
			) -- 4296
			texts:put( -- 4297
				"xs", -- 4297
				wellText, -- 4297
				cx, -- 4297
				titleY - 152, -- 4297
				toColor(PALETTE.cyanCore), -- 4297
				0.5, -- 4297
				0.5, -- 4297
				"Center", -- 4297
				1, -- 4297
				0.9, -- 4297
				0.08 -- 4297
			) -- 4297
		end -- 4297
	end -- 4297
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 4301
	local btnW = portrait and w - pfr.marginX * 2 or 286 -- 4306
	local btnH = portrait and 58 or 44 -- 4307
	local gap = portrait and 14 or 14 -- 4308
	local minBaseY = portrait and pfr.bottomY + 48 + (#items - 1) * (btnH + gap) or math.max(150, h * 0.34) -- 4309
	local baseY = portrait and math.max(minBaseY, h * 0.34) or math.max(150, h * 0.34) -- 4312
	local boxes = {} -- 4313
	local i = 0 -- 4314
	do -- 4314
		i = 0 -- 4315
		while i < #items do -- 4315
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 4316
			i = i + 1 -- 4315
		end -- 4315
	end -- 4315
	local prevEpSel = self.epilogueSelected -- 4318
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 4319
	if self.epilogueSelected ~= prevEpSel then -- 4319
		self:emitSound("hover") -- 4321
	end -- 4321
	do -- 4321
		i = 0 -- 4324
		while i < #items do -- 4324
			local box = boxes[i + 1] -- 4325
			local active = self.epilogueSelected == i -- 4326
			local cy = box.y + box.height * 0.5 -- 4327
			if active then -- 4327
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 4329
				drawSilkRibbon( -- 4330
					uiDraw, -- 4330
					uiArt, -- 4330
					"ep_rib_" .. tostring(i), -- 4330
					cx, -- 4330
					cy, -- 4330
					btnW + 24, -- 4330
					btnH, -- 4330
					PALETTE.rougeSoft, -- 4330
					0.62 * breathe, -- 4330
					0 -- 4330
				) -- 4330
				drawHairline( -- 4331
					uiInkDraw, -- 4331
					uiArt, -- 4331
					"ep_line_" .. tostring(i), -- 4331
					cx, -- 4331
					box.y + 3, -- 4331
					btnW - 44, -- 4331
					PALETTE.silkLine, -- 4331
					0.48 * breathe, -- 4331
					false, -- 4331
					2 -- 4331
				) -- 4331
				drawBlossomDot( -- 4332
					uiInkDraw, -- 4332
					uiArt, -- 4332
					"ep_dot_" .. tostring(i), -- 4332
					box.x + (portrait and 30 or 22), -- 4332
					cy, -- 4332
					13, -- 4332
					PALETTE.rouge, -- 4332
					0.96, -- 4332
					4 -- 4332
				) -- 4332
			else -- 4332
				drawSilkVeil( -- 4334
					uiDraw, -- 4334
					uiArt, -- 4334
					"ep_idle_" .. tostring(i), -- 4334
					cx, -- 4334
					cy, -- 4334
					btnW, -- 4334
					btnH - 2, -- 4334
					PALETTE.inkWash, -- 4334
					0.58, -- 4334
					0 -- 4334
				) -- 4334
				drawBlossomDot( -- 4335
					uiInkDraw, -- 4335
					uiArt, -- 4335
					"ep_dot_" .. tostring(i), -- 4335
					box.x + (portrait and 30 or 22), -- 4335
					cy, -- 4335
					8, -- 4335
					PALETTE.silkDim, -- 4335
					0.42, -- 4335
					3 -- 4335
				) -- 4335
			end -- 4335
			texts:put( -- 4337
				"sm", -- 4338
				items[i + 1].zh, -- 4339
				cx + 6, -- 4340
				cy, -- 4341
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 4342
				0.5, -- 4343
				0.5, -- 4344
				"Center", -- 4345
				active and 2.6 or 1.6, -- 4346
				active and 1 or 0.88, -- 4347
				0.08 -- 4348
			) -- 4348
			i = i + 1 -- 4324
		end -- 4324
	end -- 4324
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 4352
	if portrait then -- 4352
		texts:put( -- 4354
			"xs", -- 4354
			fitVisualText(footer, w - pfr.marginX * 2, 15), -- 4354
			cx, -- 4354
			pfr.bottomY + 16, -- 4354
			toColor(PALETTE.textDim), -- 4354
			0.5, -- 4354
			0.5, -- 4354
			"Center", -- 4354
			1.2, -- 4354
			0.84, -- 4354
			0.08 -- 4354
		) -- 4354
	else -- 4354
		texts:put( -- 4356
			"xs", -- 4356
			footer, -- 4356
			cx, -- 4356
			38 + frame.safe.bottom * 0.4, -- 4356
			toColor(PALETTE.textDim), -- 4356
			0.5, -- 4356
			0.5, -- 4356
			"Center", -- 4356
			1.2, -- 4356
			0.84, -- 4356
			0.08 -- 4356
		) -- 4356
	end -- 4356
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 4359
	if hit >= 0 or frame.keys.confirm then -- 4359
		local idx = hit >= 0 and hit or self.epilogueSelected -- 4361
		local id = items[idx + 1].id -- 4362
		if id == "history" then -- 4362
			self:emitSound("confirm") -- 4363
			return {type = "openHistory"} -- 4363
		end -- 4363
		if id == "replay" then -- 4363
			self:emitSound("start") -- 4364
			return {type = "replayStory"} -- 4364
		end -- 4364
		self:emitSound("back") -- 4365
		return {type = "backTitle"} -- 4366
	end -- 4366
	return {type = "none"} -- 4368
end -- 4233
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 4375
	if frame.back or frame.rightClick then -- 4375
		self:emitSound("back") -- 4386
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4387
	end -- 4387
	local total = #HISTORY_CARDS -- 4390
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 or frame.swipeRight then -- 4390
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 4392
		self:emitSound("toggle") -- 4393
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 or frame.swipeLeft then -- 4393
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 4395
		self:emitSound("toggle") -- 4396
	end -- 4396
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 4398
	uiDraw:drawRect( -- 4400
		Rect(0, 0, w, h), -- 4400
		Color(7, 9, 15, 206) -- 4400
	) -- 4400
	local cx = w * 0.5 -- 4401
	local portrait = isPortraitCanvas(w, h) -- 4402
	local pfr = computePortraitFrame(w, h, frame.safe) -- 4403
	local touchNavP = frame.mode == "touch" -- 4404
	local navHp = portrait and (touchNavP and 44 or 38) or 34 -- 4405
	local navYp = portrait and pfr.bottomY + 10 or 0 -- 4406
	local pageW = portrait and w - pfr.marginX * 2 or math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 4407
	local pageH = portrait and math.max(360, pfr.topY + 8 - (navYp + navHp + 16)) or math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 4410
	local px = cx - pageW * 0.5 -- 4413
	local py = portrait and navYp + navHp + 16 or (h - pageH) * 0.5 + 14 -- 4414
	local midY = py + pageH * 0.5 -- 4415
	uiArt:tryPlace( -- 4417
		"ink_frame_mask", -- 4417
		"hist_shadow", -- 4417
		cx, -- 4417
		midY - 6, -- 4417
		pageW + 52, -- 4417
		pageH + 46, -- 4417
		{ -- 4417
			color = toColor(PALETTE.voidDark), -- 4418
			opacity = 0.84, -- 4418
			layer = -1 -- 4418
		} -- 4418
	) -- 4418
	if not uiArt:tryPlace( -- 4418
		"ink_song_paper", -- 4420
		"hist_paper", -- 4420
		cx, -- 4420
		midY, -- 4420
		pageW, -- 4420
		pageH, -- 4420
		{opacity = 0.98, layer = 1} -- 4420
	) then -- 4420
		uiDraw:drawRect( -- 4421
			Rect(px, py, pageW, pageH), -- 4421
			toColor(PALETTE.xuanPaper, 248), -- 4421
			1, -- 4421
			toColor(PALETTE.silkDim, 180) -- 4421
		) -- 4421
	end -- 4421
	fillRadialGlow( -- 4423
		uiGlow, -- 4423
		cx, -- 4423
		midY + 40, -- 4423
		260, -- 4423
		140, -- 4423
		Color(236, 224, 202, 16), -- 4423
		Color(236, 224, 202, 0), -- 4423
		14 -- 4423
	) -- 4423
	local inX = px + 42 -- 4426
	local inY = py + 32 -- 4427
	local inW = pageW - 84 -- 4428
	local inH = pageH - 64 -- 4429
	local redSilk = toColor(PALETTE.rouge, 118) -- 4430
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 4431
	uiInkDraw:drawRect( -- 4432
		Rect(inX, inY, inW, inH), -- 4432
		Color(0, 0, 0, 0), -- 4432
		0.95, -- 4432
		redSilk -- 4432
	) -- 4432
	uiInkDraw:drawRect( -- 4433
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 4433
		Color(0, 0, 0, 0), -- 4433
		0.55, -- 4433
		redSilkFaint -- 4433
	) -- 4433
	local headY = inY + inH - 30 -- 4436
	texts:put( -- 4437
		"md", -- 4437
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 4437
		inX + 20, -- 4437
		headY, -- 4437
		toColor(PALETTE.xuanInk), -- 4437
		0, -- 4437
		0.5, -- 4437
		"Left", -- 4437
		2, -- 4437
		0.96, -- 4437
		0 -- 4437
	) -- 4437
	texts:put( -- 4438
		"xs", -- 4438
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 4438
		inX + inW - 20, -- 4438
		headY, -- 4438
		toColor(PALETTE.rouge), -- 4438
		1, -- 4438
		0.5, -- 4438
		"Right", -- 4438
		1.8, -- 4438
		0.88, -- 4438
		0 -- 4438
	) -- 4438
	uiInkDraw:drawSegment( -- 4439
		Vec2(inX + 14, headY - 22), -- 4439
		Vec2(inX + inW - 14, headY - 22), -- 4439
		0.85, -- 4439
		redSilk -- 4439
	) -- 4439
	texts:put( -- 4442
		"xs", -- 4442
		card.subtitle, -- 4442
		inX + 20, -- 4442
		headY - 42, -- 4442
		toColor(PALETTE.xuanInkSub), -- 4442
		0, -- 4442
		0.5, -- 4442
		"Left", -- 4442
		1.4, -- 4442
		0.86, -- 4442
		0 -- 4442
	) -- 4442
	local function wrapZh(src, maxUnits) -- 4445
		local out = {} -- 4446
		local buf = "" -- 4447
		local units = 0 -- 4448
		local ci = 0 -- 4449
		while ci < #src do -- 4449
			local b = __TS__StringCharCodeAt(src, ci) -- 4451
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 4452
			local ch = __TS__StringSlice(src, ci, ci + step) -- 4453
			local u = b < 128 and 0.56 or 1.02 -- 4454
			if units + u > maxUnits and buf ~= "" then -- 4454
				out[#out + 1] = buf -- 4456
				buf = ch -- 4457
				units = u -- 4458
			else -- 4458
				buf = buf .. ch -- 4460
				units = units + u -- 4461
			end -- 4461
			ci = ci + step -- 4463
		end -- 4463
		if buf ~= "" then -- 4463
			out[#out + 1] = buf -- 4466
		end -- 4466
		return out -- 4468
	end -- 4445
	local charsPerLine = portrait and math.max( -- 4471
		14, -- 4472
		math.floor((inW - 44) / 20) -- 4472
	) or math.max( -- 4472
		24, -- 4473
		math.floor((inW - 44) / 20) -- 4473
	) -- 4473
	local cursorY = headY - (portrait and 84 or 76) -- 4474
	local pi = 0 -- 4475
	do -- 4475
		pi = 0 -- 4476
		while pi < #card.paragraphs do -- 4476
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 4477
			local li = 0 -- 4478
			do -- 4478
				li = 0 -- 4479
				while li < #lines do -- 4479
					texts:put( -- 4480
						"sm", -- 4480
						lines[li + 1], -- 4480
						inX + 22, -- 4480
						cursorY, -- 4480
						toColor(PALETTE.xuanInk), -- 4480
						0, -- 4480
						0.5, -- 4480
						"Left", -- 4480
						0.6, -- 4480
						0.94, -- 4480
						0 -- 4480
					) -- 4480
					cursorY = cursorY - (portrait and 28 or 30) -- 4481
					li = li + 1 -- 4479
				end -- 4479
			end -- 4479
			cursorY = cursorY - 12 -- 4483
			pi = pi + 1 -- 4476
		end -- 4476
	end -- 4476
	local footY = inY + 26 -- 4487
	uiInkDraw:drawSegment( -- 4488
		Vec2(inX + 14, footY + 20), -- 4488
		Vec2(inX + inW - 14, footY + 20), -- 4488
		0.6, -- 4488
		redSilkFaint -- 4488
	) -- 4488
	texts:put( -- 4489
		"xs", -- 4489
		card.footnote, -- 4489
		inX + 20, -- 4489
		footY, -- 4489
		toColor(PALETTE.xuanInkSub), -- 4489
		0, -- 4489
		0.5, -- 4489
		"Left", -- 4489
		0.4, -- 4489
		0.84, -- 4489
		0 -- 4489
	) -- 4489
	local touchNav = frame.mode == "touch" -- 4492
	local navH = portrait and navHp or (touchNav and 44 or 34) -- 4493
	local navY = portrait and navYp or math.max(24, py - (navH + 12)) -- 4494
	local navGap = portrait and 10 or 0 -- 4495
	local navW = portrait and math.floor((w - pfr.marginX * 2 - navGap * 2) / 3) or (touchNav and 152 or 132) -- 4496
	local prevBox = portrait and Rect(pfr.marginX, navY, navW, navH) or Rect(cx - navW - 158, navY, navW, navH) -- 4499
	local backBox = portrait and Rect(pfr.marginX + navW + navGap, navY, navW, navH) or Rect(cx - 94, navY, 188, navH) -- 4502
	local nextBox = portrait and Rect(pfr.marginX + (navW + navGap) * 2, navY, navW, navH) or Rect(cx + 158, navY, navW, navH) -- 4505
	local function drawNavBtn(box, tag, label) -- 4509
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 4510
		drawSilkVeil( -- 4511
			uiDraw, -- 4511
			uiArt, -- 4511
			"hist_btn_" .. tag, -- 4511
			box.x + box.width * 0.5, -- 4511
			box.y + box.height * 0.5, -- 4511
			box.width, -- 4511
			box.height, -- 4511
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 4511
			hover and 0.86 or 0.72, -- 4511
			2 -- 4511
		) -- 4511
		texts:put( -- 4512
			"xs", -- 4512
			label, -- 4512
			box.x + box.width * 0.5, -- 4512
			box.y + box.height * 0.5, -- 4512
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 4512
			0.5, -- 4512
			0.5, -- 4512
			"Center", -- 4512
			1.4, -- 4512
			0.94, -- 4512
			0.08 -- 4512
		) -- 4512
		return hover and frame.click -- 4513
	end -- 4509
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 4509
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 4517
		self:emitSound("toggle") -- 4518
	end -- 4518
	if drawNavBtn(nextBox, "next", "下一篇") then -- 4518
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 4521
		self:emitSound("toggle") -- 4522
	end -- 4522
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 4522
		self:emitSound("back") -- 4525
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4526
	end -- 4526
	if frame.keys.confirm then -- 4526
		if self.historyCardIndex + 1 < total then -- 4526
			self.historyCardIndex = self.historyCardIndex + 1 -- 4531
			self:emitSound("toggle") -- 4532
		else -- 4532
			self:emitSound("back") -- 4534
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 4535
		end -- 4535
	end -- 4535
	return {type = "none"} -- 4538
end -- 4375
return ____exports -- 4375