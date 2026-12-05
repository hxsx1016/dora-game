-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, isScriptedPhaseLocked, resetGateHpBeforeRetry, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, startTutorialStage, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown, lastSafeSig, safeProbeTimer -- 67
local ____Dora = require("Dora") -- 1
local App = ____Dora.App -- 1
local Cache = ____Dora.Cache -- 1
local Size = ____Dora.Size -- 1
local Vec2 = ____Dora.Vec2 -- 1
local View = ____Dora.View -- 1
local ____target = require("Script.watch.target") -- 2
local getActiveTarget = ____target.getActiveTarget -- 2
local ____rooms = require("Script.watch.rooms") -- 3
local ROOMS = ____rooms.ROOMS -- 3
local roomIndexByKey = ____rooms.roomIndexByKey -- 3
local ____input = require("Script.watch.input") -- 4
local Input = ____input.Input -- 4
local ____play = require("Script.watch.play") -- 5
local Play = ____play.Play -- 5
local ____play_prompts = require("Script.watch.fe.ui.play_prompts") -- 6
local isCutsceneBlockingPlay = ____play_prompts.isCutsceneBlockingPlay -- 6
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
local createArchive = ____run.createArchive -- 21
local createRun = ____run.createRun -- 21
local createStoryTalents = ____run.createStoryTalents -- 21
local normalizeLegacyTalent = ____run.normalizeLegacyTalent -- 21
local ____tutorial_stage = require("Script.watch.tutorial_stage") -- 22
local TUTORIAL_ROOM = ____tutorial_stage.TUTORIAL_ROOM -- 22
local ____save = require("Script.watch.save") -- 23
local emptySave = ____save.emptySave -- 24
local loadSave = ____save.loadSave -- 24
local saveSave = ____save.saveSave -- 24
local setSaveFile = ____save.setSaveFile -- 24
local getSaveFile = ____save.getSaveFile -- 24
local markProfilePending = ____save.markProfilePending -- 25
local flushSaveProfile = ____save.flushProfile -- 25
local clearProfilePending = ____save.clearProfilePending -- 25
local profilePending = ____save.profilePending -- 25
local saveSession = ____save.saveSession -- 26
local clearSession = ____save.clearSession -- 26
local hasSessionSave = ____save.hasSessionSave -- 26
local setSessionFile = ____save.setSessionFile -- 26
local getSessionFile = ____save.getSessionFile -- 26
local listSaveSlots = ____save.listSaveSlots -- 27
local loadSlot = ____save.loadSlot -- 27
local saveSlot = ____save.saveSlot -- 27
local deleteSlot = ____save.deleteSlot -- 27
local nowUnixSeconds = ____save.nowUnixSeconds -- 27
function safeSigOf(s) -- 67
	return (((((tostring(s.left) .. ",") .. tostring(s.right)) .. ",") .. tostring(s.top)) .. ",") .. tostring(s.bottom) -- 68
end -- 68
function trimUnusedCache() -- 71
	do -- 71
		pcall(function() -- 71
			Cache:removeUnused() -- 73
		end) -- 73
	end -- 73
end -- 73
function refreshViewportIfSafeChanged() -- 79
	if root == nil or viewW <= 0 or viewH <= 0 then -- 80
		return -- 81
	end -- 81
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 83
	local sig = safeSigOf(probe.safe) -- 84
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 85
		applySize() -- 92
	end -- 92
end -- 92
function randomRunSeed() -- 96
	return math.max( -- 97
		1, -- 97
		math.floor(math.abs(App.rand)) % 2147483646 -- 97
	) -- 97
end -- 97
function syncPowerMode() -- 104
	if not isDesktopNative() then -- 105
		return -- 106
	end -- 106
	local wantIdle = not windowFocused -- 109
	if lastAppliedIdle == wantIdle then -- 110
		return -- 111
	end -- 111
	lastAppliedIdle = wantIdle -- 113
	do -- 113
		pcall(function() -- 113
			App.idled = wantIdle -- 115
		end) -- 115
	end -- 115
end -- 115
function onFirstUserGesture() -- 121
	if audioUnlocked or fe == nil then -- 122
		return -- 123
	end -- 123
	audioUnlocked = true -- 125
	fe.audio:unlockAndResyncAfterGesture() -- 126
end -- 126
function toggleFullscreen() -- 129
	if not canToggleFullscreen() then -- 130
		return false -- 131
	end -- 131
	do -- 131
		local function ____catch() -- 131
			return true, false -- 142
		end -- 142
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 142
			local next = not App.fullScreen -- 134
			App.fullScreen = next -- 135
			if input ~= nil then -- 136
				input.settings.fullscreen = next -- 137
				saveControlSettings(input.settings) -- 138
			end -- 138
			return true, next -- 140
		end) -- 140
		if not ____try then -- 140
			____hasReturned, ____returnValue = ____catch() -- 140
		end -- 140
		if ____hasReturned then -- 140
			return ____returnValue -- 133
		end -- 133
	end -- 133
end -- 133
function slotDisplayName(slot) -- 146
	if slot == "auto" then -- 147
		return "自动存档" -- 147
	end -- 147
	if slot == 1 then -- 148
		return "档案一" -- 148
	end -- 148
	if slot == 2 then -- 149
		return "档案二" -- 149
	end -- 149
	return "档案三" -- 150
end -- 150
function quitGame(saveBeforeQuit) -- 153
	if saveBeforeQuit == nil then -- 153
		saveBeforeQuit = true -- 153
	end -- 153
	flushProfile() -- 154
	if saveBeforeQuit then -- 155
		saveCurrentSession() -- 155
	end -- 155
	if input ~= nil and isDesktopNative() then -- 156
		do -- 156
			pcall(function() -- 156
				input.settings.fullscreen = App.fullScreen -- 158
				if not App.fullScreen then -- 159
					local ws = App.winSize -- 160
					if ws.width >= 640 and ws.height >= 360 then -- 161
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 162
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 163
					end -- 163
				end -- 163
				saveControlSettings(input.settings) -- 166
			end) -- 166
		end -- 166
	end -- 166
	if input ~= nil then -- 171
		input:clearTransient(false) -- 171
	end -- 171
	if fe ~= nil then -- 172
		fe.audio:stopRoomTransient() -- 173
	end -- 173
	if not canQuitApp() then -- 175
		current = 0 -- 177
		play = nil -- 178
		clock:reset() -- 179
		if fe ~= nil then -- 180
			fe.audio:stopRoomTransient() -- 181
			fe.screen = "title" -- 182
			fe.menus:resetInput() -- 183
		end -- 183
		return -- 185
	end -- 185
	App:shutdown() -- 187
end -- 187
function canSaveSession() -- 304
	if fe == nil or play == nil or storyRun == nil then -- 305
		return false -- 306
	end -- 306
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 308
	if fe.screen ~= "play" and not pausedChapters then -- 309
		return false -- 310
	end -- 310
	if storyRun.source ~= "official" or play.run.source ~= "official" or play.run.finished then -- 312
		return false -- 313
	end -- 313
	if play.room.key == "tutorial" or play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 315
		return false -- 316
	end -- 316
	return true -- 318
end -- 318
function clearSessionForRestart(profileSaved) -- 322
	if profileSaved == nil then -- 322
		profileSaved = flushProfile() -- 322
	end -- 322
	if not profileSaved then -- 323
		if fe ~= nil then -- 324
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 324
		end -- 324
		return false -- 325
	end -- 325
	if not clearSession() then -- 327
		if fe ~= nil then -- 328
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 328
		end -- 328
		return false -- 329
	end -- 329
	if fe ~= nil then -- 331
		fe.menus:refreshSaveSlots() -- 331
	end -- 331
	return true -- 332
end -- 332
function exportSessionWithMeta() -- 335
	if play == nil then -- 336
		return nil -- 337
	end -- 337
	local snap = play:exportSession() -- 339
	snap.savedAt = nowUnixSeconds() -- 340
	snap.playSeconds = math.max( -- 341
		0, -- 341
		math.floor(runPlaySeconds) -- 341
	) -- 341
	return snap -- 342
