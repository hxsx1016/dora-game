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
	if fe ~= nil then -- 77
		fe.audio:prewarmUiAudio() -- 77
	end -- 77
end -- 77
function refreshViewportIfSafeChanged() -- 80
	if root == nil or viewW <= 0 or viewH <= 0 then -- 81
		return -- 82
	end -- 82
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 84
	local sig = safeSigOf(probe.safe) -- 85
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 86
		applySize() -- 93
	end -- 93
end -- 93
function randomRunSeed() -- 97
	return math.max( -- 98
		1, -- 98
		math.floor(math.abs(App.rand)) % 2147483646 -- 98
	) -- 98
end -- 98
function syncPowerMode() -- 105
	if not isDesktopNative() then -- 106
		return -- 107
	end -- 107
	local wantIdle = not windowFocused -- 110
	if lastAppliedIdle == wantIdle then -- 111
		return -- 112
	end -- 112
	lastAppliedIdle = wantIdle -- 114
	do -- 114
		pcall(function() -- 114
			App.idled = wantIdle -- 116
		end) -- 116
	end -- 116
end -- 116
function onFirstUserGesture() -- 122
	if audioUnlocked or fe == nil then -- 123
		return -- 124
	end -- 124
	audioUnlocked = true -- 126
	fe.audio:unlockAndResyncAfterGesture() -- 127
end -- 127
function toggleFullscreen() -- 130
	if not canToggleFullscreen() then -- 131
		return false -- 132
	end -- 132
	do -- 132
		local function ____catch() -- 132
			return true, false -- 143
		end -- 143
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 143
			local next = not App.fullScreen -- 135
			App.fullScreen = next -- 136
			if input ~= nil then -- 137
				input.settings.fullscreen = next -- 138
				saveControlSettings(input.settings) -- 139
			end -- 139
			return true, next -- 141
		end) -- 141
		if not ____try then -- 141
			____hasReturned, ____returnValue = ____catch() -- 141
		end -- 141
		if ____hasReturned then -- 141
			return ____returnValue -- 134
		end -- 134
	end -- 134
end -- 134
function slotDisplayName(slot) -- 147
	if slot == "auto" then -- 148
		return "自动存档" -- 148
	end -- 148
	if slot == 1 then -- 149
		return "档案一" -- 149
	end -- 149
	if slot == 2 then -- 150
		return "档案二" -- 150
	end -- 150
	return "档案三" -- 151
end -- 151
function quitGame(saveBeforeQuit) -- 154
	if saveBeforeQuit == nil then -- 154
		saveBeforeQuit = true -- 154
	end -- 154
	flushProfile() -- 155
	if saveBeforeQuit then -- 156
		saveCurrentSession() -- 156
	end -- 156
	if input ~= nil and isDesktopNative() then -- 157
		do -- 157
			pcall(function() -- 157
				input.settings.fullscreen = App.fullScreen -- 159
				if not App.fullScreen then -- 160
					local ws = App.winSize -- 161
					if ws.width >= 640 and ws.height >= 360 then -- 162
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 163
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 164
					end -- 164
				end -- 164
				saveControlSettings(input.settings) -- 167
			end) -- 167
		end -- 167
	end -- 167
	if input ~= nil then -- 172
		input:clearTransient(false) -- 172
	end -- 172
	if fe ~= nil then -- 173
		fe.audio:stopRoomTransient() -- 174
	end -- 174
	if not canQuitApp() then -- 176
		current = 0 -- 178
		play = nil -- 179
		clock:reset() -- 180
		if fe ~= nil then -- 181
			fe.audio:stopRoomTransient() -- 182
			fe.screen = "title" -- 183
			fe.menus:resetInput() -- 184
		end -- 184
		return -- 186
	end -- 186
	App:shutdown() -- 188
end -- 188
function canSaveSession() -- 305
	if fe == nil or play == nil or storyRun == nil then -- 306
		return false -- 307
	end -- 307
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 309
	if fe.screen ~= "play" and not pausedChapters then -- 310
		return false -- 311
	end -- 311
	if storyRun.source ~= "official" or play.run.source ~= "official" or play.run.finished then -- 313
		return false -- 314
	end -- 314
	if play.room.key == "tutorial" or play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 316
		return false -- 317
	end -- 317
	return true -- 319
end -- 319
function clearSessionForRestart(profileSaved) -- 323
	if profileSaved == nil then -- 323
		profileSaved = flushProfile() -- 323
	end -- 323
	if not profileSaved then -- 324
		if fe ~= nil then -- 325
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 325
		end -- 325
		return false -- 326
	end -- 326
	if not clearSession() then -- 328
		if fe ~= nil then -- 329
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 329
		end -- 329
		return false -- 330
	end -- 330
	if fe ~= nil then -- 332
		fe.menus:refreshSaveSlots() -- 332
	end -- 332
	return true -- 333
end -- 333
function exportSessionWithMeta() -- 336
	if play == nil then -- 337
		return nil -- 338
	end -- 338
	local snap = play:exportSession() -- 340
	snap.savedAt = nowUnixSeconds() -- 341
	snap.playSeconds = math.max( -- 342
		0, -- 342
		math.floor(runPlaySeconds) -- 342
	) -- 342
	return snap -- 343
end -- 343
function sessionMilestoneSignature(p) -- 346
	local inv = p.run.inventory -- 347
	local takenCount = 0 -- 348
	for k in pairs(p.run.taken) do -- 349
		if p.run.taken[k] == true then -- 350
			takenCount = takenCount + 1 -- 350
		end -- 350
	end -- 350
	local segCount = 0 -- 352
	for k in pairs(p.run.story.segments) do -- 353
		if p.run.story.segments[k] == true then -- 354
			segCount = segCount + 1 -- 354
		end -- 354
	end -- 354
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 356
end -- 356
function saveCurrentSession() -- 369
	if not canSaveSession() or play == nil then -- 370
		return false -- 371
	end -- 371
	local snap = exportSessionWithMeta() -- 373
	if snap == nil then -- 374
		return false -- 375
	end -- 375
	local ok = saveSession(snap) -- 377
	play.sessionDirty = not ok -- 378
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 379
	if ok then -- 380
		autosaveTimer = 0 -- 381
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 382
		lastAutosaveSig = sessionMilestoneSignature(play) -- 383
	end -- 383
	if fe ~= nil then -- 385
		fe.menus:refreshSaveSlots() -- 385
	end -- 385
	return ok -- 386
end -- 386
function saveToManualSlot(slot) -- 389
	if not canSaveSession() or play == nil then -- 390
		if fe ~= nil then -- 391
			fe:showToast("当前段落无法手动存档", 2) -- 391
		end -- 391
		return false -- 392
	end -- 392
	local snap = exportSessionWithMeta() -- 394
	if snap == nil then -- 395
		return false -- 396
	end -- 396
	local ok = saveSlot(slot, snap) -- 398
	if fe ~= nil then -- 399
		fe.menus:refreshSaveSlots() -- 399
	end -- 399
	if ok then -- 400
		if fe ~= nil then -- 401
			fe:showToast( -- 401
				"已保存至" .. slotDisplayName(slot), -- 401
				2 -- 401
			) -- 401
		end -- 401
	else -- 401
		if fe ~= nil then -- 403
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 403
		end -- 403
	end -- 403
	return ok -- 405
end -- 405
function deleteSaveSlotById(slot) -- 408
	local ok = deleteSlot(slot) -- 409
	if fe ~= nil then -- 410
		fe.menus:refreshSaveSlots() -- 410
	end -- 410
	if fe ~= nil then -- 411
		fe:showToast( -- 411
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 411
			2 -- 411
		) -- 411
	end -- 411
	return ok -- 412
