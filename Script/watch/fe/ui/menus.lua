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
		whisperOverride = "玻璃柜静立晨光之中，那枚青布针套仍在等待回响。", -- 260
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
			if idx >= 0 and ROOMS[idx + 1] ~= nil then -- 270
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
	if not inside then -- 350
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
			if entry.track == "common" then -- 422
				sx = trackX0 + entry.col * stepX -- 424
				sy = row0Y -- 425
			elseif entry.track == "soldier" then -- 425
				sx = trackX0 + entry.col * stepX -- 427
				sy = row1Y -- 428
			elseif entry.track == "child" then -- 428
				sx = trackX0 + entry.col * stepX -- 430
				sy = row2Y -- 431
				hitW = math.min(156, stepX * 1.45) -- 432
			else -- 432
				sx = museumX -- 434
				sy = museumY -- 435
				hitW = math.max(76, extraColW * 0.86) -- 436
				hitH = 74 -- 437
			end -- 437
			if entry.track ~= "extra" and entry.col == 6 then -- 437
				hitW = math.min( -- 440
					hitW, -- 440
					math.max(36, (joinX - 3 - sx) * 2) -- 440
				) -- 440
			elseif entry.track == "extra" then -- 440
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
	if borderW == nil then -- 474
		borderW = 0 -- 480
	end -- 480
	local pts = { -- 483
		Vec2(cx, cy + r), -- 484
		Vec2(cx + r, cy), -- 485
		Vec2(cx, cy - r), -- 486
		Vec2(cx - r, cy) -- 487
	} -- 487
	if borderW > 0 and borderCol ~= nil then -- 487
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 490
	else -- 490
		draw:drawPolygon(pts, fill) -- 492
	end -- 492
end -- 474
local function drawDashedSegment(draw, x0, y0, x1, y1, width, color, dash, gap) -- 496
	if dash == nil then -- 496
		dash = 6 -- 504
	end -- 504
	if gap == nil then -- 504
		gap = 5 -- 505
	end -- 505
	local dx = x1 - x0 -- 507
	local dy = y1 - y0 -- 508
	local len = math.sqrt(dx * dx + dy * dy) -- 509
	if len < 1 then -- 509
		return -- 511
	end -- 511
	local ux = dx / len -- 513
	local uy = dy / len -- 514
	local d = 0 -- 515
	while d < len do -- 515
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
				if c.track ~= track then -- 553
					goto __continue33 -- 555
				end -- 555
				local dist = math.abs(c.col - col) -- 557
				if dist < bestDist then -- 557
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
	self.museumLockFlash = 0 -- 644
	self.pauseShowControls = false -- 645
	self.pauseShowSettings = false -- 646
	self.pauseShowSaves = false -- 647
	self.unsavedExitSel = 1 -- 649
	self.titleConfirmNewGame = false -- 650
	self.titleConfirmSel = 1 -- 651
	self.titleTutorialPrompt = false -- 652
	self.titleTutorialSel = 0 -- 653
	self.saveConfirmKind = "" -- 654
	self.saveConfirmSlot = 1 -- 655
	self.saveConfirmSel = 1 -- 656
	self.controlsTabManual = false -- 657
	self.queuedKeys = {} -- 658
	self.queuedBack = false -- 659
	self.queuedSkip = false -- 660
	self.queuedPrevTab = false -- 661
	self.queuedNextTab = false -- 662
	self.splashTime = 0 -- 663
	self.splashGuardT = 0 -- 664
	self.time = 0 -- 665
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
	if index < 0 or index >= #CHAPTERS then -- 613
		return nil -- 615
	end -- 615
	local ____opt_0 = computeChapterLayout(w, h, safe).stations[index + 1] -- 615
	return ____opt_0 and ____opt_0.box -- 617
end -- 613
function MenuRenderer.prototype.emitSound(self, kind) -- 636
	if self.onUiSound ~= nil then -- 636
		self:onUiSound(kind) -- 638
	end -- 638
end -- 636
function MenuRenderer.prototype.resetSplash(self) -- 667
	self.splashTime = 0 -- 668
	self.splashGuardT = 0 -- 669
	self.queuedSkip = false -- 670
	self:resetInput() -- 671
end -- 667
function MenuRenderer.prototype.focusQuit(self, screen) -- 675
	if screen == "title" then -- 675
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 677
			TITLE_ITEMS, -- 679
			function(____, it) return it.id ~= "quit" end -- 679
		) -- 679
		local items = self.hasSession and ({ -- 680
			{id = "continue", zh = "继续游戏"}, -- 681
			table.unpack(baseItems) -- 681
		}) or baseItems -- 681
		local qIdx = __TS__ArrayFindIndex( -- 683
			items, -- 683
			function(____, it) return it.id == "quit" end -- 683
		) -- 683
		if qIdx >= 0 then -- 683
			self.selected = qIdx -- 685
		end -- 685
		self.titleConfirmNewGame = false -- 687
	elseif screen == "play" then -- 687
		self.unsavedExit = nil -- 689
		self.pauseShowControls = false -- 690
		self.pauseShowSettings = false -- 691
		self.pauseShowSaves = false -- 692
		self.saveConfirmKind = "" -- 693
		local allowFs = canToggleFullscreen() -- 694
		local allowQuit = canQuitApp() -- 695
		local pauseItems = __TS__ArrayFilter( -- 696
			PAUSE_ITEMS, -- 696
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 696
		) -- 696
		local qIdx = __TS__ArrayFindIndex( -- 701
			pauseItems, -- 701
			function(____, item) return item.id == "quit" end -- 701
		) -- 701
		if qIdx >= 0 then -- 701
			self.pauseSelected = qIdx -- 703
		end -- 703
	end -- 703
	self:resetInput() -- 706
end -- 675
function MenuRenderer.prototype.isShowingPauseControls(self) -- 709
	return self.pauseShowControls -- 710
end -- 709
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 713
	return self.pauseShowSettings -- 714
end -- 713
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 717
	return self.pauseShowSaves -- 718
end -- 717
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 721
	return self.titleConfirmNewGame -- 722
end -- 721
function MenuRenderer.prototype.isShowingTitleTutorialPrompt(self) -- 725
	return self.titleTutorialPrompt -- 726
end -- 725
function MenuRenderer.prototype.refreshSaveSlots(self) -- 729
	self.saveSlots = listSaveSlots() -- 730
	local auto = self.saveSlots[1] -- 731
	self.hasSession = auto.exists -- 732
	self.sessionRoute = auto.exists and auto.route or "" -- 733
	self:setSessionRoomKey(auto.exists and auto.roomKey or "") -- 734
end -- 729
function MenuRenderer.prototype.openSaves(self, fromPause) -- 737
	if fromPause == nil then -- 737
		fromPause = false -- 737
	end -- 737
	self:refreshSaveSlots() -- 738
	self.saveSelected = fromPause and 1 or 0 -- 739
	self.saveActionSelected = 0 -- 740
	self.saveConfirmKind = "" -- 741
	self.saveConfirmSel = 1 -- 742
	self.pauseShowControls = false -- 743
	self.pauseShowSettings = false -- 744
	self.pauseShowSaves = fromPause -- 745
	self:resetInput() -- 746
end -- 737
function MenuRenderer.prototype.openSettings(self) -- 749
	self.settingsSelected = 0 -- 750
	self.titleConfirmNewGame = false -- 751
	self:resetInput() -- 752
end -- 749
function MenuRenderer.prototype.openPauseSettings(self) -- 755
	self.pauseShowControls = false -- 756
	self.pauseShowSaves = false -- 757
	self.pauseShowSettings = true -- 758
	self.settingsSelected = 0 -- 759
	self:resetInput() -- 760
end -- 755
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 763
	return self.chaptersFromPause -- 764
end -- 763
function MenuRenderer.prototype.openChapters(self, roomIndex, route) -- 767
	if route == nil then -- 767
		route = "" -- 767
	end -- 767
	self.unsavedExit = nil -- 768
	self.chaptersFromPause = roomIndex ~= nil -- 769
	self.museumLockFlash = 0 -- 770
	local targetKey = roomIndex ~= nil and ROOMS[roomIndex + 1] ~= nil and ROOMS[roomIndex + 1].key or "" -- 771
	local desiredRoute = route ~= "" and route or (targetKey == "tower" and "child" or "") -- 772
	self.chapterSelected = math.max( -- 775
		0, -- 775
		__TS__ArrayFindIndex( -- 775
			CHAPTERS, -- 775
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 775
		) -- 775
	) -- 775
	local ____opt_2 = CHAPTERS[self.chapterSelected + 1] -- 775
	if ____opt_2 and ____opt_2.isEnding then -- 775
		self.lastEndingSelected = self.chapterSelected -- 778
	end -- 778
	self.pauseShowControls = false -- 780
	self.pauseShowSettings = false -- 781
	self.pauseShowSaves = false -- 782
	self.titleConfirmNewGame = false -- 783
	self:resetInput() -- 784
end -- 767
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 787
	self.unsavedExit = action -- 788
	self.unsavedExitSel = 1 -- 789
	self:resetInput() -- 790
end -- 787
function MenuRenderer.prototype.openPause(self) -- 793
	self.unsavedExit = nil -- 794
	self.pauseSelected = 0 -- 795
	self.pauseShowControls = false -- 796
	self.pauseShowSettings = false -- 797
	self.pauseShowSaves = false -- 798
	self.saveConfirmKind = "" -- 799
	self:resetInput() -- 800
end -- 793
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 803
	if ending == nil then -- 803
		ending = "lamp" -- 803
	end -- 803
	if bothCleared == nil then -- 803
		bothCleared = false -- 803
	end -- 803
	self.epilogueEnding = ending -- 804
	self.epilogueBothCleared = bothCleared -- 805
	self.epilogueSelected = 0 -- 806
	self:resetInput() -- 807
end -- 803
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 810
	if fromEpilogue == nil then -- 810
		fromEpilogue = true -- 810
	end -- 810
	self.historyFromEpilogue = fromEpilogue -- 811
	self.historyCardIndex = 0 -- 812
	self:resetInput() -- 813
end -- 810
function MenuRenderer.prototype.triggerBack(self) -- 817
	self.queuedBack = true -- 818
end -- 817
function MenuRenderer.prototype.resetInput(self) -- 822
	self.queuedKeys = {} -- 823
	self.queuedBack = false -- 824
	self.queuedSkip = false -- 825
	self.queuedPrevTab = false -- 826
	self.queuedNextTab = false -- 827
	self.controlsTabManual = false -- 828
	self.touchPressActive = false -- 829
	self.touchMovedDist = 0 -- 830
end -- 822
function MenuRenderer.prototype.onKeyEvent(self, key) -- 834
	self.queuedSkip = true -- 835
	if key == "Up" or key == "W" then -- 835
		self.queuedKeys.up = true -- 837
	elseif key == "Down" or key == "S" then -- 837
		self.queuedKeys.down = true -- 839
	elseif key == "Left" or key == "A" then -- 839
		self.queuedKeys.left = true -- 841
	elseif key == "Right" or key == "D" then -- 841
		self.queuedKeys.right = true -- 843
	elseif key == "Return" or key == "Space" then -- 843
		self.queuedKeys.confirm = true -- 845
	elseif key == "Escape" then -- 845
		self.queuedBack = true -- 847
	elseif key == "Q" or key == "Tab" then -- 847
		self.queuedPrevTab = true -- 849
	elseif key == "E" then -- 849
		self.queuedNextTab = true -- 851
	end -- 851
end -- 834
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 855
	local queued = self.queuedKeys -- 856
	local guarded = self.splashGuardT > 0 -- 857
	local touchMode = input:isTouchMode() -- 860
	local useUiPtr = input.uiInside or input.uiPressed or input.uiReleased -- 861
	local rawX = useUiPtr and input.uiX or input.mx -- 862
	local rawY = useUiPtr and input.uiY or input.my -- 863
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 864
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 865
	local ____useUiPtr_4 -- 866
	if useUiPtr then -- 866
		____useUiPtr_4 = input.uiInside -- 866
	else -- 866
		____useUiPtr_4 = input.inside -- 866
	end -- 866
	local inside = ____useUiPtr_4 -- 866
	local ptrX = rawX / scale -- 867
	local ptrY = rawY / scale -- 868
	local click = false -- 870
	local swipeLeft = false -- 871
	local swipeRight = false -- 872
	if touchMode and useUiPtr then -- 872
		if input.uiPressed then -- 872
			self.touchPressActive = true -- 876
			self.touchStartX = ptrX -- 877
			self.touchStartY = ptrY -- 878
			self.touchMovedDist = 0 -- 879
		end -- 879
		if input.uiHeld and self.touchPressActive then -- 879
			local d = math.sqrt((ptrX - self.touchStartX) * (ptrX - self.touchStartX) + (ptrY - self.touchStartY) * (ptrY - self.touchStartY)) -- 882
			if d > self.touchMovedDist then -- 882
				self.touchMovedDist = d -- 884
			end -- 884
		end -- 884
		if input.uiReleased then -- 884
			local sdx = ptrX - self.touchStartX -- 888
			local sdy = ptrY - self.touchStartY -- 889
			if self.touchPressActive and math.abs(sdx) >= 56 and math.abs(sdx) > math.abs(sdy) * 1.4 then -- 889
				swipeLeft = sdx < 0 -- 891
				swipeRight = sdx > 0 -- 892
			elseif not self.touchPressActive or self.touchMovedDist <= 26 then -- 892
				click = input.uiInside -- 894
			end -- 894
			self.touchPressActive = false -- 896
			self.touchMovedDist = 0 -- 897
		end -- 897
	else -- 897
		local ____useUiPtr_5 -- 900
		if useUiPtr then -- 900
			____useUiPtr_5 = input.uiInside and input.uiPressed -- 900
		else -- 900
			____useUiPtr_5 = input.inside and input.fire.pressed -- 900
		end -- 900
		click = ____useUiPtr_5 -- 900
	end -- 900
	local frame = { -- 903
		keys = { -- 904
			up = queued.up == true or input.navUp, -- 905
			down = queued.down == true or input.navDown, -- 906
			left = queued.left == true or input.navLeft, -- 907
			right = queued.right == true or input.navRight, -- 908
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 909
		}, -- 909
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 911
		prevTab = self.queuedPrevTab or input.navPrevTab, -- 912
		nextTab = self.queuedNextTab or input.navNextTab, -- 913
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 914
		pointer = Vec2(ptrX, ptrY), -- 915
		inside = inside, -- 916
		click = not guarded and click, -- 917
		rightClick = not guarded and input.uiRightPressed, -- 918
		wheelY = input.uiWheelY, -- 919
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 920
		touchHeld = touchMode and input.uiHeld and inside, -- 921
		swipeLeft = not guarded and swipeLeft, -- 922
		swipeRight = not guarded and swipeRight, -- 923
		mode = input.inputMode, -- 924
		layout = input.gamepadLayout, -- 925
		safe = safe -- 926
	} -- 926
	self.queuedKeys = {} -- 928
	self.queuedBack = false -- 929
	self.queuedSkip = false -- 930
	self.queuedPrevTab = false -- 931
	self.queuedNextTab = false -- 932
	return frame -- 933