end -- 342
function sessionMilestoneSignature(p) -- 345
	local inv = p.run.inventory -- 346
	local takenCount = 0 -- 347
	for k in pairs(p.run.taken) do -- 348
		if p.run.taken[k] == true then -- 349
			takenCount = takenCount + 1 -- 349
		end -- 349
	end -- 349
	local segCount = 0 -- 351
	for k in pairs(p.run.story.segments) do -- 352
		if p.run.story.segments[k] == true then -- 353
			segCount = segCount + 1 -- 353
		end -- 353
	end -- 353
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 355
end -- 355
function saveCurrentSession() -- 368
	if not canSaveSession() or play == nil then -- 369
		return false -- 370
	end -- 370
	local snap = exportSessionWithMeta() -- 372
	if snap == nil then -- 373
		return false -- 374
	end -- 374
	local ok = saveSession(snap) -- 376
	play.sessionDirty = not ok -- 377
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 378
	if ok then -- 379
		autosaveTimer = 0 -- 380
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 381
		lastAutosaveSig = sessionMilestoneSignature(play) -- 382
	end -- 382
	if fe ~= nil then -- 384
		fe.menus:refreshSaveSlots() -- 384
	end -- 384
	return ok -- 385
end -- 385
function saveToManualSlot(slot) -- 388
	if not canSaveSession() or play == nil then -- 389
		if fe ~= nil then -- 390
			fe:showToast("当前段落无法手动存档", 2) -- 390
		end -- 390
		return false -- 391
	end -- 391
	local snap = exportSessionWithMeta() -- 393
	if snap == nil then -- 394
		return false -- 395
	end -- 395
	local ok = saveSlot(slot, snap) -- 397
	if fe ~= nil then -- 398
		fe.menus:refreshSaveSlots() -- 398
	end -- 398
	if ok then -- 399
		if fe ~= nil then -- 400
			fe:showToast( -- 400
				"已保存至" .. slotDisplayName(slot), -- 400
				2 -- 400
			) -- 400
		end -- 400
	else -- 400
		if fe ~= nil then -- 402
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 402
		end -- 402
	end -- 402
	return ok -- 404
end -- 404
function deleteSaveSlotById(slot) -- 407
	local ok = deleteSlot(slot) -- 408
	if fe ~= nil then -- 409
		fe.menus:refreshSaveSlots() -- 409
	end -- 409
	if fe ~= nil then -- 410
		fe:showToast( -- 410
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 410
			2 -- 410
		) -- 410
	end -- 410
	return ok -- 411
end -- 411
function isScriptedPhaseLocked(roomKey, phase) -- 414
	if roomKey == "prologue" or roomKey == "city_night" then -- 415
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" then -- 416
			return true -- 418
		end -- 418
	end -- 418
	if roomKey == "gate" or roomKey == "city_night" then -- 421
		if phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" then -- 422
			return true -- 424
		end -- 424
	end -- 424
	if roomKey == "tower" then -- 427
		return phase == "tower-given" -- 428
	end -- 428
	return false -- 430
end -- 430
function resetGateHpBeforeRetry(p) -- 433
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then -- 434
		local previewHp = p:getGatePreviewHp() -- 436
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp -- 437
	end -- 437
end -- 437
function continueOfficialStory() -- 441
	return loadOfficialSlot("auto") -- 442
end -- 442
function loadOfficialSlot(slot) -- 445
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 446
		play:confirmEscortRestart() -- 448
		applyRoomTransition(play) -- 449
		if fe ~= nil then -- 450
			fe.screen = "play" -- 450
		end -- 450
		return play -- 451
	end -- 451
	local res = loadSlot(slot) -- 453
	if res.status ~= "ok" or res.state == nil then -- 454
		if fe ~= nil then -- 455
			fe.menus:refreshSaveSlots() -- 455
		end -- 455
		return nil -- 456
	end -- 456
	local s = res.state -- 458
	local idx = roomIndexByKey(s.roomKey) -- 459
	if idx < 0 then -- 460
		return nil -- 461
	end -- 461
	autosaveRetryAt = 0 -- 463
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 464
	autosaveTimer = 0 -- 465
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 466
	lastAutosaveSig = "" -- 467
	storyRun = createRun(s.seed, "official", profile) -- 468
	storyRun.checkpoint = s.checkpoint -- 469
	storyRun.story.route = s.route -- 470
	storyRun.story.hp = s.hp -- 471
	storyRun.story.maxHp = s.maxHp -- 472
	storyRun.story.hpAtGate = s.hpAtGate -- 473
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 474
	storyRun.story.settled = s.settled -- 475
	storyRun.story.phase = s.phase -- 476
	storyRun.story.countTick = s.countTick -- 477
	storyRun.story.phaseTick = s.phaseTick -- 478
	storyRun.story.handTicks = s.handTicks -- 479
	storyRun.story.handDone = s.handDone -- 480
	storyRun.story.lineSaid = s.lineSaid -- 481
	storyRun.story.tied = s.tied -- 482
	storyRun.story.carry = s.carry -- 483
	storyRun.story.escortDone = s.escortDone -- 484
	storyRun.story.craftedWeapon = s.craftedWeapon -- 485
	storyRun.story.equippedWeapon = s.equippedWeapon -- 486
	storyRun.inventory.wood = s.wood -- 487
	storyRun.inventory.bell = s.bell -- 488
	storyRun.inventory.scrap = s.scrap -- 489
	storyRun.inventory.wedge = s.wedge -- 490
	storyRun.inventory.ammo = s.ammo -- 491
	storyRun.inventory.shield = s.shield -- 492
	storyRun.inventory.pass = s.pass -- 493
	storyRun.inventory.quickbelt = s.quickbelt -- 494
	local k = 0 -- 495
	do -- 495
		k = 0 -- 496
		while k < #s.taken do -- 496
			storyRun.taken[s.taken[k + 1]] = true -- 497
			k = k + 1 -- 496
		end -- 496
	end -- 496
	do -- 496
		k = 0 -- 499
		while k < #s.segments do -- 499
			storyRun.story.segments[s.segments[k + 1]] = true -- 500
			k = k + 1 -- 499
		end -- 499
	end -- 499
	if s.campaignRoute ~= nil then -- 502
		storyRun.route = s.campaignRoute -- 503
	end -- 503
	if s.joined ~= nil then -- 505
		storyRun.joined = s.joined -- 506
	end -- 506
	if s.c1Latch ~= nil then -- 508
		storyRun.c1Latch = s.c1Latch -- 509
	end -- 509
	if s.c2Latch ~= nil then -- 511
		storyRun.c2Latch = s.c2Latch -- 512
	end -- 512
	if s.props ~= nil then -- 514
		do -- 514
			k = 0 -- 515
			while k < #s.props do -- 515
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 516
				local pid = parts[1] -- 517
				if pid ~= nil and pid ~= "" then -- 518
					local ____storyRun_props_40 = storyRun.props -- 519
					local ____temp_36 -- 520
					if parts[2] == nil then -- 520
						____temp_36 = true -- 520
					else -- 520
						____temp_36 = parts[2] == "1" -- 520
					end -- 520
					local ____temp_38 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 521
					local ____temp_39 = parts[4] == "1" -- 522
					local ____temp_37 -- 523
					if parts[5] == "1" then -- 523
						____temp_37 = true -- 523
					else -- 523
						____temp_37 = nil -- 523
					end -- 523
					____storyRun_props_40[pid] = {broken = ____temp_36, hp = ____temp_38, wedge = ____temp_39, revealed = ____temp_37} -- 519
				end -- 519
				k = k + 1 -- 515
			end -- 515
		end -- 515
	end -- 515
	local stTalents = createStoryTalents(s.seed) -- 528
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 529
		stTalents.randomState = s.talentSeed -- 530
	end -- 530
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 532
		stTalents.attempt = s.escortAttempt -- 533
	end -- 533
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 535
		stTalents.variant = s.escortVariant -- 536
	end -- 536
	stTalents.deferred = s.talentDeferred == true -- 538
	stTalents.room = s.talentRoom or "" -- 539
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 540
		do -- 540
			k = 0 -- 541
			while k < #s.talentRanks do -- 541
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 542
				local ____temp_41 -- 543
				if parts[1] ~= nil then -- 543
					____temp_41 = normalizeLegacyTalent(parts[1]) -- 543
				else -- 543
					____temp_41 = nil -- 543
				end -- 543
				local norm = ____temp_41 -- 543
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 544
				if norm ~= nil and rk > 0 then -- 545
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 546
				end -- 546
				k = k + 1 -- 541
			end -- 541
		end -- 541
	else -- 541
		stTalents.ranks.vitality = s.talentVitality or 0 -- 551
		stTalents.ranks.focus = s.talentReload or 0 -- 552
		stTalents.ranks.guard = s.talentGuard or 0 -- 553
		stTalents.ranks.salvage = s.talentCraft or 0 -- 554
	end -- 554
	if s.talentOffers ~= nil then -- 556
		do -- 556
			k = 0 -- 557
			while k < #s.talentOffers do -- 557
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 558
				if norm ~= nil then -- 559
					local ____stTalents_offers_42 = stTalents.offers -- 560
					____stTalents_offers_42[#____stTalents_offers_42 + 1] = norm -- 560
				end -- 560
				k = k + 1 -- 557
			end -- 557
		end -- 557
	end -- 557
	storyRun.story.talents = stTalents -- 564
	current = idx -- 565
	clock:reset() -- 566
	if fe ~= nil then -- 567
		fe.screen = "play" -- 568
	end -- 568
	play = nil -- 570
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 571
	local cur = play -- 572
	if cur ~= nil then -- 573
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 574
			cur.cartAxle = s.cartAxle -- 575
			cur.cartDocked = s.cartDocked -- 576
		end -- 576
		if (cur.room.key == "prologue" or cur.room.key == "city_night") and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 579
			cur.phase = "prologue-wake" -- 585
		end -- 585
		if cur.room.key == "gate" or cur.room.key == "city_night" and (string.find(s.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 587
			cur:restoreGateSession(s) -- 588
		end -- 588
		if cur.room.key == "north_road" and s.playerX ~= nil then -- 590
			if s.playerX >= 760 then -- 591
				cur.northCarryDone = true -- 591
			end -- 591
			if s.playerX >= 2460 then -- 592
				cur.northBenchRestDone = true -- 592
			end -- 592
		end -- 592
		if cur.room.key == "village" then -- 594
			if s.hasBottle == true then -- 595
				cur.hasBottle = true -- 595
			end -- 595
			if s.villagePassed == true then -- 596
				cur.passed = true -- 596
			end -- 596
		end -- 596
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 599
			cur.carryOn = true -- 600
			storyRun.story.carry = true -- 601
		end -- 601
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase) -- 603
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then -- 604
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth) -- 605
		end -- 605
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not ((cur.room.key == "gate" or cur.room.key == "city_night") and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then -- 607
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth) -- 610
		end -- 610
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then -- 612
			cur:restoreBracedShield(s.bracedShieldHp) -- 613
		end -- 613
		cur:protectResumeNpcOverlap() -- 615
		cur.cam.x = cur.player.x -- 616
		cur.cam.y = cur.player.y + 46 -- 617
		if fe ~= nil then -- 618
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH) -- 618
		end -- 618
	end -- 618
	return play -- 620
