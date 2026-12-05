-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, isScriptedPhaseLocked, resetGateHpBeforeRetry, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, startTutorialStage, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, menuVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastKbmActivitySeq, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown, lastSafeSig, safeProbeTimer -- 1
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
function safeSigOf(s) -- 71
	return (((((tostring(s.left) .. ",") .. tostring(s.right)) .. ",") .. tostring(s.top)) .. ",") .. tostring(s.bottom) -- 72
end -- 72
function trimUnusedCache() -- 75
	do -- 75
		pcall(function() -- 75
			Cache:removeUnused() -- 77
		end) -- 77
	end -- 77
	if fe ~= nil then -- 77
		fe.audio:prewarmUiAudio() -- 81
	end -- 81
end -- 81
function refreshViewportIfSafeChanged() -- 84
	if root == nil or viewW <= 0 or viewH <= 0 then -- 84
		return -- 86
	end -- 86
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 88
	local sig = safeSigOf(probe.safe) -- 89
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 89
		applySize() -- 97
	end -- 97
end -- 97
function randomRunSeed() -- 101
	return math.max( -- 102
		1, -- 102
		math.floor(math.abs(App.rand)) % 2147483646 -- 102
	) -- 102
end -- 102
function syncPowerMode() -- 130
	if not isDesktopNative() then -- 130
		return -- 132
	end -- 132
	local wantIdle = not windowFocused -- 135
	if lastAppliedIdle == wantIdle then -- 135
		return -- 137
	end -- 137
	lastAppliedIdle = wantIdle -- 139
	do -- 139
		pcall(function() -- 139
			App.idled = wantIdle -- 141
		end) -- 141
	end -- 141
end -- 141
function onFirstUserGesture() -- 147
	if audioUnlocked or fe == nil then -- 147
		return -- 149
	end -- 149
	audioUnlocked = true -- 151
	fe.audio:unlockAndResyncAfterGesture() -- 152
end -- 152
function toggleFullscreen() -- 155
	if not canToggleFullscreen() then -- 155
		return false -- 157
	end -- 157
	do -- 157
		local function ____catch() -- 157
			return true, false -- 168
		end -- 168
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 168
			local next = not App.fullScreen -- 160
			App.fullScreen = next -- 161
			if input ~= nil then -- 161
				input.settings.fullscreen = next -- 163
				saveControlSettings(input.settings) -- 164
			end -- 164
			return true, next -- 166
		end) -- 166
		if not ____try then -- 166
			____hasReturned, ____returnValue = ____catch() -- 166
		end -- 166
		if ____hasReturned then -- 166
			return ____returnValue -- 159
		end -- 159
	end -- 159
end -- 159
function slotDisplayName(slot) -- 172
	if slot == "auto" then -- 172
		return "自动存档" -- 173
	end -- 173
	if slot == 1 then -- 173
		return "档案一" -- 174
	end -- 174
	if slot == 2 then -- 174
		return "档案二" -- 175
	end -- 175
	return "档案三" -- 176
end -- 176
function quitGame(saveBeforeQuit) -- 179
	if saveBeforeQuit == nil then -- 179
		saveBeforeQuit = true -- 179
	end -- 179
	flushProfile() -- 180
	if saveBeforeQuit then -- 180
		saveCurrentSession() -- 181
	end -- 181
	if input ~= nil and isDesktopNative() then -- 181
		do -- 181
			pcall(function() -- 181
				input.settings.fullscreen = App.fullScreen -- 184
				if not App.fullScreen then -- 184
					local ws = App.winSize -- 186
					if ws.width >= 640 and ws.height >= 360 then -- 186
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 188
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 189
					end -- 189
				end -- 189
				saveControlSettings(input.settings) -- 192
			end) -- 192
		end -- 192
	end -- 192
	if input ~= nil then -- 192
		input:clearTransient(false) -- 197
	end -- 197
	if fe ~= nil then -- 197
		fe.audio:stopRoomTransient() -- 199
	end -- 199
	if not canQuitApp() then -- 199
		current = 0 -- 203
		play = nil -- 204
		clock:reset() -- 205
		if fe ~= nil then -- 205
			fe.audio:stopRoomTransient() -- 207
			fe.screen = "title" -- 208
			fe.menus:resetInput() -- 209
		end -- 209
		return -- 211
	end -- 211
	App:shutdown() -- 213
end -- 213
function canSaveSession() -- 330
	if fe == nil or play == nil or storyRun == nil then -- 330
		return false -- 332
	end -- 332
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 334
	if fe.screen ~= "play" and not pausedChapters then -- 334
		return false -- 336
	end -- 336
	if storyRun.source ~= "official" or play.run.source ~= "official" or play.run.finished then -- 336
		return false -- 339
	end -- 339
	if play.room.key == "tutorial" or play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 339
		return false -- 342
	end -- 342
	return true -- 344
end -- 344
function clearSessionForRestart(profileSaved) -- 348
	if profileSaved == nil then -- 348
		profileSaved = flushProfile() -- 348
	end -- 348
	if not profileSaved then -- 348
		if fe ~= nil then -- 348
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 350
		end -- 350
		return false -- 351
	end -- 351
	if not clearSession() then -- 351
		if fe ~= nil then -- 351
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 354
		end -- 354
		return false -- 355
	end -- 355
	if fe ~= nil then -- 355
		fe.menus:refreshSaveSlots() -- 357
	end -- 357
	return true -- 358
end -- 358
function exportSessionWithMeta() -- 361
	if play == nil then -- 361
		return nil -- 363
	end -- 363
	local snap = play:exportSession() -- 365
	snap.savedAt = nowUnixSeconds() -- 366
	snap.playSeconds = math.max( -- 367
		0, -- 367
		math.floor(runPlaySeconds) -- 367
	) -- 367
	return snap -- 368
end -- 368
function sessionMilestoneSignature(p) -- 371
	local inv = p.run.inventory -- 372
	local takenCount = 0 -- 373
	for k in pairs(p.run.taken) do -- 374
		if p.run.taken[k] == true then -- 374
			takenCount = takenCount + 1 -- 375
		end -- 375
	end -- 375
	local segCount = 0 -- 377
	for k in pairs(p.run.story.segments) do -- 378
		if p.run.story.segments[k] == true then -- 378
			segCount = segCount + 1 -- 379
		end -- 379
	end -- 379
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 381
end -- 381
function saveCurrentSession() -- 394
	if not canSaveSession() or play == nil then -- 394
		return false -- 396
	end -- 396
	local snap = exportSessionWithMeta() -- 398
	if snap == nil then -- 398
		return false -- 400
	end -- 400
	local ok = saveSession(snap) -- 402
	play.sessionDirty = not ok -- 403
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 404
	if ok then -- 404
		autosaveTimer = 0 -- 406
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 407
		lastAutosaveSig = sessionMilestoneSignature(play) -- 408
	end -- 408
	if fe ~= nil then -- 408
		fe.menus:refreshSaveSlots() -- 410
	end -- 410
	return ok -- 411
end -- 411
function saveToManualSlot(slot) -- 414
	if not canSaveSession() or play == nil then -- 414
		if fe ~= nil then -- 414
			fe:showToast("当前段落无法手动存档", 2) -- 416
		end -- 416
		return false -- 417
	end -- 417
	local snap = exportSessionWithMeta() -- 419
	if snap == nil then -- 419
		return false -- 421
	end -- 421
	local ok = saveSlot(slot, snap) -- 423
	if fe ~= nil then -- 423
		fe.menus:refreshSaveSlots() -- 424
	end -- 424
	if ok then -- 424
		if fe ~= nil then -- 424
			fe:showToast( -- 426
				"已保存至" .. slotDisplayName(slot), -- 426
				2 -- 426
			) -- 426
		end -- 426
	else -- 426
		if fe ~= nil then -- 426
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 428
		end -- 428
	end -- 428
	return ok -- 430
end -- 430
function deleteSaveSlotById(slot) -- 433
	local ok = deleteSlot(slot) -- 434
	if fe ~= nil then -- 434
		fe.menus:refreshSaveSlots() -- 435
	end -- 435
	if fe ~= nil then -- 435
		fe:showToast( -- 436
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 436
			2 -- 436
		) -- 436
	end -- 436
	return ok -- 437
end -- 437
function isScriptedPhaseLocked(roomKey, phase) -- 440
	if roomKey == "prologue" or roomKey == "city_night" then -- 440
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" then -- 440
			return true -- 444
		end -- 444
	end -- 444
	if roomKey == "gate" or roomKey == "city_night" then -- 444
		if phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" then -- 444
			return true -- 450
		end -- 450
	end -- 450
	if roomKey == "tower" then -- 450
		return phase == "tower-given" -- 454
	end -- 454
	return false -- 456
