-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, isScriptedPhaseLocked, resetGateHpBeforeRetry, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown, lastSafeSig, safeProbeTimer -- 1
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
local createRun = ____run.createRun -- 21
local createStoryTalents = ____run.createStoryTalents -- 21
local normalizeLegacyTalent = ____run.normalizeLegacyTalent -- 21
local ____save = require("Script.watch.save") -- 22
local emptySave = ____save.emptySave -- 23
local loadSave = ____save.loadSave -- 23
local saveSave = ____save.saveSave -- 23
local setSaveFile = ____save.setSaveFile -- 23
local getSaveFile = ____save.getSaveFile -- 23
local markProfilePending = ____save.markProfilePending -- 24
local flushSaveProfile = ____save.flushProfile -- 24
local clearProfilePending = ____save.clearProfilePending -- 24
local profilePending = ____save.profilePending -- 24
local saveSession = ____save.saveSession -- 25
local clearSession = ____save.clearSession -- 25
local hasSessionSave = ____save.hasSessionSave -- 25
local setSessionFile = ____save.setSessionFile -- 25
local getSessionFile = ____save.getSessionFile -- 25
local listSaveSlots = ____save.listSaveSlots -- 26
local loadSlot = ____save.loadSlot -- 26
local saveSlot = ____save.saveSlot -- 26
local deleteSlot = ____save.deleteSlot -- 26
local nowUnixSeconds = ____save.nowUnixSeconds -- 26
function safeSigOf(s) -- 66
	return (((((tostring(s.left) .. ",") .. tostring(s.right)) .. ",") .. tostring(s.top)) .. ",") .. tostring(s.bottom) -- 67
end -- 67
function trimUnusedCache() -- 70
	do -- 70
		pcall(function() -- 70
			Cache:removeUnused() -- 72
		end) -- 72
	end -- 72
end -- 72
function refreshViewportIfSafeChanged() -- 78
	if root == nil or viewW <= 0 or viewH <= 0 then -- 78
		return -- 80
	end -- 80
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 82
	local sig = safeSigOf(probe.safe) -- 83
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 83
		applySize() -- 91
	end -- 91
end -- 91
function randomRunSeed() -- 95
	return math.max( -- 96
		1, -- 96
		math.floor(math.abs(App.rand)) % 2147483646 -- 96
	) -- 96
end -- 96
function syncPowerMode() -- 103
	if not isDesktopNative() then -- 103
		return -- 105
	end -- 105
	local wantIdle = not windowFocused -- 108
	if lastAppliedIdle == wantIdle then -- 108
		return -- 110
	end -- 110
	lastAppliedIdle = wantIdle -- 112
	do -- 112
		pcall(function() -- 112
			App.idled = wantIdle -- 114
		end) -- 114
	end -- 114
end -- 114
function onFirstUserGesture() -- 120
	if audioUnlocked or fe == nil then -- 120
		return -- 122
	end -- 122
	audioUnlocked = true -- 124
	fe.audio:unlockAndResyncAfterGesture() -- 125
end -- 125
function toggleFullscreen() -- 128
	if not canToggleFullscreen() then -- 128
		return false -- 130
	end -- 130
	do -- 130
		local function ____catch() -- 130
			return true, false -- 141
		end -- 141
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 141
			local next = not App.fullScreen -- 133
			App.fullScreen = next -- 134
			if input ~= nil then -- 134
				input.settings.fullscreen = next -- 136
				saveControlSettings(input.settings) -- 137
			end -- 137
			return true, next -- 139
		end) -- 139
		if not ____try then -- 139
			____hasReturned, ____returnValue = ____catch() -- 139
		end -- 139
		if ____hasReturned then -- 139
			return ____returnValue -- 132
		end -- 132
	end -- 132
end -- 132
function slotDisplayName(slot) -- 145
	if slot == "auto" then -- 145
		return "自动存档" -- 146
	end -- 146
	if slot == 1 then -- 146
		return "档案一" -- 147
	end -- 147
	if slot == 2 then -- 147
		return "档案二" -- 148
	end -- 148
	return "档案三" -- 149
end -- 149
function quitGame(saveBeforeQuit) -- 152
	if saveBeforeQuit == nil then -- 152
		saveBeforeQuit = true -- 152
	end -- 152
	flushProfile() -- 153
	if saveBeforeQuit then -- 153
		saveCurrentSession() -- 154
	end -- 154
	if input ~= nil and isDesktopNative() then -- 154
		do -- 154
			pcall(function() -- 154
				input.settings.fullscreen = App.fullScreen -- 157
				if not App.fullScreen then -- 157
					local ws = App.winSize -- 159
					if ws.width >= 640 and ws.height >= 360 then -- 159
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 161
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 162
					end -- 162
				end -- 162
				saveControlSettings(input.settings) -- 165
			end) -- 165
		end -- 165
	end -- 165
	if input ~= nil then -- 165
		input:clearTransient(false) -- 170
	end -- 170
	if fe ~= nil then -- 170
		fe.audio:stopRoomTransient() -- 172
	end -- 172
	if not canQuitApp() then -- 172
		current = 0 -- 176
		play = nil -- 177
		clock:reset() -- 178
		if fe ~= nil then -- 178
			fe.audio:stopRoomTransient() -- 180
			fe.screen = "title" -- 181
			fe.menus:resetInput() -- 182
		end -- 182
		return -- 184
	end -- 184
	App:shutdown() -- 186
end -- 186
function canSaveSession() -- 303
	if fe == nil or play == nil or storyRun == nil then -- 303
		return false -- 305
	end -- 305
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 307
	if fe.screen ~= "play" and not pausedChapters then -- 307
		return false -- 309
	end -- 309
	if storyRun.source ~= "official" or play.run.finished then -- 309
		return false -- 312
	end -- 312
	if play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 312
		return false -- 315
	end -- 315
	return true -- 317
end -- 317
function clearSessionForRestart(profileSaved) -- 321
	if profileSaved == nil then -- 321
		profileSaved = flushProfile() -- 321
	end -- 321
	if not profileSaved then -- 321
		if fe ~= nil then -- 321
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 323
		end -- 323
		return false -- 324
	end -- 324
	if not clearSession() then -- 324
		if fe ~= nil then -- 324
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 327
		end -- 327
		return false -- 328
	end -- 328
	if fe ~= nil then -- 328
		fe.menus:refreshSaveSlots() -- 330
	end -- 330
	return true -- 331
end -- 331
function exportSessionWithMeta() -- 334
	if play == nil then -- 334
		return nil -- 336
	end -- 336
	local snap = play:exportSession() -- 338
	snap.savedAt = nowUnixSeconds() -- 339
	snap.playSeconds = math.max( -- 340
		0, -- 340
		math.floor(runPlaySeconds) -- 340
	) -- 340
	return snap -- 341
end -- 341
function sessionMilestoneSignature(p) -- 344
	local inv = p.run.inventory -- 345
	local takenCount = 0 -- 346
	for k in pairs(p.run.taken) do -- 347
		if p.run.taken[k] == true then -- 347
			takenCount = takenCount + 1 -- 348
		end -- 348
	end -- 348
	local segCount = 0 -- 350
	for k in pairs(p.run.story.segments) do -- 351
		if p.run.story.segments[k] == true then -- 351
			segCount = segCount + 1 -- 352
		end -- 352
	end -- 352
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 354
end -- 354
function saveCurrentSession() -- 367
	if not canSaveSession() or play == nil then -- 367
		return false -- 369
	end -- 369
	local snap = exportSessionWithMeta() -- 371
	if snap == nil then -- 371
		return false -- 373
	end -- 373
	local ok = saveSession(snap) -- 375
	play.sessionDirty = not ok -- 376
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 377
	if ok then -- 377
		autosaveTimer = 0 -- 379
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 380
		lastAutosaveSig = sessionMilestoneSignature(play) -- 381
	end -- 381
	if fe ~= nil then -- 381
		fe.menus:refreshSaveSlots() -- 383
	end -- 383
	return ok -- 384
