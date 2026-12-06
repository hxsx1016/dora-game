-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, runWindowClampCheck, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, isScriptedPhaseLocked, resetGateHpBeforeRetry, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, startTutorialStage, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, menuVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastKbmActivitySeq, lastAppliedIdle, pendingWinSizeSaveTimer, suppressWinSizeSaveUntil, startupRequestedWinSize, pendingWindowClampCheck, pendingWindowClampToast, startupNoticeShown, lastSafeSig, safeProbeTimer -- 1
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
function safeSigOf(s) -- 77
	return (((((tostring(s.left) .. ",") .. tostring(s.right)) .. ",") .. tostring(s.top)) .. ",") .. tostring(s.bottom) -- 78
end -- 78
function trimUnusedCache() -- 81
	do -- 81
		pcall(function() -- 81
			Cache:removeUnused() -- 83
		end) -- 83
	end -- 83
	if fe ~= nil then -- 83
		fe.audio:prewarmUiAudio() -- 87
	end -- 87
end -- 87
function refreshViewportIfSafeChanged() -- 90
	if root == nil or viewW <= 0 or viewH <= 0 then -- 90
		return -- 92
	end -- 92
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 94
	local sig = safeSigOf(probe.safe) -- 95
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 95
		applySize() -- 103
	end -- 103
end -- 103
function randomRunSeed() -- 107
	return math.max( -- 108
		1, -- 108
		math.floor(math.abs(App.rand)) % 2147483646 -- 108
	) -- 108
end -- 108
function runWindowClampCheck(frameDt) -- 124
	if pendingWindowClampCheck < 0 then -- 124
		return -- 126
	end -- 126
	pendingWindowClampCheck = pendingWindowClampCheck - frameDt -- 128
	if pendingWindowClampCheck > 0 then -- 128
		return -- 130
	end -- 130
	pendingWindowClampCheck = -1 -- 132
	local req = startupRequestedWinSize -- 133
	startupRequestedWinSize = nil -- 134
	if req == nil then -- 134
		return -- 136
	end -- 136
	do -- 136
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 136
			if App.fullScreen then -- 136
				return true -- 140
			end -- 140
			local ws = App.winSize -- 142
			if ws.width < 640 or ws.height < 360 then -- 142
				return true -- 144
			end -- 144
			local actualW = math.floor(ws.width + 0.5) -- 146
			local actualH = math.floor(ws.height + 0.5) -- 147
			if actualW < req.w * 0.85 or actualH < req.h * 0.85 then -- 147
				if input ~= nil then -- 147
					input.settings.winWidth = actualW -- 150
					input.settings.winHeight = actualH -- 151
					saveControlSettings(input.settings) -- 152
				end -- 152
				pendingWindowClampToast = "窗口已按当前屏幕适配尺寸" -- 154
			end -- 154
		end) -- 154
		if ____try and ____hasReturned then -- 154
			return ____returnValue -- 138
		end -- 138
	end -- 138
end -- 138
function syncPowerMode() -- 189
	if not isDesktopNative() then -- 189
		return -- 191
	end -- 191
	local audioFadingOut = fe ~= nil and fe.audio:isSuspendFadingOut() -- 195
	local wantIdle = not windowFocused and not audioFadingOut -- 196
	if lastAppliedIdle == wantIdle then -- 196
		return -- 198
	end -- 198
	lastAppliedIdle = wantIdle -- 200
	do -- 200
		pcall(function() -- 200
			App.idled = wantIdle -- 202
		end) -- 202
	end -- 202
end -- 202
function onFirstUserGesture() -- 208
	if audioUnlocked or fe == nil then -- 208
		return -- 210
	end -- 210
	audioUnlocked = true -- 212
	fe.audio:unlockAndResyncAfterGesture() -- 213
end -- 213
function toggleFullscreen() -- 216
	if not canToggleFullscreen() then -- 216
		return false -- 218
	end -- 218
	do -- 218
		local function ____catch() -- 218
			return true, false -- 231
		end -- 231
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 231
			local next = not App.fullScreen -- 221
			suppressWinSizeSaveUntil = appClock + 1 -- 222
			pendingWinSizeSaveTimer = -1 -- 223
			App.fullScreen = next -- 224
			if input ~= nil then -- 224
				input.settings.fullscreen = next -- 226
				saveControlSettings(input.settings) -- 227
			end -- 227
			return true, next -- 229
		end) -- 229
		if not ____try then -- 229
			____hasReturned, ____returnValue = ____catch() -- 229
		end -- 229
		if ____hasReturned then -- 229
			return ____returnValue -- 220
		end -- 220
	end -- 220
end -- 220
function slotDisplayName(slot) -- 235
	if slot == "auto" then -- 235
		return "自动存档" -- 236
	end -- 236
	if slot == 1 then -- 236
		return "档案一" -- 237
	end -- 237
	if slot == 2 then -- 237
		return "档案二" -- 238
	end -- 238
	return "档案三" -- 239
end -- 239
function quitGame(saveBeforeQuit) -- 242
	if saveBeforeQuit == nil then -- 242
		saveBeforeQuit = true -- 242
	end -- 242
	flushProfile() -- 243
	if saveBeforeQuit then -- 243
		saveCurrentSession() -- 244
	end -- 244
	if input ~= nil and isDesktopNative() then -- 244
		do -- 244
			pcall(function() -- 244
				input.settings.fullscreen = App.fullScreen -- 247
				if not App.fullScreen then -- 247
					local ws = App.winSize -- 249
					if ws.width >= 640 and ws.height >= 360 then -- 249
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 251
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 252
					end -- 252
				end -- 252
				saveControlSettings(input.settings) -- 255
			end) -- 255
		end -- 255
	end -- 255
	if input ~= nil then -- 255
		input:clearTransient(false) -- 260
	end -- 260
	if fe ~= nil then -- 260
		fe.audio:stopRoomTransient() -- 262
	end -- 262
	if not canQuitApp() then -- 262
		current = 0 -- 266
		play = nil -- 267
		clock:reset() -- 268
		if fe ~= nil then -- 268
			fe.audio:stopRoomTransient() -- 270
			fe.screen = "title" -- 271
			fe.menus:resetInput() -- 272
		end -- 272
		return -- 274
	end -- 274
	App:shutdown() -- 276
end -- 276
function canSaveSession() -- 393
	if fe == nil or play == nil or storyRun == nil then -- 393
		return false -- 395
	end -- 395
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 397
	if fe.screen ~= "play" and not pausedChapters then -- 397
		return false -- 399
	end -- 399
	if storyRun.source ~= "official" or play.run.source ~= "official" or play.run.finished then -- 399
		return false -- 402
	end -- 402
	if play.room.key == "tutorial" or play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 402
		return false -- 405
	end -- 405
	return true -- 407
end -- 407
function clearSessionForRestart(profileSaved) -- 411
	if profileSaved == nil then -- 411
		profileSaved = flushProfile() -- 411
	end -- 411
	if not profileSaved then -- 411
		if fe ~= nil then -- 411
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 413
		end -- 413
		return false -- 414
	end -- 414
	if not clearSession() then -- 414
		if fe ~= nil then -- 414
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 417
		end -- 417
		return false -- 418
	end -- 418
	if fe ~= nil then -- 418
		fe.menus:refreshSaveSlots() -- 420
	end -- 420
	return true -- 421
end -- 421
function exportSessionWithMeta() -- 424
	if play == nil then -- 424
		return nil -- 426
	end -- 426
	local snap = play:exportSession() -- 428
	snap.savedAt = nowUnixSeconds() -- 429
	snap.playSeconds = math.max( -- 430
		0, -- 430
		math.floor(runPlaySeconds) -- 430
	) -- 430
	return snap -- 431
end -- 431
function sessionMilestoneSignature(p) -- 434
	local inv = p.run.inventory -- 435
	local takenCount = 0 -- 436
	for k in pairs(p.run.taken) do -- 437
		if p.run.taken[k] == true then -- 437
			takenCount = takenCount + 1 -- 438
		end -- 438
	end -- 438
	local segCount = 0 -- 440
	for k in pairs(p.run.story.segments) do -- 441
		if p.run.story.segments[k] == true then -- 441
			segCount = segCount + 1 -- 442
		end -- 442
	end -- 442
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 444
end -- 444
function saveCurrentSession() -- 457
	if not canSaveSession() or play == nil then -- 457
		return false -- 459
	end -- 459
	local snap = exportSessionWithMeta() -- 461
	if snap == nil then -- 461
		return false -- 463
	end -- 463
	local ok = saveSession(snap) -- 465
	play.sessionDirty = not ok -- 466
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 467
	if ok then -- 467
		autosaveTimer = 0 -- 469
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 470
		lastAutosaveSig = sessionMilestoneSignature(play) -- 471
	end -- 471
	if fe ~= nil then -- 471
		fe.menus:refreshSaveSlots() -- 473
	end -- 473
	return ok -- 474
