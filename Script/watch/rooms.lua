-- [ts]: rooms.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local ____exports = {} -- 1
local ____depth = require("Script.watch.depth") -- 8
local LANE_DEPTH = ____depth.LANE_DEPTH -- 8
local LANE_ROAD = ____depth.LANE_ROAD -- 8
local laneFootprints = ____depth.laneFootprints -- 8
--- 检查站：周戍把车从 640 推到 768 落入 dock，再和小满一起走到出口。
____exports.CHECKPOINT_ROOM = { -- 282
	key = "checkpoint", -- 283
	name = "检查站 · 候检区 640 + 原段 1000", -- 284
	caption = "先翻过队栏进候检区，再带小满走到柜台与安全点；末段按住 E + D 推车 128 单位入窝", -- 285
	originX = 640, -- 287
	minX = -640, -- 288
	maxX = 1000, -- 289
	height = 210, -- 290
	depth = LANE_ROAD, -- 291
	floors = {{y = 0, x0 = -640, x1 = 1000}}, -- 292
	solids = {{ -- 293
		x = -430, -- 295
		w = 180, -- 295
		h = 28, -- 295
		y = 0, -- 295
		label = "队栏 -430–-250 · 高 28", -- 295
		lanes = {"lower", "middle"}, -- 295
		art = "fence" -- 295
	}, { -- 295
		x = 240, -- 297
		w = 100, -- 297
		h = 44, -- 297
		y = 0, -- 297
		label = "柜台 240–340 · 高 44", -- 297
		lanes = {"lower", "middle"}, -- 297
		art = "cover_wood" -- 297
	}, { -- 297
		x = 890, -- 298
		w = 36, -- 298
		h = 122, -- 298
		y = 0, -- 298
		label = "检查站出口门柱", -- 298
		lanes = {"lower", "upper"}, -- 298
		art = "gate_post" -- 298
	}}, -- 298
	zones = {{ -- 300
		x0 = 380, -- 300
		x1 = 560, -- 300
		y = 0, -- 300
		h = 120, -- 300
		tint = 1, -- 300
		label = "危险段 380–560" -- 300
	}}, -- 300
	arch = { -- 301
		x0 = 0, -- 301
		x1 = 0, -- 301
		y = 0, -- 301
		h = 0, -- 301
		label = "" -- 301
	}, -- 301
	stairs = {}, -- 302
	cart = { -- 303
		startX = 640, -- 304
		endX = 768, -- 305
		baseY = 0, -- 306
		depth = LANE_DEPTH.middle, -- 307
		bodyW = 48, -- 308
		bodyH = 26, -- 309
		wheelR = 12, -- 310
		handleOffset = -40, -- 311
		clothSide = -1 -- 312
	}, -- 312
	spawns = {{x = -600, y = 0, h = 56, label = "小满 -600（世界 40）"}, {x = -560, y = 0, h = 88, label = "周戍 -560（世界 80）"}}, -- 314
	marks = {{x = 264, y = 0, kind = 1, label = "安全锚 264"}, {x = 768, y = 0, kind = 1, label = "dock 768"}, {x = 860, y = 0, kind = 2, label = "双人出口 792–928"}}, -- 318
	dims = {{x0 = 240, x1 = 340, text = "柜台 100"}, {x0 = 640, x1 = 768, text = "推车 128 · 左柄 E+D"}, {x0 = 792, x1 = 928, text = "出口 136"}} -- 323
} -- 323
____exports.SCAVENGER_DEPTH = -2 -- 331
____exports.DOG_DEPTH = 6 -- 332
____exports.CULVERT = { -- 333
	left = 564, -- 333
	right = 636, -- 333
	front = 30, -- 333
	back = 95, -- 333
	clearance = 44 -- 333
} -- 333
--- 城外：同一剖面里同时看上层手柄与下层拱口，这是 D1 要交的那张图。
____exports.OUTSIDE_ROOM = { -- 336
	key = "outside", -- 337
	name = "城外 · 台面 y=96 / 墙根 1240", -- 338
	caption = "走到红布车右侧，按住 E+D 拉车入窝。回左边下石阶，按住 Ctrl 蹲过矮拱，再沿墙根去找塔灯。", -- 339
	originX = 0, -- 341
	minX = 0, -- 342
	maxX = 1240, -- 343
	height = 230, -- 344
	depth = LANE_ROAD, -- 345
	floors = {{y = 0, x0 = 0, x1 = 1240}, {y = 96, x0 = 128, x1 = 512}, {y = 64, x0 = 820, x1 = 940}}, -- 346
	solids = {{ -- 351
		x = 512, -- 353
		w = 88, -- 353
		h = 134, -- 353
		y = 96, -- 353
		depth = LANE_ROAD, -- 353
		label = "台面右端城墙 · 下层可通" -- 353
	}, { -- 353
		x = 0, -- 354
		w = 40, -- 354
		h = 96, -- 354
		y = 0, -- 354
		depth = LANE_ROAD, -- 354
		label = "街口" -- 354
	}, { -- 354
		x = 1200, -- 355
		w = 40, -- 355
		h = 140, -- 355
		y = 0, -- 355
		depth = LANE_ROAD, -- 355
		label = "墙根尽头" -- 355
	}}, -- 355
	zones = {}, -- 357
	arch = { -- 358
		x0 = 280, -- 358
		x1 = 360, -- 358
		y = 0, -- 358
		h = 44, -- 358
		thickness = 12, -- 358
		label = "拱 280–360 · 净高 44" -- 358
	}, -- 358
	stairs = {{ -- 359
		x0 = 56, -- 360
		x1 = 128, -- 360
		y0 = 0, -- 360
		y1 = 96, -- 360
		steps = 5, -- 360
		depth = LANE_ROAD, -- 360
		label = "石阶 0–96（每级 19.2 可直走）" -- 360
	}, { -- 360
		x0 = 700, -- 361
		x1 = 820, -- 361
		y0 = 0, -- 361
		y1 = 64, -- 361
		steps = 3, -- 361
		depth = LANE_ROAD, -- 361
		label = "墙根石阶 0 / 16 / 32 / 48 / 64" -- 361
	}}, -- 361
	cart = { -- 363
		startX = 304, -- 364
		endX = 432, -- 365
		baseY = 96, -- 366
		bodyW = 48, -- 367
		bodyH = 26, -- 368
		wheelR = 12, -- 369
		handleOffset = 40, -- 370
		clothSide = -1 -- 371
	}, -- 371
	spawns = {{x = 160, y = 96, h = 56, label = "小满 160"}}, -- 373
	marks = { -- 374
		{x = 432, y = 96, kind = 1, label = "空窝 432"}, -- 375
		{x = 380, y = 0, kind = 0, label = "洞后检查点 380"}, -- 376
		{x = 520, y = 96, kind = 3, label = "石阶光 · 回首红布"}, -- 377
		{x = 820, y = 64, kind = 3, label = "墙根石阶顶 820"}, -- 378
		{x = 1120, y = 64, kind = 6, label = "塔灯 1120"} -- 379
	}, -- 379
	dims = {{x0 = 304, x1 = 432, text = "红布车入窝 · 右柄 E+D"}, {x0 = 128, x1 = 512, text = "台面 384"}, {x0 = 280, x1 = 360, text = "拱 80"}, {x0 = 600, x1 = 1240, text = "墙根 640"}} -- 381
} -- 381
--- 村口：瓶架 112、观察位 160、桌下 304–416（净高 44）、第一院通行线 440、
-- 软土 272（D5 完整）、砖地 608、拾荒者巡逻 464–512。
-- 小满脚底中心 290 起必须蹲，超过 430 才站起；160→440 约 2.63 秒。
____exports.VILLAGE_ROOM = { -- 394
	key = "village", -- 395
	originX = 0, -- 396
	name = "村口 · 架、桌、砖地", -- 397
	caption = "点 E 拾瓶，按住 F 瞄，松手投；砖地一响，拾荒者转身，趁他走开钻过桌下", -- 398
	minX = 0, -- 399
	maxX = 720, -- 400
	height = 200, -- 401
	depth = LANE_ROAD, -- 402
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 403
	solids = { -- 404
		{ -- 405
			x = 96, -- 405
			w = 32, -- 405
			h = 52, -- 405
			y = 0, -- 405
			depth = LANE_ROAD, -- 405
			label = "瓶架", -- 405
			art = "cover_wood" -- 405
		}, -- 405
		{ -- 407
			x = 556, -- 407
			w = 8, -- 407
			y = 0, -- 407
			h = 56, -- 407
			depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 407
			label = "暗渠左壁" -- 407
		}, -- 407
		{ -- 408
			x = ____exports.CULVERT.right, -- 408
			w = 8, -- 408
			y = 0, -- 408
			h = 56, -- 408
			depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 408
			label = "暗渠右壁" -- 408
		}, -- 408
		{ -- 409
			x = ____exports.CULVERT.left, -- 409
			w = ____exports.CULVERT.right - ____exports.CULVERT.left, -- 409
			y = ____exports.CULVERT.clearance, -- 409
			h = 12, -- 409
			depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 409
			label = "暗渠横梁" -- 409
		}, -- 409
		{ -- 410
			x = 672, -- 410
			w = 48, -- 410
			h = 96, -- 410
			y = 0, -- 410
			depth = LANE_ROAD, -- 410
			label = "院墙" -- 410
		} -- 410
	}, -- 410
	zones = { -- 412
		{ -- 413
			x0 = 256, -- 413
			x1 = 288, -- 413
			y = 0, -- 413
			h = 6, -- 413
			tint = 2, -- 413
			label = "软土 272" -- 413
		}, -- 413
		{ -- 414
			x0 = 440, -- 414
			x1 = 448, -- 414
			y = 0, -- 414
			h = 120, -- 414
			tint = 4, -- 414
			label = "通行线 440" -- 414
		}, -- 414
		{ -- 415
			x0 = 532, -- 415
			x1 = 564, -- 415
			y = 0, -- 415
			h = 6, -- 415
			tint = 4, -- 415
			label = "铁盆 548" -- 415
		}, -- 415
		{ -- 416
			x0 = 592, -- 416
			x1 = 624, -- 416
			y = 0, -- 416
			h = 6, -- 416
			tint = 3, -- 416
			label = "砖地 608" -- 416
		}, -- 416
		{ -- 417
			x0 = 560, -- 417
			x1 = 640, -- 417
			y = 0, -- 417
			h = 6, -- 417
			tint = 1, -- 417
			label = "暗渠口 560–640 · 蹲下钻" -- 417
		} -- 417
	}, -- 417
	arch = { -- 419
		x0 = 304, -- 419
		x1 = 416, -- 419
		y = 0, -- 419
		h = 44, -- 419
		thickness = 6, -- 419
		label = "桌下 304–416 · 净高 44" -- 419
	}, -- 419
	stairs = {}, -- 420
	cart = { -- 421
		startX = 0, -- 421
		endX = 0, -- 421
		baseY = 0, -- 421
		bodyW = 0, -- 421
		bodyH = 0, -- 421
		wheelR = 0, -- 421
		handleOffset = 0, -- 421
		clothSide = 1 -- 421
	}, -- 421
	spawns = {{x = 160, y = 0, h = 56, label = "小满 160"}}, -- 422
	marks = {{x = 548, y = 0, kind = 5, label = "铁盆落点 548"}, {x = 608, y = 0, kind = 5, label = "砖地落点 608"}, {x = 440, y = 0, kind = 4, label = "通行线 440"}, {x = 600, y = 0, kind = 1, label = "暗渠口 600"}}, -- 423
	dims = {{x0 = 96, x1 = 128, text = "瓶架"}, {x0 = 304, x1 = 416, text = "桌下 112"}, {x0 = 464, x1 = 512, text = "巡逻 48"}, {x0 = 560, x1 = 640, text = "暗渠 80"}}, -- 429
	scavenger = { -- 435
		x0 = 464, -- 436
		x1 = 512, -- 437
		y = 0, -- 438
		h = 82, -- 439
		patrolSpeed = 40, -- 440
		approachSpeed = 64, -- 441
		hearTicks = 18, -- 442
		stallTicks = 120, -- 443
		range = 480 -- 444
	}, -- 444
	bottle = {x = 112, y = 52}, -- 446
	brickX = 608, -- 447
	basinX = 548, -- 448
	softX = 272, -- 449
	passLine = 440 -- 450
} -- 450
--- 剧本锚点跟着 originX 一起搬，判定仍读世界坐标。
local function shiftStory(story, ox) -- 454
	if story == nil then -- 454
		return nil -- 456
	end -- 456
	if ox == 0 then -- 456
		return story -- 459
	end -- 459
	local out = {} -- 461
	if story.prologue ~= nil then -- 461
		out.prologue = {giveReach = story.prologue.giveReach} -- 463
	end -- 463
	if story.gate ~= nil then -- 463
		out.gate = { -- 466
			winchX = story.gate.winchX + ox, -- 467
			waitX = story.gate.waitX + ox, -- 468
			doorX = story.gate.doorX + ox, -- 469
			exitX = story.gate.exitX + ox, -- 470
			holdTicks = story.gate.holdTicks -- 471
		} -- 471
	end -- 471
	if story.gatepath ~= nil then -- 471
		out.gatepath = {carryX = story.gatepath.carryX + ox, exitX = story.gatepath.exitX + ox, next = story.gatepath.next} -- 475
	end -- 475
	if story.dog ~= nil then -- 475
		out.dog = {x0 = story.dog.x0 + ox, x1 = story.dog.x1 + ox, speed = story.dog.speed, range = story.dog.range} -- 482
	end -- 482
	if story.museum ~= nil then -- 482
		out.museum = {cabinetX = story.museum.cabinetX + ox, hallX = story.museum.hallX + ox, lampX = story.museum.lampX + ox, exitX = story.museum.exitX + ox} -- 485
	end -- 485
	if story.tower ~= nil then -- 485
		out.tower = {doorX = story.tower.doorX + ox, knockTicks = story.tower.knockTicks} -- 493
	end -- 493
	return out -- 495