end -- 384
function saveToManualSlot(slot) -- 387
	if not canSaveSession() or play == nil then -- 387
		if fe ~= nil then -- 387
			fe:showToast("当前段落无法手动存档", 2) -- 389
		end -- 389
		return false -- 390
	end -- 390
	local snap = exportSessionWithMeta() -- 392
	if snap == nil then -- 392
		return false -- 394
	end -- 394
	local ok = saveSlot(slot, snap) -- 396
	if fe ~= nil then -- 396
		fe.menus:refreshSaveSlots() -- 397
	end -- 397
	if ok then -- 397
		if fe ~= nil then -- 397
			fe:showToast( -- 399
				"已保存至" .. slotDisplayName(slot), -- 399
				2 -- 399
			) -- 399
		end -- 399
	else -- 399
		if fe ~= nil then -- 399
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 401
		end -- 401
	end -- 401
	return ok -- 403
end -- 403
function deleteSaveSlotById(slot) -- 406
	local ok = deleteSlot(slot) -- 407
	if fe ~= nil then -- 407
		fe.menus:refreshSaveSlots() -- 408
	end -- 408
	if fe ~= nil then -- 408
		fe:showToast( -- 409
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 409
			2 -- 409
		) -- 409
	end -- 409
	return ok -- 410
end -- 410
function isScriptedPhaseLocked(roomKey, phase) -- 413
	if roomKey == "prologue" then -- 413
		return phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" -- 415
	end -- 415
	if roomKey == "gate" then -- 415
		return phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" -- 419
	end -- 419
	if roomKey == "tower" then -- 419
		return phase == "tower-given" -- 423
	end -- 423
	return false -- 425
end -- 425
function resetGateHpBeforeRetry(p) -- 428
	if p.room.key == "gate" and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then -- 428
		local previewHp = p:getGatePreviewHp() -- 430
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp -- 431
	end -- 431
end -- 431
function continueOfficialStory() -- 435
	return loadOfficialSlot("auto") -- 436
end -- 436
function loadOfficialSlot(slot) -- 439
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 439
		play:confirmEscortRestart() -- 442
		applyRoomTransition(play) -- 443
		if fe ~= nil then -- 443
			fe.screen = "play" -- 444
		end -- 444
		return play -- 445
	end -- 445
	local res = loadSlot(slot) -- 447
	if res.status ~= "ok" or res.state == nil then -- 447
		if fe ~= nil then -- 447
			fe.menus:refreshSaveSlots() -- 449
		end -- 449
		return nil -- 450
	end -- 450
	local s = res.state -- 452
	local idx = roomIndexByKey(s.roomKey) -- 453
	if idx < 0 then -- 453
		return nil -- 455
	end -- 455
	autosaveRetryAt = 0 -- 457
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 458
	autosaveTimer = 0 -- 459
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 460
	lastAutosaveSig = "" -- 461
	storyRun = createRun(s.seed, "official", profile) -- 462
	storyRun.checkpoint = s.checkpoint -- 463
	storyRun.story.route = s.route -- 464
	storyRun.story.hp = s.hp -- 465
	storyRun.story.maxHp = s.maxHp -- 466
	storyRun.story.hpAtGate = s.hpAtGate -- 467
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 468
	storyRun.story.settled = s.settled -- 469
	storyRun.story.phase = s.phase -- 470
	storyRun.story.countTick = s.countTick -- 471
	storyRun.story.phaseTick = s.phaseTick -- 472
	storyRun.story.handTicks = s.handTicks -- 473
	storyRun.story.handDone = s.handDone -- 474
	storyRun.story.lineSaid = s.lineSaid -- 475
	storyRun.story.tied = s.tied -- 476
	storyRun.story.carry = s.carry -- 477
	storyRun.story.escortDone = s.escortDone -- 478
	storyRun.story.craftedWeapon = s.craftedWeapon -- 479
	storyRun.story.equippedWeapon = s.equippedWeapon -- 480
	storyRun.inventory.wood = s.wood -- 481
	storyRun.inventory.bell = s.bell -- 482
	storyRun.inventory.scrap = s.scrap -- 483
	storyRun.inventory.wedge = s.wedge -- 484
	storyRun.inventory.ammo = s.ammo -- 485
	storyRun.inventory.shield = s.shield -- 486
	storyRun.inventory.pass = s.pass -- 487
	storyRun.inventory.quickbelt = s.quickbelt -- 488
	local k = 0 -- 489
	do -- 489
		k = 0 -- 490
		while k < #s.taken do -- 490
			storyRun.taken[s.taken[k + 1]] = true -- 491
			k = k + 1 -- 490
		end -- 490
	end -- 490
	do -- 490
		k = 0 -- 493
		while k < #s.segments do -- 493
			storyRun.story.segments[s.segments[k + 1]] = true -- 494
			k = k + 1 -- 493
		end -- 493
	end -- 493
	if s.campaignRoute ~= nil then -- 493
		storyRun.route = s.campaignRoute -- 497
	end -- 497
	if s.joined ~= nil then -- 497
		storyRun.joined = s.joined -- 500
	end -- 500
	if s.c1Latch ~= nil then -- 500
		storyRun.c1Latch = s.c1Latch -- 503
	end -- 503
	if s.c2Latch ~= nil then -- 503
		storyRun.c2Latch = s.c2Latch -- 506
	end -- 506
	if s.props ~= nil then -- 506
		do -- 506
			k = 0 -- 509
			while k < #s.props do -- 509
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 510
				local pid = parts[1] -- 511
				if pid ~= nil and pid ~= "" then -- 511
					local ____storyRun_props_40 = storyRun.props -- 513
					local ____temp_36 -- 514
					if parts[2] == nil then -- 514
						____temp_36 = true -- 514
					else -- 514
						____temp_36 = parts[2] == "1" -- 514
					end -- 514
					local ____temp_38 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 515
					local ____temp_39 = parts[4] == "1" -- 516
					local ____temp_37 -- 517
					if parts[5] == "1" then -- 517
						____temp_37 = true -- 517
					else -- 517
						____temp_37 = nil -- 517
					end -- 517
					____storyRun_props_40[pid] = {broken = ____temp_36, hp = ____temp_38, wedge = ____temp_39, revealed = ____temp_37} -- 513
				end -- 513
				k = k + 1 -- 509
			end -- 509
		end -- 509
	end -- 509
	local stTalents = createStoryTalents(s.seed) -- 522
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 522
		stTalents.randomState = s.talentSeed -- 524
	end -- 524
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 524
		stTalents.attempt = s.escortAttempt -- 527
	end -- 527
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 527
		stTalents.variant = s.escortVariant -- 530
	end -- 530
	stTalents.deferred = s.talentDeferred == true -- 532
	stTalents.room = s.talentRoom or "" -- 533
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 533
		do -- 533
			k = 0 -- 535
			while k < #s.talentRanks do -- 535
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 536
				local ____temp_41 -- 537
				if parts[1] ~= nil then -- 537
					____temp_41 = normalizeLegacyTalent(parts[1]) -- 537
				else -- 537
					____temp_41 = nil -- 537
				end -- 537
				local norm = ____temp_41 -- 537
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 538
				if norm ~= nil and rk > 0 then -- 538
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 540
				end -- 540
				k = k + 1 -- 535
			end -- 535
		end -- 535
	else -- 535
		stTalents.ranks.vitality = s.talentVitality or 0 -- 545
		stTalents.ranks.focus = s.talentReload or 0 -- 546
		stTalents.ranks.guard = s.talentGuard or 0 -- 547
		stTalents.ranks.salvage = s.talentCraft or 0 -- 548
	end -- 548
	if s.talentOffers ~= nil then -- 548
		do -- 548
			k = 0 -- 551
			while k < #s.talentOffers do -- 551
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 552
				if norm ~= nil then -- 552
					local ____stTalents_offers_42 = stTalents.offers -- 552
					____stTalents_offers_42[#____stTalents_offers_42 + 1] = norm -- 554
				end -- 554
				k = k + 1 -- 551
			end -- 551
		end -- 551
	end -- 551
	storyRun.story.talents = stTalents -- 558
	current = idx -- 559
	clock:reset() -- 560
	if fe ~= nil then -- 560
		fe.screen = "play" -- 562
	end -- 562
	play = nil -- 564
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 565
	local cur = play -- 566
	if cur ~= nil then -- 566
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 566
			cur.cartAxle = s.cartAxle -- 569
			cur.cartDocked = s.cartDocked -- 570
		end -- 570
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 570
			cur.phase = "prologue-wake" -- 579
		end -- 579
		if cur.room.key == "gate" then -- 579
			cur:restoreGateSession(s) -- 582
		end -- 582
		if cur.room.key == "village" then -- 582
			if s.hasBottle == true then -- 582
				cur.hasBottle = true -- 585
			end -- 585
			if s.villagePassed == true then -- 585
				cur.passed = true -- 586
			end -- 586
		end -- 586
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 586
			cur.carryOn = true -- 590
			storyRun.story.carry = true -- 591
		end -- 591
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase) -- 593
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then -- 593
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth) -- 595
		end -- 595
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not (cur.room.key == "gate" and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then -- 595
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth) -- 600
		end -- 600
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then -- 600
			cur:restoreBracedShield(s.bracedShieldHp) -- 603
		end -- 603
		cur:protectResumeNpcOverlap() -- 605
		cur.cam.x = cur.player.x -- 606
		cur.cam.y = cur.player.y + 46 -- 607
		if fe ~= nil then -- 607
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH) -- 608
		end -- 608
	end -- 608
	return play -- 610
