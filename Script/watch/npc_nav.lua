-- [ts]: npc_nav.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArraySort = ____lualib.__TS__ArraySort -- 1
local ____exports = {} -- 1
local ____depth = require("Script.watch.depth") -- 13
local overlapsDepth = ____depth.overlapsDepth -- 13
function ____exports.createNavState() -- 121
	return { -- 122
		bypassDepth = nil, -- 123
		bypassSide = 0, -- 124
		bypassClearMinX = nil, -- 125
		bypassClearMaxX = nil, -- 126
		flankDirX = 0, -- 127
		stuckTicks = 0, -- 128
		blockedHold = false -- 129
	} -- 129
end -- 121
function ____exports.resetNavState(s) -- 133
	if s == nil then -- 133
		return -- 135
	end -- 135
	s.bypassDepth = nil -- 137
	s.bypassSide = 0 -- 138
	s.bypassClearMinX = nil -- 139
	s.bypassClearMaxX = nil -- 140
	s.flankDirX = 0 -- 141
	s.stuckTicks = 0 -- 142
	s.blockedHold = false -- 143
end -- 133
local function clamp(v, lo, hi) -- 146
	return v <= lo and lo or (v >= hi and hi or v) -- 147
end -- 146
local function isBlockingBox(b, y, h, ignoreBox) -- 150
	if b == ignoreBox or b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 150
		return false -- 152
	end -- 152
	if y + h <= b.y0 + 0.001 or y >= b.y1 - 0.001 then -- 152
		return false -- 155
	end -- 155
	return true -- 157
end -- 150
local function roadBounds(road, inset) -- 160
	local lo = road.min + inset -- 161
	local hi = road.max - inset -- 162
	if lo > hi then -- 162
		local mid = (road.min + road.max) * 0.5 -- 164
		return {min = mid, max = mid} -- 165
	end -- 165
	return {min = lo, max = hi} -- 167
end -- 160
local function forEachActiveBox(world, y, h, ignoreBox, cb) -- 170
	local i = 0 -- 177
	do -- 177
		i = 0 -- 178
		while i < #world.boxes do -- 178
			local b = world.boxes[i + 1] -- 179
			if isBlockingBox(b, y, h, ignoreBox) then -- 179
				cb(b) -- 181
			end -- 181
			i = i + 1 -- 178
		end -- 178
	end -- 178
	if world.extraBoxes ~= nil then -- 178
		do -- 178
			i = 0 -- 185
			while i < #world.extraBoxes do -- 185
				local b = world.extraBoxes[i + 1] -- 186
				if isBlockingBox(b, y, h, ignoreBox) then -- 186
					cb(b) -- 188
				end -- 188
				i = i + 1 -- 185
			end -- 185
		end -- 185
	end -- 185
end -- 170
--- 受三轴实体碰撞约束的水平位移；支持已陷入障碍内部时向外侧脱困，绝不穿墙。
function ____exports.moveNpcX(world, x, y, depth, w, h, halfD, dx, ignoreBox) -- 195
	local halfW = w * 0.5 -- 206
	local minX = world.minX + halfW -- 207
	local maxX = world.maxX - halfW -- 208
	local nx = clamp(x + dx, minX, maxX) -- 209
	local blocker -- 210
	local function testBox(b) -- 212
		if not overlapsDepth(depth, b.depth, halfD) then -- 212
			return -- 214
		end -- 214
		if nx + halfW <= b.x0 or nx - halfW >= b.x1 then -- 214
			return -- 217
		end -- 217
		if x + halfW <= b.x0 + 0.5 then -- 217
			local clamped = math.max(minX, b.x0 - halfW) -- 220
			if clamped < nx then -- 220
				nx = clamped -- 222
			end -- 222
			blocker = b -- 224
		elseif x - halfW >= b.x1 - 0.5 then -- 224
			local clamped = math.min(maxX, b.x1 + halfW) -- 226
			if clamped > nx then -- 226
				nx = clamped -- 228
			end -- 228
			blocker = b -- 230
		else -- 230
			local canLeft = b.x0 - halfW >= world.minX -- 233
			local canRight = b.x1 + halfW <= world.maxX -- 234
			local preferLeft = canLeft and (not canRight or x < (b.x0 + b.x1) * 0.5) -- 235
			local movingOut = preferLeft and dx < 0 or not preferLeft and canRight and dx > 0 -- 236
			if not movingOut then -- 236
				nx = x -- 238
				blocker = b -- 239
			end -- 239
		end -- 239
	end -- 212
	forEachActiveBox( -- 244
		world, -- 244
		y, -- 244
		h, -- 244
		ignoreBox, -- 244
		testBox -- 244
	) -- 244
	local hitRoomEdge = dx > 0.05 and nx >= maxX - 0.01 and x + dx > maxX + 0.05 or dx < -0.05 and nx <= minX + 0.01 and x + dx < minX - 0.05 -- 245
	local blocked = (blocker ~= nil or hitRoomEdge) and math.abs(dx) > 0.01 and math.abs(nx - x) < math.max( -- 247
		0.25, -- 249
		math.abs(dx) * 0.45 -- 249
	) -- 249
	return {x = nx, blocked = blocked, blocker = blocker} -- 250