end -- 855
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 936
	if allowWheel == nil then -- 936
		allowWheel = true -- 936
	end -- 936
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 937
	if (frame.click or frame.touchHeld) and hit >= 0 then -- 937
		return hit -- 939
	end -- 939
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 939
		return (selected + #boxes - 1) % #boxes -- 942
	end -- 942
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 942
		return (selected + 1) % #boxes -- 945
	end -- 945
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 947
end -- 936
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 950
	if safeUi == nil then -- 950
		safeUi = ZERO_SAFE_INSETS -- 966
	end -- 966
	self.time = self.time + dt -- 968
	if self.museumLockFlash > 0 then -- 968
		self.museumLockFlash = math.max( -- 970
			0, -- 970
			self.museumLockFlash - math.min( -- 970
				0.05, -- 970
				math.max(0, dt) -- 970
			) -- 970
		) -- 970
	end -- 970
	if self.splashGuardT > 0 then -- 970
		self.splashGuardT = math.max( -- 973
			0, -- 973
			self.splashGuardT - math.min( -- 973
				0.05, -- 973
				math.max(0, dt) -- 973
			) -- 973
		) -- 973
	end -- 973
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 975
	if screen ~= "splash" or splashDissolving then -- 975
		local artW = math.max(w, h * 16 / 9) -- 977
		local artH = artW * 9 / 16 -- 978
		if not backdropArt:tryPlace( -- 978
			"title_backdrop", -- 979
			"menu_landscape", -- 979
			w * 0.5, -- 979
			(h - artH) * 0.5, -- 979
			artW, -- 979
			artH -- 979
		) then -- 979
			stage:drawMenuBackdrop( -- 980
				bgDraw, -- 980
				bgGlow, -- 980
				w, -- 980
				h, -- 980
				self.time -- 980
			) -- 980
		end -- 980
	end -- 980
	local frame = self:readFrame(input, uiScale, safeUi) -- 984
	w = w / uiScale -- 985
	h = h / uiScale -- 986
	if screen == "splash" then -- 986
		return self:drawSplash( -- 989
			dt, -- 989
			frame, -- 989
			uiDraw, -- 989
			uiArt, -- 989
			texts, -- 989
			w, -- 989
			h -- 989
		) -- 989
	end -- 989
	if screen == "title" then -- 989
		return self:drawTitle( -- 992
			frame, -- 992
			input, -- 992
			uiDraw, -- 992
			uiInkDraw, -- 992
			uiArt, -- 992
			uiGlow, -- 992
			texts, -- 992
			w, -- 992
			h -- 992
		) -- 992
	end -- 992
	if screen == "chapters" then -- 992
		if self.unsavedExit ~= nil then -- 992
			return self:drawUnsavedExit( -- 996
				self.unsavedExit, -- 996
				frame, -- 996
				uiDraw, -- 996
				uiInkDraw, -- 996
				uiArt, -- 996
				texts, -- 996
				w, -- 996
				h -- 996
			) -- 996
		end -- 996
		return self:drawChapters( -- 998
			frame, -- 998
			uiDraw, -- 998
			uiInkDraw, -- 998
			uiArt, -- 998
			uiGlow, -- 998
			texts, -- 998
			w, -- 998
			h -- 998
		) -- 998
	end -- 998
	if screen == "saves" then -- 998
		return self:drawSavesPanel( -- 1001
			frame, -- 1001
			uiDraw, -- 1001
			uiInkDraw, -- 1001
			uiArt, -- 1001
			uiGlow, -- 1001
			texts, -- 1001
			w, -- 1001
			h, -- 1001
			false, -- 1001
			false -- 1001
		) -- 1001
	end -- 1001
	if screen == "settings" then -- 1001
		if self:drawPauseSettings( -- 1001
			frame, -- 1004
			input, -- 1004
			uiDraw, -- 1004
			uiInkDraw, -- 1004
			uiArt, -- 1004
			uiGlow, -- 1004
			texts, -- 1004
			w, -- 1004
			h -- 1004
		) then -- 1004
			return {type = "backTitle"} -- 1005
		end -- 1005
		return {type = "none"} -- 1007
	end -- 1007
	if screen == "epilogue" then -- 1007
		return self:drawEpilogue( -- 1010
			frame, -- 1010
			uiDraw, -- 1010
			uiInkDraw, -- 1010
			uiArt, -- 1010
			uiGlow, -- 1010
			texts, -- 1010
			w, -- 1010
			h -- 1010
		) -- 1010
	end -- 1010
	if screen == "history" then -- 1010
		return self:drawHistory( -- 1013
			frame, -- 1013
			uiDraw, -- 1013
			uiInkDraw, -- 1013
			uiArt, -- 1013
			uiGlow, -- 1013
			texts, -- 1013
			w, -- 1013
			h -- 1013
		) -- 1013
	end -- 1013
	return self:drawControls( -- 1015
		dt, -- 1015
		frame, -- 1015
		uiDraw, -- 1015
		uiInkDraw, -- 1015
		uiArt, -- 1015
		uiGlow, -- 1015
		texts, -- 1015
		w, -- 1015
		h, -- 1015
		"返回标题", -- 1015
		true -- 1015
	) -- 1015
end -- 950
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 1024
	local safeDt = math.min( -- 1033
		0.1, -- 1033
		math.max(0, dt) -- 1033
	) -- 1033
	self.splashTime = self.splashTime + safeDt -- 1034
	local t = self.splashTime -- 1035
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 1037
	if wantSkip or t >= 4.65 then -- 1037
		self.splashTime = 0 -- 1039
		if wantSkip then -- 1039
			self.splashGuardT = 0.18 -- 1041
		end -- 1041
		return {type = "splashDone"} -- 1043
	end -- 1043
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 1046
	local bgR = t < 2.2 and 13 or 11 -- 1047
	local bgG = t < 2.2 and 16 or 13 -- 1048
	local bgB = t < 2.2 and 24 or 19 -- 1049
	uiDraw:drawRect( -- 1050
		Rect(0, 0, w, h), -- 1050
		Color( -- 1050
			bgR, -- 1050
			bgG, -- 1050
			bgB, -- 1050
			math.floor(255 * fadeOutCurtain + 0.5) -- 1050
		) -- 1050
	) -- 1050
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 1052
		if localT <= 0 or localT >= endT then -- 1052
			return 0 -- 1053
		end -- 1053
		if localT < fadeIn then -- 1053
			local u = localT / fadeIn -- 1055
			return u * u * (3 - 2 * u) -- 1056
		end -- 1056
		if localT <= holdEnd then -- 1056
			return 1 -- 1058
		end -- 1058
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 1059
		return 1 - u * u * (3 - 2 * u) -- 1060
	end -- 1052
	if t < 2.2 then -- 1052
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 1064
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 1065
		local logoH = math.min(384, h * 0.54) * scaleBreath -- 1066
		if not uiArt:tryPlace( -- 1066
			"brand_team_logo", -- 1067
			"splash_team_logo", -- 1067
			w * 0.5, -- 1067
			h * 0.54, -- 1067
			logoH * 2, -- 1067
			logoH, -- 1067
			{opacity = alpha, layer = 2} -- 1067
		) then -- 1067
			texts:put( -- 1068
				"banner", -- 1068
				"OUTSIDER", -- 1068
				w * 0.5, -- 1068
				h * 0.52, -- 1068
				toColor(PALETTE.textBright), -- 1068
				0.5, -- 1068
				0.5, -- 1068
				"Center", -- 1068
				6, -- 1068
				alpha, -- 1068
				0 -- 1068
			) -- 1068
		end -- 1068
		texts:put( -- 1070
			"xs", -- 1070
			"Powered by Dora SSR", -- 1070
			w * 0.5, -- 1070
			58 + frame.safe.bottom * 0.4, -- 1070
			toColor(PALETTE.textDim), -- 1070
			0.5, -- 1070
			0.5, -- 1070
			"Center", -- 1070
			1.8, -- 1070
			alpha * 0.62, -- 1070
			0 -- 1070
		) -- 1070
	elseif t < 4.25 then -- 1070
		local localT = t - 2.2 -- 1072
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 1073
		local sway = math.sin(localT * 1.1) * 8 -- 1074
		drawMistCurve( -- 1075
			uiArt, -- 1075
			"splash_game_mist", -- 1075
			w * 0.5 + sway, -- 1075
			h * 0.46, -- 1075
			560, -- 1075
			110, -- 1075
			PALETTE.jadeMist, -- 1075
			0.16 * alpha, -- 1075
			1 -- 1075
		) -- 1075
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 1076
		local logoH = math.min(310, h * 0.44) * scaleBreath -- 1077
		if not uiArt:tryPlace( -- 1077
			"brand_game_logo_h", -- 1078
			"splash_game_logo", -- 1078
			w * 0.5, -- 1078
			h * 0.52, -- 1078
			logoH * 2.4, -- 1078
			logoH, -- 1078
			{opacity = alpha, layer = 2} -- 1078
		) then -- 1078
			texts:put( -- 1079
				"title", -- 1079
				"向西守望", -- 1079
				w * 0.5, -- 1079
				h * 0.52, -- 1079
				toColor(PALETTE.textBright), -- 1079
				0.5, -- 1079
				0.5, -- 1079
				"Center", -- 1079
				8, -- 1079
				alpha, -- 1079
				0 -- 1079
			) -- 1079
		end -- 1079
	end -- 1079
	if t >= 0.35 and t < 4.15 then -- 1079
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 1084
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 1085
		texts:put( -- 1086
			"xs", -- 1086
			skipText, -- 1086
			w - 48 - frame.safe.right * 0.6, -- 1086
			36 + frame.safe.bottom * 0.4, -- 1086
			toColor(PALETTE.textDim), -- 1086
			1, -- 1086
			0.5, -- 1086
			"Right", -- 1086
			1.4, -- 1086
			hintA, -- 1086
			0 -- 1086
		) -- 1086
	end -- 1086
	return {type = "none"} -- 1089
end -- 1024
function MenuRenderer.prototype.drawTitle(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1092
	fillHGradRect( -- 1103
		uiDraw, -- 1103
		0, -- 1103
		0, -- 1103
		w * 0.22 + frame.safe.left * 0.5, -- 1103
		h, -- 1103
		Color(9, 11, 18, 192), -- 1103
		Color(9, 11, 18, 116) -- 1103
	) -- 1103
	fillHGradRect( -- 1104
		uiDraw, -- 1104
		w * 0.22 + frame.safe.left * 0.5, -- 1104
		0, -- 1104
		w * 0.28, -- 1104
		h, -- 1104
		Color(9, 11, 18, 116), -- 1104
		Color(9, 11, 18, 0) -- 1104
	) -- 1104
	fillVGradRect( -- 1105
		uiDraw, -- 1105
		0, -- 1105
		0, -- 1105
		w, -- 1105
		78, -- 1105
		Color(8, 10, 16, 138), -- 1105
		Color(8, 10, 16, 0) -- 1105
	) -- 1105
	local extraH = math.max(0, h - 720) -- 1107
	local titleX = 148 + frame.safe.left * 0.6 -- 1108
	local topY = h - 104 - frame.safe.top * 0.4 -- 1109
	local charStep = 66 -- 1110
	local sway = math.sin(self.time * 0.7) * 5 -- 1111
	drawMistCurve( -- 1112
		uiArt, -- 1112
		"title_mist_wisp", -- 1112
		titleX + 86 + sway, -- 1112
		topY - 122, -- 1112
		340, -- 1112
		82, -- 1112
		PALETTE.jadeMist, -- 1112
		0.2, -- 1112
		-1 -- 1112
	) -- 1112
	uiArt:tryPlace( -- 1113
		"ink_petal_mist", -- 1113
		"title_petals", -- 1113
		titleX + 12, -- 1113
		topY - 102, -- 1113
		230, -- 1113
		210, -- 1113
		{ -- 1113
			color = toColor(PALETTE.inkMist), -- 1114
			opacity = 0.4, -- 1114
			layer = -1 -- 1114
		} -- 1114
	) -- 1114
	local placedBrandTitle = uiArt:tryPlace( -- 1118
		"brand_game_logo_v", -- 1118
		"title_brand_v", -- 1118
		titleX + 22, -- 1118
		topY - 106, -- 1118
		240, -- 1118
		304, -- 1118
		{opacity = 0.98, layer = 3} -- 1118
	) -- 1118
	if not placedBrandTitle then -- 1118
		uiArt:tryPlace( -- 1122
			"ink_vstream", -- 1122
			"title_vstream", -- 1122
			titleX - 48, -- 1122
			topY - 100, -- 1122
			34, -- 1122
			290, -- 1122
			{ -- 1122
				color = toColor(PALETTE.silkDim), -- 1123
				opacity = 0.48, -- 1123
				layer = 1 -- 1123
			} -- 1123
		) -- 1123
		local c = 0 -- 1125
		do -- 1125
			c = 0 -- 1126
			while c < #VERTICAL_TITLE do -- 1126
				texts:put( -- 1127
					"title", -- 1128
					VERTICAL_TITLE[c + 1], -- 1129
					titleX, -- 1130
					topY - c * charStep, -- 1131
					toColor(PALETTE.textBright), -- 1132
					0.5, -- 1133
					0.5, -- 1134
					"Center", -- 1135
					0, -- 1136
					0.98, -- 1137
					0.1, -- 1138
					Color(8, 10, 16, 210) -- 1139
				) -- 1139
				c = c + 1 -- 1126
			end -- 1126
		end -- 1126
		drawLoneSeal( -- 1142
			uiInkDraw, -- 1143
			uiArt, -- 1144
			texts, -- 1145
			"title_lone_seal", -- 1146
			titleX + 46, -- 1147
			topY - 3 * charStep + 8, -- 1148
			26, -- 1149
			52, -- 1150
			"守", -- 1151
			"望", -- 1152
			PALETTE.sealRed, -- 1153
			PALETTE.sealText, -- 1154
			0.94, -- 1155
			4 -- 1156
		) -- 1156
	end -- 1156
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 1161
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 1162
	local poemStep = 22 -- 1163
	local p = 0 -- 1164
	do -- 1164
		p = 0 -- 1165
		while p < #EPIGRAPH_RIGHT do -- 1165
			local ch = EPIGRAPH_RIGHT[p + 1] -- 1166
			if ch ~= "" then -- 1166
				texts:put( -- 1168
					"xs", -- 1168
					ch, -- 1168
					colRightX, -- 1168
					topY - 22 - p * poemStep, -- 1168
					toColor(PALETTE.textMid), -- 1168
					0.5, -- 1168
					0.5, -- 1168
					"Center", -- 1168
					0, -- 1168
					0.86, -- 1168
					0.08 -- 1168
				) -- 1168
			end -- 1168
			p = p + 1 -- 1165
		end -- 1165
	end -- 1165
	do -- 1165
		p = 0 -- 1171
		while p < #EPIGRAPH_LEFT do -- 1171
			texts:put( -- 1172
				"xs", -- 1172
				EPIGRAPH_LEFT[p + 1], -- 1172
				colLeftX, -- 1172
				topY - 68 - p * poemStep, -- 1172
				toColor(PALETTE.amberCore), -- 1172
				0.5, -- 1172
				0.5, -- 1172
				"Center", -- 1172
				0, -- 1172
				0.9, -- 1172
				0.08 -- 1172
			) -- 1172
			p = p + 1 -- 1171
		end -- 1171
	end -- 1171
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1176
		TITLE_ITEMS, -- 1178
		function(____, it) return it.id ~= "quit" end -- 1178
	) -- 1178
	local items = self.hasSession and ({ -- 1179
		{id = "continue", zh = "继续游戏"}, -- 1180
		table.unpack(baseItems) -- 1180
	}) or baseItems -- 1180
	if self.selected >= #items then -- 1180
		self.selected = 0 -- 1183
	end -- 1183
	local denseTitle = #items >= 6 -- 1185
	local veryDenseTitle = #items >= 7 -- 1186
	local menuX = 112 + frame.safe.left * 0.6 -- 1187
	local btnW = 280 -- 1188
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 1189
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 1190
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 1191
	local boxes = {} -- 1192
	local i = 0 -- 1193
	do -- 1193
		i = 0 -- 1194
		while i < #items do -- 1194
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 1195
			i = i + 1 -- 1194
		end -- 1194
	end -- 1194
	if not self.titleConfirmNewGame then -- 1194
		local prevTitleSel = self.selected -- 1199
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1200
		if self.selected ~= prevTitleSel then -- 1200
			self:emitSound("hover") -- 1202
		end -- 1202
	end -- 1202
	do -- 1202
		i = 0 -- 1206
		while i < #items do -- 1206
			local by = boxes[i + 1].y -- 1207
			local active = not self.titleConfirmNewGame and self.selected == i -- 1208
			local cy = by + btnH * 0.5 -- 1209
			local shiftX = active and 10 or 0 -- 1210
			if active then -- 1210
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1213
				drawSilkRibbon( -- 1214
					uiDraw, -- 1214
					uiArt, -- 1214
					"title_rib_red_" .. tostring(i), -- 1214
					menuX + 124, -- 1214
					cy, -- 1214
					290, -- 1214
					btnH, -- 1214
					PALETTE.rougeSoft, -- 1214
					0.52 * breathe, -- 1214
					0 -- 1214
				) -- 1214
				drawHairline( -- 1215
					uiInkDraw, -- 1215
					uiArt, -- 1215
					"title_rib_line_" .. tostring(i), -- 1215
					menuX + 114, -- 1215
					by + 4, -- 1215
					230, -- 1215
					PALETTE.silkLine, -- 1215
					0.42 * breathe, -- 1215
					false, -- 1215
					2 -- 1215
				) -- 1215
				drawBlossomDot( -- 1216
					uiInkDraw, -- 1216
					uiArt, -- 1216
					"title_dot_" .. tostring(i), -- 1216
					menuX + 14, -- 1216
					cy, -- 1216
					15, -- 1216
					PALETTE.rouge, -- 1216
					0.96, -- 1216
					4 -- 1216
				) -- 1216
				fillRadialGlow( -- 1217
					uiGlow, -- 1217
					menuX + 14, -- 1217
					cy, -- 1217
					22, -- 1217
					16, -- 1217
					toColor(PALETTE.rouge, 28 * breathe), -- 1217
					Color(182, 58, 56, 0), -- 1217
					10 -- 1217
				) -- 1217
			else -- 1217
				drawBlossomDot( -- 1219
					uiInkDraw, -- 1219
					uiArt, -- 1219
					"title_dot_" .. tostring(i), -- 1219
					menuX + 14, -- 1219
					cy, -- 1219
					8, -- 1219
					PALETTE.silkDim, -- 1219
					0.4, -- 1219
					3 -- 1219
				) -- 1219
			end -- 1219
			texts:put( -- 1222
				veryDenseTitle and "sm" or "md", -- 1223
				items[i + 1].zh, -- 1224
				menuX + 34 + shiftX, -- 1225
				cy, -- 1226
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1227
				0, -- 1228
				0.5, -- 1229
				"Left", -- 1230
				active and 4 or 2.6, -- 1231
				active and 1 or 0.88, -- 1232
				0.1 -- 1233
			) -- 1233
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1233
				texts:put( -- 1236
					"xs", -- 1237
					"· " .. self.sessionLabel, -- 1238
					menuX + 168 + shiftX, -- 1239
					cy, -- 1240
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1241
					0, -- 1242
					0.5, -- 1243
					"Left", -- 1244
					1.2, -- 1245
					active and 0.92 or 0.72, -- 1246
					0.08 -- 1247
				) -- 1247
			end -- 1247
			i = i + 1 -- 1206
		end -- 1206
	end -- 1206
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1252
	texts:put( -- 1253
		"xs", -- 1253
		titleHint, -- 1253
		menuX + 12, -- 1253
		34 + frame.safe.bottom * 0.45, -- 1253
		toColor(PALETTE.textDim), -- 1253
		0, -- 1253
		0.5, -- 1253
		"Left", -- 1253
		1.4, -- 1253
		0.88, -- 1253
		0.08 -- 1253
	) -- 1253
	local badgeRight = w - frame.safe.right * 0.5 -- 1256
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 1257
	fillHGradRect( -- 1258
		uiDraw, -- 1258
		badgeRight - 270, -- 1258
		0, -- 1258
		270 + frame.safe.right * 0.5, -- 1258
		86, -- 1258
		Color(8, 10, 16, 0), -- 1258
		Color(8, 10, 16, 204) -- 1258
	) -- 1258
	uiArt:tryPlace( -- 1259
		"brand_team_badge", -- 1259
		"title_team_badge", -- 1259
		badgeRight - 118, -- 1259
		badgeY, -- 1259
		168, -- 1259
		54, -- 1259
		{opacity = 0.95, layer = 3} -- 1259
	) -- 1259
	if self.titleConfirmNewGame then -- 1259
		local dlgRes = self:drawConfirmDialog( -- 1264
			frame, -- 1265
			uiDraw, -- 1266
			uiInkDraw, -- 1267
			uiArt, -- 1268
			texts, -- 1269
			w, -- 1270
			h, -- 1271
			"开启新旅程", -- 1272
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 1273
			"确认开始", -- 1274
			"取消返回", -- 1275
			self.titleConfirmSel, -- 1276
			function(sel) -- 1277
				self.titleConfirmSel = sel -- 1278
			end -- 1277
		) -- 1277
		if dlgRes == "confirm" then -- 1277
			self.titleConfirmNewGame = false -- 1282
			self:emitSound("start") -- 1283
			self:resetInput() -- 1284
			return {type = "start"} -- 1285
		end -- 1285
		if dlgRes == "cancel" then -- 1285
			self.titleConfirmNewGame = false -- 1288
			self:emitSound("back") -- 1289
			self:resetInput() -- 1290
		end -- 1290
		return {type = "none"} -- 1292
	end -- 1292
	if self.titleTutorialPrompt then -- 1292
		return self:drawFirstStartTutorialPrompt( -- 1296
			frame, -- 1296
			input, -- 1296
			uiDraw, -- 1296
			uiInkDraw, -- 1296
			uiArt, -- 1296
			uiGlow, -- 1296
			texts, -- 1296
			w, -- 1296
			h -- 1296
		) -- 1296
	end -- 1296
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1299
	if hit >= 0 or frame.keys.confirm then -- 1299
		local idx = hit >= 0 and hit or self.selected -- 1301
		local id = items[idx + 1].id -- 1302
		if id == "continue" then -- 1302
			self:emitSound("start") -- 1303
			return {type = "continue"} -- 1303
		end -- 1303
		if id == "start" then -- 1303
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1303
				self.titleConfirmNewGame = true -- 1306
				self.titleConfirmSel = 1 -- 1307
				self:emitSound("confirm") -- 1308
				self:resetInput() -- 1309
				return {type = "none"} -- 1310
			end -- 1310
			if #self.saveSlots > 0 and not input.settings.tutorialPrompted then -- 1310
				self.titleTutorialPrompt = true -- 1313
				self.titleTutorialSel = 0 -- 1314
				self:emitSound("confirm") -- 1315
				self:resetInput() -- 1316
				return {type = "none"} -- 1317
			end -- 1317
			self:emitSound("start") -- 1319
			return {type = "start"} -- 1320
		end -- 1320
		if id == "chapters" then -- 1320
			self:emitSound("confirm") -- 1322
			return {type = "openChapters"} -- 1322
		end -- 1322
		if id == "saves" then -- 1322
			self:openSaves(false) -- 1324
			self:emitSound("confirm") -- 1325
			return {type = "openSaves"} -- 1326
		end -- 1326
		if id == "settings" then -- 1326
			self:openSettings() -- 1329
			self:emitSound("confirm") -- 1330
			return {type = "openSettings"} -- 1331
		end -- 1331
		if id == "quit" then -- 1331
			self:emitSound("back") -- 1333
			return {type = "quit"} -- 1333
		end -- 1333
		self.tutorialBook:reset(frame.mode) -- 1334
		self.controlsTab = self.tutorialBook.modeTab -- 1335
		self.controlsTabManual = false -- 1336
		self:emitSound("confirm") -- 1337
		return {type = "openControls"} -- 1338
	end -- 1338
	return {type = "none"} -- 1340
end -- 1092
function MenuRenderer.prototype.drawFirstStartTutorialPrompt(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1344
	if frame.back or frame.rightClick then -- 1344
		self.titleTutorialPrompt = false -- 1356
		self:emitSound("back") -- 1357
		self:resetInput() -- 1358
		return {type = "none"} -- 1359
	end -- 1359
	local dlgW = math.min(620, w - 96) -- 1361
	local dlgH = 278 -- 1362
	local dlgX = (w - dlgW) * 0.5 -- 1363
	local dlgY = (h - dlgH) * 0.5 -- 1364
	local btnW = dlgW - 88 -- 1365
	local btnH = 40 -- 1366
	local btnGap = 10 -- 1367
	local btnX = dlgX + 44 -- 1368
	local firstBtnY = dlgY + 124 -- 1369
	local boxes = { -- 1370
		Rect(btnX, firstBtnY, btnW, btnH), -- 1371
		Rect(btnX, firstBtnY - (btnH + btnGap), btnW, btnH), -- 1372
		Rect(btnX, firstBtnY - (btnH + btnGap) * 2, btnW, btnH) -- 1373
	} -- 1373
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1376
	local cur = self.titleTutorialSel -- 1377
	if frame.click and hit >= 0 then -- 1377
		cur = hit -- 1379
	elseif frame.keys.up or frame.keys.left or frame.wheelY > 0.25 then -- 1379
		cur = (cur + 2) % 3 -- 1381
	elseif frame.keys.down or frame.keys.right or frame.wheelY < -0.25 then -- 1381
		cur = (cur + 1) % 3 -- 1383
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1383
		cur = hit -- 1385
	end -- 1385
	if cur ~= self.titleTutorialSel then -- 1385
		self.titleTutorialSel = cur -- 1388
		self:emitSound("hover") -- 1389
	end -- 1389
	uiDraw:drawRect( -- 1392
		Rect(0, 0, w, h), -- 1392
		Color(6, 8, 14, 194) -- 1392
	) -- 1392
	uiDraw:drawRect( -- 1393
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1393
		Color(14, 18, 28, 246) -- 1393
	) -- 1393
	drawFiligreeCorners( -- 1394
		uiInkDraw, -- 1394
		uiArt, -- 1394
		"tut_prompt_frame", -- 1394
		dlgX, -- 1394
		dlgY, -- 1394
		dlgW, -- 1394
		dlgH, -- 1394
		PALETTE.amberCore, -- 1394
		0.85, -- 1394
		28, -- 1394
		true, -- 1394
		5 -- 1394
	) -- 1394
	texts:put( -- 1395
		"lg", -- 1395
		"初次启程 · 先熟悉操控与玩法？", -- 1395
		w * 0.5, -- 1395
		dlgY + dlgH - 38, -- 1395
		toColor(PALETTE.textBright), -- 1395
		0.5, -- 1395
		0.5, -- 1395
		"Center", -- 1395
		2.2, -- 1395
		0.98, -- 1395
		0.1 -- 1395
	) -- 1395
	drawHairline( -- 1396
		uiInkDraw, -- 1396
		uiArt, -- 1396
		"tut_prompt_div", -- 1396
		w * 0.5, -- 1396
		dlgY + dlgH - 64, -- 1396
		dlgW - 88, -- 1396
		PALETTE.silkDim, -- 1396
		0.58, -- 1396
		true, -- 1396
		4 -- 1396
	) -- 1396
	texts:put( -- 1397
		"xs", -- 1397
		"演练约需 1 分钟，独立于正篇不留档；后续随时可从标题页「新手教程」再次进入。", -- 1397
		w * 0.5, -- 1397
		dlgY + dlgH - 86, -- 1397
		toColor(PALETTE.textMid), -- 1397
		0.5, -- 1397
		0.5, -- 1397
		"Center", -- 1397
		0.5, -- 1397
		0.92, -- 1397
		0.08 -- 1397
	) -- 1397
	local options = {{label = "进入新手演练（精简 4 节 · 推荐）", accent = PALETTE.rouge, primary = true}, {label = "先看 5 页图文指南", accent = PALETTE.amberCore}, {label = "直接进入正篇", accent = PALETTE.silkLine}} -- 1399
	local bi = 0 -- 1404
	do -- 1404
		bi = 0 -- 1405
		while bi < 3 do -- 1405
			local bx = boxes[bi + 1] -- 1406
			local opt = options[bi + 1] -- 1407
			local isSel = cur == bi -- 1408
			if isSel and opt.primary then -- 1408
				fillRadialGlow( -- 1410
					uiGlow, -- 1410
					bx.x + bx.width * 0.5, -- 1410
					bx.y + bx.height * 0.5, -- 1410
					bx.width * 0.48, -- 1410
					28, -- 1410
					toColor(PALETTE.rouge, 52), -- 1410
					Color(182, 58, 56, 0), -- 1410
					12 -- 1410
				) -- 1410
			end -- 1410
			local fillCol = isSel and (opt.primary and toColor(PALETTE.rougeSoft, 210) or Color(28, 36, 52, 224)) or Color(18, 22, 32, 175) -- 1412
			uiInkDraw:drawRect( -- 1415
				bx, -- 1415
				fillCol, -- 1415
				isSel and 1.3 or 0.85, -- 1415
				toColor(isSel and opt.accent or PALETTE.silkDim, isSel and 235 or 140) -- 1415
			) -- 1415
			texts:put( -- 1416
				"sm", -- 1417
				opt.label, -- 1418
				bx.x + bx.width * 0.5, -- 1419
				bx.y + bx.height * 0.5, -- 1420
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 1421
				0.5, -- 1422
				0.5, -- 1423
				"Center", -- 1424
				1.4, -- 1425
				isSel and 1 or 0.86, -- 1426
				0.08 -- 1427
			) -- 1427
			bi = bi + 1 -- 1405
		end -- 1405
	end -- 1405
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1405
		self.titleTutorialPrompt = false -- 1432
		input.settings.tutorialPrompted = true -- 1433
		saveControlSettings(input.settings) -- 1434
		self:resetInput() -- 1435
		if cur == 0 then -- 1435
			self:emitSound("start") -- 1437
			return {type = "startTutorial"} -- 1438
		end -- 1438
		if cur == 1 then -- 1438
			self.tutorialBook:reset(frame.mode) -- 1441
			self.controlsTab = self.tutorialBook.modeTab -- 1442
			self.controlsTabManual = false -- 1443
			self:emitSound("confirm") -- 1444
			return {type = "openControls"} -- 1445
		end -- 1445
		self:emitSound("start") -- 1447
		return {type = "start"} -- 1448
	end -- 1448
	return {type = "none"} -- 1450
end -- 1344
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected) -- 1454
	if frame.back or frame.rightClick then -- 1454
		return "cancel" -- 1470
	end -- 1470
	local dlgW = math.min(540, w - 120) -- 1472
	local dlgH = 224 -- 1473
	local dlgX = (w - dlgW) * 0.5 -- 1474
	local dlgY = (h - dlgH) * 0.5 -- 1475
	local btnW = 166 -- 1476
	local btnH = 40 -- 1477
	local btnGap = 28 -- 1478
	local btnY = dlgY + 28 -- 1479
	local btn0X = w * 0.5 - btnW - btnGap * 0.5 -- 1480
	local btn1X = w * 0.5 + btnGap * 0.5 -- 1481
	local boxes = { -- 1482
		Rect(btn0X, btnY, btnW, btnH), -- 1482
		Rect(btn1X, btnY, btnW, btnH) -- 1482
	} -- 1482
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1484
	local cur = selected -- 1485
	if frame.click and hit >= 0 then -- 1485
		cur = hit -- 1487
	elseif frame.keys.left or frame.keys.up then -- 1487
		cur = 0 -- 1489
	elseif frame.keys.right or frame.keys.down then -- 1489
		cur = 1 -- 1491
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1491
		cur = hit -- 1493
	end -- 1493
	if cur ~= selected then -- 1493
		setSelected(cur) -- 1496
		self:emitSound("hover") -- 1497
	end -- 1497
	uiDraw:drawRect( -- 1500
		Rect(0, 0, w, h), -- 1500
		Color(6, 8, 14, 186) -- 1500
	) -- 1500
	uiDraw:drawRect( -- 1501
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1501
		Color(14, 17, 26, 244) -- 1501
	) -- 1501
	drawFiligreeCorners( -- 1502
		uiInkDraw, -- 1502
		uiArt, -- 1502
		"confirm_dlg_frame", -- 1502
		dlgX, -- 1502
		dlgY, -- 1502
		dlgW, -- 1502
		dlgH, -- 1502
		PALETTE.silkLine, -- 1502
		0.85, -- 1502
		28, -- 1502
		true, -- 1502
		5 -- 1502
	) -- 1502
	texts:put( -- 1503
		"lg", -- 1503
		heading, -- 1503
		w * 0.5, -- 1503
		dlgY + dlgH - 44, -- 1503
		toColor(PALETTE.textBright), -- 1503
		0.5, -- 1503
		0.5, -- 1503
		"Center", -- 1503
		3, -- 1503
		0.98, -- 1503
		0.1 -- 1503
	) -- 1503
	drawHairline( -- 1504
		uiInkDraw, -- 1504
		uiArt, -- 1504
		"confirm_dlg_div", -- 1504
		w * 0.5, -- 1504
		dlgY + dlgH - 72, -- 1504
		dlgW - 84, -- 1504
		PALETTE.silkDim, -- 1504
		0.56, -- 1504
		true, -- 1504
		4 -- 1504
	) -- 1504
	texts:put( -- 1505
		"sm", -- 1505
		message, -- 1505
		w * 0.5, -- 1505
		dlgY + dlgH - 110, -- 1505
		toColor(PALETTE.textMid), -- 1505
		0.5, -- 1505
		0.5, -- 1505
		"Center", -- 1505
		0.8, -- 1505
		0.94, -- 1505
		0.08 -- 1505
	) -- 1505
	local labels = {confirmLabel, cancelLabel} -- 1507
	local bi = 0 -- 1508
	do -- 1508
		bi = 0 -- 1509
		while bi < 2 do -- 1509
			local bx = boxes[bi + 1] -- 1510
			local isSel = cur == bi -- 1511
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 1512
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1515
			uiInkDraw:drawRect( -- 1518
				bx, -- 1518
				fillCol, -- 1518
				1.1, -- 1518
				toColor(borderCol, isSel and 235 or 145) -- 1518
			) -- 1518
			texts:put( -- 1519
				"sm", -- 1520
				labels[bi + 1], -- 1521
				bx.x + bx.width * 0.5, -- 1522
				bx.y + bx.height * 0.5, -- 1523
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 1524
				0.5, -- 1525
				0.5, -- 1526
				"Center", -- 1527
				2, -- 1528
				isSel and 1 or 0.84, -- 1529
				0.08 -- 1530
			) -- 1530
			bi = bi + 1 -- 1509
		end -- 1509
	end -- 1509
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1509
		return cur == 0 and "confirm" or "cancel" -- 1535
	end -- 1535
	return "none" -- 1537
end -- 1454
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 1540
	local label = "仍要返回标题" -- 1544
	if action.type == "quit" then -- 1544
		label = "仍要退出" -- 1545
	end -- 1545
	if action.type == "jump" then -- 1545
		label = "仍要进入章节" -- 1546
	end -- 1546
	local decision = self:drawConfirmDialog( -- 1547
		frame, -- 1548
		uiDraw, -- 1548
		uiInkDraw, -- 1548
		uiArt, -- 1548
		texts, -- 1548
		w, -- 1548
		h, -- 1548
		"自动存档失败", -- 1549
		"现在离开会丢失上次存档后的进度。", -- 1549
		label, -- 1549
		"留在游戏", -- 1549
		self.unsavedExitSel, -- 1550
		function(sel) -- 1550
			self.unsavedExitSel = sel -- 1550
		end -- 1550
	) -- 1550
	if decision ~= "none" then -- 1550
		self.unsavedExit = nil -- 1553
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 1554
		self:resetInput() -- 1555
	end -- 1555
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 1557
end -- 1540
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 1561
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 1573
	if #self.saveSlots == 0 then -- 1573
		self:refreshSaveSlots() -- 1575
	end -- 1575
	local slots = self.saveSlots -- 1577
	if self.saveSelected >= #slots then -- 1577
		self.saveSelected = 0 -- 1579
	end -- 1579
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 1579
		self:emitSound("back") -- 1583
		return backAction -- 1584
	end -- 1584
	uiDraw:drawRect( -- 1587
		Rect(0, 0, w, h), -- 1587
		Color(10, 12, 19, 208) -- 1587
	) -- 1587
	local target = getActiveTarget() -- 1589
	local ____opt_6 = getReleaseConfig() -- 1589
	local isPortableSave = (____opt_6 and ____opt_6.saveLayout) == "portable" -- 1590
	local marginX = math.max( -- 1591
		96, -- 1591
		56 + math.max(frame.safe.left, frame.safe.right) -- 1591
	) -- 1591
	local topHeadY = h - 58 - frame.safe.top * 0.35 -- 1592
	texts:put( -- 1593
		"lg", -- 1593
		fromPause and "存取档案" or "读取存档", -- 1593
		marginX, -- 1593
		topHeadY, -- 1593
		toColor(PALETTE.textBright), -- 1593
		0, -- 1593
		0.5, -- 1593
		"Left", -- 1593
		4, -- 1593
		0.98, -- 1593
		0.1 -- 1593
	) -- 1593
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or (isPortableSave and "便携目录 saves/ · 支持自动存档与三处独立槽位" or "本机存档 · 支持自动存档与三处独立槽位") -- 1594
	texts:put( -- 1599
		"xs", -- 1599
		subDesc, -- 1599
		marginX + 168, -- 1599
		topHeadY - 2, -- 1599
		toColor(PALETTE.amberCore), -- 1599
		0, -- 1599
		0.5, -- 1599
		"Left", -- 1599
		1.2, -- 1599
		0.86, -- 1599
		0.08 -- 1599
	) -- 1599
	drawHairline( -- 1600
		uiInkDraw, -- 1600
		uiArt, -- 1600
		"saves_top_line", -- 1600
		w * 0.5, -- 1600
		topHeadY - 30, -- 1600
		w - marginX * 2, -- 1600
		PALETTE.silkDim, -- 1600
		0.6, -- 1600
		true, -- 1600
		2 -- 1600
	) -- 1600
	local panelW = math.min(880, w - marginX * 2) -- 1602
	local panelX = (w - panelW) * 0.5 -- 1603
	local cardH = 92 -- 1604
	local cardGap = 16 -- 1605
	local firstTop = topHeadY - 58 -- 1606
	local cardBoxes = {} -- 1607
	local i = 0 -- 1608
	do -- 1608
		i = 0 -- 1609
		while i < #slots do -- 1609
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 1610
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 1611
			i = i + 1 -- 1609
		end -- 1609
	end -- 1609
	local function actionsForSlot(slot) -- 1614
		local acts = {} -- 1615
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 1615
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 1617
		end -- 1617
		if slot.exists then -- 1617
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 1620
		end -- 1620
		if slot.status ~= "missing" then -- 1620
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 1623
		end -- 1623
		return acts -- 1625
	end -- 1614
	if self.saveConfirmKind == "" then -- 1614
		local prevSel = self.saveSelected -- 1629
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 1630
		if self.saveSelected ~= prevSel then -- 1630
			self.saveActionSelected = 0 -- 1632
			self:emitSound("hover") -- 1633
		end -- 1633
	end -- 1633
	local function slotTitleOf(id) -- 1637
		if id == "auto" then -- 1637
			return "自动存档" -- 1638
		end -- 1638
		if id == 1 then -- 1638
			return "档案一" -- 1639
		end -- 1639
		if id == 2 then -- 1639
			return "档案二" -- 1640
		end -- 1640
		return "档案三" -- 1641
	end -- 1637
	local activeActionBoxes = {} -- 1644
	local activeActions = {} -- 1645
	do -- 1645
		i = 0 -- 1647
		while i < #slots do -- 1647
			local slot = slots[i + 1] -- 1648
			local box = cardBoxes[i + 1] -- 1649
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 1650
			local acts = actionsForSlot(slot) -- 1651
			if self.saveSelected == i then -- 1651
				activeActions = acts -- 1653
				if self.saveActionSelected >= #acts then -- 1653
					self.saveActionSelected = 0 -- 1655
				end -- 1655
			end -- 1655
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 1659
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 1660
			uiInkDraw:drawRect( -- 1661
				box, -- 1661
				cardBg, -- 1661
				active and 1.3 or 0.8, -- 1661
				toColor(cardBorder, active and 225 or 120) -- 1661
			) -- 1661
			if active then -- 1661
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1663
				drawSilkRibbon( -- 1664
					uiDraw, -- 1664
					uiArt, -- 1664
					"save_rib_" .. tostring(i), -- 1664
					panelX + panelW * 0.5, -- 1664
					box.y + box.height * 0.5, -- 1664
					panelW + 10, -- 1664
					box.height - 6, -- 1664
					PALETTE.rougeSoft, -- 1664
					0.24 * breathe, -- 1664
					0 -- 1664
				) -- 1664
				drawBlossomDot( -- 1665
					uiInkDraw, -- 1665
					uiArt, -- 1665
					"save_dot_" .. tostring(i), -- 1665
					box.x + 22, -- 1665
					box.y + box.height - 28, -- 1665
					13, -- 1665
					PALETTE.rouge, -- 1665
					0.96, -- 1665
					4 -- 1665
				) -- 1665
				fillRadialGlow( -- 1666
					uiGlow, -- 1666
					box.x + 22, -- 1666
					box.y + box.height - 28, -- 1666
					18, -- 1666
					14, -- 1666
					toColor(PALETTE.rouge, 24 * breathe), -- 1666
					Color(182, 58, 56, 0), -- 1666
					10 -- 1666
				) -- 1666
			else -- 1666
				drawBlossomDot( -- 1668
					uiInkDraw, -- 1668
					uiArt, -- 1668
					"save_dot_" .. tostring(i), -- 1668
					box.x + 22, -- 1668
					box.y + box.height - 28, -- 1668
					7, -- 1668
					PALETTE.silkDim, -- 1668
					0.48, -- 1668
					3 -- 1668
				) -- 1668
			end -- 1668
			local titleX = box.x + 44 -- 1671
			local titleY = box.y + box.height - 28 -- 1672
			texts:put( -- 1673
				"md", -- 1673
				slotTitleOf(slot.id), -- 1673
				titleX, -- 1673
				titleY, -- 1673
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1673
				0, -- 1673
				0.5, -- 1673
				"Left", -- 1673
				2.2, -- 1673
				active and 1 or 0.88, -- 1673
				0.08 -- 1673
			) -- 1673
			if slot.exists then -- 1673
				local rt = themeOf(slot.roomKey) -- 1676
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 1677
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 1678
				texts:put( -- 1679
					"sm", -- 1679
					chapTag, -- 1679
					titleX + 118, -- 1679
					titleY, -- 1679
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 1679
					0, -- 1679
					0.5, -- 1679
					"Left", -- 1679
					1.4, -- 1679
					0.94, -- 1679
					0.08 -- 1679
				) -- 1679
				local parts = {} -- 1681
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 1682
				local dur = formatPlayDuration(slot.playSeconds) -- 1683
				if dur ~= "" then -- 1683
					parts[#parts + 1] = "时长 " .. dur -- 1685
				end -- 1685
				local savedStr = formatSavedAt(slot.savedAt) -- 1687
				if savedStr ~= "" then -- 1687
					parts[#parts + 1] = "保存于 " .. savedStr -- 1689
				end -- 1689
				if slot.recovered then -- 1689
					parts[#parts + 1] = "备份恢复" -- 1692
				end -- 1692
				texts:put( -- 1694
					"xs", -- 1694
					table.concat(parts, "   ·   "), -- 1694
					titleX, -- 1694
					box.y + 26, -- 1694
					toColor(PALETTE.textDim), -- 1694
					0, -- 1694
					0.5, -- 1694
					"Left", -- 1694
					0.8, -- 1694
					0.88, -- 1694
					0.08 -- 1694
				) -- 1694
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 1694
				texts:put( -- 1696
					"sm", -- 1696
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 1696
					titleX + 118, -- 1696
					titleY, -- 1696
					toColor(PALETTE.rouge), -- 1696
					0, -- 1696
					0.5, -- 1696
					"Left", -- 1696
					1.4, -- 1696
					0.94, -- 1696
					0.08 -- 1696
				) -- 1696
				texts:put( -- 1697
					"xs", -- 1697
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 1697
					titleX, -- 1697
					box.y + 26, -- 1697
					toColor(PALETTE.textDim), -- 1697
					0, -- 1697
					0.5, -- 1697
					"Left", -- 1697
					0.8, -- 1697
					0.82, -- 1697
					0.08 -- 1697
				) -- 1697
			else -- 1697
				texts:put( -- 1699
					"sm", -- 1699
					"空档", -- 1699
					titleX + 118, -- 1699
					titleY, -- 1699
					toColor(PALETTE.textDim), -- 1699
					0, -- 1699
					0.5, -- 1699
					"Left", -- 1699
					1.4, -- 1699
					0.72, -- 1699
					0.08 -- 1699
				) -- 1699
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and "轻触右侧「存入此档」保存当前进度" or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 或点右侧「存入此档」保存进度" or "按回车或点击右侧「存入此档」保存当前进度")) or "游玩中可在暂歇菜单手动保存") -- 1700
				texts:put( -- 1709
					"xs", -- 1709
					emptyTip, -- 1709
					titleX, -- 1709
					box.y + 26, -- 1709
					toColor(PALETTE.textDim), -- 1709
					0, -- 1709
					0.5, -- 1709
					"Left", -- 1709
					0.8, -- 1709
					0.7, -- 1709
					0.08 -- 1709
				) -- 1709
			end -- 1709
			local touchBtn = frame.mode == "touch" -- 1713
			local btnW = touchBtn and 102 or 88 -- 1714
			local btnH = touchBtn and 38 or 30 -- 1715
			local btnGap = touchBtn and 10 or 8 -- 1716
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 1717
			local actStartX = box.x + box.width - 18 - totalActW -- 1718
			local actY = box.y + (box.height - btnH) * 0.5 -- 1719
			local rowBtnBoxes = {} -- 1720
			local ai = 0 -- 1721
			do -- 1721
				ai = 0 -- 1722
				while ai < #acts do -- 1722
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH) -- 1723
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 1724
					local btnFocused = active and self.saveActionSelected == ai -- 1725
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 1726
					local highlight = btnFocused or btnHover -- 1727
					local isDel = acts[ai + 1].id == "delete" -- 1728
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 1729
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1732
					uiInkDraw:drawRect( -- 1735
						bx, -- 1735
						bg, -- 1735
						1, -- 1735
						toColor(bd, highlight and 235 or 135) -- 1735
					) -- 1735
					texts:put( -- 1736
						"xs", -- 1737
						acts[ai + 1].zh, -- 1738
						bx.x + bx.width * 0.5, -- 1739
						bx.y + bx.height * 0.5, -- 1740
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 1741
						0.5, -- 1742
						0.5, -- 1743
						"Center", -- 1744
						0.8, -- 1745
						highlight and 1 or 0.86, -- 1746
						0.08 -- 1747
					) -- 1747
					ai = ai + 1 -- 1722
				end -- 1722
			end -- 1722
			if self.saveSelected == i then -- 1722
				activeActionBoxes = rowBtnBoxes -- 1751
			end -- 1751
			i = i + 1 -- 1647
		end -- 1647
	end -- 1647
	local backX = marginX -- 1755
	local backY = 38 + frame.safe.bottom * 0.45 -- 1756
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 1757
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 1758
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 1759
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 1762
	drawSilkKeycap( -- 1763
		uiInkDraw, -- 1763
		texts, -- 1763
		backX, -- 1763
		backY + 4, -- 1763
		savesKeyW, -- 1763
		24, -- 1763
		savesBackKey, -- 1763
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1763
		0.92, -- 1763
		backHover -- 1763
	) -- 1763
	texts:put( -- 1764
		"sm", -- 1764
		fromPause and "返回暂停" or "返回标题", -- 1764
		backX + savesKeyW + 12, -- 1764
		backY + 16, -- 1764
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1764
		0, -- 1764
		0.5, -- 1764
		"Left", -- 1764
		1.8, -- 1764
		0.9, -- 1764
		0.08 -- 1764
	) -- 1764
	local savesRightHint = frame.mode == "touch" and "轻触槽位或右侧按钮操作" or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 1765
	texts:put( -- 1770
		"xs", -- 1770
		savesRightHint, -- 1770
		w - marginX, -- 1770
		backY + 16, -- 1770
		toColor(PALETTE.textDim), -- 1770
		1, -- 1770
		0.5, -- 1770
		"Right", -- 1770
		1.2, -- 1770
		0.78, -- 1770
		0.08 -- 1770
	) -- 1770
	if self.saveConfirmKind ~= "" then -- 1770
		local isDel = self.saveConfirmKind == "delete" -- 1773
		local dlgRes = self:drawConfirmDialog( -- 1774
			frame, -- 1775
			uiDraw, -- 1776
			uiInkDraw, -- 1777
			uiArt, -- 1778
			texts, -- 1779
			w, -- 1780
			h, -- 1781
			isDel and "删除存档" or "覆盖存档", -- 1782
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 1783
			isDel and "确认删除" or "确认覆盖", -- 1786
			"取消", -- 1787
			self.saveConfirmSel, -- 1788
			function(sel) -- 1789
				self.saveConfirmSel = sel -- 1790
			end -- 1789
		) -- 1789
		if dlgRes == "confirm" then -- 1789
			local kind = self.saveConfirmKind -- 1794
			local slotId = self.saveConfirmSlot -- 1795
			self.saveConfirmKind = "" -- 1796
			self:resetInput() -- 1797
			self:emitSound(kind == "delete" and "back" or "confirm") -- 1798
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 1799
		end -- 1799
		if dlgRes == "cancel" then -- 1799
			self.saveConfirmKind = "" -- 1802
			self:emitSound("back") -- 1803
			self:resetInput() -- 1804
		end -- 1804
		return {type = "none"} -- 1806
	end -- 1806
	if frame.click and backHover then -- 1806
		self:emitSound("back") -- 1810
		return backAction -- 1811
	end -- 1811
	if #activeActions > 0 then -- 1811
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 1815
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 1815
			self.saveActionSelected = hitAct -- 1817
			self:emitSound("hover") -- 1818
		end -- 1818
		if frame.keys.left then -- 1818
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 1821
			self:emitSound("hover") -- 1822
		elseif frame.keys.right then -- 1822
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 1824
			self:emitSound("hover") -- 1825
		end -- 1825
		local triggerIdx = -1 -- 1828
		if frame.click and hitAct >= 0 then -- 1828
			self.saveActionSelected = hitAct -- 1830
			triggerIdx = hitAct -- 1831
		elseif frame.keys.confirm then -- 1831
			triggerIdx = self.saveActionSelected -- 1833
		end -- 1833
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 1833
			local chosen = activeActions[triggerIdx + 1] -- 1837
			local slot = slots[self.saveSelected + 1] -- 1838
			if chosen.id == "load" then -- 1838
				self:emitSound("start") -- 1840
				self:resetInput() -- 1841
				return {type = "loadSlot", slot = slot.id} -- 1842
			end -- 1842
			if chosen.id == "save" then -- 1842
				if slot.status ~= "missing" then -- 1842
					self.saveConfirmKind = "overwrite" -- 1846
					self.saveConfirmSlot = slot.id -- 1847
					self.saveConfirmSel = 1 -- 1848
					self:emitSound("confirm") -- 1849
					self:resetInput() -- 1850
					return {type = "none"} -- 1851
				end -- 1851
				self:emitSound("confirm") -- 1853
				self:resetInput() -- 1854
				return {type = "saveSlot", slot = slot.id} -- 1855
			end -- 1855
			if chosen.id == "delete" then -- 1855
				self.saveConfirmKind = "delete" -- 1858
				self.saveConfirmSlot = slot.id -- 1859
				self.saveConfirmSel = 1 -- 1860
				self:emitSound("confirm") -- 1861
				self:resetInput() -- 1862
				return {type = "none"} -- 1863
			end -- 1863
		end -- 1863
	end -- 1863
	return {type = "none"} -- 1868
end -- 1561
function MenuRenderer.prototype.navigateChapter(self, cur, keys) -- 1871
	local entry = CHAPTERS[cur + 1] -- 1872
	if entry == nil then -- 1872
		return 0 -- 1874
	end -- 1874
	if keys.left then -- 1874
		if cur == COMMON_START then -- 1874
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 1874
				return MUSEUM_CHAPTER_IDX -- 1879
			end -- 1879
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 1881
		end -- 1881
		if cur == SOLDIER_START or cur == CHILD_START then -- 1881
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 1884
		end -- 1884
		if cur == MUSEUM_CHAPTER_IDX then -- 1884
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 1887
		end -- 1887
		return math.max(0, cur - 1) -- 1889
	end -- 1889
	if keys.right then -- 1889
		if cur == GATE_CHAPTER_IDX then -- 1889
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 1889
				return CHILD_START -- 1894
			end -- 1894
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 1896
		end -- 1896
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 1896
			self.lastEndingSelected = cur -- 1899
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 1900
		end -- 1900
		if cur == MUSEUM_CHAPTER_IDX then -- 1900
			return COMMON_START -- 1903
		end -- 1903
		return math.min(#CHAPTERS - 1, cur + 1) -- 1905
	end -- 1905
	if keys.down then -- 1905
		if entry.track == "common" then -- 1905
			local next = nearestOnTrack("soldier", entry.col) -- 1909
			return next >= 0 and next or cur -- 1910
		end -- 1910
		if entry.track == "soldier" then -- 1910
			local next = nearestOnTrack("child", entry.col) -- 1913
			return next >= 0 and next or cur -- 1914
		end -- 1914
		if entry.track == "extra" and CHILD_END_IDX >= 0 then -- 1914
			return CHILD_END_IDX -- 1917
		end -- 1917
		return cur -- 1919
	end -- 1919
	if keys.up then -- 1919
		if entry.track == "child" then -- 1919
			local next = nearestOnTrack("soldier", entry.col) -- 1923
			return next >= 0 and next or cur -- 1924
		end -- 1924
		if entry.track == "soldier" then -- 1924
			local next = nearestOnTrack("common", entry.col) -- 1927
			return next >= 0 and next or cur -- 1928
		end -- 1928
		if entry.track == "extra" and SOLDIER_END_IDX >= 0 then -- 1928
			return SOLDIER_END_IDX -- 1931
		end -- 1931
		return cur -- 1933
	end -- 1933
	return cur -- 1935
end -- 1871
function MenuRenderer.prototype.isSessionChapter(self, entry) -- 1938
	if not self.hasSession or self.sessionRoomKey == "" or entry.room.key ~= self.sessionRoomKey then -- 1938
		return false -- 1940
	end -- 1940
	if entry.route == nil then -- 1940
		return true -- 1943
	end -- 1943
	if self.sessionRoute == "" then -- 1943
		return entry.route == "child" -- 1946
	end -- 1946
	return entry.route == self.sessionRoute -- 1948
end -- 1938
function MenuRenderer.prototype.isEntryCleared(self, entry) -- 1951
	if entry.isMuseum then -- 1951
		return self.archiveMuseumSeen -- 1953
	end -- 1953
	if entry.isEnding and entry.route == "soldier" then -- 1953
		return self.archiveSoldierCleared -- 1956
	end -- 1956
	if entry.isEnding and entry.route == "child" then -- 1956
		return self.archiveChildCleared -- 1959
	end -- 1959
	return false -- 1961
end -- 1951
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1964
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 1974
	if frame.back or frame.rightClick then -- 1974
		self:emitSound("back") -- 1976
		return back -- 1977
	end -- 1977
	local layout = computeChapterLayout(w, h, frame.safe) -- 1980
	local stationBoxes = {} -- 1981
	local s = 0 -- 1982
	do -- 1982
		s = 0 -- 1983
		while s < #layout.stations do -- 1983
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 1984
			s = s + 1 -- 1983
		end -- 1983
	end -- 1983
	local prevSelected = self.chapterSelected -- 1987
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 1988
	local keys = frame.keys -- 1989
	if frame.click and hitStation >= 0 then -- 1989
		self.chapterSelected = hitStation -- 1991
	elseif keys.left or keys.right or keys.up or keys.down then -- 1991
		self.chapterSelected = self:navigateChapter(self.chapterSelected, keys) -- 1993
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 1993
		local step = frame.wheelY > 0.1 and -1 or 1 -- 1995
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1996
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 1996
		self.chapterSelected = hitStation -- 1998
	end -- 1998
	if self.chapterSelected ~= prevSelected then -- 1998
		self.museumLockFlash = 0 -- 2001
		local ____opt_8 = CHAPTERS[self.chapterSelected + 1] -- 2001
		if ____opt_8 and ____opt_8.isEnding then -- 2001
			self.lastEndingSelected = self.chapterSelected -- 2003
		end -- 2003
		self:emitSound("hover") -- 2005
	end -- 2005
	uiDraw:drawRect( -- 2008
		Rect(0, 0, w, h), -- 2008
		Color(10, 12, 19, 206) -- 2008
	) -- 2008
	local marginX = layout.marginX -- 2010
	local topHeadY = h - 54 - frame.safe.top * 0.35 -- 2011
	texts:put( -- 2012
		"banner", -- 2012
		"选择章节", -- 2012
		marginX, -- 2012
		topHeadY, -- 2012
		toColor(PALETTE.textBright), -- 2012
		0, -- 2012
		0.5, -- 2012
		"Left", -- 2012
		4.5, -- 2012
		0.96, -- 2012
		0.1 -- 2012
	) -- 2012
	local badgeW = 114 -- 2015
	local badgeH = 24 -- 2016
	local badgeGap = 10 -- 2017
	local badgeY = topHeadY - 14 -- 2018
	local lampBadgeX = w - marginX - badgeW -- 2019
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 2020
	local function drawEndingBadge(bx, label, cleared, col) -- 2021
		uiInkDraw:drawRect( -- 2022
			Rect(bx, badgeY, badgeW, badgeH), -- 2023
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 2024
			cleared and 1.1 or 0.7, -- 2025
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 2026
		) -- 2026
		local dotX = bx + 14 -- 2028
		local dotY = badgeY + badgeH * 0.5 -- 2029
		if cleared then -- 2029
			drawDiamond( -- 2031
				uiInkDraw, -- 2031
				dotX, -- 2031
				dotY, -- 2031
				4.5, -- 2031
				toColor(col, 240) -- 2031
			) -- 2031
		else -- 2031
			drawDiamond( -- 2033
				uiInkDraw, -- 2033
				dotX, -- 2033
				dotY, -- 2033
				4.2, -- 2033
				Color(0, 0, 0, 0), -- 2033
				1, -- 2033
				toColor(PALETTE.silkDim, 140) -- 2033
			) -- 2033
		end -- 2033
		texts:put( -- 2035
			"xs", -- 2036
			label, -- 2037
			bx + 26, -- 2038
			dotY, -- 2039
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 2040
			0, -- 2041
			0.5, -- 2042
			"Left", -- 2043
			1, -- 2044
			cleared and 0.96 or 0.72, -- 2045
			0.08 -- 2046
		) -- 2046
	end -- 2021
	drawEndingBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan) -- 2049
	drawEndingBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber) -- 2050
	drawHairline( -- 2052
		uiInkDraw, -- 2052
		uiArt, -- 2052
		"chap_top_line", -- 2052
		w * 0.5, -- 2052
		topHeadY - 30, -- 2052
		w - marginX * 2, -- 2052
		PALETTE.silkDim, -- 2052
		0.58, -- 2052
		true, -- 2052
		2 -- 2052
	) -- 2052
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 2054
	local activeRoom = activeEntry.room -- 2055
	local theme = themeOf(activeRoom.key) -- 2056
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 2057
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 2058
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 2059
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 2060
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 2061
	local museumLocked = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 2062
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素" -- 2063
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 2064
	local winX = layout.winX -- 2074
	local winY = layout.winY -- 2075
	local winW = layout.winW -- 2076
	local winH = layout.winH -- 2077
	local winBox = Rect(winX, winY, winW, winH) -- 2078
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 2079
	uiArt:tryPlace( -- 2081
		"ink_frame_mask", -- 2081
		"chap_win_shadow", -- 2081
		winX + winW * 0.5, -- 2081
		winY + winH * 0.5, -- 2081
		winW + 38, -- 2081
		winH + 30, -- 2081
		{ -- 2081
			color = toColor(PALETTE.inkVoid), -- 2082
			opacity = 0.88, -- 2082
			layer = -2 -- 2082
		} -- 2082
	) -- 2082
	local bgSlot = museumLocked and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key)) -- 2084
	local ____opt_10 = ASSET_SLOTS[bgSlot] -- 2084
	local slotAnchorY = ____opt_10 and ____opt_10.anchorY or 0 -- 2087
	local artH = winH - 8 -- 2088
	uiArt:tryPlace( -- 2089
		bgSlot, -- 2089
		"chap_win_art", -- 2089
		winX + winW * 0.5, -- 2089
		winY + 4 + artH * slotAnchorY, -- 2089
		winW - 8, -- 2089
		artH, -- 2089
		{opacity = museumLocked and 0.62 or 0.94, layer = -1} -- 2089
	) -- 2089
	fillVGradRect( -- 2092
		uiInkDraw, -- 2092
		winX, -- 2092
		winY, -- 2092
		winW, -- 2092
		56, -- 2092
		Color(10, 12, 19, 210), -- 2092
		Color(10, 12, 19, 0) -- 2092
	) -- 2092
	fillVGradRect( -- 2093
		uiInkDraw, -- 2093
		winX, -- 2093
		winY + winH - 42, -- 2093
		winW, -- 2093
		42, -- 2093
		Color(10, 12, 19, 0), -- 2093
		Color(10, 12, 19, 155) -- 2093
	) -- 2093
	fillHGradRect( -- 2094
		uiInkDraw, -- 2094
		winX, -- 2094
		winY, -- 2094
		30, -- 2094
		winH, -- 2094
		Color(10, 12, 19, 130), -- 2094
		Color(10, 12, 19, 0) -- 2094
	) -- 2094
	fillHGradRect( -- 2095
		uiInkDraw, -- 2095
		winX + winW - 30, -- 2095
		winY, -- 2095
		30, -- 2095
		winH, -- 2095
		Color(10, 12, 19, 0), -- 2095
		Color(10, 12, 19, 130) -- 2095
	) -- 2095
	drawFiligreeCorners( -- 2096
		uiInkDraw, -- 2096
		uiArt, -- 2096
		"chap_win_frame", -- 2096
		winX, -- 2096
		winY, -- 2096
		winW, -- 2096
		winH, -- 2096
		winHover and PALETTE.textBright or trackAccent, -- 2096
		winHover and 0.92 or 0.72, -- 2096
		30, -- 2096
		true, -- 2096
		3 -- 2096
	) -- 2096
	texts:put( -- 2098
		"xs", -- 2099
		(((theme.actCode .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 2100
		winX + 18, -- 2101
		winY + 20, -- 2102
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid), -- 2103
		0, -- 2104
		0.5, -- 2105
		"Left", -- 2106
		1.4, -- 2107
		0.94, -- 2108
		0.08 -- 2109
	) -- 2109
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 2113
	local isCleared = self:isEntryCleared(activeEntry) -- 2114
	local winStatusLabel = "" -- 2115
	local winStatusCol = PALETTE.silkLine -- 2116
	if isCurrentSess then -- 2116
		winStatusLabel = "当前存档" -- 2118
		winStatusCol = PALETTE.cyanCore -- 2119
	elseif museumLocked then -- 2119
		winStatusLabel = bothCleared and "旧井可启" or "未解锁" -- 2121
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.textDim -- 2122
	elseif isCleared then -- 2122
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 2124
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 2125
	end -- 2125
	if winStatusLabel ~= "" then -- 2125
		local stW = math.max( -- 2128
			76, -- 2128
			visualTextWidth(winStatusLabel, 15) + 22 -- 2128
		) -- 2128
		local stX = winX + winW - stW - 14 -- 2129
		local stY = winY + winH - 34 -- 2130
		uiInkDraw:drawRect( -- 2131
			Rect(stX, stY, stW, 22), -- 2131
			Color(12, 16, 24, 210), -- 2131
			0.9, -- 2131
			toColor(winStatusCol, 200) -- 2131
		) -- 2131
		texts:put( -- 2132
			"xs", -- 2132
			winStatusLabel, -- 2132
			stX + stW * 0.5, -- 2132
			stY + 11, -- 2132
			toColor(winStatusCol), -- 2132
			0.5, -- 2132
			0.5, -- 2132
			"Center", -- 2132
			1, -- 2132
			0.96, -- 2132
			0.06 -- 2132
		) -- 2132
	end -- 2132
	local infoX = winX + winW + 36 -- 2135
	local infoW = math.max(260, w - marginX - infoX) -- 2136
	local infoCenterY = winY + winH * 0.5 -- 2137
	drawMistCurve( -- 2138
		uiArt, -- 2138
		"chap_info_mist", -- 2138
		infoX + infoW * 0.5, -- 2138
		infoCenterY + 34, -- 2138
		math.min(440, infoW + 20), -- 2138
		82, -- 2138
		trackAccent, -- 2138
		0.22, -- 2138
		-1 -- 2138
	) -- 2138
	local volTagY = winY + winH - 16 -- 2140
	texts:put( -- 2141
		"xs", -- 2141
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 2141
		infoX, -- 2141
		volTagY, -- 2141
		toColor(trackAccent), -- 2141
		0, -- 2141
		0.5, -- 2141
		"Left", -- 2141
		2, -- 2141
		0.95, -- 2141
		0.08 -- 2141
	) -- 2141
	local sep = " · " -- 2144
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 2145
	local titleY = winY + winH - 60 -- 2146
	if sIdx > 0 then -- 2146
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 2148
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 2149
		local xlLW = visualTextWidth(leftPart, 44) -- 2150
		local xlRW = visualTextWidth(rightPart, 44) -- 2151
		local useXl = xlLW + xlRW + 40 <= infoW -- 2152
		local titleBucket = useXl and "xl" or "lg" -- 2153
		local lw = useXl and xlLW or visualTextWidth(leftPart, 28) -- 2154
		local dotGap = useXl and 18 or 13 -- 2155
		texts:put( -- 2156
			titleBucket, -- 2156
			leftPart, -- 2156
			infoX, -- 2156
			titleY, -- 2156
			toColor(PALETTE.textBright), -- 2156
			0, -- 2156
			0.5, -- 2156
			"Left", -- 2156
			useXl and 1.8 or 1.4, -- 2156
			1, -- 2156
			0.1 -- 2156
		) -- 2156
		drawBlossomDot( -- 2157
			uiInkDraw, -- 2157
			uiArt, -- 2157
			"chap_title_dot", -- 2157
			infoX + lw + dotGap, -- 2157
			titleY - 1, -- 2157
			useXl and 11 or 8, -- 2157
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 2157
			0.92, -- 2157
			4 -- 2157
		) -- 2157
		texts:put( -- 2158
			titleBucket, -- 2158
			rightPart, -- 2158
			infoX + lw + dotGap * 2, -- 2158
			titleY, -- 2158
			toColor(PALETTE.textBright), -- 2158
			0, -- 2158
			0.5, -- 2158
			"Left", -- 2158
			useXl and 1.8 or 1.4, -- 2158
			1, -- 2158
			0.1 -- 2158
		) -- 2158
	else -- 2158
		local useXl = visualTextWidth(activeTitleZh, 44) <= infoW -- 2160
		texts:put( -- 2161
			useXl and "xl" or "lg", -- 2161
			activeTitleZh, -- 2161
			infoX, -- 2161
			titleY, -- 2161
			toColor(PALETTE.textBright), -- 2161
			0, -- 2161
			0.5, -- 2161
			"Left", -- 2161
			1.8, -- 2161
			1, -- 2161
			0.1 -- 2161
		) -- 2161
	end -- 2161
	local divY = titleY - 30 -- 2164
	drawHairline( -- 2165
		uiInkDraw, -- 2165
		uiArt, -- 2165
		"chap_info_line", -- 2165
		infoX + math.min(210, infoW * 0.5), -- 2165
		divY, -- 2165
		math.min(420, infoW), -- 2165
		PALETTE.silkDim, -- 2165
		0.56, -- 2165
		false, -- 2165
		2 -- 2165
	) -- 2165
	local whisperY = divY - 24 -- 2167
	local displayWhisper = museumLocked and (bothCleared and "双结局已成，序章旧井井口已现微光。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 2168
	texts:put( -- 2171
		"sm", -- 2171
		displayWhisper, -- 2171
		infoX, -- 2171
		whisperY, -- 2171
		toColor(PALETTE.textMid), -- 2171
		0, -- 2171
		0.5, -- 2171
		"Left", -- 2171
		0.6, -- 2171
		0.95, -- 2171
		0.08 -- 2171
	) -- 2171
	local ruleY = whisperY - 28 -- 2173
	local ruleText = activeEntry.ruleHint or "" -- 2174
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 2175
	if activeEntry.isMuseum then -- 2175
		if self.archiveMuseumSeen then -- 2175
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 2184
			ruleCol = PALETTE.emerald -- 2185
		elseif bothCleared then -- 2185
			ruleText = "双结局已成！请从标题「开始游戏」入序章，走近旧井拾取即可开启。" -- 2187
			ruleCol = self.museumLockFlash > 0 and PALETTE.crimsonCore or PALETTE.amber -- 2188
		else -- 2188
			ruleText = "解锁条件：正式局先后通关「北塔·团圆」与「北塔·留灯」，再入序章旧井。" -- 2190
			ruleCol = self.museumLockFlash > 0 and PALETTE.crimsonCore or PALETTE.textDim -- 2191
		end -- 2191
	end -- 2191
	if ruleText ~= "" then -- 2191
		texts:put( -- 2195
			"xs", -- 2195
			ruleText, -- 2195
			infoX, -- 2195
			ruleY, -- 2195
			toColor(ruleCol), -- 2195
			0, -- 2195
			0.5, -- 2195
			"Left", -- 2195
			0.4, -- 2195
			0.94, -- 2195
			0.08 -- 2195
		) -- 2195
	end -- 2195
	local presetClicked = false -- 2199
	local isGateHub = activeRoom.key == "gate" -- 2200
	local goY = winY + 8 -- 2201
	local goH = 40 -- 2202
	if isGateHub then -- 2202
		local presetY = goY + goH + 14 -- 2204
		local presetH = 28 -- 2205
		local lblW = 70 -- 2206
		local pillGap = 10 -- 2207
		local keyHintW = frame.mode == "touch" and 0 or 72 -- 2208
		local pillW = math.min( -- 2209
			186, -- 2209
			math.max( -- 2209
				132, -- 2209
				math.floor((infoW - lblW - pillGap * 2 - keyHintW) / 2) -- 2209
			) -- 2209
		) -- 2209
		local pill0X = infoX + lblW + 6 -- 2210
		local pill1X = pill0X + pillW + pillGap -- 2211
		local pillBoxes = { -- 2212
			Rect(pill0X, presetY, pillW, presetH), -- 2212
			Rect(pill1X, presetY, pillW, presetH) -- 2212
		} -- 2212
		if frame.prevTab or frame.nextTab then -- 2212
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 2215
			self:emitSound("toggle") -- 2216
		end -- 2216
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 2218
		if hitPreset >= 0 then -- 2218
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 2220
			if self.gatePreviewPreset ~= nextPreset then -- 2220
				self.gatePreviewPreset = nextPreset -- 2222
				self:emitSound("toggle") -- 2223
			end -- 2223
			presetClicked = true -- 2225
		end -- 2225
		texts:put( -- 2228
			"xs", -- 2228
			"起手血量", -- 2228
			infoX, -- 2228
			presetY + presetH * 0.5, -- 2228
			toColor(PALETTE.textMid), -- 2228
			0, -- 2228
			0.5, -- 2228
			"Left", -- 2228
			0.8, -- 2228
			0.9, -- 2228
			0.08 -- 2228
		) -- 2228
		local function drawPresetPill(box, label, selected, col) -- 2230
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 2231
			uiInkDraw:drawRect( -- 2232
				box, -- 2233
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 2234
				selected and 1.3 or 0.8, -- 2235
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 2236
			) -- 2236
			texts:put( -- 2238
				"xs", -- 2239
				label, -- 2240
				box.x + box.width * 0.5, -- 2241
				box.y + box.height * 0.5, -- 2242
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 2243
				0.5, -- 2244
				0.5, -- 2245
				"Center", -- 2246
				0.6, -- 2247
				selected and 1 or 0.8, -- 2248
				0.08 -- 2249
			) -- 2249
		end -- 2230
		drawPresetPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan) -- 2252
		drawPresetPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber) -- 2253
		if frame.mode ~= "touch" and pill1X + pillW + 64 <= infoX + infoW then -- 2253
			local toggleHint = frame.mode == "gamepad" and "LB/RB" or "Q/E 切换" -- 2255
			texts:put( -- 2256
				"xs", -- 2256
				toggleHint, -- 2256
				pill1X + pillW + 10, -- 2256
				presetY + presetH * 0.5, -- 2256
				toColor(PALETTE.textDim), -- 2256
				0, -- 2256
				0.5, -- 2256
				"Left", -- 2256
				0.6, -- 2256
				0.72, -- 2256
				0.06 -- 2256
			) -- 2256
		end -- 2256
	end -- 2256
	local goX = infoX -- 2260
	local goW = museumLocked and math.min(290, infoW) or 206 -- 2261
	local goBox = Rect(goX, goY, goW, goH) -- 2262
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 2263
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2264
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 2265
	if museumLocked then -- 2265
		uiInkDraw:drawRect( -- 2267
			goBox, -- 2267
			Color(20, 24, 34, 195), -- 2267
			1, -- 2267
			toColor(bothCleared and PALETTE.amber or PALETTE.silkDim, bothCleared and 185 or 115) -- 2267
		) -- 2267
		drawDiamond( -- 2268
			uiInkDraw, -- 2268
			goX + 18, -- 2268
			goY + goH * 0.5, -- 2268
			5.5, -- 2268
			Color(0, 0, 0, 0), -- 2268
			1.1, -- 2268
			toColor(bothCleared and PALETTE.amber or PALETTE.silkDim, 195) -- 2268
		) -- 2268
		texts:put( -- 2269
			"sm", -- 2270
			bothCleared and "请至正式序章旧井开启" or "需双结局通关后开启", -- 2271
			goX + 34, -- 2272
			goY + goH * 0.5, -- 2273
			toColor(bothCleared and PALETTE.amberCore or PALETTE.textDim), -- 2274
			0, -- 2275
			0.5, -- 2276
			"Left", -- 2277
			1.6, -- 2278
			0.92, -- 2279
			0.08 -- 2280
		) -- 2280
	else -- 2280
		drawSilkRibbon( -- 2283
			uiDraw, -- 2283
			uiArt, -- 2283
			"chap_go_rib", -- 2283
			goX + 100, -- 2283
			goY + goH * 0.5, -- 2283
			238, -- 2283
			38, -- 2283
			goHover and PALETTE.rouge or PALETTE.rougeSoft, -- 2283
			(goHover and 0.68 or 0.46) * breathe, -- 2283
			0 -- 2283
		) -- 2283
		drawHairline( -- 2284
			uiInkDraw, -- 2284
			uiArt, -- 2284
			"chap_go_line", -- 2284
			goX + 90, -- 2284
			goY + 3, -- 2284
			184, -- 2284
			PALETTE.silkLine, -- 2284
			goHover and 0.68 or 0.4, -- 2284
			false, -- 2284
			2 -- 2284
		) -- 2284
		drawBlossomDot( -- 2285
			uiInkDraw, -- 2285
			uiArt, -- 2285
			"chap_go_dot", -- 2285
			goX + 14, -- 2285
			goY + goH * 0.5, -- 2285
			14, -- 2285
			PALETTE.rouge, -- 2285
			0.96, -- 2285
			4 -- 2285
		) -- 2285
		texts:put( -- 2286
			"md", -- 2286
			activeEntry.isMuseum and "重温西厅" or "入此卷章", -- 2286
			goX + 34, -- 2286
			goY + goH * 0.5, -- 2286
			toColor(PALETTE.textBright), -- 2286
			0, -- 2286
			0.5, -- 2286
			"Left", -- 2286
			3.4, -- 2286
			1, -- 2286
			0.1 -- 2286
		) -- 2286
		texts:put( -- 2287
			"xs", -- 2287
			chapConfirmTag, -- 2287
			goX + 152, -- 2287
			goY + goH * 0.5, -- 2287
			toColor(PALETTE.textDim), -- 2287
			0, -- 2287
			0.5, -- 2287
			"Left", -- 2287
			1, -- 2287
			0.82, -- 2287
			0.08 -- 2287
		) -- 2287
		local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 2288
		if goX + goW + 170 <= infoX + infoW then -- 2288
			texts:put( -- 2292
				"xs", -- 2292
				previewHint, -- 2292
				goX + goW + 18, -- 2292
				goY + goH * 0.5, -- 2292
				toColor(PALETTE.textDim), -- 2292
				0, -- 2292
				0.5, -- 2292
				"Left", -- 2292
				0.6, -- 2292
				0.78, -- 2292
				0.08 -- 2292
			) -- 2292
		end -- 2292
	end -- 2292
	local veilCenterY = layout.veilY + layout.veilH * 0.5 -- 2297
	drawSilkVeil( -- 2298
		uiDraw, -- 2298
		uiArt, -- 2298
		"chap_track_veil", -- 2298
		w * 0.5, -- 2298
		veilCenterY, -- 2298
		w - marginX * 1.1, -- 2298
		layout.veilH, -- 2298
		PALETTE.inkWash, -- 2298
		0.78, -- 2298
		-2 -- 2298
	) -- 2298
	drawHairline( -- 2299
		uiInkDraw, -- 2299
		uiArt, -- 2299
		"chap_map_top", -- 2299
		w * 0.5, -- 2299
		layout.veilY + layout.veilH - 1, -- 2299
		w - marginX * 1.4, -- 2299
		PALETTE.silkDim, -- 2299
		0.28, -- 2299
		false, -- 2299
		1 -- 2299
	) -- 2299
	drawHairline( -- 2300
		uiInkDraw, -- 2300
		uiArt, -- 2300
		"chap_map_bot", -- 2300
		w * 0.5, -- 2300
		layout.veilY + 1, -- 2300
		w - marginX * 1.4, -- 2300
		PALETTE.silkDim, -- 2300
		0.28, -- 2300
		false, -- 2300
		1 -- 2300
	) -- 2300
	local row0Y = layout.rowY[1] -- 2302
	local row1Y = layout.rowY[2] -- 2303
	local row2Y = layout.rowY[3] -- 2304
	local spineX = layout.spineX -- 2305
	local trackX0 = layout.trackX0 -- 2306
	local trackX1 = layout.trackX1 -- 2307
	local conduitY = layout.conduitY -- 2308
	local soldierHighlight = activeEntry.track == "soldier" or isGateHub and self.gatePreviewPreset == "full" -- 2310
	local childHighlight = activeEntry.track == "child" or isGateHub and self.gatePreviewPreset == "injured" -- 2311
	local commonAlpha = activeEntry.track == "common" and 195 or 135 -- 2312
	local soldierAlpha = soldierHighlight and 225 or 125 -- 2313
	local childAlpha = childHighlight and 225 or 125 -- 2314
	local forkAlpha = isGateHub and 225 or 165 -- 2315
	local function drawTrackHeader(y, title, sub, col, bright) -- 2318
		uiInkDraw:drawRect( -- 2319
			Rect(layout.headerX, y - 16, 3, 32), -- 2320
			toColor(col, bright and 235 or 135) -- 2321
		) -- 2321
		texts:put( -- 2323
			"sm", -- 2323
			title, -- 2323
			layout.headerX + 12, -- 2323
			y + 7, -- 2323
			toColor(bright and PALETTE.textBright or col), -- 2323
			0, -- 2323
			0.5, -- 2323
			"Left", -- 2323
			1.4, -- 2323
			bright and 0.98 or 0.84, -- 2323
			0.08 -- 2323
		) -- 2323
		texts:put( -- 2324
			"xs", -- 2324
			sub, -- 2324
			layout.headerX + 12, -- 2324
			y - 12, -- 2324
			toColor(bright and col or PALETTE.textDim), -- 2324
			0, -- 2324
			0.5, -- 2324
			"Left", -- 2324
			0.4, -- 2324
			bright and 0.94 or 0.78, -- 2324
			0.08 -- 2324
		) -- 2324
	end -- 2318
	drawTrackHeader( -- 2326
		row0Y, -- 2326
		"共通篇", -- 2326
		"2D 像素 · 血量继承", -- 2326
		PALETTE.silkLine, -- 2326
		activeEntry.track == "common" -- 2326
	) -- 2326
	drawTrackHeader( -- 2327
		row1Y, -- 2327
		"双人同行线", -- 2327
		"满血 ≥80% · 2D 像素", -- 2327
		PALETTE.cyan, -- 2327
		soldierHighlight -- 2327
	) -- 2327
	drawTrackHeader( -- 2328
		row2Y, -- 2328
		"小满独行线", -- 2328
		"受伤 <80% · 真 3D", -- 2328
		PALETTE.amber, -- 2328
		childHighlight -- 2328
	) -- 2328
	uiInkDraw:drawSegment( -- 2331
		Vec2(trackX0, row0Y), -- 2331
		Vec2(trackX1, row0Y), -- 2331
		1.15, -- 2331
		toColor(PALETTE.silkLine, commonAlpha) -- 2331
	) -- 2331
	local forkCol = toColor(PALETTE.rouge, forkAlpha) -- 2334
	uiInkDraw:drawSegment( -- 2335
		Vec2(trackX1, row0Y - 12), -- 2335
		Vec2(trackX1, conduitY), -- 2335
		1.15, -- 2335
		forkCol -- 2335
	) -- 2335
	drawChevron( -- 2336
		uiInkDraw, -- 2336
		trackX1, -- 2336
		(row0Y - 12 + conduitY) * 0.5, -- 2336
		7, -- 2336
		0, -- 2336
		-1, -- 2336
		1, -- 2336
		forkCol -- 2336
	) -- 2336
	local midConduitX = (spineX + trackX1) * 0.5 -- 2337
	local conduitGapHalf = 88 -- 2338
	if midConduitX - conduitGapHalf > spineX + 12 then -- 2338
		uiInkDraw:drawSegment( -- 2340
			Vec2(trackX1, conduitY), -- 2340
			Vec2(midConduitX + conduitGapHalf, conduitY), -- 2340
			1.1, -- 2340
			forkCol -- 2340
		) -- 2340
		uiInkDraw:drawSegment( -- 2341
			Vec2(midConduitX - conduitGapHalf, conduitY), -- 2341
			Vec2(spineX, conduitY), -- 2341
			1.1, -- 2341
			forkCol -- 2341
		) -- 2341
		drawChevron( -- 2342
			uiInkDraw, -- 2342
			(trackX1 + midConduitX + conduitGapHalf) * 0.5, -- 2342
			conduitY, -- 2342
			7, -- 2342
			-1, -- 2342
			0, -- 2342
			1, -- 2342
			forkCol -- 2342
		) -- 2342
		drawChevron( -- 2343
			uiInkDraw, -- 2343
			(spineX + midConduitX - conduitGapHalf) * 0.5, -- 2343
			conduitY, -- 2343
			7, -- 2343
			-1, -- 2343
			0, -- 2343
			1, -- 2343
			forkCol -- 2343
		) -- 2343
	else -- 2343
		uiInkDraw:drawSegment( -- 2345
			Vec2(trackX1, conduitY), -- 2345
			Vec2(spineX, conduitY), -- 2345
			1.1, -- 2345
			forkCol -- 2345
		) -- 2345
	end -- 2345
	texts:put( -- 2347
		"xs", -- 2347
		"城门 80% 血量分线", -- 2347
		midConduitX, -- 2347
		conduitY, -- 2347
		toColor(isGateHub and PALETTE.crimsonCore or PALETTE.rouge), -- 2347
		0.5, -- 2347
		0.5, -- 2347
		"Center", -- 2347
		1, -- 2347
		isGateHub and 0.98 or 0.86, -- 2347
		0.08 -- 2347
	) -- 2347
	drawDiamond( -- 2348
		uiInkDraw, -- 2348
		spineX, -- 2348
		conduitY, -- 2348
		4.2, -- 2348
		toColor(PALETTE.rouge, forkAlpha) -- 2348
	) -- 2348
	local soldierLineCol = toColor(PALETTE.cyan, soldierAlpha) -- 2351
	uiInkDraw:drawSegment( -- 2352
		Vec2(spineX, conduitY - 4), -- 2352
		Vec2(spineX, row1Y), -- 2352
		1.15, -- 2352
		soldierLineCol -- 2352
	) -- 2352
	uiInkDraw:drawSegment( -- 2353
		Vec2(spineX, row1Y), -- 2353
		Vec2(trackX1, row1Y), -- 2353
		1.15, -- 2353
		soldierLineCol -- 2353
	) -- 2353
	drawChevron( -- 2354
		uiInkDraw, -- 2354
		spineX + 18, -- 2354
		row1Y, -- 2354
		7, -- 2354
		1, -- 2354
		0, -- 2354
		1, -- 2354
		soldierLineCol -- 2354
	) -- 2354
	local childLineCol = toColor(PALETTE.amber, childAlpha) -- 2357
	uiInkDraw:drawSegment( -- 2358
		Vec2(spineX, row1Y - 2), -- 2358
		Vec2(spineX, row2Y), -- 2358
		1.15, -- 2358
		childLineCol -- 2358
	) -- 2358
	uiInkDraw:drawSegment( -- 2359
		Vec2(spineX, row2Y), -- 2359
		Vec2(trackX1, row2Y), -- 2359
		1.15, -- 2359
		childLineCol -- 2359
	) -- 2359
	drawChevron( -- 2360
		uiInkDraw, -- 2360
		spineX + 18, -- 2360
		row2Y, -- 2360
		7, -- 2360
		1, -- 2360
		0, -- 2360
		1, -- 2360
		childLineCol -- 2360
	) -- 2360
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 195 or (bothCleared and 165 or 105)) -- 2363
	drawDashedSegment( -- 2367
		uiInkDraw, -- 2367
		trackX1 + 12, -- 2367
		row1Y, -- 2367
		layout.joinX, -- 2367
		row1Y, -- 2367
		0.95, -- 2367
		museumLineCol, -- 2367
		5, -- 2367
		4 -- 2367
	) -- 2367
	drawDashedSegment( -- 2368
		uiInkDraw, -- 2368
		trackX1 + 12, -- 2368
		row2Y, -- 2368
		layout.joinX, -- 2368
		row2Y, -- 2368
		0.95, -- 2368
		museumLineCol, -- 2368
		5, -- 2368
		4 -- 2368
	) -- 2368
	drawDashedSegment( -- 2369
		uiInkDraw, -- 2369
		layout.joinX, -- 2369
		row1Y, -- 2369
		layout.joinX, -- 2369
		row2Y, -- 2369
		0.95, -- 2369
		museumLineCol, -- 2369
		5, -- 2369
		4 -- 2369
	) -- 2369
	drawDashedSegment( -- 2370
		uiInkDraw, -- 2370
		layout.joinX, -- 2370
		layout.museumY, -- 2370
		layout.museumX - 13, -- 2370
		layout.museumY, -- 2370
		0.95, -- 2370
		museumLineCol, -- 2370
		5, -- 2370
		4 -- 2370
	) -- 2370
	drawChevron( -- 2371
		uiInkDraw, -- 2371
		layout.museumX - 18, -- 2371
		layout.museumY, -- 2371
		6.5, -- 2371
		1, -- 2371
		0, -- 2371
		0.95, -- 2371
		museumLineCol -- 2371
	) -- 2371
	local i = 0 -- 2374
	do -- 2374
		i = 0 -- 2375
		while i < #CHAPTERS do -- 2375
			local st = layout.stations[i + 1] -- 2376
			local sx = st.x -- 2377
			local sy = st.y -- 2378
			local entry = CHAPTERS[i + 1] -- 2379
			local rt = themeOf(entry.room.key) -- 2380
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 2381
			local active = self.chapterSelected == i -- 2382
			local cleared = self:isEntryCleared(entry) -- 2383
			local isSess = self:isSessionChapter(entry) -- 2384
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 2385
			if isSess and not active then -- 2385
				uiArt:tryPlace( -- 2396
					"ink_enso_fine", -- 2396
					"chap_st_sess_" .. tostring(i), -- 2396
					sx, -- 2396
					sy, -- 2396
					24, -- 2396
					24, -- 2396
					{ -- 2396
						color = toColor(PALETTE.cyanCore), -- 2397
						opacity = 0.52 + 0.2 * math.sin(self.time * 3), -- 2397
						layer = 2 -- 2397
					} -- 2397
				) -- 2397
			end -- 2397
			if active then -- 2397
				fillRadialGlow( -- 2402
					uiGlow, -- 2402
					sx, -- 2402
					sy, -- 2402
					25, -- 2402
					25, -- 2402
					toColor(PALETTE.rouge, 38 * breathe), -- 2402
					Color(182, 58, 56, 0), -- 2402
					12 -- 2402
				) -- 2402
				uiArt:tryPlace( -- 2403
					"ink_enso_fine", -- 2403
					"chap_st_ring_" .. tostring(i), -- 2403
					sx, -- 2403
					sy, -- 2403
					31, -- 2403
					31, -- 2403
					{ -- 2403
						color = toColor(PALETTE.silkLine), -- 2404
						opacity = 0.82, -- 2404
						angle = self.time * 18, -- 2404
						layer = 3 -- 2404
					} -- 2404
				) -- 2404
				if entry.isHub or entry.isMuseum then -- 2404
					drawDiamond( -- 2407
						uiInkDraw, -- 2407
						sx, -- 2407
						sy, -- 2407
						8.5, -- 2407
						toColor(PALETTE.rouge, 245), -- 2407
						1.3, -- 2407
						toColor(PALETTE.textBright, 220) -- 2407
					) -- 2407
				else -- 2407
					drawBlossomDot( -- 2409
						uiInkDraw, -- 2409
						uiArt, -- 2409
						"chap_st_dot_" .. tostring(i), -- 2409
						sx, -- 2409
						sy, -- 2409
						16, -- 2409
						PALETTE.rouge, -- 2409
						0.98, -- 2409
						4 -- 2409
					) -- 2409
				end -- 2409
			elseif entry.isHub then -- 2409
				fillRadialGlow( -- 2412
					uiGlow, -- 2412
					sx, -- 2412
					sy, -- 2412
					18, -- 2412
					18, -- 2412
					toColor(PALETTE.rouge, 24 * breathe), -- 2412
					Color(182, 58, 56, 0), -- 2412
					10 -- 2412
				) -- 2412
				drawDiamond( -- 2413
					uiInkDraw, -- 2413
					sx, -- 2413
					sy, -- 2413
					8.2, -- 2413
					Color(26, 14, 18, 240), -- 2413
					1.4, -- 2413
					toColor(PALETTE.rouge, 235) -- 2413
				) -- 2413
				drawDiamond( -- 2414
					uiInkDraw, -- 2414
					sx, -- 2414
					sy, -- 2414
					3.6, -- 2414
					toColor(PALETTE.crimsonCore, 235) -- 2414
				) -- 2414
			elseif entry.isMuseum then -- 2414
				local lockedNode = not self.archiveMuseumSeen -- 2416
				drawDiamond( -- 2417
					uiInkDraw, -- 2418
					sx, -- 2419
					sy, -- 2420
					8, -- 2421
					lockedNode and Color(14, 18, 26, 225) or toColor(PALETTE.emerald, 195), -- 2422
					1.3, -- 2423
					toColor(baseCol, lockedNode and (bothCleared and 225 or 135) or 235) -- 2424
				) -- 2424
				if not lockedNode or bothCleared then -- 2424
					drawDiamond( -- 2427
						uiInkDraw, -- 2427
						sx, -- 2427
						sy, -- 2427
						3.2, -- 2427
						toColor(lockedNode and PALETTE.amberCore or PALETTE.textBright, 225) -- 2427
					) -- 2427
				end -- 2427
			elseif entry.isEnding then -- 2427
				if cleared then -- 2427
					fillRadialGlow( -- 2431
						uiGlow, -- 2431
						sx, -- 2431
						sy, -- 2431
						18, -- 2431
						18, -- 2431
						toColor(baseCol, 28 * breathe), -- 2431
						Color(baseCol.r, baseCol.g, baseCol.b, 0), -- 2431
						10 -- 2431
					) -- 2431
				end -- 2431
				uiArt:tryPlace( -- 2433
					"ink_enso_fine", -- 2433
					"chap_st_ring_" .. tostring(i), -- 2433
					sx, -- 2433
					sy, -- 2433
					21, -- 2433
					21, -- 2433
					{ -- 2433
						color = toColor(baseCol), -- 2434
						opacity = cleared and 0.94 or 0.72, -- 2434
						layer = 3 -- 2434
					} -- 2434
				) -- 2434
				drawDiamond( -- 2436
					uiInkDraw, -- 2437
					sx, -- 2438
					sy, -- 2439
					5.4, -- 2440
					cleared and toColor(baseCol, 240) or Color(16, 20, 30, 230), -- 2441
					1.1, -- 2442
					toColor(baseCol, 225) -- 2443
				) -- 2443
			else -- 2443
				uiArt:tryPlace( -- 2446
					"ink_enso_fine", -- 2446
					"chap_st_ring_" .. tostring(i), -- 2446
					sx, -- 2446
					sy, -- 2446
					17, -- 2446
					17, -- 2446
					{ -- 2446
						color = toColor(baseCol), -- 2447
						opacity = 0.82, -- 2447
						layer = 3 -- 2447
					} -- 2447
				) -- 2447
				drawBlossomDot( -- 2449
					uiInkDraw, -- 2449
					uiArt, -- 2449
					"chap_st_dot_" .. tostring(i), -- 2449
					sx, -- 2449
					sy, -- 2449
					7.5, -- 2449
					baseCol, -- 2449
					0.88, -- 2449
					4 -- 2449
				) -- 2449
			end -- 2449
			local labelY = entry.track == "common" and sy + 24 or sy - 23 -- 2453
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 2454
			texts:put( -- 2459
				"xs", -- 2459
				entryShortName, -- 2459
				sx, -- 2459
				labelY, -- 2459
				toColor(labelCol), -- 2459
				0.5, -- 2459
				0.5, -- 2459
				"Center", -- 2459
				0.8, -- 2459
				active and 1 or 0.88, -- 2459
				0.08 -- 2459
			) -- 2459
			if entry.isMuseum then -- 2459
				local subTag = self.archiveMuseumSeen and "可重温" or (bothCleared and "旧井可启" or "双通关启") -- 2461
				texts:put( -- 2462
					"xs", -- 2462
					subTag, -- 2462
					sx, -- 2462
					sy + 22, -- 2462
					toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.textDim)), -- 2462
					0.5, -- 2462
					0.5, -- 2462
					"Center", -- 2462
					0.4, -- 2462
					0.82, -- 2462
					0.06 -- 2462
				) -- 2462
			end -- 2462
			i = i + 1 -- 2375
		end -- 2375
	end -- 2375
	local backX = marginX -- 2466
	local backY = 34 + frame.safe.bottom * 0.45 -- 2467
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 2468
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 2469
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 2470
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 2471
	drawSilkKeycap( -- 2472
		uiInkDraw, -- 2472
		texts, -- 2472
		backX, -- 2472
		backY + 4, -- 2472
		48, -- 2472
		24, -- 2472
		chapBackTag, -- 2472
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 2472
		0.92, -- 2472
		backHover -- 2472
	) -- 2472
	texts:put( -- 2473
		"sm", -- 2473
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 2473
		backX + 60, -- 2473
		backY + 16, -- 2473
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 2473
		0, -- 2473
		0.5, -- 2473
		"Left", -- 2473
		1.8, -- 2473
		0.9, -- 2473
		0.08 -- 2473
	) -- 2473
	texts:put( -- 2474
		"xs", -- 2474
		chapFooter, -- 2474
		w - marginX, -- 2474
		backY + 16, -- 2474
		toColor(PALETTE.textDim), -- 2474
		1, -- 2474
		0.5, -- 2474
		"Right", -- 2474
		1, -- 2474
		0.76, -- 2474
		0.08 -- 2474
	) -- 2474
	if frame.click and backHover then -- 2474
		self:emitSound("back") -- 2477
		return back -- 2478
	end -- 2478
	local ____temp_12 -- 2481
	if frame.mode == "touch" then -- 2481
		____temp_12 = hitStation >= 0 and hitStation == prevSelected -- 2482
	else -- 2482
		____temp_12 = hitStation >= 0 -- 2483
	end -- 2483
	local stationConfirmed = ____temp_12 -- 2481
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 2481
		if museumLocked then -- 2481
			self.museumLockFlash = 1.8 -- 2486
			self:emitSound("back") -- 2487
			return {type = "none"} -- 2488
		end -- 2488
		self:emitSound("start") -- 2490
		return {type = "jump", roomIndex = activeEntry.roomIndex, route = activeEntry.route, gatePreset = isGateHub and self.gatePreviewPreset or nil} -- 2491
	end -- 2491
	return {type = "none"} -- 2498