end -- 610
function flushProfile() -- 947
	local cur = play -- 948
	if cur ~= nil and cur.archiveDirty then -- 948
		cur.archiveDirty = false -- 950
		markProfilePending(profile) -- 951
	end -- 951
	local ok = flushSaveProfile() -- 953
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 954
	if not ok and cur ~= nil then -- 954
		cur.archiveDirty = true -- 956
	end -- 956
	if fe ~= nil then -- 956
		fe.menus:setArchiveState(profile) -- 958
	end -- 958
	return ok -- 959
end -- 959
function flushProfileOnFrame() -- 962
	if profilePending() and appClock < profileRetryAt then -- 962
		return false -- 963
	end -- 963
	return flushProfile() -- 964
end -- 964
function clearFinishedAutosave(p) -- 967
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 967
		return -- 969
	end -- 969
	if hasSessionSave() then -- 969
		if not clearSession() then -- 969
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 972
			return -- 973
		end -- 973
		if fe ~= nil then -- 973
			fe.menus:refreshSaveSlots() -- 975
		end -- 975
	end -- 975
	finishedAutosaveRetryAt = nil -- 977
end -- 977
function officialStartIndex() -- 981
	local mp = profile.museumPhase -- 982
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 983
	return inMuseum and math.max( -- 984
		0, -- 984
		roomIndexByKey("museum") -- 984
	) or 0 -- 984
end -- 984
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 987
	if roomKey == "gate" then -- 987
		if gatePreset == "injured" then -- 987
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 997
		end -- 997
		return -- 999
	end -- 999
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then -- 999
		targetRun.joined = true -- 1002
		return -- 1003
	end -- 1003
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1003
		targetRun.story.route = "child" -- 1007
		targetRun.story.settled = true -- 1008
		targetRun.story.countTick = 1440 -- 1009
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 1009
		targetRun.story.route = "soldier" -- 1012
		targetRun.story.settled = true -- 1013
		targetRun.joined = true -- 1014
		targetRun.story.handDone = true -- 1015
		targetRun.story.tied = true -- 1016
		local ____targetRun_story_85 = targetRun.story -- 1017
		targetRun.story.maxHpAtGate = 3 -- 1017
		____targetRun_story_85.hpAtGate = 3 -- 1017
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1017
			targetRun.story.carry = true -- 1019
		end -- 1019
		if roomKey == "escort4" or roomKey == "escort5" then -- 1019
			targetRun.inventory.wood = 2 -- 1022
			targetRun.inventory.bell = 1 -- 1023
		end -- 1023
		if roomKey == "escort3" then -- 1023
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1026
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1027
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1028
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1029
		end -- 1029
	end -- 1029
end -- 987
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset) -- 1034
	if source == nil then -- 1034
		source = "debug" -- 1036
	end -- 1036
	if fresh == nil then -- 1036
		fresh = false -- 1037
	end -- 1037
	current = idx -- 1042
	clock:reset() -- 1043
	if fe ~= nil then -- 1043
		fe.screen = "play" -- 1045
	end -- 1045
	play = nil -- 1047
	if fresh or source == "chapter" or storyRun == nil then -- 1047
		storyRun = createRun( -- 1050
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1050
			source, -- 1050
			profile -- 1050
		) -- 1050
		if fresh or source == "official" then -- 1050
			autosaveRetryAt = 0 -- 1052
			autosaveCooldown = 0 -- 1053
			runPlaySeconds = 0 -- 1054
			autosaveTimer = 0 -- 1055
			lastAutosaveSig = "" -- 1056
		end -- 1056
		if source == "chapter" then -- 1056
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1059
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1060
		end -- 1060
	else -- 1060
		storyRun.source = source -- 1063
	end -- 1063
	ensurePlay() -- 1065
	local firstPlay = play -- 1067
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 1067
		firstPlay.phase = "prologue-wake" -- 1070
	end -- 1070
	flushProfile() -- 1072
end -- 1072
function applySize() -- 1075
	if root == nil then -- 1075
		return -- 1077
	end -- 1077
	root.size = Size(viewW, viewH) -- 1079
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1080
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1081
	lastSafeSig = safeSigOf(stageVp.safe) -- 1082
	if input ~= nil then -- 1082
		input:setStageViewport(stageVp) -- 1084
	end -- 1084
	if fe ~= nil then -- 1084
		fe:setStagePlacement(stageVp) -- 1087
	end -- 1087
