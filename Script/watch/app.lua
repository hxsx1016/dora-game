-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, isScriptedPhaseLocked, resetGateHpBeforeRetry, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, startTutorialStage, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown, lastSafeSig, safeProbeTimer -- 1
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
	if root == nil or viewW <= 0 or viewH <= 0 then -- 79
		return -- 81
	end -- 81
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 83
	local sig = safeSigOf(probe.safe) -- 84
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 84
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
	if not isDesktopNative() then -- 104
		return -- 106
	end -- 106
	local wantIdle = not windowFocused -- 109
	if lastAppliedIdle == wantIdle then -- 109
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
	if audioUnlocked or fe == nil then -- 121
		return -- 123
	end -- 123
	audioUnlocked = true -- 125
	fe.audio:unlockAndResyncAfterGesture() -- 126
end -- 126
function toggleFullscreen() -- 129
	if not canToggleFullscreen() then -- 129
		return false -- 131
	end -- 131
	do -- 131
		local function ____catch() -- 131
			return true, false -- 142
		end -- 142
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 142
			local next = not App.fullScreen -- 134
			App.fullScreen = next -- 135
			if input ~= nil then -- 135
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
	if slot == "auto" then -- 146
		return "自动存档" -- 147
	end -- 147
	if slot == 1 then -- 147
		return "档案一" -- 148
	end -- 148
	if slot == 2 then -- 148
		return "档案二" -- 149
	end -- 149
	return "档案三" -- 150
end -- 150
function quitGame(saveBeforeQuit) -- 153
	if saveBeforeQuit == nil then -- 153
		saveBeforeQuit = true -- 153
	end -- 153
	flushProfile() -- 154
	if saveBeforeQuit then -- 154
		saveCurrentSession() -- 155
	end -- 155
	if input ~= nil and isDesktopNative() then -- 155
		do -- 155
			pcall(function() -- 155
				input.settings.fullscreen = App.fullScreen -- 158
				if not App.fullScreen then -- 158
					local ws = App.winSize -- 160
					if ws.width >= 640 and ws.height >= 360 then -- 160
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 162
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 163
					end -- 163
				end -- 163
				saveControlSettings(input.settings) -- 166
			end) -- 166
		end -- 166
	end -- 166
	if input ~= nil then -- 166
		input:clearTransient(false) -- 171
	end -- 171
	if fe ~= nil then -- 171
		fe.audio:stopRoomTransient() -- 173
	end -- 173
	if not canQuitApp() then -- 173
		current = 0 -- 177
		play = nil -- 178
		clock:reset() -- 179
		if fe ~= nil then -- 179
			fe.audio:stopRoomTransient() -- 181
			fe.screen = "title" -- 182
			fe.menus:resetInput() -- 183
		end -- 183
		return -- 185
	end -- 185
	App:shutdown() -- 187
end -- 187
function canSaveSession() -- 304
	if fe == nil or play == nil or storyRun == nil then -- 304
		return false -- 306
	end -- 306
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 308
	if fe.screen ~= "play" and not pausedChapters then -- 308
		return false -- 310
	end -- 310
	if storyRun.source ~= "official" or play.run.source ~= "official" or play.run.finished then -- 310
		return false -- 313
	end -- 313
	if play.room.key == "tutorial" or play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 313
		return false -- 316
	end -- 316
	return true -- 318
end -- 318
function clearSessionForRestart(profileSaved) -- 322
	if profileSaved == nil then -- 322
		profileSaved = flushProfile() -- 322
	end -- 322
	if not profileSaved then -- 322
		if fe ~= nil then -- 322
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 324
		end -- 324
		return false -- 325
	end -- 325
	if not clearSession() then -- 325
		if fe ~= nil then -- 325
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 328
		end -- 328
		return false -- 329
	end -- 329
	if fe ~= nil then -- 329
		fe.menus:refreshSaveSlots() -- 331
	end -- 331
	return true -- 332
end -- 332
function exportSessionWithMeta() -- 335
	if play == nil then -- 335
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
		if p.run.taken[k] == true then -- 348
			takenCount = takenCount + 1 -- 349
		end -- 349
	end -- 349
	local segCount = 0 -- 351
	for k in pairs(p.run.story.segments) do -- 352
		if p.run.story.segments[k] == true then -- 352
			segCount = segCount + 1 -- 353
		end -- 353
	end -- 353
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 355
end -- 355
function saveCurrentSession() -- 368
	if not canSaveSession() or play == nil then -- 368
		return false -- 370
	end -- 370
	local snap = exportSessionWithMeta() -- 372
	if snap == nil then -- 372
		return false -- 374
	end -- 374
	local ok = saveSession(snap) -- 376
	play.sessionDirty = not ok -- 377
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 378
	if ok then -- 378
		autosaveTimer = 0 -- 380
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 381
		lastAutosaveSig = sessionMilestoneSignature(play) -- 382
	end -- 382
	if fe ~= nil then -- 382
		fe.menus:refreshSaveSlots() -- 384
	end -- 384
	return ok -- 385
end -- 385
function saveToManualSlot(slot) -- 388
	if not canSaveSession() or play == nil then -- 388
		if fe ~= nil then -- 388
			fe:showToast("当前段落无法手动存档", 2) -- 390
		end -- 390
		return false -- 391
	end -- 391
	local snap = exportSessionWithMeta() -- 393
	if snap == nil then -- 393
		return false -- 395
	end -- 395
	local ok = saveSlot(slot, snap) -- 397
	if fe ~= nil then -- 397
		fe.menus:refreshSaveSlots() -- 398
	end -- 398
	if ok then -- 398
		if fe ~= nil then -- 398
			fe:showToast( -- 400
				"已保存至" .. slotDisplayName(slot), -- 400
				2 -- 400
			) -- 400
		end -- 400
	else -- 400
		if fe ~= nil then -- 400
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 402
		end -- 402
	end -- 402
	return ok -- 404
end -- 404
function deleteSaveSlotById(slot) -- 407
	local ok = deleteSlot(slot) -- 408
	if fe ~= nil then -- 408
		fe.menus:refreshSaveSlots() -- 409
	end -- 409
	if fe ~= nil then -- 409
		fe:showToast( -- 410
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 410
			2 -- 410
		) -- 410
	end -- 410
	return ok -- 411
end -- 411
function isScriptedPhaseLocked(roomKey, phase) -- 414
	if roomKey == "prologue" then -- 414
		return phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" -- 416
	end -- 416
	if roomKey == "gate" then -- 416
		return phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" -- 420
	end -- 420
	if roomKey == "tower" then -- 420
		return phase == "tower-given" -- 424
	end -- 424
	return false -- 426
end -- 426
function resetGateHpBeforeRetry(p) -- 429
	if p.room.key == "gate" and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then -- 429
		local previewHp = p:getGatePreviewHp() -- 431
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp -- 432
	end -- 432
end -- 432
function continueOfficialStory() -- 436
	return loadOfficialSlot("auto") -- 437
