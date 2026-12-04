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
	caption = "周戍持针套，小满藏在倒柜后；走近点 E 递过去，纸条塞进针套，她开始跟随", -- 531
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
	marks = {{x = 118, y = 0, kind = 1, label = "绞盘站位 118"}, {x = 960, y = 0, kind = 1, label = "门洞等待点 960"}, {x = 860, y = 0, kind = 0, label = "门边 860"}, {x = 1020, y = 0, kind = 0, label = "出门 1020"}}, -- 636
	dims = {{x0 = 40, x1 = 100, text = "绞盘 60"}, {x0 = 840, x1 = 1040, text = "门洞 200"}}, -- 642
	story = {gate = { -- 647
		winchX = 118, -- 647
		waitX = 960, -- 647
		doorX = 860, -- 647
		exitX = 1020, -- 647
		holdTicks = 2700 -- 647
	}} -- 647
} -- 647
--- 城外巷路：男主线牵手成功后的可操控起步段。
-- 
-- 侧向跟拍，两人先牵着手过一段平路（0–780），到高石阶 780–860 抬 48 后
-- 进入下一段入口（860 平台）。上背与护送试炼发生在后续段，本房只交付
-- 「交回移动」之后的同行控制。
____exports.GATE_PATH_ROOM = { -- 657
	key = "gatepath", -- 658
	originX = 0, -- 659
	name = "城外巷路 · 兄妹同行", -- 660
	caption = "牵着手沿平路往北；到高石阶前停住，下一段从这里接背上她", -- 661
	minX = 0, -- 662
	maxX = 1040, -- 663
	height = 220, -- 664
	depth = {min = -28, max = 28}, -- 665
	floors = {{y = 0, x0 = 0, x1 = 1040}, {y = 48, x0 = 860, x1 = 1040}}, -- 666
	solids = {{ -- 670
		x = 0, -- 671
		w = 60, -- 671
		h = 180, -- 671
		y = 0, -- 671
		label = "城门内墙背影 0–60", -- 671
		depth = {min = -28, max = 28}, -- 671
		art = "wall" -- 671
	}, { -- 672
		x = 560, -- 672
		w = 44, -- 672
		h = 28, -- 672
		y = 0, -- 672
		label = "倒石 560 · 高 28", -- 672
		depth = {min = -28, max = -4}, -- 672
		art = "cover_stone" -- 672
	}, { -- 673
		x = 1000, -- 673
		w = 40, -- 673
		h = 200, -- 673
		y = 0, -- 673
		label = "巷尾石壁 1000", -- 673
		depth = {min = -28, max = 28}, -- 673
		art = "wall" -- 673
	}}, -- 673
	zones = {{ -- 675
		x0 = 860, -- 676
		x1 = 1000, -- 676
		y = 48, -- 676
		h = 6, -- 676
		tint = 4, -- 676
		label = "高石阶平台 860–1000" -- 676
	}}, -- 676
	arch = { -- 678
		x0 = 0, -- 678
		x1 = 0, -- 678
		y = 0, -- 678
		h = 0, -- 678
		label = "" -- 678
	}, -- 678
	stairs = {{ -- 679
		x0 = 780, -- 680
		x1 = 860, -- 680
		y0 = 0, -- 680
		y1 = 48, -- 680
		steps = 3, -- 680
		label = "高石阶 0 / 16 / 32 / 48", -- 680
		depth = {min = -28, max = 28} -- 680
	}}, -- 680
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
	spawns = {{x = 120, y = 0, h = 88, label = "周戍 120"}, {x = 150, y = 0, h = 56, label = "小满 150"}}, -- 683
	marks = {{x = 120, y = 0, kind = 1, label = "牵头起步 120"}, {x = 520, y = 0, kind = 3, label = "袖口红布 520"}, {x = 840, y = 0, kind = 0, label = "高石阶前 840"}, {x = 980, y = 48, kind = 0, label = "下一段入口 980"}}, -- 687
	dims = {{x0 = 0, x1 = 560, text = "平路 560"}, {x0 = 780, x1 = 860, text = "高石阶 80 · 抬 48"}, {x0 = 860, x1 = 1000, text = "平台 140"}}, -- 693
	story = {gatepath = {carryX = 840, exitX = 980, next = "escort1"}} -- 698
} -- 698
____exports.FOREST_BURROW = { -- 701
	x = 300, -- 701
	w = 80, -- 701
	h = 10, -- 701
	y = 44, -- 701
	depth = {min = -30, max = 72}, -- 701
	label = "树根窄洞顶" -- 701
} -- 701
--- 北塔森林：小满独自走。草后可以等，狗听见脚步会转耳朵、赶来、停一会儿再回线。
-- 最后一段从林缘自己选时机走到灯下门廊。
____exports.FOREST_ROOM = { -- 707
	key = "forest", -- 708
	originX = 0, -- 709
	name = "北塔森林 · 草与狗", -- 710
	caption = "狗对动静比人快：草后等、Shift 慢走、蹲着过；林缘 1450 走到灯下门廊", -- 711
	minX = 0, -- 712
	maxX = 1600, -- 713
	height = 200, -- 714
	depth = ____exports.FOREST_DEPTH, -- 715
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 716
	solids = { -- 717
		____exports.FOREST_BURROW, -- 717
		{ -- 719
			x = 286, -- 719
			w = 32, -- 719
			h = 44, -- 719
			y = 0, -- 719
			depth = {min = 52, max = 84}, -- 719
			label = "树根窄洞左柱" -- 719
		}, -- 719
		{ -- 720
			x = 362, -- 720
			w = 32, -- 720
			h = 44, -- 720
			y = 0, -- 720
			depth = {min = 52, max = 84}, -- 720
			label = "树根窄洞右柱" -- 720
		}, -- 720
		{ -- 721
			x = 1215, -- 721
			w = 18, -- 721
			h = 48, -- 721
			y = 0, -- 721
			depth = {min = 58, max = 92}, -- 721
			label = "溪湾石灯座" -- 721
		}, -- 721
		{ -- 722
			x = 1560, -- 722
			w = 40, -- 722
			h = 160, -- 722
			y = 0, -- 722
			depth = ____exports.FOREST_DEPTH, -- 722
			label = "林缘 1560" -- 722
		} -- 722
	}, -- 722
	zones = {{ -- 724
		x0 = 300, -- 725
		x1 = 380, -- 725
		y = 0, -- 725
		h = 6, -- 725
		tint = 2, -- 725
		label = "树根窄洞 300–380 · 蹲行" -- 725
	}, { -- 726
		x0 = 700, -- 726
		x1 = 790, -- 726
		y = 0, -- 726
		h = 6, -- 726
		tint = 3, -- 726
		label = "旧渠 700–790 · 可跑" -- 726
	}, { -- 727
		x0 = 1180, -- 727
		x1 = 1260, -- 727
		y = 0, -- 727
		h = 6, -- 727
		tint = 1, -- 727
		label = "溪湾 1180–1260 · 水里灯" -- 727
	}, { -- 728
		x0 = 1400, -- 728
		x1 = 1470, -- 728
		y = 0, -- 728
		h = 6, -- 728
		tint = 4, -- 728
		label = "林边 1400–1470" -- 728
	}}, -- 728
	arch = { -- 730
		x0 = 0, -- 730
		x1 = 0, -- 730
		y = 0, -- 730
		h = 0, -- 730
		label = "" -- 730
	}, -- 730
	stairs = {{ -- 731
		x0 = 520, -- 732
		x1 = 640, -- 732
		y0 = 22, -- 732
		y1 = 22, -- 732
		steps = 1, -- 732
		crouchStep = true, -- 732
		depth = {min = -90, max = 90}, -- 732
		label = "矮台 520–640 · 高 22" -- 732
	}, { -- 733
		x0 = 980, -- 733
		x1 = 1100, -- 733
		y0 = 22, -- 733
		y1 = 22, -- 733
		steps = 1, -- 733
		crouchStep = true, -- 733
		depth = {min = -90, max = 90}, -- 733
		label = "矮台 980–1100 · 高 22" -- 733
	}}, -- 733
	cart = { -- 735
		startX = 0, -- 735
		endX = 0, -- 735
		baseY = 0, -- 735
		bodyW = 0, -- 735
		bodyH = 0, -- 735
		wheelR = 0, -- 735
		handleOffset = 0, -- 735
		clothSide = 1 -- 735
	}, -- 735
	spawns = {{x = 120, y = 0, h = 56, label = "小满 120"}}, -- 736
	marks = {{x = 1450, y = 0, kind = 0, label = "林边安全点 1450"}, {x = 620, y = 0, kind = 3, label = "矮台 620"}, {x = 1220, y = 0, kind = 6, label = "溪湾水里灯 1220"}}, -- 737
	dims = {{x0 = 300, x1 = 380, text = "窄洞 80 · 蹲"}, {x0 = 700, x1 = 790, text = "旧渠 90 · 跑"}, {x0 = 1180, x1 = 1260, text = "溪湾 80"}, {x0 = 1400, x1 = 1470, text = "林边 70"}}, -- 742
	story = {dog = {x0 = 620, x1 = 780, speed = 56, range = 300}} -- 748
} -- 748
____exports.TOWER_DESK = { -- 751
	x = 560, -- 751
	w = 90, -- 751
	h = 32, -- 751
	y = 0, -- 751
	depth = {min = -42, max = 42}, -- 751
	id = "tower_desk", -- 751
	art = "cover_wood", -- 751
	label = "值夜桌 560–650 · 长按 E 交物" -- 751
} -- 751
--- 塔门与尾声：小满走到门前，按一次 E 敲两下；守卫开门接过针套和纸条，
-- 在登记簿里给下一个人留出一行空白。片尾可以再玩。
____exports.TOWER_ROOM = { -- 757
	key = "tower", -- 758
	originX = 0, -- 759
	name = "北塔塔门与值夜室 · 尾声", -- 760
	caption = "门前点 E 叩两下；守卒回叩开门后跨过门槛，到桌前长按 E 交针套、指南针和纸条", -- 761
	minX = 0, -- 762
	maxX = 720, -- 763
	height = 220, -- 764
	depth = ____exports.TOWER_DEPTH, -- 765
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 766
	solids = { -- 767
		{ -- 768
			x = 180, -- 768
			w = 220, -- 768
			h = 200, -- 768
			y = 0, -- 768
			depth = ____exports.TOWER_DEPTH, -- 768
			label = "塔身左 180–400" -- 768
		}, -- 768
		{ -- 769
			x = 430, -- 769
			w = 40, -- 769
			h = 120, -- 769
			y = 0, -- 769
			depth = ____exports.TOWER_DEPTH, -- 769
			id = "tower_door", -- 769
			label = "塔门 430–470 · E 叩两下" -- 769
		}, -- 769
		{ -- 770
			x = 430, -- 770
			w = 6, -- 770
			h = 120, -- 770
			y = 0, -- 770
			depth = {min = 55, max = 95}, -- 770
			label = "门框左柱" -- 770
		}, -- 770
		{ -- 771
			x = 464, -- 771
			w = 6, -- 771
			h = 120, -- 771
			y = 0, -- 771
			depth = {min = 55, max = 95}, -- 771
			label = "门框右柱" -- 771
		}, -- 771
		{ -- 772
			x = 700, -- 772
			w = 20, -- 772
			h = 220, -- 772
			y = 0, -- 772
			depth = ____exports.TOWER_DEPTH, -- 772
			label = "塔身右墙 700–720" -- 772
		}, -- 772
		{ -- 773
			x = 400, -- 773
			w = 90, -- 773
			h = 30, -- 773
			y = 110, -- 773
			depth = ____exports.TOWER_DEPTH, -- 773
			label = "门楣 400–490" -- 773
		}, -- 773
		____exports.TOWER_DESK, -- 773
		{ -- 775
			x = 660, -- 775
			w = 40, -- 775
			h = 8, -- 775
			y = 120, -- 775
			decorative = true, -- 775
			label = "西窗 660–700" -- 775
		} -- 775
	}, -- 775
	zones = {{ -- 777
		x0 = 400, -- 778
		x1 = 490, -- 778
		y = 0, -- 778
		h = 8, -- 778
		tint = 4, -- 778
		label = "门廊 400–490" -- 778
	}, { -- 779
		x0 = 490, -- 779
		x1 = 700, -- 779
		y = 0, -- 779
		h = 8, -- 779
		tint = 3, -- 779
		label = "值夜室 490–700" -- 779
	}}, -- 779
	arch = { -- 781
		x0 = 0, -- 781
		x1 = 0, -- 781
		y = 0, -- 781
		h = 0, -- 781
		label = "" -- 781
	}, -- 781
	stairs = {}, -- 782
	cart = { -- 783
		startX = 0, -- 783
		endX = 0, -- 783
		baseY = 0, -- 783
		bodyW = 0, -- 783
		bodyH = 0, -- 783
		wheelR = 0, -- 783
		handleOffset = 0, -- 783
		clothSide = 1 -- 783
	}, -- 783
	spawns = {{x = 400, y = 0, h = 56, label = "小满 400 · 门廊里"}}, -- 784
	marks = {{x = 445, y = 0, kind = 1, label = "门前 445"}, {x = 520, y = 0, kind = 3, label = "门槛 520"}, {x = 605, y = 0, kind = 3, label = "值夜桌 605"}, {x = 680, y = 0, kind = 6, label = "西窗 680"}}, -- 785
	dims = {{x0 = 400, x1 = 490, text = "门 90"}, {x0 = 560, x1 = 650, text = "桌 90"}}, -- 791
	story = {tower = {doorX = 445, knockTicks = 36}} -- 795
} -- 795
local NO_CART = { -- 798
	startX = 0, -- 799
	endX = 0, -- 799
	baseY = 0, -- 799
	bodyW = 0, -- 799
	bodyH = 0, -- 799
	wheelR = 0, -- 799
	handleOffset = 0, -- 799
	clothSide = -1 -- 799
} -- 799
--- C2 博物馆返场：一次「时间穿梭器」的虚构现代纪念厅。
-- 玩家单人（周戍）走完柜前、走廊、末厅、回柜边四步，每步一个输入边沿。
____exports.MUSEUM_ROOM = { -- 807
	key = "museum", -- 808
	name = "博物馆 · 西厅", -- 809
	caption = "虚构 · 现代纪念厅", -- 810
	originX = 0, -- 811
	minX = 0, -- 811
	maxX = 1400, -- 811
	height = 240, -- 811
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 812
	solids = { -- 813
		{ -- 814
			x = 180, -- 814
			w = 80, -- 814
			h = 64, -- 814
			y = 0, -- 814
			label = "玻璃柜 180–260 · 高 64", -- 814
			decorative = true, -- 814
			id = "museum_case" -- 814
		}, -- 814
		{ -- 815
			x = 540, -- 815
			w = 60, -- 815
			h = 140, -- 815
			y = 0, -- 815
			label = "展墙 540–600 · 高 140", -- 815
			decorative = true -- 815
		}, -- 815
		{ -- 816
			x = 1180, -- 816
			w = 40, -- 816
			h = 160, -- 816
			y = 0, -- 816
			label = "末厅门柱 1180–1220 · 高 160", -- 816
			decorative = true -- 816
		}, -- 816
		{ -- 817
			x = 1300, -- 817
			w = 60, -- 817
			h = 8, -- 817
			y = 120, -- 817
			label = "西窗 1300–1360 · 高 8", -- 817
			decorative = true -- 817
		}, -- 817
		{ -- 818
			x = 1360, -- 818
			w = 40, -- 818
			h = 200, -- 818
			y = 0, -- 818
			label = "馆尾 1360–1400 · 高 200" -- 818
		} -- 818
	}, -- 818
	zones = {{ -- 820
		x0 = 160, -- 821
		x1 = 300, -- 821
		y = 0, -- 821
		h = 16, -- 821
		tint = 1, -- 821
		label = "玻璃柜前" -- 821
	}, { -- 822
		x0 = 860, -- 822
		x1 = 980, -- 822
		y = 0, -- 822
		h = 16, -- 822
		tint = 2, -- 822
		label = "走廊 · 孩子脚步" -- 822
	}, { -- 823
		x0 = 1210, -- 823
		x1 = 1320, -- 823
		y = 0, -- 823
		h = 16, -- 823
		tint = 3, -- 823
		label = "末厅 · 西窗" -- 823
	}}, -- 823
	arch = { -- 825
		x0 = 0, -- 825
		x1 = 0, -- 825
		y = 0, -- 825
		h = 0, -- 825
		label = "" -- 825
	}, -- 825
	stairs = {}, -- 826
	cart = NO_CART, -- 827
	spawns = {{x = 80, y = 0, h = 88, label = "周戍 80 · 展厅入口"}}, -- 828
	marks = {{x = 200, y = 0, kind = 4, label = "玻璃柜 200"}, {x = 900, y = 0, kind = 4, label = "走廊 900"}, {x = 1250, y = 0, kind = 6, label = "末厅 1250"}, {x = 1360, y = 0, kind = 0, label = "出口 1360"}}, -- 829
	dims = {{x0 = 160, x1 = 300, text = "柜 80"}, {x0 = 1180, x1 = 1220, text = "门 40"}}, -- 835
	story = {museum = {cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}} -- 839
} -- 839
--- 男主首场护送战：背着受伤的小满穿过城外巷路。
-- 巷底两名火器手与一名破障手压过来，玩家边观察边完成一次慢时连线换弹，走到巷尾脱身。
____exports.ESCORT1_ROOM = { -- 846
	key = "escort1", -- 847
	originX = 0, -- 848
	name = "城外巷路 · 第一段护送", -- 849
	caption = "背上的小满贴着肩；巷底两名火器手与一名破障手压过来，走到巷尾就算脱身", -- 850
	minX = 0, -- 851
	maxX = 1600, -- 852
	height = 220, -- 853
	depth = LANE_ROAD, -- 854
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 855
	solids = { -- 856
		{ -- 857
			x = 0, -- 857
			w = 50, -- 857
			h = 150, -- 857
			y = 0, -- 857
			label = "巷口背影 0–50", -- 857
			depth = LANE_ROAD, -- 857
			art = "wall" -- 857
		}, -- 857
		{ -- 858
			x = 380, -- 858
			w = 96, -- 858
			h = 44, -- 858
			y = 0, -- 858
			label = "塌墙 380–476 · 高 44", -- 858
			lanes = {"lower", "middle"}, -- 858
			art = "cover_stone", -- 858
			id = "e1_wall" -- 858
		}, -- 858
		{ -- 859
			x = 620, -- 859
			w = 24, -- 859
			h = 50, -- 859
			y = 0, -- 859
			label = "薄木护板 620 · 高 50", -- 859
			lanes = {"upper"}, -- 859
			art = "cover_wood", -- 859
			id = "e1_wood", -- 859
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 859
		}, -- 859
		{ -- 860
			x = 700, -- 860
			w = 40, -- 860
			h = 28, -- 860
			y = 0, -- 860
			label = "倒石 700 · 高 28", -- 860
			lanes = {"lower"}, -- 860
			art = "cover_stone" -- 860
		}, -- 860
		{ -- 861
			x = 980, -- 861
			w = 160, -- 861
			h = 36, -- 861
			y = 0, -- 861
			label = "石台 980–1140 · 高 36（可跳）", -- 861
			lanes = {"lower"}, -- 861
			art = "cover_wood" -- 861
		}, -- 861
		{ -- 862
			x = 1300, -- 862
			w = 40, -- 862
			h = 140, -- 862
			y = 0, -- 862
			label = "巷尾门柱 1300", -- 862
			lanes = {"lower", "upper"}, -- 862
			art = "gate_post" -- 862
		}, -- 862
		{ -- 863
			x = 1560, -- 863
			w = 40, -- 863
			h = 180, -- 863
			y = 0, -- 863
			label = "巷尾断墙 1560–1600 · 高 180", -- 863
			depth = LANE_ROAD, -- 863
			art = "wall" -- 863
		} -- 863
	}, -- 863
	zones = {{ -- 865
		x0 = 560, -- 865
		x1 = 900, -- 865
		y = 0, -- 865
		h = 150, -- 865
		tint = 1, -- 865
		label = "交火 560–900" -- 865
	}}, -- 865
	arch = { -- 866
		x0 = 0, -- 866
		x1 = 0, -- 866
		y = 0, -- 866
		h = 0, -- 866
		label = "" -- 866
	}, -- 866
	stairs = {{ -- 867
		x0 = 1140, -- 867
		x1 = 1300, -- 867
		y0 = 0, -- 867
		y1 = 40, -- 867
		steps = 3, -- 867
		label = "石台斜走 1140–1300", -- 867
		lanes = {"lower", "middle"} -- 867
	}}, -- 867
	cart = NO_CART, -- 868
	spawns = {{ -- 869
		x = 820, -- 870
		y = 0, -- 870
		h = 84, -- 870
		depth = 32, -- 870
		label = "火器手 820 · 中档", -- 870
		kind = "gunner", -- 870
		drop = "ammo" -- 870
	}, { -- 871
		x = 1020, -- 871
		y = 0, -- 871
		h = 84, -- 871
		depth = -28, -- 871
		label = "火器手 1020 · 浅档", -- 871
		kind = "gunner", -- 871
		drop = "ammo" -- 871
	}, { -- 872
		x = 1120, -- 872
		y = 0, -- 872
		h = 84, -- 872
		depth = -28, -- 872
		label = "破障手 1120", -- 872
		kind = "breaker", -- 872
		drop = "wedge" -- 872
	}}, -- 872
	marks = {{x = 200, y = 0, kind = 3, label = "背负起点 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 900, y = 0, kind = 0, label = "交火尽头 900"}, {x = 1500, y = 0, kind = 0, label = "安全出口 1500"}}, -- 874
	dims = {{x0 = 380, x1 = 476, text = "塌墙 96"}, {x0 = 980, x1 = 1140, text = "石台 160"}, {x0 = 1300, x1 = 1600, text = "巷尾 300"}}, -- 880
	campaign = { -- 885
		chapter = "O", -- 885
		act = 1, -- 885
		budget = 240, -- 885
		goal = "reach_exit", -- 885
		exitX = 1500, -- 885
		next = "escort2", -- 885
		checkpoint = 1, -- 885
		reloadPuzzle = true -- 885
	} -- 885
} -- 885
--- 第二段粮棚：从第一段巷尾转进粮棚，高低两条通路各放材料。
-- 上层棚架两枚木纹筹，地面一枚木纹筹与一枚铃纹筹——走齐两条通路才能凑够两种配方。
____exports.ESCORT2_ROOM = { -- 893
	key = "escort2", -- 894
	originX = 0, -- 895
	name = "粮棚 · 第二段取材", -- 896
	caption = "棚架与地面沿途收集：木纹筹两枚、铃纹筹一枚，够在工台二选一", -- 897
	minX = 0, -- 898
	maxX = 1500, -- 899
	height = 220, -- 900
	depth = LANE_ROAD, -- 901
	floors = {{y = 0, x0 = 0, x1 = 1500}}, -- 902
	solids = { -- 903
		{ -- 904
			x = 0, -- 904
			w = 50, -- 904
			h = 160, -- 904
			y = 0, -- 904
			label = "棚口背影 0–50", -- 904
			depth = LANE_ROAD, -- 904
			art = "wall" -- 904
		}, -- 904
		{ -- 905
			x = 300, -- 905
			w = 24, -- 905
			h = 64, -- 905
			y = 0, -- 905
			label = "棚架柱 300", -- 905
			lanes = {"lower"}, -- 905
			art = "cover_wood" -- 905
		}, -- 905
		{ -- 906
			x = 300, -- 906
			w = 600, -- 906
			h = 8, -- 906
			y = 64, -- 906
			label = "棚架梁 300–900 · 高 64", -- 906
			depth = {min = -44, max = -20}, -- 906
			passable = true, -- 906
			art = "cover_wood" -- 906
		}, -- 906
		{ -- 907
			x = 640, -- 907
			w = 60, -- 907
			h = 32, -- 907
			y = 0, -- 907
			label = "倒粮袋 640 · 高 32", -- 907
			lanes = {"lower"}, -- 907
			art = "grain_sack", -- 907
			id = "e2_grain_sacks" -- 907
		}, -- 907
		{ -- 908
			x = 980, -- 908
			w = 140, -- 908
			h = 48, -- 908
			y = 0, -- 908
			label = "粮台 980–1120 · 高 48", -- 908
			lanes = {"lower", "middle"}, -- 908
			art = "cover_wood" -- 908
		}, -- 908
		{ -- 909
			x = 1460, -- 909
			w = 40, -- 909
			h = 180, -- 909
			y = 0, -- 909
			label = "棚尾断墙 1460–1500 · 高 180", -- 909
			depth = LANE_ROAD, -- 909
			art = "wall" -- 909
		} -- 909
	}, -- 909
	zones = {{ -- 911
		x0 = 520, -- 911
		x1 = 900, -- 911
		y = 0, -- 911
		h = 150, -- 911
		tint = 1, -- 911
		label = "取材 520–900" -- 911
	}}, -- 911
	arch = { -- 912
		x0 = 0, -- 912
		x1 = 0, -- 912
		y = 0, -- 912
		h = 0, -- 912
		label = "" -- 912
	}, -- 912
	stairs = {{ -- 913
		x0 = 780, -- 913
		x1 = 900, -- 913
		y0 = 0, -- 913
		y1 = 64, -- 913
		steps = 3, -- 913
		label = "棚架斜梯 780–900", -- 913
		lanes = {"lower", "middle"} -- 913
	}}, -- 913
	cart = NO_CART, -- 914
	spawns = {{ -- 915
		x = 700, -- 916
		y = 0, -- 916
		h = 84, -- 916
		depth = 32, -- 916
		label = "火器手 700 · 中档", -- 916
		kind = "gunner", -- 916
		drop = "ammo" -- 916
	}, { -- 917
		x = 1080, -- 917
		y = 0, -- 917
		h = 84, -- 917
		depth = -28, -- 917
		label = "火器手 1080 · 浅档", -- 917
		kind = "gunner", -- 917
		drop = "ammo" -- 917
	}, { -- 918
		x = 1200, -- 918
		y = 0, -- 918
		h = 84, -- 918
		depth = 24, -- 918
		label = "破障手 1200", -- 918
		kind = "breaker", -- 918
		drop = "wedge" -- 918
	}}, -- 918
	marks = {{x = 200, y = 0, kind = 3, label = "进棚 200"}, {x = 476, y = 0, kind = 3, label = "棚架下 476"}, {x = 900, y = 0, kind = 0, label = "棚架尽头 900"}, {x = 1400, y = 0, kind = 0, label = "粮棚出口 1400"}}, -- 920
	dims = {{x0 = 300, x1 = 900, text = "棚架 600"}, {x0 = 980, x1 = 1120, text = "粮台 140"}}, -- 926
	pickups = {{ -- 930
		id = "e2_wood_a", -- 931
		kind = "wood", -- 931
		x = 380, -- 931
		y = 0, -- 931
		label = "木纹筹 · 棚下" -- 931
	}, { -- 932
		id = "e2_bell", -- 932
		kind = "bell", -- 932
		x = 560, -- 932
		y = 0, -- 932
		label = "铃纹筹 · 粮袋后" -- 932
	}, { -- 933
		id = "e2_wood_b", -- 933
		kind = "wood", -- 933
		x = 820, -- 933
		y = 0, -- 933
		label = "木纹筹 · 棚架后" -- 933
	}}, -- 933
	campaign = { -- 935
		chapter = "O", -- 935
		act = 2, -- 935
		budget = 240, -- 935
		goal = "reach_exit", -- 935
		exitX = 1400, -- 935
		next = "escort3", -- 935
		checkpoint = 1, -- 935
		reloadPuzzle = true -- 935
	} -- 935
} -- 935
--- 第三段安全工台：放下小满，看材料与两张配方，改制、装备、离站再背起。
-- 工台前的薄掩体与两个靶位用于当场试射：灯纹穿掩体、铃纹同时惊起两个声源。
____exports.ESCORT3_ROOM = { -- 942
	key = "escort3", -- 943
	originX = 0, -- 944
	name = "山腰工台 · 第三段改制", -- 945
	caption = "放下小满 → 工台按 E 看配方 → 选一件改制装备 → 试射一枪 → 离站重新背起", -- 946
	minX = 0, -- 947
	maxX = 1200, -- 948
	height = 220, -- 949
	depth = LANE_ROAD, -- 950
	floors = {{y = 0, x0 = 0, x1 = 1200}}, -- 951
	solids = { -- 952
		{ -- 953
			x = 0, -- 953
			w = 50, -- 953
			h = 160, -- 953
			y = 0, -- 953
			label = "工台口背影 0–50", -- 953
			depth = LANE_ROAD, -- 953
			art = "wall" -- 953
		}, -- 953
		{ -- 954
			x = 560, -- 954
			w = 120, -- 954
			h = 44, -- 954
			y = 0, -- 954
			label = "工台 560–680 · 高 44", -- 954
			lanes = {"middle", "upper"}, -- 954
			art = "cover_wood", -- 954
			id = "e3_bench" -- 954
		}, -- 954
		{ -- 955
			x = 720, -- 955
			w = 48, -- 955
			h = 52, -- 955
			y = 0, -- 955
			label = "试射薄掩体 720–768 · 高 52", -- 955
			lanes = {"lower", "middle"}, -- 955
			art = "cover_stone", -- 955
			id = "e3_cover" -- 955
		}, -- 955
		{ -- 956
			x = 1050, -- 956
			w = 40, -- 956
			h = 140, -- 956
			y = 0, -- 956
			label = "出站门柱 1050", -- 956
			lanes = {"lower", "upper"}, -- 956
			art = "gate_post" -- 956
		}, -- 956
		{ -- 957
			x = 1170, -- 957
			w = 30, -- 957
			h = 180, -- 957
			y = 0, -- 957
			label = "出站断墙 1170–1200 · 高 180", -- 957
			depth = LANE_ROAD, -- 957
			art = "wall" -- 957
		} -- 957
	}, -- 957
	zones = {{ -- 959
		x0 = 560, -- 959
		x1 = 960, -- 959
		y = 0, -- 959
		h = 120, -- 959
		tint = 3, -- 959
		label = "工台安全区 560–960" -- 959
	}}, -- 959
	arch = { -- 960
		x0 = 0, -- 960
		x1 = 0, -- 960
		y = 0, -- 960
		h = 0, -- 960
		label = "" -- 960
	}, -- 960
	stairs = {}, -- 961
	cart = NO_CART, -- 962
	spawns = {{ -- 963
		x = 820, -- 964
		y = 0, -- 964
		h = 84, -- 964
		depth = 16, -- 964
		label = "试射靶一 820", -- 964
		kind = "target" -- 964
	}, { -- 965
		x = 940, -- 965
		y = 0, -- 965
		h = 84, -- 965
		depth = -16, -- 965
		label = "试射靶二 940", -- 965
		kind = "target" -- 965
	}}, -- 965
	marks = {{x = 300, y = 0, kind = 0, label = "制前检查点 300"}, {x = 640, y = 0, kind = 3, label = "工台 640"}, {x = 960, y = 0, kind = 0, label = "制后检查点 960"}, {x = 1150, y = 0, kind = 0, label = "出站 1150"}}, -- 967
	dims = {{x0 = 560, x1 = 680, text = "工台 120"}, {x0 = 720, x1 = 768, text = "掩体 48"}}, -- 973
	campaign = { -- 977
		chapter = "O", -- 977
		act = 3, -- 977
		budget = 240, -- 977
		goal = "reach_exit", -- 977
		exitX = 1150, -- 977
		next = "escort4", -- 977
		checkpoint = 1, -- 977
		reloadPuzzle = true -- 977
	} -- 977
} -- 977
--- 第四段山道：边走边换弹的窄道，塌方与追兵逼玩家在换弹与脱身之间选。
____exports.ESCORT4_ROOM = { -- 983
	key = "escort4", -- 984
	originX = 0, -- 985
	name = "山道 · 第四段脱身", -- 986
	caption = "窄道上两个火器手与一个破障手；换弹时世界会慢下来，也可以滚身脱出", -- 987
	minX = 0, -- 988
	maxX = 1400, -- 989
	height = 240, -- 990
	depth = LANE_ROAD, -- 991
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 992
	solids = { -- 993
		{ -- 994
			x = 0, -- 994
			w = 50, -- 994
			h = 170, -- 994
			y = 0, -- 994
			label = "山道口 0–50", -- 994
			depth = LANE_ROAD, -- 994
			art = "wall" -- 994
		}, -- 994
		{ -- 995
			x = 380, -- 995
			w = 80, -- 995
			h = 40, -- 995
			y = 0, -- 995
			label = "塌方 380–460 · 高 40", -- 995
			lanes = {"lower", "middle"}, -- 995
			art = "cover_stone", -- 995
			id = "e4_fall" -- 995
		}, -- 995
		{ -- 996
			x = 680, -- 996
			w = 24, -- 996
			h = 50, -- 996
			y = 0, -- 996
			label = "薄木护板 680 · 高 50", -- 996
			lanes = {"upper"}, -- 996
			art = "cover_wood", -- 996
			id = "e4_wood", -- 996
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 996
		}, -- 996
		{ -- 997
			x = 900, -- 997
			w = 60, -- 997
			h = 36, -- 997
			y = 0, -- 997
			label = "断口 900–960 · 高 36（可跳）", -- 997
			lanes = {"lower", "middle"}, -- 997
			art = "cover_stone" -- 997
		}, -- 997
		{ -- 998
			x = 1120, -- 998
			w = 40, -- 998
			h = 32, -- 998
			y = 0, -- 998
			label = "倒石 1120 · 高 32", -- 998
			lanes = {"lower"}, -- 998
			art = "cover_stone" -- 998
		}, -- 998
		{ -- 999
			x = 1350, -- 999
			w = 50, -- 999
			h = 200, -- 999
			y = 0, -- 999
			label = "山道尾壁 1350–1400 · 高 200", -- 999
			depth = LANE_ROAD, -- 999
			art = "wall" -- 999
		} -- 999
	}, -- 999
	zones = {{ -- 1001
		x0 = 500, -- 1001
		x1 = 900, -- 1001
		y = 0, -- 1001
		h = 160, -- 1001
		tint = 2, -- 1001
		label = "窄道 500–900" -- 1001
	}}, -- 1001
	arch = { -- 1002
		x0 = 0, -- 1002
		x1 = 0, -- 1002
		y = 0, -- 1002
		h = 0, -- 1002
		label = "" -- 1002
	}, -- 1002
	stairs = {}, -- 1003
	cart = NO_CART, -- 1004
	spawns = {{ -- 1005
		x = 620, -- 1006
		y = 0, -- 1006
		h = 84, -- 1006
		depth = 32, -- 1006
		label = "火器手 620 · 中档", -- 1006
		kind = "gunner", -- 1006
		drop = "ammo" -- 1006
	}, { -- 1007
		x = 840, -- 1007
		y = 0, -- 1007
		h = 84, -- 1007
		depth = -28, -- 1007
		label = "火器手 840 · 浅档", -- 1007
		kind = "gunner", -- 1007
		drop = "ammo" -- 1007
	}, { -- 1008
		x = 1060, -- 1008
		y = 0, -- 1008
		h = 84, -- 1008
		depth = 24, -- 1008
		label = "破障手 1060", -- 1008
		kind = "breaker", -- 1008
		drop = "wedge" -- 1008
	}}, -- 1008
	marks = {{x = 200, y = 0, kind = 3, label = "进山道 200"}, {x = 476, y = 0, kind = 3, label = "塌方后 476"}, {x = 960, y = 0, kind = 0, label = "断口 960"}, {x = 1300, y = 0, kind = 0, label = "山道出口 1300"}}, -- 1010
	dims = {{x0 = 380, x1 = 460, text = "塌方 80"}, {x0 = 900, x1 = 960, text = "断口 60"}}, -- 1016
	campaign = { -- 1020
		chapter = "O", -- 1020
		act = 4, -- 1020
		budget = 240, -- 1020
		goal = "reach_exit", -- 1020
		exitX = 1300, -- 1020
		next = "escort5", -- 1020
		checkpoint = 1, -- 1020
		reloadPuzzle = true -- 1020
	} -- 1020
} -- 1020
--- 第五段山道：带着自己改制的武器走到塔门；出口直接接北塔。
____exports.ESCORT5_ROOM = { -- 1026
	key = "escort5", -- 1027
	originX = 0, -- 1028
	name = "塔前山道 · 第五段", -- 1029
	caption = "最后一段：带自己的武器走到塔门，走到 1320 就进北塔", -- 1030
	minX = 0, -- 1031
	maxX = 1400, -- 1032
	height = 240, -- 1033
	depth = LANE_ROAD, -- 1034
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1035
	solids = { -- 1036
		{ -- 1037
			x = 0, -- 1037
			w = 50, -- 1037
			h = 170, -- 1037
			y = 0, -- 1037
			label = "山道口 0–50", -- 1037
			depth = LANE_ROAD, -- 1037
			art = "wall" -- 1037
		}, -- 1037
		{ -- 1038
			x = 320, -- 1038
			w = 96, -- 1038
			h = 44, -- 1038
			y = 0, -- 1038
			label = "石阶塌墙 320–416 · 高 44", -- 1038
			lanes = {"lower", "middle"}, -- 1038
			art = "cover_stone", -- 1038
			id = "e5_wall" -- 1038
		}, -- 1038
		{ -- 1039
			x = 700, -- 1039
			w = 160, -- 1039
			h = 36, -- 1039
			y = 0, -- 1039
			label = "石台 700–860 · 高 36（可跳）", -- 1039
			lanes = {"lower"}, -- 1039
			art = "cover_wood" -- 1039
		}, -- 1039
		{ -- 1040
			x = 1050, -- 1040
			w = 40, -- 1040
			h = 140, -- 1040
			y = 0, -- 1040
			label = "塔前门柱 1050", -- 1040
			lanes = {"lower", "upper"}, -- 1040
			art = "gate_post" -- 1040
		}, -- 1040
		{ -- 1041
			x = 1370, -- 1041
			w = 30, -- 1041
			h = 200, -- 1041
			y = 0, -- 1041
			label = "塔前壁 1370–1400 · 高 200", -- 1041
			depth = LANE_ROAD, -- 1041
			art = "wall" -- 1041
		} -- 1041
	}, -- 1041
	zones = {{ -- 1043
		x0 = 600, -- 1043
		x1 = 960, -- 1043
		y = 0, -- 1043
		h = 160, -- 1043
		tint = 4, -- 1043
		label = "塔前 600–960" -- 1043
	}}, -- 1043
	arch = { -- 1044
		x0 = 0, -- 1044
		x1 = 0, -- 1044
		y = 0, -- 1044
		h = 0, -- 1044
		label = "" -- 1044
	}, -- 1044
	stairs = {{ -- 1045
		x0 = 860, -- 1045
		x1 = 980, -- 1045
		y0 = 0, -- 1045
		y1 = 40, -- 1045
		steps = 3, -- 1045
		label = "石台斜走 860–980", -- 1045
		lanes = {"lower", "middle"} -- 1045
	}}, -- 1045
	cart = NO_CART, -- 1046
	spawns = {{ -- 1047
		x = 560, -- 1048
		y = 0, -- 1048
		h = 84, -- 1048
		depth = 32, -- 1048
		label = "火器手 560 · 中档", -- 1048
		kind = "gunner", -- 1048
		drop = "ammo" -- 1048
	}, { -- 1049
		x = 780, -- 1049
		y = 0, -- 1049
		h = 84, -- 1049
		depth = -28, -- 1049
		label = "火器手 780 · 浅档", -- 1049
		kind = "gunner", -- 1049
		drop = "ammo" -- 1049
	}, { -- 1050
		x = 980, -- 1050
		y = 0, -- 1050
		h = 84, -- 1050
		depth = 24, -- 1050
		label = "持盾手 980", -- 1050
		kind = "shield", -- 1050
		drop = "shield" -- 1050
	}}, -- 1050
	marks = {{x = 200, y = 0, kind = 3, label = "进塔前 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 960, y = 0, kind = 0, label = "塔前 960"}, {x = 1320, y = 0, kind = 0, label = "塔门 1320"}}, -- 1052
	dims = {{x0 = 320, x1 = 416, text = "塌墙 96"}, {x0 = 700, x1 = 860, text = "石台 160"}}, -- 1058
	campaign = { -- 1062
		chapter = "O", -- 1062
		act = 5, -- 1062
		budget = 240, -- 1062
		goal = "reach_exit", -- 1062
		exitX = 1320, -- 1062
		next = "tower", -- 1062
		checkpoint = 1, -- 1062
		reloadPuzzle = true -- 1062
	} -- 1062
} -- 1062
--- 男主线五段护送（escort1 / escort2 / escort4 / escort5）的种子驱动遭遇变体池：
-- - 变体 0 与房间默认 spawns 完全一致（兼容基准回放与调试夹具）；
-- - 变体 1 / 变体 2 在正式与章节男主线按 (seed, attempt, roomKey) 确定性切换敌兵编组与掉落，
--   让每轮护送与倒地重开具备真正的局内战术变化。
____exports.ESCORT_VARIANTS = {escort1 = {____exports.ESCORT1_ROOM.spawns, {{ -- 1071
	x = 760, -- 1075
	y = 0, -- 1075
	h = 84, -- 1075
	depth = 28, -- 1075
	label = "火器手 760 · 上档", -- 1075
	kind = "gunner", -- 1075
	drop = "ammo" -- 1075
}, { -- 1076
	x = 940, -- 1076
	y = 0, -- 1076
	h = 84, -- 1076
	depth = 0, -- 1076
	label = "破障手 940 · 中档", -- 1076
	kind = "breaker", -- 1076
	drop = "wedge" -- 1076
}, { -- 1077
	x = 1140, -- 1077
	y = 0, -- 1077
	h = 84, -- 1077
	depth = -24, -- 1077
	label = "火器手 1140 · 浅档", -- 1077
	kind = "gunner", -- 1077
	drop = "ammo" -- 1077
}, { -- 1078
	x = 1260, -- 1078
	y = 0, -- 1078
	h = 84, -- 1078
	depth = 24, -- 1078
	label = "破障手 1260 · 上档", -- 1078
	kind = "breaker", -- 1078
	drop = "wedge" -- 1078
}}, {{ -- 1080
	x = 800, -- 1081
	y = 0, -- 1081
	h = 84, -- 1081
	depth = 0, -- 1081
	label = "持盾手 800 · 中档", -- 1081
	kind = "shield", -- 1081
	drop = "shield" -- 1081
}, { -- 1082
	x = 1020, -- 1082
	y = 0, -- 1082
	h = 84, -- 1082
	depth = 32, -- 1082
	label = "火器手 1020 · 上档", -- 1082
	kind = "gunner", -- 1082
	drop = "ammo" -- 1082
}, { -- 1083
	x = 1180, -- 1083
	y = 0, -- 1083
	h = 84, -- 1083
	depth = -28, -- 1083
	label = "火器手 1180 · 浅档", -- 1083
	kind = "gunner", -- 1083
	drop = "ammo" -- 1083
}}}, escort2 = {____exports.ESCORT2_ROOM.spawns, {{ -- 1086
	x = 680, -- 1089
	y = 0, -- 1089
	h = 84, -- 1089
	depth = -24, -- 1089
	label = "破障手 680 · 浅档", -- 1089
	kind = "breaker", -- 1089
	drop = "wedge" -- 1089
}, { -- 1090
	x = 920, -- 1090
	y = 0, -- 1090
	h = 84, -- 1090
	depth = 32, -- 1090
	label = "火器手 920 · 上档", -- 1090
	kind = "gunner", -- 1090
	drop = "ammo" -- 1090
}, { -- 1091
	x = 1140, -- 1091
	y = 0, -- 1091
	h = 84, -- 1091
	depth = 20, -- 1091
	label = "破障手 1140 · 上档", -- 1091
	kind = "breaker", -- 1091
	drop = "wedge" -- 1091
}, { -- 1092
	x = 1260, -- 1092
	y = 0, -- 1092
	h = 84, -- 1092
	depth = -20, -- 1092
	label = "火器手 1260 · 浅档", -- 1092
	kind = "gunner", -- 1092
	drop = "ammo" -- 1092
}}, {{ -- 1094
	x = 640, -- 1095
	y = 0, -- 1095
	h = 84, -- 1095
	depth = 32, -- 1095
	label = "火器手 640 · 上档", -- 1095
	kind = "gunner", -- 1095
	drop = "ammo" -- 1095
}, { -- 1096
	x = 880, -- 1096
	y = 0, -- 1096
	h = 84, -- 1096
	depth = 0, -- 1096
	label = "持盾手 880 · 中档", -- 1096
	kind = "shield", -- 1096
	drop = "shield" -- 1096
}, { -- 1097
	x = 1140, -- 1097
	y = 0, -- 1097
	h = 84, -- 1097
	depth = -28, -- 1097
	label = "火器手 1140 · 浅档", -- 1097
	kind = "gunner", -- 1097
	drop = "ammo" -- 1097
}}}, escort4 = {____exports.ESCORT4_ROOM.spawns, {{ -- 1100
	x = 580, -- 1103
	y = 0, -- 1103
	h = 84, -- 1103
	depth = -24, -- 1103
	label = "火器手 580 · 浅档", -- 1103
	kind = "gunner", -- 1103
	drop = "ammo" -- 1103
}, { -- 1104
	x = 780, -- 1104
	y = 0, -- 1104
	h = 84, -- 1104
	depth = 16, -- 1104
	label = "破障手 780 · 中档", -- 1104
	kind = "breaker", -- 1104
	drop = "wedge" -- 1104
}, { -- 1105
	x = 980, -- 1105
	y = 0, -- 1105
	h = 84, -- 1105
	depth = -16, -- 1105
	label = "持盾手 980 · 浅档", -- 1105
	kind = "shield", -- 1105
	drop = "shield" -- 1105
}, { -- 1106
	x = 1140, -- 1106
	y = 0, -- 1106
	h = 84, -- 1106
	depth = 28, -- 1106
	label = "火器手 1140 · 上档", -- 1106
	kind = "gunner", -- 1106
	drop = "ammo" -- 1106
}}, {{ -- 1108
	x = 640, -- 1109
	y = 0, -- 1109
	h = 84, -- 1109
	depth = 16, -- 1109
	label = "持盾手 640 · 中档", -- 1109
	kind = "shield", -- 1109
	drop = "shield" -- 1109
}, { -- 1110
	x = 820, -- 1110
	y = 0, -- 1110
	h = 84, -- 1110
	depth = -28, -- 1110
	label = "火器手 820 · 浅档", -- 1110
	kind = "gunner", -- 1110
	drop = "ammo" -- 1110
}, { -- 1111
	x = 1020, -- 1111
	y = 0, -- 1111
	h = 84, -- 1111
	depth = 0, -- 1111
	label = "破障手 1020 · 中档", -- 1111
	kind = "breaker", -- 1111
	drop = "wedge" -- 1111
}, { -- 1112
	x = 1180, -- 1112
	y = 0, -- 1112
	h = 84, -- 1112
	depth = 28, -- 1112
	label = "火器手 1180 · 上档", -- 1112
	kind = "gunner", -- 1112
	drop = "ammo" -- 1112
}}}, escort5 = {____exports.ESCORT5_ROOM.spawns, {{ -- 1115
	x = 520, -- 1118
	y = 0, -- 1118
	h = 84, -- 1118
	depth = -24, -- 1118
	label = "火器手 520 · 浅档", -- 1118
	kind = "gunner", -- 1118
	drop = "ammo" -- 1118
}, { -- 1119
	x = 740, -- 1119
	y = 0, -- 1119
	h = 84, -- 1119
	depth = 16, -- 1119
	label = "持盾手 740 · 中档", -- 1119
	kind = "shield", -- 1119
	drop = "shield" -- 1119
}, { -- 1120
	x = 920, -- 1120
	y = 0, -- 1120
	h = 84, -- 1120
	depth = -20, -- 1120
	label = "破障手 920 · 浅档", -- 1120
	kind = "breaker", -- 1120
	drop = "wedge" -- 1120
}, { -- 1121
	x = 1100, -- 1121
	y = 0, -- 1121
	h = 84, -- 1121
	depth = 28, -- 1121
	label = "火器手 1100 · 上档", -- 1121
	kind = "gunner", -- 1121
	drop = "ammo" -- 1121
}}, {{ -- 1123
	x = 580, -- 1124
	y = 0, -- 1124
	h = 84, -- 1124
	depth = 0, -- 1124
	label = "持盾手 580 · 中档", -- 1124
	kind = "shield", -- 1124
	drop = "shield" -- 1124
}, { -- 1125
	x = 760, -- 1125
	y = 0, -- 1125
	h = 84, -- 1125
	depth = 32, -- 1125
	label = "火器手 760 · 上档", -- 1125
	kind = "gunner", -- 1125
	drop = "ammo" -- 1125
}, { -- 1126
	x = 940, -- 1126
	y = 0, -- 1126
	h = 84, -- 1126
	depth = -28, -- 1126
	label = "火器手 940 · 浅档", -- 1126
	kind = "gunner", -- 1126
	drop = "ammo" -- 1126
}, { -- 1127
	x = 1100, -- 1127
	y = 0, -- 1127
	h = 84, -- 1127
	depth = 16, -- 1127
	label = "持盾手 1100 · 中档", -- 1127
	kind = "shield", -- 1127
	drop = "shield" -- 1127
}}}} -- 1127
--- S1 十字街：同一个街口先教单方向火器，再让破障手从街角压近。
-- 外檐线与布行线都从这里的出口分叉；井背是退回点，窗台是可选的翻窗捷径。
____exports.S1_CROSSROAD = { -- 1136
	key = "s1-crossroad", -- 1137
	name = "S1 · 十字街", -- 1138
	caption = "井背 → 摊后窄道 → 观察转角 → 街角压近者。薄木挡与窗台分别通向 S2 的两条线。", -- 1139
	originX = 0, -- 1140
	minX = 0, -- 1141
	maxX = 1600, -- 1142
	height = 220, -- 1143
	depth = LANE_ROAD, -- 1144
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 1145
	solids = { -- 1146
		{ -- 1147
			x = 180, -- 1147
			w = 88, -- 1147
			h = 56, -- 1147
			y = 0, -- 1147
			label = "井背 180–268 · 高 56", -- 1147
			lanes = {"lower"}, -- 1147
			art = "cover_stone", -- 1147
			id = "s1_well" -- 1147
		}, -- 1147
		{ -- 1148
			x = 360, -- 1148
			w = 160, -- 1148
			h = 44, -- 1148
			y = 0, -- 1148
			label = "摊后柜台 360–520 · 高 44", -- 1148
			lanes = {"lower", "middle"}, -- 1148
			art = "cover_wood" -- 1148
		}, -- 1148
		{ -- 1149
			x = 620, -- 1149
			w = 44, -- 1149
			h = 24, -- 1149
			y = 0, -- 1149
			label = "观察转角石基 620–664 · 高 24", -- 1149
			lanes = {"lower"}, -- 1149
			art = "cover_stone" -- 1149
		}, -- 1149
		{ -- 1150
			x = 1130, -- 1150
			w = 20, -- 1150
			h = 120, -- 1150
			y = 0, -- 1150
			label = "窗柱左", -- 1150
			lanes = {"upper"}, -- 1150
			art = "wall" -- 1150
		}, -- 1150
		{ -- 1151
			x = 1150, -- 1151
			w = 80, -- 1151
			h = 44, -- 1151
			y = 0, -- 1151
			label = "窗台 1150–1230 · 高 44", -- 1151
			lanes = {"upper"}, -- 1151
			art = "cover_wood" -- 1151
		}, -- 1151
		{ -- 1152
			x = 1230, -- 1152
			w = 20, -- 1152
			h = 120, -- 1152
			y = 0, -- 1152
			label = "窗柱右", -- 1152
			lanes = {"upper"}, -- 1152
			art = "wall" -- 1152
		}, -- 1152
		{ -- 1153
			x = 1460, -- 1153
			w = 40, -- 1153
			h = 140, -- 1153
			y = 0, -- 1153
			label = "街尾门柱", -- 1153
			lanes = {"lower", "upper"}, -- 1153
			art = "gate_post" -- 1153
		} -- 1153
	}, -- 1153
	zones = {{ -- 1155
		x0 = 700, -- 1155
		x1 = 960, -- 1155
		y = 0, -- 1155
		h = 150, -- 1155
		tint = 1, -- 1155
		label = "街角交火 700–960" -- 1155
	}}, -- 1155
	arch = { -- 1156
		x0 = 0, -- 1156
		x1 = 0, -- 1156
		y = 0, -- 1156
		h = 0, -- 1156
		label = "" -- 1156
	}, -- 1156
	stairs = {{ -- 1157
		x0 = 900, -- 1157
		x1 = 1040, -- 1157
		y0 = 0, -- 1157
		y1 = 40, -- 1157
		steps = 4, -- 1157
		label = "石基斜走 900–1040 · 高 40", -- 1157
		lanes = {"lower", "middle"} -- 1157
	}}, -- 1157
	cart = NO_CART, -- 1158
	spawns = {{ -- 1159
		x = 760, -- 1160
		y = 0, -- 1160
		h = 84, -- 1160
		depth = 32, -- 1160
		label = "单方向火器手 760", -- 1160
		kind = "gunner", -- 1160
		drop = "ammo" -- 1160
	}, { -- 1161
		x = 880, -- 1161
		y = 0, -- 1161
		h = 84, -- 1161
		label = "街角压近者 880", -- 1161
		kind = "breaker", -- 1161
		drop = "wedge" -- 1161
	}}, -- 1161
	marks = {{x = 220, y = 0, kind = 1, label = "井背安全点 220"}, {x = 640, y = 0, kind = 0, label = "观察转角 640"}, {x = 1190, y = 0, kind = 0, label = "窗台捷径 1190"}, {x = 1500, y = 0, kind = 0, label = "出口 1500"}}, -- 1163
	dims = {{x0 = 180, x1 = 268, text = "井 88"}, {x0 = 360, x1 = 520, text = "柜台 160"}, {x0 = 900, x1 = 1040, text = "石基 140"}}, -- 1169
	companion = {waitX = 220, waitDepth = -32, joinX = 900}, -- 1174
	campaign = { -- 1175
		chapter = "S", -- 1175
		act = 1, -- 1175
		budget = 210, -- 1175
		goal = "reach_exit", -- 1175
		next = "s2-drygoods", -- 1175
		exitX = 1500, -- 1175
		checkpoint = 1 -- 1175
	} -- 1175
} -- 1175
--- S2 布行与外檐：近檐柱下短跨、可碎摊挡与转角装卸面是一条线；
-- 从染布架侧面进布行、绕柜到窗板背后放板、后仓折回是另一条线。两条线同通牌楼。
____exports.S2_DRYGOODS = { -- 1182
	key = "s2-drygoods", -- 1183
	name = "S2 · 布行与外檐", -- 1184
	caption = "近檐：檐柱短跨、薄木摊挡、装卸面。远帘：染布架入内、绕柜、放窗板、后仓折回。两路同通牌楼。", -- 1185
	originX = 1600, -- 1186
	minX = 0, -- 1187
	maxX = 1800, -- 1188
	height = 230, -- 1189
	depth = LANE_ROAD, -- 1190
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1191
	pickups = {{ -- 1192
		id = "s2_scrap_1", -- 1193
		kind = "scrap", -- 1193
		x = 520, -- 1193
		y = 0, -- 1193
		depth = 0, -- 1193
		label = "废木料 · 薄木摊挡脚下" -- 1193
	}, { -- 1194
		id = "s2_scrap_2", -- 1194
		kind = "scrap", -- 1194
		x = 760, -- 1194
		y = 0, -- 1194
		depth = 0, -- 1194
		label = "废木料 · 装卸面旁" -- 1194
	}}, -- 1194
	solids = { -- 1196
		{ -- 1197
			x = 100, -- 1197
			w = 24, -- 1197
			h = 130, -- 1197
			y = 0, -- 1197
			label = "檐柱 100", -- 1197
			lanes = {"middle"}, -- 1197
			art = "cover_wood" -- 1197
		}, -- 1197
		{ -- 1198
			x = 240, -- 1198
			w = 24, -- 1198
			h = 130, -- 1198
			y = 0, -- 1198
			label = "檐柱 240", -- 1198
			lanes = {"middle"}, -- 1198
			art = "cover_wood" -- 1198
		}, -- 1198
		{ -- 1199
			x = 460, -- 1200
			w = 100, -- 1200
			h = 48, -- 1200
			y = 0, -- 1200
			label = "薄木摊挡 460–560 · 高 48", -- 1200
			lanes = {"middle", "upper"}, -- 1200
			art = "thin_wood", -- 1201
			id = "s2_wood", -- 1201
			breakable = {kind = "thin_wood", hp = 2, wedgeHp = 1} -- 1201
		}, -- 1201
		{ -- 1203
			x = 560, -- 1203
			w = 36, -- 1203
			h = 130, -- 1203
			y = 0, -- 1203
			label = "永久石柱 560–596", -- 1203
			lanes = {"upper"}, -- 1203
			art = "cover_stone" -- 1203
		}, -- 1203
		{ -- 1204
			x = 700, -- 1204
			w = 120, -- 1204
			h = 32, -- 1204
			y = 0, -- 1204
			label = "转角装卸面 700–820 · 高 32", -- 1204
			lanes = {"middle"}, -- 1204
			art = "cover_stone" -- 1204
		}, -- 1204
		{ -- 1205
			x = 340, -- 1205
			w = 120, -- 1205
			h = 44, -- 1205
			y = 0, -- 1205
			label = "布行柜台 340–460 · 高 44", -- 1205
			lanes = {"upper"}, -- 1205
			art = "cover_wood" -- 1205
		}, -- 1205
		{ -- 1206
			x = 600, -- 1207
			w = 80, -- 1207
			h = 72, -- 1207
			y = 0, -- 1207
			label = "窗板背后 600–680", -- 1207
			lanes = {"upper"}, -- 1207
			art = "board", -- 1208
			id = "s2_board", -- 1208
			interact = {kind = "open_board", reach = 46} -- 1208
		}, -- 1208
		{ -- 1210
			x = 600, -- 1211
			w = 80, -- 1211
			h = 40, -- 1211
			y = 0, -- 1211
			label = "放下的窗板 600–680", -- 1211
			lanes = {"lower"}, -- 1211
			art = "board", -- 1212
			id = "s2_board_cover", -- 1212
			soft = true, -- 1212
			hidden = true -- 1212
		}, -- 1212
		{ -- 1214
			x = 1560, -- 1214
			w = 30, -- 1214
			h = 150, -- 1214
			y = 0, -- 1214
			label = "牌楼左柱", -- 1214
			lanes = {"lower", "upper"}, -- 1214
			art = "gate_post" -- 1214
		}, -- 1214
		{ -- 1215
			x = 1700, -- 1215
			w = 30, -- 1215
			h = 150, -- 1215
			y = 0, -- 1215
			label = "牌楼右柱", -- 1215
			lanes = {"lower", "upper"}, -- 1215
			art = "gate_post" -- 1215
		} -- 1215
	}, -- 1215
	zones = {{ -- 1217
		x0 = 640, -- 1217
		x1 = 1300, -- 1217
		y = 0, -- 1217
		h = 150, -- 1217
		tint = 1, -- 1217
		label = "转角装卸面交火 700–1200" -- 1217
	}}, -- 1217
	arch = { -- 1218
		x0 = 0, -- 1218
		x1 = 0, -- 1218
		y = 0, -- 1218
		h = 0, -- 1218
		label = "" -- 1218
	}, -- 1218
	stairs = {}, -- 1219
	cart = NO_CART, -- 1220
	spawns = {{ -- 1221
		x = 940, -- 1222
		y = 0, -- 1222
		h = 84, -- 1222
		depth = 0, -- 1222
		label = "持盾手 940", -- 1222
		kind = "shield", -- 1222
		shieldHp = 2, -- 1222
		drop = "shield" -- 1222
	}, { -- 1223
		x = 1060, -- 1223
		y = 0, -- 1223
		h = 84, -- 1223
		depth = 32, -- 1223
		label = "远侧火器手 1060", -- 1223
		kind = "gunner", -- 1223
		drop = "ammo" -- 1223
	}, { -- 1224
		x = 1140, -- 1224
		y = 0, -- 1224
		h = 84, -- 1224
		depth = 0, -- 1224
		label = "破障手 1140", -- 1224
		kind = "breaker", -- 1224
		drop = "wedge" -- 1224
	}}, -- 1224
	marks = {{x = 640, y = 0, kind = 1, label = "窗板后等待位 640"}, {x = 900, y = 0, kind = 0, label = "后仓汇合口 900"}, {x = 1740, y = 0, kind = 0, label = "牌楼出口 1740"}}, -- 1226
	dims = {{x0 = 100, x1 = 124, text = "檐柱 24"}, {x0 = 460, x1 = 560, text = "摊挡 100"}, {x0 = 700, x1 = 820, text = "装卸面 120"}}, -- 1231
	companion = {waitX = 640, waitDepth = 32, joinX = 900, followAfter = "open_board"}, -- 1236
	campaign = { -- 1237
		chapter = "S", -- 1237
		act = 2, -- 1237
		budget = 390, -- 1237
		goal = "reach_exit", -- 1237
		next = "s3-archway", -- 1237
		exitX = 1740, -- 1237
		checkpoint = 2 -- 1237
	} -- 1237
} -- 1237
--- S3 牌楼后巷：外檐线从低处进、布行线从高处进，两条入口在墙脚汇合。
-- 装卸坡可先上去看同一堆粮袋的敌位，再退半层接小满；也可以沿墙脚直接绕。
____exports.S3_ARCHWAY = { -- 1244
	key = "s3-archway", -- 1245
	name = "S3 · 牌楼后巷", -- 1246
	caption = "两高度入口看同一粮袋。登装卸坡看敌位再退半层接人，或沿墙脚绕走；候检门前两人停。", -- 1247
	originX = 3400, -- 1248
	minX = 0, -- 1249
	maxX = 1400, -- 1250
	height = 230, -- 1251
	depth = LANE_ROAD, -- 1252
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1253
	solids = { -- 1254
		{ -- 1255
			x = 0, -- 1255
			w = 180, -- 1255
			h = 32, -- 1255
			y = 0, -- 1255
			label = "高处进口台 0–180 · 高 32", -- 1255
			lanes = {"upper"}, -- 1255
			art = "cover_stone" -- 1255
		}, -- 1255
		{ -- 1256
			x = 380, -- 1256
			w = 140, -- 1256
			h = 64, -- 1256
			y = 0, -- 1256
			label = "装卸石台 380–520 · 高 64", -- 1256
			lanes = {"upper"}, -- 1256
			art = "cover_stone" -- 1256
		}, -- 1256
		{ -- 1257
			x = 560, -- 1257
			w = 160, -- 1257
			h = 48, -- 1257
			y = 0, -- 1257
			label = "粮袋堆 560–720 · 高 48", -- 1257
			lanes = {"lower", "middle"}, -- 1257
			art = "grain_sack" -- 1257
		}, -- 1257
		{ -- 1258
			x = 1260, -- 1258
			w = 30, -- 1258
			h = 140, -- 1258
			y = 0, -- 1258
			label = "候检门左柱", -- 1258
			lanes = {"lower", "upper"}, -- 1258
			art = "gate_post" -- 1258
		}, -- 1258
		{ -- 1259
			x = 1330, -- 1259
			w = 30, -- 1259
			h = 140, -- 1259
			y = 0, -- 1259
			label = "候检门右柱", -- 1259
			lanes = {"lower", "upper"}, -- 1259
			art = "gate_post" -- 1259
		} -- 1259
	}, -- 1259
	zones = {{ -- 1261
		x0 = 780, -- 1261
		x1 = 1060, -- 1261
		y = 0, -- 1261
		h = 150, -- 1261
		tint = 1, -- 1261
		label = "后巷交火 780–1060" -- 1261
	}}, -- 1261
	arch = { -- 1262
		x0 = 0, -- 1262
		x1 = 0, -- 1262
		y = 0, -- 1262
		h = 0, -- 1262
		label = "" -- 1262
	}, -- 1262
	stairs = {{ -- 1263
		x0 = 140, -- 1264
		x1 = 200, -- 1264
		y0 = 0, -- 1264
		y1 = 32, -- 1264
		steps = 3, -- 1264
		label = "进口台阶", -- 1264
		lanes = {"upper"} -- 1264
	}, { -- 1265
		x0 = 260, -- 1265
		x1 = 380, -- 1265
		y0 = 0, -- 1265
		y1 = 64, -- 1265
		steps = 4, -- 1265
		label = "装卸坡 260–380 · 高 64", -- 1265
		lanes = {"upper"} -- 1265
	}}, -- 1265
	cart = NO_CART, -- 1267
	spawns = {{ -- 1268
		x = 860, -- 1269
		y = 0, -- 1269
		h = 84, -- 1269
		depth = 32, -- 1269
		label = "高处火器手 860", -- 1269
		kind = "gunner", -- 1269
		drop = "ammo" -- 1269
	}, { -- 1270
		x = 980, -- 1270
		y = 0, -- 1270
		h = 84, -- 1270
		depth = 0, -- 1270
		label = "墙脚火器手 980", -- 1270
		kind = "gunner", -- 1270
		drop = "ammo" -- 1270
	}}, -- 1270
	marks = {{x = 440, y = 0, kind = 0, label = "装卸坡观察位 440"}, {x = 620, y = 0, kind = 1, label = "粮袋后安全点 620"}, {x = 1300, y = 0, kind = 0, label = "候检门前 1300"}}, -- 1272
	dims = {{x0 = 260, x1 = 380, text = "装卸坡 120"}, {x0 = 560, x1 = 720, text = "粮袋 160"}}, -- 1277
	companion = {waitX = 620, waitDepth = 0, joinX = 1240}, -- 1278
	campaign = { -- 1279
		chapter = "S", -- 1279
		act = 3, -- 1279
		budget = 180, -- 1279
		goal = "reach_exit", -- 1279
		next = "c1-yard", -- 1279
		exitX = 1320, -- 1279
		checkpoint = 3 -- 1279
	} -- 1279
} -- 1279
--- C1 候检院：侧门横闩在门背，粮棚可见但被队栏、查验台与棚柱交错挡住。
-- 绕缺口进栏，截断压近者或穿查验台后到棚口；正面看门，转到背面才抬得动闩。
____exports.C1_YARD = { -- 1286
	key = "c1-yard", -- 1287
	name = "C1 · 候检院", -- 1288
	caption = "队栏与查验台把粮棚切成几段。绕缺口进栏，压近者会截断通路；侧门横闩要转到门背才抬得动。", -- 1289
	originX = 4800, -- 1290
	minX = 0, -- 1291
	maxX = 1900, -- 1292
	height = 240, -- 1293
	depth = LANE_ROAD, -- 1294
	floors = {{y = 0, x0 = 0, x1 = 1900}}, -- 1295
	solids = { -- 1296
		{ -- 1297
			x = 280, -- 1297
			w = 340, -- 1297
			h = 28, -- 1297
			y = 0, -- 1297
			label = "候检队栏 280–620 · 高 28", -- 1297
			lanes = {"lower", "middle"}, -- 1297
			art = "fence" -- 1297
		}, -- 1297
		{ -- 1298
			x = 820, -- 1298
			w = 180, -- 1298
			h = 44, -- 1298
			y = 0, -- 1298
			label = "查验台 820–1000 · 高 44", -- 1298
			lanes = {"lower", "middle"}, -- 1298
			art = "cover_wood" -- 1298
		}, -- 1298
		{ -- 1299
			x = 1100, -- 1299
			w = 40, -- 1299
			h = 150, -- 1299
			y = 0, -- 1299
			label = "棚柱 1100–1140", -- 1299
			lanes = {"lower", "middle"}, -- 1299
			art = "cover_wood" -- 1299
		}, -- 1299
		{ -- 1300
			x = 1240, -- 1300
			w = 40, -- 1300
			h = 150, -- 1300
			y = 0, -- 1300
			label = "棚柱 1240–1280", -- 1300
			lanes = {"lower", "middle"}, -- 1300
			art = "cover_wood" -- 1300
		}, -- 1300
		{ -- 1301
			x = 1600, -- 1301
			w = 160, -- 1301
			h = 48, -- 1301
			y = 0, -- 1301
			label = "粮棚袋堆 1600–1760 · 高 48", -- 1301
			lanes = {"lower", "middle"}, -- 1301
			art = "grain_sack" -- 1301
		}, -- 1301
		{ -- 1302
			x = 1780, -- 1302
			w = 50, -- 1302
			h = 150, -- 1302
			y = 0, -- 1302
			label = "侧门 1780–1830", -- 1302
			depth = LANE_ROAD, -- 1302
			art = "wall", -- 1302
			id = "c1_door" -- 1302
		}, -- 1302
		{ -- 1303
			x = 1755, -- 1304
			w = 30, -- 1304
			h = 24, -- 1304
			y = 40, -- 1304
			label = "侧门横闩（门框上侧）", -- 1304
			lanes = {"upper"}, -- 1304
			art = "latch", -- 1305
			id = "c1_latch", -- 1305
			interact = {kind = "raise_latch", reach = 56} -- 1305
		} -- 1305
	}, -- 1305
	zones = {{ -- 1308
		x0 = 760, -- 1308
		x1 = 1080, -- 1308
		y = 0, -- 1308
		h = 150, -- 1308
		tint = 1, -- 1308
		label = "查验台截断 820–1000" -- 1308
	}}, -- 1308
	arch = { -- 1309
		x0 = 0, -- 1309
		x1 = 0, -- 1309
		y = 0, -- 1309
		h = 0, -- 1309
		label = "" -- 1309
	}, -- 1309
	stairs = {}, -- 1310
	cart = NO_CART, -- 1311
	spawns = {{ -- 1312
		x = 900, -- 1313
		y = 0, -- 1313
		h = 84, -- 1313
		depth = 0, -- 1313
		label = "截断压近者 900", -- 1313
		kind = "breaker", -- 1313
		drop = "wedge" -- 1313
	}, { -- 1314
		x = 1200, -- 1314
		y = 0, -- 1314
		h = 84, -- 1314
		depth = 32, -- 1314
		label = "棚柱后火器手 1200", -- 1314
		kind = "gunner", -- 1314
		drop = "ammo" -- 1314
	}}, -- 1314
	marks = {{x = 1000, y = 0, kind = 1, label = "查验台后等待位 1000"}, {x = 1700, y = 0, kind = 0, label = "侧门正面 1700"}, {x = 1860, y = 0, kind = 0, label = "门背出口 1860"}}, -- 1316
	dims = {{x0 = 820, x1 = 1000, text = "查验台 180"}, {x0 = 1780, x1 = 1830, text = "侧门 50"}}, -- 1321
	companion = {waitX = 1000, waitDepth = 0, joinX = 1700, followAfter = "raise_latch"}, -- 1322
	campaign = { -- 1323
		chapter = "C", -- 1323
		act = 1, -- 1323
		budget = 270, -- 1323
		goal = "raise_latch", -- 1323
		next = "c2-granary", -- 1323
		exitX = 1860, -- 1323
		checkpoint = 4 -- 1323
	} -- 1323
} -- 1323
--- C2 军粮棚：粮袋安全区居中，远柱木帘与近侧车轨分列。
-- 有残盾可以在暴露轨段架起来挡一发；空手路线先绕上远柱放帘，再回来握车柄。
____exports.C2_GRANARY = { -- 1330
	key = "c2-granary", -- 1331
	name = "C2 · 军粮棚", -- 1332
	caption = "空筐围挡、暴露轨段与远柱木帘。先绕上远柱放帘，或架残盾，再握车柄把车推入轮窝并抬连杆闩。", -- 1333
	originX = 6700, -- 1334
	minX = 0, -- 1335
	maxX = 1800, -- 1336
	height = 240, -- 1337
	depth = LANE_ROAD, -- 1338
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1339
	solids = { -- 1340
		{ -- 1341
			x = 900, -- 1342
			w = 76, -- 1342
			h = 44, -- 1342
			y = 0, -- 1342
			label = "空筐围挡 900–976 · 高 44", -- 1342
			lanes = {"lower", "middle"}, -- 1342
			art = "basket_wall", -- 1343
			id = "c2_basket", -- 1343
			breakable = {kind = "basket_wall", hp = 2, wedgeable = false} -- 1343
		}, -- 1343
		{ -- 1345
			x = 600, -- 1345
			w = 300, -- 1345
			h = 48, -- 1345
			y = 0, -- 1345
			label = "粮袋安全区 600–900 · 高 48", -- 1345
			lanes = {"lower", "middle"}, -- 1345
			art = "grain_sack" -- 1345
		}, -- 1345
		{ -- 1346
			x = 980, -- 1346
			w = 40, -- 1346
			h = 24, -- 1346
			y = 0, -- 1346
			label = "棚口下轨台 980–1020 · 高 24", -- 1346
			lanes = {"lower", "middle"}, -- 1346
			art = "cover_stone" -- 1346
		}, -- 1346
		{ -- 1347
			x = 1200, -- 1348
			w = 40, -- 1348
			h = 150, -- 1348
			y = 0, -- 1348
			label = "远柱 1200–1240 · 高 150", -- 1348
			lanes = {"upper"}, -- 1348
			art = "cover_wood", -- 1349
			id = "c2_post", -- 1349
			interact = {kind = "lower_curtain", reach = 46} -- 1349
		}, -- 1349
		{ -- 1351
			x = 1240, -- 1352
			w = 120, -- 1352
			h = 120, -- 1352
			y = 24, -- 1352
			label = "木帘落点 1240–1360", -- 1352
			lanes = {"lower", "middle"}, -- 1352
			art = "curtain", -- 1353
			soft = true, -- 1353
			id = "c2_curtain", -- 1353
			hidden = true -- 1353
		}, -- 1353
		{ -- 1355
			x = 1560, -- 1356
			w = 30, -- 1356
			h = 24, -- 1356
			y = 40, -- 1356
			label = "连杆抬闩 1560–1590", -- 1356
			lanes = {"middle"}, -- 1356
			art = "latch", -- 1357
			id = "c2_latch", -- 1357
			interact = {kind = "raise_latch", reach = 50} -- 1357
		}, -- 1357
		{ -- 1359
			x = 1720, -- 1359
			w = 30, -- 1359
			h = 150, -- 1359
			y = 0, -- 1359
			label = "棚尾门柱", -- 1359
			lanes = {"lower", "upper"}, -- 1359
			art = "gate_post" -- 1359
		} -- 1359
	}, -- 1359
	zones = {{ -- 1361
		x0 = 1000, -- 1361
		x1 = 1200, -- 1361
		y = 0, -- 1361
		h = 150, -- 1361
		tint = 1, -- 1361
		label = "暴露轨段 1000–1200" -- 1361
	}}, -- 1361
	arch = { -- 1362
		x0 = 0, -- 1362
		x1 = 0, -- 1362
		y = 0, -- 1362
		h = 0, -- 1362
		label = "" -- 1362
	}, -- 1362
	stairs = {}, -- 1363
	cart = { -- 1364
		startX = 1150, -- 1365
		endX = 1500, -- 1365
		baseY = 0, -- 1365
		depth = 0, -- 1365
		bodyW = 48, -- 1365
		bodyH = 26, -- 1365
		wheelR = 12, -- 1365
		handleOffset = -50, -- 1365
		clothSide = -1 -- 1365
	}, -- 1365
	spawns = {{ -- 1367
		x = 1580, -- 1368
		y = 0, -- 1368
		h = 84, -- 1368
		depth = 0, -- 1368
		label = "棚尾火器手 1580", -- 1368
		kind = "gunner", -- 1368
		drop = "ammo" -- 1368
	}, { -- 1369
		x = 1340, -- 1369
		y = 0, -- 1369
		h = 84, -- 1369
		depth = 32, -- 1369
		label = "远侧持盾手 1340", -- 1369
		kind = "shield", -- 1369
		shieldHp = 2, -- 1369
		drop = "shield" -- 1369
	}}, -- 1369
	marks = {{x = 760, y = 0, kind = 1, label = "袋堆后等待位 760"}, {x = 1100, y = 0, kind = 0, label = "车柄 1100"}, {x = 1500, y = 0, kind = 0, label = "轮窝 1500"}, {x = 1700, y = 0, kind = 0, label = "棚尾出口 1700"}}, -- 1371
	dims = {{x0 = 1150, x1 = 1500, text = "推车 350"}, {x0 = 1240, x1 = 1360, text = "木帘 120"}}, -- 1377
	companion = {waitX = 760, waitDepth = LANE_DEPTH.upper, joinX = 1700, groundBypass = {x0 = 600, x1 = 1020}}, -- 1378
	campaign = { -- 1379
		chapter = "C", -- 1379
		act = 2, -- 1379
		budget = 360, -- 1379
		goal = "dock_cart", -- 1379
		exitX = 1700, -- 1379
		checkpoint = 5 -- 1379
	} -- 1379
} -- 1379
____exports.CAMPAIGN_ROOMS = { -- 1382
	____exports.S1_CROSSROAD, -- 1382
	____exports.S2_DRYGOODS, -- 1382
	____exports.S3_ARCHWAY, -- 1382
	____exports.C1_YARD, -- 1382
	____exports.C2_GRANARY -- 1382
} -- 1382
____exports.ROOMS = { -- 1390
	____exports.PROLOGUE_ROOM, -- 1390
	____exports.STREET_ROOM, -- 1390
	____exports.S1_CROSSROAD, -- 1390
	____exports.S2_DRYGOODS, -- 1390
	____exports.S3_ARCHWAY, -- 1390
	____exports.C1_YARD, -- 1390
	____exports.C2_GRANARY, -- 1390
	____exports.CHECKPOINT_ROOM, -- 1390
	____exports.GATE_ROOM, -- 1390
	____exports.GATE_PATH_ROOM, -- 1390
	____exports.ESCORT1_ROOM, -- 1390
	____exports.ESCORT2_ROOM, -- 1390
	____exports.ESCORT3_ROOM, -- 1390
	____exports.ESCORT4_ROOM, -- 1390
	____exports.ESCORT5_ROOM, -- 1390
	____exports.OUTSIDE_ROOM, -- 1390
	____exports.VILLAGE_ROOM, -- 1390
	____exports.FOREST_ROOM, -- 1390
	____exports.TOWER_ROOM, -- 1390
	____exports.MUSEUM_ROOM -- 1390
} -- 1390
function ____exports.roomIndexByKey(key) -- 1413
	return __TS__ArrayFindIndex( -- 1414
		____exports.ROOMS, -- 1414
		function(____, room) return room.key == key end -- 1414
	) -- 1414
end -- 1413
local function placeSolids(room) -- 1417
	local blocks = {} -- 1418
	for ____, solid in ipairs(room.solids) do -- 1419
		local x = solid.x + room.originX -- 1420
		if room.depth ~= nil and solid.lanes ~= nil then -- 1421
			for ____, depth in ipairs(laneFootprints(solid.lanes)) do -- 1422
				blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x, depth = depth, lanes = nil}) -- 1423
			end -- 1423
		else -- 1423
			blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x}) -- 1426
		end -- 1426
	end -- 1426
	return blocks -- 1429