end -- 1087
function syncFrameAdapters(frameDt) -- 1091
	if input == nil then -- 1091
		return -- 1093
	end -- 1093
	local target = input.target -- 1095
	if not target.supportsTouch and not target.supportsGamepad then -- 1095
		return -- 1097
	end -- 1097
	local p = play -- 1099
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1100
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1101
		p, -- 1103
		stageVp.stageW, -- 1103
		stageVp.stageH, -- 1103
		input:isTouchMode() -- 1103
	) or ({}) -- 1103
	local isFs = false -- 1106
	if target:canToggleFullscreen() then -- 1106
		do -- 1106
			local function ____catch() -- 1106
				isFs = false -- 1111
			end -- 1111
			local ____try = pcall(function() -- 1111
				isFs = App.fullScreen -- 1109
			end) -- 1109
			if not ____try then -- 1109
				____catch() -- 1109
			end -- 1109
		end -- 1109
	end -- 1109
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1114
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait -- 1116
	local hudPauseBox = isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1117
	local ____input_119 = input -- 1122
	local ____input_syncFrame_120 = input.syncFrame -- 1122
	local ____stageVp_111 = stageVp -- 1123
	local ____temp_112 = fe ~= nil and fe.screen or "title" -- 1125
	local ____storyRun_113 = storyRun -- 1127
	local ____isPlayMode_90 -- 1128
	if isPlayMode then -- 1128
		____isPlayMode_90 = fe and fe.cam -- 1128
	else -- 1128
		____isPlayMode_90 = nil -- 1128
	end -- 1128
	local ____input_114 = input -- 1129
	local ____temp_91 -- 1130
	if fe ~= nil then -- 1130
		____temp_91 = fe.contract:isAssistHintsEnabled() -- 1130
	else -- 1130
		____temp_91 = true -- 1130
	end -- 1130
	local ____temp_92 -- 1131
	if fe ~= nil then -- 1131
		____temp_92 = fe.audio:isAllMuted() -- 1131
	else -- 1131
		____temp_92 = false -- 1131
	end -- 1131
	local ____isFs_115 = isFs -- 1132
	local ____storyTalentBoxes_116 = storyTalentBoxes -- 1133
	local ____temp_93 -- 1134
	if p and fe then -- 1134
		____temp_93 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1134
	else -- 1134
		____temp_93 = nil -- 1134
	end -- 1134
	local ____temp_117 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1135
	local ____temp_118 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1136
	local ____p_reloadOpen_102 -- 1137
	if p and p.reloadOpen then -- 1137
		____p_reloadOpen_102 = fe and fe:getReloadWheelLayout() -- 1137
	else -- 1137
		____p_reloadOpen_102 = nil -- 1137
	end -- 1137
	local ____p_craftBench_active_107 -- 1138
	if p and p.craftBench.active then -- 1138
		____p_craftBench_active_107 = fe and fe:getCraftBenchSelectedIndex() -- 1138
	else -- 1138
		____p_craftBench_active_107 = nil -- 1138
	end -- 1138
	local ____temp_110 = fe and fe.roguelikeUi:isLedgerOpen() -- 1139
	if ____temp_110 == nil then -- 1139
		____temp_110 = false -- 1139
	end -- 1139
	____input_syncFrame_120(____input_119, { -- 1122
		viewport = ____stageVp_111, -- 1123
		mode = 1, -- 1124
		screen = ____temp_112, -- 1125
		play = p, -- 1126
		run = ____storyRun_113, -- 1127
		cam = ____isPlayMode_90, -- 1128
		input = ____input_114, -- 1129
		assistHintsEnabled = ____temp_91, -- 1130
		isMuted = ____temp_92, -- 1131
		isFullscreen = ____isFs_115, -- 1132
		storyTalentBoxes = ____storyTalentBoxes_116, -- 1133
		escortDeathBoxes = ____temp_93, -- 1134
		ledgerBox = ____temp_117, -- 1135
		talentToggleBox = ____temp_118, -- 1136
		reloadWheelLayout = ____p_reloadOpen_102, -- 1137
		craftSelectedIdx = ____p_craftBench_active_107, -- 1138
		ledgerOpen = ____temp_110, -- 1139
		settingsOpen = settingsOpen, -- 1140
		hudPauseBox = hudPauseBox, -- 1141
		dt = frameDt -- 1142
	}) -- 1142
end -- 1142
function renderTouchOverlay() -- 1146
	if input ~= nil then -- 1146
		input:renderOverlay() -- 1147
	end -- 1147
end -- 1147
function tick(frameDt) -- 1150
	appClock = appClock + math.min( -- 1151
		0.05, -- 1151
		math.max(0, frameDt) -- 1151
	) -- 1151
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1152
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1153
	if w ~= viewW or h ~= viewH then -- 1153
		viewW = w -- 1155
		viewH = h -- 1156
		applySize() -- 1157
	elseif isMobilePlatform() then -- 1157
		safeProbeTimer = safeProbeTimer + math.min( -- 1160
			0.1, -- 1160
			math.max(0, frameDt) -- 1160
		) -- 1160
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1160
			safeProbeTimer = 0 -- 1162
			refreshViewportIfSafeChanged() -- 1163
		end -- 1163
	end -- 1163
	if input == nil then -- 1163
		return -- 1167
	end -- 1167
	local prevInputMode = input.inputMode -- 1169
	syncFrameAdapters(frameDt) -- 1170
	input:update(frameDt) -- 1171
	if input.inputMode ~= prevInputMode then -- 1171
		syncFrameAdapters(0) -- 1174
	end -- 1174
	if input.userInteracted then -- 1174
		onFirstUserGesture() -- 1178
	end -- 1178
	if pendingWinSizeSaveTimer > 0 then -- 1178
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1181
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1181
			do -- 1181
				pcall(function() -- 1181
					if not App.fullScreen then -- 1181
						local ws = App.winSize -- 1185
						if ws.width >= 640 and ws.height >= 360 then -- 1185
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1187
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1188
							saveControlSettings(input.settings) -- 1189
						end -- 1189
					end -- 1189
				end) -- 1189
			end -- 1189
		end -- 1189
	end -- 1189
	if input.muteTogglePressed and fe ~= nil then -- 1189
		input.muteTogglePressed = false -- 1198
		local muted = fe.audio:toggleAllMuted() -- 1199
		input.settings.muted = muted -- 1200
		saveControlSettings(input.settings) -- 1201
	end -- 1201
	if input.fullscreenTogglePressed then -- 1201
		input.fullscreenTogglePressed = false -- 1204
		toggleFullscreen() -- 1205
	end -- 1205
	syncPowerMode() -- 1207
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1207
		startupNoticeShown = true -- 1209
		local rel = getReleaseConfig() -- 1210
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1210
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1212
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1212
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1214
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1214
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1216
		end -- 1216
	end -- 1216
	if input.artifactTogglePressed then -- 1216
		input.artifactTogglePressed = false -- 1220
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1220
			play:toggleArtifactWeapon() -- 1223
		end -- 1223
	end -- 1223
	if input.bottleCanceled and play ~= nil then -- 1223
		input.bottleCanceled = false -- 1227
		play:cancelBottleAim(input) -- 1228
	end -- 1228
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1228
		if fe:canPickStoryTalent(play) then -- 1228
			play:chooseTalent(input.pickRoom - 1) -- 1235
		end -- 1235
	end -- 1235
	input.pickRoom = 0 -- 1238
	tickFrontend(frameDt) -- 1239
	renderTouchOverlay() -- 1240
end -- 1240
function registerPlay() -- 1244
	local reg = _G.package.loaded -- 1245
	reg["watch.play"] = play -- 1246
	reg["watch.room"] = ROOMS[current + 1].key -- 1247
end -- 1247
function ensurePlay(resume) -- 1251
	if storyRun == nil then -- 1251
		storyRun = createRun(20261124, "debug", profile) -- 1255
	end -- 1255
	finishedAutosaveRetryAt = 0 -- 1257
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1258
	registerPlay() -- 1259
	clock:reset() -- 1260
	if fe ~= nil then -- 1260
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1262
	end -- 1262
end -- 1262
function applyRoomTransition(p) -- 1267
	if p.wantRoom == "" then -- 1267
		return false -- 1269
	end -- 1269
	local key = p.wantRoom -- 1271
	p.wantRoom = "" -- 1272
	local idx = roomIndexByKey(key) -- 1273
	if idx < 0 then -- 1273
		return false -- 1275
	end -- 1275
	local profileSaved = flushProfile() -- 1280
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1280
		p.restartStory = false -- 1282
		if fe ~= nil then -- 1282
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1284
			fe.screen = "epilogue" -- 1285
		end -- 1285
		if input ~= nil then -- 1285
			input:clearTransient(true) -- 1287
		end -- 1287
		return true -- 1288
	end -- 1288
	local leaving = p:drainEvents() -- 1290
	if p.restartStory then -- 1290
		local nextSource = storyRun and storyRun.source or "debug" -- 1292
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1293
		storyRun = createRun(nextSeed, nextSource, profile) -- 1294
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1294
		storyRun.story.hp = storyRun.story.maxHp -- 1297
	end -- 1297
	current = idx -- 1299
	trimUnusedCache() -- 1300
	ensurePlay() -- 1301
	local fresh = play -- 1302
	if fresh ~= nil then -- 1302
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1302
			fresh.phase = "prologue-wake" -- 1305
		end -- 1305
		fresh:adoptEvents(leaving) -- 1307
	end -- 1307
	if not p.restartStory then -- 1307
		saveCurrentSession() -- 1310
	end -- 1310
	clock:reset() -- 1312
	return true -- 1313
