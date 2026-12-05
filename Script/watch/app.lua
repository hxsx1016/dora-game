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
	if roomKey == "prologue" or roomKey == "city_night" then -- 416
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" then -- 417
			return true -- 419
		end -- 419
	end -- 419
	if roomKey == "gate" or roomKey == "city_night" then -- 422
		if phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" then -- 423
			return true -- 425
		end -- 425
	end -- 425
	if roomKey == "tower" then -- 428
		return phase == "tower-given" -- 429
	end -- 429
	return false -- 431
end -- 431
function resetGateHpBeforeRetry(p) -- 434
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then -- 435
		local previewHp = p:getGatePreviewHp() -- 437
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp -- 438
	end -- 438
end -- 438
function continueOfficialStory() -- 442
	return loadOfficialSlot("auto") -- 443
end -- 443
function loadOfficialSlot(slot) -- 446
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 447
		play:confirmEscortRestart() -- 449
		applyRoomTransition(play) -- 450
		if fe ~= nil then -- 451
			fe.screen = "play" -- 451
		end -- 451
		return play -- 452
	end -- 452
	local res = loadSlot(slot) -- 454
	if res.status ~= "ok" or res.state == nil then -- 455
		if fe ~= nil then -- 456
			fe.menus:refreshSaveSlots() -- 456
		end -- 456
		return nil -- 457
	end -- 457
	local s = res.state -- 459
	local idx = roomIndexByKey(s.roomKey) -- 460
	if idx < 0 then -- 461
		return nil -- 462
	end -- 462
	autosaveRetryAt = 0 -- 464
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 465
	autosaveTimer = 0 -- 466
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 467
	lastAutosaveSig = "" -- 468
	storyRun = createRun(s.seed, "official", profile) -- 469
	storyRun.checkpoint = s.checkpoint -- 470
	storyRun.story.route = s.route -- 471
	storyRun.story.hp = s.hp -- 472
	storyRun.story.maxHp = s.maxHp -- 473
	storyRun.story.hpAtGate = s.hpAtGate -- 474
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 475
	storyRun.story.settled = s.settled -- 476
	storyRun.story.phase = s.phase -- 477
	storyRun.story.countTick = s.countTick -- 478
	storyRun.story.phaseTick = s.phaseTick -- 479
	storyRun.story.handTicks = s.handTicks -- 480
	storyRun.story.handDone = s.handDone -- 481
	storyRun.story.lineSaid = s.lineSaid -- 482
	storyRun.story.tied = s.tied -- 483
	storyRun.story.carry = s.carry -- 484
	storyRun.story.escortDone = s.escortDone -- 485
	storyRun.story.craftedWeapon = s.craftedWeapon -- 486
	storyRun.story.equippedWeapon = s.equippedWeapon -- 487
	storyRun.inventory.wood = s.wood -- 488
	storyRun.inventory.bell = s.bell -- 489
	storyRun.inventory.scrap = s.scrap -- 490
	storyRun.inventory.wedge = s.wedge -- 491
	storyRun.inventory.ammo = s.ammo -- 492
	storyRun.inventory.shield = s.shield -- 493
	storyRun.inventory.pass = s.pass -- 494
	storyRun.inventory.quickbelt = s.quickbelt -- 495
	local k = 0 -- 496
	do -- 496
		k = 0 -- 497
		while k < #s.taken do -- 497
			storyRun.taken[s.taken[k + 1]] = true -- 498
			k = k + 1 -- 497
		end -- 497
	end -- 497
	do -- 497
		k = 0 -- 500
		while k < #s.segments do -- 500
			storyRun.story.segments[s.segments[k + 1]] = true -- 501
			k = k + 1 -- 500
		end -- 500
	end -- 500
	if s.campaignRoute ~= nil then -- 503
		storyRun.route = s.campaignRoute -- 504
	end -- 504
	if s.joined ~= nil then -- 506
		storyRun.joined = s.joined -- 507
	end -- 507
	if s.c1Latch ~= nil then -- 509
		storyRun.c1Latch = s.c1Latch -- 510
	end -- 510
	if s.c2Latch ~= nil then -- 512
		storyRun.c2Latch = s.c2Latch -- 513
	end -- 513
	if s.props ~= nil then -- 515
		do -- 515
			k = 0 -- 516
			while k < #s.props do -- 516
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 517
				local pid = parts[1] -- 518
				if pid ~= nil and pid ~= "" then -- 519
					local ____storyRun_props_42 = storyRun.props -- 520
					local ____temp_38 -- 521
					if parts[2] == nil then -- 521
						____temp_38 = true -- 521
					else -- 521
						____temp_38 = parts[2] == "1" -- 521
					end -- 521
					local ____temp_40 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 522
					local ____temp_41 = parts[4] == "1" -- 523
					local ____temp_39 -- 524
					if parts[5] == "1" then -- 524
						____temp_39 = true -- 524
					else -- 524
						____temp_39 = nil -- 524
					end -- 524
					____storyRun_props_42[pid] = {broken = ____temp_38, hp = ____temp_40, wedge = ____temp_41, revealed = ____temp_39} -- 520
				end -- 520
				k = k + 1 -- 516
			end -- 516
		end -- 516
	end -- 516
	local stTalents = createStoryTalents(s.seed) -- 529
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 530
		stTalents.randomState = s.talentSeed -- 531
	end -- 531
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 533
		stTalents.attempt = s.escortAttempt -- 534
	end -- 534
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 536
		stTalents.variant = s.escortVariant -- 537
	end -- 537
	stTalents.deferred = s.talentDeferred == true -- 539
	stTalents.room = s.talentRoom or "" -- 540
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 541
		do -- 541
			k = 0 -- 542
			while k < #s.talentRanks do -- 542
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 543
				local ____temp_43 -- 544
				if parts[1] ~= nil then -- 544
					____temp_43 = normalizeLegacyTalent(parts[1]) -- 544
				else -- 544
					____temp_43 = nil -- 544
				end -- 544
				local norm = ____temp_43 -- 544
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 545
				if norm ~= nil and rk > 0 then -- 546
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 547
				end -- 547
				k = k + 1 -- 542
			end -- 542
		end -- 542
	else -- 542
		stTalents.ranks.vitality = s.talentVitality or 0 -- 552
		stTalents.ranks.focus = s.talentReload or 0 -- 553
		stTalents.ranks.guard = s.talentGuard or 0 -- 554
		stTalents.ranks.salvage = s.talentCraft or 0 -- 555
	end -- 555
	if s.talentOffers ~= nil then -- 557
		do -- 557
			k = 0 -- 558
			while k < #s.talentOffers do -- 558
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 559
				if norm ~= nil then -- 560
					local ____stTalents_offers_44 = stTalents.offers -- 561
					____stTalents_offers_44[#____stTalents_offers_44 + 1] = norm -- 561
				end -- 561
				k = k + 1 -- 558
			end -- 558
		end -- 558
	end -- 558
	storyRun.story.talents = stTalents -- 565
	current = idx -- 566
	clock:reset() -- 567
	if fe ~= nil then -- 568
		fe.screen = "play" -- 569
	end -- 569
	play = nil -- 571
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 572
	local cur = play -- 573
	if cur ~= nil then -- 574
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 575
			cur.cartAxle = s.cartAxle -- 576
			cur.cartDocked = s.cartDocked -- 577
		end -- 577
		if (cur.room.key == "prologue" or cur.room.key == "city_night") and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 580
			cur.phase = "prologue-wake" -- 586
		end -- 586
		if cur.room.key == "gate" or cur.room.key == "city_night" and (string.find(s.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 588
			cur:restoreGateSession(s) -- 589
		end -- 589
		if cur.room.key == "north_road" and s.playerX ~= nil then -- 591
			if s.playerX >= 760 then -- 592
				cur.northCarryDone = true -- 592
			end -- 592
			if s.playerX >= 2460 then -- 593
				cur.northBenchRestDone = true -- 593
			end -- 593
		end -- 593
		if cur.room.key == "village" then -- 595
			if s.hasBottle == true then -- 596
				cur.hasBottle = true -- 596
			end -- 596
			if s.villagePassed == true then -- 597
				cur.passed = true -- 597
			end -- 597
		end -- 597
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 600
			cur.carryOn = true -- 601
			storyRun.story.carry = true -- 602
		end -- 602
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase) -- 604
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then -- 605
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth) -- 606
		end -- 606
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not ((cur.room.key == "gate" or cur.room.key == "city_night") and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then -- 608
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth) -- 611
		end -- 611
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then -- 613
			cur:restoreBracedShield(s.bracedShieldHp) -- 614
		end -- 614
		cur:protectResumeNpcOverlap() -- 616
		cur.cam.x = cur.player.x -- 617
		cur.cam.y = cur.player.y + 46 -- 618
		if fe ~= nil then -- 619
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH) -- 619
		end -- 619
	end -- 619
	return play -- 621