end -- 456
function resetGateHpBeforeRetry(p) -- 459
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then -- 459
		local previewHp = p:getGatePreviewHp() -- 462
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp -- 463
	end -- 463
end -- 463
function continueOfficialStory() -- 467
	return loadOfficialSlot("auto") -- 468
end -- 468
function loadOfficialSlot(slot) -- 471
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 471
		play:confirmEscortRestart() -- 474
		applyRoomTransition(play) -- 475
		if fe ~= nil then -- 475
			fe.screen = "play" -- 476
		end -- 476
		return play -- 477
	end -- 477
	local res = loadSlot(slot) -- 479
	if res.status ~= "ok" or res.state == nil then -- 479
		if fe ~= nil then -- 479
			fe.menus:refreshSaveSlots() -- 481
		end -- 481
		return nil -- 482
	end -- 482
	local s = res.state -- 484
	local idx = roomIndexByKey(s.roomKey) -- 485
	if idx < 0 then -- 485
		return nil -- 487
	end -- 487
	autosaveRetryAt = 0 -- 489
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 490
	autosaveTimer = 0 -- 491
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 492
	lastAutosaveSig = "" -- 493
	storyRun = createRun(s.seed, "official", profile) -- 494
	storyRun.checkpoint = s.checkpoint -- 495
	storyRun.story.route = s.route -- 496
	storyRun.story.hp = s.hp -- 497
	storyRun.story.maxHp = s.maxHp -- 498
	storyRun.story.hpAtGate = s.hpAtGate -- 499
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 500
	storyRun.story.settled = s.settled -- 501
	storyRun.story.phase = s.phase -- 502
	storyRun.story.countTick = s.countTick -- 503
	storyRun.story.phaseTick = s.phaseTick -- 504
	storyRun.story.handTicks = s.handTicks -- 505
	storyRun.story.handDone = s.handDone -- 506
	storyRun.story.lineSaid = s.lineSaid -- 507
	storyRun.story.tied = s.tied -- 508
	storyRun.story.carry = s.carry -- 509
	storyRun.story.escortDone = s.escortDone -- 510
	storyRun.story.craftedWeapon = s.craftedWeapon -- 511
	storyRun.story.equippedWeapon = s.equippedWeapon -- 512
	storyRun.inventory.wood = s.wood -- 513
	storyRun.inventory.bell = s.bell -- 514
	storyRun.inventory.scrap = s.scrap -- 515
	storyRun.inventory.wedge = s.wedge -- 516
	storyRun.inventory.ammo = s.ammo -- 517
	storyRun.inventory.shield = s.shield -- 518
	storyRun.inventory.pass = s.pass -- 519
	storyRun.inventory.quickbelt = s.quickbelt -- 520
	local k = 0 -- 521
	do -- 521
		k = 0 -- 522
		while k < #s.taken do -- 522
			storyRun.taken[s.taken[k + 1]] = true -- 523
			k = k + 1 -- 522
		end -- 522
	end -- 522
	do -- 522
		k = 0 -- 525
		while k < #s.segments do -- 525
			storyRun.story.segments[s.segments[k + 1]] = true -- 526
			k = k + 1 -- 525
		end -- 525
	end -- 525
	if s.campaignRoute ~= nil then -- 525
		storyRun.route = s.campaignRoute -- 529
	end -- 529
	if s.joined ~= nil then -- 529
		storyRun.joined = s.joined -- 532
	end -- 532
	if s.c1Latch ~= nil then -- 532
		storyRun.c1Latch = s.c1Latch -- 535
	end -- 535
	if s.c2Latch ~= nil then -- 535
		storyRun.c2Latch = s.c2Latch -- 538
	end -- 538
	if s.props ~= nil then -- 538
		do -- 538
			k = 0 -- 541
			while k < #s.props do -- 541
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 542
				local pid = parts[1] -- 543
				if pid ~= nil and pid ~= "" then -- 543
					local ____storyRun_props_42 = storyRun.props -- 545
					local ____temp_38 -- 546
					if parts[2] == nil then -- 546
						____temp_38 = true -- 546
					else -- 546
						____temp_38 = parts[2] == "1" -- 546
					end -- 546
					local ____temp_40 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 547
					local ____temp_41 = parts[4] == "1" -- 548
					local ____temp_39 -- 549
					if parts[5] == "1" then -- 549
						____temp_39 = true -- 549
					else -- 549
						____temp_39 = nil -- 549
					end -- 549
					____storyRun_props_42[pid] = {broken = ____temp_38, hp = ____temp_40, wedge = ____temp_41, revealed = ____temp_39} -- 545
				end -- 545
				k = k + 1 -- 541
			end -- 541
		end -- 541
	end -- 541
	local stTalents = createStoryTalents(s.seed) -- 554
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 554
		stTalents.randomState = s.talentSeed -- 556
	end -- 556
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 556
		stTalents.attempt = s.escortAttempt -- 559
	end -- 559
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 559
		stTalents.variant = s.escortVariant -- 562
	end -- 562
	stTalents.deferred = s.talentDeferred == true -- 564
	stTalents.room = s.talentRoom or "" -- 565
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 565
		do -- 565
			k = 0 -- 567
			while k < #s.talentRanks do -- 567
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 568
				local ____temp_43 -- 569
				if parts[1] ~= nil then -- 569
					____temp_43 = normalizeLegacyTalent(parts[1]) -- 569
				else -- 569
					____temp_43 = nil -- 569
				end -- 569
				local norm = ____temp_43 -- 569
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 570
				if norm ~= nil and rk > 0 then -- 570
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 572
				end -- 572
				k = k + 1 -- 567
			end -- 567
		end -- 567
	else -- 567
		stTalents.ranks.vitality = s.talentVitality or 0 -- 577
		stTalents.ranks.focus = s.talentReload or 0 -- 578
		stTalents.ranks.guard = s.talentGuard or 0 -- 579
		stTalents.ranks.salvage = s.talentCraft or 0 -- 580
	end -- 580
	if s.talentOffers ~= nil then -- 580
		do -- 580
			k = 0 -- 583
			while k < #s.talentOffers do -- 583
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 584
				if norm ~= nil then -- 584
					local ____stTalents_offers_44 = stTalents.offers -- 584
					____stTalents_offers_44[#____stTalents_offers_44 + 1] = norm -- 586
				end -- 586
				k = k + 1 -- 583
			end -- 583
		end -- 583
	end -- 583
	storyRun.story.talents = stTalents -- 590
	current = idx -- 591
	clock:reset() -- 592
	if fe ~= nil then -- 592
		fe.screen = "play" -- 594
	end -- 594
	play = nil -- 596
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 597
	local cur = play -- 598
	if cur ~= nil then -- 598
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 598
			cur.cartAxle = s.cartAxle -- 601
			cur.cartDocked = s.cartDocked -- 602
		end -- 602
		if (cur.room.key == "prologue" or cur.room.key == "city_night") and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 602
			cur.phase = "prologue-wake" -- 611
		end -- 611
		if cur.room.key == "gate" or cur.room.key == "city_night" and (string.find(s.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 611
			cur:restoreGateSession(s) -- 614
		end -- 614
		if cur.room.key == "north_road" and s.playerX ~= nil then -- 614
			if s.playerX >= 760 then -- 614
				cur.northCarryDone = true -- 617
			end -- 617
			if s.playerX >= 2460 then -- 617
				cur.northBenchRestDone = true -- 618
			end -- 618
		end -- 618
		if cur.room.key == "village" then -- 618
			if s.hasBottle == true then -- 618
				cur.hasBottle = true -- 621
			end -- 621
			if s.villagePassed == true then -- 621
				cur.passed = true -- 622
			end -- 622
		end -- 622
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 622
			cur.carryOn = true -- 626
			storyRun.story.carry = true -- 627
		end -- 627
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase) -- 629
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then -- 629
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth) -- 631
		end -- 631
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not ((cur.room.key == "gate" or cur.room.key == "city_night") and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then -- 631
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth) -- 636
		end -- 636
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then -- 636
			cur:restoreBracedShield(s.bracedShieldHp) -- 639
		end -- 639
		cur:protectResumeNpcOverlap() -- 641
		cur.cam.x = cur.player.x -- 642
		cur.cam.y = cur.player.y + 46 -- 643
		if fe ~= nil then -- 643
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH) -- 644
		end -- 644
	end -- 644
	return play -- 646