end -- 1964
function MenuRenderer.prototype.drawControls(self, dt, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, backLabel, canLaunchStage) -- 2502
	if backLabel == nil then -- 2502
		backLabel = "返回标题" -- 2512
	end -- 2512
	if canLaunchStage == nil then -- 2512
		canLaunchStage = true -- 2513
	end -- 2513
	self.tutorialBook.modeTab = self.controlsTab -- 2515
	self.tutorialBook.modeTabManual = self.controlsTabManual -- 2516
	local res = self.tutorialBook:updateAndDraw( -- 2517
		{ -- 2518
			dt = dt, -- 2519
			left = frame.keys.left, -- 2520
			right = frame.keys.right, -- 2521
			up = frame.keys.up, -- 2522
			down = frame.keys.down, -- 2523
			confirm = frame.keys.confirm, -- 2524
			back = frame.back, -- 2525
			prevTab = frame.prevTab, -- 2526
			nextTab = frame.nextTab, -- 2527
			click = frame.click, -- 2528
			rightClick = frame.rightClick, -- 2529
			inside = frame.inside, -- 2530
			pointer = frame.pointer, -- 2531
			wheelY = frame.wheelY, -- 2532
			swipeLeft = frame.swipeLeft, -- 2533
			swipeRight = frame.swipeRight, -- 2534
			mode = frame.mode, -- 2535
			layout = frame.layout, -- 2536
			safe = frame.safe -- 2537
		}, -- 2537
		uiDraw, -- 2539
		uiInkDraw, -- 2540
		uiArt, -- 2541
		uiGlow, -- 2542
		texts, -- 2543
		w, -- 2544
		h, -- 2545
		canLaunchStage, -- 2546
		backLabel, -- 2547
		function(kind) return self:emitSound(kind) end -- 2548
	) -- 2548
	self.controlsTab = self.tutorialBook.modeTab -- 2550
	self.controlsTabManual = self.tutorialBook.modeTabManual -- 2551
	if res == "back" then -- 2551
		return {type = "backTitle"} -- 2553
	end -- 2553
	if res == "startTutorial" then -- 2553
		return {type = "startTutorial"} -- 2556
	end -- 2556
	return {type = "none"} -- 2558
