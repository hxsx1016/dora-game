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
____exports.CULVERT_WALLS = {{ -- 334
	x = 556, -- 335
	w = 8, -- 335
	y = 0, -- 335
	h = 56, -- 335
	depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 335
	label = "暗渠左壁" -- 335
}, { -- 335
	x = ____exports.CULVERT.right, -- 336
	w = 8, -- 336
	y = 0, -- 336
	h = 56, -- 336
	depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 336
	label = "暗渠右壁" -- 336
}} -- 336
--- 城外：同一剖面里同时看上层手柄与下层拱口，这是 D1 要交的那张图。
____exports.OUTSIDE_ROOM = { -- 340
	key = "outside", -- 341
	name = "城外 · 台面 y=96 / 墙根 1240", -- 342
	caption = "走到红布车右侧，按住 E+D 拉车入窝。回左边下石阶，按住 Ctrl 蹲过矮拱，再沿墙根去找塔灯。", -- 343
	originX = 0, -- 345
	minX = 0, -- 346
	maxX = 1240, -- 347
	height = 230, -- 348
	depth = LANE_ROAD, -- 349
	floors = {{y = 0, x0 = 0, x1 = 1240}, {y = 96, x0 = 128, x1 = 512}, {y = 64, x0 = 820, x1 = 940}}, -- 350
	solids = {{ -- 355
		x = 512, -- 357
		w = 88, -- 357
		h = 134, -- 357
		y = 96, -- 357
		depth = LANE_ROAD, -- 357
		label = "台面右端城墙 · 下层可通" -- 357
	}, { -- 357
		x = 0, -- 358
		w = 40, -- 358
		h = 96, -- 358
		y = 0, -- 358
		depth = LANE_ROAD, -- 358
		label = "街口" -- 358
	}, { -- 358
		x = 1200, -- 359
		w = 40, -- 359
		h = 140, -- 359
		y = 0, -- 359
		depth = LANE_ROAD, -- 359
		label = "墙根尽头" -- 359
	}}, -- 359
	zones = {}, -- 361
	arch = { -- 362
		x0 = 280, -- 362
		x1 = 360, -- 362
		y = 0, -- 362
		h = 44, -- 362
		thickness = 12, -- 362
		label = "拱 280–360 · 净高 44" -- 362
	}, -- 362
	stairs = {{ -- 363
		x0 = 56, -- 364
		x1 = 128, -- 364
		y0 = 0, -- 364
		y1 = 96, -- 364
		steps = 5, -- 364
		depth = LANE_ROAD, -- 364
		label = "石阶 0–96（每级 19.2 可直走）" -- 364
	}, { -- 364
		x0 = 700, -- 365
		x1 = 820, -- 365
		y0 = 0, -- 365
		y1 = 64, -- 365
		steps = 3, -- 365
		depth = LANE_ROAD, -- 365
		label = "墙根石阶 0 / 16 / 32 / 48 / 64" -- 365
	}}, -- 365
	cart = { -- 367
		startX = 304, -- 368
		endX = 432, -- 369
		baseY = 96, -- 370
		bodyW = 48, -- 371
		bodyH = 26, -- 372
		wheelR = 12, -- 373
		handleOffset = 40, -- 374
		clothSide = -1 -- 375
	}, -- 375
	spawns = {{x = 160, y = 96, h = 56, label = "小满 160"}}, -- 377
	marks = { -- 378
		{x = 432, y = 96, kind = 1, label = "空窝 432"}, -- 379
		{x = 380, y = 0, kind = 0, label = "洞后检查点 380"}, -- 380
		{x = 520, y = 96, kind = 3, label = "石阶光 · 回首红布"}, -- 381
		{x = 820, y = 64, kind = 3, label = "墙根石阶顶 820"}, -- 382
		{x = 1120, y = 64, kind = 6, label = "塔灯 1120"} -- 383
	}, -- 383
	dims = {{x0 = 304, x1 = 432, text = "红布车入窝 · 右柄 E+D"}, {x0 = 128, x1 = 512, text = "台面 384"}, {x0 = 280, x1 = 360, text = "拱 80"}, {x0 = 600, x1 = 1240, text = "墙根 640"}} -- 385
} -- 385
local ____LANE_ROAD_1 = LANE_ROAD -- 406
local ____temp_2 = {{y = 0, x0 = 0, x1 = 720}} -- 407
local ____array_0 = __TS__SparseArrayNew( -- 407
	{ -- 409
		x = 96, -- 409
		w = 32, -- 409
		h = 52, -- 409
		y = 0, -- 409
		depth = LANE_ROAD, -- 409
		label = "瓶架", -- 409
		art = "cover_wood" -- 409
	}, -- 409
	table.unpack(____exports.CULVERT_WALLS) -- 411
) -- 411
__TS__SparseArrayPush(____array_0, { -- 411
	x = ____exports.CULVERT.left, -- 412
	w = ____exports.CULVERT.right - ____exports.CULVERT.left, -- 412
	y = ____exports.CULVERT.clearance, -- 412
	h = 12, -- 412
	depth = {min = ____exports.CULVERT.front, max = ____exports.CULVERT.back}, -- 412
	label = "暗渠横梁" -- 412
}, { -- 412
	x = 672, -- 413
	w = 48, -- 413
	h = 96, -- 413
	y = 0, -- 413
	depth = LANE_ROAD, -- 413
	label = "院墙" -- 413
}) -- 413
--- 村口：瓶架 112、观察位 160、桌下 304–416（净高 44）、第一院通行线 440、
-- 软土 272（D5 完整）、砖地 608、拾荒者巡逻 464–512。
-- 小满脚底中心 290 起必须蹲，超过 430 才站起；160→440 约 2.63 秒。
____exports.VILLAGE_ROOM = { -- 398
	key = "village", -- 399
	originX = 0, -- 400
	name = "村口 · 架、桌、砖地", -- 401
	caption = "点 E 拾瓶，按住 F 瞄，松手投；砖地一响，拾荒者转身，趁他走开钻过桌下", -- 402
	minX = 0, -- 403
	maxX = 720, -- 404
	height = 200, -- 405
	depth = ____LANE_ROAD_1, -- 406
	floors = ____temp_2, -- 407
	solids = {__TS__SparseArraySpread(____array_0)}, -- 408
	zones = { -- 415
		{ -- 416
			x0 = 256, -- 416
			x1 = 288, -- 416
			y = 0, -- 416
			h = 6, -- 416
			tint = 2, -- 416
			label = "软土 272" -- 416
		}, -- 416
		{ -- 417
			x0 = 440, -- 417
			x1 = 448, -- 417
			y = 0, -- 417
			h = 120, -- 417
			tint = 4, -- 417
			label = "通行线 440" -- 417
		}, -- 417
		{ -- 418
			x0 = 532, -- 418
			x1 = 564, -- 418
			y = 0, -- 418
			h = 6, -- 418
			tint = 4, -- 418
			label = "铁盆 548" -- 418
		}, -- 418
		{ -- 419
			x0 = 592, -- 419
			x1 = 624, -- 419
			y = 0, -- 419
			h = 6, -- 419
			tint = 3, -- 419
			label = "砖地 608" -- 419
		}, -- 419
		{ -- 420
			x0 = 560, -- 420
			x1 = 640, -- 420
			y = 0, -- 420
			h = 6, -- 420
			tint = 1, -- 420
			label = "暗渠口 560–640 · 蹲下钻" -- 420
		} -- 420
	}, -- 420
	arch = { -- 422
		x0 = 304, -- 422
		x1 = 416, -- 422
		y = 0, -- 422
		h = 44, -- 422
		thickness = 6, -- 422
		label = "桌下 304–416 · 净高 44" -- 422
	}, -- 422
	stairs = {}, -- 423
	cart = { -- 424
		startX = 0, -- 424
		endX = 0, -- 424
		baseY = 0, -- 424
		bodyW = 0, -- 424
		bodyH = 0, -- 424
		wheelR = 0, -- 424
		handleOffset = 0, -- 424
		clothSide = 1 -- 424
	}, -- 424
	spawns = {{x = 160, y = 0, h = 56, label = "小满 160"}}, -- 425
	marks = {{x = 548, y = 0, kind = 5, label = "铁盆落点 548"}, {x = 608, y = 0, kind = 5, label = "砖地落点 608"}, {x = 440, y = 0, kind = 4, label = "通行线 440"}, {x = 600, y = 0, kind = 1, label = "暗渠口 600"}}, -- 426
	dims = {{x0 = 96, x1 = 128, text = "瓶架"}, {x0 = 304, x1 = 416, text = "桌下 112"}, {x0 = 464, x1 = 512, text = "巡逻 48"}, {x0 = 560, x1 = 640, text = "暗渠 80"}}, -- 432
	scavenger = { -- 438
		x0 = 464, -- 439
		x1 = 512, -- 440
		y = 0, -- 441
		h = 82, -- 442
		patrolSpeed = 40, -- 443
		approachSpeed = 64, -- 444
		hearTicks = 18, -- 445
		stallTicks = 120, -- 446
		range = 480 -- 447
	}, -- 447
	bottle = {x = 112, y = 52}, -- 449
	brickX = 608, -- 450
	basinX = 548, -- 451
	softX = 272, -- 452
	passLine = 440 -- 453
} -- 453
--- 剧本锚点跟着 originX 一起搬，判定仍读世界坐标。
local function shiftStory(story, ox) -- 457
	if story == nil then -- 457
		return nil -- 459
	end -- 459
	if ox == 0 then -- 459
		return story -- 462
	end -- 462
	local out = {} -- 464
	if story.prologue ~= nil then -- 464
		out.prologue = {giveReach = story.prologue.giveReach} -- 466
	end -- 466
	if story.gate ~= nil then -- 466
		out.gate = { -- 469
			winchX = story.gate.winchX + ox, -- 470
			waitX = story.gate.waitX + ox, -- 471
			doorX = story.gate.doorX + ox, -- 472
			exitX = story.gate.exitX + ox, -- 473
			holdTicks = story.gate.holdTicks -- 474
		} -- 474
	end -- 474
	if story.gatepath ~= nil then -- 474
		out.gatepath = {carryX = story.gatepath.carryX + ox, exitX = story.gatepath.exitX + ox, next = story.gatepath.next} -- 478
	end -- 478
	if story.dog ~= nil then -- 478
		out.dog = {x0 = story.dog.x0 + ox, x1 = story.dog.x1 + ox, speed = story.dog.speed, range = story.dog.range} -- 485
	end -- 485
	if story.museum ~= nil then -- 485
		out.museum = {cabinetX = story.museum.cabinetX + ox, hallX = story.museum.hallX + ox, lampX = story.museum.lampX + ox, exitX = story.museum.exitX + ox} -- 488
	end -- 488
	if story.tower ~= nil then -- 488
		out.tower = {doorX = story.tower.doorX + ox, knockTicks = story.tower.knockTicks} -- 496
	end -- 496
	return out -- 498
