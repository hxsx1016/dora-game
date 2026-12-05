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
	}, { -- 299
		x = 240, -- 301
		w = 100, -- 301
		h = 44, -- 301
		y = 0, -- 301
		label = "柜台 240–340 · 高 44", -- 301
		lanes = {"lower", "middle"}, -- 301
		art = "cover_wood" -- 301
	}, { -- 301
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
}, { -- 351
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
	}, { -- 386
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
__TS__SparseArrayPush(____array_0, { -- 433
	x = ____exports.CULVERT.left, -- 434
	w = ____exports.CULVERT.right - ____exports.CULVERT.left, -- 434
	y = ____exports.CULVERT.clearance, -- 434
	h = 12, -- 434
	depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 434
	label = "暗渠横梁" -- 434
}, { -- 434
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
	if story == nil then -- 479
		return nil -- 481
	end -- 481
	if ox == 0 then -- 481
		return story -- 484
	end -- 484
	local out = {} -- 486
	if story.prologue ~= nil then -- 486
		out.prologue = {giveReach = story.prologue.giveReach} -- 488
	end -- 488
	if story.gate ~= nil then -- 488
		out.gate = { -- 491
			winchX = story.gate.winchX + ox, -- 492
			waitX = story.gate.waitX + ox, -- 493
			doorX = story.gate.doorX + ox, -- 494
			exitX = story.gate.exitX + ox, -- 495
			holdTicks = story.gate.holdTicks -- 496
		} -- 496
	end -- 496
	if story.gatepath ~= nil then -- 496
		out.gatepath = {carryX = story.gatepath.carryX + ox, exitX = story.gatepath.exitX + ox, next = story.gatepath.next} -- 500
	end -- 500
	if story.dog ~= nil then -- 500
		out.dog = {x0 = story.dog.x0 + ox, x1 = story.dog.x1 + ox, speed = story.dog.speed, range = story.dog.range} -- 507
	end -- 507
	if story.museum ~= nil then -- 507
		out.museum = {cabinetX = story.museum.cabinetX + ox, hallX = story.museum.hallX + ox, lampX = story.museum.lampX + ox, exitX = story.museum.exitX + ox} -- 510
	end -- 510
	if story.tower ~= nil then -- 510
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
	}, { -- 582
		x = 620, -- 583
		w = 60, -- 583
		h = 36, -- 583
		y = 0, -- 583
		label = "街边矮墙 620", -- 583
		lanes = {"upper"}, -- 583
		art = "cover_stone" -- 583
	}, { -- 583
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
	}, { -- 672
		x = 560, -- 673
		w = 44, -- 673
		h = 28, -- 673
		y = 0, -- 673
		label = "倒石 560 · 高 28", -- 673
		depth = {min = -28, max = -4}, -- 673
		art = "cover_stone" -- 673
	}, { -- 673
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
	}, { -- 740
		x0 = 700, -- 741
		x1 = 790, -- 741
		y = 0, -- 741
		h = 6, -- 741
		tint = 3, -- 741
		label = "旧渠 700–790 · 可跑" -- 741
	}, { -- 741
		x0 = 1180, -- 742
		x1 = 1260, -- 742
		y = 0, -- 742
		h = 6, -- 742
		tint = 1, -- 742
		label = "溪湾 1180–1260 · 水里灯" -- 742
	}, { -- 742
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
	}, { -- 747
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
	caption = "门前点 E 叩两下；守卒回叩开门后跨过门槛，到桌前长按 E 交针套、指南针和纸条", -- 776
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
	}, { -- 793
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
	}, { -- 836
		x0 = 860, -- 837
		x1 = 980, -- 837
		y = 0, -- 837
		h = 16, -- 837
		tint = 2, -- 837
		label = "走廊 · 孩子脚步" -- 837
	}, { -- 837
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
	}, { -- 885
		x = 1020, -- 886
		y = 0, -- 886
		h = 84, -- 886
		depth = -28, -- 886
		label = "火器手 1020 · 浅档", -- 886
		kind = "gunner", -- 886
		drop = "ammo" -- 886
	}, { -- 886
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
	}, { -- 931
		x = 1080, -- 932
		y = 0, -- 932
		h = 84, -- 932
		depth = -28, -- 932
		label = "火器手 1080 · 浅档", -- 932
		kind = "gunner", -- 932
		drop = "ammo" -- 932
	}, { -- 932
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
	}, { -- 946
		id = "e2_bell", -- 947
		kind = "bell", -- 947
		x = 560, -- 947
		y = 0, -- 947
		label = "铃纹筹 · 粮袋后" -- 947
	}, { -- 947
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
	}, { -- 979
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
	}, { -- 1021
		x = 840, -- 1022
		y = 0, -- 1022
		h = 84, -- 1022
		depth = -28, -- 1022
		label = "火器手 840 · 浅档", -- 1022
		kind = "gunner", -- 1022
		drop = "ammo" -- 1022
	}, { -- 1022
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
	}, { -- 1063
		x = 780, -- 1064
		y = 0, -- 1064
		h = 84, -- 1064
		depth = -28, -- 1064
		label = "火器手 780 · 浅档", -- 1064
		kind = "gunner", -- 1064
		drop = "ammo" -- 1064
	}, { -- 1064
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
}, { -- 1090
	x = 940, -- 1091
	y = 0, -- 1091
	h = 84, -- 1091
	depth = 0, -- 1091
	label = "破障手 940 · 中档", -- 1091
	kind = "breaker", -- 1091
	drop = "wedge" -- 1091
}, { -- 1091
	x = 1140, -- 1092
	y = 0, -- 1092
	h = 84, -- 1092
	depth = -24, -- 1092
	label = "火器手 1140 · 浅档", -- 1092
	kind = "gunner", -- 1092
	drop = "ammo" -- 1092
}, { -- 1092
	x = 1260, -- 1093
	y = 0, -- 1093
	h = 84, -- 1093
	depth = 24, -- 1093
	label = "破障手 1260 · 上档", -- 1093
	kind = "breaker", -- 1093
	drop = "wedge" -- 1093
}}, {{ -- 1093
	x = 800, -- 1096
	y = 0, -- 1096
	h = 84, -- 1096
	depth = 0, -- 1096
	label = "持盾手 800 · 中档", -- 1096
	kind = "shield", -- 1096
	drop = "shield" -- 1096
}, { -- 1096
	x = 1020, -- 1097
	y = 0, -- 1097
	h = 84, -- 1097
	depth = 32, -- 1097
	label = "火器手 1020 · 上档", -- 1097
	kind = "gunner", -- 1097
	drop = "ammo" -- 1097
}, { -- 1097
	x = 1180, -- 1098
	y = 0, -- 1098
	h = 84, -- 1098
	depth = -28, -- 1098
	label = "火器手 1180 · 浅档", -- 1098
	kind = "gunner", -- 1098
	drop = "ammo" -- 1098
}}}, escort2 = {____exports.ESCORT2_ROOM.spawns, {{ -- 1098
	x = 680, -- 1104
	y = 0, -- 1104
	h = 84, -- 1104
	depth = -24, -- 1104
	label = "破障手 680 · 浅档", -- 1104
	kind = "breaker", -- 1104
	drop = "wedge" -- 1104
}, { -- 1104
	x = 920, -- 1105
	y = 0, -- 1105
	h = 84, -- 1105
	depth = 32, -- 1105
	label = "火器手 920 · 上档", -- 1105
	kind = "gunner", -- 1105
	drop = "ammo" -- 1105
}, { -- 1105
	x = 1140, -- 1106
	y = 0, -- 1106
	h = 84, -- 1106
	depth = 20, -- 1106
	label = "破障手 1140 · 上档", -- 1106
	kind = "breaker", -- 1106
	drop = "wedge" -- 1106
}, { -- 1106
	x = 1260, -- 1107
	y = 0, -- 1107
	h = 84, -- 1107
	depth = -20, -- 1107
	label = "火器手 1260 · 浅档", -- 1107
	kind = "gunner", -- 1107
	drop = "ammo" -- 1107
}}, {{ -- 1107
	x = 640, -- 1110
	y = 0, -- 1110
	h = 84, -- 1110
	depth = 32, -- 1110
	label = "火器手 640 · 上档", -- 1110
	kind = "gunner", -- 1110
	drop = "ammo" -- 1110
}, { -- 1110
	x = 880, -- 1111
	y = 0, -- 1111
	h = 84, -- 1111
	depth = 0, -- 1111
	label = "持盾手 880 · 中档", -- 1111
	kind = "shield", -- 1111
	drop = "shield" -- 1111
}, { -- 1111
	x = 1140, -- 1112
	y = 0, -- 1112
	h = 84, -- 1112
	depth = -28, -- 1112
	label = "火器手 1140 · 浅档", -- 1112
	kind = "gunner", -- 1112
	drop = "ammo" -- 1112
}}}, escort4 = {____exports.ESCORT4_ROOM.spawns, {{ -- 1112
	x = 580, -- 1118
	y = 0, -- 1118
	h = 84, -- 1118
	depth = -24, -- 1118
	label = "火器手 580 · 浅档", -- 1118
	kind = "gunner", -- 1118
	drop = "ammo" -- 1118
}, { -- 1118
	x = 780, -- 1119
	y = 0, -- 1119
	h = 84, -- 1119
	depth = 16, -- 1119
	label = "破障手 780 · 中档", -- 1119
	kind = "breaker", -- 1119
	drop = "wedge" -- 1119
}, { -- 1119
	x = 980, -- 1120
	y = 0, -- 1120
	h = 84, -- 1120
	depth = -16, -- 1120
	label = "持盾手 980 · 浅档", -- 1120
	kind = "shield", -- 1120
	drop = "shield" -- 1120
}, { -- 1120
	x = 1140, -- 1121
	y = 0, -- 1121
	h = 84, -- 1121
	depth = 28, -- 1121
	label = "火器手 1140 · 上档", -- 1121
	kind = "gunner", -- 1121
	drop = "ammo" -- 1121
}}, {{ -- 1121
	x = 640, -- 1124
	y = 0, -- 1124
	h = 84, -- 1124
	depth = 16, -- 1124
	label = "持盾手 640 · 中档", -- 1124
	kind = "shield", -- 1124
	drop = "shield" -- 1124
}, { -- 1124
	x = 820, -- 1125
	y = 0, -- 1125
	h = 84, -- 1125
	depth = -28, -- 1125
	label = "火器手 820 · 浅档", -- 1125
	kind = "gunner", -- 1125
	drop = "ammo" -- 1125
}, { -- 1125
	x = 1020, -- 1126
	y = 0, -- 1126
	h = 84, -- 1126
	depth = 0, -- 1126
	label = "破障手 1020 · 中档", -- 1126
	kind = "breaker", -- 1126
	drop = "wedge" -- 1126
}, { -- 1126
	x = 1180, -- 1127
	y = 0, -- 1127
	h = 84, -- 1127
	depth = 28, -- 1127
	label = "火器手 1180 · 上档", -- 1127
	kind = "gunner", -- 1127
	drop = "ammo" -- 1127
}}}, escort5 = {____exports.ESCORT5_ROOM.spawns, {{ -- 1127
	x = 520, -- 1133
	y = 0, -- 1133
	h = 84, -- 1133
	depth = -24, -- 1133
	label = "火器手 520 · 浅档", -- 1133
	kind = "gunner", -- 1133
	drop = "ammo" -- 1133
}, { -- 1133
	x = 740, -- 1134
	y = 0, -- 1134
	h = 84, -- 1134
	depth = 16, -- 1134
	label = "持盾手 740 · 中档", -- 1134
	kind = "shield", -- 1134
	drop = "shield" -- 1134
}, { -- 1134
	x = 920, -- 1135
	y = 0, -- 1135
	h = 84, -- 1135
	depth = -20, -- 1135
	label = "破障手 920 · 浅档", -- 1135
	kind = "breaker", -- 1135
	drop = "wedge" -- 1135
}, { -- 1135
	x = 1100, -- 1136
	y = 0, -- 1136
	h = 84, -- 1136
	depth = 28, -- 1136
	label = "火器手 1100 · 上档", -- 1136
	kind = "gunner", -- 1136
	drop = "ammo" -- 1136
}}, {{ -- 1136
	x = 580, -- 1139
	y = 0, -- 1139
	h = 84, -- 1139
	depth = 0, -- 1139
	label = "持盾手 580 · 中档", -- 1139
	kind = "shield", -- 1139
	drop = "shield" -- 1139
}, { -- 1139
	x = 760, -- 1140
	y = 0, -- 1140
	h = 84, -- 1140
	depth = 32, -- 1140
	label = "火器手 760 · 上档", -- 1140
	kind = "gunner", -- 1140
	drop = "ammo" -- 1140
}, { -- 1140
	x = 940, -- 1141
	y = 0, -- 1141
	h = 84, -- 1141
	depth = -28, -- 1141
	label = "火器手 940 · 浅档", -- 1141
	kind = "gunner", -- 1141
	drop = "ammo" -- 1141
}, { -- 1141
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
	}, { -- 1175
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
	}, { -- 1208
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
	}, { -- 1237
		x = 1060, -- 1238
		y = 0, -- 1238
		h = 84, -- 1238
		depth = 32, -- 1238
		label = "远侧火器手 1060", -- 1238
		kind = "gunner", -- 1238
		drop = "ammo" -- 1238
	}, { -- 1238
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
	}, { -- 1279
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
	}, { -- 1284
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
	}, { -- 1328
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
	}, { -- 1383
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
____exports.ROOMS = { -- 1405
	____exports.PROLOGUE_ROOM, -- 1405
	____exports.STREET_ROOM, -- 1405
	____exports.S1_CROSSROAD, -- 1405
	____exports.S2_DRYGOODS, -- 1405
	____exports.S3_ARCHWAY, -- 1405
	____exports.C1_YARD, -- 1405
	____exports.C2_GRANARY, -- 1405
	____exports.CHECKPOINT_ROOM, -- 1405
	____exports.GATE_ROOM, -- 1405
	____exports.GATE_PATH_ROOM, -- 1405
	____exports.ESCORT1_ROOM, -- 1405
	____exports.ESCORT2_ROOM, -- 1405
	____exports.ESCORT3_ROOM, -- 1405
	____exports.ESCORT4_ROOM, -- 1405
	____exports.ESCORT5_ROOM, -- 1405
	____exports.OUTSIDE_ROOM, -- 1405
	____exports.VILLAGE_ROOM, -- 1405
	____exports.FOREST_ROOM, -- 1405
	____exports.TOWER_ROOM, -- 1405
	____exports.MUSEUM_ROOM -- 1405
} -- 1405
function ____exports.roomIndexByKey(key) -- 1428
	return __TS__ArrayFindIndex( -- 1429
		____exports.ROOMS, -- 1429
		function(____, room) return room.key == key end -- 1429
	) -- 1429
end -- 1428
local function placeSolids(room) -- 1432
	local blocks = {} -- 1433
	for ____, solid in ipairs(room.solids) do -- 1434
		local x = solid.x + room.originX -- 1435
		if room.depth ~= nil and solid.lanes ~= nil then -- 1435
			for ____, depth in ipairs(laneFootprints(solid.lanes)) do -- 1437
				blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x, depth = depth, lanes = nil}) -- 1438
			end -- 1438
		else -- 1438
			blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x}) -- 1441
		end -- 1441
	end -- 1441
	return blocks -- 1444
