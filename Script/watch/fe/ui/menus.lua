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
local TITLE_ITEMS = { -- 96
	{id = "start", zh = "开始游戏"}, -- 97
	{id = "chapters", zh = "选择章节"}, -- 98
	{id = "controls", zh = "新手教程"}, -- 99
	{id = "saves", zh = "读取存档"}, -- 100
	{id = "settings", zh = "游戏设置"}, -- 101
	{id = "quit", zh = "退出游戏"} -- 102
} -- 102
local CHAPTER_BLUEPRINTS = { -- 148
	{ -- 150
		key = "prologue", -- 151
		track = "common", -- 151
		col = 0, -- 151
		visualMode = "2d", -- 151
		lineTagOverride = "共通", -- 152
		volumeTagOverride = "共通篇 · 孤城夜行", -- 152
		ruleHint = "共通前半程：周戍血量跨房继承，抵达「城门 · 四十五秒」末尾判定双线走向。" -- 153
	}, -- 153
	{ -- 155
		key = "s1-crossroad", -- 156
		track = "common", -- 156
		col = 1, -- 156
		visualMode = "2d", -- 156
		lineTagOverride = "共通", -- 157
		volumeTagOverride = "共通篇 · 孤城夜行", -- 157
		ruleHint = "共通前半程：周戍血量跨房继承，抵达「城门 · 四十五秒」末尾判定双线走向。" -- 158
	}, -- 158
	{ -- 160
		key = "s2-drygoods", -- 161
		track = "common", -- 161
		col = 2, -- 161
		visualMode = "2d", -- 161
		lineTagOverride = "共通", -- 162
		volumeTagOverride = "共通篇 · 孤城夜行", -- 162
		ruleHint = "共通前半程：周戍血量跨房继承，抵达「城门 · 四十五秒」末尾判定双线走向。" -- 163
	}, -- 163
	{ -- 165
		key = "s3-archway", -- 166
		track = "common", -- 166
		col = 3, -- 166
		visualMode = "2d", -- 166
		lineTagOverride = "共通", -- 167
		volumeTagOverride = "共通篇 · 孤城夜行", -- 167
		ruleHint = "共通前半程：周戍血量跨房继承，抵达「城门 · 四十五秒」末尾判定双线走向。" -- 168
	}, -- 168
	{ -- 170
		key = "c1-yard", -- 171
		track = "common", -- 171
		col = 4, -- 171
		visualMode = "2d", -- 171
		lineTagOverride = "共通", -- 172
		volumeTagOverride = "共通篇 · 孤城夜行", -- 172
		ruleHint = "共通前半程：周戍血量跨房继承，抵达「城门 · 四十五秒」末尾判定双线走向。" -- 173
	}, -- 173
	{ -- 175
		key = "c2-granary", -- 176
		track = "common", -- 176
		col = 5, -- 176
		visualMode = "2d", -- 176
		lineTagOverride = "共通", -- 177
		volumeTagOverride = "共通篇 · 孤城夜行", -- 177
		ruleHint = "共通前半程：推车出棚后即入城门守点，保持满血将开启双人同行线。" -- 178
	}, -- 178
	{ -- 180
		key = "gate", -- 181
		track = "common", -- 181
		col = 6, -- 181
		visualMode = "2d", -- 181
		isHub = true, -- 181
		lineTagOverride = "分叉枢纽", -- 182
		volumeTagOverride = "共通终章 · 血量分叉枢纽", -- 182
		ruleHint = "分叉判定：守满 45 秒结束时满血(≥80%)入双人 2D 线，受伤(<80%)入小满 3D 线。" -- 183
	}, -- 183
	{ -- 186
		key = "gatepath", -- 187
		track = "soldier", -- 187
		col = 0, -- 187
		visualMode = "2d", -- 187
		lineTagOverride = "双人线", -- 188
		volumeTagOverride = "双人同行线 · 兄妹护送", -- 188
		ruleHint = "分支条件：城门守点结束血量 ≥ 80%（默认满血 3/3），牵手进入本线。" -- 189
	}, -- 189
	{ -- 191
		key = "escort1", -- 192
		track = "soldier", -- 192
		col = 1, -- 192
		visualMode = "2d", -- 192
		lineTagOverride = "双人线", -- 193
		volumeTagOverride = "双人同行线 · 兄妹护送", -- 193
		ruleHint = "分支条件：城门满血(≥80%)开启五段背负护送，全程 2D 像素与慢时换弹。" -- 194
	}, -- 194
	{ -- 196
		key = "escort2", -- 197
		track = "soldier", -- 197
		col = 2, -- 197
		visualMode = "2d", -- 197
		lineTagOverride = "双人线", -- 198
		volumeTagOverride = "双人同行线 · 兄妹护送", -- 198
		ruleHint = "分支条件：城门满血(≥80%)开启，沿途搜集木纹筹与铃纹筹供工台改制。" -- 199
	}, -- 199
	{ -- 201
		key = "escort3", -- 202
		track = "soldier", -- 202
		col = 3, -- 202
		visualMode = "2d", -- 202
		lineTagOverride = "双人线", -- 203
		volumeTagOverride = "双人同行线 · 兄妹护送", -- 203
		ruleHint = "分支条件：城门满血(≥80%)开启，章节直达已预置工台改制材料可供试握。", -- 204
		previewSlotOverride = "slide_m02_lantern_gun" -- 205
	}, -- 205
	{ -- 207
		key = "escort4", -- 208
		track = "soldier", -- 208
		col = 4, -- 208
		visualMode = "2d", -- 208
		lineTagOverride = "双人线", -- 209
		volumeTagOverride = "双人同行线 · 兄妹护送", -- 209
		ruleHint = "分支条件：城门满血(≥80%)开启，窄道突围并向北塔山脚挺进。" -- 210
	}, -- 210
	{ -- 212
		key = "escort5", -- 213
		track = "soldier", -- 213
		col = 5, -- 213
		visualMode = "2d", -- 213
		lineTagOverride = "双人线", -- 214
		volumeTagOverride = "双人同行线 · 兄妹护送", -- 214
		ruleHint = "分支条件：城门满血(≥80%)开启，闯过塔前山道即可抵达「北塔·团圆」。" -- 215
	}, -- 215
	{ -- 217
		key = "tower", -- 218
		track = "soldier", -- 218
		col = 6, -- 218
		visualMode = "2d", -- 218
		route = "soldier", -- 218
		isEnding = true, -- 218
		titleOverride = "终章 · 北塔团圆", -- 219
		shortNameOverride = "北塔·团圆", -- 220
		lineTagOverride = "双人终章", -- 221
		volumeTagOverride = "双人同行线 · 终章", -- 222
		whisperOverride = "兄妹并肩跨过塔门，两行姓名同落登记簿。", -- 223
		ruleHint = "双人线结局（2D 像素）：正式局由此线抵达北塔，即记入「团圆」通关档案。", -- 224
		previewSlotOverride = "slide_tower_room_m03_warm" -- 225
	}, -- 225
	{ -- 228
		key = "outside", -- 229
		track = "child", -- 229
		col = 0, -- 229
		visualMode = "3d", -- 229
		lineTagOverride = "小满线", -- 230
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 230
		ruleHint = "分支条件：城门守点结束血量 < 80%（默认掉血即入），视角切换为真 3D。" -- 231
	}, -- 231
	{ -- 233
		key = "village", -- 234
		track = "child", -- 234
		col = 2, -- 234
		visualMode = "3d", -- 234
		lineTagOverride = "小满线", -- 235
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 235
		ruleHint = "分支条件：城门受伤(<80%)进入小满 3D 独行线，掷瓶引响潜过夜村。" -- 236
	}, -- 236
	{ -- 238
		key = "forest", -- 239
		track = "child", -- 239
		col = 4, -- 239
		visualMode = "3d", -- 239
		lineTagOverride = "小满线", -- 240
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 240
		ruleHint = "分支条件：城门受伤(<80%)进入小满 3D 独行线，伏草听风避犬前行。" -- 241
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
		ruleHint = "小满线结局（真 3D）：正式局由此线抵达北塔，即记入「留灯」通关档案。", -- 250
		previewSlotOverride = "slide_tower_room_f03_lit" -- 251
	}, -- 251
	{ -- 254
		key = "museum", -- 255
		track = "extra", -- 255
		col = 7, -- 255
		visualMode = "2d", -- 255
		isMuseum = true, -- 255
		titleOverride = "番外 · 博物馆西厅", -- 256
		shortNameOverride = "博物馆", -- 257
		lineTagOverride = "双通关番外", -- 258
		volumeTagOverride = "双结局汇流 · 番外", -- 259
		whisperOverride = "玻璃柜静立晨光之中，那枚宁村所铜腰牌仍在等待回响。", -- 260
		previewSlotOverride = "bgFar_museum" -- 261
	} -- 261
} -- 261
local CHAPTERS = (function() -- 265
	local out = {} -- 266
	local i = 0 -- 267
	do -- 267
		i = 0 -- 268
		while i < #CHAPTER_BLUEPRINTS do -- 268
			local bp = CHAPTER_BLUEPRINTS[i + 1] -- 269
			local idx = roomIndexByKey(bp.key) -- 270
			if idx >= 0 and ROOMS[idx + 1] ~= nil then -- 271
				out[#out + 1] = { -- 272
					room = ROOMS[idx + 1], -- 273
					roomIndex = idx, -- 274
					track = bp.track, -- 275
					col = bp.col, -- 276
					route = bp.route, -- 277
					visualMode = bp.visualMode, -- 278
					isHub = bp.isHub, -- 279
					isEnding = bp.isEnding, -- 280
					isMuseum = bp.isMuseum, -- 281
					titleOverride = bp.titleOverride, -- 282
					shortNameOverride = bp.shortNameOverride, -- 283
					lineTagOverride = bp.lineTagOverride, -- 284
					volumeTagOverride = bp.volumeTagOverride, -- 285
					whisperOverride = bp.whisperOverride, -- 286
					ruleHint = bp.ruleHint, -- 287
					previewSlotOverride = bp.previewSlotOverride -- 288
				} -- 288
			end -- 288
			i = i + 1 -- 268
		end -- 268
	end -- 268
	return out -- 292
end)() -- 265
local COMMON_START = 0 -- 295
local GATE_CHAPTER_IDX = __TS__ArrayFindIndex( -- 296
	CHAPTERS, -- 296
	function(____, c) return c.room.key == "gate" end -- 296
) -- 296
local SOLDIER_START = __TS__ArrayFindIndex( -- 297
	CHAPTERS, -- 297
	function(____, c) return c.track == "soldier" end -- 297
) -- 297
local SOLDIER_END_IDX = __TS__ArrayFindIndex( -- 298
	CHAPTERS, -- 298
	function(____, c) return c.track == "soldier" and c.isEnding == true end -- 298
) -- 298
local CHILD_START = __TS__ArrayFindIndex( -- 299
	CHAPTERS, -- 299
	function(____, c) return c.track == "child" end -- 299
) -- 299
local CHILD_END_IDX = __TS__ArrayFindIndex( -- 300
	CHAPTERS, -- 300
	function(____, c) return c.track == "child" and c.isEnding == true end -- 300
) -- 300
local MUSEUM_CHAPTER_IDX = __TS__ArrayFindIndex( -- 301
	CHAPTERS, -- 301
	function(____, c) return c.isMuseum == true end -- 301
) -- 301
local PAUSE_ITEMS = { -- 304
	{id = "resume", zh = "继续游戏"}, -- 305
	{id = "retry", zh = "重试检查点"}, -- 306
	{id = "controls", zh = "新手教程"}, -- 307
	{id = "assist", zh = "游戏辅助：开"}, -- 308
	{id = "fullscreen", zh = "显示：窗口"}, -- 309
	{id = "chapters", zh = "选择章节"}, -- 310
	{id = "title", zh = "返回标题"}, -- 311
	{id = "quit", zh = "退出游戏"}, -- 312
	{id = "settings", zh = "操控设置"}, -- 313
	{id = "ledger", zh = "行军札记"}, -- 314
	{id = "saves", zh = "存取档案"} -- 315
} -- 315
local VERTICAL_TITLE = {"向", "西", "守", "望"} -- 318
local EPIGRAPH_RIGHT = { -- 319
	"城", -- 319
	"破", -- 319
	"那", -- 319
	"天", -- 319
	"", -- 319
	"他", -- 319
	"留", -- 319
	"下", -- 319
	"断", -- 319
	"后" -- 319
} -- 319
local EPIGRAPH_LEFT = { -- 320
	"她", -- 320
	"独", -- 320
	"自", -- 320
	"走", -- 320
	"向", -- 320
	"北", -- 320
	"塔" -- 320
} -- 320
local function hitIndex(boxes, pointer, inside) -- 350
	if not inside then -- 351
		return -1 -- 352
	end -- 352
	return __TS__ArrayFindIndex( -- 354
		boxes, -- 354
		function(____, box) return box:containsPoint(pointer) end -- 354
	) -- 354
end -- 350
local function computeChapterLayout(w, h, safe) -- 385
	local extraH = math.max(0, h - 720) -- 386
	local marginX = math.max( -- 387
		80, -- 387
		48 + math.max(safe.left, safe.right) -- 387
	) -- 387
	local usableW = math.max(640, w - marginX * 2) -- 388
	local headerW = math.min( -- 389
		174, -- 389
		math.max(142, usableW * 0.16) -- 389
	) -- 389
	local extraColW = math.min( -- 390
		112, -- 390
		math.max(84, usableW * 0.1) -- 390
	) -- 390
	local headerX = marginX -- 391
	local spineX = headerX + headerW + 14 -- 392
	local trackX0 = spineX + 46 -- 393
	local trackX1 = w - marginX - extraColW - 14 -- 394
	local stepX = (trackX1 - trackX0) / 6 -- 395
	local museumX = w - marginX - extraColW * 0.36 -- 396
	local joinX = trackX1 + (museumX - trackX1) * 0.48 -- 397
	local mapShiftY = extraH * 0.26 + safe.bottom * 0.35 -- 399
	local row2Y = 132 + mapShiftY -- 400
	local row1Y = 216 + mapShiftY -- 401
	local row0Y = 302 + mapShiftY -- 402
	local conduitY = 260 + mapShiftY -- 403
	local museumY = (row1Y + row2Y) * 0.5 -- 404
	local veilY = row2Y - 46 -- 405
	local veilH = row0Y + 46 - veilY -- 406
	local winX = marginX -- 408
	local winY = math.max(veilY + veilH + 16, 362 + extraH * 0.45) -- 409
	local topHeadY = h - 54 - safe.top * 0.35 -- 410
	local maxWinH = math.max(196, topHeadY - 42 - winY) -- 411
	local winH = math.min(248, maxWinH) -- 412
	local winW = math.min( -- 413
		462, -- 413
		math.max(336, usableW * 0.415) -- 413
	) -- 413
	local stations = {} -- 415
	local i = 0 -- 416
	do -- 416
		i = 0 -- 417
		while i < #CHAPTERS do -- 417
			local entry = CHAPTERS[i + 1] -- 418
			local sx = trackX0 -- 419
			local sy = row0Y -- 420
			local hitW = math.min(118, stepX * 0.9) -- 421
			local hitH = 62 -- 422
			if entry.track == "common" then -- 423
				sx = trackX0 + entry.col * stepX -- 424
				sy = row0Y -- 425
			elseif entry.track == "soldier" then -- 426
				sx = trackX0 + entry.col * stepX -- 427
				sy = row1Y -- 428
			elseif entry.track == "child" then -- 429
				sx = trackX0 + entry.col * stepX -- 430
				sy = row2Y -- 431
				hitW = math.min(156, stepX * 1.45) -- 432
			else -- 432
				sx = museumX -- 434
				sy = museumY -- 435
				hitW = math.max(76, extraColW * 0.86) -- 436
				hitH = 74 -- 437
			end -- 437
			if entry.track ~= "extra" and entry.col == 6 then -- 439
				hitW = math.min( -- 440
					hitW, -- 440
					math.max(36, (joinX - 3 - sx) * 2) -- 440
				) -- 440
			elseif entry.track == "extra" then -- 441
				hitW = math.min( -- 442
					hitW, -- 442
					math.max(36, (sx - (joinX + 3)) * 2) -- 442
				) -- 442
			end -- 442
			stations[#stations + 1] = { -- 444
				x = sx, -- 445
				y = sy, -- 446
				box = Rect(sx - hitW * 0.5, sy - hitH * 0.5, hitW, hitH) -- 447
			} -- 447
			i = i + 1 -- 417
		end -- 417
	end -- 417
	return { -- 451
		marginX = marginX, -- 452
		headerX = headerX, -- 453
		headerW = headerW, -- 454
		spineX = spineX, -- 455
		trackX0 = trackX0, -- 456
		trackX1 = trackX1, -- 457
		stepX = stepX, -- 458
		rowY = {row0Y, row1Y, row2Y}, -- 459
		conduitY = conduitY, -- 460
		joinX = joinX, -- 461
		museumX = museumX, -- 462
		museumY = museumY, -- 463
		veilY = veilY, -- 464
		veilH = veilH, -- 465
		winX = winX, -- 466
		winY = winY, -- 467
		winW = winW, -- 468
		winH = winH, -- 469
		stations = stations -- 470
	} -- 470
end -- 385
local function drawDiamond(draw, cx, cy, r, fill, borderW, borderCol) -- 474
	if borderW == nil then -- 480
		borderW = 0 -- 480
	end -- 480
	local pts = { -- 483
		Vec2(cx, cy + r), -- 484
		Vec2(cx + r, cy), -- 485
		Vec2(cx, cy - r), -- 486
		Vec2(cx - r, cy) -- 487
	} -- 487
	if borderW > 0 and borderCol ~= nil then -- 489
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 490
	else -- 490
		draw:drawPolygon(pts, fill) -- 492
	end -- 492
end -- 474
local function drawDashedSegment(draw, x0, y0, x1, y1, width, color, dash, gap) -- 496
	if dash == nil then -- 504
		dash = 6 -- 504
	end -- 504
	if gap == nil then -- 505
		gap = 5 -- 505
	end -- 505
	local dx = x1 - x0 -- 507
	local dy = y1 - y0 -- 508
	local len = math.sqrt(dx * dx + dy * dy) -- 509
	if len < 1 then -- 510
		return -- 511
	end -- 511
	local ux = dx / len -- 513
	local uy = dy / len -- 514
	local d = 0 -- 515
	while d < len do -- 516
		local ____end = math.min(len, d + dash) -- 517
		draw:drawSegment( -- 518
			Vec2(x0 + ux * d, y0 + uy * d), -- 519
			Vec2(x0 + ux * ____end, y0 + uy * ____end), -- 520
			width, -- 521
			color -- 522
		) -- 522
		d = d + (dash + gap) -- 524
	end -- 524
end -- 496
local function drawChevron(draw, cx, cy, size, dirX, dirY, width, color) -- 528
	local px = -dirY -- 539
	local py = dirX -- 540
	local tip = Vec2(cx + dirX * size * 0.55, cy + dirY * size * 0.55) -- 541
	local wingA = Vec2(cx - dirX * size * 0.45 + px * size * 0.55, cy - dirY * size * 0.45 + py * size * 0.55) -- 542
	local wingB = Vec2(cx - dirX * size * 0.45 - px * size * 0.55, cy - dirY * size * 0.45 - py * size * 0.55) -- 543
	draw:drawSegment(wingA, tip, width, color) -- 544
	draw:drawSegment(wingB, tip, width, color) -- 545
end -- 528
local function nearestOnTrack(track, col) -- 548
	local best = -1 -- 549
	local bestDist = 999 -- 550
	local i = 0 -- 551
	do -- 551
		i = 0 -- 552
		while i < #CHAPTERS do -- 552
			do -- 552
				local c = CHAPTERS[i + 1] -- 553
				if c.track ~= track then -- 554
					goto __continue33 -- 555
				end -- 555
				local dist = math.abs(c.col - col) -- 557
				if dist < bestDist then -- 558
					bestDist = dist -- 559
					best = i -- 560
				end -- 560
			end -- 560
			::__continue33:: -- 560
			i = i + 1 -- 552
		end -- 552
	end -- 552
	return best -- 563
end -- 548
____exports.MenuRenderer = __TS__Class() -- 566
local MenuRenderer = ____exports.MenuRenderer -- 566
MenuRenderer.name = "MenuRenderer" -- 566
function MenuRenderer.prototype.____constructor(self) -- 566
	self.selected = 0 -- 567
	self.chapterSelected = 0 -- 568
	self.gatePreviewPreset = "full" -- 570
	self.pauseSelected = 0 -- 571
	self.settingsSelected = 0 -- 572
	self.saveSelected = 0 -- 573
	self.saveActionSelected = 0 -- 574
	self.epilogueSelected = 0 -- 575
	self.epilogueEnding = "lamp" -- 576
	self.epilogueBothCleared = false -- 577
	self.historyCardIndex = 0 -- 578
	self.historyFromEpilogue = false -- 579
	self.touchPressActive = false -- 580
	self.touchStartX = 0 -- 581
	self.touchStartY = 0 -- 582
	self.touchMovedDist = 0 -- 583
	self.hasSession = false -- 585
	self.sessionLabel = "" -- 587
	self.sessionRoomKey = "" -- 589
	self.sessionRoute = "" -- 590
	self.archiveChildCleared = false -- 592
	self.archiveSoldierCleared = false -- 593
	self.archiveMuseumSeen = false -- 594
	self.saveSlots = {} -- 596
	self.tutorialBook = __TS__New(TutorialBookRenderer) -- 620
	self.controlsTab = "kbm" -- 622
	self.chaptersFromPause = false -- 642
	self.lastEndingSelected = SOLDIER_END_IDX >= 0 and SOLDIER_END_IDX or 0 -- 643
	self.chapterMuseumConfirm = false -- 644
	self.chapterMuseumConfirmSel = 1 -- 645
	self.pauseShowControls = false -- 646
	self.pauseShowSettings = false -- 647
	self.pauseShowSaves = false -- 648
	self.unsavedExitSel = 1 -- 650
	self.titleConfirmNewGame = false -- 651
	self.titleConfirmSel = 1 -- 652
	self.titleTutorialPrompt = false -- 653
	self.titleTutorialSel = 0 -- 654
	self.saveConfirmKind = "" -- 655
	self.saveConfirmSlot = 1 -- 656
	self.saveConfirmSel = 1 -- 657
	self.controlsTabManual = false -- 658
	self.queuedKeys = {} -- 659
	self.queuedBack = false -- 660
	self.queuedSkip = false -- 661
	self.queuedPrevTab = false -- 662
	self.queuedNextTab = false -- 663
	self.splashTime = 0 -- 664
	self.splashGuardT = 0 -- 665
	self.time = 0 -- 666
