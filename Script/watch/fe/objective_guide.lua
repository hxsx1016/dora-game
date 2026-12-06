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
local XIAOMAN_WORLD = ____rooms.XIAOMAN_WORLD -- 11
local XIAOMAN_WORLD_BUSH_ZONES = ____rooms.XIAOMAN_WORLD_BUSH_ZONES -- 11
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
--- 在无缝大地图的当前解锁分区 [minX, maxX] 内查找活跃交战敌兵（忽略草靶与身后过远敌兵）：
-- - 优先返回正在举铳预警（warnT > 0）的最近威胁；
-- - 否则返回警戒带（身后 180u / 前方 520u，持盾手 620u）内最近敌兵。
local function findActiveZoneEnemy(p, minX, maxX) -- 138
	local px = p.player.x -- 139
	local bestWarn -- 140
	local bestWarnDist = 1000000000 -- 141
	local bestNear -- 142
	local bestNearDist = 1000000000 -- 143
	local i = 0 -- 144
	do -- 144
		i = 0 -- 145
		while i < #p.enemies do -- 145
			do -- 145
				local e = p.enemies[i + 1] -- 146
				if not e.alive or e.kind == "target" then -- 146
					goto __continue17 -- 147
				end -- 147
				if e.x < minX or e.x > maxX then -- 147
					goto __continue17 -- 148
				end -- 148
				local kind = e.kind or "gunner" -- 149
				local warn = e.warnT > 0 -- 150
				local dx = e.x - px -- 151
				local adx = math.abs(dx) -- 152
				local aheadCap = kind == "shield" and 620 or (kind == "breaker" and 560 or 520) -- 153
				local engaged = warn or dx >= -180 and dx <= aheadCap -- 154
				if not engaged then -- 154
					goto __continue17 -- 155
				end -- 155
				local info = { -- 156
					x = e.x, -- 156
					y = e.y, -- 156
					h = e.h, -- 156
					depth = e.depth or 0, -- 156
					warn = warn, -- 156
					kind = kind -- 156
				} -- 156
				if warn and adx < bestWarnDist then -- 156
					bestWarnDist = adx -- 158
					bestWarn = info -- 159
				end -- 159
				if adx < bestNearDist then -- 159
					bestNearDist = adx -- 162
					bestNear = info -- 163
				end -- 163
			end -- 163
			::__continue17:: -- 163
			i = i + 1 -- 145
		end -- 145
	end -- 145
	return bestWarn or bestNear -- 166
end -- 138
local function hasAliveZoneEnemy(p, minX, maxX) -- 169
	local i = 0 -- 170
	do -- 170
		i = 0 -- 171
		while i < #p.enemies do -- 171
			local e = p.enemies[i + 1] -- 172
			if e.alive and e.kind ~= "target" and e.x >= minX and e.x <= maxX then -- 172
				return true -- 174
			end -- 174
			i = i + 1 -- 171
		end -- 171
	end -- 171
	return false -- 177
end -- 169
local function makeZoneEnemyWaypoint(id, enemy, primary) -- 180
	local label = enemy.warn and "举铳来敌" or (enemy.kind == "shield" and "持盾敌兵" or (enemy.kind == "breaker" and "破障敌兵" or "前方敌兵")) -- 181
	return { -- 184
		id = id, -- 185
		label = label, -- 186
		category = "combat", -- 187
		worldX = enemy.x, -- 188
		worldY = enemy.y + enemy.h + 22, -- 189
		depth = enemy.depth, -- 190
		primary = primary, -- 191
		urgent = enemy.warn, -- 192
		depthAlignTolerance = 0, -- 193
		promptYieldRadius = 0 -- 194
	} -- 194
end -- 180
local function combatHeadlineForEnemy(enemy, defaultText) -- 198
	if enemy.warn then -- 198
		return "敌兵已举铳 —— 贴掩体按 [Shift] 避弹，待间隙左键还击！" -- 200
	end -- 200
	if enemy.kind == "shield" then -- 200
		return "持盾敌兵逼近 —— 翻滚绕侧或集火破盾击倒" -- 203
	end -- 203
	if enemy.kind == "breaker" then -- 203
		return "破障敌兵压近 —— 趁其近身前左键点射拦截" -- 206
	end -- 206
	return defaultText -- 208
end -- 198
local function countAliveEnemies(p) -- 211
	local n = 0 -- 212
	local i = 0 -- 213
	do -- 213
		i = 0 -- 214
		while i < #p.enemies do -- 214
			if p.enemies[i + 1].alive then -- 214
				n = n + 1 -- 215
			end -- 215
			i = i + 1 -- 214
		end -- 214
	end -- 214
	return n -- 217
end -- 211
local function makeFrozenCompanionWaypoint(p) -- 220
	return { -- 221
		id = "companion_frozen", -- 222
		label = "安抚小满", -- 223
		category = "defend", -- 224
		worldX = p.partner.x, -- 225
		worldY = p.partner.y + p.partner.h + 26, -- 226
		depth = p.partner.depth, -- 227
		primary = true, -- 228
		urgent = true, -- 229
		groundRingRadius = 28, -- 230
		groundY = p.partner.y, -- 231
		depthAlignTolerance = INTERACT_DEPTH_REACH, -- 232
		promptYieldRadius = 68 -- 233
	} -- 233
end -- 220
local function makeLaggingCompanionWaypoint(p) -- 237
	if p.childMode or p.carryOn or not p.partner.alive then -- 237
		return nil -- 238
	end -- 238
	local dist = math.abs(p.player.x - p.partner.x) -- 239
	if dist < 220 then -- 239
		return nil -- 240
	end -- 240
	return { -- 241
		id = "companion_lag", -- 242
		label = "等待小满", -- 243
		category = "companion", -- 244
		worldX = p.partner.x, -- 245
		worldY = p.partner.y + p.partner.h + 24, -- 246
		depth = p.partner.depth, -- 247
		primary = false, -- 248
		depthAlignTolerance = 0, -- 249
		promptYieldRadius = 60 -- 250
	} -- 250
end -- 237
local function resolveGranaryHeadline(p, showKeys) -- 254
	local ____p_0 = p -- 255
	local player = ____p_0.player -- 255
	local room = ____p_0.room -- 255
	if p.cartDocked then -- 255
		if p.run.c2Latch then -- 255
			local ____opt_1 = room.campaign -- 255
			local exit = ____opt_1 and ____opt_1.exitX -- 258
			if exit ~= nil and player.x >= exit then -- 258
				return "在棚口等小满跟上" -- 259
			end -- 259
			return "带小满沿中道往右出棚赴城门" -- 260
		end -- 260
		return showKeys and "到轮窝右侧中道，靠近连杆按 [E] 抬起门闩" or "到轮窝右侧中道，靠近连杆抬闩" -- 262
	end -- 262
	if p.gripping then -- 262
		return showKeys and "按住 [D] 将红布板车推入右侧轮窝" or "往右把车推入轮窝" -- 264
	end -- 264
	if p:cartHandleInReach() then -- 264
		return showKeys and "按 [E] 握住车柄，再向右推车入窝" or "握住车柄，往右推车" -- 265
	end -- 265
	local ____opt_3 = room.companion -- 265
	local bypass = ____opt_3 and ____opt_3.groundBypass -- 267
	if bypass ~= nil and player.x - player.w / 2 < bypass.x1 then -- 267
		if player.x + player.w / 2 <= bypass.x0 then -- 267
			return "先绕到粮袋后方远道，再向右去推板车" -- 269
		end -- 269
		return "沿粮袋后方往右走，绕过矮台再回中道寻车柄" -- 270
	end -- 270
	local track = room.cart.depth or 0 -- 272
	if not inReachDepth(player.depth, track) then -- 272
		return player.depth > track and (showKeys and "按 [S] 回到中道，找红布车左侧车柄" or "往近处回到中道，找板车左侧的车柄") or (showKeys and "按 [W] 回到中道，找红布车左侧车柄" or "往远处回到中道，找板车左侧的车柄") -- 274
	end -- 274
	local handleX = p.cartAxle + room.cart.handleOffset -- 278
	if math.abs(player.x - handleX) <= CART_REACH_HINT then -- 278
		return "落到地面，靠近车柄" -- 279
	end -- 279
	return player.x < handleX and "向右走到红布车左侧车柄旁" or "向左回到红布车左侧车柄旁" -- 280
end -- 254
local function emptyGuide(p) -- 283
	return { -- 284
		actorRole = actorRoleOf(p), -- 285
		cue = "", -- 286
		headline = "", -- 287
		urgent = false, -- 288
		waypoints = {} -- 289
	} -- 289