end -- 621
function flushProfile() -- 961
	local cur = play -- 962
	if cur ~= nil and cur.archiveDirty then -- 963
		cur.archiveDirty = false -- 964
		markProfilePending(profile) -- 965
	end -- 965
	local ok = flushSaveProfile() -- 967
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 968
	if not ok and cur ~= nil then -- 969
		cur.archiveDirty = true -- 970
	end -- 970
	if fe ~= nil then -- 972
		fe.menus:setArchiveState(profile) -- 972
	end -- 972
	return ok -- 973
end -- 973
function flushProfileOnFrame() -- 976
	if profilePending() and appClock < profileRetryAt then -- 977
		return false -- 977
	end -- 977
	return flushProfile() -- 978
end -- 978
function clearFinishedAutosave(p) -- 981
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 982
		return -- 983
	end -- 983
	if hasSessionSave() then -- 984
		if not clearSession() then -- 985
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 986
			return -- 987
		end -- 987
		if fe ~= nil then -- 989
			fe.menus:refreshSaveSlots() -- 989
		end -- 989
	end -- 989
	finishedAutosaveRetryAt = nil -- 991
end -- 991
function officialStartIndex() -- 995
	local mp = profile.museumPhase -- 996
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 997
	if inMuseum then -- 998
		return math.max( -- 999
			0, -- 999
			roomIndexByKey("museum") -- 999
		) -- 999
	end -- 999
	local cn = roomIndexByKey("city_night") -- 1001
	return cn >= 0 and cn or 0 -- 1002
end -- 1002
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 1005
	if roomKey == "gate" or roomKey == "city_night" then -- 1013
		if gatePreset == "injured" then -- 1014
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 1015
		end -- 1015
		return -- 1017
	end -- 1017
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then -- 1019
		targetRun.joined = true -- 1020
		return -- 1021
	end -- 1021
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1023
		targetRun.story.route = "child" -- 1025
		targetRun.story.settled = true -- 1026
		targetRun.story.countTick = 1440 -- 1027
	elseif roomKey == "gatepath" or roomKey == "north_road" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 1028
		targetRun.story.route = "soldier" -- 1030
		targetRun.story.settled = true -- 1031
		targetRun.joined = true -- 1032
		targetRun.story.handDone = true -- 1033
		targetRun.story.tied = true -- 1034
		local ____targetRun_story_87 = targetRun.story -- 1035
		targetRun.story.maxHpAtGate = 3 -- 1035
		____targetRun_story_87.hpAtGate = 3 -- 1035
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1036
			targetRun.story.carry = true -- 1037
		end -- 1037
		if roomKey == "escort4" or roomKey == "escort5" then -- 1039
			targetRun.inventory.wood = 2 -- 1040
			targetRun.inventory.bell = 1 -- 1041
		end -- 1041
		if roomKey == "escort3" or roomKey == "north_road" then -- 1043
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1044
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1045
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1046
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1047
		end -- 1047
	end -- 1047
end -- 1005
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset, zoneIdx) -- 1052
	if source == nil then -- 1054
		source = "debug" -- 1054
	end -- 1054
	if fresh == nil then -- 1055
		fresh = false -- 1055
	end -- 1055
	current = idx -- 1061
	clock:reset() -- 1062
	if fe ~= nil then -- 1063
		fe.screen = "play" -- 1064
	end -- 1064
	play = nil -- 1066
	if fresh or source == "chapter" or storyRun == nil then -- 1068
		storyRun = createRun( -- 1069
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1069
			source, -- 1069
			profile -- 1069
		) -- 1069
		if fresh or source == "official" then -- 1070
			autosaveRetryAt = 0 -- 1071
			autosaveCooldown = 0 -- 1072
			runPlaySeconds = 0 -- 1073
			autosaveTimer = 0 -- 1074
			lastAutosaveSig = "" -- 1075
		end -- 1075
		if source == "chapter" then -- 1077
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1078
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1079
		end -- 1079
	else -- 1079
		storyRun.source = source -- 1082
	end -- 1082
	ensurePlay() -- 1084
	local firstPlay = play -- 1086
	if firstPlay ~= nil then -- 1087
		local key = ROOMS[current + 1].key -- 1088
		if key == "city_night" and zoneIdx ~= nil and zoneIdx > 0 then -- 1089
			firstPlay:applyCityNightZone(zoneIdx) -- 1090
			if fe ~= nil then -- 1091
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1091
			end -- 1091
		elseif key == "north_road" and zoneIdx ~= nil then -- 1092
			firstPlay:applyNorthRoadZone(zoneIdx) -- 1093
			if fe ~= nil then -- 1094
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1094
			end -- 1094
		elseif (key == "prologue" or key == "city_night") and (fresh and source == "official" or source == "chapter") then -- 1095
			firstPlay.phase = "prologue-wake" -- 1097
		end -- 1097
	end -- 1097
	flushProfile() -- 1100
