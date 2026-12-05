-- [ts]: contract.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local __TS__ArrayIsArray = ____lualib.__TS__ArrayIsArray -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local ____exports = {} -- 1
local cloneRecordNum -- 352
local ____play = require("Script.watch.play") -- 20
local GATE_COUNT_END = ____play.GATE_COUNT_END -- 20
local gateCountAtTick = ____play.gateCountAtTick -- 20
function cloneRecordNum(src) -- 352
	local out = {} -- 353
	for k in pairs(src) do -- 354
		out[k] = src[k] -- 355
	end -- 355
	return out -- 357
end -- 357
local GATE_REUNION_HOLD_SECONDS = 0.6 -- 196
local DEFAULT_RELOAD_DURATION = 4 -- 197
local DEFAULT_SLOW_TIME_SCALE = 0.25 -- 198
local MAX_INTENT_LOG = 64 -- 199
local BASE_CRAFT_TICKS = 45 -- 200
local BASE_INVULN_HIT_TICKS = 42 -- 201
local ESCORT_STAGE_SPECS = { -- 203
	{key = "escort1", label = "巷路", isBench = false, isFinal = false}, -- 204
	{key = "escort2", label = "粮棚", isBench = false, isFinal = false}, -- 205
	{key = "escort3", label = "工台", isBench = true, isFinal = false}, -- 206
	{key = "escort4", label = "山道", isBench = false, isFinal = false}, -- 207
	{key = "escort5", label = "塔前", isBench = false, isFinal = true} -- 208
} -- 208
local CAMPAIGN_STAGE_SPECS = { -- 211
	{key = "s1-crossroad", label = "十字街", isBench = false, isFinal = false}, -- 212
	{key = "s2-drygoods", label = "布行", isBench = false, isFinal = false}, -- 213
	{key = "s3-archway", label = "牌楼", isBench = false, isFinal = false}, -- 214
	{key = "c1-yard", label = "候检院", isBench = false, isFinal = false}, -- 215
	{key = "c2-granary", label = "军粮棚", isBench = false, isFinal = true} -- 216
} -- 216
local function computeDerivedReloadTicks(ranks, supplies) -- 219
	local base = (supplies.quickbelt or 0) > 0 and 36 or 54 -- 220
	return base -- 221
end -- 219
local function computeDerivedInvulnTicks(ranks) -- 224
	return BASE_INVULN_HIT_TICKS + 15 * (ranks.guard or 0) -- 225
end -- 224
local function computeDerivedCraftTicks(ranks) -- 228
	return math.max(6, BASE_CRAFT_TICKS - 6 * (ranks.salvage or 0)) -- 229
end -- 228
local function buildStageNodes(specs, currentRoomKey, clearedMap) -- 232
	local curIdx = -1 -- 237
	local i = 0 -- 238
	do -- 238
		i = 0 -- 239
		while i < #specs do -- 239
			if specs[i + 1].key == currentRoomKey then -- 240
				curIdx = i -- 241
				break -- 242
			end -- 242
			i = i + 1 -- 239
		end -- 239
	end -- 239
	local out = {} -- 245
	do -- 245
		i = 0 -- 246
		while i < #specs do -- 246
			local sp = specs[i + 1] -- 247
			local byMap = clearedMap ~= nil and clearedMap[sp.key] == true -- 248
			local cleared = byMap or curIdx >= 0 and i < curIdx -- 249
			out[#out + 1] = { -- 250
				key = sp.key, -- 251
				label = sp.label, -- 252
				isBench = sp.isBench, -- 253
				isFinal = sp.isFinal, -- 254
				cleared = cleared, -- 255
				current = sp.key == currentRoomKey -- 256
			} -- 256
			i = i + 1 -- 246
		end -- 246
	end -- 246
	return out -- 259
end -- 232
local function createEmptyRoguelike() -- 262
	return { -- 263
		active = false, -- 264
		showRouteTrack = false, -- 265
		seed = 0, -- 266
		ticks = 0, -- 267
		routeTag = "", -- 268
		roomKey = "", -- 269
		offers = {}, -- 270
		ranks = {vitality = 0, reload = 0, guard = 0, craft = 0}, -- 271
		totalRanks = 0, -- 272
		hp = 3, -- 273
		maxHp = 3, -- 274
		reloadTicksNow = 54, -- 275
		invulnTicksNow = BASE_INVULN_HIT_TICKS, -- 276
		craftTicksNow = BASE_CRAFT_TICKS, -- 277
		activeReloadTicks = 0, -- 278
		activeInvulnTicks = 0, -- 279
		activeCraftTicks = 0, -- 280
		equippedWeapon = "standard_gun", -- 281
		supplies = {}, -- 282
		stages = {}, -- 283
		talentLabelHints = {} -- 284
	} -- 284
end -- 262
local function cloneRoguelike(src) -- 288
	local stages = {} -- 289
	local i = 0 -- 290
	do -- 290
		i = 0 -- 291
		while i < #src.stages do -- 291
			local s = src.stages[i + 1] -- 292
			stages[#stages + 1] = { -- 293
				key = s.key, -- 294
				label = s.label, -- 295
				isBench = s.isBench, -- 296
				isFinal = s.isFinal, -- 297
				cleared = s.cleared, -- 298
				current = s.current -- 299
			} -- 299
			i = i + 1 -- 291
		end -- 291
	end -- 291
	local hints = {} -- 302
	for k in pairs(src.talentLabelHints) do -- 303
		hints[k] = src.talentLabelHints[k] -- 304
	end -- 304
	return { -- 306
		active = src.active, -- 307
		showRouteTrack = src.showRouteTrack, -- 308
		seed = src.seed, -- 309
		ticks = src.ticks, -- 310
		routeTag = src.routeTag, -- 311
		roomKey = src.roomKey, -- 312
		offers = __TS__ArraySlice(src.offers), -- 313
		ranks = cloneRecordNum(src.ranks), -- 314
		totalRanks = src.totalRanks, -- 315
		hp = src.hp, -- 316
		maxHp = src.maxHp, -- 317
		reloadTicksNow = src.reloadTicksNow, -- 318
		invulnTicksNow = src.invulnTicksNow, -- 319
		craftTicksNow = src.craftTicksNow, -- 320
		activeReloadTicks = src.activeReloadTicks, -- 321
		activeInvulnTicks = src.activeInvulnTicks, -- 322
		activeCraftTicks = src.activeCraftTicks, -- 323
		equippedWeapon = src.equippedWeapon, -- 324
		supplies = cloneRecordNum(src.supplies), -- 325
		stages = stages, -- 326
		talentLabelHints = hints -- 327
	} -- 327
end -- 288
local function defaultRecipes() -- 331
	return {{ -- 332
		id = "guide_lantern_gun", -- 334
		name = "引路灯铳", -- 335
		desc = "以两枚木纹筹改制，增强灯纹照亮范围与余明", -- 336
		enhancedEffect = "light", -- 337
		cost = {wood_tally = 2}, -- 338
		crafted = false -- 339
	}, { -- 341
		id = "echo_gun", -- 342
		name = "回声铳", -- 343
		desc = "以一枚木纹筹与一枚铃纹筹改制，增强铃纹回声诱导", -- 344
		enhancedEffect = "echo", -- 345
		cost = {wood_tally = 1, bell_tally = 1}, -- 346
		crafted = false -- 347
	}} -- 347
end -- 331
local function cloneRecipes(list) -- 360
	local out = {} -- 361
	local i = 0 -- 362
	do -- 362
		i = 0 -- 363
		while i < #list do -- 363
			local r = list[i + 1] -- 364
			out[#out + 1] = { -- 365
				id = r.id, -- 366
				name = r.name, -- 367
				desc = r.desc, -- 368
				enhancedEffect = r.enhancedEffect, -- 369
				cost = cloneRecordNum(r.cost), -- 370
				crafted = r.crafted -- 371
			} -- 371
			i = i + 1 -- 363
		end -- 363
	end -- 363
	return out -- 374
end -- 360
local function createEmptyGateReunion() -- 377
	return { -- 378
		active = false, -- 379
		knockHeard = false, -- 380
		holdProgress = 0, -- 381
		holding = false, -- 382
		completed = false, -- 383
		releasedAbortCount = 0 -- 384
	} -- 384
end -- 377
local function createEmptyBackCarry() -- 388
	return {active = false, handInHand = false, mounting = false, atBench = false} -- 389
end -- 388
local function createEmptyReloadSession() -- 397
	return { -- 398
		active = false, -- 399
		firstTime = true, -- 400
		elapsed = 0, -- 401
		duration = DEFAULT_RELOAD_DURATION, -- 402
		path = {}, -- 403
		previewEffect = "normal", -- 404
		nextEffect = "normal", -- 405
		invalidFlash = 0 -- 406
	} -- 406
end -- 397
local function createEmptyCraftBench() -- 410
	return { -- 411
		active = false, -- 412
		firstCraftDone = false, -- 413
		justCraftedTimer = 0, -- 414
		inventory = {}, -- 415
		recipes = defaultRecipes(), -- 416
		equippedWeapon = "standard_gun" -- 417
	} -- 417
end -- 410
local function createEmptyArchive() -- 421
	return { -- 422
		childCleared = false, -- 423
		soldierCleared = false, -- 424
		artifactOwned = false, -- 425
		museumPhase = "locked", -- 426
		museumSeen = false -- 427
	} -- 427