end -- 195
--- 受实体纵深占位约束的前后位移；杜绝敌兵或 NPC 沿纵深直接钻入箱体内部。
function ____exports.moveNpcDepth(world, x, y, depth, w, h, halfD, dz, roadInset, ignoreBox) -- 254
	if roadInset == nil then -- 254
		roadInset = 0 -- 263
	end -- 263
	local road = world.depth -- 266
	if road == nil or math.abs(dz) <= 0.000001 then -- 266
		return {depth = depth, blocked = false} -- 268
	end -- 268
	local bounds = roadBounds(road, roadInset) -- 270
	local nd = clamp(depth + dz, bounds.min, bounds.max) -- 271
	local halfW = w * 0.5 -- 272
	local blocker -- 273
	local function testBox(b) -- 275
		local fp = b.depth -- 276
		if fp == nil then -- 276
			return -- 278
		end -- 278
		if x + halfW <= b.x0 + 0.001 or x - halfW >= b.x1 - 0.001 then -- 278
			return -- 281
		end -- 281
		local front = fp.min - halfD -- 283
		local back = fp.max + halfD -- 284
		if depth <= front + 0.25 and nd > front then -- 284
			if front < nd then -- 284
				nd = math.max(bounds.min, front) -- 287
			end -- 287
			blocker = b -- 289
		elseif depth >= back - 0.25 and nd < back then -- 289
			if back > nd then -- 289
				nd = math.min(bounds.max, back) -- 292
			end -- 292
			blocker = b -- 294
		elseif depth > front + 0.25 and depth < back - 0.25 then -- 294
			local canFront = front >= bounds.min -- 297
			local canBack = back <= bounds.max -- 298
			local preferFront = canFront and (not canBack or depth < (fp.min + fp.max) * 0.5) -- 299
			local movingOut = preferFront and dz < 0 or not preferFront and canBack and dz > 0 -- 300
			if not movingOut then -- 300
				nd = depth -- 302
				blocker = b -- 303
			end -- 303
		end -- 303
	end -- 275
	forEachActiveBox( -- 308
		world, -- 308
		y, -- 308
		h, -- 308
		ignoreBox, -- 308
		testBox -- 308
	) -- 308
	local blocked = blocker ~= nil and math.abs(dz) > 0.01 and math.abs(nd - depth) < math.max( -- 309
		0.2, -- 311
		math.abs(dz) * 0.45 -- 311
	) -- 311
	return {depth = nd, blocked = blocked, blocker = blocker} -- 312
end -- 254
--- 检查指定纵深在水平区间 [probeMinX, probeMaxX] 内是否无高于 jumpableMaxH 的阻挡体。
function ____exports.isDepthClearInSpan(world, probeMinX, probeMaxX, y, h, halfD, testDepth, jumpableMaxH, ignoreBox) -- 316
	if jumpableMaxH == nil then -- 316
		jumpableMaxH = 0 -- 324
	end -- 324
	local blocked = false -- 327
	forEachActiveBox( -- 328
		world, -- 328
		y, -- 328
		h, -- 328
		ignoreBox, -- 328
		function(b) -- 328
			if blocked then -- 328
				return -- 330
			end -- 330
			if jumpableMaxH > 0 and b.y1 - y <= jumpableMaxH then -- 330
				return -- 333
			end -- 333
			if probeMaxX <= b.x0 or probeMinX >= b.x1 then -- 333
				return -- 336
			end -- 336
			if overlapsDepth(testDepth, b.depth, halfD) then -- 336
				blocked = true -- 339
			end -- 339
		end -- 328
	) -- 328
	return not blocked -- 342
