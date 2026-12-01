-- [ts]: rooms.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local ____exports = {} -- 1
local ____depth = require("Script.watch.depth") -- 8
local LANE_DEPTH = ____depth.LANE_DEPTH -- 8
local LANE_ROAD = ____depth.LANE_ROAD -- 8
local laneFootprints = ____depth.laneFootprints -- 8
local propFootprint = ____depth.propFootprint -- 8
--- 检查站：周戍把车从 640 推到 768 落入 dock，再和小满一起走到出口。
____exports.CHECKPOINT_ROOM = { -- 279
	key = "checkpoint", -- 280
	name = "检查站 · 候检区 640 + 原段 1000", -- 281
	caption = "先翻过队栏进候检区，再带小满走到柜台与安全点；末段按住 E + D 推车 128 单位入窝", -- 282
	originX = 640, -- 284
	minX = -640, -- 285
	maxX = 1000, -- 286
	height = 210, -- 287
	depth = LANE_ROAD, -- 288
	floors = {{y = 0, x0 = -640, x1 = 1000}}, -- 289
	solids = {{ -- 290
		x = -430, -- 292
		w = 180, -- 292
		h = 28, -- 292
		y = 0, -- 292
		label = "队栏 -430–-250 · 高 28", -- 292
		lanes = {"lower", "middle"}, -- 292
		art = "fence" -- 292
	}, { -- 292
		x = 240, -- 294
		w = 100, -- 294
		h = 44, -- 294
		y = 0, -- 294
		label = "柜台 240–340 · 高 44", -- 294
		lanes = {"lower", "middle"} -- 294
	}, { -- 294
		x = 890, -- 295
		w = 36, -- 295
		h = 122, -- 295
		y = 0, -- 295
		label = "检查站出口门柱", -- 295
		lanes = {"lower", "upper"}, -- 295
		art = "gate_post" -- 295
	}}, -- 295
	zones = {{ -- 297
		x0 = 380, -- 297
		x1 = 560, -- 297
		y = 0, -- 297
		h = 120, -- 297
		tint = 1, -- 297
		label = "危险段 380–560" -- 297
	}}, -- 297
	arch = { -- 298
		x0 = 0, -- 298
		x1 = 0, -- 298
		y = 0, -- 298
		h = 0, -- 298
		label = "" -- 298
	}, -- 298
	stairs = {}, -- 299
	cart = { -- 300
		startX = 640, -- 301
		endX = 768, -- 302
		baseY = 0, -- 303
		depth = LANE_DEPTH.middle, -- 304
		bodyW = 48, -- 305
		bodyH = 26, -- 306
		wheelR = 12, -- 307
		handleOffset = -40, -- 308
		clothSide = -1 -- 309
	}, -- 309
	spawns = {{x = -600, y = 0, h = 56, label = "小满 -600（世界 40）"}, {x = -560, y = 0, h = 88, label = "周戍 -560（世界 80）"}}, -- 311
	marks = {{x = 264, y = 0, kind = 1, label = "安全锚 264"}, {x = 768, y = 0, kind = 1, label = "dock 768"}, {x = 860, y = 0, kind = 2, label = "双人出口 792–928"}}, -- 315
	dims = {{x0 = 240, x1 = 340, text = "柜台 100"}, {x0 = 640, x1 = 768, text = "推车 128 · 左柄 E+D"}, {x0 = 792, x1 = 928, text = "出口 136"}} -- 320
} -- 320
--- 城外：同一剖面里同时看上层手柄与下层拱口，这是 D1 要交的那张图。
____exports.OUTSIDE_ROOM = { -- 328
	key = "outside", -- 329
	name = "城外 · 台面 y=96 / 墙根 1240", -- 330
	caption = "从右柄按住 E+D 朝空窝拉 128 单位，轮子落窝后沿台面回左端跳下，蹲过 44 高的拱；洞后墙根小路走到底可看见塔灯", -- 331
	originX = 0, -- 333
	minX = 0, -- 334
	maxX = 1240, -- 335
	height = 230, -- 336
	depth = LANE_ROAD, -- 337
	floors = {{y = 0, x0 = 0, x1 = 1240}, {y = 96, x0 = 128, x1 = 512}, {y = 64, x0 = 820, x1 = 940}}, -- 338
	solids = {{ -- 343
		x = 96, -- 345
		w = 44, -- 345
		h = 34, -- 345
		y = 96, -- 345
		id = "outside_red_cart", -- 345
		art = "red_cart", -- 345
		label = "补丁红布车 · 挡住石阶口", -- 345
		sealsRoad = true -- 345
	}, { -- 345
		x = 512, -- 347
		w = 88, -- 347
		h = 134, -- 347
		y = 96, -- 347
		label = "台面右端城墙 · 下层可通", -- 347
		sealsRoad = true -- 347
	}, { -- 347
		x = 0, -- 348
		w = 40, -- 348
		h = 96, -- 348
		y = 0, -- 348
		label = "街口" -- 348
	}, { -- 348
		x = 1200, -- 349
		w = 40, -- 349
		h = 140, -- 349
		y = 0, -- 349
		label = "墙根尽头" -- 349
	}}, -- 349
	zones = {}, -- 351
	arch = { -- 352
		x0 = 280, -- 352
		x1 = 360, -- 352
		y = 0, -- 352
		h = 44, -- 352
		label = "拱 280–360 · 净高 44" -- 352
	}, -- 352
	stairs = {{ -- 353
		x0 = 56, -- 354
		x1 = 128, -- 354
		y0 = 0, -- 354
		y1 = 96, -- 354
		steps = 5, -- 354
		label = "石阶 0–96（每级 19.2 可直走）" -- 354
	}, { -- 354
		x0 = 700, -- 355
		x1 = 820, -- 355
		y0 = 0, -- 355
		y1 = 64, -- 355
		steps = 3, -- 355
		label = "墙根石阶 0 / 16 / 32 / 48 / 64" -- 355
	}}, -- 355
	cart = { -- 357
		startX = 304, -- 358
		endX = 432, -- 359
		baseY = 96, -- 360
		bodyW = 48, -- 361
		bodyH = 26, -- 362
		wheelR = 12, -- 363
		handleOffset = 40, -- 364
		clothSide = -1 -- 365
	}, -- 365
	spawns = {{x = 160, y = 96, h = 56, label = "小满 160"}}, -- 367
	marks = { -- 368
		{x = 432, y = 96, kind = 1, label = "空窝 432"}, -- 369
		{x = 380, y = 0, kind = 0, label = "洞后检查点 380"}, -- 370
		{x = 520, y = 96, kind = 3, label = "石阶光 · 回首红布"}, -- 371
		{x = 820, y = 64, kind = 3, label = "墙根石阶顶 820"}, -- 372
		{x = 1120, y = 64, kind = 6, label = "塔灯 1120"} -- 373
	}, -- 373
	dims = { -- 375
		{x0 = 96, x1 = 140, text = "红布车 · E 拉开"}, -- 376
		{x0 = 304, x1 = 432, text = "空窝 128 · 右柄 E+D"}, -- 377
		{x0 = 128, x1 = 512, text = "台面 384"}, -- 378
		{x0 = 280, x1 = 360, text = "拱 80"}, -- 379
		{x0 = 600, x1 = 1240, text = "墙根 640"} -- 380
	} -- 380
} -- 380
--- 村口：瓶架 112、观察位 160、桌下 304–416（净高 44）、第一院通行线 440、
-- 软土 272（D5 完整）、砖地 608、拾荒者巡逻 464–512。
-- 小满脚底中心 290 起必须蹲，超过 430 才站起；160→440 约 2.63 秒。
____exports.VILLAGE_ROOM = { -- 389
	key = "village", -- 390
	originX = 0, -- 391
	name = "村口 · 架、桌、砖地", -- 392
	caption = "点 E 拾瓶，按住 F 瞄，松手投；砖地一响，拾荒者转身，趁他走开钻过桌下", -- 393
	minX = 0, -- 394
	maxX = 720, -- 395
	height = 200, -- 396
	depth = LANE_ROAD, -- 397
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 398
	solids = {{ -- 399
		x = 96, -- 400
		w = 32, -- 400
		h = 52, -- 400
		y = 0, -- 400
		label = "瓶架", -- 400
		art = "cover_wood" -- 400
	}, { -- 400
		x = 672, -- 402
		w = 48, -- 402
		h = 96, -- 402
		y = 0, -- 402
		label = "院墙" -- 402
	}}, -- 402
	zones = { -- 404
		{ -- 405
			x0 = 256, -- 405
			x1 = 288, -- 405
			y = 0, -- 405
			h = 6, -- 405
			tint = 2, -- 405
			label = "软土 272" -- 405
		}, -- 405
		{ -- 406
			x0 = 440, -- 406
			x1 = 448, -- 406
			y = 0, -- 406
			h = 120, -- 406
			tint = 4, -- 406
			label = "通行线 440" -- 406
		}, -- 406
		{ -- 407
			x0 = 532, -- 407
			x1 = 564, -- 407
			y = 0, -- 407
			h = 6, -- 407
			tint = 4, -- 407
			label = "铁盆 548" -- 407
		}, -- 407
		{ -- 408
			x0 = 592, -- 408
			x1 = 624, -- 408
			y = 0, -- 408
			h = 6, -- 408
			tint = 3, -- 408
			label = "砖地 608" -- 408
		}, -- 408
		{ -- 409
			x0 = 560, -- 409
			x1 = 640, -- 409
			y = 0, -- 409
			h = 6, -- 409
			tint = 1, -- 409
			label = "暗渠口 560–640 · 蹲下钻" -- 409
		} -- 409
	}, -- 409
	arch = { -- 411
		x0 = 304, -- 411
		x1 = 416, -- 411
		y = 0, -- 411
		h = 44, -- 411
		label = "桌下 304–416 · 净高 44" -- 411
	}, -- 411
	stairs = {}, -- 412
	cart = { -- 413
		startX = 0, -- 413
		endX = 0, -- 413
		baseY = 0, -- 413
		bodyW = 0, -- 413
		bodyH = 0, -- 413
		wheelR = 0, -- 413
		handleOffset = 0, -- 413
		clothSide = 1 -- 413
	}, -- 413
	spawns = {{x = 160, y = 0, h = 56, label = "小满 160"}}, -- 414
	marks = {{x = 548, y = 0, kind = 5, label = "铁盆落点 548"}, {x = 608, y = 0, kind = 5, label = "砖地落点 608"}, {x = 440, y = 0, kind = 4, label = "通行线 440"}, {x = 600, y = 0, kind = 1, label = "暗渠口 600"}}, -- 415
	dims = {{x0 = 96, x1 = 128, text = "瓶架"}, {x0 = 304, x1 = 416, text = "桌下 112"}, {x0 = 464, x1 = 512, text = "巡逻 48"}, {x0 = 560, x1 = 640, text = "暗渠 80"}}, -- 421
	scavenger = { -- 427
		x0 = 464, -- 428
		x1 = 512, -- 429
		y = 0, -- 430
		h = 82, -- 431
		patrolSpeed = 40, -- 432
		approachSpeed = 64, -- 433
		hearTicks = 18, -- 434
		stallTicks = 120, -- 435
		range = 480 -- 436
	}, -- 436
	bottle = {x = 112, y = 48}, -- 438
	brickX = 608, -- 439
	basinX = 548, -- 440
	softX = 272, -- 441
	passLine = 440 -- 442
} -- 442
--- 剧本锚点跟着 originX 一起搬，判定仍读世界坐标。
local function shiftStory(story, ox) -- 446
	if story == nil then -- 446
		return nil -- 448
	end -- 448
	if ox == 0 then -- 448
		return story -- 451
	end -- 451
	local out = {} -- 453
	if story.prologue ~= nil then -- 453
		out.prologue = {giveReach = story.prologue.giveReach} -- 455
	end -- 455
	if story.gate ~= nil then -- 455
		out.gate = { -- 458
			winchX = story.gate.winchX + ox, -- 459
			waitX = story.gate.waitX + ox, -- 460
			doorX = story.gate.doorX + ox, -- 461
			exitX = story.gate.exitX + ox, -- 462
			holdTicks = story.gate.holdTicks -- 463
		} -- 463
	end -- 463
	if story.gatepath ~= nil then -- 463
		out.gatepath = {carryX = story.gatepath.carryX + ox, exitX = story.gatepath.exitX + ox, next = story.gatepath.next} -- 467
	end -- 467
	if story.dog ~= nil then -- 467
		out.dog = {x0 = story.dog.x0 + ox, x1 = story.dog.x1 + ox, speed = story.dog.speed, range = story.dog.range} -- 474
	end -- 474
	if story.museum ~= nil then -- 474
		out.museum = {cabinetX = story.museum.cabinetX + ox, hallX = story.museum.hallX + ox, lampX = story.museum.lampX + ox, exitX = story.museum.exitX + ox} -- 477
	end -- 477
	if story.tower ~= nil then -- 477
		out.tower = {doorX = story.tower.doorX + ox, knockTicks = story.tower.knockTicks} -- 485
	end -- 485
	return out -- 487
