-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown, lastSafeSig, safeProbeTimer -- 66
local ____Dora = require("Dora") -- 1
local App = ____Dora.App -- 1
local Cache = ____Dora.Cache -- 1
local Size = ____Dora.Size -- 1
local Vec2 = ____Dora.Vec2 -- 1
local View = ____Dora.View -- 1
local ____target = require("Script.watch.target") -- 2
local getActiveTarget = ____target.getActiveTarget -- 2
local ____rooms = require("Script.watch.rooms") -- 3
local CULVERT = ____rooms.CULVERT -- 3
local CULVERT_WALLS = ____rooms.CULVERT_WALLS -- 3
local ROOMS = ____rooms.ROOMS -- 3
local TOWER_DESK = ____rooms.TOWER_DESK -- 3
local roomIndexByKey = ____rooms.roomIndexByKey -- 3
local ____input = require("Script.watch.input") -- 4
local Input = ____input.Input -- 4
local ____depth = require("Script.watch.depth") -- 5
local ACTOR_DEPTH_HALF = ____depth.ACTOR_DEPTH_HALF -- 5
local overlapsDepth = ____depth.overlapsDepth -- 5
local ____play = require("Script.watch.play") -- 6
local Play = ____play.Play -- 6
local ____clock = require("Script.watch.clock") -- 7
local STEP = ____clock.STEP -- 7
local StepClock = ____clock.StepClock -- 7
local ____controls_config = require("Script.watch.controls_config") -- 8
local saveControlSettings = ____controls_config.saveControlSettings -- 8
local ____platform = require("Script.watch.platform") -- 9
local canQuitApp = ____platform.canQuitApp -- 12
local canToggleFullscreen = ____platform.canToggleFullscreen -- 13
local computeStageViewport = ____platform.computeStageViewport -- 14
local getReleaseConfig = ____platform.getReleaseConfig -- 15
local isDesktopNative = ____platform.isDesktopNative -- 16
local isMobilePlatform = ____platform.isMobilePlatform -- 17
local isReleaseMode = ____platform.isReleaseMode -- 18
local ____frontend = require("Script.watch.fe.frontend") -- 20
local WatchFrontend = ____frontend.WatchFrontend -- 20
local ____run = require("Script.watch.run") -- 21
local createRun = ____run.createRun -- 21
local createStoryTalents = ____run.createStoryTalents -- 21
local normalizeLegacyTalent = ____run.normalizeLegacyTalent -- 21
local ____save = require("Script.watch.save") -- 22
local emptySave = ____save.emptySave -- 23
local loadSave = ____save.loadSave -- 23
local saveSave = ____save.saveSave -- 23
local setSaveFile = ____save.setSaveFile -- 23
local getSaveFile = ____save.getSaveFile -- 23
local markProfilePending = ____save.markProfilePending -- 24
local flushSaveProfile = ____save.flushProfile -- 24
local clearProfilePending = ____save.clearProfilePending -- 24
local profilePending = ____save.profilePending -- 24
local saveSession = ____save.saveSession -- 25
local clearSession = ____save.clearSession -- 25
local hasSessionSave = ____save.hasSessionSave -- 25
local setSessionFile = ____save.setSessionFile -- 25
local getSessionFile = ____save.getSessionFile -- 25
local listSaveSlots = ____save.listSaveSlots -- 26
local loadSlot = ____save.loadSlot -- 26
local saveSlot = ____save.saveSlot -- 26
local deleteSlot = ____save.deleteSlot -- 26
local nowUnixSeconds = ____save.nowUnixSeconds -- 26
function safeSigOf(s) -- 66
	return (((((tostring(s.left) .. ",") .. tostring(s.right)) .. ",") .. tostring(s.top)) .. ",") .. tostring(s.bottom) -- 67
end -- 67
function trimUnusedCache() -- 70
	do -- 70
		pcall(function() -- 70
			Cache:removeUnused() -- 72
		end) -- 72
	end -- 72
end -- 72
function refreshViewportIfSafeChanged() -- 78
	if root == nil or viewW <= 0 or viewH <= 0 then -- 79
		return -- 80
	end -- 80
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 82
	local sig = safeSigOf(probe.safe) -- 83
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 84
		applySize() -- 91
	end -- 91
end -- 91
function randomRunSeed() -- 95
	return math.max( -- 96
		1, -- 96
		math.floor(math.abs(App.rand)) % 2147483646 -- 96
	) -- 96
end -- 96
function syncPowerMode() -- 103
	if not isDesktopNative() then -- 104
		return -- 105
	end -- 105
	local wantIdle = not windowFocused -- 108
	if lastAppliedIdle == wantIdle then -- 109
		return -- 110
	end -- 110
	lastAppliedIdle = wantIdle -- 112
	do -- 112
		pcall(function() -- 112
			App.idled = wantIdle -- 114
		end) -- 114
	end -- 114
end -- 114
function onFirstUserGesture() -- 120
	if audioUnlocked or fe == nil then -- 121
		return -- 122
	end -- 122
	audioUnlocked = true -- 124
	fe.audio:unlockAndResyncAfterGesture() -- 125
end -- 125
function toggleFullscreen() -- 128
	if not canToggleFullscreen() then -- 129
		return false -- 130
	end -- 130
	do -- 130
		local function ____catch() -- 130
			return true, false -- 141
		end -- 141
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 141
			local next = not App.fullScreen -- 133
			App.fullScreen = next -- 134
			if input ~= nil then -- 135
				input.settings.fullscreen = next -- 136
				saveControlSettings(input.settings) -- 137
			end -- 137
			return true, next -- 139
		end) -- 139
		if not ____try then -- 139
			____hasReturned, ____returnValue = ____catch() -- 139
		end -- 139
		if ____hasReturned then -- 139
			return ____returnValue -- 132
		end -- 132
	end -- 132
end -- 132
function slotDisplayName(slot) -- 145
	if slot == "auto" then -- 146
		return "自动存档" -- 146
	end -- 146
	if slot == 1 then -- 147
		return "档案一" -- 147
	end -- 147
	if slot == 2 then -- 148
		return "档案二" -- 148
	end -- 148
	return "档案三" -- 149
end -- 149
function quitGame(saveBeforeQuit) -- 152
	if saveBeforeQuit == nil then -- 152
		saveBeforeQuit = true -- 152
	end -- 152
	flushProfile() -- 153
	if saveBeforeQuit then -- 154
		saveCurrentSession() -- 154
	end -- 154
	if input ~= nil and isDesktopNative() then -- 155
		do -- 155
			pcall(function() -- 155
				input.settings.fullscreen = App.fullScreen -- 157
				if not App.fullScreen then -- 158
					local ws = App.winSize -- 159
					if ws.width >= 640 and ws.height >= 360 then -- 160
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 161
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 162
					end -- 162
				end -- 162
				saveControlSettings(input.settings) -- 165
			end) -- 165
		end -- 165
	end -- 165
	if input ~= nil then -- 170
		input:clearTransient(false) -- 170
	end -- 170
	if fe ~= nil then -- 171
		fe.audio:stopRoomTransient() -- 172
	end -- 172
	if not canQuitApp() then -- 174
		current = 0 -- 176
		play = nil -- 177
		clock:reset() -- 178
		if fe ~= nil then -- 179
			fe.audio:stopRoomTransient() -- 180
			fe.screen = "title" -- 181
			fe.menus:resetInput() -- 182
		end -- 182
		return -- 184
	end -- 184
	App:shutdown() -- 186
end -- 186
function canSaveSession() -- 303
	if fe == nil or play == nil or storyRun == nil then -- 304
		return false -- 305
	end -- 305
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 307
	if fe.screen ~= "play" and not pausedChapters then -- 308
		return false -- 309
	end -- 309
	if storyRun.source ~= "official" or play.run.finished then -- 311
		return false -- 312
	end -- 312
	if play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 314
		return false -- 315
	end -- 315
	return true -- 317