end -- 1100
function startTutorialStage() -- 1104
	clock:reset() -- 1105
	if fe ~= nil then -- 1106
		fe.screen = "play" -- 1107
	end -- 1107
	local tutRun = createRun( -- 1109
		20261204, -- 1109
		"tutorial", -- 1109
		createArchive() -- 1109
	) -- 1109
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1110
	local reg = _G.package.loaded -- 1111
	reg["watch.play"] = play -- 1112
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1113
	if fe ~= nil then -- 1114
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1115
	end -- 1115
	return play -- 1117
end -- 1117
function applySize() -- 1120
	if root == nil then -- 1121
		return -- 1122
	end -- 1122
	root.size = Size(viewW, viewH) -- 1124
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1125
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1126
	lastSafeSig = safeSigOf(stageVp.safe) -- 1127
	if input ~= nil then -- 1128
		input:setStageViewport(stageVp) -- 1129
	end -- 1129
	if fe ~= nil then -- 1131
		fe:setStagePlacement(stageVp) -- 1132
	end -- 1132
end -- 1132
function syncFrameAdapters(frameDt) -- 1136
	if input == nil then -- 1137
		return -- 1138
	end -- 1138
	local target = input.target -- 1140
	if not target.supportsTouch and not target.supportsGamepad then -- 1141
		return -- 1142
	end -- 1142
	local p = play -- 1144
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1145
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1146
		p, -- 1148
		stageVp.stageW, -- 1148
		stageVp.stageH, -- 1148
		input:isTouchMode() -- 1148
	) or ({}) -- 1149
	local isFs = false -- 1151
	if target:canToggleFullscreen() then -- 1152
		do -- 1152
			local function ____catch() -- 1152
				isFs = false -- 1156
			end -- 1156
			local ____try = pcall(function() -- 1156
				isFs = App.fullScreen -- 1154
			end) -- 1154
			if not ____try then -- 1154
				____catch() -- 1154
			end -- 1154
		end -- 1154
	end -- 1154
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1159
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait -- 1161
	local hudPauseBox = isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1162
	local ____input_125 = input -- 1167
	local ____input_syncFrame_126 = input.syncFrame -- 1167
	local ____stageVp_117 = stageVp -- 1168
	local ____temp_118 = fe ~= nil and fe.screen or "title" -- 1170
	local ____storyRun_119 = storyRun -- 1172
	local ____isPlayMode_96 -- 1173
	if isPlayMode then -- 1173
		____isPlayMode_96 = fe and fe.cam -- 1173
	else -- 1173
		____isPlayMode_96 = nil -- 1173
	end -- 1173
	local ____input_120 = input -- 1174
	local ____temp_97 -- 1175
	if fe ~= nil then -- 1175
		____temp_97 = fe.contract:isAssistHintsEnabled() -- 1175
	else -- 1175
		____temp_97 = true -- 1175
	end -- 1175
	local ____temp_98 -- 1176
	if fe ~= nil then -- 1176
		____temp_98 = fe.audio:isAllMuted() -- 1176
	else -- 1176
		____temp_98 = false -- 1176
	end -- 1176
	local ____isFs_121 = isFs -- 1177
	local ____storyTalentBoxes_122 = storyTalentBoxes -- 1178
	local ____temp_99 -- 1179
	if p and fe then -- 1179
		____temp_99 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1179
	else -- 1179
		____temp_99 = nil -- 1179
	end -- 1179
	local ____temp_123 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1180
	local ____temp_124 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1181
	local ____p_reloadOpen_108 -- 1182
	if p and p.reloadOpen then -- 1182
		____p_reloadOpen_108 = fe and fe:getReloadWheelLayout() -- 1182
	else -- 1182
		____p_reloadOpen_108 = nil -- 1182
	end -- 1182
	local ____p_craftBench_active_113 -- 1183
	if p and p.craftBench.active then -- 1183
		____p_craftBench_active_113 = fe and fe:getCraftBenchSelectedIndex() -- 1183
	else -- 1183
		____p_craftBench_active_113 = nil -- 1183
	end -- 1183
	local ____temp_116 = fe and fe.roguelikeUi:isLedgerOpen() -- 1184
	if ____temp_116 == nil then -- 1184
		____temp_116 = false -- 1184
	end -- 1184
	____input_syncFrame_126(____input_125, { -- 1167
		viewport = ____stageVp_117, -- 1168
		mode = 1, -- 1169
		screen = ____temp_118, -- 1170
		play = p, -- 1171
		run = ____storyRun_119, -- 1172
		cam = ____isPlayMode_96, -- 1173
		input = ____input_120, -- 1174
		assistHintsEnabled = ____temp_97, -- 1175
		isMuted = ____temp_98, -- 1176
		isFullscreen = ____isFs_121, -- 1177
		storyTalentBoxes = ____storyTalentBoxes_122, -- 1178
		escortDeathBoxes = ____temp_99, -- 1179
		ledgerBox = ____temp_123, -- 1180
		talentToggleBox = ____temp_124, -- 1181
		reloadWheelLayout = ____p_reloadOpen_108, -- 1182
		craftSelectedIdx = ____p_craftBench_active_113, -- 1183
		ledgerOpen = ____temp_116, -- 1184
		settingsOpen = settingsOpen, -- 1185
		hudPauseBox = hudPauseBox, -- 1186
		dt = frameDt -- 1187
	}) -- 1187
end -- 1187
function renderTouchOverlay() -- 1191
	if input ~= nil then -- 1192
		input:renderOverlay() -- 1192
	end -- 1192
