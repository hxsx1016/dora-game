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
local laneFootprints = ____depth.laneFootprints -- 8
--- 检查站：周戍把车从 640 推到 768 落入 dock，再和小满一起走到出口。
____exports.CHECKPOINT_ROOM = { -- 286
	key = "checkpoint", -- 287
	name = "检查站 · 候检区 640 + 原段 1000", -- 288
	caption = "先翻过队栏进候检区，再带小满走到柜台与安全点；末段按住 E + D 推车 128 单位入窝", -- 289
	originX = 640, -- 291
	minX = -640, -- 292
	maxX = 1000, -- 293
	height = 210, -- 294
	depth = LANE_ROAD, -- 295
	floors = {{y = 0, x0 = -640, x1 = 1000}}, -- 296
	solids = {{ -- 297
		x = -430, -- 299
		w = 180, -- 299
		h = 28, -- 299
		y = 0, -- 299
		label = "队栏 -430–-250 · 高 28", -- 299
		lanes = {"lower", "middle"}, -- 299
		art = "fence" -- 299
	}, { -- 301
		x = 240, -- 301
		w = 100, -- 301
		h = 44, -- 301
		y = 0, -- 301
		label = "柜台 240–340 · 高 44", -- 301
		lanes = {"lower", "middle"}, -- 301
		art = "cover_wood" -- 301
	}, { -- 302
		x = 890, -- 302
		w = 36, -- 302
		h = 122, -- 302
		y = 0, -- 302
		label = "检查站出口门柱", -- 302
		lanes = {"lower", "upper"}, -- 302
		art = "gate_post" -- 302
	}}, -- 302
	zones = {{ -- 304
		x0 = 380, -- 304
		x1 = 560, -- 304
		y = 0, -- 304
		h = 120, -- 304
		tint = 1, -- 304
		label = "危险段 380–560" -- 304
	}}, -- 304
	arch = { -- 305
		x0 = 0, -- 305
		x1 = 0, -- 305
		y = 0, -- 305
		h = 0, -- 305
		label = "" -- 305
	}, -- 305
	stairs = {}, -- 306
	cart = { -- 307
		startX = 640, -- 308
		endX = 768, -- 309
		baseY = 0, -- 310
		depth = LANE_DEPTH.middle, -- 311
		bodyW = 48, -- 312
		bodyH = 26, -- 313
		wheelR = 12, -- 314
		handleOffset = -40, -- 315
		clothSide = -1 -- 316
	}, -- 316
	spawns = {{x = -600, y = 0, h = 56, label = "小满 -600（世界 40）"}, {x = -560, y = 0, h = 88, label = "周戍 -560（世界 80）"}}, -- 318
	marks = {{x = 264, y = 0, kind = 1, label = "安全锚 264"}, {x = 768, y = 0, kind = 1, label = "dock 768"}, {x = 860, y = 0, kind = 2, label = "双人出口 792–928"}}, -- 322
	dims = {{x0 = 240, x1 = 340, text = "柜台 100"}, {x0 = 640, x1 = 768, text = "推车 128 · 左柄 E+D"}, {x0 = 792, x1 = 928, text = "出口 136"}} -- 327
} -- 327
____exports.OUTSIDE_DEPTH = {min = -140, max = 115} -- 335
____exports.OUTSIDE_ARCH_OPEN_DEPTH = {min = -58, max = 55} -- 336
____exports.VILLAGE_DEPTH = {min = -130, max = 95} -- 337
____exports.VILLAGE_TABLE_DEPTH = {min = -42, max = 42} -- 338
____exports.FOREST_DEPTH = {min = -140, max = 100} -- 339
____exports.TOWER_DEPTH = {min = -108, max = 110} -- 340
function ____exports.isChild3DRoom(key) -- 342
	return key == "outside" or key == "village" or key == "forest" or key == "tower" -- 343
end -- 342
____exports.SCAVENGER_DEPTH = -2 -- 347
____exports.DOG_DEPTH = 6 -- 348
____exports.CULVERT = { -- 349
	left = 564, -- 349
	right = 636, -- 349
	front = 30, -- 349
	back = 95, -- 349
	clearance = 44 -- 349
} -- 349
____exports.CULVERT_WALLS = {{ -- 350
	x = 556, -- 351
	w = 8, -- 351
	y = 0, -- 351
	h = 56, -- 351
	depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 351
	label = "暗渠左壁" -- 351
}, { -- 352
	x = ____exports.CULVERT.right, -- 352
	w = 8, -- 352
	y = 0, -- 352
	h = 56, -- 352
	depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 352
	label = "暗渠右壁" -- 352
}} -- 352
--- 城外：同一剖面里同时看上层手柄与下层拱口，这是 D1 要交的那张图。
____exports.OUTSIDE_ROOM = { -- 356
	key = "outside", -- 357
	name = "城外 · 台面 y=96 / 墙根 1240", -- 358
	caption = "走到红布车右侧，按住 E+D 拉车入窝。回左边下石阶，按住 Ctrl 蹲过矮拱，再沿墙根去找塔灯。", -- 359
	originX = 0, -- 361
	minX = 0, -- 362
	maxX = 1240, -- 363
	height = 230, -- 364
	depth = ____exports.OUTSIDE_DEPTH, -- 365
	floors = {{y = 0, x0 = 0, x1 = 1240}, {y = 96, x0 = 128, x1 = 512, depth = {min = -60, max = ____exports.OUTSIDE_DEPTH.max}}, {y = 64, x0 = 820, x1 = 940, depth = {min = -130, max = ____exports.OUTSIDE_DEPTH.max}}}, -- 366
	solids = { -- 371
		{ -- 373
			x = 512, -- 373
			w = 88, -- 373
			h = 134, -- 373
			y = 96, -- 373
			depth = ____exports.OUTSIDE_DEPTH, -- 373
			label = "台面右端城墙 · 下层可通" -- 373
		}, -- 373
		{ -- 374
			x = 0, -- 374
			w = 40, -- 374
			h = 96, -- 374
			y = 0, -- 374
			depth = ____exports.OUTSIDE_DEPTH, -- 374
			label = "街口" -- 374
		}, -- 374
		{ -- 375
			x = 1200, -- 375
			w = 40, -- 375
			h = 140, -- 375
			y = 0, -- 375
			depth = ____exports.OUTSIDE_DEPTH, -- 375
			label = "墙根尽头" -- 375
		}, -- 375
		{ -- 377
			x = 128, -- 377
			w = 384, -- 377
			h = 56, -- 377
			y = 96, -- 377
			depth = {min = -66, max = -58}, -- 377
			label = "台面护栏" -- 377
		}, -- 377
		{ -- 379
			x = 276, -- 379
			w = 88, -- 379
			h = 84, -- 379
			y = 0, -- 379
			depth = {min = ____exports.OUTSIDE_DEPTH.min, max = -58}, -- 379
			label = "水门水道槽 · 不可涉水" -- 379
		}, -- 379
		{ -- 380
			x = 280, -- 380
			w = 12, -- 380
			h = 84, -- 380
			y = 0, -- 380
			depth = {min = 55, max = ____exports.OUTSIDE_DEPTH.max}, -- 380
			label = "低拱左后柱" -- 380
		}, -- 380
		{ -- 381
			x = 348, -- 381
			w = 12, -- 381
			h = 84, -- 381
			y = 0, -- 381
			depth = {min = 55, max = ____exports.OUTSIDE_DEPTH.max}, -- 381
			label = "低拱右后柱" -- 381
		} -- 381
	}, -- 381
	zones = {}, -- 383
	arch = { -- 384
		x0 = 280, -- 384
		x1 = 360, -- 384
		y = 0, -- 384
		h = 44, -- 384
		thickness = 12, -- 384
		depth = {min = -58, max = ____exports.OUTSIDE_DEPTH.max}, -- 384
		label = "拱 280–360 · 净高 44" -- 384
	}, -- 384
	stairs = {{ -- 385
		x0 = 56, -- 386
		x1 = 128, -- 386
		y0 = 0, -- 386
		y1 = 96, -- 386
		steps = 5, -- 386
		depth = {min = -75, max = 75}, -- 386
		label = "石阶 0–96（每级 19.2 可直走）" -- 386
	}, { -- 387
		x0 = 700, -- 387
		x1 = 820, -- 387
		y0 = 0, -- 387
		y1 = 64, -- 387
		steps = 3, -- 387
		depth = {min = -75, max = 75}, -- 387
		label = "墙根石阶 0 / 16 / 32 / 48 / 64" -- 387
	}}, -- 387
	cart = { -- 389
		startX = 304, -- 390
		endX = 432, -- 391
		baseY = 96, -- 392
		bodyW = 48, -- 393
		bodyH = 26, -- 394
		wheelR = 12, -- 395
		handleOffset = 40, -- 396
		clothSide = -1 -- 397
	}, -- 397
	spawns = {{x = 160, y = 96, h = 56, label = "小满 160"}}, -- 399
	marks = { -- 400
		{x = 432, y = 96, kind = 1, label = "空窝 432"}, -- 401
		{x = 380, y = 0, kind = 0, label = "洞后检查点 380"}, -- 402
		{x = 520, y = 96, kind = 3, label = "石阶光 · 回首红布"}, -- 403
		{x = 820, y = 64, kind = 3, label = "墙根石阶顶 820"}, -- 404
		{x = 1120, y = 64, kind = 6, label = "塔灯 1120"} -- 405
	}, -- 405
	dims = {{x0 = 304, x1 = 432, text = "红布车入窝 · 右柄 E+D"}, {x0 = 128, x1 = 512, text = "台面 384"}, {x0 = 280, x1 = 360, text = "拱 80"}, {x0 = 600, x1 = 1240, text = "墙根 640"}} -- 407
} -- 407
local ____temp_1 = {{y = 0, x0 = 0, x1 = 720}} -- 428
local ____array_0 = __TS__SparseArrayNew( -- 428
	{ -- 430
		x = 0, -- 430
		w = 30, -- 430
		h = 220, -- 430
		y = 0, -- 430
		depth = ____exports.VILLAGE_DEPTH, -- 430
		label = "左院墙" -- 430
	}, -- 430
	{ -- 431
		x = 96, -- 431
		w = 32, -- 431
		h = 52, -- 431
		y = 0, -- 431
		depth = {min = -44, max = 44}, -- 431
		label = "瓶架", -- 431
		art = "cover_wood" -- 431
	}, -- 431
	table.unpack(____exports.CULVERT_WALLS) -- 433
) -- 433
__TS__SparseArrayPush(____array_0, { -- 434
	x = ____exports.CULVERT.left, -- 434
	w = ____exports.CULVERT.right - ____exports.CULVERT.left, -- 434
	y = ____exports.CULVERT.clearance, -- 434
	h = 12, -- 434
	depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 434
	label = "暗渠横梁" -- 434
}, { -- 435
	x = 672, -- 435
	w = 48, -- 435
	h = 96, -- 435
	y = 0, -- 435
	depth = ____exports.VILLAGE_DEPTH, -- 435
	label = "院墙" -- 435
}) -- 435
--- 村口：瓶架 112、观察位 160、木桌 304–416（真实 3D 占位 depth [-42,+42]，桌下净高 44，桌前可绕但暴露）、
-- 第一院通行线 440、软土 272、砖地 608、拾荒者巡逻 464–512（支持跨纵深警戒与追捕）。
____exports.VILLAGE_ROOM = { -- 419
	key = "village", -- 420
	originX = 0, -- 421
	name = "村口 · 架、桌、砖地", -- 422
	caption = "点 E 拾瓶，按住 F 瞄，松手投；引开拾荒者后可钻桌下隐蔽，也可趁隙从桌前绕过", -- 423
	minX = 0, -- 424
	maxX = 720, -- 425
	height = 200, -- 426
	depth = ____exports.VILLAGE_DEPTH, -- 427
	floors = ____temp_1, -- 428
	solids = {__TS__SparseArraySpread(____array_0)}, -- 429
	zones = { -- 437
		{ -- 438
			x0 = 256, -- 438
			x1 = 288, -- 438
			y = 0, -- 438
			h = 6, -- 438
			tint = 2, -- 438
			label = "软土 272" -- 438
		}, -- 438
		{ -- 439
			x0 = 440, -- 439
			x1 = 448, -- 439
			y = 0, -- 439
			h = 120, -- 439
			tint = 4, -- 439
			label = "通行线 440" -- 439
		}, -- 439
		{ -- 440
			x0 = 532, -- 440
			x1 = 564, -- 440
			y = 0, -- 440
			h = 6, -- 440
			tint = 4, -- 440
			label = "铁盆 548" -- 440
		}, -- 440
		{ -- 441
			x0 = 592, -- 441
			x1 = 624, -- 441
			y = 0, -- 441
			h = 6, -- 441
			tint = 3, -- 441
			label = "砖地 608" -- 441
		}, -- 441
		{ -- 442
			x0 = 560, -- 442
			x1 = 640, -- 442
			y = 0, -- 442
			h = 6, -- 442
			tint = 1, -- 442
			label = "暗渠口 560–640 · 蹲下钻" -- 442
		} -- 442
	}, -- 442
	arch = { -- 444
		x0 = 304, -- 444
		x1 = 416, -- 444
		y = 0, -- 444
		h = 44, -- 444
		thickness = 6, -- 444
		depth = ____exports.VILLAGE_TABLE_DEPTH, -- 444
		label = "桌下 304–416 · 净高 44" -- 444
	}, -- 444
	stairs = {}, -- 445
	cart = { -- 446
		startX = 0, -- 446
		endX = 0, -- 446
		baseY = 0, -- 446
		bodyW = 0, -- 446
		bodyH = 0, -- 446
		wheelR = 0, -- 446
		handleOffset = 0, -- 446
		clothSide = 1 -- 446
	}, -- 446
	spawns = {{x = 160, y = 0, h = 56, label = "小满 160"}}, -- 447
	marks = {{x = 548, y = 0, kind = 5, label = "铁盆落点 548"}, {x = 608, y = 0, kind = 5, label = "砖地落点 608"}, {x = 440, y = 0, kind = 4, label = "通行线 440"}, {x = 600, y = 0, kind = 1, label = "暗渠口 600"}}, -- 448
	dims = {{x0 = 96, x1 = 128, text = "瓶架"}, {x0 = 304, x1 = 416, text = "桌下 112"}, {x0 = 464, x1 = 512, text = "巡逻 48"}, {x0 = 560, x1 = 640, text = "暗渠 80"}}, -- 454
	scavenger = { -- 460
		x0 = 464, -- 461
		x1 = 512, -- 462
		y = 0, -- 463
		h = 82, -- 464
		patrolSpeed = 40, -- 465
		approachSpeed = 64, -- 466
		hearTicks = 18, -- 467
		stallTicks = 120, -- 468
		range = 480 -- 469
	}, -- 469
	bottle = {x = 112, y = 52}, -- 471
	brickX = 608, -- 472
	basinX = 548, -- 473
	softX = 272, -- 474
	passLine = 440 -- 475
} -- 475
--- 剧本锚点跟着 originX 一起搬，判定仍读世界坐标。
local function shiftStory(story, ox) -- 479
	if story == nil then -- 480
		return nil -- 481
	end -- 481
	if ox == 0 then -- 483
		return story -- 484
	end -- 484
	local out = {} -- 486
	if story.prologue ~= nil then -- 487
		out.prologue = {giveReach = story.prologue.giveReach} -- 488
	end -- 488
	if story.gate ~= nil then -- 490
		out.gate = { -- 491
			winchX = story.gate.winchX + ox, -- 492
			waitX = story.gate.waitX + ox, -- 493
			doorX = story.gate.doorX + ox, -- 494
			exitX = story.gate.exitX + ox, -- 495
			holdTicks = story.gate.holdTicks -- 496
		} -- 496
	end -- 496
	if story.gatepath ~= nil then -- 499
		out.gatepath = {carryX = story.gatepath.carryX + ox, exitX = story.gatepath.exitX + ox, next = story.gatepath.next} -- 500
	end -- 500
	if story.dog ~= nil then -- 506
		out.dog = {x0 = story.dog.x0 + ox, x1 = story.dog.x1 + ox, speed = story.dog.speed, range = story.dog.range} -- 507
	end -- 507
	if story.museum ~= nil then -- 509
		out.museum = {cabinetX = story.museum.cabinetX + ox, hallX = story.museum.hallX + ox, lampX = story.museum.lampX + ox, exitX = story.museum.exitX + ox} -- 510
	end -- 510
	if story.tower ~= nil then -- 517
		out.tower = {doorX = story.tower.doorX + ox, knockTicks = story.tower.knockTicks} -- 518
	end -- 518
	return out -- 520