end -- 1313
function tickFrontend(frameDt) -- 1316
	if fe == nil or input == nil then -- 1316
		return -- 1318
	end -- 1318
	if fe.screen ~= "play" then -- 1318
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1323
		local ____profilePending_result_133 -- 1324
		if profilePending() then -- 1324
			____profilePending_result_133 = flushProfileOnFrame() -- 1324
		else -- 1324
			____profilePending_result_133 = retryCleanup -- 1324
		end -- 1324
		local resumeCleanup = ____profilePending_result_133 -- 1324
		if resumeCleanup and play ~= nil then -- 1324
			clearFinishedAutosave(play) -- 1326
		end -- 1326
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1328
		input:consumeEdges() -- 1329
		if act.type == "splashDone" then -- 1329
			fe.menus:resetInput() -- 1331
			fe.screen = "title" -- 1332
		elseif act.type == "continue" then -- 1332
			if continueOfficialStory() == nil then -- 1332
				fe:showToast("读取存档失败", 2.2) -- 1335
			end -- 1335
		elseif act.type == "start" or act.type == "replayStory" then -- 1335
			if clearSessionForRestart() then -- 1335
				enterPlayRoom( -- 1338
					officialStartIndex(), -- 1338
					"official", -- 1338
					true -- 1338
				) -- 1338
			end -- 1338
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1338
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1338
				fe.menus:confirmUnsavedExit(act) -- 1341
			else -- 1341
				enterPlayRoom( -- 1343
					act.roomIndex, -- 1343
					"chapter", -- 1343
					false, -- 1343
					nil, -- 1343
					act.route, -- 1343
					act.gatePreset -- 1343
				) -- 1343
			end -- 1343
		elseif act.type == "openChapters" then -- 1343
			fe.menus:setArchiveState(profile) -- 1346
			fe.menus:refreshSaveSlots() -- 1347
			fe.menus:openChapters() -- 1348
			fe.screen = "chapters" -- 1349
		elseif act.type == "openControls" then -- 1349
			fe.menus:resetInput() -- 1351
			fe.screen = "controls" -- 1352
		elseif act.type == "openSaves" then -- 1352
			fe.menus:openSaves(false) -- 1354
			fe.screen = "saves" -- 1355
		elseif act.type == "openSettings" then -- 1355
			fe.menus:openSettings() -- 1357
			fe.screen = "settings" -- 1358
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1358
			if loadOfficialSlot(act.slot) ~= nil then -- 1358
				fe:showToast( -- 1361
					"已读取" .. slotDisplayName(act.slot), -- 1361
					2 -- 1361
				) -- 1361
			else -- 1361
				fe:showToast("读取存档失败", 2.2) -- 1363
			end -- 1363
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1363
			deleteSaveSlotById(act.slot) -- 1366
		elseif act.type == "openHistory" then -- 1366
			fe.menus:openHistory(true) -- 1368
			fe.screen = "history" -- 1369
		elseif act.type == "backEpilogue" then -- 1369
			fe.menus:resetInput() -- 1371
			fe.screen = "epilogue" -- 1372
		elseif act.type == "backTitle" then -- 1372
			fe.menus:resetInput() -- 1374
			fe.screen = "title" -- 1375
		elseif act.type == "backPause" then -- 1375
			fe.menus:resetInput() -- 1377
			fe.screen = "play" -- 1378
		elseif act.type == "quit" then -- 1378
			quitGame() -- 1380
		end -- 1380
		return -- 1382
	end -- 1382
	if play == nil then -- 1382
		ensurePlay() -- 1387
	end -- 1387
	if play == nil then -- 1387
		return -- 1390
	end -- 1390
	local p = play -- 1392
	p.aimX = input.mx -- 1394
	p.aimY = input.my -- 1395
	local zoneTap = input.touchZoneTap -- 1397
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1397
		input.touchZoneTap = "" -- 1398
	end -- 1398
	if not p.paused and zoneTap ~= "" then -- 1398
		if zoneTap == "tactical:use" then -- 1398
			p:useTacticalItem() -- 1403
			input.fire.pressed = false -- 1404
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1404
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1406
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1406
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1408
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1408
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1410
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1410
			fe.roguelikeUi:closeLedger() -- 1412
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1413
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1413
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1415
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1415
			fe:confirmCraftBenchFromTouch(p) -- 1417
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1417
			local cIdx = __TS__ParseInt( -- 1419
				string.sub(zoneTap, 12), -- 1419
				10 -- 1419
			) -- 1419
			if cIdx >= 0 then -- 1419
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1421
			end -- 1421
		end -- 1421
	end -- 1421
	if not p.paused and p.escortFailed then -- 1421
		local deathAction = "" -- 1428
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1428
			deathAction = "retry" -- 1430
		elseif zoneTap == "escort:title" then -- 1430
			deathAction = "title" -- 1432
		else -- 1432
			if input.navLeft or input.navPrevTab then -- 1432
				fe.roguelikeUi.deathSelected = 0 -- 1435
			elseif input.navRight or input.navNextTab then -- 1435
				fe.roguelikeUi.deathSelected = 1 -- 1437
			end -- 1437
			if input.pause.pressed or input.navBack then -- 1437
				deathAction = "title" -- 1440
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1440
				deathAction = "retry" -- 1442
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1442
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1444
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1444
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1447
			end -- 1447
		end -- 1447
		if deathAction == "retry" then -- 1447
			input:consumeEdges() -- 1451
			p:confirmEscortRestart() -- 1452
			applyRoomTransition(p) -- 1453
			return -- 1454
		end -- 1454
		if deathAction == "title" then -- 1454
			input:consumeEdges() -- 1457
			fe.audio:stopRoomTransient() -- 1458
			fe.menus:resetInput() -- 1459
			fe.screen = "title" -- 1460
			input:clearTransient(true) -- 1461
			return -- 1462
		end -- 1462
		input.pause.pressed = false -- 1464
		input.retry.pressed = false -- 1465
		input.fire.pressed = false -- 1466
	end -- 1466
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1466
		clock:reset() -- 1470
		fe:renderPlay( -- 1471
			frameDt, -- 1471
			p, -- 1471
			input, -- 1471
			stageVp.stageW, -- 1471
			stageVp.stageH -- 1471
		) -- 1471
		input:consumeEdges() -- 1472
		return -- 1473
	end -- 1473
	local offers = p:getStoryTalentOffers() -- 1476
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1476
		if fe.hud.talentSelected >= #offers then -- 1476
			fe.hud.talentSelected = 0 -- 1479
		end -- 1479
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1479
			local idx = __TS__ParseInt( -- 1482
				string.sub(zoneTap, 8), -- 1482
				10 -- 1482
			) -- 1482
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1482
				fe.hud.talentSelected = idx -- 1484
				input.fire.pressed = false -- 1485
			end -- 1485
		else -- 1485
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1488
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1491
			if totalDelta ~= 0 then -- 1491
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1493
				input.talentDelta = 0 -- 1494
			end -- 1494
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1494
				p:chooseTalent(fe.hud.talentSelected) -- 1497
				input.talentConfirm = false -- 1498
				input.fire.pressed = false -- 1499
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1499
				input.fire.pressed = false -- 1502
			end -- 1502
		end -- 1502
	end -- 1502
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1502
		if input.navConfirm then -- 1502
			input.interact.pressed = true -- 1510
		end -- 1510
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1512
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1512
			local profileSaved = flushProfile() -- 1514
			if profileSaved then -- 1514
				clearFinishedAutosave(p) -- 1515
			end -- 1515
			fe.audio:stopRoomTransient() -- 1516
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1517
			fe.screen = "epilogue" -- 1521
			input:clearTransient(true) -- 1522
			input:consumeEdges() -- 1523
			return -- 1524
		end -- 1524
	end -- 1524
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1524
		p:closeCraftBench() -- 1529
		input:consumeEdges() -- 1530
		return -- 1531
	end -- 1531
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1531
		input.pause.pressed = true -- 1534
		input.fire.pressed = false -- 1535
		input.fire.held = false -- 1536
		input.uiPressed = false -- 1537
	end -- 1537
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1537
		p.paused = true -- 1540
		p:cancelBottleAim(input) -- 1541
		saveCurrentSession() -- 1542
		fe.menus:openPause() -- 1543
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1544
		input:clearTransient(true) -- 1545
		input:consumeEdges() -- 1546
	end -- 1546
	if p.paused then -- 1546
		clock:reset() -- 1551
		local pauseAct = fe:renderPlay( -- 1552
			frameDt, -- 1552
			p, -- 1552
			input, -- 1552
			stageVp.stageW, -- 1552
			stageVp.stageH -- 1552
		) -- 1552
		input:consumeEdges() -- 1553
		if pauseAct.type == "resume" then -- 1553
			p.paused = false -- 1555
		elseif pauseAct.type == "retry" then -- 1555
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1555
				p:restartEscortRun() -- 1558
				applyRoomTransition(p) -- 1559
			else -- 1559
				resetGateHpBeforeRetry(p) -- 1561
				ensurePlay({checkpoint = p.checkpoint}) -- 1562
			end -- 1562
		elseif pauseAct.type == "openChapters" then -- 1562
			fe.audio:stopRoomTransient() -- 1565
			fe.audio:setPaused(false) -- 1566
			fe.menus:setArchiveState(profile) -- 1567
			fe.menus:refreshSaveSlots() -- 1568
			fe.menus:openChapters(current, p.storyRoute) -- 1569
			fe.screen = "chapters" -- 1570
		elseif pauseAct.type == "toggleFullscreen" then -- 1570
			toggleFullscreen() -- 1572
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1572
			saveToManualSlot(pauseAct.slot) -- 1574
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1574
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1574
				fe:showToast( -- 1577
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1577
					2 -- 1577
				) -- 1577
			else -- 1577
				fe:showToast("读取存档失败", 2.2) -- 1579
			end -- 1579
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1579
			deleteSaveSlotById(pauseAct.slot) -- 1582
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1582
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1582
				fe.menus:confirmUnsavedExit(pauseAct) -- 1585
			elseif pauseAct.type == "quit" then -- 1585
				quitGame(false) -- 1587
			else -- 1587
				fe.menus:refreshSaveSlots() -- 1589
				fe.audio:stopRoomTransient() -- 1590
				trimUnusedCache() -- 1591
				fe.menus:resetInput() -- 1592
				fe.screen = "title" -- 1593
			end -- 1593
		end -- 1593
		return -- 1596
	end -- 1596
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1599
	local inCutscene = isCutsceneBlockingPlay(p) or p.room.key == "prologue" and p.phase == "prologue-escape" or p.room.key == "gate" and p.phase == "gate-wait" -- 1600
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1600
		input:consumeEdges() -- 1604
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1604
			p:restartEscortRun() -- 1607
			applyRoomTransition(p) -- 1608
		else -- 1608
			resetGateHpBeforeRetry(p) -- 1611
			ensurePlay({checkpoint = p.checkpoint}) -- 1612
		end -- 1612
		return -- 1614
	end -- 1614
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1617
	if worldPromptClick == "tap" then -- 1617
		input.interact.pressed = true -- 1619
		input.interact.held = true -- 1620
		input.frameInteractPressed = true -- 1621
		input.fire.pressed = false -- 1622
		input.fire.held = false -- 1623
	elseif worldPromptClick == "hold" then -- 1623
		if input.uiPressed or input.fire.pressed then -- 1623
			input.interact.pressed = true -- 1626
			input.frameInteractPressed = true -- 1627
		end -- 1627
		input.interact.held = true -- 1629
		input.fire.pressed = false -- 1630
		input.fire.held = false -- 1631
	end -- 1631
	local steps = clock:advance(frameDt) -- 1634
	local i = 0 -- 1635
	do -- 1635
		i = 0 -- 1636
		while i < steps do -- 1636
			input:beginStep(i == 0) -- 1637
			p:update(STEP, input) -- 1638
			input:endStep() -- 1639
			if p.wantRoom ~= "" then -- 1639
				break -- 1641
			end -- 1641
			i = i + 1 -- 1636
		end -- 1636
	end -- 1636
	if applyRoomTransition(p) then -- 1636
		return -- 1647
	end -- 1647
	local profileSaved = flushProfileOnFrame() -- 1651
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1651
		runPlaySeconds = runPlaySeconds + math.min( -- 1653
			0.1, -- 1653
			math.max(0, frameDt) -- 1653
		) -- 1653
		autosaveTimer = autosaveTimer + math.min( -- 1654
			0.1, -- 1654
			math.max(0, frameDt) -- 1654
		) -- 1654
		if autosaveCooldown > 0 then -- 1654
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1656
		end -- 1656
	end -- 1656
	if p.run.finished then -- 1656
		if profileSaved then -- 1656
			clearFinishedAutosave(p) -- 1660
		end -- 1660
	elseif p.sessionDirty then -- 1660
		if appClock >= autosaveRetryAt then -- 1660
			saveCurrentSession() -- 1662
		end -- 1662
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1662
		local sig = sessionMilestoneSignature(p) -- 1664
		if lastAutosaveSig == "" then -- 1664
			lastAutosaveSig = sig -- 1666
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1666
			saveCurrentSession() -- 1668
		end -- 1668
	end -- 1668
	fe:renderPlay( -- 1671
		frameDt, -- 1671
		p, -- 1671
		input, -- 1671
		stageVp.stageW, -- 1671
		stageVp.stageH -- 1671
	) -- 1671