end -- 317
function clearSessionForRestart(profileSaved) -- 321
	if profileSaved == nil then -- 321
		profileSaved = flushProfile() -- 321
	end -- 321
	if not profileSaved then -- 322
		if fe ~= nil then -- 323
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 323
		end -- 323
		return false -- 324
	end -- 324
	if not clearSession() then -- 326
		if fe ~= nil then -- 327
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 327
		end -- 327
		return false -- 328
	end -- 328
	if fe ~= nil then -- 330
		fe.menus:refreshSaveSlots() -- 330
	end -- 330
	return true -- 331
end -- 331
function exportSessionWithMeta() -- 334
	if play == nil then -- 335
		return nil -- 336
	end -- 336
	local snap = play:exportSession() -- 338
	snap.savedAt = nowUnixSeconds() -- 339
	snap.playSeconds = math.max( -- 340
		0, -- 340
		math.floor(runPlaySeconds) -- 340
	) -- 340
	return snap -- 341
end -- 341
function sessionMilestoneSignature(p) -- 344
	local inv = p.run.inventory -- 345
	local takenCount = 0 -- 346
	for k in pairs(p.run.taken) do -- 347
		if p.run.taken[k] == true then -- 348
			takenCount = takenCount + 1 -- 348
		end -- 348
	end -- 348
	local segCount = 0 -- 350
	for k in pairs(p.run.story.segments) do -- 351
		if p.run.story.segments[k] == true then -- 352
			segCount = segCount + 1 -- 352
		end -- 352
	end -- 352
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 354
end -- 354
function saveCurrentSession() -- 367
	if not canSaveSession() or play == nil then -- 368
		return false -- 369
	end -- 369
	local snap = exportSessionWithMeta() -- 371
	if snap == nil then -- 372
		return false -- 373
	end -- 373
	local ok = saveSession(snap) -- 375
	play.sessionDirty = not ok -- 376
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 377
	if ok then -- 378
		autosaveTimer = 0 -- 379
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 380
		lastAutosaveSig = sessionMilestoneSignature(play) -- 381
	end -- 381
	if fe ~= nil then -- 383
		fe.menus:refreshSaveSlots() -- 383
	end -- 383
	return ok -- 384
end -- 384
function saveToManualSlot(slot) -- 387
	if not canSaveSession() or play == nil then -- 388
		if fe ~= nil then -- 389
			fe:showToast("当前段落无法手动存档", 2) -- 389
		end -- 389
		return false -- 390
	end -- 390
	local snap = exportSessionWithMeta() -- 392
	if snap == nil then -- 393
		return false -- 394
	end -- 394
	local ok = saveSlot(slot, snap) -- 396
	if fe ~= nil then -- 397
		fe.menus:refreshSaveSlots() -- 397
	end -- 397
	if ok then -- 398
		if fe ~= nil then -- 399
			fe:showToast( -- 399
				"已保存至" .. slotDisplayName(slot), -- 399
				2 -- 399
			) -- 399
		end -- 399
	else -- 399
		if fe ~= nil then -- 401
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 401
		end -- 401
	end -- 401
	return ok -- 403
end -- 403
function deleteSaveSlotById(slot) -- 406
	local ok = deleteSlot(slot) -- 407
	if fe ~= nil then -- 408
		fe.menus:refreshSaveSlots() -- 408
	end -- 408
	if fe ~= nil then -- 409
		fe:showToast( -- 409
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 409
			2 -- 409
		) -- 409
	end -- 409
	return ok -- 410
end -- 410
function continueOfficialStory() -- 413
	return loadOfficialSlot("auto") -- 414
