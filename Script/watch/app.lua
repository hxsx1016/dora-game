-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, clearAllSaveData, exportSessionWithMeta, sessionMilestoneSignature, refreshSaveHealth, noteSaveAttempt, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, isScriptedPhaseLocked, resetGateHpBeforeRetry, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, startTutorialStage, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, profileDetail, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown, lastSafeSig, safeProbeTimer, saveStorageReadonly, saveFailedOnce, profileBackup -- 1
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
function safeSigOf(s) -- 74
	return (((((tostring(s.left) .. ",") .. tostring(s.right)) .. ",") .. tostring(s.top)) .. ",") .. tostring(s.bottom) -- 75
end -- 75
function trimUnusedCache() -- 78
	do -- 78
		pcall(function() -- 78
			Cache:removeUnused() -- 80
		end) -- 80
	end -- 80
	if fe ~= nil then -- 80
		fe.audio:prewarmUiAudio() -- 84
	end -- 84
end -- 84
function refreshViewportIfSafeChanged() -- 87
	if root == nil or viewW <= 0 or viewH <= 0 then -- 87
		return -- 89
	end -- 89
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 91
	local sig = safeSigOf(probe.safe) -- 92
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 92
		applySize() -- 100
	end -- 100
end -- 100
function randomRunSeed() -- 104
	return math.max( -- 105
		1, -- 105
		math.floor(math.abs(App.rand)) % 2147483646 -- 105
	) -- 105
end -- 105
function syncPowerMode() -- 112
	if not isDesktopNative() then -- 112
		return -- 114
	end -- 114
	local wantIdle = not windowFocused -- 117
	if lastAppliedIdle == wantIdle then -- 117
		return -- 119
	end -- 119
	lastAppliedIdle = wantIdle -- 121
	do -- 121
		pcall(function() -- 121
			App.idled = wantIdle -- 123
		end) -- 123
	end -- 123
end -- 123
function onFirstUserGesture() -- 129
	if audioUnlocked or fe == nil then -- 129
		return -- 131
	end -- 131
	audioUnlocked = true -- 133
	fe.audio:unlockAndResyncAfterGesture() -- 134
end -- 134
function toggleFullscreen() -- 137
	if not canToggleFullscreen() then -- 137
		return false -- 139
	end -- 139
	do -- 139
		local function ____catch() -- 139
			return true, false -- 150
		end -- 150
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 150
			local next = not App.fullScreen -- 142
			App.fullScreen = next -- 143
			if input ~= nil then -- 143
				input.settings.fullscreen = next -- 145
				saveControlSettings(input.settings) -- 146
			end -- 146
			return true, next -- 148
		end) -- 148
		if not ____try then -- 148
			____hasReturned, ____returnValue = ____catch() -- 148
		end -- 148
		if ____hasReturned then -- 148
			return ____returnValue -- 141
		end -- 141
	end -- 141
end -- 141
function slotDisplayName(slot) -- 154
	if slot == "auto" then -- 154
		return "自动存档" -- 155
	end -- 155
	if slot == 1 then -- 155
		return "档案一" -- 156
	end -- 156
	if slot == 2 then -- 156
		return "档案二" -- 157
	end -- 157
	return "档案三" -- 158
end -- 158
function quitGame(saveBeforeQuit) -- 161
	if saveBeforeQuit == nil then -- 161
		saveBeforeQuit = true -- 161
	end -- 161
	flushProfile() -- 162
	if saveBeforeQuit then -- 162
		saveCurrentSession() -- 163
	end -- 163
	if input ~= nil and isDesktopNative() then -- 163
		do -- 163
			pcall(function() -- 163
				input.settings.fullscreen = App.fullScreen -- 166
				if not App.fullScreen then -- 166
					local ws = App.winSize -- 168
					if ws.width >= 640 and ws.height >= 360 then -- 168
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 170
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 171
					end -- 171
				end -- 171
				saveControlSettings(input.settings) -- 174
			end) -- 174
		end -- 174
	end -- 174
	if input ~= nil then -- 174
		input:clearTransient(false) -- 179
	end -- 179
	if fe ~= nil then -- 179
		fe.audio:stopRoomTransient() -- 181
	end -- 181
	if not canQuitApp() then -- 181
		current = 0 -- 185
		play = nil -- 186
		clock:reset() -- 187
		if fe ~= nil then -- 187
			fe.audio:stopRoomTransient() -- 189
			fe.screen = "title" -- 190
			fe.menus:resetInput() -- 191
		end -- 191
		return -- 193
	end -- 193
	App:shutdown() -- 195
end -- 195
function canSaveSession() -- 312
	if fe == nil or play == nil or storyRun == nil then -- 312
		return false -- 314
	end -- 314
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 316
	if fe.screen ~= "play" and not pausedChapters then -- 316
		return false -- 318
	end -- 318
	if storyRun.source ~= "official" or play.run.source ~= "official" or play.run.finished then -- 318
		return false -- 321
	end -- 321
	if play.room.key == "tutorial" or play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 321
		return false -- 324
	end -- 324
	return true -- 326
end -- 326
function clearSessionForRestart(profileSaved) -- 330
	if profileSaved == nil then -- 330
		profileSaved = flushProfile() -- 330
	end -- 330
	if not profileSaved then -- 330
		if fe ~= nil then -- 330
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 332
		end -- 332
		return false -- 333
	end -- 333
	if not clearSession() then -- 333
		if fe ~= nil then -- 333
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 336
		end -- 336
		return false -- 337
	end -- 337
	if fe ~= nil then -- 337
		fe.menus:refreshSaveSlots() -- 339
	end -- 339
	return true -- 340
end -- 340
function clearAllSaveData() -- 347
	clearProfilePending() -- 348
	local ok = clearAllSaves() -- 349
	if not ok then -- 349
		if fe ~= nil then -- 349
			fe:showToast("清除存档失败，请检查目录写权限后重试", 2.8) -- 351
		end -- 351
		return false -- 352
	end -- 352
	profile = emptySave() -- 354
	profileStatus = "missing" -- 355
	profileDetail = "" -- 356
	profileBackup = "" -- 357
	storyRun = nil -- 358
	play = nil -- 359
	current = 0 -- 360
	runPlaySeconds = 0 -- 361
	autosaveTimer = 0 -- 362
	autosaveRetryAt = 0 -- 363
	autosaveCooldown = 0 -- 364
	lastAutosaveSig = "" -- 365
	finishedAutosaveRetryAt = 0 -- 366
	if fe ~= nil then -- 366
		fe.menus:setArchiveState(profile) -- 368
		fe.menus:refreshSaveSlots() -- 369
		fe.menus:resetInput() -- 370
		fe.screen = "title" -- 371
		fe.audio:stopRoomTransient() -- 372
	end -- 372
	if input ~= nil then -- 372
		input:clearTransient(true) -- 374
	end -- 374
	trimUnusedCache() -- 375
	if fe ~= nil then -- 375
		fe:showToast("已清除全部存档（备份保留在 backups）", 3.2) -- 376
	end -- 376
	return true -- 377
end -- 377
function exportSessionWithMeta() -- 380
	if play == nil then -- 380
		return nil -- 382
	end -- 382
	local snap = play:exportSession() -- 384
	snap.savedAt = nowUnixSeconds() -- 385
	snap.playSeconds = math.max( -- 386
		0, -- 386
		math.floor(runPlaySeconds) -- 386
	) -- 386
	return snap -- 387
end -- 387
function sessionMilestoneSignature(p) -- 390
	local inv = p.run.inventory -- 391
	local takenCount = 0 -- 392
	for k in pairs(p.run.taken) do -- 393
		if p.run.taken[k] == true then -- 393
			takenCount = takenCount + 1 -- 394
		end -- 394
	end -- 394
	local segCount = 0 -- 396
	for k in pairs(p.run.story.segments) do -- 397
		if p.run.story.segments[k] == true then -- 397
			segCount = segCount + 1 -- 398
		end -- 398
	end -- 398
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 400
end -- 400
function refreshSaveHealth() -- 414
	if fe == nil then -- 414
		return -- 416
	end -- 416
	local warning = saveStorageReadonly and "存档只读：当前无法写入进度，请检查磁盘空间或目录权限" or (saveFailedOnce and "自动存档失败，正在重试…" or "") -- 418
	fe:setSaveWarning(warning) -- 421
end -- 421
function noteSaveAttempt(ok) -- 425
	if ok then -- 425
		if saveFailedOnce then -- 425
			saveFailedOnce = false -- 428
			if fe ~= nil then -- 428
				fe:showToast("存档已恢复", 2.2) -- 429
			end -- 429
		end -- 429
	elseif not saveStorageReadonly then -- 429
		saveFailedOnce = true -- 432
	end -- 432
	refreshSaveHealth() -- 434
