-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, runWindowClampCheck, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, refreshSaveHealth, noteSaveAttempt, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, isScriptedPhaseLocked, resetGateHpBeforeRetry, hasMuseumInProgress, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, startTutorialStage, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, menuVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastKbmActivitySeq, lastAppliedIdle, pendingWinSizeSaveTimer, suppressWinSizeSaveUntil, startupRequestedWinSize, pendingWindowClampCheck, pendingWindowClampToast, startupNoticeShown, lastSafeSig, safeProbeTimer, saveStorageReadonly, saveFailedOnce, profileBackup -- 1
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
local computeMenuViewport = ____platform.computeMenuViewport -- 14
local computeStageViewport = ____platform.computeStageViewport -- 15
local getReleaseConfig = ____platform.getReleaseConfig -- 16
local isDesktopNative = ____platform.isDesktopNative -- 17
local isMobilePlatform = ____platform.isMobilePlatform -- 18
local isReleaseMode = ____platform.isReleaseMode -- 19
local ____frontend = require("Script.watch.fe.frontend") -- 21
local WatchFrontend = ____frontend.WatchFrontend -- 21
local ____run = require("Script.watch.run") -- 22
local createArchive = ____run.createArchive -- 22
local createRun = ____run.createRun -- 22
local createStoryTalents = ____run.createStoryTalents -- 22
local normalizeLegacyTalent = ____run.normalizeLegacyTalent -- 22
local ____tutorial_stage = require("Script.watch.tutorial_stage") -- 23
local TUTORIAL_ROOM = ____tutorial_stage.TUTORIAL_ROOM -- 23
local ____save = require("Script.watch.save") -- 24
local emptySave = ____save.emptySave -- 25
local loadSave = ____save.loadSave -- 25
local saveSave = ____save.saveSave -- 25
local setSaveFile = ____save.setSaveFile -- 25
local getSaveFile = ____save.getSaveFile -- 25
local markProfilePending = ____save.markProfilePending -- 26
local flushSaveProfile = ____save.flushProfile -- 26
local clearProfilePending = ____save.clearProfilePending -- 26
local profilePending = ____save.profilePending -- 26
local saveSession = ____save.saveSession -- 27
local clearSession = ____save.clearSession -- 27
local hasSessionSave = ____save.hasSessionSave -- 27
local setSessionFile = ____save.setSessionFile -- 27
local getSessionFile = ____save.getSessionFile -- 27
local listSaveSlots = ____save.listSaveSlots -- 28
local loadSlot = ____save.loadSlot -- 28
local saveSlot = ____save.saveSlot -- 28
local deleteSlot = ____save.deleteSlot -- 28
local nowUnixSeconds = ____save.nowUnixSeconds -- 28
local probeSaveStorage = ____save.probeSaveStorage -- 29
local clearAllSaves = ____save.clearAllSaves -- 29
local ensureSaveLayout = ____save.ensureSaveLayout -- 29
local findMostRecentSlot = ____save.findMostRecentSlot -- 29
function safeSigOf(s) -- 84
	return (((((tostring(s.left) .. ",") .. tostring(s.right)) .. ",") .. tostring(s.top)) .. ",") .. tostring(s.bottom) -- 85
end -- 85
function trimUnusedCache() -- 88
	do -- 88
		pcall(function() -- 88
			Cache:removeUnused() -- 90
		end) -- 90
	end -- 90
	if fe ~= nil then -- 90
		fe.audio:prewarmUiAudio() -- 94
	end -- 94
end -- 94
function refreshViewportIfSafeChanged() -- 97
	if root == nil or viewW <= 0 or viewH <= 0 then -- 97
		return -- 99
	end -- 99
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 101
	local sig = safeSigOf(probe.safe) -- 102
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 102
		applySize() -- 110
	end -- 110
end -- 110
function randomRunSeed() -- 114
	return math.max( -- 115
		1, -- 115
		math.floor(math.abs(App.rand)) % 2147483646 -- 115
	) -- 115
end -- 115
function runWindowClampCheck(frameDt) -- 131
	if pendingWindowClampCheck < 0 then -- 131
		return -- 133
	end -- 133
	pendingWindowClampCheck = pendingWindowClampCheck - frameDt -- 135
	if pendingWindowClampCheck > 0 then -- 135
		return -- 137
	end -- 137
	pendingWindowClampCheck = -1 -- 139
	local req = startupRequestedWinSize -- 140
	startupRequestedWinSize = nil -- 141
	if req == nil then -- 141
		return -- 143
	end -- 143
	do -- 143
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 143
			if App.fullScreen then -- 143
				return true -- 147
			end -- 147
			local ws = App.winSize -- 149
			if ws.width < 640 or ws.height < 360 then -- 149
				return true -- 151
			end -- 151
			local actualW = math.floor(ws.width + 0.5) -- 153
			local actualH = math.floor(ws.height + 0.5) -- 154
			if actualW < req.w * 0.85 or actualH < req.h * 0.85 then -- 154
				if input ~= nil then -- 154
					input.settings.winWidth = actualW -- 157
					input.settings.winHeight = actualH -- 158
					saveControlSettings(input.settings) -- 159
				end -- 159
				pendingWindowClampToast = "窗口已按当前屏幕适配尺寸" -- 161
			end -- 161
		end) -- 161
		if ____try and ____hasReturned then -- 161
			return ____returnValue -- 145
		end -- 145
	end -- 145
end -- 145
function syncPowerMode() -- 196
	if not isDesktopNative() then -- 196
		return -- 198
	end -- 198
	local audioFadingOut = fe ~= nil and fe.audio:isSuspendFadingOut() -- 202
	local wantIdle = not windowFocused and not audioFadingOut -- 203
	if lastAppliedIdle == wantIdle then -- 203
		return -- 205
	end -- 205
	lastAppliedIdle = wantIdle -- 207
	do -- 207
		pcall(function() -- 207
			App.idled = wantIdle -- 209
		end) -- 209
	end -- 209
end -- 209
function onFirstUserGesture() -- 215
	if audioUnlocked or fe == nil then -- 215
		return -- 217
	end -- 217
	audioUnlocked = true -- 219
	fe.audio:unlockAndResyncAfterGesture() -- 220
end -- 220
function toggleFullscreen() -- 223
	if not canToggleFullscreen() then -- 223
		return false -- 225
	end -- 225
	do -- 225
		local function ____catch() -- 225
			return true, false -- 238
		end -- 238
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 238
			local next = not App.fullScreen -- 228
			suppressWinSizeSaveUntil = appClock + 1 -- 229
			pendingWinSizeSaveTimer = -1 -- 230
			App.fullScreen = next -- 231
			if input ~= nil then -- 231
				input.settings.fullscreen = next -- 233
				saveControlSettings(input.settings) -- 234
			end -- 234
			return true, next -- 236
		end) -- 236
		if not ____try then -- 236
			____hasReturned, ____returnValue = ____catch() -- 236
		end -- 236
		if ____hasReturned then -- 236
			return ____returnValue -- 227
		end -- 227
	end -- 227
end -- 227
function slotDisplayName(slot) -- 242
	if slot == "auto" then -- 242
		return "自动存档" -- 243
	end -- 243
	if slot == 1 then -- 243
		return "档案一" -- 244
	end -- 244
	if slot == 2 then -- 244
		return "档案二" -- 245
	end -- 245
	return "档案三" -- 246
end -- 246
function quitGame(saveBeforeQuit) -- 249
	if saveBeforeQuit == nil then -- 249
		saveBeforeQuit = true -- 249
	end -- 249
	flushProfile() -- 250
	if saveBeforeQuit then -- 250
		saveCurrentSession() -- 251
	end -- 251
	if input ~= nil and isDesktopNative() then -- 251
		do -- 251
			pcall(function() -- 251
				input.settings.fullscreen = App.fullScreen -- 254
				if not App.fullScreen then -- 254
					local ws = App.winSize -- 256
					if ws.width >= 640 and ws.height >= 360 then -- 256
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 258
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 259
					end -- 259
				end -- 259
				saveControlSettings(input.settings) -- 262
			end) -- 262
		end -- 262
	end -- 262
	if input ~= nil then -- 262
		input:clearTransient(false) -- 267
	end -- 267
	if fe ~= nil then -- 267
		fe.audio:stopRoomTransient() -- 269
	end -- 269
	if not canQuitApp() then -- 269
		current = 0 -- 273
		play = nil -- 274
		clock:reset() -- 275
		if fe ~= nil then -- 275
			fe.audio:stopRoomTransient() -- 277
			fe.screen = "title" -- 278
			fe.menus:resetInput() -- 279
		end -- 279
		return -- 281
	end -- 281
	App:shutdown() -- 283
end -- 283
function canSaveSession() -- 400
	if fe == nil or play == nil or storyRun == nil then -- 400
		return false -- 402
	end -- 402
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 404
	if fe.screen ~= "play" and not pausedChapters then -- 404
		return false -- 406
	end -- 406
	if storyRun.source ~= "official" or play.run.source ~= "official" or play.run.finished then -- 406
		return false -- 409
	end -- 409
	if play.room.key == "tutorial" or play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 409
		return false -- 412
	end -- 412
	return true -- 414
end -- 414
function clearSessionForRestart(profileSaved) -- 418
	if profileSaved == nil then -- 418
		profileSaved = flushProfile() -- 418
	end -- 418
	if not profileSaved then -- 418
		if fe ~= nil then -- 418
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 420
		end -- 420
		return false -- 421
	end -- 421
	if not clearSession() then -- 421
		if fe ~= nil then -- 421
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 424
		end -- 424
		return false -- 425
	end -- 425
	if fe ~= nil then -- 425
		fe.menus:refreshSaveSlots() -- 427
	end -- 427
	return true -- 428
end -- 428
function exportSessionWithMeta() -- 470
	if play == nil then -- 470
		return nil -- 472
	end -- 472
	local snap = play:exportSession() -- 474
	snap.savedAt = nowUnixSeconds() -- 475
	snap.playSeconds = math.max( -- 476
		0, -- 476
		math.floor(runPlaySeconds) -- 476
	) -- 476
	return snap -- 477