end -- 446
____exports.PROLOGUE_FEATURES = {niche = { -- 490
	x = 112, -- 491
	depth = 32, -- 491
	reach = 34, -- 491
	duration = 120, -- 491
	prompt = "拨动纸风车", -- 491
	promptY = 78 -- 491
}, well = { -- 491
	x = 430, -- 492
	depth = 30, -- 492
	reach = 40, -- 492
	duration = 126, -- 492
	prompt = "轻提井绳", -- 492
	promptY = 88 -- 492
}} -- 492
--- 序章：递出针套后，小满开始跟随。壁龛和院井是同行时的可选互动。
____exports.PROLOGUE_ROOM = { -- 497
	key = "prologue", -- 498
	originX = 0, -- 499
	name = "序章 · 倒柜后", -- 500
	caption = "周戍持针套，小满藏在倒柜后；走近点 E 递过去，纸条塞进针套，她开始跟随", -- 501
	minX = 0, -- 502
	maxX = 720, -- 503
	height = 200, -- 504
	depth = LANE_ROAD, -- 505
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 506
	solids = {{ -- 507
		x = 152, -- 508
		w = 98, -- 508
		h = 32, -- 508
		y = 0, -- 508
		label = "倒柜 152–250 · 高 32", -- 508
		lanes = {"lower", "middle"} -- 508
	}, { -- 508
		x = 648, -- 509
		w = 30, -- 509
		h = 118, -- 509
		y = 0, -- 509
		label = "出口门柱", -- 509
		lanes = {"lower", "upper"}, -- 509
		art = "gate_post" -- 509
	}, { -- 509
		x = ____exports.PROLOGUE_FEATURES.well.x - 30, -- 510
		w = 60, -- 510
		h = 26, -- 510
		y = 0, -- 510
		id = "prologue_yard_well", -- 510
		label = "青石井栏", -- 511
		depth = {min = 30, max = LANE_ROAD.max}, -- 511
		art = "well" -- 511
	}}, -- 511
	zones = {}, -- 513
	arch = { -- 514
		x0 = 0, -- 514
		x1 = 0, -- 514
		y = 0, -- 514
		h = 0, -- 514
		label = "" -- 514
	}, -- 514
	stairs = {}, -- 515
	cart = { -- 516
		startX = 0, -- 516
		endX = 0, -- 516
		baseY = 0, -- 516
		bodyW = 0, -- 516
		bodyH = 0, -- 516
		wheelR = 0, -- 516
		handleOffset = 0, -- 516
		clothSide = 1 -- 516
	}, -- 516
	spawns = {{x = 80, y = 0, h = 88, label = "周戍 80"}, {x = 300, y = 0, h = 56, label = "小满 300 · 柜子后面"}}, -- 517
	marks = {{x = 300, y = 0, kind = 1, label = "柜后 300"}, {x = ____exports.PROLOGUE_FEATURES.well.x, y = 0, kind = 7, label = "旧井"}, {x = 660, y = 0, kind = 0, label = "门口中路 660"}}, -- 521
	dims = {{x0 = 152, x1 = 250, text = "倒柜 98"}, {x0 = 648, x1 = 678, text = "门柱 30"}}, -- 526
	story = {prologue = {giveReach = 46}} -- 530
} -- 530
--- 街道：两人已经同行，第一次交火在街心柜台后，打完把柜台敲两下算解除。
-- 一路走到检查站入口，提交进度后进入检查站。
____exports.STREET_ROOM = { -- 537
	key = "street", -- 538
	originX = 0, -- 539
	name = "街道 · 柜台与交火", -- 540
	caption = "小满跟着走；街心柜台后有两名敌兵，点鼠标射击，清掉后一起走到检查站入口", -- 541
	minX = 0, -- 542
	maxX = 1000, -- 543
	height = 210, -- 544
	depth = LANE_ROAD, -- 545
	floors = {{y = 0, x0 = 0, x1 = 1000}}, -- 546
	solids = {{ -- 547
		x = 300, -- 548
		w = 100, -- 548
		h = 44, -- 548
		y = 0, -- 548
		label = "街心柜台 300–400 · 高 44", -- 548
		lanes = {"lower", "middle"} -- 548
	}, { -- 548
		x = 620, -- 549
		w = 60, -- 549
		h = 36, -- 549
		y = 0, -- 549
		label = "街边矮墙 620", -- 549
		lanes = {"upper"} -- 549
	}, { -- 549
		x = 892, -- 550
		w = 40, -- 550
		h = 120, -- 550
		y = 0, -- 550
		label = "检查站门柱", -- 550
		lanes = {"lower", "upper"}, -- 550
		art = "gate_post" -- 550
	}}, -- 550
	zones = {}, -- 552
	arch = { -- 553
		x0 = 0, -- 553
		x1 = 0, -- 553
		y = 0, -- 553
		h = 0, -- 553
		label = "" -- 553
	}, -- 553
	stairs = {}, -- 554
	cart = { -- 555
		startX = 0, -- 555
		endX = 0, -- 555
		baseY = 0, -- 555
		bodyW = 0, -- 555
		bodyH = 0, -- 555
		wheelR = 0, -- 555
		handleOffset = 0, -- 555
		clothSide = 1 -- 555
	}, -- 555
	spawns = {{x = 100, y = 0, h = 88, label = "周戍 100"}, {x = 60, y = 0, h = 56, label = "小满 60"}}, -- 556
	marks = {{x = 900, y = 0, kind = 0, label = "检查站入口 900"}, {x = 520, y = 0, kind = 3, label = "街心 520"}}, -- 560
	dims = {{x0 = 300, x1 = 400, text = "柜台 100"}, {x0 = 900, x1 = 1000, text = "入口 100"}} -- 564
} -- 564
--- 城门：周戍把小满送到门洞等待点，自己回到绞盘；两人就位后开始 45 秒守点。
-- 守满后玩家走到门边按 E 送别，接着是数到二十与交权。
____exports.GATE_ROOM = { -- 574
	key = "gate", -- 575
	originX = 0, -- 576
	name = "城门 · 45 秒守点", -- 577
	caption = "小满到门洞 960、周戍贴住绞盘 118，两人就位开始 45 秒；守满走到门边按 E 送她", -- 578
	minX = 0, -- 579
	maxX = 1200, -- 580
	height = 240, -- 581
	depth = LANE_ROAD, -- 582
	floors = {{y = 0, x0 = 0, x1 = 1200}}, -- 583
	solids = { -- 584
		{ -- 585
			x = 40, -- 585
			w = 60, -- 585
			h = 60, -- 585
			y = 0, -- 585
			label = "绞盘 40–100 · 高 60", -- 585
			lanes = {"middle"} -- 585
		}, -- 585
		{ -- 586
			x = 520, -- 586
			w = 80, -- 586
			h = 44, -- 586
			y = 0, -- 586
			label = "街垒 520 · 高 44", -- 586
			lanes = {"middle", "upper"} -- 586
		}, -- 586
		{ -- 587
			x = 970, -- 587
			w = 34, -- 587
			h = 100, -- 587
			y = 0, -- 587
			label = "城门门柱", -- 587
			lanes = {"lower", "upper"}, -- 587
			art = "gate_post" -- 587
		}, -- 587
		{ -- 588
			x = 1040, -- 588
			w = 160, -- 588
			h = 180, -- 588
			y = 0, -- 588
			label = "门洞右墙 1040", -- 588
			depth = LANE_ROAD, -- 588
			art = "wall" -- 588
		}, -- 588
		{ -- 589
			x = 840, -- 589
			w = 200, -- 589
			h = 56, -- 589
			y = 160, -- 589
			label = "门楣 840–1040", -- 589
			depth = LANE_ROAD, -- 589
			art = "wall", -- 589
			sealsRoad = true -- 589
		} -- 589
	}, -- 589
	zones = {{ -- 591
		x0 = 860, -- 592
		x1 = 1000, -- 592
		y = 0, -- 592
		h = 8, -- 592
		tint = 4, -- 592
		label = "门洞 860–1000" -- 592
	}}, -- 592
	arch = { -- 594
		x0 = 0, -- 594
		x1 = 0, -- 594
		y = 0, -- 594
		h = 0, -- 594
		label = "" -- 594
	}, -- 594
	stairs = {}, -- 595
	cart = { -- 596
		startX = 0, -- 596
		endX = 0, -- 596
		baseY = 0, -- 596
		bodyW = 0, -- 596
		bodyH = 0, -- 596
		wheelR = 0, -- 596
		handleOffset = 0, -- 596
		clothSide = 1 -- 596
	}, -- 596
	spawns = {{x = 130, y = 0, h = 88, label = "周戍 130"}, {x = 150, y = 0, h = 56, label = "小满 150"}}, -- 597
	marks = {{x = 118, y = 0, kind = 1, label = "绞盘站位 118"}, {x = 960, y = 0, kind = 1, label = "门洞等待点 960"}, {x = 860, y = 0, kind = 0, label = "门边 860"}, {x = 1020, y = 0, kind = 0, label = "出门 1020"}}, -- 601
	dims = {{x0 = 40, x1 = 100, text = "绞盘 60"}, {x0 = 840, x1 = 1040, text = "门洞 200"}}, -- 607
	story = {gate = { -- 612
		winchX = 118, -- 612
		waitX = 960, -- 612
		doorX = 860, -- 612
		exitX = 1020, -- 612
		holdTicks = 2700 -- 612
	}} -- 612
} -- 612
--- 城外巷路：男主线牵手成功后的可操控起步段。
-- 
-- 侧向跟拍，两人先牵着手过一段平路（0–780），到高石阶 780–860 抬 48 后
-- 进入下一段入口（860 平台）。上背与护送试炼发生在后续段，本房只交付
-- 「交回移动」之后的同行控制。
____exports.GATE_PATH_ROOM = { -- 622
	key = "gatepath", -- 623
	originX = 0, -- 624
	name = "城外巷路 · 兄妹同行", -- 625
	caption = "牵着手沿平路往北；到高石阶前停住，下一段从这里接背上她", -- 626
	minX = 0, -- 627
	maxX = 1040, -- 628
	height = 220, -- 629
	depth = LANE_ROAD, -- 630
	floors = {{y = 0, x0 = 0, x1 = 1040}, {y = 48, x0 = 860, x1 = 1040}}, -- 631
	solids = {{ -- 635
		x = 0, -- 636
		w = 60, -- 636
		h = 180, -- 636
		y = 0, -- 636
		label = "城门内墙背影 0–60" -- 636
	}, { -- 636
		x = 560, -- 637
		w = 44, -- 637
		h = 28, -- 637
		y = 0, -- 637
		label = "倒石 560 · 高 28" -- 637
	}, { -- 637
		x = 1000, -- 638
		w = 40, -- 638
		h = 200, -- 638
		y = 0, -- 638
		label = "巷尾石壁 1000" -- 638
	}}, -- 638
	zones = {{ -- 640
		x0 = 860, -- 641
		x1 = 1000, -- 641
		y = 48, -- 641
		h = 6, -- 641
		tint = 4, -- 641
		label = "高石阶平台 860–1000" -- 641
	}}, -- 641
	arch = { -- 643
		x0 = 0, -- 643
		x1 = 0, -- 643
		y = 0, -- 643
		h = 0, -- 643
		label = "" -- 643
	}, -- 643
	stairs = {{ -- 644
		x0 = 780, -- 645
		x1 = 860, -- 645
		y0 = 0, -- 645
		y1 = 48, -- 645
		steps = 3, -- 645
		label = "高石阶 0 / 16 / 32 / 48" -- 645
	}}, -- 645
	cart = { -- 647
		startX = 0, -- 647
		endX = 0, -- 647
		baseY = 0, -- 647
		bodyW = 0, -- 647
		bodyH = 0, -- 647
		wheelR = 0, -- 647
		handleOffset = 0, -- 647
		clothSide = 1 -- 647
	}, -- 647
	spawns = {{x = 120, y = 0, h = 88, label = "周戍 120"}, {x = 150, y = 0, h = 56, label = "小满 150"}}, -- 648
	marks = {{x = 120, y = 0, kind = 1, label = "牵头起步 120"}, {x = 520, y = 0, kind = 3, label = "袖口红布 520"}, {x = 840, y = 0, kind = 0, label = "高石阶前 840"}, {x = 980, y = 48, kind = 0, label = "下一段入口 980"}}, -- 652
	dims = {{x0 = 0, x1 = 560, text = "平路 560"}, {x0 = 780, x1 = 860, text = "高石阶 80 · 抬 48"}, {x0 = 860, x1 = 1000, text = "平台 140"}}, -- 658
	story = {gatepath = {carryX = 840, exitX = 980, next = "escort1"}} -- 663
} -- 663
--- 北塔森林：小满独自走。草后可以等，狗听见脚步会转耳朵、赶来、停一会儿再回线。
-- 最后一段从林缘自己选时机走到灯下门廊。
____exports.FOREST_ROOM = { -- 670
	key = "forest", -- 671
	originX = 0, -- 672
	name = "北塔森林 · 草与狗", -- 673
	caption = "狗对动静比人快：草后等、Shift 慢走、蹲着过；林缘 1450 走到灯下门廊", -- 674
	minX = 0, -- 675
	maxX = 1600, -- 676
	height = 200, -- 677
	depth = LANE_ROAD, -- 678
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 679
	solids = {{ -- 680
		x = 300, -- 681
		w = 80, -- 681
		h = 24, -- 681
		y = 0, -- 681
		label = "草丛 300–380 · 高 24", -- 681
		passable = true -- 681
	}, { -- 681
		x = 700, -- 682
		w = 90, -- 682
		h = 24, -- 682
		y = 0, -- 682
		label = "草丛 700–790 · 高 24", -- 682
		passable = true -- 682
	}, { -- 682
		x = 1150, -- 683
		w = 90, -- 683
		h = 24, -- 683
		y = 0, -- 683
		label = "草丛 1150–1240 · 高 24", -- 683
		passable = true -- 683
	}, { -- 683
		x = 1560, -- 684
		w = 40, -- 684
		h = 160, -- 684
		y = 0, -- 684
		label = "林缘 1560" -- 684
	}}, -- 684
	zones = {{ -- 686
		x0 = 300, -- 687
		x1 = 380, -- 687
		y = 0, -- 687
		h = 6, -- 687
		tint = 2, -- 687
		label = "树根窄洞 300–380 · 蹲行" -- 687
	}, { -- 687
		x0 = 700, -- 688
		x1 = 790, -- 688
		y = 0, -- 688
		h = 6, -- 688
		tint = 3, -- 688
		label = "旧渠 700–790 · 可跑" -- 688
	}, { -- 688
		x0 = 1180, -- 689
		x1 = 1260, -- 689
		y = 0, -- 689
		h = 6, -- 689
		tint = 1, -- 689
		label = "溪湾 1180–1260 · 水里灯" -- 689
	}, { -- 689
		x0 = 1400, -- 690
		x1 = 1470, -- 690
		y = 0, -- 690
		h = 6, -- 690
		tint = 4, -- 690
		label = "林边 1400–1470" -- 690
	}}, -- 690
	arch = { -- 692
		x0 = 0, -- 692
		x1 = 0, -- 692
		y = 0, -- 692
		h = 0, -- 692
		label = "" -- 692
	}, -- 692
	stairs = {{ -- 693
		x0 = 520, -- 694
		x1 = 640, -- 694
		y0 = 22, -- 694
		y1 = 22, -- 694
		steps = 1, -- 694
		label = "矮台 520–640 · 高 22" -- 694
	}, { -- 694
		x0 = 980, -- 695
		x1 = 1100, -- 695
		y0 = 22, -- 695
		y1 = 22, -- 695
		steps = 1, -- 695
		label = "矮台 980–1100 · 高 22" -- 695
	}}, -- 695
	cart = { -- 697
		startX = 0, -- 697
		endX = 0, -- 697
		baseY = 0, -- 697
		bodyW = 0, -- 697
		bodyH = 0, -- 697
		wheelR = 0, -- 697
		handleOffset = 0, -- 697
		clothSide = 1 -- 697
	}, -- 697
	spawns = {{x = 120, y = 0, h = 56, label = "小满 120"}}, -- 698
	marks = {{x = 1450, y = 0, kind = 0, label = "林边安全点 1450"}, {x = 620, y = 0, kind = 3, label = "矮台 620"}, {x = 1220, y = 0, kind = 6, label = "溪湾水里灯 1220"}}, -- 699
	dims = {{x0 = 300, x1 = 380, text = "窄洞 80 · 蹲"}, {x0 = 700, x1 = 790, text = "旧渠 90 · 跑"}, {x0 = 1180, x1 = 1260, text = "溪湾 80"}, {x0 = 1400, x1 = 1470, text = "林边 70"}}, -- 704
	story = {dog = {x0 = 620, x1 = 780, speed = 56, range = 300}} -- 710
} -- 710
--- 塔门与尾声：小满走到门前，按一次 E 敲两下；守卫开门接过针套和纸条，
-- 在登记簿里给下一个人留出一行空白。片尾可以再玩。
____exports.TOWER_ROOM = { -- 717
	key = "tower", -- 718
	originX = 0, -- 719
	name = "北塔塔门与值夜室 · 尾声", -- 720
	caption = "门前点 E 叩两下；守卒回叩开门后跨过门槛，到桌前长按 E 交针套、指南针和纸条", -- 721
	minX = 0, -- 722
	maxX = 720, -- 723
	height = 220, -- 724
	depth = LANE_ROAD, -- 725
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 726
	solids = { -- 727
		{ -- 728
			x = 180, -- 728
			w = 220, -- 728
			h = 200, -- 728
			y = 0, -- 728
			label = "塔身左 180–400", -- 728
			sealsRoad = true -- 728
		}, -- 728
		{ -- 729
			x = 430, -- 729
			w = 40, -- 729
			h = 120, -- 729
			y = 0, -- 729
			id = "tower_door", -- 729
			label = "塔门 430–470 · E 叩两下", -- 729
			sealsRoad = true -- 729
		}, -- 729
		{ -- 730
			x = 700, -- 730
			w = 20, -- 730
			h = 220, -- 730
			y = 0, -- 730
			label = "塔身右墙 700–720" -- 730
		}, -- 730
		{ -- 731
			x = 400, -- 731
			w = 90, -- 731
			h = 30, -- 731
			y = 110, -- 731
			label = "门楣 400–490", -- 731
			sealsRoad = true -- 731
		}, -- 731
		{ -- 732
			x = 560, -- 732
			w = 90, -- 732
			h = 32, -- 732
			y = 0, -- 732
			id = "tower_desk", -- 732
			art = "cover_wood", -- 732
			label = "值夜桌 560–650 · 长按 E 交物" -- 732
		}, -- 732
		{ -- 733
			x = 660, -- 733
			w = 40, -- 733
			h = 8, -- 733
			y = 120, -- 733
			decorative = true, -- 733
			label = "西窗 660–700" -- 733
		} -- 733
	}, -- 733
	zones = {{ -- 735
		x0 = 400, -- 736
		x1 = 490, -- 736
		y = 0, -- 736
		h = 8, -- 736
		tint = 4, -- 736
		label = "门廊 400–490" -- 736
	}, { -- 736
		x0 = 490, -- 737
		x1 = 700, -- 737
		y = 0, -- 737
		h = 8, -- 737
		tint = 3, -- 737
		label = "值夜室 490–700" -- 737
	}}, -- 737
	arch = { -- 739
		x0 = 0, -- 739
		x1 = 0, -- 739
		y = 0, -- 739
		h = 0, -- 739
		label = "" -- 739
	}, -- 739
	stairs = {}, -- 740
	cart = { -- 741
		startX = 0, -- 741
		endX = 0, -- 741
		baseY = 0, -- 741
		bodyW = 0, -- 741
		bodyH = 0, -- 741
		wheelR = 0, -- 741
		handleOffset = 0, -- 741
		clothSide = 1 -- 741
	}, -- 741
	spawns = {{x = 400, y = 0, h = 56, label = "小满 400 · 门廊里"}}, -- 742
	marks = {{x = 445, y = 0, kind = 1, label = "门前 445"}, {x = 520, y = 0, kind = 3, label = "门槛 520"}, {x = 605, y = 0, kind = 3, label = "值夜桌 605"}, {x = 680, y = 0, kind = 6, label = "西窗 680"}}, -- 743
	dims = {{x0 = 400, x1 = 490, text = "门 90"}, {x0 = 560, x1 = 650, text = "桌 90"}}, -- 749
	story = {tower = {doorX = 445, knockTicks = 36}} -- 753
} -- 753
local NO_CART = { -- 756
	startX = 0, -- 757
	endX = 0, -- 757
	baseY = 0, -- 757
	bodyW = 0, -- 757
	bodyH = 0, -- 757
	wheelR = 0, -- 757
	handleOffset = 0, -- 757
	clothSide = -1 -- 757
} -- 757
--- C2 博物馆返场：一次「时间穿梭器」的虚构现代纪念厅。
-- 玩家单人（周戍）走完柜前、走廊、末厅、回柜边四步，每步一个输入边沿。
____exports.MUSEUM_ROOM = { -- 765
	key = "museum", -- 766
	name = "博物馆 · 西厅", -- 767
	caption = "虚构 · 现代纪念厅", -- 768
	originX = 0, -- 769
	minX = 0, -- 769
	maxX = 1400, -- 769
	height = 240, -- 769
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 770
	solids = { -- 771
		{ -- 772
			x = 180, -- 772
			w = 80, -- 772
			h = 64, -- 772
			y = 0, -- 772
			label = "玻璃柜 180–260 · 高 64", -- 772
			decorative = true, -- 772
			id = "museum_case" -- 772
		}, -- 772
		{ -- 773
			x = 540, -- 773
			w = 60, -- 773
			h = 140, -- 773
			y = 0, -- 773
			label = "展墙 540–600 · 高 140", -- 773
			decorative = true -- 773
		}, -- 773
		{ -- 774
			x = 1180, -- 774
			w = 40, -- 774
			h = 160, -- 774
			y = 0, -- 774
			label = "末厅门柱 1180–1220 · 高 160", -- 774
			decorative = true -- 774
		}, -- 774
		{ -- 775
			x = 1300, -- 775
			w = 60, -- 775
			h = 8, -- 775
			y = 120, -- 775
			label = "西窗 1300–1360 · 高 8", -- 775
			decorative = true -- 775
		}, -- 775
		{ -- 776
			x = 1360, -- 776
			w = 40, -- 776
			h = 200, -- 776
			y = 0, -- 776
			label = "馆尾 1360–1400 · 高 200" -- 776
		} -- 776
	}, -- 776
	zones = {{ -- 778
		x0 = 160, -- 779
		x1 = 300, -- 779
		y = 0, -- 779
		h = 16, -- 779
		tint = 1, -- 779
		label = "玻璃柜前" -- 779
	}, { -- 779
		x0 = 860, -- 780
		x1 = 980, -- 780
		y = 0, -- 780
		h = 16, -- 780
		tint = 2, -- 780
		label = "走廊 · 孩子脚步" -- 780
	}, { -- 780
		x0 = 1210, -- 781
		x1 = 1320, -- 781
		y = 0, -- 781
		h = 16, -- 781
		tint = 3, -- 781
		label = "末厅 · 西窗" -- 781
	}}, -- 781
	arch = { -- 783
		x0 = 0, -- 783
		x1 = 0, -- 783
		y = 0, -- 783
		h = 0, -- 783
		label = "" -- 783
	}, -- 783
	stairs = {}, -- 784
	cart = NO_CART, -- 785
	spawns = {{x = 80, y = 0, h = 88, label = "周戍 80 · 展厅入口"}}, -- 786
	marks = {{x = 200, y = 0, kind = 4, label = "玻璃柜 200"}, {x = 900, y = 0, kind = 4, label = "走廊 900"}, {x = 1250, y = 0, kind = 6, label = "末厅 1250"}, {x = 1360, y = 0, kind = 0, label = "出口 1360"}}, -- 787
	dims = {{x0 = 160, x1 = 300, text = "柜 80"}, {x0 = 1180, x1 = 1220, text = "门 40"}}, -- 793
	story = {museum = {cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}} -- 797
} -- 797
--- 男主首场护送战：背着受伤的小满穿过城外巷路。
-- 巷底两名火器手与一名破障手压过来，玩家边观察边完成一次慢时连线换弹，走到巷尾脱身。
____exports.ESCORT1_ROOM = { -- 804
	key = "escort1", -- 805
	originX = 0, -- 806
	name = "城外巷路 · 第一段护送", -- 807
	caption = "背上的小满贴着肩；巷底两名火器手与一名破障手压过来，走到巷尾就算脱身", -- 808
	minX = 0, -- 809
	maxX = 1600, -- 810
	height = 220, -- 811
	depth = LANE_ROAD, -- 812
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 813
	solids = { -- 814
		{ -- 815
			x = 0, -- 815
			w = 50, -- 815
			h = 150, -- 815
			y = 0, -- 815
			label = "巷口背影 0–50", -- 815
			depth = LANE_ROAD, -- 815
			art = "wall" -- 815
		}, -- 815
		{ -- 816
			x = 380, -- 816
			w = 96, -- 816
			h = 44, -- 816
			y = 0, -- 816
			label = "塌墙 380–476 · 高 44", -- 816
			lanes = {"lower", "middle"}, -- 816
			art = "cover_stone", -- 816
			id = "e1_wall" -- 816
		}, -- 816
		{ -- 817
			x = 620, -- 817
			w = 24, -- 817
			h = 50, -- 817
			y = 0, -- 817
			label = "薄木护板 620 · 高 50", -- 817
			lanes = {"upper"}, -- 817
			art = "cover_wood", -- 817
			id = "e1_wood", -- 817
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 817
		}, -- 817
		{ -- 818
			x = 700, -- 818
			w = 40, -- 818
			h = 28, -- 818
			y = 0, -- 818
			label = "倒石 700 · 高 28", -- 818
			lanes = {"lower"} -- 818
		}, -- 818
		{ -- 819
			x = 980, -- 819
			w = 160, -- 819
			h = 36, -- 819
			y = 0, -- 819
			label = "石台 980–1140 · 高 36（可跳）", -- 819
			lanes = {"lower"}, -- 819
			art = "cover_wood" -- 819
		}, -- 819
		{ -- 820
			x = 1300, -- 820
			w = 40, -- 820
			h = 140, -- 820
			y = 0, -- 820
			label = "巷尾门柱 1300", -- 820
			lanes = {"lower", "upper"}, -- 820
			art = "gate_post" -- 820
		}, -- 820
		{ -- 821
			x = 1560, -- 821
			w = 40, -- 821
			h = 180, -- 821
			y = 0, -- 821
			label = "巷尾断墙 1560–1600 · 高 180", -- 821
			depth = LANE_ROAD, -- 821
			art = "wall" -- 821
		} -- 821
	}, -- 821
	zones = {{ -- 823
		x0 = 560, -- 823
		x1 = 900, -- 823
		y = 0, -- 823
		h = 150, -- 823
		tint = 1, -- 823
		label = "交火 560–900" -- 823
	}}, -- 823
	arch = { -- 824
		x0 = 0, -- 824
		x1 = 0, -- 824
		y = 0, -- 824
		h = 0, -- 824
		label = "" -- 824
	}, -- 824
	stairs = {{ -- 825
		x0 = 1140, -- 825
		x1 = 1300, -- 825
		y0 = 0, -- 825
		y1 = 40, -- 825
		steps = 3, -- 825
		label = "石台斜走 1140–1300", -- 825
		lanes = {"lower", "middle"} -- 825
	}}, -- 825
	cart = NO_CART, -- 826
	spawns = {{ -- 827
		x = 820, -- 828
		y = 0, -- 828
		h = 84, -- 828
		depth = 32, -- 828
		label = "火器手 820 · 中档", -- 828
		kind = "gunner", -- 828
		drop = "ammo" -- 828
	}, { -- 828
		x = 1020, -- 829
		y = 0, -- 829
		h = 84, -- 829
		depth = -28, -- 829
		label = "火器手 1020 · 浅档", -- 829
		kind = "gunner", -- 829
		drop = "ammo" -- 829
	}, { -- 829
		x = 1120, -- 830
		y = 0, -- 830
		h = 84, -- 830
		depth = -28, -- 830
		label = "破障手 1120", -- 830
		kind = "breaker", -- 830
		drop = "wedge" -- 830
	}}, -- 830
	marks = {{x = 200, y = 0, kind = 3, label = "背负起点 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 900, y = 0, kind = 0, label = "交火尽头 900"}, {x = 1500, y = 0, kind = 0, label = "安全出口 1500"}}, -- 832
	dims = {{x0 = 380, x1 = 476, text = "塌墙 96"}, {x0 = 980, x1 = 1140, text = "石台 160"}, {x0 = 1300, x1 = 1600, text = "巷尾 300"}}, -- 838
	campaign = { -- 843
		chapter = "O", -- 843
		act = 1, -- 843
		budget = 240, -- 843
		goal = "reach_exit", -- 843
		exitX = 1500, -- 843
		next = "escort2", -- 843
		checkpoint = 1, -- 843
		reloadPuzzle = true -- 843
	} -- 843
} -- 843
--- 第二段粮棚：从第一段巷尾转进粮棚，高低两条通路各放材料。
-- 上层棚架两枚木纹筹，地面一枚木纹筹与一枚铃纹筹——走齐两条通路才能凑够两种配方。
____exports.ESCORT2_ROOM = { -- 851
	key = "escort2", -- 852
	originX = 0, -- 853
	name = "粮棚 · 第二段取材", -- 854
	caption = "棚架与地面沿途收集：木纹筹两枚、铃纹筹一枚，够在工台二选一", -- 855
	minX = 0, -- 856
	maxX = 1500, -- 857
	height = 220, -- 858
	depth = LANE_ROAD, -- 859
	floors = {{y = 0, x0 = 0, x1 = 1500}}, -- 860
	solids = { -- 861
		{ -- 862
			x = 0, -- 862
			w = 50, -- 862
			h = 160, -- 862
			y = 0, -- 862
			label = "棚口背影 0–50", -- 862
			depth = LANE_ROAD, -- 862
			art = "wall" -- 862
		}, -- 862
		{ -- 863
			x = 300, -- 863
			w = 24, -- 863
			h = 64, -- 863
			y = 0, -- 863
			label = "棚架柱 300", -- 863
			lanes = {"lower"}, -- 863
			art = "gate_post" -- 863
		}, -- 863
		{ -- 864
			x = 300, -- 864
			w = 600, -- 864
			h = 8, -- 864
			y = 64, -- 864
			label = "棚架梁 300–900 · 高 64", -- 864
			depth = {min = -40, max = -8}, -- 864
			passable = true, -- 864
			art = "cover_wood" -- 864
		}, -- 864
		{ -- 865
			x = 640, -- 865
			w = 60, -- 865
			h = 32, -- 865
			y = 0, -- 865
			label = "倒粮袋 640 · 高 32", -- 865
			lanes = {"lower"}, -- 865
			art = "grain_sack", -- 865
			id = "e2_grain_sacks" -- 865
		}, -- 865
		{ -- 866
			x = 980, -- 866
			w = 140, -- 866
			h = 48, -- 866
			y = 0, -- 866
			label = "粮台 980–1120 · 高 48", -- 866
			lanes = {"lower", "middle"}, -- 866
			art = "cover_wood" -- 866
		}, -- 866
		{ -- 867
			x = 1460, -- 867
			w = 40, -- 867
			h = 180, -- 867
			y = 0, -- 867
			label = "棚尾断墙 1460–1500 · 高 180", -- 867
			depth = LANE_ROAD, -- 867
			art = "wall" -- 867
		} -- 867
	}, -- 867
	zones = {{ -- 869
		x0 = 520, -- 869
		x1 = 900, -- 869
		y = 0, -- 869
		h = 150, -- 869
		tint = 1, -- 869
		label = "取材 520–900" -- 869
	}}, -- 869
	arch = { -- 870
		x0 = 0, -- 870
		x1 = 0, -- 870
		y = 0, -- 870
		h = 0, -- 870
		label = "" -- 870
	}, -- 870
	stairs = {{ -- 871
		x0 = 780, -- 871
		x1 = 900, -- 871
		y0 = 0, -- 871
		y1 = 64, -- 871
		steps = 3, -- 871
		label = "棚架斜梯 780–900", -- 871
		lanes = {"lower", "middle"} -- 871
	}}, -- 871
	cart = NO_CART, -- 872
	spawns = {{ -- 873
		x = 700, -- 874
		y = 0, -- 874
		h = 84, -- 874
		depth = 32, -- 874
		label = "火器手 700 · 中档", -- 874
		kind = "gunner", -- 874
		drop = "ammo" -- 874
	}, { -- 874
		x = 1080, -- 875
		y = 0, -- 875
		h = 84, -- 875
		depth = -28, -- 875
		label = "火器手 1080 · 浅档", -- 875
		kind = "gunner", -- 875
		drop = "ammo" -- 875
	}, { -- 875
		x = 1200, -- 876
		y = 0, -- 876
		h = 84, -- 876
		depth = 24, -- 876
		label = "破障手 1200", -- 876
		kind = "breaker", -- 876
		drop = "wedge" -- 876
	}}, -- 876
	marks = {{x = 200, y = 0, kind = 3, label = "进棚 200"}, {x = 476, y = 0, kind = 3, label = "棚架下 476"}, {x = 900, y = 0, kind = 0, label = "棚架尽头 900"}, {x = 1400, y = 0, kind = 0, label = "粮棚出口 1400"}}, -- 878
	dims = {{x0 = 300, x1 = 900, text = "棚架 600"}, {x0 = 980, x1 = 1120, text = "粮台 140"}}, -- 884
	pickups = {{ -- 888
		id = "e2_wood_a", -- 889
		kind = "wood", -- 889
		x = 380, -- 889
		y = 0, -- 889
		label = "木纹筹 · 棚下" -- 889
	}, { -- 889
		id = "e2_bell", -- 890
		kind = "bell", -- 890
		x = 560, -- 890
		y = 0, -- 890
		label = "铃纹筹 · 粮袋后" -- 890
	}, { -- 890
		id = "e2_wood_b", -- 891
		kind = "wood", -- 891
		x = 820, -- 891
		y = 0, -- 891
		label = "木纹筹 · 棚架后" -- 891
	}}, -- 891
	campaign = { -- 893
		chapter = "O", -- 893
		act = 2, -- 893
		budget = 240, -- 893
		goal = "reach_exit", -- 893
		exitX = 1400, -- 893
		next = "escort3", -- 893
		checkpoint = 1, -- 893
		reloadPuzzle = true -- 893
	} -- 893
} -- 893
--- 第三段安全工台：放下小满，看材料与两张配方，改制、装备、离站再背起。
-- 工台前的薄掩体与两个靶位用于当场试射：灯纹穿掩体、铃纹同时惊起两个声源。
____exports.ESCORT3_ROOM = { -- 900
	key = "escort3", -- 901
	originX = 0, -- 902
	name = "山腰工台 · 第三段改制", -- 903
	caption = "放下小满 → 工台按 E 看配方 → 选一件改制装备 → 试射一枪 → 离站重新背起", -- 904
	minX = 0, -- 905
	maxX = 1200, -- 906
	height = 220, -- 907
	depth = LANE_ROAD, -- 908
	floors = {{y = 0, x0 = 0, x1 = 1200}}, -- 909
	solids = { -- 910
		{ -- 911
			x = 0, -- 911
			w = 50, -- 911
			h = 160, -- 911
			y = 0, -- 911
			label = "工台口背影 0–50", -- 911
			depth = LANE_ROAD, -- 911
			art = "wall" -- 911
		}, -- 911
		{ -- 912
			x = 560, -- 912
			w = 120, -- 912
			h = 44, -- 912
			y = 0, -- 912
			label = "工台 560–680 · 高 44", -- 912
			lanes = {"lower", "middle"}, -- 912
			art = "cover_wood", -- 912
			id = "e3_bench" -- 912
		}, -- 912
		{ -- 913
			x = 720, -- 913
			w = 48, -- 913
			h = 52, -- 913
			y = 0, -- 913
			label = "试射薄掩体 720–768 · 高 52", -- 913
			lanes = {"lower", "middle"}, -- 913
			art = "cover_stone", -- 913
			id = "e3_cover" -- 913
		}, -- 913
		{ -- 914
			x = 1050, -- 914
			w = 40, -- 914
			h = 140, -- 914
			y = 0, -- 914
			label = "出站门柱 1050", -- 914
			lanes = {"lower", "upper"}, -- 914
			art = "gate_post" -- 914
		}, -- 914
		{ -- 915
			x = 1170, -- 915
			w = 30, -- 915
			h = 180, -- 915
			y = 0, -- 915
			label = "出站断墙 1170–1200 · 高 180", -- 915
			depth = LANE_ROAD, -- 915
			art = "wall" -- 915
		} -- 915
	}, -- 915
	zones = {{ -- 917
		x0 = 560, -- 917
		x1 = 960, -- 917
		y = 0, -- 917
		h = 120, -- 917
		tint = 3, -- 917
		label = "工台安全区 560–960" -- 917
	}}, -- 917
	arch = { -- 918
		x0 = 0, -- 918
		x1 = 0, -- 918
		y = 0, -- 918
		h = 0, -- 918
		label = "" -- 918
	}, -- 918
	stairs = {}, -- 919
	cart = NO_CART, -- 920
	spawns = {{ -- 921
		x = 820, -- 922
		y = 0, -- 922
		h = 84, -- 922
		depth = 16, -- 922
		label = "试射靶一 820", -- 922
		kind = "target" -- 922
	}, { -- 922
		x = 940, -- 923
		y = 0, -- 923
		h = 84, -- 923
		depth = -16, -- 923
		label = "试射靶二 940", -- 923
		kind = "target" -- 923
	}}, -- 923
	marks = {{x = 300, y = 0, kind = 0, label = "制前检查点 300"}, {x = 640, y = 0, kind = 3, label = "工台 640"}, {x = 960, y = 0, kind = 0, label = "制后检查点 960"}, {x = 1150, y = 0, kind = 0, label = "出站 1150"}}, -- 925
	dims = {{x0 = 560, x1 = 680, text = "工台 120"}, {x0 = 720, x1 = 768, text = "掩体 48"}}, -- 931
	campaign = { -- 935
		chapter = "O", -- 935
		act = 3, -- 935
		budget = 240, -- 935
		goal = "reach_exit", -- 935
		exitX = 1150, -- 935
		next = "escort4", -- 935
		checkpoint = 1, -- 935
		reloadPuzzle = true -- 935
	} -- 935
} -- 935
--- 第四段山道：边走边换弹的窄道，塌方与追兵逼玩家在换弹与脱身之间选。
____exports.ESCORT4_ROOM = { -- 941
	key = "escort4", -- 942
	originX = 0, -- 943
	name = "山道 · 第四段脱身", -- 944
	caption = "窄道上两个火器手与一个破障手；换弹时世界会慢下来，也可以滚身脱出", -- 945
	minX = 0, -- 946
	maxX = 1400, -- 947
	height = 240, -- 948
	depth = LANE_ROAD, -- 949
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 950
	solids = { -- 951
		{ -- 952
			x = 0, -- 952
			w = 50, -- 952
			h = 170, -- 952
			y = 0, -- 952
			label = "山道口 0–50", -- 952
			depth = LANE_ROAD, -- 952
			art = "wall" -- 952
		}, -- 952
		{ -- 953
			x = 380, -- 953
			w = 80, -- 953
			h = 40, -- 953
			y = 0, -- 953
			label = "塌方 380–460 · 高 40", -- 953
			lanes = {"lower", "middle"}, -- 953
			art = "cover_stone", -- 953
			id = "e4_fall" -- 953
		}, -- 953
		{ -- 954
			x = 680, -- 954
			w = 24, -- 954
			h = 50, -- 954
			y = 0, -- 954
			label = "薄木护板 680 · 高 50", -- 954
			lanes = {"upper"}, -- 954
			art = "cover_wood", -- 954
			id = "e4_wood", -- 954
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 954
		}, -- 954
		{ -- 955
			x = 900, -- 955
			w = 60, -- 955
			h = 36, -- 955
			y = 0, -- 955
			label = "断口 900–960 · 高 36（可跳）", -- 955
			lanes = {"lower", "middle"} -- 955
		}, -- 955
		{ -- 956
			x = 1120, -- 956
			w = 40, -- 956
			h = 32, -- 956
			y = 0, -- 956
			label = "倒石 1120 · 高 32", -- 956
			lanes = {"lower"} -- 956
		}, -- 956
		{ -- 957
			x = 1350, -- 957
			w = 50, -- 957
			h = 200, -- 957
			y = 0, -- 957
			label = "山道尾壁 1350–1400 · 高 200", -- 957
			depth = LANE_ROAD, -- 957
			art = "wall" -- 957
		} -- 957
	}, -- 957
	zones = {{ -- 959
		x0 = 500, -- 959
		x1 = 900, -- 959
		y = 0, -- 959
		h = 160, -- 959
		tint = 2, -- 959
		label = "窄道 500–900" -- 959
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
		x = 620, -- 964
		y = 0, -- 964
		h = 84, -- 964
		depth = 32, -- 964
		label = "火器手 620 · 中档", -- 964
		kind = "gunner", -- 964
		drop = "ammo" -- 964
	}, { -- 964
		x = 840, -- 965
		y = 0, -- 965
		h = 84, -- 965
		depth = -28, -- 965
		label = "火器手 840 · 浅档", -- 965
		kind = "gunner", -- 965
		drop = "ammo" -- 965
	}, { -- 965
		x = 1060, -- 966
		y = 0, -- 966
		h = 84, -- 966
		depth = 24, -- 966
		label = "破障手 1060", -- 966
		kind = "breaker", -- 966
		drop = "wedge" -- 966
	}}, -- 966
	marks = {{x = 200, y = 0, kind = 3, label = "进山道 200"}, {x = 476, y = 0, kind = 3, label = "塌方后 476"}, {x = 960, y = 0, kind = 0, label = "断口 960"}, {x = 1300, y = 0, kind = 0, label = "山道出口 1300"}}, -- 968
	dims = {{x0 = 380, x1 = 460, text = "塌方 80"}, {x0 = 900, x1 = 960, text = "断口 60"}}, -- 974
	campaign = { -- 978
		chapter = "O", -- 978
		act = 4, -- 978
		budget = 240, -- 978
		goal = "reach_exit", -- 978
		exitX = 1300, -- 978
		next = "escort5", -- 978
		checkpoint = 1, -- 978
		reloadPuzzle = true -- 978
	} -- 978
} -- 978
--- 第五段山道：带着自己改制的武器走到塔门；出口直接接北塔。
____exports.ESCORT5_ROOM = { -- 984
	key = "escort5", -- 985
	originX = 0, -- 986
	name = "塔前山道 · 第五段", -- 987
	caption = "最后一段：带自己的武器走到塔门，走到 1320 就进北塔", -- 988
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
			x = 320, -- 996
			w = 96, -- 996
			h = 44, -- 996
			y = 0, -- 996
			label = "石阶塌墙 320–416 · 高 44", -- 996
			lanes = {"lower", "middle"}, -- 996
			art = "cover_stone", -- 996
			id = "e5_wall" -- 996
		}, -- 996
		{ -- 997
			x = 700, -- 997
			w = 160, -- 997
			h = 36, -- 997
			y = 0, -- 997
			label = "石台 700–860 · 高 36（可跳）", -- 997
			lanes = {"lower"}, -- 997
			art = "cover_wood" -- 997
		}, -- 997
		{ -- 998
			x = 1050, -- 998
			w = 40, -- 998
			h = 140, -- 998
			y = 0, -- 998
			label = "塔前门柱 1050", -- 998
			lanes = {"lower", "upper"}, -- 998
			art = "gate_post" -- 998
		}, -- 998
		{ -- 999
			x = 1370, -- 999
			w = 30, -- 999
			h = 200, -- 999
			y = 0, -- 999
			label = "塔前壁 1370–1400 · 高 200", -- 999
			depth = LANE_ROAD, -- 999
			art = "wall" -- 999
		} -- 999
	}, -- 999
	zones = {{ -- 1001
		x0 = 600, -- 1001
		x1 = 960, -- 1001
		y = 0, -- 1001
		h = 160, -- 1001
		tint = 4, -- 1001
		label = "塔前 600–960" -- 1001
	}}, -- 1001
	arch = { -- 1002
		x0 = 0, -- 1002
		x1 = 0, -- 1002
		y = 0, -- 1002
		h = 0, -- 1002
		label = "" -- 1002
	}, -- 1002
	stairs = {{ -- 1003
		x0 = 860, -- 1003
		x1 = 980, -- 1003
		y0 = 0, -- 1003
		y1 = 40, -- 1003
		steps = 3, -- 1003
		label = "石台斜走 860–980", -- 1003
		lanes = {"lower", "middle"} -- 1003
	}}, -- 1003
	cart = NO_CART, -- 1004
	spawns = {{ -- 1005
		x = 560, -- 1006
		y = 0, -- 1006
		h = 84, -- 1006
		depth = 32, -- 1006
		label = "火器手 560 · 中档", -- 1006
		kind = "gunner", -- 1006
		drop = "ammo" -- 1006
	}, { -- 1006
		x = 780, -- 1007
		y = 0, -- 1007
		h = 84, -- 1007
		depth = -28, -- 1007
		label = "火器手 780 · 浅档", -- 1007
		kind = "gunner", -- 1007
		drop = "ammo" -- 1007
	}, { -- 1007
		x = 980, -- 1008
		y = 0, -- 1008
		h = 84, -- 1008
		depth = 24, -- 1008
		label = "持盾手 980", -- 1008
		kind = "shield", -- 1008
		drop = "shield" -- 1008
	}}, -- 1008
	marks = {{x = 200, y = 0, kind = 3, label = "进塔前 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 960, y = 0, kind = 0, label = "塔前 960"}, {x = 1320, y = 0, kind = 0, label = "塔门 1320"}}, -- 1010
	dims = {{x0 = 320, x1 = 416, text = "塌墙 96"}, {x0 = 700, x1 = 860, text = "石台 160"}}, -- 1016
	campaign = { -- 1020
		chapter = "O", -- 1020
		act = 5, -- 1020
		budget = 240, -- 1020
		goal = "reach_exit", -- 1020
		exitX = 1320, -- 1020
		next = "tower", -- 1020
		checkpoint = 1, -- 1020
		reloadPuzzle = true -- 1020
	} -- 1020
} -- 1020
--- 男主线五段护送（escort1 / escort2 / escort4 / escort5）的种子驱动遭遇变体池：
-- - 变体 0 与房间默认 spawns 完全一致（兼容基准回放与调试夹具）；
-- - 变体 1 / 变体 2 在正式与章节男主线按 (seed, attempt, roomKey) 确定性切换敌兵编组与掉落，
--   让每轮护送与倒地重开具备真正的局内战术变化。
____exports.ESCORT_VARIANTS = {escort1 = {____exports.ESCORT1_ROOM.spawns, {{ -- 1029
	x = 760, -- 1033
	y = 0, -- 1033
	h = 84, -- 1033
	depth = 28, -- 1033
	label = "火器手 760 · 上档", -- 1033
	kind = "gunner", -- 1033
	drop = "ammo" -- 1033
}, { -- 1033
	x = 940, -- 1034
	y = 0, -- 1034
	h = 84, -- 1034
	depth = 0, -- 1034
	label = "破障手 940 · 中档", -- 1034
	kind = "breaker", -- 1034
	drop = "wedge" -- 1034
}, { -- 1034
	x = 1140, -- 1035
	y = 0, -- 1035
	h = 84, -- 1035
	depth = -24, -- 1035
	label = "火器手 1140 · 浅档", -- 1035
	kind = "gunner", -- 1035
	drop = "ammo" -- 1035
}, { -- 1035
	x = 1260, -- 1036
	y = 0, -- 1036
	h = 84, -- 1036
	depth = 24, -- 1036
	label = "破障手 1260 · 上档", -- 1036
	kind = "breaker", -- 1036
	drop = "wedge" -- 1036
}}, {{ -- 1036
	x = 800, -- 1039
	y = 0, -- 1039
	h = 84, -- 1039
	depth = 0, -- 1039
	label = "持盾手 800 · 中档", -- 1039
	kind = "shield", -- 1039
	drop = "shield" -- 1039
}, { -- 1039
	x = 1020, -- 1040
	y = 0, -- 1040
	h = 84, -- 1040
	depth = 32, -- 1040
	label = "火器手 1020 · 上档", -- 1040
	kind = "gunner", -- 1040
	drop = "ammo" -- 1040
}, { -- 1040
	x = 1180, -- 1041
	y = 0, -- 1041
	h = 84, -- 1041
	depth = -28, -- 1041
	label = "火器手 1180 · 浅档", -- 1041
	kind = "gunner", -- 1041
	drop = "ammo" -- 1041
}}}, escort2 = {____exports.ESCORT2_ROOM.spawns, {{ -- 1041
	x = 680, -- 1047
	y = 0, -- 1047
	h = 84, -- 1047
	depth = -24, -- 1047
	label = "破障手 680 · 浅档", -- 1047
	kind = "breaker", -- 1047
	drop = "wedge" -- 1047
}, { -- 1047
	x = 920, -- 1048
	y = 0, -- 1048
	h = 84, -- 1048
	depth = 32, -- 1048
	label = "火器手 920 · 上档", -- 1048
	kind = "gunner", -- 1048
	drop = "ammo" -- 1048
}, { -- 1048
	x = 1140, -- 1049
	y = 0, -- 1049
	h = 84, -- 1049
	depth = 20, -- 1049
	label = "破障手 1140 · 上档", -- 1049
	kind = "breaker", -- 1049
	drop = "wedge" -- 1049
}, { -- 1049
	x = 1260, -- 1050
	y = 0, -- 1050
	h = 84, -- 1050
	depth = -20, -- 1050
	label = "火器手 1260 · 浅档", -- 1050
	kind = "gunner", -- 1050
	drop = "ammo" -- 1050
}}, {{ -- 1050
	x = 640, -- 1053
	y = 0, -- 1053
	h = 84, -- 1053
	depth = 32, -- 1053
	label = "火器手 640 · 上档", -- 1053
	kind = "gunner", -- 1053
	drop = "ammo" -- 1053
}, { -- 1053
	x = 880, -- 1054
	y = 0, -- 1054
	h = 84, -- 1054
	depth = 0, -- 1054
	label = "持盾手 880 · 中档", -- 1054
	kind = "shield", -- 1054
	drop = "shield" -- 1054
}, { -- 1054
	x = 1140, -- 1055
	y = 0, -- 1055
	h = 84, -- 1055
	depth = -28, -- 1055
	label = "火器手 1140 · 浅档", -- 1055
	kind = "gunner", -- 1055
	drop = "ammo" -- 1055
}}}, escort4 = {____exports.ESCORT4_ROOM.spawns, {{ -- 1055
	x = 580, -- 1061
	y = 0, -- 1061
	h = 84, -- 1061
	depth = -24, -- 1061
	label = "火器手 580 · 浅档", -- 1061
	kind = "gunner", -- 1061
	drop = "ammo" -- 1061
}, { -- 1061
	x = 780, -- 1062
	y = 0, -- 1062
	h = 84, -- 1062
	depth = 16, -- 1062
	label = "破障手 780 · 中档", -- 1062
	kind = "breaker", -- 1062
	drop = "wedge" -- 1062
}, { -- 1062
	x = 980, -- 1063
	y = 0, -- 1063
	h = 84, -- 1063
	depth = -16, -- 1063
	label = "持盾手 980 · 浅档", -- 1063
	kind = "shield", -- 1063
	drop = "shield" -- 1063
}, { -- 1063
	x = 1140, -- 1064
	y = 0, -- 1064
	h = 84, -- 1064
	depth = 28, -- 1064
	label = "火器手 1140 · 上档", -- 1064
	kind = "gunner", -- 1064
	drop = "ammo" -- 1064
}}, {{ -- 1064
	x = 640, -- 1067
	y = 0, -- 1067
	h = 84, -- 1067
	depth = 16, -- 1067
	label = "持盾手 640 · 中档", -- 1067
	kind = "shield", -- 1067
	drop = "shield" -- 1067
}, { -- 1067
	x = 820, -- 1068
	y = 0, -- 1068
	h = 84, -- 1068
	depth = -28, -- 1068
	label = "火器手 820 · 浅档", -- 1068
	kind = "gunner", -- 1068
	drop = "ammo" -- 1068
}, { -- 1068
	x = 1020, -- 1069
	y = 0, -- 1069
	h = 84, -- 1069
	depth = 0, -- 1069
	label = "破障手 1020 · 中档", -- 1069
	kind = "breaker", -- 1069
	drop = "wedge" -- 1069
}, { -- 1069
	x = 1180, -- 1070
	y = 0, -- 1070
	h = 84, -- 1070
	depth = 28, -- 1070
	label = "火器手 1180 · 上档", -- 1070
	kind = "gunner", -- 1070
	drop = "ammo" -- 1070
}}}, escort5 = {____exports.ESCORT5_ROOM.spawns, {{ -- 1070
	x = 520, -- 1076
	y = 0, -- 1076
	h = 84, -- 1076
	depth = -24, -- 1076
	label = "火器手 520 · 浅档", -- 1076
	kind = "gunner", -- 1076
	drop = "ammo" -- 1076
}, { -- 1076
	x = 740, -- 1077
	y = 0, -- 1077
	h = 84, -- 1077
	depth = 16, -- 1077
	label = "持盾手 740 · 中档", -- 1077
	kind = "shield", -- 1077
	drop = "shield" -- 1077
}, { -- 1077
	x = 920, -- 1078
	y = 0, -- 1078
	h = 84, -- 1078
	depth = -20, -- 1078
	label = "破障手 920 · 浅档", -- 1078
	kind = "breaker", -- 1078
	drop = "wedge" -- 1078
}, { -- 1078
	x = 1100, -- 1079
	y = 0, -- 1079
	h = 84, -- 1079
	depth = 28, -- 1079
	label = "火器手 1100 · 上档", -- 1079
	kind = "gunner", -- 1079
	drop = "ammo" -- 1079
}}, {{ -- 1079
	x = 580, -- 1082
	y = 0, -- 1082
	h = 84, -- 1082
	depth = 0, -- 1082
	label = "持盾手 580 · 中档", -- 1082
	kind = "shield", -- 1082
	drop = "shield" -- 1082
}, { -- 1082
	x = 760, -- 1083
	y = 0, -- 1083
	h = 84, -- 1083
	depth = 32, -- 1083
	label = "火器手 760 · 上档", -- 1083
	kind = "gunner", -- 1083
	drop = "ammo" -- 1083
}, { -- 1083
	x = 940, -- 1084
	y = 0, -- 1084
	h = 84, -- 1084
	depth = -28, -- 1084
	label = "火器手 940 · 浅档", -- 1084
	kind = "gunner", -- 1084
	drop = "ammo" -- 1084
}, { -- 1084
	x = 1100, -- 1085
	y = 0, -- 1085
	h = 84, -- 1085
	depth = 16, -- 1085
	label = "持盾手 1100 · 中档", -- 1085
	kind = "shield", -- 1085
	drop = "shield" -- 1085
}}}} -- 1085
--- S1 十字街：同一个街口先教单方向火器，再让破障手从街角压近。
-- 外檐线与布行线都从这里的出口分叉；井背是退回点，窗台是可选的翻窗捷径。
____exports.S1_CROSSROAD = { -- 1094
	key = "s1-crossroad", -- 1095
	name = "S1 · 十字街", -- 1096
	caption = "井背 → 摊后窄道 → 街角。可踏上铺前石台观察街口，也可走旁边的平路。", -- 1097
	originX = 0, -- 1098
	minX = 0, -- 1099
	maxX = 1600, -- 1100
	height = 220, -- 1101
	depth = LANE_ROAD, -- 1102
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 1103
	solids = { -- 1104
		{ -- 1105
			x = 180, -- 1105
			w = 88, -- 1105
			h = 56, -- 1105
			y = 0, -- 1105
			label = "井背 180–268 · 高 56", -- 1105
			lanes = {"lower"}, -- 1105
			art = "cover_stone", -- 1105
			id = "s1_well" -- 1105
		}, -- 1105
		{ -- 1106
			x = 360, -- 1106
			w = 160, -- 1106
			h = 44, -- 1106
			y = 0, -- 1106
			label = "摊后柜台 360–520 · 高 44", -- 1106
			lanes = {"lower", "middle"}, -- 1106
			art = "cover_wood" -- 1106
		}, -- 1106
		{ -- 1107
			x = 620, -- 1107
			w = 44, -- 1107
			h = 24, -- 1107
			y = 0, -- 1107
			label = "观察转角石基 620–664 · 高 24", -- 1107
			lanes = {"lower"} -- 1107
		}, -- 1107
		{ -- 1108
			x = 1130, -- 1108
			w = 20, -- 1108
			h = 120, -- 1108
			y = 0, -- 1108
			label = "窗柱左", -- 1108
			lanes = {"lower"}, -- 1108
			art = "wall" -- 1108
		}, -- 1108
		{ -- 1109
			x = 1150, -- 1109
			w = 80, -- 1109
			h = 44, -- 1109
			y = 0, -- 1109
			label = "窗台 1150–1230 · 高 44", -- 1109
			lanes = {"lower"} -- 1109
		}, -- 1109
		{ -- 1110
			x = 1230, -- 1110
			w = 20, -- 1110
			h = 120, -- 1110
			y = 0, -- 1110
			label = "窗柱右", -- 1110
			lanes = {"lower"}, -- 1110
			art = "wall" -- 1110
		}, -- 1110
		{ -- 1111
			x = 1460, -- 1111
			w = 40, -- 1111
			h = 140, -- 1111
			y = 0, -- 1111
			label = "街尾门柱", -- 1111
			lanes = {"lower", "upper"}, -- 1111
			art = "gate_post" -- 1111
		} -- 1111
	}, -- 1111
	zones = {{ -- 1113
		x0 = 700, -- 1113
		x1 = 960, -- 1113
		y = 0, -- 1113
		h = 150, -- 1113
		tint = 1, -- 1113
		label = "街角交火 700–960" -- 1113
	}}, -- 1113
	arch = { -- 1114
		x0 = 0, -- 1114
		x1 = 0, -- 1114
		y = 0, -- 1114
		h = 0, -- 1114
		label = "" -- 1114
	}, -- 1114
	stairs = {{ -- 1115
		x0 = 900, -- 1116
		x1 = 982, -- 1116
		y0 = 0, -- 1116
		y1 = 40, -- 1116
		steps = 3, -- 1116
		label = "铺前石台 · 上阶", -- 1116
		lanes = {"middle"} -- 1116
	}, { -- 1116
		x0 = 982, -- 1117
		x1 = 1052, -- 1117
		y0 = 40, -- 1117
		y1 = 40, -- 1117
		steps = 1, -- 1117
		label = "铺前石台 · 观察位", -- 1117
		lanes = {"middle"} -- 1117
	}, { -- 1117
		x0 = 1052, -- 1118
		x1 = 1130, -- 1118
		y0 = 40, -- 1118
		y1 = 0, -- 1118
		steps = 3, -- 1118
		label = "铺前石台 · 下阶", -- 1118
		lanes = {"middle"} -- 1118
	}}, -- 1118
	cart = NO_CART, -- 1120
	spawns = {{ -- 1121
		x = 760, -- 1122
		y = 0, -- 1122
		h = 84, -- 1122
		depth = 32, -- 1122
		label = "单方向火器手 760", -- 1122
		kind = "gunner", -- 1122
		drop = "ammo" -- 1122
	}, { -- 1122
		x = 880, -- 1123
		y = 0, -- 1123
		h = 84, -- 1123
		label = "街角压近者 880", -- 1123
		kind = "breaker", -- 1123
		drop = "wedge" -- 1123
	}}, -- 1123
	marks = {{x = 220, y = 0, kind = 1, label = "井背安全点 220"}, {x = 640, y = 0, kind = 0, label = "观察转角 640"}, {x = 1190, y = 0, kind = 0, label = "窗台捷径 1190"}, {x = 1500, y = 0, kind = 0, label = "出口 1500"}}, -- 1125
	dims = {{x0 = 180, x1 = 268, text = "井 88"}, {x0 = 360, x1 = 520, text = "柜台 160"}, {x0 = 900, x1 = 1130, text = "铺前石台 · 高 40"}}, -- 1131
	companion = {waitX = 220, waitDepth = -32, joinX = 900}, -- 1136
	campaign = { -- 1137
		chapter = "S", -- 1137
		act = 1, -- 1137
		budget = 210, -- 1137
		goal = "reach_exit", -- 1137
		next = "s2-drygoods", -- 1137
		exitX = 1500, -- 1137
		checkpoint = 1 -- 1137
	} -- 1137
} -- 1137
--- 布行门牌：整条巷口的一道木门板，拉开前不能通过。
____exports.DRYGOODS_WINDOW = { -- 1141
	x = 560, -- 1142
	width = 116, -- 1142
	sill = 6, -- 1142
	height = 106, -- 1142
	lift = 112, -- 1142
	dropTicks = 12, -- 1142
	jamb = 10 -- 1142
} -- 1142
--- S2：外檐与布行两路同通牌楼，但都要先拉开挡在巷口的布行门牌。
____exports.S2_DRYGOODS = { -- 1146
	key = "s2-drygoods", -- 1147
	name = "S2 · 布行与外檐", -- 1148
	caption = "近檐：檐柱短跨、薄木摊挡、装卸面。远帘：染布架入内、绕柜、放窗板、后仓折回。两路同通牌楼。", -- 1149
	originX = 1600, -- 1150
	minX = 0, -- 1151
	maxX = 1800, -- 1152
	height = 230, -- 1153
	depth = LANE_ROAD, -- 1154
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1155
	pickups = {{ -- 1156
		id = "s2_scrap_1", -- 1157
		kind = "scrap", -- 1157
		x = 520, -- 1157
		y = 0, -- 1157
		depth = 0, -- 1157
		label = "废木料 · 薄木摊挡脚下" -- 1157
	}, { -- 1157
		id = "s2_scrap_2", -- 1158
		kind = "scrap", -- 1158
		x = 760, -- 1158
		y = 0, -- 1158
		depth = 0, -- 1158
		label = "废木料 · 装卸面旁" -- 1158
	}}, -- 1158
	solids = { -- 1160
		{ -- 1161
			x = 100, -- 1161
			w = 24, -- 1161
			h = 130, -- 1161
			y = 0, -- 1161
			label = "檐柱 100", -- 1161
			lanes = {"middle"}, -- 1161
			art = "cover_wood" -- 1161
		}, -- 1161
		{ -- 1162
			x = 240, -- 1162
			w = 24, -- 1162
			h = 130, -- 1162
			y = 0, -- 1162
			label = "檐柱 240", -- 1162
			lanes = {"middle"}, -- 1162
			art = "cover_wood" -- 1162
		}, -- 1162
		{ -- 1163
			x = 460, -- 1164
			w = 100, -- 1164
			h = 48, -- 1164
			y = 0, -- 1164
			label = "薄木摊挡 460–560 · 高 48", -- 1164
			lanes = {"middle", "upper"}, -- 1164
			art = "thin_wood", -- 1165
			id = "s2_wood", -- 1165
			breakable = {kind = "thin_wood", hp = 2, wedgeHp = 1} -- 1165
		}, -- 1165
		{ -- 1167
			x = 800, -- 1167
			w = 140, -- 1167
			h = 32, -- 1167
			y = 0, -- 1167
			label = "转角装卸面 800–940 · 高 32", -- 1167
			lanes = {"middle"} -- 1167
		}, -- 1167
		{ -- 1168
			x = 340, -- 1168
			w = 120, -- 1168
			h = 44, -- 1168
			y = 0, -- 1168
			label = "布行柜台 340–460 · 高 44", -- 1168
			lanes = {"upper"}, -- 1168
			art = "cover_wood" -- 1168
		}, -- 1168
		{ -- 1169
			x = ____exports.DRYGOODS_WINDOW.x, -- 1170
			w = ____exports.DRYGOODS_WINDOW.width, -- 1170
			h = ____exports.DRYGOODS_WINDOW.height + ____exports.DRYGOODS_WINDOW.sill, -- 1170
			y = 0, -- 1171
			label = "布行门牌 · 挡住巷口", -- 1171
			id = "s2_board", -- 1171
			sealsRoad = true, -- 1171
			art = "board", -- 1172
			interact = {kind = "open_board", reach = 58} -- 1172
		}, -- 1172
		{ -- 1174
			x = 1560, -- 1174
			w = 30, -- 1174
			h = 150, -- 1174
			y = 0, -- 1174
			label = "牌楼左柱", -- 1174
			lanes = {"lower", "upper"}, -- 1174
			art = "gate_post" -- 1174
		}, -- 1174
		{ -- 1175
			x = 1700, -- 1175
			w = 30, -- 1175
			h = 150, -- 1175
			y = 0, -- 1175
			label = "牌楼右柱", -- 1175
			lanes = {"lower", "upper"}, -- 1175
			art = "gate_post" -- 1175
		} -- 1175
	}, -- 1175
	zones = {{ -- 1177
		x0 = 700, -- 1177
		x1 = 1300, -- 1177
		y = 0, -- 1177
		h = 150, -- 1177
		tint = 1, -- 1177
		label = "转角装卸面交火 800–1200" -- 1177
	}}, -- 1177
	arch = { -- 1178
		x0 = 0, -- 1178
		x1 = 0, -- 1178
		y = 0, -- 1178
		h = 0, -- 1178
		label = "" -- 1178
	}, -- 1178
	stairs = {}, -- 1179
	cart = NO_CART, -- 1180
	spawns = {{ -- 1181
		x = 940, -- 1182
		y = 0, -- 1182
		h = 84, -- 1182
		depth = 0, -- 1182
		label = "持盾手 940", -- 1182
		kind = "shield", -- 1182
		shieldHp = 2, -- 1182
		drop = "shield" -- 1182
	}, { -- 1182
		x = 1060, -- 1183
		y = 0, -- 1183
		h = 84, -- 1183
		depth = 32, -- 1183
		label = "远侧火器手 1060", -- 1183
		kind = "gunner", -- 1183
		drop = "ammo" -- 1183
	}, { -- 1183
		x = 1140, -- 1184
		y = 0, -- 1184
		h = 84, -- 1184
		depth = 0, -- 1184
		label = "破障手 1140", -- 1184
		kind = "breaker", -- 1184
		drop = "wedge" -- 1184
	}}, -- 1184
	marks = {{x = 700, y = 0, kind = 1, label = "门板后等待位 700"}, {x = 980, y = 0, kind = 0, label = "后仓汇合口 980"}, {x = 1740, y = 0, kind = 0, label = "牌楼出口 1740"}}, -- 1186
	dims = {{x0 = 100, x1 = 124, text = "檐柱 24"}, {x0 = 460, x1 = 560, text = "摊挡 100"}, {x0 = 560, x1 = 676, text = "门牌 116"}, {x0 = 800, x1 = 940, text = "装卸面 140"}}, -- 1191
	companion = {waitX = 700, waitDepth = 32, joinX = 980, followAfter = "open_board"}, -- 1197
	campaign = { -- 1198
		chapter = "S", -- 1198
		act = 2, -- 1198
		budget = 390, -- 1198
		goal = "reach_exit", -- 1198
		next = "s3-archway", -- 1198
		exitX = 1740, -- 1198
		checkpoint = 2 -- 1198
	} -- 1198
} -- 1198
--- S3 牌楼后巷：外檐线从低处进、布行线从高处进，两条入口在墙脚汇合。
-- 装卸坡可先上去看同一堆粮袋的敌位，再退半层接小满；也可以沿墙脚直接绕。
____exports.S3_ARCHWAY = { -- 1205
	key = "s3-archway", -- 1206
	name = "S3 · 牌楼后巷", -- 1207
	caption = "两高度入口看同一粮袋。登装卸坡看敌位再退半层接人，或沿墙脚绕走；候检门前两人停。", -- 1208
	originX = 3400, -- 1209
	minX = 0, -- 1210
	maxX = 1400, -- 1211
	height = 230, -- 1212
	depth = LANE_ROAD, -- 1213
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1214
	solids = { -- 1215
		{ -- 1216
			x = 0, -- 1216
			w = 180, -- 1216
			h = 32, -- 1216
			y = 0, -- 1216
			label = "高处进口台 0–180 · 高 32", -- 1216
			lanes = {"upper"}, -- 1216
			id = "s3_entry_platform" -- 1216
		}, -- 1216
		{ -- 1217
			x = 380, -- 1217
			w = 140, -- 1217
			h = 64, -- 1217
			y = 0, -- 1217
			label = "装卸高台 380–520 · 高 64", -- 1217
			lanes = {"upper"}, -- 1217
			id = "s3_dock" -- 1217
		}, -- 1217
		{ -- 1218
			x = 560, -- 1218
			w = 160, -- 1218
			h = 48, -- 1218
			y = 0, -- 1218
			label = "粮袋堆 560–720 · 高 48", -- 1218
			lanes = {"lower", "middle"}, -- 1218
			id = "s3_sacks" -- 1218
		}, -- 1218
		{ -- 1219
			x = 1260, -- 1219
			w = 30, -- 1219
			h = 140, -- 1219
			y = 0, -- 1219
			label = "候检门左柱", -- 1219
			lanes = {"lower", "upper"}, -- 1219
			art = "gate_post", -- 1219
			id = "s3_gate_left" -- 1219
		}, -- 1219
		{ -- 1220
			x = 1330, -- 1220
			w = 30, -- 1220
			h = 140, -- 1220
			y = 0, -- 1220
			label = "候检门右柱", -- 1220
			lanes = {"lower", "upper"}, -- 1220
			art = "gate_post", -- 1220
			id = "s3_gate_right" -- 1220
		} -- 1220
	}, -- 1220
	zones = {{ -- 1222
		x0 = 780, -- 1222
		x1 = 1060, -- 1222
		y = 0, -- 1222
		h = 150, -- 1222
		tint = 1, -- 1222
		label = "后巷交火 780–1060" -- 1222
	}}, -- 1222
	arch = { -- 1223
		x0 = 0, -- 1223
		x1 = 0, -- 1223
		y = 0, -- 1223
		h = 0, -- 1223
		label = "" -- 1223
	}, -- 1223
	stairs = {{ -- 1224
		x0 = 180, -- 1225
		x1 = 260, -- 1225
		y0 = 32, -- 1225
		y1 = 0, -- 1225
		steps = 4, -- 1225
		label = "进口台阶（台基下巷）", -- 1225
		lanes = {"upper"} -- 1225
	}, { -- 1225
		x0 = 260, -- 1226
		x1 = 380, -- 1226
		y0 = 0, -- 1226
		y1 = 64, -- 1226
		steps = 6, -- 1226
		label = "装卸坡 260–380 · 高 64", -- 1226
		lanes = {"upper"} -- 1226
	}}, -- 1226
	cart = NO_CART, -- 1228
	spawns = {{ -- 1229
		x = 860, -- 1230
		y = 0, -- 1230
		h = 84, -- 1230
		depth = 32, -- 1230
		label = "高处火器手 860", -- 1230
		kind = "gunner", -- 1230
		drop = "ammo" -- 1230
	}, { -- 1230
		x = 980, -- 1231
		y = 0, -- 1231
		h = 84, -- 1231
		depth = 0, -- 1231
		label = "墙脚火器手 980", -- 1231
		kind = "gunner", -- 1231
		drop = "ammo" -- 1231
	}}, -- 1231
	marks = {{x = 440, y = 0, kind = 0, label = "装卸坡观察位 440"}, {x = 620, y = 0, kind = 1, label = "粮袋后安全点 620"}, {x = 1300, y = 0, kind = 0, label = "候检门前 1300"}}, -- 1233
	dims = {{x0 = 260, x1 = 380, text = "装卸坡 120"}, {x0 = 560, x1 = 720, text = "粮袋 160"}}, -- 1238
	companion = {waitX = 620, waitDepth = 0, joinX = 1240}, -- 1239
	campaign = { -- 1240
		chapter = "S", -- 1240
		act = 3, -- 1240
		budget = 180, -- 1240
		goal = "reach_exit", -- 1240
		next = "c1-yard", -- 1240
		exitX = 1320, -- 1240
		checkpoint = 3 -- 1240
	} -- 1240
} -- 1240
--- C1 候检院：侧门横闩在门背，粮棚可见但被队栏、查验台与棚柱交错挡住。
-- 绕缺口进栏，截断压近者或穿查验台后到棚口；正面看门，转到背面才抬得动闩。
____exports.C1_YARD = { -- 1247
	key = "c1-yard", -- 1248
	name = "C1 · 候检院", -- 1249
	caption = "队栏与查验台把粮棚切成几段。绕缺口进栏，压近者会截断通路；侧门横闩要转到门背才抬得动。", -- 1250
	originX = 4800, -- 1251
	minX = 0, -- 1252
	maxX = 1900, -- 1253
	height = 240, -- 1254
	depth = LANE_ROAD, -- 1255
	floors = {{y = 0, x0 = 0, x1 = 1900}}, -- 1256
	solids = { -- 1257
		{ -- 1258
			x = 280, -- 1258
			w = 340, -- 1258
			h = 28, -- 1258
			y = 0, -- 1258
			label = "候检队栏 280–620 · 高 28", -- 1258
			lanes = {"lower", "middle"}, -- 1258
			art = "fence" -- 1258
		}, -- 1258
		{ -- 1259
			x = 820, -- 1259
			w = 180, -- 1259
			h = 44, -- 1259
			y = 0, -- 1259
			label = "查验台 820–1000 · 高 44", -- 1259
			lanes = {"lower", "middle"} -- 1259
		}, -- 1259
		{ -- 1260
			x = 1100, -- 1260
			w = 40, -- 1260
			h = 150, -- 1260
			y = 0, -- 1260
			label = "棚柱 1100–1140", -- 1260
			lanes = {"lower", "middle"}, -- 1260
			art = "cover_wood" -- 1260
		}, -- 1260
		{ -- 1261
			x = 1240, -- 1261
			w = 40, -- 1261
			h = 150, -- 1261
			y = 0, -- 1261
			label = "棚柱 1240–1280", -- 1261
			lanes = {"lower", "middle"}, -- 1261
			art = "cover_wood" -- 1261
		}, -- 1261
		{ -- 1262
			x = 1600, -- 1262
			w = 160, -- 1262
			h = 48, -- 1262
			y = 0, -- 1262
			label = "粮棚袋堆 1600–1760 · 高 48", -- 1262
			lanes = {"lower", "middle"} -- 1262
		}, -- 1262
		{ -- 1263
			x = 1780, -- 1263
			w = 50, -- 1263
			h = 150, -- 1263
			y = 0, -- 1263
			label = "侧门 1780–1830", -- 1263
			depth = LANE_ROAD, -- 1263
			art = "wall", -- 1263
			id = "c1_door", -- 1263
			sealsRoad = true -- 1263
		}, -- 1263
		{ -- 1264
			x = 1755, -- 1265
			w = 30, -- 1265
			h = 24, -- 1265
			y = 40, -- 1265
			label = "侧门横闩（门框上侧）", -- 1265
			lanes = {"upper"}, -- 1265
			art = "latch", -- 1266
			id = "c1_latch", -- 1266
			interact = {kind = "raise_latch", reach = 56} -- 1266
		} -- 1266
	}, -- 1266
	zones = {{ -- 1269
		x0 = 760, -- 1269
		x1 = 1080, -- 1269
		y = 0, -- 1269
		h = 150, -- 1269
		tint = 1, -- 1269
		label = "查验台截断 820–1000" -- 1269
	}}, -- 1269
	arch = { -- 1270
		x0 = 0, -- 1270
		x1 = 0, -- 1270
		y = 0, -- 1270
		h = 0, -- 1270
		label = "" -- 1270
	}, -- 1270
	stairs = {}, -- 1271
	cart = NO_CART, -- 1272
	spawns = {{ -- 1273
		x = 900, -- 1274
		y = 0, -- 1274
		h = 84, -- 1274
		depth = 0, -- 1274
		label = "截断压近者 900", -- 1274
		kind = "breaker", -- 1274
		drop = "wedge" -- 1274
	}, { -- 1274
		x = 1200, -- 1275
		y = 0, -- 1275
		h = 84, -- 1275
		depth = 32, -- 1275
		label = "棚柱后火器手 1200", -- 1275
		kind = "gunner", -- 1275
		drop = "ammo" -- 1275
	}}, -- 1275
	marks = {{x = 1000, y = 0, kind = 1, label = "查验台后等待位 1000"}, {x = 1700, y = 0, kind = 0, label = "侧门正面 1700"}, {x = 1860, y = 0, kind = 0, label = "门背出口 1860"}}, -- 1277
	dims = {{x0 = 820, x1 = 1000, text = "查验台 180"}, {x0 = 1780, x1 = 1830, text = "侧门 50"}}, -- 1282
	companion = {waitX = 1000, waitDepth = 0, joinX = 1700, followAfter = "raise_latch"}, -- 1283
	campaign = { -- 1284
		chapter = "C", -- 1284
		act = 1, -- 1284
		budget = 270, -- 1284
		goal = "raise_latch", -- 1284
		next = "c2-granary", -- 1284
		exitX = 1860, -- 1284
		checkpoint = 4 -- 1284
	} -- 1284
} -- 1284
--- C2 军粮棚：粮袋安全区居中，远柱木帘与近侧车轨分列。
-- 有残盾可以在暴露轨段架起来挡一发；空手路线先绕上远柱放帘，再回来握车柄。
____exports.C2_GRANARY = { -- 1291
	key = "c2-granary", -- 1292
	name = "C2 · 军粮棚", -- 1293
	caption = "空筐围挡、暴露轨段与远柱木帘。先绕上远柱放帘，或架残盾，再握车柄把车推入轮窝并抬连杆闩。", -- 1294
	originX = 6700, -- 1295
	minX = 0, -- 1296
	maxX = 1800, -- 1297
	height = 240, -- 1298
	depth = LANE_ROAD, -- 1299
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1300
	solids = { -- 1301
		{ -- 1302
			x = 900, -- 1303
			w = 76, -- 1303
			h = 44, -- 1303
			y = 0, -- 1303
			label = "空筐围挡 900–976 · 高 44", -- 1303
			lanes = {"lower", "middle"}, -- 1303
			art = "basket_wall", -- 1304
			id = "c2_basket", -- 1304
			breakable = {kind = "basket_wall", hp = 2, wedgeable = false} -- 1304
		}, -- 1304
		{ -- 1306
			x = 600, -- 1306
			w = 300, -- 1306
			h = 48, -- 1306
			y = 0, -- 1306
			label = "粮袋安全区 600–900 · 高 48", -- 1306
			lanes = {"lower", "middle"} -- 1306
		}, -- 1306
		{ -- 1307
			x = 980, -- 1307
			w = 40, -- 1307
			h = 24, -- 1307
			y = 0, -- 1307
			label = "棚口下轨台 980–1020 · 高 24", -- 1307
			lanes = {"lower", "middle"} -- 1307
		}, -- 1307
		{ -- 1308
			x = 1200, -- 1309
			w = 40, -- 1309
			h = 150, -- 1309
			y = 0, -- 1309
			label = "远柱 1200–1240 · 高 150", -- 1309
			lanes = {"upper"}, -- 1309
			art = "cover_wood", -- 1310
			id = "c2_post", -- 1310
			interact = {kind = "lower_curtain", reach = 46} -- 1310
		}, -- 1310
		{ -- 1312
			x = 1240, -- 1313
			w = 120, -- 1313
			h = 120, -- 1313
			y = 24, -- 1313
			label = "木帘落点 1240–1360", -- 1313
			lanes = {"lower", "middle"}, -- 1313
			art = "curtain", -- 1314
			soft = true, -- 1314
			id = "c2_curtain", -- 1314
			hidden = true -- 1314
		}, -- 1314
		{ -- 1316
			x = 1560, -- 1317
			w = 30, -- 1317
			h = 24, -- 1317
			y = 40, -- 1317
			label = "连杆抬闩 1560–1590", -- 1317
			lanes = {"middle"}, -- 1317
			art = "latch", -- 1318
			id = "c2_latch", -- 1318
			interact = {kind = "raise_latch", reach = 50} -- 1318
		}, -- 1318
		{ -- 1320
			x = 1720, -- 1320
			w = 30, -- 1320
			h = 150, -- 1320
			y = 0, -- 1320
			label = "棚尾门柱", -- 1320
			lanes = {"lower", "upper"}, -- 1320
			art = "gate_post" -- 1320
		} -- 1320
	}, -- 1320
	zones = {{ -- 1322
		x0 = 1000, -- 1322
		x1 = 1200, -- 1322
		y = 0, -- 1322
		h = 150, -- 1322
		tint = 1, -- 1322
		label = "暴露轨段 1000–1200" -- 1322
	}}, -- 1322
	arch = { -- 1323
		x0 = 0, -- 1323
		x1 = 0, -- 1323
		y = 0, -- 1323
		h = 0, -- 1323
		label = "" -- 1323
	}, -- 1323
	stairs = {}, -- 1324
	cart = { -- 1325
		startX = 1150, -- 1326
		endX = 1500, -- 1326
		baseY = 0, -- 1326
		depth = 0, -- 1326
		bodyW = 48, -- 1326
		bodyH = 26, -- 1326
		wheelR = 12, -- 1326
		handleOffset = -50, -- 1326
		clothSide = -1 -- 1326
	}, -- 1326
	spawns = {{ -- 1328
		x = 1580, -- 1329
		y = 0, -- 1329
		h = 84, -- 1329
		depth = 0, -- 1329
		label = "棚尾火器手 1580", -- 1329
		kind = "gunner", -- 1329
		drop = "ammo" -- 1329
	}, { -- 1329
		x = 1340, -- 1330
		y = 0, -- 1330
		h = 84, -- 1330
		depth = 32, -- 1330
		label = "远侧持盾手 1340", -- 1330
		kind = "shield", -- 1330
		shieldHp = 2, -- 1330
		drop = "shield" -- 1330
	}}, -- 1330
	marks = {{x = 760, y = 0, kind = 1, label = "袋堆后等待位 760"}, {x = 1100, y = 0, kind = 0, label = "车柄 1100"}, {x = 1500, y = 0, kind = 0, label = "轮窝 1500"}, {x = 1700, y = 0, kind = 0, label = "棚尾出口 1700"}}, -- 1332
	dims = {{x0 = 1150, x1 = 1500, text = "推车 350"}, {x0 = 1240, x1 = 1360, text = "木帘 120"}}, -- 1338
	companion = {waitX = 760, waitDepth = 0, joinX = 1700}, -- 1339
	campaign = { -- 1340
		chapter = "C", -- 1340
		act = 2, -- 1340
		budget = 360, -- 1340
		goal = "dock_cart", -- 1340
		exitX = 1700, -- 1340
		checkpoint = 5 -- 1340
	} -- 1340
} -- 1340
____exports.CAMPAIGN_ROOMS = { -- 1343
	____exports.S1_CROSSROAD, -- 1343
	____exports.S2_DRYGOODS, -- 1343
	____exports.S3_ARCHWAY, -- 1343
	____exports.C1_YARD, -- 1343
	____exports.C2_GRANARY -- 1343
} -- 1343
____exports.ROOMS = { -- 1351
	____exports.PROLOGUE_ROOM, -- 1351
	____exports.STREET_ROOM, -- 1351
	____exports.S1_CROSSROAD, -- 1351
	____exports.S2_DRYGOODS, -- 1351
	____exports.S3_ARCHWAY, -- 1351
	____exports.C1_YARD, -- 1351
	____exports.C2_GRANARY, -- 1351
	____exports.CHECKPOINT_ROOM, -- 1351
	____exports.GATE_ROOM, -- 1351
	____exports.GATE_PATH_ROOM, -- 1351
	____exports.ESCORT1_ROOM, -- 1351
	____exports.ESCORT2_ROOM, -- 1351
	____exports.ESCORT3_ROOM, -- 1351
	____exports.ESCORT4_ROOM, -- 1351
	____exports.ESCORT5_ROOM, -- 1351
	____exports.OUTSIDE_ROOM, -- 1351
	____exports.VILLAGE_ROOM, -- 1351
	____exports.FOREST_ROOM, -- 1351
	____exports.TOWER_ROOM, -- 1351
	____exports.MUSEUM_ROOM -- 1351
} -- 1351
--- 房边的建筑仍是边界，不视作路中可绕行的单件家具。
local function sealsRoad(solid, room) -- 1375
	return solid.sealsRoad == true or solid.depth == nil and solid.lanes == nil and (solid.x <= room.minX or solid.x + solid.w >= room.maxX) or solid.art == "wall" and (solid.x <= room.minX or solid.x + solid.w >= room.maxX) -- 1376
end -- 1375
local function placeSolids(room) -- 1381
	local blocks = {} -- 1382
	for ____, solid in ipairs(room.solids) do -- 1383
		local x = solid.x + room.originX -- 1384
		local road = room.depth -- 1385
		local sealed = sealsRoad(solid, room) -- 1386
		if road ~= nil and solid.lanes ~= nil then -- 1386
			for ____, depth in ipairs(laneFootprints(solid.lanes)) do -- 1388
				blocks[#blocks + 1] = __TS__ObjectAssign( -- 1389
					{}, -- 1389
					solid, -- 1389
					{ -- 1389
						x = x, -- 1389
						depth = sealed and depth or propFootprint(road, depth), -- 1389
						lanes = nil -- 1389
					} -- 1389
				) -- 1389
			end -- 1389
		elseif road ~= nil and not sealed and solid.depth ~= nil then -- 1389
			blocks[#blocks + 1] = __TS__ObjectAssign( -- 1392
				{}, -- 1392
				solid, -- 1392
				{ -- 1392
					x = x, -- 1392
					depth = propFootprint(road, solid.depth) -- 1392
				} -- 1392
			) -- 1392
		else -- 1392
			blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x, sealsRoad = sealed}) -- 1395
		end -- 1395
	end -- 1395
	return blocks -- 1398