end -- 1192
function tick(frameDt) -- 1195
	appClock = appClock + math.min( -- 1196
		0.05, -- 1196
		math.max(0, frameDt) -- 1196
	) -- 1196
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1197
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1198
	if w ~= viewW or h ~= viewH then -- 1199
		viewW = w -- 1200
		viewH = h -- 1201
		applySize() -- 1202
	elseif isMobilePlatform() then -- 1203
		safeProbeTimer = safeProbeTimer + math.min( -- 1205
			0.1, -- 1205
			math.max(0, frameDt) -- 1205
		) -- 1205
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1206
			safeProbeTimer = 0 -- 1207
			refreshViewportIfSafeChanged() -- 1208
		end -- 1208
	end -- 1208
	if input == nil then -- 1211
		return -- 1212
	end -- 1212
	local prevInputMode = input.inputMode -- 1214
	syncFrameAdapters(frameDt) -- 1215
	input:update(frameDt) -- 1216
	if input.inputMode ~= prevInputMode then -- 1217
		syncFrameAdapters(0) -- 1219
	end -- 1219
	if input.userInteracted then -- 1222
		onFirstUserGesture() -- 1223
	end -- 1223
	if pendingWinSizeSaveTimer > 0 then -- 1225
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1226
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1227
			do -- 1227
				pcall(function() -- 1227
					if not App.fullScreen then -- 1229
						local ws = App.winSize -- 1230
						if ws.width >= 640 and ws.height >= 360 then -- 1231
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1232
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1233
							saveControlSettings(input.settings) -- 1234
						end -- 1234
					end -- 1234
				end) -- 1234
			end -- 1234
		end -- 1234
	end -- 1234
	if input.muteTogglePressed and fe ~= nil then -- 1242
		input.muteTogglePressed = false -- 1243
		local muted = fe.audio:toggleAllMuted() -- 1244
		input.settings.muted = muted -- 1245
		saveControlSettings(input.settings) -- 1246
	end -- 1246
	if input.fullscreenTogglePressed then -- 1248
		input.fullscreenTogglePressed = false -- 1249
		toggleFullscreen() -- 1250
	end -- 1250
	syncPowerMode() -- 1252
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1253
		startupNoticeShown = true -- 1254
		local rel = getReleaseConfig() -- 1255
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1256
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1257
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1258
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1259
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1260
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1261
		end -- 1261
	end -- 1261
	if input.artifactTogglePressed then -- 1264
		input.artifactTogglePressed = false -- 1265
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1266
			play:toggleArtifactWeapon() -- 1268
		end -- 1268
	end -- 1268
	if input.bottleCanceled and play ~= nil then -- 1271
		input.bottleCanceled = false -- 1272
		play:cancelBottleAim(input) -- 1273
	end -- 1273
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1276
		if fe:canPickStoryTalent(play) then -- 1279
			play:chooseTalent(input.pickRoom - 1) -- 1280
		end -- 1280
	end -- 1280
	input.pickRoom = 0 -- 1283
	tickFrontend(frameDt) -- 1284
	renderTouchOverlay() -- 1285
end -- 1285
function registerPlay() -- 1289
	local reg = _G.package.loaded -- 1290
	reg["watch.play"] = play -- 1291
	reg["watch.room"] = ROOMS[current + 1].key -- 1292
end -- 1292
function ensurePlay(resume) -- 1296
	if storyRun == nil then -- 1299
		storyRun = createRun(20261124, "debug", profile) -- 1300
	end -- 1300
	finishedAutosaveRetryAt = 0 -- 1302
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1303
	registerPlay() -- 1304
	clock:reset() -- 1305
	if fe ~= nil then -- 1306
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1307
	end -- 1307
end -- 1307
function applyRoomTransition(p) -- 1312
	if p.wantRoom == "" then -- 1313
		return false -- 1314
	end -- 1314
	local key = p.wantRoom -- 1316
	p.wantRoom = "" -- 1317
	local idx = roomIndexByKey(key) -- 1318
	if idx < 0 then -- 1319
		return false -- 1320
	end -- 1320
	local profileSaved = flushProfile() -- 1325
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1326
		p.restartStory = false -- 1327
		if fe ~= nil then -- 1328
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1329
			fe.screen = "epilogue" -- 1330
		end -- 1330
		if input ~= nil then -- 1332
			input:clearTransient(true) -- 1332
		end -- 1332
		return true -- 1333
	end -- 1333
	local leaving = p:drainEvents() -- 1335
	if p.restartStory then -- 1336
		local nextSource = storyRun and storyRun.source or "debug" -- 1337
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1338
		storyRun = createRun(nextSeed, nextSource, profile) -- 1339
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1340
		storyRun.story.hp = storyRun.story.maxHp -- 1342
	end -- 1342
	current = idx -- 1344
	trimUnusedCache() -- 1345
	ensurePlay() -- 1346
	local fresh = play -- 1347
	if fresh ~= nil then -- 1348
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then -- 1349
			fresh.phase = "prologue-wake" -- 1350
		end -- 1350
		fresh:adoptEvents(leaving) -- 1352
	end -- 1352
	if not p.restartStory then -- 1354
		saveCurrentSession() -- 1355
	end -- 1355
	clock:reset() -- 1357
	return true -- 1358
