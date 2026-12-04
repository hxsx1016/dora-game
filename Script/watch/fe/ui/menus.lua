-- [ts]: menus.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayFindIndex = ____lualib.__TS__ArrayFindIndex -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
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
local ____save = require("Script.watch.save") -- 16
local formatPlayDuration = ____save.formatPlayDuration -- 19
local formatSavedAt = ____save.formatSavedAt -- 20
local listSaveSlots = ____save.listSaveSlots -- 21
local ____platform = require("Script.watch.platform") -- 23
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS -- 25
local canQuitApp = ____platform.canQuitApp -- 26
local canToggleFullscreen = ____platform.canToggleFullscreen -- 27
local getReleaseConfig = ____platform.getReleaseConfig -- 28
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
local TITLE_ITEMS = { -- 92
	{id = "start", zh = "开始游戏"}, -- 93
	{id = "chapters", zh = "选择章节"}, -- 94
	{id = "controls", zh = "操作说明"}, -- 95
	{id = "saves", zh = "读取存档"}, -- 96
	{id = "settings", zh = "游戏设置"}, -- 97
	{id = "quit", zh = "退出游戏"} -- 98
} -- 98
local CHAPTER_BLUEPRINTS = { -- 144
	{ -- 146
		key = "prologue", -- 147
		track = "common", -- 147
		col = 0, -- 147
		visualMode = "2d", -- 147
		lineTagOverride = "共通", -- 148
		volumeTagOverride = "共通篇 · 孤城夜行", -- 148
		ruleHint = "共通前半程：周戍血量跨房继承，抵达「城门 · 四十五秒」末尾判定双线走向。" -- 149
	}, -- 149
	{ -- 151
		key = "s1-crossroad", -- 152
		track = "common", -- 152
		col = 1, -- 152
		visualMode = "2d", -- 152
		lineTagOverride = "共通", -- 153
		volumeTagOverride = "共通篇 · 孤城夜行", -- 153
		ruleHint = "共通前半程：周戍血量跨房继承，抵达「城门 · 四十五秒」末尾判定双线走向。" -- 154
	}, -- 154
	{ -- 156
		key = "s2-drygoods", -- 157
		track = "common", -- 157
		col = 2, -- 157
		visualMode = "2d", -- 157
		lineTagOverride = "共通", -- 158
		volumeTagOverride = "共通篇 · 孤城夜行", -- 158
		ruleHint = "共通前半程：周戍血量跨房继承，抵达「城门 · 四十五秒」末尾判定双线走向。" -- 159
	}, -- 159
	{ -- 161
		key = "s3-archway", -- 162
		track = "common", -- 162
		col = 3, -- 162
		visualMode = "2d", -- 162
		lineTagOverride = "共通", -- 163
		volumeTagOverride = "共通篇 · 孤城夜行", -- 163
		ruleHint = "共通前半程：周戍血量跨房继承，抵达「城门 · 四十五秒」末尾判定双线走向。" -- 164
	}, -- 164
	{ -- 166
		key = "c1-yard", -- 167
		track = "common", -- 167
		col = 4, -- 167
		visualMode = "2d", -- 167
		lineTagOverride = "共通", -- 168
		volumeTagOverride = "共通篇 · 孤城夜行", -- 168
		ruleHint = "共通前半程：周戍血量跨房继承，抵达「城门 · 四十五秒」末尾判定双线走向。" -- 169
	}, -- 169
	{ -- 171
		key = "c2-granary", -- 172
		track = "common", -- 172
		col = 5, -- 172
		visualMode = "2d", -- 172
		lineTagOverride = "共通", -- 173
		volumeTagOverride = "共通篇 · 孤城夜行", -- 173
		ruleHint = "共通前半程：推车出棚后即入城门守点，保持满血将开启双人同行线。" -- 174
	}, -- 174
	{ -- 176
		key = "gate", -- 177
		track = "common", -- 177
		col = 6, -- 177
		visualMode = "2d", -- 177
		isHub = true, -- 177
		lineTagOverride = "分叉枢纽", -- 178
		volumeTagOverride = "共通终章 · 血量分叉枢纽", -- 178
		ruleHint = "分叉判定：守满 45 秒结束时满血(≥80%)入双人 2D 线，受伤(<80%)入小满 3D 线。" -- 179
	}, -- 179
	{ -- 182
		key = "gatepath", -- 183
		track = "soldier", -- 183
		col = 0, -- 183
		visualMode = "2d", -- 183
		lineTagOverride = "双人线", -- 184
		volumeTagOverride = "双人同行线 · 兄妹护送", -- 184
		ruleHint = "分支条件：城门守点结束血量 ≥ 80%（默认满血 3/3），牵手进入本线。" -- 185
	}, -- 185
	{ -- 187
		key = "escort1", -- 188
		track = "soldier", -- 188
		col = 1, -- 188
		visualMode = "2d", -- 188
		lineTagOverride = "双人线", -- 189
		volumeTagOverride = "双人同行线 · 兄妹护送", -- 189
		ruleHint = "分支条件：城门满血(≥80%)开启五段背负护送，全程 2D 像素与慢时换弹。" -- 190
	}, -- 190
	{ -- 192
		key = "escort2", -- 193
		track = "soldier", -- 193
		col = 2, -- 193
		visualMode = "2d", -- 193
		lineTagOverride = "双人线", -- 194
		volumeTagOverride = "双人同行线 · 兄妹护送", -- 194
		ruleHint = "分支条件：城门满血(≥80%)开启，沿途搜集木纹筹与铃纹筹供工台改制。" -- 195
	}, -- 195
	{ -- 197
		key = "escort3", -- 198
		track = "soldier", -- 198
		col = 3, -- 198
		visualMode = "2d", -- 198
		lineTagOverride = "双人线", -- 199
		volumeTagOverride = "双人同行线 · 兄妹护送", -- 199
		ruleHint = "分支条件：城门满血(≥80%)开启，章节直达已预置工台改制材料可供试握。", -- 200
		previewSlotOverride = "slide_m02_lantern_gun" -- 201
	}, -- 201
	{ -- 203
		key = "escort4", -- 204
		track = "soldier", -- 204
		col = 4, -- 204
		visualMode = "2d", -- 204
		lineTagOverride = "双人线", -- 205
		volumeTagOverride = "双人同行线 · 兄妹护送", -- 205
		ruleHint = "分支条件：城门满血(≥80%)开启，窄道突围并向北塔山脚挺进。" -- 206
	}, -- 206
	{ -- 208
		key = "escort5", -- 209
		track = "soldier", -- 209
		col = 5, -- 209
		visualMode = "2d", -- 209
		lineTagOverride = "双人线", -- 210
		volumeTagOverride = "双人同行线 · 兄妹护送", -- 210
		ruleHint = "分支条件：城门满血(≥80%)开启，闯过塔前山道即可抵达「北塔·团圆」。" -- 211
	}, -- 211
	{ -- 213
		key = "tower", -- 214
		track = "soldier", -- 214
		col = 6, -- 214
		visualMode = "2d", -- 214
		route = "soldier", -- 214
		isEnding = true, -- 214
		titleOverride = "终章 · 北塔团圆", -- 215
		shortNameOverride = "北塔·团圆", -- 216
		lineTagOverride = "双人终章", -- 217
		volumeTagOverride = "双人同行线 · 终章", -- 218
		whisperOverride = "兄妹并肩跨过塔门，两行姓名同落登记簿。", -- 219
		ruleHint = "双人线结局（2D 像素）：正式局由此线抵达北塔，即记入「团圆」通关档案。", -- 220
		previewSlotOverride = "slide_tower_room_m03_warm" -- 221
	}, -- 221
	{ -- 224
		key = "outside", -- 225
		track = "child", -- 225
		col = 0, -- 225
		visualMode = "3d", -- 225
		lineTagOverride = "小满线", -- 226
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 226
		ruleHint = "分支条件：城门守点结束血量 < 80%（默认掉血即入），视角切换为真 3D。" -- 227
	}, -- 227
	{ -- 229
		key = "village", -- 230
		track = "child", -- 230
		col = 2, -- 230
		visualMode = "3d", -- 230
		lineTagOverride = "小满线", -- 231
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 231
		ruleHint = "分支条件：城门受伤(<80%)进入小满 3D 独行线，掷瓶引响潜过夜村。" -- 232
	}, -- 232
	{ -- 234
		key = "forest", -- 235
		track = "child", -- 235
		col = 4, -- 235
		visualMode = "3d", -- 235
		lineTagOverride = "小满线", -- 236
		volumeTagOverride = "小满独行线 · 独赴北塔", -- 236
		ruleHint = "分支条件：城门受伤(<80%)进入小满 3D 独行线，伏草听风避犬前行。" -- 237
	}, -- 237
	{ -- 239
		key = "tower", -- 240
		track = "child", -- 240
		col = 6, -- 240
		visualMode = "3d", -- 240
		route = "child", -- 240
		isEnding = true, -- 240
		titleOverride = "终章 · 北塔留灯", -- 241
		shortNameOverride = "北塔·留灯", -- 242
		lineTagOverride = "小满终章", -- 243
		volumeTagOverride = "小满独行线 · 终章", -- 244
		whisperOverride = "孤身叩响北塔门，西窗留一盏向西的灯。", -- 245
		ruleHint = "小满线结局（真 3D）：正式局由此线抵达北塔，即记入「留灯」通关档案。", -- 246
		previewSlotOverride = "slide_tower_room_f03_lit" -- 247
	}, -- 247
	{ -- 250
		key = "museum", -- 251
		track = "extra", -- 251
		col = 7, -- 251
		visualMode = "2d", -- 251
		isMuseum = true, -- 251
		titleOverride = "番外 · 博物馆西厅", -- 252
		shortNameOverride = "博物馆", -- 253
		lineTagOverride = "双通关番外", -- 254
		volumeTagOverride = "双结局汇流 · 番外", -- 255
		whisperOverride = "玻璃柜静立晨光之中，那枚青布针套仍在等待回响。", -- 256
		previewSlotOverride = "bgFar_museum" -- 257
	} -- 257
} -- 257
local CHAPTERS = (function() -- 261
	local out = {} -- 262
	local i = 0 -- 263
	do -- 263
		i = 0 -- 264
		while i < #CHAPTER_BLUEPRINTS do -- 264
			local bp = CHAPTER_BLUEPRINTS[i + 1] -- 265
			local idx = roomIndexByKey(bp.key) -- 266
			if idx >= 0 and ROOMS[idx + 1] ~= nil then -- 267
				out[#out + 1] = { -- 268
					room = ROOMS[idx + 1], -- 269
					roomIndex = idx, -- 270
					track = bp.track, -- 271
					col = bp.col, -- 272
					route = bp.route, -- 273
					visualMode = bp.visualMode, -- 274
					isHub = bp.isHub, -- 275
					isEnding = bp.isEnding, -- 276
					isMuseum = bp.isMuseum, -- 277
					titleOverride = bp.titleOverride, -- 278
					shortNameOverride = bp.shortNameOverride, -- 279
					lineTagOverride = bp.lineTagOverride, -- 280
					volumeTagOverride = bp.volumeTagOverride, -- 281
					whisperOverride = bp.whisperOverride, -- 282
					ruleHint = bp.ruleHint, -- 283
					previewSlotOverride = bp.previewSlotOverride -- 284
				} -- 284
			end -- 284
			i = i + 1 -- 264
		end -- 264
	end -- 264
	return out -- 288
end)() -- 261
local COMMON_START = 0 -- 291
local GATE_CHAPTER_IDX = __TS__ArrayFindIndex( -- 292
	CHAPTERS, -- 292
	function(____, c) return c.room.key == "gate" end -- 292
) -- 292
local SOLDIER_START = __TS__ArrayFindIndex( -- 293
	CHAPTERS, -- 293
	function(____, c) return c.track == "soldier" end -- 293
) -- 293
local SOLDIER_END_IDX = __TS__ArrayFindIndex( -- 294
	CHAPTERS, -- 294
	function(____, c) return c.track == "soldier" and c.isEnding == true end -- 294
) -- 294
local CHILD_START = __TS__ArrayFindIndex( -- 295
	CHAPTERS, -- 295
	function(____, c) return c.track == "child" end -- 295
) -- 295
local CHILD_END_IDX = __TS__ArrayFindIndex( -- 296
	CHAPTERS, -- 296
	function(____, c) return c.track == "child" and c.isEnding == true end -- 296
) -- 296
local MUSEUM_CHAPTER_IDX = __TS__ArrayFindIndex( -- 297
	CHAPTERS, -- 297
	function(____, c) return c.isMuseum == true end -- 297
) -- 297
local PAUSE_ITEMS = { -- 300
	{id = "resume", zh = "继续游戏"}, -- 301
	{id = "retry", zh = "重试检查点"}, -- 302
	{id = "controls", zh = "操作说明"}, -- 303
	{id = "assist", zh = "按键辅助：开"}, -- 304
	{id = "fullscreen", zh = "显示：窗口"}, -- 305
	{id = "chapters", zh = "选择章节"}, -- 306
	{id = "title", zh = "返回标题"}, -- 307
	{id = "quit", zh = "退出游戏"}, -- 308
	{id = "settings", zh = "操控设置"}, -- 309
	{id = "ledger", zh = "行军札记"}, -- 310
	{id = "saves", zh = "存取档案"} -- 311
} -- 311
local VERTICAL_TITLE = {"向", "西", "守", "望"} -- 314
local EPIGRAPH_RIGHT = { -- 315
	"城", -- 315
	"破", -- 315
	"那", -- 315
	"天", -- 315
	"", -- 315
	"他", -- 315
	"留", -- 315
	"下", -- 315
	"断", -- 315
	"后" -- 315
} -- 315
local EPIGRAPH_LEFT = { -- 316
	"她", -- 316
	"独", -- 316
	"自", -- 316
	"走", -- 316
	"向", -- 316
	"北", -- 316
	"塔" -- 316
} -- 316
local function hitIndex(boxes, pointer, inside) -- 346
	if not inside then -- 347
		return -1 -- 348
	end -- 348
	return __TS__ArrayFindIndex( -- 350
		boxes, -- 350
		function(____, box) return box:containsPoint(pointer) end -- 350
	) -- 350
end -- 346
local function computeChapterLayout(w, h, safe) -- 381
	local extraH = math.max(0, h - 720) -- 382
	local marginX = math.max( -- 383
		80, -- 383
		48 + math.max(safe.left, safe.right) -- 383
	) -- 383
	local usableW = math.max(640, w - marginX * 2) -- 384
	local headerW = math.min( -- 385
		174, -- 385
		math.max(142, usableW * 0.16) -- 385
	) -- 385
	local extraColW = math.min( -- 386
		112, -- 386
		math.max(84, usableW * 0.1) -- 386
	) -- 386
	local headerX = marginX -- 387
	local spineX = headerX + headerW + 14 -- 388
	local trackX0 = spineX + 46 -- 389
	local trackX1 = w - marginX - extraColW - 14 -- 390
	local stepX = (trackX1 - trackX0) / 6 -- 391
	local museumX = w - marginX - extraColW * 0.36 -- 392
	local joinX = trackX1 + (museumX - trackX1) * 0.48 -- 393
	local mapShiftY = extraH * 0.26 + safe.bottom * 0.35 -- 395
	local row2Y = 132 + mapShiftY -- 396
	local row1Y = 216 + mapShiftY -- 397
	local row0Y = 302 + mapShiftY -- 398
	local conduitY = 260 + mapShiftY -- 399
	local museumY = (row1Y + row2Y) * 0.5 -- 400
	local veilY = row2Y - 46 -- 401
	local veilH = row0Y + 46 - veilY -- 402
	local winX = marginX -- 404
	local winY = math.max(veilY + veilH + 16, 362 + extraH * 0.45) -- 405
	local topHeadY = h - 54 - safe.top * 0.35 -- 406
	local maxWinH = math.max(196, topHeadY - 42 - winY) -- 407
	local winH = math.min(248, maxWinH) -- 408
	local winW = math.min( -- 409
		462, -- 409
		math.max(336, usableW * 0.415) -- 409
	) -- 409
	local stations = {} -- 411
	local i = 0 -- 412
	do -- 412
		i = 0 -- 413
		while i < #CHAPTERS do -- 413
			local entry = CHAPTERS[i + 1] -- 414
			local sx = trackX0 -- 415
			local sy = row0Y -- 416
			local hitW = math.min(118, stepX * 0.9) -- 417
			local hitH = 62 -- 418
			if entry.track == "common" then -- 419
				sx = trackX0 + entry.col * stepX -- 420
				sy = row0Y -- 421
			elseif entry.track == "soldier" then -- 422
				sx = trackX0 + entry.col * stepX -- 423
				sy = row1Y -- 424
			elseif entry.track == "child" then -- 425
				sx = trackX0 + entry.col * stepX -- 426
				sy = row2Y -- 427
				hitW = math.min(156, stepX * 1.45) -- 428
			else -- 428
				sx = museumX -- 430
				sy = museumY -- 431
				hitW = math.max(76, extraColW * 0.86) -- 432
				hitH = 74 -- 433
			end -- 433
			if entry.track ~= "extra" and entry.col == 6 then -- 435
				hitW = math.min( -- 436
					hitW, -- 436
					math.max(36, (joinX - 3 - sx) * 2) -- 436
				) -- 436
			elseif entry.track == "extra" then -- 437
				hitW = math.min( -- 438
					hitW, -- 438
					math.max(36, (sx - (joinX + 3)) * 2) -- 438
				) -- 438
			end -- 438
			stations[#stations + 1] = { -- 440
				x = sx, -- 441
				y = sy, -- 442
				box = Rect(sx - hitW * 0.5, sy - hitH * 0.5, hitW, hitH) -- 443
			} -- 443
			i = i + 1 -- 413
		end -- 413
	end -- 413
	return { -- 447
		marginX = marginX, -- 448
		headerX = headerX, -- 449
		headerW = headerW, -- 450
		spineX = spineX, -- 451
		trackX0 = trackX0, -- 452
		trackX1 = trackX1, -- 453
		stepX = stepX, -- 454
		rowY = {row0Y, row1Y, row2Y}, -- 455
		conduitY = conduitY, -- 456
		joinX = joinX, -- 457
		museumX = museumX, -- 458
		museumY = museumY, -- 459
		veilY = veilY, -- 460
		veilH = veilH, -- 461
		winX = winX, -- 462
		winY = winY, -- 463
		winW = winW, -- 464
		winH = winH, -- 465
		stations = stations -- 466
	} -- 466
end -- 381
local function drawDiamond(draw, cx, cy, r, fill, borderW, borderCol) -- 470
	if borderW == nil then -- 476
		borderW = 0 -- 476
	end -- 476
	local pts = { -- 479
		Vec2(cx, cy + r), -- 480
		Vec2(cx + r, cy), -- 481
		Vec2(cx, cy - r), -- 482
		Vec2(cx - r, cy) -- 483
	} -- 483
	if borderW > 0 and borderCol ~= nil then -- 485
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 486
	else -- 486
		draw:drawPolygon(pts, fill) -- 488
	end -- 488
end -- 470
local function drawDashedSegment(draw, x0, y0, x1, y1, width, color, dash, gap) -- 492
	if dash == nil then -- 500
		dash = 6 -- 500
	end -- 500
	if gap == nil then -- 501
		gap = 5 -- 501
	end -- 501
	local dx = x1 - x0 -- 503
	local dy = y1 - y0 -- 504
	local len = math.sqrt(dx * dx + dy * dy) -- 505
	if len < 1 then -- 506
		return -- 507
	end -- 507
	local ux = dx / len -- 509
	local uy = dy / len -- 510
	local d = 0 -- 511
	while d < len do -- 512
		local ____end = math.min(len, d + dash) -- 513
		draw:drawSegment( -- 514
			Vec2(x0 + ux * d, y0 + uy * d), -- 515
			Vec2(x0 + ux * ____end, y0 + uy * ____end), -- 516
			width, -- 517
			color -- 518
		) -- 518
		d = d + (dash + gap) -- 520
	end -- 520
end -- 492
local function drawChevron(draw, cx, cy, size, dirX, dirY, width, color) -- 524
	local px = -dirY -- 535
	local py = dirX -- 536
	local tip = Vec2(cx + dirX * size * 0.55, cy + dirY * size * 0.55) -- 537
	local wingA = Vec2(cx - dirX * size * 0.45 + px * size * 0.55, cy - dirY * size * 0.45 + py * size * 0.55) -- 538
	local wingB = Vec2(cx - dirX * size * 0.45 - px * size * 0.55, cy - dirY * size * 0.45 - py * size * 0.55) -- 539
	draw:drawSegment(wingA, tip, width, color) -- 540
	draw:drawSegment(wingB, tip, width, color) -- 541
end -- 524
local function nearestOnTrack(track, col) -- 544
	local best = -1 -- 545
	local bestDist = 999 -- 546
	local i = 0 -- 547
	do -- 547
		i = 0 -- 548
		while i < #CHAPTERS do -- 548
			do -- 548
				local c = CHAPTERS[i + 1] -- 549
				if c.track ~= track then -- 550
					goto __continue33 -- 551
				end -- 551
				local dist = math.abs(c.col - col) -- 553
				if dist < bestDist then -- 554
					bestDist = dist -- 555
					best = i -- 556
				end -- 556
			end -- 556
			::__continue33:: -- 556
			i = i + 1 -- 548
		end -- 548
	end -- 548
	return best -- 559
end -- 544
____exports.MenuRenderer = __TS__Class() -- 562
local MenuRenderer = ____exports.MenuRenderer -- 562
MenuRenderer.name = "MenuRenderer" -- 562
function MenuRenderer.prototype.____constructor(self) -- 562
	self.selected = 0 -- 563
	self.chapterSelected = 0 -- 564
	self.gatePreviewPreset = "full" -- 566
	self.pauseSelected = 0 -- 567
	self.settingsSelected = 0 -- 568
	self.saveSelected = 0 -- 569
	self.saveActionSelected = 0 -- 570
	self.epilogueSelected = 0 -- 571
	self.epilogueEnding = "lamp" -- 572
	self.epilogueBothCleared = false -- 573
	self.historyCardIndex = 0 -- 574
	self.historyFromEpilogue = false -- 575
	self.touchPressActive = false -- 576
	self.touchStartX = 0 -- 577
	self.touchStartY = 0 -- 578
	self.touchMovedDist = 0 -- 579
	self.hasSession = false -- 581
	self.sessionLabel = "" -- 583
	self.sessionRoomKey = "" -- 585
	self.sessionRoute = "" -- 586
	self.archiveChildCleared = false -- 588
	self.archiveSoldierCleared = false -- 589
	self.archiveMuseumSeen = false -- 590
	self.saveSlots = {} -- 592
	self.controlsTab = "kbm" -- 616
	self.chaptersFromPause = false -- 634
	self.lastEndingSelected = SOLDIER_END_IDX >= 0 and SOLDIER_END_IDX or 0 -- 635
	self.museumLockFlash = 0 -- 636
	self.pauseShowControls = false -- 637
	self.pauseShowSettings = false -- 638
	self.pauseShowSaves = false -- 639
	self.unsavedExitSel = 1 -- 641
	self.titleConfirmNewGame = false -- 642
	self.titleConfirmSel = 1 -- 643
	self.saveConfirmKind = "" -- 644
	self.saveConfirmSlot = 1 -- 645
	self.saveConfirmSel = 1 -- 646
	self.controlsTabManual = false -- 647
	self.queuedKeys = {} -- 648
	self.queuedBack = false -- 649
	self.queuedSkip = false -- 650
	self.queuedPrevTab = false -- 651
	self.queuedNextTab = false -- 652
	self.splashTime = 0 -- 653
	self.splashGuardT = 0 -- 654
	self.time = 0 -- 655