end -- 421
local function createInitialRehearsalState(tag) -- 431
	local bench = createEmptyCraftBench() -- 432
	bench.inventory = {wood_tally = 2, bell_tally = 1} -- 433
	return { -- 434
		tag = tag, -- 435
		storyRoute = "undecided", -- 436
		countTickOverride = nil, -- 437
		countDurationOverride = nil, -- 438
		timeScaleOverride = nil, -- 439
		gateReunion = createEmptyGateReunion(), -- 440
		gateHoldArmed = true, -- 441
		gatePrevInteractHeld = false, -- 442
		backCarry = createEmptyBackCarry(), -- 443
		reloadSession = createEmptyReloadSession(), -- 444
		craftBench = bench, -- 445
		archive = createEmptyArchive(), -- 446
		roguelike = createEmptyRoguelike(), -- 447
		handledCraftRequestIds = {} -- 448
	} -- 448
end -- 431
local function asRecord(value) -- 452
	if value ~= nil and type(value) == "table" then -- 453
		return value -- 454
	end -- 454
	return nil -- 456
end -- 452
local function readNum(rec, key) -- 459
	if rec == nil then -- 460
		return nil -- 461
	end -- 461
	local v = rec[key] -- 463
	return type(v) == "number" and v or nil -- 464
end -- 459
local function readBool(rec, key) -- 467
	if rec == nil then -- 468
		return nil -- 469
	end -- 469
	local v = rec[key] -- 471
	local ____temp_0 -- 472
	if type(v) == "boolean" then -- 472
		____temp_0 = v -- 472
	else -- 472
		____temp_0 = nil -- 472
	end -- 472
	return ____temp_0 -- 472
end -- 467
local function readStr(rec, key) -- 475
	if rec == nil then -- 476
		return nil -- 477
	end -- 477
	local v = rec[key] -- 479
	return type(v) == "string" and v or nil -- 480
