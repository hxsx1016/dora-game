-- [ts]: rooms.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew -- 1
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush -- 1
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local __TS__ArrayFindIndex = ____lualib.__TS__ArrayFindIndex -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local ____exports = {} -- 1
local ____depth = require("Script.watch.depth") -- 8
local LANE_DEPTH = ____depth.LANE_DEPTH -- 8
local LANE_ROAD = ____depth.LANE_ROAD -- 8
local laneFootprints = ____depth.laneFootprints -- 8
--- 检查站：周戍把车从 640 推到 768 落入 dock，再和小满一起走到出口。
____exports.CHECKPOINT_ROOM = { -- 307
	key = "checkpoint", -- 308
	name = "检查站 · 候检区 640 + 原段 1000", -- 309
	caption = "先翻过队栏进候检区，再带小满走到柜台与安全点；末段按住 E + D 推车 128 单位入窝", -- 310
	originX = 640, -- 312
	minX = -640, -- 313
	maxX = 1000, -- 314
	height = 210, -- 315
	depth = LANE_ROAD, -- 316
	floors = {{y = 0, x0 = -640, x1 = 1000}}, -- 317
	solids = {{ -- 318
		x = -430, -- 320
		w = 180, -- 320
		h = 28, -- 320
		y = 0, -- 320
		label = "队栏 -430–-250 · 高 28", -- 320
		lanes = {"lower", "middle"}, -- 320
		art = "fence" -- 320
	}, { -- 320
		x = 240, -- 322
		w = 100, -- 322
		h = 44, -- 322
		y = 0, -- 322
		label = "柜台 240–340 · 高 44", -- 322
		lanes = {"lower", "middle"}, -- 322
		art = "cover_wood" -- 322
	}, { -- 322
		x = 890, -- 323
		w = 36, -- 323
		h = 122, -- 323
		y = 0, -- 323
		label = "检查站出口门柱", -- 323
		lanes = {"lower", "upper"}, -- 323
		art = "gate_post" -- 323
	}}, -- 323
	zones = {{ -- 325
		x0 = 380, -- 325
		x1 = 560, -- 325
		y = 0, -- 325
		h = 120, -- 325
		tint = 1, -- 325
		label = "危险段 380–560" -- 325
	}}, -- 325
	arch = { -- 326
		x0 = 0, -- 326
		x1 = 0, -- 326
		y = 0, -- 326
		h = 0, -- 326
		label = "" -- 326
	}, -- 326
	stairs = {}, -- 327
	cart = { -- 328
		startX = 640, -- 329
		endX = 768, -- 330
		baseY = 0, -- 331
		depth = LANE_DEPTH.middle, -- 332
		bodyW = 48, -- 333
		bodyH = 26, -- 334
		wheelR = 12, -- 335
		handleOffset = -40, -- 336
		clothSide = -1 -- 337
	}, -- 337
	spawns = {{x = -600, y = 0, h = 56, label = "小满 -600（世界 40）"}, {x = -560, y = 0, h = 88, label = "周戍 -560（世界 80）"}}, -- 339
	marks = {{x = 264, y = 0, kind = 1, label = "安全锚 264"}, {x = 768, y = 0, kind = 1, label = "dock 768"}, {x = 860, y = 0, kind = 2, label = "双人出口 792–928"}}, -- 343
	dims = {{x0 = 240, x1 = 340, text = "柜台 100"}, {x0 = 640, x1 = 768, text = "推车 128 · 左柄 E+D"}, {x0 = 792, x1 = 928, text = "出口 136"}} -- 348
} -- 348
____exports.OUTSIDE_DEPTH = {min = -140, max = 115} -- 356
____exports.OUTSIDE_ARCH_OPEN_DEPTH = {min = -58, max = 55} -- 357
____exports.VILLAGE_DEPTH = {min = -130, max = 95} -- 358
____exports.VILLAGE_TABLE_DEPTH = {min = -42, max = 42} -- 359
____exports.FOREST_DEPTH = {min = -140, max = 100} -- 360
____exports.TOWER_DEPTH = {min = -108, max = 110} -- 361
function ____exports.isXiaomanJourney(key) -- 363
	return key == "xiaoman_journey" -- 364
end -- 363
function ____exports.isChild3DRoom(key) -- 367
	return key == "xiaoman_journey" or key == "outside" or key == "village" or key == "forest" or key == "tower" -- 368