end -- 566
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 598
	self.sessionRoomKey = roomKey -- 599
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 600
end -- 598
function MenuRenderer.prototype.setArchiveState(self, archive) -- 603
	self.archiveChildCleared = archive.childCleared == true -- 604
	self.archiveSoldierCleared = archive.soldierCleared == true -- 605
	self.archiveMuseumSeen = archive.museumSeen == true -- 606
end -- 603
function MenuRenderer.prototype.getChapterCount(self) -- 609
	return #CHAPTERS -- 610
end -- 609
function MenuRenderer.prototype.getChapterStationBox(self, index, w, h, safe) -- 613
	if safe == nil then -- 613
		safe = ZERO_SAFE_INSETS -- 613
	end -- 613
	if index < 0 or index >= #CHAPTERS then -- 614
		return nil -- 615
	end -- 615
	local ____opt_0 = computeChapterLayout(w, h, safe).stations[index + 1] -- 617
	return ____opt_0 and ____opt_0.box -- 617
end -- 613
function MenuRenderer.prototype.emitSound(self, kind) -- 636
	if self.onUiSound ~= nil then -- 637
		self:onUiSound(kind) -- 638
	end -- 638
end -- 636
function MenuRenderer.prototype.resetSplash(self) -- 668
	self.splashTime = 0 -- 669
	self.splashGuardT = 0 -- 670
	self.queuedSkip = false -- 671
	self:resetInput() -- 672
end -- 668
function MenuRenderer.prototype.focusQuit(self, screen) -- 676
	if screen == "title" then -- 677
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 678
			TITLE_ITEMS, -- 680
			function(____, it) return it.id ~= "quit" end -- 680
		) -- 680
		local items = self.hasSession and ({ -- 681
			{id = "continue", zh = "继续游戏"}, -- 682
			table.unpack(baseItems) -- 682
		}) or baseItems -- 683
		local qIdx = __TS__ArrayFindIndex( -- 684
			items, -- 684
			function(____, it) return it.id == "quit" end -- 684
		) -- 684
		if qIdx >= 0 then -- 685
			self.selected = qIdx -- 686
		end -- 686
		self.titleConfirmNewGame = false -- 688
	elseif screen == "play" then -- 689
		self.unsavedExit = nil -- 690
		self.pauseShowControls = false -- 691
		self.pauseShowSettings = false -- 692
		self.pauseShowSaves = false -- 693
		self.saveConfirmKind = "" -- 694
		local allowFs = canToggleFullscreen() -- 695
		local allowQuit = canQuitApp() -- 696
		local pauseItems = __TS__ArrayFilter( -- 697
			PAUSE_ITEMS, -- 697
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 697
		) -- 697
		local qIdx = __TS__ArrayFindIndex( -- 702
			pauseItems, -- 702
			function(____, item) return item.id == "quit" end -- 702
		) -- 702
		if qIdx >= 0 then -- 703
			self.pauseSelected = qIdx -- 704
		end -- 704
	end -- 704
	self:resetInput() -- 707
end -- 676
function MenuRenderer.prototype.isShowingPauseControls(self) -- 710
	return self.pauseShowControls -- 711
end -- 710
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 714
	return self.pauseShowSettings -- 715
end -- 714
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 718
	return self.pauseShowSaves -- 719
end -- 718
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 722
	return self.titleConfirmNewGame -- 723
end -- 722
function MenuRenderer.prototype.isShowingTitleTutorialPrompt(self) -- 726
	return self.titleTutorialPrompt -- 727
end -- 726
function MenuRenderer.prototype.isShowingChapterMuseumConfirm(self) -- 730
	return self.chapterMuseumConfirm -- 731
end -- 730
function MenuRenderer.prototype.refreshSaveSlots(self) -- 734
	self.saveSlots = listSaveSlots() -- 735
	local auto = self.saveSlots[1] -- 736
	self.hasSession = auto.exists -- 737
	self.sessionRoute = auto.exists and auto.route or "" -- 738
	self:setSessionRoomKey(auto.exists and auto.roomKey or "") -- 739
end -- 734
function MenuRenderer.prototype.openSaves(self, fromPause) -- 742
	if fromPause == nil then -- 742
		fromPause = false -- 742
	end -- 742
	self:refreshSaveSlots() -- 743
	self.saveSelected = fromPause and 1 or 0 -- 744
	self.saveActionSelected = 0 -- 745
	self.saveConfirmKind = "" -- 746
	self.saveConfirmSel = 1 -- 747
	self.pauseShowControls = false -- 748
	self.pauseShowSettings = false -- 749
	self.pauseShowSaves = fromPause -- 750
	self:resetInput() -- 751
end -- 742
function MenuRenderer.prototype.openSettings(self) -- 754
	self.settingsSelected = 0 -- 755
	self.titleConfirmNewGame = false -- 756
	self:resetInput() -- 757
end -- 754
function MenuRenderer.prototype.openPauseSettings(self) -- 760
	self.pauseShowControls = false -- 761
	self.pauseShowSaves = false -- 762
	self.pauseShowSettings = true -- 763
	self.settingsSelected = 0 -- 764
	self:resetInput() -- 765
end -- 760
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 768
	return self.chaptersFromPause -- 769
end -- 768
function MenuRenderer.prototype.openChapters(self, roomIndex, route) -- 772
	if route == nil then -- 772
		route = "" -- 772
	end -- 772
	self.unsavedExit = nil -- 773
	self.chaptersFromPause = roomIndex ~= nil -- 774
	self.chapterMuseumConfirm = false -- 775
	self.chapterMuseumConfirmSel = 1 -- 776
	local targetKey = roomIndex ~= nil and ROOMS[roomIndex + 1] ~= nil and ROOMS[roomIndex + 1].key or "" -- 777
	local desiredRoute = route ~= "" and route or (targetKey == "tower" and "child" or "") -- 778
	self.chapterSelected = math.max( -- 781
		0, -- 781
		__TS__ArrayFindIndex( -- 781
			CHAPTERS, -- 781
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 781
		) -- 781
	) -- 781
	local ____opt_2 = CHAPTERS[self.chapterSelected + 1] -- 783
	if ____opt_2 and ____opt_2.isEnding then -- 783
		self.lastEndingSelected = self.chapterSelected -- 784
	end -- 784
	self.pauseShowControls = false -- 786
	self.pauseShowSettings = false -- 787
	self.pauseShowSaves = false -- 788
	self.titleConfirmNewGame = false -- 789
	self:resetInput() -- 790
end -- 772
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 793
	self.unsavedExit = action -- 794
	self.unsavedExitSel = 1 -- 795
	self.chapterMuseumConfirm = false -- 796
	self.chapterMuseumConfirmSel = 1 -- 797
	self:resetInput() -- 798
end -- 793
function MenuRenderer.prototype.openPause(self) -- 801
	self.unsavedExit = nil -- 802
	self.chapterMuseumConfirm = false -- 803
	self.chapterMuseumConfirmSel = 1 -- 804
	self.pauseSelected = 0 -- 805
	self.pauseShowControls = false -- 806
	self.pauseShowSettings = false -- 807
	self.pauseShowSaves = false -- 808
	self.saveConfirmKind = "" -- 809
	self:resetInput() -- 810
end -- 801
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 813
	if ending == nil then -- 813
		ending = "lamp" -- 813
	end -- 813
	if bothCleared == nil then -- 813
		bothCleared = false -- 813
	end -- 813
	self.epilogueEnding = ending -- 814
	self.epilogueBothCleared = bothCleared -- 815
	self.epilogueSelected = 0 -- 816
	self:resetInput() -- 817
end -- 813
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 820
	if fromEpilogue == nil then -- 820
		fromEpilogue = true -- 820
	end -- 820
	self.historyFromEpilogue = fromEpilogue -- 821
	self.historyCardIndex = 0 -- 822
	self:resetInput() -- 823
end -- 820
function MenuRenderer.prototype.triggerBack(self) -- 827
	self.queuedBack = true -- 828
end -- 827
function MenuRenderer.prototype.resetInput(self) -- 832
	self.queuedKeys = {} -- 833
	self.queuedBack = false -- 834
	self.queuedSkip = false -- 835
	self.queuedPrevTab = false -- 836
	self.queuedNextTab = false -- 837
	self.controlsTabManual = false -- 838
	self.touchPressActive = false -- 839
	self.touchMovedDist = 0 -- 840
end -- 832
function MenuRenderer.prototype.onKeyEvent(self, key) -- 844
	self.queuedSkip = true -- 845
	if key == "Up" or key == "W" then -- 846
		self.queuedKeys.up = true -- 847
	elseif key == "Down" or key == "S" then -- 848
		self.queuedKeys.down = true -- 849
	elseif key == "Left" or key == "A" then -- 850
		self.queuedKeys.left = true -- 851
	elseif key == "Right" or key == "D" then -- 852
		self.queuedKeys.right = true -- 853
	elseif key == "Return" or key == "Space" then -- 854
		self.queuedKeys.confirm = true -- 855
	elseif key == "Escape" then -- 856
		self.queuedBack = true -- 857
	elseif key == "Q" or key == "Tab" then -- 858
		self.queuedPrevTab = true -- 859
	elseif key == "E" then -- 860
		self.queuedNextTab = true -- 861
	end -- 861
end -- 844
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 865
	local queued = self.queuedKeys -- 866
	local guarded = self.splashGuardT > 0 -- 867
	local touchMode = input:isTouchMode() -- 870
	local useUiPtr = input.uiInside or input.uiPressed or input.uiReleased -- 871
	local rawX = useUiPtr and input.uiX or input.mx -- 872
	local rawY = useUiPtr and input.uiY or input.my -- 873
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 874
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 875
	local ____useUiPtr_4 -- 876
	if useUiPtr then -- 876
		____useUiPtr_4 = input.uiInside -- 876
	else -- 876
		____useUiPtr_4 = input.inside -- 876
	end -- 876
	local inside = ____useUiPtr_4 -- 876
	local ptrX = rawX / scale -- 877
	local ptrY = rawY / scale -- 878
	local click = false -- 880
	local swipeLeft = false -- 881
	local swipeRight = false -- 882
	if touchMode and useUiPtr then -- 883
		if input.uiPressed then -- 885
			self.touchPressActive = true -- 886
			self.touchStartX = ptrX -- 887
			self.touchStartY = ptrY -- 888
			self.touchMovedDist = 0 -- 889
		end -- 889
		if input.uiHeld and self.touchPressActive then -- 891
			local d = math.sqrt((ptrX - self.touchStartX) * (ptrX - self.touchStartX) + (ptrY - self.touchStartY) * (ptrY - self.touchStartY)) -- 892
			if d > self.touchMovedDist then -- 893
				self.touchMovedDist = d -- 894
			end -- 894
		end -- 894
		if input.uiReleased then -- 897
			local sdx = ptrX - self.touchStartX -- 898
			local sdy = ptrY - self.touchStartY -- 899
			if self.touchPressActive and math.abs(sdx) >= 56 and math.abs(sdx) > math.abs(sdy) * 1.4 then -- 900
				swipeLeft = sdx < 0 -- 901
				swipeRight = sdx > 0 -- 902
			elseif not self.touchPressActive or self.touchMovedDist <= 26 then -- 903
				click = input.uiInside -- 904
			end -- 904
			self.touchPressActive = false -- 906
			self.touchMovedDist = 0 -- 907
		end -- 907
	else -- 907
		local ____useUiPtr_5 -- 910
		if useUiPtr then -- 910
			____useUiPtr_5 = input.uiInside and input.uiPressed -- 910
		else -- 910
			____useUiPtr_5 = input.inside and input.fire.pressed -- 910
		end -- 910
		click = ____useUiPtr_5 -- 910
	end -- 910
	local frame = { -- 913
		keys = { -- 914
			up = queued.up == true or input.navUp, -- 915
			down = queued.down == true or input.navDown, -- 916
			left = queued.left == true or input.navLeft, -- 917
			right = queued.right == true or input.navRight, -- 918
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 919
		}, -- 919
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 921
		prevTab = self.queuedPrevTab or input.navPrevTab, -- 922
		nextTab = self.queuedNextTab or input.navNextTab, -- 923
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 924
		pointer = Vec2(ptrX, ptrY), -- 925
		inside = inside, -- 926
		click = not guarded and click, -- 927
		rightClick = not guarded and input.uiRightPressed, -- 928
		wheelY = input.uiWheelY, -- 929
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 930
		touchHeld = touchMode and input.uiHeld and inside, -- 931
		swipeLeft = not guarded and swipeLeft, -- 932
		swipeRight = not guarded and swipeRight, -- 933
		mode = input.inputMode, -- 934
		layout = input.gamepadLayout, -- 935
		safe = safe -- 936
	} -- 936
	self.queuedKeys = {} -- 938
	self.queuedBack = false -- 939
	self.queuedSkip = false -- 940
	self.queuedPrevTab = false -- 941
	self.queuedNextTab = false -- 942
	return frame -- 943