end -- 437
function loadOfficialSlot(slot) -- 440
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 440
		play:confirmEscortRestart() -- 443
		applyRoomTransition(play) -- 444
		if fe ~= nil then -- 444
			fe.screen = "play" -- 445
		end -- 445
		return play -- 446
	end -- 446
	local res = loadSlot(slot) -- 448
	if res.status ~= "ok" or res.state == nil then -- 448
		if fe ~= nil then -- 448
			fe.menus:refreshSaveSlots() -- 450
		end -- 450
		return nil -- 451
	end -- 451
	local s = res.state -- 453
	local idx = roomIndexByKey(s.roomKey) -- 454
	if idx < 0 then -- 454
		return nil -- 456
	end -- 456
	autosaveRetryAt = 0 -- 458
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 459
	autosaveTimer = 0 -- 460
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 461
	lastAutosaveSig = "" -- 462
	storyRun = createRun(s.seed, "official", profile) -- 463
	storyRun.checkpoint = s.checkpoint -- 464
	storyRun.story.route = s.route -- 465
	storyRun.story.hp = s.hp -- 466
	storyRun.story.maxHp = s.maxHp -- 467
	storyRun.story.hpAtGate = s.hpAtGate -- 468
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 469
	storyRun.story.settled = s.settled -- 470
	storyRun.story.phase = s.phase -- 471
	storyRun.story.countTick = s.countTick -- 472
	storyRun.story.phaseTick = s.phaseTick -- 473
	storyRun.story.handTicks = s.handTicks -- 474
	storyRun.story.handDone = s.handDone -- 475
	storyRun.story.lineSaid = s.lineSaid -- 476
	storyRun.story.tied = s.tied -- 477
	storyRun.story.carry = s.carry -- 478
	storyRun.story.escortDone = s.escortDone -- 479
	storyRun.story.craftedWeapon = s.craftedWeapon -- 480
	storyRun.story.equippedWeapon = s.equippedWeapon -- 481
	storyRun.inventory.wood = s.wood -- 482
	storyRun.inventory.bell = s.bell -- 483
	storyRun.inventory.scrap = s.scrap -- 484
	storyRun.inventory.wedge = s.wedge -- 485
	storyRun.inventory.ammo = s.ammo -- 486
	storyRun.inventory.shield = s.shield -- 487
	storyRun.inventory.pass = s.pass -- 488
	storyRun.inventory.quickbelt = s.quickbelt -- 489
	local k = 0 -- 490
	do -- 490
		k = 0 -- 491
		while k < #s.taken do -- 491
			storyRun.taken[s.taken[k + 1]] = true -- 492
			k = k + 1 -- 491
		end -- 491
	end -- 491
	do -- 491
		k = 0 -- 494
		while k < #s.segments do -- 494
			storyRun.story.segments[s.segments[k + 1]] = true -- 495
			k = k + 1 -- 494
		end -- 494
	end -- 494
	if s.campaignRoute ~= nil then -- 494
		storyRun.route = s.campaignRoute -- 498
	end -- 498
	if s.joined ~= nil then -- 498
		storyRun.joined = s.joined -- 501
	end -- 501
	if s.c1Latch ~= nil then -- 501
		storyRun.c1Latch = s.c1Latch -- 504
	end -- 504
	if s.c2Latch ~= nil then -- 504
		storyRun.c2Latch = s.c2Latch -- 507
	end -- 507
	if s.props ~= nil then -- 507
		do -- 507
			k = 0 -- 510
			while k < #s.props do -- 510
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 511
				local pid = parts[1] -- 512
				if pid ~= nil and pid ~= "" then -- 512
					local ____storyRun_props_40 = storyRun.props -- 514
					local ____temp_36 -- 515
					if parts[2] == nil then -- 515
						____temp_36 = true -- 515
					else -- 515
						____temp_36 = parts[2] == "1" -- 515
					end -- 515
					local ____temp_38 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 516
					local ____temp_39 = parts[4] == "1" -- 517
					local ____temp_37 -- 518
					if parts[5] == "1" then -- 518
						____temp_37 = true -- 518
					else -- 518
						____temp_37 = nil -- 518
					end -- 518
					____storyRun_props_40[pid] = {broken = ____temp_36, hp = ____temp_38, wedge = ____temp_39, revealed = ____temp_37} -- 514
				end -- 514
				k = k + 1 -- 510
			end -- 510
		end -- 510
	end -- 510
	local stTalents = createStoryTalents(s.seed) -- 523
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 523
		stTalents.randomState = s.talentSeed -- 525
	end -- 525
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 525
		stTalents.attempt = s.escortAttempt -- 528
	end -- 528
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 528
		stTalents.variant = s.escortVariant -- 531
	end -- 531
	stTalents.deferred = s.talentDeferred == true -- 533
	stTalents.room = s.talentRoom or "" -- 534
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 534
		do -- 534
			k = 0 -- 536
			while k < #s.talentRanks do -- 536
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 537
				local ____temp_41 -- 538
				if parts[1] ~= nil then -- 538
					____temp_41 = normalizeLegacyTalent(parts[1]) -- 538
				else -- 538
					____temp_41 = nil -- 538
				end -- 538
				local norm = ____temp_41 -- 538
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 539
				if norm ~= nil and rk > 0 then -- 539
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 541
				end -- 541
				k = k + 1 -- 536
			end -- 536
		end -- 536
	else -- 536
		stTalents.ranks.vitality = s.talentVitality or 0 -- 546
		stTalents.ranks.focus = s.talentReload or 0 -- 547
		stTalents.ranks.guard = s.talentGuard or 0 -- 548
		stTalents.ranks.salvage = s.talentCraft or 0 -- 549
	end -- 549
	if s.talentOffers ~= nil then -- 549
		do -- 549
			k = 0 -- 552
			while k < #s.talentOffers do -- 552
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 553
				if norm ~= nil then -- 553
					local ____stTalents_offers_42 = stTalents.offers -- 553
					____stTalents_offers_42[#____stTalents_offers_42 + 1] = norm -- 555
				end -- 555
				k = k + 1 -- 552
			end -- 552
		end -- 552
	end -- 552
	storyRun.story.talents = stTalents -- 559
	current = idx -- 560
	clock:reset() -- 561
	if fe ~= nil then -- 561
		fe.screen = "play" -- 563
	end -- 563
	play = nil -- 565
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 566
	local cur = play -- 567
	if cur ~= nil then -- 567
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 567
			cur.cartAxle = s.cartAxle -- 570
			cur.cartDocked = s.cartDocked -- 571
		end -- 571
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 571
			cur.phase = "prologue-wake" -- 580
		end -- 580
		if cur.room.key == "gate" then -- 580
			cur:restoreGateSession(s) -- 583
		end -- 583
		if cur.room.key == "village" then -- 583
			if s.hasBottle == true then -- 583
				cur.hasBottle = true -- 586
			end -- 586
			if s.villagePassed == true then -- 586
				cur.passed = true -- 587
			end -- 587
		end -- 587
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 587
			cur.carryOn = true -- 591
			storyRun.story.carry = true -- 592
		end -- 592
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase) -- 594
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then -- 594
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth) -- 596
		end -- 596
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not (cur.room.key == "gate" and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then -- 596
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth) -- 601
		end -- 601
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then -- 601
			cur:restoreBracedShield(s.bracedShieldHp) -- 604
		end -- 604
		cur:protectResumeNpcOverlap() -- 606
		cur.cam.x = cur.player.x -- 607
		cur.cam.y = cur.player.y + 46 -- 608
		if fe ~= nil then -- 608
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH) -- 609
		end -- 609
	end -- 609
	return play -- 611
end -- 611
function flushProfile() -- 950
	local cur = play -- 951
	if cur ~= nil and cur.archiveDirty then -- 951
		cur.archiveDirty = false -- 953
		markProfilePending(profile) -- 954
	end -- 954
	local ok = flushSaveProfile() -- 956
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 957
	if not ok and cur ~= nil then -- 957
		cur.archiveDirty = true -- 959
	end -- 959
	if fe ~= nil then -- 959
		fe.menus:setArchiveState(profile) -- 961
	end -- 961
	return ok -- 962