end -- 454
--- 序章：周戍在废墟里找到藏在倒柜后的小满，走近点 E 递出指南针（纸条夹在针套里）。
-- 递完她开始跟随，两人一起走进街道。
____exports.PROLOGUE_ROOM = { -- 502
	key = "prologue", -- 503
	originX = 0, -- 504
	name = "序章 · 倒柜后", -- 505
	caption = "周戍持针套，小满藏在倒柜后；走近点 E 递过去，纸条塞进针套，她开始跟随", -- 506
	minX = 0, -- 507
	maxX = 720, -- 508
	height = 200, -- 509
	depth = LANE_ROAD, -- 510
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 511
	solids = { -- 512
		{ -- 513
			x = 152, -- 513
			w = 98, -- 513
			h = 32, -- 513
			y = 0, -- 513
			label = "倒柜 152–250 · 高 32", -- 513
			lanes = {"lower", "middle"}, -- 513
			art = "cover_wood" -- 513
		}, -- 513
		{ -- 514
			x = 648, -- 514
			w = 30, -- 514
			h = 118, -- 514
			y = 0, -- 514
			label = "出口门柱", -- 514
			lanes = {"lower", "upper"}, -- 514
			art = "gate_post" -- 514
		}, -- 514
		{ -- 515
			x = 344, -- 515
			w = 32, -- 515
			h = 78, -- 515
			y = 0, -- 515
			label = "石柱", -- 515
			lanes = {"lower", "middle"}, -- 515
			art = "wall" -- 515
		}, -- 515
		{ -- 516
			x = 56, -- 516
			w = 44, -- 516
			h = 18, -- 516
			y = 0, -- 516
			label = "侧灶 56–100 · 高 18", -- 516
			decorative = true, -- 516
			art = "stove_hearth" -- 516
		}, -- 516
		{ -- 517
			x = 396, -- 517
			w = 34, -- 517
			h = 12, -- 517
			y = 0, -- 517
			label = "井沿 396–430 · 高 12", -- 517
			decorative = true, -- 517
			art = "well" -- 517
		}, -- 517
		{ -- 518
			x = 470, -- 518
			w = 40, -- 518
			h = 26, -- 518
			y = 0, -- 518
			label = "后院矮墙 470–510 · 高 26", -- 518
			lanes = {"lower"}, -- 518
			art = "cover_stone" -- 518
		} -- 518
	}, -- 518
	zones = {{ -- 520
		x0 = 380, -- 521
		x1 = 470, -- 521
		y = 0, -- 521
		h = 6, -- 521
		tint = 2, -- 521
		label = "后院旧井 380–470" -- 521
	}}, -- 521
	arch = { -- 523
		x0 = 0, -- 523
		x1 = 0, -- 523
		y = 0, -- 523
		h = 0, -- 523
		label = "" -- 523
	}, -- 523
	stairs = {}, -- 524
	cart = { -- 525
		startX = 0, -- 525
		endX = 0, -- 525
		baseY = 0, -- 525
		bodyW = 0, -- 525
		bodyH = 0, -- 525
		wheelR = 0, -- 525
		handleOffset = 0, -- 525
		clothSide = 1 -- 525
	}, -- 525
	spawns = {{x = 80, y = 0, h = 88, label = "周戍 80"}, {x = 300, y = 0, h = 56, label = "小满 300 · 柜子后面"}}, -- 526
	marks = {{x = 300, y = 0, kind = 1, label = "柜后 300"}, {x = 430, y = 0, kind = 7, label = "旧井 430"}, {x = 660, y = 0, kind = 0, label = "门口中路 660"}}, -- 530
	dims = {{x0 = 152, x1 = 250, text = "倒柜 98"}, {x0 = 648, x1 = 678, text = "门柱 30"}}, -- 535
	story = {prologue = {giveReach = 46}} -- 539
} -- 539
--- 街道：两人已经同行，第一次交火在街心柜台后，打完把柜台敲两下算解除。
-- 一路走到检查站入口，提交进度后进入检查站。
____exports.STREET_ROOM = { -- 546
	key = "street", -- 547
	originX = 0, -- 548
	name = "街道 · 柜台与交火", -- 549
	caption = "小满跟着走；街心柜台后有两名敌兵，点鼠标射击，清掉后一起走到检查站入口", -- 550
	minX = 0, -- 551
	maxX = 1000, -- 552
	height = 210, -- 553
	depth = LANE_ROAD, -- 554
	floors = {{y = 0, x0 = 0, x1 = 1000}}, -- 555
	solids = {{ -- 556
		x = 300, -- 557
		w = 100, -- 557
		h = 44, -- 557
		y = 0, -- 557
		label = "街心柜台 300–400 · 高 44", -- 557
		lanes = {"lower", "middle"}, -- 557
		art = "cover_wood" -- 557
	}, { -- 557
		x = 620, -- 558
		w = 60, -- 558
		h = 36, -- 558
		y = 0, -- 558
		label = "街边矮墙 620", -- 558
		lanes = {"upper"}, -- 558
		art = "cover_stone" -- 558
	}, { -- 558
		x = 892, -- 559
		w = 40, -- 559
		h = 120, -- 559
		y = 0, -- 559
		label = "检查站门柱", -- 559
		lanes = {"lower", "upper"}, -- 559
		art = "gate_post" -- 559
	}}, -- 559
	zones = {}, -- 561
	arch = { -- 562
		x0 = 0, -- 562
		x1 = 0, -- 562
		y = 0, -- 562
		h = 0, -- 562
		label = "" -- 562
	}, -- 562
	stairs = {}, -- 563
	cart = { -- 564
		startX = 0, -- 564
		endX = 0, -- 564
		baseY = 0, -- 564
		bodyW = 0, -- 564
		bodyH = 0, -- 564
		wheelR = 0, -- 564
		handleOffset = 0, -- 564
		clothSide = 1 -- 564
	}, -- 564
	spawns = {{x = 100, y = 0, h = 88, label = "周戍 100"}, {x = 60, y = 0, h = 56, label = "小满 60"}}, -- 565
	marks = {{x = 900, y = 0, kind = 0, label = "检查站入口 900"}, {x = 520, y = 0, kind = 3, label = "街心 520"}}, -- 569
	dims = {{x0 = 300, x1 = 400, text = "柜台 100"}, {x0 = 900, x1 = 1000, text = "入口 100"}} -- 573
} -- 573
--- 城门：周戍把小满送到门洞等待点，自己回到绞盘；两人就位后开始 45 秒守点。
-- 守满后玩家走到门边按 E 送别，接着是数到二十与交权。
____exports.GATE_ROOM = { -- 583
	key = "gate", -- 584
	originX = 0, -- 585
	name = "城门 · 45 秒守点", -- 586
	caption = "小满到门洞 960、周戍贴住绞盘 118，两人就位开始 45 秒；守满走到门边按 E 送她", -- 587
	minX = 0, -- 588
	maxX = 1200, -- 589
	height = 240, -- 590
	depth = LANE_ROAD, -- 591
	floors = {{y = 0, x0 = 0, x1 = 1200}}, -- 592
	solids = { -- 593
		{ -- 594
			x = 40, -- 594
			w = 60, -- 594
			h = 60, -- 594
			y = 0, -- 594
			label = "绞盘 40–100 · 高 60", -- 594
			lanes = {"middle"}, -- 594
			art = "winch" -- 594
		}, -- 594
		{ -- 595
			x = 520, -- 595
			w = 80, -- 595
			h = 44, -- 595
			y = 0, -- 595
			label = "街垒 520 · 高 44", -- 595
			lanes = {"middle", "upper"}, -- 595
			art = "cover_stone" -- 595
		}, -- 595
		{ -- 596
			x = 840, -- 596
			w = 24, -- 596
			h = 160, -- 596
			y = 0, -- 596
			label = "城门左门柱", -- 596
			lanes = {"lower", "upper"}, -- 596
			art = "gate_post" -- 596
		}, -- 596
		{ -- 597
			x = 1016, -- 597
			w = 24, -- 597
			h = 160, -- 597
			y = 0, -- 597
			label = "城门右门柱", -- 597
			lanes = {"lower", "upper"}, -- 597
			art = "gate_post" -- 597
		}, -- 597
		{ -- 598
			x = 1040, -- 598
			w = 160, -- 598
			h = 180, -- 598
			y = 0, -- 598
			label = "门洞右墙 1040", -- 598
			depth = LANE_ROAD, -- 598
			art = "wall" -- 598
		}, -- 598
		{ -- 599
			x = 840, -- 599
			w = 200, -- 599
			h = 56, -- 599
			y = 160, -- 599
			label = "门楣 840–1040", -- 599
			depth = LANE_ROAD, -- 599
			art = "wall" -- 599
		} -- 599
	}, -- 599
	zones = {{ -- 601
		x0 = 860, -- 602
		x1 = 1000, -- 602
		y = 0, -- 602
		h = 8, -- 602
		tint = 4, -- 602
		label = "门洞 860–1000" -- 602
	}}, -- 602
	arch = { -- 604
		x0 = 0, -- 604
		x1 = 0, -- 604
		y = 0, -- 604
		h = 0, -- 604
		label = "" -- 604
	}, -- 604
	stairs = {}, -- 605
	cart = { -- 606
		startX = 0, -- 606
		endX = 0, -- 606
		baseY = 0, -- 606
		bodyW = 0, -- 606
		bodyH = 0, -- 606
		wheelR = 0, -- 606
		handleOffset = 0, -- 606
		clothSide = 1 -- 606
	}, -- 606
	spawns = {{x = 130, y = 0, h = 88, label = "周戍 130"}, {x = 150, y = 0, h = 56, label = "小满 150"}}, -- 607
	marks = {{x = 118, y = 0, kind = 1, label = "绞盘站位 118"}, {x = 960, y = 0, kind = 1, label = "门洞等待点 960"}, {x = 860, y = 0, kind = 0, label = "门边 860"}, {x = 1020, y = 0, kind = 0, label = "出门 1020"}}, -- 611
	dims = {{x0 = 40, x1 = 100, text = "绞盘 60"}, {x0 = 840, x1 = 1040, text = "门洞 200"}}, -- 617
	story = {gate = { -- 622
		winchX = 118, -- 622
		waitX = 960, -- 622
		doorX = 860, -- 622
		exitX = 1020, -- 622
		holdTicks = 2700 -- 622
	}} -- 622
} -- 622
--- 城外巷路：男主线牵手成功后的可操控起步段。
-- 
-- 侧向跟拍，两人先牵着手过一段平路（0–780），到高石阶 780–860 抬 48 后
-- 进入下一段入口（860 平台）。上背与护送试炼发生在后续段，本房只交付
-- 「交回移动」之后的同行控制。
____exports.GATE_PATH_ROOM = { -- 632
	key = "gatepath", -- 633
	originX = 0, -- 634
	name = "城外巷路 · 兄妹同行", -- 635
	caption = "牵着手沿平路往北；到高石阶前停住，下一段从这里接背上她", -- 636
	minX = 0, -- 637
	maxX = 1040, -- 638
	height = 220, -- 639
	depth = {min = -28, max = 28}, -- 640
	floors = {{y = 0, x0 = 0, x1 = 1040}, {y = 48, x0 = 860, x1 = 1040}}, -- 641
	solids = {{ -- 645
		x = 0, -- 646
		w = 60, -- 646
		h = 180, -- 646
		y = 0, -- 646
		label = "城门内墙背影 0–60", -- 646
		depth = {min = -28, max = 28}, -- 646
		art = "wall" -- 646
	}, { -- 646
		x = 560, -- 647
		w = 44, -- 647
		h = 28, -- 647
		y = 0, -- 647
		label = "倒石 560 · 高 28", -- 647
		depth = {min = -28, max = -4}, -- 647
		art = "cover_stone" -- 647
	}, { -- 647
		x = 1000, -- 648
		w = 40, -- 648
		h = 200, -- 648
		y = 0, -- 648
		label = "巷尾石壁 1000", -- 648
		depth = {min = -28, max = 28}, -- 648
		art = "wall" -- 648
	}}, -- 648
	zones = {{ -- 650
		x0 = 860, -- 651
		x1 = 1000, -- 651
		y = 48, -- 651
		h = 6, -- 651
		tint = 4, -- 651
		label = "高石阶平台 860–1000" -- 651
	}}, -- 651
	arch = { -- 653
		x0 = 0, -- 653
		x1 = 0, -- 653
		y = 0, -- 653
		h = 0, -- 653
		label = "" -- 653
	}, -- 653
	stairs = {{ -- 654
		x0 = 780, -- 655
		x1 = 860, -- 655
		y0 = 0, -- 655
		y1 = 48, -- 655
		steps = 3, -- 655
		label = "高石阶 0 / 16 / 32 / 48", -- 655
		depth = {min = -28, max = 28} -- 655
	}}, -- 655
	cart = { -- 657
		startX = 0, -- 657
		endX = 0, -- 657
		baseY = 0, -- 657
		bodyW = 0, -- 657
		bodyH = 0, -- 657
		wheelR = 0, -- 657
		handleOffset = 0, -- 657
		clothSide = 1 -- 657
	}, -- 657
	spawns = {{x = 120, y = 0, h = 88, label = "周戍 120"}, {x = 150, y = 0, h = 56, label = "小满 150"}}, -- 658
	marks = {{x = 120, y = 0, kind = 1, label = "牵头起步 120"}, {x = 520, y = 0, kind = 3, label = "袖口红布 520"}, {x = 840, y = 0, kind = 0, label = "高石阶前 840"}, {x = 980, y = 48, kind = 0, label = "下一段入口 980"}}, -- 662
	dims = {{x0 = 0, x1 = 560, text = "平路 560"}, {x0 = 780, x1 = 860, text = "高石阶 80 · 抬 48"}, {x0 = 860, x1 = 1000, text = "平台 140"}}, -- 668
	story = {gatepath = {carryX = 840, exitX = 980, next = "escort1"}} -- 673
} -- 673
____exports.FOREST_BURROW = { -- 676
	x = 300, -- 676
	w = 80, -- 676
	h = 10, -- 676
	y = 44, -- 676
	depth = {min = -30, max = 72}, -- 676
	label = "树根窄洞顶" -- 676
} -- 676
--- 北塔森林：小满独自走。草后可以等，狗听见脚步会转耳朵、赶来、停一会儿再回线。
-- 最后一段从林缘自己选时机走到灯下门廊。
____exports.FOREST_ROOM = { -- 682
	key = "forest", -- 683
	originX = 0, -- 684
	name = "北塔森林 · 草与狗", -- 685
	caption = "狗对动静比人快：草后等、Shift 慢走、蹲着过；林缘 1450 走到灯下门廊", -- 686
	minX = 0, -- 687
	maxX = 1600, -- 688
	height = 200, -- 689
	depth = LANE_ROAD, -- 690
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 691
	solids = {____exports.FOREST_BURROW, { -- 692
		x = 1560, -- 694
		w = 40, -- 694
		h = 160, -- 694
		y = 0, -- 694
		depth = LANE_ROAD, -- 694
		label = "林缘 1560" -- 694
	}}, -- 694
	zones = {{ -- 696
		x0 = 300, -- 697
		x1 = 380, -- 697
		y = 0, -- 697
		h = 6, -- 697
		tint = 2, -- 697
		label = "树根窄洞 300–380 · 蹲行" -- 697
	}, { -- 697
		x0 = 700, -- 698
		x1 = 790, -- 698
		y = 0, -- 698
		h = 6, -- 698
		tint = 3, -- 698
		label = "旧渠 700–790 · 可跑" -- 698
	}, { -- 698
		x0 = 1180, -- 699
		x1 = 1260, -- 699
		y = 0, -- 699
		h = 6, -- 699
		tint = 1, -- 699
		label = "溪湾 1180–1260 · 水里灯" -- 699
	}, { -- 699
		x0 = 1400, -- 700
		x1 = 1470, -- 700
		y = 0, -- 700
		h = 6, -- 700
		tint = 4, -- 700
		label = "林边 1400–1470" -- 700
	}}, -- 700
	arch = { -- 702
		x0 = 0, -- 702
		x1 = 0, -- 702
		y = 0, -- 702
		h = 0, -- 702
		label = "" -- 702
	}, -- 702
	stairs = {{ -- 703
		x0 = 520, -- 704
		x1 = 640, -- 704
		y0 = 22, -- 704
		y1 = 22, -- 704
		steps = 1, -- 704
		crouchStep = true, -- 704
		depth = LANE_ROAD, -- 704
		label = "矮台 520–640 · 高 22" -- 704
	}, { -- 704
		x0 = 980, -- 705
		x1 = 1100, -- 705
		y0 = 22, -- 705
		y1 = 22, -- 705
		steps = 1, -- 705
		crouchStep = true, -- 705
		depth = LANE_ROAD, -- 705
		label = "矮台 980–1100 · 高 22" -- 705
	}}, -- 705
	cart = { -- 707
		startX = 0, -- 707
		endX = 0, -- 707
		baseY = 0, -- 707
		bodyW = 0, -- 707
		bodyH = 0, -- 707
		wheelR = 0, -- 707
		handleOffset = 0, -- 707
		clothSide = 1 -- 707
	}, -- 707
	spawns = {{x = 120, y = 0, h = 56, label = "小满 120"}}, -- 708
	marks = {{x = 1450, y = 0, kind = 0, label = "林边安全点 1450"}, {x = 620, y = 0, kind = 3, label = "矮台 620"}, {x = 1220, y = 0, kind = 6, label = "溪湾水里灯 1220"}}, -- 709
	dims = {{x0 = 300, x1 = 380, text = "窄洞 80 · 蹲"}, {x0 = 700, x1 = 790, text = "旧渠 90 · 跑"}, {x0 = 1180, x1 = 1260, text = "溪湾 80"}, {x0 = 1400, x1 = 1470, text = "林边 70"}}, -- 714
	story = {dog = {x0 = 620, x1 = 780, speed = 56, range = 300}} -- 720
} -- 720
____exports.TOWER_DESK = { -- 723
	x = 560, -- 723
	w = 90, -- 723
	h = 32, -- 723
	y = 0, -- 723
	depth = LANE_ROAD, -- 723
	id = "tower_desk", -- 723
	art = "cover_wood", -- 723
	label = "值夜桌 560–650 · 长按 E 交物" -- 723
} -- 723
--- 塔门与尾声：小满走到门前，按一次 E 敲两下；守卫开门接过针套和纸条，
-- 在登记簿里给下一个人留出一行空白。片尾可以再玩。
____exports.TOWER_ROOM = { -- 729
	key = "tower", -- 730
	originX = 0, -- 731
	name = "北塔塔门与值夜室 · 尾声", -- 732
	caption = "门前点 E 叩两下；守卒回叩开门后跨过门槛，到桌前长按 E 交针套、指南针和纸条", -- 733
	minX = 0, -- 734
	maxX = 720, -- 735
	height = 220, -- 736
	depth = LANE_ROAD, -- 737
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 738
	solids = { -- 739
		{ -- 740
			x = 180, -- 740
			w = 220, -- 740
			h = 200, -- 740
			y = 0, -- 740
			depth = LANE_ROAD, -- 740
			label = "塔身左 180–400" -- 740
		}, -- 740
		{ -- 741
			x = 430, -- 741
			w = 40, -- 741
			h = 120, -- 741
			y = 0, -- 741
			depth = LANE_ROAD, -- 741
			id = "tower_door", -- 741
			label = "塔门 430–470 · E 叩两下" -- 741
		}, -- 741
		{ -- 742
			x = 700, -- 742
			w = 20, -- 742
			h = 220, -- 742
			y = 0, -- 742
			depth = LANE_ROAD, -- 742
			label = "塔身右墙 700–720" -- 742
		}, -- 742
		{ -- 743
			x = 400, -- 743
			w = 90, -- 743
			h = 30, -- 743
			y = 110, -- 743
			depth = LANE_ROAD, -- 743
			label = "门楣 400–490" -- 743
		}, -- 743
		____exports.TOWER_DESK, -- 743
		{ -- 745
			x = 660, -- 745
			w = 40, -- 745
			h = 8, -- 745
			y = 120, -- 745
			decorative = true, -- 745
			label = "西窗 660–700" -- 745
		} -- 745
	}, -- 745
	zones = {{ -- 747
		x0 = 400, -- 748
		x1 = 490, -- 748
		y = 0, -- 748
		h = 8, -- 748
		tint = 4, -- 748
		label = "门廊 400–490" -- 748
	}, { -- 748
		x0 = 490, -- 749
		x1 = 700, -- 749
		y = 0, -- 749
		h = 8, -- 749
		tint = 3, -- 749
		label = "值夜室 490–700" -- 749
	}}, -- 749
	arch = { -- 751
		x0 = 0, -- 751
		x1 = 0, -- 751
		y = 0, -- 751
		h = 0, -- 751
		label = "" -- 751
	}, -- 751
	stairs = {}, -- 752
	cart = { -- 753
		startX = 0, -- 753
		endX = 0, -- 753
		baseY = 0, -- 753
		bodyW = 0, -- 753
		bodyH = 0, -- 753
		wheelR = 0, -- 753
		handleOffset = 0, -- 753
		clothSide = 1 -- 753
	}, -- 753
	spawns = {{x = 400, y = 0, h = 56, label = "小满 400 · 门廊里"}}, -- 754
	marks = {{x = 445, y = 0, kind = 1, label = "门前 445"}, {x = 520, y = 0, kind = 3, label = "门槛 520"}, {x = 605, y = 0, kind = 3, label = "值夜桌 605"}, {x = 680, y = 0, kind = 6, label = "西窗 680"}}, -- 755
	dims = {{x0 = 400, x1 = 490, text = "门 90"}, {x0 = 560, x1 = 650, text = "桌 90"}}, -- 761
	story = {tower = {doorX = 445, knockTicks = 36}} -- 765
} -- 765
local NO_CART = { -- 768
	startX = 0, -- 769
	endX = 0, -- 769
	baseY = 0, -- 769
	bodyW = 0, -- 769
	bodyH = 0, -- 769
	wheelR = 0, -- 769
	handleOffset = 0, -- 769
	clothSide = -1 -- 769
} -- 769
--- C2 博物馆返场：一次「时间穿梭器」的虚构现代纪念厅。
-- 玩家单人（周戍）走完柜前、走廊、末厅、回柜边四步，每步一个输入边沿。
____exports.MUSEUM_ROOM = { -- 777
	key = "museum", -- 778
	name = "博物馆 · 西厅", -- 779
	caption = "虚构 · 现代纪念厅", -- 780
	originX = 0, -- 781
	minX = 0, -- 781
	maxX = 1400, -- 781
	height = 240, -- 781
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 782
	solids = { -- 783
		{ -- 784
			x = 180, -- 784
			w = 80, -- 784
			h = 64, -- 784
			y = 0, -- 784
			label = "玻璃柜 180–260 · 高 64", -- 784
			decorative = true, -- 784
			id = "museum_case" -- 784
		}, -- 784
		{ -- 785
			x = 540, -- 785
			w = 60, -- 785
			h = 140, -- 785
			y = 0, -- 785
			label = "展墙 540–600 · 高 140", -- 785
			decorative = true -- 785
		}, -- 785
		{ -- 786
			x = 1180, -- 786
			w = 40, -- 786
			h = 160, -- 786
			y = 0, -- 786
			label = "末厅门柱 1180–1220 · 高 160", -- 786
			decorative = true -- 786
		}, -- 786
		{ -- 787
			x = 1300, -- 787
			w = 60, -- 787
			h = 8, -- 787
			y = 120, -- 787
			label = "西窗 1300–1360 · 高 8", -- 787
			decorative = true -- 787
		}, -- 787
		{ -- 788
			x = 1360, -- 788
			w = 40, -- 788
			h = 200, -- 788
			y = 0, -- 788
			label = "馆尾 1360–1400 · 高 200" -- 788
		} -- 788
	}, -- 788
	zones = {{ -- 790
		x0 = 160, -- 791
		x1 = 300, -- 791
		y = 0, -- 791
		h = 16, -- 791
		tint = 1, -- 791
		label = "玻璃柜前" -- 791
	}, { -- 791
		x0 = 860, -- 792
		x1 = 980, -- 792
		y = 0, -- 792
		h = 16, -- 792
		tint = 2, -- 792
		label = "走廊 · 孩子脚步" -- 792
	}, { -- 792
		x0 = 1210, -- 793
		x1 = 1320, -- 793
		y = 0, -- 793
		h = 16, -- 793
		tint = 3, -- 793
		label = "末厅 · 西窗" -- 793
	}}, -- 793
	arch = { -- 795
		x0 = 0, -- 795
		x1 = 0, -- 795
		y = 0, -- 795
		h = 0, -- 795
		label = "" -- 795
	}, -- 795
	stairs = {}, -- 796
	cart = NO_CART, -- 797
	spawns = {{x = 80, y = 0, h = 88, label = "周戍 80 · 展厅入口"}}, -- 798
	marks = {{x = 200, y = 0, kind = 4, label = "玻璃柜 200"}, {x = 900, y = 0, kind = 4, label = "走廊 900"}, {x = 1250, y = 0, kind = 6, label = "末厅 1250"}, {x = 1360, y = 0, kind = 0, label = "出口 1360"}}, -- 799
	dims = {{x0 = 160, x1 = 300, text = "柜 80"}, {x0 = 1180, x1 = 1220, text = "门 40"}}, -- 805
	story = {museum = {cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}} -- 809
} -- 809
--- 男主首场护送战：背着受伤的小满穿过城外巷路。
-- 巷底两名火器手与一名破障手压过来，玩家边观察边完成一次慢时连线换弹，走到巷尾脱身。
____exports.ESCORT1_ROOM = { -- 816
	key = "escort1", -- 817
	originX = 0, -- 818
	name = "城外巷路 · 第一段护送", -- 819
	caption = "背上的小满贴着肩；巷底两名火器手与一名破障手压过来，走到巷尾就算脱身", -- 820
	minX = 0, -- 821
	maxX = 1600, -- 822
	height = 220, -- 823
	depth = LANE_ROAD, -- 824
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 825
	solids = { -- 826
		{ -- 827
			x = 0, -- 827
			w = 50, -- 827
			h = 150, -- 827
			y = 0, -- 827
			label = "巷口背影 0–50", -- 827
			depth = LANE_ROAD, -- 827
			art = "wall" -- 827
		}, -- 827
		{ -- 828
			x = 380, -- 828
			w = 96, -- 828
			h = 44, -- 828
			y = 0, -- 828
			label = "塌墙 380–476 · 高 44", -- 828
			lanes = {"lower", "middle"}, -- 828
			art = "cover_stone", -- 828
			id = "e1_wall" -- 828
		}, -- 828
		{ -- 829
			x = 620, -- 829
			w = 24, -- 829
			h = 50, -- 829
			y = 0, -- 829
			label = "薄木护板 620 · 高 50", -- 829
			lanes = {"upper"}, -- 829
			art = "cover_wood", -- 829
			id = "e1_wood", -- 829
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 829
		}, -- 829
		{ -- 830
			x = 700, -- 830
			w = 40, -- 830
			h = 28, -- 830
			y = 0, -- 830
			label = "倒石 700 · 高 28", -- 830
			lanes = {"lower"}, -- 830
			art = "cover_stone" -- 830
		}, -- 830
		{ -- 831
			x = 980, -- 831
			w = 160, -- 831
			h = 36, -- 831
			y = 0, -- 831
			label = "石台 980–1140 · 高 36（可跳）", -- 831
			lanes = {"lower"}, -- 831
			art = "cover_wood" -- 831
		}, -- 831
		{ -- 832
			x = 1300, -- 832
			w = 40, -- 832
			h = 140, -- 832
			y = 0, -- 832
			label = "巷尾门柱 1300", -- 832
			lanes = {"lower", "upper"}, -- 832
			art = "gate_post" -- 832
		}, -- 832
		{ -- 833
			x = 1560, -- 833
			w = 40, -- 833
			h = 180, -- 833
			y = 0, -- 833
			label = "巷尾断墙 1560–1600 · 高 180", -- 833
			depth = LANE_ROAD, -- 833
			art = "wall" -- 833
		} -- 833
	}, -- 833
	zones = {{ -- 835
		x0 = 560, -- 835
		x1 = 900, -- 835
		y = 0, -- 835
		h = 150, -- 835
		tint = 1, -- 835
		label = "交火 560–900" -- 835
	}}, -- 835
	arch = { -- 836
		x0 = 0, -- 836
		x1 = 0, -- 836
		y = 0, -- 836
		h = 0, -- 836
		label = "" -- 836
	}, -- 836
	stairs = {{ -- 837
		x0 = 1140, -- 837
		x1 = 1300, -- 837
		y0 = 0, -- 837
		y1 = 40, -- 837
		steps = 3, -- 837
		label = "石台斜走 1140–1300", -- 837
		lanes = {"lower", "middle"} -- 837
	}}, -- 837
	cart = NO_CART, -- 838
	spawns = {{ -- 839
		x = 820, -- 840
		y = 0, -- 840
		h = 84, -- 840
		depth = 32, -- 840
		label = "火器手 820 · 中档", -- 840
		kind = "gunner", -- 840
		drop = "ammo" -- 840
	}, { -- 840
		x = 1020, -- 841
		y = 0, -- 841
		h = 84, -- 841
		depth = -28, -- 841
		label = "火器手 1020 · 浅档", -- 841
		kind = "gunner", -- 841
		drop = "ammo" -- 841
	}, { -- 841
		x = 1120, -- 842
		y = 0, -- 842
		h = 84, -- 842
		depth = -28, -- 842
		label = "破障手 1120", -- 842
		kind = "breaker", -- 842
		drop = "wedge" -- 842
	}}, -- 842
	marks = {{x = 200, y = 0, kind = 3, label = "背负起点 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 900, y = 0, kind = 0, label = "交火尽头 900"}, {x = 1500, y = 0, kind = 0, label = "安全出口 1500"}}, -- 844
	dims = {{x0 = 380, x1 = 476, text = "塌墙 96"}, {x0 = 980, x1 = 1140, text = "石台 160"}, {x0 = 1300, x1 = 1600, text = "巷尾 300"}}, -- 850
	campaign = { -- 855
		chapter = "O", -- 855
		act = 1, -- 855
		budget = 240, -- 855
		goal = "reach_exit", -- 855
		exitX = 1500, -- 855
		next = "escort2", -- 855
		checkpoint = 1, -- 855
		reloadPuzzle = true -- 855
	} -- 855
} -- 855
--- 第二段粮棚：从第一段巷尾转进粮棚，高低两条通路各放材料。
-- 上层棚架两枚木纹筹，地面一枚木纹筹与一枚铃纹筹——走齐两条通路才能凑够两种配方。
____exports.ESCORT2_ROOM = { -- 863
	key = "escort2", -- 864
	originX = 0, -- 865
	name = "粮棚 · 第二段取材", -- 866
	caption = "棚架与地面沿途收集：木纹筹两枚、铃纹筹一枚，够在工台二选一", -- 867
	minX = 0, -- 868
	maxX = 1500, -- 869
	height = 220, -- 870
	depth = LANE_ROAD, -- 871
	floors = {{y = 0, x0 = 0, x1 = 1500}}, -- 872
	solids = { -- 873
		{ -- 874
			x = 0, -- 874
			w = 50, -- 874
			h = 160, -- 874
			y = 0, -- 874
			label = "棚口背影 0–50", -- 874
			depth = LANE_ROAD, -- 874
			art = "wall" -- 874
		}, -- 874
		{ -- 875
			x = 300, -- 875
			w = 24, -- 875
			h = 64, -- 875
			y = 0, -- 875
			label = "棚架柱 300", -- 875
			lanes = {"lower"}, -- 875
			art = "cover_wood" -- 875
		}, -- 875
		{ -- 876
			x = 300, -- 876
			w = 600, -- 876
			h = 8, -- 876
			y = 64, -- 876
			label = "棚架梁 300–900 · 高 64", -- 876
			depth = {min = -44, max = -20}, -- 876
			passable = true, -- 876
			art = "cover_wood" -- 876
		}, -- 876
		{ -- 877
			x = 640, -- 877
			w = 60, -- 877
			h = 32, -- 877
			y = 0, -- 877
			label = "倒粮袋 640 · 高 32", -- 877
			lanes = {"lower"}, -- 877
			art = "grain_sack", -- 877
			id = "e2_grain_sacks" -- 877
		}, -- 877
		{ -- 878
			x = 980, -- 878
			w = 140, -- 878
			h = 48, -- 878
			y = 0, -- 878
			label = "粮台 980–1120 · 高 48", -- 878
			lanes = {"lower", "middle"}, -- 878
			art = "cover_wood" -- 878
		}, -- 878
		{ -- 879
			x = 1460, -- 879
			w = 40, -- 879
			h = 180, -- 879
			y = 0, -- 879
			label = "棚尾断墙 1460–1500 · 高 180", -- 879
			depth = LANE_ROAD, -- 879
			art = "wall" -- 879
		} -- 879
	}, -- 879
	zones = {{ -- 881
		x0 = 520, -- 881
		x1 = 900, -- 881
		y = 0, -- 881
		h = 150, -- 881
		tint = 1, -- 881
		label = "取材 520–900" -- 881
	}}, -- 881
	arch = { -- 882
		x0 = 0, -- 882
		x1 = 0, -- 882
		y = 0, -- 882
		h = 0, -- 882
		label = "" -- 882
	}, -- 882
	stairs = {{ -- 883
		x0 = 780, -- 883
		x1 = 900, -- 883
		y0 = 0, -- 883
		y1 = 64, -- 883
		steps = 3, -- 883
		label = "棚架斜梯 780–900", -- 883
		lanes = {"lower", "middle"} -- 883
	}}, -- 883
	cart = NO_CART, -- 884
	spawns = {{ -- 885
		x = 700, -- 886
		y = 0, -- 886
		h = 84, -- 886
		depth = 32, -- 886
		label = "火器手 700 · 中档", -- 886
		kind = "gunner", -- 886
		drop = "ammo" -- 886
	}, { -- 886
		x = 1080, -- 887
		y = 0, -- 887
		h = 84, -- 887
		depth = -28, -- 887
		label = "火器手 1080 · 浅档", -- 887
		kind = "gunner", -- 887
		drop = "ammo" -- 887
	}, { -- 887
		x = 1200, -- 888
		y = 0, -- 888
		h = 84, -- 888
		depth = 24, -- 888
		label = "破障手 1200", -- 888
		kind = "breaker", -- 888
		drop = "wedge" -- 888
	}}, -- 888
	marks = {{x = 200, y = 0, kind = 3, label = "进棚 200"}, {x = 476, y = 0, kind = 3, label = "棚架下 476"}, {x = 900, y = 0, kind = 0, label = "棚架尽头 900"}, {x = 1400, y = 0, kind = 0, label = "粮棚出口 1400"}}, -- 890
	dims = {{x0 = 300, x1 = 900, text = "棚架 600"}, {x0 = 980, x1 = 1120, text = "粮台 140"}}, -- 896
	pickups = {{ -- 900
		id = "e2_wood_a", -- 901
		kind = "wood", -- 901
		x = 380, -- 901
		y = 0, -- 901
		label = "木纹筹 · 棚下" -- 901
	}, { -- 901
		id = "e2_bell", -- 902
		kind = "bell", -- 902
		x = 560, -- 902
		y = 0, -- 902
		label = "铃纹筹 · 粮袋后" -- 902
	}, { -- 902
		id = "e2_wood_b", -- 903
		kind = "wood", -- 903
		x = 820, -- 903
		y = 0, -- 903
		label = "木纹筹 · 棚架后" -- 903
	}}, -- 903
	campaign = { -- 905
		chapter = "O", -- 905
		act = 2, -- 905
		budget = 240, -- 905
		goal = "reach_exit", -- 905
		exitX = 1400, -- 905
		next = "escort3", -- 905
		checkpoint = 1, -- 905
		reloadPuzzle = true -- 905
	} -- 905
} -- 905
--- 第三段安全工台：放下小满，看材料与两张配方，改制、装备、离站再背起。
-- 工台前的薄掩体与两个靶位用于当场试射：灯纹穿掩体、铃纹同时惊起两个声源。
____exports.ESCORT3_ROOM = { -- 912
	key = "escort3", -- 913
	originX = 0, -- 914
	name = "山腰工台 · 第三段改制", -- 915
	caption = "放下小满 → 工台按 E 看配方 → 选一件改制装备 → 试射一枪 → 离站重新背起", -- 916
	minX = 0, -- 917
	maxX = 1200, -- 918
	height = 220, -- 919
	depth = LANE_ROAD, -- 920
	floors = {{y = 0, x0 = 0, x1 = 1200}}, -- 921
	solids = { -- 922
		{ -- 923
			x = 0, -- 923
			w = 50, -- 923
			h = 160, -- 923
			y = 0, -- 923
			label = "工台口背影 0–50", -- 923
			depth = LANE_ROAD, -- 923
			art = "wall" -- 923
		}, -- 923
		{ -- 924
			x = 560, -- 924
			w = 120, -- 924
			h = 44, -- 924
			y = 0, -- 924
			label = "工台 560–680 · 高 44", -- 924
			lanes = {"middle", "upper"}, -- 924
			art = "cover_wood", -- 924
			id = "e3_bench" -- 924
		}, -- 924
		{ -- 925
			x = 720, -- 925
			w = 48, -- 925
			h = 52, -- 925
			y = 0, -- 925
			label = "试射薄掩体 720–768 · 高 52", -- 925
			lanes = {"lower", "middle"}, -- 925
			art = "cover_stone", -- 925
			id = "e3_cover" -- 925
		}, -- 925
		{ -- 926
			x = 1050, -- 926
			w = 40, -- 926
			h = 140, -- 926
			y = 0, -- 926
			label = "出站门柱 1050", -- 926
			lanes = {"lower", "upper"}, -- 926
			art = "gate_post" -- 926
		}, -- 926
		{ -- 927
			x = 1170, -- 927
			w = 30, -- 927
			h = 180, -- 927
			y = 0, -- 927
			label = "出站断墙 1170–1200 · 高 180", -- 927
			depth = LANE_ROAD, -- 927
			art = "wall" -- 927
		} -- 927
	}, -- 927
	zones = {{ -- 929
		x0 = 560, -- 929
		x1 = 960, -- 929
		y = 0, -- 929
		h = 120, -- 929
		tint = 3, -- 929
		label = "工台安全区 560–960" -- 929
	}}, -- 929
	arch = { -- 930
		x0 = 0, -- 930
		x1 = 0, -- 930
		y = 0, -- 930
		h = 0, -- 930
		label = "" -- 930
	}, -- 930
	stairs = {}, -- 931
	cart = NO_CART, -- 932
	spawns = {{ -- 933
		x = 820, -- 934
		y = 0, -- 934
		h = 84, -- 934
		depth = 16, -- 934
		label = "试射靶一 820", -- 934
		kind = "target" -- 934
	}, { -- 934
		x = 940, -- 935
		y = 0, -- 935
		h = 84, -- 935
		depth = -16, -- 935
		label = "试射靶二 940", -- 935
		kind = "target" -- 935
	}}, -- 935
	marks = {{x = 300, y = 0, kind = 0, label = "制前检查点 300"}, {x = 640, y = 0, kind = 3, label = "工台 640"}, {x = 960, y = 0, kind = 0, label = "制后检查点 960"}, {x = 1150, y = 0, kind = 0, label = "出站 1150"}}, -- 937
	dims = {{x0 = 560, x1 = 680, text = "工台 120"}, {x0 = 720, x1 = 768, text = "掩体 48"}}, -- 943
	campaign = { -- 947
		chapter = "O", -- 947
		act = 3, -- 947
		budget = 240, -- 947
		goal = "reach_exit", -- 947
		exitX = 1150, -- 947
		next = "escort4", -- 947
		checkpoint = 1, -- 947
		reloadPuzzle = true -- 947
	} -- 947
} -- 947
--- 第四段山道：边走边换弹的窄道，塌方与追兵逼玩家在换弹与脱身之间选。
____exports.ESCORT4_ROOM = { -- 953
	key = "escort4", -- 954
	originX = 0, -- 955
	name = "山道 · 第四段脱身", -- 956
	caption = "窄道上两个火器手与一个破障手；换弹时世界会慢下来，也可以滚身脱出", -- 957
	minX = 0, -- 958
	maxX = 1400, -- 959
	height = 240, -- 960
	depth = LANE_ROAD, -- 961
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 962
	solids = { -- 963
		{ -- 964
			x = 0, -- 964
			w = 50, -- 964
			h = 170, -- 964
			y = 0, -- 964
			label = "山道口 0–50", -- 964
			depth = LANE_ROAD, -- 964
			art = "wall" -- 964
		}, -- 964
		{ -- 965
			x = 380, -- 965
			w = 80, -- 965
			h = 40, -- 965
			y = 0, -- 965
			label = "塌方 380–460 · 高 40", -- 965
			lanes = {"lower", "middle"}, -- 965
			art = "cover_stone", -- 965
			id = "e4_fall" -- 965
		}, -- 965
		{ -- 966
			x = 680, -- 966
			w = 24, -- 966
			h = 50, -- 966
			y = 0, -- 966
			label = "薄木护板 680 · 高 50", -- 966
			lanes = {"upper"}, -- 966
			art = "cover_wood", -- 966
			id = "e4_wood", -- 966
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 966
		}, -- 966
		{ -- 967
			x = 900, -- 967
			w = 60, -- 967
			h = 36, -- 967
			y = 0, -- 967
			label = "断口 900–960 · 高 36（可跳）", -- 967
			lanes = {"lower", "middle"}, -- 967
			art = "cover_stone" -- 967
		}, -- 967
		{ -- 968
			x = 1120, -- 968
			w = 40, -- 968
			h = 32, -- 968
			y = 0, -- 968
			label = "倒石 1120 · 高 32", -- 968
			lanes = {"lower"}, -- 968
			art = "cover_stone" -- 968
		}, -- 968
		{ -- 969
			x = 1350, -- 969
			w = 50, -- 969
			h = 200, -- 969
			y = 0, -- 969
			label = "山道尾壁 1350–1400 · 高 200", -- 969
			depth = LANE_ROAD, -- 969
			art = "wall" -- 969
		} -- 969
	}, -- 969
	zones = {{ -- 971
		x0 = 500, -- 971
		x1 = 900, -- 971
		y = 0, -- 971
		h = 160, -- 971
		tint = 2, -- 971
		label = "窄道 500–900" -- 971
	}}, -- 971
	arch = { -- 972
		x0 = 0, -- 972
		x1 = 0, -- 972
		y = 0, -- 972
		h = 0, -- 972
		label = "" -- 972
	}, -- 972
	stairs = {}, -- 973
	cart = NO_CART, -- 974
	spawns = {{ -- 975
		x = 620, -- 976
		y = 0, -- 976
		h = 84, -- 976
		depth = 32, -- 976
		label = "火器手 620 · 中档", -- 976
		kind = "gunner", -- 976
		drop = "ammo" -- 976
	}, { -- 976
		x = 840, -- 977
		y = 0, -- 977
		h = 84, -- 977
		depth = -28, -- 977
		label = "火器手 840 · 浅档", -- 977
		kind = "gunner", -- 977
		drop = "ammo" -- 977
	}, { -- 977
		x = 1060, -- 978
		y = 0, -- 978
		h = 84, -- 978
		depth = 24, -- 978
		label = "破障手 1060", -- 978
		kind = "breaker", -- 978
		drop = "wedge" -- 978
	}}, -- 978
	marks = {{x = 200, y = 0, kind = 3, label = "进山道 200"}, {x = 476, y = 0, kind = 3, label = "塌方后 476"}, {x = 960, y = 0, kind = 0, label = "断口 960"}, {x = 1300, y = 0, kind = 0, label = "山道出口 1300"}}, -- 980
	dims = {{x0 = 380, x1 = 460, text = "塌方 80"}, {x0 = 900, x1 = 960, text = "断口 60"}}, -- 986
	campaign = { -- 990
		chapter = "O", -- 990
		act = 4, -- 990
		budget = 240, -- 990
		goal = "reach_exit", -- 990
		exitX = 1300, -- 990
		next = "escort5", -- 990
		checkpoint = 1, -- 990
		reloadPuzzle = true -- 990
	} -- 990
} -- 990
--- 第五段山道：带着自己改制的武器走到塔门；出口直接接北塔。
____exports.ESCORT5_ROOM = { -- 996
	key = "escort5", -- 997
	originX = 0, -- 998
	name = "塔前山道 · 第五段", -- 999
	caption = "最后一段：带自己的武器走到塔门，走到 1320 就进北塔", -- 1000
	minX = 0, -- 1001
	maxX = 1400, -- 1002
	height = 240, -- 1003
	depth = LANE_ROAD, -- 1004
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1005
	solids = { -- 1006
		{ -- 1007
			x = 0, -- 1007
			w = 50, -- 1007
			h = 170, -- 1007
			y = 0, -- 1007
			label = "山道口 0–50", -- 1007
			depth = LANE_ROAD, -- 1007
			art = "wall" -- 1007
		}, -- 1007
		{ -- 1008
			x = 320, -- 1008
			w = 96, -- 1008
			h = 44, -- 1008
			y = 0, -- 1008
			label = "石阶塌墙 320–416 · 高 44", -- 1008
			lanes = {"lower", "middle"}, -- 1008
			art = "cover_stone", -- 1008
			id = "e5_wall" -- 1008
		}, -- 1008
		{ -- 1009
			x = 700, -- 1009
			w = 160, -- 1009
			h = 36, -- 1009
			y = 0, -- 1009
			label = "石台 700–860 · 高 36（可跳）", -- 1009
			lanes = {"lower"}, -- 1009
			art = "cover_wood" -- 1009
		}, -- 1009
		{ -- 1010
			x = 1050, -- 1010
			w = 40, -- 1010
			h = 140, -- 1010
			y = 0, -- 1010
			label = "塔前门柱 1050", -- 1010
			lanes = {"lower", "upper"}, -- 1010
			art = "gate_post" -- 1010
		}, -- 1010
		{ -- 1011
			x = 1370, -- 1011
			w = 30, -- 1011
			h = 200, -- 1011
			y = 0, -- 1011
			label = "塔前壁 1370–1400 · 高 200", -- 1011
			depth = LANE_ROAD, -- 1011
			art = "wall" -- 1011
		} -- 1011
	}, -- 1011
	zones = {{ -- 1013
		x0 = 600, -- 1013
		x1 = 960, -- 1013
		y = 0, -- 1013
		h = 160, -- 1013
		tint = 4, -- 1013
		label = "塔前 600–960" -- 1013
	}}, -- 1013
	arch = { -- 1014
		x0 = 0, -- 1014
		x1 = 0, -- 1014
		y = 0, -- 1014
		h = 0, -- 1014
		label = "" -- 1014
	}, -- 1014
	stairs = {{ -- 1015
		x0 = 860, -- 1015
		x1 = 980, -- 1015
		y0 = 0, -- 1015
		y1 = 40, -- 1015
		steps = 3, -- 1015
		label = "石台斜走 860–980", -- 1015
		lanes = {"lower", "middle"} -- 1015
	}}, -- 1015
	cart = NO_CART, -- 1016
	spawns = {{ -- 1017
		x = 560, -- 1018
		y = 0, -- 1018
		h = 84, -- 1018
		depth = 32, -- 1018
		label = "火器手 560 · 中档", -- 1018
		kind = "gunner", -- 1018
		drop = "ammo" -- 1018
	}, { -- 1018
		x = 780, -- 1019
		y = 0, -- 1019
		h = 84, -- 1019
		depth = -28, -- 1019
		label = "火器手 780 · 浅档", -- 1019
		kind = "gunner", -- 1019
		drop = "ammo" -- 1019
	}, { -- 1019
		x = 980, -- 1020
		y = 0, -- 1020
		h = 84, -- 1020
		depth = 24, -- 1020
		label = "持盾手 980", -- 1020
		kind = "shield", -- 1020
		drop = "shield" -- 1020
	}}, -- 1020
	marks = {{x = 200, y = 0, kind = 3, label = "进塔前 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 960, y = 0, kind = 0, label = "塔前 960"}, {x = 1320, y = 0, kind = 0, label = "塔门 1320"}}, -- 1022
	dims = {{x0 = 320, x1 = 416, text = "塌墙 96"}, {x0 = 700, x1 = 860, text = "石台 160"}}, -- 1028
	campaign = { -- 1032
		chapter = "O", -- 1032
		act = 5, -- 1032
		budget = 240, -- 1032
		goal = "reach_exit", -- 1032
		exitX = 1320, -- 1032
		next = "tower", -- 1032
		checkpoint = 1, -- 1032
		reloadPuzzle = true -- 1032
	} -- 1032
} -- 1032
--- 男主线五段护送（escort1 / escort2 / escort4 / escort5）的种子驱动遭遇变体池：
-- - 变体 0 与房间默认 spawns 完全一致（兼容基准回放与调试夹具）；
-- - 变体 1 / 变体 2 在正式与章节男主线按 (seed, attempt, roomKey) 确定性切换敌兵编组与掉落，
--   让每轮护送与倒地重开具备真正的局内战术变化。
____exports.ESCORT_VARIANTS = {escort1 = {____exports.ESCORT1_ROOM.spawns, {{ -- 1041
	x = 760, -- 1045
	y = 0, -- 1045
	h = 84, -- 1045
	depth = 28, -- 1045
	label = "火器手 760 · 上档", -- 1045
	kind = "gunner", -- 1045
	drop = "ammo" -- 1045
}, { -- 1045
	x = 940, -- 1046
	y = 0, -- 1046
	h = 84, -- 1046
	depth = 0, -- 1046
	label = "破障手 940 · 中档", -- 1046
	kind = "breaker", -- 1046
	drop = "wedge" -- 1046
}, { -- 1046
	x = 1140, -- 1047
	y = 0, -- 1047
	h = 84, -- 1047
	depth = -24, -- 1047
	label = "火器手 1140 · 浅档", -- 1047
	kind = "gunner", -- 1047
	drop = "ammo" -- 1047
}, { -- 1047
	x = 1260, -- 1048
	y = 0, -- 1048
	h = 84, -- 1048
	depth = 24, -- 1048
	label = "破障手 1260 · 上档", -- 1048
	kind = "breaker", -- 1048
	drop = "wedge" -- 1048
}}, {{ -- 1048
	x = 800, -- 1051
	y = 0, -- 1051
	h = 84, -- 1051
	depth = 0, -- 1051
	label = "持盾手 800 · 中档", -- 1051
	kind = "shield", -- 1051
	drop = "shield" -- 1051
}, { -- 1051
	x = 1020, -- 1052
	y = 0, -- 1052
	h = 84, -- 1052
	depth = 32, -- 1052
	label = "火器手 1020 · 上档", -- 1052
	kind = "gunner", -- 1052
	drop = "ammo" -- 1052
}, { -- 1052
	x = 1180, -- 1053
	y = 0, -- 1053
	h = 84, -- 1053
	depth = -28, -- 1053
	label = "火器手 1180 · 浅档", -- 1053
	kind = "gunner", -- 1053
	drop = "ammo" -- 1053
}}}, escort2 = {____exports.ESCORT2_ROOM.spawns, {{ -- 1053
	x = 680, -- 1059
	y = 0, -- 1059
	h = 84, -- 1059
	depth = -24, -- 1059
	label = "破障手 680 · 浅档", -- 1059
	kind = "breaker", -- 1059
	drop = "wedge" -- 1059
}, { -- 1059
	x = 920, -- 1060
	y = 0, -- 1060
	h = 84, -- 1060
	depth = 32, -- 1060
	label = "火器手 920 · 上档", -- 1060
	kind = "gunner", -- 1060
	drop = "ammo" -- 1060
}, { -- 1060
	x = 1140, -- 1061
	y = 0, -- 1061
	h = 84, -- 1061
	depth = 20, -- 1061
	label = "破障手 1140 · 上档", -- 1061
	kind = "breaker", -- 1061
	drop = "wedge" -- 1061
}, { -- 1061
	x = 1260, -- 1062
	y = 0, -- 1062
	h = 84, -- 1062
	depth = -20, -- 1062
	label = "火器手 1260 · 浅档", -- 1062
	kind = "gunner", -- 1062
	drop = "ammo" -- 1062
}}, {{ -- 1062
	x = 640, -- 1065
	y = 0, -- 1065
	h = 84, -- 1065
	depth = 32, -- 1065
	label = "火器手 640 · 上档", -- 1065
	kind = "gunner", -- 1065
	drop = "ammo" -- 1065
}, { -- 1065
	x = 880, -- 1066
	y = 0, -- 1066
	h = 84, -- 1066
	depth = 0, -- 1066
	label = "持盾手 880 · 中档", -- 1066
	kind = "shield", -- 1066
	drop = "shield" -- 1066
}, { -- 1066
	x = 1140, -- 1067
	y = 0, -- 1067
	h = 84, -- 1067
	depth = -28, -- 1067
	label = "火器手 1140 · 浅档", -- 1067
	kind = "gunner", -- 1067
	drop = "ammo" -- 1067
}}}, escort4 = {____exports.ESCORT4_ROOM.spawns, {{ -- 1067
	x = 580, -- 1073
	y = 0, -- 1073
	h = 84, -- 1073
	depth = -24, -- 1073
	label = "火器手 580 · 浅档", -- 1073
	kind = "gunner", -- 1073
	drop = "ammo" -- 1073
}, { -- 1073
	x = 780, -- 1074
	y = 0, -- 1074
	h = 84, -- 1074
	depth = 16, -- 1074
	label = "破障手 780 · 中档", -- 1074
	kind = "breaker", -- 1074
	drop = "wedge" -- 1074
}, { -- 1074
	x = 980, -- 1075
	y = 0, -- 1075
	h = 84, -- 1075
	depth = -16, -- 1075
	label = "持盾手 980 · 浅档", -- 1075
	kind = "shield", -- 1075
	drop = "shield" -- 1075
}, { -- 1075
	x = 1140, -- 1076
	y = 0, -- 1076
	h = 84, -- 1076
	depth = 28, -- 1076
	label = "火器手 1140 · 上档", -- 1076
	kind = "gunner", -- 1076
	drop = "ammo" -- 1076
}}, {{ -- 1076
	x = 640, -- 1079
	y = 0, -- 1079
	h = 84, -- 1079
	depth = 16, -- 1079
	label = "持盾手 640 · 中档", -- 1079
	kind = "shield", -- 1079
	drop = "shield" -- 1079
}, { -- 1079
	x = 820, -- 1080
	y = 0, -- 1080
	h = 84, -- 1080
	depth = -28, -- 1080
	label = "火器手 820 · 浅档", -- 1080
	kind = "gunner", -- 1080
	drop = "ammo" -- 1080
}, { -- 1080
	x = 1020, -- 1081
	y = 0, -- 1081
	h = 84, -- 1081
	depth = 0, -- 1081
	label = "破障手 1020 · 中档", -- 1081
	kind = "breaker", -- 1081
	drop = "wedge" -- 1081
}, { -- 1081
	x = 1180, -- 1082
	y = 0, -- 1082
	h = 84, -- 1082
	depth = 28, -- 1082
	label = "火器手 1180 · 上档", -- 1082
	kind = "gunner", -- 1082
	drop = "ammo" -- 1082
}}}, escort5 = {____exports.ESCORT5_ROOM.spawns, {{ -- 1082
	x = 520, -- 1088
	y = 0, -- 1088
	h = 84, -- 1088
	depth = -24, -- 1088
	label = "火器手 520 · 浅档", -- 1088
	kind = "gunner", -- 1088
	drop = "ammo" -- 1088
}, { -- 1088
	x = 740, -- 1089
	y = 0, -- 1089
	h = 84, -- 1089
	depth = 16, -- 1089
	label = "持盾手 740 · 中档", -- 1089
	kind = "shield", -- 1089
	drop = "shield" -- 1089
}, { -- 1089
	x = 920, -- 1090
	y = 0, -- 1090
	h = 84, -- 1090
	depth = -20, -- 1090
	label = "破障手 920 · 浅档", -- 1090
	kind = "breaker", -- 1090
	drop = "wedge" -- 1090
}, { -- 1090
	x = 1100, -- 1091
	y = 0, -- 1091
	h = 84, -- 1091
	depth = 28, -- 1091
	label = "火器手 1100 · 上档", -- 1091
	kind = "gunner", -- 1091
	drop = "ammo" -- 1091
}}, {{ -- 1091
	x = 580, -- 1094
	y = 0, -- 1094
	h = 84, -- 1094
	depth = 0, -- 1094
	label = "持盾手 580 · 中档", -- 1094
	kind = "shield", -- 1094
	drop = "shield" -- 1094
}, { -- 1094
	x = 760, -- 1095
	y = 0, -- 1095
	h = 84, -- 1095
	depth = 32, -- 1095
	label = "火器手 760 · 上档", -- 1095
	kind = "gunner", -- 1095
	drop = "ammo" -- 1095
}, { -- 1095
	x = 940, -- 1096
	y = 0, -- 1096
	h = 84, -- 1096
	depth = -28, -- 1096
	label = "火器手 940 · 浅档", -- 1096
	kind = "gunner", -- 1096
	drop = "ammo" -- 1096
}, { -- 1096
	x = 1100, -- 1097
	y = 0, -- 1097
	h = 84, -- 1097
	depth = 16, -- 1097
	label = "持盾手 1100 · 中档", -- 1097
	kind = "shield", -- 1097
	drop = "shield" -- 1097
}}}} -- 1097
--- S1 十字街：同一个街口先教单方向火器，再让破障手从街角压近。
-- 外檐线与布行线都从这里的出口分叉；井背是退回点，窗台是可选的翻窗捷径。
____exports.S1_CROSSROAD = { -- 1106
	key = "s1-crossroad", -- 1107
	name = "S1 · 十字街", -- 1108
	caption = "井背 → 摊后窄道 → 观察转角 → 街角压近者。薄木挡与窗台分别通向 S2 的两条线。", -- 1109
	originX = 0, -- 1110
	minX = 0, -- 1111
	maxX = 1600, -- 1112
	height = 220, -- 1113
	depth = LANE_ROAD, -- 1114
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 1115
	solids = { -- 1116
		{ -- 1117
			x = 180, -- 1117
			w = 88, -- 1117
			h = 56, -- 1117
			y = 0, -- 1117
			label = "井背 180–268 · 高 56", -- 1117
			lanes = {"lower"}, -- 1117
			art = "cover_stone", -- 1117
			id = "s1_well" -- 1117
		}, -- 1117
		{ -- 1118
			x = 360, -- 1118
			w = 160, -- 1118
			h = 44, -- 1118
			y = 0, -- 1118
			label = "摊后柜台 360–520 · 高 44", -- 1118
			lanes = {"lower", "middle"}, -- 1118
			art = "cover_wood" -- 1118
		}, -- 1118
		{ -- 1119
			x = 620, -- 1119
			w = 44, -- 1119
			h = 24, -- 1119
			y = 0, -- 1119
			label = "观察转角石基 620–664 · 高 24", -- 1119
			lanes = {"lower"}, -- 1119
			art = "cover_stone" -- 1119
		}, -- 1119
		{ -- 1120
			x = 1130, -- 1120
			w = 20, -- 1120
			h = 120, -- 1120
			y = 0, -- 1120
			label = "窗柱左", -- 1120
			lanes = {"upper"}, -- 1120
			art = "wall" -- 1120
		}, -- 1120
		{ -- 1121
			x = 1150, -- 1121
			w = 80, -- 1121
			h = 44, -- 1121
			y = 0, -- 1121
			label = "窗台 1150–1230 · 高 44", -- 1121
			lanes = {"upper"}, -- 1121
			art = "cover_wood" -- 1121
		}, -- 1121
		{ -- 1122
			x = 1230, -- 1122
			w = 20, -- 1122
			h = 120, -- 1122
			y = 0, -- 1122
			label = "窗柱右", -- 1122
			lanes = {"upper"}, -- 1122
			art = "wall" -- 1122
		}, -- 1122
		{ -- 1123
			x = 1460, -- 1123
			w = 40, -- 1123
			h = 140, -- 1123
			y = 0, -- 1123
			label = "街尾门柱", -- 1123
			lanes = {"lower", "upper"}, -- 1123
			art = "gate_post" -- 1123
		} -- 1123
	}, -- 1123
	zones = {{ -- 1125
		x0 = 700, -- 1125
		x1 = 960, -- 1125
		y = 0, -- 1125
		h = 150, -- 1125
		tint = 1, -- 1125
		label = "街角交火 700–960" -- 1125
	}}, -- 1125
	arch = { -- 1126
		x0 = 0, -- 1126
		x1 = 0, -- 1126
		y = 0, -- 1126
		h = 0, -- 1126
		label = "" -- 1126
	}, -- 1126
	stairs = {{ -- 1127
		x0 = 900, -- 1127
		x1 = 1040, -- 1127
		y0 = 0, -- 1127
		y1 = 40, -- 1127
		steps = 4, -- 1127
		label = "石基斜走 900–1040 · 高 40", -- 1127
		lanes = {"lower", "middle"} -- 1127
	}}, -- 1127
	cart = NO_CART, -- 1128
	spawns = {{ -- 1129
		x = 760, -- 1130
		y = 0, -- 1130
		h = 84, -- 1130
		depth = 32, -- 1130
		label = "单方向火器手 760", -- 1130
		kind = "gunner", -- 1130
		drop = "ammo" -- 1130
	}, { -- 1130
		x = 880, -- 1131
		y = 0, -- 1131
		h = 84, -- 1131
		label = "街角压近者 880", -- 1131
		kind = "breaker", -- 1131
		drop = "wedge" -- 1131
	}}, -- 1131
	marks = {{x = 220, y = 0, kind = 1, label = "井背安全点 220"}, {x = 640, y = 0, kind = 0, label = "观察转角 640"}, {x = 1190, y = 0, kind = 0, label = "窗台捷径 1190"}, {x = 1500, y = 0, kind = 0, label = "出口 1500"}}, -- 1133
	dims = {{x0 = 180, x1 = 268, text = "井 88"}, {x0 = 360, x1 = 520, text = "柜台 160"}, {x0 = 900, x1 = 1040, text = "石基 140"}}, -- 1139
	companion = {waitX = 220, waitDepth = -32, joinX = 900}, -- 1144
	campaign = { -- 1145
		chapter = "S", -- 1145
		act = 1, -- 1145
		budget = 210, -- 1145
		goal = "reach_exit", -- 1145
		next = "s2-drygoods", -- 1145
		exitX = 1500, -- 1145
		checkpoint = 1 -- 1145
	} -- 1145
} -- 1145
--- S2 布行与外檐：近檐柱下短跨、可碎摊挡与转角装卸面是一条线；
-- 从染布架侧面进布行、绕柜到窗板背后放板、后仓折回是另一条线。两条线同通牌楼。
____exports.S2_DRYGOODS = { -- 1152
	key = "s2-drygoods", -- 1153
	name = "S2 · 布行与外檐", -- 1154
	caption = "近檐：檐柱短跨、薄木摊挡、装卸面。远帘：染布架入内、绕柜、放窗板、后仓折回。两路同通牌楼。", -- 1155
	originX = 1600, -- 1156
	minX = 0, -- 1157
	maxX = 1800, -- 1158
	height = 230, -- 1159
	depth = LANE_ROAD, -- 1160
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1161
	pickups = {{ -- 1162
		id = "s2_scrap_1", -- 1163
		kind = "scrap", -- 1163
		x = 520, -- 1163
		y = 0, -- 1163
		depth = 0, -- 1163
		label = "废木料 · 薄木摊挡脚下" -- 1163
	}, { -- 1163
		id = "s2_scrap_2", -- 1164
		kind = "scrap", -- 1164
		x = 760, -- 1164
		y = 0, -- 1164
		depth = 0, -- 1164
		label = "废木料 · 装卸面旁" -- 1164
	}}, -- 1164
	solids = { -- 1166
		{ -- 1167
			x = 100, -- 1167
			w = 24, -- 1167
			h = 130, -- 1167
			y = 0, -- 1167
			label = "檐柱 100", -- 1167
			lanes = {"middle"}, -- 1167
			art = "cover_wood" -- 1167
		}, -- 1167
		{ -- 1168
			x = 240, -- 1168
			w = 24, -- 1168
			h = 130, -- 1168
			y = 0, -- 1168
			label = "檐柱 240", -- 1168
			lanes = {"middle"}, -- 1168
			art = "cover_wood" -- 1168
		}, -- 1168
		{ -- 1169
			x = 460, -- 1170
			w = 100, -- 1170
			h = 48, -- 1170
			y = 0, -- 1170
			label = "薄木摊挡 460–560 · 高 48", -- 1170
			lanes = {"middle", "upper"}, -- 1170
			art = "thin_wood", -- 1171
			id = "s2_wood", -- 1171
			breakable = {kind = "thin_wood", hp = 2, wedgeHp = 1} -- 1171
		}, -- 1171
		{ -- 1173
			x = 560, -- 1173
			w = 36, -- 1173
			h = 130, -- 1173
			y = 0, -- 1173
			label = "永久石柱 560–596", -- 1173
			lanes = {"upper"}, -- 1173
			art = "cover_stone" -- 1173
		}, -- 1173
		{ -- 1174
			x = 700, -- 1174
			w = 120, -- 1174
			h = 32, -- 1174
			y = 0, -- 1174
			label = "转角装卸面 700–820 · 高 32", -- 1174
			lanes = {"middle"}, -- 1174
			art = "cover_stone" -- 1174
		}, -- 1174
		{ -- 1175
			x = 340, -- 1175
			w = 120, -- 1175
			h = 44, -- 1175
			y = 0, -- 1175
			label = "布行柜台 340–460 · 高 44", -- 1175
			lanes = {"upper"}, -- 1175
			art = "cover_wood" -- 1175
		}, -- 1175
		{ -- 1176
			x = 600, -- 1177
			w = 80, -- 1177
			h = 72, -- 1177
			y = 0, -- 1177
			label = "窗板背后 600–680", -- 1177
			lanes = {"upper"}, -- 1177
			art = "board", -- 1178
			id = "s2_board", -- 1178
			interact = {kind = "open_board", reach = 46} -- 1178
		}, -- 1178
		{ -- 1180
			x = 600, -- 1181
			w = 80, -- 1181
			h = 40, -- 1181
			y = 0, -- 1181
			label = "放下的窗板 600–680", -- 1181
			lanes = {"lower"}, -- 1181
			art = "board", -- 1182
			id = "s2_board_cover", -- 1182
			soft = true, -- 1182
			hidden = true -- 1182
		}, -- 1182
		{ -- 1184
			x = 1560, -- 1184
			w = 30, -- 1184
			h = 150, -- 1184
			y = 0, -- 1184
			label = "牌楼左柱", -- 1184
			lanes = {"lower", "upper"}, -- 1184
			art = "gate_post" -- 1184
		}, -- 1184
		{ -- 1185
			x = 1700, -- 1185
			w = 30, -- 1185
			h = 150, -- 1185
			y = 0, -- 1185
			label = "牌楼右柱", -- 1185
			lanes = {"lower", "upper"}, -- 1185
			art = "gate_post" -- 1185
		} -- 1185
	}, -- 1185
	zones = {{ -- 1187
		x0 = 640, -- 1187
		x1 = 1300, -- 1187
		y = 0, -- 1187
		h = 150, -- 1187
		tint = 1, -- 1187
		label = "转角装卸面交火 700–1200" -- 1187
	}}, -- 1187
	arch = { -- 1188
		x0 = 0, -- 1188
		x1 = 0, -- 1188
		y = 0, -- 1188
		h = 0, -- 1188
		label = "" -- 1188
	}, -- 1188
	stairs = {}, -- 1189
	cart = NO_CART, -- 1190
	spawns = {{ -- 1191
		x = 940, -- 1192
		y = 0, -- 1192
		h = 84, -- 1192
		depth = 0, -- 1192
		label = "持盾手 940", -- 1192
		kind = "shield", -- 1192
		shieldHp = 2, -- 1192
		drop = "shield" -- 1192
	}, { -- 1192
		x = 1060, -- 1193
		y = 0, -- 1193
		h = 84, -- 1193
		depth = 32, -- 1193
		label = "远侧火器手 1060", -- 1193
		kind = "gunner", -- 1193
		drop = "ammo" -- 1193
	}, { -- 1193
		x = 1140, -- 1194
		y = 0, -- 1194
		h = 84, -- 1194
		depth = 0, -- 1194
		label = "破障手 1140", -- 1194
		kind = "breaker", -- 1194
		drop = "wedge" -- 1194
	}}, -- 1194
	marks = {{x = 640, y = 0, kind = 1, label = "窗板后等待位 640"}, {x = 900, y = 0, kind = 0, label = "后仓汇合口 900"}, {x = 1740, y = 0, kind = 0, label = "牌楼出口 1740"}}, -- 1196
	dims = {{x0 = 100, x1 = 124, text = "檐柱 24"}, {x0 = 460, x1 = 560, text = "摊挡 100"}, {x0 = 700, x1 = 820, text = "装卸面 120"}}, -- 1201
	companion = {waitX = 640, waitDepth = 32, joinX = 900, followAfter = "open_board"}, -- 1206
	campaign = { -- 1207
		chapter = "S", -- 1207
		act = 2, -- 1207
		budget = 390, -- 1207
		goal = "reach_exit", -- 1207
		next = "s3-archway", -- 1207
		exitX = 1740, -- 1207
		checkpoint = 2 -- 1207
	} -- 1207
} -- 1207
--- S3 牌楼后巷：外檐线从低处进、布行线从高处进，两条入口在墙脚汇合。
-- 装卸坡可先上去看同一堆粮袋的敌位，再退半层接小满；也可以沿墙脚直接绕。
____exports.S3_ARCHWAY = { -- 1214
	key = "s3-archway", -- 1215
	name = "S3 · 牌楼后巷", -- 1216
	caption = "两高度入口看同一粮袋。登装卸坡看敌位再退半层接人，或沿墙脚绕走；候检门前两人停。", -- 1217
	originX = 3400, -- 1218
	minX = 0, -- 1219
	maxX = 1400, -- 1220
	height = 230, -- 1221
	depth = LANE_ROAD, -- 1222
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1223
	solids = { -- 1224
		{ -- 1225
			x = 0, -- 1225
			w = 180, -- 1225
			h = 32, -- 1225
			y = 0, -- 1225
			label = "高处进口台 0–180 · 高 32", -- 1225
			lanes = {"upper"}, -- 1225
			art = "cover_stone" -- 1225
		}, -- 1225
		{ -- 1226
			x = 380, -- 1226
			w = 140, -- 1226
			h = 64, -- 1226
			y = 0, -- 1226
			label = "装卸石台 380–520 · 高 64", -- 1226
			lanes = {"upper"}, -- 1226
			art = "cover_stone" -- 1226
		}, -- 1226
		{ -- 1227
			x = 560, -- 1227
			w = 160, -- 1227
			h = 48, -- 1227
			y = 0, -- 1227
			label = "粮袋堆 560–720 · 高 48", -- 1227
			lanes = {"lower", "middle"}, -- 1227
			art = "grain_sack" -- 1227
		}, -- 1227
		{ -- 1228
			x = 1260, -- 1228
			w = 30, -- 1228
			h = 140, -- 1228
			y = 0, -- 1228
			label = "候检门左柱", -- 1228
			lanes = {"lower", "upper"}, -- 1228
			art = "gate_post" -- 1228
		}, -- 1228
		{ -- 1229
			x = 1330, -- 1229
			w = 30, -- 1229
			h = 140, -- 1229
			y = 0, -- 1229
			label = "候检门右柱", -- 1229
			lanes = {"lower", "upper"}, -- 1229
			art = "gate_post" -- 1229
		} -- 1229
	}, -- 1229
	zones = {{ -- 1231
		x0 = 780, -- 1231
		x1 = 1060, -- 1231
		y = 0, -- 1231
		h = 150, -- 1231
		tint = 1, -- 1231
		label = "后巷交火 780–1060" -- 1231
	}}, -- 1231
	arch = { -- 1232
		x0 = 0, -- 1232
		x1 = 0, -- 1232
		y = 0, -- 1232
		h = 0, -- 1232
		label = "" -- 1232
	}, -- 1232
	stairs = {{ -- 1233
		x0 = 140, -- 1234
		x1 = 200, -- 1234
		y0 = 0, -- 1234
		y1 = 32, -- 1234
		steps = 3, -- 1234
		label = "进口台阶", -- 1234
		lanes = {"upper"} -- 1234
	}, { -- 1234
		x0 = 260, -- 1235
		x1 = 380, -- 1235
		y0 = 0, -- 1235
		y1 = 64, -- 1235
		steps = 4, -- 1235
		label = "装卸坡 260–380 · 高 64", -- 1235
		lanes = {"upper"} -- 1235
	}}, -- 1235
	cart = NO_CART, -- 1237
	spawns = {{ -- 1238
		x = 860, -- 1239
		y = 0, -- 1239
		h = 84, -- 1239
		depth = 32, -- 1239
		label = "高处火器手 860", -- 1239
		kind = "gunner", -- 1239
		drop = "ammo" -- 1239
	}, { -- 1239
		x = 980, -- 1240
		y = 0, -- 1240
		h = 84, -- 1240
		depth = 0, -- 1240
		label = "墙脚火器手 980", -- 1240
		kind = "gunner", -- 1240
		drop = "ammo" -- 1240
	}}, -- 1240
	marks = {{x = 440, y = 0, kind = 0, label = "装卸坡观察位 440"}, {x = 620, y = 0, kind = 1, label = "粮袋后安全点 620"}, {x = 1300, y = 0, kind = 0, label = "候检门前 1300"}}, -- 1242
	dims = {{x0 = 260, x1 = 380, text = "装卸坡 120"}, {x0 = 560, x1 = 720, text = "粮袋 160"}}, -- 1247
	companion = {waitX = 620, waitDepth = 0, joinX = 1240}, -- 1248
	campaign = { -- 1249
		chapter = "S", -- 1249
		act = 3, -- 1249
		budget = 180, -- 1249
		goal = "reach_exit", -- 1249
		next = "c1-yard", -- 1249
		exitX = 1320, -- 1249
		checkpoint = 3 -- 1249
	} -- 1249
} -- 1249
--- C1 候检院：侧门横闩在门背，粮棚可见但被队栏、查验台与棚柱交错挡住。
-- 绕缺口进栏，截断压近者或穿查验台后到棚口；正面看门，转到背面才抬得动闩。
____exports.C1_YARD = { -- 1256
	key = "c1-yard", -- 1257
	name = "C1 · 候检院", -- 1258
	caption = "队栏与查验台把粮棚切成几段。绕缺口进栏，压近者会截断通路；侧门横闩要转到门背才抬得动。", -- 1259
	originX = 4800, -- 1260
	minX = 0, -- 1261
	maxX = 1900, -- 1262
	height = 240, -- 1263
	depth = LANE_ROAD, -- 1264
	floors = {{y = 0, x0 = 0, x1 = 1900}}, -- 1265
	solids = { -- 1266
		{ -- 1267
			x = 280, -- 1267
			w = 340, -- 1267
			h = 28, -- 1267
			y = 0, -- 1267
			label = "候检队栏 280–620 · 高 28", -- 1267
			lanes = {"lower", "middle"}, -- 1267
			art = "fence" -- 1267
		}, -- 1267
		{ -- 1268
			x = 820, -- 1268
			w = 180, -- 1268
			h = 44, -- 1268
			y = 0, -- 1268
			label = "查验台 820–1000 · 高 44", -- 1268
			lanes = {"lower", "middle"}, -- 1268
			art = "cover_wood" -- 1268
		}, -- 1268
		{ -- 1269
			x = 1100, -- 1269
			w = 40, -- 1269
			h = 150, -- 1269
			y = 0, -- 1269
			label = "棚柱 1100–1140", -- 1269
			lanes = {"lower", "middle"}, -- 1269
			art = "cover_wood" -- 1269
		}, -- 1269
		{ -- 1270
			x = 1240, -- 1270
			w = 40, -- 1270
			h = 150, -- 1270
			y = 0, -- 1270
			label = "棚柱 1240–1280", -- 1270
			lanes = {"lower", "middle"}, -- 1270
			art = "cover_wood" -- 1270
		}, -- 1270
		{ -- 1271
			x = 1600, -- 1271
			w = 160, -- 1271
			h = 48, -- 1271
			y = 0, -- 1271
			label = "粮棚袋堆 1600–1760 · 高 48", -- 1271
			lanes = {"lower", "middle"}, -- 1271
			art = "grain_sack" -- 1271
		}, -- 1271
		{ -- 1272
			x = 1780, -- 1272
			w = 50, -- 1272
			h = 150, -- 1272
			y = 0, -- 1272
			label = "侧门 1780–1830", -- 1272
			depth = LANE_ROAD, -- 1272
			art = "wall", -- 1272
			id = "c1_door" -- 1272
		}, -- 1272
		{ -- 1273
			x = 1755, -- 1274
			w = 30, -- 1274
			h = 24, -- 1274
			y = 40, -- 1274
			label = "侧门横闩（门框上侧）", -- 1274
			lanes = {"upper"}, -- 1274
			art = "latch", -- 1275
			id = "c1_latch", -- 1275
			interact = {kind = "raise_latch", reach = 56} -- 1275
		} -- 1275
	}, -- 1275
	zones = {{ -- 1278
		x0 = 760, -- 1278
		x1 = 1080, -- 1278
		y = 0, -- 1278
		h = 150, -- 1278
		tint = 1, -- 1278
		label = "查验台截断 820–1000" -- 1278
	}}, -- 1278
	arch = { -- 1279
		x0 = 0, -- 1279
		x1 = 0, -- 1279
		y = 0, -- 1279
		h = 0, -- 1279
		label = "" -- 1279
	}, -- 1279
	stairs = {}, -- 1280
	cart = NO_CART, -- 1281
	spawns = {{ -- 1282
		x = 900, -- 1283
		y = 0, -- 1283
		h = 84, -- 1283
		depth = 0, -- 1283
		label = "截断压近者 900", -- 1283
		kind = "breaker", -- 1283
		drop = "wedge" -- 1283
	}, { -- 1283
		x = 1200, -- 1284
		y = 0, -- 1284
		h = 84, -- 1284
		depth = 32, -- 1284
		label = "棚柱后火器手 1200", -- 1284
		kind = "gunner", -- 1284
		drop = "ammo" -- 1284
	}}, -- 1284
	marks = {{x = 1000, y = 0, kind = 1, label = "查验台后等待位 1000"}, {x = 1700, y = 0, kind = 0, label = "侧门正面 1700"}, {x = 1860, y = 0, kind = 0, label = "门背出口 1860"}}, -- 1286
	dims = {{x0 = 820, x1 = 1000, text = "查验台 180"}, {x0 = 1780, x1 = 1830, text = "侧门 50"}}, -- 1291
	companion = {waitX = 1000, waitDepth = 0, joinX = 1700, followAfter = "raise_latch"}, -- 1292
	campaign = { -- 1293
		chapter = "C", -- 1293
		act = 1, -- 1293
		budget = 270, -- 1293
		goal = "raise_latch", -- 1293
		next = "c2-granary", -- 1293
		exitX = 1860, -- 1293
		checkpoint = 4 -- 1293
	} -- 1293
} -- 1293
--- C2 军粮棚：粮袋安全区居中，远柱木帘与近侧车轨分列。
-- 有残盾可以在暴露轨段架起来挡一发；空手路线先绕上远柱放帘，再回来握车柄。
____exports.C2_GRANARY = { -- 1300
	key = "c2-granary", -- 1301
	name = "C2 · 军粮棚", -- 1302
	caption = "空筐围挡、暴露轨段与远柱木帘。先绕上远柱放帘，或架残盾，再握车柄把车推入轮窝并抬连杆闩。", -- 1303
	originX = 6700, -- 1304
	minX = 0, -- 1305
	maxX = 1800, -- 1306
	height = 240, -- 1307
	depth = LANE_ROAD, -- 1308
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1309
	solids = { -- 1310
		{ -- 1311
			x = 900, -- 1312
			w = 76, -- 1312
			h = 44, -- 1312
			y = 0, -- 1312
			label = "空筐围挡 900–976 · 高 44", -- 1312
			lanes = {"lower", "middle"}, -- 1312
			art = "basket_wall", -- 1313
			id = "c2_basket", -- 1313
			breakable = {kind = "basket_wall", hp = 2, wedgeable = false} -- 1313
		}, -- 1313
		{ -- 1315
			x = 600, -- 1315
			w = 300, -- 1315
			h = 48, -- 1315
			y = 0, -- 1315
			label = "粮袋安全区 600–900 · 高 48", -- 1315
			lanes = {"lower", "middle"}, -- 1315
			art = "grain_sack" -- 1315
		}, -- 1315
		{ -- 1316
			x = 980, -- 1316
			w = 40, -- 1316
			h = 24, -- 1316
			y = 0, -- 1316
			label = "棚口下轨台 980–1020 · 高 24", -- 1316
			lanes = {"lower", "middle"}, -- 1316
			art = "cover_stone" -- 1316
		}, -- 1316
		{ -- 1317
			x = 1200, -- 1318
			w = 40, -- 1318
			h = 150, -- 1318
			y = 0, -- 1318
			label = "远柱 1200–1240 · 高 150", -- 1318
			lanes = {"upper"}, -- 1318
			art = "cover_wood", -- 1319
			id = "c2_post", -- 1319
			interact = {kind = "lower_curtain", reach = 46} -- 1319
		}, -- 1319
		{ -- 1321
			x = 1240, -- 1322
			w = 120, -- 1322
			h = 120, -- 1322
			y = 24, -- 1322
			label = "木帘落点 1240–1360", -- 1322
			lanes = {"lower", "middle"}, -- 1322
			art = "curtain", -- 1323
			soft = true, -- 1323
			id = "c2_curtain", -- 1323
			hidden = true -- 1323
		}, -- 1323
		{ -- 1325
			x = 1560, -- 1326
			w = 30, -- 1326
			h = 24, -- 1326
			y = 40, -- 1326
			label = "连杆抬闩 1560–1590", -- 1326
			lanes = {"middle"}, -- 1326
			art = "latch", -- 1327
			id = "c2_latch", -- 1327
			interact = {kind = "raise_latch", reach = 50} -- 1327
		}, -- 1327
		{ -- 1329
			x = 1720, -- 1329
			w = 30, -- 1329
			h = 150, -- 1329
			y = 0, -- 1329
			label = "棚尾门柱", -- 1329
			lanes = {"lower", "upper"}, -- 1329
			art = "gate_post" -- 1329
		} -- 1329
	}, -- 1329
	zones = {{ -- 1331
		x0 = 1000, -- 1331
		x1 = 1200, -- 1331
		y = 0, -- 1331
		h = 150, -- 1331
		tint = 1, -- 1331
		label = "暴露轨段 1000–1200" -- 1331
	}}, -- 1331
	arch = { -- 1332
		x0 = 0, -- 1332
		x1 = 0, -- 1332
		y = 0, -- 1332
		h = 0, -- 1332
		label = "" -- 1332
	}, -- 1332
	stairs = {}, -- 1333
	cart = { -- 1334
		startX = 1150, -- 1335
		endX = 1500, -- 1335
		baseY = 0, -- 1335
		depth = 0, -- 1335
		bodyW = 48, -- 1335
		bodyH = 26, -- 1335
		wheelR = 12, -- 1335
		handleOffset = -50, -- 1335
		clothSide = -1 -- 1335
	}, -- 1335
	spawns = {{ -- 1337
		x = 1580, -- 1338
		y = 0, -- 1338
		h = 84, -- 1338
		depth = 0, -- 1338
		label = "棚尾火器手 1580", -- 1338
		kind = "gunner", -- 1338
		drop = "ammo" -- 1338
	}, { -- 1338
		x = 1340, -- 1339
		y = 0, -- 1339
		h = 84, -- 1339
		depth = 32, -- 1339
		label = "远侧持盾手 1340", -- 1339
		kind = "shield", -- 1339
		shieldHp = 2, -- 1339
		drop = "shield" -- 1339
	}}, -- 1339
	marks = {{x = 760, y = 0, kind = 1, label = "袋堆后等待位 760"}, {x = 1100, y = 0, kind = 0, label = "车柄 1100"}, {x = 1500, y = 0, kind = 0, label = "轮窝 1500"}, {x = 1700, y = 0, kind = 0, label = "棚尾出口 1700"}}, -- 1341
	dims = {{x0 = 1150, x1 = 1500, text = "推车 350"}, {x0 = 1240, x1 = 1360, text = "木帘 120"}}, -- 1347
	companion = {waitX = 760, waitDepth = LANE_DEPTH.upper, joinX = 1700, groundBypass = {x0 = 600, x1 = 1020}}, -- 1348
	campaign = { -- 1349
		chapter = "C", -- 1349
		act = 2, -- 1349
		budget = 360, -- 1349
		goal = "dock_cart", -- 1349
		exitX = 1700, -- 1349
		checkpoint = 5 -- 1349
	} -- 1349
} -- 1349
____exports.CAMPAIGN_ROOMS = { -- 1352
	____exports.S1_CROSSROAD, -- 1352
	____exports.S2_DRYGOODS, -- 1352
	____exports.S3_ARCHWAY, -- 1352
	____exports.C1_YARD, -- 1352
	____exports.C2_GRANARY -- 1352
} -- 1352
____exports.ROOMS = { -- 1360
	____exports.PROLOGUE_ROOM, -- 1360
	____exports.STREET_ROOM, -- 1360
	____exports.S1_CROSSROAD, -- 1360
	____exports.S2_DRYGOODS, -- 1360
	____exports.S3_ARCHWAY, -- 1360
	____exports.C1_YARD, -- 1360
	____exports.C2_GRANARY, -- 1360
	____exports.CHECKPOINT_ROOM, -- 1360
	____exports.GATE_ROOM, -- 1360
	____exports.GATE_PATH_ROOM, -- 1360
	____exports.ESCORT1_ROOM, -- 1360
	____exports.ESCORT2_ROOM, -- 1360
	____exports.ESCORT3_ROOM, -- 1360
	____exports.ESCORT4_ROOM, -- 1360
	____exports.ESCORT5_ROOM, -- 1360
	____exports.OUTSIDE_ROOM, -- 1360
	____exports.VILLAGE_ROOM, -- 1360
	____exports.FOREST_ROOM, -- 1360
	____exports.TOWER_ROOM, -- 1360
	____exports.MUSEUM_ROOM -- 1360
} -- 1360
local function placeSolids(room) -- 1383
	local blocks = {} -- 1384
	for ____, solid in ipairs(room.solids) do -- 1385
		local x = solid.x + room.originX -- 1386
		if room.depth ~= nil and solid.lanes ~= nil then -- 1386
			for ____, depth in ipairs(laneFootprints(solid.lanes)) do -- 1388
				blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x, depth = depth, lanes = nil}) -- 1389
			end -- 1389
		else -- 1389
			blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x}) -- 1392
		end -- 1392
	end -- 1392
	return blocks -- 1395