end -- 414
function loadOfficialSlot(slot) -- 417
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 418
		play:confirmEscortRestart() -- 420
		applyRoomTransition(play) -- 421
		if fe ~= nil then -- 422
			fe.screen = "play" -- 422
		end -- 422
		return play -- 423
	end -- 423
	local res = loadSlot(slot) -- 425
	if res.status ~= "ok" or res.state == nil then -- 426
		if fe ~= nil then -- 427
			fe.menus:refreshSaveSlots() -- 427
		end -- 427
		return nil -- 428
	end -- 428
	local s = res.state -- 430
	local idx = roomIndexByKey(s.roomKey) -- 431
	if idx < 0 then -- 432
		return nil -- 433
	end -- 433
	autosaveRetryAt = 0 -- 435
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 436
	autosaveTimer = 0 -- 437
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 438
	lastAutosaveSig = "" -- 439
	storyRun = createRun(s.seed, "official", profile) -- 440
	storyRun.checkpoint = s.checkpoint -- 441
	storyRun.story.route = s.route -- 442
	storyRun.story.hp = s.hp -- 443
	storyRun.story.maxHp = s.maxHp -- 444
	storyRun.story.hpAtGate = s.hpAtGate -- 445
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 446
	storyRun.story.settled = s.settled -- 447
	storyRun.story.phase = s.phase -- 448
	storyRun.story.countTick = s.countTick -- 449
	storyRun.story.phaseTick = s.phaseTick -- 450
	storyRun.story.handTicks = s.handTicks -- 451
	storyRun.story.handDone = s.handDone -- 452
	storyRun.story.lineSaid = s.lineSaid -- 453
	storyRun.story.tied = s.tied -- 454
	storyRun.story.carry = s.carry -- 455
	storyRun.story.escortDone = s.escortDone -- 456
	storyRun.story.craftedWeapon = s.craftedWeapon -- 457
	storyRun.story.equippedWeapon = s.equippedWeapon -- 458
	storyRun.inventory.wood = s.wood -- 459
	storyRun.inventory.bell = s.bell -- 460
	storyRun.inventory.scrap = s.scrap -- 461
	storyRun.inventory.wedge = s.wedge -- 462
	storyRun.inventory.ammo = s.ammo -- 463
	storyRun.inventory.shield = s.shield -- 464
	storyRun.inventory.pass = s.pass -- 465
	storyRun.inventory.quickbelt = s.quickbelt -- 466
	local k = 0 -- 467
	do -- 467
		k = 0 -- 468
		while k < #s.taken do -- 468
			storyRun.taken[s.taken[k + 1]] = true -- 469
			k = k + 1 -- 468
		end -- 468
	end -- 468
	do -- 468
		k = 0 -- 471
		while k < #s.segments do -- 471
			storyRun.story.segments[s.segments[k + 1]] = true -- 472
			k = k + 1 -- 471
		end -- 471
	end -- 471
	if s.campaignRoute ~= nil then -- 474
		storyRun.route = s.campaignRoute -- 475
	end -- 475
	if s.joined ~= nil then -- 477
		storyRun.joined = s.joined -- 478
	end -- 478
	if s.c1Latch ~= nil then -- 480
		storyRun.c1Latch = s.c1Latch -- 481
	end -- 481
	if s.c2Latch ~= nil then -- 483
		storyRun.c2Latch = s.c2Latch -- 484
	end -- 484
	if s.props ~= nil then -- 486
		do -- 486
			k = 0 -- 487
			while k < #s.props do -- 487
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 488
				local pid = parts[1] -- 489
				if pid ~= nil and pid ~= "" then -- 490
					local ____storyRun_props_40 = storyRun.props -- 491
					local ____temp_36 -- 492
					if parts[2] == nil then -- 492
						____temp_36 = true -- 492
					else -- 492
						____temp_36 = parts[2] == "1" -- 492
					end -- 492
					local ____temp_38 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 493
					local ____temp_39 = parts[4] == "1" -- 494
					local ____temp_37 -- 495
					if parts[5] == "1" then -- 495
						____temp_37 = true -- 495
					else -- 495
						____temp_37 = nil -- 495
					end -- 495
					____storyRun_props_40[pid] = {broken = ____temp_36, hp = ____temp_38, wedge = ____temp_39, revealed = ____temp_37} -- 491
				end -- 491
				k = k + 1 -- 487
			end -- 487
		end -- 487
	end -- 487
	local stTalents = createStoryTalents(s.seed) -- 500
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 501
		stTalents.randomState = s.talentSeed -- 502
	end -- 502
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 504
		stTalents.attempt = s.escortAttempt -- 505
	end -- 505
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 507
		stTalents.variant = s.escortVariant -- 508
	end -- 508
	stTalents.deferred = s.talentDeferred == true -- 510
	stTalents.room = s.talentRoom or "" -- 511
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 512
		do -- 512
			k = 0 -- 513
			while k < #s.talentRanks do -- 513
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 514
				local ____temp_41 -- 515
				if parts[1] ~= nil then -- 515
					____temp_41 = normalizeLegacyTalent(parts[1]) -- 515
				else -- 515
					____temp_41 = nil -- 515
				end -- 515
				local norm = ____temp_41 -- 515
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 516
				if norm ~= nil and rk > 0 then -- 517
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 518
				end -- 518
				k = k + 1 -- 513
			end -- 513
		end -- 513
	else -- 513
		stTalents.ranks.vitality = s.talentVitality or 0 -- 523
		stTalents.ranks.focus = s.talentReload or 0 -- 524
		stTalents.ranks.guard = s.talentGuard or 0 -- 525
		stTalents.ranks.salvage = s.talentCraft or 0 -- 526
	end -- 526
	if s.talentOffers ~= nil then -- 528
		do -- 528
			k = 0 -- 529
			while k < #s.talentOffers do -- 529
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 530
				if norm ~= nil then -- 531
					local ____stTalents_offers_42 = stTalents.offers -- 532
					____stTalents_offers_42[#____stTalents_offers_42 + 1] = norm -- 532
				end -- 532
				k = k + 1 -- 529
			end -- 529
		end -- 529
	end -- 529
	storyRun.story.talents = stTalents -- 536
	current = idx -- 537
	clock:reset() -- 538
	if fe ~= nil then -- 539
		fe.screen = "play" -- 540
	end -- 540
	play = nil -- 542
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 543
	local cur = play -- 544
	if cur ~= nil then -- 545
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 546
			cur.cartAxle = s.cartAxle -- 547
			cur.cartDocked = s.cartDocked -- 548
		end -- 548
		if s.playerX ~= nil and s.playerX >= 0 then -- 550
			cur.player.x = math.max( -- 551
				cur.room.minX + 16, -- 551
				math.min(cur.room.maxX - 16, s.playerX) -- 551
			) -- 551
			cur.player.y = math.max(0, s.playerY or 0) -- 552
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 553
				cur.player.depth = math.max( -- 554
					cur.room.depth.min, -- 554
					math.min(cur.room.depth.max, s.playerDepth) -- 554
				) -- 554
			end -- 554
			if cur.room.key == "tower" and cur.player.y < TOWER_DESK.h and overlapsDepth(cur.player.depth, TOWER_DESK.depth, ACTOR_DEPTH_HALF) then -- 557
				local deskLeft = cur.ox + TOWER_DESK.x -- 559
				local half = cur.player.w / 2 -- 560
				if cur.player.x + half > deskLeft and cur.player.x - half < deskLeft + TOWER_DESK.w then -- 561
					cur.player.x = deskLeft - half -- 562
				end -- 562
			end -- 562
			if cur.room.key == "village" then -- 565
				local p = cur.player -- 567
				for ____, wall in ipairs(CULVERT_WALLS) do -- 568
					local left = cur.ox + wall.x -- 569
					if p.x + p.w / 2 > left and p.x - p.w / 2 < left + wall.w and p.y < wall.y + wall.h and p.y + p.h > wall.y and overlapsDepth(p.depth, wall.depth, ACTOR_DEPTH_HALF) then -- 570
						p.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 573
						break -- 574
					end -- 574
				end -- 574
			end -- 574
		end -- 574
		if cur.room.key == "gate" then -- 579
			cur:restoreGateSession(s) -- 580
		end -- 580
		if cur.room.key == "village" then -- 582
			if s.hasBottle == true then -- 583
				cur.hasBottle = true -- 583
			end -- 583
			if s.villagePassed == true then -- 584
				cur.passed = true -- 584
			end -- 584
		end -- 584
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 587
			cur.phase = "prologue-wake" -- 593
		end -- 593
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 596
			cur.carryOn = true -- 597
			storyRun.story.carry = true -- 598
		end -- 598
	end -- 598
	return play -- 601
end -- 601
function flushProfile() -- 913
	local cur = play -- 914
	if cur ~= nil and cur.archiveDirty then -- 915
		cur.archiveDirty = false -- 916
		markProfilePending(profile) -- 917
	end -- 917
	local ok = flushSaveProfile() -- 919
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 920
	if not ok and cur ~= nil then -- 921
		cur.archiveDirty = true -- 922
	end -- 922
	return ok -- 924
end -- 924
function flushProfileOnFrame() -- 927
	if profilePending() and appClock < profileRetryAt then -- 928
		return false -- 928
	end -- 928
	return flushProfile() -- 929
end -- 929
function clearFinishedAutosave(p) -- 932
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 933
		return -- 934
	end -- 934
	if hasSessionSave() then -- 935
		if not clearSession() then -- 936
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 937
			return -- 938
		end -- 938
		if fe ~= nil then -- 940
			fe.menus:refreshSaveSlots() -- 940
		end -- 940
	end -- 940
	finishedAutosaveRetryAt = nil -- 942
end -- 942
function officialStartIndex() -- 946
	local mp = profile.museumPhase -- 947
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 948
	return inMuseum and math.max( -- 949
		0, -- 949
		roomIndexByKey("museum") -- 949
	) or 0 -- 949
end -- 949
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride) -- 952
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 955
		targetRun.story.route = "child" -- 957
		targetRun.story.settled = true -- 958
		targetRun.story.countTick = 1440 -- 959
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 960
		targetRun.story.route = "soldier" -- 962
		targetRun.story.settled = true -- 963
		targetRun.joined = true -- 964
		targetRun.story.handDone = true -- 965
		targetRun.story.tied = true -- 966
		local ____targetRun_story_81 = targetRun.story -- 967
		targetRun.story.maxHpAtGate = 3 -- 967
		____targetRun_story_81.hpAtGate = 3 -- 967
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 968
			targetRun.story.carry = true -- 969
		end -- 969
		if roomKey == "escort4" or roomKey == "escort5" then -- 971
			targetRun.inventory.wood = 2 -- 972
			targetRun.inventory.bell = 1 -- 973
		end -- 973
		if roomKey == "escort3" then -- 975
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 976
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 977
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 978
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 979
		end -- 979
	end -- 979
end -- 952
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute) -- 984
	if source == nil then -- 984
		source = "debug" -- 984
	end -- 984
	if fresh == nil then -- 984
		fresh = false -- 984
	end -- 984
	current = idx -- 985
	clock:reset() -- 986
	if fe ~= nil then -- 987
		fe.screen = "play" -- 988
	end -- 988
	play = nil -- 990
	if fresh or source == "chapter" or storyRun == nil then -- 992
		storyRun = createRun( -- 993
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 993
			source, -- 993
			profile -- 993
		) -- 993
		if fresh or source == "official" then -- 994
			autosaveRetryAt = 0 -- 995
			autosaveCooldown = 0 -- 996
			runPlaySeconds = 0 -- 997
			autosaveTimer = 0 -- 998
			lastAutosaveSig = "" -- 999
		end -- 999
		if source == "chapter" then -- 1001
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1002
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute) -- 1003
		end -- 1003
	else -- 1003
		storyRun.source = source -- 1006
	end -- 1006
	ensurePlay() -- 1008
	local firstPlay = play -- 1010
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 1011
		firstPlay.phase = "prologue-wake" -- 1013
	end -- 1013
	flushProfile() -- 1015