end -- 562
function MenuRenderer.prototype.setSessionRoomKey(self, roomKey) -- 594
	self.sessionRoomKey = roomKey -- 595
	self.sessionLabel = roomKey ~= "" and themeOf(roomKey).shortNameZh or "" -- 596
end -- 594
function MenuRenderer.prototype.setArchiveState(self, archive) -- 599
	self.archiveChildCleared = archive.childCleared == true -- 600
	self.archiveSoldierCleared = archive.soldierCleared == true -- 601
	self.archiveMuseumSeen = archive.museumSeen == true -- 602
end -- 599
function MenuRenderer.prototype.getChapterCount(self) -- 605
	return #CHAPTERS -- 606
end -- 605
function MenuRenderer.prototype.getChapterStationBox(self, index, w, h, safe) -- 609
	if safe == nil then -- 609
		safe = ZERO_SAFE_INSETS -- 609
	end -- 609
	if index < 0 or index >= #CHAPTERS then -- 610
		return nil -- 611
	end -- 611
	local ____opt_0 = computeChapterLayout(w, h, safe).stations[index + 1] -- 613
	return ____opt_0 and ____opt_0.box -- 613
end -- 609
function MenuRenderer.prototype.emitSound(self, kind) -- 628
	if self.onUiSound ~= nil then -- 629
		self:onUiSound(kind) -- 630
	end -- 630
end -- 628
function MenuRenderer.prototype.resetSplash(self) -- 657
	self.splashTime = 0 -- 658
	self.splashGuardT = 0 -- 659
	self.queuedSkip = false -- 660
	self:resetInput() -- 661
end -- 657
function MenuRenderer.prototype.focusQuit(self, screen) -- 665
	if screen == "title" then -- 666
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 667
			TITLE_ITEMS, -- 669
			function(____, it) return it.id ~= "quit" end -- 669
		) -- 669
		local items = self.hasSession and ({ -- 670
			{id = "continue", zh = "继续游戏"}, -- 671
			table.unpack(baseItems) -- 671
		}) or baseItems -- 672
		local qIdx = __TS__ArrayFindIndex( -- 673
			items, -- 673
			function(____, it) return it.id == "quit" end -- 673
		) -- 673
		if qIdx >= 0 then -- 674
			self.selected = qIdx -- 675
		end -- 675
		self.titleConfirmNewGame = false -- 677
	elseif screen == "play" then -- 678
		self.unsavedExit = nil -- 679
		self.pauseShowControls = false -- 680
		self.pauseShowSettings = false -- 681
		self.pauseShowSaves = false -- 682
		self.saveConfirmKind = "" -- 683
		local allowFs = canToggleFullscreen() -- 684
		local allowQuit = canQuitApp() -- 685
		local pauseItems = __TS__ArrayFilter( -- 686
			PAUSE_ITEMS, -- 686
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 686
		) -- 686
		local qIdx = __TS__ArrayFindIndex( -- 691
			pauseItems, -- 691
			function(____, item) return item.id == "quit" end -- 691
		) -- 691
		if qIdx >= 0 then -- 692
			self.pauseSelected = qIdx -- 693
		end -- 693
	end -- 693
	self:resetInput() -- 696
end -- 665
function MenuRenderer.prototype.isShowingPauseControls(self) -- 699
	return self.pauseShowControls -- 700
end -- 699
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 703
	return self.pauseShowSettings -- 704
end -- 703
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 707
	return self.pauseShowSaves -- 708
end -- 707
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 711
	return self.titleConfirmNewGame -- 712
end -- 711
function MenuRenderer.prototype.refreshSaveSlots(self) -- 715
	self.saveSlots = listSaveSlots() -- 716
	local auto = self.saveSlots[1] -- 717
	self.hasSession = auto.exists -- 718
	self.sessionRoute = auto.exists and auto.route or "" -- 719
	self:setSessionRoomKey(auto.exists and auto.roomKey or "") -- 720
end -- 715
function MenuRenderer.prototype.openSaves(self, fromPause) -- 723
	if fromPause == nil then -- 723
		fromPause = false -- 723
	end -- 723
	self:refreshSaveSlots() -- 724
	self.saveSelected = fromPause and 1 or 0 -- 725
	self.saveActionSelected = 0 -- 726
	self.saveConfirmKind = "" -- 727
	self.saveConfirmSel = 1 -- 728
	self.pauseShowControls = false -- 729
	self.pauseShowSettings = false -- 730
	self.pauseShowSaves = fromPause -- 731
	self:resetInput() -- 732
end -- 723
function MenuRenderer.prototype.openSettings(self) -- 735
	self.settingsSelected = 0 -- 736
	self.titleConfirmNewGame = false -- 737
	self:resetInput() -- 738
end -- 735
function MenuRenderer.prototype.openPauseSettings(self) -- 741
	self.pauseShowControls = false -- 742
	self.pauseShowSaves = false -- 743
	self.pauseShowSettings = true -- 744
	self.settingsSelected = 0 -- 745
	self:resetInput() -- 746
end -- 741
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 749
	return self.chaptersFromPause -- 750
end -- 749
function MenuRenderer.prototype.openChapters(self, roomIndex, route) -- 753
	if route == nil then -- 753
		route = "" -- 753
	end -- 753
	self.unsavedExit = nil -- 754
	self.chaptersFromPause = roomIndex ~= nil -- 755
	self.museumLockFlash = 0 -- 756
	local targetKey = roomIndex ~= nil and ROOMS[roomIndex + 1] ~= nil and ROOMS[roomIndex + 1].key or "" -- 757
	local desiredRoute = route ~= "" and route or (targetKey == "tower" and "child" or "") -- 758
	self.chapterSelected = math.max( -- 761
		0, -- 761
		__TS__ArrayFindIndex( -- 761
			CHAPTERS, -- 761
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 761
		) -- 761
	) -- 761
	local ____opt_2 = CHAPTERS[self.chapterSelected + 1] -- 763
	if ____opt_2 and ____opt_2.isEnding then -- 763
		self.lastEndingSelected = self.chapterSelected -- 764
	end -- 764
	self.pauseShowControls = false -- 766
	self.pauseShowSettings = false -- 767
	self.pauseShowSaves = false -- 768
	self.titleConfirmNewGame = false -- 769
	self:resetInput() -- 770
end -- 753
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 773
	self.unsavedExit = action -- 774
	self.unsavedExitSel = 1 -- 775
	self:resetInput() -- 776
end -- 773
function MenuRenderer.prototype.openPause(self) -- 779
	self.unsavedExit = nil -- 780
	self.pauseSelected = 0 -- 781
	self.pauseShowControls = false -- 782
	self.pauseShowSettings = false -- 783
	self.pauseShowSaves = false -- 784
	self.saveConfirmKind = "" -- 785
	self:resetInput() -- 786
end -- 779
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 789
	if ending == nil then -- 789
		ending = "lamp" -- 789
	end -- 789
	if bothCleared == nil then -- 789
		bothCleared = false -- 789
	end -- 789
	self.epilogueEnding = ending -- 790
	self.epilogueBothCleared = bothCleared -- 791
	self.epilogueSelected = 0 -- 792
	self:resetInput() -- 793
end -- 789
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 796
	if fromEpilogue == nil then -- 796
		fromEpilogue = true -- 796
	end -- 796
	self.historyFromEpilogue = fromEpilogue -- 797
	self.historyCardIndex = 0 -- 798
	self:resetInput() -- 799
end -- 796
function MenuRenderer.prototype.triggerBack(self) -- 803
	self.queuedBack = true -- 804
end -- 803
function MenuRenderer.prototype.resetInput(self) -- 808
	self.queuedKeys = {} -- 809
	self.queuedBack = false -- 810
	self.queuedSkip = false -- 811
	self.queuedPrevTab = false -- 812
	self.queuedNextTab = false -- 813
	self.controlsTabManual = false -- 814
	self.touchPressActive = false -- 815
	self.touchMovedDist = 0 -- 816
end -- 808
function MenuRenderer.prototype.onKeyEvent(self, key) -- 820
	self.queuedSkip = true -- 821
	if key == "Up" or key == "W" then -- 822
		self.queuedKeys.up = true -- 823
	elseif key == "Down" or key == "S" then -- 824
		self.queuedKeys.down = true -- 825
	elseif key == "Left" or key == "A" then -- 826
		self.queuedKeys.left = true -- 827
	elseif key == "Right" or key == "D" then -- 828
		self.queuedKeys.right = true -- 829
	elseif key == "Return" or key == "Space" then -- 830
		self.queuedKeys.confirm = true -- 831
	elseif key == "Escape" then -- 832
		self.queuedBack = true -- 833
	elseif key == "Q" or key == "Tab" then -- 834
		self.queuedPrevTab = true -- 835
	elseif key == "E" then -- 836
		self.queuedNextTab = true -- 837
	end -- 837
end -- 820
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 841
	local queued = self.queuedKeys -- 842
	local guarded = self.splashGuardT > 0 -- 843
	local touchMode = input:isTouchMode() -- 846
	local useUiPtr = input.uiInside or input.uiPressed or input.uiReleased -- 847
	local rawX = useUiPtr and input.uiX or input.mx -- 848
	local rawY = useUiPtr and input.uiY or input.my -- 849
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 850
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 851
	local ____useUiPtr_4 -- 852
	if useUiPtr then -- 852
		____useUiPtr_4 = input.uiInside -- 852
	else -- 852
		____useUiPtr_4 = input.inside -- 852
	end -- 852
	local inside = ____useUiPtr_4 -- 852
	local ptrX = rawX / scale -- 853
	local ptrY = rawY / scale -- 854
	local click = false -- 856
	local swipeLeft = false -- 857
	local swipeRight = false -- 858
	if touchMode and useUiPtr then -- 859
		if input.uiPressed then -- 861
			self.touchPressActive = true -- 862
			self.touchStartX = ptrX -- 863
			self.touchStartY = ptrY -- 864
			self.touchMovedDist = 0 -- 865
		end -- 865
		if input.uiHeld and self.touchPressActive then -- 867
			local d = math.sqrt((ptrX - self.touchStartX) * (ptrX - self.touchStartX) + (ptrY - self.touchStartY) * (ptrY - self.touchStartY)) -- 868
			if d > self.touchMovedDist then -- 869
				self.touchMovedDist = d -- 870
			end -- 870
		end -- 870
		if input.uiReleased then -- 873
			local sdx = ptrX - self.touchStartX -- 874
			local sdy = ptrY - self.touchStartY -- 875
			if self.touchPressActive and math.abs(sdx) >= 56 and math.abs(sdx) > math.abs(sdy) * 1.4 then -- 876
				swipeLeft = sdx < 0 -- 877
				swipeRight = sdx > 0 -- 878
			elseif not self.touchPressActive or self.touchMovedDist <= 26 then -- 879
				click = input.uiInside -- 880
			end -- 880
			self.touchPressActive = false -- 882
			self.touchMovedDist = 0 -- 883
		end -- 883
	else -- 883
		local ____useUiPtr_5 -- 886
		if useUiPtr then -- 886
			____useUiPtr_5 = input.uiInside and input.uiPressed -- 886
		else -- 886
			____useUiPtr_5 = input.inside and input.fire.pressed -- 886
		end -- 886
		click = ____useUiPtr_5 -- 886
	end -- 886
	local frame = { -- 889
		keys = { -- 890
			up = queued.up == true or input.navUp, -- 891
			down = queued.down == true or input.navDown, -- 892
			left = queued.left == true or input.navLeft, -- 893
			right = queued.right == true or input.navRight, -- 894
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 895
		}, -- 895
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 897
		prevTab = self.queuedPrevTab or input.navPrevTab, -- 898
		nextTab = self.queuedNextTab or input.navNextTab, -- 899
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 900
		pointer = Vec2(ptrX, ptrY), -- 901
		inside = inside, -- 902
		click = not guarded and click, -- 903
		rightClick = not guarded and input.uiRightPressed, -- 904
		wheelY = input.uiWheelY, -- 905
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 906
		touchHeld = touchMode and input.uiHeld and inside, -- 907
		swipeLeft = not guarded and swipeLeft, -- 908
		swipeRight = not guarded and swipeRight, -- 909
		mode = input.inputMode, -- 910
		layout = input.gamepadLayout, -- 911
		safe = safe -- 912
	} -- 912
	self.queuedKeys = {} -- 914
	self.queuedBack = false -- 915
	self.queuedSkip = false -- 916
	self.queuedPrevTab = false -- 917
	self.queuedNextTab = false -- 918
	return frame -- 919