end -- 1383
local function placeStairs(room) -- 1398
	local out = {} -- 1399
	for ____, stair in ipairs(room.stairs) do -- 1400
		local x0 = stair.x0 + room.originX -- 1401
		local x1 = stair.x1 + room.originX -- 1402
		if room.depth ~= nil and stair.lanes ~= nil then -- 1402
			for ____, depth in ipairs(laneFootprints(stair.lanes)) do -- 1404
				out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1, depth = depth, lanes = nil}) -- 1405
			end -- 1405
		else -- 1405
			out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1}) -- 1408
		end -- 1408
	end -- 1408
	return out -- 1411
end -- 1398
--- 把段内坐标搬进世界坐标：只加 originX，段内锚点一律不改。
-- 返回新对象，`rooms.ts` 里的常量保持可读的段内读数。
function ____exports.withOrigin(room) -- 1418
	local ox = room.originX -- 1419
	if ox == 0 then -- 1419
		return room.depth == nil and room or __TS__ObjectAssign( -- 1421
			{}, -- 1421
			room, -- 1421
			{ -- 1421
				solids = placeSolids(room), -- 1421
				stairs = placeStairs(room) -- 1421
			} -- 1421
		) -- 1421
	end -- 1421
	local function shift(x) -- 1423
		return x + ox -- 1423
	end -- 1423
	local ____room_key_13 = room.key -- 1425
	local ____room_name_14 = room.name -- 1426
	local ____room_caption_15 = room.caption -- 1427
	local ____shift_result_16 = shift(room.minX) -- 1429
	local ____shift_result_17 = shift(room.maxX) -- 1430
	local ____room_height_18 = room.height -- 1431
	local ____room_depth_19 = room.depth -- 1432
	local ____TS__ArrayMap_result_20 = __TS__ArrayMap( -- 1433
		room.floors, -- 1433
		function(____, f) return { -- 1433
			y = f.y, -- 1433
			x0 = shift(f.x0), -- 1433
			x1 = shift(f.x1) -- 1433
		} end -- 1433
	) -- 1433
	local ____placeSolids_result_21 = placeSolids(room) -- 1434
	local ____TS__ArrayMap_result_22 = __TS__ArrayMap( -- 1435
		room.zones, -- 1435
		function(____, z) return { -- 1435
			x0 = shift(z.x0), -- 1435
			x1 = shift(z.x1), -- 1435
			y = z.y, -- 1435
			h = z.h, -- 1435
			tint = z.tint, -- 1435
			label = z.label -- 1435
		} end -- 1435
	) -- 1435
	local ____TS__ObjectAssign_result_23 = __TS__ObjectAssign( -- 1436
		{}, -- 1436
		room.arch, -- 1436
		{ -- 1436
			x0 = shift(room.arch.x0), -- 1436
			x1 = shift(room.arch.x1) -- 1436
		} -- 1436
	) -- 1436
	local ____placeStairs_result_24 = placeStairs(room) -- 1437
	local ____TS__ObjectAssign_result_25 = __TS__ObjectAssign( -- 1438
		{}, -- 1438
		room.cart, -- 1439
		{ -- 1438
			startX = shift(room.cart.startX), -- 1440
			endX = shift(room.cart.endX) -- 1441
		} -- 1441
	) -- 1441
	local ____TS__ArrayMap_result_26 = __TS__ArrayMap( -- 1443
		room.spawns, -- 1443
		function(____, s) return __TS__ObjectAssign( -- 1443
			{}, -- 1443
			s, -- 1443
			{x = shift(s.x)} -- 1443
		) end -- 1443
	) -- 1443
	local ____TS__ArrayMap_result_27 = __TS__ArrayMap( -- 1444
		room.marks, -- 1444
		function(____, m) return { -- 1444
			x = shift(m.x), -- 1444
			y = m.y, -- 1444
			kind = m.kind, -- 1444
			label = m.label -- 1444
		} end -- 1444
	) -- 1444
	local ____TS__ArrayMap_result_28 = __TS__ArrayMap( -- 1445
		room.dims, -- 1445
		function(____, d) return { -- 1445
			x0 = shift(d.x0), -- 1445
			x1 = shift(d.x1), -- 1445
			text = d.text -- 1445
		} end -- 1445
	) -- 1445
	local ____temp_0 -- 1446
	if room.scavenger == nil then -- 1446
		____temp_0 = nil -- 1446
	else -- 1446
		____temp_0 = { -- 1446
			x0 = shift(room.scavenger.x0), -- 1447
			x1 = shift(room.scavenger.x1), -- 1447
			y = room.scavenger.y, -- 1447
			h = room.scavenger.h, -- 1447
			patrolSpeed = room.scavenger.patrolSpeed, -- 1448
			approachSpeed = room.scavenger.approachSpeed, -- 1448
			hearTicks = room.scavenger.hearTicks, -- 1449
			stallTicks = room.scavenger.stallTicks, -- 1449
			range = room.scavenger.range -- 1449
		} -- 1449
	end -- 1449
	local ____temp_1 -- 1451
	if room.bottle == nil then -- 1451
		____temp_1 = nil -- 1451
	else -- 1451
		____temp_1 = { -- 1451
			x = shift(room.bottle.x), -- 1451
			y = room.bottle.y -- 1451
		} -- 1451
	end -- 1451
	local ____temp_2 -- 1452
	if room.brickX == nil then -- 1452
		____temp_2 = nil -- 1452
	else -- 1452
		____temp_2 = shift(room.brickX) -- 1452
	end -- 1452
	local ____temp_3 -- 1453
	if room.basinX == nil then -- 1453
		____temp_3 = nil -- 1453
	else -- 1453
		____temp_3 = shift(room.basinX) -- 1453
	end -- 1453
	local ____temp_4 -- 1454
	if room.softX == nil then -- 1454
		____temp_4 = nil -- 1454
	else -- 1454
		____temp_4 = shift(room.softX) -- 1454
	end -- 1454
	local ____temp_5 -- 1455
	if room.passLine == nil then -- 1455
		____temp_5 = nil -- 1455
	else -- 1455
		____temp_5 = shift(room.passLine) -- 1455
	end -- 1455
	local ____temp_6 -- 1456
	if room.campaign == nil then -- 1456
		____temp_6 = nil -- 1456
	else -- 1456
		____temp_6 = __TS__ObjectAssign( -- 1456
			{}, -- 1456
			room.campaign, -- 1456
			{exitX = shift(room.campaign.exitX)} -- 1456
		) -- 1456
	end -- 1456
	local ____temp_7 -- 1457
	if room.pickups == nil then -- 1457
		____temp_7 = nil -- 1457
	else -- 1457
		____temp_7 = __TS__ArrayMap( -- 1457
			room.pickups, -- 1457
			function(____, p) return __TS__ObjectAssign( -- 1457
				{}, -- 1457
				p, -- 1457
				{x = shift(p.x)} -- 1457
			) end -- 1457
		) -- 1457
	end -- 1457
	local ____temp_12 -- 1458
	if room.companion == nil then -- 1458
		____temp_12 = nil -- 1458
	else -- 1458
		local ____room_companion_11 = room.companion -- 1459
		local ____temp_8 -- 1460
		if room.companion.waitX == nil then -- 1460
			____temp_8 = nil -- 1460
		else -- 1460
			____temp_8 = shift(room.companion.waitX) -- 1460
		end -- 1460
		local ____temp_9 -- 1461
		if room.companion.joinX == nil then -- 1461
			____temp_9 = nil -- 1461
		else -- 1461
			____temp_9 = shift(room.companion.joinX) -- 1461
		end -- 1461
		local ____temp_10 -- 1462
		if room.companion.groundBypass == nil then -- 1462
			____temp_10 = nil -- 1462
		else -- 1462
			____temp_10 = { -- 1462
				x0 = shift(room.companion.groundBypass.x0), -- 1463
				x1 = shift(room.companion.groundBypass.x1) -- 1463
			} -- 1463
		end -- 1463
		____temp_12 = __TS__ObjectAssign({}, ____room_companion_11, {waitX = ____temp_8, joinX = ____temp_9, groundBypass = ____temp_10}) -- 1458
	end -- 1458
	return { -- 1424
		key = ____room_key_13, -- 1425
		name = ____room_name_14, -- 1426
		caption = ____room_caption_15, -- 1427
		originX = 0, -- 1428
		minX = ____shift_result_16, -- 1429
		maxX = ____shift_result_17, -- 1430
		height = ____room_height_18, -- 1431
		depth = ____room_depth_19, -- 1432
		floors = ____TS__ArrayMap_result_20, -- 1433
		solids = ____placeSolids_result_21, -- 1434
		zones = ____TS__ArrayMap_result_22, -- 1435
		arch = ____TS__ObjectAssign_result_23, -- 1436
		stairs = ____placeStairs_result_24, -- 1437
		cart = ____TS__ObjectAssign_result_25, -- 1438
		spawns = ____TS__ArrayMap_result_26, -- 1443
		marks = ____TS__ArrayMap_result_27, -- 1444
		dims = ____TS__ArrayMap_result_28, -- 1445
		scavenger = ____temp_0, -- 1446
		bottle = ____temp_1, -- 1451
		brickX = ____temp_2, -- 1452
		basinX = ____temp_3, -- 1453
		softX = ____temp_4, -- 1454
		passLine = ____temp_5, -- 1455
		campaign = ____temp_6, -- 1456
		pickups = ____temp_7, -- 1457
		companion = ____temp_12, -- 1458
		story = shiftStory(room.story, ox) -- 1466
	} -- 1466
end -- 1418
return ____exports -- 1418