end -- 865
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 946
	if allowWheel == nil then -- 946
		allowWheel = true -- 946
	end -- 946
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 947
	if (frame.click or frame.touchHeld) and hit >= 0 then -- 948
		return hit -- 949
	end -- 949
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 951
		return (selected + #boxes - 1) % #boxes -- 952
	end -- 952
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 954
		return (selected + 1) % #boxes -- 955
	end -- 955
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 957
end -- 946
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 960
	if safeUi == nil then -- 976
		safeUi = ZERO_SAFE_INSETS -- 976
	end -- 976
	self.time = self.time + dt -- 978
	if self.splashGuardT > 0 then -- 979
		self.splashGuardT = math.max( -- 980
			0, -- 980
			self.splashGuardT - math.min( -- 980
				0.05, -- 980
				math.max(0, dt) -- 980
			) -- 980
		) -- 980
	end -- 980
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 982
	if screen ~= "splash" or splashDissolving then -- 983
		local artW = math.max(w, h * 16 / 9) -- 984
		local artH = artW * 9 / 16 -- 985
		if not backdropArt:tryPlace( -- 986
			"title_backdrop", -- 986
			"menu_landscape", -- 986
			w * 0.5, -- 986
			(h - artH) * 0.5, -- 986
			artW, -- 986
			artH -- 986
		) then -- 986
			stage:drawMenuBackdrop( -- 987
				bgDraw, -- 987
				bgGlow, -- 987
				w, -- 987
				h, -- 987
				self.time -- 987
			) -- 987
		end -- 987
	end -- 987
	local frame = self:readFrame(input, uiScale, safeUi) -- 991
	w = w / uiScale -- 992
	h = h / uiScale -- 993
	if screen == "splash" then -- 995
		return self:drawSplash( -- 996
			dt, -- 996
			frame, -- 996
			uiDraw, -- 996
			uiArt, -- 996
			texts, -- 996
			w, -- 996
			h -- 996
		) -- 996
	end -- 996
	if screen == "title" then -- 998
		return self:drawTitle( -- 999
			frame, -- 999
			input, -- 999
			uiDraw, -- 999
			uiInkDraw, -- 999
			uiArt, -- 999
			uiGlow, -- 999
			texts, -- 999
			w, -- 999
			h -- 999
		) -- 999
	end -- 999
	if screen == "chapters" then -- 1001
		if self.unsavedExit ~= nil then -- 1002
			return self:drawUnsavedExit( -- 1003
				self.unsavedExit, -- 1003
				frame, -- 1003
				uiDraw, -- 1003
				uiInkDraw, -- 1003
				uiArt, -- 1003
				texts, -- 1003
				w, -- 1003
				h -- 1003
			) -- 1003
		end -- 1003
		return self:drawChapters( -- 1005
			frame, -- 1005
			uiDraw, -- 1005
			uiInkDraw, -- 1005
			uiArt, -- 1005
			uiGlow, -- 1005
			texts, -- 1005
			w, -- 1005
			h -- 1005
		) -- 1005
	end -- 1005
	if screen == "saves" then -- 1007
		return self:drawSavesPanel( -- 1008
			frame, -- 1008
			uiDraw, -- 1008
			uiInkDraw, -- 1008
			uiArt, -- 1008
			uiGlow, -- 1008
			texts, -- 1008
			w, -- 1008
			h, -- 1008
			false, -- 1008
			false -- 1008
		) -- 1008
	end -- 1008
	if screen == "settings" then -- 1010
		if self:drawPauseSettings( -- 1011
			frame, -- 1011
			input, -- 1011
			uiDraw, -- 1011
			uiInkDraw, -- 1011
			uiArt, -- 1011
			uiGlow, -- 1011
			texts, -- 1011
			w, -- 1011
			h -- 1011
		) then -- 1011
			return {type = "backTitle"} -- 1012
		end -- 1012
		return {type = "none"} -- 1014
	end -- 1014
	if screen == "epilogue" then -- 1016
		return self:drawEpilogue( -- 1017
			frame, -- 1017
			uiDraw, -- 1017
			uiInkDraw, -- 1017
			uiArt, -- 1017
			uiGlow, -- 1017
			texts, -- 1017
			w, -- 1017
			h -- 1017
		) -- 1017
	end -- 1017
	if screen == "history" then -- 1019
		return self:drawHistory( -- 1020
			frame, -- 1020
			uiDraw, -- 1020
			uiInkDraw, -- 1020
			uiArt, -- 1020
			uiGlow, -- 1020
			texts, -- 1020
			w, -- 1020
			h -- 1020
		) -- 1020
	end -- 1020
	return self:drawControls( -- 1022
		dt, -- 1022
		frame, -- 1022
		uiDraw, -- 1022
		uiInkDraw, -- 1022
		uiArt, -- 1022
		uiGlow, -- 1022
		texts, -- 1022
		w, -- 1022
		h, -- 1022
		"返回标题", -- 1022
		true -- 1022
	) -- 1022
end -- 960
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 1031
	local safeDt = math.min( -- 1040
		0.1, -- 1040
		math.max(0, dt) -- 1040
	) -- 1040
	self.splashTime = self.splashTime + safeDt -- 1041
	local t = self.splashTime -- 1042
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 1044
	if wantSkip or t >= 4.65 then -- 1045
		self.splashTime = 0 -- 1046
		if wantSkip then -- 1047
			self.splashGuardT = 0.18 -- 1048
		end -- 1048
		return {type = "splashDone"} -- 1050
	end -- 1050
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 1053
	local bgR = t < 2.2 and 13 or 11 -- 1054
	local bgG = t < 2.2 and 16 or 13 -- 1055
	local bgB = t < 2.2 and 24 or 19 -- 1056
	uiDraw:drawRect( -- 1057
		Rect(0, 0, w, h), -- 1057
		Color( -- 1057
			bgR, -- 1057
			bgG, -- 1057
			bgB, -- 1057
			math.floor(255 * fadeOutCurtain + 0.5) -- 1057
		) -- 1057
	) -- 1057
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 1059
		if localT <= 0 or localT >= endT then -- 1060
			return 0 -- 1060
		end -- 1060
		if localT < fadeIn then -- 1061
			local u = localT / fadeIn -- 1062
			return u * u * (3 - 2 * u) -- 1063
		end -- 1063
		if localT <= holdEnd then -- 1065
			return 1 -- 1065
		end -- 1065
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 1066
		return 1 - u * u * (3 - 2 * u) -- 1067
	end -- 1059
	if t < 2.2 then -- 1070
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 1071
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 1072
		local logoH = math.min(384, h * 0.54) * scaleBreath -- 1073
		if not uiArt:tryPlace( -- 1074
			"brand_team_logo", -- 1074
			"splash_team_logo", -- 1074
			w * 0.5, -- 1074
			h * 0.54, -- 1074
			logoH * 2, -- 1074
			logoH, -- 1074
			{opacity = alpha, layer = 2} -- 1074
		) then -- 1074
			texts:put( -- 1075
				"banner", -- 1075
				"OUTSIDER", -- 1075
				w * 0.5, -- 1075
				h * 0.52, -- 1075
				toColor(PALETTE.textBright), -- 1075
				0.5, -- 1075
				0.5, -- 1075
				"Center", -- 1075
				6, -- 1075
				alpha, -- 1075
				0 -- 1075
			) -- 1075
		end -- 1075
		texts:put( -- 1077
			"xs", -- 1077
			"Powered by Dora SSR", -- 1077
			w * 0.5, -- 1077
			58 + frame.safe.bottom * 0.4, -- 1077
			toColor(PALETTE.textDim), -- 1077
			0.5, -- 1077
			0.5, -- 1077
			"Center", -- 1077
			1.8, -- 1077
			alpha * 0.62, -- 1077
			0 -- 1077
		) -- 1077
	elseif t < 4.25 then -- 1078
		local localT = t - 2.2 -- 1079
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 1080
		local sway = math.sin(localT * 1.1) * 8 -- 1081
		drawMistCurve( -- 1082
			uiArt, -- 1082
			"splash_game_mist", -- 1082
			w * 0.5 + sway, -- 1082
			h * 0.46, -- 1082
			560, -- 1082
			110, -- 1082
			PALETTE.jadeMist, -- 1082
			0.16 * alpha, -- 1082
			1 -- 1082
		) -- 1082
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 1083
		local logoH = math.min(310, h * 0.44) * scaleBreath -- 1084
		if not uiArt:tryPlace( -- 1085
			"brand_game_logo_h", -- 1085
			"splash_game_logo", -- 1085
			w * 0.5, -- 1085
			h * 0.52, -- 1085
			logoH * 2.4, -- 1085
			logoH, -- 1085
			{opacity = alpha, layer = 2} -- 1085
		) then -- 1085
			texts:put( -- 1086
				"title", -- 1086
				"向西守望", -- 1086
				w * 0.5, -- 1086
				h * 0.52, -- 1086
				toColor(PALETTE.textBright), -- 1086
				0.5, -- 1086
				0.5, -- 1086
				"Center", -- 1086
				8, -- 1086
				alpha, -- 1086
				0 -- 1086
			) -- 1086
		end -- 1086
	end -- 1086
	if t >= 0.35 and t < 4.15 then -- 1090
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 1091
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 1092
		texts:put( -- 1093
			"xs", -- 1093
			skipText, -- 1093
			w - 48 - frame.safe.right * 0.6, -- 1093
			36 + frame.safe.bottom * 0.4, -- 1093
			toColor(PALETTE.textDim), -- 1093
			1, -- 1093
			0.5, -- 1093
			"Right", -- 1093
			1.4, -- 1093
			hintA, -- 1093
			0 -- 1093
		) -- 1093
	end -- 1093
	return {type = "none"} -- 1096
end -- 1031
function MenuRenderer.prototype.drawTitle(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1099
	fillHGradRect( -- 1110
		uiDraw, -- 1110
		0, -- 1110
		0, -- 1110
		w * 0.22 + frame.safe.left * 0.5, -- 1110
		h, -- 1110
		Color(9, 11, 18, 192), -- 1110
		Color(9, 11, 18, 116) -- 1110
	) -- 1110
	fillHGradRect( -- 1111
		uiDraw, -- 1111
		w * 0.22 + frame.safe.left * 0.5, -- 1111
		0, -- 1111
		w * 0.28, -- 1111
		h, -- 1111
		Color(9, 11, 18, 116), -- 1111
		Color(9, 11, 18, 0) -- 1111
	) -- 1111
	fillVGradRect( -- 1112
		uiDraw, -- 1112
		0, -- 1112
		0, -- 1112
		w, -- 1112
		78, -- 1112
		Color(8, 10, 16, 138), -- 1112
		Color(8, 10, 16, 0) -- 1112
	) -- 1112
	local extraH = math.max(0, h - 720) -- 1114
	local titleX = 148 + frame.safe.left * 0.6 -- 1115
	local topY = h - 104 - frame.safe.top * 0.4 -- 1116
	local charStep = 66 -- 1117
	local sway = math.sin(self.time * 0.7) * 5 -- 1118
	drawMistCurve( -- 1119
		uiArt, -- 1119
		"title_mist_wisp", -- 1119
		titleX + 86 + sway, -- 1119
		topY - 122, -- 1119
		340, -- 1119
		82, -- 1119
		PALETTE.jadeMist, -- 1119
		0.2, -- 1119
		-1 -- 1119
	) -- 1119
	uiArt:tryPlace( -- 1120
		"ink_petal_mist", -- 1120
		"title_petals", -- 1120
		titleX + 12, -- 1120
		topY - 102, -- 1120
		230, -- 1120
		210, -- 1120
		{ -- 1120
			color = toColor(PALETTE.inkMist), -- 1121
			opacity = 0.4, -- 1121
			layer = -1 -- 1121
		} -- 1121
	) -- 1121
	local placedBrandTitle = uiArt:tryPlace( -- 1125
		"brand_game_logo_v", -- 1125
		"title_brand_v", -- 1125
		titleX + 22, -- 1125
		topY - 106, -- 1125
		240, -- 1125
		304, -- 1125
		{opacity = 0.98, layer = 3} -- 1125
	) -- 1125
	if not placedBrandTitle then -- 1128
		uiArt:tryPlace( -- 1129
			"ink_vstream", -- 1129
			"title_vstream", -- 1129
			titleX - 48, -- 1129
			topY - 100, -- 1129
			34, -- 1129
			290, -- 1129
			{ -- 1129
				color = toColor(PALETTE.silkDim), -- 1130
				opacity = 0.48, -- 1130
				layer = 1 -- 1130
			} -- 1130
		) -- 1130
		local c = 0 -- 1132
		do -- 1132
			c = 0 -- 1133
			while c < #VERTICAL_TITLE do -- 1133
				texts:put( -- 1134
					"title", -- 1135
					VERTICAL_TITLE[c + 1], -- 1136
					titleX, -- 1137
					topY - c * charStep, -- 1138
					toColor(PALETTE.textBright), -- 1139
					0.5, -- 1140
					0.5, -- 1141
					"Center", -- 1142
					0, -- 1143
					0.98, -- 1144
					0.1, -- 1145
					Color(8, 10, 16, 210) -- 1146
				) -- 1146
				c = c + 1 -- 1133
			end -- 1133
		end -- 1133
		drawLoneSeal( -- 1149
			uiInkDraw, -- 1150
			uiArt, -- 1151
			texts, -- 1152
			"title_lone_seal", -- 1153
			titleX + 46, -- 1154
			topY - 3 * charStep + 8, -- 1155
			26, -- 1156
			52, -- 1157
			"守", -- 1158
			"望", -- 1159
			PALETTE.sealRed, -- 1160
			PALETTE.sealText, -- 1161
			0.94, -- 1162
			4 -- 1163
		) -- 1163
	end -- 1163
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 1168
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 1169
	local poemStep = 22 -- 1170
	local p = 0 -- 1171
	do -- 1171
		p = 0 -- 1172
		while p < #EPIGRAPH_RIGHT do -- 1172
			local ch = EPIGRAPH_RIGHT[p + 1] -- 1173
			if ch ~= "" then -- 1174
				texts:put( -- 1175
					"xs", -- 1175
					ch, -- 1175
					colRightX, -- 1175
					topY - 22 - p * poemStep, -- 1175
					toColor(PALETTE.textMid), -- 1175
					0.5, -- 1175
					0.5, -- 1175
					"Center", -- 1175
					0, -- 1175
					0.86, -- 1175
					0.08 -- 1175
				) -- 1175
			end -- 1175
			p = p + 1 -- 1172
		end -- 1172
	end -- 1172
	do -- 1172
		p = 0 -- 1178
		while p < #EPIGRAPH_LEFT do -- 1178
			texts:put( -- 1179
				"xs", -- 1179
				EPIGRAPH_LEFT[p + 1], -- 1179
				colLeftX, -- 1179
				topY - 68 - p * poemStep, -- 1179
				toColor(PALETTE.amberCore), -- 1179
				0.5, -- 1179
				0.5, -- 1179
				"Center", -- 1179
				0, -- 1179
				0.9, -- 1179
				0.08 -- 1179
			) -- 1179
			p = p + 1 -- 1178
		end -- 1178
	end -- 1178
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1183
		TITLE_ITEMS, -- 1185
		function(____, it) return it.id ~= "quit" end -- 1185
	) -- 1185
	local items = self.hasSession and ({ -- 1186
		{id = "continue", zh = "继续游戏"}, -- 1187
		table.unpack(baseItems) -- 1187
	}) or baseItems -- 1188
	if self.selected >= #items then -- 1189
		self.selected = 0 -- 1190
	end -- 1190
	local denseTitle = #items >= 6 -- 1192
	local veryDenseTitle = #items >= 7 -- 1193
	local menuX = 112 + frame.safe.left * 0.6 -- 1194
	local btnW = 280 -- 1195
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 1196
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 1197
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 1198
	local boxes = {} -- 1199
	local i = 0 -- 1200
	do -- 1200
		i = 0 -- 1201
		while i < #items do -- 1201
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 1202
			i = i + 1 -- 1201
		end -- 1201
	end -- 1201
	if not self.titleConfirmNewGame then -- 1205
		local prevTitleSel = self.selected -- 1206
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1207
		if self.selected ~= prevTitleSel then -- 1208
			self:emitSound("hover") -- 1209
		end -- 1209
	end -- 1209
	do -- 1209
		i = 0 -- 1213
		while i < #items do -- 1213
			local by = boxes[i + 1].y -- 1214
			local active = not self.titleConfirmNewGame and self.selected == i -- 1215
			local cy = by + btnH * 0.5 -- 1216
			local shiftX = active and 10 or 0 -- 1217
			if active then -- 1219
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1220
				drawSilkRibbon( -- 1221
					uiDraw, -- 1221
					uiArt, -- 1221
					"title_rib_red_" .. tostring(i), -- 1221
					menuX + 124, -- 1221
					cy, -- 1221
					290, -- 1221
					btnH, -- 1221
					PALETTE.rougeSoft, -- 1221
					0.52 * breathe, -- 1221
					0 -- 1221
				) -- 1221
				drawHairline( -- 1222
					uiInkDraw, -- 1222
					uiArt, -- 1222
					"title_rib_line_" .. tostring(i), -- 1222
					menuX + 114, -- 1222
					by + 4, -- 1222
					230, -- 1222
					PALETTE.silkLine, -- 1222
					0.42 * breathe, -- 1222
					false, -- 1222
					2 -- 1222
				) -- 1222
				drawBlossomDot( -- 1223
					uiInkDraw, -- 1223
					uiArt, -- 1223
					"title_dot_" .. tostring(i), -- 1223
					menuX + 14, -- 1223
					cy, -- 1223
					15, -- 1223
					PALETTE.rouge, -- 1223
					0.96, -- 1223
					4 -- 1223
				) -- 1223
				fillRadialGlow( -- 1224
					uiGlow, -- 1224
					menuX + 14, -- 1224
					cy, -- 1224
					22, -- 1224
					16, -- 1224
					toColor(PALETTE.rouge, 28 * breathe), -- 1224
					Color(182, 58, 56, 0), -- 1224
					10 -- 1224
				) -- 1224
			else -- 1224
				drawBlossomDot( -- 1226
					uiInkDraw, -- 1226
					uiArt, -- 1226
					"title_dot_" .. tostring(i), -- 1226
					menuX + 14, -- 1226
					cy, -- 1226
					8, -- 1226
					PALETTE.silkDim, -- 1226
					0.4, -- 1226
					3 -- 1226
				) -- 1226
			end -- 1226
			texts:put( -- 1229
				veryDenseTitle and "sm" or "md", -- 1230
				items[i + 1].zh, -- 1231
				menuX + 34 + shiftX, -- 1232
				cy, -- 1233
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1234
				0, -- 1235
				0.5, -- 1236
				"Left", -- 1237
				active and 4 or 2.6, -- 1238
				active and 1 or 0.88, -- 1239
				0.1 -- 1240
			) -- 1240
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1242
				texts:put( -- 1243
					"xs", -- 1244
					"· " .. self.sessionLabel, -- 1245
					menuX + 168 + shiftX, -- 1246
					cy, -- 1247
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1248
					0, -- 1249
					0.5, -- 1250
					"Left", -- 1251
					1.2, -- 1252
					active and 0.92 or 0.72, -- 1253
					0.08 -- 1254
				) -- 1254
			end -- 1254
			i = i + 1 -- 1213
		end -- 1213
	end -- 1213
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1259
	texts:put( -- 1260
		"xs", -- 1260
		titleHint, -- 1260
		menuX + 12, -- 1260
		34 + frame.safe.bottom * 0.45, -- 1260
		toColor(PALETTE.textDim), -- 1260
		0, -- 1260
		0.5, -- 1260
		"Left", -- 1260
		1.4, -- 1260
		0.88, -- 1260
		0.08 -- 1260
	) -- 1260
	local badgeRight = w - frame.safe.right * 0.5 -- 1263
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 1264
	fillHGradRect( -- 1265
		uiDraw, -- 1265
		badgeRight - 270, -- 1265
		0, -- 1265
		270 + frame.safe.right * 0.5, -- 1265
		86, -- 1265
		Color(8, 10, 16, 0), -- 1265
		Color(8, 10, 16, 204) -- 1265
	) -- 1265
	uiArt:tryPlace( -- 1266
		"brand_team_badge", -- 1266
		"title_team_badge", -- 1266
		badgeRight - 118, -- 1266
		badgeY, -- 1266
		168, -- 1266
		54, -- 1266
		{opacity = 0.95, layer = 3} -- 1266
	) -- 1266
	if self.titleConfirmNewGame then -- 1270
		local dlgRes = self:drawConfirmDialog( -- 1271
			frame, -- 1272
			uiDraw, -- 1273
			uiInkDraw, -- 1274
			uiArt, -- 1275
			texts, -- 1276
			w, -- 1277
			h, -- 1278
			"开启新旅程", -- 1279
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 1280
			"确认开始", -- 1281
			"取消返回", -- 1282
			self.titleConfirmSel, -- 1283
			function(sel) -- 1284
				self.titleConfirmSel = sel -- 1285
			end -- 1284
		) -- 1284
		if dlgRes == "confirm" then -- 1288
			self.titleConfirmNewGame = false -- 1289
			self:emitSound("start") -- 1290
			self:resetInput() -- 1291
			return {type = "start"} -- 1292
		end -- 1292
		if dlgRes == "cancel" then -- 1294
			self.titleConfirmNewGame = false -- 1295
			self:emitSound("back") -- 1296
			self:resetInput() -- 1297
		end -- 1297
		return {type = "none"} -- 1299
	end -- 1299
	if self.titleTutorialPrompt then -- 1302
		return self:drawFirstStartTutorialPrompt( -- 1303
			frame, -- 1303
			input, -- 1303
			uiDraw, -- 1303
			uiInkDraw, -- 1303
			uiArt, -- 1303
			uiGlow, -- 1303
			texts, -- 1303
			w, -- 1303
			h -- 1303
		) -- 1303
	end -- 1303
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1306
	if hit >= 0 or frame.keys.confirm then -- 1307
		local idx = hit >= 0 and hit or self.selected -- 1308
		local id = items[idx + 1].id -- 1309
		if id == "continue" then -- 1310
			self:emitSound("start") -- 1310
			return {type = "continue"} -- 1310
		end -- 1310
		if id == "start" then -- 1311
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1312
				self.titleConfirmNewGame = true -- 1313
				self.titleConfirmSel = 1 -- 1314
				self:emitSound("confirm") -- 1315
				self:resetInput() -- 1316
				return {type = "none"} -- 1317
			end -- 1317
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then -- 1319
				self.titleTutorialPrompt = true -- 1320
				self.titleTutorialSel = 0 -- 1321
				self:emitSound("confirm") -- 1322
				self:resetInput() -- 1323
				return {type = "none"} -- 1324
			end -- 1324
			self:emitSound("start") -- 1326
			return {type = "start"} -- 1327
		end -- 1327
		if id == "chapters" then -- 1329
			self:emitSound("confirm") -- 1329
			return {type = "openChapters"} -- 1329
		end -- 1329
		if id == "saves" then -- 1330
			self:openSaves(false) -- 1331
			self:emitSound("confirm") -- 1332
			return {type = "openSaves"} -- 1333
		end -- 1333
		if id == "settings" then -- 1335
			self:openSettings() -- 1336
			self:emitSound("confirm") -- 1337
			return {type = "openSettings"} -- 1338
		end -- 1338
		if id == "quit" then -- 1340
			self:emitSound("back") -- 1340
			return {type = "quit"} -- 1340
		end -- 1340
		self.tutorialBook:reset(frame.mode) -- 1341
		self.controlsTab = self.tutorialBook.modeTab -- 1342
		self.controlsTabManual = false -- 1343
		self:emitSound("confirm") -- 1344
		return {type = "openControls"} -- 1345
	end -- 1345
	return {type = "none"} -- 1347
end -- 1099
function MenuRenderer.prototype.drawFirstStartTutorialPrompt(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1351
	if frame.back or frame.rightClick then -- 1362
		self.titleTutorialPrompt = false -- 1363
		self:emitSound("back") -- 1364
		self:resetInput() -- 1365
		return {type = "none"} -- 1366
	end -- 1366
	local dlgW = math.min(620, w - 96) -- 1368
	local dlgH = 278 -- 1369
	local dlgX = (w - dlgW) * 0.5 -- 1370
	local dlgY = (h - dlgH) * 0.5 -- 1371
	local btnW = dlgW - 88 -- 1372
	local btnH = 40 -- 1373
	local btnGap = 10 -- 1374
	local btnX = dlgX + 44 -- 1375
	local firstBtnY = dlgY + 124 -- 1376
	local boxes = { -- 1377
		Rect(btnX, firstBtnY, btnW, btnH), -- 1378
		Rect(btnX, firstBtnY - (btnH + btnGap), btnW, btnH), -- 1379
		Rect(btnX, firstBtnY - (btnH + btnGap) * 2, btnW, btnH) -- 1380
	} -- 1380
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1383
	local cur = self.titleTutorialSel -- 1384
	if frame.click and hit >= 0 then -- 1385
		cur = hit -- 1386
	elseif frame.keys.up or frame.keys.left or frame.wheelY > 0.25 then -- 1387
		cur = (cur + 2) % 3 -- 1388
	elseif frame.keys.down or frame.keys.right or frame.wheelY < -0.25 then -- 1389
		cur = (cur + 1) % 3 -- 1390
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1391
		cur = hit -- 1392
	end -- 1392
	if cur ~= self.titleTutorialSel then -- 1394
		self.titleTutorialSel = cur -- 1395
		self:emitSound("hover") -- 1396
	end -- 1396
	uiDraw:drawRect( -- 1399
		Rect(0, 0, w, h), -- 1399
		Color(6, 8, 14, 194) -- 1399
	) -- 1399
	uiDraw:drawRect( -- 1400
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1400
		Color(14, 18, 28, 246) -- 1400
	) -- 1400
	drawFiligreeCorners( -- 1401
		uiInkDraw, -- 1401
		uiArt, -- 1401
		"tut_prompt_frame", -- 1401
		dlgX, -- 1401
		dlgY, -- 1401
		dlgW, -- 1401
		dlgH, -- 1401
		PALETTE.amberCore, -- 1401
		0.85, -- 1401
		28, -- 1401
		true, -- 1401
		5 -- 1401
	) -- 1401
	texts:put( -- 1402
		"lg", -- 1402
		"初次启程 · 先熟悉操控与玩法？", -- 1402
		w * 0.5, -- 1402
		dlgY + dlgH - 38, -- 1402
		toColor(PALETTE.textBright), -- 1402
		0.5, -- 1402
		0.5, -- 1402
		"Center", -- 1402
		2.2, -- 1402
		0.98, -- 1402
		0.1 -- 1402
	) -- 1402
	drawHairline( -- 1403
		uiInkDraw, -- 1403
		uiArt, -- 1403
		"tut_prompt_div", -- 1403
		w * 0.5, -- 1403
		dlgY + dlgH - 64, -- 1403
		dlgW - 88, -- 1403
		PALETTE.silkDim, -- 1403
		0.58, -- 1403
		true, -- 1403
		4 -- 1403
	) -- 1403
	texts:put( -- 1404
		"xs", -- 1404
		"实战演练约 1 分钟，不留存档；随时可在标题页「新手教程」重看。", -- 1404
		w * 0.5, -- 1404
		dlgY + dlgH - 86, -- 1404
		toColor(PALETTE.textMid), -- 1404
		0.5, -- 1404
		0.5, -- 1404
		"Center", -- 1404
		0.5, -- 1404
		0.92, -- 1404
		0.08 -- 1404
	) -- 1404
	local options = {{label = "进入新手演练（1 分钟上手 · 推荐）", accent = PALETTE.rouge, primary = true}, {label = "先看 4 页动态图解", accent = PALETTE.amberCore}, {label = "直接进入正篇", accent = PALETTE.silkLine}} -- 1406
	local bi = 0 -- 1411
	do -- 1411
		bi = 0 -- 1412
		while bi < 3 do -- 1412
			local bx = boxes[bi + 1] -- 1413
			local opt = options[bi + 1] -- 1414
			local isSel = cur == bi -- 1415
			if isSel and opt.primary then -- 1416
				fillRadialGlow( -- 1417
					uiGlow, -- 1417
					bx.x + bx.width * 0.5, -- 1417
					bx.y + bx.height * 0.5, -- 1417
					bx.width * 0.48, -- 1417
					28, -- 1417
					toColor(PALETTE.rouge, 52), -- 1417
					Color(182, 58, 56, 0), -- 1417
					12 -- 1417
				) -- 1417
			end -- 1417
			local fillCol = isSel and (opt.primary and toColor(PALETTE.rougeSoft, 210) or Color(28, 36, 52, 224)) or Color(18, 22, 32, 175) -- 1419
			uiInkDraw:drawRect( -- 1422
				bx, -- 1422
				fillCol, -- 1422
				isSel and 1.3 or 0.85, -- 1422
				toColor(isSel and opt.accent or PALETTE.silkDim, isSel and 235 or 140) -- 1422
			) -- 1422
			texts:put( -- 1423
				"sm", -- 1424
				opt.label, -- 1425
				bx.x + bx.width * 0.5, -- 1426
				bx.y + bx.height * 0.5, -- 1427
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 1428
				0.5, -- 1429
				0.5, -- 1430
				"Center", -- 1431
				1.4, -- 1432
				isSel and 1 or 0.86, -- 1433
				0.08 -- 1434
			) -- 1434
			bi = bi + 1 -- 1412
		end -- 1412
	end -- 1412
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1438
		self.titleTutorialPrompt = false -- 1439
		input.settings.tutorialPrompted = true -- 1440
		saveControlSettings(input.settings) -- 1441
		self:resetInput() -- 1442
		if cur == 0 then -- 1443
			self:emitSound("start") -- 1444
			return {type = "startTutorial"} -- 1445
		end -- 1445
		if cur == 1 then -- 1447
			self.tutorialBook:reset(frame.mode) -- 1448
			self.controlsTab = self.tutorialBook.modeTab -- 1449
			self.controlsTabManual = false -- 1450
			self:emitSound("confirm") -- 1451
			return {type = "openControls"} -- 1452
		end -- 1452
		self:emitSound("start") -- 1454
		return {type = "start"} -- 1455
	end -- 1455
	return {type = "none"} -- 1457
end -- 1351
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected, subMessage) -- 1461
	if frame.back or frame.rightClick then -- 1477
		return "cancel" -- 1478
	end -- 1478
	local hasSub = subMessage ~= nil and subMessage ~= "" -- 1480
	local dlgW = math.min(540, w - 120) -- 1481
	local dlgH = hasSub and 248 or 224 -- 1482
	local dlgX = (w - dlgW) * 0.5 -- 1483
	local dlgY = (h - dlgH) * 0.5 -- 1484
	local btnW = 166 -- 1485
	local btnH = 40 -- 1486
	local btnGap = 28 -- 1487
	local btnY = dlgY + 28 -- 1488
	local btn0X = w * 0.5 - btnW - btnGap * 0.5 -- 1489
	local btn1X = w * 0.5 + btnGap * 0.5 -- 1490
	local boxes = { -- 1491
		Rect(btn0X, btnY, btnW, btnH), -- 1491
		Rect(btn1X, btnY, btnW, btnH) -- 1491
	} -- 1491
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1493
	local cur = selected -- 1494
	if frame.click and hit >= 0 then -- 1495
		cur = hit -- 1496
	elseif frame.keys.left or frame.keys.up then -- 1497
		cur = 0 -- 1498
	elseif frame.keys.right or frame.keys.down then -- 1499
		cur = 1 -- 1500
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1501
		cur = hit -- 1502
	end -- 1502
	if cur ~= selected then -- 1504
		setSelected(cur) -- 1505
		self:emitSound("hover") -- 1506
	end -- 1506
	uiDraw:drawRect( -- 1509
		Rect(0, 0, w, h), -- 1509
		Color(6, 8, 14, 186) -- 1509
	) -- 1509
	uiDraw:drawRect( -- 1510
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1510
		Color(14, 17, 26, 244) -- 1510
	) -- 1510
	drawFiligreeCorners( -- 1511
		uiInkDraw, -- 1511
		uiArt, -- 1511
		"confirm_dlg_frame", -- 1511
		dlgX, -- 1511
		dlgY, -- 1511
		dlgW, -- 1511
		dlgH, -- 1511
		PALETTE.silkLine, -- 1511
		0.85, -- 1511
		28, -- 1511
		true, -- 1511
		5 -- 1511
	) -- 1511
	texts:put( -- 1512
		"lg", -- 1512
		heading, -- 1512
		w * 0.5, -- 1512
		dlgY + dlgH - 44, -- 1512
		toColor(PALETTE.textBright), -- 1512
		0.5, -- 1512
		0.5, -- 1512
		"Center", -- 1512
		3, -- 1512
		0.98, -- 1512
		0.1 -- 1512
	) -- 1512
	drawHairline( -- 1513
		uiInkDraw, -- 1513
		uiArt, -- 1513
		"confirm_dlg_div", -- 1513
		w * 0.5, -- 1513
		dlgY + dlgH - 72, -- 1513
		dlgW - 84, -- 1513
		PALETTE.silkDim, -- 1513
		0.56, -- 1513
		true, -- 1513
		4 -- 1513
	) -- 1513
	if hasSub then -- 1514
		texts:put( -- 1515
			"sm", -- 1515
			message, -- 1515
			w * 0.5, -- 1515
			dlgY + dlgH - 104, -- 1515
			toColor(PALETTE.textBright), -- 1515
			0.5, -- 1515
			0.5, -- 1515
			"Center", -- 1515
			0.8, -- 1515
			0.96, -- 1515
			0.08 -- 1515
		) -- 1515
		texts:put( -- 1516
			"xs", -- 1516
			subMessage, -- 1516
			w * 0.5, -- 1516
			dlgY + dlgH - 136, -- 1516
			toColor(PALETTE.textDim), -- 1516
			0.5, -- 1516
			0.5, -- 1516
			"Center", -- 1516
			0.6, -- 1516
			0.9, -- 1516
			0.08 -- 1516
		) -- 1516
	else -- 1516
		texts:put( -- 1518
			"sm", -- 1518
			message, -- 1518
			w * 0.5, -- 1518
			dlgY + dlgH - 110, -- 1518
			toColor(PALETTE.textMid), -- 1518
			0.5, -- 1518
			0.5, -- 1518
			"Center", -- 1518
			0.8, -- 1518
			0.94, -- 1518
			0.08 -- 1518
		) -- 1518
	end -- 1518
	local labels = {confirmLabel, cancelLabel} -- 1521
	local bi = 0 -- 1522
	do -- 1522
		bi = 0 -- 1523
		while bi < 2 do -- 1523
			local bx = boxes[bi + 1] -- 1524
			local isSel = cur == bi -- 1525
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 1526
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1529
			uiInkDraw:drawRect( -- 1532
				bx, -- 1532
				fillCol, -- 1532
				1.1, -- 1532
				toColor(borderCol, isSel and 235 or 145) -- 1532
			) -- 1532
			texts:put( -- 1533
				"sm", -- 1534
				labels[bi + 1], -- 1535
				bx.x + bx.width * 0.5, -- 1536
				bx.y + bx.height * 0.5, -- 1537
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 1538
				0.5, -- 1539
				0.5, -- 1540
				"Center", -- 1541
				2, -- 1542
				isSel and 1 or 0.84, -- 1543
				0.08 -- 1544
			) -- 1544
			bi = bi + 1 -- 1523
		end -- 1523
	end -- 1523
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1548
		return cur == 0 and "confirm" or "cancel" -- 1549
	end -- 1549
	return "none" -- 1551
end -- 1461
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 1554
	local label = "仍要返回标题" -- 1558
	if action.type == "quit" then -- 1559
		label = "仍要退出" -- 1559
	end -- 1559
	if action.type == "jump" then -- 1560
		label = "仍要进入章节" -- 1560
	end -- 1560
	local decision = self:drawConfirmDialog( -- 1561
		frame, -- 1562
		uiDraw, -- 1562
		uiInkDraw, -- 1562
		uiArt, -- 1562
		texts, -- 1562
		w, -- 1562
		h, -- 1562
		"自动存档失败", -- 1563
		"现在离开会丢失上次存档后的进度。", -- 1563
		label, -- 1563
		"留在游戏", -- 1563
		self.unsavedExitSel, -- 1564
		function(sel) -- 1564
			self.unsavedExitSel = sel -- 1564
		end -- 1564
	) -- 1564
	if decision ~= "none" then -- 1566
		self.unsavedExit = nil -- 1567
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 1568
		self:resetInput() -- 1569
	end -- 1569
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 1571
end -- 1554
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 1575
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 1587
	if #self.saveSlots == 0 then -- 1588
		self:refreshSaveSlots() -- 1589
	end -- 1589
	local slots = self.saveSlots -- 1591
	if self.saveSelected >= #slots then -- 1592
		self.saveSelected = 0 -- 1593
	end -- 1593
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 1596
		self:emitSound("back") -- 1597
		return backAction -- 1598
	end -- 1598
	uiDraw:drawRect( -- 1601
		Rect(0, 0, w, h), -- 1601
		Color(10, 12, 19, 208) -- 1601
	) -- 1601
	local target = getActiveTarget() -- 1603
	local ____opt_6 = getReleaseConfig() -- 1604
	local isPortableSave = (____opt_6 and ____opt_6.saveLayout) == "portable" -- 1604
	local marginX = math.max( -- 1605
		96, -- 1605
		56 + math.max(frame.safe.left, frame.safe.right) -- 1605
	) -- 1605
	local topHeadY = h - 58 - frame.safe.top * 0.35 -- 1606
	texts:put( -- 1607
		"lg", -- 1607
		fromPause and "存取档案" or "读取存档", -- 1607
		marginX, -- 1607
		topHeadY, -- 1607
		toColor(PALETTE.textBright), -- 1607
		0, -- 1607
		0.5, -- 1607
		"Left", -- 1607
		4, -- 1607
		0.98, -- 1607
		0.1 -- 1607
	) -- 1607
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or (isPortableSave and "便携目录 saves/ · 支持自动存档与三处独立槽位" or "本机存档 · 支持自动存档与三处独立槽位") -- 1608
	texts:put( -- 1613
		"xs", -- 1613
		subDesc, -- 1613
		marginX + 168, -- 1613
		topHeadY - 2, -- 1613
		toColor(PALETTE.amberCore), -- 1613
		0, -- 1613
		0.5, -- 1613
		"Left", -- 1613
		1.2, -- 1613
		0.86, -- 1613
		0.08 -- 1613
	) -- 1613
	drawHairline( -- 1614
		uiInkDraw, -- 1614
		uiArt, -- 1614
		"saves_top_line", -- 1614
		w * 0.5, -- 1614
		topHeadY - 30, -- 1614
		w - marginX * 2, -- 1614
		PALETTE.silkDim, -- 1614
		0.6, -- 1614
		true, -- 1614
		2 -- 1614
	) -- 1614
	local panelW = math.min(880, w - marginX * 2) -- 1616
	local panelX = (w - panelW) * 0.5 -- 1617
	local cardH = 92 -- 1618
	local cardGap = 16 -- 1619
	local firstTop = topHeadY - 58 -- 1620
	local cardBoxes = {} -- 1621
	local i = 0 -- 1622
	do -- 1622
		i = 0 -- 1623
		while i < #slots do -- 1623
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 1624
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 1625
			i = i + 1 -- 1623
		end -- 1623
	end -- 1623
	local function actionsForSlot(slot) -- 1628
		local acts = {} -- 1629
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 1630
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 1631
		end -- 1631
		if slot.exists then -- 1633
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 1634
		end -- 1634
		if slot.status ~= "missing" then -- 1636
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 1637
		end -- 1637
		return acts -- 1639
	end -- 1628
	if self.saveConfirmKind == "" then -- 1642
		local prevSel = self.saveSelected -- 1643
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 1644
		if self.saveSelected ~= prevSel then -- 1645
			self.saveActionSelected = 0 -- 1646
			self:emitSound("hover") -- 1647
		end -- 1647
	end -- 1647
	local function slotTitleOf(id) -- 1651
		if id == "auto" then -- 1652
			return "自动存档" -- 1652
		end -- 1652
		if id == 1 then -- 1653
			return "档案一" -- 1653
		end -- 1653
		if id == 2 then -- 1654
			return "档案二" -- 1654
		end -- 1654
		return "档案三" -- 1655
	end -- 1651
	local activeActionBoxes = {} -- 1658
	local activeActions = {} -- 1659
	do -- 1659
		i = 0 -- 1661
		while i < #slots do -- 1661
			local slot = slots[i + 1] -- 1662
			local box = cardBoxes[i + 1] -- 1663
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 1664
			local acts = actionsForSlot(slot) -- 1665
			if self.saveSelected == i then -- 1666
				activeActions = acts -- 1667
				if self.saveActionSelected >= #acts then -- 1668
					self.saveActionSelected = 0 -- 1669
				end -- 1669
			end -- 1669
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 1673
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 1674
			uiInkDraw:drawRect( -- 1675
				box, -- 1675
				cardBg, -- 1675
				active and 1.3 or 0.8, -- 1675
				toColor(cardBorder, active and 225 or 120) -- 1675
			) -- 1675
			if active then -- 1676
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1677
				drawSilkRibbon( -- 1678
					uiDraw, -- 1678
					uiArt, -- 1678
					"save_rib_" .. tostring(i), -- 1678
					panelX + panelW * 0.5, -- 1678
					box.y + box.height * 0.5, -- 1678
					panelW + 10, -- 1678
					box.height - 6, -- 1678
					PALETTE.rougeSoft, -- 1678
					0.24 * breathe, -- 1678
					0 -- 1678
				) -- 1678
				drawBlossomDot( -- 1679
					uiInkDraw, -- 1679
					uiArt, -- 1679
					"save_dot_" .. tostring(i), -- 1679
					box.x + 22, -- 1679
					box.y + box.height - 28, -- 1679
					13, -- 1679
					PALETTE.rouge, -- 1679
					0.96, -- 1679
					4 -- 1679
				) -- 1679
				fillRadialGlow( -- 1680
					uiGlow, -- 1680
					box.x + 22, -- 1680
					box.y + box.height - 28, -- 1680
					18, -- 1680
					14, -- 1680
					toColor(PALETTE.rouge, 24 * breathe), -- 1680
					Color(182, 58, 56, 0), -- 1680
					10 -- 1680
				) -- 1680
			else -- 1680
				drawBlossomDot( -- 1682
					uiInkDraw, -- 1682
					uiArt, -- 1682
					"save_dot_" .. tostring(i), -- 1682
					box.x + 22, -- 1682
					box.y + box.height - 28, -- 1682
					7, -- 1682
					PALETTE.silkDim, -- 1682
					0.48, -- 1682
					3 -- 1682
				) -- 1682
			end -- 1682
			local titleX = box.x + 44 -- 1685
			local titleY = box.y + box.height - 28 -- 1686
			texts:put( -- 1687
				"md", -- 1687
				slotTitleOf(slot.id), -- 1687
				titleX, -- 1687
				titleY, -- 1687
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1687
				0, -- 1687
				0.5, -- 1687
				"Left", -- 1687
				2.2, -- 1687
				active and 1 or 0.88, -- 1687
				0.08 -- 1687
			) -- 1687
			if slot.exists then -- 1689
				local rt = themeOf(slot.roomKey) -- 1690
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 1691
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 1692
				texts:put( -- 1693
					"sm", -- 1693
					chapTag, -- 1693
					titleX + 118, -- 1693
					titleY, -- 1693
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 1693
					0, -- 1693
					0.5, -- 1693
					"Left", -- 1693
					1.4, -- 1693
					0.94, -- 1693
					0.08 -- 1693
				) -- 1693
				local parts = {} -- 1695
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 1696
				local dur = formatPlayDuration(slot.playSeconds) -- 1697
				if dur ~= "" then -- 1698
					parts[#parts + 1] = "时长 " .. dur -- 1699
				end -- 1699
				local savedStr = formatSavedAt(slot.savedAt) -- 1701
				if savedStr ~= "" then -- 1702
					parts[#parts + 1] = "保存于 " .. savedStr -- 1703
				end -- 1703
				if slot.recovered then -- 1705
					parts[#parts + 1] = "备份恢复" -- 1706
				end -- 1706
				texts:put( -- 1708
					"xs", -- 1708
					table.concat(parts, "   ·   "), -- 1708
					titleX, -- 1708
					box.y + 26, -- 1708
					toColor(PALETTE.textDim), -- 1708
					0, -- 1708
					0.5, -- 1708
					"Left", -- 1708
					0.8, -- 1708
					0.88, -- 1708
					0.08 -- 1708
				) -- 1708
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 1709
				texts:put( -- 1710
					"sm", -- 1710
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 1710
					titleX + 118, -- 1710
					titleY, -- 1710
					toColor(PALETTE.rouge), -- 1710
					0, -- 1710
					0.5, -- 1710
					"Left", -- 1710
					1.4, -- 1710
					0.94, -- 1710
					0.08 -- 1710
				) -- 1710
				texts:put( -- 1711
					"xs", -- 1711
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 1711
					titleX, -- 1711
					box.y + 26, -- 1711
					toColor(PALETTE.textDim), -- 1711
					0, -- 1711
					0.5, -- 1711
					"Left", -- 1711
					0.8, -- 1711
					0.82, -- 1711
					0.08 -- 1711
				) -- 1711
			else -- 1711
				texts:put( -- 1713
					"sm", -- 1713
					"空档", -- 1713
					titleX + 118, -- 1713
					titleY, -- 1713
					toColor(PALETTE.textDim), -- 1713
					0, -- 1713
					0.5, -- 1713
					"Left", -- 1713
					1.4, -- 1713
					0.72, -- 1713
					0.08 -- 1713
				) -- 1713
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and "轻触右侧「存入此档」保存当前进度" or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 或点右侧「存入此档」保存进度" or "按回车或点击右侧「存入此档」保存当前进度")) or "游玩中可在暂歇菜单手动保存") -- 1714
				texts:put( -- 1723
					"xs", -- 1723
					emptyTip, -- 1723
					titleX, -- 1723
					box.y + 26, -- 1723
					toColor(PALETTE.textDim), -- 1723
					0, -- 1723
					0.5, -- 1723
					"Left", -- 1723
					0.8, -- 1723
					0.7, -- 1723
					0.08 -- 1723
				) -- 1723
			end -- 1723
			local touchBtn = frame.mode == "touch" -- 1727
			local btnW = touchBtn and 102 or 88 -- 1728
			local btnH = touchBtn and 38 or 30 -- 1729
			local btnGap = touchBtn and 10 or 8 -- 1730
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 1731
			local actStartX = box.x + box.width - 18 - totalActW -- 1732
			local actY = box.y + (box.height - btnH) * 0.5 -- 1733
			local rowBtnBoxes = {} -- 1734
			local ai = 0 -- 1735
			do -- 1735
				ai = 0 -- 1736
				while ai < #acts do -- 1736
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH) -- 1737
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 1738
					local btnFocused = active and self.saveActionSelected == ai -- 1739
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 1740
					local highlight = btnFocused or btnHover -- 1741
					local isDel = acts[ai + 1].id == "delete" -- 1742
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 1743
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1746
					uiInkDraw:drawRect( -- 1749
						bx, -- 1749
						bg, -- 1749
						1, -- 1749
						toColor(bd, highlight and 235 or 135) -- 1749
					) -- 1749
					texts:put( -- 1750
						"xs", -- 1751
						acts[ai + 1].zh, -- 1752
						bx.x + bx.width * 0.5, -- 1753
						bx.y + bx.height * 0.5, -- 1754
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 1755
						0.5, -- 1756
						0.5, -- 1757
						"Center", -- 1758
						0.8, -- 1759
						highlight and 1 or 0.86, -- 1760
						0.08 -- 1761
					) -- 1761
					ai = ai + 1 -- 1736
				end -- 1736
			end -- 1736
			if self.saveSelected == i then -- 1764
				activeActionBoxes = rowBtnBoxes -- 1765
			end -- 1765
			i = i + 1 -- 1661
		end -- 1661
	end -- 1661
	local backX = marginX -- 1769
	local backY = 38 + frame.safe.bottom * 0.45 -- 1770
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 1771
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 1772
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 1773
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 1776
	drawSilkKeycap( -- 1777
		uiInkDraw, -- 1777
		texts, -- 1777
		backX, -- 1777
		backY + 4, -- 1777
		savesKeyW, -- 1777
		24, -- 1777
		savesBackKey, -- 1777
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1777
		0.92, -- 1777
		backHover -- 1777
	) -- 1777
	texts:put( -- 1778
		"sm", -- 1778
		fromPause and "返回暂停" or "返回标题", -- 1778
		backX + savesKeyW + 12, -- 1778
		backY + 16, -- 1778
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1778
		0, -- 1778
		0.5, -- 1778
		"Left", -- 1778
		1.8, -- 1778
		0.9, -- 1778
		0.08 -- 1778
	) -- 1778
	local savesRightHint = frame.mode == "touch" and "轻触槽位或右侧按钮操作" or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 1779
	texts:put( -- 1784
		"xs", -- 1784
		savesRightHint, -- 1784
		w - marginX, -- 1784
		backY + 16, -- 1784
		toColor(PALETTE.textDim), -- 1784
		1, -- 1784
		0.5, -- 1784
		"Right", -- 1784
		1.2, -- 1784
		0.78, -- 1784
		0.08 -- 1784
	) -- 1784
	if self.saveConfirmKind ~= "" then -- 1786
		local isDel = self.saveConfirmKind == "delete" -- 1787
		local dlgRes = self:drawConfirmDialog( -- 1788
			frame, -- 1789
			uiDraw, -- 1790
			uiInkDraw, -- 1791
			uiArt, -- 1792
			texts, -- 1793
			w, -- 1794
			h, -- 1795
			isDel and "删除存档" or "覆盖存档", -- 1796
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 1797
			isDel and "确认删除" or "确认覆盖", -- 1800
			"取消", -- 1801
			self.saveConfirmSel, -- 1802
			function(sel) -- 1803
				self.saveConfirmSel = sel -- 1804
			end -- 1803
		) -- 1803
		if dlgRes == "confirm" then -- 1807
			local kind = self.saveConfirmKind -- 1808
			local slotId = self.saveConfirmSlot -- 1809
			self.saveConfirmKind = "" -- 1810
			self:resetInput() -- 1811
			self:emitSound(kind == "delete" and "back" or "confirm") -- 1812
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 1813
		end -- 1813
		if dlgRes == "cancel" then -- 1815
			self.saveConfirmKind = "" -- 1816
			self:emitSound("back") -- 1817
			self:resetInput() -- 1818
		end -- 1818
		return {type = "none"} -- 1820
	end -- 1820
	if frame.click and backHover then -- 1823
		self:emitSound("back") -- 1824
		return backAction -- 1825
	end -- 1825
	if #activeActions > 0 then -- 1828
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 1829
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 1830
			self.saveActionSelected = hitAct -- 1831
			self:emitSound("hover") -- 1832
		end -- 1832
		if frame.keys.left then -- 1834
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 1835
			self:emitSound("hover") -- 1836
		elseif frame.keys.right then -- 1837
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 1838
			self:emitSound("hover") -- 1839
		end -- 1839
		local triggerIdx = -1 -- 1842
		if frame.click and hitAct >= 0 then -- 1843
			self.saveActionSelected = hitAct -- 1844
			triggerIdx = hitAct -- 1845
		elseif frame.keys.confirm then -- 1846
			triggerIdx = self.saveActionSelected -- 1847
		end -- 1847
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 1850
			local chosen = activeActions[triggerIdx + 1] -- 1851
			local slot = slots[self.saveSelected + 1] -- 1852
			if chosen.id == "load" then -- 1853
				self:emitSound("start") -- 1854
				self:resetInput() -- 1855
				return {type = "loadSlot", slot = slot.id} -- 1856
			end -- 1856
			if chosen.id == "save" then -- 1858
				if slot.status ~= "missing" then -- 1859
					self.saveConfirmKind = "overwrite" -- 1860
					self.saveConfirmSlot = slot.id -- 1861
					self.saveConfirmSel = 1 -- 1862
					self:emitSound("confirm") -- 1863
					self:resetInput() -- 1864
					return {type = "none"} -- 1865
				end -- 1865
				self:emitSound("confirm") -- 1867
				self:resetInput() -- 1868
				return {type = "saveSlot", slot = slot.id} -- 1869
			end -- 1869
			if chosen.id == "delete" then -- 1871
				self.saveConfirmKind = "delete" -- 1872
				self.saveConfirmSlot = slot.id -- 1873
				self.saveConfirmSel = 1 -- 1874
				self:emitSound("confirm") -- 1875
				self:resetInput() -- 1876
				return {type = "none"} -- 1877
			end -- 1877
		end -- 1877
	end -- 1877
	return {type = "none"} -- 1882
end -- 1575
function MenuRenderer.prototype.navigateChapter(self, cur, keys) -- 1885
	local entry = CHAPTERS[cur + 1] -- 1886
	if entry == nil then -- 1887
		return 0 -- 1888
	end -- 1888
	if keys.left then -- 1890
		if cur == COMMON_START then -- 1891
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 1892
				return MUSEUM_CHAPTER_IDX -- 1893
			end -- 1893
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 1895
		end -- 1895
		if cur == SOLDIER_START or cur == CHILD_START then -- 1897
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 1898
		end -- 1898
		if cur == MUSEUM_CHAPTER_IDX then -- 1900
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 1901
		end -- 1901
		return math.max(0, cur - 1) -- 1903
	end -- 1903
	if keys.right then -- 1905
		if cur == GATE_CHAPTER_IDX then -- 1906
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 1907
				return CHILD_START -- 1908
			end -- 1908
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 1910
		end -- 1910
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 1912
			self.lastEndingSelected = cur -- 1913
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 1914
		end -- 1914
		if cur == MUSEUM_CHAPTER_IDX then -- 1916
			return COMMON_START -- 1917
		end -- 1917
		return math.min(#CHAPTERS - 1, cur + 1) -- 1919
	end -- 1919
	if keys.down then -- 1921
		if entry.track == "common" then -- 1922
			local next = nearestOnTrack("soldier", entry.col) -- 1923
			return next >= 0 and next or cur -- 1924
		end -- 1924
		if entry.track == "soldier" then -- 1926
			local next = nearestOnTrack("child", entry.col) -- 1927
			return next >= 0 and next or cur -- 1928
		end -- 1928
		if entry.track == "extra" and CHILD_END_IDX >= 0 then -- 1930
			return CHILD_END_IDX -- 1931
		end -- 1931
		return cur -- 1933
	end -- 1933
	if keys.up then -- 1935
		if entry.track == "child" then -- 1936
			local next = nearestOnTrack("soldier", entry.col) -- 1937
			return next >= 0 and next or cur -- 1938
		end -- 1938
		if entry.track == "soldier" then -- 1940
			local next = nearestOnTrack("common", entry.col) -- 1941
			return next >= 0 and next or cur -- 1942
		end -- 1942
		if entry.track == "extra" and SOLDIER_END_IDX >= 0 then -- 1944
			return SOLDIER_END_IDX -- 1945
		end -- 1945
		return cur -- 1947
	end -- 1947
	return cur -- 1949
end -- 1885
function MenuRenderer.prototype.isSessionChapter(self, entry) -- 1952
	if not self.hasSession or self.sessionRoomKey == "" or entry.room.key ~= self.sessionRoomKey then -- 1953
		return false -- 1954
	end -- 1954
	if entry.route == nil then -- 1956
		return true -- 1957
	end -- 1957
	if self.sessionRoute == "" then -- 1959
		return entry.route == "child" -- 1960
	end -- 1960
	return entry.route == self.sessionRoute -- 1962
end -- 1952
function MenuRenderer.prototype.isEntryCleared(self, entry) -- 1965
	if entry.isMuseum then -- 1966
		return self.archiveMuseumSeen -- 1967
	end -- 1967
	if entry.isEnding and entry.route == "soldier" then -- 1969
		return self.archiveSoldierCleared -- 1970
	end -- 1970
	if entry.isEnding and entry.route == "child" then -- 1972
		return self.archiveChildCleared -- 1973
	end -- 1973
	return false -- 1975
end -- 1965
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1978
	if self.chapterMuseumConfirm then -- 1988
		local museumEntry = CHAPTERS[self.chapterSelected + 1] -- 1989
		if museumEntry == nil or not museumEntry.isMuseum then -- 1990
			self.chapterMuseumConfirm = false -- 1991
		else -- 1991
			local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 1993
			local hiddenMsg = bothCleared and "这是隐藏关卡，是否直接进入体验？" or "这是双结局隐藏关卡，是否直接进入体验？" -- 1994
			local hiddenSub = bothCleared and "也可从正式序章旧井触发 · 章节试玩不写入正式档案" or "正式解锁需双结局后入序章旧井 · 章节试玩不写正式档案" -- 1997
			local dlgRes = self:drawConfirmDialog( -- 2000
				frame, -- 2001
				uiDraw, -- 2002
				uiInkDraw, -- 2003
				uiArt, -- 2004
				texts, -- 2005
				w, -- 2006
				h, -- 2007
				"进入隐藏关卡", -- 2008
				hiddenMsg, -- 2009
				"进入隐藏关", -- 2010
				"暂不进入", -- 2011
				self.chapterMuseumConfirmSel, -- 2012
				function(sel) -- 2013
					self.chapterMuseumConfirmSel = sel -- 2014
				end, -- 2013
				hiddenSub -- 2016
			) -- 2016
			if dlgRes == "confirm" then -- 2018
				self.chapterMuseumConfirm = false -- 2019
				self:emitSound("start") -- 2020
				self:resetInput() -- 2021
				return {type = "jump", roomIndex = museumEntry.roomIndex, route = museumEntry.route} -- 2022
			end -- 2022
			if dlgRes == "cancel" then -- 2028
				self.chapterMuseumConfirm = false -- 2029
				self:emitSound("back") -- 2030
				self:resetInput() -- 2031
			end -- 2031
			return {type = "none"} -- 2033
		end -- 2033
	end -- 2033
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 2037
	if frame.back or frame.rightClick then -- 2038
		self:emitSound("back") -- 2039
		return back -- 2040
	end -- 2040
	local layout = computeChapterLayout(w, h, frame.safe) -- 2043
	local stationBoxes = {} -- 2044
	local s = 0 -- 2045
	do -- 2045
		s = 0 -- 2046
		while s < #layout.stations do -- 2046
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 2047
			s = s + 1 -- 2046
		end -- 2046
	end -- 2046
	local prevSelected = self.chapterSelected -- 2050
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 2051
	local keys = frame.keys -- 2052
	if frame.click and hitStation >= 0 then -- 2053
		self.chapterSelected = hitStation -- 2054
	elseif keys.left or keys.right or keys.up or keys.down then -- 2055
		self.chapterSelected = self:navigateChapter(self.chapterSelected, keys) -- 2056
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 2057
		local step = frame.wheelY > 0.1 and -1 or 1 -- 2058
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 2059
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 2060
		self.chapterSelected = hitStation -- 2061
	end -- 2061
	if self.chapterSelected ~= prevSelected then -- 2063
		local ____opt_8 = CHAPTERS[self.chapterSelected + 1] -- 2064
		if ____opt_8 and ____opt_8.isEnding then -- 2064
			self.lastEndingSelected = self.chapterSelected -- 2065
		end -- 2065
		self:emitSound("hover") -- 2067
	end -- 2067
	uiDraw:drawRect( -- 2070
		Rect(0, 0, w, h), -- 2070
		Color(10, 12, 19, 206) -- 2070
	) -- 2070
	local marginX = layout.marginX -- 2072
	local topHeadY = h - 54 - frame.safe.top * 0.35 -- 2073
	texts:put( -- 2074
		"banner", -- 2074
		"选择章节", -- 2074
		marginX, -- 2074
		topHeadY, -- 2074
		toColor(PALETTE.textBright), -- 2074
		0, -- 2074
		0.5, -- 2074
		"Left", -- 2074
		4.5, -- 2074
		0.96, -- 2074
		0.1 -- 2074
	) -- 2074
	local badgeW = 114 -- 2077
	local badgeH = 24 -- 2078
	local badgeGap = 10 -- 2079
	local badgeY = topHeadY - 14 -- 2080
	local lampBadgeX = w - marginX - badgeW -- 2081
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 2082
	local function drawEndingBadge(bx, label, cleared, col) -- 2083
		uiInkDraw:drawRect( -- 2084
			Rect(bx, badgeY, badgeW, badgeH), -- 2085
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 2086
			cleared and 1.1 or 0.7, -- 2087
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 2088
		) -- 2088
		local dotX = bx + 14 -- 2090
		local dotY = badgeY + badgeH * 0.5 -- 2091
		if cleared then -- 2092
			drawDiamond( -- 2093
				uiInkDraw, -- 2093
				dotX, -- 2093
				dotY, -- 2093
				4.5, -- 2093
				toColor(col, 240) -- 2093
			) -- 2093
		else -- 2093
			drawDiamond( -- 2095
				uiInkDraw, -- 2095
				dotX, -- 2095
				dotY, -- 2095
				4.2, -- 2095
				Color(0, 0, 0, 0), -- 2095
				1, -- 2095
				toColor(PALETTE.silkDim, 140) -- 2095
			) -- 2095
		end -- 2095
		texts:put( -- 2097
			"xs", -- 2098
			label, -- 2099
			bx + 26, -- 2100
			dotY, -- 2101
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 2102
			0, -- 2103
			0.5, -- 2104
			"Left", -- 2105
			1, -- 2106
			cleared and 0.96 or 0.72, -- 2107
			0.08 -- 2108
		) -- 2108
	end -- 2083
	drawEndingBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan) -- 2111
	drawEndingBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber) -- 2112
	drawHairline( -- 2114
		uiInkDraw, -- 2114
		uiArt, -- 2114
		"chap_top_line", -- 2114
		w * 0.5, -- 2114
		topHeadY - 30, -- 2114
		w - marginX * 2, -- 2114
		PALETTE.silkDim, -- 2114
		0.58, -- 2114
		true, -- 2114
		2 -- 2114
	) -- 2114
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 2116
	local activeRoom = activeEntry.room -- 2117
	local theme = themeOf(activeRoom.key) -- 2118
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 2119
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 2120
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 2121
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 2122
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2123
	local museumHidden = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 2124
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素" -- 2125
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 2126
	local winX = layout.winX -- 2136
	local winY = layout.winY -- 2137
	local winW = layout.winW -- 2138
	local winH = layout.winH -- 2139
	local winBox = Rect(winX, winY, winW, winH) -- 2140
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 2141
	uiArt:tryPlace( -- 2143
		"ink_frame_mask", -- 2143
		"chap_win_shadow", -- 2143
		winX + winW * 0.5, -- 2143
		winY + winH * 0.5, -- 2143
		winW + 38, -- 2143
		winH + 30, -- 2143
		{ -- 2143
			color = toColor(PALETTE.inkVoid), -- 2144
			opacity = 0.88, -- 2144
			layer = -2 -- 2144
		} -- 2144
	) -- 2144
	local bgSlot = museumHidden and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key)) -- 2146
	local ____opt_10 = ASSET_SLOTS[bgSlot] -- 2149
	local slotAnchorY = ____opt_10 and ____opt_10.anchorY or 0 -- 2149
	local artH = winH - 8 -- 2150
	uiArt:tryPlace( -- 2151
		bgSlot, -- 2151
		"chap_win_art", -- 2151
		winX + winW * 0.5, -- 2151
		winY + 4 + artH * slotAnchorY, -- 2151
		winW - 8, -- 2151
		artH, -- 2151
		{opacity = museumHidden and 0.62 or 0.94, layer = -1} -- 2151
	) -- 2151
	fillVGradRect( -- 2154
		uiInkDraw, -- 2154
		winX, -- 2154
		winY, -- 2154
		winW, -- 2154
		56, -- 2154
		Color(10, 12, 19, 210), -- 2154
		Color(10, 12, 19, 0) -- 2154
	) -- 2154
	fillVGradRect( -- 2155
		uiInkDraw, -- 2155
		winX, -- 2155
		winY + winH - 42, -- 2155
		winW, -- 2155
		42, -- 2155
		Color(10, 12, 19, 0), -- 2155
		Color(10, 12, 19, 155) -- 2155
	) -- 2155
	fillHGradRect( -- 2156
		uiInkDraw, -- 2156
		winX, -- 2156
		winY, -- 2156
		30, -- 2156
		winH, -- 2156
		Color(10, 12, 19, 130), -- 2156
		Color(10, 12, 19, 0) -- 2156
	) -- 2156
	fillHGradRect( -- 2157
		uiInkDraw, -- 2157
		winX + winW - 30, -- 2157
		winY, -- 2157
		30, -- 2157
		winH, -- 2157
		Color(10, 12, 19, 0), -- 2157
		Color(10, 12, 19, 130) -- 2157
	) -- 2157
	drawFiligreeCorners( -- 2158
		uiInkDraw, -- 2158
		uiArt, -- 2158
		"chap_win_frame", -- 2158
		winX, -- 2158
		winY, -- 2158
		winW, -- 2158
		winH, -- 2158
		winHover and PALETTE.textBright or trackAccent, -- 2158
		winHover and 0.92 or 0.72, -- 2158
		30, -- 2158
		true, -- 2158
		3 -- 2158
	) -- 2158
	texts:put( -- 2160
		"xs", -- 2161
		(((theme.actCode .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 2162
		winX + 18, -- 2163
		winY + 20, -- 2164
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid), -- 2165
		0, -- 2166
		0.5, -- 2167
		"Left", -- 2168
		1.4, -- 2169
		0.94, -- 2170
		0.08 -- 2171
	) -- 2171
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 2175
	local isCleared = self:isEntryCleared(activeEntry) -- 2176
	local winStatusLabel = "" -- 2177
	local winStatusCol = PALETTE.silkLine -- 2178
	if isCurrentSess then -- 2179
		winStatusLabel = "当前存档" -- 2180
		winStatusCol = PALETTE.cyanCore -- 2181
	elseif museumHidden then -- 2182
		winStatusLabel = bothCleared and "旧井可启" or "隐藏关卡" -- 2183
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.amberDim -- 2184
	elseif isCleared then -- 2185
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 2186
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 2187
	end -- 2187
	if winStatusLabel ~= "" then -- 2189
		local stW = math.max( -- 2190
			76, -- 2190
			visualTextWidth(winStatusLabel, 15) + 22 -- 2190
		) -- 2190
		local stX = winX + winW - stW - 14 -- 2191
		local stY = winY + winH - 34 -- 2192
		uiInkDraw:drawRect( -- 2193
			Rect(stX, stY, stW, 22), -- 2193
			Color(12, 16, 24, 210), -- 2193
			0.9, -- 2193
			toColor(winStatusCol, 200) -- 2193
		) -- 2193
		texts:put( -- 2194
			"xs", -- 2194
			winStatusLabel, -- 2194
			stX + stW * 0.5, -- 2194
			stY + 11, -- 2194
			toColor(winStatusCol), -- 2194
			0.5, -- 2194
			0.5, -- 2194
			"Center", -- 2194
			1, -- 2194
			0.96, -- 2194
			0.06 -- 2194
		) -- 2194
	end -- 2194
	local infoX = winX + winW + 36 -- 2197
	local infoW = math.max(260, w - marginX - infoX) -- 2198
	local infoCenterY = winY + winH * 0.5 -- 2199
	drawMistCurve( -- 2200
		uiArt, -- 2200
		"chap_info_mist", -- 2200
		infoX + infoW * 0.5, -- 2200
		infoCenterY + 34, -- 2200
		math.min(440, infoW + 20), -- 2200
		82, -- 2200
		trackAccent, -- 2200
		0.22, -- 2200
		-1 -- 2200
	) -- 2200
	local volTagY = winY + winH - 16 -- 2202
	texts:put( -- 2203
		"xs", -- 2203
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 2203
		infoX, -- 2203
		volTagY, -- 2203
		toColor(trackAccent), -- 2203
		0, -- 2203
		0.5, -- 2203
		"Left", -- 2203
		2, -- 2203
		0.95, -- 2203
		0.08 -- 2203
	) -- 2203
	local sep = " · " -- 2206
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 2207
	local titleY = winY + winH - 60 -- 2208
	if sIdx > 0 then -- 2209
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 2210
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 2211
		local xlLW = visualTextWidth(leftPart, 44) -- 2212
		local xlRW = visualTextWidth(rightPart, 44) -- 2213
		local useXl = xlLW + xlRW + 40 <= infoW -- 2214
		local titleBucket = useXl and "xl" or "lg" -- 2215
		local lw = useXl and xlLW or visualTextWidth(leftPart, 28) -- 2216
		local dotGap = useXl and 18 or 13 -- 2217
		texts:put( -- 2218
			titleBucket, -- 2218
			leftPart, -- 2218
			infoX, -- 2218
			titleY, -- 2218
			toColor(PALETTE.textBright), -- 2218
			0, -- 2218
			0.5, -- 2218
			"Left", -- 2218
			useXl and 1.8 or 1.4, -- 2218
			1, -- 2218
			0.1 -- 2218
		) -- 2218
		drawBlossomDot( -- 2219
			uiInkDraw, -- 2219
			uiArt, -- 2219
			"chap_title_dot", -- 2219
			infoX + lw + dotGap, -- 2219
			titleY - 1, -- 2219
			useXl and 11 or 8, -- 2219
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 2219
			0.92, -- 2219
			4 -- 2219
		) -- 2219
		texts:put( -- 2220
			titleBucket, -- 2220
			rightPart, -- 2220
			infoX + lw + dotGap * 2, -- 2220
			titleY, -- 2220
			toColor(PALETTE.textBright), -- 2220
			0, -- 2220
			0.5, -- 2220
			"Left", -- 2220
			useXl and 1.8 or 1.4, -- 2220
			1, -- 2220
			0.1 -- 2220
		) -- 2220
	else -- 2220
		local useXl = visualTextWidth(activeTitleZh, 44) <= infoW -- 2222
		texts:put( -- 2223
			useXl and "xl" or "lg", -- 2223
			activeTitleZh, -- 2223
			infoX, -- 2223
			titleY, -- 2223
			toColor(PALETTE.textBright), -- 2223
			0, -- 2223
			0.5, -- 2223
			"Left", -- 2223
			1.8, -- 2223
			1, -- 2223
			0.1 -- 2223
		) -- 2223
	end -- 2223
	local divY = titleY - 30 -- 2226
	drawHairline( -- 2227
		uiInkDraw, -- 2227
		uiArt, -- 2227
		"chap_info_line", -- 2227
		infoX + math.min(210, infoW * 0.5), -- 2227
		divY, -- 2227
		math.min(420, infoW), -- 2227
		PALETTE.silkDim, -- 2227
		0.56, -- 2227
		false, -- 2227
		2 -- 2227
	) -- 2227
	local whisperY = divY - 24 -- 2229
	local displayWhisper = museumHidden and (bothCleared and "双结局已成，序章旧井微光已现，亦可由此入关。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 2230
	texts:put( -- 2233
		"sm", -- 2233
		displayWhisper, -- 2233
		infoX, -- 2233
		whisperY, -- 2233
		toColor(PALETTE.textMid), -- 2233
		0, -- 2233
		0.5, -- 2233
		"Left", -- 2233
		0.6, -- 2233
		0.95, -- 2233
		0.08 -- 2233
	) -- 2233
	local ruleY = whisperY - 28 -- 2235
	local ruleText = activeEntry.ruleHint or "" -- 2236
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 2237
	if activeEntry.isMuseum then -- 2244
		if self.archiveMuseumSeen then -- 2245
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 2246
			ruleCol = PALETTE.emerald -- 2247
		elseif bothCleared then -- 2248
			ruleText = "隐藏关卡：可回正式序章旧井开启，亦可由此直接试玩。" -- 2249
			ruleCol = PALETTE.amber -- 2250
		else -- 2250
			ruleText = "隐藏关卡：正式解锁需双结局入旧井，亦可由此提前试玩。" -- 2252
			ruleCol = PALETTE.amberDim -- 2253
		end -- 2253
	end -- 2253
	if ruleText ~= "" then -- 2256
		texts:put( -- 2257
			"xs", -- 2257
			ruleText, -- 2257
			infoX, -- 2257
			ruleY, -- 2257
			toColor(ruleCol), -- 2257
			0, -- 2257
			0.5, -- 2257
			"Left", -- 2257
			0.4, -- 2257
			0.94, -- 2257
			0.08 -- 2257
		) -- 2257
	end -- 2257
	local presetClicked = false -- 2261
	local isGateHub = activeRoom.key == "gate" -- 2262
	local goY = winY + 8 -- 2263
	local goH = 40 -- 2264
	if isGateHub then -- 2265
		local presetY = goY + goH + 14 -- 2266
		local presetH = 28 -- 2267
		local lblW = 70 -- 2268
		local pillGap = 10 -- 2269
		local keyHintW = frame.mode == "touch" and 0 or 72 -- 2270
		local pillW = math.min( -- 2271
			186, -- 2271
			math.max( -- 2271
				132, -- 2271
				math.floor((infoW - lblW - pillGap * 2 - keyHintW) / 2) -- 2271
			) -- 2271
		) -- 2271
		local pill0X = infoX + lblW + 6 -- 2272
		local pill1X = pill0X + pillW + pillGap -- 2273
		local pillBoxes = { -- 2274
			Rect(pill0X, presetY, pillW, presetH), -- 2274
			Rect(pill1X, presetY, pillW, presetH) -- 2274
		} -- 2274
		if frame.prevTab or frame.nextTab then -- 2276
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 2277
			self:emitSound("toggle") -- 2278
		end -- 2278
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 2280
		if hitPreset >= 0 then -- 2281
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 2282
			if self.gatePreviewPreset ~= nextPreset then -- 2283
				self.gatePreviewPreset = nextPreset -- 2284
				self:emitSound("toggle") -- 2285
			end -- 2285
			presetClicked = true -- 2287
		end -- 2287
		texts:put( -- 2290
			"xs", -- 2290
			"起手血量", -- 2290
			infoX, -- 2290
			presetY + presetH * 0.5, -- 2290
			toColor(PALETTE.textMid), -- 2290
			0, -- 2290
			0.5, -- 2290
			"Left", -- 2290
			0.8, -- 2290
			0.9, -- 2290
			0.08 -- 2290
		) -- 2290
		local function drawPresetPill(box, label, selected, col) -- 2292
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 2293
			uiInkDraw:drawRect( -- 2294
				box, -- 2295
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 2296
				selected and 1.3 or 0.8, -- 2297
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 2298
			) -- 2298
			texts:put( -- 2300
				"xs", -- 2301
				label, -- 2302
				box.x + box.width * 0.5, -- 2303
				box.y + box.height * 0.5, -- 2304
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 2305
				0.5, -- 2306
				0.5, -- 2307
				"Center", -- 2308
				0.6, -- 2309
				selected and 1 or 0.8, -- 2310
				0.08 -- 2311
			) -- 2311
		end -- 2292
		drawPresetPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan) -- 2314
		drawPresetPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber) -- 2315
		if frame.mode ~= "touch" and pill1X + pillW + 64 <= infoX + infoW then -- 2316
			local toggleHint = frame.mode == "gamepad" and "LB/RB" or "Q/E 切换" -- 2317
			texts:put( -- 2318
				"xs", -- 2318
				toggleHint, -- 2318
				pill1X + pillW + 10, -- 2318
				presetY + presetH * 0.5, -- 2318
				toColor(PALETTE.textDim), -- 2318
				0, -- 2318
				0.5, -- 2318
				"Left", -- 2318
				0.6, -- 2318
				0.72, -- 2318
				0.06 -- 2318
			) -- 2318
		end -- 2318
	end -- 2318
	local goX = infoX -- 2322
	local goW = museumHidden and 228 or 206 -- 2323
	local goBox = Rect(goX, goY, goW, goH) -- 2324
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 2325
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2326
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 2327
	local goLabel = museumHidden and "进入隐藏关" or (activeEntry.isMuseum and "重温西厅" or "入此卷章") -- 2328
	local goRibbonW = museumHidden and 260 or 238 -- 2329
	local goRibbonX = goX + (museumHidden and 112 or 100) -- 2330
	local goLineW = museumHidden and 206 or 184 -- 2331
	local goLineX = goX + (museumHidden and 102 or 90) -- 2332
	local goTagX = goX + (museumHidden and 168 or 152) -- 2333
	local goDotCol = museumHidden and PALETTE.amber or PALETTE.rouge -- 2334
	local goRibCol = museumHidden and (goHover and PALETTE.amber or PALETTE.amberDim) or (goHover and PALETTE.rouge or PALETTE.rougeSoft) -- 2335
	drawSilkRibbon( -- 2338
		uiDraw, -- 2338
		uiArt, -- 2338
		"chap_go_rib", -- 2338
		goRibbonX, -- 2338
		goY + goH * 0.5, -- 2338
		goRibbonW, -- 2338
		38, -- 2338
		goRibCol, -- 2338
		(goHover and 0.68 or 0.46) * breathe, -- 2338
		0 -- 2338
	) -- 2338
	drawHairline( -- 2339
		uiInkDraw, -- 2339
		uiArt, -- 2339
		"chap_go_line", -- 2339
		goLineX, -- 2339
		goY + 3, -- 2339
		goLineW, -- 2339
		PALETTE.silkLine, -- 2339
		goHover and 0.68 or 0.4, -- 2339
		false, -- 2339
		2 -- 2339
	) -- 2339
	drawBlossomDot( -- 2340
		uiInkDraw, -- 2340
		uiArt, -- 2340
		"chap_go_dot", -- 2340
		goX + 14, -- 2340
		goY + goH * 0.5, -- 2340
		14, -- 2340
		goDotCol, -- 2340
		0.96, -- 2340
		4 -- 2340
	) -- 2340
	texts:put( -- 2341
		"md", -- 2341
		goLabel, -- 2341
		goX + 34, -- 2341
		goY + goH * 0.5, -- 2341
		toColor(PALETTE.textBright), -- 2341
		0, -- 2341
		0.5, -- 2341
		"Left", -- 2341
		3.4, -- 2341
		1, -- 2341
		0.1 -- 2341
	) -- 2341
	texts:put( -- 2342
		"xs", -- 2342
		chapConfirmTag, -- 2342
		goTagX, -- 2342
		goY + goH * 0.5, -- 2342
		toColor(PALETTE.textDim), -- 2342
		0, -- 2342
		0.5, -- 2342
		"Left", -- 2342
		1, -- 2342
		0.82, -- 2342
		0.08 -- 2342
	) -- 2342
	local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 2343
	if goX + goW + 170 <= infoX + infoW then -- 2346
		texts:put( -- 2347
			"xs", -- 2347
			previewHint, -- 2347
			goX + goW + 18, -- 2347
			goY + goH * 0.5, -- 2347
			toColor(PALETTE.textDim), -- 2347
			0, -- 2347
			0.5, -- 2347
			"Left", -- 2347
			0.6, -- 2347
			0.78, -- 2347
			0.08 -- 2347
		) -- 2347
	end -- 2347
	local veilCenterY = layout.veilY + layout.veilH * 0.5 -- 2351
	drawSilkVeil( -- 2352
		uiDraw, -- 2352
		uiArt, -- 2352
		"chap_track_veil", -- 2352
		w * 0.5, -- 2352
		veilCenterY, -- 2352
		w - marginX * 1.1, -- 2352
		layout.veilH, -- 2352
		PALETTE.inkWash, -- 2352
		0.78, -- 2352
		-2 -- 2352
	) -- 2352
	drawHairline( -- 2353
		uiInkDraw, -- 2353
		uiArt, -- 2353
		"chap_map_top", -- 2353
		w * 0.5, -- 2353
		layout.veilY + layout.veilH - 1, -- 2353
		w - marginX * 1.4, -- 2353
		PALETTE.silkDim, -- 2353
		0.28, -- 2353
		false, -- 2353
		1 -- 2353
	) -- 2353
	drawHairline( -- 2354
		uiInkDraw, -- 2354
		uiArt, -- 2354
		"chap_map_bot", -- 2354
		w * 0.5, -- 2354
		layout.veilY + 1, -- 2354
		w - marginX * 1.4, -- 2354
		PALETTE.silkDim, -- 2354
		0.28, -- 2354
		false, -- 2354
		1 -- 2354
	) -- 2354
	local row0Y = layout.rowY[1] -- 2356
	local row1Y = layout.rowY[2] -- 2357
	local row2Y = layout.rowY[3] -- 2358
	local spineX = layout.spineX -- 2359
	local trackX0 = layout.trackX0 -- 2360
	local trackX1 = layout.trackX1 -- 2361
	local conduitY = layout.conduitY -- 2362
	local soldierHighlight = activeEntry.track == "soldier" or isGateHub and self.gatePreviewPreset == "full" -- 2364
	local childHighlight = activeEntry.track == "child" or isGateHub and self.gatePreviewPreset == "injured" -- 2365
	local commonAlpha = activeEntry.track == "common" and 195 or 135 -- 2366
	local soldierAlpha = soldierHighlight and 225 or 125 -- 2367
	local childAlpha = childHighlight and 225 or 125 -- 2368
	local forkAlpha = isGateHub and 225 or 165 -- 2369
	local function drawTrackHeader(y, title, sub, col, bright) -- 2372
		uiInkDraw:drawRect( -- 2373
			Rect(layout.headerX, y - 16, 3, 32), -- 2374
			toColor(col, bright and 235 or 135) -- 2375
		) -- 2375
		texts:put( -- 2377
			"sm", -- 2377
			title, -- 2377
			layout.headerX + 12, -- 2377
			y + 7, -- 2377
			toColor(bright and PALETTE.textBright or col), -- 2377
			0, -- 2377
			0.5, -- 2377
			"Left", -- 2377
			1.4, -- 2377
			bright and 0.98 or 0.84, -- 2377
			0.08 -- 2377
		) -- 2377
		texts:put( -- 2378
			"xs", -- 2378
			sub, -- 2378
			layout.headerX + 12, -- 2378
			y - 12, -- 2378
			toColor(bright and col or PALETTE.textDim), -- 2378
			0, -- 2378
			0.5, -- 2378
			"Left", -- 2378
			0.4, -- 2378
			bright and 0.94 or 0.78, -- 2378
			0.08 -- 2378
		) -- 2378
	end -- 2372
	drawTrackHeader( -- 2380
		row0Y, -- 2380
		"共通篇", -- 2380
		"2D 像素 · 血量继承", -- 2380
		PALETTE.silkLine, -- 2380
		activeEntry.track == "common" -- 2380
	) -- 2380
	drawTrackHeader( -- 2381
		row1Y, -- 2381
		"双人同行线", -- 2381
		"满血 ≥80% · 2D 像素", -- 2381
		PALETTE.cyan, -- 2381
		soldierHighlight -- 2381
	) -- 2381
	drawTrackHeader( -- 2382
		row2Y, -- 2382
		"小满独行线", -- 2382
		"受伤 <80% · 真 3D", -- 2382
		PALETTE.amber, -- 2382
		childHighlight -- 2382
	) -- 2382
	uiInkDraw:drawSegment( -- 2385
		Vec2(trackX0, row0Y), -- 2385
		Vec2(trackX1, row0Y), -- 2385
		1.15, -- 2385
		toColor(PALETTE.silkLine, commonAlpha) -- 2385
	) -- 2385
	local forkCol = toColor(PALETTE.rouge, forkAlpha) -- 2388
	uiInkDraw:drawSegment( -- 2389
		Vec2(trackX1, row0Y - 12), -- 2389
		Vec2(trackX1, conduitY), -- 2389
		1.15, -- 2389
		forkCol -- 2389
	) -- 2389
	drawChevron( -- 2390
		uiInkDraw, -- 2390
		trackX1, -- 2390
		(row0Y - 12 + conduitY) * 0.5, -- 2390
		7, -- 2390
		0, -- 2390
		-1, -- 2390
		1, -- 2390
		forkCol -- 2390
	) -- 2390
	local midConduitX = (spineX + trackX1) * 0.5 -- 2391
	local conduitGapHalf = 88 -- 2392
	if midConduitX - conduitGapHalf > spineX + 12 then -- 2393
		uiInkDraw:drawSegment( -- 2394
			Vec2(trackX1, conduitY), -- 2394
			Vec2(midConduitX + conduitGapHalf, conduitY), -- 2394
			1.1, -- 2394
			forkCol -- 2394
		) -- 2394
		uiInkDraw:drawSegment( -- 2395
			Vec2(midConduitX - conduitGapHalf, conduitY), -- 2395
			Vec2(spineX, conduitY), -- 2395
			1.1, -- 2395
			forkCol -- 2395
		) -- 2395
		drawChevron( -- 2396
			uiInkDraw, -- 2396
			(trackX1 + midConduitX + conduitGapHalf) * 0.5, -- 2396
			conduitY, -- 2396
			7, -- 2396
			-1, -- 2396
			0, -- 2396
			1, -- 2396
			forkCol -- 2396
		) -- 2396
		drawChevron( -- 2397
			uiInkDraw, -- 2397
			(spineX + midConduitX - conduitGapHalf) * 0.5, -- 2397
			conduitY, -- 2397
			7, -- 2397
			-1, -- 2397
			0, -- 2397
			1, -- 2397
			forkCol -- 2397
		) -- 2397
	else -- 2397
		uiInkDraw:drawSegment( -- 2399
			Vec2(trackX1, conduitY), -- 2399
			Vec2(spineX, conduitY), -- 2399
			1.1, -- 2399
			forkCol -- 2399
		) -- 2399
	end -- 2399
	texts:put( -- 2401
		"xs", -- 2401
		"城门 80% 血量分线", -- 2401
		midConduitX, -- 2401
		conduitY, -- 2401
		toColor(isGateHub and PALETTE.crimsonCore or PALETTE.rouge), -- 2401
		0.5, -- 2401
		0.5, -- 2401
		"Center", -- 2401
		1, -- 2401
		isGateHub and 0.98 or 0.86, -- 2401
		0.08 -- 2401
	) -- 2401
	drawDiamond( -- 2402
		uiInkDraw, -- 2402
		spineX, -- 2402
		conduitY, -- 2402
		4.2, -- 2402
		toColor(PALETTE.rouge, forkAlpha) -- 2402
	) -- 2402
	local soldierLineCol = toColor(PALETTE.cyan, soldierAlpha) -- 2405
	uiInkDraw:drawSegment( -- 2406
		Vec2(spineX, conduitY - 4), -- 2406
		Vec2(spineX, row1Y), -- 2406
		1.15, -- 2406
		soldierLineCol -- 2406
	) -- 2406
	uiInkDraw:drawSegment( -- 2407
		Vec2(spineX, row1Y), -- 2407
		Vec2(trackX1, row1Y), -- 2407
		1.15, -- 2407
		soldierLineCol -- 2407
	) -- 2407
	drawChevron( -- 2408
		uiInkDraw, -- 2408
		spineX + 18, -- 2408
		row1Y, -- 2408
		7, -- 2408
		1, -- 2408
		0, -- 2408
		1, -- 2408
		soldierLineCol -- 2408
	) -- 2408
	local childLineCol = toColor(PALETTE.amber, childAlpha) -- 2411
	uiInkDraw:drawSegment( -- 2412
		Vec2(spineX, row1Y - 2), -- 2412
		Vec2(spineX, row2Y), -- 2412
		1.15, -- 2412
		childLineCol -- 2412
	) -- 2412
	uiInkDraw:drawSegment( -- 2413
		Vec2(spineX, row2Y), -- 2413
		Vec2(trackX1, row2Y), -- 2413
		1.15, -- 2413
		childLineCol -- 2413
	) -- 2413
	drawChevron( -- 2414
		uiInkDraw, -- 2414
		spineX + 18, -- 2414
		row2Y, -- 2414
		7, -- 2414
		1, -- 2414
		0, -- 2414
		1, -- 2414
		childLineCol -- 2414
	) -- 2414
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 195 or (bothCleared and 165 or 105)) -- 2417
	drawDashedSegment( -- 2421
		uiInkDraw, -- 2421
		trackX1 + 12, -- 2421
		row1Y, -- 2421
		layout.joinX, -- 2421
		row1Y, -- 2421
		0.95, -- 2421
		museumLineCol, -- 2421
		5, -- 2421
		4 -- 2421
	) -- 2421
	drawDashedSegment( -- 2422
		uiInkDraw, -- 2422
		trackX1 + 12, -- 2422
		row2Y, -- 2422
		layout.joinX, -- 2422
		row2Y, -- 2422
		0.95, -- 2422
		museumLineCol, -- 2422
		5, -- 2422
		4 -- 2422
	) -- 2422
	drawDashedSegment( -- 2423
		uiInkDraw, -- 2423
		layout.joinX, -- 2423
		row1Y, -- 2423
		layout.joinX, -- 2423
		row2Y, -- 2423
		0.95, -- 2423
		museumLineCol, -- 2423
		5, -- 2423
		4 -- 2423
	) -- 2423
	drawDashedSegment( -- 2424
		uiInkDraw, -- 2424
		layout.joinX, -- 2424
		layout.museumY, -- 2424
		layout.museumX - 13, -- 2424
		layout.museumY, -- 2424
		0.95, -- 2424
		museumLineCol, -- 2424
		5, -- 2424
		4 -- 2424
	) -- 2424
	drawChevron( -- 2425
		uiInkDraw, -- 2425
		layout.museumX - 18, -- 2425
		layout.museumY, -- 2425
		6.5, -- 2425
		1, -- 2425
		0, -- 2425
		0.95, -- 2425
		museumLineCol -- 2425
	) -- 2425
	local i = 0 -- 2428
	do -- 2428
		i = 0 -- 2429
		while i < #CHAPTERS do -- 2429
			local st = layout.stations[i + 1] -- 2430
			local sx = st.x -- 2431
			local sy = st.y -- 2432
			local entry = CHAPTERS[i + 1] -- 2433
			local rt = themeOf(entry.room.key) -- 2434
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 2435
			local active = self.chapterSelected == i -- 2436
			local cleared = self:isEntryCleared(entry) -- 2437
			local isSess = self:isSessionChapter(entry) -- 2438
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 2439
			if isSess and not active then -- 2449
				uiArt:tryPlace( -- 2450
					"ink_enso_fine", -- 2450
					"chap_st_sess_" .. tostring(i), -- 2450
					sx, -- 2450
					sy, -- 2450
					24, -- 2450
					24, -- 2450
					{ -- 2450
						color = toColor(PALETTE.cyanCore), -- 2451
						opacity = 0.52 + 0.2 * math.sin(self.time * 3), -- 2451
						layer = 2 -- 2451
					} -- 2451
				) -- 2451
			end -- 2451
			if active then -- 2455
				fillRadialGlow( -- 2456
					uiGlow, -- 2456
					sx, -- 2456
					sy, -- 2456
					25, -- 2456
					25, -- 2456
					toColor(PALETTE.rouge, 38 * breathe), -- 2456
					Color(182, 58, 56, 0), -- 2456
					12 -- 2456
				) -- 2456
				uiArt:tryPlace( -- 2457
					"ink_enso_fine", -- 2457
					"chap_st_ring_" .. tostring(i), -- 2457
					sx, -- 2457
					sy, -- 2457
					31, -- 2457
					31, -- 2457
					{ -- 2457
						color = toColor(PALETTE.silkLine), -- 2458
						opacity = 0.82, -- 2458
						angle = self.time * 18, -- 2458
						layer = 3 -- 2458
					} -- 2458
				) -- 2458
				if entry.isHub or entry.isMuseum then -- 2460
					drawDiamond( -- 2461
						uiInkDraw, -- 2461
						sx, -- 2461
						sy, -- 2461
						8.5, -- 2461
						toColor(PALETTE.rouge, 245), -- 2461
						1.3, -- 2461
						toColor(PALETTE.textBright, 220) -- 2461
					) -- 2461
				else -- 2461
					drawBlossomDot( -- 2463
						uiInkDraw, -- 2463
						uiArt, -- 2463
						"chap_st_dot_" .. tostring(i), -- 2463
						sx, -- 2463
						sy, -- 2463
						16, -- 2463
						PALETTE.rouge, -- 2463
						0.98, -- 2463
						4 -- 2463
					) -- 2463
				end -- 2463
			elseif entry.isHub then -- 2465
				fillRadialGlow( -- 2466
					uiGlow, -- 2466
					sx, -- 2466
					sy, -- 2466
					18, -- 2466
					18, -- 2466
					toColor(PALETTE.rouge, 24 * breathe), -- 2466
					Color(182, 58, 56, 0), -- 2466
					10 -- 2466
				) -- 2466
				drawDiamond( -- 2467
					uiInkDraw, -- 2467
					sx, -- 2467
					sy, -- 2467
					8.2, -- 2467
					Color(26, 14, 18, 240), -- 2467
					1.4, -- 2467
					toColor(PALETTE.rouge, 235) -- 2467
				) -- 2467
				drawDiamond( -- 2468
					uiInkDraw, -- 2468
					sx, -- 2468
					sy, -- 2468
					3.6, -- 2468
					toColor(PALETTE.crimsonCore, 235) -- 2468
				) -- 2468
			elseif entry.isMuseum then -- 2469
				local hiddenNode = not self.archiveMuseumSeen -- 2470
				drawDiamond( -- 2471
					uiInkDraw, -- 2472
					sx, -- 2473
					sy, -- 2474
					8, -- 2475
					hiddenNode and Color(14, 18, 26, 225) or toColor(PALETTE.emerald, 195), -- 2476
					1.3, -- 2477
					toColor(baseCol, hiddenNode and (bothCleared and 225 or 175) or 235) -- 2478
				) -- 2478
				drawDiamond( -- 2480
					uiInkDraw, -- 2481
					sx, -- 2482
					sy, -- 2483
					3.2, -- 2484
					toColor(hiddenNode and (bothCleared and PALETTE.amberCore or PALETTE.amberDim) or PALETTE.textBright, hiddenNode and (bothCleared and 225 or 185) or 225) -- 2485
				) -- 2485
			elseif entry.isEnding then -- 2487
				if cleared then -- 2488
					fillRadialGlow( -- 2489
						uiGlow, -- 2489
						sx, -- 2489
						sy, -- 2489
						18, -- 2489
						18, -- 2489
						toColor(baseCol, 28 * breathe), -- 2489
						Color(baseCol.r, baseCol.g, baseCol.b, 0), -- 2489
						10 -- 2489
					) -- 2489
				end -- 2489
				uiArt:tryPlace( -- 2491
					"ink_enso_fine", -- 2491
					"chap_st_ring_" .. tostring(i), -- 2491
					sx, -- 2491
					sy, -- 2491
					21, -- 2491
					21, -- 2491
					{ -- 2491
						color = toColor(baseCol), -- 2492
						opacity = cleared and 0.94 or 0.72, -- 2492
						layer = 3 -- 2492
					} -- 2492
				) -- 2492
				drawDiamond( -- 2494
					uiInkDraw, -- 2495
					sx, -- 2496
					sy, -- 2497
					5.4, -- 2498
					cleared and toColor(baseCol, 240) or Color(16, 20, 30, 230), -- 2499
					1.1, -- 2500
					toColor(baseCol, 225) -- 2501
				) -- 2501
			else -- 2501
				uiArt:tryPlace( -- 2504
					"ink_enso_fine", -- 2504
					"chap_st_ring_" .. tostring(i), -- 2504
					sx, -- 2504
					sy, -- 2504
					17, -- 2504
					17, -- 2504
					{ -- 2504
						color = toColor(baseCol), -- 2505
						opacity = 0.82, -- 2505
						layer = 3 -- 2505
					} -- 2505
				) -- 2505
				drawBlossomDot( -- 2507
					uiInkDraw, -- 2507
					uiArt, -- 2507
					"chap_st_dot_" .. tostring(i), -- 2507
					sx, -- 2507
					sy, -- 2507
					7.5, -- 2507
					baseCol, -- 2507
					0.88, -- 2507
					4 -- 2507
				) -- 2507
			end -- 2507
			local labelY = entry.track == "common" and sy + 24 or sy - 23 -- 2511
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 2512
			texts:put( -- 2517
				"xs", -- 2517
				entryShortName, -- 2517
				sx, -- 2517
				labelY, -- 2517
				toColor(labelCol), -- 2517
				0.5, -- 2517
				0.5, -- 2517
				"Center", -- 2517
				0.8, -- 2517
				active and 1 or 0.88, -- 2517
				0.08 -- 2517
			) -- 2517
			if entry.isMuseum then -- 2518
				local subTag = self.archiveMuseumSeen and "可重温" or (bothCleared and "旧井可启" or "隐藏关卡") -- 2519
				texts:put( -- 2520
					"xs", -- 2520
					subTag, -- 2520
					sx, -- 2520
					sy + 22, -- 2520
					toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.amberDim)), -- 2520
					0.5, -- 2520
					0.5, -- 2520
					"Center", -- 2520
					0.4, -- 2520
					0.86, -- 2520
					0.06 -- 2520
				) -- 2520
			end -- 2520
			i = i + 1 -- 2429
		end -- 2429
	end -- 2429
	local backX = marginX -- 2524
	local backY = 34 + frame.safe.bottom * 0.45 -- 2525
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 2526
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 2527
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 2528
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 2529
	drawSilkKeycap( -- 2530
		uiInkDraw, -- 2530
		texts, -- 2530
		backX, -- 2530
		backY + 4, -- 2530
		48, -- 2530
		24, -- 2530
		chapBackTag, -- 2530
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 2530
		0.92, -- 2530
		backHover -- 2530
	) -- 2530
	texts:put( -- 2531
		"sm", -- 2531
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 2531
		backX + 60, -- 2531
		backY + 16, -- 2531
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 2531
		0, -- 2531
		0.5, -- 2531
		"Left", -- 2531
		1.8, -- 2531
		0.9, -- 2531
		0.08 -- 2531
	) -- 2531
	texts:put( -- 2532
		"xs", -- 2532
		chapFooter, -- 2532
		w - marginX, -- 2532
		backY + 16, -- 2532
		toColor(PALETTE.textDim), -- 2532
		1, -- 2532
		0.5, -- 2532
		"Right", -- 2532
		1, -- 2532
		0.76, -- 2532
		0.08 -- 2532
	) -- 2532
	if frame.click and backHover then -- 2534
		self:emitSound("back") -- 2535
		return back -- 2536
	end -- 2536
	local ____temp_12 -- 2539
	if frame.mode == "touch" then -- 2539
		____temp_12 = hitStation >= 0 and hitStation == prevSelected -- 2540
	else -- 2540
		____temp_12 = hitStation >= 0 -- 2541
	end -- 2541
	local stationConfirmed = ____temp_12 -- 2539
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 2542
		if museumHidden then -- 2543
			self.chapterMuseumConfirm = true -- 2544
			self.chapterMuseumConfirmSel = 1 -- 2545
			self:emitSound("confirm") -- 2546
			self:resetInput() -- 2547
			return {type = "none"} -- 2548
		end -- 2548
		self:emitSound("start") -- 2550
		return {type = "jump", roomIndex = activeEntry.roomIndex, route = activeEntry.route, gatePreset = isGateHub and self.gatePreviewPreset or nil} -- 2551
	end -- 2551
	return {type = "none"} -- 2558