end -- 620
function flushProfile() -- 959
	local cur = play -- 960
	if cur ~= nil and cur.archiveDirty then -- 961
		cur.archiveDirty = false -- 962
		markProfilePending(profile) -- 963
	end -- 963
	local ok = flushSaveProfile() -- 965
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 966
	if not ok and cur ~= nil then -- 967
		cur.archiveDirty = true -- 968
	end -- 968
	if fe ~= nil then -- 970
		fe.menus:setArchiveState(profile) -- 970
	end -- 970
	return ok -- 971
end -- 971
function flushProfileOnFrame() -- 974
	if profilePending() and appClock < profileRetryAt then -- 975
		return false -- 975
	end -- 975
	return flushProfile() -- 976
end -- 976
function clearFinishedAutosave(p) -- 979
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 980
		return -- 981
	end -- 981
	if hasSessionSave() then -- 982
		if not clearSession() then -- 983
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 984
			return -- 985
		end -- 985
		if fe ~= nil then -- 987
			fe.menus:refreshSaveSlots() -- 987
		end -- 987
	end -- 987
	finishedAutosaveRetryAt = nil -- 989
end -- 989
function officialStartIndex() -- 993
	local mp = profile.museumPhase -- 994
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 995
	if inMuseum then -- 996
		return math.max( -- 997
			0, -- 997
			roomIndexByKey("museum") -- 997
		) -- 997
	end -- 997
	local cn = roomIndexByKey("city_night") -- 999
	return cn >= 0 and cn or 0 -- 1000
end -- 1000
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 1003
	if roomKey == "gate" or roomKey == "city_night" then -- 1011
		if gatePreset == "injured" then -- 1012
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 1013
		end -- 1013
		return -- 1015
	end -- 1015
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then -- 1017
		targetRun.joined = true -- 1018
		return -- 1019
	end -- 1019
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1021
		targetRun.story.route = "child" -- 1023
		targetRun.story.settled = true -- 1024
		targetRun.story.countTick = 1440 -- 1025
	elseif roomKey == "gatepath" or roomKey == "north_road" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 1026
		targetRun.story.route = "soldier" -- 1028
		targetRun.story.settled = true -- 1029
		targetRun.joined = true -- 1030
		targetRun.story.handDone = true -- 1031
		targetRun.story.tied = true -- 1032
		local ____targetRun_story_85 = targetRun.story -- 1033
		targetRun.story.maxHpAtGate = 3 -- 1033
		____targetRun_story_85.hpAtGate = 3 -- 1033
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1034
			targetRun.story.carry = true -- 1035
		end -- 1035
		if roomKey == "escort4" or roomKey == "escort5" then -- 1037
			targetRun.inventory.wood = 2 -- 1038
			targetRun.inventory.bell = 1 -- 1039
		end -- 1039
		if roomKey == "escort3" or roomKey == "north_road" then -- 1041
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1042
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1043
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1044
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1045
		end -- 1045
	end -- 1045
end -- 1003
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset, zoneIdx) -- 1050
	if source == nil then -- 1052
		source = "debug" -- 1052
	end -- 1052
	if fresh == nil then -- 1053
		fresh = false -- 1053
	end -- 1053
	current = idx -- 1059
	clock:reset() -- 1060
	if fe ~= nil then -- 1061
		fe.screen = "play" -- 1062
	end -- 1062
	play = nil -- 1064
	if fresh or source == "chapter" or storyRun == nil then -- 1066
		storyRun = createRun( -- 1067
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1067
			source, -- 1067
			profile -- 1067
		) -- 1067
		if fresh or source == "official" then -- 1068
			autosaveRetryAt = 0 -- 1069
			autosaveCooldown = 0 -- 1070
			runPlaySeconds = 0 -- 1071
			autosaveTimer = 0 -- 1072
			lastAutosaveSig = "" -- 1073
		end -- 1073
		if source == "chapter" then -- 1075
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1076
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1077
		end -- 1077
	else -- 1077
		storyRun.source = source -- 1080
	end -- 1080
	ensurePlay() -- 1082
	local firstPlay = play -- 1084
	if firstPlay ~= nil then -- 1085
		local key = ROOMS[current + 1].key -- 1086
		if key == "city_night" and zoneIdx ~= nil and zoneIdx > 0 then -- 1087
			firstPlay:applyCityNightZone(zoneIdx) -- 1088
			if fe ~= nil then -- 1089
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1089
			end -- 1089
		elseif key == "north_road" and zoneIdx ~= nil then -- 1090
			firstPlay:applyNorthRoadZone(zoneIdx) -- 1091
			if fe ~= nil then -- 1092
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1092
			end -- 1092
		elseif (key == "prologue" or key == "city_night") and (fresh and source == "official" or source == "chapter") then -- 1093
			firstPlay.phase = "prologue-wake" -- 1095
		end -- 1095
	end -- 1095
	flushProfile() -- 1098
end -- 1098
function startTutorialStage() -- 1102
	clock:reset() -- 1103
	if fe ~= nil then -- 1104
		fe.screen = "play" -- 1105
	end -- 1105
	local tutRun = createRun( -- 1107
		20261204, -- 1107
		"tutorial", -- 1107
		createArchive() -- 1107
	) -- 1107
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1108
	local reg = _G.package.loaded -- 1109
	reg["watch.play"] = play -- 1110
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1111
	if fe ~= nil then -- 1112
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1113
	end -- 1113
	return play -- 1115
end -- 1115
function applySize() -- 1118
	if root == nil then -- 1119
		return -- 1120
	end -- 1120
	root.size = Size(viewW, viewH) -- 1122
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1123
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1124
	lastSafeSig = safeSigOf(stageVp.safe) -- 1125
	if input ~= nil then -- 1126
		input:setStageViewport(stageVp) -- 1127
	end -- 1127
	if fe ~= nil then -- 1129
		fe:setStagePlacement(stageVp) -- 1130
	end -- 1130