end -- 1358
function tickFrontend(frameDt) -- 1361
	if fe == nil or input == nil then -- 1362
		return -- 1363
	end -- 1363
	if fe.screen ~= "play" then -- 1367
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1368
		local ____profilePending_result_139 -- 1369
		if profilePending() then -- 1369
			____profilePending_result_139 = flushProfileOnFrame() -- 1369
		else -- 1369
			____profilePending_result_139 = retryCleanup -- 1369
		end -- 1369
		local resumeCleanup = ____profilePending_result_139 -- 1369
		if resumeCleanup and play ~= nil then -- 1370
			clearFinishedAutosave(play) -- 1371
		end -- 1371
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1373
		input:consumeEdges() -- 1374
		if act.type == "splashDone" then -- 1375
			fe.menus:resetInput() -- 1376
			fe.screen = "title" -- 1377
		elseif act.type == "continue" then -- 1378
			if continueOfficialStory() == nil then -- 1379
				fe:showToast("读取存档失败", 2.2) -- 1380
			end -- 1380
		elseif act.type == "start" or act.type == "replayStory" then -- 1382
			if clearSessionForRestart() then -- 1383
				enterPlayRoom( -- 1383
					officialStartIndex(), -- 1383
					"official", -- 1383
					true -- 1383
				) -- 1383
			end -- 1383
		elseif act.type == "startTutorial" then -- 1384
			startTutorialStage() -- 1385
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1386
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1387
				fe.menus:confirmUnsavedExit(act) -- 1388
			else -- 1388
				enterPlayRoom( -- 1390
					act.roomIndex, -- 1390
					"chapter", -- 1390
					false, -- 1390
					nil, -- 1390
					act.route, -- 1390
					act.gatePreset, -- 1390
					act.zoneIdx -- 1390
				) -- 1390
			end -- 1390
		elseif act.type == "openChapters" then -- 1392
			fe.menus:setArchiveState(profile) -- 1393
			fe.menus:refreshSaveSlots() -- 1394
			fe.menus:openChapters() -- 1395
			fe.screen = "chapters" -- 1396
		elseif act.type == "openControls" then -- 1397
			fe.menus:resetInput() -- 1398
			fe.screen = "controls" -- 1399
		elseif act.type == "openSaves" then -- 1400
			fe.menus:openSaves(false) -- 1401
			fe.screen = "saves" -- 1402
		elseif act.type == "openSettings" then -- 1403
			fe.menus:openSettings() -- 1404
			fe.screen = "settings" -- 1405
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1406
			if loadOfficialSlot(act.slot) ~= nil then -- 1407
				fe:showToast( -- 1408
					"已读取" .. slotDisplayName(act.slot), -- 1408
					2 -- 1408
				) -- 1408
			else -- 1408
				fe:showToast("读取存档失败", 2.2) -- 1410
			end -- 1410
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1412
			deleteSaveSlotById(act.slot) -- 1413
		elseif act.type == "openHistory" then -- 1414
			fe.menus:openHistory(true) -- 1415
			fe.screen = "history" -- 1416
		elseif act.type == "backEpilogue" then -- 1417
			fe.menus:resetInput() -- 1418
			fe.screen = "epilogue" -- 1419
		elseif act.type == "backTitle" then -- 1420
			fe.menus:resetInput() -- 1421
			fe.screen = "title" -- 1422
		elseif act.type == "backPause" then -- 1423
			fe.menus:resetInput() -- 1424
			fe.screen = "play" -- 1425
		elseif act.type == "quit" then -- 1426
			quitGame() -- 1427
		end -- 1427
		return -- 1429
	end -- 1429
	if play == nil then -- 1433
		ensurePlay() -- 1434
	end -- 1434
	if play == nil then -- 1436
		return -- 1437
	end -- 1437
	local p = play -- 1439
	p.aimX = input.mx -- 1441
	p.aimY = input.my -- 1442
	local zoneTap = input.touchZoneTap -- 1444
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1445
		input.touchZoneTap = "" -- 1445
	end -- 1445
	if not p.paused and zoneTap ~= "" then -- 1448
		if zoneTap == "tactical:use" then -- 1449
			p:useTacticalItem() -- 1450
			input.fire.pressed = false -- 1451
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1452
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1453
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1454
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1455
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1456
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1457
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1458
			fe.roguelikeUi:closeLedger() -- 1459
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1460
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1461
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1462
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1463
			fe:confirmCraftBenchFromTouch(p) -- 1464
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1465
			local cIdx = __TS__ParseInt( -- 1466
				string.sub(zoneTap, 12), -- 1466
				10 -- 1466
			) -- 1466
			if cIdx >= 0 then -- 1467
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1468
			end -- 1468
		end -- 1468
	end -- 1468
	if not p.paused and p.escortFailed then -- 1474
		local deathAction = "" -- 1475
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1476
			deathAction = "retry" -- 1477
		elseif zoneTap == "escort:title" then -- 1478
			deathAction = "title" -- 1479
		else -- 1479
			if input.navLeft or input.navPrevTab then -- 1481
				fe.roguelikeUi.deathSelected = 0 -- 1482
			elseif input.navRight or input.navNextTab then -- 1483
				fe.roguelikeUi.deathSelected = 1 -- 1484
			end -- 1484
			if input.pause.pressed or input.navBack then -- 1486
				deathAction = "title" -- 1487
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1488
				deathAction = "retry" -- 1489
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1490
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1491
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1492
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1494
			end -- 1494
		end -- 1494
		if deathAction == "retry" then -- 1497
			input:consumeEdges() -- 1498
			p:confirmEscortRestart() -- 1499
			applyRoomTransition(p) -- 1500
			return -- 1501
		end -- 1501
		if deathAction == "title" then -- 1503
			input:consumeEdges() -- 1504
			fe.audio:stopRoomTransient() -- 1505
			fe.menus:resetInput() -- 1506
			fe.screen = "title" -- 1507
			input:clearTransient(true) -- 1508
			return -- 1509
		end -- 1509
		input.pause.pressed = false -- 1511
		input.retry.pressed = false -- 1512
		input.fire.pressed = false -- 1513
	end -- 1513
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1516
		clock:reset() -- 1517
		fe:renderPlay( -- 1518
			frameDt, -- 1518
			p, -- 1518
			input, -- 1518
			stageVp.stageW, -- 1518
			stageVp.stageH -- 1518
		) -- 1518
		input:consumeEdges() -- 1519
		return -- 1520
	end -- 1520
	local offers = p:getStoryTalentOffers() -- 1523
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1524
		if fe.hud.talentSelected >= #offers then -- 1525
			fe.hud.talentSelected = 0 -- 1526
		end -- 1526
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1528
			local idx = __TS__ParseInt( -- 1529
				string.sub(zoneTap, 8), -- 1529
				10 -- 1529
			) -- 1529
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1530
				fe.hud.talentSelected = idx -- 1531
				input.fire.pressed = false -- 1532
			end -- 1532
		else -- 1532
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1535
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1538
			if totalDelta ~= 0 then -- 1539
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1540
				input.talentDelta = 0 -- 1541
			end -- 1541
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1543
				p:chooseTalent(fe.hud.talentSelected) -- 1544
				input.talentConfirm = false -- 1545
				input.fire.pressed = false -- 1546
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1547
				input.fire.pressed = false -- 1549
			end -- 1549
		end -- 1549
	end -- 1549
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1555
		if input.navConfirm then -- 1556
			input.interact.pressed = true -- 1557
		end -- 1557
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1559
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1560
			local profileSaved = flushProfile() -- 1561
			if profileSaved then -- 1562
				clearFinishedAutosave(p) -- 1562
			end -- 1562
			fe.audio:stopRoomTransient() -- 1563
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1564
			fe.screen = "epilogue" -- 1568
			input:clearTransient(true) -- 1569
			input:consumeEdges() -- 1570
			return -- 1571
		end -- 1571
	end -- 1571
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1575
		p:closeCraftBench() -- 1576
		input:consumeEdges() -- 1577
		return -- 1578
	end -- 1578
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1580
		input.pause.pressed = true -- 1581
		input.fire.pressed = false -- 1582
		input.fire.held = false -- 1583
		input.uiPressed = false -- 1584
	end -- 1584
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1586
		p.paused = true -- 1587
		p:cancelBottleAim(input) -- 1588
		saveCurrentSession() -- 1589
		fe.menus:openPause() -- 1590
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1591
		input:clearTransient(true) -- 1592
		input:consumeEdges() -- 1593
	end -- 1593
	if p.paused then -- 1596
		clock:reset() -- 1598
		local pauseAct = fe:renderPlay( -- 1599
			frameDt, -- 1599
			p, -- 1599
			input, -- 1599
			stageVp.stageW, -- 1599
			stageVp.stageH -- 1599
		) -- 1599
		input:consumeEdges() -- 1600
		if pauseAct.type == "resume" then -- 1601
			p.paused = false -- 1602
		elseif pauseAct.type == "tutorialResetStep" then -- 1603
			p.paused = false -- 1604
			local ____opt_142 = p.tutorialDirector -- 1605
			if ____opt_142 ~= nil then -- 1605
				____opt_142:resetStep(p) -- 1605
			end -- 1605
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1606
		elseif pauseAct.type == "tutorialSkipStep" then -- 1607
			p.paused = false -- 1608
			local ____opt_144 = p.tutorialDirector -- 1609
			if ____opt_144 ~= nil then -- 1609
				____opt_144:skipStep(p) -- 1609
			end -- 1609
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1610
		elseif pauseAct.type == "retry" then -- 1611
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1612
				p:restartEscortRun() -- 1613
				applyRoomTransition(p) -- 1614
			else -- 1614
				resetGateHpBeforeRetry(p) -- 1616
				ensurePlay({checkpoint = p.checkpoint}) -- 1617
			end -- 1617
		elseif pauseAct.type == "openChapters" then -- 1619
			fe.audio:stopRoomTransient() -- 1620
			fe.audio:setPaused(false) -- 1621
			fe.menus:setArchiveState(profile) -- 1622
			fe.menus:refreshSaveSlots() -- 1623
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or nil) -- 1624
			fe.menus:openChapters(current, p.storyRoute, activeZone) -- 1629
			fe.screen = "chapters" -- 1630
		elseif pauseAct.type == "toggleFullscreen" then -- 1631
			toggleFullscreen() -- 1632
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1633
			saveToManualSlot(pauseAct.slot) -- 1634
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1635
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1636
				fe:showToast( -- 1637
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1637
					2 -- 1637
				) -- 1637
			else -- 1637
				fe:showToast("读取存档失败", 2.2) -- 1639
			end -- 1639
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1641
			deleteSaveSlotById(pauseAct.slot) -- 1642
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1643
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1644
				fe.menus:confirmUnsavedExit(pauseAct) -- 1645
			elseif pauseAct.type == "quit" then -- 1646
				quitGame(false) -- 1647
			else -- 1647
				fe.menus:refreshSaveSlots() -- 1649
				fe.audio:stopRoomTransient() -- 1650
				trimUnusedCache() -- 1651
				fe.menus:resetInput() -- 1652
				fe.screen = "title" -- 1653
			end -- 1653
		end -- 1653
		return -- 1656
	end -- 1656
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1659
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" -- 1660
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then -- 1663
		input:consumeEdges() -- 1664
		if p.room.key == "tutorial" then -- 1665
			local ____opt_146 = p.tutorialDirector -- 1666
			if ____opt_146 ~= nil then -- 1666
				____opt_146:resetStep(p) -- 1666
			end -- 1666
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1667
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then -- 1668
			p:restartEscortRun() -- 1670
			applyRoomTransition(p) -- 1671
		else -- 1671
			resetGateHpBeforeRetry(p) -- 1674
			ensurePlay({checkpoint = p.checkpoint}) -- 1675
		end -- 1675
		return -- 1677
	end -- 1677
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1680
	if worldPromptClick == "tap" then -- 1681
		input.interact.pressed = true -- 1682
		input.interact.held = true -- 1683
		input.frameInteractPressed = true -- 1684
		input.fire.pressed = false -- 1685
		input.fire.held = false -- 1686
	elseif worldPromptClick == "hold" then -- 1687
		if input.uiPressed or input.fire.pressed then -- 1688
			input.interact.pressed = true -- 1689
			input.frameInteractPressed = true -- 1690
		end -- 1690
		input.interact.held = true -- 1692
		input.fire.pressed = false -- 1693
		input.fire.held = false -- 1694
	end -- 1694
	local ____temp_150 = p.room.key == "tutorial" -- 1697
	if ____temp_150 then -- 1697
		local ____opt_148 = p.tutorialGuide -- 1697
		____temp_150 = (____opt_148 and ____opt_148.completed) == true -- 1697
	end -- 1697
	local tutorialDoneModal = ____temp_150 -- 1697
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1698
	local i = 0 -- 1699
	do -- 1699
		i = 0 -- 1700
		while i < steps do -- 1700
			input:beginStep(i == 0) -- 1701
			p:update(STEP, input) -- 1702
			input:endStep() -- 1703
			if p.wantRoom ~= "" then -- 1704
				break -- 1705
			end -- 1705
			i = i + 1 -- 1700
		end -- 1700
	end -- 1700
	if applyRoomTransition(p) then -- 1710
		return -- 1711
	end -- 1711
	local profileSaved = flushProfileOnFrame() -- 1715
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1716
		runPlaySeconds = runPlaySeconds + math.min( -- 1717
			0.1, -- 1717
			math.max(0, frameDt) -- 1717
		) -- 1717
		autosaveTimer = autosaveTimer + math.min( -- 1718
			0.1, -- 1718
			math.max(0, frameDt) -- 1718
		) -- 1718
		if autosaveCooldown > 0 then -- 1719
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1720
		end -- 1720
	end -- 1720
	if p.run.finished then -- 1723
		if profileSaved then -- 1724
			clearFinishedAutosave(p) -- 1724
		end -- 1724
	elseif p.sessionDirty then -- 1725
		if appClock >= autosaveRetryAt then -- 1726
			saveCurrentSession() -- 1726
		end -- 1726
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1727
		local sig = sessionMilestoneSignature(p) -- 1728
		if lastAutosaveSig == "" then -- 1729
			lastAutosaveSig = sig -- 1730
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1731
			saveCurrentSession() -- 1732
		end -- 1732
	end -- 1732
	local playAct = fe:renderPlay( -- 1735
		frameDt, -- 1735
		p, -- 1735
		input, -- 1735
		stageVp.stageW, -- 1735
		stageVp.stageH -- 1735
	) -- 1735
	if playAct.type == "tutorialResetStep" then -- 1736
		local ____opt_151 = p.tutorialDirector -- 1737
		if ____opt_151 ~= nil then -- 1737
			____opt_151:resetStep(p) -- 1737
		end -- 1737
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1738
	elseif playAct.type == "tutorialSkipStep" then -- 1739
		local ____opt_153 = p.tutorialDirector -- 1740
		if ____opt_153 ~= nil then -- 1740
			____opt_153:skipStep(p) -- 1740
		end -- 1740
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1741
	elseif playAct.type == "start" then -- 1742
		input:clearTransient(true) -- 1743
		if clearSessionForRestart() then -- 1744
			enterPlayRoom( -- 1744
				officialStartIndex(), -- 1744
				"official", -- 1744
				true -- 1744
			) -- 1744
		end -- 1744
	elseif playAct.type == "toTitle" then -- 1745
		fe.menus:refreshSaveSlots() -- 1746
		fe.audio:stopRoomTransient() -- 1747
		trimUnusedCache() -- 1748
		fe.menus:resetInput() -- 1749
		fe.screen = "title" -- 1750
		input:clearTransient(true) -- 1751
	end -- 1751
