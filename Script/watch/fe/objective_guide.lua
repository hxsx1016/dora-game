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
local FOREST_BUSH_ZONES = ____rooms.FOREST_BUSH_ZONES -- 11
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
		if key == "tower" then -- 259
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
				local nearDesk = p:isNearTowerDesk() -- 263
				return { -- 264
					actorRole = role, -- 265
					cue = "", -- 266
					headline = nearDesk and "在值夜桌前长按交互键，交出红布袋、铜腰牌与纸条。" or "走近值夜桌，长按交互键交出红布袋、铜腰牌与纸条。", -- 267
					urgent = nearDesk, -- 268
					waypoints = {} -- 269
				} -- 269
			end -- 269
		end -- 269
		return emptyGuide(p) -- 273
	end -- 273
	if not p.childMode and p.escort.state == "frozen" and key ~= "prologue" and key ~= "gate" then -- 277
		return { -- 278
			actorRole = "zhoushu", -- 279
			cue = "危", -- 280
			headline = "小满受惊停步 —— 走近按 [E] 轻敲两下安抚她", -- 281
			urgent = true, -- 282
			waypoints = {makeFrozenCompanionWaypoint(p)} -- 283
		} -- 283
	end -- 283
	if key == "prologue" then -- 288
		if p.phase == "prologue-escape" then -- 289
			local cabX = p.ox + PROLOGUE_CABINET_LOCAL_X -- 290
			return { -- 291
				actorRole = "xiaoman", -- 292
				cue = "危", -- 293
				headline = "快向右奔跑躲进倒柜后方！", -- 294
				urgent = true, -- 295
				stepProgress = {current = 1, total = 3}, -- 296
				waypoints = {{ -- 297
					id = "prologue_cabinet", -- 298
					label = "倒柜躲避", -- 299
					category = "defend", -- 300
					worldX = cabX, -- 301
					worldY = 42, -- 302
					depth = 0, -- 303
					primary = true, -- 304
					urgent = true, -- 305
					groundRingRadius = 18, -- 306
					groundY = 0, -- 307
					depthAlignTolerance = 0, -- 308
					promptYieldRadius = 40 -- 309
				}} -- 309
			} -- 309
		end -- 309
		local wellUnlocked = p.run.archive.childCleared and p.run.archive.soldierCleared and not p.run.archive.museumSeen -- 313
		if p.phase == "prologue-wait" then -- 314
			local wps = {{ -- 315
				id = "prologue_give", -- 316
				label = "倒柜后小满", -- 317
				category = "interact", -- 318
				worldX = p.partner.x, -- 319
				worldY = p.partner.y + p.partner.h + 24, -- 320
				depth = p.partner.depth, -- 321
				primary = true, -- 322
				depthAlignTolerance = INTERACT_DEPTH_REACH, -- 323
				promptYieldRadius = 56 -- 324
			}} -- 324
			if wellUnlocked then -- 326
				wps[#wps + 1] = { -- 327
					id = "prologue_well", -- 328
					label = "后院旧井", -- 329
					category = "interact", -- 330
					worldX = p.ox + 430, -- 331
					worldY = 36, -- 332
					depth = 0, -- 333
					primary = false, -- 334
					groundRingRadius = 28, -- 335
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 336
					promptYieldRadius = 62 -- 337
				} -- 337
			end -- 337
			return { -- 340
				actorRole = "zhoushu", -- 341
				cue = "行", -- 342
				headline = "按 [W/S] 绕过倒柜走近小满，按 [E] 递出红布袋与铜腰牌", -- 343
				urgent = false, -- 344
				stepProgress = {current = 2, total = 3}, -- 345
				waypoints = wps -- 346
			} -- 346
		end -- 346
		local wps = {{ -- 349
			id = "prologue_exit", -- 350
			label = "院门出口", -- 351
			category = "move", -- 352
			worldX = p.ox + 660, -- 353
			worldY = 74, -- 354
			depth = 0, -- 355
			primary = true, -- 356
			depthAlignTolerance = 0, -- 357
			promptYieldRadius = 56 -- 358
		}} -- 358
		if wellUnlocked then -- 360
			wps[#wps + 1] = { -- 361
				id = "prologue_well", -- 362
				label = "后院旧井", -- 363
				category = "interact", -- 364
				worldX = p.ox + 430, -- 365
				worldY = 36, -- 366
				depth = 0, -- 367
				primary = false, -- 368
				groundRingRadius = 28, -- 369
				depthAlignTolerance = INTERACT_DEPTH_REACH, -- 370
				promptYieldRadius = 62 -- 371
			} -- 371
		end -- 371
		return { -- 374
			actorRole = "zhoushu", -- 375
			cue = "行", -- 376
			headline = "带小满向右穿过院门柱，前往城中街道", -- 377
			urgent = false, -- 378
			stepProgress = {current = 3, total = 3}, -- 379
			waypoints = wps -- 380
		} -- 380
	end -- 380
	if key == "street" then -- 385
		local enemy = findNearestAliveEnemy(p, true) -- 386
		if enemy ~= nil then -- 387
			return { -- 388
				actorRole = "zhoushu", -- 389
				cue = enemy.warn and "警" or "战", -- 390
				headline = enemy.warn and "倭寇举铳 —— 贴柜台按住 [SHIFT] 挡弹或先手击倒" or "左键瞄射街心敌兵，[W/S] 切换前后车道借掩体推进", -- 391
				urgent = enemy.warn, -- 394
				stepProgress = {current = 1, total = 2}, -- 395
				waypoints = {{ -- 396
					id = "street_enemy", -- 397
					label = enemy.warn and "举铳敌兵" or "街心敌兵", -- 398
					category = "combat", -- 399
					worldX = enemy.x, -- 400
					worldY = enemy.y + enemy.h + 22, -- 401
					depth = enemy.depth, -- 402
					primary = true, -- 403
					urgent = enemy.warn, -- 404
					depthAlignTolerance = 0, -- 405
					promptYieldRadius = 0 -- 406
				}} -- 406
			} -- 406
		end -- 406
		local wps = {{ -- 410
			id = "street_exit", -- 411
			label = "检查站入口", -- 412
			category = "move", -- 413
			worldX = p.ox + 900, -- 414
			worldY = 76, -- 415
			depth = 0, -- 416
			primary = true, -- 417
			depthAlignTolerance = 0 -- 418
		}} -- 418
		local lag = makeLaggingCompanionWaypoint(p) -- 420
		if lag ~= nil then -- 421
			wps[#wps + 1] = lag -- 421
		end -- 421
		return { -- 422
			actorRole = "zhoushu", -- 423
			cue = "行", -- 424
			headline = "带小满从右侧门洞前往检查站", -- 425
			urgent = false, -- 426
			stepProgress = {current = 2, total = 2}, -- 427
			waypoints = wps -- 428
		} -- 428
	end -- 428
	if key == "checkpoint" then -- 432
		if not p.cartDocked then -- 433
			local handleX = p.cartAxle + p.room.cart.handleOffset -- 434
			local trackDepth = p.room.cart.depth or 0 -- 435
			if p.gripping then -- 436
				return { -- 437
					actorRole = "zhoushu", -- 438
					cue = "机", -- 439
					headline = "持续按住 [E]+[D] 将红布板车推入右侧装卸窝", -- 440
					urgent = false, -- 441
					stepProgress = {current = 1, total = 2}, -- 442
					waypoints = {{ -- 443
						id = "cp_dock", -- 444
						label = "装卸轮窝", -- 445
						category = "interact", -- 446
						worldX = p.room.cart.endX, -- 447
						worldY = p.room.cart.baseY + 28, -- 448
						depth = trackDepth, -- 449
						primary = true, -- 450
						groundRingRadius = 34, -- 451
						groundY = p.room.cart.baseY, -- 452
						depthAlignTolerance = 0, -- 453
						promptYieldRadius = 0 -- 454
					}} -- 454
				} -- 454
			end -- 454
			return { -- 458
				actorRole = "zhoushu", -- 459
				cue = "机", -- 460
				headline = "走到红布板车左柄处，按住 [E]+[D] 推入装卸窝", -- 461
				urgent = false, -- 462
				stepProgress = {current = 1, total = 2}, -- 463
				waypoints = {{ -- 464
					id = "cp_cart", -- 465
					label = "红布车左柄", -- 466
					category = "interact", -- 467
					worldX = handleX, -- 468
					worldY = p.room.cart.baseY + p.room.cart.bodyH + 26, -- 469
					depth = trackDepth, -- 470
					primary = true, -- 471
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 472
					promptYieldRadius = 68 -- 473
				}} -- 473
			} -- 473
		end -- 473
		local wps = {{ -- 477
			id = "cp_exit", -- 478
			label = "检查站出口", -- 479
			category = "move", -- 480
			worldX = p.ox + 860, -- 481
			worldY = 74, -- 482
			depth = 0, -- 483
			primary = true, -- 484
			depthAlignTolerance = 0 -- 485
		}} -- 485
		local lag = makeLaggingCompanionWaypoint(p) -- 487
		if lag ~= nil then -- 488
			wps[#wps + 1] = lag -- 488
		end -- 488
		return { -- 489
			actorRole = "zhoushu", -- 490
			cue = "行", -- 491
			headline = "车轮落窝，带小满向右离开检查站", -- 492
			urgent = false, -- 493
			stepProgress = {current = 2, total = 2}, -- 494
			waypoints = wps -- 495
		} -- 495
	end -- 495
	if key == "s1-crossroad" then -- 500
		local ____opt_5 = p.room.campaign -- 501
		local exitX = ____opt_5 and ____opt_5.exitX or p.ox + 1500 -- 501
		local enemy = findNearestAliveEnemy(p, true) -- 502
		if enemy ~= nil and p.player.x < exitX - 240 then -- 503
			return { -- 504
				actorRole = "zhoushu", -- 505
				cue = enemy.warn and "警" or "战", -- 506
				headline = enemy.warn and "敌兵举铳预警 —— 贴掩体按住 [SHIFT] 挡弹，或先手射击击倒" or "借柜台与前后车道推进，瞄准清除前方街角敌兵", -- 507
				urgent = enemy.warn, -- 510
				stepProgress = {current = 1, total = 2}, -- 511
				waypoints = {{ -- 512
					id = "s1_enemy", -- 513
					label = enemy.warn and "举铳敌兵" or "街角敌兵", -- 514
					category = "combat", -- 515
					worldX = enemy.x, -- 516
					worldY = enemy.y + enemy.h + 22, -- 517
					depth = enemy.depth, -- 518
					primary = true, -- 519
					urgent = enemy.warn, -- 520
					depthAlignTolerance = 0, -- 521
					promptYieldRadius = 0 -- 522
				}} -- 522
			} -- 522
		end -- 522
		local wps = {{ -- 526
			id = "s1_exit", -- 527
			label = "街尾门柱", -- 528
			category = "move", -- 529
			worldX = exitX, -- 530
			worldY = 78, -- 531
			depth = 0, -- 532
			primary = true, -- 533
			depthAlignTolerance = 0 -- 534
		}} -- 534
		local lag = makeLaggingCompanionWaypoint(p) -- 536
		if lag ~= nil then -- 537
			wps[#wps + 1] = lag -- 537
		end -- 537
		return { -- 538
			actorRole = "zhoushu", -- 539
			cue = "行", -- 540
			headline = "街道已通，带小满向右穿过街尾门柱前往布行", -- 541
			urgent = false, -- 542
			stepProgress = {current = 2, total = 2}, -- 543
			waypoints = wps -- 544
		} -- 544
	end -- 544
	if key == "s2-drygoods" then -- 549
		local ____opt_7 = p.room.campaign -- 550
		local exitX = ____opt_7 and ____opt_7.exitX or p.ox + 1740 -- 550
		local ____opt_9 = p.run.props.s2_board -- 551
		local boardOpened = (____opt_9 and ____opt_9.broken) == true -- 551
		local boardBox = findBoxById(p, "s2_board") -- 552
		local isDrygoods = p.run.route == "drygoods" or not boardOpened and p.player.depth >= 12 and p.player.x < (boardBox and boardBox.cx or p.ox + 720) -- 553
		if not boardOpened and isDrygoods and boardBox ~= nil then -- 555
			return { -- 556
				actorRole = "zhoushu", -- 557
				cue = "机", -- 558
				headline = "沿远道绕至布行窗板背后，按 [E] 放下窗板接应小满", -- 559
				urgent = false, -- 560
				stepProgress = {current = 1, total = 2}, -- 561
				waypoints = {{ -- 562
					id = "s2_board", -- 563
					label = "布行窗板", -- 564
					category = "interact", -- 565
					worldX = boardBox.cx, -- 566
					worldY = boardBox.y1 + 16, -- 567
					depth = boardBox.depth, -- 568
					primary = true, -- 569
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 570
					promptYieldRadius = 58 -- 571
				}} -- 571
			} -- 571
		end -- 571
		local enemy = findNearestAliveEnemy(p, true) -- 576
		if enemy ~= nil and p.player.x < exitX - 240 then -- 577
			local wps = {{ -- 578
				id = "s2_enemy", -- 579
				label = enemy.warn and "举铳敌兵" or "装卸面敌兵", -- 580
				category = "combat", -- 581
				worldX = enemy.x, -- 582
				worldY = enemy.y + enemy.h + 22, -- 583
				depth = enemy.depth, -- 584
				primary = true, -- 585
				urgent = enemy.warn, -- 586
				depthAlignTolerance = 0, -- 587
				promptYieldRadius = 0 -- 588
			}} -- 588
			if not boardOpened and boardBox ~= nil and p.player.x < boardBox.cx + 120 then -- 590
				wps[#wps + 1] = { -- 591
					id = "s2_board_opt", -- 592
					label = "远道窗板", -- 593
					category = "interact", -- 594
					worldX = boardBox.cx, -- 595
					worldY = boardBox.y1 + 16, -- 596
					depth = boardBox.depth, -- 597
					primary = false, -- 598
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 599
					promptYieldRadius = 58 -- 600
				} -- 600
			end -- 600
			return { -- 603
				actorRole = "zhoushu", -- 604
				cue = enemy.warn and "警" or "战", -- 605
				headline = enemy.warn and "敌兵举铳 —— 贴石柱或摊挡按住 [SHIFT] 挡弹，或先手反击" or "突破装卸面敌兵（也可走远道放窗板掩护），向牌楼推进", -- 606
				urgent = enemy.warn, -- 609
				stepProgress = {current = boardOpened and 2 or 1, total = 2}, -- 610
				waypoints = wps -- 611
			} -- 611
		end -- 611
		local wps = {{ -- 615
			id = "s2_exit", -- 616
			label = "牌楼出口", -- 617
			category = "move", -- 618
			worldX = exitX, -- 619
			worldY = 82, -- 620
			depth = 0, -- 621
			primary = true, -- 622
			depthAlignTolerance = 0 -- 623
		}} -- 623
		local lag = makeLaggingCompanionWaypoint(p) -- 625
		if lag ~= nil then -- 626
			wps[#wps + 1] = lag -- 626
		end -- 626
		return { -- 627
			actorRole = "zhoushu", -- 628
			cue = "行", -- 629
			headline = "带小满向右穿过右侧牌楼，进入后巷", -- 630
			urgent = false, -- 631
			stepProgress = {current = 2, total = 2}, -- 632
			waypoints = wps -- 633
		} -- 633
	end -- 633
	if key == "s3-archway" then -- 638
		local ____opt_13 = p.room.campaign -- 639
		local exitX = ____opt_13 and ____opt_13.exitX or p.ox + 1320 -- 639
		local enemy = findNearestAliveEnemy(p, true) -- 640
		if enemy ~= nil and p.player.x < exitX - 200 then -- 641
			return { -- 642
				actorRole = "zhoushu", -- 643
				cue = enemy.warn and "警" or "战", -- 644
				headline = enemy.warn and "高处火器手举铳 —— 贴粮袋按住 [SHIFT] 挡弹或反击" or "借粮袋与装卸坡清除后巷敌兵，前往候检门", -- 645
				urgent = enemy.warn, -- 648
				stepProgress = {current = 1, total = 2}, -- 649
				waypoints = {{ -- 650
					id = "s3_enemy", -- 651
					label = enemy.warn and "举铳敌兵" or "后巷敌兵", -- 652
					category = "combat", -- 653
					worldX = enemy.x, -- 654
					worldY = enemy.y + enemy.h + 22, -- 655
					depth = enemy.depth, -- 656
					primary = true, -- 657
					urgent = enemy.warn, -- 658
					depthAlignTolerance = 0, -- 659
					promptYieldRadius = 0 -- 660
				}} -- 660
			} -- 660
		end -- 660
		local wps = {{ -- 664
			id = "s3_exit", -- 665
			label = "候检门出口", -- 666
			category = "move", -- 667
			worldX = exitX, -- 668
			worldY = 82, -- 669
			depth = 0, -- 670
			primary = true, -- 671
			depthAlignTolerance = 0 -- 672
		}} -- 672
		local lag = makeLaggingCompanionWaypoint(p) -- 674
		if lag ~= nil then -- 675
			wps[#wps + 1] = lag -- 675
		end -- 675
		return { -- 676
			actorRole = "zhoushu", -- 677
			cue = "行", -- 678
			headline = "与小满汇合，向右穿过候检门进入候检院", -- 679
			urgent = false, -- 680
			stepProgress = {current = 2, total = 2}, -- 681
			waypoints = wps -- 682
		} -- 682
	end -- 682
	if key == "c1-yard" then -- 687
		local ____opt_15 = p.room.campaign -- 688
		local exitX = ____opt_15 and ____opt_15.exitX or p.ox + 1860 -- 688
		if not p.run.c1Latch then -- 689
			local latchBox = findBoxById(p, "c1_latch") -- 690
			local lx = latchBox and latchBox.cx or p.ox + 1770 -- 691
			local ly = (latchBox and latchBox.y1 or 64) + 16 -- 692
			local lDepth = latchBox and latchBox.depth or LANE_DEPTH.upper -- 693
			local enemy = findNearestAliveEnemy(p, true) -- 694
			local wps = {{ -- 695
				id = "c1_latch", -- 696
				label = "门背横闩", -- 697
				category = "interact", -- 698
				worldX = lx, -- 699
				worldY = ly, -- 700
				depth = lDepth, -- 701
				primary = true, -- 702
				depthAlignTolerance = INTERACT_DEPTH_REACH, -- 703
				promptYieldRadius = 64 -- 704
			}} -- 704
			if enemy ~= nil and math.abs(enemy.x - p.player.x) < 340 then -- 706
				wps[#wps + 1] = { -- 707
					id = "c1_enemy", -- 708
					label = enemy.warn and "举铳敌兵" or "截断敌兵", -- 709
					category = "combat", -- 710
					worldX = enemy.x, -- 711
					worldY = enemy.y + enemy.h + 20, -- 712
					depth = enemy.depth, -- 713
					primary = false, -- 714
					urgent = enemy.warn, -- 715
					depthAlignTolerance = 0, -- 716
					promptYieldRadius = 0 -- 717
				} -- 717
			end -- 717
			local nearDoor = math.abs(p.player.x - lx) < 220 -- 720
			return { -- 721
				actorRole = "zhoushu", -- 722
				cue = enemy and enemy.warn and "警" or "机", -- 723
				headline = enemy and enemy.warn and "敌兵举铳 —— 贴查验台按住 [SHIFT] 挡弹或击倒，再去远道抬闩" or (nearDoor and "绕到侧门远道背面，按 [E] 抬起门背横闩" or "穿过队栏与查验台，去最右侧远道侧门背面按 [E] 抬起横闩"), -- 724
				urgent = (enemy and enemy.warn) == true, -- 729
				stepProgress = {current = 1, total = 2}, -- 730
				waypoints = wps -- 731
			} -- 731
		end -- 731
		local wps = {{ -- 734
			id = "c1_exit", -- 735
			label = "军粮棚入口", -- 736
			category = "move", -- 737
			worldX = exitX, -- 738
			worldY = 82, -- 739
			depth = 0, -- 740
			primary = true, -- 741
			depthAlignTolerance = 0 -- 742
		}} -- 742
		local lag = makeLaggingCompanionWaypoint(p) -- 744
		if lag ~= nil then -- 745
			wps[#wps + 1] = lag -- 745
		end -- 745
		return { -- 746
			actorRole = "zhoushu", -- 747
			cue = "行", -- 748
			headline = "侧门已开，带小满向右穿过门洞进入军粮棚", -- 749
			urgent = false, -- 750
			stepProgress = {current = 2, total = 2}, -- 751
			waypoints = wps -- 752
		} -- 752
	end -- 752
	if key == "c2-granary" then -- 757
		local ____opt_29 = p.room.campaign -- 758
		local exitX = ____opt_29 and ____opt_29.exitX or p.ox + 1700 -- 758
		local headline = resolveGranaryHeadline(p, true) -- 759
		if not p.cartDocked then -- 760
			local handleX = p.cartAxle + p.room.cart.handleOffset -- 761
			local trackDepth = p.room.cart.depth or 0 -- 762
			local wps = {} -- 763
			if p.gripping then -- 764
				wps[#wps + 1] = { -- 765
					id = "c2_dock", -- 766
					label = "板车轮窝", -- 767
					category = "interact", -- 768
					worldX = p.room.cart.endX, -- 769
					worldY = p.room.cart.baseY + 28, -- 770
					depth = trackDepth, -- 771
					primary = true, -- 772
					groundRingRadius = 34, -- 773
					groundY = p.room.cart.baseY, -- 774
					depthAlignTolerance = 0, -- 775
					promptYieldRadius = 0 -- 776
				} -- 776
			else -- 776
				wps[#wps + 1] = { -- 779
					id = "c2_cart_handle", -- 780
					label = "红布车左柄", -- 781
					category = "interact", -- 782
					worldX = handleX, -- 783
					worldY = p.room.cart.baseY + p.room.cart.bodyH + 28, -- 784
					depth = trackDepth, -- 785
					primary = true, -- 786
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 787
					promptYieldRadius = 68 -- 788
				} -- 788
				local ____opt_31 = p.run.props.c2_curtain -- 790
				local curtainDone = (____opt_31 and ____opt_31.revealed) == true -- 790
				local postBox = findBoxById(p, "c2_post") -- 791
				if not curtainDone and postBox ~= nil and p.player.x > p.ox + 860 then -- 792
					wps[#wps + 1] = { -- 793
						id = "c2_curtain_post", -- 794
						label = "远柱放帘", -- 795
						category = "interact", -- 796
						worldX = postBox.cx, -- 797
						worldY = 84, -- 798
						depth = postBox.depth, -- 799
						primary = false, -- 800
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 801
						promptYieldRadius = 58 -- 802
					} -- 802
				end -- 802
			end -- 802
			return { -- 806
				actorRole = "zhoushu", -- 807
				cue = "机", -- 808
				headline = headline, -- 809
				urgent = false, -- 810
				stepProgress = {current = 1, total = 3}, -- 811
				waypoints = wps -- 812
			} -- 812
		end -- 812
		if not p.run.c2Latch then -- 815
			local latchBox = findBoxById(p, "c2_latch") -- 816
			return { -- 817
				actorRole = "zhoushu", -- 818
				cue = "机", -- 819
				headline = headline, -- 820
				urgent = false, -- 821
				stepProgress = {current = 2, total = 3}, -- 822
				waypoints = {{ -- 823
					id = "c2_latch", -- 824
					label = "连杆门闩", -- 825
					category = "interact", -- 826
					worldX = latchBox and latchBox.cx or p.ox + 1575, -- 827
					worldY = (latchBox and latchBox.y1 or 64) + 18, -- 828
					depth = latchBox and latchBox.depth or 0, -- 829
					primary = true, -- 830
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 831
					promptYieldRadius = 58 -- 832
				}} -- 832
			} -- 832
		end -- 832
		local wps = {{ -- 836
			id = "c2_exit", -- 837
			label = "棚尾城门", -- 838
			category = "move", -- 839
			worldX = exitX, -- 840
			worldY = 82, -- 841
			depth = 0, -- 842
			primary = true, -- 843
			depthAlignTolerance = 0 -- 844
		}} -- 844
		local lag = makeLaggingCompanionWaypoint(p) -- 846
		if lag ~= nil then -- 847
			wps[#wps + 1] = lag -- 847
		end -- 847
		return { -- 848
			actorRole = "zhoushu", -- 849
			cue = "行", -- 850
			headline = headline, -- 851
			urgent = false, -- 852
			stepProgress = {current = 3, total = 3}, -- 853
			waypoints = wps -- 854
		} -- 854
	end -- 854
	if key == "gate" then -- 859
		local ____opt_39 = p.room.story -- 860
		local g = ____opt_39 and ____opt_39.gate -- 860
		local winchX = g and g.winchX or p.ox + 118 -- 861
		local doorX = g and g.doorX or p.ox + 860 -- 862
		local exitX = g and g.exitX or p.ox + 990 -- 863
		if p.phase == "gate-idle" then -- 864
			local partnerReady = p:isGatePartnerReady() -- 865
			local nearWinch = p:isNearGateWinchZone() -- 866
			local atWinch = p:isAtGateWinch() -- 867
			local needReturn = not p.gateNeedConfirm and partnerReady and not atWinch -- 868
			local urgent = p.gateNeedConfirm or needReturn -- 869
			local headline = p.gateNeedConfirm and (nearWinch and "按 [E] 确认重新开启 45 秒守门" or "回到左侧绞盘处按 [E] 重新开启 45 秒守门") or (needReturn and "小满已到门洞 —— 速回左侧绞盘中道（或近处按 [E]）开启守点" or "守在左侧绞盘，待小满至右侧门洞即开启 45 秒守点") -- 870
			return { -- 875
				actorRole = "zhoushu", -- 876
				cue = p.gateNeedConfirm and "警" or "守", -- 877
				headline = headline, -- 878
				urgent = urgent, -- 879
				stepProgress = {current = 1, total = 3}, -- 880
				waypoints = {{ -- 881
					id = "gate_winch", -- 882
					label = needReturn and "速回绞盘" or "绞盘就位", -- 883
					category = "defend", -- 884
					worldX = winchX, -- 885
					worldY = 66, -- 886
					depth = 0, -- 887
					primary = true, -- 888
					urgent = urgent, -- 889
					groundRingRadius = 34, -- 890
					groundY = 0, -- 891
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 892
					promptYieldRadius = 56 -- 893
				}} -- 893
			} -- 893
		end -- 893
		if p.phase == "gate-hold" then -- 897
			local enemy = findNearestAliveEnemy(p, true) -- 898
			local hasAlive = enemy ~= nil -- 899
			local threatened = enemy ~= nil and enemy.warn -- 900
			local wrongSide = p.coverHug and hasAlive and not p.coverBlocking -- 901
			local wps = {} -- 902
			if enemy ~= nil then -- 903
				wps[#wps + 1] = { -- 904
					id = "gate_enemy", -- 905
					label = threatened and "举铳来敌" or "来犯敌兵", -- 906
					category = "combat", -- 907
					worldX = enemy.x, -- 908
					worldY = enemy.y + enemy.h + 22, -- 909
					depth = enemy.depth, -- 910
					primary = true, -- 911
					urgent = threatened, -- 912
					depthAlignTolerance = 0, -- 913
					promptYieldRadius = 0 -- 914
				} -- 914
			end -- 914
			if wrongSide or not p.coverHug then -- 917
				wps[#wps + 1] = { -- 918
					id = "gate_barricade", -- 919
					label = "街垒左侧掩体", -- 920
					category = "defend", -- 921
					worldX = p.ox + 502, -- 922
					worldY = 52, -- 923
					depth = 0, -- 924
					primary = enemy == nil, -- 925
					urgent = wrongSide, -- 926
					groundRingRadius = 20, -- 927
					groundY = 0, -- 928
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 929
					promptYieldRadius = 68 -- 930
				} -- 930
			end -- 930
			local headline = threatened and "倭寇举铳 —— 贴街垒按住 [SHIFT] 挡弹或先手击倒！" or (wrongSide and "背向来敌无法挡弹 —— 换到街垒左侧贴靠挡弹！" or "贴街垒按住 [SHIFT] 挡弹并瞄射守满 45 秒（血量决定分岔）") -- 933
			return { -- 938
				actorRole = "zhoushu", -- 939
				cue = (threatened or wrongSide) and "警" or "守", -- 940
				headline = headline, -- 941
				urgent = threatened or wrongSide, -- 942
				stepProgress = {current = 2, total = 3}, -- 943
				waypoints = wps -- 944
			} -- 944
		end -- 944
		if p.phase == "gate-send" then -- 947
			return { -- 948
				actorRole = "zhoushu", -- 949
				cue = "行", -- 950
				headline = "守满了！快走到右侧城门洞按 [E] 送小满出城", -- 951
				urgent = true, -- 952
				stepProgress = {current = 3, total = 3}, -- 953
				waypoints = {{ -- 954
					id = "gate_door", -- 955
					label = "城门洞送别", -- 956
					category = "interact", -- 957
					worldX = doorX, -- 958
					worldY = 94, -- 959
					depth = 0, -- 960
					primary = true, -- 961
					urgent = true, -- 962
					groundRingRadius = 36, -- 963
					groundY = 0, -- 964
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 965
					promptYieldRadius = 64 -- 966
				}} -- 966
			} -- 966
		end -- 966
		if p.phase == "gate-wait" then -- 970
			return { -- 971
				actorRole = "xiaoman", -- 972
				cue = "牵", -- 973
				headline = "门后传来两下轻叩 —— 持续按住 [E] 伸手牵起周戍（勿松手）", -- 974
				urgent = true, -- 975
				waypoints = {{ -- 976
					id = "gate_hand", -- 977
					label = "伸手牵起", -- 978
					category = "interact", -- 979
					worldX = doorX + 30, -- 980
					worldY = 84, -- 981
					depth = 0, -- 982
					primary = true, -- 983
					urgent = true, -- 984
					depthAlignTolerance = 0, -- 985
					promptYieldRadius = 80 -- 986
				}} -- 986
			} -- 986
		end -- 986
		return { -- 990
			actorRole = role, -- 991
			cue = "行", -- 992
			headline = "沿门外小道向右走出城门", -- 993
			urgent = false, -- 994
			waypoints = {{ -- 995
				id = "gate_exit", -- 996
				label = "门外小道", -- 997
				category = "move", -- 998
				worldX = exitX, -- 999
				worldY = 74, -- 1000
				depth = 0, -- 1001
				primary = true, -- 1002
				depthAlignTolerance = 0 -- 1003
			}} -- 1003
		} -- 1003
	end -- 1003
	if key == "gatepath" then -- 1009
		local ____opt_47 = p.room.story -- 1010
		local gp = ____opt_47 and ____opt_47.gatepath -- 1010
		local carryX = gp and gp.carryX or p.ox + 840 -- 1011
		local exitX = gp and gp.exitX or p.ox + 980 -- 1012
		if not p.carryOn then -- 1013
			local carryRingR = 22 -- 1014
			local stair = p.room.stairs[1] -- 1015
			local platformY = stair ~= nil and stair.y1 or 48 -- 1016
			return { -- 1017
				actorRole = "zhoushu", -- 1018
				cue = "行", -- 1019
				headline = "牵起小满沿巷路向右，踏上高石阶背起她", -- 1020
				urgent = false, -- 1021
				stepProgress = {current = 1, total = 2}, -- 1022
				waypoints = {{ -- 1023
					id = "gp_carry", -- 1024
					label = "高石阶前", -- 1025
					category = "move", -- 1026
					worldX = carryX + carryRingR, -- 1027
					worldY = platformY + 48, -- 1028
					depth = 0, -- 1029
					primary = true, -- 1030
					groundRingRadius = carryRingR, -- 1031
					groundY = platformY, -- 1032
					depthAlignTolerance = 0 -- 1033
				}} -- 1033
			} -- 1033
		end -- 1033
		return { -- 1037
			actorRole = "zhoushu", -- 1038
			cue = "行", -- 1039
			headline = "背起小满踏上高石阶，从平台尽头启程护送", -- 1040
			urgent = false, -- 1041
			stepProgress = {current = 2, total = 2}, -- 1042
			waypoints = {{ -- 1043
				id = "gp_exit", -- 1044
				label = "山路入口", -- 1045
				category = "move", -- 1046
				worldX = exitX, -- 1047
				worldY = 94, -- 1048
				depth = 0, -- 1049
				primary = true, -- 1050
				depthAlignTolerance = 0 -- 1051
			}} -- 1051
		} -- 1051
	end -- 1051
	if key == "escort1" or key == "escort2" or key == "escort3" or key == "escort4" or key == "escort5" then -- 1057
		local ____opt_53 = p.room.campaign -- 1058
		local exitX = ____opt_53 and ____opt_53.exitX or p.room.maxX - 100 -- 1058
		if key == "escort3" then -- 1061
			local crafted = p.craftBench.firstCraftDone -- 1062
			local benchBox = findBoxById(p, "e3_bench") -- 1063
			local benchX = benchBox and benchBox.cx or p.ox + 620 -- 1064
			local benchDepth = benchBox and benchBox.depth or 16 -- 1065
			if not crafted then -- 1066
				return { -- 1067
					actorRole = "zhoushu", -- 1068
					cue = "机", -- 1069
					headline = p:inCraftBenchReach() and "按 [E] 打开安全工台，使用筹码改制专属火铳" or "走到山腰安全工台旁按 [E] 改制武器", -- 1070
					urgent = false, -- 1073
					stepProgress = {current = 1, total = 2}, -- 1074
					waypoints = {{ -- 1075
						id = "e3_bench", -- 1076
						label = "安全工台", -- 1077
						category = "interact", -- 1078
						worldX = benchX, -- 1079
						worldY = 66, -- 1080
						depth = benchDepth, -- 1081
						primary = true, -- 1082
						groundRingRadius = 36, -- 1083
						groundY = 0, -- 1084
						depthAlignTolerance = 0, -- 1085
						promptYieldRadius = 72 -- 1086
					}} -- 1086
				} -- 1086
			end -- 1086
			local wps = {{ -- 1090
				id = "e3_exit", -- 1091
				label = "出站门柱", -- 1092
				category = "move", -- 1093
				worldX = exitX, -- 1094
				worldY = 82, -- 1095
				depth = 0, -- 1096
				primary = true, -- 1097
				depthAlignTolerance = 0 -- 1098
			}} -- 1098
			local target = findNearestAliveEnemy(p, false) -- 1100
			if target ~= nil then -- 1101
				wps[#wps + 1] = { -- 1102
					id = "e3_target", -- 1103
					label = "试射木靶", -- 1104
					category = "combat", -- 1105
					worldX = target.x, -- 1106
					worldY = target.y + target.h + 18, -- 1107
					depth = target.depth, -- 1108
					primary = false, -- 1109
					depthAlignTolerance = 0 -- 1110
				} -- 1110
			end -- 1110
			return { -- 1113
				actorRole = "zhoushu", -- 1114
				cue = "行", -- 1115
				headline = "改制完成！可对右侧木靶试射新枪，随后向右出站再背小满", -- 1116
				urgent = false, -- 1117
				stepProgress = {current = 2, total = 2}, -- 1118
				waypoints = wps -- 1119
			} -- 1119
		end -- 1119
		local enemy = findNearestAliveEnemy(p, true) -- 1124
		local aliveCount = countAliveEnemies(p) -- 1125
		local wps = {} -- 1126
		if key == "escort2" and #p.pickups > 0 then -- 1129
			local bestPk = p.pickups[1] -- 1130
			local bestD = 1000000000 -- 1131
			local pi = 0 -- 1132
			do -- 1132
				pi = 0 -- 1133
				while pi < #p.pickups do -- 1133
					do -- 1133
						local pk = p.pickups[pi + 1] -- 1134
						if pk.kind ~= "wood" and pk.kind ~= "bell" then -- 1135
							goto __continue99 -- 1135
						end -- 1135
						local d = math.abs(pk.x - p.player.x) -- 1136
						if d < bestD then -- 1137
							bestD = d -- 1138
							bestPk = pk -- 1139
						end -- 1139
					end -- 1139
					::__continue99:: -- 1139
					pi = pi + 1 -- 1133
				end -- 1133
			end -- 1133
			if bestPk ~= nil and (bestPk.kind == "wood" or bestPk.kind == "bell") then -- 1142
				wps[#wps + 1] = { -- 1143
					id = "e2_pk_" .. bestPk.id, -- 1144
					label = bestPk.kind == "bell" and "铃纹筹" or "木纹筹", -- 1145
					category = "interact", -- 1146
					worldX = bestPk.x, -- 1147
					worldY = bestPk.y + 34, -- 1148
					depth = bestPk.depth or 0, -- 1149
					primary = false, -- 1150
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1151
					promptYieldRadius = 48 -- 1152
				} -- 1152
			end -- 1152
		end -- 1152
		local exitLabel = key == "escort5" and "北塔门前" or (key == "escort2" and "粮棚出口" or "安全出口") -- 1157
		local exitWp = { -- 1158
			id = key .. "_exit", -- 1159
			label = exitLabel, -- 1160
			category = "move", -- 1161
			worldX = exitX, -- 1162
			worldY = 82, -- 1163
			depth = 0, -- 1164
			primary = true, -- 1165
			depthAlignTolerance = 0 -- 1166
		} -- 1166
		__TS__ArrayUnshift(wps, exitWp) -- 1168
		if enemy ~= nil and enemy.warn then -- 1170
			wps[#wps + 1] = { -- 1171
				id = key .. "_warn_enemy", -- 1172
				label = "举铳敌兵", -- 1173
				category = "combat", -- 1174
				worldX = enemy.x, -- 1175
				worldY = enemy.y + enemy.h + 22, -- 1176
				depth = enemy.depth, -- 1177
				primary = false, -- 1178
				urgent = true, -- 1179
				depthAlignTolerance = 0 -- 1180
			} -- 1180
			return { -- 1182
				actorRole = "zhoushu", -- 1183
				cue = "警", -- 1184
				headline = "敌兵举铳 —— 贴掩体按住 [SHIFT] 挡弹或翻滚避开，按 [Q] 可慢时换弹", -- 1185
				urgent = true, -- 1186
				waypoints = wps -- 1187
			} -- 1187
		end -- 1187
		if p.reloadOpen then -- 1191
			return { -- 1192
				actorRole = "zhoushu", -- 1193
				cue = "弹", -- 1194
				headline = "慢时换弹：从左下起点一笔连至右上复位（经铃纹/灯纹获特效）", -- 1195
				urgent = false, -- 1196
				waypoints = {} -- 1197
			} -- 1197
		end -- 1197
		if key == "escort2" and #p.pickups > 0 then -- 1201
			return { -- 1202
				actorRole = "zhoushu", -- 1203
				cue = "筹", -- 1204
				headline = "背负小满沿途拾取木纹筹与铃纹筹（下段工台改制用），向右出棚", -- 1205
				urgent = false, -- 1206
				waypoints = wps -- 1207
			} -- 1207
		end -- 1207
		local headline = aliveCount > 0 and (key == "escort5" and "带着改制火铳突破塔前敌兵，护小满直抵北塔门前" or "背负小满突破拦路敌兵向右脱身（[Q] 或右键可开慢时换弹盘）") or (key == "escort5" and "前方就是北塔！背着小满向右抵达塔门" or "敌阻已清，背着小满向右抵达安全出口") -- 1211
		return { -- 1218
			actorRole = "zhoushu", -- 1219
			cue = aliveCount > 0 and "战" or "行", -- 1220
			headline = headline, -- 1221
			urgent = false, -- 1222
			waypoints = wps -- 1223
		} -- 1223
	end -- 1223
	if key == "outside" then -- 1228
		if not p.cartDocked then -- 1229
			local handleX = p.cartAxle + p.room.cart.handleOffset -- 1230
			local onUpper = p.player.y >= p.room.cart.baseY - 25 -- 1231
			if not onUpper then -- 1232
				local stair = p.room.stairs[1] -- 1233
				local sx = stair ~= nil and stair.x1 or p.ox + 128 -- 1234
				return { -- 1235
					actorRole = "xiaoman", -- 1236
					cue = "行", -- 1237
					headline = "先沿左侧石阶登上二楼台面，去找红布车右柄", -- 1238
					urgent = false, -- 1239
					stepProgress = {current = 1, total = 3}, -- 1240
					waypoints = {{ -- 1241
						id = "out_stair_up", -- 1242
						label = "左侧石阶", -- 1243
						category = "move", -- 1244
						worldX = sx, -- 1245
						worldY = p.room.cart.baseY + 24, -- 1246
						depth = 0, -- 1247
						primary = true, -- 1248
						depthAlignTolerance = 0 -- 1249
					}} -- 1249
				} -- 1249
			end -- 1249
			if p.gripping then -- 1253
				local stopX = p.room.cart.endX + p.room.cart.handleOffset -- 1254
				return { -- 1255
					actorRole = "xiaoman", -- 1256
					cue = "机", -- 1257
					headline = "持续按住 [E]+[D] 拉着红布车走到右侧光环处落窝", -- 1258
					urgent = false, -- 1259
					stepProgress = {current = 1, total = 3}, -- 1260
					waypoints = {{ -- 1261
						id = "out_cart_dock", -- 1262
						label = "拉至此处", -- 1263
						category = "interact", -- 1264
						worldX = stopX, -- 1265
						worldY = p.room.cart.baseY + 26, -- 1266
						depth = p.room.cart.depth or 0, -- 1267
						primary = true, -- 1268
						groundRingRadius = 20, -- 1269
						groundY = p.room.cart.baseY, -- 1270
						depthAlignTolerance = 0, -- 1271
						promptYieldRadius = 0 -- 1272
					}} -- 1272
				} -- 1272
			end -- 1272
			return { -- 1276
				actorRole = "xiaoman", -- 1277
				cue = "机", -- 1278
				headline = p:cartHandleInReach() and "按住 [E]+[D] 把红布车向右拉入空车窝" or "走到红布车右侧车柄处，按住 [E]+[D] 拉入空车窝", -- 1279
				urgent = false, -- 1282
				stepProgress = {current = 1, total = 3}, -- 1283
				waypoints = {{ -- 1284
					id = "out_cart_handle", -- 1285
					label = "红布车右柄", -- 1286
					category = "interact", -- 1287
					worldX = handleX, -- 1288
					worldY = p.room.cart.baseY + p.room.cart.bodyH + 26, -- 1289
					depth = 0, -- 1290
					primary = true, -- 1291
					depthAlignTolerance = 28, -- 1292
					promptYieldRadius = 64 -- 1293
				}} -- 1293
			} -- 1293
		end -- 1293
		local archCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5 -- 1297
		local archRingR = 32 -- 1298
		local inOrPastArch = p.checkpoint >= p.room.arch.x1 or p.player.y <= p.room.arch.y + 22 and p.player.x >= archCx - archRingR -- 1299
		if not inOrPastArch then -- 1301
			if p.player.y > p.room.arch.y + 22 then -- 1302
				local stair = p.room.stairs[1] -- 1303
				local sx = stair ~= nil and stair.x0 - 4 or p.ox + 52 -- 1304
				return { -- 1305
					actorRole = "xiaoman", -- 1306
					cue = "行", -- 1307
					headline = "车轮落窝、拱栓已收！返回左侧石阶下回地面", -- 1308
					urgent = false, -- 1309
					stepProgress = {current = 2, total = 3}, -- 1310
					waypoints = {{ -- 1311
						id = "out_stair_down", -- 1312
						label = "下楼石阶", -- 1313
						category = "move", -- 1314
						worldX = sx, -- 1315
						worldY = 42, -- 1316
						depth = 0, -- 1317
						primary = true, -- 1318
						depthAlignTolerance = 0, -- 1319
						promptYieldRadius = 68 -- 1320
					}} -- 1320
				} -- 1320
			end -- 1320
			return { -- 1324
				actorRole = "xiaoman", -- 1325
				cue = "潜", -- 1326
				headline = "走到低矮拱洞口，按住 [CTRL] 蹲伏向右穿过矮拱", -- 1327
				urgent = false, -- 1328
				stepProgress = {current = 2, total = 3}, -- 1329
				waypoints = {{ -- 1330
					id = "out_arch", -- 1331
					label = "低矮拱洞", -- 1332
					category = "move", -- 1333
					worldX = archCx, -- 1334
					worldY = 32, -- 1335
					depth = 0, -- 1336
					primary = true, -- 1337
					groundRingRadius = archRingR, -- 1338
					groundY = 0, -- 1339
					depthAlignTolerance = 36, -- 1340
					promptYieldRadius = 66 -- 1341
				}} -- 1341
			} -- 1341
		end -- 1341
		return { -- 1345
			actorRole = "xiaoman", -- 1346
			cue = "行", -- 1347
			headline = p.player.x < p.room.arch.x1 and "保持 [CTRL] 蹲伏穿出矮拱，沿墙根小路向右前往北塔" or "沿墙根小路向右，朝远方北塔灯火前行", -- 1348
			urgent = false, -- 1351
			stepProgress = {current = 3, total = 3}, -- 1352
			waypoints = {{ -- 1353
				id = "out_exit", -- 1354
				label = "墙根去路", -- 1355
				category = "move", -- 1356
				worldX = p.ox + 1160, -- 1357
				worldY = 84, -- 1358
				depth = 0, -- 1359
				primary = true, -- 1360
				depthAlignTolerance = 0 -- 1361
			}} -- 1361
		} -- 1361
	end -- 1361
	if key == "village" then -- 1367
		local tableCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5 -- 1368
		if p.scavChase then -- 1369
			return { -- 1370
				actorRole = "xiaoman", -- 1371
				cue = "危", -- 1372
				headline = "拾荒者追来 —— 速按 [CTRL] 钻进木桌底下甩开视线！", -- 1373
				urgent = true, -- 1374
				stepProgress = {current = 2, total = 3}, -- 1375
				waypoints = {{ -- 1376
					id = "vil_table_hide", -- 1377
					label = "钻进桌底", -- 1378
					category = "defend", -- 1379
					worldX = tableCx, -- 1380
					worldY = 28, -- 1381
					depth = 0, -- 1382
					primary = true, -- 1383
					urgent = true, -- 1384
					groundRingRadius = 38, -- 1385
					groundY = 0, -- 1386
					depthAlignTolerance = 32, -- 1387
					promptYieldRadius = 56 -- 1388
				}} -- 1388
			} -- 1388
		end -- 1388
		if p.passed then -- 1392
			local culvX = p.ox + (CULVERT.left + CULVERT.right) * 0.5 -- 1393
			local culvDepth = (CULVERT.front + CULVERT.back) * 0.5 -- 1394
			return { -- 1395
				actorRole = "xiaoman", -- 1396
				cue = "潜", -- 1397
				headline = "走到右侧后墙暗渠口，按 [W] 贴近后墙并按 [CTRL] 蹲伏钻入", -- 1398
				urgent = false, -- 1399
				stepProgress = {current = 3, total = 3}, -- 1400
				waypoints = {{ -- 1401
					id = "vil_culvert", -- 1402
					label = "后墙暗渠", -- 1403
					category = "move", -- 1404
					worldX = culvX, -- 1405
					worldY = 30, -- 1406
					depth = culvDepth, -- 1407
					primary = true, -- 1408
					groundRingRadius = 32, -- 1409
					groundY = 0, -- 1410
					depthAlignTolerance = 24, -- 1411
					promptYieldRadius = 58 -- 1412
				}} -- 1412
			} -- 1412
		end -- 1412
		if p.hasBottle then -- 1416
			local basinX = p.room.basinX or p.ox + 548 -- 1417
			local brickX = p.room.brickX or p.ox + 608 -- 1418
			return { -- 1419
				actorRole = "xiaoman", -- 1420
				cue = "诱", -- 1421
				headline = "按住 [F] 瞄准右侧铁盆或砖地松手投瓶，引开拾荒者", -- 1422
				urgent = false, -- 1423
				stepProgress = {current = 2, total = 3}, -- 1424
				waypoints = {{ -- 1425
					id = "vil_basin", -- 1427
					label = "投向铁盆", -- 1428
					category = "throw", -- 1429
					worldX = basinX, -- 1430
					worldY = 22, -- 1431
					depth = 18, -- 1432
					primary = true, -- 1433
					groundRingRadius = 30, -- 1434
					groundY = 0, -- 1435
					depthAlignTolerance = 0, -- 1436
					promptYieldRadius = 0 -- 1437
				}, { -- 1439
					id = "vil_brick", -- 1440
					label = "砖地响点", -- 1441
					category = "throw", -- 1442
					worldX = brickX, -- 1443
					worldY = 16, -- 1444
					depth = 0, -- 1445
					primary = false, -- 1446
					groundRingRadius = 24, -- 1447
					groundY = 0, -- 1448
					depthAlignTolerance = 0, -- 1449
					promptYieldRadius = 0 -- 1450
				}} -- 1450
			} -- 1450
		end -- 1450
		if p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 1455
			local passX = p.room.passLine or p.ox + 440 -- 1456
			return { -- 1457
				actorRole = "xiaoman", -- 1458
				cue = "潜", -- 1459
				headline = "拾荒者已被声响引开 —— 趁隙从桌前绕行或按 [CTRL] 钻过桌底！", -- 1460
				urgent = false, -- 1461
				stepProgress = {current = 2, total = 3}, -- 1462
				waypoints = {{ -- 1463
					id = "vil_pass", -- 1464
					label = "越过院中", -- 1465
					category = "move", -- 1466
					worldX = passX + 18, -- 1467
					worldY = 34, -- 1468
					depth = 0, -- 1469
					primary = true, -- 1470
					depthAlignTolerance = 0, -- 1471
					promptYieldRadius = 62 -- 1472
				}} -- 1472
			} -- 1472
		end -- 1472
		local bottle = p.room.bottle -- 1476
		return { -- 1477
			actorRole = "xiaoman", -- 1478
			cue = "潜", -- 1479
			headline = "先到左侧瓶架旁按 [E] 拾起陶瓶，再投响引开拾荒者", -- 1480
			urgent = false, -- 1481
			stepProgress = {current = 1, total = 3}, -- 1482
			waypoints = {{ -- 1483
				id = "vil_bottle", -- 1484
				label = "瓶架拾瓶", -- 1485
				category = "interact", -- 1486
				worldX = bottle and bottle.x or p.ox + 112, -- 1487
				worldY = (bottle and bottle.y or 52) + 22, -- 1488
				depth = 0, -- 1489
				primary = true, -- 1490
				depthAlignTolerance = 36, -- 1491
				promptYieldRadius = 60 -- 1492
			}} -- 1492
		} -- 1492
	end -- 1492
	if key == "forest" then -- 1498
		local burrowX0 = p.ox + FOREST_BURROW.x -- 1499
		local burrowX1 = burrowX0 + FOREST_BURROW.w -- 1500
		local burrowCx = (burrowX0 + burrowX1) * 0.5 -- 1501
		local burrowRingR = 32 -- 1502
		local burrowDepth = (FOREST_BURROW.depth.min + FOREST_BURROW.depth.max) * 0.5 -- 1503
		local burrowDepthTol = 50 -- 1504
		local creekCx = p.ox + 1220 -- 1505
		local exitX = p.ox + 1500 -- 1506
		if p.dogState == "chase" then -- 1507
			local shelters = {{ -- 1508
				x = burrowCx, -- 1520
				depth = burrowDepth, -- 1521
				tol = burrowDepthTol, -- 1522
				minX = burrowX0, -- 1523
				maxX = burrowX1, -- 1524
				minD = FOREST_BURROW.depth.min, -- 1525
				maxD = FOREST_BURROW.depth.max, -- 1526
				ringR = 34, -- 1527
				label = "树根窄洞" -- 1528
			}} -- 1528
			local bi = 0 -- 1531
			do -- 1531
				bi = 0 -- 1532
				while bi < #FOREST_BUSH_ZONES do -- 1532
					local bz = FOREST_BUSH_ZONES[bi + 1] -- 1533
					local bx0 = p.ox + bz.x0 -- 1534
					local bx1 = p.ox + bz.x1 -- 1535
					local bdMid = (bz.depth.min + bz.depth.max) * 0.5 -- 1536
					local bdHalf = (bz.depth.max - bz.depth.min) * 0.5 -- 1537
					shelters[#shelters + 1] = { -- 1538
						x = (bx0 + bx1) * 0.5, -- 1539
						depth = bdMid, -- 1540
						tol = math.max( -- 1541
							36, -- 1541
							math.floor(bdHalf + 0.5) -- 1541
						), -- 1541
						minX = bx0, -- 1542
						maxX = bx1, -- 1543
						minD = bz.depth.min, -- 1544
						maxD = bz.depth.max, -- 1545
						ringR = math.min( -- 1546
							34, -- 1546
							math.max( -- 1546
								24, -- 1546
								math.floor((bx1 - bx0) * 0.42 + 0.5) -- 1546
							) -- 1546
						), -- 1546
						label = bz.label -- 1547
					} -- 1547
					bi = bi + 1 -- 1532
				end -- 1532
			end -- 1532
			local best = shelters[1] -- 1550
			local bestDist = math.abs(p.player.x - best.x) -- 1551
			local si = 1 -- 1552
			do -- 1552
				si = 1 -- 1553
				while si < #shelters do -- 1553
					local d = math.abs(p.player.x - shelters[si + 1].x) -- 1554
					if d < bestDist then -- 1555
						bestDist = d -- 1556
						best = shelters[si + 1] -- 1557
					end -- 1557
					si = si + 1 -- 1553
				end -- 1553
			end -- 1553
			local inShelter = p.player.crouch and p.player.x >= best.minX and p.player.x <= best.maxX and p.player.depth >= best.minD and p.player.depth <= best.maxD -- 1560
			return { -- 1563
				actorRole = "xiaoman", -- 1564
				cue = "危", -- 1565
				headline = inShelter and "已入隐蔽区 —— 保持 [CTRL] 伏低不动，等猎犬退回！" or "猎犬追来 —— 速按 [CTRL] 伏低躲进光环内的草丛或树根窄洞！", -- 1566
				urgent = true, -- 1569
				waypoints = {{ -- 1570
					id = "for_hide", -- 1571
					label = best.label, -- 1572
					category = "defend", -- 1573
					worldX = best.x, -- 1574
					worldY = 30, -- 1575
					depth = best.depth, -- 1576
					primary = true, -- 1577
					urgent = true, -- 1578
					groundRingRadius = best.ringR, -- 1579
					groundY = 0, -- 1580
					depthAlignTolerance = best.tol -- 1581
				}} -- 1581
			} -- 1581
		end -- 1581
		if p.dogState == "ear" then -- 1585
			return { -- 1586
				actorRole = "xiaoman", -- 1587
				cue = "警", -- 1588
				headline = "猎犬竖耳警觉 —— 立刻按住 [CTRL] 伏低不动，等它退回", -- 1589
				urgent = true, -- 1590
				waypoints = {{ -- 1591
					id = "for_dog", -- 1592
					label = "警觉猎犬", -- 1593
					category = "combat", -- 1594
					worldX = p.dogX, -- 1595
					worldY = 56, -- 1596
					depth = 6, -- 1597
					primary = true, -- 1598
					urgent = true, -- 1599
					depthAlignTolerance = 0 -- 1600
				}} -- 1600
			} -- 1600
		end -- 1600
		local inBurrowRing = p.player.crouch and p.player.x >= burrowCx - burrowRingR and p.player.depth >= FOREST_BURROW.depth.min and p.player.depth <= FOREST_BURROW.depth.max -- 1604
		local passedBurrow = p.player.x >= burrowX1 or inBurrowRing -- 1608
		if not passedBurrow then -- 1609
			return { -- 1610
				actorRole = "xiaoman", -- 1611
				cue = "潜", -- 1612
				headline = "按住 [CTRL] 蹲伏穿过前方树根窄洞", -- 1613
				urgent = false, -- 1614
				stepProgress = {current = 1, total = 3}, -- 1615
				waypoints = {{ -- 1616
					id = "for_burrow", -- 1617
					label = "树根窄洞", -- 1618
					category = "move", -- 1619
					worldX = burrowCx, -- 1620
					worldY = 28, -- 1621
					depth = burrowDepth, -- 1622
					primary = true, -- 1623
					groundRingRadius = burrowRingR, -- 1624
					groundY = 0, -- 1625
					depthAlignTolerance = burrowDepthTol -- 1626
				}} -- 1626
			} -- 1626
		end -- 1626
		if p.player.x < p.ox + 1160 then -- 1630
			return { -- 1631
				actorRole = "xiaoman", -- 1632
				cue = "潜", -- 1633
				headline = p.player.x < burrowX1 and "保持 [CTRL] 穿出树根窄洞，随后借高草丛避开巡逻猎犬前往溪湾" or "按住 [CTRL] 躲进高草丛隐蔽或 [SHIFT] 轻步避开猎犬，前往溪湾", -- 1634
				urgent = false, -- 1637
				stepProgress = {current = 2, total = 3}, -- 1638
				waypoints = {{ -- 1639
					id = "for_creek", -- 1640
					label = "溪湾去路", -- 1641
					category = "move", -- 1642
					worldX = creekCx, -- 1643
					worldY = 48, -- 1644
					depth = 0, -- 1645
					primary = true, -- 1646
					depthAlignTolerance = 0 -- 1647
				}} -- 1647
			} -- 1647
		end -- 1647
		return { -- 1651
			actorRole = "xiaoman", -- 1652
			cue = "行", -- 1653
			headline = "踏过溪湾，沿林缘走向远方北塔孤灯", -- 1654
			urgent = false, -- 1655
			stepProgress = {current = 3, total = 3}, -- 1656
			waypoints = {{ -- 1657
				id = "for_exit", -- 1658
				label = "北塔林缘", -- 1659
				category = "move", -- 1660
				worldX = exitX, -- 1661
				worldY = 74, -- 1662
				depth = 0, -- 1663
				primary = true, -- 1664
				depthAlignTolerance = 0 -- 1665
			}} -- 1665
		} -- 1665
	end -- 1665
	if key == "tower" then -- 1671
		local ____opt_65 = p.room.story -- 1672
		local ____opt_63 = ____opt_65 and ____opt_65.tower -- 1672
		local doorX = ____opt_63 and ____opt_63.doorX or p.ox + 445 -- 1672
		local deskX = p.ox + 605 -- 1673
		if p.phase == "tower-wait" then -- 1674
			return { -- 1675
				actorRole = "xiaoman", -- 1676
				cue = "行", -- 1677
				headline = "走到北塔木门前按 [E] 轻叩两下", -- 1678
				urgent = false, -- 1679
				stepProgress = {current = 1, total = 3}, -- 1680
				waypoints = {{ -- 1681
					id = "tow_door", -- 1682
					label = "北塔木门", -- 1683
					category = "interact", -- 1684
					worldX = doorX, -- 1685
					worldY = 82, -- 1686
					depth = 0, -- 1687
					primary = true, -- 1688
					depthAlignTolerance = 0, -- 1689
					promptYieldRadius = 68 -- 1690
				}} -- 1690
			} -- 1690
		end -- 1690
		if p.phase == "tower-enter" then -- 1694
			return { -- 1695
				actorRole = "xiaoman", -- 1696
				cue = "行", -- 1697
				headline = "塔门已开，向右跨过门槛走向值夜桌", -- 1698
				urgent = false, -- 1699
				stepProgress = {current = 2, total = 3}, -- 1700
				waypoints = {{ -- 1701
					id = "tow_desk_walk", -- 1702
					label = "值夜桌", -- 1703
					category = "move", -- 1704
					worldX = deskX, -- 1705
					worldY = 54, -- 1706
					depth = 0, -- 1707
					primary = true, -- 1708
					depthAlignTolerance = 0, -- 1709
					promptYieldRadius = 240 -- 1710
				}} -- 1710
			} -- 1710
		end -- 1710
		if p.phase == "tower-desk" then -- 1714
			local nearDesk = p:isNearTowerDesk() -- 1715
			return { -- 1716
				actorRole = p.childMode and "xiaoman" or "zhoushu", -- 1717
				cue = "交", -- 1718
				headline = nearDesk and "站在值夜桌前长按 [E]，交出红布袋、铜腰牌与纸条" or "走近值夜桌前，再长按 [E] 交出红布袋、铜腰牌与纸条", -- 1719
				urgent = nearDesk, -- 1722
				stepProgress = {current = 3, total = 3}, -- 1723
				waypoints = {{ -- 1724
					id = "tow_desk_give", -- 1725
					label = nearDesk and "长按交物" or "走近值夜桌", -- 1726
					category = nearDesk and "interact" or "move", -- 1727
					worldX = deskX, -- 1728
					worldY = 54, -- 1729
					depth = 0, -- 1730
					primary = true, -- 1731
					urgent = nearDesk, -- 1732
					groundRingRadius = nearDesk and 0 or 48, -- 1733
					groundY = 0, -- 1734
					depthAlignTolerance = nearDesk and 0 or 72, -- 1735
					promptYieldRadius = 112 -- 1736
				}} -- 1736
			} -- 1736
		end -- 1736
		return emptyGuide(p) -- 1740
	end -- 1740
	if key == "museum" then -- 1744
		local ____opt_67 = p.room.story -- 1745
		local m = ____opt_67 and ____opt_67.museum -- 1745
		local cabX = m and m.cabinetX or p.ox + 200 -- 1746
		local hallX = m and m.hallX or p.ox + 900 -- 1747
		local lampX = m and m.lampX or p.ox + 1250 -- 1748
		if p.phase == "museum-cabinet" then -- 1749
			return { -- 1750
				actorRole = "zhoushu", -- 1751
				cue = "瞻", -- 1752
				headline = "走到玻璃展柜前按 [E] 收枪入袖", -- 1753
				urgent = false, -- 1754
				stepProgress = {current = 1, total = 4}, -- 1755
				waypoints = {{ -- 1756
					id = "mus_cab", -- 1757
					label = "铜腰牌展柜", -- 1758
					category = "interact", -- 1759
					worldX = cabX, -- 1760
					worldY = 78, -- 1761
					depth = 0, -- 1762
					primary = true, -- 1763
					depthAlignTolerance = 0, -- 1764
					promptYieldRadius = 68 -- 1765
				}} -- 1765
			} -- 1765
		end -- 1765
		if p.phase == "museum-hall" then -- 1769
			local atHall = p.player.x >= hallX -- 1770
			return { -- 1771
				actorRole = "zhoushu", -- 1772
				cue = atHall and "听" or "行", -- 1773
				headline = atHall and "已到西厅走廊 —— 按 [E] 倾听远处孩子的脚步声" or "沿西厅长廊向右前行至走廊处，按 [E] 倾听孩子的脚步声", -- 1774
				urgent = false, -- 1777
				stepProgress = {current = 2, total = 4}, -- 1778
				waypoints = {{ -- 1779
					id = "mus_hall", -- 1780
					label = "西厅走廊", -- 1781
					category = atHall and "interact" or "move", -- 1782
					worldX = hallX, -- 1783
					worldY = 84, -- 1784
					depth = 0, -- 1785
					primary = true, -- 1786
					depthAlignTolerance = 0, -- 1787
					promptYieldRadius = 72 -- 1788
				}} -- 1788
			} -- 1788
		end -- 1788
		if p.phase == "museum-lamp" then -- 1792
			return { -- 1793
				actorRole = "zhoushu", -- 1794
				cue = "灯", -- 1795
				headline = "走到末厅西窗下按 [E]，把展灯转向西窗", -- 1796
				urgent = false, -- 1797
				stepProgress = {current = 3, total = 4}, -- 1798
				waypoints = {{ -- 1799
					id = "mus_lamp", -- 1800
					label = "末厅西窗灯", -- 1801
					category = "interact", -- 1802
					worldX = lampX, -- 1803
					worldY = 88, -- 1804
					depth = 0, -- 1805
					primary = true, -- 1806
					depthAlignTolerance = 0, -- 1807
					promptYieldRadius = 68 -- 1808
				}} -- 1808
			} -- 1808
		end -- 1808
		if p.phase == "museum-return" then -- 1812
			return { -- 1813
				actorRole = "zhoushu", -- 1814
				cue = "归", -- 1815
				headline = "折返玻璃展柜旁按 [E] 轻敲两下", -- 1816
				urgent = false, -- 1817
				stepProgress = {current = 4, total = 4}, -- 1818
				waypoints = {{ -- 1819
					id = "mus_ret", -- 1820
					label = "回到展柜边", -- 1821
					category = "interact", -- 1822
					worldX = cabX, -- 1823
					worldY = 78, -- 1824
					depth = 0, -- 1825
					primary = true, -- 1826
					depthAlignTolerance = 0, -- 1827
					promptYieldRadius = 68 -- 1828
				}} -- 1828
			} -- 1828
		end -- 1828
		return { -- 1832
			actorRole = "zhoushu", -- 1833
			cue = "灯", -- 1834
			headline = "西窗灯火常明，可在柜边按 [E] 静望或随时暂歇返回", -- 1835
			urgent = false, -- 1836
			stepProgress = {current = 4, total = 4}, -- 1837
			waypoints = {} -- 1838
		} -- 1838
	end -- 1838
	if key == "city_night" then -- 1843
		local px = p.player.x -- 1844
		if p.phase == "prologue-escape" then -- 1845
			return { -- 1846
				actorRole = "xiaoman", -- 1847
				cue = "危", -- 1848
				headline = "快向右奔跑躲进倒柜后方！", -- 1849
				urgent = true, -- 1850
				waypoints = {{ -- 1851
					id = "cn_cab", -- 1852
					label = "倒柜躲避", -- 1852
					category = "defend", -- 1852
					worldX = p.ox + PROLOGUE_CABINET_LOCAL_X, -- 1853
					worldY = 42, -- 1853
					depth = 0, -- 1853
					primary = true, -- 1854
					urgent = true, -- 1854
					groundRingRadius = 18, -- 1854
					groundY = 0, -- 1854
					depthAlignTolerance = 0, -- 1855
					promptYieldRadius = 40 -- 1855
				}} -- 1855
			} -- 1855
		end -- 1855
		if p.phase == "prologue-wait" then -- 1859
			return { -- 1860
				actorRole = "zhoushu", -- 1861
				cue = "行", -- 1862
				headline = "按 [W/S] 绕过倒柜走近小满，按 [E] 递出红布袋与铜腰牌", -- 1863
				urgent = false, -- 1864
				waypoints = {{ -- 1865
					id = "cn_give", -- 1866
					label = "倒柜后小满", -- 1866
					category = "interact", -- 1866
					worldX = p.partner.x, -- 1867
					worldY = p.partner.y + p.partner.h + 24, -- 1867
					depth = p.partner.depth, -- 1867
					primary = true, -- 1868
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1868
					promptYieldRadius = 56 -- 1868
				}} -- 1868
			} -- 1868
		end -- 1868
		if p.phase == "prologue-follow" then -- 1872
			return { -- 1873
				actorRole = "zhoushu", -- 1874
				cue = "行", -- 1875
				headline = "带小满走出周家屋门，经后院往城西集市", -- 1876
				urgent = false, -- 1877
				waypoints = {{ -- 1878
					id = "cn_house_door", -- 1879
					label = "周家屋门", -- 1879
					category = "move", -- 1879
					worldX = 650, -- 1880
					worldY = 74, -- 1880
					depth = 0, -- 1880
					primary = true, -- 1880
					depthAlignTolerance = 0, -- 1881
					promptYieldRadius = 68 -- 1881
				}} -- 1881
			} -- 1881
		end -- 1881
		if p.phase == "city-explore" then -- 1885
			local nearEnemyX = -1 -- 1887
			local nearEnemyD = 1000000000 -- 1888
			local ei = 0 -- 1889
			do -- 1889
				ei = 0 -- 1890
				while ei < #p.enemies do -- 1890
					local e = p.enemies[ei + 1] -- 1891
					if e.alive and e.x >= px - 140 and e.x <= px + 520 then -- 1892
						local d = math.abs(e.x - px) -- 1893
						if d < nearEnemyD then -- 1894
							nearEnemyD = d -- 1894
							nearEnemyX = e.x -- 1894
						end -- 1894
					end -- 1894
					ei = ei + 1 -- 1890
				end -- 1890
			end -- 1890
			if nearEnemyX >= 0 then -- 1897
				return { -- 1898
					actorRole = "zhoushu", -- 1899
					cue = "战", -- 1900
					headline = "贴掩体按 [Shift] 避弹，左键点射清除前方敌兵", -- 1901
					urgent = false, -- 1902
					waypoints = {} -- 1903
				} -- 1903
			end -- 1903
			if px < 2740 then -- 1906
				return { -- 1907
					actorRole = "zhoushu", -- 1907
					cue = "行", -- 1907
					headline = "护小满穿过城西集市与布行，向东赴石牌楼", -- 1907
					urgent = false, -- 1907
					waypoints = {} -- 1907
				} -- 1907
			end -- 1907
			if px < 3880 and not p.run.c1Latch then -- 1909
				return { -- 1910
					actorRole = "zhoushu", -- 1911
					cue = "锁", -- 1911
					headline = "清完候检院巡卒，走到粮棚侧门前按 [E] 抬起横闩", -- 1912
					urgent = false, -- 1913
					waypoints = {{ -- 1914
						id = "cn_c1_latch", -- 1915
						label = "粮棚侧门横闩", -- 1915
						category = "interact", -- 1915
						worldX = 3746, -- 1916
						worldY = 56, -- 1916
						depth = 0, -- 1916
						primary = true, -- 1916
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1917
						promptYieldRadius = 62 -- 1917
					}} -- 1917
				} -- 1917
			end -- 1917
			if px < 5340 then -- 1921
				if not p.cartDocked then -- 1922
					return { -- 1923
						actorRole = "zhoushu", -- 1924
						cue = "车", -- 1924
						headline = "握住红布板车车柄 [E]，按 [D] 推入石槽轮窝", -- 1925
						urgent = false, -- 1926
						waypoints = {{ -- 1927
							id = "cn_cart", -- 1928
							label = "红布板车", -- 1928
							category = "interact", -- 1928
							worldX = p.cartAxle + p.room.cart.handleOffset, -- 1929
							worldY = 42, -- 1929
							depth = 0, -- 1929
							primary = true, -- 1929
							depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1930
							promptYieldRadius = 64 -- 1930
						}} -- 1930
					} -- 1930
				end -- 1930
				if not p.run.c2Latch then -- 1934
					return { -- 1935
						actorRole = "zhoushu", -- 1936
						cue = "锁", -- 1936
						headline = "车轮已入窝 —— 到连杆前按 [E] 抬闩打开北城门通道", -- 1937
						urgent = false, -- 1938
						waypoints = {{ -- 1939
							id = "cn_c2_latch", -- 1940
							label = "连杆抬闩", -- 1940
							category = "interact", -- 1940
							worldX = 5056, -- 1941
							worldY = 56, -- 1941
							depth = 0, -- 1941
							primary = true, -- 1941
							depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1942
							promptYieldRadius = 62 -- 1942
						}} -- 1942
					} -- 1942
				end -- 1942
			end -- 1942
			return { -- 1947
				actorRole = "zhoushu", -- 1947
				cue = "行", -- 1947
				headline = "直行走出军粮棚，进入北城门广场", -- 1947
				urgent = false, -- 1947
				waypoints = {} -- 1947
			} -- 1947
		end -- 1947
		local ____opt_75 = p.room.story -- 1950
		local g = ____opt_75 and ____opt_75.gate -- 1950
		if g ~= nil then -- 1951
			if p.phase == "gate-idle" then -- 1952
				return { -- 1953
					actorRole = "zhoushu", -- 1954
					cue = "守", -- 1954
					headline = p:isGatePartnerReady() and "小满已躲进门洞 —— 回到左侧绞盘启动守城门" or "护小满走到右侧城门洞，再回左侧绞盘拉升铁闸", -- 1955
					urgent = true, -- 1956
					waypoints = {{ -- 1957
						id = "cn_winch", -- 1958
						label = "城门绞盘", -- 1958
						category = "defend", -- 1958
						worldX = g.winchX, -- 1959
						worldY = 64, -- 1959
						depth = 0, -- 1959
						primary = true, -- 1959
						urgent = true, -- 1959
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1960
						promptYieldRadius = 68 -- 1960
					}} -- 1960
				} -- 1960
			end -- 1960
			if p.phase == "gate-hold" then -- 1964
				local remain = math.max( -- 1965
					0, -- 1965
					math.ceil((g.holdTicks - p.gateTick) / 60) -- 1965
				) -- 1965
				return { -- 1966
					actorRole = "zhoushu", -- 1967
					cue = "守", -- 1967
					headline = ("死守北城门（余 " .. tostring(remain)) .. " 秒）· 贴街垒按 [Shift] 挡弹，保住体力", -- 1968
					urgent = p.hp * 100 < 80 * math.max(1, p.maxHp), -- 1969
					waypoints = {} -- 1970
				} -- 1970
			end -- 1970
			if p.phase == "gate-send" then -- 1973
				return { -- 1974
					actorRole = "zhoushu", -- 1975
					cue = "送", -- 1975
					headline = "铁闸已起 —— 速到城门洞边按 [E] 送小满出城", -- 1976
					urgent = true, -- 1977
					waypoints = {{ -- 1978
						id = "cn_gate_send", -- 1979
						label = "送小满出城", -- 1979
						category = "interact", -- 1979
						worldX = g.doorX, -- 1980
						worldY = 74, -- 1980
						depth = 0, -- 1980
						primary = true, -- 1980
						urgent = true, -- 1980
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1981
						promptYieldRadius = 68 -- 1981
					}} -- 1981
				} -- 1981
			end -- 1981
			if p.phase == "gate-wait" then -- 1985
				return { -- 1986
					actorRole = "xiaoman", -- 1986
					cue = "牵", -- 1986
					headline = "门内传来两下轻敲 —— 长按 [E] 牵起哥哥的手", -- 1986
					urgent = true, -- 1986
					waypoints = {} -- 1986
				} -- 1986
			end -- 1986
			if p.phase == "gate-walk" then -- 1988
				return { -- 1989
					actorRole = "xiaoman", -- 1989
					cue = "行", -- 1989
					headline = "向北走出城门，顺着远方微灯去北塔", -- 1989
					urgent = false, -- 1989
					waypoints = {} -- 1989
				} -- 1989
			end -- 1989
		end -- 1989
	end -- 1989
	if key == "north_road" then -- 1995
		local px = p.player.x -- 1996
		if not p.northCarryDone then -- 1997
			return { -- 1998
				actorRole = "zhoushu", -- 1998
				cue = "行", -- 1998
				headline = "牵小满沿城外残坊向东行至高石阶，背起她上山", -- 1998
				urgent = false, -- 1998
				waypoints = {} -- 1998
			} -- 1998
		end -- 1998
		if px >= 2420 and px <= 3060 then -- 2000
			if p.run.story.craftedWeapon == "" then -- 2001
				return { -- 2002
					actorRole = "zhoushu", -- 2003
					cue = "工", -- 2003
					headline = "在山腰避风棚工台前按 [E] 改制火铳（也可直接继续东行）", -- 2004
					urgent = false, -- 2005
					waypoints = {{ -- 2006
						id = "nr_bench", -- 2007
						label = "改制工台", -- 2007
						category = "interact", -- 2007
						worldX = 2620, -- 2008
						worldY = 54, -- 2008
						depth = 0, -- 2008
						primary = true, -- 2008
						depthAlignTolerance = 0, -- 2009
						promptYieldRadius = 72 -- 2009
					}} -- 2009
				} -- 2009
			end -- 2009
			return { -- 2013
				actorRole = "zhoushu", -- 2013
				cue = "行", -- 2013
				headline = "可对草靶试射新铳，或向东离棚背起小满冲刺北塔", -- 2013
				urgent = false, -- 2013
				waypoints = {} -- 2013
			} -- 2013
		end -- 2013
		return { -- 2015
			actorRole = "zhoushu", -- 2015
			cue = "行", -- 2015
			headline = "背负小满沿北山道突围，直抵远方北塔孤灯", -- 2015
			urgent = false, -- 2015
			waypoints = {} -- 2015
		} -- 2015
	end -- 2015
	return emptyGuide(p) -- 2018
end -- 211
return ____exports -- 211
