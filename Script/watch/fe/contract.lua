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
			if specs[i + 1].key == currentRoomKey then -- 239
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
	}, { -- 339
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
	if value ~= nil and type(value) == "table" then -- 452
		return value -- 454
	end -- 454
	return nil -- 456
end -- 452
local function readNum(rec, key) -- 459
	if rec == nil then -- 459
		return nil -- 461
	end -- 461
	local v = rec[key] -- 463
	return type(v) == "number" and v or nil -- 464
end -- 459
local function readBool(rec, key) -- 467
	if rec == nil then -- 467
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
	if rec == nil then -- 475
		return nil -- 477
	end -- 477
	local v = rec[key] -- 479
	return type(v) == "string" and v or nil -- 480
end -- 475
local function readNumArray(rec, key) -- 483
	if rec == nil then -- 483
		return nil -- 485
	end -- 485
	local v = rec[key] -- 487
	if not __TS__ArrayIsArray(v) then -- 487
		return nil -- 489
	end -- 489
	local out = {} -- 491
	local i = 0 -- 492
	do -- 492
		i = 0 -- 493
		while i < #v do -- 493
			if type(v[i + 1]) == "number" then -- 493
				out[#out + 1] = v[i + 1] -- 495
			end -- 495
			i = i + 1 -- 493
		end -- 493
	end -- 493
	return out -- 498
end -- 483
local function readNumMap(rec, key) -- 501
	if rec == nil then -- 501
		return nil -- 503
	end -- 503
	local obj = asRecord(rec[key]) -- 505
	if obj == nil then -- 505
		return nil -- 507
	end -- 507
	local out = {} -- 509
	for k in pairs(obj) do -- 510
		local val = obj[k] -- 511
		if type(val) == "number" then -- 511
			out[k] = val -- 513
		end -- 513
	end -- 513
	return out -- 516
end -- 501
local function parseStoryRoute(v) -- 519
	if v == "child" or v == "soldier" then -- 519
		return v -- 521
	end -- 521
	return "undecided" -- 523
end -- 519
local function parseReloadEffect(v) -- 526
	if v == "push" or v == "knockback" then -- 526
		return "knockback" -- 528
	end -- 528
	if v == "echo" or v == "light" then -- 528
		return v -- 531
	end -- 531
	return "normal" -- 533
end -- 526
local function parseMuseumPhase(v) -- 536
	if v == "well_open" or v == "well_reflect" or v == "hall_walk" or v == "lamp_turn" or v == "return_cabinet" or v == "done" then -- 536
		return v -- 545
	end -- 545
	return "locked" -- 547
end -- 536
--- 根据 3×3 路径点集合推导效果（对齐后端 reload.ts 布局）：
-- - 0 = 左下起点，8 = 右上枪机复位终点；
-- - 4 = 中心铃纹（echo，优先），2 = 右下灯纹（light），其余有效路径 = 推退（knockback）。
local function deriveReloadEffectFromPath(path) -- 555
	if #path < 2 then -- 555
		return "normal" -- 557
	end -- 557
	local hasBell = false -- 559
	local hasLamp = false -- 560
	local i = 0 -- 561
	do -- 561
		i = 0 -- 562
		while i < #path do -- 562
			if path[i + 1] == 4 then -- 562
				hasBell = true -- 564
			elseif path[i + 1] == 2 then -- 564
				hasLamp = true -- 566
			end -- 566
			i = i + 1 -- 562
		end -- 562
	end -- 562
	if hasBell then -- 562
		return "echo" -- 570
	end -- 570
	if hasLamp then -- 570
		return "light" -- 573
	end -- 573
	return "knockback" -- 575
end -- 555
local function deriveVisualMode(roomKey, phase, storyRoute, museumPhase, countProgress, reunionCompleted) -- 578
	if roomKey == "museum" or museumPhase == "well_reflect" or museumPhase == "hall_walk" or museumPhase == "lamp_turn" or museumPhase == "return_cabinet" then -- 578
		return "museum" -- 593
	end -- 593
	if roomKey == "gate" or roomKey == "city_night" and (string.find(phase, "gate-", nil, true) or 0) - 1 == 0 then -- 593
		if phase == "gate-hand" then -- 593
			return "pixel" -- 597
		end -- 597
		if phase == "gate-wait" then -- 597
			return reunionCompleted and "pixel" or "lowpoly" -- 600
		end -- 600
		if phase == "gate-count" then -- 600
			if storyRoute == "soldier" and reunionCompleted then -- 600
				return "pixel" -- 604
			end -- 604
			if countProgress <= 0 then -- 604
				return "pixel" -- 607
			end -- 607
			if countProgress >= 1 then -- 607
				return "lowpoly" -- 610
			end -- 610
			return "transition" -- 612
		end -- 612
		if phase == "gate-walk" then -- 612
			return storyRoute == "soldier" and "pixel" or (storyRoute == "child" and "lowpoly" or "pixel") -- 615
		end -- 615
		return "pixel" -- 617
	end -- 617
	if roomKey == "gatepath" or roomKey == "north_road" or roomKey == "escort1" or roomKey == "escort2" or roomKey == "escort3" or roomKey == "escort4" or roomKey == "escort5" then -- 617
		return "pixel" -- 621
	end -- 621
	if roomKey == "xiaoman_journey" then -- 621
		return "lowpoly" -- 624
	end -- 624
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" then -- 624
		if storyRoute == "child" then -- 624
			return "lowpoly" -- 628
		end -- 628
		return "pixel" -- 630
	end -- 630
	return "pixel" -- 632
end -- 578
____exports.DualRouteContract = __TS__Class() -- 635
local DualRouteContract = ____exports.DualRouteContract -- 635
DualRouteContract.name = "DualRouteContract" -- 635
function DualRouteContract.prototype.____constructor(self, canPickTalent) -- 650
	self.canPickTalent = canPickTalent -- 650
	self.source = "live" -- 636
	self.assistHintsEnabled = true -- 639
	self.livePendingCraftRequests = {} -- 641
	self.liveReleasedAbortCount = 0 -- 643
	self.liveReloadInvalidFlash = 0 -- 644
	self.liveFocusTimeScale = 1 -- 645
	self.liveArchiveCache = createEmptyArchive() -- 646
	self.intentLog = {} -- 647
end -- 650
function DualRouteContract.prototype.getDataSource(self) -- 653
	return self.source -- 654
end -- 653
function DualRouteContract.prototype.isRehearsal(self) -- 658
	return self.source == "rehearsal" and self.rehearsal ~= nil -- 659
end -- 658
function DualRouteContract.prototype.enterRehearsal(self, tag) -- 663
	if tag == nil then -- 663
		tag = "rehearsal" -- 663
	end -- 663
	self.source = "rehearsal" -- 664
	if self.rehearsal == nil then -- 664
		self.rehearsal = createInitialRehearsalState(tag) -- 666
	else -- 666
		self.rehearsal.tag = tag -- 668
	end -- 668
end -- 663
function DualRouteContract.prototype.exitRehearsal(self) -- 673
	self.source = "live" -- 674
	self.rehearsal = nil -- 675
	self.liveFocusTimeScale = 1 -- 676
end -- 673
function DualRouteContract.prototype.setFocusTimeScale(self, scale) -- 680
	self.liveFocusTimeScale = math.max( -- 681
		0.2, -- 681
		math.min(1, scale) -- 681
	) -- 681
end -- 680
function DualRouteContract.prototype.getFocusTimeScale(self) -- 684
	return self.liveFocusTimeScale -- 685
end -- 684
function DualRouteContract.prototype.ensureRehearsal(self, tag) -- 688
	if tag == nil then -- 688
		tag = "mock" -- 688
	end -- 688
	if self.source ~= "rehearsal" or self.rehearsal == nil then -- 688
		self:enterRehearsal(tag) -- 690
	end -- 690
	return self.rehearsal -- 692
end -- 688
function DualRouteContract.prototype.isAssistHintsEnabled(self) -- 695
	return self.assistHintsEnabled -- 696
end -- 695
function DualRouteContract.prototype.setAssistHintsEnabled(self, enabled) -- 699
	self.assistHintsEnabled = enabled -- 700
end -- 699
function DualRouteContract.prototype.toggleAssistHints(self) -- 703
	self.assistHintsEnabled = not self.assistHintsEnabled -- 704
	return self.assistHintsEnabled -- 705
end -- 703
function DualRouteContract.prototype.getLastSnapshot(self) -- 708
	return self.lastSnapshot -- 709
end -- 708
function DualRouteContract.prototype.peekSnapshot(self, p) -- 713
	local neutralInput = {interact = {held = false, pressed = false, released = false}} -- 714
	return self:sample(p, 0, neutralInput) -- 717
end -- 713
function DualRouteContract.prototype.getIntentLog(self) -- 720
	return self.intentLog -- 721
end -- 720
function DualRouteContract.prototype.clearIntentLog(self) -- 724
	self.intentLog = {} -- 725
end -- 724
function DualRouteContract.prototype.resetForRoom(self, p) -- 735
	self.livePendingCraftRequests = {} -- 736
	self.liveReleasedAbortCount = 0 -- 737
	self.liveReloadInvalidFlash = 0 -- 738
	self.liveFocusTimeScale = 1 -- 739
	self.liveArchiveCache = self:readLiveArchive(p) -- 740
	if self.rehearsal ~= nil then -- 740
		self.rehearsal.gateReunion = createEmptyGateReunion() -- 742
		self.rehearsal.gateHoldArmed = true -- 743
		self.rehearsal.gatePrevInteractHeld = false -- 744
		self.rehearsal.reloadSession = createEmptyReloadSession() -- 745
		self.rehearsal.craftBench.active = false -- 746
		self.rehearsal.craftBench.justCraftedTimer = 0 -- 747
		self.rehearsal.handledCraftRequestIds = {} -- 748
		self.rehearsal.timeScaleOverride = nil -- 749
	end -- 749
end -- 735
function DualRouteContract.prototype.sample(self, p, rawDt, input, events) -- 759
	local dt = p.paused and 0 or math.max(0, rawDt) -- 760
	local snap = self.source == "rehearsal" and self.rehearsal ~= nil and self:sampleRehearsal(p, dt, input, self.rehearsal) or self:sampleLive(p, dt, events) -- 761
	self.lastSnapshot = snap -- 764
	return snap -- 765
end -- 759
function DualRouteContract.prototype.submitIntent(self, p, intent) -- 773
	local allowed = intent.kind ~= "chooseTalent" or self.canPickTalent == nil or self.canPickTalent(p) -- 774
	local ____allowed_2 = allowed -- 775
	if ____allowed_2 then -- 775
		local ____temp_1 -- 775
		if self.source == "rehearsal" and self.rehearsal ~= nil then -- 775
			____temp_1 = self:applyRehearsalIntent(self.rehearsal, intent) -- 776
		else -- 776
			____temp_1 = self:forwardLiveIntent(p, intent) -- 777
		end -- 777
		____allowed_2 = ____temp_1 -- 775
	end -- 775
	local accepted = ____allowed_2 -- 775
	local ____self_intentLog_3 = self.intentLog -- 775
	____self_intentLog_3[#____self_intentLog_3 + 1] = {tick = p.ticks, source = self.source, intent = intent, accepted = accepted} -- 778
	if #self.intentLog > MAX_INTENT_LOG then -- 778
		table.remove(self.intentLog, 1) -- 785
	end -- 785
	return accepted -- 787
end -- 773
function DualRouteContract.prototype.setMockRoute(self, route) -- 792
	local st = self:ensureRehearsal("mock") -- 793
	st.storyRoute = route -- 794
end -- 792
function DualRouteContract.prototype.setMockCountTick(self, tick, duration) -- 797
	local st = self:ensureRehearsal("mock") -- 798
	st.countTickOverride = tick -- 799
	if duration ~= nil and duration > 0 then -- 799
		st.countDurationOverride = duration -- 801
	end -- 801
end -- 797
function DualRouteContract.prototype.setMockTimeScale(self, scale) -- 805
	local st = self:ensureRehearsal("mock") -- 806
	st.timeScaleOverride = scale -- 807
end -- 805
function DualRouteContract.prototype.setMockGateReunion(self, patch) -- 810
	local st = self:ensureRehearsal("mock") -- 811
	if patch.active ~= nil then -- 811
		st.gateReunion.active = patch.active -- 812
	end -- 812
	if patch.knockHeard ~= nil then -- 812
		st.gateReunion.knockHeard = patch.knockHeard -- 813
	end -- 813
	if patch.holdProgress ~= nil then -- 813
		st.gateReunion.holdProgress = math.max( -- 814
			0, -- 814
			math.min(1, patch.holdProgress) -- 814
		) -- 814
	end -- 814
	if patch.holding ~= nil then -- 814
		st.gateReunion.holding = patch.holding -- 815
	end -- 815
	if patch.completed ~= nil then -- 815
		st.gateReunion.completed = patch.completed -- 816
	end -- 816
	if patch.releasedAbortCount ~= nil then -- 816
		st.gateReunion.releasedAbortCount = patch.releasedAbortCount -- 817
	end -- 817
end -- 810
function DualRouteContract.prototype.setMockBackCarry(self, patch) -- 820
	local st = self:ensureRehearsal("mock") -- 821
	if patch.active ~= nil then -- 821
		st.backCarry.active = patch.active -- 822
	end -- 822
	if patch.handInHand ~= nil then -- 822
		st.backCarry.handInHand = patch.handInHand -- 823
	end -- 823
	if patch.mounting ~= nil then -- 823
		st.backCarry.mounting = patch.mounting -- 824
	end -- 824
	if patch.atBench ~= nil then -- 824
		st.backCarry.atBench = patch.atBench -- 825
	end -- 825
end -- 820
function DualRouteContract.prototype.triggerMockReload(self, active, options) -- 828
	local st = self:ensureRehearsal("mock") -- 832
	st.reloadSession.active = active -- 833
	if active then -- 833
		st.reloadSession.elapsed = 0 -- 835
		st.reloadSession.duration = options and options.duration or DEFAULT_RELOAD_DURATION -- 836
		st.reloadSession.path = {} -- 837
		st.reloadSession.previewEffect = "normal" -- 838
		st.reloadSession.invalidFlash = 0 -- 839
		if (options and options.firstTime) ~= nil then -- 839
			st.reloadSession.firstTime = options.firstTime -- 841
		end -- 841
		st.timeScaleOverride = options and options.slowTimeScale or DEFAULT_SLOW_TIME_SCALE -- 843
	else -- 843
		st.reloadSession.elapsed = 0 -- 845
		st.reloadSession.path = {} -- 846
		st.timeScaleOverride = nil -- 847
	end -- 847
end -- 828
function DualRouteContract.prototype.triggerMockBench(self, active, options) -- 851
	local st = self:ensureRehearsal("mock") -- 855
	st.craftBench.active = active -- 856
	st.backCarry.atBench = active -- 857
	if (options and options.inventory) ~= nil then -- 857
		st.craftBench.inventory = cloneRecordNum(options.inventory) -- 859
	end -- 859
	if (options and options.equippedWeapon) ~= nil then -- 859
		st.craftBench.equippedWeapon = options.equippedWeapon -- 862
	end -- 862
end -- 851
function DualRouteContract.prototype.setMockArchive(self, childCleared, soldierCleared, artifactOwned) -- 866
	local st = self:ensureRehearsal("mock") -- 867
	st.archive.childCleared = childCleared -- 868
	st.archive.soldierCleared = soldierCleared -- 869
	if artifactOwned ~= nil then -- 869
		st.archive.artifactOwned = artifactOwned -- 871
	end -- 871
	if childCleared and soldierCleared and st.archive.museumPhase == "locked" then -- 871
		st.archive.museumPhase = "well_open" -- 874
	elseif (not childCleared or not soldierCleared) and st.archive.museumPhase == "well_open" then -- 874
		st.archive.museumPhase = "locked" -- 876
	end -- 876
end -- 866
function DualRouteContract.prototype.enterMockMuseum(self, phase) -- 880
	local st = self:ensureRehearsal("mock") -- 881
	st.archive.museumPhase = phase -- 882
	if phase == "done" then -- 882
		st.archive.museumSeen = true -- 884
	end -- 884
	if phase == "well_reflect" or phase == "hall_walk" or phase == "lamp_turn" or phase == "return_cabinet" or phase == "done" then -- 884
		st.archive.artifactOwned = true -- 893
	end -- 893
end -- 880
function DualRouteContract.prototype.setMockRoguelike(self, patch) -- 897
	local st = self:ensureRehearsal("mock") -- 898
	local rg = st.roguelike -- 899
	local ____patch_active_14 = patch.active -- 900
	if ____patch_active_14 == nil then -- 900
		____patch_active_14 = true -- 900
	end -- 900
	rg.active = ____patch_active_14 -- 900
	if patch.showRouteTrack ~= nil then -- 900
		rg.showRouteTrack = patch.showRouteTrack -- 901
	end -- 901
	if patch.seed ~= nil then -- 901
		rg.seed = patch.seed -- 902
	end -- 902
	if patch.ticks ~= nil then -- 902
		rg.ticks = patch.ticks -- 903
	end -- 903
	if patch.routeTag ~= nil then -- 903
		rg.routeTag = patch.routeTag -- 904
	end -- 904
	if patch.roomKey ~= nil then -- 904
		rg.roomKey = patch.roomKey -- 905
	end -- 905
	if patch.clearOffers == true then -- 905
		rg.offers = {} -- 907
	elseif patch.offers ~= nil then -- 907
		rg.offers = __TS__ArraySlice(patch.offers) -- 909
	end -- 909
	if patch.ranks ~= nil then -- 909
		rg.ranks = cloneRecordNum(patch.ranks) -- 912
	end -- 912
	if patch.supplies ~= nil then -- 912
		rg.supplies = cloneRecordNum(patch.supplies) -- 915
	end -- 915
	if patch.hp ~= nil then -- 915
		rg.hp = patch.hp -- 917
	end -- 917
	if patch.maxHp ~= nil then -- 917
		rg.maxHp = patch.maxHp -- 918
	end -- 918
	if patch.equippedWeapon ~= nil then -- 918
		rg.equippedWeapon = patch.equippedWeapon -- 919
	end -- 919
	if patch.activeReloadTicks ~= nil then -- 919
		rg.activeReloadTicks = patch.activeReloadTicks -- 920
	end -- 920
	if patch.activeInvulnTicks ~= nil then -- 920
		rg.activeInvulnTicks = patch.activeInvulnTicks -- 921
	end -- 921
	if patch.activeCraftTicks ~= nil then -- 921
		rg.activeCraftTicks = patch.activeCraftTicks -- 922
	end -- 922
	if patch.stages ~= nil then -- 922
		rg.stages = __TS__ArrayMap( -- 924
			patch.stages, -- 924
			function(____, s) return __TS__ObjectAssign({}, s) end -- 924
		) -- 924
	elseif #rg.stages == 0 then -- 924
		rg.stages = buildStageNodes(ESCORT_STAGE_SPECS, rg.roomKey ~= "" and rg.roomKey or "escort1") -- 926
	end -- 926
	if patch.talentLabelHints ~= nil then -- 926
		rg.talentLabelHints = {} -- 929
		for k in pairs(patch.talentLabelHints) do -- 930
			rg.talentLabelHints[k] = patch.talentLabelHints[k] -- 931
		end -- 931
	end -- 931
	local sum = 0 -- 934
	for k in pairs(rg.ranks) do -- 935
		sum = sum + (rg.ranks[k] or 0) -- 936
	end -- 936
	rg.totalRanks = patch.totalRanks or sum -- 938
	rg.reloadTicksNow = patch.reloadTicksNow or computeDerivedReloadTicks(rg.ranks, rg.supplies) -- 939
	rg.invulnTicksNow = patch.invulnTicksNow or computeDerivedInvulnTicks(rg.ranks) -- 940
	rg.craftTicksNow = patch.craftTicksNow or computeDerivedCraftTicks(rg.ranks) -- 941
end -- 897
function DualRouteContract.prototype.sampleLive(self, p, dt, events) -- 946
	local pRec = asRecord(p) -- 947
	local runRec = asRecord(p.run) -- 948
	local ____asRecord_16 = asRecord -- 949
	local ____temp_15 -- 949
	if runRec ~= nil then -- 949
		____temp_15 = runRec.story -- 949
	else -- 949
		____temp_15 = nil -- 949
	end -- 949
	local storyRec = ____asRecord_16(____temp_15) -- 949
	if dt > 0 and self.liveReloadInvalidFlash > 0 then -- 949
		self.liveReloadInvalidFlash = math.max(0, self.liveReloadInvalidFlash - dt) -- 952
	end -- 952
	if events ~= nil and #events.rawEvents > 0 then -- 952
		local ei = 0 -- 955
		do -- 955
			ei = 0 -- 956
			while ei < #events.rawEvents do -- 956
				local ename = events.rawEvents[ei + 1].name -- 957
				if ename == "handRelease" then -- 957
					self.liveReleasedAbortCount = self.liveReleasedAbortCount + 1 -- 959
				elseif ename == "reloadInvalid" then -- 959
					self.liveReloadInvalidFlash = 0.35 -- 961
				end -- 961
				ei = ei + 1 -- 956
			end -- 956
		end -- 956
	end -- 956
	local ____temp_19 -- 967
	if pRec ~= nil and type(pRec.storyRoute) == "string" and pRec.storyRoute ~= "" then -- 967
		____temp_19 = pRec.storyRoute -- 968
	else -- 968
		local ____temp_18 -- 969
		if storyRec ~= nil and type(storyRec.route) == "string" and storyRec.route ~= "" then -- 969
			____temp_18 = storyRec.route -- 970
		else -- 970
			local ____temp_17 -- 971
			if runRec ~= nil then -- 971
				____temp_17 = runRec.storyRoute -- 971
			else -- 971
				____temp_17 = nil -- 971
			end -- 971
			____temp_18 = ____temp_17 -- 971
		end -- 971
		____temp_19 = ____temp_18 -- 969
	end -- 969
	local rawRoute = ____temp_19 -- 967
	local storyRoute = parseStoryRoute(rawRoute) -- 972
	local countElapsedTicks = readNum(pRec, "countElapsedTicks") or p.countTick -- 975
	local countDurationTicks = math.max( -- 976
		1, -- 976
		readNum(pRec, "countDurationTicks") or GATE_COUNT_END -- 976
	) -- 976
	local countNumber = gateCountAtTick(countElapsedTicks) -- 977
	local countProgress = math.max( -- 978
		0, -- 978
		math.min(1, countElapsedTicks / countDurationTicks) -- 978
	) -- 978
	local ____asRecord_21 = asRecord -- 981
	local ____temp_20 -- 981
	if pRec ~= nil then -- 981
		____temp_20 = pRec.gateReunion -- 981
	else -- 981
		____temp_20 = nil -- 981
	end -- 981
	local grRec = ____asRecord_21(____temp_20) -- 981
	local flatHold = readNum(pRec, "gateHoldProgress") -- 982
	local inGateWaitOrHand = (p.room.key == "gate" or p.room.key == "city_night") and (p.phase == "gate-wait" or p.phase == "gate-hand") -- 983
	local handTicks = readNum(pRec, "handTicks") or 0 -- 984
	local handNeedTicks = math.max( -- 985
		1, -- 985
		readNum(pRec, "handNeedTicks") or 36 -- 985
	) -- 985
	local handTied = (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-hand" -- 986
	local derivedHoldProg = handTied and 1 or (inGateWaitOrHand and math.max( -- 987
		0, -- 987
		math.min(1, handTicks / handNeedTicks) -- 987
	) or 0) -- 987
	local ____readBool_result_22 = readBool(grRec, "active") -- 989
	if ____readBool_result_22 == nil then -- 989
		____readBool_result_22 = inGateWaitOrHand -- 989
	end -- 989
	local ____readBool_result_23 = readBool(grRec, "knockHeard") -- 990
	if ____readBool_result_23 == nil then -- 990
		____readBool_result_23 = inGateWaitOrHand and p.knocks >= 1 -- 990
	end -- 990
	local ____math_max_result_26 = math.max( -- 991
		0, -- 991
		math.min( -- 991
			1, -- 991
			readNum(grRec, "holdProgress") or flatHold or derivedHoldProg -- 991
		) -- 991
	) -- 991
	local ____readBool_result_24 = readBool(grRec, "holding") -- 992
	if ____readBool_result_24 == nil then -- 992
		____readBool_result_24 = inGateWaitOrHand and not handTied and handTicks > 0 -- 992
	end -- 992
	local ____readBool_result_25 = readBool(grRec, "completed") -- 993
	if ____readBool_result_25 == nil then -- 993
		____readBool_result_25 = handTied -- 993
	end -- 993
	local gateReunion = { -- 988
		active = ____readBool_result_22, -- 989
		knockHeard = ____readBool_result_23, -- 990
		holdProgress = ____math_max_result_26, -- 991
		holding = ____readBool_result_24, -- 992
		completed = ____readBool_result_25, -- 993
		releasedAbortCount = readNum(grRec, "releasedAbortCount") or self.liveReleasedAbortCount -- 994
	} -- 994
	local ____asRecord_28 = asRecord -- 998
	local ____temp_27 -- 998
	if pRec ~= nil then -- 998
		____temp_27 = pRec.backCarry -- 998
	else -- 998
		____temp_27 = nil -- 998
	end -- 998
	local bcRec = ____asRecord_28(____temp_27) -- 998
	local ____asRecord_30 = asRecord -- 999
	local ____temp_29 -- 999
	if pRec ~= nil then -- 999
		____temp_29 = pRec.craftBench -- 999
	else -- 999
		____temp_29 = nil -- 999
	end -- 999
	local cbRecEarly = ____asRecord_30(____temp_29) -- 999
	local ____readBool_result_31 = readBool(cbRecEarly, "active") -- 1000
	if ____readBool_result_31 == nil then -- 1000
		____readBool_result_31 = false -- 1000
	end -- 1000
	local benchActiveLive = ____readBool_result_31 -- 1000
	local ____readBool_result_32 = readBool(pRec, "carryOn") -- 1001
	if ____readBool_result_32 == nil then -- 1001
		____readBool_result_32 = readBool(storyRec, "carry") -- 1001
	end -- 1001
	local ____readBool_result_32_33 = ____readBool_result_32 -- 1001
	if ____readBool_result_32_33 == nil then -- 1001
		____readBool_result_32_33 = false -- 1001
	end -- 1001
	local carryOn = ____readBool_result_32_33 -- 1001
	local handInHandLive = handTied or (p.room.key == "gatepath" or p.room.key == "north_road" and not p.northBenchRestDone) and not carryOn -- 1002
	local ____readBool_result_34 = readBool(bcRec, "active") -- 1005
	if ____readBool_result_34 == nil then -- 1005
		____readBool_result_34 = carryOn -- 1005
	end -- 1005
	local ____readBool_result_35 = readBool(bcRec, "handInHand") -- 1006
	if ____readBool_result_35 == nil then -- 1006
		____readBool_result_35 = handInHandLive -- 1006
	end -- 1006
	local ____readBool_result_36 = readBool(bcRec, "mounting") -- 1007
	if ____readBool_result_36 == nil then -- 1007
		____readBool_result_36 = p.room.key == "gatepath" and carryOn -- 1007
	end -- 1007
	local ____readBool_result_37 = readBool(bcRec, "atBench") -- 1008
	if ____readBool_result_37 == nil then -- 1008
		____readBool_result_37 = benchActiveLive -- 1008
	end -- 1008
	local backCarry = {active = ____readBool_result_34, handInHand = ____readBool_result_35, mounting = ____readBool_result_36, atBench = ____readBool_result_37} -- 1004
	local ____asRecord_39 = asRecord -- 1012
	local ____temp_38 -- 1012
	if pRec ~= nil then -- 1012
		____temp_38 = pRec.reloadSession -- 1012
	else -- 1012
		____temp_38 = nil -- 1012
	end -- 1012
	local rsRec = ____asRecord_39(____temp_38) -- 1012
	local ____readBool_result_40 = readBool(pRec, "reloadOpen") -- 1013
	if ____readBool_result_40 == nil then -- 1013
		____readBool_result_40 = false -- 1013
	end -- 1013
	local reloadOpenLive = ____readBool_result_40 -- 1013
	local ____readBool_result_41 = readBool(rsRec, "active") -- 1014
	if ____readBool_result_41 == nil then -- 1014
		____readBool_result_41 = reloadOpenLive -- 1014
	end -- 1014
	local reloadActive = ____readBool_result_41 -- 1014
	local reloadAnswerTicks = readNum(pRec, "reloadAnswerTicks") or 0 -- 1015
	local reloadTryCount = readNum(pRec, "reloadTryCount") or 0 -- 1016
	local livePath = readNumArray(rsRec, "path") or readNumArray(pRec, "reloadPath") or ({}) -- 1017
	local ____temp_44 -- 1018
	if rsRec ~= nil and rsRec.nextEffect ~= nil then -- 1018
		____temp_44 = rsRec.nextEffect -- 1019
	else -- 1019
		local ____temp_43 -- 1020
		if pRec ~= nil and pRec.reloadPendingEffect ~= nil then -- 1020
			____temp_43 = pRec.reloadPendingEffect -- 1021
		else -- 1021
			local ____temp_42 -- 1022
			if pRec ~= nil then -- 1022
				____temp_42 = pRec.nextEffect -- 1022
			else -- 1022
				____temp_42 = nil -- 1022
			end -- 1022
			____temp_43 = ____temp_42 -- 1022
		end -- 1022
		____temp_44 = ____temp_43 -- 1020
	end -- 1020
	local liveNextRaw = ____temp_44 -- 1018
	local livePreview = rsRec ~= nil and rsRec.previewEffect ~= nil and parseReloadEffect(rsRec.previewEffect) or (reloadActive and deriveReloadEffectFromPath(livePath) or "normal") -- 1023
	local ____temp_45 -- 1027
	if pRec ~= nil then -- 1027
		____temp_45 = pRec.reloadNeedTicks -- 1027
	else -- 1027
		____temp_45 = nil -- 1027
	end -- 1027
	local needTicksFn = ____temp_45 -- 1027
	local liveReloadDuration = type(needTicksFn) == "function" and math.max( -- 1028
		0.5, -- 1029
		needTicksFn(p) / 60 -- 1029
	) or DEFAULT_RELOAD_DURATION -- 1029
	local ____readBool_result_46 = readBool(rsRec, "firstTime") -- 1033
	if ____readBool_result_46 == nil then -- 1033
		____readBool_result_46 = reloadTryCount <= 1 -- 1033
	end -- 1033
	local reloadSession = { -- 1031
		active = reloadActive, -- 1032
		firstTime = ____readBool_result_46, -- 1033
		elapsed = readNum(rsRec, "elapsed") or reloadAnswerTicks / 60, -- 1034
		duration = math.max( -- 1035
			0.01, -- 1035
			readNum(rsRec, "duration") or liveReloadDuration -- 1035
		), -- 1035
		path = livePath, -- 1036
		previewEffect = livePreview, -- 1037
		nextEffect = parseReloadEffect(liveNextRaw), -- 1038
		invalidFlash = readNum(rsRec, "invalidFlash") or self.liveReloadInvalidFlash -- 1039
	} -- 1039
	local rawScale = readNum(pRec, "timeScale") or readNum(runRec, "timeScale") -- 1042
	local baseScale = rawScale ~= nil and rawScale >= 0 and rawScale or (reloadActive and DEFAULT_SLOW_TIME_SCALE or 1) -- 1043
	local timeScale = math.min(baseScale, self.liveFocusTimeScale) -- 1046
	local ____asRecord_48 = asRecord -- 1049
	local ____temp_47 -- 1049
	if pRec ~= nil then -- 1049
		____temp_47 = pRec.craftBench -- 1049
	else -- 1049
		____temp_47 = nil -- 1049
	end -- 1049
	local cbRec = ____asRecord_48(____temp_47) -- 1049
	local craftBench = self:readLiveCraftBench(cbRec, pRec, runRec) -- 1050
	local archive = self:readLiveArchive(p) -- 1053
	self.liveArchiveCache = archive -- 1054
	local roguelike = self:readLiveRoguelike(p, pRec, runRec, storyRec) -- 1057
	local visualMode = deriveVisualMode( -- 1059
		p.room.key, -- 1060
		p.phase, -- 1061
		storyRoute, -- 1062
		"locked", -- 1063
		countProgress, -- 1064
		gateReunion.completed -- 1065
	) -- 1065
	return { -- 1068
		storyRoute = storyRoute, -- 1069
		countElapsedTicks = countElapsedTicks, -- 1070
		countDurationTicks = countDurationTicks, -- 1071
		countNumber = countNumber, -- 1072
		countProgress = countProgress, -- 1073
		gateReunion = gateReunion, -- 1074
		backCarry = backCarry, -- 1075
		timeScale = timeScale, -- 1076
		reloadSession = reloadSession, -- 1077
		craftBench = craftBench, -- 1078
		archive = archive, -- 1079
		roguelike = roguelike, -- 1080
		assistHintsEnabled = self.assistHintsEnabled, -- 1081
		visualMode = visualMode, -- 1082
		dataSource = "live", -- 1083
		isRehearsal = false, -- 1084
		rehearsalTag = "" -- 1085
	} -- 1085
end -- 946
function DualRouteContract.prototype.readLiveRoguelike(self, p, pRec, runRec, storyRec) -- 1089
	local roomKey = p.room.key -- 1095
	local isEscort = (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 -- 1096
	local ____opt_49 = p.room.campaign -- 1096
	local campChapter = ____opt_49 and ____opt_49.chapter -- 1097
	local isCampaignRun = p.isCampaign and (campChapter == "S" or campChapter == "C") -- 1098
	local rawOffers = p:getStoryTalentOffers() -- 1100
	local offers = {} -- 1101
	local i = 0 -- 1102
	do -- 1102
		i = 0 -- 1103
		while i < #rawOffers do -- 1103
			offers[#offers + 1] = rawOffers[i + 1] -- 1104
			i = i + 1 -- 1103
		end -- 1103
	end -- 1103
	local ranks = {} -- 1106
	local srcRanks = p:getStoryTalentRanks() -- 1107
	local totalRanks = 0 -- 1108
	if srcRanks ~= nil then -- 1108
		for k in pairs(srcRanks) do -- 1110
			local v = srcRanks[k] -- 1111
			if type(v) == "number" and v > 0 then -- 1111
				ranks[k] = v -- 1113
				totalRanks = totalRanks + v -- 1114
			end -- 1114
		end -- 1114
	end -- 1114
	local inv = p.run.inventory -- 1119
	local supplies = { -- 1120
		wood = inv.wood or 0, -- 1121
		bell = inv.bell or 0, -- 1122
		shield = inv.shield or 0, -- 1123
		wedge = inv.wedge or 0, -- 1124
		ammo = inv.ammo or 0, -- 1125
		scrap = inv.scrap or 0, -- 1126
		pass = inv.pass or 0, -- 1127
		quickbelt = inv.quickbelt or 0 -- 1128
	} -- 1128
	local ____asRecord_52 = asRecord -- 1131
	local ____temp_51 -- 1131
	if storyRec ~= nil then -- 1131
		____temp_51 = storyRec.segments -- 1131
	else -- 1131
		____temp_51 = nil -- 1131
	end -- 1131
	local clearedSegs = ____asRecord_52(____temp_51) -- 1131
	local stages = {} -- 1132
	local showRouteTrack = false -- 1133
	if isEscort then -- 1133
		stages = buildStageNodes(ESCORT_STAGE_SPECS, roomKey, clearedSegs) -- 1135
		showRouteTrack = true -- 1136
	elseif isCampaignRun then -- 1136
		stages = buildStageNodes(CAMPAIGN_STAGE_SPECS, roomKey) -- 1138
		showRouteTrack = true -- 1139
	end -- 1139
	local explicitActive = readBool(pRec, "roguelikeActive") == true or readBool(runRec, "roguelikeActive") == true -- 1142
	local active = explicitActive or isEscort or isCampaignRun or #offers > 0 or totalRanks > 0 -- 1144
	local talentLabelHints = {} -- 1146
	local ____asRecord_54 = asRecord -- 1147
	local ____temp_53 -- 1147
	if pRec ~= nil then -- 1147
		____temp_53 = pRec.talentMeta -- 1147
	else -- 1147
		____temp_53 = nil -- 1147
	end -- 1147
	local ____asRecord_54_result_57 = ____asRecord_54(____temp_53) -- 1147
	if ____asRecord_54_result_57 == nil then -- 1147
		local ____asRecord_56 = asRecord -- 1148
		local ____temp_55 -- 1148
		if runRec ~= nil then -- 1148
			____temp_55 = runRec.talentMeta -- 1148
		else -- 1148
			____temp_55 = nil -- 1148
		end -- 1148
		____asRecord_54_result_57 = ____asRecord_56(____temp_55) -- 1147
	end -- 1147
	local rawMeta = ____asRecord_54_result_57 -- 1147
	if rawMeta ~= nil then -- 1147
		for k in pairs(rawMeta) do -- 1150
			local v = rawMeta[k] -- 1151
			if type(v) == "string" then -- 1151
				talentLabelHints[k] = v -- 1153
			else -- 1153
				local obj = asRecord(v) -- 1155
				local n = readStr(obj, "name") -- 1156
				local d = readStr(obj, "desc") -- 1157
				if n ~= nil then -- 1157
					talentLabelHints[k] = d ~= nil and d ~= "" and (n .. "·") .. d or n -- 1159
				end -- 1159
			end -- 1159
		end -- 1159
	end -- 1159
	local reloadTicksNow = computeDerivedReloadTicks(ranks, supplies) -- 1165
	local invulnTicksNow = computeDerivedInvulnTicks(ranks) -- 1166
	local craftTicksNow = computeDerivedCraftTicks(ranks) -- 1167
	return { -- 1169
		active = active, -- 1170
		showRouteTrack = showRouteTrack, -- 1171
		seed = p.run.seed, -- 1172
		ticks = p.run.ticks, -- 1173
		routeTag = p.run.route, -- 1174
		roomKey = roomKey, -- 1175
		offers = offers, -- 1176
		ranks = ranks, -- 1177
		totalRanks = totalRanks, -- 1178
		hp = p.hp, -- 1179
		maxHp = p.maxHp, -- 1180
		reloadTicksNow = reloadTicksNow, -- 1181
		invulnTicksNow = invulnTicksNow, -- 1182
		craftTicksNow = craftTicksNow, -- 1183
		activeReloadTicks = readNum(pRec, "reloadT") or 0, -- 1184
		activeInvulnTicks = readNum(pRec, "invulnT") or 0, -- 1185
		activeCraftTicks = readNum(pRec, "craftT") or 0, -- 1186
		equippedWeapon = p.equippedWeapon ~= "" and p.equippedWeapon or "standard_gun", -- 1187
		supplies = supplies, -- 1188
		stages = stages, -- 1189
		talentLabelHints = talentLabelHints -- 1190
	} -- 1190
end -- 1089
function DualRouteContract.prototype.readLiveCraftBench(self, cbRec, pRec, runRec) -- 1194
	local recipes = defaultRecipes() -- 1199
	if cbRec ~= nil and __TS__ArrayIsArray(cbRec.recipes) then -- 1199
		local rawList = cbRec.recipes -- 1201
		local parsed = {} -- 1202
		local i = 0 -- 1203
		do -- 1203
			i = 0 -- 1204
			while i < #rawList do -- 1204
				do -- 1204
					local item = asRecord(rawList[i + 1]) -- 1205
					if item == nil then -- 1205
						goto __continue181 -- 1207
					end -- 1207
					local id = readStr(item, "id") -- 1209
					local name = readStr(item, "name") -- 1210
					if id == nil or name == nil then -- 1210
						goto __continue181 -- 1212
					end -- 1212
					local ____id_59 = id -- 1215
					local ____name_60 = name -- 1216
					local ____temp_61 = readStr(item, "desc") or "" -- 1217
					local ____parseReloadEffect_result_62 = parseReloadEffect(item.enhancedEffect) -- 1218
					local ____temp_63 = readNumMap(item, "cost") or ({}) -- 1219
					local ____readBool_result_58 = readBool(item, "crafted") -- 1220
					if ____readBool_result_58 == nil then -- 1220
						____readBool_result_58 = false -- 1220
					end -- 1220
					parsed[#parsed + 1] = { -- 1214
						id = ____id_59, -- 1215
						name = ____name_60, -- 1216
						desc = ____temp_61, -- 1217
						enhancedEffect = ____parseReloadEffect_result_62, -- 1218
						cost = ____temp_63, -- 1219
						crafted = ____readBool_result_58 -- 1220
					} -- 1220
				end -- 1220
				::__continue181:: -- 1220
				i = i + 1 -- 1204
			end -- 1204
		end -- 1204
		if #parsed > 0 then -- 1204
			local ____readBool_result_64 = readBool(cbRec, "active") -- 1225
			if ____readBool_result_64 == nil then -- 1225
				____readBool_result_64 = false -- 1225
			end -- 1225
			local ____readBool_result_65 = readBool(cbRec, "firstCraftDone") -- 1226
			if ____readBool_result_65 == nil then -- 1226
				____readBool_result_65 = false -- 1226
			end -- 1226
			return { -- 1224
				active = ____readBool_result_64, -- 1225
				firstCraftDone = ____readBool_result_65, -- 1226
				justCraftedTimer = readNum(cbRec, "justCraftedTimer") or 0, -- 1227
				inventory = readNumMap(cbRec, "inventory") or readNumMap(pRec, "inventory") or ({}), -- 1228
				recipes = parsed, -- 1229
				equippedWeapon = readStr(cbRec, "equippedWeapon") or readStr(pRec, "equippedWeapon") or "standard_gun" -- 1230
			} -- 1230
		end -- 1230
	end -- 1230
	local ____readBool_result_66 = readBool(cbRec, "active") -- 1235
	if ____readBool_result_66 == nil then -- 1235
		____readBool_result_66 = false -- 1235
	end -- 1235
	local ____readBool_result_67 = readBool(cbRec, "firstCraftDone") -- 1236
	if ____readBool_result_67 == nil then -- 1236
		____readBool_result_67 = false -- 1236
	end -- 1236
	return { -- 1234
		active = ____readBool_result_66, -- 1235
		firstCraftDone = ____readBool_result_67, -- 1236
		justCraftedTimer = readNum(cbRec, "justCraftedTimer") or 0, -- 1237
		inventory = readNumMap(cbRec, "inventory") or readNumMap(pRec, "inventory") or readNumMap(runRec, "craftInventory") or ({}), -- 1238
		recipes = recipes, -- 1239
		equippedWeapon = readStr(cbRec, "equippedWeapon") or readStr(pRec, "equippedWeapon") or "standard_gun" -- 1240
	} -- 1240
end -- 1194
function DualRouteContract.prototype.readLiveArchive(self, p) -- 1244
	local pRec = asRecord(p) -- 1245
	local runRec = asRecord(p.run) -- 1246
	local ____asRecord_69 = asRecord -- 1247
	local ____temp_68 -- 1247
	if pRec ~= nil then -- 1247
		____temp_68 = pRec.archive -- 1247
	else -- 1247
		____temp_68 = nil -- 1247
	end -- 1247
	local ____asRecord_69_result_72 = ____asRecord_69(____temp_68) -- 1247
	if ____asRecord_69_result_72 == nil then -- 1247
		local ____asRecord_71 = asRecord -- 1248
		local ____temp_70 -- 1248
		if runRec ~= nil then -- 1248
			____temp_70 = runRec.archive -- 1248
		else -- 1248
			____temp_70 = nil -- 1248
		end -- 1248
		____asRecord_69_result_72 = ____asRecord_71(____temp_70) -- 1247
	end -- 1247
	local archRec = ____asRecord_69_result_72 -- 1247
	local ____readBool_result_73 = readBool(archRec, "childCleared") -- 1250
	if ____readBool_result_73 == nil then -- 1250
		____readBool_result_73 = readBool(pRec, "childCleared") -- 1250
	end -- 1250
	local ____readBool_result_73_74 = ____readBool_result_73 -- 1250
	if ____readBool_result_73_74 == nil then -- 1250
		____readBool_result_73_74 = false -- 1250
	end -- 1250
	local childCleared = ____readBool_result_73_74 -- 1250
	local ____readBool_result_75 = readBool(archRec, "soldierCleared") -- 1251
	if ____readBool_result_75 == nil then -- 1251
		____readBool_result_75 = readBool(pRec, "soldierCleared") -- 1251
	end -- 1251
	local ____readBool_result_75_76 = ____readBool_result_75 -- 1251
	if ____readBool_result_75_76 == nil then -- 1251
		____readBool_result_75_76 = false -- 1251
	end -- 1251
	local soldierCleared = ____readBool_result_75_76 -- 1251
	local ____readBool_result_77 = readBool(archRec, "artifactOwned") -- 1252
	if ____readBool_result_77 == nil then -- 1252
		____readBool_result_77 = readBool(pRec, "artifactOwned") -- 1252
	end -- 1252
	local ____readBool_result_77_78 = ____readBool_result_77 -- 1252
	if ____readBool_result_77_78 == nil then -- 1252
		____readBool_result_77_78 = false -- 1252
	end -- 1252
	local artifactOwned = ____readBool_result_77_78 -- 1252
	local ____temp_80 -- 1253
	if archRec ~= nil and archRec.museumPhase ~= nil then -- 1253
		____temp_80 = archRec.museumPhase -- 1254
	else -- 1254
		local ____temp_79 -- 1255
		if pRec ~= nil then -- 1255
			____temp_79 = pRec.museumPhase -- 1255
		else -- 1255
			____temp_79 = nil -- 1255
		end -- 1255
		____temp_80 = ____temp_79 -- 1255
	end -- 1255
	local rawPhase = ____temp_80 -- 1253
	local museumPhase = parseMuseumPhase(rawPhase) -- 1256
	local ____readBool_result_81 = readBool(archRec, "museumSeen") -- 1257
	if ____readBool_result_81 == nil then -- 1257
		____readBool_result_81 = readBool(pRec, "museumSeen") -- 1257
	end -- 1257
	local ____readBool_result_81_82 = ____readBool_result_81 -- 1257
	if ____readBool_result_81_82 == nil then -- 1257
		____readBool_result_81_82 = false -- 1257
	end -- 1257
	local museumSeen = ____readBool_result_81_82 -- 1257
	local livePhase = p.phase -- 1266
	if p.room.key == "museum" then -- 1266
		if livePhase == "museum-cabinet" then -- 1266
			museumPhase = p.run.source ~= "chapter" and museumPhase == "well_reflect" and "well_reflect" or "hall_walk" -- 1269
		elseif livePhase == "museum-hall" or livePhase == "museum-lamp" then -- 1269
			museumPhase = "hall_walk" -- 1271
		elseif livePhase == "museum-return" then -- 1271
			museumPhase = "lamp_turn" -- 1273
		elseif livePhase == "museum-knock" or livePhase == "museum-done" then -- 1273
			museumPhase = "return_cabinet" -- 1275
		end -- 1275
	elseif (p.room.key == "prologue" or p.room.key == "city_night") and museumPhase == "locked" and childCleared and soldierCleared and not museumSeen then -- 1275
		local backendWellOpen = readBool(pRec, "wellOpen") == true -- 1278
		local hasBackendWell = readNum(pRec, "wellX") ~= nil -- 1279
		if backendWellOpen or livePhase == "prologue-well" or artifactOwned and hasBackendWell then -- 1279
			museumPhase = "well_open" -- 1281
		end -- 1281
	end -- 1281
	return { -- 1285
		childCleared = childCleared, -- 1286
		soldierCleared = soldierCleared, -- 1287
		artifactOwned = artifactOwned, -- 1288
		museumPhase = museumPhase, -- 1289
		museumSeen = museumSeen -- 1290
	} -- 1290
end -- 1244
function DualRouteContract.prototype.forwardLiveIntent(self, p, intent) -- 1294
	if intent.kind == "craftSubmit" then -- 1294
		if self.livePendingCraftRequests[intent.requestId] == true then -- 1294
			return false -- 1297
		end -- 1297
		self.livePendingCraftRequests[intent.requestId] = true -- 1299
	end -- 1299
	local pRec = asRecord(p) -- 1301
	if pRec == nil then -- 1301
		return false -- 1303
	end -- 1303
	local handler = pRec.submitFeIntent -- 1305
	if type(handler) == "function" then -- 1305
		local fn = handler -- 1307
		local result = fn(p, intent) -- 1308
		if result ~= false then -- 1308
			return true -- 1310
		end -- 1310
		if intent.kind == "museumInteract" and intent.target == "well_pickup" then -- 1310
			local wellRes = fn(p, {kind = "wellPick"}) -- 1314
			return wellRes ~= false -- 1315
		end -- 1315
		return false -- 1317
	end -- 1317
	if intent.kind == "chooseTalent" then -- 1317
		local choose = pRec.chooseTalent -- 1320
		if type(choose) == "function" then -- 1320
			return choose(p, intent.slot) == true -- 1322
		end -- 1322
	end -- 1322
	local tapNode = pRec.reloadTapNode -- 1326
	if type(tapNode) == "function" then -- 1326
		local fn = tapNode -- 1328
		if intent.kind == "reloadTapNode" then -- 1328
			fn(p, intent.node) -- 1330
			return true -- 1331
		end -- 1331
		if intent.kind == "reloadPathCommit" and #intent.path > 0 then -- 1331
			local i = 0 -- 1334
			do -- 1334
				i = 0 -- 1335
				while i < #intent.path do -- 1335
					do -- 1335
						if i == 0 and intent.path[i + 1] == 0 then -- 1335
							goto __continue206 -- 1337
						end -- 1337
						fn(p, intent.path[i + 1]) -- 1339
					end -- 1339
					::__continue206:: -- 1339
					i = i + 1 -- 1335
				end -- 1335
			end -- 1335
			return true -- 1341
		end -- 1341
	end -- 1341
	return false -- 1344
end -- 1294
function DualRouteContract.prototype.sampleRehearsal(self, p, dt, input, st) -- 1349
	local countElapsedTicks = st.countTickOverride ~= nil and st.countTickOverride or p.countTick -- 1350
	local countDurationTicks = math.max(1, st.countDurationOverride or GATE_COUNT_END) -- 1351
	local countNumber = gateCountAtTick(countElapsedTicks) -- 1352
	local countProgress = math.max( -- 1353
		0, -- 1353
		math.min(1, countElapsedTicks / countDurationTicks) -- 1353
	) -- 1353
	if p.room.key == "gate" and p.phase == "gate-count" and st.storyRoute == "soldier" then -- 1353
		if countElapsedTicks < countDurationTicks then -- 1353
			st.gateReunion.active = false -- 1358
			st.gateReunion.knockHeard = false -- 1359
			st.gateReunion.holding = false -- 1360
			st.gateReunion.holdProgress = 0 -- 1361
			st.gateHoldArmed = not input.interact.held -- 1362
			st.gatePrevInteractHeld = input.interact.held -- 1363
		elseif not st.gateReunion.completed then -- 1363
			st.gateReunion.active = true -- 1365
			st.gateReunion.knockHeard = true -- 1366
			if not st.gateHoldArmed and not input.interact.held then -- 1366
				st.gateHoldArmed = true -- 1368
			end -- 1368
			if dt > 0 then -- 1368
				if st.gateHoldArmed and input.interact.held then -- 1368
					st.gateReunion.holding = true -- 1372
					st.gateReunion.holdProgress = math.min(1, st.gateReunion.holdProgress + dt / GATE_REUNION_HOLD_SECONDS) -- 1373
					if st.gateReunion.holdProgress >= 1 then -- 1373
						st.gateReunion.holdProgress = 1 -- 1378
						st.gateReunion.holding = false -- 1379
						st.gateReunion.completed = true -- 1380
						st.backCarry.handInHand = true -- 1381
					end -- 1381
				else -- 1381
					if st.gateReunion.holding and st.gateReunion.holdProgress > 0 and st.gateReunion.holdProgress < 1 then -- 1381
						local ____st_gateReunion_83, ____releasedAbortCount_84 = st.gateReunion, "releasedAbortCount" -- 1381
						____st_gateReunion_83[____releasedAbortCount_84] = ____st_gateReunion_83[____releasedAbortCount_84] + 1 -- 1385
					end -- 1385
					st.gateReunion.holding = false -- 1387
					st.gateReunion.holdProgress = 0 -- 1388
				end -- 1388
			end -- 1388
			st.gatePrevInteractHeld = input.interact.held -- 1391
		end -- 1391
	end -- 1391
	if st.reloadSession.active and dt > 0 then -- 1391
		local ____st_reloadSession_85, ____elapsed_86 = st.reloadSession, "elapsed" -- 1391
		____st_reloadSession_85[____elapsed_86] = ____st_reloadSession_85[____elapsed_86] + dt -- 1397
		if st.reloadSession.invalidFlash > 0 then -- 1397
			st.reloadSession.invalidFlash = math.max(0, st.reloadSession.invalidFlash - dt) -- 1399
		end -- 1399
		if st.reloadSession.elapsed >= st.reloadSession.duration then -- 1399
			st.reloadSession.active = false -- 1402
			st.reloadSession.elapsed = 0 -- 1403
			st.reloadSession.path = {} -- 1404
			st.reloadSession.previewEffect = "normal" -- 1405
			st.reloadSession.nextEffect = "normal" -- 1406
			st.reloadSession.firstTime = false -- 1407
			st.timeScaleOverride = nil -- 1408
		end -- 1408
	end -- 1408
	if st.craftBench.justCraftedTimer > 0 and dt > 0 then -- 1408
		st.craftBench.justCraftedTimer = math.max(0, st.craftBench.justCraftedTimer - dt) -- 1414
	end -- 1414
	local baseScale = st.timeScaleOverride ~= nil and math.max(0, st.timeScaleOverride) or (st.reloadSession.active and DEFAULT_SLOW_TIME_SCALE or 1) -- 1417
	local timeScale = st.timeScaleOverride ~= nil and baseScale or math.min(baseScale, self.liveFocusTimeScale) -- 1420
	local visualMode = deriveVisualMode( -- 1424
		p.room.key, -- 1425
		p.phase, -- 1426
		st.storyRoute, -- 1427
		st.archive.museumPhase, -- 1428
		countProgress, -- 1429
		st.gateReunion.completed -- 1430
	) -- 1430
	return { -- 1433
		storyRoute = st.storyRoute, -- 1434
		countElapsedTicks = countElapsedTicks, -- 1435
		countDurationTicks = countDurationTicks, -- 1436
		countNumber = countNumber, -- 1437
		countProgress = countProgress, -- 1438
		gateReunion = { -- 1439
			active = st.gateReunion.active, -- 1440
			knockHeard = st.gateReunion.knockHeard, -- 1441
			holdProgress = st.gateReunion.holdProgress, -- 1442
			holding = st.gateReunion.holding, -- 1443
			completed = st.gateReunion.completed, -- 1444
			releasedAbortCount = st.gateReunion.releasedAbortCount -- 1445
		}, -- 1445
		backCarry = {active = st.backCarry.active, handInHand = st.backCarry.handInHand, mounting = st.backCarry.mounting, atBench = st.backCarry.atBench}, -- 1447
		timeScale = timeScale, -- 1453
		reloadSession = { -- 1454
			active = st.reloadSession.active, -- 1455
			firstTime = st.reloadSession.firstTime, -- 1456
			elapsed = st.reloadSession.elapsed, -- 1457
			duration = st.reloadSession.duration, -- 1458
			path = __TS__ArraySlice(st.reloadSession.path), -- 1459
			previewEffect = st.reloadSession.previewEffect, -- 1460
			nextEffect = st.reloadSession.nextEffect, -- 1461
			invalidFlash = st.reloadSession.invalidFlash -- 1462
		}, -- 1462
		craftBench = { -- 1464
			active = st.craftBench.active, -- 1465
			firstCraftDone = st.craftBench.firstCraftDone, -- 1466
			justCraftedTimer = st.craftBench.justCraftedTimer, -- 1467
			inventory = cloneRecordNum(st.craftBench.inventory), -- 1468
			recipes = cloneRecipes(st.craftBench.recipes), -- 1469
			equippedWeapon = st.craftBench.equippedWeapon -- 1470
		}, -- 1470
		archive = { -- 1472
			childCleared = st.archive.childCleared, -- 1473
			soldierCleared = st.archive.soldierCleared, -- 1474
			artifactOwned = st.archive.artifactOwned, -- 1475
			museumPhase = st.archive.museumPhase, -- 1476
			museumSeen = st.archive.museumSeen -- 1477
		}, -- 1477
		roguelike = cloneRoguelike(st.roguelike), -- 1479
		assistHintsEnabled = self.assistHintsEnabled, -- 1480
		visualMode = visualMode, -- 1481
		dataSource = "rehearsal", -- 1482
		isRehearsal = true, -- 1483
		rehearsalTag = st.tag -- 1484
	} -- 1484
end -- 1349
function DualRouteContract.prototype.applyRehearsalIntent(self, st, intent) -- 1488
	if intent.kind == "gateReunionHold" then -- 1488
		if not st.gateReunion.active or st.gateReunion.completed then -- 1488
			return false -- 1491
		end -- 1491
		if not intent.holding and st.gateReunion.holding and st.gateReunion.holdProgress > 0 and st.gateReunion.holdProgress < 1 then -- 1491
			local ____st_gateReunion_87, ____releasedAbortCount_88 = st.gateReunion, "releasedAbortCount" -- 1491
			____st_gateReunion_87[____releasedAbortCount_88] = ____st_gateReunion_87[____releasedAbortCount_88] + 1 -- 1494
			st.gateReunion.holdProgress = 0 -- 1495
		end -- 1495
		st.gateReunion.holding = intent.holding -- 1497
		return true -- 1498
	end -- 1498
	if intent.kind == "reloadOpen" then -- 1498
		self:triggerMockReload(true) -- 1501
		return true -- 1502
	end -- 1502
	if intent.kind == "reloadTapNode" then -- 1502
		if not st.reloadSession.active then -- 1502
			return false -- 1506
		end -- 1506
		if #st.reloadSession.path == 0 then -- 1506
			local ____st_reloadSession_path_89 = st.reloadSession.path -- 1506
			____st_reloadSession_path_89[#____st_reloadSession_path_89 + 1] = 0 -- 1509
		end -- 1509
		if __TS__ArrayIndexOf(st.reloadSession.path, intent.node) >= 0 then -- 1509
			st.reloadSession.invalidFlash = 0.35 -- 1512
			st.reloadSession.path = {0} -- 1513
			st.reloadSession.previewEffect = "normal" -- 1514
			return false -- 1515
		end -- 1515
		local ____st_reloadSession_path_90 = st.reloadSession.path -- 1515
		____st_reloadSession_path_90[#____st_reloadSession_path_90 + 1] = intent.node -- 1517
		st.reloadSession.previewEffect = deriveReloadEffectFromPath(st.reloadSession.path) -- 1518
		if intent.node == 8 then -- 1518
			st.reloadSession.nextEffect = st.reloadSession.previewEffect -- 1520
			st.reloadSession.active = false -- 1521
			st.reloadSession.elapsed = 0 -- 1522
			st.reloadSession.path = {} -- 1523
			st.reloadSession.firstTime = false -- 1524
			st.timeScaleOverride = nil -- 1525
		end -- 1525
		return true -- 1527
	end -- 1527
	if intent.kind == "reloadPathPreview" then -- 1527
		if not st.reloadSession.active then -- 1527
			return false -- 1531
		end -- 1531
		st.reloadSession.path = __TS__ArraySlice(intent.path) -- 1533
		st.reloadSession.previewEffect = deriveReloadEffectFromPath(intent.path) -- 1534
		return true -- 1535
	end -- 1535
	if intent.kind == "reloadPathCommit" then -- 1535
		if not st.reloadSession.active then -- 1535
			return false -- 1539
		end -- 1539
		if #intent.path < 2 then -- 1539
			st.reloadSession.invalidFlash = 0.35 -- 1542
			st.reloadSession.path = {} -- 1543
			st.reloadSession.previewEffect = "normal" -- 1544
			return false -- 1545
		end -- 1545
		local effect = deriveReloadEffectFromPath(intent.path) -- 1547
		st.reloadSession.nextEffect = effect -- 1548
		st.reloadSession.previewEffect = effect -- 1549
		st.reloadSession.path = {} -- 1550
		st.reloadSession.active = false -- 1551
		st.reloadSession.elapsed = 0 -- 1552
		st.reloadSession.firstTime = false -- 1553
		st.timeScaleOverride = nil -- 1554
		return true -- 1555
	end -- 1555
	if intent.kind == "reloadCancel" or intent.kind == "reloadUseAmmo" then -- 1555
		st.reloadSession.active = false -- 1558
		st.reloadSession.elapsed = 0 -- 1559
		st.reloadSession.path = {} -- 1560
		st.reloadSession.previewEffect = "normal" -- 1561
		st.timeScaleOverride = nil -- 1562
		return true -- 1563
	end -- 1563
	if intent.kind == "craftSubmit" then -- 1563
		if not st.craftBench.active or st.handledCraftRequestIds[intent.requestId] == true then -- 1563
			return false -- 1567
		end -- 1567
		local target -- 1569
		local i = 0 -- 1570
		do -- 1570
			i = 0 -- 1571
			while i < #st.craftBench.recipes do -- 1571
				if st.craftBench.recipes[i + 1].id == intent.recipeId then -- 1571
					target = st.craftBench.recipes[i + 1] -- 1573
					break -- 1574
				end -- 1574
				i = i + 1 -- 1571
			end -- 1571
		end -- 1571
		if target == nil or target.crafted then -- 1571
			return false -- 1578
		end -- 1578
		for mat in pairs(target.cost) do -- 1580
			if (st.craftBench.inventory[mat] or 0) < target.cost[mat] then -- 1580
				return false -- 1582
			end -- 1582
		end -- 1582
		for mat in pairs(target.cost) do -- 1585
			st.craftBench.inventory[mat] = (st.craftBench.inventory[mat] or 0) - target.cost[mat] -- 1586
		end -- 1586
		st.handledCraftRequestIds[intent.requestId] = true -- 1588
		target.crafted = true -- 1589
		st.craftBench.equippedWeapon = target.id -- 1590
		st.craftBench.justCraftedTimer = st.craftBench.firstCraftDone and 0.45 or 1 -- 1591
		st.craftBench.firstCraftDone = true -- 1592
		return true -- 1593
	end -- 1593
	if intent.kind == "craftEquip" then -- 1593
		st.craftBench.equippedWeapon = intent.weaponId -- 1596
		return true -- 1597
	end -- 1597
	if intent.kind == "craftClose" then -- 1597
		st.craftBench.active = false -- 1600
		st.backCarry.atBench = false -- 1601
		return true -- 1602
	end -- 1602
	if intent.kind == "museumInteract" then -- 1602
		if intent.target == "well_pickup" and st.archive.museumPhase == "well_open" then -- 1602
			st.archive.artifactOwned = true -- 1606
			st.archive.museumPhase = "well_reflect" -- 1607
			return true -- 1608
		end -- 1608
		if intent.target == "enter_hall" and st.archive.museumPhase == "well_reflect" then -- 1608
			st.archive.museumPhase = "hall_walk" -- 1611
			return true -- 1612
		end -- 1612
		if intent.target == "lamp_turn" and st.archive.museumPhase == "hall_walk" then -- 1612
			st.archive.museumPhase = "lamp_turn" -- 1615
			return true -- 1616
		end -- 1616
		if intent.target == "begin_return_cabinet" and st.archive.museumPhase == "lamp_turn" then -- 1616
			st.archive.museumPhase = "return_cabinet" -- 1619
			return true -- 1620
		end -- 1620
		if intent.target == "return_cabinet" then -- 1620
			st.archive.museumPhase = "done" -- 1623
			st.archive.museumSeen = true -- 1624
			return true -- 1625
		end -- 1625
		return false -- 1627
	end -- 1627
	if intent.kind == "chooseTalent" then -- 1627
		local rg = st.roguelike -- 1630
		local id = rg.offers[intent.slot + 1] -- 1631
		if id == nil then -- 1631
			return false -- 1633
		end -- 1633
		rg.ranks[id] = (rg.ranks[id] or 0) + 1 -- 1635
		rg.totalRanks = rg.totalRanks + 1 -- 1636
		if id == "vitality" then -- 1636
			rg.maxHp = rg.maxHp + 1 -- 1638
			rg.hp = rg.hp + 1 -- 1639
		end -- 1639
		rg.offers = {} -- 1641
		rg.reloadTicksNow = computeDerivedReloadTicks(rg.ranks, rg.supplies) -- 1642
		rg.invulnTicksNow = computeDerivedInvulnTicks(rg.ranks) -- 1643
		rg.craftTicksNow = computeDerivedCraftTicks(rg.ranks) -- 1644
		return true -- 1645
	end -- 1645
	return false -- 1647
end -- 1488
return ____exports -- 1488