end -- 477
function sessionMilestoneSignature(p) -- 480
	local inv = p.run.inventory -- 481
	local takenCount = 0 -- 482
	for k in pairs(p.run.taken) do -- 483
		if p.run.taken[k] == true then -- 483
			takenCount = takenCount + 1 -- 484
		end -- 484
	end -- 484
	local segCount = 0 -- 486
	for k in pairs(p.run.story.segments) do -- 487
		if p.run.story.segments[k] == true then -- 487
			segCount = segCount + 1 -- 488
		end -- 488
	end -- 488
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 490
end -- 490
function refreshSaveHealth() -- 504
	if fe == nil then -- 504
		return -- 506
	end -- 506
	local warning = saveStorageReadonly and "存档只读：当前无法写入进度，请检查磁盘空间或目录权限" or (saveFailedOnce and "自动存档失败，正在重试…" or "") -- 508
	fe:setSaveWarning(warning) -- 511
end -- 511
function noteSaveAttempt(ok) -- 515
	if ok then -- 515
		if saveFailedOnce then -- 515
			saveFailedOnce = false -- 518
			if fe ~= nil then -- 518
				fe:showToast("存档已恢复", 2.2) -- 519
			end -- 519
		end -- 519
	elseif not saveStorageReadonly then -- 519
		saveFailedOnce = true -- 522
	end -- 522
	refreshSaveHealth() -- 524
end -- 524
function saveCurrentSession() -- 527
	if not canSaveSession() or play == nil then -- 527
		return false -- 529
	end -- 529
	local snap = exportSessionWithMeta() -- 531
	if snap == nil then -- 531
		return false -- 533
	end -- 533
	local ok = saveSession(snap) -- 535
	noteSaveAttempt(ok) -- 536
	play.sessionDirty = not ok -- 537
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 538
	if ok then -- 538
		autosaveTimer = 0 -- 540
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 541
		lastAutosaveSig = sessionMilestoneSignature(play) -- 542
	end -- 542
	if fe ~= nil then -- 542
		fe.menus:refreshSaveSlots() -- 544
	end -- 544
	return ok -- 545
end -- 545
function saveToManualSlot(slot) -- 548
	if not canSaveSession() or play == nil then -- 548
		if fe ~= nil then -- 548
			fe:showToast("当前段落无法手动存档", 2) -- 550
		end -- 550
		return false -- 551
	end -- 551
	local snap = exportSessionWithMeta() -- 553
	if snap == nil then -- 553
		return false -- 555
	end -- 555
	local ok = saveSlot(slot, snap) -- 557
	noteSaveAttempt(ok) -- 558
	if fe ~= nil then -- 558
		fe.menus:refreshSaveSlots() -- 559
	end -- 559
	if ok then -- 559
		if fe ~= nil then -- 559
			fe:showToast( -- 561
				"已保存至" .. slotDisplayName(slot), -- 561
				2 -- 561
			) -- 561
		end -- 561
	else -- 561
		if fe ~= nil then -- 561
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 563
		end -- 563
	end -- 563
	return ok -- 565
end -- 565
function deleteSaveSlotById(slot) -- 568
	local ok = deleteSlot(slot) -- 569
	if fe ~= nil then -- 569
		fe.menus:refreshSaveSlots() -- 570
	end -- 570
	if fe ~= nil then -- 570
		fe:showToast( -- 571
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 571
			2 -- 571
		) -- 571
	end -- 571
	return ok -- 572
end -- 572
function isScriptedPhaseLocked(roomKey, phase) -- 575
	if roomKey == "prologue" or roomKey == "city_night" then -- 575
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" then -- 575
			return true -- 579
		end -- 579
	end -- 579
	if roomKey == "gate" or roomKey == "city_night" then -- 579
		if phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" then -- 579
			return true -- 585
		end -- 585
	end -- 585
	if roomKey == "tower" then -- 585
		return phase == "tower-given" -- 589
	end -- 589
	return false -- 591
end -- 591
function resetGateHpBeforeRetry(p) -- 594
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then -- 594
		local previewHp = p:getGatePreviewHp() -- 597
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp -- 598
	end -- 598
end -- 598
function hasMuseumInProgress() -- 602
	local mp = profile.museumPhase -- 603
	return mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 604
end -- 604
function continueOfficialStory() -- 607
	local slot = findMostRecentSlot() -- 608
	if slot ~= nil then -- 608
		return loadOfficialSlot(slot) -- 610
	end -- 610
	if hasMuseumInProgress() then -- 610
		enterPlayRoom( -- 613
			officialStartIndex(true), -- 613
			"official", -- 613
			true -- 613
		) -- 613
		return play -- 614
	end -- 614
	return nil -- 616
end -- 616
function loadOfficialSlot(slot) -- 619
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 619
		play:confirmEscortRestart() -- 622
		applyRoomTransition(play) -- 623
		if fe ~= nil then -- 623
			fe.screen = "play" -- 624
		end -- 624
		return play -- 625
	end -- 625
	local res = loadSlot(slot) -- 627
	if res.status ~= "ok" or res.state == nil then -- 627
		if fe ~= nil then -- 627
			fe.menus:refreshSaveSlots() -- 629
		end -- 629
		return nil -- 630
	end -- 630
	local s = res.state -- 632
	local idx = roomIndexByKey(s.roomKey) -- 633
	if idx < 0 then -- 633
		return nil -- 635
	end -- 635
	autosaveRetryAt = 0 -- 637
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 638
	autosaveTimer = 0 -- 639
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 640
	lastAutosaveSig = "" -- 641
	storyRun = createRun(s.seed, "official", profile) -- 642
	storyRun.checkpoint = s.checkpoint -- 643
	storyRun.story.route = s.route -- 644
	storyRun.story.hp = s.hp -- 645
	storyRun.story.maxHp = s.maxHp -- 646
	storyRun.story.hpAtGate = s.hpAtGate -- 647
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 648
	storyRun.story.settled = s.settled -- 649
	storyRun.story.phase = s.phase -- 650
	storyRun.story.countTick = s.countTick -- 651
	storyRun.story.phaseTick = s.phaseTick -- 652
	storyRun.story.handTicks = s.handTicks -- 653
	storyRun.story.handDone = s.handDone -- 654
	storyRun.story.lineSaid = s.lineSaid -- 655
	storyRun.story.tied = s.tied -- 656
	storyRun.story.carry = s.carry -- 657
	storyRun.story.escortDone = s.escortDone -- 658
	storyRun.story.craftedWeapon = s.craftedWeapon -- 659
	storyRun.story.equippedWeapon = s.equippedWeapon -- 660
	storyRun.inventory.wood = s.wood -- 661
	storyRun.inventory.bell = s.bell -- 662
	storyRun.inventory.scrap = s.scrap -- 663
	storyRun.inventory.wedge = s.wedge -- 664
	storyRun.inventory.ammo = s.ammo -- 665
	storyRun.inventory.shield = s.shield -- 666
	storyRun.inventory.pass = s.pass -- 667
	storyRun.inventory.quickbelt = s.quickbelt -- 668
	local k = 0 -- 669
	do -- 669
		k = 0 -- 670
		while k < #s.taken do -- 670
			storyRun.taken[s.taken[k + 1]] = true -- 671
			k = k + 1 -- 670
		end -- 670
	end -- 670
	do -- 670
		k = 0 -- 673
		while k < #s.segments do -- 673
			storyRun.story.segments[s.segments[k + 1]] = true -- 674
			k = k + 1 -- 673
		end -- 673
	end -- 673
	if s.campaignRoute ~= nil then -- 673
		storyRun.route = s.campaignRoute -- 677
	end -- 677
	if s.joined ~= nil then -- 677
		storyRun.joined = s.joined -- 680
	end -- 680
	if s.c1Latch ~= nil then -- 680
		storyRun.c1Latch = s.c1Latch -- 683
	end -- 683
	if s.c2Latch ~= nil then -- 683
		storyRun.c2Latch = s.c2Latch -- 686
	end -- 686
	if s.props ~= nil then -- 686
		do -- 686
			k = 0 -- 689
			while k < #s.props do -- 689
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 690
				local pid = parts[1] -- 691
				if pid ~= nil and pid ~= "" then -- 691
					local ____storyRun_props_50 = storyRun.props -- 693
					local ____temp_46 -- 694
					if parts[2] == nil then -- 694
						____temp_46 = true -- 694
					else -- 694
						____temp_46 = parts[2] == "1" -- 694
					end -- 694
					local ____temp_48 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 695
					local ____temp_49 = parts[4] == "1" -- 696
					local ____temp_47 -- 697
					if parts[5] == "1" then -- 697
						____temp_47 = true -- 697
					else -- 697
						____temp_47 = nil -- 697
					end -- 697
					____storyRun_props_50[pid] = {broken = ____temp_46, hp = ____temp_48, wedge = ____temp_49, revealed = ____temp_47} -- 693
				end -- 693
				k = k + 1 -- 689
			end -- 689
		end -- 689
	end -- 689
	local stTalents = createStoryTalents(s.seed) -- 702
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 702
		stTalents.randomState = s.talentSeed -- 704
	end -- 704
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 704
		stTalents.attempt = s.escortAttempt -- 707
	end -- 707
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 707
		stTalents.variant = s.escortVariant -- 710
	end -- 710
	stTalents.deferred = s.talentDeferred == true -- 712
	stTalents.room = s.talentRoom or "" -- 713
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 713
		do -- 713
			k = 0 -- 715
			while k < #s.talentRanks do -- 715
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 716
				local ____temp_51 -- 717
				if parts[1] ~= nil then -- 717
					____temp_51 = normalizeLegacyTalent(parts[1]) -- 717
				else -- 717
					____temp_51 = nil -- 717
				end -- 717
				local norm = ____temp_51 -- 717
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 718
				if norm ~= nil and rk > 0 then -- 718
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 720
				end -- 720
				k = k + 1 -- 715
			end -- 715
		end -- 715
	else -- 715
		stTalents.ranks.vitality = s.talentVitality or 0 -- 725
		stTalents.ranks.focus = s.talentReload or 0 -- 726
		stTalents.ranks.guard = s.talentGuard or 0 -- 727
		stTalents.ranks.salvage = s.talentCraft or 0 -- 728
	end -- 728
	if s.talentOffers ~= nil then -- 728
		do -- 728
			k = 0 -- 731
			while k < #s.talentOffers do -- 731
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 732
				if norm ~= nil then -- 732
					local ____stTalents_offers_52 = stTalents.offers -- 732
					____stTalents_offers_52[#____stTalents_offers_52 + 1] = norm -- 734
				end -- 734
				k = k + 1 -- 731
			end -- 731
		end -- 731
	end -- 731
	storyRun.story.talents = stTalents -- 738
	current = idx -- 739
	clock:reset() -- 740
	if fe ~= nil then -- 740
		fe.screen = "play" -- 742
	end -- 742
	play = nil -- 744
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 745
	local cur = play -- 746
	if cur ~= nil then -- 746
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 746
			cur.cartAxle = s.cartAxle -- 749
			cur.cartDocked = s.cartDocked -- 750
		end -- 750
		if (cur.room.key == "prologue" or cur.room.key == "city_night") and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 750
			cur.phase = "prologue-wake" -- 759
		end -- 759
		if cur.room.key == "gate" or cur.room.key == "city_night" and (string.find(s.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 759
			cur:restoreGateSession(s) -- 762
		end -- 762
		if cur.room.key == "north_road" and s.playerX ~= nil then -- 762
			if s.playerX >= 760 then -- 762
				cur.northCarryDone = true -- 765
			end -- 765
			if s.playerX >= 2460 then -- 765
				cur.northBenchRestDone = true -- 766
			end -- 766
		end -- 766
		if cur.room.key == "village" then -- 766
			if s.hasBottle == true then -- 766
				cur.hasBottle = true -- 769
			end -- 769
			if s.villagePassed == true then -- 769
				cur.passed = true -- 770
			end -- 770
		end -- 770
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 770
			cur.carryOn = true -- 774
			storyRun.story.carry = true -- 775
		end -- 775
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase) -- 777
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then -- 777
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth) -- 779
		end -- 779
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not ((cur.room.key == "gate" or cur.room.key == "city_night") and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then -- 779
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth) -- 784
		end -- 784
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then -- 784
			cur:restoreBracedShield(s.bracedShieldHp) -- 787
		end -- 787
		cur:protectResumeNpcOverlap() -- 789
		cur.cam.x = cur.player.x -- 790
		cur.cam.y = cur.player.y + 46 -- 791
		if fe ~= nil then -- 791
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH) -- 792
		end -- 792
	end -- 792
	return play -- 794