end -- 283
--- 推导当前帧完整的目标卡与空间信标状态。
-- - `assistHintsEnabled === false`：仅在必须的机制落盘点保留极简无键帽提示，且 waypoints 为空（沉浸模式）；
-- - `assistHintsEnabled === true`：全 19 关 + 演练关 + 兼容房输出完整目标卡、阶段进度与视野内外信标。
function ____exports.resolveObjectiveGuide(p, assistHintsEnabled) -- 298
	local key = p.room.key -- 299
	local role = actorRoleOf(p) -- 300
	if key == "tutorial" then -- 300
		local snap = p.tutorialGuide -- 304
		if snap == nil or snap.completed then -- 304
			return emptyGuide(p) -- 306
		end -- 306
		return { -- 308
			actorRole = snap.actorRole, -- 309
			cue = snap.cue, -- 310
			headline = snap.headline, -- 311
			urgent = snap.urgent, -- 312
			stepProgress = {current = snap.stepCurrent, total = snap.stepTotal}, -- 313
			waypoints = assistHintsEnabled and snap.waypoints or ({}) -- 314
		} -- 314
	end -- 314
	if (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-hide" or p.phase == "prologue-give") then -- 314
		return emptyGuide(p) -- 320
	end -- 320
	if (key == "gate" or key == "city_night") and (p.phase == "gate-count" or p.phase == "gate-farewell" or p.phase == "gate-hand") then -- 320
		return emptyGuide(p) -- 323
	end -- 323
	if (key == "tower" or key == "xiaoman_journey") and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") then -- 323
		return emptyGuide(p) -- 326
	end -- 326
	if key == "museum" and p.phase == "museum-knock" then -- 326
		return emptyGuide(p) -- 329
	end -- 329
	if not assistHintsEnabled then -- 329
		if key == "c2-granary" or key == "city_night" and p.phase == "city-explore" and p.player.x >= 3880 and p.player.x < 5340 then -- 329
			return { -- 335
				actorRole = role, -- 335
				cue = "", -- 335
				headline = resolveGranaryHeadline(p, false), -- 335
				urgent = false, -- 335
				waypoints = {} -- 335
			} -- 335
		end -- 335
		if p.childMode and (key == "outside" or key == "xiaoman_journey") and p.checkpoint < p.room.arch.x1 and p.player.x < XIAOMAN_WORLD.outsideEndX then -- 335
			local inArch = p.cartDocked and p.player.y <= p.room.arch.y + 22 and p.player.x >= p.room.arch.x0 + 8 -- 338
			if not inArch then -- 338
				local headline = not p.cartDocked and "红布车右边伸着车柄，前面是个空车窝。" or (p.player.y > p.room.arch.y + 22 and "车轮落进窝里，左边的石阶通向拱下。" or "拱下的铁栓收起来了，伏低身子就能过去。") -- 340
				return { -- 343
					actorRole = role, -- 343
					cue = "", -- 343
					headline = headline, -- 343
					urgent = false, -- 343
					waypoints = {} -- 343
				} -- 343
			end -- 343
		end -- 343
		if key == "tower" or key == "xiaoman_journey" and (string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 then -- 343
			if p.phase == "tower-wait" then -- 343
				return { -- 347
					actorRole = role, -- 347
					cue = "", -- 347
					headline = "木门里透出灯光，照旧轻敲两下。", -- 347
					urgent = false, -- 347
					waypoints = {} -- 347
				} -- 347
			end -- 347
			if p.phase == "tower-enter" then -- 347
				return { -- 348
					actorRole = role, -- 348
					cue = "", -- 348
					headline = "跨过门槛，走向值夜桌。", -- 348
					urgent = false, -- 348
					waypoints = {} -- 348
				} -- 348
			end -- 348
			if p.phase == "tower-desk" then -- 348
				local nearDesk = p:isNearTowerDesk() -- 350
				return { -- 351
					actorRole = role, -- 352
					cue = "", -- 353
					headline = nearDesk and "在值夜桌前长按交互键，交出红布袋、铜腰牌与纸条。" or "走近值夜桌，长按交互键交出红布袋、铜腰牌与纸条。", -- 354
					urgent = nearDesk, -- 355
					waypoints = {} -- 356
				} -- 356
			end -- 356
		end -- 356
		return emptyGuide(p) -- 360
	end -- 360
	if not p.childMode and p.escort.state == "frozen" and key ~= "prologue" and key ~= "gate" then -- 360
		return { -- 365
			actorRole = "zhoushu", -- 366
			cue = "危", -- 367
			headline = "小满受惊停步 —— 走近按 [E] 轻敲两下安抚她", -- 368
			urgent = true, -- 369
			waypoints = {makeFrozenCompanionWaypoint(p)} -- 370
		} -- 370
	end -- 370
	if key == "prologue" then -- 370
		if p.phase == "prologue-escape" then -- 370
			local cabX = p.ox + PROLOGUE_CABINET_LOCAL_X -- 377
			return { -- 378
				actorRole = "xiaoman", -- 379
				cue = "危", -- 380
				headline = "快向右奔跑躲进倒柜后方！", -- 381
				urgent = true, -- 382
				stepProgress = {current = 1, total = 3}, -- 383
				waypoints = {{ -- 384
					id = "prologue_cabinet", -- 385
					label = "倒柜躲避", -- 386
					category = "defend", -- 387
					worldX = cabX, -- 388
					worldY = 42, -- 389
					depth = 0, -- 390
					primary = true, -- 391
					urgent = true, -- 392
					groundRingRadius = 18, -- 393
					groundY = 0, -- 394
					depthAlignTolerance = 0, -- 395
					promptYieldRadius = 40 -- 396
				}} -- 396
			} -- 396
		end -- 396
		local wellUnlocked = p.run.archive.childCleared and p.run.archive.soldierCleared and not p.run.archive.museumSeen -- 400
		if p.phase == "prologue-wait" then -- 400
			local wps = {{ -- 402
				id = "prologue_give", -- 403
				label = "倒柜后小满", -- 404
				category = "interact", -- 405
				worldX = p.partner.x, -- 406
				worldY = p.partner.y + p.partner.h + 24, -- 407
				depth = p.partner.depth, -- 408
				primary = true, -- 409
				depthAlignTolerance = INTERACT_DEPTH_REACH, -- 410
				promptYieldRadius = 56 -- 411
			}} -- 411
			if wellUnlocked then -- 411
				wps[#wps + 1] = { -- 414
					id = "prologue_well", -- 415
					label = "后院旧井", -- 416
					category = "interact", -- 417
					worldX = p.ox + 430, -- 418
					worldY = 36, -- 419
					depth = 0, -- 420
					primary = false, -- 421
					groundRingRadius = 28, -- 422
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 423
					promptYieldRadius = 62 -- 424
				} -- 424
			end -- 424
			return { -- 427
				actorRole = "zhoushu", -- 428
				cue = "行", -- 429
				headline = "按 [W/S] 绕过倒柜走近小满，按 [E] 递出红布袋与铜腰牌", -- 430
				urgent = false, -- 431
				stepProgress = {current = 2, total = 3}, -- 432
				waypoints = wps -- 433
			} -- 433
		end -- 433
		local wps = {{ -- 436
			id = "prologue_exit", -- 437
			label = "院门出口", -- 438
			category = "move", -- 439
			worldX = p.ox + 660, -- 440
			worldY = 74, -- 441
			depth = 0, -- 442
			primary = true, -- 443
			depthAlignTolerance = 0, -- 444
			promptYieldRadius = 56 -- 445
		}} -- 445
		if wellUnlocked then -- 445
			wps[#wps + 1] = { -- 448
				id = "prologue_well", -- 449
				label = "后院旧井", -- 450
				category = "interact", -- 451
				worldX = p.ox + 430, -- 452
				worldY = 36, -- 453
				depth = 0, -- 454
				primary = false, -- 455
				groundRingRadius = 28, -- 456
				depthAlignTolerance = INTERACT_DEPTH_REACH, -- 457
				promptYieldRadius = 62 -- 458
			} -- 458
		end -- 458
		return { -- 461
			actorRole = "zhoushu", -- 462
			cue = "行", -- 463
			headline = "带小满向右穿过院门柱，前往城中街道", -- 464
			urgent = false, -- 465
			stepProgress = {current = 3, total = 3}, -- 466
			waypoints = wps -- 467
		} -- 467
	end -- 467
	if key == "street" then -- 467
		local enemy = findNearestAliveEnemy(p, true) -- 473
		if enemy ~= nil then -- 473
			return { -- 475
				actorRole = "zhoushu", -- 476
				cue = enemy.warn and "警" or "战", -- 477
				headline = enemy.warn and "倭寇举铳 —— 贴柜台按住 [SHIFT] 挡弹或先手击倒" or "左键瞄射街心敌兵，[W/S] 切换前后车道借掩体推进", -- 478
				urgent = enemy.warn, -- 481
				stepProgress = {current = 1, total = 2}, -- 482
				waypoints = {{ -- 483
					id = "street_enemy", -- 484
					label = enemy.warn and "举铳敌兵" or "街心敌兵", -- 485
					category = "combat", -- 486
					worldX = enemy.x, -- 487
					worldY = enemy.y + enemy.h + 22, -- 488
					depth = enemy.depth, -- 489
					primary = true, -- 490
					urgent = enemy.warn, -- 491
					depthAlignTolerance = 0, -- 492
					promptYieldRadius = 0 -- 493
				}} -- 493
			} -- 493
		end -- 493
		local wps = {{ -- 497
			id = "street_exit", -- 498
			label = "检查站入口", -- 499
			category = "move", -- 500
			worldX = p.ox + 900, -- 501
			worldY = 76, -- 502
			depth = 0, -- 503
			primary = true, -- 504
			depthAlignTolerance = 0 -- 505
		}} -- 505
		local lag = makeLaggingCompanionWaypoint(p) -- 507
		if lag ~= nil then -- 507
			wps[#wps + 1] = lag -- 508
		end -- 508
		return { -- 509
			actorRole = "zhoushu", -- 510
			cue = "行", -- 511
			headline = "带小满从右侧门洞前往检查站", -- 512
			urgent = false, -- 513
			stepProgress = {current = 2, total = 2}, -- 514
			waypoints = wps -- 515
		} -- 515
	end -- 515
	if key == "checkpoint" then -- 515
		if not p.cartDocked then -- 515
			local handleX = p.cartAxle + p.room.cart.handleOffset -- 521
			local trackDepth = p.room.cart.depth or 0 -- 522
			if p.gripping then -- 522
				return { -- 524
					actorRole = "zhoushu", -- 525
					cue = "机", -- 526
					headline = "持续按住 [E]+[D] 将红布板车推入右侧装卸窝", -- 527
					urgent = false, -- 528
					stepProgress = {current = 1, total = 2}, -- 529
					waypoints = {{ -- 530
						id = "cp_dock", -- 531
						label = "装卸轮窝", -- 532
						category = "interact", -- 533
						worldX = p.room.cart.endX, -- 534
						worldY = p.room.cart.baseY + 28, -- 535
						depth = trackDepth, -- 536
						primary = true, -- 537
						groundRingRadius = 34, -- 538
						groundY = p.room.cart.baseY, -- 539
						depthAlignTolerance = 0, -- 540
						promptYieldRadius = 0 -- 541
					}} -- 541
				} -- 541
			end -- 541
			return { -- 545
				actorRole = "zhoushu", -- 546
				cue = "机", -- 547
				headline = "走到红布板车左柄处，按住 [E]+[D] 推入装卸窝", -- 548
				urgent = false, -- 549
				stepProgress = {current = 1, total = 2}, -- 550
				waypoints = {{ -- 551
					id = "cp_cart", -- 552
					label = "红布车左柄", -- 553
					category = "interact", -- 554
					worldX = handleX, -- 555
					worldY = p.room.cart.baseY + p.room.cart.bodyH + 26, -- 556
					depth = trackDepth, -- 557
					primary = true, -- 558
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 559
					promptYieldRadius = 68 -- 560
				}} -- 560
			} -- 560
		end -- 560
		local wps = {{ -- 564
			id = "cp_exit", -- 565
			label = "检查站出口", -- 566
			category = "move", -- 567
			worldX = p.ox + 860, -- 568
			worldY = 74, -- 569
			depth = 0, -- 570
			primary = true, -- 571
			depthAlignTolerance = 0 -- 572
		}} -- 572
		local lag = makeLaggingCompanionWaypoint(p) -- 574
		if lag ~= nil then -- 574
			wps[#wps + 1] = lag -- 575
		end -- 575
		return { -- 576
			actorRole = "zhoushu", -- 577
			cue = "行", -- 578
			headline = "车轮落窝，带小满向右离开检查站", -- 579
			urgent = false, -- 580
			stepProgress = {current = 2, total = 2}, -- 581
			waypoints = wps -- 582
		} -- 582
	end -- 582
	if key == "s1-crossroad" then -- 582
		local ____opt_5 = p.room.campaign -- 582
		local exitX = ____opt_5 and ____opt_5.exitX or p.ox + 1500 -- 588
		local enemy = findNearestAliveEnemy(p, true) -- 589
		if enemy ~= nil and p.player.x < exitX - 240 then -- 589
			return { -- 591
				actorRole = "zhoushu", -- 592
				cue = enemy.warn and "警" or "战", -- 593
				headline = enemy.warn and "敌兵举铳预警 —— 贴掩体按住 [SHIFT] 挡弹，或先手射击击倒" or "借柜台与前后车道推进，瞄准清除前方街角敌兵", -- 594
				urgent = enemy.warn, -- 597
				stepProgress = {current = 1, total = 2}, -- 598
				waypoints = {{ -- 599
					id = "s1_enemy", -- 600
					label = enemy.warn and "举铳敌兵" or "街角敌兵", -- 601
					category = "combat", -- 602
					worldX = enemy.x, -- 603
					worldY = enemy.y + enemy.h + 22, -- 604
					depth = enemy.depth, -- 605
					primary = true, -- 606
					urgent = enemy.warn, -- 607
					depthAlignTolerance = 0, -- 608
					promptYieldRadius = 0 -- 609
				}} -- 609
			} -- 609
		end -- 609
		local wps = {{ -- 613
			id = "s1_exit", -- 614
			label = "街尾门柱", -- 615
			category = "move", -- 616
			worldX = exitX, -- 617
			worldY = 78, -- 618
			depth = 0, -- 619
			primary = true, -- 620
			depthAlignTolerance = 0 -- 621
		}} -- 621
		local lag = makeLaggingCompanionWaypoint(p) -- 623
		if lag ~= nil then -- 623
			wps[#wps + 1] = lag -- 624
		end -- 624
		return { -- 625
			actorRole = "zhoushu", -- 626
			cue = "行", -- 627
			headline = "街道已通，带小满向右穿过街尾门柱前往布行", -- 628
			urgent = false, -- 629
			stepProgress = {current = 2, total = 2}, -- 630
			waypoints = wps -- 631
		} -- 631
	end -- 631
	if key == "s2-drygoods" then -- 631
		local ____opt_7 = p.room.campaign -- 631
		local exitX = ____opt_7 and ____opt_7.exitX or p.ox + 1740 -- 637
		local ____opt_9 = p.run.props.s2_board -- 637
		local boardOpened = (____opt_9 and ____opt_9.broken) == true -- 638
		local boardBox = findBoxById(p, "s2_board") -- 639
		local isDrygoods = p.run.route == "drygoods" or not boardOpened and p.player.depth >= 12 and p.player.x < (boardBox and boardBox.cx or p.ox + 720) -- 640
		if not boardOpened and isDrygoods and boardBox ~= nil then -- 640
			return { -- 643
				actorRole = "zhoushu", -- 644
				cue = "机", -- 645
				headline = "沿远道绕至布行窗板背后，按 [E] 放下窗板接应小满", -- 646
				urgent = false, -- 647
				stepProgress = {current = 1, total = 2}, -- 648
				waypoints = {{ -- 649
					id = "s2_board", -- 650
					label = "布行窗板", -- 651
					category = "interact", -- 652
					worldX = boardBox.cx, -- 653
					worldY = boardBox.y1 + 16, -- 654
					depth = boardBox.depth, -- 655
					primary = true, -- 656
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 657
					promptYieldRadius = 58 -- 658
				}} -- 658
			} -- 658
		end -- 658
		local enemy = findNearestAliveEnemy(p, true) -- 663
		if enemy ~= nil and p.player.x < exitX - 240 then -- 663
			local wps = {{ -- 665
				id = "s2_enemy", -- 666
				label = enemy.warn and "举铳敌兵" or "装卸面敌兵", -- 667
				category = "combat", -- 668
				worldX = enemy.x, -- 669
				worldY = enemy.y + enemy.h + 22, -- 670
				depth = enemy.depth, -- 671
				primary = true, -- 672
				urgent = enemy.warn, -- 673
				depthAlignTolerance = 0, -- 674
				promptYieldRadius = 0 -- 675
			}} -- 675
			if not boardOpened and boardBox ~= nil and p.player.x < boardBox.cx + 120 then -- 675
				wps[#wps + 1] = { -- 678
					id = "s2_board_opt", -- 679
					label = "远道窗板", -- 680
					category = "interact", -- 681
					worldX = boardBox.cx, -- 682
					worldY = boardBox.y1 + 16, -- 683
					depth = boardBox.depth, -- 684
					primary = false, -- 685
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 686
					promptYieldRadius = 58 -- 687
				} -- 687
			end -- 687
			return { -- 690
				actorRole = "zhoushu", -- 691
				cue = enemy.warn and "警" or "战", -- 692
				headline = enemy.warn and "敌兵举铳 —— 贴石柱或摊挡按住 [SHIFT] 挡弹，或先手反击" or "突破装卸面敌兵（也可走远道放窗板掩护），向牌楼推进", -- 693
				urgent = enemy.warn, -- 696
				stepProgress = {current = boardOpened and 2 or 1, total = 2}, -- 697
				waypoints = wps -- 698
			} -- 698
		end -- 698
		local wps = {{ -- 702
			id = "s2_exit", -- 703
			label = "牌楼出口", -- 704
			category = "move", -- 705
			worldX = exitX, -- 706
			worldY = 82, -- 707
			depth = 0, -- 708
			primary = true, -- 709
			depthAlignTolerance = 0 -- 710
		}} -- 710
		local lag = makeLaggingCompanionWaypoint(p) -- 712
		if lag ~= nil then -- 712
			wps[#wps + 1] = lag -- 713
		end -- 713
		return { -- 714
			actorRole = "zhoushu", -- 715
			cue = "行", -- 716
			headline = "带小满向右穿过右侧牌楼，进入后巷", -- 717
			urgent = false, -- 718
			stepProgress = {current = 2, total = 2}, -- 719
			waypoints = wps -- 720
		} -- 720
	end -- 720
	if key == "s3-archway" then -- 720
		local ____opt_13 = p.room.campaign -- 720
		local exitX = ____opt_13 and ____opt_13.exitX or p.ox + 1320 -- 726
		local enemy = findNearestAliveEnemy(p, true) -- 727
		if enemy ~= nil and p.player.x < exitX - 200 then -- 727
			return { -- 729
				actorRole = "zhoushu", -- 730
				cue = enemy.warn and "警" or "战", -- 731
				headline = enemy.warn and "高处火器手举铳 —— 贴粮袋按住 [SHIFT] 挡弹或反击" or "借粮袋与装卸坡清除后巷敌兵，前往候检门", -- 732
				urgent = enemy.warn, -- 735
				stepProgress = {current = 1, total = 2}, -- 736
				waypoints = {{ -- 737
					id = "s3_enemy", -- 738
					label = enemy.warn and "举铳敌兵" or "后巷敌兵", -- 739
					category = "combat", -- 740
					worldX = enemy.x, -- 741
					worldY = enemy.y + enemy.h + 22, -- 742
					depth = enemy.depth, -- 743
					primary = true, -- 744
					urgent = enemy.warn, -- 745
					depthAlignTolerance = 0, -- 746
					promptYieldRadius = 0 -- 747
				}} -- 747
			} -- 747
		end -- 747
		local wps = {{ -- 751
			id = "s3_exit", -- 752
			label = "候检门出口", -- 753
			category = "move", -- 754
			worldX = exitX, -- 755
			worldY = 82, -- 756
			depth = 0, -- 757
			primary = true, -- 758
			depthAlignTolerance = 0 -- 759
		}} -- 759
		local lag = makeLaggingCompanionWaypoint(p) -- 761
		if lag ~= nil then -- 761
			wps[#wps + 1] = lag -- 762
		end -- 762
		return { -- 763
			actorRole = "zhoushu", -- 764
			cue = "行", -- 765
			headline = "与小满汇合，向右穿过候检门进入候检院", -- 766
			urgent = false, -- 767
			stepProgress = {current = 2, total = 2}, -- 768
			waypoints = wps -- 769
		} -- 769
	end -- 769
	if key == "c1-yard" then -- 769
		local ____opt_15 = p.room.campaign -- 769
		local exitX = ____opt_15 and ____opt_15.exitX or p.ox + 1860 -- 775
		if not p.run.c1Latch then -- 775
			local latchBox = findBoxById(p, "c1_latch") -- 777
			local lx = latchBox and latchBox.cx or p.ox + 1770 -- 778
			local ly = (latchBox and latchBox.y1 or 64) + 16 -- 779
			local lDepth = latchBox and latchBox.depth or LANE_DEPTH.upper -- 780
			local enemy = findNearestAliveEnemy(p, true) -- 781
			local wps = {{ -- 782
				id = "c1_latch", -- 783
				label = "门背横闩", -- 784
				category = "interact", -- 785
				worldX = lx, -- 786
				worldY = ly, -- 787
				depth = lDepth, -- 788
				primary = true, -- 789
				depthAlignTolerance = INTERACT_DEPTH_REACH, -- 790
				promptYieldRadius = 64 -- 791
			}} -- 791
			if enemy ~= nil and math.abs(enemy.x - p.player.x) < 340 then -- 791
				wps[#wps + 1] = { -- 794
					id = "c1_enemy", -- 795
					label = enemy.warn and "举铳敌兵" or "截断敌兵", -- 796
					category = "combat", -- 797
					worldX = enemy.x, -- 798
					worldY = enemy.y + enemy.h + 20, -- 799
					depth = enemy.depth, -- 800
					primary = false, -- 801
					urgent = enemy.warn, -- 802
					depthAlignTolerance = 0, -- 803
					promptYieldRadius = 0 -- 804
				} -- 804
			end -- 804
			local nearDoor = math.abs(p.player.x - lx) < 220 -- 807
			return { -- 808
				actorRole = "zhoushu", -- 809
				cue = enemy and enemy.warn and "警" or "机", -- 810
				headline = enemy and enemy.warn and "敌兵举铳 —— 贴查验台按住 [SHIFT] 挡弹或击倒，再去远道抬闩" or (nearDoor and "绕到侧门远道背面，按 [E] 抬起门背横闩" or "穿过队栏与查验台，去最右侧远道侧门背面按 [E] 抬起横闩"), -- 811
				urgent = (enemy and enemy.warn) == true, -- 816
				stepProgress = {current = 1, total = 2}, -- 817
				waypoints = wps -- 818
			} -- 818
		end -- 818
		local wps = {{ -- 821
			id = "c1_exit", -- 822
			label = "军粮棚入口", -- 823
			category = "move", -- 824
			worldX = exitX, -- 825
			worldY = 82, -- 826
			depth = 0, -- 827
			primary = true, -- 828
			depthAlignTolerance = 0 -- 829
		}} -- 829
		local lag = makeLaggingCompanionWaypoint(p) -- 831
		if lag ~= nil then -- 831
			wps[#wps + 1] = lag -- 832
		end -- 832
		return { -- 833
			actorRole = "zhoushu", -- 834
			cue = "行", -- 835
			headline = "侧门已开，带小满向右穿过门洞进入军粮棚", -- 836
			urgent = false, -- 837
			stepProgress = {current = 2, total = 2}, -- 838
			waypoints = wps -- 839
		} -- 839
	end -- 839
	if key == "c2-granary" then -- 839
		local ____opt_29 = p.room.campaign -- 839
		local exitX = ____opt_29 and ____opt_29.exitX or p.ox + 1700 -- 845
		local headline = resolveGranaryHeadline(p, true) -- 846
		if not p.cartDocked then -- 846
			local handleX = p.cartAxle + p.room.cart.handleOffset -- 848
			local trackDepth = p.room.cart.depth or 0 -- 849
			local wps = {} -- 850
			if p.gripping then -- 850
				wps[#wps + 1] = { -- 852
					id = "c2_dock", -- 853
					label = "板车轮窝", -- 854
					category = "interact", -- 855
					worldX = p.room.cart.endX, -- 856
					worldY = p.room.cart.baseY + 28, -- 857
					depth = trackDepth, -- 858
					primary = true, -- 859
					groundRingRadius = 34, -- 860
					groundY = p.room.cart.baseY, -- 861
					depthAlignTolerance = 0, -- 862
					promptYieldRadius = 0 -- 863
				} -- 863
			else -- 863
				wps[#wps + 1] = { -- 866
					id = "c2_cart_handle", -- 867
					label = "红布车左柄", -- 868
					category = "interact", -- 869
					worldX = handleX, -- 870
					worldY = p.room.cart.baseY + p.room.cart.bodyH + 28, -- 871
					depth = trackDepth, -- 872
					primary = true, -- 873
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 874
					promptYieldRadius = 68 -- 875
				} -- 875
				local ____opt_31 = p.run.props.c2_curtain -- 875
				local curtainDone = (____opt_31 and ____opt_31.revealed) == true -- 877
				local postBox = findBoxById(p, "c2_post") -- 878
				if not curtainDone and postBox ~= nil and p.player.x > p.ox + 860 then -- 878
					wps[#wps + 1] = { -- 880
						id = "c2_curtain_post", -- 881
						label = "远柱放帘", -- 882
						category = "interact", -- 883
						worldX = postBox.cx, -- 884
						worldY = 84, -- 885
						depth = postBox.depth, -- 886
						primary = false, -- 887
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 888
						promptYieldRadius = 58 -- 889
					} -- 889
				end -- 889
			end -- 889
			return { -- 893
				actorRole = "zhoushu", -- 894
				cue = "机", -- 895
				headline = headline, -- 896
				urgent = false, -- 897
				stepProgress = {current = 1, total = 3}, -- 898
				waypoints = wps -- 899
			} -- 899
		end -- 899
		if not p.run.c2Latch then -- 899
			local latchBox = findBoxById(p, "c2_latch") -- 903
			return { -- 904
				actorRole = "zhoushu", -- 905
				cue = "机", -- 906
				headline = headline, -- 907
				urgent = false, -- 908
				stepProgress = {current = 2, total = 3}, -- 909
				waypoints = {{ -- 910
					id = "c2_latch", -- 911
					label = "连杆门闩", -- 912
					category = "interact", -- 913
					worldX = latchBox and latchBox.cx or p.ox + 1575, -- 914
					worldY = (latchBox and latchBox.y1 or 64) + 18, -- 915
					depth = latchBox and latchBox.depth or 0, -- 916
					primary = true, -- 917
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 918
					promptYieldRadius = 58 -- 919
				}} -- 919
			} -- 919
		end -- 919
		local wps = {{ -- 923
			id = "c2_exit", -- 924
			label = "棚尾城门", -- 925
			category = "move", -- 926
			worldX = exitX, -- 927
			worldY = 82, -- 928
			depth = 0, -- 929
			primary = true, -- 930
			depthAlignTolerance = 0 -- 931
		}} -- 931
		local lag = makeLaggingCompanionWaypoint(p) -- 933
		if lag ~= nil then -- 933
			wps[#wps + 1] = lag -- 934
		end -- 934
		return { -- 935
			actorRole = "zhoushu", -- 936
			cue = "行", -- 937
			headline = headline, -- 938
			urgent = false, -- 939
			stepProgress = {current = 3, total = 3}, -- 940
			waypoints = wps -- 941
		} -- 941
	end -- 941
	if key == "gate" then -- 941
		local ____opt_39 = p.room.story -- 941
		local g = ____opt_39 and ____opt_39.gate -- 947
		local winchX = g and g.winchX or p.ox + 118 -- 948
		local doorX = g and g.doorX or p.ox + 860 -- 949
		local exitX = g and g.exitX or p.ox + 990 -- 950
		if p.phase == "gate-idle" then -- 950
			local partnerReady = p:isGatePartnerReady() -- 952
			local nearWinch = p:isNearGateWinchZone() -- 953
			local atWinch = p:isAtGateWinch() -- 954
			local needReturn = not p.gateNeedConfirm and partnerReady and not atWinch -- 955
			local urgent = p.gateNeedConfirm or needReturn -- 956
			local headline = p.gateNeedConfirm and (nearWinch and "按 [E] 确认重新开启 45 秒守门" or "回到左侧绞盘处按 [E] 重新开启 45 秒守门") or (needReturn and "小满已到门洞 —— 速回左侧绞盘中道（或近处按 [E]）开启守点" or "守在左侧绞盘，待小满至右侧门洞即开启 45 秒守点") -- 957
			return { -- 962
				actorRole = "zhoushu", -- 963
				cue = p.gateNeedConfirm and "警" or "守", -- 964
				headline = headline, -- 965
				urgent = urgent, -- 966
				stepProgress = {current = 1, total = 3}, -- 967
				waypoints = {{ -- 968
					id = "gate_winch", -- 969
					label = needReturn and "速回绞盘" or "绞盘就位", -- 970
					category = "defend", -- 971
					worldX = winchX, -- 972
					worldY = 66, -- 973
					depth = 0, -- 974
					primary = true, -- 975
					urgent = urgent, -- 976
					groundRingRadius = 34, -- 977
					groundY = 0, -- 978
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 979
					promptYieldRadius = 56 -- 980
				}} -- 980
			} -- 980
		end -- 980
		if p.phase == "gate-hold" then -- 980
			local enemy = findNearestAliveEnemy(p, true) -- 985
			local hasAlive = enemy ~= nil -- 986
			local threatened = enemy ~= nil and enemy.warn -- 987
			local wrongSide = p.coverHug and hasAlive and not p.coverBlocking -- 988
			local wps = {} -- 989
			if enemy ~= nil then -- 989
				wps[#wps + 1] = { -- 991
					id = "gate_enemy", -- 992
					label = threatened and "举铳来敌" or "来犯敌兵", -- 993
					category = "combat", -- 994
					worldX = enemy.x, -- 995
					worldY = enemy.y + enemy.h + 22, -- 996
					depth = enemy.depth, -- 997
					primary = true, -- 998
					urgent = threatened, -- 999
					depthAlignTolerance = 0, -- 1000
					promptYieldRadius = 0 -- 1001
				} -- 1001
			end -- 1001
			if wrongSide or not p.coverHug then -- 1001
				wps[#wps + 1] = { -- 1005
					id = "gate_barricade", -- 1006
					label = "街垒左侧掩体", -- 1007
					category = "defend", -- 1008
					worldX = p.ox + 502, -- 1009
					worldY = 52, -- 1010
					depth = 0, -- 1011
					primary = enemy == nil, -- 1012
					urgent = wrongSide, -- 1013
					groundRingRadius = 20, -- 1014
					groundY = 0, -- 1015
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1016
					promptYieldRadius = 68 -- 1017
				} -- 1017
			end -- 1017
			local headline = threatened and "倭寇举铳 —— 贴街垒按住 [SHIFT] 挡弹或先手击倒！" or (wrongSide and "背向来敌无法挡弹 —— 换到街垒左侧贴靠挡弹！" or "贴街垒按住 [SHIFT] 挡弹并瞄射守满 45 秒（血量决定分岔）") -- 1020
			return { -- 1025
				actorRole = "zhoushu", -- 1026
				cue = (threatened or wrongSide) and "警" or "守", -- 1027
				headline = headline, -- 1028
				urgent = threatened or wrongSide, -- 1029
				stepProgress = {current = 2, total = 3}, -- 1030
				waypoints = wps -- 1031
			} -- 1031
		end -- 1031
		if p.phase == "gate-send" then -- 1031
			return { -- 1035
				actorRole = "zhoushu", -- 1036
				cue = "行", -- 1037
				headline = "守满了！快走到右侧城门洞按 [E] 送小满出城", -- 1038
				urgent = true, -- 1039
				stepProgress = {current = 3, total = 3}, -- 1040
				waypoints = {{ -- 1041
					id = "gate_door", -- 1042
					label = "城门洞送别", -- 1043
					category = "interact", -- 1044
					worldX = doorX, -- 1045
					worldY = 94, -- 1046
					depth = 0, -- 1047
					primary = true, -- 1048
					urgent = true, -- 1049
					groundRingRadius = 36, -- 1050
					groundY = 0, -- 1051
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1052
					promptYieldRadius = 64 -- 1053
				}} -- 1053
			} -- 1053
		end -- 1053
		if p.phase == "gate-wait" then -- 1053
			return { -- 1058
				actorRole = "xiaoman", -- 1059
				cue = "牵", -- 1060
				headline = "门后传来两下轻叩 —— 持续按住 [E] 伸手牵起周戍（勿松手）", -- 1061
				urgent = true, -- 1062
				waypoints = {{ -- 1063
					id = "gate_hand", -- 1064
					label = "伸手牵起", -- 1065
					category = "interact", -- 1066
					worldX = doorX + 30, -- 1067
					worldY = 84, -- 1068
					depth = 0, -- 1069
					primary = true, -- 1070
					urgent = true, -- 1071
					depthAlignTolerance = 0, -- 1072
					promptYieldRadius = 80 -- 1073
				}} -- 1073
			} -- 1073
		end -- 1073
		return { -- 1077
			actorRole = role, -- 1078
			cue = "行", -- 1079
			headline = "沿门外小道向右走出城门", -- 1080
			urgent = false, -- 1081
			waypoints = {{ -- 1082
				id = "gate_exit", -- 1083
				label = "门外小道", -- 1084
				category = "move", -- 1085
				worldX = exitX, -- 1086
				worldY = 74, -- 1087
				depth = 0, -- 1088
				primary = true, -- 1089
				depthAlignTolerance = 0 -- 1090
			}} -- 1090
		} -- 1090
	end -- 1090
	if key == "gatepath" then -- 1090
		local ____opt_47 = p.room.story -- 1090
		local gp = ____opt_47 and ____opt_47.gatepath -- 1097
		local carryX = gp and gp.carryX or p.ox + 840 -- 1098
		local exitX = gp and gp.exitX or p.ox + 980 -- 1099
		if not p.carryOn then -- 1099
			local carryRingR = 22 -- 1101
			local stair = p.room.stairs[1] -- 1102
			local platformY = stair ~= nil and stair.y1 or 48 -- 1103
			return { -- 1104
				actorRole = "zhoushu", -- 1105
				cue = "行", -- 1106
				headline = "牵起小满沿巷路向右，踏上高石阶背起她", -- 1107
				urgent = false, -- 1108
				stepProgress = {current = 1, total = 2}, -- 1109
				waypoints = {{ -- 1110
					id = "gp_carry", -- 1111
					label = "高石阶前", -- 1112
					category = "move", -- 1113
					worldX = carryX + carryRingR, -- 1114
					worldY = platformY + 48, -- 1115
					depth = 0, -- 1116
					primary = true, -- 1117
					groundRingRadius = carryRingR, -- 1118
					groundY = platformY, -- 1119
					depthAlignTolerance = 0 -- 1120
				}} -- 1120
			} -- 1120
		end -- 1120
		return { -- 1124
			actorRole = "zhoushu", -- 1125
			cue = "行", -- 1126
			headline = "背起小满踏上高石阶，从平台尽头启程护送", -- 1127
			urgent = false, -- 1128
			stepProgress = {current = 2, total = 2}, -- 1129
			waypoints = {{ -- 1130
				id = "gp_exit", -- 1131
				label = "山路入口", -- 1132
				category = "move", -- 1133
				worldX = exitX, -- 1134
				worldY = 94, -- 1135
				depth = 0, -- 1136
				primary = true, -- 1137
				depthAlignTolerance = 0 -- 1138
			}} -- 1138
		} -- 1138
	end -- 1138
	if key == "escort1" or key == "escort2" or key == "escort3" or key == "escort4" or key == "escort5" then -- 1138
		local ____opt_53 = p.room.campaign -- 1138
		local exitX = ____opt_53 and ____opt_53.exitX or p.room.maxX - 100 -- 1145
		if key == "escort3" then -- 1145
			local crafted = p.craftBench.firstCraftDone -- 1149
			local benchBox = findBoxById(p, "e3_bench") -- 1150
			local benchX = benchBox and benchBox.cx or p.ox + 620 -- 1151
			local benchDepth = benchBox and benchBox.depth or 16 -- 1152
			if not crafted then -- 1152
				return { -- 1154
					actorRole = "zhoushu", -- 1155
					cue = "机", -- 1156
					headline = p:inCraftBenchReach() and "按 [E] 打开安全工台，使用筹码改制专属火铳" or "走到山腰安全工台旁按 [E] 改制武器", -- 1157
					urgent = false, -- 1160
					stepProgress = {current = 1, total = 2}, -- 1161
					waypoints = {{ -- 1162
						id = "e3_bench", -- 1163
						label = "安全工台", -- 1164
						category = "interact", -- 1165
						worldX = benchX, -- 1166
						worldY = 66, -- 1167
						depth = benchDepth, -- 1168
						primary = true, -- 1169
						groundRingRadius = 36, -- 1170
						groundY = 0, -- 1171
						depthAlignTolerance = 0, -- 1172
						promptYieldRadius = 72 -- 1173
					}} -- 1173
				} -- 1173
			end -- 1173
			local wps = {{ -- 1177
				id = "e3_exit", -- 1178
				label = "出站门柱", -- 1179
				category = "move", -- 1180
				worldX = exitX, -- 1181
				worldY = 82, -- 1182
				depth = 0, -- 1183
				primary = true, -- 1184
				depthAlignTolerance = 0 -- 1185
			}} -- 1185
			local target = findNearestAliveEnemy(p, false) -- 1187
			if target ~= nil then -- 1187
				wps[#wps + 1] = { -- 1189
					id = "e3_target", -- 1190
					label = "试射木靶", -- 1191
					category = "combat", -- 1192
					worldX = target.x, -- 1193
					worldY = target.y + target.h + 18, -- 1194
					depth = target.depth, -- 1195
					primary = false, -- 1196
					depthAlignTolerance = 0 -- 1197
				} -- 1197
			end -- 1197
			return { -- 1200
				actorRole = "zhoushu", -- 1201
				cue = "行", -- 1202
				headline = "改制完成！可对右侧木靶试射新枪，随后向右出站再背小满", -- 1203
				urgent = false, -- 1204
				stepProgress = {current = 2, total = 2}, -- 1205
				waypoints = wps -- 1206
			} -- 1206
		end -- 1206
		local enemy = findNearestAliveEnemy(p, true) -- 1211
		local aliveCount = countAliveEnemies(p) -- 1212
		local wps = {} -- 1213
		if key == "escort2" and #p.pickups > 0 then -- 1213
			local bestPk = p.pickups[1] -- 1217
			local bestD = 1000000000 -- 1218
			local pi = 0 -- 1219
			do -- 1219
				pi = 0 -- 1220
				while pi < #p.pickups do -- 1220
					do -- 1220
						local pk = p.pickups[pi + 1] -- 1221
						if pk.kind ~= "wood" and pk.kind ~= "bell" then -- 1221
							goto __continue116 -- 1222
						end -- 1222
						local d = math.abs(pk.x - p.player.x) -- 1223
						if d < bestD then -- 1223
							bestD = d -- 1225
							bestPk = pk -- 1226
						end -- 1226
					end -- 1226
					::__continue116:: -- 1226
					pi = pi + 1 -- 1220
				end -- 1220
			end -- 1220
			if bestPk ~= nil and (bestPk.kind == "wood" or bestPk.kind == "bell") then -- 1220
				wps[#wps + 1] = { -- 1230
					id = "e2_pk_" .. bestPk.id, -- 1231
					label = bestPk.kind == "bell" and "铃纹筹" or "木纹筹", -- 1232
					category = "interact", -- 1233
					worldX = bestPk.x, -- 1234
					worldY = bestPk.y + 34, -- 1235
					depth = bestPk.depth or 0, -- 1236
					primary = false, -- 1237
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1238
					promptYieldRadius = 48 -- 1239
				} -- 1239
			end -- 1239
		end -- 1239
		local exitLabel = key == "escort5" and "北塔门前" or (key == "escort2" and "粮棚出口" or "安全出口") -- 1244
		local exitWp = { -- 1245
			id = key .. "_exit", -- 1246
			label = exitLabel, -- 1247
			category = "move", -- 1248
			worldX = exitX, -- 1249
			worldY = 82, -- 1250
			depth = 0, -- 1251
			primary = true, -- 1252
			depthAlignTolerance = 0 -- 1253
		} -- 1253
		__TS__ArrayUnshift(wps, exitWp) -- 1255
		if enemy ~= nil and enemy.warn then -- 1255
			wps[#wps + 1] = { -- 1258
				id = key .. "_warn_enemy", -- 1259
				label = "举铳敌兵", -- 1260
				category = "combat", -- 1261
				worldX = enemy.x, -- 1262
				worldY = enemy.y + enemy.h + 22, -- 1263
				depth = enemy.depth, -- 1264
				primary = false, -- 1265
				urgent = true, -- 1266
				depthAlignTolerance = 0 -- 1267
			} -- 1267
			return { -- 1269
				actorRole = "zhoushu", -- 1270
				cue = "警", -- 1271
				headline = "敌兵举铳 —— 贴掩体按住 [SHIFT] 挡弹或翻滚避开，按 [Q] 可慢时换弹", -- 1272
				urgent = true, -- 1273
				waypoints = wps -- 1274
			} -- 1274
		end -- 1274
		if p.reloadOpen then -- 1274
			return { -- 1279
				actorRole = "zhoushu", -- 1280
				cue = "弹", -- 1281
				headline = "慢时换弹：从左下起点一笔连至右上复位（经铃纹/灯纹获特效）", -- 1282
				urgent = false, -- 1283
				waypoints = {} -- 1284
			} -- 1284
		end -- 1284
		if key == "escort2" and #p.pickups > 0 then -- 1284
			return { -- 1289
				actorRole = "zhoushu", -- 1290
				cue = "筹", -- 1291
				headline = "背负小满沿途拾取木纹筹与铃纹筹（下段工台改制用），向右出棚", -- 1292
				urgent = false, -- 1293
				waypoints = wps -- 1294
			} -- 1294
		end -- 1294
		local headline = aliveCount > 0 and (key == "escort5" and "带着改制火铳突破塔前敌兵，护小满直抵北塔门前" or "背负小满突破拦路敌兵向右脱身（[Q] 或右键可开慢时换弹盘）") or (key == "escort5" and "前方就是北塔！背着小满向右抵达塔门" or "敌阻已清，背着小满向右抵达安全出口") -- 1298
		return { -- 1305
			actorRole = "zhoushu", -- 1306
			cue = aliveCount > 0 and "战" or "行", -- 1307
			headline = headline, -- 1308
			urgent = false, -- 1309
			waypoints = wps -- 1310
		} -- 1310
	end -- 1310
	if key == "outside" then -- 1310
		if not p.cartDocked then -- 1310
			local handleX = p.cartAxle + p.room.cart.handleOffset -- 1317
			local onUpper = p.player.y >= p.room.cart.baseY - 25 -- 1318
			if not onUpper then -- 1318
				local stair = p.room.stairs[1] -- 1320
				local sx = stair ~= nil and stair.x1 or p.ox + 128 -- 1321
				return { -- 1322
					actorRole = "xiaoman", -- 1323
					cue = "行", -- 1324
					headline = "先沿左侧石阶登上二楼台面，去找红布车右柄", -- 1325
					urgent = false, -- 1326
					stepProgress = {current = 1, total = 3}, -- 1327
					waypoints = {{ -- 1328
						id = "out_stair_up", -- 1329
						label = "左侧石阶", -- 1330
						category = "move", -- 1331
						worldX = sx, -- 1332
						worldY = p.room.cart.baseY + 24, -- 1333
						depth = 0, -- 1334
						primary = true, -- 1335
						depthAlignTolerance = 0 -- 1336
					}} -- 1336
				} -- 1336
			end -- 1336
			if p.gripping then -- 1336
				local stopX = p.room.cart.endX + p.room.cart.handleOffset -- 1341
				return { -- 1342
					actorRole = "xiaoman", -- 1343
					cue = "机", -- 1344
					headline = "持续按住 [E]+[D] 拉着红布车走到右侧光环处落窝", -- 1345
					urgent = false, -- 1346
					stepProgress = {current = 1, total = 3}, -- 1347
					waypoints = {{ -- 1348
						id = "out_cart_dock", -- 1349
						label = "拉至此处", -- 1350
						category = "interact", -- 1351
						worldX = stopX, -- 1352
						worldY = p.room.cart.baseY + 26, -- 1353
						depth = p.room.cart.depth or 0, -- 1354
						primary = true, -- 1355
						groundRingRadius = 20, -- 1356
						groundY = p.room.cart.baseY, -- 1357
						depthAlignTolerance = 0, -- 1358
						promptYieldRadius = 0 -- 1359
					}} -- 1359
				} -- 1359
			end -- 1359
			return { -- 1363
				actorRole = "xiaoman", -- 1364
				cue = "机", -- 1365
				headline = p:cartHandleInReach() and "按住 [E]+[D] 把红布车向右拉入空车窝" or "走到红布车右侧车柄处，按住 [E]+[D] 拉入空车窝", -- 1366
				urgent = false, -- 1369
				stepProgress = {current = 1, total = 3}, -- 1370
				waypoints = {{ -- 1371
					id = "out_cart_handle", -- 1372
					label = "红布车右柄", -- 1373
					category = "interact", -- 1374
					worldX = handleX, -- 1375
					worldY = p.room.cart.baseY + p.room.cart.bodyH + 26, -- 1376
					depth = 0, -- 1377
					primary = true, -- 1378
					depthAlignTolerance = 28, -- 1379
					promptYieldRadius = 64 -- 1380
				}} -- 1380
			} -- 1380
		end -- 1380
		local archCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5 -- 1384
		local archRingR = 32 -- 1385
		local inOrPastArch = p.checkpoint >= p.room.arch.x1 or p.player.y <= p.room.arch.y + 22 and p.player.x >= archCx - archRingR -- 1386
		if not inOrPastArch then -- 1386
			if p.player.y > p.room.arch.y + 22 then -- 1386
				local stair = p.room.stairs[1] -- 1390
				local sx = stair ~= nil and stair.x0 - 4 or p.ox + 52 -- 1391
				return { -- 1392
					actorRole = "xiaoman", -- 1393
					cue = "行", -- 1394
					headline = "车轮落窝、拱栓已收！返回左侧石阶下回地面", -- 1395
					urgent = false, -- 1396
					stepProgress = {current = 2, total = 3}, -- 1397
					waypoints = {{ -- 1398
						id = "out_stair_down", -- 1399
						label = "下楼石阶", -- 1400
						category = "move", -- 1401
						worldX = sx, -- 1402
						worldY = 42, -- 1403
						depth = 0, -- 1404
						primary = true, -- 1405
						depthAlignTolerance = 0, -- 1406
						promptYieldRadius = 68 -- 1407
					}} -- 1407
				} -- 1407
			end -- 1407
			return { -- 1411
				actorRole = "xiaoman", -- 1412
				cue = "潜", -- 1413
				headline = "走到低矮拱洞口，按住 [CTRL] 蹲伏向右穿过矮拱", -- 1414
				urgent = false, -- 1415
				stepProgress = {current = 2, total = 3}, -- 1416
				waypoints = {{ -- 1417
					id = "out_arch", -- 1418
					label = "低矮拱洞", -- 1419
					category = "move", -- 1420
					worldX = archCx, -- 1421
					worldY = 32, -- 1422
					depth = 0, -- 1423
					primary = true, -- 1424
					groundRingRadius = archRingR, -- 1425
					groundY = 0, -- 1426
					depthAlignTolerance = 36, -- 1427
					promptYieldRadius = 66 -- 1428
				}} -- 1428
			} -- 1428
		end -- 1428
		return { -- 1432
			actorRole = "xiaoman", -- 1433
			cue = "行", -- 1434
			headline = p.player.x < p.room.arch.x1 and "保持 [CTRL] 蹲伏穿出矮拱，沿墙根小路向右前往北塔" or "沿墙根小路向右，朝远方北塔灯火前行", -- 1435
			urgent = false, -- 1438
			stepProgress = {current = 3, total = 3}, -- 1439
			waypoints = {{ -- 1440
				id = "out_exit", -- 1441
				label = "墙根去路", -- 1442
				category = "move", -- 1443
				worldX = p.ox + 1160, -- 1444
				worldY = 84, -- 1445
				depth = 0, -- 1446
				primary = true, -- 1447
				depthAlignTolerance = 0 -- 1448
			}} -- 1448
		} -- 1448
	end -- 1448
	if key == "village" then -- 1448
		local tableCx = (p.room.arch.x0 + p.room.arch.x1) * 0.5 -- 1455
		if p.scavChase then -- 1455
			return { -- 1457
				actorRole = "xiaoman", -- 1458
				cue = "危", -- 1459
				headline = "拾荒者追来 —— 速按 [CTRL] 钻进木桌底下甩开视线！", -- 1460
				urgent = true, -- 1461
				stepProgress = {current = 2, total = 3}, -- 1462
				waypoints = {{ -- 1463
					id = "vil_table_hide", -- 1464
					label = "钻进桌底", -- 1465
					category = "defend", -- 1466
					worldX = tableCx, -- 1467
					worldY = 28, -- 1468
					depth = 0, -- 1469
					primary = true, -- 1470
					urgent = true, -- 1471
					groundRingRadius = 38, -- 1472
					groundY = 0, -- 1473
					depthAlignTolerance = 32, -- 1474
					promptYieldRadius = 56 -- 1475
				}} -- 1475
			} -- 1475
		end -- 1475
		if p.passed then -- 1475
			local culvX = p.ox + (CULVERT.left + CULVERT.right) * 0.5 -- 1480
			local culvDepth = (CULVERT.front + CULVERT.back) * 0.5 -- 1481
			return { -- 1482
				actorRole = "xiaoman", -- 1483
				cue = "潜", -- 1484
				headline = "走到右侧后墙暗渠口，按 [W] 贴近后墙并按 [CTRL] 蹲伏钻入", -- 1485
				urgent = false, -- 1486
				stepProgress = {current = 3, total = 3}, -- 1487
				waypoints = {{ -- 1488
					id = "vil_culvert", -- 1489
					label = "后墙暗渠", -- 1490
					category = "move", -- 1491
					worldX = culvX, -- 1492
					worldY = 30, -- 1493
					depth = culvDepth, -- 1494
					primary = true, -- 1495
					groundRingRadius = 32, -- 1496
					groundY = 0, -- 1497
					depthAlignTolerance = 24, -- 1498
					promptYieldRadius = 58 -- 1499
				}} -- 1499
			} -- 1499
		end -- 1499
		if p.hasBottle then -- 1499
			local basinX = p.room.basinX or p.ox + 548 -- 1504
			local brickX = p.room.brickX or p.ox + 608 -- 1505
			return { -- 1506
				actorRole = "xiaoman", -- 1507
				cue = "诱", -- 1508
				headline = "按住 [F] 瞄准右侧铁盆或砖地松手投瓶，引开拾荒者", -- 1509
				urgent = false, -- 1510
				stepProgress = {current = 2, total = 3}, -- 1511
				waypoints = {{ -- 1512
					id = "vil_basin", -- 1514
					label = "投向铁盆", -- 1515
					category = "throw", -- 1516
					worldX = basinX, -- 1517
					worldY = 22, -- 1518
					depth = 18, -- 1519
					primary = true, -- 1520
					groundRingRadius = 30, -- 1521
					groundY = 0, -- 1522
					depthAlignTolerance = 0, -- 1523
					promptYieldRadius = 0 -- 1524
				}, { -- 1524
					id = "vil_brick", -- 1527
					label = "砖地响点", -- 1528
					category = "throw", -- 1529
					worldX = brickX, -- 1530
					worldY = 16, -- 1531
					depth = 0, -- 1532
					primary = false, -- 1533
					groundRingRadius = 24, -- 1534
					groundY = 0, -- 1535
					depthAlignTolerance = 0, -- 1536
					promptYieldRadius = 0 -- 1537
				}} -- 1537
			} -- 1537
		end -- 1537
		if p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 1537
			local passX = p.room.passLine or p.ox + 440 -- 1543
			return { -- 1544
				actorRole = "xiaoman", -- 1545
				cue = "潜", -- 1546
				headline = "拾荒者已被声响引开 —— 趁隙从桌前绕行或按 [CTRL] 钻过桌底！", -- 1547
				urgent = false, -- 1548
				stepProgress = {current = 2, total = 3}, -- 1549
				waypoints = {{ -- 1550
					id = "vil_pass", -- 1551
					label = "越过院中", -- 1552
					category = "move", -- 1553
					worldX = passX + 18, -- 1554
					worldY = 34, -- 1555
					depth = 0, -- 1556
					primary = true, -- 1557
					depthAlignTolerance = 0, -- 1558
					promptYieldRadius = 62 -- 1559
				}} -- 1559
			} -- 1559
		end -- 1559
		local bottle = p.room.bottle -- 1563
		return { -- 1564
			actorRole = "xiaoman", -- 1565
			cue = "潜", -- 1566
			headline = "先到左侧瓶架旁按 [E] 拾起陶瓶，再投响引开拾荒者", -- 1567
			urgent = false, -- 1568
			stepProgress = {current = 1, total = 3}, -- 1569
			waypoints = {{ -- 1570
				id = "vil_bottle", -- 1571
				label = "瓶架拾瓶", -- 1572
				category = "interact", -- 1573
				worldX = bottle and bottle.x or p.ox + 112, -- 1574
				worldY = (bottle and bottle.y or 52) + 22, -- 1575
				depth = 0, -- 1576
				primary = true, -- 1577
				depthAlignTolerance = 36, -- 1578
				promptYieldRadius = 60 -- 1579
			}} -- 1579
		} -- 1579
	end -- 1579
	if key == "forest" then -- 1579
		local burrowX0 = p.ox + FOREST_BURROW.x -- 1586
		local burrowX1 = burrowX0 + FOREST_BURROW.w -- 1587
		local burrowCx = (burrowX0 + burrowX1) * 0.5 -- 1588
		local burrowRingR = 32 -- 1589
		local burrowDepth = (FOREST_BURROW.depth.min + FOREST_BURROW.depth.max) * 0.5 -- 1590
		local burrowDepthTol = 50 -- 1591
		local creekCx = p.ox + 1220 -- 1592
		local exitX = p.ox + 1500 -- 1593
		if p.dogState == "chase" then -- 1593
			local shelters = {{ -- 1595
				x = burrowCx, -- 1607
				depth = burrowDepth, -- 1608
				tol = burrowDepthTol, -- 1609
				minX = burrowX0, -- 1610
				maxX = burrowX1, -- 1611
				minD = FOREST_BURROW.depth.min, -- 1612
				maxD = FOREST_BURROW.depth.max, -- 1613
				ringR = 34, -- 1614
				label = "树根窄洞" -- 1615
			}} -- 1615
			local bi = 0 -- 1618
			do -- 1618
				bi = 0 -- 1619
				while bi < #FOREST_BUSH_ZONES do -- 1619
					local bz = FOREST_BUSH_ZONES[bi + 1] -- 1620
					local bx0 = p.ox + bz.x0 -- 1621
					local bx1 = p.ox + bz.x1 -- 1622
					local bdMid = (bz.depth.min + bz.depth.max) * 0.5 -- 1623
					local bdHalf = (bz.depth.max - bz.depth.min) * 0.5 -- 1624
					shelters[#shelters + 1] = { -- 1625
						x = (bx0 + bx1) * 0.5, -- 1626
						depth = bdMid, -- 1627
						tol = math.max( -- 1628
							36, -- 1628
							math.floor(bdHalf + 0.5) -- 1628
						), -- 1628
						minX = bx0, -- 1629
						maxX = bx1, -- 1630
						minD = bz.depth.min, -- 1631
						maxD = bz.depth.max, -- 1632
						ringR = math.min( -- 1633
							34, -- 1633
							math.max( -- 1633
								24, -- 1633
								math.floor((bx1 - bx0) * 0.42 + 0.5) -- 1633
							) -- 1633
						), -- 1633
						label = bz.label -- 1634
					} -- 1634
					bi = bi + 1 -- 1619
				end -- 1619
			end -- 1619
			local best = shelters[1] -- 1637
			local bestDist = math.abs(p.player.x - best.x) -- 1638
			local si = 1 -- 1639
			do -- 1639
				si = 1 -- 1640
				while si < #shelters do -- 1640
					local d = math.abs(p.player.x - shelters[si + 1].x) -- 1641
					if d < bestDist then -- 1641
						bestDist = d -- 1643
						best = shelters[si + 1] -- 1644
					end -- 1644
					si = si + 1 -- 1640
				end -- 1640
			end -- 1640
			local inShelter = p.player.crouch and p.player.x >= best.minX and p.player.x <= best.maxX and p.player.depth >= best.minD and p.player.depth <= best.maxD -- 1647
			return { -- 1650
				actorRole = "xiaoman", -- 1651
				cue = "危", -- 1652
				headline = inShelter and "已入隐蔽区 —— 保持 [CTRL] 伏低不动，等猎犬退回！" or "猎犬追来 —— 速按 [CTRL] 伏低躲进光环内的草丛或树根窄洞！", -- 1653
				urgent = true, -- 1656
				waypoints = {{ -- 1657
					id = "for_hide", -- 1658
					label = best.label, -- 1659
					category = "defend", -- 1660
					worldX = best.x, -- 1661
					worldY = 30, -- 1662
					depth = best.depth, -- 1663
					primary = true, -- 1664
					urgent = true, -- 1665
					groundRingRadius = best.ringR, -- 1666
					groundY = 0, -- 1667
					depthAlignTolerance = best.tol -- 1668
				}} -- 1668
			} -- 1668
		end -- 1668
		if p.dogState == "ear" then -- 1668
			return { -- 1673
				actorRole = "xiaoman", -- 1674
				cue = "警", -- 1675
				headline = "猎犬竖耳警觉 —— 立刻按住 [CTRL] 伏低不动，等它退回", -- 1676
				urgent = true, -- 1677
				waypoints = {{ -- 1678
					id = "for_dog", -- 1679
					label = "警觉猎犬", -- 1680
					category = "combat", -- 1681
					worldX = p.dogX, -- 1682
					worldY = 56, -- 1683
					depth = 6, -- 1684
					primary = true, -- 1685
					urgent = true, -- 1686
					depthAlignTolerance = 0 -- 1687
				}} -- 1687
			} -- 1687
		end -- 1687
		local inBurrowRing = p.player.crouch and p.player.x >= burrowCx - burrowRingR and p.player.depth >= FOREST_BURROW.depth.min and p.player.depth <= FOREST_BURROW.depth.max -- 1691
		local passedBurrow = p.player.x >= burrowX1 or inBurrowRing -- 1695
		if not passedBurrow then -- 1695
			return { -- 1697
				actorRole = "xiaoman", -- 1698
				cue = "潜", -- 1699
				headline = "按住 [CTRL] 蹲伏穿过前方树根窄洞", -- 1700
				urgent = false, -- 1701
				stepProgress = {current = 1, total = 3}, -- 1702
				waypoints = {{ -- 1703
					id = "for_burrow", -- 1704
					label = "树根窄洞", -- 1705
					category = "move", -- 1706
					worldX = burrowCx, -- 1707
					worldY = 28, -- 1708
					depth = burrowDepth, -- 1709
					primary = true, -- 1710
					groundRingRadius = burrowRingR, -- 1711
					groundY = 0, -- 1712
					depthAlignTolerance = burrowDepthTol -- 1713
				}} -- 1713
			} -- 1713
		end -- 1713
		if p.player.x < p.ox + 1160 then -- 1713
			return { -- 1718
				actorRole = "xiaoman", -- 1719
				cue = "潜", -- 1720
				headline = p.player.x < burrowX1 and "保持 [CTRL] 穿出树根窄洞，随后借高草丛避开巡逻猎犬前往溪湾" or "按住 [CTRL] 躲进高草丛隐蔽或 [SHIFT] 轻步避开猎犬，前往溪湾", -- 1721
				urgent = false, -- 1724
				stepProgress = {current = 2, total = 3}, -- 1725
				waypoints = {{ -- 1726
					id = "for_creek", -- 1727
					label = "溪湾去路", -- 1728
					category = "move", -- 1729
					worldX = creekCx, -- 1730
					worldY = 48, -- 1731
					depth = 0, -- 1732
					primary = true, -- 1733
					depthAlignTolerance = 0 -- 1734
				}} -- 1734
			} -- 1734
		end -- 1734
		return { -- 1738
			actorRole = "xiaoman", -- 1739
			cue = "行", -- 1740
			headline = "踏过溪湾，沿林缘走向远方北塔孤灯", -- 1741
			urgent = false, -- 1742
			stepProgress = {current = 3, total = 3}, -- 1743
			waypoints = {{ -- 1744
				id = "for_exit", -- 1745
				label = "北塔林缘", -- 1746
				category = "move", -- 1747
				worldX = exitX, -- 1748
				worldY = 74, -- 1749
				depth = 0, -- 1750
				primary = true, -- 1751
				depthAlignTolerance = 0 -- 1752
			}} -- 1752
		} -- 1752
	end -- 1752
	if key == "tower" then -- 1752
		local ____opt_65 = p.room.story -- 1752
		local ____opt_63 = ____opt_65 and ____opt_65.tower -- 1752
		local doorX = ____opt_63 and ____opt_63.doorX or p.ox + 445 -- 1759
		local deskX = p.ox + 605 -- 1760
		local towerRole = actorRoleOf(p) -- 1761
		if p.phase == "tower-wait" then -- 1761
			return { -- 1763
				actorRole = towerRole, -- 1764
				cue = "行", -- 1765
				headline = "走到北塔木门前按 [E] 轻叩两下", -- 1766
				urgent = false, -- 1767
				stepProgress = {current = 1, total = 3}, -- 1768
				waypoints = {{ -- 1769
					id = "tow_door", -- 1770
					label = "北塔木门", -- 1771
					category = "interact", -- 1772
					worldX = doorX, -- 1773
					worldY = 82, -- 1774
					depth = 0, -- 1775
					primary = true, -- 1776
					depthAlignTolerance = 0, -- 1777
					promptYieldRadius = 68 -- 1778
				}} -- 1778
			} -- 1778
		end -- 1778
		if p.phase == "tower-enter" then -- 1778
			return { -- 1783
				actorRole = towerRole, -- 1784
				cue = "行", -- 1785
				headline = "塔门已开，向右跨过门槛走向值夜桌", -- 1786
				urgent = false, -- 1787
				stepProgress = {current = 2, total = 3}, -- 1788
				waypoints = {{ -- 1789
					id = "tow_desk_walk", -- 1790
					label = "值夜桌", -- 1791
					category = "move", -- 1792
					worldX = deskX, -- 1793
					worldY = 54, -- 1794
					depth = 0, -- 1795
					primary = true, -- 1796
					depthAlignTolerance = 0, -- 1797
					promptYieldRadius = 240 -- 1798
				}} -- 1798
			} -- 1798
		end -- 1798
		if p.phase == "tower-desk" then -- 1798
			local nearDesk = p:isNearTowerDesk() -- 1803
			return { -- 1804
				actorRole = p.childMode and "xiaoman" or "zhoushu", -- 1805
				cue = "交", -- 1806
				headline = nearDesk and "站在值夜桌前长按 [E]，交出红布袋、铜腰牌与纸条" or "走近值夜桌前，再长按 [E] 交出红布袋、铜腰牌与纸条", -- 1807
				urgent = nearDesk, -- 1810
				stepProgress = {current = 3, total = 3}, -- 1811
				waypoints = {{ -- 1812
					id = "tow_desk_give", -- 1813
					label = nearDesk and "长按交物" or "走近值夜桌", -- 1814
					category = nearDesk and "interact" or "move", -- 1815
					worldX = deskX, -- 1816
					worldY = 54, -- 1817
					depth = 0, -- 1818
					primary = true, -- 1819
					urgent = nearDesk, -- 1820
					groundRingRadius = nearDesk and 0 or 48, -- 1821
					groundY = 0, -- 1822
					depthAlignTolerance = nearDesk and 0 or 72, -- 1823
					promptYieldRadius = 112 -- 1824
				}} -- 1824
			} -- 1824
		end -- 1824
		return emptyGuide(p) -- 1828
	end -- 1828
	if key == "museum" then -- 1828
		local ____opt_67 = p.room.story -- 1828
		local m = ____opt_67 and ____opt_67.museum -- 1833
		local cabX = m and m.cabinetX or p.ox + 200 -- 1834
		local hallX = m and m.hallX or p.ox + 900 -- 1835
		local lampX = m and m.lampX or p.ox + 1250 -- 1836
		if p.phase == "museum-cabinet" then -- 1836
			return { -- 1838
				actorRole = "zhoushu", -- 1839
				cue = "瞻", -- 1840
				headline = "走到玻璃展柜前按 [E] 收枪入袖", -- 1841
				urgent = false, -- 1842
				stepProgress = {current = 1, total = 4}, -- 1843
				waypoints = {{ -- 1844
					id = "mus_cab", -- 1845
					label = "铜腰牌展柜", -- 1846
					category = "interact", -- 1847
					worldX = cabX, -- 1848
					worldY = 78, -- 1849
					depth = 0, -- 1850
					primary = true, -- 1851
					depthAlignTolerance = 0, -- 1852
					promptYieldRadius = 68 -- 1853
				}} -- 1853
			} -- 1853
		end -- 1853
		if p.phase == "museum-hall" then -- 1853
			local atHall = p.player.x >= hallX -- 1858
			return { -- 1859
				actorRole = "zhoushu", -- 1860
				cue = atHall and "听" or "行", -- 1861
				headline = atHall and "已到西厅走廊 —— 按 [E] 倾听远处孩子的脚步声" or "沿西厅长廊向右前行至走廊处，按 [E] 倾听孩子的脚步声", -- 1862
				urgent = false, -- 1865
				stepProgress = {current = 2, total = 4}, -- 1866
				waypoints = {{ -- 1867
					id = "mus_hall", -- 1868
					label = "西厅走廊", -- 1869
					category = atHall and "interact" or "move", -- 1870
					worldX = hallX, -- 1871
					worldY = 84, -- 1872
					depth = 0, -- 1873
					primary = true, -- 1874
					depthAlignTolerance = 0, -- 1875
					promptYieldRadius = 72 -- 1876
				}} -- 1876
			} -- 1876
		end -- 1876
		if p.phase == "museum-lamp" then -- 1876
			return { -- 1881
				actorRole = "zhoushu", -- 1882
				cue = "灯", -- 1883
				headline = "走到末厅西窗下按 [E]，把展灯转向西窗", -- 1884
				urgent = false, -- 1885
				stepProgress = {current = 3, total = 4}, -- 1886
				waypoints = {{ -- 1887
					id = "mus_lamp", -- 1888
					label = "末厅西窗灯", -- 1889
					category = "interact", -- 1890
					worldX = lampX, -- 1891
					worldY = 88, -- 1892
					depth = 0, -- 1893
					primary = true, -- 1894
					depthAlignTolerance = 0, -- 1895
					promptYieldRadius = 68 -- 1896
				}} -- 1896
			} -- 1896
		end -- 1896
		if p.phase == "museum-return" then -- 1896
			return { -- 1901
				actorRole = "zhoushu", -- 1902
				cue = "归", -- 1903
				headline = "折返玻璃展柜旁按 [E] 轻敲两下", -- 1904
				urgent = false, -- 1905
				stepProgress = {current = 4, total = 4}, -- 1906
				waypoints = {{ -- 1907
					id = "mus_ret", -- 1908
					label = "回到展柜边", -- 1909
					category = "interact", -- 1910
					worldX = cabX, -- 1911
					worldY = 78, -- 1912
					depth = 0, -- 1913
					primary = true, -- 1914
					depthAlignTolerance = 0, -- 1915
					promptYieldRadius = 68 -- 1916
				}} -- 1916
			} -- 1916
		end -- 1916
		return { -- 1920
			actorRole = "zhoushu", -- 1921
			cue = "灯", -- 1922
			headline = "西窗灯火常明，可在柜边按 [E] 静望或随时暂歇返回", -- 1923
			urgent = false, -- 1924
			stepProgress = {current = 4, total = 4}, -- 1925
			waypoints = {} -- 1926
		} -- 1926
	end -- 1926
	if key == "city_night" then -- 1926
		local px = p.player.x -- 1932
		local lag = makeLaggingCompanionWaypoint(p) -- 1933
		if p.phase == "prologue-escape" then -- 1933
			return { -- 1935
				actorRole = "xiaoman", -- 1936
				cue = "危", -- 1937
				headline = "快向右奔跑躲进倒柜后方！", -- 1938
				urgent = true, -- 1939
				stepProgress = {current = 1, total = 3}, -- 1940
				waypoints = {{ -- 1941
					id = "cn_cab", -- 1942
					label = "倒柜躲避", -- 1942
					category = "defend", -- 1942
					worldX = p.ox + PROLOGUE_CABINET_LOCAL_X, -- 1943
					worldY = 42, -- 1943
					depth = 0, -- 1943
					primary = true, -- 1944
					urgent = true, -- 1944
					groundRingRadius = 18, -- 1944
					groundY = 0, -- 1944
					depthAlignTolerance = 0, -- 1945
					promptYieldRadius = 40 -- 1945
				}} -- 1945
			} -- 1945
		end -- 1945
		if p.phase == "prologue-wait" then -- 1945
			return { -- 1950
				actorRole = "zhoushu", -- 1951
				cue = "行", -- 1952
				headline = "按 [W/S] 绕过倒柜走近小满，按 [E] 递出红布袋与铜腰牌", -- 1953
				urgent = false, -- 1954
				stepProgress = {current = 2, total = 3}, -- 1955
				waypoints = {{ -- 1956
					id = "cn_give", -- 1957
					label = "倒柜后小满", -- 1957
					category = "interact", -- 1957
					worldX = p.partner.x, -- 1958
					worldY = p.partner.y + p.partner.h + 24, -- 1958
					depth = p.partner.depth, -- 1958
					primary = true, -- 1959
					depthAlignTolerance = INTERACT_DEPTH_REACH, -- 1959
					promptYieldRadius = 56 -- 1959
				}} -- 1959
			} -- 1959
		end -- 1959
		if p.phase == "prologue-follow" then -- 1959
			local wps = {{ -- 1964
				id = "cn_house_door", -- 1965
				label = "周家屋门", -- 1965
				category = "move", -- 1965
				worldX = 650, -- 1966
				worldY = 74, -- 1966
				depth = 0, -- 1966
				primary = true, -- 1966
				groundRingRadius = 24, -- 1967
				groundY = 0, -- 1967
				depthAlignTolerance = 0, -- 1968
				promptYieldRadius = 68 -- 1968
			}} -- 1968
			if lag ~= nil then -- 1968
				wps[#wps + 1] = lag -- 1970
			end -- 1970
			return { -- 1971
				actorRole = "zhoushu", -- 1972
				cue = "行", -- 1973
				headline = "带小满走出周家屋门，经后院往城西集市", -- 1974
				urgent = false, -- 1975
				stepProgress = {current = 3, total = 3}, -- 1976
				waypoints = wps -- 1977
			} -- 1977
		end -- 1977
		if p.phase == "city-explore" then -- 1977
			if px < 2740 then -- 1977
				if px < 940 then -- 1977
					local wps = {{ -- 1984
						id = "cn_yard_gate", -- 1985
						label = "院门入集市", -- 1985
						category = "move", -- 1985
						worldX = 930, -- 1986
						worldY = 74, -- 1986
						depth = 0, -- 1986
						primary = true, -- 1986
						groundRingRadius = 24, -- 1987
						groundY = 0, -- 1987
						depthAlignTolerance = 0, -- 1988
						promptYieldRadius = 64 -- 1988
					}} -- 1988
					if lag ~= nil then -- 1988
						wps[#wps + 1] = lag -- 1990
					end -- 1990
					return { -- 1991
						actorRole = "zhoushu", -- 1992
						cue = "行", -- 1993
						headline = "护小满穿过后院，经院门前往城西集市", -- 1994
						urgent = false, -- 1995
						stepProgress = {current = 1, total = 3}, -- 1996
						waypoints = wps -- 1997
					} -- 1997
				end -- 1997
				local z1Enemy = findActiveZoneEnemy(p, 900, 2760) -- 2000
				local s2Board = findBoxById(p, "s2_board") -- 2001
				local z1HasRemaining = hasAliveZoneEnemy(p, 900, 2760) -- 2002
				if z1Enemy ~= nil then -- 2002
					local wps = {makeZoneEnemyWaypoint("cn_z1_enemy", z1Enemy, true)} -- 2004
					if s2Board ~= nil and not s2Board.broken and not s2Board.hidden and math.abs(px - s2Board.cx) <= 280 then -- 2004
						wps[#wps + 1] = { -- 2006
							id = "cn_s2_board", -- 2007
							label = "布行窗板", -- 2007
							category = "interact", -- 2007
							worldX = s2Board.cx, -- 2008
							worldY = math.min(82, s2Board.y1 + 10), -- 2008
							depth = s2Board.depth, -- 2008
							primary = false, -- 2009
							depthAlignTolerance = INTERACT_DEPTH_REACH, -- 2009
							promptYieldRadius = 62 -- 2009
						} -- 2009
					end -- 2009
					wps[#wps + 1] = { -- 2012
						id = "cn_archway", -- 2013
						label = "石牌楼", -- 2013
						category = "move", -- 2013
						worldX = 2880, -- 2014
						worldY = 84, -- 2014
						depth = 0, -- 2014
						primary = false, -- 2014
						depthAlignTolerance = 0, -- 2015
						promptYieldRadius = 64 -- 2015
					} -- 2015
					return { -- 2017
						actorRole = "zhoushu", -- 2018
						cue = z1Enemy.warn and "危" or "战", -- 2019
						headline = combatHeadlineForEnemy(z1Enemy, "贴掩体按 [Shift] 避弹，左键点射清除前方敌兵"), -- 2020
						urgent = z1Enemy.warn, -- 2021
						stepProgress = {current = 2, total = 3}, -- 2022
						waypoints = wps -- 2023
					} -- 2023
				end -- 2023
				local wps = {{ -- 2026
					id = "cn_archway", -- 2027
					label = "石牌楼", -- 2027
					category = "move", -- 2027
					worldX = 2880, -- 2028
					worldY = 84, -- 2028
					depth = 0, -- 2028
					primary = true, -- 2028
					groundRingRadius = 28, -- 2029
					groundY = 0, -- 2029
					depthAlignTolerance = 0, -- 2030
					promptYieldRadius = 64 -- 2030
				}} -- 2030
				if s2Board ~= nil and not s2Board.broken and not s2Board.hidden and math.abs(px - s2Board.cx) <= 240 then -- 2030
					wps[#wps + 1] = { -- 2033
						id = "cn_s2_board", -- 2034
						label = "布行窗板", -- 2034
						category = "interact", -- 2034
						worldX = s2Board.cx, -- 2035
						worldY = math.min(82, s2Board.y1 + 10), -- 2035
						depth = s2Board.depth, -- 2035
						primary = false, -- 2036
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 2036
						promptYieldRadius = 62 -- 2036
					} -- 2036
				end -- 2036
				if lag ~= nil then -- 2036
					wps[#wps + 1] = lag -- 2039
				end -- 2039
				return { -- 2040
					actorRole = "zhoushu", -- 2041
					cue = "行", -- 2042
					headline = z1HasRemaining and "护小满穿过城西集市与布行，向东赴石牌楼" or "集市道路已通，护小满向东赴石牌楼", -- 2043
					urgent = false, -- 2046
					stepProgress = {current = z1HasRemaining and 2 or 3, total = 3}, -- 2047
					waypoints = wps -- 2048
				} -- 2048
			end -- 2048
			if px < 3880 then -- 2048
				if not p.run.c1Latch then -- 2048
					local z2aEnemy = findActiveZoneEnemy(p, 2740, 3826) -- 2055
					local latchBox = findBoxById(p, "c1_latch") -- 2056
					local latchX = latchBox and latchBox.cx or 3746 -- 2057
					local latchY = latchBox ~= nil and math.min(72, latchBox.y1 + 4) or 56 -- 2058
					local latchWp = { -- 2059
						id = "cn_c1_latch", -- 2060
						label = "粮棚侧门横闩", -- 2060
						category = "interact", -- 2060
						worldX = latchX, -- 2061
						worldY = latchY, -- 2061
						depth = latchBox and latchBox.depth or 0, -- 2061
						primary = z2aEnemy == nil, -- 2062
						groundRingRadius = z2aEnemy == nil and 24 or 0, -- 2063
						groundY = 0, -- 2063
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 2064
						promptYieldRadius = 62 -- 2064
					} -- 2064
					if z2aEnemy ~= nil then -- 2064
						return { -- 2067
							actorRole = "zhoushu", -- 2068
							cue = z2aEnemy.warn and "危" or "战", -- 2069
							headline = combatHeadlineForEnemy(z2aEnemy, "清除候检院巡卒，再到粮棚侧门前按 [E] 抬起横闩"), -- 2070
							urgent = z2aEnemy.warn, -- 2071
							stepProgress = {current = 1, total = 4}, -- 2072
							waypoints = { -- 2073
								makeZoneEnemyWaypoint("cn_z2a_enemy", z2aEnemy, true), -- 2073
								latchWp -- 2073
							} -- 2073
						} -- 2073
					end -- 2073
					local wps = {latchWp} -- 2076
					if lag ~= nil then -- 2076
						wps[#wps + 1] = lag -- 2077
					end -- 2077
					return { -- 2078
						actorRole = "zhoushu", -- 2079
						cue = "锁", -- 2080
						headline = "走到粮棚侧门横闩前（中道），按 [E] 抬起横闩开道", -- 2081
						urgent = false, -- 2082
						stepProgress = {current = 1, total = 4}, -- 2083
						waypoints = wps -- 2084
					} -- 2084
				end -- 2084
				local wps = {{ -- 2087
					id = "cn_granary_enter", -- 2088
					label = "进军粮棚", -- 2088
					category = "move", -- 2088
					worldX = 3920, -- 2089
					worldY = 74, -- 2089
					depth = 0, -- 2089
					primary = true, -- 2089
					groundRingRadius = 26, -- 2090
					groundY = 0, -- 2090
					depthAlignTolerance = 0, -- 2091
					promptYieldRadius = 64 -- 2091
				}} -- 2091
				if lag ~= nil then -- 2091
					wps[#wps + 1] = lag -- 2093
				end -- 2093
				return { -- 2094
					actorRole = "zhoushu", -- 2095
					cue = "行", -- 2096
					headline = "侧门已开，带小满穿过门洞进入军粮棚", -- 2097
					urgent = false, -- 2098
					stepProgress = {current = 2, total = 4}, -- 2099
					waypoints = wps -- 2100
				} -- 2100
			end -- 2100
			if px < 5340 then -- 2100
				local z2bEnemy = findActiveZoneEnemy(p, 3840, 5264) -- 2106
				local cart = p.room.cart -- 2107
				local cartDepth = cart.depth or 0 -- 2108
				local handleX = p.cartAxle + cart.handleOffset -- 2109
				if not p.cartDocked then -- 2109
					if p.gripping then -- 2109
						local wps = {{ -- 2112
							id = "cn_cart_dock", -- 2113
							label = "石槽轮窝", -- 2113
							category = "move", -- 2113
							worldX = cart.endX, -- 2114
							worldY = 38, -- 2114
							depth = cartDepth, -- 2114
							primary = true, -- 2114
							groundRingRadius = 30, -- 2115
							groundY = cart.baseY, -- 2115
							depthAlignTolerance = 0, -- 2116
							promptYieldRadius = 56 -- 2116
						}} -- 2116
						if z2bEnemy ~= nil then -- 2116
							wps[#wps + 1] = makeZoneEnemyWaypoint("cn_z2b_enemy", z2bEnemy, false) -- 2119
						end -- 2119
						return { -- 2121
							actorRole = "zhoushu", -- 2122
							cue = z2bEnemy and z2bEnemy.warn and "危" or "车", -- 2123
							headline = z2bEnemy and z2bEnemy.warn and "敌兵举铳 —— 松开避弹或借车体挡弹，把车推入右侧轮窝" or "按住 [D] 将红布板车推入右侧石槽轮窝", -- 2124
							urgent = (z2bEnemy and z2bEnemy.warn) == true, -- 2127
							stepProgress = {current = 2, total = 4}, -- 2128
							waypoints = wps -- 2129
						} -- 2129
					end -- 2129
					local handleWp = { -- 2132
						id = "cn_cart", -- 2133
						label = "红布车柄", -- 2133
						category = "interact", -- 2133
						worldX = handleX, -- 2134
						worldY = 42, -- 2134
						depth = cartDepth, -- 2134
						primary = true, -- 2135
						groundRingRadius = 24, -- 2136
						groundY = cart.baseY, -- 2136
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 2137
						promptYieldRadius = 64 -- 2137
					} -- 2137
					local blockingEnemy = z2bEnemy ~= nil and (z2bEnemy.warn or z2bEnemy.x < handleX + 60 or math.abs(z2bEnemy.x - px) < 260) -- 2139
					if blockingEnemy and z2bEnemy ~= nil then -- 2139
						handleWp.primary = false -- 2142
						handleWp.groundRingRadius = 0 -- 2143
						return { -- 2144
							actorRole = "zhoushu", -- 2145
							cue = z2bEnemy.warn and "危" or "战", -- 2146
							headline = combatHeadlineForEnemy(z2bEnemy, "清除粮棚敌兵，再握住红布板车车柄推入轮窝"), -- 2147
							urgent = z2bEnemy.warn, -- 2148
							stepProgress = {current = 2, total = 4}, -- 2149
							waypoints = { -- 2150
								makeZoneEnemyWaypoint("cn_z2b_enemy", z2bEnemy, true), -- 2150
								handleWp -- 2150
							} -- 2150
						} -- 2150
					end -- 2150
					local wps = {handleWp} -- 2153
					local curtain = findBoxById(p, "c2_curtain") -- 2154
					local post = findBoxById(p, "c2_post") -- 2155
					if curtain ~= nil and curtain.hidden and post ~= nil and not post.broken and math.abs(px - post.cx) <= 320 then -- 2155
						wps[#wps + 1] = { -- 2157
							id = "cn_c2_post", -- 2158
							label = "拉下木帘", -- 2158
							category = "interact", -- 2158
							worldX = post.cx, -- 2159
							worldY = 76, -- 2159
							depth = post.depth, -- 2159
							primary = false, -- 2160
							depthAlignTolerance = INTERACT_DEPTH_REACH, -- 2160
							promptYieldRadius = 62 -- 2160
						} -- 2160
					end -- 2160
					wps[#wps + 1] = { -- 2163
						id = "cn_cart_dock", -- 2164
						label = "石槽轮窝", -- 2164
						category = "move", -- 2164
						worldX = cart.endX, -- 2165
						worldY = 38, -- 2165
						depth = cartDepth, -- 2165
						primary = false, -- 2165
						groundRingRadius = 26, -- 2166
						groundY = cart.baseY, -- 2166
						depthAlignTolerance = 0, -- 2167
						promptYieldRadius = 56 -- 2167
					} -- 2167
					if z2bEnemy ~= nil then -- 2167
						wps[#wps + 1] = makeZoneEnemyWaypoint("cn_z2b_enemy", z2bEnemy, false) -- 2170
					end -- 2170
					return { -- 2172
						actorRole = "zhoushu", -- 2173
						cue = "车", -- 2174
						headline = resolveGranaryHeadline(p, true), -- 2175
						urgent = false, -- 2176
						stepProgress = {current = 2, total = 4}, -- 2177
						waypoints = wps -- 2178
					} -- 2178
				end -- 2178
				if not p.run.c2Latch then -- 2178
					local latchBox = findBoxById(p, "c2_latch") -- 2182
					local latchWp = { -- 2183
						id = "cn_c2_latch", -- 2184
						label = "连杆抬闩", -- 2184
						category = "interact", -- 2184
						worldX = latchBox and latchBox.cx or 5056, -- 2185
						worldY = 56, -- 2185
						depth = latchBox and latchBox.depth or 0, -- 2185
						primary = true, -- 2186
						groundRingRadius = 24, -- 2186
						groundY = 0, -- 2186
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 2187
						promptYieldRadius = 62 -- 2187
					} -- 2187
					local wps = {latchWp} -- 2189
					if z2bEnemy ~= nil then -- 2189
						wps[#wps + 1] = makeZoneEnemyWaypoint("cn_z2b_enemy", z2bEnemy, false) -- 2191
					end -- 2191
					return { -- 2193
						actorRole = "zhoushu", -- 2194
						cue = z2bEnemy and z2bEnemy.warn and "危" or "锁", -- 2195
						headline = z2bEnemy and z2bEnemy.warn and "注意敌兵举铳 —— 贴掩体还击后到连杆前按 [E] 抬闩" or "车轮已入窝 —— 到右侧连杆前按 [E] 抬闩打开北城门通道", -- 2196
						urgent = (z2bEnemy and z2bEnemy.warn) == true, -- 2199
						stepProgress = {current = 3, total = 4}, -- 2200
						waypoints = wps -- 2201
					} -- 2201
				end -- 2201
			end -- 2201
			local exitWps = {{ -- 2207
				id = "cn_gate_square", -- 2208
				label = "北城门广场", -- 2208
				category = "move", -- 2208
				worldX = 5560, -- 2209
				worldY = 74, -- 2209
				depth = 0, -- 2209
				primary = true, -- 2209
				groundRingRadius = 30, -- 2210
				groundY = 0, -- 2210
				depthAlignTolerance = 0, -- 2211
				promptYieldRadius = 64 -- 2211
			}} -- 2211
			if lag ~= nil then -- 2211
				exitWps[#exitWps + 1] = lag -- 2213
			end -- 2213
			return { -- 2214
				actorRole = "zhoushu", -- 2215
				cue = "行", -- 2216
				headline = "直行走出军粮棚，进入北城门广场", -- 2217
				urgent = false, -- 2218
				stepProgress = {current = 4, total = 4}, -- 2219
				waypoints = exitWps -- 2220
			} -- 2220
		end -- 2220
		local ____opt_95 = p.room.story -- 2220
		local g = ____opt_95 and ____opt_95.gate -- 2225
		if g ~= nil then -- 2225
			if p.phase == "gate-idle" then -- 2225
				local partnerReady = p:isGatePartnerReady() -- 2228
				local nearWinch = p:isNearGateWinchZone() -- 2229
				local atWinch = p:isAtGateWinch() -- 2230
				local winchOnRight = px < g.winchX -- 2231
				local sideZh = winchOnRight and "右侧" or "左侧" -- 2232
				local needReturn = not p.gateNeedConfirm and partnerReady and not atWinch -- 2233
				local urgent = p.gateNeedConfirm or needReturn -- 2234
				local headline = p.gateNeedConfirm and (nearWinch and "按 [E] 确认重新开启 45 秒守门" or ("前往" .. sideZh) .. "绞盘按 [E] 重新开启 45 秒守门") or (needReturn and ("小满已到门洞 —— 速到" .. sideZh) .. "绞盘中道（或近处按 [E]）开启守点" or (atWinch and "守在绞盘处，待小满至右侧门洞即开启 45 秒守点" or ("前往" .. sideZh) .. "绞盘就位，待小满至门洞开启 45 秒守点")) -- 2235
				return { -- 2242
					actorRole = "zhoushu", -- 2243
					cue = p.gateNeedConfirm and "警" or "守", -- 2244
					headline = headline, -- 2245
					urgent = urgent, -- 2246
					stepProgress = {current = 1, total = 4}, -- 2247
					waypoints = {{ -- 2248
						id = "cn_winch", -- 2249
						label = needReturn and "绞盘就位" or "城门绞盘", -- 2249
						category = "defend", -- 2249
						worldX = g.winchX, -- 2250
						worldY = 66, -- 2250
						depth = 0, -- 2250
						primary = true, -- 2250
						urgent = urgent, -- 2250
						groundRingRadius = 34, -- 2251
						groundY = 0, -- 2251
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 2252
						promptYieldRadius = 56 -- 2252
					}} -- 2252
				} -- 2252
			end -- 2252
			if p.phase == "gate-hold" then -- 2252
				local remain = math.max( -- 2257
					0, -- 2257
					math.ceil((g.holdTicks - p.gateTick) / 60) -- 2257
				) -- 2257
				local enemy = findNearestAliveEnemy(p, true) -- 2258
				local hasAlive = enemy ~= nil -- 2259
				local threatened = enemy ~= nil and enemy.warn -- 2260
				local wrongSide = p.coverHug and hasAlive and not p.coverBlocking -- 2261
				local barricadeCoverX = g.doorX - 358 -- 2262
				local wps = {} -- 2263
				if enemy ~= nil then -- 2263
					wps[#wps + 1] = { -- 2265
						id = "cn_gate_enemy", -- 2266
						label = threatened and "举铳来敌" or "来犯敌兵", -- 2267
						category = "combat", -- 2268
						worldX = enemy.x, -- 2269
						worldY = enemy.y + enemy.h + 22, -- 2270
						depth = enemy.depth, -- 2271
						primary = true, -- 2272
						urgent = threatened, -- 2273
						depthAlignTolerance = 0, -- 2274
						promptYieldRadius = 0 -- 2275
					} -- 2275
				end -- 2275
				if wrongSide or not p.coverHug or #wps == 0 then -- 2275
					wps[#wps + 1] = { -- 2279
						id = "cn_gate_barricade", -- 2280
						label = enemy == nil and "守住街垒" or "街垒左侧掩体", -- 2281
						category = "defend", -- 2282
						worldX = barricadeCoverX, -- 2283
						worldY = 52, -- 2284
						depth = 0, -- 2285
						primary = enemy == nil, -- 2286
						urgent = wrongSide, -- 2287
						groundRingRadius = 22, -- 2288
						groundY = 0, -- 2289
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 2290
						promptYieldRadius = 68 -- 2291
					} -- 2291
				end -- 2291
				local lowHp = p.hp * 100 < 80 * math.max(1, p.maxHp) -- 2294
				local headline = threatened and ("敌兵举铳（余 " .. tostring(remain)) .. " 秒）—— 贴街垒按 [Shift] 挡弹或先手击倒！" or (wrongSide and "背向来敌无法挡弹 —— 换到街垒左侧贴靠挡弹！" or ("死守北城门（余 " .. tostring(remain)) .. " 秒）· 贴街垒按 [Shift] 挡弹并瞄射") -- 2295
				return { -- 2300
					actorRole = "zhoushu", -- 2301
					cue = (threatened or wrongSide) and "警" or "守", -- 2302
					headline = headline, -- 2303
					urgent = threatened or wrongSide or lowHp, -- 2304
					stepProgress = {current = 2, total = 4}, -- 2305
					waypoints = wps -- 2306
				} -- 2306
			end -- 2306
			if p.phase == "gate-send" then -- 2306
				return { -- 2310
					actorRole = "zhoushu", -- 2311
					cue = "送", -- 2312
					headline = "铁闸已起 —— 速到城门洞边按 [E] 送小满出城", -- 2313
					urgent = true, -- 2314
					stepProgress = {current = 3, total = 4}, -- 2315
					waypoints = {{ -- 2316
						id = "cn_gate_send", -- 2317
						label = "送小满出城", -- 2317
						category = "interact", -- 2317
						worldX = g.doorX, -- 2318
						worldY = 74, -- 2318
						depth = 0, -- 2318
						primary = true, -- 2318
						urgent = true, -- 2318
						groundRingRadius = 34, -- 2319
						groundY = 0, -- 2319
						depthAlignTolerance = INTERACT_DEPTH_REACH, -- 2320
						promptYieldRadius = 64 -- 2320
					}} -- 2320
				} -- 2320
			end -- 2320
			if p.phase == "gate-wait" then -- 2320
				return { -- 2325
					actorRole = "xiaoman", -- 2326
					cue = "牵", -- 2327
					headline = "门内传来两下轻敲 —— 持续按住 [E] 牵起哥哥的手（勿松手）", -- 2328
					urgent = true, -- 2329
					stepProgress = {current = 4, total = 4}, -- 2330
					waypoints = {{ -- 2331
						id = "cn_gate_hand", -- 2332
						label = "伸手牵起", -- 2332
						category = "interact", -- 2332
						worldX = g.doorX + 30, -- 2333
						worldY = 84, -- 2333
						depth = 0, -- 2333
						primary = true, -- 2333
						urgent = true, -- 2333
						groundRingRadius = 24, -- 2334
						groundY = 0, -- 2334
						depthAlignTolerance = 0, -- 2335
						promptYieldRadius = 80 -- 2335
					}} -- 2335
				} -- 2335
			end -- 2335
			if p.phase == "gate-walk" then -- 2335
				return { -- 2340
					actorRole = "xiaoman", -- 2341
					cue = "行", -- 2342
					headline = "向北走出城门，顺着远方微灯去北塔", -- 2343
					urgent = false, -- 2344
					stepProgress = {current = 4, total = 4}, -- 2345
					waypoints = {{ -- 2346
						id = "cn_gate_exit", -- 2347
						label = "城外北路", -- 2347
						category = "move", -- 2347
						worldX = g.exitX, -- 2348
						worldY = 74, -- 2348
						depth = 0, -- 2348
						primary = true, -- 2348
						groundRingRadius = 28, -- 2349
						groundY = 0, -- 2349
						depthAlignTolerance = 0, -- 2350
						promptYieldRadius = 68 -- 2350
					}} -- 2350
				} -- 2350
			end -- 2350
		end -- 2350
	end -- 2350
	if key == "north_road" then -- 2350
		local px = p.player.x -- 2359
		local ____opt_99 = p.room.story -- 2359
		local ____opt_97 = ____opt_99 and ____opt_99.gatepath -- 2359
		local carryX = ____opt_97 and ____opt_97.carryX or 760 -- 2360
		local ____opt_101 = p.room.campaign -- 2360
		local exitX = ____opt_101 and ____opt_101.exitX or 5440 -- 2361
		local lag = makeLaggingCompanionWaypoint(p) -- 2362
		if not p.northCarryDone then -- 2362
			local wps = {{ -- 2366
				id = "nr_stairs", -- 2367
				label = "高石阶背起", -- 2367
				category = "move", -- 2367
				worldX = carryX, -- 2368
				worldY = 64, -- 2368
				depth = 0, -- 2368
				primary = true, -- 2368
				groundRingRadius = 32, -- 2369
				groundY = 36, -- 2369
				depthAlignTolerance = 0, -- 2370
				promptYieldRadius = 56 -- 2370
			}} -- 2370
			if lag ~= nil then -- 2370
				wps[#wps + 1] = lag -- 2372
			end -- 2372
			return { -- 2373
				actorRole = "zhoushu", -- 2374
				cue = "行", -- 2375
				headline = "牵小满沿城外残坊向东行至高石阶，背起她上山", -- 2376
				urgent = false, -- 2377
				stepProgress = {current = 1, total = 5}, -- 2378
				waypoints = wps -- 2379
			} -- 2379
		end -- 2379
		if not p.northBenchRestDone then -- 2379
			local segAEnemy = findActiveZoneEnemy(p, carryX - 60, 2460) -- 2385
			local shelterWp = { -- 2386
				id = "nr_shelter", -- 2387
				label = "山腰避风棚", -- 2387
				category = "move", -- 2387
				worldX = 2460, -- 2388
				worldY = 74, -- 2388
				depth = 0, -- 2388
				primary = segAEnemy == nil, -- 2389
				groundRingRadius = segAEnemy == nil and 34 or 0, -- 2390
				groundY = 0, -- 2390
				depthAlignTolerance = 0, -- 2391
				promptYieldRadius = 68 -- 2391
			} -- 2391
			if segAEnemy ~= nil then -- 2391
				return { -- 2394
					actorRole = "zhoushu", -- 2395
					cue = segAEnemy.warn and "危" or "战", -- 2396
					headline = combatHeadlineForEnemy(segAEnemy, "背负小满借掩体突围，清除前方山道敌兵"), -- 2397
					urgent = segAEnemy.warn, -- 2398
					stepProgress = {current = 2, total = 5}, -- 2399
					waypoints = { -- 2400
						makeZoneEnemyWaypoint("nr_z0_enemy", segAEnemy, true), -- 2400
						shelterWp -- 2400
					} -- 2400
				} -- 2400
			end -- 2400
			local wps = {shelterWp} -- 2403
			local needWood = p.run.inventory.wood < 2 -- 2405
			local needBell = p.run.inventory.bell < 2 -- 2406
			local pi = 0 -- 2407
			do -- 2407
				pi = 0 -- 2408
				while pi < #p.pickups do -- 2408
					do -- 2408
						local pk = p.pickups[pi + 1] -- 2409
						if p.run.taken[pk.id] == true then -- 2409
							goto __continue195 -- 2410
						end -- 2410
						local wanted = pk.kind == "wood" and needWood or pk.kind == "bell" and needBell -- 2411
						if wanted and pk.x <= 2440 and math.abs(pk.x - px) <= 340 then -- 2411
							wps[#wps + 1] = { -- 2413
								id = "nr_pk_" .. pk.id, -- 2414
								label = pk.label, -- 2414
								category = "interact", -- 2414
								worldX = pk.x, -- 2415
								worldY = pk.y + 38, -- 2415
								depth = pk.depth or 0, -- 2415
								primary = false, -- 2416
								depthAlignTolerance = 0, -- 2416
								promptYieldRadius = 48 -- 2416
							} -- 2416
							break -- 2418
						end -- 2418
					end -- 2418
					::__continue195:: -- 2418
					pi = pi + 1 -- 2408
				end -- 2408
			end -- 2408
			return { -- 2421
				actorRole = "zhoushu", -- 2422
				cue = "行", -- 2423
				headline = "背负小满沿北山道东行，前往山腰避风棚歇脚", -- 2424
				urgent = false, -- 2425
				stepProgress = {current = 2, total = 5}, -- 2426
				waypoints = wps -- 2427
			} -- 2427
		end -- 2427
		if not p.carryOn and px < 3080 then -- 2427
			if p.run.story.craftedWeapon == "" then -- 2427
				return { -- 2434
					actorRole = "zhoushu", -- 2435
					cue = "工", -- 2436
					headline = p:inCraftBenchReach() and "按 [E] 打开改制工台强化火铳（也可直接继续东行）" or "在山腰避风棚工台前按 [E] 改制火铳（也可直接继续东行）", -- 2437
					urgent = false, -- 2440
					stepProgress = {current = 3, total = 5}, -- 2441
					waypoints = {{ -- 2442
						id = "nr_bench", -- 2444
						label = "改制工台", -- 2444
						category = "interact", -- 2444
						worldX = 2620, -- 2445
						worldY = 54, -- 2445
						depth = 0, -- 2445
						primary = true, -- 2445
						groundRingRadius = 36, -- 2446
						groundY = 0, -- 2446
						depthAlignTolerance = 0, -- 2447
						promptYieldRadius = 72 -- 2447
					}, { -- 2447
						id = "nr_leave_shelter", -- 2450
						label = "东行离棚", -- 2450
						category = "move", -- 2450
						worldX = 3080, -- 2451
						worldY = 74, -- 2451
						depth = 0, -- 2451
						primary = false, -- 2451
						depthAlignTolerance = 0, -- 2452
						promptYieldRadius = 64 -- 2452
					}} -- 2452
				} -- 2452
			end -- 2452
			local wps = {{ -- 2457
				id = "nr_leave_shelter", -- 2458
				label = "离棚赴北塔", -- 2458
				category = "move", -- 2458
				worldX = 3080, -- 2459
				worldY = 74, -- 2459
				depth = 0, -- 2459
				primary = true, -- 2459
				groundRingRadius = 30, -- 2460
				groundY = 0, -- 2460
				depthAlignTolerance = 0, -- 2461
				promptYieldRadius = 64 -- 2461
			}} -- 2461
			if px < 2860 then -- 2461
				wps[#wps + 1] = { -- 2464
					id = "nr_target", -- 2465
					label = "草靶试射", -- 2465
					category = "combat", -- 2465
					worldX = 2860, -- 2466
					worldY = 96, -- 2466
					depth = 16, -- 2466
					primary = false, -- 2466
					depthAlignTolerance = 0, -- 2467
					promptYieldRadius = 48 -- 2467
				} -- 2467
			end -- 2467
			return { -- 2470
				actorRole = "zhoushu", -- 2471
				cue = "行", -- 2472
				headline = "可对草靶试射新铳，向东离棚重新背起小满冲刺北塔", -- 2473
				urgent = false, -- 2474
				stepProgress = {current = 3, total = 5}, -- 2475
				waypoints = wps -- 2476
			} -- 2476
		end -- 2476
		local segCEnemy = findActiveZoneEnemy(p, 3080, exitX + 100) -- 2481
		local hasSegCEnemy = hasAliveZoneEnemy(p, 3080, exitX + 100) -- 2482
		local exitWp = { -- 2483
			id = "nr_tower_exit", -- 2484
			label = "北塔山门", -- 2484
			category = "move", -- 2484
			worldX = exitX, -- 2485
			worldY = 82, -- 2485
			depth = 0, -- 2485
			primary = segCEnemy == nil, -- 2486
			groundRingRadius = 36, -- 2487
			groundY = 0, -- 2487
			depthAlignTolerance = 0, -- 2488
			promptYieldRadius = 68 -- 2488
		} -- 2488
		if segCEnemy ~= nil then -- 2488
			return { -- 2491
				actorRole = "zhoushu", -- 2492
				cue = segCEnemy.warn and "危" or "战", -- 2493
				headline = combatHeadlineForEnemy(segCEnemy, "背负小满闯过危崖山道，清除前方阻路敌兵"), -- 2494
				urgent = segCEnemy.warn, -- 2495
				stepProgress = {current = 4, total = 5}, -- 2496
				waypoints = { -- 2497
					makeZoneEnemyWaypoint("nr_z2_enemy", segCEnemy, true), -- 2497
					exitWp -- 2497
				} -- 2497
			} -- 2497
		end -- 2497
		return { -- 2500
			actorRole = "zhoushu", -- 2501
			cue = "行", -- 2502
			headline = hasSegCEnemy and "背负小满沿危崖山道突围，直抵远方北塔山门" or "前方道路已通，背小满直抵北塔山门", -- 2503
			urgent = false, -- 2506
			stepProgress = {current = hasSegCEnemy and 4 or 5, total = 5}, -- 2507
			waypoints = {exitWp} -- 2508
		} -- 2508
	end -- 2508
	if key == "xiaoman_journey" then -- 2508
		local px = p.player.x -- 2514
		if px >= XIAOMAN_WORLD.towerApproachX or (string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 then -- 2514
			local doorX = XIAOMAN_WORLD.towerDoorX -- 2517
			local deskX = (XIAOMAN_WORLD.towerDeskX0 + XIAOMAN_WORLD.towerDeskX1) * 0.5 -- 2518
			if p.phase == "tower-wait" then -- 2518
				local nearDoor = p:isNearTowerDoor() -- 2520
				return { -- 2521
					actorRole = "xiaoman", -- 2522
					cue = nearDoor and "叩" or "行", -- 2523
					headline = nearDoor and "按 [E] 轻敲木门两下" or "走到北塔木门前，按 [E] 轻敲两下", -- 2524
					urgent = nearDoor, -- 2525
					stepProgress = {current = 1, total = 3}, -- 2526
					waypoints = {{ -- 2527
						id = "xj_tower_door", -- 2528
						label = "北塔木门", -- 2528
						category = "interact", -- 2528
						worldX = doorX, -- 2529
						worldY = 96, -- 2529
						depth = 0, -- 2529
						primary = true, -- 2529
						groundRingRadius = 34, -- 2530
						groundY = 0, -- 2530
						depthAlignTolerance = 0, -- 2530
						promptYieldRadius = 68 -- 2530
					}} -- 2530
				} -- 2530
			end -- 2530
			if p.phase == "tower-enter" then -- 2530
				return { -- 2535
					actorRole = "xiaoman", -- 2536
					cue = "行", -- 2537
					headline = "塔门已开 —— 跨过门槛，走向值夜桌", -- 2538
					urgent = false, -- 2539
					stepProgress = {current = 2, total = 3}, -- 2540
					waypoints = {{ -- 2541
						id = "xj_tower_desk", -- 2542
						label = "值夜桌", -- 2542
						category = "move", -- 2542
						worldX = deskX, -- 2543
						worldY = 56, -- 2543
						depth = 0, -- 2543
						primary = true, -- 2543
						groundRingRadius = 34, -- 2544
						groundY = 0, -- 2544
						depthAlignTolerance = 0, -- 2544
						promptYieldRadius = 64 -- 2544
					}} -- 2544
				} -- 2544
			end -- 2544
			if p.phase == "tower-desk" then -- 2544
				local nearDesk = p:isNearTowerDesk() -- 2549
				return { -- 2550
					actorRole = "xiaoman", -- 2551
					cue = "交", -- 2552
					headline = nearDesk and "长按 [E] 交出红布袋、铜腰牌与纸条" or "走到值夜桌前，长按 [E] 交出红布袋、铜腰牌与纸条", -- 2553
					urgent = nearDesk, -- 2554
					stepProgress = {current = 3, total = 3}, -- 2555
					waypoints = {{ -- 2556
						id = "xj_tower_handover", -- 2557
						label = "交物登籍", -- 2557
						category = "interact", -- 2557
						worldX = deskX, -- 2558
						worldY = 58, -- 2558
						depth = 0, -- 2558
						primary = true, -- 2558
						groundRingRadius = 36, -- 2559
						groundY = 0, -- 2559
						depthAlignTolerance = 0, -- 2559
						promptYieldRadius = 72 -- 2559
					}} -- 2559
				} -- 2559
			end -- 2559
			return emptyGuide(p) -- 2563
		end -- 2563
		if px >= XIAOMAN_WORLD.culvertX1 then -- 2563
			if p.dogState == "chase" then -- 2563
				local nearBush = XIAOMAN_WORLD_BUSH_ZONES[1] -- 2569
				local bestD = 1000000000 -- 2570
				local bi = 0 -- 2571
				do -- 2571
					bi = 0 -- 2572
					while bi < #XIAOMAN_WORLD_BUSH_ZONES do -- 2572
						local bz = XIAOMAN_WORLD_BUSH_ZONES[bi + 1] -- 2573
						local d = math.abs((bz.x0 + bz.x1) * 0.5 - px) -- 2574
						if d < bestD then -- 2574
							bestD = d -- 2575
							nearBush = bz -- 2575
						end -- 2575
						bi = bi + 1 -- 2572
					end -- 2572
				end -- 2572
				return { -- 2577
					actorRole = "xiaoman", -- 2578
					cue = "危", -- 2579
					headline = "猎犬追来了 —— 钻进草丛或树根窄洞蹲下，或过溪上山道甩开", -- 2580
					urgent = true, -- 2581
					stepProgress = {current = 3, total = 4}, -- 2582
					waypoints = {{ -- 2583
						id = "xj_dog_cover", -- 2584
						label = nearBush.label, -- 2584
						category = "defend", -- 2584
						worldX = (nearBush.x0 + nearBush.x1) * 0.5, -- 2585
						worldY = 42, -- 2585
						depth = (nearBush.depth.min + nearBush.depth.max) * 0.5, -- 2585
						primary = true, -- 2586
						urgent = true, -- 2586
						groundRingRadius = 34, -- 2586
						groundY = 0, -- 2586
						depthAlignTolerance = 24, -- 2586
						promptYieldRadius = 56 -- 2586
					}} -- 2586
				} -- 2586
			end -- 2586
			if p.dogState == "ear" then -- 2586
				return { -- 2591
					actorRole = "xiaoman", -- 2592
					cue = "警", -- 2593
					headline = "猎犬竖耳了 —— 立刻停步并按住 [Ctrl] 蹲下别出声", -- 2594
					urgent = true, -- 2595
					stepProgress = {current = 3, total = 4}, -- 2596
					waypoints = {} -- 2597
				} -- 2597
			end -- 2597
			if px >= XIAOMAN_WORLD.forestCreekX0 then -- 2597
				return { -- 2601
					actorRole = "xiaoman", -- 2602
					cue = "行", -- 2603
					headline = "北塔暖灯就在前方 —— 沿青石山道一路向东走到塔门", -- 2604
					urgent = false, -- 2605
					stepProgress = {current = 4, total = 4}, -- 2606
					waypoints = {{ -- 2607
						id = "xj_road_tower", -- 2608
						label = "北塔门廊", -- 2608
						category = "move", -- 2608
						worldX = XIAOMAN_WORLD.towerDoorX, -- 2609
						worldY = 96, -- 2609
						depth = 0, -- 2609
						primary = true, -- 2609
						groundRingRadius = 36, -- 2610
						groundY = 0, -- 2610
						depthAlignTolerance = 0, -- 2610
						promptYieldRadius = 72 -- 2610
					}} -- 2610
				} -- 2610
			end -- 2610
			return { -- 2614
				actorRole = "xiaoman", -- 2615
				cue = "潜", -- 2616
				headline = "借草丛与树根窄洞避开猎犬，沿夜松林向东走到溪湾灯下", -- 2617
				urgent = false, -- 2618
				stepProgress = {current = 3, total = 4}, -- 2619
				waypoints = {{ -- 2620
					id = "xj_forest_creek", -- 2621
					label = "溪湾水灯", -- 2621
					category = "move", -- 2621
					worldX = XIAOMAN_WORLD.forestLanternX, -- 2622
					worldY = 64, -- 2622
					depth = 0, -- 2622
					primary = true, -- 2622
					groundRingRadius = 32, -- 2623
					groundY = 0, -- 2623
					depthAlignTolerance = 0, -- 2623
					promptYieldRadius = 68 -- 2623
				}} -- 2623
			} -- 2623
		end -- 2623
		if px >= XIAOMAN_WORLD.outsideEndX then -- 2623
			if p.scavChase then -- 2623
				return { -- 2631
					actorRole = "xiaoman", -- 2632
					cue = "危", -- 2633
					headline = "拾荒者追来了 —— 蹲进木桌下躲避，或钻进右墙砖拱暗渠甩开", -- 2634
					urgent = true, -- 2635
					stepProgress = {current = 2, total = 4}, -- 2636
					waypoints = {{ -- 2637
						id = "xj_scav_hide", -- 2638
						label = p.passed and "右墙暗渠" or "木桌下", -- 2638
						category = "defend", -- 2638
						worldX = p.passed and XIAOMAN_WORLD.culvertX0 + 40 or (XIAOMAN_WORLD.villageTableX0 + XIAOMAN_WORLD.villageTableX1) * 0.5, -- 2639
						worldY = 42, -- 2640
						depth = 0, -- 2640
						primary = true, -- 2640
						urgent = true, -- 2640
						groundRingRadius = 30, -- 2641
						groundY = 0, -- 2641
						depthAlignTolerance = 24, -- 2641
						promptYieldRadius = 56 -- 2641
					}} -- 2641
				} -- 2641
			end -- 2641
			if not p.passed then -- 2641
				if p.hasBottle then -- 2641
					return { -- 2647
						actorRole = "xiaoman", -- 2648
						cue = "诱", -- 2649
						headline = "按住 [F] 瞄准右侧铁盆或砖地松手投瓶，趁他走开钻过木桌", -- 2650
						urgent = false, -- 2651
						stepProgress = {current = 2, total = 4}, -- 2652
						waypoints = {{ -- 2653
							id = "xj_vil_basin", -- 2654
							label = "右侧铁盆", -- 2654
							category = "throw", -- 2654
							worldX = XIAOMAN_WORLD.villageBasinX, -- 2655
							worldY = 36, -- 2655
							depth = 18, -- 2655
							primary = true, -- 2655
							groundRingRadius = 28, -- 2656
							groundY = 0, -- 2656
							depthAlignTolerance = 0, -- 2656
							promptYieldRadius = 56 -- 2656
						}} -- 2656
					} -- 2656
				end -- 2656
				if p:bottleOnShelf() and px < XIAOMAN_WORLD.villageTableX0 then -- 2656
					local ____temp_105 = {current = 2, total = 4} -- 2666
					local ____opt_103 = p.room.bottle -- 2666
					return { -- 2661
						actorRole = "xiaoman", -- 2662
						cue = "潜", -- 2663
						headline = "先到瓶架前按 [E] 拾起陶瓶，或趁隙按住 [Ctrl] 蹲钻木桌", -- 2664
						urgent = false, -- 2665
						stepProgress = ____temp_105, -- 2666
						waypoints = {{ -- 2667
							id = "xj_vil_bottle", -- 2668
							label = "陶瓶架", -- 2668
							category = "interact", -- 2668
							worldX = ____opt_103 and ____opt_103.x or 2112, -- 2669
							worldY = 64, -- 2669
							depth = 0, -- 2669
							primary = true, -- 2669
							groundRingRadius = 28, -- 2670
							groundY = 0, -- 2670
							depthAlignTolerance = 24, -- 2670
							promptYieldRadius = 56 -- 2670
						}} -- 2670
					} -- 2670
				end -- 2670
				return { -- 2674
					actorRole = "xiaoman", -- 2675
					cue = "潜", -- 2676
					headline = "趁拾荒者背身时，按住 [Ctrl] 蹲下钻过院中木桌", -- 2677
					urgent = false, -- 2678
					stepProgress = {current = 2, total = 4}, -- 2679
					waypoints = {{ -- 2680
						id = "xj_vil_table", -- 2681
						label = "木桌下", -- 2681
						category = "move", -- 2681
						worldX = (XIAOMAN_WORLD.villageTableX0 + XIAOMAN_WORLD.villageTableX1) * 0.5, -- 2682
						worldY = 42, -- 2682
						depth = 0, -- 2682
						primary = true, -- 2682
						groundRingRadius = 32, -- 2683
						groundY = 0, -- 2683
						depthAlignTolerance = 24, -- 2683
						promptYieldRadius = 56 -- 2683
					}} -- 2683
				} -- 2683
			end -- 2683
			return { -- 2687
				actorRole = "xiaoman", -- 2688
				cue = "潜", -- 2689
				headline = "走到右院墙底砖拱暗渠，按住 [Ctrl] 蹲下向东钻入北塔密林", -- 2690
				urgent = false, -- 2691
				stepProgress = {current = 2, total = 4}, -- 2692
				waypoints = {{ -- 2693
					id = "xj_vil_culvert", -- 2694
					label = "右墙砖拱暗渠", -- 2694
					category = "move", -- 2694
					worldX = XIAOMAN_WORLD.culvertX0 + 40, -- 2695
					worldY = 36, -- 2695
					depth = 0, -- 2695
					primary = true, -- 2695
					groundRingRadius = 32, -- 2696
					groundY = 0, -- 2696
					depthAlignTolerance = 24, -- 2696
					promptYieldRadius = 64 -- 2696
				}} -- 2696
			} -- 2696
		end -- 2696
		if not p.cartDocked then -- 2696
			local onDeck = p.player.y >= 72 -- 2703
			local handleX = p.cartAxle + p.room.cart.handleOffset -- 2704
			return { -- 2705
				actorRole = "xiaoman", -- 2706
				cue = "机", -- 2707
				headline = onDeck and "到红布车右柄旁按住 [E] + [D] 将车拉入车窝，抬起拱下铁栓" or "穿过木栈道走上石阶，去把上层红布车拉入车窝", -- 2708
				urgent = false, -- 2711
				stepProgress = {current = 1, total = 4}, -- 2712
				waypoints = {{ -- 2713
					id = "xj_out_cart", -- 2714
					label = onDeck and "红布车柄" or "上层石阶", -- 2714
					category = onDeck and "interact" or "move", -- 2714
					worldX = onDeck and handleX or 510, -- 2715
					worldY = onDeck and 128 or 48, -- 2715
					depth = 0, -- 2715
					primary = true, -- 2715
					groundRingRadius = 30, -- 2716
					groundY = onDeck and 96 or 0, -- 2716
					depthAlignTolerance = 24, -- 2716
					promptYieldRadius = 60 -- 2716
				}} -- 2716
			} -- 2716
		end -- 2716
		if px < XIAOMAN_WORLD.outsideArchX1 then -- 2716
			local onDeck = p.player.y > p.room.arch.y + 22 -- 2721
			return { -- 2722
				actorRole = "xiaoman", -- 2723
				cue = "行", -- 2724
				headline = onDeck and "车轮已落窝 —— 走回左侧石阶下地，穿过低拱" or "拱下铁栓已抬起 —— 按住 [Ctrl] 蹲下穿过低拱", -- 2725
				urgent = false, -- 2726
				stepProgress = {current = 1, total = 4}, -- 2727
				waypoints = {{ -- 2728
					id = "xj_out_arch", -- 2729
					label = onDeck and "下层石阶" or "城外低拱", -- 2729
					category = "move", -- 2729
					worldX = onDeck and 500 or (XIAOMAN_WORLD.outsideArchX0 + XIAOMAN_WORLD.outsideArchX1) * 0.5, -- 2730
					worldY = onDeck and 36 or 34, -- 2731
					depth = 0, -- 2731
					primary = true, -- 2731
					groundRingRadius = 30, -- 2732
					groundY = 0, -- 2732
					depthAlignTolerance = 24, -- 2732
					promptYieldRadius = 56 -- 2732
				}} -- 2732
			} -- 2732
		end -- 2732
		return { -- 2736
			actorRole = "xiaoman", -- 2737
			cue = "行", -- 2738
			headline = "沿墙根双阶与城郊荒道向东走，穿过残门进废弃空村", -- 2739
			urgent = false, -- 2740
			stepProgress = {current = 1, total = 4}, -- 2741
			waypoints = {{ -- 2742
				id = "xj_out_village", -- 2743
				label = "荒村残门", -- 2743
				category = "move", -- 2743
				worldX = XIAOMAN_WORLD.villageStartX, -- 2744
				worldY = 64, -- 2744
				depth = 0, -- 2744
				primary = true, -- 2744
				groundRingRadius = 34, -- 2745
				groundY = 0, -- 2745
				depthAlignTolerance = 0, -- 2745
				promptYieldRadius = 68 -- 2745
			}} -- 2745
		} -- 2745
	end -- 2745
	return emptyGuide(p) -- 2750
end -- 298
return ____exports -- 298