end -- 412
function isScriptedPhaseLocked(roomKey, phase) -- 415
	if roomKey == "prologue" then -- 416
		return phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" -- 417
	end -- 417
	if roomKey == "gate" then -- 420
		return phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" -- 421
	end -- 421
	if roomKey == "tower" then -- 424
		return phase == "tower-given" -- 425
	end -- 425
	return false -- 427
end -- 427
function resetGateHpBeforeRetry(p) -- 430
	if p.room.key == "gate" and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then -- 431
		local previewHp = p:getGatePreviewHp() -- 432
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp -- 433
	end -- 433
end -- 433
function continueOfficialStory() -- 437
	return loadOfficialSlot("auto") -- 438
end -- 438
function loadOfficialSlot(slot) -- 441
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 442
		play:confirmEscortRestart() -- 444
		applyRoomTransition(play) -- 445
		if fe ~= nil then -- 446
			fe.screen = "play" -- 446
		end -- 446
		return play -- 447
	end -- 447
	local res = loadSlot(slot) -- 449
	if res.status ~= "ok" or res.state == nil then -- 450
		if fe ~= nil then -- 451
			fe.menus:refreshSaveSlots() -- 451
		end -- 451
		return nil -- 452
	end -- 452
	local s = res.state -- 454
	local idx = roomIndexByKey(s.roomKey) -- 455
	if idx < 0 then -- 456
		return nil -- 457
	end -- 457
	autosaveRetryAt = 0 -- 459
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 460
	autosaveTimer = 0 -- 461
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 462
	lastAutosaveSig = "" -- 463
	storyRun = createRun(s.seed, "official", profile) -- 464
	storyRun.checkpoint = s.checkpoint -- 465
	storyRun.story.route = s.route -- 466
	storyRun.story.hp = s.hp -- 467
	storyRun.story.maxHp = s.maxHp -- 468
	storyRun.story.hpAtGate = s.hpAtGate -- 469
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 470
	storyRun.story.settled = s.settled -- 471
	storyRun.story.phase = s.phase -- 472
	storyRun.story.countTick = s.countTick -- 473
	storyRun.story.phaseTick = s.phaseTick -- 474
	storyRun.story.handTicks = s.handTicks -- 475
	storyRun.story.handDone = s.handDone -- 476
	storyRun.story.lineSaid = s.lineSaid -- 477
	storyRun.story.tied = s.tied -- 478
	storyRun.story.carry = s.carry -- 479
	storyRun.story.escortDone = s.escortDone -- 480
	storyRun.story.craftedWeapon = s.craftedWeapon -- 481
	storyRun.story.equippedWeapon = s.equippedWeapon -- 482
	storyRun.inventory.wood = s.wood -- 483
	storyRun.inventory.bell = s.bell -- 484
	storyRun.inventory.scrap = s.scrap -- 485
	storyRun.inventory.wedge = s.wedge -- 486
	storyRun.inventory.ammo = s.ammo -- 487
	storyRun.inventory.shield = s.shield -- 488
	storyRun.inventory.pass = s.pass -- 489
	storyRun.inventory.quickbelt = s.quickbelt -- 490
	local k = 0 -- 491
	do -- 491
		k = 0 -- 492
		while k < #s.taken do -- 492
			storyRun.taken[s.taken[k + 1]] = true -- 493
			k = k + 1 -- 492
		end -- 492
	end -- 492
	do -- 492
		k = 0 -- 495
		while k < #s.segments do -- 495
			storyRun.story.segments[s.segments[k + 1]] = true -- 496
			k = k + 1 -- 495
		end -- 495
	end -- 495
	if s.campaignRoute ~= nil then -- 498
		storyRun.route = s.campaignRoute -- 499
	end -- 499
	if s.joined ~= nil then -- 501
		storyRun.joined = s.joined -- 502
	end -- 502
	if s.c1Latch ~= nil then -- 504
		storyRun.c1Latch = s.c1Latch -- 505
	end -- 505
	if s.c2Latch ~= nil then -- 507
		storyRun.c2Latch = s.c2Latch -- 508
	end -- 508
	if s.props ~= nil then -- 510
		do -- 510
			k = 0 -- 511
			while k < #s.props do -- 511
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 512
				local pid = parts[1] -- 513
				if pid ~= nil and pid ~= "" then -- 514
					local ____storyRun_props_42 = storyRun.props -- 515
					local ____temp_38 -- 516
					if parts[2] == nil then -- 516
						____temp_38 = true -- 516
					else -- 516
						____temp_38 = parts[2] == "1" -- 516
					end -- 516
					local ____temp_40 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 517
					local ____temp_41 = parts[4] == "1" -- 518
					local ____temp_39 -- 519
					if parts[5] == "1" then -- 519
						____temp_39 = true -- 519
					else -- 519
						____temp_39 = nil -- 519
					end -- 519
					____storyRun_props_42[pid] = {broken = ____temp_38, hp = ____temp_40, wedge = ____temp_41, revealed = ____temp_39} -- 515
				end -- 515
				k = k + 1 -- 511
			end -- 511
		end -- 511
	end -- 511
	local stTalents = createStoryTalents(s.seed) -- 524
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 525
		stTalents.randomState = s.talentSeed -- 526
	end -- 526
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 528
		stTalents.attempt = s.escortAttempt -- 529
	end -- 529
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 531
		stTalents.variant = s.escortVariant -- 532
	end -- 532
	stTalents.deferred = s.talentDeferred == true -- 534
	stTalents.room = s.talentRoom or "" -- 535
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 536
		do -- 536
			k = 0 -- 537
			while k < #s.talentRanks do -- 537
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 538
				local ____temp_43 -- 539
				if parts[1] ~= nil then -- 539
					____temp_43 = normalizeLegacyTalent(parts[1]) -- 539
				else -- 539
					____temp_43 = nil -- 539
				end -- 539
				local norm = ____temp_43 -- 539
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 540
				if norm ~= nil and rk > 0 then -- 541
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 542
				end -- 542
				k = k + 1 -- 537
			end -- 537
		end -- 537
	else -- 537
		stTalents.ranks.vitality = s.talentVitality or 0 -- 547
		stTalents.ranks.focus = s.talentReload or 0 -- 548
		stTalents.ranks.guard = s.talentGuard or 0 -- 549
		stTalents.ranks.salvage = s.talentCraft or 0 -- 550
	end -- 550
	if s.talentOffers ~= nil then -- 552
		do -- 552
			k = 0 -- 553
			while k < #s.talentOffers do -- 553
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 554
				if norm ~= nil then -- 555
					local ____stTalents_offers_44 = stTalents.offers -- 556
					____stTalents_offers_44[#____stTalents_offers_44 + 1] = norm -- 556
				end -- 556
				k = k + 1 -- 553
			end -- 553
		end -- 553
	end -- 553
	storyRun.story.talents = stTalents -- 560
	current = idx -- 561
	clock:reset() -- 562
	if fe ~= nil then -- 563
		fe.screen = "play" -- 564
	end -- 564
	play = nil -- 566
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 567
	local cur = play -- 568
	if cur ~= nil then -- 569
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 570
			cur.cartAxle = s.cartAxle -- 571
			cur.cartDocked = s.cartDocked -- 572
		end -- 572
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 575
			cur.phase = "prologue-wake" -- 581
		end -- 581
		if cur.room.key == "gate" then -- 583
			cur:restoreGateSession(s) -- 584
		end -- 584
		if cur.room.key == "village" then -- 586
			if s.hasBottle == true then -- 587
				cur.hasBottle = true -- 587
			end -- 587
			if s.villagePassed == true then -- 588
				cur.passed = true -- 588
			end -- 588
		end -- 588
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 591
			cur.carryOn = true -- 592
			storyRun.story.carry = true -- 593
		end -- 593
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase) -- 595
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then -- 596
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth) -- 597
		end -- 597
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not (cur.room.key == "gate" and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then -- 599
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth) -- 602
		end -- 602
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then -- 604
			cur:restoreBracedShield(s.bracedShieldHp) -- 605
		end -- 605
		cur:protectResumeNpcOverlap() -- 607
		cur.cam.x = cur.player.x -- 608
		cur.cam.y = cur.player.y + 46 -- 609
		if fe ~= nil then -- 610
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH) -- 610
		end -- 610
	end -- 610
	return play -- 612
