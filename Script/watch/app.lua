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
local GATE_COUNT_END = ____play.GATE_COUNT_END -- 5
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
			targetRun.story.hp = math.max( -- 1111
				1, -- 1111
				math.floor(targetRun.story.maxHp * 0.6) -- 1111
			) -- 1111
		elseif gatePreset == "full" then -- 1111
			targetRun.story.hp = targetRun.story.maxHp -- 1113
		end -- 1113
		return -- 1115
	end -- 1115
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then -- 1115
		targetRun.joined = true -- 1118
		return -- 1119
	end -- 1119
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1119
		targetRun.story.route = "child" -- 1123
		targetRun.story.settled = true -- 1124
		targetRun.story.countTick = GATE_COUNT_END -- 1125
	elseif roomKey == "gatepath" or roomKey == "north_road" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 1125
		targetRun.story.route = "soldier" -- 1128
		targetRun.story.settled = true -- 1129
		targetRun.joined = true -- 1130
		targetRun.story.handDone = true -- 1131
		targetRun.story.tied = true -- 1132
		local ____targetRun_story_90 = targetRun.story -- 1133
		local ____targetRun_story_maxHp_89 = targetRun.story.maxHp -- 1133
		targetRun.story.maxHpAtGate = ____targetRun_story_maxHp_89 -- 1133
		____targetRun_story_90.hpAtGate = ____targetRun_story_maxHp_89 -- 1133
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1133
			targetRun.story.carry = true -- 1135
		end -- 1135
		if roomKey == "escort4" or roomKey == "escort5" then -- 1135
			targetRun.inventory.wood = 2 -- 1138
			targetRun.inventory.bell = 1 -- 1139
		end -- 1139
		if roomKey == "escort3" or roomKey == "north_road" then -- 1139
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1142
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1143
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1144
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1145
		end -- 1145
	end -- 1145
end -- 1100
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset, zoneIdx) -- 1150
	if source == nil then -- 1150
		source = "debug" -- 1152
	end -- 1152
	if fresh == nil then -- 1152
		fresh = false -- 1153
	end -- 1153
	current = idx -- 1159
	clock:reset() -- 1160
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1160
		fe.audio:setAppSuspended(false) -- 1163
		fe.audio:diagEvent("enter-room-resume:" .. tostring(ROOMS[idx + 1] ~= nil and ROOMS[idx + 1].key or idx)) -- 1164
	end -- 1164
	if fe ~= nil then -- 1164
		fe.screen = "play" -- 1167
	end -- 1167
	play = nil -- 1169
	if fresh or source == "chapter" or storyRun == nil then -- 1169
		storyRun = createRun( -- 1172
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1172
			source, -- 1172
			profile -- 1172
		) -- 1172
		if fresh or source == "official" then -- 1172
			autosaveRetryAt = 0 -- 1174
			autosaveCooldown = 0 -- 1175
			runPlaySeconds = 0 -- 1176
			autosaveTimer = 0 -- 1177
			lastAutosaveSig = "" -- 1178
		end -- 1178
		if source == "chapter" then -- 1178
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1181
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1182
		end -- 1182
	else -- 1182
		storyRun.source = source -- 1185
	end -- 1185
	ensurePlay() -- 1187
	local firstPlay = play -- 1189
	if firstPlay ~= nil then -- 1189
		local key = ROOMS[current + 1].key -- 1191
		if key == "city_night" and zoneIdx ~= nil and zoneIdx > 0 then -- 1191
			firstPlay:applyCityNightZone(zoneIdx) -- 1193
			if fe ~= nil then -- 1193
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1194
			end -- 1194
		elseif key == "north_road" and zoneIdx ~= nil then -- 1194
			firstPlay:applyNorthRoadZone(zoneIdx) -- 1196
			if fe ~= nil then -- 1196
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1197
			end -- 1197
		elseif (key == "prologue" or key == "city_night") and (fresh and source == "official" or source == "chapter") then -- 1197
			firstPlay.phase = "prologue-wake" -- 1200
		end -- 1200
	end -- 1200
	flushProfile() -- 1203