end -- 646
function flushProfile() -- 982
	local cur = play -- 983
	if cur ~= nil and cur.archiveDirty then -- 983
		cur.archiveDirty = false -- 985
		markProfilePending(profile) -- 986
	end -- 986
	local ok = flushSaveProfile() -- 988
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 989
	if not ok and cur ~= nil then -- 989
		cur.archiveDirty = true -- 991
	end -- 991
	if fe ~= nil then -- 991
		fe.menus:setArchiveState(profile) -- 993
	end -- 993
	return ok -- 994
end -- 994
function flushProfileOnFrame() -- 997
	if profilePending() and appClock < profileRetryAt then -- 997
		return false -- 998
	end -- 998
	return flushProfile() -- 999
end -- 999
function clearFinishedAutosave(p) -- 1002
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 1002
		return -- 1004
	end -- 1004
	if hasSessionSave() then -- 1004
		if not clearSession() then -- 1004
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 1007
			return -- 1008
		end -- 1008
		if fe ~= nil then -- 1008
			fe.menus:refreshSaveSlots() -- 1010
		end -- 1010
	end -- 1010
	finishedAutosaveRetryAt = nil -- 1012
end -- 1012
function officialStartIndex() -- 1016
	local mp = profile.museumPhase -- 1017
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 1018
	if inMuseum then -- 1018
		return math.max( -- 1020
			0, -- 1020
			roomIndexByKey("museum") -- 1020
		) -- 1020
	end -- 1020
	local cn = roomIndexByKey("city_night") -- 1022
	return cn >= 0 and cn or 0 -- 1023
end -- 1023
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 1026
	if roomKey == "gate" or roomKey == "city_night" then -- 1026
		if gatePreset == "injured" then -- 1026
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 1036
		end -- 1036
		return -- 1038
	end -- 1038
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then -- 1038
		targetRun.joined = true -- 1041
		return -- 1042
	end -- 1042
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1042
		targetRun.story.route = "child" -- 1046
		targetRun.story.settled = true -- 1047
		targetRun.story.countTick = 1440 -- 1048
	elseif roomKey == "gatepath" or roomKey == "north_road" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 1048
		targetRun.story.route = "soldier" -- 1051
		targetRun.story.settled = true -- 1052
		targetRun.joined = true -- 1053
		targetRun.story.handDone = true -- 1054
		targetRun.story.tied = true -- 1055
		local ____targetRun_story_89 = targetRun.story -- 1056
		targetRun.story.maxHpAtGate = 3 -- 1056
		____targetRun_story_89.hpAtGate = 3 -- 1056
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1056
			targetRun.story.carry = true -- 1058
		end -- 1058
		if roomKey == "escort4" or roomKey == "escort5" then -- 1058
			targetRun.inventory.wood = 2 -- 1061
			targetRun.inventory.bell = 1 -- 1062
		end -- 1062
		if roomKey == "escort3" or roomKey == "north_road" then -- 1062
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1065
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1066
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1067
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1068
		end -- 1068
	end -- 1068
end -- 1026
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset, zoneIdx) -- 1073
	if source == nil then -- 1073
		source = "debug" -- 1075
	end -- 1075
	if fresh == nil then -- 1075
		fresh = false -- 1076
	end -- 1076
	current = idx -- 1082
	clock:reset() -- 1083
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1083
		fe.audio:setAppSuspended(false) -- 1086
		fe.audio:diagEvent("enter-room-resume:" .. tostring(ROOMS[idx + 1] ~= nil and ROOMS[idx + 1].key or idx)) -- 1087
	end -- 1087
	if fe ~= nil then -- 1087
		fe.screen = "play" -- 1090
	end -- 1090
	play = nil -- 1092
	if fresh or source == "chapter" or storyRun == nil then -- 1092
		storyRun = createRun( -- 1095
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1095
			source, -- 1095
			profile -- 1095
		) -- 1095
		if fresh or source == "official" then -- 1095
			autosaveRetryAt = 0 -- 1097
			autosaveCooldown = 0 -- 1098
			runPlaySeconds = 0 -- 1099
			autosaveTimer = 0 -- 1100
			lastAutosaveSig = "" -- 1101
		end -- 1101
		if source == "chapter" then -- 1101
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1104
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1105
		end -- 1105
	else -- 1105
		storyRun.source = source -- 1108
	end -- 1108
	ensurePlay() -- 1110
	local firstPlay = play -- 1112
	if firstPlay ~= nil then -- 1112
		local key = ROOMS[current + 1].key -- 1114
		if key == "city_night" and zoneIdx ~= nil and zoneIdx > 0 then -- 1114
			firstPlay:applyCityNightZone(zoneIdx) -- 1116
			if fe ~= nil then -- 1116
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1117
			end -- 1117
		elseif key == "north_road" and zoneIdx ~= nil then -- 1117
			firstPlay:applyNorthRoadZone(zoneIdx) -- 1119
			if fe ~= nil then -- 1119
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1120
			end -- 1120
		elseif (key == "prologue" or key == "city_night") and (fresh and source == "official" or source == "chapter") then -- 1120
			firstPlay.phase = "prologue-wake" -- 1123
		end -- 1123
	end -- 1123
	flushProfile() -- 1126
end -- 1126
function startTutorialStage() -- 1130
	clock:reset() -- 1131
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1131
		fe.audio:setAppSuspended(false) -- 1133
		fe.audio:diagEvent("enter-tutorial-resume") -- 1134
	end -- 1134
	if fe ~= nil then -- 1134
		fe.screen = "play" -- 1137
	end -- 1137
	local tutRun = createRun( -- 1139
		20261204, -- 1139
		"tutorial", -- 1139
		createArchive() -- 1139
	) -- 1139
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1140
	local reg = _G.package.loaded -- 1141
	reg["watch.play"] = play -- 1142
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1143
	if fe ~= nil then -- 1143
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1145
	end -- 1145
	return play -- 1147
end -- 1147
function applySize() -- 1150
	if root == nil then -- 1150
		return -- 1152
	end -- 1152
	root.size = Size(viewW, viewH) -- 1154
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1155
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1156
	menuVp = computeMenuViewport(stageVp) -- 1157
	lastSafeSig = safeSigOf(stageVp.safe) -- 1158
	if input ~= nil then -- 1158
		input:setStageViewport(stageVp) -- 1160
	end -- 1160
	if fe ~= nil then -- 1160
		fe:setStagePlacement(stageVp) -- 1163
	end -- 1163