end -- 1015
function applySize() -- 1018
	if root == nil then -- 1019
		return -- 1020
	end -- 1020
	root.size = Size(viewW, viewH) -- 1022
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1023
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1024
	lastSafeSig = safeSigOf(stageVp.safe) -- 1025
	if input ~= nil then -- 1026
		input:setStageViewport(stageVp) -- 1027
	end -- 1027
	if fe ~= nil then -- 1029
		fe:setStagePlacement(stageVp) -- 1030
	end -- 1030
end -- 1030
function syncFrameAdapters(frameDt) -- 1034
	if input == nil then -- 1035
		return -- 1036
	end -- 1036
	local target = input.target -- 1038
	if not target.supportsTouch and not target.supportsGamepad then -- 1039
		return -- 1040
	end -- 1040
	local p = play -- 1042
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1043
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1044
		p, -- 1046
		stageVp.stageW, -- 1046
		stageVp.stageH, -- 1046
		input:isTouchMode() -- 1046
	) or ({}) -- 1047
	local isFs = false -- 1049
	if target:canToggleFullscreen() then -- 1050
		do -- 1050
			local function ____catch() -- 1050
				isFs = false -- 1054
			end -- 1054
			local ____try = pcall(function() -- 1054
				isFs = App.fullScreen -- 1052
			end) -- 1052
			if not ____try then -- 1052
				____catch() -- 1052
			end -- 1052
		end -- 1052
	end -- 1052
	local ____input_115 = input -- 1057
	local ____input_syncFrame_116 = input.syncFrame -- 1057
	local ____stageVp_107 = stageVp -- 1058
	local ____temp_108 = fe ~= nil and fe.screen or "title" -- 1060
	local ____storyRun_109 = storyRun -- 1062
	local ____isPlayMode_86 -- 1063
	if isPlayMode then -- 1063
		____isPlayMode_86 = fe and fe.cam -- 1063
	else -- 1063
		____isPlayMode_86 = nil -- 1063
	end -- 1063
	local ____input_110 = input -- 1064
	local ____temp_87 -- 1065
	if fe ~= nil then -- 1065
		____temp_87 = fe.contract:isAssistHintsEnabled() -- 1065
	else -- 1065
		____temp_87 = true -- 1065
	end -- 1065
	local ____temp_88 -- 1066
	if fe ~= nil then -- 1066
		____temp_88 = fe.audio:isAllMuted() -- 1066
	else -- 1066
		____temp_88 = false -- 1066
	end -- 1066
	local ____isFs_111 = isFs -- 1067
	local ____storyTalentBoxes_112 = storyTalentBoxes -- 1068
	local ____temp_89 -- 1069
	if p and fe then -- 1069
		____temp_89 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1069
	else -- 1069
		____temp_89 = nil -- 1069
	end -- 1069
	local ____temp_113 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1070
	local ____temp_114 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1071
	local ____p_reloadOpen_98 -- 1072
	if p and p.reloadOpen then -- 1072
		____p_reloadOpen_98 = fe and fe:getReloadWheelLayout() -- 1072
	else -- 1072
		____p_reloadOpen_98 = nil -- 1072
	end -- 1072
	local ____p_craftBench_active_103 -- 1073
	if p and p.craftBench.active then -- 1073
		____p_craftBench_active_103 = fe and fe:getCraftBenchSelectedIndex() -- 1073
	else -- 1073
		____p_craftBench_active_103 = nil -- 1073
	end -- 1073
	local ____temp_106 = fe and fe.roguelikeUi:isLedgerOpen() -- 1074
	if ____temp_106 == nil then -- 1074
		____temp_106 = false -- 1074
	end -- 1074
	____input_syncFrame_116(____input_115, { -- 1057
		viewport = ____stageVp_107, -- 1058
		mode = 1, -- 1059
		screen = ____temp_108, -- 1060
		play = p, -- 1061
		run = ____storyRun_109, -- 1062
		cam = ____isPlayMode_86, -- 1063
		input = ____input_110, -- 1064
		assistHintsEnabled = ____temp_87, -- 1065
		isMuted = ____temp_88, -- 1066
		isFullscreen = ____isFs_111, -- 1067
		storyTalentBoxes = ____storyTalentBoxes_112, -- 1068
		escortDeathBoxes = ____temp_89, -- 1069
		ledgerBox = ____temp_113, -- 1070
		talentToggleBox = ____temp_114, -- 1071
		reloadWheelLayout = ____p_reloadOpen_98, -- 1072
		craftSelectedIdx = ____p_craftBench_active_103, -- 1073
		ledgerOpen = ____temp_106, -- 1074
		dt = frameDt -- 1075
	}) -- 1075
end -- 1075
function renderTouchOverlay() -- 1079
	if input ~= nil then -- 1080
		input:renderOverlay() -- 1080
	end -- 1080
end -- 1080
function tick(frameDt) -- 1083
	appClock = appClock + math.min( -- 1084
		0.05, -- 1084
		math.max(0, frameDt) -- 1084
	) -- 1084
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1085
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1086
	if w ~= viewW or h ~= viewH then -- 1087
		viewW = w -- 1088
		viewH = h -- 1089
		applySize() -- 1090
	elseif isMobilePlatform() then -- 1091
		safeProbeTimer = safeProbeTimer + math.min( -- 1093
			0.1, -- 1093
			math.max(0, frameDt) -- 1093
		) -- 1093
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1094
			safeProbeTimer = 0 -- 1095
			refreshViewportIfSafeChanged() -- 1096
		end -- 1096
	end -- 1096
	if input == nil then -- 1099
		return -- 1100
	end -- 1100
	local prevInputMode = input.inputMode -- 1102
	syncFrameAdapters(frameDt) -- 1103
	input:update(frameDt) -- 1104
	if input.inputMode ~= prevInputMode then -- 1105
		syncFrameAdapters(0) -- 1107
	end -- 1107
	if input.userInteracted then -- 1110
		onFirstUserGesture() -- 1111
	end -- 1111
	if pendingWinSizeSaveTimer > 0 then -- 1113
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1114
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1115
			do -- 1115
				pcall(function() -- 1115
					if not App.fullScreen then -- 1117
						local ws = App.winSize -- 1118
						if ws.width >= 640 and ws.height >= 360 then -- 1119
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1120
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1121
							saveControlSettings(input.settings) -- 1122
						end -- 1122
					end -- 1122
				end) -- 1122
			end -- 1122
		end -- 1122
	end -- 1122
	if input.muteTogglePressed and fe ~= nil then -- 1130
		input.muteTogglePressed = false -- 1131
		local muted = fe.audio:toggleAllMuted() -- 1132
		input.settings.muted = muted -- 1133
		saveControlSettings(input.settings) -- 1134
	end -- 1134
	if input.fullscreenTogglePressed then -- 1136
		input.fullscreenTogglePressed = false -- 1137
		toggleFullscreen() -- 1138
	end -- 1138
	syncPowerMode() -- 1140
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1141
		startupNoticeShown = true -- 1142
		local rel = getReleaseConfig() -- 1143
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1144
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1145
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1146
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1147
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1148
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1149
		end -- 1149
	end -- 1149
	if input.artifactTogglePressed then -- 1152
		input.artifactTogglePressed = false -- 1153
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1154
			play:toggleArtifactWeapon() -- 1156
		end -- 1156
	end -- 1156
	if input.bottleCanceled and play ~= nil then -- 1159
		input.bottleCanceled = false -- 1160
		play:cancelBottleAim(input) -- 1161
	end -- 1161
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1164
		if fe:canPickStoryTalent(play) then -- 1167
			play:chooseTalent(input.pickRoom - 1) -- 1168
		end -- 1168
	end -- 1168
	input.pickRoom = 0 -- 1171
	tickFrontend(frameDt) -- 1172
	renderTouchOverlay() -- 1173