end -- 479
--- 序章：周戍在废墟里找到藏在倒柜后的小满，走近点 E 递出指南针（纸条夹在针套里）。
-- 递完她开始跟随，两人一起走进街道。
____exports.PROLOGUE_ROOM = { -- 527
	key = "prologue", -- 528
	originX = 0, -- 529
	name = "序章 · 倒柜后", -- 530
	caption = "周戍持红布袋与铜腰牌，小满藏在倒柜后；走近点 E 递过去，托孤纸条折进袋里，她开始跟随", -- 531
	minX = 0, -- 532
	maxX = 720, -- 533
	height = 200, -- 534
	depth = LANE_ROAD, -- 535
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 536
	solids = { -- 537
		{ -- 538
			x = 152, -- 538
			w = 98, -- 538
			h = 32, -- 538
			y = 0, -- 538
			label = "倒柜 152–250 · 高 32", -- 538
			lanes = {"lower", "middle"}, -- 538
			art = "cover_wood" -- 538
		}, -- 538
		{ -- 539
			x = 648, -- 539
			w = 30, -- 539
			h = 118, -- 539
			y = 0, -- 539
			label = "出口门柱", -- 539
			lanes = {"lower", "upper"}, -- 539
			art = "gate_post" -- 539
		}, -- 539
		{ -- 540
			x = 344, -- 540
			w = 32, -- 540
			h = 78, -- 540
			y = 0, -- 540
			label = "石柱", -- 540
			lanes = {"lower", "middle"}, -- 540
			art = "wall" -- 540
		}, -- 540
		{ -- 541
			x = 56, -- 541
			w = 44, -- 541
			h = 18, -- 541
			y = 0, -- 541
			label = "侧灶 56–100 · 高 18", -- 541
			decorative = true, -- 541
			art = "stove_hearth" -- 541
		}, -- 541
		{ -- 542
			x = 396, -- 542
			w = 34, -- 542
			h = 12, -- 542
			y = 0, -- 542
			label = "井沿 396–430 · 高 12", -- 542
			decorative = true, -- 542
			art = "well" -- 542
		}, -- 542
		{ -- 543
			x = 470, -- 543
			w = 40, -- 543
			h = 26, -- 543
			y = 0, -- 543
			label = "后院矮墙 470–510 · 高 26", -- 543
			lanes = {"lower"}, -- 543
			art = "cover_stone" -- 543
		} -- 543
	}, -- 543
	zones = {{ -- 545
		x0 = 380, -- 546
		x1 = 470, -- 546
		y = 0, -- 546
		h = 6, -- 546
		tint = 2, -- 546
		label = "后院旧井 380–470" -- 546
	}}, -- 546
	arch = { -- 548
		x0 = 0, -- 548
		x1 = 0, -- 548
		y = 0, -- 548
		h = 0, -- 548
		label = "" -- 548
	}, -- 548
	stairs = {}, -- 549
	cart = { -- 550
		startX = 0, -- 550
		endX = 0, -- 550
		baseY = 0, -- 550
		bodyW = 0, -- 550
		bodyH = 0, -- 550
		wheelR = 0, -- 550
		handleOffset = 0, -- 550
		clothSide = 1 -- 550
	}, -- 550
	spawns = {{x = 80, y = 0, h = 88, label = "周戍 80"}, {x = 300, y = 0, h = 56, label = "小满 300 · 柜子后面"}}, -- 551
	marks = {{x = 300, y = 0, kind = 1, label = "柜后 300"}, {x = 430, y = 0, kind = 7, label = "旧井 430"}, {x = 660, y = 0, kind = 0, label = "门口中路 660"}}, -- 555
	dims = {{x0 = 152, x1 = 250, text = "倒柜 98"}, {x0 = 648, x1 = 678, text = "门柱 30"}}, -- 560
	story = {prologue = {giveReach = 46}} -- 564
} -- 564
--- 街道：两人已经同行，第一次交火在街心柜台后，打完把柜台敲两下算解除。
-- 一路走到检查站入口，提交进度后进入检查站。
____exports.STREET_ROOM = { -- 571
	key = "street", -- 572
	originX = 0, -- 573
	name = "街道 · 柜台与交火", -- 574
	caption = "小满跟着走；街心柜台后有两名敌兵，点鼠标射击，清掉后一起走到检查站入口", -- 575
	minX = 0, -- 576
	maxX = 1000, -- 577
	height = 210, -- 578
	depth = LANE_ROAD, -- 579
	floors = {{y = 0, x0 = 0, x1 = 1000}}, -- 580
	solids = {{ -- 581
		x = 300, -- 582
		w = 100, -- 582
		h = 44, -- 582
		y = 0, -- 582
		label = "街心柜台 300–400 · 高 44", -- 582
		lanes = {"lower", "middle"}, -- 582
		art = "cover_wood" -- 582
	}, { -- 583
		x = 620, -- 583
		w = 60, -- 583
		h = 36, -- 583
		y = 0, -- 583
		label = "街边矮墙 620", -- 583
		lanes = {"upper"}, -- 583
		art = "cover_stone" -- 583
	}, { -- 584
		x = 892, -- 584
		w = 40, -- 584
		h = 120, -- 584
		y = 0, -- 584
		label = "检查站门柱", -- 584
		lanes = {"lower", "upper"}, -- 584
		art = "gate_post" -- 584
	}}, -- 584
	zones = {}, -- 586
	arch = { -- 587
		x0 = 0, -- 587
		x1 = 0, -- 587
		y = 0, -- 587
		h = 0, -- 587
		label = "" -- 587
	}, -- 587
	stairs = {}, -- 588
	cart = { -- 589
		startX = 0, -- 589
		endX = 0, -- 589
		baseY = 0, -- 589
		bodyW = 0, -- 589
		bodyH = 0, -- 589
		wheelR = 0, -- 589
		handleOffset = 0, -- 589
		clothSide = 1 -- 589
	}, -- 589
	spawns = {{x = 100, y = 0, h = 88, label = "周戍 100"}, {x = 60, y = 0, h = 56, label = "小满 60"}}, -- 590
	marks = {{x = 900, y = 0, kind = 0, label = "检查站入口 900"}, {x = 520, y = 0, kind = 3, label = "街心 520"}}, -- 594
	dims = {{x0 = 300, x1 = 400, text = "柜台 100"}, {x0 = 900, x1 = 1000, text = "入口 100"}} -- 598
} -- 598
--- 城门：周戍把小满送到门洞等待点，自己回到绞盘；两人就位后开始 45 秒守点。
-- 守满后玩家走到门边按 E 送别，接着是数到二十与交权。
____exports.GATE_ROOM = { -- 608
	key = "gate", -- 609
	originX = 0, -- 610
	name = "城门 · 45 秒守点", -- 611
	caption = "小满到门洞 960、周戍贴住绞盘 118，两人就位开始 45 秒；守满走到门边按 E 送她", -- 612
	minX = 0, -- 613
	maxX = 1200, -- 614
	height = 240, -- 615
	depth = LANE_ROAD, -- 616
	floors = {{y = 0, x0 = 0, x1 = 1200}}, -- 617
	solids = { -- 618
		{ -- 619
			x = 40, -- 619
			w = 60, -- 619
			h = 60, -- 619
			y = 0, -- 619
			label = "绞盘 40–100 · 高 60", -- 619
			lanes = {"middle"}, -- 619
			art = "winch" -- 619
		}, -- 619
		{ -- 620
			x = 520, -- 620
			w = 80, -- 620
			h = 44, -- 620
			y = 0, -- 620
			label = "街垒 520 · 高 44", -- 620
			lanes = {"middle", "upper"}, -- 620
			art = "cover_stone" -- 620
		}, -- 620
		{ -- 621
			x = 840, -- 621
			w = 24, -- 621
			h = 160, -- 621
			y = 0, -- 621
			label = "城门左门柱", -- 621
			lanes = {"lower", "upper"}, -- 621
			art = "gate_post" -- 621
		}, -- 621
		{ -- 622
			x = 1016, -- 622
			w = 24, -- 622
			h = 160, -- 622
			y = 0, -- 622
			label = "城门右门柱", -- 622
			lanes = {"lower", "upper"}, -- 622
			art = "gate_post" -- 622
		}, -- 622
		{ -- 623
			x = 1040, -- 623
			w = 160, -- 623
			h = 180, -- 623
			y = 0, -- 623
			label = "门洞右墙 1040", -- 623
			depth = LANE_ROAD, -- 623
			art = "wall" -- 623
		}, -- 623
		{ -- 624
			x = 840, -- 624
			w = 200, -- 624
			h = 56, -- 624
			y = 160, -- 624
			label = "门楣 840–1040", -- 624
			depth = LANE_ROAD, -- 624
			art = "wall" -- 624
		} -- 624
	}, -- 624
	zones = {{ -- 626
		x0 = 860, -- 627
		x1 = 1000, -- 627
		y = 0, -- 627
		h = 8, -- 627
		tint = 4, -- 627
		label = "门洞 860–1000" -- 627
	}}, -- 627
	arch = { -- 629
		x0 = 0, -- 629
		x1 = 0, -- 629
		y = 0, -- 629
		h = 0, -- 629
		label = "" -- 629
	}, -- 629
	stairs = {}, -- 630
	cart = { -- 631
		startX = 0, -- 631
		endX = 0, -- 631
		baseY = 0, -- 631
		bodyW = 0, -- 631
		bodyH = 0, -- 631
		wheelR = 0, -- 631
		handleOffset = 0, -- 631
		clothSide = 1 -- 631
	}, -- 631
	spawns = {{x = 130, y = 0, h = 88, label = "周戍 130"}, {x = 150, y = 0, h = 56, label = "小满 150"}}, -- 632
	marks = {{x = 118, y = 0, kind = 1, label = "绞盘站位 118"}, {x = 960, y = 0, kind = 1, label = "门洞等待点 960"}, {x = 860, y = 0, kind = 3, label = "门边 860"}, {x = 990, y = 0, kind = 3, label = "出门 990"}}, -- 636
	dims = {{x0 = 40, x1 = 100, text = "绞盘 60"}, {x0 = 840, x1 = 1040, text = "门洞 200"}}, -- 642
	story = {gate = { -- 648
		winchX = 118, -- 648
		waitX = 960, -- 648
		doorX = 860, -- 648
		exitX = 990, -- 648
		holdTicks = 2700 -- 648
	}} -- 648
} -- 648
--- 城外巷路：男主线牵手成功后的可操控起步段。
-- 
-- 侧向跟拍，两人先牵着手过一段平路（0–780），到高石阶 780–860 抬 48 后
-- 进入下一段入口（860 平台）。上背与护送试炼发生在后续段，本房只交付
-- 「交回移动」之后的同行控制。
____exports.GATE_PATH_ROOM = { -- 658
	key = "gatepath", -- 659
	originX = 0, -- 660
	name = "城外巷路 · 兄妹同行", -- 661
	caption = "牵着手沿平路往北；到高石阶前停住，下一段从这里接背上她", -- 662
	minX = 0, -- 663
	maxX = 1040, -- 664
	height = 220, -- 665
	depth = {min = -28, max = 28}, -- 666
	floors = {{y = 0, x0 = 0, x1 = 1040}, {y = 48, x0 = 860, x1 = 1040}}, -- 667
	solids = {{ -- 671
		x = 0, -- 672
		w = 60, -- 672
		h = 180, -- 672
		y = 0, -- 672
		label = "城门内墙背影 0–60", -- 672
		depth = {min = -28, max = 28}, -- 672
		art = "wall" -- 672
	}, { -- 673
		x = 560, -- 673
		w = 44, -- 673
		h = 28, -- 673
		y = 0, -- 673
		label = "倒石 560 · 高 28", -- 673
		depth = {min = -28, max = -4}, -- 673
		art = "cover_stone" -- 673
	}, { -- 674
		x = 1000, -- 674
		w = 40, -- 674
		h = 200, -- 674
		y = 0, -- 674
		label = "巷尾石壁 1000", -- 674
		depth = {min = -28, max = 28}, -- 674
		art = "wall" -- 674
	}}, -- 674
	zones = {{ -- 676
		x0 = 860, -- 677
		x1 = 1000, -- 677
		y = 48, -- 677
		h = 6, -- 677
		tint = 4, -- 677
		label = "高石阶平台 860–1000" -- 677
	}}, -- 677
	arch = { -- 679
		x0 = 0, -- 679
		x1 = 0, -- 679
		y = 0, -- 679
		h = 0, -- 679
		label = "" -- 679
	}, -- 679
	stairs = {{ -- 680
		x0 = 780, -- 681
		x1 = 860, -- 681
		y0 = 0, -- 681
		y1 = 48, -- 681
		steps = 3, -- 681
		label = "高石阶 0 / 16 / 32 / 48", -- 681
		depth = {min = -28, max = 28} -- 681
	}}, -- 681
	cart = { -- 683
		startX = 0, -- 683
		endX = 0, -- 683
		baseY = 0, -- 683
		bodyW = 0, -- 683
		bodyH = 0, -- 683
		wheelR = 0, -- 683
		handleOffset = 0, -- 683
		clothSide = 1 -- 683
	}, -- 683
	spawns = {{x = 120, y = 0, h = 88, label = "周戍 120"}, {x = 150, y = 0, h = 56, label = "小满 150"}}, -- 684
	marks = {{x = 120, y = 0, kind = 1, label = "牵头起步 120"}, {x = 520, y = 0, kind = 3, label = "袖口红布 520"}, {x = 840, y = 0, kind = 0, label = "高石阶前 840"}, {x = 980, y = 48, kind = 0, label = "下一段入口 980"}}, -- 688
	dims = {{x0 = 0, x1 = 560, text = "平路 560"}, {x0 = 780, x1 = 860, text = "高石阶 80 · 抬 48"}, {x0 = 860, x1 = 1000, text = "平台 140"}}, -- 694
	story = {gatepath = {carryX = 840, exitX = 955, next = "escort1"}} -- 699
} -- 699
____exports.FOREST_BURROW = { -- 702
	x = 300, -- 702
	w = 80, -- 702
	h = 10, -- 702
	y = 44, -- 702
	depth = {min = -30, max = 72}, -- 702
	label = "树根窄洞顶" -- 702
} -- 702
--- 北塔森林：小满独自走。草后可以等，狗听见脚步会转耳朵、赶来、停一会儿再回线。
-- 最后一段从林缘自己选时机走到灯下门廊。
____exports.FOREST_ROOM = { -- 708
	key = "forest", -- 709
	originX = 0, -- 710
	name = "北塔森林 · 草与狗", -- 711
	caption = "狗对动静比人快：草后等、Shift 慢走、蹲着过；林缘 1450 走到灯下门廊", -- 712
	minX = 0, -- 713
	maxX = 1600, -- 714
	height = 200, -- 715
	depth = ____exports.FOREST_DEPTH, -- 716
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 717
	solids = { -- 718
		____exports.FOREST_BURROW, -- 718
		{ -- 720
			x = 286, -- 720
			w = 32, -- 720
			h = 44, -- 720
			y = 0, -- 720
			depth = {min = 52, max = 84}, -- 720
			label = "树根窄洞左柱" -- 720
		}, -- 720
		{ -- 721
			x = 362, -- 721
			w = 32, -- 721
			h = 44, -- 721
			y = 0, -- 721
			depth = {min = 52, max = 84}, -- 721
			label = "树根窄洞右柱" -- 721
		}, -- 721
		{ -- 722
			x = 1215, -- 722
			w = 18, -- 722
			h = 48, -- 722
			y = 0, -- 722
			depth = {min = 58, max = 92}, -- 722
			label = "溪湾石灯座" -- 722
		}, -- 722
		{ -- 723
			x = 1560, -- 723
			w = 40, -- 723
			h = 160, -- 723
			y = 0, -- 723
			depth = ____exports.FOREST_DEPTH, -- 723
			label = "林缘 1560" -- 723
		} -- 723
	}, -- 723
	zones = {{ -- 725
		x0 = 300, -- 726
		x1 = 380, -- 726
		y = 0, -- 726
		h = 6, -- 726
		tint = 2, -- 726
		label = "树根窄洞 300–380 · 蹲行" -- 726
	}, { -- 727
		x0 = 700, -- 727
		x1 = 790, -- 727
		y = 0, -- 727
		h = 6, -- 727
		tint = 3, -- 727
		label = "旧渠 700–790 · 可跑" -- 727
	}, { -- 728
		x0 = 1180, -- 728
		x1 = 1260, -- 728
		y = 0, -- 728
		h = 6, -- 728
		tint = 1, -- 728
		label = "溪湾 1180–1260 · 水里灯" -- 728
	}, { -- 729
		x0 = 1400, -- 729
		x1 = 1470, -- 729
		y = 0, -- 729
		h = 6, -- 729
		tint = 4, -- 729
		label = "林边 1400–1470" -- 729
	}}, -- 729
	arch = { -- 731
		x0 = 0, -- 731
		x1 = 0, -- 731
		y = 0, -- 731
		h = 0, -- 731
		label = "" -- 731
	}, -- 731
	stairs = {{ -- 732
		x0 = 520, -- 733
		x1 = 640, -- 733
		y0 = 22, -- 733
		y1 = 22, -- 733
		steps = 1, -- 733
		crouchStep = true, -- 733
		depth = {min = -90, max = 90}, -- 733
		label = "矮台 520–640 · 高 22" -- 733
	}, { -- 734
		x0 = 980, -- 734
		x1 = 1100, -- 734
		y0 = 22, -- 734
		y1 = 22, -- 734
		steps = 1, -- 734
		crouchStep = true, -- 734
		depth = {min = -90, max = 90}, -- 734
		label = "矮台 980–1100 · 高 22" -- 734
	}}, -- 734
	cart = { -- 736
		startX = 0, -- 736
		endX = 0, -- 736
		baseY = 0, -- 736
		bodyW = 0, -- 736
		bodyH = 0, -- 736
		wheelR = 0, -- 736
		handleOffset = 0, -- 736
		clothSide = 1 -- 736
	}, -- 736
	spawns = {{x = 120, y = 0, h = 56, label = "小满 120"}}, -- 737
	marks = {{x = 1450, y = 0, kind = 0, label = "林边安全点 1450"}, {x = 620, y = 0, kind = 3, label = "矮台 620"}, {x = 1220, y = 0, kind = 6, label = "溪湾水里灯 1220"}}, -- 738
	dims = {{x0 = 300, x1 = 380, text = "窄洞 80 · 蹲"}, {x0 = 700, x1 = 790, text = "旧渠 90 · 跑"}, {x0 = 1180, x1 = 1260, text = "溪湾 80"}, {x0 = 1400, x1 = 1470, text = "林边 70"}}, -- 743
	story = {dog = {x0 = 620, x1 = 780, speed = 56, range = 300}} -- 749
} -- 749
____exports.TOWER_DESK = { -- 752
	x = 560, -- 752
	w = 90, -- 752
	h = 32, -- 752
	y = 0, -- 752
	depth = {min = -42, max = 42}, -- 752
	id = "tower_desk", -- 752
	art = "cover_wood", -- 752
	label = "值夜桌 560–650 · 长按 E 交物" -- 752
} -- 752
--- 塔门与尾声：小满走到门前，按一次 E 敲两下；守卫开门接过针套和纸条，
-- 在登记簿里给下一个人留出一行空白。片尾可以再玩。
____exports.TOWER_ROOM = { -- 758
	key = "tower", -- 759
	originX = 0, -- 760
	name = "北塔塔门与值夜室 · 尾声", -- 761
	caption = "门前点 E 叩两下；守卒回叩开门后跨过门槛，到桌前长按 E 交红布袋、铜腰牌与纸条", -- 762
	minX = 0, -- 763
	maxX = 720, -- 764
	height = 220, -- 765
	depth = ____exports.TOWER_DEPTH, -- 766
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 767
	solids = { -- 768
		{ -- 769
			x = 180, -- 769
			w = 210, -- 769
			h = 200, -- 769
			y = 0, -- 769
			depth = ____exports.TOWER_DEPTH, -- 769
			label = "塔身左 180–390" -- 769
		}, -- 769
		{ -- 770
			x = 440, -- 770
			w = 30, -- 770
			h = 120, -- 770
			y = 0, -- 770
			depth = ____exports.TOWER_DEPTH, -- 770
			id = "tower_door", -- 770
			label = "塔门 440–470 · E 叩两下" -- 770
		}, -- 770
		{ -- 771
			x = 440, -- 771
			w = 6, -- 771
			h = 120, -- 771
			y = 0, -- 771
			depth = {min = 55, max = 95}, -- 771
			label = "门框左柱" -- 771
		}, -- 771
		{ -- 772
			x = 464, -- 772
			w = 6, -- 772
			h = 120, -- 772
			y = 0, -- 772
			depth = {min = 55, max = 95}, -- 772
			label = "门框右柱" -- 772
		}, -- 772
		{ -- 773
			x = 700, -- 773
			w = 20, -- 773
			h = 220, -- 773
			y = 0, -- 773
			depth = ____exports.TOWER_DEPTH, -- 773
			label = "塔身右墙 700–720" -- 773
		}, -- 773
		{ -- 774
			x = 400, -- 774
			w = 90, -- 774
			h = 30, -- 774
			y = 110, -- 774
			depth = ____exports.TOWER_DEPTH, -- 774
			label = "门楣 400–490" -- 774
		}, -- 774
		____exports.TOWER_DESK, -- 774
		{ -- 776
			x = 660, -- 776
			w = 40, -- 776
			h = 8, -- 776
			y = 120, -- 776
			decorative = true, -- 776
			label = "西窗 660–700" -- 776
		} -- 776
	}, -- 776
	zones = {{ -- 778
		x0 = 400, -- 779
		x1 = 490, -- 779
		y = 0, -- 779
		h = 8, -- 779
		tint = 4, -- 779
		label = "门廊 400–490" -- 779
	}, { -- 780
		x0 = 490, -- 780
		x1 = 700, -- 780
		y = 0, -- 780
		h = 8, -- 780
		tint = 3, -- 780
		label = "值夜室 490–700" -- 780
	}}, -- 780
	arch = { -- 782
		x0 = 0, -- 782
		x1 = 0, -- 782
		y = 0, -- 782
		h = 0, -- 782
		label = "" -- 782
	}, -- 782
	stairs = {}, -- 783
	cart = { -- 784
		startX = 0, -- 784
		endX = 0, -- 784
		baseY = 0, -- 784
		bodyW = 0, -- 784
		bodyH = 0, -- 784
		wheelR = 0, -- 784
		handleOffset = 0, -- 784
		clothSide = 1 -- 784
	}, -- 784
	spawns = {{x = 408, y = 0, h = 56, label = "小满 408 · 门廊里"}}, -- 785
	marks = {{x = 445, y = 0, kind = 1, label = "门前 445"}, {x = 520, y = 0, kind = 3, label = "门槛 520"}, {x = 605, y = 0, kind = 3, label = "值夜桌 605"}, {x = 680, y = 0, kind = 6, label = "西窗 680"}}, -- 786
	dims = {{x0 = 400, x1 = 490, text = "门 90"}, {x0 = 560, x1 = 650, text = "桌 90"}}, -- 792
	story = {tower = {doorX = 445, knockTicks = 90}} -- 796
} -- 796
local NO_CART = { -- 799
	startX = 0, -- 800
	endX = 0, -- 800
	baseY = 0, -- 800
	bodyW = 0, -- 800
	bodyH = 0, -- 800
	wheelR = 0, -- 800
	handleOffset = 0, -- 800
	clothSide = -1 -- 800
} -- 800
--- C2 博物馆返场：一次「时间穿梭器」的虚构现代纪念厅。
-- 玩家单人（周戍）走完柜前、走廊、末厅、回柜边四步，每步一个输入边沿。
____exports.MUSEUM_ROOM = { -- 808
	key = "museum", -- 809
	name = "博物馆 · 西厅", -- 810
	caption = "虚构 · 现代纪念厅", -- 811
	originX = 0, -- 812
	minX = 0, -- 812
	maxX = 1400, -- 812
	height = 240, -- 812
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 813
	solids = { -- 814
		{ -- 815
			x = 180, -- 815
			w = 80, -- 815
			h = 64, -- 815
			y = 0, -- 815
			label = "玻璃柜 180–260 · 高 64", -- 815
			decorative = true, -- 815
			id = "museum_case" -- 815
		}, -- 815
		{ -- 816
			x = 540, -- 816
			w = 60, -- 816
			h = 140, -- 816
			y = 0, -- 816
			label = "展墙 540–600 · 高 140", -- 816
			decorative = true -- 816
		}, -- 816
		{ -- 817
			x = 1180, -- 817
			w = 40, -- 817
			h = 160, -- 817
			y = 0, -- 817
			label = "末厅门柱 1180–1220 · 高 160", -- 817
			decorative = true -- 817
		}, -- 817
		{ -- 818
			x = 1300, -- 818
			w = 60, -- 818
			h = 8, -- 818
			y = 120, -- 818
			label = "西窗 1300–1360 · 高 8", -- 818
			decorative = true -- 818
		}, -- 818
		{ -- 819
			x = 1360, -- 819
			w = 40, -- 819
			h = 200, -- 819
			y = 0, -- 819
			label = "馆尾 1360–1400 · 高 200" -- 819
		} -- 819
	}, -- 819
	zones = {{ -- 821
		x0 = 160, -- 822
		x1 = 300, -- 822
		y = 0, -- 822
		h = 16, -- 822
		tint = 1, -- 822
		label = "玻璃柜前" -- 822
	}, { -- 823
		x0 = 860, -- 823
		x1 = 980, -- 823
		y = 0, -- 823
		h = 16, -- 823
		tint = 2, -- 823
		label = "走廊 · 孩子脚步" -- 823
	}, { -- 824
		x0 = 1210, -- 824
		x1 = 1320, -- 824
		y = 0, -- 824
		h = 16, -- 824
		tint = 3, -- 824
		label = "末厅 · 西窗" -- 824
	}}, -- 824
	arch = { -- 826
		x0 = 0, -- 826
		x1 = 0, -- 826
		y = 0, -- 826
		h = 0, -- 826
		label = "" -- 826
	}, -- 826
	stairs = {}, -- 827
	cart = NO_CART, -- 828
	spawns = {{x = 80, y = 0, h = 88, label = "周戍 80 · 展厅入口"}}, -- 829
	marks = {{x = 200, y = 0, kind = 4, label = "玻璃柜 200"}, {x = 900, y = 0, kind = 4, label = "走廊 900"}, {x = 1250, y = 0, kind = 6, label = "末厅 1250"}, {x = 1360, y = 0, kind = 0, label = "出口 1360"}}, -- 830
	dims = {{x0 = 160, x1 = 300, text = "柜 80"}, {x0 = 1180, x1 = 1220, text = "门 40"}}, -- 836
	story = {museum = {cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}} -- 840
} -- 840
--- 男主首场护送战：背着受伤的小满穿过城外巷路。
-- 巷底两名火器手与一名破障手压过来，玩家边观察边完成一次慢时连线换弹，走到巷尾脱身。
____exports.ESCORT1_ROOM = { -- 847
	key = "escort1", -- 848
	originX = 0, -- 849
	name = "城外巷路 · 第一段护送", -- 850
	caption = "背上的小满贴着肩；巷底两名火器手与一名破障手压过来，走到巷尾就算脱身", -- 851
	minX = 0, -- 852
	maxX = 1600, -- 853
	height = 220, -- 854
	depth = LANE_ROAD, -- 855
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 856
	solids = { -- 857
		{ -- 858
			x = 0, -- 858
			w = 50, -- 858
			h = 150, -- 858
			y = 0, -- 858
			label = "巷口背影 0–50", -- 858
			depth = LANE_ROAD, -- 858
			art = "wall" -- 858
		}, -- 858
		{ -- 859
			x = 380, -- 859
			w = 96, -- 859
			h = 44, -- 859
			y = 0, -- 859
			label = "塌墙 380–476 · 高 44", -- 859
			lanes = {"lower", "middle"}, -- 859
			art = "cover_stone", -- 859
			id = "e1_wall" -- 859
		}, -- 859
		{ -- 860
			x = 620, -- 860
			w = 24, -- 860
			h = 50, -- 860
			y = 0, -- 860
			label = "薄木护板 620 · 高 50", -- 860
			lanes = {"upper"}, -- 860
			art = "cover_wood", -- 860
			id = "e1_wood", -- 860
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 860
		}, -- 860
		{ -- 861
			x = 700, -- 861
			w = 40, -- 861
			h = 28, -- 861
			y = 0, -- 861
			label = "倒石 700 · 高 28", -- 861
			lanes = {"lower"}, -- 861
			art = "cover_stone" -- 861
		}, -- 861
		{ -- 862
			x = 980, -- 862
			w = 160, -- 862
			h = 36, -- 862
			y = 0, -- 862
			label = "石台 980–1140 · 高 36（可跳）", -- 862
			lanes = {"lower"}, -- 862
			art = "cover_wood" -- 862
		}, -- 862
		{ -- 863
			x = 1300, -- 863
			w = 40, -- 863
			h = 140, -- 863
			y = 0, -- 863
			label = "巷尾门柱 1300", -- 863
			lanes = {"lower", "upper"}, -- 863
			art = "gate_post" -- 863
		}, -- 863
		{ -- 864
			x = 1560, -- 864
			w = 40, -- 864
			h = 180, -- 864
			y = 0, -- 864
			label = "巷尾断墙 1560–1600 · 高 180", -- 864
			depth = LANE_ROAD, -- 864
			art = "wall" -- 864
		} -- 864
	}, -- 864
	zones = {{ -- 866
		x0 = 560, -- 866
		x1 = 900, -- 866
		y = 0, -- 866
		h = 150, -- 866
		tint = 1, -- 866
		label = "交火 560–900" -- 866
	}}, -- 866
	arch = { -- 867
		x0 = 0, -- 867
		x1 = 0, -- 867
		y = 0, -- 867
		h = 0, -- 867
		label = "" -- 867
	}, -- 867
	stairs = {{ -- 868
		x0 = 1140, -- 868
		x1 = 1300, -- 868
		y0 = 0, -- 868
		y1 = 40, -- 868
		steps = 3, -- 868
		label = "石台斜走 1140–1300", -- 868
		lanes = {"lower", "middle"} -- 868
	}}, -- 868
	cart = NO_CART, -- 869
	spawns = {{ -- 870
		x = 820, -- 871
		y = 0, -- 871
		h = 84, -- 871
		depth = 32, -- 871
		label = "火器手 820 · 中档", -- 871
		kind = "gunner", -- 871
		drop = "ammo" -- 871
	}, { -- 872
		x = 1020, -- 872
		y = 0, -- 872
		h = 84, -- 872
		depth = -28, -- 872
		label = "火器手 1020 · 浅档", -- 872
		kind = "gunner", -- 872
		drop = "ammo" -- 872
	}, { -- 873
		x = 1120, -- 873
		y = 0, -- 873
		h = 84, -- 873
		depth = -28, -- 873
		label = "破障手 1120", -- 873
		kind = "breaker", -- 873
		drop = "wedge" -- 873
	}}, -- 873
	marks = {{x = 200, y = 0, kind = 3, label = "背负起点 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 900, y = 0, kind = 0, label = "交火尽头 900"}, {x = 1500, y = 0, kind = 0, label = "安全出口 1500"}}, -- 875
	dims = {{x0 = 380, x1 = 476, text = "塌墙 96"}, {x0 = 980, x1 = 1140, text = "石台 160"}, {x0 = 1300, x1 = 1600, text = "巷尾 300"}}, -- 881
	campaign = { -- 886
		chapter = "O", -- 886
		act = 1, -- 886
		budget = 240, -- 886
		goal = "reach_exit", -- 886
		exitX = 1500, -- 886
		next = "escort2", -- 886
		checkpoint = 1, -- 886
		reloadPuzzle = true -- 886
	} -- 886
} -- 886
--- 第二段粮棚：从第一段巷尾转进粮棚，高低两条通路各放材料。
-- 上层棚架两枚木纹筹，地面一枚木纹筹与一枚铃纹筹——走齐两条通路才能凑够两种配方。
____exports.ESCORT2_ROOM = { -- 894
	key = "escort2", -- 895
	originX = 0, -- 896
	name = "粮棚 · 第二段取材", -- 897
	caption = "棚架与地面沿途收集：木纹筹两枚、铃纹筹一枚，够在工台二选一", -- 898
	minX = 0, -- 899
	maxX = 1500, -- 900
	height = 220, -- 901
	depth = LANE_ROAD, -- 902
	floors = {{y = 0, x0 = 0, x1 = 1500}}, -- 903
	solids = { -- 904
		{ -- 905
			x = 0, -- 905
			w = 50, -- 905
			h = 160, -- 905
			y = 0, -- 905
			label = "棚口背影 0–50", -- 905
			depth = LANE_ROAD, -- 905
			art = "wall" -- 905
		}, -- 905
		{ -- 906
			x = 300, -- 906
			w = 24, -- 906
			h = 64, -- 906
			y = 0, -- 906
			label = "棚架柱 300", -- 906
			lanes = {"lower"}, -- 906
			art = "cover_wood" -- 906
		}, -- 906
		{ -- 907
			x = 300, -- 907
			w = 600, -- 907
			h = 8, -- 907
			y = 64, -- 907
			label = "棚架梁 300–900 · 高 64", -- 907
			depth = {min = -44, max = -20}, -- 907
			passable = true, -- 907
			art = "cover_wood" -- 907
		}, -- 907
		{ -- 908
			x = 640, -- 908
			w = 60, -- 908
			h = 32, -- 908
			y = 0, -- 908
			label = "倒粮袋 640 · 高 32", -- 908
			lanes = {"lower"}, -- 908
			art = "grain_sack", -- 908
			id = "e2_grain_sacks" -- 908
		}, -- 908
		{ -- 909
			x = 980, -- 909
			w = 140, -- 909
			h = 48, -- 909
			y = 0, -- 909
			label = "粮台 980–1120 · 高 48", -- 909
			lanes = {"lower", "middle"}, -- 909
			art = "cover_wood" -- 909
		}, -- 909
		{ -- 910
			x = 1460, -- 910
			w = 40, -- 910
			h = 180, -- 910
			y = 0, -- 910
			label = "棚尾断墙 1460–1500 · 高 180", -- 910
			depth = LANE_ROAD, -- 910
			art = "wall" -- 910
		} -- 910
	}, -- 910
	zones = {{ -- 912
		x0 = 520, -- 912
		x1 = 900, -- 912
		y = 0, -- 912
		h = 150, -- 912
		tint = 1, -- 912
		label = "取材 520–900" -- 912
	}}, -- 912
	arch = { -- 913
		x0 = 0, -- 913
		x1 = 0, -- 913
		y = 0, -- 913
		h = 0, -- 913
		label = "" -- 913
	}, -- 913
	stairs = {{ -- 914
		x0 = 780, -- 914
		x1 = 900, -- 914
		y0 = 0, -- 914
		y1 = 64, -- 914
		steps = 3, -- 914
		label = "棚架斜梯 780–900", -- 914
		lanes = {"lower", "middle"} -- 914
	}}, -- 914
	cart = NO_CART, -- 915
	spawns = {{ -- 916
		x = 700, -- 917
		y = 0, -- 917
		h = 84, -- 917
		depth = 32, -- 917
		label = "火器手 700 · 中档", -- 917
		kind = "gunner", -- 917
		drop = "ammo" -- 917
	}, { -- 918
		x = 1080, -- 918
		y = 0, -- 918
		h = 84, -- 918
		depth = -28, -- 918
		label = "火器手 1080 · 浅档", -- 918
		kind = "gunner", -- 918
		drop = "ammo" -- 918
	}, { -- 919
		x = 1200, -- 919
		y = 0, -- 919
		h = 84, -- 919
		depth = 24, -- 919
		label = "破障手 1200", -- 919
		kind = "breaker", -- 919
		drop = "wedge" -- 919
	}}, -- 919
	marks = {{x = 200, y = 0, kind = 3, label = "进棚 200"}, {x = 476, y = 0, kind = 3, label = "棚架下 476"}, {x = 900, y = 0, kind = 0, label = "棚架尽头 900"}, {x = 1400, y = 0, kind = 0, label = "粮棚出口 1400"}}, -- 921
	dims = {{x0 = 300, x1 = 900, text = "棚架 600"}, {x0 = 980, x1 = 1120, text = "粮台 140"}}, -- 927
	pickups = {{ -- 931
		id = "e2_wood_a", -- 932
		kind = "wood", -- 932
		x = 380, -- 932
		y = 0, -- 932
		label = "木纹筹 · 棚下" -- 932
	}, { -- 933
		id = "e2_bell", -- 933
		kind = "bell", -- 933
		x = 560, -- 933
		y = 0, -- 933
		label = "铃纹筹 · 粮袋后" -- 933
	}, { -- 934
		id = "e2_wood_b", -- 934
		kind = "wood", -- 934
		x = 820, -- 934
		y = 0, -- 934
		label = "木纹筹 · 棚架后" -- 934
	}}, -- 934
	campaign = { -- 936
		chapter = "O", -- 936
		act = 2, -- 936
		budget = 240, -- 936
		goal = "reach_exit", -- 936
		exitX = 1400, -- 936
		next = "escort3", -- 936
		checkpoint = 1, -- 936
		reloadPuzzle = true -- 936
	} -- 936
} -- 936
--- 第三段安全工台：放下小满，看材料与两张配方，改制、装备、离站再背起。
-- 工台前的薄掩体与两个靶位用于当场试射：灯纹穿掩体、铃纹同时惊起两个声源。
____exports.ESCORT3_ROOM = { -- 943
	key = "escort3", -- 944
	originX = 0, -- 945
	name = "山腰工台 · 第三段改制", -- 946
	caption = "放下小满 → 工台按 E 看配方 → 选一件改制装备 → 试射一枪 → 离站重新背起", -- 947
	minX = 0, -- 948
	maxX = 1200, -- 949
	height = 220, -- 950
	depth = LANE_ROAD, -- 951
	floors = {{y = 0, x0 = 0, x1 = 1200}}, -- 952
	solids = { -- 953
		{ -- 954
			x = 0, -- 954
			w = 50, -- 954
			h = 160, -- 954
			y = 0, -- 954
			label = "工台口背影 0–50", -- 954
			depth = LANE_ROAD, -- 954
			art = "wall" -- 954
		}, -- 954
		{ -- 955
			x = 560, -- 955
			w = 120, -- 955
			h = 44, -- 955
			y = 0, -- 955
			label = "工台 560–680 · 高 44", -- 955
			lanes = {"middle", "upper"}, -- 955
			art = "cover_wood", -- 955
			id = "e3_bench" -- 955
		}, -- 955
		{ -- 956
			x = 720, -- 956
			w = 48, -- 956
			h = 52, -- 956
			y = 0, -- 956
			label = "试射薄掩体 720–768 · 高 52", -- 956
			lanes = {"lower", "middle"}, -- 956
			art = "cover_stone", -- 956
			id = "e3_cover" -- 956
		}, -- 956
		{ -- 957
			x = 1050, -- 957
			w = 40, -- 957
			h = 140, -- 957
			y = 0, -- 957
			label = "出站门柱 1050", -- 957
			lanes = {"lower", "upper"}, -- 957
			art = "gate_post" -- 957
		}, -- 957
		{ -- 958
			x = 1170, -- 958
			w = 30, -- 958
			h = 180, -- 958
			y = 0, -- 958
			label = "出站断墙 1170–1200 · 高 180", -- 958
			depth = LANE_ROAD, -- 958
			art = "wall" -- 958
		} -- 958
	}, -- 958
	zones = {{ -- 960
		x0 = 560, -- 960
		x1 = 960, -- 960
		y = 0, -- 960
		h = 120, -- 960
		tint = 3, -- 960
		label = "工台安全区 560–960" -- 960
	}}, -- 960
	arch = { -- 961
		x0 = 0, -- 961
		x1 = 0, -- 961
		y = 0, -- 961
		h = 0, -- 961
		label = "" -- 961
	}, -- 961
	stairs = {}, -- 962
	cart = NO_CART, -- 963
	spawns = {{ -- 964
		x = 820, -- 965
		y = 0, -- 965
		h = 84, -- 965
		depth = 16, -- 965
		label = "试射靶一 820", -- 965
		kind = "target" -- 965
	}, { -- 966
		x = 940, -- 966
		y = 0, -- 966
		h = 84, -- 966
		depth = -16, -- 966
		label = "试射靶二 940", -- 966
		kind = "target" -- 966
	}}, -- 966
	marks = {{x = 300, y = 0, kind = 0, label = "制前检查点 300"}, {x = 640, y = 0, kind = 3, label = "工台 640"}, {x = 960, y = 0, kind = 0, label = "制后检查点 960"}, {x = 1150, y = 0, kind = 0, label = "出站 1150"}}, -- 968
	dims = {{x0 = 560, x1 = 680, text = "工台 120"}, {x0 = 720, x1 = 768, text = "掩体 48"}}, -- 974
	campaign = { -- 978
		chapter = "O", -- 978
		act = 3, -- 978
		budget = 240, -- 978
		goal = "reach_exit", -- 978
		exitX = 1125, -- 978
		next = "escort4", -- 978
		checkpoint = 1, -- 978
		reloadPuzzle = true -- 978
	} -- 978
} -- 978
--- 第四段山道：边走边换弹的窄道，塌方与追兵逼玩家在换弹与脱身之间选。
____exports.ESCORT4_ROOM = { -- 984
	key = "escort4", -- 985
	originX = 0, -- 986
	name = "山道 · 第四段脱身", -- 987
	caption = "窄道上两个火器手与一个破障手；换弹时世界会慢下来，也可以滚身脱出", -- 988
	minX = 0, -- 989
	maxX = 1400, -- 990
	height = 240, -- 991
	depth = LANE_ROAD, -- 992
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 993
	solids = { -- 994
		{ -- 995
			x = 0, -- 995
			w = 50, -- 995
			h = 170, -- 995
			y = 0, -- 995
			label = "山道口 0–50", -- 995
			depth = LANE_ROAD, -- 995
			art = "wall" -- 995
		}, -- 995
		{ -- 996
			x = 380, -- 996
			w = 80, -- 996
			h = 40, -- 996
			y = 0, -- 996
			label = "塌方 380–460 · 高 40", -- 996
			lanes = {"lower", "middle"}, -- 996
			art = "cover_stone", -- 996
			id = "e4_fall" -- 996
		}, -- 996
		{ -- 997
			x = 680, -- 997
			w = 24, -- 997
			h = 50, -- 997
			y = 0, -- 997
			label = "薄木护板 680 · 高 50", -- 997
			lanes = {"upper"}, -- 997
			art = "cover_wood", -- 997
			id = "e4_wood", -- 997
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 997
		}, -- 997
		{ -- 998
			x = 900, -- 998
			w = 60, -- 998
			h = 36, -- 998
			y = 0, -- 998
			label = "断口 900–960 · 高 36（可跳）", -- 998
			lanes = {"lower", "middle"}, -- 998
			art = "cover_stone" -- 998
		}, -- 998
		{ -- 999
			x = 1120, -- 999
			w = 40, -- 999
			h = 32, -- 999
			y = 0, -- 999
			label = "倒石 1120 · 高 32", -- 999
			lanes = {"lower"}, -- 999
			art = "cover_stone" -- 999
		}, -- 999
		{ -- 1000
			x = 1350, -- 1000
			w = 50, -- 1000
			h = 200, -- 1000
			y = 0, -- 1000
			label = "山道尾壁 1350–1400 · 高 200", -- 1000
			depth = LANE_ROAD, -- 1000
			art = "wall" -- 1000
		} -- 1000
	}, -- 1000
	zones = {{ -- 1002
		x0 = 500, -- 1002
		x1 = 900, -- 1002
		y = 0, -- 1002
		h = 160, -- 1002
		tint = 2, -- 1002
		label = "窄道 500–900" -- 1002
	}}, -- 1002
	arch = { -- 1003
		x0 = 0, -- 1003
		x1 = 0, -- 1003
		y = 0, -- 1003
		h = 0, -- 1003
		label = "" -- 1003
	}, -- 1003
	stairs = {}, -- 1004
	cart = NO_CART, -- 1005
	spawns = {{ -- 1006
		x = 620, -- 1007
		y = 0, -- 1007
		h = 84, -- 1007
		depth = 32, -- 1007
		label = "火器手 620 · 中档", -- 1007
		kind = "gunner", -- 1007
		drop = "ammo" -- 1007
	}, { -- 1008
		x = 840, -- 1008
		y = 0, -- 1008
		h = 84, -- 1008
		depth = -28, -- 1008
		label = "火器手 840 · 浅档", -- 1008
		kind = "gunner", -- 1008
		drop = "ammo" -- 1008
	}, { -- 1009
		x = 1060, -- 1009
		y = 0, -- 1009
		h = 84, -- 1009
		depth = 24, -- 1009
		label = "破障手 1060", -- 1009
		kind = "breaker", -- 1009
		drop = "wedge" -- 1009
	}}, -- 1009
	marks = {{x = 200, y = 0, kind = 3, label = "进山道 200"}, {x = 476, y = 0, kind = 3, label = "塌方后 476"}, {x = 960, y = 0, kind = 0, label = "断口 960"}, {x = 1300, y = 0, kind = 0, label = "山道出口 1300"}}, -- 1011
	dims = {{x0 = 380, x1 = 460, text = "塌方 80"}, {x0 = 900, x1 = 960, text = "断口 60"}}, -- 1017
	campaign = { -- 1021
		chapter = "O", -- 1021
		act = 4, -- 1021
		budget = 240, -- 1021
		goal = "reach_exit", -- 1021
		exitX = 1300, -- 1021
		next = "escort5", -- 1021
		checkpoint = 1, -- 1021
		reloadPuzzle = true -- 1021
	} -- 1021
} -- 1021
--- 第五段山道：带着自己改制的武器走到塔门；出口直接接北塔。
____exports.ESCORT5_ROOM = { -- 1027
	key = "escort5", -- 1028
	originX = 0, -- 1029
	name = "塔前山道 · 第五段", -- 1030
	caption = "最后一段：带自己的武器走到塔门，走到 1320 就进北塔", -- 1031
	minX = 0, -- 1032
	maxX = 1400, -- 1033
	height = 240, -- 1034
	depth = LANE_ROAD, -- 1035
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1036
	solids = { -- 1037
		{ -- 1038
			x = 0, -- 1038
			w = 50, -- 1038
			h = 170, -- 1038
			y = 0, -- 1038
			label = "山道口 0–50", -- 1038
			depth = LANE_ROAD, -- 1038
			art = "wall" -- 1038
		}, -- 1038
		{ -- 1039
			x = 320, -- 1039
			w = 96, -- 1039
			h = 44, -- 1039
			y = 0, -- 1039
			label = "石阶塌墙 320–416 · 高 44", -- 1039
			lanes = {"lower", "middle"}, -- 1039
			art = "cover_stone", -- 1039
			id = "e5_wall" -- 1039
		}, -- 1039
		{ -- 1040
			x = 700, -- 1040
			w = 160, -- 1040
			h = 36, -- 1040
			y = 0, -- 1040
			label = "石台 700–860 · 高 36（可跳）", -- 1040
			lanes = {"lower"}, -- 1040
			art = "cover_wood" -- 1040
		}, -- 1040
		{ -- 1041
			x = 1050, -- 1041
			w = 40, -- 1041
			h = 140, -- 1041
			y = 0, -- 1041
			label = "塔前门柱 1050", -- 1041
			lanes = {"lower", "upper"}, -- 1041
			art = "gate_post" -- 1041
		}, -- 1041
		{ -- 1042
			x = 1370, -- 1042
			w = 30, -- 1042
			h = 200, -- 1042
			y = 0, -- 1042
			label = "塔前壁 1370–1400 · 高 200", -- 1042
			depth = LANE_ROAD, -- 1042
			art = "wall" -- 1042
		} -- 1042
	}, -- 1042
	zones = {{ -- 1044
		x0 = 600, -- 1044
		x1 = 960, -- 1044
		y = 0, -- 1044
		h = 160, -- 1044
		tint = 4, -- 1044
		label = "塔前 600–960" -- 1044
	}}, -- 1044
	arch = { -- 1045
		x0 = 0, -- 1045
		x1 = 0, -- 1045
		y = 0, -- 1045
		h = 0, -- 1045
		label = "" -- 1045
	}, -- 1045
	stairs = {{ -- 1046
		x0 = 860, -- 1046
		x1 = 980, -- 1046
		y0 = 0, -- 1046
		y1 = 40, -- 1046
		steps = 3, -- 1046
		label = "石台斜走 860–980", -- 1046
		lanes = {"lower", "middle"} -- 1046
	}}, -- 1046
	cart = NO_CART, -- 1047
	spawns = {{ -- 1048
		x = 560, -- 1049
		y = 0, -- 1049
		h = 84, -- 1049
		depth = 32, -- 1049
		label = "火器手 560 · 中档", -- 1049
		kind = "gunner", -- 1049
		drop = "ammo" -- 1049
	}, { -- 1050
		x = 780, -- 1050
		y = 0, -- 1050
		h = 84, -- 1050
		depth = -28, -- 1050
		label = "火器手 780 · 浅档", -- 1050
		kind = "gunner", -- 1050
		drop = "ammo" -- 1050
	}, { -- 1051
		x = 980, -- 1051
		y = 0, -- 1051
		h = 84, -- 1051
		depth = 24, -- 1051
		label = "持盾手 980", -- 1051
		kind = "shield", -- 1051
		drop = "shield" -- 1051
	}}, -- 1051
	marks = {{x = 200, y = 0, kind = 3, label = "进塔前 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 960, y = 0, kind = 0, label = "塔前 960"}, {x = 1320, y = 0, kind = 0, label = "塔门 1320"}}, -- 1053
	dims = {{x0 = 320, x1 = 416, text = "塌墙 96"}, {x0 = 700, x1 = 860, text = "石台 160"}}, -- 1059
	campaign = { -- 1063
		chapter = "O", -- 1063
		act = 5, -- 1063
		budget = 240, -- 1063
		goal = "reach_exit", -- 1063
		exitX = 1320, -- 1063
		next = "tower", -- 1063
		checkpoint = 1, -- 1063
		reloadPuzzle = true -- 1063
	} -- 1063
} -- 1063
--- 男主线五段护送（escort1 / escort2 / escort4 / escort5）的种子驱动遭遇变体池：
-- - 变体 0 与房间默认 spawns 完全一致（兼容基准回放与调试夹具）；
-- - 变体 1 / 变体 2 在正式与章节男主线按 (seed, attempt, roomKey) 确定性切换敌兵编组与掉落，
--   让每轮护送与倒地重开具备真正的局内战术变化。
____exports.ESCORT_VARIANTS = {escort1 = {____exports.ESCORT1_ROOM.spawns, {{ -- 1072
	x = 760, -- 1076
	y = 0, -- 1076
	h = 84, -- 1076
	depth = 28, -- 1076
	label = "火器手 760 · 上档", -- 1076
	kind = "gunner", -- 1076
	drop = "ammo" -- 1076
}, { -- 1077
	x = 940, -- 1077
	y = 0, -- 1077
	h = 84, -- 1077
	depth = 0, -- 1077
	label = "破障手 940 · 中档", -- 1077
	kind = "breaker", -- 1077
	drop = "wedge" -- 1077
}, { -- 1078
	x = 1140, -- 1078
	y = 0, -- 1078
	h = 84, -- 1078
	depth = -24, -- 1078
	label = "火器手 1140 · 浅档", -- 1078
	kind = "gunner", -- 1078
	drop = "ammo" -- 1078
}, { -- 1079
	x = 1260, -- 1079
	y = 0, -- 1079
	h = 84, -- 1079
	depth = 24, -- 1079
	label = "破障手 1260 · 上档", -- 1079
	kind = "breaker", -- 1079
	drop = "wedge" -- 1079
}}, {{ -- 1081
	x = 800, -- 1082
	y = 0, -- 1082
	h = 84, -- 1082
	depth = 0, -- 1082
	label = "持盾手 800 · 中档", -- 1082
	kind = "shield", -- 1082
	drop = "shield" -- 1082
}, { -- 1083
	x = 1020, -- 1083
	y = 0, -- 1083
	h = 84, -- 1083
	depth = 32, -- 1083
	label = "火器手 1020 · 上档", -- 1083
	kind = "gunner", -- 1083
	drop = "ammo" -- 1083
}, { -- 1084
	x = 1180, -- 1084
	y = 0, -- 1084
	h = 84, -- 1084
	depth = -28, -- 1084
	label = "火器手 1180 · 浅档", -- 1084
	kind = "gunner", -- 1084
	drop = "ammo" -- 1084
}}}, escort2 = {____exports.ESCORT2_ROOM.spawns, {{ -- 1087
	x = 680, -- 1090
	y = 0, -- 1090
	h = 84, -- 1090
	depth = -24, -- 1090
	label = "破障手 680 · 浅档", -- 1090
	kind = "breaker", -- 1090
	drop = "wedge" -- 1090
}, { -- 1091
	x = 920, -- 1091
	y = 0, -- 1091
	h = 84, -- 1091
	depth = 32, -- 1091
	label = "火器手 920 · 上档", -- 1091
	kind = "gunner", -- 1091
	drop = "ammo" -- 1091
}, { -- 1092
	x = 1140, -- 1092
	y = 0, -- 1092
	h = 84, -- 1092
	depth = 20, -- 1092
	label = "破障手 1140 · 上档", -- 1092
	kind = "breaker", -- 1092
	drop = "wedge" -- 1092
}, { -- 1093
	x = 1260, -- 1093
	y = 0, -- 1093
	h = 84, -- 1093
	depth = -20, -- 1093
	label = "火器手 1260 · 浅档", -- 1093
	kind = "gunner", -- 1093
	drop = "ammo" -- 1093
}}, {{ -- 1095
	x = 640, -- 1096
	y = 0, -- 1096
	h = 84, -- 1096
	depth = 32, -- 1096
	label = "火器手 640 · 上档", -- 1096
	kind = "gunner", -- 1096
	drop = "ammo" -- 1096
}, { -- 1097
	x = 880, -- 1097
	y = 0, -- 1097
	h = 84, -- 1097
	depth = 0, -- 1097
	label = "持盾手 880 · 中档", -- 1097
	kind = "shield", -- 1097
	drop = "shield" -- 1097
}, { -- 1098
	x = 1140, -- 1098
	y = 0, -- 1098
	h = 84, -- 1098
	depth = -28, -- 1098
	label = "火器手 1140 · 浅档", -- 1098
	kind = "gunner", -- 1098
	drop = "ammo" -- 1098
}}}, escort4 = {____exports.ESCORT4_ROOM.spawns, {{ -- 1101
	x = 580, -- 1104
	y = 0, -- 1104
	h = 84, -- 1104
	depth = -24, -- 1104
	label = "火器手 580 · 浅档", -- 1104
	kind = "gunner", -- 1104
	drop = "ammo" -- 1104
}, { -- 1105
	x = 780, -- 1105
	y = 0, -- 1105
	h = 84, -- 1105
	depth = 16, -- 1105
	label = "破障手 780 · 中档", -- 1105
	kind = "breaker", -- 1105
	drop = "wedge" -- 1105
}, { -- 1106
	x = 980, -- 1106
	y = 0, -- 1106
	h = 84, -- 1106
	depth = -16, -- 1106
	label = "持盾手 980 · 浅档", -- 1106
	kind = "shield", -- 1106
	drop = "shield" -- 1106
}, { -- 1107
	x = 1140, -- 1107
	y = 0, -- 1107
	h = 84, -- 1107
	depth = 28, -- 1107
	label = "火器手 1140 · 上档", -- 1107
	kind = "gunner", -- 1107
	drop = "ammo" -- 1107
}}, {{ -- 1109
	x = 640, -- 1110
	y = 0, -- 1110
	h = 84, -- 1110
	depth = 16, -- 1110
	label = "持盾手 640 · 中档", -- 1110
	kind = "shield", -- 1110
	drop = "shield" -- 1110
}, { -- 1111
	x = 820, -- 1111
	y = 0, -- 1111
	h = 84, -- 1111
	depth = -28, -- 1111
	label = "火器手 820 · 浅档", -- 1111
	kind = "gunner", -- 1111
	drop = "ammo" -- 1111
}, { -- 1112
	x = 1020, -- 1112
	y = 0, -- 1112
	h = 84, -- 1112
	depth = 0, -- 1112
	label = "破障手 1020 · 中档", -- 1112
	kind = "breaker", -- 1112
	drop = "wedge" -- 1112
}, { -- 1113
	x = 1180, -- 1113
	y = 0, -- 1113
	h = 84, -- 1113
	depth = 28, -- 1113
	label = "火器手 1180 · 上档", -- 1113
	kind = "gunner", -- 1113
	drop = "ammo" -- 1113
}}}, escort5 = {____exports.ESCORT5_ROOM.spawns, {{ -- 1116
	x = 520, -- 1119
	y = 0, -- 1119
	h = 84, -- 1119
	depth = -24, -- 1119
	label = "火器手 520 · 浅档", -- 1119
	kind = "gunner", -- 1119
	drop = "ammo" -- 1119
}, { -- 1120
	x = 740, -- 1120
	y = 0, -- 1120
	h = 84, -- 1120
	depth = 16, -- 1120
	label = "持盾手 740 · 中档", -- 1120
	kind = "shield", -- 1120
	drop = "shield" -- 1120
}, { -- 1121
	x = 920, -- 1121
	y = 0, -- 1121
	h = 84, -- 1121
	depth = -20, -- 1121
	label = "破障手 920 · 浅档", -- 1121
	kind = "breaker", -- 1121
	drop = "wedge" -- 1121
}, { -- 1122
	x = 1100, -- 1122
	y = 0, -- 1122
	h = 84, -- 1122
	depth = 28, -- 1122
	label = "火器手 1100 · 上档", -- 1122
	kind = "gunner", -- 1122
	drop = "ammo" -- 1122
}}, {{ -- 1124
	x = 580, -- 1125
	y = 0, -- 1125
	h = 84, -- 1125
	depth = 0, -- 1125
	label = "持盾手 580 · 中档", -- 1125
	kind = "shield", -- 1125
	drop = "shield" -- 1125
}, { -- 1126
	x = 760, -- 1126
	y = 0, -- 1126
	h = 84, -- 1126
	depth = 32, -- 1126
	label = "火器手 760 · 上档", -- 1126
	kind = "gunner", -- 1126
	drop = "ammo" -- 1126
}, { -- 1127
	x = 940, -- 1127
	y = 0, -- 1127
	h = 84, -- 1127
	depth = -28, -- 1127
	label = "火器手 940 · 浅档", -- 1127
	kind = "gunner", -- 1127
	drop = "ammo" -- 1127
}, { -- 1128
	x = 1100, -- 1128
	y = 0, -- 1128
	h = 84, -- 1128
	depth = 16, -- 1128
	label = "持盾手 1100 · 中档", -- 1128
	kind = "shield", -- 1128
	drop = "shield" -- 1128
}}}} -- 1128
--- S1 十字街：同一个街口先教单方向火器，再让破障手从街角压近。
-- 外檐线与布行线都从这里的出口分叉；井背是退回点，窗台是可选的翻窗捷径。
____exports.S1_CROSSROAD = { -- 1137
	key = "s1-crossroad", -- 1138
	name = "S1 · 十字街", -- 1139
	caption = "井背 → 摊后窄道 → 观察转角 → 街角压近者。薄木挡与窗台分别通向 S2 的两条线。", -- 1140
	originX = 0, -- 1141
	minX = 0, -- 1142
	maxX = 1600, -- 1143
	height = 220, -- 1144
	depth = LANE_ROAD, -- 1145
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 1146
	solids = { -- 1147
		{ -- 1148
			x = 180, -- 1148
			w = 88, -- 1148
			h = 56, -- 1148
			y = 0, -- 1148
			label = "井背 180–268 · 高 56", -- 1148
			lanes = {"lower"}, -- 1148
			art = "cover_stone", -- 1148
			id = "s1_well" -- 1148
		}, -- 1148
		{ -- 1149
			x = 360, -- 1149
			w = 160, -- 1149
			h = 44, -- 1149
			y = 0, -- 1149
			label = "摊后柜台 360–520 · 高 44", -- 1149
			lanes = {"lower", "middle"}, -- 1149
			art = "cover_wood" -- 1149
		}, -- 1149
		{ -- 1150
			x = 620, -- 1150
			w = 44, -- 1150
			h = 24, -- 1150
			y = 0, -- 1150
			label = "观察转角石基 620–664 · 高 24", -- 1150
			lanes = {"lower"}, -- 1150
			art = "cover_stone" -- 1150
		}, -- 1150
		{ -- 1151
			x = 1130, -- 1151
			w = 20, -- 1151
			h = 120, -- 1151
			y = 0, -- 1151
			label = "窗柱左", -- 1151
			lanes = {"upper"}, -- 1151
			art = "wall" -- 1151
		}, -- 1151
		{ -- 1152
			x = 1150, -- 1152
			w = 80, -- 1152
			h = 44, -- 1152
			y = 0, -- 1152
			label = "窗台 1150–1230 · 高 44", -- 1152
			lanes = {"upper"}, -- 1152
			art = "cover_wood" -- 1152
		}, -- 1152
		{ -- 1153
			x = 1230, -- 1153
			w = 20, -- 1153
			h = 120, -- 1153
			y = 0, -- 1153
			label = "窗柱右", -- 1153
			lanes = {"upper"}, -- 1153
			art = "wall" -- 1153
		}, -- 1153
		{ -- 1154
			x = 1460, -- 1154
			w = 40, -- 1154
			h = 140, -- 1154
			y = 0, -- 1154
			label = "街尾门柱", -- 1154
			lanes = {"lower", "upper"}, -- 1154
			art = "gate_post" -- 1154
		} -- 1154
	}, -- 1154
	zones = {{ -- 1156
		x0 = 700, -- 1156
		x1 = 960, -- 1156
		y = 0, -- 1156
		h = 150, -- 1156
		tint = 1, -- 1156
		label = "街角交火 700–960" -- 1156
	}}, -- 1156
	arch = { -- 1157
		x0 = 0, -- 1157
		x1 = 0, -- 1157
		y = 0, -- 1157
		h = 0, -- 1157
		label = "" -- 1157
	}, -- 1157
	stairs = {{ -- 1158
		x0 = 900, -- 1158
		x1 = 1040, -- 1158
		y0 = 0, -- 1158
		y1 = 40, -- 1158
		steps = 4, -- 1158
		label = "石基斜走 900–1040 · 高 40", -- 1158
		lanes = {"lower", "middle"} -- 1158
	}}, -- 1158
	cart = NO_CART, -- 1159
	spawns = {{ -- 1160
		x = 760, -- 1161
		y = 0, -- 1161
		h = 84, -- 1161
		depth = 32, -- 1161
		label = "单方向火器手 760", -- 1161
		kind = "gunner", -- 1161
		drop = "ammo" -- 1161
	}, { -- 1162
		x = 880, -- 1162
		y = 0, -- 1162
		h = 84, -- 1162
		label = "街角压近者 880", -- 1162
		kind = "breaker", -- 1162
		drop = "wedge" -- 1162
	}}, -- 1162
	marks = {{x = 220, y = 0, kind = 1, label = "井背安全点 220"}, {x = 640, y = 0, kind = 0, label = "观察转角 640"}, {x = 1190, y = 0, kind = 0, label = "窗台捷径 1190"}, {x = 1500, y = 0, kind = 0, label = "出口 1500"}}, -- 1164
	dims = {{x0 = 180, x1 = 268, text = "井 88"}, {x0 = 360, x1 = 520, text = "柜台 160"}, {x0 = 900, x1 = 1040, text = "石基 140"}}, -- 1170
	companion = {waitX = 220, waitDepth = -32, joinX = 900}, -- 1175
	campaign = { -- 1176
		chapter = "S", -- 1176
		act = 1, -- 1176
		budget = 210, -- 1176
		goal = "reach_exit", -- 1176
		next = "s2-drygoods", -- 1176
		exitX = 1500, -- 1176
		checkpoint = 1 -- 1176
	} -- 1176
} -- 1176
--- S2 布行与外檐：近檐柱下短跨、可碎摊挡与转角装卸面是一条线；
-- 从染布架侧面进布行、绕柜到窗板背后放板、后仓折回是另一条线。两条线同通牌楼。
____exports.S2_DRYGOODS = { -- 1183
	key = "s2-drygoods", -- 1184
	name = "S2 · 布行与外檐", -- 1185
	caption = "近檐：檐柱短跨、薄木摊挡、装卸面。远帘：染布架入内、绕柜、放窗板、后仓折回。两路同通牌楼。", -- 1186
	originX = 1600, -- 1187
	minX = 0, -- 1188
	maxX = 1800, -- 1189
	height = 230, -- 1190
	depth = LANE_ROAD, -- 1191
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1192
	pickups = {{ -- 1193
		id = "s2_scrap_1", -- 1194
		kind = "scrap", -- 1194
		x = 520, -- 1194
		y = 0, -- 1194
		depth = 0, -- 1194
		label = "废木料 · 薄木摊挡脚下" -- 1194
	}, { -- 1195
		id = "s2_scrap_2", -- 1195
		kind = "scrap", -- 1195
		x = 760, -- 1195
		y = 0, -- 1195
		depth = 0, -- 1195
		label = "废木料 · 装卸面旁" -- 1195
	}}, -- 1195
	solids = { -- 1197
		{ -- 1198
			x = 100, -- 1198
			w = 24, -- 1198
			h = 130, -- 1198
			y = 0, -- 1198
			label = "檐柱 100", -- 1198
			lanes = {"middle"}, -- 1198
			art = "cover_wood" -- 1198
		}, -- 1198
		{ -- 1199
			x = 240, -- 1199
			w = 24, -- 1199
			h = 130, -- 1199
			y = 0, -- 1199
			label = "檐柱 240", -- 1199
			lanes = {"middle"}, -- 1199
			art = "cover_wood" -- 1199
		}, -- 1199
		{ -- 1200
			x = 460, -- 1201
			w = 100, -- 1201
			h = 48, -- 1201
			y = 0, -- 1201
			label = "薄木摊挡 460–560 · 高 48", -- 1201
			lanes = {"middle", "upper"}, -- 1201
			art = "thin_wood", -- 1202
			id = "s2_wood", -- 1202
			breakable = {kind = "thin_wood", hp = 2, wedgeHp = 1} -- 1202
		}, -- 1202
		{ -- 1204
			x = 560, -- 1204
			w = 36, -- 1204
			h = 130, -- 1204
			y = 0, -- 1204
			label = "永久石柱 560–596", -- 1204
			lanes = {"upper"}, -- 1204
			art = "cover_stone" -- 1204
		}, -- 1204
		{ -- 1205
			x = 700, -- 1205
			w = 120, -- 1205
			h = 32, -- 1205
			y = 0, -- 1205
			label = "转角装卸面 700–820 · 高 32", -- 1205
			lanes = {"middle"}, -- 1205
			art = "cover_stone" -- 1205
		}, -- 1205
		{ -- 1206
			x = 340, -- 1206
			w = 120, -- 1206
			h = 44, -- 1206
			y = 0, -- 1206
			label = "布行柜台 340–460 · 高 44", -- 1206
			lanes = {"upper"}, -- 1206
			art = "cover_wood" -- 1206
		}, -- 1206
		{ -- 1207
			x = 600, -- 1208
			w = 80, -- 1208
			h = 72, -- 1208
			y = 0, -- 1208
			label = "窗板背后 600–680", -- 1208
			lanes = {"upper"}, -- 1208
			art = "board", -- 1209
			id = "s2_board", -- 1209
			interact = {kind = "open_board", reach = 46} -- 1209
		}, -- 1209
		{ -- 1211
			x = 600, -- 1212
			w = 80, -- 1212
			h = 40, -- 1212
			y = 0, -- 1212
			label = "放下的窗板 600–680", -- 1212
			lanes = {"lower"}, -- 1212
			art = "board", -- 1213
			id = "s2_board_cover", -- 1213
			soft = true, -- 1213
			hidden = true -- 1213
		}, -- 1213
		{ -- 1215
			x = 1560, -- 1215
			w = 30, -- 1215
			h = 150, -- 1215
			y = 0, -- 1215
			label = "牌楼左柱", -- 1215
			lanes = {"lower", "upper"}, -- 1215
			art = "gate_post" -- 1215
		}, -- 1215
		{ -- 1216
			x = 1700, -- 1216
			w = 30, -- 1216
			h = 150, -- 1216
			y = 0, -- 1216
			label = "牌楼右柱", -- 1216
			lanes = {"lower", "upper"}, -- 1216
			art = "gate_post" -- 1216
		} -- 1216
	}, -- 1216
	zones = {{ -- 1218
		x0 = 640, -- 1218
		x1 = 1300, -- 1218
		y = 0, -- 1218
		h = 150, -- 1218
		tint = 1, -- 1218
		label = "转角装卸面交火 700–1200" -- 1218
	}}, -- 1218
	arch = { -- 1219
		x0 = 0, -- 1219
		x1 = 0, -- 1219
		y = 0, -- 1219
		h = 0, -- 1219
		label = "" -- 1219
	}, -- 1219
	stairs = {}, -- 1220
	cart = NO_CART, -- 1221
	spawns = {{ -- 1222
		x = 940, -- 1223
		y = 0, -- 1223
		h = 84, -- 1223
		depth = 0, -- 1223
		label = "持盾手 940", -- 1223
		kind = "shield", -- 1223
		shieldHp = 2, -- 1223
		drop = "shield" -- 1223
	}, { -- 1224
		x = 1060, -- 1224
		y = 0, -- 1224
		h = 84, -- 1224
		depth = 32, -- 1224
		label = "远侧火器手 1060", -- 1224
		kind = "gunner", -- 1224
		drop = "ammo" -- 1224
	}, { -- 1225
		x = 1140, -- 1225
		y = 0, -- 1225
		h = 84, -- 1225
		depth = 0, -- 1225
		label = "破障手 1140", -- 1225
		kind = "breaker", -- 1225
		drop = "wedge" -- 1225
	}}, -- 1225
	marks = {{x = 640, y = 0, kind = 1, label = "窗板后等待位 640"}, {x = 900, y = 0, kind = 0, label = "后仓汇合口 900"}, {x = 1740, y = 0, kind = 0, label = "牌楼出口 1740"}}, -- 1227
	dims = {{x0 = 100, x1 = 124, text = "檐柱 24"}, {x0 = 460, x1 = 560, text = "摊挡 100"}, {x0 = 700, x1 = 820, text = "装卸面 120"}}, -- 1232
	companion = {waitX = 640, waitDepth = 32, joinX = 900, followAfter = "open_board"}, -- 1237
	campaign = { -- 1238
		chapter = "S", -- 1238
		act = 2, -- 1238
		budget = 390, -- 1238
		goal = "reach_exit", -- 1238
		next = "s3-archway", -- 1238
		exitX = 1740, -- 1238
		checkpoint = 2 -- 1238
	} -- 1238
} -- 1238
--- S3 牌楼后巷：外檐线从低处进、布行线从高处进，两条入口在墙脚汇合。
-- 装卸坡可先上去看同一堆粮袋的敌位，再退半层接小满；也可以沿墙脚直接绕。
____exports.S3_ARCHWAY = { -- 1245
	key = "s3-archway", -- 1246
	name = "S3 · 牌楼后巷", -- 1247
	caption = "两高度入口看同一粮袋。登装卸坡看敌位再退半层接人，或沿墙脚绕走；候检门前两人停。", -- 1248
	originX = 3400, -- 1249
	minX = 0, -- 1250
	maxX = 1400, -- 1251
	height = 230, -- 1252
	depth = LANE_ROAD, -- 1253
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1254
	solids = { -- 1255
		{ -- 1256
			x = 0, -- 1256
			w = 180, -- 1256
			h = 32, -- 1256
			y = 0, -- 1256
			label = "高处进口台 0–180 · 高 32", -- 1256
			lanes = {"upper"}, -- 1256
			art = "cover_stone" -- 1256
		}, -- 1256
		{ -- 1257
			x = 380, -- 1257
			w = 140, -- 1257
			h = 64, -- 1257
			y = 0, -- 1257
			label = "装卸石台 380–520 · 高 64", -- 1257
			lanes = {"upper"}, -- 1257
			art = "cover_stone" -- 1257
		}, -- 1257
		{ -- 1258
			x = 560, -- 1258
			w = 160, -- 1258
			h = 48, -- 1258
			y = 0, -- 1258
			label = "粮袋堆 560–720 · 高 48", -- 1258
			lanes = {"lower", "middle"}, -- 1258
			art = "grain_sack" -- 1258
		}, -- 1258
		{ -- 1259
			x = 1260, -- 1259
			w = 30, -- 1259
			h = 140, -- 1259
			y = 0, -- 1259
			label = "候检门左柱", -- 1259
			lanes = {"lower", "upper"}, -- 1259
			art = "gate_post" -- 1259
		}, -- 1259
		{ -- 1260
			x = 1330, -- 1260
			w = 30, -- 1260
			h = 140, -- 1260
			y = 0, -- 1260
			label = "候检门右柱", -- 1260
			lanes = {"lower", "upper"}, -- 1260
			art = "gate_post" -- 1260
		} -- 1260
	}, -- 1260
	zones = {{ -- 1262
		x0 = 780, -- 1262
		x1 = 1060, -- 1262
		y = 0, -- 1262
		h = 150, -- 1262
		tint = 1, -- 1262
		label = "后巷交火 780–1060" -- 1262
	}}, -- 1262
	arch = { -- 1263
		x0 = 0, -- 1263
		x1 = 0, -- 1263
		y = 0, -- 1263
		h = 0, -- 1263
		label = "" -- 1263
	}, -- 1263
	stairs = {{ -- 1264
		x0 = 140, -- 1265
		x1 = 200, -- 1265
		y0 = 0, -- 1265
		y1 = 32, -- 1265
		steps = 3, -- 1265
		label = "进口台阶", -- 1265
		lanes = {"upper"} -- 1265
	}, { -- 1266
		x0 = 260, -- 1266
		x1 = 380, -- 1266
		y0 = 0, -- 1266
		y1 = 64, -- 1266
		steps = 4, -- 1266
		label = "装卸坡 260–380 · 高 64", -- 1266
		lanes = {"upper"} -- 1266
	}}, -- 1266
	cart = NO_CART, -- 1268
	spawns = {{ -- 1269
		x = 860, -- 1270
		y = 0, -- 1270
		h = 84, -- 1270
		depth = 32, -- 1270
		label = "高处火器手 860", -- 1270
		kind = "gunner", -- 1270
		drop = "ammo" -- 1270
	}, { -- 1271
		x = 980, -- 1271
		y = 0, -- 1271
		h = 84, -- 1271
		depth = 0, -- 1271
		label = "墙脚火器手 980", -- 1271
		kind = "gunner", -- 1271
		drop = "ammo" -- 1271
	}}, -- 1271
	marks = {{x = 440, y = 0, kind = 0, label = "装卸坡观察位 440"}, {x = 620, y = 0, kind = 1, label = "粮袋后安全点 620"}, {x = 1300, y = 0, kind = 0, label = "候检门前 1300"}}, -- 1273
	dims = {{x0 = 260, x1 = 380, text = "装卸坡 120"}, {x0 = 560, x1 = 720, text = "粮袋 160"}}, -- 1278
	companion = {waitX = 620, waitDepth = 0, joinX = 1240}, -- 1279
	campaign = { -- 1280
		chapter = "S", -- 1280
		act = 3, -- 1280
		budget = 180, -- 1280
		goal = "reach_exit", -- 1280
		next = "c1-yard", -- 1280
		exitX = 1320, -- 1280
		checkpoint = 3 -- 1280
	} -- 1280
} -- 1280
--- C1 候检院：侧门横闩在门背，粮棚可见但被队栏、查验台与棚柱交错挡住。
-- 绕缺口进栏，截断压近者或穿查验台后到棚口；正面看门，转到背面才抬得动闩。
____exports.C1_YARD = { -- 1287
	key = "c1-yard", -- 1288
	name = "C1 · 候检院", -- 1289
	caption = "队栏与查验台把粮棚切成几段。绕缺口进栏，压近者会截断通路；侧门横闩要转到门背才抬得动。", -- 1290
	originX = 4800, -- 1291
	minX = 0, -- 1292
	maxX = 1900, -- 1293
	height = 240, -- 1294
	depth = LANE_ROAD, -- 1295
	floors = {{y = 0, x0 = 0, x1 = 1900}}, -- 1296
	solids = { -- 1297
		{ -- 1298
			x = 280, -- 1298
			w = 340, -- 1298
			h = 28, -- 1298
			y = 0, -- 1298
			label = "候检队栏 280–620 · 高 28", -- 1298
			lanes = {"lower", "middle"}, -- 1298
			art = "fence" -- 1298
		}, -- 1298
		{ -- 1299
			x = 820, -- 1299
			w = 180, -- 1299
			h = 44, -- 1299
			y = 0, -- 1299
			label = "查验台 820–1000 · 高 44", -- 1299
			lanes = {"lower", "middle"}, -- 1299
			art = "cover_wood" -- 1299
		}, -- 1299
		{ -- 1300
			x = 1100, -- 1300
			w = 40, -- 1300
			h = 150, -- 1300
			y = 0, -- 1300
			label = "棚柱 1100–1140", -- 1300
			lanes = {"lower", "middle"}, -- 1300
			art = "cover_wood" -- 1300
		}, -- 1300
		{ -- 1301
			x = 1240, -- 1301
			w = 40, -- 1301
			h = 150, -- 1301
			y = 0, -- 1301
			label = "棚柱 1240–1280", -- 1301
			lanes = {"lower", "middle"}, -- 1301
			art = "cover_wood" -- 1301
		}, -- 1301
		{ -- 1302
			x = 1600, -- 1302
			w = 160, -- 1302
			h = 48, -- 1302
			y = 0, -- 1302
			label = "粮棚袋堆 1600–1760 · 高 48", -- 1302
			lanes = {"lower", "middle"}, -- 1302
			art = "grain_sack" -- 1302
		}, -- 1302
		{ -- 1303
			x = 1780, -- 1303
			w = 50, -- 1303
			h = 150, -- 1303
			y = 0, -- 1303
			label = "侧门 1780–1830", -- 1303
			depth = LANE_ROAD, -- 1303
			art = "wall", -- 1303
			id = "c1_door" -- 1303
		}, -- 1303
		{ -- 1304
			x = 1755, -- 1305
			w = 30, -- 1305
			h = 24, -- 1305
			y = 40, -- 1305
			label = "侧门横闩（门框上侧）", -- 1305
			lanes = {"upper"}, -- 1305
			art = "latch", -- 1306
			id = "c1_latch", -- 1306
			interact = {kind = "raise_latch", reach = 56} -- 1306
		} -- 1306
	}, -- 1306
	zones = {{ -- 1309
		x0 = 760, -- 1309
		x1 = 1080, -- 1309
		y = 0, -- 1309
		h = 150, -- 1309
		tint = 1, -- 1309
		label = "查验台截断 820–1000" -- 1309
	}}, -- 1309
	arch = { -- 1310
		x0 = 0, -- 1310
		x1 = 0, -- 1310
		y = 0, -- 1310
		h = 0, -- 1310
		label = "" -- 1310
	}, -- 1310
	stairs = {}, -- 1311
	cart = NO_CART, -- 1312
	spawns = {{ -- 1313
		x = 900, -- 1314
		y = 0, -- 1314
		h = 84, -- 1314
		depth = 0, -- 1314
		label = "截断压近者 900", -- 1314
		kind = "breaker", -- 1314
		drop = "wedge" -- 1314
	}, { -- 1315
		x = 1200, -- 1315
		y = 0, -- 1315
		h = 84, -- 1315
		depth = 32, -- 1315
		label = "棚柱后火器手 1200", -- 1315
		kind = "gunner", -- 1315
		drop = "ammo" -- 1315
	}}, -- 1315
	marks = {{x = 1000, y = 0, kind = 1, label = "查验台后等待位 1000"}, {x = 1700, y = 0, kind = 0, label = "侧门正面 1700"}, {x = 1860, y = 0, kind = 0, label = "门背出口 1860"}}, -- 1317
	dims = {{x0 = 820, x1 = 1000, text = "查验台 180"}, {x0 = 1780, x1 = 1830, text = "侧门 50"}}, -- 1322
	companion = {waitX = 1000, waitDepth = 0, joinX = 1700, followAfter = "raise_latch"}, -- 1323
	campaign = { -- 1324
		chapter = "C", -- 1324
		act = 1, -- 1324
		budget = 270, -- 1324
		goal = "raise_latch", -- 1324
		next = "c2-granary", -- 1324
		exitX = 1860, -- 1324
		checkpoint = 4 -- 1324
	} -- 1324
} -- 1324
--- C2 军粮棚：粮袋安全区居中，远柱木帘与近侧车轨分列。
-- 有残盾可以在暴露轨段架起来挡一发；空手路线先绕上远柱放帘，再回来握车柄。
____exports.C2_GRANARY = { -- 1331
	key = "c2-granary", -- 1332
	name = "C2 · 军粮棚", -- 1333
	caption = "空筐围挡、暴露轨段与远柱木帘。先绕上远柱放帘，或架残盾，再握车柄把车推入轮窝并抬连杆闩。", -- 1334
	originX = 6700, -- 1335
	minX = 0, -- 1336
	maxX = 1800, -- 1337
	height = 240, -- 1338
	depth = LANE_ROAD, -- 1339
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1340
	solids = { -- 1341
		{ -- 1342
			x = 900, -- 1343
			w = 76, -- 1343
			h = 44, -- 1343
			y = 0, -- 1343
			label = "空筐围挡 900–976 · 高 44", -- 1343
			lanes = {"lower", "middle"}, -- 1343
			art = "basket_wall", -- 1344
			id = "c2_basket", -- 1344
			breakable = {kind = "basket_wall", hp = 2, wedgeable = false} -- 1344
		}, -- 1344
		{ -- 1346
			x = 600, -- 1346
			w = 300, -- 1346
			h = 48, -- 1346
			y = 0, -- 1346
			label = "粮袋安全区 600–900 · 高 48", -- 1346
			lanes = {"lower", "middle"}, -- 1346
			art = "grain_sack" -- 1346
		}, -- 1346
		{ -- 1347
			x = 980, -- 1347
			w = 40, -- 1347
			h = 24, -- 1347
			y = 0, -- 1347
			label = "棚口下轨台 980–1020 · 高 24", -- 1347
			lanes = {"lower", "middle"}, -- 1347
			art = "cover_stone" -- 1347
		}, -- 1347
		{ -- 1348
			x = 1200, -- 1349
			w = 40, -- 1349
			h = 150, -- 1349
			y = 0, -- 1349
			label = "远柱 1200–1240 · 高 150", -- 1349
			lanes = {"upper"}, -- 1349
			art = "cover_wood", -- 1350
			id = "c2_post", -- 1350
			interact = {kind = "lower_curtain", reach = 46} -- 1350
		}, -- 1350
		{ -- 1352
			x = 1240, -- 1353
			w = 120, -- 1353
			h = 120, -- 1353
			y = 24, -- 1353
			label = "木帘落点 1240–1360", -- 1353
			lanes = {"lower", "middle"}, -- 1353
			art = "curtain", -- 1354
			soft = true, -- 1354
			id = "c2_curtain", -- 1354
			hidden = true -- 1354
		}, -- 1354
		{ -- 1356
			x = 1560, -- 1357
			w = 30, -- 1357
			h = 24, -- 1357
			y = 40, -- 1357
			label = "连杆抬闩 1560–1590", -- 1357
			lanes = {"middle"}, -- 1357
			art = "latch", -- 1358
			id = "c2_latch", -- 1358
			interact = {kind = "raise_latch", reach = 50} -- 1358
		}, -- 1358
		{ -- 1360
			x = 1720, -- 1360
			w = 30, -- 1360
			h = 150, -- 1360
			y = 0, -- 1360
			label = "棚尾门柱", -- 1360
			lanes = {"lower", "upper"}, -- 1360
			art = "gate_post" -- 1360
		} -- 1360
	}, -- 1360
	zones = {{ -- 1362
		x0 = 1000, -- 1362
		x1 = 1200, -- 1362
		y = 0, -- 1362
		h = 150, -- 1362
		tint = 1, -- 1362
		label = "暴露轨段 1000–1200" -- 1362
	}}, -- 1362
	arch = { -- 1363
		x0 = 0, -- 1363
		x1 = 0, -- 1363
		y = 0, -- 1363
		h = 0, -- 1363
		label = "" -- 1363
	}, -- 1363
	stairs = {}, -- 1364
	cart = { -- 1365
		startX = 1150, -- 1366
		endX = 1500, -- 1366
		baseY = 0, -- 1366
		depth = 0, -- 1366
		bodyW = 48, -- 1366
		bodyH = 26, -- 1366
		wheelR = 12, -- 1366
		handleOffset = -50, -- 1366
		clothSide = -1 -- 1366
	}, -- 1366
	spawns = {{ -- 1368
		x = 1580, -- 1369
		y = 0, -- 1369
		h = 84, -- 1369
		depth = 0, -- 1369
		label = "棚尾火器手 1580", -- 1369
		kind = "gunner", -- 1369
		drop = "ammo" -- 1369
	}, { -- 1370
		x = 1340, -- 1370
		y = 0, -- 1370
		h = 84, -- 1370
		depth = 32, -- 1370
		label = "远侧持盾手 1340", -- 1370
		kind = "shield", -- 1370
		shieldHp = 2, -- 1370
		drop = "shield" -- 1370
	}}, -- 1370
	marks = {{x = 760, y = 0, kind = 1, label = "袋堆后等待位 760"}, {x = 1100, y = 0, kind = 0, label = "车柄 1100"}, {x = 1500, y = 0, kind = 0, label = "轮窝 1500"}, {x = 1700, y = 0, kind = 0, label = "棚尾出口 1700"}}, -- 1372
	dims = {{x0 = 1150, x1 = 1500, text = "推车 350"}, {x0 = 1240, x1 = 1360, text = "木帘 120"}}, -- 1378
	companion = {waitX = 760, waitDepth = LANE_DEPTH.upper, joinX = 1700, groundBypass = {x0 = 600, x1 = 1020}}, -- 1379
	campaign = { -- 1380
		chapter = "C", -- 1380
		act = 2, -- 1380
		budget = 360, -- 1380
		goal = "dock_cart", -- 1380
		exitX = 1700, -- 1380
		checkpoint = 5 -- 1380
	} -- 1380
} -- 1380
____exports.CAMPAIGN_ROOMS = { -- 1383
	____exports.S1_CROSSROAD, -- 1383
	____exports.S2_DRYGOODS, -- 1383
	____exports.S3_ARCHWAY, -- 1383
	____exports.C1_YARD, -- 1383
	____exports.C2_GRANARY -- 1383
} -- 1383
--- 第一幕无缝古城（city_night，0..7200）：
-- 将原 7 个零碎黑屏房（周家后屋 → 后院 → 城西集市与布行 → 石牌楼 → 候检院 → 军粮棚 → 北城门）
-- 合并为一张 1:1 真实建筑比例的连续夜城地图，零黑屏切房，进出屋舍平滑掀盖推拉镜头。
____exports.CITY_NIGHT_ROOM = { -- 1396
	key = "city_night", -- 1397
	originX = 0, -- 1398
	name = "第一幕 · 宁村夜城", -- 1399
	caption = "周家后屋 → 城西集市布行 → 石牌楼与候检院 → 军粮棚推车 → 北城门死守突围（无缝一镜到底）", -- 1400
	minX = 0, -- 1401
	maxX = 7060, -- 1402
	height = 240, -- 1403
	depth = LANE_ROAD, -- 1404
	floors = {{y = 0, x0 = 0, x1 = 7060}}, -- 1405
	solids = { -- 1406
		{ -- 1408
			x = 152, -- 1408
			w = 98, -- 1408
			h = 32, -- 1408
			y = 0, -- 1408
			label = "倒柜 152–250 · 高 32", -- 1408
			lanes = {"lower", "middle"}, -- 1408
			art = "cover_wood" -- 1408
		}, -- 1408
		{ -- 1409
			x = 56, -- 1409
			w = 44, -- 1409
			h = 18, -- 1409
			y = 0, -- 1409
			label = "侧灶 56–100 · 高 18", -- 1409
			decorative = true, -- 1409
			art = "stove_hearth" -- 1409
		}, -- 1409
		{ -- 1410
			x = 396, -- 1410
			w = 34, -- 1410
			h = 12, -- 1410
			y = 0, -- 1410
			label = "井沿 396–430 · 高 12", -- 1410
			decorative = true, -- 1410
			art = "well" -- 1410
		}, -- 1410
		{ -- 1413
			x = 1180, -- 1413
			w = 72, -- 1413
			h = 42, -- 1413
			y = 0, -- 1413
			label = "集市竹筐摊 1180–1252", -- 1413
			lanes = {"lower", "middle"}, -- 1413
			art = "basket_wall", -- 1413
			id = "cn_basket_1", -- 1413
			breakable = {kind = "basket_wall", hp = 2, wedgeable = false} -- 1413
		}, -- 1413
		{ -- 1414
			x = 1360, -- 1414
			w = 92, -- 1414
			h = 44, -- 1414
			y = 0, -- 1414
			label = "货摊木柜 1360–1452", -- 1414
			lanes = {"middle", "upper"}, -- 1414
			art = "cover_wood" -- 1414
		}, -- 1414
		{ -- 1415
			x = 1690, -- 1415
			w = 100, -- 1415
			h = 44, -- 1415
			y = 0, -- 1415
			label = "布行长柜台 1690–1790", -- 1415
			lanes = {"lower", "middle"}, -- 1415
			art = "cover_wood" -- 1415
		}, -- 1415
		{ -- 1416
			x = 1890, -- 1417
			w = 36, -- 1417
			h = 120, -- 1417
			y = 0, -- 1417
			label = "布行窗板索 1890–1926", -- 1417
			lanes = {"upper"}, -- 1417
			art = "cover_wood", -- 1418
			id = "s2_board", -- 1418
			interact = {kind = "open_board", reach = 52} -- 1418
		}, -- 1418
		{ -- 1420
			x = 1930, -- 1421
			w = 88, -- 1421
			h = 48, -- 1421
			y = 0, -- 1421
			label = "布行落窗板 1930–2018", -- 1421
			lanes = {"lower", "middle"}, -- 1421
			art = "board", -- 1422
			id = "s2_board_cover", -- 1422
			hidden = true -- 1422
		}, -- 1422
		{ -- 1424
			x = 2080, -- 1424
			w = 78, -- 1424
			h = 42, -- 1424
			y = 0, -- 1424
			label = "染坊石墩 2080–2158", -- 1424
			lanes = {"middle", "upper"}, -- 1424
			art = "cover_stone" -- 1424
		}, -- 1424
		{ -- 1425
			x = 2420, -- 1425
			w = 58, -- 1425
			h = 36, -- 1425
			y = 0, -- 1425
			label = "街尾石槽 2420–2478", -- 1425
			lanes = {"lower"}, -- 1425
			art = "cover_stone" -- 1425
		}, -- 1425
		{ -- 1428
			x = 2880, -- 1428
			w = 36, -- 1428
			h = 136, -- 1428
			y = 0, -- 1428
			label = "牌楼左石柱", -- 1428
			lanes = {"lower", "upper"}, -- 1428
			art = "gate_post" -- 1428
		}, -- 1428
		{ -- 1429
			x = 3160, -- 1429
			w = 68, -- 1429
			h = 40, -- 1429
			y = 0, -- 1429
			label = "候检木栅 3160–3228", -- 1429
			lanes = {"lower", "middle"}, -- 1429
			art = "fence" -- 1429
		}, -- 1429
		{ -- 1430
			x = 3420, -- 1430
			w = 96, -- 1430
			h = 44, -- 1430
			y = 0, -- 1430
			label = "候检查验台 3420–3516", -- 1430
			lanes = {"middle", "upper"}, -- 1430
			art = "cover_wood" -- 1430
		}, -- 1430
		{ -- 1431
			x = 3730, -- 1432
			w = 32, -- 1432
			h = 30, -- 1432
			y = 36, -- 1432
			label = "粮棚侧门横闩 3730–3762", -- 1432
			lanes = {"middle"}, -- 1432
			art = "latch", -- 1433
			id = "c1_latch", -- 1433
			interact = {kind = "raise_latch", reach = 56} -- 1433
		}, -- 1433
		{ -- 1435
			x = 3826, -- 1436
			w = 28, -- 1436
			h = 146, -- 1436
			y = 0, -- 1436
			label = "粮棚侧木门 3826–3854", -- 1436
			depth = LANE_ROAD, -- 1436
			art = "wall", -- 1437
			id = "c1_door" -- 1437
		}, -- 1437
		{ -- 1441
			x = 4080, -- 1441
			w = 112, -- 1441
			h = 48, -- 1441
			y = 0, -- 1441
			label = "粮袋掩体堆 4080–4192", -- 1441
			lanes = {"lower", "middle"}, -- 1441
			art = "grain_sack" -- 1441
		}, -- 1441
		{ -- 1442
			x = 4380, -- 1442
			w = 92, -- 1442
			h = 46, -- 1442
			y = 0, -- 1442
			label = "高垛米袋 4380–4472", -- 1442
			lanes = {"upper"}, -- 1442
			art = "grain_sack" -- 1442
		}, -- 1442
		{ -- 1443
			x = 4720, -- 1444
			w = 36, -- 1444
			h = 148, -- 1444
			y = 0, -- 1444
			label = "粮棚远柱 4720–4756", -- 1444
			lanes = {"upper"}, -- 1444
			art = "cover_wood", -- 1445
			id = "c2_post", -- 1445
			interact = {kind = "lower_curtain", reach = 52} -- 1445
		}, -- 1445
		{ -- 1447
			x = 4756, -- 1448
			w = 110, -- 1448
			h = 120, -- 1448
			y = 24, -- 1448
			label = "木帘落点 4756–4866", -- 1448
			lanes = {"lower", "middle"}, -- 1448
			art = "curtain", -- 1449
			soft = true, -- 1449
			id = "c2_curtain", -- 1449
			hidden = true -- 1449
		}, -- 1449
		{ -- 1451
			x = 5040, -- 1452
			w = 32, -- 1452
			h = 28, -- 1452
			y = 38, -- 1452
			label = "粮棚连杆抬闩 5040–5072", -- 1452
			lanes = {"middle"}, -- 1452
			art = "latch", -- 1453
			id = "c2_latch", -- 1453
			interact = {kind = "raise_latch", reach = 56} -- 1453
		}, -- 1453
		{ -- 1455
			x = 5264, -- 1456
			w = 28, -- 1456
			h = 152, -- 1456
			y = 0, -- 1456
			label = "粮棚后栅门 5264–5292", -- 1456
			depth = LANE_ROAD, -- 1456
			art = "wall", -- 1457
			id = "c2_gate_door" -- 1457
		}, -- 1457
		{ -- 1461
			x = 5720, -- 1461
			w = 60, -- 1461
			h = 60, -- 1461
			y = 0, -- 1461
			label = "城门绞盘 5720–5780 · 高 60", -- 1461
			lanes = {"middle"}, -- 1461
			art = "winch" -- 1461
		}, -- 1461
		{ -- 1462
			x = 6200, -- 1462
			w = 80, -- 1462
			h = 44, -- 1462
			y = 0, -- 1462
			label = "城门街垒 6200–6280 · 高 44", -- 1462
			lanes = {"middle", "upper"}, -- 1462
			art = "cover_stone" -- 1462
		}, -- 1462
		{ -- 1463
			x = 6520, -- 1463
			w = 24, -- 1463
			h = 160, -- 1463
			y = 0, -- 1463
			label = "北城门左门柱", -- 1463
			lanes = {"lower", "upper"}, -- 1463
			art = "gate_post" -- 1463
		}, -- 1463
		{ -- 1464
			x = 6696, -- 1464
			w = 24, -- 1464
			h = 160, -- 1464
			y = 0, -- 1464
			label = "北城门右门柱", -- 1464
			lanes = {"lower", "upper"}, -- 1464
			art = "gate_post" -- 1464
		}, -- 1464
		{ -- 1465
			x = 6720, -- 1465
			w = 160, -- 1465
			h = 180, -- 1465
			y = 0, -- 1465
			label = "北城门外墙 6720", -- 1465
			depth = LANE_ROAD, -- 1465
			art = "wall" -- 1465
		}, -- 1465
		{ -- 1466
			x = 6520, -- 1466
			w = 200, -- 1466
			h = 56, -- 1466
			y = 160, -- 1466
			label = "北城门门楣 6520–6720", -- 1466
			depth = LANE_ROAD, -- 1466
			art = "wall" -- 1466
		} -- 1466
	}, -- 1466
	zones = {{ -- 1468
		x0 = 380, -- 1469
		x1 = 470, -- 1469
		y = 0, -- 1469
		h = 6, -- 1469
		tint = 2, -- 1469
		label = "旧井 380–470" -- 1469
	}, { -- 1470
		x0 = 6540, -- 1470
		x1 = 6680, -- 1470
		y = 0, -- 1470
		h = 8, -- 1470
		tint = 4, -- 1470
		label = "北城门洞 6540–6680" -- 1470
	}}, -- 1470
	arch = { -- 1472
		x0 = 0, -- 1472
		x1 = 0, -- 1472
		y = 0, -- 1472
		h = 0, -- 1472
		label = "" -- 1472
	}, -- 1472
	stairs = {}, -- 1473
	cart = { -- 1474
		startX = 4600, -- 1475
		endX = 4940, -- 1475
		baseY = 0, -- 1475
		depth = 0, -- 1475
		bodyW = 48, -- 1475
		bodyH = 26, -- 1475
		wheelR = 12, -- 1475
		handleOffset = -50, -- 1475
		clothSide = -1 -- 1475
	}, -- 1475
	spawns = { -- 1478
		{ -- 1480
			x = 1520, -- 1480
			y = 0, -- 1480
			h = 84, -- 1480
			depth = 0, -- 1480
			label = "集市火器手 1520", -- 1480
			kind = "gunner", -- 1480
			drop = "ammo" -- 1480
		}, -- 1480
		{ -- 1481
			x = 1850, -- 1481
			y = 0, -- 1481
			h = 84, -- 1481
			depth = 26, -- 1481
			label = "布行火器手 1850", -- 1481
			kind = "gunner", -- 1481
			drop = "ammo" -- 1481
		}, -- 1481
		{ -- 1482
			x = 2220, -- 1482
			y = 0, -- 1482
			h = 84, -- 1482
			depth = -18, -- 1482
			label = "染坊持盾手 2220", -- 1482
			kind = "shield", -- 1482
			shieldHp = 2, -- 1482
			drop = "shield" -- 1482
		}, -- 1482
		{ -- 1484
			x = 3290, -- 1484
			y = 0, -- 1484
			h = 84, -- 1484
			depth = 18, -- 1484
			label = "候检巡卒 3290", -- 1484
			kind = "gunner", -- 1484
			drop = "ammo" -- 1484
		}, -- 1484
		{ -- 1485
			x = 3610, -- 1485
			y = 0, -- 1485
			h = 84, -- 1485
			depth = -16, -- 1485
			label = "院口火器手 3610", -- 1485
			kind = "gunner", -- 1485
			drop = "wedge" -- 1485
		}, -- 1485
		{ -- 1487
			x = 4320, -- 1487
			y = 0, -- 1487
			h = 84, -- 1487
			depth = -18, -- 1487
			label = "粮棚火器手 4320", -- 1487
			kind = "gunner", -- 1487
			drop = "ammo" -- 1487
		}, -- 1487
		{ -- 1488
			x = 4920, -- 1488
			y = 0, -- 1488
			h = 84, -- 1488
			depth = 20, -- 1488
			label = "棚尾持盾手 4920", -- 1488
			kind = "shield", -- 1488
			shieldHp = 2, -- 1488
			drop = "shield" -- 1488
		} -- 1488
	}, -- 1488
	pickups = { -- 1490
		{ -- 1491
			id = "cn_ammo_1", -- 1491
			kind = "ammo", -- 1491
			x = 1620, -- 1491
			y = 0, -- 1491
			depth = -24, -- 1491
			label = "弹丸袋" -- 1491
		}, -- 1491
		{ -- 1492
			id = "cn_wood_1", -- 1492
			kind = "wood", -- 1492
			x = 2340, -- 1492
			y = 0, -- 1492
			depth = 20, -- 1492
			label = "松木料" -- 1492
		}, -- 1492
		{ -- 1493
			id = "cn_ammo_2", -- 1493
			kind = "ammo", -- 1493
			x = 3460, -- 1493
			y = 0, -- 1493
			depth = -24, -- 1493
			label = "弹丸袋" -- 1493
		}, -- 1493
		{ -- 1494
			id = "cn_bell_1", -- 1494
			kind = "bell", -- 1494
			x = 4520, -- 1494
			y = 0, -- 1494
			depth = -28, -- 1494
			label = "铜铃筹" -- 1494
		}, -- 1494
		{ -- 1495
			id = "cn_ammo_3", -- 1495
			kind = "ammo", -- 1495
			x = 5480, -- 1495
			y = 0, -- 1495
			depth = 0, -- 1495
			label = "弹丸袋" -- 1495
		} -- 1495
	}, -- 1495
	marks = { -- 1497
		{x = 300, y = 0, kind = 1, label = "倒柜后小满 300"}, -- 1498
		{x = 640, y = 0, kind = 0, label = "周家屋门 640"}, -- 1499
		{x = 930, y = 0, kind = 0, label = "院门入集市 930"}, -- 1500
		{x = 2880, y = 0, kind = 0, label = "石牌楼 2880"}, -- 1501
		{x = 3826, y = 0, kind = 0, label = "军粮棚口 3826"}, -- 1502
		{x = 4940, y = 0, kind = 0, label = "车轮窝 4940"}, -- 1503
		{x = 5798, y = 0, kind = 1, label = "北城门绞盘 5798"}, -- 1504
		{x = 6540, y = 0, kind = 3, label = "北城门边 6540"}, -- 1505
		{x = 6640, y = 0, kind = 1, label = "门洞等待点 6640"}, -- 1506
		{x = 6670, y = 0, kind = 3, label = "出北城门 6670"} -- 1507
	}, -- 1507
	dims = {{x0 = 0, x1 = 640, text = "周家后屋"}, {x0 = 960, x1 = 2740, text = "城西集市布行"}, {x0 = 3880, x1 = 5340, text = "军粮棚"}, {x0 = 5720, x1 = 6720, text = "北城门广场"}}, -- 1509
	story = {prologue = {giveReach = 46}, gate = { -- 1515
		winchX = 5798, -- 1517
		waitX = 6640, -- 1517
		doorX = 6540, -- 1517
		exitX = 6670, -- 1517
		holdTicks = 2700 -- 1517
	}} -- 1517
} -- 1517
--- 第二幕男主线连续北山道（north_road，0..5600）：
-- 将原 6 个切碎段落（gatepath + escort1..5）收束为一条有起承转合的连续北上山路：
-- - A 段（0..1900）：牵手出城 → 高石阶背起小满 → 首次背负突围 + 拾取松木与铜铃；
-- - B 段（1900..3600）：山腰避风棚暖灯歇脚 → 放下小满交心（Anchor 4B）→ 工台改制火铳 + 1 次简明行军专长 → 试射再背起；
-- - C 段（3600..5600）：危崖破晓压境 → 最终 4 敌突围 → 直抵北塔门前触发团圆结局。
____exports.NORTH_ROAD_ROOM = { -- 1528
	key = "north_road", -- 1529
	originX = 0, -- 1530
	name = "第二幕 · 北塔山道", -- 1531
	caption = "城外残坊背起小满 → 山腰工棚歇脚改制火铳 → 危崖破晓直抵北塔（连续山道）", -- 1532
	minX = 0, -- 1533
	maxX = 5600, -- 1534
	height = 240, -- 1535
	depth = LANE_ROAD, -- 1536
	floors = {{y = 0, x0 = 0, x1 = 5600}}, -- 1537
	solids = { -- 1538
		{ -- 1540
			x = 340, -- 1540
			w = 84, -- 1540
			h = 38, -- 1540
			y = 0, -- 1540
			label = "城外矮石墙 340–424", -- 1540
			lanes = {"upper"}, -- 1540
			art = "cover_stone" -- 1540
		}, -- 1540
		{ -- 1541
			x = 1080, -- 1541
			w = 90, -- 1541
			h = 44, -- 1541
			y = 0, -- 1541
			label = "断墙掩体 1080–1170", -- 1541
			lanes = {"lower", "middle"}, -- 1541
			art = "cover_stone" -- 1541
		}, -- 1541
		{ -- 1542
			x = 1440, -- 1542
			w = 80, -- 1542
			h = 42, -- 1542
			y = 0, -- 1542
			label = "残木车厢 1440–1520", -- 1542
			lanes = {"middle", "upper"}, -- 1542
			art = "cover_wood" -- 1542
		}, -- 1542
		{ -- 1545
			x = 2560, -- 1545
			w = 120, -- 1545
			h = 44, -- 1545
			y = 0, -- 1545
			label = "避风棚工台 2560–2680 · 高 44", -- 1545
			lanes = {"middle", "upper"}, -- 1545
			art = "cover_wood", -- 1545
			id = "e3_bench" -- 1545
		}, -- 1545
		{ -- 1546
			x = 2740, -- 1546
			w = 48, -- 1546
			h = 52, -- 1546
			y = 0, -- 1546
			label = "试射薄掩体 2740–2788 · 高 52", -- 1546
			lanes = {"lower", "middle"}, -- 1546
			art = "cover_stone", -- 1546
			id = "e3_cover" -- 1546
		}, -- 1546
		{ -- 1547
			x = 3180, -- 1547
			w = 36, -- 1547
			h = 136, -- 1547
			y = 0, -- 1547
			label = "出棚木门柱", -- 1547
			lanes = {"lower", "upper"}, -- 1547
			art = "gate_post" -- 1547
		}, -- 1547
		{ -- 1550
			x = 3820, -- 1550
			w = 88, -- 1550
			h = 42, -- 1550
			y = 0, -- 1550
			label = "塌方石堆 3820–3908", -- 1550
			lanes = {"lower", "middle"}, -- 1550
			art = "cover_stone", -- 1550
			id = "nr_fall_1" -- 1550
		}, -- 1550
		{ -- 1551
			x = 4160, -- 1551
			w = 28, -- 1551
			h = 50, -- 1551
			y = 0, -- 1551
			label = "薄木护板 4160", -- 1551
			lanes = {"upper"}, -- 1551
			art = "cover_wood", -- 1551
			id = "nr_wood_1", -- 1551
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 1551
		}, -- 1551
		{ -- 1552
			x = 4480, -- 1552
			w = 94, -- 1552
			h = 44, -- 1552
			y = 0, -- 1552
			label = "危崖石墩 4480–4574", -- 1552
			lanes = {"middle", "upper"}, -- 1552
			art = "cover_stone" -- 1552
		}, -- 1552
		{ -- 1553
			x = 4920, -- 1553
			w = 86, -- 1553
			h = 42, -- 1553
			y = 0, -- 1553
			label = "塔道残碑 4920–5006", -- 1553
			lanes = {"lower", "middle"}, -- 1553
			art = "cover_stone" -- 1553
		}, -- 1553
		{ -- 1554
			x = 5540, -- 1554
			w = 60, -- 1554
			h = 200, -- 1554
			y = 0, -- 1554
			label = "北塔山门壁 5540–5600", -- 1554
			depth = LANE_ROAD, -- 1554
			art = "wall" -- 1554
		} -- 1554
	}, -- 1554
	zones = {{ -- 1556
		x0 = 2440, -- 1557
		x1 = 3060, -- 1557
		y = 0, -- 1557
		h = 130, -- 1557
		tint = 3, -- 1557
		label = "山腰暖灯避风棚 2440–3060" -- 1557
	}}, -- 1557
	arch = { -- 1559
		x0 = 0, -- 1559
		x1 = 0, -- 1559
		y = 0, -- 1559
		h = 0, -- 1559
		label = "" -- 1559
	}, -- 1559
	stairs = {{ -- 1560
		x0 = 680, -- 1561
		x1 = 780, -- 1561
		y0 = 0, -- 1561
		y1 = 36, -- 1561
		steps = 4, -- 1561
		label = "城外高石阶 680–780", -- 1561
		lanes = {"lower", "middle", "upper"} -- 1561
	}}, -- 1561
	cart = NO_CART, -- 1563
	spawns = { -- 1564
		{ -- 1566
			x = 1280, -- 1566
			y = 0, -- 1566
			h = 84, -- 1566
			depth = 24, -- 1566
			label = "山脚火器手 1280", -- 1566
			kind = "gunner", -- 1566
			drop = "ammo" -- 1566
		}, -- 1566
		{ -- 1567
			x = 1580, -- 1567
			y = 0, -- 1567
			h = 84, -- 1567
			depth = -18, -- 1567
			label = "残坊持盾手 1580", -- 1567
			kind = "shield", -- 1567
			shieldHp = 2, -- 1567
			drop = "shield" -- 1567
		}, -- 1567
		{ -- 1568
			x = 1780, -- 1568
			y = 0, -- 1568
			h = 84, -- 1568
			depth = 16, -- 1568
			label = "山坡破障手 1780", -- 1568
			kind = "breaker", -- 1568
			drop = "wedge" -- 1568
		}, -- 1568
		{ -- 1570
			x = 2860, -- 1570
			y = 0, -- 1570
			h = 84, -- 1570
			depth = 16, -- 1570
			label = "试射靶一 2860", -- 1570
			kind = "target" -- 1570
		}, -- 1570
		{ -- 1571
			x = 2980, -- 1571
			y = 0, -- 1571
			h = 84, -- 1571
			depth = -16, -- 1571
			label = "试射靶二 2980", -- 1571
			kind = "target" -- 1571
		}, -- 1571
		{ -- 1573
			x = 4040, -- 1573
			y = 0, -- 1573
			h = 84, -- 1573
			depth = 26, -- 1573
			label = "危崖火器手 4040", -- 1573
			kind = "gunner", -- 1573
			drop = "ammo" -- 1573
		}, -- 1573
		{ -- 1574
			x = 4380, -- 1574
			y = 0, -- 1574
			h = 84, -- 1574
			depth = -22, -- 1574
			label = "山道破障手 4380", -- 1574
			kind = "breaker", -- 1574
			drop = "wedge" -- 1574
		}, -- 1574
		{ -- 1575
			x = 4720, -- 1575
			y = 0, -- 1575
			h = 84, -- 1575
			depth = 14, -- 1575
			label = "塔前持盾手 4720", -- 1575
			kind = "shield", -- 1575
			shieldHp = 2, -- 1575
			drop = "shield" -- 1575
		}, -- 1575
		{ -- 1576
			x = 5120, -- 1576
			y = 0, -- 1576
			h = 84, -- 1576
			depth = -12, -- 1576
			label = "塔前火器手 5120", -- 1576
			kind = "gunner", -- 1576
			drop = "ammo" -- 1576
		} -- 1576
	}, -- 1576
	pickups = { -- 1578
		{ -- 1579
			id = "nr_wood_1", -- 1579
			kind = "wood", -- 1579
			x = 1360, -- 1579
			y = 0, -- 1579
			depth = -24, -- 1579
			label = "松木料" -- 1579
		}, -- 1579
		{ -- 1580
			id = "nr_bell_1", -- 1580
			kind = "bell", -- 1580
			x = 1680, -- 1580
			y = 0, -- 1580
			depth = 24, -- 1580
			label = "铜铃筹" -- 1580
		}, -- 1580
		{ -- 1581
			id = "nr_wood_2", -- 1581
			kind = "wood", -- 1581
			x = 2180, -- 1581
			y = 0, -- 1581
			depth = 0, -- 1581
			label = "松木料" -- 1581
		}, -- 1581
		{ -- 1582
			id = "nr_bell_2", -- 1582
			kind = "bell", -- 1582
			x = 2320, -- 1582
			y = 0, -- 1582
			depth = -20, -- 1582
			label = "铜铃筹" -- 1582
		}, -- 1582
		{ -- 1583
			id = "nr_ammo_1", -- 1583
			kind = "ammo", -- 1583
			x = 3560, -- 1583
			y = 0, -- 1583
			depth = 0, -- 1583
			label = "弹丸袋" -- 1583
		}, -- 1583
		{ -- 1584
			id = "nr_ammo_2", -- 1584
			kind = "ammo", -- 1584
			x = 4620, -- 1584
			y = 0, -- 1584
			depth = -26, -- 1584
			label = "弹丸袋" -- 1584
		} -- 1584
	}, -- 1584
	marks = { -- 1586
		{x = 760, y = 0, kind = 1, label = "高石阶背起小满 760"}, -- 1587
		{x = 2480, y = 0, kind = 0, label = "避风棚歇脚点 2480"}, -- 1588
		{x = 2620, y = 0, kind = 3, label = "改制工台 2620"}, -- 1589
		{x = 3180, y = 0, kind = 0, label = "重新背起出发 3180"}, -- 1590
		{x = 5440, y = 0, kind = 0, label = "抵北塔山门 5440"} -- 1591
	}, -- 1591
	dims = {{x0 = 0, x1 = 1900, text = "城外残坊"}, {x0 = 2440, x1 = 3060, text = "山腰避风棚"}, {x0 = 3600, x1 = 5600, text = "危崖赴塔"}}, -- 1593
	campaign = { -- 1598
		chapter = "O", -- 1598
		act = 1, -- 1598
		budget = 360, -- 1598
		goal = "reach_exit", -- 1598
		exitX = 5440, -- 1598
		next = "tower", -- 1598
		checkpoint = 1, -- 1598
		reloadPuzzle = true -- 1598
	}, -- 1598
	story = {gatepath = {carryX = 760, exitX = 5440, next = "tower"}} -- 1599
} -- 1599
____exports.ROOMS = { -- 1602
	____exports.PROLOGUE_ROOM, -- 1602
	____exports.STREET_ROOM, -- 1602
	____exports.S1_CROSSROAD, -- 1602
	____exports.S2_DRYGOODS, -- 1602
	____exports.S3_ARCHWAY, -- 1602
	____exports.C1_YARD, -- 1602
	____exports.C2_GRANARY, -- 1602
	____exports.CHECKPOINT_ROOM, -- 1602
	____exports.GATE_ROOM, -- 1602
	____exports.GATE_PATH_ROOM, -- 1602
	____exports.ESCORT1_ROOM, -- 1602
	____exports.ESCORT2_ROOM, -- 1602
	____exports.ESCORT3_ROOM, -- 1602
	____exports.ESCORT4_ROOM, -- 1602
	____exports.ESCORT5_ROOM, -- 1602
	____exports.OUTSIDE_ROOM, -- 1602
	____exports.VILLAGE_ROOM, -- 1602
	____exports.FOREST_ROOM, -- 1602
	____exports.TOWER_ROOM, -- 1602
	____exports.MUSEUM_ROOM, -- 1602
	____exports.CITY_NIGHT_ROOM, -- 1602
	____exports.NORTH_ROAD_ROOM -- 1602
} -- 1602
function ____exports.roomIndexByKey(key) -- 1627
	return __TS__ArrayFindIndex( -- 1628
		____exports.ROOMS, -- 1628
		function(____, room) return room.key == key end -- 1628
	) -- 1628
end -- 1627
local function placeSolids(room) -- 1631
	local blocks = {} -- 1632
	for ____, solid in ipairs(room.solids) do -- 1633
		local x = solid.x + room.originX -- 1634
		if room.depth ~= nil and solid.lanes ~= nil then -- 1635
			for ____, depth in ipairs(laneFootprints(solid.lanes)) do -- 1636
				blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x, depth = depth, lanes = nil}) -- 1637
			end -- 1637
		else -- 1637
			blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x}) -- 1640
		end -- 1640
	end -- 1640
	return blocks -- 1643