end -- 474
function saveToManualSlot(slot) -- 477
	if not canSaveSession() or play == nil then -- 477
		if fe ~= nil then -- 477
			fe:showToast("当前段落无法手动存档", 2) -- 479
		end -- 479
		return false -- 480
	end -- 480
	local snap = exportSessionWithMeta() -- 482
	if snap == nil then -- 482
		return false -- 484
	end -- 484
	local ok = saveSlot(slot, snap) -- 486
	if fe ~= nil then -- 486
		fe.menus:refreshSaveSlots() -- 487
	end -- 487
	if ok then -- 487
		if fe ~= nil then -- 487
			fe:showToast( -- 489
				"已保存至" .. slotDisplayName(slot), -- 489
				2 -- 489
			) -- 489
		end -- 489
	else -- 489
		if fe ~= nil then -- 489
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 491
		end -- 491
	end -- 491
	return ok -- 493
end -- 493
function deleteSaveSlotById(slot) -- 496
	local ok = deleteSlot(slot) -- 497
	if fe ~= nil then -- 497
		fe.menus:refreshSaveSlots() -- 498
	end -- 498
	if fe ~= nil then -- 498
		fe:showToast( -- 499
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 499
			2 -- 499
		) -- 499
	end -- 499
	return ok -- 500
end -- 500
function isScriptedPhaseLocked(roomKey, phase) -- 503
	if roomKey == "prologue" or roomKey == "city_night" then -- 503
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" then -- 503
			return true -- 507
		end -- 507
	end -- 507
	if roomKey == "gate" or roomKey == "city_night" then -- 507
		if phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" then -- 507
			return true -- 513
		end -- 513
	end -- 513
	if roomKey == "tower" then -- 513
		return phase == "tower-given" -- 517
	end -- 517
	return false -- 519
end -- 519
function resetGateHpBeforeRetry(p) -- 522
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then -- 522
		local previewHp = p:getGatePreviewHp() -- 525
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp -- 526
	end -- 526
end -- 526
function continueOfficialStory() -- 530
	return loadOfficialSlot("auto") -- 531
end -- 531
function loadOfficialSlot(slot) -- 534
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 534
		play:confirmEscortRestart() -- 537
		applyRoomTransition(play) -- 538
		if fe ~= nil then -- 538
			fe.screen = "play" -- 539
		end -- 539
		return play -- 540
	end -- 540
	local res = loadSlot(slot) -- 542
	if res.status ~= "ok" or res.state == nil then -- 542
		if fe ~= nil then -- 542
			fe.menus:refreshSaveSlots() -- 544
		end -- 544
		return nil -- 545
	end -- 545
	local s = res.state -- 547
	local idx = roomIndexByKey(s.roomKey) -- 548
	if idx < 0 then -- 548
		return nil -- 550
	end -- 550
	autosaveRetryAt = 0 -- 552
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 553
	autosaveTimer = 0 -- 554
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 555
	lastAutosaveSig = "" -- 556
	storyRun = createRun(s.seed, "official", profile) -- 557
	storyRun.checkpoint = s.checkpoint -- 558
	storyRun.story.route = s.route -- 559
	storyRun.story.hp = s.hp -- 560
	storyRun.story.maxHp = s.maxHp -- 561
	storyRun.story.hpAtGate = s.hpAtGate -- 562
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 563
	storyRun.story.settled = s.settled -- 564
	storyRun.story.phase = s.phase -- 565
	storyRun.story.countTick = s.countTick -- 566
	storyRun.story.phaseTick = s.phaseTick -- 567
	storyRun.story.handTicks = s.handTicks -- 568
	storyRun.story.handDone = s.handDone -- 569
	storyRun.story.lineSaid = s.lineSaid -- 570
	storyRun.story.tied = s.tied -- 571
	storyRun.story.carry = s.carry -- 572
	storyRun.story.escortDone = s.escortDone -- 573
	storyRun.story.craftedWeapon = s.craftedWeapon -- 574
	storyRun.story.equippedWeapon = s.equippedWeapon -- 575
	storyRun.inventory.wood = s.wood -- 576
	storyRun.inventory.bell = s.bell -- 577
	storyRun.inventory.scrap = s.scrap -- 578
	storyRun.inventory.wedge = s.wedge -- 579
	storyRun.inventory.ammo = s.ammo -- 580
	storyRun.inventory.shield = s.shield -- 581
	storyRun.inventory.pass = s.pass -- 582
	storyRun.inventory.quickbelt = s.quickbelt -- 583
	local k = 0 -- 584
	do -- 584
		k = 0 -- 585
		while k < #s.taken do -- 585
			storyRun.taken[s.taken[k + 1]] = true -- 586
			k = k + 1 -- 585
		end -- 585
	end -- 585
	do -- 585
		k = 0 -- 588
		while k < #s.segments do -- 588
			storyRun.story.segments[s.segments[k + 1]] = true -- 589
			k = k + 1 -- 588
		end -- 588
	end -- 588
	if s.campaignRoute ~= nil then -- 588
		storyRun.route = s.campaignRoute -- 592
	end -- 592
	if s.joined ~= nil then -- 592
		storyRun.joined = s.joined -- 595
	end -- 595
	if s.c1Latch ~= nil then -- 595
		storyRun.c1Latch = s.c1Latch -- 598
	end -- 598
	if s.c2Latch ~= nil then -- 598
		storyRun.c2Latch = s.c2Latch -- 601
	end -- 601
	if s.props ~= nil then -- 601
		do -- 601
			k = 0 -- 604
			while k < #s.props do -- 604
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 605
				local pid = parts[1] -- 606
				if pid ~= nil and pid ~= "" then -- 606
					local ____storyRun_props_42 = storyRun.props -- 608
					local ____temp_38 -- 609
					if parts[2] == nil then -- 609
						____temp_38 = true -- 609
					else -- 609
						____temp_38 = parts[2] == "1" -- 609
					end -- 609
					local ____temp_40 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 610
					local ____temp_41 = parts[4] == "1" -- 611
					local ____temp_39 -- 612
					if parts[5] == "1" then -- 612
						____temp_39 = true -- 612
					else -- 612
						____temp_39 = nil -- 612
					end -- 612
					____storyRun_props_42[pid] = {broken = ____temp_38, hp = ____temp_40, wedge = ____temp_41, revealed = ____temp_39} -- 608
				end -- 608
				k = k + 1 -- 604
			end -- 604
		end -- 604
	end -- 604
	local stTalents = createStoryTalents(s.seed) -- 617
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 617
		stTalents.randomState = s.talentSeed -- 619
	end -- 619
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 619
		stTalents.attempt = s.escortAttempt -- 622
	end -- 622
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 622
		stTalents.variant = s.escortVariant -- 625
	end -- 625
	stTalents.deferred = s.talentDeferred == true -- 627
	stTalents.room = s.talentRoom or "" -- 628
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 628
		do -- 628
			k = 0 -- 630
			while k < #s.talentRanks do -- 630
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 631
				local ____temp_43 -- 632
				if parts[1] ~= nil then -- 632
					____temp_43 = normalizeLegacyTalent(parts[1]) -- 632
				else -- 632
					____temp_43 = nil -- 632
				end -- 632
				local norm = ____temp_43 -- 632
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 633
				if norm ~= nil and rk > 0 then -- 633
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 635
				end -- 635
				k = k + 1 -- 630
			end -- 630
		end -- 630
	else -- 630
		stTalents.ranks.vitality = s.talentVitality or 0 -- 640
		stTalents.ranks.focus = s.talentReload or 0 -- 641
		stTalents.ranks.guard = s.talentGuard or 0 -- 642
		stTalents.ranks.salvage = s.talentCraft or 0 -- 643
	end -- 643
	if s.talentOffers ~= nil then -- 643
		do -- 643
			k = 0 -- 646
			while k < #s.talentOffers do -- 646
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 647
				if norm ~= nil then -- 647
					local ____stTalents_offers_44 = stTalents.offers -- 647
					____stTalents_offers_44[#____stTalents_offers_44 + 1] = norm -- 649
				end -- 649
				k = k + 1 -- 646
			end -- 646
		end -- 646
	end -- 646
	storyRun.story.talents = stTalents -- 653
	current = idx -- 654
	clock:reset() -- 655
	if fe ~= nil then -- 655
		fe.screen = "play" -- 657
	end -- 657
	play = nil -- 659
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 660
	local cur = play -- 661
	if cur ~= nil then -- 661
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 661
			cur.cartAxle = s.cartAxle -- 664
			cur.cartDocked = s.cartDocked -- 665
		end -- 665
		if (cur.room.key == "prologue" or cur.room.key == "city_night") and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 665
			cur.phase = "prologue-wake" -- 674
		end -- 674
		if cur.room.key == "gate" or cur.room.key == "city_night" and (string.find(s.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 674
			cur:restoreGateSession(s) -- 677
		end -- 677
		if cur.room.key == "north_road" and s.playerX ~= nil then -- 677
			if s.playerX >= 760 then -- 677
				cur.northCarryDone = true -- 680
			end -- 680
			if s.playerX >= 2460 then -- 680
				cur.northBenchRestDone = true -- 681
			end -- 681
		end -- 681
		if cur.room.key == "village" then -- 681
			if s.hasBottle == true then -- 681
				cur.hasBottle = true -- 684
			end -- 684
			if s.villagePassed == true then -- 684
				cur.passed = true -- 685
			end -- 685
		end -- 685
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 685
			cur.carryOn = true -- 689
			storyRun.story.carry = true -- 690
		end -- 690
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase) -- 692
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then -- 692
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth) -- 694
		end -- 694
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not ((cur.room.key == "gate" or cur.room.key == "city_night") and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then -- 694
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth) -- 699
		end -- 699
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then -- 699
			cur:restoreBracedShield(s.bracedShieldHp) -- 702
		end -- 702
		cur:protectResumeNpcOverlap() -- 704
		cur.cam.x = cur.player.x -- 705
		cur.cam.y = cur.player.y + 46 -- 706
		if fe ~= nil then -- 706
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH) -- 707
		end -- 707
	end -- 707
	return play -- 709