end -- 794
function flushProfile() -- 1151
	local cur = play -- 1152
	local attempted = cur ~= nil and cur.archiveDirty or profilePending() -- 1153
	if cur ~= nil and cur.archiveDirty then -- 1153
		cur.archiveDirty = false -- 1155
		markProfilePending(profile) -- 1156
	end -- 1156
	local ok = flushSaveProfile() -- 1158
	if attempted then -- 1158
		noteSaveAttempt(ok) -- 1160
	end -- 1160
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 1162
	if not ok and cur ~= nil then -- 1162
		cur.archiveDirty = true -- 1164
	end -- 1164
	if fe ~= nil then -- 1164
		fe.menus:setArchiveState(profile) -- 1166
	end -- 1166
	return ok -- 1167
end -- 1167
function flushProfileOnFrame() -- 1170
	if profilePending() and appClock < profileRetryAt then -- 1170
		return false -- 1171
	end -- 1171
	return flushProfile() -- 1172
end -- 1172
function clearFinishedAutosave(p) -- 1175
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 1175
		return -- 1177
	end -- 1177
	if hasSessionSave() then -- 1177
		if not clearSession() then -- 1177
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 1180
			return -- 1181
		end -- 1181
		if fe ~= nil then -- 1181
			fe.menus:refreshSaveSlots() -- 1183
		end -- 1183
	end -- 1183
	finishedAutosaveRetryAt = nil -- 1185
end -- 1185
function officialStartIndex(resume) -- 1194
	if resume == nil then -- 1194
		resume = false -- 1194
	end -- 1194
	if resume and hasMuseumInProgress() then -- 1194
		return math.max( -- 1196
			0, -- 1196
			roomIndexByKey("museum") -- 1196
		) -- 1196
	end -- 1196
	local cn = roomIndexByKey("city_night") -- 1198
	return cn >= 0 and cn or 0 -- 1199
end -- 1199
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 1202
	if roomKey == "gate" or roomKey == "city_night" then -- 1202
		if gatePreset == "injured" then -- 1202
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 1212
		end -- 1212
		return -- 1214
	end -- 1214
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then -- 1214
		targetRun.joined = true -- 1217
		return -- 1218
	end -- 1218
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1218
		targetRun.story.route = "child" -- 1222
		targetRun.story.settled = true -- 1223
		targetRun.story.countTick = 1440 -- 1224
	elseif roomKey == "gatepath" or roomKey == "north_road" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 1224
		targetRun.story.route = "soldier" -- 1227
		targetRun.story.settled = true -- 1228
		targetRun.joined = true -- 1229
		targetRun.story.handDone = true -- 1230
		targetRun.story.tied = true -- 1231
		local ____targetRun_story_97 = targetRun.story -- 1232
		targetRun.story.maxHpAtGate = 3 -- 1232
		____targetRun_story_97.hpAtGate = 3 -- 1232
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1232
			targetRun.story.carry = true -- 1234
		end -- 1234
		if roomKey == "escort4" or roomKey == "escort5" then -- 1234
			targetRun.inventory.wood = 2 -- 1237
			targetRun.inventory.bell = 1 -- 1238
		end -- 1238
		if roomKey == "escort3" or roomKey == "north_road" then -- 1238
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1241
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1242
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1243
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1244
		end -- 1244
	end -- 1244
end -- 1202
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset, zoneIdx) -- 1249
	if source == nil then -- 1249
		source = "debug" -- 1251
	end -- 1251
	if fresh == nil then -- 1251
		fresh = false -- 1252
	end -- 1252
	current = idx -- 1258
	clock:reset() -- 1259
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1259
		fe.audio:setAppSuspended(false) -- 1262
		fe.audio:diagEvent("enter-room-resume:" .. tostring(ROOMS[idx + 1] ~= nil and ROOMS[idx + 1].key or idx)) -- 1263
	end -- 1263
	if fe ~= nil then -- 1263
		fe.screen = "play" -- 1266
	end -- 1266
	play = nil -- 1268
	if fresh or source == "chapter" or storyRun == nil then -- 1268
		storyRun = createRun( -- 1271
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1271
			source, -- 1271
			profile -- 1271
		) -- 1271
		if fresh or source == "official" then -- 1271
			autosaveRetryAt = 0 -- 1273
			autosaveCooldown = 0 -- 1274
			runPlaySeconds = 0 -- 1275
			autosaveTimer = 0 -- 1276
			lastAutosaveSig = "" -- 1277
		end -- 1277
		if source == "chapter" then -- 1277
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1280
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1281
		end -- 1281
	else -- 1281
		storyRun.source = source -- 1284
	end -- 1284
	ensurePlay() -- 1286
	local firstPlay = play -- 1288
	if firstPlay ~= nil then -- 1288
		local key = ROOMS[current + 1].key -- 1290
		if key == "city_night" and zoneIdx ~= nil and zoneIdx > 0 then -- 1290
			firstPlay:applyCityNightZone(zoneIdx) -- 1292
			if fe ~= nil then -- 1292
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1293
			end -- 1293
		elseif key == "north_road" and zoneIdx ~= nil then -- 1293
			firstPlay:applyNorthRoadZone(zoneIdx) -- 1295
			if fe ~= nil then -- 1295
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1296
			end -- 1296
		elseif (key == "prologue" or key == "city_night") and (fresh and source == "official" or source == "chapter") then -- 1296
			firstPlay.phase = "prologue-wake" -- 1299
		end -- 1299
	end -- 1299
	flushProfile() -- 1302
end -- 1302
function startTutorialStage() -- 1306
	clock:reset() -- 1307
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1307
		fe.audio:setAppSuspended(false) -- 1309
		fe.audio:diagEvent("enter-tutorial-resume") -- 1310
	end -- 1310
	if fe ~= nil then -- 1310
		fe.screen = "play" -- 1313
	end -- 1313
	local tutRun = createRun( -- 1315
		20261204, -- 1315
		"tutorial", -- 1315
		createArchive() -- 1315
	) -- 1315
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1316
	local reg = _G.package.loaded -- 1317
	reg["watch.play"] = play -- 1318
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1319
	if fe ~= nil then -- 1319
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1321
	end -- 1321
	return play -- 1323
end -- 1323
function applySize() -- 1326
	if root == nil then -- 1326
		return -- 1328
	end -- 1328
	root.size = Size(viewW, viewH) -- 1330
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1331
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1332
	menuVp = computeMenuViewport(stageVp) -- 1333
	lastSafeSig = safeSigOf(stageVp.safe) -- 1334
	if input ~= nil then -- 1334
		input:setStageViewport(stageVp) -- 1336
	end -- 1336
	if fe ~= nil then -- 1336
		fe:setStagePlacement(stageVp) -- 1339
	end -- 1339