end -- 1671
profile = emptySave() -- 34
profileStatus = "missing" -- 35
local profileDetail = "" -- 36
current = 0 -- 37
viewW = 0 -- 38
viewH = 0 -- 39
clock = __TS__New(StepClock) -- 43
stageVp = computeStageViewport(1280, 720) -- 44
audioUnlocked = false -- 46
appClock = 0 -- 47
local lastBackPressClock = -10 -- 48
runPlaySeconds = 0 -- 49
autosaveTimer = 0 -- 50
AUTOSAVE_INTERVAL_AFTER_WRITE = 2.5 -- 51
autosaveCooldown = 0 -- 52
autosaveRetryAt = 0 -- 53
profileRetryAt = 0 -- 54
finishedAutosaveRetryAt = 0 -- 56
lastAutosaveSig = "" -- 57
windowFocused = true -- 58
pendingWinSizeSaveTimer = -1 -- 60
startupNoticeShown = false -- 61
lastSafeSig = "" -- 62
safeProbeTimer = 0 -- 63
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 64
local function isReleaseBuild() -- 99
	return isReleaseMode() -- 100
end -- 99
local function handleBackButton() -- 189
	if fe == nil then -- 189
		return -- 191
	end -- 191
	if fe.screen == "splash" then -- 191
		fe.menus:resetSplash() -- 194
		fe.screen = "title" -- 195
		fe.menus:resetInput() -- 196
		return -- 197
	end -- 197
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 197
		fe.menus:triggerBack() -- 200
		return -- 201
	end -- 201
	if fe.screen == "title" then -- 201
		if not canQuitApp() then -- 201
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 205
			return -- 206
		end -- 206
		if appClock - lastBackPressClock <= 2 then -- 206
			quitGame() -- 209
		else -- 209
			lastBackPressClock = appClock -- 211
			fe:showToast("再按一次返回退出游戏", 2) -- 212
		end -- 212
		return -- 214
	end -- 214
	if fe.screen == "play" and play ~= nil then -- 214
		if play.escortFailed then -- 214
			fe.audio:stopRoomTransient() -- 218
			fe.menus:resetInput() -- 219
			fe.screen = "title" -- 220
			if input ~= nil then -- 220
				input:clearTransient(true) -- 221
			end -- 221
			return -- 222
		end -- 222
		if fe.roguelikeUi:isLedgerOpen() then -- 222
			fe.roguelikeUi:closeLedger() -- 225
			return -- 226
		end -- 226
		if play.paused then -- 226
			fe.menus:triggerBack() -- 229
			return -- 230
		end -- 230
		if play.craftBench.active then -- 230
			play:closeCraftBench() -- 233
			return -- 234
		end -- 234
		play.paused = true -- 236
		play:cancelBottleAim(input) -- 237
		saveCurrentSession() -- 238
		fe.menus:openPause() -- 239
		if input ~= nil then -- 239
			input:clearTransient(true) -- 240
		end -- 240
	end -- 240