end -- 612
function flushProfile() -- 952
	local cur = play -- 953
	if cur ~= nil and cur.archiveDirty then -- 954
		cur.archiveDirty = false -- 955
		markProfilePending(profile) -- 956
	end -- 956
	local ok = flushSaveProfile() -- 958
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 959
	if not ok and cur ~= nil then -- 960
		cur.archiveDirty = true -- 961
	end -- 961
	if fe ~= nil then -- 963
		fe.menus:setArchiveState(profile) -- 963
	end -- 963
	return ok -- 964
end -- 964
function flushProfileOnFrame() -- 967
	if profilePending() and appClock < profileRetryAt then -- 968
		return false -- 968
	end -- 968
	return flushProfile() -- 969
end -- 969
function clearFinishedAutosave(p) -- 972
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 973
		return -- 974
	end -- 974
	if hasSessionSave() then -- 975
		if not clearSession() then -- 976
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 977
			return -- 978
		end -- 978
		if fe ~= nil then -- 980
			fe.menus:refreshSaveSlots() -- 980
		end -- 980
	end -- 980
	finishedAutosaveRetryAt = nil -- 982
end -- 982
function officialStartIndex() -- 986
	local mp = profile.museumPhase -- 987
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 988
	return inMuseum and math.max( -- 989
		0, -- 989
		roomIndexByKey("museum") -- 989
	) or 0 -- 989
end -- 989
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 992
	if roomKey == "gate" then -- 1000
		if gatePreset == "injured" then -- 1001
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 1002
		end -- 1002
		return -- 1004
	end -- 1004
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then -- 1006
		targetRun.joined = true -- 1007
		return -- 1008
	end -- 1008
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1010
		targetRun.story.route = "child" -- 1012
		targetRun.story.settled = true -- 1013
		targetRun.story.countTick = 1440 -- 1014
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 1015
		targetRun.story.route = "soldier" -- 1017
		targetRun.story.settled = true -- 1018
		targetRun.joined = true -- 1019
		targetRun.story.handDone = true -- 1020
		targetRun.story.tied = true -- 1021
		local ____targetRun_story_87 = targetRun.story -- 1022
		targetRun.story.maxHpAtGate = 3 -- 1022
		____targetRun_story_87.hpAtGate = 3 -- 1022
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1023
			targetRun.story.carry = true -- 1024
		end -- 1024
		if roomKey == "escort4" or roomKey == "escort5" then -- 1026
			targetRun.inventory.wood = 2 -- 1027
			targetRun.inventory.bell = 1 -- 1028
		end -- 1028
		if roomKey == "escort3" then -- 1030
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1031
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1032
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1033
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1034
		end -- 1034
	end -- 1034
end -- 992
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset) -- 1039
	if source == nil then -- 1041
		source = "debug" -- 1041
	end -- 1041
	if fresh == nil then -- 1042
		fresh = false -- 1042
	end -- 1042
	current = idx -- 1047
	clock:reset() -- 1048
	if fe ~= nil then -- 1049
		fe.screen = "play" -- 1050
	end -- 1050
	play = nil -- 1052
	if fresh or source == "chapter" or storyRun == nil then -- 1054
		storyRun = createRun( -- 1055
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1055
			source, -- 1055
			profile -- 1055
		) -- 1055
		if fresh or source == "official" then -- 1056
			autosaveRetryAt = 0 -- 1057
			autosaveCooldown = 0 -- 1058
			runPlaySeconds = 0 -- 1059
			autosaveTimer = 0 -- 1060
			lastAutosaveSig = "" -- 1061
		end -- 1061
		if source == "chapter" then -- 1063
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1064
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1065
		end -- 1065
	else -- 1065
		storyRun.source = source -- 1068
	end -- 1068
	ensurePlay() -- 1070
	local firstPlay = play -- 1072
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 1073
		firstPlay.phase = "prologue-wake" -- 1075
	end -- 1075
	flushProfile() -- 1077
end -- 1077
function startTutorialStage() -- 1081
	clock:reset() -- 1082
	if fe ~= nil then -- 1083
		fe.screen = "play" -- 1084
	end -- 1084
	local tutRun = createRun( -- 1086
		20261204, -- 1086
		"tutorial", -- 1086
		createArchive() -- 1086
	) -- 1086
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1087
	local reg = _G.package.loaded -- 1088
	reg["watch.play"] = play -- 1089
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1090
	if fe ~= nil then -- 1091
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1092
	end -- 1092
	return play -- 1094
end -- 1094
function applySize() -- 1097
	if root == nil then -- 1098
		return -- 1099
	end -- 1099
	root.size = Size(viewW, viewH) -- 1101
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1102
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1103
	lastSafeSig = safeSigOf(stageVp.safe) -- 1104
	if input ~= nil then -- 1105
		input:setStageViewport(stageVp) -- 1106
	end -- 1106
	if fe ~= nil then -- 1108
		fe:setStagePlacement(stageVp) -- 1109
	end -- 1109
end -- 1109
function syncFrameAdapters(frameDt) -- 1113
	if input == nil then -- 1114
		return -- 1115
	end -- 1115
	local target = input.target -- 1117
	if not target.supportsTouch and not target.supportsGamepad then -- 1118
		return -- 1119
	end -- 1119
	local p = play -- 1121
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1122
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1123
		p, -- 1125
		stageVp.stageW, -- 1125
		stageVp.stageH, -- 1125
		input:isTouchMode() -- 1125
	) or ({}) -- 1126
	local isFs = false -- 1128
	if target:canToggleFullscreen() then -- 1129
		do -- 1129
			local function ____catch() -- 1129
				isFs = false -- 1133
			end -- 1133
			local ____try = pcall(function() -- 1133
				isFs = App.fullScreen -- 1131
			end) -- 1131
			if not ____try then -- 1131
				____catch() -- 1131
			end -- 1131
		end -- 1131
	end -- 1131
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1136
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait -- 1138
	local hudPauseBox = isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1139
	local ____input_121 = input -- 1144
	local ____input_syncFrame_122 = input.syncFrame -- 1144
	local ____stageVp_113 = stageVp -- 1145
	local ____temp_114 = fe ~= nil and fe.screen or "title" -- 1147
	local ____storyRun_115 = storyRun -- 1149
	local ____isPlayMode_92 -- 1150
	if isPlayMode then -- 1150
		____isPlayMode_92 = fe and fe.cam -- 1150
	else -- 1150
		____isPlayMode_92 = nil -- 1150
	end -- 1150
	local ____input_116 = input -- 1151
	local ____temp_93 -- 1152
	if fe ~= nil then -- 1152
		____temp_93 = fe.contract:isAssistHintsEnabled() -- 1152
	else -- 1152
		____temp_93 = true -- 1152
	end -- 1152
	local ____temp_94 -- 1153
	if fe ~= nil then -- 1153
		____temp_94 = fe.audio:isAllMuted() -- 1153
	else -- 1153
		____temp_94 = false -- 1153
	end -- 1153
	local ____isFs_117 = isFs -- 1154
	local ____storyTalentBoxes_118 = storyTalentBoxes -- 1155
	local ____temp_95 -- 1156
	if p and fe then -- 1156
		____temp_95 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1156
	else -- 1156
		____temp_95 = nil -- 1156
	end -- 1156
	local ____temp_119 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1157
	local ____temp_120 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1158
	local ____p_reloadOpen_104 -- 1159
	if p and p.reloadOpen then -- 1159
		____p_reloadOpen_104 = fe and fe:getReloadWheelLayout() -- 1159
	else -- 1159
		____p_reloadOpen_104 = nil -- 1159
	end -- 1159
	local ____p_craftBench_active_109 -- 1160
	if p and p.craftBench.active then -- 1160
		____p_craftBench_active_109 = fe and fe:getCraftBenchSelectedIndex() -- 1160
	else -- 1160
		____p_craftBench_active_109 = nil -- 1160
	end -- 1160
	local ____temp_112 = fe and fe.roguelikeUi:isLedgerOpen() -- 1161
	if ____temp_112 == nil then -- 1161
		____temp_112 = false -- 1161
	end -- 1161
	____input_syncFrame_122(____input_121, { -- 1144
		viewport = ____stageVp_113, -- 1145
		mode = 1, -- 1146
		screen = ____temp_114, -- 1147
		play = p, -- 1148
		run = ____storyRun_115, -- 1149
		cam = ____isPlayMode_92, -- 1150
		input = ____input_116, -- 1151
		assistHintsEnabled = ____temp_93, -- 1152
		isMuted = ____temp_94, -- 1153
		isFullscreen = ____isFs_117, -- 1154
		storyTalentBoxes = ____storyTalentBoxes_118, -- 1155
		escortDeathBoxes = ____temp_95, -- 1156
		ledgerBox = ____temp_119, -- 1157
		talentToggleBox = ____temp_120, -- 1158
		reloadWheelLayout = ____p_reloadOpen_104, -- 1159
		craftSelectedIdx = ____p_craftBench_active_109, -- 1160
		ledgerOpen = ____temp_112, -- 1161
		settingsOpen = settingsOpen, -- 1162
		hudPauseBox = hudPauseBox, -- 1163
		dt = frameDt -- 1164
	}) -- 1164
