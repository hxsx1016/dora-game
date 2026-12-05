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
--- 北塔森林三处可蹲伏隐蔽的高草丛（单一真源：玩法判定、3D/2D 草丛集群渲染与追逐引导光环共用，全部落在干岸与岸畔）。
____exports.FOREST_BUSH_ZONES = {{x0 = 410, x1 = 500, depth = {min = -32, max = 68}, label = "林径草丛"}, {x0 = 805, x1 = 905, depth = {min = -32, max = 68}, label = "渠畔高草丛"}, {x0 = 1105, x1 = 1160, depth = {min = -32, max = 68}, label = "溪畔芦苇丛"}} -- 712
--- 北塔森林：小满独自走。草后可以等，狗听见脚步会转耳朵、赶来、停一会儿再回线。
-- 最后一段从林缘自己选时机走到灯下门廊。
____exports.FOREST_ROOM = { -- 722
	key = "forest", -- 723
	originX = 0, -- 724
	name = "北塔森林 · 草与狗", -- 725
	caption = "狗对动静比人快：草后等、Shift 慢走、蹲着过；林缘 1450 走到灯下门廊", -- 726
	minX = 0, -- 727
	maxX = 1600, -- 728
	height = 200, -- 729
	depth = ____exports.FOREST_DEPTH, -- 730
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 731
	solids = { -- 732
		____exports.FOREST_BURROW, -- 732
		{ -- 734
			x = 286, -- 734
			w = 32, -- 734
			h = 44, -- 734
			y = 0, -- 734
			depth = {min = 52, max = 84}, -- 734
			label = "树根窄洞左柱" -- 734
		}, -- 734
		{ -- 735
			x = 362, -- 735
			w = 32, -- 735
			h = 44, -- 735
			y = 0, -- 735
			depth = {min = 52, max = 84}, -- 735
			label = "树根窄洞右柱" -- 735
		}, -- 735
		{ -- 736
			x = 1215, -- 736
			w = 18, -- 736
			h = 48, -- 736
			y = 0, -- 736
			depth = {min = 58, max = 92}, -- 736
			label = "溪湾石灯座" -- 736
		}, -- 736
		{ -- 737
			x = 1560, -- 737
			w = 40, -- 737
			h = 160, -- 737
			y = 0, -- 737
			depth = ____exports.FOREST_DEPTH, -- 737
			label = "林缘 1560" -- 737
		} -- 737
	}, -- 737
	zones = {{ -- 739
		x0 = 300, -- 740
		x1 = 380, -- 740
		y = 0, -- 740
		h = 6, -- 740
		tint = 2, -- 740
		label = "树根窄洞 300–380 · 蹲行" -- 740
	}, { -- 741
		x0 = 700, -- 741
		x1 = 790, -- 741
		y = 0, -- 741
		h = 6, -- 741
		tint = 3, -- 741
		label = "旧渠 700–790 · 可跑" -- 741
	}, { -- 742
		x0 = 1180, -- 742
		x1 = 1260, -- 742
		y = 0, -- 742
		h = 6, -- 742
		tint = 1, -- 742
		label = "溪湾 1180–1260 · 水里灯" -- 742
	}, { -- 743
		x0 = 1400, -- 743
		x1 = 1470, -- 743
		y = 0, -- 743
		h = 6, -- 743
		tint = 4, -- 743
		label = "林边 1400–1470" -- 743
	}}, -- 743
	arch = { -- 745
		x0 = 0, -- 745
		x1 = 0, -- 745
		y = 0, -- 745
		h = 0, -- 745
		label = "" -- 745
	}, -- 745
	stairs = {{ -- 746
		x0 = 520, -- 747
		x1 = 640, -- 747
		y0 = 22, -- 747
		y1 = 22, -- 747
		steps = 1, -- 747
		crouchStep = true, -- 747
		depth = {min = -90, max = 90}, -- 747
		label = "矮台 520–640 · 高 22" -- 747
	}, { -- 748
		x0 = 980, -- 748
		x1 = 1100, -- 748
		y0 = 22, -- 748
		y1 = 22, -- 748
		steps = 1, -- 748
		crouchStep = true, -- 748
		depth = {min = -90, max = 90}, -- 748
		label = "矮台 980–1100 · 高 22" -- 748
	}}, -- 748
	cart = { -- 750
		startX = 0, -- 750
		endX = 0, -- 750
		baseY = 0, -- 750
		bodyW = 0, -- 750
		bodyH = 0, -- 750
		wheelR = 0, -- 750
		handleOffset = 0, -- 750
		clothSide = 1 -- 750
	}, -- 750
	spawns = {{x = 120, y = 0, h = 56, label = "小满 120"}}, -- 751
	marks = {{x = 1450, y = 0, kind = 0, label = "林边安全点 1450"}, {x = 620, y = 0, kind = 3, label = "矮台 620"}, {x = 1220, y = 0, kind = 6, label = "溪湾水里灯 1220"}}, -- 752
	dims = {{x0 = 300, x1 = 380, text = "窄洞 80 · 蹲"}, {x0 = 700, x1 = 790, text = "旧渠 90 · 跑"}, {x0 = 1180, x1 = 1260, text = "溪湾 80"}, {x0 = 1400, x1 = 1470, text = "林边 70"}}, -- 757
	story = {dog = {x0 = 620, x1 = 780, speed = 56, range = 300}} -- 763
} -- 763
____exports.TOWER_DESK = { -- 766
	x = 560, -- 766
	w = 90, -- 766
	h = 32, -- 766
	y = 0, -- 766
	depth = {min = -42, max = 42}, -- 766
	id = "tower_desk", -- 766
	art = "cover_wood", -- 766
	label = "值夜桌 560–650 · 长按 E 交物" -- 766
} -- 766
--- 塔门与尾声：小满走到门前，按一次 E 敲两下；守卫开门接过针套和纸条，
-- 在登记簿里给下一个人留出一行空白。片尾可以再玩。
____exports.TOWER_ROOM = { -- 772
	key = "tower", -- 773
	originX = 0, -- 774
	name = "北塔塔门与值夜室 · 尾声", -- 775
	caption = "门前点 E 叩两下；守卒回叩开门后跨过门槛，到桌前长按 E 交红布袋、铜腰牌与纸条", -- 776
	minX = 0, -- 777
	maxX = 720, -- 778
	height = 220, -- 779
	depth = ____exports.TOWER_DEPTH, -- 780
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 781
	solids = { -- 782
		{ -- 783
			x = 180, -- 783
			w = 210, -- 783
			h = 200, -- 783
			y = 0, -- 783
			depth = ____exports.TOWER_DEPTH, -- 783
			label = "塔身左 180–390" -- 783
		}, -- 783
		{ -- 784
			x = 440, -- 784
			w = 30, -- 784
			h = 120, -- 784
			y = 0, -- 784
			depth = ____exports.TOWER_DEPTH, -- 784
			id = "tower_door", -- 784
			label = "塔门 440–470 · E 叩两下" -- 784
		}, -- 784
		{ -- 785
			x = 440, -- 785
			w = 6, -- 785
			h = 120, -- 785
			y = 0, -- 785
			depth = {min = 55, max = 95}, -- 785
			label = "门框左柱" -- 785
		}, -- 785
		{ -- 786
			x = 464, -- 786
			w = 6, -- 786
			h = 120, -- 786
			y = 0, -- 786
			depth = {min = 55, max = 95}, -- 786
			label = "门框右柱" -- 786
		}, -- 786
		{ -- 787
			x = 700, -- 787
			w = 20, -- 787
			h = 220, -- 787
			y = 0, -- 787
			depth = ____exports.TOWER_DEPTH, -- 787
			label = "塔身右墙 700–720" -- 787
		}, -- 787
		{ -- 788
			x = 400, -- 788
			w = 90, -- 788
			h = 30, -- 788
			y = 110, -- 788
			depth = ____exports.TOWER_DEPTH, -- 788
			label = "门楣 400–490" -- 788
		}, -- 788
		____exports.TOWER_DESK, -- 788
		{ -- 790
			x = 660, -- 790
			w = 40, -- 790
			h = 8, -- 790
			y = 120, -- 790
			decorative = true, -- 790
			label = "西窗 660–700" -- 790
		} -- 790
	}, -- 790
	zones = {{ -- 792
		x0 = 400, -- 793
		x1 = 490, -- 793
		y = 0, -- 793
		h = 8, -- 793
		tint = 4, -- 793
		label = "门廊 400–490" -- 793
	}, { -- 794
		x0 = 490, -- 794
		x1 = 700, -- 794
		y = 0, -- 794
		h = 8, -- 794
		tint = 3, -- 794
		label = "值夜室 490–700" -- 794
	}}, -- 794
	arch = { -- 796
		x0 = 0, -- 796
		x1 = 0, -- 796
		y = 0, -- 796
		h = 0, -- 796
		label = "" -- 796
	}, -- 796
	stairs = {}, -- 797
	cart = { -- 798
		startX = 0, -- 798
		endX = 0, -- 798
		baseY = 0, -- 798
		bodyW = 0, -- 798
		bodyH = 0, -- 798
		wheelR = 0, -- 798
		handleOffset = 0, -- 798
		clothSide = 1 -- 798
	}, -- 798
	spawns = {{x = 408, y = 0, h = 56, label = "小满 408 · 门廊里"}}, -- 799
	marks = {{x = 445, y = 0, kind = 1, label = "门前 445"}, {x = 520, y = 0, kind = 3, label = "门槛 520"}, {x = 605, y = 0, kind = 3, label = "值夜桌 605"}, {x = 680, y = 0, kind = 6, label = "西窗 680"}}, -- 800
	dims = {{x0 = 400, x1 = 490, text = "门 90"}, {x0 = 560, x1 = 650, text = "桌 90"}}, -- 806
	story = {tower = {doorX = 445, knockTicks = 90}} -- 810
} -- 810
local NO_CART = { -- 813
	startX = 0, -- 814
	endX = 0, -- 814
	baseY = 0, -- 814
	bodyW = 0, -- 814
	bodyH = 0, -- 814
	wheelR = 0, -- 814
	handleOffset = 0, -- 814
	clothSide = -1 -- 814
} -- 814
--- C2 博物馆返场：一次「时间穿梭器」的虚构现代纪念厅。
-- 玩家单人（周戍）走完柜前、走廊、末厅、回柜边四步，每步一个输入边沿。
____exports.MUSEUM_ROOM = { -- 822
	key = "museum", -- 823
	name = "博物馆 · 西厅", -- 824
	caption = "虚构 · 现代纪念厅", -- 825
	originX = 0, -- 826
	minX = 0, -- 826
	maxX = 1400, -- 826
	height = 240, -- 826
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 827
	solids = { -- 828
		{ -- 829
			x = 180, -- 829
			w = 80, -- 829
			h = 64, -- 829
			y = 0, -- 829
			label = "玻璃柜 180–260 · 高 64", -- 829
			decorative = true, -- 829
			id = "museum_case" -- 829
		}, -- 829
		{ -- 830
			x = 540, -- 830
			w = 60, -- 830
			h = 140, -- 830
			y = 0, -- 830
			label = "展墙 540–600 · 高 140", -- 830
			decorative = true -- 830
		}, -- 830
		{ -- 831
			x = 1180, -- 831
			w = 40, -- 831
			h = 160, -- 831
			y = 0, -- 831
			label = "末厅门柱 1180–1220 · 高 160", -- 831
			decorative = true -- 831
		}, -- 831
		{ -- 832
			x = 1300, -- 832
			w = 60, -- 832
			h = 8, -- 832
			y = 120, -- 832
			label = "西窗 1300–1360 · 高 8", -- 832
			decorative = true -- 832
		}, -- 832
		{ -- 833
			x = 1360, -- 833
			w = 40, -- 833
			h = 200, -- 833
			y = 0, -- 833
			label = "馆尾 1360–1400 · 高 200" -- 833
		} -- 833
	}, -- 833
	zones = {{ -- 835
		x0 = 160, -- 836
		x1 = 300, -- 836
		y = 0, -- 836
		h = 16, -- 836
		tint = 1, -- 836
		label = "玻璃柜前" -- 836
	}, { -- 837
		x0 = 860, -- 837
		x1 = 980, -- 837
		y = 0, -- 837
		h = 16, -- 837
		tint = 2, -- 837
		label = "走廊 · 孩子脚步" -- 837
	}, { -- 838
		x0 = 1210, -- 838
		x1 = 1320, -- 838
		y = 0, -- 838
		h = 16, -- 838
		tint = 3, -- 838
		label = "末厅 · 西窗" -- 838
	}}, -- 838
	arch = { -- 840
		x0 = 0, -- 840
		x1 = 0, -- 840
		y = 0, -- 840
		h = 0, -- 840
		label = "" -- 840
	}, -- 840
	stairs = {}, -- 841
	cart = NO_CART, -- 842
	spawns = {{x = 80, y = 0, h = 88, label = "周戍 80 · 展厅入口"}}, -- 843
	marks = {{x = 200, y = 0, kind = 4, label = "玻璃柜 200"}, {x = 900, y = 0, kind = 4, label = "走廊 900"}, {x = 1250, y = 0, kind = 6, label = "末厅 1250"}, {x = 1360, y = 0, kind = 0, label = "出口 1360"}}, -- 844
	dims = {{x0 = 160, x1 = 300, text = "柜 80"}, {x0 = 1180, x1 = 1220, text = "门 40"}}, -- 850
	story = {museum = {cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}} -- 854
} -- 854
--- 男主首场护送战：背着受伤的小满穿过城外巷路。
-- 巷底两名火器手与一名破障手压过来，玩家边观察边完成一次慢时连线换弹，走到巷尾脱身。
____exports.ESCORT1_ROOM = { -- 861
	key = "escort1", -- 862
	originX = 0, -- 863
	name = "城外巷路 · 第一段护送", -- 864
	caption = "背上的小满贴着肩；巷底两名火器手与一名破障手压过来，走到巷尾就算脱身", -- 865
	minX = 0, -- 866
	maxX = 1600, -- 867
	height = 220, -- 868
	depth = LANE_ROAD, -- 869
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 870
	solids = { -- 871
		{ -- 872
			x = 0, -- 872
			w = 50, -- 872
			h = 150, -- 872
			y = 0, -- 872
			label = "巷口背影 0–50", -- 872
			depth = LANE_ROAD, -- 872
			art = "wall" -- 872
		}, -- 872
		{ -- 873
			x = 380, -- 873
			w = 96, -- 873
			h = 44, -- 873
			y = 0, -- 873
			label = "塌墙 380–476 · 高 44", -- 873
			lanes = {"lower", "middle"}, -- 873
			art = "cover_stone", -- 873
			id = "e1_wall" -- 873
		}, -- 873
		{ -- 874
			x = 620, -- 874
			w = 24, -- 874
			h = 50, -- 874
			y = 0, -- 874
			label = "薄木护板 620 · 高 50", -- 874
			lanes = {"upper"}, -- 874
			art = "cover_wood", -- 874
			id = "e1_wood", -- 874
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 874
		}, -- 874
		{ -- 875
			x = 700, -- 875
			w = 40, -- 875
			h = 28, -- 875
			y = 0, -- 875
			label = "倒石 700 · 高 28", -- 875
			lanes = {"lower"}, -- 875
			art = "cover_stone" -- 875
		}, -- 875
		{ -- 876
			x = 980, -- 876
			w = 160, -- 876
			h = 36, -- 876
			y = 0, -- 876
			label = "石台 980–1140 · 高 36（可跳）", -- 876
			lanes = {"lower"}, -- 876
			art = "cover_wood" -- 876
		}, -- 876
		{ -- 877
			x = 1300, -- 877
			w = 40, -- 877
			h = 140, -- 877
			y = 0, -- 877
			label = "巷尾门柱 1300", -- 877
			lanes = {"lower", "upper"}, -- 877
			art = "gate_post" -- 877
		}, -- 877
		{ -- 878
			x = 1560, -- 878
			w = 40, -- 878
			h = 180, -- 878
			y = 0, -- 878
			label = "巷尾断墙 1560–1600 · 高 180", -- 878
			depth = LANE_ROAD, -- 878
			art = "wall" -- 878
		} -- 878
	}, -- 878
	zones = {{ -- 880
		x0 = 560, -- 880
		x1 = 900, -- 880
		y = 0, -- 880
		h = 150, -- 880
		tint = 1, -- 880
		label = "交火 560–900" -- 880
	}}, -- 880
	arch = { -- 881
		x0 = 0, -- 881
		x1 = 0, -- 881
		y = 0, -- 881
		h = 0, -- 881
		label = "" -- 881
	}, -- 881
	stairs = {{ -- 882
		x0 = 1140, -- 882
		x1 = 1300, -- 882
		y0 = 0, -- 882
		y1 = 40, -- 882
		steps = 3, -- 882
		label = "石台斜走 1140–1300", -- 882
		lanes = {"lower", "middle"} -- 882
	}}, -- 882
	cart = NO_CART, -- 883
	spawns = {{ -- 884
		x = 820, -- 885
		y = 0, -- 885
		h = 84, -- 885
		depth = 32, -- 885
		label = "火器手 820 · 中档", -- 885
		kind = "gunner", -- 885
		drop = "ammo" -- 885
	}, { -- 886
		x = 1020, -- 886
		y = 0, -- 886
		h = 84, -- 886
		depth = -28, -- 886
		label = "火器手 1020 · 浅档", -- 886
		kind = "gunner", -- 886
		drop = "ammo" -- 886
	}, { -- 887
		x = 1120, -- 887
		y = 0, -- 887
		h = 84, -- 887
		depth = -28, -- 887
		label = "破障手 1120", -- 887
		kind = "breaker", -- 887
		drop = "wedge" -- 887
	}}, -- 887
	marks = {{x = 200, y = 0, kind = 3, label = "背负起点 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 900, y = 0, kind = 0, label = "交火尽头 900"}, {x = 1500, y = 0, kind = 0, label = "安全出口 1500"}}, -- 889
	dims = {{x0 = 380, x1 = 476, text = "塌墙 96"}, {x0 = 980, x1 = 1140, text = "石台 160"}, {x0 = 1300, x1 = 1600, text = "巷尾 300"}}, -- 895
	campaign = { -- 900
		chapter = "O", -- 900
		act = 1, -- 900
		budget = 240, -- 900
		goal = "reach_exit", -- 900
		exitX = 1500, -- 900
		next = "escort2", -- 900
		checkpoint = 1, -- 900
		reloadPuzzle = true -- 900
	} -- 900
} -- 900
--- 第二段粮棚：从第一段巷尾转进粮棚，高低两条通路各放材料。
-- 上层棚架两枚木纹筹，地面一枚木纹筹与一枚铃纹筹——走齐两条通路才能凑够两种配方。
____exports.ESCORT2_ROOM = { -- 908
	key = "escort2", -- 909
	originX = 0, -- 910
	name = "粮棚 · 第二段取材", -- 911
	caption = "棚架与地面沿途收集：木纹筹两枚、铃纹筹一枚，够在工台二选一", -- 912
	minX = 0, -- 913
	maxX = 1500, -- 914
	height = 220, -- 915
	depth = LANE_ROAD, -- 916
	floors = {{y = 0, x0 = 0, x1 = 1500}}, -- 917
	solids = { -- 918
		{ -- 919
			x = 0, -- 919
			w = 50, -- 919
			h = 160, -- 919
			y = 0, -- 919
			label = "棚口背影 0–50", -- 919
			depth = LANE_ROAD, -- 919
			art = "wall" -- 919
		}, -- 919
		{ -- 920
			x = 300, -- 920
			w = 24, -- 920
			h = 64, -- 920
			y = 0, -- 920
			label = "棚架柱 300", -- 920
			lanes = {"lower"}, -- 920
			art = "cover_wood" -- 920
		}, -- 920
		{ -- 921
			x = 300, -- 921
			w = 600, -- 921
			h = 8, -- 921
			y = 64, -- 921
			label = "棚架梁 300–900 · 高 64", -- 921
			depth = {min = -44, max = -20}, -- 921
			passable = true, -- 921
			art = "cover_wood" -- 921
		}, -- 921
		{ -- 922
			x = 640, -- 922
			w = 60, -- 922
			h = 32, -- 922
			y = 0, -- 922
			label = "倒粮袋 640 · 高 32", -- 922
			lanes = {"lower"}, -- 922
			art = "grain_sack", -- 922
			id = "e2_grain_sacks" -- 922
		}, -- 922
		{ -- 923
			x = 980, -- 923
			w = 140, -- 923
			h = 48, -- 923
			y = 0, -- 923
			label = "粮台 980–1120 · 高 48", -- 923
			lanes = {"lower", "middle"}, -- 923
			art = "cover_wood" -- 923
		}, -- 923
		{ -- 924
			x = 1460, -- 924
			w = 40, -- 924
			h = 180, -- 924
			y = 0, -- 924
			label = "棚尾断墙 1460–1500 · 高 180", -- 924
			depth = LANE_ROAD, -- 924
			art = "wall" -- 924
		} -- 924
	}, -- 924
	zones = {{ -- 926
		x0 = 520, -- 926
		x1 = 900, -- 926
		y = 0, -- 926
		h = 150, -- 926
		tint = 1, -- 926
		label = "取材 520–900" -- 926
	}}, -- 926
	arch = { -- 927
		x0 = 0, -- 927
		x1 = 0, -- 927
		y = 0, -- 927
		h = 0, -- 927
		label = "" -- 927
	}, -- 927
	stairs = {{ -- 928
		x0 = 780, -- 928
		x1 = 900, -- 928
		y0 = 0, -- 928
		y1 = 64, -- 928
		steps = 3, -- 928
		label = "棚架斜梯 780–900", -- 928
		lanes = {"lower", "middle"} -- 928
	}}, -- 928
	cart = NO_CART, -- 929
	spawns = {{ -- 930
		x = 700, -- 931
		y = 0, -- 931
		h = 84, -- 931
		depth = 32, -- 931
		label = "火器手 700 · 中档", -- 931
		kind = "gunner", -- 931
		drop = "ammo" -- 931
	}, { -- 932
		x = 1080, -- 932
		y = 0, -- 932
		h = 84, -- 932
		depth = -28, -- 932
		label = "火器手 1080 · 浅档", -- 932
		kind = "gunner", -- 932
		drop = "ammo" -- 932
	}, { -- 933
		x = 1200, -- 933
		y = 0, -- 933
		h = 84, -- 933
		depth = 24, -- 933
		label = "破障手 1200", -- 933
		kind = "breaker", -- 933
		drop = "wedge" -- 933
	}}, -- 933
	marks = {{x = 200, y = 0, kind = 3, label = "进棚 200"}, {x = 476, y = 0, kind = 3, label = "棚架下 476"}, {x = 900, y = 0, kind = 0, label = "棚架尽头 900"}, {x = 1400, y = 0, kind = 0, label = "粮棚出口 1400"}}, -- 935
	dims = {{x0 = 300, x1 = 900, text = "棚架 600"}, {x0 = 980, x1 = 1120, text = "粮台 140"}}, -- 941
	pickups = {{ -- 945
		id = "e2_wood_a", -- 946
		kind = "wood", -- 946
		x = 380, -- 946
		y = 0, -- 946
		label = "木纹筹 · 棚下" -- 946
	}, { -- 947
		id = "e2_bell", -- 947
		kind = "bell", -- 947
		x = 560, -- 947
		y = 0, -- 947
		label = "铃纹筹 · 粮袋后" -- 947
	}, { -- 948
		id = "e2_wood_b", -- 948
		kind = "wood", -- 948
		x = 820, -- 948
		y = 0, -- 948
		label = "木纹筹 · 棚架后" -- 948
	}}, -- 948
	campaign = { -- 950
		chapter = "O", -- 950
		act = 2, -- 950
		budget = 240, -- 950
		goal = "reach_exit", -- 950
		exitX = 1400, -- 950
		next = "escort3", -- 950
		checkpoint = 1, -- 950
		reloadPuzzle = true -- 950
	} -- 950
} -- 950
--- 第三段安全工台：放下小满，看材料与两张配方，改制、装备、离站再背起。
-- 工台前的薄掩体与两个靶位用于当场试射：灯纹穿掩体、铃纹同时惊起两个声源。
____exports.ESCORT3_ROOM = { -- 957
	key = "escort3", -- 958
	originX = 0, -- 959
	name = "山腰工台 · 第三段改制", -- 960
	caption = "放下小满 → 工台按 E 看配方 → 选一件改制装备 → 试射一枪 → 离站重新背起", -- 961
	minX = 0, -- 962
	maxX = 1200, -- 963
	height = 220, -- 964
	depth = LANE_ROAD, -- 965
	floors = {{y = 0, x0 = 0, x1 = 1200}}, -- 966
	solids = { -- 967
		{ -- 968
			x = 0, -- 968
			w = 50, -- 968
			h = 160, -- 968
			y = 0, -- 968
			label = "工台口背影 0–50", -- 968
			depth = LANE_ROAD, -- 968
			art = "wall" -- 968
		}, -- 968
		{ -- 969
			x = 560, -- 969
			w = 120, -- 969
			h = 44, -- 969
			y = 0, -- 969
			label = "工台 560–680 · 高 44", -- 969
			lanes = {"middle", "upper"}, -- 969
			art = "cover_wood", -- 969
			id = "e3_bench" -- 969
		}, -- 969
		{ -- 970
			x = 720, -- 970
			w = 48, -- 970
			h = 52, -- 970
			y = 0, -- 970
			label = "试射薄掩体 720–768 · 高 52", -- 970
			lanes = {"lower", "middle"}, -- 970
			art = "cover_stone", -- 970
			id = "e3_cover" -- 970
		}, -- 970
		{ -- 971
			x = 1050, -- 971
			w = 40, -- 971
			h = 140, -- 971
			y = 0, -- 971
			label = "出站门柱 1050", -- 971
			lanes = {"lower", "upper"}, -- 971
			art = "gate_post" -- 971
		}, -- 971
		{ -- 972
			x = 1170, -- 972
			w = 30, -- 972
			h = 180, -- 972
			y = 0, -- 972
			label = "出站断墙 1170–1200 · 高 180", -- 972
			depth = LANE_ROAD, -- 972
			art = "wall" -- 972
		} -- 972
	}, -- 972
	zones = {{ -- 974
		x0 = 560, -- 974
		x1 = 960, -- 974
		y = 0, -- 974
		h = 120, -- 974
		tint = 3, -- 974
		label = "工台安全区 560–960" -- 974
	}}, -- 974
	arch = { -- 975
		x0 = 0, -- 975
		x1 = 0, -- 975
		y = 0, -- 975
		h = 0, -- 975
		label = "" -- 975
	}, -- 975
	stairs = {}, -- 976
	cart = NO_CART, -- 977
	spawns = {{ -- 978
		x = 820, -- 979
		y = 0, -- 979
		h = 84, -- 979
		depth = 16, -- 979
		label = "试射靶一 820", -- 979
		kind = "target" -- 979
	}, { -- 980
		x = 940, -- 980
		y = 0, -- 980
		h = 84, -- 980
		depth = -16, -- 980
		label = "试射靶二 940", -- 980
		kind = "target" -- 980
	}}, -- 980
	marks = {{x = 300, y = 0, kind = 0, label = "制前检查点 300"}, {x = 640, y = 0, kind = 3, label = "工台 640"}, {x = 960, y = 0, kind = 0, label = "制后检查点 960"}, {x = 1150, y = 0, kind = 0, label = "出站 1150"}}, -- 982
	dims = {{x0 = 560, x1 = 680, text = "工台 120"}, {x0 = 720, x1 = 768, text = "掩体 48"}}, -- 988
	campaign = { -- 992
		chapter = "O", -- 992
		act = 3, -- 992
		budget = 240, -- 992
		goal = "reach_exit", -- 992
		exitX = 1125, -- 992
		next = "escort4", -- 992
		checkpoint = 1, -- 992
		reloadPuzzle = true -- 992
	} -- 992
} -- 992
--- 第四段山道：边走边换弹的窄道，塌方与追兵逼玩家在换弹与脱身之间选。
____exports.ESCORT4_ROOM = { -- 998
	key = "escort4", -- 999
	originX = 0, -- 1000
	name = "山道 · 第四段脱身", -- 1001
	caption = "窄道上两个火器手与一个破障手；换弹时世界会慢下来，也可以滚身脱出", -- 1002
	minX = 0, -- 1003
	maxX = 1400, -- 1004
	height = 240, -- 1005
	depth = LANE_ROAD, -- 1006
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1007
	solids = { -- 1008
		{ -- 1009
			x = 0, -- 1009
			w = 50, -- 1009
			h = 170, -- 1009
			y = 0, -- 1009
			label = "山道口 0–50", -- 1009
			depth = LANE_ROAD, -- 1009
			art = "wall" -- 1009
		}, -- 1009
		{ -- 1010
			x = 380, -- 1010
			w = 80, -- 1010
			h = 40, -- 1010
			y = 0, -- 1010
			label = "塌方 380–460 · 高 40", -- 1010
			lanes = {"lower", "middle"}, -- 1010
			art = "cover_stone", -- 1010
			id = "e4_fall" -- 1010
		}, -- 1010
		{ -- 1011
			x = 680, -- 1011
			w = 24, -- 1011
			h = 50, -- 1011
			y = 0, -- 1011
			label = "薄木护板 680 · 高 50", -- 1011
			lanes = {"upper"}, -- 1011
			art = "cover_wood", -- 1011
			id = "e4_wood", -- 1011
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 1011
		}, -- 1011
		{ -- 1012
			x = 900, -- 1012
			w = 60, -- 1012
			h = 36, -- 1012
			y = 0, -- 1012
			label = "断口 900–960 · 高 36（可跳）", -- 1012
			lanes = {"lower", "middle"}, -- 1012
			art = "cover_stone" -- 1012
		}, -- 1012
		{ -- 1013
			x = 1120, -- 1013
			w = 40, -- 1013
			h = 32, -- 1013
			y = 0, -- 1013
			label = "倒石 1120 · 高 32", -- 1013
			lanes = {"lower"}, -- 1013
			art = "cover_stone" -- 1013
		}, -- 1013
		{ -- 1014
			x = 1350, -- 1014
			w = 50, -- 1014
			h = 200, -- 1014
			y = 0, -- 1014
			label = "山道尾壁 1350–1400 · 高 200", -- 1014
			depth = LANE_ROAD, -- 1014
			art = "wall" -- 1014
		} -- 1014
	}, -- 1014
	zones = {{ -- 1016
		x0 = 500, -- 1016
		x1 = 900, -- 1016
		y = 0, -- 1016
		h = 160, -- 1016
		tint = 2, -- 1016
		label = "窄道 500–900" -- 1016
	}}, -- 1016
	arch = { -- 1017
		x0 = 0, -- 1017
		x1 = 0, -- 1017
		y = 0, -- 1017
		h = 0, -- 1017
		label = "" -- 1017
	}, -- 1017
	stairs = {}, -- 1018
	cart = NO_CART, -- 1019
	spawns = {{ -- 1020
		x = 620, -- 1021
		y = 0, -- 1021
		h = 84, -- 1021
		depth = 32, -- 1021
		label = "火器手 620 · 中档", -- 1021
		kind = "gunner", -- 1021
		drop = "ammo" -- 1021
	}, { -- 1022
		x = 840, -- 1022
		y = 0, -- 1022
		h = 84, -- 1022
		depth = -28, -- 1022
		label = "火器手 840 · 浅档", -- 1022
		kind = "gunner", -- 1022
		drop = "ammo" -- 1022
	}, { -- 1023
		x = 1060, -- 1023
		y = 0, -- 1023
		h = 84, -- 1023
		depth = 24, -- 1023
		label = "破障手 1060", -- 1023
		kind = "breaker", -- 1023
		drop = "wedge" -- 1023
	}}, -- 1023
	marks = {{x = 200, y = 0, kind = 3, label = "进山道 200"}, {x = 476, y = 0, kind = 3, label = "塌方后 476"}, {x = 960, y = 0, kind = 0, label = "断口 960"}, {x = 1300, y = 0, kind = 0, label = "山道出口 1300"}}, -- 1025
	dims = {{x0 = 380, x1 = 460, text = "塌方 80"}, {x0 = 900, x1 = 960, text = "断口 60"}}, -- 1031
	campaign = { -- 1035
		chapter = "O", -- 1035
		act = 4, -- 1035
		budget = 240, -- 1035
		goal = "reach_exit", -- 1035
		exitX = 1300, -- 1035
		next = "escort5", -- 1035
		checkpoint = 1, -- 1035
		reloadPuzzle = true -- 1035
	} -- 1035
} -- 1035
--- 第五段山道：带着自己改制的武器走到塔门；出口直接接北塔。
____exports.ESCORT5_ROOM = { -- 1041
	key = "escort5", -- 1042
	originX = 0, -- 1043
	name = "塔前山道 · 第五段", -- 1044
	caption = "最后一段：带自己的武器走到塔门，走到 1320 就进北塔", -- 1045
	minX = 0, -- 1046
	maxX = 1400, -- 1047
	height = 240, -- 1048
	depth = LANE_ROAD, -- 1049
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1050
	solids = { -- 1051
		{ -- 1052
			x = 0, -- 1052
			w = 50, -- 1052
			h = 170, -- 1052
			y = 0, -- 1052
			label = "山道口 0–50", -- 1052
			depth = LANE_ROAD, -- 1052
			art = "wall" -- 1052
		}, -- 1052
		{ -- 1053
			x = 320, -- 1053
			w = 96, -- 1053
			h = 44, -- 1053
			y = 0, -- 1053
			label = "石阶塌墙 320–416 · 高 44", -- 1053
			lanes = {"lower", "middle"}, -- 1053
			art = "cover_stone", -- 1053
			id = "e5_wall" -- 1053
		}, -- 1053
		{ -- 1054
			x = 700, -- 1054
			w = 160, -- 1054
			h = 36, -- 1054
			y = 0, -- 1054
			label = "石台 700–860 · 高 36（可跳）", -- 1054
			lanes = {"lower"}, -- 1054
			art = "cover_wood" -- 1054
		}, -- 1054
		{ -- 1055
			x = 1050, -- 1055
			w = 40, -- 1055
			h = 140, -- 1055
			y = 0, -- 1055
			label = "塔前门柱 1050", -- 1055
			lanes = {"lower", "upper"}, -- 1055
			art = "gate_post" -- 1055
		}, -- 1055
		{ -- 1056
			x = 1370, -- 1056
			w = 30, -- 1056
			h = 200, -- 1056
			y = 0, -- 1056
			label = "塔前壁 1370–1400 · 高 200", -- 1056
			depth = LANE_ROAD, -- 1056
			art = "wall" -- 1056
		} -- 1056
	}, -- 1056
	zones = {{ -- 1058
		x0 = 600, -- 1058
		x1 = 960, -- 1058
		y = 0, -- 1058
		h = 160, -- 1058
		tint = 4, -- 1058
		label = "塔前 600–960" -- 1058
	}}, -- 1058
	arch = { -- 1059
		x0 = 0, -- 1059
		x1 = 0, -- 1059
		y = 0, -- 1059
		h = 0, -- 1059
		label = "" -- 1059
	}, -- 1059
	stairs = {{ -- 1060
		x0 = 860, -- 1060
		x1 = 980, -- 1060
		y0 = 0, -- 1060
		y1 = 40, -- 1060
		steps = 3, -- 1060
		label = "石台斜走 860–980", -- 1060
		lanes = {"lower", "middle"} -- 1060
	}}, -- 1060
	cart = NO_CART, -- 1061
	spawns = {{ -- 1062
		x = 560, -- 1063
		y = 0, -- 1063
		h = 84, -- 1063
		depth = 32, -- 1063
		label = "火器手 560 · 中档", -- 1063
		kind = "gunner", -- 1063
		drop = "ammo" -- 1063
	}, { -- 1064
		x = 780, -- 1064
		y = 0, -- 1064
		h = 84, -- 1064
		depth = -28, -- 1064
		label = "火器手 780 · 浅档", -- 1064
		kind = "gunner", -- 1064
		drop = "ammo" -- 1064
	}, { -- 1065
		x = 980, -- 1065
		y = 0, -- 1065
		h = 84, -- 1065
		depth = 24, -- 1065
		label = "持盾手 980", -- 1065
		kind = "shield", -- 1065
		drop = "shield" -- 1065
	}}, -- 1065
	marks = {{x = 200, y = 0, kind = 3, label = "进塔前 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 960, y = 0, kind = 0, label = "塔前 960"}, {x = 1320, y = 0, kind = 0, label = "塔门 1320"}}, -- 1067
	dims = {{x0 = 320, x1 = 416, text = "塌墙 96"}, {x0 = 700, x1 = 860, text = "石台 160"}}, -- 1073
	campaign = { -- 1077
		chapter = "O", -- 1077
		act = 5, -- 1077
		budget = 240, -- 1077
		goal = "reach_exit", -- 1077
		exitX = 1320, -- 1077
		next = "tower", -- 1077
		checkpoint = 1, -- 1077
		reloadPuzzle = true -- 1077
	} -- 1077
} -- 1077
--- 男主线五段护送（escort1 / escort2 / escort4 / escort5）的种子驱动遭遇变体池：
-- - 变体 0 与房间默认 spawns 完全一致（兼容基准回放与调试夹具）；
-- - 变体 1 / 变体 2 在正式与章节男主线按 (seed, attempt, roomKey) 确定性切换敌兵编组与掉落，
--   让每轮护送与倒地重开具备真正的局内战术变化。
____exports.ESCORT_VARIANTS = {escort1 = {____exports.ESCORT1_ROOM.spawns, {{ -- 1086
	x = 760, -- 1090
	y = 0, -- 1090
	h = 84, -- 1090
	depth = 28, -- 1090
	label = "火器手 760 · 上档", -- 1090
	kind = "gunner", -- 1090
	drop = "ammo" -- 1090
}, { -- 1091
	x = 940, -- 1091
	y = 0, -- 1091
	h = 84, -- 1091
	depth = 0, -- 1091
	label = "破障手 940 · 中档", -- 1091
	kind = "breaker", -- 1091
	drop = "wedge" -- 1091
}, { -- 1092
	x = 1140, -- 1092
	y = 0, -- 1092
	h = 84, -- 1092
	depth = -24, -- 1092
	label = "火器手 1140 · 浅档", -- 1092
	kind = "gunner", -- 1092
	drop = "ammo" -- 1092
}, { -- 1093
	x = 1260, -- 1093
	y = 0, -- 1093
	h = 84, -- 1093
	depth = 24, -- 1093
	label = "破障手 1260 · 上档", -- 1093
	kind = "breaker", -- 1093
	drop = "wedge" -- 1093
}}, {{ -- 1095
	x = 800, -- 1096
	y = 0, -- 1096
	h = 84, -- 1096
	depth = 0, -- 1096
	label = "持盾手 800 · 中档", -- 1096
	kind = "shield", -- 1096
	drop = "shield" -- 1096
}, { -- 1097
	x = 1020, -- 1097
	y = 0, -- 1097
	h = 84, -- 1097
	depth = 32, -- 1097
	label = "火器手 1020 · 上档", -- 1097
	kind = "gunner", -- 1097
	drop = "ammo" -- 1097
}, { -- 1098
	x = 1180, -- 1098
	y = 0, -- 1098
	h = 84, -- 1098
	depth = -28, -- 1098
	label = "火器手 1180 · 浅档", -- 1098
	kind = "gunner", -- 1098
	drop = "ammo" -- 1098
}}}, escort2 = {____exports.ESCORT2_ROOM.spawns, {{ -- 1101
	x = 680, -- 1104
	y = 0, -- 1104
	h = 84, -- 1104
	depth = -24, -- 1104
	label = "破障手 680 · 浅档", -- 1104
	kind = "breaker", -- 1104
	drop = "wedge" -- 1104
}, { -- 1105
	x = 920, -- 1105
	y = 0, -- 1105
	h = 84, -- 1105
	depth = 32, -- 1105
	label = "火器手 920 · 上档", -- 1105
	kind = "gunner", -- 1105
	drop = "ammo" -- 1105
}, { -- 1106
	x = 1140, -- 1106
	y = 0, -- 1106
	h = 84, -- 1106
	depth = 20, -- 1106
	label = "破障手 1140 · 上档", -- 1106
	kind = "breaker", -- 1106
	drop = "wedge" -- 1106
}, { -- 1107
	x = 1260, -- 1107
	y = 0, -- 1107
	h = 84, -- 1107
	depth = -20, -- 1107
	label = "火器手 1260 · 浅档", -- 1107
	kind = "gunner", -- 1107
	drop = "ammo" -- 1107
}}, {{ -- 1109
	x = 640, -- 1110
	y = 0, -- 1110
	h = 84, -- 1110
	depth = 32, -- 1110
	label = "火器手 640 · 上档", -- 1110
	kind = "gunner", -- 1110
	drop = "ammo" -- 1110
}, { -- 1111
	x = 880, -- 1111
	y = 0, -- 1111
	h = 84, -- 1111
	depth = 0, -- 1111
	label = "持盾手 880 · 中档", -- 1111
	kind = "shield", -- 1111
	drop = "shield" -- 1111
}, { -- 1112
	x = 1140, -- 1112
	y = 0, -- 1112
	h = 84, -- 1112
	depth = -28, -- 1112
	label = "火器手 1140 · 浅档", -- 1112
	kind = "gunner", -- 1112
	drop = "ammo" -- 1112
}}}, escort4 = {____exports.ESCORT4_ROOM.spawns, {{ -- 1115
	x = 580, -- 1118
	y = 0, -- 1118
	h = 84, -- 1118
	depth = -24, -- 1118
	label = "火器手 580 · 浅档", -- 1118
	kind = "gunner", -- 1118
	drop = "ammo" -- 1118
}, { -- 1119
	x = 780, -- 1119
	y = 0, -- 1119
	h = 84, -- 1119
	depth = 16, -- 1119
	label = "破障手 780 · 中档", -- 1119
	kind = "breaker", -- 1119
	drop = "wedge" -- 1119
}, { -- 1120
	x = 980, -- 1120
	y = 0, -- 1120
	h = 84, -- 1120
	depth = -16, -- 1120
	label = "持盾手 980 · 浅档", -- 1120
	kind = "shield", -- 1120
	drop = "shield" -- 1120
}, { -- 1121
	x = 1140, -- 1121
	y = 0, -- 1121
	h = 84, -- 1121
	depth = 28, -- 1121
	label = "火器手 1140 · 上档", -- 1121
	kind = "gunner", -- 1121
	drop = "ammo" -- 1121
}}, {{ -- 1123
	x = 640, -- 1124
	y = 0, -- 1124
	h = 84, -- 1124
	depth = 16, -- 1124
	label = "持盾手 640 · 中档", -- 1124
	kind = "shield", -- 1124
	drop = "shield" -- 1124
}, { -- 1125
	x = 820, -- 1125
	y = 0, -- 1125
	h = 84, -- 1125
	depth = -28, -- 1125
	label = "火器手 820 · 浅档", -- 1125
	kind = "gunner", -- 1125
	drop = "ammo" -- 1125
}, { -- 1126
	x = 1020, -- 1126
	y = 0, -- 1126
	h = 84, -- 1126
	depth = 0, -- 1126
	label = "破障手 1020 · 中档", -- 1126
	kind = "breaker", -- 1126
	drop = "wedge" -- 1126
}, { -- 1127
	x = 1180, -- 1127
	y = 0, -- 1127
	h = 84, -- 1127
	depth = 28, -- 1127
	label = "火器手 1180 · 上档", -- 1127
	kind = "gunner", -- 1127
	drop = "ammo" -- 1127
}}}, escort5 = {____exports.ESCORT5_ROOM.spawns, {{ -- 1130
	x = 520, -- 1133
	y = 0, -- 1133
	h = 84, -- 1133
	depth = -24, -- 1133
	label = "火器手 520 · 浅档", -- 1133
	kind = "gunner", -- 1133
	drop = "ammo" -- 1133
}, { -- 1134
	x = 740, -- 1134
	y = 0, -- 1134
	h = 84, -- 1134
	depth = 16, -- 1134
	label = "持盾手 740 · 中档", -- 1134
	kind = "shield", -- 1134
	drop = "shield" -- 1134
}, { -- 1135
	x = 920, -- 1135
	y = 0, -- 1135
	h = 84, -- 1135
	depth = -20, -- 1135
	label = "破障手 920 · 浅档", -- 1135
	kind = "breaker", -- 1135
	drop = "wedge" -- 1135
}, { -- 1136
	x = 1100, -- 1136
	y = 0, -- 1136
	h = 84, -- 1136
	depth = 28, -- 1136
	label = "火器手 1100 · 上档", -- 1136
	kind = "gunner", -- 1136
	drop = "ammo" -- 1136
}}, {{ -- 1138
	x = 580, -- 1139
	y = 0, -- 1139
	h = 84, -- 1139
	depth = 0, -- 1139
	label = "持盾手 580 · 中档", -- 1139
	kind = "shield", -- 1139
	drop = "shield" -- 1139
}, { -- 1140
	x = 760, -- 1140
	y = 0, -- 1140
	h = 84, -- 1140
	depth = 32, -- 1140
	label = "火器手 760 · 上档", -- 1140
	kind = "gunner", -- 1140
	drop = "ammo" -- 1140
}, { -- 1141
	x = 940, -- 1141
	y = 0, -- 1141
	h = 84, -- 1141
	depth = -28, -- 1141
	label = "火器手 940 · 浅档", -- 1141
	kind = "gunner", -- 1141
	drop = "ammo" -- 1141
}, { -- 1142
	x = 1100, -- 1142
	y = 0, -- 1142
	h = 84, -- 1142
	depth = 16, -- 1142
	label = "持盾手 1100 · 中档", -- 1142
	kind = "shield", -- 1142
	drop = "shield" -- 1142
}}}} -- 1142
--- S1 十字街：同一个街口先教单方向火器，再让破障手从街角压近。
-- 外檐线与布行线都从这里的出口分叉；井背是退回点，窗台是可选的翻窗捷径。
____exports.S1_CROSSROAD = { -- 1151
	key = "s1-crossroad", -- 1152
	name = "S1 · 十字街", -- 1153
	caption = "井背 → 摊后窄道 → 观察转角 → 街角压近者。薄木挡与窗台分别通向 S2 的两条线。", -- 1154
	originX = 0, -- 1155
	minX = 0, -- 1156
	maxX = 1600, -- 1157
	height = 220, -- 1158
	depth = LANE_ROAD, -- 1159
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 1160
	solids = { -- 1161
		{ -- 1162
			x = 180, -- 1162
			w = 88, -- 1162
			h = 56, -- 1162
			y = 0, -- 1162
			label = "井背 180–268 · 高 56", -- 1162
			lanes = {"lower"}, -- 1162
			art = "cover_stone", -- 1162
			id = "s1_well" -- 1162
		}, -- 1162
		{ -- 1163
			x = 360, -- 1163
			w = 160, -- 1163
			h = 44, -- 1163
			y = 0, -- 1163
			label = "摊后柜台 360–520 · 高 44", -- 1163
			lanes = {"lower", "middle"}, -- 1163
			art = "cover_wood" -- 1163
		}, -- 1163
		{ -- 1164
			x = 620, -- 1164
			w = 44, -- 1164
			h = 24, -- 1164
			y = 0, -- 1164
			label = "观察转角石基 620–664 · 高 24", -- 1164
			lanes = {"lower"}, -- 1164
			art = "cover_stone" -- 1164
		}, -- 1164
		{ -- 1165
			x = 1130, -- 1165
			w = 20, -- 1165
			h = 120, -- 1165
			y = 0, -- 1165
			label = "窗柱左", -- 1165
			lanes = {"upper"}, -- 1165
			art = "wall" -- 1165
		}, -- 1165
		{ -- 1166
			x = 1150, -- 1166
			w = 80, -- 1166
			h = 44, -- 1166
			y = 0, -- 1166
			label = "窗台 1150–1230 · 高 44", -- 1166
			lanes = {"upper"}, -- 1166
			art = "cover_wood" -- 1166
		}, -- 1166
		{ -- 1167
			x = 1230, -- 1167
			w = 20, -- 1167
			h = 120, -- 1167
			y = 0, -- 1167
			label = "窗柱右", -- 1167
			lanes = {"upper"}, -- 1167
			art = "wall" -- 1167
		}, -- 1167
		{ -- 1168
			x = 1460, -- 1168
			w = 40, -- 1168
			h = 140, -- 1168
			y = 0, -- 1168
			label = "街尾门柱", -- 1168
			lanes = {"lower", "upper"}, -- 1168
			art = "gate_post" -- 1168
		} -- 1168
	}, -- 1168
	zones = {{ -- 1170
		x0 = 700, -- 1170
		x1 = 960, -- 1170
		y = 0, -- 1170
		h = 150, -- 1170
		tint = 1, -- 1170
		label = "街角交火 700–960" -- 1170
	}}, -- 1170
	arch = { -- 1171
		x0 = 0, -- 1171
		x1 = 0, -- 1171
		y = 0, -- 1171
		h = 0, -- 1171
		label = "" -- 1171
	}, -- 1171
	stairs = {{ -- 1172
		x0 = 900, -- 1172
		x1 = 1040, -- 1172
		y0 = 0, -- 1172
		y1 = 40, -- 1172
		steps = 4, -- 1172
		label = "石基斜走 900–1040 · 高 40", -- 1172
		lanes = {"lower", "middle"} -- 1172
	}}, -- 1172
	cart = NO_CART, -- 1173
	spawns = {{ -- 1174
		x = 760, -- 1175
		y = 0, -- 1175
		h = 84, -- 1175
		depth = 32, -- 1175
		label = "单方向火器手 760", -- 1175
		kind = "gunner", -- 1175
		drop = "ammo" -- 1175
	}, { -- 1176
		x = 880, -- 1176
		y = 0, -- 1176
		h = 84, -- 1176
		label = "街角压近者 880", -- 1176
		kind = "breaker", -- 1176
		drop = "wedge" -- 1176
	}}, -- 1176
	marks = {{x = 220, y = 0, kind = 1, label = "井背安全点 220"}, {x = 640, y = 0, kind = 0, label = "观察转角 640"}, {x = 1190, y = 0, kind = 0, label = "窗台捷径 1190"}, {x = 1500, y = 0, kind = 0, label = "出口 1500"}}, -- 1178
	dims = {{x0 = 180, x1 = 268, text = "井 88"}, {x0 = 360, x1 = 520, text = "柜台 160"}, {x0 = 900, x1 = 1040, text = "石基 140"}}, -- 1184
	companion = {waitX = 220, waitDepth = -32, joinX = 900}, -- 1189
	campaign = { -- 1190
		chapter = "S", -- 1190
		act = 1, -- 1190
		budget = 210, -- 1190
		goal = "reach_exit", -- 1190
		next = "s2-drygoods", -- 1190
		exitX = 1500, -- 1190
		checkpoint = 1 -- 1190
	} -- 1190
} -- 1190
--- S2 布行与外檐：近檐柱下短跨、可碎摊挡与转角装卸面是一条线；
-- 从染布架侧面进布行、绕柜到窗板背后放板、后仓折回是另一条线。两条线同通牌楼。
____exports.S2_DRYGOODS = { -- 1197
	key = "s2-drygoods", -- 1198
	name = "S2 · 布行与外檐", -- 1199
	caption = "近檐：檐柱短跨、薄木摊挡、装卸面。远帘：染布架入内、绕柜、放窗板、后仓折回。两路同通牌楼。", -- 1200
	originX = 1600, -- 1201
	minX = 0, -- 1202
	maxX = 1800, -- 1203
	height = 230, -- 1204
	depth = LANE_ROAD, -- 1205
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1206
	pickups = {{ -- 1207
		id = "s2_scrap_1", -- 1208
		kind = "scrap", -- 1208
		x = 520, -- 1208
		y = 0, -- 1208
		depth = 0, -- 1208
		label = "废木料 · 薄木摊挡脚下" -- 1208
	}, { -- 1209
		id = "s2_scrap_2", -- 1209
		kind = "scrap", -- 1209
		x = 760, -- 1209
		y = 0, -- 1209
		depth = 0, -- 1209
		label = "废木料 · 装卸面旁" -- 1209
	}}, -- 1209
	solids = { -- 1211
		{ -- 1212
			x = 100, -- 1212
			w = 24, -- 1212
			h = 130, -- 1212
			y = 0, -- 1212
			label = "檐柱 100", -- 1212
			lanes = {"middle"}, -- 1212
			art = "cover_wood" -- 1212
		}, -- 1212
		{ -- 1213
			x = 240, -- 1213
			w = 24, -- 1213
			h = 130, -- 1213
			y = 0, -- 1213
			label = "檐柱 240", -- 1213
			lanes = {"middle"}, -- 1213
			art = "cover_wood" -- 1213
		}, -- 1213
		{ -- 1214
			x = 460, -- 1215
			w = 100, -- 1215
			h = 48, -- 1215
			y = 0, -- 1215
			label = "薄木摊挡 460–560 · 高 48", -- 1215
			lanes = {"middle", "upper"}, -- 1215
			art = "thin_wood", -- 1216
			id = "s2_wood", -- 1216
			breakable = {kind = "thin_wood", hp = 2, wedgeHp = 1} -- 1216
		}, -- 1216
		{ -- 1218
			x = 560, -- 1218
			w = 36, -- 1218
			h = 130, -- 1218
			y = 0, -- 1218
			label = "永久石柱 560–596", -- 1218
			lanes = {"upper"}, -- 1218
			art = "cover_stone" -- 1218
		}, -- 1218
		{ -- 1219
			x = 700, -- 1219
			w = 120, -- 1219
			h = 32, -- 1219
			y = 0, -- 1219
			label = "转角装卸面 700–820 · 高 32", -- 1219
			lanes = {"middle"}, -- 1219
			art = "cover_stone" -- 1219
		}, -- 1219
		{ -- 1220
			x = 340, -- 1220
			w = 120, -- 1220
			h = 44, -- 1220
			y = 0, -- 1220
			label = "布行柜台 340–460 · 高 44", -- 1220
			lanes = {"upper"}, -- 1220
			art = "cover_wood" -- 1220
		}, -- 1220
		{ -- 1221
			x = 600, -- 1222
			w = 80, -- 1222
			h = 72, -- 1222
			y = 0, -- 1222
			label = "窗板背后 600–680", -- 1222
			lanes = {"upper"}, -- 1222
			art = "board", -- 1223
			id = "s2_board", -- 1223
			interact = {kind = "open_board", reach = 46} -- 1223
		}, -- 1223
		{ -- 1225
			x = 600, -- 1226
			w = 80, -- 1226
			h = 40, -- 1226
			y = 0, -- 1226
			label = "放下的窗板 600–680", -- 1226
			lanes = {"lower"}, -- 1226
			art = "board", -- 1227
			id = "s2_board_cover", -- 1227
			soft = true, -- 1227
			hidden = true -- 1227
		}, -- 1227
		{ -- 1229
			x = 1560, -- 1229
			w = 30, -- 1229
			h = 150, -- 1229
			y = 0, -- 1229
			label = "牌楼左柱", -- 1229
			lanes = {"lower", "upper"}, -- 1229
			art = "gate_post" -- 1229
		}, -- 1229
		{ -- 1230
			x = 1700, -- 1230
			w = 30, -- 1230
			h = 150, -- 1230
			y = 0, -- 1230
			label = "牌楼右柱", -- 1230
			lanes = {"lower", "upper"}, -- 1230
			art = "gate_post" -- 1230
		} -- 1230
	}, -- 1230
	zones = {{ -- 1232
		x0 = 640, -- 1232
		x1 = 1300, -- 1232
		y = 0, -- 1232
		h = 150, -- 1232
		tint = 1, -- 1232
		label = "转角装卸面交火 700–1200" -- 1232
	}}, -- 1232
	arch = { -- 1233
		x0 = 0, -- 1233
		x1 = 0, -- 1233
		y = 0, -- 1233
		h = 0, -- 1233
		label = "" -- 1233
	}, -- 1233
	stairs = {}, -- 1234
	cart = NO_CART, -- 1235
	spawns = {{ -- 1236
		x = 940, -- 1237
		y = 0, -- 1237
		h = 84, -- 1237
		depth = 0, -- 1237
		label = "持盾手 940", -- 1237
		kind = "shield", -- 1237
		shieldHp = 2, -- 1237
		drop = "shield" -- 1237
	}, { -- 1238
		x = 1060, -- 1238
		y = 0, -- 1238
		h = 84, -- 1238
		depth = 32, -- 1238
		label = "远侧火器手 1060", -- 1238
		kind = "gunner", -- 1238
		drop = "ammo" -- 1238
	}, { -- 1239
		x = 1140, -- 1239
		y = 0, -- 1239
		h = 84, -- 1239
		depth = 0, -- 1239
		label = "破障手 1140", -- 1239
		kind = "breaker", -- 1239
		drop = "wedge" -- 1239
	}}, -- 1239
	marks = {{x = 640, y = 0, kind = 1, label = "窗板后等待位 640"}, {x = 900, y = 0, kind = 0, label = "后仓汇合口 900"}, {x = 1740, y = 0, kind = 0, label = "牌楼出口 1740"}}, -- 1241
	dims = {{x0 = 100, x1 = 124, text = "檐柱 24"}, {x0 = 460, x1 = 560, text = "摊挡 100"}, {x0 = 700, x1 = 820, text = "装卸面 120"}}, -- 1246
	companion = {waitX = 640, waitDepth = 32, joinX = 900, followAfter = "open_board"}, -- 1251
	campaign = { -- 1252
		chapter = "S", -- 1252
		act = 2, -- 1252
		budget = 390, -- 1252
		goal = "reach_exit", -- 1252
		next = "s3-archway", -- 1252
		exitX = 1740, -- 1252
		checkpoint = 2 -- 1252
	} -- 1252
} -- 1252
--- S3 牌楼后巷：外檐线从低处进、布行线从高处进，两条入口在墙脚汇合。
-- 装卸坡可先上去看同一堆粮袋的敌位，再退半层接小满；也可以沿墙脚直接绕。
____exports.S3_ARCHWAY = { -- 1259
	key = "s3-archway", -- 1260
	name = "S3 · 牌楼后巷", -- 1261
	caption = "两高度入口看同一粮袋。登装卸坡看敌位再退半层接人，或沿墙脚绕走；候检门前两人停。", -- 1262
	originX = 3400, -- 1263
	minX = 0, -- 1264
	maxX = 1400, -- 1265
	height = 230, -- 1266
	depth = LANE_ROAD, -- 1267
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1268
	solids = { -- 1269
		{ -- 1270
			x = 0, -- 1270
			w = 180, -- 1270
			h = 32, -- 1270
			y = 0, -- 1270
			label = "高处进口台 0–180 · 高 32", -- 1270
			lanes = {"upper"}, -- 1270
			art = "cover_stone" -- 1270
		}, -- 1270
		{ -- 1271
			x = 380, -- 1271
			w = 140, -- 1271
			h = 64, -- 1271
			y = 0, -- 1271
			label = "装卸石台 380–520 · 高 64", -- 1271
			lanes = {"upper"}, -- 1271
			art = "cover_stone" -- 1271
		}, -- 1271
		{ -- 1272
			x = 560, -- 1272
			w = 160, -- 1272
			h = 48, -- 1272
			y = 0, -- 1272
			label = "粮袋堆 560–720 · 高 48", -- 1272
			lanes = {"lower", "middle"}, -- 1272
			art = "grain_sack" -- 1272
		}, -- 1272
		{ -- 1273
			x = 1260, -- 1273
			w = 30, -- 1273
			h = 140, -- 1273
			y = 0, -- 1273
			label = "候检门左柱", -- 1273
			lanes = {"lower", "upper"}, -- 1273
			art = "gate_post" -- 1273
		}, -- 1273
		{ -- 1274
			x = 1330, -- 1274
			w = 30, -- 1274
			h = 140, -- 1274
			y = 0, -- 1274
			label = "候检门右柱", -- 1274
			lanes = {"lower", "upper"}, -- 1274
			art = "gate_post" -- 1274
		} -- 1274
	}, -- 1274
	zones = {{ -- 1276
		x0 = 780, -- 1276
		x1 = 1060, -- 1276
		y = 0, -- 1276
		h = 150, -- 1276
		tint = 1, -- 1276
		label = "后巷交火 780–1060" -- 1276
	}}, -- 1276
	arch = { -- 1277
		x0 = 0, -- 1277
		x1 = 0, -- 1277
		y = 0, -- 1277
		h = 0, -- 1277
		label = "" -- 1277
	}, -- 1277
	stairs = {{ -- 1278
		x0 = 140, -- 1279
		x1 = 200, -- 1279
		y0 = 0, -- 1279
		y1 = 32, -- 1279
		steps = 3, -- 1279
		label = "进口台阶", -- 1279
		lanes = {"upper"} -- 1279
	}, { -- 1280
		x0 = 260, -- 1280
		x1 = 380, -- 1280
		y0 = 0, -- 1280
		y1 = 64, -- 1280
		steps = 4, -- 1280
		label = "装卸坡 260–380 · 高 64", -- 1280
		lanes = {"upper"} -- 1280
	}}, -- 1280
	cart = NO_CART, -- 1282
	spawns = {{ -- 1283
		x = 860, -- 1284
		y = 0, -- 1284
		h = 84, -- 1284
		depth = 32, -- 1284
		label = "高处火器手 860", -- 1284
		kind = "gunner", -- 1284
		drop = "ammo" -- 1284
	}, { -- 1285
		x = 980, -- 1285
		y = 0, -- 1285
		h = 84, -- 1285
		depth = 0, -- 1285
		label = "墙脚火器手 980", -- 1285
		kind = "gunner", -- 1285
		drop = "ammo" -- 1285
	}}, -- 1285
	marks = {{x = 440, y = 0, kind = 0, label = "装卸坡观察位 440"}, {x = 620, y = 0, kind = 1, label = "粮袋后安全点 620"}, {x = 1300, y = 0, kind = 0, label = "候检门前 1300"}}, -- 1287
	dims = {{x0 = 260, x1 = 380, text = "装卸坡 120"}, {x0 = 560, x1 = 720, text = "粮袋 160"}}, -- 1292
	companion = {waitX = 620, waitDepth = 0, joinX = 1240}, -- 1293
	campaign = { -- 1294
		chapter = "S", -- 1294
		act = 3, -- 1294
		budget = 180, -- 1294
		goal = "reach_exit", -- 1294
		next = "c1-yard", -- 1294
		exitX = 1320, -- 1294
		checkpoint = 3 -- 1294
	} -- 1294
} -- 1294
--- C1 候检院：侧门横闩在门背，粮棚可见但被队栏、查验台与棚柱交错挡住。
-- 绕缺口进栏，截断压近者或穿查验台后到棚口；正面看门，转到背面才抬得动闩。
____exports.C1_YARD = { -- 1301
	key = "c1-yard", -- 1302
	name = "C1 · 候检院", -- 1303
	caption = "队栏与查验台把粮棚切成几段。绕缺口进栏，压近者会截断通路；侧门横闩要转到门背才抬得动。", -- 1304
	originX = 4800, -- 1305
	minX = 0, -- 1306
	maxX = 1900, -- 1307
	height = 240, -- 1308
	depth = LANE_ROAD, -- 1309
	floors = {{y = 0, x0 = 0, x1 = 1900}}, -- 1310
	solids = { -- 1311
		{ -- 1312
			x = 280, -- 1312
			w = 340, -- 1312
			h = 28, -- 1312
			y = 0, -- 1312
			label = "候检队栏 280–620 · 高 28", -- 1312
			lanes = {"lower", "middle"}, -- 1312
			art = "fence" -- 1312
		}, -- 1312
		{ -- 1313
			x = 820, -- 1313
			w = 180, -- 1313
			h = 44, -- 1313
			y = 0, -- 1313
			label = "查验台 820–1000 · 高 44", -- 1313
			lanes = {"lower", "middle"}, -- 1313
			art = "cover_wood" -- 1313
		}, -- 1313
		{ -- 1314
			x = 1100, -- 1314
			w = 40, -- 1314
			h = 150, -- 1314
			y = 0, -- 1314
			label = "棚柱 1100–1140", -- 1314
			lanes = {"lower", "middle"}, -- 1314
			art = "cover_wood" -- 1314
		}, -- 1314
		{ -- 1315
			x = 1240, -- 1315
			w = 40, -- 1315
			h = 150, -- 1315
			y = 0, -- 1315
			label = "棚柱 1240–1280", -- 1315
			lanes = {"lower", "middle"}, -- 1315
			art = "cover_wood" -- 1315
		}, -- 1315
		{ -- 1316
			x = 1600, -- 1316
			w = 160, -- 1316
			h = 48, -- 1316
			y = 0, -- 1316
			label = "粮棚袋堆 1600–1760 · 高 48", -- 1316
			lanes = {"lower", "middle"}, -- 1316
			art = "grain_sack" -- 1316
		}, -- 1316
		{ -- 1317
			x = 1780, -- 1317
			w = 50, -- 1317
			h = 150, -- 1317
			y = 0, -- 1317
			label = "侧门 1780–1830", -- 1317
			depth = LANE_ROAD, -- 1317
			art = "wall", -- 1317
			id = "c1_door" -- 1317
		}, -- 1317
		{ -- 1318
			x = 1755, -- 1319
			w = 30, -- 1319
			h = 24, -- 1319
			y = 40, -- 1319
			label = "侧门横闩（门框上侧）", -- 1319
			lanes = {"upper"}, -- 1319
			art = "latch", -- 1320
			id = "c1_latch", -- 1320
			interact = {kind = "raise_latch", reach = 56} -- 1320
		} -- 1320
	}, -- 1320
	zones = {{ -- 1323
		x0 = 760, -- 1323
		x1 = 1080, -- 1323
		y = 0, -- 1323
		h = 150, -- 1323
		tint = 1, -- 1323
		label = "查验台截断 820–1000" -- 1323
	}}, -- 1323
	arch = { -- 1324
		x0 = 0, -- 1324
		x1 = 0, -- 1324
		y = 0, -- 1324
		h = 0, -- 1324
		label = "" -- 1324
	}, -- 1324
	stairs = {}, -- 1325
	cart = NO_CART, -- 1326
	spawns = {{ -- 1327
		x = 900, -- 1328
		y = 0, -- 1328
		h = 84, -- 1328
		depth = 0, -- 1328
		label = "截断压近者 900", -- 1328
		kind = "breaker", -- 1328
		drop = "wedge" -- 1328
	}, { -- 1329
		x = 1200, -- 1329
		y = 0, -- 1329
		h = 84, -- 1329
		depth = 32, -- 1329
		label = "棚柱后火器手 1200", -- 1329
		kind = "gunner", -- 1329
		drop = "ammo" -- 1329
	}}, -- 1329
	marks = {{x = 1000, y = 0, kind = 1, label = "查验台后等待位 1000"}, {x = 1700, y = 0, kind = 0, label = "侧门正面 1700"}, {x = 1860, y = 0, kind = 0, label = "门背出口 1860"}}, -- 1331
	dims = {{x0 = 820, x1 = 1000, text = "查验台 180"}, {x0 = 1780, x1 = 1830, text = "侧门 50"}}, -- 1336
	companion = {waitX = 1000, waitDepth = 0, joinX = 1700, followAfter = "raise_latch"}, -- 1337
	campaign = { -- 1338
		chapter = "C", -- 1338
		act = 1, -- 1338
		budget = 270, -- 1338
		goal = "raise_latch", -- 1338
		next = "c2-granary", -- 1338
		exitX = 1860, -- 1338
		checkpoint = 4 -- 1338
	} -- 1338
} -- 1338
--- C2 军粮棚：粮袋安全区居中，远柱木帘与近侧车轨分列。
-- 有残盾可以在暴露轨段架起来挡一发；空手路线先绕上远柱放帘，再回来握车柄。
____exports.C2_GRANARY = { -- 1345
	key = "c2-granary", -- 1346
	name = "C2 · 军粮棚", -- 1347
	caption = "空筐围挡、暴露轨段与远柱木帘。先绕上远柱放帘，或架残盾，再握车柄把车推入轮窝并抬连杆闩。", -- 1348
	originX = 6700, -- 1349
	minX = 0, -- 1350
	maxX = 1800, -- 1351
	height = 240, -- 1352
	depth = LANE_ROAD, -- 1353
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1354
	solids = { -- 1355
		{ -- 1356
			x = 900, -- 1357
			w = 76, -- 1357
			h = 44, -- 1357
			y = 0, -- 1357
			label = "空筐围挡 900–976 · 高 44", -- 1357
			lanes = {"lower", "middle"}, -- 1357
			art = "basket_wall", -- 1358
			id = "c2_basket", -- 1358
			breakable = {kind = "basket_wall", hp = 2, wedgeable = false} -- 1358
		}, -- 1358
		{ -- 1360
			x = 600, -- 1360
			w = 300, -- 1360
			h = 48, -- 1360
			y = 0, -- 1360
			label = "粮袋安全区 600–900 · 高 48", -- 1360
			lanes = {"lower", "middle"}, -- 1360
			art = "grain_sack" -- 1360
		}, -- 1360
		{ -- 1361
			x = 980, -- 1361
			w = 40, -- 1361
			h = 24, -- 1361
			y = 0, -- 1361
			label = "棚口下轨台 980–1020 · 高 24", -- 1361
			lanes = {"lower", "middle"}, -- 1361
			art = "cover_stone" -- 1361
		}, -- 1361
		{ -- 1362
			x = 1200, -- 1363
			w = 40, -- 1363
			h = 150, -- 1363
			y = 0, -- 1363
			label = "远柱 1200–1240 · 高 150", -- 1363
			lanes = {"upper"}, -- 1363
			art = "cover_wood", -- 1364
			id = "c2_post", -- 1364
			interact = {kind = "lower_curtain", reach = 46} -- 1364
		}, -- 1364
		{ -- 1366
			x = 1240, -- 1367
			w = 120, -- 1367
			h = 120, -- 1367
			y = 24, -- 1367
			label = "木帘落点 1240–1360", -- 1367
			lanes = {"lower", "middle"}, -- 1367
			art = "curtain", -- 1368
			soft = true, -- 1368
			id = "c2_curtain", -- 1368
			hidden = true -- 1368
		}, -- 1368
		{ -- 1370
			x = 1560, -- 1371
			w = 30, -- 1371
			h = 24, -- 1371
			y = 40, -- 1371
			label = "连杆抬闩 1560–1590", -- 1371
			lanes = {"middle"}, -- 1371
			art = "latch", -- 1372
			id = "c2_latch", -- 1372
			interact = {kind = "raise_latch", reach = 50} -- 1372
		}, -- 1372
		{ -- 1374
			x = 1720, -- 1374
			w = 30, -- 1374
			h = 150, -- 1374
			y = 0, -- 1374
			label = "棚尾门柱", -- 1374
			lanes = {"lower", "upper"}, -- 1374
			art = "gate_post" -- 1374
		} -- 1374
	}, -- 1374
	zones = {{ -- 1376
		x0 = 1000, -- 1376
		x1 = 1200, -- 1376
		y = 0, -- 1376
		h = 150, -- 1376
		tint = 1, -- 1376
		label = "暴露轨段 1000–1200" -- 1376
	}}, -- 1376
	arch = { -- 1377
		x0 = 0, -- 1377
		x1 = 0, -- 1377
		y = 0, -- 1377
		h = 0, -- 1377
		label = "" -- 1377
	}, -- 1377
	stairs = {}, -- 1378
	cart = { -- 1379
		startX = 1150, -- 1380
		endX = 1500, -- 1380
		baseY = 0, -- 1380
		depth = 0, -- 1380
		bodyW = 48, -- 1380
		bodyH = 26, -- 1380
		wheelR = 12, -- 1380
		handleOffset = -50, -- 1380
		clothSide = -1 -- 1380
	}, -- 1380
	spawns = {{ -- 1382
		x = 1580, -- 1383
		y = 0, -- 1383
		h = 84, -- 1383
		depth = 0, -- 1383
		label = "棚尾火器手 1580", -- 1383
		kind = "gunner", -- 1383
		drop = "ammo" -- 1383
	}, { -- 1384
		x = 1340, -- 1384
		y = 0, -- 1384
		h = 84, -- 1384
		depth = 32, -- 1384
		label = "远侧持盾手 1340", -- 1384
		kind = "shield", -- 1384
		shieldHp = 2, -- 1384
		drop = "shield" -- 1384
	}}, -- 1384
	marks = {{x = 760, y = 0, kind = 1, label = "袋堆后等待位 760"}, {x = 1100, y = 0, kind = 0, label = "车柄 1100"}, {x = 1500, y = 0, kind = 0, label = "轮窝 1500"}, {x = 1700, y = 0, kind = 0, label = "棚尾出口 1700"}}, -- 1386
	dims = {{x0 = 1150, x1 = 1500, text = "推车 350"}, {x0 = 1240, x1 = 1360, text = "木帘 120"}}, -- 1392
	companion = {waitX = 760, waitDepth = LANE_DEPTH.upper, joinX = 1700, groundBypass = {x0 = 600, x1 = 1020}}, -- 1393
	campaign = { -- 1394
		chapter = "C", -- 1394
		act = 2, -- 1394
		budget = 360, -- 1394
		goal = "dock_cart", -- 1394
		exitX = 1700, -- 1394
		checkpoint = 5 -- 1394
	} -- 1394
} -- 1394
____exports.CAMPAIGN_ROOMS = { -- 1397
	____exports.S1_CROSSROAD, -- 1397
	____exports.S2_DRYGOODS, -- 1397
	____exports.S3_ARCHWAY, -- 1397
	____exports.C1_YARD, -- 1397
	____exports.C2_GRANARY -- 1397
} -- 1397
--- 第一幕无缝古城（city_night，0..7200）：
-- 将原 7 个零碎黑屏房（周家后屋 → 后院 → 城西集市与布行 → 石牌楼 → 候检院 → 军粮棚 → 北城门）
-- 合并为一张 1:1 真实建筑比例的连续夜城地图，零黑屏切房，进出屋舍平滑掀盖推拉镜头。
____exports.CITY_NIGHT_ROOM = { -- 1410
	key = "city_night", -- 1411
	originX = 0, -- 1412
	name = "第一幕 · 宁村夜城", -- 1413
	caption = "周家后屋 → 城西集市布行 → 石牌楼与候检院 → 军粮棚推车 → 北城门死守突围（无缝一镜到底）", -- 1414
	minX = 0, -- 1415
	maxX = 7060, -- 1416
	height = 240, -- 1417
	depth = LANE_ROAD, -- 1418
	floors = {{y = 0, x0 = 0, x1 = 7060}}, -- 1419
	solids = { -- 1420
		{ -- 1422
			x = 152, -- 1422
			w = 98, -- 1422
			h = 32, -- 1422
			y = 0, -- 1422
			label = "倒柜 152–250 · 高 32", -- 1422
			lanes = {"lower", "middle"}, -- 1422
			art = "cover_wood" -- 1422
		}, -- 1422
		{ -- 1423
			x = 56, -- 1423
			w = 44, -- 1423
			h = 18, -- 1423
			y = 0, -- 1423
			label = "侧灶 56–100 · 高 18", -- 1423
			decorative = true, -- 1423
			art = "stove_hearth" -- 1423
		}, -- 1423
		{ -- 1424
			x = 396, -- 1424
			w = 34, -- 1424
			h = 12, -- 1424
			y = 0, -- 1424
			label = "井沿 396–430 · 高 12", -- 1424
			decorative = true, -- 1424
			art = "well" -- 1424
		}, -- 1424
		{ -- 1427
			x = 1180, -- 1427
			w = 72, -- 1427
			h = 42, -- 1427
			y = 0, -- 1427
			label = "集市竹筐摊 1180–1252", -- 1427
			lanes = {"lower", "middle"}, -- 1427
			art = "basket_wall", -- 1427
			id = "cn_basket_1", -- 1427
			breakable = {kind = "basket_wall", hp = 2, wedgeable = false} -- 1427
		}, -- 1427
		{ -- 1428
			x = 1360, -- 1428
			w = 92, -- 1428
			h = 44, -- 1428
			y = 0, -- 1428
			label = "货摊木柜 1360–1452", -- 1428
			lanes = {"middle", "upper"}, -- 1428
			art = "cover_wood" -- 1428
		}, -- 1428
		{ -- 1429
			x = 1690, -- 1429
			w = 100, -- 1429
			h = 44, -- 1429
			y = 0, -- 1429
			label = "布行长柜台 1690–1790", -- 1429
			lanes = {"lower", "middle"}, -- 1429
			art = "cover_wood" -- 1429
		}, -- 1429
		{ -- 1430
			x = 1890, -- 1431
			w = 36, -- 1431
			h = 120, -- 1431
			y = 0, -- 1431
			label = "布行窗板索 1890–1926", -- 1431
			lanes = {"upper"}, -- 1431
			art = "cover_wood", -- 1432
			id = "s2_board", -- 1432
			interact = {kind = "open_board", reach = 52} -- 1432
		}, -- 1432
		{ -- 1434
			x = 1930, -- 1435
			w = 88, -- 1435
			h = 48, -- 1435
			y = 0, -- 1435
			label = "布行落窗板 1930–2018", -- 1435
			lanes = {"lower", "middle"}, -- 1435
			art = "board", -- 1436
			id = "s2_board_cover", -- 1436
			hidden = true -- 1436
		}, -- 1436
		{ -- 1438
			x = 2080, -- 1438
			w = 78, -- 1438
			h = 42, -- 1438
			y = 0, -- 1438
			label = "染坊石墩 2080–2158", -- 1438
			lanes = {"middle", "upper"}, -- 1438
			art = "cover_stone" -- 1438
		}, -- 1438
		{ -- 1439
			x = 2420, -- 1439
			w = 58, -- 1439
			h = 36, -- 1439
			y = 0, -- 1439
			label = "街尾石槽 2420–2478", -- 1439
			lanes = {"lower"}, -- 1439
			art = "cover_stone" -- 1439
		}, -- 1439
		{ -- 1442
			x = 2880, -- 1442
			w = 36, -- 1442
			h = 136, -- 1442
			y = 0, -- 1442
			label = "牌楼左石柱", -- 1442
			lanes = {"lower", "upper"}, -- 1442
			art = "gate_post" -- 1442
		}, -- 1442
		{ -- 1443
			x = 3160, -- 1443
			w = 68, -- 1443
			h = 40, -- 1443
			y = 0, -- 1443
			label = "候检木栅 3160–3228", -- 1443
			lanes = {"lower", "middle"}, -- 1443
			art = "fence" -- 1443
		}, -- 1443
		{ -- 1444
			x = 3420, -- 1444
			w = 96, -- 1444
			h = 44, -- 1444
			y = 0, -- 1444
			label = "候检查验台 3420–3516", -- 1444
			lanes = {"middle", "upper"}, -- 1444
			art = "cover_wood" -- 1444
		}, -- 1444
		{ -- 1445
			x = 3730, -- 1446
			w = 32, -- 1446
			h = 30, -- 1446
			y = 36, -- 1446
			label = "粮棚侧门横闩 3730–3762", -- 1446
			lanes = {"middle"}, -- 1446
			art = "latch", -- 1447
			id = "c1_latch", -- 1447
			interact = {kind = "raise_latch", reach = 56} -- 1447
		}, -- 1447
		{ -- 1449
			x = 3826, -- 1450
			w = 28, -- 1450
			h = 146, -- 1450
			y = 0, -- 1450
			label = "粮棚侧木门 3826–3854", -- 1450
			depth = LANE_ROAD, -- 1450
			art = "wall", -- 1451
			id = "c1_door" -- 1451
		}, -- 1451
		{ -- 1455
			x = 4080, -- 1455
			w = 112, -- 1455
			h = 48, -- 1455
			y = 0, -- 1455
			label = "粮袋掩体堆 4080–4192", -- 1455
			lanes = {"lower", "middle"}, -- 1455
			art = "grain_sack" -- 1455
		}, -- 1455
		{ -- 1456
			x = 4380, -- 1456
			w = 92, -- 1456
			h = 46, -- 1456
			y = 0, -- 1456
			label = "高垛米袋 4380–4472", -- 1456
			lanes = {"upper"}, -- 1456
			art = "grain_sack" -- 1456
		}, -- 1456
		{ -- 1457
			x = 4720, -- 1458
			w = 36, -- 1458
			h = 148, -- 1458
			y = 0, -- 1458
			label = "粮棚远柱 4720–4756", -- 1458
			lanes = {"upper"}, -- 1458
			art = "cover_wood", -- 1459
			id = "c2_post", -- 1459
			interact = {kind = "lower_curtain", reach = 52} -- 1459
		}, -- 1459
		{ -- 1461
			x = 4756, -- 1462
			w = 110, -- 1462
			h = 120, -- 1462
			y = 24, -- 1462
			label = "木帘落点 4756–4866", -- 1462
			lanes = {"lower", "middle"}, -- 1462
			art = "curtain", -- 1463
			soft = true, -- 1463
			id = "c2_curtain", -- 1463
			hidden = true -- 1463
		}, -- 1463
		{ -- 1465
			x = 5040, -- 1466
			w = 32, -- 1466
			h = 28, -- 1466
			y = 38, -- 1466
			label = "粮棚连杆抬闩 5040–5072", -- 1466
			lanes = {"middle"}, -- 1466
			art = "latch", -- 1467
			id = "c2_latch", -- 1467
			interact = {kind = "raise_latch", reach = 56} -- 1467
		}, -- 1467
		{ -- 1469
			x = 5264, -- 1470
			w = 28, -- 1470
			h = 152, -- 1470
			y = 0, -- 1470
			label = "粮棚后栅门 5264–5292", -- 1470
			depth = LANE_ROAD, -- 1470
			art = "wall", -- 1471
			id = "c2_gate_door" -- 1471
		}, -- 1471
		{ -- 1475
			x = 5720, -- 1475
			w = 60, -- 1475
			h = 60, -- 1475
			y = 0, -- 1475
			label = "城门绞盘 5720–5780 · 高 60", -- 1475
			lanes = {"middle"}, -- 1475
			art = "winch" -- 1475
		}, -- 1475
		{ -- 1476
			x = 6200, -- 1476
			w = 80, -- 1476
			h = 44, -- 1476
			y = 0, -- 1476
			label = "城门街垒 6200–6280 · 高 44", -- 1476
			lanes = {"middle", "upper"}, -- 1476
			art = "cover_stone" -- 1476
		}, -- 1476
		{ -- 1477
			x = 6520, -- 1477
			w = 24, -- 1477
			h = 160, -- 1477
			y = 0, -- 1477
			label = "北城门左门柱", -- 1477
			lanes = {"lower", "upper"}, -- 1477
			art = "gate_post" -- 1477
		}, -- 1477
		{ -- 1478
			x = 6696, -- 1478
			w = 24, -- 1478
			h = 160, -- 1478
			y = 0, -- 1478
			label = "北城门右门柱", -- 1478
			lanes = {"lower", "upper"}, -- 1478
			art = "gate_post" -- 1478
		}, -- 1478
		{ -- 1479
			x = 6720, -- 1479
			w = 160, -- 1479
			h = 180, -- 1479
			y = 0, -- 1479
			label = "北城门外墙 6720", -- 1479
			depth = LANE_ROAD, -- 1479
			art = "wall" -- 1479
		}, -- 1479
		{ -- 1480
			x = 6520, -- 1480
			w = 200, -- 1480
			h = 56, -- 1480
			y = 160, -- 1480
			label = "北城门门楣 6520–6720", -- 1480
			depth = LANE_ROAD, -- 1480
			art = "wall" -- 1480
		} -- 1480
	}, -- 1480
	zones = {{ -- 1482
		x0 = 380, -- 1483
		x1 = 470, -- 1483
		y = 0, -- 1483
		h = 6, -- 1483
		tint = 2, -- 1483
		label = "旧井 380–470" -- 1483
	}, { -- 1484
		x0 = 6540, -- 1484
		x1 = 6680, -- 1484
		y = 0, -- 1484
		h = 8, -- 1484
		tint = 4, -- 1484
		label = "北城门洞 6540–6680" -- 1484
	}}, -- 1484
	arch = { -- 1486
		x0 = 0, -- 1486
		x1 = 0, -- 1486
		y = 0, -- 1486
		h = 0, -- 1486
		label = "" -- 1486
	}, -- 1486
	stairs = {}, -- 1487
	cart = { -- 1488
		startX = 4600, -- 1489
		endX = 4940, -- 1489
		baseY = 0, -- 1489
		depth = 0, -- 1489
		bodyW = 48, -- 1489
		bodyH = 26, -- 1489
		wheelR = 12, -- 1489
		handleOffset = -50, -- 1489
		clothSide = -1 -- 1489
	}, -- 1489
	spawns = { -- 1492
		{ -- 1494
			x = 1520, -- 1494
			y = 0, -- 1494
			h = 84, -- 1494
			depth = 0, -- 1494
			label = "集市火器手 1520", -- 1494
			kind = "gunner", -- 1494
			drop = "ammo" -- 1494
		}, -- 1494
		{ -- 1495
			x = 1850, -- 1495
			y = 0, -- 1495
			h = 84, -- 1495
			depth = 26, -- 1495
			label = "布行火器手 1850", -- 1495
			kind = "gunner", -- 1495
			drop = "ammo" -- 1495
		}, -- 1495
		{ -- 1496
			x = 2220, -- 1496
			y = 0, -- 1496
			h = 84, -- 1496
			depth = -18, -- 1496
			label = "染坊持盾手 2220", -- 1496
			kind = "shield", -- 1496
			shieldHp = 2, -- 1496
			drop = "shield" -- 1496
		}, -- 1496
		{ -- 1498
			x = 3290, -- 1498
			y = 0, -- 1498
			h = 84, -- 1498
			depth = 18, -- 1498
			label = "候检巡卒 3290", -- 1498
			kind = "gunner", -- 1498
			drop = "ammo" -- 1498
		}, -- 1498
		{ -- 1499
			x = 3610, -- 1499
			y = 0, -- 1499
			h = 84, -- 1499
			depth = -16, -- 1499
			label = "院口火器手 3610", -- 1499
			kind = "gunner", -- 1499
			drop = "wedge" -- 1499
		}, -- 1499
		{ -- 1501
			x = 4320, -- 1501
			y = 0, -- 1501
			h = 84, -- 1501
			depth = -18, -- 1501
			label = "粮棚火器手 4320", -- 1501
			kind = "gunner", -- 1501
			drop = "ammo" -- 1501
		}, -- 1501
		{ -- 1502
			x = 4920, -- 1502
			y = 0, -- 1502
			h = 84, -- 1502
			depth = 20, -- 1502
			label = "棚尾持盾手 4920", -- 1502
			kind = "shield", -- 1502
			shieldHp = 2, -- 1502
			drop = "shield" -- 1502
		} -- 1502
	}, -- 1502
	pickups = { -- 1504
		{ -- 1505
			id = "cn_ammo_1", -- 1505
			kind = "ammo", -- 1505
			x = 1620, -- 1505
			y = 0, -- 1505
			depth = -24, -- 1505
			label = "弹丸袋" -- 1505
		}, -- 1505
		{ -- 1506
			id = "cn_wood_1", -- 1506
			kind = "wood", -- 1506
			x = 2340, -- 1506
			y = 0, -- 1506
			depth = 20, -- 1506
			label = "松木料" -- 1506
		}, -- 1506
		{ -- 1507
			id = "cn_ammo_2", -- 1507
			kind = "ammo", -- 1507
			x = 3460, -- 1507
			y = 0, -- 1507
			depth = -24, -- 1507
			label = "弹丸袋" -- 1507
		}, -- 1507
		{ -- 1508
			id = "cn_bell_1", -- 1508
			kind = "bell", -- 1508
			x = 4520, -- 1508
			y = 0, -- 1508
			depth = -28, -- 1508
			label = "铜铃筹" -- 1508
		}, -- 1508
		{ -- 1509
			id = "cn_ammo_3", -- 1509
			kind = "ammo", -- 1509
			x = 5480, -- 1509
			y = 0, -- 1509
			depth = 0, -- 1509
			label = "弹丸袋" -- 1509
		} -- 1509
	}, -- 1509
	marks = { -- 1511
		{x = 300, y = 0, kind = 1, label = "倒柜后小满 300"}, -- 1512
		{x = 640, y = 0, kind = 0, label = "周家屋门 640"}, -- 1513
		{x = 930, y = 0, kind = 0, label = "院门入集市 930"}, -- 1514
		{x = 2880, y = 0, kind = 0, label = "石牌楼 2880"}, -- 1515
		{x = 3826, y = 0, kind = 0, label = "军粮棚口 3826"}, -- 1516
		{x = 4940, y = 0, kind = 0, label = "车轮窝 4940"}, -- 1517
		{x = 5798, y = 0, kind = 1, label = "北城门绞盘 5798"}, -- 1518
		{x = 6540, y = 0, kind = 3, label = "北城门边 6540"}, -- 1519
		{x = 6640, y = 0, kind = 1, label = "门洞等待点 6640"}, -- 1520
		{x = 6670, y = 0, kind = 3, label = "出北城门 6670"} -- 1521
	}, -- 1521
	dims = {{x0 = 0, x1 = 640, text = "周家后屋"}, {x0 = 960, x1 = 2740, text = "城西集市布行"}, {x0 = 3880, x1 = 5340, text = "军粮棚"}, {x0 = 5720, x1 = 6720, text = "北城门广场"}}, -- 1523
	story = {prologue = {giveReach = 46}, gate = { -- 1529
		winchX = 5798, -- 1531
		waitX = 6640, -- 1531
		doorX = 6540, -- 1531
		exitX = 6670, -- 1531
		holdTicks = 2700 -- 1531
	}} -- 1531
} -- 1531
--- 第二幕男主线连续北山道（north_road，0..5600）：
-- 将原 6 个切碎段落（gatepath + escort1..5）收束为一条有起承转合的连续北上山路：
-- - A 段（0..1900）：牵手出城 → 高石阶背起小满 → 首次背负突围 + 拾取松木与铜铃；
-- - B 段（1900..3600）：山腰避风棚暖灯歇脚 → 放下小满交心（Anchor 4B）→ 工台改制火铳 + 1 次简明行军专长 → 试射再背起；
-- - C 段（3600..5600）：危崖破晓压境 → 最终 4 敌突围 → 直抵北塔门前触发团圆结局。
____exports.NORTH_ROAD_ROOM = { -- 1542
	key = "north_road", -- 1543
	originX = 0, -- 1544
	name = "第二幕 · 北塔山道", -- 1545
	caption = "城外残坊背起小满 → 山腰工棚歇脚改制火铳 → 危崖破晓直抵北塔（连续山道）", -- 1546
	minX = 0, -- 1547
	maxX = 5600, -- 1548
	height = 240, -- 1549
	depth = LANE_ROAD, -- 1550
	floors = {{y = 0, x0 = 0, x1 = 5600}}, -- 1551
	solids = { -- 1552
		{ -- 1554
			x = 340, -- 1554
			w = 84, -- 1554
			h = 38, -- 1554
			y = 0, -- 1554
			label = "城外矮石墙 340–424", -- 1554
			lanes = {"upper"}, -- 1554
			art = "cover_stone" -- 1554
		}, -- 1554
		{ -- 1555
			x = 1080, -- 1555
			w = 90, -- 1555
			h = 44, -- 1555
			y = 0, -- 1555
			label = "断墙掩体 1080–1170", -- 1555
			lanes = {"lower", "middle"}, -- 1555
			art = "cover_stone" -- 1555
		}, -- 1555
		{ -- 1556
			x = 1440, -- 1556
			w = 80, -- 1556
			h = 42, -- 1556
			y = 0, -- 1556
			label = "残木车厢 1440–1520", -- 1556
			lanes = {"middle", "upper"}, -- 1556
			art = "cover_wood" -- 1556
		}, -- 1556
		{ -- 1559
			x = 2560, -- 1559
			w = 120, -- 1559
			h = 44, -- 1559
			y = 0, -- 1559
			label = "避风棚工台 2560–2680 · 高 44", -- 1559
			lanes = {"middle", "upper"}, -- 1559
			art = "cover_wood", -- 1559
			id = "e3_bench" -- 1559
		}, -- 1559
		{ -- 1560
			x = 2740, -- 1560
			w = 48, -- 1560
			h = 52, -- 1560
			y = 0, -- 1560
			label = "试射薄掩体 2740–2788 · 高 52", -- 1560
			lanes = {"lower", "middle"}, -- 1560
			art = "cover_stone", -- 1560
			id = "e3_cover" -- 1560
		}, -- 1560
		{ -- 1561
			x = 3180, -- 1561
			w = 36, -- 1561
			h = 136, -- 1561
			y = 0, -- 1561
			label = "出棚木门柱", -- 1561
			lanes = {"lower", "upper"}, -- 1561
			art = "gate_post" -- 1561
		}, -- 1561
		{ -- 1564
			x = 3820, -- 1564
			w = 88, -- 1564
			h = 42, -- 1564
			y = 0, -- 1564
			label = "塌方石堆 3820–3908", -- 1564
			lanes = {"lower", "middle"}, -- 1564
			art = "cover_stone", -- 1564
			id = "nr_fall_1" -- 1564
		}, -- 1564
		{ -- 1565
			x = 4160, -- 1565
			w = 28, -- 1565
			h = 50, -- 1565
			y = 0, -- 1565
			label = "薄木护板 4160", -- 1565
			lanes = {"upper"}, -- 1565
			art = "cover_wood", -- 1565
			id = "nr_wood_1", -- 1565
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 1565
		}, -- 1565
		{ -- 1566
			x = 4480, -- 1566
			w = 94, -- 1566
			h = 44, -- 1566
			y = 0, -- 1566
			label = "危崖石墩 4480–4574", -- 1566
			lanes = {"middle", "upper"}, -- 1566
			art = "cover_stone" -- 1566
		}, -- 1566
		{ -- 1567
			x = 4920, -- 1567
			w = 86, -- 1567
			h = 42, -- 1567
			y = 0, -- 1567
			label = "塔道残碑 4920–5006", -- 1567
			lanes = {"lower", "middle"}, -- 1567
			art = "cover_stone" -- 1567
		}, -- 1567
		{ -- 1568
			x = 5540, -- 1568
			w = 60, -- 1568
			h = 200, -- 1568
			y = 0, -- 1568
			label = "北塔山门壁 5540–5600", -- 1568
			depth = LANE_ROAD, -- 1568
			art = "wall" -- 1568
		} -- 1568
	}, -- 1568
	zones = {{ -- 1570
		x0 = 2440, -- 1571
		x1 = 3060, -- 1571
		y = 0, -- 1571
		h = 130, -- 1571
		tint = 3, -- 1571
		label = "山腰暖灯避风棚 2440–3060" -- 1571
	}}, -- 1571
	arch = { -- 1573
		x0 = 0, -- 1573
		x1 = 0, -- 1573
		y = 0, -- 1573
		h = 0, -- 1573
		label = "" -- 1573
	}, -- 1573
	stairs = {{ -- 1574
		x0 = 680, -- 1575
		x1 = 780, -- 1575
		y0 = 0, -- 1575
		y1 = 36, -- 1575
		steps = 4, -- 1575
		label = "城外高石阶 680–780", -- 1575
		lanes = {"lower", "middle", "upper"} -- 1575
	}}, -- 1575
	cart = NO_CART, -- 1577
	spawns = { -- 1578
		{ -- 1580
			x = 1280, -- 1580
			y = 0, -- 1580
			h = 84, -- 1580
			depth = 24, -- 1580
			label = "山脚火器手 1280", -- 1580
			kind = "gunner", -- 1580
			drop = "ammo" -- 1580
		}, -- 1580
		{ -- 1581
			x = 1580, -- 1581
			y = 0, -- 1581
			h = 84, -- 1581
			depth = -18, -- 1581
			label = "残坊持盾手 1580", -- 1581
			kind = "shield", -- 1581
			shieldHp = 2, -- 1581
			drop = "shield" -- 1581
		}, -- 1581
		{ -- 1582
			x = 1780, -- 1582
			y = 0, -- 1582
			h = 84, -- 1582
			depth = 16, -- 1582
			label = "山坡破障手 1780", -- 1582
			kind = "breaker", -- 1582
			drop = "wedge" -- 1582
		}, -- 1582
		{ -- 1584
			x = 2860, -- 1584
			y = 0, -- 1584
			h = 84, -- 1584
			depth = 16, -- 1584
			label = "试射靶一 2860", -- 1584
			kind = "target" -- 1584
		}, -- 1584
		{ -- 1585
			x = 2980, -- 1585
			y = 0, -- 1585
			h = 84, -- 1585
			depth = -16, -- 1585
			label = "试射靶二 2980", -- 1585
			kind = "target" -- 1585
		}, -- 1585
		{ -- 1587
			x = 4040, -- 1587
			y = 0, -- 1587
			h = 84, -- 1587
			depth = 26, -- 1587
			label = "危崖火器手 4040", -- 1587
			kind = "gunner", -- 1587
			drop = "ammo" -- 1587
		}, -- 1587
		{ -- 1588
			x = 4380, -- 1588
			y = 0, -- 1588
			h = 84, -- 1588
			depth = -22, -- 1588
			label = "山道破障手 4380", -- 1588
			kind = "breaker", -- 1588
			drop = "wedge" -- 1588
		}, -- 1588
		{ -- 1589
			x = 4720, -- 1589
			y = 0, -- 1589
			h = 84, -- 1589
			depth = 14, -- 1589
			label = "塔前持盾手 4720", -- 1589
			kind = "shield", -- 1589
			shieldHp = 2, -- 1589
			drop = "shield" -- 1589
		}, -- 1589
		{ -- 1590
			x = 5120, -- 1590
			y = 0, -- 1590
			h = 84, -- 1590
			depth = -12, -- 1590
			label = "塔前火器手 5120", -- 1590
			kind = "gunner", -- 1590
			drop = "ammo" -- 1590
		} -- 1590
	}, -- 1590
	pickups = { -- 1592
		{ -- 1593
			id = "nr_wood_1", -- 1593
			kind = "wood", -- 1593
			x = 1360, -- 1593
			y = 0, -- 1593
			depth = -24, -- 1593
			label = "松木料" -- 1593
		}, -- 1593
		{ -- 1594
			id = "nr_bell_1", -- 1594
			kind = "bell", -- 1594
			x = 1680, -- 1594
			y = 0, -- 1594
			depth = 24, -- 1594
			label = "铜铃筹" -- 1594
		}, -- 1594
		{ -- 1595
			id = "nr_wood_2", -- 1595
			kind = "wood", -- 1595
			x = 2180, -- 1595
			y = 0, -- 1595
			depth = 0, -- 1595
			label = "松木料" -- 1595
		}, -- 1595
		{ -- 1596
			id = "nr_bell_2", -- 1596
			kind = "bell", -- 1596
			x = 2320, -- 1596
			y = 0, -- 1596
			depth = -20, -- 1596
			label = "铜铃筹" -- 1596
		}, -- 1596
		{ -- 1597
			id = "nr_ammo_1", -- 1597
			kind = "ammo", -- 1597
			x = 3560, -- 1597
			y = 0, -- 1597
			depth = 0, -- 1597
			label = "弹丸袋" -- 1597
		}, -- 1597
		{ -- 1598
			id = "nr_ammo_2", -- 1598
			kind = "ammo", -- 1598
			x = 4620, -- 1598
			y = 0, -- 1598
			depth = -26, -- 1598
			label = "弹丸袋" -- 1598
		} -- 1598
	}, -- 1598
	marks = { -- 1600
		{x = 760, y = 0, kind = 1, label = "高石阶背起小满 760"}, -- 1601
		{x = 2480, y = 0, kind = 0, label = "避风棚歇脚点 2480"}, -- 1602
		{x = 2620, y = 0, kind = 3, label = "改制工台 2620"}, -- 1603
		{x = 3180, y = 0, kind = 0, label = "重新背起出发 3180"}, -- 1604
		{x = 5440, y = 0, kind = 0, label = "抵北塔山门 5440"} -- 1605
	}, -- 1605
	dims = {{x0 = 0, x1 = 1900, text = "城外残坊"}, {x0 = 2440, x1 = 3060, text = "山腰避风棚"}, {x0 = 3600, x1 = 5600, text = "危崖赴塔"}}, -- 1607
	campaign = { -- 1612
		chapter = "O", -- 1612
		act = 1, -- 1612
		budget = 360, -- 1612
		goal = "reach_exit", -- 1612
		exitX = 5440, -- 1612
		next = "tower", -- 1612
		checkpoint = 1, -- 1612
		reloadPuzzle = true -- 1612
	}, -- 1612
	story = {gatepath = {carryX = 760, exitX = 5440, next = "tower"}} -- 1613
} -- 1613
____exports.ROOMS = { -- 1616
	____exports.PROLOGUE_ROOM, -- 1616
	____exports.STREET_ROOM, -- 1616
	____exports.S1_CROSSROAD, -- 1616
	____exports.S2_DRYGOODS, -- 1616
	____exports.S3_ARCHWAY, -- 1616
	____exports.C1_YARD, -- 1616
	____exports.C2_GRANARY, -- 1616
	____exports.CHECKPOINT_ROOM, -- 1616
	____exports.GATE_ROOM, -- 1616
	____exports.GATE_PATH_ROOM, -- 1616
	____exports.ESCORT1_ROOM, -- 1616
	____exports.ESCORT2_ROOM, -- 1616
	____exports.ESCORT3_ROOM, -- 1616
	____exports.ESCORT4_ROOM, -- 1616
	____exports.ESCORT5_ROOM, -- 1616
	____exports.OUTSIDE_ROOM, -- 1616
	____exports.VILLAGE_ROOM, -- 1616
	____exports.FOREST_ROOM, -- 1616
	____exports.TOWER_ROOM, -- 1616
	____exports.MUSEUM_ROOM, -- 1616
	____exports.CITY_NIGHT_ROOM, -- 1616
	____exports.NORTH_ROAD_ROOM -- 1616
} -- 1616
function ____exports.roomIndexByKey(key) -- 1641
	return __TS__ArrayFindIndex( -- 1642
		____exports.ROOMS, -- 1642
		function(____, room) return room.key == key end -- 1642
	) -- 1642
end -- 1641
local function placeSolids(room) -- 1645
	local blocks = {} -- 1646
	for ____, solid in ipairs(room.solids) do -- 1647
		local x = solid.x + room.originX -- 1648
		if room.depth ~= nil and solid.lanes ~= nil then -- 1649
			for ____, depth in ipairs(laneFootprints(solid.lanes)) do -- 1650
				blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x, depth = depth, lanes = nil}) -- 1651
			end -- 1651
		else -- 1651
			blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x}) -- 1654
		end -- 1654
	end -- 1654
	return blocks -- 1657
