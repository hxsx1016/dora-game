-- [ts]: contract.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local __TS__ArrayIsArray = ____lualib.__TS__ArrayIsArray -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local ____exports = {} -- 1
local cloneRecordNum -- 1
local ____play = require("Script.watch.play") -- 20
local GATE_COUNT_END = ____play.GATE_COUNT_END -- 20
local gateCountAtTick = ____play.gateCountAtTick -- 20
function cloneRecordNum(src) -- 358
	local out = {} -- 359
	for k in pairs(src) do -- 360
		out[k] = src[k] -- 361
	end -- 361
	return out -- 363
end -- 363
local GATE_REUNION_HOLD_SECONDS = 0.6 -- 196
local DEFAULT_RELOAD_DURATION = 4 -- 197
local DEFAULT_SLOW_TIME_SCALE = 0.25 -- 198
local MAX_INTENT_LOG = 64 -- 199
local BASE_CRAFT_TICKS = 45 -- 200
local BASE_INVULN_HIT_TICKS = 42 -- 201
local NORTH_ROAD_STAGE_SPECS = {{key = "north_a", label = "山阶", isBench = false, isFinal = false}, {key = "north_b", label = "风灯工台", isBench = true, isFinal = false}, {key = "north_c", label = "破晓绝壁", isBench = false, isFinal = true}} -- 203
local ESCORT_STAGE_SPECS = { -- 209
	{key = "escort1", label = "巷路", isBench = false, isFinal = false}, -- 210
	{key = "escort2", label = "粮棚", isBench = false, isFinal = false}, -- 211
	{key = "escort3", label = "工台", isBench = true, isFinal = false}, -- 212
	{key = "escort4", label = "山道", isBench = false, isFinal = false}, -- 213
	{key = "escort5", label = "塔前", isBench = false, isFinal = true} -- 214
} -- 214
local CAMPAIGN_STAGE_SPECS = { -- 217
	{key = "s1-crossroad", label = "十字街", isBench = false, isFinal = false}, -- 218
	{key = "s2-drygoods", label = "布行", isBench = false, isFinal = false}, -- 219
	{key = "s3-archway", label = "牌楼", isBench = false, isFinal = false}, -- 220
	{key = "c1-yard", label = "候检院", isBench = false, isFinal = false}, -- 221
	{key = "c2-granary", label = "军粮棚", isBench = false, isFinal = true} -- 222
} -- 222
local function computeDerivedReloadTicks(ranks, supplies) -- 225
	local base = (supplies.quickbelt or 0) > 0 and 36 or 54 -- 226
	return base -- 227
end -- 225
local function computeDerivedInvulnTicks(ranks) -- 230
	return BASE_INVULN_HIT_TICKS + 15 * (ranks.guard or 0) -- 231
end -- 230
local function computeDerivedCraftTicks(ranks) -- 234
	return math.max(6, BASE_CRAFT_TICKS - 6 * (ranks.salvage or 0)) -- 235
end -- 234
local function buildStageNodes(specs, currentRoomKey, clearedMap) -- 238
	local curIdx = -1 -- 243
	local i = 0 -- 244
	do -- 244
		i = 0 -- 245
		while i < #specs do -- 245
			if specs[i + 1].key == currentRoomKey then -- 245
				curIdx = i -- 247
				break -- 248
			end -- 248
			i = i + 1 -- 245
		end -- 245
	end -- 245
	local out = {} -- 251
	do -- 251
		i = 0 -- 252
		while i < #specs do -- 252
			local sp = specs[i + 1] -- 253
			local byMap = clearedMap ~= nil and clearedMap[sp.key] == true -- 254
			local cleared = byMap or curIdx >= 0 and i < curIdx -- 255
			out[#out + 1] = { -- 256
				key = sp.key, -- 257
				label = sp.label, -- 258
				isBench = sp.isBench, -- 259
				isFinal = sp.isFinal, -- 260
				cleared = cleared, -- 261
				current = sp.key == currentRoomKey -- 262
			} -- 262
			i = i + 1 -- 252
		end -- 252
	end -- 252
	return out -- 265
end -- 238
local function createEmptyRoguelike() -- 268
	return { -- 269
		active = false, -- 270
		showRouteTrack = false, -- 271
		seed = 0, -- 272
		ticks = 0, -- 273
		routeTag = "", -- 274
		roomKey = "", -- 275
		offers = {}, -- 276
		ranks = {vitality = 0, reload = 0, guard = 0, craft = 0}, -- 277
		totalRanks = 0, -- 278
		hp = 3, -- 279
		maxHp = 3, -- 280
		reloadTicksNow = 54, -- 281
		invulnTicksNow = BASE_INVULN_HIT_TICKS, -- 282
		craftTicksNow = BASE_CRAFT_TICKS, -- 283
		activeReloadTicks = 0, -- 284
		activeInvulnTicks = 0, -- 285
		activeCraftTicks = 0, -- 286
		equippedWeapon = "standard_gun", -- 287
		supplies = {}, -- 288
		stages = {}, -- 289
		talentLabelHints = {} -- 290
	} -- 290
end -- 268
local function cloneRoguelike(src) -- 294
	local stages = {} -- 295
	local i = 0 -- 296
	do -- 296
		i = 0 -- 297
		while i < #src.stages do -- 297
			local s = src.stages[i + 1] -- 298
			stages[#stages + 1] = { -- 299
				key = s.key, -- 300
				label = s.label, -- 301
				isBench = s.isBench, -- 302
				isFinal = s.isFinal, -- 303
				cleared = s.cleared, -- 304
				current = s.current -- 305
			} -- 305
			i = i + 1 -- 297
		end -- 297
	end -- 297
	local hints = {} -- 308
	for k in pairs(src.talentLabelHints) do -- 309
		hints[k] = src.talentLabelHints[k] -- 310
	end -- 310
	return { -- 312
		active = src.active, -- 313
		showRouteTrack = src.showRouteTrack, -- 314
		seed = src.seed, -- 315
		ticks = src.ticks, -- 316
		routeTag = src.routeTag, -- 317
		roomKey = src.roomKey, -- 318
		offers = __TS__ArraySlice(src.offers), -- 319
		ranks = cloneRecordNum(src.ranks), -- 320
		totalRanks = src.totalRanks, -- 321
		hp = src.hp, -- 322
		maxHp = src.maxHp, -- 323
		reloadTicksNow = src.reloadTicksNow, -- 324
		invulnTicksNow = src.invulnTicksNow, -- 325
		craftTicksNow = src.craftTicksNow, -- 326
		activeReloadTicks = src.activeReloadTicks, -- 327
		activeInvulnTicks = src.activeInvulnTicks, -- 328
		activeCraftTicks = src.activeCraftTicks, -- 329
		equippedWeapon = src.equippedWeapon, -- 330
		supplies = cloneRecordNum(src.supplies), -- 331
		stages = stages, -- 332
		talentLabelHints = hints -- 333
	} -- 333
end -- 294
local function defaultRecipes() -- 337
	return {{ -- 338
		id = "guide_lantern_gun", -- 340
		name = "引路灯铳", -- 341
		desc = "以两枚木纹筹改制，增强灯纹照亮范围与余明", -- 342
		enhancedEffect = "light", -- 343
		cost = {wood_tally = 2}, -- 344
		crafted = false -- 345
	}, { -- 345
		id = "echo_gun", -- 348
		name = "回声铳", -- 349
		desc = "以一枚木纹筹与一枚铃纹筹改制，增强铃纹回声诱导", -- 350
		enhancedEffect = "echo", -- 351
		cost = {wood_tally = 1, bell_tally = 1}, -- 352
		crafted = false -- 353
	}} -- 353
end -- 337
local function cloneRecipes(list) -- 366
	local out = {} -- 367
	local i = 0 -- 368
	do -- 368
		i = 0 -- 369
		while i < #list do -- 369
			local r = list[i + 1] -- 370
			out[#out + 1] = { -- 371
				id = r.id, -- 372
				name = r.name, -- 373
				desc = r.desc, -- 374
				enhancedEffect = r.enhancedEffect, -- 375
				cost = cloneRecordNum(r.cost), -- 376
				crafted = r.crafted -- 377
			} -- 377
			i = i + 1 -- 369
		end -- 369
	end -- 369
	return out -- 380
end -- 366
local function createEmptyGateReunion() -- 383
	return { -- 384
		active = false, -- 385
		knockHeard = false, -- 386
		holdProgress = 0, -- 387
		holding = false, -- 388
		completed = false, -- 389
		releasedAbortCount = 0 -- 390
	} -- 390
end -- 383
local function createEmptyBackCarry() -- 394
	return {active = false, handInHand = false, mounting = false, atBench = false} -- 395
end -- 394
local function createEmptyReloadSession() -- 403
	return { -- 404
		active = false, -- 405
		firstTime = true, -- 406
		elapsed = 0, -- 407
		duration = DEFAULT_RELOAD_DURATION, -- 408
		path = {}, -- 409
		previewEffect = "normal", -- 410
		nextEffect = "normal", -- 411
		invalidFlash = 0 -- 412
	} -- 412
end -- 403
local function createEmptyCraftBench() -- 416
	return { -- 417
		active = false, -- 418
		firstCraftDone = false, -- 419
		justCraftedTimer = 0, -- 420
		inventory = {}, -- 421
		recipes = defaultRecipes(), -- 422
		equippedWeapon = "standard_gun" -- 423
	} -- 423
end -- 416
local function createEmptyArchive() -- 427
	return { -- 428
		childCleared = false, -- 429
		soldierCleared = false, -- 430
		artifactOwned = false, -- 431
		museumPhase = "locked", -- 432
		museumSeen = false -- 433
	} -- 433