end -- 841
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 922
	if allowWheel == nil then -- 922
		allowWheel = true -- 922
	end -- 922
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 923
	if (frame.click or frame.touchHeld) and hit >= 0 then -- 924
		return hit -- 925
	end -- 925
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 927
		return (selected + #boxes - 1) % #boxes -- 928
	end -- 928
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 930
		return (selected + 1) % #boxes -- 931
	end -- 931
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 933
end -- 922
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 936
	if safeUi == nil then -- 952
		safeUi = ZERO_SAFE_INSETS -- 952
	end -- 952
	self.time = self.time + dt -- 954
	if self.museumLockFlash > 0 then -- 955
		self.museumLockFlash = math.max( -- 956
			0, -- 956
			self.museumLockFlash - math.min( -- 956
				0.05, -- 956
				math.max(0, dt) -- 956
			) -- 956
		) -- 956
	end -- 956
	if self.splashGuardT > 0 then -- 958
		self.splashGuardT = math.max( -- 959
			0, -- 959
			self.splashGuardT - math.min( -- 959
				0.05, -- 959
				math.max(0, dt) -- 959
			) -- 959
		) -- 959
	end -- 959
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 961
	if screen ~= "splash" or splashDissolving then -- 962
		local artW = math.max(w, h * 16 / 9) -- 963
		local artH = artW * 9 / 16 -- 964
		if not backdropArt:tryPlace( -- 965
			"title_backdrop", -- 965
			"menu_landscape", -- 965
			w * 0.5, -- 965
			(h - artH) * 0.5, -- 965
			artW, -- 965
			artH -- 965
		) then -- 965
			stage:drawMenuBackdrop( -- 966
				bgDraw, -- 966
				bgGlow, -- 966
				w, -- 966
				h, -- 966
				self.time -- 966
			) -- 966
		end -- 966
	end -- 966
	local frame = self:readFrame(input, uiScale, safeUi) -- 970
	w = w / uiScale -- 971
	h = h / uiScale -- 972
	if screen == "splash" then -- 974
		return self:drawSplash( -- 975
			dt, -- 975
			frame, -- 975
			uiDraw, -- 975
			uiArt, -- 975
			texts, -- 975
			w, -- 975
			h -- 975
		) -- 975
	end -- 975
	if screen == "title" then -- 977
		return self:drawTitle( -- 978
			frame, -- 978
			uiDraw, -- 978
			uiInkDraw, -- 978
			uiArt, -- 978
			uiGlow, -- 978
			texts, -- 978
			w, -- 978
			h -- 978
		) -- 978
	end -- 978
	if screen == "chapters" then -- 980
		if self.unsavedExit ~= nil then -- 981
			return self:drawUnsavedExit( -- 982
				self.unsavedExit, -- 982
				frame, -- 982
				uiDraw, -- 982
				uiInkDraw, -- 982
				uiArt, -- 982
				texts, -- 982
				w, -- 982
				h -- 982
			) -- 982
		end -- 982
		return self:drawChapters( -- 984
			frame, -- 984
			uiDraw, -- 984
			uiInkDraw, -- 984
			uiArt, -- 984
			uiGlow, -- 984
			texts, -- 984
			w, -- 984
			h -- 984
		) -- 984
	end -- 984
	if screen == "saves" then -- 986
		return self:drawSavesPanel( -- 987
			frame, -- 987
			uiDraw, -- 987
			uiInkDraw, -- 987
			uiArt, -- 987
			uiGlow, -- 987
			texts, -- 987
			w, -- 987
			h, -- 987
			false, -- 987
			false -- 987
		) -- 987
	end -- 987
	if screen == "settings" then -- 989
		if self:drawPauseSettings( -- 990
			frame, -- 990
			input, -- 990
			uiDraw, -- 990
			uiInkDraw, -- 990
			uiArt, -- 990
			uiGlow, -- 990
			texts, -- 990
			w, -- 990
			h -- 990
		) then -- 990
			return {type = "backTitle"} -- 991
		end -- 991
		return {type = "none"} -- 993
	end -- 993
	if screen == "epilogue" then -- 995
		return self:drawEpilogue( -- 996
			frame, -- 996
			uiDraw, -- 996
			uiInkDraw, -- 996
			uiArt, -- 996
			uiGlow, -- 996
			texts, -- 996
			w, -- 996
			h -- 996
		) -- 996
	end -- 996
	if screen == "history" then -- 998
		return self:drawHistory( -- 999
			frame, -- 999
			uiDraw, -- 999
			uiInkDraw, -- 999
			uiArt, -- 999
			uiGlow, -- 999
			texts, -- 999
			w, -- 999
			h -- 999
		) -- 999
	end -- 999
	return self:drawControls( -- 1001
		frame, -- 1001
		uiDraw, -- 1001
		uiInkDraw, -- 1001
		uiArt, -- 1001
		uiGlow, -- 1001
		texts, -- 1001
		w, -- 1001
		h -- 1001
	) -- 1001
end -- 936
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 1010
	local safeDt = math.min( -- 1019
		0.1, -- 1019
		math.max(0, dt) -- 1019
	) -- 1019
	self.splashTime = self.splashTime + safeDt -- 1020
	local t = self.splashTime -- 1021
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 1023
	if wantSkip or t >= 4.65 then -- 1024
		self.splashTime = 0 -- 1025
		if wantSkip then -- 1026
			self.splashGuardT = 0.18 -- 1027
		end -- 1027
		return {type = "splashDone"} -- 1029
	end -- 1029
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 1032
	local bgR = t < 2.2 and 13 or 11 -- 1033
	local bgG = t < 2.2 and 16 or 13 -- 1034
	local bgB = t < 2.2 and 24 or 19 -- 1035
	uiDraw:drawRect( -- 1036
		Rect(0, 0, w, h), -- 1036
		Color( -- 1036
			bgR, -- 1036
			bgG, -- 1036
			bgB, -- 1036
			math.floor(255 * fadeOutCurtain + 0.5) -- 1036
		) -- 1036
	) -- 1036
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 1038
		if localT <= 0 or localT >= endT then -- 1039
			return 0 -- 1039
		end -- 1039
		if localT < fadeIn then -- 1040
			local u = localT / fadeIn -- 1041
			return u * u * (3 - 2 * u) -- 1042
		end -- 1042
		if localT <= holdEnd then -- 1044
			return 1 -- 1044
		end -- 1044
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 1045
		return 1 - u * u * (3 - 2 * u) -- 1046
	end -- 1038
	if t < 2.2 then -- 1049
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 1050
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 1051
		local logoH = math.min(384, h * 0.54) * scaleBreath -- 1052
		if not uiArt:tryPlace( -- 1053
			"brand_team_logo", -- 1053
			"splash_team_logo", -- 1053
			w * 0.5, -- 1053
			h * 0.54, -- 1053
			logoH * 2, -- 1053
			logoH, -- 1053
			{opacity = alpha, layer = 2} -- 1053
		) then -- 1053
			texts:put( -- 1054
				"banner", -- 1054
				"OUTSIDER", -- 1054
				w * 0.5, -- 1054
				h * 0.52, -- 1054
				toColor(PALETTE.textBright), -- 1054
				0.5, -- 1054
				0.5, -- 1054
				"Center", -- 1054
				6, -- 1054
				alpha, -- 1054
				0 -- 1054
			) -- 1054
		end -- 1054
		texts:put( -- 1056
			"xs", -- 1056
			"Powered by Dora SSR", -- 1056
			w * 0.5, -- 1056
			58 + frame.safe.bottom * 0.4, -- 1056
			toColor(PALETTE.textDim), -- 1056
			0.5, -- 1056
			0.5, -- 1056
			"Center", -- 1056
			1.8, -- 1056
			alpha * 0.62, -- 1056
			0 -- 1056
		) -- 1056
	elseif t < 4.25 then -- 1057
		local localT = t - 2.2 -- 1058
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 1059
		local sway = math.sin(localT * 1.1) * 8 -- 1060
		drawMistCurve( -- 1061
			uiArt, -- 1061
			"splash_game_mist", -- 1061
			w * 0.5 + sway, -- 1061
			h * 0.46, -- 1061
			560, -- 1061
			110, -- 1061
			PALETTE.jadeMist, -- 1061
			0.16 * alpha, -- 1061
			1 -- 1061
		) -- 1061
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 1062
		local logoH = math.min(310, h * 0.44) * scaleBreath -- 1063
		if not uiArt:tryPlace( -- 1064
			"brand_game_logo_h", -- 1064
			"splash_game_logo", -- 1064
			w * 0.5, -- 1064
			h * 0.52, -- 1064
			logoH * 2.4, -- 1064
			logoH, -- 1064
			{opacity = alpha, layer = 2} -- 1064
		) then -- 1064
			texts:put( -- 1065
				"title", -- 1065
				"向西守望", -- 1065
				w * 0.5, -- 1065
				h * 0.52, -- 1065
				toColor(PALETTE.textBright), -- 1065
				0.5, -- 1065
				0.5, -- 1065
				"Center", -- 1065
				8, -- 1065
				alpha, -- 1065
				0 -- 1065
			) -- 1065
		end -- 1065
	end -- 1065
	if t >= 0.35 and t < 4.15 then -- 1069
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 1070
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 1071
		texts:put( -- 1072
			"xs", -- 1072
			skipText, -- 1072
			w - 48 - frame.safe.right * 0.6, -- 1072
			36 + frame.safe.bottom * 0.4, -- 1072
			toColor(PALETTE.textDim), -- 1072
			1, -- 1072
			0.5, -- 1072
			"Right", -- 1072
			1.4, -- 1072
			hintA, -- 1072
			0 -- 1072
		) -- 1072
	end -- 1072
	return {type = "none"} -- 1075
end -- 1010
function MenuRenderer.prototype.drawTitle(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1078
	fillHGradRect( -- 1088
		uiDraw, -- 1088
		0, -- 1088
		0, -- 1088
		w * 0.22 + frame.safe.left * 0.5, -- 1088
		h, -- 1088
		Color(9, 11, 18, 192), -- 1088
		Color(9, 11, 18, 116) -- 1088
	) -- 1088
	fillHGradRect( -- 1089
		uiDraw, -- 1089
		w * 0.22 + frame.safe.left * 0.5, -- 1089
		0, -- 1089
		w * 0.28, -- 1089
		h, -- 1089
		Color(9, 11, 18, 116), -- 1089
		Color(9, 11, 18, 0) -- 1089
	) -- 1089
	fillVGradRect( -- 1090
		uiDraw, -- 1090
		0, -- 1090
		0, -- 1090
		w, -- 1090
		78, -- 1090
		Color(8, 10, 16, 138), -- 1090
		Color(8, 10, 16, 0) -- 1090
	) -- 1090
	local extraH = math.max(0, h - 720) -- 1092
	local titleX = 148 + frame.safe.left * 0.6 -- 1093
	local topY = h - 104 - frame.safe.top * 0.4 -- 1094
	local charStep = 66 -- 1095
	local sway = math.sin(self.time * 0.7) * 5 -- 1096
	drawMistCurve( -- 1097
		uiArt, -- 1097
		"title_mist_wisp", -- 1097
		titleX + 86 + sway, -- 1097
		topY - 122, -- 1097
		340, -- 1097
		82, -- 1097
		PALETTE.jadeMist, -- 1097
		0.2, -- 1097
		-1 -- 1097
	) -- 1097
	uiArt:tryPlace( -- 1098
		"ink_petal_mist", -- 1098
		"title_petals", -- 1098
		titleX + 12, -- 1098
		topY - 102, -- 1098
		230, -- 1098
		210, -- 1098
		{ -- 1098
			color = toColor(PALETTE.inkMist), -- 1099
			opacity = 0.4, -- 1099
			layer = -1 -- 1099
		} -- 1099
	) -- 1099
	local placedBrandTitle = uiArt:tryPlace( -- 1103
		"brand_game_logo_v", -- 1103
		"title_brand_v", -- 1103
		titleX + 22, -- 1103
		topY - 106, -- 1103
		240, -- 1103
		304, -- 1103
		{opacity = 0.98, layer = 3} -- 1103
	) -- 1103
	if not placedBrandTitle then -- 1106
		uiArt:tryPlace( -- 1107
			"ink_vstream", -- 1107
			"title_vstream", -- 1107
			titleX - 48, -- 1107
			topY - 100, -- 1107
			34, -- 1107
			290, -- 1107
			{ -- 1107
				color = toColor(PALETTE.silkDim), -- 1108
				opacity = 0.48, -- 1108
				layer = 1 -- 1108
			} -- 1108
		) -- 1108
		local c = 0 -- 1110
		do -- 1110
			c = 0 -- 1111
			while c < #VERTICAL_TITLE do -- 1111
				texts:put( -- 1112
					"title", -- 1113
					VERTICAL_TITLE[c + 1], -- 1114
					titleX, -- 1115
					topY - c * charStep, -- 1116
					toColor(PALETTE.textBright), -- 1117
					0.5, -- 1118
					0.5, -- 1119
					"Center", -- 1120
					0, -- 1121
					0.98, -- 1122
					0.1, -- 1123
					Color(8, 10, 16, 210) -- 1124
				) -- 1124
				c = c + 1 -- 1111
			end -- 1111
		end -- 1111
		drawLoneSeal( -- 1127
			uiInkDraw, -- 1128
			uiArt, -- 1129
			texts, -- 1130
			"title_lone_seal", -- 1131
			titleX + 46, -- 1132
			topY - 3 * charStep + 8, -- 1133
			26, -- 1134
			52, -- 1135
			"守", -- 1136
			"望", -- 1137
			PALETTE.sealRed, -- 1138
			PALETTE.sealText, -- 1139
			0.94, -- 1140
			4 -- 1141
		) -- 1141
	end -- 1141
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 1146
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 1147
	local poemStep = 22 -- 1148
	local p = 0 -- 1149
	do -- 1149
		p = 0 -- 1150
		while p < #EPIGRAPH_RIGHT do -- 1150
			local ch = EPIGRAPH_RIGHT[p + 1] -- 1151
			if ch ~= "" then -- 1152
				texts:put( -- 1153
					"xs", -- 1153
					ch, -- 1153
					colRightX, -- 1153
					topY - 22 - p * poemStep, -- 1153
					toColor(PALETTE.textMid), -- 1153
					0.5, -- 1153
					0.5, -- 1153
					"Center", -- 1153
					0, -- 1153
					0.86, -- 1153
					0.08 -- 1153
				) -- 1153
			end -- 1153
			p = p + 1 -- 1150
		end -- 1150
	end -- 1150
	do -- 1150
		p = 0 -- 1156
		while p < #EPIGRAPH_LEFT do -- 1156
			texts:put( -- 1157
				"xs", -- 1157
				EPIGRAPH_LEFT[p + 1], -- 1157
				colLeftX, -- 1157
				topY - 68 - p * poemStep, -- 1157
				toColor(PALETTE.amberCore), -- 1157
				0.5, -- 1157
				0.5, -- 1157
				"Center", -- 1157
				0, -- 1157
				0.9, -- 1157
				0.08 -- 1157
			) -- 1157
			p = p + 1 -- 1156
		end -- 1156
	end -- 1156
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1161
		TITLE_ITEMS, -- 1163
		function(____, it) return it.id ~= "quit" end -- 1163
	) -- 1163
	local items = self.hasSession and ({ -- 1164
		{id = "continue", zh = "继续游戏"}, -- 1165
		table.unpack(baseItems) -- 1165
	}) or baseItems -- 1166
	if self.selected >= #items then -- 1167
		self.selected = 0 -- 1168
	end -- 1168
	local denseTitle = #items >= 6 -- 1170
	local veryDenseTitle = #items >= 7 -- 1171
	local menuX = 112 + frame.safe.left * 0.6 -- 1172
	local btnW = 280 -- 1173
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 1174
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 1175
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 1176
	local boxes = {} -- 1177
	local i = 0 -- 1178
	do -- 1178
		i = 0 -- 1179
		while i < #items do -- 1179
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 1180
			i = i + 1 -- 1179
		end -- 1179
	end -- 1179
	if not self.titleConfirmNewGame then -- 1183
		local prevTitleSel = self.selected -- 1184
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1185
		if self.selected ~= prevTitleSel then -- 1186
			self:emitSound("hover") -- 1187
		end -- 1187
	end -- 1187
	do -- 1187
		i = 0 -- 1191
		while i < #items do -- 1191
			local by = boxes[i + 1].y -- 1192
			local active = not self.titleConfirmNewGame and self.selected == i -- 1193
			local cy = by + btnH * 0.5 -- 1194
			local shiftX = active and 10 or 0 -- 1195
			if active then -- 1197
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1198
				drawSilkRibbon( -- 1199
					uiDraw, -- 1199
					uiArt, -- 1199
					"title_rib_red_" .. tostring(i), -- 1199
					menuX + 124, -- 1199
					cy, -- 1199
					290, -- 1199
					btnH, -- 1199
					PALETTE.rougeSoft, -- 1199
					0.52 * breathe, -- 1199
					0 -- 1199
				) -- 1199
				drawHairline( -- 1200
					uiInkDraw, -- 1200
					uiArt, -- 1200
					"title_rib_line_" .. tostring(i), -- 1200
					menuX + 114, -- 1200
					by + 4, -- 1200
					230, -- 1200
					PALETTE.silkLine, -- 1200
					0.42 * breathe, -- 1200
					false, -- 1200
					2 -- 1200
				) -- 1200
				drawBlossomDot( -- 1201
					uiInkDraw, -- 1201
					uiArt, -- 1201
					"title_dot_" .. tostring(i), -- 1201
					menuX + 14, -- 1201
					cy, -- 1201
					15, -- 1201
					PALETTE.rouge, -- 1201
					0.96, -- 1201
					4 -- 1201
				) -- 1201
				fillRadialGlow( -- 1202
					uiGlow, -- 1202
					menuX + 14, -- 1202
					cy, -- 1202
					22, -- 1202
					16, -- 1202
					toColor(PALETTE.rouge, 28 * breathe), -- 1202
					Color(182, 58, 56, 0), -- 1202
					10 -- 1202
				) -- 1202
			else -- 1202
				drawBlossomDot( -- 1204
					uiInkDraw, -- 1204
					uiArt, -- 1204
					"title_dot_" .. tostring(i), -- 1204
					menuX + 14, -- 1204
					cy, -- 1204
					8, -- 1204
					PALETTE.silkDim, -- 1204
					0.4, -- 1204
					3 -- 1204
				) -- 1204
			end -- 1204
			texts:put( -- 1207
				veryDenseTitle and "sm" or "md", -- 1208
				items[i + 1].zh, -- 1209
				menuX + 34 + shiftX, -- 1210
				cy, -- 1211
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1212
				0, -- 1213
				0.5, -- 1214
				"Left", -- 1215
				active and 4 or 2.6, -- 1216
				active and 1 or 0.88, -- 1217
				0.1 -- 1218
			) -- 1218
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1220
				texts:put( -- 1221
					"xs", -- 1222
					"· " .. self.sessionLabel, -- 1223
					menuX + 168 + shiftX, -- 1224
					cy, -- 1225
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1226
					0, -- 1227
					0.5, -- 1228
					"Left", -- 1229
					1.2, -- 1230
					active and 0.92 or 0.72, -- 1231
					0.08 -- 1232
				) -- 1232
			end -- 1232
			i = i + 1 -- 1191
		end -- 1191
	end -- 1191
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1237
	texts:put( -- 1238
		"xs", -- 1238
		titleHint, -- 1238
		menuX + 12, -- 1238
		34 + frame.safe.bottom * 0.45, -- 1238
		toColor(PALETTE.textDim), -- 1238
		0, -- 1238
		0.5, -- 1238
		"Left", -- 1238
		1.4, -- 1238
		0.88, -- 1238
		0.08 -- 1238
	) -- 1238
	local badgeRight = w - frame.safe.right * 0.5 -- 1241
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 1242
	fillHGradRect( -- 1243
		uiDraw, -- 1243
		badgeRight - 270, -- 1243
		0, -- 1243
		270 + frame.safe.right * 0.5, -- 1243
		86, -- 1243
		Color(8, 10, 16, 0), -- 1243
		Color(8, 10, 16, 204) -- 1243
	) -- 1243
	uiArt:tryPlace( -- 1244
		"brand_team_badge", -- 1244
		"title_team_badge", -- 1244
		badgeRight - 118, -- 1244
		badgeY, -- 1244
		168, -- 1244
		54, -- 1244
		{opacity = 0.95, layer = 3} -- 1244
	) -- 1244
	if self.titleConfirmNewGame then -- 1248
		local dlgRes = self:drawConfirmDialog( -- 1249
			frame, -- 1250
			uiDraw, -- 1251
			uiInkDraw, -- 1252
			uiArt, -- 1253
			texts, -- 1254
			w, -- 1255
			h, -- 1256
			"开启新旅程", -- 1257
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 1258
			"确认开始", -- 1259
			"取消返回", -- 1260
			self.titleConfirmSel, -- 1261
			function(sel) -- 1262
				self.titleConfirmSel = sel -- 1263
			end -- 1262
		) -- 1262
		if dlgRes == "confirm" then -- 1266
			self.titleConfirmNewGame = false -- 1267
			self:emitSound("start") -- 1268
			self:resetInput() -- 1269
			return {type = "start"} -- 1270
		end -- 1270
		if dlgRes == "cancel" then -- 1272
			self.titleConfirmNewGame = false -- 1273
			self:emitSound("back") -- 1274
			self:resetInput() -- 1275
		end -- 1275
		return {type = "none"} -- 1277
	end -- 1277
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1280
	if hit >= 0 or frame.keys.confirm then -- 1281
		local idx = hit >= 0 and hit or self.selected -- 1282
		local id = items[idx + 1].id -- 1283
		if id == "continue" then -- 1284
			self:emitSound("start") -- 1284
			return {type = "continue"} -- 1284
		end -- 1284
		if id == "start" then -- 1285
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1286
				self.titleConfirmNewGame = true -- 1287
				self.titleConfirmSel = 1 -- 1288
				self:emitSound("confirm") -- 1289
				self:resetInput() -- 1290
				return {type = "none"} -- 1291
			end -- 1291
			self:emitSound("start") -- 1293
			return {type = "start"} -- 1294
		end -- 1294
		if id == "chapters" then -- 1296
			self:emitSound("confirm") -- 1296
			return {type = "openChapters"} -- 1296
		end -- 1296
		if id == "saves" then -- 1297
			self:openSaves(false) -- 1298
			self:emitSound("confirm") -- 1299
			return {type = "openSaves"} -- 1300
		end -- 1300
		if id == "settings" then -- 1302
			self:openSettings() -- 1303
			self:emitSound("confirm") -- 1304
			return {type = "openSettings"} -- 1305
		end -- 1305
		if id == "quit" then -- 1307
			self:emitSound("back") -- 1307
			return {type = "quit"} -- 1307
		end -- 1307
		self:emitSound("confirm") -- 1308
		return {type = "openControls"} -- 1309
	end -- 1309
	return {type = "none"} -- 1311
end -- 1078
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected) -- 1315
	if frame.back or frame.rightClick then -- 1330
		return "cancel" -- 1331
	end -- 1331
	local dlgW = math.min(540, w - 120) -- 1333
	local dlgH = 224 -- 1334
	local dlgX = (w - dlgW) * 0.5 -- 1335
	local dlgY = (h - dlgH) * 0.5 -- 1336
	local btnW = 166 -- 1337
	local btnH = 40 -- 1338
	local btnGap = 28 -- 1339
	local btnY = dlgY + 28 -- 1340
	local btn0X = w * 0.5 - btnW - btnGap * 0.5 -- 1341
	local btn1X = w * 0.5 + btnGap * 0.5 -- 1342
	local boxes = { -- 1343
		Rect(btn0X, btnY, btnW, btnH), -- 1343
		Rect(btn1X, btnY, btnW, btnH) -- 1343
	} -- 1343
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1345
	local cur = selected -- 1346
	if frame.click and hit >= 0 then -- 1347
		cur = hit -- 1348
	elseif frame.keys.left or frame.keys.up then -- 1349
		cur = 0 -- 1350
	elseif frame.keys.right or frame.keys.down then -- 1351
		cur = 1 -- 1352
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1353
		cur = hit -- 1354
	end -- 1354
	if cur ~= selected then -- 1356
		setSelected(cur) -- 1357
		self:emitSound("hover") -- 1358
	end -- 1358
	uiDraw:drawRect( -- 1361
		Rect(0, 0, w, h), -- 1361
		Color(6, 8, 14, 186) -- 1361
	) -- 1361
	uiDraw:drawRect( -- 1362
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1362
		Color(14, 17, 26, 244) -- 1362
	) -- 1362
	drawFiligreeCorners( -- 1363
		uiInkDraw, -- 1363
		uiArt, -- 1363
		"confirm_dlg_frame", -- 1363
		dlgX, -- 1363
		dlgY, -- 1363
		dlgW, -- 1363
		dlgH, -- 1363
		PALETTE.silkLine, -- 1363
		0.85, -- 1363
		28, -- 1363
		true, -- 1363
		5 -- 1363
	) -- 1363
	texts:put( -- 1364
		"lg", -- 1364
		heading, -- 1364
		w * 0.5, -- 1364
		dlgY + dlgH - 44, -- 1364
		toColor(PALETTE.textBright), -- 1364
		0.5, -- 1364
		0.5, -- 1364
		"Center", -- 1364
		3, -- 1364
		0.98, -- 1364
		0.1 -- 1364
	) -- 1364
	drawHairline( -- 1365
		uiInkDraw, -- 1365
		uiArt, -- 1365
		"confirm_dlg_div", -- 1365
		w * 0.5, -- 1365
		dlgY + dlgH - 72, -- 1365
		dlgW - 84, -- 1365
		PALETTE.silkDim, -- 1365
		0.56, -- 1365
		true, -- 1365
		4 -- 1365
	) -- 1365
	texts:put( -- 1366
		"sm", -- 1366
		message, -- 1366
		w * 0.5, -- 1366
		dlgY + dlgH - 110, -- 1366
		toColor(PALETTE.textMid), -- 1366
		0.5, -- 1366
		0.5, -- 1366
		"Center", -- 1366
		0.8, -- 1366
		0.94, -- 1366
		0.08 -- 1366
	) -- 1366
	local labels = {confirmLabel, cancelLabel} -- 1368
	local bi = 0 -- 1369
	do -- 1369
		bi = 0 -- 1370
		while bi < 2 do -- 1370
			local bx = boxes[bi + 1] -- 1371
			local isSel = cur == bi -- 1372
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 1373
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1376
			uiInkDraw:drawRect( -- 1379
				bx, -- 1379
				fillCol, -- 1379
				1.1, -- 1379
				toColor(borderCol, isSel and 235 or 145) -- 1379
			) -- 1379
			texts:put( -- 1380
				"sm", -- 1381
				labels[bi + 1], -- 1382
				bx.x + bx.width * 0.5, -- 1383
				bx.y + bx.height * 0.5, -- 1384
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 1385
				0.5, -- 1386
				0.5, -- 1387
				"Center", -- 1388
				2, -- 1389
				isSel and 1 or 0.84, -- 1390
				0.08 -- 1391
			) -- 1391
			bi = bi + 1 -- 1370
		end -- 1370
	end -- 1370
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1395
		return cur == 0 and "confirm" or "cancel" -- 1396
	end -- 1396
	return "none" -- 1398