end -- 316
--- 探测区间 [x0, x1] 之间是否存在横跨全路、无法绕行的封闭实心墙/闭门。
function ____exports.hasFullWidthBarrierBetween(world, x0, x1, y, h, halfD, roadInset, ignoreBox) -- 346
	if roadInset == nil then -- 346
		roadInset = 0 -- 353
	end -- 353
	local road = world.depth -- 356
	local minX = math.min(x0, x1) -- 357
	local maxX = math.max(x0, x1) -- 358
	if maxX - minX < 1 then -- 358
		return false -- 360
	end -- 360
	local bounds = road ~= nil and roadBounds(road, roadInset) or nil -- 362
	local sealed = false -- 363
	forEachActiveBox( -- 364
		world, -- 364
		y, -- 364
		h, -- 364
		ignoreBox, -- 364
		function(b) -- 364
			if sealed then -- 364
				return -- 366
			end -- 366
			if b.x1 <= minX or b.x0 >= maxX then -- 366
				return -- 369
			end -- 369
			if b.depth == nil or bounds == nil then -- 369
				sealed = true -- 372
				return -- 373
			end -- 373
			local fMin = b.depth.min - halfD -- 375
			local fMax = b.depth.max + halfD -- 376
			if fMin <= bounds.min + 0.5 and fMax >= bounds.max - 0.5 then -- 376
				sealed = true -- 378
			end -- 378
		end -- 364
	) -- 364
	return sealed -- 381
