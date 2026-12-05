-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, clearAllSaveData, exportSessionWithMeta, sessionMilestoneSignature, refreshSaveHealth, noteSaveAttempt, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, isScriptedPhaseLocked, resetGateHpBeforeRetry, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, startTutorialStage, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, profileDetail, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastKbmActivitySeq, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown, lastSafeSig, safeProbeTimer, saveStorageReadonly, saveFailedOnce, profileBackup -- 1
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
local probeSaveStorage = ____save.probeSaveStorage -- 28
local clearAllSaves = ____save.clearAllSaves -- 28
local ensureSaveLayout = ____save.ensureSaveLayout -- 28
local findMostRecentSlot = ____save.findMostRecentSlot -- 28
function safeSigOf(s) -- 75
	return (((((tostring(s.left) .. ",") .. tostring(s.right)) .. ",") .. tostring(s.top)) .. ",") .. tostring(s.bottom) -- 76
end -- 76
function trimUnusedCache() -- 79
	do -- 79
		pcall(function() -- 79
			Cache:removeUnused() -- 81
		end) -- 81
	end -- 81
	if fe ~= nil then -- 81
		fe.audio:prewarmUiAudio() -- 85
	end -- 85
end -- 85
function refreshViewportIfSafeChanged() -- 88
	if root == nil or viewW <= 0 or viewH <= 0 then -- 88
		return -- 90
	end -- 90
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 92
	local sig = safeSigOf(probe.safe) -- 93
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 93
		applySize() -- 101
	end -- 101
end -- 101
function randomRunSeed() -- 105
	return math.max( -- 106
		1, -- 106
		math.floor(math.abs(App.rand)) % 2147483646 -- 106
	) -- 106
end -- 106
function syncPowerMode() -- 134
	if not isDesktopNative() then -- 134
		return -- 136
	end -- 136
	local wantIdle = not windowFocused -- 139
	if lastAppliedIdle == wantIdle then -- 139
		return -- 141
	end -- 141
	lastAppliedIdle = wantIdle -- 143
	do -- 143
		pcall(function() -- 143
			App.idled = wantIdle -- 145
		end) -- 145
	end -- 145
end -- 145
function onFirstUserGesture() -- 151
	if audioUnlocked or fe == nil then -- 151
		return -- 153
	end -- 153
	audioUnlocked = true -- 155
	fe.audio:unlockAndResyncAfterGesture() -- 156
end -- 156
function toggleFullscreen() -- 159
	if not canToggleFullscreen() then -- 159
		return false -- 161
	end -- 161
	do -- 161
		local function ____catch() -- 161
			return true, false -- 172
		end -- 172
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 172
			local next = not App.fullScreen -- 164
			App.fullScreen = next -- 165
			if input ~= nil then -- 165
				input.settings.fullscreen = next -- 167
				saveControlSettings(input.settings) -- 168
			end -- 168
			return true, next -- 170
		end) -- 170
		if not ____try then -- 170
			____hasReturned, ____returnValue = ____catch() -- 170
		end -- 170
		if ____hasReturned then -- 170
			return ____returnValue -- 163
		end -- 163
	end -- 163
end -- 163
function slotDisplayName(slot) -- 176
	if slot == "auto" then -- 176
		return "自动存档" -- 177
	end -- 177
	if slot == 1 then -- 177
		return "档案一" -- 178
	end -- 178
	if slot == 2 then -- 178
		return "档案二" -- 179
	end -- 179
	return "档案三" -- 180
end -- 180
function quitGame(saveBeforeQuit) -- 183
	if saveBeforeQuit == nil then -- 183
		saveBeforeQuit = true -- 183
	end -- 183
	flushProfile() -- 184
	if saveBeforeQuit then -- 184
		saveCurrentSession() -- 185
	end -- 185
	if input ~= nil and isDesktopNative() then -- 185
		do -- 185
			pcall(function() -- 185
				input.settings.fullscreen = App.fullScreen -- 188
				if not App.fullScreen then -- 188
					local ws = App.winSize -- 190
					if ws.width >= 640 and ws.height >= 360 then -- 190
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 192
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 193
					end -- 193
				end -- 193
				saveControlSettings(input.settings) -- 196
			end) -- 196
		end -- 196
	end -- 196
	if input ~= nil then -- 196
		input:clearTransient(false) -- 201
	end -- 201
	if fe ~= nil then -- 201
		fe.audio:stopRoomTransient() -- 203
	end -- 203
	if not canQuitApp() then -- 203
		current = 0 -- 207
		play = nil -- 208
		clock:reset() -- 209
		if fe ~= nil then -- 209
			fe.audio:stopRoomTransient() -- 211
			fe.screen = "title" -- 212
			fe.menus:resetInput() -- 213
		end -- 213
		return -- 215
	end -- 215
	App:shutdown() -- 217
end -- 217
function canSaveSession() -- 334
	if fe == nil or play == nil or storyRun == nil then -- 334
		return false -- 336
	end -- 336
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 338
	if fe.screen ~= "play" and not pausedChapters then -- 338
		return false -- 340
	end -- 340
	if storyRun.source ~= "official" or play.run.source ~= "official" or play.run.finished then -- 340
		return false -- 343
	end -- 343
	if play.room.key == "tutorial" or play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 343
		return false -- 346
	end -- 346
	return true -- 348
end -- 348
function clearSessionForRestart(profileSaved) -- 352
	if profileSaved == nil then -- 352
		profileSaved = flushProfile() -- 352
	end -- 352
	if not profileSaved then -- 352
		if fe ~= nil then -- 352
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 354
		end -- 354
		return false -- 355
	end -- 355
	if not clearSession() then -- 355
		if fe ~= nil then -- 355
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 358
		end -- 358
		return false -- 359
	end -- 359
	if fe ~= nil then -- 359
		fe.menus:refreshSaveSlots() -- 361
	end -- 361
	return true -- 362
end -- 362
function clearAllSaveData() -- 369
	clearProfilePending() -- 370
	local ok = clearAllSaves() -- 371
	if not ok then -- 371
		if fe ~= nil then -- 371
			fe:showToast("清除存档失败，请检查目录写权限后重试", 2.8) -- 373
		end -- 373
		return false -- 374
	end -- 374
	profile = emptySave() -- 376
	profileStatus = "missing" -- 377
	profileDetail = "" -- 378
	profileBackup = "" -- 379
	storyRun = nil -- 380
	play = nil -- 381
	current = 0 -- 382
	runPlaySeconds = 0 -- 383
	autosaveTimer = 0 -- 384
	autosaveRetryAt = 0 -- 385
	autosaveCooldown = 0 -- 386
	lastAutosaveSig = "" -- 387
	finishedAutosaveRetryAt = 0 -- 388
	if fe ~= nil then -- 388
		fe.menus:setArchiveState(profile) -- 390
		fe.menus:refreshSaveSlots() -- 391
		fe.menus:resetInput() -- 392
		fe.screen = "title" -- 393
		fe.audio:stopRoomTransient() -- 394
	end -- 394
	if input ~= nil then -- 394
		input:clearTransient(true) -- 396
	end -- 396
	trimUnusedCache() -- 397
	if fe ~= nil then -- 397
		fe:showToast("已清除全部存档（备份保留在 backups）", 3.2) -- 398
	end -- 398
	return true -- 399
end -- 399
function exportSessionWithMeta() -- 402
	if play == nil then -- 402
		return nil -- 404
	end -- 404
	local snap = play:exportSession() -- 406
	snap.savedAt = nowUnixSeconds() -- 407
	snap.playSeconds = math.max( -- 408
		0, -- 408
		math.floor(runPlaySeconds) -- 408
	) -- 408
	return snap -- 409
end -- 409
function sessionMilestoneSignature(p) -- 412
	local inv = p.run.inventory -- 413
	local takenCount = 0 -- 414
	for k in pairs(p.run.taken) do -- 415
		if p.run.taken[k] == true then -- 415
			takenCount = takenCount + 1 -- 416
		end -- 416
	end -- 416
	local segCount = 0 -- 418
	for k in pairs(p.run.story.segments) do -- 419
		if p.run.story.segments[k] == true then -- 419
			segCount = segCount + 1 -- 420
		end -- 420
	end -- 420
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 422
end -- 422
function refreshSaveHealth() -- 436
	if fe == nil then -- 436
		return -- 438
	end -- 438
	local warning = saveStorageReadonly and "存档只读：当前无法写入进度，请检查磁盘空间或目录权限" or (saveFailedOnce and "自动存档失败，正在重试…" or "") -- 440
	fe:setSaveWarning(warning) -- 443
end -- 443
function noteSaveAttempt(ok) -- 447
	if ok then -- 447
		if saveFailedOnce then -- 447
			saveFailedOnce = false -- 450
			if fe ~= nil then -- 450
				fe:showToast("存档已恢复", 2.2) -- 451
			end -- 451
		end -- 451
	elseif not saveStorageReadonly then -- 451
		saveFailedOnce = true -- 454
	end -- 454
	refreshSaveHealth() -- 456