end -- 1315
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 1401
	local label = "仍要返回标题" -- 1405
	if action.type == "quit" then -- 1406
		label = "仍要退出" -- 1406
	end -- 1406
	if action.type == "jump" then -- 1407
		label = "仍要进入章节" -- 1407
	end -- 1407
	local decision = self:drawConfirmDialog( -- 1408
		frame, -- 1409
		uiDraw, -- 1409
		uiInkDraw, -- 1409
		uiArt, -- 1409
		texts, -- 1409
		w, -- 1409
		h, -- 1409
		"自动存档失败", -- 1410
		"现在离开会丢失上次存档后的进度。", -- 1410
		label, -- 1410
		"留在游戏", -- 1410
		self.unsavedExitSel, -- 1411
		function(sel) -- 1411
			self.unsavedExitSel = sel -- 1411
		end -- 1411
	) -- 1411
	if decision ~= "none" then -- 1413
		self.unsavedExit = nil -- 1414
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 1415
		self:resetInput() -- 1416
	end -- 1416
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 1418
end -- 1401
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 1422
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 1434
	if #self.saveSlots == 0 then -- 1435
		self:refreshSaveSlots() -- 1436
	end -- 1436
	local slots = self.saveSlots -- 1438
	if self.saveSelected >= #slots then -- 1439
		self.saveSelected = 0 -- 1440
	end -- 1440
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 1443
		self:emitSound("back") -- 1444
		return backAction -- 1445
	end -- 1445
	uiDraw:drawRect( -- 1448
		Rect(0, 0, w, h), -- 1448
		Color(10, 12, 19, 208) -- 1448
	) -- 1448
	local target = getActiveTarget() -- 1450
	local ____opt_6 = getReleaseConfig() -- 1451
	local isPortableSave = (____opt_6 and ____opt_6.saveLayout) == "portable" -- 1451
	local marginX = math.max( -- 1452
		96, -- 1452
		56 + math.max(frame.safe.left, frame.safe.right) -- 1452
	) -- 1452
	local topHeadY = h - 58 - frame.safe.top * 0.35 -- 1453
	texts:put( -- 1454
		"lg", -- 1454
		fromPause and "存取档案" or "读取存档", -- 1454
		marginX, -- 1454
		topHeadY, -- 1454
		toColor(PALETTE.textBright), -- 1454
		0, -- 1454
		0.5, -- 1454
		"Left", -- 1454
		4, -- 1454
		0.98, -- 1454
		0.1 -- 1454
	) -- 1454
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or (isPortableSave and "便携目录 saves/ · 支持自动存档与三处独立槽位" or "本机存档 · 支持自动存档与三处独立槽位") -- 1455
	texts:put( -- 1460
		"xs", -- 1460
		subDesc, -- 1460
		marginX + 168, -- 1460
		topHeadY - 2, -- 1460
		toColor(PALETTE.amberCore), -- 1460
		0, -- 1460
		0.5, -- 1460
		"Left", -- 1460
		1.2, -- 1460
		0.86, -- 1460
		0.08 -- 1460
	) -- 1460
	drawHairline( -- 1461
		uiInkDraw, -- 1461
		uiArt, -- 1461
		"saves_top_line", -- 1461
		w * 0.5, -- 1461
		topHeadY - 30, -- 1461
		w - marginX * 2, -- 1461
		PALETTE.silkDim, -- 1461
		0.6, -- 1461
		true, -- 1461
		2 -- 1461
	) -- 1461
	local panelW = math.min(880, w - marginX * 2) -- 1463
	local panelX = (w - panelW) * 0.5 -- 1464
	local cardH = 92 -- 1465
	local cardGap = 16 -- 1466
	local firstTop = topHeadY - 58 -- 1467
	local cardBoxes = {} -- 1468
	local i = 0 -- 1469
	do -- 1469
		i = 0 -- 1470
		while i < #slots do -- 1470
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 1471
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 1472
			i = i + 1 -- 1470
		end -- 1470
	end -- 1470
	local function actionsForSlot(slot) -- 1475
		local acts = {} -- 1476
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 1477
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 1478
		end -- 1478
		if slot.exists then -- 1480
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 1481
		end -- 1481
		if slot.status ~= "missing" then -- 1483
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 1484
		end -- 1484
		return acts -- 1486
	end -- 1475
	if self.saveConfirmKind == "" then -- 1489
		local prevSel = self.saveSelected -- 1490
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 1491
		if self.saveSelected ~= prevSel then -- 1492
			self.saveActionSelected = 0 -- 1493
			self:emitSound("hover") -- 1494
		end -- 1494
	end -- 1494
	local function slotTitleOf(id) -- 1498
		if id == "auto" then -- 1499
			return "自动存档" -- 1499
		end -- 1499
		if id == 1 then -- 1500
			return "档案一" -- 1500
		end -- 1500
		if id == 2 then -- 1501
			return "档案二" -- 1501
		end -- 1501
		return "档案三" -- 1502
	end -- 1498
	local activeActionBoxes = {} -- 1505
	local activeActions = {} -- 1506
	do -- 1506
		i = 0 -- 1508
		while i < #slots do -- 1508
			local slot = slots[i + 1] -- 1509
			local box = cardBoxes[i + 1] -- 1510
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 1511
			local acts = actionsForSlot(slot) -- 1512
			if self.saveSelected == i then -- 1513
				activeActions = acts -- 1514
				if self.saveActionSelected >= #acts then -- 1515
					self.saveActionSelected = 0 -- 1516
				end -- 1516
			end -- 1516
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 1520
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 1521
			uiInkDraw:drawRect( -- 1522
				box, -- 1522
				cardBg, -- 1522
				active and 1.3 or 0.8, -- 1522
				toColor(cardBorder, active and 225 or 120) -- 1522
			) -- 1522
			if active then -- 1523
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1524
				drawSilkRibbon( -- 1525
					uiDraw, -- 1525
					uiArt, -- 1525
					"save_rib_" .. tostring(i), -- 1525
					panelX + panelW * 0.5, -- 1525
					box.y + box.height * 0.5, -- 1525
					panelW + 10, -- 1525
					box.height - 6, -- 1525
					PALETTE.rougeSoft, -- 1525
					0.24 * breathe, -- 1525
					0 -- 1525
				) -- 1525
				drawBlossomDot( -- 1526
					uiInkDraw, -- 1526
					uiArt, -- 1526
					"save_dot_" .. tostring(i), -- 1526
					box.x + 22, -- 1526
					box.y + box.height - 28, -- 1526
					13, -- 1526
					PALETTE.rouge, -- 1526
					0.96, -- 1526
					4 -- 1526
				) -- 1526
				fillRadialGlow( -- 1527
					uiGlow, -- 1527
					box.x + 22, -- 1527
					box.y + box.height - 28, -- 1527
					18, -- 1527
					14, -- 1527
					toColor(PALETTE.rouge, 24 * breathe), -- 1527
					Color(182, 58, 56, 0), -- 1527
					10 -- 1527
				) -- 1527
			else -- 1527
				drawBlossomDot( -- 1529
					uiInkDraw, -- 1529
					uiArt, -- 1529
					"save_dot_" .. tostring(i), -- 1529
					box.x + 22, -- 1529
					box.y + box.height - 28, -- 1529
					7, -- 1529
					PALETTE.silkDim, -- 1529
					0.48, -- 1529
					3 -- 1529
				) -- 1529
			end -- 1529
			local titleX = box.x + 44 -- 1532
			local titleY = box.y + box.height - 28 -- 1533
			texts:put( -- 1534
				"md", -- 1534
				slotTitleOf(slot.id), -- 1534
				titleX, -- 1534
				titleY, -- 1534
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1534
				0, -- 1534
				0.5, -- 1534
				"Left", -- 1534
				2.2, -- 1534
				active and 1 or 0.88, -- 1534
				0.08 -- 1534
			) -- 1534
			if slot.exists then -- 1536
				local rt = themeOf(slot.roomKey) -- 1537
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 1538
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 1539
				texts:put( -- 1540
					"sm", -- 1540
					chapTag, -- 1540
					titleX + 118, -- 1540
					titleY, -- 1540
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 1540
					0, -- 1540
					0.5, -- 1540
					"Left", -- 1540
					1.4, -- 1540
					0.94, -- 1540
					0.08 -- 1540
				) -- 1540
				local parts = {} -- 1542
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 1543
				local dur = formatPlayDuration(slot.playSeconds) -- 1544
				if dur ~= "" then -- 1545
					parts[#parts + 1] = "时长 " .. dur -- 1546
				end -- 1546
				local savedStr = formatSavedAt(slot.savedAt) -- 1548
				if savedStr ~= "" then -- 1549
					parts[#parts + 1] = "保存于 " .. savedStr -- 1550
				end -- 1550
				if slot.recovered then -- 1552
					parts[#parts + 1] = "备份恢复" -- 1553
				end -- 1553
				texts:put( -- 1555
					"xs", -- 1555
					table.concat(parts, "   ·   "), -- 1555
					titleX, -- 1555
					box.y + 26, -- 1555
					toColor(PALETTE.textDim), -- 1555
					0, -- 1555
					0.5, -- 1555
					"Left", -- 1555
					0.8, -- 1555
					0.88, -- 1555
					0.08 -- 1555
				) -- 1555
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 1556
				texts:put( -- 1557
					"sm", -- 1557
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 1557
					titleX + 118, -- 1557
					titleY, -- 1557
					toColor(PALETTE.rouge), -- 1557
					0, -- 1557
					0.5, -- 1557
					"Left", -- 1557
					1.4, -- 1557
					0.94, -- 1557
					0.08 -- 1557
				) -- 1557
				texts:put( -- 1558
					"xs", -- 1558
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 1558
					titleX, -- 1558
					box.y + 26, -- 1558
					toColor(PALETTE.textDim), -- 1558
					0, -- 1558
					0.5, -- 1558
					"Left", -- 1558
					0.8, -- 1558
					0.82, -- 1558
					0.08 -- 1558
				) -- 1558
			else -- 1558
				texts:put( -- 1560
					"sm", -- 1560
					"空档", -- 1560
					titleX + 118, -- 1560
					titleY, -- 1560
					toColor(PALETTE.textDim), -- 1560
					0, -- 1560
					0.5, -- 1560
					"Left", -- 1560
					1.4, -- 1560
					0.72, -- 1560
					0.08 -- 1560
				) -- 1560
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and "轻触右侧「存入此档」保存当前进度" or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 或点右侧「存入此档」保存进度" or "按回车或点击右侧「存入此档」保存当前进度")) or "游玩中可在暂歇菜单手动保存") -- 1561
				texts:put( -- 1570
					"xs", -- 1570
					emptyTip, -- 1570
					titleX, -- 1570
					box.y + 26, -- 1570
					toColor(PALETTE.textDim), -- 1570
					0, -- 1570
					0.5, -- 1570
					"Left", -- 1570
					0.8, -- 1570
					0.7, -- 1570
					0.08 -- 1570
				) -- 1570
			end -- 1570
			local touchBtn = frame.mode == "touch" -- 1574
			local btnW = touchBtn and 102 or 88 -- 1575
			local btnH = touchBtn and 38 or 30 -- 1576
			local btnGap = touchBtn and 10 or 8 -- 1577
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 1578
			local actStartX = box.x + box.width - 18 - totalActW -- 1579
			local actY = box.y + (box.height - btnH) * 0.5 -- 1580
			local rowBtnBoxes = {} -- 1581
			local ai = 0 -- 1582
			do -- 1582
				ai = 0 -- 1583
				while ai < #acts do -- 1583
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH) -- 1584
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 1585
					local btnFocused = active and self.saveActionSelected == ai -- 1586
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 1587
					local highlight = btnFocused or btnHover -- 1588
					local isDel = acts[ai + 1].id == "delete" -- 1589
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 1590
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1593
					uiInkDraw:drawRect( -- 1596
						bx, -- 1596
						bg, -- 1596
						1, -- 1596
						toColor(bd, highlight and 235 or 135) -- 1596
					) -- 1596
					texts:put( -- 1597
						"xs", -- 1598
						acts[ai + 1].zh, -- 1599
						bx.x + bx.width * 0.5, -- 1600
						bx.y + bx.height * 0.5, -- 1601
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 1602
						0.5, -- 1603
						0.5, -- 1604
						"Center", -- 1605
						0.8, -- 1606
						highlight and 1 or 0.86, -- 1607
						0.08 -- 1608
					) -- 1608
					ai = ai + 1 -- 1583
				end -- 1583
			end -- 1583
			if self.saveSelected == i then -- 1611
				activeActionBoxes = rowBtnBoxes -- 1612
			end -- 1612
			i = i + 1 -- 1508
		end -- 1508
	end -- 1508
	local backX = marginX -- 1616
	local backY = 38 + frame.safe.bottom * 0.45 -- 1617
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 1618
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 1619
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 1620
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 1623
	drawSilkKeycap( -- 1624
		uiInkDraw, -- 1624
		texts, -- 1624
		backX, -- 1624
		backY + 4, -- 1624
		savesKeyW, -- 1624
		24, -- 1624
		savesBackKey, -- 1624
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1624
		0.92, -- 1624
		backHover -- 1624
	) -- 1624
	texts:put( -- 1625
		"sm", -- 1625
		fromPause and "返回暂停" or "返回标题", -- 1625
		backX + savesKeyW + 12, -- 1625
		backY + 16, -- 1625
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1625
		0, -- 1625
		0.5, -- 1625
		"Left", -- 1625
		1.8, -- 1625
		0.9, -- 1625
		0.08 -- 1625
	) -- 1625
	local savesRightHint = frame.mode == "touch" and "轻触槽位或右侧按钮操作" or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 1626
	texts:put( -- 1631
		"xs", -- 1631
		savesRightHint, -- 1631
		w - marginX, -- 1631
		backY + 16, -- 1631
		toColor(PALETTE.textDim), -- 1631
		1, -- 1631
		0.5, -- 1631
		"Right", -- 1631
		1.2, -- 1631
		0.78, -- 1631
		0.08 -- 1631
	) -- 1631
	if self.saveConfirmKind ~= "" then -- 1633
		local isDel = self.saveConfirmKind == "delete" -- 1634
		local dlgRes = self:drawConfirmDialog( -- 1635
			frame, -- 1636
			uiDraw, -- 1637
			uiInkDraw, -- 1638
			uiArt, -- 1639
			texts, -- 1640
			w, -- 1641
			h, -- 1642
			isDel and "删除存档" or "覆盖存档", -- 1643
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 1644
			isDel and "确认删除" or "确认覆盖", -- 1647
			"取消", -- 1648
			self.saveConfirmSel, -- 1649
			function(sel) -- 1650
				self.saveConfirmSel = sel -- 1651
			end -- 1650
		) -- 1650
		if dlgRes == "confirm" then -- 1654
			local kind = self.saveConfirmKind -- 1655
			local slotId = self.saveConfirmSlot -- 1656
			self.saveConfirmKind = "" -- 1657
			self:resetInput() -- 1658
			self:emitSound(kind == "delete" and "back" or "confirm") -- 1659
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 1660
		end -- 1660
		if dlgRes == "cancel" then -- 1662
			self.saveConfirmKind = "" -- 1663
			self:emitSound("back") -- 1664
			self:resetInput() -- 1665
		end -- 1665
		return {type = "none"} -- 1667
	end -- 1667
	if frame.click and backHover then -- 1670
		self:emitSound("back") -- 1671
		return backAction -- 1672
	end -- 1672
	if #activeActions > 0 then -- 1675
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 1676
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 1677
			self.saveActionSelected = hitAct -- 1678
			self:emitSound("hover") -- 1679
		end -- 1679
		if frame.keys.left then -- 1681
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 1682
			self:emitSound("hover") -- 1683
		elseif frame.keys.right then -- 1684
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 1685
			self:emitSound("hover") -- 1686
		end -- 1686
		local triggerIdx = -1 -- 1689
		if frame.click and hitAct >= 0 then -- 1690
			self.saveActionSelected = hitAct -- 1691
			triggerIdx = hitAct -- 1692
		elseif frame.keys.confirm then -- 1693
			triggerIdx = self.saveActionSelected -- 1694
		end -- 1694
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 1697
			local chosen = activeActions[triggerIdx + 1] -- 1698
			local slot = slots[self.saveSelected + 1] -- 1699
			if chosen.id == "load" then -- 1700
				self:emitSound("start") -- 1701
				self:resetInput() -- 1702
				return {type = "loadSlot", slot = slot.id} -- 1703
			end -- 1703
			if chosen.id == "save" then -- 1705
				if slot.status ~= "missing" then -- 1706
					self.saveConfirmKind = "overwrite" -- 1707
					self.saveConfirmSlot = slot.id -- 1708
					self.saveConfirmSel = 1 -- 1709
					self:emitSound("confirm") -- 1710
					self:resetInput() -- 1711
					return {type = "none"} -- 1712
				end -- 1712
				self:emitSound("confirm") -- 1714
				self:resetInput() -- 1715
				return {type = "saveSlot", slot = slot.id} -- 1716
			end -- 1716
			if chosen.id == "delete" then -- 1718
				self.saveConfirmKind = "delete" -- 1719
				self.saveConfirmSlot = slot.id -- 1720
				self.saveConfirmSel = 1 -- 1721
				self:emitSound("confirm") -- 1722
				self:resetInput() -- 1723
				return {type = "none"} -- 1724
			end -- 1724
		end -- 1724
	end -- 1724
	return {type = "none"} -- 1729
end -- 1422
function MenuRenderer.prototype.navigateChapter(self, cur, keys) -- 1732
	local entry = CHAPTERS[cur + 1] -- 1733
	if entry == nil then -- 1734
		return 0 -- 1735
	end -- 1735
	if keys.left then -- 1737
		if cur == COMMON_START then -- 1738
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 1739
				return MUSEUM_CHAPTER_IDX -- 1740
			end -- 1740
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 1742
		end -- 1742
		if cur == SOLDIER_START or cur == CHILD_START then -- 1744
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 1745
		end -- 1745
		if cur == MUSEUM_CHAPTER_IDX then -- 1747
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 1748
		end -- 1748
		return math.max(0, cur - 1) -- 1750
	end -- 1750
	if keys.right then -- 1752
		if cur == GATE_CHAPTER_IDX then -- 1753
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 1754
				return CHILD_START -- 1755
			end -- 1755
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 1757
		end -- 1757
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 1759
			self.lastEndingSelected = cur -- 1760
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 1761
		end -- 1761
		if cur == MUSEUM_CHAPTER_IDX then -- 1763
			return COMMON_START -- 1764
		end -- 1764
		return math.min(#CHAPTERS - 1, cur + 1) -- 1766
	end -- 1766
	if keys.down then -- 1768
		if entry.track == "common" then -- 1769
			local next = nearestOnTrack("soldier", entry.col) -- 1770
			return next >= 0 and next or cur -- 1771
		end -- 1771
		if entry.track == "soldier" then -- 1773
			local next = nearestOnTrack("child", entry.col) -- 1774
			return next >= 0 and next or cur -- 1775
		end -- 1775
		if entry.track == "extra" and CHILD_END_IDX >= 0 then -- 1777
			return CHILD_END_IDX -- 1778
		end -- 1778
		return cur -- 1780
	end -- 1780
	if keys.up then -- 1782
		if entry.track == "child" then -- 1783
			local next = nearestOnTrack("soldier", entry.col) -- 1784
			return next >= 0 and next or cur -- 1785
		end -- 1785
		if entry.track == "soldier" then -- 1787
			local next = nearestOnTrack("common", entry.col) -- 1788
			return next >= 0 and next or cur -- 1789
		end -- 1789
		if entry.track == "extra" and SOLDIER_END_IDX >= 0 then -- 1791
			return SOLDIER_END_IDX -- 1792
		end -- 1792
		return cur -- 1794
	end -- 1794
	return cur -- 1796
end -- 1732
function MenuRenderer.prototype.isSessionChapter(self, entry) -- 1799
	if not self.hasSession or self.sessionRoomKey == "" or entry.room.key ~= self.sessionRoomKey then -- 1800
		return false -- 1801
	end -- 1801
	if entry.route == nil then -- 1803
		return true -- 1804
	end -- 1804
	if self.sessionRoute == "" then -- 1806
		return entry.route == "child" -- 1807
	end -- 1807
	return entry.route == self.sessionRoute -- 1809
end -- 1799
function MenuRenderer.prototype.isEntryCleared(self, entry) -- 1812
	if entry.isMuseum then -- 1813
		return self.archiveMuseumSeen -- 1814
	end -- 1814
	if entry.isEnding and entry.route == "soldier" then -- 1816
		return self.archiveSoldierCleared -- 1817
	end -- 1817
	if entry.isEnding and entry.route == "child" then -- 1819
		return self.archiveChildCleared -- 1820
	end -- 1820
	return false -- 1822
end -- 1812
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1825
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 1835
	if frame.back or frame.rightClick then -- 1836
		self:emitSound("back") -- 1837
		return back -- 1838
	end -- 1838
	local layout = computeChapterLayout(w, h, frame.safe) -- 1841
	local stationBoxes = {} -- 1842
	local s = 0 -- 1843
	do -- 1843
		s = 0 -- 1844
		while s < #layout.stations do -- 1844
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 1845
			s = s + 1 -- 1844
		end -- 1844
	end -- 1844
	local prevSelected = self.chapterSelected -- 1848
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 1849
	local keys = frame.keys -- 1850
	if frame.click and hitStation >= 0 then -- 1851
		self.chapterSelected = hitStation -- 1852
	elseif keys.left or keys.right or keys.up or keys.down then -- 1853
		self.chapterSelected = self:navigateChapter(self.chapterSelected, keys) -- 1854
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 1855
		local step = frame.wheelY > 0.1 and -1 or 1 -- 1856
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1857
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 1858
		self.chapterSelected = hitStation -- 1859
	end -- 1859
	if self.chapterSelected ~= prevSelected then -- 1861
		self.museumLockFlash = 0 -- 1862
		local ____opt_8 = CHAPTERS[self.chapterSelected + 1] -- 1863
		if ____opt_8 and ____opt_8.isEnding then -- 1863
			self.lastEndingSelected = self.chapterSelected -- 1864
		end -- 1864
		self:emitSound("hover") -- 1866
	end -- 1866
	uiDraw:drawRect( -- 1869
		Rect(0, 0, w, h), -- 1869
		Color(10, 12, 19, 206) -- 1869
	) -- 1869
	local marginX = layout.marginX -- 1871
	local topHeadY = h - 54 - frame.safe.top * 0.35 -- 1872
	texts:put( -- 1873
		"banner", -- 1873
		"选择章节", -- 1873
		marginX, -- 1873
		topHeadY, -- 1873
		toColor(PALETTE.textBright), -- 1873
		0, -- 1873
		0.5, -- 1873
		"Left", -- 1873
		4.5, -- 1873
		0.96, -- 1873
		0.1 -- 1873
	) -- 1873
	local badgeW = 114 -- 1876
	local badgeH = 24 -- 1877
	local badgeGap = 10 -- 1878
	local badgeY = topHeadY - 14 -- 1879
	local lampBadgeX = w - marginX - badgeW -- 1880
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 1881
	local function drawEndingBadge(bx, label, cleared, col) -- 1882
		uiInkDraw:drawRect( -- 1883
			Rect(bx, badgeY, badgeW, badgeH), -- 1884
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 1885
			cleared and 1.1 or 0.7, -- 1886
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 1887
		) -- 1887
		local dotX = bx + 14 -- 1889
		local dotY = badgeY + badgeH * 0.5 -- 1890
		if cleared then -- 1891
			drawDiamond( -- 1892
				uiInkDraw, -- 1892
				dotX, -- 1892
				dotY, -- 1892
				4.5, -- 1892
				toColor(col, 240) -- 1892
			) -- 1892
		else -- 1892
			drawDiamond( -- 1894
				uiInkDraw, -- 1894
				dotX, -- 1894
				dotY, -- 1894
				4.2, -- 1894
				Color(0, 0, 0, 0), -- 1894
				1, -- 1894
				toColor(PALETTE.silkDim, 140) -- 1894
			) -- 1894
		end -- 1894
		texts:put( -- 1896
			"xs", -- 1897
			label, -- 1898
			bx + 26, -- 1899
			dotY, -- 1900
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 1901
			0, -- 1902
			0.5, -- 1903
			"Left", -- 1904
			1, -- 1905
			cleared and 0.96 or 0.72, -- 1906
			0.08 -- 1907
		) -- 1907
	end -- 1882
	drawEndingBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan) -- 1910
	drawEndingBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber) -- 1911
	drawHairline( -- 1913
		uiInkDraw, -- 1913
		uiArt, -- 1913
		"chap_top_line", -- 1913
		w * 0.5, -- 1913
		topHeadY - 30, -- 1913
		w - marginX * 2, -- 1913
		PALETTE.silkDim, -- 1913
		0.58, -- 1913
		true, -- 1913
		2 -- 1913
	) -- 1913
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 1915
	local activeRoom = activeEntry.room -- 1916
	local theme = themeOf(activeRoom.key) -- 1917
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 1918
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 1919
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 1920
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 1921
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 1922
	local museumLocked = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 1923
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素" -- 1924
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 1925
	local winX = layout.winX -- 1935
	local winY = layout.winY -- 1936
	local winW = layout.winW -- 1937
	local winH = layout.winH -- 1938
	local winBox = Rect(winX, winY, winW, winH) -- 1939
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 1940
	uiArt:tryPlace( -- 1942
		"ink_frame_mask", -- 1942
		"chap_win_shadow", -- 1942
		winX + winW * 0.5, -- 1942
		winY + winH * 0.5, -- 1942
		winW + 38, -- 1942
		winH + 30, -- 1942
		{ -- 1942
			color = toColor(PALETTE.inkVoid), -- 1943
			opacity = 0.88, -- 1943
			layer = -2 -- 1943
		} -- 1943
	) -- 1943
	local bgSlot = museumLocked and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key)) -- 1945
	local ____opt_10 = ASSET_SLOTS[bgSlot] -- 1948
	local slotAnchorY = ____opt_10 and ____opt_10.anchorY or 0 -- 1948
	local artH = winH - 8 -- 1949
	uiArt:tryPlace( -- 1950
		bgSlot, -- 1950
		"chap_win_art", -- 1950
		winX + winW * 0.5, -- 1950
		winY + 4 + artH * slotAnchorY, -- 1950
		winW - 8, -- 1950
		artH, -- 1950
		{opacity = museumLocked and 0.62 or 0.94, layer = -1} -- 1950
	) -- 1950
	fillVGradRect( -- 1953
		uiInkDraw, -- 1953
		winX, -- 1953
		winY, -- 1953
		winW, -- 1953
		56, -- 1953
		Color(10, 12, 19, 210), -- 1953
		Color(10, 12, 19, 0) -- 1953
	) -- 1953
	fillVGradRect( -- 1954
		uiInkDraw, -- 1954
		winX, -- 1954
		winY + winH - 42, -- 1954
		winW, -- 1954
		42, -- 1954
		Color(10, 12, 19, 0), -- 1954
		Color(10, 12, 19, 155) -- 1954
	) -- 1954
	fillHGradRect( -- 1955
		uiInkDraw, -- 1955
		winX, -- 1955
		winY, -- 1955
		30, -- 1955
		winH, -- 1955
		Color(10, 12, 19, 130), -- 1955
		Color(10, 12, 19, 0) -- 1955
	) -- 1955
	fillHGradRect( -- 1956
		uiInkDraw, -- 1956
		winX + winW - 30, -- 1956
		winY, -- 1956
		30, -- 1956
		winH, -- 1956
		Color(10, 12, 19, 0), -- 1956
		Color(10, 12, 19, 130) -- 1956
	) -- 1956
	drawFiligreeCorners( -- 1957
		uiInkDraw, -- 1957
		uiArt, -- 1957
		"chap_win_frame", -- 1957
		winX, -- 1957
		winY, -- 1957
		winW, -- 1957
		winH, -- 1957
		winHover and PALETTE.textBright or trackAccent, -- 1957
		winHover and 0.92 or 0.72, -- 1957
		30, -- 1957
		true, -- 1957
		3 -- 1957
	) -- 1957
	texts:put( -- 1959
		"xs", -- 1960
		(((theme.actCode .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 1961
		winX + 18, -- 1962
		winY + 20, -- 1963
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid), -- 1964
		0, -- 1965
		0.5, -- 1966
		"Left", -- 1967
		1.4, -- 1968
		0.94, -- 1969
		0.08 -- 1970
	) -- 1970
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 1974
	local isCleared = self:isEntryCleared(activeEntry) -- 1975
	local winStatusLabel = "" -- 1976
	local winStatusCol = PALETTE.silkLine -- 1977
	if isCurrentSess then -- 1978
		winStatusLabel = "当前存档" -- 1979
		winStatusCol = PALETTE.cyanCore -- 1980
	elseif museumLocked then -- 1981
		winStatusLabel = bothCleared and "旧井可启" or "未解锁" -- 1982
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.textDim -- 1983
	elseif isCleared then -- 1984
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 1985
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 1986
	end -- 1986
	if winStatusLabel ~= "" then -- 1988
		local stW = math.max( -- 1989
			76, -- 1989
			visualTextWidth(winStatusLabel, 15) + 22 -- 1989
		) -- 1989
		local stX = winX + winW - stW - 14 -- 1990
		local stY = winY + winH - 34 -- 1991
		uiInkDraw:drawRect( -- 1992
			Rect(stX, stY, stW, 22), -- 1992
			Color(12, 16, 24, 210), -- 1992
			0.9, -- 1992
			toColor(winStatusCol, 200) -- 1992
		) -- 1992
		texts:put( -- 1993
			"xs", -- 1993
			winStatusLabel, -- 1993
			stX + stW * 0.5, -- 1993
			stY + 11, -- 1993
			toColor(winStatusCol), -- 1993
			0.5, -- 1993
			0.5, -- 1993
			"Center", -- 1993
			1, -- 1993
			0.96, -- 1993
			0.06 -- 1993
		) -- 1993
	end -- 1993
	local infoX = winX + winW + 36 -- 1996
	local infoW = math.max(260, w - marginX - infoX) -- 1997
	local infoCenterY = winY + winH * 0.5 -- 1998
	drawMistCurve( -- 1999
		uiArt, -- 1999
		"chap_info_mist", -- 1999
		infoX + infoW * 0.5, -- 1999
		infoCenterY + 34, -- 1999
		math.min(440, infoW + 20), -- 1999
		82, -- 1999
		trackAccent, -- 1999
		0.22, -- 1999
		-1 -- 1999
	) -- 1999
	local volTagY = winY + winH - 16 -- 2001
	texts:put( -- 2002
		"xs", -- 2002
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 2002
		infoX, -- 2002
		volTagY, -- 2002
		toColor(trackAccent), -- 2002
		0, -- 2002
		0.5, -- 2002
		"Left", -- 2002
		2, -- 2002
		0.95, -- 2002
		0.08 -- 2002
	) -- 2002
	local sep = " · " -- 2005
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 2006
	local titleY = winY + winH - 60 -- 2007
	if sIdx > 0 then -- 2008
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 2009
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 2010
		local xlLW = visualTextWidth(leftPart, 44) -- 2011
		local xlRW = visualTextWidth(rightPart, 44) -- 2012
		local useXl = xlLW + xlRW + 40 <= infoW -- 2013
		local titleBucket = useXl and "xl" or "lg" -- 2014
		local lw = useXl and xlLW or visualTextWidth(leftPart, 28) -- 2015
		local dotGap = useXl and 18 or 13 -- 2016
		texts:put( -- 2017
			titleBucket, -- 2017
			leftPart, -- 2017
			infoX, -- 2017
			titleY, -- 2017
			toColor(PALETTE.textBright), -- 2017
			0, -- 2017
			0.5, -- 2017
			"Left", -- 2017
			useXl and 1.8 or 1.4, -- 2017
			1, -- 2017
			0.1 -- 2017
		) -- 2017
		drawBlossomDot( -- 2018
			uiInkDraw, -- 2018
			uiArt, -- 2018
			"chap_title_dot", -- 2018
			infoX + lw + dotGap, -- 2018
			titleY - 1, -- 2018
			useXl and 11 or 8, -- 2018
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 2018
			0.92, -- 2018
			4 -- 2018
		) -- 2018
		texts:put( -- 2019
			titleBucket, -- 2019
			rightPart, -- 2019
			infoX + lw + dotGap * 2, -- 2019
			titleY, -- 2019
			toColor(PALETTE.textBright), -- 2019
			0, -- 2019
			0.5, -- 2019
			"Left", -- 2019
			useXl and 1.8 or 1.4, -- 2019
			1, -- 2019
			0.1 -- 2019
		) -- 2019
	else -- 2019
		local useXl = visualTextWidth(activeTitleZh, 44) <= infoW -- 2021
		texts:put( -- 2022
			useXl and "xl" or "lg", -- 2022
			activeTitleZh, -- 2022
			infoX, -- 2022
			titleY, -- 2022
			toColor(PALETTE.textBright), -- 2022
			0, -- 2022
			0.5, -- 2022
			"Left", -- 2022
			1.8, -- 2022
			1, -- 2022
			0.1 -- 2022
		) -- 2022
	end -- 2022
	local divY = titleY - 30 -- 2025
	drawHairline( -- 2026
		uiInkDraw, -- 2026
		uiArt, -- 2026
		"chap_info_line", -- 2026
		infoX + math.min(210, infoW * 0.5), -- 2026
		divY, -- 2026
		math.min(420, infoW), -- 2026
		PALETTE.silkDim, -- 2026
		0.56, -- 2026
		false, -- 2026
		2 -- 2026
	) -- 2026
	local whisperY = divY - 24 -- 2028
	local displayWhisper = museumLocked and (bothCleared and "双结局已成，序章旧井井口已现微光。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 2029
	texts:put( -- 2032
		"sm", -- 2032
		displayWhisper, -- 2032
		infoX, -- 2032
		whisperY, -- 2032
		toColor(PALETTE.textMid), -- 2032
		0, -- 2032
		0.5, -- 2032
		"Left", -- 2032
		0.6, -- 2032
		0.95, -- 2032
		0.08 -- 2032
	) -- 2032
	local ruleY = whisperY - 28 -- 2034
	local ruleText = activeEntry.ruleHint or "" -- 2035
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 2036
	if activeEntry.isMuseum then -- 2043
		if self.archiveMuseumSeen then -- 2044
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 2045
			ruleCol = PALETTE.emerald -- 2046
		elseif bothCleared then -- 2047
			ruleText = "双结局已成！请从标题「开始游戏」入序章，走近旧井拾取即可开启。" -- 2048
			ruleCol = self.museumLockFlash > 0 and PALETTE.crimsonCore or PALETTE.amber -- 2049
		else -- 2049
			ruleText = "解锁条件：正式局先后通关「北塔·团圆」与「北塔·留灯」，再入序章旧井。" -- 2051
			ruleCol = self.museumLockFlash > 0 and PALETTE.crimsonCore or PALETTE.textDim -- 2052
		end -- 2052
	end -- 2052
	if ruleText ~= "" then -- 2055
		texts:put( -- 2056
			"xs", -- 2056
			ruleText, -- 2056
			infoX, -- 2056
			ruleY, -- 2056
			toColor(ruleCol), -- 2056
			0, -- 2056
			0.5, -- 2056
			"Left", -- 2056
			0.4, -- 2056
			0.94, -- 2056
			0.08 -- 2056
		) -- 2056
	end -- 2056
	local presetClicked = false -- 2060
	local isGateHub = activeRoom.key == "gate" -- 2061
	local goY = winY + 8 -- 2062
	local goH = 40 -- 2063
	if isGateHub then -- 2064
		local presetY = goY + goH + 14 -- 2065
		local presetH = 28 -- 2066
		local lblW = 70 -- 2067
		local pillGap = 10 -- 2068
		local keyHintW = frame.mode == "touch" and 0 or 72 -- 2069
		local pillW = math.min( -- 2070
			186, -- 2070
			math.max( -- 2070
				132, -- 2070
				math.floor((infoW - lblW - pillGap * 2 - keyHintW) / 2) -- 2070
			) -- 2070
		) -- 2070
		local pill0X = infoX + lblW + 6 -- 2071
		local pill1X = pill0X + pillW + pillGap -- 2072
		local pillBoxes = { -- 2073
			Rect(pill0X, presetY, pillW, presetH), -- 2073
			Rect(pill1X, presetY, pillW, presetH) -- 2073
		} -- 2073
		if frame.prevTab or frame.nextTab then -- 2075
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 2076
			self:emitSound("toggle") -- 2077
		end -- 2077
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 2079
		if hitPreset >= 0 then -- 2080
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 2081
			if self.gatePreviewPreset ~= nextPreset then -- 2082
				self.gatePreviewPreset = nextPreset -- 2083
				self:emitSound("toggle") -- 2084
			end -- 2084
			presetClicked = true -- 2086
		end -- 2086
		texts:put( -- 2089
			"xs", -- 2089
			"起手血量", -- 2089
			infoX, -- 2089
			presetY + presetH * 0.5, -- 2089
			toColor(PALETTE.textMid), -- 2089
			0, -- 2089
			0.5, -- 2089
			"Left", -- 2089
			0.8, -- 2089
			0.9, -- 2089
			0.08 -- 2089
		) -- 2089
		local function drawPresetPill(box, label, selected, col) -- 2091
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 2092
			uiInkDraw:drawRect( -- 2093
				box, -- 2094
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 2095
				selected and 1.3 or 0.8, -- 2096
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 2097
			) -- 2097
			texts:put( -- 2099
				"xs", -- 2100
				label, -- 2101
				box.x + box.width * 0.5, -- 2102
				box.y + box.height * 0.5, -- 2103
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 2104
				0.5, -- 2105
				0.5, -- 2106
				"Center", -- 2107
				0.6, -- 2108
				selected and 1 or 0.8, -- 2109
				0.08 -- 2110
			) -- 2110
		end -- 2091
		drawPresetPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan) -- 2113
		drawPresetPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber) -- 2114
		if frame.mode ~= "touch" and pill1X + pillW + 64 <= infoX + infoW then -- 2115
			local toggleHint = frame.mode == "gamepad" and "LB/RB" or "Q/E 切换" -- 2116
			texts:put( -- 2117
				"xs", -- 2117
				toggleHint, -- 2117
				pill1X + pillW + 10, -- 2117
				presetY + presetH * 0.5, -- 2117
				toColor(PALETTE.textDim), -- 2117
				0, -- 2117
				0.5, -- 2117
				"Left", -- 2117
				0.6, -- 2117
				0.72, -- 2117
				0.06 -- 2117
			) -- 2117
		end -- 2117
	end -- 2117
	local goX = infoX -- 2121
	local goW = museumLocked and math.min(290, infoW) or 206 -- 2122
	local goBox = Rect(goX, goY, goW, goH) -- 2123
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 2124
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2125
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 2126
	if museumLocked then -- 2127
		uiInkDraw:drawRect( -- 2128
			goBox, -- 2128
			Color(20, 24, 34, 195), -- 2128
			1, -- 2128
			toColor(bothCleared and PALETTE.amber or PALETTE.silkDim, bothCleared and 185 or 115) -- 2128
		) -- 2128
		drawDiamond( -- 2129
			uiInkDraw, -- 2129
			goX + 18, -- 2129
			goY + goH * 0.5, -- 2129
			5.5, -- 2129
			Color(0, 0, 0, 0), -- 2129
			1.1, -- 2129
			toColor(bothCleared and PALETTE.amber or PALETTE.silkDim, 195) -- 2129
		) -- 2129
		texts:put( -- 2130
			"sm", -- 2131
			bothCleared and "请至正式序章旧井开启" or "需双结局通关后开启", -- 2132
			goX + 34, -- 2133
			goY + goH * 0.5, -- 2134
			toColor(bothCleared and PALETTE.amberCore or PALETTE.textDim), -- 2135
			0, -- 2136
			0.5, -- 2137
			"Left", -- 2138
			1.6, -- 2139
			0.92, -- 2140
			0.08 -- 2141
		) -- 2141
	else -- 2141
		drawSilkRibbon( -- 2144
			uiDraw, -- 2144
			uiArt, -- 2144
			"chap_go_rib", -- 2144
			goX + 100, -- 2144
			goY + goH * 0.5, -- 2144
			238, -- 2144
			38, -- 2144
			goHover and PALETTE.rouge or PALETTE.rougeSoft, -- 2144
			(goHover and 0.68 or 0.46) * breathe, -- 2144
			0 -- 2144
		) -- 2144
		drawHairline( -- 2145
			uiInkDraw, -- 2145
			uiArt, -- 2145
			"chap_go_line", -- 2145
			goX + 90, -- 2145
			goY + 3, -- 2145
			184, -- 2145
			PALETTE.silkLine, -- 2145
			goHover and 0.68 or 0.4, -- 2145
			false, -- 2145
			2 -- 2145
		) -- 2145
		drawBlossomDot( -- 2146
			uiInkDraw, -- 2146
			uiArt, -- 2146
			"chap_go_dot", -- 2146
			goX + 14, -- 2146
			goY + goH * 0.5, -- 2146
			14, -- 2146
			PALETTE.rouge, -- 2146
			0.96, -- 2146
			4 -- 2146
		) -- 2146
		texts:put( -- 2147
			"md", -- 2147
			activeEntry.isMuseum and "重温西厅" or "入此卷章", -- 2147
			goX + 34, -- 2147
			goY + goH * 0.5, -- 2147
			toColor(PALETTE.textBright), -- 2147
			0, -- 2147
			0.5, -- 2147
			"Left", -- 2147
			3.4, -- 2147
			1, -- 2147
			0.1 -- 2147
		) -- 2147
		texts:put( -- 2148
			"xs", -- 2148
			chapConfirmTag, -- 2148
			goX + 152, -- 2148
			goY + goH * 0.5, -- 2148
			toColor(PALETTE.textDim), -- 2148
			0, -- 2148
			0.5, -- 2148
			"Left", -- 2148
			1, -- 2148
			0.82, -- 2148
			0.08 -- 2148
		) -- 2148
		local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 2149
		if goX + goW + 170 <= infoX + infoW then -- 2152
			texts:put( -- 2153
				"xs", -- 2153
				previewHint, -- 2153
				goX + goW + 18, -- 2153
				goY + goH * 0.5, -- 2153
				toColor(PALETTE.textDim), -- 2153
				0, -- 2153
				0.5, -- 2153
				"Left", -- 2153
				0.6, -- 2153
				0.78, -- 2153
				0.08 -- 2153
			) -- 2153
		end -- 2153
	end -- 2153
	local veilCenterY = layout.veilY + layout.veilH * 0.5 -- 2158
	drawSilkVeil( -- 2159
		uiDraw, -- 2159
		uiArt, -- 2159
		"chap_track_veil", -- 2159
		w * 0.5, -- 2159
		veilCenterY, -- 2159
		w - marginX * 1.1, -- 2159
		layout.veilH, -- 2159
		PALETTE.inkWash, -- 2159
		0.78, -- 2159
		-2 -- 2159
	) -- 2159
	drawHairline( -- 2160
		uiInkDraw, -- 2160
		uiArt, -- 2160
		"chap_map_top", -- 2160
		w * 0.5, -- 2160
		layout.veilY + layout.veilH - 1, -- 2160
		w - marginX * 1.4, -- 2160
		PALETTE.silkDim, -- 2160
		0.28, -- 2160
		false, -- 2160
		1 -- 2160
	) -- 2160
	drawHairline( -- 2161
		uiInkDraw, -- 2161
		uiArt, -- 2161
		"chap_map_bot", -- 2161
		w * 0.5, -- 2161
		layout.veilY + 1, -- 2161
		w - marginX * 1.4, -- 2161
		PALETTE.silkDim, -- 2161
		0.28, -- 2161
		false, -- 2161
		1 -- 2161
	) -- 2161
	local row0Y = layout.rowY[1] -- 2163
	local row1Y = layout.rowY[2] -- 2164
	local row2Y = layout.rowY[3] -- 2165
	local spineX = layout.spineX -- 2166
	local trackX0 = layout.trackX0 -- 2167
	local trackX1 = layout.trackX1 -- 2168
	local conduitY = layout.conduitY -- 2169
	local soldierHighlight = activeEntry.track == "soldier" or isGateHub and self.gatePreviewPreset == "full" -- 2171
	local childHighlight = activeEntry.track == "child" or isGateHub and self.gatePreviewPreset == "injured" -- 2172
	local commonAlpha = activeEntry.track == "common" and 195 or 135 -- 2173
	local soldierAlpha = soldierHighlight and 225 or 125 -- 2174
	local childAlpha = childHighlight and 225 or 125 -- 2175
	local forkAlpha = isGateHub and 225 or 165 -- 2176
	local function drawTrackHeader(y, title, sub, col, bright) -- 2179
		uiInkDraw:drawRect( -- 2180
			Rect(layout.headerX, y - 16, 3, 32), -- 2181
			toColor(col, bright and 235 or 135) -- 2182
		) -- 2182
		texts:put( -- 2184
			"sm", -- 2184
			title, -- 2184
			layout.headerX + 12, -- 2184
			y + 7, -- 2184
			toColor(bright and PALETTE.textBright or col), -- 2184
			0, -- 2184
			0.5, -- 2184
			"Left", -- 2184
			1.4, -- 2184
			bright and 0.98 or 0.84, -- 2184
			0.08 -- 2184
		) -- 2184
		texts:put( -- 2185
			"xs", -- 2185
			sub, -- 2185
			layout.headerX + 12, -- 2185
			y - 12, -- 2185
			toColor(bright and col or PALETTE.textDim), -- 2185
			0, -- 2185
			0.5, -- 2185
			"Left", -- 2185
			0.4, -- 2185
			bright and 0.94 or 0.78, -- 2185
			0.08 -- 2185
		) -- 2185
	end -- 2179
	drawTrackHeader( -- 2187
		row0Y, -- 2187
		"共通篇", -- 2187
		"2D 像素 · 血量继承", -- 2187
		PALETTE.silkLine, -- 2187
		activeEntry.track == "common" -- 2187
	) -- 2187
	drawTrackHeader( -- 2188
		row1Y, -- 2188
		"双人同行线", -- 2188
		"满血 ≥80% · 2D 像素", -- 2188
		PALETTE.cyan, -- 2188
		soldierHighlight -- 2188
	) -- 2188
	drawTrackHeader( -- 2189
		row2Y, -- 2189
		"小满独行线", -- 2189
		"受伤 <80% · 真 3D", -- 2189
		PALETTE.amber, -- 2189
		childHighlight -- 2189
	) -- 2189
	uiInkDraw:drawSegment( -- 2192
		Vec2(trackX0, row0Y), -- 2192
		Vec2(trackX1, row0Y), -- 2192
		1.15, -- 2192
		toColor(PALETTE.silkLine, commonAlpha) -- 2192
	) -- 2192
	local forkCol = toColor(PALETTE.rouge, forkAlpha) -- 2195
	uiInkDraw:drawSegment( -- 2196
		Vec2(trackX1, row0Y - 12), -- 2196
		Vec2(trackX1, conduitY), -- 2196
		1.15, -- 2196
		forkCol -- 2196
	) -- 2196
	drawChevron( -- 2197
		uiInkDraw, -- 2197
		trackX1, -- 2197
		(row0Y - 12 + conduitY) * 0.5, -- 2197
		7, -- 2197
		0, -- 2197
		-1, -- 2197
		1, -- 2197
		forkCol -- 2197
	) -- 2197
	local midConduitX = (spineX + trackX1) * 0.5 -- 2198
	local conduitGapHalf = 88 -- 2199
	if midConduitX - conduitGapHalf > spineX + 12 then -- 2200
		uiInkDraw:drawSegment( -- 2201
			Vec2(trackX1, conduitY), -- 2201
			Vec2(midConduitX + conduitGapHalf, conduitY), -- 2201
			1.1, -- 2201
			forkCol -- 2201
		) -- 2201
		uiInkDraw:drawSegment( -- 2202
			Vec2(midConduitX - conduitGapHalf, conduitY), -- 2202
			Vec2(spineX, conduitY), -- 2202
			1.1, -- 2202
			forkCol -- 2202
		) -- 2202
		drawChevron( -- 2203
			uiInkDraw, -- 2203
			(trackX1 + midConduitX + conduitGapHalf) * 0.5, -- 2203
			conduitY, -- 2203
			7, -- 2203
			-1, -- 2203
			0, -- 2203
			1, -- 2203
			forkCol -- 2203
		) -- 2203
		drawChevron( -- 2204
			uiInkDraw, -- 2204
			(spineX + midConduitX - conduitGapHalf) * 0.5, -- 2204
			conduitY, -- 2204
			7, -- 2204
			-1, -- 2204
			0, -- 2204
			1, -- 2204
			forkCol -- 2204
		) -- 2204
	else -- 2204
		uiInkDraw:drawSegment( -- 2206
			Vec2(trackX1, conduitY), -- 2206
			Vec2(spineX, conduitY), -- 2206
			1.1, -- 2206
			forkCol -- 2206
		) -- 2206
	end -- 2206
	texts:put( -- 2208
		"xs", -- 2208
		"城门 80% 血量分线", -- 2208
		midConduitX, -- 2208
		conduitY, -- 2208
		toColor(isGateHub and PALETTE.crimsonCore or PALETTE.rouge), -- 2208
		0.5, -- 2208
		0.5, -- 2208
		"Center", -- 2208
		1, -- 2208
		isGateHub and 0.98 or 0.86, -- 2208
		0.08 -- 2208
	) -- 2208
	drawDiamond( -- 2209
		uiInkDraw, -- 2209
		spineX, -- 2209
		conduitY, -- 2209
		4.2, -- 2209
		toColor(PALETTE.rouge, forkAlpha) -- 2209
	) -- 2209
	local soldierLineCol = toColor(PALETTE.cyan, soldierAlpha) -- 2212
	uiInkDraw:drawSegment( -- 2213
		Vec2(spineX, conduitY - 4), -- 2213
		Vec2(spineX, row1Y), -- 2213
		1.15, -- 2213
		soldierLineCol -- 2213
	) -- 2213
	uiInkDraw:drawSegment( -- 2214
		Vec2(spineX, row1Y), -- 2214
		Vec2(trackX1, row1Y), -- 2214
		1.15, -- 2214
		soldierLineCol -- 2214
	) -- 2214
	drawChevron( -- 2215
		uiInkDraw, -- 2215
		spineX + 18, -- 2215
		row1Y, -- 2215
		7, -- 2215
		1, -- 2215
		0, -- 2215
		1, -- 2215
		soldierLineCol -- 2215
	) -- 2215
	local childLineCol = toColor(PALETTE.amber, childAlpha) -- 2218
	uiInkDraw:drawSegment( -- 2219
		Vec2(spineX, row1Y - 2), -- 2219
		Vec2(spineX, row2Y), -- 2219
		1.15, -- 2219
		childLineCol -- 2219
	) -- 2219
	uiInkDraw:drawSegment( -- 2220
		Vec2(spineX, row2Y), -- 2220
		Vec2(trackX1, row2Y), -- 2220
		1.15, -- 2220
		childLineCol -- 2220
	) -- 2220
	drawChevron( -- 2221
		uiInkDraw, -- 2221
		spineX + 18, -- 2221
		row2Y, -- 2221
		7, -- 2221
		1, -- 2221
		0, -- 2221
		1, -- 2221
		childLineCol -- 2221
	) -- 2221
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 195 or (bothCleared and 165 or 105)) -- 2224
	drawDashedSegment( -- 2228
		uiInkDraw, -- 2228
		trackX1 + 12, -- 2228
		row1Y, -- 2228
		layout.joinX, -- 2228
		row1Y, -- 2228
		0.95, -- 2228
		museumLineCol, -- 2228
		5, -- 2228
		4 -- 2228
	) -- 2228
	drawDashedSegment( -- 2229
		uiInkDraw, -- 2229
		trackX1 + 12, -- 2229
		row2Y, -- 2229
		layout.joinX, -- 2229
		row2Y, -- 2229
		0.95, -- 2229
		museumLineCol, -- 2229
		5, -- 2229
		4 -- 2229
	) -- 2229
	drawDashedSegment( -- 2230
		uiInkDraw, -- 2230
		layout.joinX, -- 2230
		row1Y, -- 2230
		layout.joinX, -- 2230
		row2Y, -- 2230
		0.95, -- 2230
		museumLineCol, -- 2230
		5, -- 2230
		4 -- 2230
	) -- 2230
	drawDashedSegment( -- 2231
		uiInkDraw, -- 2231
		layout.joinX, -- 2231
		layout.museumY, -- 2231
		layout.museumX - 13, -- 2231
		layout.museumY, -- 2231
		0.95, -- 2231
		museumLineCol, -- 2231
		5, -- 2231
		4 -- 2231
	) -- 2231
	drawChevron( -- 2232
		uiInkDraw, -- 2232
		layout.museumX - 18, -- 2232
		layout.museumY, -- 2232
		6.5, -- 2232
		1, -- 2232
		0, -- 2232
		0.95, -- 2232
		museumLineCol -- 2232
	) -- 2232
	local i = 0 -- 2235
	do -- 2235
		i = 0 -- 2236
		while i < #CHAPTERS do -- 2236
			local st = layout.stations[i + 1] -- 2237
			local sx = st.x -- 2238
			local sy = st.y -- 2239
			local entry = CHAPTERS[i + 1] -- 2240
			local rt = themeOf(entry.room.key) -- 2241
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 2242
			local active = self.chapterSelected == i -- 2243
			local cleared = self:isEntryCleared(entry) -- 2244
			local isSess = self:isSessionChapter(entry) -- 2245
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 2246
			if isSess and not active then -- 2256
				uiArt:tryPlace( -- 2257
					"ink_enso_fine", -- 2257
					"chap_st_sess_" .. tostring(i), -- 2257
					sx, -- 2257
					sy, -- 2257
					24, -- 2257
					24, -- 2257
					{ -- 2257
						color = toColor(PALETTE.cyanCore), -- 2258
						opacity = 0.52 + 0.2 * math.sin(self.time * 3), -- 2258
						layer = 2 -- 2258
					} -- 2258
				) -- 2258
			end -- 2258
			if active then -- 2262
				fillRadialGlow( -- 2263
					uiGlow, -- 2263
					sx, -- 2263
					sy, -- 2263
					25, -- 2263
					25, -- 2263
					toColor(PALETTE.rouge, 38 * breathe), -- 2263
					Color(182, 58, 56, 0), -- 2263
					12 -- 2263
				) -- 2263
				uiArt:tryPlace( -- 2264
					"ink_enso_fine", -- 2264
					"chap_st_ring_" .. tostring(i), -- 2264
					sx, -- 2264
					sy, -- 2264
					31, -- 2264
					31, -- 2264
					{ -- 2264
						color = toColor(PALETTE.silkLine), -- 2265
						opacity = 0.82, -- 2265
						angle = self.time * 18, -- 2265
						layer = 3 -- 2265
					} -- 2265
				) -- 2265
				if entry.isHub or entry.isMuseum then -- 2267
					drawDiamond( -- 2268
						uiInkDraw, -- 2268
						sx, -- 2268
						sy, -- 2268
						8.5, -- 2268
						toColor(PALETTE.rouge, 245), -- 2268
						1.3, -- 2268
						toColor(PALETTE.textBright, 220) -- 2268
					) -- 2268
				else -- 2268
					drawBlossomDot( -- 2270
						uiInkDraw, -- 2270
						uiArt, -- 2270
						"chap_st_dot_" .. tostring(i), -- 2270
						sx, -- 2270
						sy, -- 2270
						16, -- 2270
						PALETTE.rouge, -- 2270
						0.98, -- 2270
						4 -- 2270
					) -- 2270
				end -- 2270
			elseif entry.isHub then -- 2272
				fillRadialGlow( -- 2273
					uiGlow, -- 2273
					sx, -- 2273
					sy, -- 2273
					18, -- 2273
					18, -- 2273
					toColor(PALETTE.rouge, 24 * breathe), -- 2273
					Color(182, 58, 56, 0), -- 2273
					10 -- 2273
				) -- 2273
				drawDiamond( -- 2274
					uiInkDraw, -- 2274
					sx, -- 2274
					sy, -- 2274
					8.2, -- 2274
					Color(26, 14, 18, 240), -- 2274
					1.4, -- 2274
					toColor(PALETTE.rouge, 235) -- 2274
				) -- 2274
				drawDiamond( -- 2275
					uiInkDraw, -- 2275
					sx, -- 2275
					sy, -- 2275
					3.6, -- 2275
					toColor(PALETTE.crimsonCore, 235) -- 2275
				) -- 2275
			elseif entry.isMuseum then -- 2276
				local lockedNode = not self.archiveMuseumSeen -- 2277
				drawDiamond( -- 2278
					uiInkDraw, -- 2279
					sx, -- 2280
					sy, -- 2281
					8, -- 2282
					lockedNode and Color(14, 18, 26, 225) or toColor(PALETTE.emerald, 195), -- 2283
					1.3, -- 2284
					toColor(baseCol, lockedNode and (bothCleared and 225 or 135) or 235) -- 2285
				) -- 2285
				if not lockedNode or bothCleared then -- 2287
					drawDiamond( -- 2288
						uiInkDraw, -- 2288
						sx, -- 2288
						sy, -- 2288
						3.2, -- 2288
						toColor(lockedNode and PALETTE.amberCore or PALETTE.textBright, 225) -- 2288
					) -- 2288
				end -- 2288
			elseif entry.isEnding then -- 2290
				if cleared then -- 2291
					fillRadialGlow( -- 2292
						uiGlow, -- 2292
						sx, -- 2292
						sy, -- 2292
						18, -- 2292
						18, -- 2292
						toColor(baseCol, 28 * breathe), -- 2292
						Color(baseCol.r, baseCol.g, baseCol.b, 0), -- 2292
						10 -- 2292
					) -- 2292
				end -- 2292
				uiArt:tryPlace( -- 2294
					"ink_enso_fine", -- 2294
					"chap_st_ring_" .. tostring(i), -- 2294
					sx, -- 2294
					sy, -- 2294
					21, -- 2294
					21, -- 2294
					{ -- 2294
						color = toColor(baseCol), -- 2295
						opacity = cleared and 0.94 or 0.72, -- 2295
						layer = 3 -- 2295
					} -- 2295
				) -- 2295
				drawDiamond( -- 2297
					uiInkDraw, -- 2298
					sx, -- 2299
					sy, -- 2300
					5.4, -- 2301
					cleared and toColor(baseCol, 240) or Color(16, 20, 30, 230), -- 2302
					1.1, -- 2303
					toColor(baseCol, 225) -- 2304
				) -- 2304
			else -- 2304
				uiArt:tryPlace( -- 2307
					"ink_enso_fine", -- 2307
					"chap_st_ring_" .. tostring(i), -- 2307
					sx, -- 2307
					sy, -- 2307
					17, -- 2307
					17, -- 2307
					{ -- 2307
						color = toColor(baseCol), -- 2308
						opacity = 0.82, -- 2308
						layer = 3 -- 2308
					} -- 2308
				) -- 2308
				drawBlossomDot( -- 2310
					uiInkDraw, -- 2310
					uiArt, -- 2310
					"chap_st_dot_" .. tostring(i), -- 2310
					sx, -- 2310
					sy, -- 2310
					7.5, -- 2310
					baseCol, -- 2310
					0.88, -- 2310
					4 -- 2310
				) -- 2310
			end -- 2310
			local labelY = entry.track == "common" and sy + 24 or sy - 23 -- 2314
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 2315
			texts:put( -- 2320
				"xs", -- 2320
				entryShortName, -- 2320
				sx, -- 2320
				labelY, -- 2320
				toColor(labelCol), -- 2320
				0.5, -- 2320
				0.5, -- 2320
				"Center", -- 2320
				0.8, -- 2320
				active and 1 or 0.88, -- 2320
				0.08 -- 2320
			) -- 2320
			if entry.isMuseum then -- 2321
				local subTag = self.archiveMuseumSeen and "可重温" or (bothCleared and "旧井可启" or "双通关启") -- 2322
				texts:put( -- 2323
					"xs", -- 2323
					subTag, -- 2323
					sx, -- 2323
					sy + 22, -- 2323
					toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.textDim)), -- 2323
					0.5, -- 2323
					0.5, -- 2323
					"Center", -- 2323
					0.4, -- 2323
					0.82, -- 2323
					0.06 -- 2323
				) -- 2323
			end -- 2323
			i = i + 1 -- 2236
		end -- 2236
	end -- 2236
	local backX = marginX -- 2327
	local backY = 34 + frame.safe.bottom * 0.45 -- 2328
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 2329
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 2330
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 2331
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 2332
	drawSilkKeycap( -- 2333
		uiInkDraw, -- 2333
		texts, -- 2333
		backX, -- 2333
		backY + 4, -- 2333
		48, -- 2333
		24, -- 2333
		chapBackTag, -- 2333
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 2333
		0.92, -- 2333
		backHover -- 2333
	) -- 2333
	texts:put( -- 2334
		"sm", -- 2334
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 2334
		backX + 60, -- 2334
		backY + 16, -- 2334
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 2334
		0, -- 2334
		0.5, -- 2334
		"Left", -- 2334
		1.8, -- 2334
		0.9, -- 2334
		0.08 -- 2334
	) -- 2334
	texts:put( -- 2335
		"xs", -- 2335
		chapFooter, -- 2335
		w - marginX, -- 2335
		backY + 16, -- 2335
		toColor(PALETTE.textDim), -- 2335
		1, -- 2335
		0.5, -- 2335
		"Right", -- 2335
		1, -- 2335
		0.76, -- 2335
		0.08 -- 2335
	) -- 2335
	if frame.click and backHover then -- 2337
		self:emitSound("back") -- 2338
		return back -- 2339
	end -- 2339
	local ____temp_12 -- 2342
	if frame.mode == "touch" then -- 2342
		____temp_12 = hitStation >= 0 and hitStation == prevSelected -- 2343
	else -- 2343
		____temp_12 = hitStation >= 0 -- 2344
	end -- 2344
	local stationConfirmed = ____temp_12 -- 2342
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 2345
		if museumLocked then -- 2346
			self.museumLockFlash = 1.8 -- 2347
			self:emitSound("back") -- 2348
			return {type = "none"} -- 2349
		end -- 2349
		self:emitSound("start") -- 2351
		return {type = "jump", roomIndex = activeEntry.roomIndex, route = activeEntry.route, gatePreset = isGateHub and self.gatePreviewPreset or nil} -- 2352
	end -- 2352
	return {type = "none"} -- 2359