end -- 1130
function syncFrameAdapters(frameDt) -- 1134
	if input == nil then -- 1135
		return -- 1136
	end -- 1136
	local target = input.target -- 1138
	if not target.supportsTouch and not target.supportsGamepad then -- 1139
		return -- 1140
	end -- 1140
	local p = play -- 1142
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1143
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1144
		p, -- 1146
		stageVp.stageW, -- 1146
		stageVp.stageH, -- 1146
		input:isTouchMode() -- 1146
	) or ({}) -- 1147
	local isFs = false -- 1149
	if target:canToggleFullscreen() then -- 1150
		do -- 1150
			local function ____catch() -- 1150
				isFs = false -- 1154
			end -- 1154
			local ____try = pcall(function() -- 1154
				isFs = App.fullScreen -- 1152
			end) -- 1152
			if not ____try then -- 1152
				____catch() -- 1152
			end -- 1152
		end -- 1152
	end -- 1152
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1157
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait -- 1159
	local hudPauseBox = isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1160
	local ____input_123 = input -- 1165
	local ____input_syncFrame_124 = input.syncFrame -- 1165
	local ____stageVp_115 = stageVp -- 1166
	local ____temp_116 = fe ~= nil and fe.screen or "title" -- 1168
	local ____storyRun_117 = storyRun -- 1170
	local ____isPlayMode_94 -- 1171
	if isPlayMode then -- 1171
		____isPlayMode_94 = fe and fe.cam -- 1171
	else -- 1171
		____isPlayMode_94 = nil -- 1171
	end -- 1171
	local ____input_118 = input -- 1172
	local ____temp_95 -- 1173
	if fe ~= nil then -- 1173
		____temp_95 = fe.contract:isAssistHintsEnabled() -- 1173
	else -- 1173
		____temp_95 = true -- 1173
	end -- 1173
	local ____temp_96 -- 1174
	if fe ~= nil then -- 1174
		____temp_96 = fe.audio:isAllMuted() -- 1174
	else -- 1174
		____temp_96 = false -- 1174
	end -- 1174
	local ____isFs_119 = isFs -- 1175
	local ____storyTalentBoxes_120 = storyTalentBoxes -- 1176
	local ____temp_97 -- 1177
	if p and fe then -- 1177
		____temp_97 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1177
	else -- 1177
		____temp_97 = nil -- 1177
	end -- 1177
	local ____temp_121 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1178
	local ____temp_122 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1179
	local ____p_reloadOpen_106 -- 1180
	if p and p.reloadOpen then -- 1180
		____p_reloadOpen_106 = fe and fe:getReloadWheelLayout() -- 1180
	else -- 1180
		____p_reloadOpen_106 = nil -- 1180
	end -- 1180
	local ____p_craftBench_active_111 -- 1181
	if p and p.craftBench.active then -- 1181
		____p_craftBench_active_111 = fe and fe:getCraftBenchSelectedIndex() -- 1181
	else -- 1181
		____p_craftBench_active_111 = nil -- 1181
	end -- 1181
	local ____temp_114 = fe and fe.roguelikeUi:isLedgerOpen() -- 1182
	if ____temp_114 == nil then -- 1182
		____temp_114 = false -- 1182
	end -- 1182
	____input_syncFrame_124(____input_123, { -- 1165
		viewport = ____stageVp_115, -- 1166
		mode = 1, -- 1167
		screen = ____temp_116, -- 1168
		play = p, -- 1169
		run = ____storyRun_117, -- 1170
		cam = ____isPlayMode_94, -- 1171
		input = ____input_118, -- 1172
		assistHintsEnabled = ____temp_95, -- 1173
		isMuted = ____temp_96, -- 1174
		isFullscreen = ____isFs_119, -- 1175
		storyTalentBoxes = ____storyTalentBoxes_120, -- 1176
		escortDeathBoxes = ____temp_97, -- 1177
		ledgerBox = ____temp_121, -- 1178
		talentToggleBox = ____temp_122, -- 1179
		reloadWheelLayout = ____p_reloadOpen_106, -- 1180
		craftSelectedIdx = ____p_craftBench_active_111, -- 1181
		ledgerOpen = ____temp_114, -- 1182
		settingsOpen = settingsOpen, -- 1183
		hudPauseBox = hudPauseBox, -- 1184
		dt = frameDt -- 1185
	}) -- 1185
end -- 1185
function renderTouchOverlay() -- 1189
	if input ~= nil then -- 1190
		input:renderOverlay() -- 1190
	end -- 1190
end -- 1190
function tick(frameDt) -- 1193
	appClock = appClock + math.min( -- 1194
		0.05, -- 1194
		math.max(0, frameDt) -- 1194
	) -- 1194
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1195
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1196
	if w ~= viewW or h ~= viewH then -- 1197
		viewW = w -- 1198
		viewH = h -- 1199
		applySize() -- 1200
	elseif isMobilePlatform() then -- 1201
		safeProbeTimer = safeProbeTimer + math.min( -- 1203
			0.1, -- 1203
			math.max(0, frameDt) -- 1203
		) -- 1203
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1204
			safeProbeTimer = 0 -- 1205
			refreshViewportIfSafeChanged() -- 1206
		end -- 1206
	end -- 1206
	if input == nil then -- 1209
		return -- 1210
	end -- 1210
	local prevInputMode = input.inputMode -- 1212
	syncFrameAdapters(frameDt) -- 1213
	input:update(frameDt) -- 1214
	if input.inputMode ~= prevInputMode then -- 1215
		syncFrameAdapters(0) -- 1217
	end -- 1217
	if input.userInteracted then -- 1220
		onFirstUserGesture() -- 1221
	end -- 1221
	if pendingWinSizeSaveTimer > 0 then -- 1223
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1224
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1225
			do -- 1225
				pcall(function() -- 1225
					if not App.fullScreen then -- 1227
						local ws = App.winSize -- 1228
						if ws.width >= 640 and ws.height >= 360 then -- 1229
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1230
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1231
							saveControlSettings(input.settings) -- 1232
						end -- 1232
					end -- 1232
				end) -- 1232
			end -- 1232
		end -- 1232
	end -- 1232
	if input.muteTogglePressed and fe ~= nil then -- 1240
		input.muteTogglePressed = false -- 1241
		local muted = fe.audio:toggleAllMuted() -- 1242
		input.settings.muted = muted -- 1243
		saveControlSettings(input.settings) -- 1244
	end -- 1244
	if input.fullscreenTogglePressed then -- 1246
		input.fullscreenTogglePressed = false -- 1247
		toggleFullscreen() -- 1248
	end -- 1248
	syncPowerMode() -- 1250
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1251
		startupNoticeShown = true -- 1252
		local rel = getReleaseConfig() -- 1253
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1254
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1255
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1256
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1257
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1258
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1259
		end -- 1259
	end -- 1259
	if input.artifactTogglePressed then -- 1262
		input.artifactTogglePressed = false -- 1263
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1264
			play:toggleArtifactWeapon() -- 1266
		end -- 1266
	end -- 1266
	if input.bottleCanceled and play ~= nil then -- 1269
		input.bottleCanceled = false -- 1270
		play:cancelBottleAim(input) -- 1271
	end -- 1271
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1274
		if fe:canPickStoryTalent(play) then -- 1277
			play:chooseTalent(input.pickRoom - 1) -- 1278
		end -- 1278
	end -- 1278
	input.pickRoom = 0 -- 1281
	tickFrontend(frameDt) -- 1282
	renderTouchOverlay() -- 1283
end -- 1283
function registerPlay() -- 1287
	local reg = _G.package.loaded -- 1288
	reg["watch.play"] = play -- 1289
	reg["watch.room"] = ROOMS[current + 1].key -- 1290
end -- 1290
function ensurePlay(resume) -- 1294
	if storyRun == nil then -- 1297
		storyRun = createRun(20261124, "debug", profile) -- 1298
	end -- 1298
	finishedAutosaveRetryAt = 0 -- 1300
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1301
	registerPlay() -- 1302
	clock:reset() -- 1303
	if fe ~= nil then -- 1304
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1305
	end -- 1305