end -- 962
function flushProfileOnFrame() -- 965
	if profilePending() and appClock < profileRetryAt then -- 965
		return false -- 966
	end -- 966
	return flushProfile() -- 967
end -- 967
function clearFinishedAutosave(p) -- 970
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 970
		return -- 972
	end -- 972
	if hasSessionSave() then -- 972
		if not clearSession() then -- 972
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 975
			return -- 976
		end -- 976
		if fe ~= nil then -- 976
			fe.menus:refreshSaveSlots() -- 978
		end -- 978
	end -- 978
	finishedAutosaveRetryAt = nil -- 980
end -- 980
function officialStartIndex() -- 984
	local mp = profile.museumPhase -- 985
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 986
	return inMuseum and math.max( -- 987
		0, -- 987
		roomIndexByKey("museum") -- 987
	) or 0 -- 987
end -- 987
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 990
	if roomKey == "gate" then -- 990
		if gatePreset == "injured" then -- 990
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 1000
		end -- 1000
		return -- 1002
	end -- 1002
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then -- 1002
		targetRun.joined = true -- 1005
		return -- 1006
	end -- 1006
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1006
		targetRun.story.route = "child" -- 1010
		targetRun.story.settled = true -- 1011
		targetRun.story.countTick = 1440 -- 1012
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 1012
		targetRun.story.route = "soldier" -- 1015
		targetRun.story.settled = true -- 1016
		targetRun.joined = true -- 1017
		targetRun.story.handDone = true -- 1018
		targetRun.story.tied = true -- 1019
		local ____targetRun_story_85 = targetRun.story -- 1020
		targetRun.story.maxHpAtGate = 3 -- 1020
		____targetRun_story_85.hpAtGate = 3 -- 1020
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1020
			targetRun.story.carry = true -- 1022
		end -- 1022
		if roomKey == "escort4" or roomKey == "escort5" then -- 1022
			targetRun.inventory.wood = 2 -- 1025
			targetRun.inventory.bell = 1 -- 1026
		end -- 1026
		if roomKey == "escort3" then -- 1026
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1029
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1030
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1031
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1032
		end -- 1032
	end -- 1032
end -- 990
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset) -- 1037
	if source == nil then -- 1037
		source = "debug" -- 1039
	end -- 1039
	if fresh == nil then -- 1039
		fresh = false -- 1040
	end -- 1040
	current = idx -- 1045
	clock:reset() -- 1046
	if fe ~= nil then -- 1046
		fe.screen = "play" -- 1048
	end -- 1048
	play = nil -- 1050
	if fresh or source == "chapter" or storyRun == nil then -- 1050
		storyRun = createRun( -- 1053
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1053
			source, -- 1053
			profile -- 1053
		) -- 1053
		if fresh or source == "official" then -- 1053
			autosaveRetryAt = 0 -- 1055
			autosaveCooldown = 0 -- 1056
			runPlaySeconds = 0 -- 1057
			autosaveTimer = 0 -- 1058
			lastAutosaveSig = "" -- 1059
		end -- 1059
		if source == "chapter" then -- 1059
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1062
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1063
		end -- 1063
	else -- 1063
		storyRun.source = source -- 1066
	end -- 1066
	ensurePlay() -- 1068
	local firstPlay = play -- 1070
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 1070
		firstPlay.phase = "prologue-wake" -- 1073
	end -- 1073
	flushProfile() -- 1075
end -- 1075
function startTutorialStage() -- 1079
	clock:reset() -- 1080
	if fe ~= nil then -- 1080
		fe.screen = "play" -- 1082
	end -- 1082
	local tutRun = createRun( -- 1084
		20261204, -- 1084
		"tutorial", -- 1084
		createArchive() -- 1084
	) -- 1084
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1085
	local reg = _G.package.loaded -- 1086
	reg["watch.play"] = play -- 1087
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1088
	if fe ~= nil then -- 1088
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1090
	end -- 1090
	return play -- 1092
end -- 1092
function applySize() -- 1095
	if root == nil then -- 1095
		return -- 1097
	end -- 1097
	root.size = Size(viewW, viewH) -- 1099
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1100
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1101
	lastSafeSig = safeSigOf(stageVp.safe) -- 1102
	if input ~= nil then -- 1102
		input:setStageViewport(stageVp) -- 1104
	end -- 1104
	if fe ~= nil then -- 1104
		fe:setStagePlacement(stageVp) -- 1107
	end -- 1107
end -- 1107
function syncFrameAdapters(frameDt) -- 1111
	if input == nil then -- 1111
		return -- 1113
	end -- 1113
	local target = input.target -- 1115
	if not target.supportsTouch and not target.supportsGamepad then -- 1115
		return -- 1117
	end -- 1117
	local p = play -- 1119
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1120
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1121
		p, -- 1123
		stageVp.stageW, -- 1123
		stageVp.stageH, -- 1123
		input:isTouchMode() -- 1123
	) or ({}) -- 1123
	local isFs = false -- 1126
	if target:canToggleFullscreen() then -- 1126
		do -- 1126
			local function ____catch() -- 1126
				isFs = false -- 1131
			end -- 1131
			local ____try = pcall(function() -- 1131
				isFs = App.fullScreen -- 1129
			end) -- 1129
			if not ____try then -- 1129
				____catch() -- 1129
			end -- 1129
		end -- 1129
	end -- 1129
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1134
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait -- 1136
	local hudPauseBox = isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1137
	local ____input_119 = input -- 1142
	local ____input_syncFrame_120 = input.syncFrame -- 1142
	local ____stageVp_111 = stageVp -- 1143
	local ____temp_112 = fe ~= nil and fe.screen or "title" -- 1145
	local ____storyRun_113 = storyRun -- 1147
	local ____isPlayMode_90 -- 1148
	if isPlayMode then -- 1148
		____isPlayMode_90 = fe and fe.cam -- 1148
	else -- 1148
		____isPlayMode_90 = nil -- 1148
	end -- 1148
	local ____input_114 = input -- 1149
	local ____temp_91 -- 1150
	if fe ~= nil then -- 1150
		____temp_91 = fe.contract:isAssistHintsEnabled() -- 1150
	else -- 1150
		____temp_91 = true -- 1150
	end -- 1150
	local ____temp_92 -- 1151
	if fe ~= nil then -- 1151
		____temp_92 = fe.audio:isAllMuted() -- 1151
	else -- 1151
		____temp_92 = false -- 1151
	end -- 1151
	local ____isFs_115 = isFs -- 1152
	local ____storyTalentBoxes_116 = storyTalentBoxes -- 1153
	local ____temp_93 -- 1154
	if p and fe then -- 1154
		____temp_93 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1154
	else -- 1154
		____temp_93 = nil -- 1154
	end -- 1154
	local ____temp_117 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1155
	local ____temp_118 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1156
	local ____p_reloadOpen_102 -- 1157
	if p and p.reloadOpen then -- 1157
		____p_reloadOpen_102 = fe and fe:getReloadWheelLayout() -- 1157
	else -- 1157
		____p_reloadOpen_102 = nil -- 1157
	end -- 1157
	local ____p_craftBench_active_107 -- 1158
	if p and p.craftBench.active then -- 1158
		____p_craftBench_active_107 = fe and fe:getCraftBenchSelectedIndex() -- 1158
	else -- 1158
		____p_craftBench_active_107 = nil -- 1158
	end -- 1158
	local ____temp_110 = fe and fe.roguelikeUi:isLedgerOpen() -- 1159
	if ____temp_110 == nil then -- 1159
		____temp_110 = false -- 1159
	end -- 1159
	____input_syncFrame_120(____input_119, { -- 1142
		viewport = ____stageVp_111, -- 1143
		mode = 1, -- 1144
		screen = ____temp_112, -- 1145
		play = p, -- 1146
		run = ____storyRun_113, -- 1147
		cam = ____isPlayMode_90, -- 1148
		input = ____input_114, -- 1149
		assistHintsEnabled = ____temp_91, -- 1150
		isMuted = ____temp_92, -- 1151
		isFullscreen = ____isFs_115, -- 1152
		storyTalentBoxes = ____storyTalentBoxes_116, -- 1153
		escortDeathBoxes = ____temp_93, -- 1154
		ledgerBox = ____temp_117, -- 1155
		talentToggleBox = ____temp_118, -- 1156
		reloadWheelLayout = ____p_reloadOpen_102, -- 1157
		craftSelectedIdx = ____p_craftBench_active_107, -- 1158
		ledgerOpen = ____temp_110, -- 1159
		settingsOpen = settingsOpen, -- 1160
		hudPauseBox = hudPauseBox, -- 1161
		dt = frameDt -- 1162
	}) -- 1162