end -- 189
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 249
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 251
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 251
		quitGame() -- 253
		return -- 254
	end -- 254
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 257
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 257
		fe.screen = "play" -- 259
	end -- 259
	if fe.screen == "splash" then -- 259
		fe.menus:resetSplash() -- 262
		fe.screen = "title" -- 263
		fe.menus:focusQuit("title") -- 264
		fe:showToast( -- 265
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 265
			2.6 -- 265
		) -- 265
		return -- 266
	end -- 266
	if fe.screen == "play" and play ~= nil then -- 266
		if fe.roguelikeUi:isLedgerOpen() then -- 266
			fe.roguelikeUi:closeLedger() -- 270
		end -- 270
		if not play.paused then -- 270
			if play.craftBench.active then -- 270
				play:closeCraftBench() -- 274
			end -- 274
			play.paused = true -- 276
			play:cancelBottleAim(input) -- 277
			local saved = saveCurrentSession() -- 278
			fe.menus:openPause() -- 279
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 280
			if input ~= nil then -- 280
				input:clearTransient(true) -- 281
			end -- 281
			syncPowerMode() -- 282
			fe:showToast( -- 283
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 283
				3 -- 283
			) -- 283
			return -- 284
		end -- 284
		fe.menus:focusQuit("play") -- 286
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 287
		fe:showToast( -- 288
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 288
			2.6 -- 288
		) -- 288
		return -- 289
	end -- 289
	if fe.screen == "title" then -- 289
		fe.menus:focusQuit("title") -- 292
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 293
		fe:showToast( -- 294
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 294
			2.6 -- 294
		) -- 294
		return -- 295
	end -- 295
	fe.screen = "title" -- 297
	fe.menus:focusQuit("title") -- 298
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 299
	fe:showToast( -- 300
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 300
		2.6 -- 300
	) -- 300