end -- 1978
function MenuRenderer.prototype.drawControls(self, dt, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, backLabel, canLaunchStage, allowReloadCheatSheet) -- 2562
	if backLabel == nil then -- 2572
		backLabel = "返回标题" -- 2572
	end -- 2572
	if canLaunchStage == nil then -- 2573
		canLaunchStage = true -- 2573
	end -- 2573
	if allowReloadCheatSheet == nil then -- 2574
		allowReloadCheatSheet = false -- 2574
	end -- 2574
	self.tutorialBook.modeTab = self.controlsTab -- 2576
	self.tutorialBook.modeTabManual = self.controlsTabManual -- 2577
	local res = self.tutorialBook:updateAndDraw( -- 2578
		{ -- 2579
			dt = dt, -- 2580
			left = frame.keys.left, -- 2581
			right = frame.keys.right, -- 2582
			up = frame.keys.up, -- 2583
			down = frame.keys.down, -- 2584
			confirm = frame.keys.confirm, -- 2585
			back = frame.back, -- 2586
			prevTab = frame.prevTab, -- 2587
			nextTab = frame.nextTab, -- 2588
			click = frame.click, -- 2589
			rightClick = frame.rightClick, -- 2590
			inside = frame.inside, -- 2591
			pointer = frame.pointer, -- 2592
			wheelY = frame.wheelY, -- 2593
			swipeLeft = frame.swipeLeft, -- 2594
			swipeRight = frame.swipeRight, -- 2595
			mode = frame.mode, -- 2596
			layout = frame.layout, -- 2597
			safe = frame.safe, -- 2598
			allowReloadCheatSheet = allowReloadCheatSheet -- 2599
		}, -- 2599
		uiDraw, -- 2601
		uiInkDraw, -- 2602
		uiArt, -- 2603
		uiGlow, -- 2604
		texts, -- 2605
		w, -- 2606
		h, -- 2607
		canLaunchStage, -- 2608
		backLabel, -- 2609
		function(kind) return self:emitSound(kind) end -- 2610
	) -- 2610
	self.controlsTab = self.tutorialBook.modeTab -- 2612
	self.controlsTabManual = self.tutorialBook.modeTabManual -- 2613
	if res == "back" then -- 2614
		return {type = "backTitle"} -- 2615
	end -- 2615
	if res == "startTutorial" then -- 2617
		return {type = "startTutorial"} -- 2618
	end -- 2618
	return {type = "none"} -- 2620