end -- 1631
local function placeStairs(room) -- 1646
	local out = {} -- 1647
	for ____, stair in ipairs(room.stairs) do -- 1648
		local x0 = stair.x0 + room.originX -- 1649
		local x1 = stair.x1 + room.originX -- 1650
		if room.depth ~= nil and stair.lanes ~= nil then -- 1651
			for ____, depth in ipairs(laneFootprints(stair.lanes)) do -- 1652
				out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1, depth = depth, lanes = nil}) -- 1653
			end -- 1653
		else -- 1653
			out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1}) -- 1656
		end -- 1656
	end -- 1656
	return out -- 1659
end -- 1646
--- 把段内坐标搬进世界坐标：只加 originX，段内锚点一律不改。
-- 返回新对象，`rooms.ts` 里的常量保持可读的段内读数。
function ____exports.withOrigin(room) -- 1666
	local ox = room.originX -- 1667
	if ox == 0 then -- 1668
		return room.depth == nil and room or __TS__ObjectAssign( -- 1669
			{}, -- 1669
			room, -- 1669
			{ -- 1669
				solids = placeSolids(room), -- 1669
				stairs = placeStairs(room) -- 1669
			} -- 1669
		) -- 1669
	end -- 1669
	local function shift(x) -- 1671
		return x + ox -- 1671
	end -- 1671
	local ____room_key_15 = room.key -- 1673
	local ____room_name_16 = room.name -- 1674
	local ____room_caption_17 = room.caption -- 1675
	local ____shift_result_18 = shift(room.minX) -- 1677
	local ____shift_result_19 = shift(room.maxX) -- 1678
	local ____room_height_20 = room.height -- 1679
	local ____room_depth_21 = room.depth -- 1680
	local ____TS__ArrayMap_result_22 = __TS__ArrayMap( -- 1681
		room.floors, -- 1681
		function(____, f) return { -- 1681
			y = f.y, -- 1681
			x0 = shift(f.x0), -- 1681
			x1 = shift(f.x1), -- 1681
			depth = f.depth -- 1681
		} end -- 1681
	) -- 1681
	local ____placeSolids_result_23 = placeSolids(room) -- 1682
	local ____TS__ArrayMap_result_24 = __TS__ArrayMap( -- 1683
		room.zones, -- 1683
		function(____, z) return { -- 1683
			x0 = shift(z.x0), -- 1683
			x1 = shift(z.x1), -- 1683
			y = z.y, -- 1683
			h = z.h, -- 1683
			tint = z.tint, -- 1683
			label = z.label -- 1683
		} end -- 1683
	) -- 1683
	local ____TS__ObjectAssign_result_25 = __TS__ObjectAssign( -- 1684
		{}, -- 1684
		room.arch, -- 1684
		{ -- 1684
			x0 = shift(room.arch.x0), -- 1684
			x1 = shift(room.arch.x1) -- 1684
		} -- 1684
	) -- 1684
	local ____placeStairs_result_26 = placeStairs(room) -- 1685
	local ____TS__ObjectAssign_result_27 = __TS__ObjectAssign( -- 1686
		{}, -- 1686
		room.cart, -- 1687
		{ -- 1686
			startX = shift(room.cart.startX), -- 1688
			endX = shift(room.cart.endX) -- 1689
		} -- 1689
	) -- 1689
	local ____TS__ArrayMap_result_28 = __TS__ArrayMap( -- 1691
		room.spawns, -- 1691
		function(____, s) return __TS__ObjectAssign( -- 1691
			{}, -- 1691
			s, -- 1691
			{x = shift(s.x)} -- 1691
		) end -- 1691
	) -- 1691
	local ____TS__ArrayMap_result_29 = __TS__ArrayMap( -- 1692
		room.marks, -- 1692
		function(____, m) return { -- 1692
			x = shift(m.x), -- 1692
			y = m.y, -- 1692
			kind = m.kind, -- 1692
			label = m.label -- 1692
		} end -- 1692
	) -- 1692
	local ____TS__ArrayMap_result_30 = __TS__ArrayMap( -- 1693
		room.dims, -- 1693
		function(____, d) return { -- 1693
			x0 = shift(d.x0), -- 1693
			x1 = shift(d.x1), -- 1693
			text = d.text -- 1693
		} end -- 1693
	) -- 1693
	local ____temp_2 -- 1694
	if room.scavenger == nil then -- 1694
		____temp_2 = nil -- 1694
	else -- 1694
		____temp_2 = { -- 1694
			x0 = shift(room.scavenger.x0), -- 1695
			x1 = shift(room.scavenger.x1), -- 1695
			y = room.scavenger.y, -- 1695
			h = room.scavenger.h, -- 1695
			patrolSpeed = room.scavenger.patrolSpeed, -- 1696
			approachSpeed = room.scavenger.approachSpeed, -- 1696
			hearTicks = room.scavenger.hearTicks, -- 1697
			stallTicks = room.scavenger.stallTicks, -- 1697
			range = room.scavenger.range -- 1697
		} -- 1697
	end -- 1697
	local ____temp_3 -- 1699
	if room.bottle == nil then -- 1699
		____temp_3 = nil -- 1699
	else -- 1699
		____temp_3 = { -- 1699
			x = shift(room.bottle.x), -- 1699
			y = room.bottle.y -- 1699
		} -- 1699
	end -- 1699
	local ____temp_4 -- 1700
	if room.brickX == nil then -- 1700
		____temp_4 = nil -- 1700
	else -- 1700
		____temp_4 = shift(room.brickX) -- 1700
	end -- 1700
	local ____temp_5 -- 1701
	if room.basinX == nil then -- 1701
		____temp_5 = nil -- 1701
	else -- 1701
		____temp_5 = shift(room.basinX) -- 1701
	end -- 1701
	local ____temp_6 -- 1702
	if room.softX == nil then -- 1702
		____temp_6 = nil -- 1702
	else -- 1702
		____temp_6 = shift(room.softX) -- 1702
	end -- 1702
	local ____temp_7 -- 1703
	if room.passLine == nil then -- 1703
		____temp_7 = nil -- 1703
	else -- 1703
		____temp_7 = shift(room.passLine) -- 1703
	end -- 1703
	local ____temp_8 -- 1704
	if room.campaign == nil then -- 1704
		____temp_8 = nil -- 1704
	else -- 1704
		____temp_8 = __TS__ObjectAssign( -- 1704
			{}, -- 1704
			room.campaign, -- 1704
			{exitX = shift(room.campaign.exitX)} -- 1704
		) -- 1704
	end -- 1704
	local ____temp_9 -- 1705
	if room.pickups == nil then -- 1705
		____temp_9 = nil -- 1705
	else -- 1705
		____temp_9 = __TS__ArrayMap( -- 1705
			room.pickups, -- 1705
			function(____, p) return __TS__ObjectAssign( -- 1705
				{}, -- 1705
				p, -- 1705
				{x = shift(p.x)} -- 1705
			) end -- 1705
		) -- 1705
	end -- 1705
	local ____temp_14 -- 1706
	if room.companion == nil then -- 1706
		____temp_14 = nil -- 1706
	else -- 1706
		local ____room_companion_13 = room.companion -- 1707
		local ____temp_10 -- 1708
		if room.companion.waitX == nil then -- 1708
			____temp_10 = nil -- 1708
		else -- 1708
			____temp_10 = shift(room.companion.waitX) -- 1708
		end -- 1708
		local ____temp_11 -- 1709
		if room.companion.joinX == nil then -- 1709
			____temp_11 = nil -- 1709
		else -- 1709
			____temp_11 = shift(room.companion.joinX) -- 1709
		end -- 1709
		local ____temp_12 -- 1710
		if room.companion.groundBypass == nil then -- 1710
			____temp_12 = nil -- 1710
		else -- 1710
			____temp_12 = { -- 1710
				x0 = shift(room.companion.groundBypass.x0), -- 1711
				x1 = shift(room.companion.groundBypass.x1) -- 1711
			} -- 1711
		end -- 1711
		____temp_14 = __TS__ObjectAssign({}, ____room_companion_13, {waitX = ____temp_10, joinX = ____temp_11, groundBypass = ____temp_12}) -- 1706
	end -- 1706
	return { -- 1672
		key = ____room_key_15, -- 1673
		name = ____room_name_16, -- 1674
		caption = ____room_caption_17, -- 1675
		originX = 0, -- 1676
		minX = ____shift_result_18, -- 1677
		maxX = ____shift_result_19, -- 1678
		height = ____room_height_20, -- 1679
		depth = ____room_depth_21, -- 1680
		floors = ____TS__ArrayMap_result_22, -- 1681
		solids = ____placeSolids_result_23, -- 1682
		zones = ____TS__ArrayMap_result_24, -- 1683
		arch = ____TS__ObjectAssign_result_25, -- 1684
		stairs = ____placeStairs_result_26, -- 1685
		cart = ____TS__ObjectAssign_result_27, -- 1686
		spawns = ____TS__ArrayMap_result_28, -- 1691
		marks = ____TS__ArrayMap_result_29, -- 1692
		dims = ____TS__ArrayMap_result_30, -- 1693
		scavenger = ____temp_2, -- 1694
		bottle = ____temp_3, -- 1699
		brickX = ____temp_4, -- 1700
		basinX = ____temp_5, -- 1701
		softX = ____temp_6, -- 1702
		passLine = ____temp_7, -- 1703
		campaign = ____temp_8, -- 1704
		pickups = ____temp_9, -- 1705
		companion = ____temp_14, -- 1706
		story = shiftStory(room.story, ox) -- 1714
	} -- 1714
end -- 1666
return ____exports -- 1666