end -- 1173
function registerPlay() -- 1177
	local reg = _G.package.loaded -- 1178
	reg["watch.play"] = play -- 1179
	reg["watch.room"] = ROOMS[current + 1].key -- 1180
end -- 1180
function ensurePlay(resume) -- 1184
	if storyRun == nil then -- 1187
		storyRun = createRun(20261124, "debug", profile) -- 1188
	end -- 1188
	finishedAutosaveRetryAt = 0 -- 1190
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1191
	registerPlay() -- 1192
	clock:reset() -- 1193
	if fe ~= nil then -- 1194
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1195
	end -- 1195
end -- 1195
function applyRoomTransition(p) -- 1200
	if p.wantRoom == "" then -- 1201
		return false -- 1202
	end -- 1202
	local key = p.wantRoom -- 1204
	p.wantRoom = "" -- 1205
	local idx = roomIndexByKey(key) -- 1206
	if idx < 0 then -- 1207
		return false -- 1208
	end -- 1208
	local profileSaved = flushProfile() -- 1213
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1214
		p.restartStory = false -- 1215
		if fe ~= nil then -- 1216
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1217
			fe.screen = "epilogue" -- 1218
		end -- 1218
		if input ~= nil then -- 1220
			input:clearTransient(true) -- 1220
		end -- 1220
		return true -- 1221
	end -- 1221
	local leaving = p:drainEvents() -- 1223
	if p.restartStory then -- 1224
		local nextSource = storyRun and storyRun.source or "debug" -- 1225
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1226
		storyRun = createRun(nextSeed, nextSource, profile) -- 1227
	end -- 1227
	current = idx -- 1229
	trimUnusedCache() -- 1230
	ensurePlay() -- 1231
	local fresh = play -- 1232
	if fresh ~= nil then -- 1233
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1234
			fresh.phase = "prologue-wake" -- 1235
		end -- 1235
		fresh:adoptEvents(leaving) -- 1237
	end -- 1237
	if not p.restartStory then -- 1239
		saveCurrentSession() -- 1240
	end -- 1240
	clock:reset() -- 1242
	return true -- 1243