end -- 1417
local function placeStairs(room) -- 1432
	local out = {} -- 1433
	for ____, stair in ipairs(room.stairs) do -- 1434
		local x0 = stair.x0 + room.originX -- 1435
		local x1 = stair.x1 + room.originX -- 1436
		if room.depth ~= nil and stair.lanes ~= nil then -- 1437
			for ____, depth in ipairs(laneFootprints(stair.lanes)) do -- 1438
				out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1, depth = depth, lanes = nil}) -- 1439
			end -- 1439
		else -- 1439
			out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1}) -- 1442
		end -- 1442
	end -- 1442
	return out -- 1445
end -- 1432
--- 把段内坐标搬进世界坐标：只加 originX，段内锚点一律不改。
-- 返回新对象，`rooms.ts` 里的常量保持可读的段内读数。
function ____exports.withOrigin(room) -- 1452
	local ox = room.originX -- 1453
	if ox == 0 then -- 1454
		return room.depth == nil and room or __TS__ObjectAssign( -- 1455
			{}, -- 1455
			room, -- 1455
			{ -- 1455
				solids = placeSolids(room), -- 1455
				stairs = placeStairs(room) -- 1455
			} -- 1455
		) -- 1455
	end -- 1455
	local function shift(x) -- 1457
		return x + ox -- 1457
	end -- 1457
	local ____room_key_15 = room.key -- 1459
	local ____room_name_16 = room.name -- 1460
	local ____room_caption_17 = room.caption -- 1461
	local ____shift_result_18 = shift(room.minX) -- 1463
	local ____shift_result_19 = shift(room.maxX) -- 1464
	local ____room_height_20 = room.height -- 1465
	local ____room_depth_21 = room.depth -- 1466
	local ____TS__ArrayMap_result_22 = __TS__ArrayMap( -- 1467
		room.floors, -- 1467
		function(____, f) return { -- 1467
			y = f.y, -- 1467
			x0 = shift(f.x0), -- 1467
			x1 = shift(f.x1), -- 1467
			depth = f.depth -- 1467
		} end -- 1467
	) -- 1467
	local ____placeSolids_result_23 = placeSolids(room) -- 1468
	local ____TS__ArrayMap_result_24 = __TS__ArrayMap( -- 1469
		room.zones, -- 1469
		function(____, z) return { -- 1469
			x0 = shift(z.x0), -- 1469
			x1 = shift(z.x1), -- 1469
			y = z.y, -- 1469
			h = z.h, -- 1469
			tint = z.tint, -- 1469
			label = z.label -- 1469
		} end -- 1469
	) -- 1469
	local ____TS__ObjectAssign_result_25 = __TS__ObjectAssign( -- 1470
		{}, -- 1470
		room.arch, -- 1470
		{ -- 1470
			x0 = shift(room.arch.x0), -- 1470
			x1 = shift(room.arch.x1) -- 1470
		} -- 1470
	) -- 1470
	local ____placeStairs_result_26 = placeStairs(room) -- 1471
	local ____TS__ObjectAssign_result_27 = __TS__ObjectAssign( -- 1472
		{}, -- 1472
		room.cart, -- 1473
		{ -- 1472
			startX = shift(room.cart.startX), -- 1474
			endX = shift(room.cart.endX) -- 1475
		} -- 1475
	) -- 1475
	local ____TS__ArrayMap_result_28 = __TS__ArrayMap( -- 1477
		room.spawns, -- 1477
		function(____, s) return __TS__ObjectAssign( -- 1477
			{}, -- 1477
			s, -- 1477
			{x = shift(s.x)} -- 1477
		) end -- 1477
	) -- 1477
	local ____TS__ArrayMap_result_29 = __TS__ArrayMap( -- 1478
		room.marks, -- 1478
		function(____, m) return { -- 1478
			x = shift(m.x), -- 1478
			y = m.y, -- 1478
			kind = m.kind, -- 1478
			label = m.label -- 1478
		} end -- 1478
	) -- 1478
	local ____TS__ArrayMap_result_30 = __TS__ArrayMap( -- 1479
		room.dims, -- 1479
		function(____, d) return { -- 1479
			x0 = shift(d.x0), -- 1479
			x1 = shift(d.x1), -- 1479
			text = d.text -- 1479
		} end -- 1479
	) -- 1479
	local ____temp_2 -- 1480
	if room.scavenger == nil then -- 1480
		____temp_2 = nil -- 1480
	else -- 1480
		____temp_2 = { -- 1480
			x0 = shift(room.scavenger.x0), -- 1481
			x1 = shift(room.scavenger.x1), -- 1481
			y = room.scavenger.y, -- 1481
			h = room.scavenger.h, -- 1481
			patrolSpeed = room.scavenger.patrolSpeed, -- 1482
			approachSpeed = room.scavenger.approachSpeed, -- 1482
			hearTicks = room.scavenger.hearTicks, -- 1483
			stallTicks = room.scavenger.stallTicks, -- 1483
			range = room.scavenger.range -- 1483
		} -- 1483
	end -- 1483
	local ____temp_3 -- 1485
	if room.bottle == nil then -- 1485
		____temp_3 = nil -- 1485
	else -- 1485
		____temp_3 = { -- 1485
			x = shift(room.bottle.x), -- 1485
			y = room.bottle.y -- 1485
		} -- 1485
	end -- 1485
	local ____temp_4 -- 1486
	if room.brickX == nil then -- 1486
		____temp_4 = nil -- 1486
	else -- 1486
		____temp_4 = shift(room.brickX) -- 1486
	end -- 1486
	local ____temp_5 -- 1487
	if room.basinX == nil then -- 1487
		____temp_5 = nil -- 1487
	else -- 1487
		____temp_5 = shift(room.basinX) -- 1487
	end -- 1487
	local ____temp_6 -- 1488
	if room.softX == nil then -- 1488
		____temp_6 = nil -- 1488
	else -- 1488
		____temp_6 = shift(room.softX) -- 1488
	end -- 1488
	local ____temp_7 -- 1489
	if room.passLine == nil then -- 1489
		____temp_7 = nil -- 1489
	else -- 1489
		____temp_7 = shift(room.passLine) -- 1489
	end -- 1489
	local ____temp_8 -- 1490
	if room.campaign == nil then -- 1490
		____temp_8 = nil -- 1490
	else -- 1490
		____temp_8 = __TS__ObjectAssign( -- 1490
			{}, -- 1490
			room.campaign, -- 1490
			{exitX = shift(room.campaign.exitX)} -- 1490
		) -- 1490
	end -- 1490
	local ____temp_9 -- 1491
	if room.pickups == nil then -- 1491
		____temp_9 = nil -- 1491
	else -- 1491
		____temp_9 = __TS__ArrayMap( -- 1491
			room.pickups, -- 1491
			function(____, p) return __TS__ObjectAssign( -- 1491
				{}, -- 1491
				p, -- 1491
				{x = shift(p.x)} -- 1491
			) end -- 1491
		) -- 1491
	end -- 1491
	local ____temp_14 -- 1492
	if room.companion == nil then -- 1492
		____temp_14 = nil -- 1492
	else -- 1492
		local ____room_companion_13 = room.companion -- 1493
		local ____temp_10 -- 1494
		if room.companion.waitX == nil then -- 1494
			____temp_10 = nil -- 1494
		else -- 1494
			____temp_10 = shift(room.companion.waitX) -- 1494
		end -- 1494
		local ____temp_11 -- 1495
		if room.companion.joinX == nil then -- 1495
			____temp_11 = nil -- 1495
		else -- 1495
			____temp_11 = shift(room.companion.joinX) -- 1495
		end -- 1495
		local ____temp_12 -- 1496
		if room.companion.groundBypass == nil then -- 1496
			____temp_12 = nil -- 1496
		else -- 1496
			____temp_12 = { -- 1496
				x0 = shift(room.companion.groundBypass.x0), -- 1497
				x1 = shift(room.companion.groundBypass.x1) -- 1497
			} -- 1497
		end -- 1497
		____temp_14 = __TS__ObjectAssign({}, ____room_companion_13, {waitX = ____temp_10, joinX = ____temp_11, groundBypass = ____temp_12}) -- 1492
	end -- 1492
	return { -- 1458
		key = ____room_key_15, -- 1459
		name = ____room_name_16, -- 1460
		caption = ____room_caption_17, -- 1461
		originX = 0, -- 1462
		minX = ____shift_result_18, -- 1463
		maxX = ____shift_result_19, -- 1464
		height = ____room_height_20, -- 1465
		depth = ____room_depth_21, -- 1466
		floors = ____TS__ArrayMap_result_22, -- 1467
		solids = ____placeSolids_result_23, -- 1468
		zones = ____TS__ArrayMap_result_24, -- 1469
		arch = ____TS__ObjectAssign_result_25, -- 1470
		stairs = ____placeStairs_result_26, -- 1471
		cart = ____TS__ObjectAssign_result_27, -- 1472
		spawns = ____TS__ArrayMap_result_28, -- 1477
		marks = ____TS__ArrayMap_result_29, -- 1478
		dims = ____TS__ArrayMap_result_30, -- 1479
		scavenger = ____temp_2, -- 1480
		bottle = ____temp_3, -- 1485
		brickX = ____temp_4, -- 1486
		basinX = ____temp_5, -- 1487
		softX = ____temp_6, -- 1488
		passLine = ____temp_7, -- 1489
		campaign = ____temp_8, -- 1490
		pickups = ____temp_9, -- 1491
		companion = ____temp_14, -- 1492
		story = shiftStory(room.story, ox) -- 1500
	} -- 1500
end -- 1452
return ____exports -- 1452