end -- 709
function flushProfile() -- 1056
	local cur = play -- 1057
	if cur ~= nil and cur.archiveDirty then -- 1057
		cur.archiveDirty = false -- 1059
		markProfilePending(profile) -- 1060
	end -- 1060
	local ok = flushSaveProfile() -- 1062
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 1063
	if not ok and cur ~= nil then -- 1063
		cur.archiveDirty = true -- 1065
	end -- 1065
	if fe ~= nil then -- 1065
		fe.menus:setArchiveState(profile) -- 1067
	end -- 1067
	return ok -- 1068
end -- 1068
function flushProfileOnFrame() -- 1071
	if profilePending() and appClock < profileRetryAt then -- 1071
		return false -- 1072
	end -- 1072
	return flushProfile() -- 1073
end -- 1073
function clearFinishedAutosave(p) -- 1076
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 1076
		return -- 1078
	end -- 1078
	if hasSessionSave() then -- 1078
		if not clearSession() then -- 1078
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 1081
			return -- 1082
		end -- 1082
		if fe ~= nil then -- 1082
			fe.menus:refreshSaveSlots() -- 1084
		end -- 1084
	end -- 1084
	finishedAutosaveRetryAt = nil -- 1086
end -- 1086
function officialStartIndex() -- 1090
	local mp = profile.museumPhase -- 1091
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 1092
	if inMuseum then -- 1092
		return math.max( -- 1094
			0, -- 1094
			roomIndexByKey("museum") -- 1094
		) -- 1094
	end -- 1094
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
		local ____targetRun_story_89 = targetRun.story -- 1130
		targetRun.story.maxHpAtGate = 3 -- 1130
		____targetRun_story_89.hpAtGate = 3 -- 1130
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
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1157
		fe.audio:setAppSuspended(false) -- 1160
		fe.audio:diagEvent("enter-room-resume:" .. tostring(ROOMS[idx + 1] ~= nil and ROOMS[idx + 1].key or idx)) -- 1161
	end -- 1161
	if fe ~= nil then -- 1161
		fe.screen = "play" -- 1164
	end -- 1164
	play = nil -- 1166
	if fresh or source == "chapter" or storyRun == nil then -- 1166
		storyRun = createRun( -- 1169
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1169
			source, -- 1169
			profile -- 1169
		) -- 1169
		if fresh or source == "official" then -- 1169
			autosaveRetryAt = 0 -- 1171
			autosaveCooldown = 0 -- 1172
			runPlaySeconds = 0 -- 1173
			autosaveTimer = 0 -- 1174
			lastAutosaveSig = "" -- 1175
		end -- 1175
		if source == "chapter" then -- 1175
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1178
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1179
		end -- 1179
	else -- 1179
		storyRun.source = source -- 1182
	end -- 1182
	ensurePlay() -- 1184
	local firstPlay = play -- 1186
	if firstPlay ~= nil then -- 1186
		local key = ROOMS[current + 1].key -- 1188
		if key == "city_night" and zoneIdx ~= nil and zoneIdx > 0 then -- 1188
			firstPlay:applyCityNightZone(zoneIdx) -- 1190
			if fe ~= nil then -- 1190
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1191
			end -- 1191
		elseif key == "north_road" and zoneIdx ~= nil then -- 1191
			firstPlay:applyNorthRoadZone(zoneIdx) -- 1193
			if fe ~= nil then -- 1193
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1194
			end -- 1194
		elseif (key == "prologue" or key == "city_night") and (fresh and source == "official" or source == "chapter") then -- 1194
			firstPlay.phase = "prologue-wake" -- 1197
		end -- 1197
	end -- 1197
	flushProfile() -- 1200
end -- 1200
function startTutorialStage() -- 1204
	clock:reset() -- 1205
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1205
		fe.audio:setAppSuspended(false) -- 1207
		fe.audio:diagEvent("enter-tutorial-resume") -- 1208
	end -- 1208
	if fe ~= nil then -- 1208
		fe.screen = "play" -- 1211
	end -- 1211
	local tutRun = createRun( -- 1213
		20261204, -- 1213
		"tutorial", -- 1213
		createArchive() -- 1213
	) -- 1213
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1214
	local reg = _G.package.loaded -- 1215
	reg["watch.play"] = play -- 1216
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1217
	if fe ~= nil then -- 1217
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1219
	end -- 1219
	return play -- 1221
end -- 1221
function applySize() -- 1224
	if root == nil then -- 1224
		return -- 1226
	end -- 1226
	root.size = Size(viewW, viewH) -- 1228
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1229
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1230
	menuVp = computeMenuViewport(stageVp) -- 1231
	lastSafeSig = safeSigOf(stageVp.safe) -- 1232
	if input ~= nil then -- 1232
		input:setStageViewport(stageVp) -- 1234
	end -- 1234
	if fe ~= nil then -- 1234
		fe:setStagePlacement(stageVp) -- 1237
	end -- 1237