end -- 1163
function syncFrameAdapters(frameDt) -- 1167
	if input == nil then -- 1167
		return -- 1169
	end -- 1169
	local target = input.target -- 1171
	if not target.supportsTouch and not target.supportsGamepad then -- 1171
		return -- 1173
	end -- 1173
	local p = play -- 1175
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1176
	local pausedPlay = isPlayMode and p ~= nil and p.paused -- 1178
	local fullscreenUi = fe ~= nil and fe:shouldUseFullscreenUi(pausedPlay) -- 1179
	local uiVp = fullscreenUi and menuVp or stageVp -- 1180
	local storyTalentBoxes = not fullscreenUi and target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1181
		p, -- 1183
		stageVp.stageW, -- 1183
		stageVp.stageH, -- 1183
		input:isTouchMode() -- 1183
	) or ({}) -- 1183
	local isFs = false -- 1186
	if target:canToggleFullscreen() then -- 1186
		do -- 1186
			local function ____catch() -- 1186
				isFs = false -- 1191
			end -- 1191
			local ____try = pcall(function() -- 1191
				isFs = App.fullScreen -- 1189
			end) -- 1189
			if not ____try then -- 1189
				____catch() -- 1189
			end -- 1189
		end -- 1189
	end -- 1189
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1194
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait and not fullscreenUi -- 1196
	local hudPauseBox = not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1197
	local tutorialQuick = isPlayMode and fe ~= nil and p ~= nil and p.room.key == "tutorial" and p.tutorialGuide ~= nil and p.tutorialGuide.completed ~= true and not p.paused and fe:getTutorialQuickBoxes(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1203
	local ____temp_96 -- 1207
	if isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.reloadOpen and not p.craftBench.active and not p.talentModalActive and not p.escortFailed then -- 1207
		____temp_96 = fe:getJitTipCloseRect(stageVp.stageW, stageVp.stageH) -- 1209
	else -- 1209
		____temp_96 = nil -- 1210
	end -- 1210
	local jitTipClose = ____temp_96 -- 1207
	local ____input_128 = input -- 1211
	local ____input_syncFrame_129 = input.syncFrame -- 1211
	local ____temp_123 = fe ~= nil and fe.screen or "title" -- 1214
	local ____storyRun_124 = storyRun -- 1216
	local ____isPlayMode_99 -- 1217
	if isPlayMode then -- 1217
		____isPlayMode_99 = fe and fe.cam -- 1217
	else -- 1217
		____isPlayMode_99 = nil -- 1217
	end -- 1217
	local ____input_125 = input -- 1218
	local ____temp_100 -- 1219
	if fe ~= nil then -- 1219
		____temp_100 = fe.contract:isAssistHintsEnabled() -- 1219
	else -- 1219
		____temp_100 = true -- 1219
	end -- 1219
	local ____temp_101 -- 1220
	if fe ~= nil then -- 1220
		____temp_101 = fe.audio:isAllMuted() -- 1220
	else -- 1220
		____temp_101 = false -- 1220
	end -- 1220
	local ____isFs_126 = isFs -- 1221
	local ____storyTalentBoxes_127 = storyTalentBoxes -- 1222
	local ____temp_102 -- 1223
	if not fullscreenUi and p and fe then -- 1223
		____temp_102 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1223
	else -- 1223
		____temp_102 = nil -- 1223
	end -- 1223
	local ____fullscreenUi_105 -- 1224
	if fullscreenUi then -- 1224
		____fullscreenUi_105 = nil -- 1224
	else -- 1224
		____fullscreenUi_105 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1224
	end -- 1224
	local ____fullscreenUi_108 -- 1225
	if fullscreenUi then -- 1225
		____fullscreenUi_108 = nil -- 1225
	else -- 1225
		____fullscreenUi_108 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1225
	end -- 1225
	local ____temp_113 -- 1226
	if not fullscreenUi and (p and p.reloadOpen) then -- 1226
		____temp_113 = fe and fe:getReloadWheelLayout() -- 1226
	else -- 1226
		____temp_113 = nil -- 1226
	end -- 1226
	local ____temp_118 -- 1227
	if not fullscreenUi and (p and p.craftBench.active) then -- 1227
		____temp_118 = fe and fe:getCraftBenchSelectedIndex() -- 1227
	else -- 1227
		____temp_118 = nil -- 1227
	end -- 1227
	local ____temp_122 = not fullscreenUi -- 1228
	if ____temp_122 then -- 1228
		local ____temp_121 = fe and fe.roguelikeUi:isLedgerOpen() -- 1228
		if ____temp_121 == nil then -- 1228
			____temp_121 = false -- 1228
		end -- 1228
		____temp_122 = ____temp_121 -- 1228
	end -- 1228
	____input_syncFrame_129(____input_128, { -- 1211
		viewport = uiVp, -- 1212
		mode = 1, -- 1213
		screen = ____temp_123, -- 1214
		play = p, -- 1215
		run = ____storyRun_124, -- 1216
		cam = ____isPlayMode_99, -- 1217
		input = ____input_125, -- 1218
		assistHintsEnabled = ____temp_100, -- 1219
		isMuted = ____temp_101, -- 1220
		isFullscreen = ____isFs_126, -- 1221
		storyTalentBoxes = ____storyTalentBoxes_127, -- 1222
		escortDeathBoxes = ____temp_102, -- 1223
		ledgerBox = ____fullscreenUi_105, -- 1224
		talentToggleBox = ____fullscreenUi_108, -- 1225
		reloadWheelLayout = ____temp_113, -- 1226
		craftSelectedIdx = ____temp_118, -- 1227
		ledgerOpen = ____temp_122, -- 1228
		settingsOpen = settingsOpen, -- 1229
		hudPauseBox = hudPauseBox, -- 1230
		tutorialQuick = tutorialQuick, -- 1231
		jitTipClose = jitTipClose, -- 1232
		dt = frameDt -- 1233
	}) -- 1233
end -- 1233
function renderTouchOverlay() -- 1237
	if input ~= nil then -- 1237
		input:renderOverlay() -- 1238
	end -- 1238
end -- 1238
function tick(frameDt) -- 1241
	appClock = appClock + math.min( -- 1242
		0.05, -- 1242
		math.max(0, frameDt) -- 1242
	) -- 1242
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1243
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1244
	if w ~= viewW or h ~= viewH then -- 1244
		viewW = w -- 1246
		viewH = h -- 1247
		applySize() -- 1248
	elseif isMobilePlatform() then -- 1248
		safeProbeTimer = safeProbeTimer + math.min( -- 1251
			0.1, -- 1251
			math.max(0, frameDt) -- 1251
		) -- 1251
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1251
			safeProbeTimer = 0 -- 1253
			refreshViewportIfSafeChanged() -- 1254
		end -- 1254
	end -- 1254
	if input == nil then -- 1254
		return -- 1258
	end -- 1258
	local prevInputMode = input.inputMode -- 1260
	syncFrameAdapters(frameDt) -- 1261
	input:update(frameDt) -- 1262
	if input.inputMode ~= prevInputMode then -- 1262
		syncFrameAdapters(0) -- 1265
	end -- 1265
	if input.userInteracted then -- 1265
		onFirstUserGesture() -- 1269
	end -- 1269
	if input.kbmActivitySeq ~= lastKbmActivitySeq then -- 1269
		lastKbmActivitySeq = input.kbmActivitySeq -- 1274
		if not windowFocused then -- 1274
			windowFocused = true -- 1276
			syncPowerMode() -- 1277
		end -- 1277
	end -- 1277
	if fe ~= nil and windowFocused and fe.audio:isAppSuspended() then -- 1277
		fe.audio:setAppSuspended(false) -- 1283
		local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 1284
		fe.audio:setPaused(pausedNow) -- 1285
		fe.audio:diagEvent("watchdog-resume") -- 1286
	end -- 1286
	if pendingWinSizeSaveTimer > 0 then -- 1286
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1289
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1289
			do -- 1289
				pcall(function() -- 1289
					if not App.fullScreen then -- 1289
						local ws = App.winSize -- 1293
						if ws.width >= 640 and ws.height >= 360 then -- 1293
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1295
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1296
							saveControlSettings(input.settings) -- 1297
						end -- 1297
					end -- 1297
				end) -- 1297
			end -- 1297
		end -- 1297
	end -- 1297
	if input.muteTogglePressed and fe ~= nil then -- 1297
		input.muteTogglePressed = false -- 1306
		local muted = fe.audio:toggleAllMuted() -- 1307
		input.settings.muted = muted -- 1308
		saveControlSettings(input.settings) -- 1309
	end -- 1309
	if input.fullscreenTogglePressed then -- 1309
		input.fullscreenTogglePressed = false -- 1312
		toggleFullscreen() -- 1313
	end -- 1313
	syncPowerMode() -- 1315
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1315
		startupNoticeShown = true -- 1317
		local rel = getReleaseConfig() -- 1318
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1318
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1320
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1320
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1322
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1322
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1324
		end -- 1324
	end -- 1324
	if input.artifactTogglePressed then -- 1324
		input.artifactTogglePressed = false -- 1328
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1328
			play:toggleArtifactWeapon() -- 1331
		end -- 1331
	end -- 1331
	if input.bottleCanceled and play ~= nil then -- 1331
		input.bottleCanceled = false -- 1335
		play:cancelBottleAim(input) -- 1336
	end -- 1336
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1336
		if fe:canPickStoryTalent(play) then -- 1336
			play:chooseTalent(input.pickRoom - 1) -- 1343
		end -- 1343
	end -- 1343
	input.pickRoom = 0 -- 1346
	tickFrontend(frameDt) -- 1347
	renderTouchOverlay() -- 1348
end -- 1348
function registerPlay() -- 1352
	local reg = _G.package.loaded -- 1353
	reg["watch.play"] = play -- 1354
	reg["watch.room"] = ROOMS[current + 1].key -- 1355
end -- 1355
function ensurePlay(resume) -- 1359
	if storyRun == nil then -- 1359
		storyRun = createRun(20261124, "debug", profile) -- 1363
	end -- 1363
	finishedAutosaveRetryAt = 0 -- 1365
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1366
	registerPlay() -- 1367
	clock:reset() -- 1368
	if fe ~= nil then -- 1368
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1370
	end -- 1370
end -- 1370
function applyRoomTransition(p) -- 1375
	if p.wantRoom == "" then -- 1375
		return false -- 1377
	end -- 1377
	local key = p.wantRoom -- 1379
	p.wantRoom = "" -- 1380
	local idx = roomIndexByKey(key) -- 1381
	if idx < 0 then -- 1381
		return false -- 1383
	end -- 1383
	local profileSaved = flushProfile() -- 1388
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1388
		p.restartStory = false -- 1390
		if fe ~= nil then -- 1390
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1392
			fe.screen = "epilogue" -- 1393
		end -- 1393
		if input ~= nil then -- 1393
			input:clearTransient(true) -- 1395
		end -- 1395
		return true -- 1396
	end -- 1396
	local leaving = p:drainEvents() -- 1398
	if p.restartStory then -- 1398
		local nextSource = storyRun and storyRun.source or "debug" -- 1400
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1401
		storyRun = createRun(nextSeed, nextSource, profile) -- 1402
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1402
		storyRun.story.hp = storyRun.story.maxHp -- 1405
	end -- 1405
	current = idx -- 1407
	trimUnusedCache() -- 1408
	ensurePlay() -- 1409
	local fresh = play -- 1410
	if fresh ~= nil then -- 1410
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then -- 1410
			fresh.phase = "prologue-wake" -- 1413
		end -- 1413
		fresh:adoptEvents(leaving) -- 1415
	end -- 1415
	if not p.restartStory then -- 1415
		saveCurrentSession() -- 1418
	end -- 1418
	clock:reset() -- 1420
	return true -- 1421
end -- 1421
function tickFrontend(frameDt) -- 1424
	if fe == nil or input == nil then -- 1424
		return -- 1426
	end -- 1426
	if fe.screen ~= "play" then -- 1426
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1431
		local ____profilePending_result_142 -- 1432
		if profilePending() then -- 1432
			____profilePending_result_142 = flushProfileOnFrame() -- 1432
		else -- 1432
			____profilePending_result_142 = retryCleanup -- 1432
		end -- 1432
		local resumeCleanup = ____profilePending_result_142 -- 1432
		if resumeCleanup and play ~= nil then -- 1432
			clearFinishedAutosave(play) -- 1434
		end -- 1434
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1436
		input:consumeEdges() -- 1437
		if act.type == "splashDone" then -- 1437
			fe.menus:resetInput() -- 1439
			fe.screen = "title" -- 1440
		elseif act.type == "continue" then -- 1440
			if continueOfficialStory() == nil then -- 1440
				fe:showToast("读取存档失败", 2.2) -- 1443
			end -- 1443
		elseif act.type == "start" or act.type == "replayStory" then -- 1443
			if clearSessionForRestart() then -- 1443
				enterPlayRoom( -- 1446
					officialStartIndex(), -- 1446
					"official", -- 1446
					true -- 1446
				) -- 1446
			end -- 1446
		elseif act.type == "startTutorial" then -- 1446
			startTutorialStage() -- 1448
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1448
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1448
				fe.menus:confirmUnsavedExit(act) -- 1451
			else -- 1451
				enterPlayRoom( -- 1453
					act.roomIndex, -- 1453
					"chapter", -- 1453
					false, -- 1453
					nil, -- 1453
					act.route, -- 1453
					act.gatePreset, -- 1453
					act.zoneIdx -- 1453
				) -- 1453
			end -- 1453
		elseif act.type == "openChapters" then -- 1453
			fe.menus:setArchiveState(profile) -- 1456
			fe.menus:refreshSaveSlots() -- 1457
			fe.menus:openChapters() -- 1458
			fe.screen = "chapters" -- 1459
		elseif act.type == "openControls" then -- 1459
			fe.menus:resetInput() -- 1461
			fe.screen = "controls" -- 1462
		elseif act.type == "openSaves" then -- 1462
			fe.menus:openSaves(false) -- 1464
			fe.screen = "saves" -- 1465
		elseif act.type == "openSettings" then -- 1465
			fe.menus:openSettings() -- 1467
			fe.screen = "settings" -- 1468
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1468
			if loadOfficialSlot(act.slot) ~= nil then -- 1468
				fe:showToast( -- 1471
					"已读取" .. slotDisplayName(act.slot), -- 1471
					2 -- 1471
				) -- 1471
			else -- 1471
				fe:showToast("读取存档失败", 2.2) -- 1473
			end -- 1473
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1473
			deleteSaveSlotById(act.slot) -- 1476
		elseif act.type == "openHistory" then -- 1476
			fe.menus:openHistory(true) -- 1478
			fe.screen = "history" -- 1479
		elseif act.type == "backEpilogue" then -- 1479
			fe.menus:resetInput() -- 1481
			fe.screen = "epilogue" -- 1482
		elseif act.type == "backTitle" then -- 1482
			fe.menus:resetInput() -- 1484
			fe.screen = "title" -- 1485
		elseif act.type == "backPause" then -- 1485
			fe.menus:resetInput() -- 1487
			fe.screen = "play" -- 1488
		elseif act.type == "quit" then -- 1488
			quitGame() -- 1490
		end -- 1490
		return -- 1492
	end -- 1492
	if play == nil then -- 1492
		ensurePlay() -- 1497
	end -- 1497
	if play == nil then -- 1497
		return -- 1500
	end -- 1500
	local p = play -- 1502
	p.aimX = input.mx -- 1504
	p.aimY = input.my -- 1505
	local zoneTap = input.touchZoneTap -- 1507
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1507
		input.touchZoneTap = "" -- 1508
	end -- 1508
	if not p.paused and zoneTap ~= "" then -- 1508
		if zoneTap == "tactical:use" then -- 1508
			p:useTacticalItem() -- 1513
			input.fire.pressed = false -- 1514
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1514
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1516
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1516
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1518
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1518
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1520
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1520
			fe.roguelikeUi:closeLedger() -- 1522
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 1523
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1523
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1525
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1525
			fe:confirmCraftBenchFromTouch(p) -- 1527
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1527
			local cIdx = __TS__ParseInt( -- 1529
				string.sub(zoneTap, 12), -- 1529
				10 -- 1529
			) -- 1529
			if cIdx >= 0 then -- 1529
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1531
			end -- 1531
		elseif zoneTap == "tutorial:reset" and p.room.key == "tutorial" then -- 1531
			local ____opt_145 = p.tutorialDirector -- 1531
			if ____opt_145 ~= nil then -- 1531
				____opt_145:resetStep(p) -- 1534
			end -- 1534
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1535
			input.fire.pressed = false -- 1536
		elseif zoneTap == "tutorial:skip" and p.room.key == "tutorial" then -- 1536
			local ____opt_147 = p.tutorialDirector -- 1536
			if ____opt_147 ~= nil then -- 1536
				____opt_147:skipStep(p) -- 1538
			end -- 1538
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1539
			input.fire.pressed = false -- 1540
		elseif zoneTap == "jit:dismiss" then -- 1540
			local jitKind = fe.jitTip.activeKind -- 1542
			if jitKind == "reload" and not input.settings.reloadTipSeen then -- 1542
				input.settings.reloadTipSeen = true -- 1544
				saveControlSettings(input.settings) -- 1545
			elseif jitKind == "craft" and not input.settings.craftTipSeen then -- 1545
				input.settings.craftTipSeen = true -- 1547
				saveControlSettings(input.settings) -- 1548
			end -- 1548
			fe.jitTip:dismiss() -- 1550
			input.fire.pressed = false -- 1551
		end -- 1551
	end -- 1551
	if not p.paused and p.escortFailed then -- 1551
		local deathAction = "" -- 1557
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1557
			deathAction = "retry" -- 1559
		elseif zoneTap == "escort:title" then -- 1559
			deathAction = "title" -- 1561
		else -- 1561
			if input.navLeft or input.navPrevTab then -- 1561
				fe.roguelikeUi.deathSelected = 0 -- 1564
			elseif input.navRight or input.navNextTab then -- 1564
				fe.roguelikeUi.deathSelected = 1 -- 1566
			end -- 1566
			if input.pause.pressed or input.navBack then -- 1566
				deathAction = "title" -- 1569
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1569
				deathAction = "retry" -- 1571
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1571
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1573
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1573
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1576
			end -- 1576
		end -- 1576
		if deathAction == "retry" then -- 1576
			input:consumeEdges() -- 1580
			p:confirmEscortRestart() -- 1581
			applyRoomTransition(p) -- 1582
			return -- 1583
		end -- 1583
		if deathAction == "title" then -- 1583
			input:consumeEdges() -- 1586
			fe.audio:stopRoomTransient() -- 1587
			fe.menus:resetInput() -- 1588
			fe.screen = "title" -- 1589
			input:clearTransient(true) -- 1590
			return -- 1591
		end -- 1591
		input.pause.pressed = false -- 1593
		input.retry.pressed = false -- 1594
		input.fire.pressed = false -- 1595
	end -- 1595
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1595
		clock:reset() -- 1599
		fe:renderPlay( -- 1600
			frameDt, -- 1600
			p, -- 1600
			input, -- 1600
			stageVp.stageW, -- 1600
			stageVp.stageH -- 1600
		) -- 1600
		input:consumeEdges() -- 1601
		return -- 1602
	end -- 1602
	local offers = p:getStoryTalentOffers() -- 1605
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1605
		if fe.hud.talentSelected >= #offers then -- 1605
			fe.hud.talentSelected = 0 -- 1608
		end -- 1608
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1608
			local idx = __TS__ParseInt( -- 1611
				string.sub(zoneTap, 8), -- 1611
				10 -- 1611
			) -- 1611
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1611
				fe.hud.talentSelected = idx -- 1613
				input.fire.pressed = false -- 1614
			end -- 1614
		else -- 1614
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1617
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1620
			if totalDelta ~= 0 then -- 1620
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1622
				input.talentDelta = 0 -- 1623
			end -- 1623
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1623
				p:chooseTalent(fe.hud.talentSelected) -- 1626
				input.talentConfirm = false -- 1627
				input.fire.pressed = false -- 1628
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1628
				input.fire.pressed = false -- 1631
			end -- 1631
		end -- 1631
	end -- 1631
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1631
		if input.navConfirm then -- 1631
			input.interact.pressed = true -- 1639
		end -- 1639
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1641
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1641
			local profileSaved = flushProfile() -- 1643
			if profileSaved then -- 1643
				clearFinishedAutosave(p) -- 1644
			end -- 1644
			fe.audio:stopRoomTransient() -- 1645
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1646
			fe.screen = "epilogue" -- 1650
			input:clearTransient(true) -- 1651
			input:consumeEdges() -- 1652
			return -- 1653
		end -- 1653
	end -- 1653
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1653
		p:closeCraftBench() -- 1658
		input:consumeEdges() -- 1659
		return -- 1660
	end -- 1660
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1660
		input.pause.pressed = true -- 1663
		input.fire.pressed = false -- 1664
		input.fire.held = false -- 1665
		input.uiPressed = false -- 1666
	end -- 1666
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1666
		p.paused = true -- 1669
		p:cancelBottleAim(input) -- 1670
		saveCurrentSession() -- 1671
		fe.menus:openPause() -- 1672
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 1673
		input:clearTransient(true) -- 1674
		input:consumeEdges() -- 1675
	end -- 1675
	if p.paused then -- 1675
		clock:reset() -- 1680
		local pauseAct = fe:renderPlay( -- 1681
			frameDt, -- 1681
			p, -- 1681
			input, -- 1681
			stageVp.stageW, -- 1681
			stageVp.stageH -- 1681
		) -- 1681
		input:consumeEdges() -- 1682
		if pauseAct.type == "resume" then -- 1682
			p.paused = false -- 1684
		elseif pauseAct.type == "tutorialResetStep" then -- 1684
			p.paused = false -- 1686
			local ____opt_149 = p.tutorialDirector -- 1686
			if ____opt_149 ~= nil then -- 1686
				____opt_149:resetStep(p) -- 1687
			end -- 1687
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1688
		elseif pauseAct.type == "tutorialSkipStep" then -- 1688
			p.paused = false -- 1690
			local ____opt_151 = p.tutorialDirector -- 1690
			if ____opt_151 ~= nil then -- 1690
				____opt_151:skipStep(p) -- 1691
			end -- 1691
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1692
		elseif pauseAct.type == "retry" then -- 1692
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1692
				p:restartEscortRun() -- 1695
				applyRoomTransition(p) -- 1696
			else -- 1696
				resetGateHpBeforeRetry(p) -- 1698
				ensurePlay({checkpoint = p.checkpoint}) -- 1699
			end -- 1699
		elseif pauseAct.type == "openChapters" then -- 1699
			fe.audio:stopRoomTransient() -- 1702
			fe.audio:setPaused(false) -- 1703
			fe.menus:setArchiveState(profile) -- 1704
			fe.menus:refreshSaveSlots() -- 1705
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or nil) -- 1706
			fe.menus:openChapters(current, p.storyRoute, activeZone) -- 1711
			fe.screen = "chapters" -- 1712
		elseif pauseAct.type == "toggleFullscreen" then -- 1712
			toggleFullscreen() -- 1714
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1714
			saveToManualSlot(pauseAct.slot) -- 1716
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1716
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1716
				fe:showToast( -- 1719
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1719
					2 -- 1719
				) -- 1719
			else -- 1719
				fe:showToast("读取存档失败", 2.2) -- 1721
			end -- 1721
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1721
			deleteSaveSlotById(pauseAct.slot) -- 1724
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1724
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1724
				fe.menus:confirmUnsavedExit(pauseAct) -- 1727
			elseif pauseAct.type == "quit" then -- 1727
				quitGame(false) -- 1729
			else -- 1729
				fe.menus:refreshSaveSlots() -- 1731
				fe.audio:stopRoomTransient() -- 1732
				trimUnusedCache() -- 1733
				fe.menus:resetInput() -- 1734
				fe.screen = "title" -- 1735
			end -- 1735
		end -- 1735
		return -- 1738
	end -- 1738
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1741
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" -- 1742
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then -- 1742
		input:consumeEdges() -- 1746
		if p.room.key == "tutorial" then -- 1746
			local ____opt_153 = p.tutorialDirector -- 1746
			if ____opt_153 ~= nil then -- 1746
				____opt_153:resetStep(p) -- 1748
			end -- 1748
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1749
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then -- 1749
			p:restartEscortRun() -- 1752
			applyRoomTransition(p) -- 1753
		else -- 1753
			resetGateHpBeforeRetry(p) -- 1756
			ensurePlay({checkpoint = p.checkpoint}) -- 1757
		end -- 1757
		return -- 1759
	end -- 1759
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1762
	if worldPromptClick == "tap" then -- 1762
		input.interact.pressed = true -- 1764
		input.interact.held = true -- 1765
		input.frameInteractPressed = true -- 1766
		input.fire.pressed = false -- 1767
		input.fire.held = false -- 1768
	elseif worldPromptClick == "hold" then -- 1768
		if input.uiPressed or input.fire.pressed then -- 1768
			input.interact.pressed = true -- 1771
			input.frameInteractPressed = true -- 1772
		end -- 1772
		input.interact.held = true -- 1774
		input.fire.pressed = false -- 1775
		input.fire.held = false -- 1776
	end -- 1776
	local ____temp_157 = p.room.key == "tutorial" -- 1779
	if ____temp_157 then -- 1779
		local ____opt_155 = p.tutorialGuide -- 1779
		____temp_157 = (____opt_155 and ____opt_155.completed) == true -- 1779
	end -- 1779
	local tutorialDoneModal = ____temp_157 -- 1779
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1780
	local i = 0 -- 1781
	do -- 1781
		i = 0 -- 1782
		while i < steps do -- 1782
			input:beginStep(i == 0) -- 1783
			p:update(STEP, input) -- 1784
			input:endStep() -- 1785
			if p.wantRoom ~= "" then -- 1785
				break -- 1787
			end -- 1787
			i = i + 1 -- 1782
		end -- 1782
	end -- 1782
	if applyRoomTransition(p) then -- 1782
		return -- 1793
	end -- 1793
	local profileSaved = flushProfileOnFrame() -- 1797
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1797
		runPlaySeconds = runPlaySeconds + math.min( -- 1799
			0.1, -- 1799
			math.max(0, frameDt) -- 1799
		) -- 1799
		autosaveTimer = autosaveTimer + math.min( -- 1800
			0.1, -- 1800
			math.max(0, frameDt) -- 1800
		) -- 1800
		if autosaveCooldown > 0 then -- 1800
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1802
		end -- 1802
	end -- 1802
	if p.run.finished then -- 1802
		if profileSaved then -- 1802
			clearFinishedAutosave(p) -- 1806
		end -- 1806
	elseif p.sessionDirty then -- 1806
		if appClock >= autosaveRetryAt then -- 1806
			saveCurrentSession() -- 1808
		end -- 1808
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1808
		local sig = sessionMilestoneSignature(p) -- 1810
		if lastAutosaveSig == "" then -- 1810
			lastAutosaveSig = sig -- 1812
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1812
			saveCurrentSession() -- 1814
		end -- 1814
	end -- 1814
	local playAct = fe:renderPlay( -- 1817
		frameDt, -- 1817
		p, -- 1817
		input, -- 1817
		stageVp.stageW, -- 1817
		stageVp.stageH -- 1817
	) -- 1817
	if playAct.type == "tutorialResetStep" then -- 1817
		local ____opt_158 = p.tutorialDirector -- 1817
		if ____opt_158 ~= nil then -- 1817
			____opt_158:resetStep(p) -- 1819
		end -- 1819
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1820
	elseif playAct.type == "tutorialSkipStep" then -- 1820
		local ____opt_160 = p.tutorialDirector -- 1820
		if ____opt_160 ~= nil then -- 1820
			____opt_160:skipStep(p) -- 1822
		end -- 1822
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1823
	elseif playAct.type == "start" then -- 1823
		input:clearTransient(true) -- 1825
		if clearSessionForRestart() then -- 1825
			enterPlayRoom( -- 1826
				officialStartIndex(), -- 1826
				"official", -- 1826
				true -- 1826
			) -- 1826
		end -- 1826
	elseif playAct.type == "toTitle" then -- 1826
		fe.menus:refreshSaveSlots() -- 1828
		fe.audio:stopRoomTransient() -- 1829
		trimUnusedCache() -- 1830
		fe.menus:resetInput() -- 1831
		fe.screen = "title" -- 1832
		input:clearTransient(true) -- 1833
	end -- 1833