end -- 1162
function renderTouchOverlay() -- 1166
	if input ~= nil then -- 1166
		input:renderOverlay() -- 1167
	end -- 1167
end -- 1167
function tick(frameDt) -- 1170
	appClock = appClock + math.min( -- 1171
		0.05, -- 1171
		math.max(0, frameDt) -- 1171
	) -- 1171
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1172
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1173
	if w ~= viewW or h ~= viewH then -- 1173
		viewW = w -- 1175
		viewH = h -- 1176
		applySize() -- 1177
	elseif isMobilePlatform() then -- 1177
		safeProbeTimer = safeProbeTimer + math.min( -- 1180
			0.1, -- 1180
			math.max(0, frameDt) -- 1180
		) -- 1180
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1180
			safeProbeTimer = 0 -- 1182
			refreshViewportIfSafeChanged() -- 1183
		end -- 1183
	end -- 1183
	if input == nil then -- 1183
		return -- 1187
	end -- 1187
	local prevInputMode = input.inputMode -- 1189
	syncFrameAdapters(frameDt) -- 1190
	input:update(frameDt) -- 1191
	if input.inputMode ~= prevInputMode then -- 1191
		syncFrameAdapters(0) -- 1194
	end -- 1194
	if input.userInteracted then -- 1194
		onFirstUserGesture() -- 1198
	end -- 1198
	if pendingWinSizeSaveTimer > 0 then -- 1198
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1201
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1201
			do -- 1201
				pcall(function() -- 1201
					if not App.fullScreen then -- 1201
						local ws = App.winSize -- 1205
						if ws.width >= 640 and ws.height >= 360 then -- 1205
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1207
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1208
							saveControlSettings(input.settings) -- 1209
						end -- 1209
					end -- 1209
				end) -- 1209
			end -- 1209
		end -- 1209
	end -- 1209
	if input.muteTogglePressed and fe ~= nil then -- 1209
		input.muteTogglePressed = false -- 1218
		local muted = fe.audio:toggleAllMuted() -- 1219
		input.settings.muted = muted -- 1220
		saveControlSettings(input.settings) -- 1221
	end -- 1221
	if input.fullscreenTogglePressed then -- 1221
		input.fullscreenTogglePressed = false -- 1224
		toggleFullscreen() -- 1225
	end -- 1225
	syncPowerMode() -- 1227
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1227
		startupNoticeShown = true -- 1229
		local rel = getReleaseConfig() -- 1230
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1230
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1232
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1232
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1234
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1234
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1236
		end -- 1236
	end -- 1236
	if input.artifactTogglePressed then -- 1236
		input.artifactTogglePressed = false -- 1240
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1240
			play:toggleArtifactWeapon() -- 1243
		end -- 1243
	end -- 1243
	if input.bottleCanceled and play ~= nil then -- 1243
		input.bottleCanceled = false -- 1247
		play:cancelBottleAim(input) -- 1248
	end -- 1248
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1248
		if fe:canPickStoryTalent(play) then -- 1248
			play:chooseTalent(input.pickRoom - 1) -- 1255
		end -- 1255
	end -- 1255
	input.pickRoom = 0 -- 1258
	tickFrontend(frameDt) -- 1259
	renderTouchOverlay() -- 1260
end -- 1260
function registerPlay() -- 1264
	local reg = _G.package.loaded -- 1265
	reg["watch.play"] = play -- 1266
	reg["watch.room"] = ROOMS[current + 1].key -- 1267
end -- 1267
function ensurePlay(resume) -- 1271
	if storyRun == nil then -- 1271
		storyRun = createRun(20261124, "debug", profile) -- 1275
	end -- 1275
	finishedAutosaveRetryAt = 0 -- 1277
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1278
	registerPlay() -- 1279
	clock:reset() -- 1280
	if fe ~= nil then -- 1280
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1282
	end -- 1282
end -- 1282
function applyRoomTransition(p) -- 1287
	if p.wantRoom == "" then -- 1287
		return false -- 1289
	end -- 1289
	local key = p.wantRoom -- 1291
	p.wantRoom = "" -- 1292
	local idx = roomIndexByKey(key) -- 1293
	if idx < 0 then -- 1293
		return false -- 1295
	end -- 1295
	local profileSaved = flushProfile() -- 1300
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1300
		p.restartStory = false -- 1302
		if fe ~= nil then -- 1302
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1304
			fe.screen = "epilogue" -- 1305
		end -- 1305
		if input ~= nil then -- 1305
			input:clearTransient(true) -- 1307
		end -- 1307
		return true -- 1308
	end -- 1308
	local leaving = p:drainEvents() -- 1310
	if p.restartStory then -- 1310
		local nextSource = storyRun and storyRun.source or "debug" -- 1312
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1313
		storyRun = createRun(nextSeed, nextSource, profile) -- 1314
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1314
		storyRun.story.hp = storyRun.story.maxHp -- 1317
	end -- 1317
	current = idx -- 1319
	trimUnusedCache() -- 1320
	ensurePlay() -- 1321
	local fresh = play -- 1322
	if fresh ~= nil then -- 1322
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1322
			fresh.phase = "prologue-wake" -- 1325
		end -- 1325
		fresh:adoptEvents(leaving) -- 1327
	end -- 1327
	if not p.restartStory then -- 1327
		saveCurrentSession() -- 1330
	end -- 1330
	clock:reset() -- 1332
	return true -- 1333