end -- 1237
function syncFrameAdapters(frameDt) -- 1241
	if input == nil then -- 1241
		return -- 1243
	end -- 1243
	local target = input.target -- 1245
	if not target.supportsTouch and not target.supportsGamepad then -- 1245
		return -- 1247
	end -- 1247
	local p = play -- 1249
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1250
	local pausedPlay = isPlayMode and p ~= nil and p.paused -- 1252
	local fullscreenUi = fe ~= nil and fe:shouldUseFullscreenUi(pausedPlay) -- 1253
	local uiVp = fullscreenUi and menuVp or stageVp -- 1254
	local storyTalentBoxes = not fullscreenUi and target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1255
		p, -- 1257
		stageVp.stageW, -- 1257
		stageVp.stageH, -- 1257
		input:isTouchMode() -- 1257
	) or ({}) -- 1257
	local isFs = false -- 1260
	if target:canToggleFullscreen() then -- 1260
		do -- 1260
			local function ____catch() -- 1260
				isFs = false -- 1265
			end -- 1265
			local ____try = pcall(function() -- 1265
				isFs = App.fullScreen -- 1263
			end) -- 1263
			if not ____try then -- 1263
				____catch() -- 1263
			end -- 1263
		end -- 1263
	end -- 1263
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1268
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait and not fullscreenUi -- 1270
	local hudPauseBox = not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1271
	local tutorialQuick = not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and p.room.key == "tutorial" and p.tutorialGuide ~= nil and p.tutorialGuide.completed ~= true and not p.paused and fe:getTutorialQuickBoxes(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1277
	local ____temp_96 -- 1281
	if not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.reloadOpen and not p.craftBench.active and not p.talentModalActive and not p.escortFailed then -- 1281
		____temp_96 = fe:getJitTipCloseRect(stageVp.stageW, stageVp.stageH) -- 1283
	else -- 1283
		____temp_96 = nil -- 1284
	end -- 1284
	local jitTipClose = ____temp_96 -- 1281
	local ____input_128 = input -- 1285
	local ____input_syncFrame_129 = input.syncFrame -- 1285
	local ____temp_123 = fe ~= nil and fe.screen or "title" -- 1288
	local ____storyRun_124 = storyRun -- 1290
	local ____isPlayMode_99 -- 1291
	if isPlayMode then -- 1291
		____isPlayMode_99 = fe and fe.cam -- 1291
	else -- 1291
		____isPlayMode_99 = nil -- 1291
	end -- 1291
	local ____input_125 = input -- 1292
	local ____temp_100 -- 1293
	if fe ~= nil then -- 1293
		____temp_100 = fe.contract:isAssistHintsEnabled() -- 1293
	else -- 1293
		____temp_100 = true -- 1293
	end -- 1293
	local ____temp_101 -- 1294
	if fe ~= nil then -- 1294
		____temp_101 = fe.audio:isAllMuted() -- 1294
	else -- 1294
		____temp_101 = false -- 1294
	end -- 1294
	local ____isFs_126 = isFs -- 1295
	local ____storyTalentBoxes_127 = storyTalentBoxes -- 1296
	local ____temp_102 -- 1297
	if not fullscreenUi and p and fe then -- 1297
		____temp_102 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1297
	else -- 1297
		____temp_102 = nil -- 1297
	end -- 1297
	local ____fullscreenUi_105 -- 1298
	if fullscreenUi then -- 1298
		____fullscreenUi_105 = nil -- 1298
	else -- 1298
		____fullscreenUi_105 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1298
	end -- 1298
	local ____fullscreenUi_108 -- 1299
	if fullscreenUi then -- 1299
		____fullscreenUi_108 = nil -- 1299
	else -- 1299
		____fullscreenUi_108 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1299
	end -- 1299
	local ____temp_113 -- 1300
	if not fullscreenUi and (p and p.reloadOpen) then -- 1300
		____temp_113 = fe and fe:getReloadWheelLayout() -- 1300
	else -- 1300
		____temp_113 = nil -- 1300
	end -- 1300
	local ____temp_118 -- 1301
	if not fullscreenUi and (p and p.craftBench.active) then -- 1301
		____temp_118 = fe and fe:getCraftBenchSelectedIndex() -- 1301
	else -- 1301
		____temp_118 = nil -- 1301
	end -- 1301
	local ____temp_122 = not fullscreenUi -- 1302
	if ____temp_122 then -- 1302
		local ____temp_121 = fe and fe.roguelikeUi:isLedgerOpen() -- 1302
		if ____temp_121 == nil then -- 1302
			____temp_121 = false -- 1302
		end -- 1302
		____temp_122 = ____temp_121 -- 1302
	end -- 1302
	____input_syncFrame_129(____input_128, { -- 1285
		viewport = uiVp, -- 1286
		mode = 1, -- 1287
		screen = ____temp_123, -- 1288
		play = p, -- 1289
		run = ____storyRun_124, -- 1290
		cam = ____isPlayMode_99, -- 1291
		input = ____input_125, -- 1292
		assistHintsEnabled = ____temp_100, -- 1293
		isMuted = ____temp_101, -- 1294
		isFullscreen = ____isFs_126, -- 1295
		storyTalentBoxes = ____storyTalentBoxes_127, -- 1296
		escortDeathBoxes = ____temp_102, -- 1297
		ledgerBox = ____fullscreenUi_105, -- 1298
		talentToggleBox = ____fullscreenUi_108, -- 1299
		reloadWheelLayout = ____temp_113, -- 1300
		craftSelectedIdx = ____temp_118, -- 1301
		ledgerOpen = ____temp_122, -- 1302
		settingsOpen = settingsOpen, -- 1303
		hudPauseBox = hudPauseBox, -- 1304
		tutorialQuick = tutorialQuick, -- 1305
		jitTipClose = jitTipClose, -- 1306
		dt = frameDt -- 1307
	}) -- 1307
end -- 1307
function renderTouchOverlay() -- 1311
	if input ~= nil then -- 1311
		input:renderOverlay() -- 1312
	end -- 1312
end -- 1312
function tick(frameDt) -- 1315
	appClock = appClock + math.min( -- 1316
		0.05, -- 1316
		math.max(0, frameDt) -- 1316
	) -- 1316
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1317
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1318
	if w ~= viewW or h ~= viewH then -- 1318
		viewW = w -- 1320
		viewH = h -- 1321
		applySize() -- 1322
	elseif isMobilePlatform() then -- 1322
		safeProbeTimer = safeProbeTimer + math.min( -- 1325
			0.1, -- 1325
			math.max(0, frameDt) -- 1325
		) -- 1325
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1325
			safeProbeTimer = 0 -- 1327
			refreshViewportIfSafeChanged() -- 1328
		end -- 1328
	end -- 1328
	if input == nil then -- 1328
		return -- 1332
	end -- 1332
	local prevInputMode = input.inputMode -- 1334
	runWindowClampCheck(frameDt) -- 1335
	syncFrameAdapters(frameDt) -- 1336
	input:update(frameDt) -- 1337
	if input.inputMode ~= prevInputMode then -- 1337
		syncFrameAdapters(0) -- 1340
	end -- 1340
	if input.userInteracted then -- 1340
		onFirstUserGesture() -- 1344
	end -- 1344
	if input.kbmActivitySeq ~= lastKbmActivitySeq then -- 1344
		lastKbmActivitySeq = input.kbmActivitySeq -- 1349
		if not windowFocused then -- 1349
			windowFocused = true -- 1351
			syncPowerMode() -- 1352
		end -- 1352
	end -- 1352
	if fe ~= nil and windowFocused and fe.audio:isAppSuspended() then -- 1352
		local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 1358
		fe.audio:setPaused(pausedNow) -- 1359
		fe.audio:setAppSuspended(false) -- 1360
		fe.audio:diagEvent("watchdog-resume") -- 1361
	end -- 1361
	if pendingWinSizeSaveTimer > 0 then -- 1361
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1364
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1364
			do -- 1364
				pcall(function() -- 1364
					if not App.fullScreen then -- 1364
						local ws = App.winSize -- 1368
						if ws.width >= 640 and ws.height >= 360 then -- 1368
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1370
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1371
							saveControlSettings(input.settings) -- 1372
						end -- 1372
					end -- 1372
				end) -- 1372
			end -- 1372
		end -- 1372
	end -- 1372
	if input.muteTogglePressed and fe ~= nil then -- 1372
		input.muteTogglePressed = false -- 1381
		local muted = fe.audio:toggleAllMuted() -- 1382
		input.settings.muted = muted -- 1383
		saveControlSettings(input.settings) -- 1384
	end -- 1384
	if input.fullscreenTogglePressed then -- 1384
		input.fullscreenTogglePressed = false -- 1387
		toggleFullscreen() -- 1388
	end -- 1388
	syncPowerMode() -- 1390
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1390
		startupNoticeShown = true -- 1392
		local rel = getReleaseConfig() -- 1393
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1393
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1395
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1395
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1397
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1397
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1399
		elseif pendingWindowClampToast ~= "" then -- 1399
			fe:showToast(pendingWindowClampToast, 3.5) -- 1401
			pendingWindowClampToast = "" -- 1402
		end -- 1402
	elseif pendingWindowClampToast ~= "" and fe ~= nil and fe.screen == "title" and fe:getToastText() == "" then -- 1402
		fe:showToast(pendingWindowClampToast, 3.5) -- 1405
		pendingWindowClampToast = "" -- 1406
	end -- 1406
	if input.artifactTogglePressed then -- 1406
		input.artifactTogglePressed = false -- 1409
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1409
			play:toggleArtifactWeapon() -- 1412
		end -- 1412
	end -- 1412
	if input.bottleCanceled and play ~= nil then -- 1412
		input.bottleCanceled = false -- 1416
		play:cancelBottleAim(input) -- 1417
	end -- 1417
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1417
		if fe:canPickStoryTalent(play) then -- 1417
			play:chooseTalent(input.pickRoom - 1) -- 1424
		end -- 1424
	end -- 1424
	input.pickRoom = 0 -- 1427
	tickFrontend(frameDt) -- 1428
	renderTouchOverlay() -- 1429
end -- 1429
function registerPlay() -- 1433
	local reg = _G.package.loaded -- 1434
	reg["watch.play"] = play -- 1435
	reg["watch.room"] = ROOMS[current + 1].key -- 1436
end -- 1436
function ensurePlay(resume) -- 1440
	if storyRun == nil then -- 1440
		storyRun = createRun(20261124, "debug", profile) -- 1444
	end -- 1444
	finishedAutosaveRetryAt = 0 -- 1446
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1447
	registerPlay() -- 1448
	clock:reset() -- 1449
	if fe ~= nil then -- 1449
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1451
	end -- 1451
end -- 1451
function applyRoomTransition(p) -- 1456
	if p.wantRoom == "" then -- 1456
		return false -- 1458
	end -- 1458
	local key = p.wantRoom -- 1460
	p.wantRoom = "" -- 1461
	local idx = roomIndexByKey(key) -- 1462
	if idx < 0 then -- 1462
		return false -- 1464
	end -- 1464
	local profileSaved = flushProfile() -- 1469
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1469
		p.restartStory = false -- 1471
		if fe ~= nil then -- 1471
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1473
			fe.screen = "epilogue" -- 1474
		end -- 1474
		if input ~= nil then -- 1474
			input:clearTransient(true) -- 1476
		end -- 1476
		return true -- 1477
	end -- 1477
	local leaving = p:drainEvents() -- 1479
	if p.restartStory then -- 1479
		local nextSource = storyRun and storyRun.source or "debug" -- 1481
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1482
		storyRun = createRun(nextSeed, nextSource, profile) -- 1483
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1483
		storyRun.story.hp = storyRun.story.maxHp -- 1486
	end -- 1486
	current = idx -- 1488
	trimUnusedCache() -- 1489
	ensurePlay() -- 1490
	local fresh = play -- 1491
	if fresh ~= nil then -- 1491
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then -- 1491
			fresh.phase = "prologue-wake" -- 1494
		end -- 1494
		fresh:adoptEvents(leaving) -- 1496
	end -- 1496
	if not p.restartStory then -- 1496
		saveCurrentSession() -- 1499
	end -- 1499
	clock:reset() -- 1501
	return true -- 1502
end -- 1502
function tickFrontend(frameDt) -- 1505
	if fe == nil or input == nil then -- 1505
		return -- 1507
	end -- 1507
	if fe.screen ~= "play" then -- 1507
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1512
		local ____profilePending_result_142 -- 1513
		if profilePending() then -- 1513
			____profilePending_result_142 = flushProfileOnFrame() -- 1513
		else -- 1513
			____profilePending_result_142 = retryCleanup -- 1513
		end -- 1513
		local resumeCleanup = ____profilePending_result_142 -- 1513
		if resumeCleanup and play ~= nil then -- 1513
			clearFinishedAutosave(play) -- 1515
		end -- 1515
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1517
		input:consumeEdges() -- 1518
		if act.type == "splashDone" then -- 1518
			fe.menus:resetInput() -- 1520
			fe.screen = "title" -- 1521
		elseif act.type == "continue" then -- 1521
			if continueOfficialStory() == nil then -- 1521
				fe:showToast("读取存档失败", 2.2) -- 1524
			end -- 1524
		elseif act.type == "start" or act.type == "replayStory" then -- 1524
			if clearSessionForRestart() then -- 1524
				enterPlayRoom( -- 1527
					officialStartIndex(), -- 1527
					"official", -- 1527
					true -- 1527
				) -- 1527
			end -- 1527
		elseif act.type == "startTutorial" then -- 1527
			startTutorialStage() -- 1529
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1529
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1529
				fe.menus:confirmUnsavedExit(act) -- 1532
			else -- 1532
				enterPlayRoom( -- 1534
					act.roomIndex, -- 1534
					"chapter", -- 1534
					false, -- 1534
					nil, -- 1534
					act.route, -- 1534
					act.gatePreset, -- 1534
					act.zoneIdx -- 1534
				) -- 1534
			end -- 1534
		elseif act.type == "openChapters" then -- 1534
			fe.menus:setArchiveState(profile) -- 1537
			fe.menus:refreshSaveSlots() -- 1538
			fe.menus:openChapters() -- 1539
			fe.screen = "chapters" -- 1540
		elseif act.type == "openControls" then -- 1540
			fe.menus:resetInput() -- 1542
			fe.screen = "controls" -- 1543
		elseif act.type == "openSaves" then -- 1543
			fe.menus:openSaves(false) -- 1545
			fe.screen = "saves" -- 1546
		elseif act.type == "openSettings" then -- 1546
			fe.menus:openSettings() -- 1548
			fe.screen = "settings" -- 1549
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1549
			if loadOfficialSlot(act.slot) ~= nil then -- 1549
				fe:showToast( -- 1552
					"已读取" .. slotDisplayName(act.slot), -- 1552
					2 -- 1552
				) -- 1552
			else -- 1552
				fe:showToast("读取存档失败", 2.2) -- 1554
			end -- 1554
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1554
			deleteSaveSlotById(act.slot) -- 1557
		elseif act.type == "openHistory" then -- 1557
			fe.menus:openHistory(true) -- 1559
			fe.screen = "history" -- 1560
		elseif act.type == "backEpilogue" then -- 1560
			fe.menus:resetInput() -- 1562
			fe.screen = "epilogue" -- 1563
		elseif act.type == "backTitle" then -- 1563
			fe.menus:resetInput() -- 1565
			fe.screen = "title" -- 1566
		elseif act.type == "backPause" then -- 1566
			fe.menus:resetInput() -- 1568
			fe.screen = "play" -- 1569
		elseif act.type == "quit" then -- 1569
			quitGame() -- 1571
		end -- 1571
		return -- 1573
	end -- 1573
	if play == nil then -- 1573
		ensurePlay() -- 1578
	end -- 1578
	if play == nil then -- 1578
		return -- 1581
	end -- 1581
	local p = play -- 1583
	p.aimX = input.mx -- 1585
	p.aimY = input.my -- 1586
	local zoneTap = input.touchZoneTap -- 1588
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1588
		input.touchZoneTap = "" -- 1589
	end -- 1589
	if not p.paused and zoneTap ~= "" then -- 1589
		if zoneTap == "tactical:use" then -- 1589
			p:useTacticalItem() -- 1594
			input.fire.pressed = false -- 1595
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1595
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1597
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1597
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1599
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1599
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1601
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1601
			fe.roguelikeUi:closeLedger() -- 1603
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 1604
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1604
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1606
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1606
			fe:confirmCraftBenchFromTouch(p) -- 1608
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1608
			local cIdx = __TS__ParseInt( -- 1610
				string.sub(zoneTap, 12), -- 1610
				10 -- 1610
			) -- 1610
			if cIdx >= 0 then -- 1610
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1612
			end -- 1612
		elseif zoneTap == "tutorial:reset" and p.room.key == "tutorial" then -- 1612
			local ____opt_145 = p.tutorialDirector -- 1612
			if ____opt_145 ~= nil then -- 1612
				____opt_145:resetStep(p) -- 1615
			end -- 1615
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1616
			input.fire.pressed = false -- 1617
		elseif zoneTap == "tutorial:skip" and p.room.key == "tutorial" then -- 1617
			local ____opt_147 = p.tutorialDirector -- 1617
			if ____opt_147 ~= nil then -- 1617
				____opt_147:skipStep(p) -- 1619
			end -- 1619
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1620
			input.fire.pressed = false -- 1621
		elseif zoneTap == "jit:dismiss" then -- 1621
			local jitKind = fe.jitTip.activeKind -- 1623
			if jitKind == "reload" and not input.settings.reloadTipSeen then -- 1623
				input.settings.reloadTipSeen = true -- 1625
				saveControlSettings(input.settings) -- 1626
			elseif jitKind == "craft" and not input.settings.craftTipSeen then -- 1626
				input.settings.craftTipSeen = true -- 1628
				saveControlSettings(input.settings) -- 1629
			end -- 1629
			fe.jitTip:dismiss() -- 1631
			input.fire.pressed = false -- 1632
		end -- 1632
	end -- 1632
	if not p.paused and p.escortFailed then -- 1632
		local deathAction = "" -- 1638
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1638
			deathAction = "retry" -- 1640
		elseif zoneTap == "escort:title" then -- 1640
			deathAction = "title" -- 1642
		else -- 1642
			if input.navLeft or input.navPrevTab then -- 1642
				fe.roguelikeUi.deathSelected = 0 -- 1645
			elseif input.navRight or input.navNextTab then -- 1645
				fe.roguelikeUi.deathSelected = 1 -- 1647
			end -- 1647
			if input.pause.pressed or input.navBack then -- 1647
				deathAction = "title" -- 1650
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1650
				deathAction = "retry" -- 1652
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1652
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1654
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1654
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1657
			end -- 1657
		end -- 1657
		if deathAction == "retry" then -- 1657
			input:consumeEdges() -- 1661
			p:confirmEscortRestart() -- 1662
			applyRoomTransition(p) -- 1663
			return -- 1664
		end -- 1664
		if deathAction == "title" then -- 1664
			input:consumeEdges() -- 1667
			fe.audio:stopRoomTransient() -- 1668
			fe.menus:resetInput() -- 1669
			fe.screen = "title" -- 1670
			input:clearTransient(true) -- 1671
			return -- 1672
		end -- 1672
		input.pause.pressed = false -- 1674
		input.retry.pressed = false -- 1675
		input.fire.pressed = false -- 1676
	end -- 1676
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1676
		clock:reset() -- 1680
		fe:renderPlay( -- 1681
			frameDt, -- 1681
			p, -- 1681
			input, -- 1681
			stageVp.stageW, -- 1681
			stageVp.stageH -- 1681
		) -- 1681
		input:consumeEdges() -- 1682
		return -- 1683
	end -- 1683
	local offers = p:getStoryTalentOffers() -- 1686
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1686
		if fe.hud.talentSelected >= #offers then -- 1686
			fe.hud.talentSelected = 0 -- 1689
		end -- 1689
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1689
			local idx = __TS__ParseInt( -- 1692
				string.sub(zoneTap, 8), -- 1692
				10 -- 1692
			) -- 1692
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1692
				fe.hud.talentSelected = idx -- 1694
				input.fire.pressed = false -- 1695
			end -- 1695
		else -- 1695
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1698
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1701
			if totalDelta ~= 0 then -- 1701
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1703
				input.talentDelta = 0 -- 1704
			end -- 1704
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1704
				p:chooseTalent(fe.hud.talentSelected) -- 1707
				input.talentConfirm = false -- 1708
				input.fire.pressed = false -- 1709
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1709
				input.fire.pressed = false -- 1712
			end -- 1712
		end -- 1712
	end -- 1712
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1712
		if input.navConfirm then -- 1712
			input.interact.pressed = true -- 1720
		end -- 1720
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1722
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1722
			local profileSaved = flushProfile() -- 1724
			if profileSaved then -- 1724
				clearFinishedAutosave(p) -- 1725
			end -- 1725
			fe.audio:stopRoomTransient() -- 1726
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1727
			fe.screen = "epilogue" -- 1731
			input:clearTransient(true) -- 1732
			input:consumeEdges() -- 1733
			return -- 1734
		end -- 1734
	end -- 1734
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1734
		p:closeCraftBench() -- 1739
		input:consumeEdges() -- 1740
		return -- 1741
	end -- 1741
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1741
		input.pause.pressed = true -- 1744
		input.fire.pressed = false -- 1745
		input.fire.held = false -- 1746
		input.uiPressed = false -- 1747
	end -- 1747
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1747
		p.paused = true -- 1750
		p:cancelBottleAim(input) -- 1751
		saveCurrentSession() -- 1752
		fe.menus:openPause() -- 1753
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 1754
		input:clearTransient(true) -- 1755
		input:consumeEdges() -- 1756
	end -- 1756
	if p.paused then -- 1756
		clock:reset() -- 1761
		local pauseAct = fe:renderPlay( -- 1762
			frameDt, -- 1762
			p, -- 1762
			input, -- 1762
			stageVp.stageW, -- 1762
			stageVp.stageH -- 1762
		) -- 1762
		input:consumeEdges() -- 1763
		if pauseAct.type == "resume" then -- 1763
			p.paused = false -- 1765
		elseif pauseAct.type == "tutorialResetStep" then -- 1765
			p.paused = false -- 1767
			local ____opt_149 = p.tutorialDirector -- 1767
			if ____opt_149 ~= nil then -- 1767
				____opt_149:resetStep(p) -- 1768
			end -- 1768
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1769
		elseif pauseAct.type == "tutorialSkipStep" then -- 1769
			p.paused = false -- 1771
			local ____opt_151 = p.tutorialDirector -- 1771
			if ____opt_151 ~= nil then -- 1771
				____opt_151:skipStep(p) -- 1772
			end -- 1772
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1773
		elseif pauseAct.type == "retry" then -- 1773
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1773
				p:restartEscortRun() -- 1776
				applyRoomTransition(p) -- 1777
			else -- 1777
				resetGateHpBeforeRetry(p) -- 1779
				ensurePlay({checkpoint = p.checkpoint}) -- 1780
			end -- 1780
		elseif pauseAct.type == "openChapters" then -- 1780
			fe.audio:stopRoomTransient() -- 1783
			fe.audio:setPaused(false) -- 1784
			fe.menus:setArchiveState(profile) -- 1785
			fe.menus:refreshSaveSlots() -- 1786
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or nil) -- 1787
			fe.menus:openChapters(current, p.storyRoute, activeZone) -- 1792
			fe.screen = "chapters" -- 1793
		elseif pauseAct.type == "toggleFullscreen" then -- 1793
			toggleFullscreen() -- 1795
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1795
			saveToManualSlot(pauseAct.slot) -- 1797
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1797
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1797
				fe:showToast( -- 1800
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1800
					2 -- 1800
				) -- 1800
			else -- 1800
				fe:showToast("读取存档失败", 2.2) -- 1802
			end -- 1802
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1802
			deleteSaveSlotById(pauseAct.slot) -- 1805
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1805
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1805
				fe.menus:confirmUnsavedExit(pauseAct) -- 1808
			elseif pauseAct.type == "quit" then -- 1808
				quitGame(false) -- 1810
			else -- 1810
				fe.menus:refreshSaveSlots() -- 1812
				fe.audio:stopRoomTransient() -- 1813
				trimUnusedCache() -- 1814
				fe.menus:resetInput() -- 1815
				fe.screen = "title" -- 1816
			end -- 1816
		end -- 1816
		return -- 1819
	end -- 1819
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1822
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" -- 1823
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then -- 1823
		input:consumeEdges() -- 1827
		if p.room.key == "tutorial" then -- 1827
			local ____opt_153 = p.tutorialDirector -- 1827
			if ____opt_153 ~= nil then -- 1827
				____opt_153:resetStep(p) -- 1829
			end -- 1829
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1830
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then -- 1830
			p:restartEscortRun() -- 1833
			applyRoomTransition(p) -- 1834
		else -- 1834
			resetGateHpBeforeRetry(p) -- 1837
			ensurePlay({checkpoint = p.checkpoint}) -- 1838
		end -- 1838
		return -- 1840
	end -- 1840
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1843
	if worldPromptClick == "tap" then -- 1843
		input.interact.pressed = true -- 1845
		input.interact.held = true -- 1846
		input.frameInteractPressed = true -- 1847
		input.fire.pressed = false -- 1848
		input.fire.held = false -- 1849
	elseif worldPromptClick == "hold" then -- 1849
		if input.uiPressed or input.fire.pressed then -- 1849
			input.interact.pressed = true -- 1852
			input.frameInteractPressed = true -- 1853
		end -- 1853
		input.interact.held = true -- 1855
		input.fire.pressed = false -- 1856
		input.fire.held = false -- 1857
	end -- 1857
	local ____temp_157 = p.room.key == "tutorial" -- 1860
	if ____temp_157 then -- 1860
		local ____opt_155 = p.tutorialGuide -- 1860
		____temp_157 = (____opt_155 and ____opt_155.completed) == true -- 1860
	end -- 1860
	local tutorialDoneModal = ____temp_157 -- 1860
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1861
	local i = 0 -- 1862
	do -- 1862
		i = 0 -- 1863
		while i < steps do -- 1863
			input:beginStep(i == 0) -- 1864
			p:update(STEP, input) -- 1865
			input:endStep() -- 1866
			if p.wantRoom ~= "" then -- 1866
				break -- 1868
			end -- 1868
			i = i + 1 -- 1863
		end -- 1863
	end -- 1863
	if applyRoomTransition(p) then -- 1863
		return -- 1874
	end -- 1874
	local profileSaved = flushProfileOnFrame() -- 1878
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1878
		runPlaySeconds = runPlaySeconds + math.min( -- 1880
			0.1, -- 1880
			math.max(0, frameDt) -- 1880
		) -- 1880
		autosaveTimer = autosaveTimer + math.min( -- 1881
			0.1, -- 1881
			math.max(0, frameDt) -- 1881
		) -- 1881
		if autosaveCooldown > 0 then -- 1881
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1883
		end -- 1883
	end -- 1883
	if p.run.finished then -- 1883
		if profileSaved then -- 1883
			clearFinishedAutosave(p) -- 1887
		end -- 1887
	elseif p.sessionDirty then -- 1887
		if appClock >= autosaveRetryAt then -- 1887
			saveCurrentSession() -- 1889
		end -- 1889
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1889
		local sig = sessionMilestoneSignature(p) -- 1891
		if lastAutosaveSig == "" then -- 1891
			lastAutosaveSig = sig -- 1893
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1893
			saveCurrentSession() -- 1895
		end -- 1895
	end -- 1895
	local playAct = fe:renderPlay( -- 1898
		frameDt, -- 1898
		p, -- 1898
		input, -- 1898
		stageVp.stageW, -- 1898
		stageVp.stageH -- 1898
	) -- 1898
	if playAct.type == "tutorialResetStep" then -- 1898
		local ____opt_158 = p.tutorialDirector -- 1898
		if ____opt_158 ~= nil then -- 1898
			____opt_158:resetStep(p) -- 1900
		end -- 1900
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1901
	elseif playAct.type == "tutorialSkipStep" then -- 1901
		local ____opt_160 = p.tutorialDirector -- 1901
		if ____opt_160 ~= nil then -- 1901
			____opt_160:skipStep(p) -- 1903
		end -- 1903
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1904
	elseif playAct.type == "start" then -- 1904
		input:clearTransient(true) -- 1906
		if clearSessionForRestart() then -- 1906
			enterPlayRoom( -- 1907
				officialStartIndex(), -- 1907
				"official", -- 1907
				true -- 1907
			) -- 1907
		end -- 1907
	elseif playAct.type == "toTitle" then -- 1907
		fe.menus:refreshSaveSlots() -- 1909
		fe.audio:stopRoomTransient() -- 1910
		trimUnusedCache() -- 1911
		fe.menus:resetInput() -- 1912
		fe.screen = "title" -- 1913
		input:clearTransient(true) -- 1914
	end -- 1914