end -- 1833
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
startupNoticeShown = false -- 66
lastSafeSig = "" -- 67
safeProbeTimer = 0 -- 68
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 69
local function isReleaseBuild() -- 105
	return isReleaseMode() -- 106
end -- 105
--- 统一应用「窗口/应用前台焦点」状态：真实 AppEvent 路径与验收模拟共用同一入口，
-- 保证音频挂起/恢复、电源空闲与前台判定只有一份实现。
local function applyWindowFocusState(focused, eventLabel) -- 113
	windowFocused = focused -- 114
	if fe ~= nil then -- 114
		if focused then -- 114
			fe.audio:setAppSuspended(false) -- 118
			local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 119
			fe.audio:setPaused(pausedNow) -- 120
			fe.audio:diagEvent(("focusGained(" .. eventLabel) .. ")") -- 121
		else -- 121
			fe.audio:diagEvent(("focusLost(" .. eventLabel) .. ")") -- 123
			fe.audio:setAppSuspended(true) -- 124
		end -- 124
	end -- 124
	syncPowerMode() -- 127
end -- 113
local function handleBackButton() -- 216
	if fe == nil then -- 216
		return -- 218
	end -- 218
	if fe.screen == "splash" then -- 218
		fe.menus:resetSplash() -- 221
		fe.screen = "title" -- 222
		fe.menus:resetInput() -- 223
		return -- 224
	end -- 224
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 224
		fe.menus:triggerBack() -- 227
		return -- 228
	end -- 228
	if fe.screen == "title" then -- 228
		if not canQuitApp() then -- 228
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 232
			return -- 233
		end -- 233
		if appClock - lastBackPressClock <= 2 then -- 233
			quitGame() -- 236
		else -- 236
			lastBackPressClock = appClock -- 238
			fe:showToast("再按一次返回退出游戏", 2) -- 239
		end -- 239
		return -- 241
	end -- 241
	if fe.screen == "play" and play ~= nil then -- 241
		if play.escortFailed then -- 241
			fe.audio:stopRoomTransient() -- 245
			fe.menus:resetInput() -- 246
			fe.screen = "title" -- 247
			if input ~= nil then -- 247
				input:clearTransient(true) -- 248
			end -- 248
			return -- 249
		end -- 249
		if fe.roguelikeUi:isLedgerOpen() then -- 249
			fe.roguelikeUi:closeLedger() -- 252
			return -- 253
		end -- 253
		if play.paused then -- 253
			fe.menus:triggerBack() -- 256
			return -- 257
		end -- 257
		if play.craftBench.active then -- 257
			play:closeCraftBench() -- 260
			return -- 261
		end -- 261
		play.paused = true -- 263
		play:cancelBottleAim(input) -- 264
		saveCurrentSession() -- 265
		fe.menus:openPause() -- 266
		if input ~= nil then -- 266
			input:clearTransient(true) -- 267
		end -- 267
	end -- 267
