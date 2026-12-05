-- [ts]: objective_guide.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayUnshift = ____lualib.__TS__ArrayUnshift -- 1
local ____exports = {} -- 1
local ____depth = require("Script.watch.depth") -- 10
local inReachDepth = ____depth.inReachDepth -- 10
local LANE_DEPTH = ____depth.LANE_DEPTH -- 10
local ____rooms = require("Script.watch.rooms") -- 11
local CULVERT = ____rooms.CULVERT -- 11
local CART_REACH_HINT = 56 -- 67
local PROLOGUE_CABINET_LOCAL_X = 132 -- 68
local WORLD_UNITS_PER_STEP = 38 -- 69
--- 将世界距离换算为古风「约 N 步」（38 世界单位 ≈ 0.70 米 ≈ 一步）。
function ____exports.formatStepsDistance(worldDist) -- 72
	local steps = math.max( -- 73
		1, -- 73
		math.floor(worldDist / WORLD_UNITS_PER_STEP + 0.5) -- 73
	) -- 73
	return ("约 " .. tostring(steps)) .. " 步" -- 74
end -- 72
local function actorRoleOf(p) -- 77
	return p.childMode and "xiaoman" or "zhoushu" -- 78
end -- 77
local function findBoxById(p, id) -- 81
	local i = 0 -- 82
	do -- 82
		i = 0 -- 83
		while i < #p.boxes do -- 83
			local b = p.boxes[i + 1] -- 84
			if b.id == id then -- 84
				return { -- 86
					cx = (b.x0 + b.x1) * 0.5, -- 87
					y1 = b.y1, -- 88
					depth = b.depth ~= nil and (b.depth.min + b.depth.max) * 0.5 or 0, -- 89
					broken = b.broken == true, -- 90
					hidden = b.hidden == true -- 91
				} -- 91
			end -- 91
			i = i + 1 -- 83
		end -- 83
	end -- 83
	return nil -- 95
end -- 81
local function findNearestAliveEnemy(p, preferWarning) -- 98
	if preferWarning == nil then -- 98
		preferWarning = false -- 98
	end -- 98
	local bestWarn -- 99
	local bestWarnDist = 1000000000 -- 100
	local bestAny -- 101
	local bestAnyDist = 1000000000 -- 102
	local i = 0 -- 103
	do -- 103
		i = 0 -- 104
		while i < #p.enemies do -- 104
			do -- 104
				local e = p.enemies[i + 1] -- 105
				if not e.alive then -- 105
					goto __continue10 -- 106
				end -- 106
				local d = math.abs(e.x - p.player.x) -- 107
				local info = { -- 108
					x = e.x, -- 108
					y = e.y, -- 108
					h = e.h, -- 108
					depth = e.depth or 0, -- 108
					warn = e.warnT > 0 -- 108
				} -- 108
				if info.warn and d < bestWarnDist then -- 108
					bestWarnDist = d -- 110
					bestWarn = info -- 111
				end -- 111
				if d < bestAnyDist then -- 111
					bestAnyDist = d -- 114
					bestAny = info -- 115
				end -- 115
			end -- 115
			::__continue10:: -- 115
			i = i + 1 -- 104
		end -- 104
	end -- 104
	if preferWarning and bestWarn ~= nil then -- 104
		return bestWarn -- 119
	end -- 119
	return bestAny -- 121
end -- 98
local function countAliveEnemies(p) -- 124
	local n = 0 -- 125
	local i = 0 -- 126
	do -- 126
		i = 0 -- 127
		while i < #p.enemies do -- 127
			if p.enemies[i + 1].alive then -- 127
				n = n + 1 -- 128
			end -- 128
			i = i + 1 -- 127
		end -- 127
	end -- 127
	return n -- 130
end -- 124
local function makeFrozenCompanionWaypoint(p) -- 133
	return { -- 134
		id = "companion_frozen", -- 135
		label = "安抚小满", -- 136
		category = "defend", -- 137
		worldX = p.partner.x, -- 138
		worldY = p.partner.y + p.partner.h + 26, -- 139
		depth = p.partner.depth, -- 140
		primary = true, -- 141
		urgent = true, -- 142
		groundRingRadius = 28, -- 143
		groundY = p.partner.y, -- 144
		depthAlignTolerance = 24, -- 145
		promptYieldRadius = 68 -- 146
	} -- 146
end -- 133
local function makeLaggingCompanionWaypoint(p) -- 150
	if p.childMode or p.carryOn or not p.partner.alive then -- 150
		return nil -- 151
	end -- 151
	local dist = math.abs(p.player.x - p.partner.x) -- 152
	if dist < 220 then -- 152
		return nil -- 153
	end -- 153
	return { -- 154
		id = "companion_lag", -- 155
		label = "等待小满", -- 156
		category = "companion", -- 157
		worldX = p.partner.x, -- 158
		worldY = p.partner.y + p.partner.h + 24, -- 159
		depth = p.partner.depth, -- 160
		primary = false, -- 161
		depthAlignTolerance = 0, -- 162
		promptYieldRadius = 60 -- 163
	} -- 163
end -- 150
local function resolveGranaryHeadline(p, showKeys) -- 167
	local ____p_0 = p -- 168
	local player = ____p_0.player -- 168
	local room = ____p_0.room -- 168
	if p.cartDocked then -- 168
		if p.run.c2Latch then -- 168
			local ____opt_1 = room.campaign -- 168
			local exit = ____opt_1 and ____opt_1.exitX -- 171
			if exit ~= nil and player.x >= exit then -- 171
				return "在棚口等小满跟上" -- 172
			end -- 172
			return "带小满沿中道往右出棚赴城门" -- 173
		end -- 173
		return showKeys and "到轮窝右侧中道，靠近连杆按 [E] 抬起门闩" or "到轮窝右侧中道，靠近连杆抬闩" -- 175
	end -- 175
	if p.gripping then -- 175
		return showKeys and "按住 [D] 将红布板车推入右侧轮窝" or "往右把车推入轮窝" -- 177
	end -- 177
	if p:cartHandleInReach() then -- 177
		return showKeys and "按 [E] 握住车柄，再向右推车入窝" or "握住车柄，往右推车" -- 178
	end -- 178
	local ____opt_3 = room.companion -- 178
	local bypass = ____opt_3 and ____opt_3.groundBypass -- 180
	if bypass ~= nil and player.x - player.w / 2 < bypass.x1 then -- 180
		if player.x + player.w / 2 <= bypass.x0 then -- 180
			return "先绕到粮袋后方远道，再向右去推板车" -- 182
		end -- 182
		return "沿粮袋后方往右走，绕过矮台再回中道寻车柄" -- 183
	end -- 183
	local track = room.cart.depth or 0 -- 185
	if not inReachDepth(player.depth, track) then -- 185
		return player.depth > track and (showKeys and "按 [S] 回到中道，找红布车左侧车柄" or "往近处回到中道，找板车左侧的车柄") or (showKeys and "按 [W] 回到中道，找红布车左侧车柄" or "往远处回到中道，找板车左侧的车柄") -- 187
	end -- 187
	local handleX = p.cartAxle + room.cart.handleOffset -- 191
	if math.abs(player.x - handleX) <= CART_REACH_HINT then -- 191
		return "落到地面，靠近车柄" -- 192
	end -- 192
	return player.x < handleX and "向右走到红布车左侧车柄旁" or "向左回到红布车左侧车柄旁" -- 193
end -- 167
local function emptyGuide(p) -- 196
	return { -- 197
		actorRole = actorRoleOf(p), -- 198
		cue = "", -- 199
		headline = "", -- 200
		urgent = false, -- 201
		waypoints = {} -- 202
	} -- 202
