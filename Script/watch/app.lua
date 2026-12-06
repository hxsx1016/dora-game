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
local XIAOMAN_WORLD = ____rooms.XIAOMAN_WORLD -- 3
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
	if play.room.key == "tutorial" or play.room.key == "museum" or (play.room.key == "tower" or play.room.key == "xiaoman_journey") and play.phase == "tower-end" then -- 409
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
	if roomKey == "tower" or roomKey == "xiaoman_journey" then -- 585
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
		if cur.room.key == "village" or cur.room.key == "xiaoman_journey" then -- 766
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
	if roomKey == "xiaoman_journey" or roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1218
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
		elseif key == "xiaoman_journey" and zoneIdx ~= nil then -- 1296
			firstPlay:applyXiaomanJourneyZone(zoneIdx) -- 1298
			if fe ~= nil then -- 1298
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1299
			end -- 1299
		elseif (key == "prologue" or key == "city_night") and (fresh and source == "official" or source == "chapter") then -- 1299
			firstPlay.phase = "prologue-wake" -- 1302
		end -- 1302
	end -- 1302
	flushProfile() -- 1305
end -- 1305
function startTutorialStage() -- 1309
	clock:reset() -- 1310
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1310
		fe.audio:setAppSuspended(false) -- 1312
		fe.audio:diagEvent("enter-tutorial-resume") -- 1313
	end -- 1313
	if fe ~= nil then -- 1313
		fe.screen = "play" -- 1316
	end -- 1316
	local tutRun = createRun( -- 1318
		20261204, -- 1318
		"tutorial", -- 1318
		createArchive() -- 1318
	) -- 1318
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1319
	local reg = _G.package.loaded -- 1320
	reg["watch.play"] = play -- 1321
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1322
	if fe ~= nil then -- 1322
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1324
	end -- 1324
	return play -- 1326
end -- 1326
function applySize() -- 1329
	if root == nil then -- 1329
		return -- 1331
	end -- 1331
	root.size = Size(viewW, viewH) -- 1333
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1334
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1335
	menuVp = computeMenuViewport(stageVp) -- 1336
	lastSafeSig = safeSigOf(stageVp.safe) -- 1337
	if input ~= nil then -- 1337
		input:setStageViewport(stageVp) -- 1339
	end -- 1339
	if fe ~= nil then -- 1339
		fe:setStagePlacement(stageVp) -- 1342
	end -- 1342