end -- 1333
function tickFrontend(frameDt) -- 1336
	if fe == nil or input == nil then -- 1336
		return -- 1338
	end -- 1338
	if fe.screen ~= "play" then -- 1338
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1343
		local ____profilePending_result_133 -- 1344
		if profilePending() then -- 1344
			____profilePending_result_133 = flushProfileOnFrame() -- 1344
		else -- 1344
			____profilePending_result_133 = retryCleanup -- 1344
		end -- 1344
		local resumeCleanup = ____profilePending_result_133 -- 1344
		if resumeCleanup and play ~= nil then -- 1344
			clearFinishedAutosave(play) -- 1346
		end -- 1346
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1348
		input:consumeEdges() -- 1349
		if act.type == "splashDone" then -- 1349
			fe.menus:resetInput() -- 1351
			fe.screen = "title" -- 1352
		elseif act.type == "continue" then -- 1352
			if continueOfficialStory() == nil then -- 1352
				fe:showToast("读取存档失败", 2.2) -- 1355
			end -- 1355
		elseif act.type == "start" or act.type == "replayStory" then -- 1355
			if clearSessionForRestart() then -- 1355
				enterPlayRoom( -- 1358
					officialStartIndex(), -- 1358
					"official", -- 1358
					true -- 1358
				) -- 1358
			end -- 1358
		elseif act.type == "startTutorial" then -- 1358
			startTutorialStage() -- 1360
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1360
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1360
				fe.menus:confirmUnsavedExit(act) -- 1363
			else -- 1363
				enterPlayRoom( -- 1365
					act.roomIndex, -- 1365
					"chapter", -- 1365
					false, -- 1365
					nil, -- 1365
					act.route, -- 1365
					act.gatePreset -- 1365
				) -- 1365
			end -- 1365
		elseif act.type == "openChapters" then -- 1365
			fe.menus:setArchiveState(profile) -- 1368
			fe.menus:refreshSaveSlots() -- 1369
			fe.menus:openChapters() -- 1370
			fe.screen = "chapters" -- 1371
		elseif act.type == "openControls" then -- 1371
			fe.menus:resetInput() -- 1373
			fe.screen = "controls" -- 1374
		elseif act.type == "openSaves" then -- 1374
			fe.menus:openSaves(false) -- 1376
			fe.screen = "saves" -- 1377
		elseif act.type == "openSettings" then -- 1377
			fe.menus:openSettings() -- 1379
			fe.screen = "settings" -- 1380
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1380
			if loadOfficialSlot(act.slot) ~= nil then -- 1380
				fe:showToast( -- 1383
					"已读取" .. slotDisplayName(act.slot), -- 1383
					2 -- 1383
				) -- 1383
			else -- 1383
				fe:showToast("读取存档失败", 2.2) -- 1385
			end -- 1385
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1385
			deleteSaveSlotById(act.slot) -- 1388
		elseif act.type == "openHistory" then -- 1388
			fe.menus:openHistory(true) -- 1390
			fe.screen = "history" -- 1391
		elseif act.type == "backEpilogue" then -- 1391
			fe.menus:resetInput() -- 1393
			fe.screen = "epilogue" -- 1394
		elseif act.type == "backTitle" then -- 1394
			fe.menus:resetInput() -- 1396
			fe.screen = "title" -- 1397
		elseif act.type == "backPause" then -- 1397
			fe.menus:resetInput() -- 1399
			fe.screen = "play" -- 1400
		elseif act.type == "quit" then -- 1400
			quitGame() -- 1402
		end -- 1402
		return -- 1404
	end -- 1404
	if play == nil then -- 1404
		ensurePlay() -- 1409
	end -- 1409
	if play == nil then -- 1409
		return -- 1412
	end -- 1412
	local p = play -- 1414
	p.aimX = input.mx -- 1416
	p.aimY = input.my -- 1417
	local zoneTap = input.touchZoneTap -- 1419
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1419
		input.touchZoneTap = "" -- 1420
	end -- 1420
	if not p.paused and zoneTap ~= "" then -- 1420
		if zoneTap == "tactical:use" then -- 1420
			p:useTacticalItem() -- 1425
			input.fire.pressed = false -- 1426
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1426
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1428
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1428
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1430
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1430
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1432
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1432
			fe.roguelikeUi:closeLedger() -- 1434
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1435
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1435
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1437
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1437
			fe:confirmCraftBenchFromTouch(p) -- 1439
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1439
			local cIdx = __TS__ParseInt( -- 1441
				string.sub(zoneTap, 12), -- 1441
				10 -- 1441
			) -- 1441
			if cIdx >= 0 then -- 1441
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1443
			end -- 1443
		end -- 1443
	end -- 1443
	if not p.paused and p.escortFailed then -- 1443
		local deathAction = "" -- 1450
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1450
			deathAction = "retry" -- 1452
		elseif zoneTap == "escort:title" then -- 1452
			deathAction = "title" -- 1454
		else -- 1454
			if input.navLeft or input.navPrevTab then -- 1454
				fe.roguelikeUi.deathSelected = 0 -- 1457
			elseif input.navRight or input.navNextTab then -- 1457
				fe.roguelikeUi.deathSelected = 1 -- 1459
			end -- 1459
			if input.pause.pressed or input.navBack then -- 1459
				deathAction = "title" -- 1462
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1462
				deathAction = "retry" -- 1464
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1464
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1466
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1466
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1469
			end -- 1469
		end -- 1469
		if deathAction == "retry" then -- 1469
			input:consumeEdges() -- 1473
			p:confirmEscortRestart() -- 1474
			applyRoomTransition(p) -- 1475
			return -- 1476
		end -- 1476
		if deathAction == "title" then -- 1476
			input:consumeEdges() -- 1479
			fe.audio:stopRoomTransient() -- 1480
			fe.menus:resetInput() -- 1481
			fe.screen = "title" -- 1482
			input:clearTransient(true) -- 1483
			return -- 1484
		end -- 1484
		input.pause.pressed = false -- 1486
		input.retry.pressed = false -- 1487
		input.fire.pressed = false -- 1488
	end -- 1488
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1488
		clock:reset() -- 1492
		fe:renderPlay( -- 1493
			frameDt, -- 1493
			p, -- 1493
			input, -- 1493
			stageVp.stageW, -- 1493
			stageVp.stageH -- 1493
		) -- 1493
		input:consumeEdges() -- 1494
		return -- 1495
	end -- 1495
	local offers = p:getStoryTalentOffers() -- 1498
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1498
		if fe.hud.talentSelected >= #offers then -- 1498
			fe.hud.talentSelected = 0 -- 1501
		end -- 1501
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1501
			local idx = __TS__ParseInt( -- 1504
				string.sub(zoneTap, 8), -- 1504
				10 -- 1504
			) -- 1504
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1504
				fe.hud.talentSelected = idx -- 1506
				input.fire.pressed = false -- 1507
			end -- 1507
		else -- 1507
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1510
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1513
			if totalDelta ~= 0 then -- 1513
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1515
				input.talentDelta = 0 -- 1516
			end -- 1516
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1516
				p:chooseTalent(fe.hud.talentSelected) -- 1519
				input.talentConfirm = false -- 1520
				input.fire.pressed = false -- 1521
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1521
				input.fire.pressed = false -- 1524
			end -- 1524
		end -- 1524
	end -- 1524
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1524
		if input.navConfirm then -- 1524
			input.interact.pressed = true -- 1532
		end -- 1532
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1534
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1534
			local profileSaved = flushProfile() -- 1536
			if profileSaved then -- 1536
				clearFinishedAutosave(p) -- 1537
			end -- 1537
			fe.audio:stopRoomTransient() -- 1538
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1539
			fe.screen = "epilogue" -- 1543
			input:clearTransient(true) -- 1544
			input:consumeEdges() -- 1545
			return -- 1546
		end -- 1546
	end -- 1546
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1546
		p:closeCraftBench() -- 1551
		input:consumeEdges() -- 1552
		return -- 1553
	end -- 1553
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1553
		input.pause.pressed = true -- 1556
		input.fire.pressed = false -- 1557
		input.fire.held = false -- 1558
		input.uiPressed = false -- 1559
	end -- 1559
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1559
		p.paused = true -- 1562
		p:cancelBottleAim(input) -- 1563
		saveCurrentSession() -- 1564
		fe.menus:openPause() -- 1565
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1566
		input:clearTransient(true) -- 1567
		input:consumeEdges() -- 1568
	end -- 1568
	if p.paused then -- 1568
		clock:reset() -- 1573
		local pauseAct = fe:renderPlay( -- 1574
			frameDt, -- 1574
			p, -- 1574
			input, -- 1574
			stageVp.stageW, -- 1574
			stageVp.stageH -- 1574
		) -- 1574
		input:consumeEdges() -- 1575
		if pauseAct.type == "resume" then -- 1575
			p.paused = false -- 1577
		elseif pauseAct.type == "tutorialResetStep" then -- 1577
			p.paused = false -- 1579
			local ____opt_136 = p.tutorialDirector -- 1579
			if ____opt_136 ~= nil then -- 1579
				____opt_136:resetStep(p) -- 1580
			end -- 1580
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1581
		elseif pauseAct.type == "tutorialSkipStep" then -- 1581
			p.paused = false -- 1583
			local ____opt_138 = p.tutorialDirector -- 1583
			if ____opt_138 ~= nil then -- 1583
				____opt_138:skipStep(p) -- 1584
			end -- 1584
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1585
		elseif pauseAct.type == "retry" then -- 1585
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1585
				p:restartEscortRun() -- 1588
				applyRoomTransition(p) -- 1589
			else -- 1589
				resetGateHpBeforeRetry(p) -- 1591
				ensurePlay({checkpoint = p.checkpoint}) -- 1592
			end -- 1592
		elseif pauseAct.type == "openChapters" then -- 1592
			fe.audio:stopRoomTransient() -- 1595
			fe.audio:setPaused(false) -- 1596
			fe.menus:setArchiveState(profile) -- 1597
			fe.menus:refreshSaveSlots() -- 1598
			fe.menus:openChapters(current, p.storyRoute) -- 1599
			fe.screen = "chapters" -- 1600
		elseif pauseAct.type == "toggleFullscreen" then -- 1600
			toggleFullscreen() -- 1602
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1602
			saveToManualSlot(pauseAct.slot) -- 1604
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1604
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1604
				fe:showToast( -- 1607
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1607
					2 -- 1607
				) -- 1607
			else -- 1607
				fe:showToast("读取存档失败", 2.2) -- 1609
			end -- 1609
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1609
			deleteSaveSlotById(pauseAct.slot) -- 1612
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1612
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1612
				fe.menus:confirmUnsavedExit(pauseAct) -- 1615
			elseif pauseAct.type == "quit" then -- 1615
				quitGame(false) -- 1617
			else -- 1617
				fe.menus:refreshSaveSlots() -- 1619
				fe.audio:stopRoomTransient() -- 1620
				trimUnusedCache() -- 1621
				fe.menus:resetInput() -- 1622
				fe.screen = "title" -- 1623
			end -- 1623
		end -- 1623
		return -- 1626
	end -- 1626
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1629
	local inCutscene = isCutsceneBlockingPlay(p) or p.room.key == "prologue" and p.phase == "prologue-escape" or p.room.key == "gate" and p.phase == "gate-wait" -- 1630
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1630
		input:consumeEdges() -- 1634
		if p.room.key == "tutorial" then -- 1634
			local ____opt_140 = p.tutorialDirector -- 1634
			if ____opt_140 ~= nil then -- 1634
				____opt_140:resetStep(p) -- 1636
			end -- 1636
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1637
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1637
			p:restartEscortRun() -- 1640
			applyRoomTransition(p) -- 1641
		else -- 1641
			resetGateHpBeforeRetry(p) -- 1644
			ensurePlay({checkpoint = p.checkpoint}) -- 1645
		end -- 1645
		return -- 1647
	end -- 1647
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1650
	if worldPromptClick == "tap" then -- 1650
		input.interact.pressed = true -- 1652
		input.interact.held = true -- 1653
		input.frameInteractPressed = true -- 1654
		input.fire.pressed = false -- 1655
		input.fire.held = false -- 1656
	elseif worldPromptClick == "hold" then -- 1656
		if input.uiPressed or input.fire.pressed then -- 1656
			input.interact.pressed = true -- 1659
			input.frameInteractPressed = true -- 1660
		end -- 1660
		input.interact.held = true -- 1662
		input.fire.pressed = false -- 1663
		input.fire.held = false -- 1664
	end -- 1664
	local ____temp_144 = p.room.key == "tutorial" -- 1667
	if ____temp_144 then -- 1667
		local ____opt_142 = p.tutorialGuide -- 1667
		____temp_144 = (____opt_142 and ____opt_142.completed) == true -- 1667
	end -- 1667
	local tutorialDoneModal = ____temp_144 -- 1667
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1668
	local i = 0 -- 1669
	do -- 1669
		i = 0 -- 1670
		while i < steps do -- 1670
			input:beginStep(i == 0) -- 1671
			p:update(STEP, input) -- 1672
			input:endStep() -- 1673
			if p.wantRoom ~= "" then -- 1673
				break -- 1675
			end -- 1675
			i = i + 1 -- 1670
		end -- 1670
	end -- 1670
	if applyRoomTransition(p) then -- 1670
		return -- 1681
	end -- 1681
	local profileSaved = flushProfileOnFrame() -- 1685
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1685
		runPlaySeconds = runPlaySeconds + math.min( -- 1687
			0.1, -- 1687
			math.max(0, frameDt) -- 1687
		) -- 1687
		autosaveTimer = autosaveTimer + math.min( -- 1688
			0.1, -- 1688
			math.max(0, frameDt) -- 1688
		) -- 1688
		if autosaveCooldown > 0 then -- 1688
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1690
		end -- 1690
	end -- 1690
	if p.run.finished then -- 1690
		if profileSaved then -- 1690
			clearFinishedAutosave(p) -- 1694
		end -- 1694
	elseif p.sessionDirty then -- 1694
		if appClock >= autosaveRetryAt then -- 1694
			saveCurrentSession() -- 1696
		end -- 1696
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1696
		local sig = sessionMilestoneSignature(p) -- 1698
		if lastAutosaveSig == "" then -- 1698
			lastAutosaveSig = sig -- 1700
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1700
			saveCurrentSession() -- 1702
		end -- 1702
	end -- 1702
	local playAct = fe:renderPlay( -- 1705
		frameDt, -- 1705
		p, -- 1705
		input, -- 1705
		stageVp.stageW, -- 1705
		stageVp.stageH -- 1705
	) -- 1705
	if playAct.type == "tutorialResetStep" then -- 1705
		local ____opt_145 = p.tutorialDirector -- 1705
		if ____opt_145 ~= nil then -- 1705
			____opt_145:resetStep(p) -- 1707
		end -- 1707
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1708
	elseif playAct.type == "tutorialSkipStep" then -- 1708
		local ____opt_147 = p.tutorialDirector -- 1708
		if ____opt_147 ~= nil then -- 1708
			____opt_147:skipStep(p) -- 1710
		end -- 1710
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1711
	elseif playAct.type == "start" then -- 1711
		input:clearTransient(true) -- 1713
		if clearSessionForRestart() then -- 1713
			enterPlayRoom( -- 1714
				officialStartIndex(), -- 1714
				"official", -- 1714
				true -- 1714
			) -- 1714
		end -- 1714
	elseif playAct.type == "toTitle" then -- 1714
		fe.menus:refreshSaveSlots() -- 1716
		fe.audio:stopRoomTransient() -- 1717
		trimUnusedCache() -- 1718
		fe.menus:resetInput() -- 1719
		fe.screen = "title" -- 1720
		input:clearTransient(true) -- 1721
	end -- 1721