end -- 367
--- 查询房间在指定世界 X 处的合法纵深边界（无缝大地图段间 70 单位平滑过渡，避免瞬弹或穿墙）。
function ____exports.depthBoundsForRoomAt(room, x) -- 372
	local zones = room.depthZones -- 373
	if zones == nil or #zones == 0 then -- 373
		return room.depth -- 375
	end -- 375
	local blend = 70 -- 377
	local i = 0 -- 378
	do -- 378
		i = 0 -- 379
		while i < #zones do -- 379
			local z = zones[i + 1] -- 380
			if x < z.x0 then -- 380
				return {min = z.min, max = z.max} -- 382
			end -- 382
			if x <= z.x1 then -- 382
				if i + 1 < #zones and x > z.x1 - blend then -- 382
					local next = zones[i + 1 + 1] -- 386
					local t = math.max( -- 387
						0, -- 387
						math.min(1, (x - (z.x1 - blend)) / blend) -- 387
					) -- 387
					return {min = z.min + (next.min - z.min) * t, max = z.max + (next.max - z.max) * t} -- 388
				end -- 388
				return {min = z.min, max = z.max} -- 393
			end -- 393
			i = i + 1 -- 379
		end -- 379
	end -- 379
	local last = zones[#zones] -- 396
	return {min = last.min, max = last.max} -- 397
end -- 372
--- 小满单人线无缝合体 3D 大世界（xiaoman_journey，0..5680 = 56.80m）单一坐标真源。
-- 全程零切房、零传送：北城门外风台 → 城外栈台低拱与双阶 → 荒道残门 → 废弃空村 →
-- 右院墙底砖拱暗渠涵洞 → 北塔密林与溪湾 → 上山青石道 → 北塔门廊、值夜室与西窗。
____exports.XIAOMAN_WORLD = { -- 405
	key = "xiaoman_journey", -- 406
	minX = 0, -- 407
	maxX = 5680, -- 408
	gateOffset = -820, -- 409
	outsideOffset = 420, -- 410
	villageOffset = 2000, -- 411
	forestOffset = 3080, -- 412
	towerOffset = 4960, -- 413
	gateEndX = 460, -- 414
	outsideStartX = 460, -- 415
	outsideEndX = 1660, -- 416
	villageStartX = 2020, -- 417
	villageEndX = 2720, -- 418
	culvertX0 = 2720, -- 419
	culvertX1 = 2900, -- 420
	culvertDepth = {min = -36, max = 90}, -- 421
	culvertClearance = 44, -- 422
	forestStartX = 3160, -- 423
	forestEndX = 4640, -- 424
	towerStartX = 5200, -- 425
	towerApproachX = 5100, -- 426
	gateDoorX = 40, -- 427
	gateClothX = 220, -- 428
	outsideArchX0 = 700, -- 429
	outsideArchX1 = 780, -- 430
	outsideCheckpointX = 800, -- 431
	outsideLanternX = 1540, -- 432
	villageTableX0 = 2304, -- 433
	villageTableX1 = 2416, -- 434
	villagePassLineX = 2440, -- 435
	villageBasinX = 2548, -- 436
	villageBrickX0 = 2608, -- 437
	villageBrickX1 = 2720, -- 438
	villageSoftX = 2272, -- 439
	scavHomeX = 2488, -- 440
	scavTerritoryMinX = 2040, -- 441
	scavTerritoryMaxX = 2700, -- 442
	forestBurrowX0 = 3380, -- 443
	forestBurrowX1 = 3460, -- 444
	forestDitchX0 = 3780, -- 445
	forestDitchX1 = 3870, -- 446
	dogHomeX = 3700, -- 447
	dogTerritoryMinX = 3080, -- 448
	dogTerritoryMaxX = 4400, -- 449
	forestCreekX0 = 4230, -- 450
	forestCreekX1 = 4340, -- 451
	forestLanternX = 4304, -- 452
	forestBoughLX = 4354, -- 453
	forestBoughRX = 4646, -- 454
	towerDoorX = 5405, -- 455
	towerThresholdX = 5480, -- 456
	towerDeskX0 = 5520, -- 457
	towerDeskX1 = 5610, -- 458
	towerWindowX = 5640, -- 459
	cpGate = 70, -- 460
	cpOutsideArch = 800, -- 461
	cpVillage = 2080, -- 462
	cpForest = 3060, -- 463
	cpCreekBank = 4680, -- 464
	cpTowerPorch = 5320 -- 465
} -- 465
____exports.XIAOMAN_WORLD_TWIG_XS = {3315, 3535, 3945, 4195} -- 468
____exports.SCAVENGER_DEPTH = -2 -- 471
____exports.DOG_DEPTH = 6 -- 472
____exports.CULVERT = { -- 473
	left = 564, -- 473
	right = 636, -- 473
	front = 30, -- 473
	back = 95, -- 473
	clearance = 44 -- 473
} -- 473
____exports.CULVERT_WALLS = {{ -- 474
	x = 556, -- 475
	w = 8, -- 475
	y = 0, -- 475
	h = 56, -- 475
	depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 475
	label = "暗渠左壁" -- 475
}, { -- 475
	x = ____exports.CULVERT.right, -- 476
	w = 8, -- 476
	y = 0, -- 476
	h = 56, -- 476
	depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 476
	label = "暗渠右壁" -- 476
}} -- 476
--- 城外：同一剖面里同时看上层手柄与下层拱口，这是 D1 要交的那张图。
____exports.OUTSIDE_ROOM = { -- 480
	key = "outside", -- 481
	name = "城外 · 台面 y=96 / 墙根 1240", -- 482
	caption = "走到红布车右侧，按住 E+D 拉车入窝。回左边下石阶，按住 Ctrl 蹲过矮拱，再沿墙根去找塔灯。", -- 483
	originX = 0, -- 485
	minX = 0, -- 486
	maxX = 1240, -- 487
	height = 230, -- 488
	depth = ____exports.OUTSIDE_DEPTH, -- 489
	floors = {{y = 0, x0 = 0, x1 = 1240}, {y = 96, x0 = 128, x1 = 512, depth = {min = -60, max = ____exports.OUTSIDE_DEPTH.max}}, {y = 64, x0 = 820, x1 = 940, depth = {min = -130, max = ____exports.OUTSIDE_DEPTH.max}}}, -- 490
	solids = { -- 495
		{ -- 497
			x = 512, -- 497
			w = 88, -- 497
			h = 134, -- 497
			y = 96, -- 497
			depth = ____exports.OUTSIDE_DEPTH, -- 497
			label = "台面右端城墙 · 下层可通" -- 497
		}, -- 497
		{ -- 498
			x = 0, -- 498
			w = 40, -- 498
			h = 96, -- 498
			y = 0, -- 498
			depth = ____exports.OUTSIDE_DEPTH, -- 498
			label = "街口" -- 498
		}, -- 498
		{ -- 499
			x = 1200, -- 499
			w = 40, -- 499
			h = 140, -- 499
			y = 0, -- 499
			depth = ____exports.OUTSIDE_DEPTH, -- 499
			label = "墙根尽头" -- 499
		}, -- 499
		{ -- 501
			x = 128, -- 501
			w = 384, -- 501
			h = 56, -- 501
			y = 96, -- 501
			depth = {min = -66, max = -58}, -- 501
			label = "台面护栏" -- 501
		}, -- 501
		{ -- 503
			x = 276, -- 503
			w = 88, -- 503
			h = 84, -- 503
			y = 0, -- 503
			depth = {min = ____exports.OUTSIDE_DEPTH.min, max = -58}, -- 503
			label = "水门水道槽 · 不可涉水" -- 503
		}, -- 503
		{ -- 504
			x = 280, -- 504
			w = 12, -- 504
			h = 84, -- 504
			y = 0, -- 504
			depth = {min = 55, max = ____exports.OUTSIDE_DEPTH.max}, -- 504
			label = "低拱左后柱" -- 504
		}, -- 504
		{ -- 505
			x = 348, -- 505
			w = 12, -- 505
			h = 84, -- 505
			y = 0, -- 505
			depth = {min = 55, max = ____exports.OUTSIDE_DEPTH.max}, -- 505
			label = "低拱右后柱" -- 505
		} -- 505
	}, -- 505
	zones = {}, -- 507
	arch = { -- 508
		x0 = 280, -- 508
		x1 = 360, -- 508
		y = 0, -- 508
		h = 44, -- 508
		thickness = 12, -- 508
		depth = {min = -58, max = ____exports.OUTSIDE_DEPTH.max}, -- 508
		label = "拱 280–360 · 净高 44" -- 508
	}, -- 508
	stairs = {{ -- 509
		x0 = 56, -- 510
		x1 = 128, -- 510
		y0 = 0, -- 510
		y1 = 96, -- 510
		steps = 5, -- 510
		depth = {min = -75, max = 75}, -- 510
		label = "石阶 0–96（每级 19.2 可直走）" -- 510
	}, { -- 510
		x0 = 700, -- 511
		x1 = 820, -- 511
		y0 = 0, -- 511
		y1 = 64, -- 511
		steps = 3, -- 511
		depth = {min = -75, max = 75}, -- 511
		label = "墙根石阶 0 / 16 / 32 / 48 / 64" -- 511
	}}, -- 511
	cart = { -- 513
		startX = 304, -- 514
		endX = 432, -- 515
		baseY = 96, -- 516
		bodyW = 48, -- 517
		bodyH = 26, -- 518
		wheelR = 12, -- 519
		handleOffset = 40, -- 520
		clothSide = -1 -- 521
	}, -- 521
	spawns = {{x = 160, y = 96, h = 56, label = "小满 160"}}, -- 523
	marks = { -- 524
		{x = 432, y = 96, kind = 1, label = "空窝 432"}, -- 525
		{x = 380, y = 0, kind = 0, label = "洞后检查点 380"}, -- 526
		{x = 520, y = 96, kind = 3, label = "石阶光 · 回首红布"}, -- 527
		{x = 820, y = 64, kind = 3, label = "墙根石阶顶 820"}, -- 528
		{x = 1120, y = 64, kind = 6, label = "塔灯 1120"} -- 529
	}, -- 529
	dims = {{x0 = 304, x1 = 432, text = "红布车入窝 · 右柄 E+D"}, {x0 = 128, x1 = 512, text = "台面 384"}, {x0 = 280, x1 = 360, text = "拱 80"}, {x0 = 600, x1 = 1240, text = "墙根 640"}} -- 531
} -- 531
local ____temp_1 = {{y = 0, x0 = 0, x1 = 720}} -- 552
local ____array_0 = __TS__SparseArrayNew( -- 552
	{ -- 554
		x = 0, -- 554
		w = 30, -- 554
		h = 220, -- 554
		y = 0, -- 554
		depth = ____exports.VILLAGE_DEPTH, -- 554
		label = "左院墙" -- 554
	}, -- 554
	{ -- 555
		x = 96, -- 555
		w = 32, -- 555
		h = 52, -- 555
		y = 0, -- 555
		depth = {min = -44, max = 44}, -- 555
		label = "瓶架", -- 555
		art = "cover_wood" -- 555
	}, -- 555
	table.unpack(____exports.CULVERT_WALLS) -- 557
) -- 557
__TS__SparseArrayPush(____array_0, { -- 557
	x = ____exports.CULVERT.left, -- 558
	w = ____exports.CULVERT.right - ____exports.CULVERT.left, -- 558
	y = ____exports.CULVERT.clearance, -- 558
	h = 12, -- 558
	depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 558
	label = "暗渠横梁" -- 558
}, { -- 558
	x = 672, -- 559
	w = 48, -- 559
	h = 96, -- 559
	y = 0, -- 559
	depth = ____exports.VILLAGE_DEPTH, -- 559
	label = "院墙" -- 559
}) -- 559
--- 村口：瓶架 112、观察位 160、木桌 304–416（真实 3D 占位 depth [-42,+42]，桌下净高 44，桌前可绕但暴露）、
-- 第一院通行线 440、软土 272、砖地 608、拾荒者巡逻 464–512（支持跨纵深警戒与追捕）。
____exports.VILLAGE_ROOM = { -- 543
	key = "village", -- 544
	originX = 0, -- 545
	name = "村口 · 架、桌、砖地", -- 546
	caption = "点 E 拾瓶，按住 F 瞄，松手投；引开拾荒者后可钻桌下隐蔽，也可趁隙从桌前绕过", -- 547
	minX = 0, -- 548
	maxX = 720, -- 549
	height = 200, -- 550
	depth = ____exports.VILLAGE_DEPTH, -- 551
	floors = ____temp_1, -- 552
	solids = {__TS__SparseArraySpread(____array_0)}, -- 553
	zones = { -- 561
		{ -- 562
			x0 = 256, -- 562
			x1 = 288, -- 562
			y = 0, -- 562
			h = 6, -- 562
			tint = 2, -- 562
			label = "软土 272" -- 562
		}, -- 562
		{ -- 563
			x0 = 440, -- 563
			x1 = 448, -- 563
			y = 0, -- 563
			h = 120, -- 563
			tint = 4, -- 563
			label = "通行线 440" -- 563
		}, -- 563
		{ -- 564
			x0 = 532, -- 564
			x1 = 564, -- 564
			y = 0, -- 564
			h = 6, -- 564
			tint = 4, -- 564
			label = "铁盆 548" -- 564
		}, -- 564
		{ -- 565
			x0 = 592, -- 565
			x1 = 624, -- 565
			y = 0, -- 565
			h = 6, -- 565
			tint = 3, -- 565
			label = "砖地 608" -- 565
		}, -- 565
		{ -- 566
			x0 = 560, -- 566
			x1 = 640, -- 566
			y = 0, -- 566
			h = 6, -- 566
			tint = 1, -- 566
			label = "暗渠口 560–640 · 蹲下钻" -- 566
		} -- 566
	}, -- 566
	arch = { -- 568
		x0 = 304, -- 568
		x1 = 416, -- 568
		y = 0, -- 568
		h = 44, -- 568
		thickness = 6, -- 568
		depth = ____exports.VILLAGE_TABLE_DEPTH, -- 568
		label = "桌下 304–416 · 净高 44" -- 568
	}, -- 568
	stairs = {}, -- 569
	cart = { -- 570
		startX = 0, -- 570
		endX = 0, -- 570
		baseY = 0, -- 570
		bodyW = 0, -- 570
		bodyH = 0, -- 570
		wheelR = 0, -- 570
		handleOffset = 0, -- 570
		clothSide = 1 -- 570
	}, -- 570
	spawns = {{x = 160, y = 0, h = 56, label = "小满 160"}}, -- 571
	marks = {{x = 548, y = 0, kind = 5, label = "铁盆落点 548"}, {x = 608, y = 0, kind = 5, label = "砖地落点 608"}, {x = 440, y = 0, kind = 4, label = "通行线 440"}, {x = 600, y = 0, kind = 1, label = "暗渠口 600"}}, -- 572
	dims = {{x0 = 96, x1 = 128, text = "瓶架"}, {x0 = 304, x1 = 416, text = "桌下 112"}, {x0 = 464, x1 = 512, text = "巡逻 48"}, {x0 = 560, x1 = 640, text = "暗渠 80"}}, -- 578
	scavenger = { -- 584
		x0 = 464, -- 585
		x1 = 512, -- 586
		y = 0, -- 587
		h = 82, -- 588
		patrolSpeed = 40, -- 589
		approachSpeed = 64, -- 590
		hearTicks = 18, -- 591
		stallTicks = 120, -- 592
		range = 480 -- 593
	}, -- 593
	bottle = {x = 112, y = 52}, -- 595
	brickX = 608, -- 596
	basinX = 548, -- 597
	softX = 272, -- 598
	passLine = 440 -- 599
} -- 599
--- 剧本锚点跟着 originX 一起搬，判定仍读世界坐标。
local function shiftStory(story, ox) -- 603
	if story == nil then -- 603
		return nil -- 605
	end -- 605
	if ox == 0 then -- 605
		return story -- 608
	end -- 608
	local out = {} -- 610
	if story.prologue ~= nil then -- 610
		out.prologue = {giveReach = story.prologue.giveReach} -- 612
	end -- 612
	if story.gate ~= nil then -- 612
		out.gate = { -- 615
			winchX = story.gate.winchX + ox, -- 616
			waitX = story.gate.waitX + ox, -- 617
			doorX = story.gate.doorX + ox, -- 618
			exitX = story.gate.exitX + ox, -- 619
			holdTicks = story.gate.holdTicks -- 620
		} -- 620
	end -- 620
	if story.gatepath ~= nil then -- 620
		out.gatepath = {carryX = story.gatepath.carryX + ox, exitX = story.gatepath.exitX + ox, next = story.gatepath.next} -- 624
	end -- 624
	if story.dog ~= nil then -- 624
		local ____temp_5 = story.dog.x0 + ox -- 632
		local ____temp_6 = story.dog.x1 + ox -- 633
		local ____story_dog_speed_7 = story.dog.speed -- 634
		local ____story_dog_range_8 = story.dog.range -- 635
		local ____temp_2 -- 636
		if story.dog.homeX == nil then -- 636
			____temp_2 = nil -- 636
		else -- 636
			____temp_2 = story.dog.homeX + ox -- 636
		end -- 636
		local ____temp_3 -- 637
		if story.dog.territoryMinX == nil then -- 637
			____temp_3 = nil -- 637
		else -- 637
			____temp_3 = story.dog.territoryMinX + ox -- 637
		end -- 637
		local ____temp_4 -- 638
		if story.dog.territoryMaxX == nil then -- 638
			____temp_4 = nil -- 638
		else -- 638
			____temp_4 = story.dog.territoryMaxX + ox -- 638
		end -- 638
		out.dog = { -- 631
			x0 = ____temp_5, -- 632
			x1 = ____temp_6, -- 633
			speed = ____story_dog_speed_7, -- 634
			range = ____story_dog_range_8, -- 635
			homeX = ____temp_2, -- 636
			territoryMinX = ____temp_3, -- 637
			territoryMaxX = ____temp_4 -- 638
		} -- 638
	end -- 638
	if story.museum ~= nil then -- 638
		out.museum = {cabinetX = story.museum.cabinetX + ox, hallX = story.museum.hallX + ox, lampX = story.museum.lampX + ox, exitX = story.museum.exitX + ox} -- 642
	end -- 642
	if story.tower ~= nil then -- 642
		out.tower = {doorX = story.tower.doorX + ox, knockTicks = story.tower.knockTicks} -- 650
	end -- 650
	return out -- 652
end -- 603
--- 序章：周戍在废墟里找到藏在倒柜后的小满，走近点 E 递出指南针（纸条夹在针套里）。
-- 递完她开始跟随，两人一起走进街道。
____exports.PROLOGUE_ROOM = { -- 659
	key = "prologue", -- 660
	originX = 0, -- 661
	name = "序章 · 倒柜后", -- 662
	caption = "周戍持红布袋与铜腰牌，小满藏在倒柜后；走近点 E 递过去，托孤纸条折进袋里，她开始跟随", -- 663
	minX = 0, -- 664
	maxX = 720, -- 665
	height = 200, -- 666
	depth = LANE_ROAD, -- 667
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 668
	solids = { -- 669
		{ -- 670
			x = 152, -- 670
			w = 98, -- 670
			h = 32, -- 670
			y = 0, -- 670
			label = "倒柜 152–250 · 高 32", -- 670
			lanes = {"lower", "middle"}, -- 670
			art = "cover_wood" -- 670
		}, -- 670
		{ -- 671
			x = 648, -- 671
			w = 30, -- 671
			h = 118, -- 671
			y = 0, -- 671
			label = "出口门柱", -- 671
			lanes = {"lower", "upper"}, -- 671
			art = "gate_post" -- 671
		}, -- 671
		{ -- 672
			x = 344, -- 672
			w = 32, -- 672
			h = 78, -- 672
			y = 0, -- 672
			label = "石柱", -- 672
			lanes = {"lower", "middle"}, -- 672
			art = "wall" -- 672
		}, -- 672
		{ -- 673
			x = 56, -- 673
			w = 44, -- 673
			h = 18, -- 673
			y = 0, -- 673
			label = "侧灶 56–100 · 高 18", -- 673
			decorative = true, -- 673
			art = "stove_hearth" -- 673
		}, -- 673
		{ -- 674
			x = 396, -- 674
			w = 34, -- 674
			h = 12, -- 674
			y = 0, -- 674
			label = "井沿 396–430 · 高 12", -- 674
			decorative = true, -- 674
			art = "well" -- 674
		}, -- 674
		{ -- 675
			x = 470, -- 675
			w = 40, -- 675
			h = 26, -- 675
			y = 0, -- 675
			label = "后院矮墙 470–510 · 高 26", -- 675
			lanes = {"lower"}, -- 675
			art = "cover_stone" -- 675
		} -- 675
	}, -- 675
	zones = {{ -- 677
		x0 = 380, -- 678
		x1 = 470, -- 678
		y = 0, -- 678
		h = 6, -- 678
		tint = 2, -- 678
		label = "后院旧井 380–470" -- 678
	}}, -- 678
	arch = { -- 680
		x0 = 0, -- 680
		x1 = 0, -- 680
		y = 0, -- 680
		h = 0, -- 680
		label = "" -- 680
	}, -- 680
	stairs = {}, -- 681
	cart = { -- 682
		startX = 0, -- 682
		endX = 0, -- 682
		baseY = 0, -- 682
		bodyW = 0, -- 682
		bodyH = 0, -- 682
		wheelR = 0, -- 682
		handleOffset = 0, -- 682
		clothSide = 1 -- 682
	}, -- 682
	spawns = {{x = 80, y = 0, h = 88, label = "周戍 80"}, {x = 300, y = 0, h = 56, label = "小满 300 · 柜子后面"}}, -- 683
	marks = {{x = 300, y = 0, kind = 1, label = "柜后 300"}, {x = 430, y = 0, kind = 7, label = "旧井 430"}, {x = 660, y = 0, kind = 0, label = "门口中路 660"}}, -- 687
	dims = {{x0 = 152, x1 = 250, text = "倒柜 98"}, {x0 = 648, x1 = 678, text = "门柱 30"}}, -- 692
	story = {prologue = {giveReach = 46}} -- 696
} -- 696
--- 街道：两人已经同行，第一次交火在街心柜台后，打完把柜台敲两下算解除。
-- 一路走到检查站入口，提交进度后进入检查站。
____exports.STREET_ROOM = { -- 703
	key = "street", -- 704
	originX = 0, -- 705
	name = "街道 · 柜台与交火", -- 706
	caption = "小满跟着走；街心柜台后有两名敌兵，点鼠标射击，清掉后一起走到检查站入口", -- 707
	minX = 0, -- 708
	maxX = 1000, -- 709
	height = 210, -- 710
	depth = LANE_ROAD, -- 711
	floors = {{y = 0, x0 = 0, x1 = 1000}}, -- 712
	solids = {{ -- 713
		x = 300, -- 714
		w = 100, -- 714
		h = 44, -- 714
		y = 0, -- 714
		label = "街心柜台 300–400 · 高 44", -- 714
		lanes = {"lower", "middle"}, -- 714
		art = "cover_wood" -- 714
	}, { -- 714
		x = 620, -- 715
		w = 60, -- 715
		h = 36, -- 715
		y = 0, -- 715
		label = "街边矮墙 620", -- 715
		lanes = {"upper"}, -- 715
		art = "cover_stone" -- 715
	}, { -- 715
		x = 892, -- 716
		w = 40, -- 716
		h = 120, -- 716
		y = 0, -- 716
		label = "检查站门柱", -- 716
		lanes = {"lower", "upper"}, -- 716
		art = "gate_post" -- 716
	}}, -- 716
	zones = {}, -- 718
	arch = { -- 719
		x0 = 0, -- 719
		x1 = 0, -- 719
		y = 0, -- 719
		h = 0, -- 719
		label = "" -- 719
	}, -- 719
	stairs = {}, -- 720
	cart = { -- 721
		startX = 0, -- 721
		endX = 0, -- 721
		baseY = 0, -- 721
		bodyW = 0, -- 721
		bodyH = 0, -- 721
		wheelR = 0, -- 721
		handleOffset = 0, -- 721
		clothSide = 1 -- 721
	}, -- 721
	spawns = {{x = 100, y = 0, h = 88, label = "周戍 100"}, {x = 60, y = 0, h = 56, label = "小满 60"}}, -- 722
	marks = {{x = 900, y = 0, kind = 0, label = "检查站入口 900"}, {x = 520, y = 0, kind = 3, label = "街心 520"}}, -- 726
	dims = {{x0 = 300, x1 = 400, text = "柜台 100"}, {x0 = 900, x1 = 1000, text = "入口 100"}} -- 730
} -- 730
--- 城门：周戍把小满送到门洞等待点，自己回到绞盘；两人就位后开始 45 秒守点。
-- 守满后玩家走到门边按 E 送别，接着是数到二十与交权。
____exports.GATE_ROOM = { -- 740
	key = "gate", -- 741
	originX = 0, -- 742
	name = "城门 · 45 秒守点", -- 743
	caption = "小满到门洞 960、周戍贴住绞盘 118，两人就位开始 45 秒；守满走到门边按 E 送她", -- 744
	minX = 0, -- 745
	maxX = 1200, -- 746
	height = 240, -- 747
	depth = LANE_ROAD, -- 748
	floors = {{y = 0, x0 = 0, x1 = 1200}}, -- 749
	solids = { -- 750
		{ -- 751
			x = 40, -- 751
			w = 60, -- 751
			h = 60, -- 751
			y = 0, -- 751
			label = "绞盘 40–100 · 高 60", -- 751
			lanes = {"middle"}, -- 751
			art = "winch" -- 751
		}, -- 751
		{ -- 752
			x = 520, -- 752
			w = 80, -- 752
			h = 44, -- 752
			y = 0, -- 752
			label = "街垒 520 · 高 44", -- 752
			lanes = {"middle", "upper"}, -- 752
			art = "cover_stone" -- 752
		}, -- 752
		{ -- 753
			x = 840, -- 753
			w = 24, -- 753
			h = 160, -- 753
			y = 0, -- 753
			label = "城门左门柱", -- 753
			lanes = {"lower", "upper"}, -- 753
			art = "gate_post" -- 753
		}, -- 753
		{ -- 754
			x = 1016, -- 754
			w = 24, -- 754
			h = 160, -- 754
			y = 0, -- 754
			label = "城门右门柱", -- 754
			lanes = {"lower", "upper"}, -- 754
			art = "gate_post" -- 754
		}, -- 754
		{ -- 755
			x = 1040, -- 755
			w = 160, -- 755
			h = 180, -- 755
			y = 0, -- 755
			label = "门洞右墙 1040", -- 755
			depth = LANE_ROAD, -- 755
			art = "wall" -- 755
		}, -- 755
		{ -- 756
			x = 840, -- 756
			w = 200, -- 756
			h = 56, -- 756
			y = 160, -- 756
			label = "门楣 840–1040", -- 756
			depth = LANE_ROAD, -- 756
			art = "wall" -- 756
		} -- 756
	}, -- 756
	zones = {{ -- 758
		x0 = 860, -- 759
		x1 = 1000, -- 759
		y = 0, -- 759
		h = 8, -- 759
		tint = 4, -- 759
		label = "门洞 860–1000" -- 759
	}}, -- 759
	arch = { -- 761
		x0 = 0, -- 761
		x1 = 0, -- 761
		y = 0, -- 761
		h = 0, -- 761
		label = "" -- 761
	}, -- 761
	stairs = {}, -- 762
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
	spawns = {{x = 130, y = 0, h = 88, label = "周戍 130"}, {x = 150, y = 0, h = 56, label = "小满 150"}}, -- 764
	marks = {{x = 118, y = 0, kind = 1, label = "绞盘站位 118"}, {x = 960, y = 0, kind = 1, label = "门洞等待点 960"}, {x = 860, y = 0, kind = 3, label = "门边 860"}, {x = 990, y = 0, kind = 3, label = "出门 990"}}, -- 768
	dims = {{x0 = 40, x1 = 100, text = "绞盘 60"}, {x0 = 840, x1 = 1040, text = "门洞 200"}}, -- 774
	story = {gate = { -- 780
		winchX = 118, -- 780
		waitX = 960, -- 780
		doorX = 860, -- 780
		exitX = 990, -- 780
		holdTicks = 2700 -- 780
	}} -- 780
} -- 780
--- 城外巷路：男主线牵手成功后的可操控起步段。
-- 
-- 侧向跟拍，两人先牵着手过一段平路（0–780），到高石阶 780–860 抬 48 后
-- 进入下一段入口（860 平台）。上背与护送试炼发生在后续段，本房只交付
-- 「交回移动」之后的同行控制。
____exports.GATE_PATH_ROOM = { -- 790
	key = "gatepath", -- 791
	originX = 0, -- 792
	name = "城外巷路 · 兄妹同行", -- 793
	caption = "牵着手沿平路往北；到高石阶前停住，下一段从这里接背上她", -- 794
	minX = 0, -- 795
	maxX = 1040, -- 796
	height = 220, -- 797
	depth = {min = -28, max = 28}, -- 798
	floors = {{y = 0, x0 = 0, x1 = 1040}, {y = 48, x0 = 860, x1 = 1040}}, -- 799
	solids = {{ -- 803
		x = 0, -- 804
		w = 60, -- 804
		h = 180, -- 804
		y = 0, -- 804
		label = "城门内墙背影 0–60", -- 804
		depth = {min = -28, max = 28}, -- 804
		art = "wall" -- 804
	}, { -- 804
		x = 560, -- 805
		w = 44, -- 805
		h = 28, -- 805
		y = 0, -- 805
		label = "倒石 560 · 高 28", -- 805
		depth = {min = -28, max = -4}, -- 805
		art = "cover_stone" -- 805
	}, { -- 805
		x = 1000, -- 806
		w = 40, -- 806
		h = 200, -- 806
		y = 0, -- 806
		label = "巷尾石壁 1000", -- 806
		depth = {min = -28, max = 28}, -- 806
		art = "wall" -- 806
	}}, -- 806
	zones = {{ -- 808
		x0 = 860, -- 809
		x1 = 1000, -- 809
		y = 48, -- 809
		h = 6, -- 809
		tint = 4, -- 809
		label = "高石阶平台 860–1000" -- 809
	}}, -- 809
	arch = { -- 811
		x0 = 0, -- 811
		x1 = 0, -- 811
		y = 0, -- 811
		h = 0, -- 811
		label = "" -- 811
	}, -- 811
	stairs = {{ -- 812
		x0 = 780, -- 813
		x1 = 860, -- 813
		y0 = 0, -- 813
		y1 = 48, -- 813
		steps = 3, -- 813
		label = "高石阶 0 / 16 / 32 / 48", -- 813
		depth = {min = -28, max = 28} -- 813
	}}, -- 813
	cart = { -- 815
		startX = 0, -- 815
		endX = 0, -- 815
		baseY = 0, -- 815
		bodyW = 0, -- 815
		bodyH = 0, -- 815
		wheelR = 0, -- 815
		handleOffset = 0, -- 815
		clothSide = 1 -- 815
	}, -- 815
	spawns = {{x = 120, y = 0, h = 88, label = "周戍 120"}, {x = 150, y = 0, h = 56, label = "小满 150"}}, -- 816
	marks = {{x = 120, y = 0, kind = 1, label = "牵头起步 120"}, {x = 520, y = 0, kind = 3, label = "袖口红布 520"}, {x = 840, y = 0, kind = 0, label = "高石阶前 840"}, {x = 980, y = 48, kind = 0, label = "下一段入口 980"}}, -- 820
	dims = {{x0 = 0, x1 = 560, text = "平路 560"}, {x0 = 780, x1 = 860, text = "高石阶 80 · 抬 48"}, {x0 = 860, x1 = 1000, text = "平台 140"}}, -- 826
	story = {gatepath = {carryX = 840, exitX = 955, next = "escort1"}} -- 831
} -- 831
____exports.FOREST_BURROW = { -- 834
	x = 300, -- 834
	w = 80, -- 834
	h = 10, -- 834
	y = 44, -- 834
	depth = {min = -30, max = 72}, -- 834
	label = "树根窄洞顶" -- 834
} -- 834
--- 北塔森林三处可蹲伏隐蔽的高草丛（单一真源：玩法判定、3D/2D 草丛集群渲染与追逐引导光环共用，全部落在干岸与岸畔）。
____exports.FOREST_BUSH_ZONES = {{x0 = 410, x1 = 500, depth = {min = -32, max = 68}, label = "林径草丛"}, {x0 = 805, x1 = 905, depth = {min = -32, max = 68}, label = "渠畔高草丛"}, {x0 = 1105, x1 = 1160, depth = {min = -32, max = 68}, label = "溪畔芦苇丛"}} -- 844
--- 北塔森林：小满独自走。草后可以等，狗听见脚步会转耳朵、赶来、停一会儿再回线。
-- 最后一段从林缘自己选时机走到灯下门廊。
____exports.FOREST_ROOM = { -- 854
	key = "forest", -- 855
	originX = 0, -- 856
	name = "北塔森林 · 草与狗", -- 857
	caption = "狗对动静比人快：草后等、Shift 慢走、蹲着过；林缘 1450 走到灯下门廊", -- 858
	minX = 0, -- 859
	maxX = 1600, -- 860
	height = 200, -- 861
	depth = ____exports.FOREST_DEPTH, -- 862
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 863
	solids = { -- 864
		____exports.FOREST_BURROW, -- 864
		{ -- 866
			x = 286, -- 866
			w = 32, -- 866
			h = 44, -- 866
			y = 0, -- 866
			depth = {min = 52, max = 84}, -- 866
			label = "树根窄洞左柱" -- 866
		}, -- 866
		{ -- 867
			x = 362, -- 867
			w = 32, -- 867
			h = 44, -- 867
			y = 0, -- 867
			depth = {min = 52, max = 84}, -- 867
			label = "树根窄洞右柱" -- 867
		}, -- 867
		{ -- 868
			x = 1215, -- 868
			w = 18, -- 868
			h = 48, -- 868
			y = 0, -- 868
			depth = {min = 58, max = 92}, -- 868
			label = "溪湾石灯座" -- 868
		}, -- 868
		{ -- 869
			x = 1560, -- 869
			w = 40, -- 869
			h = 160, -- 869
			y = 0, -- 869
			depth = ____exports.FOREST_DEPTH, -- 869
			label = "林缘 1560" -- 869
		} -- 869
	}, -- 869
	zones = {{ -- 871
		x0 = 300, -- 872
		x1 = 380, -- 872
		y = 0, -- 872
		h = 6, -- 872
		tint = 2, -- 872
		label = "树根窄洞 300–380 · 蹲行" -- 872
	}, { -- 872
		x0 = 700, -- 873
		x1 = 790, -- 873
		y = 0, -- 873
		h = 6, -- 873
		tint = 3, -- 873
		label = "旧渠 700–790 · 可跑" -- 873
	}, { -- 873
		x0 = 1180, -- 874
		x1 = 1260, -- 874
		y = 0, -- 874
		h = 6, -- 874
		tint = 1, -- 874
		label = "溪湾 1180–1260 · 水里灯" -- 874
	}, { -- 874
		x0 = 1400, -- 875
		x1 = 1470, -- 875
		y = 0, -- 875
		h = 6, -- 875
		tint = 4, -- 875
		label = "林边 1400–1470" -- 875
	}}, -- 875
	arch = { -- 877
		x0 = 0, -- 877
		x1 = 0, -- 877
		y = 0, -- 877
		h = 0, -- 877
		label = "" -- 877
	}, -- 877
	stairs = {{ -- 878
		x0 = 520, -- 879
		x1 = 640, -- 879
		y0 = 22, -- 879
		y1 = 22, -- 879
		steps = 1, -- 879
		crouchStep = true, -- 879
		depth = {min = -90, max = 90}, -- 879
		label = "矮台 520–640 · 高 22" -- 879
	}, { -- 879
		x0 = 980, -- 880
		x1 = 1100, -- 880
		y0 = 22, -- 880
		y1 = 22, -- 880
		steps = 1, -- 880
		crouchStep = true, -- 880
		depth = {min = -90, max = 90}, -- 880
		label = "矮台 980–1100 · 高 22" -- 880
	}}, -- 880
	cart = { -- 882
		startX = 0, -- 882
		endX = 0, -- 882
		baseY = 0, -- 882
		bodyW = 0, -- 882
		bodyH = 0, -- 882
		wheelR = 0, -- 882
		handleOffset = 0, -- 882
		clothSide = 1 -- 882
	}, -- 882
	spawns = {{x = 120, y = 0, h = 56, label = "小满 120"}}, -- 883
	marks = {{x = 1450, y = 0, kind = 0, label = "林边安全点 1450"}, {x = 620, y = 0, kind = 3, label = "矮台 620"}, {x = 1220, y = 0, kind = 6, label = "溪湾水里灯 1220"}}, -- 884
	dims = {{x0 = 300, x1 = 380, text = "窄洞 80 · 蹲"}, {x0 = 700, x1 = 790, text = "旧渠 90 · 跑"}, {x0 = 1180, x1 = 1260, text = "溪湾 80"}, {x0 = 1400, x1 = 1470, text = "林边 70"}}, -- 889
	story = {dog = {x0 = 620, x1 = 780, speed = 56, range = 300}} -- 895
} -- 895
____exports.TOWER_DESK = { -- 898
	x = 560, -- 898
	w = 90, -- 898
	h = 32, -- 898
	y = 0, -- 898
	depth = {min = -42, max = 42}, -- 898
	id = "tower_desk", -- 898
	art = "cover_wood", -- 898
	label = "值夜桌 560–650 · 长按 E 交物" -- 898
} -- 898
--- 塔门与尾声：小满走到门前，按一次 E 敲两下；守卫开门接过针套和纸条，
-- 在登记簿里给下一个人留出一行空白。片尾可以再玩。
____exports.TOWER_ROOM = { -- 904
	key = "tower", -- 905
	originX = 0, -- 906
	name = "北塔塔门与值夜室 · 尾声", -- 907
	caption = "门前点 E 叩两下；守卒回叩开门后跨过门槛，到桌前长按 E 交红布袋、铜腰牌与纸条", -- 908
	minX = 0, -- 909
	maxX = 720, -- 910
	height = 220, -- 911
	depth = ____exports.TOWER_DEPTH, -- 912
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 913
	solids = { -- 914
		{ -- 915
			x = 180, -- 915
			w = 210, -- 915
			h = 200, -- 915
			y = 0, -- 915
			depth = ____exports.TOWER_DEPTH, -- 915
			label = "塔身左 180–390" -- 915
		}, -- 915
		{ -- 916
			x = 440, -- 916
			w = 30, -- 916
			h = 120, -- 916
			y = 0, -- 916
			depth = ____exports.TOWER_DEPTH, -- 916
			id = "tower_door", -- 916
			label = "塔门 440–470 · E 叩两下" -- 916
		}, -- 916
		{ -- 917
			x = 440, -- 917
			w = 6, -- 917
			h = 120, -- 917
			y = 0, -- 917
			depth = {min = 55, max = 95}, -- 917
			label = "门框左柱" -- 917
		}, -- 917
		{ -- 918
			x = 464, -- 918
			w = 6, -- 918
			h = 120, -- 918
			y = 0, -- 918
			depth = {min = 55, max = 95}, -- 918
			label = "门框右柱" -- 918
		}, -- 918
		{ -- 919
			x = 700, -- 919
			w = 20, -- 919
			h = 220, -- 919
			y = 0, -- 919
			depth = ____exports.TOWER_DEPTH, -- 919
			label = "塔身右墙 700–720" -- 919
		}, -- 919
		{ -- 920
			x = 400, -- 920
			w = 90, -- 920
			h = 30, -- 920
			y = 110, -- 920
			depth = ____exports.TOWER_DEPTH, -- 920
			label = "门楣 400–490" -- 920
		}, -- 920
		____exports.TOWER_DESK, -- 920
		{ -- 922
			x = 660, -- 922
			w = 40, -- 922
			h = 8, -- 922
			y = 120, -- 922
			decorative = true, -- 922
			label = "西窗 660–700" -- 922
		} -- 922
	}, -- 922
	zones = {{ -- 924
		x0 = 400, -- 925
		x1 = 490, -- 925
		y = 0, -- 925
		h = 8, -- 925
		tint = 4, -- 925
		label = "门廊 400–490" -- 925
	}, { -- 925
		x0 = 490, -- 926
		x1 = 700, -- 926
		y = 0, -- 926
		h = 8, -- 926
		tint = 3, -- 926
		label = "值夜室 490–700" -- 926
	}}, -- 926
	arch = { -- 928
		x0 = 0, -- 928
		x1 = 0, -- 928
		y = 0, -- 928
		h = 0, -- 928
		label = "" -- 928
	}, -- 928
	stairs = {}, -- 929
	cart = { -- 930
		startX = 0, -- 930
		endX = 0, -- 930
		baseY = 0, -- 930
		bodyW = 0, -- 930
		bodyH = 0, -- 930
		wheelR = 0, -- 930
		handleOffset = 0, -- 930
		clothSide = 1 -- 930
	}, -- 930
	spawns = {{x = 408, y = 0, h = 56, label = "小满 408 · 门廊里"}}, -- 931
	marks = {{x = 445, y = 0, kind = 1, label = "门前 445"}, {x = 520, y = 0, kind = 3, label = "门槛 520"}, {x = 605, y = 0, kind = 3, label = "值夜桌 605"}, {x = 680, y = 0, kind = 6, label = "西窗 680"}}, -- 932
	dims = {{x0 = 400, x1 = 490, text = "门 90"}, {x0 = 560, x1 = 650, text = "桌 90"}}, -- 938
	story = {tower = {doorX = 445, knockTicks = 90}} -- 942
} -- 942
local NO_CART = { -- 945
	startX = 0, -- 946
	endX = 0, -- 946
	baseY = 0, -- 946
	bodyW = 0, -- 946
	bodyH = 0, -- 946
	wheelR = 0, -- 946
	handleOffset = 0, -- 946
	clothSide = -1 -- 946
} -- 946
--- C2 博物馆返场：一次「时间穿梭器」的虚构现代纪念厅。
-- 玩家单人（周戍）走完柜前、走廊、末厅、回柜边四步，每步一个输入边沿。
____exports.MUSEUM_ROOM = { -- 954
	key = "museum", -- 955
	name = "博物馆 · 西厅", -- 956
	caption = "虚构 · 现代纪念厅", -- 957
	originX = 0, -- 958
	minX = 0, -- 958
	maxX = 1400, -- 958
	height = 240, -- 958
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 959
	solids = { -- 960
		{ -- 961
			x = 180, -- 961
			w = 80, -- 961
			h = 64, -- 961
			y = 0, -- 961
			label = "玻璃柜 180–260 · 高 64", -- 961
			decorative = true, -- 961
			id = "museum_case" -- 961
		}, -- 961
		{ -- 962
			x = 540, -- 962
			w = 60, -- 962
			h = 140, -- 962
			y = 0, -- 962
			label = "展墙 540–600 · 高 140", -- 962
			decorative = true -- 962
		}, -- 962
		{ -- 963
			x = 1180, -- 963
			w = 40, -- 963
			h = 160, -- 963
			y = 0, -- 963
			label = "末厅门柱 1180–1220 · 高 160", -- 963
			decorative = true -- 963
		}, -- 963
		{ -- 964
			x = 1300, -- 964
			w = 60, -- 964
			h = 8, -- 964
			y = 120, -- 964
			label = "西窗 1300–1360 · 高 8", -- 964
			decorative = true -- 964
		}, -- 964
		{ -- 965
			x = 1360, -- 965
			w = 40, -- 965
			h = 200, -- 965
			y = 0, -- 965
			label = "馆尾 1360–1400 · 高 200" -- 965
		} -- 965
	}, -- 965
	zones = {{ -- 967
		x0 = 160, -- 968
		x1 = 300, -- 968
		y = 0, -- 968
		h = 16, -- 968
		tint = 1, -- 968
		label = "玻璃柜前" -- 968
	}, { -- 968
		x0 = 860, -- 969
		x1 = 980, -- 969
		y = 0, -- 969
		h = 16, -- 969
		tint = 2, -- 969
		label = "走廊 · 孩子脚步" -- 969
	}, { -- 969
		x0 = 1210, -- 970
		x1 = 1320, -- 970
		y = 0, -- 970
		h = 16, -- 970
		tint = 3, -- 970
		label = "末厅 · 西窗" -- 970
	}}, -- 970
	arch = { -- 972
		x0 = 0, -- 972
		x1 = 0, -- 972
		y = 0, -- 972
		h = 0, -- 972
		label = "" -- 972
	}, -- 972
	stairs = {}, -- 973
	cart = NO_CART, -- 974
	spawns = {{x = 80, y = 0, h = 88, label = "周戍 80 · 展厅入口"}}, -- 975
	marks = {{x = 200, y = 0, kind = 4, label = "玻璃柜 200"}, {x = 900, y = 0, kind = 4, label = "走廊 900"}, {x = 1250, y = 0, kind = 6, label = "末厅 1250"}, {x = 1360, y = 0, kind = 0, label = "出口 1360"}}, -- 976
	dims = {{x0 = 160, x1 = 300, text = "柜 80"}, {x0 = 1180, x1 = 1220, text = "门 40"}}, -- 982
	story = {museum = {cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}} -- 986
} -- 986
--- 男主首场护送战：背着受伤的小满穿过城外巷路。
-- 巷底两名火器手与一名破障手压过来，玩家边观察边完成一次慢时连线换弹，走到巷尾脱身。
____exports.ESCORT1_ROOM = { -- 993
	key = "escort1", -- 994
	originX = 0, -- 995
	name = "城外巷路 · 第一段护送", -- 996
	caption = "背上的小满贴着肩；巷底两名火器手与一名破障手压过来，走到巷尾就算脱身", -- 997
	minX = 0, -- 998
	maxX = 1600, -- 999
	height = 220, -- 1000
	depth = LANE_ROAD, -- 1001
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 1002
	solids = { -- 1003
		{ -- 1004
			x = 0, -- 1004
			w = 50, -- 1004
			h = 150, -- 1004
			y = 0, -- 1004
			label = "巷口背影 0–50", -- 1004
			depth = LANE_ROAD, -- 1004
			art = "wall" -- 1004
		}, -- 1004
		{ -- 1005
			x = 380, -- 1005
			w = 96, -- 1005
			h = 44, -- 1005
			y = 0, -- 1005
			label = "塌墙 380–476 · 高 44", -- 1005
			lanes = {"lower", "middle"}, -- 1005
			art = "cover_stone", -- 1005
			id = "e1_wall" -- 1005
		}, -- 1005
		{ -- 1006
			x = 620, -- 1006
			w = 24, -- 1006
			h = 50, -- 1006
			y = 0, -- 1006
			label = "薄木护板 620 · 高 50", -- 1006
			lanes = {"upper"}, -- 1006
			art = "cover_wood", -- 1006
			id = "e1_wood", -- 1006
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 1006
		}, -- 1006
		{ -- 1007
			x = 700, -- 1007
			w = 40, -- 1007
			h = 28, -- 1007
			y = 0, -- 1007
			label = "倒石 700 · 高 28", -- 1007
			lanes = {"lower"}, -- 1007
			art = "cover_stone" -- 1007
		}, -- 1007
		{ -- 1008
			x = 980, -- 1008
			w = 160, -- 1008
			h = 36, -- 1008
			y = 0, -- 1008
			label = "石台 980–1140 · 高 36（可跳）", -- 1008
			lanes = {"lower"}, -- 1008
			art = "cover_wood" -- 1008
		}, -- 1008
		{ -- 1009
			x = 1300, -- 1009
			w = 40, -- 1009
			h = 140, -- 1009
			y = 0, -- 1009
			label = "巷尾门柱 1300", -- 1009
			lanes = {"lower", "upper"}, -- 1009
			art = "gate_post" -- 1009
		}, -- 1009
		{ -- 1010
			x = 1560, -- 1010
			w = 40, -- 1010
			h = 180, -- 1010
			y = 0, -- 1010
			label = "巷尾断墙 1560–1600 · 高 180", -- 1010
			depth = LANE_ROAD, -- 1010
			art = "wall" -- 1010
		} -- 1010
	}, -- 1010
	zones = {{ -- 1012
		x0 = 560, -- 1012
		x1 = 900, -- 1012
		y = 0, -- 1012
		h = 150, -- 1012
		tint = 1, -- 1012
		label = "交火 560–900" -- 1012
	}}, -- 1012
	arch = { -- 1013
		x0 = 0, -- 1013
		x1 = 0, -- 1013
		y = 0, -- 1013
		h = 0, -- 1013
		label = "" -- 1013
	}, -- 1013
	stairs = {{ -- 1014
		x0 = 1140, -- 1014
		x1 = 1300, -- 1014
		y0 = 0, -- 1014
		y1 = 40, -- 1014
		steps = 3, -- 1014
		label = "石台斜走 1140–1300", -- 1014
		lanes = {"lower", "middle"} -- 1014
	}}, -- 1014
	cart = NO_CART, -- 1015
	spawns = {{ -- 1016
		x = 820, -- 1017
		y = 0, -- 1017
		h = 84, -- 1017
		depth = 32, -- 1017
		label = "火器手 820 · 中档", -- 1017
		kind = "gunner", -- 1017
		drop = "ammo" -- 1017
	}, { -- 1017
		x = 1020, -- 1018
		y = 0, -- 1018
		h = 84, -- 1018
		depth = -28, -- 1018
		label = "火器手 1020 · 浅档", -- 1018
		kind = "gunner", -- 1018
		drop = "ammo" -- 1018
	}, { -- 1018
		x = 1120, -- 1019
		y = 0, -- 1019
		h = 84, -- 1019
		depth = -28, -- 1019
		label = "破障手 1120", -- 1019
		kind = "breaker", -- 1019
		drop = "wedge" -- 1019
	}}, -- 1019
	marks = {{x = 200, y = 0, kind = 3, label = "背负起点 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 900, y = 0, kind = 0, label = "交火尽头 900"}, {x = 1500, y = 0, kind = 0, label = "安全出口 1500"}}, -- 1021
	dims = {{x0 = 380, x1 = 476, text = "塌墙 96"}, {x0 = 980, x1 = 1140, text = "石台 160"}, {x0 = 1300, x1 = 1600, text = "巷尾 300"}}, -- 1027
	campaign = { -- 1032
		chapter = "O", -- 1032
		act = 1, -- 1032
		budget = 240, -- 1032
		goal = "reach_exit", -- 1032
		exitX = 1500, -- 1032
		next = "escort2", -- 1032
		checkpoint = 1, -- 1032
		reloadPuzzle = true -- 1032
	} -- 1032
} -- 1032
--- 第二段粮棚：从第一段巷尾转进粮棚，高低两条通路各放材料。
-- 上层棚架两枚木纹筹，地面一枚木纹筹与一枚铃纹筹——走齐两条通路才能凑够两种配方。
____exports.ESCORT2_ROOM = { -- 1040
	key = "escort2", -- 1041
	originX = 0, -- 1042
	name = "粮棚 · 第二段取材", -- 1043
	caption = "棚架与地面沿途收集：木纹筹两枚、铃纹筹一枚，够在工台二选一", -- 1044
	minX = 0, -- 1045
	maxX = 1500, -- 1046
	height = 220, -- 1047
	depth = LANE_ROAD, -- 1048
	floors = {{y = 0, x0 = 0, x1 = 1500}}, -- 1049
	solids = { -- 1050
		{ -- 1051
			x = 0, -- 1051
			w = 50, -- 1051
			h = 160, -- 1051
			y = 0, -- 1051
			label = "棚口背影 0–50", -- 1051
			depth = LANE_ROAD, -- 1051
			art = "wall" -- 1051
		}, -- 1051
		{ -- 1052
			x = 300, -- 1052
			w = 24, -- 1052
			h = 64, -- 1052
			y = 0, -- 1052
			label = "棚架柱 300", -- 1052
			lanes = {"lower"}, -- 1052
			art = "cover_wood" -- 1052
		}, -- 1052
		{ -- 1053
			x = 300, -- 1053
			w = 600, -- 1053
			h = 8, -- 1053
			y = 64, -- 1053
			label = "棚架梁 300–900 · 高 64", -- 1053
			depth = {min = -44, max = -20}, -- 1053
			passable = true, -- 1053
			art = "cover_wood" -- 1053
		}, -- 1053
		{ -- 1054
			x = 640, -- 1054
			w = 60, -- 1054
			h = 32, -- 1054
			y = 0, -- 1054
			label = "倒粮袋 640 · 高 32", -- 1054
			lanes = {"lower"}, -- 1054
			art = "grain_sack", -- 1054
			id = "e2_grain_sacks" -- 1054
		}, -- 1054
		{ -- 1055
			x = 980, -- 1055
			w = 140, -- 1055
			h = 48, -- 1055
			y = 0, -- 1055
			label = "粮台 980–1120 · 高 48", -- 1055
			lanes = {"lower", "middle"}, -- 1055
			art = "cover_wood" -- 1055
		}, -- 1055
		{ -- 1056
			x = 1460, -- 1056
			w = 40, -- 1056
			h = 180, -- 1056
			y = 0, -- 1056
			label = "棚尾断墙 1460–1500 · 高 180", -- 1056
			depth = LANE_ROAD, -- 1056
			art = "wall" -- 1056
		} -- 1056
	}, -- 1056
	zones = {{ -- 1058
		x0 = 520, -- 1058
		x1 = 900, -- 1058
		y = 0, -- 1058
		h = 150, -- 1058
		tint = 1, -- 1058
		label = "取材 520–900" -- 1058
	}}, -- 1058
	arch = { -- 1059
		x0 = 0, -- 1059
		x1 = 0, -- 1059
		y = 0, -- 1059
		h = 0, -- 1059
		label = "" -- 1059
	}, -- 1059
	stairs = {{ -- 1060
		x0 = 780, -- 1060
		x1 = 900, -- 1060
		y0 = 0, -- 1060
		y1 = 64, -- 1060
		steps = 3, -- 1060
		label = "棚架斜梯 780–900", -- 1060
		lanes = {"lower", "middle"} -- 1060
	}}, -- 1060
	cart = NO_CART, -- 1061
	spawns = {{ -- 1062
		x = 700, -- 1063
		y = 0, -- 1063
		h = 84, -- 1063
		depth = 32, -- 1063
		label = "火器手 700 · 中档", -- 1063
		kind = "gunner", -- 1063
		drop = "ammo" -- 1063
	}, { -- 1063
		x = 1080, -- 1064
		y = 0, -- 1064
		h = 84, -- 1064
		depth = -28, -- 1064
		label = "火器手 1080 · 浅档", -- 1064
		kind = "gunner", -- 1064
		drop = "ammo" -- 1064
	}, { -- 1064
		x = 1200, -- 1065
		y = 0, -- 1065
		h = 84, -- 1065
		depth = 24, -- 1065
		label = "破障手 1200", -- 1065
		kind = "breaker", -- 1065
		drop = "wedge" -- 1065
	}}, -- 1065
	marks = {{x = 200, y = 0, kind = 3, label = "进棚 200"}, {x = 476, y = 0, kind = 3, label = "棚架下 476"}, {x = 900, y = 0, kind = 0, label = "棚架尽头 900"}, {x = 1400, y = 0, kind = 0, label = "粮棚出口 1400"}}, -- 1067
	dims = {{x0 = 300, x1 = 900, text = "棚架 600"}, {x0 = 980, x1 = 1120, text = "粮台 140"}}, -- 1073
	pickups = {{ -- 1077
		id = "e2_wood_a", -- 1078
		kind = "wood", -- 1078
		x = 380, -- 1078
		y = 0, -- 1078
		label = "木纹筹 · 棚下" -- 1078
	}, { -- 1078
		id = "e2_bell", -- 1079
		kind = "bell", -- 1079
		x = 560, -- 1079
		y = 0, -- 1079
		label = "铃纹筹 · 粮袋后" -- 1079
	}, { -- 1079
		id = "e2_wood_b", -- 1080
		kind = "wood", -- 1080
		x = 820, -- 1080
		y = 0, -- 1080
		label = "木纹筹 · 棚架后" -- 1080
	}}, -- 1080
	campaign = { -- 1082
		chapter = "O", -- 1082
		act = 2, -- 1082
		budget = 240, -- 1082
		goal = "reach_exit", -- 1082
		exitX = 1400, -- 1082
		next = "escort3", -- 1082
		checkpoint = 1, -- 1082
		reloadPuzzle = true -- 1082
	} -- 1082
} -- 1082
--- 第三段安全工台：放下小满，看材料与两张配方，改制、装备、离站再背起。
-- 工台前的薄掩体与两个靶位用于当场试射：灯纹穿掩体、铃纹同时惊起两个声源。
____exports.ESCORT3_ROOM = { -- 1089
	key = "escort3", -- 1090
	originX = 0, -- 1091
	name = "山腰工台 · 第三段改制", -- 1092
	caption = "放下小满 → 工台按 E 看配方 → 选一件改制装备 → 试射一枪 → 离站重新背起", -- 1093
	minX = 0, -- 1094
	maxX = 1200, -- 1095
	height = 220, -- 1096
	depth = LANE_ROAD, -- 1097
	floors = {{y = 0, x0 = 0, x1 = 1200}}, -- 1098
	solids = { -- 1099
		{ -- 1100
			x = 0, -- 1100
			w = 50, -- 1100
			h = 160, -- 1100
			y = 0, -- 1100
			label = "工台口背影 0–50", -- 1100
			depth = LANE_ROAD, -- 1100
			art = "wall" -- 1100
		}, -- 1100
		{ -- 1101
			x = 560, -- 1101
			w = 120, -- 1101
			h = 44, -- 1101
			y = 0, -- 1101
			label = "工台 560–680 · 高 44", -- 1101
			lanes = {"middle", "upper"}, -- 1101
			art = "cover_wood", -- 1101
			id = "e3_bench" -- 1101
		}, -- 1101
		{ -- 1102
			x = 720, -- 1102
			w = 48, -- 1102
			h = 52, -- 1102
			y = 0, -- 1102
			label = "试射薄掩体 720–768 · 高 52", -- 1102
			lanes = {"lower", "middle"}, -- 1102
			art = "cover_stone", -- 1102
			id = "e3_cover" -- 1102
		}, -- 1102
		{ -- 1103
			x = 1050, -- 1103
			w = 40, -- 1103
			h = 140, -- 1103
			y = 0, -- 1103
			label = "出站门柱 1050", -- 1103
			lanes = {"lower", "upper"}, -- 1103
			art = "gate_post" -- 1103
		}, -- 1103
		{ -- 1104
			x = 1170, -- 1104
			w = 30, -- 1104
			h = 180, -- 1104
			y = 0, -- 1104
			label = "出站断墙 1170–1200 · 高 180", -- 1104
			depth = LANE_ROAD, -- 1104
			art = "wall" -- 1104
		} -- 1104
	}, -- 1104
	zones = {{ -- 1106
		x0 = 560, -- 1106
		x1 = 960, -- 1106
		y = 0, -- 1106
		h = 120, -- 1106
		tint = 3, -- 1106
		label = "工台安全区 560–960" -- 1106
	}}, -- 1106
	arch = { -- 1107
		x0 = 0, -- 1107
		x1 = 0, -- 1107
		y = 0, -- 1107
		h = 0, -- 1107
		label = "" -- 1107
	}, -- 1107
	stairs = {}, -- 1108
	cart = NO_CART, -- 1109
	spawns = {{ -- 1110
		x = 820, -- 1111
		y = 0, -- 1111
		h = 84, -- 1111
		depth = 16, -- 1111
		label = "试射靶一 820", -- 1111
		kind = "target" -- 1111
	}, { -- 1111
		x = 940, -- 1112
		y = 0, -- 1112
		h = 84, -- 1112
		depth = -16, -- 1112
		label = "试射靶二 940", -- 1112
		kind = "target" -- 1112
	}}, -- 1112
	marks = {{x = 300, y = 0, kind = 0, label = "制前检查点 300"}, {x = 640, y = 0, kind = 3, label = "工台 640"}, {x = 960, y = 0, kind = 0, label = "制后检查点 960"}, {x = 1150, y = 0, kind = 0, label = "出站 1150"}}, -- 1114
	dims = {{x0 = 560, x1 = 680, text = "工台 120"}, {x0 = 720, x1 = 768, text = "掩体 48"}}, -- 1120
	campaign = { -- 1124
		chapter = "O", -- 1124
		act = 3, -- 1124
		budget = 240, -- 1124
		goal = "reach_exit", -- 1124
		exitX = 1125, -- 1124
		next = "escort4", -- 1124
		checkpoint = 1, -- 1124
		reloadPuzzle = true -- 1124
	} -- 1124
} -- 1124
--- 第四段山道：边走边换弹的窄道，塌方与追兵逼玩家在换弹与脱身之间选。
____exports.ESCORT4_ROOM = { -- 1130
	key = "escort4", -- 1131
	originX = 0, -- 1132
	name = "山道 · 第四段脱身", -- 1133
	caption = "窄道上两个火器手与一个破障手；换弹时世界会慢下来，也可以滚身脱出", -- 1134
	minX = 0, -- 1135
	maxX = 1400, -- 1136
	height = 240, -- 1137
	depth = LANE_ROAD, -- 1138
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1139
	solids = { -- 1140
		{ -- 1141
			x = 0, -- 1141
			w = 50, -- 1141
			h = 170, -- 1141
			y = 0, -- 1141
			label = "山道口 0–50", -- 1141
			depth = LANE_ROAD, -- 1141
			art = "wall" -- 1141
		}, -- 1141
		{ -- 1142
			x = 380, -- 1142
			w = 80, -- 1142
			h = 40, -- 1142
			y = 0, -- 1142
			label = "塌方 380–460 · 高 40", -- 1142
			lanes = {"lower", "middle"}, -- 1142
			art = "cover_stone", -- 1142
			id = "e4_fall" -- 1142
		}, -- 1142
		{ -- 1143
			x = 680, -- 1143
			w = 24, -- 1143
			h = 50, -- 1143
			y = 0, -- 1143
			label = "薄木护板 680 · 高 50", -- 1143
			lanes = {"upper"}, -- 1143
			art = "cover_wood", -- 1143
			id = "e4_wood", -- 1143
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 1143
		}, -- 1143
		{ -- 1144
			x = 900, -- 1144
			w = 60, -- 1144
			h = 36, -- 1144
			y = 0, -- 1144
			label = "断口 900–960 · 高 36（可跳）", -- 1144
			lanes = {"lower", "middle"}, -- 1144
			art = "cover_stone" -- 1144
		}, -- 1144
		{ -- 1145
			x = 1120, -- 1145
			w = 40, -- 1145
			h = 32, -- 1145
			y = 0, -- 1145
			label = "倒石 1120 · 高 32", -- 1145
			lanes = {"lower"}, -- 1145
			art = "cover_stone" -- 1145
		}, -- 1145
		{ -- 1146
			x = 1350, -- 1146
			w = 50, -- 1146
			h = 200, -- 1146
			y = 0, -- 1146
			label = "山道尾壁 1350–1400 · 高 200", -- 1146
			depth = LANE_ROAD, -- 1146
			art = "wall" -- 1146
		} -- 1146
	}, -- 1146
	zones = {{ -- 1148
		x0 = 500, -- 1148
		x1 = 900, -- 1148
		y = 0, -- 1148
		h = 160, -- 1148
		tint = 2, -- 1148
		label = "窄道 500–900" -- 1148
	}}, -- 1148
	arch = { -- 1149
		x0 = 0, -- 1149
		x1 = 0, -- 1149
		y = 0, -- 1149
		h = 0, -- 1149
		label = "" -- 1149
	}, -- 1149
	stairs = {}, -- 1150
	cart = NO_CART, -- 1151
	spawns = {{ -- 1152
		x = 620, -- 1153
		y = 0, -- 1153
		h = 84, -- 1153
		depth = 32, -- 1153
		label = "火器手 620 · 中档", -- 1153
		kind = "gunner", -- 1153
		drop = "ammo" -- 1153
	}, { -- 1153
		x = 840, -- 1154
		y = 0, -- 1154
		h = 84, -- 1154
		depth = -28, -- 1154
		label = "火器手 840 · 浅档", -- 1154
		kind = "gunner", -- 1154
		drop = "ammo" -- 1154
	}, { -- 1154
		x = 1060, -- 1155
		y = 0, -- 1155
		h = 84, -- 1155
		depth = 24, -- 1155
		label = "破障手 1060", -- 1155
		kind = "breaker", -- 1155
		drop = "wedge" -- 1155
	}}, -- 1155
	marks = {{x = 200, y = 0, kind = 3, label = "进山道 200"}, {x = 476, y = 0, kind = 3, label = "塌方后 476"}, {x = 960, y = 0, kind = 0, label = "断口 960"}, {x = 1300, y = 0, kind = 0, label = "山道出口 1300"}}, -- 1157
	dims = {{x0 = 380, x1 = 460, text = "塌方 80"}, {x0 = 900, x1 = 960, text = "断口 60"}}, -- 1163
	campaign = { -- 1167
		chapter = "O", -- 1167
		act = 4, -- 1167
		budget = 240, -- 1167
		goal = "reach_exit", -- 1167
		exitX = 1300, -- 1167
		next = "escort5", -- 1167
		checkpoint = 1, -- 1167
		reloadPuzzle = true -- 1167
	} -- 1167
} -- 1167
--- 第五段山道：带着自己改制的武器走到塔门；出口直接接北塔。
____exports.ESCORT5_ROOM = { -- 1173
	key = "escort5", -- 1174
	originX = 0, -- 1175
	name = "塔前山道 · 第五段", -- 1176
	caption = "最后一段：带自己的武器走到塔门，走到 1320 就进北塔", -- 1177
	minX = 0, -- 1178
	maxX = 1400, -- 1179
	height = 240, -- 1180
	depth = LANE_ROAD, -- 1181
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1182
	solids = { -- 1183
		{ -- 1184
			x = 0, -- 1184
			w = 50, -- 1184
			h = 170, -- 1184
			y = 0, -- 1184
			label = "山道口 0–50", -- 1184
			depth = LANE_ROAD, -- 1184
			art = "wall" -- 1184
		}, -- 1184
		{ -- 1185
			x = 320, -- 1185
			w = 96, -- 1185
			h = 44, -- 1185
			y = 0, -- 1185
			label = "石阶塌墙 320–416 · 高 44", -- 1185
			lanes = {"lower", "middle"}, -- 1185
			art = "cover_stone", -- 1185
			id = "e5_wall" -- 1185
		}, -- 1185
		{ -- 1186
			x = 700, -- 1186
			w = 160, -- 1186
			h = 36, -- 1186
			y = 0, -- 1186
			label = "石台 700–860 · 高 36（可跳）", -- 1186
			lanes = {"lower"}, -- 1186
			art = "cover_wood" -- 1186
		}, -- 1186
		{ -- 1187
			x = 1050, -- 1187
			w = 40, -- 1187
			h = 140, -- 1187
			y = 0, -- 1187
			label = "塔前门柱 1050", -- 1187
			lanes = {"lower", "upper"}, -- 1187
			art = "gate_post" -- 1187
		}, -- 1187
		{ -- 1188
			x = 1370, -- 1188
			w = 30, -- 1188
			h = 200, -- 1188
			y = 0, -- 1188
			label = "塔前壁 1370–1400 · 高 200", -- 1188
			depth = LANE_ROAD, -- 1188
			art = "wall" -- 1188
		} -- 1188
	}, -- 1188
	zones = {{ -- 1190
		x0 = 600, -- 1190
		x1 = 960, -- 1190
		y = 0, -- 1190
		h = 160, -- 1190
		tint = 4, -- 1190
		label = "塔前 600–960" -- 1190
	}}, -- 1190
	arch = { -- 1191
		x0 = 0, -- 1191
		x1 = 0, -- 1191
		y = 0, -- 1191
		h = 0, -- 1191
		label = "" -- 1191
	}, -- 1191
	stairs = {{ -- 1192
		x0 = 860, -- 1192
		x1 = 980, -- 1192
		y0 = 0, -- 1192
		y1 = 40, -- 1192
		steps = 3, -- 1192
		label = "石台斜走 860–980", -- 1192
		lanes = {"lower", "middle"} -- 1192
	}}, -- 1192
	cart = NO_CART, -- 1193
	spawns = {{ -- 1194
		x = 560, -- 1195
		y = 0, -- 1195
		h = 84, -- 1195
		depth = 32, -- 1195
		label = "火器手 560 · 中档", -- 1195
		kind = "gunner", -- 1195
		drop = "ammo" -- 1195
	}, { -- 1195
		x = 780, -- 1196
		y = 0, -- 1196
		h = 84, -- 1196
		depth = -28, -- 1196
		label = "火器手 780 · 浅档", -- 1196
		kind = "gunner", -- 1196
		drop = "ammo" -- 1196
	}, { -- 1196
		x = 980, -- 1197
		y = 0, -- 1197
		h = 84, -- 1197
		depth = 24, -- 1197
		label = "持盾手 980", -- 1197
		kind = "shield", -- 1197
		drop = "shield" -- 1197
	}}, -- 1197
	marks = {{x = 200, y = 0, kind = 3, label = "进塔前 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 960, y = 0, kind = 0, label = "塔前 960"}, {x = 1320, y = 0, kind = 0, label = "塔门 1320"}}, -- 1199
	dims = {{x0 = 320, x1 = 416, text = "塌墙 96"}, {x0 = 700, x1 = 860, text = "石台 160"}}, -- 1205
	campaign = { -- 1209
		chapter = "O", -- 1209
		act = 5, -- 1209
		budget = 240, -- 1209
		goal = "reach_exit", -- 1209
		exitX = 1320, -- 1209
		next = "tower", -- 1209
		checkpoint = 1, -- 1209
		reloadPuzzle = true -- 1209
	} -- 1209
} -- 1209
--- 男主线五段护送（escort1 / escort2 / escort4 / escort5）的种子驱动遭遇变体池：
-- - 变体 0 与房间默认 spawns 完全一致（兼容基准回放与调试夹具）；
-- - 变体 1 / 变体 2 在正式与章节男主线按 (seed, attempt, roomKey) 确定性切换敌兵编组与掉落，
--   让每轮护送与倒地重开具备真正的局内战术变化。
____exports.ESCORT_VARIANTS = {escort1 = {____exports.ESCORT1_ROOM.spawns, {{ -- 1218
	x = 760, -- 1222
	y = 0, -- 1222
	h = 84, -- 1222
	depth = 28, -- 1222
	label = "火器手 760 · 上档", -- 1222
	kind = "gunner", -- 1222
	drop = "ammo" -- 1222
}, { -- 1222
	x = 940, -- 1223
	y = 0, -- 1223
	h = 84, -- 1223
	depth = 0, -- 1223
	label = "破障手 940 · 中档", -- 1223
	kind = "breaker", -- 1223
	drop = "wedge" -- 1223
}, { -- 1223
	x = 1140, -- 1224
	y = 0, -- 1224
	h = 84, -- 1224
	depth = -24, -- 1224
	label = "火器手 1140 · 浅档", -- 1224
	kind = "gunner", -- 1224
	drop = "ammo" -- 1224
}, { -- 1224
	x = 1260, -- 1225
	y = 0, -- 1225
	h = 84, -- 1225
	depth = 24, -- 1225
	label = "破障手 1260 · 上档", -- 1225
	kind = "breaker", -- 1225
	drop = "wedge" -- 1225
}}, {{ -- 1225
	x = 800, -- 1228
	y = 0, -- 1228
	h = 84, -- 1228
	depth = 0, -- 1228
	label = "持盾手 800 · 中档", -- 1228
	kind = "shield", -- 1228
	drop = "shield" -- 1228
}, { -- 1228
	x = 1020, -- 1229
	y = 0, -- 1229
	h = 84, -- 1229
	depth = 32, -- 1229
	label = "火器手 1020 · 上档", -- 1229
	kind = "gunner", -- 1229
	drop = "ammo" -- 1229
}, { -- 1229
	x = 1180, -- 1230
	y = 0, -- 1230
	h = 84, -- 1230
	depth = -28, -- 1230
	label = "火器手 1180 · 浅档", -- 1230
	kind = "gunner", -- 1230
	drop = "ammo" -- 1230
}}}, escort2 = {____exports.ESCORT2_ROOM.spawns, {{ -- 1230
	x = 680, -- 1236
	y = 0, -- 1236
	h = 84, -- 1236
	depth = -24, -- 1236
	label = "破障手 680 · 浅档", -- 1236
	kind = "breaker", -- 1236
	drop = "wedge" -- 1236
}, { -- 1236
	x = 920, -- 1237
	y = 0, -- 1237
	h = 84, -- 1237
	depth = 32, -- 1237
	label = "火器手 920 · 上档", -- 1237
	kind = "gunner", -- 1237
	drop = "ammo" -- 1237
}, { -- 1237
	x = 1140, -- 1238
	y = 0, -- 1238
	h = 84, -- 1238
	depth = 20, -- 1238
	label = "破障手 1140 · 上档", -- 1238
	kind = "breaker", -- 1238
	drop = "wedge" -- 1238
}, { -- 1238
	x = 1260, -- 1239
	y = 0, -- 1239
	h = 84, -- 1239
	depth = -20, -- 1239
	label = "火器手 1260 · 浅档", -- 1239
	kind = "gunner", -- 1239
	drop = "ammo" -- 1239
}}, {{ -- 1239
	x = 640, -- 1242
	y = 0, -- 1242
	h = 84, -- 1242
	depth = 32, -- 1242
	label = "火器手 640 · 上档", -- 1242
	kind = "gunner", -- 1242
	drop = "ammo" -- 1242
}, { -- 1242
	x = 880, -- 1243
	y = 0, -- 1243
	h = 84, -- 1243
	depth = 0, -- 1243
	label = "持盾手 880 · 中档", -- 1243
	kind = "shield", -- 1243
	drop = "shield" -- 1243
}, { -- 1243
	x = 1140, -- 1244
	y = 0, -- 1244
	h = 84, -- 1244
	depth = -28, -- 1244
	label = "火器手 1140 · 浅档", -- 1244
	kind = "gunner", -- 1244
	drop = "ammo" -- 1244
}}}, escort4 = {____exports.ESCORT4_ROOM.spawns, {{ -- 1244
	x = 580, -- 1250
	y = 0, -- 1250
	h = 84, -- 1250
	depth = -24, -- 1250
	label = "火器手 580 · 浅档", -- 1250
	kind = "gunner", -- 1250
	drop = "ammo" -- 1250
}, { -- 1250
	x = 780, -- 1251
	y = 0, -- 1251
	h = 84, -- 1251
	depth = 16, -- 1251
	label = "破障手 780 · 中档", -- 1251
	kind = "breaker", -- 1251
	drop = "wedge" -- 1251
}, { -- 1251
	x = 980, -- 1252
	y = 0, -- 1252
	h = 84, -- 1252
	depth = -16, -- 1252
	label = "持盾手 980 · 浅档", -- 1252
	kind = "shield", -- 1252
	drop = "shield" -- 1252
}, { -- 1252
	x = 1140, -- 1253
	y = 0, -- 1253
	h = 84, -- 1253
	depth = 28, -- 1253
	label = "火器手 1140 · 上档", -- 1253
	kind = "gunner", -- 1253
	drop = "ammo" -- 1253
}}, {{ -- 1253
	x = 640, -- 1256
	y = 0, -- 1256
	h = 84, -- 1256
	depth = 16, -- 1256
	label = "持盾手 640 · 中档", -- 1256
	kind = "shield", -- 1256
	drop = "shield" -- 1256
}, { -- 1256
	x = 820, -- 1257
	y = 0, -- 1257
	h = 84, -- 1257
	depth = -28, -- 1257
	label = "火器手 820 · 浅档", -- 1257
	kind = "gunner", -- 1257
	drop = "ammo" -- 1257
}, { -- 1257
	x = 1020, -- 1258
	y = 0, -- 1258
	h = 84, -- 1258
	depth = 0, -- 1258
	label = "破障手 1020 · 中档", -- 1258
	kind = "breaker", -- 1258
	drop = "wedge" -- 1258
}, { -- 1258
	x = 1180, -- 1259
	y = 0, -- 1259
	h = 84, -- 1259
	depth = 28, -- 1259
	label = "火器手 1180 · 上档", -- 1259
	kind = "gunner", -- 1259
	drop = "ammo" -- 1259
}}}, escort5 = {____exports.ESCORT5_ROOM.spawns, {{ -- 1259
	x = 520, -- 1265
	y = 0, -- 1265
	h = 84, -- 1265
	depth = -24, -- 1265
	label = "火器手 520 · 浅档", -- 1265
	kind = "gunner", -- 1265
	drop = "ammo" -- 1265
}, { -- 1265
	x = 740, -- 1266
	y = 0, -- 1266
	h = 84, -- 1266
	depth = 16, -- 1266
	label = "持盾手 740 · 中档", -- 1266
	kind = "shield", -- 1266
	drop = "shield" -- 1266
}, { -- 1266
	x = 920, -- 1267
	y = 0, -- 1267
	h = 84, -- 1267
	depth = -20, -- 1267
	label = "破障手 920 · 浅档", -- 1267
	kind = "breaker", -- 1267
	drop = "wedge" -- 1267
}, { -- 1267
	x = 1100, -- 1268
	y = 0, -- 1268
	h = 84, -- 1268
	depth = 28, -- 1268
	label = "火器手 1100 · 上档", -- 1268
	kind = "gunner", -- 1268
	drop = "ammo" -- 1268
}}, {{ -- 1268
	x = 580, -- 1271
	y = 0, -- 1271
	h = 84, -- 1271
	depth = 0, -- 1271
	label = "持盾手 580 · 中档", -- 1271
	kind = "shield", -- 1271
	drop = "shield" -- 1271
}, { -- 1271
	x = 760, -- 1272
	y = 0, -- 1272
	h = 84, -- 1272
	depth = 32, -- 1272
	label = "火器手 760 · 上档", -- 1272
	kind = "gunner", -- 1272
	drop = "ammo" -- 1272
}, { -- 1272
	x = 940, -- 1273
	y = 0, -- 1273
	h = 84, -- 1273
	depth = -28, -- 1273
	label = "火器手 940 · 浅档", -- 1273
	kind = "gunner", -- 1273
	drop = "ammo" -- 1273
}, { -- 1273
	x = 1100, -- 1274
	y = 0, -- 1274
	h = 84, -- 1274
	depth = 16, -- 1274
	label = "持盾手 1100 · 中档", -- 1274
	kind = "shield", -- 1274
	drop = "shield" -- 1274
}}}} -- 1274
--- S1 十字街：同一个街口先教单方向火器，再让破障手从街角压近。
-- 外檐线与布行线都从这里的出口分叉；井背是退回点，窗台是可选的翻窗捷径。
____exports.S1_CROSSROAD = { -- 1283
	key = "s1-crossroad", -- 1284
	name = "S1 · 十字街", -- 1285
	caption = "井背 → 摊后窄道 → 观察转角 → 街角压近者。薄木挡与窗台分别通向 S2 的两条线。", -- 1286
	originX = 0, -- 1287
	minX = 0, -- 1288
	maxX = 1600, -- 1289
	height = 220, -- 1290
	depth = LANE_ROAD, -- 1291
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 1292
	solids = { -- 1293
		{ -- 1294
			x = 180, -- 1294
			w = 88, -- 1294
			h = 56, -- 1294
			y = 0, -- 1294
			label = "井背 180–268 · 高 56", -- 1294
			lanes = {"lower"}, -- 1294
			art = "cover_stone", -- 1294
			id = "s1_well" -- 1294
		}, -- 1294
		{ -- 1295
			x = 360, -- 1295
			w = 160, -- 1295
			h = 44, -- 1295
			y = 0, -- 1295
			label = "摊后柜台 360–520 · 高 44", -- 1295
			lanes = {"lower", "middle"}, -- 1295
			art = "cover_wood" -- 1295
		}, -- 1295
		{ -- 1296
			x = 620, -- 1296
			w = 44, -- 1296
			h = 24, -- 1296
			y = 0, -- 1296
			label = "观察转角石基 620–664 · 高 24", -- 1296
			lanes = {"lower"}, -- 1296
			art = "cover_stone" -- 1296
		}, -- 1296
		{ -- 1297
			x = 1130, -- 1297
			w = 20, -- 1297
			h = 120, -- 1297
			y = 0, -- 1297
			label = "窗柱左", -- 1297
			lanes = {"upper"}, -- 1297
			art = "wall" -- 1297
		}, -- 1297
		{ -- 1298
			x = 1150, -- 1298
			w = 80, -- 1298
			h = 44, -- 1298
			y = 0, -- 1298
			label = "窗台 1150–1230 · 高 44", -- 1298
			lanes = {"upper"}, -- 1298
			art = "cover_wood" -- 1298
		}, -- 1298
		{ -- 1299
			x = 1230, -- 1299
			w = 20, -- 1299
			h = 120, -- 1299
			y = 0, -- 1299
			label = "窗柱右", -- 1299
			lanes = {"upper"}, -- 1299
			art = "wall" -- 1299
		}, -- 1299
		{ -- 1300
			x = 1460, -- 1300
			w = 40, -- 1300
			h = 140, -- 1300
			y = 0, -- 1300
			label = "街尾门柱", -- 1300
			lanes = {"lower", "upper"}, -- 1300
			art = "gate_post" -- 1300
		} -- 1300
	}, -- 1300
	zones = {{ -- 1302
		x0 = 700, -- 1302
		x1 = 960, -- 1302
		y = 0, -- 1302
		h = 150, -- 1302
		tint = 1, -- 1302
		label = "街角交火 700–960" -- 1302
	}}, -- 1302
	arch = { -- 1303
		x0 = 0, -- 1303
		x1 = 0, -- 1303
		y = 0, -- 1303
		h = 0, -- 1303
		label = "" -- 1303
	}, -- 1303
	stairs = {{ -- 1304
		x0 = 900, -- 1304
		x1 = 1040, -- 1304
		y0 = 0, -- 1304
		y1 = 40, -- 1304
		steps = 4, -- 1304
		label = "石基斜走 900–1040 · 高 40", -- 1304
		lanes = {"lower", "middle"} -- 1304
	}}, -- 1304
	cart = NO_CART, -- 1305
	spawns = {{ -- 1306
		x = 760, -- 1307
		y = 0, -- 1307
		h = 84, -- 1307
		depth = 32, -- 1307
		label = "单方向火器手 760", -- 1307
		kind = "gunner", -- 1307
		drop = "ammo" -- 1307
	}, { -- 1307
		x = 880, -- 1308
		y = 0, -- 1308
		h = 84, -- 1308
		label = "街角压近者 880", -- 1308
		kind = "breaker", -- 1308
		drop = "wedge" -- 1308
	}}, -- 1308
	marks = {{x = 220, y = 0, kind = 1, label = "井背安全点 220"}, {x = 640, y = 0, kind = 0, label = "观察转角 640"}, {x = 1190, y = 0, kind = 0, label = "窗台捷径 1190"}, {x = 1500, y = 0, kind = 0, label = "出口 1500"}}, -- 1310
	dims = {{x0 = 180, x1 = 268, text = "井 88"}, {x0 = 360, x1 = 520, text = "柜台 160"}, {x0 = 900, x1 = 1040, text = "石基 140"}}, -- 1316
	companion = {waitX = 220, waitDepth = -32, joinX = 900}, -- 1321
	campaign = { -- 1322
		chapter = "S", -- 1322
		act = 1, -- 1322
		budget = 210, -- 1322
		goal = "reach_exit", -- 1322
		next = "s2-drygoods", -- 1322
		exitX = 1500, -- 1322
		checkpoint = 1 -- 1322
	} -- 1322
} -- 1322
--- S2 布行与外檐：近檐柱下短跨、可碎摊挡与转角装卸面是一条线；
-- 从染布架侧面进布行、绕柜到窗板背后放板、后仓折回是另一条线。两条线同通牌楼。
____exports.S2_DRYGOODS = { -- 1329
	key = "s2-drygoods", -- 1330
	name = "S2 · 布行与外檐", -- 1331
	caption = "近檐：檐柱短跨、薄木摊挡、装卸面。远帘：染布架入内、绕柜、放窗板、后仓折回。两路同通牌楼。", -- 1332
	originX = 1600, -- 1333
	minX = 0, -- 1334
	maxX = 1800, -- 1335
	height = 230, -- 1336
	depth = LANE_ROAD, -- 1337
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1338
	pickups = {{ -- 1339
		id = "s2_scrap_1", -- 1340
		kind = "scrap", -- 1340
		x = 520, -- 1340
		y = 0, -- 1340
		depth = 0, -- 1340
		label = "废木料 · 薄木摊挡脚下" -- 1340
	}, { -- 1340
		id = "s2_scrap_2", -- 1341
		kind = "scrap", -- 1341
		x = 760, -- 1341
		y = 0, -- 1341
		depth = 0, -- 1341
		label = "废木料 · 装卸面旁" -- 1341
	}}, -- 1341
	solids = { -- 1343
		{ -- 1344
			x = 100, -- 1344
			w = 24, -- 1344
			h = 130, -- 1344
			y = 0, -- 1344
			label = "檐柱 100", -- 1344
			lanes = {"middle"}, -- 1344
			art = "cover_wood" -- 1344
		}, -- 1344
		{ -- 1345
			x = 240, -- 1345
			w = 24, -- 1345
			h = 130, -- 1345
			y = 0, -- 1345
			label = "檐柱 240", -- 1345
			lanes = {"middle"}, -- 1345
			art = "cover_wood" -- 1345
		}, -- 1345
		{ -- 1346
			x = 460, -- 1347
			w = 100, -- 1347
			h = 48, -- 1347
			y = 0, -- 1347
			label = "薄木摊挡 460–560 · 高 48", -- 1347
			lanes = {"middle", "upper"}, -- 1347
			art = "thin_wood", -- 1348
			id = "s2_wood", -- 1348
			breakable = {kind = "thin_wood", hp = 2, wedgeHp = 1} -- 1348
		}, -- 1348
		{ -- 1350
			x = 560, -- 1350
			w = 36, -- 1350
			h = 130, -- 1350
			y = 0, -- 1350
			label = "永久石柱 560–596", -- 1350
			lanes = {"upper"}, -- 1350
			art = "cover_stone" -- 1350
		}, -- 1350
		{ -- 1351
			x = 700, -- 1351
			w = 120, -- 1351
			h = 32, -- 1351
			y = 0, -- 1351
			label = "转角装卸面 700–820 · 高 32", -- 1351
			lanes = {"middle"}, -- 1351
			art = "cover_stone" -- 1351
		}, -- 1351
		{ -- 1352
			x = 340, -- 1352
			w = 120, -- 1352
			h = 44, -- 1352
			y = 0, -- 1352
			label = "布行柜台 340–460 · 高 44", -- 1352
			lanes = {"upper"}, -- 1352
			art = "cover_wood" -- 1352
		}, -- 1352
		{ -- 1353
			x = 600, -- 1354
			w = 80, -- 1354
			h = 72, -- 1354
			y = 0, -- 1354
			label = "窗板背后 600–680", -- 1354
			lanes = {"upper"}, -- 1354
			art = "board", -- 1355
			id = "s2_board", -- 1355
			interact = {kind = "open_board", reach = 46} -- 1355
		}, -- 1355
		{ -- 1357
			x = 600, -- 1358
			w = 80, -- 1358
			h = 40, -- 1358
			y = 0, -- 1358
			label = "放下的窗板 600–680", -- 1358
			lanes = {"lower"}, -- 1358
			art = "board", -- 1359
			id = "s2_board_cover", -- 1359
			soft = true, -- 1359
			hidden = true -- 1359
		}, -- 1359
		{ -- 1361
			x = 1560, -- 1361
			w = 30, -- 1361
			h = 150, -- 1361
			y = 0, -- 1361
			label = "牌楼左柱", -- 1361
			lanes = {"lower", "upper"}, -- 1361
			art = "gate_post" -- 1361
		}, -- 1361
		{ -- 1362
			x = 1700, -- 1362
			w = 30, -- 1362
			h = 150, -- 1362
			y = 0, -- 1362
			label = "牌楼右柱", -- 1362
			lanes = {"lower", "upper"}, -- 1362
			art = "gate_post" -- 1362
		} -- 1362
	}, -- 1362
	zones = {{ -- 1364
		x0 = 640, -- 1364
		x1 = 1300, -- 1364
		y = 0, -- 1364
		h = 150, -- 1364
		tint = 1, -- 1364
		label = "转角装卸面交火 700–1200" -- 1364
	}}, -- 1364
	arch = { -- 1365
		x0 = 0, -- 1365
		x1 = 0, -- 1365
		y = 0, -- 1365
		h = 0, -- 1365
		label = "" -- 1365
	}, -- 1365
	stairs = {}, -- 1366
	cart = NO_CART, -- 1367
	spawns = {{ -- 1368
		x = 940, -- 1369
		y = 0, -- 1369
		h = 84, -- 1369
		depth = 0, -- 1369
		label = "持盾手 940", -- 1369
		kind = "shield", -- 1369
		shieldHp = 2, -- 1369
		drop = "shield" -- 1369
	}, { -- 1369
		x = 1060, -- 1370
		y = 0, -- 1370
		h = 84, -- 1370
		depth = 32, -- 1370
		label = "远侧火器手 1060", -- 1370
		kind = "gunner", -- 1370
		drop = "ammo" -- 1370
	}, { -- 1370
		x = 1140, -- 1371
		y = 0, -- 1371
		h = 84, -- 1371
		depth = 0, -- 1371
		label = "破障手 1140", -- 1371
		kind = "breaker", -- 1371
		drop = "wedge" -- 1371
	}}, -- 1371
	marks = {{x = 640, y = 0, kind = 1, label = "窗板后等待位 640"}, {x = 900, y = 0, kind = 0, label = "后仓汇合口 900"}, {x = 1740, y = 0, kind = 0, label = "牌楼出口 1740"}}, -- 1373
	dims = {{x0 = 100, x1 = 124, text = "檐柱 24"}, {x0 = 460, x1 = 560, text = "摊挡 100"}, {x0 = 700, x1 = 820, text = "装卸面 120"}}, -- 1378
	companion = {waitX = 640, waitDepth = 32, joinX = 900, followAfter = "open_board"}, -- 1383
	campaign = { -- 1384
		chapter = "S", -- 1384
		act = 2, -- 1384
		budget = 390, -- 1384
		goal = "reach_exit", -- 1384
		next = "s3-archway", -- 1384
		exitX = 1740, -- 1384
		checkpoint = 2 -- 1384
	} -- 1384
} -- 1384
--- S3 牌楼后巷：外檐线从低处进、布行线从高处进，两条入口在墙脚汇合。
-- 装卸坡可先上去看同一堆粮袋的敌位，再退半层接小满；也可以沿墙脚直接绕。
____exports.S3_ARCHWAY = { -- 1391
	key = "s3-archway", -- 1392
	name = "S3 · 牌楼后巷", -- 1393
	caption = "两高度入口看同一粮袋。登装卸坡看敌位再退半层接人，或沿墙脚绕走；候检门前两人停。", -- 1394
	originX = 3400, -- 1395
	minX = 0, -- 1396
	maxX = 1400, -- 1397
	height = 230, -- 1398
	depth = LANE_ROAD, -- 1399
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1400
	solids = { -- 1401
		{ -- 1402
			x = 0, -- 1402
			w = 180, -- 1402
			h = 32, -- 1402
			y = 0, -- 1402
			label = "高处进口台 0–180 · 高 32", -- 1402
			lanes = {"upper"}, -- 1402
			art = "cover_stone" -- 1402
		}, -- 1402
		{ -- 1403
			x = 380, -- 1403
			w = 140, -- 1403
			h = 64, -- 1403
			y = 0, -- 1403
			label = "装卸石台 380–520 · 高 64", -- 1403
			lanes = {"upper"}, -- 1403
			art = "cover_stone" -- 1403
		}, -- 1403
		{ -- 1404
			x = 560, -- 1404
			w = 160, -- 1404
			h = 48, -- 1404
			y = 0, -- 1404
			label = "粮袋堆 560–720 · 高 48", -- 1404
			lanes = {"lower", "middle"}, -- 1404
			art = "grain_sack" -- 1404
		}, -- 1404
		{ -- 1405
			x = 1260, -- 1405
			w = 30, -- 1405
			h = 140, -- 1405
			y = 0, -- 1405
			label = "候检门左柱", -- 1405
			lanes = {"lower", "upper"}, -- 1405
			art = "gate_post" -- 1405
		}, -- 1405
		{ -- 1406
			x = 1330, -- 1406
			w = 30, -- 1406
			h = 140, -- 1406
			y = 0, -- 1406
			label = "候检门右柱", -- 1406
			lanes = {"lower", "upper"}, -- 1406
			art = "gate_post" -- 1406
		} -- 1406
	}, -- 1406
	zones = {{ -- 1408
		x0 = 780, -- 1408
		x1 = 1060, -- 1408
		y = 0, -- 1408
		h = 150, -- 1408
		tint = 1, -- 1408
		label = "后巷交火 780–1060" -- 1408
	}}, -- 1408
	arch = { -- 1409
		x0 = 0, -- 1409
		x1 = 0, -- 1409
		y = 0, -- 1409
		h = 0, -- 1409
		label = "" -- 1409
	}, -- 1409
	stairs = {{ -- 1410
		x0 = 140, -- 1411
		x1 = 200, -- 1411
		y0 = 0, -- 1411
		y1 = 32, -- 1411
		steps = 3, -- 1411
		label = "进口台阶", -- 1411
		lanes = {"upper"} -- 1411
	}, { -- 1411
		x0 = 260, -- 1412
		x1 = 380, -- 1412
		y0 = 0, -- 1412
		y1 = 64, -- 1412
		steps = 4, -- 1412
		label = "装卸坡 260–380 · 高 64", -- 1412
		lanes = {"upper"} -- 1412
	}}, -- 1412
	cart = NO_CART, -- 1414
	spawns = {{ -- 1415
		x = 860, -- 1416
		y = 0, -- 1416
		h = 84, -- 1416
		depth = 32, -- 1416
		label = "高处火器手 860", -- 1416
		kind = "gunner", -- 1416
		drop = "ammo" -- 1416
	}, { -- 1416
		x = 980, -- 1417
		y = 0, -- 1417
		h = 84, -- 1417
		depth = 0, -- 1417
		label = "墙脚火器手 980", -- 1417
		kind = "gunner", -- 1417
		drop = "ammo" -- 1417
	}}, -- 1417
	marks = {{x = 440, y = 0, kind = 0, label = "装卸坡观察位 440"}, {x = 620, y = 0, kind = 1, label = "粮袋后安全点 620"}, {x = 1300, y = 0, kind = 0, label = "候检门前 1300"}}, -- 1419
	dims = {{x0 = 260, x1 = 380, text = "装卸坡 120"}, {x0 = 560, x1 = 720, text = "粮袋 160"}}, -- 1424
	companion = {waitX = 620, waitDepth = 0, joinX = 1240}, -- 1425
	campaign = { -- 1426
		chapter = "S", -- 1426
		act = 3, -- 1426
		budget = 180, -- 1426
		goal = "reach_exit", -- 1426
		next = "c1-yard", -- 1426
		exitX = 1320, -- 1426
		checkpoint = 3 -- 1426
	} -- 1426
} -- 1426
--- C1 候检院：侧门横闩在门背，粮棚可见但被队栏、查验台与棚柱交错挡住。
-- 绕缺口进栏，截断压近者或穿查验台后到棚口；正面看门，转到背面才抬得动闩。
____exports.C1_YARD = { -- 1433
	key = "c1-yard", -- 1434
	name = "C1 · 候检院", -- 1435
	caption = "队栏与查验台把粮棚切成几段。绕缺口进栏，压近者会截断通路；侧门横闩要转到门背才抬得动。", -- 1436
	originX = 4800, -- 1437
	minX = 0, -- 1438
	maxX = 1900, -- 1439
	height = 240, -- 1440
	depth = LANE_ROAD, -- 1441
	floors = {{y = 0, x0 = 0, x1 = 1900}}, -- 1442
	solids = { -- 1443
		{ -- 1444
			x = 280, -- 1444
			w = 340, -- 1444
			h = 28, -- 1444
			y = 0, -- 1444
			label = "候检队栏 280–620 · 高 28", -- 1444
			lanes = {"lower", "middle"}, -- 1444
			art = "fence" -- 1444
		}, -- 1444
		{ -- 1445
			x = 820, -- 1445
			w = 180, -- 1445
			h = 44, -- 1445
			y = 0, -- 1445
			label = "查验台 820–1000 · 高 44", -- 1445
			lanes = {"lower", "middle"}, -- 1445
			art = "cover_wood" -- 1445
		}, -- 1445
		{ -- 1446
			x = 1100, -- 1446
			w = 40, -- 1446
			h = 150, -- 1446
			y = 0, -- 1446
			label = "棚柱 1100–1140", -- 1446
			lanes = {"lower", "middle"}, -- 1446
			art = "cover_wood" -- 1446
		}, -- 1446
		{ -- 1447
			x = 1240, -- 1447
			w = 40, -- 1447
			h = 150, -- 1447
			y = 0, -- 1447
			label = "棚柱 1240–1280", -- 1447
			lanes = {"lower", "middle"}, -- 1447
			art = "cover_wood" -- 1447
		}, -- 1447
		{ -- 1448
			x = 1600, -- 1448
			w = 160, -- 1448
			h = 48, -- 1448
			y = 0, -- 1448
			label = "粮棚袋堆 1600–1760 · 高 48", -- 1448
			lanes = {"lower", "middle"}, -- 1448
			art = "grain_sack" -- 1448
		}, -- 1448
		{ -- 1449
			x = 1780, -- 1449
			w = 50, -- 1449
			h = 150, -- 1449
			y = 0, -- 1449
			label = "侧门 1780–1830", -- 1449
			depth = LANE_ROAD, -- 1449
			art = "wall", -- 1449
			id = "c1_door" -- 1449
		}, -- 1449
		{ -- 1450
			x = 1755, -- 1451
			w = 30, -- 1451
			h = 24, -- 1451
			y = 40, -- 1451
			label = "侧门横闩（门框上侧）", -- 1451
			lanes = {"upper"}, -- 1451
			art = "latch", -- 1452
			id = "c1_latch", -- 1452
			interact = {kind = "raise_latch", reach = 56} -- 1452
		} -- 1452
	}, -- 1452
	zones = {{ -- 1455
		x0 = 760, -- 1455
		x1 = 1080, -- 1455
		y = 0, -- 1455
		h = 150, -- 1455
		tint = 1, -- 1455
		label = "查验台截断 820–1000" -- 1455
	}}, -- 1455
	arch = { -- 1456
		x0 = 0, -- 1456
		x1 = 0, -- 1456
		y = 0, -- 1456
		h = 0, -- 1456
		label = "" -- 1456
	}, -- 1456
	stairs = {}, -- 1457
	cart = NO_CART, -- 1458
	spawns = {{ -- 1459
		x = 900, -- 1460
		y = 0, -- 1460
		h = 84, -- 1460
		depth = 0, -- 1460
		label = "截断压近者 900", -- 1460
		kind = "breaker", -- 1460
		drop = "wedge" -- 1460
	}, { -- 1460
		x = 1200, -- 1461
		y = 0, -- 1461
		h = 84, -- 1461
		depth = 32, -- 1461
		label = "棚柱后火器手 1200", -- 1461
		kind = "gunner", -- 1461
		drop = "ammo" -- 1461
	}}, -- 1461
	marks = {{x = 1000, y = 0, kind = 1, label = "查验台后等待位 1000"}, {x = 1700, y = 0, kind = 0, label = "侧门正面 1700"}, {x = 1860, y = 0, kind = 0, label = "门背出口 1860"}}, -- 1463
	dims = {{x0 = 820, x1 = 1000, text = "查验台 180"}, {x0 = 1780, x1 = 1830, text = "侧门 50"}}, -- 1468
	companion = {waitX = 1000, waitDepth = 0, joinX = 1700, followAfter = "raise_latch"}, -- 1469
	campaign = { -- 1470
		chapter = "C", -- 1470
		act = 1, -- 1470
		budget = 270, -- 1470
		goal = "raise_latch", -- 1470
		next = "c2-granary", -- 1470
		exitX = 1860, -- 1470
		checkpoint = 4 -- 1470
	} -- 1470
} -- 1470
--- C2 军粮棚：粮袋安全区居中，远柱木帘与近侧车轨分列。
-- 有残盾可以在暴露轨段架起来挡一发；空手路线先绕上远柱放帘，再回来握车柄。
____exports.C2_GRANARY = { -- 1477
	key = "c2-granary", -- 1478
	name = "C2 · 军粮棚", -- 1479
	caption = "空筐围挡、暴露轨段与远柱木帘。先绕上远柱放帘，或架残盾，再握车柄把车推入轮窝并抬连杆闩。", -- 1480
	originX = 6700, -- 1481
	minX = 0, -- 1482
	maxX = 1800, -- 1483
	height = 240, -- 1484
	depth = LANE_ROAD, -- 1485
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1486
	solids = { -- 1487
		{ -- 1488
			x = 900, -- 1489
			w = 76, -- 1489
			h = 44, -- 1489
			y = 0, -- 1489
			label = "空筐围挡 900–976 · 高 44", -- 1489
			lanes = {"lower", "middle"}, -- 1489
			art = "basket_wall", -- 1490
			id = "c2_basket", -- 1490
			breakable = {kind = "basket_wall", hp = 2, wedgeable = false} -- 1490
		}, -- 1490
		{ -- 1492
			x = 600, -- 1492
			w = 300, -- 1492
			h = 48, -- 1492
			y = 0, -- 1492
			label = "粮袋安全区 600–900 · 高 48", -- 1492
			lanes = {"lower", "middle"}, -- 1492
			art = "grain_sack" -- 1492
		}, -- 1492
		{ -- 1493
			x = 980, -- 1493
			w = 40, -- 1493
			h = 24, -- 1493
			y = 0, -- 1493
			label = "棚口下轨台 980–1020 · 高 24", -- 1493
			lanes = {"lower", "middle"}, -- 1493
			art = "cover_stone" -- 1493
		}, -- 1493
		{ -- 1494
			x = 1200, -- 1495
			w = 40, -- 1495
			h = 150, -- 1495
			y = 0, -- 1495
			label = "远柱 1200–1240 · 高 150", -- 1495
			lanes = {"upper"}, -- 1495
			art = "cover_wood", -- 1496
			id = "c2_post", -- 1496
			interact = {kind = "lower_curtain", reach = 46} -- 1496
		}, -- 1496
		{ -- 1498
			x = 1240, -- 1499
			w = 120, -- 1499
			h = 120, -- 1499
			y = 24, -- 1499
			label = "木帘落点 1240–1360", -- 1499
			lanes = {"lower", "middle"}, -- 1499
			art = "curtain", -- 1500
			soft = true, -- 1500
			id = "c2_curtain", -- 1500
			hidden = true -- 1500
		}, -- 1500
		{ -- 1502
			x = 1560, -- 1503
			w = 30, -- 1503
			h = 24, -- 1503
			y = 40, -- 1503
			label = "连杆抬闩 1560–1590", -- 1503
			lanes = {"middle"}, -- 1503
			art = "latch", -- 1504
			id = "c2_latch", -- 1504
			interact = {kind = "raise_latch", reach = 50} -- 1504
		}, -- 1504
		{ -- 1506
			x = 1720, -- 1506
			w = 30, -- 1506
			h = 150, -- 1506
			y = 0, -- 1506
			label = "棚尾门柱", -- 1506
			lanes = {"lower", "upper"}, -- 1506
			art = "gate_post" -- 1506
		} -- 1506
	}, -- 1506
	zones = {{ -- 1508
		x0 = 1000, -- 1508
		x1 = 1200, -- 1508
		y = 0, -- 1508
		h = 150, -- 1508
		tint = 1, -- 1508
		label = "暴露轨段 1000–1200" -- 1508
	}}, -- 1508
	arch = { -- 1509
		x0 = 0, -- 1509
		x1 = 0, -- 1509
		y = 0, -- 1509
		h = 0, -- 1509
		label = "" -- 1509
	}, -- 1509
	stairs = {}, -- 1510
	cart = { -- 1511
		startX = 1150, -- 1512
		endX = 1500, -- 1512
		baseY = 0, -- 1512
		depth = 0, -- 1512
		bodyW = 48, -- 1512
		bodyH = 26, -- 1512
		wheelR = 12, -- 1512
		handleOffset = -50, -- 1512
		clothSide = -1 -- 1512
	}, -- 1512
	spawns = {{ -- 1514
		x = 1580, -- 1515
		y = 0, -- 1515
		h = 84, -- 1515
		depth = 0, -- 1515
		label = "棚尾火器手 1580", -- 1515
		kind = "gunner", -- 1515
		drop = "ammo" -- 1515
	}, { -- 1515
		x = 1340, -- 1516
		y = 0, -- 1516
		h = 84, -- 1516
		depth = 32, -- 1516
		label = "远侧持盾手 1340", -- 1516
		kind = "shield", -- 1516
		shieldHp = 2, -- 1516
		drop = "shield" -- 1516
	}}, -- 1516
	marks = {{x = 760, y = 0, kind = 1, label = "袋堆后等待位 760"}, {x = 1100, y = 0, kind = 0, label = "车柄 1100"}, {x = 1500, y = 0, kind = 0, label = "轮窝 1500"}, {x = 1700, y = 0, kind = 0, label = "棚尾出口 1700"}}, -- 1518
	dims = {{x0 = 1150, x1 = 1500, text = "推车 350"}, {x0 = 1240, x1 = 1360, text = "木帘 120"}}, -- 1524
	companion = {waitX = 760, waitDepth = LANE_DEPTH.upper, joinX = 1700, groundBypass = {x0 = 600, x1 = 1020}}, -- 1525
	campaign = { -- 1526
		chapter = "C", -- 1526
		act = 2, -- 1526
		budget = 360, -- 1526
		goal = "dock_cart", -- 1526
		exitX = 1700, -- 1526
		checkpoint = 5 -- 1526
	} -- 1526
} -- 1526
____exports.CAMPAIGN_ROOMS = { -- 1529
	____exports.S1_CROSSROAD, -- 1529
	____exports.S2_DRYGOODS, -- 1529
	____exports.S3_ARCHWAY, -- 1529
	____exports.C1_YARD, -- 1529
	____exports.C2_GRANARY -- 1529
} -- 1529
--- 第一幕无缝古城（city_night，0..7200）：
-- 将原 7 个零碎黑屏房（周家后屋 → 后院 → 城西集市与布行 → 石牌楼 → 候检院 → 军粮棚 → 北城门）
-- 合并为一张 1:1 真实建筑比例的连续夜城地图，零黑屏切房，进出屋舍平滑掀盖推拉镜头。
____exports.CITY_NIGHT_ROOM = { -- 1542
	key = "city_night", -- 1543
	originX = 0, -- 1544
	name = "第一幕 · 宁村夜城", -- 1545
	caption = "周家后屋 → 城西集市布行 → 石牌楼与候检院 → 军粮棚推车 → 北城门死守突围（无缝一镜到底）", -- 1546
	minX = 0, -- 1547
	maxX = 7060, -- 1548
	height = 240, -- 1549
	depth = LANE_ROAD, -- 1550
	floors = {{y = 0, x0 = 0, x1 = 7060}}, -- 1551
	solids = { -- 1552
		{ -- 1554
			x = 152, -- 1554
			w = 98, -- 1554
			h = 32, -- 1554
			y = 0, -- 1554
			label = "倒柜 152–250 · 高 32", -- 1554
			lanes = {"lower", "middle"}, -- 1554
			art = "cover_wood" -- 1554
		}, -- 1554
		{ -- 1555
			x = 56, -- 1555
			w = 44, -- 1555
			h = 18, -- 1555
			y = 0, -- 1555
			label = "侧灶 56–100 · 高 18", -- 1555
			decorative = true, -- 1555
			art = "stove_hearth" -- 1555
		}, -- 1555
		{ -- 1556
			x = 396, -- 1556
			w = 34, -- 1556
			h = 12, -- 1556
			y = 0, -- 1556
			label = "井沿 396–430 · 高 12", -- 1556
			decorative = true, -- 1556
			art = "well" -- 1556
		}, -- 1556
		{ -- 1559
			x = 1180, -- 1559
			w = 72, -- 1559
			h = 42, -- 1559
			y = 0, -- 1559
			label = "集市竹筐摊 1180–1252", -- 1559
			lanes = {"lower", "middle"}, -- 1559
			art = "basket_wall", -- 1559
			id = "cn_basket_1", -- 1559
			breakable = {kind = "basket_wall", hp = 2, wedgeable = false} -- 1559
		}, -- 1559
		{ -- 1560
			x = 1360, -- 1560
			w = 92, -- 1560
			h = 44, -- 1560
			y = 0, -- 1560
			label = "货摊木柜 1360–1452", -- 1560
			lanes = {"middle", "upper"}, -- 1560
			art = "cover_wood" -- 1560
		}, -- 1560
		{ -- 1561
			x = 1690, -- 1561
			w = 100, -- 1561
			h = 44, -- 1561
			y = 0, -- 1561
			label = "布行长柜台 1690–1790", -- 1561
			lanes = {"lower", "middle"}, -- 1561
			art = "cover_wood" -- 1561
		}, -- 1561
		{ -- 1562
			x = 1890, -- 1563
			w = 36, -- 1563
			h = 120, -- 1563
			y = 0, -- 1563
			label = "布行窗板索 1890–1926", -- 1563
			lanes = {"upper"}, -- 1563
			art = "cover_wood", -- 1564
			id = "s2_board", -- 1564
			interact = {kind = "open_board", reach = 52} -- 1564
		}, -- 1564
		{ -- 1566
			x = 1930, -- 1567
			w = 88, -- 1567
			h = 48, -- 1567
			y = 0, -- 1567
			label = "布行落窗板 1930–2018", -- 1567
			lanes = {"lower", "middle"}, -- 1567
			art = "board", -- 1568
			id = "s2_board_cover", -- 1568
			hidden = true -- 1568
		}, -- 1568
		{ -- 1570
			x = 2080, -- 1570
			w = 78, -- 1570
			h = 42, -- 1570
			y = 0, -- 1570
			label = "染坊石墩 2080–2158", -- 1570
			lanes = {"middle", "upper"}, -- 1570
			art = "cover_stone" -- 1570
		}, -- 1570
		{ -- 1571
			x = 2420, -- 1571
			w = 58, -- 1571
			h = 36, -- 1571
			y = 0, -- 1571
			label = "街尾石槽 2420–2478", -- 1571
			lanes = {"lower"}, -- 1571
			art = "cover_stone" -- 1571
		}, -- 1571
		{ -- 1574
			x = 2880, -- 1574
			w = 36, -- 1574
			h = 136, -- 1574
			y = 0, -- 1574
			label = "牌楼左石柱", -- 1574
			lanes = {"lower", "upper"}, -- 1574
			art = "gate_post" -- 1574
		}, -- 1574
		{ -- 1575
			x = 3160, -- 1575
			w = 68, -- 1575
			h = 40, -- 1575
			y = 0, -- 1575
			label = "候检木栅 3160–3228", -- 1575
			lanes = {"lower", "middle"}, -- 1575
			art = "fence" -- 1575
		}, -- 1575
		{ -- 1576
			x = 3420, -- 1576
			w = 96, -- 1576
			h = 44, -- 1576
			y = 0, -- 1576
			label = "候检查验台 3420–3516", -- 1576
			lanes = {"middle", "upper"}, -- 1576
			art = "cover_wood" -- 1576
		}, -- 1576
		{ -- 1577
			x = 3730, -- 1578
			w = 32, -- 1578
			h = 30, -- 1578
			y = 36, -- 1578
			label = "粮棚侧门横闩 3730–3762", -- 1578
			lanes = {"middle"}, -- 1578
			art = "latch", -- 1579
			id = "c1_latch", -- 1579
			interact = {kind = "raise_latch", reach = 56} -- 1579
		}, -- 1579
		{ -- 1581
			x = 3826, -- 1582
			w = 28, -- 1582
			h = 146, -- 1582
			y = 0, -- 1582
			label = "粮棚侧木门 3826–3854", -- 1582
			depth = LANE_ROAD, -- 1582
			art = "wall", -- 1583
			id = "c1_door" -- 1583
		}, -- 1583
		{ -- 1587
			x = 4080, -- 1587
			w = 112, -- 1587
			h = 48, -- 1587
			y = 0, -- 1587
			label = "粮袋掩体堆 4080–4192", -- 1587
			lanes = {"lower", "middle"}, -- 1587
			art = "grain_sack" -- 1587
		}, -- 1587
		{ -- 1588
			x = 4380, -- 1588
			w = 92, -- 1588
			h = 46, -- 1588
			y = 0, -- 1588
			label = "高垛米袋 4380–4472", -- 1588
			lanes = {"upper"}, -- 1588
			art = "grain_sack" -- 1588
		}, -- 1588
		{ -- 1589
			x = 4720, -- 1590
			w = 36, -- 1590
			h = 148, -- 1590
			y = 0, -- 1590
			label = "粮棚远柱 4720–4756", -- 1590
			lanes = {"upper"}, -- 1590
			art = "cover_wood", -- 1591
			id = "c2_post", -- 1591
			interact = {kind = "lower_curtain", reach = 52} -- 1591
		}, -- 1591
		{ -- 1593
			x = 4756, -- 1594
			w = 110, -- 1594
			h = 120, -- 1594
			y = 24, -- 1594
			label = "木帘落点 4756–4866", -- 1594
			lanes = {"lower", "middle"}, -- 1594
			art = "curtain", -- 1595
			soft = true, -- 1595
			id = "c2_curtain", -- 1595
			hidden = true -- 1595
		}, -- 1595
		{ -- 1597
			x = 5040, -- 1598
			w = 32, -- 1598
			h = 28, -- 1598
			y = 38, -- 1598
			label = "粮棚连杆抬闩 5040–5072", -- 1598
			lanes = {"middle"}, -- 1598
			art = "latch", -- 1599
			id = "c2_latch", -- 1599
			interact = {kind = "raise_latch", reach = 56} -- 1599
		}, -- 1599
		{ -- 1601
			x = 5264, -- 1602
			w = 28, -- 1602
			h = 152, -- 1602
			y = 0, -- 1602
			label = "粮棚后栅门 5264–5292", -- 1602
			depth = LANE_ROAD, -- 1602
			art = "wall", -- 1603
			id = "c2_gate_door" -- 1603
		}, -- 1603
		{ -- 1607
			x = 5720, -- 1607
			w = 60, -- 1607
			h = 60, -- 1607
			y = 0, -- 1607
			label = "城门绞盘 5720–5780 · 高 60", -- 1607
			lanes = {"middle"}, -- 1607
			art = "winch" -- 1607
		}, -- 1607
		{ -- 1608
			x = 6200, -- 1608
			w = 80, -- 1608
			h = 44, -- 1608
			y = 0, -- 1608
			label = "城门街垒 6200–6280 · 高 44", -- 1608
			lanes = {"middle", "upper"}, -- 1608
			art = "cover_stone" -- 1608
		}, -- 1608
		{ -- 1609
			x = 6520, -- 1609
			w = 24, -- 1609
			h = 160, -- 1609
			y = 0, -- 1609
			label = "北城门左门柱", -- 1609
			lanes = {"lower", "upper"}, -- 1609
			art = "gate_post" -- 1609
		}, -- 1609
		{ -- 1610
			x = 6696, -- 1610
			w = 24, -- 1610
			h = 160, -- 1610
			y = 0, -- 1610
			label = "北城门右门柱", -- 1610
			lanes = {"lower", "upper"}, -- 1610
			art = "gate_post" -- 1610
		}, -- 1610
		{ -- 1611
			x = 6720, -- 1611
			w = 160, -- 1611
			h = 180, -- 1611
			y = 0, -- 1611
			label = "北城门外墙 6720", -- 1611
			depth = LANE_ROAD, -- 1611
			art = "wall" -- 1611
		}, -- 1611
		{ -- 1612
			x = 6520, -- 1612
			w = 200, -- 1612
			h = 56, -- 1612
			y = 160, -- 1612
			label = "北城门门楣 6520–6720", -- 1612
			depth = LANE_ROAD, -- 1612
			art = "wall" -- 1612
		} -- 1612
	}, -- 1612
	zones = {{ -- 1614
		x0 = 380, -- 1615
		x1 = 470, -- 1615
		y = 0, -- 1615
		h = 6, -- 1615
		tint = 2, -- 1615
		label = "旧井 380–470" -- 1615
	}, { -- 1615
		x0 = 6540, -- 1616
		x1 = 6680, -- 1616
		y = 0, -- 1616
		h = 8, -- 1616
		tint = 4, -- 1616
		label = "北城门洞 6540–6680" -- 1616
	}}, -- 1616
	arch = { -- 1618
		x0 = 0, -- 1618
		x1 = 0, -- 1618
		y = 0, -- 1618
		h = 0, -- 1618
		label = "" -- 1618
	}, -- 1618
	stairs = {}, -- 1619
	cart = { -- 1620
		startX = 4600, -- 1621
		endX = 4940, -- 1621
		baseY = 0, -- 1621
		depth = 0, -- 1621
		bodyW = 48, -- 1621
		bodyH = 26, -- 1621
		wheelR = 12, -- 1621
		handleOffset = -50, -- 1621
		clothSide = -1 -- 1621
	}, -- 1621
	spawns = { -- 1624
		{ -- 1626
			x = 1520, -- 1626
			y = 0, -- 1626
			h = 84, -- 1626
			depth = 0, -- 1626
			label = "集市火器手 1520", -- 1626
			kind = "gunner", -- 1626
			drop = "ammo" -- 1626
		}, -- 1626
		{ -- 1627
			x = 1850, -- 1627
			y = 0, -- 1627
			h = 84, -- 1627
			depth = 26, -- 1627
			label = "布行火器手 1850", -- 1627
			kind = "gunner", -- 1627
			drop = "ammo" -- 1627
		}, -- 1627
		{ -- 1628
			x = 2220, -- 1628
			y = 0, -- 1628
			h = 84, -- 1628
			depth = -18, -- 1628
			label = "染坊持盾手 2220", -- 1628
			kind = "shield", -- 1628
			shieldHp = 2, -- 1628
			drop = "shield" -- 1628
		}, -- 1628
		{ -- 1630
			x = 3290, -- 1630
			y = 0, -- 1630
			h = 84, -- 1630
			depth = 18, -- 1630
			label = "候检巡卒 3290", -- 1630
			kind = "gunner", -- 1630
			drop = "ammo" -- 1630
		}, -- 1630
		{ -- 1631
			x = 3610, -- 1631
			y = 0, -- 1631
			h = 84, -- 1631
			depth = -16, -- 1631
			label = "院口火器手 3610", -- 1631
			kind = "gunner", -- 1631
			drop = "wedge" -- 1631
		}, -- 1631
		{ -- 1633
			x = 4320, -- 1633
			y = 0, -- 1633
			h = 84, -- 1633
			depth = -18, -- 1633
			label = "粮棚火器手 4320", -- 1633
			kind = "gunner", -- 1633
			drop = "ammo" -- 1633
		}, -- 1633
		{ -- 1634
			x = 4920, -- 1634
			y = 0, -- 1634
			h = 84, -- 1634
			depth = 20, -- 1634
			label = "棚尾持盾手 4920", -- 1634
			kind = "shield", -- 1634
			shieldHp = 2, -- 1634
			drop = "shield" -- 1634
		} -- 1634
	}, -- 1634
	pickups = { -- 1636
		{ -- 1637
			id = "cn_ammo_1", -- 1637
			kind = "ammo", -- 1637
			x = 1620, -- 1637
			y = 0, -- 1637
			depth = -24, -- 1637
			label = "弹丸袋" -- 1637
		}, -- 1637
		{ -- 1638
			id = "cn_wood_1", -- 1638
			kind = "wood", -- 1638
			x = 2340, -- 1638
			y = 0, -- 1638
			depth = 20, -- 1638
			label = "松木料" -- 1638
		}, -- 1638
		{ -- 1639
			id = "cn_ammo_2", -- 1639
			kind = "ammo", -- 1639
			x = 3460, -- 1639
			y = 0, -- 1639
			depth = -24, -- 1639
			label = "弹丸袋" -- 1639
		}, -- 1639
		{ -- 1640
			id = "cn_bell_1", -- 1640
			kind = "bell", -- 1640
			x = 4520, -- 1640
			y = 0, -- 1640
			depth = -28, -- 1640
			label = "铜铃筹" -- 1640
		}, -- 1640
		{ -- 1641
			id = "cn_ammo_3", -- 1641
			kind = "ammo", -- 1641
			x = 5480, -- 1641
			y = 0, -- 1641
			depth = 0, -- 1641
			label = "弹丸袋" -- 1641
		} -- 1641
	}, -- 1641
	marks = { -- 1643
		{x = 300, y = 0, kind = 1, label = "倒柜后小满 300"}, -- 1644
		{x = 640, y = 0, kind = 0, label = "周家屋门 640"}, -- 1645
		{x = 930, y = 0, kind = 0, label = "院门入集市 930"}, -- 1646
		{x = 2880, y = 0, kind = 0, label = "石牌楼 2880"}, -- 1647
		{x = 3826, y = 0, kind = 0, label = "军粮棚口 3826"}, -- 1648
		{x = 4940, y = 0, kind = 0, label = "车轮窝 4940"}, -- 1649
		{x = 5798, y = 0, kind = 1, label = "北城门绞盘 5798"}, -- 1650
		{x = 6540, y = 0, kind = 3, label = "北城门边 6540"}, -- 1651
		{x = 6640, y = 0, kind = 1, label = "门洞等待点 6640"}, -- 1652
		{x = 6670, y = 0, kind = 3, label = "出北城门 6670"} -- 1653
	}, -- 1653
	dims = {{x0 = 0, x1 = 640, text = "周家后屋"}, {x0 = 960, x1 = 2740, text = "城西集市布行"}, {x0 = 3880, x1 = 5340, text = "军粮棚"}, {x0 = 5720, x1 = 6720, text = "北城门广场"}}, -- 1655
	story = {prologue = {giveReach = 46}, gate = { -- 1661
		winchX = 5798, -- 1663
		waitX = 6640, -- 1663
		doorX = 6540, -- 1663
		exitX = 6670, -- 1663
		holdTicks = 2700 -- 1663
	}} -- 1663
} -- 1663
--- 第二幕男主线连续北山道（north_road，0..5600）：
-- 将原 6 个切碎段落（gatepath + escort1..5）收束为一条有起承转合的连续北上山路：
-- - A 段（0..1900）：牵手出城 → 高石阶背起小满 → 首次背负突围 + 拾取松木与铜铃；
-- - B 段（1900..3600）：山腰避风棚暖灯歇脚 → 放下小满交心（Anchor 4B）→ 工台改制火铳 + 1 次简明行军专长 → 试射再背起；
-- - C 段（3600..5600）：危崖破晓压境 → 最终 4 敌突围 → 直抵北塔门前触发团圆结局。
____exports.NORTH_ROAD_ROOM = { -- 1674
	key = "north_road", -- 1675
	originX = 0, -- 1676
	name = "第二幕 · 北塔山道", -- 1677
	caption = "城外残坊背起小满 → 山腰工棚歇脚改制火铳 → 危崖破晓直抵北塔（连续山道）", -- 1678
	minX = 0, -- 1679
	maxX = 5600, -- 1680
	height = 240, -- 1681
	depth = LANE_ROAD, -- 1682
	floors = {{y = 0, x0 = 0, x1 = 5600}}, -- 1683
	solids = { -- 1684
		{ -- 1686
			x = 340, -- 1686
			w = 84, -- 1686
			h = 38, -- 1686
			y = 0, -- 1686
			label = "城外矮石墙 340–424", -- 1686
			lanes = {"upper"}, -- 1686
			art = "cover_stone" -- 1686
		}, -- 1686
		{ -- 1687
			x = 1080, -- 1687
			w = 90, -- 1687
			h = 44, -- 1687
			y = 0, -- 1687
			label = "断墙掩体 1080–1170", -- 1687
			lanes = {"lower", "middle"}, -- 1687
			art = "cover_stone" -- 1687
		}, -- 1687
		{ -- 1688
			x = 1440, -- 1688
			w = 80, -- 1688
			h = 42, -- 1688
			y = 0, -- 1688
			label = "残木车厢 1440–1520", -- 1688
			lanes = {"middle", "upper"}, -- 1688
			art = "cover_wood" -- 1688
		}, -- 1688
		{ -- 1691
			x = 2560, -- 1691
			w = 120, -- 1691
			h = 44, -- 1691
			y = 0, -- 1691
			label = "避风棚工台 2560–2680 · 高 44", -- 1691
			lanes = {"middle", "upper"}, -- 1691
			art = "cover_wood", -- 1691
			id = "e3_bench" -- 1691
		}, -- 1691
		{ -- 1692
			x = 2740, -- 1692
			w = 48, -- 1692
			h = 52, -- 1692
			y = 0, -- 1692
			label = "试射薄掩体 2740–2788 · 高 52", -- 1692
			lanes = {"lower", "middle"}, -- 1692
			art = "cover_stone", -- 1692
			id = "e3_cover" -- 1692
		}, -- 1692
		{ -- 1693
			x = 3180, -- 1693
			w = 36, -- 1693
			h = 136, -- 1693
			y = 0, -- 1693
			label = "出棚木门柱", -- 1693
			lanes = {"lower", "upper"}, -- 1693
			art = "gate_post" -- 1693
		}, -- 1693
		{ -- 1696
			x = 3820, -- 1696
			w = 88, -- 1696
			h = 42, -- 1696
			y = 0, -- 1696
			label = "塌方石堆 3820–3908", -- 1696
			lanes = {"lower", "middle"}, -- 1696
			art = "cover_stone", -- 1696
			id = "nr_fall_1" -- 1696
		}, -- 1696
		{ -- 1697
			x = 4160, -- 1697
			w = 28, -- 1697
			h = 50, -- 1697
			y = 0, -- 1697
			label = "薄木护板 4160", -- 1697
			lanes = {"upper"}, -- 1697
			art = "cover_wood", -- 1697
			id = "nr_wood_1", -- 1697
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 1697
		}, -- 1697
		{ -- 1698
			x = 4480, -- 1698
			w = 94, -- 1698
			h = 44, -- 1698
			y = 0, -- 1698
			label = "危崖石墩 4480–4574", -- 1698
			lanes = {"middle", "upper"}, -- 1698
			art = "cover_stone" -- 1698
		}, -- 1698
		{ -- 1699
			x = 4920, -- 1699
			w = 86, -- 1699
			h = 42, -- 1699
			y = 0, -- 1699
			label = "塔道残碑 4920–5006", -- 1699
			lanes = {"lower", "middle"}, -- 1699
			art = "cover_stone" -- 1699
		}, -- 1699
		{ -- 1700
			x = 5540, -- 1700
			w = 60, -- 1700
			h = 200, -- 1700
			y = 0, -- 1700
			label = "北塔山门壁 5540–5600", -- 1700
			depth = LANE_ROAD, -- 1700
			art = "wall" -- 1700
		} -- 1700
	}, -- 1700
	zones = {{ -- 1702
		x0 = 2440, -- 1703
		x1 = 3060, -- 1703
		y = 0, -- 1703
		h = 130, -- 1703
		tint = 3, -- 1703
		label = "山腰暖灯避风棚 2440–3060" -- 1703
	}}, -- 1703
	arch = { -- 1705
		x0 = 0, -- 1705
		x1 = 0, -- 1705
		y = 0, -- 1705
		h = 0, -- 1705
		label = "" -- 1705
	}, -- 1705
	stairs = {{ -- 1706
		x0 = 680, -- 1707
		x1 = 780, -- 1707
		y0 = 0, -- 1707
		y1 = 36, -- 1707
		steps = 4, -- 1707
		label = "城外高石阶 680–780", -- 1707
		lanes = {"lower", "middle", "upper"} -- 1707
	}}, -- 1707
	cart = NO_CART, -- 1709
	spawns = { -- 1710
		{ -- 1712
			x = 1280, -- 1712
			y = 0, -- 1712
			h = 84, -- 1712
			depth = 24, -- 1712
			label = "山脚火器手 1280", -- 1712
			kind = "gunner", -- 1712
			drop = "ammo" -- 1712
		}, -- 1712
		{ -- 1713
			x = 1580, -- 1713
			y = 0, -- 1713
			h = 84, -- 1713
			depth = -18, -- 1713
			label = "残坊持盾手 1580", -- 1713
			kind = "shield", -- 1713
			shieldHp = 2, -- 1713
			drop = "shield" -- 1713
		}, -- 1713
		{ -- 1714
			x = 1780, -- 1714
			y = 0, -- 1714
			h = 84, -- 1714
			depth = 16, -- 1714
			label = "山坡破障手 1780", -- 1714
			kind = "breaker", -- 1714
			drop = "wedge" -- 1714
		}, -- 1714
		{ -- 1716
			x = 2860, -- 1716
			y = 0, -- 1716
			h = 84, -- 1716
			depth = 16, -- 1716
			label = "试射靶一 2860", -- 1716
			kind = "target" -- 1716
		}, -- 1716
		{ -- 1717
			x = 2980, -- 1717
			y = 0, -- 1717
			h = 84, -- 1717
			depth = -16, -- 1717
			label = "试射靶二 2980", -- 1717
			kind = "target" -- 1717
		}, -- 1717
		{ -- 1719
			x = 4040, -- 1719
			y = 0, -- 1719
			h = 84, -- 1719
			depth = 26, -- 1719
			label = "危崖火器手 4040", -- 1719
			kind = "gunner", -- 1719
			drop = "ammo" -- 1719
		}, -- 1719
		{ -- 1720
			x = 4380, -- 1720
			y = 0, -- 1720
			h = 84, -- 1720
			depth = -22, -- 1720
			label = "山道破障手 4380", -- 1720
			kind = "breaker", -- 1720
			drop = "wedge" -- 1720
		}, -- 1720
		{ -- 1721
			x = 4720, -- 1721
			y = 0, -- 1721
			h = 84, -- 1721
			depth = 14, -- 1721
			label = "塔前持盾手 4720", -- 1721
			kind = "shield", -- 1721
			shieldHp = 2, -- 1721
			drop = "shield" -- 1721
		}, -- 1721
		{ -- 1722
			x = 5120, -- 1722
			y = 0, -- 1722
			h = 84, -- 1722
			depth = -12, -- 1722
			label = "塔前火器手 5120", -- 1722
			kind = "gunner", -- 1722
			drop = "ammo" -- 1722
		} -- 1722
	}, -- 1722
	pickups = { -- 1724
		{ -- 1725
			id = "nr_wood_1", -- 1725
			kind = "wood", -- 1725
			x = 1360, -- 1725
			y = 0, -- 1725
			depth = -24, -- 1725
			label = "松木料" -- 1725
		}, -- 1725
		{ -- 1726
			id = "nr_bell_1", -- 1726
			kind = "bell", -- 1726
			x = 1680, -- 1726
			y = 0, -- 1726
			depth = 24, -- 1726
			label = "铜铃筹" -- 1726
		}, -- 1726
		{ -- 1727
			id = "nr_wood_2", -- 1727
			kind = "wood", -- 1727
			x = 2180, -- 1727
			y = 0, -- 1727
			depth = 0, -- 1727
			label = "松木料" -- 1727
		}, -- 1727
		{ -- 1728
			id = "nr_bell_2", -- 1728
			kind = "bell", -- 1728
			x = 2320, -- 1728
			y = 0, -- 1728
			depth = -20, -- 1728
			label = "铜铃筹" -- 1728
		}, -- 1728
		{ -- 1729
			id = "nr_ammo_1", -- 1729
			kind = "ammo", -- 1729
			x = 3560, -- 1729
			y = 0, -- 1729
			depth = 0, -- 1729
			label = "弹丸袋" -- 1729
		}, -- 1729
		{ -- 1730
			id = "nr_ammo_2", -- 1730
			kind = "ammo", -- 1730
			x = 4620, -- 1730
			y = 0, -- 1730
			depth = -26, -- 1730
			label = "弹丸袋" -- 1730
		} -- 1730
	}, -- 1730
	marks = { -- 1732
		{x = 760, y = 0, kind = 1, label = "高石阶背起小满 760"}, -- 1733
		{x = 2480, y = 0, kind = 0, label = "避风棚歇脚点 2480"}, -- 1734
		{x = 2620, y = 0, kind = 3, label = "改制工台 2620"}, -- 1735
		{x = 3180, y = 0, kind = 0, label = "重新背起出发 3180"}, -- 1736
		{x = 5440, y = 0, kind = 0, label = "抵北塔山门 5440"} -- 1737
	}, -- 1737
	dims = {{x0 = 0, x1 = 1900, text = "城外残坊"}, {x0 = 2440, x1 = 3060, text = "山腰避风棚"}, {x0 = 3600, x1 = 5600, text = "危崖赴塔"}}, -- 1739
	campaign = { -- 1744
		chapter = "O", -- 1744
		act = 1, -- 1744
		budget = 360, -- 1744
		goal = "reach_exit", -- 1744
		exitX = 5440, -- 1744
		next = "tower", -- 1744
		checkpoint = 1, -- 1744
		reloadPuzzle = true -- 1744
	}, -- 1744
	story = {gatepath = {carryX = 760, exitX = 5440, next = "tower"}} -- 1745
} -- 1745
____exports.XIAOMAN_WORLD_BUSH_ZONES = __TS__ArrayMap( -- 1748
	____exports.FOREST_BUSH_ZONES, -- 1748
	function(____, z) return {x0 = z.x0 + ____exports.XIAOMAN_WORLD.forestOffset, x1 = z.x1 + ____exports.XIAOMAN_WORLD.forestOffset, depth = z.depth, label = z.label} end -- 1748
) -- 1748
--- 第二幕女主独行线无缝合体 3D 大世界（xiaoman_journey，0..5680 = 56.80m）：
-- - Zone 0 (0..460)：北城门外悬挑木栈道、红布木桩与跨河青石桥（y=0 平接城外，零瞬移）；
-- - Zone 1 (460..1660)：城外栈台拉红布车抬栓、下阶蹲过低拱、墙根上下石阶与远望塔灯；
-- - Bridge 1->2 (1660..2020)：城郊荒道与倾塌粉墙残门；
-- - Zone 2 (2020..2720)：废弃空村瓶架、软土、木桌、铁盆、硬砖与领地巡逻拾荒者；
-- - Bridge 2->3 (2720..3160)：右院墙底 1.80m 砖拱排水暗渠涵洞（净高 44 物理挡住拾荒者）与林缘出水沟；
-- - Zone 3 (3160..4640)：北塔密林树根窄洞、三处高草丛、旧渠、领地猎犬与溪湾拨枝松窗；
-- - Bridge 3->4 (4640..5200)：青石上山道、路旁石灯与塔院前坪；
-- - Zone 4 (5200..5680)：北塔门廊叩门、守卒迎门、值夜室宣纸写录与西窗留灯终镜。
____exports.XIAOMAN_JOURNEY_ROOM = { -- 1766
	key = ____exports.XIAOMAN_WORLD.key, -- 1767
	originX = 0, -- 1768
	name = "第二幕 · 独赴北塔", -- 1769
	caption = "从北城门外独行穿过城外栈台、荒村暗渠与夜松密林，直抵北塔留一盏向西的灯（真 3D 一镜到底）", -- 1770
	minX = ____exports.XIAOMAN_WORLD.minX, -- 1771
	maxX = ____exports.XIAOMAN_WORLD.maxX, -- 1772
	height = 240, -- 1773
	depth = ____exports.OUTSIDE_DEPTH, -- 1774
	depthZones = { -- 1775
		{x0 = 0, x1 = 410, min = -66, max = 44}, -- 1776
		{x0 = 410, x1 = 1660, min = -140, max = 115}, -- 1777
		{x0 = 1660, x1 = 2880, min = -130, max = 95}, -- 1778
		{x0 = 2880, x1 = 4640, min = -140, max = 100}, -- 1779
		{x0 = 4640, x1 = 5680, min = -108, max = 110} -- 1780
	}, -- 1780
	floors = {{y = 0, x0 = 0, x1 = 5680}, {y = 96, x0 = 548, x1 = 932, depth = {min = -60, max = 115}}, {y = 64, x0 = 1240, x1 = 1360, depth = {min = -130, max = 115}}}, -- 1782
	solids = { -- 1787
		{ -- 1789
			x = 0, -- 1789
			w = 46, -- 1789
			h = 220, -- 1789
			y = 0, -- 1789
			depth = ____exports.OUTSIDE_DEPTH, -- 1789
			label = "闭合北城门" -- 1789
		}, -- 1789
		{ -- 1792
			x = 932, -- 1792
			w = 88, -- 1792
			h = 134, -- 1792
			y = 96, -- 1792
			depth = ____exports.OUTSIDE_DEPTH, -- 1792
			label = "台面右端城墙 · 下层可通" -- 1792
		}, -- 1792
		{ -- 1793
			x = 548, -- 1793
			w = 384, -- 1793
			h = 56, -- 1793
			y = 96, -- 1793
			depth = {min = -66, max = -58}, -- 1793
			label = "台面护栏" -- 1793
		}, -- 1793
		{ -- 1794
			x = 696, -- 1794
			w = 88, -- 1794
			h = 84, -- 1794
			y = 0, -- 1794
			depth = {min = -140, max = -58}, -- 1794
			label = "水门水道槽 · 不可涉水" -- 1794
		}, -- 1794
		{ -- 1795
			x = 700, -- 1795
			w = 12, -- 1795
			h = 84, -- 1795
			y = 0, -- 1795
			depth = {min = 55, max = 115}, -- 1795
			label = "低拱左后柱" -- 1795
		}, -- 1795
		{ -- 1796
			x = 768, -- 1796
			w = 12, -- 1796
			h = 84, -- 1796
			y = 0, -- 1796
			depth = {min = 55, max = 115}, -- 1796
			label = "低拱右后柱" -- 1796
		}, -- 1796
		{ -- 1799
			x = 2096, -- 1799
			w = 32, -- 1799
			h = 52, -- 1799
			y = 0, -- 1799
			depth = {min = -44, max = 44}, -- 1799
			label = "瓶架", -- 1799
			art = "cover_wood" -- 1799
		}, -- 1799
		{ -- 1802
			x = 2720, -- 1802
			w = 180, -- 1802
			h = 90, -- 1802
			y = 0, -- 1802
			depth = {min = -140, max = -36}, -- 1802
			label = "暗渠前排水沟 · 不可涉水" -- 1802
		}, -- 1802
		{ -- 1803
			x = 2720, -- 1803
			w = 180, -- 1803
			h = 220, -- 1803
			y = 0, -- 1803
			depth = {min = 90, max = 115}, -- 1803
			label = "暗渠后石壁" -- 1803
		}, -- 1803
		{ -- 1804
			x = 2720, -- 1804
			w = 180, -- 1804
			h = 176, -- 1804
			y = 44, -- 1804
			depth = {min = -36, max = 90}, -- 1804
			id = "village_culvert", -- 1804
			label = "右院墙暗渠涵洞 · 净高 44" -- 1804
		}, -- 1804
		{ -- 1807
			x = 3380, -- 1807
			w = 80, -- 1807
			h = 10, -- 1807
			y = 44, -- 1807
			depth = {min = -30, max = 72}, -- 1807
			label = "树根窄洞顶" -- 1807
		}, -- 1807
		{ -- 1808
			x = 3366, -- 1808
			w = 32, -- 1808
			h = 44, -- 1808
			y = 0, -- 1808
			depth = {min = 52, max = 84}, -- 1808
			label = "树根窄洞左柱" -- 1808
		}, -- 1808
		{ -- 1809
			x = 3442, -- 1809
			w = 32, -- 1809
			h = 44, -- 1809
			y = 0, -- 1809
			depth = {min = 52, max = 84}, -- 1809
			label = "树根窄洞右柱" -- 1809
		}, -- 1809
		{ -- 1810
			x = 4295, -- 1810
			w = 18, -- 1810
			h = 48, -- 1810
			y = 0, -- 1810
			depth = {min = 58, max = 92}, -- 1810
			label = "溪湾石灯座" -- 1810
		}, -- 1810
		{ -- 1813
			x = 5140, -- 1813
			w = 220, -- 1813
			h = 200, -- 1813
			y = 0, -- 1813
			depth = {min = 22, max = 110}, -- 1813
			label = "塔身左后墙 5140–5360" -- 1813
		}, -- 1813
		{ -- 1814
			x = 5400, -- 1814
			w = 30, -- 1814
			h = 120, -- 1814
			y = 0, -- 1814
			depth = ____exports.TOWER_DEPTH, -- 1814
			id = "tower_door", -- 1814
			label = "塔门 5400–5430 · E 叩两下" -- 1814
		}, -- 1814
		{ -- 1815
			x = 5400, -- 1815
			w = 6, -- 1815
			h = 120, -- 1815
			y = 0, -- 1815
			depth = {min = 55, max = 95}, -- 1815
			label = "门框左柱" -- 1815
		}, -- 1815
		{ -- 1816
			x = 5424, -- 1816
			w = 6, -- 1816
			h = 120, -- 1816
			y = 0, -- 1816
			depth = {min = 55, max = 95}, -- 1816
			label = "门框右柱" -- 1816
		}, -- 1816
		{ -- 1817
			x = 5660, -- 1817
			w = 20, -- 1817
			h = 220, -- 1817
			y = 0, -- 1817
			depth = ____exports.TOWER_DEPTH, -- 1817
			label = "塔身右墙 5660–5680" -- 1817
		}, -- 1817
		{ -- 1818
			x = 5360, -- 1818
			w = 90, -- 1818
			h = 30, -- 1818
			y = 110, -- 1818
			depth = ____exports.TOWER_DEPTH, -- 1818
			label = "门楣 5360–5450" -- 1818
		}, -- 1818
		{ -- 1819
			x = 5520, -- 1819
			w = 90, -- 1819
			h = 32, -- 1819
			y = 0, -- 1819
			depth = {min = -42, max = 42}, -- 1819
			id = "tower_desk", -- 1819
			art = "cover_wood", -- 1819
			label = "值夜桌 5520–5610 · 长按 E 交物" -- 1819
		}, -- 1819
		{ -- 1820
			x = 5620, -- 1820
			w = 40, -- 1820
			h = 8, -- 1820
			y = 120, -- 1820
			decorative = true, -- 1820
			label = "西窗 5620–5660" -- 1820
		} -- 1820
	}, -- 1820
	zones = { -- 1822
		{ -- 1823
			x0 = 2256, -- 1823
			x1 = 2288, -- 1823
			y = 0, -- 1823
			h = 6, -- 1823
			tint = 2, -- 1823
			label = "软土 2272" -- 1823
		}, -- 1823
		{ -- 1824
			x0 = 2440, -- 1824
			x1 = 2448, -- 1824
			y = 0, -- 1824
			h = 120, -- 1824
			tint = 4, -- 1824
			label = "通行线 2440" -- 1824
		}, -- 1824
		{ -- 1825
			x0 = 2532, -- 1825
			x1 = 2564, -- 1825
			y = 0, -- 1825
			h = 6, -- 1825
			tint = 4, -- 1825
			label = "铁盆 2548" -- 1825
		}, -- 1825
		{ -- 1826
			x0 = 2592, -- 1826
			x1 = 2624, -- 1826
			y = 0, -- 1826
			h = 6, -- 1826
			tint = 3, -- 1826
			label = "砖地 2608" -- 1826
		}, -- 1826
		{ -- 1827
			x0 = 2720, -- 1827
			x1 = 2900, -- 1827
			y = 0, -- 1827
			h = 6, -- 1827
			tint = 1, -- 1827
			label = "砖拱暗渠 2720–2900 · 蹲下钻" -- 1827
		}, -- 1827
		{ -- 1828
			x0 = 3380, -- 1828
			x1 = 3460, -- 1828
			y = 0, -- 1828
			h = 6, -- 1828
			tint = 2, -- 1828
			label = "树根窄洞 3380–3460 · 蹲行" -- 1828
		}, -- 1828
		{ -- 1829
			x0 = 3780, -- 1829
			x1 = 3870, -- 1829
			y = 0, -- 1829
			h = 6, -- 1829
			tint = 3, -- 1829
			label = "旧渠 3780–3870 · 可跑" -- 1829
		}, -- 1829
		{ -- 1830
			x0 = 4260, -- 1830
			x1 = 4340, -- 1830
			y = 0, -- 1830
			h = 6, -- 1830
			tint = 1, -- 1830
			label = "溪湾 4260–4340 · 水里灯" -- 1830
		}, -- 1830
		{ -- 1831
			x0 = 5360, -- 1831
			x1 = 5450, -- 1831
			y = 0, -- 1831
			h = 8, -- 1831
			tint = 4, -- 1831
			label = "门廊 5360–5450" -- 1831
		}, -- 1831
		{ -- 1832
			x0 = 5450, -- 1832
			x1 = 5660, -- 1832
			y = 0, -- 1832
			h = 8, -- 1832
			tint = 3, -- 1832
			label = "值夜室 5450–5660" -- 1832
		} -- 1832
	}, -- 1832
	arch = { -- 1834
		x0 = 700, -- 1834
		x1 = 780, -- 1834
		y = 0, -- 1834
		h = 44, -- 1834
		thickness = 12, -- 1834
		depth = {min = -58, max = 115}, -- 1834
		label = "拱 700–780 · 净高 44" -- 1834
	}, -- 1834
	arches = {{ -- 1835
		x0 = 2304, -- 1836
		x1 = 2416, -- 1836
		y = 0, -- 1836
		h = 44, -- 1836
		thickness = 6, -- 1836
		depth = ____exports.VILLAGE_TABLE_DEPTH, -- 1836
		label = "桌下 2304–2416 · 净高 44" -- 1836
	}}, -- 1836
	stairs = { -- 1838
		{ -- 1839
			x0 = 476, -- 1839
			x1 = 548, -- 1839
			y0 = 0, -- 1839
			y1 = 96, -- 1839
			steps = 5, -- 1839
			depth = {min = -75, max = 75}, -- 1839
			label = "石阶 0–96" -- 1839
		}, -- 1839
		{ -- 1840
			x0 = 1120, -- 1840
			x1 = 1240, -- 1840
			y0 = 0, -- 1840
			y1 = 64, -- 1840
			steps = 3, -- 1840
			depth = {min = -75, max = 75}, -- 1840
			label = "墙根上石阶 0–64" -- 1840
		}, -- 1840
		{ -- 1841
			x0 = 1360, -- 1841
			x1 = 1450, -- 1841
			y0 = 64, -- 1841
			y1 = 0, -- 1841
			steps = 3, -- 1841
			depth = {min = -75, max = 75}, -- 1841
			label = "墙根下石阶 64–0" -- 1841
		}, -- 1841
		{ -- 1842
			x0 = 3600, -- 1842
			x1 = 3720, -- 1842
			y0 = 22, -- 1842
			y1 = 22, -- 1842
			steps = 1, -- 1842
			crouchStep = true, -- 1842
			depth = {min = -90, max = 90}, -- 1842
			label = "矮台一 3600–3720" -- 1842
		}, -- 1842
		{ -- 1843
			x0 = 4060, -- 1843
			x1 = 4180, -- 1843
			y0 = 22, -- 1843
			y1 = 22, -- 1843
			steps = 1, -- 1843
			crouchStep = true, -- 1843
			depth = {min = -90, max = 90}, -- 1843
			label = "矮台二 4060–4180" -- 1843
		} -- 1843
	}, -- 1843
	cart = { -- 1845
		startX = 724, -- 1846
		endX = 852, -- 1847
		baseY = 96, -- 1848
		bodyW = 48, -- 1849
		bodyH = 26, -- 1850
		wheelR = 12, -- 1851
		handleOffset = 40, -- 1852
		clothSide = -1 -- 1853
	}, -- 1853
	spawns = {{x = 70, y = 0, h = 56, label = "小满 70 · 北城门外风台"}}, -- 1855
	marks = { -- 1856
		{x = 852, y = 96, kind = 1, label = "空窝 852"}, -- 1857
		{x = 800, y = 0, kind = 0, label = "洞后检查点 800"}, -- 1858
		{x = 1540, y = 0, kind = 6, label = "城外塔灯 1540"}, -- 1859
		{x = 2080, y = 0, kind = 0, label = "空村入口安全点 2080"}, -- 1860
		{x = 2548, y = 0, kind = 5, label = "铁盆落点 2548"}, -- 1861
		{x = 2608, y = 0, kind = 5, label = "砖地落点 2608"}, -- 1862
		{x = 2810, y = 0, kind = 1, label = "右墙暗渠 2810"}, -- 1863
		{x = 3060, y = 0, kind = 0, label = "密林入口安全点 3060"}, -- 1864
		{x = 4300, y = 0, kind = 6, label = "溪湾水灯 4300"}, -- 1865
		{x = 4680, y = 0, kind = 0, label = "溪岸安全点 4680"}, -- 1866
		{x = 5405, y = 0, kind = 1, label = "北塔门前 5405"}, -- 1867
		{x = 5565, y = 0, kind = 3, label = "值夜桌 5565"} -- 1868
	}, -- 1868
	dims = { -- 1870
		{x0 = 0, x1 = 460, text = "北城门外风台"}, -- 1871
		{x0 = 460, x1 = 1660, text = "城外栈台与墙根"}, -- 1872
		{x0 = 2020, x1 = 2720, text = "废弃空村"}, -- 1873
		{x0 = 2720, x1 = 2900, text = "砖拱暗渠"}, -- 1874
		{x0 = 3160, x1 = 4640, text = "北塔密林"}, -- 1875
		{x0 = 5200, x1 = 5680, text = "北塔值夜室"} -- 1876
	}, -- 1876
	scavenger = { -- 1878
		x0 = 2464, -- 1879
		x1 = 2512, -- 1880
		y = 0, -- 1881
		h = 82, -- 1882
		patrolSpeed = 40, -- 1883
		approachSpeed = 64, -- 1884
		hearTicks = 18, -- 1885
		stallTicks = 120, -- 1886
		range = 480, -- 1887
		homeX = ____exports.XIAOMAN_WORLD.scavHomeX, -- 1888
		territoryMinX = ____exports.XIAOMAN_WORLD.scavTerritoryMinX, -- 1889
		territoryMaxX = ____exports.XIAOMAN_WORLD.scavTerritoryMaxX -- 1890
	}, -- 1890
	bottle = {x = 2112, y = 52}, -- 1892
	brickX = ____exports.XIAOMAN_WORLD.villageBrickX0, -- 1893
	brickRange = {x0 = ____exports.XIAOMAN_WORLD.villageBrickX0, x1 = ____exports.XIAOMAN_WORLD.villageBrickX1}, -- 1894
	bottleBounds = {minX = 2032, maxX = 2708}, -- 1895
	basinX = ____exports.XIAOMAN_WORLD.villageBasinX, -- 1896
	softX = ____exports.XIAOMAN_WORLD.villageSoftX, -- 1897
	passLine = ____exports.XIAOMAN_WORLD.villagePassLineX, -- 1898
	story = {dog = { -- 1899
		x0 = 3700, -- 1901
		x1 = 3860, -- 1902
		speed = 56, -- 1903
		range = 300, -- 1904
		homeX = ____exports.XIAOMAN_WORLD.dogHomeX, -- 1905
		territoryMinX = ____exports.XIAOMAN_WORLD.dogTerritoryMinX, -- 1906
		territoryMaxX = ____exports.XIAOMAN_WORLD.dogTerritoryMaxX -- 1907
	}, tower = {doorX = ____exports.XIAOMAN_WORLD.towerDoorX, knockTicks = 90}} -- 1907
} -- 1907
____exports.ROOMS = { -- 1913
	____exports.PROLOGUE_ROOM, -- 1913
	____exports.STREET_ROOM, -- 1913
	____exports.S1_CROSSROAD, -- 1913
	____exports.S2_DRYGOODS, -- 1913
	____exports.S3_ARCHWAY, -- 1913
	____exports.C1_YARD, -- 1913
	____exports.C2_GRANARY, -- 1913
	____exports.CHECKPOINT_ROOM, -- 1913
	____exports.GATE_ROOM, -- 1913
	____exports.GATE_PATH_ROOM, -- 1913
	____exports.ESCORT1_ROOM, -- 1913
	____exports.ESCORT2_ROOM, -- 1913
	____exports.ESCORT3_ROOM, -- 1913
	____exports.ESCORT4_ROOM, -- 1913
	____exports.ESCORT5_ROOM, -- 1913
	____exports.OUTSIDE_ROOM, -- 1913
	____exports.VILLAGE_ROOM, -- 1913
	____exports.FOREST_ROOM, -- 1913
	____exports.TOWER_ROOM, -- 1913
	____exports.MUSEUM_ROOM, -- 1913
	____exports.CITY_NIGHT_ROOM, -- 1913
	____exports.NORTH_ROAD_ROOM, -- 1913
	____exports.XIAOMAN_JOURNEY_ROOM -- 1913
} -- 1913
function ____exports.roomIndexByKey(key) -- 1939
	return __TS__ArrayFindIndex( -- 1940
		____exports.ROOMS, -- 1940
		function(____, room) return room.key == key end -- 1940
	) -- 1940
end -- 1939
local function placeSolids(room) -- 1943
	local blocks = {} -- 1944
	for ____, solid in ipairs(room.solids) do -- 1945
		local x = solid.x + room.originX -- 1946
		if room.depth ~= nil and solid.lanes ~= nil then -- 1946
			for ____, depth in ipairs(laneFootprints(solid.lanes)) do -- 1948
				blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x, depth = depth, lanes = nil}) -- 1949
			end -- 1949
		else -- 1949
			blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x}) -- 1952
		end -- 1952
	end -- 1952
	return blocks -- 1955
end -- 1943
local function placeStairs(room) -- 1958
	local out = {} -- 1959
	for ____, stair in ipairs(room.stairs) do -- 1960
		local x0 = stair.x0 + room.originX -- 1961
		local x1 = stair.x1 + room.originX -- 1962
		if room.depth ~= nil and stair.lanes ~= nil then -- 1962
			for ____, depth in ipairs(laneFootprints(stair.lanes)) do -- 1964
				out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1, depth = depth, lanes = nil}) -- 1965
			end -- 1965
		else -- 1965
			out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1}) -- 1968
		end -- 1968
	end -- 1968
	return out -- 1971