end -- 1914
profile = emptySave() -- 36
profileStatus = "missing" -- 37
local profileDetail = "" -- 38
current = 0 -- 39
viewW = 0 -- 40
viewH = 0 -- 41
clock = __TS__New(StepClock) -- 45
stageVp = computeStageViewport(1280, 720) -- 46
menuVp = computeMenuViewport(stageVp) -- 48
audioUnlocked = false -- 50
appClock = 0 -- 51
local lastBackPressClock = -10 -- 52
runPlaySeconds = 0 -- 53
autosaveTimer = 0 -- 54
AUTOSAVE_INTERVAL_AFTER_WRITE = 2.5 -- 55
autosaveCooldown = 0 -- 56
autosaveRetryAt = 0 -- 57
profileRetryAt = 0 -- 58
finishedAutosaveRetryAt = 0 -- 60
lastAutosaveSig = "" -- 61
windowFocused = true -- 62
lastKbmActivitySeq = 0 -- 63
pendingWinSizeSaveTimer = -1 -- 65
suppressWinSizeSaveUntil = 0 -- 67
pendingWindowClampCheck = -1 -- 70
pendingWindowClampToast = "" -- 71
startupNoticeShown = false -- 72
lastSafeSig = "" -- 73
safeProbeTimer = 0 -- 74
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 75
local WINDOW_CLAMP_CHECK_DELAY = 0.5 -- 114
local function scheduleWindowClampCheck(reqW, reqH) -- 116
	if not isDesktopNative() or not canToggleFullscreen() or testViewportOverride ~= nil then -- 116
		return -- 118
	end -- 118
	startupRequestedWinSize = {w = reqW, h = reqH} -- 120
	pendingWindowClampCheck = WINDOW_CLAMP_CHECK_DELAY -- 121
