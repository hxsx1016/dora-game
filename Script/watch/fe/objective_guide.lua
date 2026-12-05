-- [ts]: objective_guide.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayUnshift = ____lualib.__TS__ArrayUnshift -- 1
local ____exports = {} -- 1
local ____depth = require("Script.watch.depth") -- 10
local INTERACT_DEPTH_REACH = ____depth.INTERACT_DEPTH_REACH -- 10
local inReachDepth = ____depth.inReachDepth -- 10
local LANE_DEPTH = ____depth.LANE_DEPTH -- 10
local ____rooms = require("Script.watch.rooms") -- 11
local CULVERT = ____rooms.CULVERT -- 11
local FOREST_BURROW = ____rooms.FOREST_BURROW -- 11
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
			if b.id == id then -- 85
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
				if not e.alive then -- 106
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
				if info.warn and d < bestWarnDist then -- 109
					bestWarnDist = d -- 110
					bestWarn = info -- 111
				end -- 111
				if d < bestAnyDist then -- 113
					bestAnyDist = d -- 114
					bestAny = info -- 115
				end -- 115
			end -- 115
			::__continue10:: -- 115
			i = i + 1 -- 104
		end -- 104
	end -- 104
	if preferWarning and bestWarn ~= nil then -- 118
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
			if p.enemies[i + 1].alive then -- 128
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
		depthAlignTolerance = INTERACT_DEPTH_REACH, -- 145
		promptYieldRadius = 68 -- 146
	} -- 146