end -- 475
local function readNumArray(rec, key) -- 483
	if rec == nil then -- 484
		return nil -- 485
	end -- 485
	local v = rec[key] -- 487
	if not __TS__ArrayIsArray(v) then -- 488
		return nil -- 489
	end -- 489
	local out = {} -- 491
	local i = 0 -- 492
	do -- 492
		i = 0 -- 493
		while i < #v do -- 493
			if type(v[i + 1]) == "number" then -- 494
				out[#out + 1] = v[i + 1] -- 495
			end -- 495
			i = i + 1 -- 493
		end -- 493
	end -- 493
	return out -- 498
end -- 483
local function readNumMap(rec, key) -- 501
	if rec == nil then -- 502
		return nil -- 503
	end -- 503
	local obj = asRecord(rec[key]) -- 505
	if obj == nil then -- 506
		return nil -- 507
	end -- 507
	local out = {} -- 509
	for k in pairs(obj) do -- 510
		local val = obj[k] -- 511
		if type(val) == "number" then -- 512
			out[k] = val -- 513
		end -- 513
	end -- 513
	return out -- 516
end -- 501
local function parseStoryRoute(v) -- 519
	if v == "child" or v == "soldier" then -- 520
		return v -- 521
	end -- 521
	return "undecided" -- 523
end -- 519
local function parseReloadEffect(v) -- 526
	if v == "push" or v == "knockback" then -- 527
		return "knockback" -- 528
	end -- 528
	if v == "echo" or v == "light" then -- 530
		return v -- 531
	end -- 531
	return "normal" -- 533
end -- 526
local function parseMuseumPhase(v) -- 536
	if v == "well_open" or v == "well_reflect" or v == "hall_walk" or v == "lamp_turn" or v == "return_cabinet" or v == "done" then -- 538
		return v -- 545
	end -- 545
	return "locked" -- 547
end -- 536
--- 根据 3×3 路径点集合推导效果（对齐后端 reload.ts 布局）：
-- - 0 = 左下起点，8 = 右上枪机复位终点；
-- - 4 = 中心铃纹（echo，优先），2 = 右下灯纹（light），其余有效路径 = 推退（knockback）。
local function deriveReloadEffectFromPath(path) -- 555
	if #path < 2 then -- 556
		return "normal" -- 557
	end -- 557
	local hasBell = false -- 559
	local hasLamp = false -- 560
	local i = 0 -- 561
	do -- 561
		i = 0 -- 562
		while i < #path do -- 562
			if path[i + 1] == 4 then -- 563
				hasBell = true -- 564
			elseif path[i + 1] == 2 then -- 565
				hasLamp = true -- 566
			end -- 566
			i = i + 1 -- 562
		end -- 562
	end -- 562
	if hasBell then -- 569
		return "echo" -- 570
	end -- 570
	if hasLamp then -- 572
		return "light" -- 573
	end -- 573
	return "knockback" -- 575
end -- 555
local function deriveVisualMode(roomKey, phase, storyRoute, museumPhase, countProgress, reunionCompleted) -- 578
	if roomKey == "museum" or museumPhase == "well_reflect" or museumPhase == "hall_walk" or museumPhase == "lamp_turn" or museumPhase == "return_cabinet" then -- 587
		return "museum" -- 593
	end -- 593
	if roomKey == "gate" or roomKey == "city_night" and (string.find(phase, "gate-", nil, true) or 0) - 1 == 0 then -- 595
		if phase == "gate-hand" then -- 596
			return "pixel" -- 597
		end -- 597
		if phase == "gate-wait" then -- 599
			return reunionCompleted and "pixel" or "lowpoly" -- 600
		end -- 600
		if phase == "gate-count" then -- 602
			if storyRoute == "soldier" and reunionCompleted then -- 603
				return "pixel" -- 604
			end -- 604
			if countProgress <= 0 then -- 606
				return "pixel" -- 607
			end -- 607
			if countProgress >= 1 then -- 609
				return "lowpoly" -- 610
			end -- 610
			return "transition" -- 612
		end -- 612
		if phase == "gate-walk" then -- 614
			return storyRoute == "soldier" and "pixel" or (storyRoute == "child" and "lowpoly" or "pixel") -- 615
		end -- 615
		return "pixel" -- 617
	end -- 617
	if roomKey == "gatepath" or roomKey == "north_road" or roomKey == "escort1" or roomKey == "escort2" or roomKey == "escort3" or roomKey == "escort4" or roomKey == "escort5" then -- 619
		return "pixel" -- 621
	end -- 621
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" then -- 623
		if storyRoute == "child" then -- 624
			return "lowpoly" -- 625
		end -- 625
		return "pixel" -- 627
	end -- 627
	return "pixel" -- 629
end -- 578
____exports.DualRouteContract = __TS__Class() -- 632
local DualRouteContract = ____exports.DualRouteContract -- 632
DualRouteContract.name = "DualRouteContract" -- 632
function DualRouteContract.prototype.____constructor(self, canPickTalent) -- 647
	self.canPickTalent = canPickTalent -- 647
	self.source = "live" -- 633
	self.assistHintsEnabled = true -- 636
	self.livePendingCraftRequests = {} -- 638
	self.liveReleasedAbortCount = 0 -- 640
	self.liveReloadInvalidFlash = 0 -- 641
	self.liveFocusTimeScale = 1 -- 642
	self.liveArchiveCache = createEmptyArchive() -- 643
	self.intentLog = {} -- 644
end -- 647
function DualRouteContract.prototype.getDataSource(self) -- 650
	return self.source -- 651
end -- 650
function DualRouteContract.prototype.isRehearsal(self) -- 655
	return self.source == "rehearsal" and self.rehearsal ~= nil -- 656
end -- 655
function DualRouteContract.prototype.enterRehearsal(self, tag) -- 660
	if tag == nil then -- 660
		tag = "rehearsal" -- 660
	end -- 660
	self.source = "rehearsal" -- 661
	if self.rehearsal == nil then -- 662
		self.rehearsal = createInitialRehearsalState(tag) -- 663
	else -- 663
		self.rehearsal.tag = tag -- 665
	end -- 665
end -- 660
function DualRouteContract.prototype.exitRehearsal(self) -- 670
	self.source = "live" -- 671
	self.rehearsal = nil -- 672
	self.liveFocusTimeScale = 1 -- 673
end -- 670
function DualRouteContract.prototype.setFocusTimeScale(self, scale) -- 677
	self.liveFocusTimeScale = math.max( -- 678
		0.2, -- 678
		math.min(1, scale) -- 678
	) -- 678
end -- 677
function DualRouteContract.prototype.getFocusTimeScale(self) -- 681
	return self.liveFocusTimeScale -- 682
end -- 681
function DualRouteContract.prototype.ensureRehearsal(self, tag) -- 685
	if tag == nil then -- 685
		tag = "mock" -- 685
	end -- 685
	if self.source ~= "rehearsal" or self.rehearsal == nil then -- 686
		self:enterRehearsal(tag) -- 687
	end -- 687
	return self.rehearsal -- 689
end -- 685
function DualRouteContract.prototype.isAssistHintsEnabled(self) -- 692
	return self.assistHintsEnabled -- 693
end -- 692
function DualRouteContract.prototype.setAssistHintsEnabled(self, enabled) -- 696
	self.assistHintsEnabled = enabled -- 697
end -- 696
function DualRouteContract.prototype.toggleAssistHints(self) -- 700
	self.assistHintsEnabled = not self.assistHintsEnabled -- 701
	return self.assistHintsEnabled -- 702
end -- 700
function DualRouteContract.prototype.getLastSnapshot(self) -- 705
	return self.lastSnapshot -- 706
end -- 705
function DualRouteContract.prototype.peekSnapshot(self, p) -- 710
	local neutralInput = {interact = {held = false, pressed = false, released = false}} -- 711
	return self:sample(p, 0, neutralInput) -- 714
end -- 710
function DualRouteContract.prototype.getIntentLog(self) -- 717
	return self.intentLog -- 718
end -- 717
function DualRouteContract.prototype.clearIntentLog(self) -- 721
	self.intentLog = {} -- 722
end -- 721
function DualRouteContract.prototype.resetForRoom(self, p) -- 732
	self.livePendingCraftRequests = {} -- 733
	self.liveReleasedAbortCount = 0 -- 734
	self.liveReloadInvalidFlash = 0 -- 735
	self.liveFocusTimeScale = 1 -- 736
	self.liveArchiveCache = self:readLiveArchive(p) -- 737
	if self.rehearsal ~= nil then -- 738
		self.rehearsal.gateReunion = createEmptyGateReunion() -- 739
		self.rehearsal.gateHoldArmed = true -- 740
		self.rehearsal.gatePrevInteractHeld = false -- 741
		self.rehearsal.reloadSession = createEmptyReloadSession() -- 742
		self.rehearsal.craftBench.active = false -- 743
		self.rehearsal.craftBench.justCraftedTimer = 0 -- 744
		self.rehearsal.handledCraftRequestIds = {} -- 745
		self.rehearsal.timeScaleOverride = nil -- 746
	end -- 746
end -- 732
function DualRouteContract.prototype.sample(self, p, rawDt, input, events) -- 756
	local dt = p.paused and 0 or math.max(0, rawDt) -- 757
	local snap = self.source == "rehearsal" and self.rehearsal ~= nil and self:sampleRehearsal(p, dt, input, self.rehearsal) or self:sampleLive(p, dt, events) -- 758
	self.lastSnapshot = snap -- 761
	return snap -- 762
end -- 756
function DualRouteContract.prototype.submitIntent(self, p, intent) -- 770
	local allowed = intent.kind ~= "chooseTalent" or self.canPickTalent == nil or self.canPickTalent(p) -- 771
	local ____allowed_2 = allowed -- 772
	if ____allowed_2 then -- 772
		local ____temp_1 -- 772
		if self.source == "rehearsal" and self.rehearsal ~= nil then -- 772
			____temp_1 = self:applyRehearsalIntent(self.rehearsal, intent) -- 773
		else -- 773
			____temp_1 = self:forwardLiveIntent(p, intent) -- 774
		end -- 774
		____allowed_2 = ____temp_1 -- 772
	end -- 772
	local accepted = ____allowed_2 -- 772
	local ____self_intentLog_3 = self.intentLog -- 775
	____self_intentLog_3[#____self_intentLog_3 + 1] = {tick = p.ticks, source = self.source, intent = intent, accepted = accepted} -- 775
	if #self.intentLog > MAX_INTENT_LOG then -- 781
		table.remove(self.intentLog, 1) -- 782
	end -- 782
	return accepted -- 784
end -- 770
function DualRouteContract.prototype.setMockRoute(self, route) -- 789
	local st = self:ensureRehearsal("mock") -- 790
	st.storyRoute = route -- 791
end -- 789
function DualRouteContract.prototype.setMockCountTick(self, tick, duration) -- 794
	local st = self:ensureRehearsal("mock") -- 795
	st.countTickOverride = tick -- 796
	if duration ~= nil and duration > 0 then -- 797
		st.countDurationOverride = duration -- 798
	end -- 798
end -- 794
function DualRouteContract.prototype.setMockTimeScale(self, scale) -- 802
	local st = self:ensureRehearsal("mock") -- 803
	st.timeScaleOverride = scale -- 804
end -- 802
function DualRouteContract.prototype.setMockGateReunion(self, patch) -- 807
	local st = self:ensureRehearsal("mock") -- 808
	if patch.active ~= nil then -- 809
		st.gateReunion.active = patch.active -- 809
	end -- 809
	if patch.knockHeard ~= nil then -- 810
		st.gateReunion.knockHeard = patch.knockHeard -- 810
	end -- 810
	if patch.holdProgress ~= nil then -- 811
		st.gateReunion.holdProgress = math.max( -- 811
			0, -- 811
			math.min(1, patch.holdProgress) -- 811
		) -- 811
	end -- 811
	if patch.holding ~= nil then -- 812
		st.gateReunion.holding = patch.holding -- 812
	end -- 812
	if patch.completed ~= nil then -- 813
		st.gateReunion.completed = patch.completed -- 813
	end -- 813
	if patch.releasedAbortCount ~= nil then -- 814
		st.gateReunion.releasedAbortCount = patch.releasedAbortCount -- 814
	end -- 814
end -- 807
function DualRouteContract.prototype.setMockBackCarry(self, patch) -- 817
	local st = self:ensureRehearsal("mock") -- 818
	if patch.active ~= nil then -- 819
		st.backCarry.active = patch.active -- 819
	end -- 819
	if patch.handInHand ~= nil then -- 820
		st.backCarry.handInHand = patch.handInHand -- 820
	end -- 820
	if patch.mounting ~= nil then -- 821
		st.backCarry.mounting = patch.mounting -- 821
	end -- 821
	if patch.atBench ~= nil then -- 822
		st.backCarry.atBench = patch.atBench -- 822
	end -- 822
end -- 817
function DualRouteContract.prototype.triggerMockReload(self, active, options) -- 825
	local st = self:ensureRehearsal("mock") -- 829
	st.reloadSession.active = active -- 830
	if active then -- 831
		st.reloadSession.elapsed = 0 -- 832
		st.reloadSession.duration = options and options.duration or DEFAULT_RELOAD_DURATION -- 833
		st.reloadSession.path = {} -- 834
		st.reloadSession.previewEffect = "normal" -- 835
		st.reloadSession.invalidFlash = 0 -- 836
		if (options and options.firstTime) ~= nil then -- 837
			st.reloadSession.firstTime = options.firstTime -- 838
		end -- 838
		st.timeScaleOverride = options and options.slowTimeScale or DEFAULT_SLOW_TIME_SCALE -- 840
	else -- 840
		st.reloadSession.elapsed = 0 -- 842
		st.reloadSession.path = {} -- 843
		st.timeScaleOverride = nil -- 844
	end -- 844
end -- 825
function DualRouteContract.prototype.triggerMockBench(self, active, options) -- 848
	local st = self:ensureRehearsal("mock") -- 852
	st.craftBench.active = active -- 853
	st.backCarry.atBench = active -- 854
	if (options and options.inventory) ~= nil then -- 855
		st.craftBench.inventory = cloneRecordNum(options.inventory) -- 856
	end -- 856
	if (options and options.equippedWeapon) ~= nil then -- 858
		st.craftBench.equippedWeapon = options.equippedWeapon -- 859
	end -- 859
end -- 848
function DualRouteContract.prototype.setMockArchive(self, childCleared, soldierCleared, artifactOwned) -- 863
	local st = self:ensureRehearsal("mock") -- 864
	st.archive.childCleared = childCleared -- 865
	st.archive.soldierCleared = soldierCleared -- 866
	if artifactOwned ~= nil then -- 867
		st.archive.artifactOwned = artifactOwned -- 868
	end -- 868
	if childCleared and soldierCleared and st.archive.museumPhase == "locked" then -- 870
		st.archive.museumPhase = "well_open" -- 871
	elseif (not childCleared or not soldierCleared) and st.archive.museumPhase == "well_open" then -- 872
		st.archive.museumPhase = "locked" -- 873
	end -- 873
end -- 863
function DualRouteContract.prototype.enterMockMuseum(self, phase) -- 877
	local st = self:ensureRehearsal("mock") -- 878
	st.archive.museumPhase = phase -- 879
	if phase == "done" then -- 880
		st.archive.museumSeen = true -- 881
	end -- 881
	if phase == "well_reflect" or phase == "hall_walk" or phase == "lamp_turn" or phase == "return_cabinet" or phase == "done" then -- 884
		st.archive.artifactOwned = true -- 890
	end -- 890
end -- 877
function DualRouteContract.prototype.setMockRoguelike(self, patch) -- 894
	local st = self:ensureRehearsal("mock") -- 895
	local rg = st.roguelike -- 896
	local ____patch_active_14 = patch.active -- 897
	if ____patch_active_14 == nil then -- 897
		____patch_active_14 = true -- 897
	end -- 897
	rg.active = ____patch_active_14 -- 897
	if patch.showRouteTrack ~= nil then -- 898
		rg.showRouteTrack = patch.showRouteTrack -- 898
	end -- 898
	if patch.seed ~= nil then -- 899
		rg.seed = patch.seed -- 899
	end -- 899
	if patch.ticks ~= nil then -- 900
		rg.ticks = patch.ticks -- 900
	end -- 900
	if patch.routeTag ~= nil then -- 901
		rg.routeTag = patch.routeTag -- 901
	end -- 901
	if patch.roomKey ~= nil then -- 902
		rg.roomKey = patch.roomKey -- 902
	end -- 902
	if patch.clearOffers == true then -- 903
		rg.offers = {} -- 904
	elseif patch.offers ~= nil then -- 905
		rg.offers = __TS__ArraySlice(patch.offers) -- 906
	end -- 906
	if patch.ranks ~= nil then -- 908
		rg.ranks = cloneRecordNum(patch.ranks) -- 909
	end -- 909
	if patch.supplies ~= nil then -- 911
		rg.supplies = cloneRecordNum(patch.supplies) -- 912
	end -- 912
	if patch.hp ~= nil then -- 914
		rg.hp = patch.hp -- 914
	end -- 914
	if patch.maxHp ~= nil then -- 915
		rg.maxHp = patch.maxHp -- 915
	end -- 915
	if patch.equippedWeapon ~= nil then -- 916
		rg.equippedWeapon = patch.equippedWeapon -- 916
	end -- 916
	if patch.activeReloadTicks ~= nil then -- 917
		rg.activeReloadTicks = patch.activeReloadTicks -- 917
	end -- 917
	if patch.activeInvulnTicks ~= nil then -- 918
		rg.activeInvulnTicks = patch.activeInvulnTicks -- 918
	end -- 918
	if patch.activeCraftTicks ~= nil then -- 919
		rg.activeCraftTicks = patch.activeCraftTicks -- 919
	end -- 919
	if patch.stages ~= nil then -- 920
		rg.stages = __TS__ArrayMap( -- 921
			patch.stages, -- 921
			function(____, s) return __TS__ObjectAssign({}, s) end -- 921
		) -- 921
	elseif #rg.stages == 0 then -- 922
		rg.stages = buildStageNodes(ESCORT_STAGE_SPECS, rg.roomKey ~= "" and rg.roomKey or "escort1") -- 923
	end -- 923
	if patch.talentLabelHints ~= nil then -- 925
		rg.talentLabelHints = {} -- 926
		for k in pairs(patch.talentLabelHints) do -- 927
			rg.talentLabelHints[k] = patch.talentLabelHints[k] -- 928
		end -- 928
	end -- 928
	local sum = 0 -- 931
	for k in pairs(rg.ranks) do -- 932
		sum = sum + (rg.ranks[k] or 0) -- 933
	end -- 933
	rg.totalRanks = patch.totalRanks or sum -- 935
	rg.reloadTicksNow = patch.reloadTicksNow or computeDerivedReloadTicks(rg.ranks, rg.supplies) -- 936
	rg.invulnTicksNow = patch.invulnTicksNow or computeDerivedInvulnTicks(rg.ranks) -- 937
	rg.craftTicksNow = patch.craftTicksNow or computeDerivedCraftTicks(rg.ranks) -- 938
end -- 894
function DualRouteContract.prototype.sampleLive(self, p, dt, events) -- 943
	local pRec = asRecord(p) -- 944
	local runRec = asRecord(p.run) -- 945
	local ____asRecord_16 = asRecord -- 946
	local ____temp_15 -- 946
	if runRec ~= nil then -- 946
		____temp_15 = runRec.story -- 946
	else -- 946
		____temp_15 = nil -- 946
	end -- 946
	local storyRec = ____asRecord_16(____temp_15) -- 946
	if dt > 0 and self.liveReloadInvalidFlash > 0 then -- 948
		self.liveReloadInvalidFlash = math.max(0, self.liveReloadInvalidFlash - dt) -- 949
	end -- 949
	if events ~= nil and #events.rawEvents > 0 then -- 951
		local ei = 0 -- 952
		do -- 952
			ei = 0 -- 953
			while ei < #events.rawEvents do -- 953
				local ename = events.rawEvents[ei + 1].name -- 954
				if ename == "handRelease" then -- 955
					self.liveReleasedAbortCount = self.liveReleasedAbortCount + 1 -- 956
				elseif ename == "reloadInvalid" then -- 957
					self.liveReloadInvalidFlash = 0.35 -- 958
				end -- 958
				ei = ei + 1 -- 953
			end -- 953
		end -- 953
	end -- 953
	local ____temp_19 -- 964
	if pRec ~= nil and type(pRec.storyRoute) == "string" and pRec.storyRoute ~= "" then -- 964
		____temp_19 = pRec.storyRoute -- 965
	else -- 965
		local ____temp_18 -- 966
		if storyRec ~= nil and type(storyRec.route) == "string" and storyRec.route ~= "" then -- 966
			____temp_18 = storyRec.route -- 967
		else -- 967
			local ____temp_17 -- 968
			if runRec ~= nil then -- 968
				____temp_17 = runRec.storyRoute -- 968
			else -- 968
				____temp_17 = nil -- 968
			end -- 968
			____temp_18 = ____temp_17 -- 968
		end -- 968
		____temp_19 = ____temp_18 -- 966
	end -- 966
	local rawRoute = ____temp_19 -- 964
	local storyRoute = parseStoryRoute(rawRoute) -- 969
	local countElapsedTicks = readNum(pRec, "countElapsedTicks") or p.countTick -- 972
	local countDurationTicks = math.max( -- 973
		1, -- 973
		readNum(pRec, "countDurationTicks") or GATE_COUNT_END -- 973
	) -- 973
	local countNumber = gateCountAtTick(countElapsedTicks) -- 974
	local countProgress = math.max( -- 975
		0, -- 975
		math.min(1, countElapsedTicks / countDurationTicks) -- 975
	) -- 975
	local ____asRecord_21 = asRecord -- 978
	local ____temp_20 -- 978
	if pRec ~= nil then -- 978
		____temp_20 = pRec.gateReunion -- 978
	else -- 978
		____temp_20 = nil -- 978
	end -- 978
	local grRec = ____asRecord_21(____temp_20) -- 978
	local flatHold = readNum(pRec, "gateHoldProgress") -- 979
	local inGateWaitOrHand = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-wait" or p.phase == "gate-hand") -- 980
	local handTicks = readNum(pRec, "handTicks") or 0 -- 981
	local handNeedTicks = math.max( -- 982
		1, -- 982
		readNum(pRec, "handNeedTicks") or 36 -- 982
	) -- 982
	local handTied = (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-hand" -- 983
	local derivedHoldProg = handTied and 1 or (inGateWaitOrHand and math.max( -- 984
		0, -- 984
		math.min(1, handTicks / handNeedTicks) -- 984
	) or 0) -- 984
	local ____readBool_result_22 = readBool(grRec, "active") -- 986
	if ____readBool_result_22 == nil then -- 986
		____readBool_result_22 = inGateWaitOrHand -- 986
	end -- 986
	local ____readBool_result_23 = readBool(grRec, "knockHeard") -- 987
	if ____readBool_result_23 == nil then -- 987
		____readBool_result_23 = inGateWaitOrHand and p.knocks >= 1 -- 987
	end -- 987
	local ____math_max_result_26 = math.max( -- 988
		0, -- 988
		math.min( -- 988
			1, -- 988
			readNum(grRec, "holdProgress") or flatHold or derivedHoldProg -- 988
		) -- 988
	) -- 988
	local ____readBool_result_24 = readBool(grRec, "holding") -- 989
	if ____readBool_result_24 == nil then -- 989
		____readBool_result_24 = inGateWaitOrHand and not handTied and handTicks > 0 -- 989
	end -- 989
	local ____readBool_result_25 = readBool(grRec, "completed") -- 990
	if ____readBool_result_25 == nil then -- 990
		____readBool_result_25 = handTied -- 990
	end -- 990
	local gateReunion = { -- 985
		active = ____readBool_result_22, -- 986
		knockHeard = ____readBool_result_23, -- 987
		holdProgress = ____math_max_result_26, -- 988
		holding = ____readBool_result_24, -- 989
		completed = ____readBool_result_25, -- 990
		releasedAbortCount = readNum(grRec, "releasedAbortCount") or self.liveReleasedAbortCount -- 991
	} -- 991
	local ____asRecord_28 = asRecord -- 995
	local ____temp_27 -- 995
	if pRec ~= nil then -- 995
		____temp_27 = pRec.backCarry -- 995
	else -- 995
		____temp_27 = nil -- 995
	end -- 995
	local bcRec = ____asRecord_28(____temp_27) -- 995
	local ____asRecord_30 = asRecord -- 996
	local ____temp_29 -- 996
	if pRec ~= nil then -- 996
		____temp_29 = pRec.craftBench -- 996
	else -- 996
		____temp_29 = nil -- 996
	end -- 996
	local cbRecEarly = ____asRecord_30(____temp_29) -- 996
	local ____readBool_result_31 = readBool(cbRecEarly, "active") -- 997
	if ____readBool_result_31 == nil then -- 997
		____readBool_result_31 = false -- 997
	end -- 997
	local benchActiveLive = ____readBool_result_31 -- 997
	local ____readBool_result_32 = readBool(pRec, "carryOn") -- 998
	if ____readBool_result_32 == nil then -- 998
		____readBool_result_32 = readBool(storyRec, "carry") -- 998
	end -- 998
	local ____readBool_result_32_33 = ____readBool_result_32 -- 998
	if ____readBool_result_32_33 == nil then -- 998
		____readBool_result_32_33 = false -- 998
	end -- 998
	local carryOn = ____readBool_result_32_33 -- 998
	local handInHandLive = handTied or (p.room.key == "gatepath" or p.room.key == "north_road" and not p.northBenchRestDone) and not carryOn -- 999
	local ____readBool_result_34 = readBool(bcRec, "active") -- 1002
	if ____readBool_result_34 == nil then -- 1002
		____readBool_result_34 = carryOn -- 1002
	end -- 1002
	local ____readBool_result_35 = readBool(bcRec, "handInHand") -- 1003
	if ____readBool_result_35 == nil then -- 1003
		____readBool_result_35 = handInHandLive -- 1003
	end -- 1003
	local ____readBool_result_36 = readBool(bcRec, "mounting") -- 1004
	if ____readBool_result_36 == nil then -- 1004
		____readBool_result_36 = p.room.key == "gatepath" and carryOn -- 1004
	end -- 1004
	local ____readBool_result_37 = readBool(bcRec, "atBench") -- 1005
	if ____readBool_result_37 == nil then -- 1005
		____readBool_result_37 = benchActiveLive -- 1005
	end -- 1005
	local backCarry = {active = ____readBool_result_34, handInHand = ____readBool_result_35, mounting = ____readBool_result_36, atBench = ____readBool_result_37} -- 1001
	local ____asRecord_39 = asRecord -- 1009
	local ____temp_38 -- 1009
	if pRec ~= nil then -- 1009
		____temp_38 = pRec.reloadSession -- 1009
	else -- 1009
		____temp_38 = nil -- 1009
	end -- 1009
	local rsRec = ____asRecord_39(____temp_38) -- 1009
	local ____readBool_result_40 = readBool(pRec, "reloadOpen") -- 1010
	if ____readBool_result_40 == nil then -- 1010
		____readBool_result_40 = false -- 1010
	end -- 1010
	local reloadOpenLive = ____readBool_result_40 -- 1010
	local ____readBool_result_41 = readBool(rsRec, "active") -- 1011
	if ____readBool_result_41 == nil then -- 1011
		____readBool_result_41 = reloadOpenLive -- 1011
	end -- 1011
	local reloadActive = ____readBool_result_41 -- 1011
	local reloadAnswerTicks = readNum(pRec, "reloadAnswerTicks") or 0 -- 1012
	local reloadTryCount = readNum(pRec, "reloadTryCount") or 0 -- 1013
	local livePath = readNumArray(rsRec, "path") or readNumArray(pRec, "reloadPath") or ({}) -- 1014
	local ____temp_44 -- 1015
	if rsRec ~= nil and rsRec.nextEffect ~= nil then -- 1015
		____temp_44 = rsRec.nextEffect -- 1016
	else -- 1016
		local ____temp_43 -- 1017
		if pRec ~= nil and pRec.reloadPendingEffect ~= nil then -- 1017
			____temp_43 = pRec.reloadPendingEffect -- 1018
		else -- 1018
			local ____temp_42 -- 1019
			if pRec ~= nil then -- 1019
				____temp_42 = pRec.nextEffect -- 1019
			else -- 1019
				____temp_42 = nil -- 1019
			end -- 1019
			____temp_43 = ____temp_42 -- 1019
		end -- 1019
		____temp_44 = ____temp_43 -- 1017
	end -- 1017
	local liveNextRaw = ____temp_44 -- 1015
	local livePreview = rsRec ~= nil and rsRec.previewEffect ~= nil and parseReloadEffect(rsRec.previewEffect) or (reloadActive and deriveReloadEffectFromPath(livePath) or "normal") -- 1020
	local ____temp_45 -- 1024
	if pRec ~= nil then -- 1024
		____temp_45 = pRec.reloadNeedTicks -- 1024
	else -- 1024
		____temp_45 = nil -- 1024
	end -- 1024
	local needTicksFn = ____temp_45 -- 1024
	local liveReloadDuration = type(needTicksFn) == "function" and math.max( -- 1025
		0.5, -- 1026
		needTicksFn(p) / 60 -- 1026
	) or DEFAULT_RELOAD_DURATION -- 1027
	local ____readBool_result_46 = readBool(rsRec, "firstTime") -- 1030
	if ____readBool_result_46 == nil then -- 1030
		____readBool_result_46 = reloadTryCount <= 1 -- 1030
	end -- 1030
	local reloadSession = { -- 1028
		active = reloadActive, -- 1029
		firstTime = ____readBool_result_46, -- 1030
		elapsed = readNum(rsRec, "elapsed") or reloadAnswerTicks / 60, -- 1031
		duration = math.max( -- 1032
			0.01, -- 1032
			readNum(rsRec, "duration") or liveReloadDuration -- 1032
		), -- 1032
		path = livePath, -- 1033
		previewEffect = livePreview, -- 1034
		nextEffect = parseReloadEffect(liveNextRaw), -- 1035
		invalidFlash = readNum(rsRec, "invalidFlash") or self.liveReloadInvalidFlash -- 1036
	} -- 1036
	local rawScale = readNum(pRec, "timeScale") or readNum(runRec, "timeScale") -- 1039
	local baseScale = rawScale ~= nil and rawScale >= 0 and rawScale or (reloadActive and DEFAULT_SLOW_TIME_SCALE or 1) -- 1040
	local timeScale = math.min(baseScale, self.liveFocusTimeScale) -- 1043
	local ____asRecord_48 = asRecord -- 1046
	local ____temp_47 -- 1046
	if pRec ~= nil then -- 1046
		____temp_47 = pRec.craftBench -- 1046
	else -- 1046
		____temp_47 = nil -- 1046
	end -- 1046
	local cbRec = ____asRecord_48(____temp_47) -- 1046
	local craftBench = self:readLiveCraftBench(cbRec, pRec, runRec) -- 1047
	local archive = self:readLiveArchive(p) -- 1050
	self.liveArchiveCache = archive -- 1051
	local roguelike = self:readLiveRoguelike(p, pRec, runRec, storyRec) -- 1054
	local visualMode = deriveVisualMode( -- 1056
		p.room.key, -- 1057
		p.phase, -- 1058
		storyRoute, -- 1059
		"locked", -- 1060
		countProgress, -- 1061
		gateReunion.completed -- 1062
	) -- 1062
	return { -- 1065
		storyRoute = storyRoute, -- 1066
		countElapsedTicks = countElapsedTicks, -- 1067
		countDurationTicks = countDurationTicks, -- 1068
		countNumber = countNumber, -- 1069
		countProgress = countProgress, -- 1070
		gateReunion = gateReunion, -- 1071
		backCarry = backCarry, -- 1072
		timeScale = timeScale, -- 1073
		reloadSession = reloadSession, -- 1074
		craftBench = craftBench, -- 1075
		archive = archive, -- 1076
		roguelike = roguelike, -- 1077
		assistHintsEnabled = self.assistHintsEnabled, -- 1078
		visualMode = visualMode, -- 1079
		dataSource = "live", -- 1080
		isRehearsal = false, -- 1081
		rehearsalTag = "" -- 1082
	} -- 1082
end -- 943
function DualRouteContract.prototype.readLiveRoguelike(self, p, pRec, runRec, storyRec) -- 1086
	local roomKey = p.room.key -- 1092
	local isEscort = (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 -- 1093
	local ____opt_49 = p.room.campaign -- 1094
	local campChapter = ____opt_49 and ____opt_49.chapter -- 1094
	local isCampaignRun = p.isCampaign and (campChapter == "S" or campChapter == "C") -- 1095
	local rawOffers = p:getStoryTalentOffers() -- 1097
	local offers = {} -- 1098
	local i = 0 -- 1099
	do -- 1099
		i = 0 -- 1100
		while i < #rawOffers do -- 1100
			offers[#offers + 1] = rawOffers[i + 1] -- 1101
			i = i + 1 -- 1100
		end -- 1100
	end -- 1100
	local ranks = {} -- 1103
	local srcRanks = p:getStoryTalentRanks() -- 1104
	local totalRanks = 0 -- 1105
	if srcRanks ~= nil then -- 1106
		for k in pairs(srcRanks) do -- 1107
			local v = srcRanks[k] -- 1108
			if type(v) == "number" and v > 0 then -- 1109
				ranks[k] = v -- 1110
				totalRanks = totalRanks + v -- 1111
			end -- 1111
		end -- 1111
	end -- 1111
	local inv = p.run.inventory -- 1116
	local supplies = { -- 1117
		wood = inv.wood or 0, -- 1118
		bell = inv.bell or 0, -- 1119
		shield = inv.shield or 0, -- 1120
		wedge = inv.wedge or 0, -- 1121
		ammo = inv.ammo or 0, -- 1122
		scrap = inv.scrap or 0, -- 1123
		pass = inv.pass or 0, -- 1124
		quickbelt = inv.quickbelt or 0 -- 1125
	} -- 1125
	local ____asRecord_52 = asRecord -- 1128
	local ____temp_51 -- 1128
	if storyRec ~= nil then -- 1128
		____temp_51 = storyRec.segments -- 1128
	else -- 1128
		____temp_51 = nil -- 1128
	end -- 1128
	local clearedSegs = ____asRecord_52(____temp_51) -- 1128
	local stages = {} -- 1129
	local showRouteTrack = false -- 1130
	if isEscort then -- 1131
		stages = buildStageNodes(ESCORT_STAGE_SPECS, roomKey, clearedSegs) -- 1132
		showRouteTrack = true -- 1133
	elseif isCampaignRun then -- 1134
		stages = buildStageNodes(CAMPAIGN_STAGE_SPECS, roomKey) -- 1135
		showRouteTrack = true -- 1136
	end -- 1136
	local explicitActive = readBool(pRec, "roguelikeActive") == true or readBool(runRec, "roguelikeActive") == true -- 1139
	local active = explicitActive or isEscort or isCampaignRun or #offers > 0 or totalRanks > 0 -- 1141
	local talentLabelHints = {} -- 1143
	local ____asRecord_54 = asRecord -- 1144
	local ____temp_53 -- 1144
	if pRec ~= nil then -- 1144
		____temp_53 = pRec.talentMeta -- 1144
	else -- 1144
		____temp_53 = nil -- 1144
	end -- 1144
	local ____asRecord_54_result_57 = ____asRecord_54(____temp_53) -- 1144
	if ____asRecord_54_result_57 == nil then -- 1144
		local ____asRecord_56 = asRecord -- 1145
		local ____temp_55 -- 1145
		if runRec ~= nil then -- 1145
			____temp_55 = runRec.talentMeta -- 1145
		else -- 1145
			____temp_55 = nil -- 1145
		end -- 1145
		____asRecord_54_result_57 = ____asRecord_56(____temp_55) -- 1144
	end -- 1144
	local rawMeta = ____asRecord_54_result_57 -- 1144
	if rawMeta ~= nil then -- 1146
		for k in pairs(rawMeta) do -- 1147
			local v = rawMeta[k] -- 1148
			if type(v) == "string" then -- 1149
				talentLabelHints[k] = v -- 1150
			else -- 1150
				local obj = asRecord(v) -- 1152
				local n = readStr(obj, "name") -- 1153
				local d = readStr(obj, "desc") -- 1154
				if n ~= nil then -- 1155
					talentLabelHints[k] = d ~= nil and d ~= "" and (n .. "·") .. d or n -- 1156
				end -- 1156
			end -- 1156
		end -- 1156
	end -- 1156
	local reloadTicksNow = computeDerivedReloadTicks(ranks, supplies) -- 1162
	local invulnTicksNow = computeDerivedInvulnTicks(ranks) -- 1163
	local craftTicksNow = computeDerivedCraftTicks(ranks) -- 1164
	return { -- 1166
		active = active, -- 1167
		showRouteTrack = showRouteTrack, -- 1168
		seed = p.run.seed, -- 1169
		ticks = p.run.ticks, -- 1170
		routeTag = p.run.route, -- 1171
		roomKey = roomKey, -- 1172
		offers = offers, -- 1173
		ranks = ranks, -- 1174
		totalRanks = totalRanks, -- 1175
		hp = p.hp, -- 1176
		maxHp = p.maxHp, -- 1177
		reloadTicksNow = reloadTicksNow, -- 1178
		invulnTicksNow = invulnTicksNow, -- 1179
		craftTicksNow = craftTicksNow, -- 1180
		activeReloadTicks = readNum(pRec, "reloadT") or 0, -- 1181
		activeInvulnTicks = readNum(pRec, "invulnT") or 0, -- 1182
		activeCraftTicks = readNum(pRec, "craftT") or 0, -- 1183
		equippedWeapon = p.equippedWeapon ~= "" and p.equippedWeapon or "standard_gun", -- 1184
		supplies = supplies, -- 1185
		stages = stages, -- 1186
		talentLabelHints = talentLabelHints -- 1187
	} -- 1187
end -- 1086
function DualRouteContract.prototype.readLiveCraftBench(self, cbRec, pRec, runRec) -- 1191
	local recipes = defaultRecipes() -- 1196
	if cbRec ~= nil and __TS__ArrayIsArray(cbRec.recipes) then -- 1197
		local rawList = cbRec.recipes -- 1198
		local parsed = {} -- 1199
		local i = 0 -- 1200
		do -- 1200
			i = 0 -- 1201
			while i < #rawList do -- 1201
				do -- 1201
					local item = asRecord(rawList[i + 1]) -- 1202
					if item == nil then -- 1203
						goto __continue180 -- 1204
					end -- 1204
					local id = readStr(item, "id") -- 1206
					local name = readStr(item, "name") -- 1207
					if id == nil or name == nil then -- 1208
						goto __continue180 -- 1209
					end -- 1209
					local ____id_59 = id -- 1212
					local ____name_60 = name -- 1213
					local ____temp_61 = readStr(item, "desc") or "" -- 1214
					local ____parseReloadEffect_result_62 = parseReloadEffect(item.enhancedEffect) -- 1215
					local ____temp_63 = readNumMap(item, "cost") or ({}) -- 1216
					local ____readBool_result_58 = readBool(item, "crafted") -- 1217
					if ____readBool_result_58 == nil then -- 1217
						____readBool_result_58 = false -- 1217
					end -- 1217
					parsed[#parsed + 1] = { -- 1211
						id = ____id_59, -- 1212
						name = ____name_60, -- 1213
						desc = ____temp_61, -- 1214
						enhancedEffect = ____parseReloadEffect_result_62, -- 1215
						cost = ____temp_63, -- 1216
						crafted = ____readBool_result_58 -- 1217
					} -- 1217
				end -- 1217
				::__continue180:: -- 1217
				i = i + 1 -- 1201
			end -- 1201
		end -- 1201
		if #parsed > 0 then -- 1220
			local ____readBool_result_64 = readBool(cbRec, "active") -- 1222
			if ____readBool_result_64 == nil then -- 1222
				____readBool_result_64 = false -- 1222
			end -- 1222
			local ____readBool_result_65 = readBool(cbRec, "firstCraftDone") -- 1223
			if ____readBool_result_65 == nil then -- 1223
				____readBool_result_65 = false -- 1223
			end -- 1223
			return { -- 1221
				active = ____readBool_result_64, -- 1222
				firstCraftDone = ____readBool_result_65, -- 1223
				justCraftedTimer = readNum(cbRec, "justCraftedTimer") or 0, -- 1224
				inventory = readNumMap(cbRec, "inventory") or readNumMap(pRec, "inventory") or ({}), -- 1225
				recipes = parsed, -- 1226
				equippedWeapon = readStr(cbRec, "equippedWeapon") or readStr(pRec, "equippedWeapon") or "standard_gun" -- 1227
			} -- 1227
		end -- 1227
	end -- 1227
	local ____readBool_result_66 = readBool(cbRec, "active") -- 1232
	if ____readBool_result_66 == nil then -- 1232
		____readBool_result_66 = false -- 1232
	end -- 1232
	local ____readBool_result_67 = readBool(cbRec, "firstCraftDone") -- 1233
	if ____readBool_result_67 == nil then -- 1233
		____readBool_result_67 = false -- 1233
	end -- 1233
	return { -- 1231
		active = ____readBool_result_66, -- 1232
		firstCraftDone = ____readBool_result_67, -- 1233
		justCraftedTimer = readNum(cbRec, "justCraftedTimer") or 0, -- 1234
		inventory = readNumMap(cbRec, "inventory") or readNumMap(pRec, "inventory") or readNumMap(runRec, "craftInventory") or ({}), -- 1235
		recipes = recipes, -- 1236
		equippedWeapon = readStr(cbRec, "equippedWeapon") or readStr(pRec, "equippedWeapon") or "standard_gun" -- 1237
	} -- 1237
end -- 1191
function DualRouteContract.prototype.readLiveArchive(self, p) -- 1241
	local pRec = asRecord(p) -- 1242
	local runRec = asRecord(p.run) -- 1243
	local ____asRecord_69 = asRecord -- 1244
	local ____temp_68 -- 1244
	if pRec ~= nil then -- 1244
		____temp_68 = pRec.archive -- 1244
	else -- 1244
		____temp_68 = nil -- 1244
	end -- 1244
	local ____asRecord_69_result_72 = ____asRecord_69(____temp_68) -- 1244
	if ____asRecord_69_result_72 == nil then -- 1244
		local ____asRecord_71 = asRecord -- 1245
		local ____temp_70 -- 1245
		if runRec ~= nil then -- 1245
			____temp_70 = runRec.archive -- 1245
		else -- 1245
			____temp_70 = nil -- 1245
		end -- 1245
		____asRecord_69_result_72 = ____asRecord_71(____temp_70) -- 1244
	end -- 1244
	local archRec = ____asRecord_69_result_72 -- 1244
	local ____readBool_result_73 = readBool(archRec, "childCleared") -- 1247
	if ____readBool_result_73 == nil then -- 1247
		____readBool_result_73 = readBool(pRec, "childCleared") -- 1247
	end -- 1247
	local ____readBool_result_73_74 = ____readBool_result_73 -- 1247
	if ____readBool_result_73_74 == nil then -- 1247
		____readBool_result_73_74 = false -- 1247
	end -- 1247
	local childCleared = ____readBool_result_73_74 -- 1247
	local ____readBool_result_75 = readBool(archRec, "soldierCleared") -- 1248
	if ____readBool_result_75 == nil then -- 1248
		____readBool_result_75 = readBool(pRec, "soldierCleared") -- 1248
	end -- 1248
	local ____readBool_result_75_76 = ____readBool_result_75 -- 1248
	if ____readBool_result_75_76 == nil then -- 1248
		____readBool_result_75_76 = false -- 1248
	end -- 1248
	local soldierCleared = ____readBool_result_75_76 -- 1248
	local ____readBool_result_77 = readBool(archRec, "artifactOwned") -- 1249
	if ____readBool_result_77 == nil then -- 1249
		____readBool_result_77 = readBool(pRec, "artifactOwned") -- 1249
	end -- 1249
	local ____readBool_result_77_78 = ____readBool_result_77 -- 1249
	if ____readBool_result_77_78 == nil then -- 1249
		____readBool_result_77_78 = false -- 1249
	end -- 1249
	local artifactOwned = ____readBool_result_77_78 -- 1249
	local ____temp_80 -- 1250
	if archRec ~= nil and archRec.museumPhase ~= nil then -- 1250
		____temp_80 = archRec.museumPhase -- 1251
	else -- 1251
		local ____temp_79 -- 1252
		if pRec ~= nil then -- 1252
			____temp_79 = pRec.museumPhase -- 1252
		else -- 1252
			____temp_79 = nil -- 1252
		end -- 1252
		____temp_80 = ____temp_79 -- 1252
	end -- 1252
	local rawPhase = ____temp_80 -- 1250
	local museumPhase = parseMuseumPhase(rawPhase) -- 1253
	local ____readBool_result_81 = readBool(archRec, "museumSeen") -- 1254
	if ____readBool_result_81 == nil then -- 1254
		____readBool_result_81 = readBool(pRec, "museumSeen") -- 1254
	end -- 1254
	local ____readBool_result_81_82 = ____readBool_result_81 -- 1254
	if ____readBool_result_81_82 == nil then -- 1254
		____readBool_result_81_82 = false -- 1254
	end -- 1254
	local museumSeen = ____readBool_result_81_82 -- 1254
	local livePhase = p.phase -- 1263
	if p.room.key == "museum" then -- 1264
		if livePhase == "museum-cabinet" then -- 1265
			museumPhase = p.run.source ~= "chapter" and museumPhase == "well_reflect" and "well_reflect" or "hall_walk" -- 1266
		elseif livePhase == "museum-hall" or livePhase == "museum-lamp" then -- 1267
			museumPhase = "hall_walk" -- 1268
		elseif livePhase == "museum-return" then -- 1269
			museumPhase = "lamp_turn" -- 1270
		elseif livePhase == "museum-knock" or livePhase == "museum-done" then -- 1271
			museumPhase = "return_cabinet" -- 1272
		end -- 1272
	elseif (p.room.key == "prologue" or p.room.key == "city_night") and museumPhase == "locked" and childCleared and soldierCleared and not museumSeen then -- 1274
		local backendWellOpen = readBool(pRec, "wellOpen") == true -- 1275
		local hasBackendWell = readNum(pRec, "wellX") ~= nil -- 1276
		if backendWellOpen or livePhase == "prologue-well" or artifactOwned and hasBackendWell then -- 1277
			museumPhase = "well_open" -- 1278
		end -- 1278
	end -- 1278
	return { -- 1282
		childCleared = childCleared, -- 1283
		soldierCleared = soldierCleared, -- 1284
		artifactOwned = artifactOwned, -- 1285
		museumPhase = museumPhase, -- 1286
		museumSeen = museumSeen -- 1287
	} -- 1287
end -- 1241
function DualRouteContract.prototype.forwardLiveIntent(self, p, intent) -- 1291
	if intent.kind == "craftSubmit" then -- 1292
		if self.livePendingCraftRequests[intent.requestId] == true then -- 1293
			return false -- 1294
		end -- 1294
		self.livePendingCraftRequests[intent.requestId] = true -- 1296
	end -- 1296
	local pRec = asRecord(p) -- 1298
	if pRec == nil then -- 1299
		return false -- 1300
	end -- 1300
	local handler = pRec.submitFeIntent -- 1302
	if type(handler) == "function" then -- 1303
		local fn = handler -- 1304
		local result = fn(p, intent) -- 1305
		if result ~= false then -- 1306
			return true -- 1307
		end -- 1307
		if intent.kind == "museumInteract" and intent.target == "well_pickup" then -- 1310
			local wellRes = fn(p, {kind = "wellPick"}) -- 1311
			return wellRes ~= false -- 1312
		end -- 1312
		return false -- 1314
	end -- 1314
	if intent.kind == "chooseTalent" then -- 1316
		local choose = pRec.chooseTalent -- 1317
		if type(choose) == "function" then -- 1318
			return choose(p, intent.slot) == true -- 1319
		end -- 1319
	end -- 1319
	local tapNode = pRec.reloadTapNode -- 1323
	if type(tapNode) == "function" then -- 1324
		local fn = tapNode -- 1325
		if intent.kind == "reloadTapNode" then -- 1326
			fn(p, intent.node) -- 1327
			return true -- 1328
		end -- 1328
		if intent.kind == "reloadPathCommit" and #intent.path > 0 then -- 1330
			local i = 0 -- 1331
			do -- 1331
				i = 0 -- 1332
				while i < #intent.path do -- 1332
					do -- 1332
						if i == 0 and intent.path[i + 1] == 0 then -- 1333
							goto __continue205 -- 1334
						end -- 1334
						fn(p, intent.path[i + 1]) -- 1336
					end -- 1336
					::__continue205:: -- 1336
					i = i + 1 -- 1332
				end -- 1332
			end -- 1332
			return true -- 1338
		end -- 1338
	end -- 1338
	return false -- 1341
end -- 1291
function DualRouteContract.prototype.sampleRehearsal(self, p, dt, input, st) -- 1346
	local countElapsedTicks = st.countTickOverride ~= nil and st.countTickOverride or p.countTick -- 1347
	local countDurationTicks = math.max(1, st.countDurationOverride or GATE_COUNT_END) -- 1348
	local countNumber = gateCountAtTick(countElapsedTicks) -- 1349
	local countProgress = math.max( -- 1350
		0, -- 1350
		math.min(1, countElapsedTicks / countDurationTicks) -- 1350
	) -- 1350
	if p.room.key == "gate" and p.phase == "gate-count" and st.storyRoute == "soldier" then -- 1353
		if countElapsedTicks < countDurationTicks then -- 1354
			st.gateReunion.active = false -- 1355
			st.gateReunion.knockHeard = false -- 1356
			st.gateReunion.holding = false -- 1357
			st.gateReunion.holdProgress = 0 -- 1358
			st.gateHoldArmed = not input.interact.held -- 1359
			st.gatePrevInteractHeld = input.interact.held -- 1360
		elseif not st.gateReunion.completed then -- 1361
			st.gateReunion.active = true -- 1362
			st.gateReunion.knockHeard = true -- 1363
			if not st.gateHoldArmed and not input.interact.held then -- 1364
				st.gateHoldArmed = true -- 1365
			end -- 1365
			if dt > 0 then -- 1367
				if st.gateHoldArmed and input.interact.held then -- 1368
					st.gateReunion.holding = true -- 1369
					st.gateReunion.holdProgress = math.min(1, st.gateReunion.holdProgress + dt / GATE_REUNION_HOLD_SECONDS) -- 1370
					if st.gateReunion.holdProgress >= 1 then -- 1374
						st.gateReunion.holdProgress = 1 -- 1375
						st.gateReunion.holding = false -- 1376
						st.gateReunion.completed = true -- 1377
						st.backCarry.handInHand = true -- 1378
					end -- 1378
				else -- 1378
					if st.gateReunion.holding and st.gateReunion.holdProgress > 0 and st.gateReunion.holdProgress < 1 then -- 1381
						local ____st_gateReunion_83, ____releasedAbortCount_84 = st.gateReunion, "releasedAbortCount" -- 1382
						____st_gateReunion_83[____releasedAbortCount_84] = ____st_gateReunion_83[____releasedAbortCount_84] + 1 -- 1382
					end -- 1382
					st.gateReunion.holding = false -- 1384
					st.gateReunion.holdProgress = 0 -- 1385
				end -- 1385
			end -- 1385
			st.gatePrevInteractHeld = input.interact.held -- 1388
		end -- 1388
	end -- 1388
	if st.reloadSession.active and dt > 0 then -- 1393
		local ____st_reloadSession_85, ____elapsed_86 = st.reloadSession, "elapsed" -- 1394
		____st_reloadSession_85[____elapsed_86] = ____st_reloadSession_85[____elapsed_86] + dt -- 1394
		if st.reloadSession.invalidFlash > 0 then -- 1395
			st.reloadSession.invalidFlash = math.max(0, st.reloadSession.invalidFlash - dt) -- 1396
		end -- 1396
		if st.reloadSession.elapsed >= st.reloadSession.duration then -- 1398
			st.reloadSession.active = false -- 1399
			st.reloadSession.elapsed = 0 -- 1400
			st.reloadSession.path = {} -- 1401
			st.reloadSession.previewEffect = "normal" -- 1402
			st.reloadSession.nextEffect = "normal" -- 1403
			st.reloadSession.firstTime = false -- 1404
			st.timeScaleOverride = nil -- 1405
		end -- 1405
	end -- 1405
	if st.craftBench.justCraftedTimer > 0 and dt > 0 then -- 1410
		st.craftBench.justCraftedTimer = math.max(0, st.craftBench.justCraftedTimer - dt) -- 1411
	end -- 1411
	local baseScale = st.timeScaleOverride ~= nil and math.max(0, st.timeScaleOverride) or (st.reloadSession.active and DEFAULT_SLOW_TIME_SCALE or 1) -- 1414
	local timeScale = st.timeScaleOverride ~= nil and baseScale or math.min(baseScale, self.liveFocusTimeScale) -- 1417
	local visualMode = deriveVisualMode( -- 1421
		p.room.key, -- 1422
		p.phase, -- 1423
		st.storyRoute, -- 1424
		st.archive.museumPhase, -- 1425
		countProgress, -- 1426
		st.gateReunion.completed -- 1427
	) -- 1427
	return { -- 1430
		storyRoute = st.storyRoute, -- 1431
		countElapsedTicks = countElapsedTicks, -- 1432
		countDurationTicks = countDurationTicks, -- 1433
		countNumber = countNumber, -- 1434
		countProgress = countProgress, -- 1435
		gateReunion = { -- 1436
			active = st.gateReunion.active, -- 1437
			knockHeard = st.gateReunion.knockHeard, -- 1438
			holdProgress = st.gateReunion.holdProgress, -- 1439
			holding = st.gateReunion.holding, -- 1440
			completed = st.gateReunion.completed, -- 1441
			releasedAbortCount = st.gateReunion.releasedAbortCount -- 1442
		}, -- 1442
		backCarry = {active = st.backCarry.active, handInHand = st.backCarry.handInHand, mounting = st.backCarry.mounting, atBench = st.backCarry.atBench}, -- 1444
		timeScale = timeScale, -- 1450
		reloadSession = { -- 1451
			active = st.reloadSession.active, -- 1452
			firstTime = st.reloadSession.firstTime, -- 1453
			elapsed = st.reloadSession.elapsed, -- 1454
			duration = st.reloadSession.duration, -- 1455
			path = __TS__ArraySlice(st.reloadSession.path), -- 1456
			previewEffect = st.reloadSession.previewEffect, -- 1457
			nextEffect = st.reloadSession.nextEffect, -- 1458
			invalidFlash = st.reloadSession.invalidFlash -- 1459
		}, -- 1459
		craftBench = { -- 1461
			active = st.craftBench.active, -- 1462
			firstCraftDone = st.craftBench.firstCraftDone, -- 1463
			justCraftedTimer = st.craftBench.justCraftedTimer, -- 1464
			inventory = cloneRecordNum(st.craftBench.inventory), -- 1465
			recipes = cloneRecipes(st.craftBench.recipes), -- 1466
			equippedWeapon = st.craftBench.equippedWeapon -- 1467
		}, -- 1467
		archive = { -- 1469
			childCleared = st.archive.childCleared, -- 1470
			soldierCleared = st.archive.soldierCleared, -- 1471
			artifactOwned = st.archive.artifactOwned, -- 1472
			museumPhase = st.archive.museumPhase, -- 1473
			museumSeen = st.archive.museumSeen -- 1474
		}, -- 1474
		roguelike = cloneRoguelike(st.roguelike), -- 1476
		assistHintsEnabled = self.assistHintsEnabled, -- 1477
		visualMode = visualMode, -- 1478
		dataSource = "rehearsal", -- 1479
		isRehearsal = true, -- 1480
		rehearsalTag = st.tag -- 1481
	} -- 1481
end -- 1346
function DualRouteContract.prototype.applyRehearsalIntent(self, st, intent) -- 1485
	if intent.kind == "gateReunionHold" then -- 1486
		if not st.gateReunion.active or st.gateReunion.completed then -- 1487
			return false -- 1488
		end -- 1488
		if not intent.holding and st.gateReunion.holding and st.gateReunion.holdProgress > 0 and st.gateReunion.holdProgress < 1 then -- 1490
			local ____st_gateReunion_87, ____releasedAbortCount_88 = st.gateReunion, "releasedAbortCount" -- 1491
			____st_gateReunion_87[____releasedAbortCount_88] = ____st_gateReunion_87[____releasedAbortCount_88] + 1 -- 1491
			st.gateReunion.holdProgress = 0 -- 1492
		end -- 1492
		st.gateReunion.holding = intent.holding -- 1494
		return true -- 1495
	end -- 1495
	if intent.kind == "reloadOpen" then -- 1497
		self:triggerMockReload(true) -- 1498
		return true -- 1499
	end -- 1499
	if intent.kind == "reloadTapNode" then -- 1501
		if not st.reloadSession.active then -- 1502
			return false -- 1503
		end -- 1503
		if #st.reloadSession.path == 0 then -- 1505
			local ____st_reloadSession_path_89 = st.reloadSession.path -- 1506
			____st_reloadSession_path_89[#____st_reloadSession_path_89 + 1] = 0 -- 1506
		end -- 1506
		if __TS__ArrayIndexOf(st.reloadSession.path, intent.node) >= 0 then -- 1508
			st.reloadSession.invalidFlash = 0.35 -- 1509
			st.reloadSession.path = {0} -- 1510
			st.reloadSession.previewEffect = "normal" -- 1511
			return false -- 1512
		end -- 1512
		local ____st_reloadSession_path_90 = st.reloadSession.path -- 1514
		____st_reloadSession_path_90[#____st_reloadSession_path_90 + 1] = intent.node -- 1514
		st.reloadSession.previewEffect = deriveReloadEffectFromPath(st.reloadSession.path) -- 1515
		if intent.node == 8 then -- 1516
			st.reloadSession.nextEffect = st.reloadSession.previewEffect -- 1517
			st.reloadSession.active = false -- 1518
			st.reloadSession.elapsed = 0 -- 1519
			st.reloadSession.path = {} -- 1520
			st.reloadSession.firstTime = false -- 1521
			st.timeScaleOverride = nil -- 1522
		end -- 1522
		return true -- 1524
	end -- 1524
	if intent.kind == "reloadPathPreview" then -- 1526
		if not st.reloadSession.active then -- 1527
			return false -- 1528
		end -- 1528
		st.reloadSession.path = __TS__ArraySlice(intent.path) -- 1530
		st.reloadSession.previewEffect = deriveReloadEffectFromPath(intent.path) -- 1531
		return true -- 1532
	end -- 1532
	if intent.kind == "reloadPathCommit" then -- 1534
		if not st.reloadSession.active then -- 1535
			return false -- 1536
		end -- 1536
		if #intent.path < 2 then -- 1538
			st.reloadSession.invalidFlash = 0.35 -- 1539
			st.reloadSession.path = {} -- 1540
			st.reloadSession.previewEffect = "normal" -- 1541
			return false -- 1542
		end -- 1542
		local effect = deriveReloadEffectFromPath(intent.path) -- 1544
		st.reloadSession.nextEffect = effect -- 1545
		st.reloadSession.previewEffect = effect -- 1546
		st.reloadSession.path = {} -- 1547
		st.reloadSession.active = false -- 1548
		st.reloadSession.elapsed = 0 -- 1549
		st.reloadSession.firstTime = false -- 1550
		st.timeScaleOverride = nil -- 1551
		return true -- 1552
	end -- 1552
	if intent.kind == "reloadCancel" or intent.kind == "reloadUseAmmo" then -- 1554
		st.reloadSession.active = false -- 1555
		st.reloadSession.elapsed = 0 -- 1556
		st.reloadSession.path = {} -- 1557
		st.reloadSession.previewEffect = "normal" -- 1558
		st.timeScaleOverride = nil -- 1559
		return true -- 1560
	end -- 1560
	if intent.kind == "craftSubmit" then -- 1562
		if not st.craftBench.active or st.handledCraftRequestIds[intent.requestId] == true then -- 1563
			return false -- 1564
		end -- 1564
		local target -- 1566
		local i = 0 -- 1567
		do -- 1567
			i = 0 -- 1568
			while i < #st.craftBench.recipes do -- 1568
				if st.craftBench.recipes[i + 1].id == intent.recipeId then -- 1569
					target = st.craftBench.recipes[i + 1] -- 1570
					break -- 1571
				end -- 1571
				i = i + 1 -- 1568
			end -- 1568
		end -- 1568
		if target == nil or target.crafted then -- 1574
			return false -- 1575
		end -- 1575
		for mat in pairs(target.cost) do -- 1577
			if (st.craftBench.inventory[mat] or 0) < target.cost[mat] then -- 1578
				return false -- 1579
			end -- 1579
		end -- 1579
		for mat in pairs(target.cost) do -- 1582
			st.craftBench.inventory[mat] = (st.craftBench.inventory[mat] or 0) - target.cost[mat] -- 1583
		end -- 1583
		st.handledCraftRequestIds[intent.requestId] = true -- 1585
		target.crafted = true -- 1586
		st.craftBench.equippedWeapon = target.id -- 1587
		st.craftBench.justCraftedTimer = st.craftBench.firstCraftDone and 0.45 or 1 -- 1588
		st.craftBench.firstCraftDone = true -- 1589
		return true -- 1590
	end -- 1590
	if intent.kind == "craftEquip" then -- 1592
		st.craftBench.equippedWeapon = intent.weaponId -- 1593
		return true -- 1594
	end -- 1594
	if intent.kind == "craftClose" then -- 1596
		st.craftBench.active = false -- 1597
		st.backCarry.atBench = false -- 1598
		return true -- 1599
	end -- 1599
	if intent.kind == "museumInteract" then -- 1601
		if intent.target == "well_pickup" and st.archive.museumPhase == "well_open" then -- 1602
			st.archive.artifactOwned = true -- 1603
			st.archive.museumPhase = "well_reflect" -- 1604
			return true -- 1605
		end -- 1605
		if intent.target == "enter_hall" and st.archive.museumPhase == "well_reflect" then -- 1607
			st.archive.museumPhase = "hall_walk" -- 1608
			return true -- 1609
		end -- 1609
		if intent.target == "lamp_turn" and st.archive.museumPhase == "hall_walk" then -- 1611
			st.archive.museumPhase = "lamp_turn" -- 1612
			return true -- 1613
		end -- 1613
		if intent.target == "begin_return_cabinet" and st.archive.museumPhase == "lamp_turn" then -- 1615
			st.archive.museumPhase = "return_cabinet" -- 1616
			return true -- 1617
		end -- 1617
		if intent.target == "return_cabinet" then -- 1619
			st.archive.museumPhase = "done" -- 1620
			st.archive.museumSeen = true -- 1621
			return true -- 1622
		end -- 1622
		return false -- 1624
	end -- 1624
	if intent.kind == "chooseTalent" then -- 1626
		local rg = st.roguelike -- 1627
		local id = rg.offers[intent.slot + 1] -- 1628
		if id == nil then -- 1629
			return false -- 1630
		end -- 1630
		rg.ranks[id] = (rg.ranks[id] or 0) + 1 -- 1632
		rg.totalRanks = rg.totalRanks + 1 -- 1633
		if id == "vitality" then -- 1634
			rg.maxHp = rg.maxHp + 1 -- 1635
			rg.hp = rg.hp + 1 -- 1636
		end -- 1636
		rg.offers = {} -- 1638
		rg.reloadTicksNow = computeDerivedReloadTicks(rg.ranks, rg.supplies) -- 1639
		rg.invulnTicksNow = computeDerivedInvulnTicks(rg.ranks) -- 1640
		rg.craftTicksNow = computeDerivedCraftTicks(rg.ranks) -- 1641
		return true -- 1642
	end -- 1642
	return false -- 1644
end -- 1485
return ____exports -- 1485