end -- 1645
local function placeStairs(room) -- 1660
	local out = {} -- 1661
	for ____, stair in ipairs(room.stairs) do -- 1662
		local x0 = stair.x0 + room.originX -- 1663
		local x1 = stair.x1 + room.originX -- 1664
		if room.depth ~= nil and stair.lanes ~= nil then -- 1665
			for ____, depth in ipairs(laneFootprints(stair.lanes)) do -- 1666
				out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1, depth = depth, lanes = nil}) -- 1667
			end -- 1667
		else -- 1667
			out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1}) -- 1670
		end -- 1670
	end -- 1670
	return out -- 1673
end -- 1660
--- 把段内坐标搬进世界坐标：只加 originX，段内锚点一律不改。
-- 返回新对象，`rooms.ts` 里的常量保持可读的段内读数。
function ____exports.withOrigin(room) -- 1680
	local ox = room.originX -- 1681
	if ox == 0 then -- 1682
		return room.depth == nil and room or __TS__ObjectAssign( -- 1683
			{}, -- 1683
			room, -- 1683
			{ -- 1683
				solids = placeSolids(room), -- 1683
				stairs = placeStairs(room) -- 1683
			} -- 1683
		) -- 1683
	end -- 1683
	local function shift(x) -- 1685
		return x + ox -- 1685
	end -- 1685
	local ____room_key_15 = room.key -- 1687
	local ____room_name_16 = room.name -- 1688
	local ____room_caption_17 = room.caption -- 1689
	local ____shift_result_18 = shift(room.minX) -- 1691
	local ____shift_result_19 = shift(room.maxX) -- 1692
	local ____room_height_20 = room.height -- 1693
	local ____room_depth_21 = room.depth -- 1694
	local ____TS__ArrayMap_result_22 = __TS__ArrayMap( -- 1695
		room.floors, -- 1695
		function(____, f) return { -- 1695
			y = f.y, -- 1695
			x0 = shift(f.x0), -- 1695
			x1 = shift(f.x1), -- 1695
			depth = f.depth -- 1695
		} end -- 1695
	) -- 1695
	local ____placeSolids_result_23 = placeSolids(room) -- 1696
	local ____TS__ArrayMap_result_24 = __TS__ArrayMap( -- 1697
		room.zones, -- 1697
		function(____, z) return { -- 1697
			x0 = shift(z.x0), -- 1697
			x1 = shift(z.x1), -- 1697
			y = z.y, -- 1697
			h = z.h, -- 1697
			tint = z.tint, -- 1697
			label = z.label -- 1697
		} end -- 1697
	) -- 1697
	local ____TS__ObjectAssign_result_25 = __TS__ObjectAssign( -- 1698
		{}, -- 1698
		room.arch, -- 1698
		{ -- 1698
			x0 = shift(room.arch.x0), -- 1698
			x1 = shift(room.arch.x1) -- 1698
		} -- 1698
	) -- 1698
	local ____placeStairs_result_26 = placeStairs(room) -- 1699
	local ____TS__ObjectAssign_result_27 = __TS__ObjectAssign( -- 1700
		{}, -- 1700
		room.cart, -- 1701
		{ -- 1700
			startX = shift(room.cart.startX), -- 1702
			endX = shift(room.cart.endX) -- 1703
		} -- 1703
	) -- 1703
	local ____TS__ArrayMap_result_28 = __TS__ArrayMap( -- 1705
		room.spawns, -- 1705
		function(____, s) return __TS__ObjectAssign( -- 1705
			{}, -- 1705
			s, -- 1705
			{x = shift(s.x)} -- 1705
		) end -- 1705
	) -- 1705
	local ____TS__ArrayMap_result_29 = __TS__ArrayMap( -- 1706
		room.marks, -- 1706
		function(____, m) return { -- 1706
			x = shift(m.x), -- 1706
			y = m.y, -- 1706
			kind = m.kind, -- 1706
			label = m.label -- 1706
		} end -- 1706
	) -- 1706
	local ____TS__ArrayMap_result_30 = __TS__ArrayMap( -- 1707
		room.dims, -- 1707
		function(____, d) return { -- 1707
			x0 = shift(d.x0), -- 1707
			x1 = shift(d.x1), -- 1707
			text = d.text -- 1707
		} end -- 1707
	) -- 1707
	local ____temp_2 -- 1708
	if room.scavenger == nil then -- 1708
		____temp_2 = nil -- 1708
	else -- 1708
		____temp_2 = { -- 1708
			x0 = shift(room.scavenger.x0), -- 1709
			x1 = shift(room.scavenger.x1), -- 1709
			y = room.scavenger.y, -- 1709
			h = room.scavenger.h, -- 1709
			patrolSpeed = room.scavenger.patrolSpeed, -- 1710
			approachSpeed = room.scavenger.approachSpeed, -- 1710
			hearTicks = room.scavenger.hearTicks, -- 1711
			stallTicks = room.scavenger.stallTicks, -- 1711
			range = room.scavenger.range -- 1711
		} -- 1711
	end -- 1711
	local ____temp_3 -- 1713
	if room.bottle == nil then -- 1713
		____temp_3 = nil -- 1713
	else -- 1713
		____temp_3 = { -- 1713
			x = shift(room.bottle.x), -- 1713
			y = room.bottle.y -- 1713
		} -- 1713
	end -- 1713
	local ____temp_4 -- 1714
	if room.brickX == nil then -- 1714
		____temp_4 = nil -- 1714
	else -- 1714
		____temp_4 = shift(room.brickX) -- 1714
	end -- 1714
	local ____temp_5 -- 1715
	if room.basinX == nil then -- 1715
		____temp_5 = nil -- 1715
	else -- 1715
		____temp_5 = shift(room.basinX) -- 1715
	end -- 1715
	local ____temp_6 -- 1716
	if room.softX == nil then -- 1716
		____temp_6 = nil -- 1716
	else -- 1716
		____temp_6 = shift(room.softX) -- 1716
	end -- 1716
	local ____temp_7 -- 1717
	if room.passLine == nil then -- 1717
		____temp_7 = nil -- 1717
	else -- 1717
		____temp_7 = shift(room.passLine) -- 1717
	end -- 1717
	local ____temp_8 -- 1718
	if room.campaign == nil then -- 1718
		____temp_8 = nil -- 1718
	else -- 1718
		____temp_8 = __TS__ObjectAssign( -- 1718
			{}, -- 1718
			room.campaign, -- 1718
			{exitX = shift(room.campaign.exitX)} -- 1718
		) -- 1718
	end -- 1718
	local ____temp_9 -- 1719
	if room.pickups == nil then -- 1719
		____temp_9 = nil -- 1719
	else -- 1719
		____temp_9 = __TS__ArrayMap( -- 1719
			room.pickups, -- 1719
			function(____, p) return __TS__ObjectAssign( -- 1719
				{}, -- 1719
				p, -- 1719
				{x = shift(p.x)} -- 1719
			) end -- 1719
		) -- 1719
	end -- 1719
	local ____temp_14 -- 1720
	if room.companion == nil then -- 1720
		____temp_14 = nil -- 1720
	else -- 1720
		local ____room_companion_13 = room.companion -- 1721
		local ____temp_10 -- 1722
		if room.companion.waitX == nil then -- 1722
			____temp_10 = nil -- 1722
		else -- 1722
			____temp_10 = shift(room.companion.waitX) -- 1722
		end -- 1722
		local ____temp_11 -- 1723
		if room.companion.joinX == nil then -- 1723
			____temp_11 = nil -- 1723
		else -- 1723
			____temp_11 = shift(room.companion.joinX) -- 1723
		end -- 1723
		local ____temp_12 -- 1724
		if room.companion.groundBypass == nil then -- 1724
			____temp_12 = nil -- 1724
		else -- 1724
			____temp_12 = { -- 1724
				x0 = shift(room.companion.groundBypass.x0), -- 1725
				x1 = shift(room.companion.groundBypass.x1) -- 1725
			} -- 1725
		end -- 1725
		____temp_14 = __TS__ObjectAssign({}, ____room_companion_13, {waitX = ____temp_10, joinX = ____temp_11, groundBypass = ____temp_12}) -- 1720
	end -- 1720
	return { -- 1686
		key = ____room_key_15, -- 1687
		name = ____room_name_16, -- 1688
		caption = ____room_caption_17, -- 1689
		originX = 0, -- 1690
		minX = ____shift_result_18, -- 1691
		maxX = ____shift_result_19, -- 1692
		height = ____room_height_20, -- 1693
		depth = ____room_depth_21, -- 1694
		floors = ____TS__ArrayMap_result_22, -- 1695
		solids = ____placeSolids_result_23, -- 1696
		zones = ____TS__ArrayMap_result_24, -- 1697
		arch = ____TS__ObjectAssign_result_25, -- 1698
		stairs = ____placeStairs_result_26, -- 1699
		cart = ____TS__ObjectAssign_result_27, -- 1700
		spawns = ____TS__ArrayMap_result_28, -- 1705
		marks = ____TS__ArrayMap_result_29, -- 1706
		dims = ____TS__ArrayMap_result_30, -- 1707
		scavenger = ____temp_2, -- 1708
		bottle = ____temp_3, -- 1713
		brickX = ____temp_4, -- 1714
		basinX = ____temp_5, -- 1715
		softX = ____temp_6, -- 1716
		passLine = ____temp_7, -- 1717
		campaign = ____temp_8, -- 1718
		pickups = ____temp_9, -- 1719
		companion = ____temp_14, -- 1720
		story = shiftStory(room.story, ox) -- 1728
	} -- 1728
end -- 1680
return ____exports -- 1680