end -- 1203
function startTutorialStage() -- 1207
	clock:reset() -- 1208
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1208
		fe.audio:setAppSuspended(false) -- 1210
		fe.audio:diagEvent("enter-tutorial-resume") -- 1211
	end -- 1211
	if fe ~= nil then -- 1211
		fe.screen = "play" -- 1214
	end -- 1214
	local tutRun = createRun( -- 1216
		20261204, -- 1216
		"tutorial", -- 1216
		createArchive() -- 1216
	) -- 1216
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1217
	local reg = _G.package.loaded -- 1218
	reg["watch.play"] = play -- 1219
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1220
	if fe ~= nil then -- 1220
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1222
	end -- 1222
	return play -- 1224
end -- 1224
function applySize() -- 1227
	if root == nil then -- 1227
		return -- 1229
	end -- 1229
	root.size = Size(viewW, viewH) -- 1231
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1232
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1233
	menuVp = computeMenuViewport(stageVp) -- 1234
	lastSafeSig = safeSigOf(stageVp.safe) -- 1235
	if input ~= nil then -- 1235
		input:setStageViewport(stageVp) -- 1237
	end -- 1237
	if fe ~= nil then -- 1237
		fe:setStagePlacement(stageVp) -- 1240
	end -- 1240
end -- 1240
function syncFrameAdapters(frameDt) -- 1244
	if input == nil then -- 1244
		return -- 1246
	end -- 1246
	local target = input.target -- 1248
	if not target.supportsTouch and not target.supportsGamepad then -- 1248
		return -- 1250
	end -- 1250
	local p = play -- 1252
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1253
	local pausedPlay = isPlayMode and p ~= nil and p.paused -- 1255
	local fullscreenUi = fe ~= nil and fe:shouldUseFullscreenUi(pausedPlay) -- 1256
	local uiVp = fullscreenUi and menuVp or stageVp -- 1257
	local storyTalentBoxes = not fullscreenUi and target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1258
		p, -- 1260
		stageVp.stageW, -- 1260
		stageVp.stageH, -- 1260
		input:isTouchMode() -- 1260
	) or ({}) -- 1260
	local isFs = false -- 1263
	if target:canToggleFullscreen() then -- 1263
		do -- 1263
			local function ____catch() -- 1263
				isFs = false -- 1268
			end -- 1268
			local ____try = pcall(function() -- 1268
				isFs = App.fullScreen -- 1266
			end) -- 1266
			if not ____try then -- 1266
				____catch() -- 1266
			end -- 1266
		end -- 1266
	end -- 1266
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1271
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait and not fullscreenUi -- 1273
	local hudPauseBox = not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1274
	local tutorialQuick = not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and p.room.key == "tutorial" and p.tutorialGuide ~= nil and p.tutorialGuide.completed ~= true and not p.paused and fe:getTutorialQuickBoxes(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1280
	local ____temp_97 -- 1284
	if not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.reloadOpen and not p.craftBench.active and not p.talentModalActive and not p.escortFailed then -- 1284
		____temp_97 = fe:getJitTipCloseRect(stageVp.stageW, stageVp.stageH) -- 1286
	else -- 1286
		____temp_97 = nil -- 1287
	end -- 1287
	local jitTipClose = ____temp_97 -- 1284
	local ____input_129 = input -- 1288
	local ____input_syncFrame_130 = input.syncFrame -- 1288
	local ____temp_124 = fe ~= nil and fe.screen or "title" -- 1291
	local ____storyRun_125 = storyRun -- 1293
	local ____isPlayMode_100 -- 1294
	if isPlayMode then -- 1294
		____isPlayMode_100 = fe and fe.cam -- 1294
	else -- 1294
		____isPlayMode_100 = nil -- 1294
	end -- 1294
	local ____input_126 = input -- 1295
	local ____temp_101 -- 1296
	if fe ~= nil then -- 1296
		____temp_101 = fe.contract:isAssistHintsEnabled() -- 1296
	else -- 1296
		____temp_101 = true -- 1296
	end -- 1296
	local ____temp_102 -- 1297
	if fe ~= nil then -- 1297
		____temp_102 = fe.audio:isAllMuted() -- 1297
	else -- 1297
		____temp_102 = false -- 1297
	end -- 1297
	local ____isFs_127 = isFs -- 1298
	local ____storyTalentBoxes_128 = storyTalentBoxes -- 1299
	local ____temp_103 -- 1300
	if not fullscreenUi and p and fe then -- 1300
		____temp_103 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1300
	else -- 1300
		____temp_103 = nil -- 1300
	end -- 1300
	local ____fullscreenUi_106 -- 1301
	if fullscreenUi then -- 1301
		____fullscreenUi_106 = nil -- 1301
	else -- 1301
		____fullscreenUi_106 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1301
	end -- 1301
	local ____fullscreenUi_109 -- 1302
	if fullscreenUi then -- 1302
		____fullscreenUi_109 = nil -- 1302
	else -- 1302
		____fullscreenUi_109 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1302
	end -- 1302
	local ____temp_114 -- 1303
	if not fullscreenUi and (p and p.reloadOpen) then -- 1303
		____temp_114 = fe and fe:getReloadWheelLayout() -- 1303
	else -- 1303
		____temp_114 = nil -- 1303
	end -- 1303
	local ____temp_119 -- 1304
	if not fullscreenUi and (p and p.craftBench.active) then -- 1304
		____temp_119 = fe and fe:getCraftBenchSelectedIndex() -- 1304
	else -- 1304
		____temp_119 = nil -- 1304
	end -- 1304
	local ____temp_123 = not fullscreenUi -- 1305
	if ____temp_123 then -- 1305
		local ____temp_122 = fe and fe.roguelikeUi:isLedgerOpen() -- 1305
		if ____temp_122 == nil then -- 1305
			____temp_122 = false -- 1305
		end -- 1305
		____temp_123 = ____temp_122 -- 1305
	end -- 1305
	____input_syncFrame_130(____input_129, { -- 1288
		viewport = uiVp, -- 1289
		mode = 1, -- 1290
		screen = ____temp_124, -- 1291
		play = p, -- 1292
		run = ____storyRun_125, -- 1293
		cam = ____isPlayMode_100, -- 1294
		input = ____input_126, -- 1295
		assistHintsEnabled = ____temp_101, -- 1296
		isMuted = ____temp_102, -- 1297
		isFullscreen = ____isFs_127, -- 1298
		storyTalentBoxes = ____storyTalentBoxes_128, -- 1299
		escortDeathBoxes = ____temp_103, -- 1300
		ledgerBox = ____fullscreenUi_106, -- 1301
		talentToggleBox = ____fullscreenUi_109, -- 1302
		reloadWheelLayout = ____temp_114, -- 1303
		craftSelectedIdx = ____temp_119, -- 1304
		ledgerOpen = ____temp_123, -- 1305
		settingsOpen = settingsOpen, -- 1306
		hudPauseBox = hudPauseBox, -- 1307
		tutorialQuick = tutorialQuick, -- 1308
		jitTipClose = jitTipClose, -- 1309
		dt = frameDt -- 1310
	}) -- 1310
end -- 1310
function renderTouchOverlay() -- 1314
	if input ~= nil then -- 1314
		input:renderOverlay() -- 1315
	end -- 1315
end -- 1315
function tick(frameDt) -- 1318
	appClock = appClock + math.min( -- 1319
		0.05, -- 1319
		math.max(0, frameDt) -- 1319
	) -- 1319
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1320
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1321
	if w ~= viewW or h ~= viewH then -- 1321
		viewW = w -- 1323
		viewH = h -- 1324
		applySize() -- 1325
	elseif isMobilePlatform() then -- 1325
		safeProbeTimer = safeProbeTimer + math.min( -- 1328
			0.1, -- 1328
			math.max(0, frameDt) -- 1328
		) -- 1328
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1328
			safeProbeTimer = 0 -- 1330
			refreshViewportIfSafeChanged() -- 1331
		end -- 1331
	end -- 1331
	if input == nil then -- 1331
		return -- 1335
	end -- 1335
	local prevInputMode = input.inputMode -- 1337
	runWindowClampCheck(frameDt) -- 1338
	syncFrameAdapters(frameDt) -- 1339
	input:update(frameDt) -- 1340
	if input.inputMode ~= prevInputMode then -- 1340
		syncFrameAdapters(0) -- 1343
	end -- 1343
	if input.userInteracted then -- 1343
		onFirstUserGesture() -- 1347
	end -- 1347
	if input.kbmActivitySeq ~= lastKbmActivitySeq then -- 1347
		lastKbmActivitySeq = input.kbmActivitySeq -- 1352
		if not windowFocused then -- 1352
			windowFocused = true -- 1354
			syncPowerMode() -- 1355
		end -- 1355
	end -- 1355
	if fe ~= nil and windowFocused and fe.audio:isAppSuspended() then -- 1355
		local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 1361
		fe.audio:setPaused(pausedNow) -- 1362
		fe.audio:setAppSuspended(false) -- 1363
		fe.audio:diagEvent("watchdog-resume") -- 1364
	end -- 1364
	if pendingWinSizeSaveTimer > 0 then -- 1364
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1367
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1367
			do -- 1367
				pcall(function() -- 1367
					if not App.fullScreen then -- 1367
						local ws = App.winSize -- 1371
						if ws.width >= 640 and ws.height >= 360 then -- 1371
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1373
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1374
							saveControlSettings(input.settings) -- 1375
						end -- 1375
					end -- 1375
				end) -- 1375
			end -- 1375
		end -- 1375
	end -- 1375
	if input.muteTogglePressed and fe ~= nil then -- 1375
		input.muteTogglePressed = false -- 1384
		local muted = fe.audio:toggleAllMuted() -- 1385
		input.settings.muted = muted -- 1386
		saveControlSettings(input.settings) -- 1387
	end -- 1387
	if input.fullscreenTogglePressed then -- 1387
		input.fullscreenTogglePressed = false -- 1390
		toggleFullscreen() -- 1391
	end -- 1391
	syncPowerMode() -- 1393
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1393
		startupNoticeShown = true -- 1395
		local rel = getReleaseConfig() -- 1396
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1396
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1398
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1398
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1400
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1400
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1402
		elseif pendingWindowClampToast ~= "" then -- 1402
			fe:showToast(pendingWindowClampToast, 3.5) -- 1404
			pendingWindowClampToast = "" -- 1405
		end -- 1405
	elseif pendingWindowClampToast ~= "" and fe ~= nil and fe.screen == "title" and fe:getToastText() == "" then -- 1405
		fe:showToast(pendingWindowClampToast, 3.5) -- 1408
		pendingWindowClampToast = "" -- 1409
	end -- 1409
	if input.artifactTogglePressed then -- 1409
		input.artifactTogglePressed = false -- 1412
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1412
			play:toggleArtifactWeapon() -- 1415
		end -- 1415
	end -- 1415
	if input.bottleCanceled and play ~= nil then -- 1415
		input.bottleCanceled = false -- 1419
		play:cancelBottleAim(input) -- 1420
	end -- 1420
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1420
		if fe:canPickStoryTalent(play) then -- 1420
			play:chooseTalent(input.pickRoom - 1) -- 1427
		end -- 1427
	end -- 1427
	input.pickRoom = 0 -- 1430
	tickFrontend(frameDt) -- 1431
	renderTouchOverlay() -- 1432
end -- 1432
function registerPlay() -- 1436
	local reg = _G.package.loaded -- 1437
	reg["watch.play"] = play -- 1438
	reg["watch.room"] = ROOMS[current + 1].key -- 1439
end -- 1439
function ensurePlay(resume) -- 1443
	if storyRun == nil then -- 1443
		storyRun = createRun(20261124, "debug", profile) -- 1447
	end -- 1447
	finishedAutosaveRetryAt = 0 -- 1449
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1450
	registerPlay() -- 1451
	clock:reset() -- 1452
	if fe ~= nil then -- 1452
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1454
	end -- 1454
end -- 1454
function applyRoomTransition(p) -- 1459
	if p.wantRoom == "" then -- 1459
		return false -- 1461
	end -- 1461
	local key = p.wantRoom -- 1463
	p.wantRoom = "" -- 1464
	local idx = roomIndexByKey(key) -- 1465
	if idx < 0 then -- 1465
		return false -- 1467
	end -- 1467
	local profileSaved = flushProfile() -- 1472
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1472
		p.restartStory = false -- 1474
		if fe ~= nil then -- 1474
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1476
			fe.screen = "epilogue" -- 1477
		end -- 1477
		if input ~= nil then -- 1477
			input:clearTransient(true) -- 1479
		end -- 1479
		return true -- 1480
	end -- 1480
	local leaving = p:drainEvents() -- 1482
	if p.restartStory then -- 1482
		local nextSource = storyRun and storyRun.source or "debug" -- 1484
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1485
		storyRun = createRun(nextSeed, nextSource, profile) -- 1486
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1486
		storyRun.story.hp = storyRun.story.maxHp -- 1489
	end -- 1489
	current = idx -- 1491
	trimUnusedCache() -- 1492
	ensurePlay() -- 1493
	local fresh = play -- 1494
	if fresh ~= nil then -- 1494
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then -- 1494
			fresh.phase = "prologue-wake" -- 1497
		end -- 1497
		fresh:adoptEvents(leaving) -- 1499
	end -- 1499
	if not p.restartStory then -- 1499
		saveCurrentSession() -- 1502
	end -- 1502
	clock:reset() -- 1504
	return true -- 1505
end -- 1505
function tickFrontend(frameDt) -- 1508
	if fe == nil or input == nil then -- 1508
		return -- 1510
	end -- 1510
	if fe.screen ~= "play" then -- 1510
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1515
		local ____profilePending_result_143 -- 1516
		if profilePending() then -- 1516
			____profilePending_result_143 = flushProfileOnFrame() -- 1516
		else -- 1516
			____profilePending_result_143 = retryCleanup -- 1516
		end -- 1516
		local resumeCleanup = ____profilePending_result_143 -- 1516
		if resumeCleanup and play ~= nil then -- 1516
			clearFinishedAutosave(play) -- 1518
		end -- 1518
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1520
		input:consumeEdges() -- 1521
		if act.type == "splashDone" then -- 1521
			fe.menus:resetInput() -- 1523
			fe.screen = "title" -- 1524
		elseif act.type == "continue" then -- 1524
			if continueOfficialStory() == nil then -- 1524
				fe:showToast("读取存档失败", 2.2) -- 1527
			end -- 1527
		elseif act.type == "start" or act.type == "replayStory" then -- 1527
			if clearSessionForRestart() then -- 1527
				enterPlayRoom( -- 1530
					officialStartIndex(), -- 1530
					"official", -- 1530
					true -- 1530
				) -- 1530
			end -- 1530
		elseif act.type == "startTutorial" then -- 1530
			startTutorialStage() -- 1532
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1532
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1532
				fe.menus:confirmUnsavedExit(act) -- 1535
			else -- 1535
				enterPlayRoom( -- 1537
					act.roomIndex, -- 1537
					"chapter", -- 1537
					false, -- 1537
					nil, -- 1537
					act.route, -- 1537
					act.gatePreset, -- 1537
					act.zoneIdx -- 1537
				) -- 1537
			end -- 1537
		elseif act.type == "openChapters" then -- 1537
			fe.menus:setArchiveState(profile) -- 1540
			fe.menus:refreshSaveSlots() -- 1541
			fe.menus:openChapters() -- 1542
			fe.screen = "chapters" -- 1543
		elseif act.type == "openControls" then -- 1543
			fe.menus:resetInput() -- 1545
			fe.screen = "controls" -- 1546
		elseif act.type == "openSaves" then -- 1546
			fe.menus:openSaves(false) -- 1548
			fe.screen = "saves" -- 1549
		elseif act.type == "openSettings" then -- 1549
			fe.menus:openSettings() -- 1551
			fe.screen = "settings" -- 1552
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1552
			if loadOfficialSlot(act.slot) ~= nil then -- 1552
				fe:showToast( -- 1555
					"已读取" .. slotDisplayName(act.slot), -- 1555
					2 -- 1555
				) -- 1555
			else -- 1555
				fe:showToast("读取存档失败", 2.2) -- 1557
			end -- 1557
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1557
			deleteSaveSlotById(act.slot) -- 1560
		elseif act.type == "openHistory" then -- 1560
			fe.menus:openHistory(true) -- 1562
			fe.screen = "history" -- 1563
		elseif act.type == "backEpilogue" then -- 1563
			fe.menus:resetInput() -- 1565
			fe.screen = "epilogue" -- 1566
		elseif act.type == "backTitle" then -- 1566
			fe.menus:resetInput() -- 1568
			fe.screen = "title" -- 1569
		elseif act.type == "backPause" then -- 1569
			fe.menus:resetInput() -- 1571
			fe.screen = "play" -- 1572
		elseif act.type == "quit" then -- 1572
			quitGame() -- 1574
		end -- 1574
		return -- 1576
	end -- 1576
	if play == nil then -- 1576
		ensurePlay() -- 1581
	end -- 1581
	if play == nil then -- 1581
		return -- 1584
	end -- 1584
	local p = play -- 1586
	p.aimX = input.mx -- 1588
	p.aimY = input.my -- 1589
	local zoneTap = input.touchZoneTap -- 1591
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1591
		input.touchZoneTap = "" -- 1592
	end -- 1592
	if not p.paused and zoneTap ~= "" then -- 1592
		if zoneTap == "tactical:use" then -- 1592
			p:useTacticalItem() -- 1597
			input.fire.pressed = false -- 1598
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1598
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1600
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1600
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1602
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1602
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1604
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1604
			fe.roguelikeUi:closeLedger() -- 1606
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 1607
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1607
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1609
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1609
			fe:confirmCraftBenchFromTouch(p) -- 1611
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1611
			local cIdx = __TS__ParseInt( -- 1613
				string.sub(zoneTap, 12), -- 1613
				10 -- 1613
			) -- 1613
			if cIdx >= 0 then -- 1613
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1615
			end -- 1615
		elseif zoneTap == "tutorial:reset" and p.room.key == "tutorial" then -- 1615
			local ____opt_146 = p.tutorialDirector -- 1615
			if ____opt_146 ~= nil then -- 1615
				____opt_146:resetStep(p) -- 1618
			end -- 1618
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1619
			input.fire.pressed = false -- 1620
		elseif zoneTap == "tutorial:skip" and p.room.key == "tutorial" then -- 1620
			local ____opt_148 = p.tutorialDirector -- 1620
			if ____opt_148 ~= nil then -- 1620
				____opt_148:skipStep(p) -- 1622
			end -- 1622
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1623
			input.fire.pressed = false -- 1624
		elseif zoneTap == "jit:dismiss" then -- 1624
			local jitKind = fe.jitTip.activeKind -- 1626
			if jitKind == "reload" and not input.settings.reloadTipSeen then -- 1626
				input.settings.reloadTipSeen = true -- 1628
				saveControlSettings(input.settings) -- 1629
			elseif jitKind == "craft" and not input.settings.craftTipSeen then -- 1629
				input.settings.craftTipSeen = true -- 1631
				saveControlSettings(input.settings) -- 1632
			end -- 1632
			fe.jitTip:dismiss() -- 1634
			input.fire.pressed = false -- 1635
		end -- 1635
	end -- 1635
	if not p.paused and p.escortFailed then -- 1635
		local deathAction = "" -- 1641
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1641
			deathAction = "retry" -- 1643
		elseif zoneTap == "escort:title" then -- 1643
			deathAction = "title" -- 1645
		else -- 1645
			if input.navLeft or input.navPrevTab then -- 1645
				fe.roguelikeUi.deathSelected = 0 -- 1648
			elseif input.navRight or input.navNextTab then -- 1648
				fe.roguelikeUi.deathSelected = 1 -- 1650
			end -- 1650
			if input.pause.pressed or input.navBack then -- 1650
				deathAction = "title" -- 1653
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1653
				deathAction = "retry" -- 1655
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1655
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1657
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1657
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1660
			end -- 1660
		end -- 1660
		if deathAction == "retry" then -- 1660
			input:consumeEdges() -- 1664
			p:confirmEscortRestart() -- 1665
			applyRoomTransition(p) -- 1666
			return -- 1667
		end -- 1667
		if deathAction == "title" then -- 1667
			input:consumeEdges() -- 1670
			fe.audio:stopRoomTransient() -- 1671
			fe.menus:resetInput() -- 1672
			fe.screen = "title" -- 1673
			input:clearTransient(true) -- 1674
			return -- 1675
		end -- 1675
		input.pause.pressed = false -- 1677
		input.retry.pressed = false -- 1678
		input.fire.pressed = false -- 1679
	end -- 1679
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1679
		clock:reset() -- 1683
		fe:renderPlay( -- 1684
			frameDt, -- 1684
			p, -- 1684
			input, -- 1684
			stageVp.stageW, -- 1684
			stageVp.stageH -- 1684
		) -- 1684
		input:consumeEdges() -- 1685
		return -- 1686
	end -- 1686
	local offers = p:getStoryTalentOffers() -- 1689
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1689
		if fe.hud.talentSelected >= #offers then -- 1689
			fe.hud.talentSelected = 0 -- 1692
		end -- 1692
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1692
			local idx = __TS__ParseInt( -- 1695
				string.sub(zoneTap, 8), -- 1695
				10 -- 1695
			) -- 1695
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1695
				fe.hud.talentSelected = idx -- 1697
				input.fire.pressed = false -- 1698
			end -- 1698
		else -- 1698
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1701
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1704
			if totalDelta ~= 0 then -- 1704
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1706
				input.talentDelta = 0 -- 1707
			end -- 1707
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1707
				p:chooseTalent(fe.hud.talentSelected) -- 1710
				input.talentConfirm = false -- 1711
				input.fire.pressed = false -- 1712
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1712
				input.fire.pressed = false -- 1715
			end -- 1715
		end -- 1715
	end -- 1715
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1715
		if input.navConfirm then -- 1715
			input.interact.pressed = true -- 1723
		end -- 1723
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1725
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1725
			local profileSaved = flushProfile() -- 1727
			if profileSaved then -- 1727
				clearFinishedAutosave(p) -- 1728
			end -- 1728
			fe.audio:stopRoomTransient() -- 1729
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1730
			fe.screen = "epilogue" -- 1734
			input:clearTransient(true) -- 1735
			input:consumeEdges() -- 1736
			return -- 1737
		end -- 1737
	end -- 1737
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1737
		p:closeCraftBench() -- 1742
		input:consumeEdges() -- 1743
		return -- 1744
	end -- 1744
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1744
		input.pause.pressed = true -- 1747
		input.fire.pressed = false -- 1748
		input.fire.held = false -- 1749
		input.uiPressed = false -- 1750
	end -- 1750
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1750
		p.paused = true -- 1753
		p:cancelBottleAim(input) -- 1754
		saveCurrentSession() -- 1755
		fe.menus:openPause() -- 1756
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 1757
		input:clearTransient(true) -- 1758
		input:consumeEdges() -- 1759
	end -- 1759
	if p.paused then -- 1759
		clock:reset() -- 1764
		local pauseAct = fe:renderPlay( -- 1765
			frameDt, -- 1765
			p, -- 1765
			input, -- 1765
			stageVp.stageW, -- 1765
			stageVp.stageH -- 1765
		) -- 1765
		input:consumeEdges() -- 1766
		if pauseAct.type == "resume" then -- 1766
			p.paused = false -- 1768
		elseif pauseAct.type == "tutorialResetStep" then -- 1768
			p.paused = false -- 1770
			local ____opt_150 = p.tutorialDirector -- 1770
			if ____opt_150 ~= nil then -- 1770
				____opt_150:resetStep(p) -- 1771
			end -- 1771
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1772
		elseif pauseAct.type == "tutorialSkipStep" then -- 1772
			p.paused = false -- 1774
			local ____opt_152 = p.tutorialDirector -- 1774
			if ____opt_152 ~= nil then -- 1774
				____opt_152:skipStep(p) -- 1775
			end -- 1775
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1776
		elseif pauseAct.type == "retry" then -- 1776
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1776
				p:restartEscortRun() -- 1779
				applyRoomTransition(p) -- 1780
			else -- 1780
				resetGateHpBeforeRetry(p) -- 1782
				ensurePlay({checkpoint = p.checkpoint}) -- 1783
			end -- 1783
		elseif pauseAct.type == "openChapters" then -- 1783
			fe.audio:stopRoomTransient() -- 1786
			fe.audio:setPaused(false) -- 1787
			fe.menus:setArchiveState(profile) -- 1788
			fe.menus:refreshSaveSlots() -- 1789
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or nil) -- 1790
			fe.menus:openChapters(current, p.storyRoute, activeZone) -- 1795
			fe.screen = "chapters" -- 1796
		elseif pauseAct.type == "toggleFullscreen" then -- 1796
			toggleFullscreen() -- 1798
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1798
			saveToManualSlot(pauseAct.slot) -- 1800
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1800
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1800
				fe:showToast( -- 1803
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1803
					2 -- 1803
				) -- 1803
			else -- 1803
				fe:showToast("读取存档失败", 2.2) -- 1805
			end -- 1805
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1805
			deleteSaveSlotById(pauseAct.slot) -- 1808
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1808
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1808
				fe.menus:confirmUnsavedExit(pauseAct) -- 1811
			elseif pauseAct.type == "quit" then -- 1811
				quitGame(false) -- 1813
			else -- 1813
				fe.menus:refreshSaveSlots() -- 1815
				fe.audio:stopRoomTransient() -- 1816
				trimUnusedCache() -- 1817
				fe.menus:resetInput() -- 1818
				fe.screen = "title" -- 1819
			end -- 1819
		end -- 1819
		return -- 1822
	end -- 1822
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1825
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" -- 1826
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then -- 1826
		input:consumeEdges() -- 1830
		if p.room.key == "tutorial" then -- 1830
			local ____opt_154 = p.tutorialDirector -- 1830
			if ____opt_154 ~= nil then -- 1830
				____opt_154:resetStep(p) -- 1832
			end -- 1832
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1833
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then -- 1833
			p:restartEscortRun() -- 1836
			applyRoomTransition(p) -- 1837
		else -- 1837
			resetGateHpBeforeRetry(p) -- 1840
			ensurePlay({checkpoint = p.checkpoint}) -- 1841
		end -- 1841
		return -- 1843
	end -- 1843
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1846
	if worldPromptClick == "tap" then -- 1846
		input.interact.pressed = true -- 1848
		input.interact.held = true -- 1849
		input.frameInteractPressed = true -- 1850
		input.fire.pressed = false -- 1851
		input.fire.held = false -- 1852
	elseif worldPromptClick == "hold" then -- 1852
		if input.uiPressed or input.fire.pressed then -- 1852
			input.interact.pressed = true -- 1855
			input.frameInteractPressed = true -- 1856
		end -- 1856
		input.interact.held = true -- 1858
		input.fire.pressed = false -- 1859
		input.fire.held = false -- 1860
	end -- 1860
	local ____temp_158 = p.room.key == "tutorial" -- 1863
	if ____temp_158 then -- 1863
		local ____opt_156 = p.tutorialGuide -- 1863
		____temp_158 = (____opt_156 and ____opt_156.completed) == true -- 1863
	end -- 1863
	local tutorialDoneModal = ____temp_158 -- 1863
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1864
	local i = 0 -- 1865
	do -- 1865
		i = 0 -- 1866
		while i < steps do -- 1866
			input:beginStep(i == 0) -- 1867
			p:update(STEP, input) -- 1868
			input:endStep() -- 1869
			if p.wantRoom ~= "" then -- 1869
				break -- 1871
			end -- 1871
			i = i + 1 -- 1866
		end -- 1866
	end -- 1866
	if applyRoomTransition(p) then -- 1866
		return -- 1877
	end -- 1877
	local profileSaved = flushProfileOnFrame() -- 1881
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1881
		runPlaySeconds = runPlaySeconds + math.min( -- 1883
			0.1, -- 1883
			math.max(0, frameDt) -- 1883
		) -- 1883
		autosaveTimer = autosaveTimer + math.min( -- 1884
			0.1, -- 1884
			math.max(0, frameDt) -- 1884
		) -- 1884
		if autosaveCooldown > 0 then -- 1884
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1886
		end -- 1886
	end -- 1886
	if p.run.finished then -- 1886
		if profileSaved then -- 1886
			clearFinishedAutosave(p) -- 1890
		end -- 1890
	elseif p.sessionDirty then -- 1890
		if appClock >= autosaveRetryAt then -- 1890
			saveCurrentSession() -- 1892
		end -- 1892
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1892
		local sig = sessionMilestoneSignature(p) -- 1894
		if lastAutosaveSig == "" then -- 1894
			lastAutosaveSig = sig -- 1896
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1896
			saveCurrentSession() -- 1898
		end -- 1898
	end -- 1898
	local playAct = fe:renderPlay( -- 1901
		frameDt, -- 1901
		p, -- 1901
		input, -- 1901
		stageVp.stageW, -- 1901
		stageVp.stageH -- 1901
	) -- 1901
	if playAct.type == "tutorialResetStep" then -- 1901
		local ____opt_159 = p.tutorialDirector -- 1901
		if ____opt_159 ~= nil then -- 1901
			____opt_159:resetStep(p) -- 1903
		end -- 1903
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1904
	elseif playAct.type == "tutorialSkipStep" then -- 1904
		local ____opt_161 = p.tutorialDirector -- 1904
		if ____opt_161 ~= nil then -- 1904
			____opt_161:skipStep(p) -- 1906
		end -- 1906
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1907
	elseif playAct.type == "start" then -- 1907
		input:clearTransient(true) -- 1909
		if clearSessionForRestart() then -- 1909
			enterPlayRoom( -- 1910
				officialStartIndex(), -- 1910
				"official", -- 1910
				true -- 1910
			) -- 1910
		end -- 1910
	elseif playAct.type == "toTitle" then -- 1910
		fe.menus:refreshSaveSlots() -- 1912
		fe.audio:stopRoomTransient() -- 1913
		trimUnusedCache() -- 1914
		fe.menus:resetInput() -- 1915
		fe.screen = "title" -- 1916
		input:clearTransient(true) -- 1917
	end -- 1917
end -- 1917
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