end -- 2502
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2562
	if frame.back then -- 2562
		self:emitSound("back") -- 2574
		return true -- 2575
	end -- 2575
	local target = getActiveTarget() -- 2578
	local rows = target:settingsRows() -- 2579
	local s = input.settings -- 2580
	if self.settingsSelected >= #rows then -- 2580
		self.settingsSelected = 0 -- 2582
	end -- 2582
	uiDraw:drawRect( -- 2585
		Rect(0, 0, w, h), -- 2585
		Color(10, 12, 19, 206) -- 2585
	) -- 2585
	local marginX = math.max( -- 2587
		96, -- 2587
		56 + math.max(frame.safe.left, frame.safe.right) -- 2587
	) -- 2587
	local topHeadY = h - 52 - frame.safe.top * 0.35 -- 2588
	local topLineY = topHeadY - 28 -- 2589
	texts:put( -- 2590
		"banner", -- 2590
		target:settingsHeaderTitle(), -- 2590
		marginX, -- 2590
		topHeadY, -- 2590
		toColor(PALETTE.textBright), -- 2590
		0, -- 2590
		0.5, -- 2590
		"Left", -- 2590
		4, -- 2590
		0.96, -- 2590
		0.1 -- 2590
	) -- 2590
	local curSummary = target:settingsHeaderSummary(input.inputMode, s) -- 2591
	texts:put( -- 2592
		"xs", -- 2592
		curSummary, -- 2592
		marginX + 224, -- 2592
		topHeadY - 4, -- 2592
		toColor(PALETTE.amberCore), -- 2592
		0, -- 2592
		0.5, -- 2592
		"Left", -- 2592
		1.4, -- 2592
		0.88, -- 2592
		0.08 -- 2592
	) -- 2592
	drawHairline( -- 2593
		uiInkDraw, -- 2593
		uiArt, -- 2593
		"set_top_line", -- 2593
		w * 0.5, -- 2593
		topLineY, -- 2593
		w - marginX * 2, -- 2593
		PALETTE.silkDim, -- 2593
		0.6, -- 2593
		true, -- 2593
		2 -- 2593
	) -- 2593
	local panelW = math.min(760, w - marginX * 2) -- 2595
	local panelX = (w - panelW) * 0.5 -- 2596
	local touchRows = frame.mode == "touch" -- 2597
	local baseRowH = touchRows and 38 or 34 -- 2598
	local defaultStep = #rows <= 6 and 48 or (touchRows and 41 or 39) -- 2599
	local topListY = topLineY - 12 -- 2601
	local footerClearY = 42 + frame.safe.bottom * 0.45 + 22 -- 2602
	local availListH = math.max(140, topListY - footerClearY) -- 2603
	local rowStep = #rows > 0 and math.min( -- 2604
		defaultStep, -- 2605
		math.floor(availListH / #rows) -- 2605
	) or defaultStep -- 2605
	local rowH = math.min( -- 2607
		baseRowH, -- 2607
		math.max(25, rowStep - 4) -- 2607
	) -- 2607
	local firstY = topListY - rowH -- 2608
	local boxes = {} -- 2610
	local i = 0 -- 2611
	do -- 2611
		i = 0 -- 2612
		while i < #rows do -- 2612
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 2613
			i = i + 1 -- 2612
		end -- 2612
	end -- 2612
	local decMinX = panelX + panelW - (touchRows and 286 or 210) -- 2615
	local incMinX = panelX + panelW - (touchRows and 145 or 96) -- 2616
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 2617
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 2618
	local prevSetSel = self.settingsSelected -- 2619
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 2620
	if self.settingsSelected ~= prevSetSel then -- 2620
		self:emitSound("hover") -- 2622
	end -- 2622
	local function applyDelta(rowId, delta) -- 2625
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 2626
		if res == "back" then -- 2626
			self:emitSound("back") -- 2628
			return true -- 2629
		end -- 2629
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 2629
			self:onAudioSettingsChanged(input) -- 2632
		end -- 2632
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 2632
			self:onAssistSettingsChanged(input) -- 2635
		end -- 2635
		if res == "control" and self.onControlSettingsChanged ~= nil then -- 2635
			self:onControlSettingsChanged(input, rowId) -- 2638
		end -- 2638
		if res == "viewport" and self.onViewportSettingsChanged ~= nil then -- 2638
			self:onViewportSettingsChanged(input) -- 2641
		end -- 2641
		if res == "display" then -- 2641
			if self.onToggleFullscreen ~= nil then -- 2641
				self:onToggleFullscreen() -- 2645
			elseif canToggleFullscreen() then -- 2645
				do -- 2645
					pcall(function() -- 2645
						App.fullScreen = not App.fullScreen -- 2648
					end) -- 2648
				end -- 2648
			end -- 2648
		end -- 2648
		if res ~= "none" then -- 2648
			self:emitSound("toggle") -- 2655
		end -- 2655
		return false -- 2657
	end -- 2625
	do -- 2625
		i = 0 -- 2660
		while i < #rows do -- 2660
			local row = rows[i + 1] -- 2661
			local box = boxes[i + 1] -- 2662
			local cy = box.y + box.height * 0.5 -- 2663
			local active = self.settingsSelected == i -- 2664
			if active then -- 2664
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2667
				drawSilkRibbon( -- 2668
					uiDraw, -- 2668
					uiArt, -- 2668
					"set_rib_" .. tostring(i), -- 2668
					panelX + panelW * 0.5, -- 2668
					cy, -- 2668
					panelW + 24, -- 2668
					rowH, -- 2668
					PALETTE.rougeSoft, -- 2668
					0.48 * breathe, -- 2668
					0 -- 2668
				) -- 2668
				drawHairline( -- 2669
					uiInkDraw, -- 2669
					uiArt, -- 2669
					"set_line_" .. tostring(i), -- 2669
					panelX + panelW * 0.5, -- 2669
					box.y + 3, -- 2669
					panelW - 24, -- 2669
					PALETTE.silkLine, -- 2669
					0.42 * breathe, -- 2669
					false, -- 2669
					2 -- 2669
				) -- 2669
				drawBlossomDot( -- 2670
					uiInkDraw, -- 2670
					uiArt, -- 2670
					"set_dot_" .. tostring(i), -- 2670
					panelX + 18, -- 2670
					cy, -- 2670
					14, -- 2670
					PALETTE.rouge, -- 2670
					0.96, -- 2670
					4 -- 2670
				) -- 2670
				fillRadialGlow( -- 2671
					uiGlow, -- 2671
					panelX + 18, -- 2671
					cy, -- 2671
					20, -- 2671
					14, -- 2671
					toColor(PALETTE.rouge, 24 * breathe), -- 2671
					Color(182, 58, 56, 0), -- 2671
					10 -- 2671
				) -- 2671
			else -- 2671
				drawBlossomDot( -- 2673
					uiInkDraw, -- 2673
					uiArt, -- 2673
					"set_dot_" .. tostring(i), -- 2673
					panelX + 18, -- 2673
					cy, -- 2673
					7, -- 2673
					PALETTE.silkDim, -- 2673
					0.42, -- 2673
					3 -- 2673
				) -- 2673
			end -- 2673
			texts:put( -- 2676
				"sm", -- 2677
				row.title, -- 2678
				panelX + 42, -- 2679
				cy, -- 2680
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2681
				0, -- 2682
				0.5, -- 2683
				"Left", -- 2684
				active and 2.4 or 1.6, -- 2685
				active and 1 or 0.88, -- 2686
				0.08 -- 2687
			) -- 2687
			local rawVal = target:settingsValueText(row.id, s, input.inputMode) -- 2690
			local val = row.id == "aspectMode" and input:getStageViewport().isPortrait and rawVal .. "（横屏生效）" or rawVal -- 2691
			if val ~= "" then -- 2691
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 2695
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 2696
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 2697
				if frame.mode == "touch" then -- 2697
					local decRect = Rect(decMinX, box.y + 2, 46, box.height - 4) -- 2699
					local incRect = Rect(panelX + panelW - 50, box.y + 2, 46, box.height - 4) -- 2700
					uiInkDraw:drawRect( -- 2701
						decRect, -- 2701
						hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 2701
						0.9, -- 2701
						toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 2701
					) -- 2701
					uiInkDraw:drawRect( -- 2702
						incRect, -- 2702
						hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 2702
						0.9, -- 2702
						toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 2702
					) -- 2702
					texts:put( -- 2703
						"sm", -- 2703
						"-", -- 2703
						decRect.x + decRect.width * 0.5, -- 2703
						cy, -- 2703
						toColor(PALETTE.textBright), -- 2703
						0.5, -- 2703
						0.5, -- 2703
						"Center", -- 2703
						0.4, -- 2703
						0.95, -- 2703
						0.06 -- 2703
					) -- 2703
					texts:put( -- 2704
						"sm", -- 2704
						"+", -- 2704
						incRect.x + incRect.width * 0.5, -- 2704
						cy, -- 2704
						toColor(PALETTE.textBright), -- 2704
						0.5, -- 2704
						0.5, -- 2704
						"Center", -- 2704
						0.4, -- 2704
						0.95, -- 2704
						0.06 -- 2704
					) -- 2704
					local valCenterX = (decRect.x + decRect.width + incRect.x) * 0.5 -- 2705
					texts:put( -- 2706
						"sm", -- 2706
						val, -- 2706
						valCenterX, -- 2706
						cy, -- 2706
						toColor(valCol), -- 2706
						0.5, -- 2706
						0.5, -- 2706
						"Center", -- 2706
						0.8, -- 2706
						active and 1 or 0.88, -- 2706
						0.08 -- 2706
					) -- 2706
				else -- 2706
					if hoverDec then -- 2706
						uiInkDraw:drawRect( -- 2709
							Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 2709
							toColor(PALETTE.rougeSoft, 90), -- 2709
							0.8, -- 2709
							toColor(PALETTE.amberCore, 165) -- 2709
						) -- 2709
					elseif hoverInc then -- 2709
						uiInkDraw:drawRect( -- 2711
							Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 2711
							toColor(PALETTE.rougeSoft, 90), -- 2711
							0.8, -- 2711
							toColor(PALETTE.amberCore, 165) -- 2711
						) -- 2711
					end -- 2711
					local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 2713
					texts:put( -- 2714
						"sm", -- 2714
						decorated, -- 2714
						panelX + panelW - 24, -- 2714
						cy, -- 2714
						toColor(valCol), -- 2714
						1, -- 2714
						0.5, -- 2714
						"Right", -- 2714
						1, -- 2714
						active and 1 or 0.86, -- 2714
						0.08 -- 2714
					) -- 2714
				end -- 2714
			end -- 2714
			i = i + 1 -- 2660
		end -- 2660
	end -- 2660
	local backY = 40 + frame.safe.bottom * 0.45 -- 2719
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 2720
	texts:put( -- 2721
		"xs", -- 2721
		hint, -- 2721
		w * 0.5, -- 2721
		backY + 14, -- 2721
		toColor(PALETTE.textDim), -- 2721
		0.5, -- 2721
		0.5, -- 2721
		"Center", -- 2721
		1.2, -- 2721
		0.84, -- 2721
		0.08 -- 2721
	) -- 2721
	if frame.rightClick then -- 2721
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 2721
			self.settingsSelected = hoverRow -- 2725
			applyDelta(rows[hoverRow + 1].id, -1) -- 2726
			self:resetInput() -- 2727
			return false -- 2728
		end -- 2728
		self:emitSound("back") -- 2730
		return true -- 2731
	end -- 2731
	if wheelOnValueRow then -- 2731
		self.settingsSelected = hoverRow -- 2734
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 2735
		self:resetInput() -- 2736
		return false -- 2737
	end -- 2737
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2740
	if hit >= 0 then -- 2740
		self.settingsSelected = hit -- 2742
		local rowId = rows[hit + 1].id -- 2743
		local clickDelta = 2 -- 2744
		if rowId ~= "back" then -- 2744
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 2744
				clickDelta = -1 -- 2747
			elseif frame.pointer.x >= incMinX then -- 2747
				clickDelta = 1 -- 2749
			end -- 2749
		end -- 2749
		if applyDelta(rowId, clickDelta) then -- 2749
			return true -- 2753
		end -- 2753
		self:resetInput() -- 2755
		return false -- 2756
	end -- 2756
	if frame.keys.left or frame.prevTab then -- 2756
		local id = rows[self.settingsSelected + 1].id -- 2759
		if id ~= "back" then -- 2759
			applyDelta(id, -1) -- 2761
			self:resetInput() -- 2762
		end -- 2762
		return false -- 2764
	end -- 2764
	if frame.keys.right or frame.nextTab then -- 2764
		local id = rows[self.settingsSelected + 1].id -- 2767
		if id ~= "back" then -- 2767
			applyDelta(id, 1) -- 2769
			self:resetInput() -- 2770
		end -- 2770
		return false -- 2772
	end -- 2772
	if frame.keys.confirm then -- 2772
		local id = rows[self.settingsSelected + 1].id -- 2775
		if applyDelta(id, 2) then -- 2775
			return true -- 2777
		end -- 2777
		self:resetInput() -- 2779
		return false -- 2780
	end -- 2780
	return false -- 2782