end -- 2562
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2624
	if frame.back then -- 2635
		self:emitSound("back") -- 2636
		return true -- 2637
	end -- 2637
	local target = getActiveTarget() -- 2640
	local rows = target:settingsRows() -- 2641
	local s = input.settings -- 2642
	if self.settingsSelected >= #rows then -- 2643
		self.settingsSelected = 0 -- 2644
	end -- 2644
	uiDraw:drawRect( -- 2647
		Rect(0, 0, w, h), -- 2647
		Color(10, 12, 19, 206) -- 2647
	) -- 2647
	local marginX = math.max( -- 2649
		96, -- 2649
		56 + math.max(frame.safe.left, frame.safe.right) -- 2649
	) -- 2649
	local topHeadY = h - 52 - frame.safe.top * 0.35 -- 2650
	local topLineY = topHeadY - 28 -- 2651
	texts:put( -- 2652
		"banner", -- 2652
		target:settingsHeaderTitle(), -- 2652
		marginX, -- 2652
		topHeadY, -- 2652
		toColor(PALETTE.textBright), -- 2652
		0, -- 2652
		0.5, -- 2652
		"Left", -- 2652
		4, -- 2652
		0.96, -- 2652
		0.1 -- 2652
	) -- 2652
	local curSummary = target:settingsHeaderSummary(input.inputMode, s) -- 2653
	texts:put( -- 2654
		"xs", -- 2654
		curSummary, -- 2654
		marginX + 224, -- 2654
		topHeadY - 4, -- 2654
		toColor(PALETTE.amberCore), -- 2654
		0, -- 2654
		0.5, -- 2654
		"Left", -- 2654
		1.4, -- 2654
		0.88, -- 2654
		0.08 -- 2654
	) -- 2654
	drawHairline( -- 2655
		uiInkDraw, -- 2655
		uiArt, -- 2655
		"set_top_line", -- 2655
		w * 0.5, -- 2655
		topLineY, -- 2655
		w - marginX * 2, -- 2655
		PALETTE.silkDim, -- 2655
		0.6, -- 2655
		true, -- 2655
		2 -- 2655
	) -- 2655
	local panelW = math.min(760, w - marginX * 2) -- 2657
	local panelX = (w - panelW) * 0.5 -- 2658
	local touchRows = frame.mode == "touch" -- 2659
	local baseRowH = touchRows and 38 or 34 -- 2660
	local defaultStep = #rows <= 6 and 48 or (touchRows and 41 or 39) -- 2661
	local topListY = topLineY - 12 -- 2663
	local footerClearY = 42 + frame.safe.bottom * 0.45 + 22 -- 2664
	local availListH = math.max(140, topListY - footerClearY) -- 2665
	local rowStep = #rows > 0 and math.min( -- 2666
		defaultStep, -- 2667
		math.floor(availListH / #rows) -- 2667
	) or defaultStep -- 2668
	local rowH = math.min( -- 2669
		baseRowH, -- 2669
		math.max(25, rowStep - 4) -- 2669
	) -- 2669
	local firstY = topListY - rowH -- 2670
	local boxes = {} -- 2672
	local i = 0 -- 2673
	do -- 2673
		i = 0 -- 2674
		while i < #rows do -- 2674
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 2675
			i = i + 1 -- 2674
		end -- 2674
	end -- 2674
	local decMinX = panelX + panelW - (touchRows and 286 or 210) -- 2677
	local incMinX = panelX + panelW - (touchRows and 145 or 96) -- 2678
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 2679
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 2680
	local prevSetSel = self.settingsSelected -- 2681
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 2682
	if self.settingsSelected ~= prevSetSel then -- 2683
		self:emitSound("hover") -- 2684
	end -- 2684
	local function applyDelta(rowId, delta) -- 2687
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 2688
		if res == "back" then -- 2689
			self:emitSound("back") -- 2690
			return true -- 2691
		end -- 2691
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 2693
			self:onAudioSettingsChanged(input) -- 2694
		end -- 2694
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 2696
			self:onAssistSettingsChanged(input) -- 2697
		end -- 2697
		if res == "control" and self.onControlSettingsChanged ~= nil then -- 2699
			self:onControlSettingsChanged(input, rowId) -- 2700
		end -- 2700
		if res == "viewport" and self.onViewportSettingsChanged ~= nil then -- 2702
			self:onViewportSettingsChanged(input) -- 2703
		end -- 2703
		if res == "display" then -- 2705
			if self.onToggleFullscreen ~= nil then -- 2706
				self:onToggleFullscreen() -- 2707
			elseif canToggleFullscreen() then -- 2708
				do -- 2708
					pcall(function() -- 2708
						App.fullScreen = not App.fullScreen -- 2710
					end) -- 2710
				end -- 2710
			end -- 2710
		end -- 2710
		if res ~= "none" then -- 2716
			self:emitSound("toggle") -- 2717
		end -- 2717
		return false -- 2719
	end -- 2687
	do -- 2687
		i = 0 -- 2722
		while i < #rows do -- 2722
			local row = rows[i + 1] -- 2723
			local box = boxes[i + 1] -- 2724
			local cy = box.y + box.height * 0.5 -- 2725
			local active = self.settingsSelected == i -- 2726
			if active then -- 2728
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2729
				drawSilkRibbon( -- 2730
					uiDraw, -- 2730
					uiArt, -- 2730
					"set_rib_" .. tostring(i), -- 2730
					panelX + panelW * 0.5, -- 2730
					cy, -- 2730
					panelW + 24, -- 2730
					rowH, -- 2730
					PALETTE.rougeSoft, -- 2730
					0.48 * breathe, -- 2730
					0 -- 2730
				) -- 2730
				drawHairline( -- 2731
					uiInkDraw, -- 2731
					uiArt, -- 2731
					"set_line_" .. tostring(i), -- 2731
					panelX + panelW * 0.5, -- 2731
					box.y + 3, -- 2731
					panelW - 24, -- 2731
					PALETTE.silkLine, -- 2731
					0.42 * breathe, -- 2731
					false, -- 2731
					2 -- 2731
				) -- 2731
				drawBlossomDot( -- 2732
					uiInkDraw, -- 2732
					uiArt, -- 2732
					"set_dot_" .. tostring(i), -- 2732
					panelX + 18, -- 2732
					cy, -- 2732
					14, -- 2732
					PALETTE.rouge, -- 2732
					0.96, -- 2732
					4 -- 2732
				) -- 2732
				fillRadialGlow( -- 2733
					uiGlow, -- 2733
					panelX + 18, -- 2733
					cy, -- 2733
					20, -- 2733
					14, -- 2733
					toColor(PALETTE.rouge, 24 * breathe), -- 2733
					Color(182, 58, 56, 0), -- 2733
					10 -- 2733
				) -- 2733
			else -- 2733
				drawBlossomDot( -- 2735
					uiInkDraw, -- 2735
					uiArt, -- 2735
					"set_dot_" .. tostring(i), -- 2735
					panelX + 18, -- 2735
					cy, -- 2735
					7, -- 2735
					PALETTE.silkDim, -- 2735
					0.42, -- 2735
					3 -- 2735
				) -- 2735
			end -- 2735
			texts:put( -- 2738
				"sm", -- 2739
				row.title, -- 2740
				panelX + 42, -- 2741
				cy, -- 2742
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2743
				0, -- 2744
				0.5, -- 2745
				"Left", -- 2746
				active and 2.4 or 1.6, -- 2747
				active and 1 or 0.88, -- 2748
				0.08 -- 2749
			) -- 2749
			local rawVal = target:settingsValueText(row.id, s, input.inputMode) -- 2752
			local val = row.id == "aspectMode" and input:getStageViewport().isPortrait and rawVal .. "（横屏生效）" or rawVal -- 2753
			if val ~= "" then -- 2756
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 2757
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 2758
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 2759
				if frame.mode == "touch" then -- 2760
					local decRect = Rect(decMinX, box.y + 2, 46, box.height - 4) -- 2761
					local incRect = Rect(panelX + panelW - 50, box.y + 2, 46, box.height - 4) -- 2762
					uiInkDraw:drawRect( -- 2763
						decRect, -- 2763
						hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 2763
						0.9, -- 2763
						toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 2763
					) -- 2763
					uiInkDraw:drawRect( -- 2764
						incRect, -- 2764
						hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 2764
						0.9, -- 2764
						toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 2764
					) -- 2764
					texts:put( -- 2765
						"sm", -- 2765
						"-", -- 2765
						decRect.x + decRect.width * 0.5, -- 2765
						cy, -- 2765
						toColor(PALETTE.textBright), -- 2765
						0.5, -- 2765
						0.5, -- 2765
						"Center", -- 2765
						0.4, -- 2765
						0.95, -- 2765
						0.06 -- 2765
					) -- 2765
					texts:put( -- 2766
						"sm", -- 2766
						"+", -- 2766
						incRect.x + incRect.width * 0.5, -- 2766
						cy, -- 2766
						toColor(PALETTE.textBright), -- 2766
						0.5, -- 2766
						0.5, -- 2766
						"Center", -- 2766
						0.4, -- 2766
						0.95, -- 2766
						0.06 -- 2766
					) -- 2766
					local valCenterX = (decRect.x + decRect.width + incRect.x) * 0.5 -- 2767
					texts:put( -- 2768
						"sm", -- 2768
						val, -- 2768
						valCenterX, -- 2768
						cy, -- 2768
						toColor(valCol), -- 2768
						0.5, -- 2768
						0.5, -- 2768
						"Center", -- 2768
						0.8, -- 2768
						active and 1 or 0.88, -- 2768
						0.08 -- 2768
					) -- 2768
				else -- 2768
					if hoverDec then -- 2770
						uiInkDraw:drawRect( -- 2771
							Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 2771
							toColor(PALETTE.rougeSoft, 90), -- 2771
							0.8, -- 2771
							toColor(PALETTE.amberCore, 165) -- 2771
						) -- 2771
					elseif hoverInc then -- 2772
						uiInkDraw:drawRect( -- 2773
							Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 2773
							toColor(PALETTE.rougeSoft, 90), -- 2773
							0.8, -- 2773
							toColor(PALETTE.amberCore, 165) -- 2773
						) -- 2773
					end -- 2773
					local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 2775
					texts:put( -- 2776
						"sm", -- 2776
						decorated, -- 2776
						panelX + panelW - 24, -- 2776
						cy, -- 2776
						toColor(valCol), -- 2776
						1, -- 2776
						0.5, -- 2776
						"Right", -- 2776
						1, -- 2776
						active and 1 or 0.86, -- 2776
						0.08 -- 2776
					) -- 2776
				end -- 2776
			end -- 2776
			i = i + 1 -- 2722
		end -- 2722
	end -- 2722
	local backY = 40 + frame.safe.bottom * 0.45 -- 2781
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 2782
	texts:put( -- 2783
		"xs", -- 2783
		hint, -- 2783
		w * 0.5, -- 2783
		backY + 14, -- 2783
		toColor(PALETTE.textDim), -- 2783
		0.5, -- 2783
		0.5, -- 2783
		"Center", -- 2783
		1.2, -- 2783
		0.84, -- 2783
		0.08 -- 2783
	) -- 2783
	if frame.rightClick then -- 2785
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 2786
			self.settingsSelected = hoverRow -- 2787
			applyDelta(rows[hoverRow + 1].id, -1) -- 2788
			self:resetInput() -- 2789
			return false -- 2790
		end -- 2790
		self:emitSound("back") -- 2792
		return true -- 2793
	end -- 2793
	if wheelOnValueRow then -- 2795
		self.settingsSelected = hoverRow -- 2796
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 2797
		self:resetInput() -- 2798
		return false -- 2799
	end -- 2799
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2802
	if hit >= 0 then -- 2803
		self.settingsSelected = hit -- 2804
		local rowId = rows[hit + 1].id -- 2805
		local clickDelta = 2 -- 2806
		if rowId ~= "back" then -- 2807
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 2808
				clickDelta = -1 -- 2809
			elseif frame.pointer.x >= incMinX then -- 2810
				clickDelta = 1 -- 2811
			end -- 2811
		end -- 2811
		if applyDelta(rowId, clickDelta) then -- 2814
			return true -- 2815
		end -- 2815
		self:resetInput() -- 2817
		return false -- 2818
	end -- 2818
	if frame.keys.left or frame.prevTab then -- 2820
		local id = rows[self.settingsSelected + 1].id -- 2821
		if id ~= "back" then -- 2822
			applyDelta(id, -1) -- 2823
			self:resetInput() -- 2824
		end -- 2824
		return false -- 2826
	end -- 2826
	if frame.keys.right or frame.nextTab then -- 2828
		local id = rows[self.settingsSelected + 1].id -- 2829
		if id ~= "back" then -- 2830
			applyDelta(id, 1) -- 2831
			self:resetInput() -- 2832
		end -- 2832
		return false -- 2834
	end -- 2834
	if frame.keys.confirm then -- 2836
		local id = rows[self.settingsSelected + 1].id -- 2837
		if applyDelta(id, 2) then -- 2838
			return true -- 2839
		end -- 2839
		self:resetInput() -- 2841
		return false -- 2842
	end -- 2842
	return false -- 2844