end -- 456
function saveCurrentSession() -- 459
	if not canSaveSession() or play == nil then -- 459
		return false -- 461
	end -- 461
	local snap = exportSessionWithMeta() -- 463
	if snap == nil then -- 463
		return false -- 465
	end -- 465
	local ok = saveSession(snap) -- 467
	noteSaveAttempt(ok) -- 468
	play.sessionDirty = not ok -- 469
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 470
	if ok then -- 470
		autosaveTimer = 0 -- 472
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 473
		lastAutosaveSig = sessionMilestoneSignature(play) -- 474
	end -- 474
	if fe ~= nil then -- 474
		fe.menus:refreshSaveSlots() -- 476
	end -- 476
	return ok -- 477
end -- 477
function saveToManualSlot(slot) -- 480
	if not canSaveSession() or play == nil then -- 480
		if fe ~= nil then -- 480
			fe:showToast("当前段落无法手动存档", 2) -- 482
		end -- 482
		return false -- 483
	end -- 483
	local snap = exportSessionWithMeta() -- 485
	if snap == nil then -- 485
		return false -- 487
	end -- 487
	local ok = saveSlot(slot, snap) -- 489
	noteSaveAttempt(ok) -- 490
	if fe ~= nil then -- 490
		fe.menus:refreshSaveSlots() -- 491
	end -- 491
	if ok then -- 491
		if fe ~= nil then -- 491
			fe:showToast( -- 493
				"已保存至" .. slotDisplayName(slot), -- 493
				2 -- 493
			) -- 493
		end -- 493
	else -- 493
		if fe ~= nil then -- 493
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 495
		end -- 495
	end -- 495
	return ok -- 497
end -- 497
function deleteSaveSlotById(slot) -- 500
	local ok = deleteSlot(slot) -- 501
	if fe ~= nil then -- 501
		fe.menus:refreshSaveSlots() -- 502
	end -- 502
	if fe ~= nil then -- 502
		fe:showToast( -- 503
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 503
			2 -- 503
		) -- 503
	end -- 503
	return ok -- 504
end -- 504
function isScriptedPhaseLocked(roomKey, phase) -- 507
	if roomKey == "prologue" or roomKey == "city_night" then -- 507
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" then -- 507
			return true -- 511
		end -- 511
	end -- 511
	if roomKey == "gate" or roomKey == "city_night" then -- 511
		if phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" then -- 511
			return true -- 517
		end -- 517
	end -- 517
	if roomKey == "tower" then -- 517
		return phase == "tower-given" -- 521
	end -- 521
	return false -- 523
end -- 523
function resetGateHpBeforeRetry(p) -- 526
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then -- 526
		local previewHp = p:getGatePreviewHp() -- 529
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp -- 530
	end -- 530
end -- 530
function continueOfficialStory() -- 534
	local slot = findMostRecentSlot() -- 535
	if slot == nil then -- 535
		return nil -- 537
	end -- 537
	return loadOfficialSlot(slot) -- 539
end -- 539
function loadOfficialSlot(slot) -- 542
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 542
		play:confirmEscortRestart() -- 545
		applyRoomTransition(play) -- 546
		if fe ~= nil then -- 546
			fe.screen = "play" -- 547
		end -- 547
		return play -- 548
	end -- 548
	local res = loadSlot(slot) -- 550
	if res.status ~= "ok" or res.state == nil then -- 550
		if fe ~= nil then -- 550
			fe.menus:refreshSaveSlots() -- 552
		end -- 552
		return nil -- 553
	end -- 553
	local s = res.state -- 555
	local idx = roomIndexByKey(s.roomKey) -- 556
	if idx < 0 then -- 556
		return nil -- 558
	end -- 558
	autosaveRetryAt = 0 -- 560
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 561
	autosaveTimer = 0 -- 562
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 563
	lastAutosaveSig = "" -- 564
	storyRun = createRun(s.seed, "official", profile) -- 565
	storyRun.checkpoint = s.checkpoint -- 566
	storyRun.story.route = s.route -- 567
	storyRun.story.hp = s.hp -- 568
	storyRun.story.maxHp = s.maxHp -- 569
	storyRun.story.hpAtGate = s.hpAtGate -- 570
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 571
	storyRun.story.settled = s.settled -- 572
	storyRun.story.phase = s.phase -- 573
	storyRun.story.countTick = s.countTick -- 574
	storyRun.story.phaseTick = s.phaseTick -- 575
	storyRun.story.handTicks = s.handTicks -- 576
	storyRun.story.handDone = s.handDone -- 577
	storyRun.story.lineSaid = s.lineSaid -- 578
	storyRun.story.tied = s.tied -- 579
	storyRun.story.carry = s.carry -- 580
	storyRun.story.escortDone = s.escortDone -- 581
	storyRun.story.craftedWeapon = s.craftedWeapon -- 582
	storyRun.story.equippedWeapon = s.equippedWeapon -- 583
	storyRun.inventory.wood = s.wood -- 584
	storyRun.inventory.bell = s.bell -- 585
	storyRun.inventory.scrap = s.scrap -- 586
	storyRun.inventory.wedge = s.wedge -- 587
	storyRun.inventory.ammo = s.ammo -- 588
	storyRun.inventory.shield = s.shield -- 589
	storyRun.inventory.pass = s.pass -- 590
	storyRun.inventory.quickbelt = s.quickbelt -- 591
	local k = 0 -- 592
	do -- 592
		k = 0 -- 593
		while k < #s.taken do -- 593
			storyRun.taken[s.taken[k + 1]] = true -- 594
			k = k + 1 -- 593
		end -- 593
	end -- 593
	do -- 593
		k = 0 -- 596
		while k < #s.segments do -- 596
			storyRun.story.segments[s.segments[k + 1]] = true -- 597
			k = k + 1 -- 596
		end -- 596
	end -- 596
	if s.campaignRoute ~= nil then -- 596
		storyRun.route = s.campaignRoute -- 600
	end -- 600
	if s.joined ~= nil then -- 600
		storyRun.joined = s.joined -- 603
	end -- 603
	if s.c1Latch ~= nil then -- 603
		storyRun.c1Latch = s.c1Latch -- 606
	end -- 606
	if s.c2Latch ~= nil then -- 606
		storyRun.c2Latch = s.c2Latch -- 609
	end -- 609
	if s.props ~= nil then -- 609
		do -- 609
			k = 0 -- 612
			while k < #s.props do -- 612
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 613
				local pid = parts[1] -- 614
				if pid ~= nil and pid ~= "" then -- 614
					local ____storyRun_props_50 = storyRun.props -- 616
					local ____temp_46 -- 617
					if parts[2] == nil then -- 617
						____temp_46 = true -- 617
					else -- 617
						____temp_46 = parts[2] == "1" -- 617
					end -- 617
					local ____temp_48 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 618
					local ____temp_49 = parts[4] == "1" -- 619
					local ____temp_47 -- 620
					if parts[5] == "1" then -- 620
						____temp_47 = true -- 620
					else -- 620
						____temp_47 = nil -- 620
					end -- 620
					____storyRun_props_50[pid] = {broken = ____temp_46, hp = ____temp_48, wedge = ____temp_49, revealed = ____temp_47} -- 616
				end -- 616
				k = k + 1 -- 612
			end -- 612
		end -- 612
	end -- 612
	local stTalents = createStoryTalents(s.seed) -- 625
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 625
		stTalents.randomState = s.talentSeed -- 627
	end -- 627
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 627
		stTalents.attempt = s.escortAttempt -- 630
	end -- 630
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 630
		stTalents.variant = s.escortVariant -- 633
	end -- 633
	stTalents.deferred = s.talentDeferred == true -- 635
	stTalents.room = s.talentRoom or "" -- 636
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 636
		do -- 636
			k = 0 -- 638
			while k < #s.talentRanks do -- 638
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 639
				local ____temp_51 -- 640
				if parts[1] ~= nil then -- 640
					____temp_51 = normalizeLegacyTalent(parts[1]) -- 640
				else -- 640
					____temp_51 = nil -- 640
				end -- 640
				local norm = ____temp_51 -- 640
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 641
				if norm ~= nil and rk > 0 then -- 641
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 643
				end -- 643
				k = k + 1 -- 638
			end -- 638
		end -- 638
	else -- 638
		stTalents.ranks.vitality = s.talentVitality or 0 -- 648
		stTalents.ranks.focus = s.talentReload or 0 -- 649
		stTalents.ranks.guard = s.talentGuard or 0 -- 650
		stTalents.ranks.salvage = s.talentCraft or 0 -- 651
	end -- 651
	if s.talentOffers ~= nil then -- 651
		do -- 651
			k = 0 -- 654
			while k < #s.talentOffers do -- 654
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 655
				if norm ~= nil then -- 655
					local ____stTalents_offers_52 = stTalents.offers -- 655
					____stTalents_offers_52[#____stTalents_offers_52 + 1] = norm -- 657
				end -- 657
				k = k + 1 -- 654
			end -- 654
		end -- 654
	end -- 654
	storyRun.story.talents = stTalents -- 661
	current = idx -- 662
	clock:reset() -- 663
	if fe ~= nil then -- 663
		fe.screen = "play" -- 665
	end -- 665
	play = nil -- 667
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 668
	local cur = play -- 669
	if cur ~= nil then -- 669
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 669
			cur.cartAxle = s.cartAxle -- 672
			cur.cartDocked = s.cartDocked -- 673
		end -- 673
		if (cur.room.key == "prologue" or cur.room.key == "city_night") and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 673
			cur.phase = "prologue-wake" -- 682
		end -- 682
		if cur.room.key == "gate" or cur.room.key == "city_night" and (string.find(s.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 682
			cur:restoreGateSession(s) -- 685
		end -- 685
		if cur.room.key == "north_road" and s.playerX ~= nil then -- 685
			if s.playerX >= 760 then -- 685
				cur.northCarryDone = true -- 688
			end -- 688
			if s.playerX >= 2460 then -- 688
				cur.northBenchRestDone = true -- 689
			end -- 689
		end -- 689
		if cur.room.key == "village" then -- 689
			if s.hasBottle == true then -- 689
				cur.hasBottle = true -- 692
			end -- 692
			if s.villagePassed == true then -- 692
				cur.passed = true -- 693
			end -- 693
		end -- 693
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 693
			cur.carryOn = true -- 697
			storyRun.story.carry = true -- 698
		end -- 698
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase) -- 700
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then -- 700
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth) -- 702
		end -- 702
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not ((cur.room.key == "gate" or cur.room.key == "city_night") and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then -- 702
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth) -- 707
		end -- 707
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then -- 707
			cur:restoreBracedShield(s.bracedShieldHp) -- 710
		end -- 710
		cur:protectResumeNpcOverlap() -- 712
		cur.cam.x = cur.player.x -- 713
		cur.cam.y = cur.player.y + 46 -- 714
		if fe ~= nil then -- 714
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH) -- 715
		end -- 715
	end -- 715
	return play -- 717