end -- 2562
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots, isTutorialStage) -- 2790
	if assistHintsEnabled == nil then -- 2790
		assistHintsEnabled = true -- 2801
	end -- 2801
	if safeUi == nil then -- 2801
		safeUi = ZERO_SAFE_INSETS -- 2803
	end -- 2803
	if isMaleRoguelike == nil then -- 2803
		isMaleRoguelike = false -- 2804
	end -- 2804
	if showLedgerEntry == nil then -- 2804
		showLedgerEntry = false -- 2805
	end -- 2805
	if canSaveSlots == nil then -- 2805
		canSaveSlots = false -- 2807
	end -- 2807
	if isTutorialStage == nil then -- 2807
		isTutorialStage = false -- 2808
	end -- 2808
	self.time = self.time + dt -- 2810
	local frame = self:readFrame(input, uiScale, safeUi) -- 2811
	if self.unsavedExit ~= nil then -- 2811
		return self:drawUnsavedExit( -- 2814
			self.unsavedExit, -- 2814
			frame, -- 2814
			uiDraw, -- 2814
			uiInkDraw, -- 2814
			uiArt, -- 2814
			texts, -- 2814
			w, -- 2814
			h -- 2814
		) -- 2814
	end -- 2814
	if self.pauseShowControls then -- 2814
		local ctrlAct = self:drawControls( -- 2818
			dt, -- 2818
			frame, -- 2818
			uiDraw, -- 2818
			uiInkDraw, -- 2818
			uiArt, -- 2818
			uiGlow, -- 2818
			texts, -- 2818
			w, -- 2818
			h, -- 2818
			"返回暂停", -- 2818
			false -- 2818
		) -- 2818
		if ctrlAct.type == "backTitle" then -- 2818
			self.pauseShowControls = false -- 2820
			self:resetInput() -- 2821
		end -- 2821
		return {type = "none"} -- 2823
	end -- 2823
	if self.pauseShowSettings then -- 2823
		if self:drawPauseSettings( -- 2823
			frame, -- 2827
			input, -- 2827
			uiDraw, -- 2827
			uiInkDraw, -- 2827
			uiArt, -- 2827
			uiGlow, -- 2827
			texts, -- 2827
			w, -- 2827
			h -- 2827
		) then -- 2827
			self.pauseShowSettings = false -- 2828
			self:resetInput() -- 2829
		end -- 2829
		return {type = "none"} -- 2831
	end -- 2831
	if self.pauseShowSaves then -- 2831
		local saveAct = self:drawSavesPanel( -- 2835
			frame, -- 2835
			uiDraw, -- 2835
			uiInkDraw, -- 2835
			uiArt, -- 2835
			uiGlow, -- 2835
			texts, -- 2835
			w, -- 2835
			h, -- 2835
			true, -- 2835
			canSaveSlots -- 2835
		) -- 2835
		if saveAct.type == "backPause" then -- 2835
			self.pauseShowSaves = false -- 2837
			self:resetInput() -- 2838
			return {type = "none"} -- 2839
		end -- 2839
		if saveAct.type == "loadSlot" then -- 2839
			self.pauseShowSaves = false -- 2842
			return saveAct -- 2843
		end -- 2843
		return saveAct -- 2845
	end -- 2845
	if frame.back or frame.rightClick then -- 2845
		self.pauseShowControls = false -- 2849
		self.pauseShowSettings = false -- 2850
		self.pauseShowSaves = false -- 2851
		self:emitSound("pauseClose") -- 2852
		return {type = "resume"} -- 2853
	end -- 2853
	local allowFs = canToggleFullscreen() -- 2856
	local allowQuit = canQuitApp() -- 2857
	local pauseItems = __TS__ArrayFilter( -- 2858
		PAUSE_ITEMS, -- 2858
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) and (not isTutorialStage or item.id ~= "saves") end -- 2858
	) -- 2858
	if self.pauseSelected >= #pauseItems then -- 2858
		self.pauseSelected = 0 -- 2865
	end -- 2865
	uiDraw:drawRect( -- 2868
		Rect(0, 0, w, h), -- 2868
		Color(8, 10, 16, 102) -- 2868
	) -- 2868
	fillHGradRect( -- 2869
		uiDraw, -- 2869
		0, -- 2869
		0, -- 2869
		w * 0.27 + frame.safe.left, -- 2869
		h, -- 2869
		Color(9, 11, 18, 232), -- 2869
		Color(10, 13, 21, 198) -- 2869
	) -- 2869
	fillHGradRect( -- 2870
		uiDraw, -- 2870
		w * 0.27 + frame.safe.left, -- 2870
		0, -- 2870
		w * 0.21, -- 2870
		h, -- 2870
		Color(10, 13, 21, 198), -- 2870
		Color(10, 13, 21, 0) -- 2870
	) -- 2870
	local menuX = 110 + frame.safe.left * 0.6 -- 2872
	local veryCompact = #pauseItems >= 10 -- 2873
	local compact = #pauseItems > 8 -- 2874
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 2875
	uiArt:tryPlace( -- 2876
		"ink_vstream", -- 2876
		"pause_vstream", -- 2876
		menuX - 32, -- 2876
		h * 0.5, -- 2876
		34, -- 2876
		h * 0.78, -- 2876
		{ -- 2876
			color = toColor(PALETTE.silkDim), -- 2877
			opacity = 0.48, -- 2877
			layer = 1 -- 2877
		} -- 2877
	) -- 2877
	drawMistCurve( -- 2879
		uiArt, -- 2879
		"pause_mist", -- 2879
		menuX + 118, -- 2879
		headY - 8, -- 2879
		290, -- 2879
		72, -- 2879
		PALETTE.jadeMist, -- 2879
		0.2, -- 2879
		-1 -- 2879
	) -- 2879
	texts:put( -- 2881
		"banner", -- 2881
		"暂歇", -- 2881
		menuX + 16, -- 2881
		headY, -- 2881
		toColor(PALETTE.textBright), -- 2881
		0, -- 2881
		0.5, -- 2881
		"Left", -- 2881
		10, -- 2881
		0.98, -- 2881
		0.1 -- 2881
	) -- 2881
	texts:put( -- 2882
		"xs", -- 2882
		"月夜暂驻 · 卷页留痕", -- 2882
		menuX + 18, -- 2882
		headY - 36, -- 2882
		toColor(PALETTE.textDim), -- 2882
		0, -- 2882
		0.5, -- 2882
		"Left", -- 2882
		2, -- 2882
		0.8, -- 2882
		0.08 -- 2882
	) -- 2882
	drawHairline( -- 2883
		uiInkDraw, -- 2883
		uiArt, -- 2883
		"pause_div", -- 2883
		menuX + 124, -- 2883
		headY - 56, -- 2883
		240, -- 2883
		PALETTE.silkDim, -- 2883
		0.58, -- 2883
		true, -- 2883
		2 -- 2883
	) -- 2883
	local touchPause = frame.mode == "touch" -- 2885
	local rowStep = veryCompact and (touchPause and 39 or 37) or (compact and 42 or 46) -- 2886
	local rowH = veryCompact and (touchPause and 36 or 32) or (compact and (touchPause and 40 or 36) or 38) -- 2887
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 2888
	local boxes = {} -- 2889
	local i = 0 -- 2890
	do -- 2890
		i = 0 -- 2891
		while i < #pauseItems do -- 2891
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH) -- 2892
			i = i + 1 -- 2891
		end -- 2891
	end -- 2891
	local prevPauseSel = self.pauseSelected -- 2894
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 2895
	if self.pauseSelected ~= prevPauseSel then -- 2895
		self:emitSound("hover") -- 2897
	end -- 2897
	do -- 2897
		i = 0 -- 2900
		while i < #pauseItems do -- 2900
			local iy = boxes[i + 1].y -- 2901
			local active = self.pauseSelected == i -- 2902
			local cy = iy + rowH * 0.5 -- 2903
			local shiftX = active and 10 or 0 -- 2904
			local item = pauseItems[i + 1] -- 2905
			local label = item.zh -- 2906
			if item.id == "retry" and isTutorialStage then -- 2906
				label = "重练当前小节" -- 2908
			elseif item.id == "chapters" and isTutorialStage then -- 2908
				label = "跳过当前小节" -- 2910
			elseif item.id == "retry" and isMaleRoguelike then -- 2910
				label = "重开本轮护送" -- 2912
			elseif item.id == "assist" then -- 2912
				label = assistHintsEnabled and "游戏辅助：开" or "游戏辅助：关" -- 2914
			elseif item.id == "fullscreen" then -- 2914
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 2916
			elseif item.id == "settings" then -- 2916
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 2918
			end -- 2918
			if active then -- 2918
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2922
				drawSilkRibbon( -- 2923
					uiDraw, -- 2923
					uiArt, -- 2923
					"pause_rib_" .. tostring(i), -- 2923
					menuX + 116, -- 2923
					cy, -- 2923
					282, -- 2923
					rowH, -- 2923
					PALETTE.rougeSoft, -- 2923
					0.54 * breathe, -- 2923
					0 -- 2923
				) -- 2923
				drawHairline( -- 2924
					uiInkDraw, -- 2924
					uiArt, -- 2924
					"pause_line_" .. tostring(i), -- 2924
					menuX + 106, -- 2924
					iy + 3, -- 2924
					210, -- 2924
					PALETTE.silkLine, -- 2924
					0.42 * breathe, -- 2924
					false, -- 2924
					2 -- 2924
				) -- 2924
				drawBlossomDot( -- 2925
					uiInkDraw, -- 2925
					uiArt, -- 2925
					"pause_dot_" .. tostring(i), -- 2925
					menuX + 12, -- 2925
					cy, -- 2925
					15, -- 2925
					PALETTE.rouge, -- 2925
					0.96, -- 2925
					4 -- 2925
				) -- 2925
				fillRadialGlow( -- 2926
					uiGlow, -- 2926
					menuX + 12, -- 2926
					cy, -- 2926
					22, -- 2926
					16, -- 2926
					toColor(PALETTE.rouge, 26 * breathe), -- 2926
					Color(182, 58, 56, 0), -- 2926
					10 -- 2926
				) -- 2926
			else -- 2926
				drawBlossomDot( -- 2928
					uiInkDraw, -- 2928
					uiArt, -- 2928
					"pause_dot_" .. tostring(i), -- 2928
					menuX + 12, -- 2928
					cy, -- 2928
					8, -- 2928
					PALETTE.silkDim, -- 2928
					0.4, -- 2928
					3 -- 2928
				) -- 2928
			end -- 2928
			texts:put( -- 2931
				compact and "sm" or "md", -- 2932
				label, -- 2933
				menuX + 32 + shiftX, -- 2934
				cy, -- 2935
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2936
				0, -- 2937
				0.5, -- 2938
				"Left", -- 2939
				active and 3.4 or 2.2, -- 2940
				active and 1 or 0.88, -- 2941
				0.1 -- 2942
			) -- 2942
			i = i + 1 -- 2900
		end -- 2900
	end -- 2900
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 2946
	texts:put( -- 2947
		"xs", -- 2947
		pauseFooter, -- 2947
		menuX + 12, -- 2947
		38 + frame.safe.bottom * 0.4, -- 2947
		toColor(PALETTE.textDim), -- 2947
		0, -- 2947
		0.5, -- 2947
		"Left", -- 2947
		1.2, -- 2947
		0.86, -- 2947
		0.08 -- 2947
	) -- 2947
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2949
	if hit >= 0 or frame.keys.confirm then -- 2949
		local idx = hit >= 0 and hit or self.pauseSelected -- 2951
		local id = pauseItems[idx + 1].id -- 2952
		if id == "controls" then -- 2952
			self.tutorialBook:reset(frame.mode) -- 2954
			self.controlsTab = self.tutorialBook.modeTab -- 2955
			self.controlsTabManual = false -- 2956
			self.pauseShowControls = true -- 2957
			self:emitSound("confirm") -- 2958
			self:resetInput() -- 2959
			return {type = "none"} -- 2960
		end -- 2960
		if id == "settings" then -- 2960
			self:openPauseSettings() -- 2963
			self:emitSound("confirm") -- 2964
			return {type = "none"} -- 2965
		end -- 2965
		if id == "saves" then -- 2965
			self:openSaves(true) -- 2968
			self:emitSound("confirm") -- 2969
			return {type = "none"} -- 2970
		end -- 2970
		if id == "ledger" then -- 2970
			if onOpenLedger ~= nil then -- 2970
				onOpenLedger() -- 2974
			end -- 2974
			self.pauseShowControls = false -- 2976
			self.pauseShowSettings = false -- 2977
			self:emitSound("confirm") -- 2978
			return {type = "resume"} -- 2979
		end -- 2979
		if id == "assist" then -- 2979
			if onToggleAssist ~= nil then -- 2979
				onToggleAssist() -- 2983
			end -- 2983
			self:emitSound("toggle") -- 2985
			self:resetInput() -- 2986
			return {type = "none"} -- 2987
		end -- 2987
		if id == "fullscreen" then -- 2987
			self:emitSound("toggle") -- 2990
			self:resetInput() -- 2991
			return {type = "toggleFullscreen"} -- 2992
		end -- 2992
		self.pauseShowControls = false -- 2994
		self.pauseShowSettings = false -- 2995
		if id == "resume" then -- 2995
			self:emitSound("pauseClose") -- 2996
			return {type = "resume"} -- 2996
		end -- 2996
		if id == "retry" then -- 2996
			self:emitSound("confirm") -- 2998
			return {type = isTutorialStage and "tutorialResetStep" or "retry"} -- 2999
		end -- 2999
		if id == "chapters" then -- 2999
			self:emitSound("confirm") -- 3002
			return {type = isTutorialStage and "tutorialSkipStep" or "openChapters"} -- 3003
		end -- 3003
		if id == "quit" then -- 3003
			self:emitSound("back") -- 3005
			return {type = "quit"} -- 3005
		end -- 3005
		self:emitSound("back") -- 3006
		return {type = "toTitle"} -- 3007
	end -- 3007
	return {type = "none"} -- 3009
