-- [ts]: rooms.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew -- 1
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush -- 1
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread -- 1
local __TS__ArrayFindIndex = ____lualib.__TS__ArrayFindIndex -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local ____exports = {} -- 1
local ____depth = require("Script.watch.depth") -- 8
local LANE_DEPTH = ____depth.LANE_DEPTH -- 8
local LANE_ROAD = ____depth.LANE_ROAD -- 8
local MUSEUM_DEPTH = ____depth.MUSEUM_DEPTH -- 8
local laneFootprints = ____depth.laneFootprints -- 8
--- 检查站：周戍把车从 640 推到 768 落入 dock，再和小满一起走到出口。
____exports.CHECKPOINT_ROOM = { -- 299
	key = "checkpoint", -- 300
	name = "检查站 · 候检区 640 + 原段 1000", -- 301
	caption = "先翻过队栏进候检区，再带小满走到柜台与安全点；末段按住 E + D 推车 128 单位入窝", -- 302
	originX = 640, -- 304
	minX = -640, -- 305
	maxX = 1000, -- 306
	height = 210, -- 307
	depth = LANE_ROAD, -- 308
	floors = {{y = 0, x0 = -640, x1 = 1000}}, -- 309
	solids = {{ -- 310
		x = -430, -- 312
		w = 180, -- 312
		h = 28, -- 312
		y = 0, -- 312
		label = "队栏 -430–-250 · 高 28", -- 312
		lanes = {"lower", "middle"}, -- 312
		art = "fence" -- 312
	}, { -- 312
		x = 240, -- 314
		w = 100, -- 314
		h = 44, -- 314
		y = 0, -- 314
		label = "柜台 240–340 · 高 44", -- 314
		lanes = {"lower", "middle"}, -- 314
		art = "cover_wood" -- 314
	}, { -- 314
		x = 890, -- 315
		w = 36, -- 315
		h = 122, -- 315
		y = 0, -- 315
		label = "检查站出口门柱", -- 315
		lanes = {"lower", "upper"}, -- 315
		art = "gate_post" -- 315
	}}, -- 315
	zones = {{ -- 317
		x0 = 380, -- 317
		x1 = 560, -- 317
		y = 0, -- 317
		h = 120, -- 317
		tint = 1, -- 317
		label = "危险段 380–560" -- 317
	}}, -- 317
	arch = { -- 318
		x0 = 0, -- 318
		x1 = 0, -- 318
		y = 0, -- 318
		h = 0, -- 318
		label = "" -- 318
	}, -- 318
	stairs = {}, -- 319
	cart = { -- 320
		startX = 640, -- 321
		endX = 768, -- 322
		baseY = 0, -- 323
		depth = LANE_DEPTH.middle, -- 324
		bodyW = 48, -- 325
		bodyH = 26, -- 326
		wheelR = 12, -- 327
		handleOffset = -40, -- 328
		clothSide = -1 -- 329
	}, -- 329
	spawns = {{x = -600, y = 0, h = 56, label = "小满 -600（世界 40）"}, {x = -560, y = 0, h = 88, label = "周戍 -560（世界 80）"}}, -- 331
	marks = {{x = 264, y = 0, kind = 1, label = "安全锚 264"}, {x = 768, y = 0, kind = 1, label = "dock 768"}, {x = 860, y = 0, kind = 2, label = "双人出口 792–928"}}, -- 335
	dims = {{x0 = 240, x1 = 340, text = "柜台 100"}, {x0 = 640, x1 = 768, text = "推车 128 · 左柄 E+D"}, {x0 = 792, x1 = 928, text = "出口 136"}} -- 340
} -- 340
____exports.OUTSIDE_DEPTH = {min = -140, max = 115} -- 348
____exports.OUTSIDE_ARCH_OPEN_DEPTH = {min = -58, max = 55} -- 349
____exports.VILLAGE_DEPTH = {min = -130, max = 95} -- 350
____exports.VILLAGE_TABLE_DEPTH = {min = -42, max = 42} -- 351
____exports.FOREST_DEPTH = {min = -140, max = 100} -- 352
____exports.TOWER_DEPTH = {min = -108, max = 110} -- 353
function ____exports.isChild3DRoom(key) -- 355
	return key == "outside" or key == "village" or key == "forest" or key == "tower" -- 356
end -- 355
____exports.SCAVENGER_DEPTH = -2 -- 360
____exports.DOG_DEPTH = 6 -- 361
____exports.CULVERT = { -- 362
	left = 564, -- 362
	right = 636, -- 362
	front = 30, -- 362
	back = 95, -- 362
	clearance = 44 -- 362
} -- 362
____exports.CULVERT_WALLS = {{ -- 363
	x = 556, -- 364
	w = 8, -- 364
	y = 0, -- 364
	h = 56, -- 364
	depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 364
	label = "暗渠左壁" -- 364
}, { -- 364
	x = ____exports.CULVERT.right, -- 365
	w = 8, -- 365
	y = 0, -- 365
	h = 56, -- 365
	depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 365
	label = "暗渠右壁" -- 365
}} -- 365
--- 城外：同一剖面里同时看上层手柄与下层拱口，这是 D1 要交的那张图。
____exports.OUTSIDE_ROOM = { -- 369
	key = "outside", -- 370
	name = "城外 · 台面 y=96 / 墙根 1240", -- 371
	caption = "走到红布车右侧，按住 E+D 拉车入窝。回左边下石阶，按住 Ctrl 蹲过矮拱，再沿墙根去找塔灯。", -- 372
	originX = 0, -- 374
	minX = 0, -- 375
	maxX = 1240, -- 376
	height = 230, -- 377
	depth = ____exports.OUTSIDE_DEPTH, -- 378
	floors = {{y = 0, x0 = 0, x1 = 1240}, {y = 96, x0 = 128, x1 = 512, depth = {min = -60, max = ____exports.OUTSIDE_DEPTH.max}}, {y = 64, x0 = 820, x1 = 940, depth = {min = -130, max = ____exports.OUTSIDE_DEPTH.max}}}, -- 379
	solids = { -- 384
		{ -- 386
			x = 512, -- 386
			w = 88, -- 386
			h = 134, -- 386
			y = 96, -- 386
			depth = ____exports.OUTSIDE_DEPTH, -- 386
			label = "台面右端城墙 · 下层可通" -- 386
		}, -- 386
		{ -- 387
			x = 0, -- 387
			w = 40, -- 387
			h = 96, -- 387
			y = 0, -- 387
			depth = ____exports.OUTSIDE_DEPTH, -- 387
			label = "街口" -- 387
		}, -- 387
		{ -- 388
			x = 1200, -- 388
			w = 40, -- 388
			h = 140, -- 388
			y = 0, -- 388
			depth = ____exports.OUTSIDE_DEPTH, -- 388
			label = "墙根尽头" -- 388
		}, -- 388
		{ -- 390
			x = 128, -- 390
			w = 384, -- 390
			h = 56, -- 390
			y = 96, -- 390
			depth = {min = -66, max = -58}, -- 390
			label = "台面护栏" -- 390
		}, -- 390
		{ -- 392
			x = 276, -- 392
			w = 88, -- 392
			h = 84, -- 392
			y = 0, -- 392
			depth = {min = ____exports.OUTSIDE_DEPTH.min, max = -58}, -- 392
			label = "水门水道槽 · 不可涉水" -- 392
		}, -- 392
		{ -- 393
			x = 280, -- 393
			w = 12, -- 393
			h = 84, -- 393
			y = 0, -- 393
			depth = {min = 55, max = ____exports.OUTSIDE_DEPTH.max}, -- 393
			label = "低拱左后柱" -- 393
		}, -- 393
		{ -- 394
			x = 348, -- 394
			w = 12, -- 394
			h = 84, -- 394
			y = 0, -- 394
			depth = {min = 55, max = ____exports.OUTSIDE_DEPTH.max}, -- 394
			label = "低拱右后柱" -- 394
		} -- 394
	}, -- 394
	zones = {}, -- 396
	arch = { -- 397
		x0 = 280, -- 397
		x1 = 360, -- 397
		y = 0, -- 397
		h = 46, -- 397
		thickness = 12, -- 397
		depth = {min = -58, max = ____exports.OUTSIDE_DEPTH.max}, -- 397
		label = "拱 280–360 · 净高 46" -- 397
	}, -- 397
	stairs = {{ -- 398
		x0 = 56, -- 399
		x1 = 128, -- 399
		y0 = 0, -- 399
		y1 = 96, -- 399
		steps = 5, -- 399
		depth = {min = -75, max = 75}, -- 399
		label = "石阶 0–96（每级 19.2 可直走）" -- 399
	}, { -- 399
		x0 = 700, -- 400
		x1 = 820, -- 400
		y0 = 0, -- 400
		y1 = 64, -- 400
		steps = 3, -- 400
		depth = {min = -75, max = 75}, -- 400
		label = "墙根石阶 0 / 16 / 32 / 48 / 64" -- 400
	}}, -- 400
	cart = { -- 402
		startX = 304, -- 403
		endX = 432, -- 404
		baseY = 96, -- 405
		bodyW = 48, -- 406
		bodyH = 26, -- 407
		wheelR = 12, -- 408
		handleOffset = 40, -- 409
		clothSide = -1 -- 410
	}, -- 410
	spawns = {{x = 160, y = 96, h = 56, label = "小满 160"}}, -- 412
	marks = { -- 413
		{x = 432, y = 96, kind = 1, label = "空窝 432"}, -- 414
		{x = 380, y = 0, kind = 0, label = "洞后检查点 380"}, -- 415
		{x = 520, y = 96, kind = 3, label = "石阶光 · 回首红布"}, -- 416
		{x = 820, y = 64, kind = 3, label = "墙根石阶顶 820"}, -- 417
		{x = 1120, y = 64, kind = 6, label = "塔灯 1120"} -- 418
	}, -- 418
	dims = {{x0 = 304, x1 = 432, text = "红布车入窝 · 右柄 E+D"}, {x0 = 128, x1 = 512, text = "台面 384"}, {x0 = 280, x1 = 360, text = "拱 80"}, {x0 = 600, x1 = 1240, text = "墙根 640"}} -- 420
} -- 420
local ____temp_1 = {{y = 0, x0 = 0, x1 = 720}} -- 441
local ____array_0 = __TS__SparseArrayNew( -- 441
	{ -- 443
		x = 0, -- 443
		w = 30, -- 443
		h = 220, -- 443
		y = 0, -- 443
		depth = ____exports.VILLAGE_DEPTH, -- 443
		label = "左院墙" -- 443
	}, -- 443
	{ -- 444
		x = 96, -- 444
		w = 32, -- 444
		h = 52, -- 444
		y = 0, -- 444
		depth = {min = -44, max = 44}, -- 444
		label = "瓶架", -- 444
		art = "cover_wood" -- 444
	}, -- 444
	table.unpack(____exports.CULVERT_WALLS) -- 446
) -- 446
__TS__SparseArrayPush(____array_0, { -- 446
	x = ____exports.CULVERT.left, -- 447
	w = ____exports.CULVERT.right - ____exports.CULVERT.left, -- 447
	y = ____exports.CULVERT.clearance, -- 447
	h = 12, -- 447
	depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 447
	label = "暗渠横梁" -- 447
}, { -- 447
	x = 672, -- 448
	w = 48, -- 448
	h = 96, -- 448
	y = 0, -- 448
	depth = ____exports.VILLAGE_DEPTH, -- 448
	label = "院墙" -- 448
}) -- 448
--- 村口：瓶架 112、观察位 160、木桌 304–416（真实 3D 占位 depth [-42,+42]，桌下净高 44，桌前可绕但暴露）、
-- 第一院通行线 440、软土 272、砖地 608、拾荒者巡逻 464–512（支持跨纵深警戒与追捕）。
____exports.VILLAGE_ROOM = { -- 432
	key = "village", -- 433
	originX = 0, -- 434
	name = "村口 · 架、桌、砖地", -- 435
	caption = "点 E 拾瓶，按住 F 瞄，松手投；引开拾荒者后可钻桌下隐蔽，也可趁隙从桌前绕过", -- 436
	minX = 0, -- 437
	maxX = 720, -- 438
	height = 200, -- 439
	depth = ____exports.VILLAGE_DEPTH, -- 440
	floors = ____temp_1, -- 441
	solids = {__TS__SparseArraySpread(____array_0)}, -- 442
	zones = { -- 450
		{ -- 451
			x0 = 256, -- 451
			x1 = 288, -- 451
			y = 0, -- 451
			h = 6, -- 451
			tint = 2, -- 451
			label = "软土 272" -- 451
		}, -- 451
		{ -- 452
			x0 = 440, -- 452
			x1 = 448, -- 452
			y = 0, -- 452
			h = 120, -- 452
			tint = 4, -- 452
			label = "通行线 440" -- 452
		}, -- 452
		{ -- 453
			x0 = 532, -- 453
			x1 = 564, -- 453
			y = 0, -- 453
			h = 6, -- 453
			tint = 4, -- 453
			label = "铁盆 548" -- 453
		}, -- 453
		{ -- 454
			x0 = 592, -- 454
			x1 = 624, -- 454
			y = 0, -- 454
			h = 6, -- 454
			tint = 3, -- 454
			label = "砖地 608" -- 454
		}, -- 454
		{ -- 455
			x0 = 560, -- 455
			x1 = 640, -- 455
			y = 0, -- 455
			h = 6, -- 455
			tint = 1, -- 455
			label = "暗渠口 560–640 · 蹲下钻" -- 455
		} -- 455
	}, -- 455
	arch = { -- 457
		x0 = 304, -- 457
		x1 = 416, -- 457
		y = 0, -- 457
		h = 44, -- 457
		thickness = 6, -- 457
		depth = ____exports.VILLAGE_TABLE_DEPTH, -- 457
		label = "桌下 304–416 · 净高 44" -- 457
	}, -- 457
	stairs = {}, -- 458
	cart = { -- 459
		startX = 0, -- 459
		endX = 0, -- 459
		baseY = 0, -- 459
		bodyW = 0, -- 459
		bodyH = 0, -- 459
		wheelR = 0, -- 459
		handleOffset = 0, -- 459
		clothSide = 1 -- 459
	}, -- 459
	spawns = {{x = 160, y = 0, h = 56, label = "小满 160"}}, -- 460
	marks = {{x = 548, y = 0, kind = 5, label = "铁盆落点 548"}, {x = 608, y = 0, kind = 5, label = "砖地落点 608"}, {x = 440, y = 0, kind = 4, label = "通行线 440"}, {x = 600, y = 0, kind = 1, label = "暗渠口 600"}}, -- 461
	dims = {{x0 = 96, x1 = 128, text = "瓶架"}, {x0 = 304, x1 = 416, text = "桌下 112"}, {x0 = 464, x1 = 512, text = "巡逻 48"}, {x0 = 560, x1 = 640, text = "暗渠 80"}}, -- 467
	scavenger = { -- 473
		x0 = 464, -- 474
		x1 = 512, -- 475
		y = 0, -- 476
		h = 82, -- 477
		patrolSpeed = 40, -- 478
		approachSpeed = 64, -- 479
		hearTicks = 18, -- 480
		stallTicks = 120, -- 481
		range = 480 -- 482
	}, -- 482
	bottle = {x = 112, y = 52}, -- 484
	brickX = 608, -- 485
	basinX = 548, -- 486
	softX = 272, -- 487
	passLine = 440 -- 488
} -- 488
--- 剧本锚点跟着 originX 一起搬，判定仍读世界坐标。
local function shiftStory(story, ox) -- 492
	if story == nil then -- 492
		return nil -- 494
	end -- 494
	if ox == 0 then -- 494
		return story -- 497
	end -- 497
	local out = {} -- 499
	if story.prologue ~= nil then -- 499
		out.prologue = {giveReach = story.prologue.giveReach} -- 501
	end -- 501
	if story.gate ~= nil then -- 501
		out.gate = { -- 504
			winchX = story.gate.winchX + ox, -- 505
			waitX = story.gate.waitX + ox, -- 506
			doorX = story.gate.doorX + ox, -- 507
			exitX = story.gate.exitX + ox, -- 508
			holdTicks = story.gate.holdTicks -- 509
		} -- 509
	end -- 509
	if story.gatepath ~= nil then -- 509
		out.gatepath = {carryX = story.gatepath.carryX + ox, exitX = story.gatepath.exitX + ox, next = story.gatepath.next} -- 513
	end -- 513
	if story.dog ~= nil then -- 513
		out.dog = {x0 = story.dog.x0 + ox, x1 = story.dog.x1 + ox, speed = story.dog.speed, range = story.dog.range} -- 520
	end -- 520
	if story.museum ~= nil then -- 520
		out.museum = {cabinetX = story.museum.cabinetX + ox, hallX = story.museum.hallX + ox, lampX = story.museum.lampX + ox, exitX = story.museum.exitX + ox} -- 523
	end -- 523
	if story.tower ~= nil then -- 523
		out.tower = {doorX = story.tower.doorX + ox, knockTicks = story.tower.knockTicks} -- 531
	end -- 531
	return out -- 533