end -- 2624
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots, isTutorialStage) -- 2852
	if assistHintsEnabled == nil then -- 2863
		assistHintsEnabled = true -- 2863
	end -- 2863
	if safeUi == nil then -- 2865
		safeUi = ZERO_SAFE_INSETS -- 2865
	end -- 2865
	if isMaleRoguelike == nil then -- 2866
		isMaleRoguelike = false -- 2866
	end -- 2866
	if showLedgerEntry == nil then -- 2867
		showLedgerEntry = false -- 2867
	end -- 2867
	if canSaveSlots == nil then -- 2869
		canSaveSlots = false -- 2869
	end -- 2869
	if isTutorialStage == nil then -- 2870
		isTutorialStage = false -- 2870
	end -- 2870
	self.time = self.time + dt -- 2872
	local frame = self:readFrame(input, uiScale, safeUi) -- 2873
	if self.unsavedExit ~= nil then -- 2875
		return self:drawUnsavedExit( -- 2876
			self.unsavedExit, -- 2876
			frame, -- 2876
			uiDraw, -- 2876
			uiInkDraw, -- 2876
			uiArt, -- 2876
			texts, -- 2876
			w, -- 2876
			h -- 2876
		) -- 2876
	end -- 2876
	if self.pauseShowControls then -- 2879
		local allowReload = isMaleRoguelike or input.settings.reloadTipSeen -- 2880
		local ctrlAct = self:drawControls( -- 2881
			dt, -- 2881
			frame, -- 2881
			uiDraw, -- 2881
			uiInkDraw, -- 2881
			uiArt, -- 2881
			uiGlow, -- 2881
			texts, -- 2881
			w, -- 2881
			h, -- 2881
			"返回暂停", -- 2881
			false, -- 2881
			allowReload -- 2881
		) -- 2881
		if ctrlAct.type == "backTitle" then -- 2882
			self.pauseShowControls = false -- 2883
			self:resetInput() -- 2884
		end -- 2884
		return {type = "none"} -- 2886
	end -- 2886
	if self.pauseShowSettings then -- 2889
		if self:drawPauseSettings( -- 2890
			frame, -- 2890
			input, -- 2890
			uiDraw, -- 2890
			uiInkDraw, -- 2890
			uiArt, -- 2890
			uiGlow, -- 2890
			texts, -- 2890
			w, -- 2890
			h -- 2890
		) then -- 2890
			self.pauseShowSettings = false -- 2891
			self:resetInput() -- 2892
		end -- 2892
		return {type = "none"} -- 2894
	end -- 2894
	if self.pauseShowSaves then -- 2897
		local saveAct = self:drawSavesPanel( -- 2898
			frame, -- 2898
			uiDraw, -- 2898
			uiInkDraw, -- 2898
			uiArt, -- 2898
			uiGlow, -- 2898
			texts, -- 2898
			w, -- 2898
			h, -- 2898
			true, -- 2898
			canSaveSlots -- 2898
		) -- 2898
		if saveAct.type == "backPause" then -- 2899
			self.pauseShowSaves = false -- 2900
			self:resetInput() -- 2901
			return {type = "none"} -- 2902
		end -- 2902
		if saveAct.type == "loadSlot" then -- 2904
			self.pauseShowSaves = false -- 2905
			return saveAct -- 2906
		end -- 2906
		return saveAct -- 2908
	end -- 2908
	if frame.back or frame.rightClick then -- 2911
		self.pauseShowControls = false -- 2912
		self.pauseShowSettings = false -- 2913
		self.pauseShowSaves = false -- 2914
		self:emitSound("pauseClose") -- 2915
		return {type = "resume"} -- 2916
	end -- 2916
	local allowFs = canToggleFullscreen() -- 2919
	local allowQuit = canQuitApp() -- 2920
	local pauseItems = __TS__ArrayFilter( -- 2921
		PAUSE_ITEMS, -- 2921
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) and (not isTutorialStage or item.id ~= "saves") end -- 2921
	) -- 2921
	if self.pauseSelected >= #pauseItems then -- 2927
		self.pauseSelected = 0 -- 2928
	end -- 2928
	uiDraw:drawRect( -- 2931
		Rect(0, 0, w, h), -- 2931
		Color(8, 10, 16, 102) -- 2931
	) -- 2931
	fillHGradRect( -- 2932
		uiDraw, -- 2932
		0, -- 2932
		0, -- 2932
		w * 0.27 + frame.safe.left, -- 2932
		h, -- 2932
		Color(9, 11, 18, 232), -- 2932
		Color(10, 13, 21, 198) -- 2932
	) -- 2932
	fillHGradRect( -- 2933
		uiDraw, -- 2933
		w * 0.27 + frame.safe.left, -- 2933
		0, -- 2933
		w * 0.21, -- 2933
		h, -- 2933
		Color(10, 13, 21, 198), -- 2933
		Color(10, 13, 21, 0) -- 2933
	) -- 2933
	local menuX = 110 + frame.safe.left * 0.6 -- 2935
	local veryCompact = #pauseItems >= 10 -- 2936
	local compact = #pauseItems > 8 -- 2937
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 2938
	uiArt:tryPlace( -- 2939
		"ink_vstream", -- 2939
		"pause_vstream", -- 2939
		menuX - 32, -- 2939
		h * 0.5, -- 2939
		34, -- 2939
		h * 0.78, -- 2939
		{ -- 2939
			color = toColor(PALETTE.silkDim), -- 2940
			opacity = 0.48, -- 2940
			layer = 1 -- 2940
		} -- 2940
	) -- 2940
	drawMistCurve( -- 2942
		uiArt, -- 2942
		"pause_mist", -- 2942
		menuX + 118, -- 2942
		headY - 8, -- 2942
		290, -- 2942
		72, -- 2942
		PALETTE.jadeMist, -- 2942
		0.2, -- 2942
		-1 -- 2942
	) -- 2942
	texts:put( -- 2944
		"banner", -- 2944
		"暂歇", -- 2944
		menuX + 16, -- 2944
		headY, -- 2944
		toColor(PALETTE.textBright), -- 2944
		0, -- 2944
		0.5, -- 2944
		"Left", -- 2944
		10, -- 2944
		0.98, -- 2944
		0.1 -- 2944
	) -- 2944
	texts:put( -- 2945
		"xs", -- 2945
		"月夜暂驻 · 卷页留痕", -- 2945
		menuX + 18, -- 2945
		headY - 36, -- 2945
		toColor(PALETTE.textDim), -- 2945
		0, -- 2945
		0.5, -- 2945
		"Left", -- 2945
		2, -- 2945
		0.8, -- 2945
		0.08 -- 2945
	) -- 2945
	drawHairline( -- 2946
		uiInkDraw, -- 2946
		uiArt, -- 2946
		"pause_div", -- 2946
		menuX + 124, -- 2946
		headY - 56, -- 2946
		240, -- 2946
		PALETTE.silkDim, -- 2946
		0.58, -- 2946
		true, -- 2946
		2 -- 2946
	) -- 2946
	local touchPause = frame.mode == "touch" -- 2948
	local rowStep = veryCompact and (touchPause and 39 or 37) or (compact and 42 or 46) -- 2949
	local rowH = veryCompact and (touchPause and 36 or 32) or (compact and (touchPause and 40 or 36) or 38) -- 2950
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 2951
	local boxes = {} -- 2952
	local i = 0 -- 2953
	do -- 2953
		i = 0 -- 2954
		while i < #pauseItems do -- 2954
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH) -- 2955
			i = i + 1 -- 2954
		end -- 2954
	end -- 2954
	local prevPauseSel = self.pauseSelected -- 2957
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 2958
	if self.pauseSelected ~= prevPauseSel then -- 2959
		self:emitSound("hover") -- 2960
	end -- 2960
	do -- 2960
		i = 0 -- 2963
		while i < #pauseItems do -- 2963
			local iy = boxes[i + 1].y -- 2964
			local active = self.pauseSelected == i -- 2965
			local cy = iy + rowH * 0.5 -- 2966
			local shiftX = active and 10 or 0 -- 2967
			local item = pauseItems[i + 1] -- 2968
			local label = item.zh -- 2969
			if item.id == "retry" and isTutorialStage then -- 2970
				label = "重练当前小节" -- 2971
			elseif item.id == "chapters" and isTutorialStage then -- 2972
				label = "跳过当前小节" -- 2973
			elseif item.id == "retry" and isMaleRoguelike then -- 2974
				label = "重开本轮护送" -- 2975
			elseif item.id == "assist" then -- 2976
				label = assistHintsEnabled and "游戏辅助：开" or "游戏辅助：关" -- 2977
			elseif item.id == "fullscreen" then -- 2978
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 2979
			elseif item.id == "settings" then -- 2980
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 2981
			end -- 2981
			if active then -- 2984
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2985
				drawSilkRibbon( -- 2986
					uiDraw, -- 2986
					uiArt, -- 2986
					"pause_rib_" .. tostring(i), -- 2986
					menuX + 116, -- 2986
					cy, -- 2986
					282, -- 2986
					rowH, -- 2986
					PALETTE.rougeSoft, -- 2986
					0.54 * breathe, -- 2986
					0 -- 2986
				) -- 2986
				drawHairline( -- 2987
					uiInkDraw, -- 2987
					uiArt, -- 2987
					"pause_line_" .. tostring(i), -- 2987
					menuX + 106, -- 2987
					iy + 3, -- 2987
					210, -- 2987
					PALETTE.silkLine, -- 2987
					0.42 * breathe, -- 2987
					false, -- 2987
					2 -- 2987
				) -- 2987
				drawBlossomDot( -- 2988
					uiInkDraw, -- 2988
					uiArt, -- 2988
					"pause_dot_" .. tostring(i), -- 2988
					menuX + 12, -- 2988
					cy, -- 2988
					15, -- 2988
					PALETTE.rouge, -- 2988
					0.96, -- 2988
					4 -- 2988
				) -- 2988
				fillRadialGlow( -- 2989
					uiGlow, -- 2989
					menuX + 12, -- 2989
					cy, -- 2989
					22, -- 2989
					16, -- 2989
					toColor(PALETTE.rouge, 26 * breathe), -- 2989
					Color(182, 58, 56, 0), -- 2989
					10 -- 2989
				) -- 2989
			else -- 2989
				drawBlossomDot( -- 2991
					uiInkDraw, -- 2991
					uiArt, -- 2991
					"pause_dot_" .. tostring(i), -- 2991
					menuX + 12, -- 2991
					cy, -- 2991
					8, -- 2991
					PALETTE.silkDim, -- 2991
					0.4, -- 2991
					3 -- 2991
				) -- 2991
			end -- 2991
			texts:put( -- 2994
				compact and "sm" or "md", -- 2995
				label, -- 2996
				menuX + 32 + shiftX, -- 2997
				cy, -- 2998
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2999
				0, -- 3000
				0.5, -- 3001
				"Left", -- 3002
				active and 3.4 or 2.2, -- 3003
				active and 1 or 0.88, -- 3004
				0.1 -- 3005
			) -- 3005
			i = i + 1 -- 2963
		end -- 2963
	end -- 2963
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 3009
	texts:put( -- 3010
		"xs", -- 3010
		pauseFooter, -- 3010
		menuX + 12, -- 3010
		38 + frame.safe.bottom * 0.4, -- 3010
		toColor(PALETTE.textDim), -- 3010
		0, -- 3010
		0.5, -- 3010
		"Left", -- 3010
		1.2, -- 3010
		0.86, -- 3010
		0.08 -- 3010
	) -- 3010
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 3012
	if hit >= 0 or frame.keys.confirm then -- 3013
		local idx = hit >= 0 and hit or self.pauseSelected -- 3014
		local id = pauseItems[idx + 1].id -- 3015
		if id == "controls" then -- 3016
			self.tutorialBook:reset(frame.mode) -- 3017
			self.controlsTab = self.tutorialBook.modeTab -- 3018
			self.controlsTabManual = false -- 3019
			self.pauseShowControls = true -- 3020
			self:emitSound("confirm") -- 3021
			self:resetInput() -- 3022
			return {type = "none"} -- 3023
		end -- 3023
		if id == "settings" then -- 3025
			self:openPauseSettings() -- 3026
			self:emitSound("confirm") -- 3027
			return {type = "none"} -- 3028
		end -- 3028
		if id == "saves" then -- 3030
			self:openSaves(true) -- 3031
			self:emitSound("confirm") -- 3032
			return {type = "none"} -- 3033
		end -- 3033
		if id == "ledger" then -- 3035
			if onOpenLedger ~= nil then -- 3036
				onOpenLedger() -- 3037
			end -- 3037
			self.pauseShowControls = false -- 3039
			self.pauseShowSettings = false -- 3040
			self:emitSound("confirm") -- 3041
			return {type = "resume"} -- 3042
		end -- 3042
		if id == "assist" then -- 3044
			if onToggleAssist ~= nil then -- 3045
				onToggleAssist() -- 3046
			end -- 3046
			self:emitSound("toggle") -- 3048
			self:resetInput() -- 3049
			return {type = "none"} -- 3050
		end -- 3050
		if id == "fullscreen" then -- 3052
			self:emitSound("toggle") -- 3053
			self:resetInput() -- 3054
			return {type = "toggleFullscreen"} -- 3055
		end -- 3055
		self.pauseShowControls = false -- 3057
		self.pauseShowSettings = false -- 3058
		if id == "resume" then -- 3059
			self:emitSound("pauseClose") -- 3059
			return {type = "resume"} -- 3059
		end -- 3059
		if id == "retry" then -- 3060
			self:emitSound("confirm") -- 3061
			return {type = isTutorialStage and "tutorialResetStep" or "retry"} -- 3062
		end -- 3062
		if id == "chapters" then -- 3064
			self:emitSound("confirm") -- 3065
			return {type = isTutorialStage and "tutorialSkipStep" or "openChapters"} -- 3066
		end -- 3066
		if id == "quit" then -- 3068
			self:emitSound("back") -- 3068
			return {type = "quit"} -- 3068
		end -- 3068
		self:emitSound("back") -- 3069
		return {type = "toTitle"} -- 3070
	end -- 3070
	return {type = "none"} -- 3072