end -- 1243
function tickFrontend(frameDt) -- 1246
	if fe == nil or input == nil then -- 1247
		return -- 1248
	end -- 1248
	if fe.screen ~= "play" then -- 1252
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1253
		local ____profilePending_result_129 -- 1254
		if profilePending() then -- 1254
			____profilePending_result_129 = flushProfileOnFrame() -- 1254
		else -- 1254
			____profilePending_result_129 = retryCleanup -- 1254
		end -- 1254
		local resumeCleanup = ____profilePending_result_129 -- 1254
		if resumeCleanup and play ~= nil then -- 1255
			clearFinishedAutosave(play) -- 1256
		end -- 1256
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1258
		input:consumeEdges() -- 1259
		if act.type == "splashDone" then -- 1260
			fe.menus:resetInput() -- 1261
			fe.screen = "title" -- 1262
		elseif act.type == "continue" then -- 1263
			if continueOfficialStory() == nil then -- 1264
				fe:showToast("读取存档失败", 2.2) -- 1265
			end -- 1265
		elseif act.type == "start" or act.type == "replayStory" then -- 1267
			if clearSessionForRestart() then -- 1268
				enterPlayRoom( -- 1268
					officialStartIndex(), -- 1268
					"official", -- 1268
					true -- 1268
				) -- 1268
			end -- 1268
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1269
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1270
				fe.menus:confirmUnsavedExit(act) -- 1271
			else -- 1271
				enterPlayRoom( -- 1273
					act.roomIndex, -- 1273
					"chapter", -- 1273
					false, -- 1273
					nil, -- 1273
					act.route -- 1273
				) -- 1273
			end -- 1273
		elseif act.type == "openChapters" then -- 1275
			fe.menus:openChapters() -- 1276
			fe.screen = "chapters" -- 1277
		elseif act.type == "openControls" then -- 1278
			fe.menus:resetInput() -- 1279
			fe.screen = "controls" -- 1280
		elseif act.type == "openSaves" then -- 1281
			fe.menus:openSaves(false) -- 1282
			fe.screen = "saves" -- 1283
		elseif act.type == "openSettings" then -- 1284
			fe.menus:openSettings() -- 1285
			fe.screen = "settings" -- 1286
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1287
			if loadOfficialSlot(act.slot) ~= nil then -- 1288
				fe:showToast( -- 1289
					"已读取" .. slotDisplayName(act.slot), -- 1289
					2 -- 1289
				) -- 1289
			else -- 1289
				fe:showToast("读取存档失败", 2.2) -- 1291
			end -- 1291
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1293
			deleteSaveSlotById(act.slot) -- 1294
		elseif act.type == "openHistory" then -- 1295
			fe.menus:openHistory(true) -- 1296
			fe.screen = "history" -- 1297
		elseif act.type == "backEpilogue" then -- 1298
			fe.menus:resetInput() -- 1299
			fe.screen = "epilogue" -- 1300
		elseif act.type == "backTitle" then -- 1301
			fe.menus:resetInput() -- 1302
			fe.screen = "title" -- 1303
		elseif act.type == "backPause" then -- 1304
			fe.menus:resetInput() -- 1305
			fe.screen = "play" -- 1306
		elseif act.type == "quit" then -- 1307
			quitGame() -- 1308
		end -- 1308
		return -- 1310
	end -- 1310
	if play == nil then -- 1314
		ensurePlay() -- 1315
	end -- 1315
	if play == nil then -- 1317
		return -- 1318
	end -- 1318
	local p = play -- 1320
	p.aimX = input.mx -- 1322
	p.aimY = input.my -- 1323
	local zoneTap = input.touchZoneTap -- 1325
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1326
		input.touchZoneTap = "" -- 1326
	end -- 1326
	if not p.paused and zoneTap ~= "" then -- 1329
		if zoneTap == "tactical:use" then -- 1330
			p:useTacticalItem() -- 1331
			input.fire.pressed = false -- 1332
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1333
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1334
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1335
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1336
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1337
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1338
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1339
			fe.roguelikeUi:closeLedger() -- 1340
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1341
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1342
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1343
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1344
			fe:confirmCraftBenchFromTouch(p) -- 1345
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1346
			local cIdx = __TS__ParseInt( -- 1347
				string.sub(zoneTap, 12), -- 1347
				10 -- 1347
			) -- 1347
			if cIdx >= 0 then -- 1348
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1349
			end -- 1349
		end -- 1349
	end -- 1349
	if not p.paused and p.escortFailed then -- 1355
		local deathAction = "" -- 1356
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1357
			deathAction = "retry" -- 1358
		elseif zoneTap == "escort:title" then -- 1359
			deathAction = "title" -- 1360
		else -- 1360
			if input.navLeft or input.navPrevTab then -- 1362
				fe.roguelikeUi.deathSelected = 0 -- 1363
			elseif input.navRight or input.navNextTab then -- 1364
				fe.roguelikeUi.deathSelected = 1 -- 1365
			end -- 1365
			if input.pause.pressed or input.navBack then -- 1367
				deathAction = "title" -- 1368
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1369
				deathAction = "retry" -- 1370
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1371
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1372
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1373
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1375
			end -- 1375
		end -- 1375
		if deathAction == "retry" then -- 1378
			input:consumeEdges() -- 1379
			p:confirmEscortRestart() -- 1380
			applyRoomTransition(p) -- 1381
			return -- 1382
		end -- 1382
		if deathAction == "title" then -- 1384
			input:consumeEdges() -- 1385
			fe.audio:stopRoomTransient() -- 1386
			fe.menus:resetInput() -- 1387
			fe.screen = "title" -- 1388
			input:clearTransient(true) -- 1389
			return -- 1390
		end -- 1390
		input.pause.pressed = false -- 1392
		input.retry.pressed = false -- 1393
		input.fire.pressed = false -- 1394
	end -- 1394
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1397
		clock:reset() -- 1398
		fe:renderPlay( -- 1399
			frameDt, -- 1399
			p, -- 1399
			input, -- 1399
			stageVp.stageW, -- 1399
			stageVp.stageH -- 1399
		) -- 1399
		input:consumeEdges() -- 1400
		return -- 1401
	end -- 1401
	local offers = p:getStoryTalentOffers() -- 1404
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1405
		if fe.hud.talentSelected >= #offers then -- 1406
			fe.hud.talentSelected = 0 -- 1407
		end -- 1407
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1409
			local idx = __TS__ParseInt( -- 1410
				string.sub(zoneTap, 8), -- 1410
				10 -- 1410
			) -- 1410
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1411
				fe.hud.talentSelected = idx -- 1412
				input.fire.pressed = false -- 1413
			end -- 1413
		else -- 1413
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1416
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1419
			if totalDelta ~= 0 then -- 1420
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1421
				input.talentDelta = 0 -- 1422
			end -- 1422
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1424
				p:chooseTalent(fe.hud.talentSelected) -- 1425
				input.talentConfirm = false -- 1426
				input.fire.pressed = false -- 1427
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1428
				input.fire.pressed = false -- 1430
			end -- 1430
		end -- 1430
	end -- 1430
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1436
		if input.navConfirm then -- 1437
			input.interact.pressed = true -- 1438
		end -- 1438
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1440
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1441
			local profileSaved = flushProfile() -- 1442
			if profileSaved then -- 1443
				clearFinishedAutosave(p) -- 1443
			end -- 1443
			fe.audio:stopRoomTransient() -- 1444
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1445
			fe.screen = "epilogue" -- 1449
			input:clearTransient(true) -- 1450
			input:consumeEdges() -- 1451
			return -- 1452
		end -- 1452
	end -- 1452
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1456
		p:closeCraftBench() -- 1457
		input:consumeEdges() -- 1458
		return -- 1459
	end -- 1459
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1461
		input.pause.pressed = true -- 1462
		input.fire.pressed = false -- 1463
		input.fire.held = false -- 1464
		input.uiPressed = false -- 1465
	end -- 1465
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1467
		p.paused = true -- 1468
		p:cancelBottleAim(input) -- 1469
		saveCurrentSession() -- 1470
		fe.menus:openPause() -- 1471
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1472
		input:clearTransient(true) -- 1473
		input:consumeEdges() -- 1474
	end -- 1474
	if p.paused then -- 1477
		clock:reset() -- 1479
		local pauseAct = fe:renderPlay( -- 1480
			frameDt, -- 1480
			p, -- 1480
			input, -- 1480
			stageVp.stageW, -- 1480
			stageVp.stageH -- 1480
		) -- 1480
		input:consumeEdges() -- 1481
		if pauseAct.type == "resume" then -- 1482
			p.paused = false -- 1483
		elseif pauseAct.type == "retry" then -- 1484
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1485
				p:restartEscortRun() -- 1486
				applyRoomTransition(p) -- 1487
			else -- 1487
				ensurePlay({checkpoint = p.checkpoint}) -- 1489
			end -- 1489
		elseif pauseAct.type == "openChapters" then -- 1491
			fe.audio:stopRoomTransient() -- 1492
			fe.audio:setPaused(false) -- 1493
			fe.menus:openChapters(current, p.storyRoute) -- 1494
			fe.screen = "chapters" -- 1495
		elseif pauseAct.type == "toggleFullscreen" then -- 1496
			toggleFullscreen() -- 1497
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1498
			saveToManualSlot(pauseAct.slot) -- 1499
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1500
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1501
				fe:showToast( -- 1502
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1502
					2 -- 1502
				) -- 1502
			else -- 1502
				fe:showToast("读取存档失败", 2.2) -- 1504
			end -- 1504
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1506
			deleteSaveSlotById(pauseAct.slot) -- 1507
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1508
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1509
				fe.menus:confirmUnsavedExit(pauseAct) -- 1510
			elseif pauseAct.type == "quit" then -- 1511
				quitGame(false) -- 1512
			else -- 1512
				fe.menus:refreshSaveSlots() -- 1514
				fe.audio:stopRoomTransient() -- 1515
				trimUnusedCache() -- 1516
				fe.menus:resetInput() -- 1517
				fe.screen = "title" -- 1518
			end -- 1518
		end -- 1518
		return -- 1521
	end -- 1521
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1524
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1525
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1527
		input:consumeEdges() -- 1528
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1529
			p:restartEscortRun() -- 1531
			applyRoomTransition(p) -- 1532
		else -- 1532
			ensurePlay({checkpoint = p.checkpoint}) -- 1535
		end -- 1535
		return -- 1537
	end -- 1537
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1540
	if worldPromptClick == "tap" then -- 1541
		input.interact.pressed = true -- 1542
		input.interact.held = true -- 1543
		input.frameInteractPressed = true -- 1544
		input.fire.pressed = false -- 1545
		input.fire.held = false -- 1546
	elseif worldPromptClick == "hold" then -- 1547
		if input.uiPressed or input.fire.pressed then -- 1548
			input.interact.pressed = true -- 1549
			input.frameInteractPressed = true -- 1550
		end -- 1550
		input.interact.held = true -- 1552
		input.fire.pressed = false -- 1553
		input.fire.held = false -- 1554
	end -- 1554
	local steps = clock:advance(frameDt) -- 1557
	local i = 0 -- 1558
	do -- 1558
		i = 0 -- 1559
		while i < steps do -- 1559
			input:beginStep(i == 0) -- 1560
			p:update(STEP, input) -- 1561
			input:endStep() -- 1562
			if p.wantRoom ~= "" then -- 1563
				break -- 1564
			end -- 1564
			i = i + 1 -- 1559
		end -- 1559
	end -- 1559
	if applyRoomTransition(p) then -- 1569
		return -- 1570
	end -- 1570
	local profileSaved = flushProfileOnFrame() -- 1574
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1575
		runPlaySeconds = runPlaySeconds + math.min( -- 1576
			0.1, -- 1576
			math.max(0, frameDt) -- 1576
		) -- 1576
		autosaveTimer = autosaveTimer + math.min( -- 1577
			0.1, -- 1577
			math.max(0, frameDt) -- 1577
		) -- 1577
		if autosaveCooldown > 0 then -- 1578
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1579
		end -- 1579
	end -- 1579
	if p.run.finished then -- 1582
		if profileSaved then -- 1583
			clearFinishedAutosave(p) -- 1583
		end -- 1583
	elseif p.sessionDirty then -- 1584
		if appClock >= autosaveRetryAt then -- 1585
			saveCurrentSession() -- 1585
		end -- 1585
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1586
		local sig = sessionMilestoneSignature(p) -- 1587
		if lastAutosaveSig == "" then -- 1588
			lastAutosaveSig = sig -- 1589
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1590
			saveCurrentSession() -- 1591
		end -- 1591
	end -- 1591
	fe:renderPlay( -- 1594
		frameDt, -- 1594
		p, -- 1594
		input, -- 1594
		stageVp.stageW, -- 1594
		stageVp.stageH -- 1594
	) -- 1594