end -- 1721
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
	if fe == nil then -- 190
		return -- 192
	end -- 192
	if fe.screen == "splash" then -- 192
		fe.menus:resetSplash() -- 195
		fe.screen = "title" -- 196
		fe.menus:resetInput() -- 197
		return -- 198
	end -- 198
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 198
		fe.menus:triggerBack() -- 201
		return -- 202
	end -- 202
	if fe.screen == "title" then -- 202
		if not canQuitApp() then -- 202
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 206
			return -- 207
		end -- 207
		if appClock - lastBackPressClock <= 2 then -- 207
			quitGame() -- 210
		else -- 210
			lastBackPressClock = appClock -- 212
			fe:showToast("再按一次返回退出游戏", 2) -- 213
		end -- 213
		return -- 215
	end -- 215
	if fe.screen == "play" and play ~= nil then -- 215
		if play.escortFailed then -- 215
			fe.audio:stopRoomTransient() -- 219
			fe.menus:resetInput() -- 220
			fe.screen = "title" -- 221
			if input ~= nil then -- 221
				input:clearTransient(true) -- 222
			end -- 222
			return -- 223
		end -- 223
		if fe.roguelikeUi:isLedgerOpen() then -- 223
			fe.roguelikeUi:closeLedger() -- 226
			return -- 227
		end -- 227
		if play.paused then -- 227
			fe.menus:triggerBack() -- 230
			return -- 231
		end -- 231
		if play.craftBench.active then -- 231
			play:closeCraftBench() -- 234
			return -- 235
		end -- 235
		play.paused = true -- 237
		play:cancelBottleAim(input) -- 238
		saveCurrentSession() -- 239
		fe.menus:openPause() -- 240
		if input ~= nil then -- 240
			input:clearTransient(true) -- 241
		end -- 241
	end -- 241