end -- 1339
function syncFrameAdapters(frameDt) -- 1343
	if input == nil then -- 1343
		return -- 1345
	end -- 1345
	local target = input.target -- 1347
	if not target.supportsTouch and not target.supportsGamepad then -- 1347
		return -- 1349
	end -- 1349
	local p = play -- 1351
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1352
	local pausedPlay = isPlayMode and p ~= nil and p.paused -- 1354
	local fullscreenUi = fe ~= nil and fe:shouldUseFullscreenUi(pausedPlay) -- 1355
	local uiVp = fullscreenUi and menuVp or stageVp -- 1356
	local storyTalentBoxes = not fullscreenUi and target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1357
		p, -- 1359
		stageVp.stageW, -- 1359
		stageVp.stageH, -- 1359
		input:isTouchMode() -- 1359
	) or ({}) -- 1359
	local isFs = false -- 1362
	if target:canToggleFullscreen() then -- 1362
		do -- 1362
			local function ____catch() -- 1362
				isFs = false -- 1367
			end -- 1367
			local ____try = pcall(function() -- 1367
				isFs = App.fullScreen -- 1365
			end) -- 1365
			if not ____try then -- 1365
				____catch() -- 1365
			end -- 1365
		end -- 1365
	end -- 1365
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1370
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait and not fullscreenUi -- 1372
	local hudPauseBox = not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and not fe:isMuseumExhibitOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1373
	local tutorialQuick = not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and p.room.key == "tutorial" and p.tutorialGuide ~= nil and p.tutorialGuide.completed ~= true and not p.paused and fe:getTutorialQuickBoxes(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1379
	local ____temp_104 -- 1383
	if not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.reloadOpen and not p.craftBench.active and not p.talentModalActive and not p.escortFailed then -- 1383
		____temp_104 = fe:getJitTipCloseRect(stageVp.stageW, stageVp.stageH) -- 1385
	else -- 1385
		____temp_104 = nil -- 1386
	end -- 1386
	local jitTipClose = ____temp_104 -- 1383
	local ____input_136 = input -- 1387
	local ____input_syncFrame_137 = input.syncFrame -- 1387
	local ____temp_131 = fe ~= nil and fe.screen or "title" -- 1390
	local ____storyRun_132 = storyRun -- 1392
	local ____isPlayMode_107 -- 1393
	if isPlayMode then -- 1393
		____isPlayMode_107 = fe and fe.cam -- 1393
	else -- 1393
		____isPlayMode_107 = nil -- 1393
	end -- 1393
	local ____input_133 = input -- 1394
	local ____temp_108 -- 1395
	if fe ~= nil then -- 1395
		____temp_108 = fe.contract:isAssistHintsEnabled() -- 1395
	else -- 1395
		____temp_108 = true -- 1395
	end -- 1395
	local ____temp_109 -- 1396
	if fe ~= nil then -- 1396
		____temp_109 = fe.audio:isAllMuted() -- 1396
	else -- 1396
		____temp_109 = false -- 1396
	end -- 1396
	local ____isFs_134 = isFs -- 1397
	local ____storyTalentBoxes_135 = storyTalentBoxes -- 1398
	local ____temp_110 -- 1399
	if not fullscreenUi and p and fe then -- 1399
		____temp_110 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1399
	else -- 1399
		____temp_110 = nil -- 1399
	end -- 1399
	local ____fullscreenUi_113 -- 1400
	if fullscreenUi then -- 1400
		____fullscreenUi_113 = nil -- 1400
	else -- 1400
		____fullscreenUi_113 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1400
	end -- 1400
	local ____fullscreenUi_116 -- 1401
	if fullscreenUi then -- 1401
		____fullscreenUi_116 = nil -- 1401
	else -- 1401
		____fullscreenUi_116 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1401
	end -- 1401
	local ____temp_121 -- 1402
	if not fullscreenUi and (p and p.reloadOpen) then -- 1402
		____temp_121 = fe and fe:getReloadWheelLayout() -- 1402
	else -- 1402
		____temp_121 = nil -- 1402
	end -- 1402
	local ____temp_126 -- 1403
	if not fullscreenUi and (p and p.craftBench.active) then -- 1403
		____temp_126 = fe and fe:getCraftBenchSelectedIndex() -- 1403
	else -- 1403
		____temp_126 = nil -- 1403
	end -- 1403
	local ____temp_130 = not fullscreenUi -- 1404
	if ____temp_130 then -- 1404
		local ____temp_129 = fe and fe.roguelikeUi:isLedgerOpen() -- 1404
		if ____temp_129 == nil then -- 1404
			____temp_129 = false -- 1404
		end -- 1404
		____temp_130 = ____temp_129 -- 1404
	end -- 1404
	____input_syncFrame_137(____input_136, { -- 1387
		viewport = uiVp, -- 1388
		mode = 1, -- 1389
		screen = ____temp_131, -- 1390
		play = p, -- 1391
		run = ____storyRun_132, -- 1392
		cam = ____isPlayMode_107, -- 1393
		input = ____input_133, -- 1394
		assistHintsEnabled = ____temp_108, -- 1395
		isMuted = ____temp_109, -- 1396
		isFullscreen = ____isFs_134, -- 1397
		storyTalentBoxes = ____storyTalentBoxes_135, -- 1398
		escortDeathBoxes = ____temp_110, -- 1399
		ledgerBox = ____fullscreenUi_113, -- 1400
		talentToggleBox = ____fullscreenUi_116, -- 1401
		reloadWheelLayout = ____temp_121, -- 1402
		craftSelectedIdx = ____temp_126, -- 1403
		ledgerOpen = ____temp_130, -- 1404
		settingsOpen = settingsOpen, -- 1405
		hudPauseBox = hudPauseBox, -- 1406
		tutorialQuick = tutorialQuick, -- 1407
		jitTipClose = jitTipClose, -- 1408
		dt = frameDt -- 1409
	}) -- 1409
end -- 1409
function renderTouchOverlay() -- 1413
	if input ~= nil then -- 1413
		input:renderOverlay() -- 1414
	end -- 1414
end -- 1414
function tick(frameDt) -- 1417
	appClock = appClock + math.min( -- 1418
		0.05, -- 1418
		math.max(0, frameDt) -- 1418
	) -- 1418
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1419
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1420
	if w ~= viewW or h ~= viewH then -- 1420
		viewW = w -- 1422
		viewH = h -- 1423
		applySize() -- 1424
	elseif isMobilePlatform() then -- 1424
		safeProbeTimer = safeProbeTimer + math.min( -- 1427
			0.1, -- 1427
			math.max(0, frameDt) -- 1427
		) -- 1427
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1427
			safeProbeTimer = 0 -- 1429
			refreshViewportIfSafeChanged() -- 1430
		end -- 1430
	end -- 1430
	if input == nil then -- 1430
		return -- 1434
	end -- 1434
	local prevInputMode = input.inputMode -- 1436
	runWindowClampCheck(frameDt) -- 1437
	syncFrameAdapters(frameDt) -- 1438
	input:update(frameDt) -- 1439
	if input.inputMode ~= prevInputMode then -- 1439
		syncFrameAdapters(0) -- 1442
	end -- 1442
	if input.userInteracted then -- 1442
		onFirstUserGesture() -- 1446
	end -- 1446
	if input.kbmActivitySeq ~= lastKbmActivitySeq then -- 1446
		lastKbmActivitySeq = input.kbmActivitySeq -- 1451
		if not windowFocused then -- 1451
			windowFocused = true -- 1453
			syncPowerMode() -- 1454
		end -- 1454
	end -- 1454
	if fe ~= nil and windowFocused and fe.audio:isAppSuspended() then -- 1454
		local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 1460
		fe.audio:setPaused(pausedNow) -- 1461
		fe.audio:setAppSuspended(false) -- 1462
		fe.audio:diagEvent("watchdog-resume") -- 1463
	end -- 1463
	if pendingWinSizeSaveTimer > 0 then -- 1463
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1466
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1466
			do -- 1466
				pcall(function() -- 1466
					if not App.fullScreen then -- 1466
						local ws = App.winSize -- 1470
						if ws.width >= 640 and ws.height >= 360 then -- 1470
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1472
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1473
							saveControlSettings(input.settings) -- 1474
						end -- 1474
					end -- 1474
				end) -- 1474
			end -- 1474
		end -- 1474
	end -- 1474
	if input.muteTogglePressed and fe ~= nil then -- 1474
		input.muteTogglePressed = false -- 1483
		local muted = fe.audio:toggleAllMuted() -- 1484
		input.settings.muted = muted -- 1485
		saveControlSettings(input.settings) -- 1486
	end -- 1486
	if input.fullscreenTogglePressed then -- 1486
		input.fullscreenTogglePressed = false -- 1489
		toggleFullscreen() -- 1490
	end -- 1490
	syncPowerMode() -- 1492
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1492
		startupNoticeShown = true -- 1494
		local rel = getReleaseConfig() -- 1495
		if saveStorageReadonly then -- 1495
			fe:showToast("本机无法写入存档：进度不会保存，请检查磁盘空间或目录权限", 5) -- 1497
		elseif rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1497
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1499
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1499
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1501
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1501
			fe:showToast((((profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏") .. "（已隔离备份") .. (profileBackup ~= "" and "：" .. profileBackup or "")) .. "，可在游戏设置中清除数据重开）", 5) -- 1503
		elseif pendingWindowClampToast ~= "" then -- 1503
			fe:showToast(pendingWindowClampToast, 3.5) -- 1509
			pendingWindowClampToast = "" -- 1510
		end -- 1510
	elseif pendingWindowClampToast ~= "" and fe ~= nil and fe.screen == "title" and fe:getToastText() == "" then -- 1510
		fe:showToast(pendingWindowClampToast, 3.5) -- 1513
		pendingWindowClampToast = "" -- 1514
	end -- 1514
	if input.artifactTogglePressed then -- 1514
		input.artifactTogglePressed = false -- 1517
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1517
			play:toggleArtifactWeapon() -- 1520
		end -- 1520
	end -- 1520
	if input.bottleCanceled and play ~= nil then -- 1520
		input.bottleCanceled = false -- 1524
		play:cancelBottleAim(input) -- 1525
	end -- 1525
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1525
		if fe:canPickStoryTalent(play) then -- 1525
			play:chooseTalent(input.pickRoom - 1) -- 1532
		end -- 1532
	end -- 1532
	input.pickRoom = 0 -- 1535
	tickFrontend(frameDt) -- 1536
	renderTouchOverlay() -- 1537
end -- 1537
function registerPlay() -- 1541
	local reg = _G.package.loaded -- 1542
	reg["watch.play"] = play -- 1543
	reg["watch.room"] = ROOMS[current + 1].key -- 1544
end -- 1544
function ensurePlay(resume) -- 1548
	if storyRun == nil then -- 1548
		storyRun = createRun(20261124, "debug", profile) -- 1552
	end -- 1552
	finishedAutosaveRetryAt = 0 -- 1554
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1555
	registerPlay() -- 1556
	clock:reset() -- 1557
	if fe ~= nil then -- 1557
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1559
	end -- 1559
end -- 1559
function applyRoomTransition(p) -- 1564
	if p.wantRoom == "" then -- 1564
		return false -- 1566
	end -- 1566
	local key = p.wantRoom -- 1568
	p.wantRoom = "" -- 1569
	if p.room.key == "museum" and key == "prologue" and not p.restartStory then -- 1569
		if (storyRun and storyRun.source) == "chapter" then -- 1569
			flushProfile() -- 1574
			if fe ~= nil then -- 1574
				fe.audio:stopRoomTransient() -- 1576
				fe.menus:setArchiveState(profile) -- 1577
				fe.menus:refreshSaveSlots() -- 1578
				fe.menus:openChapters(roomIndexByKey("museum")) -- 1579
				fe.screen = "chapters" -- 1580
				fe:showToast("番外 · 博物馆西厅观展结束", 2.2) -- 1581
			end -- 1581
			if input ~= nil then -- 1581
				input:clearTransient(true) -- 1583
			end -- 1583
			clock:reset() -- 1584
			return true -- 1585
		end -- 1585
	end -- 1585
	local resolvedKey = p.room.key == "museum" and key == "prologue" and not p.restartStory and (storyRun and storyRun.source) == "official" and roomIndexByKey("city_night") >= 0 and "city_night" or key -- 1588
	local idx = roomIndexByKey(resolvedKey) -- 1592
	if idx < 0 then -- 1592
		return false -- 1594
	end -- 1594
	local profileSaved = flushProfile() -- 1599
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1599
		p.restartStory = false -- 1601
		if fe ~= nil then -- 1601
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1603
			fe.screen = "epilogue" -- 1604
		end -- 1604
		if input ~= nil then -- 1604
			input:clearTransient(true) -- 1606
		end -- 1606
		return true -- 1607
	end -- 1607
	local leaving = p:drainEvents() -- 1609
	if p.restartStory then -- 1609
		local nextSource = storyRun and storyRun.source or "debug" -- 1611
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1612
		storyRun = createRun(nextSeed, nextSource, profile) -- 1613
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1613
		storyRun.story.hp = storyRun.story.maxHp -- 1616
	end -- 1616
	current = idx -- 1618
	trimUnusedCache() -- 1619
	ensurePlay() -- 1620
	local fresh = play -- 1621
	if fresh ~= nil then -- 1621
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then -- 1621
			fresh.phase = "prologue-wake" -- 1624
		end -- 1624
		fresh:adoptEvents(leaving) -- 1626
	end -- 1626
	if not p.restartStory then -- 1626
		saveCurrentSession() -- 1629
	end -- 1629
	clock:reset() -- 1631
	return true -- 1632
end -- 1632
function tickFrontend(frameDt) -- 1635
	if fe == nil or input == nil then -- 1635
		return -- 1637
	end -- 1637
	if fe.screen ~= "play" then -- 1637
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1642
		local ____profilePending_result_156 -- 1643
		if profilePending() then -- 1643
			____profilePending_result_156 = flushProfileOnFrame() -- 1643
		else -- 1643
			____profilePending_result_156 = retryCleanup -- 1643
		end -- 1643
		local resumeCleanup = ____profilePending_result_156 -- 1643
		if resumeCleanup and play ~= nil then -- 1643
			clearFinishedAutosave(play) -- 1645
		end -- 1645
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1647
		input:consumeEdges() -- 1648
		if act.type == "splashDone" then -- 1648
			fe.menus:resetInput() -- 1650
			fe.screen = "title" -- 1651
		elseif act.type == "continue" then -- 1651
			if continueOfficialStory() == nil then -- 1651
				fe:showToast("读取存档失败", 2.2) -- 1654
			end -- 1654
		elseif act.type == "start" or act.type == "replayStory" then -- 1654
			if clearSessionForRestart() then -- 1654
				enterPlayRoom( -- 1657
					officialStartIndex(), -- 1657
					"official", -- 1657
					true -- 1657
				) -- 1657
			end -- 1657
		elseif act.type == "startTutorial" then -- 1657
			startTutorialStage() -- 1659
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1659
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1659
				fe.menus:confirmUnsavedExit(act) -- 1662
			else -- 1662
				enterPlayRoom( -- 1664
					act.roomIndex, -- 1664
					"chapter", -- 1664
					false, -- 1664
					nil, -- 1664
					act.route, -- 1664
					act.gatePreset, -- 1664
					act.zoneIdx -- 1664
				) -- 1664
			end -- 1664
		elseif act.type == "openChapters" then -- 1664
			fe.menus:setArchiveState(profile) -- 1667
			fe.menus:refreshSaveSlots() -- 1668
			fe.menus:openChapters() -- 1669
			fe.screen = "chapters" -- 1670
		elseif act.type == "openControls" then -- 1670
			fe.menus:resetInput() -- 1672
			fe.screen = "controls" -- 1673
		elseif act.type == "openSaves" then -- 1673
			fe.menus:openSaves(false) -- 1675
			fe.screen = "saves" -- 1676
		elseif act.type == "openSettings" then -- 1676
			fe.menus:openSettings() -- 1678
			fe.screen = "settings" -- 1679
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1679
			if loadOfficialSlot(act.slot) ~= nil then -- 1679
				fe:showToast( -- 1682
					"已读取" .. slotDisplayName(act.slot), -- 1682
					2 -- 1682
				) -- 1682
			else -- 1682
				fe:showToast("读取存档失败", 2.2) -- 1684
			end -- 1684
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1684
			deleteSaveSlotById(act.slot) -- 1687
		elseif act.type == "openHistory" then -- 1687
			fe.menus:openHistory(true) -- 1689
			fe.screen = "history" -- 1690
		elseif act.type == "backEpilogue" then -- 1690
			fe.menus:resetInput() -- 1692
			fe.screen = "epilogue" -- 1693
		elseif act.type == "backTitle" then -- 1693
			fe.menus:resetInput() -- 1695
			fe.screen = "title" -- 1696
		elseif act.type == "backPause" then -- 1696
			fe.menus:resetInput() -- 1698
			fe.screen = "play" -- 1699
		elseif act.type == "quit" then -- 1699
			quitGame() -- 1701
		end -- 1701
		return -- 1703
	end -- 1703
	if play == nil then -- 1703
		ensurePlay() -- 1708
	end -- 1708
	if play == nil then -- 1708
		return -- 1711
	end -- 1711
	local p = play -- 1713
	p.aimX = input.mx -- 1715
	p.aimY = input.my -- 1716
	local zoneTap = input.touchZoneTap -- 1718
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1718
		input.touchZoneTap = "" -- 1719
	end -- 1719
	if not p.paused and zoneTap ~= "" then -- 1719
		if zoneTap == "tactical:use" then -- 1719
			p:useTacticalItem() -- 1724
			input.fire.pressed = false -- 1725
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1725
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1727
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1727
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1729
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1729
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1731
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1731
			fe.roguelikeUi:closeLedger() -- 1733
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 1734
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1734
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1736
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1736
			fe:confirmCraftBenchFromTouch(p) -- 1738
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1738
			local cIdx = __TS__ParseInt( -- 1740
				string.sub(zoneTap, 12), -- 1740
				10 -- 1740
			) -- 1740
			if cIdx >= 0 then -- 1740
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1742
			end -- 1742
		elseif zoneTap == "tutorial:reset" and p.room.key == "tutorial" then -- 1742
			local ____opt_159 = p.tutorialDirector -- 1742
			if ____opt_159 ~= nil then -- 1742
				____opt_159:resetStep(p) -- 1745
			end -- 1745
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1746
			input.fire.pressed = false -- 1747
		elseif zoneTap == "tutorial:skip" and p.room.key == "tutorial" then -- 1747
			local ____opt_161 = p.tutorialDirector -- 1747
			if ____opt_161 ~= nil then -- 1747
				____opt_161:skipStep(p) -- 1749
			end -- 1749
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1750
			input.fire.pressed = false -- 1751
		elseif zoneTap == "jit:dismiss" then -- 1751
			local jitKind = fe.jitTip.activeKind -- 1753
			if jitKind == "reload" and not input.settings.reloadTipSeen then -- 1753
				input.settings.reloadTipSeen = true -- 1755
				saveControlSettings(input.settings) -- 1756
			elseif jitKind == "craft" and not input.settings.craftTipSeen then -- 1756
				input.settings.craftTipSeen = true -- 1758
				saveControlSettings(input.settings) -- 1759
			end -- 1759
			fe.jitTip:dismiss() -- 1761
			input.fire.pressed = false -- 1762
		end -- 1762
	end -- 1762
	if not p.paused and p.escortFailed then -- 1762
		local deathAction = "" -- 1768
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1768
			deathAction = "retry" -- 1770
		elseif zoneTap == "escort:title" then -- 1770
			deathAction = "title" -- 1772
		else -- 1772
			if input.navLeft or input.navPrevTab then -- 1772
				fe.roguelikeUi.deathSelected = 0 -- 1775
			elseif input.navRight or input.navNextTab then -- 1775
				fe.roguelikeUi.deathSelected = 1 -- 1777
			end -- 1777
			if input.pause.pressed or input.navBack then -- 1777
				deathAction = "title" -- 1780
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1780
				deathAction = "retry" -- 1782
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1782
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1784
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1784
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1787
			end -- 1787
		end -- 1787
		if deathAction == "retry" then -- 1787
			input:consumeEdges() -- 1791
			p:confirmEscortRestart() -- 1792
			applyRoomTransition(p) -- 1793
			return -- 1794
		end -- 1794
		if deathAction == "title" then -- 1794
			input:consumeEdges() -- 1797
			fe.audio:stopRoomTransient() -- 1798
			fe.menus:resetInput() -- 1799
			fe.screen = "title" -- 1800
			input:clearTransient(true) -- 1801
			return -- 1802
		end -- 1802
		input.pause.pressed = false -- 1804
		input.retry.pressed = false -- 1805
		input.fire.pressed = false -- 1806
	end -- 1806
	if not p.paused and fe:isMuseumExhibitOpen() then -- 1806
		if input.pause.pressed then -- 1806
			fe:closeMuseumExhibit() -- 1811
			input:consumeEdges() -- 1812
			return -- 1813
		end -- 1813
		clock:reset() -- 1815
		fe:renderPlay( -- 1816
			frameDt, -- 1816
			p, -- 1816
			input, -- 1816
			stageVp.stageW, -- 1816
			stageVp.stageH -- 1816
		) -- 1816
		input:consumeEdges() -- 1817
		return -- 1818
	end -- 1818
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1818
		clock:reset() -- 1822
		fe:renderPlay( -- 1823
			frameDt, -- 1823
			p, -- 1823
			input, -- 1823
			stageVp.stageW, -- 1823
			stageVp.stageH -- 1823
		) -- 1823
		input:consumeEdges() -- 1824
		return -- 1825
	end -- 1825
	local offers = p:getStoryTalentOffers() -- 1828
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1828
		if fe.hud.talentSelected >= #offers then -- 1828
			fe.hud.talentSelected = 0 -- 1831
		end -- 1831
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1831
			local idx = __TS__ParseInt( -- 1834
				string.sub(zoneTap, 8), -- 1834
				10 -- 1834
			) -- 1834
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1834
				fe.hud.talentSelected = idx -- 1836
				input.fire.pressed = false -- 1837
			end -- 1837
		else -- 1837
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1840
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1843
			if totalDelta ~= 0 then -- 1843
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1845
				input.talentDelta = 0 -- 1846
			end -- 1846
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1846
				p:chooseTalent(fe.hud.talentSelected) -- 1849
				input.talentConfirm = false -- 1850
				input.fire.pressed = false -- 1851
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1851
				input.fire.pressed = false -- 1854
			end -- 1854
		end -- 1854
	end -- 1854
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1854
		if input.navConfirm then -- 1854
			input.interact.pressed = true -- 1862
		end -- 1862
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1864
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1864
			local profileSaved = flushProfile() -- 1866
			if profileSaved then -- 1866
				clearFinishedAutosave(p) -- 1867
			end -- 1867
			fe.audio:stopRoomTransient() -- 1868
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1869
			fe.screen = "epilogue" -- 1873
			input:clearTransient(true) -- 1874
			input:consumeEdges() -- 1875
			return -- 1876
		end -- 1876
	end -- 1876
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1876
		p:closeCraftBench() -- 1881
		input:consumeEdges() -- 1882
		return -- 1883
	end -- 1883
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1883
		input.pause.pressed = true -- 1886
		input.fire.pressed = false -- 1887
		input.fire.held = false -- 1888
		input.uiPressed = false -- 1889
	end -- 1889
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1889
		p.paused = true -- 1892
		p:cancelBottleAim(input) -- 1893
		saveCurrentSession() -- 1894
		fe.menus:openPause() -- 1895
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 1896
		input:clearTransient(true) -- 1897
		input:consumeEdges() -- 1898
	end -- 1898
	if p.paused then -- 1898
		clock:reset() -- 1903
		local pauseAct = fe:renderPlay( -- 1904
			frameDt, -- 1904
			p, -- 1904
			input, -- 1904
			stageVp.stageW, -- 1904
			stageVp.stageH -- 1904
		) -- 1904
		input:consumeEdges() -- 1905
		if pauseAct.type == "resume" then -- 1905
			p.paused = false -- 1907
		elseif pauseAct.type == "tutorialResetStep" then -- 1907
			p.paused = false -- 1909
			local ____opt_163 = p.tutorialDirector -- 1909
			if ____opt_163 ~= nil then -- 1909
				____opt_163:resetStep(p) -- 1910
			end -- 1910
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1911
		elseif pauseAct.type == "tutorialSkipStep" then -- 1911
			p.paused = false -- 1913
			local ____opt_165 = p.tutorialDirector -- 1913
			if ____opt_165 ~= nil then -- 1913
				____opt_165:skipStep(p) -- 1914
			end -- 1914
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1915
		elseif pauseAct.type == "retry" then -- 1915
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1915
				p:restartEscortRun() -- 1918
				applyRoomTransition(p) -- 1919
			else -- 1919
				resetGateHpBeforeRetry(p) -- 1921
				ensurePlay({checkpoint = p.checkpoint}) -- 1922
			end -- 1922
		elseif pauseAct.type == "openChapters" then -- 1922
			fe.audio:stopRoomTransient() -- 1925
			fe.audio:setPaused(false) -- 1926
			fe.menus:setArchiveState(profile) -- 1927
			fe.menus:refreshSaveSlots() -- 1928
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or nil) -- 1929
			fe.menus:openChapters(current, p.storyRoute, activeZone) -- 1934
			fe.screen = "chapters" -- 1935
		elseif pauseAct.type == "toggleFullscreen" then -- 1935
			toggleFullscreen() -- 1937
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1937
			saveToManualSlot(pauseAct.slot) -- 1939
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1939
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1939
				fe:showToast( -- 1942
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1942
					2 -- 1942
				) -- 1942
			else -- 1942
				fe:showToast("读取存档失败", 2.2) -- 1944
			end -- 1944
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1944
			deleteSaveSlotById(pauseAct.slot) -- 1947
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1947
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1947
				fe.menus:confirmUnsavedExit(pauseAct) -- 1950
			elseif pauseAct.type == "quit" then -- 1950
				quitGame(false) -- 1952
			else -- 1952
				fe.menus:refreshSaveSlots() -- 1954
				fe.audio:stopRoomTransient() -- 1955
				trimUnusedCache() -- 1956
				fe.menus:resetInput() -- 1957
				fe.screen = "title" -- 1958
			end -- 1958
		end -- 1958
		return -- 1961
	end -- 1961
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1964
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" -- 1965
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then -- 1965
		input:consumeEdges() -- 1969
		if p.room.key == "tutorial" then -- 1969
			local ____opt_167 = p.tutorialDirector -- 1969
			if ____opt_167 ~= nil then -- 1969
				____opt_167:resetStep(p) -- 1971
			end -- 1971
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1972
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then -- 1972
			p:restartEscortRun() -- 1975
			applyRoomTransition(p) -- 1976
		else -- 1976
			resetGateHpBeforeRetry(p) -- 1979
			ensurePlay({checkpoint = p.checkpoint}) -- 1980
		end -- 1980
		return -- 1982
	end -- 1982
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1985
	if worldPromptClick == "tap" then -- 1985
		input.interact.pressed = true -- 1987
		input.interact.held = true -- 1988
		input.frameInteractPressed = true -- 1989
		input.fire.pressed = false -- 1990
		input.fire.held = false -- 1991
	elseif worldPromptClick == "hold" then -- 1991
		if input.uiPressed or input.fire.pressed then -- 1991
			input.interact.pressed = true -- 1994
			input.frameInteractPressed = true -- 1995
		end -- 1995
		input.interact.held = true -- 1997
		input.fire.pressed = false -- 1998
		input.fire.held = false -- 1999
	end -- 1999
	local ____temp_171 = p.room.key == "tutorial" -- 2002
	if ____temp_171 then -- 2002
		local ____opt_169 = p.tutorialGuide -- 2002
		____temp_171 = (____opt_169 and ____opt_169.completed) == true -- 2002
	end -- 2002
	local tutorialDoneModal = ____temp_171 -- 2002
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 2003
	local i = 0 -- 2004
	do -- 2004
		i = 0 -- 2005
		while i < steps do -- 2005
			input:beginStep(i == 0) -- 2006
			p:update(STEP, input) -- 2007
			input:endStep() -- 2008
			if p.wantRoom ~= "" then -- 2008
				break -- 2010
			end -- 2010
			i = i + 1 -- 2005
		end -- 2005
	end -- 2005
	if applyRoomTransition(p) then -- 2005
		return -- 2016
	end -- 2016
	local profileSaved = flushProfileOnFrame() -- 2020
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 2020
		runPlaySeconds = runPlaySeconds + math.min( -- 2022
			0.1, -- 2022
			math.max(0, frameDt) -- 2022
		) -- 2022
		autosaveTimer = autosaveTimer + math.min( -- 2023
			0.1, -- 2023
			math.max(0, frameDt) -- 2023
		) -- 2023
		if autosaveCooldown > 0 then -- 2023
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 2025
		end -- 2025
	end -- 2025
	if p.run.finished then -- 2025
		if profileSaved then -- 2025
			clearFinishedAutosave(p) -- 2029
		end -- 2029
	elseif p.sessionDirty then -- 2029
		if appClock >= autosaveRetryAt then -- 2029
			saveCurrentSession() -- 2031
		end -- 2031
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 2031
		local sig = sessionMilestoneSignature(p) -- 2033
		if lastAutosaveSig == "" then -- 2033
			lastAutosaveSig = sig -- 2035
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 2035
			saveCurrentSession() -- 2037
		end -- 2037
	end -- 2037
	local playAct = fe:renderPlay( -- 2040
		frameDt, -- 2040
		p, -- 2040
		input, -- 2040
		stageVp.stageW, -- 2040
		stageVp.stageH -- 2040
	) -- 2040
	if playAct.type == "tutorialResetStep" then -- 2040
		local ____opt_172 = p.tutorialDirector -- 2040
		if ____opt_172 ~= nil then -- 2040
			____opt_172:resetStep(p) -- 2042
		end -- 2042
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 2043
	elseif playAct.type == "tutorialSkipStep" then -- 2043
		local ____opt_174 = p.tutorialDirector -- 2043
		if ____opt_174 ~= nil then -- 2043
			____opt_174:skipStep(p) -- 2045
		end -- 2045
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 2046
	elseif playAct.type == "start" then -- 2046
		input:clearTransient(true) -- 2048
		if clearSessionForRestart() then -- 2048
			enterPlayRoom( -- 2049
				officialStartIndex(), -- 2049
				"official", -- 2049
				true -- 2049
			) -- 2049
		end -- 2049
	elseif playAct.type == "toTitle" then -- 2049
		fe.menus:refreshSaveSlots() -- 2051
		fe.audio:stopRoomTransient() -- 2052
		trimUnusedCache() -- 2053
		fe.menus:resetInput() -- 2054
		fe.screen = "title" -- 2055
		input:clearTransient(true) -- 2056
	end -- 2056
end -- 2056
profile = emptySave() -- 37
profileStatus = "missing" -- 38
local profileDetail = "" -- 39
current = 0 -- 40
viewW = 0 -- 41
viewH = 0 -- 42
clock = __TS__New(StepClock) -- 46
stageVp = computeStageViewport(1280, 720) -- 47
menuVp = computeMenuViewport(stageVp) -- 49
audioUnlocked = false -- 51
appClock = 0 -- 52
local lastBackPressClock = -10 -- 53
runPlaySeconds = 0 -- 54
autosaveTimer = 0 -- 55
AUTOSAVE_INTERVAL_AFTER_WRITE = 2.5 -- 56
autosaveCooldown = 0 -- 57
autosaveRetryAt = 0 -- 58
profileRetryAt = 0 -- 59
finishedAutosaveRetryAt = 0 -- 61
lastAutosaveSig = "" -- 62
windowFocused = true -- 63
lastKbmActivitySeq = 0 -- 64
pendingWinSizeSaveTimer = -1 -- 66
suppressWinSizeSaveUntil = 0 -- 68
pendingWindowClampCheck = -1 -- 71
pendingWindowClampToast = "" -- 72
startupNoticeShown = false -- 73
lastSafeSig = "" -- 74
safeProbeTimer = 0 -- 75
saveStorageReadonly = false -- 77
saveFailedOnce = false -- 79
profileBackup = "" -- 81
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 82
local WINDOW_CLAMP_CHECK_DELAY = 0.5 -- 121
local function scheduleWindowClampCheck(reqW, reqH) -- 123
	if not isDesktopNative() or not canToggleFullscreen() or testViewportOverride ~= nil then -- 123
		return -- 125
	end -- 125
	startupRequestedWinSize = {w = reqW, h = reqH} -- 127
	pendingWindowClampCheck = WINDOW_CLAMP_CHECK_DELAY -- 128
end -- 123
local function isReleaseBuild() -- 168
	return isReleaseMode() -- 169
end -- 168
--- 统一应用「窗口/应用前台焦点」状态：真实 AppEvent 路径与验收模拟共用同一入口，
-- 保证音频挂起/恢复、电源空闲与前台判定只有一份实现。
local function applyWindowFocusState(focused, eventLabel) -- 176
	windowFocused = focused -- 177
	if fe ~= nil then -- 177
		if focused then -- 177
			local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 181
			fe.audio:setPaused(pausedNow) -- 182
			fe.audio:setAppSuspended(false) -- 183
			fe.audio:diagEvent(("focusGained(" .. eventLabel) .. ")") -- 184
		else -- 184
			local immediateFreeze = eventLabel == "DidEnterBackground" or not isDesktopNative() and eventLabel == "WillEnterBackground" -- 187
			fe.audio:diagEvent(("focusLost(" .. eventLabel) .. ")") -- 189
			fe.audio:setAppSuspended(true, immediateFreeze) -- 190
		end -- 190
	end -- 190
	syncPowerMode() -- 193
end -- 176
local function handleBackButton() -- 286
	if fe == nil then -- 286
		return -- 288
	end -- 288
	if fe.screen == "splash" then -- 288
		fe.menus:resetSplash() -- 291
		fe.screen = "title" -- 292
		fe.menus:resetInput() -- 293
		return -- 294
	end -- 294
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 294
		fe.menus:triggerBack() -- 297
		return -- 298
	end -- 298
	if fe.screen == "title" then -- 298
		if not canQuitApp() then -- 298
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 302
			return -- 303
		end -- 303
		if appClock - lastBackPressClock <= 2 then -- 303
			quitGame() -- 306
		else -- 306
			lastBackPressClock = appClock -- 308
			fe:showToast("再按一次返回退出游戏", 2) -- 309
		end -- 309
		return -- 311
	end -- 311
	if fe.screen == "play" and play ~= nil then -- 311
		if play.escortFailed then -- 311
			fe.audio:stopRoomTransient() -- 315
			fe.menus:resetInput() -- 316
			fe.screen = "title" -- 317
			if input ~= nil then -- 317
				input:clearTransient(true) -- 318
			end -- 318
			return -- 319
		end -- 319
		if fe.roguelikeUi:isLedgerOpen() then -- 319
			fe.roguelikeUi:closeLedger() -- 322
			return -- 323
		end -- 323
		if play.paused then -- 323
			fe.menus:triggerBack() -- 326
			return -- 327
		end -- 327
		if play.craftBench.active then -- 327
			play:closeCraftBench() -- 330
			return -- 331
		end -- 331
		play.paused = true -- 333
		play:cancelBottleAim(input) -- 334
		saveCurrentSession() -- 335
		fe.menus:openPause() -- 336
		if input ~= nil then -- 336
			input:clearTransient(true) -- 337
		end -- 337
	end -- 337
end -- 286
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 346
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 348
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 348
		quitGame() -- 350
		return -- 351
	end -- 351
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 354
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 354
		fe.screen = "play" -- 356
	end -- 356
	if fe.screen == "splash" then -- 356
		fe.menus:resetSplash() -- 359
		fe.screen = "title" -- 360
		fe.menus:focusQuit("title") -- 361
		fe:showToast( -- 362
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 362
			2.6 -- 362
		) -- 362
		return -- 363
	end -- 363
	if fe.screen == "play" and play ~= nil then -- 363
		if fe.roguelikeUi:isLedgerOpen() then -- 363
			fe.roguelikeUi:closeLedger() -- 367
		end -- 367
		if not play.paused then -- 367
			if play.craftBench.active then -- 367
				play:closeCraftBench() -- 371
			end -- 371
			play.paused = true -- 373
			play:cancelBottleAim(input) -- 374
			local saved = saveCurrentSession() -- 375
			fe.menus:openPause() -- 376
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 377
			if input ~= nil then -- 377
				input:clearTransient(true) -- 378
			end -- 378
			syncPowerMode() -- 379
			fe:showToast( -- 380
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 380
				3 -- 380
			) -- 380
			return -- 381
		end -- 381
		fe.menus:focusQuit("play") -- 383
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 384
		fe:showToast( -- 385
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 385
			2.6 -- 385
		) -- 385
		return -- 386
	end -- 386
	if fe.screen == "title" then -- 386
		fe.menus:focusQuit("title") -- 389
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 390
		fe:showToast( -- 391
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 391
			2.6 -- 391
		) -- 391
		return -- 392
	end -- 392
	fe.screen = "title" -- 394
	fe.menus:focusQuit("title") -- 395
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 396
	fe:showToast( -- 397
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 397
		2.6 -- 397
	) -- 397
end -- 346
--- 清除全部存档（标题/暂停的存档页入口）：隔离备份后删除跨局档案、自动档与三个手动槽。
-- 局内调用时同时放弃当前局回到标题，避免内存里的旧进度被下一次自动存档写回来。
local function clearAllSaveData() -- 435
	clearProfilePending() -- 436
	local ok = clearAllSaves() -- 437
	if not ok then -- 437
		if fe ~= nil then -- 437
			fe:showToast("清除存档失败，请检查目录写权限后重试", 2.8) -- 439
		end -- 439
		return false -- 440
	end -- 440
	profile = emptySave() -- 442
	profileStatus = "missing" -- 443
	profileDetail = "" -- 444
	profileBackup = "" -- 445
	saveFailedOnce = false -- 446
	storyRun = nil -- 447
	play = nil -- 448
	current = 0 -- 449
	runPlaySeconds = 0 -- 450
	autosaveTimer = 0 -- 451
	autosaveRetryAt = 0 -- 452
	autosaveCooldown = 0 -- 453
	lastAutosaveSig = "" -- 454
	finishedAutosaveRetryAt = 0 -- 455
	if fe ~= nil then -- 455
		fe.menus:setArchiveState(profile) -- 457
		fe.menus:refreshSaveSlots() -- 458
		fe.menus:resetInput() -- 459
		fe.screen = "title" -- 460
		fe.audio:stopRoomTransient() -- 461
	end -- 461
	refreshSaveHealth() -- 463
	if input ~= nil then -- 463
		input:clearTransient(true) -- 464
	end -- 464
	trimUnusedCache() -- 465
	if fe ~= nil then -- 465
		fe:showToast("已清除全部存档（备份保留在 backups）", 3.2) -- 466
	end -- 466
	return true -- 467
end -- 435
function ____exports.start(parent, _initialMode, startScreen) -- 797
	if _initialMode == nil then -- 797
		_initialMode = 1 -- 797
	end -- 797
	if startScreen == nil then -- 797
		startScreen = "title" -- 797
	end -- 797
	root = parent -- 798
	ensureSaveLayout() -- 802
	saveStorageReadonly = not probeSaveStorage() -- 803
	local loaded = loadSave() -- 804
	profile = loaded.state -- 805
	profileStatus = loaded.status -- 806
	profileDetail = loaded.detail -- 807
	profileBackup = loaded.backup -- 808
	fe = __TS__New(WatchFrontend, parent) -- 809
	fe.screen = startScreen -- 810
	if startScreen == "splash" then -- 810
		fe.menus:resetSplash() -- 812
	end -- 812
	fe.menus:setArchiveState(profile) -- 814
	fe.menus:refreshSaveSlots() -- 815
	refreshSaveHealth() -- 816
	fe:setVisible(true) -- 817
	input = __TS__New(Input) -- 819
	fe.audio:applyUserVolumes(input.settings) -- 820
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 821
	if input.settings.muted then -- 821
		fe.audio:setAllMuted(true) -- 823
	end -- 823
	fe.menus.onToggleFullscreen = function() -- 825
		toggleFullscreen() -- 826
	end -- 825
	fe.menus.onClearAllSaves = function() -- 828
		clearAllSaveData() -- 829
	end -- 828
	fe.menus.onViewportSettingsChanged = function() -- 831
		applySize() -- 832
	end -- 831
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 831
		do -- 831
			pcall(function() -- 831
				if input.settings.fullscreen then -- 831
					if not App.fullScreen then -- 831
						suppressWinSizeSaveUntil = appClock + 1.2 -- 839
						pendingWinSizeSaveTimer = -1 -- 840
						App.fullScreen = true -- 841
					end -- 841
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 841
					local reqW = input.settings.winWidth -- 844
					local reqH = input.settings.winHeight -- 845
					local curSize = App.winSize -- 846
					if math.abs(curSize.width - reqW) > 2 or math.abs(curSize.height - reqH) > 2 then -- 846
						suppressWinSizeSaveUntil = appClock + 1.2 -- 849
						pendingWinSizeSaveTimer = -1 -- 850
						App.winSize = Size(reqW, reqH) -- 851
						scheduleWindowClampCheck(reqW, reqH) -- 853
					end -- 853
				end -- 853
			end) -- 853
		end -- 853
	end -- 853
	windowFocused = true -- 860
	lastAppliedIdle = nil -- 861
	startupNoticeShown = false -- 862
	syncPowerMode() -- 863
	input:attach( -- 864
		parent, -- 864
		{ -- 864
			onFirstUserGesture = function() -- 865
				onFirstUserGesture() -- 866
			end, -- 865
			onToggleFullscreen = function() -- 868
				toggleFullscreen() -- 869
			end, -- 868
			onKeyDownEvent = function(____, key) -- 871
				if input == nil then -- 871
					return -- 873
				end -- 873
				local kbmActive = input:isKbmMode() -- 875
				local modeLocked = input:isModeLocked() -- 876
				local allowKbmGameplay = kbmActive or not modeLocked -- 877
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 878
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 879
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 879
					if not allowKbmGameplay then -- 879
						return -- 884
					end -- 884
					if key == "1" or key == "2" or key == "3" then -- 884
						input:requestPickRoom(__TS__Number(key)) -- 887
						return -- 888
					end -- 888
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 888
						play:toggleArtifactWeapon() -- 891
						return -- 892
					end -- 892
				end -- 892
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 892
					if allowKbmGameplay then -- 892
						fe.menus:onKeyEvent(key) -- 897
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 897
						fe.menus:onKeyEvent(key) -- 902
					end -- 902
				end -- 902
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 902
					if key == "E" then -- 902
						input.interact.pressed = true -- 907
					elseif key == "Space" then -- 907
						input.jump.pressed = true -- 909
					elseif key == "Escape" then -- 909
						input.pause.pressed = true -- 911
					end -- 911
				end -- 911
			end -- 871
		} -- 871
	) -- 871
	parent:gslot( -- 918
		"AppChange", -- 918
		function(settingName) -- 918
			if settingName == "Size" then -- 918
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 920
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 921
				if curW > 0 and curH > 0 then -- 921
					viewW = curW -- 923
					viewH = curH -- 924
					applySize() -- 925
				end -- 925
				if input ~= nil and isDesktopNative() and appClock >= suppressWinSizeSaveUntil then -- 925
					pendingWinSizeSaveTimer = 0.45 -- 928
				end -- 928
				return -- 930
			end -- 930
			if input == nil or not isDesktopNative() then -- 930
				return -- 933
			end -- 933
			if settingName == "FullScreen" then -- 933
				suppressWinSizeSaveUntil = appClock + 0.8 -- 936
				pendingWinSizeSaveTimer = -1 -- 937
				do -- 937
					pcall(function() -- 937
						input.settings.fullscreen = App.fullScreen -- 939
						saveControlSettings(input.settings) -- 940
					end) -- 940
				end -- 940
			end -- 940
		end -- 918
	) -- 918
	parent:gslot( -- 948
		"AppEvent", -- 948
		function(eventType, payload) -- 948
			if eventType == "BackButton" then -- 948
				handleBackButton() -- 950
				return -- 951
			end -- 951
			if eventType == "LowMemory" then -- 951
				trimUnusedCache() -- 954
				return -- 955
			end -- 955
			if eventType == "WindowClose" then -- 955
				handleWindowClose(type(payload) == "number" and payload or nil) -- 958
				return -- 959
			end -- 959
			if eventType == "Quit" or eventType == "Shutdown" then -- 959
				flushProfile() -- 962
				saveCurrentSession() -- 963
				if input ~= nil then -- 963
					input:clearTransient(false) -- 964
				end -- 964
				if fe ~= nil then -- 964
					fe.audio:flushDiag() -- 965
				end -- 965
				return -- 966
			end -- 966
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 966
				windowFocused = false -- 969
				if play ~= nil and play.craftBench.active then -- 969
					play:closeCraftBench() -- 971
				end -- 971
				flushProfile() -- 973
				saveCurrentSession() -- 974
				if input ~= nil then -- 974
					input:clearTransient(true) -- 975
				end -- 975
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 975
					play.paused = true -- 977
					play:cancelBottleAim(input) -- 978
					fe.menus:openPause() -- 979
					fe.audio:setPaused(true) -- 980
				end -- 980
				applyWindowFocusState(false, eventType) -- 982
				return -- 983
			end -- 983
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" or eventType == "WindowShown" then -- 983
				applyWindowFocusState(true, eventType) -- 986
				if isMobilePlatform() then -- 986
					safeProbeTimer = 0 -- 988
					refreshViewportIfSafeChanged() -- 989
				end -- 989
			end -- 989
		end -- 948
	) -- 948
	viewW = View.size.width -- 994
	viewH = View.size.height -- 995
	applySize() -- 996
	local reg = _G.package.loaded -- 999
	reg["watch.input"] = input -- 1000
	reg["watch.touch"] = input:getTouchRouter() -- 1001
	reg["watch.gamepad"] = input:getGamepadRouter() -- 1002
	reg["watch.fe"] = { -- 1003
		setWindowFocused = function(focused) -- 1005
			applyWindowFocusState(focused, "debug-sim") -- 1006
		end, -- 1005
		setScreen = function(sc) -- 1008
			if fe == nil then -- 1008
				return -- 1010
			end -- 1010
			clock:reset() -- 1012
			fe.screen = sc -- 1013
			if sc == "splash" then -- 1013
				fe.menus:resetSplash() -- 1015
			elseif sc == "chapters" then -- 1015
				fe.menus:setArchiveState(profile) -- 1017
				fe.menus:openChapters() -- 1018
			elseif sc == "epilogue" then -- 1018
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1020
			elseif sc == "history" then -- 1020
				fe.menus:openHistory(false) -- 1025
			else -- 1025
				fe.menus:resetInput() -- 1027
			end -- 1027
			if sc == "play" then -- 1027
				ensurePlay() -- 1030
			end -- 1030
		end, -- 1008
		jumpRoom = function(keyOrIdx) -- 1033
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 1034
			if idx >= 0 and idx < #ROOMS then -- 1034
				enterPlayRoom(idx, "debug") -- 1036
			end -- 1036
		end, -- 1033
		getPlay = function() return play end, -- 1039
		getFrontend = function() return fe end, -- 1040
		startStory = function(seed) -- 1042
			enterPlayRoom( -- 1043
				officialStartIndex(), -- 1043
				"official", -- 1043
				true, -- 1043
				seed -- 1043
			) -- 1043
			return play -- 1044
		end, -- 1042
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 1047
			enterPlayRoom( -- 1048
				idx, -- 1048
				"chapter", -- 1048
				false, -- 1048
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 1048
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 1049
				gatePreset -- 1049
			) -- 1049
			return play -- 1050
		end, -- 1047
		startTutorial = function() return startTutorialStage() end, -- 1053
		getStoryRun = function() return storyRun end, -- 1054
		getProfilePending = function() return profilePending() end, -- 1055
		flushProfileNow = function() return flushProfile() end, -- 1056
		getProfile = function() return profile end, -- 1058
		getProfileStatus = function() return profileStatus end, -- 1059
		getProfileDetail = function() return profileDetail end, -- 1060
		useTestSave = function(name) -- 1061
			setSaveFile(name) -- 1062
			setSessionFile(name == "" and "" or name .. ".session") -- 1063
			clearProfilePending() -- 1064
			local loaded = loadSave() -- 1065
			profile = loaded.state -- 1066
			profileStatus = loaded.status -- 1067
			profileDetail = loaded.detail -- 1068
			if fe ~= nil then -- 1068
				fe.menus:setArchiveState(profile) -- 1069
			end -- 1069
			if fe ~= nil then -- 1069
				fe.menus:refreshSaveSlots() -- 1070
			end -- 1070
		end, -- 1061
		useTestSession = function(name) -- 1072
			setSessionFile(name) -- 1073
			if fe ~= nil then -- 1073
				fe.menus:refreshSaveSlots() -- 1074
			end -- 1074
		end, -- 1072
		getSessionFile = getSessionFile, -- 1076
		hasSessionSave = hasSessionSave, -- 1077
		saveSessionNow = function() return saveCurrentSession() end, -- 1078
		clearSessionNow = function() -- 1079
			local ok = clearSession() -- 1080
			if fe ~= nil then -- 1080
				fe.menus:refreshSaveSlots() -- 1081
			end -- 1081
			return ok -- 1082
		end, -- 1079
		continueStory = function() return continueOfficialStory() end, -- 1084
		listSaveSlots = function() return listSaveSlots() end, -- 1085
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 1086
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 1087
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 1088
		clearAllSavesNow = function() return clearAllSaveData() end, -- 1089
		getSaveStorageWritable = function() return not saveStorageReadonly end, -- 1090
		getSaveFailed = function() return saveFailedOnce end, -- 1091
		canSaveSession = function() return canSaveSession() end, -- 1092
		saveNow = function() return saveSave(profile) end, -- 1093
		getSaveFile = getSaveFile, -- 1094
		isRelease = function() return isReleaseBuild() end, -- 1095
		getReleaseVersion = function() -- 1096
			local ____opt_71 = getReleaseConfig() -- 1096
			return ____opt_71 and ____opt_71.version or "dev" -- 1096
		end, -- 1096
		toggleFullscreen = function() return toggleFullscreen() end, -- 1097
		quitGame = function() return quitGame() end, -- 1098
		handleBackButton = function() return handleBackButton() end, -- 1099
		getViewport = function() return stageVp end, -- 1100
		getTargetId = function() return getActiveTarget().id end, -- 1101
		getTouchController = function() return input and input:getTouchControls() end, -- 1102
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 1103
		getGamepad = function() return input and input:getGamepadRouter() end, -- 1104
		setGamepadSim = function(state) -- 1105
			if input ~= nil then -- 1105
				input:setGamepadSim(state) -- 1106
			end -- 1106
		end, -- 1105
		injectTouch = function(phase, id, x, y, fromMouse) -- 1108
			if input ~= nil then -- 1108
				input:injectTouch( -- 1109
					phase, -- 1109
					id, -- 1109
					x, -- 1109
					y, -- 1109
					fromMouse -- 1109
				) -- 1109
			end -- 1109
		end, -- 1108
		injectMouseEvent = function(phase, x, y, button) -- 1111
			if input ~= nil then -- 1111
				input:injectMouseEvent(phase, x, y, button) -- 1112
			end -- 1112
		end, -- 1111
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 1114
		setInputMode = function(m) -- 1115
			if input ~= nil then -- 1115
				input:setInputMode(m) -- 1116
			end -- 1116
		end, -- 1115
		setModePref = function(pref) -- 1118
			if input ~= nil then -- 1118
				input:setModePref(pref) -- 1119
			end -- 1119
		end, -- 1118
		applyViewportForTest = function(w, h) -- 1121
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 1121
				testViewportOverride = {w = w, h = h} -- 1123
				viewW = w -- 1124
				viewH = h -- 1125
			else -- 1125
				testViewportOverride = nil -- 1127
				viewW = View.size.width -- 1128
				viewH = View.size.height -- 1129
			end -- 1129
			applySize() -- 1131
			return stageVp -- 1132
		end, -- 1121
		getToast = function() return fe and fe:getToastText() or "" end -- 1134
	} -- 1134
	if startScreen == "play" then -- 1134
		ensurePlay() -- 1138
	end -- 1138
	parent:schedule(function(frameDt) -- 1141
		tick(frameDt) -- 1142
		return false -- 1143
	end) -- 1141
end -- 797
return ____exports -- 797