end -- 434
function saveCurrentSession() -- 437
	if not canSaveSession() or play == nil then -- 437
		return false -- 439
	end -- 439
	local snap = exportSessionWithMeta() -- 441
	if snap == nil then -- 441
		return false -- 443
	end -- 443
	local ok = saveSession(snap) -- 445
	noteSaveAttempt(ok) -- 446
	play.sessionDirty = not ok -- 447
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 448
	if ok then -- 448
		autosaveTimer = 0 -- 450
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 451
		lastAutosaveSig = sessionMilestoneSignature(play) -- 452
	end -- 452
	if fe ~= nil then -- 452
		fe.menus:refreshSaveSlots() -- 454
	end -- 454
	return ok -- 455
end -- 455
function saveToManualSlot(slot) -- 458
	if not canSaveSession() or play == nil then -- 458
		if fe ~= nil then -- 458
			fe:showToast("当前段落无法手动存档", 2) -- 460
		end -- 460
		return false -- 461
	end -- 461
	local snap = exportSessionWithMeta() -- 463
	if snap == nil then -- 463
		return false -- 465
	end -- 465
	local ok = saveSlot(slot, snap) -- 467
	noteSaveAttempt(ok) -- 468
	if fe ~= nil then -- 468
		fe.menus:refreshSaveSlots() -- 469
	end -- 469
	if ok then -- 469
		if fe ~= nil then -- 469
			fe:showToast( -- 471
				"已保存至" .. slotDisplayName(slot), -- 471
				2 -- 471
			) -- 471
		end -- 471
	else -- 471
		if fe ~= nil then -- 471
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 473
		end -- 473
	end -- 473
	return ok -- 475
end -- 475
function deleteSaveSlotById(slot) -- 478
	local ok = deleteSlot(slot) -- 479
	if fe ~= nil then -- 479
		fe.menus:refreshSaveSlots() -- 480
	end -- 480
	if fe ~= nil then -- 480
		fe:showToast( -- 481
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 481
			2 -- 481
		) -- 481
	end -- 481
	return ok -- 482
end -- 482
function isScriptedPhaseLocked(roomKey, phase) -- 485
	if roomKey == "prologue" or roomKey == "city_night" then -- 485
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" then -- 485
			return true -- 489
		end -- 489
	end -- 489
	if roomKey == "gate" or roomKey == "city_night" then -- 489
		if phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" then -- 489
			return true -- 495
		end -- 495
	end -- 495
	if roomKey == "tower" then -- 495
		return phase == "tower-given" -- 499
	end -- 499
	return false -- 501
end -- 501
function resetGateHpBeforeRetry(p) -- 504
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then -- 504
		local previewHp = p:getGatePreviewHp() -- 507
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp -- 508
	end -- 508
end -- 508
function continueOfficialStory() -- 512
	local slot = findMostRecentSlot() -- 513
	if slot == nil then -- 513
		return nil -- 515
	end -- 515
	return loadOfficialSlot(slot) -- 517
end -- 517
function loadOfficialSlot(slot) -- 520
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 520
		play:confirmEscortRestart() -- 523
		applyRoomTransition(play) -- 524
		if fe ~= nil then -- 524
			fe.screen = "play" -- 525
		end -- 525
		return play -- 526
	end -- 526
	local res = loadSlot(slot) -- 528
	if res.status ~= "ok" or res.state == nil then -- 528
		if fe ~= nil then -- 528
			fe.menus:refreshSaveSlots() -- 530
		end -- 530
		return nil -- 531
	end -- 531
	local s = res.state -- 533
	local idx = roomIndexByKey(s.roomKey) -- 534
	if idx < 0 then -- 534
		return nil -- 536
	end -- 536
	autosaveRetryAt = 0 -- 538
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 539
	autosaveTimer = 0 -- 540
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 541
	lastAutosaveSig = "" -- 542
	storyRun = createRun(s.seed, "official", profile) -- 543
	storyRun.checkpoint = s.checkpoint -- 544
	storyRun.story.route = s.route -- 545
	storyRun.story.hp = s.hp -- 546
	storyRun.story.maxHp = s.maxHp -- 547
	storyRun.story.hpAtGate = s.hpAtGate -- 548
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 549
	storyRun.story.settled = s.settled -- 550
	storyRun.story.phase = s.phase -- 551
	storyRun.story.countTick = s.countTick -- 552
	storyRun.story.phaseTick = s.phaseTick -- 553
	storyRun.story.handTicks = s.handTicks -- 554
	storyRun.story.handDone = s.handDone -- 555
	storyRun.story.lineSaid = s.lineSaid -- 556
	storyRun.story.tied = s.tied -- 557
	storyRun.story.carry = s.carry -- 558
	storyRun.story.escortDone = s.escortDone -- 559
	storyRun.story.craftedWeapon = s.craftedWeapon -- 560
	storyRun.story.equippedWeapon = s.equippedWeapon -- 561
	storyRun.inventory.wood = s.wood -- 562
	storyRun.inventory.bell = s.bell -- 563
	storyRun.inventory.scrap = s.scrap -- 564
	storyRun.inventory.wedge = s.wedge -- 565
	storyRun.inventory.ammo = s.ammo -- 566
	storyRun.inventory.shield = s.shield -- 567
	storyRun.inventory.pass = s.pass -- 568
	storyRun.inventory.quickbelt = s.quickbelt -- 569
	local k = 0 -- 570
	do -- 570
		k = 0 -- 571
		while k < #s.taken do -- 571
			storyRun.taken[s.taken[k + 1]] = true -- 572
			k = k + 1 -- 571
		end -- 571
	end -- 571
	do -- 571
		k = 0 -- 574
		while k < #s.segments do -- 574
			storyRun.story.segments[s.segments[k + 1]] = true -- 575
			k = k + 1 -- 574
		end -- 574
	end -- 574
	if s.campaignRoute ~= nil then -- 574
		storyRun.route = s.campaignRoute -- 578
	end -- 578
	if s.joined ~= nil then -- 578
		storyRun.joined = s.joined -- 581
	end -- 581
	if s.c1Latch ~= nil then -- 581
		storyRun.c1Latch = s.c1Latch -- 584
	end -- 584
	if s.c2Latch ~= nil then -- 584
		storyRun.c2Latch = s.c2Latch -- 587
	end -- 587
	if s.props ~= nil then -- 587
		do -- 587
			k = 0 -- 590
			while k < #s.props do -- 590
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 591
				local pid = parts[1] -- 592
				if pid ~= nil and pid ~= "" then -- 592
					local ____storyRun_props_50 = storyRun.props -- 594
					local ____temp_46 -- 595
					if parts[2] == nil then -- 595
						____temp_46 = true -- 595
					else -- 595
						____temp_46 = parts[2] == "1" -- 595
					end -- 595
					local ____temp_48 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 596
					local ____temp_49 = parts[4] == "1" -- 597
					local ____temp_47 -- 598
					if parts[5] == "1" then -- 598
						____temp_47 = true -- 598
					else -- 598
						____temp_47 = nil -- 598
					end -- 598
					____storyRun_props_50[pid] = {broken = ____temp_46, hp = ____temp_48, wedge = ____temp_49, revealed = ____temp_47} -- 594
				end -- 594
				k = k + 1 -- 590
			end -- 590
		end -- 590
	end -- 590
	local stTalents = createStoryTalents(s.seed) -- 603
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 603
		stTalents.randomState = s.talentSeed -- 605
	end -- 605
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 605
		stTalents.attempt = s.escortAttempt -- 608
	end -- 608
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 608
		stTalents.variant = s.escortVariant -- 611
	end -- 611
	stTalents.deferred = s.talentDeferred == true -- 613
	stTalents.room = s.talentRoom or "" -- 614
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 614
		do -- 614
			k = 0 -- 616
			while k < #s.talentRanks do -- 616
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 617
				local ____temp_51 -- 618
				if parts[1] ~= nil then -- 618
					____temp_51 = normalizeLegacyTalent(parts[1]) -- 618
				else -- 618
					____temp_51 = nil -- 618
				end -- 618
				local norm = ____temp_51 -- 618
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 619
				if norm ~= nil and rk > 0 then -- 619
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 621
				end -- 621
				k = k + 1 -- 616
			end -- 616
		end -- 616
	else -- 616
		stTalents.ranks.vitality = s.talentVitality or 0 -- 626
		stTalents.ranks.focus = s.talentReload or 0 -- 627
		stTalents.ranks.guard = s.talentGuard or 0 -- 628
		stTalents.ranks.salvage = s.talentCraft or 0 -- 629
	end -- 629
	if s.talentOffers ~= nil then -- 629
		do -- 629
			k = 0 -- 632
			while k < #s.talentOffers do -- 632
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 633
				if norm ~= nil then -- 633
					local ____stTalents_offers_52 = stTalents.offers -- 633
					____stTalents_offers_52[#____stTalents_offers_52 + 1] = norm -- 635
				end -- 635
				k = k + 1 -- 632
			end -- 632
		end -- 632
	end -- 632
	storyRun.story.talents = stTalents -- 639
	current = idx -- 640
	clock:reset() -- 641
	if fe ~= nil then -- 641
		fe.screen = "play" -- 643
	end -- 643
	play = nil -- 645
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 646
	local cur = play -- 647
	if cur ~= nil then -- 647
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 647
			cur.cartAxle = s.cartAxle -- 650
			cur.cartDocked = s.cartDocked -- 651
		end -- 651
		if (cur.room.key == "prologue" or cur.room.key == "city_night") and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 651
			cur.phase = "prologue-wake" -- 660
		end -- 660
		if cur.room.key == "gate" or cur.room.key == "city_night" and (string.find(s.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 660
			cur:restoreGateSession(s) -- 663
		end -- 663
		if cur.room.key == "north_road" and s.playerX ~= nil then -- 663
			if s.playerX >= 760 then -- 663
				cur.northCarryDone = true -- 666
			end -- 666
			if s.playerX >= 2460 then -- 666
				cur.northBenchRestDone = true -- 667
			end -- 667
		end -- 667
		if cur.room.key == "village" then -- 667
			if s.hasBottle == true then -- 667
				cur.hasBottle = true -- 670
			end -- 670
			if s.villagePassed == true then -- 670
				cur.passed = true -- 671
			end -- 671
		end -- 671
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 671
			cur.carryOn = true -- 675
			storyRun.story.carry = true -- 676
		end -- 676
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase) -- 678
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then -- 678
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth) -- 680
		end -- 680
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not ((cur.room.key == "gate" or cur.room.key == "city_night") and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then -- 680
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth) -- 685
		end -- 685
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then -- 685
			cur:restoreBracedShield(s.bracedShieldHp) -- 688
		end -- 688
		cur:protectResumeNpcOverlap() -- 690
		cur.cam.x = cur.player.x -- 691
		cur.cam.y = cur.player.y + 46 -- 692
		if fe ~= nil then -- 692
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH) -- 693
		end -- 693
	end -- 693
	return play -- 695