end -- 2790
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3016
	if frame.back or frame.rightClick then -- 3016
		self:emitSound("back") -- 3027
		return {type = "backTitle"} -- 3028
	end -- 3028
	uiDraw:drawRect( -- 3032
		Rect(0, 0, w, h), -- 3032
		Color(7, 9, 15, 214) -- 3032
	) -- 3032
	local cx = w * 0.5 -- 3033
	local reunion = self.epilogueEnding == "reunion" -- 3034
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 3035
	drawMistCurve( -- 3036
		uiArt, -- 3036
		"ep_mist", -- 3036
		cx, -- 3036
		h * 0.62, -- 3036
		620, -- 3036
		120, -- 3036
		accentCol, -- 3036
		0.2, -- 3036
		0 -- 3036
	) -- 3036
	fillRadialGlow( -- 3037
		uiGlow, -- 3037
		cx, -- 3037
		h * 0.68, -- 3037
		220, -- 3037
		140, -- 3037
		toColor(accentCol, 28), -- 3037
		Color(10, 14, 22, 0), -- 3037
		18 -- 3037
	) -- 3037
	local titleY = h * 0.72 -- 3040
	texts:put( -- 3041
		"title", -- 3041
		"向西守望", -- 3041
		cx - 18, -- 3041
		titleY, -- 3041
		toColor(PALETTE.textBright), -- 3041
		0.5, -- 3041
		0.5, -- 3041
		"Center", -- 3041
		12, -- 3041
		0.98, -- 3041
		0.12 -- 3041
	) -- 3041
	drawLoneSeal( -- 3042
		uiInkDraw, -- 3042
		uiArt, -- 3042
		texts, -- 3042
		"ep_seal", -- 3042
		cx + 148, -- 3042
		titleY - 2, -- 3042
		24, -- 3042
		46, -- 3042
		"守", -- 3042
		"望", -- 3042
		PALETTE.sealRed, -- 3042
		PALETTE.sealText, -- 3042
		0.94, -- 3042
		4 -- 3042
	) -- 3042
	drawHairline( -- 3043
		uiInkDraw, -- 3043
		uiArt, -- 3043
		"ep_div", -- 3043
		cx, -- 3043
		titleY - 46, -- 3043
		360, -- 3043
		PALETTE.silkDim, -- 3043
		0.62, -- 3043
		true, -- 3043
		2 -- 3043
	) -- 3043
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 3045
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 3046
	texts:put( -- 3049
		"md", -- 3049
		endingTitle, -- 3049
		cx, -- 3049
		titleY - 76, -- 3049
		toColor(PALETTE.amberCore), -- 3049
		0.5, -- 3049
		0.5, -- 3049
		"Center", -- 3049
		3.2, -- 3049
		0.96, -- 3049
		0.08 -- 3049
	) -- 3049
	texts:put( -- 3050
		"sm", -- 3050
		verse, -- 3050
		cx, -- 3050
		titleY - 114, -- 3050
		toColor(PALETTE.textMid), -- 3050
		0.5, -- 3050
		0.5, -- 3050
		"Center", -- 3050
		1, -- 3050
		0.92, -- 3050
		0.08 -- 3050
	) -- 3050
	if self.epilogueBothCleared then -- 3050
		drawSilkVeil( -- 3053
			uiDraw, -- 3053
			uiArt, -- 3053
			"ep_well_veil", -- 3053
			cx, -- 3053
			titleY - 152, -- 3053
			560, -- 3053
			30, -- 3053
			PALETTE.inkWarm, -- 3053
			0.68, -- 3053
			0 -- 3053
		) -- 3053
		texts:put( -- 3054
			"xs", -- 3054
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光", -- 3054
			cx, -- 3054
			titleY - 152, -- 3054
			toColor(PALETTE.cyanCore), -- 3054
			0.5, -- 3054
			0.5, -- 3054
			"Center", -- 3054
			1, -- 3054
			0.9, -- 3054
			0.08 -- 3054
		) -- 3054
	end -- 3054
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 3057
	local btnW = 286 -- 3062
	local btnH = 44 -- 3063
	local gap = 14 -- 3064
	local baseY = math.max(150, h * 0.34) -- 3065
	local boxes = {} -- 3066
	local i = 0 -- 3067
	do -- 3067
		i = 0 -- 3068
		while i < #items do -- 3068
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 3069
			i = i + 1 -- 3068
		end -- 3068
	end -- 3068
	local prevEpSel = self.epilogueSelected -- 3071
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 3072
	if self.epilogueSelected ~= prevEpSel then -- 3072
		self:emitSound("hover") -- 3074
	end -- 3074
	do -- 3074
		i = 0 -- 3077
		while i < #items do -- 3077
			local box = boxes[i + 1] -- 3078
			local active = self.epilogueSelected == i -- 3079
			local cy = box.y + box.height * 0.5 -- 3080
			if active then -- 3080
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 3082
				drawSilkRibbon( -- 3083
					uiDraw, -- 3083
					uiArt, -- 3083
					"ep_rib_" .. tostring(i), -- 3083
					cx, -- 3083
					cy, -- 3083
					btnW + 24, -- 3083
					btnH, -- 3083
					PALETTE.rougeSoft, -- 3083
					0.62 * breathe, -- 3083
					0 -- 3083
				) -- 3083
				drawHairline( -- 3084
					uiInkDraw, -- 3084
					uiArt, -- 3084
					"ep_line_" .. tostring(i), -- 3084
					cx, -- 3084
					box.y + 3, -- 3084
					btnW - 44, -- 3084
					PALETTE.silkLine, -- 3084
					0.48 * breathe, -- 3084
					false, -- 3084
					2 -- 3084
				) -- 3084
				drawBlossomDot( -- 3085
					uiInkDraw, -- 3085
					uiArt, -- 3085
					"ep_dot_" .. tostring(i), -- 3085
					box.x + 22, -- 3085
					cy, -- 3085
					13, -- 3085
					PALETTE.rouge, -- 3085
					0.96, -- 3085
					4 -- 3085
				) -- 3085
			else -- 3085
				drawSilkVeil( -- 3087
					uiDraw, -- 3087
					uiArt, -- 3087
					"ep_idle_" .. tostring(i), -- 3087
					cx, -- 3087
					cy, -- 3087
					btnW, -- 3087
					btnH - 2, -- 3087
					PALETTE.inkWash, -- 3087
					0.58, -- 3087
					0 -- 3087
				) -- 3087
				drawBlossomDot( -- 3088
					uiInkDraw, -- 3088
					uiArt, -- 3088
					"ep_dot_" .. tostring(i), -- 3088
					box.x + 22, -- 3088
					cy, -- 3088
					8, -- 3088
					PALETTE.silkDim, -- 3088
					0.42, -- 3088
					3 -- 3088
				) -- 3088
			end -- 3088
			texts:put( -- 3090
				"sm", -- 3091
				items[i + 1].zh, -- 3092
				cx + 6, -- 3093
				cy, -- 3094
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 3095
				0.5, -- 3096
				0.5, -- 3097
				"Center", -- 3098
				active and 2.6 or 1.6, -- 3099
				active and 1 or 0.88, -- 3100
				0.08 -- 3101
			) -- 3101
			i = i + 1 -- 3077
		end -- 3077
	end -- 3077
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 3105
	texts:put( -- 3106
		"xs", -- 3106
		footer, -- 3106
		cx, -- 3106
		38 + frame.safe.bottom * 0.4, -- 3106
		toColor(PALETTE.textDim), -- 3106
		0.5, -- 3106
		0.5, -- 3106
		"Center", -- 3106
		1.2, -- 3106
		0.84, -- 3106
		0.08 -- 3106
	) -- 3106
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 3108
	if hit >= 0 or frame.keys.confirm then -- 3108
		local idx = hit >= 0 and hit or self.epilogueSelected -- 3110
		local id = items[idx + 1].id -- 3111
		if id == "history" then -- 3111
			self:emitSound("confirm") -- 3112
			return {type = "openHistory"} -- 3112
		end -- 3112
		if id == "replay" then -- 3112
			self:emitSound("start") -- 3113
			return {type = "replayStory"} -- 3113
		end -- 3113
		self:emitSound("back") -- 3114
		return {type = "backTitle"} -- 3115
	end -- 3115
	return {type = "none"} -- 3117