end -- 190
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 250
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 252
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 252
		quitGame() -- 254
		return -- 255
	end -- 255
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 258
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 258
		fe.screen = "play" -- 260
	end -- 260
	if fe.screen == "splash" then -- 260
		fe.menus:resetSplash() -- 263
		fe.screen = "title" -- 264
		fe.menus:focusQuit("title") -- 265
		fe:showToast( -- 266
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 266
			2.6 -- 266
		) -- 266
		return -- 267
	end -- 267
	if fe.screen == "play" and play ~= nil then -- 267
		if fe.roguelikeUi:isLedgerOpen() then -- 267
			fe.roguelikeUi:closeLedger() -- 271
		end -- 271
		if not play.paused then -- 271
			if play.craftBench.active then -- 271
				play:closeCraftBench() -- 275
			end -- 275
			play.paused = true -- 277
			play:cancelBottleAim(input) -- 278
			local saved = saveCurrentSession() -- 279
			fe.menus:openPause() -- 280
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 281
			if input ~= nil then -- 281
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
	if fe.screen == "title" then -- 290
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
function ____exports.start(parent, _initialMode, startScreen) -- 614
	if _initialMode == nil then -- 614
		_initialMode = 1 -- 614
	end -- 614
	if startScreen == nil then -- 614
		startScreen = "title" -- 614
	end -- 614
	root = parent -- 615
	local loaded = loadSave() -- 619
	profile = loaded.state -- 620
	profileStatus = loaded.status -- 621
	profileDetail = loaded.detail -- 622
	fe = __TS__New(WatchFrontend, parent) -- 623
	fe.screen = startScreen -- 624
	if startScreen == "splash" then -- 624
		fe.menus:resetSplash() -- 626
	end -- 626
	fe.menus:setArchiveState(profile) -- 628
	fe.menus:refreshSaveSlots() -- 629
	fe:setVisible(true) -- 630
	input = __TS__New(Input) -- 632
	fe.audio:applyUserVolumes(input.settings) -- 633
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 634
	if input.settings.muted then -- 634
		fe.audio:setAllMuted(true) -- 636
	end -- 636
	fe.menus.onToggleFullscreen = function() -- 638
		toggleFullscreen() -- 639
	end -- 638
	fe.menus.onViewportSettingsChanged = function() -- 641
		applySize() -- 642
	end -- 641
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 641
		do -- 641
			pcall(function() -- 641
				if input.settings.fullscreen then -- 641
					if not App.fullScreen then -- 641
						App.fullScreen = true -- 649
					end -- 649
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 649
					local curSize = App.winSize -- 652
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 652
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 655
					end -- 655
				end -- 655
			end) -- 655
		end -- 655
	end -- 655
	windowFocused = true -- 662
	lastAppliedIdle = nil -- 663
	startupNoticeShown = false -- 664
	syncPowerMode() -- 665
	input:attach( -- 666
		parent, -- 666
		{ -- 666
			onFirstUserGesture = function() -- 667
				onFirstUserGesture() -- 668
			end, -- 667
			onToggleFullscreen = function() -- 670
				toggleFullscreen() -- 671
			end, -- 670
			onKeyDownEvent = function(____, key) -- 673
				if input == nil then -- 673
					return -- 675
				end -- 675
				local kbmActive = input:isKbmMode() -- 677
				local modeLocked = input:isModeLocked() -- 678
				local allowKbmGameplay = kbmActive or not modeLocked -- 679
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 680
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 681
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 681
					if not allowKbmGameplay then -- 681
						return -- 686
					end -- 686
					if key == "1" or key == "2" or key == "3" then -- 686
						input:requestPickRoom(__TS__Number(key)) -- 689
						return -- 690
					end -- 690
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 690
						play:toggleArtifactWeapon() -- 693
						return -- 694
					end -- 694
				end -- 694
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 694
					if allowKbmGameplay then -- 694
						fe.menus:onKeyEvent(key) -- 699
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 699
						fe.menus:onKeyEvent(key) -- 704
					end -- 704
				end -- 704
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 704
					if key == "E" then -- 704
						input.interact.pressed = true -- 709
					elseif key == "Space" then -- 709
						input.jump.pressed = true -- 711
					elseif key == "Escape" then -- 711
						input.pause.pressed = true -- 713
					end -- 713
				end -- 713
			end -- 673
		} -- 673
	) -- 673
	parent:gslot( -- 720
		"AppChange", -- 720
		function(settingName) -- 720
			if settingName == "Size" then -- 720
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 722
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 723
				if curW > 0 and curH > 0 then -- 723
					viewW = curW -- 725
					viewH = curH -- 726
					applySize() -- 727
				end -- 727
				if input ~= nil and isDesktopNative() then -- 727
					pendingWinSizeSaveTimer = 0.45 -- 730
				end -- 730
				return -- 732
			end -- 732
			if input == nil or not isDesktopNative() then -- 732
				return -- 735
			end -- 735
			if settingName == "FullScreen" then -- 735
				do -- 735
					pcall(function() -- 735
						input.settings.fullscreen = App.fullScreen -- 739
						saveControlSettings(input.settings) -- 740
					end) -- 740
				end -- 740
			end -- 740
		end -- 720
	) -- 720
	parent:gslot( -- 748
		"AppEvent", -- 748
		function(eventType, payload) -- 748
			if eventType == "BackButton" then -- 748
				handleBackButton() -- 750
				return -- 751
			end -- 751
			if eventType == "LowMemory" then -- 751
				trimUnusedCache() -- 754
				return -- 755
			end -- 755
			if eventType == "WindowClose" then -- 755
				handleWindowClose(type(payload) == "number" and payload or nil) -- 758
				return -- 759
			end -- 759
			if eventType == "Quit" or eventType == "Shutdown" then -- 759
				flushProfile() -- 762
				saveCurrentSession() -- 763
				if input ~= nil then -- 763
					input:clearTransient(false) -- 764
				end -- 764
				return -- 765
			end -- 765
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 765
				windowFocused = false -- 768
				if play ~= nil and play.craftBench.active then -- 768
					play:closeCraftBench() -- 770
				end -- 770
				flushProfile() -- 772
				saveCurrentSession() -- 773
				if input ~= nil then -- 773
					input:clearTransient(true) -- 774
				end -- 774
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 774
					play.paused = true -- 776
					play:cancelBottleAim(input) -- 777
					fe.menus:openPause() -- 778
				end -- 778
				if fe ~= nil then -- 778
					fe.audio:setPaused(true) -- 781
				end -- 781
				syncPowerMode() -- 783
				return -- 784
			end -- 784
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 784
				windowFocused = true -- 787
				if fe ~= nil then -- 787
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 789
					fe.audio:setPaused(paused) -- 790
				end -- 790
				syncPowerMode() -- 792
				if isMobilePlatform() then -- 792
					safeProbeTimer = 0 -- 794
					refreshViewportIfSafeChanged() -- 795
				end -- 795
			end -- 795
		end -- 748
	) -- 748
	viewW = View.size.width -- 800
	viewH = View.size.height -- 801
	applySize() -- 802
	local reg = _G.package.loaded -- 805
	reg["watch.input"] = input -- 806
	reg["watch.touch"] = input:getTouchRouter() -- 807
	reg["watch.gamepad"] = input:getGamepadRouter() -- 808
	reg["watch.fe"] = { -- 809
		setScreen = function(sc) -- 810
			if fe == nil then -- 810
				return -- 812
			end -- 812
			clock:reset() -- 814
			fe.screen = sc -- 815
			if sc == "splash" then -- 815
				fe.menus:resetSplash() -- 817
			elseif sc == "chapters" then -- 817
				fe.menus:setArchiveState(profile) -- 819
				fe.menus:openChapters() -- 820
			elseif sc == "epilogue" then -- 820
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 822
			elseif sc == "history" then -- 822
				fe.menus:openHistory(false) -- 827
			else -- 827
				fe.menus:resetInput() -- 829
			end -- 829
			if sc == "play" then -- 829
				ensurePlay() -- 832
			end -- 832
		end, -- 810
		jumpRoom = function(keyOrIdx) -- 835
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 836
			if idx >= 0 and idx < #ROOMS then -- 836
				enterPlayRoom(idx, "debug") -- 838
			end -- 838
		end, -- 835
		getPlay = function() return play end, -- 841
		getFrontend = function() return fe end, -- 842
		startStory = function(seed) -- 844
			enterPlayRoom( -- 845
				officialStartIndex(), -- 845
				"official", -- 845
				true, -- 845
				seed -- 845
			) -- 845
			return play -- 846
		end, -- 844
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 849
			enterPlayRoom( -- 850
				idx, -- 850
				"chapter", -- 850
				false, -- 850
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 850
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 851
				gatePreset -- 851
			) -- 851
			return play -- 852
		end, -- 849
		startTutorial = function() return startTutorialStage() end, -- 855
		getStoryRun = function() return storyRun end, -- 856
		getProfilePending = function() return profilePending() end, -- 857
		flushProfileNow = function() return flushProfile() end, -- 858
		getProfile = function() return profile end, -- 860
		getProfileStatus = function() return profileStatus end, -- 861
		getProfileDetail = function() return profileDetail end, -- 862
		useTestSave = function(name) -- 863
			setSaveFile(name) -- 864
			setSessionFile(name == "" and "" or name .. ".session") -- 865
			clearProfilePending() -- 866
			local loaded = loadSave() -- 867
			profile = loaded.state -- 868
			profileStatus = loaded.status -- 869
			profileDetail = loaded.detail -- 870
			if fe ~= nil then -- 870
				fe.menus:setArchiveState(profile) -- 871
			end -- 871
			if fe ~= nil then -- 871
				fe.menus:refreshSaveSlots() -- 872
			end -- 872
		end, -- 863
		useTestSession = function(name) -- 874
			setSessionFile(name) -- 875
			if fe ~= nil then -- 875
				fe.menus:refreshSaveSlots() -- 876
			end -- 876
		end, -- 874
		getSessionFile = getSessionFile, -- 878
		hasSessionSave = hasSessionSave, -- 879
		saveSessionNow = function() return saveCurrentSession() end, -- 880
		clearSessionNow = function() -- 881
			local ok = clearSession() -- 882
			if fe ~= nil then -- 882
				fe.menus:refreshSaveSlots() -- 883
			end -- 883
			return ok -- 884
		end, -- 881
		continueStory = function() return continueOfficialStory() end, -- 886
		listSaveSlots = function() return listSaveSlots() end, -- 887
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 888
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 889
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 890
		canSaveSession = function() return canSaveSession() end, -- 891
		saveNow = function() return saveSave(profile) end, -- 892
		getSaveFile = getSaveFile, -- 893
		isRelease = function() return isReleaseBuild() end, -- 894
		getReleaseVersion = function() -- 895
			local ____opt_59 = getReleaseConfig() -- 895
			return ____opt_59 and ____opt_59.version or "dev" -- 895
		end, -- 895
		toggleFullscreen = function() return toggleFullscreen() end, -- 896
		quitGame = function() return quitGame() end, -- 897
		handleBackButton = function() return handleBackButton() end, -- 898
		getViewport = function() return stageVp end, -- 899
		getTargetId = function() return getActiveTarget().id end, -- 900
		getTouchController = function() return input and input:getTouchControls() end, -- 901
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 902
		getGamepad = function() return input and input:getGamepadRouter() end, -- 903
		setGamepadSim = function(state) -- 904
			if input ~= nil then -- 904
				input:setGamepadSim(state) -- 905
			end -- 905
		end, -- 904
		injectTouch = function(phase, id, x, y, fromMouse) -- 907
			if input ~= nil then -- 907
				input:injectTouch( -- 908
					phase, -- 908
					id, -- 908
					x, -- 908
					y, -- 908
					fromMouse -- 908
				) -- 908
			end -- 908
		end, -- 907
		injectMouseEvent = function(phase, x, y, button) -- 910
			if input ~= nil then -- 910
				input:injectMouseEvent(phase, x, y, button) -- 911
			end -- 911
		end, -- 910
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 913
		setInputMode = function(m) -- 914
			if input ~= nil then -- 914
				input:setInputMode(m) -- 915
			end -- 915
		end, -- 914
		setModePref = function(pref) -- 917
			if input ~= nil then -- 917
				input:setModePref(pref) -- 918
			end -- 918
		end, -- 917
		applyViewportForTest = function(w, h) -- 920
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 920
				testViewportOverride = {w = w, h = h} -- 922
				viewW = w -- 923
				viewH = h -- 924
			else -- 924
				testViewportOverride = nil -- 926
				viewW = View.size.width -- 927
				viewH = View.size.height -- 928
			end -- 928
			applySize() -- 930
			return stageVp -- 931
		end, -- 920
		getToast = function() return fe and fe:getToastText() or "" end -- 933
	} -- 933
	if startScreen == "play" then -- 933
		ensurePlay() -- 937
	end -- 937
	parent:schedule(function(frameDt) -- 940
		tick(frameDt) -- 941
		return false -- 942
	end) -- 940
end -- 614
return ____exports -- 614