end -- 427
local function createInitialRehearsalState(tag) -- 437
	local bench = createEmptyCraftBench() -- 438
	bench.inventory = {wood_tally = 2, bell_tally = 1} -- 439
	return { -- 440
		tag = tag, -- 441
		storyRoute = "undecided", -- 442
		countTickOverride = nil, -- 443
		countDurationOverride = nil, -- 444
		timeScaleOverride = nil, -- 445
		gateReunion = createEmptyGateReunion(), -- 446
		gateHoldArmed = true, -- 447
		gatePrevInteractHeld = false, -- 448
		backCarry = createEmptyBackCarry(), -- 449
		reloadSession = createEmptyReloadSession(), -- 450
		craftBench = bench, -- 451
		archive = createEmptyArchive(), -- 452
		roguelike = createEmptyRoguelike(), -- 453
		handledCraftRequestIds = {} -- 454
	} -- 454
end -- 437
local function asRecord(value) -- 458
	if value ~= nil and type(value) == "table" then -- 458
		return value -- 460
	end -- 460
	return nil -- 462
end -- 458
local function readNum(rec, key) -- 465
	if rec == nil then -- 465
		return nil -- 467
	end -- 467
	local v = rec[key] -- 469
	return type(v) == "number" and v or nil -- 470
end -- 465
local function readBool(rec, key) -- 473
	if rec == nil then -- 473
		return nil -- 475
	end -- 475
	local v = rec[key] -- 477
	local ____temp_0 -- 478
	if type(v) == "boolean" then -- 478
		____temp_0 = v -- 478
	else -- 478
		____temp_0 = nil -- 478
	end -- 478
	return ____temp_0 -- 478
end -- 473
local function readStr(rec, key) -- 481
	if rec == nil then -- 481
		return nil -- 483
	end -- 483
	local v = rec[key] -- 485
	return type(v) == "string" and v or nil -- 486