end -- 717
function flushProfile() -- 1063
	local cur = play -- 1064
	local attempted = cur ~= nil and cur.archiveDirty or profilePending() -- 1065
	if cur ~= nil and cur.archiveDirty then -- 1065
		cur.archiveDirty = false -- 1067
		markProfilePending(profile) -- 1068
	end -- 1068
	local ok = flushSaveProfile() -- 1070
	if attempted then -- 1070
		noteSaveAttempt(ok) -- 1072
	end -- 1072
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 1074
	if not ok and cur ~= nil then -- 1074
		cur.archiveDirty = true -- 1076
	end -- 1076
	if fe ~= nil then -- 1076
		fe.menus:setArchiveState(profile) -- 1078
	end -- 1078
	return ok -- 1079
end -- 1079
function flushProfileOnFrame() -- 1082
	if profilePending() and appClock < profileRetryAt then -- 1082
		return false -- 1083
	end -- 1083
	return flushProfile() -- 1084
end -- 1084
function clearFinishedAutosave(p) -- 1087
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 1087
		return -- 1089
	end -- 1089
	if hasSessionSave() then -- 1089
		if not clearSession() then -- 1089
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 1092
			return -- 1093
		end -- 1093
		if fe ~= nil then -- 1093
			fe.menus:refreshSaveSlots() -- 1095
		end -- 1095
	end -- 1095
	finishedAutosaveRetryAt = nil -- 1097
end -- 1097
function officialStartIndex(resume) -- 1106
	if resume == nil then -- 1106
		resume = false -- 1106
	end -- 1106
	if resume then -- 1106
		local mp = profile.museumPhase -- 1108
		local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 1109
		if inMuseum then -- 1109
			return math.max( -- 1111
				0, -- 1111
				roomIndexByKey("museum") -- 1111
			) -- 1111
		end -- 1111
	end -- 1111
	local cn = roomIndexByKey("city_night") -- 1114
	return cn >= 0 and cn or 0 -- 1115
end -- 1115
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 1118
	if roomKey == "gate" or roomKey == "city_night" then -- 1118
		if gatePreset == "injured" then -- 1118
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 1128
		end -- 1128
		return -- 1130
	end -- 1130
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then -- 1130
		targetRun.joined = true -- 1133
		return -- 1134
	end -- 1134
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1134
		targetRun.story.route = "child" -- 1138
		targetRun.story.settled = true -- 1139
		targetRun.story.countTick = 1440 -- 1140
	elseif roomKey == "gatepath" or roomKey == "north_road" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 1140
		targetRun.story.route = "soldier" -- 1143
		targetRun.story.settled = true -- 1144
		targetRun.joined = true -- 1145
		targetRun.story.handDone = true -- 1146
		targetRun.story.tied = true -- 1147
		local ____targetRun_story_97 = targetRun.story -- 1148
		targetRun.story.maxHpAtGate = 3 -- 1148
		____targetRun_story_97.hpAtGate = 3 -- 1148
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1148
			targetRun.story.carry = true -- 1150
		end -- 1150
		if roomKey == "escort4" or roomKey == "escort5" then -- 1150
			targetRun.inventory.wood = 2 -- 1153
			targetRun.inventory.bell = 1 -- 1154
		end -- 1154
		if roomKey == "escort3" or roomKey == "north_road" then -- 1154
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1157
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1158
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1159
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1160
		end -- 1160
	end -- 1160
end -- 1118
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset, zoneIdx) -- 1165
	if source == nil then -- 1165
		source = "debug" -- 1167
	end -- 1167
	if fresh == nil then -- 1167
		fresh = false -- 1168
	end -- 1168
	current = idx -- 1174
	clock:reset() -- 1175
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1175
		fe.audio:setAppSuspended(false) -- 1178
		fe.audio:diagEvent("enter-room-resume:" .. tostring(ROOMS[idx + 1] ~= nil and ROOMS[idx + 1].key or idx)) -- 1179
	end -- 1179
	if fe ~= nil then -- 1179
		fe.screen = "play" -- 1182
	end -- 1182
	play = nil -- 1184
	if fresh or source == "chapter" or storyRun == nil then -- 1184
		storyRun = createRun( -- 1187
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1187
			source, -- 1187
			profile -- 1187
		) -- 1187
		if fresh or source == "official" then -- 1187
			autosaveRetryAt = 0 -- 1189
			autosaveCooldown = 0 -- 1190
			runPlaySeconds = 0 -- 1191
			autosaveTimer = 0 -- 1192
			lastAutosaveSig = "" -- 1193
		end -- 1193
		if source == "chapter" then -- 1193
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1196
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1197
		end -- 1197
	else -- 1197
		storyRun.source = source -- 1200
	end -- 1200
	ensurePlay() -- 1202
	local firstPlay = play -- 1204
	if firstPlay ~= nil then -- 1204
		local key = ROOMS[current + 1].key -- 1206
		if key == "city_night" and zoneIdx ~= nil and zoneIdx > 0 then -- 1206
			firstPlay:applyCityNightZone(zoneIdx) -- 1208
			if fe ~= nil then -- 1208
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1209
			end -- 1209
		elseif key == "north_road" and zoneIdx ~= nil then -- 1209
			firstPlay:applyNorthRoadZone(zoneIdx) -- 1211
			if fe ~= nil then -- 1211
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1212
			end -- 1212
		elseif (key == "prologue" or key == "city_night") and (fresh and source == "official" or source == "chapter") then -- 1212
			firstPlay.phase = "prologue-wake" -- 1215
		end -- 1215
	end -- 1215
	flushProfile() -- 1218
end -- 1218
function startTutorialStage() -- 1222
	clock:reset() -- 1223
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1223
		fe.audio:setAppSuspended(false) -- 1225
		fe.audio:diagEvent("enter-tutorial-resume") -- 1226
	end -- 1226
	if fe ~= nil then -- 1226
		fe.screen = "play" -- 1229
	end -- 1229
	local tutRun = createRun( -- 1231
		20261204, -- 1231
		"tutorial", -- 1231
		createArchive() -- 1231
	) -- 1231
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1232
	local reg = _G.package.loaded -- 1233
	reg["watch.play"] = play -- 1234
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1235
	if fe ~= nil then -- 1235
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1237
	end -- 1237
	return play -- 1239
end -- 1239
function applySize() -- 1242
	if root == nil then -- 1242
		return -- 1244
	end -- 1244
	root.size = Size(viewW, viewH) -- 1246
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1247
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1248
	lastSafeSig = safeSigOf(stageVp.safe) -- 1249
	if input ~= nil then -- 1249
		input:setStageViewport(stageVp) -- 1251
	end -- 1251
	if fe ~= nil then -- 1251
		fe:setStagePlacement(stageVp) -- 1254
	end -- 1254