end -- 1594
profile = emptySave() -- 34
profileStatus = "missing" -- 35
local profileDetail = "" -- 36
current = 0 -- 37
viewW = 0 -- 38
viewH = 0 -- 39
clock = __TS__New(StepClock) -- 43
stageVp = computeStageViewport(1280, 720) -- 44
audioUnlocked = false -- 46
appClock = 0 -- 47
local lastBackPressClock = -10 -- 48
runPlaySeconds = 0 -- 49
autosaveTimer = 0 -- 50
AUTOSAVE_INTERVAL_AFTER_WRITE = 2.5 -- 51
autosaveCooldown = 0 -- 52
autosaveRetryAt = 0 -- 53
profileRetryAt = 0 -- 54
finishedAutosaveRetryAt = 0 -- 56
lastAutosaveSig = "" -- 57
windowFocused = true -- 58
pendingWinSizeSaveTimer = -1 -- 60
startupNoticeShown = false -- 61
lastSafeSig = "" -- 62
safeProbeTimer = 0 -- 63
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 64
local function isReleaseBuild() -- 99
	return isReleaseMode() -- 100
end -- 99
local function handleBackButton() -- 189
	if fe == nil then -- 190
		return -- 191
	end -- 191
	if fe.screen == "splash" then -- 193
		fe.menus:resetSplash() -- 194
		fe.screen = "title" -- 195
		fe.menus:resetInput() -- 196
		return -- 197
	end -- 197
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 199
		fe.menus:triggerBack() -- 200
		return -- 201
	end -- 201
	if fe.screen == "title" then -- 203
		if not canQuitApp() then -- 204
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 205
			return -- 206
		end -- 206
		if appClock - lastBackPressClock <= 2 then -- 208
			quitGame() -- 209
		else -- 209
			lastBackPressClock = appClock -- 211
			fe:showToast("再按一次返回退出游戏", 2) -- 212
		end -- 212
		return -- 214
	end -- 214
	if fe.screen == "play" and play ~= nil then -- 216
		if play.escortFailed then -- 217
			fe.audio:stopRoomTransient() -- 218
			fe.menus:resetInput() -- 219
			fe.screen = "title" -- 220
			if input ~= nil then -- 221
				input:clearTransient(true) -- 221
			end -- 221
			return -- 222
		end -- 222
		if fe.roguelikeUi:isLedgerOpen() then -- 224
			fe.roguelikeUi:closeLedger() -- 225
			return -- 226
		end -- 226
		if play.paused then -- 228
			fe.menus:triggerBack() -- 229
			return -- 230
		end -- 230
		if play.craftBench.active then -- 232
			play:closeCraftBench() -- 233
			return -- 234
		end -- 234
		play.paused = true -- 236
		play:cancelBottleAim(input) -- 237
		saveCurrentSession() -- 238
		fe.menus:openPause() -- 239
		if input ~= nil then -- 240
			input:clearTransient(true) -- 240
		end -- 240
	end -- 240
end -- 189
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 249
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 251
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 252
		quitGame() -- 253
		return -- 254
	end -- 254
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 257
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 258
		fe.screen = "play" -- 259
	end -- 259
	if fe.screen == "splash" then -- 261
		fe.menus:resetSplash() -- 262
		fe.screen = "title" -- 263
		fe.menus:focusQuit("title") -- 264
		fe:showToast( -- 265
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 265
			2.6 -- 265
		) -- 265
		return -- 266
	end -- 266
	if fe.screen == "play" and play ~= nil then -- 268
		if fe.roguelikeUi:isLedgerOpen() then -- 269
			fe.roguelikeUi:closeLedger() -- 270
		end -- 270
		if not play.paused then -- 272
			if play.craftBench.active then -- 273
				play:closeCraftBench() -- 274
			end -- 274
			play.paused = true -- 276
			play:cancelBottleAim(input) -- 277
			local saved = saveCurrentSession() -- 278
			fe.menus:openPause() -- 279
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 280
			if input ~= nil then -- 281
				input:clearTransient(true) -- 281
			end -- 281
			syncPowerMode() -- 282
			fe:showToast( -- 283
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 283
				3 -- 283
			) -- 283
			return -- 284
		end -- 284
		fe.menus:focusQuit("play") -- 286
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 287
		fe:showToast( -- 288
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 288
			2.6 -- 288
		) -- 288
		return -- 289
	end -- 289
	if fe.screen == "title" then -- 291
		fe.menus:focusQuit("title") -- 292
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 293
		fe:showToast( -- 294
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 294
			2.6 -- 294
		) -- 294
		return -- 295
	end -- 295
	fe.screen = "title" -- 297
	fe.menus:focusQuit("title") -- 298
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 299
	fe:showToast( -- 300
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 300
		2.6 -- 300
	) -- 300