end -- 1825
function MenuRenderer.prototype.drawControls(self, frame, uiDraw, uiInkDraw, uiArt, _uiGlow, texts, w, h, backLabel) -- 2363
	if backLabel == nil then -- 2372
		backLabel = "返回标题" -- 2372
	end -- 2372
	local target = getActiveTarget() -- 2374
	local tabs = target.controlsGuideTabs -- 2375
	local hasMultipleTabs = #tabs > 1 -- 2376
	if not self.controlsTabManual or __TS__ArrayFindIndex( -- 2377
		tabs, -- 2377
		function(____, t) return t.mode == self.controlsTab end -- 2377
	) < 0 then -- 2377
		self.controlsTab = __TS__ArrayFindIndex( -- 2378
			tabs, -- 2378
			function(____, t) return t.mode == frame.mode end -- 2378
		) >= 0 and frame.mode or tabs[1].mode -- 2378
	end -- 2378
	local marginX = math.max( -- 2380
		96, -- 2380
		56 + math.max(frame.safe.left, frame.safe.right) -- 2380
	) -- 2380
	local tabW = 92 -- 2381
	local tabH = 28 -- 2382
	local tabGap = 10 -- 2383
	local tabBoxes = {} -- 2384
	local hitTab = -1 -- 2385
	if hasMultipleTabs then -- 2386
		local tabStartX = w - marginX - (tabW * #tabs + tabGap * (#tabs - 1)) -- 2387
		local tabY = h - 82 - frame.safe.top * 0.35 -- 2388
		local k = 0 -- 2389
		do -- 2389
			k = 0 -- 2390
			while k < #tabs do -- 2390
				tabBoxes[#tabBoxes + 1] = Rect(tabStartX + (tabW + tabGap) * k, tabY, tabW, tabH) -- 2391
				k = k + 1 -- 2390
			end -- 2390
		end -- 2390
		hitTab = hitIndex(tabBoxes, frame.pointer, frame.inside) -- 2393
		if frame.click and hitTab >= 0 then -- 2394
			if self.controlsTab ~= tabs[hitTab + 1].mode then -- 2395
				self:emitSound("toggle") -- 2396
			end -- 2396
			self.controlsTab = tabs[hitTab + 1].mode -- 2398
			self.controlsTabManual = true -- 2399
		elseif frame.keys.left or frame.prevTab then -- 2400
			local cur = __TS__ArrayFindIndex( -- 2401
				tabs, -- 2401
				function(____, t) return t.mode == self.controlsTab end -- 2401
			) -- 2401
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + #tabs - 1) % #tabs + 1].mode -- 2402
			self.controlsTabManual = true -- 2403
			self:emitSound("toggle") -- 2404
		elseif frame.keys.right or frame.nextTab then -- 2405
			local cur = __TS__ArrayFindIndex( -- 2406
				tabs, -- 2406
				function(____, t) return t.mode == self.controlsTab end -- 2406
			) -- 2406
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + 1) % #tabs + 1].mode -- 2407
			self.controlsTabManual = true -- 2408
			self:emitSound("toggle") -- 2409
		end -- 2409
	end -- 2409
	local backX = marginX -- 2413
	local backY = 40 + frame.safe.bottom * 0.45 -- 2414
	local backBox = Rect(backX - 6, backY - 6, 250, 46) -- 2415
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 2416
	if frame.back or frame.rightClick or frame.keys.confirm and not (frame.click and hitTab >= 0) or frame.click and backHover then -- 2417
		self:emitSound("back") -- 2418
		return {type = "backTitle"} -- 2419
	end -- 2419
	uiDraw:drawRect( -- 2421
		Rect(0, 0, w, h), -- 2421
		Color(10, 12, 19, 204) -- 2421
	) -- 2421
	local guide = target:controlsGuideRows(self.controlsTab) -- 2423
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 2424
	texts:put( -- 2425
		"banner", -- 2425
		"执器要诀", -- 2425
		marginX, -- 2425
		topHeadY, -- 2425
		toColor(PALETTE.textBright), -- 2425
		0, -- 2425
		0.5, -- 2425
		"Left", -- 2425
		4.5, -- 2425
		0.96, -- 2425
		0.1 -- 2425
	) -- 2425
	texts:put( -- 2426
		"xs", -- 2426
		guide.subtitle, -- 2426
		marginX + 196, -- 2426
		topHeadY - 4, -- 2426
		toColor(PALETTE.textDim), -- 2426
		0, -- 2426
		0.5, -- 2426
		"Left", -- 2426
		1.8, -- 2426
		0.85, -- 2426
		0.08 -- 2426
	) -- 2426
	drawHairline( -- 2427
		uiInkDraw, -- 2427
		uiArt, -- 2427
		"ctrl_top_line", -- 2427
		w * 0.5, -- 2427
		topHeadY - 34, -- 2427
		w - marginX * 2, -- 2427
		PALETTE.silkDim, -- 2427
		0.6, -- 2427
		true, -- 2427
		2 -- 2427
	) -- 2427
	if hasMultipleTabs then -- 2429
		local ti = 0 -- 2430
		do -- 2430
			ti = 0 -- 2431
			while ti < #tabBoxes do -- 2431
				local tb = tabBoxes[ti + 1] -- 2432
				local activeTab = self.controlsTab == tabs[ti + 1].mode -- 2433
				local hoverTab = hitTab == ti -- 2434
				uiInkDraw:drawRect( -- 2435
					tb, -- 2436
					activeTab and toColor(PALETTE.rougeSoft, 150) or Color(14, 17, 25, hoverTab and 185 or 130), -- 2437
					0.9, -- 2438
					toColor(activeTab and PALETTE.rouge or (hoverTab and PALETTE.textBright or PALETTE.silkDim), activeTab and 225 or 155) -- 2439
				) -- 2439
				texts:put( -- 2441
					"xs", -- 2442
					tabs[ti + 1].label, -- 2443
					tb.x + tb.width * 0.5, -- 2444
					tb.y + tb.height * 0.5, -- 2445
					toColor(activeTab and PALETTE.textBright or PALETTE.textMid), -- 2446
					0.5, -- 2447
					0.5, -- 2448
					"Center", -- 2449
					0.8, -- 2450
					activeTab and 0.98 or 0.82, -- 2451
					0.08 -- 2452
				) -- 2452
				ti = ti + 1 -- 2431
			end -- 2431
		end -- 2431
	end -- 2431
	local extraH = math.max(0, h - 720) -- 2457
	local areaY = 114 + frame.safe.bottom * 0.4 -- 2458
	local areaH = h - 244 - frame.safe.top * 0.35 - frame.safe.bottom * 0.4 -- 2459
	drawFiligreeCorners( -- 2460
		uiInkDraw, -- 2460
		uiArt, -- 2460
		"ctrl_outer", -- 2460
		marginX, -- 2460
		areaY, -- 2460
		w - marginX * 2, -- 2460
		areaH, -- 2460
		PALETTE.silkDim, -- 2460
		0.52, -- 2460
		34, -- 2460
		false, -- 2460
		2 -- 2460
	) -- 2460
	local midX = w * 0.5 -- 2462
	uiArt:tryPlace( -- 2463
		"ink_vstream", -- 2463
		"ctrl_mid_stream", -- 2463
		midX, -- 2463
		areaY + areaH * 0.5, -- 2463
		32, -- 2463
		areaH - 18, -- 2463
		{ -- 2463
			color = toColor(PALETTE.silkDim), -- 2464
			opacity = 0.52, -- 2464
			layer = 1 -- 2464
		} -- 2464
	) -- 2464
	drawBlossomDot( -- 2466
		uiInkDraw, -- 2466
		uiArt, -- 2466
		"ctrl_mid_dot", -- 2466
		midX, -- 2466
		areaY + areaH * 0.5, -- 2466
		11, -- 2466
		PALETTE.silkLine, -- 2466
		0.62, -- 2466
		3 -- 2466
	) -- 2466
	local leftColX = marginX + 34 -- 2468
	local colW = midX - leftColX - 42 -- 2469
	local headY = areaY + areaH - 34 -- 2470
	local rowStep = 52 + extraH * 0.08 -- 2471
	drawBlossomDot( -- 2473
		uiInkDraw, -- 2473
		uiArt, -- 2473
		"ctrl_l_dot", -- 2473
		leftColX + 8, -- 2473
		headY, -- 2473
		12, -- 2473
		PALETTE.cyan, -- 2473
		0.88, -- 2473
		3 -- 2473
	) -- 2473
	texts:put( -- 2474
		"md", -- 2474
		"周戍 · 护送与交锋", -- 2474
		leftColX + 26, -- 2474
		headY, -- 2474
		toColor(PALETTE.cyanCore), -- 2474
		0, -- 2474
		0.5, -- 2474
		"Left", -- 2474
		2.4, -- 2474
		0.98, -- 2474
		0.08 -- 2474
	) -- 2474
	drawHairline( -- 2475
		uiInkDraw, -- 2475
		uiArt, -- 2475
		"ctrl_l_line", -- 2475
		leftColX + colW * 0.5, -- 2475
		headY - 24, -- 2475
		colW, -- 2475
		PALETTE.cyanDim, -- 2475
		0.58, -- 2475
		false, -- 2475
		2 -- 2475
	) -- 2475
	local i = 0 -- 2477
	local keycapW = 160 -- 2478
	do -- 2478
		i = 0 -- 2479
		while i < #guide.soldierRows do -- 2479
			local ry = headY - 66 - i * rowStep -- 2480
			drawSilkKeycap( -- 2481
				uiInkDraw, -- 2481
				texts, -- 2481
				leftColX + 2, -- 2481
				ry - 13, -- 2481
				keycapW, -- 2481
				26, -- 2481
				guide.soldierRows[i + 1][1], -- 2481
				PALETTE.cyan, -- 2481
				0.92, -- 2481
				false -- 2481
			) -- 2481
			texts:put( -- 2482
				"sm", -- 2482
				guide.soldierRows[i + 1][2], -- 2482
				leftColX + keycapW + 16, -- 2482
				ry, -- 2482
				toColor(PALETTE.textBright), -- 2482
				0, -- 2482
				0.5, -- 2482
				"Left", -- 2482
				0.8, -- 2482
				0.92, -- 2482
				0.08 -- 2482
			) -- 2482
			i = i + 1 -- 2479
		end -- 2479
	end -- 2479
	local rightColX = midX + 44 -- 2485
	drawBlossomDot( -- 2486
		uiInkDraw, -- 2486
		uiArt, -- 2486
		"ctrl_r_dot", -- 2486
		rightColX + 8, -- 2486
		headY, -- 2486
		12, -- 2486
		PALETTE.amber, -- 2486
		0.88, -- 2486
		3 -- 2486
	) -- 2486
	texts:put( -- 2487
		"md", -- 2487
		"小满 · 潜行与寻路", -- 2487
		rightColX + 26, -- 2487
		headY, -- 2487
		toColor(PALETTE.amberCore), -- 2487
		0, -- 2487
		0.5, -- 2487
		"Left", -- 2487
		2.4, -- 2487
		0.98, -- 2487
		0.08 -- 2487
	) -- 2487
	drawHairline( -- 2488
		uiInkDraw, -- 2488
		uiArt, -- 2488
		"ctrl_r_line", -- 2488
		rightColX + colW * 0.5, -- 2488
		headY - 24, -- 2488
		colW, -- 2488
		PALETTE.amberDim, -- 2488
		0.58, -- 2488
		false, -- 2488
		2 -- 2488
	) -- 2488
	do -- 2488
		i = 0 -- 2490
		while i < #guide.childRows do -- 2490
			local ry = headY - 66 - i * rowStep -- 2491
			drawSilkKeycap( -- 2492
				uiInkDraw, -- 2492
				texts, -- 2492
				rightColX + 2, -- 2492
				ry - 13, -- 2492
				keycapW, -- 2492
				26, -- 2492
				guide.childRows[i + 1][1], -- 2492
				PALETTE.amber, -- 2492
				0.92, -- 2492
				false -- 2492
			) -- 2492
			texts:put( -- 2493
				"sm", -- 2493
				guide.childRows[i + 1][2], -- 2493
				rightColX + keycapW + 16, -- 2493
				ry, -- 2493
				toColor(PALETTE.textBright), -- 2493
				0, -- 2493
				0.5, -- 2493
				"Left", -- 2493
				0.8, -- 2493
				0.92, -- 2493
				0.08 -- 2493
			) -- 2493
			i = i + 1 -- 2490
		end -- 2490
	end -- 2490
	local ctrlBackKey = frame.mode == "gamepad" and (target:keyTagFor("back", "gamepad", frame.layout) .. " / ") .. target:keyTagFor("confirm", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC / ENTER") -- 2496
	local ctrlRightHint = target:controlsFooterRightHint(frame.mode) -- 2499
	local keyW = frame.mode == "touch" and 76 or 110 -- 2500
	drawSilkKeycap( -- 2501
		uiInkDraw, -- 2501
		texts, -- 2501
		backX, -- 2501
		backY + 5, -- 2501
		keyW, -- 2501
		24, -- 2501
		ctrlBackKey, -- 2501
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 2501
		0.92, -- 2501
		backHover -- 2501
	) -- 2501
	texts:put( -- 2502
		"sm", -- 2502
		backLabel, -- 2502
		backX + keyW + 12, -- 2502
		backY + 17, -- 2502
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 2502
		0, -- 2502
		0.5, -- 2502
		"Left", -- 2502
		1.8, -- 2502
		0.92, -- 2502
		0.08 -- 2502
	) -- 2502
	texts:put( -- 2503
		"xs", -- 2503
		ctrlRightHint, -- 2503
		w - marginX, -- 2503
		backY + 17, -- 2503
		toColor(PALETTE.textDim), -- 2503
		1, -- 2503
		0.5, -- 2503
		"Right", -- 2503
		1.2, -- 2503
		0.78, -- 2503
		0.08 -- 2503
	) -- 2503
	return {type = "none"} -- 2505
end -- 2363
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2509
	if frame.back then -- 2520
		self:emitSound("back") -- 2521
		return true -- 2522
	end -- 2522
	local target = getActiveTarget() -- 2525
	local rows = target:settingsRows() -- 2526
	local s = input.settings -- 2527
	if self.settingsSelected >= #rows then -- 2528
		self.settingsSelected = 0 -- 2529
	end -- 2529
	uiDraw:drawRect( -- 2532
		Rect(0, 0, w, h), -- 2532
		Color(10, 12, 19, 206) -- 2532
	) -- 2532
	local marginX = math.max( -- 2534
		96, -- 2534
		56 + math.max(frame.safe.left, frame.safe.right) -- 2534
	) -- 2534
	local topHeadY = h - 56 - frame.safe.top * 0.35 -- 2535
	texts:put( -- 2536
		"banner", -- 2536
		target:settingsHeaderTitle(), -- 2536
		marginX, -- 2536
		topHeadY, -- 2536
		toColor(PALETTE.textBright), -- 2536
		0, -- 2536
		0.5, -- 2536
		"Left", -- 2536
		4, -- 2536
		0.96, -- 2536
		0.1 -- 2536
	) -- 2536
	local curSummary = target:settingsHeaderSummary(input.inputMode) -- 2537
	texts:put( -- 2538
		"xs", -- 2538
		curSummary, -- 2538
		marginX + 224, -- 2538
		topHeadY - 4, -- 2538
		toColor(PALETTE.amberCore), -- 2538
		0, -- 2538
		0.5, -- 2538
		"Left", -- 2538
		1.4, -- 2538
		0.88, -- 2538
		0.08 -- 2538
	) -- 2538
	drawHairline( -- 2539
		uiInkDraw, -- 2539
		uiArt, -- 2539
		"set_top_line", -- 2539
		w * 0.5, -- 2539
		topHeadY - 30, -- 2539
		w - marginX * 2, -- 2539
		PALETTE.silkDim, -- 2539
		0.6, -- 2539
		true, -- 2539
		2 -- 2539
	) -- 2539
	local panelW = math.min(760, w - marginX * 2) -- 2541
	local panelX = (w - panelW) * 0.5 -- 2542
	local touchRows = frame.mode == "touch" -- 2543
	local baseRowH = touchRows and 38 or 34 -- 2544
	local defaultStep = #rows <= 6 and 48 or (touchRows and 41 or 39) -- 2545
	local firstY = topHeadY - (#rows <= 12 and 76 or 64) -- 2546
	local footerClearY = 40 + frame.safe.bottom * 0.45 + 36 -- 2547
	local rowStep = #rows > 1 and math.min( -- 2548
		defaultStep, -- 2549
		math.floor(math.max(120, firstY - footerClearY) / (#rows - 1)) -- 2549
	) or defaultStep -- 2550
	local rowH = #rows <= 12 and baseRowH or math.min( -- 2551
		baseRowH, -- 2551
		math.max(26, rowStep - 4) -- 2551
	) -- 2551
	local boxes = {} -- 2553
	local i = 0 -- 2554
	do -- 2554
		i = 0 -- 2555
		while i < #rows do -- 2555
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 2556
			i = i + 1 -- 2555
		end -- 2555
	end -- 2555
	local decMinX = panelX + panelW - (touchRows and 216 or 196) -- 2558
	local incMinX = panelX + panelW - (touchRows and 104 or 92) -- 2559
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 2560
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 2561
	local prevSetSel = self.settingsSelected -- 2562
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 2563
	if self.settingsSelected ~= prevSetSel then -- 2564
		self:emitSound("hover") -- 2565
	end -- 2565
	local function applyDelta(rowId, delta) -- 2568
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 2569
		if res == "back" then -- 2570
			self:emitSound("back") -- 2571
			return true -- 2572
		end -- 2572
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 2574
			self:onAudioSettingsChanged(input) -- 2575
		end -- 2575
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 2577
			self:onAssistSettingsChanged(input) -- 2578
		end -- 2578
		if res == "viewport" and self.onViewportSettingsChanged ~= nil then -- 2580
			self:onViewportSettingsChanged(input) -- 2581
		end -- 2581
		if res == "display" then -- 2583
			if self.onToggleFullscreen ~= nil then -- 2584
				self:onToggleFullscreen() -- 2585
			elseif canToggleFullscreen() then -- 2586
				do -- 2586
					pcall(function() -- 2586
						App.fullScreen = not App.fullScreen -- 2588
					end) -- 2588
				end -- 2588
			end -- 2588
		end -- 2588
		if res ~= "none" then -- 2594
			self:emitSound("toggle") -- 2595
		end -- 2595
		return false -- 2597
	end -- 2568
	do -- 2568
		i = 0 -- 2600
		while i < #rows do -- 2600
			local row = rows[i + 1] -- 2601
			local box = boxes[i + 1] -- 2602
			local cy = box.y + box.height * 0.5 -- 2603
			local active = self.settingsSelected == i -- 2604
			if active then -- 2606
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2607
				drawSilkRibbon( -- 2608
					uiDraw, -- 2608
					uiArt, -- 2608
					"set_rib_" .. tostring(i), -- 2608
					panelX + panelW * 0.5, -- 2608
					cy, -- 2608
					panelW + 24, -- 2608
					rowH, -- 2608
					PALETTE.rougeSoft, -- 2608
					0.48 * breathe, -- 2608
					0 -- 2608
				) -- 2608
				drawHairline( -- 2609
					uiInkDraw, -- 2609
					uiArt, -- 2609
					"set_line_" .. tostring(i), -- 2609
					panelX + panelW * 0.5, -- 2609
					box.y + 3, -- 2609
					panelW - 24, -- 2609
					PALETTE.silkLine, -- 2609
					0.42 * breathe, -- 2609
					false, -- 2609
					2 -- 2609
				) -- 2609
				drawBlossomDot( -- 2610
					uiInkDraw, -- 2610
					uiArt, -- 2610
					"set_dot_" .. tostring(i), -- 2610
					panelX + 18, -- 2610
					cy, -- 2610
					14, -- 2610
					PALETTE.rouge, -- 2610
					0.96, -- 2610
					4 -- 2610
				) -- 2610
				fillRadialGlow( -- 2611
					uiGlow, -- 2611
					panelX + 18, -- 2611
					cy, -- 2611
					20, -- 2611
					14, -- 2611
					toColor(PALETTE.rouge, 24 * breathe), -- 2611
					Color(182, 58, 56, 0), -- 2611
					10 -- 2611
				) -- 2611
			else -- 2611
				drawBlossomDot( -- 2613
					uiInkDraw, -- 2613
					uiArt, -- 2613
					"set_dot_" .. tostring(i), -- 2613
					panelX + 18, -- 2613
					cy, -- 2613
					7, -- 2613
					PALETTE.silkDim, -- 2613
					0.42, -- 2613
					3 -- 2613
				) -- 2613
			end -- 2613
			texts:put( -- 2616
				"sm", -- 2617
				row.title, -- 2618
				panelX + 42, -- 2619
				cy, -- 2620
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2621
				0, -- 2622
				0.5, -- 2623
				"Left", -- 2624
				active and 2.4 or 1.6, -- 2625
				active and 1 or 0.88, -- 2626
				0.08 -- 2627
			) -- 2627
			local val = target:settingsValueText(row.id, s, input.inputMode) -- 2630
			if val ~= "" then -- 2631
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 2632
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 2633
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 2634
				if frame.mode == "touch" then -- 2635
					local decRect = Rect(decMinX, box.y + 2, 50, box.height - 4) -- 2636
					local incRect = Rect(panelX + panelW - 54, box.y + 2, 50, box.height - 4) -- 2637
					uiInkDraw:drawRect( -- 2638
						decRect, -- 2638
						hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 2638
						0.9, -- 2638
						toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 2638
					) -- 2638
					uiInkDraw:drawRect( -- 2639
						incRect, -- 2639
						hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 2639
						0.9, -- 2639
						toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 2639
					) -- 2639
					texts:put( -- 2640
						"sm", -- 2640
						"-", -- 2640
						decRect.x + decRect.width * 0.5, -- 2640
						cy, -- 2640
						toColor(PALETTE.textBright), -- 2640
						0.5, -- 2640
						0.5, -- 2640
						"Center", -- 2640
						0.4, -- 2640
						0.95, -- 2640
						0.06 -- 2640
					) -- 2640
					texts:put( -- 2641
						"sm", -- 2641
						"+", -- 2641
						incRect.x + incRect.width * 0.5, -- 2641
						cy, -- 2641
						toColor(PALETTE.textBright), -- 2641
						0.5, -- 2641
						0.5, -- 2641
						"Center", -- 2641
						0.4, -- 2641
						0.95, -- 2641
						0.06 -- 2641
					) -- 2641
					local valCenterX = (decRect.x + decRect.width + incRect.x) * 0.5 -- 2642
					texts:put( -- 2643
						"sm", -- 2643
						val, -- 2643
						valCenterX, -- 2643
						cy, -- 2643
						toColor(valCol), -- 2643
						0.5, -- 2643
						0.5, -- 2643
						"Center", -- 2643
						0.8, -- 2643
						active and 1 or 0.88, -- 2643
						0.08 -- 2643
					) -- 2643
				else -- 2643
					if hoverDec then -- 2645
						uiInkDraw:drawRect( -- 2646
							Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 2646
							toColor(PALETTE.rougeSoft, 90), -- 2646
							0.8, -- 2646
							toColor(PALETTE.amberCore, 165) -- 2646
						) -- 2646
					elseif hoverInc then -- 2647
						uiInkDraw:drawRect( -- 2648
							Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 2648
							toColor(PALETTE.rougeSoft, 90), -- 2648
							0.8, -- 2648
							toColor(PALETTE.amberCore, 165) -- 2648
						) -- 2648
					end -- 2648
					local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 2650
					texts:put( -- 2651
						"sm", -- 2651
						decorated, -- 2651
						panelX + panelW - 24, -- 2651
						cy, -- 2651
						toColor(valCol), -- 2651
						1, -- 2651
						0.5, -- 2651
						"Right", -- 2651
						1, -- 2651
						active and 1 or 0.86, -- 2651
						0.08 -- 2651
					) -- 2651
				end -- 2651
			end -- 2651
			i = i + 1 -- 2600
		end -- 2600
	end -- 2600
	local backY = 40 + frame.safe.bottom * 0.45 -- 2656
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 2657
	texts:put( -- 2658
		"xs", -- 2658
		hint, -- 2658
		w * 0.5, -- 2658
		backY + 14, -- 2658
		toColor(PALETTE.textDim), -- 2658
		0.5, -- 2658
		0.5, -- 2658
		"Center", -- 2658
		1.2, -- 2658
		0.84, -- 2658
		0.08 -- 2658
	) -- 2658
	if frame.rightClick then -- 2660
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 2661
			self.settingsSelected = hoverRow -- 2662
			applyDelta(rows[hoverRow + 1].id, -1) -- 2663
			self:resetInput() -- 2664
			return false -- 2665
		end -- 2665
		self:emitSound("back") -- 2667
		return true -- 2668
	end -- 2668
	if wheelOnValueRow then -- 2670
		self.settingsSelected = hoverRow -- 2671
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 2672
		self:resetInput() -- 2673
		return false -- 2674
	end -- 2674
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2677
	if hit >= 0 then -- 2678
		self.settingsSelected = hit -- 2679
		local rowId = rows[hit + 1].id -- 2680
		local clickDelta = 2 -- 2681
		if rowId ~= "back" then -- 2682
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 2683
				clickDelta = -1 -- 2684
			elseif frame.pointer.x >= incMinX then -- 2685
				clickDelta = 1 -- 2686
			end -- 2686
		end -- 2686
		if applyDelta(rowId, clickDelta) then -- 2689
			return true -- 2690
		end -- 2690
		self:resetInput() -- 2692
		return false -- 2693
	end -- 2693
	if frame.keys.left or frame.prevTab then -- 2695
		local id = rows[self.settingsSelected + 1].id -- 2696
		if id ~= "back" then -- 2697
			applyDelta(id, -1) -- 2698
			self:resetInput() -- 2699
		end -- 2699
		return false -- 2701
	end -- 2701
	if frame.keys.right or frame.nextTab then -- 2703
		local id = rows[self.settingsSelected + 1].id -- 2704
		if id ~= "back" then -- 2705
			applyDelta(id, 1) -- 2706
			self:resetInput() -- 2707
		end -- 2707
		return false -- 2709
	end -- 2709
	if frame.keys.confirm then -- 2711
		local id = rows[self.settingsSelected + 1].id -- 2712
		if applyDelta(id, 2) then -- 2713
			return true -- 2714
		end -- 2714
		self:resetInput() -- 2716
		return false -- 2717
	end -- 2717
	return false -- 2719
end -- 2509
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots) -- 2727
	if assistHintsEnabled == nil then -- 2738
		assistHintsEnabled = true -- 2738
	end -- 2738
	if safeUi == nil then -- 2740
		safeUi = ZERO_SAFE_INSETS -- 2740
	end -- 2740
	if isMaleRoguelike == nil then -- 2741
		isMaleRoguelike = false -- 2741
	end -- 2741
	if showLedgerEntry == nil then -- 2742
		showLedgerEntry = false -- 2742
	end -- 2742
	if canSaveSlots == nil then -- 2744
		canSaveSlots = false -- 2744
	end -- 2744
	self.time = self.time + dt -- 2746
	local frame = self:readFrame(input, uiScale, safeUi) -- 2747
	if self.unsavedExit ~= nil then -- 2749
		return self:drawUnsavedExit( -- 2750
			self.unsavedExit, -- 2750
			frame, -- 2750
			uiDraw, -- 2750
			uiInkDraw, -- 2750
			uiArt, -- 2750
			texts, -- 2750
			w, -- 2750
			h -- 2750
		) -- 2750
	end -- 2750
	if self.pauseShowControls then -- 2753
		local ctrlAct = self:drawControls( -- 2754
			frame, -- 2754
			uiDraw, -- 2754
			uiInkDraw, -- 2754
			uiArt, -- 2754
			uiGlow, -- 2754
			texts, -- 2754
			w, -- 2754
			h, -- 2754
			"返回暂停" -- 2754
		) -- 2754
		if ctrlAct.type == "backTitle" then -- 2755
			self.pauseShowControls = false -- 2756
			self:resetInput() -- 2757
		end -- 2757
		return {type = "none"} -- 2759
	end -- 2759
	if self.pauseShowSettings then -- 2762
		if self:drawPauseSettings( -- 2763
			frame, -- 2763
			input, -- 2763
			uiDraw, -- 2763
			uiInkDraw, -- 2763
			uiArt, -- 2763
			uiGlow, -- 2763
			texts, -- 2763
			w, -- 2763
			h -- 2763
		) then -- 2763
			self.pauseShowSettings = false -- 2764
			self:resetInput() -- 2765
		end -- 2765
		return {type = "none"} -- 2767
	end -- 2767
	if self.pauseShowSaves then -- 2770
		local saveAct = self:drawSavesPanel( -- 2771
			frame, -- 2771
			uiDraw, -- 2771
			uiInkDraw, -- 2771
			uiArt, -- 2771
			uiGlow, -- 2771
			texts, -- 2771
			w, -- 2771
			h, -- 2771
			true, -- 2771
			canSaveSlots -- 2771
		) -- 2771
		if saveAct.type == "backPause" then -- 2772
			self.pauseShowSaves = false -- 2773
			self:resetInput() -- 2774
			return {type = "none"} -- 2775
		end -- 2775
		if saveAct.type == "loadSlot" then -- 2777
			self.pauseShowSaves = false -- 2778
			return saveAct -- 2779
		end -- 2779
		return saveAct -- 2781
	end -- 2781
	if frame.back or frame.rightClick then -- 2784
		self.pauseShowControls = false -- 2785
		self.pauseShowSettings = false -- 2786
		self.pauseShowSaves = false -- 2787
		self:emitSound("pauseClose") -- 2788
		return {type = "resume"} -- 2789
	end -- 2789
	local allowFs = canToggleFullscreen() -- 2792
	local allowQuit = canQuitApp() -- 2793
	local pauseItems = __TS__ArrayFilter( -- 2794
		PAUSE_ITEMS, -- 2794
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) end -- 2794
	) -- 2794
	if self.pauseSelected >= #pauseItems then -- 2799
		self.pauseSelected = 0 -- 2800
	end -- 2800
	uiDraw:drawRect( -- 2803
		Rect(0, 0, w, h), -- 2803
		Color(8, 10, 16, 102) -- 2803
	) -- 2803
	fillHGradRect( -- 2804
		uiDraw, -- 2804
		0, -- 2804
		0, -- 2804
		w * 0.27 + frame.safe.left, -- 2804
		h, -- 2804
		Color(9, 11, 18, 232), -- 2804
		Color(10, 13, 21, 198) -- 2804
	) -- 2804
	fillHGradRect( -- 2805
		uiDraw, -- 2805
		w * 0.27 + frame.safe.left, -- 2805
		0, -- 2805
		w * 0.21, -- 2805
		h, -- 2805
		Color(10, 13, 21, 198), -- 2805
		Color(10, 13, 21, 0) -- 2805
	) -- 2805
	local menuX = 110 + frame.safe.left * 0.6 -- 2807
	local veryCompact = #pauseItems >= 10 -- 2808
	local compact = #pauseItems > 8 -- 2809
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 2810
	uiArt:tryPlace( -- 2811
		"ink_vstream", -- 2811
		"pause_vstream", -- 2811
		menuX - 32, -- 2811
		h * 0.5, -- 2811
		34, -- 2811
		h * 0.78, -- 2811
		{ -- 2811
			color = toColor(PALETTE.silkDim), -- 2812
			opacity = 0.48, -- 2812
			layer = 1 -- 2812
		} -- 2812
	) -- 2812
	drawMistCurve( -- 2814
		uiArt, -- 2814
		"pause_mist", -- 2814
		menuX + 118, -- 2814
		headY - 8, -- 2814
		290, -- 2814
		72, -- 2814
		PALETTE.jadeMist, -- 2814
		0.2, -- 2814
		-1 -- 2814
	) -- 2814
	texts:put( -- 2816
		"banner", -- 2816
		"暂歇", -- 2816
		menuX + 16, -- 2816
		headY, -- 2816
		toColor(PALETTE.textBright), -- 2816
		0, -- 2816
		0.5, -- 2816
		"Left", -- 2816
		10, -- 2816
		0.98, -- 2816
		0.1 -- 2816
	) -- 2816
	texts:put( -- 2817
		"xs", -- 2817
		"月夜暂驻 · 卷页留痕", -- 2817
		menuX + 18, -- 2817
		headY - 36, -- 2817
		toColor(PALETTE.textDim), -- 2817
		0, -- 2817
		0.5, -- 2817
		"Left", -- 2817
		2, -- 2817
		0.8, -- 2817
		0.08 -- 2817
	) -- 2817
	drawHairline( -- 2818
		uiInkDraw, -- 2818
		uiArt, -- 2818
		"pause_div", -- 2818
		menuX + 124, -- 2818
		headY - 56, -- 2818
		240, -- 2818
		PALETTE.silkDim, -- 2818
		0.58, -- 2818
		true, -- 2818
		2 -- 2818
	) -- 2818
	local touchPause = frame.mode == "touch" -- 2820
	local rowStep = veryCompact and (touchPause and 39 or 37) or (compact and 42 or 46) -- 2821
	local rowH = veryCompact and (touchPause and 36 or 32) or (compact and (touchPause and 40 or 36) or 38) -- 2822
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 2823
	local boxes = {} -- 2824
	local i = 0 -- 2825
	do -- 2825
		i = 0 -- 2826
		while i < #pauseItems do -- 2826
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH) -- 2827
			i = i + 1 -- 2826
		end -- 2826
	end -- 2826
	local prevPauseSel = self.pauseSelected -- 2829
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 2830
	if self.pauseSelected ~= prevPauseSel then -- 2831
		self:emitSound("hover") -- 2832
	end -- 2832
	do -- 2832
		i = 0 -- 2835
		while i < #pauseItems do -- 2835
			local iy = boxes[i + 1].y -- 2836
			local active = self.pauseSelected == i -- 2837
			local cy = iy + rowH * 0.5 -- 2838
			local shiftX = active and 10 or 0 -- 2839
			local item = pauseItems[i + 1] -- 2840
			local label = item.zh -- 2841
			if item.id == "retry" and isMaleRoguelike then -- 2842
				label = "重开本轮护送" -- 2843
			elseif item.id == "assist" then -- 2844
				label = assistHintsEnabled and "按键辅助：开" or "按键辅助：关" -- 2845
			elseif item.id == "fullscreen" then -- 2846
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 2847
			elseif item.id == "settings" then -- 2848
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 2849
			end -- 2849
			if active then -- 2852
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2853
				drawSilkRibbon( -- 2854
					uiDraw, -- 2854
					uiArt, -- 2854
					"pause_rib_" .. tostring(i), -- 2854
					menuX + 116, -- 2854
					cy, -- 2854
					282, -- 2854
					rowH, -- 2854
					PALETTE.rougeSoft, -- 2854
					0.54 * breathe, -- 2854
					0 -- 2854
				) -- 2854
				drawHairline( -- 2855
					uiInkDraw, -- 2855
					uiArt, -- 2855
					"pause_line_" .. tostring(i), -- 2855
					menuX + 106, -- 2855
					iy + 3, -- 2855
					210, -- 2855
					PALETTE.silkLine, -- 2855
					0.42 * breathe, -- 2855
					false, -- 2855
					2 -- 2855
				) -- 2855
				drawBlossomDot( -- 2856
					uiInkDraw, -- 2856
					uiArt, -- 2856
					"pause_dot_" .. tostring(i), -- 2856
					menuX + 12, -- 2856
					cy, -- 2856
					15, -- 2856
					PALETTE.rouge, -- 2856
					0.96, -- 2856
					4 -- 2856
				) -- 2856
				fillRadialGlow( -- 2857
					uiGlow, -- 2857
					menuX + 12, -- 2857
					cy, -- 2857
					22, -- 2857
					16, -- 2857
					toColor(PALETTE.rouge, 26 * breathe), -- 2857
					Color(182, 58, 56, 0), -- 2857
					10 -- 2857
				) -- 2857
			else -- 2857
				drawBlossomDot( -- 2859
					uiInkDraw, -- 2859
					uiArt, -- 2859
					"pause_dot_" .. tostring(i), -- 2859
					menuX + 12, -- 2859
					cy, -- 2859
					8, -- 2859
					PALETTE.silkDim, -- 2859
					0.4, -- 2859
					3 -- 2859
				) -- 2859
			end -- 2859
			texts:put( -- 2862
				compact and "sm" or "md", -- 2863
				label, -- 2864
				menuX + 32 + shiftX, -- 2865
				cy, -- 2866
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2867
				0, -- 2868
				0.5, -- 2869
				"Left", -- 2870
				active and 3.4 or 2.2, -- 2871
				active and 1 or 0.88, -- 2872
				0.1 -- 2873
			) -- 2873
			i = i + 1 -- 2835
		end -- 2835
	end -- 2835
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 2877
	texts:put( -- 2878
		"xs", -- 2878
		pauseFooter, -- 2878
		menuX + 12, -- 2878
		38 + frame.safe.bottom * 0.4, -- 2878
		toColor(PALETTE.textDim), -- 2878
		0, -- 2878
		0.5, -- 2878
		"Left", -- 2878
		1.2, -- 2878
		0.86, -- 2878
		0.08 -- 2878
	) -- 2878
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2880
	if hit >= 0 or frame.keys.confirm then -- 2881
		local idx = hit >= 0 and hit or self.pauseSelected -- 2882
		local id = pauseItems[idx + 1].id -- 2883
		if id == "controls" then -- 2884
			self.pauseShowControls = true -- 2885
			self:emitSound("confirm") -- 2886
			self:resetInput() -- 2887
			return {type = "none"} -- 2888
		end -- 2888
		if id == "settings" then -- 2890
			self:openPauseSettings() -- 2891
			self:emitSound("confirm") -- 2892
			return {type = "none"} -- 2893
		end -- 2893
		if id == "saves" then -- 2895
			self:openSaves(true) -- 2896
			self:emitSound("confirm") -- 2897
			return {type = "none"} -- 2898
		end -- 2898
		if id == "ledger" then -- 2900
			if onOpenLedger ~= nil then -- 2901
				onOpenLedger() -- 2902
			end -- 2902
			self.pauseShowControls = false -- 2904
			self.pauseShowSettings = false -- 2905
			self:emitSound("confirm") -- 2906
			return {type = "resume"} -- 2907
		end -- 2907
		if id == "assist" then -- 2909
			if onToggleAssist ~= nil then -- 2910
				onToggleAssist() -- 2911
			end -- 2911
			self:emitSound("toggle") -- 2913
			self:resetInput() -- 2914
			return {type = "none"} -- 2915
		end -- 2915
		if id == "fullscreen" then -- 2917
			self:emitSound("toggle") -- 2918
			self:resetInput() -- 2919
			return {type = "toggleFullscreen"} -- 2920
		end -- 2920
		self.pauseShowControls = false -- 2922
		self.pauseShowSettings = false -- 2923
		if id == "resume" then -- 2924
			self:emitSound("pauseClose") -- 2924
			return {type = "resume"} -- 2924
		end -- 2924
		if id == "retry" then -- 2925
			self:emitSound("confirm") -- 2925
			return {type = "retry"} -- 2925
		end -- 2925
		if id == "chapters" then -- 2926
			self:emitSound("confirm") -- 2926
			return {type = "openChapters"} -- 2926
		end -- 2926
		if id == "quit" then -- 2927
			self:emitSound("back") -- 2927
			return {type = "quit"} -- 2927
		end -- 2927
		self:emitSound("back") -- 2928
		return {type = "toTitle"} -- 2929
	end -- 2929
	return {type = "none"} -- 2931