end -- 1958
--- 把段内坐标搬进世界坐标：只加 originX，段内锚点一律不改。
-- 返回新对象，`rooms.ts` 里的常量保持可读的段内读数。
function ____exports.withOrigin(room) -- 1978
	local ox = room.originX -- 1979
	if ox == 0 then -- 1979
		return room.depth == nil and room or __TS__ObjectAssign( -- 1981
			{}, -- 1981
			room, -- 1981
			{ -- 1981
				solids = placeSolids(room), -- 1981
				stairs = placeStairs(room) -- 1981
			} -- 1981
		) -- 1981
	end -- 1981
	local function shift(x) -- 1983
		return x + ox -- 1983
	end -- 1983
	local ____room_key_38 = room.key -- 1985
	local ____room_name_39 = room.name -- 1986
	local ____room_caption_40 = room.caption -- 1987
	local ____shift_result_41 = shift(room.minX) -- 1989
	local ____shift_result_42 = shift(room.maxX) -- 1990
	local ____room_height_43 = room.height -- 1991
	local ____room_depth_44 = room.depth -- 1992
	local ____temp_9 -- 1993
	if room.depthZones == nil then -- 1993
		____temp_9 = nil -- 1993
	else -- 1993
		____temp_9 = __TS__ArrayMap( -- 1993
			room.depthZones, -- 1993
			function(____, dz) return { -- 1993
				x0 = shift(dz.x0), -- 1994
				x1 = shift(dz.x1), -- 1994
				min = dz.min, -- 1994
				max = dz.max -- 1994
			} end -- 1994
		) -- 1994
	end -- 1994
	local ____TS__ArrayMap_result_45 = __TS__ArrayMap( -- 1996
		room.floors, -- 1996
		function(____, f) return { -- 1996
			y = f.y, -- 1996
			x0 = shift(f.x0), -- 1996
			x1 = shift(f.x1), -- 1996
			depth = f.depth -- 1996
		} end -- 1996
	) -- 1996
	local ____placeSolids_result_46 = placeSolids(room) -- 1997
	local ____TS__ArrayMap_result_47 = __TS__ArrayMap( -- 1998
		room.zones, -- 1998
		function(____, z) return { -- 1998
			x0 = shift(z.x0), -- 1998
			x1 = shift(z.x1), -- 1998
			y = z.y, -- 1998
			h = z.h, -- 1998
			tint = z.tint, -- 1998
			label = z.label -- 1998
		} end -- 1998
	) -- 1998
	local ____TS__ObjectAssign_result_48 = __TS__ObjectAssign( -- 1999
		{}, -- 1999
		room.arch, -- 1999
		{ -- 1999
			x0 = shift(room.arch.x0), -- 1999
			x1 = shift(room.arch.x1) -- 1999
		} -- 1999
	) -- 1999
	local ____temp_10 -- 2000
	if room.arches == nil then -- 2000
		____temp_10 = nil -- 2000
	else -- 2000
		____temp_10 = __TS__ArrayMap( -- 2000
			room.arches, -- 2000
			function(____, a) return __TS__ObjectAssign( -- 2000
				{}, -- 2000
				a, -- 2000
				{ -- 2000
					x0 = shift(a.x0), -- 2000
					x1 = shift(a.x1) -- 2000
				} -- 2000
			) end -- 2000
		) -- 2000
	end -- 2000
	local ____placeStairs_result_49 = placeStairs(room) -- 2001
	local ____TS__ObjectAssign_result_50 = __TS__ObjectAssign( -- 2002
		{}, -- 2002
		room.cart, -- 2003
		{ -- 2002
			startX = shift(room.cart.startX), -- 2004
			endX = shift(room.cart.endX) -- 2005
		} -- 2005
	) -- 2005
	local ____TS__ArrayMap_result_51 = __TS__ArrayMap( -- 2007
		room.spawns, -- 2007
		function(____, s) return __TS__ObjectAssign( -- 2007
			{}, -- 2007
			s, -- 2007
			{x = shift(s.x)} -- 2007
		) end -- 2007
	) -- 2007
	local ____TS__ArrayMap_result_52 = __TS__ArrayMap( -- 2008
		room.marks, -- 2008
		function(____, m) return { -- 2008
			x = shift(m.x), -- 2008
			y = m.y, -- 2008
			kind = m.kind, -- 2008
			label = m.label -- 2008
		} end -- 2008
	) -- 2008
	local ____TS__ArrayMap_result_53 = __TS__ArrayMap( -- 2009
		room.dims, -- 2009
		function(____, d) return { -- 2009
			x0 = shift(d.x0), -- 2009
			x1 = shift(d.x1), -- 2009
			text = d.text -- 2009
		} end -- 2009
	) -- 2009
	local ____temp_23 -- 2010
	if room.scavenger == nil then -- 2010
		____temp_23 = nil -- 2010
	else -- 2010
		local ____shift_result_14 = shift(room.scavenger.x0) -- 2011
		local ____shift_result_15 = shift(room.scavenger.x1) -- 2011
		local ____room_scavenger_y_16 = room.scavenger.y -- 2011
		local ____room_scavenger_h_17 = room.scavenger.h -- 2011
		local ____room_scavenger_patrolSpeed_18 = room.scavenger.patrolSpeed -- 2012
		local ____room_scavenger_approachSpeed_19 = room.scavenger.approachSpeed -- 2012
		local ____room_scavenger_hearTicks_20 = room.scavenger.hearTicks -- 2013
		local ____room_scavenger_stallTicks_21 = room.scavenger.stallTicks -- 2013
		local ____room_scavenger_range_22 = room.scavenger.range -- 2013
		local ____temp_11 -- 2014
		if room.scavenger.homeX == nil then -- 2014
			____temp_11 = nil -- 2014
		else -- 2014
			____temp_11 = shift(room.scavenger.homeX) -- 2014
		end -- 2014
		local ____temp_12 -- 2015
		if room.scavenger.territoryMinX == nil then -- 2015
			____temp_12 = nil -- 2015
		else -- 2015
			____temp_12 = shift(room.scavenger.territoryMinX) -- 2015
		end -- 2015
		local ____temp_13 -- 2016
		if room.scavenger.territoryMaxX == nil then -- 2016
			____temp_13 = nil -- 2016
		else -- 2016
			____temp_13 = shift(room.scavenger.territoryMaxX) -- 2016
		end -- 2016
		____temp_23 = { -- 2010
			x0 = ____shift_result_14, -- 2011
			x1 = ____shift_result_15, -- 2011
			y = ____room_scavenger_y_16, -- 2011
			h = ____room_scavenger_h_17, -- 2011
			patrolSpeed = ____room_scavenger_patrolSpeed_18, -- 2012
			approachSpeed = ____room_scavenger_approachSpeed_19, -- 2012
			hearTicks = ____room_scavenger_hearTicks_20, -- 2013
			stallTicks = ____room_scavenger_stallTicks_21, -- 2013
			range = ____room_scavenger_range_22, -- 2013
			homeX = ____temp_11, -- 2014
			territoryMinX = ____temp_12, -- 2015
			territoryMaxX = ____temp_13 -- 2016
		} -- 2016
	end -- 2016
	local ____temp_24 -- 2018
	if room.bottle == nil then -- 2018
		____temp_24 = nil -- 2018
	else -- 2018
		____temp_24 = { -- 2018
			x = shift(room.bottle.x), -- 2018
			y = room.bottle.y -- 2018
		} -- 2018
	end -- 2018
	local ____temp_25 -- 2019
	if room.brickX == nil then -- 2019
		____temp_25 = nil -- 2019
	else -- 2019
		____temp_25 = shift(room.brickX) -- 2019
	end -- 2019
	local ____temp_26 -- 2020
	if room.brickRange == nil then -- 2020
		____temp_26 = nil -- 2020
	else -- 2020
		____temp_26 = { -- 2020
			x0 = shift(room.brickRange.x0), -- 2020
			x1 = shift(room.brickRange.x1) -- 2020
		} -- 2020
	end -- 2020
	local ____temp_27 -- 2021
	if room.bottleBounds == nil then -- 2021
		____temp_27 = nil -- 2021
	else -- 2021
		____temp_27 = { -- 2021
			minX = shift(room.bottleBounds.minX), -- 2021
			maxX = shift(room.bottleBounds.maxX) -- 2021
		} -- 2021
	end -- 2021
	local ____temp_28 -- 2022
	if room.basinX == nil then -- 2022
		____temp_28 = nil -- 2022
	else -- 2022
		____temp_28 = shift(room.basinX) -- 2022
	end -- 2022
	local ____temp_29 -- 2023
	if room.softX == nil then -- 2023
		____temp_29 = nil -- 2023
	else -- 2023
		____temp_29 = shift(room.softX) -- 2023
	end -- 2023
	local ____temp_30 -- 2024
	if room.passLine == nil then -- 2024
		____temp_30 = nil -- 2024
	else -- 2024
		____temp_30 = shift(room.passLine) -- 2024
	end -- 2024
	local ____temp_31 -- 2025
	if room.campaign == nil then -- 2025
		____temp_31 = nil -- 2025
	else -- 2025
		____temp_31 = __TS__ObjectAssign( -- 2025
			{}, -- 2025
			room.campaign, -- 2025
			{exitX = shift(room.campaign.exitX)} -- 2025
		) -- 2025
	end -- 2025
	local ____temp_32 -- 2026
	if room.pickups == nil then -- 2026
		____temp_32 = nil -- 2026
	else -- 2026
		____temp_32 = __TS__ArrayMap( -- 2026
			room.pickups, -- 2026
			function(____, p) return __TS__ObjectAssign( -- 2026
				{}, -- 2026
				p, -- 2026
				{x = shift(p.x)} -- 2026
			) end -- 2026
		) -- 2026
	end -- 2026
	local ____temp_37 -- 2027
	if room.companion == nil then -- 2027
		____temp_37 = nil -- 2027
	else -- 2027
		local ____room_companion_36 = room.companion -- 2028
		local ____temp_33 -- 2029
		if room.companion.waitX == nil then -- 2029
			____temp_33 = nil -- 2029
		else -- 2029
			____temp_33 = shift(room.companion.waitX) -- 2029
		end -- 2029
		local ____temp_34 -- 2030
		if room.companion.joinX == nil then -- 2030
			____temp_34 = nil -- 2030
		else -- 2030
			____temp_34 = shift(room.companion.joinX) -- 2030
		end -- 2030
		local ____temp_35 -- 2031
		if room.companion.groundBypass == nil then -- 2031
			____temp_35 = nil -- 2031
		else -- 2031
			____temp_35 = { -- 2031
				x0 = shift(room.companion.groundBypass.x0), -- 2032
				x1 = shift(room.companion.groundBypass.x1) -- 2032
			} -- 2032
		end -- 2032
		____temp_37 = __TS__ObjectAssign({}, ____room_companion_36, {waitX = ____temp_33, joinX = ____temp_34, groundBypass = ____temp_35}) -- 2027
	end -- 2027
	return { -- 1984
		key = ____room_key_38, -- 1985
		name = ____room_name_39, -- 1986
		caption = ____room_caption_40, -- 1987
		originX = 0, -- 1988
		minX = ____shift_result_41, -- 1989
		maxX = ____shift_result_42, -- 1990
		height = ____room_height_43, -- 1991
		depth = ____room_depth_44, -- 1992
		depthZones = ____temp_9, -- 1993
		floors = ____TS__ArrayMap_result_45, -- 1996
		solids = ____placeSolids_result_46, -- 1997
		zones = ____TS__ArrayMap_result_47, -- 1998
		arch = ____TS__ObjectAssign_result_48, -- 1999
		arches = ____temp_10, -- 2000
		stairs = ____placeStairs_result_49, -- 2001
		cart = ____TS__ObjectAssign_result_50, -- 2002
		spawns = ____TS__ArrayMap_result_51, -- 2007
		marks = ____TS__ArrayMap_result_52, -- 2008
		dims = ____TS__ArrayMap_result_53, -- 2009
		scavenger = ____temp_23, -- 2010
		bottle = ____temp_24, -- 2018
		brickX = ____temp_25, -- 2019
		brickRange = ____temp_26, -- 2020
		bottleBounds = ____temp_27, -- 2021
		basinX = ____temp_28, -- 2022
		softX = ____temp_29, -- 2023
		passLine = ____temp_30, -- 2024
		campaign = ____temp_31, -- 2025
		pickups = ____temp_32, -- 2026
		companion = ____temp_37, -- 2027
		story = shiftStory(room.story, ox) -- 2035
	} -- 2035
end -- 1978
return ____exports -- 1978