end -- 695
function flushProfile() -- 1045
	local cur = play -- 1046
	local attempted = cur ~= nil and cur.archiveDirty or profilePending() -- 1047
	if cur ~= nil and cur.archiveDirty then -- 1047
		cur.archiveDirty = false -- 1049
		markProfilePending(profile) -- 1050
	end -- 1050
	local ok = flushSaveProfile() -- 1052
	if attempted then -- 1052
		noteSaveAttempt(ok) -- 1054
	end -- 1054
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 1056
	if not ok and cur ~= nil then -- 1056
		cur.archiveDirty = true -- 1058
	end -- 1058
	if fe ~= nil then -- 1058
		fe.menus:setArchiveState(profile) -- 1060
	end -- 1060
	return ok -- 1061
end -- 1061
function flushProfileOnFrame() -- 1064
	if profilePending() and appClock < profileRetryAt then -- 1064
		return false -- 1065
	end -- 1065
	return flushProfile() -- 1066
end -- 1066
function clearFinishedAutosave(p) -- 1069
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 1069
		return -- 1071
	end -- 1071
	if hasSessionSave() then -- 1071
		if not clearSession() then -- 1071
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 1074
			return -- 1075
		end -- 1075
		if fe ~= nil then -- 1075
			fe.menus:refreshSaveSlots() -- 1077
		end -- 1077
	end -- 1077
	finishedAutosaveRetryAt = nil -- 1079
end -- 1079
function officialStartIndex(resume) -- 1088
	if resume == nil then -- 1088
		resume = false -- 1088
	end -- 1088
	if resume then -- 1088
		local mp = profile.museumPhase -- 1090
		local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 1091
		if inMuseum then -- 1091
			return math.max( -- 1093
				0, -- 1093
				roomIndexByKey("museum") -- 1093
			) -- 1093
		end -- 1093
	end -- 1093
	local cn = roomIndexByKey("city_night") -- 1096
	return cn >= 0 and cn or 0 -- 1097
end -- 1097
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 1100
	if roomKey == "gate" or roomKey == "city_night" then -- 1100
		if gatePreset == "injured" then -- 1100
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 1110
		end -- 1110
		return -- 1112
	end -- 1112
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then -- 1112
		targetRun.joined = true -- 1115
		return -- 1116
	end -- 1116
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1116
		targetRun.story.route = "child" -- 1120
		targetRun.story.settled = true -- 1121
		targetRun.story.countTick = 1440 -- 1122
	elseif roomKey == "gatepath" or roomKey == "north_road" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 1122
		targetRun.story.route = "soldier" -- 1125
		targetRun.story.settled = true -- 1126
		targetRun.joined = true -- 1127
		targetRun.story.handDone = true -- 1128
		targetRun.story.tied = true -- 1129
		local ____targetRun_story_95 = targetRun.story -- 1130
		targetRun.story.maxHpAtGate = 3 -- 1130
		____targetRun_story_95.hpAtGate = 3 -- 1130
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1130
			targetRun.story.carry = true -- 1132
		end -- 1132
		if roomKey == "escort4" or roomKey == "escort5" then -- 1132
			targetRun.inventory.wood = 2 -- 1135
			targetRun.inventory.bell = 1 -- 1136
		end -- 1136
		if roomKey == "escort3" or roomKey == "north_road" then -- 1136
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1139
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1140
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1141
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1142
		end -- 1142
	end -- 1142
end -- 1100
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset, zoneIdx) -- 1147
	if source == nil then -- 1147
		source = "debug" -- 1149
	end -- 1149
	if fresh == nil then -- 1149
		fresh = false -- 1150
	end -- 1150
	current = idx -- 1156
	clock:reset() -- 1157
	if fe ~= nil then -- 1157
		fe.screen = "play" -- 1159
	end -- 1159
	play = nil -- 1161
	if fresh or source == "chapter" or storyRun == nil then -- 1161
		storyRun = createRun( -- 1164
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1164
			source, -- 1164
			profile -- 1164
		) -- 1164
		if fresh or source == "official" then -- 1164
			autosaveRetryAt = 0 -- 1166
			autosaveCooldown = 0 -- 1167
			runPlaySeconds = 0 -- 1168
			autosaveTimer = 0 -- 1169
			lastAutosaveSig = "" -- 1170
		end -- 1170
		if source == "chapter" then -- 1170
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1173
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1174
		end -- 1174
	else -- 1174
		storyRun.source = source -- 1177
	end -- 1177
	ensurePlay() -- 1179
	local firstPlay = play -- 1181
	if firstPlay ~= nil then -- 1181
		local key = ROOMS[current + 1].key -- 1183
		if key == "city_night" and zoneIdx ~= nil and zoneIdx > 0 then -- 1183
			firstPlay:applyCityNightZone(zoneIdx) -- 1185
			if fe ~= nil then -- 1185
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1186
			end -- 1186
		elseif key == "north_road" and zoneIdx ~= nil then -- 1186
			firstPlay:applyNorthRoadZone(zoneIdx) -- 1188
			if fe ~= nil then -- 1188
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1189
			end -- 1189
		elseif (key == "prologue" or key == "city_night") and (fresh and source == "official" or source == "chapter") then -- 1189
			firstPlay.phase = "prologue-wake" -- 1192
		end -- 1192
	end -- 1192
	flushProfile() -- 1195
end -- 1195
function startTutorialStage() -- 1199
	clock:reset() -- 1200
	if fe ~= nil then -- 1200
		fe.screen = "play" -- 1202
	end -- 1202
	local tutRun = createRun( -- 1204
		20261204, -- 1204
		"tutorial", -- 1204
		createArchive() -- 1204
	) -- 1204
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1205
	local reg = _G.package.loaded -- 1206
	reg["watch.play"] = play -- 1207
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1208
	if fe ~= nil then -- 1208
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1210
	end -- 1210
	return play -- 1212
end -- 1212
function applySize() -- 1215
	if root == nil then -- 1215
		return -- 1217
	end -- 1217
	root.size = Size(viewW, viewH) -- 1219
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1220
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1221
	lastSafeSig = safeSigOf(stageVp.safe) -- 1222
	if input ~= nil then -- 1222
		input:setStageViewport(stageVp) -- 1224
	end -- 1224
	if fe ~= nil then -- 1224
		fe:setStagePlacement(stageVp) -- 1227
	end -- 1227