end -- 196
--- 推导当前帧完整的目标卡与空间信标状态。
-- - `assistHintsEnabled === false`：仅在必须的机制落盘点保留极简无键帽提示，且 waypoints 为空（沉浸模式）；
-- - `assistHintsEnabled === true`：全 19 关 + 演练关 + 兼容房输出完整目标卡、阶段进度与视野内外信标。
function ____exports.resolveObjectiveGuide(p, assistHintsEnabled) -- 211
	local key = p.room.key -- 212
	local role = actorRoleOf(p) -- 213
	if key == "tutorial" then -- 213
		local snap = p.tutorialGuide -- 217
		if snap == nil or snap.completed then -- 217
			return emptyGuide(p) -- 219
		end -- 219
		return { -- 221
			actorRole = snap.actorRole, -- 222
			cue = snap.cue, -- 223
			headline = snap.headline, -- 224
			urgent = snap.urgent, -- 225
			stepProgress = {current = snap.stepCurrent, total = snap.stepTotal}, -- 226
			waypoints = assistHintsEnabled and snap.waypoints or ({}) -- 227
		} -- 227
	end -- 227
	if key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-hide" or p.phase == "prologue-give") then -- 227
		return emptyGuide(p) -- 233
	end -- 233
	if key == "gate" and (p.phase == "gate-count" or p.phase == "gate-farewell" or p.phase == "gate-hand") then -- 233
		return emptyGuide(p) -- 236
	end -- 236
	if key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") then -- 236
		return emptyGuide(p) -- 239
	end -- 239
	if key == "museum" and p.phase == "museum-knock" then -- 239
		return emptyGuide(p) -- 242
	end -- 242
	if not assistHintsEnabled then -- 242
		if key == "c2-granary" then -- 242
			return { -- 248
				actorRole = role, -- 248
				cue = "", -- 248
				headline = resolveGranaryHeadline(p, false), -- 248
				urgent = false, -- 248
				waypoints = {} -- 248
			} -- 248
		end -- 248
		if p.childMode and key == "outside" and p.checkpoint < p.room.arch.x1 then -- 248
			local headline = not p.cartDocked and "红布车右边伸着车柄，前面是个空车窝。" or (p.player.y > p.room.arch.y + 1 and "车轮落进窝里，左边的石阶通向拱下。" or "拱下的铁栓收起来了，伏低身子就能过去。") -- 251
			return { -- 254
				actorRole = role, -- 254
				cue = "", -- 254
				headline = headline, -- 254
				urgent = false, -- 254
				waypoints = {} -- 254
			} -- 254
		end -- 254
		if p.childMode and key == "tower" then -- 254
			if p.phase == "tower-wait" then -- 254
				return { -- 257
					actorRole = role, -- 257
					cue = "", -- 257
					headline = "木门里透出灯光，照旧轻敲两下。", -- 257
					urgent = false, -- 257
					waypoints = {} -- 257
				} -- 257
			end -- 257
			if p.phase == "tower-enter" then -- 257
				return { -- 258
					actorRole = role, -- 258
					cue = "", -- 258
					headline = "跨过门槛，走向值夜桌。", -- 258
					urgent = false, -- 258
					waypoints = {} -- 258
				} -- 258
			end -- 258
			if p.phase == "tower-desk" then -- 258
				return { -- 259
					actorRole = role, -- 259
					cue = "", -- 259
					headline = "将针套、指南针与纸条轻放案前。", -- 259
					urgent = false, -- 259
					waypoints = {} -- 259
				} -- 259
			end -- 259
		end -- 259
		return emptyGuide(p) -- 261
	end -- 261
	if not p.childMode and p.escort.state == "frozen" and key ~= "prologue" and key ~= "gate" then -- 261
		return { -- 266
			actorRole = "zhoushu", -- 267
			cue = "危", -- 268
			headline = "小满受惊停步 —— 走近按 [E] 轻敲两下安抚她", -- 269
			urgent = true, -- 270
			waypoints = {makeFrozenCompanionWaypoint(p)} -- 271
		} -- 271
	end -- 271
	if key == "prologue" then -- 271
		if p.phase == "prologue-escape" then -- 271
			local cabX = p.ox + PROLOGUE_CABINET_LOCAL_X -- 278
			return { -- 279
				actorRole = "xiaoman", -- 280
				cue = "危", -- 281
				headline = "快向右奔跑躲进倒柜后方！", -- 282
				urgent = true, -- 283
				stepProgress = {current = 1, total = 3}, -- 284
				waypoints = {{ -- 285
					id = "prologue_cabinet", -- 286
					label = "倒柜躲避", -- 287
					category = "defend", -- 288
					worldX = cabX + 16, -- 289
					worldY = 42, -- 290
					depth = 0, -- 291
					primary = true, -- 292
					urgent = true, -- 293
					groundRingRadius = 34, -- 294
					groundY = 0, -- 295
					depthAlignTolerance = 0, -- 296
					promptYieldRadius = 40 -- 297
				}} -- 297
			} -- 297
		end -- 297
		local wellUnlocked = p.run.archive.childCleared and p.run.archive.soldierCleared and not p.run.archive.museumSeen -- 301
		if p.phase == "prologue-wait" then -- 301
			local wps = {{ -- 303
				id = "prologue_give", -- 304
				label = "倒柜后小满", -- 305
				category = "interact", -- 306
				worldX = p.partner.x, -- 307
				worldY = p.partner.y + p.partner.h + 24, -- 308
				depth = p.partner.depth, -- 309
				primary = true, -- 310
				depthAlignTolerance = 24, -- 311
				promptYieldRadius = 56 -- 312
			}} -- 312
			if wellUnlocked then -- 312
				wps[#wps + 1] = { -- 315
					id = "prologue_well", -- 316
					label = "后院旧井", -- 317
					category = "interact", -- 318
					worldX = p.ox + 413, -- 319
					worldY = 36, -- 320
					depth = 0, -- 321
					primary = false, -- 322
					groundRingRadius = 28, -- 323
					promptYieldRadius = 62 -- 324
				} -- 324
			end -- 324
			return { -- 327
				actorRole = "zhoushu", -- 328
				cue = "行", -- 329
				headline = "按 [W/S] 绕过倒柜走近小满，按 [E] 递出指南针", -- 330
				urgent = false, -- 331
				stepProgress = {current = 2, total = 3}, -- 332
				waypoints = wps -- 333
			} -- 333
		end -- 333
		local wps = {{ -- 336
			id = "prologue_exit", -- 337
			label = "院门出口", -- 338
			category = "move", -- 339
			worldX = p.ox + 660, -- 340
			worldY = 74, -- 341
			depth = 0, -- 342
			primary = true, -- 343
			depthAlignTolerance = 0, -- 344
			promptYieldRadius = 56 -- 345
		}} -- 345
		if wellUnlocked then -- 345
			wps[#wps + 1] = { -- 348
				id = "prologue_well", -- 349
				label = "后院旧井", -- 350
				category = "interact", -- 351
				worldX = p.ox + 413, -- 352
				worldY = 36, -- 353
				depth = 0, -- 354
				primary = false, -- 355
				groundRingRadius = 28, -- 356
				promptYieldRadius = 62 -- 357
			} -- 357
		end -- 357
		return { -- 360
			actorRole = "zhoushu", -- 361
			cue = "行", -- 362
			headline = "带小满向右穿过院门柱，前往城中街道", -- 363
			urgent = false, -- 364
			stepProgress = {current = 3, total = 3}, -- 365
			waypoints = wps -- 366
		} -- 366
	end -- 366
	if key == "street" then -- 366
		local enemy = findNearestAliveEnemy(p, true) -- 372
		if enemy ~= nil then -- 372
			return { -- 374
				actorRole = "zhoushu", -- 375
				cue = enemy.warn and "警" or "战", -- 376
				headline = enemy.warn and "倭寇举铳 —— 贴柜台按住 [SHIFT] 挡弹或先手击倒" or "左键瞄射街心敌兵，[W/S] 切换前后车道借掩体推进", -- 377
				urgent = enemy.warn, -- 380
				stepProgress = {current = 1, total = 2}, -- 381
				waypoints = {{ -- 382
					id = "street_enemy", -- 383
					label = enemy.warn and "举铳敌兵" or "街心敌兵", -- 384
					category = "combat", -- 385
					worldX = enemy.x, -- 386
					worldY = enemy.y + enemy.h + 22, -- 387
					depth = enemy.depth, -- 388
					primary = true, -- 389
					urgent = enemy.warn, -- 390
					depthAlignTolerance = 0, -- 391
					promptYieldRadius = 0 -- 392
				}} -- 392
			} -- 392
		end -- 392
		local wps = {{ -- 396
			id = "street_exit", -- 397
			label = "检查站入口", -- 398
			category = "move", -- 399
			worldX = p.ox + 900, -- 400
			worldY = 76, -- 401
			depth = 0, -- 402
			primary = true, -- 403
			depthAlignTolerance = 0 -- 404
		}} -- 404
		local lag = makeLaggingCompanionWaypoint(p) -- 406
		if lag ~= nil then -- 406
			wps[#wps + 1] = lag -- 407
		end -- 407
		return { -- 408
			actorRole = "zhoushu", -- 409
			cue = "行", -- 410
			headline = "带小满从右侧门洞前往检查站", -- 411
			urgent = false, -- 412
			stepProgress = {current = 2, total = 2}, -- 413
			waypoints = wps -- 414
		} -- 414
	end -- 414
	if key == "checkpoint" then -- 414
		if not p.cartDocked then -- 414
			local handleX = p.cartAxle + p.room.cart.handleOffset -- 420
			local trackDepth = p.room.cart.depth or 0 -- 421
			if p.gripping then -- 421
				return { -- 423
					actorRole = "zhoushu", -- 424
					cue = "机", -- 425
					headline = "持续按住 [E]+[D] 将红布板车推入右侧装卸窝", -- 426
					urgent = false, -- 427
					stepProgress = {current = 1, total = 2}, -- 428
					waypoints = {{ -- 429
						id = "cp_dock", -- 430
						label = "装卸轮窝", -- 431
						category = "interact", -- 432
						worldX = p.room.cart.endX, -- 433
						worldY = p.room.cart.baseY + 28, -- 434
						depth = trackDepth, -- 435
						primary = true, -- 436
						groundRingRadius = 34, -- 437
						groundY = p.room.cart.baseY, -- 438
						depthAlignTolerance = 0, -- 439
						promptYieldRadius = 0 -- 440
					}} -- 440
				} -- 440
			end -- 440
			return { -- 444
				actorRole = "zhoushu", -- 445
				cue = "机", -- 446
				headline = "走到红布板车左柄处，按住 [E]+[D] 推入装卸窝", -- 447
				urgent = false, -- 448
				stepProgress = {current = 1, total = 2}, -- 449
				waypoints = {{ -- 450
					id = "cp_cart", -- 451
					label = "红布车左柄", -- 452
					category = "interact", -- 453
					worldX = handleX, -- 454
					worldY = p.room.cart.baseY + p.room.cart.bodyH + 26, -- 455
					depth = trackDepth, -- 456
					primary = true, -- 457
					depthAlignTolerance = 24, -- 458
					promptYieldRadius = 68 -- 459
				}} -- 459
			} -- 459
		end -- 459
		local wps = {{ -- 463
			id = "cp_exit", -- 464
			label = "检查站出口", -- 465
			category = "move", -- 466
			worldX = p.ox + 860, -- 467
			worldY = 74, -- 468
			depth = 0, -- 469
			primary = true, -- 470
			depthAlignTolerance = 0 -- 471
		}} -- 471
		local lag = makeLaggingCompanionWaypoint(p) -- 473
		if lag ~= nil then -- 473
			wps[#wps + 1] = lag -- 474
		end -- 474
		return { -- 475
			actorRole = "zhoushu", -- 476
			cue = "行", -- 477
			headline = "车轮落窝，带小满向右离开检查站", -- 478
			urgent = false, -- 479
			stepProgress = {current = 2, total = 2}, -- 480
			waypoints = wps -- 481
		} -- 481
	end -- 481
	if key == "s1-crossroad" then -- 481
		local ____opt_5 = p.room.campaign -- 481
		local exitX = ____opt_5 and ____opt_5.exitX or p.ox + 1500 -- 487
		local enemy = findNearestAliveEnemy(p, true) -- 488
		if enemy ~= nil and p.player.x < exitX - 240 then -- 488
			return { -- 490
				actorRole = "zhoushu", -- 491
				cue = enemy.warn and "警" or "战", -- 492
				headline = enemy.warn and "敌兵举铳预警 —— 贴掩体按住 [SHIFT] 挡弹，或先手射击击倒" or "借柜台与前后车道推进，瞄准清除前方街角敌兵", -- 493
				urgent = enemy.warn, -- 496
				stepProgress = {current = 1, total = 2}, -- 497
				waypoints = {{ -- 498
					id = "s1_enemy", -- 499
					label = enemy.warn and "举铳敌兵" or "街角敌兵", -- 500
					category = "combat", -- 501
					worldX = enemy.x, -- 502
					worldY = enemy.y + enemy.h + 22, -- 503
					depth = enemy.depth, -- 504
					primary = true, -- 505
					urgent = enemy.warn, -- 506
					depthAlignTolerance = 0, -- 507
					promptYieldRadius = 0 -- 508
				}} -- 508
			} -- 508
		end -- 508
		local wps = {{ -- 512
			id = "s1_exit", -- 513
			label = "街尾门柱", -- 514
			category = "move", -- 515
			worldX = exitX, -- 516
			worldY = 78, -- 517
			depth = 0, -- 518
			primary = true, -- 519
			depthAlignTolerance = 0 -- 520
		}} -- 520
		local lag = makeLaggingCompanionWaypoint(p) -- 522
		if lag ~= nil then -- 522
			wps[#wps + 1] = lag -- 523
		end -- 523
		return { -- 524
			actorRole = "zhoushu", -- 525
			cue = "行", -- 526
			headline = "街道已通，带小满向右穿过街尾门柱前往布行", -- 527
			urgent = false, -- 528
			stepProgress = {current = 2, total = 2}, -- 529
			waypoints = wps -- 530
		} -- 530
	end -- 530
	if key == "s2-drygoods" then -- 530
		local ____opt_7 = p.room.campaign -- 530
		local exitX = ____opt_7 and ____opt_7.exitX or p.ox + 1740 -- 536
		local ____opt_9 = p.run.props.s2_board -- 536
		local boardOpened = (____opt_9 and ____opt_9.broken) == true -- 537
		local boardBox = findBoxById(p, "s2_board") -- 538
		local isDrygoods = p.run.route == "drygoods" or not boardOpened and p.player.depth >= 12 and p.player.x < (boardBox and boardBox.cx or p.ox + 720) -- 539
		if not boardOpened and isDrygoods and boardBox ~= nil then -- 539
			return { -- 542
				actorRole = "zhoushu", -- 543
				cue = "机", -- 544
				headline = "沿远道绕至布行窗板背后，按 [E] 放下窗板接应小满", -- 545
				urgent = false, -- 546
				stepProgress = {current = 1, total = 2}, -- 547
				waypoints = {{ -- 548
					id = "s2_board", -- 549
					label = "布行窗板", -- 550
					category = "interact", -- 551
					worldX = boardBox.cx, -- 552
					worldY = boardBox.y1 + 16, -- 553
					depth = boardBox.depth, -- 554
					primary = true, -- 555
					depthAlignTolerance = 22, -- 556
					promptYieldRadius = 58 -- 557
				}} -- 557
			} -- 557
		end -- 557
		local enemy = findNearestAliveEnemy(p, true) -- 562
		if enemy ~= nil and p.player.x < exitX - 240 then -- 562
			local wps = {{ -- 564
				id = "s2_enemy", -- 565
				label = enemy.warn and "举铳敌兵" or "装卸面敌兵", -- 566
				category = "combat", -- 567
				worldX = enemy.x, -- 568
				worldY = enemy.y + enemy.h + 22, -- 569
				depth = enemy.depth, -- 570
				primary = true, -- 571
				urgent = enemy.warn, -- 572
				depthAlignTolerance = 0, -- 573
				promptYieldRadius = 0 -- 574
			}} -- 574
			if not boardOpened and boardBox ~= nil and p.player.x < boardBox.cx + 120 then -- 574
				wps[#wps + 1] = { -- 577
					id = "s2_board_opt", -- 578
					label = "远道窗板", -- 579
					category = "interact", -- 580
					worldX = boardBox.cx, -- 581
					worldY = boardBox.y1 + 16, -- 582
					depth = boardBox.depth, -- 583
					primary = false, -- 584
					depthAlignTolerance = 22, -- 585
					promptYieldRadius = 58 -- 586
				} -- 586
			end -- 586
			return { -- 589
				actorRole = "zhoushu", -- 590
				cue = enemy.warn and "警" or "战", -- 591
				headline = enemy.warn and "敌兵举铳 —— 贴石柱或摊挡按住 [SHIFT] 挡弹，或先手反击" or "突破装卸面敌兵（也可走远道放窗板掩护），向牌楼推进", -- 592
				urgent = enemy.warn, -- 595
				stepProgress = {current = boardOpened and 2 or 1, total = 2}, -- 596
				waypoints = wps -- 597
			} -- 597
		end -- 597
		local wps = {{ -- 601
			id = "s2_exit", -- 602
			label = "牌楼出口", -- 603
			category = "move", -- 604
			worldX = exitX, -- 605
			worldY = 82, -- 606
			depth = 0, -- 607
			primary = true, -- 608
			depthAlignTolerance = 0 -- 609
		}} -- 609
		local lag = makeLaggingCompanionWaypoint(p) -- 611
		if lag ~= nil then -- 611
			wps[#wps + 1] = lag -- 612
		end -- 612
		return { -- 613
			actorRole = "zhoushu", -- 614
			cue = "行", -- 615
			headline = "带小满向右穿过右侧牌楼，进入后巷", -- 616
			urgent = false, -- 617
			stepProgress = {current = 2, total = 2}, -- 618
			waypoints = wps -- 619
		} -- 619
	end -- 619
	if key == "s3-archway" then -- 619
		local ____opt_13 = p.room.campaign -- 619
		local exitX = ____opt_13 and ____opt_13.exitX or p.ox + 1320 -- 625
		local enemy = findNearestAliveEnemy(p, true) -- 626
		if enemy ~= nil and p.player.x < exitX - 200 then -- 626
			return { -- 628
				actorRole = "zhoushu", -- 629
				cue = enemy.warn and "警" or "战", -- 630
				headline = enemy.warn and "高处火器手举铳 —— 贴粮袋按住 [SHIFT] 挡弹或反击" or "借粮袋与装卸坡清除后巷敌兵，前往候检门", -- 631
				urgent = enemy.warn, -- 634
				stepProgress = {current = 1, total = 2}, -- 635
				waypoints = {{ -- 636
					id = "s3_enemy", -- 637
					label = enemy.warn and "举铳敌兵" or "后巷敌兵", -- 638
					category = "combat", -- 639
					worldX = enemy.x, -- 640
					worldY = enemy.y + enemy.h + 22, -- 641
					depth = enemy.depth, -- 642
					primary = true, -- 643
					urgent = enemy.warn, -- 644
					depthAlignTolerance = 0, -- 645
					promptYieldRadius = 0 -- 646
				}} -- 646
			} -- 646
		end -- 646
		local wps = {{ -- 650
			id = "s3_exit", -- 651
			label = "候检门出口", -- 652
			category = "move", -- 653
			worldX = exitX, -- 654
			worldY = 82, -- 655
			depth = 0, -- 656
			primary = true, -- 657
			depthAlignTolerance = 0 -- 658
		}} -- 658
		local lag = makeLaggingCompanionWaypoint(p) -- 660
		if lag ~= nil then -- 660
			wps[#wps + 1] = lag -- 661
		end -- 661
		return { -- 662
			actorRole = "zhoushu", -- 663
			cue = "行", -- 664
			headline = "与小满汇合，向右穿过候检门进入候检院", -- 665
			urgent = false, -- 666
			stepProgress = {current = 2, total = 2}, -- 667
			waypoints = wps -- 668
		} -- 668
	end -- 668
	if key == "c1-yard" then -- 668
		local ____opt_15 = p.room.campaign -- 668
		local exitX = ____opt_15 and ____opt_15.exitX or p.ox + 1860 -- 674
		if not p.run.c1Latch then -- 674
			local latchBox = findBoxById(p, "c1_latch") -- 676
			local lx = latchBox and latchBox.cx or p.ox + 1770 -- 677
			local ly = (latchBox and latchBox.y1 or 64) + 16 -- 678
			local lDepth = latchBox and latchBox.depth or LANE_DEPTH.upper -- 679
			local enemy = findNearestAliveEnemy(p, true) -- 680
			local wps = {{ -- 681
				id = "c1_latch", -- 682
				label = "门背横闩", -- 683
				category = "interact", -- 684
				worldX = lx, -- 685
				worldY = ly, -- 686
				depth = lDepth, -- 687
				primary = true, -- 688
				depthAlignTolerance = 22, -- 689
				promptYieldRadius = 64 -- 690
			}} -- 690
			if enemy ~= nil and math.abs(enemy.x - p.player.x) < 340 then -- 690
				wps[#wps + 1] = { -- 693
					id = "c1_enemy", -- 694
					label = enemy.warn and "举铳敌兵" or "截断敌兵", -- 695
					category = "combat", -- 696
					worldX = enemy.x, -- 697
					worldY = enemy.y + enemy.h + 20, -- 698
					depth = enemy.depth, -- 699
					primary = false, -- 700
					urgent = enemy.warn, -- 701
					depthAlignTolerance = 0, -- 702
					promptYieldRadius = 0 -- 703
				} -- 703
			end -- 703
			local nearDoor = math.abs(p.player.x - lx) < 220 -- 706
			return { -- 707
				actorRole = "zhoushu", -- 708
				cue = enemy and enemy.warn and "警" or "机", -- 709
				headline = enemy and enemy.warn and "敌兵举铳 —— 贴查验台按住 [SHIFT] 挡弹或击倒，再去远道抬闩" or (nearDoor and "绕到侧门远道背面，按 [E] 抬起门背横闩" or "穿过队栏与查验台，去最右侧远道侧门背面按 [E] 抬起横闩"), -- 710
				urgent = (enemy and enemy.warn) == true, -- 715
				stepProgress = {current = 1, total = 2}, -- 716
				waypoints = wps -- 717
			} -- 717
		end -- 717
		local wps = {{ -- 720
			id = "c1_exit", -- 721
			label = "军粮棚入口", -- 722
			category = "move", -- 723
			worldX = exitX, -- 724
			worldY = 82, -- 725
			depth = 0, -- 726
			primary = true, -- 727
			depthAlignTolerance = 0 -- 728
		}} -- 728
		local lag = makeLaggingCompanionWaypoint(p) -- 730
		if lag ~= nil then -- 730
			wps[#wps + 1] = lag -- 731
		end -- 731
		return { -- 732
			actorRole = "zhoushu", -- 733
			cue = "行", -- 734
			headline = "侧门已开，带小满向右穿过门洞进入军粮棚", -- 735
			urgent = false, -- 736
			stepProgress = {current = 2, total = 2}, -- 737
			waypoints = wps -- 738
		} -- 738
	end -- 738
	if key == "c2-granary" then -- 738
		local ____opt_29 = p.room.campaign -- 738
		local exitX = ____opt_29 and ____opt_29.exitX or p.ox + 1700 -- 744
		local headline = resolveGranaryHeadline(p, true) -- 745
		if not p.cartDocked then -- 745
			local handleX = p.cartAxle + p.room.cart.handleOffset -- 747
			local trackDepth = p.room.cart.depth or 0 -- 748
			local wps = {} -- 749
			if p.gripping then -- 749
				wps[#wps + 1] = { -- 751
					id = "c2_dock", -- 752
					label = "板车轮窝", -- 753
					category = "interact", -- 754
					worldX = p.room.cart.endX, -- 755
					worldY = p.room.cart.baseY + 28, -- 756
					depth = trackDepth, -- 757
					primary = true, -- 758
					groundRingRadius = 34, -- 759
					groundY = p.room.cart.baseY, -- 760
					depthAlignTolerance = 0, -- 761
					promptYieldRadius = 0 -- 762
				} -- 762
			else -- 762
				wps[#wps + 1] = { -- 765
					id = "c2_cart_handle", -- 766
					label = "红布车左柄", -- 767
					category = "interact", -- 768
					worldX = handleX, -- 769
					worldY = p.room.cart.baseY + p.room.cart.bodyH + 28, -- 770
					depth = trackDepth, -- 771
					primary = true, -- 772
					depthAlignTolerance = 22, -- 773
					promptYieldRadius = 68 -- 774
				} -- 774
				local ____opt_31 = p.run.props.c2_curtain -- 774
				local curtainDone = (____opt_31 and ____opt_31.revealed) == true -- 776
				local postBox = findBoxById(p, "c2_post") -- 777
				if not curtainDone and postBox ~= nil and p.player.x > p.ox + 860 then -- 777
					wps[#wps + 1] = { -- 779
						id = "c2_curtain_post", -- 780
						label = "远柱放帘", -- 781
						category = "interact", -- 782
						worldX = postBox.cx, -- 783
						worldY = 84, -- 784
						depth = postBox.depth, -- 785
						primary = false, -- 786
						depthAlignTolerance = 22, -- 787
						promptYieldRadius = 58 -- 788
					} -- 788
				end -- 788
			end -- 788
			return { -- 792
				actorRole = "zhoushu", -- 793
				cue = "机", -- 794
				headline = headline, -- 795
				urgent = false, -- 796
				stepProgress = {current = 1, total = 3}, -- 797
				waypoints = wps -- 798
			} -- 798
		end -- 798
		if not p.run.c2Latch then -- 798
			local latchBox = findBoxById(p, "c2_latch") -- 802
			return { -- 803
				actorRole = "zhoushu", -- 804
				cue = "机", -- 805
				headline = headline, -- 806
				urgent = false, -- 807
				stepProgress = {current = 2, total = 3}, -- 808
				waypoints = {{ -- 809
					id = "c2_latch", -- 810
					label = "连杆门闩", -- 811
					category = "interact", -- 812
					worldX = latchBox and latchBox.cx or p.ox + 1575, -- 813
					worldY = (latchBox and latchBox.y1 or 64) + 18, -- 814
					depth = latchBox and latchBox.depth or 0, -- 815
					primary = true, -- 816
					depthAlignTolerance = 22, -- 817
					promptYieldRadius = 58 -- 818
				}} -- 818
			} -- 818
		end -- 818
		local wps = {{ -- 822
			id = "c2_exit", -- 823
			label = "棚尾城门", -- 824
			category = "move", -- 825
			worldX = exitX, -- 826
			worldY = 82, -- 827
			depth = 0, -- 828
			primary = true, -- 829
			depthAlignTolerance = 0 -- 830
		}} -- 830
		local lag = makeLaggingCompanionWaypoint(p) -- 832
		if lag ~= nil then -- 832
			wps[#wps + 1] = lag -- 833
		end -- 833
		return { -- 834
			actorRole = "zhoushu", -- 835
			cue = "行", -- 836
			headline = headline, -- 837
			urgent = false, -- 838
			stepProgress = {current = 3, total = 3}, -- 839
			waypoints = wps -- 840
		} -- 840
	end -- 840
	if key == "gate" then -- 840
		local ____opt_39 = p.room.story -- 840
		local g = ____opt_39 and ____opt_39.gate -- 846
		local winchX = g and g.winchX or p.ox + 118 -- 847
		local doorX = g and g.doorX or p.ox + 860 -- 848
		local exitX = g and g.exitX or p.ox + 990 -- 849
		if p.phase == "gate-idle" then -- 849
			local partnerReady = p:isGatePartnerReady() -- 851
			local nearWinch = p:isNearGateWinchZone() -- 852
			local atWinch = p:isAtGateWinch() -- 853
			local needReturn = not p.gateNeedConfirm and partnerReady and not atWinch -- 854
			local urgent = p.gateNeedConfirm or needReturn -- 855
			local headline = p.gateNeedConfirm and (nearWinch and "按 [E] 确认重新开启 45 秒守门" or "回到左侧绞盘处按 [E] 重新开启 45 秒守门") or (needReturn and "小满已到门洞 —— 速回左侧绞盘中道（或近处按 [E]）开启守点" or "守在左侧绞盘，待小满至右侧门洞即开启 45 秒守点") -- 856
			return { -- 861
				actorRole = "zhoushu", -- 862
				cue = p.gateNeedConfirm and "警" or "守", -- 863
				headline = headline, -- 864
				urgent = urgent, -- 865
				stepProgress = {current = 1, total = 3}, -- 866
				waypoints = {{ -- 867
					id = "gate_winch", -- 868
					label = needReturn and "速回绞盘" or "绞盘就位", -- 869
					category = "defend", -- 870
					worldX = winchX, -- 871
					worldY = 66, -- 872
					depth = 0, -- 873
					primary = true, -- 874
					urgent = urgent, -- 875
					groundRingRadius = 34, -- 876
					groundY = 0, -- 877
					depthAlignTolerance = 24, -- 878
					promptYieldRadius = 56 -- 879
				}} -- 879
			} -- 879
		end -- 879
		if p.phase == "gate-hold" then -- 879
			local enemy = findNearestAliveEnemy(p, true) -- 884
			local hasAlive = enemy ~= nil -- 885
			local threatened = enemy ~= nil and enemy.warn -- 886
			local wrongSide = p.coverHug and hasAlive and not p.coverBlocking -- 887
			local wps = {} -- 888
			if enemy ~= nil then -- 888
				wps[#wps + 1] = { -- 890
					id = "gate_enemy", -- 891
					label = threatened and "举铳来敌" or "来犯敌兵", -- 892
					category = "combat", -- 893
					worldX = enemy.x, -- 894
					worldY = enemy.y + enemy.h + 22, -- 895
					depth = enemy.depth, -- 896
					primary = true, -- 897
					urgent = threatened, -- 898
					depthAlignTolerance = 0, -- 899
					promptYieldRadius = 0 -- 900
				} -- 900
			end -- 900
			if wrongSide or not p.coverHug then -- 900
				wps[#wps + 1] = { -- 904
					id = "gate_barricade", -- 905
					label = "街垒左侧掩体", -- 906
					category = "defend", -- 907
					worldX = p.ox + 504, -- 908
					worldY = 52, -- 909
					depth = 0, -- 910
					primary = enemy == nil, -- 911
					urgent = wrongSide, -- 912
					groundRingRadius = 30, -- 913
					groundY = 0, -- 914
					depthAlignTolerance = 0, -- 915
					promptYieldRadius = 68 -- 916
				} -- 916
			end -- 916
			local headline = threatened and "倭寇举铳 —— 贴街垒按住 [SHIFT] 挡弹或先手击倒！" or (wrongSide and "背向来敌无法挡弹 —— 换到街垒左侧贴靠挡弹！" or "贴街垒按住 [SHIFT] 挡弹并瞄射守满 45 秒（血量决定分岔）") -- 919
			return { -- 924
				actorRole = "zhoushu", -- 925
				cue = (threatened or wrongSide) and "警" or "守", -- 926
				headline = headline, -- 927
				urgent = threatened or wrongSide, -- 928
				stepProgress = {current = 2, total = 3}, -- 929
				waypoints = wps -- 930
			} -- 930
		end -- 930
		if p.phase == "gate-send" then -- 930
			return { -- 934
				actorRole = "zhoushu", -- 935
				cue = "行", -- 936
				headline = "守满了！快走到右侧城门洞按 [E] 送小满出城", -- 937
				urgent = true, -- 938
				stepProgress = {current = 3, total = 3}, -- 939
				waypoints = {{ -- 940
					id = "gate_door", -- 941
					label = "城门洞送别", -- 942
					category = "interact", -- 943
					worldX = doorX, -- 944
					worldY = 94, -- 945
					depth = 0, -- 946
					primary = true, -- 947
					urgent = true, -- 948
					groundRingRadius = 36, -- 949
					groundY = 0, -- 950
					depthAlignTolerance = 24, -- 951
					promptYieldRadius = 64 -- 952
				}} -- 952
			} -- 952
		end -- 952
		if p.phase == "gate-wait" then -- 952
			return { -- 957
				actorRole = "xiaoman", -- 958
				cue = "牵", -- 959
				headline = "门后传来两下轻叩 —— 持续按住 [E] 伸手牵起周戍（勿松手）", -- 960
				urgent = true, -- 961
				waypoints = {{ -- 962
					id = "gate_hand", -- 963
					label = "伸手牵起", -- 964
					category = "interact", -- 965
					worldX = doorX + 30, -- 966
					worldY = 84, -- 967
					depth = 0, -- 968
					primary = true, -- 969
					urgent = true, -- 970
					depthAlignTolerance = 0, -- 971
					promptYieldRadius = 80 -- 972
				}} -- 972
			} -- 972
		end -- 972
		return { -- 976
			actorRole = role, -- 977
			cue = "行", -- 978
			headline = "沿门外小道向右走出城门", -- 979
			urgent = false, -- 980
			waypoints = {{ -- 981
				id = "gate_exit", -- 982
				label = "门外小道", -- 983
				category = "move", -- 984
				worldX = exitX, -- 985
				worldY = 74, -- 986
				depth = 0, -- 987
				primary = true, -- 988
				depthAlignTolerance = 0 -- 989
			}} -- 989
		} -- 989
	end -- 989
	if key == "gatepath" then -- 989
		local ____opt_47 = p.room.story -- 989
		local gp = ____opt_47 and ____opt_47.gatepath -- 996
		local carryX = gp and gp.carryX or p.ox + 840 -- 997
		local exitX = gp and gp.exitX or p.ox + 980 -- 998
		if not p.carryOn then -- 998
			return { -- 1000
				actorRole = "zhoushu", -- 1001
				cue = "行", -- 1002
				headline = "牵起小满沿巷路向右，走到高石阶前背起她", -- 1003
				urgent = false, -- 1004
				stepProgress = {current = 1, total = 2}, -- 1005
				waypoints = {{ -- 1006
					id = "gp_carry", -- 1007
					label = "高石阶前", -- 1008
					category = "move", -- 1009
					worldX = carryX, -- 1010
					worldY = 56, -- 1011
					depth = 0, -- 1012
					primary = true, -- 1013
					groundRingRadius = 32, -- 1014
					depthAlignTolerance = 0 -- 1015
				}} -- 1015
			} -- 1015
		end -- 1015
		return { -- 1019
			actorRole = "zhoushu", -- 1020
			cue = "行", -- 1021
			headline = "背起小满踏上高石阶，从平台尽头启程护送", -- 1022
			urgent = false, -- 1023
			stepProgress = {current = 2, total = 2}, -- 1024
			waypoints = {{ -- 1025
				id = "gp_exit", -- 1026
				label = "山路入口", -- 1027
				category = "move", -- 1028
				worldX = exitX, -- 1029
				worldY = 94, -- 1030
				depth = 0, -- 1031
				primary = true, -- 1032
				depthAlignTolerance = 0 -- 1033
			}} -- 1033
		} -- 1033
	end -- 1033
	if key == "escort1" or key == "escort2" or key == "escort3" or key == "escort4" or key == "escort5" then -- 1033
		local ____opt_53 = p.room.campaign -- 1033
		local exitX = ____opt_53 and ____opt_53.exitX or p.room.maxX - 100 -- 1040
		if key == "escort3" then -- 1040
			local crafted = p.craftBench.firstCraftDone -- 1044
			local benchBox = findBoxById(p, "e3_bench") -- 1045
			local benchX = benchBox and benchBox.cx or p.ox + 620 -- 1046
			local benchDepth = benchBox and benchBox.depth or 16 -- 1047
			if not crafted then -- 1047
				return { -- 1049
					actorRole = "zhoushu", -- 1050
					cue = "机", -- 1051
					headline = p:inCraftBenchReach() and "按 [E] 打开安全工台，使用筹码改制专属火铳" or "走到山腰安全工台旁按 [E] 改制武器", -- 1052
					urgent = false, -- 1055
					stepProgress = {current = 1, total = 2}, -- 1056
					waypoints = {{ -- 1057
						id = "e3_bench", -- 1058
						label = "安全工台", -- 1059
						category = "interact", -- 1060
						worldX = benchX, -- 1061
						worldY = 66, -- 1062
						depth = benchDepth, -- 1063
						primary = true, -- 1064
						groundRingRadius = 36, -- 1065
						groundY = 0, -- 1066
						depthAlignTolerance = 0, -- 1067
						promptYieldRadius = 72 -- 1068
					}} -- 1068
				} -- 1068
			end -- 1068
			local wps = {{ -- 1072
				id = "e3_exit", -- 1073
				label = "出站门柱", -- 1074
				category = "move", -- 1075
				worldX = exitX, -- 1076
				worldY = 82, -- 1077
				depth = 0, -- 1078
				primary = true, -- 1079
				depthAlignTolerance = 0 -- 1080
			}} -- 1080
			local target = findNearestAliveEnemy(p, false) -- 1082
			if target ~= nil then -- 1082
				wps[#wps + 1] = { -- 1084
					id = "e3_target", -- 1085
					label = "试射木靶", -- 1086
					category = "combat", -- 1087
					worldX = target.x, -- 1088
					worldY = target.y + target.h + 18, -- 1089
					depth = target.depth, -- 1090
					primary = false, -- 1091
					depthAlignTolerance = 0 -- 1092
				} -- 1092
			end -- 1092
			return { -- 1095
				actorRole = "zhoushu", -- 1096
				cue = "行", -- 1097
				headline = "改制完成！可对右侧木靶试射新枪，随后向右出站再背小满", -- 1098
				urgent = false, -- 1099
				stepProgress = {current = 2, total = 2}, -- 1100
				waypoints = wps -- 1101
			} -- 1101
		end -- 1101
		local enemy = findNearestAliveEnemy(p, true) -- 1106
		local aliveCount = countAliveEnemies(p) -- 1107
		local wps = {} -- 1108
		if key == "escort2" and #p.pickups > 0 then -- 1108
			local bestPk = p.pickups[1] -- 1112
			local bestD = 1000000000 -- 1113
			local pi = 0 -- 1114
			do -- 1114
				pi = 0 -- 1115
				while pi < #p.pickups do -- 1115
					do -- 1115
						local pk = p.pickups[pi + 1] -- 1116
						if pk.kind ~= "wood" and pk.kind ~= "bell" then -- 1116
							goto __continue98 -- 1117
						end -- 1117
						local d = math.abs(pk.x - p.player.x) -- 1118
						if d < bestD then -- 1118
							bestD = d -- 1120
							bestPk = pk -- 1121
						end -- 1121
					end -- 1121
					::__continue98:: -- 1121
					pi = pi + 1 -- 1115
				end -- 1115
			end -- 1115
			if bestPk ~= nil and (bestPk.kind == "wood" or bestPk.kind == "bell") then -- 1115
				wps[#wps + 1] = { -- 1125
					id = "e2_pk_" .. bestPk.id, -- 1126
					label = bestPk.kind == "bell" and "铃纹筹" or "木纹筹", -- 1127
					category = "interact", -- 1128
					worldX = bestPk.x, -- 1129
					worldY = bestPk.y + 34, -- 1130
					depth = bestPk.depth or 0, -- 1131
					primary = false, -- 1132
					depthAlignTolerance = 22, -- 1133
					promptYieldRadius = 48 -- 1134
				} -- 1134
			end -- 1134
		end -- 1134
		local exitLabel = key == "escort5" and "北塔门前" or (key == "escort2" and "粮棚出口" or "安全出口") -- 1139
		local exitWp = { -- 1140
			id = key .. "_exit", -- 1141
			label = exitLabel, -- 1142
			category = "move", -- 1143
			worldX = exitX, -- 1144
			worldY = 82, -- 1145
			depth = 0, -- 1146
			primary = true, -- 1147
			depthAlignTolerance = 0 -- 1148
		} -- 1148
		__TS__ArrayUnshift(wps, exitWp) -- 1150
		if enemy ~= nil and enemy.warn then -- 1150
			wps[#wps + 1] = { -- 1153
				id = key .. "_warn_enemy", -- 1154
				label = "举铳敌兵", -- 1155
				category = "combat", -- 1156
				worldX = enemy.x, -- 1157
				worldY = enemy.y + enemy.h + 22, -- 1158
				depth = enemy.depth, -- 1159
				primary = false, -- 1160
				urgent = true, -- 1161
				depthAlignTolerance = 0 -- 1162
			} -- 1162
			return { -- 1164
				actorRole = "zhoushu", -- 1165
				cue = "警", -- 1166
				headline = "敌兵举铳 —— 贴掩体按住 [SHIFT] 挡弹或翻滚避开，按 [Q] 可慢时换弹", -- 1167
				urgent = true, -- 1168
				waypoints = wps -- 1169
			} -- 1169
		end -- 1169
		if p.reloadOpen then -- 1169
			return { -- 1174
				actorRole = "zhoushu", -- 1175
				cue = "弹", -- 1176
				headline = "慢时换弹：从左下起点一笔连至右上复位（经铃纹/灯纹获特效）", -- 1177
				urgent = false, -- 1178
				waypoints = {} -- 1179
			} -- 1179
		end -- 1179
		if key == "escort2" and #p.pickups > 0 then -- 1179
			return { -- 1184
				actorRole = "zhoushu", -- 1185
				cue = "筹", -- 1186
				headline = "背负小满沿途拾取木纹筹与铃纹筹（下段工台改制用），向右出棚", -- 1187
				urgent = false, -- 1188
				waypoints = wps -- 1189
			} -- 1189
		end -- 1189
		local headline = aliveCount > 0 and (key == "escort5" and "带着改制火铳突破塔前敌兵，护小满直抵北塔门前" or "背负小满突破拦路敌兵向右脱身（[Q] 或右键可开慢时换弹盘）") or (key == "escort5" and "前方就是北塔！背着小满向右抵达塔门" or "敌阻已清，背着小满向右抵达安全出口") -- 1193
		return { -- 1200
			actorRole = "zhoushu", -- 1201
			cue = aliveCount > 0 and "战" or "行", -- 1202
			headline = headline, -- 1203
			urgent = false, -- 1204
			waypoints = wps -- 1205
		} -- 1205
	end -- 1205
	if key == "outside" then -- 1205
		if not p.cartDocked then -- 1205
			local handleX = p.cartAxle + p.room.cart.handleOffset -- 1212
			local onUpper = p.player.y >= p.room.cart.baseY - 25 -- 1213
			if not onUpper then -- 1213
				local stair = p.room.stairs[1] -- 1215
				local sx = stair ~= nil and (stair.x0 + stair.x1) * 0.5 or p.ox + 92 -- 1216
				return { -- 1217
					actorRole = "xiaoman", -- 1218
					cue = "行", -- 1219
					headline = "先沿左侧石阶登上二楼台面，去找红布车右柄", -- 1220
					urgent = false, -- 1221
					stepProgress = {current = 1, total = 3}, -- 1222
					waypoints = {{ -- 1223
						id = "out_stair_up", -- 1224
						label = "左侧石阶", -- 1225
						category = "move", -- 1226
						worldX = sx, -- 1227
						worldY = 54, -- 1228
						depth = 0, -- 1229
						primary = true, -- 1230
						depthAlignTolerance = 0 -- 1231
					}} -- 1231
				} -- 1231
			end -- 1231
			if p.gripping then -- 1231
				return { -- 1236
					actorRole = "xiaoman", -- 1237
					cue = "机", -- 1238
					headline = "持续按住 [E]+[D] 把红布车向右拉进空车窝", -- 1239
					urgent = false, -- 1240
					stepProgress = {current = 1, total = 3}, -- 1241
					waypoints = {{ -- 1242
						id = "out_cart_dock", -- 1243
						label = "空车窝", -- 1244
						category = "interact", -- 1245
						worldX = p.room.cart.endX, -- 1246
						worldY = p.room.cart.baseY + 26, -- 1247
						depth = 0, -- 1248
						primary = true, -- 1249
						groundRingRadius = 34, -- 1250
						groundY = p.room.cart.baseY, -- 1251
						depthAlignTolerance = 0, -- 1252
						promptYieldRadius = 0 -- 1253
					}} -- 1253
				} -- 1253
			end -- 1253
			return { -- 1257
				actorRole = "xiaoman", -- 1258
				cue = "机", -- 1259
				headline = p:cartHandleInReach() and "按住 [E]+[D] 把红布车向右拉入空车窝" or "走到红布车右侧车柄处，按住 [E]+[D] 拉入空车窝", -- 1260
				urgent = false, -- 1263
				stepProgress = {current = 1, total = 3}, -- 1264
				waypoints = {{ -- 1265
					id = "out_cart_handle", -- 1266
					label = "红布车右柄", -- 1267
					category = "interact", -- 1268
					worldX = handleX, -- 1269
					worldY = p.room.cart.baseY + p.room.cart.bodyH + 26, -- 1270
					depth = 0, -- 1271
					primary = true, -- 1272
					depthAlignTolerance = 28, -- 1273
					promptYieldRadius = 64 -- 1274
				}} -- 1274
			} -- 1274
		end -- 1274
		if p.checkpoint < p.room.arch.x1 then -- 1274
			if p.player.y > p.room.arch.y + 1 then -- 1274
				local stair = p.room.stairs[1] -- 1280
				local sx = stair ~= nil and stair.x0 + 20 or p.ox + 76 -- 1281
				return { -- 1282
					actorRole = "xiaoman", -- 1283
					cue = "行", -- 1284
					headline = "车轮落窝、拱栓已收！返回左侧石阶下回地面", -- 1285
					urgent = false, -- 1286
					stepProgress = {current = 2, total = 3}, -- 1287
					waypoints = {{ -- 1288
						id = "out_stair_down", -- 1289
						label = "下楼石阶", -- 1290
						category = "move", -- 1291
						worldX = sx, -- 1292
						worldY = 72, -- 1293
						depth = 0, -- 1294
						primary = true, -- 1295
						depthAlignTolerance = 0, -- 1296
						promptYieldRadius = 68 -- 1297
					}} -- 1297
				} -- 1297
			end -- 1297
			local archCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5 -- 1301
			return { -- 1302
				actorRole = "xiaoman", -- 1303
				cue = "潜", -- 1304
				headline = "走到低矮拱洞口，按住 [CTRL] 蹲伏向右穿过矮拱", -- 1305
				urgent = false, -- 1306
				stepProgress = {current = 2, total = 3}, -- 1307
				waypoints = {{ -- 1308
					id = "out_arch", -- 1309
					label = "低矮拱洞", -- 1310
					category = "move", -- 1311
					worldX = archCx, -- 1312
					worldY = 32, -- 1313
					depth = 0, -- 1314
					primary = true, -- 1315
					groundRingRadius = 32, -- 1316
					groundY = 0, -- 1317
					depthAlignTolerance = 36, -- 1318
					promptYieldRadius = 66 -- 1319
				}} -- 1319
			} -- 1319
		end -- 1319
		return { -- 1323
			actorRole = "xiaoman", -- 1324
			cue = "行", -- 1325
			headline = "沿墙根小路向右，朝远方北塔灯火前行", -- 1326
			urgent = false, -- 1327
			stepProgress = {current = 3, total = 3}, -- 1328
			waypoints = {{ -- 1329
				id = "out_exit", -- 1330
				label = "墙根去路", -- 1331
				category = "move", -- 1332
				worldX = p.ox + 1160, -- 1333
				worldY = 84, -- 1334
				depth = 0, -- 1335
				primary = true, -- 1336
				depthAlignTolerance = 0 -- 1337
			}} -- 1337
		} -- 1337
	end -- 1337
	if key == "village" then -- 1337
		local tableCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5 -- 1344
		if p.scavChase then -- 1344
			return { -- 1346
				actorRole = "xiaoman", -- 1347
				cue = "危", -- 1348
				headline = "拾荒者追来 —— 速按 [CTRL] 钻进木桌底下甩开视线！", -- 1349
				urgent = true, -- 1350
				stepProgress = {current = 2, total = 3}, -- 1351
				waypoints = {{ -- 1352
					id = "vil_table_hide", -- 1353
					label = "钻进桌底", -- 1354
					category = "defend", -- 1355
					worldX = tableCx, -- 1356
					worldY = 28, -- 1357
					depth = 0, -- 1358
					primary = true, -- 1359
					urgent = true, -- 1360
					groundRingRadius = 38, -- 1361
					groundY = 0, -- 1362
					depthAlignTolerance = 32, -- 1363
					promptYieldRadius = 56 -- 1364
				}} -- 1364
			} -- 1364
		end -- 1364
		if p.passed then -- 1364
			local culvX = p.ox + (CULVERT.left + CULVERT.right) * 0.5 -- 1369
			local culvDepth = (CULVERT.front + CULVERT.back) * 0.5 -- 1370
			return { -- 1371
				actorRole = "xiaoman", -- 1372
				cue = "潜", -- 1373
				headline = "走到右侧后墙暗渠口，按 [W] 贴近后墙并按 [CTRL] 蹲伏钻入", -- 1374
				urgent = false, -- 1375
				stepProgress = {current = 3, total = 3}, -- 1376
				waypoints = {{ -- 1377
					id = "vil_culvert", -- 1378
					label = "后墙暗渠", -- 1379
					category = "move", -- 1380
					worldX = culvX, -- 1381
					worldY = 30, -- 1382
					depth = culvDepth, -- 1383
					primary = true, -- 1384
					groundRingRadius = 32, -- 1385
					groundY = 0, -- 1386
					depthAlignTolerance = 24, -- 1387
					promptYieldRadius = 58 -- 1388
				}} -- 1388
			} -- 1388
		end -- 1388
		if p.hasBottle then -- 1388
			local basinX = p.room.basinX or p.ox + 548 -- 1393
			local brickX = p.room.brickX or p.ox + 608 -- 1394
			return { -- 1395
				actorRole = "xiaoman", -- 1396
				cue = "诱", -- 1397
				headline = "按住 [F] 瞄准右侧铁盆或砖地松手投瓶，引开拾荒者", -- 1398
				urgent = false, -- 1399
				stepProgress = {current = 2, total = 3}, -- 1400
				waypoints = {{ -- 1401
					id = "vil_basin", -- 1403
					label = "投向铁盆", -- 1404
					category = "throw", -- 1405
					worldX = basinX, -- 1406
					worldY = 22, -- 1407
					depth = 18, -- 1408
					primary = true, -- 1409
					groundRingRadius = 30, -- 1410
					groundY = 0, -- 1411
					depthAlignTolerance = 0, -- 1412
					promptYieldRadius = 0 -- 1413
				}, { -- 1413
					id = "vil_brick", -- 1416
					label = "砖地响点", -- 1417
					category = "throw", -- 1418
					worldX = brickX, -- 1419
					worldY = 16, -- 1420
					depth = 0, -- 1421
					primary = false, -- 1422
					groundRingRadius = 24, -- 1423
					groundY = 0, -- 1424
					depthAlignTolerance = 0, -- 1425
					promptYieldRadius = 0 -- 1426
				}} -- 1426
			} -- 1426
		end -- 1426
		if p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 1426
			local passX = p.room.passLine or p.ox + 440 -- 1432
			return { -- 1433
				actorRole = "xiaoman", -- 1434
				cue = "潜", -- 1435
				headline = "拾荒者已被声响引开 —— 趁隙从桌前绕行或按 [CTRL] 钻过桌底！", -- 1436
				urgent = false, -- 1437
				stepProgress = {current = 2, total = 3}, -- 1438
				waypoints = {{ -- 1439
					id = "vil_pass", -- 1440
					label = "越过院中", -- 1441
					category = "move", -- 1442
					worldX = passX + 18, -- 1443
					worldY = 34, -- 1444
					depth = 0, -- 1445
					primary = true, -- 1446
					depthAlignTolerance = 0, -- 1447
					promptYieldRadius = 62 -- 1448
				}} -- 1448
			} -- 1448
		end -- 1448
		local bottle = p.room.bottle -- 1452
		return { -- 1453
			actorRole = "xiaoman", -- 1454
			cue = "潜", -- 1455
			headline = "先到左侧瓶架旁按 [E] 拾起陶瓶，再投响引开拾荒者", -- 1456
			urgent = false, -- 1457
			stepProgress = {current = 1, total = 3}, -- 1458
			waypoints = {{ -- 1459
				id = "vil_bottle", -- 1460
				label = "瓶架拾瓶", -- 1461
				category = "interact", -- 1462
				worldX = bottle and bottle.x or p.ox + 112, -- 1463
				worldY = (bottle and bottle.y or 52) + 22, -- 1464
				depth = 0, -- 1465
				primary = true, -- 1466
				depthAlignTolerance = 36, -- 1467
				promptYieldRadius = 60 -- 1468
			}} -- 1468
		} -- 1468
	end -- 1468
	if key == "forest" then -- 1468
		local burrowCx = p.ox + 340 -- 1475
		local creekCx = p.ox + 1220 -- 1476
		local exitX = p.ox + 1500 -- 1477
		if p.dogState == "chase" then -- 1477
			local hideX = p.player.x < p.ox + 500 and burrowCx or (p.player.x < p.ox + 860 and p.ox + 580 or p.ox + 1040) -- 1479
			return { -- 1480
				actorRole = "xiaoman", -- 1481
				cue = "危", -- 1482
				headline = "猎犬追来 —— 速按 [CTRL] 伏低躲进草丛或树根窄洞！", -- 1483
				urgent = true, -- 1484
				waypoints = {{ -- 1485
					id = "for_hide", -- 1486
					label = "伏低隐蔽", -- 1487
					category = "defend", -- 1488
					worldX = hideX, -- 1489
					worldY = 30, -- 1490
					depth = 10, -- 1491
					primary = true, -- 1492
					urgent = true, -- 1493
					groundRingRadius = 34, -- 1494
					depthAlignTolerance = 0 -- 1495
				}} -- 1495
			} -- 1495
		end -- 1495
		if p.dogState == "ear" then -- 1495
			return { -- 1500
				actorRole = "xiaoman", -- 1501
				cue = "警", -- 1502
				headline = "猎犬竖耳警觉 —— 立刻按住 [CTRL] 伏低不动，等它退回", -- 1503
				urgent = true, -- 1504
				waypoints = {{ -- 1505
					id = "for_dog", -- 1506
					label = "警觉猎犬", -- 1507
					category = "combat", -- 1508
					worldX = p.dogX, -- 1509
					worldY = 56, -- 1510
					depth = 6, -- 1511
					primary = true, -- 1512
					urgent = true, -- 1513
					depthAlignTolerance = 0 -- 1514
				}} -- 1514
			} -- 1514
		end -- 1514
		if p.player.x < p.ox + 380 then -- 1514
			return { -- 1519
				actorRole = "xiaoman", -- 1520
				cue = "潜", -- 1521
				headline = "按住 [CTRL] 蹲伏穿过前方树根窄洞", -- 1522
				urgent = false, -- 1523
				stepProgress = {current = 1, total = 3}, -- 1524
				waypoints = {{ -- 1525
					id = "for_burrow", -- 1526
					label = "树根窄洞", -- 1527
					category = "move", -- 1528
					worldX = burrowCx, -- 1529
					worldY = 28, -- 1530
					depth = 20, -- 1531
					primary = true, -- 1532
					groundRingRadius = 32, -- 1533
					depthAlignTolerance = 36 -- 1534
				}} -- 1534
			} -- 1534
		end -- 1534
		if p.player.x < p.ox + 1160 then -- 1534
			return { -- 1539
				actorRole = "xiaoman", -- 1540
				cue = "潜", -- 1541
				headline = "按住 [SHIFT] 轻步或 [CTRL] 伏低避开巡逻猎犬，前往溪湾", -- 1542
				urgent = false, -- 1543
				stepProgress = {current = 2, total = 3}, -- 1544
				waypoints = {{ -- 1545
					id = "for_creek", -- 1546
					label = "溪湾去路", -- 1547
					category = "move", -- 1548
					worldX = creekCx, -- 1549
					worldY = 48, -- 1550
					depth = 0, -- 1551
					primary = true, -- 1552
					depthAlignTolerance = 0 -- 1553
				}} -- 1553
			} -- 1553
		end -- 1553
		return { -- 1557
			actorRole = "xiaoman", -- 1558
			cue = "行", -- 1559
			headline = "踏过溪湾，沿林缘走向远方北塔孤灯", -- 1560
			urgent = false, -- 1561
			stepProgress = {current = 3, total = 3}, -- 1562
			waypoints = {{ -- 1563
				id = "for_exit", -- 1564
				label = "北塔林缘", -- 1565
				category = "move", -- 1566
				worldX = exitX, -- 1567
				worldY = 74, -- 1568
				depth = 0, -- 1569
				primary = true, -- 1570
				depthAlignTolerance = 0 -- 1571
			}} -- 1571
		} -- 1571
	end -- 1571
	if key == "tower" then -- 1571
		local ____opt_65 = p.room.story -- 1571
		local ____opt_63 = ____opt_65 and ____opt_65.tower -- 1571
		local doorX = ____opt_63 and ____opt_63.doorX or p.ox + 445 -- 1578
		local deskX = p.ox + 605 -- 1579
		if p.phase == "tower-wait" then -- 1579
			return { -- 1581
				actorRole = "xiaoman", -- 1582
				cue = "行", -- 1583
				headline = "走到北塔木门前按 [E] 轻叩两下", -- 1584
				urgent = false, -- 1585
				stepProgress = {current = 1, total = 3}, -- 1586
				waypoints = {{ -- 1587
					id = "tow_door", -- 1588
					label = "北塔木门", -- 1589
					category = "interact", -- 1590
					worldX = doorX, -- 1591
					worldY = 82, -- 1592
					depth = 0, -- 1593
					primary = true, -- 1594
					depthAlignTolerance = 0, -- 1595
					promptYieldRadius = 68 -- 1596
				}} -- 1596
			} -- 1596
		end -- 1596
		if p.phase == "tower-enter" then -- 1596
			return { -- 1601
				actorRole = "xiaoman", -- 1602
				cue = "行", -- 1603
				headline = "塔门已开，向右跨过门槛走向值夜桌", -- 1604
				urgent = false, -- 1605
				stepProgress = {current = 2, total = 3}, -- 1606
				waypoints = {{ -- 1607
					id = "tow_desk_walk", -- 1608
					label = "值夜桌", -- 1609
					category = "move", -- 1610
					worldX = deskX, -- 1611
					worldY = 54, -- 1612
					depth = 0, -- 1613
					primary = true, -- 1614
					depthAlignTolerance = 0, -- 1615
					promptYieldRadius = 64 -- 1616
				}} -- 1616
			} -- 1616
		end -- 1616
		if p.phase == "tower-desk" then -- 1616
			return { -- 1621
				actorRole = "xiaoman", -- 1622
				cue = "交", -- 1623
				headline = "站在值夜桌前长按 [E]，交出针套、指南针与纸条", -- 1624
				urgent = false, -- 1625
				stepProgress = {current = 3, total = 3}, -- 1626
				waypoints = {{ -- 1627
					id = "tow_desk_give", -- 1628
					label = "长按交物", -- 1629
					category = "interact", -- 1630
					worldX = deskX, -- 1631
					worldY = 54, -- 1632
					depth = 0, -- 1633
					primary = true, -- 1634
					depthAlignTolerance = 0, -- 1635
					promptYieldRadius = 72 -- 1636
				}} -- 1636
			} -- 1636
		end -- 1636
		return emptyGuide(p) -- 1640
	end -- 1640
	if key == "museum" then -- 1640
		local ____opt_67 = p.room.story -- 1640
		local m = ____opt_67 and ____opt_67.museum -- 1645
		local cabX = m and m.cabinetX or p.ox + 200 -- 1646
		local hallX = m and m.hallX or p.ox + 900 -- 1647
		local lampX = m and m.lampX or p.ox + 1250 -- 1648
		if p.phase == "museum-cabinet" then -- 1648
			return { -- 1650
				actorRole = "zhoushu", -- 1651
				cue = "瞻", -- 1652
				headline = "走到玻璃展柜前按 [E] 收枪入袖", -- 1653
				urgent = false, -- 1654
				stepProgress = {current = 1, total = 4}, -- 1655
				waypoints = {{ -- 1656
					id = "mus_cab", -- 1657
					label = "青布针套展柜", -- 1658
					category = "interact", -- 1659
					worldX = cabX, -- 1660
					worldY = 78, -- 1661
					depth = 0, -- 1662
					primary = true, -- 1663
					depthAlignTolerance = 0, -- 1664
					promptYieldRadius = 68 -- 1665
				}} -- 1665
			} -- 1665
		end -- 1665
		if p.phase == "museum-hall" then -- 1665
			return { -- 1670
				actorRole = "zhoushu", -- 1671
				cue = "行", -- 1672
				headline = "沿西厅长廊向右前行，循着远处的孩子脚步声", -- 1673
				urgent = false, -- 1674
				stepProgress = {current = 2, total = 4}, -- 1675
				waypoints = {{ -- 1676
					id = "mus_hall", -- 1677
					label = "西厅走廊", -- 1678
					category = "move", -- 1679
					worldX = hallX, -- 1680
					worldY = 84, -- 1681
					depth = 0, -- 1682
					primary = true, -- 1683
					depthAlignTolerance = 0, -- 1684
					promptYieldRadius = 72 -- 1685
				}} -- 1685
			} -- 1685
		end -- 1685
		if p.phase == "museum-lamp" then -- 1685
			return { -- 1690
				actorRole = "zhoushu", -- 1691
				cue = "灯", -- 1692
				headline = "走到末厅西窗下按 [E]，把展灯转向西窗", -- 1693
				urgent = false, -- 1694
				stepProgress = {current = 3, total = 4}, -- 1695
				waypoints = {{ -- 1696
					id = "mus_lamp", -- 1697
					label = "末厅西窗灯", -- 1698
					category = "interact", -- 1699
					worldX = lampX, -- 1700
					worldY = 88, -- 1701
					depth = 0, -- 1702
					primary = true, -- 1703
					depthAlignTolerance = 0, -- 1704
					promptYieldRadius = 68 -- 1705
				}} -- 1705
			} -- 1705
		end -- 1705
		if p.phase == "museum-return" then -- 1705
			return { -- 1710
				actorRole = "zhoushu", -- 1711
				cue = "归", -- 1712
				headline = "折返玻璃展柜旁按 [E] 轻敲两下", -- 1713
				urgent = false, -- 1714
				stepProgress = {current = 4, total = 4}, -- 1715
				waypoints = {{ -- 1716
					id = "mus_ret", -- 1717
					label = "回到展柜边", -- 1718
					category = "interact", -- 1719
					worldX = cabX, -- 1720
					worldY = 78, -- 1721
					depth = 0, -- 1722
					primary = true, -- 1723
					depthAlignTolerance = 0, -- 1724
					promptYieldRadius = 68 -- 1725
				}} -- 1725
			} -- 1725
		end -- 1725
		return { -- 1729
			actorRole = "zhoushu", -- 1730
			cue = "灯", -- 1731
			headline = "西窗灯火常明，可在柜边按 [E] 静望或随时暂歇返回", -- 1732
			urgent = false, -- 1733
			stepProgress = {current = 4, total = 4}, -- 1734
			waypoints = {} -- 1735
		} -- 1735
	end -- 1735
	return emptyGuide(p) -- 1739
end -- 211
return ____exports -- 211