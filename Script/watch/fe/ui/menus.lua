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
			if idx >= 0 and ROOMS[idx + 1] ~= nil then -- 266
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
	if not inside then -- 346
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
			if entry.track == "common" then -- 418
				sx = trackX0 + entry.col * stepX -- 420
				sy = row0Y -- 421
			elseif entry.track == "soldier" then -- 421
				sx = trackX0 + entry.col * stepX -- 423
				sy = row1Y -- 424
			elseif entry.track == "child" then -- 424
				sx = trackX0 + entry.col * stepX -- 426
				sy = row2Y -- 427
				hitW = math.min(156, stepX * 1.45) -- 428
			else -- 428
				sx = museumX -- 430
				sy = museumY -- 431
				hitW = math.max(76, extraColW * 0.86) -- 432
				hitH = 74 -- 433
			end -- 433
			if entry.track ~= "extra" and entry.col == 6 then -- 433
				hitW = math.min( -- 436
					hitW, -- 436
					math.max(36, (joinX - 3 - sx) * 2) -- 436
				) -- 436
			elseif entry.track == "extra" then -- 436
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
	if borderW == nil then -- 470
		borderW = 0 -- 476
	end -- 476
	local pts = { -- 479
		Vec2(cx, cy + r), -- 480
		Vec2(cx + r, cy), -- 481
		Vec2(cx, cy - r), -- 482
		Vec2(cx - r, cy) -- 483
	} -- 483
	if borderW > 0 and borderCol ~= nil then -- 483
		draw:drawPolygon(pts, fill, borderW, borderCol) -- 486
	else -- 486
		draw:drawPolygon(pts, fill) -- 488
	end -- 488
end -- 470
local function drawDashedSegment(draw, x0, y0, x1, y1, width, color, dash, gap) -- 492
	if dash == nil then -- 492
		dash = 6 -- 500
	end -- 500
	if gap == nil then -- 500
		gap = 5 -- 501
	end -- 501
	local dx = x1 - x0 -- 503
	local dy = y1 - y0 -- 504
	local len = math.sqrt(dx * dx + dy * dy) -- 505
	if len < 1 then -- 505
		return -- 507
	end -- 507
	local ux = dx / len -- 509
	local uy = dy / len -- 510
	local d = 0 -- 511
	while d < len do -- 511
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
				if c.track ~= track then -- 549
					goto __continue33 -- 551
				end -- 551
				local dist = math.abs(c.col - col) -- 553
				if dist < bestDist then -- 553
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
	self.chaptersFromPause = false -- 636
	self.lastEndingSelected = SOLDIER_END_IDX >= 0 and SOLDIER_END_IDX or 0 -- 637
	self.museumLockFlash = 0 -- 638
	self.pauseShowControls = false -- 639
	self.pauseShowSettings = false -- 640
	self.pauseShowSaves = false -- 641
	self.unsavedExitSel = 1 -- 643
	self.titleConfirmNewGame = false -- 644
	self.titleConfirmSel = 1 -- 645
	self.saveConfirmKind = "" -- 646
	self.saveConfirmSlot = 1 -- 647
	self.saveConfirmSel = 1 -- 648
	self.controlsTabManual = false -- 649
	self.queuedKeys = {} -- 650
	self.queuedBack = false -- 651
	self.queuedSkip = false -- 652
	self.queuedPrevTab = false -- 653
	self.queuedNextTab = false -- 654
	self.splashTime = 0 -- 655
	self.splashGuardT = 0 -- 656
	self.time = 0 -- 657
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
	if index < 0 or index >= #CHAPTERS then -- 609
		return nil -- 611
	end -- 611
	local ____opt_0 = computeChapterLayout(w, h, safe).stations[index + 1] -- 611
	return ____opt_0 and ____opt_0.box -- 613
end -- 609
function MenuRenderer.prototype.emitSound(self, kind) -- 630
	if self.onUiSound ~= nil then -- 630
		self:onUiSound(kind) -- 632
	end -- 632
end -- 630
function MenuRenderer.prototype.resetSplash(self) -- 659
	self.splashTime = 0 -- 660
	self.splashGuardT = 0 -- 661
	self.queuedSkip = false -- 662
	self:resetInput() -- 663
end -- 659
function MenuRenderer.prototype.focusQuit(self, screen) -- 667
	if screen == "title" then -- 667
		local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 669
			TITLE_ITEMS, -- 671
			function(____, it) return it.id ~= "quit" end -- 671
		) -- 671
		local items = self.hasSession and ({ -- 672
			{id = "continue", zh = "继续游戏"}, -- 673
			table.unpack(baseItems) -- 673
		}) or baseItems -- 673
		local qIdx = __TS__ArrayFindIndex( -- 675
			items, -- 675
			function(____, it) return it.id == "quit" end -- 675
		) -- 675
		if qIdx >= 0 then -- 675
			self.selected = qIdx -- 677
		end -- 677
		self.titleConfirmNewGame = false -- 679
	elseif screen == "play" then -- 679
		self.unsavedExit = nil -- 681
		self.pauseShowControls = false -- 682
		self.pauseShowSettings = false -- 683
		self.pauseShowSaves = false -- 684
		self.saveConfirmKind = "" -- 685
		local allowFs = canToggleFullscreen() -- 686
		local allowQuit = canQuitApp() -- 687
		local pauseItems = __TS__ArrayFilter( -- 688
			PAUSE_ITEMS, -- 688
			function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and item.id ~= "ledger" end -- 688
		) -- 688
		local qIdx = __TS__ArrayFindIndex( -- 693
			pauseItems, -- 693
			function(____, item) return item.id == "quit" end -- 693
		) -- 693
		if qIdx >= 0 then -- 693
			self.pauseSelected = qIdx -- 695
		end -- 695
	end -- 695
	self:resetInput() -- 698
end -- 667
function MenuRenderer.prototype.isShowingPauseControls(self) -- 701
	return self.pauseShowControls -- 702
end -- 701
function MenuRenderer.prototype.isShowingPauseSettings(self) -- 705
	return self.pauseShowSettings -- 706
end -- 705
function MenuRenderer.prototype.isShowingPauseSaves(self) -- 709
	return self.pauseShowSaves -- 710
end -- 709
function MenuRenderer.prototype.isShowingTitleConfirm(self) -- 713
	return self.titleConfirmNewGame -- 714
end -- 713
function MenuRenderer.prototype.refreshSaveSlots(self) -- 717
	self.saveSlots = listSaveSlots() -- 718
	local auto = self.saveSlots[1] -- 719
	self.hasSession = auto.exists -- 720
	self.sessionRoute = auto.exists and auto.route or "" -- 721
	self:setSessionRoomKey(auto.exists and auto.roomKey or "") -- 722
end -- 717
function MenuRenderer.prototype.openSaves(self, fromPause) -- 725
	if fromPause == nil then -- 725
		fromPause = false -- 725
	end -- 725
	self:refreshSaveSlots() -- 726
	self.saveSelected = fromPause and 1 or 0 -- 727
	self.saveActionSelected = 0 -- 728
	self.saveConfirmKind = "" -- 729
	self.saveConfirmSel = 1 -- 730
	self.pauseShowControls = false -- 731
	self.pauseShowSettings = false -- 732
	self.pauseShowSaves = fromPause -- 733
	self:resetInput() -- 734
end -- 725
function MenuRenderer.prototype.openSettings(self) -- 737
	self.settingsSelected = 0 -- 738
	self.titleConfirmNewGame = false -- 739
	self:resetInput() -- 740
end -- 737
function MenuRenderer.prototype.openPauseSettings(self) -- 743
	self.pauseShowControls = false -- 744
	self.pauseShowSaves = false -- 745
	self.pauseShowSettings = true -- 746
	self.settingsSelected = 0 -- 747
	self:resetInput() -- 748
end -- 743
function MenuRenderer.prototype.isChoosingChapterFromPause(self) -- 751
	return self.chaptersFromPause -- 752
end -- 751
function MenuRenderer.prototype.openChapters(self, roomIndex, route) -- 755
	if route == nil then -- 755
		route = "" -- 755
	end -- 755
	self.unsavedExit = nil -- 756
	self.chaptersFromPause = roomIndex ~= nil -- 757
	self.museumLockFlash = 0 -- 758
	local targetKey = roomIndex ~= nil and ROOMS[roomIndex + 1] ~= nil and ROOMS[roomIndex + 1].key or "" -- 759
	local desiredRoute = route ~= "" and route or (targetKey == "tower" and "child" or "") -- 760
	self.chapterSelected = math.max( -- 763
		0, -- 763
		__TS__ArrayFindIndex( -- 763
			CHAPTERS, -- 763
			function(____, chapter) return chapter.roomIndex == roomIndex and (chapter.route == nil or desiredRoute == "" or chapter.route == desiredRoute) end -- 763
		) -- 763
	) -- 763
	local ____opt_2 = CHAPTERS[self.chapterSelected + 1] -- 763
	if ____opt_2 and ____opt_2.isEnding then -- 763
		self.lastEndingSelected = self.chapterSelected -- 766
	end -- 766
	self.pauseShowControls = false -- 768
	self.pauseShowSettings = false -- 769
	self.pauseShowSaves = false -- 770
	self.titleConfirmNewGame = false -- 771
	self:resetInput() -- 772
end -- 755
function MenuRenderer.prototype.confirmUnsavedExit(self, action) -- 775
	self.unsavedExit = action -- 776
	self.unsavedExitSel = 1 -- 777
	self:resetInput() -- 778
end -- 775
function MenuRenderer.prototype.openPause(self) -- 781
	self.unsavedExit = nil -- 782
	self.pauseSelected = 0 -- 783
	self.pauseShowControls = false -- 784
	self.pauseShowSettings = false -- 785
	self.pauseShowSaves = false -- 786
	self.saveConfirmKind = "" -- 787
	self:resetInput() -- 788
end -- 781
function MenuRenderer.prototype.openEpilogue(self, ending, bothCleared) -- 791
	if ending == nil then -- 791
		ending = "lamp" -- 791
	end -- 791
	if bothCleared == nil then -- 791
		bothCleared = false -- 791
	end -- 791
	self.epilogueEnding = ending -- 792
	self.epilogueBothCleared = bothCleared -- 793
	self.epilogueSelected = 0 -- 794
	self:resetInput() -- 795
end -- 791
function MenuRenderer.prototype.openHistory(self, fromEpilogue) -- 798
	if fromEpilogue == nil then -- 798
		fromEpilogue = true -- 798
	end -- 798
	self.historyFromEpilogue = fromEpilogue -- 799
	self.historyCardIndex = 0 -- 800
	self:resetInput() -- 801
end -- 798
function MenuRenderer.prototype.triggerBack(self) -- 805
	self.queuedBack = true -- 806
end -- 805
function MenuRenderer.prototype.resetInput(self) -- 810
	self.queuedKeys = {} -- 811
	self.queuedBack = false -- 812
	self.queuedSkip = false -- 813
	self.queuedPrevTab = false -- 814
	self.queuedNextTab = false -- 815
	self.controlsTabManual = false -- 816
	self.touchPressActive = false -- 817
	self.touchMovedDist = 0 -- 818
end -- 810
function MenuRenderer.prototype.onKeyEvent(self, key) -- 822
	self.queuedSkip = true -- 823
	if key == "Up" or key == "W" then -- 823
		self.queuedKeys.up = true -- 825
	elseif key == "Down" or key == "S" then -- 825
		self.queuedKeys.down = true -- 827
	elseif key == "Left" or key == "A" then -- 827
		self.queuedKeys.left = true -- 829
	elseif key == "Right" or key == "D" then -- 829
		self.queuedKeys.right = true -- 831
	elseif key == "Return" or key == "Space" then -- 831
		self.queuedKeys.confirm = true -- 833
	elseif key == "Escape" then -- 833
		self.queuedBack = true -- 835
	elseif key == "Q" or key == "Tab" then -- 835
		self.queuedPrevTab = true -- 837
	elseif key == "E" then -- 837
		self.queuedNextTab = true -- 839
	end -- 839
end -- 822
function MenuRenderer.prototype.readFrame(self, input, scale, safe) -- 843
	local queued = self.queuedKeys -- 844
	local guarded = self.splashGuardT > 0 -- 845
	local touchMode = input:isTouchMode() -- 848
	local useUiPtr = input.uiInside or input.uiPressed or input.uiReleased -- 849
	local rawX = useUiPtr and input.uiX or input.mx -- 850
	local rawY = useUiPtr and input.uiY or input.my -- 851
	local rawDx = useUiPtr and input.uiDx or input.mdx -- 852
	local rawDy = useUiPtr and input.uiDy or input.mdy -- 853
	local ____useUiPtr_4 -- 854
	if useUiPtr then -- 854
		____useUiPtr_4 = input.uiInside -- 854
	else -- 854
		____useUiPtr_4 = input.inside -- 854
	end -- 854
	local inside = ____useUiPtr_4 -- 854
	local ptrX = rawX / scale -- 855
	local ptrY = rawY / scale -- 856
	local click = false -- 858
	local swipeLeft = false -- 859
	local swipeRight = false -- 860
	if touchMode and useUiPtr then -- 860
		if input.uiPressed then -- 860
			self.touchPressActive = true -- 864
			self.touchStartX = ptrX -- 865
			self.touchStartY = ptrY -- 866
			self.touchMovedDist = 0 -- 867
		end -- 867
		if input.uiHeld and self.touchPressActive then -- 867
			local d = math.sqrt((ptrX - self.touchStartX) * (ptrX - self.touchStartX) + (ptrY - self.touchStartY) * (ptrY - self.touchStartY)) -- 870
			if d > self.touchMovedDist then -- 870
				self.touchMovedDist = d -- 872
			end -- 872
		end -- 872
		if input.uiReleased then -- 872
			local sdx = ptrX - self.touchStartX -- 876
			local sdy = ptrY - self.touchStartY -- 877
			if self.touchPressActive and math.abs(sdx) >= 56 and math.abs(sdx) > math.abs(sdy) * 1.4 then -- 877
				swipeLeft = sdx < 0 -- 879
				swipeRight = sdx > 0 -- 880
			elseif not self.touchPressActive or self.touchMovedDist <= 26 then -- 880
				click = input.uiInside -- 882
			end -- 882
			self.touchPressActive = false -- 884
			self.touchMovedDist = 0 -- 885
		end -- 885
	else -- 885
		local ____useUiPtr_5 -- 888
		if useUiPtr then -- 888
			____useUiPtr_5 = input.uiInside and input.uiPressed -- 888
		else -- 888
			____useUiPtr_5 = input.inside and input.fire.pressed -- 888
		end -- 888
		click = ____useUiPtr_5 -- 888
	end -- 888
	local frame = { -- 891
		keys = { -- 892
			up = queued.up == true or input.navUp, -- 893
			down = queued.down == true or input.navDown, -- 894
			left = queued.left == true or input.navLeft, -- 895
			right = queued.right == true or input.navRight, -- 896
			confirm = not guarded and (queued.confirm == true or input.navConfirm) -- 897
		}, -- 897
		back = self.queuedBack or input.pause.pressed or input.navBack, -- 899
		prevTab = self.queuedPrevTab or input.navPrevTab, -- 900
		nextTab = self.queuedNextTab or input.navNextTab, -- 901
		skipInput = self.queuedSkip or input.splashSkipPressed, -- 902
		pointer = Vec2(ptrX, ptrY), -- 903
		inside = inside, -- 904
		click = not guarded and click, -- 905
		rightClick = not guarded and input.uiRightPressed, -- 906
		wheelY = input.uiWheelY, -- 907
		pointerMoved = not touchMode and inside and math.abs(rawDx) + math.abs(rawDy) >= scale, -- 908
		touchHeld = touchMode and input.uiHeld and inside, -- 909
		swipeLeft = not guarded and swipeLeft, -- 910
		swipeRight = not guarded and swipeRight, -- 911
		mode = input.inputMode, -- 912
		layout = input.gamepadLayout, -- 913
		safe = safe -- 914
	} -- 914
	self.queuedKeys = {} -- 916
	self.queuedBack = false -- 917
	self.queuedSkip = false -- 918
	self.queuedPrevTab = false -- 919
	self.queuedNextTab = false -- 920
	return frame -- 921
