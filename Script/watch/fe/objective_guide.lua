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
		local exitX = g and g.exitX or p.ox + 1020 -- 849
		if p.phase == "gate-idle" then -- 849
			return { -- 851
				actorRole = "zhoushu", -- 852
				cue = p.gateNeedConfirm and "警" or "守", -- 853
				headline = p.gateNeedConfirm and "回到左侧绞盘处按 [E] 重新开启 45 秒守门" or "站到左侧绞盘就位，待小满至右侧门洞即开启 45 秒守点", -- 854
				urgent = p.gateNeedConfirm, -- 857
				stepProgress = {current = 1, total = 3}, -- 858
				waypoints = {{ -- 859
					id = "gate_winch", -- 860
					label = "绞盘就位", -- 861
					category = "defend", -- 862
					worldX = winchX, -- 863
					worldY = 66, -- 864
					depth = 0, -- 865
					primary = true, -- 866
					urgent = p.gateNeedConfirm, -- 867
					groundRingRadius = 34, -- 868
					groundY = 0, -- 869
					depthAlignTolerance = 24, -- 870
					promptYieldRadius = 56 -- 871
				}} -- 871
			} -- 871
		end -- 871
		if p.phase == "gate-hold" then -- 871
			local enemy = findNearestAliveEnemy(p, true) -- 876
			local hasAlive = enemy ~= nil -- 877
			local threatened = enemy ~= nil and enemy.warn -- 878
			local wrongSide = p.coverHug and hasAlive and not p.coverBlocking -- 879
			local wps = {} -- 880
			if enemy ~= nil then -- 880
				wps[#wps + 1] = { -- 882
					id = "gate_enemy", -- 883
					label = threatened and "举铳来敌" or "来犯敌兵", -- 884
					category = "combat", -- 885
					worldX = enemy.x, -- 886
					worldY = enemy.y + enemy.h + 22, -- 887
					depth = enemy.depth, -- 888
					primary = true, -- 889
					urgent = threatened, -- 890
					depthAlignTolerance = 0, -- 891
					promptYieldRadius = 0 -- 892
				} -- 892
			end -- 892
			if wrongSide or not p.coverHug then -- 892
				wps[#wps + 1] = { -- 896
					id = "gate_barricade", -- 897
					label = "街垒左侧掩体", -- 898
					category = "defend", -- 899
					worldX = p.ox + 504, -- 900
					worldY = 52, -- 901
					depth = 0, -- 902
					primary = enemy == nil, -- 903
					urgent = wrongSide, -- 904
					groundRingRadius = 30, -- 905
					groundY = 0, -- 906
					depthAlignTolerance = 0, -- 907
					promptYieldRadius = 68 -- 908
				} -- 908
			end -- 908
			local headline = threatened and "倭寇举铳 —— 贴街垒按住 [SHIFT] 挡弹或先手击倒！" or (wrongSide and "背向来敌无法挡弹 —— 换到街垒左侧贴靠挡弹！" or "贴街垒按住 [SHIFT] 挡弹并瞄射守满 45 秒（血量决定分岔）") -- 911
			return { -- 916
				actorRole = "zhoushu", -- 917
				cue = (threatened or wrongSide) and "警" or "守", -- 918
				headline = headline, -- 919
				urgent = threatened or wrongSide, -- 920
				stepProgress = {current = 2, total = 3}, -- 921
				waypoints = wps -- 922
			} -- 922
		end -- 922
		if p.phase == "gate-send" then -- 922
			return { -- 926
				actorRole = "zhoushu", -- 927
				cue = "行", -- 928
				headline = "守满了！快走到右侧城门洞按 [E] 送小满出城", -- 929
				urgent = true, -- 930
				stepProgress = {current = 3, total = 3}, -- 931
				waypoints = {{ -- 932
					id = "gate_door", -- 933
					label = "城门洞送别", -- 934
					category = "interact", -- 935
					worldX = doorX, -- 936
					worldY = 94, -- 937
					depth = 0, -- 938
					primary = true, -- 939
					urgent = true, -- 940
					groundRingRadius = 36, -- 941
					groundY = 0, -- 942
					depthAlignTolerance = 24, -- 943
					promptYieldRadius = 64 -- 944
				}} -- 944
			} -- 944
		end -- 944
		if p.phase == "gate-wait" then -- 944
			return { -- 949
				actorRole = "xiaoman", -- 950
				cue = "牵", -- 951
				headline = "门后传来两下轻叩 —— 持续按住 [E] 伸手牵起周戍（勿松手）", -- 952
				urgent = true, -- 953
				waypoints = {{ -- 954
					id = "gate_hand", -- 955
					label = "伸手牵起", -- 956
					category = "interact", -- 957
					worldX = doorX + 30, -- 958
					worldY = 84, -- 959
					depth = 0, -- 960
					primary = true, -- 961
					urgent = true, -- 962
					depthAlignTolerance = 0, -- 963
					promptYieldRadius = 80 -- 964
				}} -- 964
			} -- 964
		end -- 964
		return { -- 968
			actorRole = role, -- 969
			cue = "行", -- 970
			headline = "沿门外小道向右走出城门", -- 971
			urgent = false, -- 972
			waypoints = {{ -- 973
				id = "gate_exit", -- 974
				label = "门外小道", -- 975
				category = "move", -- 976
				worldX = exitX, -- 977
				worldY = 74, -- 978
				depth = 0, -- 979
				primary = true, -- 980
				depthAlignTolerance = 0 -- 981
			}} -- 981
		} -- 981
	end -- 981
	if key == "gatepath" then -- 981
		local ____opt_47 = p.room.story -- 981
		local gp = ____opt_47 and ____opt_47.gatepath -- 988
		local carryX = gp and gp.carryX or p.ox + 840 -- 989
		local exitX = gp and gp.exitX or p.ox + 980 -- 990
		if not p.carryOn then -- 990
			return { -- 992
				actorRole = "zhoushu", -- 993
				cue = "行", -- 994
				headline = "牵起小满沿巷路向右，走到高石阶前背起她", -- 995
				urgent = false, -- 996
				stepProgress = {current = 1, total = 2}, -- 997
				waypoints = {{ -- 998
					id = "gp_carry", -- 999
					label = "高石阶前", -- 1000
					category = "move", -- 1001
					worldX = carryX, -- 1002
					worldY = 56, -- 1003
					depth = 0, -- 1004
					primary = true, -- 1005
					groundRingRadius = 32, -- 1006
					depthAlignTolerance = 0 -- 1007
				}} -- 1007
			} -- 1007
		end -- 1007
		return { -- 1011
			actorRole = "zhoushu", -- 1012
			cue = "行", -- 1013
			headline = "背起小满踏上高石阶，从平台尽头启程护送", -- 1014
			urgent = false, -- 1015
			stepProgress = {current = 2, total = 2}, -- 1016
			waypoints = {{ -- 1017
				id = "gp_exit", -- 1018
				label = "山路入口", -- 1019
				category = "move", -- 1020
				worldX = exitX, -- 1021
				worldY = 94, -- 1022
				depth = 0, -- 1023
				primary = true, -- 1024
				depthAlignTolerance = 0 -- 1025
			}} -- 1025
		} -- 1025
	end -- 1025
	if key == "escort1" or key == "escort2" or key == "escort3" or key == "escort4" or key == "escort5" then -- 1025
		local ____opt_53 = p.room.campaign -- 1025
		local exitX = ____opt_53 and ____opt_53.exitX or p.room.maxX - 100 -- 1032
		if key == "escort3" then -- 1032
			local crafted = p.craftBench.firstCraftDone -- 1036
			local benchBox = findBoxById(p, "e3_bench") -- 1037
			local benchX = benchBox and benchBox.cx or p.ox + 620 -- 1038
			local benchDepth = benchBox and benchBox.depth or 16 -- 1039
			if not crafted then -- 1039
				return { -- 1041
					actorRole = "zhoushu", -- 1042
					cue = "机", -- 1043
					headline = p:inCraftBenchReach() and "按 [E] 打开安全工台，使用筹码改制专属火铳" or "走到山腰安全工台旁按 [E] 改制武器", -- 1044
					urgent = false, -- 1047
					stepProgress = {current = 1, total = 2}, -- 1048
					waypoints = {{ -- 1049
						id = "e3_bench", -- 1050
						label = "安全工台", -- 1051
						category = "interact", -- 1052
						worldX = benchX, -- 1053
						worldY = 66, -- 1054
						depth = benchDepth, -- 1055
						primary = true, -- 1056
						groundRingRadius = 36, -- 1057
						groundY = 0, -- 1058
						depthAlignTolerance = 0, -- 1059
						promptYieldRadius = 72 -- 1060
					}} -- 1060
				} -- 1060
			end -- 1060
			local wps = {{ -- 1064
				id = "e3_exit", -- 1065
				label = "出站门柱", -- 1066
				category = "move", -- 1067
				worldX = exitX, -- 1068
				worldY = 82, -- 1069
				depth = 0, -- 1070
				primary = true, -- 1071
				depthAlignTolerance = 0 -- 1072
			}} -- 1072
			local target = findNearestAliveEnemy(p, false) -- 1074
			if target ~= nil then -- 1074
				wps[#wps + 1] = { -- 1076
					id = "e3_target", -- 1077
					label = "试射木靶", -- 1078
					category = "combat", -- 1079
					worldX = target.x, -- 1080
					worldY = target.y + target.h + 18, -- 1081
					depth = target.depth, -- 1082
					primary = false, -- 1083
					depthAlignTolerance = 0 -- 1084
				} -- 1084
			end -- 1084
			return { -- 1087
				actorRole = "zhoushu", -- 1088
				cue = "行", -- 1089
				headline = "改制完成！可对右侧木靶试射新枪，随后向右出站再背小满", -- 1090
				urgent = false, -- 1091
				stepProgress = {current = 2, total = 2}, -- 1092
				waypoints = wps -- 1093
			} -- 1093
		end -- 1093
		local enemy = findNearestAliveEnemy(p, true) -- 1098
		local aliveCount = countAliveEnemies(p) -- 1099
		local wps = {} -- 1100
		if key == "escort2" and #p.pickups > 0 then -- 1100
			local bestPk = p.pickups[1] -- 1104
			local bestD = 1000000000 -- 1105
			local pi = 0 -- 1106
			do -- 1106
				pi = 0 -- 1107
				while pi < #p.pickups do -- 1107
					do -- 1107
						local pk = p.pickups[pi + 1] -- 1108
						if pk.kind ~= "wood" and pk.kind ~= "bell" then -- 1108
							goto __continue98 -- 1109
						end -- 1109
						local d = math.abs(pk.x - p.player.x) -- 1110
						if d < bestD then -- 1110
							bestD = d -- 1112
							bestPk = pk -- 1113
						end -- 1113
					end -- 1113
					::__continue98:: -- 1113
					pi = pi + 1 -- 1107
				end -- 1107
			end -- 1107
			if bestPk ~= nil and (bestPk.kind == "wood" or bestPk.kind == "bell") then -- 1107
				wps[#wps + 1] = { -- 1117
					id = "e2_pk_" .. bestPk.id, -- 1118
					label = bestPk.kind == "bell" and "铃纹筹" or "木纹筹", -- 1119
					category = "interact", -- 1120
					worldX = bestPk.x, -- 1121
					worldY = bestPk.y + 34, -- 1122
					depth = bestPk.depth or 0, -- 1123
					primary = false, -- 1124
					depthAlignTolerance = 22, -- 1125
					promptYieldRadius = 48 -- 1126
				} -- 1126
			end -- 1126
		end -- 1126
		local exitLabel = key == "escort5" and "北塔门前" or (key == "escort2" and "粮棚出口" or "安全出口") -- 1131
		local exitWp = { -- 1132
			id = key .. "_exit", -- 1133
			label = exitLabel, -- 1134
			category = "move", -- 1135
			worldX = exitX, -- 1136
			worldY = 82, -- 1137
			depth = 0, -- 1138
			primary = true, -- 1139
			depthAlignTolerance = 0 -- 1140
		} -- 1140
		__TS__ArrayUnshift(wps, exitWp) -- 1142
		if enemy ~= nil and enemy.warn then -- 1142
			wps[#wps + 1] = { -- 1145
				id = key .. "_warn_enemy", -- 1146
				label = "举铳敌兵", -- 1147
				category = "combat", -- 1148
				worldX = enemy.x, -- 1149
				worldY = enemy.y + enemy.h + 22, -- 1150
				depth = enemy.depth, -- 1151
				primary = false, -- 1152
				urgent = true, -- 1153
				depthAlignTolerance = 0 -- 1154
			} -- 1154
			return { -- 1156
				actorRole = "zhoushu", -- 1157
				cue = "警", -- 1158
				headline = "敌兵举铳 —— 贴掩体按住 [SHIFT] 挡弹或翻滚避开，按 [Q] 可慢时换弹", -- 1159
				urgent = true, -- 1160
				waypoints = wps -- 1161
			} -- 1161
		end -- 1161
		if p.reloadOpen then -- 1161
			return { -- 1166
				actorRole = "zhoushu", -- 1167
				cue = "弹", -- 1168
				headline = "慢时换弹：从左下起点一笔连至右上复位（经铃纹/灯纹获特效）", -- 1169
				urgent = false, -- 1170
				waypoints = {} -- 1171
			} -- 1171
		end -- 1171
		if key == "escort2" and #p.pickups > 0 then -- 1171
			return { -- 1176
				actorRole = "zhoushu", -- 1177
				cue = "筹", -- 1178
				headline = "背负小满沿途拾取木纹筹与铃纹筹（下段工台改制用），向右出棚", -- 1179
				urgent = false, -- 1180
				waypoints = wps -- 1181
			} -- 1181
		end -- 1181
		local headline = aliveCount > 0 and (key == "escort5" and "带着改制火铳突破塔前敌兵，护小满直抵北塔门前" or "背负小满突破拦路敌兵向右脱身（[Q] 或右键可开慢时换弹盘）") or (key == "escort5" and "前方就是北塔！背着小满向右抵达塔门" or "敌阻已清，背着小满向右抵达安全出口") -- 1185
		return { -- 1192
			actorRole = "zhoushu", -- 1193
			cue = aliveCount > 0 and "战" or "行", -- 1194
			headline = headline, -- 1195
			urgent = false, -- 1196
			waypoints = wps -- 1197
		} -- 1197
	end -- 1197
	if key == "outside" then -- 1197
		if not p.cartDocked then -- 1197
			local handleX = p.cartAxle + p.room.cart.handleOffset -- 1204
			local onUpper = p.player.y >= p.room.cart.baseY - 25 -- 1205
			if not onUpper then -- 1205
				local stair = p.room.stairs[1] -- 1207
				local sx = stair ~= nil and (stair.x0 + stair.x1) * 0.5 or p.ox + 92 -- 1208
				return { -- 1209
					actorRole = "xiaoman", -- 1210
					cue = "行", -- 1211
					headline = "先沿左侧石阶登上二楼台面，去找红布车右柄", -- 1212
					urgent = false, -- 1213
					stepProgress = {current = 1, total = 3}, -- 1214
					waypoints = {{ -- 1215
						id = "out_stair_up", -- 1216
						label = "左侧石阶", -- 1217
						category = "move", -- 1218
						worldX = sx, -- 1219
						worldY = 54, -- 1220
						depth = 0, -- 1221
						primary = true, -- 1222
						depthAlignTolerance = 0 -- 1223
					}} -- 1223
				} -- 1223
			end -- 1223
			if p.gripping then -- 1223
				return { -- 1228
					actorRole = "xiaoman", -- 1229
					cue = "机", -- 1230
					headline = "持续按住 [E]+[D] 把红布车向右拉进空车窝", -- 1231
					urgent = false, -- 1232
					stepProgress = {current = 1, total = 3}, -- 1233
					waypoints = {{ -- 1234
						id = "out_cart_dock", -- 1235
						label = "空车窝", -- 1236
						category = "interact", -- 1237
						worldX = p.room.cart.endX, -- 1238
						worldY = p.room.cart.baseY + 26, -- 1239
						depth = 0, -- 1240
						primary = true, -- 1241
						groundRingRadius = 34, -- 1242
						groundY = p.room.cart.baseY, -- 1243
						depthAlignTolerance = 0, -- 1244
						promptYieldRadius = 0 -- 1245
					}} -- 1245
				} -- 1245
			end -- 1245
			return { -- 1249
				actorRole = "xiaoman", -- 1250
				cue = "机", -- 1251
				headline = p:cartHandleInReach() and "按住 [E]+[D] 把红布车向右拉入空车窝" or "走到红布车右侧车柄处，按住 [E]+[D] 拉入空车窝", -- 1252
				urgent = false, -- 1255
				stepProgress = {current = 1, total = 3}, -- 1256
				waypoints = {{ -- 1257
					id = "out_cart_handle", -- 1258
					label = "红布车右柄", -- 1259
					category = "interact", -- 1260
					worldX = handleX, -- 1261
					worldY = p.room.cart.baseY + p.room.cart.bodyH + 26, -- 1262
					depth = 0, -- 1263
					primary = true, -- 1264
					depthAlignTolerance = 28, -- 1265
					promptYieldRadius = 64 -- 1266
				}} -- 1266
			} -- 1266
		end -- 1266
		if p.checkpoint < p.room.arch.x1 then -- 1266
			if p.player.y > p.room.arch.y + 1 then -- 1266
				local stair = p.room.stairs[1] -- 1272
				local sx = stair ~= nil and stair.x0 + 20 or p.ox + 76 -- 1273
				return { -- 1274
					actorRole = "xiaoman", -- 1275
					cue = "行", -- 1276
					headline = "车轮落窝、拱栓已收！返回左侧石阶下回地面", -- 1277
					urgent = false, -- 1278
					stepProgress = {current = 2, total = 3}, -- 1279
					waypoints = {{ -- 1280
						id = "out_stair_down", -- 1281
						label = "下楼石阶", -- 1282
						category = "move", -- 1283
						worldX = sx, -- 1284
						worldY = 72, -- 1285
						depth = 0, -- 1286
						primary = true, -- 1287
						depthAlignTolerance = 0, -- 1288
						promptYieldRadius = 68 -- 1289
					}} -- 1289
				} -- 1289
			end -- 1289
			local archCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5 -- 1293
			return { -- 1294
				actorRole = "xiaoman", -- 1295
				cue = "潜", -- 1296
				headline = "走到低矮拱洞口，按住 [CTRL] 蹲伏向右穿过矮拱", -- 1297
				urgent = false, -- 1298
				stepProgress = {current = 2, total = 3}, -- 1299
				waypoints = {{ -- 1300
					id = "out_arch", -- 1301
					label = "低矮拱洞", -- 1302
					category = "move", -- 1303
					worldX = archCx, -- 1304
					worldY = 32, -- 1305
					depth = 0, -- 1306
					primary = true, -- 1307
					groundRingRadius = 32, -- 1308
					groundY = 0, -- 1309
					depthAlignTolerance = 36, -- 1310
					promptYieldRadius = 66 -- 1311
				}} -- 1311
			} -- 1311
		end -- 1311
		return { -- 1315
			actorRole = "xiaoman", -- 1316
			cue = "行", -- 1317
			headline = "沿墙根小路向右，朝远方北塔灯火前行", -- 1318
			urgent = false, -- 1319
			stepProgress = {current = 3, total = 3}, -- 1320
			waypoints = {{ -- 1321
				id = "out_exit", -- 1322
				label = "墙根去路", -- 1323
				category = "move", -- 1324
				worldX = p.ox + 1160, -- 1325
				worldY = 84, -- 1326
				depth = 0, -- 1327
				primary = true, -- 1328
				depthAlignTolerance = 0 -- 1329
			}} -- 1329
		} -- 1329
	end -- 1329
	if key == "village" then -- 1329
		local tableCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5 -- 1336
		if p.scavChase then -- 1336
			return { -- 1338
				actorRole = "xiaoman", -- 1339
				cue = "危", -- 1340
				headline = "拾荒者追来 —— 速按 [CTRL] 钻进木桌底下甩开视线！", -- 1341
				urgent = true, -- 1342
				stepProgress = {current = 2, total = 3}, -- 1343
				waypoints = {{ -- 1344
					id = "vil_table_hide", -- 1345
					label = "钻进桌底", -- 1346
					category = "defend", -- 1347
					worldX = tableCx, -- 1348
					worldY = 28, -- 1349
					depth = 0, -- 1350
					primary = true, -- 1351
					urgent = true, -- 1352
					groundRingRadius = 38, -- 1353
					groundY = 0, -- 1354
					depthAlignTolerance = 32, -- 1355
					promptYieldRadius = 56 -- 1356
				}} -- 1356
			} -- 1356
		end -- 1356
		if p.passed then -- 1356
			local culvX = p.ox + (CULVERT.left + CULVERT.right) * 0.5 -- 1361
			local culvDepth = (CULVERT.front + CULVERT.back) * 0.5 -- 1362
			return { -- 1363
				actorRole = "xiaoman", -- 1364
				cue = "潜", -- 1365
				headline = "走到右侧后墙暗渠口，按 [W] 贴近后墙并按 [CTRL] 蹲伏钻入", -- 1366
				urgent = false, -- 1367
				stepProgress = {current = 3, total = 3}, -- 1368
				waypoints = {{ -- 1369
					id = "vil_culvert", -- 1370
					label = "后墙暗渠", -- 1371
					category = "move", -- 1372
					worldX = culvX, -- 1373
					worldY = 30, -- 1374
					depth = culvDepth, -- 1375
					primary = true, -- 1376
					groundRingRadius = 32, -- 1377
					groundY = 0, -- 1378
					depthAlignTolerance = 24, -- 1379
					promptYieldRadius = 58 -- 1380
				}} -- 1380
			} -- 1380
		end -- 1380
		if p.hasBottle then -- 1380
			local basinX = p.room.basinX or p.ox + 548 -- 1385
			local brickX = p.room.brickX or p.ox + 608 -- 1386
			return { -- 1387
				actorRole = "xiaoman", -- 1388
				cue = "诱", -- 1389
				headline = "按住 [F] 瞄准右侧铁盆或砖地松手投瓶，引开拾荒者", -- 1390
				urgent = false, -- 1391
				stepProgress = {current = 2, total = 3}, -- 1392
				waypoints = {{ -- 1393
					id = "vil_basin", -- 1395
					label = "投向铁盆", -- 1396
					category = "throw", -- 1397
					worldX = basinX, -- 1398
					worldY = 22, -- 1399
					depth = 18, -- 1400
					primary = true, -- 1401
					groundRingRadius = 30, -- 1402
					groundY = 0, -- 1403
					depthAlignTolerance = 0, -- 1404
					promptYieldRadius = 0 -- 1405
				}, { -- 1405
					id = "vil_brick", -- 1408
					label = "砖地响点", -- 1409
					category = "throw", -- 1410
					worldX = brickX, -- 1411
					worldY = 16, -- 1412
					depth = 0, -- 1413
					primary = false, -- 1414
					groundRingRadius = 24, -- 1415
					groundY = 0, -- 1416
					depthAlignTolerance = 0, -- 1417
					promptYieldRadius = 0 -- 1418
				}} -- 1418
			} -- 1418
		end -- 1418
		if p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 1418
			local passX = p.room.passLine or p.ox + 440 -- 1424
			return { -- 1425
				actorRole = "xiaoman", -- 1426
				cue = "潜", -- 1427
				headline = "拾荒者已被声响引开 —— 趁隙从桌前绕行或按 [CTRL] 钻过桌底！", -- 1428
				urgent = false, -- 1429
				stepProgress = {current = 2, total = 3}, -- 1430
				waypoints = {{ -- 1431
					id = "vil_pass", -- 1432
					label = "越过院中", -- 1433
					category = "move", -- 1434
					worldX = passX + 18, -- 1435
					worldY = 34, -- 1436
					depth = 0, -- 1437
					primary = true, -- 1438
					depthAlignTolerance = 0, -- 1439
					promptYieldRadius = 62 -- 1440
				}} -- 1440
			} -- 1440
		end -- 1440
		local bottle = p.room.bottle -- 1444
		return { -- 1445
			actorRole = "xiaoman", -- 1446
			cue = "潜", -- 1447
			headline = "先到左侧瓶架旁按 [E] 拾起陶瓶，再投响引开拾荒者", -- 1448
			urgent = false, -- 1449
			stepProgress = {current = 1, total = 3}, -- 1450
			waypoints = {{ -- 1451
				id = "vil_bottle", -- 1452
				label = "瓶架拾瓶", -- 1453
				category = "interact", -- 1454
				worldX = bottle and bottle.x or p.ox + 112, -- 1455
				worldY = (bottle and bottle.y or 52) + 22, -- 1456
				depth = 0, -- 1457
				primary = true, -- 1458
				depthAlignTolerance = 36, -- 1459
				promptYieldRadius = 60 -- 1460
			}} -- 1460
		} -- 1460
	end -- 1460
	if key == "forest" then -- 1460
		local burrowCx = p.ox + 340 -- 1467
		local creekCx = p.ox + 1220 -- 1468
		local exitX = p.ox + 1500 -- 1469
		if p.dogState == "chase" then -- 1469
			local hideX = p.player.x < p.ox + 500 and burrowCx or (p.player.x < p.ox + 860 and p.ox + 580 or p.ox + 1040) -- 1471
			return { -- 1472
				actorRole = "xiaoman", -- 1473
				cue = "危", -- 1474
				headline = "猎犬追来 —— 速按 [CTRL] 伏低躲进草丛或树根窄洞！", -- 1475
				urgent = true, -- 1476
				waypoints = {{ -- 1477
					id = "for_hide", -- 1478
					label = "伏低隐蔽", -- 1479
					category = "defend", -- 1480
					worldX = hideX, -- 1481
					worldY = 30, -- 1482
					depth = 10, -- 1483
					primary = true, -- 1484
					urgent = true, -- 1485
					groundRingRadius = 34, -- 1486
					depthAlignTolerance = 0 -- 1487
				}} -- 1487
			} -- 1487
		end -- 1487
		if p.dogState == "ear" then -- 1487
			return { -- 1492
				actorRole = "xiaoman", -- 1493
				cue = "警", -- 1494
				headline = "猎犬竖耳警觉 —— 立刻按住 [CTRL] 伏低不动，等它退回", -- 1495
				urgent = true, -- 1496
				waypoints = {{ -- 1497
					id = "for_dog", -- 1498
					label = "警觉猎犬", -- 1499
					category = "combat", -- 1500
					worldX = p.dogX, -- 1501
					worldY = 56, -- 1502
					depth = 6, -- 1503
					primary = true, -- 1504
					urgent = true, -- 1505
					depthAlignTolerance = 0 -- 1506
				}} -- 1506
			} -- 1506
		end -- 1506
		if p.player.x < p.ox + 380 then -- 1506
			return { -- 1511
				actorRole = "xiaoman", -- 1512
				cue = "潜", -- 1513
				headline = "按住 [CTRL] 蹲伏穿过前方树根窄洞", -- 1514
				urgent = false, -- 1515
				stepProgress = {current = 1, total = 3}, -- 1516
				waypoints = {{ -- 1517
					id = "for_burrow", -- 1518
					label = "树根窄洞", -- 1519
					category = "move", -- 1520
					worldX = burrowCx, -- 1521
					worldY = 28, -- 1522
					depth = 20, -- 1523
					primary = true, -- 1524
					groundRingRadius = 32, -- 1525
					depthAlignTolerance = 36 -- 1526
				}} -- 1526
			} -- 1526
		end -- 1526
		if p.player.x < p.ox + 1160 then -- 1526
			return { -- 1531
				actorRole = "xiaoman", -- 1532
				cue = "潜", -- 1533
				headline = "按住 [SHIFT] 轻步或 [CTRL] 伏低避开巡逻猎犬，前往溪湾", -- 1534
				urgent = false, -- 1535
				stepProgress = {current = 2, total = 3}, -- 1536
				waypoints = {{ -- 1537
					id = "for_creek", -- 1538
					label = "溪湾去路", -- 1539
					category = "move", -- 1540
					worldX = creekCx, -- 1541
					worldY = 48, -- 1542
					depth = 0, -- 1543
					primary = true, -- 1544
					depthAlignTolerance = 0 -- 1545
				}} -- 1545
			} -- 1545
		end -- 1545
		return { -- 1549
			actorRole = "xiaoman", -- 1550
			cue = "行", -- 1551
			headline = "踏过溪湾，沿林缘走向远方北塔孤灯", -- 1552
			urgent = false, -- 1553
			stepProgress = {current = 3, total = 3}, -- 1554
			waypoints = {{ -- 1555
				id = "for_exit", -- 1556
				label = "北塔林缘", -- 1557
				category = "move", -- 1558
				worldX = exitX, -- 1559
				worldY = 74, -- 1560
				depth = 0, -- 1561
				primary = true, -- 1562
				depthAlignTolerance = 0 -- 1563
			}} -- 1563
		} -- 1563
	end -- 1563
	if key == "tower" then -- 1563
		local ____opt_65 = p.room.story -- 1563
		local ____opt_63 = ____opt_65 and ____opt_65.tower -- 1563
		local doorX = ____opt_63 and ____opt_63.doorX or p.ox + 445 -- 1570
		local deskX = p.ox + 605 -- 1571
		if p.phase == "tower-wait" then -- 1571
			return { -- 1573
				actorRole = "xiaoman", -- 1574
				cue = "行", -- 1575
				headline = "走到北塔木门前按 [E] 轻叩两下", -- 1576
				urgent = false, -- 1577
				stepProgress = {current = 1, total = 3}, -- 1578
				waypoints = {{ -- 1579
					id = "tow_door", -- 1580
					label = "北塔木门", -- 1581
					category = "interact", -- 1582
					worldX = doorX, -- 1583
					worldY = 82, -- 1584
					depth = 0, -- 1585
					primary = true, -- 1586
					depthAlignTolerance = 0, -- 1587
					promptYieldRadius = 68 -- 1588
				}} -- 1588
			} -- 1588
		end -- 1588
		if p.phase == "tower-enter" then -- 1588
			return { -- 1593
				actorRole = "xiaoman", -- 1594
				cue = "行", -- 1595
				headline = "塔门已开，向右跨过门槛走向值夜桌", -- 1596
				urgent = false, -- 1597
				stepProgress = {current = 2, total = 3}, -- 1598
				waypoints = {{ -- 1599
					id = "tow_desk_walk", -- 1600
					label = "值夜桌", -- 1601
					category = "move", -- 1602
					worldX = deskX, -- 1603
					worldY = 54, -- 1604
					depth = 0, -- 1605
					primary = true, -- 1606
					depthAlignTolerance = 0, -- 1607
					promptYieldRadius = 64 -- 1608
				}} -- 1608
			} -- 1608
		end -- 1608
		if p.phase == "tower-desk" then -- 1608
			return { -- 1613
				actorRole = "xiaoman", -- 1614
				cue = "交", -- 1615
				headline = "站在值夜桌前长按 [E]，交出针套、指南针与纸条", -- 1616
				urgent = false, -- 1617
				stepProgress = {current = 3, total = 3}, -- 1618
				waypoints = {{ -- 1619
					id = "tow_desk_give", -- 1620
					label = "长按交物", -- 1621
					category = "interact", -- 1622
					worldX = deskX, -- 1623
					worldY = 54, -- 1624
					depth = 0, -- 1625
					primary = true, -- 1626
					depthAlignTolerance = 0, -- 1627
					promptYieldRadius = 72 -- 1628
				}} -- 1628
			} -- 1628
		end -- 1628
		return emptyGuide(p) -- 1632
	end -- 1632
	if key == "museum" then -- 1632
		local ____opt_67 = p.room.story -- 1632
		local m = ____opt_67 and ____opt_67.museum -- 1637
		local cabX = m and m.cabinetX or p.ox + 200 -- 1638
		local hallX = m and m.hallX or p.ox + 900 -- 1639
		local lampX = m and m.lampX or p.ox + 1250 -- 1640
		if p.phase == "museum-cabinet" then -- 1640
			return { -- 1642
				actorRole = "zhoushu", -- 1643
				cue = "瞻", -- 1644
				headline = "走到玻璃展柜前按 [E] 收枪入袖", -- 1645
				urgent = false, -- 1646
				stepProgress = {current = 1, total = 4}, -- 1647
				waypoints = {{ -- 1648
					id = "mus_cab", -- 1649
					label = "青布针套展柜", -- 1650
					category = "interact", -- 1651
					worldX = cabX, -- 1652
					worldY = 78, -- 1653
					depth = 0, -- 1654
					primary = true, -- 1655
					depthAlignTolerance = 0, -- 1656
					promptYieldRadius = 68 -- 1657
				}} -- 1657
			} -- 1657
		end -- 1657
		if p.phase == "museum-hall" then -- 1657
			return { -- 1662
				actorRole = "zhoushu", -- 1663
				cue = "行", -- 1664
				headline = "沿西厅长廊向右前行，循着远处的孩子脚步声", -- 1665
				urgent = false, -- 1666
				stepProgress = {current = 2, total = 4}, -- 1667
				waypoints = {{ -- 1668
					id = "mus_hall", -- 1669
					label = "西厅走廊", -- 1670
					category = "move", -- 1671
					worldX = hallX, -- 1672
					worldY = 84, -- 1673
					depth = 0, -- 1674
					primary = true, -- 1675
					depthAlignTolerance = 0, -- 1676
					promptYieldRadius = 72 -- 1677
				}} -- 1677
			} -- 1677
		end -- 1677
		if p.phase == "museum-lamp" then -- 1677
			return { -- 1682
				actorRole = "zhoushu", -- 1683
				cue = "灯", -- 1684
				headline = "走到末厅西窗下按 [E]，把展灯转向西窗", -- 1685
				urgent = false, -- 1686
				stepProgress = {current = 3, total = 4}, -- 1687
				waypoints = {{ -- 1688
					id = "mus_lamp", -- 1689
					label = "末厅西窗灯", -- 1690
					category = "interact", -- 1691
					worldX = lampX, -- 1692
					worldY = 88, -- 1693
					depth = 0, -- 1694
					primary = true, -- 1695
					depthAlignTolerance = 0, -- 1696
					promptYieldRadius = 68 -- 1697
				}} -- 1697
			} -- 1697
		end -- 1697
		if p.phase == "museum-return" then -- 1697
			return { -- 1702
				actorRole = "zhoushu", -- 1703
				cue = "归", -- 1704
				headline = "折返玻璃展柜旁按 [E] 轻敲两下", -- 1705
				urgent = false, -- 1706
				stepProgress = {current = 4, total = 4}, -- 1707
				waypoints = {{ -- 1708
					id = "mus_ret", -- 1709
					label = "回到展柜边", -- 1710
					category = "interact", -- 1711
					worldX = cabX, -- 1712
					worldY = 78, -- 1713
					depth = 0, -- 1714
					primary = true, -- 1715
					depthAlignTolerance = 0, -- 1716
					promptYieldRadius = 68 -- 1717
				}} -- 1717
			} -- 1717
		end -- 1717
		return { -- 1721
			actorRole = "zhoushu", -- 1722
			cue = "灯", -- 1723
			headline = "西窗灯火常明，可在柜边按 [E] 静望或随时暂歇返回", -- 1724
			urgent = false, -- 1725
			stepProgress = {current = 4, total = 4}, -- 1726
			waypoints = {} -- 1727
		} -- 1727
	end -- 1727
	return emptyGuide(p) -- 1731
end -- 211
return ____exports -- 211