end -- 216
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 276
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 278
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 278
		quitGame() -- 280
		return -- 281
	end -- 281
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 284
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 284
		fe.screen = "play" -- 286
	end -- 286
	if fe.screen == "splash" then -- 286
		fe.menus:resetSplash() -- 289
		fe.screen = "title" -- 290
		fe.menus:focusQuit("title") -- 291
		fe:showToast( -- 292
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 292
			2.6 -- 292
		) -- 292
		return -- 293
	end -- 293
	if fe.screen == "play" and play ~= nil then -- 293
		if fe.roguelikeUi:isLedgerOpen() then -- 293
			fe.roguelikeUi:closeLedger() -- 297
		end -- 297
		if not play.paused then -- 297
			if play.craftBench.active then -- 297
				play:closeCraftBench() -- 301
			end -- 301
			play.paused = true -- 303
			play:cancelBottleAim(input) -- 304
			local saved = saveCurrentSession() -- 305
			fe.menus:openPause() -- 306
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 307
			if input ~= nil then -- 307
				input:clearTransient(true) -- 308
			end -- 308
			syncPowerMode() -- 309
			fe:showToast( -- 310
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 310
				3 -- 310
			) -- 310
			return -- 311
		end -- 311
		fe.menus:focusQuit("play") -- 313
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 314
		fe:showToast( -- 315
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 315
			2.6 -- 315
		) -- 315
		return -- 316
	end -- 316
	if fe.screen == "title" then -- 316
		fe.menus:focusQuit("title") -- 319
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 320
		fe:showToast( -- 321
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 321
			2.6 -- 321
		) -- 321
		return -- 322
	end -- 322
	fe.screen = "title" -- 324
	fe.menus:focusQuit("title") -- 325
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 326
	fe:showToast( -- 327
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 327
		2.6 -- 327
	) -- 327