end -- 116
local function isReleaseBuild() -- 161
	return isReleaseMode() -- 162
end -- 161
--- 统一应用「窗口/应用前台焦点」状态：真实 AppEvent 路径与验收模拟共用同一入口，
-- 保证音频挂起/恢复、电源空闲与前台判定只有一份实现。
local function applyWindowFocusState(focused, eventLabel) -- 169
	windowFocused = focused -- 170
	if fe ~= nil then -- 170
		if focused then -- 170
			local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 174
			fe.audio:setPaused(pausedNow) -- 175
			fe.audio:setAppSuspended(false) -- 176
			fe.audio:diagEvent(("focusGained(" .. eventLabel) .. ")") -- 177
		else -- 177
			local immediateFreeze = eventLabel == "DidEnterBackground" or not isDesktopNative() and eventLabel == "WillEnterBackground" -- 180
			fe.audio:diagEvent(("focusLost(" .. eventLabel) .. ")") -- 182
			fe.audio:setAppSuspended(true, immediateFreeze) -- 183
		end -- 183
	end -- 183
	syncPowerMode() -- 186
end -- 169
local function handleBackButton() -- 279
	if fe == nil then -- 279
		return -- 281
	end -- 281
	if fe.screen == "splash" then -- 281
		fe.menus:resetSplash() -- 284
		fe.screen = "title" -- 285
		fe.menus:resetInput() -- 286
		return -- 287
	end -- 287
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 287
		fe.menus:triggerBack() -- 290
		return -- 291
	end -- 291
	if fe.screen == "title" then -- 291
		if not canQuitApp() then -- 291
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 295
			return -- 296
		end -- 296
		if appClock - lastBackPressClock <= 2 then -- 296
			quitGame() -- 299
		else -- 299
			lastBackPressClock = appClock -- 301
			fe:showToast("再按一次返回退出游戏", 2) -- 302
		end -- 302
		return -- 304
	end -- 304
	if fe.screen == "play" and play ~= nil then -- 304
		if play.escortFailed then -- 304
			fe.audio:stopRoomTransient() -- 308
			fe.menus:resetInput() -- 309
			fe.screen = "title" -- 310
			if input ~= nil then -- 310
				input:clearTransient(true) -- 311
			end -- 311
			return -- 312
		end -- 312
		if fe.roguelikeUi:isLedgerOpen() then -- 312
			fe.roguelikeUi:closeLedger() -- 315
			return -- 316
		end -- 316
		if play.paused then -- 316
			fe.menus:triggerBack() -- 319
			return -- 320
		end -- 320
		if play.craftBench.active then -- 320
			play:closeCraftBench() -- 323
			return -- 324
		end -- 324
		play.paused = true -- 326
		play:cancelBottleAim(input) -- 327
		saveCurrentSession() -- 328
		fe.menus:openPause() -- 329
		if input ~= nil then -- 329
			input:clearTransient(true) -- 330
		end -- 330
	end -- 330