end -- 1305
function applyRoomTransition(p) -- 1310
	if p.wantRoom == "" then -- 1311
		return false -- 1312
	end -- 1312
	local key = p.wantRoom -- 1314
	p.wantRoom = "" -- 1315
	local idx = roomIndexByKey(key) -- 1316
	if idx < 0 then -- 1317
		return false -- 1318
	end -- 1318
	local profileSaved = flushProfile() -- 1323
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1324
		p.restartStory = false -- 1325
		if fe ~= nil then -- 1326
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1327
			fe.screen = "epilogue" -- 1328
		end -- 1328
		if input ~= nil then -- 1330
			input:clearTransient(true) -- 1330
		end -- 1330
		return true -- 1331
	end -- 1331
	local leaving = p:drainEvents() -- 1333
	if p.restartStory then -- 1334
		local nextSource = storyRun and storyRun.source or "debug" -- 1335
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1336
		storyRun = createRun(nextSeed, nextSource, profile) -- 1337
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1338
		storyRun.story.hp = storyRun.story.maxHp -- 1340
	end -- 1340
	current = idx -- 1342
	trimUnusedCache() -- 1343
	ensurePlay() -- 1344
	local fresh = play -- 1345
	if fresh ~= nil then -- 1346
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then -- 1347
			fresh.phase = "prologue-wake" -- 1348
		end -- 1348
		fresh:adoptEvents(leaving) -- 1350
	end -- 1350
	if not p.restartStory then -- 1352
		saveCurrentSession() -- 1353
	end -- 1353
	clock:reset() -- 1355
	return true -- 1356