end -- 2852
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3079
	if frame.back or frame.rightClick then -- 3089
		self:emitSound("back") -- 3090
		return {type = "backTitle"} -- 3091
	end -- 3091
	uiDraw:drawRect( -- 3095
		Rect(0, 0, w, h), -- 3095
		Color(7, 9, 15, 214) -- 3095
	) -- 3095
	local cx = w * 0.5 -- 3096
	local reunion = self.epilogueEnding == "reunion" -- 3097
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 3098
	drawMistCurve( -- 3099
		uiArt, -- 3099
		"ep_mist", -- 3099
		cx, -- 3099
		h * 0.62, -- 3099
		620, -- 3099
		120, -- 3099
		accentCol, -- 3099
		0.2, -- 3099
		0 -- 3099
	) -- 3099
	fillRadialGlow( -- 3100
		uiGlow, -- 3100
		cx, -- 3100
		h * 0.68, -- 3100
		220, -- 3100
		140, -- 3100
		toColor(accentCol, 28), -- 3100
		Color(10, 14, 22, 0), -- 3100
		18 -- 3100
	) -- 3100
	local titleY = h * 0.72 -- 3103
	texts:put( -- 3104
		"title", -- 3104
		"向西守望", -- 3104
		cx - 18, -- 3104
		titleY, -- 3104
		toColor(PALETTE.textBright), -- 3104
		0.5, -- 3104
		0.5, -- 3104
		"Center", -- 3104
		12, -- 3104
		0.98, -- 3104
		0.12 -- 3104
	) -- 3104
	drawLoneSeal( -- 3105
		uiInkDraw, -- 3105
		uiArt, -- 3105
		texts, -- 3105
		"ep_seal", -- 3105
		cx + 148, -- 3105
		titleY - 2, -- 3105
		24, -- 3105
		46, -- 3105
		"守", -- 3105
		"望", -- 3105
		PALETTE.sealRed, -- 3105
		PALETTE.sealText, -- 3105
		0.94, -- 3105
		4 -- 3105
	) -- 3105
	drawHairline( -- 3106
		uiInkDraw, -- 3106
		uiArt, -- 3106
		"ep_div", -- 3106
		cx, -- 3106
		titleY - 46, -- 3106
		360, -- 3106
		PALETTE.silkDim, -- 3106
		0.62, -- 3106
		true, -- 3106
		2 -- 3106
	) -- 3106
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 3108
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 3109
	texts:put( -- 3112
		"md", -- 3112
		endingTitle, -- 3112
		cx, -- 3112
		titleY - 76, -- 3112
		toColor(PALETTE.amberCore), -- 3112
		0.5, -- 3112
		0.5, -- 3112
		"Center", -- 3112
		3.2, -- 3112
		0.96, -- 3112
		0.08 -- 3112
	) -- 3112
	texts:put( -- 3113
		"sm", -- 3113
		verse, -- 3113
		cx, -- 3113
		titleY - 114, -- 3113
		toColor(PALETTE.textMid), -- 3113
		0.5, -- 3113
		0.5, -- 3113
		"Center", -- 3113
		1, -- 3113
		0.92, -- 3113
		0.08 -- 3113
	) -- 3113
	if self.epilogueBothCleared then -- 3115
		drawSilkVeil( -- 3116
			uiDraw, -- 3116
			uiArt, -- 3116
			"ep_well_veil", -- 3116
			cx, -- 3116
			titleY - 152, -- 3116
			560, -- 3116
			30, -- 3116
			PALETTE.inkWarm, -- 3116
			0.68, -- 3116
			0 -- 3116
		) -- 3116
		texts:put( -- 3117
			"xs", -- 3117
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光", -- 3117
			cx, -- 3117
			titleY - 152, -- 3117
			toColor(PALETTE.cyanCore), -- 3117
			0.5, -- 3117
			0.5, -- 3117
			"Center", -- 3117
			1, -- 3117
			0.9, -- 3117
			0.08 -- 3117
		) -- 3117
	end -- 3117
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 3120
	local btnW = 286 -- 3125
	local btnH = 44 -- 3126
	local gap = 14 -- 3127
	local baseY = math.max(150, h * 0.34) -- 3128
	local boxes = {} -- 3129
	local i = 0 -- 3130
	do -- 3130
		i = 0 -- 3131
		while i < #items do -- 3131
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 3132
			i = i + 1 -- 3131
		end -- 3131
	end -- 3131
	local prevEpSel = self.epilogueSelected -- 3134
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 3135
	if self.epilogueSelected ~= prevEpSel then -- 3136
		self:emitSound("hover") -- 3137
	end -- 3137
	do -- 3137
		i = 0 -- 3140
		while i < #items do -- 3140
			local box = boxes[i + 1] -- 3141
			local active = self.epilogueSelected == i -- 3142
			local cy = box.y + box.height * 0.5 -- 3143
			if active then -- 3144
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 3145
				drawSilkRibbon( -- 3146
					uiDraw, -- 3146
					uiArt, -- 3146
					"ep_rib_" .. tostring(i), -- 3146
					cx, -- 3146
					cy, -- 3146
					btnW + 24, -- 3146
					btnH, -- 3146
					PALETTE.rougeSoft, -- 3146
					0.62 * breathe, -- 3146
					0 -- 3146
				) -- 3146
				drawHairline( -- 3147
					uiInkDraw, -- 3147
					uiArt, -- 3147
					"ep_line_" .. tostring(i), -- 3147
					cx, -- 3147
					box.y + 3, -- 3147
					btnW - 44, -- 3147
					PALETTE.silkLine, -- 3147
					0.48 * breathe, -- 3147
					false, -- 3147
					2 -- 3147
				) -- 3147
				drawBlossomDot( -- 3148
					uiInkDraw, -- 3148
					uiArt, -- 3148
					"ep_dot_" .. tostring(i), -- 3148
					box.x + 22, -- 3148
					cy, -- 3148
					13, -- 3148
					PALETTE.rouge, -- 3148
					0.96, -- 3148
					4 -- 3148
				) -- 3148
			else -- 3148
				drawSilkVeil( -- 3150
					uiDraw, -- 3150
					uiArt, -- 3150
					"ep_idle_" .. tostring(i), -- 3150
					cx, -- 3150
					cy, -- 3150
					btnW, -- 3150
					btnH - 2, -- 3150
					PALETTE.inkWash, -- 3150
					0.58, -- 3150
					0 -- 3150
				) -- 3150
				drawBlossomDot( -- 3151
					uiInkDraw, -- 3151
					uiArt, -- 3151
					"ep_dot_" .. tostring(i), -- 3151
					box.x + 22, -- 3151
					cy, -- 3151
					8, -- 3151
					PALETTE.silkDim, -- 3151
					0.42, -- 3151
					3 -- 3151
				) -- 3151
			end -- 3151
			texts:put( -- 3153
				"sm", -- 3154
				items[i + 1].zh, -- 3155
				cx + 6, -- 3156
				cy, -- 3157
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 3158
				0.5, -- 3159
				0.5, -- 3160
				"Center", -- 3161
				active and 2.6 or 1.6, -- 3162
				active and 1 or 0.88, -- 3163
				0.08 -- 3164
			) -- 3164
			i = i + 1 -- 3140
		end -- 3140
	end -- 3140
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 3168
	texts:put( -- 3169
		"xs", -- 3169
		footer, -- 3169
		cx, -- 3169
		38 + frame.safe.bottom * 0.4, -- 3169
		toColor(PALETTE.textDim), -- 3169
		0.5, -- 3169
		0.5, -- 3169
		"Center", -- 3169
		1.2, -- 3169
		0.84, -- 3169
		0.08 -- 3169
	) -- 3169
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 3171
	if hit >= 0 or frame.keys.confirm then -- 3172
		local idx = hit >= 0 and hit or self.epilogueSelected -- 3173
		local id = items[idx + 1].id -- 3174
		if id == "history" then -- 3175
			self:emitSound("confirm") -- 3175
			return {type = "openHistory"} -- 3175
		end -- 3175
		if id == "replay" then -- 3176
			self:emitSound("start") -- 3176
			return {type = "replayStory"} -- 3176
		end -- 3176
		self:emitSound("back") -- 3177
		return {type = "backTitle"} -- 3178
	end -- 3178
	return {type = "none"} -- 3180