end -- 249
function ____exports.start(parent, _initialMode, startScreen) -- 604
	if _initialMode == nil then -- 604
		_initialMode = 1 -- 604
	end -- 604
	if startScreen == nil then -- 604
		startScreen = "title" -- 604
	end -- 604
	root = parent -- 605
	local loaded = loadSave() -- 609
	profile = loaded.state -- 610
	profileStatus = loaded.status -- 611
	profileDetail = loaded.detail -- 612
	fe = __TS__New(WatchFrontend, parent) -- 613
	fe.screen = startScreen -- 614
	if startScreen == "splash" then -- 615
		fe.menus:resetSplash() -- 616
	end -- 616
	fe.menus:refreshSaveSlots() -- 618
	fe:setVisible(true) -- 619
	input = __TS__New(Input) -- 621
	fe.audio:applyUserVolumes(input.settings) -- 622
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 623
	if input.settings.muted then -- 624
		fe.audio:setAllMuted(true) -- 625
	end -- 625
	fe.menus.onToggleFullscreen = function() -- 627
		toggleFullscreen() -- 628
	end -- 627
	fe.menus.onViewportSettingsChanged = function() -- 630
		applySize() -- 631
	end -- 630
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 634
		do -- 634
			pcall(function() -- 634
				if input.settings.fullscreen then -- 636
					if not App.fullScreen then -- 637
						App.fullScreen = true -- 638
					end -- 638
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 640
					local curSize = App.winSize -- 641
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 642
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 644
					end -- 644
				end -- 644
			end) -- 644
		end -- 644
	end -- 644
	windowFocused = true -- 651
	lastAppliedIdle = nil -- 652
	startupNoticeShown = false -- 653
	syncPowerMode() -- 654
	input:attach( -- 655
		parent, -- 655
		{ -- 655
			onFirstUserGesture = function() -- 656
				onFirstUserGesture() -- 657
			end, -- 656
			onToggleFullscreen = function() -- 659
				toggleFullscreen() -- 660
			end, -- 659
			onKeyDownEvent = function(____, key) -- 662
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 663
					if key == "1" or key == "2" or key == "3" then -- 664
						if input ~= nil then -- 665
							input:requestPickRoom(__TS__Number(key)) -- 665
						end -- 665
						return -- 666
					end -- 666
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 668
						play:toggleArtifactWeapon() -- 669
						return -- 670
					end -- 670
				end -- 670
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 673
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 674
					fe.menus:onKeyEvent(key) -- 675
				end -- 675
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 677
					if key == "E" then -- 678
						input.interact.pressed = true -- 679
					elseif key == "Space" then -- 680
						input.jump.pressed = true -- 681
					elseif key == "Escape" then -- 682
						input.pause.pressed = true -- 683
					end -- 683
				end -- 683
			end -- 662
		} -- 662
	) -- 662
	parent:gslot( -- 690
		"AppChange", -- 690
		function(settingName) -- 690
			if settingName == "Size" then -- 691
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 692
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 693
				if curW > 0 and curH > 0 then -- 694
					viewW = curW -- 695
					viewH = curH -- 696
					applySize() -- 697
				end -- 697
				if input ~= nil and isDesktopNative() then -- 699
					pendingWinSizeSaveTimer = 0.45 -- 700
				end -- 700
				return -- 702
			end -- 702
			if input == nil or not isDesktopNative() then -- 704
				return -- 705
			end -- 705
			if settingName == "FullScreen" then -- 707
				do -- 707
					pcall(function() -- 707
						input.settings.fullscreen = App.fullScreen -- 709
						saveControlSettings(input.settings) -- 710
					end) -- 710
				end -- 710
			end -- 710
		end -- 690
	) -- 690
	parent:gslot( -- 718
		"AppEvent", -- 718
		function(eventType, payload) -- 718
			if eventType == "BackButton" then -- 719
				handleBackButton() -- 720
				return -- 721
			end -- 721
			if eventType == "LowMemory" then -- 723
				trimUnusedCache() -- 724
				return -- 725
			end -- 725
			if eventType == "WindowClose" then -- 727
				handleWindowClose(type(payload) == "number" and payload or nil) -- 728
				return -- 729
			end -- 729
			if eventType == "Quit" or eventType == "Shutdown" then -- 731
				flushProfile() -- 732
				saveCurrentSession() -- 733
				if input ~= nil then -- 734
					input:clearTransient(false) -- 734
				end -- 734
				return -- 735
			end -- 735
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 737
				windowFocused = false -- 738
				flushProfile() -- 739
				saveCurrentSession() -- 740
				if input ~= nil then -- 741
					input:clearTransient(true) -- 741
				end -- 741
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 742
					play.paused = true -- 743
					play:cancelBottleAim(input) -- 744
					fe.menus:openPause() -- 745
				end -- 745
				if fe ~= nil then -- 747
					fe.audio:setPaused(true) -- 748
				end -- 748
				syncPowerMode() -- 750
				return -- 751
			end -- 751
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 753
				windowFocused = true -- 754
				if fe ~= nil then -- 755
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 756
					fe.audio:setPaused(paused) -- 757
				end -- 757
				syncPowerMode() -- 759
				if isMobilePlatform() then -- 760
					safeProbeTimer = 0 -- 761
					refreshViewportIfSafeChanged() -- 762
				end -- 762
			end -- 762
		end -- 718
	) -- 718
	viewW = View.size.width -- 767
	viewH = View.size.height -- 768
	applySize() -- 769
	local reg = _G.package.loaded -- 772
	reg["watch.input"] = input -- 773
	reg["watch.touch"] = input:getTouchRouter() -- 774
	reg["watch.gamepad"] = input:getGamepadRouter() -- 775
	reg["watch.fe"] = { -- 776
		setScreen = function(sc) -- 777
			if fe == nil then -- 778
				return -- 779
			end -- 779
			clock:reset() -- 781
			fe.screen = sc -- 782
			if sc == "splash" then -- 783
				fe.menus:resetSplash() -- 784
			elseif sc == "chapters" then -- 785
				fe.menus:openChapters() -- 786
			elseif sc == "epilogue" then -- 787
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 788
			elseif sc == "history" then -- 792
				fe.menus:openHistory(false) -- 793
			else -- 793
				fe.menus:resetInput() -- 795
			end -- 795
			if sc == "play" then -- 797
				ensurePlay() -- 798
			end -- 798
		end, -- 777
		jumpRoom = function(keyOrIdx) -- 801
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 802
			if idx >= 0 and idx < #ROOMS then -- 803
				enterPlayRoom(idx, "debug") -- 804
			end -- 804
		end, -- 801
		getPlay = function() return play end, -- 807
		getFrontend = function() return fe end, -- 808
		startStory = function(seed) -- 810
			enterPlayRoom( -- 811
				officialStartIndex(), -- 811
				"official", -- 811
				true, -- 811
				seed -- 811
			) -- 811
			return play -- 812
		end, -- 810
		previewChapter = function(idx, routeOrSeed, seed) -- 815
			enterPlayRoom( -- 816
				idx, -- 816
				"chapter", -- 816
				false, -- 816
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 816
				type(routeOrSeed) == "string" and routeOrSeed or nil -- 817
			) -- 817
			return play -- 818
		end, -- 815
		getStoryRun = function() return storyRun end, -- 820
		getProfilePending = function() return profilePending() end, -- 821
		flushProfileNow = function() return flushProfile() end, -- 822
		getProfile = function() return profile end, -- 824
		getProfileStatus = function() return profileStatus end, -- 825
		getProfileDetail = function() return profileDetail end, -- 826
		useTestSave = function(name) -- 827
			setSaveFile(name) -- 828
			setSessionFile(name == "" and "" or name .. ".session") -- 829
			clearProfilePending() -- 830
			local loaded = loadSave() -- 831
			profile = loaded.state -- 832
			profileStatus = loaded.status -- 833
			profileDetail = loaded.detail -- 834
			if fe ~= nil then -- 835
				fe.menus:refreshSaveSlots() -- 835
			end -- 835
		end, -- 827
		useTestSession = function(name) -- 837
			setSessionFile(name) -- 838
			if fe ~= nil then -- 839
				fe.menus:refreshSaveSlots() -- 839
			end -- 839
		end, -- 837
		getSessionFile = getSessionFile, -- 841
		hasSessionSave = hasSessionSave, -- 842
		saveSessionNow = function() return saveCurrentSession() end, -- 843
		clearSessionNow = function() -- 844
			local ok = clearSession() -- 845
			if fe ~= nil then -- 846
				fe.menus:refreshSaveSlots() -- 846
			end -- 846
			return ok -- 847
		end, -- 844
		continueStory = function() return continueOfficialStory() end, -- 849
		listSaveSlots = function() return listSaveSlots() end, -- 850
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 851
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 852
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 853
		canSaveSession = function() return canSaveSession() end, -- 854
		saveNow = function() return saveSave(profile) end, -- 855
		getSaveFile = getSaveFile, -- 856
		isRelease = function() return isReleaseBuild() end, -- 857
		getReleaseVersion = function() -- 858
			local ____opt_57 = getReleaseConfig() -- 858
			return ____opt_57 and ____opt_57.version or "dev" -- 858
		end, -- 858
		toggleFullscreen = function() return toggleFullscreen() end, -- 859
		quitGame = function() return quitGame() end, -- 860
		handleBackButton = function() return handleBackButton() end, -- 861
		getViewport = function() return stageVp end, -- 862
		getTargetId = function() return getActiveTarget().id end, -- 863
		getTouchController = function() return input and input:getTouchControls() end, -- 864
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 865
		getGamepad = function() return input and input:getGamepadRouter() end, -- 866
		setGamepadSim = function(state) -- 867
			if input ~= nil then -- 868
				input:setGamepadSim(state) -- 868
			end -- 868
		end, -- 867
		injectTouch = function(phase, id, x, y, fromMouse) -- 870
			if input ~= nil then -- 871
				input:injectTouch( -- 871
					phase, -- 871
					id, -- 871
					x, -- 871
					y, -- 871
					fromMouse -- 871
				) -- 871
			end -- 871
		end, -- 870
		injectMouseEvent = function(phase, x, y, button) -- 873
			if input ~= nil then -- 874
				input:injectMouseEvent(phase, x, y, button) -- 874
			end -- 874
		end, -- 873
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 876
		setInputMode = function(m) -- 877
			if input ~= nil then -- 878
				input:setInputMode(m) -- 878
			end -- 878
		end, -- 877
		setModePref = function(pref) -- 880
			if input ~= nil then -- 881
				input:setModePref(pref) -- 881
			end -- 881
		end, -- 880
		applyViewportForTest = function(w, h) -- 883
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 884
				testViewportOverride = {w = w, h = h} -- 885
				viewW = w -- 886
				viewH = h -- 887
			else -- 887
				testViewportOverride = nil -- 889
				viewW = View.size.width -- 890
				viewH = View.size.height -- 891
			end -- 891
			applySize() -- 893
			return stageVp -- 894
		end, -- 883
		getToast = function() return fe and fe:getToastText() or "" end -- 896
	} -- 896
	if startScreen == "play" then -- 899
		ensurePlay() -- 900
	end -- 900
	parent:schedule(function(frameDt) -- 903
		tick(frameDt) -- 904
		return false -- 905
	end) -- 903
end -- 604
return ____exports -- 604