end -- 2727
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2938
	if frame.back or frame.rightClick then -- 2948
		self:emitSound("back") -- 2949
		return {type = "backTitle"} -- 2950
	end -- 2950
	uiDraw:drawRect( -- 2954
		Rect(0, 0, w, h), -- 2954
		Color(7, 9, 15, 214) -- 2954
	) -- 2954
	local cx = w * 0.5 -- 2955
	local reunion = self.epilogueEnding == "reunion" -- 2956
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 2957
	drawMistCurve( -- 2958
		uiArt, -- 2958
		"ep_mist", -- 2958
		cx, -- 2958
		h * 0.62, -- 2958
		620, -- 2958
		120, -- 2958
		accentCol, -- 2958
		0.2, -- 2958
		0 -- 2958
	) -- 2958
	fillRadialGlow( -- 2959
		uiGlow, -- 2959
		cx, -- 2959
		h * 0.68, -- 2959
		220, -- 2959
		140, -- 2959
		toColor(accentCol, 28), -- 2959
		Color(10, 14, 22, 0), -- 2959
		18 -- 2959
	) -- 2959
	local titleY = h * 0.72 -- 2962
	texts:put( -- 2963
		"title", -- 2963
		"向西守望", -- 2963
		cx - 18, -- 2963
		titleY, -- 2963
		toColor(PALETTE.textBright), -- 2963
		0.5, -- 2963
		0.5, -- 2963
		"Center", -- 2963
		12, -- 2963
		0.98, -- 2963
		0.12 -- 2963
	) -- 2963
	drawLoneSeal( -- 2964
		uiInkDraw, -- 2964
		uiArt, -- 2964
		texts, -- 2964
		"ep_seal", -- 2964
		cx + 148, -- 2964
		titleY - 2, -- 2964
		24, -- 2964
		46, -- 2964
		"守", -- 2964
		"望", -- 2964
		PALETTE.sealRed, -- 2964
		PALETTE.sealText, -- 2964
		0.94, -- 2964
		4 -- 2964
	) -- 2964
	drawHairline( -- 2965
		uiInkDraw, -- 2965
		uiArt, -- 2965
		"ep_div", -- 2965
		cx, -- 2965
		titleY - 46, -- 2965
		360, -- 2965
		PALETTE.silkDim, -- 2965
		0.62, -- 2965
		true, -- 2965
		2 -- 2965
	) -- 2965
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 2967
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 2968
	texts:put( -- 2971
		"md", -- 2971
		endingTitle, -- 2971
		cx, -- 2971
		titleY - 76, -- 2971
		toColor(PALETTE.amberCore), -- 2971
		0.5, -- 2971
		0.5, -- 2971
		"Center", -- 2971
		3.2, -- 2971
		0.96, -- 2971
		0.08 -- 2971
	) -- 2971
	texts:put( -- 2972
		"sm", -- 2972
		verse, -- 2972
		cx, -- 2972
		titleY - 114, -- 2972
		toColor(PALETTE.textMid), -- 2972
		0.5, -- 2972
		0.5, -- 2972
		"Center", -- 2972
		1, -- 2972
		0.92, -- 2972
		0.08 -- 2972
	) -- 2972
	if self.epilogueBothCleared then -- 2974
		drawSilkVeil( -- 2975
			uiDraw, -- 2975
			uiArt, -- 2975
			"ep_well_veil", -- 2975
			cx, -- 2975
			titleY - 152, -- 2975
			560, -- 2975
			30, -- 2975
			PALETTE.inkWarm, -- 2975
			0.68, -- 2975
			0 -- 2975
		) -- 2975
		texts:put( -- 2976
			"xs", -- 2976
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光", -- 2976
			cx, -- 2976
			titleY - 152, -- 2976
			toColor(PALETTE.cyanCore), -- 2976
			0.5, -- 2976
			0.5, -- 2976
			"Center", -- 2976
			1, -- 2976
			0.9, -- 2976
			0.08 -- 2976
		) -- 2976
	end -- 2976
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 2979
	local btnW = 286 -- 2984
	local btnH = 44 -- 2985
	local gap = 14 -- 2986
	local baseY = math.max(150, h * 0.34) -- 2987
	local boxes = {} -- 2988
	local i = 0 -- 2989
	do -- 2989
		i = 0 -- 2990
		while i < #items do -- 2990
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 2991
			i = i + 1 -- 2990
		end -- 2990
	end -- 2990
	local prevEpSel = self.epilogueSelected -- 2993
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 2994
	if self.epilogueSelected ~= prevEpSel then -- 2995
		self:emitSound("hover") -- 2996
	end -- 2996
	do -- 2996
		i = 0 -- 2999
		while i < #items do -- 2999
			local box = boxes[i + 1] -- 3000
			local active = self.epilogueSelected == i -- 3001
			local cy = box.y + box.height * 0.5 -- 3002
			if active then -- 3003
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 3004
				drawSilkRibbon( -- 3005
					uiDraw, -- 3005
					uiArt, -- 3005
					"ep_rib_" .. tostring(i), -- 3005
					cx, -- 3005
					cy, -- 3005
					btnW + 24, -- 3005
					btnH, -- 3005
					PALETTE.rougeSoft, -- 3005
					0.62 * breathe, -- 3005
					0 -- 3005
				) -- 3005
				drawHairline( -- 3006
					uiInkDraw, -- 3006
					uiArt, -- 3006
					"ep_line_" .. tostring(i), -- 3006
					cx, -- 3006
					box.y + 3, -- 3006
					btnW - 44, -- 3006
					PALETTE.silkLine, -- 3006
					0.48 * breathe, -- 3006
					false, -- 3006
					2 -- 3006
				) -- 3006
				drawBlossomDot( -- 3007
					uiInkDraw, -- 3007
					uiArt, -- 3007
					"ep_dot_" .. tostring(i), -- 3007
					box.x + 22, -- 3007
					cy, -- 3007
					13, -- 3007
					PALETTE.rouge, -- 3007
					0.96, -- 3007
					4 -- 3007
				) -- 3007
			else -- 3007
				drawSilkVeil( -- 3009
					uiDraw, -- 3009
					uiArt, -- 3009
					"ep_idle_" .. tostring(i), -- 3009
					cx, -- 3009
					cy, -- 3009
					btnW, -- 3009
					btnH - 2, -- 3009
					PALETTE.inkWash, -- 3009
					0.58, -- 3009
					0 -- 3009
				) -- 3009
				drawBlossomDot( -- 3010
					uiInkDraw, -- 3010
					uiArt, -- 3010
					"ep_dot_" .. tostring(i), -- 3010
					box.x + 22, -- 3010
					cy, -- 3010
					8, -- 3010
					PALETTE.silkDim, -- 3010
					0.42, -- 3010
					3 -- 3010
				) -- 3010
			end -- 3010
			texts:put( -- 3012
				"sm", -- 3013
				items[i + 1].zh, -- 3014
				cx + 6, -- 3015
				cy, -- 3016
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 3017
				0.5, -- 3018
				0.5, -- 3019
				"Center", -- 3020
				active and 2.6 or 1.6, -- 3021
				active and 1 or 0.88, -- 3022
				0.08 -- 3023
			) -- 3023
			i = i + 1 -- 2999
		end -- 2999
	end -- 2999
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 3027
	texts:put( -- 3028
		"xs", -- 3028
		footer, -- 3028
		cx, -- 3028
		38 + frame.safe.bottom * 0.4, -- 3028
		toColor(PALETTE.textDim), -- 3028
		0.5, -- 3028
		0.5, -- 3028
		"Center", -- 3028
		1.2, -- 3028
		0.84, -- 3028
		0.08 -- 3028
	) -- 3028
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 3030
	if hit >= 0 or frame.keys.confirm then -- 3031
		local idx = hit >= 0 and hit or self.epilogueSelected -- 3032
		local id = items[idx + 1].id -- 3033
		if id == "history" then -- 3034
			self:emitSound("confirm") -- 3034
			return {type = "openHistory"} -- 3034
		end -- 3034
		if id == "replay" then -- 3035
			self:emitSound("start") -- 3035
			return {type = "replayStory"} -- 3035
		end -- 3035
		self:emitSound("back") -- 3036
		return {type = "backTitle"} -- 3037
	end -- 3037
	return {type = "none"} -- 3039