end -- 1164
function renderTouchOverlay() -- 1168
	if input ~= nil then -- 1169
		input:renderOverlay() -- 1169
	end -- 1169
end -- 1169
function tick(frameDt) -- 1172
	appClock = appClock + math.min( -- 1173
		0.05, -- 1173
		math.max(0, frameDt) -- 1173
	) -- 1173
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1174
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1175
	if w ~= viewW or h ~= viewH then -- 1176
		viewW = w -- 1177
		viewH = h -- 1178
		applySize() -- 1179
	elseif isMobilePlatform() then -- 1180
		safeProbeTimer = safeProbeTimer + math.min( -- 1182
			0.1, -- 1182
			math.max(0, frameDt) -- 1182
		) -- 1182
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1183
			safeProbeTimer = 0 -- 1184
			refreshViewportIfSafeChanged() -- 1185
		end -- 1185
	end -- 1185
	if input == nil then -- 1188
		return -- 1189
	end -- 1189
	local prevInputMode = input.inputMode -- 1191
	syncFrameAdapters(frameDt) -- 1192
	input:update(frameDt) -- 1193
	if input.inputMode ~= prevInputMode then -- 1194
		syncFrameAdapters(0) -- 1196
	end -- 1196
	if input.userInteracted then -- 1199
		onFirstUserGesture() -- 1200
	end -- 1200
	if pendingWinSizeSaveTimer > 0 then -- 1202
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1203
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1204
			do -- 1204
				pcall(function() -- 1204
					if not App.fullScreen then -- 1206
						local ws = App.winSize -- 1207
						if ws.width >= 640 and ws.height >= 360 then -- 1208
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1209
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1210
							saveControlSettings(input.settings) -- 1211
						end -- 1211
					end -- 1211
				end) -- 1211
			end -- 1211
		end -- 1211
	end -- 1211
	if input.muteTogglePressed and fe ~= nil then -- 1219
		input.muteTogglePressed = false -- 1220
		local muted = fe.audio:toggleAllMuted() -- 1221
		input.settings.muted = muted -- 1222
		saveControlSettings(input.settings) -- 1223
	end -- 1223
	if input.fullscreenTogglePressed then -- 1225
		input.fullscreenTogglePressed = false -- 1226
		toggleFullscreen() -- 1227
	end -- 1227
	syncPowerMode() -- 1229
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1230
		startupNoticeShown = true -- 1231
		local rel = getReleaseConfig() -- 1232
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1233
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1234
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1235
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1236
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1237
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1238
		end -- 1238
	end -- 1238
	if input.artifactTogglePressed then -- 1241
		input.artifactTogglePressed = false -- 1242
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1243
			play:toggleArtifactWeapon() -- 1245
		end -- 1245
	end -- 1245
	if input.bottleCanceled and play ~= nil then -- 1248
		input.bottleCanceled = false -- 1249
		play:cancelBottleAim(input) -- 1250
	end -- 1250
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1253
		if fe:canPickStoryTalent(play) then -- 1256
			play:chooseTalent(input.pickRoom - 1) -- 1257
		end -- 1257
	end -- 1257
	input.pickRoom = 0 -- 1260
	tickFrontend(frameDt) -- 1261
	renderTouchOverlay() -- 1262
end -- 1262
function registerPlay() -- 1266
	local reg = _G.package.loaded -- 1267
	reg["watch.play"] = play -- 1268
	reg["watch.room"] = ROOMS[current + 1].key -- 1269
end -- 1269
function ensurePlay(resume) -- 1273
	if storyRun == nil then -- 1276
		storyRun = createRun(20261124, "debug", profile) -- 1277
	end -- 1277
	finishedAutosaveRetryAt = 0 -- 1279
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1280
	registerPlay() -- 1281
	clock:reset() -- 1282
	if fe ~= nil then -- 1283
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1284
	end -- 1284
end -- 1284
function applyRoomTransition(p) -- 1289
	if p.wantRoom == "" then -- 1290
		return false -- 1291
	end -- 1291
	local key = p.wantRoom -- 1293
	p.wantRoom = "" -- 1294
	local idx = roomIndexByKey(key) -- 1295
	if idx < 0 then -- 1296
		return false -- 1297
	end -- 1297
	local profileSaved = flushProfile() -- 1302
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1303
		p.restartStory = false -- 1304
		if fe ~= nil then -- 1305
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1306
			fe.screen = "epilogue" -- 1307
		end -- 1307
		if input ~= nil then -- 1309
			input:clearTransient(true) -- 1309
		end -- 1309
		return true -- 1310
	end -- 1310
	local leaving = p:drainEvents() -- 1312
	if p.restartStory then -- 1313
		local nextSource = storyRun and storyRun.source or "debug" -- 1314
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1315
		storyRun = createRun(nextSeed, nextSource, profile) -- 1316
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1317
		storyRun.story.hp = storyRun.story.maxHp -- 1319
	end -- 1319
	current = idx -- 1321
	trimUnusedCache() -- 1322
	ensurePlay() -- 1323
	local fresh = play -- 1324
	if fresh ~= nil then -- 1325
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1326
			fresh.phase = "prologue-wake" -- 1327
		end -- 1327
		fresh:adoptEvents(leaving) -- 1329
	end -- 1329
	if not p.restartStory then -- 1331
		saveCurrentSession() -- 1332
	end -- 1332
	clock:reset() -- 1334
	return true -- 1335