end -- 492
--- 序章：周戍在废墟里找到藏在倒柜后的小满，走近点 E 递出指南针（纸条夹在针套里）。
-- 递完她开始跟随，两人一起走进街道。
____exports.PROLOGUE_ROOM = { -- 540
	key = "prologue", -- 541
	originX = 0, -- 542
	name = "序章 · 倒柜后", -- 543
	caption = "周戍持红布袋与铜腰牌，小满藏在倒柜后；走近点 E 递过去，托孤纸条折进袋里，她开始跟随", -- 544
	minX = 0, -- 545
	maxX = 720, -- 546
	height = 200, -- 547
	depth = LANE_ROAD, -- 548
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 549
	solids = { -- 550
		{ -- 551
			x = 152, -- 551
			w = 98, -- 551
			h = 32, -- 551
			y = 0, -- 551
			label = "倒柜 152–250 · 高 32", -- 551
			lanes = {"lower", "middle"}, -- 551
			art = "cover_wood" -- 551
		}, -- 551
		{ -- 552
			x = 648, -- 552
			w = 30, -- 552
			h = 118, -- 552
			y = 0, -- 552
			label = "出口门柱", -- 552
			lanes = {"lower", "upper"}, -- 552
			art = "gate_post" -- 552
		}, -- 552
		{ -- 553
			x = 344, -- 553
			w = 32, -- 553
			h = 78, -- 553
			y = 0, -- 553
			label = "石柱", -- 553
			lanes = {"lower", "middle"}, -- 553
			art = "wall" -- 553
		}, -- 553
		{ -- 554
			x = 56, -- 554
			w = 44, -- 554
			h = 18, -- 554
			y = 0, -- 554
			label = "侧灶 56–100 · 高 18", -- 554
			decorative = true, -- 554
			art = "stove_hearth" -- 554
		}, -- 554
		{ -- 555
			x = 396, -- 555
			w = 34, -- 555
			h = 12, -- 555
			y = 0, -- 555
			label = "井沿 396–430 · 高 12", -- 555
			decorative = true, -- 555
			art = "well" -- 555
		}, -- 555
		{ -- 556
			x = 470, -- 556
			w = 40, -- 556
			h = 26, -- 556
			y = 0, -- 556
			label = "后院矮墙 470–510 · 高 26", -- 556
			lanes = {"lower"}, -- 556
			art = "cover_stone" -- 556
		} -- 556
	}, -- 556
	zones = {{ -- 558
		x0 = 380, -- 559
		x1 = 470, -- 559
		y = 0, -- 559
		h = 6, -- 559
		tint = 2, -- 559
		label = "后院旧井 380–470" -- 559
	}}, -- 559
	arch = { -- 561
		x0 = 0, -- 561
		x1 = 0, -- 561
		y = 0, -- 561
		h = 0, -- 561
		label = "" -- 561
	}, -- 561
	stairs = {}, -- 562
	cart = { -- 563
		startX = 0, -- 563
		endX = 0, -- 563
		baseY = 0, -- 563
		bodyW = 0, -- 563
		bodyH = 0, -- 563
		wheelR = 0, -- 563
		handleOffset = 0, -- 563
		clothSide = 1 -- 563
	}, -- 563
	spawns = {{x = 80, y = 0, h = 88, label = "周戍 80"}, {x = 300, y = 0, h = 56, label = "小满 300 · 柜子后面"}}, -- 564
	marks = {{x = 300, y = 0, kind = 1, label = "柜后 300"}, {x = 430, y = 0, kind = 7, label = "旧井 430"}, {x = 660, y = 0, kind = 0, label = "门口中路 660"}}, -- 568
	dims = {{x0 = 152, x1 = 250, text = "倒柜 98"}, {x0 = 648, x1 = 678, text = "门柱 30"}}, -- 573
	story = {prologue = {giveReach = 46}} -- 577
} -- 577
--- 街道：两人已经同行，第一次交火在街心柜台后，打完把柜台敲两下算解除。
-- 一路走到检查站入口，提交进度后进入检查站。
____exports.STREET_ROOM = { -- 584
	key = "street", -- 585
	originX = 0, -- 586
	name = "街道 · 柜台与交火", -- 587
	caption = "小满跟着走；街心柜台后有两名敌兵，点鼠标射击，清掉后一起走到检查站入口", -- 588
	minX = 0, -- 589
	maxX = 1000, -- 590
	height = 210, -- 591
	depth = LANE_ROAD, -- 592
	floors = {{y = 0, x0 = 0, x1 = 1000}}, -- 593
	solids = {{ -- 594
		x = 300, -- 595
		w = 100, -- 595
		h = 44, -- 595
		y = 0, -- 595
		label = "街心柜台 300–400 · 高 44", -- 595
		lanes = {"lower", "middle"}, -- 595
		art = "cover_wood" -- 595
	}, { -- 595
		x = 620, -- 596
		w = 60, -- 596
		h = 36, -- 596
		y = 0, -- 596
		label = "街边矮墙 620", -- 596
		lanes = {"upper"}, -- 596
		art = "cover_stone" -- 596
	}, { -- 596
		x = 892, -- 597
		w = 40, -- 597
		h = 120, -- 597
		y = 0, -- 597
		label = "检查站门柱", -- 597
		lanes = {"lower", "upper"}, -- 597
		art = "gate_post" -- 597
	}}, -- 597
	zones = {}, -- 599
	arch = { -- 600
		x0 = 0, -- 600
		x1 = 0, -- 600
		y = 0, -- 600
		h = 0, -- 600
		label = "" -- 600
	}, -- 600
	stairs = {}, -- 601
	cart = { -- 602
		startX = 0, -- 602
		endX = 0, -- 602
		baseY = 0, -- 602
		bodyW = 0, -- 602
		bodyH = 0, -- 602
		wheelR = 0, -- 602
		handleOffset = 0, -- 602
		clothSide = 1 -- 602
	}, -- 602
	spawns = {{x = 100, y = 0, h = 88, label = "周戍 100"}, {x = 60, y = 0, h = 56, label = "小满 60"}}, -- 603
	marks = {{x = 900, y = 0, kind = 0, label = "检查站入口 900"}, {x = 520, y = 0, kind = 3, label = "街心 520"}}, -- 607
	dims = {{x0 = 300, x1 = 400, text = "柜台 100"}, {x0 = 900, x1 = 1000, text = "入口 100"}} -- 611
} -- 611
--- 城门：周戍把小满送到门洞等待点，自己回到绞盘；两人就位后开始 45 秒守点。
-- 守满后玩家走到门边按 E 送别，接着是数到二十与交权。
____exports.GATE_ROOM = { -- 621
	key = "gate", -- 622
	originX = 0, -- 623
	name = "城门 · 45 秒守点", -- 624
	caption = "小满到门洞 960、周戍贴住绞盘 118，两人就位开始 45 秒；守满走到门边按 E 送她", -- 625
	minX = 0, -- 626
	maxX = 1200, -- 627
	height = 240, -- 628
	depth = LANE_ROAD, -- 629
	floors = {{y = 0, x0 = 0, x1 = 1200}}, -- 630
	solids = { -- 631
		{ -- 632
			x = 40, -- 632
			w = 60, -- 632
			h = 60, -- 632
			y = 0, -- 632
			label = "绞盘 40–100 · 高 60", -- 632
			lanes = {"middle"}, -- 632
			art = "winch" -- 632
		}, -- 632
		{ -- 633
			x = 520, -- 633
			w = 80, -- 633
			h = 44, -- 633
			y = 0, -- 633
			label = "街垒 520 · 高 44", -- 633
			lanes = {"middle", "upper"}, -- 633
			art = "cover_stone" -- 633
		}, -- 633
		{ -- 634
			x = 840, -- 634
			w = 24, -- 634
			h = 160, -- 634
			y = 0, -- 634
			label = "城门左门柱", -- 634
			lanes = {"lower", "upper"}, -- 634
			art = "gate_post" -- 634
		}, -- 634
		{ -- 635
			x = 1016, -- 635
			w = 24, -- 635
			h = 160, -- 635
			y = 0, -- 635
			label = "城门右门柱", -- 635
			lanes = {"lower", "upper"}, -- 635
			art = "gate_post" -- 635
		}, -- 635
		{ -- 636
			x = 1040, -- 636
			w = 160, -- 636
			h = 180, -- 636
			y = 0, -- 636
			label = "门洞右墙 1040", -- 636
			depth = LANE_ROAD, -- 636
			art = "wall" -- 636
		}, -- 636
		{ -- 637
			x = 840, -- 637
			w = 200, -- 637
			h = 56, -- 637
			y = 160, -- 637
			label = "门楣 840–1040", -- 637
			depth = LANE_ROAD, -- 637
			art = "wall" -- 637
		} -- 637
	}, -- 637
	zones = {{ -- 639
		x0 = 860, -- 640
		x1 = 1000, -- 640
		y = 0, -- 640
		h = 8, -- 640
		tint = 4, -- 640
		label = "门洞 860–1000" -- 640
	}}, -- 640
	arch = { -- 642
		x0 = 0, -- 642
		x1 = 0, -- 642
		y = 0, -- 642
		h = 0, -- 642
		label = "" -- 642
	}, -- 642
	stairs = {}, -- 643
	cart = { -- 644
		startX = 0, -- 644
		endX = 0, -- 644
		baseY = 0, -- 644
		bodyW = 0, -- 644
		bodyH = 0, -- 644
		wheelR = 0, -- 644
		handleOffset = 0, -- 644
		clothSide = 1 -- 644
	}, -- 644
	spawns = {{x = 130, y = 0, h = 88, label = "周戍 130"}, {x = 150, y = 0, h = 56, label = "小满 150"}}, -- 645
	marks = {{x = 118, y = 0, kind = 1, label = "绞盘站位 118"}, {x = 960, y = 0, kind = 1, label = "门洞等待点 960"}, {x = 860, y = 0, kind = 3, label = "门边 860"}, {x = 990, y = 0, kind = 3, label = "出门 990"}}, -- 649
	dims = {{x0 = 40, x1 = 100, text = "绞盘 60"}, {x0 = 840, x1 = 1040, text = "门洞 200"}}, -- 655
	story = {gate = { -- 661
		winchX = 118, -- 661
		waitX = 960, -- 661
		doorX = 860, -- 661
		exitX = 990, -- 661
		holdTicks = 2100 -- 661
	}} -- 661
} -- 661
--- 城外巷路：男主线牵手成功后的可操控起步段。
-- 
-- 侧向跟拍，两人先牵着手过一段平路（0–780），到高石阶 780–860 抬 48 后
-- 进入下一段入口（860 平台）。上背与护送试炼发生在后续段，本房只交付
-- 「交回移动」之后的同行控制。
____exports.GATE_PATH_ROOM = { -- 671
	key = "gatepath", -- 672
	originX = 0, -- 673
	name = "城外巷路 · 兄妹同行", -- 674
	caption = "牵着手沿平路往北；到高石阶前停住，下一段从这里接背上她", -- 675
	minX = 0, -- 676
	maxX = 1040, -- 677
	height = 220, -- 678
	depth = {min = -28, max = 28}, -- 679
	floors = {{y = 0, x0 = 0, x1 = 1040}, {y = 48, x0 = 860, x1 = 1040}}, -- 680
	solids = {{ -- 684
		x = 0, -- 685
		w = 60, -- 685
		h = 180, -- 685
		y = 0, -- 685
		label = "城门内墙背影 0–60", -- 685
		depth = {min = -28, max = 28}, -- 685
		art = "wall" -- 685
	}, { -- 685
		x = 560, -- 686
		w = 44, -- 686
		h = 28, -- 686
		y = 0, -- 686
		label = "倒石 560 · 高 28", -- 686
		depth = {min = -28, max = -4}, -- 686
		art = "cover_stone" -- 686
	}, { -- 686
		x = 1000, -- 687
		w = 40, -- 687
		h = 200, -- 687
		y = 0, -- 687
		label = "巷尾石壁 1000", -- 687
		depth = {min = -28, max = 28}, -- 687
		art = "wall" -- 687
	}}, -- 687
	zones = {{ -- 689
		x0 = 860, -- 690
		x1 = 1000, -- 690
		y = 48, -- 690
		h = 6, -- 690
		tint = 4, -- 690
		label = "高石阶平台 860–1000" -- 690
	}}, -- 690
	arch = { -- 692
		x0 = 0, -- 692
		x1 = 0, -- 692
		y = 0, -- 692
		h = 0, -- 692
		label = "" -- 692
	}, -- 692
	stairs = {{ -- 693
		x0 = 780, -- 694
		x1 = 860, -- 694
		y0 = 0, -- 694
		y1 = 48, -- 694
		steps = 3, -- 694
		label = "高石阶 0 / 16 / 32 / 48", -- 694
		depth = {min = -28, max = 28} -- 694
	}}, -- 694
	cart = { -- 696
		startX = 0, -- 696
		endX = 0, -- 696
		baseY = 0, -- 696
		bodyW = 0, -- 696
		bodyH = 0, -- 696
		wheelR = 0, -- 696
		handleOffset = 0, -- 696
		clothSide = 1 -- 696
	}, -- 696
	spawns = {{x = 120, y = 0, h = 88, label = "周戍 120"}, {x = 150, y = 0, h = 56, label = "小满 150"}}, -- 697
	marks = {{x = 120, y = 0, kind = 1, label = "牵头起步 120"}, {x = 520, y = 0, kind = 3, label = "袖口红布 520"}, {x = 840, y = 0, kind = 0, label = "高石阶前 840"}, {x = 980, y = 48, kind = 0, label = "下一段入口 980"}}, -- 701
	dims = {{x0 = 0, x1 = 560, text = "平路 560"}, {x0 = 780, x1 = 860, text = "高石阶 80 · 抬 48"}, {x0 = 860, x1 = 1000, text = "平台 140"}}, -- 707
	story = {gatepath = {carryX = 840, exitX = 955, next = "escort1"}} -- 712
} -- 712
____exports.FOREST_BURROW = { -- 715
	x = 300, -- 715
	w = 80, -- 715
	h = 10, -- 715
	y = 44, -- 715
	depth = {min = -30, max = 72}, -- 715
	label = "树根窄洞顶" -- 715
} -- 715
--- 北塔森林三处可蹲伏隐蔽的高草丛（单一真源：玩法判定、3D/2D 草丛集群渲染与追逐引导光环共用，全部落在干岸与岸畔）。
____exports.FOREST_BUSH_ZONES = {{x0 = 410, x1 = 500, depth = {min = -32, max = 68}, label = "林径草丛"}, {x0 = 805, x1 = 905, depth = {min = -32, max = 68}, label = "渠畔高草丛"}, {x0 = 1105, x1 = 1160, depth = {min = -32, max = 68}, label = "溪畔芦苇丛"}} -- 725
--- 北塔森林：小满独自走。草后可以等，狗听见脚步会转耳朵、赶来、停一会儿再回线。
-- 最后一段从林缘自己选时机走到灯下门廊。
____exports.FOREST_ROOM = { -- 735
	key = "forest", -- 736
	originX = 0, -- 737
	name = "北塔森林 · 草与狗", -- 738
	caption = "狗对动静比人快：草后等、Shift 慢走、蹲着过；林缘 1450 走到灯下门廊", -- 739
	minX = 0, -- 740
	maxX = 1600, -- 741
	height = 200, -- 742
	depth = ____exports.FOREST_DEPTH, -- 743
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 744
	solids = { -- 745
		____exports.FOREST_BURROW, -- 745
		{ -- 747
			x = 286, -- 747
			w = 32, -- 747
			h = 44, -- 747
			y = 0, -- 747
			depth = {min = 52, max = 84}, -- 747
			label = "树根窄洞左柱" -- 747
		}, -- 747
		{ -- 748
			x = 362, -- 748
			w = 32, -- 748
			h = 44, -- 748
			y = 0, -- 748
			depth = {min = 52, max = 84}, -- 748
			label = "树根窄洞右柱" -- 748
		}, -- 748
		{ -- 749
			x = 1215, -- 749
			w = 18, -- 749
			h = 48, -- 749
			y = 0, -- 749
			depth = {min = 58, max = 92}, -- 749
			label = "溪湾石灯座" -- 749
		}, -- 749
		{ -- 750
			x = 1560, -- 750
			w = 40, -- 750
			h = 160, -- 750
			y = 0, -- 750
			depth = ____exports.FOREST_DEPTH, -- 750
			label = "林缘 1560" -- 750
		} -- 750
	}, -- 750
	zones = {{ -- 752
		x0 = 300, -- 753
		x1 = 380, -- 753
		y = 0, -- 753
		h = 6, -- 753
		tint = 2, -- 753
		label = "树根窄洞 300–380 · 蹲行" -- 753
	}, { -- 753
		x0 = 700, -- 754
		x1 = 790, -- 754
		y = 0, -- 754
		h = 6, -- 754
		tint = 3, -- 754
		label = "旧渠 700–790 · 可跑" -- 754
	}, { -- 754
		x0 = 1180, -- 755
		x1 = 1260, -- 755
		y = 0, -- 755
		h = 6, -- 755
		tint = 1, -- 755
		label = "溪湾 1180–1260 · 水里灯" -- 755
	}, { -- 755
		x0 = 1400, -- 756
		x1 = 1470, -- 756
		y = 0, -- 756
		h = 6, -- 756
		tint = 4, -- 756
		label = "林边 1400–1470" -- 756
	}}, -- 756
	arch = { -- 758
		x0 = 0, -- 758
		x1 = 0, -- 758
		y = 0, -- 758
		h = 0, -- 758
		label = "" -- 758
	}, -- 758
	stairs = {{ -- 759
		x0 = 520, -- 760
		x1 = 640, -- 760
		y0 = 22, -- 760
		y1 = 22, -- 760
		steps = 1, -- 760
		crouchStep = true, -- 760
		depth = {min = -90, max = 90}, -- 760
		label = "矮台 520–640 · 高 22" -- 760
	}, { -- 760
		x0 = 980, -- 761
		x1 = 1100, -- 761
		y0 = 22, -- 761
		y1 = 22, -- 761
		steps = 1, -- 761
		crouchStep = true, -- 761
		depth = {min = -90, max = 90}, -- 761
		label = "矮台 980–1100 · 高 22" -- 761
	}}, -- 761
	cart = { -- 763
		startX = 0, -- 763
		endX = 0, -- 763
		baseY = 0, -- 763
		bodyW = 0, -- 763
		bodyH = 0, -- 763
		wheelR = 0, -- 763
		handleOffset = 0, -- 763
		clothSide = 1 -- 763
	}, -- 763
	spawns = {{x = 120, y = 0, h = 56, label = "小满 120"}}, -- 764
	marks = {{x = 1450, y = 0, kind = 0, label = "林边安全点 1450"}, {x = 620, y = 0, kind = 3, label = "矮台 620"}, {x = 1220, y = 0, kind = 6, label = "溪湾水里灯 1220"}}, -- 765
	dims = {{x0 = 300, x1 = 380, text = "窄洞 80 · 蹲"}, {x0 = 700, x1 = 790, text = "旧渠 90 · 跑"}, {x0 = 1180, x1 = 1260, text = "溪湾 80"}, {x0 = 1400, x1 = 1470, text = "林边 70"}}, -- 770
	story = {dog = {x0 = 620, x1 = 780, speed = 56, range = 300}} -- 776
} -- 776
____exports.TOWER_DESK = { -- 779
	x = 560, -- 779
	w = 90, -- 779
	h = 32, -- 779
	y = 0, -- 779
	depth = {min = -42, max = 42}, -- 779
	id = "tower_desk", -- 779
	art = "cover_wood", -- 779
	label = "值夜桌 560–650 · 长按 E 交物" -- 779
} -- 779
--- 塔门与尾声：小满走到门前，按一次 E 敲两下；守卫开门接过针套和纸条，
-- 在登记簿里给下一个人留出一行空白。片尾可以再玩。
____exports.TOWER_ROOM = { -- 785
	key = "tower", -- 786
	originX = 0, -- 787
	name = "北塔塔门与值夜室 · 尾声", -- 788
	caption = "门前点 E 叩两下；守卒回叩开门后跨过门槛，到桌前长按 E 交红布袋、铜腰牌与纸条", -- 789
	minX = 0, -- 790
	maxX = 720, -- 791
	height = 220, -- 792
	depth = ____exports.TOWER_DEPTH, -- 793
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 794
	solids = { -- 795
		{ -- 796
			x = 180, -- 796
			w = 210, -- 796
			h = 200, -- 796
			y = 0, -- 796
			depth = ____exports.TOWER_DEPTH, -- 796
			label = "塔身左 180–390" -- 796
		}, -- 796
		{ -- 797
			x = 440, -- 797
			w = 30, -- 797
			h = 120, -- 797
			y = 0, -- 797
			depth = ____exports.TOWER_DEPTH, -- 797
			id = "tower_door", -- 797
			label = "塔门 440–470 · E 叩两下" -- 797
		}, -- 797
		{ -- 798
			x = 440, -- 798
			w = 6, -- 798
			h = 120, -- 798
			y = 0, -- 798
			depth = {min = 55, max = 95}, -- 798
			label = "门框左柱" -- 798
		}, -- 798
		{ -- 799
			x = 464, -- 799
			w = 6, -- 799
			h = 120, -- 799
			y = 0, -- 799
			depth = {min = 55, max = 95}, -- 799
			label = "门框右柱" -- 799
		}, -- 799
		{ -- 800
			x = 700, -- 800
			w = 20, -- 800
			h = 220, -- 800
			y = 0, -- 800
			depth = ____exports.TOWER_DEPTH, -- 800
			label = "塔身右墙 700–720" -- 800
		}, -- 800
		{ -- 801
			x = 400, -- 801
			w = 90, -- 801
			h = 30, -- 801
			y = 110, -- 801
			depth = ____exports.TOWER_DEPTH, -- 801
			label = "门楣 400–490" -- 801
		}, -- 801
		____exports.TOWER_DESK, -- 801
		{ -- 803
			x = 660, -- 803
			w = 40, -- 803
			h = 8, -- 803
			y = 120, -- 803
			decorative = true, -- 803
			label = "西窗 660–700" -- 803
		} -- 803
	}, -- 803
	zones = {{ -- 805
		x0 = 400, -- 806
		x1 = 490, -- 806
		y = 0, -- 806
		h = 8, -- 806
		tint = 4, -- 806
		label = "门廊 400–490" -- 806
	}, { -- 806
		x0 = 490, -- 807
		x1 = 700, -- 807
		y = 0, -- 807
		h = 8, -- 807
		tint = 3, -- 807
		label = "值夜室 490–700" -- 807
	}}, -- 807
	arch = { -- 809
		x0 = 0, -- 809
		x1 = 0, -- 809
		y = 0, -- 809
		h = 0, -- 809
		label = "" -- 809
	}, -- 809
	stairs = {}, -- 810
	cart = { -- 811
		startX = 0, -- 811
		endX = 0, -- 811
		baseY = 0, -- 811
		bodyW = 0, -- 811
		bodyH = 0, -- 811
		wheelR = 0, -- 811
		handleOffset = 0, -- 811
		clothSide = 1 -- 811
	}, -- 811
	spawns = {{x = 408, y = 0, h = 56, label = "小满 408 · 门廊里"}}, -- 812
	marks = {{x = 445, y = 0, kind = 1, label = "门前 445"}, {x = 520, y = 0, kind = 3, label = "门槛 520"}, {x = 605, y = 0, kind = 3, label = "值夜桌 605"}, {x = 680, y = 0, kind = 6, label = "西窗 680"}}, -- 813
	dims = {{x0 = 400, x1 = 490, text = "门 90"}, {x0 = 560, x1 = 650, text = "桌 90"}}, -- 819
	story = {tower = {doorX = 445, knockTicks = 90}} -- 823
} -- 823
local NO_CART = { -- 826
	startX = 0, -- 827
	endX = 0, -- 827
	baseY = 0, -- 827
	bodyW = 0, -- 827
	bodyH = 0, -- 827
	wheelR = 0, -- 827
	handleOffset = 0, -- 827
	clothSide = -1 -- 827
} -- 827
--- C2 博物馆返场：一次「时间穿梭器」的虚构现代纪念厅。
-- 玩家单人（周戍）走完柜前、走廊、末厅、回柜边四步，每步一个输入边沿。
____exports.MUSEUM_ROOM = { -- 835
	key = "museum", -- 836
	name = "博物馆 · 西厅", -- 837
	caption = "虚构 · 现代纪念厅", -- 838
	originX = 0, -- 839
	minX = 0, -- 839
	maxX = 1400, -- 839
	height = 240, -- 839
	depth = MUSEUM_DEPTH, -- 840
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 841
	solids = { -- 842
		{ -- 843
			x = 180, -- 843
			w = 80, -- 843
			h = 64, -- 843
			y = 0, -- 843
			depth = {min = -36, max = 36}, -- 843
			label = "玻璃柜 180–260 · 高 64", -- 843
			decorative = true, -- 843
			id = "museum_case" -- 843
		}, -- 843
		{ -- 844
			x = 540, -- 844
			w = 60, -- 844
			h = 140, -- 844
			y = 0, -- 844
			depth = {min = 68, max = MUSEUM_DEPTH.max}, -- 844
			label = "展墙 540–600 · 高 140", -- 844
			decorative = true -- 844
		}, -- 844
		{ -- 845
			x = 1180, -- 845
			w = 40, -- 845
			h = 160, -- 845
			y = 0, -- 845
			depth = {min = 64, max = MUSEUM_DEPTH.max}, -- 845
			label = "末厅门柱 1180–1220 · 高 160", -- 845
			decorative = true -- 845
		}, -- 845
		{ -- 846
			x = 1300, -- 846
			w = 60, -- 846
			h = 8, -- 846
			y = 120, -- 846
			depth = {min = -56, max = 56}, -- 846
			label = "西窗 1300–1360 · 高 8", -- 846
			decorative = true -- 846
		}, -- 846
		{ -- 847
			x = 1360, -- 847
			w = 40, -- 847
			h = 200, -- 847
			y = 0, -- 847
			depth = MUSEUM_DEPTH, -- 847
			label = "馆尾 1360–1400 · 高 200" -- 847
		} -- 847
	}, -- 847
	zones = {{ -- 849
		x0 = 160, -- 850
		x1 = 300, -- 850
		y = 0, -- 850
		h = 16, -- 850
		tint = 1, -- 850
		label = "玻璃柜前" -- 850
	}, { -- 850
		x0 = 860, -- 851
		x1 = 980, -- 851
		y = 0, -- 851
		h = 16, -- 851
		tint = 2, -- 851
		label = "走廊 · 孩子脚步" -- 851
	}, { -- 851
		x0 = 1210, -- 852
		x1 = 1320, -- 852
		y = 0, -- 852
		h = 16, -- 852
		tint = 3, -- 852
		label = "末厅 · 西窗" -- 852
	}}, -- 852
	arch = { -- 854
		x0 = 0, -- 854
		x1 = 0, -- 854
		y = 0, -- 854
		h = 0, -- 854
		label = "" -- 854
	}, -- 854
	stairs = {}, -- 855
	cart = NO_CART, -- 856
	spawns = {{x = 80, y = 0, h = 88, label = "周戍 80 · 展厅入口"}}, -- 857
	marks = {{x = 200, y = 0, kind = 4, label = "玻璃柜 200"}, {x = 900, y = 0, kind = 4, label = "走廊 900"}, {x = 1250, y = 0, kind = 6, label = "末厅 1250"}, {x = 1360, y = 0, kind = 0, label = "出口 1360"}}, -- 858
	dims = {{x0 = 160, x1 = 300, text = "柜 80"}, {x0 = 1180, x1 = 1220, text = "门 40"}}, -- 864
	story = {museum = {cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}} -- 868
} -- 868
--- 男主首场护送战：背着受伤的小满穿过城外巷路。
-- 巷底两名火器手与一名破障手压过来，玩家边观察边完成一次慢时连线换弹，走到巷尾脱身。
____exports.ESCORT1_ROOM = { -- 875
	key = "escort1", -- 876
	originX = 0, -- 877
	name = "城外巷路 · 第一段护送", -- 878
	caption = "背上的小满贴着肩；巷底两名火器手与一名破障手压过来，走到巷尾就算脱身", -- 879
	minX = 0, -- 880
	maxX = 1600, -- 881
	height = 220, -- 882
	depth = LANE_ROAD, -- 883
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 884
	solids = { -- 885
		{ -- 886
			x = 0, -- 886
			w = 50, -- 886
			h = 150, -- 886
			y = 0, -- 886
			label = "巷口背影 0–50", -- 886
			depth = LANE_ROAD, -- 886
			art = "wall" -- 886
		}, -- 886
		{ -- 887
			x = 380, -- 887
			w = 96, -- 887
			h = 44, -- 887
			y = 0, -- 887
			label = "塌墙 380–476 · 高 44", -- 887
			lanes = {"lower", "middle"}, -- 887
			art = "cover_stone", -- 887
			id = "e1_wall" -- 887
		}, -- 887
		{ -- 888
			x = 620, -- 888
			w = 24, -- 888
			h = 50, -- 888
			y = 0, -- 888
			label = "薄木护板 620 · 高 50", -- 888
			lanes = {"upper"}, -- 888
			art = "cover_wood", -- 888
			id = "e1_wood", -- 888
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 888
		}, -- 888
		{ -- 889
			x = 700, -- 889
			w = 40, -- 889
			h = 28, -- 889
			y = 0, -- 889
			label = "倒石 700 · 高 28", -- 889
			lanes = {"lower"}, -- 889
			art = "cover_stone" -- 889
		}, -- 889
		{ -- 890
			x = 980, -- 890
			w = 160, -- 890
			h = 36, -- 890
			y = 0, -- 890
			label = "石台 980–1140 · 高 36（可跳）", -- 890
			lanes = {"lower"}, -- 890
			art = "cover_wood" -- 890
		}, -- 890
		{ -- 891
			x = 1300, -- 891
			w = 40, -- 891
			h = 140, -- 891
			y = 0, -- 891
			label = "巷尾门柱 1300", -- 891
			lanes = {"lower", "upper"}, -- 891
			art = "gate_post" -- 891
		}, -- 891
		{ -- 892
			x = 1560, -- 892
			w = 40, -- 892
			h = 180, -- 892
			y = 0, -- 892
			label = "巷尾断墙 1560–1600 · 高 180", -- 892
			depth = LANE_ROAD, -- 892
			art = "wall" -- 892
		} -- 892
	}, -- 892
	zones = {{ -- 894
		x0 = 560, -- 894
		x1 = 900, -- 894
		y = 0, -- 894
		h = 150, -- 894
		tint = 1, -- 894
		label = "交火 560–900" -- 894
	}}, -- 894
	arch = { -- 895
		x0 = 0, -- 895
		x1 = 0, -- 895
		y = 0, -- 895
		h = 0, -- 895
		label = "" -- 895
	}, -- 895
	stairs = {{ -- 896
		x0 = 1140, -- 896
		x1 = 1300, -- 896
		y0 = 0, -- 896
		y1 = 40, -- 896
		steps = 3, -- 896
		label = "石台斜走 1140–1300", -- 896
		lanes = {"lower", "middle"} -- 896
	}}, -- 896
	cart = NO_CART, -- 897
	spawns = {{ -- 898
		x = 820, -- 899
		y = 0, -- 899
		h = 84, -- 899
		depth = 32, -- 899
		label = "火器手 820 · 中档", -- 899
		kind = "gunner", -- 899
		drop = "ammo" -- 899
	}, { -- 899
		x = 1020, -- 900
		y = 0, -- 900
		h = 84, -- 900
		depth = -28, -- 900
		label = "火器手 1020 · 浅档", -- 900
		kind = "gunner", -- 900
		drop = "ammo" -- 900
	}, { -- 900
		x = 1120, -- 901
		y = 0, -- 901
		h = 84, -- 901
		depth = -28, -- 901
		label = "破障手 1120", -- 901
		kind = "breaker", -- 901
		drop = "wedge" -- 901
	}}, -- 901
	marks = {{x = 200, y = 0, kind = 3, label = "背负起点 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 900, y = 0, kind = 0, label = "交火尽头 900"}, {x = 1500, y = 0, kind = 0, label = "安全出口 1500"}}, -- 903
	dims = {{x0 = 380, x1 = 476, text = "塌墙 96"}, {x0 = 980, x1 = 1140, text = "石台 160"}, {x0 = 1300, x1 = 1600, text = "巷尾 300"}}, -- 909
	campaign = { -- 914
		chapter = "O", -- 914
		act = 1, -- 914
		budget = 240, -- 914
		goal = "reach_exit", -- 914
		exitX = 1500, -- 914
		next = "escort2", -- 914
		checkpoint = 1, -- 914
		reloadPuzzle = true -- 914
	} -- 914
} -- 914
--- 第二段粮棚：从第一段巷尾转进粮棚，高低两条通路各放材料。
-- 上层棚架两枚木纹筹，地面一枚木纹筹与一枚铃纹筹——走齐两条通路才能凑够两种配方。
____exports.ESCORT2_ROOM = { -- 922
	key = "escort2", -- 923
	originX = 0, -- 924
	name = "粮棚 · 第二段取材", -- 925
	caption = "棚架与地面沿途收集：木纹筹两枚、铃纹筹一枚，够在工台二选一", -- 926
	minX = 0, -- 927
	maxX = 1500, -- 928
	height = 220, -- 929
	depth = LANE_ROAD, -- 930
	floors = {{y = 0, x0 = 0, x1 = 1500}}, -- 931
	solids = { -- 932
		{ -- 933
			x = 0, -- 933
			w = 50, -- 933
			h = 160, -- 933
			y = 0, -- 933
			label = "棚口背影 0–50", -- 933
			depth = LANE_ROAD, -- 933
			art = "wall" -- 933
		}, -- 933
		{ -- 934
			x = 300, -- 934
			w = 24, -- 934
			h = 64, -- 934
			y = 0, -- 934
			label = "棚架柱 300", -- 934
			lanes = {"lower"}, -- 934
			art = "cover_wood" -- 934
		}, -- 934
		{ -- 935
			x = 300, -- 935
			w = 600, -- 935
			h = 8, -- 935
			y = 64, -- 935
			label = "棚架梁 300–900 · 高 64", -- 935
			depth = {min = -44, max = -20}, -- 935
			passable = true, -- 935
			art = "cover_wood" -- 935
		}, -- 935
		{ -- 936
			x = 640, -- 936
			w = 60, -- 936
			h = 32, -- 936
			y = 0, -- 936
			label = "倒粮袋 640 · 高 32", -- 936
			lanes = {"lower"}, -- 936
			art = "grain_sack", -- 936
			id = "e2_grain_sacks" -- 936
		}, -- 936
		{ -- 937
			x = 980, -- 937
			w = 140, -- 937
			h = 48, -- 937
			y = 0, -- 937
			label = "粮台 980–1120 · 高 48", -- 937
			lanes = {"lower", "middle"}, -- 937
			art = "cover_wood" -- 937
		}, -- 937
		{ -- 938
			x = 1460, -- 938
			w = 40, -- 938
			h = 180, -- 938
			y = 0, -- 938
			label = "棚尾断墙 1460–1500 · 高 180", -- 938
			depth = LANE_ROAD, -- 938
			art = "wall" -- 938
		} -- 938
	}, -- 938
	zones = {{ -- 940
		x0 = 520, -- 940
		x1 = 900, -- 940
		y = 0, -- 940
		h = 150, -- 940
		tint = 1, -- 940
		label = "取材 520–900" -- 940
	}}, -- 940
	arch = { -- 941
		x0 = 0, -- 941
		x1 = 0, -- 941
		y = 0, -- 941
		h = 0, -- 941
		label = "" -- 941
	}, -- 941
	stairs = {{ -- 942
		x0 = 780, -- 942
		x1 = 900, -- 942
		y0 = 0, -- 942
		y1 = 64, -- 942
		steps = 3, -- 942
		label = "棚架斜梯 780–900", -- 942
		lanes = {"lower", "middle"} -- 942
	}}, -- 942
	cart = NO_CART, -- 943
	spawns = {{ -- 944
		x = 700, -- 945
		y = 0, -- 945
		h = 84, -- 945
		depth = 32, -- 945
		label = "火器手 700 · 中档", -- 945
		kind = "gunner", -- 945
		drop = "ammo" -- 945
	}, { -- 945
		x = 1080, -- 946
		y = 0, -- 946
		h = 84, -- 946
		depth = -28, -- 946
		label = "火器手 1080 · 浅档", -- 946
		kind = "gunner", -- 946
		drop = "ammo" -- 946
	}, { -- 946
		x = 1200, -- 947
		y = 0, -- 947
		h = 84, -- 947
		depth = 24, -- 947
		label = "破障手 1200", -- 947
		kind = "breaker", -- 947
		drop = "wedge" -- 947
	}}, -- 947
	marks = {{x = 200, y = 0, kind = 3, label = "进棚 200"}, {x = 476, y = 0, kind = 3, label = "棚架下 476"}, {x = 900, y = 0, kind = 0, label = "棚架尽头 900"}, {x = 1400, y = 0, kind = 0, label = "粮棚出口 1400"}}, -- 949
	dims = {{x0 = 300, x1 = 900, text = "棚架 600"}, {x0 = 980, x1 = 1120, text = "粮台 140"}}, -- 955
	pickups = {{ -- 959
		id = "e2_wood_a", -- 960
		kind = "wood", -- 960
		x = 380, -- 960
		y = 0, -- 960
		label = "木纹筹 · 棚下" -- 960
	}, { -- 960
		id = "e2_bell", -- 961
		kind = "bell", -- 961
		x = 560, -- 961
		y = 0, -- 961
		label = "铃纹筹 · 粮袋后" -- 961
	}, { -- 961
		id = "e2_wood_b", -- 962
		kind = "wood", -- 962
		x = 820, -- 962
		y = 0, -- 962
		label = "木纹筹 · 棚架后" -- 962
	}}, -- 962
	campaign = { -- 964
		chapter = "O", -- 964
		act = 2, -- 964
		budget = 240, -- 964
		goal = "reach_exit", -- 964
		exitX = 1400, -- 964
		next = "escort3", -- 964
		checkpoint = 1, -- 964
		reloadPuzzle = true -- 964
	} -- 964
} -- 964
--- 第三段安全工台：放下小满，看材料与两张配方，改制、装备、离站再背起。
-- 工台前的薄掩体与两个靶位用于当场试射：灯纹穿掩体、铃纹同时惊起两个声源。
____exports.ESCORT3_ROOM = { -- 971
	key = "escort3", -- 972
	originX = 0, -- 973
	name = "山腰工台 · 第三段改制", -- 974
	caption = "放下小满 → 工台按 E 看配方 → 选一件改制装备 → 试射一枪 → 离站重新背起", -- 975
	minX = 0, -- 976
	maxX = 1200, -- 977
	height = 220, -- 978
	depth = LANE_ROAD, -- 979
	floors = {{y = 0, x0 = 0, x1 = 1200}}, -- 980
	solids = { -- 981
		{ -- 982
			x = 0, -- 982
			w = 50, -- 982
			h = 160, -- 982
			y = 0, -- 982
			label = "工台口背影 0–50", -- 982
			depth = LANE_ROAD, -- 982
			art = "wall" -- 982
		}, -- 982
		{ -- 983
			x = 560, -- 983
			w = 120, -- 983
			h = 44, -- 983
			y = 0, -- 983
			label = "工台 560–680 · 高 44", -- 983
			lanes = {"middle", "upper"}, -- 983
			art = "cover_wood", -- 983
			id = "e3_bench" -- 983
		}, -- 983
		{ -- 984
			x = 720, -- 984
			w = 48, -- 984
			h = 52, -- 984
			y = 0, -- 984
			label = "试射薄掩体 720–768 · 高 52", -- 984
			lanes = {"lower", "middle"}, -- 984
			art = "cover_stone", -- 984
			id = "e3_cover" -- 984
		}, -- 984
		{ -- 985
			x = 1050, -- 985
			w = 40, -- 985
			h = 140, -- 985
			y = 0, -- 985
			label = "出站门柱 1050", -- 985
			lanes = {"lower", "upper"}, -- 985
			art = "gate_post" -- 985
		}, -- 985
		{ -- 986
			x = 1170, -- 986
			w = 30, -- 986
			h = 180, -- 986
			y = 0, -- 986
			label = "出站断墙 1170–1200 · 高 180", -- 986
			depth = LANE_ROAD, -- 986
			art = "wall" -- 986
		} -- 986
	}, -- 986
	zones = {{ -- 988
		x0 = 560, -- 988
		x1 = 960, -- 988
		y = 0, -- 988
		h = 120, -- 988
		tint = 3, -- 988
		label = "工台安全区 560–960" -- 988
	}}, -- 988
	arch = { -- 989
		x0 = 0, -- 989
		x1 = 0, -- 989
		y = 0, -- 989
		h = 0, -- 989
		label = "" -- 989
	}, -- 989
	stairs = {}, -- 990
	cart = NO_CART, -- 991
	spawns = {{ -- 992
		x = 820, -- 993
		y = 0, -- 993
		h = 84, -- 993
		depth = 16, -- 993
		label = "试射靶一 820", -- 993
		kind = "target" -- 993
	}, { -- 993
		x = 940, -- 994
		y = 0, -- 994
		h = 84, -- 994
		depth = -16, -- 994
		label = "试射靶二 940", -- 994
		kind = "target" -- 994
	}}, -- 994
	marks = {{x = 300, y = 0, kind = 0, label = "制前检查点 300"}, {x = 640, y = 0, kind = 3, label = "工台 640"}, {x = 960, y = 0, kind = 0, label = "制后检查点 960"}, {x = 1150, y = 0, kind = 0, label = "出站 1150"}}, -- 996
	dims = {{x0 = 560, x1 = 680, text = "工台 120"}, {x0 = 720, x1 = 768, text = "掩体 48"}}, -- 1002
	campaign = { -- 1006
		chapter = "O", -- 1006
		act = 3, -- 1006
		budget = 240, -- 1006
		goal = "reach_exit", -- 1006
		exitX = 1125, -- 1006
		next = "escort4", -- 1006
		checkpoint = 1, -- 1006
		reloadPuzzle = true -- 1006
	} -- 1006
} -- 1006
--- 第四段山道：边走边换弹的窄道，塌方与追兵逼玩家在换弹与脱身之间选。
____exports.ESCORT4_ROOM = { -- 1012
	key = "escort4", -- 1013
	originX = 0, -- 1014
	name = "山道 · 第四段脱身", -- 1015
	caption = "窄道上两个火器手与一个破障手；换弹时世界会慢下来，也可以滚身脱出", -- 1016
	minX = 0, -- 1017
	maxX = 1400, -- 1018
	height = 240, -- 1019
	depth = LANE_ROAD, -- 1020
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1021
	solids = { -- 1022
		{ -- 1023
			x = 0, -- 1023
			w = 50, -- 1023
			h = 170, -- 1023
			y = 0, -- 1023
			label = "山道口 0–50", -- 1023
			depth = LANE_ROAD, -- 1023
			art = "wall" -- 1023
		}, -- 1023
		{ -- 1024
			x = 380, -- 1024
			w = 80, -- 1024
			h = 40, -- 1024
			y = 0, -- 1024
			label = "塌方 380–460 · 高 40", -- 1024
			lanes = {"lower", "middle"}, -- 1024
			art = "cover_stone", -- 1024
			id = "e4_fall" -- 1024
		}, -- 1024
		{ -- 1025
			x = 680, -- 1025
			w = 24, -- 1025
			h = 50, -- 1025
			y = 0, -- 1025
			label = "薄木护板 680 · 高 50", -- 1025
			lanes = {"upper"}, -- 1025
			art = "cover_wood", -- 1025
			id = "e4_wood", -- 1025
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 1025
		}, -- 1025
		{ -- 1026
			x = 900, -- 1026
			w = 60, -- 1026
			h = 36, -- 1026
			y = 0, -- 1026
			label = "断口 900–960 · 高 36（可跳）", -- 1026
			lanes = {"lower", "middle"}, -- 1026
			art = "cover_stone" -- 1026
		}, -- 1026
		{ -- 1027
			x = 1120, -- 1027
			w = 40, -- 1027
			h = 32, -- 1027
			y = 0, -- 1027
			label = "倒石 1120 · 高 32", -- 1027
			lanes = {"lower"}, -- 1027
			art = "cover_stone" -- 1027
		}, -- 1027
		{ -- 1028
			x = 1350, -- 1028
			w = 50, -- 1028
			h = 200, -- 1028
			y = 0, -- 1028
			label = "山道尾壁 1350–1400 · 高 200", -- 1028
			depth = LANE_ROAD, -- 1028
			art = "wall" -- 1028
		} -- 1028
	}, -- 1028
	zones = {{ -- 1030
		x0 = 500, -- 1030
		x1 = 900, -- 1030
		y = 0, -- 1030
		h = 160, -- 1030
		tint = 2, -- 1030
		label = "窄道 500–900" -- 1030
	}}, -- 1030
	arch = { -- 1031
		x0 = 0, -- 1031
		x1 = 0, -- 1031
		y = 0, -- 1031
		h = 0, -- 1031
		label = "" -- 1031
	}, -- 1031
	stairs = {}, -- 1032
	cart = NO_CART, -- 1033
	spawns = {{ -- 1034
		x = 620, -- 1035
		y = 0, -- 1035
		h = 84, -- 1035
		depth = 32, -- 1035
		label = "火器手 620 · 中档", -- 1035
		kind = "gunner", -- 1035
		drop = "ammo" -- 1035
	}, { -- 1035
		x = 840, -- 1036
		y = 0, -- 1036
		h = 84, -- 1036
		depth = -28, -- 1036
		label = "火器手 840 · 浅档", -- 1036
		kind = "gunner", -- 1036
		drop = "ammo" -- 1036
	}, { -- 1036
		x = 1060, -- 1037
		y = 0, -- 1037
		h = 84, -- 1037
		depth = 24, -- 1037
		label = "破障手 1060", -- 1037
		kind = "breaker", -- 1037
		drop = "wedge" -- 1037
	}}, -- 1037
	marks = {{x = 200, y = 0, kind = 3, label = "进山道 200"}, {x = 476, y = 0, kind = 3, label = "塌方后 476"}, {x = 960, y = 0, kind = 0, label = "断口 960"}, {x = 1300, y = 0, kind = 0, label = "山道出口 1300"}}, -- 1039
	dims = {{x0 = 380, x1 = 460, text = "塌方 80"}, {x0 = 900, x1 = 960, text = "断口 60"}}, -- 1045
	campaign = { -- 1049
		chapter = "O", -- 1049
		act = 4, -- 1049
		budget = 240, -- 1049
		goal = "reach_exit", -- 1049
		exitX = 1300, -- 1049
		next = "escort5", -- 1049
		checkpoint = 1, -- 1049
		reloadPuzzle = true -- 1049
	} -- 1049
} -- 1049
--- 第五段山道：带着自己改制的武器走到塔门；出口直接接北塔。
____exports.ESCORT5_ROOM = { -- 1055
	key = "escort5", -- 1056
	originX = 0, -- 1057
	name = "塔前山道 · 第五段", -- 1058
	caption = "最后一段：带自己的武器走到塔门，走到 1320 就进北塔", -- 1059
	minX = 0, -- 1060
	maxX = 1400, -- 1061
	height = 240, -- 1062
	depth = LANE_ROAD, -- 1063
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1064
	solids = { -- 1065
		{ -- 1066
			x = 0, -- 1066
			w = 50, -- 1066
			h = 170, -- 1066
			y = 0, -- 1066
			label = "山道口 0–50", -- 1066
			depth = LANE_ROAD, -- 1066
			art = "wall" -- 1066
		}, -- 1066
		{ -- 1067
			x = 320, -- 1067
			w = 96, -- 1067
			h = 44, -- 1067
			y = 0, -- 1067
			label = "石阶塌墙 320–416 · 高 44", -- 1067
			lanes = {"lower", "middle"}, -- 1067
			art = "cover_stone", -- 1067
			id = "e5_wall" -- 1067
		}, -- 1067
		{ -- 1068
			x = 700, -- 1068
			w = 160, -- 1068
			h = 36, -- 1068
			y = 0, -- 1068
			label = "石台 700–860 · 高 36（可跳）", -- 1068
			lanes = {"lower"}, -- 1068
			art = "cover_wood" -- 1068
		}, -- 1068
		{ -- 1069
			x = 1050, -- 1069
			w = 40, -- 1069
			h = 140, -- 1069
			y = 0, -- 1069
			label = "塔前门柱 1050", -- 1069
			lanes = {"lower", "upper"}, -- 1069
			art = "gate_post" -- 1069
		}, -- 1069
		{ -- 1070
			x = 1370, -- 1070
			w = 30, -- 1070
			h = 200, -- 1070
			y = 0, -- 1070
			label = "塔前壁 1370–1400 · 高 200", -- 1070
			depth = LANE_ROAD, -- 1070
			art = "wall" -- 1070
		} -- 1070
	}, -- 1070
	zones = {{ -- 1072
		x0 = 600, -- 1072
		x1 = 960, -- 1072
		y = 0, -- 1072
		h = 160, -- 1072
		tint = 4, -- 1072
		label = "塔前 600–960" -- 1072
	}}, -- 1072
	arch = { -- 1073
		x0 = 0, -- 1073
		x1 = 0, -- 1073
		y = 0, -- 1073
		h = 0, -- 1073
		label = "" -- 1073
	}, -- 1073
	stairs = {{ -- 1074
		x0 = 860, -- 1074
		x1 = 980, -- 1074
		y0 = 0, -- 1074
		y1 = 40, -- 1074
		steps = 3, -- 1074
		label = "石台斜走 860–980", -- 1074
		lanes = {"lower", "middle"} -- 1074
	}}, -- 1074
	cart = NO_CART, -- 1075
	spawns = {{ -- 1076
		x = 560, -- 1077
		y = 0, -- 1077
		h = 84, -- 1077
		depth = 32, -- 1077
		label = "火器手 560 · 中档", -- 1077
		kind = "gunner", -- 1077
		drop = "ammo" -- 1077
	}, { -- 1077
		x = 780, -- 1078
		y = 0, -- 1078
		h = 84, -- 1078
		depth = -28, -- 1078
		label = "火器手 780 · 浅档", -- 1078
		kind = "gunner", -- 1078
		drop = "ammo" -- 1078
	}, { -- 1078
		x = 980, -- 1079
		y = 0, -- 1079
		h = 84, -- 1079
		depth = 24, -- 1079
		label = "持盾手 980", -- 1079
		kind = "shield", -- 1079
		drop = "shield" -- 1079
	}}, -- 1079
	marks = {{x = 200, y = 0, kind = 3, label = "进塔前 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 960, y = 0, kind = 0, label = "塔前 960"}, {x = 1320, y = 0, kind = 0, label = "塔门 1320"}}, -- 1081
	dims = {{x0 = 320, x1 = 416, text = "塌墙 96"}, {x0 = 700, x1 = 860, text = "石台 160"}}, -- 1087
	campaign = { -- 1091
		chapter = "O", -- 1091
		act = 5, -- 1091
		budget = 240, -- 1091
		goal = "reach_exit", -- 1091
		exitX = 1320, -- 1091
		next = "tower", -- 1091
		checkpoint = 1, -- 1091
		reloadPuzzle = true -- 1091
	} -- 1091
} -- 1091
--- 男主线五段护送（escort1 / escort2 / escort4 / escort5）的种子驱动遭遇变体池：
-- - 变体 0 与房间默认 spawns 完全一致（兼容基准回放与调试夹具）；
-- - 变体 1 / 变体 2 在正式与章节男主线按 (seed, attempt, roomKey) 确定性切换敌兵编组与掉落，
--   让每轮护送与倒地重开具备真正的局内战术变化。
____exports.ESCORT_VARIANTS = { -- 1100
	escort1 = {____exports.ESCORT1_ROOM.spawns, {{ -- 1101
		x = 760, -- 1104
		y = 0, -- 1104
		h = 84, -- 1104
		depth = 28, -- 1104
		label = "火器手 760 · 上档", -- 1104
		kind = "gunner", -- 1104
		drop = "ammo" -- 1104
	}, { -- 1104
		x = 940, -- 1105
		y = 0, -- 1105
		h = 84, -- 1105
		depth = 0, -- 1105
		label = "破障手 940 · 中档", -- 1105
		kind = "breaker", -- 1105
		drop = "wedge" -- 1105
	}, { -- 1105
		x = 1140, -- 1106
		y = 0, -- 1106
		h = 84, -- 1106
		depth = -24, -- 1106
		label = "火器手 1140 · 浅档", -- 1106
		kind = "gunner", -- 1106
		drop = "ammo" -- 1106
	}, { -- 1106
		x = 1260, -- 1107
		y = 0, -- 1107
		h = 84, -- 1107
		depth = 24, -- 1107
		label = "破障手 1260 · 上档", -- 1107
		kind = "breaker", -- 1107
		drop = "wedge" -- 1107
	}}, {{ -- 1107
		x = 800, -- 1110
		y = 0, -- 1110
		h = 84, -- 1110
		depth = 0, -- 1110
		label = "持盾手 800 · 中档", -- 1110
		kind = "shield", -- 1110
		drop = "shield" -- 1110
	}, { -- 1110
		x = 1020, -- 1111
		y = 0, -- 1111
		h = 84, -- 1111
		depth = 32, -- 1111
		label = "火器手 1020 · 上档", -- 1111
		kind = "gunner", -- 1111
		drop = "ammo" -- 1111
	}, { -- 1111
		x = 1180, -- 1112
		y = 0, -- 1112
		h = 84, -- 1112
		depth = -28, -- 1112
		label = "火器手 1180 · 浅档", -- 1112
		kind = "gunner", -- 1112
		drop = "ammo" -- 1112
	}}}, -- 1112
	escort2 = {____exports.ESCORT2_ROOM.spawns, {{ -- 1115
		x = 680, -- 1118
		y = 0, -- 1118
		h = 84, -- 1118
		depth = -24, -- 1118
		label = "破障手 680 · 浅档", -- 1118
		kind = "breaker", -- 1118
		drop = "wedge" -- 1118
	}, { -- 1118
		x = 920, -- 1119
		y = 0, -- 1119
		h = 84, -- 1119
		depth = 32, -- 1119
		label = "火器手 920 · 上档", -- 1119
		kind = "gunner", -- 1119
		drop = "ammo" -- 1119
	}, { -- 1119
		x = 1140, -- 1120
		y = 0, -- 1120
		h = 84, -- 1120
		depth = 20, -- 1120
		label = "破障手 1140 · 上档", -- 1120
		kind = "breaker", -- 1120
		drop = "wedge" -- 1120
	}, { -- 1120
		x = 1260, -- 1121
		y = 0, -- 1121
		h = 84, -- 1121
		depth = -20, -- 1121
		label = "火器手 1260 · 浅档", -- 1121
		kind = "gunner", -- 1121
		drop = "ammo" -- 1121
	}}, {{ -- 1121
		x = 640, -- 1124
		y = 0, -- 1124
		h = 84, -- 1124
		depth = 32, -- 1124
		label = "火器手 640 · 上档", -- 1124
		kind = "gunner", -- 1124
		drop = "ammo" -- 1124
	}, { -- 1124
		x = 880, -- 1125
		y = 0, -- 1125
		h = 84, -- 1125
		depth = 0, -- 1125
		label = "持盾手 880 · 中档", -- 1125
		kind = "shield", -- 1125
		drop = "shield" -- 1125
	}, { -- 1125
		x = 1140, -- 1126
		y = 0, -- 1126
		h = 84, -- 1126
		depth = -28, -- 1126
		label = "火器手 1140 · 浅档", -- 1126
		kind = "gunner", -- 1126
		drop = "ammo" -- 1126
	}}}, -- 1126
	escort4 = {____exports.ESCORT4_ROOM.spawns, {{ -- 1129
		x = 580, -- 1132
		y = 0, -- 1132
		h = 84, -- 1132
		depth = -24, -- 1132
		label = "火器手 580 · 浅档", -- 1132
		kind = "gunner", -- 1132
		drop = "ammo" -- 1132
	}, { -- 1132
		x = 780, -- 1133
		y = 0, -- 1133
		h = 84, -- 1133
		depth = 16, -- 1133
		label = "破障手 780 · 中档", -- 1133
		kind = "breaker", -- 1133
		drop = "wedge" -- 1133
	}, { -- 1133
		x = 980, -- 1134
		y = 0, -- 1134
		h = 84, -- 1134
		depth = -16, -- 1134
		label = "持盾手 980 · 浅档", -- 1134
		kind = "shield", -- 1134
		drop = "shield" -- 1134
	}, { -- 1134
		x = 1140, -- 1135
		y = 0, -- 1135
		h = 84, -- 1135
		depth = 28, -- 1135
		label = "火器手 1140 · 上档", -- 1135
		kind = "gunner", -- 1135
		drop = "ammo" -- 1135
	}}, {{ -- 1135
		x = 640, -- 1138
		y = 0, -- 1138
		h = 84, -- 1138
		depth = 16, -- 1138
		label = "持盾手 640 · 中档", -- 1138
		kind = "shield", -- 1138
		drop = "shield" -- 1138
	}, { -- 1138
		x = 820, -- 1139
		y = 0, -- 1139
		h = 84, -- 1139
		depth = -28, -- 1139
		label = "火器手 820 · 浅档", -- 1139
		kind = "gunner", -- 1139
		drop = "ammo" -- 1139
	}, { -- 1139
		x = 1020, -- 1140
		y = 0, -- 1140
		h = 84, -- 1140
		depth = 0, -- 1140
		label = "破障手 1020 · 中档", -- 1140
		kind = "breaker", -- 1140
		drop = "wedge" -- 1140
	}, { -- 1140
		x = 1180, -- 1141
		y = 0, -- 1141
		h = 84, -- 1141
		depth = 28, -- 1141
		label = "火器手 1180 · 上档", -- 1141
		kind = "gunner", -- 1141
		drop = "ammo" -- 1141
	}}}, -- 1141
	escort5 = {____exports.ESCORT5_ROOM.spawns, {{ -- 1144
		x = 520, -- 1147
		y = 0, -- 1147
		h = 84, -- 1147
		depth = -24, -- 1147
		label = "火器手 520 · 浅档", -- 1147
		kind = "gunner", -- 1147
		drop = "ammo" -- 1147
	}, { -- 1147
		x = 740, -- 1148
		y = 0, -- 1148
		h = 84, -- 1148
		depth = 16, -- 1148
		label = "持盾手 740 · 中档", -- 1148
		kind = "shield", -- 1148
		drop = "shield" -- 1148
	}, { -- 1148
		x = 920, -- 1149
		y = 0, -- 1149
		h = 84, -- 1149
		depth = -20, -- 1149
		label = "破障手 920 · 浅档", -- 1149
		kind = "breaker", -- 1149
		drop = "wedge" -- 1149
	}, { -- 1149
		x = 1100, -- 1150
		y = 0, -- 1150
		h = 84, -- 1150
		depth = 28, -- 1150
		label = "火器手 1100 · 上档", -- 1150
		kind = "gunner", -- 1150
		drop = "ammo" -- 1150
	}}, {{ -- 1150
		x = 580, -- 1153
		y = 0, -- 1153
		h = 84, -- 1153
		depth = 0, -- 1153
		label = "持盾手 580 · 中档", -- 1153
		kind = "shield", -- 1153
		drop = "shield" -- 1153
	}, { -- 1153
		x = 760, -- 1154
		y = 0, -- 1154
		h = 84, -- 1154
		depth = 32, -- 1154
		label = "火器手 760 · 上档", -- 1154
		kind = "gunner", -- 1154
		drop = "ammo" -- 1154
	}, { -- 1154
		x = 940, -- 1155
		y = 0, -- 1155
		h = 84, -- 1155
		depth = -28, -- 1155
		label = "火器手 940 · 浅档", -- 1155
		kind = "gunner", -- 1155
		drop = "ammo" -- 1155
	}, { -- 1155
		x = 1100, -- 1156
		y = 0, -- 1156
		h = 84, -- 1156
		depth = 16, -- 1156
		label = "持盾手 1100 · 中档", -- 1156
		kind = "shield", -- 1156
		drop = "shield" -- 1156
	}}}, -- 1156
	north_road_a = {{{ -- 1159
		x = 1280, -- 1161
		y = 0, -- 1161
		h = 84, -- 1161
		depth = 48, -- 1161
		label = "山脚火器手 1280", -- 1161
		kind = "gunner", -- 1161
		drop = "ammo" -- 1161
	}, { -- 1161
		x = 1580, -- 1162
		y = 0, -- 1162
		h = 84, -- 1162
		depth = -44, -- 1162
		label = "残坊持盾手 1580", -- 1162
		kind = "shield", -- 1162
		shieldHp = 2, -- 1162
		drop = "shield" -- 1162
	}, { -- 1162
		x = 1780, -- 1163
		y = 0, -- 1163
		h = 84, -- 1163
		depth = 36, -- 1163
		label = "山坡破障手 1780", -- 1163
		kind = "breaker", -- 1163
		drop = "wedge" -- 1163
	}}, {{ -- 1163
		x = 1220, -- 1166
		y = 0, -- 1166
		h = 84, -- 1166
		depth = -46, -- 1166
		label = "残坊火器手 1220", -- 1166
		kind = "gunner", -- 1166
		drop = "ammo" -- 1166
	}, { -- 1166
		x = 1420, -- 1167
		y = 0, -- 1167
		h = 84, -- 1167
		depth = 12, -- 1167
		label = "山道破障手 1420", -- 1167
		kind = "breaker", -- 1167
		drop = "wedge" -- 1167
	}, { -- 1167
		x = 1640, -- 1168
		y = 0, -- 1168
		h = 84, -- 1168
		depth = 52, -- 1168
		label = "高坡火器手 1640", -- 1168
		kind = "gunner", -- 1168
		drop = "ammo" -- 1168
	}, { -- 1168
		x = 1800, -- 1169
		y = 0, -- 1169
		h = 84, -- 1169
		depth = -32, -- 1169
		label = "山坡破障手 1800", -- 1169
		kind = "breaker", -- 1169
		drop = "wedge" -- 1169
	}}, {{ -- 1169
		x = 1260, -- 1172
		y = 0, -- 1172
		h = 84, -- 1172
		depth = 0, -- 1172
		label = "残坊持盾手 1260", -- 1172
		kind = "shield", -- 1172
		shieldHp = 2, -- 1172
		drop = "shield" -- 1172
	}, { -- 1172
		x = 1500, -- 1173
		y = 0, -- 1173
		h = 84, -- 1173
		depth = 54, -- 1173
		label = "远侧火器手 1500", -- 1173
		kind = "gunner", -- 1173
		drop = "ammo" -- 1173
	}, { -- 1173
		x = 1720, -- 1174
		y = 0, -- 1174
		h = 84, -- 1174
		depth = -50, -- 1174
		label = "近侧火器手 1720", -- 1174
		kind = "gunner", -- 1174
		drop = "ammo" -- 1174
	}, { -- 1174
		x = 1820, -- 1175
		y = 0, -- 1175
		h = 84, -- 1175
		depth = 20, -- 1175
		label = "山坡破障手 1820", -- 1175
		kind = "breaker", -- 1175
		drop = "wedge" -- 1175
	}}}, -- 1175
	north_road_c = {{{ -- 1178
		x = 4040, -- 1180
		y = 0, -- 1180
		h = 84, -- 1180
		depth = 50, -- 1180
		label = "危崖火器手 4040", -- 1180
		kind = "gunner", -- 1180
		drop = "ammo" -- 1180
	}, { -- 1180
		x = 4380, -- 1181
		y = 0, -- 1181
		h = 84, -- 1181
		depth = -48, -- 1181
		label = "山道破障手 4380", -- 1181
		kind = "breaker", -- 1181
		drop = "wedge" -- 1181
	}, { -- 1181
		x = 4720, -- 1182
		y = 0, -- 1182
		h = 84, -- 1182
		depth = 38, -- 1182
		label = "塔前持盾手 4720", -- 1182
		kind = "shield", -- 1182
		shieldHp = 2, -- 1182
		drop = "shield" -- 1182
	}, { -- 1182
		x = 5120, -- 1183
		y = 0, -- 1183
		h = 84, -- 1183
		depth = -36, -- 1183
		label = "塔前火器手 5120", -- 1183
		kind = "gunner", -- 1183
		drop = "ammo" -- 1183
	}}, { -- 1183
		{ -- 1186
			x = 3980, -- 1186
			y = 0, -- 1186
			h = 84, -- 1186
			depth = -44, -- 1186
			label = "危崖火器手 3980", -- 1186
			kind = "gunner", -- 1186
			drop = "ammo" -- 1186
		}, -- 1186
		{ -- 1187
			x = 4280, -- 1187
			y = 0, -- 1187
			h = 84, -- 1187
			depth = 32, -- 1187
			label = "危崖破障手 4280", -- 1187
			kind = "breaker", -- 1187
			drop = "wedge" -- 1187
		}, -- 1187
		{ -- 1188
			x = 4620, -- 1188
			y = 0, -- 1188
			h = 84, -- 1188
			depth = -24, -- 1188
			label = "崖口持盾手 4620", -- 1188
			kind = "shield", -- 1188
			shieldHp = 2, -- 1188
			drop = "shield" -- 1188
		}, -- 1188
		{ -- 1189
			x = 4960, -- 1189
			y = 0, -- 1189
			h = 84, -- 1189
			depth = 52, -- 1189
			label = "塔道破障手 4960", -- 1189
			kind = "breaker", -- 1189
			drop = "wedge" -- 1189
		}, -- 1189
		{ -- 1190
			x = 5180, -- 1190
			y = 0, -- 1190
			h = 84, -- 1190
			depth = 0, -- 1190
			label = "塔前火器手 5180", -- 1190
			kind = "gunner", -- 1190
			drop = "ammo" -- 1190
		} -- 1190
	}, { -- 1190
		{ -- 1193
			x = 4060, -- 1193
			y = 0, -- 1193
			h = 84, -- 1193
			depth = 18, -- 1193
			label = "危崖持盾手 4060", -- 1193
			kind = "shield", -- 1193
			shieldHp = 2, -- 1193
			drop = "shield" -- 1193
		}, -- 1193
		{ -- 1194
			x = 4340, -- 1194
			y = 0, -- 1194
			h = 84, -- 1194
			depth = 54, -- 1194
			label = "远崖火器手 4340", -- 1194
			kind = "gunner", -- 1194
			drop = "ammo" -- 1194
		}, -- 1194
		{ -- 1195
			x = 4680, -- 1195
			y = 0, -- 1195
			h = 84, -- 1195
			depth = -52, -- 1195
			label = "近崖火器手 4680", -- 1195
			kind = "gunner", -- 1195
			drop = "ammo" -- 1195
		}, -- 1195
		{ -- 1196
			x = 4980, -- 1196
			y = 0, -- 1196
			h = 84, -- 1196
			depth = -10, -- 1196
			label = "塔前持盾手 4980", -- 1196
			kind = "shield", -- 1196
			shieldHp = 2, -- 1196
			drop = "shield" -- 1196
		}, -- 1196
		{ -- 1197
			x = 5220, -- 1197
			y = 0, -- 1197
			h = 84, -- 1197
			depth = 34, -- 1197
			label = "塔道破障手 5220", -- 1197
			kind = "breaker", -- 1197
			drop = "wedge" -- 1197
		} -- 1197
	}} -- 1197
} -- 1197
--- S1 十字街：同一个街口先教单方向火器，再让破障手从街角压近。
-- 外檐线与布行线都从这里的出口分叉；井背是退回点，窗台是可选的翻窗捷径。
____exports.S1_CROSSROAD = { -- 1206
	key = "s1-crossroad", -- 1207
	name = "S1 · 十字街", -- 1208
	caption = "井背 → 摊后窄道 → 观察转角 → 街角压近者。薄木挡与窗台分别通向 S2 的两条线。", -- 1209
	originX = 0, -- 1210
	minX = 0, -- 1211
	maxX = 1600, -- 1212
	height = 220, -- 1213
	depth = LANE_ROAD, -- 1214
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 1215
	solids = { -- 1216
		{ -- 1217
			x = 180, -- 1217
			w = 88, -- 1217
			h = 56, -- 1217
			y = 0, -- 1217
			label = "井背 180–268 · 高 56", -- 1217
			lanes = {"lower"}, -- 1217
			art = "cover_stone", -- 1217
			id = "s1_well" -- 1217
		}, -- 1217
		{ -- 1218
			x = 360, -- 1218
			w = 160, -- 1218
			h = 44, -- 1218
			y = 0, -- 1218
			label = "摊后柜台 360–520 · 高 44", -- 1218
			lanes = {"lower", "middle"}, -- 1218
			art = "cover_wood" -- 1218
		}, -- 1218
		{ -- 1219
			x = 620, -- 1219
			w = 44, -- 1219
			h = 24, -- 1219
			y = 0, -- 1219
			label = "观察转角石基 620–664 · 高 24", -- 1219
			lanes = {"lower"}, -- 1219
			art = "cover_stone" -- 1219
		}, -- 1219
		{ -- 1220
			x = 1130, -- 1220
			w = 20, -- 1220
			h = 120, -- 1220
			y = 0, -- 1220
			label = "窗柱左", -- 1220
			lanes = {"upper"}, -- 1220
			art = "wall" -- 1220
		}, -- 1220
		{ -- 1221
			x = 1150, -- 1221
			w = 80, -- 1221
			h = 44, -- 1221
			y = 0, -- 1221
			label = "窗台 1150–1230 · 高 44", -- 1221
			lanes = {"upper"}, -- 1221
			art = "cover_wood" -- 1221
		}, -- 1221
		{ -- 1222
			x = 1230, -- 1222
			w = 20, -- 1222
			h = 120, -- 1222
			y = 0, -- 1222
			label = "窗柱右", -- 1222
			lanes = {"upper"}, -- 1222
			art = "wall" -- 1222
		}, -- 1222
		{ -- 1223
			x = 1460, -- 1223
			w = 40, -- 1223
			h = 140, -- 1223
			y = 0, -- 1223
			label = "街尾门柱", -- 1223
			lanes = {"lower", "upper"}, -- 1223
			art = "gate_post" -- 1223
		} -- 1223
	}, -- 1223
	zones = {{ -- 1225
		x0 = 700, -- 1225
		x1 = 960, -- 1225
		y = 0, -- 1225
		h = 150, -- 1225
		tint = 1, -- 1225
		label = "街角交火 700–960" -- 1225
	}}, -- 1225
	arch = { -- 1226
		x0 = 0, -- 1226
		x1 = 0, -- 1226
		y = 0, -- 1226
		h = 0, -- 1226
		label = "" -- 1226
	}, -- 1226
	stairs = {{ -- 1227
		x0 = 900, -- 1227
		x1 = 1040, -- 1227
		y0 = 0, -- 1227
		y1 = 40, -- 1227
		steps = 4, -- 1227
		label = "石基斜走 900–1040 · 高 40", -- 1227
		lanes = {"lower", "middle"} -- 1227
	}}, -- 1227
	cart = NO_CART, -- 1228
	spawns = {{ -- 1229
		x = 760, -- 1230
		y = 0, -- 1230
		h = 84, -- 1230
		depth = 32, -- 1230
		label = "单方向火器手 760", -- 1230
		kind = "gunner", -- 1230
		drop = "ammo" -- 1230
	}, { -- 1230
		x = 880, -- 1231
		y = 0, -- 1231
		h = 84, -- 1231
		label = "街角压近者 880", -- 1231
		kind = "breaker", -- 1231
		drop = "wedge" -- 1231
	}}, -- 1231
	marks = {{x = 220, y = 0, kind = 1, label = "井背安全点 220"}, {x = 640, y = 0, kind = 0, label = "观察转角 640"}, {x = 1190, y = 0, kind = 0, label = "窗台捷径 1190"}, {x = 1500, y = 0, kind = 0, label = "出口 1500"}}, -- 1233
	dims = {{x0 = 180, x1 = 268, text = "井 88"}, {x0 = 360, x1 = 520, text = "柜台 160"}, {x0 = 900, x1 = 1040, text = "石基 140"}}, -- 1239
	companion = {waitX = 220, waitDepth = -32, joinX = 900}, -- 1244
	campaign = { -- 1245
		chapter = "S", -- 1245
		act = 1, -- 1245
		budget = 210, -- 1245
		goal = "reach_exit", -- 1245
		next = "s2-drygoods", -- 1245
		exitX = 1500, -- 1245
		checkpoint = 1 -- 1245
	} -- 1245
} -- 1245
--- S2 布行与外檐：近檐柱下短跨、可碎摊挡与转角装卸面是一条线；
-- 从染布架侧面进布行、绕柜到窗板背后放板、后仓折回是另一条线。两条线同通牌楼。
____exports.S2_DRYGOODS = { -- 1252
	key = "s2-drygoods", -- 1253
	name = "S2 · 布行与外檐", -- 1254
	caption = "近檐：檐柱短跨、薄木摊挡、装卸面。远帘：染布架入内、绕柜、放窗板、后仓折回。两路同通牌楼。", -- 1255
	originX = 1600, -- 1256
	minX = 0, -- 1257
	maxX = 1800, -- 1258
	height = 230, -- 1259
	depth = LANE_ROAD, -- 1260
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1261
	pickups = {{ -- 1262
		id = "s2_scrap_1", -- 1263
		kind = "scrap", -- 1263
		x = 520, -- 1263
		y = 0, -- 1263
		depth = 0, -- 1263
		label = "废木料 · 薄木摊挡脚下" -- 1263
	}, { -- 1263
		id = "s2_scrap_2", -- 1264
		kind = "scrap", -- 1264
		x = 760, -- 1264
		y = 0, -- 1264
		depth = 0, -- 1264
		label = "废木料 · 装卸面旁" -- 1264
	}}, -- 1264
	solids = { -- 1266
		{ -- 1267
			x = 100, -- 1267
			w = 24, -- 1267
			h = 130, -- 1267
			y = 0, -- 1267
			label = "檐柱 100", -- 1267
			lanes = {"middle"}, -- 1267
			art = "cover_wood" -- 1267
		}, -- 1267
		{ -- 1268
			x = 240, -- 1268
			w = 24, -- 1268
			h = 130, -- 1268
			y = 0, -- 1268
			label = "檐柱 240", -- 1268
			lanes = {"middle"}, -- 1268
			art = "cover_wood" -- 1268
		}, -- 1268
		{ -- 1269
			x = 460, -- 1270
			w = 100, -- 1270
			h = 48, -- 1270
			y = 0, -- 1270
			label = "薄木摊挡 460–560 · 高 48", -- 1270
			lanes = {"middle", "upper"}, -- 1270
			art = "thin_wood", -- 1271
			id = "s2_wood", -- 1271
			breakable = {kind = "thin_wood", hp = 2, wedgeHp = 1} -- 1271
		}, -- 1271
		{ -- 1273
			x = 560, -- 1273
			w = 36, -- 1273
			h = 130, -- 1273
			y = 0, -- 1273
			label = "永久石柱 560–596", -- 1273
			lanes = {"upper"}, -- 1273
			art = "cover_stone" -- 1273
		}, -- 1273
		{ -- 1274
			x = 700, -- 1274
			w = 120, -- 1274
			h = 32, -- 1274
			y = 0, -- 1274
			label = "转角装卸面 700–820 · 高 32", -- 1274
			lanes = {"middle"}, -- 1274
			art = "cover_stone" -- 1274
		}, -- 1274
		{ -- 1275
			x = 340, -- 1275
			w = 120, -- 1275
			h = 44, -- 1275
			y = 0, -- 1275
			label = "布行柜台 340–460 · 高 44", -- 1275
			lanes = {"upper"}, -- 1275
			art = "cover_wood" -- 1275
		}, -- 1275
		{ -- 1276
			x = 600, -- 1277
			w = 80, -- 1277
			h = 72, -- 1277
			y = 0, -- 1277
			label = "窗板背后 600–680", -- 1277
			lanes = {"upper"}, -- 1277
			art = "board", -- 1278
			id = "s2_board", -- 1278
			interact = {kind = "open_board", reach = 46} -- 1278
		}, -- 1278
		{ -- 1280
			x = 600, -- 1281
			w = 80, -- 1281
			h = 40, -- 1281
			y = 0, -- 1281
			label = "放下的窗板 600–680", -- 1281
			lanes = {"lower"}, -- 1281
			art = "board", -- 1282
			id = "s2_board_cover", -- 1282
			soft = true, -- 1282
			hidden = true -- 1282
		}, -- 1282
		{ -- 1284
			x = 1560, -- 1284
			w = 30, -- 1284
			h = 150, -- 1284
			y = 0, -- 1284
			label = "牌楼左柱", -- 1284
			lanes = {"lower", "upper"}, -- 1284
			art = "gate_post" -- 1284
		}, -- 1284
		{ -- 1285
			x = 1700, -- 1285
			w = 30, -- 1285
			h = 150, -- 1285
			y = 0, -- 1285
			label = "牌楼右柱", -- 1285
			lanes = {"lower", "upper"}, -- 1285
			art = "gate_post" -- 1285
		} -- 1285
	}, -- 1285
	zones = {{ -- 1287
		x0 = 640, -- 1287
		x1 = 1300, -- 1287
		y = 0, -- 1287
		h = 150, -- 1287
		tint = 1, -- 1287
		label = "转角装卸面交火 700–1200" -- 1287
	}}, -- 1287
	arch = { -- 1288
		x0 = 0, -- 1288
		x1 = 0, -- 1288
		y = 0, -- 1288
		h = 0, -- 1288
		label = "" -- 1288
	}, -- 1288
	stairs = {}, -- 1289
	cart = NO_CART, -- 1290
	spawns = {{ -- 1291
		x = 940, -- 1292
		y = 0, -- 1292
		h = 84, -- 1292
		depth = 0, -- 1292
		label = "持盾手 940", -- 1292
		kind = "shield", -- 1292
		shieldHp = 2, -- 1292
		drop = "shield" -- 1292
	}, { -- 1292
		x = 1060, -- 1293
		y = 0, -- 1293
		h = 84, -- 1293
		depth = 32, -- 1293
		label = "远侧火器手 1060", -- 1293
		kind = "gunner", -- 1293
		drop = "ammo" -- 1293
	}, { -- 1293
		x = 1140, -- 1294
		y = 0, -- 1294
		h = 84, -- 1294
		depth = 0, -- 1294
		label = "破障手 1140", -- 1294
		kind = "breaker", -- 1294
		drop = "wedge" -- 1294
	}}, -- 1294
	marks = {{x = 640, y = 0, kind = 1, label = "窗板后等待位 640"}, {x = 900, y = 0, kind = 0, label = "后仓汇合口 900"}, {x = 1740, y = 0, kind = 0, label = "牌楼出口 1740"}}, -- 1296
	dims = {{x0 = 100, x1 = 124, text = "檐柱 24"}, {x0 = 460, x1 = 560, text = "摊挡 100"}, {x0 = 700, x1 = 820, text = "装卸面 120"}}, -- 1301
	companion = {waitX = 640, waitDepth = 32, joinX = 900, followAfter = "open_board"}, -- 1306
	campaign = { -- 1307
		chapter = "S", -- 1307
		act = 2, -- 1307
		budget = 390, -- 1307
		goal = "reach_exit", -- 1307
		next = "s3-archway", -- 1307
		exitX = 1740, -- 1307
		checkpoint = 2 -- 1307
	} -- 1307
} -- 1307
--- S3 牌楼后巷：外檐线从低处进、布行线从高处进，两条入口在墙脚汇合。
-- 装卸坡可先上去看同一堆粮袋的敌位，再退半层接小满；也可以沿墙脚直接绕。
____exports.S3_ARCHWAY = { -- 1314
	key = "s3-archway", -- 1315
	name = "S3 · 牌楼后巷", -- 1316
	caption = "两高度入口看同一粮袋。登装卸坡看敌位再退半层接人，或沿墙脚绕走；候检门前两人停。", -- 1317
	originX = 3400, -- 1318
	minX = 0, -- 1319
	maxX = 1400, -- 1320
	height = 230, -- 1321
	depth = LANE_ROAD, -- 1322
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1323
	solids = { -- 1324
		{ -- 1325
			x = 0, -- 1325
			w = 180, -- 1325
			h = 32, -- 1325
			y = 0, -- 1325
			label = "高处进口台 0–180 · 高 32", -- 1325
			lanes = {"upper"}, -- 1325
			art = "cover_stone" -- 1325
		}, -- 1325
		{ -- 1326
			x = 380, -- 1326
			w = 140, -- 1326
			h = 64, -- 1326
			y = 0, -- 1326
			label = "装卸石台 380–520 · 高 64", -- 1326
			lanes = {"upper"}, -- 1326
			art = "cover_stone" -- 1326
		}, -- 1326
		{ -- 1327
			x = 560, -- 1327
			w = 160, -- 1327
			h = 48, -- 1327
			y = 0, -- 1327
			label = "粮袋堆 560–720 · 高 48", -- 1327
			lanes = {"lower", "middle"}, -- 1327
			art = "grain_sack" -- 1327
		}, -- 1327
		{ -- 1328
			x = 1260, -- 1328
			w = 30, -- 1328
			h = 140, -- 1328
			y = 0, -- 1328
			label = "候检门左柱", -- 1328
			lanes = {"lower", "upper"}, -- 1328
			art = "gate_post" -- 1328
		}, -- 1328
		{ -- 1329
			x = 1330, -- 1329
			w = 30, -- 1329
			h = 140, -- 1329
			y = 0, -- 1329
			label = "候检门右柱", -- 1329
			lanes = {"lower", "upper"}, -- 1329
			art = "gate_post" -- 1329
		} -- 1329
	}, -- 1329
	zones = {{ -- 1331
		x0 = 780, -- 1331
		x1 = 1060, -- 1331
		y = 0, -- 1331
		h = 150, -- 1331
		tint = 1, -- 1331
		label = "后巷交火 780–1060" -- 1331
	}}, -- 1331
	arch = { -- 1332
		x0 = 0, -- 1332
		x1 = 0, -- 1332
		y = 0, -- 1332
		h = 0, -- 1332
		label = "" -- 1332
	}, -- 1332
	stairs = {{ -- 1333
		x0 = 140, -- 1334
		x1 = 200, -- 1334
		y0 = 0, -- 1334
		y1 = 32, -- 1334
		steps = 3, -- 1334
		label = "进口台阶", -- 1334
		lanes = {"upper"} -- 1334
	}, { -- 1334
		x0 = 260, -- 1335
		x1 = 380, -- 1335
		y0 = 0, -- 1335
		y1 = 64, -- 1335
		steps = 4, -- 1335
		label = "装卸坡 260–380 · 高 64", -- 1335
		lanes = {"upper"} -- 1335
	}}, -- 1335
	cart = NO_CART, -- 1337
	spawns = {{ -- 1338
		x = 860, -- 1339
		y = 0, -- 1339
		h = 84, -- 1339
		depth = 32, -- 1339
		label = "高处火器手 860", -- 1339
		kind = "gunner", -- 1339
		drop = "ammo" -- 1339
	}, { -- 1339
		x = 980, -- 1340
		y = 0, -- 1340
		h = 84, -- 1340
		depth = 0, -- 1340
		label = "墙脚火器手 980", -- 1340
		kind = "gunner", -- 1340
		drop = "ammo" -- 1340
	}}, -- 1340
	marks = {{x = 440, y = 0, kind = 0, label = "装卸坡观察位 440"}, {x = 620, y = 0, kind = 1, label = "粮袋后安全点 620"}, {x = 1300, y = 0, kind = 0, label = "候检门前 1300"}}, -- 1342
	dims = {{x0 = 260, x1 = 380, text = "装卸坡 120"}, {x0 = 560, x1 = 720, text = "粮袋 160"}}, -- 1347
	companion = {waitX = 620, waitDepth = 0, joinX = 1240}, -- 1348
	campaign = { -- 1349
		chapter = "S", -- 1349
		act = 3, -- 1349
		budget = 180, -- 1349
		goal = "reach_exit", -- 1349
		next = "c1-yard", -- 1349
		exitX = 1320, -- 1349
		checkpoint = 3 -- 1349
	} -- 1349
} -- 1349
--- C1 候检院：侧门横闩在门背，粮棚可见但被队栏、查验台与棚柱交错挡住。
-- 绕缺口进栏，截断压近者或穿查验台后到棚口；正面看门，转到背面才抬得动闩。
____exports.C1_YARD = { -- 1356
	key = "c1-yard", -- 1357
	name = "C1 · 候检院", -- 1358
	caption = "队栏与查验台把粮棚切成几段。绕缺口进栏，压近者会截断通路；侧门横闩要转到门背才抬得动。", -- 1359
	originX = 4800, -- 1360
	minX = 0, -- 1361
	maxX = 1900, -- 1362
	height = 240, -- 1363
	depth = LANE_ROAD, -- 1364
	floors = {{y = 0, x0 = 0, x1 = 1900}}, -- 1365
	solids = { -- 1366
		{ -- 1367
			x = 280, -- 1367
			w = 340, -- 1367
			h = 28, -- 1367
			y = 0, -- 1367
			label = "候检队栏 280–620 · 高 28", -- 1367
			lanes = {"lower", "middle"}, -- 1367
			art = "fence" -- 1367
		}, -- 1367
		{ -- 1368
			x = 820, -- 1368
			w = 180, -- 1368
			h = 44, -- 1368
			y = 0, -- 1368
			label = "查验台 820–1000 · 高 44", -- 1368
			lanes = {"lower", "middle"}, -- 1368
			art = "cover_wood" -- 1368
		}, -- 1368
		{ -- 1369
			x = 1100, -- 1369
			w = 40, -- 1369
			h = 150, -- 1369
			y = 0, -- 1369
			label = "棚柱 1100–1140", -- 1369
			lanes = {"lower", "middle"}, -- 1369
			art = "cover_wood" -- 1369
		}, -- 1369
		{ -- 1370
			x = 1240, -- 1370
			w = 40, -- 1370
			h = 150, -- 1370
			y = 0, -- 1370
			label = "棚柱 1240–1280", -- 1370
			lanes = {"lower", "middle"}, -- 1370
			art = "cover_wood" -- 1370
		}, -- 1370
		{ -- 1371
			x = 1600, -- 1371
			w = 160, -- 1371
			h = 48, -- 1371
			y = 0, -- 1371
			label = "粮棚袋堆 1600–1760 · 高 48", -- 1371
			lanes = {"lower", "middle"}, -- 1371
			art = "grain_sack" -- 1371
		}, -- 1371
		{ -- 1372
			x = 1780, -- 1372
			w = 50, -- 1372
			h = 150, -- 1372
			y = 0, -- 1372
			label = "侧门 1780–1830", -- 1372
			depth = LANE_ROAD, -- 1372
			art = "wall", -- 1372
			id = "c1_door" -- 1372
		}, -- 1372
		{ -- 1373
			x = 1755, -- 1374
			w = 30, -- 1374
			h = 24, -- 1374
			y = 40, -- 1374
			label = "侧门横闩（门框上侧）", -- 1374
			lanes = {"upper"}, -- 1374
			art = "latch", -- 1375
			id = "c1_latch", -- 1375
			interact = {kind = "raise_latch", reach = 56} -- 1375
		} -- 1375
	}, -- 1375
	zones = {{ -- 1378
		x0 = 760, -- 1378
		x1 = 1080, -- 1378
		y = 0, -- 1378
		h = 150, -- 1378
		tint = 1, -- 1378
		label = "查验台截断 820–1000" -- 1378
	}}, -- 1378
	arch = { -- 1379
		x0 = 0, -- 1379
		x1 = 0, -- 1379
		y = 0, -- 1379
		h = 0, -- 1379
		label = "" -- 1379
	}, -- 1379
	stairs = {}, -- 1380
	cart = NO_CART, -- 1381
	spawns = {{ -- 1382
		x = 900, -- 1383
		y = 0, -- 1383
		h = 84, -- 1383
		depth = 0, -- 1383
		label = "截断压近者 900", -- 1383
		kind = "breaker", -- 1383
		drop = "wedge" -- 1383
	}, { -- 1383
		x = 1200, -- 1384
		y = 0, -- 1384
		h = 84, -- 1384
		depth = 32, -- 1384
		label = "棚柱后火器手 1200", -- 1384
		kind = "gunner", -- 1384
		drop = "ammo" -- 1384
	}}, -- 1384
	marks = {{x = 1000, y = 0, kind = 1, label = "查验台后等待位 1000"}, {x = 1700, y = 0, kind = 0, label = "侧门正面 1700"}, {x = 1860, y = 0, kind = 0, label = "门背出口 1860"}}, -- 1386
	dims = {{x0 = 820, x1 = 1000, text = "查验台 180"}, {x0 = 1780, x1 = 1830, text = "侧门 50"}}, -- 1391
	companion = {waitX = 1000, waitDepth = 0, joinX = 1700, followAfter = "raise_latch"}, -- 1392
	campaign = { -- 1393
		chapter = "C", -- 1393
		act = 1, -- 1393
		budget = 270, -- 1393
		goal = "raise_latch", -- 1393
		next = "c2-granary", -- 1393
		exitX = 1860, -- 1393
		checkpoint = 4 -- 1393
	} -- 1393
} -- 1393
--- C2 军粮棚：粮袋安全区居中，远柱木帘与近侧车轨分列。
-- 有残盾可以在暴露轨段架起来挡一发；空手路线先绕上远柱放帘，再回来握车柄。
____exports.C2_GRANARY = { -- 1400
	key = "c2-granary", -- 1401
	name = "C2 · 军粮棚", -- 1402
	caption = "空筐围挡、暴露轨段与远柱木帘。先绕上远柱放帘，或架残盾，再握车柄把车推入轮窝并抬连杆闩。", -- 1403
	originX = 6700, -- 1404
	minX = 0, -- 1405
	maxX = 1800, -- 1406
	height = 240, -- 1407
	depth = LANE_ROAD, -- 1408
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1409
	solids = { -- 1410
		{ -- 1411
			x = 900, -- 1412
			w = 76, -- 1412
			h = 44, -- 1412
			y = 0, -- 1412
			label = "空筐围挡 900–976 · 高 44", -- 1412
			lanes = {"lower", "middle"}, -- 1412
			art = "basket_wall", -- 1413
			id = "c2_basket", -- 1413
			breakable = {kind = "basket_wall", hp = 2, wedgeable = false} -- 1413
		}, -- 1413
		{ -- 1415
			x = 600, -- 1415
			w = 300, -- 1415
			h = 48, -- 1415
			y = 0, -- 1415
			label = "粮袋安全区 600–900 · 高 48", -- 1415
			lanes = {"lower", "middle"}, -- 1415
			art = "grain_sack" -- 1415
		}, -- 1415
		{ -- 1416
			x = 980, -- 1416
			w = 40, -- 1416
			h = 24, -- 1416
			y = 0, -- 1416
			label = "棚口下轨台 980–1020 · 高 24", -- 1416
			lanes = {"lower", "middle"}, -- 1416
			art = "cover_stone" -- 1416
		}, -- 1416
		{ -- 1417
			x = 1200, -- 1418
			w = 40, -- 1418
			h = 150, -- 1418
			y = 0, -- 1418
			label = "远柱 1200–1240 · 高 150", -- 1418
			lanes = {"upper"}, -- 1418
			art = "cover_wood", -- 1419
			id = "c2_post", -- 1419
			interact = {kind = "lower_curtain", reach = 46} -- 1419
		}, -- 1419
		{ -- 1421
			x = 1240, -- 1422
			w = 120, -- 1422
			h = 120, -- 1422
			y = 24, -- 1422
			label = "木帘落点 1240–1360", -- 1422
			lanes = {"lower", "middle"}, -- 1422
			art = "curtain", -- 1423
			soft = true, -- 1423
			id = "c2_curtain", -- 1423
			hidden = true -- 1423
		}, -- 1423
		{ -- 1425
			x = 1560, -- 1426
			w = 30, -- 1426
			h = 24, -- 1426
			y = 40, -- 1426
			label = "连杆抬闩 1560–1590", -- 1426
			lanes = {"middle"}, -- 1426
			art = "latch", -- 1427
			id = "c2_latch", -- 1427
			interact = {kind = "raise_latch", reach = 50} -- 1427
		}, -- 1427
		{ -- 1429
			x = 1720, -- 1429
			w = 30, -- 1429
			h = 150, -- 1429
			y = 0, -- 1429
			label = "棚尾门柱", -- 1429
			lanes = {"lower", "upper"}, -- 1429
			art = "gate_post" -- 1429
		} -- 1429
	}, -- 1429
	zones = {{ -- 1431
		x0 = 1000, -- 1431
		x1 = 1200, -- 1431
		y = 0, -- 1431
		h = 150, -- 1431
		tint = 1, -- 1431
		label = "暴露轨段 1000–1200" -- 1431
	}}, -- 1431
	arch = { -- 1432
		x0 = 0, -- 1432
		x1 = 0, -- 1432
		y = 0, -- 1432
		h = 0, -- 1432
		label = "" -- 1432
	}, -- 1432
	stairs = {}, -- 1433
	cart = { -- 1434
		startX = 1150, -- 1435
		endX = 1500, -- 1435
		baseY = 0, -- 1435
		depth = 0, -- 1435
		bodyW = 48, -- 1435
		bodyH = 26, -- 1435
		wheelR = 12, -- 1435
		handleOffset = -50, -- 1435
		clothSide = -1 -- 1435
	}, -- 1435
	spawns = {{ -- 1437
		x = 1580, -- 1438
		y = 0, -- 1438
		h = 84, -- 1438
		depth = 0, -- 1438
		label = "棚尾火器手 1580", -- 1438
		kind = "gunner", -- 1438
		drop = "ammo" -- 1438
	}, { -- 1438
		x = 1340, -- 1439
		y = 0, -- 1439
		h = 84, -- 1439
		depth = 32, -- 1439
		label = "远侧持盾手 1340", -- 1439
		kind = "shield", -- 1439
		shieldHp = 2, -- 1439
		drop = "shield" -- 1439
	}}, -- 1439
	marks = {{x = 760, y = 0, kind = 1, label = "袋堆后等待位 760"}, {x = 1100, y = 0, kind = 0, label = "车柄 1100"}, {x = 1500, y = 0, kind = 0, label = "轮窝 1500"}, {x = 1700, y = 0, kind = 0, label = "棚尾出口 1700"}}, -- 1441
	dims = {{x0 = 1150, x1 = 1500, text = "推车 350"}, {x0 = 1240, x1 = 1360, text = "木帘 120"}}, -- 1447
	companion = {waitX = 760, waitDepth = LANE_DEPTH.upper, joinX = 1700, groundBypass = {x0 = 600, x1 = 1020}}, -- 1448
	campaign = { -- 1449
		chapter = "C", -- 1449
		act = 2, -- 1449
		budget = 360, -- 1449
		goal = "dock_cart", -- 1449
		exitX = 1700, -- 1449
		checkpoint = 5 -- 1449
	} -- 1449
} -- 1449
____exports.CAMPAIGN_ROOMS = { -- 1452
	____exports.S1_CROSSROAD, -- 1452
	____exports.S2_DRYGOODS, -- 1452
	____exports.S3_ARCHWAY, -- 1452
	____exports.C1_YARD, -- 1452
	____exports.C2_GRANARY -- 1452
} -- 1452
--- 第一幕无缝古城（city_night，0..7200）：
-- 将原 7 个零碎黑屏房（周家后屋 → 后院 → 城西集市与布行 → 石牌楼 → 候检院 → 军粮棚 → 北城门）
-- 合并为一张 1:1 真实建筑比例的连续夜城地图，零黑屏切房，进出屋舍平滑掀盖推拉镜头。
____exports.CITY_NIGHT_ROOM = { -- 1465
	key = "city_night", -- 1466
	originX = 0, -- 1467
	name = "第一幕 · 宁村夜城", -- 1468
	caption = "周家后屋 → 城西集市布行 → 石牌楼与候检院 → 军粮棚推车 → 北城门死守突围（无缝一镜到底）", -- 1469
	minX = 0, -- 1470
	maxX = 7060, -- 1471
	height = 240, -- 1472
	depth = LANE_ROAD, -- 1473
	floors = {{y = 0, x0 = 0, x1 = 7060}}, -- 1474
	solids = { -- 1475
		{ -- 1477
			x = 152, -- 1477
			w = 98, -- 1477
			h = 32, -- 1477
			y = 0, -- 1477
			label = "倒柜 152–250 · 高 32", -- 1477
			lanes = {"lower", "middle"}, -- 1477
			art = "cover_wood" -- 1477
		}, -- 1477
		{ -- 1478
			x = 56, -- 1478
			w = 44, -- 1478
			h = 18, -- 1478
			y = 0, -- 1478
			depth = {min = -78, max = -42}, -- 1478
			label = "侧灶 56–100 · 高 18", -- 1478
			decorative = true, -- 1478
			art = "stove_hearth" -- 1478
		}, -- 1478
		{ -- 1480
			x = 60, -- 1480
			w = 40, -- 1480
			h = 16, -- 1480
			y = 0, -- 1480
			depth = {min = 40, max = 72}, -- 1480
			label = "后院旧井 60–100 · 高 16", -- 1480
			decorative = true, -- 1480
			art = "well" -- 1480
		}, -- 1480
		{ -- 1483
			x = 1180, -- 1483
			w = 72, -- 1483
			h = 42, -- 1483
			y = 0, -- 1483
			label = "集市竹筐摊 1180–1252", -- 1483
			lanes = {"lower", "middle"}, -- 1483
			art = "basket_wall", -- 1483
			id = "cn_basket_1", -- 1483
			breakable = {kind = "basket_wall", hp = 2, wedgeable = false} -- 1483
		}, -- 1483
		{ -- 1484
			x = 1360, -- 1484
			w = 92, -- 1484
			h = 44, -- 1484
			y = 0, -- 1484
			label = "货摊木柜 1360–1452", -- 1484
			lanes = {"middle", "upper"}, -- 1484
			art = "cover_wood" -- 1484
		}, -- 1484
		{ -- 1485
			x = 1690, -- 1485
			w = 100, -- 1485
			h = 44, -- 1485
			y = 0, -- 1485
			label = "布行长柜台 1690–1790", -- 1485
			lanes = {"lower", "middle"}, -- 1485
			art = "cover_wood" -- 1485
		}, -- 1485
		{ -- 1486
			x = 1890, -- 1487
			w = 36, -- 1487
			h = 120, -- 1487
			y = 0, -- 1487
			label = "布行窗板索 1890–1926", -- 1487
			lanes = {"upper"}, -- 1487
			art = "cover_wood", -- 1488
			id = "s2_board", -- 1488
			interact = {kind = "open_board", reach = 52} -- 1488
		}, -- 1488
		{ -- 1490
			x = 1930, -- 1491
			w = 88, -- 1491
			h = 48, -- 1491
			y = 0, -- 1491
			label = "布行落窗板 1930–2018", -- 1491
			lanes = {"lower", "middle"}, -- 1491
			art = "board", -- 1492
			id = "s2_board_cover", -- 1492
			hidden = true -- 1492
		}, -- 1492
		{ -- 1494
			x = 2080, -- 1494
			w = 78, -- 1494
			h = 42, -- 1494
			y = 0, -- 1494
			label = "染坊石墩 2080–2158", -- 1494
			lanes = {"middle", "upper"}, -- 1494
			art = "cover_stone" -- 1494
		}, -- 1494
		{ -- 1495
			x = 2420, -- 1495
			w = 58, -- 1495
			h = 36, -- 1495
			y = 0, -- 1495
			label = "街尾石槽 2420–2478", -- 1495
			lanes = {"lower"}, -- 1495
			art = "cover_stone" -- 1495
		}, -- 1495
		{ -- 1498
			x = 2880, -- 1498
			w = 36, -- 1498
			h = 136, -- 1498
			y = 0, -- 1498
			label = "牌楼左石柱", -- 1498
			lanes = {"lower", "upper"}, -- 1498
			art = "gate_post" -- 1498
		}, -- 1498
		{ -- 1499
			x = 3160, -- 1499
			w = 68, -- 1499
			h = 40, -- 1499
			y = 0, -- 1499
			label = "候检木栅 3160–3228", -- 1499
			lanes = {"lower", "middle"}, -- 1499
			art = "fence" -- 1499
		}, -- 1499
		{ -- 1500
			x = 3420, -- 1500
			w = 96, -- 1500
			h = 44, -- 1500
			y = 0, -- 1500
			label = "候检查验台 3420–3516", -- 1500
			lanes = {"middle", "upper"}, -- 1500
			art = "cover_wood" -- 1500
		}, -- 1500
		{ -- 1501
			x = 3730, -- 1502
			w = 32, -- 1502
			h = 30, -- 1502
			y = 36, -- 1502
			label = "粮棚侧门横闩 3730–3762", -- 1502
			lanes = {"middle"}, -- 1502
			art = "latch", -- 1503
			id = "c1_latch", -- 1503
			interact = {kind = "raise_latch", reach = 56} -- 1503
		}, -- 1503
		{ -- 1505
			x = 3826, -- 1506
			w = 28, -- 1506
			h = 146, -- 1506
			y = 0, -- 1506
			label = "粮棚侧木门 3826–3854", -- 1506
			depth = LANE_ROAD, -- 1506
			art = "wall", -- 1507
			id = "c1_door" -- 1507
		}, -- 1507
		{ -- 1511
			x = 4080, -- 1511
			w = 112, -- 1511
			h = 48, -- 1511
			y = 0, -- 1511
			label = "粮袋掩体堆 4080–4192", -- 1511
			lanes = {"lower", "middle"}, -- 1511
			art = "grain_sack" -- 1511
		}, -- 1511
		{ -- 1512
			x = 4380, -- 1512
			w = 92, -- 1512
			h = 46, -- 1512
			y = 0, -- 1512
			label = "高垛米袋 4380–4472", -- 1512
			lanes = {"upper"}, -- 1512
			art = "grain_sack" -- 1512
		}, -- 1512
		{ -- 1513
			x = 4720, -- 1514
			w = 36, -- 1514
			h = 148, -- 1514
			y = 0, -- 1514
			label = "粮棚远柱 4720–4756", -- 1514
			lanes = {"upper"}, -- 1514
			art = "cover_wood", -- 1515
			id = "c2_post", -- 1515
			interact = {kind = "lower_curtain", reach = 52} -- 1515
		}, -- 1515
		{ -- 1517
			x = 4756, -- 1518
			w = 110, -- 1518
			h = 120, -- 1518
			y = 24, -- 1518
			label = "木帘落点 4756–4866", -- 1518
			lanes = {"lower", "middle"}, -- 1518
			art = "curtain", -- 1519
			soft = true, -- 1519
			id = "c2_curtain", -- 1519
			hidden = true -- 1519
		}, -- 1519
		{ -- 1521
			x = 5040, -- 1522
			w = 32, -- 1522
			h = 28, -- 1522
			y = 38, -- 1522
			label = "粮棚连杆抬闩 5040–5072", -- 1522
			lanes = {"middle"}, -- 1522
			art = "latch", -- 1523
			id = "c2_latch", -- 1523
			interact = {kind = "raise_latch", reach = 56} -- 1523
		}, -- 1523
		{ -- 1525
			x = 5264, -- 1526
			w = 28, -- 1526
			h = 152, -- 1526
			y = 0, -- 1526
			label = "粮棚后栅门 5264–5292", -- 1526
			depth = LANE_ROAD, -- 1526
			art = "wall", -- 1527
			id = "c2_gate_door" -- 1527
		}, -- 1527
		{ -- 1531
			x = 5720, -- 1531
			w = 60, -- 1531
			h = 60, -- 1531
			y = 0, -- 1531
			label = "城门绞盘 5720–5780 · 高 60", -- 1531
			lanes = {"middle"}, -- 1531
			art = "winch" -- 1531
		}, -- 1531
		{ -- 1532
			x = 6200, -- 1532
			w = 80, -- 1532
			h = 44, -- 1532
			y = 0, -- 1532
			label = "城门街垒 6200–6280 · 高 44", -- 1532
			lanes = {"middle", "upper"}, -- 1532
			art = "cover_stone" -- 1532
		}, -- 1532
		{ -- 1533
			x = 6520, -- 1533
			w = 24, -- 1533
			h = 160, -- 1533
			y = 0, -- 1533
			label = "北城门左门柱", -- 1533
			lanes = {"lower", "upper"}, -- 1533
			art = "gate_post" -- 1533
		}, -- 1533
		{ -- 1534
			x = 6696, -- 1534
			w = 24, -- 1534
			h = 160, -- 1534
			y = 0, -- 1534
			label = "北城门右门柱", -- 1534
			lanes = {"lower", "upper"}, -- 1534
			art = "gate_post" -- 1534
		}, -- 1534
		{ -- 1535
			x = 6720, -- 1535
			w = 160, -- 1535
			h = 180, -- 1535
			y = 0, -- 1535
			label = "北城门外墙 6720", -- 1535
			depth = LANE_ROAD, -- 1535
			art = "wall" -- 1535
		}, -- 1535
		{ -- 1536
			x = 6520, -- 1536
			w = 200, -- 1536
			h = 56, -- 1536
			y = 160, -- 1536
			label = "北城门门楣 6520–6720", -- 1536
			depth = LANE_ROAD, -- 1536
			art = "wall" -- 1536
		} -- 1536
	}, -- 1536
	zones = {{ -- 1538
		x0 = 44, -- 1539
		x1 = 116, -- 1539
		y = 0, -- 1539
		h = 6, -- 1539
		tint = 2, -- 1539
		label = "后院旧井 44–116" -- 1539
	}, { -- 1539
		x0 = 6540, -- 1540
		x1 = 6680, -- 1540
		y = 0, -- 1540
		h = 8, -- 1540
		tint = 4, -- 1540
		label = "北城门洞 6540–6680" -- 1540
	}}, -- 1540
	arch = { -- 1542
		x0 = 0, -- 1542
		x1 = 0, -- 1542
		y = 0, -- 1542
		h = 0, -- 1542
		label = "" -- 1542
	}, -- 1542
	stairs = {}, -- 1543
	cart = { -- 1544
		startX = 4600, -- 1545
		endX = 4940, -- 1545
		baseY = 0, -- 1545
		depth = 0, -- 1545
		bodyW = 48, -- 1545
		bodyH = 26, -- 1545
		wheelR = 12, -- 1545
		handleOffset = -50, -- 1545
		clothSide = -1 -- 1545
	}, -- 1545
	spawns = { -- 1548
		{ -- 1550
			x = 1520, -- 1550
			y = 0, -- 1550
			h = 84, -- 1550
			depth = 0, -- 1550
			label = "集市火器手 1520", -- 1550
			kind = "gunner", -- 1550
			drop = "ammo" -- 1550
		}, -- 1550
		{ -- 1551
			x = 1850, -- 1551
			y = 0, -- 1551
			h = 84, -- 1551
			depth = 48, -- 1551
			label = "布行火器手 1850", -- 1551
			kind = "gunner", -- 1551
			drop = "ammo" -- 1551
		}, -- 1551
		{ -- 1552
			x = 2220, -- 1552
			y = 0, -- 1552
			h = 84, -- 1552
			depth = -42, -- 1552
			label = "染坊持盾手 2220", -- 1552
			kind = "shield", -- 1552
			shieldHp = 2, -- 1552
			drop = "shield" -- 1552
		}, -- 1552
		{ -- 1554
			x = 3290, -- 1554
			y = 0, -- 1554
			h = 84, -- 1554
			depth = 44, -- 1554
			label = "候检巡卒 3290", -- 1554
			kind = "gunner", -- 1554
			drop = "ammo" -- 1554
		}, -- 1554
		{ -- 1555
			x = 3610, -- 1555
			y = 0, -- 1555
			h = 84, -- 1555
			depth = -40, -- 1555
			label = "院口火器手 3610", -- 1555
			kind = "gunner", -- 1555
			drop = "wedge" -- 1555
		}, -- 1555
		{ -- 1557
			x = 4320, -- 1557
			y = 0, -- 1557
			h = 84, -- 1557
			depth = -42, -- 1557
			label = "粮棚火器手 4320", -- 1557
			kind = "gunner", -- 1557
			drop = "ammo" -- 1557
		}, -- 1557
		{ -- 1558
			x = 4920, -- 1558
			y = 0, -- 1558
			h = 84, -- 1558
			depth = 48, -- 1558
			label = "棚尾持盾手 4920", -- 1558
			kind = "shield", -- 1558
			shieldHp = 2, -- 1558
			drop = "shield" -- 1558
		}, -- 1558
		{ -- 1559
			x = 5140, -- 1559
			y = 0, -- 1559
			h = 84, -- 1559
			depth = 0, -- 1559
			label = "棚尾火器手 5140", -- 1559
			kind = "gunner", -- 1559
			drop = "ammo" -- 1559
		} -- 1559
	}, -- 1559
	pickups = { -- 1561
		{ -- 1562
			id = "cn_ammo_1", -- 1562
			kind = "ammo", -- 1562
			x = 1620, -- 1562
			y = 0, -- 1562
			depth = -50, -- 1562
			label = "弹丸袋" -- 1562
		}, -- 1562
		{ -- 1563
			id = "cn_wood_1", -- 1563
			kind = "wood", -- 1563
			x = 2340, -- 1563
			y = 0, -- 1563
			depth = 48, -- 1563
			label = "松木料" -- 1563
		}, -- 1563
		{ -- 1564
			id = "cn_ammo_2", -- 1564
			kind = "ammo", -- 1564
			x = 3460, -- 1564
			y = 0, -- 1564
			depth = -56, -- 1564
			label = "弹丸袋" -- 1564
		}, -- 1564
		{ -- 1565
			id = "cn_bell_1", -- 1565
			kind = "bell", -- 1565
			x = 4520, -- 1565
			y = 0, -- 1565
			depth = -52, -- 1565
			label = "铜铃筹" -- 1565
		}, -- 1565
		{ -- 1566
			id = "cn_ammo_3", -- 1566
			kind = "ammo", -- 1566
			x = 5480, -- 1566
			y = 0, -- 1566
			depth = 0, -- 1566
			label = "弹丸袋" -- 1566
		} -- 1566
	}, -- 1566
	kegs = { -- 1568
		{ -- 1569
			id = "cn_keg_market", -- 1569
			x = 1580, -- 1569
			y = 0, -- 1569
			depth = -32, -- 1569
			radius = 165, -- 1569
			label = "集市火药陶瓮" -- 1569
		}, -- 1569
		{ -- 1570
			id = "cn_keg_dyehouse", -- 1570
			x = 2180, -- 1570
			y = 0, -- 1570
			depth = 36, -- 1570
			radius = 165, -- 1570
			label = "染坊火药陶瓮" -- 1570
		}, -- 1570
		{ -- 1571
			id = "cn_keg_granary_1", -- 1571
			x = 4340, -- 1571
			y = 0, -- 1571
			depth = 18, -- 1571
			radius = 165, -- 1571
			label = "粮棚火药陶瓮" -- 1571
		}, -- 1571
		{ -- 1572
			id = "cn_keg_granary_2", -- 1572
			x = 4880, -- 1572
			y = 0, -- 1572
			depth = 44, -- 1572
			radius = 165, -- 1572
			label = "棚尾火药陶瓮" -- 1572
		}, -- 1572
		{ -- 1573
			id = "cn_keg_gate_1", -- 1573
			x = 6340, -- 1573
			y = 0, -- 1573
			depth = -48, -- 1573
			radius = 165, -- 1573
			label = "城门近侧火药瓮" -- 1573
		}, -- 1573
		{ -- 1574
			id = "cn_keg_gate_2", -- 1574
			x = 6430, -- 1574
			y = 0, -- 1574
			depth = 46, -- 1574
			radius = 165, -- 1574
			label = "城门远侧火药瓮" -- 1574
		} -- 1574
	}, -- 1574
	marks = { -- 1576
		{x = 80, y = 0, kind = 7, label = "旧井 80"}, -- 1577
		{x = 300, y = 0, kind = 1, label = "倒柜后小满 300"}, -- 1578
		{x = 640, y = 0, kind = 0, label = "周家屋门 640"}, -- 1579
		{x = 930, y = 0, kind = 0, label = "院门入集市 930"}, -- 1580
		{x = 2880, y = 0, kind = 0, label = "石牌楼 2880"}, -- 1581
		{x = 3826, y = 0, kind = 0, label = "军粮棚口 3826"}, -- 1582
		{x = 4940, y = 0, kind = 0, label = "车轮窝 4940"}, -- 1583
		{x = 5798, y = 0, kind = 1, label = "北城门绞盘 5798"}, -- 1584
		{x = 6540, y = 0, kind = 3, label = "北城门边 6540"}, -- 1585
		{x = 6640, y = 0, kind = 1, label = "门洞等待点 6640"}, -- 1586
		{x = 6670, y = 0, kind = 3, label = "出北城门 6670"} -- 1587
	}, -- 1587
	dims = {{x0 = 0, x1 = 640, text = "周家后屋"}, {x0 = 960, x1 = 2740, text = "城西集市布行"}, {x0 = 3880, x1 = 5340, text = "军粮棚"}, {x0 = 5720, x1 = 6720, text = "北城门广场"}}, -- 1589
	story = {prologue = {giveReach = 46}, gate = { -- 1595
		winchX = 5798, -- 1597
		waitX = 6640, -- 1597
		doorX = 6540, -- 1597
		exitX = 6670, -- 1597
		holdTicks = 2100 -- 1597
	}} -- 1597
} -- 1597
--- 第二幕男主线连续北山道（north_road，0..5600）：
-- 将原 6 个切碎段落（gatepath + escort1..5）收束为一条有起承转合的连续北上山路：
-- - A 段（0..1900）：牵手出城 → 高石阶背起小满 → 首次背负突围 + 拾取松木与铜铃；
-- - B 段（1900..3600）：山腰避风棚暖灯歇脚 → 放下小满交心（Anchor 4B）→ 工台改制火铳 + 1 次简明行军专长 → 试射再背起；
-- - C 段（3600..5600）：危崖破晓压境 → 最终 4 敌突围 → 直抵北塔门前触发团圆结局。
____exports.NORTH_ROAD_ROOM = { -- 1608
	key = "north_road", -- 1609
	originX = 0, -- 1610
	name = "第二幕 · 北塔山道", -- 1611
	caption = "城外残坊背起小满 → 山腰工棚歇脚改制火铳 → 危崖破晓直抵北塔（连续山道）", -- 1612
	minX = 0, -- 1613
	maxX = 5600, -- 1614
	height = 240, -- 1615
	depth = LANE_ROAD, -- 1616
	floors = {{y = 0, x0 = 0, x1 = 5600}}, -- 1617
	solids = { -- 1618
		{ -- 1620
			x = 340, -- 1620
			w = 84, -- 1620
			h = 38, -- 1620
			y = 0, -- 1620
			label = "城外矮石墙 340–424", -- 1620
			lanes = {"upper"}, -- 1620
			art = "cover_stone" -- 1620
		}, -- 1620
		{ -- 1621
			x = 1080, -- 1621
			w = 90, -- 1621
			h = 44, -- 1621
			y = 0, -- 1621
			label = "断墙掩体 1080–1170", -- 1621
			lanes = {"lower", "middle"}, -- 1621
			art = "cover_stone" -- 1621
		}, -- 1621
		{ -- 1622
			x = 1440, -- 1622
			w = 80, -- 1622
			h = 42, -- 1622
			y = 0, -- 1622
			label = "残木车厢 1440–1520", -- 1622
			lanes = {"middle", "upper"}, -- 1622
			art = "cover_wood" -- 1622
		}, -- 1622
		{ -- 1625
			x = 2560, -- 1625
			w = 120, -- 1625
			h = 44, -- 1625
			y = 0, -- 1625
			label = "避风棚工台 2560–2680 · 高 44", -- 1625
			lanes = {"middle", "upper"}, -- 1625
			art = "cover_wood", -- 1625
			id = "e3_bench" -- 1625
		}, -- 1625
		{ -- 1626
			x = 2740, -- 1626
			w = 48, -- 1626
			h = 52, -- 1626
			y = 0, -- 1626
			label = "试射薄掩体 2740–2788 · 高 52", -- 1626
			lanes = {"lower", "middle"}, -- 1626
			art = "cover_stone", -- 1626
			id = "e3_cover" -- 1626
		}, -- 1626
		{ -- 1627
			x = 3180, -- 1627
			w = 36, -- 1627
			h = 136, -- 1627
			y = 0, -- 1627
			label = "出棚木门柱", -- 1627
			lanes = {"lower", "upper"}, -- 1627
			art = "gate_post" -- 1627
		}, -- 1627
		{ -- 1630
			x = 3820, -- 1630
			w = 88, -- 1630
			h = 42, -- 1630
			y = 0, -- 1630
			label = "塌方石堆 3820–3908", -- 1630
			lanes = {"lower", "middle"}, -- 1630
			art = "cover_stone", -- 1630
			id = "nr_fall_1" -- 1630
		}, -- 1630
		{ -- 1631
			x = 4160, -- 1631
			w = 28, -- 1631
			h = 50, -- 1631
			y = 0, -- 1631
			label = "薄木护板 4160", -- 1631
			lanes = {"upper"}, -- 1631
			art = "cover_wood", -- 1631
			id = "nr_wood_1", -- 1631
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 1631
		}, -- 1631
		{ -- 1632
			x = 4480, -- 1632
			w = 94, -- 1632
			h = 44, -- 1632
			y = 0, -- 1632
			label = "危崖石墩 4480–4574", -- 1632
			lanes = {"middle", "upper"}, -- 1632
			art = "cover_stone" -- 1632
		}, -- 1632
		{ -- 1633
			x = 4920, -- 1633
			w = 86, -- 1633
			h = 42, -- 1633
			y = 0, -- 1633
			label = "塔道残碑 4920–5006", -- 1633
			lanes = {"lower", "middle"}, -- 1633
			art = "cover_stone" -- 1633
		}, -- 1633
		{ -- 1634
			x = 5540, -- 1634
			w = 60, -- 1634
			h = 200, -- 1634
			y = 0, -- 1634
			label = "北塔山门壁 5540–5600", -- 1634
			depth = LANE_ROAD, -- 1634
			art = "wall" -- 1634
		} -- 1634
	}, -- 1634
	zones = {{ -- 1636
		x0 = 2440, -- 1637
		x1 = 3060, -- 1637
		y = 0, -- 1637
		h = 130, -- 1637
		tint = 3, -- 1637
		label = "山腰暖灯避风棚 2440–3060" -- 1637
	}}, -- 1637
	arch = { -- 1639
		x0 = 0, -- 1639
		x1 = 0, -- 1639
		y = 0, -- 1639
		h = 0, -- 1639
		label = "" -- 1639
	}, -- 1639
	stairs = {{ -- 1640
		x0 = 680, -- 1641
		x1 = 780, -- 1641
		y0 = 0, -- 1641
		y1 = 36, -- 1641
		steps = 4, -- 1641
		label = "城外高石阶 680–780", -- 1641
		lanes = {"lower", "middle", "upper"} -- 1641
	}}, -- 1641
	cart = NO_CART, -- 1643
	spawns = { -- 1644
		{ -- 1646
			x = 1280, -- 1646
			y = 0, -- 1646
			h = 84, -- 1646
			depth = 48, -- 1646
			label = "山脚火器手 1280", -- 1646
			kind = "gunner", -- 1646
			drop = "ammo" -- 1646
		}, -- 1646
		{ -- 1647
			x = 1580, -- 1647
			y = 0, -- 1647
			h = 84, -- 1647
			depth = -44, -- 1647
			label = "残坊持盾手 1580", -- 1647
			kind = "shield", -- 1647
			shieldHp = 2, -- 1647
			drop = "shield" -- 1647
		}, -- 1647
		{ -- 1648
			x = 1780, -- 1648
			y = 0, -- 1648
			h = 84, -- 1648
			depth = 36, -- 1648
			label = "山坡破障手 1780", -- 1648
			kind = "breaker", -- 1648
			drop = "wedge" -- 1648
		}, -- 1648
		{ -- 1650
			x = 2860, -- 1650
			y = 0, -- 1650
			h = 84, -- 1650
			depth = 34, -- 1650
			label = "试射靶一 2860", -- 1650
			kind = "target" -- 1650
		}, -- 1650
		{ -- 1651
			x = 2980, -- 1651
			y = 0, -- 1651
			h = 84, -- 1651
			depth = -34, -- 1651
			label = "试射靶二 2980", -- 1651
			kind = "target" -- 1651
		}, -- 1651
		{ -- 1653
			x = 4040, -- 1653
			y = 0, -- 1653
			h = 84, -- 1653
			depth = 50, -- 1653
			label = "危崖火器手 4040", -- 1653
			kind = "gunner", -- 1653
			drop = "ammo" -- 1653
		}, -- 1653
		{ -- 1654
			x = 4380, -- 1654
			y = 0, -- 1654
			h = 84, -- 1654
			depth = -48, -- 1654
			label = "山道破障手 4380", -- 1654
			kind = "breaker", -- 1654
			drop = "wedge" -- 1654
		}, -- 1654
		{ -- 1655
			x = 4720, -- 1655
			y = 0, -- 1655
			h = 84, -- 1655
			depth = 38, -- 1655
			label = "塔前持盾手 4720", -- 1655
			kind = "shield", -- 1655
			shieldHp = 2, -- 1655
			drop = "shield" -- 1655
		}, -- 1655
		{ -- 1656
			x = 5120, -- 1656
			y = 0, -- 1656
			h = 84, -- 1656
			depth = -36, -- 1656
			label = "塔前火器手 5120", -- 1656
			kind = "gunner", -- 1656
			drop = "ammo" -- 1656
		} -- 1656
	}, -- 1656
	pickups = { -- 1658
		{ -- 1659
			id = "nr_wood_1", -- 1659
			kind = "wood", -- 1659
			x = 1360, -- 1659
			y = 0, -- 1659
			depth = -52, -- 1659
			label = "松木料" -- 1659
		}, -- 1659
		{ -- 1660
			id = "nr_bell_1", -- 1660
			kind = "bell", -- 1660
			x = 1680, -- 1660
			y = 0, -- 1660
			depth = 52, -- 1660
			label = "铜铃筹" -- 1660
		}, -- 1660
		{ -- 1661
			id = "nr_wood_2", -- 1661
			kind = "wood", -- 1661
			x = 2180, -- 1661
			y = 0, -- 1661
			depth = 0, -- 1661
			label = "松木料" -- 1661
		}, -- 1661
		{ -- 1662
			id = "nr_bell_2", -- 1662
			kind = "bell", -- 1662
			x = 2320, -- 1662
			y = 0, -- 1662
			depth = -48, -- 1662
			label = "铜铃筹" -- 1662
		}, -- 1662
		{ -- 1663
			id = "nr_ammo_1", -- 1663
			kind = "ammo", -- 1663
			x = 3560, -- 1663
			y = 0, -- 1663
			depth = 0, -- 1663
			label = "弹丸袋" -- 1663
		}, -- 1663
		{ -- 1664
			id = "nr_ammo_2", -- 1664
			kind = "ammo", -- 1664
			x = 4620, -- 1664
			y = 0, -- 1664
			depth = -56, -- 1664
			label = "弹丸袋" -- 1664
		} -- 1664
	}, -- 1664
	kegs = {{ -- 1666
		id = "nr_keg_a1", -- 1667
		x = 1340, -- 1667
		y = 0, -- 1667
		depth = 36, -- 1667
		radius = 165, -- 1667
		label = "残坊火药陶瓮" -- 1667
	}, { -- 1667
		id = "nr_keg_a2", -- 1668
		x = 1640, -- 1668
		y = 0, -- 1668
		depth = -38, -- 1668
		radius = 165, -- 1668
		label = "山坡火药陶瓮" -- 1668
	}, { -- 1668
		id = "nr_keg_c1", -- 1669
		x = 4100, -- 1669
		y = 0, -- 1669
		depth = -36, -- 1669
		radius = 165, -- 1669
		label = "危崖火药陶瓮" -- 1669
	}, { -- 1669
		id = "nr_keg_c2", -- 1670
		x = 4780, -- 1670
		y = 0, -- 1670
		depth = -32, -- 1670
		radius = 165, -- 1670
		label = "塔道火药陶瓮" -- 1670
	}}, -- 1670
	marks = { -- 1672
		{x = 760, y = 0, kind = 1, label = "高石阶背起小满 760"}, -- 1673
		{x = 2480, y = 0, kind = 0, label = "避风棚歇脚点 2480"}, -- 1674
		{x = 2620, y = 0, kind = 3, label = "改制工台 2620"}, -- 1675
		{x = 3180, y = 0, kind = 0, label = "重新背起出发 3180"}, -- 1676
		{x = 5440, y = 0, kind = 0, label = "抵北塔山门 5440"} -- 1677
	}, -- 1677
	dims = {{x0 = 0, x1 = 1900, text = "城外残坊"}, {x0 = 2440, x1 = 3060, text = "山腰避风棚"}, {x0 = 3600, x1 = 5600, text = "危崖赴塔"}}, -- 1679
	campaign = { -- 1684
		chapter = "O", -- 1684
		act = 1, -- 1684
		budget = 360, -- 1684
		goal = "reach_exit", -- 1684
		exitX = 5440, -- 1684
		next = "tower", -- 1684
		checkpoint = 1, -- 1684
		reloadPuzzle = true -- 1684
	}, -- 1684
	story = {gatepath = {carryX = 760, exitX = 5440, next = "tower"}} -- 1685
} -- 1685
--- 7 大精品 3D 正式房（独立新手演练关 tutorial 另存于 tutorial_stage.ts）。
____exports.ROOMS = { -- 1689
	____exports.CITY_NIGHT_ROOM, -- 1689
	____exports.NORTH_ROAD_ROOM, -- 1689
	____exports.OUTSIDE_ROOM, -- 1689
	____exports.VILLAGE_ROOM, -- 1689
	____exports.FOREST_ROOM, -- 1689
	____exports.TOWER_ROOM, -- 1689
	____exports.MUSEUM_ROOM -- 1689
} -- 1689
--- 旧版 15 间零碎房键到 7 大 3D 正式房的平滑自动迁移表。
____exports.LEGACY_ROOM_KEY_MAP = { -- 1700
	prologue = "city_night", -- 1701
	street = "city_night", -- 1702
	["s1-crossroad"] = "city_night", -- 1703
	["s2-drygoods"] = "city_night", -- 1704
	["s3-archway"] = "city_night", -- 1705
	["c1-yard"] = "city_night", -- 1706
	["c2-granary"] = "city_night", -- 1707
	checkpoint = "city_night", -- 1708
	gate = "city_night", -- 1709
	gatepath = "north_road", -- 1710
	escort1 = "north_road", -- 1711
	escort2 = "north_road", -- 1712
	escort3 = "north_road", -- 1713
	escort4 = "north_road", -- 1714
	escort5 = "north_road" -- 1715
} -- 1715
function ____exports.migrateRoomKey(key) -- 1718
	return ____exports.LEGACY_ROOM_KEY_MAP[key] or key -- 1719
end -- 1718
function ____exports.roomIndexByKey(key) -- 1722
	local resolved = ____exports.migrateRoomKey(key) -- 1723
	return __TS__ArrayFindIndex( -- 1724
		____exports.ROOMS, -- 1724
		function(____, room) return room.key == resolved end -- 1724
	) -- 1724
end -- 1722
local function placeSolids(room) -- 1727
	local blocks = {} -- 1728
	for ____, solid in ipairs(room.solids) do -- 1729
		local x = solid.x + room.originX -- 1730
		if room.depth ~= nil and solid.lanes ~= nil then -- 1730
			for ____, depth in ipairs(laneFootprints(solid.lanes)) do -- 1732
				blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x, depth = depth, lanes = nil}) -- 1733
			end -- 1733
		else -- 1733
			blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x}) -- 1736
		end -- 1736
	end -- 1736
	return blocks -- 1739