end -- 1227
function syncFrameAdapters(frameDt) -- 1231
	if input == nil then -- 1231
		return -- 1233
	end -- 1233
	local target = input.target -- 1235
	if not target.supportsTouch and not target.supportsGamepad then -- 1235
		return -- 1237
	end -- 1237
	local p = play -- 1239
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1240
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1241
		p, -- 1243
		stageVp.stageW, -- 1243
		stageVp.stageH, -- 1243
		input:isTouchMode() -- 1243
	) or ({}) -- 1243
	local isFs = false -- 1246
	if target:canToggleFullscreen() then -- 1246
		do -- 1246
			local function ____catch() -- 1246
				isFs = false -- 1251
			end -- 1251
			local ____try = pcall(function() -- 1251
				isFs = App.fullScreen -- 1249
			end) -- 1249
			if not ____try then -- 1249
				____catch() -- 1249
			end -- 1249
		end -- 1249
	end -- 1249
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1254
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait -- 1256
	local hudPauseBox = isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1257
	local ____input_133 = input -- 1262
	local ____input_syncFrame_134 = input.syncFrame -- 1262
	local ____stageVp_125 = stageVp -- 1263
	local ____temp_126 = fe ~= nil and fe.screen or "title" -- 1265
	local ____storyRun_127 = storyRun -- 1267
	local ____isPlayMode_104 -- 1268
	if isPlayMode then -- 1268
		____isPlayMode_104 = fe and fe.cam -- 1268
	else -- 1268
		____isPlayMode_104 = nil -- 1268
	end -- 1268
	local ____input_128 = input -- 1269
	local ____temp_105 -- 1270
	if fe ~= nil then -- 1270
		____temp_105 = fe.contract:isAssistHintsEnabled() -- 1270
	else -- 1270
		____temp_105 = true -- 1270
	end -- 1270
	local ____temp_106 -- 1271
	if fe ~= nil then -- 1271
		____temp_106 = fe.audio:isAllMuted() -- 1271
	else -- 1271
		____temp_106 = false -- 1271
	end -- 1271
	local ____isFs_129 = isFs -- 1272
	local ____storyTalentBoxes_130 = storyTalentBoxes -- 1273
	local ____temp_107 -- 1274
	if p and fe then -- 1274
		____temp_107 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1274
	else -- 1274
		____temp_107 = nil -- 1274
	end -- 1274
	local ____temp_131 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1275
	local ____temp_132 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1276
	local ____p_reloadOpen_116 -- 1277
	if p and p.reloadOpen then -- 1277
		____p_reloadOpen_116 = fe and fe:getReloadWheelLayout() -- 1277
	else -- 1277
		____p_reloadOpen_116 = nil -- 1277
	end -- 1277
	local ____p_craftBench_active_121 -- 1278
	if p and p.craftBench.active then -- 1278
		____p_craftBench_active_121 = fe and fe:getCraftBenchSelectedIndex() -- 1278
	else -- 1278
		____p_craftBench_active_121 = nil -- 1278
	end -- 1278
	local ____temp_124 = fe and fe.roguelikeUi:isLedgerOpen() -- 1279
	if ____temp_124 == nil then -- 1279
		____temp_124 = false -- 1279
	end -- 1279
	____input_syncFrame_134(____input_133, { -- 1262
		viewport = ____stageVp_125, -- 1263
		mode = 1, -- 1264
		screen = ____temp_126, -- 1265
		play = p, -- 1266
		run = ____storyRun_127, -- 1267
		cam = ____isPlayMode_104, -- 1268
		input = ____input_128, -- 1269
		assistHintsEnabled = ____temp_105, -- 1270
		isMuted = ____temp_106, -- 1271
		isFullscreen = ____isFs_129, -- 1272
		storyTalentBoxes = ____storyTalentBoxes_130, -- 1273
		escortDeathBoxes = ____temp_107, -- 1274
		ledgerBox = ____temp_131, -- 1275
		talentToggleBox = ____temp_132, -- 1276
		reloadWheelLayout = ____p_reloadOpen_116, -- 1277
		craftSelectedIdx = ____p_craftBench_active_121, -- 1278
		ledgerOpen = ____temp_124, -- 1279
		settingsOpen = settingsOpen, -- 1280
		hudPauseBox = hudPauseBox, -- 1281
		dt = frameDt -- 1282
	}) -- 1282
end -- 1282
function renderTouchOverlay() -- 1286
	if input ~= nil then -- 1286
		input:renderOverlay() -- 1287
	end -- 1287