end -- 1335
function tickFrontend(frameDt) -- 1338
	if fe == nil or input == nil then -- 1339
		return -- 1340
	end -- 1340
	if fe.screen ~= "play" then -- 1344
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1345
		local ____profilePending_result_135 -- 1346
		if profilePending() then -- 1346
			____profilePending_result_135 = flushProfileOnFrame() -- 1346
		else -- 1346
			____profilePending_result_135 = retryCleanup -- 1346
		end -- 1346
		local resumeCleanup = ____profilePending_result_135 -- 1346
		if resumeCleanup and play ~= nil then -- 1347
			clearFinishedAutosave(play) -- 1348
		end -- 1348
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1350
		input:consumeEdges() -- 1351
		if act.type == "splashDone" then -- 1352
			fe.menus:resetInput() -- 1353
			fe.screen = "title" -- 1354
		elseif act.type == "continue" then -- 1355
			if continueOfficialStory() == nil then -- 1356
				fe:showToast("读取存档失败", 2.2) -- 1357
			end -- 1357
		elseif act.type == "start" or act.type == "replayStory" then -- 1359
			if clearSessionForRestart() then -- 1360
				enterPlayRoom( -- 1360
					officialStartIndex(), -- 1360
					"official", -- 1360
					true -- 1360
				) -- 1360
			end -- 1360
		elseif act.type == "startTutorial" then -- 1361
			startTutorialStage() -- 1362
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1363
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1364
				fe.menus:confirmUnsavedExit(act) -- 1365
			else -- 1365
				enterPlayRoom( -- 1367
					act.roomIndex, -- 1367
					"chapter", -- 1367
					false, -- 1367
					nil, -- 1367
					act.route, -- 1367
					act.gatePreset -- 1367
				) -- 1367
			end -- 1367
		elseif act.type == "openChapters" then -- 1369
			fe.menus:setArchiveState(profile) -- 1370
			fe.menus:refreshSaveSlots() -- 1371
			fe.menus:openChapters() -- 1372
			fe.screen = "chapters" -- 1373
		elseif act.type == "openControls" then -- 1374
			fe.menus:resetInput() -- 1375
			fe.screen = "controls" -- 1376
		elseif act.type == "openSaves" then -- 1377
			fe.menus:openSaves(false) -- 1378
			fe.screen = "saves" -- 1379
		elseif act.type == "openSettings" then -- 1380
			fe.menus:openSettings() -- 1381
			fe.screen = "settings" -- 1382
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1383
			if loadOfficialSlot(act.slot) ~= nil then -- 1384
				fe:showToast( -- 1385
					"已读取" .. slotDisplayName(act.slot), -- 1385
					2 -- 1385
				) -- 1385
			else -- 1385
				fe:showToast("读取存档失败", 2.2) -- 1387
			end -- 1387
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1389
			deleteSaveSlotById(act.slot) -- 1390
		elseif act.type == "openHistory" then -- 1391
			fe.menus:openHistory(true) -- 1392
			fe.screen = "history" -- 1393
		elseif act.type == "backEpilogue" then -- 1394
			fe.menus:resetInput() -- 1395
			fe.screen = "epilogue" -- 1396
		elseif act.type == "backTitle" then -- 1397
			fe.menus:resetInput() -- 1398
			fe.screen = "title" -- 1399
		elseif act.type == "backPause" then -- 1400
			fe.menus:resetInput() -- 1401
			fe.screen = "play" -- 1402
		elseif act.type == "quit" then -- 1403
			quitGame() -- 1404
		end -- 1404
		return -- 1406
	end -- 1406
	if play == nil then -- 1410
		ensurePlay() -- 1411
	end -- 1411
	if play == nil then -- 1413
		return -- 1414
	end -- 1414
	local p = play -- 1416
	p.aimX = input.mx -- 1418
	p.aimY = input.my -- 1419
	local zoneTap = input.touchZoneTap -- 1421
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1422
		input.touchZoneTap = "" -- 1422
	end -- 1422
	if not p.paused and zoneTap ~= "" then -- 1425
		if zoneTap == "tactical:use" then -- 1426
			p:useTacticalItem() -- 1427
			input.fire.pressed = false -- 1428
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1429
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1430
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1431
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1432
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1433
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1434
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1435
			fe.roguelikeUi:closeLedger() -- 1436
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1437
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1438
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1439
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1440
			fe:confirmCraftBenchFromTouch(p) -- 1441
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1442
			local cIdx = __TS__ParseInt( -- 1443
				string.sub(zoneTap, 12), -- 1443
				10 -- 1443
			) -- 1443
			if cIdx >= 0 then -- 1444
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1445
			end -- 1445
		end -- 1445
	end -- 1445
	if not p.paused and p.escortFailed then -- 1451
		local deathAction = "" -- 1452
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1453
			deathAction = "retry" -- 1454
		elseif zoneTap == "escort:title" then -- 1455
			deathAction = "title" -- 1456
		else -- 1456
			if input.navLeft or input.navPrevTab then -- 1458
				fe.roguelikeUi.deathSelected = 0 -- 1459
			elseif input.navRight or input.navNextTab then -- 1460
				fe.roguelikeUi.deathSelected = 1 -- 1461
			end -- 1461
			if input.pause.pressed or input.navBack then -- 1463
				deathAction = "title" -- 1464
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1465
				deathAction = "retry" -- 1466
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1467
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1468
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1469
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1471
			end -- 1471
		end -- 1471
		if deathAction == "retry" then -- 1474
			input:consumeEdges() -- 1475
			p:confirmEscortRestart() -- 1476
			applyRoomTransition(p) -- 1477
			return -- 1478
		end -- 1478
		if deathAction == "title" then -- 1480
			input:consumeEdges() -- 1481
			fe.audio:stopRoomTransient() -- 1482
			fe.menus:resetInput() -- 1483
			fe.screen = "title" -- 1484
			input:clearTransient(true) -- 1485
			return -- 1486
		end -- 1486
		input.pause.pressed = false -- 1488
		input.retry.pressed = false -- 1489
		input.fire.pressed = false -- 1490
	end -- 1490
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1493
		clock:reset() -- 1494
		fe:renderPlay( -- 1495
			frameDt, -- 1495
			p, -- 1495
			input, -- 1495
			stageVp.stageW, -- 1495
			stageVp.stageH -- 1495
		) -- 1495
		input:consumeEdges() -- 1496
		return -- 1497
	end -- 1497
	local offers = p:getStoryTalentOffers() -- 1500
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1501
		if fe.hud.talentSelected >= #offers then -- 1502
			fe.hud.talentSelected = 0 -- 1503
		end -- 1503
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1505
			local idx = __TS__ParseInt( -- 1506
				string.sub(zoneTap, 8), -- 1506
				10 -- 1506
			) -- 1506
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1507
				fe.hud.talentSelected = idx -- 1508
				input.fire.pressed = false -- 1509
			end -- 1509
		else -- 1509
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1512
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1515
			if totalDelta ~= 0 then -- 1516
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1517
				input.talentDelta = 0 -- 1518
			end -- 1518
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1520
				p:chooseTalent(fe.hud.talentSelected) -- 1521
				input.talentConfirm = false -- 1522
				input.fire.pressed = false -- 1523
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1524
				input.fire.pressed = false -- 1526
			end -- 1526
		end -- 1526
	end -- 1526
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1532
		if input.navConfirm then -- 1533
			input.interact.pressed = true -- 1534
		end -- 1534
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1536
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1537
			local profileSaved = flushProfile() -- 1538
			if profileSaved then -- 1539
				clearFinishedAutosave(p) -- 1539
			end -- 1539
			fe.audio:stopRoomTransient() -- 1540
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1541
			fe.screen = "epilogue" -- 1545
			input:clearTransient(true) -- 1546
			input:consumeEdges() -- 1547
			return -- 1548
		end -- 1548
	end -- 1548
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1552
		p:closeCraftBench() -- 1553
		input:consumeEdges() -- 1554
		return -- 1555
	end -- 1555
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1557
		input.pause.pressed = true -- 1558
		input.fire.pressed = false -- 1559
		input.fire.held = false -- 1560
		input.uiPressed = false -- 1561
	end -- 1561
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1563
		p.paused = true -- 1564
		p:cancelBottleAim(input) -- 1565
		saveCurrentSession() -- 1566
		fe.menus:openPause() -- 1567
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1568
		input:clearTransient(true) -- 1569
		input:consumeEdges() -- 1570
	end -- 1570
	if p.paused then -- 1573
		clock:reset() -- 1575
		local pauseAct = fe:renderPlay( -- 1576
			frameDt, -- 1576
			p, -- 1576
			input, -- 1576
			stageVp.stageW, -- 1576
			stageVp.stageH -- 1576
		) -- 1576
		input:consumeEdges() -- 1577
		if pauseAct.type == "resume" then -- 1578
			p.paused = false -- 1579
		elseif pauseAct.type == "tutorialResetStep" then -- 1580
			p.paused = false -- 1581
			local ____opt_138 = p.tutorialDirector -- 1582
			if ____opt_138 ~= nil then -- 1582
				____opt_138:resetStep(p) -- 1582
			end -- 1582
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1583
		elseif pauseAct.type == "tutorialSkipStep" then -- 1584
			p.paused = false -- 1585
			local ____opt_140 = p.tutorialDirector -- 1586
			if ____opt_140 ~= nil then -- 1586
				____opt_140:skipStep(p) -- 1586
			end -- 1586
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1587
		elseif pauseAct.type == "retry" then -- 1588
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1589
				p:restartEscortRun() -- 1590
				applyRoomTransition(p) -- 1591
			else -- 1591
				resetGateHpBeforeRetry(p) -- 1593
				ensurePlay({checkpoint = p.checkpoint}) -- 1594
			end -- 1594
		elseif pauseAct.type == "openChapters" then -- 1596
			fe.audio:stopRoomTransient() -- 1597
			fe.audio:setPaused(false) -- 1598
			fe.menus:setArchiveState(profile) -- 1599
			fe.menus:refreshSaveSlots() -- 1600
			fe.menus:openChapters(current, p.storyRoute) -- 1601
			fe.screen = "chapters" -- 1602
		elseif pauseAct.type == "toggleFullscreen" then -- 1603
			toggleFullscreen() -- 1604
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1605
			saveToManualSlot(pauseAct.slot) -- 1606
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1607
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1608
				fe:showToast( -- 1609
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1609
					2 -- 1609
				) -- 1609
			else -- 1609
				fe:showToast("读取存档失败", 2.2) -- 1611
			end -- 1611
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1613
			deleteSaveSlotById(pauseAct.slot) -- 1614
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1615
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1616
				fe.menus:confirmUnsavedExit(pauseAct) -- 1617
			elseif pauseAct.type == "quit" then -- 1618
				quitGame(false) -- 1619
			else -- 1619
				fe.menus:refreshSaveSlots() -- 1621
				fe.audio:stopRoomTransient() -- 1622
				trimUnusedCache() -- 1623
				fe.menus:resetInput() -- 1624
				fe.screen = "title" -- 1625
			end -- 1625
		end -- 1625
		return -- 1628
	end -- 1628
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1631
	local inCutscene = isCutsceneBlockingPlay(p) or p.room.key == "prologue" and p.phase == "prologue-escape" or p.room.key == "gate" and p.phase == "gate-wait" -- 1632
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1635
		input:consumeEdges() -- 1636
		if p.room.key == "tutorial" then -- 1637
			local ____opt_142 = p.tutorialDirector -- 1638
			if ____opt_142 ~= nil then -- 1638
				____opt_142:resetStep(p) -- 1638
			end -- 1638
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1639
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1640
			p:restartEscortRun() -- 1642
			applyRoomTransition(p) -- 1643
		else -- 1643
			resetGateHpBeforeRetry(p) -- 1646
			ensurePlay({checkpoint = p.checkpoint}) -- 1647
		end -- 1647
		return -- 1649
	end -- 1649
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1652
	if worldPromptClick == "tap" then -- 1653
		input.interact.pressed = true -- 1654
		input.interact.held = true -- 1655
		input.frameInteractPressed = true -- 1656
		input.fire.pressed = false -- 1657
		input.fire.held = false -- 1658
	elseif worldPromptClick == "hold" then -- 1659
		if input.uiPressed or input.fire.pressed then -- 1660
			input.interact.pressed = true -- 1661
			input.frameInteractPressed = true -- 1662
		end -- 1662
		input.interact.held = true -- 1664
		input.fire.pressed = false -- 1665
		input.fire.held = false -- 1666
	end -- 1666
	local ____temp_146 = p.room.key == "tutorial" -- 1669
	if ____temp_146 then -- 1669
		local ____opt_144 = p.tutorialGuide -- 1669
		____temp_146 = (____opt_144 and ____opt_144.completed) == true -- 1669
	end -- 1669
	local tutorialDoneModal = ____temp_146 -- 1669
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1670
	local i = 0 -- 1671
	do -- 1671
		i = 0 -- 1672
		while i < steps do -- 1672
			input:beginStep(i == 0) -- 1673
			p:update(STEP, input) -- 1674
			input:endStep() -- 1675
			if p.wantRoom ~= "" then -- 1676
				break -- 1677
			end -- 1677
			i = i + 1 -- 1672
		end -- 1672
	end -- 1672
	if applyRoomTransition(p) then -- 1682
		return -- 1683
	end -- 1683
	local profileSaved = flushProfileOnFrame() -- 1687
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1688
		runPlaySeconds = runPlaySeconds + math.min( -- 1689
			0.1, -- 1689
			math.max(0, frameDt) -- 1689
		) -- 1689
		autosaveTimer = autosaveTimer + math.min( -- 1690
			0.1, -- 1690
			math.max(0, frameDt) -- 1690
		) -- 1690
		if autosaveCooldown > 0 then -- 1691
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1692
		end -- 1692
	end -- 1692
	if p.run.finished then -- 1695
		if profileSaved then -- 1696
			clearFinishedAutosave(p) -- 1696
		end -- 1696
	elseif p.sessionDirty then -- 1697
		if appClock >= autosaveRetryAt then -- 1698
			saveCurrentSession() -- 1698
		end -- 1698
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1699
		local sig = sessionMilestoneSignature(p) -- 1700
		if lastAutosaveSig == "" then -- 1701
			lastAutosaveSig = sig -- 1702
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1703
			saveCurrentSession() -- 1704
		end -- 1704
	end -- 1704
	local playAct = fe:renderPlay( -- 1707
		frameDt, -- 1707
		p, -- 1707
		input, -- 1707
		stageVp.stageW, -- 1707
		stageVp.stageH -- 1707
	) -- 1707
	if playAct.type == "tutorialResetStep" then -- 1708
		local ____opt_147 = p.tutorialDirector -- 1709
		if ____opt_147 ~= nil then -- 1709
			____opt_147:resetStep(p) -- 1709
		end -- 1709
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1710
	elseif playAct.type == "tutorialSkipStep" then -- 1711
		local ____opt_149 = p.tutorialDirector -- 1712
		if ____opt_149 ~= nil then -- 1712
			____opt_149:skipStep(p) -- 1712
		end -- 1712
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1713
	elseif playAct.type == "start" then -- 1714
		input:clearTransient(true) -- 1715
		if clearSessionForRestart() then -- 1716
			enterPlayRoom( -- 1716
				officialStartIndex(), -- 1716
				"official", -- 1716
				true -- 1716
			) -- 1716
		end -- 1716
	elseif playAct.type == "toTitle" then -- 1717
		fe.menus:refreshSaveSlots() -- 1718
		fe.audio:stopRoomTransient() -- 1719
		trimUnusedCache() -- 1720
		fe.menus:resetInput() -- 1721
		fe.screen = "title" -- 1722
		input:clearTransient(true) -- 1723
	end -- 1723