end -- 1381
local function placeStairs(room) -- 1401
	local out = {} -- 1402
	for ____, stair in ipairs(room.stairs) do -- 1403
		local x0 = stair.x0 + room.originX -- 1404
		local x1 = stair.x1 + room.originX -- 1405
		if room.depth ~= nil and stair.lanes ~= nil then -- 1405
			for ____, depth in ipairs(laneFootprints(stair.lanes)) do -- 1407
				out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1, depth = depth, lanes = nil}) -- 1408
			end -- 1408
		else -- 1408
			out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1}) -- 1411
		end -- 1411
	end -- 1411
	return out -- 1414
end -- 1401
--- 把段内坐标搬进世界坐标：只加 originX，段内锚点一律不改。
-- 返回新对象，`rooms.ts` 里的常量保持可读的段内读数。
function ____exports.withOrigin(room) -- 1421
	local ox = room.originX -- 1422
	if ox == 0 then -- 1422
		return room.depth == nil and room or __TS__ObjectAssign( -- 1424
			{}, -- 1424
			room, -- 1424
			{ -- 1424
				solids = placeSolids(room), -- 1424
				stairs = placeStairs(room) -- 1424
			} -- 1424
		) -- 1424
	end -- 1424
	local function shift(x) -- 1426
		return x + ox -- 1426
	end -- 1426
	local ____room_key_12 = room.key -- 1428
	local ____room_name_13 = room.name -- 1429
	local ____room_caption_14 = room.caption -- 1430
	local ____shift_result_15 = shift(room.minX) -- 1432
	local ____shift_result_16 = shift(room.maxX) -- 1433
	local ____room_height_17 = room.height -- 1434
	local ____room_depth_18 = room.depth -- 1435
	local ____TS__ArrayMap_result_19 = __TS__ArrayMap( -- 1436
		room.floors, -- 1436
		function(____, f) return { -- 1436
			y = f.y, -- 1436
			x0 = shift(f.x0), -- 1436
			x1 = shift(f.x1) -- 1436
		} end -- 1436
	) -- 1436
	local ____placeSolids_result_20 = placeSolids(room) -- 1437
	local ____TS__ArrayMap_result_21 = __TS__ArrayMap( -- 1438
		room.zones, -- 1438
		function(____, z) return { -- 1438
			x0 = shift(z.x0), -- 1438
			x1 = shift(z.x1), -- 1438
			y = z.y, -- 1438
			h = z.h, -- 1438
			tint = z.tint, -- 1438
			label = z.label -- 1438
		} end -- 1438
	) -- 1438
	local ____temp_22 = { -- 1439
		x0 = shift(room.arch.x0), -- 1439
		x1 = shift(room.arch.x1), -- 1439
		y = room.arch.y, -- 1439
		h = room.arch.h, -- 1439
		label = room.arch.label -- 1439
	} -- 1439
	local ____placeStairs_result_23 = placeStairs(room) -- 1440
	local ____TS__ObjectAssign_result_24 = __TS__ObjectAssign( -- 1441
		{}, -- 1441
		room.cart, -- 1442
		{ -- 1441
			startX = shift(room.cart.startX), -- 1443
			endX = shift(room.cart.endX) -- 1444
		} -- 1444
	) -- 1444
	local ____TS__ArrayMap_result_25 = __TS__ArrayMap( -- 1446
		room.spawns, -- 1446
		function(____, s) return __TS__ObjectAssign( -- 1446
			{}, -- 1446
			s, -- 1446
			{x = shift(s.x)} -- 1446
		) end -- 1446
	) -- 1446
	local ____TS__ArrayMap_result_26 = __TS__ArrayMap( -- 1447
		room.marks, -- 1447
		function(____, m) return { -- 1447
			x = shift(m.x), -- 1447
			y = m.y, -- 1447
			kind = m.kind, -- 1447
			label = m.label -- 1447
		} end -- 1447
	) -- 1447
	local ____TS__ArrayMap_result_27 = __TS__ArrayMap( -- 1448
		room.dims, -- 1448
		function(____, d) return { -- 1448
			x0 = shift(d.x0), -- 1448
			x1 = shift(d.x1), -- 1448
			text = d.text -- 1448
		} end -- 1448
	) -- 1448
	local ____temp_0 -- 1449
	if room.scavenger == nil then -- 1449
		____temp_0 = nil -- 1449
	else -- 1449
		____temp_0 = { -- 1449
			x0 = shift(room.scavenger.x0), -- 1450
			x1 = shift(room.scavenger.x1), -- 1450
			y = room.scavenger.y, -- 1450
			h = room.scavenger.h, -- 1450
			patrolSpeed = room.scavenger.patrolSpeed, -- 1451
			approachSpeed = room.scavenger.approachSpeed, -- 1451
			hearTicks = room.scavenger.hearTicks, -- 1452
			stallTicks = room.scavenger.stallTicks, -- 1452
			range = room.scavenger.range -- 1452
		} -- 1452
	end -- 1452
	local ____temp_1 -- 1454
	if room.bottle == nil then -- 1454
		____temp_1 = nil -- 1454
	else -- 1454
		____temp_1 = { -- 1454
			x = shift(room.bottle.x), -- 1454
			y = room.bottle.y -- 1454
		} -- 1454
	end -- 1454
	local ____temp_2 -- 1455
	if room.brickX == nil then -- 1455
		____temp_2 = nil -- 1455
	else -- 1455
		____temp_2 = shift(room.brickX) -- 1455
	end -- 1455
	local ____temp_3 -- 1456
	if room.basinX == nil then -- 1456
		____temp_3 = nil -- 1456
	else -- 1456
		____temp_3 = shift(room.basinX) -- 1456
	end -- 1456
	local ____temp_4 -- 1457
	if room.softX == nil then -- 1457
		____temp_4 = nil -- 1457
	else -- 1457
		____temp_4 = shift(room.softX) -- 1457
	end -- 1457
	local ____temp_5 -- 1458
	if room.passLine == nil then -- 1458
		____temp_5 = nil -- 1458
	else -- 1458
		____temp_5 = shift(room.passLine) -- 1458
	end -- 1458
	local ____temp_6 -- 1459
	if room.campaign == nil then -- 1459
		____temp_6 = nil -- 1459
	else -- 1459
		____temp_6 = __TS__ObjectAssign( -- 1459
			{}, -- 1459
			room.campaign, -- 1459
			{exitX = shift(room.campaign.exitX)} -- 1459
		) -- 1459
	end -- 1459
	local ____temp_7 -- 1460
	if room.pickups == nil then -- 1460
		____temp_7 = nil -- 1460
	else -- 1460
		____temp_7 = __TS__ArrayMap( -- 1460
			room.pickups, -- 1460
			function(____, p) return __TS__ObjectAssign( -- 1460
				{}, -- 1460
				p, -- 1460
				{x = shift(p.x)} -- 1460
			) end -- 1460
		) -- 1460
	end -- 1460
	local ____temp_11 -- 1461
	if room.companion == nil then -- 1461
		____temp_11 = nil -- 1461
	else -- 1461
		local ____room_companion_10 = room.companion -- 1462
		local ____temp_8 -- 1463
		if room.companion.waitX == nil then -- 1463
			____temp_8 = nil -- 1463
		else -- 1463
			____temp_8 = shift(room.companion.waitX) -- 1463
		end -- 1463
		local ____temp_9 -- 1464
		if room.companion.joinX == nil then -- 1464
			____temp_9 = nil -- 1464
		else -- 1464
			____temp_9 = shift(room.companion.joinX) -- 1464
		end -- 1464
		____temp_11 = __TS__ObjectAssign({}, ____room_companion_10, {waitX = ____temp_8, joinX = ____temp_9}) -- 1461
	end -- 1461
	return { -- 1427
		key = ____room_key_12, -- 1428
		name = ____room_name_13, -- 1429
		caption = ____room_caption_14, -- 1430
		originX = 0, -- 1431
		minX = ____shift_result_15, -- 1432
		maxX = ____shift_result_16, -- 1433
		height = ____room_height_17, -- 1434
		depth = ____room_depth_18, -- 1435
		floors = ____TS__ArrayMap_result_19, -- 1436
		solids = ____placeSolids_result_20, -- 1437
		zones = ____TS__ArrayMap_result_21, -- 1438
		arch = ____temp_22, -- 1439
		stairs = ____placeStairs_result_23, -- 1440
		cart = ____TS__ObjectAssign_result_24, -- 1441
		spawns = ____TS__ArrayMap_result_25, -- 1446
		marks = ____TS__ArrayMap_result_26, -- 1447
		dims = ____TS__ArrayMap_result_27, -- 1448
		scavenger = ____temp_0, -- 1449
		bottle = ____temp_1, -- 1454
		brickX = ____temp_2, -- 1455
		basinX = ____temp_3, -- 1456
		softX = ____temp_4, -- 1457
		passLine = ____temp_5, -- 1458
		campaign = ____temp_6, -- 1459
		pickups = ____temp_7, -- 1460
		companion = ____temp_11, -- 1461
		story = shiftStory(room.story, ox) -- 1466
	} -- 1466
end -- 1421
return ____exports -- 1421