end -- 1356
function tickFrontend(frameDt) -- 1359
	if fe == nil or input == nil then -- 1360
		return -- 1361
	end -- 1361
	if fe.screen ~= "play" then -- 1365
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1366
		local ____profilePending_result_137 -- 1367
		if profilePending() then -- 1367
			____profilePending_result_137 = flushProfileOnFrame() -- 1367
		else -- 1367
			____profilePending_result_137 = retryCleanup -- 1367
		end -- 1367
		local resumeCleanup = ____profilePending_result_137 -- 1367
		if resumeCleanup and play ~= nil then -- 1368
			clearFinishedAutosave(play) -- 1369
		end -- 1369
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1371
		input:consumeEdges() -- 1372
		if act.type == "splashDone" then -- 1373
			fe.menus:resetInput() -- 1374
			fe.screen = "title" -- 1375
		elseif act.type == "continue" then -- 1376
			if continueOfficialStory() == nil then -- 1377
				fe:showToast("读取存档失败", 2.2) -- 1378
			end -- 1378
		elseif act.type == "start" or act.type == "replayStory" then -- 1380
			if clearSessionForRestart() then -- 1381
				enterPlayRoom( -- 1381
					officialStartIndex(), -- 1381
					"official", -- 1381
					true -- 1381
				) -- 1381
			end -- 1381
		elseif act.type == "startTutorial" then -- 1382
			startTutorialStage() -- 1383
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1384
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1385
				fe.menus:confirmUnsavedExit(act) -- 1386
			else -- 1386
				enterPlayRoom( -- 1388
					act.roomIndex, -- 1388
					"chapter", -- 1388
					false, -- 1388
					nil, -- 1388
					act.route, -- 1388
					act.gatePreset, -- 1388
					act.zoneIdx -- 1388
				) -- 1388
			end -- 1388
		elseif act.type == "openChapters" then -- 1390
			fe.menus:setArchiveState(profile) -- 1391
			fe.menus:refreshSaveSlots() -- 1392
			fe.menus:openChapters() -- 1393
			fe.screen = "chapters" -- 1394
		elseif act.type == "openControls" then -- 1395
			fe.menus:resetInput() -- 1396
			fe.screen = "controls" -- 1397
		elseif act.type == "openSaves" then -- 1398
			fe.menus:openSaves(false) -- 1399
			fe.screen = "saves" -- 1400
		elseif act.type == "openSettings" then -- 1401
			fe.menus:openSettings() -- 1402
			fe.screen = "settings" -- 1403
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1404
			if loadOfficialSlot(act.slot) ~= nil then -- 1405
				fe:showToast( -- 1406
					"已读取" .. slotDisplayName(act.slot), -- 1406
					2 -- 1406
				) -- 1406
			else -- 1406
				fe:showToast("读取存档失败", 2.2) -- 1408
			end -- 1408
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1410
			deleteSaveSlotById(act.slot) -- 1411
		elseif act.type == "openHistory" then -- 1412
			fe.menus:openHistory(true) -- 1413
			fe.screen = "history" -- 1414
		elseif act.type == "backEpilogue" then -- 1415
			fe.menus:resetInput() -- 1416
			fe.screen = "epilogue" -- 1417
		elseif act.type == "backTitle" then -- 1418
			fe.menus:resetInput() -- 1419
			fe.screen = "title" -- 1420
		elseif act.type == "backPause" then -- 1421
			fe.menus:resetInput() -- 1422
			fe.screen = "play" -- 1423
		elseif act.type == "quit" then -- 1424
			quitGame() -- 1425
		end -- 1425
		return -- 1427
	end -- 1427
	if play == nil then -- 1431
		ensurePlay() -- 1432
	end -- 1432
	if play == nil then -- 1434
		return -- 1435
	end -- 1435
	local p = play -- 1437
	p.aimX = input.mx -- 1439
	p.aimY = input.my -- 1440
	local zoneTap = input.touchZoneTap -- 1442
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1443
		input.touchZoneTap = "" -- 1443
	end -- 1443
	if not p.paused and zoneTap ~= "" then -- 1446
		if zoneTap == "tactical:use" then -- 1447
			p:useTacticalItem() -- 1448
			input.fire.pressed = false -- 1449
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1450
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1451
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1452
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1453
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1454
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1455
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1456
			fe.roguelikeUi:closeLedger() -- 1457
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1458
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1459
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1460
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1461
			fe:confirmCraftBenchFromTouch(p) -- 1462
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1463
			local cIdx = __TS__ParseInt( -- 1464
				string.sub(zoneTap, 12), -- 1464
				10 -- 1464
			) -- 1464
			if cIdx >= 0 then -- 1465
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1466
			end -- 1466
		end -- 1466
	end -- 1466
	if not p.paused and p.escortFailed then -- 1472
		local deathAction = "" -- 1473
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1474
			deathAction = "retry" -- 1475
		elseif zoneTap == "escort:title" then -- 1476
			deathAction = "title" -- 1477
		else -- 1477
			if input.navLeft or input.navPrevTab then -- 1479
				fe.roguelikeUi.deathSelected = 0 -- 1480
			elseif input.navRight or input.navNextTab then -- 1481
				fe.roguelikeUi.deathSelected = 1 -- 1482
			end -- 1482
			if input.pause.pressed or input.navBack then -- 1484
				deathAction = "title" -- 1485
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1486
				deathAction = "retry" -- 1487
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1488
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1489
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1490
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1492
			end -- 1492
		end -- 1492
		if deathAction == "retry" then -- 1495
			input:consumeEdges() -- 1496
			p:confirmEscortRestart() -- 1497
			applyRoomTransition(p) -- 1498
			return -- 1499
		end -- 1499
		if deathAction == "title" then -- 1501
			input:consumeEdges() -- 1502
			fe.audio:stopRoomTransient() -- 1503
			fe.menus:resetInput() -- 1504
			fe.screen = "title" -- 1505
			input:clearTransient(true) -- 1506
			return -- 1507
		end -- 1507
		input.pause.pressed = false -- 1509
		input.retry.pressed = false -- 1510
		input.fire.pressed = false -- 1511
	end -- 1511
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1514
		clock:reset() -- 1515
		fe:renderPlay( -- 1516
			frameDt, -- 1516
			p, -- 1516
			input, -- 1516
			stageVp.stageW, -- 1516
			stageVp.stageH -- 1516
		) -- 1516
		input:consumeEdges() -- 1517
		return -- 1518
	end -- 1518
	local offers = p:getStoryTalentOffers() -- 1521
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1522
		if fe.hud.talentSelected >= #offers then -- 1523
			fe.hud.talentSelected = 0 -- 1524
		end -- 1524
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1526
			local idx = __TS__ParseInt( -- 1527
				string.sub(zoneTap, 8), -- 1527
				10 -- 1527
			) -- 1527
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1528
				fe.hud.talentSelected = idx -- 1529
				input.fire.pressed = false -- 1530
			end -- 1530
		else -- 1530
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1533
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1536
			if totalDelta ~= 0 then -- 1537
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1538
				input.talentDelta = 0 -- 1539
			end -- 1539
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1541
				p:chooseTalent(fe.hud.talentSelected) -- 1542
				input.talentConfirm = false -- 1543
				input.fire.pressed = false -- 1544
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1545
				input.fire.pressed = false -- 1547
			end -- 1547
		end -- 1547
	end -- 1547
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1553
		if input.navConfirm then -- 1554
			input.interact.pressed = true -- 1555
		end -- 1555
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1557
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1558
			local profileSaved = flushProfile() -- 1559
			if profileSaved then -- 1560
				clearFinishedAutosave(p) -- 1560
			end -- 1560
			fe.audio:stopRoomTransient() -- 1561
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1562
			fe.screen = "epilogue" -- 1566
			input:clearTransient(true) -- 1567
			input:consumeEdges() -- 1568
			return -- 1569
		end -- 1569
	end -- 1569
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1573
		p:closeCraftBench() -- 1574
		input:consumeEdges() -- 1575
		return -- 1576
	end -- 1576
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1578
		input.pause.pressed = true -- 1579
		input.fire.pressed = false -- 1580
		input.fire.held = false -- 1581
		input.uiPressed = false -- 1582
	end -- 1582
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1584
		p.paused = true -- 1585
		p:cancelBottleAim(input) -- 1586
		saveCurrentSession() -- 1587
		fe.menus:openPause() -- 1588
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1589
		input:clearTransient(true) -- 1590
		input:consumeEdges() -- 1591
	end -- 1591
	if p.paused then -- 1594
		clock:reset() -- 1596
		local pauseAct = fe:renderPlay( -- 1597
			frameDt, -- 1597
			p, -- 1597
			input, -- 1597
			stageVp.stageW, -- 1597
			stageVp.stageH -- 1597
		) -- 1597
		input:consumeEdges() -- 1598
		if pauseAct.type == "resume" then -- 1599
			p.paused = false -- 1600
		elseif pauseAct.type == "tutorialResetStep" then -- 1601
			p.paused = false -- 1602
			local ____opt_140 = p.tutorialDirector -- 1603
			if ____opt_140 ~= nil then -- 1603
				____opt_140:resetStep(p) -- 1603
			end -- 1603
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1604
		elseif pauseAct.type == "tutorialSkipStep" then -- 1605
			p.paused = false -- 1606
			local ____opt_142 = p.tutorialDirector -- 1607
			if ____opt_142 ~= nil then -- 1607
				____opt_142:skipStep(p) -- 1607
			end -- 1607
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1608
		elseif pauseAct.type == "retry" then -- 1609
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1610
				p:restartEscortRun() -- 1611
				applyRoomTransition(p) -- 1612
			else -- 1612
				resetGateHpBeforeRetry(p) -- 1614
				ensurePlay({checkpoint = p.checkpoint}) -- 1615
			end -- 1615
		elseif pauseAct.type == "openChapters" then -- 1617
			fe.audio:stopRoomTransient() -- 1618
			fe.audio:setPaused(false) -- 1619
			fe.menus:setArchiveState(profile) -- 1620
			fe.menus:refreshSaveSlots() -- 1621
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or nil) -- 1622
			fe.menus:openChapters(current, p.storyRoute, activeZone) -- 1627
			fe.screen = "chapters" -- 1628
		elseif pauseAct.type == "toggleFullscreen" then -- 1629
			toggleFullscreen() -- 1630
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1631
			saveToManualSlot(pauseAct.slot) -- 1632
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1633
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1634
				fe:showToast( -- 1635
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1635
					2 -- 1635
				) -- 1635
			else -- 1635
				fe:showToast("读取存档失败", 2.2) -- 1637
			end -- 1637
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1639
			deleteSaveSlotById(pauseAct.slot) -- 1640
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1641
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1642
				fe.menus:confirmUnsavedExit(pauseAct) -- 1643
			elseif pauseAct.type == "quit" then -- 1644
				quitGame(false) -- 1645
			else -- 1645
				fe.menus:refreshSaveSlots() -- 1647
				fe.audio:stopRoomTransient() -- 1648
				trimUnusedCache() -- 1649
				fe.menus:resetInput() -- 1650
				fe.screen = "title" -- 1651
			end -- 1651
		end -- 1651
		return -- 1654
	end -- 1654
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1657
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" -- 1658
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then -- 1661
		input:consumeEdges() -- 1662
		if p.room.key == "tutorial" then -- 1663
			local ____opt_144 = p.tutorialDirector -- 1664
			if ____opt_144 ~= nil then -- 1664
				____opt_144:resetStep(p) -- 1664
			end -- 1664
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1665
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then -- 1666
			p:restartEscortRun() -- 1668
			applyRoomTransition(p) -- 1669
		else -- 1669
			resetGateHpBeforeRetry(p) -- 1672
			ensurePlay({checkpoint = p.checkpoint}) -- 1673
		end -- 1673
		return -- 1675
	end -- 1675
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1678
	if worldPromptClick == "tap" then -- 1679
		input.interact.pressed = true -- 1680
		input.interact.held = true -- 1681
		input.frameInteractPressed = true -- 1682
		input.fire.pressed = false -- 1683
		input.fire.held = false -- 1684
	elseif worldPromptClick == "hold" then -- 1685
		if input.uiPressed or input.fire.pressed then -- 1686
			input.interact.pressed = true -- 1687
			input.frameInteractPressed = true -- 1688
		end -- 1688
		input.interact.held = true -- 1690
		input.fire.pressed = false -- 1691
		input.fire.held = false -- 1692
	end -- 1692
	local ____temp_148 = p.room.key == "tutorial" -- 1695
	if ____temp_148 then -- 1695
		local ____opt_146 = p.tutorialGuide -- 1695
		____temp_148 = (____opt_146 and ____opt_146.completed) == true -- 1695
	end -- 1695
	local tutorialDoneModal = ____temp_148 -- 1695
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1696
	local i = 0 -- 1697
	do -- 1697
		i = 0 -- 1698
		while i < steps do -- 1698
			input:beginStep(i == 0) -- 1699
			p:update(STEP, input) -- 1700
			input:endStep() -- 1701
			if p.wantRoom ~= "" then -- 1702
				break -- 1703
			end -- 1703
			i = i + 1 -- 1698
		end -- 1698
	end -- 1698
	if applyRoomTransition(p) then -- 1708
		return -- 1709
	end -- 1709
	local profileSaved = flushProfileOnFrame() -- 1713
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1714
		runPlaySeconds = runPlaySeconds + math.min( -- 1715
			0.1, -- 1715
			math.max(0, frameDt) -- 1715
		) -- 1715
		autosaveTimer = autosaveTimer + math.min( -- 1716
			0.1, -- 1716
			math.max(0, frameDt) -- 1716
		) -- 1716
		if autosaveCooldown > 0 then -- 1717
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1718
		end -- 1718
	end -- 1718
	if p.run.finished then -- 1721
		if profileSaved then -- 1722
			clearFinishedAutosave(p) -- 1722
		end -- 1722
	elseif p.sessionDirty then -- 1723
		if appClock >= autosaveRetryAt then -- 1724
			saveCurrentSession() -- 1724
		end -- 1724
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1725
		local sig = sessionMilestoneSignature(p) -- 1726
		if lastAutosaveSig == "" then -- 1727
			lastAutosaveSig = sig -- 1728
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1729
			saveCurrentSession() -- 1730
		end -- 1730
	end -- 1730
	local playAct = fe:renderPlay( -- 1733
		frameDt, -- 1733
		p, -- 1733
		input, -- 1733
		stageVp.stageW, -- 1733
		stageVp.stageH -- 1733
	) -- 1733
	if playAct.type == "tutorialResetStep" then -- 1734
		local ____opt_149 = p.tutorialDirector -- 1735
		if ____opt_149 ~= nil then -- 1735
			____opt_149:resetStep(p) -- 1735
		end -- 1735
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1736
	elseif playAct.type == "tutorialSkipStep" then -- 1737
		local ____opt_151 = p.tutorialDirector -- 1738
		if ____opt_151 ~= nil then -- 1738
			____opt_151:skipStep(p) -- 1738
		end -- 1738
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1739
	elseif playAct.type == "start" then -- 1740
		input:clearTransient(true) -- 1741
		if clearSessionForRestart() then -- 1742
			enterPlayRoom( -- 1742
				officialStartIndex(), -- 1742
				"official", -- 1742
				true -- 1742
			) -- 1742
		end -- 1742
	elseif playAct.type == "toTitle" then -- 1743
		fe.menus:refreshSaveSlots() -- 1744
		fe.audio:stopRoomTransient() -- 1745
		trimUnusedCache() -- 1746
		fe.menus:resetInput() -- 1747
		fe.screen = "title" -- 1748
		input:clearTransient(true) -- 1749
	end -- 1749