end -- 1432
local function placeStairs(room) -- 1447
	local out = {} -- 1448
	for ____, stair in ipairs(room.stairs) do -- 1449
		local x0 = stair.x0 + room.originX -- 1450
		local x1 = stair.x1 + room.originX -- 1451
		if room.depth ~= nil and stair.lanes ~= nil then -- 1451
			for ____, depth in ipairs(laneFootprints(stair.lanes)) do -- 1453
				out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1, depth = depth, lanes = nil}) -- 1454
			end -- 1454
		else -- 1454
			out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1}) -- 1457
		end -- 1457
	end -- 1457
	return out -- 1460
end -- 1447
--- 把段内坐标搬进世界坐标：只加 originX，段内锚点一律不改。
-- 返回新对象，`rooms.ts` 里的常量保持可读的段内读数。
function ____exports.withOrigin(room) -- 1467
	local ox = room.originX -- 1468
	if ox == 0 then -- 1468
		return room.depth == nil and room or __TS__ObjectAssign( -- 1470
			{}, -- 1470
			room, -- 1470
			{ -- 1470
				solids = placeSolids(room), -- 1470
				stairs = placeStairs(room) -- 1470
			} -- 1470
		) -- 1470
	end -- 1470
	local function shift(x) -- 1472
		return x + ox -- 1472
	end -- 1472
	local ____room_key_15 = room.key -- 1474
	local ____room_name_16 = room.name -- 1475
	local ____room_caption_17 = room.caption -- 1476
	local ____shift_result_18 = shift(room.minX) -- 1478
	local ____shift_result_19 = shift(room.maxX) -- 1479
	local ____room_height_20 = room.height -- 1480
	local ____room_depth_21 = room.depth -- 1481
	local ____TS__ArrayMap_result_22 = __TS__ArrayMap( -- 1482
		room.floors, -- 1482
		function(____, f) return { -- 1482
			y = f.y, -- 1482
			x0 = shift(f.x0), -- 1482
			x1 = shift(f.x1), -- 1482
			depth = f.depth -- 1482
		} end -- 1482
	) -- 1482
	local ____placeSolids_result_23 = placeSolids(room) -- 1483
	local ____TS__ArrayMap_result_24 = __TS__ArrayMap( -- 1484
		room.zones, -- 1484
		function(____, z) return { -- 1484
			x0 = shift(z.x0), -- 1484
			x1 = shift(z.x1), -- 1484
			y = z.y, -- 1484
			h = z.h, -- 1484
			tint = z.tint, -- 1484
			label = z.label -- 1484
		} end -- 1484
	) -- 1484
	local ____TS__ObjectAssign_result_25 = __TS__ObjectAssign( -- 1485
		{}, -- 1485
		room.arch, -- 1485
		{ -- 1485
			x0 = shift(room.arch.x0), -- 1485
			x1 = shift(room.arch.x1) -- 1485
		} -- 1485
	) -- 1485
	local ____placeStairs_result_26 = placeStairs(room) -- 1486
	local ____TS__ObjectAssign_result_27 = __TS__ObjectAssign( -- 1487
		{}, -- 1487
		room.cart, -- 1488
		{ -- 1487
			startX = shift(room.cart.startX), -- 1489
			endX = shift(room.cart.endX) -- 1490
		} -- 1490
	) -- 1490
	local ____TS__ArrayMap_result_28 = __TS__ArrayMap( -- 1492
		room.spawns, -- 1492
		function(____, s) return __TS__ObjectAssign( -- 1492
			{}, -- 1492
			s, -- 1492
			{x = shift(s.x)} -- 1492
		) end -- 1492
	) -- 1492
	local ____TS__ArrayMap_result_29 = __TS__ArrayMap( -- 1493
		room.marks, -- 1493
		function(____, m) return { -- 1493
			x = shift(m.x), -- 1493
			y = m.y, -- 1493
			kind = m.kind, -- 1493
			label = m.label -- 1493
		} end -- 1493
	) -- 1493
	local ____TS__ArrayMap_result_30 = __TS__ArrayMap( -- 1494
		room.dims, -- 1494
		function(____, d) return { -- 1494
			x0 = shift(d.x0), -- 1494
			x1 = shift(d.x1), -- 1494
			text = d.text -- 1494
		} end -- 1494
	) -- 1494
	local ____temp_2 -- 1495
	if room.scavenger == nil then -- 1495
		____temp_2 = nil -- 1495
	else -- 1495
		____temp_2 = { -- 1495
			x0 = shift(room.scavenger.x0), -- 1496
			x1 = shift(room.scavenger.x1), -- 1496
			y = room.scavenger.y, -- 1496
			h = room.scavenger.h, -- 1496
			patrolSpeed = room.scavenger.patrolSpeed, -- 1497
			approachSpeed = room.scavenger.approachSpeed, -- 1497
			hearTicks = room.scavenger.hearTicks, -- 1498
			stallTicks = room.scavenger.stallTicks, -- 1498
			range = room.scavenger.range -- 1498
		} -- 1498
	end -- 1498
	local ____temp_3 -- 1500
	if room.bottle == nil then -- 1500
		____temp_3 = nil -- 1500
	else -- 1500
		____temp_3 = { -- 1500
			x = shift(room.bottle.x), -- 1500
			y = room.bottle.y -- 1500
		} -- 1500
	end -- 1500
	local ____temp_4 -- 1501
	if room.brickX == nil then -- 1501
		____temp_4 = nil -- 1501
	else -- 1501
		____temp_4 = shift(room.brickX) -- 1501
	end -- 1501
	local ____temp_5 -- 1502
	if room.basinX == nil then -- 1502
		____temp_5 = nil -- 1502
	else -- 1502
		____temp_5 = shift(room.basinX) -- 1502
	end -- 1502
	local ____temp_6 -- 1503
	if room.softX == nil then -- 1503
		____temp_6 = nil -- 1503
	else -- 1503
		____temp_6 = shift(room.softX) -- 1503
	end -- 1503
	local ____temp_7 -- 1504
	if room.passLine == nil then -- 1504
		____temp_7 = nil -- 1504
	else -- 1504
		____temp_7 = shift(room.passLine) -- 1504
	end -- 1504
	local ____temp_8 -- 1505
	if room.campaign == nil then -- 1505
		____temp_8 = nil -- 1505
	else -- 1505
		____temp_8 = __TS__ObjectAssign( -- 1505
			{}, -- 1505
			room.campaign, -- 1505
			{exitX = shift(room.campaign.exitX)} -- 1505
		) -- 1505
	end -- 1505
	local ____temp_9 -- 1506
	if room.pickups == nil then -- 1506
		____temp_9 = nil -- 1506
	else -- 1506
		____temp_9 = __TS__ArrayMap( -- 1506
			room.pickups, -- 1506
			function(____, p) return __TS__ObjectAssign( -- 1506
				{}, -- 1506
				p, -- 1506
				{x = shift(p.x)} -- 1506
			) end -- 1506
		) -- 1506
	end -- 1506
	local ____temp_14 -- 1507
	if room.companion == nil then -- 1507
		____temp_14 = nil -- 1507
	else -- 1507
		local ____room_companion_13 = room.companion -- 1508
		local ____temp_10 -- 1509
		if room.companion.waitX == nil then -- 1509
			____temp_10 = nil -- 1509
		else -- 1509
			____temp_10 = shift(room.companion.waitX) -- 1509
		end -- 1509
		local ____temp_11 -- 1510
		if room.companion.joinX == nil then -- 1510
			____temp_11 = nil -- 1510
		else -- 1510
			____temp_11 = shift(room.companion.joinX) -- 1510
		end -- 1510
		local ____temp_12 -- 1511
		if room.companion.groundBypass == nil then -- 1511
			____temp_12 = nil -- 1511
		else -- 1511
			____temp_12 = { -- 1511
				x0 = shift(room.companion.groundBypass.x0), -- 1512
				x1 = shift(room.companion.groundBypass.x1) -- 1512
			} -- 1512
		end -- 1512
		____temp_14 = __TS__ObjectAssign({}, ____room_companion_13, {waitX = ____temp_10, joinX = ____temp_11, groundBypass = ____temp_12}) -- 1507
	end -- 1507
	return { -- 1473
		key = ____room_key_15, -- 1474
		name = ____room_name_16, -- 1475
		caption = ____room_caption_17, -- 1476
		originX = 0, -- 1477
		minX = ____shift_result_18, -- 1478
		maxX = ____shift_result_19, -- 1479
		height = ____room_height_20, -- 1480
		depth = ____room_depth_21, -- 1481
		floors = ____TS__ArrayMap_result_22, -- 1482
		solids = ____placeSolids_result_23, -- 1483
		zones = ____TS__ArrayMap_result_24, -- 1484
		arch = ____TS__ObjectAssign_result_25, -- 1485
		stairs = ____placeStairs_result_26, -- 1486
		cart = ____TS__ObjectAssign_result_27, -- 1487
		spawns = ____TS__ArrayMap_result_28, -- 1492
		marks = ____TS__ArrayMap_result_29, -- 1493
		dims = ____TS__ArrayMap_result_30, -- 1494
		scavenger = ____temp_2, -- 1495
		bottle = ____temp_3, -- 1500
		brickX = ____temp_4, -- 1501
		basinX = ____temp_5, -- 1502
		softX = ____temp_6, -- 1503
		passLine = ____temp_7, -- 1504
		campaign = ____temp_8, -- 1505
		pickups = ____temp_9, -- 1506
		companion = ____temp_14, -- 1507
		story = shiftStory(room.story, ox) -- 1515
	} -- 1515
end -- 1467
return ____exports -- 1467