end -- 249
function ____exports.start(parent, _initialMode, startScreen) -- 613
	if _initialMode == nil then -- 613
		_initialMode = 1 -- 613
	end -- 613
	if startScreen == nil then -- 613
		startScreen = "title" -- 613
	end -- 613
	root = parent -- 614
	local loaded = loadSave() -- 618
	profile = loaded.state -- 619
	profileStatus = loaded.status -- 620
	profileDetail = loaded.detail -- 621
	fe = __TS__New(WatchFrontend, parent) -- 622
	fe.screen = startScreen -- 623
	if startScreen == "splash" then -- 623
		fe.menus:resetSplash() -- 625
	end -- 625
	fe.menus:setArchiveState(profile) -- 627
	fe.menus:refreshSaveSlots() -- 628
	fe:setVisible(true) -- 629
	input = __TS__New(Input) -- 631
	fe.audio:applyUserVolumes(input.settings) -- 632
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 633
	if input.settings.muted then -- 633
		fe.audio:setAllMuted(true) -- 635
	end -- 635
	fe.menus.onToggleFullscreen = function() -- 637
		toggleFullscreen() -- 638
	end -- 637
	fe.menus.onViewportSettingsChanged = function() -- 640
		applySize() -- 641
	end -- 640
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 640
		do -- 640
			pcall(function() -- 640
				if input.settings.fullscreen then -- 640
					if not App.fullScreen then -- 640
						App.fullScreen = true -- 648
					end -- 648
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 648
					local curSize = App.winSize -- 651
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 651
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 654
					end -- 654
				end -- 654
			end) -- 654
		end -- 654
	end -- 654
	windowFocused = true -- 661
	lastAppliedIdle = nil -- 662
	startupNoticeShown = false -- 663
	syncPowerMode() -- 664
	input:attach( -- 665
		parent, -- 665
		{ -- 665
			onFirstUserGesture = function() -- 666
				onFirstUserGesture() -- 667
			end, -- 666
			onToggleFullscreen = function() -- 669
				toggleFullscreen() -- 670
			end, -- 669
			onKeyDownEvent = function(____, key) -- 672
				if input == nil then -- 672
					return -- 674
				end -- 674
				local kbmActive = input:isKbmMode() -- 676
				local modeLocked = input:isModeLocked() -- 677
				local allowKbmGameplay = kbmActive or not modeLocked -- 678
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 679
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 680
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 680
					if not allowKbmGameplay then -- 680
						return -- 685
					end -- 685
					if key == "1" or key == "2" or key == "3" then -- 685
						input:requestPickRoom(__TS__Number(key)) -- 688
						return -- 689
					end -- 689
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 689
						play:toggleArtifactWeapon() -- 692
						return -- 693
					end -- 693
				end -- 693
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 693
					if allowKbmGameplay then -- 693
						fe.menus:onKeyEvent(key) -- 698
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 698
						fe.menus:onKeyEvent(key) -- 703
					end -- 703
				end -- 703
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 703
					if key == "E" then -- 703
						input.interact.pressed = true -- 708
					elseif key == "Space" then -- 708
						input.jump.pressed = true -- 710
					elseif key == "Escape" then -- 710
						input.pause.pressed = true -- 712
					end -- 712
				end -- 712
			end -- 672
		} -- 672
	) -- 672
	parent:gslot( -- 719
		"AppChange", -- 719
		function(settingName) -- 719
			if settingName == "Size" then -- 719
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 721
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 722
				if curW > 0 and curH > 0 then -- 722
					viewW = curW -- 724
					viewH = curH -- 725
					applySize() -- 726
				end -- 726
				if input ~= nil and isDesktopNative() then -- 726
					pendingWinSizeSaveTimer = 0.45 -- 729
				end -- 729
				return -- 731
			end -- 731
			if input == nil or not isDesktopNative() then -- 731
				return -- 734
			end -- 734
			if settingName == "FullScreen" then -- 734
				do -- 734
					pcall(function() -- 734
						input.settings.fullscreen = App.fullScreen -- 738
						saveControlSettings(input.settings) -- 739
					end) -- 739
				end -- 739
			end -- 739
		end -- 719
	) -- 719
	parent:gslot( -- 747
		"AppEvent", -- 747
		function(eventType, payload) -- 747
			if eventType == "BackButton" then -- 747
				handleBackButton() -- 749
				return -- 750
			end -- 750
			if eventType == "LowMemory" then -- 750
				trimUnusedCache() -- 753
				return -- 754
			end -- 754
			if eventType == "WindowClose" then -- 754
				handleWindowClose(type(payload) == "number" and payload or nil) -- 757
				return -- 758
			end -- 758
			if eventType == "Quit" or eventType == "Shutdown" then -- 758
				flushProfile() -- 761
				saveCurrentSession() -- 762
				if input ~= nil then -- 762
					input:clearTransient(false) -- 763
				end -- 763
				return -- 764
			end -- 764
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 764
				windowFocused = false -- 767
				if play ~= nil and play.craftBench.active then -- 767
					play:closeCraftBench() -- 769
				end -- 769
				flushProfile() -- 771
				saveCurrentSession() -- 772
				if input ~= nil then -- 772
					input:clearTransient(true) -- 773
				end -- 773
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 773
					play.paused = true -- 775
					play:cancelBottleAim(input) -- 776
					fe.menus:openPause() -- 777
				end -- 777
				if fe ~= nil then -- 777
					fe.audio:setPaused(true) -- 780
				end -- 780
				syncPowerMode() -- 782
				return -- 783
			end -- 783
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 783
				windowFocused = true -- 786
				if fe ~= nil then -- 786
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 788
					fe.audio:setPaused(paused) -- 789
				end -- 789
				syncPowerMode() -- 791
				if isMobilePlatform() then -- 791
					safeProbeTimer = 0 -- 793
					refreshViewportIfSafeChanged() -- 794
				end -- 794
			end -- 794
		end -- 747
	) -- 747
	viewW = View.size.width -- 799
	viewH = View.size.height -- 800
	applySize() -- 801
	local reg = _G.package.loaded -- 804
	reg["watch.input"] = input -- 805
	reg["watch.touch"] = input:getTouchRouter() -- 806
	reg["watch.gamepad"] = input:getGamepadRouter() -- 807
	reg["watch.fe"] = { -- 808
		setScreen = function(sc) -- 809
			if fe == nil then -- 809
				return -- 811
			end -- 811
			clock:reset() -- 813
			fe.screen = sc -- 814
			if sc == "splash" then -- 814
				fe.menus:resetSplash() -- 816
			elseif sc == "chapters" then -- 816
				fe.menus:setArchiveState(profile) -- 818
				fe.menus:openChapters() -- 819
			elseif sc == "epilogue" then -- 819
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 821
			elseif sc == "history" then -- 821
				fe.menus:openHistory(false) -- 826
			else -- 826
				fe.menus:resetInput() -- 828
			end -- 828
			if sc == "play" then -- 828
				ensurePlay() -- 831
			end -- 831
		end, -- 809
		jumpRoom = function(keyOrIdx) -- 834
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 835
			if idx >= 0 and idx < #ROOMS then -- 835
				enterPlayRoom(idx, "debug") -- 837
			end -- 837
		end, -- 834
		getPlay = function() return play end, -- 840
		getFrontend = function() return fe end, -- 841
		startStory = function(seed) -- 843
			enterPlayRoom( -- 844
				officialStartIndex(), -- 844
				"official", -- 844
				true, -- 844
				seed -- 844
			) -- 844
			return play -- 845
		end, -- 843
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 848
			enterPlayRoom( -- 849
				idx, -- 849
				"chapter", -- 849
				false, -- 849
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 849
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 850
				gatePreset -- 850
			) -- 850
			return play -- 851
		end, -- 848
		getStoryRun = function() return storyRun end, -- 853
		getProfilePending = function() return profilePending() end, -- 854
		flushProfileNow = function() return flushProfile() end, -- 855
		getProfile = function() return profile end, -- 857
		getProfileStatus = function() return profileStatus end, -- 858
		getProfileDetail = function() return profileDetail end, -- 859
		useTestSave = function(name) -- 860
			setSaveFile(name) -- 861
			setSessionFile(name == "" and "" or name .. ".session") -- 862
			clearProfilePending() -- 863
			local loaded = loadSave() -- 864
			profile = loaded.state -- 865
			profileStatus = loaded.status -- 866
			profileDetail = loaded.detail -- 867
			if fe ~= nil then -- 867
				fe.menus:setArchiveState(profile) -- 868
			end -- 868
			if fe ~= nil then -- 868
				fe.menus:refreshSaveSlots() -- 869
			end -- 869
		end, -- 860
		useTestSession = function(name) -- 871
			setSessionFile(name) -- 872
			if fe ~= nil then -- 872
				fe.menus:refreshSaveSlots() -- 873
			end -- 873
		end, -- 871
		getSessionFile = getSessionFile, -- 875
		hasSessionSave = hasSessionSave, -- 876
		saveSessionNow = function() return saveCurrentSession() end, -- 877
		clearSessionNow = function() -- 878
			local ok = clearSession() -- 879
			if fe ~= nil then -- 879
				fe.menus:refreshSaveSlots() -- 880
			end -- 880
			return ok -- 881
		end, -- 878
		continueStory = function() return continueOfficialStory() end, -- 883
		listSaveSlots = function() return listSaveSlots() end, -- 884
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 885
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 886
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 887
		canSaveSession = function() return canSaveSession() end, -- 888
		saveNow = function() return saveSave(profile) end, -- 889
		getSaveFile = getSaveFile, -- 890
		isRelease = function() return isReleaseBuild() end, -- 891
		getReleaseVersion = function() -- 892
			local ____opt_59 = getReleaseConfig() -- 892
			return ____opt_59 and ____opt_59.version or "dev" -- 892
		end, -- 892
		toggleFullscreen = function() return toggleFullscreen() end, -- 893
		quitGame = function() return quitGame() end, -- 894
		handleBackButton = function() return handleBackButton() end, -- 895
		getViewport = function() return stageVp end, -- 896
		getTargetId = function() return getActiveTarget().id end, -- 897
		getTouchController = function() return input and input:getTouchControls() end, -- 898
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 899
		getGamepad = function() return input and input:getGamepadRouter() end, -- 900
		setGamepadSim = function(state) -- 901
			if input ~= nil then -- 901
				input:setGamepadSim(state) -- 902
			end -- 902
		end, -- 901
		injectTouch = function(phase, id, x, y, fromMouse) -- 904
			if input ~= nil then -- 904
				input:injectTouch( -- 905
					phase, -- 905
					id, -- 905
					x, -- 905
					y, -- 905
					fromMouse -- 905
				) -- 905
			end -- 905
		end, -- 904
		injectMouseEvent = function(phase, x, y, button) -- 907
			if input ~= nil then -- 907
				input:injectMouseEvent(phase, x, y, button) -- 908
			end -- 908
		end, -- 907
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 910
		setInputMode = function(m) -- 911
			if input ~= nil then -- 911
				input:setInputMode(m) -- 912
			end -- 912
		end, -- 911
		setModePref = function(pref) -- 914
			if input ~= nil then -- 914
				input:setModePref(pref) -- 915
			end -- 915
		end, -- 914
		applyViewportForTest = function(w, h) -- 917
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 917
				testViewportOverride = {w = w, h = h} -- 919
				viewW = w -- 920
				viewH = h -- 921
			else -- 921
				testViewportOverride = nil -- 923
				viewW = View.size.width -- 924
				viewH = View.size.height -- 925
			end -- 925
			applySize() -- 927
			return stageVp -- 928
		end, -- 917
		getToast = function() return fe and fe:getToastText() or "" end -- 930
	} -- 930
	if startScreen == "play" then -- 930
		ensurePlay() -- 934
	end -- 934
	parent:schedule(function(frameDt) -- 937
		tick(frameDt) -- 938
		return false -- 939
	end) -- 937
end -- 613
return ____exports -- 613