end -- 346
--- 综合探测 [probeMinX, probeMaxX] 内的全部阻挡体，求道路纵深上的合法净空区间，
-- 结合方向滞回（committedSide）选出代价最低的绕行车道。
function ____exports.planFreeDepth(world, probeMinX, probeMaxX, y, h, halfD, curDepth, preferredDepth, committedSide, roadInset, jumpableMaxH, ignoreBox) -- 388
	if roadInset == nil then -- 388
		roadInset = 0 -- 398
	end -- 398
	if jumpableMaxH == nil then -- 398
		jumpableMaxH = 0 -- 399
	end -- 399
	local relevant = {} -- 402
	local primaryBlocker -- 403
	local clearMinX = 1000000000 -- 404
	local clearMaxX = -1000000000 -- 405
	local hasFullDepth = false -- 406
	forEachActiveBox( -- 408
		world, -- 408
		y, -- 408
		h, -- 408
		ignoreBox, -- 408
		function(b) -- 408
			if jumpableMaxH > 0 and b.y1 - y <= jumpableMaxH then -- 408
				return -- 410
			end -- 410
			if probeMaxX <= b.x0 or probeMinX >= b.x1 then -- 410
				return -- 413
			end -- 413
			relevant[#relevant + 1] = b -- 415
			if b.depth == nil then -- 415
				hasFullDepth = true -- 417
			end -- 417
			if overlapsDepth(curDepth, b.depth, halfD) then -- 417
				if primaryBlocker == nil or b.y1 > primaryBlocker.y1 then -- 417
					primaryBlocker = b -- 421
				end -- 421
				if b.x0 < clearMinX then -- 421
					clearMinX = b.x0 -- 423
				end -- 423
				if b.x1 > clearMaxX then -- 423
					clearMaxX = b.x1 -- 424
				end -- 424
			end -- 424
		end -- 408
	) -- 408
	if primaryBlocker == nil then -- 408
		return { -- 429
			clear = true, -- 429
			hasBypass = false, -- 429
			bypassSide = 0, -- 429
			clearMinX = 0, -- 429
			clearMaxX = 0 -- 429
		} -- 429
	end -- 429
	local road = world.depth -- 432
	if road == nil or hasFullDepth then -- 432
		return { -- 434
			clear = false, -- 435
			hasBypass = false, -- 436
			bypassSide = 0, -- 437
			clearMinX = clearMinX, -- 438
			clearMaxX = clearMaxX, -- 439
			blocker = primaryBlocker -- 440
		} -- 440
	end -- 440
	local bounds = roadBounds(road, roadInset) -- 444
	local forbidden = {} -- 445
	local i = 0 -- 446
	do -- 446
		i = 0 -- 447
		while i < #relevant do -- 447
			do -- 447
				local fp = relevant[i + 1].depth -- 448
				if fp == nil then -- 448
					goto __continue65 -- 450
				end -- 450
				forbidden[#forbidden + 1] = {min = fp.min - halfD, max = fp.max + halfD} -- 452
			end -- 452
			::__continue65:: -- 452
			i = i + 1 -- 447
		end -- 447
	end -- 447
	__TS__ArraySort( -- 454
		forbidden, -- 454
		function(____, a, b) return a.min - b.min end -- 454
	) -- 454
	local merged = {} -- 456
	do -- 456
		i = 0 -- 457
		while i < #forbidden do -- 457
			local cur = forbidden[i + 1] -- 458
			if #merged == 0 or cur.min > merged[#merged].max then -- 458
				merged[#merged + 1] = {min = cur.min, max = cur.max} -- 460
			elseif cur.max > merged[#merged].max then -- 460
				merged[#merged].max = cur.max -- 462
			end -- 462
			i = i + 1 -- 457
		end -- 457
	end -- 457
	local free = {} -- 467
	local cursor = bounds.min -- 468
	do -- 468
		i = 0 -- 469
		while i < #merged do -- 469
			local fb = merged[i + 1] -- 470
			if fb.min > cursor + 0.5 then -- 470
				free[#free + 1] = { -- 472
					min = cursor, -- 472
					max = math.min(bounds.max, fb.min) -- 472
				} -- 472
			end -- 472
			if fb.max > cursor then -- 472
				cursor = fb.max -- 475
			end -- 475
			if cursor >= bounds.max then -- 475
				break -- 478
			end -- 478
			i = i + 1 -- 469
		end -- 469
	end -- 469
	if bounds.max > cursor + 0.5 then -- 469
		free[#free + 1] = {min = cursor, max = bounds.max} -- 482
	end -- 482
	if #free == 0 then -- 482
		return { -- 486
			clear = false, -- 487
			hasBypass = false, -- 488
			bypassSide = 0, -- 489
			clearMinX = clearMinX, -- 490
			clearMaxX = clearMaxX, -- 491
			blocker = primaryBlocker -- 492
		} -- 492
	end -- 492
	local blockerMid = primaryBlocker.depth ~= nil and (primaryBlocker.depth.min + primaryBlocker.depth.max) * 0.5 or curDepth -- 496
	local bestDepth = curDepth -- 500
	local bestSide = 0 -- 501
	local bestCost = 1000000000000 -- 502
	do -- 502
		i = 0 -- 503
		while i < #free do -- 503
			local seg = free[i + 1] -- 504
			local span = seg.max - seg.min -- 505
			local margin = math.min(8, span * 0.4) -- 506
			local loSafe = seg.min > bounds.min + 0.01 and seg.min + margin or seg.min -- 507
			local hiSafe = seg.max < bounds.max - 0.01 and seg.max - margin or seg.max -- 508
			local cand = loSafe <= hiSafe and clamp(preferredDepth, loSafe, hiSafe) or (seg.min + seg.max) * 0.5 -- 509
			local side = cand >= blockerMid and 1 or -1 -- 510
			local cost = math.abs(cand - curDepth) + math.abs(preferredDepth - cand) * 0.45 -- 511
			if committedSide ~= 0 and side == committedSide then -- 511
				cost = cost - 24 -- 513
			end -- 513
			if cost < bestCost then -- 513
				bestCost = cost -- 516
				bestDepth = cand -- 517
				bestSide = side -- 518
			end -- 518
			i = i + 1 -- 503
		end -- 503
	end -- 503
	return { -- 522
		clear = false, -- 523
		hasBypass = true, -- 524
		bypassDepth = bestDepth, -- 525
		bypassSide = bestSide, -- 526
		clearMinX = clearMinX, -- 527
		clearMaxX = clearMaxX, -- 528
		blocker = primaryBlocker -- 529
	} -- 529
end -- 388
--- 统一 2.5D NPC 单步移动与智能绕障入口。
-- 所有位移严格按 dt 积分并走双轴实体碰撞；遇局部障碍平滑切道绕过，遇全宽封路进入 blockedHold。
function ____exports.stepNpcNav25D(world, spec, state) -- 537
	local dt = spec.dt -- 538
	if dt <= 0 then -- 538
		return { -- 540
			x = spec.x, -- 541
			depth = spec.depth, -- 542
			vx = 0, -- 543
			depthSpeed = 0, -- 544
			movedDirX = 0, -- 545
			blockedX = false, -- 546
			blockedDepth = false, -- 547
			arrived = false, -- 548
			canJumpBlocker = false, -- 549
			blockedHold = state.blockedHold -- 550
		} -- 550
	end -- 550
	local halfW = spec.w * 0.5 -- 554
	local arriveX = spec.arriveX or 2 -- 555
	local arriveDepth = spec.arriveDepth or 2 -- 556
	local roadInset = spec.roadInset or 0 -- 557
	local jumpableMaxH = spec.jumpableMaxH or 0 -- 558
	local probeDist = spec.probeDist or 26 -- 559
	local stuckThreshold = spec.stuckThreshold or 18 -- 560
	local dx = spec.targetX - spec.x -- 562
	local dz = spec.targetDepth - spec.depth -- 563
	local wantDirX = math.abs(dx) > arriveX and (dx > 0 and 1 or -1) or 0 -- 564
	local wantMoveDepth = spec.lockDepth ~= true and math.abs(dz) > arriveDepth -- 565
	if state.bypassDepth ~= nil then -- 565
		local cleared = spec.lockDepth == true or wantDirX == 0 or wantDirX > 0 and state.bypassClearMaxX ~= nil and spec.x - halfW > state.bypassClearMaxX + 2 or wantDirX < 0 and state.bypassClearMinX ~= nil and spec.x + halfW < state.bypassClearMinX - 2 -- 569
		if cleared then -- 569
			state.bypassDepth = nil -- 574
			state.bypassClearMinX = nil -- 575
			state.bypassClearMaxX = nil -- 576
		end -- 576
	end -- 576
	local plan = { -- 580
		clear = true, -- 580
		hasBypass = false, -- 580
		bypassSide = 0, -- 580
		clearMinX = 0, -- 580
		clearMaxX = 0 -- 580
	} -- 580
	local probeMinX = spec.x - halfW -- 581
	local probeMaxX = spec.x + halfW -- 582
	if wantDirX ~= 0 then -- 582
		probeMinX = wantDirX > 0 and spec.x - halfW or spec.x - halfW - probeDist -- 584
		probeMaxX = wantDirX > 0 and spec.x + halfW + probeDist or spec.x + halfW -- 585
		plan = ____exports.planFreeDepth( -- 586
			world, -- 587
			probeMinX, -- 588
			probeMaxX, -- 589
			spec.y, -- 590
			spec.h, -- 591
			spec.halfD, -- 592
			spec.depth, -- 593
			spec.targetDepth, -- 594
			state.bypassSide, -- 595
			roadInset, -- 596
			jumpableMaxH, -- 597
			spec.ignoreBox -- 598
		) -- 598
	end -- 598
	local goalDepth = spec.lockDepth == true and spec.depth or spec.targetDepth -- 603
	if spec.lockDepth ~= true then -- 603
		if not plan.clear then -- 603
			if plan.hasBypass and plan.bypassDepth ~= nil then -- 603
				state.bypassDepth = plan.bypassDepth -- 607
				state.bypassSide = plan.bypassSide -- 608
				state.bypassClearMinX = plan.clearMinX -- 609
				state.bypassClearMaxX = plan.clearMaxX -- 610
				goalDepth = plan.bypassDepth -- 611
			else -- 611
				state.bypassDepth = nil -- 614
				state.bypassClearMinX = nil -- 615
				state.bypassClearMaxX = nil -- 616
				goalDepth = spec.depth -- 617
			end -- 617
		elseif state.bypassDepth ~= nil then -- 617
			if ____exports.isDepthClearInSpan( -- 617
				world, -- 621
				probeMinX, -- 621
				probeMaxX, -- 621
				spec.y, -- 621
				spec.h, -- 621
				spec.halfD, -- 621
				state.bypassDepth, -- 621
				jumpableMaxH, -- 621
				spec.ignoreBox -- 621
			) then -- 621
				goalDepth = state.bypassDepth -- 622
			else -- 622
				state.bypassDepth = nil -- 624
				goalDepth = spec.depth -- 625
			end -- 625
		elseif wantDirX ~= 0 then -- 625
			if not ____exports.isDepthClearInSpan( -- 625
				world, -- 629
				probeMinX, -- 629
				probeMaxX, -- 629
				spec.y, -- 629
				spec.h, -- 629
				spec.halfD, -- 629
				spec.targetDepth, -- 629
				jumpableMaxH, -- 629
				spec.ignoreBox -- 629
			) then -- 629
				goalDepth = spec.depth -- 630
			end -- 630
		end -- 630
	end -- 630
	local desiredStepX = 0 -- 636
	local desiredStepZ = 0 -- 637
	if wantDirX ~= 0 then -- 637
		local maxX = spec.moveSpeed * dt -- 639
		desiredStepX = clamp(dx, -maxX, maxX) -- 640
	end -- 640
	if spec.lockDepth ~= true and world.depth ~= nil then -- 640
		local dGoal = goalDepth - spec.depth -- 643
		if math.abs(dGoal) > 0.15 then -- 643
			local maxD = spec.depthSpeed * dt -- 645
			desiredStepZ = clamp(dGoal, -maxD, maxD) -- 646
		end -- 646
	end -- 646
	if spec.normalizeDiagonal == true and plan.clear and state.bypassDepth == nil and math.abs(desiredStepX) > 0.01 and math.abs(desiredStepZ) > 0.01 then -- 646
		local maxStep = math.max(spec.moveSpeed, spec.depthSpeed) * dt -- 651
		local mag = math.sqrt(desiredStepX * desiredStepX + desiredStepZ * desiredStepZ) -- 652
		if mag > maxStep and mag > 0.000001 then -- 652
			local scale = maxStep / mag -- 654
			desiredStepX = desiredStepX * scale -- 655
			desiredStepZ = desiredStepZ * scale -- 656
		end -- 656
	end -- 656
	local curDepth = spec.depth -- 661
	local blockedDepth = false -- 662
	local blockerDepth -- 663
	if math.abs(desiredStepZ) > 0.000001 then -- 663
		local resD = ____exports.moveNpcDepth( -- 665
			world, -- 666
			spec.x, -- 667
			spec.y, -- 668
			spec.depth, -- 669
			spec.w, -- 670
			spec.h, -- 671
			spec.halfD, -- 672
			desiredStepZ, -- 673
			roadInset, -- 674
			spec.ignoreBox -- 675
		) -- 675
		curDepth = resD.depth -- 677
		blockedDepth = resD.blocked -- 678
		blockerDepth = resD.blocker -- 679
	end -- 679
	local curX = spec.x -- 683
	local blockedX = false -- 684
	local blockerX -- 685
	if wantDirX ~= 0 then -- 685
		state.flankDirX = 0 -- 688
		local resX = ____exports.moveNpcX( -- 689
			world, -- 690
			spec.x, -- 691
			spec.y, -- 692
			curDepth, -- 693
			spec.w, -- 694
			spec.h, -- 695
			spec.halfD, -- 696
			desiredStepX, -- 697
			spec.ignoreBox -- 698
		) -- 698
		curX = resX.x -- 700
		blockedX = resX.blocked -- 701
		blockerX = resX.blocker -- 702
	elseif blockedDepth and blockerDepth ~= nil and wantMoveDepth and (jumpableMaxH <= 0 or blockerDepth.y1 - spec.y > jumpableMaxH) then -- 702
		local leftExit = blockerDepth.x0 - halfW - 4 -- 705
		local rightExit = blockerDepth.x1 + halfW + 4 -- 706
		local canLeft = leftExit >= world.minX + halfW -- 707
		local canRight = rightExit <= world.maxX - halfW -- 708
		local flankDir = state.flankDirX -- 709
		if flankDir == 0 or flankDir < 0 and not canLeft or flankDir > 0 and not canRight then -- 709
			if canLeft and canRight then -- 709
				flankDir = math.abs(spec.x - leftExit) <= math.abs(rightExit - spec.x) and -1 or 1 -- 712
			elseif canLeft then -- 712
				flankDir = -1 -- 714
			elseif canRight then -- 714
				flankDir = 1 -- 716
			else -- 716
				flankDir = 0 -- 718
			end -- 718
			state.flankDirX = flankDir -- 720
		end -- 720
		if flankDir ~= 0 then -- 720
			local resFlank = ____exports.moveNpcX( -- 723
				world, -- 724
				spec.x, -- 725
				spec.y, -- 726
				curDepth, -- 727
				spec.w, -- 728
				spec.h, -- 729
				spec.halfD, -- 730
				flankDir * spec.moveSpeed * dt, -- 731
				spec.ignoreBox -- 732
			) -- 732
			curX = resFlank.x -- 734
			if resFlank.blocked then -- 734
				state.flankDirX = -flankDir -- 736
			end -- 736
		end -- 736
	else -- 736
		state.flankDirX = 0 -- 740
	end -- 740
	local moveDx = curX - spec.x -- 743
	local moveDz = curDepth - spec.depth -- 744
	local movedDist = math.sqrt(moveDx * moveDx + moveDz * moveDz) -- 745
	local vx = moveDx / dt -- 746
	local depthSpeed = moveDz / dt -- 747
	local movedDirX = math.abs(moveDx) > 0.05 and (moveDx > 0 and 1 or -1) or 0 -- 748
	local wantMove = wantDirX ~= 0 or wantMoveDepth -- 751
	local allBlockedAhead = wantDirX ~= 0 and not plan.clear and not plan.hasBypass and blockedX -- 752
	if wantMove and movedDist < 0.15 then -- 752
		state.stuckTicks = state.stuckTicks + 1 -- 754
		if state.stuckTicks == stuckThreshold and state.bypassSide ~= 0 then -- 754
			state.bypassSide = -state.bypassSide -- 757
			state.bypassDepth = nil -- 758
		end -- 758
	elseif movedDist >= 0.25 or not wantMove then -- 758
		state.stuckTicks = 0 -- 761
	end -- 761
	state.blockedHold = allBlockedAhead or wantMove and state.stuckTicks >= stuckThreshold -- 763
	local canJumpBlocker = spec.allowJumpBlocked == true and jumpableMaxH > 0 and blockedX and blockerX ~= nil and blockerX.y1 - spec.y <= jumpableMaxH and state.bypassDepth == nil -- 765
	local remX = math.abs(spec.targetX - curX) -- 772
	local remD = spec.lockDepth == true and 0 or math.abs(spec.targetDepth - curDepth) -- 773
	local arrived = remX <= arriveX and remD <= arriveDepth -- 774
	return { -- 776
		x = curX, -- 777
		depth = curDepth, -- 778
		vx = vx, -- 779
		depthSpeed = depthSpeed, -- 780
		movedDirX = movedDirX, -- 781
		blockedX = blockedX, -- 782
		blockedDepth = blockedDepth, -- 783
		blockerX = blockerX, -- 784
		blockerDepth = blockerDepth, -- 785
		arrived = arrived, -- 786
		canJumpBlocker = canJumpBlocker, -- 787
		blockedHold = state.blockedHold -- 788
	} -- 788
end -- 537
--- 将同伴跟随目标点投影到安全空位：避免玩家背靠障碍站定时，同伴目标落在箱体内部引发反复绕圈或原地连跳。
function ____exports.projectSafeTarget(world, targetX, targetDepth, anchorX, anchorDepth, y, w, h, halfD, roadInset) -- 795
	if roadInset == nil then -- 795
		roadInset = 0 -- 805
	end -- 805
	local halfW = w * 0.5 -- 807
	local minX = world.minX + halfW -- 808
	local maxX = world.maxX - halfW -- 809
	local tx = clamp(targetX, minX, maxX) -- 810
	local td = targetDepth -- 811
	if world.depth ~= nil then -- 811
		local b = roadBounds(world.depth, roadInset) -- 813
		td = clamp(td, b.min, b.max) -- 814
	end -- 814
	local hit -- 817
	forEachActiveBox( -- 818
		world, -- 818
		y, -- 818
		h, -- 818
		nil, -- 818
		function(b) -- 818
			if hit ~= nil then -- 818
				return -- 820
			end -- 820
			if tx + halfW <= b.x0 or tx - halfW >= b.x1 then -- 820
				return -- 823
			end -- 823
			if not overlapsDepth(td, b.depth, halfD) then -- 823
				return -- 826
			end -- 826
			hit = b -- 828
		end -- 818
	) -- 818
	if hit == nil then -- 818
		return {x = tx, depth = td} -- 832
	end -- 832
	local nearLeft = math.abs(anchorX - hit.x0) <= math.abs(anchorX - hit.x1) -- 836
	local edgeX = nearLeft and clamp(hit.x0 - halfW - 2, minX, maxX) or clamp(hit.x1 + halfW + 2, minX, maxX) -- 837
	if math.abs(edgeX - anchorX) >= 16 then -- 837
		return {x = edgeX, depth = anchorDepth} -- 839
	end -- 839
	return { -- 841
		x = clamp(anchorX, minX, maxX), -- 841
		depth = anchorDepth -- 841
	} -- 841
end -- 795
--- 在三维道路上为小满搜寻最近的掩体避险位（位于威胁背侧、贴紧一人高掩体且纵深落在掩体覆盖内）。
function ____exports.findCoverShelterPoint(world, fromX, fromDepth, threatX, halfW, halfD, actorH, maxSearchDist) -- 847
	if maxSearchDist == nil then -- 847
		maxSearchDist = 360 -- 855
	end -- 855
	local road = world.depth -- 857
	local minX = world.minX + halfW + 4 -- 858
	local maxX = world.maxX - halfW - 4 -- 859
	local best -- 860
	local bestCost = 1000000000 -- 861
	local i = 0 -- 862
	do -- 862
		i = 0 -- 863
		while i < #world.boxes do -- 863
			do -- 863
				local b = world.boxes[i + 1] -- 864
				if b.passable == true or b.broken == true or b.hidden == true or b.soft == true then -- 864
					goto __continue126 -- 866
				end -- 866
				local bh = b.y1 - b.y0 -- 868
				if b.y0 > 8 or bh < 34 or bh > 120 then -- 868
					goto __continue126 -- 870
				end -- 870
				local cx = (b.x0 + b.x1) * 0.5 -- 872
				if math.abs(cx - fromX) > maxSearchDist then -- 872
					goto __continue126 -- 874
				end -- 874
				local safeSide = threatX >= cx and -1 or 1 -- 876
				local candX = safeSide < 0 and b.x0 - halfW - 6 or b.x1 + halfW + 6 -- 877
				if candX < minX or candX > maxX then -- 877
					goto __continue126 -- 879
				end -- 879
				local candDepth = fromDepth -- 881
				if b.depth ~= nil then -- 881
					local lo = b.depth.min + 6 -- 883
					local hi = b.depth.max - 6 -- 884
					candDepth = lo <= hi and clamp(fromDepth, lo, hi) or (b.depth.min + b.depth.max) * 0.5 -- 885
				end -- 885
				if road ~= nil then -- 885
					candDepth = clamp(candDepth, road.min + halfD, road.max - halfD) -- 888
				end -- 888
				if not ____exports.isDepthClearInSpan( -- 888
					world, -- 890
					candX - halfW, -- 890
					candX + halfW, -- 890
					0, -- 890
					actorH, -- 890
					halfD, -- 890
					candDepth -- 890
				) then -- 890
					goto __continue126 -- 891
				end -- 891
				local cost = math.abs(candX - fromX) + math.abs(candDepth - fromDepth) * 0.7 -- 893
				if cost < bestCost then -- 893
					bestCost = cost -- 895
					best = {x = candX, depth = candDepth} -- 896
				end -- 896
			end -- 896
			::__continue126:: -- 896
			i = i + 1 -- 863
		end -- 863
	end -- 863
	return best -- 899
end -- 847
--- 为 3D 火器手挑选合法的纵深错位/探身点，保证不嵌入障碍、不越出道路边界。
function ____exports.findTacticalStrafeDepth(world, x, y, curDepth, targetDepth, w, h, halfD, preferredOffset) -- 905
	if preferredOffset == nil then -- 905
		preferredOffset = 0 -- 914
	end -- 914
	local road = world.depth -- 916
	if road == nil then -- 916
		return curDepth -- 918
	end -- 918
	local bounds = roadBounds(road, halfD + 4) -- 920
	local halfW = w * 0.5 -- 921
	local candidates = { -- 922
		clamp(targetDepth + preferredOffset, bounds.min, bounds.max), -- 923
		clamp(targetDepth - preferredOffset, bounds.min, bounds.max), -- 924
		clamp(targetDepth, bounds.min, bounds.max), -- 925
		clamp(curDepth + 44, bounds.min, bounds.max), -- 926
		clamp(curDepth - 44, bounds.min, bounds.max) -- 927
	} -- 927
	local i = 0 -- 929
	do -- 929
		i = 0 -- 930
		while i < #candidates do -- 930
			local cand = candidates[i + 1] -- 931
			if ____exports.isDepthClearInSpan( -- 931
				world, -- 932
				x - halfW, -- 932
				x + halfW, -- 932
				y, -- 932
				h, -- 932
				halfD, -- 932
				cand -- 932
			) then -- 932
				return cand -- 933
			end -- 933
			i = i + 1 -- 930
		end -- 930
	end -- 930
	return curDepth -- 936
end -- 905
return ____exports -- 905