end -- 1749
profile = emptySave() -- 35
profileStatus = "missing" -- 36
local profileDetail = "" -- 37
current = 0 -- 38
viewW = 0 -- 39
viewH = 0 -- 40
clock = __TS__New(StepClock) -- 44
stageVp = computeStageViewport(1280, 720) -- 45
audioUnlocked = false -- 47
appClock = 0 -- 48
local lastBackPressClock = -10 -- 49
runPlaySeconds = 0 -- 50
autosaveTimer = 0 -- 51
AUTOSAVE_INTERVAL_AFTER_WRITE = 2.5 -- 52
autosaveCooldown = 0 -- 53
autosaveRetryAt = 0 -- 54
profileRetryAt = 0 -- 55
finishedAutosaveRetryAt = 0 -- 57
lastAutosaveSig = "" -- 58
windowFocused = true -- 59
pendingWinSizeSaveTimer = -1 -- 61
startupNoticeShown = false -- 62
lastSafeSig = "" -- 63
safeProbeTimer = 0 -- 64
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 65
local function isReleaseBuild() -- 100
	return isReleaseMode() -- 101
end -- 100
local function handleBackButton() -- 190
	if fe == nil then -- 191
		return -- 192
	end -- 192
	if fe.screen == "splash" then -- 194
		fe.menus:resetSplash() -- 195
		fe.screen = "title" -- 196
		fe.menus:resetInput() -- 197
		return -- 198
	end -- 198
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 200
		fe.menus:triggerBack() -- 201
		return -- 202
	end -- 202
	if fe.screen == "title" then -- 204
		if not canQuitApp() then -- 205
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 206
			return -- 207
		end -- 207
		if appClock - lastBackPressClock <= 2 then -- 209
			quitGame() -- 210
		else -- 210
			lastBackPressClock = appClock -- 212
			fe:showToast("再按一次返回退出游戏", 2) -- 213
		end -- 213
		return -- 215
	end -- 215
	if fe.screen == "play" and play ~= nil then -- 217
		if play.escortFailed then -- 218
			fe.audio:stopRoomTransient() -- 219
			fe.menus:resetInput() -- 220
			fe.screen = "title" -- 221
			if input ~= nil then -- 222
				input:clearTransient(true) -- 222
			end -- 222
			return -- 223
		end -- 223
		if fe.roguelikeUi:isLedgerOpen() then -- 225
			fe.roguelikeUi:closeLedger() -- 226
			return -- 227
		end -- 227
		if play.paused then -- 229
			fe.menus:triggerBack() -- 230
			return -- 231
		end -- 231
		if play.craftBench.active then -- 233
			play:closeCraftBench() -- 234
			return -- 235
		end -- 235
		play.paused = true -- 237
		play:cancelBottleAim(input) -- 238
		saveCurrentSession() -- 239
		fe.menus:openPause() -- 240
		if input ~= nil then -- 241
			input:clearTransient(true) -- 241
		end -- 241
	end -- 241
end -- 190
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 250
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 252
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 253
		quitGame() -- 254
		return -- 255
	end -- 255
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 258
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 259
		fe.screen = "play" -- 260
	end -- 260
	if fe.screen == "splash" then -- 262
		fe.menus:resetSplash() -- 263
		fe.screen = "title" -- 264
		fe.menus:focusQuit("title") -- 265
		fe:showToast( -- 266
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 266
			2.6 -- 266
		) -- 266
		return -- 267
	end -- 267
	if fe.screen == "play" and play ~= nil then -- 269
		if fe.roguelikeUi:isLedgerOpen() then -- 270
			fe.roguelikeUi:closeLedger() -- 271
		end -- 271
		if not play.paused then -- 273
			if play.craftBench.active then -- 274
				play:closeCraftBench() -- 275
			end -- 275
			play.paused = true -- 277
			play:cancelBottleAim(input) -- 278
			local saved = saveCurrentSession() -- 279
			fe.menus:openPause() -- 280
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 281
			if input ~= nil then -- 282
				input:clearTransient(true) -- 282
			end -- 282
			syncPowerMode() -- 283
			fe:showToast( -- 284
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 284
				3 -- 284
			) -- 284
			return -- 285
		end -- 285
		fe.menus:focusQuit("play") -- 287
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 288
		fe:showToast( -- 289
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 289
			2.6 -- 289
		) -- 289
		return -- 290
	end -- 290
	if fe.screen == "title" then -- 292
		fe.menus:focusQuit("title") -- 293
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 294
		fe:showToast( -- 295
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 295
			2.6 -- 295
		) -- 295
		return -- 296
	end -- 296
	fe.screen = "title" -- 298
	fe.menus:focusQuit("title") -- 299
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 300
	fe:showToast( -- 301
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 301
		2.6 -- 301
	) -- 301