end -- 843
function MenuRenderer.prototype.verticalSelection(self, selected, boxes, frame, allowWheel) -- 924
	if allowWheel == nil then -- 924
		allowWheel = true -- 924
	end -- 924
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 925
	if (frame.click or frame.touchHeld) and hit >= 0 then -- 925
		return hit -- 927
	end -- 927
	if frame.keys.up or allowWheel and frame.wheelY > 0.1 then -- 927
		return (selected + #boxes - 1) % #boxes -- 930
	end -- 930
	if frame.keys.down or allowWheel and frame.wheelY < -0.1 then -- 930
		return (selected + 1) % #boxes -- 933
	end -- 933
	return frame.pointerMoved and hit >= 0 and not frame.keys.confirm and hit or selected -- 935
end -- 924
function MenuRenderer.prototype.updateAndDrawScreen(self, dt, screen, input, stage, bgDraw, bgGlow, backdropArt, uiArt, uiDraw, uiInkDraw, uiGlow, texts, w, h, uiScale, safeUi) -- 938
	if safeUi == nil then -- 938
		safeUi = ZERO_SAFE_INSETS -- 954
	end -- 954
	self.time = self.time + dt -- 956
	if self.museumLockFlash > 0 then -- 956
		self.museumLockFlash = math.max( -- 958
			0, -- 958
			self.museumLockFlash - math.min( -- 958
				0.05, -- 958
				math.max(0, dt) -- 958
			) -- 958
		) -- 958
	end -- 958
	if self.splashGuardT > 0 then -- 958
		self.splashGuardT = math.max( -- 961
			0, -- 961
			self.splashGuardT - math.min( -- 961
				0.05, -- 961
				math.max(0, dt) -- 961
			) -- 961
		) -- 961
	end -- 961
	local splashDissolving = screen == "splash" and self.splashTime >= 4.15 -- 963
	if screen ~= "splash" or splashDissolving then -- 963
		local artW = math.max(w, h * 16 / 9) -- 965
		local artH = artW * 9 / 16 -- 966
		if not backdropArt:tryPlace( -- 966
			"title_backdrop", -- 967
			"menu_landscape", -- 967
			w * 0.5, -- 967
			(h - artH) * 0.5, -- 967
			artW, -- 967
			artH -- 967
		) then -- 967
			stage:drawMenuBackdrop( -- 968
				bgDraw, -- 968
				bgGlow, -- 968
				w, -- 968
				h, -- 968
				self.time -- 968
			) -- 968
		end -- 968
	end -- 968
	local frame = self:readFrame(input, uiScale, safeUi) -- 972
	w = w / uiScale -- 973
	h = h / uiScale -- 974
	if screen == "splash" then -- 974
		return self:drawSplash( -- 977
			dt, -- 977
			frame, -- 977
			uiDraw, -- 977
			uiArt, -- 977
			texts, -- 977
			w, -- 977
			h -- 977
		) -- 977
	end -- 977
	if screen == "title" then -- 977
		return self:drawTitle( -- 980
			frame, -- 980
			uiDraw, -- 980
			uiInkDraw, -- 980
			uiArt, -- 980
			uiGlow, -- 980
			texts, -- 980
			w, -- 980
			h -- 980
		) -- 980
	end -- 980
	if screen == "chapters" then -- 980
		if self.unsavedExit ~= nil then -- 980
			return self:drawUnsavedExit( -- 984
				self.unsavedExit, -- 984
				frame, -- 984
				uiDraw, -- 984
				uiInkDraw, -- 984
				uiArt, -- 984
				texts, -- 984
				w, -- 984
				h -- 984
			) -- 984
		end -- 984
		return self:drawChapters( -- 986
			frame, -- 986
			uiDraw, -- 986
			uiInkDraw, -- 986
			uiArt, -- 986
			uiGlow, -- 986
			texts, -- 986
			w, -- 986
			h -- 986
		) -- 986
	end -- 986
	if screen == "saves" then -- 986
		return self:drawSavesPanel( -- 989
			frame, -- 989
			uiDraw, -- 989
			uiInkDraw, -- 989
			uiArt, -- 989
			uiGlow, -- 989
			texts, -- 989
			w, -- 989
			h, -- 989
			false, -- 989
			false -- 989
		) -- 989
	end -- 989
	if screen == "settings" then -- 989
		if self:drawPauseSettings( -- 989
			frame, -- 992
			input, -- 992
			uiDraw, -- 992
			uiInkDraw, -- 992
			uiArt, -- 992
			uiGlow, -- 992
			texts, -- 992
			w, -- 992
			h -- 992
		) then -- 992
			return {type = "backTitle"} -- 993
		end -- 993
		return {type = "none"} -- 995
	end -- 995
	if screen == "epilogue" then -- 995
		return self:drawEpilogue( -- 998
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
	if screen == "history" then -- 998
		return self:drawHistory( -- 1001
			frame, -- 1001
			uiDraw, -- 1001
			uiInkDraw, -- 1001
			uiArt, -- 1001
			uiGlow, -- 1001
			texts, -- 1001
			w, -- 1001
			h -- 1001
		) -- 1001
	end -- 1001
	return self:drawControls( -- 1003
		frame, -- 1003
		uiDraw, -- 1003
		uiInkDraw, -- 1003
		uiArt, -- 1003
		uiGlow, -- 1003
		texts, -- 1003
		w, -- 1003
		h -- 1003
	) -- 1003
end -- 938
function MenuRenderer.prototype.drawSplash(self, dt, frame, uiDraw, uiArt, texts, w, h) -- 1012
	local safeDt = math.min( -- 1021
		0.1, -- 1021
		math.max(0, dt) -- 1021
	) -- 1021
	self.splashTime = self.splashTime + safeDt -- 1022
	local t = self.splashTime -- 1023
	local wantSkip = t >= 0.25 and (frame.skipInput or frame.click or frame.keys.confirm or frame.back) -- 1025
	if wantSkip or t >= 4.65 then -- 1025
		self.splashTime = 0 -- 1027
		if wantSkip then -- 1027
			self.splashGuardT = 0.18 -- 1029
		end -- 1029
		return {type = "splashDone"} -- 1031
	end -- 1031
	local fadeOutCurtain = t >= 4.2 and math.max(0, 1 - (t - 4.2) / 0.45) or 1 -- 1034
	local bgR = t < 2.2 and 13 or 11 -- 1035
	local bgG = t < 2.2 and 16 or 13 -- 1036
	local bgB = t < 2.2 and 24 or 19 -- 1037
	uiDraw:drawRect( -- 1038
		Rect(0, 0, w, h), -- 1038
		Color( -- 1038
			bgR, -- 1038
			bgG, -- 1038
			bgB, -- 1038
			math.floor(255 * fadeOutCurtain + 0.5) -- 1038
		) -- 1038
	) -- 1038
	local function smoothEnvelope(localT, fadeIn, holdEnd, endT) -- 1040
		if localT <= 0 or localT >= endT then -- 1040
			return 0 -- 1041
		end -- 1041
		if localT < fadeIn then -- 1041
			local u = localT / fadeIn -- 1043
			return u * u * (3 - 2 * u) -- 1044
		end -- 1044
		if localT <= holdEnd then -- 1044
			return 1 -- 1046
		end -- 1046
		local u = (localT - holdEnd) / math.max(0.01, endT - holdEnd) -- 1047
		return 1 - u * u * (3 - 2 * u) -- 1048
	end -- 1040
	if t < 2.2 then -- 1040
		local alpha = smoothEnvelope(t, 0.42, 1.72, 2.2) -- 1052
		local scaleBreath = 0.985 + 0.03 * (t / 2.2) -- 1053
		local logoH = math.min(384, h * 0.54) * scaleBreath -- 1054
		if not uiArt:tryPlace( -- 1054
			"brand_team_logo", -- 1055
			"splash_team_logo", -- 1055
			w * 0.5, -- 1055
			h * 0.54, -- 1055
			logoH * 2, -- 1055
			logoH, -- 1055
			{opacity = alpha, layer = 2} -- 1055
		) then -- 1055
			texts:put( -- 1056
				"banner", -- 1056
				"OUTSIDER", -- 1056
				w * 0.5, -- 1056
				h * 0.52, -- 1056
				toColor(PALETTE.textBright), -- 1056
				0.5, -- 1056
				0.5, -- 1056
				"Center", -- 1056
				6, -- 1056
				alpha, -- 1056
				0 -- 1056
			) -- 1056
		end -- 1056
		texts:put( -- 1058
			"xs", -- 1058
			"Powered by Dora SSR", -- 1058
			w * 0.5, -- 1058
			58 + frame.safe.bottom * 0.4, -- 1058
			toColor(PALETTE.textDim), -- 1058
			0.5, -- 1058
			0.5, -- 1058
			"Center", -- 1058
			1.8, -- 1058
			alpha * 0.62, -- 1058
			0 -- 1058
		) -- 1058
	elseif t < 4.25 then -- 1058
		local localT = t - 2.2 -- 1060
		local alpha = smoothEnvelope(localT, 0.45, 1.6, 2.05) -- 1061
		local sway = math.sin(localT * 1.1) * 8 -- 1062
		drawMistCurve( -- 1063
			uiArt, -- 1063
			"splash_game_mist", -- 1063
			w * 0.5 + sway, -- 1063
			h * 0.46, -- 1063
			560, -- 1063
			110, -- 1063
			PALETTE.jadeMist, -- 1063
			0.16 * alpha, -- 1063
			1 -- 1063
		) -- 1063
		local scaleBreath = 0.985 + 0.028 * (localT / 2.05) -- 1064
		local logoH = math.min(310, h * 0.44) * scaleBreath -- 1065
		if not uiArt:tryPlace( -- 1065
			"brand_game_logo_h", -- 1066
			"splash_game_logo", -- 1066
			w * 0.5, -- 1066
			h * 0.52, -- 1066
			logoH * 2.4, -- 1066
			logoH, -- 1066
			{opacity = alpha, layer = 2} -- 1066
		) then -- 1066
			texts:put( -- 1067
				"title", -- 1067
				"向西守望", -- 1067
				w * 0.5, -- 1067
				h * 0.52, -- 1067
				toColor(PALETTE.textBright), -- 1067
				0.5, -- 1067
				0.5, -- 1067
				"Center", -- 1067
				8, -- 1067
				alpha, -- 1067
				0 -- 1067
			) -- 1067
		end -- 1067
	end -- 1067
	if t >= 0.35 and t < 4.15 then -- 1067
		local hintA = math.min(1, (t - 0.35) / 0.35) * 0.52 -- 1072
		local skipText = getActiveTarget():splashSkipHint(frame.mode, frame.layout) -- 1073
		texts:put( -- 1074
			"xs", -- 1074
			skipText, -- 1074
			w - 48 - frame.safe.right * 0.6, -- 1074
			36 + frame.safe.bottom * 0.4, -- 1074
			toColor(PALETTE.textDim), -- 1074
			1, -- 1074
			0.5, -- 1074
			"Right", -- 1074
			1.4, -- 1074
			hintA, -- 1074
			0 -- 1074
		) -- 1074
	end -- 1074
	return {type = "none"} -- 1077
end -- 1012
function MenuRenderer.prototype.drawTitle(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1080
	fillHGradRect( -- 1090
		uiDraw, -- 1090
		0, -- 1090
		0, -- 1090
		w * 0.22 + frame.safe.left * 0.5, -- 1090
		h, -- 1090
		Color(9, 11, 18, 192), -- 1090
		Color(9, 11, 18, 116) -- 1090
	) -- 1090
	fillHGradRect( -- 1091
		uiDraw, -- 1091
		w * 0.22 + frame.safe.left * 0.5, -- 1091
		0, -- 1091
		w * 0.28, -- 1091
		h, -- 1091
		Color(9, 11, 18, 116), -- 1091
		Color(9, 11, 18, 0) -- 1091
	) -- 1091
	fillVGradRect( -- 1092
		uiDraw, -- 1092
		0, -- 1092
		0, -- 1092
		w, -- 1092
		78, -- 1092
		Color(8, 10, 16, 138), -- 1092
		Color(8, 10, 16, 0) -- 1092
	) -- 1092
	local extraH = math.max(0, h - 720) -- 1094
	local titleX = 148 + frame.safe.left * 0.6 -- 1095
	local topY = h - 104 - frame.safe.top * 0.4 -- 1096
	local charStep = 66 -- 1097
	local sway = math.sin(self.time * 0.7) * 5 -- 1098
	drawMistCurve( -- 1099
		uiArt, -- 1099
		"title_mist_wisp", -- 1099
		titleX + 86 + sway, -- 1099
		topY - 122, -- 1099
		340, -- 1099
		82, -- 1099
		PALETTE.jadeMist, -- 1099
		0.2, -- 1099
		-1 -- 1099
	) -- 1099
	uiArt:tryPlace( -- 1100
		"ink_petal_mist", -- 1100
		"title_petals", -- 1100
		titleX + 12, -- 1100
		topY - 102, -- 1100
		230, -- 1100
		210, -- 1100
		{ -- 1100
			color = toColor(PALETTE.inkMist), -- 1101
			opacity = 0.4, -- 1101
			layer = -1 -- 1101
		} -- 1101
	) -- 1101
	local placedBrandTitle = uiArt:tryPlace( -- 1105
		"brand_game_logo_v", -- 1105
		"title_brand_v", -- 1105
		titleX + 22, -- 1105
		topY - 106, -- 1105
		240, -- 1105
		304, -- 1105
		{opacity = 0.98, layer = 3} -- 1105
	) -- 1105
	if not placedBrandTitle then -- 1105
		uiArt:tryPlace( -- 1109
			"ink_vstream", -- 1109
			"title_vstream", -- 1109
			titleX - 48, -- 1109
			topY - 100, -- 1109
			34, -- 1109
			290, -- 1109
			{ -- 1109
				color = toColor(PALETTE.silkDim), -- 1110
				opacity = 0.48, -- 1110
				layer = 1 -- 1110
			} -- 1110
		) -- 1110
		local c = 0 -- 1112
		do -- 1112
			c = 0 -- 1113
			while c < #VERTICAL_TITLE do -- 1113
				texts:put( -- 1114
					"title", -- 1115
					VERTICAL_TITLE[c + 1], -- 1116
					titleX, -- 1117
					topY - c * charStep, -- 1118
					toColor(PALETTE.textBright), -- 1119
					0.5, -- 1120
					0.5, -- 1121
					"Center", -- 1122
					0, -- 1123
					0.98, -- 1124
					0.1, -- 1125
					Color(8, 10, 16, 210) -- 1126
				) -- 1126
				c = c + 1 -- 1113
			end -- 1113
		end -- 1113
		drawLoneSeal( -- 1129
			uiInkDraw, -- 1130
			uiArt, -- 1131
			texts, -- 1132
			"title_lone_seal", -- 1133
			titleX + 46, -- 1134
			topY - 3 * charStep + 8, -- 1135
			26, -- 1136
			52, -- 1137
			"守", -- 1138
			"望", -- 1139
			PALETTE.sealRed, -- 1140
			PALETTE.sealText, -- 1141
			0.94, -- 1142
			4 -- 1143
		) -- 1143
	end -- 1143
	local colRightX = placedBrandTitle and titleX + 190 or titleX + 132 -- 1148
	local colLeftX = placedBrandTitle and titleX + 160 or titleX + 102 -- 1149
	local poemStep = 22 -- 1150
	local p = 0 -- 1151
	do -- 1151
		p = 0 -- 1152
		while p < #EPIGRAPH_RIGHT do -- 1152
			local ch = EPIGRAPH_RIGHT[p + 1] -- 1153
			if ch ~= "" then -- 1153
				texts:put( -- 1155
					"xs", -- 1155
					ch, -- 1155
					colRightX, -- 1155
					topY - 22 - p * poemStep, -- 1155
					toColor(PALETTE.textMid), -- 1155
					0.5, -- 1155
					0.5, -- 1155
					"Center", -- 1155
					0, -- 1155
					0.86, -- 1155
					0.08 -- 1155
				) -- 1155
			end -- 1155
			p = p + 1 -- 1152
		end -- 1152
	end -- 1152
	do -- 1152
		p = 0 -- 1158
		while p < #EPIGRAPH_LEFT do -- 1158
			texts:put( -- 1159
				"xs", -- 1159
				EPIGRAPH_LEFT[p + 1], -- 1159
				colLeftX, -- 1159
				topY - 68 - p * poemStep, -- 1159
				toColor(PALETTE.amberCore), -- 1159
				0.5, -- 1159
				0.5, -- 1159
				"Center", -- 1159
				0, -- 1159
				0.9, -- 1159
				0.08 -- 1159
			) -- 1159
			p = p + 1 -- 1158
		end -- 1158
	end -- 1158
	local baseItems = canQuitApp() and TITLE_ITEMS or __TS__ArrayFilter( -- 1163
		TITLE_ITEMS, -- 1165
		function(____, it) return it.id ~= "quit" end -- 1165
	) -- 1165
	local items = self.hasSession and ({ -- 1166
		{id = "continue", zh = "继续游戏"}, -- 1167
		table.unpack(baseItems) -- 1167
	}) or baseItems -- 1167
	if self.selected >= #items then -- 1167
		self.selected = 0 -- 1170
	end -- 1170
	local denseTitle = #items >= 6 -- 1172
	local veryDenseTitle = #items >= 7 -- 1173
	local menuX = 112 + frame.safe.left * 0.6 -- 1174
	local btnW = 280 -- 1175
	local btnH = veryDenseTitle and 34 or (denseTitle and 36 or (frame.mode == "touch" and 44 or 40)) -- 1176
	local gap = veryDenseTitle and 5 or (denseTitle and 5 or 8) -- 1177
	local startY = (veryDenseTitle and 306 or (denseTitle and 274 or 268)) + extraH * 0.35 -- 1178
	local boxes = {} -- 1179
	local i = 0 -- 1180
	do -- 1180
		i = 0 -- 1181
		while i < #items do -- 1181
			boxes[#boxes + 1] = Rect(menuX - 10, startY - i * (btnH + gap), btnW + 10, btnH) -- 1182
			i = i + 1 -- 1181
		end -- 1181
	end -- 1181
	if not self.titleConfirmNewGame then -- 1181
		local prevTitleSel = self.selected -- 1186
		self.selected = self:verticalSelection(self.selected, boxes, frame) -- 1187
		if self.selected ~= prevTitleSel then -- 1187
			self:emitSound("hover") -- 1189
		end -- 1189
	end -- 1189
	do -- 1189
		i = 0 -- 1193
		while i < #items do -- 1193
			local by = boxes[i + 1].y -- 1194
			local active = not self.titleConfirmNewGame and self.selected == i -- 1195
			local cy = by + btnH * 0.5 -- 1196
			local shiftX = active and 10 or 0 -- 1197
			if active then -- 1197
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1200
				drawSilkRibbon( -- 1201
					uiDraw, -- 1201
					uiArt, -- 1201
					"title_rib_red_" .. tostring(i), -- 1201
					menuX + 124, -- 1201
					cy, -- 1201
					290, -- 1201
					btnH, -- 1201
					PALETTE.rougeSoft, -- 1201
					0.52 * breathe, -- 1201
					0 -- 1201
				) -- 1201
				drawHairline( -- 1202
					uiInkDraw, -- 1202
					uiArt, -- 1202
					"title_rib_line_" .. tostring(i), -- 1202
					menuX + 114, -- 1202
					by + 4, -- 1202
					230, -- 1202
					PALETTE.silkLine, -- 1202
					0.42 * breathe, -- 1202
					false, -- 1202
					2 -- 1202
				) -- 1202
				drawBlossomDot( -- 1203
					uiInkDraw, -- 1203
					uiArt, -- 1203
					"title_dot_" .. tostring(i), -- 1203
					menuX + 14, -- 1203
					cy, -- 1203
					15, -- 1203
					PALETTE.rouge, -- 1203
					0.96, -- 1203
					4 -- 1203
				) -- 1203
				fillRadialGlow( -- 1204
					uiGlow, -- 1204
					menuX + 14, -- 1204
					cy, -- 1204
					22, -- 1204
					16, -- 1204
					toColor(PALETTE.rouge, 28 * breathe), -- 1204
					Color(182, 58, 56, 0), -- 1204
					10 -- 1204
				) -- 1204
			else -- 1204
				drawBlossomDot( -- 1206
					uiInkDraw, -- 1206
					uiArt, -- 1206
					"title_dot_" .. tostring(i), -- 1206
					menuX + 14, -- 1206
					cy, -- 1206
					8, -- 1206
					PALETTE.silkDim, -- 1206
					0.4, -- 1206
					3 -- 1206
				) -- 1206
			end -- 1206
			texts:put( -- 1209
				veryDenseTitle and "sm" or "md", -- 1210
				items[i + 1].zh, -- 1211
				menuX + 34 + shiftX, -- 1212
				cy, -- 1213
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1214
				0, -- 1215
				0.5, -- 1216
				"Left", -- 1217
				active and 4 or 2.6, -- 1218
				active and 1 or 0.88, -- 1219
				0.1 -- 1220
			) -- 1220
			if items[i + 1].id == "continue" and self.sessionLabel ~= "" then -- 1220
				texts:put( -- 1223
					"xs", -- 1224
					"· " .. self.sessionLabel, -- 1225
					menuX + 168 + shiftX, -- 1226
					cy, -- 1227
					toColor(active and PALETTE.amberCore or PALETTE.textDim), -- 1228
					0, -- 1229
					0.5, -- 1230
					"Left", -- 1231
					1.2, -- 1232
					active and 0.92 or 0.72, -- 1233
					0.08 -- 1234
				) -- 1234
			end -- 1234
			i = i + 1 -- 1193
		end -- 1193
	end -- 1193
	local titleHint = getActiveTarget():titleFooterHint(frame.mode, frame.layout) -- 1239
	texts:put( -- 1240
		"xs", -- 1240
		titleHint, -- 1240
		menuX + 12, -- 1240
		34 + frame.safe.bottom * 0.45, -- 1240
		toColor(PALETTE.textDim), -- 1240
		0, -- 1240
		0.5, -- 1240
		"Left", -- 1240
		1.4, -- 1240
		0.88, -- 1240
		0.08 -- 1240
	) -- 1240
	local badgeRight = w - frame.safe.right * 0.5 -- 1243
	local badgeY = 42 + frame.safe.bottom * 0.4 -- 1244
	fillHGradRect( -- 1245
		uiDraw, -- 1245
		badgeRight - 270, -- 1245
		0, -- 1245
		270 + frame.safe.right * 0.5, -- 1245
		86, -- 1245
		Color(8, 10, 16, 0), -- 1245
		Color(8, 10, 16, 204) -- 1245
	) -- 1245
	uiArt:tryPlace( -- 1246
		"brand_team_badge", -- 1246
		"title_team_badge", -- 1246
		badgeRight - 118, -- 1246
		badgeY, -- 1246
		168, -- 1246
		54, -- 1246
		{opacity = 0.95, layer = 3} -- 1246
	) -- 1246
	if self.titleConfirmNewGame then -- 1246
		local dlgRes = self:drawConfirmDialog( -- 1251
			frame, -- 1252
			uiDraw, -- 1253
			uiInkDraw, -- 1254
			uiArt, -- 1255
			texts, -- 1256
			w, -- 1257
			h, -- 1258
			"开启新旅程", -- 1259
			"当前已有自动存档，开始新游戏将覆盖自动存档（手动槽位保留）。", -- 1260
			"确认开始", -- 1261
			"取消返回", -- 1262
			self.titleConfirmSel, -- 1263
			function(sel) -- 1264
				self.titleConfirmSel = sel -- 1265
			end -- 1264
		) -- 1264
		if dlgRes == "confirm" then -- 1264
			self.titleConfirmNewGame = false -- 1269
			self:emitSound("start") -- 1270
			self:resetInput() -- 1271
			return {type = "start"} -- 1272
		end -- 1272
		if dlgRes == "cancel" then -- 1272
			self.titleConfirmNewGame = false -- 1275
			self:emitSound("back") -- 1276
			self:resetInput() -- 1277
		end -- 1277
		return {type = "none"} -- 1279
	end -- 1279
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 1282
	if hit >= 0 or frame.keys.confirm then -- 1282
		local idx = hit >= 0 and hit or self.selected -- 1284
		local id = items[idx + 1].id -- 1285
		if id == "continue" then -- 1285
			self:emitSound("start") -- 1286
			return {type = "continue"} -- 1286
		end -- 1286
		if id == "start" then -- 1286
			if self.hasSession or #self.saveSlots > 0 and self.saveSlots[1].status ~= "missing" then -- 1286
				self.titleConfirmNewGame = true -- 1289
				self.titleConfirmSel = 1 -- 1290
				self:emitSound("confirm") -- 1291
				self:resetInput() -- 1292
				return {type = "none"} -- 1293
			end -- 1293
			self:emitSound("start") -- 1295
			return {type = "start"} -- 1296
		end -- 1296
		if id == "chapters" then -- 1296
			self:emitSound("confirm") -- 1298
			return {type = "openChapters"} -- 1298
		end -- 1298
		if id == "saves" then -- 1298
			self:openSaves(false) -- 1300
			self:emitSound("confirm") -- 1301
			return {type = "openSaves"} -- 1302
		end -- 1302
		if id == "settings" then -- 1302
			self:openSettings() -- 1305
			self:emitSound("confirm") -- 1306
			return {type = "openSettings"} -- 1307
		end -- 1307
		if id == "quit" then -- 1307
			self:emitSound("back") -- 1309
			return {type = "quit"} -- 1309
		end -- 1309
		self:emitSound("confirm") -- 1310
		return {type = "openControls"} -- 1311
	end -- 1311
	return {type = "none"} -- 1313
end -- 1080
function MenuRenderer.prototype.drawConfirmDialog(self, frame, uiDraw, uiInkDraw, uiArt, texts, w, h, heading, message, confirmLabel, cancelLabel, selected, setSelected) -- 1317
	if frame.back or frame.rightClick then -- 1317
		return "cancel" -- 1333
	end -- 1333
	local dlgW = math.min(540, w - 120) -- 1335
	local dlgH = 224 -- 1336
	local dlgX = (w - dlgW) * 0.5 -- 1337
	local dlgY = (h - dlgH) * 0.5 -- 1338
	local btnW = 166 -- 1339
	local btnH = 40 -- 1340
	local btnGap = 28 -- 1341
	local btnY = dlgY + 28 -- 1342
	local btn0X = w * 0.5 - btnW - btnGap * 0.5 -- 1343
	local btn1X = w * 0.5 + btnGap * 0.5 -- 1344
	local boxes = { -- 1345
		Rect(btn0X, btnY, btnW, btnH), -- 1345
		Rect(btn1X, btnY, btnW, btnH) -- 1345
	} -- 1345
	local hit = hitIndex(boxes, frame.pointer, frame.inside) -- 1347
	local cur = selected -- 1348
	if frame.click and hit >= 0 then -- 1348
		cur = hit -- 1350
	elseif frame.keys.left or frame.keys.up then -- 1350
		cur = 0 -- 1352
	elseif frame.keys.right or frame.keys.down then -- 1352
		cur = 1 -- 1354
	elseif frame.pointerMoved and hit >= 0 and not frame.keys.confirm then -- 1354
		cur = hit -- 1356
	end -- 1356
	if cur ~= selected then -- 1356
		setSelected(cur) -- 1359
		self:emitSound("hover") -- 1360
	end -- 1360
	uiDraw:drawRect( -- 1363
		Rect(0, 0, w, h), -- 1363
		Color(6, 8, 14, 186) -- 1363
	) -- 1363
	uiDraw:drawRect( -- 1364
		Rect(dlgX, dlgY, dlgW, dlgH), -- 1364
		Color(14, 17, 26, 244) -- 1364
	) -- 1364
	drawFiligreeCorners( -- 1365
		uiInkDraw, -- 1365
		uiArt, -- 1365
		"confirm_dlg_frame", -- 1365
		dlgX, -- 1365
		dlgY, -- 1365
		dlgW, -- 1365
		dlgH, -- 1365
		PALETTE.silkLine, -- 1365
		0.85, -- 1365
		28, -- 1365
		true, -- 1365
		5 -- 1365
	) -- 1365
	texts:put( -- 1366
		"lg", -- 1366
		heading, -- 1366
		w * 0.5, -- 1366
		dlgY + dlgH - 44, -- 1366
		toColor(PALETTE.textBright), -- 1366
		0.5, -- 1366
		0.5, -- 1366
		"Center", -- 1366
		3, -- 1366
		0.98, -- 1366
		0.1 -- 1366
	) -- 1366
	drawHairline( -- 1367
		uiInkDraw, -- 1367
		uiArt, -- 1367
		"confirm_dlg_div", -- 1367
		w * 0.5, -- 1367
		dlgY + dlgH - 72, -- 1367
		dlgW - 84, -- 1367
		PALETTE.silkDim, -- 1367
		0.56, -- 1367
		true, -- 1367
		4 -- 1367
	) -- 1367
	texts:put( -- 1368
		"sm", -- 1368
		message, -- 1368
		w * 0.5, -- 1368
		dlgY + dlgH - 110, -- 1368
		toColor(PALETTE.textMid), -- 1368
		0.5, -- 1368
		0.5, -- 1368
		"Center", -- 1368
		0.8, -- 1368
		0.94, -- 1368
		0.08 -- 1368
	) -- 1368
	local labels = {confirmLabel, cancelLabel} -- 1370
	local bi = 0 -- 1371
	do -- 1371
		bi = 0 -- 1372
		while bi < 2 do -- 1372
			local bx = boxes[bi + 1] -- 1373
			local isSel = cur == bi -- 1374
			local fillCol = isSel and (bi == 0 and toColor(PALETTE.rougeSoft, 185) or Color(32, 40, 56, 215)) or Color(18, 22, 32, 165) -- 1375
			local borderCol = isSel and (bi == 0 and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1378
			uiInkDraw:drawRect( -- 1381
				bx, -- 1381
				fillCol, -- 1381
				1.1, -- 1381
				toColor(borderCol, isSel and 235 or 145) -- 1381
			) -- 1381
			texts:put( -- 1382
				"sm", -- 1383
				labels[bi + 1], -- 1384
				bx.x + bx.width * 0.5, -- 1385
				bx.y + bx.height * 0.5, -- 1386
				toColor(isSel and PALETTE.textBright or PALETTE.textMid), -- 1387
				0.5, -- 1388
				0.5, -- 1389
				"Center", -- 1390
				2, -- 1391
				isSel and 1 or 0.84, -- 1392
				0.08 -- 1393
			) -- 1393
			bi = bi + 1 -- 1372
		end -- 1372
	end -- 1372
	if frame.click and hit >= 0 or frame.keys.confirm then -- 1372
		return cur == 0 and "confirm" or "cancel" -- 1398
	end -- 1398
	return "none" -- 1400
end -- 1317
function MenuRenderer.prototype.drawUnsavedExit(self, action, frame, uiDraw, uiInkDraw, uiArt, texts, w, h) -- 1403
	local label = "仍要返回标题" -- 1407
	if action.type == "quit" then -- 1407
		label = "仍要退出" -- 1408
	end -- 1408
	if action.type == "jump" then -- 1408
		label = "仍要进入章节" -- 1409
	end -- 1409
	local decision = self:drawConfirmDialog( -- 1410
		frame, -- 1411
		uiDraw, -- 1411
		uiInkDraw, -- 1411
		uiArt, -- 1411
		texts, -- 1411
		w, -- 1411
		h, -- 1411
		"自动存档失败", -- 1412
		"现在离开会丢失上次存档后的进度。", -- 1412
		label, -- 1412
		"留在游戏", -- 1412
		self.unsavedExitSel, -- 1413
		function(sel) -- 1413
			self.unsavedExitSel = sel -- 1413
		end -- 1413
	) -- 1413
	if decision ~= "none" then -- 1413
		self.unsavedExit = nil -- 1416
		self:emitSound(decision == "confirm" and "confirm" or "back") -- 1417
		self:resetInput() -- 1418
	end -- 1418
	return decision == "confirm" and __TS__ObjectAssign({}, action, {discardUnsaved = true}) or ({type = "none"}) -- 1420
end -- 1403
function MenuRenderer.prototype.drawSavesPanel(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, fromPause, canSave) -- 1424
	local backAction = {type = fromPause and "backPause" or "backTitle"} -- 1436
	if #self.saveSlots == 0 then -- 1436
		self:refreshSaveSlots() -- 1438
	end -- 1438
	local slots = self.saveSlots -- 1440
	if self.saveSelected >= #slots then -- 1440
		self.saveSelected = 0 -- 1442
	end -- 1442
	if self.saveConfirmKind == "" and (frame.back or frame.rightClick) then -- 1442
		self:emitSound("back") -- 1446
		return backAction -- 1447
	end -- 1447
	uiDraw:drawRect( -- 1450
		Rect(0, 0, w, h), -- 1450
		Color(10, 12, 19, 208) -- 1450
	) -- 1450
	local target = getActiveTarget() -- 1452
	local ____opt_6 = getReleaseConfig() -- 1452
	local isPortableSave = (____opt_6 and ____opt_6.saveLayout) == "portable" -- 1453
	local marginX = math.max( -- 1454
		96, -- 1454
		56 + math.max(frame.safe.left, frame.safe.right) -- 1454
	) -- 1454
	local topHeadY = h - 58 - frame.safe.top * 0.35 -- 1455
	texts:put( -- 1456
		"lg", -- 1456
		fromPause and "存取档案" or "读取存档", -- 1456
		marginX, -- 1456
		topHeadY, -- 1456
		toColor(PALETTE.textBright), -- 1456
		0, -- 1456
		0.5, -- 1456
		"Left", -- 1456
		4, -- 1456
		0.98, -- 1456
		0.1 -- 1456
	) -- 1456
	local subDesc = fromPause and (canSave and "自动存档随进度更新 · 可存入或读取三处手动槽位" or "当前段落仅可读取或清理已有存档") or (isPortableSave and "便携目录 saves/ · 支持自动存档与三处独立槽位" or "本机存档 · 支持自动存档与三处独立槽位") -- 1457
	texts:put( -- 1462
		"xs", -- 1462
		subDesc, -- 1462
		marginX + 168, -- 1462
		topHeadY - 2, -- 1462
		toColor(PALETTE.amberCore), -- 1462
		0, -- 1462
		0.5, -- 1462
		"Left", -- 1462
		1.2, -- 1462
		0.86, -- 1462
		0.08 -- 1462
	) -- 1462
	drawHairline( -- 1463
		uiInkDraw, -- 1463
		uiArt, -- 1463
		"saves_top_line", -- 1463
		w * 0.5, -- 1463
		topHeadY - 30, -- 1463
		w - marginX * 2, -- 1463
		PALETTE.silkDim, -- 1463
		0.6, -- 1463
		true, -- 1463
		2 -- 1463
	) -- 1463
	local panelW = math.min(880, w - marginX * 2) -- 1465
	local panelX = (w - panelW) * 0.5 -- 1466
	local cardH = 92 -- 1467
	local cardGap = 16 -- 1468
	local firstTop = topHeadY - 58 -- 1469
	local cardBoxes = {} -- 1470
	local i = 0 -- 1471
	do -- 1471
		i = 0 -- 1472
		while i < #slots do -- 1472
			local cyBottom = firstTop - (i + 1) * cardH - i * cardGap -- 1473
			cardBoxes[#cardBoxes + 1] = Rect(panelX, cyBottom, panelW, cardH) -- 1474
			i = i + 1 -- 1472
		end -- 1472
	end -- 1472
	local function actionsForSlot(slot) -- 1477
		local acts = {} -- 1478
		if fromPause and canSave and slot.id ~= "auto" and slot.status ~= "unsupported" then -- 1478
			acts[#acts + 1] = {id = "save", zh = slot.status ~= "missing" and "覆盖保存" or "存入此档"} -- 1480
		end -- 1480
		if slot.exists then -- 1480
			acts[#acts + 1] = {id = "load", zh = "读取"} -- 1483
		end -- 1483
		if slot.status ~= "missing" then -- 1483
			acts[#acts + 1] = {id = "delete", zh = "删除"} -- 1486
		end -- 1486
		return acts -- 1488
	end -- 1477
	if self.saveConfirmKind == "" then -- 1477
		local prevSel = self.saveSelected -- 1492
		self.saveSelected = self:verticalSelection(self.saveSelected, cardBoxes, frame) -- 1493
		if self.saveSelected ~= prevSel then -- 1493
			self.saveActionSelected = 0 -- 1495
			self:emitSound("hover") -- 1496
		end -- 1496
	end -- 1496
	local function slotTitleOf(id) -- 1500
		if id == "auto" then -- 1500
			return "自动存档" -- 1501
		end -- 1501
		if id == 1 then -- 1501
			return "档案一" -- 1502
		end -- 1502
		if id == 2 then -- 1502
			return "档案二" -- 1503
		end -- 1503
		return "档案三" -- 1504
	end -- 1500
	local activeActionBoxes = {} -- 1507
	local activeActions = {} -- 1508
	do -- 1508
		i = 0 -- 1510
		while i < #slots do -- 1510
			local slot = slots[i + 1] -- 1511
			local box = cardBoxes[i + 1] -- 1512
			local active = self.saveSelected == i and self.saveConfirmKind == "" -- 1513
			local acts = actionsForSlot(slot) -- 1514
			if self.saveSelected == i then -- 1514
				activeActions = acts -- 1516
				if self.saveActionSelected >= #acts then -- 1516
					self.saveActionSelected = 0 -- 1518
				end -- 1518
			end -- 1518
			local cardBg = active and Color(22, 26, 38, 224) or Color(13, 16, 24, 182) -- 1522
			local cardBorder = active and PALETTE.rouge or PALETTE.silkDim -- 1523
			uiInkDraw:drawRect( -- 1524
				box, -- 1524
				cardBg, -- 1524
				active and 1.3 or 0.8, -- 1524
				toColor(cardBorder, active and 225 or 120) -- 1524
			) -- 1524
			if active then -- 1524
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.2) -- 1526
				drawSilkRibbon( -- 1527
					uiDraw, -- 1527
					uiArt, -- 1527
					"save_rib_" .. tostring(i), -- 1527
					panelX + panelW * 0.5, -- 1527
					box.y + box.height * 0.5, -- 1527
					panelW + 10, -- 1527
					box.height - 6, -- 1527
					PALETTE.rougeSoft, -- 1527
					0.24 * breathe, -- 1527
					0 -- 1527
				) -- 1527
				drawBlossomDot( -- 1528
					uiInkDraw, -- 1528
					uiArt, -- 1528
					"save_dot_" .. tostring(i), -- 1528
					box.x + 22, -- 1528
					box.y + box.height - 28, -- 1528
					13, -- 1528
					PALETTE.rouge, -- 1528
					0.96, -- 1528
					4 -- 1528
				) -- 1528
				fillRadialGlow( -- 1529
					uiGlow, -- 1529
					box.x + 22, -- 1529
					box.y + box.height - 28, -- 1529
					18, -- 1529
					14, -- 1529
					toColor(PALETTE.rouge, 24 * breathe), -- 1529
					Color(182, 58, 56, 0), -- 1529
					10 -- 1529
				) -- 1529
			else -- 1529
				drawBlossomDot( -- 1531
					uiInkDraw, -- 1531
					uiArt, -- 1531
					"save_dot_" .. tostring(i), -- 1531
					box.x + 22, -- 1531
					box.y + box.height - 28, -- 1531
					7, -- 1531
					PALETTE.silkDim, -- 1531
					0.48, -- 1531
					3 -- 1531
				) -- 1531
			end -- 1531
			local titleX = box.x + 44 -- 1534
			local titleY = box.y + box.height - 28 -- 1535
			texts:put( -- 1536
				"md", -- 1536
				slotTitleOf(slot.id), -- 1536
				titleX, -- 1536
				titleY, -- 1536
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 1536
				0, -- 1536
				0.5, -- 1536
				"Left", -- 1536
				2.2, -- 1536
				active and 1 or 0.88, -- 1536
				0.08 -- 1536
			) -- 1536
			if slot.exists then -- 1536
				local rt = themeOf(slot.roomKey) -- 1539
				local routeZh = slot.route == "soldier" and "周戍线" or (slot.route == "child" and "小满线" or "序章") -- 1540
				local chapTag = (rt.shortNameZh .. " · ") .. routeZh -- 1541
				texts:put( -- 1542
					"sm", -- 1542
					chapTag, -- 1542
					titleX + 118, -- 1542
					titleY, -- 1542
					toColor(slot.route == "soldier" and PALETTE.cyanCore or PALETTE.amberCore), -- 1542
					0, -- 1542
					0.5, -- 1542
					"Left", -- 1542
					1.4, -- 1542
					0.94, -- 1542
					0.08 -- 1542
				) -- 1542
				local parts = {} -- 1544
				parts[#parts + 1] = (("血量 " .. tostring(slot.hp)) .. "/") .. tostring(slot.maxHp) -- 1545
				local dur = formatPlayDuration(slot.playSeconds) -- 1546
				if dur ~= "" then -- 1546
					parts[#parts + 1] = "时长 " .. dur -- 1548
				end -- 1548
				local savedStr = formatSavedAt(slot.savedAt) -- 1550
				if savedStr ~= "" then -- 1550
					parts[#parts + 1] = "保存于 " .. savedStr -- 1552
				end -- 1552
				if slot.recovered then -- 1552
					parts[#parts + 1] = "备份恢复" -- 1555
				end -- 1555
				texts:put( -- 1557
					"xs", -- 1557
					table.concat(parts, "   ·   "), -- 1557
					titleX, -- 1557
					box.y + 26, -- 1557
					toColor(PALETTE.textDim), -- 1557
					0, -- 1557
					0.5, -- 1557
					"Left", -- 1557
					0.8, -- 1557
					0.88, -- 1557
					0.08 -- 1557
				) -- 1557
			elseif slot.status == "corrupt" or slot.status == "unsupported" then -- 1557
				texts:put( -- 1559
					"sm", -- 1559
					slot.status == "corrupt" and "存档已损坏" or "版本不兼容", -- 1559
					titleX + 118, -- 1559
					titleY, -- 1559
					toColor(PALETTE.rouge), -- 1559
					0, -- 1559
					0.5, -- 1559
					"Left", -- 1559
					1.4, -- 1559
					0.94, -- 1559
					0.08 -- 1559
				) -- 1559
				texts:put( -- 1560
					"xs", -- 1560
					slot.status == "unsupported" and "请用保存时的游戏版本读取，或删除此档" or "可删除此档后重新保存", -- 1560
					titleX, -- 1560
					box.y + 26, -- 1560
					toColor(PALETTE.textDim), -- 1560
					0, -- 1560
					0.5, -- 1560
					"Left", -- 1560
					0.8, -- 1560
					0.82, -- 1560
					0.08 -- 1560
				) -- 1560
			else -- 1560
				texts:put( -- 1562
					"sm", -- 1562
					"空档", -- 1562
					titleX + 118, -- 1562
					titleY, -- 1562
					toColor(PALETTE.textDim), -- 1562
					0, -- 1562
					0.5, -- 1562
					"Left", -- 1562
					1.4, -- 1562
					0.72, -- 1562
					0.08 -- 1562
				) -- 1562
				local emptyTip = slot.id == "auto" and "推进剧情、切房或暂停时自动记录" or (fromPause and canSave and (frame.mode == "touch" and "轻触右侧「存入此档」保存当前进度" or (frame.mode == "gamepad" and ("按 " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 或点右侧「存入此档」保存进度" or "按回车或点击右侧「存入此档」保存当前进度")) or "游玩中可在暂歇菜单手动保存") -- 1563
				texts:put( -- 1572
					"xs", -- 1572
					emptyTip, -- 1572
					titleX, -- 1572
					box.y + 26, -- 1572
					toColor(PALETTE.textDim), -- 1572
					0, -- 1572
					0.5, -- 1572
					"Left", -- 1572
					0.8, -- 1572
					0.7, -- 1572
					0.08 -- 1572
				) -- 1572
			end -- 1572
			local touchBtn = frame.mode == "touch" -- 1576
			local btnW = touchBtn and 102 or 88 -- 1577
			local btnH = touchBtn and 38 or 30 -- 1578
			local btnGap = touchBtn and 10 or 8 -- 1579
			local totalActW = #acts > 0 and #acts * btnW + (#acts - 1) * btnGap or 0 -- 1580
			local actStartX = box.x + box.width - 18 - totalActW -- 1581
			local actY = box.y + (box.height - btnH) * 0.5 -- 1582
			local rowBtnBoxes = {} -- 1583
			local ai = 0 -- 1584
			do -- 1584
				ai = 0 -- 1585
				while ai < #acts do -- 1585
					local bx = Rect(actStartX + ai * (btnW + btnGap), actY, btnW, btnH) -- 1586
					rowBtnBoxes[#rowBtnBoxes + 1] = bx -- 1587
					local btnFocused = active and self.saveActionSelected == ai -- 1588
					local btnHover = self.saveConfirmKind == "" and frame.inside and bx:containsPoint(frame.pointer) -- 1589
					local highlight = btnFocused or btnHover -- 1590
					local isDel = acts[ai + 1].id == "delete" -- 1591
					local bg = highlight and (isDel and Color(118, 36, 36, 210) or toColor(PALETTE.rougeSoft, 195)) or Color(18, 22, 32, 168) -- 1592
					local bd = highlight and (isDel and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1595
					uiInkDraw:drawRect( -- 1598
						bx, -- 1598
						bg, -- 1598
						1, -- 1598
						toColor(bd, highlight and 235 or 135) -- 1598
					) -- 1598
					texts:put( -- 1599
						"xs", -- 1600
						acts[ai + 1].zh, -- 1601
						bx.x + bx.width * 0.5, -- 1602
						bx.y + bx.height * 0.5, -- 1603
						toColor(highlight and PALETTE.textBright or PALETTE.textMid), -- 1604
						0.5, -- 1605
						0.5, -- 1606
						"Center", -- 1607
						0.8, -- 1608
						highlight and 1 or 0.86, -- 1609
						0.08 -- 1610
					) -- 1610
					ai = ai + 1 -- 1585
				end -- 1585
			end -- 1585
			if self.saveSelected == i then -- 1585
				activeActionBoxes = rowBtnBoxes -- 1614
			end -- 1614
			i = i + 1 -- 1510
		end -- 1510
	end -- 1510
	local backX = marginX -- 1618
	local backY = 38 + frame.safe.bottom * 0.45 -- 1619
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 1620
	local backHover = self.saveConfirmKind == "" and frame.inside and backBox:containsPoint(frame.pointer) -- 1621
	local savesBackKey = frame.mode == "gamepad" and target:keyTagFor("back", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC") -- 1622
	local savesKeyW = frame.mode == "touch" and 58 or 52 -- 1625
	drawSilkKeycap( -- 1626
		uiInkDraw, -- 1626
		texts, -- 1626
		backX, -- 1626
		backY + 4, -- 1626
		savesKeyW, -- 1626
		24, -- 1626
		savesBackKey, -- 1626
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 1626
		0.92, -- 1626
		backHover -- 1626
	) -- 1626
	texts:put( -- 1627
		"sm", -- 1627
		fromPause and "返回暂停" or "返回标题", -- 1627
		backX + savesKeyW + 12, -- 1627
		backY + 16, -- 1627
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 1627
		0, -- 1627
		0.5, -- 1627
		"Left", -- 1627
		1.8, -- 1627
		0.9, -- 1627
		0.08 -- 1627
	) -- 1627
	local savesRightHint = frame.mode == "touch" and "轻触槽位或右侧按钮操作" or (frame.mode == "gamepad" and ("上下选槽位   ·   左右选动作   ·   " .. target:keyTagFor("confirm", "gamepad", frame.layout)) .. " 确认" or "上下选槽位   ·   左右选动作   ·   回车或点击确认") -- 1628
	texts:put( -- 1633
		"xs", -- 1633
		savesRightHint, -- 1633
		w - marginX, -- 1633
		backY + 16, -- 1633
		toColor(PALETTE.textDim), -- 1633
		1, -- 1633
		0.5, -- 1633
		"Right", -- 1633
		1.2, -- 1633
		0.78, -- 1633
		0.08 -- 1633
	) -- 1633
	if self.saveConfirmKind ~= "" then -- 1633
		local isDel = self.saveConfirmKind == "delete" -- 1636
		local dlgRes = self:drawConfirmDialog( -- 1637
			frame, -- 1638
			uiDraw, -- 1639
			uiInkDraw, -- 1640
			uiArt, -- 1641
			texts, -- 1642
			w, -- 1643
			h, -- 1644
			isDel and "删除存档" or "覆盖存档", -- 1645
			isDel and ("确定删除「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？删除后无法恢复。" or ("确定覆盖「" .. slotTitleOf(self.saveConfirmSlot)) .. "」？原存档进度将被替换。", -- 1646
			isDel and "确认删除" or "确认覆盖", -- 1649
			"取消", -- 1650
			self.saveConfirmSel, -- 1651
			function(sel) -- 1652
				self.saveConfirmSel = sel -- 1653
			end -- 1652
		) -- 1652
		if dlgRes == "confirm" then -- 1652
			local kind = self.saveConfirmKind -- 1657
			local slotId = self.saveConfirmSlot -- 1658
			self.saveConfirmKind = "" -- 1659
			self:resetInput() -- 1660
			self:emitSound(kind == "delete" and "back" or "confirm") -- 1661
			return {type = kind == "delete" and "deleteSlot" or "saveSlot", slot = slotId} -- 1662
		end -- 1662
		if dlgRes == "cancel" then -- 1662
			self.saveConfirmKind = "" -- 1665
			self:emitSound("back") -- 1666
			self:resetInput() -- 1667
		end -- 1667
		return {type = "none"} -- 1669
	end -- 1669
	if frame.click and backHover then -- 1669
		self:emitSound("back") -- 1673
		return backAction -- 1674
	end -- 1674
	if #activeActions > 0 then -- 1674
		local hitAct = hitIndex(activeActionBoxes, frame.pointer, frame.inside) -- 1678
		if frame.pointerMoved and hitAct >= 0 and not frame.keys.confirm and hitAct ~= self.saveActionSelected then -- 1678
			self.saveActionSelected = hitAct -- 1680
			self:emitSound("hover") -- 1681
		end -- 1681
		if frame.keys.left then -- 1681
			self.saveActionSelected = (self.saveActionSelected + #activeActions - 1) % #activeActions -- 1684
			self:emitSound("hover") -- 1685
		elseif frame.keys.right then -- 1685
			self.saveActionSelected = (self.saveActionSelected + 1) % #activeActions -- 1687
			self:emitSound("hover") -- 1688
		end -- 1688
		local triggerIdx = -1 -- 1691
		if frame.click and hitAct >= 0 then -- 1691
			self.saveActionSelected = hitAct -- 1693
			triggerIdx = hitAct -- 1694
		elseif frame.keys.confirm then -- 1694
			triggerIdx = self.saveActionSelected -- 1696
		end -- 1696
		if triggerIdx >= 0 and triggerIdx < #activeActions then -- 1696
			local chosen = activeActions[triggerIdx + 1] -- 1700
			local slot = slots[self.saveSelected + 1] -- 1701
			if chosen.id == "load" then -- 1701
				self:emitSound("start") -- 1703
				self:resetInput() -- 1704
				return {type = "loadSlot", slot = slot.id} -- 1705
			end -- 1705
			if chosen.id == "save" then -- 1705
				if slot.status ~= "missing" then -- 1705
					self.saveConfirmKind = "overwrite" -- 1709
					self.saveConfirmSlot = slot.id -- 1710
					self.saveConfirmSel = 1 -- 1711
					self:emitSound("confirm") -- 1712
					self:resetInput() -- 1713
					return {type = "none"} -- 1714
				end -- 1714
				self:emitSound("confirm") -- 1716
				self:resetInput() -- 1717
				return {type = "saveSlot", slot = slot.id} -- 1718
			end -- 1718
			if chosen.id == "delete" then -- 1718
				self.saveConfirmKind = "delete" -- 1721
				self.saveConfirmSlot = slot.id -- 1722
				self.saveConfirmSel = 1 -- 1723
				self:emitSound("confirm") -- 1724
				self:resetInput() -- 1725
				return {type = "none"} -- 1726
			end -- 1726
		end -- 1726
	end -- 1726
	return {type = "none"} -- 1731
end -- 1424
function MenuRenderer.prototype.navigateChapter(self, cur, keys) -- 1734
	local entry = CHAPTERS[cur + 1] -- 1735
	if entry == nil then -- 1735
		return 0 -- 1737
	end -- 1737
	if keys.left then -- 1737
		if cur == COMMON_START then -- 1737
			if self.archiveMuseumSeen and MUSEUM_CHAPTER_IDX >= 0 then -- 1737
				return MUSEUM_CHAPTER_IDX -- 1742
			end -- 1742
			return CHILD_END_IDX >= 0 and CHILD_END_IDX or #CHAPTERS - 1 -- 1744
		end -- 1744
		if cur == SOLDIER_START or cur == CHILD_START then -- 1744
			return GATE_CHAPTER_IDX >= 0 and GATE_CHAPTER_IDX or math.max(0, cur - 1) -- 1747
		end -- 1747
		if cur == MUSEUM_CHAPTER_IDX then -- 1747
			return self.lastEndingSelected >= 0 and self.lastEndingSelected or math.max(0, cur - 1) -- 1750
		end -- 1750
		return math.max(0, cur - 1) -- 1752
	end -- 1752
	if keys.right then -- 1752
		if cur == GATE_CHAPTER_IDX then -- 1752
			if self.gatePreviewPreset == "injured" and CHILD_START >= 0 then -- 1752
				return CHILD_START -- 1757
			end -- 1757
			return SOLDIER_START >= 0 and SOLDIER_START or math.min(#CHAPTERS - 1, cur + 1) -- 1759
		end -- 1759
		if cur == SOLDIER_END_IDX or cur == CHILD_END_IDX then -- 1759
			self.lastEndingSelected = cur -- 1762
			return MUSEUM_CHAPTER_IDX >= 0 and MUSEUM_CHAPTER_IDX or COMMON_START -- 1763
		end -- 1763
		if cur == MUSEUM_CHAPTER_IDX then -- 1763
			return COMMON_START -- 1766
		end -- 1766
		return math.min(#CHAPTERS - 1, cur + 1) -- 1768
	end -- 1768
	if keys.down then -- 1768
		if entry.track == "common" then -- 1768
			local next = nearestOnTrack("soldier", entry.col) -- 1772
			return next >= 0 and next or cur -- 1773
		end -- 1773
		if entry.track == "soldier" then -- 1773
			local next = nearestOnTrack("child", entry.col) -- 1776
			return next >= 0 and next or cur -- 1777
		end -- 1777
		if entry.track == "extra" and CHILD_END_IDX >= 0 then -- 1777
			return CHILD_END_IDX -- 1780
		end -- 1780
		return cur -- 1782
	end -- 1782
	if keys.up then -- 1782
		if entry.track == "child" then -- 1782
			local next = nearestOnTrack("soldier", entry.col) -- 1786
			return next >= 0 and next or cur -- 1787
		end -- 1787
		if entry.track == "soldier" then -- 1787
			local next = nearestOnTrack("common", entry.col) -- 1790
			return next >= 0 and next or cur -- 1791
		end -- 1791
		if entry.track == "extra" and SOLDIER_END_IDX >= 0 then -- 1791
			return SOLDIER_END_IDX -- 1794
		end -- 1794
		return cur -- 1796
	end -- 1796
	return cur -- 1798
end -- 1734
function MenuRenderer.prototype.isSessionChapter(self, entry) -- 1801
	if not self.hasSession or self.sessionRoomKey == "" or entry.room.key ~= self.sessionRoomKey then -- 1801
		return false -- 1803
	end -- 1803
	if entry.route == nil then -- 1803
		return true -- 1806
	end -- 1806
	if self.sessionRoute == "" then -- 1806
		return entry.route == "child" -- 1809
	end -- 1809
	return entry.route == self.sessionRoute -- 1811
end -- 1801
function MenuRenderer.prototype.isEntryCleared(self, entry) -- 1814
	if entry.isMuseum then -- 1814
		return self.archiveMuseumSeen -- 1816
	end -- 1816
	if entry.isEnding and entry.route == "soldier" then -- 1816
		return self.archiveSoldierCleared -- 1819
	end -- 1819
	if entry.isEnding and entry.route == "child" then -- 1819
		return self.archiveChildCleared -- 1822
	end -- 1822
	return false -- 1824
end -- 1814
function MenuRenderer.prototype.drawChapters(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 1827
	local back = {type = self.chaptersFromPause and "backPause" or "backTitle"} -- 1837
	if frame.back or frame.rightClick then -- 1837
		self:emitSound("back") -- 1839
		return back -- 1840
	end -- 1840
	local layout = computeChapterLayout(w, h, frame.safe) -- 1843
	local stationBoxes = {} -- 1844
	local s = 0 -- 1845
	do -- 1845
		s = 0 -- 1846
		while s < #layout.stations do -- 1846
			stationBoxes[#stationBoxes + 1] = layout.stations[s + 1].box -- 1847
			s = s + 1 -- 1846
		end -- 1846
	end -- 1846
	local prevSelected = self.chapterSelected -- 1850
	local hitStation = hitIndex(stationBoxes, frame.pointer, frame.inside) -- 1851
	local keys = frame.keys -- 1852
	if frame.click and hitStation >= 0 then -- 1852
		self.chapterSelected = hitStation -- 1854
	elseif keys.left or keys.right or keys.up or keys.down then -- 1854
		self.chapterSelected = self:navigateChapter(self.chapterSelected, keys) -- 1856
	elseif frame.wheelY > 0.1 or frame.wheelY < -0.1 then -- 1856
		local step = frame.wheelY > 0.1 and -1 or 1 -- 1858
		self.chapterSelected = (self.chapterSelected + step + #CHAPTERS) % #CHAPTERS -- 1859
	elseif frame.pointerMoved and hitStation >= 0 and not keys.confirm then -- 1859
		self.chapterSelected = hitStation -- 1861
	end -- 1861
	if self.chapterSelected ~= prevSelected then -- 1861
		self.museumLockFlash = 0 -- 1864
		local ____opt_8 = CHAPTERS[self.chapterSelected + 1] -- 1864
		if ____opt_8 and ____opt_8.isEnding then -- 1864
			self.lastEndingSelected = self.chapterSelected -- 1866
		end -- 1866
		self:emitSound("hover") -- 1868
	end -- 1868
	uiDraw:drawRect( -- 1871
		Rect(0, 0, w, h), -- 1871
		Color(10, 12, 19, 206) -- 1871
	) -- 1871
	local marginX = layout.marginX -- 1873
	local topHeadY = h - 54 - frame.safe.top * 0.35 -- 1874
	texts:put( -- 1875
		"banner", -- 1875
		"选择章节", -- 1875
		marginX, -- 1875
		topHeadY, -- 1875
		toColor(PALETTE.textBright), -- 1875
		0, -- 1875
		0.5, -- 1875
		"Left", -- 1875
		4.5, -- 1875
		0.96, -- 1875
		0.1 -- 1875
	) -- 1875
	local badgeW = 114 -- 1878
	local badgeH = 24 -- 1879
	local badgeGap = 10 -- 1880
	local badgeY = topHeadY - 14 -- 1881
	local lampBadgeX = w - marginX - badgeW -- 1882
	local reunionBadgeX = lampBadgeX - badgeGap - badgeW -- 1883
	local function drawEndingBadge(bx, label, cleared, col) -- 1884
		uiInkDraw:drawRect( -- 1885
			Rect(bx, badgeY, badgeW, badgeH), -- 1886
			cleared and Color(col.r, col.g, col.b, 34) or Color(16, 20, 30, 165), -- 1887
			cleared and 1.1 or 0.7, -- 1888
			toColor(cleared and col or PALETTE.silkDim, cleared and 215 or 105) -- 1889
		) -- 1889
		local dotX = bx + 14 -- 1891
		local dotY = badgeY + badgeH * 0.5 -- 1892
		if cleared then -- 1892
			drawDiamond( -- 1894
				uiInkDraw, -- 1894
				dotX, -- 1894
				dotY, -- 1894
				4.5, -- 1894
				toColor(col, 240) -- 1894
			) -- 1894
		else -- 1894
			drawDiamond( -- 1896
				uiInkDraw, -- 1896
				dotX, -- 1896
				dotY, -- 1896
				4.2, -- 1896
				Color(0, 0, 0, 0), -- 1896
				1, -- 1896
				toColor(PALETTE.silkDim, 140) -- 1896
			) -- 1896
		end -- 1896
		texts:put( -- 1898
			"xs", -- 1899
			label, -- 1900
			bx + 26, -- 1901
			dotY, -- 1902
			toColor(cleared and PALETTE.textBright or PALETTE.textDim), -- 1903
			0, -- 1904
			0.5, -- 1905
			"Left", -- 1906
			1, -- 1907
			cleared and 0.96 or 0.72, -- 1908
			0.08 -- 1909
		) -- 1909
	end -- 1884
	drawEndingBadge(reunionBadgeX, "团圆 · 2D", self.archiveSoldierCleared, PALETTE.cyan) -- 1912
	drawEndingBadge(lampBadgeX, "留灯 · 3D", self.archiveChildCleared, PALETTE.amber) -- 1913
	drawHairline( -- 1915
		uiInkDraw, -- 1915
		uiArt, -- 1915
		"chap_top_line", -- 1915
		w * 0.5, -- 1915
		topHeadY - 30, -- 1915
		w - marginX * 2, -- 1915
		PALETTE.silkDim, -- 1915
		0.58, -- 1915
		true, -- 1915
		2 -- 1915
	) -- 1915
	local activeEntry = CHAPTERS[self.chapterSelected + 1] -- 1917
	local activeRoom = activeEntry.room -- 1918
	local theme = themeOf(activeRoom.key) -- 1919
	local activeTitleZh = activeEntry.titleOverride or theme.titleZh -- 1920
	local activeLineTag = activeEntry.lineTagOverride or theme.lineTag -- 1921
	local activeVolumeTag = activeEntry.volumeTagOverride or theme.volumeTagZh -- 1922
	local activeWhisper = activeEntry.whisperOverride or theme.introWhisper -- 1923
	local bothCleared = self.archiveChildCleared and self.archiveSoldierCleared -- 1924
	local museumLocked = activeEntry.isMuseum == true and not self.archiveMuseumSeen -- 1925
	local visualTag = activeEntry.visualMode == "3d" and "真 3D 视角" or "2D 像素" -- 1926
	local trackAccent = activeEntry.isHub and PALETTE.rouge or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or (activeEntry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or PALETTE.amberDim) or PALETTE.silkLine))) -- 1927
	local winX = layout.winX -- 1937
	local winY = layout.winY -- 1938
	local winW = layout.winW -- 1939
	local winH = layout.winH -- 1940
	local winBox = Rect(winX, winY, winW, winH) -- 1941
	local winHover = frame.inside and winBox:containsPoint(frame.pointer) -- 1942
	uiArt:tryPlace( -- 1944
		"ink_frame_mask", -- 1944
		"chap_win_shadow", -- 1944
		winX + winW * 0.5, -- 1944
		winY + winH * 0.5, -- 1944
		winW + 38, -- 1944
		winH + 30, -- 1944
		{ -- 1944
			color = toColor(PALETTE.inkVoid), -- 1945
			opacity = 0.88, -- 1945
			layer = -2 -- 1945
		} -- 1945
	) -- 1945
	local bgSlot = museumLocked and "slide_e01_well" or (activeEntry.previewSlotOverride or "bgFar_" .. (theme.backdropKey or activeRoom.key)) -- 1947
	local ____opt_10 = ASSET_SLOTS[bgSlot] -- 1947
	local slotAnchorY = ____opt_10 and ____opt_10.anchorY or 0 -- 1950
	local artH = winH - 8 -- 1951
	uiArt:tryPlace( -- 1952
		bgSlot, -- 1952
		"chap_win_art", -- 1952
		winX + winW * 0.5, -- 1952
		winY + 4 + artH * slotAnchorY, -- 1952
		winW - 8, -- 1952
		artH, -- 1952
		{opacity = museumLocked and 0.62 or 0.94, layer = -1} -- 1952
	) -- 1952
	fillVGradRect( -- 1955
		uiInkDraw, -- 1955
		winX, -- 1955
		winY, -- 1955
		winW, -- 1955
		56, -- 1955
		Color(10, 12, 19, 210), -- 1955
		Color(10, 12, 19, 0) -- 1955
	) -- 1955
	fillVGradRect( -- 1956
		uiInkDraw, -- 1956
		winX, -- 1956
		winY + winH - 42, -- 1956
		winW, -- 1956
		42, -- 1956
		Color(10, 12, 19, 0), -- 1956
		Color(10, 12, 19, 155) -- 1956
	) -- 1956
	fillHGradRect( -- 1957
		uiInkDraw, -- 1957
		winX, -- 1957
		winY, -- 1957
		30, -- 1957
		winH, -- 1957
		Color(10, 12, 19, 130), -- 1957
		Color(10, 12, 19, 0) -- 1957
	) -- 1957
	fillHGradRect( -- 1958
		uiInkDraw, -- 1958
		winX + winW - 30, -- 1958
		winY, -- 1958
		30, -- 1958
		winH, -- 1958
		Color(10, 12, 19, 0), -- 1958
		Color(10, 12, 19, 130) -- 1958
	) -- 1958
	drawFiligreeCorners( -- 1959
		uiInkDraw, -- 1959
		uiArt, -- 1959
		"chap_win_frame", -- 1959
		winX, -- 1959
		winY, -- 1959
		winW, -- 1959
		winH, -- 1959
		winHover and PALETTE.textBright or trackAccent, -- 1959
		winHover and 0.92 or 0.72, -- 1959
		30, -- 1959
		true, -- 1959
		3 -- 1959
	) -- 1959
	texts:put( -- 1961
		"xs", -- 1962
		(((theme.actCode .. "  ·  ") .. activeLineTag) .. "  ·  ") .. visualTag, -- 1963
		winX + 18, -- 1964
		winY + 20, -- 1965
		toColor(activeEntry.visualMode == "3d" and PALETTE.amberCore or PALETTE.textMid), -- 1966
		0, -- 1967
		0.5, -- 1968
		"Left", -- 1969
		1.4, -- 1970
		0.94, -- 1971
		0.08 -- 1972
	) -- 1972
	local isCurrentSess = self:isSessionChapter(activeEntry) -- 1976
	local isCleared = self:isEntryCleared(activeEntry) -- 1977
	local winStatusLabel = "" -- 1978
	local winStatusCol = PALETTE.silkLine -- 1979
	if isCurrentSess then -- 1979
		winStatusLabel = "当前存档" -- 1981
		winStatusCol = PALETTE.cyanCore -- 1982
	elseif museumLocked then -- 1982
		winStatusLabel = bothCleared and "旧井可启" or "未解锁" -- 1984
		winStatusCol = bothCleared and PALETTE.amber or PALETTE.textDim -- 1985
	elseif isCleared then -- 1985
		winStatusLabel = activeEntry.isMuseum and "已开启" or "已通关" -- 1987
		winStatusCol = activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.isMuseum and PALETTE.emerald or PALETTE.amber) -- 1988
	end -- 1988
	if winStatusLabel ~= "" then -- 1988
		local stW = math.max( -- 1991
			76, -- 1991
			visualTextWidth(winStatusLabel, 15) + 22 -- 1991
		) -- 1991
		local stX = winX + winW - stW - 14 -- 1992
		local stY = winY + winH - 34 -- 1993
		uiInkDraw:drawRect( -- 1994
			Rect(stX, stY, stW, 22), -- 1994
			Color(12, 16, 24, 210), -- 1994
			0.9, -- 1994
			toColor(winStatusCol, 200) -- 1994
		) -- 1994
		texts:put( -- 1995
			"xs", -- 1995
			winStatusLabel, -- 1995
			stX + stW * 0.5, -- 1995
			stY + 11, -- 1995
			toColor(winStatusCol), -- 1995
			0.5, -- 1995
			0.5, -- 1995
			"Center", -- 1995
			1, -- 1995
			0.96, -- 1995
			0.06 -- 1995
		) -- 1995
	end -- 1995
	local infoX = winX + winW + 36 -- 1998
	local infoW = math.max(260, w - marginX - infoX) -- 1999
	local infoCenterY = winY + winH * 0.5 -- 2000
	drawMistCurve( -- 2001
		uiArt, -- 2001
		"chap_info_mist", -- 2001
		infoX + infoW * 0.5, -- 2001
		infoCenterY + 34, -- 2001
		math.min(440, infoW + 20), -- 2001
		82, -- 2001
		trackAccent, -- 2001
		0.22, -- 2001
		-1 -- 2001
	) -- 2001
	local volTagY = winY + winH - 16 -- 2003
	texts:put( -- 2004
		"xs", -- 2004
		(activeVolumeTag .. "   ·   ") .. visualTag, -- 2004
		infoX, -- 2004
		volTagY, -- 2004
		toColor(trackAccent), -- 2004
		0, -- 2004
		0.5, -- 2004
		"Left", -- 2004
		2, -- 2004
		0.95, -- 2004
		0.08 -- 2004
	) -- 2004
	local sep = " · " -- 2007
	local sIdx = (string.find(activeTitleZh, sep, nil, true) or 0) - 1 -- 2008
	local titleY = winY + winH - 60 -- 2009
	if sIdx > 0 then -- 2009
		local leftPart = __TS__StringSlice(activeTitleZh, 0, sIdx) -- 2011
		local rightPart = __TS__StringSlice(activeTitleZh, sIdx + #sep) -- 2012
		local xlLW = visualTextWidth(leftPart, 44) -- 2013
		local xlRW = visualTextWidth(rightPart, 44) -- 2014
		local useXl = xlLW + xlRW + 40 <= infoW -- 2015
		local titleBucket = useXl and "xl" or "lg" -- 2016
		local lw = useXl and xlLW or visualTextWidth(leftPart, 28) -- 2017
		local dotGap = useXl and 18 or 13 -- 2018
		texts:put( -- 2019
			titleBucket, -- 2019
			leftPart, -- 2019
			infoX, -- 2019
			titleY, -- 2019
			toColor(PALETTE.textBright), -- 2019
			0, -- 2019
			0.5, -- 2019
			"Left", -- 2019
			useXl and 1.8 or 1.4, -- 2019
			1, -- 2019
			0.1 -- 2019
		) -- 2019
		drawBlossomDot( -- 2020
			uiInkDraw, -- 2020
			uiArt, -- 2020
			"chap_title_dot", -- 2020
			infoX + lw + dotGap, -- 2020
			titleY - 1, -- 2020
			useXl and 11 or 8, -- 2020
			activeEntry.isHub and PALETTE.rouge or trackAccent, -- 2020
			0.92, -- 2020
			4 -- 2020
		) -- 2020
		texts:put( -- 2021
			titleBucket, -- 2021
			rightPart, -- 2021
			infoX + lw + dotGap * 2, -- 2021
			titleY, -- 2021
			toColor(PALETTE.textBright), -- 2021
			0, -- 2021
			0.5, -- 2021
			"Left", -- 2021
			useXl and 1.8 or 1.4, -- 2021
			1, -- 2021
			0.1 -- 2021
		) -- 2021
	else -- 2021
		local useXl = visualTextWidth(activeTitleZh, 44) <= infoW -- 2023
		texts:put( -- 2024
			useXl and "xl" or "lg", -- 2024
			activeTitleZh, -- 2024
			infoX, -- 2024
			titleY, -- 2024
			toColor(PALETTE.textBright), -- 2024
			0, -- 2024
			0.5, -- 2024
			"Left", -- 2024
			1.8, -- 2024
			1, -- 2024
			0.1 -- 2024
		) -- 2024
	end -- 2024
	local divY = titleY - 30 -- 2027
	drawHairline( -- 2028
		uiInkDraw, -- 2028
		uiArt, -- 2028
		"chap_info_line", -- 2028
		infoX + math.min(210, infoW * 0.5), -- 2028
		divY, -- 2028
		math.min(420, infoW), -- 2028
		PALETTE.silkDim, -- 2028
		0.56, -- 2028
		false, -- 2028
		2 -- 2028
	) -- 2028
	local whisperY = divY - 24 -- 2030
	local displayWhisper = museumLocked and (bothCleared and "双结局已成，序章旧井井口已现微光。" or "两行结局汇流之后，旧井深处另有回响。") or activeWhisper -- 2031
	texts:put( -- 2034
		"sm", -- 2034
		displayWhisper, -- 2034
		infoX, -- 2034
		whisperY, -- 2034
		toColor(PALETTE.textMid), -- 2034
		0, -- 2034
		0.5, -- 2034
		"Left", -- 2034
		0.6, -- 2034
		0.95, -- 2034
		0.08 -- 2034
	) -- 2034
	local ruleY = whisperY - 28 -- 2036
	local ruleText = activeEntry.ruleHint or "" -- 2037
	local ruleCol = activeEntry.isHub and PALETTE.crimsonCore or (activeEntry.track == "soldier" and PALETTE.cyan or (activeEntry.track == "child" and PALETTE.amber or PALETTE.textDim)) -- 2038
	if activeEntry.isMuseum then -- 2038
		if self.archiveMuseumSeen then -- 2038
			ruleText = "已解锁回看：直接重温博物馆西厅，不影响正式档案。" -- 2047
			ruleCol = PALETTE.emerald -- 2048
		elseif bothCleared then -- 2048
			ruleText = "双结局已成！请从标题「开始游戏」入序章，走近旧井拾取即可开启。" -- 2050
			ruleCol = self.museumLockFlash > 0 and PALETTE.crimsonCore or PALETTE.amber -- 2051
		else -- 2051
			ruleText = "解锁条件：正式局先后通关「北塔·团圆」与「北塔·留灯」，再入序章旧井。" -- 2053
			ruleCol = self.museumLockFlash > 0 and PALETTE.crimsonCore or PALETTE.textDim -- 2054
		end -- 2054
	end -- 2054
	if ruleText ~= "" then -- 2054
		texts:put( -- 2058
			"xs", -- 2058
			ruleText, -- 2058
			infoX, -- 2058
			ruleY, -- 2058
			toColor(ruleCol), -- 2058
			0, -- 2058
			0.5, -- 2058
			"Left", -- 2058
			0.4, -- 2058
			0.94, -- 2058
			0.08 -- 2058
		) -- 2058
	end -- 2058
	local presetClicked = false -- 2062
	local isGateHub = activeRoom.key == "gate" -- 2063
	local goY = winY + 8 -- 2064
	local goH = 40 -- 2065
	if isGateHub then -- 2065
		local presetY = goY + goH + 14 -- 2067
		local presetH = 28 -- 2068
		local lblW = 70 -- 2069
		local pillGap = 10 -- 2070
		local keyHintW = frame.mode == "touch" and 0 or 72 -- 2071
		local pillW = math.min( -- 2072
			186, -- 2072
			math.max( -- 2072
				132, -- 2072
				math.floor((infoW - lblW - pillGap * 2 - keyHintW) / 2) -- 2072
			) -- 2072
		) -- 2072
		local pill0X = infoX + lblW + 6 -- 2073
		local pill1X = pill0X + pillW + pillGap -- 2074
		local pillBoxes = { -- 2075
			Rect(pill0X, presetY, pillW, presetH), -- 2075
			Rect(pill1X, presetY, pillW, presetH) -- 2075
		} -- 2075
		if frame.prevTab or frame.nextTab then -- 2075
			self.gatePreviewPreset = self.gatePreviewPreset == "full" and "injured" or "full" -- 2078
			self:emitSound("toggle") -- 2079
		end -- 2079
		local hitPreset = frame.click and hitIndex(pillBoxes, frame.pointer, frame.inside) or -1 -- 2081
		if hitPreset >= 0 then -- 2081
			local nextPreset = hitPreset == 0 and "full" or "injured" -- 2083
			if self.gatePreviewPreset ~= nextPreset then -- 2083
				self.gatePreviewPreset = nextPreset -- 2085
				self:emitSound("toggle") -- 2086
			end -- 2086
			presetClicked = true -- 2088
		end -- 2088
		texts:put( -- 2091
			"xs", -- 2091
			"起手血量", -- 2091
			infoX, -- 2091
			presetY + presetH * 0.5, -- 2091
			toColor(PALETTE.textMid), -- 2091
			0, -- 2091
			0.5, -- 2091
			"Left", -- 2091
			0.8, -- 2091
			0.9, -- 2091
			0.08 -- 2091
		) -- 2091
		local function drawPresetPill(box, label, selected, col) -- 2093
			local hover = frame.inside and box:containsPoint(frame.pointer) -- 2094
			uiInkDraw:drawRect( -- 2095
				box, -- 2096
				selected and Color(col.r, col.g, col.b, 52) or Color(18, 22, 32, hover and 205 or 165), -- 2097
				selected and 1.3 or 0.8, -- 2098
				toColor(selected and col or (hover and PALETTE.silkLine or PALETTE.silkDim), selected and 235 or 130) -- 2099
			) -- 2099
			texts:put( -- 2101
				"xs", -- 2102
				label, -- 2103
				box.x + box.width * 0.5, -- 2104
				box.y + box.height * 0.5, -- 2105
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 2106
				0.5, -- 2107
				0.5, -- 2108
				"Center", -- 2109
				0.6, -- 2110
				selected and 1 or 0.8, -- 2111
				0.08 -- 2112
			) -- 2112
		end -- 2093
		drawPresetPill(pillBoxes[1], "满血 3/3 · 双人2D", self.gatePreviewPreset == "full", PALETTE.cyan) -- 2115
		drawPresetPill(pillBoxes[2], "负伤 2/3 · 小满3D", self.gatePreviewPreset == "injured", PALETTE.amber) -- 2116
		if frame.mode ~= "touch" and pill1X + pillW + 64 <= infoX + infoW then -- 2116
			local toggleHint = frame.mode == "gamepad" and "LB/RB" or "Q/E 切换" -- 2118
			texts:put( -- 2119
				"xs", -- 2119
				toggleHint, -- 2119
				pill1X + pillW + 10, -- 2119
				presetY + presetH * 0.5, -- 2119
				toColor(PALETTE.textDim), -- 2119
				0, -- 2119
				0.5, -- 2119
				"Left", -- 2119
				0.6, -- 2119
				0.72, -- 2119
				0.06 -- 2119
			) -- 2119
		end -- 2119
	end -- 2119
	local goX = infoX -- 2123
	local goW = museumLocked and math.min(290, infoW) or 206 -- 2124
	local goBox = Rect(goX, goY, goW, goH) -- 2125
	local goHover = frame.inside and goBox:containsPoint(frame.pointer) -- 2126
	local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2127
	local chapConfirmTag = getActiveTarget():keyTagFor("confirm", frame.mode, frame.layout) -- 2128
	if museumLocked then -- 2128
		uiInkDraw:drawRect( -- 2130
			goBox, -- 2130
			Color(20, 24, 34, 195), -- 2130
			1, -- 2130
			toColor(bothCleared and PALETTE.amber or PALETTE.silkDim, bothCleared and 185 or 115) -- 2130
		) -- 2130
		drawDiamond( -- 2131
			uiInkDraw, -- 2131
			goX + 18, -- 2131
			goY + goH * 0.5, -- 2131
			5.5, -- 2131
			Color(0, 0, 0, 0), -- 2131
			1.1, -- 2131
			toColor(bothCleared and PALETTE.amber or PALETTE.silkDim, 195) -- 2131
		) -- 2131
		texts:put( -- 2132
			"sm", -- 2133
			bothCleared and "请至正式序章旧井开启" or "需双结局通关后开启", -- 2134
			goX + 34, -- 2135
			goY + goH * 0.5, -- 2136
			toColor(bothCleared and PALETTE.amberCore or PALETTE.textDim), -- 2137
			0, -- 2138
			0.5, -- 2139
			"Left", -- 2140
			1.6, -- 2141
			0.92, -- 2142
			0.08 -- 2143
		) -- 2143
	else -- 2143
		drawSilkRibbon( -- 2146
			uiDraw, -- 2146
			uiArt, -- 2146
			"chap_go_rib", -- 2146
			goX + 100, -- 2146
			goY + goH * 0.5, -- 2146
			238, -- 2146
			38, -- 2146
			goHover and PALETTE.rouge or PALETTE.rougeSoft, -- 2146
			(goHover and 0.68 or 0.46) * breathe, -- 2146
			0 -- 2146
		) -- 2146
		drawHairline( -- 2147
			uiInkDraw, -- 2147
			uiArt, -- 2147
			"chap_go_line", -- 2147
			goX + 90, -- 2147
			goY + 3, -- 2147
			184, -- 2147
			PALETTE.silkLine, -- 2147
			goHover and 0.68 or 0.4, -- 2147
			false, -- 2147
			2 -- 2147
		) -- 2147
		drawBlossomDot( -- 2148
			uiInkDraw, -- 2148
			uiArt, -- 2148
			"chap_go_dot", -- 2148
			goX + 14, -- 2148
			goY + goH * 0.5, -- 2148
			14, -- 2148
			PALETTE.rouge, -- 2148
			0.96, -- 2148
			4 -- 2148
		) -- 2148
		texts:put( -- 2149
			"md", -- 2149
			activeEntry.isMuseum and "重温西厅" or "入此卷章", -- 2149
			goX + 34, -- 2149
			goY + goH * 0.5, -- 2149
			toColor(PALETTE.textBright), -- 2149
			0, -- 2149
			0.5, -- 2149
			"Left", -- 2149
			3.4, -- 2149
			1, -- 2149
			0.1 -- 2149
		) -- 2149
		texts:put( -- 2150
			"xs", -- 2150
			chapConfirmTag, -- 2150
			goX + 152, -- 2150
			goY + goH * 0.5, -- 2150
			toColor(PALETTE.textDim), -- 2150
			0, -- 2150
			0.5, -- 2150
			"Left", -- 2150
			1, -- 2150
			0.82, -- 2150
			0.08 -- 2150
		) -- 2150
		local previewHint = self.chaptersFromPause and "独立试玩 · 正式档保留在自动档" or "独立试玩 · 不覆盖正式存档" -- 2151
		if goX + goW + 170 <= infoX + infoW then -- 2151
			texts:put( -- 2155
				"xs", -- 2155
				previewHint, -- 2155
				goX + goW + 18, -- 2155
				goY + goH * 0.5, -- 2155
				toColor(PALETTE.textDim), -- 2155
				0, -- 2155
				0.5, -- 2155
				"Left", -- 2155
				0.6, -- 2155
				0.78, -- 2155
				0.08 -- 2155
			) -- 2155
		end -- 2155
	end -- 2155
	local veilCenterY = layout.veilY + layout.veilH * 0.5 -- 2160
	drawSilkVeil( -- 2161
		uiDraw, -- 2161
		uiArt, -- 2161
		"chap_track_veil", -- 2161
		w * 0.5, -- 2161
		veilCenterY, -- 2161
		w - marginX * 1.1, -- 2161
		layout.veilH, -- 2161
		PALETTE.inkWash, -- 2161
		0.78, -- 2161
		-2 -- 2161
	) -- 2161
	drawHairline( -- 2162
		uiInkDraw, -- 2162
		uiArt, -- 2162
		"chap_map_top", -- 2162
		w * 0.5, -- 2162
		layout.veilY + layout.veilH - 1, -- 2162
		w - marginX * 1.4, -- 2162
		PALETTE.silkDim, -- 2162
		0.28, -- 2162
		false, -- 2162
		1 -- 2162
	) -- 2162
	drawHairline( -- 2163
		uiInkDraw, -- 2163
		uiArt, -- 2163
		"chap_map_bot", -- 2163
		w * 0.5, -- 2163
		layout.veilY + 1, -- 2163
		w - marginX * 1.4, -- 2163
		PALETTE.silkDim, -- 2163
		0.28, -- 2163
		false, -- 2163
		1 -- 2163
	) -- 2163
	local row0Y = layout.rowY[1] -- 2165
	local row1Y = layout.rowY[2] -- 2166
	local row2Y = layout.rowY[3] -- 2167
	local spineX = layout.spineX -- 2168
	local trackX0 = layout.trackX0 -- 2169
	local trackX1 = layout.trackX1 -- 2170
	local conduitY = layout.conduitY -- 2171
	local soldierHighlight = activeEntry.track == "soldier" or isGateHub and self.gatePreviewPreset == "full" -- 2173
	local childHighlight = activeEntry.track == "child" or isGateHub and self.gatePreviewPreset == "injured" -- 2174
	local commonAlpha = activeEntry.track == "common" and 195 or 135 -- 2175
	local soldierAlpha = soldierHighlight and 225 or 125 -- 2176
	local childAlpha = childHighlight and 225 or 125 -- 2177
	local forkAlpha = isGateHub and 225 or 165 -- 2178
	local function drawTrackHeader(y, title, sub, col, bright) -- 2181
		uiInkDraw:drawRect( -- 2182
			Rect(layout.headerX, y - 16, 3, 32), -- 2183
			toColor(col, bright and 235 or 135) -- 2184
		) -- 2184
		texts:put( -- 2186
			"sm", -- 2186
			title, -- 2186
			layout.headerX + 12, -- 2186
			y + 7, -- 2186
			toColor(bright and PALETTE.textBright or col), -- 2186
			0, -- 2186
			0.5, -- 2186
			"Left", -- 2186
			1.4, -- 2186
			bright and 0.98 or 0.84, -- 2186
			0.08 -- 2186
		) -- 2186
		texts:put( -- 2187
			"xs", -- 2187
			sub, -- 2187
			layout.headerX + 12, -- 2187
			y - 12, -- 2187
			toColor(bright and col or PALETTE.textDim), -- 2187
			0, -- 2187
			0.5, -- 2187
			"Left", -- 2187
			0.4, -- 2187
			bright and 0.94 or 0.78, -- 2187
			0.08 -- 2187
		) -- 2187
	end -- 2181
	drawTrackHeader( -- 2189
		row0Y, -- 2189
		"共通篇", -- 2189
		"2D 像素 · 血量继承", -- 2189
		PALETTE.silkLine, -- 2189
		activeEntry.track == "common" -- 2189
	) -- 2189
	drawTrackHeader( -- 2190
		row1Y, -- 2190
		"双人同行线", -- 2190
		"满血 ≥80% · 2D 像素", -- 2190
		PALETTE.cyan, -- 2190
		soldierHighlight -- 2190
	) -- 2190
	drawTrackHeader( -- 2191
		row2Y, -- 2191
		"小满独行线", -- 2191
		"受伤 <80% · 真 3D", -- 2191
		PALETTE.amber, -- 2191
		childHighlight -- 2191
	) -- 2191
	uiInkDraw:drawSegment( -- 2194
		Vec2(trackX0, row0Y), -- 2194
		Vec2(trackX1, row0Y), -- 2194
		1.15, -- 2194
		toColor(PALETTE.silkLine, commonAlpha) -- 2194
	) -- 2194
	local forkCol = toColor(PALETTE.rouge, forkAlpha) -- 2197
	uiInkDraw:drawSegment( -- 2198
		Vec2(trackX1, row0Y - 12), -- 2198
		Vec2(trackX1, conduitY), -- 2198
		1.15, -- 2198
		forkCol -- 2198
	) -- 2198
	drawChevron( -- 2199
		uiInkDraw, -- 2199
		trackX1, -- 2199
		(row0Y - 12 + conduitY) * 0.5, -- 2199
		7, -- 2199
		0, -- 2199
		-1, -- 2199
		1, -- 2199
		forkCol -- 2199
	) -- 2199
	local midConduitX = (spineX + trackX1) * 0.5 -- 2200
	local conduitGapHalf = 88 -- 2201
	if midConduitX - conduitGapHalf > spineX + 12 then -- 2201
		uiInkDraw:drawSegment( -- 2203
			Vec2(trackX1, conduitY), -- 2203
			Vec2(midConduitX + conduitGapHalf, conduitY), -- 2203
			1.1, -- 2203
			forkCol -- 2203
		) -- 2203
		uiInkDraw:drawSegment( -- 2204
			Vec2(midConduitX - conduitGapHalf, conduitY), -- 2204
			Vec2(spineX, conduitY), -- 2204
			1.1, -- 2204
			forkCol -- 2204
		) -- 2204
		drawChevron( -- 2205
			uiInkDraw, -- 2205
			(trackX1 + midConduitX + conduitGapHalf) * 0.5, -- 2205
			conduitY, -- 2205
			7, -- 2205
			-1, -- 2205
			0, -- 2205
			1, -- 2205
			forkCol -- 2205
		) -- 2205
		drawChevron( -- 2206
			uiInkDraw, -- 2206
			(spineX + midConduitX - conduitGapHalf) * 0.5, -- 2206
			conduitY, -- 2206
			7, -- 2206
			-1, -- 2206
			0, -- 2206
			1, -- 2206
			forkCol -- 2206
		) -- 2206
	else -- 2206
		uiInkDraw:drawSegment( -- 2208
			Vec2(trackX1, conduitY), -- 2208
			Vec2(spineX, conduitY), -- 2208
			1.1, -- 2208
			forkCol -- 2208
		) -- 2208
	end -- 2208
	texts:put( -- 2210
		"xs", -- 2210
		"城门 80% 血量分线", -- 2210
		midConduitX, -- 2210
		conduitY, -- 2210
		toColor(isGateHub and PALETTE.crimsonCore or PALETTE.rouge), -- 2210
		0.5, -- 2210
		0.5, -- 2210
		"Center", -- 2210
		1, -- 2210
		isGateHub and 0.98 or 0.86, -- 2210
		0.08 -- 2210
	) -- 2210
	drawDiamond( -- 2211
		uiInkDraw, -- 2211
		spineX, -- 2211
		conduitY, -- 2211
		4.2, -- 2211
		toColor(PALETTE.rouge, forkAlpha) -- 2211
	) -- 2211
	local soldierLineCol = toColor(PALETTE.cyan, soldierAlpha) -- 2214
	uiInkDraw:drawSegment( -- 2215
		Vec2(spineX, conduitY - 4), -- 2215
		Vec2(spineX, row1Y), -- 2215
		1.15, -- 2215
		soldierLineCol -- 2215
	) -- 2215
	uiInkDraw:drawSegment( -- 2216
		Vec2(spineX, row1Y), -- 2216
		Vec2(trackX1, row1Y), -- 2216
		1.15, -- 2216
		soldierLineCol -- 2216
	) -- 2216
	drawChevron( -- 2217
		uiInkDraw, -- 2217
		spineX + 18, -- 2217
		row1Y, -- 2217
		7, -- 2217
		1, -- 2217
		0, -- 2217
		1, -- 2217
		soldierLineCol -- 2217
	) -- 2217
	local childLineCol = toColor(PALETTE.amber, childAlpha) -- 2220
	uiInkDraw:drawSegment( -- 2221
		Vec2(spineX, row1Y - 2), -- 2221
		Vec2(spineX, row2Y), -- 2221
		1.15, -- 2221
		childLineCol -- 2221
	) -- 2221
	uiInkDraw:drawSegment( -- 2222
		Vec2(spineX, row2Y), -- 2222
		Vec2(trackX1, row2Y), -- 2222
		1.15, -- 2222
		childLineCol -- 2222
	) -- 2222
	drawChevron( -- 2223
		uiInkDraw, -- 2223
		spineX + 18, -- 2223
		row2Y, -- 2223
		7, -- 2223
		1, -- 2223
		0, -- 2223
		1, -- 2223
		childLineCol -- 2223
	) -- 2223
	local museumLineCol = toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim), self.archiveMuseumSeen and 195 or (bothCleared and 165 or 105)) -- 2226
	drawDashedSegment( -- 2230
		uiInkDraw, -- 2230
		trackX1 + 12, -- 2230
		row1Y, -- 2230
		layout.joinX, -- 2230
		row1Y, -- 2230
		0.95, -- 2230
		museumLineCol, -- 2230
		5, -- 2230
		4 -- 2230
	) -- 2230
	drawDashedSegment( -- 2231
		uiInkDraw, -- 2231
		trackX1 + 12, -- 2231
		row2Y, -- 2231
		layout.joinX, -- 2231
		row2Y, -- 2231
		0.95, -- 2231
		museumLineCol, -- 2231
		5, -- 2231
		4 -- 2231
	) -- 2231
	drawDashedSegment( -- 2232
		uiInkDraw, -- 2232
		layout.joinX, -- 2232
		row1Y, -- 2232
		layout.joinX, -- 2232
		row2Y, -- 2232
		0.95, -- 2232
		museumLineCol, -- 2232
		5, -- 2232
		4 -- 2232
	) -- 2232
	drawDashedSegment( -- 2233
		uiInkDraw, -- 2233
		layout.joinX, -- 2233
		layout.museumY, -- 2233
		layout.museumX - 13, -- 2233
		layout.museumY, -- 2233
		0.95, -- 2233
		museumLineCol, -- 2233
		5, -- 2233
		4 -- 2233
	) -- 2233
	drawChevron( -- 2234
		uiInkDraw, -- 2234
		layout.museumX - 18, -- 2234
		layout.museumY, -- 2234
		6.5, -- 2234
		1, -- 2234
		0, -- 2234
		0.95, -- 2234
		museumLineCol -- 2234
	) -- 2234
	local i = 0 -- 2237
	do -- 2237
		i = 0 -- 2238
		while i < #CHAPTERS do -- 2238
			local st = layout.stations[i + 1] -- 2239
			local sx = st.x -- 2240
			local sy = st.y -- 2241
			local entry = CHAPTERS[i + 1] -- 2242
			local rt = themeOf(entry.room.key) -- 2243
			local entryShortName = entry.shortNameOverride or rt.shortNameZh -- 2244
			local active = self.chapterSelected == i -- 2245
			local cleared = self:isEntryCleared(entry) -- 2246
			local isSess = self:isSessionChapter(entry) -- 2247
			local baseCol = entry.isHub and PALETTE.rouge or (entry.track == "soldier" and PALETTE.cyan or (entry.track == "child" and PALETTE.amber or (entry.track == "extra" and (self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.silkDim)) or PALETTE.silkLine))) -- 2248
			if isSess and not active then -- 2248
				uiArt:tryPlace( -- 2259
					"ink_enso_fine", -- 2259
					"chap_st_sess_" .. tostring(i), -- 2259
					sx, -- 2259
					sy, -- 2259
					24, -- 2259
					24, -- 2259
					{ -- 2259
						color = toColor(PALETTE.cyanCore), -- 2260
						opacity = 0.52 + 0.2 * math.sin(self.time * 3), -- 2260
						layer = 2 -- 2260
					} -- 2260
				) -- 2260
			end -- 2260
			if active then -- 2260
				fillRadialGlow( -- 2265
					uiGlow, -- 2265
					sx, -- 2265
					sy, -- 2265
					25, -- 2265
					25, -- 2265
					toColor(PALETTE.rouge, 38 * breathe), -- 2265
					Color(182, 58, 56, 0), -- 2265
					12 -- 2265
				) -- 2265
				uiArt:tryPlace( -- 2266
					"ink_enso_fine", -- 2266
					"chap_st_ring_" .. tostring(i), -- 2266
					sx, -- 2266
					sy, -- 2266
					31, -- 2266
					31, -- 2266
					{ -- 2266
						color = toColor(PALETTE.silkLine), -- 2267
						opacity = 0.82, -- 2267
						angle = self.time * 18, -- 2267
						layer = 3 -- 2267
					} -- 2267
				) -- 2267
				if entry.isHub or entry.isMuseum then -- 2267
					drawDiamond( -- 2270
						uiInkDraw, -- 2270
						sx, -- 2270
						sy, -- 2270
						8.5, -- 2270
						toColor(PALETTE.rouge, 245), -- 2270
						1.3, -- 2270
						toColor(PALETTE.textBright, 220) -- 2270
					) -- 2270
				else -- 2270
					drawBlossomDot( -- 2272
						uiInkDraw, -- 2272
						uiArt, -- 2272
						"chap_st_dot_" .. tostring(i), -- 2272
						sx, -- 2272
						sy, -- 2272
						16, -- 2272
						PALETTE.rouge, -- 2272
						0.98, -- 2272
						4 -- 2272
					) -- 2272
				end -- 2272
			elseif entry.isHub then -- 2272
				fillRadialGlow( -- 2275
					uiGlow, -- 2275
					sx, -- 2275
					sy, -- 2275
					18, -- 2275
					18, -- 2275
					toColor(PALETTE.rouge, 24 * breathe), -- 2275
					Color(182, 58, 56, 0), -- 2275
					10 -- 2275
				) -- 2275
				drawDiamond( -- 2276
					uiInkDraw, -- 2276
					sx, -- 2276
					sy, -- 2276
					8.2, -- 2276
					Color(26, 14, 18, 240), -- 2276
					1.4, -- 2276
					toColor(PALETTE.rouge, 235) -- 2276
				) -- 2276
				drawDiamond( -- 2277
					uiInkDraw, -- 2277
					sx, -- 2277
					sy, -- 2277
					3.6, -- 2277
					toColor(PALETTE.crimsonCore, 235) -- 2277
				) -- 2277
			elseif entry.isMuseum then -- 2277
				local lockedNode = not self.archiveMuseumSeen -- 2279
				drawDiamond( -- 2280
					uiInkDraw, -- 2281
					sx, -- 2282
					sy, -- 2283
					8, -- 2284
					lockedNode and Color(14, 18, 26, 225) or toColor(PALETTE.emerald, 195), -- 2285
					1.3, -- 2286
					toColor(baseCol, lockedNode and (bothCleared and 225 or 135) or 235) -- 2287
				) -- 2287
				if not lockedNode or bothCleared then -- 2287
					drawDiamond( -- 2290
						uiInkDraw, -- 2290
						sx, -- 2290
						sy, -- 2290
						3.2, -- 2290
						toColor(lockedNode and PALETTE.amberCore or PALETTE.textBright, 225) -- 2290
					) -- 2290
				end -- 2290
			elseif entry.isEnding then -- 2290
				if cleared then -- 2290
					fillRadialGlow( -- 2294
						uiGlow, -- 2294
						sx, -- 2294
						sy, -- 2294
						18, -- 2294
						18, -- 2294
						toColor(baseCol, 28 * breathe), -- 2294
						Color(baseCol.r, baseCol.g, baseCol.b, 0), -- 2294
						10 -- 2294
					) -- 2294
				end -- 2294
				uiArt:tryPlace( -- 2296
					"ink_enso_fine", -- 2296
					"chap_st_ring_" .. tostring(i), -- 2296
					sx, -- 2296
					sy, -- 2296
					21, -- 2296
					21, -- 2296
					{ -- 2296
						color = toColor(baseCol), -- 2297
						opacity = cleared and 0.94 or 0.72, -- 2297
						layer = 3 -- 2297
					} -- 2297
				) -- 2297
				drawDiamond( -- 2299
					uiInkDraw, -- 2300
					sx, -- 2301
					sy, -- 2302
					5.4, -- 2303
					cleared and toColor(baseCol, 240) or Color(16, 20, 30, 230), -- 2304
					1.1, -- 2305
					toColor(baseCol, 225) -- 2306
				) -- 2306
			else -- 2306
				uiArt:tryPlace( -- 2309
					"ink_enso_fine", -- 2309
					"chap_st_ring_" .. tostring(i), -- 2309
					sx, -- 2309
					sy, -- 2309
					17, -- 2309
					17, -- 2309
					{ -- 2309
						color = toColor(baseCol), -- 2310
						opacity = 0.82, -- 2310
						layer = 3 -- 2310
					} -- 2310
				) -- 2310
				drawBlossomDot( -- 2312
					uiInkDraw, -- 2312
					uiArt, -- 2312
					"chap_st_dot_" .. tostring(i), -- 2312
					sx, -- 2312
					sy, -- 2312
					7.5, -- 2312
					baseCol, -- 2312
					0.88, -- 2312
					4 -- 2312
				) -- 2312
			end -- 2312
			local labelY = entry.track == "common" and sy + 24 or sy - 23 -- 2316
			local labelCol = active and PALETTE.textBright or (entry.isMuseum and not self.archiveMuseumSeen and (bothCleared and PALETTE.amber or PALETTE.textDim) or (entry.isHub and PALETTE.crimsonCore or PALETTE.textMid)) -- 2317
			texts:put( -- 2322
				"xs", -- 2322
				entryShortName, -- 2322
				sx, -- 2322
				labelY, -- 2322
				toColor(labelCol), -- 2322
				0.5, -- 2322
				0.5, -- 2322
				"Center", -- 2322
				0.8, -- 2322
				active and 1 or 0.88, -- 2322
				0.08 -- 2322
			) -- 2322
			if entry.isMuseum then -- 2322
				local subTag = self.archiveMuseumSeen and "可重温" or (bothCleared and "旧井可启" or "双通关启") -- 2324
				texts:put( -- 2325
					"xs", -- 2325
					subTag, -- 2325
					sx, -- 2325
					sy + 22, -- 2325
					toColor(self.archiveMuseumSeen and PALETTE.emerald or (bothCleared and PALETTE.amber or PALETTE.textDim)), -- 2325
					0.5, -- 2325
					0.5, -- 2325
					"Center", -- 2325
					0.4, -- 2325
					0.82, -- 2325
					0.06 -- 2325
				) -- 2325
			end -- 2325
			i = i + 1 -- 2238
		end -- 2238
	end -- 2238
	local backX = marginX -- 2329
	local backY = 34 + frame.safe.bottom * 0.45 -- 2330
	local backBox = Rect(backX - 6, backY - 6, 210, 44) -- 2331
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 2332
	local chapBackTag = getActiveTarget():keyTagFor("back", frame.mode, frame.layout) -- 2333
	local chapFooter = getActiveTarget():chapterFooterHint(frame.mode, chapConfirmTag) -- 2334
	drawSilkKeycap( -- 2335
		uiInkDraw, -- 2335
		texts, -- 2335
		backX, -- 2335
		backY + 4, -- 2335
		48, -- 2335
		24, -- 2335
		chapBackTag, -- 2335
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 2335
		0.92, -- 2335
		backHover -- 2335
	) -- 2335
	texts:put( -- 2336
		"sm", -- 2336
		self.chaptersFromPause and "返回暂停" or "返回标题", -- 2336
		backX + 60, -- 2336
		backY + 16, -- 2336
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 2336
		0, -- 2336
		0.5, -- 2336
		"Left", -- 2336
		1.8, -- 2336
		0.9, -- 2336
		0.08 -- 2336
	) -- 2336
	texts:put( -- 2337
		"xs", -- 2337
		chapFooter, -- 2337
		w - marginX, -- 2337
		backY + 16, -- 2337
		toColor(PALETTE.textDim), -- 2337
		1, -- 2337
		0.5, -- 2337
		"Right", -- 2337
		1, -- 2337
		0.76, -- 2337
		0.08 -- 2337
	) -- 2337
	if frame.click and backHover then -- 2337
		self:emitSound("back") -- 2340
		return back -- 2341
	end -- 2341
	local ____temp_12 -- 2344
	if frame.mode == "touch" then -- 2344
		____temp_12 = hitStation >= 0 and hitStation == prevSelected -- 2345
	else -- 2345
		____temp_12 = hitStation >= 0 -- 2346
	end -- 2346
	local stationConfirmed = ____temp_12 -- 2344
	if not presetClicked and (keys.confirm or frame.click and (stationConfirmed or winHover or goHover)) then -- 2344
		if museumLocked then -- 2344
			self.museumLockFlash = 1.8 -- 2349
			self:emitSound("back") -- 2350
			return {type = "none"} -- 2351
		end -- 2351
		self:emitSound("start") -- 2353
		return {type = "jump", roomIndex = activeEntry.roomIndex, route = activeEntry.route, gatePreset = isGateHub and self.gatePreviewPreset or nil} -- 2354
	end -- 2354
	return {type = "none"} -- 2361
end -- 1827
function MenuRenderer.prototype.drawControls(self, frame, uiDraw, uiInkDraw, uiArt, _uiGlow, texts, w, h, backLabel) -- 2365
	if backLabel == nil then -- 2365
		backLabel = "返回标题" -- 2374
	end -- 2374
	local target = getActiveTarget() -- 2376
	local tabs = target.controlsGuideTabs -- 2377
	local hasMultipleTabs = #tabs > 1 -- 2378
	if not self.controlsTabManual or __TS__ArrayFindIndex( -- 2378
		tabs, -- 2379
		function(____, t) return t.mode == self.controlsTab end -- 2379
	) < 0 then -- 2379
		self.controlsTab = __TS__ArrayFindIndex( -- 2380
			tabs, -- 2380
			function(____, t) return t.mode == frame.mode end -- 2380
		) >= 0 and frame.mode or tabs[1].mode -- 2380
	end -- 2380
	local marginX = math.max( -- 2382
		96, -- 2382
		56 + math.max(frame.safe.left, frame.safe.right) -- 2382
	) -- 2382
	local tabW = 92 -- 2383
	local tabH = 28 -- 2384
	local tabGap = 10 -- 2385
	local tabBoxes = {} -- 2386
	local hitTab = -1 -- 2387
	if hasMultipleTabs then -- 2387
		local tabStartX = w - marginX - (tabW * #tabs + tabGap * (#tabs - 1)) -- 2389
		local tabY = h - 82 - frame.safe.top * 0.35 -- 2390
		local k = 0 -- 2391
		do -- 2391
			k = 0 -- 2392
			while k < #tabs do -- 2392
				tabBoxes[#tabBoxes + 1] = Rect(tabStartX + (tabW + tabGap) * k, tabY, tabW, tabH) -- 2393
				k = k + 1 -- 2392
			end -- 2392
		end -- 2392
		hitTab = hitIndex(tabBoxes, frame.pointer, frame.inside) -- 2395
		if frame.click and hitTab >= 0 then -- 2395
			if self.controlsTab ~= tabs[hitTab + 1].mode then -- 2395
				self:emitSound("toggle") -- 2398
			end -- 2398
			self.controlsTab = tabs[hitTab + 1].mode -- 2400
			self.controlsTabManual = true -- 2401
		elseif frame.keys.left or frame.prevTab then -- 2401
			local cur = __TS__ArrayFindIndex( -- 2403
				tabs, -- 2403
				function(____, t) return t.mode == self.controlsTab end -- 2403
			) -- 2403
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + #tabs - 1) % #tabs + 1].mode -- 2404
			self.controlsTabManual = true -- 2405
			self:emitSound("toggle") -- 2406
		elseif frame.keys.right or frame.nextTab then -- 2406
			local cur = __TS__ArrayFindIndex( -- 2408
				tabs, -- 2408
				function(____, t) return t.mode == self.controlsTab end -- 2408
			) -- 2408
			self.controlsTab = tabs[((cur >= 0 and cur or 0) + 1) % #tabs + 1].mode -- 2409
			self.controlsTabManual = true -- 2410
			self:emitSound("toggle") -- 2411
		end -- 2411
	end -- 2411
	local backX = marginX -- 2415
	local backY = 40 + frame.safe.bottom * 0.45 -- 2416
	local backBox = Rect(backX - 6, backY - 6, 250, 46) -- 2417
	local backHover = frame.inside and backBox:containsPoint(frame.pointer) -- 2418
	if frame.back or frame.rightClick or frame.keys.confirm and not (frame.click and hitTab >= 0) or frame.click and backHover then -- 2418
		self:emitSound("back") -- 2420
		return {type = "backTitle"} -- 2421
	end -- 2421
	uiDraw:drawRect( -- 2423
		Rect(0, 0, w, h), -- 2423
		Color(10, 12, 19, 204) -- 2423
	) -- 2423
	local guide = target:controlsGuideRows(self.controlsTab) -- 2425
	local topHeadY = h - 66 - frame.safe.top * 0.35 -- 2426
	texts:put( -- 2427
		"banner", -- 2427
		"执器要诀", -- 2427
		marginX, -- 2427
		topHeadY, -- 2427
		toColor(PALETTE.textBright), -- 2427
		0, -- 2427
		0.5, -- 2427
		"Left", -- 2427
		4.5, -- 2427
		0.96, -- 2427
		0.1 -- 2427
	) -- 2427
	texts:put( -- 2428
		"xs", -- 2428
		guide.subtitle, -- 2428
		marginX + 196, -- 2428
		topHeadY - 4, -- 2428
		toColor(PALETTE.textDim), -- 2428
		0, -- 2428
		0.5, -- 2428
		"Left", -- 2428
		1.8, -- 2428
		0.85, -- 2428
		0.08 -- 2428
	) -- 2428
	drawHairline( -- 2429
		uiInkDraw, -- 2429
		uiArt, -- 2429
		"ctrl_top_line", -- 2429
		w * 0.5, -- 2429
		topHeadY - 34, -- 2429
		w - marginX * 2, -- 2429
		PALETTE.silkDim, -- 2429
		0.6, -- 2429
		true, -- 2429
		2 -- 2429
	) -- 2429
	if hasMultipleTabs then -- 2429
		local ti = 0 -- 2432
		do -- 2432
			ti = 0 -- 2433
			while ti < #tabBoxes do -- 2433
				local tb = tabBoxes[ti + 1] -- 2434
				local activeTab = self.controlsTab == tabs[ti + 1].mode -- 2435
				local hoverTab = hitTab == ti -- 2436
				uiInkDraw:drawRect( -- 2437
					tb, -- 2438
					activeTab and toColor(PALETTE.rougeSoft, 150) or Color(14, 17, 25, hoverTab and 185 or 130), -- 2439
					0.9, -- 2440
					toColor(activeTab and PALETTE.rouge or (hoverTab and PALETTE.textBright or PALETTE.silkDim), activeTab and 225 or 155) -- 2441
				) -- 2441
				texts:put( -- 2443
					"xs", -- 2444
					tabs[ti + 1].label, -- 2445
					tb.x + tb.width * 0.5, -- 2446
					tb.y + tb.height * 0.5, -- 2447
					toColor(activeTab and PALETTE.textBright or PALETTE.textMid), -- 2448
					0.5, -- 2449
					0.5, -- 2450
					"Center", -- 2451
					0.8, -- 2452
					activeTab and 0.98 or 0.82, -- 2453
					0.08 -- 2454
				) -- 2454
				ti = ti + 1 -- 2433
			end -- 2433
		end -- 2433
	end -- 2433
	local extraH = math.max(0, h - 720) -- 2459
	local areaY = 114 + frame.safe.bottom * 0.4 -- 2460
	local areaH = h - 244 - frame.safe.top * 0.35 - frame.safe.bottom * 0.4 -- 2461
	drawFiligreeCorners( -- 2462
		uiInkDraw, -- 2462
		uiArt, -- 2462
		"ctrl_outer", -- 2462
		marginX, -- 2462
		areaY, -- 2462
		w - marginX * 2, -- 2462
		areaH, -- 2462
		PALETTE.silkDim, -- 2462
		0.52, -- 2462
		34, -- 2462
		false, -- 2462
		2 -- 2462
	) -- 2462
	local midX = w * 0.5 -- 2464
	uiArt:tryPlace( -- 2465
		"ink_vstream", -- 2465
		"ctrl_mid_stream", -- 2465
		midX, -- 2465
		areaY + areaH * 0.5, -- 2465
		32, -- 2465
		areaH - 18, -- 2465
		{ -- 2465
			color = toColor(PALETTE.silkDim), -- 2466
			opacity = 0.52, -- 2466
			layer = 1 -- 2466
		} -- 2466
	) -- 2466
	drawBlossomDot( -- 2468
		uiInkDraw, -- 2468
		uiArt, -- 2468
		"ctrl_mid_dot", -- 2468
		midX, -- 2468
		areaY + areaH * 0.5, -- 2468
		11, -- 2468
		PALETTE.silkLine, -- 2468
		0.62, -- 2468
		3 -- 2468
	) -- 2468
	local leftColX = marginX + 34 -- 2470
	local colW = midX - leftColX - 42 -- 2471
	local headY = areaY + areaH - 34 -- 2472
	local rowStep = 52 + extraH * 0.08 -- 2473
	drawBlossomDot( -- 2475
		uiInkDraw, -- 2475
		uiArt, -- 2475
		"ctrl_l_dot", -- 2475
		leftColX + 8, -- 2475
		headY, -- 2475
		12, -- 2475
		PALETTE.cyan, -- 2475
		0.88, -- 2475
		3 -- 2475
	) -- 2475
	texts:put( -- 2476
		"md", -- 2476
		"周戍 · 护送与交锋", -- 2476
		leftColX + 26, -- 2476
		headY, -- 2476
		toColor(PALETTE.cyanCore), -- 2476
		0, -- 2476
		0.5, -- 2476
		"Left", -- 2476
		2.4, -- 2476
		0.98, -- 2476
		0.08 -- 2476
	) -- 2476
	drawHairline( -- 2477
		uiInkDraw, -- 2477
		uiArt, -- 2477
		"ctrl_l_line", -- 2477
		leftColX + colW * 0.5, -- 2477
		headY - 24, -- 2477
		colW, -- 2477
		PALETTE.cyanDim, -- 2477
		0.58, -- 2477
		false, -- 2477
		2 -- 2477
	) -- 2477
	local i = 0 -- 2479
	local keycapW = 160 -- 2480
	do -- 2480
		i = 0 -- 2481
		while i < #guide.soldierRows do -- 2481
			local ry = headY - 66 - i * rowStep -- 2482
			drawSilkKeycap( -- 2483
				uiInkDraw, -- 2483
				texts, -- 2483
				leftColX + 2, -- 2483
				ry - 13, -- 2483
				keycapW, -- 2483
				26, -- 2483
				guide.soldierRows[i + 1][1], -- 2483
				PALETTE.cyan, -- 2483
				0.92, -- 2483
				false -- 2483
			) -- 2483
			texts:put( -- 2484
				"sm", -- 2484
				guide.soldierRows[i + 1][2], -- 2484
				leftColX + keycapW + 16, -- 2484
				ry, -- 2484
				toColor(PALETTE.textBright), -- 2484
				0, -- 2484
				0.5, -- 2484
				"Left", -- 2484
				0.8, -- 2484
				0.92, -- 2484
				0.08 -- 2484
			) -- 2484
			i = i + 1 -- 2481
		end -- 2481
	end -- 2481
	local rightColX = midX + 44 -- 2487
	drawBlossomDot( -- 2488
		uiInkDraw, -- 2488
		uiArt, -- 2488
		"ctrl_r_dot", -- 2488
		rightColX + 8, -- 2488
		headY, -- 2488
		12, -- 2488
		PALETTE.amber, -- 2488
		0.88, -- 2488
		3 -- 2488
	) -- 2488
	texts:put( -- 2489
		"md", -- 2489
		"小满 · 潜行与寻路", -- 2489
		rightColX + 26, -- 2489
		headY, -- 2489
		toColor(PALETTE.amberCore), -- 2489
		0, -- 2489
		0.5, -- 2489
		"Left", -- 2489
		2.4, -- 2489
		0.98, -- 2489
		0.08 -- 2489
	) -- 2489
	drawHairline( -- 2490
		uiInkDraw, -- 2490
		uiArt, -- 2490
		"ctrl_r_line", -- 2490
		rightColX + colW * 0.5, -- 2490
		headY - 24, -- 2490
		colW, -- 2490
		PALETTE.amberDim, -- 2490
		0.58, -- 2490
		false, -- 2490
		2 -- 2490
	) -- 2490
	do -- 2490
		i = 0 -- 2492
		while i < #guide.childRows do -- 2492
			local ry = headY - 66 - i * rowStep -- 2493
			drawSilkKeycap( -- 2494
				uiInkDraw, -- 2494
				texts, -- 2494
				rightColX + 2, -- 2494
				ry - 13, -- 2494
				keycapW, -- 2494
				26, -- 2494
				guide.childRows[i + 1][1], -- 2494
				PALETTE.amber, -- 2494
				0.92, -- 2494
				false -- 2494
			) -- 2494
			texts:put( -- 2495
				"sm", -- 2495
				guide.childRows[i + 1][2], -- 2495
				rightColX + keycapW + 16, -- 2495
				ry, -- 2495
				toColor(PALETTE.textBright), -- 2495
				0, -- 2495
				0.5, -- 2495
				"Left", -- 2495
				0.8, -- 2495
				0.92, -- 2495
				0.08 -- 2495
			) -- 2495
			i = i + 1 -- 2492
		end -- 2492
	end -- 2492
	local ctrlBackKey = frame.mode == "gamepad" and (target:keyTagFor("back", "gamepad", frame.layout) .. " / ") .. target:keyTagFor("confirm", "gamepad", frame.layout) or (frame.mode == "touch" and "返回" or "ESC / ENTER") -- 2498
	local ctrlRightHint = target:controlsFooterRightHint(frame.mode) -- 2501
	local keyW = frame.mode == "touch" and 76 or 110 -- 2502
	drawSilkKeycap( -- 2503
		uiInkDraw, -- 2503
		texts, -- 2503
		backX, -- 2503
		backY + 5, -- 2503
		keyW, -- 2503
		24, -- 2503
		ctrlBackKey, -- 2503
		backHover and PALETTE.rouge or PALETTE.silkDim, -- 2503
		0.92, -- 2503
		backHover -- 2503
	) -- 2503
	texts:put( -- 2504
		"sm", -- 2504
		backLabel, -- 2504
		backX + keyW + 12, -- 2504
		backY + 17, -- 2504
		toColor(backHover and PALETTE.textBright or PALETTE.textMid), -- 2504
		0, -- 2504
		0.5, -- 2504
		"Left", -- 2504
		1.8, -- 2504
		0.92, -- 2504
		0.08 -- 2504
	) -- 2504
	texts:put( -- 2505
		"xs", -- 2505
		ctrlRightHint, -- 2505
		w - marginX, -- 2505
		backY + 17, -- 2505
		toColor(PALETTE.textDim), -- 2505
		1, -- 2505
		0.5, -- 2505
		"Right", -- 2505
		1.2, -- 2505
		0.78, -- 2505
		0.08 -- 2505
	) -- 2505
	return {type = "none"} -- 2507
end -- 2365
function MenuRenderer.prototype.drawPauseSettings(self, frame, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2511
	if frame.back then -- 2511
		self:emitSound("back") -- 2523
		return true -- 2524
	end -- 2524
	local target = getActiveTarget() -- 2527
	local rows = target:settingsRows() -- 2528
	local s = input.settings -- 2529
	if self.settingsSelected >= #rows then -- 2529
		self.settingsSelected = 0 -- 2531
	end -- 2531
	uiDraw:drawRect( -- 2534
		Rect(0, 0, w, h), -- 2534
		Color(10, 12, 19, 206) -- 2534
	) -- 2534
	local marginX = math.max( -- 2536
		96, -- 2536
		56 + math.max(frame.safe.left, frame.safe.right) -- 2536
	) -- 2536
	local topHeadY = h - 52 - frame.safe.top * 0.35 -- 2537
	local topLineY = topHeadY - 28 -- 2538
	texts:put( -- 2539
		"banner", -- 2539
		target:settingsHeaderTitle(), -- 2539
		marginX, -- 2539
		topHeadY, -- 2539
		toColor(PALETTE.textBright), -- 2539
		0, -- 2539
		0.5, -- 2539
		"Left", -- 2539
		4, -- 2539
		0.96, -- 2539
		0.1 -- 2539
	) -- 2539
	local curSummary = target:settingsHeaderSummary(input.inputMode, s) -- 2540
	texts:put( -- 2541
		"xs", -- 2541
		curSummary, -- 2541
		marginX + 224, -- 2541
		topHeadY - 4, -- 2541
		toColor(PALETTE.amberCore), -- 2541
		0, -- 2541
		0.5, -- 2541
		"Left", -- 2541
		1.4, -- 2541
		0.88, -- 2541
		0.08 -- 2541
	) -- 2541
	drawHairline( -- 2542
		uiInkDraw, -- 2542
		uiArt, -- 2542
		"set_top_line", -- 2542
		w * 0.5, -- 2542
		topLineY, -- 2542
		w - marginX * 2, -- 2542
		PALETTE.silkDim, -- 2542
		0.6, -- 2542
		true, -- 2542
		2 -- 2542
	) -- 2542
	local panelW = math.min(760, w - marginX * 2) -- 2544
	local panelX = (w - panelW) * 0.5 -- 2545
	local touchRows = frame.mode == "touch" -- 2546
	local baseRowH = touchRows and 38 or 34 -- 2547
	local defaultStep = #rows <= 6 and 48 or (touchRows and 41 or 39) -- 2548
	local topListY = topLineY - 12 -- 2550
	local footerClearY = 42 + frame.safe.bottom * 0.45 + 22 -- 2551
	local availListH = math.max(140, topListY - footerClearY) -- 2552
	local rowStep = #rows > 0 and math.min( -- 2553
		defaultStep, -- 2554
		math.floor(availListH / #rows) -- 2554
	) or defaultStep -- 2554
	local rowH = math.min( -- 2556
		baseRowH, -- 2556
		math.max(25, rowStep - 4) -- 2556
	) -- 2556
	local firstY = topListY - rowH -- 2557
	local boxes = {} -- 2559
	local i = 0 -- 2560
	do -- 2560
		i = 0 -- 2561
		while i < #rows do -- 2561
			boxes[#boxes + 1] = Rect(panelX, firstY - i * rowStep, panelW, rowH) -- 2562
			i = i + 1 -- 2561
		end -- 2561
	end -- 2561
	local decMinX = panelX + panelW - (touchRows and 286 or 210) -- 2564
	local incMinX = panelX + panelW - (touchRows and 145 or 96) -- 2565
	local hoverRow = hitIndex(boxes, frame.pointer, frame.inside) -- 2566
	local wheelOnValueRow = frame.wheelY ~= 0 and hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" -- 2567
	local prevSetSel = self.settingsSelected -- 2568
	self.settingsSelected = self:verticalSelection(self.settingsSelected, boxes, frame, not wheelOnValueRow) -- 2569
	if self.settingsSelected ~= prevSetSel then -- 2569
		self:emitSound("hover") -- 2571
	end -- 2571
	local function applyDelta(rowId, delta) -- 2574
		local res = target:applySettingsDelta(rowId, delta, s, input) -- 2575
		if res == "back" then -- 2575
			self:emitSound("back") -- 2577
			return true -- 2578
		end -- 2578
		if res == "audio" and self.onAudioSettingsChanged ~= nil then -- 2578
			self:onAudioSettingsChanged(input) -- 2581
		end -- 2581
		if res == "assist" and self.onAssistSettingsChanged ~= nil then -- 2581
			self:onAssistSettingsChanged(input) -- 2584
		end -- 2584
		if res == "control" and self.onControlSettingsChanged ~= nil then -- 2584
			self:onControlSettingsChanged(input, rowId) -- 2587
		end -- 2587
		if res == "viewport" and self.onViewportSettingsChanged ~= nil then -- 2587
			self:onViewportSettingsChanged(input) -- 2590
		end -- 2590
		if res == "display" then -- 2590
			if self.onToggleFullscreen ~= nil then -- 2590
				self:onToggleFullscreen() -- 2594
			elseif canToggleFullscreen() then -- 2594
				do -- 2594
					pcall(function() -- 2594
						App.fullScreen = not App.fullScreen -- 2597
					end) -- 2597
				end -- 2597
			end -- 2597
		end -- 2597
		if res ~= "none" then -- 2597
			self:emitSound("toggle") -- 2604
		end -- 2604
		return false -- 2606
	end -- 2574
	do -- 2574
		i = 0 -- 2609
		while i < #rows do -- 2609
			local row = rows[i + 1] -- 2610
			local box = boxes[i + 1] -- 2611
			local cy = box.y + box.height * 0.5 -- 2612
			local active = self.settingsSelected == i -- 2613
			if active then -- 2613
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2616
				drawSilkRibbon( -- 2617
					uiDraw, -- 2617
					uiArt, -- 2617
					"set_rib_" .. tostring(i), -- 2617
					panelX + panelW * 0.5, -- 2617
					cy, -- 2617
					panelW + 24, -- 2617
					rowH, -- 2617
					PALETTE.rougeSoft, -- 2617
					0.48 * breathe, -- 2617
					0 -- 2617
				) -- 2617
				drawHairline( -- 2618
					uiInkDraw, -- 2618
					uiArt, -- 2618
					"set_line_" .. tostring(i), -- 2618
					panelX + panelW * 0.5, -- 2618
					box.y + 3, -- 2618
					panelW - 24, -- 2618
					PALETTE.silkLine, -- 2618
					0.42 * breathe, -- 2618
					false, -- 2618
					2 -- 2618
				) -- 2618
				drawBlossomDot( -- 2619
					uiInkDraw, -- 2619
					uiArt, -- 2619
					"set_dot_" .. tostring(i), -- 2619
					panelX + 18, -- 2619
					cy, -- 2619
					14, -- 2619
					PALETTE.rouge, -- 2619
					0.96, -- 2619
					4 -- 2619
				) -- 2619
				fillRadialGlow( -- 2620
					uiGlow, -- 2620
					panelX + 18, -- 2620
					cy, -- 2620
					20, -- 2620
					14, -- 2620
					toColor(PALETTE.rouge, 24 * breathe), -- 2620
					Color(182, 58, 56, 0), -- 2620
					10 -- 2620
				) -- 2620
			else -- 2620
				drawBlossomDot( -- 2622
					uiInkDraw, -- 2622
					uiArt, -- 2622
					"set_dot_" .. tostring(i), -- 2622
					panelX + 18, -- 2622
					cy, -- 2622
					7, -- 2622
					PALETTE.silkDim, -- 2622
					0.42, -- 2622
					3 -- 2622
				) -- 2622
			end -- 2622
			texts:put( -- 2625
				"sm", -- 2626
				row.title, -- 2627
				panelX + 42, -- 2628
				cy, -- 2629
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2630
				0, -- 2631
				0.5, -- 2632
				"Left", -- 2633
				active and 2.4 or 1.6, -- 2634
				active and 1 or 0.88, -- 2635
				0.08 -- 2636
			) -- 2636
			local rawVal = target:settingsValueText(row.id, s, input.inputMode) -- 2639
			local val = row.id == "aspectMode" and input:getStageViewport().isPortrait and rawVal .. "（横屏生效）" or rawVal -- 2640
			if val ~= "" then -- 2640
				local hoverDec = hoverRow == i and frame.pointer.x >= decMinX and frame.pointer.x < incMinX -- 2644
				local hoverInc = hoverRow == i and frame.pointer.x >= incMinX -- 2645
				local valCol = active and PALETTE.amberCore or PALETTE.cyanCore -- 2646
				if frame.mode == "touch" then -- 2646
					local decRect = Rect(decMinX, box.y + 2, 46, box.height - 4) -- 2648
					local incRect = Rect(panelX + panelW - 50, box.y + 2, 46, box.height - 4) -- 2649
					uiInkDraw:drawRect( -- 2650
						decRect, -- 2650
						hoverDec and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 2650
						0.9, -- 2650
						toColor(hoverDec and PALETTE.amberCore or PALETTE.silkDim, hoverDec and 210 or 125) -- 2650
					) -- 2650
					uiInkDraw:drawRect( -- 2651
						incRect, -- 2651
						hoverInc and toColor(PALETTE.rougeSoft, 120) or Color(18, 22, 32, 165), -- 2651
						0.9, -- 2651
						toColor(hoverInc and PALETTE.amberCore or PALETTE.silkDim, hoverInc and 210 or 125) -- 2651
					) -- 2651
					texts:put( -- 2652
						"sm", -- 2652
						"-", -- 2652
						decRect.x + decRect.width * 0.5, -- 2652
						cy, -- 2652
						toColor(PALETTE.textBright), -- 2652
						0.5, -- 2652
						0.5, -- 2652
						"Center", -- 2652
						0.4, -- 2652
						0.95, -- 2652
						0.06 -- 2652
					) -- 2652
					texts:put( -- 2653
						"sm", -- 2653
						"+", -- 2653
						incRect.x + incRect.width * 0.5, -- 2653
						cy, -- 2653
						toColor(PALETTE.textBright), -- 2653
						0.5, -- 2653
						0.5, -- 2653
						"Center", -- 2653
						0.4, -- 2653
						0.95, -- 2653
						0.06 -- 2653
					) -- 2653
					local valCenterX = (decRect.x + decRect.width + incRect.x) * 0.5 -- 2654
					texts:put( -- 2655
						"sm", -- 2655
						val, -- 2655
						valCenterX, -- 2655
						cy, -- 2655
						toColor(valCol), -- 2655
						0.5, -- 2655
						0.5, -- 2655
						"Center", -- 2655
						0.8, -- 2655
						active and 1 or 0.88, -- 2655
						0.08 -- 2655
					) -- 2655
				else -- 2655
					if hoverDec then -- 2655
						uiInkDraw:drawRect( -- 2658
							Rect(decMinX, box.y + 4, incMinX - decMinX - 4, box.height - 8), -- 2658
							toColor(PALETTE.rougeSoft, 90), -- 2658
							0.8, -- 2658
							toColor(PALETTE.amberCore, 165) -- 2658
						) -- 2658
					elseif hoverInc then -- 2658
						uiInkDraw:drawRect( -- 2660
							Rect(incMinX + 4, box.y + 4, panelX + panelW - incMinX - 8, box.height - 8), -- 2660
							toColor(PALETTE.rougeSoft, 90), -- 2660
							0.8, -- 2660
							toColor(PALETTE.amberCore, 165) -- 2660
						) -- 2660
					end -- 2660
					local decorated = (active or hoverRow == i) and ("‹  " .. val) .. "  ›" or val -- 2662
					texts:put( -- 2663
						"sm", -- 2663
						decorated, -- 2663
						panelX + panelW - 24, -- 2663
						cy, -- 2663
						toColor(valCol), -- 2663
						1, -- 2663
						0.5, -- 2663
						"Right", -- 2663
						1, -- 2663
						active and 1 or 0.86, -- 2663
						0.08 -- 2663
					) -- 2663
				end -- 2663
			end -- 2663
			i = i + 1 -- 2609
		end -- 2609
	end -- 2609
	local backY = 40 + frame.safe.bottom * 0.45 -- 2668
	local hint = target:settingsFooterHint(frame.mode, frame.layout) -- 2669
	texts:put( -- 2670
		"xs", -- 2670
		hint, -- 2670
		w * 0.5, -- 2670
		backY + 14, -- 2670
		toColor(PALETTE.textDim), -- 2670
		0.5, -- 2670
		0.5, -- 2670
		"Center", -- 2670
		1.2, -- 2670
		0.84, -- 2670
		0.08 -- 2670
	) -- 2670
	if frame.rightClick then -- 2670
		if hoverRow >= 0 and rows[hoverRow + 1].id ~= "back" then -- 2670
			self.settingsSelected = hoverRow -- 2674
			applyDelta(rows[hoverRow + 1].id, -1) -- 2675
			self:resetInput() -- 2676
			return false -- 2677
		end -- 2677
		self:emitSound("back") -- 2679
		return true -- 2680
	end -- 2680
	if wheelOnValueRow then -- 2680
		self.settingsSelected = hoverRow -- 2683
		applyDelta(rows[hoverRow + 1].id, frame.wheelY > 0 and 1 or -1) -- 2684
		self:resetInput() -- 2685
		return false -- 2686
	end -- 2686
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2689
	if hit >= 0 then -- 2689
		self.settingsSelected = hit -- 2691
		local rowId = rows[hit + 1].id -- 2692
		local clickDelta = 2 -- 2693
		if rowId ~= "back" then -- 2693
			if frame.pointer.x >= decMinX and frame.pointer.x < incMinX then -- 2693
				clickDelta = -1 -- 2696
			elseif frame.pointer.x >= incMinX then -- 2696
				clickDelta = 1 -- 2698
			end -- 2698
		end -- 2698
		if applyDelta(rowId, clickDelta) then -- 2698
			return true -- 2702
		end -- 2702
		self:resetInput() -- 2704
		return false -- 2705
	end -- 2705
	if frame.keys.left or frame.prevTab then -- 2705
		local id = rows[self.settingsSelected + 1].id -- 2708
		if id ~= "back" then -- 2708
			applyDelta(id, -1) -- 2710
			self:resetInput() -- 2711
		end -- 2711
		return false -- 2713
	end -- 2713
	if frame.keys.right or frame.nextTab then -- 2713
		local id = rows[self.settingsSelected + 1].id -- 2716
		if id ~= "back" then -- 2716
			applyDelta(id, 1) -- 2718
			self:resetInput() -- 2719
		end -- 2719
		return false -- 2721
	end -- 2721
	if frame.keys.confirm then -- 2721
		local id = rows[self.settingsSelected + 1].id -- 2724
		if applyDelta(id, 2) then -- 2724
			return true -- 2726
		end -- 2726
		self:resetInput() -- 2728
		return false -- 2729
	end -- 2729
	return false -- 2731
end -- 2511
function MenuRenderer.prototype.updateAndDrawPause(self, dt, input, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h, uiScale, assistHintsEnabled, onToggleAssist, safeUi, isMaleRoguelike, showLedgerEntry, onOpenLedger, canSaveSlots) -- 2739
	if assistHintsEnabled == nil then -- 2739
		assistHintsEnabled = true -- 2750
	end -- 2750
	if safeUi == nil then -- 2750
		safeUi = ZERO_SAFE_INSETS -- 2752
	end -- 2752
	if isMaleRoguelike == nil then -- 2752
		isMaleRoguelike = false -- 2753
	end -- 2753
	if showLedgerEntry == nil then -- 2753
		showLedgerEntry = false -- 2754
	end -- 2754
	if canSaveSlots == nil then -- 2754
		canSaveSlots = false -- 2756
	end -- 2756
	self.time = self.time + dt -- 2758
	local frame = self:readFrame(input, uiScale, safeUi) -- 2759
	if self.unsavedExit ~= nil then -- 2759
		return self:drawUnsavedExit( -- 2762
			self.unsavedExit, -- 2762
			frame, -- 2762
			uiDraw, -- 2762
			uiInkDraw, -- 2762
			uiArt, -- 2762
			texts, -- 2762
			w, -- 2762
			h -- 2762
		) -- 2762
	end -- 2762
	if self.pauseShowControls then -- 2762
		local ctrlAct = self:drawControls( -- 2766
			frame, -- 2766
			uiDraw, -- 2766
			uiInkDraw, -- 2766
			uiArt, -- 2766
			uiGlow, -- 2766
			texts, -- 2766
			w, -- 2766
			h, -- 2766
			"返回暂停" -- 2766
		) -- 2766
		if ctrlAct.type == "backTitle" then -- 2766
			self.pauseShowControls = false -- 2768
			self:resetInput() -- 2769
		end -- 2769
		return {type = "none"} -- 2771
	end -- 2771
	if self.pauseShowSettings then -- 2771
		if self:drawPauseSettings( -- 2771
			frame, -- 2775
			input, -- 2775
			uiDraw, -- 2775
			uiInkDraw, -- 2775
			uiArt, -- 2775
			uiGlow, -- 2775
			texts, -- 2775
			w, -- 2775
			h -- 2775
		) then -- 2775
			self.pauseShowSettings = false -- 2776
			self:resetInput() -- 2777
		end -- 2777
		return {type = "none"} -- 2779
	end -- 2779
	if self.pauseShowSaves then -- 2779
		local saveAct = self:drawSavesPanel( -- 2783
			frame, -- 2783
			uiDraw, -- 2783
			uiInkDraw, -- 2783
			uiArt, -- 2783
			uiGlow, -- 2783
			texts, -- 2783
			w, -- 2783
			h, -- 2783
			true, -- 2783
			canSaveSlots -- 2783
		) -- 2783
		if saveAct.type == "backPause" then -- 2783
			self.pauseShowSaves = false -- 2785
			self:resetInput() -- 2786
			return {type = "none"} -- 2787
		end -- 2787
		if saveAct.type == "loadSlot" then -- 2787
			self.pauseShowSaves = false -- 2790
			return saveAct -- 2791
		end -- 2791
		return saveAct -- 2793
	end -- 2793
	if frame.back or frame.rightClick then -- 2793
		self.pauseShowControls = false -- 2797
		self.pauseShowSettings = false -- 2798
		self.pauseShowSaves = false -- 2799
		self:emitSound("pauseClose") -- 2800
		return {type = "resume"} -- 2801
	end -- 2801
	local allowFs = canToggleFullscreen() -- 2804
	local allowQuit = canQuitApp() -- 2805
	local pauseItems = __TS__ArrayFilter( -- 2806
		PAUSE_ITEMS, -- 2806
		function(____, item) return (item.id ~= "fullscreen" or allowFs) and (item.id ~= "quit" or allowQuit) and (item.id ~= "ledger" or showLedgerEntry) end -- 2806
	) -- 2806
	if self.pauseSelected >= #pauseItems then -- 2806
		self.pauseSelected = 0 -- 2812
	end -- 2812
	uiDraw:drawRect( -- 2815
		Rect(0, 0, w, h), -- 2815
		Color(8, 10, 16, 102) -- 2815
	) -- 2815
	fillHGradRect( -- 2816
		uiDraw, -- 2816
		0, -- 2816
		0, -- 2816
		w * 0.27 + frame.safe.left, -- 2816
		h, -- 2816
		Color(9, 11, 18, 232), -- 2816
		Color(10, 13, 21, 198) -- 2816
	) -- 2816
	fillHGradRect( -- 2817
		uiDraw, -- 2817
		w * 0.27 + frame.safe.left, -- 2817
		0, -- 2817
		w * 0.21, -- 2817
		h, -- 2817
		Color(10, 13, 21, 198), -- 2817
		Color(10, 13, 21, 0) -- 2817
	) -- 2817
	local menuX = 110 + frame.safe.left * 0.6 -- 2819
	local veryCompact = #pauseItems >= 10 -- 2820
	local compact = #pauseItems > 8 -- 2821
	local headY = (veryCompact and h - 92 or (compact and h - 114 or h - 146)) - frame.safe.top * 0.35 -- 2822
	uiArt:tryPlace( -- 2823
		"ink_vstream", -- 2823
		"pause_vstream", -- 2823
		menuX - 32, -- 2823
		h * 0.5, -- 2823
		34, -- 2823
		h * 0.78, -- 2823
		{ -- 2823
			color = toColor(PALETTE.silkDim), -- 2824
			opacity = 0.48, -- 2824
			layer = 1 -- 2824
		} -- 2824
	) -- 2824
	drawMistCurve( -- 2826
		uiArt, -- 2826
		"pause_mist", -- 2826
		menuX + 118, -- 2826
		headY - 8, -- 2826
		290, -- 2826
		72, -- 2826
		PALETTE.jadeMist, -- 2826
		0.2, -- 2826
		-1 -- 2826
	) -- 2826
	texts:put( -- 2828
		"banner", -- 2828
		"暂歇", -- 2828
		menuX + 16, -- 2828
		headY, -- 2828
		toColor(PALETTE.textBright), -- 2828
		0, -- 2828
		0.5, -- 2828
		"Left", -- 2828
		10, -- 2828
		0.98, -- 2828
		0.1 -- 2828
	) -- 2828
	texts:put( -- 2829
		"xs", -- 2829
		"月夜暂驻 · 卷页留痕", -- 2829
		menuX + 18, -- 2829
		headY - 36, -- 2829
		toColor(PALETTE.textDim), -- 2829
		0, -- 2829
		0.5, -- 2829
		"Left", -- 2829
		2, -- 2829
		0.8, -- 2829
		0.08 -- 2829
	) -- 2829
	drawHairline( -- 2830
		uiInkDraw, -- 2830
		uiArt, -- 2830
		"pause_div", -- 2830
		menuX + 124, -- 2830
		headY - 56, -- 2830
		240, -- 2830
		PALETTE.silkDim, -- 2830
		0.58, -- 2830
		true, -- 2830
		2 -- 2830
	) -- 2830
	local touchPause = frame.mode == "touch" -- 2832
	local rowStep = veryCompact and (touchPause and 39 or 37) or (compact and 42 or 46) -- 2833
	local rowH = veryCompact and (touchPause and 36 or 32) or (compact and (touchPause and 40 or 36) or 38) -- 2834
	local firstY = veryCompact and headY - 88 or (compact and headY - 106 or headY - 120) -- 2835
	local boxes = {} -- 2836
	local i = 0 -- 2837
	do -- 2837
		i = 0 -- 2838
		while i < #pauseItems do -- 2838
			boxes[#boxes + 1] = Rect(menuX - 10, firstY - i * rowStep, 286, rowH) -- 2839
			i = i + 1 -- 2838
		end -- 2838
	end -- 2838
	local prevPauseSel = self.pauseSelected -- 2841
	self.pauseSelected = self:verticalSelection(self.pauseSelected, boxes, frame) -- 2842
	if self.pauseSelected ~= prevPauseSel then -- 2842
		self:emitSound("hover") -- 2844
	end -- 2844
	do -- 2844
		i = 0 -- 2847
		while i < #pauseItems do -- 2847
			local iy = boxes[i + 1].y -- 2848
			local active = self.pauseSelected == i -- 2849
			local cy = iy + rowH * 0.5 -- 2850
			local shiftX = active and 10 or 0 -- 2851
			local item = pauseItems[i + 1] -- 2852
			local label = item.zh -- 2853
			if item.id == "retry" and isMaleRoguelike then -- 2853
				label = "重开本轮护送" -- 2855
			elseif item.id == "assist" then -- 2855
				label = assistHintsEnabled and "按键辅助：开" or "按键辅助：关" -- 2857
			elseif item.id == "fullscreen" then -- 2857
				label = App.fullScreen and "显示：全屏" or "显示：窗口" -- 2859
			elseif item.id == "settings" then -- 2859
				label = getActiveTarget():settingsPauseLabel(input.settings) -- 2861
			end -- 2861
			if active then -- 2861
				local breathe = 0.84 + 0.16 * math.sin(self.time * 2.4) -- 2865
				drawSilkRibbon( -- 2866
					uiDraw, -- 2866
					uiArt, -- 2866
					"pause_rib_" .. tostring(i), -- 2866
					menuX + 116, -- 2866
					cy, -- 2866
					282, -- 2866
					rowH, -- 2866
					PALETTE.rougeSoft, -- 2866
					0.54 * breathe, -- 2866
					0 -- 2866
				) -- 2866
				drawHairline( -- 2867
					uiInkDraw, -- 2867
					uiArt, -- 2867
					"pause_line_" .. tostring(i), -- 2867
					menuX + 106, -- 2867
					iy + 3, -- 2867
					210, -- 2867
					PALETTE.silkLine, -- 2867
					0.42 * breathe, -- 2867
					false, -- 2867
					2 -- 2867
				) -- 2867
				drawBlossomDot( -- 2868
					uiInkDraw, -- 2868
					uiArt, -- 2868
					"pause_dot_" .. tostring(i), -- 2868
					menuX + 12, -- 2868
					cy, -- 2868
					15, -- 2868
					PALETTE.rouge, -- 2868
					0.96, -- 2868
					4 -- 2868
				) -- 2868
				fillRadialGlow( -- 2869
					uiGlow, -- 2869
					menuX + 12, -- 2869
					cy, -- 2869
					22, -- 2869
					16, -- 2869
					toColor(PALETTE.rouge, 26 * breathe), -- 2869
					Color(182, 58, 56, 0), -- 2869
					10 -- 2869
				) -- 2869
			else -- 2869
				drawBlossomDot( -- 2871
					uiInkDraw, -- 2871
					uiArt, -- 2871
					"pause_dot_" .. tostring(i), -- 2871
					menuX + 12, -- 2871
					cy, -- 2871
					8, -- 2871
					PALETTE.silkDim, -- 2871
					0.4, -- 2871
					3 -- 2871
				) -- 2871
			end -- 2871
			texts:put( -- 2874
				compact and "sm" or "md", -- 2875
				label, -- 2876
				menuX + 32 + shiftX, -- 2877
				cy, -- 2878
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 2879
				0, -- 2880
				0.5, -- 2881
				"Left", -- 2882
				active and 3.4 or 2.2, -- 2883
				active and 1 or 0.88, -- 2884
				0.1 -- 2885
			) -- 2885
			i = i + 1 -- 2847
		end -- 2847
	end -- 2847
	local pauseFooter = getActiveTarget():pauseFooterHint(frame.mode, frame.layout) -- 2889
	texts:put( -- 2890
		"xs", -- 2890
		pauseFooter, -- 2890
		menuX + 12, -- 2890
		38 + frame.safe.bottom * 0.4, -- 2890
		toColor(PALETTE.textDim), -- 2890
		0, -- 2890
		0.5, -- 2890
		"Left", -- 2890
		1.2, -- 2890
		0.86, -- 2890
		0.08 -- 2890
	) -- 2890
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 2892
	if hit >= 0 or frame.keys.confirm then -- 2892
		local idx = hit >= 0 and hit or self.pauseSelected -- 2894
		local id = pauseItems[idx + 1].id -- 2895
		if id == "controls" then -- 2895
			self.pauseShowControls = true -- 2897
			self:emitSound("confirm") -- 2898
			self:resetInput() -- 2899
			return {type = "none"} -- 2900
		end -- 2900
		if id == "settings" then -- 2900
			self:openPauseSettings() -- 2903
			self:emitSound("confirm") -- 2904
			return {type = "none"} -- 2905
		end -- 2905
		if id == "saves" then -- 2905
			self:openSaves(true) -- 2908
			self:emitSound("confirm") -- 2909
			return {type = "none"} -- 2910
		end -- 2910
		if id == "ledger" then -- 2910
			if onOpenLedger ~= nil then -- 2910
				onOpenLedger() -- 2914
			end -- 2914
			self.pauseShowControls = false -- 2916
			self.pauseShowSettings = false -- 2917
			self:emitSound("confirm") -- 2918
			return {type = "resume"} -- 2919
		end -- 2919
		if id == "assist" then -- 2919
			if onToggleAssist ~= nil then -- 2919
				onToggleAssist() -- 2923
			end -- 2923
			self:emitSound("toggle") -- 2925
			self:resetInput() -- 2926
			return {type = "none"} -- 2927
		end -- 2927
		if id == "fullscreen" then -- 2927
			self:emitSound("toggle") -- 2930
			self:resetInput() -- 2931
			return {type = "toggleFullscreen"} -- 2932
		end -- 2932
		self.pauseShowControls = false -- 2934
		self.pauseShowSettings = false -- 2935
		if id == "resume" then -- 2935
			self:emitSound("pauseClose") -- 2936
			return {type = "resume"} -- 2936
		end -- 2936
		if id == "retry" then -- 2936
			self:emitSound("confirm") -- 2937
			return {type = "retry"} -- 2937
		end -- 2937
		if id == "chapters" then -- 2937
			self:emitSound("confirm") -- 2938
			return {type = "openChapters"} -- 2938
		end -- 2938
		if id == "quit" then -- 2938
			self:emitSound("back") -- 2939
			return {type = "quit"} -- 2939
		end -- 2939
		self:emitSound("back") -- 2940
		return {type = "toTitle"} -- 2941
	end -- 2941
	return {type = "none"} -- 2943
end -- 2739
function MenuRenderer.prototype.drawEpilogue(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 2950
	if frame.back or frame.rightClick then -- 2950
		self:emitSound("back") -- 2961
		return {type = "backTitle"} -- 2962
	end -- 2962
	uiDraw:drawRect( -- 2966
		Rect(0, 0, w, h), -- 2966
		Color(7, 9, 15, 214) -- 2966
	) -- 2966
	local cx = w * 0.5 -- 2967
	local reunion = self.epilogueEnding == "reunion" -- 2968
	local accentCol = reunion and PALETTE.amber or PALETTE.cyan -- 2969
	drawMistCurve( -- 2970
		uiArt, -- 2970
		"ep_mist", -- 2970
		cx, -- 2970
		h * 0.62, -- 2970
		620, -- 2970
		120, -- 2970
		accentCol, -- 2970
		0.2, -- 2970
		0 -- 2970
	) -- 2970
	fillRadialGlow( -- 2971
		uiGlow, -- 2971
		cx, -- 2971
		h * 0.68, -- 2971
		220, -- 2971
		140, -- 2971
		toColor(accentCol, 28), -- 2971
		Color(10, 14, 22, 0), -- 2971
		18 -- 2971
	) -- 2971
	local titleY = h * 0.72 -- 2974
	texts:put( -- 2975
		"title", -- 2975
		"向西守望", -- 2975
		cx - 18, -- 2975
		titleY, -- 2975
		toColor(PALETTE.textBright), -- 2975
		0.5, -- 2975
		0.5, -- 2975
		"Center", -- 2975
		12, -- 2975
		0.98, -- 2975
		0.12 -- 2975
	) -- 2975
	drawLoneSeal( -- 2976
		uiInkDraw, -- 2976
		uiArt, -- 2976
		texts, -- 2976
		"ep_seal", -- 2976
		cx + 148, -- 2976
		titleY - 2, -- 2976
		24, -- 2976
		46, -- 2976
		"守", -- 2976
		"望", -- 2976
		PALETTE.sealRed, -- 2976
		PALETTE.sealText, -- 2976
		0.94, -- 2976
		4 -- 2976
	) -- 2976
	drawHairline( -- 2977
		uiInkDraw, -- 2977
		uiArt, -- 2977
		"ep_div", -- 2977
		cx, -- 2977
		titleY - 46, -- 2977
		360, -- 2977
		PALETTE.silkDim, -- 2977
		0.62, -- 2977
		true, -- 2977
		2 -- 2977
	) -- 2977
	local endingTitle = reunion and "终章 · 兄妹团圆" or "终章 · 西窗留灯" -- 2979
	local verse = reunion and "簿页两行落墨，西窗灯火犹明。山海未静，此行终归同路。" or "西窗长灯未熄，簿页末行仍空——留给城门那头仍可能走来的人。" -- 2980
	texts:put( -- 2983
		"md", -- 2983
		endingTitle, -- 2983
		cx, -- 2983
		titleY - 76, -- 2983
		toColor(PALETTE.amberCore), -- 2983
		0.5, -- 2983
		0.5, -- 2983
		"Center", -- 2983
		3.2, -- 2983
		0.96, -- 2983
		0.08 -- 2983
	) -- 2983
	texts:put( -- 2984
		"sm", -- 2984
		verse, -- 2984
		cx, -- 2984
		titleY - 114, -- 2984
		toColor(PALETTE.textMid), -- 2984
		0.5, -- 2984
		0.5, -- 2984
		"Center", -- 2984
		1, -- 2984
		0.92, -- 2984
		0.08 -- 2984
	) -- 2984
	if self.epilogueBothCleared then -- 2984
		drawSilkVeil( -- 2987
			uiDraw, -- 2987
			uiArt, -- 2987
			"ep_well_veil", -- 2987
			cx, -- 2987
			titleY - 152, -- 2987
			560, -- 2987
			30, -- 2987
			PALETTE.inkWarm, -- 2987
			0.68, -- 2987
			0 -- 2987
		) -- 2987
		texts:put( -- 2988
			"xs", -- 2988
			"双结局已通 · 回到序章寻柜之前，后院深井似有冷白微光", -- 2988
			cx, -- 2988
			titleY - 152, -- 2988
			toColor(PALETTE.cyanCore), -- 2988
			0.5, -- 2988
			0.5, -- 2988
			"Center", -- 2988
			1, -- 2988
			0.9, -- 2988
			0.08 -- 2988
		) -- 2988
	end -- 2988
	local items = {{id = "history", zh = "了解历史 · 片尾史话"}, {id = "replay", zh = "再走一遍"}, {id = "title", zh = "返回标题"}} -- 2991
	local btnW = 286 -- 2996
	local btnH = 44 -- 2997
	local gap = 14 -- 2998
	local baseY = math.max(150, h * 0.34) -- 2999
	local boxes = {} -- 3000
	local i = 0 -- 3001
	do -- 3001
		i = 0 -- 3002
		while i < #items do -- 3002
			boxes[#boxes + 1] = Rect(cx - btnW * 0.5, baseY - i * (btnH + gap), btnW, btnH) -- 3003
			i = i + 1 -- 3002
		end -- 3002
	end -- 3002
	local prevEpSel = self.epilogueSelected -- 3005
	self.epilogueSelected = self:verticalSelection(self.epilogueSelected, boxes, frame) -- 3006
	if self.epilogueSelected ~= prevEpSel then -- 3006
		self:emitSound("hover") -- 3008
	end -- 3008
	do -- 3008
		i = 0 -- 3011
		while i < #items do -- 3011
			local box = boxes[i + 1] -- 3012
			local active = self.epilogueSelected == i -- 3013
			local cy = box.y + box.height * 0.5 -- 3014
			if active then -- 3014
				local breathe = 0.86 + 0.14 * math.sin(self.time * 2.4) -- 3016
				drawSilkRibbon( -- 3017
					uiDraw, -- 3017
					uiArt, -- 3017
					"ep_rib_" .. tostring(i), -- 3017
					cx, -- 3017
					cy, -- 3017
					btnW + 24, -- 3017
					btnH, -- 3017
					PALETTE.rougeSoft, -- 3017
					0.62 * breathe, -- 3017
					0 -- 3017
				) -- 3017
				drawHairline( -- 3018
					uiInkDraw, -- 3018
					uiArt, -- 3018
					"ep_line_" .. tostring(i), -- 3018
					cx, -- 3018
					box.y + 3, -- 3018
					btnW - 44, -- 3018
					PALETTE.silkLine, -- 3018
					0.48 * breathe, -- 3018
					false, -- 3018
					2 -- 3018
				) -- 3018
				drawBlossomDot( -- 3019
					uiInkDraw, -- 3019
					uiArt, -- 3019
					"ep_dot_" .. tostring(i), -- 3019
					box.x + 22, -- 3019
					cy, -- 3019
					13, -- 3019
					PALETTE.rouge, -- 3019
					0.96, -- 3019
					4 -- 3019
				) -- 3019
			else -- 3019
				drawSilkVeil( -- 3021
					uiDraw, -- 3021
					uiArt, -- 3021
					"ep_idle_" .. tostring(i), -- 3021
					cx, -- 3021
					cy, -- 3021
					btnW, -- 3021
					btnH - 2, -- 3021
					PALETTE.inkWash, -- 3021
					0.58, -- 3021
					0 -- 3021
				) -- 3021
				drawBlossomDot( -- 3022
					uiInkDraw, -- 3022
					uiArt, -- 3022
					"ep_dot_" .. tostring(i), -- 3022
					box.x + 22, -- 3022
					cy, -- 3022
					8, -- 3022
					PALETTE.silkDim, -- 3022
					0.42, -- 3022
					3 -- 3022
				) -- 3022
			end -- 3022
			texts:put( -- 3024
				"sm", -- 3025
				items[i + 1].zh, -- 3026
				cx + 6, -- 3027
				cy, -- 3028
				toColor(active and PALETTE.textBright or PALETTE.textMid), -- 3029
				0.5, -- 3030
				0.5, -- 3031
				"Center", -- 3032
				active and 2.6 or 1.6, -- 3033
				active and 1 or 0.88, -- 3034
				0.08 -- 3035
			) -- 3035
			i = i + 1 -- 3011
		end -- 3011
	end -- 3011
	local footer = getActiveTarget():epilogueFooterHint(frame.mode, frame.layout) -- 3039
	texts:put( -- 3040
		"xs", -- 3040
		footer, -- 3040
		cx, -- 3040
		38 + frame.safe.bottom * 0.4, -- 3040
		toColor(PALETTE.textDim), -- 3040
		0.5, -- 3040
		0.5, -- 3040
		"Center", -- 3040
		1.2, -- 3040
		0.84, -- 3040
		0.08 -- 3040
	) -- 3040
	local hit = frame.click and hitIndex(boxes, frame.pointer, frame.inside) or -1 -- 3042
	if hit >= 0 or frame.keys.confirm then -- 3042
		local idx = hit >= 0 and hit or self.epilogueSelected -- 3044
		local id = items[idx + 1].id -- 3045
		if id == "history" then -- 3045
			self:emitSound("confirm") -- 3046
			return {type = "openHistory"} -- 3046
		end -- 3046
		if id == "replay" then -- 3046
			self:emitSound("start") -- 3047
			return {type = "replayStory"} -- 3047
		end -- 3047
		self:emitSound("back") -- 3048
		return {type = "backTitle"} -- 3049
	end -- 3049
	return {type = "none"} -- 3051
end -- 2950
function MenuRenderer.prototype.drawHistory(self, frame, uiDraw, uiInkDraw, uiArt, uiGlow, texts, w, h) -- 3058
	if frame.back or frame.rightClick then -- 3058
		self:emitSound("back") -- 3069
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3070
	end -- 3070
	local total = #HISTORY_CARDS -- 3073
	if frame.keys.left or frame.prevTab or frame.wheelY > 0.1 or frame.swipeRight then -- 3073
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 3075
		self:emitSound("toggle") -- 3076
	elseif frame.keys.right or frame.nextTab or frame.wheelY < -0.1 or frame.swipeLeft then -- 3076
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 3078
		self:emitSound("toggle") -- 3079
	end -- 3079
	local card = HISTORY_CARDS[self.historyCardIndex + 1] -- 3081
	uiDraw:drawRect( -- 3083
		Rect(0, 0, w, h), -- 3083
		Color(7, 9, 15, 206) -- 3083
	) -- 3083
	local cx = w * 0.5 -- 3084
	local pageW = math.min(w - 110 - frame.safe.left - frame.safe.right, 860) -- 3085
	local pageH = math.min(h - 140 - frame.safe.top - frame.safe.bottom, 500) -- 3086
	local px = cx - pageW * 0.5 -- 3087
	local py = (h - pageH) * 0.5 + 14 -- 3088
	local midY = py + pageH * 0.5 -- 3089
	uiArt:tryPlace( -- 3091
		"ink_frame_mask", -- 3091
		"hist_shadow", -- 3091
		cx, -- 3091
		midY - 6, -- 3091
		pageW + 52, -- 3091
		pageH + 46, -- 3091
		{ -- 3091
			color = toColor(PALETTE.voidDark), -- 3092
			opacity = 0.84, -- 3092
			layer = -1 -- 3092
		} -- 3092
	) -- 3092
	if not uiArt:tryPlace( -- 3092
		"ink_song_paper", -- 3094
		"hist_paper", -- 3094
		cx, -- 3094
		midY, -- 3094
		pageW, -- 3094
		pageH, -- 3094
		{opacity = 0.98, layer = 1} -- 3094
	) then -- 3094
		uiDraw:drawRect( -- 3095
			Rect(px, py, pageW, pageH), -- 3095
			toColor(PALETTE.xuanPaper, 248), -- 3095
			1, -- 3095
			toColor(PALETTE.silkDim, 180) -- 3095
		) -- 3095
	end -- 3095
	fillRadialGlow( -- 3097
		uiGlow, -- 3097
		cx, -- 3097
		midY + 40, -- 3097
		260, -- 3097
		140, -- 3097
		Color(236, 224, 202, 16), -- 3097
		Color(236, 224, 202, 0), -- 3097
		14 -- 3097
	) -- 3097
	local inX = px + 42 -- 3100
	local inY = py + 32 -- 3101
	local inW = pageW - 84 -- 3102
	local inH = pageH - 64 -- 3103
	local redSilk = toColor(PALETTE.rouge, 118) -- 3104
	local redSilkFaint = toColor(PALETTE.rouge, 58) -- 3105
	uiInkDraw:drawRect( -- 3106
		Rect(inX, inY, inW, inH), -- 3106
		Color(0, 0, 0, 0), -- 3106
		0.95, -- 3106
		redSilk -- 3106
	) -- 3106
	uiInkDraw:drawRect( -- 3107
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 3107
		Color(0, 0, 0, 0), -- 3107
		0.55, -- 3107
		redSilkFaint -- 3107
	) -- 3107
	local headY = inY + inH - 30 -- 3110
	texts:put( -- 3111
		"md", -- 3111
		(("片尾史话  ·  " .. card.indexZh) .. " · ") .. card.title, -- 3111
		inX + 20, -- 3111
		headY, -- 3111
		toColor(PALETTE.xuanInk), -- 3111
		0, -- 3111
		0.5, -- 3111
		"Left", -- 3111
		2, -- 3111
		0.96, -- 3111
		0 -- 3111
	) -- 3111
	texts:put( -- 3112
		"xs", -- 3112
		(tostring(self.historyCardIndex + 1) .. " / ") .. tostring(total), -- 3112
		inX + inW - 20, -- 3112
		headY, -- 3112
		toColor(PALETTE.rouge), -- 3112
		1, -- 3112
		0.5, -- 3112
		"Right", -- 3112
		1.8, -- 3112
		0.88, -- 3112
		0 -- 3112
	) -- 3112
	uiInkDraw:drawSegment( -- 3113
		Vec2(inX + 14, headY - 22), -- 3113
		Vec2(inX + inW - 14, headY - 22), -- 3113
		0.85, -- 3113
		redSilk -- 3113
	) -- 3113
	texts:put( -- 3116
		"xs", -- 3116
		card.subtitle, -- 3116
		inX + 20, -- 3116
		headY - 42, -- 3116
		toColor(PALETTE.xuanInkSub), -- 3116
		0, -- 3116
		0.5, -- 3116
		"Left", -- 3116
		1.4, -- 3116
		0.86, -- 3116
		0 -- 3116
	) -- 3116
	local function wrapZh(src, maxUnits) -- 3119
		local out = {} -- 3120
		local buf = "" -- 3121
		local units = 0 -- 3122
		local ci = 0 -- 3123
		while ci < #src do -- 3123
			local b = __TS__StringCharCodeAt(src, ci) -- 3125
			local step = b < 128 and 1 or (b < 224 and 2 or (b < 240 and 3 or 4)) -- 3126
			local ch = __TS__StringSlice(src, ci, ci + step) -- 3127
			local u = b < 128 and 0.56 or 1.02 -- 3128
			if units + u > maxUnits and buf ~= "" then -- 3128
				out[#out + 1] = buf -- 3130
				buf = ch -- 3131
				units = u -- 3132
			else -- 3132
				buf = buf .. ch -- 3134
				units = units + u -- 3135
			end -- 3135
			ci = ci + step -- 3137
		end -- 3137
		if buf ~= "" then -- 3137
			out[#out + 1] = buf -- 3140
		end -- 3140
		return out -- 3142
	end -- 3119
	local charsPerLine = math.max( -- 3145
		24, -- 3145
		math.floor((inW - 44) / 20) -- 3145
	) -- 3145
	local cursorY = headY - 76 -- 3146
	local pi = 0 -- 3147
	do -- 3147
		pi = 0 -- 3148
		while pi < #card.paragraphs do -- 3148
			local lines = wrapZh("　　" .. card.paragraphs[pi + 1], charsPerLine) -- 3149
			local li = 0 -- 3150
			do -- 3150
				li = 0 -- 3151
				while li < #lines do -- 3151
					texts:put( -- 3152
						"sm", -- 3152
						lines[li + 1], -- 3152
						inX + 22, -- 3152
						cursorY, -- 3152
						toColor(PALETTE.xuanInk), -- 3152
						0, -- 3152
						0.5, -- 3152
						"Left", -- 3152
						0.6, -- 3152
						0.94, -- 3152
						0 -- 3152
					) -- 3152
					cursorY = cursorY - 30 -- 3153
					li = li + 1 -- 3151
				end -- 3151
			end -- 3151
			cursorY = cursorY - 12 -- 3155
			pi = pi + 1 -- 3148
		end -- 3148
	end -- 3148
	local footY = inY + 26 -- 3159
	uiInkDraw:drawSegment( -- 3160
		Vec2(inX + 14, footY + 20), -- 3160
		Vec2(inX + inW - 14, footY + 20), -- 3160
		0.6, -- 3160
		redSilkFaint -- 3160
	) -- 3160
	texts:put( -- 3161
		"xs", -- 3161
		card.footnote, -- 3161
		inX + 20, -- 3161
		footY, -- 3161
		toColor(PALETTE.xuanInkSub), -- 3161
		0, -- 3161
		0.5, -- 3161
		"Left", -- 3161
		0.4, -- 3161
		0.84, -- 3161
		0 -- 3161
	) -- 3161
	local touchNav = frame.mode == "touch" -- 3164
	local navH = touchNav and 44 or 34 -- 3165
	local navW = touchNav and 152 or 132 -- 3166
	local navY = math.max(24, py - (navH + 12)) -- 3167
	local prevBox = Rect(cx - navW - 158, navY, navW, navH) -- 3168
	local nextBox = Rect(cx + 158, navY, navW, navH) -- 3169
	local backBox = Rect(cx - 94, navY, 188, navH) -- 3170
	local function drawNavBtn(box, tag, label) -- 3172
		local hover = frame.inside and box:containsPoint(frame.pointer) -- 3173
		drawSilkVeil( -- 3174
			uiDraw, -- 3174
			uiArt, -- 3174
			"hist_btn_" .. tag, -- 3174
			box.x + box.width * 0.5, -- 3174
			box.y + box.height * 0.5, -- 3174
			box.width, -- 3174
			box.height, -- 3174
			hover and PALETTE.rougeSoft or PALETTE.inkWash, -- 3174
			hover and 0.86 or 0.72, -- 3174
			2 -- 3174
		) -- 3174
		texts:put( -- 3175
			"xs", -- 3175
			label, -- 3175
			box.x + box.width * 0.5, -- 3175
			box.y + box.height * 0.5, -- 3175
			toColor(hover and PALETTE.textBright or PALETTE.textMid), -- 3175
			0.5, -- 3175
			0.5, -- 3175
			"Center", -- 3175
			1.4, -- 3175
			0.94, -- 3175
			0.08 -- 3175
		) -- 3175
		return hover and frame.click -- 3176
	end -- 3172
	if drawNavBtn(prevBox, "prev", "上一篇") then -- 3172
		self.historyCardIndex = (self.historyCardIndex + total - 1) % total -- 3180
		self:emitSound("toggle") -- 3181
	end -- 3181
	if drawNavBtn(nextBox, "next", "下一篇") then -- 3181
		self.historyCardIndex = (self.historyCardIndex + 1) % total -- 3184
		self:emitSound("toggle") -- 3185
	end -- 3185
	if drawNavBtn(backBox, "back", self.historyFromEpilogue and "返回尾声" or "返回标题") then -- 3185
		self:emitSound("back") -- 3188
		return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3189
	end -- 3189
	if frame.keys.confirm then -- 3189
		if self.historyCardIndex + 1 < total then -- 3189
			self.historyCardIndex = self.historyCardIndex + 1 -- 3194
			self:emitSound("toggle") -- 3195
		else -- 3195
			self:emitSound("back") -- 3197
			return {type = self.historyFromEpilogue and "backEpilogue" or "backTitle"} -- 3198
		end -- 3198
	end -- 3198
	return {type = "none"} -- 3201
end -- 3058
return ____exports -- 3058