end -- 276
function ____exports.start(parent, _initialMode, startScreen) -- 649
	if _initialMode == nil then -- 649
		_initialMode = 1 -- 649
	end -- 649
	if startScreen == nil then -- 649
		startScreen = "title" -- 649
	end -- 649
	root = parent -- 650
	local loaded = loadSave() -- 654
	profile = loaded.state -- 655
	profileStatus = loaded.status -- 656
	profileDetail = loaded.detail -- 657
	fe = __TS__New(WatchFrontend, parent) -- 658
	fe.screen = startScreen -- 659
	if startScreen == "splash" then -- 659
		fe.menus:resetSplash() -- 661
	end -- 661
	fe.menus:setArchiveState(profile) -- 663
	fe.menus:refreshSaveSlots() -- 664
	fe:setVisible(true) -- 665
	input = __TS__New(Input) -- 667
	fe.audio:applyUserVolumes(input.settings) -- 668
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 669
	if input.settings.muted then -- 669
		fe.audio:setAllMuted(true) -- 671
	end -- 671
	fe.menus.onToggleFullscreen = function() -- 673
		toggleFullscreen() -- 674
	end -- 673
	fe.menus.onViewportSettingsChanged = function() -- 676
		applySize() -- 677
	end -- 676
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 676
		do -- 676
			pcall(function() -- 676
				if input.settings.fullscreen then -- 676
					if not App.fullScreen then -- 676
						App.fullScreen = true -- 684
					end -- 684
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 684
					local curSize = App.winSize -- 687
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 687
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 690
					end -- 690
				end -- 690
			end) -- 690
		end -- 690
	end -- 690
	windowFocused = true -- 697
	lastAppliedIdle = nil -- 698
	startupNoticeShown = false -- 699
	syncPowerMode() -- 700
	input:attach( -- 701
		parent, -- 701
		{ -- 701
			onFirstUserGesture = function() -- 702
				onFirstUserGesture() -- 703
			end, -- 702
			onToggleFullscreen = function() -- 705
				toggleFullscreen() -- 706
			end, -- 705
			onKeyDownEvent = function(____, key) -- 708
				if input == nil then -- 708
					return -- 710
				end -- 710
				local kbmActive = input:isKbmMode() -- 712
				local modeLocked = input:isModeLocked() -- 713
				local allowKbmGameplay = kbmActive or not modeLocked -- 714
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 715
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 716
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 716
					if not allowKbmGameplay then -- 716
						return -- 721
					end -- 721
					if key == "1" or key == "2" or key == "3" then -- 721
						input:requestPickRoom(__TS__Number(key)) -- 724
						return -- 725
					end -- 725
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 725
						play:toggleArtifactWeapon() -- 728
						return -- 729
					end -- 729
				end -- 729
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 729
					if allowKbmGameplay then -- 729
						fe.menus:onKeyEvent(key) -- 734
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 734
						fe.menus:onKeyEvent(key) -- 739
					end -- 739
				end -- 739
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 739
					if key == "E" then -- 739
						input.interact.pressed = true -- 744
					elseif key == "Space" then -- 744
						input.jump.pressed = true -- 746
					elseif key == "Escape" then -- 746
						input.pause.pressed = true -- 748
					end -- 748
				end -- 748
			end -- 708
		} -- 708
	) -- 708
	parent:gslot( -- 755
		"AppChange", -- 755
		function(settingName) -- 755
			if settingName == "Size" then -- 755
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 757
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 758
				if curW > 0 and curH > 0 then -- 758
					viewW = curW -- 760
					viewH = curH -- 761
					applySize() -- 762
				end -- 762
				if input ~= nil and isDesktopNative() then -- 762
					pendingWinSizeSaveTimer = 0.45 -- 765
				end -- 765
				return -- 767
			end -- 767
			if input == nil or not isDesktopNative() then -- 767
				return -- 770
			end -- 770
			if settingName == "FullScreen" then -- 770
				do -- 770
					pcall(function() -- 770
						input.settings.fullscreen = App.fullScreen -- 774
						saveControlSettings(input.settings) -- 775
					end) -- 775
				end -- 775
			end -- 775
		end -- 755
	) -- 755
	parent:gslot( -- 783
		"AppEvent", -- 783
		function(eventType, payload) -- 783
			if eventType == "BackButton" then -- 783
				handleBackButton() -- 785
				return -- 786
			end -- 786
			if eventType == "LowMemory" then -- 786
				trimUnusedCache() -- 789
				return -- 790
			end -- 790
			if eventType == "WindowClose" then -- 790
				handleWindowClose(type(payload) == "number" and payload or nil) -- 793
				return -- 794
			end -- 794
			if eventType == "Quit" or eventType == "Shutdown" then -- 794
				flushProfile() -- 797
				saveCurrentSession() -- 798
				if input ~= nil then -- 798
					input:clearTransient(false) -- 799
				end -- 799
				if fe ~= nil then -- 799
					fe.audio:flushDiag() -- 800
				end -- 800
				return -- 801
			end -- 801
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 801
				windowFocused = false -- 804
				if play ~= nil and play.craftBench.active then -- 804
					play:closeCraftBench() -- 806
				end -- 806
				flushProfile() -- 808
				saveCurrentSession() -- 809
				if input ~= nil then -- 809
					input:clearTransient(true) -- 810
				end -- 810
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 810
					play.paused = true -- 812
					play:cancelBottleAim(input) -- 813
					fe.menus:openPause() -- 814
				end -- 814
				applyWindowFocusState(false, eventType) -- 816
				return -- 817
			end -- 817
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" or eventType == "WindowShown" then -- 817
				applyWindowFocusState(true, eventType) -- 820
				if isMobilePlatform() then -- 820
					safeProbeTimer = 0 -- 822
					refreshViewportIfSafeChanged() -- 823
				end -- 823
			end -- 823
		end -- 783
	) -- 783
	viewW = View.size.width -- 828
	viewH = View.size.height -- 829
	applySize() -- 830
	local reg = _G.package.loaded -- 833
	reg["watch.input"] = input -- 834
	reg["watch.touch"] = input:getTouchRouter() -- 835
	reg["watch.gamepad"] = input:getGamepadRouter() -- 836
	reg["watch.fe"] = { -- 837
		setWindowFocused = function(focused) -- 839
			applyWindowFocusState(focused, "debug-sim") -- 840
		end, -- 839
		setScreen = function(sc) -- 842
			if fe == nil then -- 842
				return -- 844
			end -- 844
			clock:reset() -- 846
			fe.screen = sc -- 847
			if sc == "splash" then -- 847
				fe.menus:resetSplash() -- 849
			elseif sc == "chapters" then -- 849
				fe.menus:setArchiveState(profile) -- 851
				fe.menus:openChapters() -- 852
			elseif sc == "epilogue" then -- 852
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 854
			elseif sc == "history" then -- 854
				fe.menus:openHistory(false) -- 859
			else -- 859
				fe.menus:resetInput() -- 861
			end -- 861
			if sc == "play" then -- 861
				ensurePlay() -- 864
			end -- 864
		end, -- 842
		jumpRoom = function(keyOrIdx) -- 867
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 868
			if idx >= 0 and idx < #ROOMS then -- 868
				enterPlayRoom(idx, "debug") -- 870
			end -- 870
		end, -- 867
		getPlay = function() return play end, -- 873
		getFrontend = function() return fe end, -- 874
		startStory = function(seed) -- 876
			enterPlayRoom( -- 877
				officialStartIndex(), -- 877
				"official", -- 877
				true, -- 877
				seed -- 877
			) -- 877
			return play -- 878
		end, -- 876
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 881
			enterPlayRoom( -- 882
				idx, -- 882
				"chapter", -- 882
				false, -- 882
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 882
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 883
				gatePreset -- 883
			) -- 883
			return play -- 884
		end, -- 881
		startTutorial = function() return startTutorialStage() end, -- 887
		getStoryRun = function() return storyRun end, -- 888
		getProfilePending = function() return profilePending() end, -- 889
		flushProfileNow = function() return flushProfile() end, -- 890
		getProfile = function() return profile end, -- 892
		getProfileStatus = function() return profileStatus end, -- 893
		getProfileDetail = function() return profileDetail end, -- 894
		useTestSave = function(name) -- 895
			setSaveFile(name) -- 896
			setSessionFile(name == "" and "" or name .. ".session") -- 897
			clearProfilePending() -- 898
			local loaded = loadSave() -- 899
			profile = loaded.state -- 900
			profileStatus = loaded.status -- 901
			profileDetail = loaded.detail -- 902
			if fe ~= nil then -- 902
				fe.menus:setArchiveState(profile) -- 903
			end -- 903
			if fe ~= nil then -- 903
				fe.menus:refreshSaveSlots() -- 904
			end -- 904
		end, -- 895
		useTestSession = function(name) -- 906
			setSessionFile(name) -- 907
			if fe ~= nil then -- 907
				fe.menus:refreshSaveSlots() -- 908
			end -- 908
		end, -- 906
		getSessionFile = getSessionFile, -- 910
		hasSessionSave = hasSessionSave, -- 911
		saveSessionNow = function() return saveCurrentSession() end, -- 912
		clearSessionNow = function() -- 913
			local ok = clearSession() -- 914
			if fe ~= nil then -- 914
				fe.menus:refreshSaveSlots() -- 915
			end -- 915
			return ok -- 916
		end, -- 913
		continueStory = function() return continueOfficialStory() end, -- 918
		listSaveSlots = function() return listSaveSlots() end, -- 919
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 920
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 921
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 922
		canSaveSession = function() return canSaveSession() end, -- 923
		saveNow = function() return saveSave(profile) end, -- 924
		getSaveFile = getSaveFile, -- 925
		isRelease = function() return isReleaseBuild() end, -- 926
		getReleaseVersion = function() -- 927
			local ____opt_63 = getReleaseConfig() -- 927
			return ____opt_63 and ____opt_63.version or "dev" -- 927
		end, -- 927
		toggleFullscreen = function() return toggleFullscreen() end, -- 928
		quitGame = function() return quitGame() end, -- 929
		handleBackButton = function() return handleBackButton() end, -- 930
		getViewport = function() return stageVp end, -- 931
		getTargetId = function() return getActiveTarget().id end, -- 932
		getTouchController = function() return input and input:getTouchControls() end, -- 933
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 934
		getGamepad = function() return input and input:getGamepadRouter() end, -- 935
		setGamepadSim = function(state) -- 936
			if input ~= nil then -- 936
				input:setGamepadSim(state) -- 937
			end -- 937
		end, -- 936
		injectTouch = function(phase, id, x, y, fromMouse) -- 939
			if input ~= nil then -- 939
				input:injectTouch( -- 940
					phase, -- 940
					id, -- 940
					x, -- 940
					y, -- 940
					fromMouse -- 940
				) -- 940
			end -- 940
		end, -- 939
		injectMouseEvent = function(phase, x, y, button) -- 942
			if input ~= nil then -- 942
				input:injectMouseEvent(phase, x, y, button) -- 943
			end -- 943
		end, -- 942
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 945
		setInputMode = function(m) -- 946
			if input ~= nil then -- 946
				input:setInputMode(m) -- 947
			end -- 947
		end, -- 946
		setModePref = function(pref) -- 949
			if input ~= nil then -- 949
				input:setModePref(pref) -- 950
			end -- 950
		end, -- 949
		applyViewportForTest = function(w, h) -- 952
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 952
				testViewportOverride = {w = w, h = h} -- 954
				viewW = w -- 955
				viewH = h -- 956
			else -- 956
				testViewportOverride = nil -- 958
				viewW = View.size.width -- 959
				viewH = View.size.height -- 960
			end -- 960
			applySize() -- 962
			return stageVp -- 963
		end, -- 952
		getToast = function() return fe and fe:getToastText() or "" end -- 965
	} -- 965
	if startScreen == "play" then -- 965
		ensurePlay() -- 969
	end -- 969
	parent:schedule(function(frameDt) -- 972
		tick(frameDt) -- 973
		return false -- 974
	end) -- 972
end -- 649
return ____exports -- 649