end -- 250
function ____exports.start(parent, _initialMode, startScreen) -- 623
	if _initialMode == nil then -- 623
		_initialMode = 1 -- 623
	end -- 623
	if startScreen == nil then -- 623
		startScreen = "title" -- 623
	end -- 623
	root = parent -- 624
	local loaded = loadSave() -- 628
	profile = loaded.state -- 629
	profileStatus = loaded.status -- 630
	profileDetail = loaded.detail -- 631
	fe = __TS__New(WatchFrontend, parent) -- 632
	fe.screen = startScreen -- 633
	if startScreen == "splash" then -- 634
		fe.menus:resetSplash() -- 635
	end -- 635
	fe.menus:setArchiveState(profile) -- 637
	fe.menus:refreshSaveSlots() -- 638
	fe:setVisible(true) -- 639
	input = __TS__New(Input) -- 641
	fe.audio:applyUserVolumes(input.settings) -- 642
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 643
	if input.settings.muted then -- 644
		fe.audio:setAllMuted(true) -- 645
	end -- 645
	fe.menus.onToggleFullscreen = function() -- 647
		toggleFullscreen() -- 648
	end -- 647
	fe.menus.onViewportSettingsChanged = function() -- 650
		applySize() -- 651
	end -- 650
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 654
		do -- 654
			pcall(function() -- 654
				if input.settings.fullscreen then -- 656
					if not App.fullScreen then -- 657
						App.fullScreen = true -- 658
					end -- 658
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 660
					local curSize = App.winSize -- 661
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 662
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 664
					end -- 664
				end -- 664
			end) -- 664
		end -- 664
	end -- 664
	windowFocused = true -- 671
	lastAppliedIdle = nil -- 672
	startupNoticeShown = false -- 673
	syncPowerMode() -- 674
	input:attach( -- 675
		parent, -- 675
		{ -- 675
			onFirstUserGesture = function() -- 676
				onFirstUserGesture() -- 677
			end, -- 676
			onToggleFullscreen = function() -- 679
				toggleFullscreen() -- 680
			end, -- 679
			onKeyDownEvent = function(____, key) -- 682
				if input == nil then -- 683
					return -- 684
				end -- 684
				local kbmActive = input:isKbmMode() -- 686
				local modeLocked = input:isModeLocked() -- 687
				local allowKbmGameplay = kbmActive or not modeLocked -- 688
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 689
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 690
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 692
					if not allowKbmGameplay then -- 693
						return -- 695
					end -- 695
					if key == "1" or key == "2" or key == "3" then -- 697
						input:requestPickRoom(__TS__Number(key)) -- 698
						return -- 699
					end -- 699
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 701
						play:toggleArtifactWeapon() -- 702
						return -- 703
					end -- 703
				end -- 703
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 706
					if allowKbmGameplay then -- 707
						fe.menus:onKeyEvent(key) -- 708
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 709
						fe.menus:onKeyEvent(key) -- 713
					end -- 713
				end -- 713
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 716
					if key == "E" then -- 717
						input.interact.pressed = true -- 718
					elseif key == "Space" then -- 719
						input.jump.pressed = true -- 720
					elseif key == "Escape" then -- 721
						input.pause.pressed = true -- 722
					end -- 722
				end -- 722
			end -- 682
		} -- 682
	) -- 682
	parent:gslot( -- 729
		"AppChange", -- 729
		function(settingName) -- 729
			if settingName == "Size" then -- 730
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 731
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 732
				if curW > 0 and curH > 0 then -- 733
					viewW = curW -- 734
					viewH = curH -- 735
					applySize() -- 736
				end -- 736
				if input ~= nil and isDesktopNative() then -- 738
					pendingWinSizeSaveTimer = 0.45 -- 739
				end -- 739
				return -- 741
			end -- 741
			if input == nil or not isDesktopNative() then -- 743
				return -- 744
			end -- 744
			if settingName == "FullScreen" then -- 746
				do -- 746
					pcall(function() -- 746
						input.settings.fullscreen = App.fullScreen -- 748
						saveControlSettings(input.settings) -- 749
					end) -- 749
				end -- 749
			end -- 749
		end -- 729
	) -- 729
	parent:gslot( -- 757
		"AppEvent", -- 757
		function(eventType, payload) -- 757
			if eventType == "BackButton" then -- 758
				handleBackButton() -- 759
				return -- 760
			end -- 760
			if eventType == "LowMemory" then -- 762
				trimUnusedCache() -- 763
				return -- 764
			end -- 764
			if eventType == "WindowClose" then -- 766
				handleWindowClose(type(payload) == "number" and payload or nil) -- 767
				return -- 768
			end -- 768
			if eventType == "Quit" or eventType == "Shutdown" then -- 770
				flushProfile() -- 771
				saveCurrentSession() -- 772
				if input ~= nil then -- 773
					input:clearTransient(false) -- 773
				end -- 773
				return -- 774
			end -- 774
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 776
				windowFocused = false -- 777
				if play ~= nil and play.craftBench.active then -- 778
					play:closeCraftBench() -- 779
				end -- 779
				flushProfile() -- 781
				saveCurrentSession() -- 782
				if input ~= nil then -- 783
					input:clearTransient(true) -- 783
				end -- 783
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 784
					play.paused = true -- 785
					play:cancelBottleAim(input) -- 786
					fe.menus:openPause() -- 787
				end -- 787
				if fe ~= nil then -- 789
					fe.audio:setPaused(true) -- 790
				end -- 790
				syncPowerMode() -- 792
				return -- 793
			end -- 793
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 795
				windowFocused = true -- 796
				if fe ~= nil then -- 797
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 798
					fe.audio:setPaused(paused) -- 799
				end -- 799
				syncPowerMode() -- 801
				if isMobilePlatform() then -- 802
					safeProbeTimer = 0 -- 803
					refreshViewportIfSafeChanged() -- 804
				end -- 804
			end -- 804
		end -- 757
	) -- 757
	viewW = View.size.width -- 809
	viewH = View.size.height -- 810
	applySize() -- 811
	local reg = _G.package.loaded -- 814
	reg["watch.input"] = input -- 815
	reg["watch.touch"] = input:getTouchRouter() -- 816
	reg["watch.gamepad"] = input:getGamepadRouter() -- 817
	reg["watch.fe"] = { -- 818
		setScreen = function(sc) -- 819
			if fe == nil then -- 820
				return -- 821
			end -- 821
			clock:reset() -- 823
			fe.screen = sc -- 824
			if sc == "splash" then -- 825
				fe.menus:resetSplash() -- 826
			elseif sc == "chapters" then -- 827
				fe.menus:setArchiveState(profile) -- 828
				fe.menus:openChapters() -- 829
			elseif sc == "epilogue" then -- 830
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 831
			elseif sc == "history" then -- 835
				fe.menus:openHistory(false) -- 836
			else -- 836
				fe.menus:resetInput() -- 838
			end -- 838
			if sc == "play" then -- 840
				ensurePlay() -- 841
			end -- 841
		end, -- 819
		jumpRoom = function(keyOrIdx) -- 844
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 845
			if idx >= 0 and idx < #ROOMS then -- 846
				enterPlayRoom(idx, "debug") -- 847
			end -- 847
		end, -- 844
		getPlay = function() return play end, -- 850
		getFrontend = function() return fe end, -- 851
		startStory = function(seed) -- 853
			enterPlayRoom( -- 854
				officialStartIndex(), -- 854
				"official", -- 854
				true, -- 854
				seed -- 854
			) -- 854
			return play -- 855
		end, -- 853
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 858
			enterPlayRoom( -- 859
				idx, -- 859
				"chapter", -- 859
				false, -- 859
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 859
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 860
				gatePreset -- 860
			) -- 860
			return play -- 861
		end, -- 858
		startTutorial = function() return startTutorialStage() end, -- 864
		getStoryRun = function() return storyRun end, -- 865
		getProfilePending = function() return profilePending() end, -- 866
		flushProfileNow = function() return flushProfile() end, -- 867
		getProfile = function() return profile end, -- 869
		getProfileStatus = function() return profileStatus end, -- 870
		getProfileDetail = function() return profileDetail end, -- 871
		useTestSave = function(name) -- 872
			setSaveFile(name) -- 873
			setSessionFile(name == "" and "" or name .. ".session") -- 874
			clearProfilePending() -- 875
			local loaded = loadSave() -- 876
			profile = loaded.state -- 877
			profileStatus = loaded.status -- 878
			profileDetail = loaded.detail -- 879
			if fe ~= nil then -- 880
				fe.menus:setArchiveState(profile) -- 880
			end -- 880
			if fe ~= nil then -- 881
				fe.menus:refreshSaveSlots() -- 881
			end -- 881
		end, -- 872
		useTestSession = function(name) -- 883
			setSessionFile(name) -- 884
			if fe ~= nil then -- 885
				fe.menus:refreshSaveSlots() -- 885
			end -- 885
		end, -- 883
		getSessionFile = getSessionFile, -- 887
		hasSessionSave = hasSessionSave, -- 888
		saveSessionNow = function() return saveCurrentSession() end, -- 889
		clearSessionNow = function() -- 890
			local ok = clearSession() -- 891
			if fe ~= nil then -- 892
				fe.menus:refreshSaveSlots() -- 892
			end -- 892
			return ok -- 893
		end, -- 890
		continueStory = function() return continueOfficialStory() end, -- 895
		listSaveSlots = function() return listSaveSlots() end, -- 896
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 897
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 898
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 899
		canSaveSession = function() return canSaveSession() end, -- 900
		saveNow = function() return saveSave(profile) end, -- 901
		getSaveFile = getSaveFile, -- 902
		isRelease = function() return isReleaseBuild() end, -- 903
		getReleaseVersion = function() -- 904
			local ____opt_59 = getReleaseConfig() -- 904
			return ____opt_59 and ____opt_59.version or "dev" -- 904
		end, -- 904
		toggleFullscreen = function() return toggleFullscreen() end, -- 905
		quitGame = function() return quitGame() end, -- 906
		handleBackButton = function() return handleBackButton() end, -- 907
		getViewport = function() return stageVp end, -- 908
		getTargetId = function() return getActiveTarget().id end, -- 909
		getTouchController = function() return input and input:getTouchControls() end, -- 910
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 911
		getGamepad = function() return input and input:getGamepadRouter() end, -- 912
		setGamepadSim = function(state) -- 913
			if input ~= nil then -- 914
				input:setGamepadSim(state) -- 914
			end -- 914
		end, -- 913
		injectTouch = function(phase, id, x, y, fromMouse) -- 916
			if input ~= nil then -- 917
				input:injectTouch( -- 917
					phase, -- 917
					id, -- 917
					x, -- 917
					y, -- 917
					fromMouse -- 917
				) -- 917
			end -- 917
		end, -- 916
		injectMouseEvent = function(phase, x, y, button) -- 919
			if input ~= nil then -- 920
				input:injectMouseEvent(phase, x, y, button) -- 920
			end -- 920
		end, -- 919
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 922
		setInputMode = function(m) -- 923
			if input ~= nil then -- 924
				input:setInputMode(m) -- 924
			end -- 924
		end, -- 923
		setModePref = function(pref) -- 926
			if input ~= nil then -- 927
				input:setModePref(pref) -- 927
			end -- 927
		end, -- 926
		applyViewportForTest = function(w, h) -- 929
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 930
				testViewportOverride = {w = w, h = h} -- 931
				viewW = w -- 932
				viewH = h -- 933
			else -- 933
				testViewportOverride = nil -- 935
				viewW = View.size.width -- 936
				viewH = View.size.height -- 937
			end -- 937
			applySize() -- 939
			return stageVp -- 940
		end, -- 929
		getToast = function() return fe and fe:getToastText() or "" end -- 942
	} -- 942
	if startScreen == "play" then -- 945
		ensurePlay() -- 946
	end -- 946
	parent:schedule(function(frameDt) -- 949
		tick(frameDt) -- 950
		return false -- 951
	end) -- 949
end -- 623
return ____exports -- 623