end -- 1723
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
local function isReleaseBuild() -- 101
	return isReleaseMode() -- 102
end -- 101
local function handleBackButton() -- 191
	if fe == nil then -- 192
		return -- 193
	end -- 193
	if fe.screen == "splash" then -- 195
		fe.menus:resetSplash() -- 196
		fe.screen = "title" -- 197
		fe.menus:resetInput() -- 198
		return -- 199
	end -- 199
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 201
		fe.menus:triggerBack() -- 202
		return -- 203
	end -- 203
	if fe.screen == "title" then -- 205
		if not canQuitApp() then -- 206
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 207
			return -- 208
		end -- 208
		if appClock - lastBackPressClock <= 2 then -- 210
			quitGame() -- 211
		else -- 211
			lastBackPressClock = appClock -- 213
			fe:showToast("再按一次返回退出游戏", 2) -- 214
		end -- 214
		return -- 216
	end -- 216
	if fe.screen == "play" and play ~= nil then -- 218
		if play.escortFailed then -- 219
			fe.audio:stopRoomTransient() -- 220
			fe.menus:resetInput() -- 221
			fe.screen = "title" -- 222
			if input ~= nil then -- 223
				input:clearTransient(true) -- 223
			end -- 223
			return -- 224
		end -- 224
		if fe.roguelikeUi:isLedgerOpen() then -- 226
			fe.roguelikeUi:closeLedger() -- 227
			return -- 228
		end -- 228
		if play.paused then -- 230
			fe.menus:triggerBack() -- 231
			return -- 232
		end -- 232
		if play.craftBench.active then -- 234
			play:closeCraftBench() -- 235
			return -- 236
		end -- 236
		play.paused = true -- 238
		play:cancelBottleAim(input) -- 239
		saveCurrentSession() -- 240
		fe.menus:openPause() -- 241
		if input ~= nil then -- 242
			input:clearTransient(true) -- 242
		end -- 242
	end -- 242