end -- 133
local function makeLaggingCompanionWaypoint(p) -- 150
	if p.childMode or p.carryOn or not p.partner.alive then -- 151
		return nil -- 151
	end -- 151
	local dist = math.abs(p.player.x - p.partner.x) -- 152
	if dist < 220 then -- 153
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
	if p.cartDocked then -- 169
		if p.run.c2Latch then -- 170
			local ____opt_1 = room.campaign -- 171
			local exit = ____opt_1 and ____opt_1.exitX -- 171
			if exit ~= nil and player.x >= exit then -- 172
				return "在棚口等小满跟上" -- 172
			end -- 172
			return "带小满沿中道往右出棚赴城门" -- 173
		end -- 173
		return showKeys and "到轮窝右侧中道，靠近连杆按 [E] 抬起门闩" or "到轮窝右侧中道，靠近连杆抬闩" -- 175
	end -- 175
	if p.gripping then -- 177
		return showKeys and "按住 [D] 将红布板车推入右侧轮窝" or "往右把车推入轮窝" -- 177
	end -- 177
	if p:cartHandleInReach() then -- 178
		return showKeys and "按 [E] 握住车柄，再向右推车入窝" or "握住车柄，往右推车" -- 178
	end -- 178
	local ____opt_3 = room.companion -- 180
	local bypass = ____opt_3 and ____opt_3.groundBypass -- 180
	if bypass ~= nil and player.x - player.w / 2 < bypass.x1 then -- 181
		if player.x + player.w / 2 <= bypass.x0 then -- 182
			return "先绕到粮袋后方远道，再向右去推板车" -- 182
		end -- 182
		return "沿粮袋后方往右走，绕过矮台再回中道寻车柄" -- 183
	end -- 183
	local track = room.cart.depth or 0 -- 185
	if not inReachDepth(player.depth, track) then -- 186
		return player.depth > track and (showKeys and "按 [S] 回到中道，找红布车左侧车柄" or "往近处回到中道，找板车左侧的车柄") or (showKeys and "按 [W] 回到中道，找红布车左侧车柄" or "往远处回到中道，找板车左侧的车柄") -- 187
	end -- 187
	local handleX = p.cartAxle + room.cart.handleOffset -- 191
	if math.abs(player.x - handleX) <= CART_REACH_HINT then -- 192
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
	if key == "tutorial" then -- 216
		local snap = p.tutorialGuide -- 217
		if snap == nil or snap.completed then -- 218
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
	if (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-hide" or p.phase == "prologue-give") then -- 232
		return emptyGuide(p) -- 233
	end -- 233
	if (key == "gate" or key == "city_night") and (p.phase == "gate-count" or p.phase == "gate-farewell" or p.phase == "gate-hand") then -- 235
		return emptyGuide(p) -- 236
	end -- 236
	if key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") then -- 238
		return emptyGuide(p) -- 239
	end -- 239
	if key == "museum" and p.phase == "museum-knock" then -- 241
		return emptyGuide(p) -- 242
	end -- 242
	if not assistHintsEnabled then -- 246
		if key == "c2-granary" then -- 247
			return { -- 248
				actorRole = role, -- 248
				cue = "", -- 248
				headline = resolveGranaryHeadline(p, false), -- 248
				urgent = false, -- 248
				waypoints = {} -- 248
			} -- 248
		end -- 248
		if p.childMode and key == "outside" and p.checkpoint < p.room.arch.x1 then -- 250
			local inArch = p.cartDocked and p.player.y <= p.room.arch.y + 22 and p.player.x >= p.room.arch.x0 + 8 -- 251
			if not inArch then -- 252
				local headline = not p.cartDocked and "红布车右边伸着车柄，前面是个空车窝。" or (p.player.y > p.room.arch.y + 22 and "车轮落进窝里，左边的石阶通向拱下。" or "拱下的铁栓收起来了，伏低身子就能过去。") -- 253
				return { -- 256
					actorRole = role, -- 256
					cue = "", -- 256
					headline = headline, -- 256
					urgent = false, -- 256
					waypoints = {} -- 256
				} -- 256
			end -- 256
		end -- 256
		if p.childMode and key == "tower" then -- 259
			if p.phase == "tower-wait" then -- 260
				return { -- 260
					actorRole = role, -- 260
					cue = "", -- 260
					headline = "木门里透出灯光，照旧轻敲两下。", -- 260
					urgent = false, -- 260
					waypoints = {} -- 260
				} -- 260
			end -- 260
			if p.phase == "tower-enter" then -- 261
				return { -- 261
					actorRole = role, -- 261
					cue = "", -- 261
					headline = "跨过门槛，走向值夜桌。", -- 261
					urgent = false, -- 261
					waypoints = {} -- 261
				} -- 261
			end -- 261
			if p.phase == "tower-desk" then -- 262
				return { -- 262
					actorRole = role, -- 262
					cue = "", -- 262
					headline = "将红布袋、铜腰牌与纸条轻放案前。", -- 262
					urgent = false, -- 262
					waypoints = {} -- 262
				} -- 262
			end -- 262
		end -- 262
		return emptyGuide(p) -- 264
	end -- 264
	if not p.childMode and p.escort.state == "frozen" and key ~= "prologue" and key ~= "gate" then -- 268
		return { -- 269
			actorRole = "zhoushu", -- 270
			cue = "危", -- 271
			headline = "小满受惊停步 —— 走近按 [E] 轻敲两下安抚她", -- 272
			urgent = true, -- 273
			waypoints = {makeFrozenCompanionWaypoint(p)} -- 274
		} -- 274
	end -- 274
	if key == "prologue" then -- 279
		if p.phase == "prologue-escape" then -- 280
			local cabX = p.ox + PROLOGUE_CABINET_LOCAL_X -- 281
			return { -- 282
				actorRole = "xiaoman", -- 283
				cue = "危", -- 284
				headline = "快向右奔跑躲进倒柜后方！", -- 285
				urgent = true, -- 286
				stepProgress = {current = 1, total = 3}, -- 287
				waypoints = {{ -- 288
					id = "prologue_cabinet", -- 289
					label = "倒柜躲避", -- 290
					category = "defend", -- 291
					worldX = cabX, -- 292
					worldY = 42, -- 293
					depth = 0, -- 294
					primary = true, -- 295
					urgent = true, -- 296
					groundRingRadius = 18, -- 297
					groundY = 0, -- 298
					depthAlignTolerance = 0, -- 299
					promptYieldRadius = 40 -- 300
				}} -- 300
			} -- 300
		end -- 300
		local wellUnlocked = p.run.archive.childCleared and p.run.archive.soldierCleared and not p.run.archive.museumSeen -- 304
		if p.phase == "prologue-wait" then -- 305
			local wps = {{ -- 306
				id = "prologue_give", -- 307
				label = "倒柜后小满", -- 308
				category = "interact", -- 309
				worldX = p.partner.x, -- 310
				worldY = p.partner.y + p.partner.h + 24, -- 311
				depth = p.partner.depth, -- 312
				primary = true, -- 313
				depthAlignTolerance = INTERACT_DEPTH_REACH, -- 314
				promptYieldRadius = 56 -- 315
			}} -- 315
			if wellUnlocked then -- 317
				wps[#wps + 1] = { -- 318
					id = "prologue_well", -- 319
					label = "后院旧井", -- 320
					category = "interact", -- 321
					worldX = p.ox + 430, -- 322
					worldY = 36, -- 323
					depth = 0, -- 324
					primary = false, -- 325
					groundRingRadius = 28, -- 326
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 327
					promptYieldRadius = 62 -- 328
				} -- 328
			end -- 328
			return { -- 331
				actorRole = "zhoushu", -- 332
				cue = "行", -- 333
				headline = "按 [W/S] 绕过倒柜走近小满，按 [E] 递出红布袋与铜腰牌", -- 334
				urgent = false, -- 335
				stepProgress = {current = 2, total = 3}, -- 336
				waypoints = wps -- 337
			} -- 337
		end -- 337
		local wps = {{ -- 340
			id = "prologue_exit", -- 341
			label = "院门出口", -- 342
			category = "move", -- 343
			worldX = p.ox + 660, -- 344
			worldY = 74, -- 345
			depth = 0, -- 346
			primary = true, -- 347
			depthAlignTolerance = 0, -- 348
			promptYieldRadius = 56 -- 349
		}} -- 349
		if wellUnlocked then -- 351
			wps[#wps + 1] = { -- 352
				id = "prologue_well", -- 353
				label = "后院旧井", -- 354
				category = "interact", -- 355
				worldX = p.ox + 430, -- 356
				worldY = 36, -- 357
				depth = 0, -- 358
				primary = false, -- 359
				groundRingRadius = 28, -- 360
				depthAlignTolerance = INTERACT_DEPTH_REACH, -- 361
				promptYieldRadius = 62 -- 362
			} -- 362
		end -- 362
		return { -- 365
			actorRole = "zhoushu", -- 366
			cue = "行", -- 367
			headline = "带小满向右穿过院门柱，前往城中街道", -- 368
			urgent = false, -- 369
			stepProgress = {current = 3, total = 3}, -- 370
			waypoints = wps -- 371
		} -- 371
	end -- 371
	if key == "street" then -- 376
		local enemy = findNearestAliveEnemy(p, true) -- 377
		if enemy ~= nil then -- 378
			return { -- 379
				actorRole = "zhoushu", -- 380
				cue = enemy.warn and "警" or "战", -- 381
				headline = enemy.warn and "倭寇举铳 —— 贴柜台按住 [SHIFT] 挡弹或先手击倒" or "左键瞄射街心敌兵，[W/S] 切换前后车道借掩体推进", -- 382
				urgent = enemy.warn, -- 385
				stepProgress = {current = 1, total = 2}, -- 386
				waypoints = {{ -- 387
					id = "street_enemy", -- 388
					label = enemy.warn and "举铳敌兵" or "街心敌兵", -- 389
					category = "combat", -- 390
					worldX = enemy.x, -- 391
					worldY = enemy.y + enemy.h + 22, -- 392
					depth = enemy.depth, -- 393
					primary = true, -- 394
					urgent = enemy.warn, -- 395
					depthAlignTolerance = 0, -- 396
					promptYieldRadius = 0 -- 397
				}} -- 397
			} -- 397
		end -- 397
		local wps = {{ -- 401
			id = "street_exit", -- 402
			label = "检查站入口", -- 403
			category = "move", -- 404
			worldX = p.ox + 900, -- 405
			worldY = 76, -- 406
			depth = 0, -- 407
			primary = true, -- 408
			depthAlignTolerance = 0 -- 409
		}} -- 409
		local lag = makeLaggingCompanionWaypoint(p) -- 411
		if lag ~= nil then -- 412
			wps[#wps + 1] = lag -- 412
		end -- 412
		return { -- 413
			actorRole = "zhoushu", -- 414
			cue = "行", -- 415
			headline = "带小满从右侧门洞前往检查站", -- 416
			urgent = false, -- 417
			stepProgress = {current = 2, total = 2}, -- 418
			waypoints = wps -- 419
		} -- 419
	end -- 419
	if key == "checkpoint" then -- 423
		if not p.cartDocked then -- 424
			local handleX = p.cartAxle + p.room.cart.handleOffset -- 425
			local trackDepth = p.room.cart.depth or 0 -- 426
			if p.gripping then -- 427
				return { -- 428
					actorRole = "zhoushu", -- 429
					cue = "机", -- 430
					headline = "持续按住 [E]+[D] 将红布板车推入右侧装卸窝", -- 431
					urgent = false, -- 432
					stepProgress = {current = 1, total = 2}, -- 433
					waypoints = {{ -- 434
						id = "cp_dock", -- 435
						label = "装卸轮窝", -- 436
						category = "interact", -- 437
						worldX = p.room.cart.endX, -- 438
						worldY = p.room.cart.baseY + 28, -- 439
						depth = trackDepth, -- 440
						primary = true, -- 441
						groundRingRadius = 34, -- 442
						groundY = p.room.cart.baseY, -- 443
						depthAlignTolerance = 0, -- 444
						promptYieldRadius = 0 -- 445
					}} -- 445
				} -- 445
			end -- 445
			return { -- 449
				actorRole = "zhoushu", -- 450
				cue = "机", -- 451
				headline = "走到红布板车左柄处，按住 [E]+[D] 推入装卸窝", -- 452
				urgent = false, -- 453
				stepProgress = {current = 1, total = 2}, -- 454
				waypoints = {{ -- 455
					id = "cp_cart", -- 456
					label = "红布车左柄", -- 457
					category = "interact", -- 458
					worldX = handleX, -- 459
					worldY = p.room.cart.baseY + p.room.cart.bodyH + 26, -- 460
					depth = trackDepth, -- 461
					primary = true, -- 462
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 463
					promptYieldRadius = 68 -- 464
				}} -- 464
			} -- 464
		end -- 464
		local wps = {{ -- 468
			id = "cp_exit", -- 469
			label = "检查站出口", -- 470
			category = "move", -- 471
			worldX = p.ox + 860, -- 472
			worldY = 74, -- 473
			depth = 0, -- 474
			primary = true, -- 475
			depthAlignTolerance = 0 -- 476
		}} -- 476
		local lag = makeLaggingCompanionWaypoint(p) -- 478
		if lag ~= nil then -- 479
			wps[#wps + 1] = lag -- 479
		end -- 479
		return { -- 480
			actorRole = "zhoushu", -- 481
			cue = "行", -- 482
			headline = "车轮落窝，带小满向右离开检查站", -- 483
			urgent = false, -- 484
			stepProgress = {current = 2, total = 2}, -- 485
			waypoints = wps -- 486
		} -- 486
	end -- 486
	if key == "s1-crossroad" then -- 491
		local ____opt_5 = p.room.campaign -- 492
		local exitX = ____opt_5 and ____opt_5.exitX or p.ox + 1500 -- 492
		local enemy = findNearestAliveEnemy(p, true) -- 493
		if enemy ~= nil and p.player.x < exitX - 240 then -- 494
			return { -- 495
				actorRole = "zhoushu", -- 496
				cue = enemy.warn and "警" or "战", -- 497
				headline = enemy.warn and "敌兵举铳预警 —— 贴掩体按住 [SHIFT] 挡弹，或先手射击击倒" or "借柜台与前后车道推进，瞄准清除前方街角敌兵", -- 498
				urgent = enemy.warn, -- 501
				stepProgress = {current = 1, total = 2}, -- 502
				waypoints = {{ -- 503
					id = "s1_enemy", -- 504
					label = enemy.warn and "举铳敌兵" or "街角敌兵", -- 505
					category = "combat", -- 506
					worldX = enemy.x, -- 507
					worldY = enemy.y + enemy.h + 22, -- 508
					depth = enemy.depth, -- 509
					primary = true, -- 510
					urgent = enemy.warn, -- 511
					depthAlignTolerance = 0, -- 512
					promptYieldRadius = 0 -- 513
				}} -- 513
			} -- 513
		end -- 513
		local wps = {{ -- 517
			id = "s1_exit", -- 518
			label = "街尾门柱", -- 519
			category = "move", -- 520
			worldX = exitX, -- 521
			worldY = 78, -- 522
			depth = 0, -- 523
			primary = true, -- 524
			depthAlignTolerance = 0 -- 525
		}} -- 525
		local lag = makeLaggingCompanionWaypoint(p) -- 527
		if lag ~= nil then -- 528
			wps[#wps + 1] = lag -- 528
		end -- 528
		return { -- 529
			actorRole = "zhoushu", -- 530
			cue = "行", -- 531
			headline = "街道已通，带小满向右穿过街尾门柱前往布行", -- 532
			urgent = false, -- 533
			stepProgress = {current = 2, total = 2}, -- 534
			waypoints = wps -- 535
		} -- 535
	end -- 535
	if key == "s2-drygoods" then -- 540
		local ____opt_7 = p.room.campaign -- 541
		local exitX = ____opt_7 and ____opt_7.exitX or p.ox + 1740 -- 541
		local ____opt_9 = p.run.props.s2_board -- 542
		local boardOpened = (____opt_9 and ____opt_9.broken) == true -- 542
		local boardBox = findBoxById(p, "s2_board") -- 543
		local isDrygoods = p.run.route == "drygoods" or not boardOpened and p.player.depth >= 12 and p.player.x < (boardBox and boardBox.cx or p.ox + 720) -- 544
		if not boardOpened and isDrygoods and boardBox ~= nil then -- 546
			return { -- 547
				actorRole = "zhoushu", -- 548
				cue = "机", -- 549
				headline = "沿远道绕至布行窗板背后，按 [E] 放下窗板接应小满", -- 550
				urgent = false, -- 551
				stepProgress = {current = 1, total = 2}, -- 552
				waypoints = {{ -- 553
					id = "s2_board", -- 554
					label = "布行窗板", -- 555
					category = "interact", -- 556
					worldX = boardBox.cx, -- 557
					worldY = boardBox.y1 + 16, -- 558
					depth = boardBox.depth, -- 559
					primary = true, -- 560
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 561
					promptYieldRadius = 58 -- 562
				}} -- 562
			} -- 562
		end -- 562
		local enemy = findNearestAliveEnemy(p, true) -- 567
		if enemy ~= nil and p.player.x < exitX - 240 then -- 568
			local wps = {{ -- 569
				id = "s2_enemy", -- 570
				label = enemy.warn and "举铳敌兵" or "装卸面敌兵", -- 571
				category = "combat", -- 572
				worldX = enemy.x, -- 573
				worldY = enemy.y + enemy.h + 22, -- 574
				depth = enemy.depth, -- 575
				primary = true, -- 576
				urgent = enemy.warn, -- 577
				depthAlignTolerance = 0, -- 578
				promptYieldRadius = 0 -- 579
			}} -- 579
			if not boardOpened and boardBox ~= nil and p.player.x < boardBox.cx + 120 then -- 581
				wps[#wps + 1] = { -- 582
					id = "s2_board_opt", -- 583
					label = "远道窗板", -- 584
					category = "interact", -- 585
					worldX = boardBox.cx, -- 586
					worldY = boardBox.y1 + 16, -- 587
					depth = boardBox.depth, -- 588
					primary = false, -- 589
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 590
					promptYieldRadius = 58 -- 591
				} -- 591
			end -- 591
			return { -- 594
				actorRole = "zhoushu", -- 595
				cue = enemy.warn and "警" or "战", -- 596
				headline = enemy.warn and "敌兵举铳 —— 贴石柱或摊挡按住 [SHIFT] 挡弹，或先手反击" or "突破装卸面敌兵（也可走远道放窗板掩护），向牌楼推进", -- 597
				urgent = enemy.warn, -- 600
				stepProgress = {current = boardOpened and 2 or 1, total = 2}, -- 601
				waypoints = wps -- 602
			} -- 602
		end -- 602
		local wps = {{ -- 606
			id = "s2_exit", -- 607
			label = "牌楼出口", -- 608
			category = "move", -- 609
			worldX = exitX, -- 610
			worldY = 82, -- 611
			depth = 0, -- 612
			primary = true, -- 613
			depthAlignTolerance = 0 -- 614
		}} -- 614
		local lag = makeLaggingCompanionWaypoint(p) -- 616
		if lag ~= nil then -- 617
			wps[#wps + 1] = lag -- 617
		end -- 617
		return { -- 618
			actorRole = "zhoushu", -- 619
			cue = "行", -- 620
			headline = "带小满向右穿过右侧牌楼，进入后巷", -- 621
			urgent = false, -- 622
			stepProgress = {current = 2, total = 2}, -- 623
			waypoints = wps -- 624
		} -- 624
	end -- 624
	if key == "s3-archway" then -- 629
		local ____opt_13 = p.room.campaign -- 630
		local exitX = ____opt_13 and ____opt_13.exitX or p.ox + 1320 -- 630
		local enemy = findNearestAliveEnemy(p, true) -- 631
		if enemy ~= nil and p.player.x < exitX - 200 then -- 632
			return { -- 633
				actorRole = "zhoushu", -- 634
				cue = enemy.warn and "警" or "战", -- 635
				headline = enemy.warn and "高处火器手举铳 —— 贴粮袋按住 [SHIFT] 挡弹或反击" or "借粮袋与装卸坡清除后巷敌兵，前往候检门", -- 636
				urgent = enemy.warn, -- 639
				stepProgress = {current = 1, total = 2}, -- 640
				waypoints = {{ -- 641
					id = "s3_enemy", -- 642
					label = enemy.warn and "举铳敌兵" or "后巷敌兵", -- 643
					category = "combat", -- 644
					worldX = enemy.x, -- 645
					worldY = enemy.y + enemy.h + 22, -- 646
					depth = enemy.depth, -- 647
					primary = true, -- 648
					urgent = enemy.warn, -- 649
					depthAlignTolerance = 0, -- 650
					promptYieldRadius = 0 -- 651
				}} -- 651
			} -- 651
		end -- 651
		local wps = {{ -- 655
			id = "s3_exit", -- 656
			label = "候检门出口", -- 657
			category = "move", -- 658
			worldX = exitX, -- 659
			worldY = 82, -- 660
			depth = 0, -- 661
			primary = true, -- 662
			depthAlignTolerance = 0 -- 663
		}} -- 663
		local lag = makeLaggingCompanionWaypoint(p) -- 665
		if lag ~= nil then -- 666
			wps[#wps + 1] = lag -- 666
		end -- 666
		return { -- 667
			actorRole = "zhoushu", -- 668
			cue = "行", -- 669
			headline = "与小满汇合，向右穿过候检门进入候检院", -- 670
			urgent = false, -- 671
			stepProgress = {current = 2, total = 2}, -- 672
			waypoints = wps -- 673
		} -- 673
	end -- 673
	if key == "c1-yard" then -- 678
		local ____opt_15 = p.room.campaign -- 679
		local exitX = ____opt_15 and ____opt_15.exitX or p.ox + 1860 -- 679
		if not p.run.c1Latch then -- 680
			local latchBox = findBoxById(p, "c1_latch") -- 681
			local lx = latchBox and latchBox.cx or p.ox + 1770 -- 682
			local ly = (latchBox and latchBox.y1 or 64) + 16 -- 683
			local lDepth = latchBox and latchBox.depth or LANE_DEPTH.upper -- 684
			local enemy = findNearestAliveEnemy(p, true) -- 685
			local wps = {{ -- 686
				id = "c1_latch", -- 687
				label = "门背横闩", -- 688
				category = "interact", -- 689
				worldX = lx, -- 690
				worldY = ly, -- 691
				depth = lDepth, -- 692
				primary = true, -- 693
				depthAlignTolerance = INTERACT_DEPTH_REACH, -- 694
				promptYieldRadius = 64 -- 695
			}} -- 695
			if enemy ~= nil and math.abs(enemy.x - p.player.x) < 340 then -- 697
				wps[#wps + 1] = { -- 698
					id = "c1_enemy", -- 699
					label = enemy.warn and "举铳敌兵" or "截断敌兵", -- 700
					category = "combat", -- 701
					worldX = enemy.x, -- 702
					worldY = enemy.y + enemy.h + 20, -- 703
					depth = enemy.depth, -- 704
					primary = false, -- 705
					urgent = enemy.warn, -- 706
					depthAlignTolerance = 0, -- 707
					promptYieldRadius = 0 -- 708
				} -- 708
			end -- 708
			local nearDoor = math.abs(p.player.x - lx) < 220 -- 711
			return { -- 712
				actorRole = "zhoushu", -- 713
				cue = enemy and enemy.warn and "警" or "机", -- 714
				headline = enemy and enemy.warn and "敌兵举铳 —— 贴查验台按住 [SHIFT] 挡弹或击倒，再去远道抬闩" or (nearDoor and "绕到侧门远道背面，按 [E] 抬起门背横闩" or "穿过队栏与查验台，去最右侧远道侧门背面按 [E] 抬起横闩"), -- 715
				urgent = (enemy and enemy.warn) == true, -- 720
				stepProgress = {current = 1, total = 2}, -- 721
				waypoints = wps -- 722
			} -- 722
		end -- 722
		local wps = {{ -- 725
			id = "c1_exit", -- 726
			label = "军粮棚入口", -- 727
			category = "move", -- 728
			worldX = exitX, -- 729
			worldY = 82, -- 730
			depth = 0, -- 731
			primary = true, -- 732
			depthAlignTolerance = 0 -- 733
		}} -- 733
		local lag = makeLaggingCompanionWaypoint(p) -- 735
		if lag ~= nil then -- 736
			wps[#wps + 1] = lag -- 736
		end -- 736
		return { -- 737
			actorRole = "zhoushu", -- 738
			cue = "行", -- 739
			headline = "侧门已开，带小满向右穿过门洞进入军粮棚", -- 740
			urgent = false, -- 741
			stepProgress = {current = 2, total = 2}, -- 742
			waypoints = wps -- 743
		} -- 743
	end -- 743
	if key == "c2-granary" then -- 748
		local ____opt_29 = p.room.campaign -- 749
		local exitX = ____opt_29 and ____opt_29.exitX or p.ox + 1700 -- 749
		local headline = resolveGranaryHeadline(p, true) -- 750
		if not p.cartDocked then -- 751
			local handleX = p.cartAxle + p.room.cart.handleOffset -- 752
			local trackDepth = p.room.cart.depth or 0 -- 753
			local wps = {} -- 754
			if p.gripping then -- 755
				wps[#wps + 1] = { -- 756
					id = "c2_dock", -- 757
					label = "板车轮窝", -- 758
					category = "interact", -- 759
					worldX = p.room.cart.endX, -- 760
					worldY = p.room.cart.baseY + 28, -- 761
					depth = trackDepth, -- 762
					primary = true, -- 763
					groundRingRadius = 34, -- 764
					groundY = p.room.cart.baseY, -- 765
					depthAlignTolerance = 0, -- 766
					promptYieldRadius = 0 -- 767
				} -- 767
			else -- 767
				wps[#wps + 1] = { -- 770
					id = "c2_cart_handle", -- 771
					label = "红布车左柄", -- 772
					category = "interact", -- 773
					worldX = handleX, -- 774
					worldY = p.room.cart.baseY + p.room.cart.bodyH + 28, -- 775
					depth = trackDepth, -- 776
					primary = true, -- 777
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 778
					promptYieldRadius = 68 -- 779
				} -- 779
				local ____opt_31 = p.run.props.c2_curtain -- 781
				local curtainDone = (____opt_31 and ____opt_31.revealed) == true -- 781
				local postBox = findBoxById(p, "c2_post") -- 782
				if not curtainDone and postBox ~= nil and p.player.x > p.ox + 860 then -- 783
					wps[#wps + 1] = { -- 784
						id = "c2_curtain_post", -- 785
						label = "远柱放帘", -- 786
						category = "interact", -- 787
						worldX = postBox.cx, -- 788
						worldY = 84, -- 789
						depth = postBox.depth, -- 790
						primary = false, -- 791
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 792
						promptYieldRadius = 58 -- 793
					} -- 793
				end -- 793
			end -- 793
			return { -- 797
				actorRole = "zhoushu", -- 798
				cue = "机", -- 799
				headline = headline, -- 800
				urgent = false, -- 801
				stepProgress = {current = 1, total = 3}, -- 802
				waypoints = wps -- 803
			} -- 803
		end -- 803
		if not p.run.c2Latch then -- 806
			local latchBox = findBoxById(p, "c2_latch") -- 807
			return { -- 808
				actorRole = "zhoushu", -- 809
				cue = "机", -- 810
				headline = headline, -- 811
				urgent = false, -- 812
				stepProgress = {current = 2, total = 3}, -- 813
				waypoints = {{ -- 814
					id = "c2_latch", -- 815
					label = "连杆门闩", -- 816
					category = "interact", -- 817
					worldX = latchBox and latchBox.cx or p.ox + 1575, -- 818
					worldY = (latchBox and latchBox.y1 or 64) + 18, -- 819
					depth = latchBox and latchBox.depth or 0, -- 820
					primary = true, -- 821
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 822
					promptYieldRadius = 58 -- 823
				}} -- 823
			} -- 823
		end -- 823
		local wps = {{ -- 827
			id = "c2_exit", -- 828
			label = "棚尾城门", -- 829
			category = "move", -- 830
			worldX = exitX, -- 831
			worldY = 82, -- 832
			depth = 0, -- 833
			primary = true, -- 834
			depthAlignTolerance = 0 -- 835
		}} -- 835
		local lag = makeLaggingCompanionWaypoint(p) -- 837
		if lag ~= nil then -- 838
			wps[#wps + 1] = lag -- 838
		end -- 838
		return { -- 839
			actorRole = "zhoushu", -- 840
			cue = "行", -- 841
			headline = headline, -- 842
			urgent = false, -- 843
			stepProgress = {current = 3, total = 3}, -- 844
			waypoints = wps -- 845
		} -- 845
	end -- 845
	if key == "gate" then -- 850
		local ____opt_39 = p.room.story -- 851
		local g = ____opt_39 and ____opt_39.gate -- 851
		local winchX = g and g.winchX or p.ox + 118 -- 852
		local doorX = g and g.doorX or p.ox + 860 -- 853
		local exitX = g and g.exitX or p.ox + 990 -- 854
		if p.phase == "gate-idle" then -- 855
			local partnerReady = p:isGatePartnerReady() -- 856
			local nearWinch = p:isNearGateWinchZone() -- 857
			local atWinch = p:isAtGateWinch() -- 858
			local needReturn = not p.gateNeedConfirm and partnerReady and not atWinch -- 859
			local urgent = p.gateNeedConfirm or needReturn -- 860
			local headline = p.gateNeedConfirm and (nearWinch and "按 [E] 确认重新开启 45 秒守门" or "回到左侧绞盘处按 [E] 重新开启 45 秒守门") or (needReturn and "小满已到门洞 —— 速回左侧绞盘中道（或近处按 [E]）开启守点" or "守在左侧绞盘，待小满至右侧门洞即开启 45 秒守点") -- 861
			return { -- 866
				actorRole = "zhoushu", -- 867
				cue = p.gateNeedConfirm and "警" or "守", -- 868
				headline = headline, -- 869
				urgent = urgent, -- 870
				stepProgress = {current = 1, total = 3}, -- 871
				waypoints = {{ -- 872
					id = "gate_winch", -- 873
					label = needReturn and "速回绞盘" or "绞盘就位", -- 874
					category = "defend", -- 875
					worldX = winchX, -- 876
					worldY = 66, -- 877
					depth = 0, -- 878
					primary = true, -- 879
					urgent = urgent, -- 880
					groundRingRadius = 34, -- 881
					groundY = 0, -- 882
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 883
					promptYieldRadius = 56 -- 884
				}} -- 884
			} -- 884
		end -- 884
		if p.phase == "gate-hold" then -- 888
			local enemy = findNearestAliveEnemy(p, true) -- 889
			local hasAlive = enemy ~= nil -- 890
			local threatened = enemy ~= nil and enemy.warn -- 891
			local wrongSide = p.coverHug and hasAlive and not p.coverBlocking -- 892
			local wps = {} -- 893
			if enemy ~= nil then -- 894
				wps[#wps + 1] = { -- 895
					id = "gate_enemy", -- 896
					label = threatened and "举铳来敌" or "来犯敌兵", -- 897
					category = "combat", -- 898
					worldX = enemy.x, -- 899
					worldY = enemy.y + enemy.h + 22, -- 900
					depth = enemy.depth, -- 901
					primary = true, -- 902
					urgent = threatened, -- 903
					depthAlignTolerance = 0, -- 904
					promptYieldRadius = 0 -- 905
				} -- 905
			end -- 905
			if wrongSide or not p.coverHug then -- 908
				wps[#wps + 1] = { -- 909
					id = "gate_barricade", -- 910
					label = "街垒左侧掩体", -- 911
					category = "defend", -- 912
					worldX = p.ox + 502, -- 913
					worldY = 52, -- 914
					depth = 0, -- 915
					primary = enemy == nil, -- 916
					urgent = wrongSide, -- 917
					groundRingRadius = 20, -- 918
					groundY = 0, -- 919
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 920
					promptYieldRadius = 68 -- 921
				} -- 921
			end -- 921
			local headline = threatened and "倭寇举铳 —— 贴街垒按住 [SHIFT] 挡弹或先手击倒！" or (wrongSide and "背向来敌无法挡弹 —— 换到街垒左侧贴靠挡弹！" or "贴街垒按住 [SHIFT] 挡弹并瞄射守满 45 秒（血量决定分岔）") -- 924
			return { -- 929
				actorRole = "zhoushu", -- 930
				cue = (threatened or wrongSide) and "警" or "守", -- 931
				headline = headline, -- 932
				urgent = threatened or wrongSide, -- 933
				stepProgress = {current = 2, total = 3}, -- 934
				waypoints = wps -- 935
			} -- 935
		end -- 935
		if p.phase == "gate-send" then -- 938
			return { -- 939
				actorRole = "zhoushu", -- 940
				cue = "行", -- 941
				headline = "守满了！快走到右侧城门洞按 [E] 送小满出城", -- 942
				urgent = true, -- 943
				stepProgress = {current = 3, total = 3}, -- 944
				waypoints = {{ -- 945
					id = "gate_door", -- 946
					label = "城门洞送别", -- 947
					category = "interact", -- 948
					worldX = doorX, -- 949
					worldY = 94, -- 950
					depth = 0, -- 951
					primary = true, -- 952
					urgent = true, -- 953
					groundRingRadius = 36, -- 954
					groundY = 0, -- 955
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 956
					promptYieldRadius = 64 -- 957
				}} -- 957
			} -- 957
		end -- 957
		if p.phase == "gate-wait" then -- 961
			return { -- 962
				actorRole = "xiaoman", -- 963
				cue = "牵", -- 964
				headline = "门后传来两下轻叩 —— 持续按住 [E] 伸手牵起周戍（勿松手）", -- 965
				urgent = true, -- 966
				waypoints = {{ -- 967
					id = "gate_hand", -- 968
					label = "伸手牵起", -- 969
					category = "interact", -- 970
					worldX = doorX + 30, -- 971
					worldY = 84, -- 972
					depth = 0, -- 973
					primary = true, -- 974
					urgent = true, -- 975
					depthAlignTolerance = 0, -- 976
					promptYieldRadius = 80 -- 977
				}} -- 977
			} -- 977
		end -- 977
		return { -- 981
			actorRole = role, -- 982
			cue = "行", -- 983
			headline = "沿门外小道向右走出城门", -- 984
			urgent = false, -- 985
			waypoints = {{ -- 986
				id = "gate_exit", -- 987
				label = "门外小道", -- 988
				category = "move", -- 989
				worldX = exitX, -- 990
				worldY = 74, -- 991
				depth = 0, -- 992
				primary = true, -- 993
				depthAlignTolerance = 0 -- 994
			}} -- 994
		} -- 994
	end -- 994
	if key == "gatepath" then -- 1000
		local ____opt_47 = p.room.story -- 1001
		local gp = ____opt_47 and ____opt_47.gatepath -- 1001
		local carryX = gp and gp.carryX or p.ox + 840 -- 1002
		local exitX = gp and gp.exitX or p.ox + 980 -- 1003
		if not p.carryOn then -- 1004
			local carryRingR = 22 -- 1005
			local stair = p.room.stairs[1] -- 1006
			local platformY = stair ~= nil and stair.y1 or 48 -- 1007
			return { -- 1008
				actorRole = "zhoushu", -- 1009
				cue = "行", -- 1010
				headline = "牵起小满沿巷路向右，踏上高石阶背起她", -- 1011
				urgent = false, -- 1012
				stepProgress = {current = 1, total = 2}, -- 1013
				waypoints = {{ -- 1014
					id = "gp_carry", -- 1015
					label = "高石阶前", -- 1016
					category = "move", -- 1017
					worldX = carryX + carryRingR, -- 1018
					worldY = platformY + 48, -- 1019
					depth = 0, -- 1020
					primary = true, -- 1021
					groundRingRadius = carryRingR, -- 1022
					groundY = platformY, -- 1023
					depthAlignTolerance = 0 -- 1024
				}} -- 1024
			} -- 1024
		end -- 1024
		return { -- 1028
			actorRole = "zhoushu", -- 1029
			cue = "行", -- 1030
			headline = "背起小满踏上高石阶，从平台尽头启程护送", -- 1031
			urgent = false, -- 1032
			stepProgress = {current = 2, total = 2}, -- 1033
			waypoints = {{ -- 1034
				id = "gp_exit", -- 1035
				label = "山路入口", -- 1036
				category = "move", -- 1037
				worldX = exitX, -- 1038
				worldY = 94, -- 1039
				depth = 0, -- 1040
				primary = true, -- 1041
				depthAlignTolerance = 0 -- 1042
			}} -- 1042
		} -- 1042
	end -- 1042
	if key == "escort1" or key == "escort2" or key == "escort3" or key == "escort4" or key == "escort5" then -- 1048
		local ____opt_53 = p.room.campaign -- 1049
		local exitX = ____opt_53 and ____opt_53.exitX or p.room.maxX - 100 -- 1049
		if key == "escort3" then -- 1052
			local crafted = p.craftBench.firstCraftDone -- 1053
			local benchBox = findBoxById(p, "e3_bench") -- 1054
			local benchX = benchBox and benchBox.cx or p.ox + 620 -- 1055
			local benchDepth = benchBox and benchBox.depth or 16 -- 1056
			if not crafted then -- 1057
				return { -- 1058
					actorRole = "zhoushu", -- 1059
					cue = "机", -- 1060
					headline = p:inCraftBenchReach() and "按 [E] 打开安全工台，使用筹码改制专属火铳" or "走到山腰安全工台旁按 [E] 改制武器", -- 1061
					urgent = false, -- 1064
					stepProgress = {current = 1, total = 2}, -- 1065
					waypoints = {{ -- 1066
						id = "e3_bench", -- 1067
						label = "安全工台", -- 1068
						category = "interact", -- 1069
						worldX = benchX, -- 1070
						worldY = 66, -- 1071
						depth = benchDepth, -- 1072
						primary = true, -- 1073
						groundRingRadius = 36, -- 1074
						groundY = 0, -- 1075
						depthAlignTolerance = 0, -- 1076
						promptYieldRadius = 72 -- 1077
					}} -- 1077
				} -- 1077
			end -- 1077
			local wps = {{ -- 1081
				id = "e3_exit", -- 1082
				label = "出站门柱", -- 1083
				category = "move", -- 1084
				worldX = exitX, -- 1085
				worldY = 82, -- 1086
				depth = 0, -- 1087
				primary = true, -- 1088
				depthAlignTolerance = 0 -- 1089
			}} -- 1089
			local target = findNearestAliveEnemy(p, false) -- 1091
			if target ~= nil then -- 1092
				wps[#wps + 1] = { -- 1093
					id = "e3_target", -- 1094
					label = "试射木靶", -- 1095
					category = "combat", -- 1096
					worldX = target.x, -- 1097
					worldY = target.y + target.h + 18, -- 1098
					depth = target.depth, -- 1099
					primary = false, -- 1100
					depthAlignTolerance = 0 -- 1101
				} -- 1101
			end -- 1101
			return { -- 1104
				actorRole = "zhoushu", -- 1105
				cue = "行", -- 1106
				headline = "改制完成！可对右侧木靶试射新枪，随后向右出站再背小满", -- 1107
				urgent = false, -- 1108
				stepProgress = {current = 2, total = 2}, -- 1109
				waypoints = wps -- 1110
			} -- 1110
		end -- 1110
		local enemy = findNearestAliveEnemy(p, true) -- 1115
		local aliveCount = countAliveEnemies(p) -- 1116
		local wps = {} -- 1117
		if key == "escort2" and #p.pickups > 0 then -- 1120
			local bestPk = p.pickups[1] -- 1121
			local bestD = 1000000000 -- 1122
			local pi = 0 -- 1123
			do -- 1123
				pi = 0 -- 1124
				while pi < #p.pickups do -- 1124
					do -- 1124
						local pk = p.pickups[pi + 1] -- 1125
						if pk.kind ~= "wood" and pk.kind ~= "bell" then -- 1126
							goto __continue99 -- 1126
						end -- 1126
						local d = math.abs(pk.x - p.player.x) -- 1127
						if d < bestD then -- 1128
							bestD = d -- 1129
							bestPk = pk -- 1130
						end -- 1130
					end -- 1130
					::__continue99:: -- 1130
					pi = pi + 1 -- 1124
				end -- 1124
			end -- 1124
			if bestPk ~= nil and (bestPk.kind == "wood" or bestPk.kind == "bell") then -- 1133
				wps[#wps + 1] = { -- 1134
					id = "e2_pk_" .. bestPk.id, -- 1135
					label = bestPk.kind == "bell" and "铃纹筹" or "木纹筹", -- 1136
					category = "interact", -- 1137
					worldX = bestPk.x, -- 1138
					worldY = bestPk.y + 34, -- 1139
					depth = bestPk.depth or 0, -- 1140
					primary = false, -- 1141
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1142
					promptYieldRadius = 48 -- 1143
				} -- 1143
			end -- 1143
		end -- 1143
		local exitLabel = key == "escort5" and "北塔门前" or (key == "escort2" and "粮棚出口" or "安全出口") -- 1148
		local exitWp = { -- 1149
			id = key .. "_exit", -- 1150
			label = exitLabel, -- 1151
			category = "move", -- 1152
			worldX = exitX, -- 1153
			worldY = 82, -- 1154
			depth = 0, -- 1155
			primary = true, -- 1156
			depthAlignTolerance = 0 -- 1157
		} -- 1157
		__TS__ArrayUnshift(wps, exitWp) -- 1159
		if enemy ~= nil and enemy.warn then -- 1161
			wps[#wps + 1] = { -- 1162
				id = key .. "_warn_enemy", -- 1163
				label = "举铳敌兵", -- 1164
				category = "combat", -- 1165
				worldX = enemy.x, -- 1166
				worldY = enemy.y + enemy.h + 22, -- 1167
				depth = enemy.depth, -- 1168
				primary = false, -- 1169
				urgent = true, -- 1170
				depthAlignTolerance = 0 -- 1171
			} -- 1171
			return { -- 1173
				actorRole = "zhoushu", -- 1174
				cue = "警", -- 1175
				headline = "敌兵举铳 —— 贴掩体按住 [SHIFT] 挡弹或翻滚避开，按 [Q] 可慢时换弹", -- 1176
				urgent = true, -- 1177
				waypoints = wps -- 1178
			} -- 1178
		end -- 1178
		if p.reloadOpen then -- 1182
			return { -- 1183
				actorRole = "zhoushu", -- 1184
				cue = "弹", -- 1185
				headline = "慢时换弹：从左下起点一笔连至右上复位（经铃纹/灯纹获特效）", -- 1186
				urgent = false, -- 1187
				waypoints = {} -- 1188
			} -- 1188
		end -- 1188
		if key == "escort2" and #p.pickups > 0 then -- 1192
			return { -- 1193
				actorRole = "zhoushu", -- 1194
				cue = "筹", -- 1195
				headline = "背负小满沿途拾取木纹筹与铃纹筹（下段工台改制用），向右出棚", -- 1196
				urgent = false, -- 1197
				waypoints = wps -- 1198
			} -- 1198
		end -- 1198
		local headline = aliveCount > 0 and (key == "escort5" and "带着改制火铳突破塔前敌兵，护小满直抵北塔门前" or "背负小满突破拦路敌兵向右脱身（[Q] 或右键可开慢时换弹盘）") or (key == "escort5" and "前方就是北塔！背着小满向右抵达塔门" or "敌阻已清，背着小满向右抵达安全出口") -- 1202
		return { -- 1209
			actorRole = "zhoushu", -- 1210
			cue = aliveCount > 0 and "战" or "行", -- 1211
			headline = headline, -- 1212
			urgent = false, -- 1213
			waypoints = wps -- 1214
		} -- 1214
	end -- 1214
	if key == "outside" then -- 1219
		if not p.cartDocked then -- 1220
			local handleX = p.cartAxle + p.room.cart.handleOffset -- 1221
			local onUpper = p.player.y >= p.room.cart.baseY - 25 -- 1222
			if not onUpper then -- 1223
				local stair = p.room.stairs[1] -- 1224
				local sx = stair ~= nil and stair.x1 or p.ox + 128 -- 1225
				return { -- 1226
					actorRole = "xiaoman", -- 1227
					cue = "行", -- 1228
					headline = "先沿左侧石阶登上二楼台面，去找红布车右柄", -- 1229
					urgent = false, -- 1230
					stepProgress = {current = 1, total = 3}, -- 1231
					waypoints = {{ -- 1232
						id = "out_stair_up", -- 1233
						label = "左侧石阶", -- 1234
						category = "move", -- 1235
						worldX = sx, -- 1236
						worldY = p.room.cart.baseY + 24, -- 1237
						depth = 0, -- 1238
						primary = true, -- 1239
						depthAlignTolerance = 0 -- 1240
					}} -- 1240
				} -- 1240
			end -- 1240
			if p.gripping then -- 1244
				local stopX = p.room.cart.endX + p.room.cart.handleOffset -- 1245
				return { -- 1246
					actorRole = "xiaoman", -- 1247
					cue = "机", -- 1248
					headline = "持续按住 [E]+[D] 拉着红布车走到右侧光环处落窝", -- 1249
					urgent = false, -- 1250
					stepProgress = {current = 1, total = 3}, -- 1251
					waypoints = {{ -- 1252
						id = "out_cart_dock", -- 1253
						label = "拉至此处", -- 1254
						category = "interact", -- 1255
						worldX = stopX, -- 1256
						worldY = p.room.cart.baseY + 26, -- 1257
						depth = p.room.cart.depth or 0, -- 1258
						primary = true, -- 1259
						groundRingRadius = 20, -- 1260
						groundY = p.room.cart.baseY, -- 1261
						depthAlignTolerance = 0, -- 1262
						promptYieldRadius = 0 -- 1263
					}} -- 1263
				} -- 1263
			end -- 1263
			return { -- 1267
				actorRole = "xiaoman", -- 1268
				cue = "机", -- 1269
				headline = p:cartHandleInReach() and "按住 [E]+[D] 把红布车向右拉入空车窝" or "走到红布车右侧车柄处，按住 [E]+[D] 拉入空车窝", -- 1270
				urgent = false, -- 1273
				stepProgress = {current = 1, total = 3}, -- 1274
				waypoints = {{ -- 1275
					id = "out_cart_handle", -- 1276
					label = "红布车右柄", -- 1277
					category = "interact", -- 1278
					worldX = handleX, -- 1279
					worldY = p.room.cart.baseY + p.room.cart.bodyH + 26, -- 1280
					depth = 0, -- 1281
					primary = true, -- 1282
					depthAlignTolerance = 28, -- 1283
					promptYieldRadius = 64 -- 1284
				}} -- 1284
			} -- 1284
		end -- 1284
		local archCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5 -- 1288
		local archRingR = 32 -- 1289
		local inOrPastArch = p.checkpoint >= p.room.arch.x1 or p.player.y <= p.room.arch.y + 22 and p.player.x >= archCx - archRingR -- 1290
		if not inOrPastArch then -- 1292
			if p.player.y > p.room.arch.y + 22 then -- 1293
				local stair = p.room.stairs[1] -- 1294
				local sx = stair ~= nil and stair.x0 - 4 or p.ox + 52 -- 1295
				return { -- 1296
					actorRole = "xiaoman", -- 1297
					cue = "行", -- 1298
					headline = "车轮落窝、拱栓已收！返回左侧石阶下回地面", -- 1299
					urgent = false, -- 1300
					stepProgress = {current = 2, total = 3}, -- 1301
					waypoints = {{ -- 1302
						id = "out_stair_down", -- 1303
						label = "下楼石阶", -- 1304
						category = "move", -- 1305
						worldX = sx, -- 1306
						worldY = 42, -- 1307
						depth = 0, -- 1308
						primary = true, -- 1309
						depthAlignTolerance = 0, -- 1310
						promptYieldRadius = 68 -- 1311
					}} -- 1311
				} -- 1311
			end -- 1311
			return { -- 1315
				actorRole = "xiaoman", -- 1316
				cue = "潜", -- 1317
				headline = "走到低矮拱洞口，按住 [CTRL] 蹲伏向右穿过矮拱", -- 1318
				urgent = false, -- 1319
				stepProgress = {current = 2, total = 3}, -- 1320
				waypoints = {{ -- 1321
					id = "out_arch", -- 1322
					label = "低矮拱洞", -- 1323
					category = "move", -- 1324
					worldX = archCx, -- 1325
					worldY = 32, -- 1326
					depth = 0, -- 1327
					primary = true, -- 1328
					groundRingRadius = archRingR, -- 1329
					groundY = 0, -- 1330
					depthAlignTolerance = 36, -- 1331
					promptYieldRadius = 66 -- 1332
				}} -- 1332
			} -- 1332
		end -- 1332
		return { -- 1336
			actorRole = "xiaoman", -- 1337
			cue = "行", -- 1338
			headline = p.player.x < p.room.arch.x1 and "保持 [CTRL] 蹲伏穿出矮拱，沿墙根小路向右前往北塔" or "沿墙根小路向右，朝远方北塔灯火前行", -- 1339
			urgent = false, -- 1342
			stepProgress = {current = 3, total = 3}, -- 1343
			waypoints = {{ -- 1344
				id = "out_exit", -- 1345
				label = "墙根去路", -- 1346
				category = "move", -- 1347
				worldX = p.ox + 1160, -- 1348
				worldY = 84, -- 1349
				depth = 0, -- 1350
				primary = true, -- 1351
				depthAlignTolerance = 0 -- 1352
			}} -- 1352
		} -- 1352
	end -- 1352
	if key == "village" then -- 1358
		local tableCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5 -- 1359
		if p.scavChase then -- 1360
			return { -- 1361
				actorRole = "xiaoman", -- 1362
				cue = "危", -- 1363
				headline = "拾荒者追来 —— 速按 [CTRL] 钻进木桌底下甩开视线！", -- 1364
				urgent = true, -- 1365
				stepProgress = {current = 2, total = 3}, -- 1366
				waypoints = {{ -- 1367
					id = "vil_table_hide", -- 1368
					label = "钻进桌底", -- 1369
					category = "defend", -- 1370
					worldX = tableCx, -- 1371
					worldY = 28, -- 1372
					depth = 0, -- 1373
					primary = true, -- 1374
					urgent = true, -- 1375
					groundRingRadius = 38, -- 1376
					groundY = 0, -- 1377
					depthAlignTolerance = 32, -- 1378
					promptYieldRadius = 56 -- 1379
				}} -- 1379
			} -- 1379
		end -- 1379
		if p.passed then -- 1383
			local culvX = p.ox + (CULVERT.left + CULVERT.right) * 0.5 -- 1384
			local culvDepth = (CULVERT.front + CULVERT.back) * 0.5 -- 1385
			return { -- 1386
				actorRole = "xiaoman", -- 1387
				cue = "潜", -- 1388
				headline = "走到右侧后墙暗渠口，按 [W] 贴近后墙并按 [CTRL] 蹲伏钻入", -- 1389
				urgent = false, -- 1390
				stepProgress = {current = 3, total = 3}, -- 1391
				waypoints = {{ -- 1392
					id = "vil_culvert", -- 1393
					label = "后墙暗渠", -- 1394
					category = "move", -- 1395
					worldX = culvX, -- 1396
					worldY = 30, -- 1397
					depth = culvDepth, -- 1398
					primary = true, -- 1399
					groundRingRadius = 32, -- 1400
					groundY = 0, -- 1401
					depthAlignTolerance = 24, -- 1402
					promptYieldRadius = 58 -- 1403
				}} -- 1403
			} -- 1403
		end -- 1403
		if p.hasBottle then -- 1407
			local basinX = p.room.basinX or p.ox + 548 -- 1408
			local brickX = p.room.brickX or p.ox + 608 -- 1409
			return { -- 1410
				actorRole = "xiaoman", -- 1411
				cue = "诱", -- 1412
				headline = "按住 [F] 瞄准右侧铁盆或砖地松手投瓶，引开拾荒者", -- 1413
				urgent = false, -- 1414
				stepProgress = {current = 2, total = 3}, -- 1415
				waypoints = {{ -- 1416
					id = "vil_basin", -- 1418
					label = "投向铁盆", -- 1419
					category = "throw", -- 1420
					worldX = basinX, -- 1421
					worldY = 22, -- 1422
					depth = 18, -- 1423
					primary = true, -- 1424
					groundRingRadius = 30, -- 1425
					groundY = 0, -- 1426
					depthAlignTolerance = 0, -- 1427
					promptYieldRadius = 0 -- 1428
				}, { -- 1430
					id = "vil_brick", -- 1431
					label = "砖地响点", -- 1432
					category = "throw", -- 1433
					worldX = brickX, -- 1434
					worldY = 16, -- 1435
					depth = 0, -- 1436
					primary = false, -- 1437
					groundRingRadius = 24, -- 1438
					groundY = 0, -- 1439
					depthAlignTolerance = 0, -- 1440
					promptYieldRadius = 0 -- 1441
				}} -- 1441
			} -- 1441
		end -- 1441
		if p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 1446
			local passX = p.room.passLine or p.ox + 440 -- 1447
			return { -- 1448
				actorRole = "xiaoman", -- 1449
				cue = "潜", -- 1450
				headline = "拾荒者已被声响引开 —— 趁隙从桌前绕行或按 [CTRL] 钻过桌底！", -- 1451
				urgent = false, -- 1452
				stepProgress = {current = 2, total = 3}, -- 1453
				waypoints = {{ -- 1454
					id = "vil_pass", -- 1455
					label = "越过院中", -- 1456
					category = "move", -- 1457
					worldX = passX + 18, -- 1458
					worldY = 34, -- 1459
					depth = 0, -- 1460
					primary = true, -- 1461
					depthAlignTolerance = 0, -- 1462
					promptYieldRadius = 62 -- 1463
				}} -- 1463
			} -- 1463
		end -- 1463
		local bottle = p.room.bottle -- 1467
		return { -- 1468
			actorRole = "xiaoman", -- 1469
			cue = "潜", -- 1470
			headline = "先到左侧瓶架旁按 [E] 拾起陶瓶，再投响引开拾荒者", -- 1471
			urgent = false, -- 1472
			stepProgress = {current = 1, total = 3}, -- 1473
			waypoints = {{ -- 1474
				id = "vil_bottle", -- 1475
				label = "瓶架拾瓶", -- 1476
				category = "interact", -- 1477
				worldX = bottle and bottle.x or p.ox + 112, -- 1478
				worldY = (bottle and bottle.y or 52) + 22, -- 1479
				depth = 0, -- 1480
				primary = true, -- 1481
				depthAlignTolerance = 36, -- 1482
				promptYieldRadius = 60 -- 1483
			}} -- 1483
		} -- 1483
	end -- 1483
	if key == "forest" then -- 1489
		local burrowX0 = p.ox + FOREST_BURROW.x -- 1490
		local burrowX1 = burrowX0 + FOREST_BURROW.w -- 1491
		local burrowCx = (burrowX0 + burrowX1) * 0.5 -- 1492
		local burrowRingR = 32 -- 1493
		local burrowDepth = (FOREST_BURROW.depth.min + FOREST_BURROW.depth.max) * 0.5 -- 1494
		local burrowDepthTol = 50 -- 1495
		local creekCx = p.ox + 1220 -- 1496
		local exitX = p.ox + 1500 -- 1497
		if p.dogState == "chase" then -- 1498
			local shelters = {{ -- 1499
				x = burrowCx, -- 1501
				depth = burrowDepth, -- 1502
				tol = burrowDepthTol, -- 1503
				minX = burrowX0, -- 1504
				maxX = burrowX1, -- 1505
				minD = FOREST_BURROW.depth.min, -- 1506
				maxD = FOREST_BURROW.depth.max, -- 1507
				label = "树根窄洞" -- 1508
			}, { -- 1510
				x = p.ox + 745, -- 1511
				depth = 5, -- 1512
				tol = 50, -- 1513
				minX = p.ox + 700, -- 1514
				maxX = p.ox + 790, -- 1515
				minD = -56, -- 1516
				maxD = 66, -- 1517
				label = "草丛隐蔽" -- 1518
			}, { -- 1520
				x = p.ox + 1195, -- 1521
				depth = 5, -- 1522
				tol = 50, -- 1523
				minX = p.ox + 1150, -- 1524
				maxX = p.ox + 1240, -- 1525
				minD = -56, -- 1526
				maxD = 66, -- 1527
				label = "草丛隐蔽" -- 1528
			}} -- 1528
			local best = shelters[1] -- 1531
			local bestDist = math.abs(p.player.x - best.x) -- 1532
			local si = 1 -- 1533
			do -- 1533
				si = 1 -- 1534
				while si < #shelters do -- 1534
					local d = math.abs(p.player.x - shelters[si + 1].x) -- 1535
					if d < bestDist then -- 1536
						bestDist = d -- 1537
						best = shelters[si + 1] -- 1538
					end -- 1538
					si = si + 1 -- 1534
				end -- 1534
			end -- 1534
			local inShelter = p.player.crouch and p.player.x >= best.minX and p.player.x <= best.maxX and p.player.depth >= best.minD and p.player.depth <= best.maxD -- 1541
			return { -- 1544
				actorRole = "xiaoman", -- 1545
				cue = "危", -- 1546
				headline = inShelter and "已入隐蔽区 —— 保持 [CTRL] 伏低不动，等猎犬退回！" or "猎犬追来 —— 速按 [CTRL] 伏低躲进光环内的草丛或树根窄洞！", -- 1547
				urgent = true, -- 1550
				waypoints = {{ -- 1551
					id = "for_hide", -- 1552
					label = best.label, -- 1553
					category = "defend", -- 1554
					worldX = best.x, -- 1555
					worldY = 30, -- 1556
					depth = best.depth, -- 1557
					primary = true, -- 1558
					urgent = true, -- 1559
					groundRingRadius = 34, -- 1560
					groundY = 0, -- 1561
					depthAlignTolerance = best.tol -- 1562
				}} -- 1562
			} -- 1562
		end -- 1562
		if p.dogState == "ear" then -- 1566
			return { -- 1567
				actorRole = "xiaoman", -- 1568
				cue = "警", -- 1569
				headline = "猎犬竖耳警觉 —— 立刻按住 [CTRL] 伏低不动，等它退回", -- 1570
				urgent = true, -- 1571
				waypoints = {{ -- 1572
					id = "for_dog", -- 1573
					label = "警觉猎犬", -- 1574
					category = "combat", -- 1575
					worldX = p.dogX, -- 1576
					worldY = 56, -- 1577
					depth = 6, -- 1578
					primary = true, -- 1579
					urgent = true, -- 1580
					depthAlignTolerance = 0 -- 1581
				}} -- 1581
			} -- 1581
		end -- 1581
		local inBurrowRing = p.player.crouch and p.player.x >= burrowCx - burrowRingR and p.player.depth >= FOREST_BURROW.depth.min and p.player.depth <= FOREST_BURROW.depth.max -- 1585
		local passedBurrow = p.player.x >= burrowX1 or inBurrowRing -- 1589
		if not passedBurrow then -- 1590
			return { -- 1591
				actorRole = "xiaoman", -- 1592
				cue = "潜", -- 1593
				headline = "按住 [CTRL] 蹲伏穿过前方树根窄洞", -- 1594
				urgent = false, -- 1595
				stepProgress = {current = 1, total = 3}, -- 1596
				waypoints = {{ -- 1597
					id = "for_burrow", -- 1598
					label = "树根窄洞", -- 1599
					category = "move", -- 1600
					worldX = burrowCx, -- 1601
					worldY = 28, -- 1602
					depth = burrowDepth, -- 1603
					primary = true, -- 1604
					groundRingRadius = burrowRingR, -- 1605
					groundY = 0, -- 1606
					depthAlignTolerance = burrowDepthTol -- 1607
				}} -- 1607
			} -- 1607
		end -- 1607
		if p.player.x < p.ox + 1160 then -- 1611
			return { -- 1612
				actorRole = "xiaoman", -- 1613
				cue = "潜", -- 1614
				headline = p.player.x < burrowX1 and "保持 [CTRL] 穿出树根窄洞，随后避开巡逻猎犬前往溪湾" or "按住 [SHIFT] 轻步或 [CTRL] 伏低避开巡逻猎犬，前往溪湾", -- 1615
				urgent = false, -- 1618
				stepProgress = {current = 2, total = 3}, -- 1619
				waypoints = {{ -- 1620
					id = "for_creek", -- 1621
					label = "溪湾去路", -- 1622
					category = "move", -- 1623
					worldX = creekCx, -- 1624
					worldY = 48, -- 1625
					depth = 0, -- 1626
					primary = true, -- 1627
					depthAlignTolerance = 0 -- 1628
				}} -- 1628
			} -- 1628
		end -- 1628
		return { -- 1632
			actorRole = "xiaoman", -- 1633
			cue = "行", -- 1634
			headline = "踏过溪湾，沿林缘走向远方北塔孤灯", -- 1635
			urgent = false, -- 1636
			stepProgress = {current = 3, total = 3}, -- 1637
			waypoints = {{ -- 1638
				id = "for_exit", -- 1639
				label = "北塔林缘", -- 1640
				category = "move", -- 1641
				worldX = exitX, -- 1642
				worldY = 74, -- 1643
				depth = 0, -- 1644
				primary = true, -- 1645
				depthAlignTolerance = 0 -- 1646
			}} -- 1646
		} -- 1646
	end -- 1646
	if key == "tower" then -- 1652
		local ____opt_65 = p.room.story -- 1653
		local ____opt_63 = ____opt_65 and ____opt_65.tower -- 1653
		local doorX = ____opt_63 and ____opt_63.doorX or p.ox + 445 -- 1653
		local deskX = p.ox + 605 -- 1654
		if p.phase == "tower-wait" then -- 1655
			return { -- 1656
				actorRole = "xiaoman", -- 1657
				cue = "行", -- 1658
				headline = "走到北塔木门前按 [E] 轻叩两下", -- 1659
				urgent = false, -- 1660
				stepProgress = {current = 1, total = 3}, -- 1661
				waypoints = {{ -- 1662
					id = "tow_door", -- 1663
					label = "北塔木门", -- 1664
					category = "interact", -- 1665
					worldX = doorX, -- 1666
					worldY = 82, -- 1667
					depth = 0, -- 1668
					primary = true, -- 1669
					depthAlignTolerance = 0, -- 1670
					promptYieldRadius = 68 -- 1671
				}} -- 1671
			} -- 1671
		end -- 1671
		if p.phase == "tower-enter" then -- 1675
			return { -- 1676
				actorRole = "xiaoman", -- 1677
				cue = "行", -- 1678
				headline = "塔门已开，向右跨过门槛走向值夜桌", -- 1679
				urgent = false, -- 1680
				stepProgress = {current = 2, total = 3}, -- 1681
				waypoints = {{ -- 1682
					id = "tow_desk_walk", -- 1683
					label = "值夜桌", -- 1684
					category = "move", -- 1685
					worldX = deskX, -- 1686
					worldY = 54, -- 1687
					depth = 0, -- 1688
					primary = true, -- 1689
					depthAlignTolerance = 0, -- 1690
					promptYieldRadius = 64 -- 1691
				}} -- 1691
			} -- 1691
		end -- 1691
		if p.phase == "tower-desk" then -- 1695
			return { -- 1696
				actorRole = "xiaoman", -- 1697
				cue = "交", -- 1698
				headline = "站在值夜桌前长按 [E]，交出红布袋、铜腰牌与纸条", -- 1699
				urgent = false, -- 1700
				stepProgress = {current = 3, total = 3}, -- 1701
				waypoints = {{ -- 1702
					id = "tow_desk_give", -- 1703
					label = "长按交物", -- 1704
					category = "interact", -- 1705
					worldX = deskX, -- 1706
					worldY = 54, -- 1707
					depth = 0, -- 1708
					primary = true, -- 1709
					depthAlignTolerance = 0, -- 1710
					promptYieldRadius = 72 -- 1711
				}} -- 1711
			} -- 1711
		end -- 1711
		return emptyGuide(p) -- 1715
	end -- 1715
	if key == "museum" then -- 1719
		local ____opt_67 = p.room.story -- 1720
		local m = ____opt_67 and ____opt_67.museum -- 1720
		local cabX = m and m.cabinetX or p.ox + 200 -- 1721
		local hallX = m and m.hallX or p.ox + 900 -- 1722
		local lampX = m and m.lampX or p.ox + 1250 -- 1723
		if p.phase == "museum-cabinet" then -- 1724
			return { -- 1725
				actorRole = "zhoushu", -- 1726
				cue = "瞻", -- 1727
				headline = "走到玻璃展柜前按 [E] 收枪入袖", -- 1728
				urgent = false, -- 1729
				stepProgress = {current = 1, total = 4}, -- 1730
				waypoints = {{ -- 1731
					id = "mus_cab", -- 1732
					label = "铜腰牌展柜", -- 1733
					category = "interact", -- 1734
					worldX = cabX, -- 1735
					worldY = 78, -- 1736
					depth = 0, -- 1737
					primary = true, -- 1738
					depthAlignTolerance = 0, -- 1739
					promptYieldRadius = 68 -- 1740
				}} -- 1740
			} -- 1740
		end -- 1740
		if p.phase == "museum-hall" then -- 1744
			local atHall = p.player.x >= hallX -- 1745
			return { -- 1746
				actorRole = "zhoushu", -- 1747
				cue = atHall and "听" or "行", -- 1748
				headline = atHall and "已到西厅走廊 —— 按 [E] 倾听远处孩子的脚步声" or "沿西厅长廊向右前行至走廊处，按 [E] 倾听孩子的脚步声", -- 1749
				urgent = false, -- 1752
				stepProgress = {current = 2, total = 4}, -- 1753
				waypoints = {{ -- 1754
					id = "mus_hall", -- 1755
					label = "西厅走廊", -- 1756
					category = atHall and "interact" or "move", -- 1757
					worldX = hallX, -- 1758
					worldY = 84, -- 1759
					depth = 0, -- 1760
					primary = true, -- 1761
					depthAlignTolerance = 0, -- 1762
					promptYieldRadius = 72 -- 1763
				}} -- 1763
			} -- 1763
		end -- 1763
		if p.phase == "museum-lamp" then -- 1767
			return { -- 1768
				actorRole = "zhoushu", -- 1769
				cue = "灯", -- 1770
				headline = "走到末厅西窗下按 [E]，把展灯转向西窗", -- 1771
				urgent = false, -- 1772
				stepProgress = {current = 3, total = 4}, -- 1773
				waypoints = {{ -- 1774
					id = "mus_lamp", -- 1775
					label = "末厅西窗灯", -- 1776
					category = "interact", -- 1777
					worldX = lampX, -- 1778
					worldY = 88, -- 1779
					depth = 0, -- 1780
					primary = true, -- 1781
					depthAlignTolerance = 0, -- 1782
					promptYieldRadius = 68 -- 1783
				}} -- 1783
			} -- 1783
		end -- 1783
		if p.phase == "museum-return" then -- 1787
			return { -- 1788
				actorRole = "zhoushu", -- 1789
				cue = "归", -- 1790
				headline = "折返玻璃展柜旁按 [E] 轻敲两下", -- 1791
				urgent = false, -- 1792
				stepProgress = {current = 4, total = 4}, -- 1793
				waypoints = {{ -- 1794
					id = "mus_ret", -- 1795
					label = "回到展柜边", -- 1796
					category = "interact", -- 1797
					worldX = cabX, -- 1798
					worldY = 78, -- 1799
					depth = 0, -- 1800
					primary = true, -- 1801
					depthAlignTolerance = 0, -- 1802
					promptYieldRadius = 68 -- 1803
				}} -- 1803
			} -- 1803
		end -- 1803
		return { -- 1807
			actorRole = "zhoushu", -- 1808
			cue = "灯", -- 1809
			headline = "西窗灯火常明，可在柜边按 [E] 静望或随时暂歇返回", -- 1810
			urgent = false, -- 1811
			stepProgress = {current = 4, total = 4}, -- 1812
			waypoints = {} -- 1813
		} -- 1813
	end -- 1813
	if key == "city_night" then -- 1818
		local px = p.player.x -- 1819
		if p.phase == "prologue-escape" then -- 1820
			return { -- 1821
				actorRole = "xiaoman", -- 1822
				cue = "危", -- 1823
				headline = "快向右奔跑躲进倒柜后方！", -- 1824
				urgent = true, -- 1825
				waypoints = {{ -- 1826
					id = "cn_cab", -- 1827
					label = "倒柜躲避", -- 1827
					category = "defend", -- 1827
					worldX = p.ox + PROLOGUE_CABINET_LOCAL_X, -- 1828
					worldY = 42, -- 1828
					depth = 0, -- 1828
					primary = true, -- 1829
					urgent = true, -- 1829
					groundRingRadius = 18, -- 1829
					groundY = 0, -- 1829
					depthAlignTolerance = 0, -- 1830
					promptYieldRadius = 40 -- 1830
				}} -- 1830
			} -- 1830
		end -- 1830
		if p.phase == "prologue-wait" then -- 1834
			return { -- 1835
				actorRole = "zhoushu", -- 1836
				cue = "行", -- 1837
				headline = "按 [W/S] 绕过倒柜走近小满，按 [E] 递出红布袋与铜腰牌", -- 1838
				urgent = false, -- 1839
				waypoints = {{ -- 1840
					id = "cn_give", -- 1841
					label = "倒柜后小满", -- 1841
					category = "interact", -- 1841
					worldX = p.partner.x, -- 1842
					worldY = p.partner.y + p.partner.h + 24, -- 1842
					depth = p.partner.depth, -- 1842
					primary = true, -- 1843
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1843
					promptYieldRadius = 56 -- 1843
				}} -- 1843
			} -- 1843
		end -- 1843
		if p.phase == "prologue-follow" then -- 1847
			return { -- 1848
				actorRole = "zhoushu", -- 1849
				cue = "行", -- 1850
				headline = "带小满走出周家屋门，经后院往城西集市", -- 1851
				urgent = false, -- 1852
				waypoints = {{ -- 1853
					id = "cn_house_door", -- 1854
					label = "周家屋门", -- 1854
					category = "move", -- 1854
					worldX = 650, -- 1855
					worldY = 74, -- 1855
					depth = 0, -- 1855
					primary = true, -- 1855
					depthAlignTolerance = 0, -- 1856
					promptYieldRadius = 68 -- 1856
				}} -- 1856
			} -- 1856
		end -- 1856
		if p.phase == "city-explore" then -- 1860
			local nearEnemyX = -1 -- 1862
			local nearEnemyD = 1000000000 -- 1863
			local ei = 0 -- 1864
			do -- 1864
				ei = 0 -- 1865
				while ei < #p.enemies do -- 1865
					local e = p.enemies[ei + 1] -- 1866
					if e.alive and e.x >= px - 140 and e.x <= px + 520 then -- 1867
						local d = math.abs(e.x - px) -- 1868
						if d < nearEnemyD then -- 1869
							nearEnemyD = d -- 1869
							nearEnemyX = e.x -- 1869
						end -- 1869
					end -- 1869
					ei = ei + 1 -- 1865
				end -- 1865
			end -- 1865
			if nearEnemyX >= 0 then -- 1872
				return { -- 1873
					actorRole = "zhoushu", -- 1874
					cue = "战", -- 1875
					headline = "贴掩体按 [Shift] 避弹，左键点射清除前方敌兵", -- 1876
					urgent = false, -- 1877
					waypoints = {} -- 1878
				} -- 1878
			end -- 1878
			if px < 2740 then -- 1881
				return { -- 1882
					actorRole = "zhoushu", -- 1882
					cue = "行", -- 1882
					headline = "护小满穿过城西集市与布行，向东赴石牌楼", -- 1882
					urgent = false, -- 1882
					waypoints = {} -- 1882
				} -- 1882
			end -- 1882
			if px < 3880 and not p.run.c1Latch then -- 1884
				return { -- 1885
					actorRole = "zhoushu", -- 1886
					cue = "锁", -- 1886
					headline = "清完候检院巡卒，走到粮棚侧门前按 [E] 抬起横闩", -- 1887
					urgent = false, -- 1888
					waypoints = {{ -- 1889
						id = "cn_c1_latch", -- 1890
						label = "粮棚侧门横闩", -- 1890
						category = "interact", -- 1890
						worldX = 3746, -- 1891
						worldY = 56, -- 1891
						depth = 0, -- 1891
						primary = true, -- 1891
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1892
						promptYieldRadius = 62 -- 1892
					}} -- 1892
				} -- 1892
			end -- 1892
			if px < 5340 then -- 1896
				if not p.cartDocked then -- 1897
					return { -- 1898
						actorRole = "zhoushu", -- 1899
						cue = "车", -- 1899
						headline = "握住红布板车车柄 [E]，按 [D] 推入石槽轮窝", -- 1900
						urgent = false, -- 1901
						waypoints = {{ -- 1902
							id = "cn_cart", -- 1903
							label = "红布板车", -- 1903
							category = "interact", -- 1903
							worldX = p.cartAxle + p.room.cart.handleOffset, -- 1904
							worldY = 42, -- 1904
							depth = 0, -- 1904
							primary = true, -- 1904
							depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1905
							promptYieldRadius = 64 -- 1905
						}} -- 1905
					} -- 1905
				end -- 1905
				if not p.run.c2Latch then -- 1909
					return { -- 1910
						actorRole = "zhoushu", -- 1911
						cue = "锁", -- 1911
						headline = "车轮已入窝 —— 到连杆前按 [E] 抬闩打开北城门通道", -- 1912
						urgent = false, -- 1913
						waypoints = {{ -- 1914
							id = "cn_c2_latch", -- 1915
							label = "连杆抬闩", -- 1915
							category = "interact", -- 1915
							worldX = 5056, -- 1916
							worldY = 56, -- 1916
							depth = 0, -- 1916
							primary = true, -- 1916
							depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1917
							promptYieldRadius = 62 -- 1917
						}} -- 1917
					} -- 1917
				end -- 1917
			end -- 1917
			return { -- 1922
				actorRole = "zhoushu", -- 1922
				cue = "行", -- 1922
				headline = "直行走出军粮棚，进入北城门广场", -- 1922
				urgent = false, -- 1922
				waypoints = {} -- 1922
			} -- 1922
		end -- 1922
		local ____opt_75 = p.room.story -- 1925
		local g = ____opt_75 and ____opt_75.gate -- 1925
		if g ~= nil then -- 1926
			if p.phase == "gate-idle" then -- 1927
				return { -- 1928
					actorRole = "zhoushu", -- 1929
					cue = "守", -- 1929
					headline = p:isGatePartnerReady() and "小满已躲进门洞 —— 回到左侧绞盘启动守城门" or "护小满走到右侧城门洞，再回左侧绞盘拉升铁闸", -- 1930
					urgent = true, -- 1931
					waypoints = {{ -- 1932
						id = "cn_winch", -- 1933
						label = "城门绞盘", -- 1933
						category = "defend", -- 1933
						worldX = g.winchX, -- 1934
						worldY = 64, -- 1934
						depth = 0, -- 1934
						primary = true, -- 1934
						urgent = true, -- 1934
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1935
						promptYieldRadius = 68 -- 1935
					}} -- 1935
				} -- 1935
			end -- 1935
			if p.phase == "gate-hold" then -- 1939
				local remain = math.max( -- 1940
					0, -- 1940
					math.ceil((g.holdTicks - p.gateTick) / 60) -- 1940
				) -- 1940
				return { -- 1941
					actorRole = "zhoushu", -- 1942
					cue = "守", -- 1942
					headline = ("死守北城门（余 " .. tostring(remain)) .. " 秒）· 贴街垒按 [Shift] 挡弹，保住体力", -- 1943
					urgent = p.hp * 100 < 80 * math.max(1, p.maxHp), -- 1944
					waypoints = {} -- 1945
				} -- 1945
			end -- 1945
			if p.phase == "gate-send" then -- 1948
				return { -- 1949
					actorRole = "zhoushu", -- 1950
					cue = "送", -- 1950
					headline = "铁闸已起 —— 速到城门洞边按 [E] 送小满出城", -- 1951
					urgent = true, -- 1952
					waypoints = {{ -- 1953
						id = "cn_gate_send", -- 1954
						label = "送小满出城", -- 1954
						category = "interact", -- 1954
						worldX = g.doorX, -- 1955
						worldY = 74, -- 1955
						depth = 0, -- 1955
						primary = true, -- 1955
						urgent = true, -- 1955
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1956
						promptYieldRadius = 68 -- 1956
					}} -- 1956
				} -- 1956
			end -- 1956
			if p.phase == "gate-wait" then -- 1960
				return { -- 1961
					actorRole = "xiaoman", -- 1961
					cue = "牵", -- 1961
					headline = "门内传来两下轻敲 —— 长按 [E] 牵起哥哥的手", -- 1961
					urgent = true, -- 1961
					waypoints = {} -- 1961
				} -- 1961
			end -- 1961
			if p.phase == "gate-walk" then -- 1963
				return { -- 1964
					actorRole = "xiaoman", -- 1964
					cue = "行", -- 1964
					headline = "向北走出城门，顺着远方微灯去北塔", -- 1964
					urgent = false, -- 1964
					waypoints = {} -- 1964
				} -- 1964
			end -- 1964
		end -- 1964
	end -- 1964
	if key == "north_road" then -- 1970
		local px = p.player.x -- 1971
		if not p.northCarryDone then -- 1972
			return { -- 1973
				actorRole = "zhoushu", -- 1973
				cue = "行", -- 1973
				headline = "牵小满沿城外残坊向东行至高石阶，背起她上山", -- 1973
				urgent = false, -- 1973
				waypoints = {} -- 1973
			} -- 1973
		end -- 1973
		if px >= 2420 and px <= 3060 then -- 1975
			if p.run.story.craftedWeapon == "" then -- 1976
				return { -- 1977
					actorRole = "zhoushu", -- 1978
					cue = "工", -- 1978
					headline = "在山腰避风棚工台前按 [E] 改制火铳（也可直接继续东行）", -- 1979
					urgent = false, -- 1980
					waypoints = {{ -- 1981
						id = "nr_bench", -- 1982
						label = "改制工台", -- 1982
						category = "interact", -- 1982
						worldX = 2620, -- 1983
						worldY = 54, -- 1983
						depth = 0, -- 1983
						primary = true, -- 1983
						depthAlignTolerance = 0, -- 1984
						promptYieldRadius = 72 -- 1984
					}} -- 1984
				} -- 1984
			end -- 1984
			return { -- 1988
				actorRole = "zhoushu", -- 1988
				cue = "行", -- 1988
				headline = "可对草靶试射新铳，或向东离棚背起小满冲刺北塔", -- 1988
				urgent = false, -- 1988
				waypoints = {} -- 1988
			} -- 1988
		end -- 1988
		return { -- 1990
			actorRole = "zhoushu", -- 1990
			cue = "行", -- 1990
			headline = "背负小满沿北山道突围，直抵远方北塔孤灯", -- 1990
			urgent = false, -- 1990
			waypoints = {} -- 1990
		} -- 1990
	end -- 1990
	return emptyGuide(p) -- 1993
end -- 211
return ____exports -- 211