end -- 1727
local function placeStairs(room) -- 1742
	local out = {} -- 1743
	for ____, stair in ipairs(room.stairs) do -- 1744
		local x0 = stair.x0 + room.originX -- 1745
		local x1 = stair.x1 + room.originX -- 1746
		if room.depth ~= nil and stair.lanes ~= nil then -- 1746
			for ____, depth in ipairs(laneFootprints(stair.lanes)) do -- 1748
				out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1, depth = depth, lanes = nil}) -- 1749
			end -- 1749
		else -- 1749
			out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1}) -- 1752
		end -- 1752
	end -- 1752
	return out -- 1755
end -- 1742
--- 把段内坐标搬进世界坐标：只加 originX，段内锚点一律不改。
-- 返回新对象，`rooms.ts` 里的常量保持可读的段内读数。
function ____exports.withOrigin(room) -- 1762
	local ox = room.originX -- 1763
	if ox == 0 then -- 1763
		return room.depth == nil and room or __TS__ObjectAssign( -- 1765
			{}, -- 1765
			room, -- 1765
			{ -- 1765
				solids = placeSolids(room), -- 1765
				stairs = placeStairs(room) -- 1765
			} -- 1765
		) -- 1765
	end -- 1765
	local function shift(x) -- 1767
		return x + ox -- 1767
	end -- 1767
	local ____room_key_16 = room.key -- 1769
	local ____room_name_17 = room.name -- 1770
	local ____room_caption_18 = room.caption -- 1771
	local ____shift_result_19 = shift(room.minX) -- 1773
	local ____shift_result_20 = shift(room.maxX) -- 1774
	local ____room_height_21 = room.height -- 1775
	local ____room_depth_22 = room.depth -- 1776
	local ____TS__ArrayMap_result_23 = __TS__ArrayMap( -- 1777
		room.floors, -- 1777
		function(____, f) return { -- 1777
			y = f.y, -- 1777
			x0 = shift(f.x0), -- 1777
			x1 = shift(f.x1), -- 1777
			depth = f.depth -- 1777
		} end -- 1777
	) -- 1777
	local ____placeSolids_result_24 = placeSolids(room) -- 1778
	local ____TS__ArrayMap_result_25 = __TS__ArrayMap( -- 1779
		room.zones, -- 1779
		function(____, z) return { -- 1779
			x0 = shift(z.x0), -- 1779
			x1 = shift(z.x1), -- 1779
			y = z.y, -- 1779
			h = z.h, -- 1779
			tint = z.tint, -- 1779
			label = z.label -- 1779
		} end -- 1779
	) -- 1779
	local ____TS__ObjectAssign_result_26 = __TS__ObjectAssign( -- 1780
		{}, -- 1780
		room.arch, -- 1780
		{ -- 1780
			x0 = shift(room.arch.x0), -- 1780
			x1 = shift(room.arch.x1) -- 1780
		} -- 1780
	) -- 1780
	local ____placeStairs_result_27 = placeStairs(room) -- 1781
	local ____TS__ObjectAssign_result_28 = __TS__ObjectAssign( -- 1782
		{}, -- 1782
		room.cart, -- 1783
		{ -- 1782
			startX = shift(room.cart.startX), -- 1784
			endX = shift(room.cart.endX) -- 1785
		} -- 1785
	) -- 1785
	local ____TS__ArrayMap_result_29 = __TS__ArrayMap( -- 1787
		room.spawns, -- 1787
		function(____, s) return __TS__ObjectAssign( -- 1787
			{}, -- 1787
			s, -- 1787
			{x = shift(s.x)} -- 1787
		) end -- 1787
	) -- 1787
	local ____TS__ArrayMap_result_30 = __TS__ArrayMap( -- 1788
		room.marks, -- 1788
		function(____, m) return { -- 1788
			x = shift(m.x), -- 1788
			y = m.y, -- 1788
			kind = m.kind, -- 1788
			label = m.label -- 1788
		} end -- 1788
	) -- 1788
	local ____TS__ArrayMap_result_31 = __TS__ArrayMap( -- 1789
		room.dims, -- 1789
		function(____, d) return { -- 1789
			x0 = shift(d.x0), -- 1789
			x1 = shift(d.x1), -- 1789
			text = d.text -- 1789
		} end -- 1789
	) -- 1789
	local ____temp_2 -- 1790
	if room.scavenger == nil then -- 1790
		____temp_2 = nil -- 1790
	else -- 1790
		____temp_2 = { -- 1790
			x0 = shift(room.scavenger.x0), -- 1791
			x1 = shift(room.scavenger.x1), -- 1791
			y = room.scavenger.y, -- 1791
			h = room.scavenger.h, -- 1791
			patrolSpeed = room.scavenger.patrolSpeed, -- 1792
			approachSpeed = room.scavenger.approachSpeed, -- 1792
			hearTicks = room.scavenger.hearTicks, -- 1793
			stallTicks = room.scavenger.stallTicks, -- 1793
			range = room.scavenger.range -- 1793
		} -- 1793
	end -- 1793
	local ____temp_3 -- 1795
	if room.bottle == nil then -- 1795
		____temp_3 = nil -- 1795
	else -- 1795
		____temp_3 = { -- 1795
			x = shift(room.bottle.x), -- 1795
			y = room.bottle.y -- 1795
		} -- 1795
	end -- 1795
	local ____temp_4 -- 1796
	if room.brickX == nil then -- 1796
		____temp_4 = nil -- 1796
	else -- 1796
		____temp_4 = shift(room.brickX) -- 1796
	end -- 1796
	local ____temp_5 -- 1797
	if room.basinX == nil then -- 1797
		____temp_5 = nil -- 1797
	else -- 1797
		____temp_5 = shift(room.basinX) -- 1797
	end -- 1797
	local ____temp_6 -- 1798
	if room.softX == nil then -- 1798
		____temp_6 = nil -- 1798
	else -- 1798
		____temp_6 = shift(room.softX) -- 1798
	end -- 1798
	local ____temp_7 -- 1799
	if room.passLine == nil then -- 1799
		____temp_7 = nil -- 1799
	else -- 1799
		____temp_7 = shift(room.passLine) -- 1799
	end -- 1799
	local ____temp_8 -- 1800
	if room.campaign == nil then -- 1800
		____temp_8 = nil -- 1800
	else -- 1800
		____temp_8 = __TS__ObjectAssign( -- 1800
			{}, -- 1800
			room.campaign, -- 1800
			{exitX = shift(room.campaign.exitX)} -- 1800
		) -- 1800
	end -- 1800
	local ____temp_9 -- 1801
	if room.pickups == nil then -- 1801
		____temp_9 = nil -- 1801
	else -- 1801
		____temp_9 = __TS__ArrayMap( -- 1801
			room.pickups, -- 1801
			function(____, p) return __TS__ObjectAssign( -- 1801
				{}, -- 1801
				p, -- 1801
				{x = shift(p.x)} -- 1801
			) end -- 1801
		) -- 1801
	end -- 1801
	local ____temp_10 -- 1802
	if room.kegs == nil then -- 1802
		____temp_10 = nil -- 1802
	else -- 1802
		____temp_10 = __TS__ArrayMap( -- 1802
			room.kegs, -- 1802
			function(____, k) return __TS__ObjectAssign( -- 1802
				{}, -- 1802
				k, -- 1802
				{x = shift(k.x)} -- 1802
			) end -- 1802
		) -- 1802
	end -- 1802
	local ____temp_15 -- 1803
	if room.companion == nil then -- 1803
		____temp_15 = nil -- 1803
	else -- 1803
		local ____room_companion_14 = room.companion -- 1804
		local ____temp_11 -- 1805
		if room.companion.waitX == nil then -- 1805
			____temp_11 = nil -- 1805
		else -- 1805
			____temp_11 = shift(room.companion.waitX) -- 1805
		end -- 1805
		local ____temp_12 -- 1806
		if room.companion.joinX == nil then -- 1806
			____temp_12 = nil -- 1806
		else -- 1806
			____temp_12 = shift(room.companion.joinX) -- 1806
		end -- 1806
		local ____temp_13 -- 1807
		if room.companion.groundBypass == nil then -- 1807
			____temp_13 = nil -- 1807
		else -- 1807
			____temp_13 = { -- 1807
				x0 = shift(room.companion.groundBypass.x0), -- 1808
				x1 = shift(room.companion.groundBypass.x1) -- 1808
			} -- 1808
		end -- 1808
		____temp_15 = __TS__ObjectAssign({}, ____room_companion_14, {waitX = ____temp_11, joinX = ____temp_12, groundBypass = ____temp_13}) -- 1803
	end -- 1803
	return { -- 1768
		key = ____room_key_16, -- 1769
		name = ____room_name_17, -- 1770
		caption = ____room_caption_18, -- 1771
		originX = 0, -- 1772
		minX = ____shift_result_19, -- 1773
		maxX = ____shift_result_20, -- 1774
		height = ____room_height_21, -- 1775
		depth = ____room_depth_22, -- 1776
		floors = ____TS__ArrayMap_result_23, -- 1777
		solids = ____placeSolids_result_24, -- 1778
		zones = ____TS__ArrayMap_result_25, -- 1779
		arch = ____TS__ObjectAssign_result_26, -- 1780
		stairs = ____placeStairs_result_27, -- 1781
		cart = ____TS__ObjectAssign_result_28, -- 1782
		spawns = ____TS__ArrayMap_result_29, -- 1787
		marks = ____TS__ArrayMap_result_30, -- 1788
		dims = ____TS__ArrayMap_result_31, -- 1789
		scavenger = ____temp_2, -- 1790
		bottle = ____temp_3, -- 1795
		brickX = ____temp_4, -- 1796
		basinX = ____temp_5, -- 1797
		softX = ____temp_6, -- 1798
		passLine = ____temp_7, -- 1799
		campaign = ____temp_8, -- 1800
		pickups = ____temp_9, -- 1801
		kegs = ____temp_10, -- 1802
		companion = ____temp_15, -- 1803
		story = shiftStory(room.story, ox) -- 1811
	} -- 1811
end -- 1762
return ____exports -- 1762