end -- 191
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 251
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 253
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 254
		quitGame() -- 255
		return -- 256
	end -- 256
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 259
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 260
		fe.screen = "play" -- 261
	end -- 261
	if fe.screen == "splash" then -- 263
		fe.menus:resetSplash() -- 264
		fe.screen = "title" -- 265
		fe.menus:focusQuit("title") -- 266
		fe:showToast( -- 267
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 267
			2.6 -- 267
		) -- 267
		return -- 268
	end -- 268
	if fe.screen == "play" and play ~= nil then -- 270
		if fe.roguelikeUi:isLedgerOpen() then -- 271
			fe.roguelikeUi:closeLedger() -- 272
		end -- 272
		if not play.paused then -- 274
			if play.craftBench.active then -- 275
				play:closeCraftBench() -- 276
			end -- 276
			play.paused = true -- 278
			play:cancelBottleAim(input) -- 279
			local saved = saveCurrentSession() -- 280
			fe.menus:openPause() -- 281
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 282
			if input ~= nil then -- 283
				input:clearTransient(true) -- 283
			end -- 283
			syncPowerMode() -- 284
			fe:showToast( -- 285
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 285
				3 -- 285
			) -- 285
			return -- 286
		end -- 286
		fe.menus:focusQuit("play") -- 288
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 289
		fe:showToast( -- 290
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 290
			2.6 -- 290
		) -- 290
		return -- 291
	end -- 291
	if fe.screen == "title" then -- 293
		fe.menus:focusQuit("title") -- 294
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 295
		fe:showToast( -- 296
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 296
			2.6 -- 296
		) -- 296
		return -- 297
	end -- 297
	fe.screen = "title" -- 299
	fe.menus:focusQuit("title") -- 300
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 301
	fe:showToast( -- 302
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 302
		2.6 -- 302
	) -- 302