end -- 457
--- 序章：周戍在废墟里找到藏在倒柜后的小满，走近点 E 递出指南针（纸条夹在针套里）。
-- 递完她开始跟随，两人一起走进街道。
____exports.PROLOGUE_ROOM = { -- 505
	key = "prologue", -- 506
	originX = 0, -- 507
	name = "序章 · 倒柜后", -- 508
	caption = "周戍持针套，小满藏在倒柜后；走近点 E 递过去，纸条塞进针套，她开始跟随", -- 509
	minX = 0, -- 510
	maxX = 720, -- 511
	height = 200, -- 512
	depth = LANE_ROAD, -- 513
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 514
	solids = { -- 515
		{ -- 516
			x = 152, -- 516
			w = 98, -- 516
			h = 32, -- 516
			y = 0, -- 516
			label = "倒柜 152–250 · 高 32", -- 516
			lanes = {"lower", "middle"}, -- 516
			art = "cover_wood" -- 516
		}, -- 516
		{ -- 517
			x = 648, -- 517
			w = 30, -- 517
			h = 118, -- 517
			y = 0, -- 517
			label = "出口门柱", -- 517
			lanes = {"lower", "upper"}, -- 517
			art = "gate_post" -- 517
		}, -- 517
		{ -- 518
			x = 344, -- 518
			w = 32, -- 518
			h = 78, -- 518
			y = 0, -- 518
			label = "石柱", -- 518
			lanes = {"lower", "middle"}, -- 518
			art = "wall" -- 518
		}, -- 518
		{ -- 519
			x = 56, -- 519
			w = 44, -- 519
			h = 18, -- 519
			y = 0, -- 519
			label = "侧灶 56–100 · 高 18", -- 519
			decorative = true, -- 519
			art = "stove_hearth" -- 519
		}, -- 519
		{ -- 520
			x = 396, -- 520
			w = 34, -- 520
			h = 12, -- 520
			y = 0, -- 520
			label = "井沿 396–430 · 高 12", -- 520
			decorative = true, -- 520
			art = "well" -- 520
		}, -- 520
		{ -- 521
			x = 470, -- 521
			w = 40, -- 521
			h = 26, -- 521
			y = 0, -- 521
			label = "后院矮墙 470–510 · 高 26", -- 521
			lanes = {"lower"}, -- 521
			art = "cover_stone" -- 521
		} -- 521
	}, -- 521
	zones = {{ -- 523
		x0 = 380, -- 524
		x1 = 470, -- 524
		y = 0, -- 524
		h = 6, -- 524
		tint = 2, -- 524
		label = "后院旧井 380–470" -- 524
	}}, -- 524
	arch = { -- 526
		x0 = 0, -- 526
		x1 = 0, -- 526
		y = 0, -- 526
		h = 0, -- 526
		label = "" -- 526
	}, -- 526
	stairs = {}, -- 527
	cart = { -- 528
		startX = 0, -- 528
		endX = 0, -- 528
		baseY = 0, -- 528
		bodyW = 0, -- 528
		bodyH = 0, -- 528
		wheelR = 0, -- 528
		handleOffset = 0, -- 528
		clothSide = 1 -- 528
	}, -- 528
	spawns = {{x = 80, y = 0, h = 88, label = "周戍 80"}, {x = 300, y = 0, h = 56, label = "小满 300 · 柜子后面"}}, -- 529
	marks = {{x = 300, y = 0, kind = 1, label = "柜后 300"}, {x = 430, y = 0, kind = 7, label = "旧井 430"}, {x = 660, y = 0, kind = 0, label = "门口中路 660"}}, -- 533
	dims = {{x0 = 152, x1 = 250, text = "倒柜 98"}, {x0 = 648, x1 = 678, text = "门柱 30"}}, -- 538
	story = {prologue = {giveReach = 46}} -- 542
} -- 542
--- 街道：两人已经同行，第一次交火在街心柜台后，打完把柜台敲两下算解除。
-- 一路走到检查站入口，提交进度后进入检查站。
____exports.STREET_ROOM = { -- 549
	key = "street", -- 550
	originX = 0, -- 551
	name = "街道 · 柜台与交火", -- 552
	caption = "小满跟着走；街心柜台后有两名敌兵，点鼠标射击，清掉后一起走到检查站入口", -- 553
	minX = 0, -- 554
	maxX = 1000, -- 555
	height = 210, -- 556
	depth = LANE_ROAD, -- 557
	floors = {{y = 0, x0 = 0, x1 = 1000}}, -- 558
	solids = {{ -- 559
		x = 300, -- 560
		w = 100, -- 560
		h = 44, -- 560
		y = 0, -- 560
		label = "街心柜台 300–400 · 高 44", -- 560
		lanes = {"lower", "middle"}, -- 560
		art = "cover_wood" -- 560
	}, { -- 560
		x = 620, -- 561
		w = 60, -- 561
		h = 36, -- 561
		y = 0, -- 561
		label = "街边矮墙 620", -- 561
		lanes = {"upper"}, -- 561
		art = "cover_stone" -- 561
	}, { -- 561
		x = 892, -- 562
		w = 40, -- 562
		h = 120, -- 562
		y = 0, -- 562
		label = "检查站门柱", -- 562
		lanes = {"lower", "upper"}, -- 562
		art = "gate_post" -- 562
	}}, -- 562
	zones = {}, -- 564
	arch = { -- 565
		x0 = 0, -- 565
		x1 = 0, -- 565
		y = 0, -- 565
		h = 0, -- 565
		label = "" -- 565
	}, -- 565
	stairs = {}, -- 566
	cart = { -- 567
		startX = 0, -- 567
		endX = 0, -- 567
		baseY = 0, -- 567
		bodyW = 0, -- 567
		bodyH = 0, -- 567
		wheelR = 0, -- 567
		handleOffset = 0, -- 567
		clothSide = 1 -- 567
	}, -- 567
	spawns = {{x = 100, y = 0, h = 88, label = "周戍 100"}, {x = 60, y = 0, h = 56, label = "小满 60"}}, -- 568
	marks = {{x = 900, y = 0, kind = 0, label = "检查站入口 900"}, {x = 520, y = 0, kind = 3, label = "街心 520"}}, -- 572
	dims = {{x0 = 300, x1 = 400, text = "柜台 100"}, {x0 = 900, x1 = 1000, text = "入口 100"}} -- 576
} -- 576
--- 城门：周戍把小满送到门洞等待点，自己回到绞盘；两人就位后开始 45 秒守点。
-- 守满后玩家走到门边按 E 送别，接着是数到二十与交权。
____exports.GATE_ROOM = { -- 586
	key = "gate", -- 587
	originX = 0, -- 588
	name = "城门 · 45 秒守点", -- 589
	caption = "小满到门洞 960、周戍贴住绞盘 118，两人就位开始 45 秒；守满走到门边按 E 送她", -- 590
	minX = 0, -- 591
	maxX = 1200, -- 592
	height = 240, -- 593
	depth = LANE_ROAD, -- 594
	floors = {{y = 0, x0 = 0, x1 = 1200}}, -- 595
	solids = { -- 596
		{ -- 597
			x = 40, -- 597
			w = 60, -- 597
			h = 60, -- 597
			y = 0, -- 597
			label = "绞盘 40–100 · 高 60", -- 597
			lanes = {"middle"}, -- 597
			art = "winch" -- 597
		}, -- 597
		{ -- 598
			x = 520, -- 598
			w = 80, -- 598
			h = 44, -- 598
			y = 0, -- 598
			label = "街垒 520 · 高 44", -- 598
			lanes = {"middle", "upper"}, -- 598
			art = "cover_stone" -- 598
		}, -- 598
		{ -- 599
			x = 840, -- 599
			w = 24, -- 599
			h = 160, -- 599
			y = 0, -- 599
			label = "城门左门柱", -- 599
			lanes = {"lower", "upper"}, -- 599
			art = "gate_post" -- 599
		}, -- 599
		{ -- 600
			x = 1016, -- 600
			w = 24, -- 600
			h = 160, -- 600
			y = 0, -- 600
			label = "城门右门柱", -- 600
			lanes = {"lower", "upper"}, -- 600
			art = "gate_post" -- 600
		}, -- 600
		{ -- 601
			x = 1040, -- 601
			w = 160, -- 601
			h = 180, -- 601
			y = 0, -- 601
			label = "门洞右墙 1040", -- 601
			depth = LANE_ROAD, -- 601
			art = "wall" -- 601
		}, -- 601
		{ -- 602
			x = 840, -- 602
			w = 200, -- 602
			h = 56, -- 602
			y = 160, -- 602
			label = "门楣 840–1040", -- 602
			depth = LANE_ROAD, -- 602
			art = "wall" -- 602
		} -- 602
	}, -- 602
	zones = {{ -- 604
		x0 = 860, -- 605
		x1 = 1000, -- 605
		y = 0, -- 605
		h = 8, -- 605
		tint = 4, -- 605
		label = "门洞 860–1000" -- 605
	}}, -- 605
	arch = { -- 607
		x0 = 0, -- 607
		x1 = 0, -- 607
		y = 0, -- 607
		h = 0, -- 607
		label = "" -- 607
	}, -- 607
	stairs = {}, -- 608
	cart = { -- 609
		startX = 0, -- 609
		endX = 0, -- 609
		baseY = 0, -- 609
		bodyW = 0, -- 609
		bodyH = 0, -- 609
		wheelR = 0, -- 609
		handleOffset = 0, -- 609
		clothSide = 1 -- 609
	}, -- 609
	spawns = {{x = 130, y = 0, h = 88, label = "周戍 130"}, {x = 150, y = 0, h = 56, label = "小满 150"}}, -- 610
	marks = {{x = 118, y = 0, kind = 1, label = "绞盘站位 118"}, {x = 960, y = 0, kind = 1, label = "门洞等待点 960"}, {x = 860, y = 0, kind = 0, label = "门边 860"}, {x = 1020, y = 0, kind = 0, label = "出门 1020"}}, -- 614
	dims = {{x0 = 40, x1 = 100, text = "绞盘 60"}, {x0 = 840, x1 = 1040, text = "门洞 200"}}, -- 620
	story = {gate = { -- 625
		winchX = 118, -- 625
		waitX = 960, -- 625
		doorX = 860, -- 625
		exitX = 1020, -- 625
		holdTicks = 2700 -- 625
	}} -- 625
} -- 625
--- 城外巷路：男主线牵手成功后的可操控起步段。
-- 
-- 侧向跟拍，两人先牵着手过一段平路（0–780），到高石阶 780–860 抬 48 后
-- 进入下一段入口（860 平台）。上背与护送试炼发生在后续段，本房只交付
-- 「交回移动」之后的同行控制。
____exports.GATE_PATH_ROOM = { -- 635
	key = "gatepath", -- 636
	originX = 0, -- 637
	name = "城外巷路 · 兄妹同行", -- 638
	caption = "牵着手沿平路往北；到高石阶前停住，下一段从这里接背上她", -- 639
	minX = 0, -- 640
	maxX = 1040, -- 641
	height = 220, -- 642
	depth = {min = -28, max = 28}, -- 643
	floors = {{y = 0, x0 = 0, x1 = 1040}, {y = 48, x0 = 860, x1 = 1040}}, -- 644
	solids = {{ -- 648
		x = 0, -- 649
		w = 60, -- 649
		h = 180, -- 649
		y = 0, -- 649
		label = "城门内墙背影 0–60", -- 649
		depth = {min = -28, max = 28}, -- 649
		art = "wall" -- 649
	}, { -- 649
		x = 560, -- 650
		w = 44, -- 650
		h = 28, -- 650
		y = 0, -- 650
		label = "倒石 560 · 高 28", -- 650
		depth = {min = -28, max = -4}, -- 650
		art = "cover_stone" -- 650
	}, { -- 650
		x = 1000, -- 651
		w = 40, -- 651
		h = 200, -- 651
		y = 0, -- 651
		label = "巷尾石壁 1000", -- 651
		depth = {min = -28, max = 28}, -- 651
		art = "wall" -- 651
	}}, -- 651
	zones = {{ -- 653
		x0 = 860, -- 654
		x1 = 1000, -- 654
		y = 48, -- 654
		h = 6, -- 654
		tint = 4, -- 654
		label = "高石阶平台 860–1000" -- 654
	}}, -- 654
	arch = { -- 656
		x0 = 0, -- 656
		x1 = 0, -- 656
		y = 0, -- 656
		h = 0, -- 656
		label = "" -- 656
	}, -- 656
	stairs = {{ -- 657
		x0 = 780, -- 658
		x1 = 860, -- 658
		y0 = 0, -- 658
		y1 = 48, -- 658
		steps = 3, -- 658
		label = "高石阶 0 / 16 / 32 / 48", -- 658
		depth = {min = -28, max = 28} -- 658
	}}, -- 658
	cart = { -- 660
		startX = 0, -- 660
		endX = 0, -- 660
		baseY = 0, -- 660
		bodyW = 0, -- 660
		bodyH = 0, -- 660
		wheelR = 0, -- 660
		handleOffset = 0, -- 660
		clothSide = 1 -- 660
	}, -- 660
	spawns = {{x = 120, y = 0, h = 88, label = "周戍 120"}, {x = 150, y = 0, h = 56, label = "小满 150"}}, -- 661
	marks = {{x = 120, y = 0, kind = 1, label = "牵头起步 120"}, {x = 520, y = 0, kind = 3, label = "袖口红布 520"}, {x = 840, y = 0, kind = 0, label = "高石阶前 840"}, {x = 980, y = 48, kind = 0, label = "下一段入口 980"}}, -- 665
	dims = {{x0 = 0, x1 = 560, text = "平路 560"}, {x0 = 780, x1 = 860, text = "高石阶 80 · 抬 48"}, {x0 = 860, x1 = 1000, text = "平台 140"}}, -- 671
	story = {gatepath = {carryX = 840, exitX = 980, next = "escort1"}} -- 676
} -- 676
____exports.FOREST_BURROW = { -- 679
	x = 300, -- 679
	w = 80, -- 679
	h = 10, -- 679
	y = 44, -- 679
	depth = {min = -30, max = 72}, -- 679
	label = "树根窄洞顶" -- 679
} -- 679
--- 北塔森林：小满独自走。草后可以等，狗听见脚步会转耳朵、赶来、停一会儿再回线。
-- 最后一段从林缘自己选时机走到灯下门廊。
____exports.FOREST_ROOM = { -- 685
	key = "forest", -- 686
	originX = 0, -- 687
	name = "北塔森林 · 草与狗", -- 688
	caption = "狗对动静比人快：草后等、Shift 慢走、蹲着过；林缘 1450 走到灯下门廊", -- 689
	minX = 0, -- 690
	maxX = 1600, -- 691
	height = 200, -- 692
	depth = LANE_ROAD, -- 693
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 694
	solids = {____exports.FOREST_BURROW, { -- 695
		x = 1560, -- 697
		w = 40, -- 697
		h = 160, -- 697
		y = 0, -- 697
		depth = LANE_ROAD, -- 697
		label = "林缘 1560" -- 697
	}}, -- 697
	zones = {{ -- 699
		x0 = 300, -- 700
		x1 = 380, -- 700
		y = 0, -- 700
		h = 6, -- 700
		tint = 2, -- 700
		label = "树根窄洞 300–380 · 蹲行" -- 700
	}, { -- 700
		x0 = 700, -- 701
		x1 = 790, -- 701
		y = 0, -- 701
		h = 6, -- 701
		tint = 3, -- 701
		label = "旧渠 700–790 · 可跑" -- 701
	}, { -- 701
		x0 = 1180, -- 702
		x1 = 1260, -- 702
		y = 0, -- 702
		h = 6, -- 702
		tint = 1, -- 702
		label = "溪湾 1180–1260 · 水里灯" -- 702
	}, { -- 702
		x0 = 1400, -- 703
		x1 = 1470, -- 703
		y = 0, -- 703
		h = 6, -- 703
		tint = 4, -- 703
		label = "林边 1400–1470" -- 703
	}}, -- 703
	arch = { -- 705
		x0 = 0, -- 705
		x1 = 0, -- 705
		y = 0, -- 705
		h = 0, -- 705
		label = "" -- 705
	}, -- 705
	stairs = {{ -- 706
		x0 = 520, -- 707
		x1 = 640, -- 707
		y0 = 22, -- 707
		y1 = 22, -- 707
		steps = 1, -- 707
		crouchStep = true, -- 707
		depth = LANE_ROAD, -- 707
		label = "矮台 520–640 · 高 22" -- 707
	}, { -- 707
		x0 = 980, -- 708
		x1 = 1100, -- 708
		y0 = 22, -- 708
		y1 = 22, -- 708
		steps = 1, -- 708
		crouchStep = true, -- 708
		depth = LANE_ROAD, -- 708
		label = "矮台 980–1100 · 高 22" -- 708
	}}, -- 708
	cart = { -- 710
		startX = 0, -- 710
		endX = 0, -- 710
		baseY = 0, -- 710
		bodyW = 0, -- 710
		bodyH = 0, -- 710
		wheelR = 0, -- 710
		handleOffset = 0, -- 710
		clothSide = 1 -- 710
	}, -- 710
	spawns = {{x = 120, y = 0, h = 56, label = "小满 120"}}, -- 711
	marks = {{x = 1450, y = 0, kind = 0, label = "林边安全点 1450"}, {x = 620, y = 0, kind = 3, label = "矮台 620"}, {x = 1220, y = 0, kind = 6, label = "溪湾水里灯 1220"}}, -- 712
	dims = {{x0 = 300, x1 = 380, text = "窄洞 80 · 蹲"}, {x0 = 700, x1 = 790, text = "旧渠 90 · 跑"}, {x0 = 1180, x1 = 1260, text = "溪湾 80"}, {x0 = 1400, x1 = 1470, text = "林边 70"}}, -- 717
	story = {dog = {x0 = 620, x1 = 780, speed = 56, range = 300}} -- 723
} -- 723
____exports.TOWER_DESK = { -- 726
	x = 560, -- 726
	w = 90, -- 726
	h = 32, -- 726
	y = 0, -- 726
	depth = LANE_ROAD, -- 726
	id = "tower_desk", -- 726
	art = "cover_wood", -- 726
	label = "值夜桌 560–650 · 长按 E 交物" -- 726
} -- 726
--- 塔门与尾声：小满走到门前，按一次 E 敲两下；守卫开门接过针套和纸条，
-- 在登记簿里给下一个人留出一行空白。片尾可以再玩。
____exports.TOWER_ROOM = { -- 732
	key = "tower", -- 733
	originX = 0, -- 734
	name = "北塔塔门与值夜室 · 尾声", -- 735
	caption = "门前点 E 叩两下；守卒回叩开门后跨过门槛，到桌前长按 E 交针套、指南针和纸条", -- 736
	minX = 0, -- 737
	maxX = 720, -- 738
	height = 220, -- 739
	depth = LANE_ROAD, -- 740
	floors = {{y = 0, x0 = 0, x1 = 720}}, -- 741
	solids = { -- 742
		{ -- 743
			x = 180, -- 743
			w = 220, -- 743
			h = 200, -- 743
			y = 0, -- 743
			depth = LANE_ROAD, -- 743
			label = "塔身左 180–400" -- 743
		}, -- 743
		{ -- 744
			x = 430, -- 744
			w = 40, -- 744
			h = 120, -- 744
			y = 0, -- 744
			depth = LANE_ROAD, -- 744
			id = "tower_door", -- 744
			label = "塔门 430–470 · E 叩两下" -- 744
		}, -- 744
		{ -- 745
			x = 700, -- 745
			w = 20, -- 745
			h = 220, -- 745
			y = 0, -- 745
			depth = LANE_ROAD, -- 745
			label = "塔身右墙 700–720" -- 745
		}, -- 745
		{ -- 746
			x = 400, -- 746
			w = 90, -- 746
			h = 30, -- 746
			y = 110, -- 746
			depth = LANE_ROAD, -- 746
			label = "门楣 400–490" -- 746
		}, -- 746
		____exports.TOWER_DESK, -- 746
		{ -- 748
			x = 660, -- 748
			w = 40, -- 748
			h = 8, -- 748
			y = 120, -- 748
			decorative = true, -- 748
			label = "西窗 660–700" -- 748
		} -- 748
	}, -- 748
	zones = {{ -- 750
		x0 = 400, -- 751
		x1 = 490, -- 751
		y = 0, -- 751
		h = 8, -- 751
		tint = 4, -- 751
		label = "门廊 400–490" -- 751
	}, { -- 751
		x0 = 490, -- 752
		x1 = 700, -- 752
		y = 0, -- 752
		h = 8, -- 752
		tint = 3, -- 752
		label = "值夜室 490–700" -- 752
	}}, -- 752
	arch = { -- 754
		x0 = 0, -- 754
		x1 = 0, -- 754
		y = 0, -- 754
		h = 0, -- 754
		label = "" -- 754
	}, -- 754
	stairs = {}, -- 755
	cart = { -- 756
		startX = 0, -- 756
		endX = 0, -- 756
		baseY = 0, -- 756
		bodyW = 0, -- 756
		bodyH = 0, -- 756
		wheelR = 0, -- 756
		handleOffset = 0, -- 756
		clothSide = 1 -- 756
	}, -- 756
	spawns = {{x = 400, y = 0, h = 56, label = "小满 400 · 门廊里"}}, -- 757
	marks = {{x = 445, y = 0, kind = 1, label = "门前 445"}, {x = 520, y = 0, kind = 3, label = "门槛 520"}, {x = 605, y = 0, kind = 3, label = "值夜桌 605"}, {x = 680, y = 0, kind = 6, label = "西窗 680"}}, -- 758
	dims = {{x0 = 400, x1 = 490, text = "门 90"}, {x0 = 560, x1 = 650, text = "桌 90"}}, -- 764
	story = {tower = {doorX = 445, knockTicks = 36}} -- 768
} -- 768
local NO_CART = { -- 771
	startX = 0, -- 772
	endX = 0, -- 772
	baseY = 0, -- 772
	bodyW = 0, -- 772
	bodyH = 0, -- 772
	wheelR = 0, -- 772
	handleOffset = 0, -- 772
	clothSide = -1 -- 772
} -- 772
--- C2 博物馆返场：一次「时间穿梭器」的虚构现代纪念厅。
-- 玩家单人（周戍）走完柜前、走廊、末厅、回柜边四步，每步一个输入边沿。
____exports.MUSEUM_ROOM = { -- 780
	key = "museum", -- 781
	name = "博物馆 · 西厅", -- 782
	caption = "虚构 · 现代纪念厅", -- 783
	originX = 0, -- 784
	minX = 0, -- 784
	maxX = 1400, -- 784
	height = 240, -- 784
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 785
	solids = { -- 786
		{ -- 787
			x = 180, -- 787
			w = 80, -- 787
			h = 64, -- 787
			y = 0, -- 787
			label = "玻璃柜 180–260 · 高 64", -- 787
			decorative = true, -- 787
			id = "museum_case" -- 787
		}, -- 787
		{ -- 788
			x = 540, -- 788
			w = 60, -- 788
			h = 140, -- 788
			y = 0, -- 788
			label = "展墙 540–600 · 高 140", -- 788
			decorative = true -- 788
		}, -- 788
		{ -- 789
			x = 1180, -- 789
			w = 40, -- 789
			h = 160, -- 789
			y = 0, -- 789
			label = "末厅门柱 1180–1220 · 高 160", -- 789
			decorative = true -- 789
		}, -- 789
		{ -- 790
			x = 1300, -- 790
			w = 60, -- 790
			h = 8, -- 790
			y = 120, -- 790
			label = "西窗 1300–1360 · 高 8", -- 790
			decorative = true -- 790
		}, -- 790
		{ -- 791
			x = 1360, -- 791
			w = 40, -- 791
			h = 200, -- 791
			y = 0, -- 791
			label = "馆尾 1360–1400 · 高 200" -- 791
		} -- 791
	}, -- 791
	zones = {{ -- 793
		x0 = 160, -- 794
		x1 = 300, -- 794
		y = 0, -- 794
		h = 16, -- 794
		tint = 1, -- 794
		label = "玻璃柜前" -- 794
	}, { -- 794
		x0 = 860, -- 795
		x1 = 980, -- 795
		y = 0, -- 795
		h = 16, -- 795
		tint = 2, -- 795
		label = "走廊 · 孩子脚步" -- 795
	}, { -- 795
		x0 = 1210, -- 796
		x1 = 1320, -- 796
		y = 0, -- 796
		h = 16, -- 796
		tint = 3, -- 796
		label = "末厅 · 西窗" -- 796
	}}, -- 796
	arch = { -- 798
		x0 = 0, -- 798
		x1 = 0, -- 798
		y = 0, -- 798
		h = 0, -- 798
		label = "" -- 798
	}, -- 798
	stairs = {}, -- 799
	cart = NO_CART, -- 800
	spawns = {{x = 80, y = 0, h = 88, label = "周戍 80 · 展厅入口"}}, -- 801
	marks = {{x = 200, y = 0, kind = 4, label = "玻璃柜 200"}, {x = 900, y = 0, kind = 4, label = "走廊 900"}, {x = 1250, y = 0, kind = 6, label = "末厅 1250"}, {x = 1360, y = 0, kind = 0, label = "出口 1360"}}, -- 802
	dims = {{x0 = 160, x1 = 300, text = "柜 80"}, {x0 = 1180, x1 = 1220, text = "门 40"}}, -- 808
	story = {museum = {cabinetX = 200, hallX = 900, lampX = 1250, exitX = 1360}} -- 812
} -- 812
--- 男主首场护送战：背着受伤的小满穿过城外巷路。
-- 巷底两名火器手与一名破障手压过来，玩家边观察边完成一次慢时连线换弹，走到巷尾脱身。
____exports.ESCORT1_ROOM = { -- 819
	key = "escort1", -- 820
	originX = 0, -- 821
	name = "城外巷路 · 第一段护送", -- 822
	caption = "背上的小满贴着肩；巷底两名火器手与一名破障手压过来，走到巷尾就算脱身", -- 823
	minX = 0, -- 824
	maxX = 1600, -- 825
	height = 220, -- 826
	depth = LANE_ROAD, -- 827
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 828
	solids = { -- 829
		{ -- 830
			x = 0, -- 830
			w = 50, -- 830
			h = 150, -- 830
			y = 0, -- 830
			label = "巷口背影 0–50", -- 830
			depth = LANE_ROAD, -- 830
			art = "wall" -- 830
		}, -- 830
		{ -- 831
			x = 380, -- 831
			w = 96, -- 831
			h = 44, -- 831
			y = 0, -- 831
			label = "塌墙 380–476 · 高 44", -- 831
			lanes = {"lower", "middle"}, -- 831
			art = "cover_stone", -- 831
			id = "e1_wall" -- 831
		}, -- 831
		{ -- 832
			x = 620, -- 832
			w = 24, -- 832
			h = 50, -- 832
			y = 0, -- 832
			label = "薄木护板 620 · 高 50", -- 832
			lanes = {"upper"}, -- 832
			art = "cover_wood", -- 832
			id = "e1_wood", -- 832
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 832
		}, -- 832
		{ -- 833
			x = 700, -- 833
			w = 40, -- 833
			h = 28, -- 833
			y = 0, -- 833
			label = "倒石 700 · 高 28", -- 833
			lanes = {"lower"}, -- 833
			art = "cover_stone" -- 833
		}, -- 833
		{ -- 834
			x = 980, -- 834
			w = 160, -- 834
			h = 36, -- 834
			y = 0, -- 834
			label = "石台 980–1140 · 高 36（可跳）", -- 834
			lanes = {"lower"}, -- 834
			art = "cover_wood" -- 834
		}, -- 834
		{ -- 835
			x = 1300, -- 835
			w = 40, -- 835
			h = 140, -- 835
			y = 0, -- 835
			label = "巷尾门柱 1300", -- 835
			lanes = {"lower", "upper"}, -- 835
			art = "gate_post" -- 835
		}, -- 835
		{ -- 836
			x = 1560, -- 836
			w = 40, -- 836
			h = 180, -- 836
			y = 0, -- 836
			label = "巷尾断墙 1560–1600 · 高 180", -- 836
			depth = LANE_ROAD, -- 836
			art = "wall" -- 836
		} -- 836
	}, -- 836
	zones = {{ -- 838
		x0 = 560, -- 838
		x1 = 900, -- 838
		y = 0, -- 838
		h = 150, -- 838
		tint = 1, -- 838
		label = "交火 560–900" -- 838
	}}, -- 838
	arch = { -- 839
		x0 = 0, -- 839
		x1 = 0, -- 839
		y = 0, -- 839
		h = 0, -- 839
		label = "" -- 839
	}, -- 839
	stairs = {{ -- 840
		x0 = 1140, -- 840
		x1 = 1300, -- 840
		y0 = 0, -- 840
		y1 = 40, -- 840
		steps = 3, -- 840
		label = "石台斜走 1140–1300", -- 840
		lanes = {"lower", "middle"} -- 840
	}}, -- 840
	cart = NO_CART, -- 841
	spawns = {{ -- 842
		x = 820, -- 843
		y = 0, -- 843
		h = 84, -- 843
		depth = 32, -- 843
		label = "火器手 820 · 中档", -- 843
		kind = "gunner", -- 843
		drop = "ammo" -- 843
	}, { -- 843
		x = 1020, -- 844
		y = 0, -- 844
		h = 84, -- 844
		depth = -28, -- 844
		label = "火器手 1020 · 浅档", -- 844
		kind = "gunner", -- 844
		drop = "ammo" -- 844
	}, { -- 844
		x = 1120, -- 845
		y = 0, -- 845
		h = 84, -- 845
		depth = -28, -- 845
		label = "破障手 1120", -- 845
		kind = "breaker", -- 845
		drop = "wedge" -- 845
	}}, -- 845
	marks = {{x = 200, y = 0, kind = 3, label = "背负起点 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 900, y = 0, kind = 0, label = "交火尽头 900"}, {x = 1500, y = 0, kind = 0, label = "安全出口 1500"}}, -- 847
	dims = {{x0 = 380, x1 = 476, text = "塌墙 96"}, {x0 = 980, x1 = 1140, text = "石台 160"}, {x0 = 1300, x1 = 1600, text = "巷尾 300"}}, -- 853
	campaign = { -- 858
		chapter = "O", -- 858
		act = 1, -- 858
		budget = 240, -- 858
		goal = "reach_exit", -- 858
		exitX = 1500, -- 858
		next = "escort2", -- 858
		checkpoint = 1, -- 858
		reloadPuzzle = true -- 858
	} -- 858
} -- 858
--- 第二段粮棚：从第一段巷尾转进粮棚，高低两条通路各放材料。
-- 上层棚架两枚木纹筹，地面一枚木纹筹与一枚铃纹筹——走齐两条通路才能凑够两种配方。
____exports.ESCORT2_ROOM = { -- 866
	key = "escort2", -- 867
	originX = 0, -- 868
	name = "粮棚 · 第二段取材", -- 869
	caption = "棚架与地面沿途收集：木纹筹两枚、铃纹筹一枚，够在工台二选一", -- 870
	minX = 0, -- 871
	maxX = 1500, -- 872
	height = 220, -- 873
	depth = LANE_ROAD, -- 874
	floors = {{y = 0, x0 = 0, x1 = 1500}}, -- 875
	solids = { -- 876
		{ -- 877
			x = 0, -- 877
			w = 50, -- 877
			h = 160, -- 877
			y = 0, -- 877
			label = "棚口背影 0–50", -- 877
			depth = LANE_ROAD, -- 877
			art = "wall" -- 877
		}, -- 877
		{ -- 878
			x = 300, -- 878
			w = 24, -- 878
			h = 64, -- 878
			y = 0, -- 878
			label = "棚架柱 300", -- 878
			lanes = {"lower"}, -- 878
			art = "cover_wood" -- 878
		}, -- 878
		{ -- 879
			x = 300, -- 879
			w = 600, -- 879
			h = 8, -- 879
			y = 64, -- 879
			label = "棚架梁 300–900 · 高 64", -- 879
			depth = {min = -44, max = -20}, -- 879
			passable = true, -- 879
			art = "cover_wood" -- 879
		}, -- 879
		{ -- 880
			x = 640, -- 880
			w = 60, -- 880
			h = 32, -- 880
			y = 0, -- 880
			label = "倒粮袋 640 · 高 32", -- 880
			lanes = {"lower"}, -- 880
			art = "grain_sack", -- 880
			id = "e2_grain_sacks" -- 880
		}, -- 880
		{ -- 881
			x = 980, -- 881
			w = 140, -- 881
			h = 48, -- 881
			y = 0, -- 881
			label = "粮台 980–1120 · 高 48", -- 881
			lanes = {"lower", "middle"}, -- 881
			art = "cover_wood" -- 881
		}, -- 881
		{ -- 882
			x = 1460, -- 882
			w = 40, -- 882
			h = 180, -- 882
			y = 0, -- 882
			label = "棚尾断墙 1460–1500 · 高 180", -- 882
			depth = LANE_ROAD, -- 882
			art = "wall" -- 882
		} -- 882
	}, -- 882
	zones = {{ -- 884
		x0 = 520, -- 884
		x1 = 900, -- 884
		y = 0, -- 884
		h = 150, -- 884
		tint = 1, -- 884
		label = "取材 520–900" -- 884
	}}, -- 884
	arch = { -- 885
		x0 = 0, -- 885
		x1 = 0, -- 885
		y = 0, -- 885
		h = 0, -- 885
		label = "" -- 885
	}, -- 885
	stairs = {{ -- 886
		x0 = 780, -- 886
		x1 = 900, -- 886
		y0 = 0, -- 886
		y1 = 64, -- 886
		steps = 3, -- 886
		label = "棚架斜梯 780–900", -- 886
		lanes = {"lower", "middle"} -- 886
	}}, -- 886
	cart = NO_CART, -- 887
	spawns = {{ -- 888
		x = 700, -- 889
		y = 0, -- 889
		h = 84, -- 889
		depth = 32, -- 889
		label = "火器手 700 · 中档", -- 889
		kind = "gunner", -- 889
		drop = "ammo" -- 889
	}, { -- 889
		x = 1080, -- 890
		y = 0, -- 890
		h = 84, -- 890
		depth = -28, -- 890
		label = "火器手 1080 · 浅档", -- 890
		kind = "gunner", -- 890
		drop = "ammo" -- 890
	}, { -- 890
		x = 1200, -- 891
		y = 0, -- 891
		h = 84, -- 891
		depth = 24, -- 891
		label = "破障手 1200", -- 891
		kind = "breaker", -- 891
		drop = "wedge" -- 891
	}}, -- 891
	marks = {{x = 200, y = 0, kind = 3, label = "进棚 200"}, {x = 476, y = 0, kind = 3, label = "棚架下 476"}, {x = 900, y = 0, kind = 0, label = "棚架尽头 900"}, {x = 1400, y = 0, kind = 0, label = "粮棚出口 1400"}}, -- 893
	dims = {{x0 = 300, x1 = 900, text = "棚架 600"}, {x0 = 980, x1 = 1120, text = "粮台 140"}}, -- 899
	pickups = {{ -- 903
		id = "e2_wood_a", -- 904
		kind = "wood", -- 904
		x = 380, -- 904
		y = 0, -- 904
		label = "木纹筹 · 棚下" -- 904
	}, { -- 904
		id = "e2_bell", -- 905
		kind = "bell", -- 905
		x = 560, -- 905
		y = 0, -- 905
		label = "铃纹筹 · 粮袋后" -- 905
	}, { -- 905
		id = "e2_wood_b", -- 906
		kind = "wood", -- 906
		x = 820, -- 906
		y = 0, -- 906
		label = "木纹筹 · 棚架后" -- 906
	}}, -- 906
	campaign = { -- 908
		chapter = "O", -- 908
		act = 2, -- 908
		budget = 240, -- 908
		goal = "reach_exit", -- 908
		exitX = 1400, -- 908
		next = "escort3", -- 908
		checkpoint = 1, -- 908
		reloadPuzzle = true -- 908
	} -- 908
} -- 908
--- 第三段安全工台：放下小满，看材料与两张配方，改制、装备、离站再背起。
-- 工台前的薄掩体与两个靶位用于当场试射：灯纹穿掩体、铃纹同时惊起两个声源。
____exports.ESCORT3_ROOM = { -- 915
	key = "escort3", -- 916
	originX = 0, -- 917
	name = "山腰工台 · 第三段改制", -- 918
	caption = "放下小满 → 工台按 E 看配方 → 选一件改制装备 → 试射一枪 → 离站重新背起", -- 919
	minX = 0, -- 920
	maxX = 1200, -- 921
	height = 220, -- 922
	depth = LANE_ROAD, -- 923
	floors = {{y = 0, x0 = 0, x1 = 1200}}, -- 924
	solids = { -- 925
		{ -- 926
			x = 0, -- 926
			w = 50, -- 926
			h = 160, -- 926
			y = 0, -- 926
			label = "工台口背影 0–50", -- 926
			depth = LANE_ROAD, -- 926
			art = "wall" -- 926
		}, -- 926
		{ -- 927
			x = 560, -- 927
			w = 120, -- 927
			h = 44, -- 927
			y = 0, -- 927
			label = "工台 560–680 · 高 44", -- 927
			lanes = {"middle", "upper"}, -- 927
			art = "cover_wood", -- 927
			id = "e3_bench" -- 927
		}, -- 927
		{ -- 928
			x = 720, -- 928
			w = 48, -- 928
			h = 52, -- 928
			y = 0, -- 928
			label = "试射薄掩体 720–768 · 高 52", -- 928
			lanes = {"lower", "middle"}, -- 928
			art = "cover_stone", -- 928
			id = "e3_cover" -- 928
		}, -- 928
		{ -- 929
			x = 1050, -- 929
			w = 40, -- 929
			h = 140, -- 929
			y = 0, -- 929
			label = "出站门柱 1050", -- 929
			lanes = {"lower", "upper"}, -- 929
			art = "gate_post" -- 929
		}, -- 929
		{ -- 930
			x = 1170, -- 930
			w = 30, -- 930
			h = 180, -- 930
			y = 0, -- 930
			label = "出站断墙 1170–1200 · 高 180", -- 930
			depth = LANE_ROAD, -- 930
			art = "wall" -- 930
		} -- 930
	}, -- 930
	zones = {{ -- 932
		x0 = 560, -- 932
		x1 = 960, -- 932
		y = 0, -- 932
		h = 120, -- 932
		tint = 3, -- 932
		label = "工台安全区 560–960" -- 932
	}}, -- 932
	arch = { -- 933
		x0 = 0, -- 933
		x1 = 0, -- 933
		y = 0, -- 933
		h = 0, -- 933
		label = "" -- 933
	}, -- 933
	stairs = {}, -- 934
	cart = NO_CART, -- 935
	spawns = {{ -- 936
		x = 820, -- 937
		y = 0, -- 937
		h = 84, -- 937
		depth = 16, -- 937
		label = "试射靶一 820", -- 937
		kind = "target" -- 937
	}, { -- 937
		x = 940, -- 938
		y = 0, -- 938
		h = 84, -- 938
		depth = -16, -- 938
		label = "试射靶二 940", -- 938
		kind = "target" -- 938
	}}, -- 938
	marks = {{x = 300, y = 0, kind = 0, label = "制前检查点 300"}, {x = 640, y = 0, kind = 3, label = "工台 640"}, {x = 960, y = 0, kind = 0, label = "制后检查点 960"}, {x = 1150, y = 0, kind = 0, label = "出站 1150"}}, -- 940
	dims = {{x0 = 560, x1 = 680, text = "工台 120"}, {x0 = 720, x1 = 768, text = "掩体 48"}}, -- 946
	campaign = { -- 950
		chapter = "O", -- 950
		act = 3, -- 950
		budget = 240, -- 950
		goal = "reach_exit", -- 950
		exitX = 1150, -- 950
		next = "escort4", -- 950
		checkpoint = 1, -- 950
		reloadPuzzle = true -- 950
	} -- 950
} -- 950
--- 第四段山道：边走边换弹的窄道，塌方与追兵逼玩家在换弹与脱身之间选。
____exports.ESCORT4_ROOM = { -- 956
	key = "escort4", -- 957
	originX = 0, -- 958
	name = "山道 · 第四段脱身", -- 959
	caption = "窄道上两个火器手与一个破障手；换弹时世界会慢下来，也可以滚身脱出", -- 960
	minX = 0, -- 961
	maxX = 1400, -- 962
	height = 240, -- 963
	depth = LANE_ROAD, -- 964
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 965
	solids = { -- 966
		{ -- 967
			x = 0, -- 967
			w = 50, -- 967
			h = 170, -- 967
			y = 0, -- 967
			label = "山道口 0–50", -- 967
			depth = LANE_ROAD, -- 967
			art = "wall" -- 967
		}, -- 967
		{ -- 968
			x = 380, -- 968
			w = 80, -- 968
			h = 40, -- 968
			y = 0, -- 968
			label = "塌方 380–460 · 高 40", -- 968
			lanes = {"lower", "middle"}, -- 968
			art = "cover_stone", -- 968
			id = "e4_fall" -- 968
		}, -- 968
		{ -- 969
			x = 680, -- 969
			w = 24, -- 969
			h = 50, -- 969
			y = 0, -- 969
			label = "薄木护板 680 · 高 50", -- 969
			lanes = {"upper"}, -- 969
			art = "cover_wood", -- 969
			id = "e4_wood", -- 969
			breakable = {hp = 2, kind = "thin_wood", wedgeable = true} -- 969
		}, -- 969
		{ -- 970
			x = 900, -- 970
			w = 60, -- 970
			h = 36, -- 970
			y = 0, -- 970
			label = "断口 900–960 · 高 36（可跳）", -- 970
			lanes = {"lower", "middle"}, -- 970
			art = "cover_stone" -- 970
		}, -- 970
		{ -- 971
			x = 1120, -- 971
			w = 40, -- 971
			h = 32, -- 971
			y = 0, -- 971
			label = "倒石 1120 · 高 32", -- 971
			lanes = {"lower"}, -- 971
			art = "cover_stone" -- 971
		}, -- 971
		{ -- 972
			x = 1350, -- 972
			w = 50, -- 972
			h = 200, -- 972
			y = 0, -- 972
			label = "山道尾壁 1350–1400 · 高 200", -- 972
			depth = LANE_ROAD, -- 972
			art = "wall" -- 972
		} -- 972
	}, -- 972
	zones = {{ -- 974
		x0 = 500, -- 974
		x1 = 900, -- 974
		y = 0, -- 974
		h = 160, -- 974
		tint = 2, -- 974
		label = "窄道 500–900" -- 974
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
		x = 620, -- 979
		y = 0, -- 979
		h = 84, -- 979
		depth = 32, -- 979
		label = "火器手 620 · 中档", -- 979
		kind = "gunner", -- 979
		drop = "ammo" -- 979
	}, { -- 979
		x = 840, -- 980
		y = 0, -- 980
		h = 84, -- 980
		depth = -28, -- 980
		label = "火器手 840 · 浅档", -- 980
		kind = "gunner", -- 980
		drop = "ammo" -- 980
	}, { -- 980
		x = 1060, -- 981
		y = 0, -- 981
		h = 84, -- 981
		depth = 24, -- 981
		label = "破障手 1060", -- 981
		kind = "breaker", -- 981
		drop = "wedge" -- 981
	}}, -- 981
	marks = {{x = 200, y = 0, kind = 3, label = "进山道 200"}, {x = 476, y = 0, kind = 3, label = "塌方后 476"}, {x = 960, y = 0, kind = 0, label = "断口 960"}, {x = 1300, y = 0, kind = 0, label = "山道出口 1300"}}, -- 983
	dims = {{x0 = 380, x1 = 460, text = "塌方 80"}, {x0 = 900, x1 = 960, text = "断口 60"}}, -- 989
	campaign = { -- 993
		chapter = "O", -- 993
		act = 4, -- 993
		budget = 240, -- 993
		goal = "reach_exit", -- 993
		exitX = 1300, -- 993
		next = "escort5", -- 993
		checkpoint = 1, -- 993
		reloadPuzzle = true -- 993
	} -- 993
} -- 993
--- 第五段山道：带着自己改制的武器走到塔门；出口直接接北塔。
____exports.ESCORT5_ROOM = { -- 999
	key = "escort5", -- 1000
	originX = 0, -- 1001
	name = "塔前山道 · 第五段", -- 1002
	caption = "最后一段：带自己的武器走到塔门，走到 1320 就进北塔", -- 1003
	minX = 0, -- 1004
	maxX = 1400, -- 1005
	height = 240, -- 1006
	depth = LANE_ROAD, -- 1007
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1008
	solids = { -- 1009
		{ -- 1010
			x = 0, -- 1010
			w = 50, -- 1010
			h = 170, -- 1010
			y = 0, -- 1010
			label = "山道口 0–50", -- 1010
			depth = LANE_ROAD, -- 1010
			art = "wall" -- 1010
		}, -- 1010
		{ -- 1011
			x = 320, -- 1011
			w = 96, -- 1011
			h = 44, -- 1011
			y = 0, -- 1011
			label = "石阶塌墙 320–416 · 高 44", -- 1011
			lanes = {"lower", "middle"}, -- 1011
			art = "cover_stone", -- 1011
			id = "e5_wall" -- 1011
		}, -- 1011
		{ -- 1012
			x = 700, -- 1012
			w = 160, -- 1012
			h = 36, -- 1012
			y = 0, -- 1012
			label = "石台 700–860 · 高 36（可跳）", -- 1012
			lanes = {"lower"}, -- 1012
			art = "cover_wood" -- 1012
		}, -- 1012
		{ -- 1013
			x = 1050, -- 1013
			w = 40, -- 1013
			h = 140, -- 1013
			y = 0, -- 1013
			label = "塔前门柱 1050", -- 1013
			lanes = {"lower", "upper"}, -- 1013
			art = "gate_post" -- 1013
		}, -- 1013
		{ -- 1014
			x = 1370, -- 1014
			w = 30, -- 1014
			h = 200, -- 1014
			y = 0, -- 1014
			label = "塔前壁 1370–1400 · 高 200", -- 1014
			depth = LANE_ROAD, -- 1014
			art = "wall" -- 1014
		} -- 1014
	}, -- 1014
	zones = {{ -- 1016
		x0 = 600, -- 1016
		x1 = 960, -- 1016
		y = 0, -- 1016
		h = 160, -- 1016
		tint = 4, -- 1016
		label = "塔前 600–960" -- 1016
	}}, -- 1016
	arch = { -- 1017
		x0 = 0, -- 1017
		x1 = 0, -- 1017
		y = 0, -- 1017
		h = 0, -- 1017
		label = "" -- 1017
	}, -- 1017
	stairs = {{ -- 1018
		x0 = 860, -- 1018
		x1 = 980, -- 1018
		y0 = 0, -- 1018
		y1 = 40, -- 1018
		steps = 3, -- 1018
		label = "石台斜走 860–980", -- 1018
		lanes = {"lower", "middle"} -- 1018
	}}, -- 1018
	cart = NO_CART, -- 1019
	spawns = {{ -- 1020
		x = 560, -- 1021
		y = 0, -- 1021
		h = 84, -- 1021
		depth = 32, -- 1021
		label = "火器手 560 · 中档", -- 1021
		kind = "gunner", -- 1021
		drop = "ammo" -- 1021
	}, { -- 1021
		x = 780, -- 1022
		y = 0, -- 1022
		h = 84, -- 1022
		depth = -28, -- 1022
		label = "火器手 780 · 浅档", -- 1022
		kind = "gunner", -- 1022
		drop = "ammo" -- 1022
	}, { -- 1022
		x = 980, -- 1023
		y = 0, -- 1023
		h = 84, -- 1023
		depth = 24, -- 1023
		label = "持盾手 980", -- 1023
		kind = "shield", -- 1023
		drop = "shield" -- 1023
	}}, -- 1023
	marks = {{x = 200, y = 0, kind = 3, label = "进塔前 200"}, {x = 476, y = 0, kind = 3, label = "塌墙后 476"}, {x = 960, y = 0, kind = 0, label = "塔前 960"}, {x = 1320, y = 0, kind = 0, label = "塔门 1320"}}, -- 1025
	dims = {{x0 = 320, x1 = 416, text = "塌墙 96"}, {x0 = 700, x1 = 860, text = "石台 160"}}, -- 1031
	campaign = { -- 1035
		chapter = "O", -- 1035
		act = 5, -- 1035
		budget = 240, -- 1035
		goal = "reach_exit", -- 1035
		exitX = 1320, -- 1035
		next = "tower", -- 1035
		checkpoint = 1, -- 1035
		reloadPuzzle = true -- 1035
	} -- 1035
} -- 1035
--- 男主线五段护送（escort1 / escort2 / escort4 / escort5）的种子驱动遭遇变体池：
-- - 变体 0 与房间默认 spawns 完全一致（兼容基准回放与调试夹具）；
-- - 变体 1 / 变体 2 在正式与章节男主线按 (seed, attempt, roomKey) 确定性切换敌兵编组与掉落，
--   让每轮护送与倒地重开具备真正的局内战术变化。
____exports.ESCORT_VARIANTS = {escort1 = {____exports.ESCORT1_ROOM.spawns, {{ -- 1044
	x = 760, -- 1048
	y = 0, -- 1048
	h = 84, -- 1048
	depth = 28, -- 1048
	label = "火器手 760 · 上档", -- 1048
	kind = "gunner", -- 1048
	drop = "ammo" -- 1048
}, { -- 1048
	x = 940, -- 1049
	y = 0, -- 1049
	h = 84, -- 1049
	depth = 0, -- 1049
	label = "破障手 940 · 中档", -- 1049
	kind = "breaker", -- 1049
	drop = "wedge" -- 1049
}, { -- 1049
	x = 1140, -- 1050
	y = 0, -- 1050
	h = 84, -- 1050
	depth = -24, -- 1050
	label = "火器手 1140 · 浅档", -- 1050
	kind = "gunner", -- 1050
	drop = "ammo" -- 1050
}, { -- 1050
	x = 1260, -- 1051
	y = 0, -- 1051
	h = 84, -- 1051
	depth = 24, -- 1051
	label = "破障手 1260 · 上档", -- 1051
	kind = "breaker", -- 1051
	drop = "wedge" -- 1051
}}, {{ -- 1051
	x = 800, -- 1054
	y = 0, -- 1054
	h = 84, -- 1054
	depth = 0, -- 1054
	label = "持盾手 800 · 中档", -- 1054
	kind = "shield", -- 1054
	drop = "shield" -- 1054
}, { -- 1054
	x = 1020, -- 1055
	y = 0, -- 1055
	h = 84, -- 1055
	depth = 32, -- 1055
	label = "火器手 1020 · 上档", -- 1055
	kind = "gunner", -- 1055
	drop = "ammo" -- 1055
}, { -- 1055
	x = 1180, -- 1056
	y = 0, -- 1056
	h = 84, -- 1056
	depth = -28, -- 1056
	label = "火器手 1180 · 浅档", -- 1056
	kind = "gunner", -- 1056
	drop = "ammo" -- 1056
}}}, escort2 = {____exports.ESCORT2_ROOM.spawns, {{ -- 1056
	x = 680, -- 1062
	y = 0, -- 1062
	h = 84, -- 1062
	depth = -24, -- 1062
	label = "破障手 680 · 浅档", -- 1062
	kind = "breaker", -- 1062
	drop = "wedge" -- 1062
}, { -- 1062
	x = 920, -- 1063
	y = 0, -- 1063
	h = 84, -- 1063
	depth = 32, -- 1063
	label = "火器手 920 · 上档", -- 1063
	kind = "gunner", -- 1063
	drop = "ammo" -- 1063
}, { -- 1063
	x = 1140, -- 1064
	y = 0, -- 1064
	h = 84, -- 1064
	depth = 20, -- 1064
	label = "破障手 1140 · 上档", -- 1064
	kind = "breaker", -- 1064
	drop = "wedge" -- 1064
}, { -- 1064
	x = 1260, -- 1065
	y = 0, -- 1065
	h = 84, -- 1065
	depth = -20, -- 1065
	label = "火器手 1260 · 浅档", -- 1065
	kind = "gunner", -- 1065
	drop = "ammo" -- 1065
}}, {{ -- 1065
	x = 640, -- 1068
	y = 0, -- 1068
	h = 84, -- 1068
	depth = 32, -- 1068
	label = "火器手 640 · 上档", -- 1068
	kind = "gunner", -- 1068
	drop = "ammo" -- 1068
}, { -- 1068
	x = 880, -- 1069
	y = 0, -- 1069
	h = 84, -- 1069
	depth = 0, -- 1069
	label = "持盾手 880 · 中档", -- 1069
	kind = "shield", -- 1069
	drop = "shield" -- 1069
}, { -- 1069
	x = 1140, -- 1070
	y = 0, -- 1070
	h = 84, -- 1070
	depth = -28, -- 1070
	label = "火器手 1140 · 浅档", -- 1070
	kind = "gunner", -- 1070
	drop = "ammo" -- 1070
}}}, escort4 = {____exports.ESCORT4_ROOM.spawns, {{ -- 1070
	x = 580, -- 1076
	y = 0, -- 1076
	h = 84, -- 1076
	depth = -24, -- 1076
	label = "火器手 580 · 浅档", -- 1076
	kind = "gunner", -- 1076
	drop = "ammo" -- 1076
}, { -- 1076
	x = 780, -- 1077
	y = 0, -- 1077
	h = 84, -- 1077
	depth = 16, -- 1077
	label = "破障手 780 · 中档", -- 1077
	kind = "breaker", -- 1077
	drop = "wedge" -- 1077
}, { -- 1077
	x = 980, -- 1078
	y = 0, -- 1078
	h = 84, -- 1078
	depth = -16, -- 1078
	label = "持盾手 980 · 浅档", -- 1078
	kind = "shield", -- 1078
	drop = "shield" -- 1078
}, { -- 1078
	x = 1140, -- 1079
	y = 0, -- 1079
	h = 84, -- 1079
	depth = 28, -- 1079
	label = "火器手 1140 · 上档", -- 1079
	kind = "gunner", -- 1079
	drop = "ammo" -- 1079
}}, {{ -- 1079
	x = 640, -- 1082
	y = 0, -- 1082
	h = 84, -- 1082
	depth = 16, -- 1082
	label = "持盾手 640 · 中档", -- 1082
	kind = "shield", -- 1082
	drop = "shield" -- 1082
}, { -- 1082
	x = 820, -- 1083
	y = 0, -- 1083
	h = 84, -- 1083
	depth = -28, -- 1083
	label = "火器手 820 · 浅档", -- 1083
	kind = "gunner", -- 1083
	drop = "ammo" -- 1083
}, { -- 1083
	x = 1020, -- 1084
	y = 0, -- 1084
	h = 84, -- 1084
	depth = 0, -- 1084
	label = "破障手 1020 · 中档", -- 1084
	kind = "breaker", -- 1084
	drop = "wedge" -- 1084
}, { -- 1084
	x = 1180, -- 1085
	y = 0, -- 1085
	h = 84, -- 1085
	depth = 28, -- 1085
	label = "火器手 1180 · 上档", -- 1085
	kind = "gunner", -- 1085
	drop = "ammo" -- 1085
}}}, escort5 = {____exports.ESCORT5_ROOM.spawns, {{ -- 1085
	x = 520, -- 1091
	y = 0, -- 1091
	h = 84, -- 1091
	depth = -24, -- 1091
	label = "火器手 520 · 浅档", -- 1091
	kind = "gunner", -- 1091
	drop = "ammo" -- 1091
}, { -- 1091
	x = 740, -- 1092
	y = 0, -- 1092
	h = 84, -- 1092
	depth = 16, -- 1092
	label = "持盾手 740 · 中档", -- 1092
	kind = "shield", -- 1092
	drop = "shield" -- 1092
}, { -- 1092
	x = 920, -- 1093
	y = 0, -- 1093
	h = 84, -- 1093
	depth = -20, -- 1093
	label = "破障手 920 · 浅档", -- 1093
	kind = "breaker", -- 1093
	drop = "wedge" -- 1093
}, { -- 1093
	x = 1100, -- 1094
	y = 0, -- 1094
	h = 84, -- 1094
	depth = 28, -- 1094
	label = "火器手 1100 · 上档", -- 1094
	kind = "gunner", -- 1094
	drop = "ammo" -- 1094
}}, {{ -- 1094
	x = 580, -- 1097
	y = 0, -- 1097
	h = 84, -- 1097
	depth = 0, -- 1097
	label = "持盾手 580 · 中档", -- 1097
	kind = "shield", -- 1097
	drop = "shield" -- 1097
}, { -- 1097
	x = 760, -- 1098
	y = 0, -- 1098
	h = 84, -- 1098
	depth = 32, -- 1098
	label = "火器手 760 · 上档", -- 1098
	kind = "gunner", -- 1098
	drop = "ammo" -- 1098
}, { -- 1098
	x = 940, -- 1099
	y = 0, -- 1099
	h = 84, -- 1099
	depth = -28, -- 1099
	label = "火器手 940 · 浅档", -- 1099
	kind = "gunner", -- 1099
	drop = "ammo" -- 1099
}, { -- 1099
	x = 1100, -- 1100
	y = 0, -- 1100
	h = 84, -- 1100
	depth = 16, -- 1100
	label = "持盾手 1100 · 中档", -- 1100
	kind = "shield", -- 1100
	drop = "shield" -- 1100
}}}} -- 1100
--- S1 十字街：同一个街口先教单方向火器，再让破障手从街角压近。
-- 外檐线与布行线都从这里的出口分叉；井背是退回点，窗台是可选的翻窗捷径。
____exports.S1_CROSSROAD = { -- 1109
	key = "s1-crossroad", -- 1110
	name = "S1 · 十字街", -- 1111
	caption = "井背 → 摊后窄道 → 观察转角 → 街角压近者。薄木挡与窗台分别通向 S2 的两条线。", -- 1112
	originX = 0, -- 1113
	minX = 0, -- 1114
	maxX = 1600, -- 1115
	height = 220, -- 1116
	depth = LANE_ROAD, -- 1117
	floors = {{y = 0, x0 = 0, x1 = 1600}}, -- 1118
	solids = { -- 1119
		{ -- 1120
			x = 180, -- 1120
			w = 88, -- 1120
			h = 56, -- 1120
			y = 0, -- 1120
			label = "井背 180–268 · 高 56", -- 1120
			lanes = {"lower"}, -- 1120
			art = "cover_stone", -- 1120
			id = "s1_well" -- 1120
		}, -- 1120
		{ -- 1121
			x = 360, -- 1121
			w = 160, -- 1121
			h = 44, -- 1121
			y = 0, -- 1121
			label = "摊后柜台 360–520 · 高 44", -- 1121
			lanes = {"lower", "middle"}, -- 1121
			art = "cover_wood" -- 1121
		}, -- 1121
		{ -- 1122
			x = 620, -- 1122
			w = 44, -- 1122
			h = 24, -- 1122
			y = 0, -- 1122
			label = "观察转角石基 620–664 · 高 24", -- 1122
			lanes = {"lower"}, -- 1122
			art = "cover_stone" -- 1122
		}, -- 1122
		{ -- 1123
			x = 1130, -- 1123
			w = 20, -- 1123
			h = 120, -- 1123
			y = 0, -- 1123
			label = "窗柱左", -- 1123
			lanes = {"upper"}, -- 1123
			art = "wall" -- 1123
		}, -- 1123
		{ -- 1124
			x = 1150, -- 1124
			w = 80, -- 1124
			h = 44, -- 1124
			y = 0, -- 1124
			label = "窗台 1150–1230 · 高 44", -- 1124
			lanes = {"upper"}, -- 1124
			art = "cover_wood" -- 1124
		}, -- 1124
		{ -- 1125
			x = 1230, -- 1125
			w = 20, -- 1125
			h = 120, -- 1125
			y = 0, -- 1125
			label = "窗柱右", -- 1125
			lanes = {"upper"}, -- 1125
			art = "wall" -- 1125
		}, -- 1125
		{ -- 1126
			x = 1460, -- 1126
			w = 40, -- 1126
			h = 140, -- 1126
			y = 0, -- 1126
			label = "街尾门柱", -- 1126
			lanes = {"lower", "upper"}, -- 1126
			art = "gate_post" -- 1126
		} -- 1126
	}, -- 1126
	zones = {{ -- 1128
		x0 = 700, -- 1128
		x1 = 960, -- 1128
		y = 0, -- 1128
		h = 150, -- 1128
		tint = 1, -- 1128
		label = "街角交火 700–960" -- 1128
	}}, -- 1128
	arch = { -- 1129
		x0 = 0, -- 1129
		x1 = 0, -- 1129
		y = 0, -- 1129
		h = 0, -- 1129
		label = "" -- 1129
	}, -- 1129
	stairs = {{ -- 1130
		x0 = 900, -- 1130
		x1 = 1040, -- 1130
		y0 = 0, -- 1130
		y1 = 40, -- 1130
		steps = 4, -- 1130
		label = "石基斜走 900–1040 · 高 40", -- 1130
		lanes = {"lower", "middle"} -- 1130
	}}, -- 1130
	cart = NO_CART, -- 1131
	spawns = {{ -- 1132
		x = 760, -- 1133
		y = 0, -- 1133
		h = 84, -- 1133
		depth = 32, -- 1133
		label = "单方向火器手 760", -- 1133
		kind = "gunner", -- 1133
		drop = "ammo" -- 1133
	}, { -- 1133
		x = 880, -- 1134
		y = 0, -- 1134
		h = 84, -- 1134
		label = "街角压近者 880", -- 1134
		kind = "breaker", -- 1134
		drop = "wedge" -- 1134
	}}, -- 1134
	marks = {{x = 220, y = 0, kind = 1, label = "井背安全点 220"}, {x = 640, y = 0, kind = 0, label = "观察转角 640"}, {x = 1190, y = 0, kind = 0, label = "窗台捷径 1190"}, {x = 1500, y = 0, kind = 0, label = "出口 1500"}}, -- 1136
	dims = {{x0 = 180, x1 = 268, text = "井 88"}, {x0 = 360, x1 = 520, text = "柜台 160"}, {x0 = 900, x1 = 1040, text = "石基 140"}}, -- 1142
	companion = {waitX = 220, waitDepth = -32, joinX = 900}, -- 1147
	campaign = { -- 1148
		chapter = "S", -- 1148
		act = 1, -- 1148
		budget = 210, -- 1148
		goal = "reach_exit", -- 1148
		next = "s2-drygoods", -- 1148
		exitX = 1500, -- 1148
		checkpoint = 1 -- 1148
	} -- 1148
} -- 1148
--- S2 布行与外檐：近檐柱下短跨、可碎摊挡与转角装卸面是一条线；
-- 从染布架侧面进布行、绕柜到窗板背后放板、后仓折回是另一条线。两条线同通牌楼。
____exports.S2_DRYGOODS = { -- 1155
	key = "s2-drygoods", -- 1156
	name = "S2 · 布行与外檐", -- 1157
	caption = "近檐：檐柱短跨、薄木摊挡、装卸面。远帘：染布架入内、绕柜、放窗板、后仓折回。两路同通牌楼。", -- 1158
	originX = 1600, -- 1159
	minX = 0, -- 1160
	maxX = 1800, -- 1161
	height = 230, -- 1162
	depth = LANE_ROAD, -- 1163
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1164
	pickups = {{ -- 1165
		id = "s2_scrap_1", -- 1166
		kind = "scrap", -- 1166
		x = 520, -- 1166
		y = 0, -- 1166
		depth = 0, -- 1166
		label = "废木料 · 薄木摊挡脚下" -- 1166
	}, { -- 1166
		id = "s2_scrap_2", -- 1167
		kind = "scrap", -- 1167
		x = 760, -- 1167
		y = 0, -- 1167
		depth = 0, -- 1167
		label = "废木料 · 装卸面旁" -- 1167
	}}, -- 1167
	solids = { -- 1169
		{ -- 1170
			x = 100, -- 1170
			w = 24, -- 1170
			h = 130, -- 1170
			y = 0, -- 1170
			label = "檐柱 100", -- 1170
			lanes = {"middle"}, -- 1170
			art = "cover_wood" -- 1170
		}, -- 1170
		{ -- 1171
			x = 240, -- 1171
			w = 24, -- 1171
			h = 130, -- 1171
			y = 0, -- 1171
			label = "檐柱 240", -- 1171
			lanes = {"middle"}, -- 1171
			art = "cover_wood" -- 1171
		}, -- 1171
		{ -- 1172
			x = 460, -- 1173
			w = 100, -- 1173
			h = 48, -- 1173
			y = 0, -- 1173
			label = "薄木摊挡 460–560 · 高 48", -- 1173
			lanes = {"middle", "upper"}, -- 1173
			art = "thin_wood", -- 1174
			id = "s2_wood", -- 1174
			breakable = {kind = "thin_wood", hp = 2, wedgeHp = 1} -- 1174
		}, -- 1174
		{ -- 1176
			x = 560, -- 1176
			w = 36, -- 1176
			h = 130, -- 1176
			y = 0, -- 1176
			label = "永久石柱 560–596", -- 1176
			lanes = {"upper"}, -- 1176
			art = "cover_stone" -- 1176
		}, -- 1176
		{ -- 1177
			x = 700, -- 1177
			w = 120, -- 1177
			h = 32, -- 1177
			y = 0, -- 1177
			label = "转角装卸面 700–820 · 高 32", -- 1177
			lanes = {"middle"}, -- 1177
			art = "cover_stone" -- 1177
		}, -- 1177
		{ -- 1178
			x = 340, -- 1178
			w = 120, -- 1178
			h = 44, -- 1178
			y = 0, -- 1178
			label = "布行柜台 340–460 · 高 44", -- 1178
			lanes = {"upper"}, -- 1178
			art = "cover_wood" -- 1178
		}, -- 1178
		{ -- 1179
			x = 600, -- 1180
			w = 80, -- 1180
			h = 72, -- 1180
			y = 0, -- 1180
			label = "窗板背后 600–680", -- 1180
			lanes = {"upper"}, -- 1180
			art = "board", -- 1181
			id = "s2_board", -- 1181
			interact = {kind = "open_board", reach = 46} -- 1181
		}, -- 1181
		{ -- 1183
			x = 600, -- 1184
			w = 80, -- 1184
			h = 40, -- 1184
			y = 0, -- 1184
			label = "放下的窗板 600–680", -- 1184
			lanes = {"lower"}, -- 1184
			art = "board", -- 1185
			id = "s2_board_cover", -- 1185
			soft = true, -- 1185
			hidden = true -- 1185
		}, -- 1185
		{ -- 1187
			x = 1560, -- 1187
			w = 30, -- 1187
			h = 150, -- 1187
			y = 0, -- 1187
			label = "牌楼左柱", -- 1187
			lanes = {"lower", "upper"}, -- 1187
			art = "gate_post" -- 1187
		}, -- 1187
		{ -- 1188
			x = 1700, -- 1188
			w = 30, -- 1188
			h = 150, -- 1188
			y = 0, -- 1188
			label = "牌楼右柱", -- 1188
			lanes = {"lower", "upper"}, -- 1188
			art = "gate_post" -- 1188
		} -- 1188
	}, -- 1188
	zones = {{ -- 1190
		x0 = 640, -- 1190
		x1 = 1300, -- 1190
		y = 0, -- 1190
		h = 150, -- 1190
		tint = 1, -- 1190
		label = "转角装卸面交火 700–1200" -- 1190
	}}, -- 1190
	arch = { -- 1191
		x0 = 0, -- 1191
		x1 = 0, -- 1191
		y = 0, -- 1191
		h = 0, -- 1191
		label = "" -- 1191
	}, -- 1191
	stairs = {}, -- 1192
	cart = NO_CART, -- 1193
	spawns = {{ -- 1194
		x = 940, -- 1195
		y = 0, -- 1195
		h = 84, -- 1195
		depth = 0, -- 1195
		label = "持盾手 940", -- 1195
		kind = "shield", -- 1195
		shieldHp = 2, -- 1195
		drop = "shield" -- 1195
	}, { -- 1195
		x = 1060, -- 1196
		y = 0, -- 1196
		h = 84, -- 1196
		depth = 32, -- 1196
		label = "远侧火器手 1060", -- 1196
		kind = "gunner", -- 1196
		drop = "ammo" -- 1196
	}, { -- 1196
		x = 1140, -- 1197
		y = 0, -- 1197
		h = 84, -- 1197
		depth = 0, -- 1197
		label = "破障手 1140", -- 1197
		kind = "breaker", -- 1197
		drop = "wedge" -- 1197
	}}, -- 1197
	marks = {{x = 640, y = 0, kind = 1, label = "窗板后等待位 640"}, {x = 900, y = 0, kind = 0, label = "后仓汇合口 900"}, {x = 1740, y = 0, kind = 0, label = "牌楼出口 1740"}}, -- 1199
	dims = {{x0 = 100, x1 = 124, text = "檐柱 24"}, {x0 = 460, x1 = 560, text = "摊挡 100"}, {x0 = 700, x1 = 820, text = "装卸面 120"}}, -- 1204
	companion = {waitX = 640, waitDepth = 32, joinX = 900, followAfter = "open_board"}, -- 1209
	campaign = { -- 1210
		chapter = "S", -- 1210
		act = 2, -- 1210
		budget = 390, -- 1210
		goal = "reach_exit", -- 1210
		next = "s3-archway", -- 1210
		exitX = 1740, -- 1210
		checkpoint = 2 -- 1210
	} -- 1210
} -- 1210
--- S3 牌楼后巷：外檐线从低处进、布行线从高处进，两条入口在墙脚汇合。
-- 装卸坡可先上去看同一堆粮袋的敌位，再退半层接小满；也可以沿墙脚直接绕。
____exports.S3_ARCHWAY = { -- 1217
	key = "s3-archway", -- 1218
	name = "S3 · 牌楼后巷", -- 1219
	caption = "两高度入口看同一粮袋。登装卸坡看敌位再退半层接人，或沿墙脚绕走；候检门前两人停。", -- 1220
	originX = 3400, -- 1221
	minX = 0, -- 1222
	maxX = 1400, -- 1223
	height = 230, -- 1224
	depth = LANE_ROAD, -- 1225
	floors = {{y = 0, x0 = 0, x1 = 1400}}, -- 1226
	solids = { -- 1227
		{ -- 1228
			x = 0, -- 1228
			w = 180, -- 1228
			h = 32, -- 1228
			y = 0, -- 1228
			label = "高处进口台 0–180 · 高 32", -- 1228
			lanes = {"upper"}, -- 1228
			art = "cover_stone" -- 1228
		}, -- 1228
		{ -- 1229
			x = 380, -- 1229
			w = 140, -- 1229
			h = 64, -- 1229
			y = 0, -- 1229
			label = "装卸石台 380–520 · 高 64", -- 1229
			lanes = {"upper"}, -- 1229
			art = "cover_stone" -- 1229
		}, -- 1229
		{ -- 1230
			x = 560, -- 1230
			w = 160, -- 1230
			h = 48, -- 1230
			y = 0, -- 1230
			label = "粮袋堆 560–720 · 高 48", -- 1230
			lanes = {"lower", "middle"}, -- 1230
			art = "grain_sack" -- 1230
		}, -- 1230
		{ -- 1231
			x = 1260, -- 1231
			w = 30, -- 1231
			h = 140, -- 1231
			y = 0, -- 1231
			label = "候检门左柱", -- 1231
			lanes = {"lower", "upper"}, -- 1231
			art = "gate_post" -- 1231
		}, -- 1231
		{ -- 1232
			x = 1330, -- 1232
			w = 30, -- 1232
			h = 140, -- 1232
			y = 0, -- 1232
			label = "候检门右柱", -- 1232
			lanes = {"lower", "upper"}, -- 1232
			art = "gate_post" -- 1232
		} -- 1232
	}, -- 1232
	zones = {{ -- 1234
		x0 = 780, -- 1234
		x1 = 1060, -- 1234
		y = 0, -- 1234
		h = 150, -- 1234
		tint = 1, -- 1234
		label = "后巷交火 780–1060" -- 1234
	}}, -- 1234
	arch = { -- 1235
		x0 = 0, -- 1235
		x1 = 0, -- 1235
		y = 0, -- 1235
		h = 0, -- 1235
		label = "" -- 1235
	}, -- 1235
	stairs = {{ -- 1236
		x0 = 140, -- 1237
		x1 = 200, -- 1237
		y0 = 0, -- 1237
		y1 = 32, -- 1237
		steps = 3, -- 1237
		label = "进口台阶", -- 1237
		lanes = {"upper"} -- 1237
	}, { -- 1237
		x0 = 260, -- 1238
		x1 = 380, -- 1238
		y0 = 0, -- 1238
		y1 = 64, -- 1238
		steps = 4, -- 1238
		label = "装卸坡 260–380 · 高 64", -- 1238
		lanes = {"upper"} -- 1238
	}}, -- 1238
	cart = NO_CART, -- 1240
	spawns = {{ -- 1241
		x = 860, -- 1242
		y = 0, -- 1242
		h = 84, -- 1242
		depth = 32, -- 1242
		label = "高处火器手 860", -- 1242
		kind = "gunner", -- 1242
		drop = "ammo" -- 1242
	}, { -- 1242
		x = 980, -- 1243
		y = 0, -- 1243
		h = 84, -- 1243
		depth = 0, -- 1243
		label = "墙脚火器手 980", -- 1243
		kind = "gunner", -- 1243
		drop = "ammo" -- 1243
	}}, -- 1243
	marks = {{x = 440, y = 0, kind = 0, label = "装卸坡观察位 440"}, {x = 620, y = 0, kind = 1, label = "粮袋后安全点 620"}, {x = 1300, y = 0, kind = 0, label = "候检门前 1300"}}, -- 1245
	dims = {{x0 = 260, x1 = 380, text = "装卸坡 120"}, {x0 = 560, x1 = 720, text = "粮袋 160"}}, -- 1250
	companion = {waitX = 620, waitDepth = 0, joinX = 1240}, -- 1251
	campaign = { -- 1252
		chapter = "S", -- 1252
		act = 3, -- 1252
		budget = 180, -- 1252
		goal = "reach_exit", -- 1252
		next = "c1-yard", -- 1252
		exitX = 1320, -- 1252
		checkpoint = 3 -- 1252
	} -- 1252
} -- 1252
--- C1 候检院：侧门横闩在门背，粮棚可见但被队栏、查验台与棚柱交错挡住。
-- 绕缺口进栏，截断压近者或穿查验台后到棚口；正面看门，转到背面才抬得动闩。
____exports.C1_YARD = { -- 1259
	key = "c1-yard", -- 1260
	name = "C1 · 候检院", -- 1261
	caption = "队栏与查验台把粮棚切成几段。绕缺口进栏，压近者会截断通路；侧门横闩要转到门背才抬得动。", -- 1262
	originX = 4800, -- 1263
	minX = 0, -- 1264
	maxX = 1900, -- 1265
	height = 240, -- 1266
	depth = LANE_ROAD, -- 1267
	floors = {{y = 0, x0 = 0, x1 = 1900}}, -- 1268
	solids = { -- 1269
		{ -- 1270
			x = 280, -- 1270
			w = 340, -- 1270
			h = 28, -- 1270
			y = 0, -- 1270
			label = "候检队栏 280–620 · 高 28", -- 1270
			lanes = {"lower", "middle"}, -- 1270
			art = "fence" -- 1270
		}, -- 1270
		{ -- 1271
			x = 820, -- 1271
			w = 180, -- 1271
			h = 44, -- 1271
			y = 0, -- 1271
			label = "查验台 820–1000 · 高 44", -- 1271
			lanes = {"lower", "middle"}, -- 1271
			art = "cover_wood" -- 1271
		}, -- 1271
		{ -- 1272
			x = 1100, -- 1272
			w = 40, -- 1272
			h = 150, -- 1272
			y = 0, -- 1272
			label = "棚柱 1100–1140", -- 1272
			lanes = {"lower", "middle"}, -- 1272
			art = "cover_wood" -- 1272
		}, -- 1272
		{ -- 1273
			x = 1240, -- 1273
			w = 40, -- 1273
			h = 150, -- 1273
			y = 0, -- 1273
			label = "棚柱 1240–1280", -- 1273
			lanes = {"lower", "middle"}, -- 1273
			art = "cover_wood" -- 1273
		}, -- 1273
		{ -- 1274
			x = 1600, -- 1274
			w = 160, -- 1274
			h = 48, -- 1274
			y = 0, -- 1274
			label = "粮棚袋堆 1600–1760 · 高 48", -- 1274
			lanes = {"lower", "middle"}, -- 1274
			art = "grain_sack" -- 1274
		}, -- 1274
		{ -- 1275
			x = 1780, -- 1275
			w = 50, -- 1275
			h = 150, -- 1275
			y = 0, -- 1275
			label = "侧门 1780–1830", -- 1275
			depth = LANE_ROAD, -- 1275
			art = "wall", -- 1275
			id = "c1_door" -- 1275
		}, -- 1275
		{ -- 1276
			x = 1755, -- 1277
			w = 30, -- 1277
			h = 24, -- 1277
			y = 40, -- 1277
			label = "侧门横闩（门框上侧）", -- 1277
			lanes = {"upper"}, -- 1277
			art = "latch", -- 1278
			id = "c1_latch", -- 1278
			interact = {kind = "raise_latch", reach = 56} -- 1278
		} -- 1278
	}, -- 1278
	zones = {{ -- 1281
		x0 = 760, -- 1281
		x1 = 1080, -- 1281
		y = 0, -- 1281
		h = 150, -- 1281
		tint = 1, -- 1281
		label = "查验台截断 820–1000" -- 1281
	}}, -- 1281
	arch = { -- 1282
		x0 = 0, -- 1282
		x1 = 0, -- 1282
		y = 0, -- 1282
		h = 0, -- 1282
		label = "" -- 1282
	}, -- 1282
	stairs = {}, -- 1283
	cart = NO_CART, -- 1284
	spawns = {{ -- 1285
		x = 900, -- 1286
		y = 0, -- 1286
		h = 84, -- 1286
		depth = 0, -- 1286
		label = "截断压近者 900", -- 1286
		kind = "breaker", -- 1286
		drop = "wedge" -- 1286
	}, { -- 1286
		x = 1200, -- 1287
		y = 0, -- 1287
		h = 84, -- 1287
		depth = 32, -- 1287
		label = "棚柱后火器手 1200", -- 1287
		kind = "gunner", -- 1287
		drop = "ammo" -- 1287
	}}, -- 1287
	marks = {{x = 1000, y = 0, kind = 1, label = "查验台后等待位 1000"}, {x = 1700, y = 0, kind = 0, label = "侧门正面 1700"}, {x = 1860, y = 0, kind = 0, label = "门背出口 1860"}}, -- 1289
	dims = {{x0 = 820, x1 = 1000, text = "查验台 180"}, {x0 = 1780, x1 = 1830, text = "侧门 50"}}, -- 1294
	companion = {waitX = 1000, waitDepth = 0, joinX = 1700, followAfter = "raise_latch"}, -- 1295
	campaign = { -- 1296
		chapter = "C", -- 1296
		act = 1, -- 1296
		budget = 270, -- 1296
		goal = "raise_latch", -- 1296
		next = "c2-granary", -- 1296
		exitX = 1860, -- 1296
		checkpoint = 4 -- 1296
	} -- 1296
} -- 1296
--- C2 军粮棚：粮袋安全区居中，远柱木帘与近侧车轨分列。
-- 有残盾可以在暴露轨段架起来挡一发；空手路线先绕上远柱放帘，再回来握车柄。
____exports.C2_GRANARY = { -- 1303
	key = "c2-granary", -- 1304
	name = "C2 · 军粮棚", -- 1305
	caption = "空筐围挡、暴露轨段与远柱木帘。先绕上远柱放帘，或架残盾，再握车柄把车推入轮窝并抬连杆闩。", -- 1306
	originX = 6700, -- 1307
	minX = 0, -- 1308
	maxX = 1800, -- 1309
	height = 240, -- 1310
	depth = LANE_ROAD, -- 1311
	floors = {{y = 0, x0 = 0, x1 = 1800}}, -- 1312
	solids = { -- 1313
		{ -- 1314
			x = 900, -- 1315
			w = 76, -- 1315
			h = 44, -- 1315
			y = 0, -- 1315
			label = "空筐围挡 900–976 · 高 44", -- 1315
			lanes = {"lower", "middle"}, -- 1315
			art = "basket_wall", -- 1316
			id = "c2_basket", -- 1316
			breakable = {kind = "basket_wall", hp = 2, wedgeable = false} -- 1316
		}, -- 1316
		{ -- 1318
			x = 600, -- 1318
			w = 300, -- 1318
			h = 48, -- 1318
			y = 0, -- 1318
			label = "粮袋安全区 600–900 · 高 48", -- 1318
			lanes = {"lower", "middle"}, -- 1318
			art = "grain_sack" -- 1318
		}, -- 1318
		{ -- 1319
			x = 980, -- 1319
			w = 40, -- 1319
			h = 24, -- 1319
			y = 0, -- 1319
			label = "棚口下轨台 980–1020 · 高 24", -- 1319
			lanes = {"lower", "middle"}, -- 1319
			art = "cover_stone" -- 1319
		}, -- 1319
		{ -- 1320
			x = 1200, -- 1321
			w = 40, -- 1321
			h = 150, -- 1321
			y = 0, -- 1321
			label = "远柱 1200–1240 · 高 150", -- 1321
			lanes = {"upper"}, -- 1321
			art = "cover_wood", -- 1322
			id = "c2_post", -- 1322
			interact = {kind = "lower_curtain", reach = 46} -- 1322
		}, -- 1322
		{ -- 1324
			x = 1240, -- 1325
			w = 120, -- 1325
			h = 120, -- 1325
			y = 24, -- 1325
			label = "木帘落点 1240–1360", -- 1325
			lanes = {"lower", "middle"}, -- 1325
			art = "curtain", -- 1326
			soft = true, -- 1326
			id = "c2_curtain", -- 1326
			hidden = true -- 1326
		}, -- 1326
		{ -- 1328
			x = 1560, -- 1329
			w = 30, -- 1329
			h = 24, -- 1329
			y = 40, -- 1329
			label = "连杆抬闩 1560–1590", -- 1329
			lanes = {"middle"}, -- 1329
			art = "latch", -- 1330
			id = "c2_latch", -- 1330
			interact = {kind = "raise_latch", reach = 50} -- 1330
		}, -- 1330
		{ -- 1332
			x = 1720, -- 1332
			w = 30, -- 1332
			h = 150, -- 1332
			y = 0, -- 1332
			label = "棚尾门柱", -- 1332
			lanes = {"lower", "upper"}, -- 1332
			art = "gate_post" -- 1332
		} -- 1332
	}, -- 1332
	zones = {{ -- 1334
		x0 = 1000, -- 1334
		x1 = 1200, -- 1334
		y = 0, -- 1334
		h = 150, -- 1334
		tint = 1, -- 1334
		label = "暴露轨段 1000–1200" -- 1334
	}}, -- 1334
	arch = { -- 1335
		x0 = 0, -- 1335
		x1 = 0, -- 1335
		y = 0, -- 1335
		h = 0, -- 1335
		label = "" -- 1335
	}, -- 1335
	stairs = {}, -- 1336
	cart = { -- 1337
		startX = 1150, -- 1338
		endX = 1500, -- 1338
		baseY = 0, -- 1338
		depth = 0, -- 1338
		bodyW = 48, -- 1338
		bodyH = 26, -- 1338
		wheelR = 12, -- 1338
		handleOffset = -50, -- 1338
		clothSide = -1 -- 1338
	}, -- 1338
	spawns = {{ -- 1340
		x = 1580, -- 1341
		y = 0, -- 1341
		h = 84, -- 1341
		depth = 0, -- 1341
		label = "棚尾火器手 1580", -- 1341
		kind = "gunner", -- 1341
		drop = "ammo" -- 1341
	}, { -- 1341
		x = 1340, -- 1342
		y = 0, -- 1342
		h = 84, -- 1342
		depth = 32, -- 1342
		label = "远侧持盾手 1340", -- 1342
		kind = "shield", -- 1342
		shieldHp = 2, -- 1342
		drop = "shield" -- 1342
	}}, -- 1342
	marks = {{x = 760, y = 0, kind = 1, label = "袋堆后等待位 760"}, {x = 1100, y = 0, kind = 0, label = "车柄 1100"}, {x = 1500, y = 0, kind = 0, label = "轮窝 1500"}, {x = 1700, y = 0, kind = 0, label = "棚尾出口 1700"}}, -- 1344
	dims = {{x0 = 1150, x1 = 1500, text = "推车 350"}, {x0 = 1240, x1 = 1360, text = "木帘 120"}}, -- 1350
	companion = {waitX = 760, waitDepth = LANE_DEPTH.upper, joinX = 1700, groundBypass = {x0 = 600, x1 = 1020}}, -- 1351
	campaign = { -- 1352
		chapter = "C", -- 1352
		act = 2, -- 1352
		budget = 360, -- 1352
		goal = "dock_cart", -- 1352
		exitX = 1700, -- 1352
		checkpoint = 5 -- 1352
	} -- 1352
} -- 1352
____exports.CAMPAIGN_ROOMS = { -- 1355
	____exports.S1_CROSSROAD, -- 1355
	____exports.S2_DRYGOODS, -- 1355
	____exports.S3_ARCHWAY, -- 1355
	____exports.C1_YARD, -- 1355
	____exports.C2_GRANARY -- 1355
} -- 1355
____exports.ROOMS = { -- 1363
	____exports.PROLOGUE_ROOM, -- 1363
	____exports.STREET_ROOM, -- 1363
	____exports.S1_CROSSROAD, -- 1363
	____exports.S2_DRYGOODS, -- 1363
	____exports.S3_ARCHWAY, -- 1363
	____exports.C1_YARD, -- 1363
	____exports.C2_GRANARY, -- 1363
	____exports.CHECKPOINT_ROOM, -- 1363
	____exports.GATE_ROOM, -- 1363
	____exports.GATE_PATH_ROOM, -- 1363
	____exports.ESCORT1_ROOM, -- 1363
	____exports.ESCORT2_ROOM, -- 1363
	____exports.ESCORT3_ROOM, -- 1363
	____exports.ESCORT4_ROOM, -- 1363
	____exports.ESCORT5_ROOM, -- 1363
	____exports.OUTSIDE_ROOM, -- 1363
	____exports.VILLAGE_ROOM, -- 1363
	____exports.FOREST_ROOM, -- 1363
	____exports.TOWER_ROOM, -- 1363
	____exports.MUSEUM_ROOM -- 1363
} -- 1363
function ____exports.roomIndexByKey(key) -- 1386
	return __TS__ArrayFindIndex( -- 1387
		____exports.ROOMS, -- 1387
		function(____, room) return room.key == key end -- 1387
	) -- 1387
end -- 1386
local function placeSolids(room) -- 1390
	local blocks = {} -- 1391
	for ____, solid in ipairs(room.solids) do -- 1392
		local x = solid.x + room.originX -- 1393
		if room.depth ~= nil and solid.lanes ~= nil then -- 1393
			for ____, depth in ipairs(laneFootprints(solid.lanes)) do -- 1395
				blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x, depth = depth, lanes = nil}) -- 1396
			end -- 1396
		else -- 1396
			blocks[#blocks + 1] = __TS__ObjectAssign({}, solid, {x = x}) -- 1399
		end -- 1399
	end -- 1399
	return blocks -- 1402
end -- 1390
local function placeStairs(room) -- 1405
	local out = {} -- 1406
	for ____, stair in ipairs(room.stairs) do -- 1407
		local x0 = stair.x0 + room.originX -- 1408
		local x1 = stair.x1 + room.originX -- 1409
		if room.depth ~= nil and stair.lanes ~= nil then -- 1409
			for ____, depth in ipairs(laneFootprints(stair.lanes)) do -- 1411
				out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1, depth = depth, lanes = nil}) -- 1412
			end -- 1412
		else -- 1412
			out[#out + 1] = __TS__ObjectAssign({}, stair, {x0 = x0, x1 = x1}) -- 1415
		end -- 1415
	end -- 1415
	return out -- 1418
end -- 1405
--- 把段内坐标搬进世界坐标：只加 originX，段内锚点一律不改。
-- 返回新对象，`rooms.ts` 里的常量保持可读的段内读数。
function ____exports.withOrigin(room) -- 1425
	local ox = room.originX -- 1426
	if ox == 0 then -- 1426
		return room.depth == nil and room or __TS__ObjectAssign( -- 1428
			{}, -- 1428
			room, -- 1428
			{ -- 1428
				solids = placeSolids(room), -- 1428
				stairs = placeStairs(room) -- 1428
			} -- 1428
		) -- 1428
	end -- 1428
	local function shift(x) -- 1430
		return x + ox -- 1430
	end -- 1430
	local ____room_key_16 = room.key -- 1432
	local ____room_name_17 = room.name -- 1433
	local ____room_caption_18 = room.caption -- 1434
	local ____shift_result_19 = shift(room.minX) -- 1436
	local ____shift_result_20 = shift(room.maxX) -- 1437
	local ____room_height_21 = room.height -- 1438
	local ____room_depth_22 = room.depth -- 1439
	local ____TS__ArrayMap_result_23 = __TS__ArrayMap( -- 1440
		room.floors, -- 1440
		function(____, f) return { -- 1440
			y = f.y, -- 1440
			x0 = shift(f.x0), -- 1440
			x1 = shift(f.x1) -- 1440
		} end -- 1440
	) -- 1440
	local ____placeSolids_result_24 = placeSolids(room) -- 1441
	local ____TS__ArrayMap_result_25 = __TS__ArrayMap( -- 1442
		room.zones, -- 1442
		function(____, z) return { -- 1442
			x0 = shift(z.x0), -- 1442
			x1 = shift(z.x1), -- 1442
			y = z.y, -- 1442
			h = z.h, -- 1442
			tint = z.tint, -- 1442
			label = z.label -- 1442
		} end -- 1442
	) -- 1442
	local ____TS__ObjectAssign_result_26 = __TS__ObjectAssign( -- 1443
		{}, -- 1443
		room.arch, -- 1443
		{ -- 1443
			x0 = shift(room.arch.x0), -- 1443
			x1 = shift(room.arch.x1) -- 1443
		} -- 1443
	) -- 1443
	local ____placeStairs_result_27 = placeStairs(room) -- 1444
	local ____TS__ObjectAssign_result_28 = __TS__ObjectAssign( -- 1445
		{}, -- 1445
		room.cart, -- 1446
		{ -- 1445
			startX = shift(room.cart.startX), -- 1447
			endX = shift(room.cart.endX) -- 1448
		} -- 1448
	) -- 1448
	local ____TS__ArrayMap_result_29 = __TS__ArrayMap( -- 1450
		room.spawns, -- 1450
		function(____, s) return __TS__ObjectAssign( -- 1450
			{}, -- 1450
			s, -- 1450
			{x = shift(s.x)} -- 1450
		) end -- 1450
	) -- 1450
	local ____TS__ArrayMap_result_30 = __TS__ArrayMap( -- 1451
		room.marks, -- 1451
		function(____, m) return { -- 1451
			x = shift(m.x), -- 1451
			y = m.y, -- 1451
			kind = m.kind, -- 1451
			label = m.label -- 1451
		} end -- 1451
	) -- 1451
	local ____TS__ArrayMap_result_31 = __TS__ArrayMap( -- 1452
		room.dims, -- 1452
		function(____, d) return { -- 1452
			x0 = shift(d.x0), -- 1452
			x1 = shift(d.x1), -- 1452
			text = d.text -- 1452
		} end -- 1452
	) -- 1452
	local ____temp_3 -- 1453
	if room.scavenger == nil then -- 1453
		____temp_3 = nil -- 1453
	else -- 1453
		____temp_3 = { -- 1453
			x0 = shift(room.scavenger.x0), -- 1454
			x1 = shift(room.scavenger.x1), -- 1454
			y = room.scavenger.y, -- 1454
			h = room.scavenger.h, -- 1454
			patrolSpeed = room.scavenger.patrolSpeed, -- 1455
			approachSpeed = room.scavenger.approachSpeed, -- 1455
			hearTicks = room.scavenger.hearTicks, -- 1456
			stallTicks = room.scavenger.stallTicks, -- 1456
			range = room.scavenger.range -- 1456
		} -- 1456
	end -- 1456
	local ____temp_4 -- 1458
	if room.bottle == nil then -- 1458
		____temp_4 = nil -- 1458
	else -- 1458
		____temp_4 = { -- 1458
			x = shift(room.bottle.x), -- 1458
			y = room.bottle.y -- 1458
		} -- 1458
	end -- 1458
	local ____temp_5 -- 1459
	if room.brickX == nil then -- 1459
		____temp_5 = nil -- 1459
	else -- 1459
		____temp_5 = shift(room.brickX) -- 1459
	end -- 1459
	local ____temp_6 -- 1460
	if room.basinX == nil then -- 1460
		____temp_6 = nil -- 1460
	else -- 1460
		____temp_6 = shift(room.basinX) -- 1460
	end -- 1460
	local ____temp_7 -- 1461
	if room.softX == nil then -- 1461
		____temp_7 = nil -- 1461
	else -- 1461
		____temp_7 = shift(room.softX) -- 1461
	end -- 1461
	local ____temp_8 -- 1462
	if room.passLine == nil then -- 1462
		____temp_8 = nil -- 1462
	else -- 1462
		____temp_8 = shift(room.passLine) -- 1462
	end -- 1462
	local ____temp_9 -- 1463
	if room.campaign == nil then -- 1463
		____temp_9 = nil -- 1463
	else -- 1463
		____temp_9 = __TS__ObjectAssign( -- 1463
			{}, -- 1463
			room.campaign, -- 1463
			{exitX = shift(room.campaign.exitX)} -- 1463
		) -- 1463
	end -- 1463
	local ____temp_10 -- 1464
	if room.pickups == nil then -- 1464
		____temp_10 = nil -- 1464
	else -- 1464
		____temp_10 = __TS__ArrayMap( -- 1464
			room.pickups, -- 1464
			function(____, p) return __TS__ObjectAssign( -- 1464
				{}, -- 1464
				p, -- 1464
				{x = shift(p.x)} -- 1464
			) end -- 1464
		) -- 1464
	end -- 1464
	local ____temp_15 -- 1465
	if room.companion == nil then -- 1465
		____temp_15 = nil -- 1465
	else -- 1465
		local ____room_companion_14 = room.companion -- 1466
		local ____temp_11 -- 1467
		if room.companion.waitX == nil then -- 1467
			____temp_11 = nil -- 1467
		else -- 1467
			____temp_11 = shift(room.companion.waitX) -- 1467
		end -- 1467
		local ____temp_12 -- 1468
		if room.companion.joinX == nil then -- 1468
			____temp_12 = nil -- 1468
		else -- 1468
			____temp_12 = shift(room.companion.joinX) -- 1468
		end -- 1468
		local ____temp_13 -- 1469
		if room.companion.groundBypass == nil then -- 1469
			____temp_13 = nil -- 1469
		else -- 1469
			____temp_13 = { -- 1469
				x0 = shift(room.companion.groundBypass.x0), -- 1470
				x1 = shift(room.companion.groundBypass.x1) -- 1470
			} -- 1470
		end -- 1470
		____temp_15 = __TS__ObjectAssign({}, ____room_companion_14, {waitX = ____temp_11, joinX = ____temp_12, groundBypass = ____temp_13}) -- 1465
	end -- 1465
	return { -- 1431
		key = ____room_key_16, -- 1432
		name = ____room_name_17, -- 1433
		caption = ____room_caption_18, -- 1434
		originX = 0, -- 1435
		minX = ____shift_result_19, -- 1436
		maxX = ____shift_result_20, -- 1437
		height = ____room_height_21, -- 1438
		depth = ____room_depth_22, -- 1439
		floors = ____TS__ArrayMap_result_23, -- 1440
		solids = ____placeSolids_result_24, -- 1441
		zones = ____TS__ArrayMap_result_25, -- 1442
		arch = ____TS__ObjectAssign_result_26, -- 1443
		stairs = ____placeStairs_result_27, -- 1444
		cart = ____TS__ObjectAssign_result_28, -- 1445
		spawns = ____TS__ArrayMap_result_29, -- 1450
		marks = ____TS__ArrayMap_result_30, -- 1451
		dims = ____TS__ArrayMap_result_31, -- 1452
		scavenger = ____temp_3, -- 1453
		bottle = ____temp_4, -- 1458
		brickX = ____temp_5, -- 1459
		basinX = ____temp_6, -- 1460
		softX = ____temp_7, -- 1461
		passLine = ____temp_8, -- 1462
		campaign = ____temp_9, -- 1463
		pickups = ____temp_10, -- 1464
		companion = ____temp_15, -- 1465
		story = shiftStory(room.story, ox) -- 1473
	} -- 1473
end -- 1425
return ____exports -- 1425