end -- 1751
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
function ____exports.start(parent, _initialMode, startScreen) -- 624
	if _initialMode == nil then -- 624
		_initialMode = 1 -- 624
	end -- 624
	if startScreen == nil then -- 624
		startScreen = "title" -- 624
	end -- 624
	root = parent -- 625
	local loaded = loadSave() -- 629
	profile = loaded.state -- 630
	profileStatus = loaded.status -- 631
	profileDetail = loaded.detail -- 632
	fe = __TS__New(WatchFrontend, parent) -- 633
	fe.screen = startScreen -- 634
	if startScreen == "splash" then -- 635
		fe.menus:resetSplash() -- 636
	end -- 636
	fe.menus:setArchiveState(profile) -- 638
	fe.menus:refreshSaveSlots() -- 639
	fe:setVisible(true) -- 640
	input = __TS__New(Input) -- 642
	fe.audio:applyUserVolumes(input.settings) -- 643
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 644
	if input.settings.muted then -- 645
		fe.audio:setAllMuted(true) -- 646
	end -- 646
	fe.menus.onToggleFullscreen = function() -- 648
		toggleFullscreen() -- 649
	end -- 648
	fe.menus.onViewportSettingsChanged = function() -- 651
		applySize() -- 652
	end -- 651
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 655
		do -- 655
			pcall(function() -- 655
				if input.settings.fullscreen then -- 657
					if not App.fullScreen then -- 658
						App.fullScreen = true -- 659
					end -- 659
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 661
					local curSize = App.winSize -- 662
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 663
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 665
					end -- 665
				end -- 665
			end) -- 665
		end -- 665
	end -- 665
	windowFocused = true -- 672
	lastAppliedIdle = nil -- 673
	startupNoticeShown = false -- 674
	syncPowerMode() -- 675
	input:attach( -- 676
		parent, -- 676
		{ -- 676
			onFirstUserGesture = function() -- 677
				onFirstUserGesture() -- 678
			end, -- 677
			onToggleFullscreen = function() -- 680
				toggleFullscreen() -- 681
			end, -- 680
			onKeyDownEvent = function(____, key) -- 683
				if input == nil then -- 684
					return -- 685
				end -- 685
				local kbmActive = input:isKbmMode() -- 687
				local modeLocked = input:isModeLocked() -- 688
				local allowKbmGameplay = kbmActive or not modeLocked -- 689
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 690
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 691
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 693
					if not allowKbmGameplay then -- 694
						return -- 696
					end -- 696
					if key == "1" or key == "2" or key == "3" then -- 698
						input:requestPickRoom(__TS__Number(key)) -- 699
						return -- 700
					end -- 700
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 702
						play:toggleArtifactWeapon() -- 703
						return -- 704
					end -- 704
				end -- 704
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 707
					if allowKbmGameplay then -- 708
						fe.menus:onKeyEvent(key) -- 709
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 710
						fe.menus:onKeyEvent(key) -- 714
					end -- 714
				end -- 714
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 717
					if key == "E" then -- 718
						input.interact.pressed = true -- 719
					elseif key == "Space" then -- 720
						input.jump.pressed = true -- 721
					elseif key == "Escape" then -- 722
						input.pause.pressed = true -- 723
					end -- 723
				end -- 723
			end -- 683
		} -- 683
	) -- 683
	parent:gslot( -- 730
		"AppChange", -- 730
		function(settingName) -- 730
			if settingName == "Size" then -- 731
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 732
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 733
				if curW > 0 and curH > 0 then -- 734
					viewW = curW -- 735
					viewH = curH -- 736
					applySize() -- 737
				end -- 737
				if input ~= nil and isDesktopNative() then -- 739
					pendingWinSizeSaveTimer = 0.45 -- 740
				end -- 740
				return -- 742
			end -- 742
			if input == nil or not isDesktopNative() then -- 744
				return -- 745
			end -- 745
			if settingName == "FullScreen" then -- 747
				do -- 747
					pcall(function() -- 747
						input.settings.fullscreen = App.fullScreen -- 749
						saveControlSettings(input.settings) -- 750
					end) -- 750
				end -- 750
			end -- 750
		end -- 730
	) -- 730
	parent:gslot( -- 758
		"AppEvent", -- 758
		function(eventType, payload) -- 758
			if eventType == "BackButton" then -- 759
				handleBackButton() -- 760
				return -- 761
			end -- 761
			if eventType == "LowMemory" then -- 763
				trimUnusedCache() -- 764
				return -- 765
			end -- 765
			if eventType == "WindowClose" then -- 767
				handleWindowClose(type(payload) == "number" and payload or nil) -- 768
				return -- 769
			end -- 769
			if eventType == "Quit" or eventType == "Shutdown" then -- 771
				flushProfile() -- 772
				saveCurrentSession() -- 773
				if input ~= nil then -- 774
					input:clearTransient(false) -- 774
				end -- 774
				return -- 775
			end -- 775
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 777
				windowFocused = false -- 778
				if play ~= nil and play.craftBench.active then -- 779
					play:closeCraftBench() -- 780
				end -- 780
				flushProfile() -- 782
				saveCurrentSession() -- 783
				if input ~= nil then -- 784
					input:clearTransient(true) -- 784
				end -- 784
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 785
					play.paused = true -- 786
					play:cancelBottleAim(input) -- 787
					fe.menus:openPause() -- 788
				end -- 788
				if fe ~= nil then -- 790
					fe.audio:setAppSuspended(true) -- 791
				end -- 791
				syncPowerMode() -- 793
				return -- 794
			end -- 794
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 796
				windowFocused = true -- 797
				if fe ~= nil then -- 798
					fe.audio:setAppSuspended(false) -- 799
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 800
					fe.audio:setPaused(paused) -- 801
				end -- 801
				syncPowerMode() -- 803
				if isMobilePlatform() then -- 804
					safeProbeTimer = 0 -- 805
					refreshViewportIfSafeChanged() -- 806
				end -- 806
			end -- 806
		end -- 758
	) -- 758
	viewW = View.size.width -- 811
	viewH = View.size.height -- 812
	applySize() -- 813
	local reg = _G.package.loaded -- 816
	reg["watch.input"] = input -- 817
	reg["watch.touch"] = input:getTouchRouter() -- 818
	reg["watch.gamepad"] = input:getGamepadRouter() -- 819
	reg["watch.fe"] = { -- 820
		setScreen = function(sc) -- 821
			if fe == nil then -- 822
				return -- 823
			end -- 823
			clock:reset() -- 825
			fe.screen = sc -- 826
			if sc == "splash" then -- 827
				fe.menus:resetSplash() -- 828
			elseif sc == "chapters" then -- 829
				fe.menus:setArchiveState(profile) -- 830
				fe.menus:openChapters() -- 831
			elseif sc == "epilogue" then -- 832
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 833
			elseif sc == "history" then -- 837
				fe.menus:openHistory(false) -- 838
			else -- 838
				fe.menus:resetInput() -- 840
			end -- 840
			if sc == "play" then -- 842
				ensurePlay() -- 843
			end -- 843
		end, -- 821
		jumpRoom = function(keyOrIdx) -- 846
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 847
			if idx >= 0 and idx < #ROOMS then -- 848
				enterPlayRoom(idx, "debug") -- 849
			end -- 849
		end, -- 846
		getPlay = function() return play end, -- 852
		getFrontend = function() return fe end, -- 853
		startStory = function(seed) -- 855
			enterPlayRoom( -- 856
				officialStartIndex(), -- 856
				"official", -- 856
				true, -- 856
				seed -- 856
			) -- 856
			return play -- 857
		end, -- 855
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 860
			enterPlayRoom( -- 861
				idx, -- 861
				"chapter", -- 861
				false, -- 861
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 861
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 862
				gatePreset -- 862
			) -- 862
			return play -- 863
		end, -- 860
		startTutorial = function() return startTutorialStage() end, -- 866
		getStoryRun = function() return storyRun end, -- 867
		getProfilePending = function() return profilePending() end, -- 868
		flushProfileNow = function() return flushProfile() end, -- 869
		getProfile = function() return profile end, -- 871
		getProfileStatus = function() return profileStatus end, -- 872
		getProfileDetail = function() return profileDetail end, -- 873
		useTestSave = function(name) -- 874
			setSaveFile(name) -- 875
			setSessionFile(name == "" and "" or name .. ".session") -- 876
			clearProfilePending() -- 877
			local loaded = loadSave() -- 878
			profile = loaded.state -- 879
			profileStatus = loaded.status -- 880
			profileDetail = loaded.detail -- 881
			if fe ~= nil then -- 882
				fe.menus:setArchiveState(profile) -- 882
			end -- 882
			if fe ~= nil then -- 883
				fe.menus:refreshSaveSlots() -- 883
			end -- 883
		end, -- 874
		useTestSession = function(name) -- 885
			setSessionFile(name) -- 886
			if fe ~= nil then -- 887
				fe.menus:refreshSaveSlots() -- 887
			end -- 887
		end, -- 885
		getSessionFile = getSessionFile, -- 889
		hasSessionSave = hasSessionSave, -- 890
		saveSessionNow = function() return saveCurrentSession() end, -- 891
		clearSessionNow = function() -- 892
			local ok = clearSession() -- 893
			if fe ~= nil then -- 894
				fe.menus:refreshSaveSlots() -- 894
			end -- 894
			return ok -- 895
		end, -- 892
		continueStory = function() return continueOfficialStory() end, -- 897
		listSaveSlots = function() return listSaveSlots() end, -- 898
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 899
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 900
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 901
		canSaveSession = function() return canSaveSession() end, -- 902
		saveNow = function() return saveSave(profile) end, -- 903
		getSaveFile = getSaveFile, -- 904
		isRelease = function() return isReleaseBuild() end, -- 905
		getReleaseVersion = function() -- 906
			local ____opt_61 = getReleaseConfig() -- 906
			return ____opt_61 and ____opt_61.version or "dev" -- 906
		end, -- 906
		toggleFullscreen = function() return toggleFullscreen() end, -- 907
		quitGame = function() return quitGame() end, -- 908
		handleBackButton = function() return handleBackButton() end, -- 909
		getViewport = function() return stageVp end, -- 910
		getTargetId = function() return getActiveTarget().id end, -- 911
		getTouchController = function() return input and input:getTouchControls() end, -- 912
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 913
		getGamepad = function() return input and input:getGamepadRouter() end, -- 914
		setGamepadSim = function(state) -- 915
			if input ~= nil then -- 916
				input:setGamepadSim(state) -- 916
			end -- 916
		end, -- 915
		injectTouch = function(phase, id, x, y, fromMouse) -- 918
			if input ~= nil then -- 919
				input:injectTouch( -- 919
					phase, -- 919
					id, -- 919
					x, -- 919
					y, -- 919
					fromMouse -- 919
				) -- 919
			end -- 919
		end, -- 918
		injectMouseEvent = function(phase, x, y, button) -- 921
			if input ~= nil then -- 922
				input:injectMouseEvent(phase, x, y, button) -- 922
			end -- 922
		end, -- 921
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 924
		setInputMode = function(m) -- 925
			if input ~= nil then -- 926
				input:setInputMode(m) -- 926
			end -- 926
		end, -- 925
		setModePref = function(pref) -- 928
			if input ~= nil then -- 929
				input:setModePref(pref) -- 929
			end -- 929
		end, -- 928
		applyViewportForTest = function(w, h) -- 931
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 932
				testViewportOverride = {w = w, h = h} -- 933
				viewW = w -- 934
				viewH = h -- 935
			else -- 935
				testViewportOverride = nil -- 937
				viewW = View.size.width -- 938
				viewH = View.size.height -- 939
			end -- 939
			applySize() -- 941
			return stageVp -- 942
		end, -- 931
		getToast = function() return fe and fe:getToastText() or "" end -- 944
	} -- 944
	if startScreen == "play" then -- 947
		ensurePlay() -- 948
	end -- 948
	parent:schedule(function(frameDt) -- 951
		tick(frameDt) -- 952
		return false -- 953
	end) -- 951
end -- 624
return ____exports -- 624