end -- 279
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 339
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 341
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 341
		quitGame() -- 343
		return -- 344
	end -- 344
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 347
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 347
		fe.screen = "play" -- 349
	end -- 349
	if fe.screen == "splash" then -- 349
		fe.menus:resetSplash() -- 352
		fe.screen = "title" -- 353
		fe.menus:focusQuit("title") -- 354
		fe:showToast( -- 355
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 355
			2.6 -- 355
		) -- 355
		return -- 356
	end -- 356
	if fe.screen == "play" and play ~= nil then -- 356
		if fe.roguelikeUi:isLedgerOpen() then -- 356
			fe.roguelikeUi:closeLedger() -- 360
		end -- 360
		if not play.paused then -- 360
			if play.craftBench.active then -- 360
				play:closeCraftBench() -- 364
			end -- 364
			play.paused = true -- 366
			play:cancelBottleAim(input) -- 367
			local saved = saveCurrentSession() -- 368
			fe.menus:openPause() -- 369
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 370
			if input ~= nil then -- 370
				input:clearTransient(true) -- 371
			end -- 371
			syncPowerMode() -- 372
			fe:showToast( -- 373
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 373
				3 -- 373
			) -- 373
			return -- 374
		end -- 374
		fe.menus:focusQuit("play") -- 376
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 377
		fe:showToast( -- 378
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 378
			2.6 -- 378
		) -- 378
		return -- 379
	end -- 379
	if fe.screen == "title" then -- 379
		fe.menus:focusQuit("title") -- 382
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 383
		fe:showToast( -- 384
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 384
			2.6 -- 384
		) -- 384
		return -- 385
	end -- 385
	fe.screen = "title" -- 387
	fe.menus:focusQuit("title") -- 388
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 389
	fe:showToast( -- 390
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 390
		2.6 -- 390
	) -- 390