end -- 1342
function syncFrameAdapters(frameDt) -- 1346
	if input == nil then -- 1346
		return -- 1348
	end -- 1348
	local target = input.target -- 1350
	if not target.supportsTouch and not target.supportsGamepad then -- 1350
		return -- 1352
	end -- 1352
	local p = play -- 1354
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1355
	local pausedPlay = isPlayMode and p ~= nil and p.paused -- 1357
	local fullscreenUi = fe ~= nil and fe:shouldUseFullscreenUi(pausedPlay) -- 1358
	local uiVp = fullscreenUi and menuVp or stageVp -- 1359
	local storyTalentBoxes = not fullscreenUi and target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1360
		p, -- 1362
		stageVp.stageW, -- 1362
		stageVp.stageH, -- 1362
		input:isTouchMode() -- 1362
	) or ({}) -- 1362
	local isFs = false -- 1365
	if target:canToggleFullscreen() then -- 1365
		do -- 1365
			local function ____catch() -- 1365
				isFs = false -- 1370
			end -- 1370
			local ____try = pcall(function() -- 1370
				isFs = App.fullScreen -- 1368
			end) -- 1368
			if not ____try then -- 1368
				____catch() -- 1368
			end -- 1368
		end -- 1368
	end -- 1368
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1373
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait and not fullscreenUi -- 1375
	local hudPauseBox = not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and not fe:isMuseumExhibitOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1376
	local tutorialQuick = not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and p.room.key == "tutorial" and p.tutorialGuide ~= nil and p.tutorialGuide.completed ~= true and not p.paused and fe:getTutorialQuickBoxes(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1382
	local ____temp_106 -- 1386
	if not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.reloadOpen and not p.craftBench.active and not p.talentModalActive and not p.escortFailed then -- 1386
		____temp_106 = fe:getJitTipCloseRect(stageVp.stageW, stageVp.stageH) -- 1388
	else -- 1388
		____temp_106 = nil -- 1389
	end -- 1389
	local jitTipClose = ____temp_106 -- 1386
	local ____input_138 = input -- 1390
	local ____input_syncFrame_139 = input.syncFrame -- 1390
	local ____temp_133 = fe ~= nil and fe.screen or "title" -- 1393
	local ____storyRun_134 = storyRun -- 1395
	local ____isPlayMode_109 -- 1396
	if isPlayMode then -- 1396
		____isPlayMode_109 = fe and fe.cam -- 1396
	else -- 1396
		____isPlayMode_109 = nil -- 1396
	end -- 1396
	local ____input_135 = input -- 1397
	local ____temp_110 -- 1398
	if fe ~= nil then -- 1398
		____temp_110 = fe.contract:isAssistHintsEnabled() -- 1398
	else -- 1398
		____temp_110 = true -- 1398
	end -- 1398
	local ____temp_111 -- 1399
	if fe ~= nil then -- 1399
		____temp_111 = fe.audio:isAllMuted() -- 1399
	else -- 1399
		____temp_111 = false -- 1399
	end -- 1399
	local ____isFs_136 = isFs -- 1400
	local ____storyTalentBoxes_137 = storyTalentBoxes -- 1401
	local ____temp_112 -- 1402
	if not fullscreenUi and p and fe then -- 1402
		____temp_112 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1402
	else -- 1402
		____temp_112 = nil -- 1402
	end -- 1402
	local ____fullscreenUi_115 -- 1403
	if fullscreenUi then -- 1403
		____fullscreenUi_115 = nil -- 1403
	else -- 1403
		____fullscreenUi_115 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1403
	end -- 1403
	local ____fullscreenUi_118 -- 1404
	if fullscreenUi then -- 1404
		____fullscreenUi_118 = nil -- 1404
	else -- 1404
		____fullscreenUi_118 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1404
	end -- 1404
	local ____temp_123 -- 1405
	if not fullscreenUi and (p and p.reloadOpen) then -- 1405
		____temp_123 = fe and fe:getReloadWheelLayout() -- 1405
	else -- 1405
		____temp_123 = nil -- 1405
	end -- 1405
	local ____temp_128 -- 1406
	if not fullscreenUi and (p and p.craftBench.active) then -- 1406
		____temp_128 = fe and fe:getCraftBenchSelectedIndex() -- 1406
	else -- 1406
		____temp_128 = nil -- 1406
	end -- 1406
	local ____temp_132 = not fullscreenUi -- 1407
	if ____temp_132 then -- 1407
		local ____temp_131 = fe and fe.roguelikeUi:isLedgerOpen() -- 1407
		if ____temp_131 == nil then -- 1407
			____temp_131 = false -- 1407
		end -- 1407
		____temp_132 = ____temp_131 -- 1407
	end -- 1407
	____input_syncFrame_139(____input_138, { -- 1390
		viewport = uiVp, -- 1391
		mode = 1, -- 1392
		screen = ____temp_133, -- 1393
		play = p, -- 1394
		run = ____storyRun_134, -- 1395
		cam = ____isPlayMode_109, -- 1396
		input = ____input_135, -- 1397
		assistHintsEnabled = ____temp_110, -- 1398
		isMuted = ____temp_111, -- 1399
		isFullscreen = ____isFs_136, -- 1400
		storyTalentBoxes = ____storyTalentBoxes_137, -- 1401
		escortDeathBoxes = ____temp_112, -- 1402
		ledgerBox = ____fullscreenUi_115, -- 1403
		talentToggleBox = ____fullscreenUi_118, -- 1404
		reloadWheelLayout = ____temp_123, -- 1405
		craftSelectedIdx = ____temp_128, -- 1406
		ledgerOpen = ____temp_132, -- 1407
		settingsOpen = settingsOpen, -- 1408
		hudPauseBox = hudPauseBox, -- 1409
		tutorialQuick = tutorialQuick, -- 1410
		jitTipClose = jitTipClose, -- 1411
		dt = frameDt -- 1412
	}) -- 1412
end -- 1412
function renderTouchOverlay() -- 1416
	if input ~= nil then -- 1416
		input:renderOverlay() -- 1417
	end -- 1417
end -- 1417
function tick(frameDt) -- 1420
	appClock = appClock + math.min( -- 1421
		0.05, -- 1421
		math.max(0, frameDt) -- 1421
	) -- 1421
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1422
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1423
	if w ~= viewW or h ~= viewH then -- 1423
		viewW = w -- 1425
		viewH = h -- 1426
		applySize() -- 1427
	elseif isMobilePlatform() then -- 1427
		safeProbeTimer = safeProbeTimer + math.min( -- 1430
			0.1, -- 1430
			math.max(0, frameDt) -- 1430
		) -- 1430
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1430
			safeProbeTimer = 0 -- 1432
			refreshViewportIfSafeChanged() -- 1433
		end -- 1433
	end -- 1433
	if input == nil then -- 1433
		return -- 1437
	end -- 1437
	local prevInputMode = input.inputMode -- 1439
	runWindowClampCheck(frameDt) -- 1440
	syncFrameAdapters(frameDt) -- 1441
	input:update(frameDt) -- 1442
	if input.inputMode ~= prevInputMode then -- 1442
		syncFrameAdapters(0) -- 1445
	end -- 1445
	if input.userInteracted then -- 1445
		onFirstUserGesture() -- 1449
	end -- 1449
	if input.kbmActivitySeq ~= lastKbmActivitySeq then -- 1449
		lastKbmActivitySeq = input.kbmActivitySeq -- 1454
		if not windowFocused then -- 1454
			windowFocused = true -- 1456
			syncPowerMode() -- 1457
		end -- 1457
	end -- 1457
	if fe ~= nil and windowFocused and fe.audio:isAppSuspended() then -- 1457
		local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 1463
		fe.audio:setPaused(pausedNow) -- 1464
		fe.audio:setAppSuspended(false) -- 1465
		fe.audio:diagEvent("watchdog-resume") -- 1466
	end -- 1466
	if pendingWinSizeSaveTimer > 0 then -- 1466
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1469
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1469
			do -- 1469
				pcall(function() -- 1469
					if not App.fullScreen then -- 1469
						local ws = App.winSize -- 1473
						if ws.width >= 640 and ws.height >= 360 then -- 1473
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1475
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1476
							saveControlSettings(input.settings) -- 1477
						end -- 1477
					end -- 1477
				end) -- 1477
			end -- 1477
		end -- 1477
	end -- 1477
	if input.muteTogglePressed and fe ~= nil then -- 1477
		input.muteTogglePressed = false -- 1486
		local muted = fe.audio:toggleAllMuted() -- 1487
		input.settings.muted = muted -- 1488
		saveControlSettings(input.settings) -- 1489
	end -- 1489
	if input.fullscreenTogglePressed then -- 1489
		input.fullscreenTogglePressed = false -- 1492
		toggleFullscreen() -- 1493
	end -- 1493
	syncPowerMode() -- 1495
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1495
		startupNoticeShown = true -- 1497
		local rel = getReleaseConfig() -- 1498
		if saveStorageReadonly then -- 1498
			fe:showToast("本机无法写入存档：进度不会保存，请检查磁盘空间或目录权限", 5) -- 1500
		elseif rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1500
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1502
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1502
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1504
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1504
			fe:showToast((((profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏") .. "（已隔离备份") .. (profileBackup ~= "" and "：" .. profileBackup or "")) .. "，可在游戏设置中清除数据重开）", 5) -- 1506
		elseif pendingWindowClampToast ~= "" then -- 1506
			fe:showToast(pendingWindowClampToast, 3.5) -- 1512
			pendingWindowClampToast = "" -- 1513
		end -- 1513
	elseif pendingWindowClampToast ~= "" and fe ~= nil and fe.screen == "title" and fe:getToastText() == "" then -- 1513
		fe:showToast(pendingWindowClampToast, 3.5) -- 1516
		pendingWindowClampToast = "" -- 1517
	end -- 1517
	if input.artifactTogglePressed then -- 1517
		input.artifactTogglePressed = false -- 1520
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1520
			play:toggleArtifactWeapon() -- 1523
		end -- 1523
	end -- 1523
	if input.bottleCanceled and play ~= nil then -- 1523
		input.bottleCanceled = false -- 1527
		play:cancelBottleAim(input) -- 1528
	end -- 1528
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1528
		if fe:canPickStoryTalent(play) then -- 1528
			play:chooseTalent(input.pickRoom - 1) -- 1535
		end -- 1535
	end -- 1535
	input.pickRoom = 0 -- 1538
	tickFrontend(frameDt) -- 1539
	renderTouchOverlay() -- 1540
end -- 1540
function registerPlay() -- 1544
	local reg = _G.package.loaded -- 1545
	reg["watch.play"] = play -- 1546
	reg["watch.room"] = ROOMS[current + 1].key -- 1547
end -- 1547
function ensurePlay(resume) -- 1551
	if storyRun == nil then -- 1551
		storyRun = createRun(20261124, "debug", profile) -- 1555
	end -- 1555
	finishedAutosaveRetryAt = 0 -- 1557
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1558
	registerPlay() -- 1559
	clock:reset() -- 1560
	if fe ~= nil then -- 1560
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1562
	end -- 1562
end -- 1562
function applyRoomTransition(p) -- 1567
	if p.wantRoom == "" then -- 1567
		return false -- 1569
	end -- 1569
	local key = p.wantRoom -- 1571
	p.wantRoom = "" -- 1572
	if p.room.key == "museum" and key == "prologue" and not p.restartStory then -- 1572
		if (storyRun and storyRun.source) == "chapter" then -- 1572
			flushProfile() -- 1577
			if fe ~= nil then -- 1577
				fe.audio:stopRoomTransient() -- 1579
				fe.menus:setArchiveState(profile) -- 1580
				fe.menus:refreshSaveSlots() -- 1581
				fe.menus:openChapters(roomIndexByKey("museum")) -- 1582
				fe.screen = "chapters" -- 1583
				fe:showToast("番外 · 博物馆西厅观展结束", 2.2) -- 1584
			end -- 1584
			if input ~= nil then -- 1584
				input:clearTransient(true) -- 1586
			end -- 1586
			clock:reset() -- 1587
			return true -- 1588
		end -- 1588
	end -- 1588
	local resolvedKey = p.room.key == "museum" and key == "prologue" and not p.restartStory and (storyRun and storyRun.source) == "official" and roomIndexByKey("city_night") >= 0 and "city_night" or key -- 1591
	local idx = roomIndexByKey(resolvedKey) -- 1595
	if idx < 0 then -- 1595
		return false -- 1597
	end -- 1597
	local profileSaved = flushProfile() -- 1602
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1602
		p.restartStory = false -- 1604
		if fe ~= nil then -- 1604
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1606
			fe.screen = "epilogue" -- 1607
		end -- 1607
		if input ~= nil then -- 1607
			input:clearTransient(true) -- 1609
		end -- 1609
		return true -- 1610
	end -- 1610
	local leaving = p:drainEvents() -- 1612
	if p.restartStory then -- 1612
		local nextSource = storyRun and storyRun.source or "debug" -- 1614
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1615
		storyRun = createRun(nextSeed, nextSource, profile) -- 1616
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1616
		storyRun.story.hp = storyRun.story.maxHp -- 1619
	end -- 1619
	local fromCityGateToXiaoman = p.room.key == "city_night" and key == "xiaoman_journey" -- 1621
	local handoffDepth = p.player.depth -- 1622
	current = idx -- 1623
	trimUnusedCache() -- 1624
	ensurePlay() -- 1625
	local fresh = play -- 1626
	if fresh ~= nil then -- 1626
		if fromCityGateToXiaoman then -- 1626
			fresh:placeActorSafely(fresh.player, XIAOMAN_WORLD.gateDoorX + 130, 0, handoffDepth) -- 1630
			fresh.player.facing = 1 -- 1631
			fresh.cam.x = fresh.player.x -- 1632
			fresh.cam.y = fresh.player.y + 46 -- 1633
			if fe ~= nil then -- 1633
				fe.cam:snap(fresh, stageVp.stageW, stageVp.stageH) -- 1634
			end -- 1634
		end -- 1634
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then -- 1634
			fresh.phase = "prologue-wake" -- 1637
		end -- 1637
		fresh:adoptEvents(leaving) -- 1639
	end -- 1639
	if not p.restartStory then -- 1639
		saveCurrentSession() -- 1642
	end -- 1642
	clock:reset() -- 1644
	return true -- 1645
end -- 1645
function tickFrontend(frameDt) -- 1648
	if fe == nil or input == nil then -- 1648
		return -- 1650
	end -- 1650
	if fe.screen ~= "play" then -- 1650
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1655
		local ____profilePending_result_160 -- 1656
		if profilePending() then -- 1656
			____profilePending_result_160 = flushProfileOnFrame() -- 1656
		else -- 1656
			____profilePending_result_160 = retryCleanup -- 1656
		end -- 1656
		local resumeCleanup = ____profilePending_result_160 -- 1656
		if resumeCleanup and play ~= nil then -- 1656
			clearFinishedAutosave(play) -- 1658
		end -- 1658
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1660
		input:consumeEdges() -- 1661
		if act.type == "splashDone" then -- 1661
			fe.menus:resetInput() -- 1663
			fe.screen = "title" -- 1664
		elseif act.type == "continue" then -- 1664
			if continueOfficialStory() == nil then -- 1664
				fe:showToast("读取存档失败", 2.2) -- 1667
			end -- 1667
		elseif act.type == "start" or act.type == "replayStory" then -- 1667
			if clearSessionForRestart() then -- 1667
				enterPlayRoom( -- 1670
					officialStartIndex(), -- 1670
					"official", -- 1670
					true -- 1670
				) -- 1670
			end -- 1670
		elseif act.type == "startTutorial" then -- 1670
			startTutorialStage() -- 1672
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1672
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1672
				fe.menus:confirmUnsavedExit(act) -- 1675
			else -- 1675
				enterPlayRoom( -- 1677
					act.roomIndex, -- 1677
					"chapter", -- 1677
					false, -- 1677
					nil, -- 1677
					act.route, -- 1677
					act.gatePreset, -- 1677
					act.zoneIdx -- 1677
				) -- 1677
			end -- 1677
		elseif act.type == "openChapters" then -- 1677
			fe.menus:setArchiveState(profile) -- 1680
			fe.menus:refreshSaveSlots() -- 1681
			fe.menus:openChapters() -- 1682
			fe.screen = "chapters" -- 1683
		elseif act.type == "openControls" then -- 1683
			fe.menus:resetInput() -- 1685
			fe.screen = "controls" -- 1686
		elseif act.type == "openSaves" then -- 1686
			fe.menus:openSaves(false) -- 1688
			fe.screen = "saves" -- 1689
		elseif act.type == "openSettings" then -- 1689
			fe.menus:openSettings() -- 1691
			fe.screen = "settings" -- 1692
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1692
			if loadOfficialSlot(act.slot) ~= nil then -- 1692
				fe:showToast( -- 1695
					"已读取" .. slotDisplayName(act.slot), -- 1695
					2 -- 1695
				) -- 1695
			else -- 1695
				fe:showToast("读取存档失败", 2.2) -- 1697
			end -- 1697
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1697
			deleteSaveSlotById(act.slot) -- 1700
		elseif act.type == "openHistory" then -- 1700
			fe.menus:openHistory(true) -- 1702
			fe.screen = "history" -- 1703
		elseif act.type == "backEpilogue" then -- 1703
			fe.menus:resetInput() -- 1705
			fe.screen = "epilogue" -- 1706
		elseif act.type == "backTitle" then -- 1706
			fe.menus:resetInput() -- 1708
			fe.screen = "title" -- 1709
		elseif act.type == "backPause" then -- 1709
			fe.menus:resetInput() -- 1711
			fe.screen = "play" -- 1712
		elseif act.type == "quit" then -- 1712
			quitGame() -- 1714
		end -- 1714
		return -- 1716
	end -- 1716
	if play == nil then -- 1716
		ensurePlay() -- 1721
	end -- 1721
	if play == nil then -- 1721
		return -- 1724
	end -- 1724
	local p = play -- 1726
	p.aimX = input.mx -- 1728
	p.aimY = input.my -- 1729
	local zoneTap = input.touchZoneTap -- 1731
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1731
		input.touchZoneTap = "" -- 1732
	end -- 1732
	if not p.paused and zoneTap ~= "" then -- 1732
		if zoneTap == "tactical:use" then -- 1732
			p:useTacticalItem() -- 1737
			input.fire.pressed = false -- 1738
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1738
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1740
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1740
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1742
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1742
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1744
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1744
			fe.roguelikeUi:closeLedger() -- 1746
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 1747
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1747
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1749
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1749
			fe:confirmCraftBenchFromTouch(p) -- 1751
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1751
			local cIdx = __TS__ParseInt( -- 1753
				string.sub(zoneTap, 12), -- 1753
				10 -- 1753
			) -- 1753
			if cIdx >= 0 then -- 1753
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1755
			end -- 1755
		elseif zoneTap == "tutorial:reset" and p.room.key == "tutorial" then -- 1755
			local ____opt_163 = p.tutorialDirector -- 1755
			if ____opt_163 ~= nil then -- 1755
				____opt_163:resetStep(p) -- 1758
			end -- 1758
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1759
			input.fire.pressed = false -- 1760
		elseif zoneTap == "tutorial:skip" and p.room.key == "tutorial" then -- 1760
			local ____opt_165 = p.tutorialDirector -- 1760
			if ____opt_165 ~= nil then -- 1760
				____opt_165:skipStep(p) -- 1762
			end -- 1762
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1763
			input.fire.pressed = false -- 1764
		elseif zoneTap == "jit:dismiss" then -- 1764
			local jitKind = fe.jitTip.activeKind -- 1766
			if jitKind == "reload" and not input.settings.reloadTipSeen then -- 1766
				input.settings.reloadTipSeen = true -- 1768
				saveControlSettings(input.settings) -- 1769
			elseif jitKind == "craft" and not input.settings.craftTipSeen then -- 1769
				input.settings.craftTipSeen = true -- 1771
				saveControlSettings(input.settings) -- 1772
			end -- 1772
			fe.jitTip:dismiss() -- 1774
			input.fire.pressed = false -- 1775
		end -- 1775
	end -- 1775
	if not p.paused and p.escortFailed then -- 1775
		local deathAction = "" -- 1781
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1781
			deathAction = "retry" -- 1783
		elseif zoneTap == "escort:title" then -- 1783
			deathAction = "title" -- 1785
		else -- 1785
			if input.navLeft or input.navPrevTab then -- 1785
				fe.roguelikeUi.deathSelected = 0 -- 1788
			elseif input.navRight or input.navNextTab then -- 1788
				fe.roguelikeUi.deathSelected = 1 -- 1790
			end -- 1790
			if input.pause.pressed or input.navBack then -- 1790
				deathAction = "title" -- 1793
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1793
				deathAction = "retry" -- 1795
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1795
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1797
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1797
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1800
			end -- 1800
		end -- 1800
		if deathAction == "retry" then -- 1800
			input:consumeEdges() -- 1804
			p:confirmEscortRestart() -- 1805
			applyRoomTransition(p) -- 1806
			return -- 1807
		end -- 1807
		if deathAction == "title" then -- 1807
			input:consumeEdges() -- 1810
			fe.audio:stopRoomTransient() -- 1811
			fe.menus:resetInput() -- 1812
			fe.screen = "title" -- 1813
			input:clearTransient(true) -- 1814
			return -- 1815
		end -- 1815
		input.pause.pressed = false -- 1817
		input.retry.pressed = false -- 1818
		input.fire.pressed = false -- 1819
	end -- 1819
	if not p.paused and fe:isMuseumExhibitOpen() then -- 1819
		if input.pause.pressed then -- 1819
			fe:closeMuseumExhibit() -- 1824
			input:consumeEdges() -- 1825
			return -- 1826
		end -- 1826
		clock:reset() -- 1828
		fe:renderPlay( -- 1829
			frameDt, -- 1829
			p, -- 1829
			input, -- 1829
			stageVp.stageW, -- 1829
			stageVp.stageH -- 1829
		) -- 1829
		input:consumeEdges() -- 1830
		return -- 1831
	end -- 1831
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1831
		clock:reset() -- 1835
		fe:renderPlay( -- 1836
			frameDt, -- 1836
			p, -- 1836
			input, -- 1836
			stageVp.stageW, -- 1836
			stageVp.stageH -- 1836
		) -- 1836
		input:consumeEdges() -- 1837
		return -- 1838
	end -- 1838
	local offers = p:getStoryTalentOffers() -- 1841
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1841
		if fe.hud.talentSelected >= #offers then -- 1841
			fe.hud.talentSelected = 0 -- 1844
		end -- 1844
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1844
			local idx = __TS__ParseInt( -- 1847
				string.sub(zoneTap, 8), -- 1847
				10 -- 1847
			) -- 1847
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1847
				fe.hud.talentSelected = idx -- 1849
				input.fire.pressed = false -- 1850
			end -- 1850
		else -- 1850
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1853
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1856
			if totalDelta ~= 0 then -- 1856
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1858
				input.talentDelta = 0 -- 1859
			end -- 1859
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1859
				p:chooseTalent(fe.hud.talentSelected) -- 1862
				input.talentConfirm = false -- 1863
				input.fire.pressed = false -- 1864
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1864
				input.fire.pressed = false -- 1867
			end -- 1867
		end -- 1867
	end -- 1867
	if not p.paused and (p.room.key == "tower" or p.room.key == "xiaoman_journey") and p.phase == "tower-end" then -- 1867
		if input.navConfirm then -- 1867
			input.interact.pressed = true -- 1875
		end -- 1875
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1877
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1877
			local profileSaved = flushProfile() -- 1879
			if profileSaved then -- 1879
				clearFinishedAutosave(p) -- 1880
			end -- 1880
			fe.audio:stopRoomTransient() -- 1881
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1882
			fe.screen = "epilogue" -- 1886
			input:clearTransient(true) -- 1887
			input:consumeEdges() -- 1888
			return -- 1889
		end -- 1889
	end -- 1889
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1889
		p:closeCraftBench() -- 1894
		input:consumeEdges() -- 1895
		return -- 1896
	end -- 1896
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1896
		input.pause.pressed = true -- 1899
		input.fire.pressed = false -- 1900
		input.fire.held = false -- 1901
		input.uiPressed = false -- 1902
	end -- 1902
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1902
		p.paused = true -- 1905
		p:cancelBottleAim(input) -- 1906
		saveCurrentSession() -- 1907
		fe.menus:openPause() -- 1908
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 1909
		input:clearTransient(true) -- 1910
		input:consumeEdges() -- 1911
	end -- 1911
	if p.paused then -- 1911
		clock:reset() -- 1916
		local pauseAct = fe:renderPlay( -- 1917
			frameDt, -- 1917
			p, -- 1917
			input, -- 1917
			stageVp.stageW, -- 1917
			stageVp.stageH -- 1917
		) -- 1917
		input:consumeEdges() -- 1918
		if pauseAct.type == "resume" then -- 1918
			p.paused = false -- 1920
		elseif pauseAct.type == "tutorialResetStep" then -- 1920
			p.paused = false -- 1922
			local ____opt_167 = p.tutorialDirector -- 1922
			if ____opt_167 ~= nil then -- 1922
				____opt_167:resetStep(p) -- 1923
			end -- 1923
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1924
		elseif pauseAct.type == "tutorialSkipStep" then -- 1924
			p.paused = false -- 1926
			local ____opt_169 = p.tutorialDirector -- 1926
			if ____opt_169 ~= nil then -- 1926
				____opt_169:skipStep(p) -- 1927
			end -- 1927
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1928
		elseif pauseAct.type == "retry" then -- 1928
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1928
				p:restartEscortRun() -- 1931
				applyRoomTransition(p) -- 1932
			else -- 1932
				resetGateHpBeforeRetry(p) -- 1934
				ensurePlay({checkpoint = p.checkpoint}) -- 1935
			end -- 1935
		elseif pauseAct.type == "openChapters" then -- 1935
			fe.audio:stopRoomTransient() -- 1938
			fe.audio:setPaused(false) -- 1939
			fe.menus:setArchiveState(profile) -- 1940
			fe.menus:refreshSaveSlots() -- 1941
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or (p.room.key == "xiaoman_journey" and (p.player.x < XIAOMAN_WORLD.outsideEndX and 0 or (p.player.x < XIAOMAN_WORLD.culvertX1 and 1 or (p.player.x < XIAOMAN_WORLD.towerApproachX and (string.find(p.phase, "tower-", nil, true) or 0) - 1 ~= 0 and 2 or 3))) or nil)) -- 1942
			fe.menus:openChapters(current, p.storyRoute, activeZone) -- 1951
			fe.screen = "chapters" -- 1952
		elseif pauseAct.type == "toggleFullscreen" then -- 1952
			toggleFullscreen() -- 1954
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1954
			saveToManualSlot(pauseAct.slot) -- 1956
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1956
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1956
				fe:showToast( -- 1959
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1959
					2 -- 1959
				) -- 1959
			else -- 1959
				fe:showToast("读取存档失败", 2.2) -- 1961
			end -- 1961
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1961
			deleteSaveSlotById(pauseAct.slot) -- 1964
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1964
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1964
				fe.menus:confirmUnsavedExit(pauseAct) -- 1967
			elseif pauseAct.type == "quit" then -- 1967
				quitGame(false) -- 1969
			else -- 1969
				fe.menus:refreshSaveSlots() -- 1971
				fe.audio:stopRoomTransient() -- 1972
				trimUnusedCache() -- 1973
				fe.menus:resetInput() -- 1974
				fe.screen = "title" -- 1975
			end -- 1975
		end -- 1975
		return -- 1978
	end -- 1978
	local inTowerEnding = (p.room.key == "tower" or p.room.key == "xiaoman_journey") and (string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 and p.phase ~= "tower-wait" -- 1981
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" -- 1983
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then -- 1983
		input:consumeEdges() -- 1987
		if p.room.key == "tutorial" then -- 1987
			local ____opt_171 = p.tutorialDirector -- 1987
			if ____opt_171 ~= nil then -- 1987
				____opt_171:resetStep(p) -- 1989
			end -- 1989
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1990
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then -- 1990
			p:restartEscortRun() -- 1993
			applyRoomTransition(p) -- 1994
		else -- 1994
			resetGateHpBeforeRetry(p) -- 1997
			ensurePlay({checkpoint = p.checkpoint}) -- 1998
		end -- 1998
		return -- 2000
	end -- 2000
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 2003
	if worldPromptClick == "tap" then -- 2003
		input.interact.pressed = true -- 2005
		input.interact.held = true -- 2006
		input.frameInteractPressed = true -- 2007
		input.fire.pressed = false -- 2008
		input.fire.held = false -- 2009
	elseif worldPromptClick == "hold" then -- 2009
		if input.uiPressed or input.fire.pressed then -- 2009
			input.interact.pressed = true -- 2012
			input.frameInteractPressed = true -- 2013
		end -- 2013
		input.interact.held = true -- 2015
		input.fire.pressed = false -- 2016
		input.fire.held = false -- 2017
	end -- 2017
	local ____temp_175 = p.room.key == "tutorial" -- 2020
	if ____temp_175 then -- 2020
		local ____opt_173 = p.tutorialGuide -- 2020
		____temp_175 = (____opt_173 and ____opt_173.completed) == true -- 2020
	end -- 2020
	local tutorialDoneModal = ____temp_175 -- 2020
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 2021
	local i = 0 -- 2022
	do -- 2022
		i = 0 -- 2023
		while i < steps do -- 2023
			input:beginStep(i == 0) -- 2024
			p:update(STEP, input) -- 2025
			input:endStep() -- 2026
			if p.wantRoom ~= "" then -- 2026
				break -- 2028
			end -- 2028
			i = i + 1 -- 2023
		end -- 2023
	end -- 2023
	if applyRoomTransition(p) then -- 2023
		return -- 2034
	end -- 2034
	local profileSaved = flushProfileOnFrame() -- 2038
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 2038
		runPlaySeconds = runPlaySeconds + math.min( -- 2040
			0.1, -- 2040
			math.max(0, frameDt) -- 2040
		) -- 2040
		autosaveTimer = autosaveTimer + math.min( -- 2041
			0.1, -- 2041
			math.max(0, frameDt) -- 2041
		) -- 2041
		if autosaveCooldown > 0 then -- 2041
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 2043
		end -- 2043
	end -- 2043
	if p.run.finished then -- 2043
		if profileSaved then -- 2043
			clearFinishedAutosave(p) -- 2047
		end -- 2047
	elseif p.sessionDirty then -- 2047
		if appClock >= autosaveRetryAt then -- 2047
			saveCurrentSession() -- 2049
		end -- 2049
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 2049
		local sig = sessionMilestoneSignature(p) -- 2051
		if lastAutosaveSig == "" then -- 2051
			lastAutosaveSig = sig -- 2053
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 2053
			saveCurrentSession() -- 2055
		end -- 2055
	end -- 2055
	local playAct = fe:renderPlay( -- 2058
		frameDt, -- 2058
		p, -- 2058
		input, -- 2058
		stageVp.stageW, -- 2058
		stageVp.stageH -- 2058
	) -- 2058
	if playAct.type == "tutorialResetStep" then -- 2058
		local ____opt_176 = p.tutorialDirector -- 2058
		if ____opt_176 ~= nil then -- 2058
			____opt_176:resetStep(p) -- 2060
		end -- 2060
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 2061
	elseif playAct.type == "tutorialSkipStep" then -- 2061
		local ____opt_178 = p.tutorialDirector -- 2061
		if ____opt_178 ~= nil then -- 2061
			____opt_178:skipStep(p) -- 2063
		end -- 2063
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 2064
	elseif playAct.type == "start" then -- 2064
		input:clearTransient(true) -- 2066
		if clearSessionForRestart() then -- 2066
			enterPlayRoom( -- 2067
				officialStartIndex(), -- 2067
				"official", -- 2067
				true -- 2067
			) -- 2067
		end -- 2067
	elseif playAct.type == "toTitle" then -- 2067
		fe.menus:refreshSaveSlots() -- 2069
		fe.audio:stopRoomTransient() -- 2070
		trimUnusedCache() -- 2071
		fe.menus:resetInput() -- 2072
		fe.screen = "title" -- 2073
		input:clearTransient(true) -- 2074
	end -- 2074
end -- 2074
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