end -- 2938
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3046
	if frame.back or frame.rightClick then -- 3056
		self:emitSound("back") -- 3057
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3058
	end -- 3058
	local total = #HISTORY_CARDS -- 3061
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 or frame.swipeRight then -- 3062
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 3063
		self:emitSound("toggle") -- 3064
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 or frame.swipeLeft then -- 3065
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 3066
		self:emitSound("toggle") -- 3067
	end -- 3067
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 3069
	uiDraw:drawRect( -- 3071
		Rect(0, 0, w, h), -- 3071
		Color(7, 9, 15, 206) -- 3071
	) -- 3071
	local cx = w * 0.5 -- 3072
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 3073
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 3074
	local px = cx - pageW * 0.5 -- 3075
	local py = (h - pageH) * 0.5 + 14 -- 3076
	local midY = py + pageH * 0.5 -- 3077
	uiArt:tryPlace( -- 3079
		"ink_frame_mask", -- 3079
		"hist_shadow", -- 3079
		cx, -- 3079
		midY - 6, -- 3079
		pageW + 52, -- 3079
		pageH + 46, -- 3079
		{ -- 3079
			color = toColor(PALETTE.voidDark), -- 3080
			opacity = 0.84, -- 3080
			layer = -1 -- 3080
		} -- 3080
	) -- 3080
	if not uiArt:tryPlace( -- 3082
		"ink_song_paper", -- 3082
		"hist_paper", -- 3082
		cx, -- 3082
		midY, -- 3082
		pageW, -- 3082
		pageH, -- 3082
		{opacity = 0.98, layer = 1} -- 3082
	) then -- 3082
		uiDraw:drawRect( -- 3083
			Rect(px, py, pageW, pageH), -- 3083
			toColor(PALETTE.xuanPaper, 248), -- 3083
			1, -- 3083
			toColor(PALETTE.silkDim, 180) -- 3083
		) -- 3083
	end -- 3083
	fillRadialGlow( -- 3085
		uiGlow, -- 3085
		cx, -- 3085
		midY + 40, -- 3085
		260, -- 3085
		140, -- 3085
		Color(236, 224, 202, 16), -- 3085
		Color(236, 224, 202, 0), -- 3085
		14 -- 3085
	) -- 3085
	local inX = px + 42 -- 3088
	local inY = py + 32 -- 3089
	local inW = pageW - 84 -- 3090
	local inH = pageH - 64 -- 3091
	local redSilk = toColor(PALETTE.rouge, 118) -- 3092
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 3093
	uiInkDraw:drawRect( -- 3094
		Rect(inX, inY, inW, inH), -- 3094
		Color(0, 0, 0, 0), -- 3094
		0.95, -- 3094
		redSilk -- 3094
	) -- 3094
	uiInkDraw:drawRect( -- 3095
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 3095
		Color(0, 0, 0, 0), -- 3095
		0.55, -- 3095
		redSilkFaint -- 3095
	) -- 3095
	local headY = inY + inH - 30 -- 3098
	texts:put( -- 3099
		"md", -- 3099
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 3099
		inX + 20, -- 3099
		headY, -- 3099
		toColor(PALETTE.xuanInk), -- 3099
		0, -- 3099
		0.5, -- 3099
		"Left", -- 3099
		2, -- 3099
		0.96, -- 3099
		0 -- 3099
	) -- 3099
	texts:put( -- 3100
		"xs", -- 3100
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 3100
		inX + inW - 20, -- 3100
		headY, -- 3100
		toColor(PALETTE.rouge), -- 3100
		1, -- 3100
		0.5, -- 3100
		"Right", -- 3100
		1.8, -- 3100
		0.88, -- 3100
		0 -- 3100
	) -- 3100
	uiInkDraw:drawSegment( -- 3101
		Vec2(inX + 14, headY - 22), -- 3101
		Vec2(inX + inW - 14, headY - 22), -- 3101
		0.85, -- 3101
		redSilk -- 3101
	) -- 3101
	texts:put( -- 3104
		"xs", -- 3104
		card.subtitle, -- 3104
		inX + 20, -- 3104
		headY - 42, -- 3104
		toColor(PALETTE.xuanInkSub), -- 3104
		0, -- 3104
		0.5, -- 3104
		"Left", -- 3104
		1.4, -- 3104
		0.86, -- 3104
		0 -- 3104
	) -- 3104
	local function wrapZh(src, maxUnits) -- 3107
		local out = {} -- 3108
		local buf = "" -- 3109
		local units = 0 -- 3110
		local ci = 0 -- 3111
		while ci < #src do -- 3112
			local b = __TS__StringCharCodeAt(src, ci) -- 3113
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 3114
			local ch = __TS__StringSlice(src, ci, ci + step) -- 3115
			local u = b < 128 and 0.56 or 1.02 -- 3116
			if units + u > maxUnits and buf ~= "" then -- 3117
				out[#out + 1] = buf -- 3118
				buf = ch -- 3119
				units = u -- 3120
			else -- 3120
				buf = buf .. ch -- 3122
				units = units + u -- 3123
			end -- 3123
			ci = ci + step -- 3125
		end -- 3125
		if buf ~= "" then -- 3127
			out[#out + 1] = buf -- 3128
		end -- 3128
		return out -- 3130
	end -- 3107
	local charsPerLine = math.max( -- 3133
		24, -- 3133
		math.floor((inW - 44) / 20) -- 3133
	) -- 3133
	local cursorY = headY - 76 -- 3134
	local pi = 0 -- 3135
	do -- 3135
		pi = 0 -- 3136
		while pi < #card.paragraphs do -- 3136
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 3137
			local li = 0 -- 3138
			do -- 3138
				li = 0 -- 3139
				while li < #lines do -- 3139
					texts:put( -- 3140
						"sm", -- 3140
						lines[li + 1], -- 3140
						inX + 22, -- 3140
						cursorY, -- 3140
						toColor(PALETTE.xuanInk), -- 3140
						0, -- 3140
						0.5, -- 3140
						"Left", -- 3140
						0.6, -- 3140
						0.94, -- 3140
						0 -- 3140
					) -- 3140
					cursorY = cursorY - 30 -- 3141
					li = li + 1 -- 3139
				end -- 3139
			end -- 3139
			cursorY = cursorY - 12 -- 3143
			pi = pi + 1 -- 3136
		end -- 3136
	end -- 3136
	local footY = inY + 26 -- 3147
	uiInkDraw:drawSegment( -- 3148
		Vec2(inX + 14, footY + 20), -- 3148
		Vec2(inX + inW - 14, footY + 20), -- 3148
		0.6, -- 3148
		redSilkFaint -- 3148
	) -- 3148
	texts:put( -- 3149
		"xs", -- 3149
		card.footnote, -- 3149
		inX + 20, -- 3149
		footY, -- 3149
		toColor(PALETTE.xuanInkSub), -- 3149
		0, -- 3149
		0.5, -- 3149
		"Left", -- 3149
		0.4, -- 3149
		0.84, -- 3149
		0 -- 3149
	) -- 3149
	local touchNav = frame.mode == "touch" -- 3152
	local navH = touchNav and 44 or 34 -- 3153
	local navW = touchNav and 152 or 132 -- 3154
	local navY = math.max(24, py - (navH + 12)) -- 3155
	local prevBox = Rect(cx - navW - 158, navY, navW, navH) -- 3156
	local nextBox = Rect(cx + 158, navY, navW, navH) -- 3157
	local backBox = Rect(cx - 94, navY, 188, navH) -- 3158
	local function drawNavBtn(box, tag, label) -- 3160
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 3161
		drawSilkVeil( -- 3162
			uiDraw, -- 3162
			uiArt, -- 3162
			"hist_btn_" .. tag, -- 3162
			box.x + box.width * 0.5, -- 3162
			box.y + box.height * 0.5, -- 3162
			box.width, -- 3162
			box.height, -- 3162
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 3162
			hover and 0.86 or 0.72, -- 3162
			2 -- 3162
		) -- 3162
		texts:put( -- 3163
			"xs", -- 3163
			label, -- 3163
			box.x + box.width * 0.5, -- 3163
			box.y + box.height * 0.5, -- 3163
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 3163
			0.5, -- 3163
			0.5, -- 3163
			"Center", -- 3163
			1.4, -- 3163
			0.94, -- 3163
			0.08 -- 3163
		) -- 3163
		return hover and frame.click -- 3164
	end -- 3160
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 3167
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 3168
		self:emitSound("toggle") -- 3169
	end -- 3169
	if drawNavBtn(nextBox, "next", "下一篇") then -- 3171
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 3172
		self:emitSound("toggle") -- 3173
	end -- 3173
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 3175
		self:emitSound("back") -- 3176
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3177
	end -- 3177
	if frame.keys.confirm then -- 3180
		if self.historyCardIndex + 1 < total then -- 3181
			self.historyCardIndex = self.historyCardIndex + 1 -- 3182
			self:emitSound("toggle") -- 3183
		else -- 3183
			self:emitSound("back") -- 3185
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3186
		end -- 3186
	end -- 3186
	return {type = "none"} -- 3189
end -- 3046
return ____exports -- 3046