end -- 339
function ____exports.start(parent, _initialMode, startScreen) -- 712
	if _initialMode == nil then -- 712
		_initialMode = 1 -- 712
	end -- 712
	if startScreen == nil then -- 712
		startScreen = "title" -- 712
	end -- 712
	root = parent -- 713
	local loaded = loadSave() -- 717
	profile = loaded.state -- 718
	profileStatus = loaded.status -- 719
	profileDetail = loaded.detail -- 720
	fe = __TS__New(WatchFrontend, parent) -- 721
	fe.screen = startScreen -- 722
	if startScreen == "splash" then -- 722
		fe.menus:resetSplash() -- 724
	end -- 724
	fe.menus:setArchiveState(profile) -- 726
	fe.menus:refreshSaveSlots() -- 727
	fe:setVisible(true) -- 728
	input = __TS__New(Input) -- 730
	fe.audio:applyUserVolumes(input.settings) -- 731
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 732
	if input.settings.muted then -- 732
		fe.audio:setAllMuted(true) -- 734
	end -- 734
	fe.menus.onToggleFullscreen = function() -- 736
		toggleFullscreen() -- 737
	end -- 736
	fe.menus.onViewportSettingsChanged = function() -- 739
		applySize() -- 740
	end -- 739
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 739
		do -- 739
			pcall(function() -- 739
				if input.settings.fullscreen then -- 739
					if not App.fullScreen then -- 739
						suppressWinSizeSaveUntil = appClock + 1.2 -- 747
						pendingWinSizeSaveTimer = -1 -- 748
						App.fullScreen = true -- 749
					end -- 749
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 749
					local reqW = input.settings.winWidth -- 752
					local reqH = input.settings.winHeight -- 753
					local curSize = App.winSize -- 754
					if math.abs(curSize.width - reqW) > 2 or math.abs(curSize.height - reqH) > 2 then -- 754
						suppressWinSizeSaveUntil = appClock + 1.2 -- 757
						pendingWinSizeSaveTimer = -1 -- 758
						App.winSize = Size(reqW, reqH) -- 759
						scheduleWindowClampCheck(reqW, reqH) -- 761
					end -- 761
				end -- 761
			end) -- 761
		end -- 761
	end -- 761
	windowFocused = true -- 768
	lastAppliedIdle = nil -- 769
	startupNoticeShown = false -- 770
	syncPowerMode() -- 771
	input:attach( -- 772
		parent, -- 772
		{ -- 772
			onFirstUserGesture = function() -- 773
				onFirstUserGesture() -- 774
			end, -- 773
			onToggleFullscreen = function() -- 776
				toggleFullscreen() -- 777
			end, -- 776
			onKeyDownEvent = function(____, key) -- 779
				if input == nil then -- 779
					return -- 781
				end -- 781
				local kbmActive = input:isKbmMode() -- 783
				local modeLocked = input:isModeLocked() -- 784
				local allowKbmGameplay = kbmActive or not modeLocked -- 785
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 786
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 787
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 787
					if not allowKbmGameplay then -- 787
						return -- 792
					end -- 792
					if key == "1" or key == "2" or key == "3" then -- 792
						input:requestPickRoom(__TS__Number(key)) -- 795
						return -- 796
					end -- 796
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 796
						play:toggleArtifactWeapon() -- 799
						return -- 800
					end -- 800
				end -- 800
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 800
					if allowKbmGameplay then -- 800
						fe.menus:onKeyEvent(key) -- 805
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 805
						fe.menus:onKeyEvent(key) -- 810
					end -- 810
				end -- 810
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 810
					if key == "E" then -- 810
						input.interact.pressed = true -- 815
					elseif key == "Space" then -- 815
						input.jump.pressed = true -- 817
					elseif key == "Escape" then -- 817
						input.pause.pressed = true -- 819
					end -- 819
				end -- 819
			end -- 779
		} -- 779
	) -- 779
	parent:gslot( -- 826
		"AppChange", -- 826
		function(settingName) -- 826
			if settingName == "Size" then -- 826
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 828
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 829
				if curW > 0 and curH > 0 then -- 829
					viewW = curW -- 831
					viewH = curH -- 832
					applySize() -- 833
				end -- 833
				if input ~= nil and isDesktopNative() and appClock >= suppressWinSizeSaveUntil then -- 833
					pendingWinSizeSaveTimer = 0.45 -- 836
				end -- 836
				return -- 838
			end -- 838
			if input == nil or not isDesktopNative() then -- 838
				return -- 841
			end -- 841
			if settingName == "FullScreen" then -- 841
				suppressWinSizeSaveUntil = appClock + 0.8 -- 844
				pendingWinSizeSaveTimer = -1 -- 845
				do -- 845
					pcall(function() -- 845
						input.settings.fullscreen = App.fullScreen -- 847
						saveControlSettings(input.settings) -- 848
					end) -- 848
				end -- 848
			end -- 848
		end -- 826
	) -- 826
	parent:gslot( -- 856
		"AppEvent", -- 856
		function(eventType, payload) -- 856
			if eventType == "BackButton" then -- 856
				handleBackButton() -- 858
				return -- 859
			end -- 859
			if eventType == "LowMemory" then -- 859
				trimUnusedCache() -- 862
				return -- 863
			end -- 863
			if eventType == "WindowClose" then -- 863
				handleWindowClose(type(payload) == "number" and payload or nil) -- 866
				return -- 867
			end -- 867
			if eventType == "Quit" or eventType == "Shutdown" then -- 867
				flushProfile() -- 870
				saveCurrentSession() -- 871
				if input ~= nil then -- 871
					input:clearTransient(false) -- 872
				end -- 872
				if fe ~= nil then -- 872
					fe.audio:flushDiag() -- 873
				end -- 873
				return -- 874
			end -- 874
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 874
				windowFocused = false -- 877
				if play ~= nil and play.craftBench.active then -- 877
					play:closeCraftBench() -- 879
				end -- 879
				flushProfile() -- 881
				saveCurrentSession() -- 882
				if input ~= nil then -- 882
					input:clearTransient(true) -- 883
				end -- 883
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 883
					play.paused = true -- 885
					play:cancelBottleAim(input) -- 886
					fe.menus:openPause() -- 887
					fe.audio:setPaused(true) -- 888
				end -- 888
				applyWindowFocusState(false, eventType) -- 890
				return -- 891
			end -- 891
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" or eventType == "WindowShown" then -- 891
				applyWindowFocusState(true, eventType) -- 894
				if isMobilePlatform() then -- 894
					safeProbeTimer = 0 -- 896
					refreshViewportIfSafeChanged() -- 897
				end -- 897
			end -- 897
		end -- 856
	) -- 856
	viewW = View.size.width -- 902
	viewH = View.size.height -- 903
	applySize() -- 904
	local reg = _G.package.loaded -- 907
	reg["watch.input"] = input -- 908
	reg["watch.touch"] = input:getTouchRouter() -- 909
	reg["watch.gamepad"] = input:getGamepadRouter() -- 910
	reg["watch.fe"] = { -- 911
		setWindowFocused = function(focused) -- 913
			applyWindowFocusState(focused, "debug-sim") -- 914
		end, -- 913
		setScreen = function(sc) -- 916
			if fe == nil then -- 916
				return -- 918
			end -- 918
			clock:reset() -- 920
			fe.screen = sc -- 921
			if sc == "splash" then -- 921
				fe.menus:resetSplash() -- 923
			elseif sc == "chapters" then -- 923
				fe.menus:setArchiveState(profile) -- 925
				fe.menus:openChapters() -- 926
			elseif sc == "epilogue" then -- 926
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 928
			elseif sc == "history" then -- 928
				fe.menus:openHistory(false) -- 933
			else -- 933
				fe.menus:resetInput() -- 935
			end -- 935
			if sc == "play" then -- 935
				ensurePlay() -- 938
			end -- 938
		end, -- 916
		jumpRoom = function(keyOrIdx) -- 941
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 942
			if idx >= 0 and idx < #ROOMS then -- 942
				enterPlayRoom(idx, "debug") -- 944
			end -- 944
		end, -- 941
		getPlay = function() return play end, -- 947
		getFrontend = function() return fe end, -- 948
		startStory = function(seed) -- 950
			enterPlayRoom( -- 951
				officialStartIndex(), -- 951
				"official", -- 951
				true, -- 951
				seed -- 951
			) -- 951
			return play -- 952
		end, -- 950
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 955
			enterPlayRoom( -- 956
				idx, -- 956
				"chapter", -- 956
				false, -- 956
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 956
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 957
				gatePreset -- 957
			) -- 957
			return play -- 958
		end, -- 955
		startTutorial = function() return startTutorialStage() end, -- 961
		getStoryRun = function() return storyRun end, -- 962
		getProfilePending = function() return profilePending() end, -- 963
		flushProfileNow = function() return flushProfile() end, -- 964
		getProfile = function() return profile end, -- 966
		getProfileStatus = function() return profileStatus end, -- 967
		getProfileDetail = function() return profileDetail end, -- 968
		useTestSave = function(name) -- 969
			setSaveFile(name) -- 970
			setSessionFile(name == "" and "" or name .. ".session") -- 971
			clearProfilePending() -- 972
			local loaded = loadSave() -- 973
			profile = loaded.state -- 974
			profileStatus = loaded.status -- 975
			profileDetail = loaded.detail -- 976
			if fe ~= nil then -- 976
				fe.menus:setArchiveState(profile) -- 977
			end -- 977
			if fe ~= nil then -- 977
				fe.menus:refreshSaveSlots() -- 978
			end -- 978
		end, -- 969
		useTestSession = function(name) -- 980
			setSessionFile(name) -- 981
			if fe ~= nil then -- 981
				fe.menus:refreshSaveSlots() -- 982
			end -- 982
		end, -- 980
		getSessionFile = getSessionFile, -- 984
		hasSessionSave = hasSessionSave, -- 985
		saveSessionNow = function() return saveCurrentSession() end, -- 986
		clearSessionNow = function() -- 987
			local ok = clearSession() -- 988
			if fe ~= nil then -- 988
				fe.menus:refreshSaveSlots() -- 989
			end -- 989
			return ok -- 990
		end, -- 987
		continueStory = function() return continueOfficialStory() end, -- 992
		listSaveSlots = function() return listSaveSlots() end, -- 993
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 994
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 995
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 996
		canSaveSession = function() return canSaveSession() end, -- 997
		saveNow = function() return saveSave(profile) end, -- 998
		getSaveFile = getSaveFile, -- 999
		isRelease = function() return isReleaseBuild() end, -- 1000
		getReleaseVersion = function() -- 1001
			local ____opt_63 = getReleaseConfig() -- 1001
			return ____opt_63 and ____opt_63.version or "dev" -- 1001
		end, -- 1001
		toggleFullscreen = function() return toggleFullscreen() end, -- 1002
		quitGame = function() return quitGame() end, -- 1003
		handleBackButton = function() return handleBackButton() end, -- 1004
		getViewport = function() return stageVp end, -- 1005
		getTargetId = function() return getActiveTarget().id end, -- 1006
		getTouchController = function() return input and input:getTouchControls() end, -- 1007
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 1008
		getGamepad = function() return input and input:getGamepadRouter() end, -- 1009
		setGamepadSim = function(state) -- 1010
			if input ~= nil then -- 1010
				input:setGamepadSim(state) -- 1011
			end -- 1011
		end, -- 1010
		injectTouch = function(phase, id, x, y, fromMouse) -- 1013
			if input ~= nil then -- 1013
				input:injectTouch( -- 1014
					phase, -- 1014
					id, -- 1014
					x, -- 1014
					y, -- 1014
					fromMouse -- 1014
				) -- 1014
			end -- 1014
		end, -- 1013
		injectMouseEvent = function(phase, x, y, button) -- 1016
			if input ~= nil then -- 1016
				input:injectMouseEvent(phase, x, y, button) -- 1017
			end -- 1017
		end, -- 1016
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 1019
		setInputMode = function(m) -- 1020
			if input ~= nil then -- 1020
				input:setInputMode(m) -- 1021
			end -- 1021
		end, -- 1020
		setModePref = function(pref) -- 1023
			if input ~= nil then -- 1023
				input:setModePref(pref) -- 1024
			end -- 1024
		end, -- 1023
		applyViewportForTest = function(w, h) -- 1026
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 1026
				testViewportOverride = {w = w, h = h} -- 1028
				viewW = w -- 1029
				viewH = h -- 1030
			else -- 1030
				testViewportOverride = nil -- 1032
				viewW = View.size.width -- 1033
				viewH = View.size.height -- 1034
			end -- 1034
			applySize() -- 1036
			return stageVp -- 1037
		end, -- 1026
		getToast = function() return fe and fe:getToastText() or "" end -- 1039
	} -- 1039
	if startScreen == "play" then -- 1039
		ensurePlay() -- 1043
	end -- 1043
	parent:schedule(function(frameDt) -- 1046
		tick(frameDt) -- 1047
		return false -- 1048
	end) -- 1046
end -- 712
return ____exports -- 712