end -- 481
local function readNumArray(rec, key) -- 489
	if rec == nil then -- 489
		return nil -- 491
	end -- 491
	local v = rec[key] -- 493
	if not __TS__ArrayIsArray(v) then -- 493
		return nil -- 495
	end -- 495
	local out = {} -- 497
	local i = 0 -- 498
	do -- 498
		i = 0 -- 499
		while i < #v do -- 499
			if type(v[i + 1]) == "number" then -- 499
				out[#out + 1] = v[i + 1] -- 501
			end -- 501
			i = i + 1 -- 499
		end -- 499
	end -- 499
	return out -- 504
end -- 489
local function readNumMap(rec, key) -- 507
	if rec == nil then -- 507
		return nil -- 509
	end -- 509
	local obj = asRecord(rec[key]) -- 511
	if obj == nil then -- 511
		return nil -- 513
	end -- 513
	local out = {} -- 515
	for k in pairs(obj) do -- 516
		local val = obj[k] -- 517
		if type(val) == "number" then -- 517
			out[k] = val -- 519
		end -- 519
	end -- 519
	return out -- 522
end -- 507
local function parseStoryRoute(v) -- 525
	if v == "child" or v == "soldier" then -- 525
		return v -- 527
	end -- 527
	return "undecided" -- 529
end -- 525
local function parseReloadEffect(v) -- 532
	if v == "push" or v == "knockback" then -- 532
		return "knockback" -- 534
	end -- 534
	if v == "echo" or v == "light" then -- 534
		return v -- 537
	end -- 537
	return "normal" -- 539
end -- 532
local function parseMuseumPhase(v) -- 542
	if v == "well_open" or v == "well_reflect" or v == "hall_walk" or v == "lamp_turn" or v == "return_cabinet" or v == "done" then -- 542
		return v -- 551
	end -- 551
	return "locked" -- 553
end -- 542
--- 根据 3×3 路径点集合推导效果（对齐后端 reload.ts 布局）：
-- - 0 = 左下起点，8 = 右上枪机复位终点；
-- - 4 = 中心铃纹（echo，优先），2 = 右下灯纹（light），其余有效路径 = 推退（knockback）。
local function deriveReloadEffectFromPath(path) -- 561
	if #path < 2 then -- 561
		return "normal" -- 563
	end -- 563
	local hasBell = false -- 565
	local hasLamp = false -- 566
	local i = 0 -- 567
	do -- 567
		i = 0 -- 568
		while i < #path do -- 568
			if path[i + 1] == 4 then -- 568
				hasBell = true -- 570
			elseif path[i + 1] == 2 then -- 570
				hasLamp = true -- 572
			end -- 572
			i = i + 1 -- 568
		end -- 568
	end -- 568
	if hasBell then -- 568
		return "echo" -- 576
	end -- 576
	if hasLamp then -- 576
		return "light" -- 579
	end -- 579
	return "knockback" -- 581
end -- 561
local function deriveVisualMode(roomKey, phase, storyRoute, museumPhase, countProgress, reunionCompleted) -- 584
	if roomKey == "museum" or museumPhase == "well_reflect" or museumPhase == "hall_walk" or museumPhase == "lamp_turn" or museumPhase == "return_cabinet" then -- 584
		return "museum" -- 599
	end -- 599
	if roomKey == "gate" or roomKey == "city_night" and (string.find(phase, "gate-", nil, true) or 0) - 1 == 0 then -- 599
		if phase == "gate-hand" then -- 599
			return "pixel" -- 603
		end -- 603
		if phase == "gate-wait" then -- 603
			return reunionCompleted and "pixel" or "lowpoly" -- 606
		end -- 606
		if phase == "gate-count" then -- 606
			if storyRoute == "soldier" and reunionCompleted then -- 606
				return "pixel" -- 610
			end -- 610
			if countProgress <= 0 then -- 610
				return "pixel" -- 613
			end -- 613
			if countProgress >= 1 then -- 613
				return "lowpoly" -- 616
			end -- 616
			return "transition" -- 618
		end -- 618
		if phase == "gate-walk" then -- 618
			return storyRoute == "soldier" and "pixel" or (storyRoute == "child" and "lowpoly" or "pixel") -- 621
		end -- 621
		return "pixel" -- 623
	end -- 623
	if roomKey == "gatepath" or roomKey == "north_road" or roomKey == "escort1" or roomKey == "escort2" or roomKey == "escort3" or roomKey == "escort4" or roomKey == "escort5" then -- 623
		return "pixel" -- 627
	end -- 627
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" then -- 627
		if storyRoute == "child" then -- 627
			return "lowpoly" -- 631
		end -- 631
		return "pixel" -- 633
	end -- 633
	return "pixel" -- 635
end -- 584
____exports.DualRouteContract = __TS__Class() -- 638
local DualRouteContract = ____exports.DualRouteContract -- 638
DualRouteContract.name = "DualRouteContract" -- 638
function DualRouteContract.prototype.____constructor(self, canPickTalent) -- 653
	self.canPickTalent = canPickTalent -- 653
	self.source = "live" -- 639
	self.assistHintsEnabled = true -- 642
	self.livePendingCraftRequests = {} -- 644
	self.liveReleasedAbortCount = 0 -- 646
	self.liveReloadInvalidFlash = 0 -- 647
	self.liveFocusTimeScale = 1 -- 648
	self.liveArchiveCache = createEmptyArchive() -- 649
	self.intentLog = {} -- 650
end -- 653
function DualRouteContract.prototype.getDataSource(self) -- 656
	return self.source -- 657
end -- 656
function DualRouteContract.prototype.isRehearsal(self) -- 661
	return self.source == "rehearsal" and self.rehearsal ~= nil -- 662
end -- 661
function DualRouteContract.prototype.enterRehearsal(self, tag) -- 666
	if tag == nil then -- 666
		tag = "rehearsal" -- 666
	end -- 666
	self.source = "rehearsal" -- 667
	if self.rehearsal == nil then -- 667
		self.rehearsal = createInitialRehearsalState(tag) -- 669
	else -- 669
		self.rehearsal.tag = tag -- 671
	end -- 671
end -- 666
function DualRouteContract.prototype.exitRehearsal(self) -- 676
	self.source = "live" -- 677
	self.rehearsal = nil -- 678
	self.liveFocusTimeScale = 1 -- 679
end -- 676
function DualRouteContract.prototype.setFocusTimeScale(self, scale) -- 683
	self.liveFocusTimeScale = math.max( -- 684
		0.2, -- 684
		math.min(1, scale) -- 684
	) -- 684
end -- 683
function DualRouteContract.prototype.getFocusTimeScale(self) -- 687
	return self.liveFocusTimeScale -- 688
end -- 687
function DualRouteContract.prototype.ensureRehearsal(self, tag) -- 691
	if tag == nil then -- 691
		tag = "mock" -- 691
	end -- 691
	if self.source ~= "rehearsal" or self.rehearsal == nil then -- 691
		self:enterRehearsal(tag) -- 693
	end -- 693
	return self.rehearsal -- 695
end -- 691
function DualRouteContract.prototype.isAssistHintsEnabled(self) -- 698
	return self.assistHintsEnabled -- 699
end -- 698
function DualRouteContract.prototype.setAssistHintsEnabled(self, enabled) -- 702
	self.assistHintsEnabled = enabled -- 703
end -- 702
function DualRouteContract.prototype.toggleAssistHints(self) -- 706
	self.assistHintsEnabled = not self.assistHintsEnabled -- 707
	return self.assistHintsEnabled -- 708
end -- 706
function DualRouteContract.prototype.getLastSnapshot(self) -- 711
	return self.lastSnapshot -- 712
end -- 711
function DualRouteContract.prototype.peekSnapshot(self, p) -- 716
	local neutralInput = {interact = {held = false, pressed = false, released = false}} -- 717
	return self:sample(p, 0, neutralInput) -- 720
end -- 716
function DualRouteContract.prototype.getIntentLog(self) -- 723
	return self.intentLog -- 724
end -- 723
function DualRouteContract.prototype.clearIntentLog(self) -- 727
	self.intentLog = {} -- 728
end -- 727
function DualRouteContract.prototype.resetForRoom(self, p) -- 738
	self.livePendingCraftRequests = {} -- 739
	self.liveReleasedAbortCount = 0 -- 740
	self.liveReloadInvalidFlash = 0 -- 741
	self.liveFocusTimeScale = 1 -- 742
	self.liveArchiveCache = self:readLiveArchive(p) -- 743
	if self.rehearsal ~= nil then -- 743
		self.rehearsal.gateReunion = createEmptyGateReunion() -- 745
		self.rehearsal.gateHoldArmed = true -- 746
		self.rehearsal.gatePrevInteractHeld = false -- 747
		self.rehearsal.reloadSession = createEmptyReloadSession() -- 748
		self.rehearsal.craftBench.active = false -- 749
		self.rehearsal.craftBench.justCraftedTimer = 0 -- 750
		self.rehearsal.handledCraftRequestIds = {} -- 751
		self.rehearsal.timeScaleOverride = nil -- 752
	end -- 752
end -- 738
function DualRouteContract.prototype.sample(self, p, rawDt, input, events) -- 762
	local dt = p.paused and 0 or math.max(0, rawDt) -- 763
	local snap = self.source == "rehearsal" and self.rehearsal ~= nil and self:sampleRehearsal(p, dt, input, self.rehearsal) or self:sampleLive(p, dt, events) -- 764
	self.lastSnapshot = snap -- 767
	return snap -- 768
end -- 762
function DualRouteContract.prototype.submitIntent(self, p, intent) -- 776
	local allowed = intent.kind ~= "chooseTalent" or self.canPickTalent == nil or self.canPickTalent(p) -- 777
	local ____allowed_2 = allowed -- 778
	if ____allowed_2 then -- 778
		local ____temp_1 -- 778
		if self.source == "rehearsal" and self.rehearsal ~= nil then -- 778
			____temp_1 = self:applyRehearsalIntent(self.rehearsal, intent) -- 779
		else -- 779
			____temp_1 = self:forwardLiveIntent(p, intent) -- 780
		end -- 780
		____allowed_2 = ____temp_1 -- 778
	end -- 778
	local accepted = ____allowed_2 -- 778
	local ____self_intentLog_3 = self.intentLog -- 778
	____self_intentLog_3[#____self_intentLog_3 + 1] = {tick = p.ticks, source = self.source, intent = intent, accepted = accepted} -- 781
	if #self.intentLog > MAX_INTENT_LOG then -- 781
		table.remove(self.intentLog, 1) -- 788
	end -- 788
	return accepted -- 790
end -- 776
function DualRouteContract.prototype.setMockRoute(self, route) -- 795
	local st = self:ensureRehearsal("mock") -- 796
	st.storyRoute = route -- 797
end -- 795
function DualRouteContract.prototype.setMockCountTick(self, tick, duration) -- 800
	local st = self:ensureRehearsal("mock") -- 801
	st.countTickOverride = tick -- 802
	if duration ~= nil and duration > 0 then -- 802
		st.countDurationOverride = duration -- 804
	end -- 804
end -- 800
function DualRouteContract.prototype.setMockTimeScale(self, scale) -- 808
	local st = self:ensureRehearsal("mock") -- 809
	st.timeScaleOverride = scale -- 810
end -- 808
function DualRouteContract.prototype.setMockGateReunion(self, patch) -- 813
	local st = self:ensureRehearsal("mock") -- 814
	if patch.active ~= nil then -- 814
		st.gateReunion.active = patch.active -- 815
	end -- 815
	if patch.knockHeard ~= nil then -- 815
		st.gateReunion.knockHeard = patch.knockHeard -- 816
	end -- 816
	if patch.holdProgress ~= nil then -- 816
		st.gateReunion.holdProgress = math.max( -- 817
			0, -- 817
			math.min(1, patch.holdProgress) -- 817
		) -- 817
	end -- 817
	if patch.holding ~= nil then -- 817
		st.gateReunion.holding = patch.holding -- 818
	end -- 818
	if patch.completed ~= nil then -- 818
		st.gateReunion.completed = patch.completed -- 819
	end -- 819
	if patch.releasedAbortCount ~= nil then -- 819
		st.gateReunion.releasedAbortCount = patch.releasedAbortCount -- 820
	end -- 820
end -- 813
function DualRouteContract.prototype.setMockBackCarry(self, patch) -- 823
	local st = self:ensureRehearsal("mock") -- 824
	if patch.active ~= nil then -- 824
		st.backCarry.active = patch.active -- 825
	end -- 825
	if patch.handInHand ~= nil then -- 825
		st.backCarry.handInHand = patch.handInHand -- 826
	end -- 826
	if patch.mounting ~= nil then -- 826
		st.backCarry.mounting = patch.mounting -- 827
	end -- 827
	if patch.atBench ~= nil then -- 827
		st.backCarry.atBench = patch.atBench -- 828
	end -- 828
end -- 823
function DualRouteContract.prototype.triggerMockReload(self, active, options) -- 831
	local st = self:ensureRehearsal("mock") -- 835
	st.reloadSession.active = active -- 836
	if active then -- 836
		st.reloadSession.elapsed = 0 -- 838
		st.reloadSession.duration = options and options.duration or DEFAULT_RELOAD_DURATION -- 839
		st.reloadSession.path = {} -- 840
		st.reloadSession.previewEffect = "normal" -- 841
		st.reloadSession.invalidFlash = 0 -- 842
		if (options and options.firstTime) ~= nil then -- 842
			st.reloadSession.firstTime = options.firstTime -- 844
		end -- 844
		st.timeScaleOverride = options and options.slowTimeScale or DEFAULT_SLOW_TIME_SCALE -- 846
	else -- 846
		st.reloadSession.elapsed = 0 -- 848
		st.reloadSession.path = {} -- 849
		st.timeScaleOverride = nil -- 850
	end -- 850
end -- 831
function DualRouteContract.prototype.triggerMockBench(self, active, options) -- 854
	local st = self:ensureRehearsal("mock") -- 858
	st.craftBench.active = active -- 859
	st.backCarry.atBench = active -- 860
	if (options and options.inventory) ~= nil then -- 860
		st.craftBench.inventory = cloneRecordNum(options.inventory) -- 862
	end -- 862
	if (options and options.equippedWeapon) ~= nil then -- 862
		st.craftBench.equippedWeapon = options.equippedWeapon -- 865
	end -- 865
end -- 854
function DualRouteContract.prototype.setMockArchive(self, childCleared, soldierCleared, artifactOwned) -- 869
	local st = self:ensureRehearsal("mock") -- 870
	st.archive.childCleared = childCleared -- 871
	st.archive.soldierCleared = soldierCleared -- 872
	if artifactOwned ~= nil then -- 872
		st.archive.artifactOwned = artifactOwned -- 874
	end -- 874
	if childCleared and soldierCleared and st.archive.museumPhase == "locked" then -- 874
		st.archive.museumPhase = "well_open" -- 877
	elseif (not childCleared or not soldierCleared) and st.archive.museumPhase == "well_open" then -- 877
		st.archive.museumPhase = "locked" -- 879
	end -- 879
end -- 869
function DualRouteContract.prototype.enterMockMuseum(self, phase) -- 883
	local st = self:ensureRehearsal("mock") -- 884
	st.archive.museumPhase = phase -- 885
	if phase == "done" then -- 885
		st.archive.museumSeen = true -- 887
	end -- 887
	if phase == "well_reflect" or phase == "hall_walk" or phase == "lamp_turn" or phase == "return_cabinet" or phase == "done" then -- 887
		st.archive.artifactOwned = true -- 896
	end -- 896
end -- 883
function DualRouteContract.prototype.setMockRoguelike(self, patch) -- 900
	local st = self:ensureRehearsal("mock") -- 901
	local rg = st.roguelike -- 902
	local ____patch_active_14 = patch.active -- 903
	if ____patch_active_14 == nil then -- 903
		____patch_active_14 = true -- 903
	end -- 903
	rg.active = ____patch_active_14 -- 903
	if patch.showRouteTrack ~= nil then -- 903
		rg.showRouteTrack = patch.showRouteTrack -- 904
	end -- 904
	if patch.seed ~= nil then -- 904
		rg.seed = patch.seed -- 905
	end -- 905
	if patch.ticks ~= nil then -- 905
		rg.ticks = patch.ticks -- 906
	end -- 906
	if patch.routeTag ~= nil then -- 906
		rg.routeTag = patch.routeTag -- 907
	end -- 907
	if patch.roomKey ~= nil then -- 907
		rg.roomKey = patch.roomKey -- 908
	end -- 908
	if patch.clearOffers == true then -- 908
		rg.offers = {} -- 910
	elseif patch.offers ~= nil then -- 910
		rg.offers = __TS__ArraySlice(patch.offers) -- 912
	end -- 912
	if patch.ranks ~= nil then -- 912
		rg.ranks = cloneRecordNum(patch.ranks) -- 915
	end -- 915
	if patch.supplies ~= nil then -- 915
		rg.supplies = cloneRecordNum(patch.supplies) -- 918
	end -- 918
	if patch.hp ~= nil then -- 918
		rg.hp = patch.hp -- 920
	end -- 920
	if patch.maxHp ~= nil then -- 920
		rg.maxHp = patch.maxHp -- 921
	end -- 921
	if patch.equippedWeapon ~= nil then -- 921
		rg.equippedWeapon = patch.equippedWeapon -- 922
	end -- 922
	if patch.activeReloadTicks ~= nil then -- 922
		rg.activeReloadTicks = patch.activeReloadTicks -- 923
	end -- 923
	if patch.activeInvulnTicks ~= nil then -- 923
		rg.activeInvulnTicks = patch.activeInvulnTicks -- 924
	end -- 924
	if patch.activeCraftTicks ~= nil then -- 924
		rg.activeCraftTicks = patch.activeCraftTicks -- 925
	end -- 925
	if patch.stages ~= nil then -- 925
		rg.stages = __TS__ArrayMap( -- 927
			patch.stages, -- 927
			function(____, s) return __TS__ObjectAssign({}, s) end -- 927
		) -- 927
	elseif #rg.stages == 0 then -- 927
		rg.stages = buildStageNodes(ESCORT_STAGE_SPECS, rg.roomKey ~= "" and rg.roomKey or "escort1") -- 929
	end -- 929
	if patch.talentLabelHints ~= nil then -- 929
		rg.talentLabelHints = {} -- 932
		for k in pairs(patch.talentLabelHints) do -- 933
			rg.talentLabelHints[k] = patch.talentLabelHints[k] -- 934
		end -- 934
	end -- 934
	local sum = 0 -- 937
	for k in pairs(rg.ranks) do -- 938
		sum = sum + (rg.ranks[k] or 0) -- 939
	end -- 939
	rg.totalRanks = patch.totalRanks or sum -- 941
	rg.reloadTicksNow = patch.reloadTicksNow or computeDerivedReloadTicks(rg.ranks, rg.supplies) -- 942
	rg.invulnTicksNow = patch.invulnTicksNow or computeDerivedInvulnTicks(rg.ranks) -- 943
	rg.craftTicksNow = patch.craftTicksNow or computeDerivedCraftTicks(rg.ranks) -- 944
end -- 900
function DualRouteContract.prototype.sampleLive(self, p, dt, events) -- 949
	local pRec = asRecord(p) -- 950
	local runRec = asRecord(p.run) -- 951
	local ____asRecord_16 = asRecord -- 952
	local ____temp_15 -- 952
	if runRec ~= nil then -- 952
		____temp_15 = runRec.story -- 952
	else -- 952
		____temp_15 = nil -- 952
	end -- 952
	local storyRec = ____asRecord_16(____temp_15) -- 952
	if dt > 0 and self.liveReloadInvalidFlash > 0 then -- 952
		self.liveReloadInvalidFlash = math.max(0, self.liveReloadInvalidFlash - dt) -- 955
	end -- 955
	if events ~= nil and #events.rawEvents > 0 then -- 955
		local ei = 0 -- 958
		do -- 958
			ei = 0 -- 959
			while ei < #events.rawEvents do -- 959
				local ename = events.rawEvents[ei + 1].name -- 960
				if ename == "handRelease" then -- 960
					self.liveReleasedAbortCount = self.liveReleasedAbortCount + 1 -- 962
				elseif ename == "reloadInvalid" then -- 962
					self.liveReloadInvalidFlash = 0.35 -- 964
				end -- 964
				ei = ei + 1 -- 959
			end -- 959
		end -- 959
	end -- 959
	local ____temp_19 -- 970
	if pRec ~= nil and type(pRec.storyRoute) == "string" and pRec.storyRoute ~= "" then -- 970
		____temp_19 = pRec.storyRoute -- 971
	else -- 971
		local ____temp_18 -- 972
		if storyRec ~= nil and type(storyRec.route) == "string" and storyRec.route ~= "" then -- 972
			____temp_18 = storyRec.route -- 973
		else -- 973
			local ____temp_17 -- 974
			if runRec ~= nil then -- 974
				____temp_17 = runRec.storyRoute -- 974
			else -- 974
				____temp_17 = nil -- 974
			end -- 974
			____temp_18 = ____temp_17 -- 974
		end -- 974
		____temp_19 = ____temp_18 -- 972
	end -- 972
	local rawRoute = ____temp_19 -- 970
	local storyRoute = parseStoryRoute(rawRoute) -- 975
	local countElapsedTicks = readNum(pRec, "countElapsedTicks") or p.countTick -- 978
	local countDurationTicks = math.max( -- 979
		1, -- 979
		readNum(pRec, "countDurationTicks") or GATE_COUNT_END -- 979
	) -- 979
	local countNumber = gateCountAtTick(countElapsedTicks) -- 980
	local countProgress = math.max( -- 981
		0, -- 981
		math.min(1, countElapsedTicks / countDurationTicks) -- 981
	) -- 981
	local ____asRecord_21 = asRecord -- 984
	local ____temp_20 -- 984
	if pRec ~= nil then -- 984
		____temp_20 = pRec.gateReunion -- 984
	else -- 984
		____temp_20 = nil -- 984
	end -- 984
	local grRec = ____asRecord_21(____temp_20) -- 984
	local flatHold = readNum(pRec, "gateHoldProgress") -- 985
	local inGateWaitOrHand = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-wait" or p.phase == "gate-hand") -- 986
	local handTicks = readNum(pRec, "handTicks") or 0 -- 987
	local handNeedTicks = math.max( -- 988
		1, -- 988
		readNum(pRec, "handNeedTicks") or 36 -- 988
	) -- 988
	local handTied = (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-hand" -- 989
	local derivedHoldProg = handTied and 1 or (inGateWaitOrHand and math.max( -- 990
		0, -- 990
		math.min(1, handTicks / handNeedTicks) -- 990
	) or 0) -- 990
	local ____readBool_result_22 = readBool(grRec, "active") -- 992
	if ____readBool_result_22 == nil then -- 992
		____readBool_result_22 = inGateWaitOrHand -- 992
	end -- 992
	local ____readBool_result_23 = readBool(grRec, "knockHeard") -- 993
	if ____readBool_result_23 == nil then -- 993
		____readBool_result_23 = inGateWaitOrHand and p.knocks >= 1 -- 993
	end -- 993
	local ____math_max_result_26 = math.max( -- 994
		0, -- 994
		math.min( -- 994
			1, -- 994
			readNum(grRec, "holdProgress") or flatHold or derivedHoldProg -- 994
		) -- 994
	) -- 994
	local ____readBool_result_24 = readBool(grRec, "holding") -- 995
	if ____readBool_result_24 == nil then -- 995
		____readBool_result_24 = inGateWaitOrHand and not handTied and handTicks > 0 -- 995
	end -- 995
	local ____readBool_result_25 = readBool(grRec, "completed") -- 996
	if ____readBool_result_25 == nil then -- 996
		____readBool_result_25 = handTied -- 996
	end -- 996
	local gateReunion = { -- 991
		active = ____readBool_result_22, -- 992
		knockHeard = ____readBool_result_23, -- 993
		holdProgress = ____math_max_result_26, -- 994
		holding = ____readBool_result_24, -- 995
		completed = ____readBool_result_25, -- 996
		releasedAbortCount = readNum(grRec, "releasedAbortCount") or self.liveReleasedAbortCount -- 997
	} -- 997
	local ____asRecord_28 = asRecord -- 1001
	local ____temp_27 -- 1001
	if pRec ~= nil then -- 1001
		____temp_27 = pRec.backCarry -- 1001
	else -- 1001
		____temp_27 = nil -- 1001
	end -- 1001
	local bcRec = ____asRecord_28(____temp_27) -- 1001
	local ____asRecord_30 = asRecord -- 1002
	local ____temp_29 -- 1002
	if pRec ~= nil then -- 1002
		____temp_29 = pRec.craftBench -- 1002
	else -- 1002
		____temp_29 = nil -- 1002
	end -- 1002
	local cbRecEarly = ____asRecord_30(____temp_29) -- 1002
	local ____readBool_result_31 = readBool(cbRecEarly, "active") -- 1003
	if ____readBool_result_31 == nil then -- 1003
		____readBool_result_31 = false -- 1003
	end -- 1003
	local benchActiveLive = ____readBool_result_31 -- 1003
	local ____readBool_result_32 = readBool(pRec, "carryOn") -- 1004
	if ____readBool_result_32 == nil then -- 1004
		____readBool_result_32 = readBool(storyRec, "carry") -- 1004
	end -- 1004
	local ____readBool_result_32_33 = ____readBool_result_32 -- 1004
	if ____readBool_result_32_33 == nil then -- 1004
		____readBool_result_32_33 = false -- 1004
	end -- 1004
	local carryOn = ____readBool_result_32_33 -- 1004
	local handInHandLive = handTied or (p.room.key == "gatepath" or p.room.key == "north_road" and not p.northBenchRestDone) and not carryOn -- 1005
	local ____readBool_result_34 = readBool(bcRec, "active") -- 1008
	if ____readBool_result_34 == nil then -- 1008
		____readBool_result_34 = carryOn -- 1008
	end -- 1008
	local ____readBool_result_35 = readBool(bcRec, "handInHand") -- 1009
	if ____readBool_result_35 == nil then -- 1009
		____readBool_result_35 = handInHandLive -- 1009
	end -- 1009
	local ____readBool_result_36 = readBool(bcRec, "mounting") -- 1010
	if ____readBool_result_36 == nil then -- 1010
		____readBool_result_36 = p.room.key == "gatepath" and carryOn -- 1010
	end -- 1010
	local ____readBool_result_37 = readBool(bcRec, "atBench") -- 1011
	if ____readBool_result_37 == nil then -- 1011
		____readBool_result_37 = benchActiveLive -- 1011
	end -- 1011
	local backCarry = {active = ____readBool_result_34, handInHand = ____readBool_result_35, mounting = ____readBool_result_36, atBench = ____readBool_result_37} -- 1007
	local ____asRecord_39 = asRecord -- 1015
	local ____temp_38 -- 1015
	if pRec ~= nil then -- 1015
		____temp_38 = pRec.reloadSession -- 1015
	else -- 1015
		____temp_38 = nil -- 1015
	end -- 1015
	local rsRec = ____asRecord_39(____temp_38) -- 1015
	local ____readBool_result_40 = readBool(pRec, "reloadOpen") -- 1016
	if ____readBool_result_40 == nil then -- 1016
		____readBool_result_40 = false -- 1016
	end -- 1016
	local reloadOpenLive = ____readBool_result_40 -- 1016
	local ____readBool_result_41 = readBool(rsRec, "active") -- 1017
	if ____readBool_result_41 == nil then -- 1017
		____readBool_result_41 = reloadOpenLive -- 1017
	end -- 1017
	local reloadActive = ____readBool_result_41 -- 1017
	local reloadAnswerTicks = readNum(pRec, "reloadAnswerTicks") or 0 -- 1018
	local reloadTryCount = readNum(pRec, "reloadTryCount") or 0 -- 1019
	local livePath = readNumArray(rsRec, "path") or readNumArray(pRec, "reloadPath") or ({}) -- 1020
	local ____temp_44 -- 1021
	if rsRec ~= nil and rsRec.nextEffect ~= nil then -- 1021
		____temp_44 = rsRec.nextEffect -- 1022
	else -- 1022
		local ____temp_43 -- 1023
		if pRec ~= nil and pRec.reloadPendingEffect ~= nil then -- 1023
			____temp_43 = pRec.reloadPendingEffect -- 1024
		else -- 1024
			local ____temp_42 -- 1025
			if pRec ~= nil then -- 1025
				____temp_42 = pRec.nextEffect -- 1025
			else -- 1025
				____temp_42 = nil -- 1025
			end -- 1025
			____temp_43 = ____temp_42 -- 1025
		end -- 1025
		____temp_44 = ____temp_43 -- 1023
	end -- 1023
	local liveNextRaw = ____temp_44 -- 1021
	local livePreview = rsRec ~= nil and rsRec.previewEffect ~= nil and parseReloadEffect(rsRec.previewEffect) or (reloadActive and deriveReloadEffectFromPath(livePath) or "normal") -- 1026
	local ____temp_45 -- 1030
	if pRec ~= nil then -- 1030
		____temp_45 = pRec.reloadNeedTicks -- 1030
	else -- 1030
		____temp_45 = nil -- 1030
	end -- 1030
	local needTicksFn = ____temp_45 -- 1030
	local liveReloadDuration = type(needTicksFn) == "function" and math.max( -- 1031
		0.5, -- 1032
		needTicksFn(p) / 60 -- 1032
	) or DEFAULT_RELOAD_DURATION -- 1032
	local ____readBool_result_46 = readBool(rsRec, "firstTime") -- 1036
	if ____readBool_result_46 == nil then -- 1036
		____readBool_result_46 = reloadTryCount <= 1 -- 1036
	end -- 1036
	local reloadSession = { -- 1034
		active = reloadActive, -- 1035
		firstTime = ____readBool_result_46, -- 1036
		elapsed = readNum(rsRec, "elapsed") or reloadAnswerTicks / 60, -- 1037
		duration = math.max( -- 1038
			0.01, -- 1038
			readNum(rsRec, "duration") or liveReloadDuration -- 1038
		), -- 1038
		path = livePath, -- 1039
		previewEffect = livePreview, -- 1040
		nextEffect = parseReloadEffect(liveNextRaw), -- 1041
		invalidFlash = readNum(rsRec, "invalidFlash") or self.liveReloadInvalidFlash -- 1042
	} -- 1042
	local rawScale = readNum(pRec, "timeScale") or readNum(runRec, "timeScale") -- 1045
	local baseScale = rawScale ~= nil and rawScale >= 0 and rawScale or (reloadActive and DEFAULT_SLOW_TIME_SCALE or 1) -- 1046
	local timeScale = math.min(baseScale, self.liveFocusTimeScale) -- 1049
	local ____asRecord_48 = asRecord -- 1052
	local ____temp_47 -- 1052
	if pRec ~= nil then -- 1052
		____temp_47 = pRec.craftBench -- 1052
	else -- 1052
		____temp_47 = nil -- 1052
	end -- 1052
	local cbRec = ____asRecord_48(____temp_47) -- 1052
	local craftBench = self:readLiveCraftBench(cbRec, pRec, runRec) -- 1053
	local archive = self:readLiveArchive(p) -- 1056
	self.liveArchiveCache = archive -- 1057
	local roguelike = self:readLiveRoguelike(p, pRec, runRec, storyRec) -- 1060
	local visualMode = deriveVisualMode( -- 1062
		p.room.key, -- 1063
		p.phase, -- 1064
		storyRoute, -- 1065
		"locked", -- 1066
		countProgress, -- 1067
		gateReunion.completed -- 1068
	) -- 1068
	return { -- 1071
		storyRoute = storyRoute, -- 1072
		countElapsedTicks = countElapsedTicks, -- 1073
		countDurationTicks = countDurationTicks, -- 1074
		countNumber = countNumber, -- 1075
		countProgress = countProgress, -- 1076
		gateReunion = gateReunion, -- 1077
		backCarry = backCarry, -- 1078
		timeScale = timeScale, -- 1079
		reloadSession = reloadSession, -- 1080
		craftBench = craftBench, -- 1081
		archive = archive, -- 1082
		roguelike = roguelike, -- 1083
		assistHintsEnabled = self.assistHintsEnabled, -- 1084
		visualMode = visualMode, -- 1085
		dataSource = "live", -- 1086
		isRehearsal = false, -- 1087
		rehearsalTag = "" -- 1088
	} -- 1088
end -- 949
function DualRouteContract.prototype.readLiveRoguelike(self, p, pRec, runRec, storyRec) -- 1092
	local roomKey = p.room.key -- 1098
	local isNorthRoad = roomKey == "north_road" -- 1099
	local isEscort = (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or isNorthRoad -- 1100
	local ____opt_49 = p.room.campaign -- 1100
	local campChapter = ____opt_49 and ____opt_49.chapter -- 1101
	local isCampaignRun = p.isCampaign and (campChapter == "S" or campChapter == "C") -- 1102
	local rawOffers = p:getStoryTalentOffers() -- 1104
	local offers = {} -- 1105
	local i = 0 -- 1106
	do -- 1106
		i = 0 -- 1107
		while i < #rawOffers do -- 1107
			offers[#offers + 1] = rawOffers[i + 1] -- 1108
			i = i + 1 -- 1107
		end -- 1107
	end -- 1107
	local ranks = {} -- 1110
	local srcRanks = p:getStoryTalentRanks() -- 1111
	local totalRanks = 0 -- 1112
	if srcRanks ~= nil then -- 1112
		for k in pairs(srcRanks) do -- 1114
			local v = srcRanks[k] -- 1115
			if type(v) == "number" and v > 0 then -- 1115
				ranks[k] = v -- 1117
				totalRanks = totalRanks + v -- 1118
			end -- 1118
		end -- 1118
	end -- 1118
	local inv = p.run.inventory -- 1123
	local supplies = { -- 1124
		wood = inv.wood or 0, -- 1125
		bell = inv.bell or 0, -- 1126
		shield = inv.shield or 0, -- 1127
		wedge = inv.wedge or 0, -- 1128
		ammo = inv.ammo or 0, -- 1129
		scrap = inv.scrap or 0, -- 1130
		pass = inv.pass or 0, -- 1131
		quickbelt = inv.quickbelt or 0 -- 1132
	} -- 1132
	local ____asRecord_52 = asRecord -- 1135
	local ____temp_51 -- 1135
	if storyRec ~= nil then -- 1135
		____temp_51 = storyRec.segments -- 1135
	else -- 1135
		____temp_51 = nil -- 1135
	end -- 1135
	local clearedSegs = ____asRecord_52(____temp_51) -- 1135
	local stages = {} -- 1136
	local showRouteTrack = false -- 1137
	if isNorthRoad then -- 1137
		local relX = p.player.x - p.ox -- 1139
		local segKey = relX >= 3600 and "north_c" or (relX >= 1800 and "north_b" or "north_a") -- 1140
		stages = buildStageNodes(NORTH_ROAD_STAGE_SPECS, segKey, clearedSegs) -- 1141
		showRouteTrack = true -- 1142
	elseif isEscort then -- 1142
		stages = buildStageNodes(ESCORT_STAGE_SPECS, roomKey, clearedSegs) -- 1144
		showRouteTrack = true -- 1145
	elseif isCampaignRun then -- 1145
		stages = buildStageNodes(CAMPAIGN_STAGE_SPECS, roomKey) -- 1147
		showRouteTrack = true -- 1148
	end -- 1148
	local explicitActive = readBool(pRec, "roguelikeActive") == true or readBool(runRec, "roguelikeActive") == true -- 1151
	local active = explicitActive or isEscort or isCampaignRun or #offers > 0 or totalRanks > 0 -- 1153
	local talentLabelHints = {} -- 1155
	local ____asRecord_54 = asRecord -- 1156
	local ____temp_53 -- 1156
	if pRec ~= nil then -- 1156
		____temp_53 = pRec.talentMeta -- 1156
	else -- 1156
		____temp_53 = nil -- 1156
	end -- 1156
	local ____asRecord_54_result_57 = ____asRecord_54(____temp_53) -- 1156
	if ____asRecord_54_result_57 == nil then -- 1156
		local ____asRecord_56 = asRecord -- 1157
		local ____temp_55 -- 1157
		if runRec ~= nil then -- 1157
			____temp_55 = runRec.talentMeta -- 1157
		else -- 1157
			____temp_55 = nil -- 1157
		end -- 1157
		____asRecord_54_result_57 = ____asRecord_56(____temp_55) -- 1156
	end -- 1156
	local rawMeta = ____asRecord_54_result_57 -- 1156
	if rawMeta ~= nil then -- 1156
		for k in pairs(rawMeta) do -- 1159
			local v = rawMeta[k] -- 1160
			if type(v) == "string" then -- 1160
				talentLabelHints[k] = v -- 1162
			else -- 1162
				local obj = asRecord(v) -- 1164
				local n = readStr(obj, "name") -- 1165
				local d = readStr(obj, "desc") -- 1166
				if n ~= nil then -- 1166
					talentLabelHints[k] = d ~= nil and d ~= "" and (n .. "·") .. d or n -- 1168
				end -- 1168
			end -- 1168
		end -- 1168
	end -- 1168
	local reloadTicksNow = computeDerivedReloadTicks(ranks, supplies) -- 1174
	local invulnTicksNow = computeDerivedInvulnTicks(ranks) -- 1175
	local craftTicksNow = computeDerivedCraftTicks(ranks) -- 1176
	return { -- 1178
		active = active, -- 1179
		showRouteTrack = showRouteTrack, -- 1180
		seed = p.run.seed, -- 1181
		ticks = p.run.ticks, -- 1182
		routeTag = p.run.route, -- 1183
		roomKey = roomKey, -- 1184
		offers = offers, -- 1185
		ranks = ranks, -- 1186
		totalRanks = totalRanks, -- 1187
		hp = p.hp, -- 1188
		maxHp = p.maxHp, -- 1189
		reloadTicksNow = reloadTicksNow, -- 1190
		invulnTicksNow = invulnTicksNow, -- 1191
		craftTicksNow = craftTicksNow, -- 1192
		activeReloadTicks = readNum(pRec, "reloadT") or 0, -- 1193
		activeInvulnTicks = readNum(pRec, "invulnT") or 0, -- 1194
		activeCraftTicks = readNum(pRec, "craftT") or 0, -- 1195
		equippedWeapon = p.equippedWeapon ~= "" and p.equippedWeapon or "standard_gun", -- 1196
		supplies = supplies, -- 1197
		stages = stages, -- 1198
		talentLabelHints = talentLabelHints -- 1199
	} -- 1199
end -- 1092
function DualRouteContract.prototype.readLiveCraftBench(self, cbRec, pRec, runRec) -- 1203
	local recipes = defaultRecipes() -- 1208
	if cbRec ~= nil and __TS__ArrayIsArray(cbRec.recipes) then -- 1208
		local rawList = cbRec.recipes -- 1210
		local parsed = {} -- 1211
		local i = 0 -- 1212
		do -- 1212
			i = 0 -- 1213
			while i < #rawList do -- 1213
				do -- 1213
					local item = asRecord(rawList[i + 1]) -- 1214
					if item == nil then -- 1214
						goto __continue181 -- 1216
					end -- 1216
					local id = readStr(item, "id") -- 1218
					local name = readStr(item, "name") -- 1219
					if id == nil or name == nil then -- 1219
						goto __continue181 -- 1221
					end -- 1221
					local ____id_59 = id -- 1224
					local ____name_60 = name -- 1225
					local ____temp_61 = readStr(item, "desc") or "" -- 1226
					local ____parseReloadEffect_result_62 = parseReloadEffect(item.enhancedEffect) -- 1227
					local ____temp_63 = readNumMap(item, "cost") or ({}) -- 1228
					local ____readBool_result_58 = readBool(item, "crafted") -- 1229
					if ____readBool_result_58 == nil then -- 1229
						____readBool_result_58 = false -- 1229
					end -- 1229
					parsed[#parsed + 1] = { -- 1223
						id = ____id_59, -- 1224
						name = ____name_60, -- 1225
						desc = ____temp_61, -- 1226
						enhancedEffect = ____parseReloadEffect_result_62, -- 1227
						cost = ____temp_63, -- 1228
						crafted = ____readBool_result_58 -- 1229
					} -- 1229
				end -- 1229
				::__continue181:: -- 1229
				i = i + 1 -- 1213
			end -- 1213
		end -- 1213
		if #parsed > 0 then -- 1213
			local ____readBool_result_64 = readBool(cbRec, "active") -- 1234
			if ____readBool_result_64 == nil then -- 1234
				____readBool_result_64 = false -- 1234
			end -- 1234
			local ____readBool_result_65 = readBool(cbRec, "firstCraftDone") -- 1235
			if ____readBool_result_65 == nil then -- 1235
				____readBool_result_65 = false -- 1235
			end -- 1235
			return { -- 1233
				active = ____readBool_result_64, -- 1234
				firstCraftDone = ____readBool_result_65, -- 1235
				justCraftedTimer = readNum(cbRec, "justCraftedTimer") or 0, -- 1236
				inventory = readNumMap(cbRec, "inventory") or readNumMap(pRec, "inventory") or ({}), -- 1237
				recipes = parsed, -- 1238
				equippedWeapon = readStr(cbRec, "equippedWeapon") or readStr(pRec, "equippedWeapon") or "standard_gun" -- 1239
			} -- 1239
		end -- 1239
	end -- 1239
	local ____readBool_result_66 = readBool(cbRec, "active") -- 1244
	if ____readBool_result_66 == nil then -- 1244
		____readBool_result_66 = false -- 1244
	end -- 1244
	local ____readBool_result_67 = readBool(cbRec, "firstCraftDone") -- 1245
	if ____readBool_result_67 == nil then -- 1245
		____readBool_result_67 = false -- 1245
	end -- 1245
	return { -- 1243
		active = ____readBool_result_66, -- 1244
		firstCraftDone = ____readBool_result_67, -- 1245
		justCraftedTimer = readNum(cbRec, "justCraftedTimer") or 0, -- 1246
		inventory = readNumMap(cbRec, "inventory") or readNumMap(pRec, "inventory") or readNumMap(runRec, "craftInventory") or ({}), -- 1247
		recipes = recipes, -- 1248
		equippedWeapon = readStr(cbRec, "equippedWeapon") or readStr(pRec, "equippedWeapon") or "standard_gun" -- 1249
	} -- 1249
end -- 1203
function DualRouteContract.prototype.readLiveArchive(self, p) -- 1253
	local pRec = asRecord(p) -- 1254
	local runRec = asRecord(p.run) -- 1255
	local ____asRecord_69 = asRecord -- 1256
	local ____temp_68 -- 1256
	if pRec ~= nil then -- 1256
		____temp_68 = pRec.archive -- 1256
	else -- 1256
		____temp_68 = nil -- 1256
	end -- 1256
	local ____asRecord_69_result_72 = ____asRecord_69(____temp_68) -- 1256
	if ____asRecord_69_result_72 == nil then -- 1256
		local ____asRecord_71 = asRecord -- 1257
		local ____temp_70 -- 1257
		if runRec ~= nil then -- 1257
			____temp_70 = runRec.archive -- 1257
		else -- 1257
			____temp_70 = nil -- 1257
		end -- 1257
		____asRecord_69_result_72 = ____asRecord_71(____temp_70) -- 1256
	end -- 1256
	local archRec = ____asRecord_69_result_72 -- 1256
	local ____readBool_result_73 = readBool(archRec, "childCleared") -- 1259
	if ____readBool_result_73 == nil then -- 1259
		____readBool_result_73 = readBool(pRec, "childCleared") -- 1259
	end -- 1259
	local ____readBool_result_73_74 = ____readBool_result_73 -- 1259
	if ____readBool_result_73_74 == nil then -- 1259
		____readBool_result_73_74 = false -- 1259
	end -- 1259
	local childCleared = ____readBool_result_73_74 -- 1259
	local ____readBool_result_75 = readBool(archRec, "soldierCleared") -- 1260
	if ____readBool_result_75 == nil then -- 1260
		____readBool_result_75 = readBool(pRec, "soldierCleared") -- 1260
	end -- 1260
	local ____readBool_result_75_76 = ____readBool_result_75 -- 1260
	if ____readBool_result_75_76 == nil then -- 1260
		____readBool_result_75_76 = false -- 1260
	end -- 1260
	local soldierCleared = ____readBool_result_75_76 -- 1260
	local ____readBool_result_77 = readBool(archRec, "artifactOwned") -- 1261
	if ____readBool_result_77 == nil then -- 1261
		____readBool_result_77 = readBool(pRec, "artifactOwned") -- 1261
	end -- 1261
	local ____readBool_result_77_78 = ____readBool_result_77 -- 1261
	if ____readBool_result_77_78 == nil then -- 1261
		____readBool_result_77_78 = false -- 1261
	end -- 1261
	local artifactOwned = ____readBool_result_77_78 -- 1261
	local ____temp_80 -- 1262
	if archRec ~= nil and archRec.museumPhase ~= nil then -- 1262
		____temp_80 = archRec.museumPhase -- 1263
	else -- 1263
		local ____temp_79 -- 1264
		if pRec ~= nil then -- 1264
			____temp_79 = pRec.museumPhase -- 1264
		else -- 1264
			____temp_79 = nil -- 1264
		end -- 1264
		____temp_80 = ____temp_79 -- 1264
	end -- 1264
	local rawPhase = ____temp_80 -- 1262
	local museumPhase = parseMuseumPhase(rawPhase) -- 1265
	local ____readBool_result_81 = readBool(archRec, "museumSeen") -- 1266
	if ____readBool_result_81 == nil then -- 1266
		____readBool_result_81 = readBool(pRec, "museumSeen") -- 1266
	end -- 1266
	local ____readBool_result_81_82 = ____readBool_result_81 -- 1266
	if ____readBool_result_81_82 == nil then -- 1266
		____readBool_result_81_82 = false -- 1266
	end -- 1266
	local museumSeen = ____readBool_result_81_82 -- 1266
	local livePhase = p.phase -- 1275
	if p.room.key == "museum" then -- 1275
		if livePhase == "museum-cabinet" then -- 1275
			museumPhase = p.run.source ~= "chapter" and museumPhase == "well_reflect" and "well_reflect" or "hall_walk" -- 1278
		elseif livePhase == "museum-hall" or livePhase == "museum-lamp" then -- 1278
			museumPhase = "hall_walk" -- 1280
		elseif livePhase == "museum-return" then -- 1280
			museumPhase = "lamp_turn" -- 1282
		elseif livePhase == "museum-knock" or livePhase == "museum-done" then -- 1282
			museumPhase = "return_cabinet" -- 1284
		end -- 1284
	elseif (p.room.key == "prologue" or p.room.key == "city_night") and museumPhase == "locked" and childCleared and soldierCleared and not museumSeen then -- 1284
		local backendWellOpen = readBool(pRec, "wellOpen") == true -- 1287
		local hasBackendWell = readNum(pRec, "wellX") ~= nil -- 1288
		if backendWellOpen or livePhase == "prologue-well" or artifactOwned and hasBackendWell then -- 1288
			museumPhase = "well_open" -- 1290
		end -- 1290
	end -- 1290
	return { -- 1294
		childCleared = childCleared, -- 1295
		soldierCleared = soldierCleared, -- 1296
		artifactOwned = artifactOwned, -- 1297
		museumPhase = museumPhase, -- 1298
		museumSeen = museumSeen -- 1299
	} -- 1299
end -- 1253
function DualRouteContract.prototype.forwardLiveIntent(self, p, intent) -- 1303
	if intent.kind == "craftSubmit" then -- 1303
		if self.livePendingCraftRequests[intent.requestId] == true then -- 1303
			return false -- 1306
		end -- 1306
		self.livePendingCraftRequests[intent.requestId] = true -- 1308
	end -- 1308
	local pRec = asRecord(p) -- 1310
	if pRec == nil then -- 1310
		return false -- 1312
	end -- 1312
	local handler = pRec.submitFeIntent -- 1314
	if type(handler) == "function" then -- 1314
		local fn = handler -- 1316
		local result = fn(p, intent) -- 1317
		if result ~= false then -- 1317
			return true -- 1319
		end -- 1319
		if intent.kind == "museumInteract" and intent.target == "well_pickup" then -- 1319
			local wellRes = fn(p, {kind = "wellPick"}) -- 1323
			return wellRes ~= false -- 1324
		end -- 1324
		return false -- 1326
	end -- 1326
	if intent.kind == "chooseTalent" then -- 1326
		local choose = pRec.chooseTalent -- 1329
		if type(choose) == "function" then -- 1329
			return choose(p, intent.slot) == true -- 1331
		end -- 1331
	end -- 1331
	local tapNode = pRec.reloadTapNode -- 1335
	if type(tapNode) == "function" then -- 1335
		local fn = tapNode -- 1337
		if intent.kind == "reloadTapNode" then -- 1337
			fn(p, intent.node) -- 1339
			return true -- 1340
		end -- 1340
		if intent.kind == "reloadPathCommit" and #intent.path > 0 then -- 1340
			local i = 0 -- 1343
			do -- 1343
				i = 0 -- 1344
				while i < #intent.path do -- 1344
					do -- 1344
						if i == 0 and intent.path[i + 1] == 0 then -- 1344
							goto __continue206 -- 1346
						end -- 1346
						fn(p, intent.path[i + 1]) -- 1348
					end -- 1348
					::__continue206:: -- 1348
					i = i + 1 -- 1344
				end -- 1344
			end -- 1344
			return true -- 1350
		end -- 1350
	end -- 1350
	return false -- 1353
end -- 1303
function DualRouteContract.prototype.sampleRehearsal(self, p, dt, input, st) -- 1358
	local countElapsedTicks = st.countTickOverride ~= nil and st.countTickOverride or p.countTick -- 1359
	local countDurationTicks = math.max(1, st.countDurationOverride or GATE_COUNT_END) -- 1360
	local countNumber = gateCountAtTick(countElapsedTicks) -- 1361
	local countProgress = math.max( -- 1362
		0, -- 1362
		math.min(1, countElapsedTicks / countDurationTicks) -- 1362
	) -- 1362
	if p.room.key == "gate" and p.phase == "gate-count" and st.storyRoute == "soldier" then -- 1362
		if countElapsedTicks < countDurationTicks then -- 1362
			st.gateReunion.active = false -- 1367
			st.gateReunion.knockHeard = false -- 1368
			st.gateReunion.holding = false -- 1369
			st.gateReunion.holdProgress = 0 -- 1370
			st.gateHoldArmed = not input.interact.held -- 1371
			st.gatePrevInteractHeld = input.interact.held -- 1372
		elseif not st.gateReunion.completed then -- 1372
			st.gateReunion.active = true -- 1374
			st.gateReunion.knockHeard = true -- 1375
			if not st.gateHoldArmed and not input.interact.held then -- 1375
				st.gateHoldArmed = true -- 1377
			end -- 1377
			if dt > 0 then -- 1377
				if st.gateHoldArmed and input.interact.held then -- 1377
					st.gateReunion.holding = true -- 1381
					st.gateReunion.holdProgress = math.min(1, st.gateReunion.holdProgress + dt / GATE_REUNION_HOLD_SECONDS) -- 1382
					if st.gateReunion.holdProgress >= 1 then -- 1382
						st.gateReunion.holdProgress = 1 -- 1387
						st.gateReunion.holding = false -- 1388
						st.gateReunion.completed = true -- 1389
						st.backCarry.handInHand = true -- 1390
					end -- 1390
				else -- 1390
					if st.gateReunion.holding and st.gateReunion.holdProgress > 0 and st.gateReunion.holdProgress < 1 then -- 1390
						local ____st_gateReunion_83, ____releasedAbortCount_84 = st.gateReunion, "releasedAbortCount" -- 1390
						____st_gateReunion_83[____releasedAbortCount_84] = ____st_gateReunion_83[____releasedAbortCount_84] + 1 -- 1394
					end -- 1394
					st.gateReunion.holding = false -- 1396
					st.gateReunion.holdProgress = 0 -- 1397
				end -- 1397
			end -- 1397
			st.gatePrevInteractHeld = input.interact.held -- 1400
		end -- 1400
	end -- 1400
	if st.reloadSession.active and dt > 0 then -- 1400
		local ____st_reloadSession_85, ____elapsed_86 = st.reloadSession, "elapsed" -- 1400
		____st_reloadSession_85[____elapsed_86] = ____st_reloadSession_85[____elapsed_86] + dt -- 1406
		if st.reloadSession.invalidFlash > 0 then -- 1406
			st.reloadSession.invalidFlash = math.max(0, st.reloadSession.invalidFlash - dt) -- 1408
		end -- 1408
		if st.reloadSession.elapsed >= st.reloadSession.duration then -- 1408
			st.reloadSession.active = false -- 1411
			st.reloadSession.elapsed = 0 -- 1412
			st.reloadSession.path = {} -- 1413
			st.reloadSession.previewEffect = "normal" -- 1414
			st.reloadSession.nextEffect = "normal" -- 1415
			st.reloadSession.firstTime = false -- 1416
			st.timeScaleOverride = nil -- 1417
		end -- 1417
	end -- 1417
	if st.craftBench.justCraftedTimer > 0 and dt > 0 then -- 1417
		st.craftBench.justCraftedTimer = math.max(0, st.craftBench.justCraftedTimer - dt) -- 1423
	end -- 1423
	local baseScale = st.timeScaleOverride ~= nil and math.max(0, st.timeScaleOverride) or (st.reloadSession.active and DEFAULT_SLOW_TIME_SCALE or 1) -- 1426
	local timeScale = st.timeScaleOverride ~= nil and baseScale or math.min(baseScale, self.liveFocusTimeScale) -- 1429
	local visualMode = deriveVisualMode( -- 1433
		p.room.key, -- 1434
		p.phase, -- 1435
		st.storyRoute, -- 1436
		st.archive.museumPhase, -- 1437
		countProgress, -- 1438
		st.gateReunion.completed -- 1439
	) -- 1439
	return { -- 1442
		storyRoute = st.storyRoute, -- 1443
		countElapsedTicks = countElapsedTicks, -- 1444
		countDurationTicks = countDurationTicks, -- 1445
		countNumber = countNumber, -- 1446
		countProgress = countProgress, -- 1447
		gateReunion = { -- 1448
			active = st.gateReunion.active, -- 1449
			knockHeard = st.gateReunion.knockHeard, -- 1450
			holdProgress = st.gateReunion.holdProgress, -- 1451
			holding = st.gateReunion.holding, -- 1452
			completed = st.gateReunion.completed, -- 1453
			releasedAbortCount = st.gateReunion.releasedAbortCount -- 1454
		}, -- 1454
		backCarry = {active = st.backCarry.active, handInHand = st.backCarry.handInHand, mounting = st.backCarry.mounting, atBench = st.backCarry.atBench}, -- 1456
		timeScale = timeScale, -- 1462
		reloadSession = { -- 1463
			active = st.reloadSession.active, -- 1464
			firstTime = st.reloadSession.firstTime, -- 1465
			elapsed = st.reloadSession.elapsed, -- 1466
			duration = st.reloadSession.duration, -- 1467
			path = __TS__ArraySlice(st.reloadSession.path), -- 1468
			previewEffect = st.reloadSession.previewEffect, -- 1469
			nextEffect = st.reloadSession.nextEffect, -- 1470
			invalidFlash = st.reloadSession.invalidFlash -- 1471
		}, -- 1471
		craftBench = { -- 1473
			active = st.craftBench.active, -- 1474
			firstCraftDone = st.craftBench.firstCraftDone, -- 1475
			justCraftedTimer = st.craftBench.justCraftedTimer, -- 1476
			inventory = cloneRecordNum(st.craftBench.inventory), -- 1477
			recipes = cloneRecipes(st.craftBench.recipes), -- 1478
			equippedWeapon = st.craftBench.equippedWeapon -- 1479
		}, -- 1479
		archive = { -- 1481
			childCleared = st.archive.childCleared, -- 1482
			soldierCleared = st.archive.soldierCleared, -- 1483
			artifactOwned = st.archive.artifactOwned, -- 1484
			museumPhase = st.archive.museumPhase, -- 1485
			museumSeen = st.archive.museumSeen -- 1486
		}, -- 1486
		roguelike = cloneRoguelike(st.roguelike), -- 1488
		assistHintsEnabled = self.assistHintsEnabled, -- 1489
		visualMode = visualMode, -- 1490
		dataSource = "rehearsal", -- 1491
		isRehearsal = true, -- 1492
		rehearsalTag = st.tag -- 1493
	} -- 1493
end -- 1358
function DualRouteContract.prototype.applyRehearsalIntent(self, st, intent) -- 1497
	if intent.kind == "gateReunionHold" then -- 1497
		if not st.gateReunion.active or st.gateReunion.completed then -- 1497
			return false -- 1500
		end -- 1500
		if not intent.holding and st.gateReunion.holding and st.gateReunion.holdProgress > 0 and st.gateReunion.holdProgress < 1 then -- 1500
			local ____st_gateReunion_87, ____releasedAbortCount_88 = st.gateReunion, "releasedAbortCount" -- 1500
			____st_gateReunion_87[____releasedAbortCount_88] = ____st_gateReunion_87[____releasedAbortCount_88] + 1 -- 1503
			st.gateReunion.holdProgress = 0 -- 1504
		end -- 1504
		st.gateReunion.holding = intent.holding -- 1506
		return true -- 1507
	end -- 1507
	if intent.kind == "reloadOpen" then -- 1507
		self:triggerMockReload(true) -- 1510
		return true -- 1511
	end -- 1511
	if intent.kind == "reloadTapNode" then -- 1511
		if not st.reloadSession.active then -- 1511
			return false -- 1515
		end -- 1515
		if #st.reloadSession.path == 0 then -- 1515
			local ____st_reloadSession_path_89 = st.reloadSession.path -- 1515
			____st_reloadSession_path_89[#____st_reloadSession_path_89 + 1] = 0 -- 1518
		end -- 1518
		if __TS__ArrayIndexOf(st.reloadSession.path, intent.node) >= 0 then -- 1518
			st.reloadSession.invalidFlash = 0.35 -- 1521
			st.reloadSession.path = {0} -- 1522
			st.reloadSession.previewEffect = "normal" -- 1523
			return false -- 1524
		end -- 1524
		local ____st_reloadSession_path_90 = st.reloadSession.path -- 1524
		____st_reloadSession_path_90[#____st_reloadSession_path_90 + 1] = intent.node -- 1526
		st.reloadSession.previewEffect = deriveReloadEffectFromPath(st.reloadSession.path) -- 1527
		if intent.node == 8 then -- 1527
			st.reloadSession.nextEffect = st.reloadSession.previewEffect -- 1529
			st.reloadSession.active = false -- 1530
			st.reloadSession.elapsed = 0 -- 1531
			st.reloadSession.path = {} -- 1532
			st.reloadSession.firstTime = false -- 1533
			st.timeScaleOverride = nil -- 1534
		end -- 1534
		return true -- 1536
	end -- 1536
	if intent.kind == "reloadPathPreview" then -- 1536
		if not st.reloadSession.active then -- 1536
			return false -- 1540
		end -- 1540
		st.reloadSession.path = __TS__ArraySlice(intent.path) -- 1542
		st.reloadSession.previewEffect = deriveReloadEffectFromPath(intent.path) -- 1543
		return true -- 1544
	end -- 1544
	if intent.kind == "reloadPathCommit" then -- 1544
		if not st.reloadSession.active then -- 1544
			return false -- 1548
		end -- 1548
		if #intent.path < 2 then -- 1548
			st.reloadSession.invalidFlash = 0.35 -- 1551
			st.reloadSession.path = {} -- 1552
			st.reloadSession.previewEffect = "normal" -- 1553
			return false -- 1554
		end -- 1554
		local effect = deriveReloadEffectFromPath(intent.path) -- 1556
		st.reloadSession.nextEffect = effect -- 1557
		st.reloadSession.previewEffect = effect -- 1558
		st.reloadSession.path = {} -- 1559
		st.reloadSession.active = false -- 1560
		st.reloadSession.elapsed = 0 -- 1561
		st.reloadSession.firstTime = false -- 1562
		st.timeScaleOverride = nil -- 1563
		return true -- 1564
	end -- 1564
	if intent.kind == "reloadCancel" or intent.kind == "reloadUseAmmo" then -- 1564
		st.reloadSession.active = false -- 1567
		st.reloadSession.elapsed = 0 -- 1568
		st.reloadSession.path = {} -- 1569
		st.reloadSession.previewEffect = "normal" -- 1570
		st.timeScaleOverride = nil -- 1571
		return true -- 1572
	end -- 1572
	if intent.kind == "craftSubmit" then -- 1572
		if not st.craftBench.active or st.handledCraftRequestIds[intent.requestId] == true then -- 1572
			return false -- 1576
		end -- 1576
		local target -- 1578
		local i = 0 -- 1579
		do -- 1579
			i = 0 -- 1580
			while i < #st.craftBench.recipes do -- 1580
				if st.craftBench.recipes[i + 1].id == intent.recipeId then -- 1580
					target = st.craftBench.recipes[i + 1] -- 1582
					break -- 1583
				end -- 1583
				i = i + 1 -- 1580
			end -- 1580
		end -- 1580
		if target == nil or target.crafted then -- 1580
			return false -- 1587
		end -- 1587
		for mat in pairs(target.cost) do -- 1589
			if (st.craftBench.inventory[mat] or 0) < target.cost[mat] then -- 1589
				return false -- 1591
			end -- 1591
		end -- 1591
		for mat in pairs(target.cost) do -- 1594
			st.craftBench.inventory[mat] = (st.craftBench.inventory[mat] or 0) - target.cost[mat] -- 1595
		end -- 1595
		st.handledCraftRequestIds[intent.requestId] = true -- 1597
		target.crafted = true -- 1598
		st.craftBench.equippedWeapon = target.id -- 1599
		st.craftBench.justCraftedTimer = st.craftBench.firstCraftDone and 0.45 or 1 -- 1600
		st.craftBench.firstCraftDone = true -- 1601
		return true -- 1602
	end -- 1602
	if intent.kind == "craftEquip" then -- 1602
		st.craftBench.equippedWeapon = intent.weaponId -- 1605
		return true -- 1606
	end -- 1606
	if intent.kind == "craftClose" then -- 1606
		st.craftBench.active = false -- 1609
		st.backCarry.atBench = false -- 1610
		return true -- 1611
	end -- 1611
	if intent.kind == "museumInteract" then -- 1611
		if intent.target == "well_pickup" and st.archive.museumPhase == "well_open" then -- 1611
			st.archive.artifactOwned = true -- 1615
			st.archive.museumPhase = "well_reflect" -- 1616
			return true -- 1617
		end -- 1617
		if intent.target == "enter_hall" and st.archive.museumPhase == "well_reflect" then -- 1617
			st.archive.museumPhase = "hall_walk" -- 1620
			return true -- 1621
		end -- 1621
		if intent.target == "lamp_turn" and st.archive.museumPhase == "hall_walk" then -- 1621
			st.archive.museumPhase = "lamp_turn" -- 1624
			return true -- 1625
		end -- 1625
		if intent.target == "begin_return_cabinet" and st.archive.museumPhase == "lamp_turn" then -- 1625
			st.archive.museumPhase = "return_cabinet" -- 1628
			return true -- 1629
		end -- 1629
		if intent.target == "return_cabinet" then -- 1629
			st.archive.museumPhase = "done" -- 1632
			st.archive.museumSeen = true -- 1633
			return true -- 1634
		end -- 1634
		return false -- 1636
	end -- 1636
	if intent.kind == "chooseTalent" then -- 1636
		local rg = st.roguelike -- 1639
		local id = rg.offers[intent.slot + 1] -- 1640
		if id == nil then -- 1640
			return false -- 1642
		end -- 1642
		rg.ranks[id] = (rg.ranks[id] or 0) + 1 -- 1644
		rg.totalRanks = rg.totalRanks + 1 -- 1645
		if id == "vitality" then -- 1645
			rg.maxHp = rg.maxHp + 1 -- 1647
			rg.hp = rg.hp + 1 -- 1648
		end -- 1648
		rg.offers = {} -- 1650
		rg.reloadTicksNow = computeDerivedReloadTicks(rg.ranks, rg.supplies) -- 1651
		rg.invulnTicksNow = computeDerivedInvulnTicks(rg.ranks) -- 1652
		rg.craftTicksNow = computeDerivedCraftTicks(rg.ranks) -- 1653
		return true -- 1654
	end -- 1654
	return false -- 1656
end -- 1497
return ____exports -- 1497