end -- 251
function ____exports.start(parent, _initialMode, startScreen) -- 615
	if _initialMode == nil then -- 615
		_initialMode = 1 -- 615
	end -- 615
	if startScreen == nil then -- 615
		startScreen = "title" -- 615
	end -- 615
	root = parent -- 616
	local loaded = loadSave() -- 620
	profile = loaded.state -- 621
	profileStatus = loaded.status -- 622
	profileDetail = loaded.detail -- 623
	fe = __TS__New(WatchFrontend, parent) -- 624
	fe.screen = startScreen -- 625
	if startScreen == "splash" then -- 626
		fe.menus:resetSplash() -- 627
	end -- 627
	fe.menus:setArchiveState(profile) -- 629
	fe.menus:refreshSaveSlots() -- 630
	fe:setVisible(true) -- 631
	input = __TS__New(Input) -- 633
	fe.audio:applyUserVolumes(input.settings) -- 634
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 635
	if input.settings.muted then -- 636
		fe.audio:setAllMuted(true) -- 637
	end -- 637
	fe.menus.onToggleFullscreen = function() -- 639
		toggleFullscreen() -- 640
	end -- 639
	fe.menus.onViewportSettingsChanged = function() -- 642
		applySize() -- 643
	end -- 642
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 646
		do -- 646
			pcall(function() -- 646
				if input.settings.fullscreen then -- 648
					if not App.fullScreen then -- 649
						App.fullScreen = true -- 650
					end -- 650
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 652
					local curSize = App.winSize -- 653
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 654
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 656
					end -- 656
				end -- 656
			end) -- 656
		end -- 656
	end -- 656
	windowFocused = true -- 663
	lastAppliedIdle = nil -- 664
	startupNoticeShown = false -- 665
	syncPowerMode() -- 666
	input:attach( -- 667
		parent, -- 667
		{ -- 667
			onFirstUserGesture = function() -- 668
				onFirstUserGesture() -- 669
			end, -- 668
			onToggleFullscreen = function() -- 671
				toggleFullscreen() -- 672
			end, -- 671
			onKeyDownEvent = function(____, key) -- 674
				if input == nil then -- 675
					return -- 676
				end -- 676
				local kbmActive = input:isKbmMode() -- 678
				local modeLocked = input:isModeLocked() -- 679
				local allowKbmGameplay = kbmActive or not modeLocked -- 680
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 681
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 682
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 684
					if not allowKbmGameplay then -- 685
						return -- 687
					end -- 687
					if key == "1" or key == "2" or key == "3" then -- 689
						input:requestPickRoom(__TS__Number(key)) -- 690
						return -- 691
					end -- 691
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 693
						play:toggleArtifactWeapon() -- 694
						return -- 695
					end -- 695
				end -- 695
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 698
					if allowKbmGameplay then -- 699
						fe.menus:onKeyEvent(key) -- 700
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 701
						fe.menus:onKeyEvent(key) -- 705
					end -- 705
				end -- 705
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 708
					if key == "E" then -- 709
						input.interact.pressed = true -- 710
					elseif key == "Space" then -- 711
						input.jump.pressed = true -- 712
					elseif key == "Escape" then -- 713
						input.pause.pressed = true -- 714
					end -- 714
				end -- 714
			end -- 674
		} -- 674
	) -- 674
	parent:gslot( -- 721
		"AppChange", -- 721
		function(settingName) -- 721
			if settingName == "Size" then -- 722
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 723
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 724
				if curW > 0 and curH > 0 then -- 725
					viewW = curW -- 726
					viewH = curH -- 727
					applySize() -- 728
				end -- 728
				if input ~= nil and isDesktopNative() then -- 730
					pendingWinSizeSaveTimer = 0.45 -- 731
				end -- 731
				return -- 733
			end -- 733
			if input == nil or not isDesktopNative() then -- 735
				return -- 736
			end -- 736
			if settingName == "FullScreen" then -- 738
				do -- 738
					pcall(function() -- 738
						input.settings.fullscreen = App.fullScreen -- 740
						saveControlSettings(input.settings) -- 741
					end) -- 741
				end -- 741
			end -- 741
		end -- 721
	) -- 721
	parent:gslot( -- 749
		"AppEvent", -- 749
		function(eventType, payload) -- 749
			if eventType == "BackButton" then -- 750
				handleBackButton() -- 751
				return -- 752
			end -- 752
			if eventType == "LowMemory" then -- 754
				trimUnusedCache() -- 755
				return -- 756
			end -- 756
			if eventType == "WindowClose" then -- 758
				handleWindowClose(type(payload) == "number" and payload or nil) -- 759
				return -- 760
			end -- 760
			if eventType == "Quit" or eventType == "Shutdown" then -- 762
				flushProfile() -- 763
				saveCurrentSession() -- 764
				if input ~= nil then -- 765
					input:clearTransient(false) -- 765
				end -- 765
				return -- 766
			end -- 766
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 768
				windowFocused = false -- 769
				if play ~= nil and play.craftBench.active then -- 770
					play:closeCraftBench() -- 771
				end -- 771
				flushProfile() -- 773
				saveCurrentSession() -- 774
				if input ~= nil then -- 775
					input:clearTransient(true) -- 775
				end -- 775
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 776
					play.paused = true -- 777
					play:cancelBottleAim(input) -- 778
					fe.menus:openPause() -- 779
				end -- 779
				if fe ~= nil then -- 781
					fe.audio:setAppSuspended(true) -- 782
				end -- 782
				syncPowerMode() -- 784
				return -- 785
			end -- 785
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 787
				windowFocused = true -- 788
				if fe ~= nil then -- 789
					fe.audio:setAppSuspended(false) -- 790
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 791
					fe.audio:setPaused(paused) -- 792
				end -- 792
				syncPowerMode() -- 794
				if isMobilePlatform() then -- 795
					safeProbeTimer = 0 -- 796
					refreshViewportIfSafeChanged() -- 797
				end -- 797
			end -- 797
		end -- 749
	) -- 749
	viewW = View.size.width -- 802
	viewH = View.size.height -- 803
	applySize() -- 804
	local reg = _G.package.loaded -- 807
	reg["watch.input"] = input -- 808
	reg["watch.touch"] = input:getTouchRouter() -- 809
	reg["watch.gamepad"] = input:getGamepadRouter() -- 810
	reg["watch.fe"] = { -- 811
		setScreen = function(sc) -- 812
			if fe == nil then -- 813
				return -- 814
			end -- 814
			clock:reset() -- 816
			fe.screen = sc -- 817
			if sc == "splash" then -- 818
				fe.menus:resetSplash() -- 819
			elseif sc == "chapters" then -- 820
				fe.menus:setArchiveState(profile) -- 821
				fe.menus:openChapters() -- 822
			elseif sc == "epilogue" then -- 823
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 824
			elseif sc == "history" then -- 828
				fe.menus:openHistory(false) -- 829
			else -- 829
				fe.menus:resetInput() -- 831
			end -- 831
			if sc == "play" then -- 833
				ensurePlay() -- 834
			end -- 834
		end, -- 812
		jumpRoom = function(keyOrIdx) -- 837
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 838
			if idx >= 0 and idx < #ROOMS then -- 839
				enterPlayRoom(idx, "debug") -- 840
			end -- 840
		end, -- 837
		getPlay = function() return play end, -- 843
		getFrontend = function() return fe end, -- 844
		startStory = function(seed) -- 846
			enterPlayRoom( -- 847
				officialStartIndex(), -- 847
				"official", -- 847
				true, -- 847
				seed -- 847
			) -- 847
			return play -- 848
		end, -- 846
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 851
			enterPlayRoom( -- 852
				idx, -- 852
				"chapter", -- 852
				false, -- 852
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 852
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 853
				gatePreset -- 853
			) -- 853
			return play -- 854
		end, -- 851
		startTutorial = function() return startTutorialStage() end, -- 857
		getStoryRun = function() return storyRun end, -- 858
		getProfilePending = function() return profilePending() end, -- 859
		flushProfileNow = function() return flushProfile() end, -- 860
		getProfile = function() return profile end, -- 862
		getProfileStatus = function() return profileStatus end, -- 863
		getProfileDetail = function() return profileDetail end, -- 864
		useTestSave = function(name) -- 865
			setSaveFile(name) -- 866
			setSessionFile(name == "" and "" or name .. ".session") -- 867
			clearProfilePending() -- 868
			local loaded = loadSave() -- 869
			profile = loaded.state -- 870
			profileStatus = loaded.status -- 871
			profileDetail = loaded.detail -- 872
			if fe ~= nil then -- 873
				fe.menus:setArchiveState(profile) -- 873
			end -- 873
			if fe ~= nil then -- 874
				fe.menus:refreshSaveSlots() -- 874
			end -- 874
		end, -- 865
		useTestSession = function(name) -- 876
			setSessionFile(name) -- 877
			if fe ~= nil then -- 878
				fe.menus:refreshSaveSlots() -- 878
			end -- 878
		end, -- 876
		getSessionFile = getSessionFile, -- 880
		hasSessionSave = hasSessionSave, -- 881
		saveSessionNow = function() return saveCurrentSession() end, -- 882
		clearSessionNow = function() -- 883
			local ok = clearSession() -- 884
			if fe ~= nil then -- 885
				fe.menus:refreshSaveSlots() -- 885
			end -- 885
			return ok -- 886
		end, -- 883
		continueStory = function() return continueOfficialStory() end, -- 888
		listSaveSlots = function() return listSaveSlots() end, -- 889
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 890
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 891
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 892
		canSaveSession = function() return canSaveSession() end, -- 893
		saveNow = function() return saveSave(profile) end, -- 894
		getSaveFile = getSaveFile, -- 895
		isRelease = function() return isReleaseBuild() end, -- 896
		getReleaseVersion = function() -- 897
			local ____opt_61 = getReleaseConfig() -- 897
			return ____opt_61 and ____opt_61.version or "dev" -- 897
		end, -- 897
		toggleFullscreen = function() return toggleFullscreen() end, -- 898
		quitGame = function() return quitGame() end, -- 899
		handleBackButton = function() return handleBackButton() end, -- 900
		getViewport = function() return stageVp end, -- 901
		getTargetId = function() return getActiveTarget().id end, -- 902
		getTouchController = function() return input and input:getTouchControls() end, -- 903
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 904
		getGamepad = function() return input and input:getGamepadRouter() end, -- 905
		setGamepadSim = function(state) -- 906
			if input ~= nil then -- 907
				input:setGamepadSim(state) -- 907
			end -- 907
		end, -- 906
		injectTouch = function(phase, id, x, y, fromMouse) -- 909
			if input ~= nil then -- 910
				input:injectTouch( -- 910
					phase, -- 910
					id, -- 910
					x, -- 910
					y, -- 910
					fromMouse -- 910
				) -- 910
			end -- 910
		end, -- 909
		injectMouseEvent = function(phase, x, y, button) -- 912
			if input ~= nil then -- 913
				input:injectMouseEvent(phase, x, y, button) -- 913
			end -- 913
		end, -- 912
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 915
		setInputMode = function(m) -- 916
			if input ~= nil then -- 917
				input:setInputMode(m) -- 917
			end -- 917
		end, -- 916
		setModePref = function(pref) -- 919
			if input ~= nil then -- 920
				input:setModePref(pref) -- 920
			end -- 920
		end, -- 919
		applyViewportForTest = function(w, h) -- 922
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 923
				testViewportOverride = {w = w, h = h} -- 924
				viewW = w -- 925
				viewH = h -- 926
			else -- 926
				testViewportOverride = nil -- 928
				viewW = View.size.width -- 929
				viewH = View.size.height -- 930
			end -- 930
			applySize() -- 932
			return stageVp -- 933
		end, -- 922
		getToast = function() return fe and fe:getToastText() or "" end -- 935
	} -- 935
	if startScreen == "play" then -- 938
		ensurePlay() -- 939
	end -- 939
	parent:schedule(function(frameDt) -- 942
		tick(frameDt) -- 943
		return false -- 944
	end) -- 942
end -- 615
return ____exports -- 615