end -- 1254
function syncFrameAdapters(frameDt) -- 1258
	if input == nil then -- 1258
		return -- 1260
	end -- 1260
	local target = input.target -- 1262
	if not target.supportsTouch and not target.supportsGamepad then -- 1262
		return -- 1264
	end -- 1264
	local p = play -- 1266
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1267
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1268
		p, -- 1270
		stageVp.stageW, -- 1270
		stageVp.stageH, -- 1270
		input:isTouchMode() -- 1270
	) or ({}) -- 1270
	local isFs = false -- 1273
	if target:canToggleFullscreen() then -- 1273
		do -- 1273
			local function ____catch() -- 1273
				isFs = false -- 1278
			end -- 1278
			local ____try = pcall(function() -- 1278
				isFs = App.fullScreen -- 1276
			end) -- 1276
			if not ____try then -- 1276
				____catch() -- 1276
			end -- 1276
		end -- 1276
	end -- 1276
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1281
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait -- 1283
	local hudPauseBox = isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1284
	local tutorialQuick = isPlayMode and fe ~= nil and p ~= nil and p.room.key == "tutorial" and p.tutorialGuide ~= nil and p.tutorialGuide.completed ~= true and not p.paused and fe:getTutorialQuickBoxes(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1290
	local ____temp_104 -- 1294
	if isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.reloadOpen and not p.craftBench.active and not p.talentModalActive and not p.escortFailed then -- 1294
		____temp_104 = fe:getJitTipCloseRect(stageVp.stageW, stageVp.stageH) -- 1296
	else -- 1296
		____temp_104 = nil -- 1297
	end -- 1297
	local jitTipClose = ____temp_104 -- 1294
	local ____input_136 = input -- 1298
	local ____input_syncFrame_137 = input.syncFrame -- 1298
	local ____stageVp_128 = stageVp -- 1299
	local ____temp_129 = fe ~= nil and fe.screen or "title" -- 1301
	local ____storyRun_130 = storyRun -- 1303
	local ____isPlayMode_107 -- 1304
	if isPlayMode then -- 1304
		____isPlayMode_107 = fe and fe.cam -- 1304
	else -- 1304
		____isPlayMode_107 = nil -- 1304
	end -- 1304
	local ____input_131 = input -- 1305
	local ____temp_108 -- 1306
	if fe ~= nil then -- 1306
		____temp_108 = fe.contract:isAssistHintsEnabled() -- 1306
	else -- 1306
		____temp_108 = true -- 1306
	end -- 1306
	local ____temp_109 -- 1307
	if fe ~= nil then -- 1307
		____temp_109 = fe.audio:isAllMuted() -- 1307
	else -- 1307
		____temp_109 = false -- 1307
	end -- 1307
	local ____isFs_132 = isFs -- 1308
	local ____storyTalentBoxes_133 = storyTalentBoxes -- 1309
	local ____temp_110 -- 1310
	if p and fe then -- 1310
		____temp_110 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1310
	else -- 1310
		____temp_110 = nil -- 1310
	end -- 1310
	local ____temp_134 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1311
	local ____temp_135 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1312
	local ____p_reloadOpen_119 -- 1313
	if p and p.reloadOpen then -- 1313
		____p_reloadOpen_119 = fe and fe:getReloadWheelLayout() -- 1313
	else -- 1313
		____p_reloadOpen_119 = nil -- 1313
	end -- 1313
	local ____p_craftBench_active_124 -- 1314
	if p and p.craftBench.active then -- 1314
		____p_craftBench_active_124 = fe and fe:getCraftBenchSelectedIndex() -- 1314
	else -- 1314
		____p_craftBench_active_124 = nil -- 1314
	end -- 1314
	local ____temp_127 = fe and fe.roguelikeUi:isLedgerOpen() -- 1315
	if ____temp_127 == nil then -- 1315
		____temp_127 = false -- 1315
	end -- 1315
	____input_syncFrame_137(____input_136, { -- 1298
		viewport = ____stageVp_128, -- 1299
		mode = 1, -- 1300
		screen = ____temp_129, -- 1301
		play = p, -- 1302
		run = ____storyRun_130, -- 1303
		cam = ____isPlayMode_107, -- 1304
		input = ____input_131, -- 1305
		assistHintsEnabled = ____temp_108, -- 1306
		isMuted = ____temp_109, -- 1307
		isFullscreen = ____isFs_132, -- 1308
		storyTalentBoxes = ____storyTalentBoxes_133, -- 1309
		escortDeathBoxes = ____temp_110, -- 1310
		ledgerBox = ____temp_134, -- 1311
		talentToggleBox = ____temp_135, -- 1312
		reloadWheelLayout = ____p_reloadOpen_119, -- 1313
		craftSelectedIdx = ____p_craftBench_active_124, -- 1314
		ledgerOpen = ____temp_127, -- 1315
		settingsOpen = settingsOpen, -- 1316
		hudPauseBox = hudPauseBox, -- 1317
		tutorialQuick = tutorialQuick, -- 1318
		jitTipClose = jitTipClose, -- 1319
		dt = frameDt -- 1320
	}) -- 1320
end -- 1320
function renderTouchOverlay() -- 1324
	if input ~= nil then -- 1324
		input:renderOverlay() -- 1325
	end -- 1325
end -- 1325
function tick(frameDt) -- 1328
	appClock = appClock + math.min( -- 1329
		0.05, -- 1329
		math.max(0, frameDt) -- 1329
	) -- 1329
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1330
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1331
	if w ~= viewW or h ~= viewH then -- 1331
		viewW = w -- 1333
		viewH = h -- 1334
		applySize() -- 1335
	elseif isMobilePlatform() then -- 1335
		safeProbeTimer = safeProbeTimer + math.min( -- 1338
			0.1, -- 1338
			math.max(0, frameDt) -- 1338
		) -- 1338
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1338
			safeProbeTimer = 0 -- 1340
			refreshViewportIfSafeChanged() -- 1341
		end -- 1341
	end -- 1341
	if input == nil then -- 1341
		return -- 1345
	end -- 1345
	local prevInputMode = input.inputMode -- 1347
	syncFrameAdapters(frameDt) -- 1348
	input:update(frameDt) -- 1349
	if input.inputMode ~= prevInputMode then -- 1349
		syncFrameAdapters(0) -- 1352
	end -- 1352
	if input.userInteracted then -- 1352
		onFirstUserGesture() -- 1356
	end -- 1356
	if input.kbmActivitySeq ~= lastKbmActivitySeq then -- 1356
		lastKbmActivitySeq = input.kbmActivitySeq -- 1361
		if not windowFocused then -- 1361
			windowFocused = true -- 1363
			syncPowerMode() -- 1364
		end -- 1364
	end -- 1364
	if fe ~= nil and windowFocused and fe.audio:isAppSuspended() then -- 1364
		fe.audio:setAppSuspended(false) -- 1370
		local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 1371
		fe.audio:setPaused(pausedNow) -- 1372
		fe.audio:diagEvent("watchdog-resume") -- 1373
	end -- 1373
	if pendingWinSizeSaveTimer > 0 then -- 1373
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1376
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1376
			do -- 1376
				pcall(function() -- 1376
					if not App.fullScreen then -- 1376
						local ws = App.winSize -- 1380
						if ws.width >= 640 and ws.height >= 360 then -- 1380
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1382
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1383
							saveControlSettings(input.settings) -- 1384
						end -- 1384
					end -- 1384
				end) -- 1384
			end -- 1384
		end -- 1384
	end -- 1384
	if input.muteTogglePressed and fe ~= nil then -- 1384
		input.muteTogglePressed = false -- 1393
		local muted = fe.audio:toggleAllMuted() -- 1394
		input.settings.muted = muted -- 1395
		saveControlSettings(input.settings) -- 1396
	end -- 1396
	if input.fullscreenTogglePressed then -- 1396
		input.fullscreenTogglePressed = false -- 1399
		toggleFullscreen() -- 1400
	end -- 1400
	syncPowerMode() -- 1402
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1402
		startupNoticeShown = true -- 1404
		local rel = getReleaseConfig() -- 1405
		if saveStorageReadonly then -- 1405
			fe:showToast("本机无法写入存档：进度不会保存，请检查磁盘空间或目录权限", 5) -- 1407
		elseif rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1407
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1409
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1409
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1411
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1411
			fe:showToast((((profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏") .. "（已隔离备份") .. (profileBackup ~= "" and "：" .. profileBackup or "")) .. "，可在存档页清除数据重开）", 5) -- 1413
		end -- 1413
	end -- 1413
	if input.artifactTogglePressed then -- 1413
		input.artifactTogglePressed = false -- 1421
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1421
			play:toggleArtifactWeapon() -- 1424
		end -- 1424
	end -- 1424
	if input.bottleCanceled and play ~= nil then -- 1424
		input.bottleCanceled = false -- 1428
		play:cancelBottleAim(input) -- 1429
	end -- 1429
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1429
		if fe:canPickStoryTalent(play) then -- 1429
			play:chooseTalent(input.pickRoom - 1) -- 1436
		end -- 1436
	end -- 1436
	input.pickRoom = 0 -- 1439
	tickFrontend(frameDt) -- 1440
	renderTouchOverlay() -- 1441
end -- 1441
function registerPlay() -- 1445
	local reg = _G.package.loaded -- 1446
	reg["watch.play"] = play -- 1447
	reg["watch.room"] = ROOMS[current + 1].key -- 1448
end -- 1448
function ensurePlay(resume) -- 1452
	if storyRun == nil then -- 1452
		storyRun = createRun(20261124, "debug", profile) -- 1456
	end -- 1456
	finishedAutosaveRetryAt = 0 -- 1458
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1459
	registerPlay() -- 1460
	clock:reset() -- 1461
	if fe ~= nil then -- 1461
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1463
	end -- 1463
end -- 1463
function applyRoomTransition(p) -- 1468
	if p.wantRoom == "" then -- 1468
		return false -- 1470
	end -- 1470
	local key = p.wantRoom -- 1472
	p.wantRoom = "" -- 1473
	local idx = roomIndexByKey(key) -- 1474
	if idx < 0 then -- 1474
		return false -- 1476
	end -- 1476
	local profileSaved = flushProfile() -- 1481
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1481
		p.restartStory = false -- 1483
		if fe ~= nil then -- 1483
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1485
			fe.screen = "epilogue" -- 1486
		end -- 1486
		if input ~= nil then -- 1486
			input:clearTransient(true) -- 1488
		end -- 1488
		return true -- 1489
	end -- 1489
	local leaving = p:drainEvents() -- 1491
	if p.restartStory then -- 1491
		local nextSource = storyRun and storyRun.source or "debug" -- 1493
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1494
		storyRun = createRun(nextSeed, nextSource, profile) -- 1495
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1495
		storyRun.story.hp = storyRun.story.maxHp -- 1498
	end -- 1498
	current = idx -- 1500
	trimUnusedCache() -- 1501
	ensurePlay() -- 1502
	local fresh = play -- 1503
	if fresh ~= nil then -- 1503
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then -- 1503
			fresh.phase = "prologue-wake" -- 1506
		end -- 1506
		fresh:adoptEvents(leaving) -- 1508
	end -- 1508
	if not p.restartStory then -- 1508
		saveCurrentSession() -- 1511
	end -- 1511
	clock:reset() -- 1513
	return true -- 1514
end -- 1514
function tickFrontend(frameDt) -- 1517
	if fe == nil or input == nil then -- 1517
		return -- 1519
	end -- 1519
	if fe.screen ~= "play" then -- 1519
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1524
		local ____profilePending_result_150 -- 1525
		if profilePending() then -- 1525
			____profilePending_result_150 = flushProfileOnFrame() -- 1525
		else -- 1525
			____profilePending_result_150 = retryCleanup -- 1525
		end -- 1525
		local resumeCleanup = ____profilePending_result_150 -- 1525
		if resumeCleanup and play ~= nil then -- 1525
			clearFinishedAutosave(play) -- 1527
		end -- 1527
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1529
		input:consumeEdges() -- 1530
		if act.type == "splashDone" then -- 1530
			fe.menus:resetInput() -- 1532
			fe.screen = "title" -- 1533
		elseif act.type == "continue" then -- 1533
			if continueOfficialStory() == nil then -- 1533
				fe:showToast("读取存档失败", 2.2) -- 1536
			end -- 1536
		elseif act.type == "start" or act.type == "replayStory" then -- 1536
			if clearSessionForRestart() then -- 1536
				enterPlayRoom( -- 1539
					officialStartIndex(), -- 1539
					"official", -- 1539
					true -- 1539
				) -- 1539
			end -- 1539
		elseif act.type == "startTutorial" then -- 1539
			startTutorialStage() -- 1541
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1541
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1541
				fe.menus:confirmUnsavedExit(act) -- 1544
			else -- 1544
				enterPlayRoom( -- 1546
					act.roomIndex, -- 1546
					"chapter", -- 1546
					false, -- 1546
					nil, -- 1546
					act.route, -- 1546
					act.gatePreset, -- 1546
					act.zoneIdx -- 1546
				) -- 1546
			end -- 1546
		elseif act.type == "openChapters" then -- 1546
			fe.menus:setArchiveState(profile) -- 1549
			fe.menus:refreshSaveSlots() -- 1550
			fe.menus:openChapters() -- 1551
			fe.screen = "chapters" -- 1552
		elseif act.type == "openControls" then -- 1552
			fe.menus:resetInput() -- 1554
			fe.screen = "controls" -- 1555
		elseif act.type == "openSaves" then -- 1555
			fe.menus:openSaves(false) -- 1557
			fe.screen = "saves" -- 1558
		elseif act.type == "openSettings" then -- 1558
			fe.menus:openSettings() -- 1560
			fe.screen = "settings" -- 1561
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1561
			if loadOfficialSlot(act.slot) ~= nil then -- 1561
				fe:showToast( -- 1564
					"已读取" .. slotDisplayName(act.slot), -- 1564
					2 -- 1564
				) -- 1564
			else -- 1564
				fe:showToast("读取存档失败", 2.2) -- 1566
			end -- 1566
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1566
			deleteSaveSlotById(act.slot) -- 1569
		elseif act.type == "clearAllSaves" then -- 1569
			clearAllSaveData() -- 1571
		elseif act.type == "openHistory" then -- 1571
			fe.menus:openHistory(true) -- 1573
			fe.screen = "history" -- 1574
		elseif act.type == "backEpilogue" then -- 1574
			fe.menus:resetInput() -- 1576
			fe.screen = "epilogue" -- 1577
		elseif act.type == "backTitle" then -- 1577
			fe.menus:resetInput() -- 1579
			fe.screen = "title" -- 1580
		elseif act.type == "backPause" then -- 1580
			fe.menus:resetInput() -- 1582
			fe.screen = "play" -- 1583
		elseif act.type == "quit" then -- 1583
			quitGame() -- 1585
		end -- 1585
		return -- 1587
	end -- 1587
	if play == nil then -- 1587
		ensurePlay() -- 1592
	end -- 1592
	if play == nil then -- 1592
		return -- 1595
	end -- 1595
	local p = play -- 1597
	p.aimX = input.mx -- 1599
	p.aimY = input.my -- 1600
	local zoneTap = input.touchZoneTap -- 1602
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1602
		input.touchZoneTap = "" -- 1603
	end -- 1603
	if not p.paused and zoneTap ~= "" then -- 1603
		if zoneTap == "tactical:use" then -- 1603
			p:useTacticalItem() -- 1608
			input.fire.pressed = false -- 1609
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1609
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1611
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1611
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1613
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1613
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1615
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1615
			fe.roguelikeUi:closeLedger() -- 1617
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 1618
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1618
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1620
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1620
			fe:confirmCraftBenchFromTouch(p) -- 1622
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1622
			local cIdx = __TS__ParseInt( -- 1624
				string.sub(zoneTap, 12), -- 1624
				10 -- 1624
			) -- 1624
			if cIdx >= 0 then -- 1624
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1626
			end -- 1626
		elseif zoneTap == "tutorial:reset" and p.room.key == "tutorial" then -- 1626
			local ____opt_153 = p.tutorialDirector -- 1626
			if ____opt_153 ~= nil then -- 1626
				____opt_153:resetStep(p) -- 1629
			end -- 1629
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1630
			input.fire.pressed = false -- 1631
		elseif zoneTap == "tutorial:skip" and p.room.key == "tutorial" then -- 1631
			local ____opt_155 = p.tutorialDirector -- 1631
			if ____opt_155 ~= nil then -- 1631
				____opt_155:skipStep(p) -- 1633
			end -- 1633
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1634
			input.fire.pressed = false -- 1635
		elseif zoneTap == "jit:dismiss" then -- 1635
			local jitKind = fe.jitTip.activeKind -- 1637
			if jitKind == "reload" and not input.settings.reloadTipSeen then -- 1637
				input.settings.reloadTipSeen = true -- 1639
				saveControlSettings(input.settings) -- 1640
			elseif jitKind == "craft" and not input.settings.craftTipSeen then -- 1640
				input.settings.craftTipSeen = true -- 1642
				saveControlSettings(input.settings) -- 1643
			end -- 1643
			fe.jitTip:dismiss() -- 1645
			input.fire.pressed = false -- 1646
		end -- 1646
	end -- 1646
	if not p.paused and p.escortFailed then -- 1646
		local deathAction = "" -- 1652
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1652
			deathAction = "retry" -- 1654
		elseif zoneTap == "escort:title" then -- 1654
			deathAction = "title" -- 1656
		else -- 1656
			if input.navLeft or input.navPrevTab then -- 1656
				fe.roguelikeUi.deathSelected = 0 -- 1659
			elseif input.navRight or input.navNextTab then -- 1659
				fe.roguelikeUi.deathSelected = 1 -- 1661
			end -- 1661
			if input.pause.pressed or input.navBack then -- 1661
				deathAction = "title" -- 1664
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1664
				deathAction = "retry" -- 1666
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1666
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1668
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1668
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1671
			end -- 1671
		end -- 1671
		if deathAction == "retry" then -- 1671
			input:consumeEdges() -- 1675
			p:confirmEscortRestart() -- 1676
			applyRoomTransition(p) -- 1677
			return -- 1678
		end -- 1678
		if deathAction == "title" then -- 1678
			input:consumeEdges() -- 1681
			fe.audio:stopRoomTransient() -- 1682
			fe.menus:resetInput() -- 1683
			fe.screen = "title" -- 1684
			input:clearTransient(true) -- 1685
			return -- 1686
		end -- 1686
		input.pause.pressed = false -- 1688
		input.retry.pressed = false -- 1689
		input.fire.pressed = false -- 1690
	end -- 1690
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1690
		clock:reset() -- 1694
		fe:renderPlay( -- 1695
			frameDt, -- 1695
			p, -- 1695
			input, -- 1695
			stageVp.stageW, -- 1695
			stageVp.stageH -- 1695
		) -- 1695
		input:consumeEdges() -- 1696
		return -- 1697
	end -- 1697
	local offers = p:getStoryTalentOffers() -- 1700
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1700
		if fe.hud.talentSelected >= #offers then -- 1700
			fe.hud.talentSelected = 0 -- 1703
		end -- 1703
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1703
			local idx = __TS__ParseInt( -- 1706
				string.sub(zoneTap, 8), -- 1706
				10 -- 1706
			) -- 1706
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1706
				fe.hud.talentSelected = idx -- 1708
				input.fire.pressed = false -- 1709
			end -- 1709
		else -- 1709
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1712
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1715
			if totalDelta ~= 0 then -- 1715
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1717
				input.talentDelta = 0 -- 1718
			end -- 1718
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1718
				p:chooseTalent(fe.hud.talentSelected) -- 1721
				input.talentConfirm = false -- 1722
				input.fire.pressed = false -- 1723
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1723
				input.fire.pressed = false -- 1726
			end -- 1726
		end -- 1726
	end -- 1726
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1726
		if input.navConfirm then -- 1726
			input.interact.pressed = true -- 1734
		end -- 1734
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1736
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1736
			local profileSaved = flushProfile() -- 1738
			if profileSaved then -- 1738
				clearFinishedAutosave(p) -- 1739
			end -- 1739
			fe.audio:stopRoomTransient() -- 1740
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1741
			fe.screen = "epilogue" -- 1745
			input:clearTransient(true) -- 1746
			input:consumeEdges() -- 1747
			return -- 1748
		end -- 1748
	end -- 1748
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1748
		p:closeCraftBench() -- 1753
		input:consumeEdges() -- 1754
		return -- 1755
	end -- 1755
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1755
		input.pause.pressed = true -- 1758
		input.fire.pressed = false -- 1759
		input.fire.held = false -- 1760
		input.uiPressed = false -- 1761
	end -- 1761
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1761
		p.paused = true -- 1764
		p:cancelBottleAim(input) -- 1765
		saveCurrentSession() -- 1766
		fe.menus:openPause() -- 1767
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 1768
		input:clearTransient(true) -- 1769
		input:consumeEdges() -- 1770
	end -- 1770
	if p.paused then -- 1770
		clock:reset() -- 1775
		local pauseAct = fe:renderPlay( -- 1776
			frameDt, -- 1776
			p, -- 1776
			input, -- 1776
			stageVp.stageW, -- 1776
			stageVp.stageH -- 1776
		) -- 1776
		input:consumeEdges() -- 1777
		if pauseAct.type == "resume" then -- 1777
			p.paused = false -- 1779
		elseif pauseAct.type == "tutorialResetStep" then -- 1779
			p.paused = false -- 1781
			local ____opt_157 = p.tutorialDirector -- 1781
			if ____opt_157 ~= nil then -- 1781
				____opt_157:resetStep(p) -- 1782
			end -- 1782
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1783
		elseif pauseAct.type == "tutorialSkipStep" then -- 1783
			p.paused = false -- 1785
			local ____opt_159 = p.tutorialDirector -- 1785
			if ____opt_159 ~= nil then -- 1785
				____opt_159:skipStep(p) -- 1786
			end -- 1786
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1787
		elseif pauseAct.type == "retry" then -- 1787
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1787
				p:restartEscortRun() -- 1790
				applyRoomTransition(p) -- 1791
			else -- 1791
				resetGateHpBeforeRetry(p) -- 1793
				ensurePlay({checkpoint = p.checkpoint}) -- 1794
			end -- 1794
		elseif pauseAct.type == "openChapters" then -- 1794
			fe.audio:stopRoomTransient() -- 1797
			fe.audio:setPaused(false) -- 1798
			fe.menus:setArchiveState(profile) -- 1799
			fe.menus:refreshSaveSlots() -- 1800
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or nil) -- 1801
			fe.menus:openChapters(current, p.storyRoute, activeZone) -- 1806
			fe.screen = "chapters" -- 1807
		elseif pauseAct.type == "toggleFullscreen" then -- 1807
			toggleFullscreen() -- 1809
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1809
			saveToManualSlot(pauseAct.slot) -- 1811
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1811
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1811
				fe:showToast( -- 1814
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1814
					2 -- 1814
				) -- 1814
			else -- 1814
				fe:showToast("读取存档失败", 2.2) -- 1816
			end -- 1816
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1816
			deleteSaveSlotById(pauseAct.slot) -- 1819
		elseif pauseAct.type == "clearAllSaves" then -- 1819
			clearAllSaveData() -- 1821
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1821
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1821
				fe.menus:confirmUnsavedExit(pauseAct) -- 1824
			elseif pauseAct.type == "quit" then -- 1824
				quitGame(false) -- 1826
			else -- 1826
				fe.menus:refreshSaveSlots() -- 1828
				fe.audio:stopRoomTransient() -- 1829
				trimUnusedCache() -- 1830
				fe.menus:resetInput() -- 1831
				fe.screen = "title" -- 1832
			end -- 1832
		end -- 1832
		return -- 1835
	end -- 1835
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1838
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" -- 1839
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then -- 1839
		input:consumeEdges() -- 1843
		if p.room.key == "tutorial" then -- 1843
			local ____opt_161 = p.tutorialDirector -- 1843
			if ____opt_161 ~= nil then -- 1843
				____opt_161:resetStep(p) -- 1845
			end -- 1845
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1846
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then -- 1846
			p:restartEscortRun() -- 1849
			applyRoomTransition(p) -- 1850
		else -- 1850
			resetGateHpBeforeRetry(p) -- 1853
			ensurePlay({checkpoint = p.checkpoint}) -- 1854
		end -- 1854
		return -- 1856
	end -- 1856
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1859
	if worldPromptClick == "tap" then -- 1859
		input.interact.pressed = true -- 1861
		input.interact.held = true -- 1862
		input.frameInteractPressed = true -- 1863
		input.fire.pressed = false -- 1864
		input.fire.held = false -- 1865
	elseif worldPromptClick == "hold" then -- 1865
		if input.uiPressed or input.fire.pressed then -- 1865
			input.interact.pressed = true -- 1868
			input.frameInteractPressed = true -- 1869
		end -- 1869
		input.interact.held = true -- 1871
		input.fire.pressed = false -- 1872
		input.fire.held = false -- 1873
	end -- 1873
	local ____temp_165 = p.room.key == "tutorial" -- 1876
	if ____temp_165 then -- 1876
		local ____opt_163 = p.tutorialGuide -- 1876
		____temp_165 = (____opt_163 and ____opt_163.completed) == true -- 1876
	end -- 1876
	local tutorialDoneModal = ____temp_165 -- 1876
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1877
	local i = 0 -- 1878
	do -- 1878
		i = 0 -- 1879
		while i < steps do -- 1879
			input:beginStep(i == 0) -- 1880
			p:update(STEP, input) -- 1881
			input:endStep() -- 1882
			if p.wantRoom ~= "" then -- 1882
				break -- 1884
			end -- 1884
			i = i + 1 -- 1879
		end -- 1879
	end -- 1879
	if applyRoomTransition(p) then -- 1879
		return -- 1890
	end -- 1890
	local profileSaved = flushProfileOnFrame() -- 1894
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1894
		runPlaySeconds = runPlaySeconds + math.min( -- 1896
			0.1, -- 1896
			math.max(0, frameDt) -- 1896
		) -- 1896
		autosaveTimer = autosaveTimer + math.min( -- 1897
			0.1, -- 1897
			math.max(0, frameDt) -- 1897
		) -- 1897
		if autosaveCooldown > 0 then -- 1897
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1899
		end -- 1899
	end -- 1899
	if p.run.finished then -- 1899
		if profileSaved then -- 1899
			clearFinishedAutosave(p) -- 1903
		end -- 1903
	elseif p.sessionDirty then -- 1903
		if appClock >= autosaveRetryAt then -- 1903
			saveCurrentSession() -- 1905
		end -- 1905
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1905
		local sig = sessionMilestoneSignature(p) -- 1907
		if lastAutosaveSig == "" then -- 1907
			lastAutosaveSig = sig -- 1909
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1909
			saveCurrentSession() -- 1911
		end -- 1911
	end -- 1911
	local playAct = fe:renderPlay( -- 1914
		frameDt, -- 1914
		p, -- 1914
		input, -- 1914
		stageVp.stageW, -- 1914
		stageVp.stageH -- 1914
	) -- 1914
	if playAct.type == "tutorialResetStep" then -- 1914
		local ____opt_166 = p.tutorialDirector -- 1914
		if ____opt_166 ~= nil then -- 1914
			____opt_166:resetStep(p) -- 1916
		end -- 1916
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1917
	elseif playAct.type == "tutorialSkipStep" then -- 1917
		local ____opt_168 = p.tutorialDirector -- 1917
		if ____opt_168 ~= nil then -- 1917
			____opt_168:skipStep(p) -- 1919
		end -- 1919
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1920
	elseif playAct.type == "start" then -- 1920
		input:clearTransient(true) -- 1922
		if clearSessionForRestart() then -- 1922
			enterPlayRoom( -- 1923
				officialStartIndex(), -- 1923
				"official", -- 1923
				true -- 1923
			) -- 1923
		end -- 1923
	elseif playAct.type == "toTitle" then -- 1923
		fe.menus:refreshSaveSlots() -- 1925
		fe.audio:stopRoomTransient() -- 1926
		trimUnusedCache() -- 1927
		fe.menus:resetInput() -- 1928
		fe.screen = "title" -- 1929
		input:clearTransient(true) -- 1930
	end -- 1930
end -- 1930
profile = emptySave() -- 36
profileStatus = "missing" -- 37
profileDetail = "" -- 38
current = 0 -- 39
viewW = 0 -- 40
viewH = 0 -- 41
clock = __TS__New(StepClock) -- 45
stageVp = computeStageViewport(1280, 720) -- 46
audioUnlocked = false -- 48
appClock = 0 -- 49
local lastBackPressClock = -10 -- 50
runPlaySeconds = 0 -- 51
autosaveTimer = 0 -- 52
AUTOSAVE_INTERVAL_AFTER_WRITE = 2.5 -- 53
autosaveCooldown = 0 -- 54
autosaveRetryAt = 0 -- 55
profileRetryAt = 0 -- 56
finishedAutosaveRetryAt = 0 -- 58
lastAutosaveSig = "" -- 59
windowFocused = true -- 60
lastKbmActivitySeq = 0 -- 61
pendingWinSizeSaveTimer = -1 -- 63
startupNoticeShown = false -- 64
lastSafeSig = "" -- 65
safeProbeTimer = 0 -- 66
saveStorageReadonly = false -- 68
saveFailedOnce = false -- 70
profileBackup = "" -- 72
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 73
local function isReleaseBuild() -- 109
	return isReleaseMode() -- 110
end -- 109
--- 统一应用「窗口/应用前台焦点」状态：真实 AppEvent 路径与验收模拟共用同一入口，
-- 保证音频挂起/恢复、电源空闲与前台判定只有一份实现。
local function applyWindowFocusState(focused, eventLabel) -- 117
	windowFocused = focused -- 118
	if fe ~= nil then -- 118
		if focused then -- 118
			fe.audio:setAppSuspended(false) -- 122
			local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 123
			fe.audio:setPaused(pausedNow) -- 124
			fe.audio:diagEvent(("focusGained(" .. eventLabel) .. ")") -- 125
		else -- 125
			fe.audio:diagEvent(("focusLost(" .. eventLabel) .. ")") -- 127
			fe.audio:setAppSuspended(true) -- 128
		end -- 128
	end -- 128
	syncPowerMode() -- 131
end -- 117
local function handleBackButton() -- 220
	if fe == nil then -- 220
		return -- 222
	end -- 222
	if fe.screen == "splash" then -- 222
		fe.menus:resetSplash() -- 225
		fe.screen = "title" -- 226
		fe.menus:resetInput() -- 227
		return -- 228
	end -- 228
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 228
		fe.menus:triggerBack() -- 231
		return -- 232
	end -- 232
	if fe.screen == "title" then -- 232
		if not canQuitApp() then -- 232
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 236
			return -- 237
		end -- 237
		if appClock - lastBackPressClock <= 2 then -- 237
			quitGame() -- 240
		else -- 240
			lastBackPressClock = appClock -- 242
			fe:showToast("再按一次返回退出游戏", 2) -- 243
		end -- 243
		return -- 245
	end -- 245
	if fe.screen == "play" and play ~= nil then -- 245
		if play.escortFailed then -- 245
			fe.audio:stopRoomTransient() -- 249
			fe.menus:resetInput() -- 250
			fe.screen = "title" -- 251
			if input ~= nil then -- 251
				input:clearTransient(true) -- 252
			end -- 252
			return -- 253
		end -- 253
		if fe.roguelikeUi:isLedgerOpen() then -- 253
			fe.roguelikeUi:closeLedger() -- 256
			return -- 257
		end -- 257
		if play.paused then -- 257
			fe.menus:triggerBack() -- 260
			return -- 261
		end -- 261
		if play.craftBench.active then -- 261
			play:closeCraftBench() -- 264
			return -- 265
		end -- 265
		play.paused = true -- 267
		play:cancelBottleAim(input) -- 268
		saveCurrentSession() -- 269
		fe.menus:openPause() -- 270
		if input ~= nil then -- 270
			input:clearTransient(true) -- 271
		end -- 271
	end -- 271
end -- 220
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 280
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 282
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 282
		quitGame() -- 284
		return -- 285
	end -- 285
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 288
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 288
		fe.screen = "play" -- 290
	end -- 290
	if fe.screen == "splash" then -- 290
		fe.menus:resetSplash() -- 293
		fe.screen = "title" -- 294
		fe.menus:focusQuit("title") -- 295
		fe:showToast( -- 296
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 296
			2.6 -- 296
		) -- 296
		return -- 297
	end -- 297
	if fe.screen == "play" and play ~= nil then -- 297
		if fe.roguelikeUi:isLedgerOpen() then -- 297
			fe.roguelikeUi:closeLedger() -- 301
		end -- 301
		if not play.paused then -- 301
			if play.craftBench.active then -- 301
				play:closeCraftBench() -- 305
			end -- 305
			play.paused = true -- 307
			play:cancelBottleAim(input) -- 308
			local saved = saveCurrentSession() -- 309
			fe.menus:openPause() -- 310
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 311
			if input ~= nil then -- 311
				input:clearTransient(true) -- 312
			end -- 312
			syncPowerMode() -- 313
			fe:showToast( -- 314
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 314
				3 -- 314
			) -- 314
			return -- 315
		end -- 315
		fe.menus:focusQuit("play") -- 317
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 318
		fe:showToast( -- 319
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 319
			2.6 -- 319
		) -- 319
		return -- 320
	end -- 320
	if fe.screen == "title" then -- 320
		fe.menus:focusQuit("title") -- 323
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 324
		fe:showToast( -- 325
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 325
			2.6 -- 325
		) -- 325
		return -- 326
	end -- 326
	fe.screen = "title" -- 328
	fe.menus:focusQuit("title") -- 329
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 330
	fe:showToast( -- 331
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 331
		2.6 -- 331
	) -- 331
end -- 280
function ____exports.start(parent, _initialMode, startScreen) -- 720
	if _initialMode == nil then -- 720
		_initialMode = 1 -- 720
	end -- 720
	if startScreen == nil then -- 720
		startScreen = "title" -- 720
	end -- 720
	root = parent -- 721
	ensureSaveLayout() -- 725
	saveStorageReadonly = not probeSaveStorage() -- 726
	local loaded = loadSave() -- 727
	profile = loaded.state -- 728
	profileStatus = loaded.status -- 729
	profileDetail = loaded.detail -- 730
	profileBackup = loaded.backup -- 731
	fe = __TS__New(WatchFrontend, parent) -- 732
	fe.screen = startScreen -- 733
	if startScreen == "splash" then -- 733
		fe.menus:resetSplash() -- 735
	end -- 735
	fe.menus:setArchiveState(profile) -- 737
	fe.menus:refreshSaveSlots() -- 738
	refreshSaveHealth() -- 739
	fe:setVisible(true) -- 740
	input = __TS__New(Input) -- 742
	fe.audio:applyUserVolumes(input.settings) -- 743
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 744
	if input.settings.muted then -- 744
		fe.audio:setAllMuted(true) -- 746
	end -- 746
	fe.menus.onToggleFullscreen = function() -- 748
		toggleFullscreen() -- 749
	end -- 748
	fe.menus.onClearAllSaves = function() -- 751
		clearAllSaveData() -- 752
	end -- 751
	fe.menus.onViewportSettingsChanged = function() -- 754
		applySize() -- 755
	end -- 754
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 754
		do -- 754
			pcall(function() -- 754
				if input.settings.fullscreen then -- 754
					if not App.fullScreen then -- 754
						App.fullScreen = true -- 762
					end -- 762
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 762
					local curSize = App.winSize -- 765
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 765
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 768
					end -- 768
				end -- 768
			end) -- 768
		end -- 768
	end -- 768
	windowFocused = true -- 775
	lastAppliedIdle = nil -- 776
	startupNoticeShown = false -- 777
	syncPowerMode() -- 778
	input:attach( -- 779
		parent, -- 779
		{ -- 779
			onFirstUserGesture = function() -- 780
				onFirstUserGesture() -- 781
			end, -- 780
			onToggleFullscreen = function() -- 783
				toggleFullscreen() -- 784
			end, -- 783
			onKeyDownEvent = function(____, key) -- 786
				if input == nil then -- 786
					return -- 788
				end -- 788
				local kbmActive = input:isKbmMode() -- 790
				local modeLocked = input:isModeLocked() -- 791
				local allowKbmGameplay = kbmActive or not modeLocked -- 792
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 793
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 794
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 794
					if not allowKbmGameplay then -- 794
						return -- 799
					end -- 799
					if key == "1" or key == "2" or key == "3" then -- 799
						input:requestPickRoom(__TS__Number(key)) -- 802
						return -- 803
					end -- 803
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 803
						play:toggleArtifactWeapon() -- 806
						return -- 807
					end -- 807
				end -- 807
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 807
					if allowKbmGameplay then -- 807
						fe.menus:onKeyEvent(key) -- 812
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 812
						fe.menus:onKeyEvent(key) -- 817
					end -- 817
				end -- 817
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 817
					if key == "E" then -- 817
						input.interact.pressed = true -- 822
					elseif key == "Space" then -- 822
						input.jump.pressed = true -- 824
					elseif key == "Escape" then -- 824
						input.pause.pressed = true -- 826
					end -- 826
				end -- 826
			end -- 786
		} -- 786
	) -- 786
	parent:gslot( -- 833
		"AppChange", -- 833
		function(settingName) -- 833
			if settingName == "Size" then -- 833
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 835
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 836
				if curW > 0 and curH > 0 then -- 836
					viewW = curW -- 838
					viewH = curH -- 839
					applySize() -- 840
				end -- 840
				if input ~= nil and isDesktopNative() then -- 840
					pendingWinSizeSaveTimer = 0.45 -- 843
				end -- 843
				return -- 845
			end -- 845
			if input == nil or not isDesktopNative() then -- 845
				return -- 848
			end -- 848
			if settingName == "FullScreen" then -- 848
				do -- 848
					pcall(function() -- 848
						input.settings.fullscreen = App.fullScreen -- 852
						saveControlSettings(input.settings) -- 853
					end) -- 853
				end -- 853
			end -- 853
		end -- 833
	) -- 833
	parent:gslot( -- 861
		"AppEvent", -- 861
		function(eventType, payload) -- 861
			if eventType == "BackButton" then -- 861
				handleBackButton() -- 863
				return -- 864
			end -- 864
			if eventType == "LowMemory" then -- 864
				trimUnusedCache() -- 867
				return -- 868
			end -- 868
			if eventType == "WindowClose" then -- 868
				handleWindowClose(type(payload) == "number" and payload or nil) -- 871
				return -- 872
			end -- 872
			if eventType == "Quit" or eventType == "Shutdown" then -- 872
				flushProfile() -- 875
				saveCurrentSession() -- 876
				if input ~= nil then -- 876
					input:clearTransient(false) -- 877
				end -- 877
				if fe ~= nil then -- 877
					fe.audio:flushDiag() -- 878
				end -- 878
				return -- 879
			end -- 879
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 879
				windowFocused = false -- 882
				if play ~= nil and play.craftBench.active then -- 882
					play:closeCraftBench() -- 884
				end -- 884
				flushProfile() -- 886
				saveCurrentSession() -- 887
				if input ~= nil then -- 887
					input:clearTransient(true) -- 888
				end -- 888
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 888
					play.paused = true -- 890
					play:cancelBottleAim(input) -- 891
					fe.menus:openPause() -- 892
				end -- 892
				applyWindowFocusState(false, eventType) -- 894
				return -- 895
			end -- 895
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" or eventType == "WindowShown" then -- 895
				applyWindowFocusState(true, eventType) -- 898
				if isMobilePlatform() then -- 898
					safeProbeTimer = 0 -- 900
					refreshViewportIfSafeChanged() -- 901
				end -- 901
			end -- 901
		end -- 861
	) -- 861
	viewW = View.size.width -- 906
	viewH = View.size.height -- 907
	applySize() -- 908
	local reg = _G.package.loaded -- 911
	reg["watch.input"] = input -- 912
	reg["watch.touch"] = input:getTouchRouter() -- 913
	reg["watch.gamepad"] = input:getGamepadRouter() -- 914
	reg["watch.fe"] = { -- 915
		setWindowFocused = function(focused) -- 917
			applyWindowFocusState(focused, "debug-sim") -- 918
		end, -- 917
		setScreen = function(sc) -- 920
			if fe == nil then -- 920
				return -- 922
			end -- 922
			clock:reset() -- 924
			fe.screen = sc -- 925
			if sc == "splash" then -- 925
				fe.menus:resetSplash() -- 927
			elseif sc == "chapters" then -- 927
				fe.menus:setArchiveState(profile) -- 929
				fe.menus:openChapters() -- 930
			elseif sc == "epilogue" then -- 930
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 932
			elseif sc == "history" then -- 932
				fe.menus:openHistory(false) -- 937
			else -- 937
				fe.menus:resetInput() -- 939
			end -- 939
			if sc == "play" then -- 939
				ensurePlay() -- 942
			end -- 942
		end, -- 920
		jumpRoom = function(keyOrIdx) -- 945
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 946
			if idx >= 0 and idx < #ROOMS then -- 946
				enterPlayRoom(idx, "debug") -- 948
			end -- 948
		end, -- 945
		getPlay = function() return play end, -- 951
		getFrontend = function() return fe end, -- 952
		startStory = function(seed) -- 954
			enterPlayRoom( -- 955
				officialStartIndex(), -- 955
				"official", -- 955
				true, -- 955
				seed -- 955
			) -- 955
			return play -- 956
		end, -- 954
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 959
			enterPlayRoom( -- 960
				idx, -- 960
				"chapter", -- 960
				false, -- 960
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 960
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 961
				gatePreset -- 961
			) -- 961
			return play -- 962
		end, -- 959
		startTutorial = function() return startTutorialStage() end, -- 965
		getStoryRun = function() return storyRun end, -- 966
		getProfilePending = function() return profilePending() end, -- 967
		flushProfileNow = function() return flushProfile() end, -- 968
		getProfile = function() return profile end, -- 970
		getProfileStatus = function() return profileStatus end, -- 971
		getProfileDetail = function() return profileDetail end, -- 972
		useTestSave = function(name) -- 973
			setSaveFile(name) -- 974
			setSessionFile(name == "" and "" or name .. ".session") -- 975
			clearProfilePending() -- 976
			local loaded = loadSave() -- 977
			profile = loaded.state -- 978
			profileStatus = loaded.status -- 979
			profileDetail = loaded.detail -- 980
			if fe ~= nil then -- 980
				fe.menus:setArchiveState(profile) -- 981
			end -- 981
			if fe ~= nil then -- 981
				fe.menus:refreshSaveSlots() -- 982
			end -- 982
		end, -- 973
		useTestSession = function(name) -- 984
			setSessionFile(name) -- 985
			if fe ~= nil then -- 985
				fe.menus:refreshSaveSlots() -- 986
			end -- 986
		end, -- 984
		getSessionFile = getSessionFile, -- 988
		hasSessionSave = hasSessionSave, -- 989
		saveSessionNow = function() return saveCurrentSession() end, -- 990
		clearSessionNow = function() -- 991
			local ok = clearSession() -- 992
			if fe ~= nil then -- 992
				fe.menus:refreshSaveSlots() -- 993
			end -- 993
			return ok -- 994
		end, -- 991
		continueStory = function() return continueOfficialStory() end, -- 996
		listSaveSlots = function() return listSaveSlots() end, -- 997
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 998
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 999
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 1000
		clearAllSavesNow = function() return clearAllSaveData() end, -- 1001
		getSaveStorageWritable = function() return not saveStorageReadonly end, -- 1002
		getSaveFailed = function() return saveFailedOnce end, -- 1003
		canSaveSession = function() return canSaveSession() end, -- 1004
		saveNow = function() return saveSave(profile) end, -- 1005
		getSaveFile = getSaveFile, -- 1006
		isRelease = function() return isReleaseBuild() end, -- 1007
		getReleaseVersion = function() -- 1008
			local ____opt_71 = getReleaseConfig() -- 1008
			return ____opt_71 and ____opt_71.version or "dev" -- 1008
		end, -- 1008
		toggleFullscreen = function() return toggleFullscreen() end, -- 1009
		quitGame = function() return quitGame() end, -- 1010
		handleBackButton = function() return handleBackButton() end, -- 1011
		getViewport = function() return stageVp end, -- 1012
		getTargetId = function() return getActiveTarget().id end, -- 1013
		getTouchController = function() return input and input:getTouchControls() end, -- 1014
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 1015
		getGamepad = function() return input and input:getGamepadRouter() end, -- 1016
		setGamepadSim = function(state) -- 1017
			if input ~= nil then -- 1017
				input:setGamepadSim(state) -- 1018
			end -- 1018
		end, -- 1017
		injectTouch = function(phase, id, x, y, fromMouse) -- 1020
			if input ~= nil then -- 1020
				input:injectTouch( -- 1021
					phase, -- 1021
					id, -- 1021
					x, -- 1021
					y, -- 1021
					fromMouse -- 1021
				) -- 1021
			end -- 1021
		end, -- 1020
		injectMouseEvent = function(phase, x, y, button) -- 1023
			if input ~= nil then -- 1023
				input:injectMouseEvent(phase, x, y, button) -- 1024
			end -- 1024
		end, -- 1023
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 1026
		setInputMode = function(m) -- 1027
			if input ~= nil then -- 1027
				input:setInputMode(m) -- 1028
			end -- 1028
		end, -- 1027
		setModePref = function(pref) -- 1030
			if input ~= nil then -- 1030
				input:setModePref(pref) -- 1031
			end -- 1031
		end, -- 1030
		applyViewportForTest = function(w, h) -- 1033
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 1033
				testViewportOverride = {w = w, h = h} -- 1035
				viewW = w -- 1036
				viewH = h -- 1037
			else -- 1037
				testViewportOverride = nil -- 1039
				viewW = View.size.width -- 1040
				viewH = View.size.height -- 1041
			end -- 1041
			applySize() -- 1043
			return stageVp -- 1044
		end, -- 1033
		getToast = function() return fe and fe:getToastText() or "" end -- 1046
	} -- 1046
	if startScreen == "play" then -- 1046
		ensurePlay() -- 1050
	end -- 1050
	parent:schedule(function(frameDt) -- 1053
		tick(frameDt) -- 1054
		return false -- 1055
	end) -- 1053
end -- 720
return ____exports -- 720