end -- 3079
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3187
	if frame.back or frame.rightClick then -- 3197
		self:emitSound("back") -- 3198
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3199
	end -- 3199
	local total = #HISTORY_CARDS -- 3202
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 or frame.swipeRight then -- 3203
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 3204
		self:emitSound("toggle") -- 3205
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 or frame.swipeLeft then -- 3206
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 3207
		self:emitSound("toggle") -- 3208
	end -- 3208
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 3210
	uiDraw:drawRect( -- 3212
		Rect(0, 0, w, h), -- 3212
		Color(7, 9, 15, 206) -- 3212
	) -- 3212
	local cx = w * 0.5 -- 3213
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 3214
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 3215
	local px = cx - pageW * 0.5 -- 3216
	local py = (h - pageH) * 0.5 + 14 -- 3217
	local midY = py + pageH * 0.5 -- 3218
	uiArt:tryPlace( -- 3220
		"ink_frame_mask", -- 3220
		"hist_shadow", -- 3220
		cx, -- 3220
		midY - 6, -- 3220
		pageW + 52, -- 3220
		pageH + 46, -- 3220
		{ -- 3220
			color = toColor(PALETTE.voidDark), -- 3221
			opacity = 0.84, -- 3221
			layer = -1 -- 3221
		} -- 3221
	) -- 3221
	if not uiArt:tryPlace( -- 3223
		"ink_song_paper", -- 3223
		"hist_paper", -- 3223
		cx, -- 3223
		midY, -- 3223
		pageW, -- 3223
		pageH, -- 3223
		{opacity = 0.98, layer = 1} -- 3223
	) then -- 3223
		uiDraw:drawRect( -- 3224
			Rect(px, py, pageW, pageH), -- 3224
			toColor(PALETTE.xuanPaper, 248), -- 3224
			1, -- 3224
			toColor(PALETTE.silkDim, 180) -- 3224
		) -- 3224
	end -- 3224
	fillRadialGlow( -- 3226
		uiGlow, -- 3226
		cx, -- 3226
		midY + 40, -- 3226
		260, -- 3226
		140, -- 3226
		Color(236, 224, 202, 16), -- 3226
		Color(236, 224, 202, 0), -- 3226
		14 -- 3226
	) -- 3226
	local inX = px + 42 -- 3229
	local inY = py + 32 -- 3230
	local inW = pageW - 84 -- 3231
	local inH = pageH - 64 -- 3232
	local redSilk = toColor(PALETTE.rouge, 118) -- 3233
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 3234
	uiInkDraw:drawRect( -- 3235
		Rect(inX, inY, inW, inH), -- 3235
		Color(0, 0, 0, 0), -- 3235
		0.95, -- 3235
		redSilk -- 3235
	) -- 3235
	uiInkDraw:drawRect( -- 3236
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 3236
		Color(0, 0, 0, 0), -- 3236
		0.55, -- 3236
		redSilkFaint -- 3236
	) -- 3236
	local headY = inY + inH - 30 -- 3239
	texts:put( -- 3240
		"md", -- 3240
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 3240
		inX + 20, -- 3240
		headY, -- 3240
		toColor(PALETTE.xuanInk), -- 3240
		0, -- 3240
		0.5, -- 3240
		"Left", -- 3240
		2, -- 3240
		0.96, -- 3240
		0 -- 3240
	) -- 3240
	texts:put( -- 3241
		"xs", -- 3241
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 3241
		inX + inW - 20, -- 3241
		headY, -- 3241
		toColor(PALETTE.rouge), -- 3241
		1, -- 3241
		0.5, -- 3241
		"Right", -- 3241
		1.8, -- 3241
		0.88, -- 3241
		0 -- 3241
	) -- 3241
	uiInkDraw:drawSegment( -- 3242
		Vec2(inX + 14, headY - 22), -- 3242
		Vec2(inX + inW - 14, headY - 22), -- 3242
		0.85, -- 3242
		redSilk -- 3242
	) -- 3242
	texts:put( -- 3245
		"xs", -- 3245
		card.subtitle, -- 3245
		inX + 20, -- 3245
		headY - 42, -- 3245
		toColor(PALETTE.xuanInkSub), -- 3245
		0, -- 3245
		0.5, -- 3245
		"Left", -- 3245
		1.4, -- 3245
		0.86, -- 3245
		0 -- 3245
	) -- 3245
	local function wrapZh(src, maxUnits) -- 3248
		local out = {} -- 3249
		local buf = "" -- 3250
		local units = 0 -- 3251
		local ci = 0 -- 3252
		while ci < #src do -- 3253
			local b = __TS__StringCharCodeAt(src, ci) -- 3254
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 3255
			local ch = __TS__StringSlice(src, ci, ci + step) -- 3256
			local u = b < 128 and 0.56 or 1.02 -- 3257
			if units + u > maxUnits and buf ~= "" then -- 3258
				out[#out + 1] = buf -- 3259
				buf = ch -- 3260
				units = u -- 3261
			else -- 3261
				buf = buf .. ch -- 3263
				units = units + u -- 3264
			end -- 3264
			ci = ci + step -- 3266
		end -- 3266
		if buf ~= "" then -- 3268
			out[#out + 1] = buf -- 3269
		end -- 3269
		return out -- 3271
	end -- 3248
	local charsPerLine = math.max( -- 3274
		24, -- 3274
		math.floor((inW - 44) / 20) -- 3274
	) -- 3274
	local cursorY = headY - 76 -- 3275
	local pi = 0 -- 3276
	do -- 3276
		pi = 0 -- 3277
		while pi < #card.paragraphs do -- 3277
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 3278
			local li = 0 -- 3279
			do -- 3279
				li = 0 -- 3280
				while li < #lines do -- 3280
					texts:put( -- 3281
						"sm", -- 3281
						lines[li + 1], -- 3281
						inX + 22, -- 3281
						cursorY, -- 3281
						toColor(PALETTE.xuanInk), -- 3281
						0, -- 3281
						0.5, -- 3281
						"Left", -- 3281
						0.6, -- 3281
						0.94, -- 3281
						0 -- 3281
					) -- 3281
					cursorY = cursorY - 30 -- 3282
					li = li + 1 -- 3280
				end -- 3280
			end -- 3280
			cursorY = cursorY - 12 -- 3284
			pi = pi + 1 -- 3277
		end -- 3277
	end -- 3277
	local footY = inY + 26 -- 3288
	uiInkDraw:drawSegment( -- 3289
		Vec2(inX + 14, footY + 20), -- 3289
		Vec2(inX + inW - 14, footY + 20), -- 3289
		0.6, -- 3289
		redSilkFaint -- 3289
	) -- 3289
	texts:put( -- 3290
		"xs", -- 3290
		card.footnote, -- 3290
		inX + 20, -- 3290
		footY, -- 3290
		toColor(PALETTE.xuanInkSub), -- 3290
		0, -- 3290
		0.5, -- 3290
		"Left", -- 3290
		0.4, -- 3290
		0.84, -- 3290
		0 -- 3290
	) -- 3290
	local touchNav = frame.mode == "touch" -- 3293
	local navH = touchNav and 44 or 34 -- 3294
	local navW = touchNav and 152 or 132 -- 3295
	local navY = math.max(24, py - (navH + 12)) -- 3296
	local prevBox = Rect(cx - navW - 158, navY, navW, navH) -- 3297
	local nextBox = Rect(cx + 158, navY, navW, navH) -- 3298
	local backBox = Rect(cx - 94, navY, 188, navH) -- 3299
	local function drawNavBtn(box, tag, label) -- 3301
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 3302
		drawSilkVeil( -- 3303
			uiDraw, -- 3303
			uiArt, -- 3303
			"hist_btn_" .. tag, -- 3303
			box.x + box.width * 0.5, -- 3303
			box.y + box.height * 0.5, -- 3303
			box.width, -- 3303
			box.height, -- 3303
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 3303
			hover and 0.86 or 0.72, -- 3303
			2 -- 3303
		) -- 3303
		texts:put( -- 3304
			"xs", -- 3304
			label, -- 3304
			box.x + box.width * 0.5, -- 3304
			box.y + box.height * 0.5, -- 3304
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 3304
			0.5, -- 3304
			0.5, -- 3304
			"Center", -- 3304
			1.4, -- 3304
			0.94, -- 3304
			0.08 -- 3304
		) -- 3304
		return hover and frame.click -- 3305
	end -- 3301
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 3308
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 3309
		self:emitSound("toggle") -- 3310
	end -- 3310
	if drawNavBtn(nextBox, "next", "下一篇") then -- 3312
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 3313
		self:emitSound("toggle") -- 3314
	end -- 3314
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 3316
		self:emitSound("back") -- 3317
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3318
	end -- 3318
	if frame.keys.confirm then -- 3321
		if self.historyCardIndex + 1 < total then -- 3322
			self.historyCardIndex = self.historyCardIndex + 1 -- 3323
			self:emitSound("toggle") -- 3324
		else -- 3324
			self:emitSound("back") -- 3326
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3327
		end -- 3327
	end -- 3327
	return {type = "none"} -- 3330
end -- 3187
return ____exports -- 3187