end -- 1287
function tick(frameDt) -- 1290
	appClock = appClock + math.min( -- 1291
		0.05, -- 1291
		math.max(0, frameDt) -- 1291
	) -- 1291
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1292
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1293
	if w ~= viewW or h ~= viewH then -- 1293
		viewW = w -- 1295
		viewH = h -- 1296
		applySize() -- 1297
	elseif isMobilePlatform() then -- 1297
		safeProbeTimer = safeProbeTimer + math.min( -- 1300
			0.1, -- 1300
			math.max(0, frameDt) -- 1300
		) -- 1300
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1300
			safeProbeTimer = 0 -- 1302
			refreshViewportIfSafeChanged() -- 1303
		end -- 1303
	end -- 1303
	if input == nil then -- 1303
		return -- 1307
	end -- 1307
	local prevInputMode = input.inputMode -- 1309
	syncFrameAdapters(frameDt) -- 1310
	input:update(frameDt) -- 1311
	if input.inputMode ~= prevInputMode then -- 1311
		syncFrameAdapters(0) -- 1314
	end -- 1314
	if input.userInteracted then -- 1314
		onFirstUserGesture() -- 1318
	end -- 1318
	if pendingWinSizeSaveTimer > 0 then -- 1318
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1321
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1321
			do -- 1321
				pcall(function() -- 1321
					if not App.fullScreen then -- 1321
						local ws = App.winSize -- 1325
						if ws.width >= 640 and ws.height >= 360 then -- 1325
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1327
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1328
							saveControlSettings(input.settings) -- 1329
						end -- 1329
					end -- 1329
				end) -- 1329
			end -- 1329
		end -- 1329
	end -- 1329
	if input.muteTogglePressed and fe ~= nil then -- 1329
		input.muteTogglePressed = false -- 1338
		local muted = fe.audio:toggleAllMuted() -- 1339
		input.settings.muted = muted -- 1340
		saveControlSettings(input.settings) -- 1341
	end -- 1341
	if input.fullscreenTogglePressed then -- 1341
		input.fullscreenTogglePressed = false -- 1344
		toggleFullscreen() -- 1345
	end -- 1345
	syncPowerMode() -- 1347
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1347
		startupNoticeShown = true -- 1349
		local rel = getReleaseConfig() -- 1350
		if saveStorageReadonly then -- 1350
			fe:showToast("本机无法写入存档：进度不会保存，请检查磁盘空间或目录权限", 5) -- 1352
		elseif rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1352
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1354
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1354
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1356
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1356
			fe:showToast((((profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏") .. "（已隔离备份") .. (profileBackup ~= "" and "：" .. profileBackup or "")) .. "，可在存档页清除数据重开）", 5) -- 1358
		end -- 1358
	end -- 1358
	if input.artifactTogglePressed then -- 1358
		input.artifactTogglePressed = false -- 1366
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1366
			play:toggleArtifactWeapon() -- 1369
		end -- 1369
	end -- 1369
	if input.bottleCanceled and play ~= nil then -- 1369
		input.bottleCanceled = false -- 1373
		play:cancelBottleAim(input) -- 1374
	end -- 1374
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1374
		if fe:canPickStoryTalent(play) then -- 1374
			play:chooseTalent(input.pickRoom - 1) -- 1381
		end -- 1381
	end -- 1381
	input.pickRoom = 0 -- 1384
	tickFrontend(frameDt) -- 1385
	renderTouchOverlay() -- 1386
end -- 1386
function registerPlay() -- 1390
	local reg = _G.package.loaded -- 1391
	reg["watch.play"] = play -- 1392
	reg["watch.room"] = ROOMS[current + 1].key -- 1393
end -- 1393
function ensurePlay(resume) -- 1397
	if storyRun == nil then -- 1397
		storyRun = createRun(20261124, "debug", profile) -- 1401
	end -- 1401
	finishedAutosaveRetryAt = 0 -- 1403
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1404
	registerPlay() -- 1405
	clock:reset() -- 1406
	if fe ~= nil then -- 1406
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1408
	end -- 1408
end -- 1408
function applyRoomTransition(p) -- 1413
	if p.wantRoom == "" then -- 1413
		return false -- 1415
	end -- 1415
	local key = p.wantRoom -- 1417
	p.wantRoom = "" -- 1418
	local idx = roomIndexByKey(key) -- 1419
	if idx < 0 then -- 1419
		return false -- 1421
	end -- 1421
	local profileSaved = flushProfile() -- 1426
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1426
		p.restartStory = false -- 1428
		if fe ~= nil then -- 1428
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1430
			fe.screen = "epilogue" -- 1431
		end -- 1431
		if input ~= nil then -- 1431
			input:clearTransient(true) -- 1433
		end -- 1433
		return true -- 1434
	end -- 1434
	local leaving = p:drainEvents() -- 1436
	if p.restartStory then -- 1436
		local nextSource = storyRun and storyRun.source or "debug" -- 1438
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1439
		storyRun = createRun(nextSeed, nextSource, profile) -- 1440
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1440
		storyRun.story.hp = storyRun.story.maxHp -- 1443
	end -- 1443
	current = idx -- 1445
	trimUnusedCache() -- 1446
	ensurePlay() -- 1447
	local fresh = play -- 1448
	if fresh ~= nil then -- 1448
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then -- 1448
			fresh.phase = "prologue-wake" -- 1451
		end -- 1451
		fresh:adoptEvents(leaving) -- 1453
	end -- 1453
	if not p.restartStory then -- 1453
		saveCurrentSession() -- 1456
	end -- 1456
	clock:reset() -- 1458
	return true -- 1459
end -- 1459
function tickFrontend(frameDt) -- 1462
	if fe == nil or input == nil then -- 1462
		return -- 1464
	end -- 1464
	if fe.screen ~= "play" then -- 1464
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1469
		local ____profilePending_result_147 -- 1470
		if profilePending() then -- 1470
			____profilePending_result_147 = flushProfileOnFrame() -- 1470
		else -- 1470
			____profilePending_result_147 = retryCleanup -- 1470
		end -- 1470
		local resumeCleanup = ____profilePending_result_147 -- 1470
		if resumeCleanup and play ~= nil then -- 1470
			clearFinishedAutosave(play) -- 1472
		end -- 1472
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1474
		input:consumeEdges() -- 1475
		if act.type == "splashDone" then -- 1475
			fe.menus:resetInput() -- 1477
			fe.screen = "title" -- 1478
		elseif act.type == "continue" then -- 1478
			if continueOfficialStory() == nil then -- 1478
				fe:showToast("读取存档失败", 2.2) -- 1481
			end -- 1481
		elseif act.type == "start" or act.type == "replayStory" then -- 1481
			if clearSessionForRestart() then -- 1481
				enterPlayRoom( -- 1484
					officialStartIndex(), -- 1484
					"official", -- 1484
					true -- 1484
				) -- 1484
			end -- 1484
		elseif act.type == "startTutorial" then -- 1484
			startTutorialStage() -- 1486
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1486
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1486
				fe.menus:confirmUnsavedExit(act) -- 1489
			else -- 1489
				enterPlayRoom( -- 1491
					act.roomIndex, -- 1491
					"chapter", -- 1491
					false, -- 1491
					nil, -- 1491
					act.route, -- 1491
					act.gatePreset, -- 1491
					act.zoneIdx -- 1491
				) -- 1491
			end -- 1491
		elseif act.type == "openChapters" then -- 1491
			fe.menus:setArchiveState(profile) -- 1494
			fe.menus:refreshSaveSlots() -- 1495
			fe.menus:openChapters() -- 1496
			fe.screen = "chapters" -- 1497
		elseif act.type == "openControls" then -- 1497
			fe.menus:resetInput() -- 1499
			fe.screen = "controls" -- 1500
		elseif act.type == "openSaves" then -- 1500
			fe.menus:openSaves(false) -- 1502
			fe.screen = "saves" -- 1503
		elseif act.type == "openSettings" then -- 1503
			fe.menus:openSettings() -- 1505
			fe.screen = "settings" -- 1506
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1506
			if loadOfficialSlot(act.slot) ~= nil then -- 1506
				fe:showToast( -- 1509
					"已读取" .. slotDisplayName(act.slot), -- 1509
					2 -- 1509
				) -- 1509
			else -- 1509
				fe:showToast("读取存档失败", 2.2) -- 1511
			end -- 1511
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1511
			deleteSaveSlotById(act.slot) -- 1514
		elseif act.type == "clearAllSaves" then -- 1514
			clearAllSaveData() -- 1516
		elseif act.type == "openHistory" then -- 1516
			fe.menus:openHistory(true) -- 1518
			fe.screen = "history" -- 1519
		elseif act.type == "backEpilogue" then -- 1519
			fe.menus:resetInput() -- 1521
			fe.screen = "epilogue" -- 1522
		elseif act.type == "backTitle" then -- 1522
			fe.menus:resetInput() -- 1524
			fe.screen = "title" -- 1525
		elseif act.type == "backPause" then -- 1525
			fe.menus:resetInput() -- 1527
			fe.screen = "play" -- 1528
		elseif act.type == "quit" then -- 1528
			quitGame() -- 1530
		end -- 1530
		return -- 1532
	end -- 1532
	if play == nil then -- 1532
		ensurePlay() -- 1537
	end -- 1537
	if play == nil then -- 1537
		return -- 1540
	end -- 1540
	local p = play -- 1542
	p.aimX = input.mx -- 1544
	p.aimY = input.my -- 1545
	local zoneTap = input.touchZoneTap -- 1547
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1547
		input.touchZoneTap = "" -- 1548
	end -- 1548
	if not p.paused and zoneTap ~= "" then -- 1548
		if zoneTap == "tactical:use" then -- 1548
			p:useTacticalItem() -- 1553
			input.fire.pressed = false -- 1554
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1554
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1556
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1556
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1558
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1558
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1560
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1560
			fe.roguelikeUi:closeLedger() -- 1562
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1563
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1563
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1565
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1565
			fe:confirmCraftBenchFromTouch(p) -- 1567
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1567
			local cIdx = __TS__ParseInt( -- 1569
				string.sub(zoneTap, 12), -- 1569
				10 -- 1569
			) -- 1569
			if cIdx >= 0 then -- 1569
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1571
			end -- 1571
		end -- 1571
	end -- 1571
	if not p.paused and p.escortFailed then -- 1571
		local deathAction = "" -- 1578
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1578
			deathAction = "retry" -- 1580
		elseif zoneTap == "escort:title" then -- 1580
			deathAction = "title" -- 1582
		else -- 1582
			if input.navLeft or input.navPrevTab then -- 1582
				fe.roguelikeUi.deathSelected = 0 -- 1585
			elseif input.navRight or input.navNextTab then -- 1585
				fe.roguelikeUi.deathSelected = 1 -- 1587
			end -- 1587
			if input.pause.pressed or input.navBack then -- 1587
				deathAction = "title" -- 1590
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1590
				deathAction = "retry" -- 1592
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1592
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1594
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1594
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1597
			end -- 1597
		end -- 1597
		if deathAction == "retry" then -- 1597
			input:consumeEdges() -- 1601
			p:confirmEscortRestart() -- 1602
			applyRoomTransition(p) -- 1603
			return -- 1604
		end -- 1604
		if deathAction == "title" then -- 1604
			input:consumeEdges() -- 1607
			fe.audio:stopRoomTransient() -- 1608
			fe.menus:resetInput() -- 1609
			fe.screen = "title" -- 1610
			input:clearTransient(true) -- 1611
			return -- 1612
		end -- 1612
		input.pause.pressed = false -- 1614
		input.retry.pressed = false -- 1615
		input.fire.pressed = false -- 1616
	end -- 1616
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1616
		clock:reset() -- 1620
		fe:renderPlay( -- 1621
			frameDt, -- 1621
			p, -- 1621
			input, -- 1621
			stageVp.stageW, -- 1621
			stageVp.stageH -- 1621
		) -- 1621
		input:consumeEdges() -- 1622
		return -- 1623
	end -- 1623
	local offers = p:getStoryTalentOffers() -- 1626
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1626
		if fe.hud.talentSelected >= #offers then -- 1626
			fe.hud.talentSelected = 0 -- 1629
		end -- 1629
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1629
			local idx = __TS__ParseInt( -- 1632
				string.sub(zoneTap, 8), -- 1632
				10 -- 1632
			) -- 1632
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1632
				fe.hud.talentSelected = idx -- 1634
				input.fire.pressed = false -- 1635
			end -- 1635
		else -- 1635
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1638
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1641
			if totalDelta ~= 0 then -- 1641
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1643
				input.talentDelta = 0 -- 1644
			end -- 1644
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1644
				p:chooseTalent(fe.hud.talentSelected) -- 1647
				input.talentConfirm = false -- 1648
				input.fire.pressed = false -- 1649
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1649
				input.fire.pressed = false -- 1652
			end -- 1652
		end -- 1652
	end -- 1652
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1652
		if input.navConfirm then -- 1652
			input.interact.pressed = true -- 1660
		end -- 1660
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1662
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1662
			local profileSaved = flushProfile() -- 1664
			if profileSaved then -- 1664
				clearFinishedAutosave(p) -- 1665
			end -- 1665
			fe.audio:stopRoomTransient() -- 1666
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1667
			fe.screen = "epilogue" -- 1671
			input:clearTransient(true) -- 1672
			input:consumeEdges() -- 1673
			return -- 1674
		end -- 1674
	end -- 1674
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1674
		p:closeCraftBench() -- 1679
		input:consumeEdges() -- 1680
		return -- 1681
	end -- 1681
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1681
		input.pause.pressed = true -- 1684
		input.fire.pressed = false -- 1685
		input.fire.held = false -- 1686
		input.uiPressed = false -- 1687
	end -- 1687
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1687
		p.paused = true -- 1690
		p:cancelBottleAim(input) -- 1691
		saveCurrentSession() -- 1692
		fe.menus:openPause() -- 1693
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1694
		input:clearTransient(true) -- 1695
		input:consumeEdges() -- 1696
	end -- 1696
	if p.paused then -- 1696
		clock:reset() -- 1701
		local pauseAct = fe:renderPlay( -- 1702
			frameDt, -- 1702
			p, -- 1702
			input, -- 1702
			stageVp.stageW, -- 1702
			stageVp.stageH -- 1702
		) -- 1702
		input:consumeEdges() -- 1703
		if pauseAct.type == "resume" then -- 1703
			p.paused = false -- 1705
		elseif pauseAct.type == "tutorialResetStep" then -- 1705
			p.paused = false -- 1707
			local ____opt_150 = p.tutorialDirector -- 1707
			if ____opt_150 ~= nil then -- 1707
				____opt_150:resetStep(p) -- 1708
			end -- 1708
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1709
		elseif pauseAct.type == "tutorialSkipStep" then -- 1709
			p.paused = false -- 1711
			local ____opt_152 = p.tutorialDirector -- 1711
			if ____opt_152 ~= nil then -- 1711
				____opt_152:skipStep(p) -- 1712
			end -- 1712
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1713
		elseif pauseAct.type == "retry" then -- 1713
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1713
				p:restartEscortRun() -- 1716
				applyRoomTransition(p) -- 1717
			else -- 1717
				resetGateHpBeforeRetry(p) -- 1719
				ensurePlay({checkpoint = p.checkpoint}) -- 1720
			end -- 1720
		elseif pauseAct.type == "openChapters" then -- 1720
			fe.audio:stopRoomTransient() -- 1723
			fe.audio:setPaused(false) -- 1724
			fe.menus:setArchiveState(profile) -- 1725
			fe.menus:refreshSaveSlots() -- 1726
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or nil) -- 1727
			fe.menus:openChapters(current, p.storyRoute, activeZone) -- 1732
			fe.screen = "chapters" -- 1733
		elseif pauseAct.type == "toggleFullscreen" then -- 1733
			toggleFullscreen() -- 1735
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1735
			saveToManualSlot(pauseAct.slot) -- 1737
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1737
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1737
				fe:showToast( -- 1740
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1740
					2 -- 1740
				) -- 1740
			else -- 1740
				fe:showToast("读取存档失败", 2.2) -- 1742
			end -- 1742
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1742
			deleteSaveSlotById(pauseAct.slot) -- 1745
		elseif pauseAct.type == "clearAllSaves" then -- 1745
			clearAllSaveData() -- 1747
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1747
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1747
				fe.menus:confirmUnsavedExit(pauseAct) -- 1750
			elseif pauseAct.type == "quit" then -- 1750
				quitGame(false) -- 1752
			else -- 1752
				fe.menus:refreshSaveSlots() -- 1754
				fe.audio:stopRoomTransient() -- 1755
				trimUnusedCache() -- 1756
				fe.menus:resetInput() -- 1757
				fe.screen = "title" -- 1758
			end -- 1758
		end -- 1758
		return -- 1761
	end -- 1761
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1764
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" -- 1765
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then -- 1765
		input:consumeEdges() -- 1769
		if p.room.key == "tutorial" then -- 1769
			local ____opt_154 = p.tutorialDirector -- 1769
			if ____opt_154 ~= nil then -- 1769
				____opt_154:resetStep(p) -- 1771
			end -- 1771
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1772
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then -- 1772
			p:restartEscortRun() -- 1775
			applyRoomTransition(p) -- 1776
		else -- 1776
			resetGateHpBeforeRetry(p) -- 1779
			ensurePlay({checkpoint = p.checkpoint}) -- 1780
		end -- 1780
		return -- 1782
	end -- 1782
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1785
	if worldPromptClick == "tap" then -- 1785
		input.interact.pressed = true -- 1787
		input.interact.held = true -- 1788
		input.frameInteractPressed = true -- 1789
		input.fire.pressed = false -- 1790
		input.fire.held = false -- 1791
	elseif worldPromptClick == "hold" then -- 1791
		if input.uiPressed or input.fire.pressed then -- 1791
			input.interact.pressed = true -- 1794
			input.frameInteractPressed = true -- 1795
		end -- 1795
		input.interact.held = true -- 1797
		input.fire.pressed = false -- 1798
		input.fire.held = false -- 1799
	end -- 1799
	local ____temp_158 = p.room.key == "tutorial" -- 1802
	if ____temp_158 then -- 1802
		local ____opt_156 = p.tutorialGuide -- 1802
		____temp_158 = (____opt_156 and ____opt_156.completed) == true -- 1802
	end -- 1802
	local tutorialDoneModal = ____temp_158 -- 1802
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1803
	local i = 0 -- 1804
	do -- 1804
		i = 0 -- 1805
		while i < steps do -- 1805
			input:beginStep(i == 0) -- 1806
			p:update(STEP, input) -- 1807
			input:endStep() -- 1808
			if p.wantRoom ~= "" then -- 1808
				break -- 1810
			end -- 1810
			i = i + 1 -- 1805
		end -- 1805
	end -- 1805
	if applyRoomTransition(p) then -- 1805
		return -- 1816
	end -- 1816
	local profileSaved = flushProfileOnFrame() -- 1820
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1820
		runPlaySeconds = runPlaySeconds + math.min( -- 1822
			0.1, -- 1822
			math.max(0, frameDt) -- 1822
		) -- 1822
		autosaveTimer = autosaveTimer + math.min( -- 1823
			0.1, -- 1823
			math.max(0, frameDt) -- 1823
		) -- 1823
		if autosaveCooldown > 0 then -- 1823
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1825
		end -- 1825
	end -- 1825
	if p.run.finished then -- 1825
		if profileSaved then -- 1825
			clearFinishedAutosave(p) -- 1829
		end -- 1829
	elseif p.sessionDirty then -- 1829
		if appClock >= autosaveRetryAt then -- 1829
			saveCurrentSession() -- 1831
		end -- 1831
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1831
		local sig = sessionMilestoneSignature(p) -- 1833
		if lastAutosaveSig == "" then -- 1833
			lastAutosaveSig = sig -- 1835
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1835
			saveCurrentSession() -- 1837
		end -- 1837
	end -- 1837
	local playAct = fe:renderPlay( -- 1840
		frameDt, -- 1840
		p, -- 1840
		input, -- 1840
		stageVp.stageW, -- 1840
		stageVp.stageH -- 1840
	) -- 1840
	if playAct.type == "tutorialResetStep" then -- 1840
		local ____opt_159 = p.tutorialDirector -- 1840
		if ____opt_159 ~= nil then -- 1840
			____opt_159:resetStep(p) -- 1842
		end -- 1842
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1843
	elseif playAct.type == "tutorialSkipStep" then -- 1843
		local ____opt_161 = p.tutorialDirector -- 1843
		if ____opt_161 ~= nil then -- 1843
			____opt_161:skipStep(p) -- 1845
		end -- 1845
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1846
	elseif playAct.type == "start" then -- 1846
		input:clearTransient(true) -- 1848
		if clearSessionForRestart() then -- 1848
			enterPlayRoom( -- 1849
				officialStartIndex(), -- 1849
				"official", -- 1849
				true -- 1849
			) -- 1849
		end -- 1849
	elseif playAct.type == "toTitle" then -- 1849
		fe.menus:refreshSaveSlots() -- 1851
		fe.audio:stopRoomTransient() -- 1852
		trimUnusedCache() -- 1853
		fe.menus:resetInput() -- 1854
		fe.screen = "title" -- 1855
		input:clearTransient(true) -- 1856
	end -- 1856
end -- 1856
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
pendingWinSizeSaveTimer = -1 -- 62
startupNoticeShown = false -- 63
lastSafeSig = "" -- 64
safeProbeTimer = 0 -- 65
saveStorageReadonly = false -- 67
saveFailedOnce = false -- 69
profileBackup = "" -- 71
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 72
local function isReleaseBuild() -- 108
	return isReleaseMode() -- 109
end -- 108
local function handleBackButton() -- 198
	if fe == nil then -- 198
		return -- 200
	end -- 200
	if fe.screen == "splash" then -- 200
		fe.menus:resetSplash() -- 203
		fe.screen = "title" -- 204
		fe.menus:resetInput() -- 205
		return -- 206
	end -- 206
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 206
		fe.menus:triggerBack() -- 209
		return -- 210
	end -- 210
	if fe.screen == "title" then -- 210
		if not canQuitApp() then -- 210
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 214
			return -- 215
		end -- 215
		if appClock - lastBackPressClock <= 2 then -- 215
			quitGame() -- 218
		else -- 218
			lastBackPressClock = appClock -- 220
			fe:showToast("再按一次返回退出游戏", 2) -- 221
		end -- 221
		return -- 223
	end -- 223
	if fe.screen == "play" and play ~= nil then -- 223
		if play.escortFailed then -- 223
			fe.audio:stopRoomTransient() -- 227
			fe.menus:resetInput() -- 228
			fe.screen = "title" -- 229
			if input ~= nil then -- 229
				input:clearTransient(true) -- 230
			end -- 230
			return -- 231
		end -- 231
		if fe.roguelikeUi:isLedgerOpen() then -- 231
			fe.roguelikeUi:closeLedger() -- 234
			return -- 235
		end -- 235
		if play.paused then -- 235
			fe.menus:triggerBack() -- 238
			return -- 239
		end -- 239
		if play.craftBench.active then -- 239
			play:closeCraftBench() -- 242
			return -- 243
		end -- 243
		play.paused = true -- 245
		play:cancelBottleAim(input) -- 246
		saveCurrentSession() -- 247
		fe.menus:openPause() -- 248
		if input ~= nil then -- 248
			input:clearTransient(true) -- 249
		end -- 249
	end -- 249
end -- 198
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 258
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 260
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 260
		quitGame() -- 262
		return -- 263
	end -- 263
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 266
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 266
		fe.screen = "play" -- 268
	end -- 268
	if fe.screen == "splash" then -- 268
		fe.menus:resetSplash() -- 271
		fe.screen = "title" -- 272
		fe.menus:focusQuit("title") -- 273
		fe:showToast( -- 274
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 274
			2.6 -- 274
		) -- 274
		return -- 275
	end -- 275
	if fe.screen == "play" and play ~= nil then -- 275
		if fe.roguelikeUi:isLedgerOpen() then -- 275
			fe.roguelikeUi:closeLedger() -- 279
		end -- 279
		if not play.paused then -- 279
			if play.craftBench.active then -- 279
				play:closeCraftBench() -- 283
			end -- 283
			play.paused = true -- 285
			play:cancelBottleAim(input) -- 286
			local saved = saveCurrentSession() -- 287
			fe.menus:openPause() -- 288
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 289
			if input ~= nil then -- 289
				input:clearTransient(true) -- 290
			end -- 290
			syncPowerMode() -- 291
			fe:showToast( -- 292
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 292
				3 -- 292
			) -- 292
			return -- 293
		end -- 293
		fe.menus:focusQuit("play") -- 295
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 296
		fe:showToast( -- 297
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 297
			2.6 -- 297
		) -- 297
		return -- 298
	end -- 298
	if fe.screen == "title" then -- 298
		fe.menus:focusQuit("title") -- 301
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 302
		fe:showToast( -- 303
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 303
			2.6 -- 303
		) -- 303
		return -- 304
	end -- 304
	fe.screen = "title" -- 306
	fe.menus:focusQuit("title") -- 307
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 308
	fe:showToast( -- 309
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 309
		2.6 -- 309
	) -- 309
end -- 258
function ____exports.start(parent, _initialMode, startScreen) -- 698
	if _initialMode == nil then -- 698
		_initialMode = 1 -- 698
	end -- 698
	if startScreen == nil then -- 698
		startScreen = "title" -- 698
	end -- 698
	root = parent -- 699
	ensureSaveLayout() -- 703
	saveStorageReadonly = not probeSaveStorage() -- 704
	local loaded = loadSave() -- 705
	profile = loaded.state -- 706
	profileStatus = loaded.status -- 707
	profileDetail = loaded.detail -- 708
	profileBackup = loaded.backup -- 709
	fe = __TS__New(WatchFrontend, parent) -- 710
	fe.screen = startScreen -- 711
	if startScreen == "splash" then -- 711
		fe.menus:resetSplash() -- 713
	end -- 713
	fe.menus:setArchiveState(profile) -- 715
	fe.menus:refreshSaveSlots() -- 716
	refreshSaveHealth() -- 717
	fe:setVisible(true) -- 718
	input = __TS__New(Input) -- 720
	fe.audio:applyUserVolumes(input.settings) -- 721
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 722
	if input.settings.muted then -- 722
		fe.audio:setAllMuted(true) -- 724
	end -- 724
	fe.menus.onToggleFullscreen = function() -- 726
		toggleFullscreen() -- 727
	end -- 726
	fe.menus.onClearAllSaves = function() -- 729
		clearAllSaveData() -- 730
	end -- 729
	fe.menus.onViewportSettingsChanged = function() -- 732
		applySize() -- 733
	end -- 732
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 732
		do -- 732
			pcall(function() -- 732
				if input.settings.fullscreen then -- 732
					if not App.fullScreen then -- 732
						App.fullScreen = true -- 740
					end -- 740
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 740
					local curSize = App.winSize -- 743
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 743
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 746
					end -- 746
				end -- 746
			end) -- 746
		end -- 746
	end -- 746
	windowFocused = true -- 753
	lastAppliedIdle = nil -- 754
	startupNoticeShown = false -- 755
	syncPowerMode() -- 756
	input:attach( -- 757
		parent, -- 757
		{ -- 757
			onFirstUserGesture = function() -- 758
				onFirstUserGesture() -- 759
			end, -- 758
			onToggleFullscreen = function() -- 761
				toggleFullscreen() -- 762
			end, -- 761
			onKeyDownEvent = function(____, key) -- 764
				if input == nil then -- 764
					return -- 766
				end -- 766
				local kbmActive = input:isKbmMode() -- 768
				local modeLocked = input:isModeLocked() -- 769
				local allowKbmGameplay = kbmActive or not modeLocked -- 770
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 771
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 772
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 772
					if not allowKbmGameplay then -- 772
						return -- 777
					end -- 777
					if key == "1" or key == "2" or key == "3" then -- 777
						input:requestPickRoom(__TS__Number(key)) -- 780
						return -- 781
					end -- 781
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 781
						play:toggleArtifactWeapon() -- 784
						return -- 785
					end -- 785
				end -- 785
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 785
					if allowKbmGameplay then -- 785
						fe.menus:onKeyEvent(key) -- 790
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 790
						fe.menus:onKeyEvent(key) -- 795
					end -- 795
				end -- 795
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 795
					if key == "E" then -- 795
						input.interact.pressed = true -- 800
					elseif key == "Space" then -- 800
						input.jump.pressed = true -- 802
					elseif key == "Escape" then -- 802
						input.pause.pressed = true -- 804
					end -- 804
				end -- 804
			end -- 764
		} -- 764
	) -- 764
	parent:gslot( -- 811
		"AppChange", -- 811
		function(settingName) -- 811
			if settingName == "Size" then -- 811
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 813
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 814
				if curW > 0 and curH > 0 then -- 814
					viewW = curW -- 816
					viewH = curH -- 817
					applySize() -- 818
				end -- 818
				if input ~= nil and isDesktopNative() then -- 818
					pendingWinSizeSaveTimer = 0.45 -- 821
				end -- 821
				return -- 823
			end -- 823
			if input == nil or not isDesktopNative() then -- 823
				return -- 826
			end -- 826
			if settingName == "FullScreen" then -- 826
				do -- 826
					pcall(function() -- 826
						input.settings.fullscreen = App.fullScreen -- 830
						saveControlSettings(input.settings) -- 831
					end) -- 831
				end -- 831
			end -- 831
		end -- 811
	) -- 811
	parent:gslot( -- 839
		"AppEvent", -- 839
		function(eventType, payload) -- 839
			if eventType == "BackButton" then -- 839
				handleBackButton() -- 841
				return -- 842
			end -- 842
			if eventType == "LowMemory" then -- 842
				trimUnusedCache() -- 845
				return -- 846
			end -- 846
			if eventType == "WindowClose" then -- 846
				handleWindowClose(type(payload) == "number" and payload or nil) -- 849
				return -- 850
			end -- 850
			if eventType == "Quit" or eventType == "Shutdown" then -- 850
				flushProfile() -- 853
				saveCurrentSession() -- 854
				if input ~= nil then -- 854
					input:clearTransient(false) -- 855
				end -- 855
				return -- 856
			end -- 856
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 856
				windowFocused = false -- 859
				if play ~= nil and play.craftBench.active then -- 859
					play:closeCraftBench() -- 861
				end -- 861
				flushProfile() -- 863
				saveCurrentSession() -- 864
				if input ~= nil then -- 864
					input:clearTransient(true) -- 865
				end -- 865
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 865
					play.paused = true -- 867
					play:cancelBottleAim(input) -- 868
					fe.menus:openPause() -- 869
				end -- 869
				if fe ~= nil then -- 869
					fe.audio:setAppSuspended(true) -- 872
				end -- 872
				syncPowerMode() -- 874
				return -- 875
			end -- 875
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 875
				windowFocused = true -- 878
				if fe ~= nil then -- 878
					fe.audio:setAppSuspended(false) -- 880
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 881
					fe.audio:setPaused(paused) -- 882
				end -- 882
				syncPowerMode() -- 884
				if isMobilePlatform() then -- 884
					safeProbeTimer = 0 -- 886
					refreshViewportIfSafeChanged() -- 887
				end -- 887
			end -- 887
		end -- 839
	) -- 839
	viewW = View.size.width -- 892
	viewH = View.size.height -- 893
	applySize() -- 894
	local reg = _G.package.loaded -- 897
	reg["watch.input"] = input -- 898
	reg["watch.touch"] = input:getTouchRouter() -- 899
	reg["watch.gamepad"] = input:getGamepadRouter() -- 900
	reg["watch.fe"] = { -- 901
		setScreen = function(sc) -- 902
			if fe == nil then -- 902
				return -- 904
			end -- 904
			clock:reset() -- 906
			fe.screen = sc -- 907
			if sc == "splash" then -- 907
				fe.menus:resetSplash() -- 909
			elseif sc == "chapters" then -- 909
				fe.menus:setArchiveState(profile) -- 911
				fe.menus:openChapters() -- 912
			elseif sc == "epilogue" then -- 912
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 914
			elseif sc == "history" then -- 914
				fe.menus:openHistory(false) -- 919
			else -- 919
				fe.menus:resetInput() -- 921
			end -- 921
			if sc == "play" then -- 921
				ensurePlay() -- 924
			end -- 924
		end, -- 902
		jumpRoom = function(keyOrIdx) -- 927
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 928
			if idx >= 0 and idx < #ROOMS then -- 928
				enterPlayRoom(idx, "debug") -- 930
			end -- 930
		end, -- 927
		getPlay = function() return play end, -- 933
		getFrontend = function() return fe end, -- 934
		startStory = function(seed) -- 936
			enterPlayRoom( -- 937
				officialStartIndex(), -- 937
				"official", -- 937
				true, -- 937
				seed -- 937
			) -- 937
			return play -- 938
		end, -- 936
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 941
			enterPlayRoom( -- 942
				idx, -- 942
				"chapter", -- 942
				false, -- 942
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 942
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 943
				gatePreset -- 943
			) -- 943
			return play -- 944
		end, -- 941
		startTutorial = function() return startTutorialStage() end, -- 947
		getStoryRun = function() return storyRun end, -- 948
		getProfilePending = function() return profilePending() end, -- 949
		flushProfileNow = function() return flushProfile() end, -- 950
		getProfile = function() return profile end, -- 952
		getProfileStatus = function() return profileStatus end, -- 953
		getProfileDetail = function() return profileDetail end, -- 954
		useTestSave = function(name) -- 955
			setSaveFile(name) -- 956
			setSessionFile(name == "" and "" or name .. ".session") -- 957
			clearProfilePending() -- 958
			local loaded = loadSave() -- 959
			profile = loaded.state -- 960
			profileStatus = loaded.status -- 961
			profileDetail = loaded.detail -- 962
			if fe ~= nil then -- 962
				fe.menus:setArchiveState(profile) -- 963
			end -- 963
			if fe ~= nil then -- 963
				fe.menus:refreshSaveSlots() -- 964
			end -- 964
		end, -- 955
		useTestSession = function(name) -- 966
			setSessionFile(name) -- 967
			if fe ~= nil then -- 967
				fe.menus:refreshSaveSlots() -- 968
			end -- 968
		end, -- 966
		getSessionFile = getSessionFile, -- 970
		hasSessionSave = hasSessionSave, -- 971
		saveSessionNow = function() return saveCurrentSession() end, -- 972
		clearSessionNow = function() -- 973
			local ok = clearSession() -- 974
			if fe ~= nil then -- 974
				fe.menus:refreshSaveSlots() -- 975
			end -- 975
			return ok -- 976
		end, -- 973
		continueStory = function() return continueOfficialStory() end, -- 978
		listSaveSlots = function() return listSaveSlots() end, -- 979
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 980
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 981
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 982
		clearAllSavesNow = function() return clearAllSaveData() end, -- 983
		getSaveStorageWritable = function() return not saveStorageReadonly end, -- 984
		getSaveFailed = function() return saveFailedOnce end, -- 985
		canSaveSession = function() return canSaveSession() end, -- 986
		saveNow = function() return saveSave(profile) end, -- 987
		getSaveFile = getSaveFile, -- 988
		isRelease = function() return isReleaseBuild() end, -- 989
		getReleaseVersion = function() -- 990
			local ____opt_69 = getReleaseConfig() -- 990
			return ____opt_69 and ____opt_69.version or "dev" -- 990
		end, -- 990
		toggleFullscreen = function() return toggleFullscreen() end, -- 991
		quitGame = function() return quitGame() end, -- 992
		handleBackButton = function() return handleBackButton() end, -- 993
		getViewport = function() return stageVp end, -- 994
		getTargetId = function() return getActiveTarget().id end, -- 995
		getTouchController = function() return input and input:getTouchControls() end, -- 996
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 997
		getGamepad = function() return input and input:getGamepadRouter() end, -- 998
		setGamepadSim = function(state) -- 999
			if input ~= nil then -- 999
				input:setGamepadSim(state) -- 1000
			end -- 1000
		end, -- 999
		injectTouch = function(phase, id, x, y, fromMouse) -- 1002
			if input ~= nil then -- 1002
				input:injectTouch( -- 1003
					phase, -- 1003
					id, -- 1003
					x, -- 1003
					y, -- 1003
					fromMouse -- 1003
				) -- 1003
			end -- 1003
		end, -- 1002
		injectMouseEvent = function(phase, x, y, button) -- 1005
			if input ~= nil then -- 1005
				input:injectMouseEvent(phase, x, y, button) -- 1006
			end -- 1006
		end, -- 1005
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 1008
		setInputMode = function(m) -- 1009
			if input ~= nil then -- 1009
				input:setInputMode(m) -- 1010
			end -- 1010
		end, -- 1009
		setModePref = function(pref) -- 1012
			if input ~= nil then -- 1012
				input:setModePref(pref) -- 1013
			end -- 1013
		end, -- 1012
		applyViewportForTest = function(w, h) -- 1015
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 1015
				testViewportOverride = {w = w, h = h} -- 1017
				viewW = w -- 1018
				viewH = h -- 1019
			else -- 1019
				testViewportOverride = nil -- 1021
				viewW = View.size.width -- 1022
				viewH = View.size.height -- 1023
			end -- 1023
			applySize() -- 1025
			return stageVp -- 1026
		end, -- 1015
		getToast = function() return fe and fe:getToastText() or "" end -- 1028
	} -- 1028
	if startScreen == "play" then -- 1028
		ensurePlay() -- 1032
	end -- 1032
	parent:schedule(function(frameDt) -- 1035
		tick(frameDt) -- 1036
		return false -- 1037
	end) -- 1035
end -- 698
return ____exports -- 698