end -- 3016
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3124
	if frame.back or frame.rightClick then -- 3124
		self:emitSound("back") -- 3135
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3136
	end -- 3136
	local total = #HISTORY_CARDS -- 3139
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 or frame.swipeRight then -- 3139
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 3141
		self:emitSound("toggle") -- 3142
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 or frame.swipeLeft then -- 3142
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 3144
		self:emitSound("toggle") -- 3145
	end -- 3145
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 3147
	uiDraw:drawRect( -- 3149
		Rect(0, 0, w, h), -- 3149
		Color(7, 9, 15, 206) -- 3149
	) -- 3149
	local cx = w * 0.5 -- 3150
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 3151
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 3152
	local px = cx - pageW * 0.5 -- 3153
	local py = (h - pageH) * 0.5 + 14 -- 3154
	local midY = py + pageH * 0.5 -- 3155
	uiArt:tryPlace( -- 3157
		"ink_frame_mask", -- 3157
		"hist_shadow", -- 3157
		cx, -- 3157
		midY - 6, -- 3157
		pageW + 52, -- 3157
		pageH + 46, -- 3157
		{ -- 3157
			color = toColor(PALETTE.voidDark), -- 3158
			opacity = 0.84, -- 3158
			layer = -1 -- 3158
		} -- 3158
	) -- 3158
	if not uiArt:tryPlace( -- 3158
		"ink_song_paper", -- 3160
		"hist_paper", -- 3160
		cx, -- 3160
		midY, -- 3160
		pageW, -- 3160
		pageH, -- 3160
		{opacity = 0.98, layer = 1} -- 3160
	) then -- 3160
		uiDraw:drawRect( -- 3161
			Rect(px, py, pageW, pageH), -- 3161
			toColor(PALETTE.xuanPaper, 248), -- 3161
			1, -- 3161
			toColor(PALETTE.silkDim, 180) -- 3161
		) -- 3161
	end -- 3161
	fillRadialGlow( -- 3163
		uiGlow, -- 3163
		cx, -- 3163
		midY + 40, -- 3163
		260, -- 3163
		140, -- 3163
		Color(236, 224, 202, 16), -- 3163
		Color(236, 224, 202, 0), -- 3163
		14 -- 3163
	) -- 3163
	local inX = px + 42 -- 3166
	local inY = py + 32 -- 3167
	local inW = pageW - 84 -- 3168
	local inH = pageH - 64 -- 3169
	local redSilk = toColor(PALETTE.rouge, 118) -- 3170
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 3171
	uiInkDraw:drawRect( -- 3172
		Rect(inX, inY, inW, inH), -- 3172
		Color(0, 0, 0, 0), -- 3172
		0.95, -- 3172
		redSilk -- 3172
	) -- 3172
	uiInkDraw:drawRect( -- 3173
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 3173
		Color(0, 0, 0, 0), -- 3173
		0.55, -- 3173
		redSilkFaint -- 3173
	) -- 3173
	local headY = inY + inH - 30 -- 3176
	texts:put( -- 3177
		"md", -- 3177
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 3177
		inX + 20, -- 3177
		headY, -- 3177
		toColor(PALETTE.xuanInk), -- 3177
		0, -- 3177
		0.5, -- 3177
		"Left", -- 3177
		2, -- 3177
		0.96, -- 3177
		0 -- 3177
	) -- 3177
	texts:put( -- 3178
		"xs", -- 3178
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 3178
		inX + inW - 20, -- 3178
		headY, -- 3178
		toColor(PALETTE.rouge), -- 3178
		1, -- 3178
		0.5, -- 3178
		"Right", -- 3178
		1.8, -- 3178
		0.88, -- 3178
		0 -- 3178
	) -- 3178
	uiInkDraw:drawSegment( -- 3179
		Vec2(inX + 14, headY - 22), -- 3179
		Vec2(inX + inW - 14, headY - 22), -- 3179
		0.85, -- 3179
		redSilk -- 3179
	) -- 3179
	texts:put( -- 3182
		"xs", -- 3182
		card.subtitle, -- 3182
		inX + 20, -- 3182
		headY - 42, -- 3182
		toColor(PALETTE.xuanInkSub), -- 3182
		0, -- 3182
		0.5, -- 3182
		"Left", -- 3182
		1.4, -- 3182
		0.86, -- 3182
		0 -- 3182
	) -- 3182
	local function wrapZh(src, maxUnits) -- 3185
		local out = {} -- 3186
		local buf = "" -- 3187
		local units = 0 -- 3188
		local ci = 0 -- 3189
		while ci < #src do -- 3189
			local b = __TS__StringCharCodeAt(src, ci) -- 3191
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 3192
			local ch = __TS__StringSlice(src, ci, ci + step) -- 3193
			local u = b < 128 and 0.56 or 1.02 -- 3194
			if units + u > maxUnits and buf ~= "" then -- 3194
				out[#out + 1] = buf -- 3196
				buf = ch -- 3197
				units = u -- 3198
			else -- 3198
				buf = buf .. ch -- 3200
				units = units + u -- 3201
			end -- 3201
			ci = ci + step -- 3203
		end -- 3203
		if buf ~= "" then -- 3203
			out[#out + 1] = buf -- 3206
		end -- 3206
		return out -- 3208
	end -- 3185
	local charsPerLine = math.max( -- 3211
		24, -- 3211
		math.floor((inW - 44) / 20) -- 3211
	) -- 3211
	local cursorY = headY - 76 -- 3212
	local pi = 0 -- 3213
	do -- 3213
		pi = 0 -- 3214
		while pi < #card.paragraphs do -- 3214
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 3215
			local li = 0 -- 3216
			do -- 3216
				li = 0 -- 3217
				while li < #lines do -- 3217
					texts:put( -- 3218
						"sm", -- 3218
						lines[li + 1], -- 3218
						inX + 22, -- 3218
						cursorY, -- 3218
						toColor(PALETTE.xuanInk), -- 3218
						0, -- 3218
						0.5, -- 3218
						"Left", -- 3218
						0.6, -- 3218
						0.94, -- 3218
						0 -- 3218
					) -- 3218
					cursorY = cursorY - 30 -- 3219
					li = li + 1 -- 3217
				end -- 3217
			end -- 3217
			cursorY = cursorY - 12 -- 3221
			pi = pi + 1 -- 3214
		end -- 3214
	end -- 3214
	local footY = inY + 26 -- 3225
	uiInkDraw:drawSegment( -- 3226
		Vec2(inX + 14, footY + 20), -- 3226
		Vec2(inX + inW - 14, footY + 20), -- 3226
		0.6, -- 3226
		redSilkFaint -- 3226
	) -- 3226
	texts:put( -- 3227
		"xs", -- 3227
		card.footnote, -- 3227
		inX + 20, -- 3227
		footY, -- 3227
		toColor(PALETTE.xuanInkSub), -- 3227
		0, -- 3227
		0.5, -- 3227
		"Left", -- 3227
		0.4, -- 3227
		0.84, -- 3227
		0 -- 3227
	) -- 3227
	local touchNav = frame.mode == "touch" -- 3230
	local navH = touchNav and 44 or 34 -- 3231
	local navW = touchNav and 152 or 132 -- 3232
	local navY = math.max(24, py - (navH + 12)) -- 3233
	local prevBox = Rect(cx - navW - 158, navY, navW, navH) -- 3234
	local nextBox = Rect(cx + 158, navY, navW, navH) -- 3235
	local backBox = Rect(cx - 94, navY, 188, navH) -- 3236
	local function drawNavBtn(box, tag, label) -- 3238
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 3239
		drawSilkVeil( -- 3240
			uiDraw, -- 3240
			uiArt, -- 3240
			"hist_btn_" .. tag, -- 3240
			box.x + box.width * 0.5, -- 3240
			box.y + box.height * 0.5, -- 3240
			box.width, -- 3240
			box.height, -- 3240
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 3240
			hover and 0.86 or 0.72, -- 3240
			2 -- 3240
		) -- 3240
		texts:put( -- 3241
			"xs", -- 3241
			label, -- 3241
			box.x + box.width * 0.5, -- 3241
			box.y + box.height * 0.5, -- 3241
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 3241
			0.5, -- 3241
			0.5, -- 3241
			"Center", -- 3241
			1.4, -- 3241
			0.94, -- 3241
			0.08 -- 3241
		) -- 3241
		return hover and frame.click -- 3242
	end -- 3238
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 3238
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 3246
		self:emitSound("toggle") -- 3247
	end -- 3247
	if drawNavBtn(nextBox, "next", "下一篇") then -- 3247
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 3250
		self:emitSound("toggle") -- 3251
	end -- 3251
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 3251
		self:emitSound("back") -- 3254
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3255
	end -- 3255
	if frame.keys.confirm then -- 3255
		if self.historyCardIndex + 1 < total then -- 3255
			self.historyCardIndex = self.historyCardIndex + 1 -- 3260
			self:emitSound("toggle") -- 3261
		else -- 3261
			self:emitSound("back") -- 3263
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3264
		end -- 3264
	end -- 3264
	return {type = "none"} -- 3267
end -- 3124
return ____exports -- 3124