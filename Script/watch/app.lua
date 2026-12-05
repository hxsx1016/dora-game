-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, isScriptedPhaseLocked, resetGateHpBeforeRetry, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, startTutorialStage, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastKbmActivitySeq, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown, lastSafeSig, safeProbeTimer -- 68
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
function safeSigOf(s) -- 68
	return (((((tostring(s.left) .. ",") .. tostring(s.right)) .. ",") .. tostring(s.top)) .. ",") .. tostring(s.bottom) -- 69
end -- 69
function trimUnusedCache() -- 72
	do -- 72
		pcall(function() -- 72
			Cache:removeUnused() -- 74
		end) -- 74
	end -- 74
	if fe ~= nil then -- 78
		fe.audio:prewarmUiAudio() -- 78
	end -- 78
end -- 78
function refreshViewportIfSafeChanged() -- 81
	if root == nil or viewW <= 0 or viewH <= 0 then -- 82
		return -- 83
	end -- 83
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 85
	local sig = safeSigOf(probe.safe) -- 86
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 87
		applySize() -- 94
	end -- 94
end -- 94
function randomRunSeed() -- 98
	return math.max( -- 99
		1, -- 99
		math.floor(math.abs(App.rand)) % 2147483646 -- 99
	) -- 99
end -- 99
function syncPowerMode() -- 127
	if not isDesktopNative() then -- 128
		return -- 129
	end -- 129
	local wantIdle = not windowFocused -- 132
	if lastAppliedIdle == wantIdle then -- 133
		return -- 134
	end -- 134
	lastAppliedIdle = wantIdle -- 136
	do -- 136
		pcall(function() -- 136
			App.idled = wantIdle -- 138
		end) -- 138
	end -- 138
end -- 138
function onFirstUserGesture() -- 144
	if audioUnlocked or fe == nil then -- 145
		return -- 146
	end -- 146
	audioUnlocked = true -- 148
	fe.audio:unlockAndResyncAfterGesture() -- 149
end -- 149
function toggleFullscreen() -- 152
	if not canToggleFullscreen() then -- 153
		return false -- 154
	end -- 154
	do -- 154
		local function ____catch() -- 154
			return true, false -- 165
		end -- 165
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 165
			local next = not App.fullScreen -- 157
			App.fullScreen = next -- 158
			if input ~= nil then -- 159
				input.settings.fullscreen = next -- 160
				saveControlSettings(input.settings) -- 161
			end -- 161
			return true, next -- 163
		end) -- 163
		if not ____try then -- 163
			____hasReturned, ____returnValue = ____catch() -- 163
		end -- 163
		if ____hasReturned then -- 163
			return ____returnValue -- 156
		end -- 156
	end -- 156
end -- 156
function slotDisplayName(slot) -- 169
	if slot == "auto" then -- 170
		return "自动存档" -- 170
	end -- 170
	if slot == 1 then -- 171
		return "档案一" -- 171
	end -- 171
	if slot == 2 then -- 172
		return "档案二" -- 172
	end -- 172
	return "档案三" -- 173
end -- 173
function quitGame(saveBeforeQuit) -- 176
	if saveBeforeQuit == nil then -- 176
		saveBeforeQuit = true -- 176
	end -- 176
	flushProfile() -- 177
	if saveBeforeQuit then -- 178
		saveCurrentSession() -- 178
	end -- 178
	if input ~= nil and isDesktopNative() then -- 179
		do -- 179
			pcall(function() -- 179
				input.settings.fullscreen = App.fullScreen -- 181
				if not App.fullScreen then -- 182
					local ws = App.winSize -- 183
					if ws.width >= 640 and ws.height >= 360 then -- 184
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 185
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 186
					end -- 186
				end -- 186
				saveControlSettings(input.settings) -- 189
			end) -- 189
		end -- 189
	end -- 189
	if input ~= nil then -- 194
		input:clearTransient(false) -- 194
	end -- 194
	if fe ~= nil then -- 195
		fe.audio:stopRoomTransient() -- 196
	end -- 196
	if not canQuitApp() then -- 198
		current = 0 -- 200
		play = nil -- 201
		clock:reset() -- 202
		if fe ~= nil then -- 203
			fe.audio:stopRoomTransient() -- 204
			fe.screen = "title" -- 205
			fe.menus:resetInput() -- 206
		end -- 206
		return -- 208
	end -- 208
	App:shutdown() -- 210
end -- 210
function canSaveSession() -- 327
	if fe == nil or play == nil or storyRun == nil then -- 328
		return false -- 329
	end -- 329
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 331
	if fe.screen ~= "play" and not pausedChapters then -- 332
		return false -- 333
	end -- 333
	if storyRun.source ~= "official" or play.run.source ~= "official" or play.run.finished then -- 335
		return false -- 336
	end -- 336
	if play.room.key == "tutorial" or play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 338
		return false -- 339
	end -- 339
	return true -- 341
end -- 341
function clearSessionForRestart(profileSaved) -- 345
	if profileSaved == nil then -- 345
		profileSaved = flushProfile() -- 345
	end -- 345
	if not profileSaved then -- 346
		if fe ~= nil then -- 347
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 347
		end -- 347
		return false -- 348
	end -- 348
	if not clearSession() then -- 350
		if fe ~= nil then -- 351
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 351
		end -- 351
		return false -- 352
	end -- 352
	if fe ~= nil then -- 354
		fe.menus:refreshSaveSlots() -- 354
	end -- 354
	return true -- 355
end -- 355
function exportSessionWithMeta() -- 358
	if play == nil then -- 359
		return nil -- 360
	end -- 360
	local snap = play:exportSession() -- 362
	snap.savedAt = nowUnixSeconds() -- 363
	snap.playSeconds = math.max( -- 364
		0, -- 364
		math.floor(runPlaySeconds) -- 364
	) -- 364
	return snap -- 365
end -- 365
function sessionMilestoneSignature(p) -- 368
	local inv = p.run.inventory -- 369
	local takenCount = 0 -- 370
	for k in pairs(p.run.taken) do -- 371
		if p.run.taken[k] == true then -- 372
			takenCount = takenCount + 1 -- 372
		end -- 372
	end -- 372
	local segCount = 0 -- 374
	for k in pairs(p.run.story.segments) do -- 375
		if p.run.story.segments[k] == true then -- 376
			segCount = segCount + 1 -- 376
		end -- 376
	end -- 376
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 378
end -- 378
function saveCurrentSession() -- 391
	if not canSaveSession() or play == nil then -- 392
		return false -- 393
	end -- 393
	local snap = exportSessionWithMeta() -- 395
	if snap == nil then -- 396
		return false -- 397
	end -- 397
	local ok = saveSession(snap) -- 399
	play.sessionDirty = not ok -- 400
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 401
	if ok then -- 402
		autosaveTimer = 0 -- 403
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 404
		lastAutosaveSig = sessionMilestoneSignature(play) -- 405
	end -- 405
	if fe ~= nil then -- 407
		fe.menus:refreshSaveSlots() -- 407
	end -- 407
	return ok -- 408
end -- 408
function saveToManualSlot(slot) -- 411
	if not canSaveSession() or play == nil then -- 412
		if fe ~= nil then -- 413
			fe:showToast("当前段落无法手动存档", 2) -- 413
		end -- 413
		return false -- 414
	end -- 414
	local snap = exportSessionWithMeta() -- 416
	if snap == nil then -- 417
		return false -- 418
	end -- 418
	local ok = saveSlot(slot, snap) -- 420
	if fe ~= nil then -- 421
		fe.menus:refreshSaveSlots() -- 421
	end -- 421
	if ok then -- 422
		if fe ~= nil then -- 423
			fe:showToast( -- 423
				"已保存至" .. slotDisplayName(slot), -- 423
				2 -- 423
			) -- 423
		end -- 423
	else -- 423
		if fe ~= nil then -- 425
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 425
		end -- 425
	end -- 425
	return ok -- 427
end -- 427
function deleteSaveSlotById(slot) -- 430
	local ok = deleteSlot(slot) -- 431
	if fe ~= nil then -- 432
		fe.menus:refreshSaveSlots() -- 432
	end -- 432
	if fe ~= nil then -- 433
		fe:showToast( -- 433
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 433
			2 -- 433
		) -- 433
	end -- 433
	return ok -- 434
end -- 434
function isScriptedPhaseLocked(roomKey, phase) -- 437
	if roomKey == "prologue" or roomKey == "city_night" then -- 438
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" then -- 439
			return true -- 441
		end -- 441
	end -- 441
	if roomKey == "gate" or roomKey == "city_night" then -- 444
		if phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" then -- 445
			return true -- 447
		end -- 447
	end -- 447
	if roomKey == "tower" then -- 450
		return phase == "tower-given" -- 451
	end -- 451
	return false -- 453
end -- 453
function resetGateHpBeforeRetry(p) -- 456
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then -- 457
		local previewHp = p:getGatePreviewHp() -- 459
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp -- 460
	end -- 460
end -- 460
function continueOfficialStory() -- 464
	return loadOfficialSlot("auto") -- 465
end -- 465
function loadOfficialSlot(slot) -- 468
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 469
		play:confirmEscortRestart() -- 471
		applyRoomTransition(play) -- 472
		if fe ~= nil then -- 473
			fe.screen = "play" -- 473
		end -- 473
		return play -- 474
	end -- 474
	local res = loadSlot(slot) -- 476
	if res.status ~= "ok" or res.state == nil then -- 477
		if fe ~= nil then -- 478
			fe.menus:refreshSaveSlots() -- 478
		end -- 478
		return nil -- 479
	end -- 479
	local s = res.state -- 481
	local idx = roomIndexByKey(s.roomKey) -- 482
	if idx < 0 then -- 483
		return nil -- 484
	end -- 484
	autosaveRetryAt = 0 -- 486
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 487
	autosaveTimer = 0 -- 488
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 489
	lastAutosaveSig = "" -- 490
	storyRun = createRun(s.seed, "official", profile) -- 491
	storyRun.checkpoint = s.checkpoint -- 492
	storyRun.story.route = s.route -- 493
	storyRun.story.hp = s.hp -- 494
	storyRun.story.maxHp = s.maxHp -- 495
	storyRun.story.hpAtGate = s.hpAtGate -- 496
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 497
	storyRun.story.settled = s.settled -- 498
	storyRun.story.phase = s.phase -- 499
	storyRun.story.countTick = s.countTick -- 500
	storyRun.story.phaseTick = s.phaseTick -- 501
	storyRun.story.handTicks = s.handTicks -- 502
	storyRun.story.handDone = s.handDone -- 503
	storyRun.story.lineSaid = s.lineSaid -- 504
	storyRun.story.tied = s.tied -- 505
	storyRun.story.carry = s.carry -- 506
	storyRun.story.escortDone = s.escortDone -- 507
	storyRun.story.craftedWeapon = s.craftedWeapon -- 508
	storyRun.story.equippedWeapon = s.equippedWeapon -- 509
	storyRun.inventory.wood = s.wood -- 510
	storyRun.inventory.bell = s.bell -- 511
	storyRun.inventory.scrap = s.scrap -- 512
	storyRun.inventory.wedge = s.wedge -- 513
	storyRun.inventory.ammo = s.ammo -- 514
	storyRun.inventory.shield = s.shield -- 515
	storyRun.inventory.pass = s.pass -- 516
	storyRun.inventory.quickbelt = s.quickbelt -- 517
	local k = 0 -- 518
	do -- 518
		k = 0 -- 519
		while k < #s.taken do -- 519
			storyRun.taken[s.taken[k + 1]] = true -- 520
			k = k + 1 -- 519
		end -- 519
	end -- 519
	do -- 519
		k = 0 -- 522
		while k < #s.segments do -- 522
			storyRun.story.segments[s.segments[k + 1]] = true -- 523
			k = k + 1 -- 522
		end -- 522
	end -- 522
	if s.campaignRoute ~= nil then -- 525
		storyRun.route = s.campaignRoute -- 526
	end -- 526
	if s.joined ~= nil then -- 528
		storyRun.joined = s.joined -- 529
	end -- 529
	if s.c1Latch ~= nil then -- 531
		storyRun.c1Latch = s.c1Latch -- 532
	end -- 532
	if s.c2Latch ~= nil then -- 534
		storyRun.c2Latch = s.c2Latch -- 535
	end -- 535
	if s.props ~= nil then -- 537
		do -- 537
			k = 0 -- 538
			while k < #s.props do -- 538
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 539
				local pid = parts[1] -- 540
				if pid ~= nil and pid ~= "" then -- 541
					local ____storyRun_props_42 = storyRun.props -- 542
					local ____temp_38 -- 543
					if parts[2] == nil then -- 543
						____temp_38 = true -- 543
					else -- 543
						____temp_38 = parts[2] == "1" -- 543
					end -- 543
					local ____temp_40 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 544
					local ____temp_41 = parts[4] == "1" -- 545
					local ____temp_39 -- 546
					if parts[5] == "1" then -- 546
						____temp_39 = true -- 546
					else -- 546
						____temp_39 = nil -- 546
					end -- 546
					____storyRun_props_42[pid] = {broken = ____temp_38, hp = ____temp_40, wedge = ____temp_41, revealed = ____temp_39} -- 542
				end -- 542
				k = k + 1 -- 538
			end -- 538
		end -- 538
	end -- 538
	local stTalents = createStoryTalents(s.seed) -- 551
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 552
		stTalents.randomState = s.talentSeed -- 553
	end -- 553
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 555
		stTalents.attempt = s.escortAttempt -- 556
	end -- 556
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 558
		stTalents.variant = s.escortVariant -- 559
	end -- 559
	stTalents.deferred = s.talentDeferred == true -- 561
	stTalents.room = s.talentRoom or "" -- 562
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 563
		do -- 563
			k = 0 -- 564
			while k < #s.talentRanks do -- 564
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 565
				local ____temp_43 -- 566
				if parts[1] ~= nil then -- 566
					____temp_43 = normalizeLegacyTalent(parts[1]) -- 566
				else -- 566
					____temp_43 = nil -- 566
				end -- 566
				local norm = ____temp_43 -- 566
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 567
				if norm ~= nil and rk > 0 then -- 568
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 569
				end -- 569
				k = k + 1 -- 564
			end -- 564
		end -- 564
	else -- 564
		stTalents.ranks.vitality = s.talentVitality or 0 -- 574
		stTalents.ranks.focus = s.talentReload or 0 -- 575
		stTalents.ranks.guard = s.talentGuard or 0 -- 576
		stTalents.ranks.salvage = s.talentCraft or 0 -- 577
	end -- 577
	if s.talentOffers ~= nil then -- 579
		do -- 579
			k = 0 -- 580
			while k < #s.talentOffers do -- 580
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 581
				if norm ~= nil then -- 582
					local ____stTalents_offers_44 = stTalents.offers -- 583
					____stTalents_offers_44[#____stTalents_offers_44 + 1] = norm -- 583
				end -- 583
				k = k + 1 -- 580
			end -- 580
		end -- 580
	end -- 580
	storyRun.story.talents = stTalents -- 587
	current = idx -- 588
	clock:reset() -- 589
	if fe ~= nil then -- 590
		fe.screen = "play" -- 591
	end -- 591
	play = nil -- 593
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 594
	local cur = play -- 595
	if cur ~= nil then -- 596
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 597
			cur.cartAxle = s.cartAxle -- 598
			cur.cartDocked = s.cartDocked -- 599
		end -- 599
		if (cur.room.key == "prologue" or cur.room.key == "city_night") and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 602
			cur.phase = "prologue-wake" -- 608
		end -- 608
		if cur.room.key == "gate" or cur.room.key == "city_night" and (string.find(s.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 610
			cur:restoreGateSession(s) -- 611
		end -- 611
		if cur.room.key == "north_road" and s.playerX ~= nil then -- 613
			if s.playerX >= 760 then -- 614
				cur.northCarryDone = true -- 614
			end -- 614
			if s.playerX >= 2460 then -- 615
				cur.northBenchRestDone = true -- 615
			end -- 615
		end -- 615
		if cur.room.key == "village" then -- 617
			if s.hasBottle == true then -- 618
				cur.hasBottle = true -- 618
			end -- 618
			if s.villagePassed == true then -- 619
				cur.passed = true -- 619
			end -- 619
		end -- 619
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 622
			cur.carryOn = true -- 623
			storyRun.story.carry = true -- 624
		end -- 624
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase) -- 626
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then -- 627
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth) -- 628
		end -- 628
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not ((cur.room.key == "gate" or cur.room.key == "city_night") and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then -- 630
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth) -- 633
		end -- 633
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then -- 635
			cur:restoreBracedShield(s.bracedShieldHp) -- 636
		end -- 636
		cur:protectResumeNpcOverlap() -- 638
		cur.cam.x = cur.player.x -- 639
		cur.cam.y = cur.player.y + 46 -- 640
		if fe ~= nil then -- 641
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH) -- 641
		end -- 641
	end -- 641
	return play -- 643
end -- 643
function flushProfile() -- 979
	local cur = play -- 980
	if cur ~= nil and cur.archiveDirty then -- 981
		cur.archiveDirty = false -- 982
		markProfilePending(profile) -- 983
	end -- 983
	local ok = flushSaveProfile() -- 985
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 986
	if not ok and cur ~= nil then -- 987
		cur.archiveDirty = true -- 988
	end -- 988
	if fe ~= nil then -- 990
		fe.menus:setArchiveState(profile) -- 990
	end -- 990
	return ok -- 991
end -- 991
function flushProfileOnFrame() -- 994
	if profilePending() and appClock < profileRetryAt then -- 995
		return false -- 995
	end -- 995
	return flushProfile() -- 996
end -- 996
function clearFinishedAutosave(p) -- 999
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 1000
		return -- 1001
	end -- 1001
	if hasSessionSave() then -- 1002
		if not clearSession() then -- 1003
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 1004
			return -- 1005
		end -- 1005
		if fe ~= nil then -- 1007
			fe.menus:refreshSaveSlots() -- 1007
		end -- 1007
	end -- 1007
	finishedAutosaveRetryAt = nil -- 1009
end -- 1009
function officialStartIndex() -- 1013
	local mp = profile.museumPhase -- 1014
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 1015
	if inMuseum then -- 1016
		return math.max( -- 1017
			0, -- 1017
			roomIndexByKey("museum") -- 1017
		) -- 1017
	end -- 1017
	local cn = roomIndexByKey("city_night") -- 1019
	return cn >= 0 and cn or 0 -- 1020
end -- 1020
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 1023
	if roomKey == "gate" or roomKey == "city_night" then -- 1031
		if gatePreset == "injured" then -- 1032
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 1033
		end -- 1033
		return -- 1035
	end -- 1035
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then -- 1037
		targetRun.joined = true -- 1038
		return -- 1039
	end -- 1039
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1041
		targetRun.story.route = "child" -- 1043
		targetRun.story.settled = true -- 1044
		targetRun.story.countTick = 1440 -- 1045
	elseif roomKey == "gatepath" or roomKey == "north_road" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 1046
		targetRun.story.route = "soldier" -- 1048
		targetRun.story.settled = true -- 1049
		targetRun.joined = true -- 1050
		targetRun.story.handDone = true -- 1051
		targetRun.story.tied = true -- 1052
		local ____targetRun_story_89 = targetRun.story -- 1053
		targetRun.story.maxHpAtGate = 3 -- 1053
		____targetRun_story_89.hpAtGate = 3 -- 1053
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1054
			targetRun.story.carry = true -- 1055
		end -- 1055
		if roomKey == "escort4" or roomKey == "escort5" then -- 1057
			targetRun.inventory.wood = 2 -- 1058
			targetRun.inventory.bell = 1 -- 1059
		end -- 1059
		if roomKey == "escort3" or roomKey == "north_road" then -- 1061
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1062
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1063
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1064
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1065
		end -- 1065
	end -- 1065
end -- 1023
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset, zoneIdx) -- 1070
	if source == nil then -- 1072
		source = "debug" -- 1072
	end -- 1072
	if fresh == nil then -- 1073
		fresh = false -- 1073
	end -- 1073
	current = idx -- 1079
	clock:reset() -- 1080
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1082
		fe.audio:setAppSuspended(false) -- 1083
		fe.audio:diagEvent("enter-room-resume:" .. tostring(ROOMS[idx + 1] ~= nil and ROOMS[idx + 1].key or idx)) -- 1084
	end -- 1084
	if fe ~= nil then -- 1086
		fe.screen = "play" -- 1087
	end -- 1087
	play = nil -- 1089
	if fresh or source == "chapter" or storyRun == nil then -- 1091
		storyRun = createRun( -- 1092
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1092
			source, -- 1092
			profile -- 1092
		) -- 1092
		if fresh or source == "official" then -- 1093
			autosaveRetryAt = 0 -- 1094
			autosaveCooldown = 0 -- 1095
			runPlaySeconds = 0 -- 1096
			autosaveTimer = 0 -- 1097
			lastAutosaveSig = "" -- 1098
		end -- 1098
		if source == "chapter" then -- 1100
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1101
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1102
		end -- 1102
	else -- 1102
		storyRun.source = source -- 1105
	end -- 1105
	ensurePlay() -- 1107
	local firstPlay = play -- 1109
	if firstPlay ~= nil then -- 1110
		local key = ROOMS[current + 1].key -- 1111
		if key == "city_night" and zoneIdx ~= nil and zoneIdx > 0 then -- 1112
			firstPlay:applyCityNightZone(zoneIdx) -- 1113
			if fe ~= nil then -- 1114
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1114
			end -- 1114
		elseif key == "north_road" and zoneIdx ~= nil then -- 1115
			firstPlay:applyNorthRoadZone(zoneIdx) -- 1116
			if fe ~= nil then -- 1117
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1117
			end -- 1117
		elseif (key == "prologue" or key == "city_night") and (fresh and source == "official" or source == "chapter") then -- 1118
			firstPlay.phase = "prologue-wake" -- 1120
		end -- 1120
	end -- 1120
	flushProfile() -- 1123
end -- 1123
function startTutorialStage() -- 1127
	clock:reset() -- 1128
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1129
		fe.audio:setAppSuspended(false) -- 1130
		fe.audio:diagEvent("enter-tutorial-resume") -- 1131
	end -- 1131
	if fe ~= nil then -- 1133
		fe.screen = "play" -- 1134
	end -- 1134
	local tutRun = createRun( -- 1136
		20261204, -- 1136
		"tutorial", -- 1136
		createArchive() -- 1136
	) -- 1136
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1137
	local reg = _G.package.loaded -- 1138
	reg["watch.play"] = play -- 1139
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1140
	if fe ~= nil then -- 1141
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1142
	end -- 1142
	return play -- 1144
end -- 1144
function applySize() -- 1147
	if root == nil then -- 1148
		return -- 1149
	end -- 1149
	root.size = Size(viewW, viewH) -- 1151
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1152
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1153
	lastSafeSig = safeSigOf(stageVp.safe) -- 1154
	if input ~= nil then -- 1155
		input:setStageViewport(stageVp) -- 1156
	end -- 1156
	if fe ~= nil then -- 1158
		fe:setStagePlacement(stageVp) -- 1159
	end -- 1159
end -- 1159
function syncFrameAdapters(frameDt) -- 1163
	if input == nil then -- 1164
		return -- 1165
	end -- 1165
	local target = input.target -- 1167
	if not target.supportsTouch and not target.supportsGamepad then -- 1168
		return -- 1169
	end -- 1169
	local p = play -- 1171
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1172
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1173
		p, -- 1175
		stageVp.stageW, -- 1175
		stageVp.stageH, -- 1175
		input:isTouchMode() -- 1175
	) or ({}) -- 1176
	local isFs = false -- 1178
	if target:canToggleFullscreen() then -- 1179
		do -- 1179
			local function ____catch() -- 1179
				isFs = false -- 1183
			end -- 1183
			local ____try = pcall(function() -- 1183
				isFs = App.fullScreen -- 1181
			end) -- 1181
			if not ____try then -- 1181
				____catch() -- 1181
			end -- 1181
		end -- 1181
	end -- 1181
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1186
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait -- 1188
	local hudPauseBox = isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1189
	local tutorialQuick = isPlayMode and fe ~= nil and p ~= nil and p.room.key == "tutorial" and p.tutorialGuide ~= nil and p.tutorialGuide.completed ~= true and not p.paused and fe:getTutorialQuickBoxes(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1195
	local ____temp_96 -- 1199
	if isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.reloadOpen and not p.craftBench.active and not p.talentModalActive and not p.escortFailed then -- 1199
		____temp_96 = fe:getJitTipCloseRect(stageVp.stageW, stageVp.stageH) -- 1201
	else -- 1201
		____temp_96 = nil -- 1202
	end -- 1202
	local jitTipClose = ____temp_96 -- 1199
	local ____input_128 = input -- 1203
	local ____input_syncFrame_129 = input.syncFrame -- 1203
	local ____stageVp_120 = stageVp -- 1204
	local ____temp_121 = fe ~= nil and fe.screen or "title" -- 1206
	local ____storyRun_122 = storyRun -- 1208
	local ____isPlayMode_99 -- 1209
	if isPlayMode then -- 1209
		____isPlayMode_99 = fe and fe.cam -- 1209
	else -- 1209
		____isPlayMode_99 = nil -- 1209
	end -- 1209
	local ____input_123 = input -- 1210
	local ____temp_100 -- 1211
	if fe ~= nil then -- 1211
		____temp_100 = fe.contract:isAssistHintsEnabled() -- 1211
	else -- 1211
		____temp_100 = true -- 1211
	end -- 1211
	local ____temp_101 -- 1212
	if fe ~= nil then -- 1212
		____temp_101 = fe.audio:isAllMuted() -- 1212
	else -- 1212
		____temp_101 = false -- 1212
	end -- 1212
	local ____isFs_124 = isFs -- 1213
	local ____storyTalentBoxes_125 = storyTalentBoxes -- 1214
	local ____temp_102 -- 1215
	if p and fe then -- 1215
		____temp_102 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1215
	else -- 1215
		____temp_102 = nil -- 1215
	end -- 1215
	local ____temp_126 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1216
	local ____temp_127 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1217
	local ____p_reloadOpen_111 -- 1218
	if p and p.reloadOpen then -- 1218
		____p_reloadOpen_111 = fe and fe:getReloadWheelLayout() -- 1218
	else -- 1218
		____p_reloadOpen_111 = nil -- 1218
	end -- 1218
	local ____p_craftBench_active_116 -- 1219
	if p and p.craftBench.active then -- 1219
		____p_craftBench_active_116 = fe and fe:getCraftBenchSelectedIndex() -- 1219
	else -- 1219
		____p_craftBench_active_116 = nil -- 1219
	end -- 1219
	local ____temp_119 = fe and fe.roguelikeUi:isLedgerOpen() -- 1220
	if ____temp_119 == nil then -- 1220
		____temp_119 = false -- 1220
	end -- 1220
	____input_syncFrame_129(____input_128, { -- 1203
		viewport = ____stageVp_120, -- 1204
		mode = 1, -- 1205
		screen = ____temp_121, -- 1206
		play = p, -- 1207
		run = ____storyRun_122, -- 1208
		cam = ____isPlayMode_99, -- 1209
		input = ____input_123, -- 1210
		assistHintsEnabled = ____temp_100, -- 1211
		isMuted = ____temp_101, -- 1212
		isFullscreen = ____isFs_124, -- 1213
		storyTalentBoxes = ____storyTalentBoxes_125, -- 1214
		escortDeathBoxes = ____temp_102, -- 1215
		ledgerBox = ____temp_126, -- 1216
		talentToggleBox = ____temp_127, -- 1217
		reloadWheelLayout = ____p_reloadOpen_111, -- 1218
		craftSelectedIdx = ____p_craftBench_active_116, -- 1219
		ledgerOpen = ____temp_119, -- 1220
		settingsOpen = settingsOpen, -- 1221
		hudPauseBox = hudPauseBox, -- 1222
		tutorialQuick = tutorialQuick, -- 1223
		jitTipClose = jitTipClose, -- 1224
		dt = frameDt -- 1225
	}) -- 1225
end -- 1225
function renderTouchOverlay() -- 1229
	if input ~= nil then -- 1230
		input:renderOverlay() -- 1230
	end -- 1230
end -- 1230
function tick(frameDt) -- 1233
	appClock = appClock + math.min( -- 1234
		0.05, -- 1234
		math.max(0, frameDt) -- 1234
	) -- 1234
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1235
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1236
	if w ~= viewW or h ~= viewH then -- 1237
		viewW = w -- 1238
		viewH = h -- 1239
		applySize() -- 1240
	elseif isMobilePlatform() then -- 1241
		safeProbeTimer = safeProbeTimer + math.min( -- 1243
			0.1, -- 1243
			math.max(0, frameDt) -- 1243
		) -- 1243
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1244
			safeProbeTimer = 0 -- 1245
			refreshViewportIfSafeChanged() -- 1246
		end -- 1246
	end -- 1246
	if input == nil then -- 1249
		return -- 1250
	end -- 1250
	local prevInputMode = input.inputMode -- 1252
	syncFrameAdapters(frameDt) -- 1253
	input:update(frameDt) -- 1254
	if input.inputMode ~= prevInputMode then -- 1255
		syncFrameAdapters(0) -- 1257
	end -- 1257
	if input.userInteracted then -- 1260
		onFirstUserGesture() -- 1261
	end -- 1261
	if input.kbmActivitySeq ~= lastKbmActivitySeq then -- 1265
		lastKbmActivitySeq = input.kbmActivitySeq -- 1266
		if not windowFocused then -- 1267
			windowFocused = true -- 1268
			syncPowerMode() -- 1269
		end -- 1269
	end -- 1269
	if fe ~= nil and windowFocused and fe.audio:isAppSuspended() then -- 1274
		fe.audio:setAppSuspended(false) -- 1275
		local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 1276
		fe.audio:setPaused(pausedNow) -- 1277
		fe.audio:diagEvent("watchdog-resume") -- 1278
	end -- 1278
	if pendingWinSizeSaveTimer > 0 then -- 1280
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1281
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1282
			do -- 1282
				pcall(function() -- 1282
					if not App.fullScreen then -- 1284
						local ws = App.winSize -- 1285
						if ws.width >= 640 and ws.height >= 360 then -- 1286
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1287
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1288
							saveControlSettings(input.settings) -- 1289
						end -- 1289
					end -- 1289
				end) -- 1289
			end -- 1289
		end -- 1289
	end -- 1289
	if input.muteTogglePressed and fe ~= nil then -- 1297
		input.muteTogglePressed = false -- 1298
		local muted = fe.audio:toggleAllMuted() -- 1299
		input.settings.muted = muted -- 1300
		saveControlSettings(input.settings) -- 1301
	end -- 1301
	if input.fullscreenTogglePressed then -- 1303
		input.fullscreenTogglePressed = false -- 1304
		toggleFullscreen() -- 1305
	end -- 1305
	syncPowerMode() -- 1307
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1308
		startupNoticeShown = true -- 1309
		local rel = getReleaseConfig() -- 1310
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1311
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1312
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1313
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1314
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1315
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1316
		end -- 1316
	end -- 1316
	if input.artifactTogglePressed then -- 1319
		input.artifactTogglePressed = false -- 1320
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1321
			play:toggleArtifactWeapon() -- 1323
		end -- 1323
	end -- 1323
	if input.bottleCanceled and play ~= nil then -- 1326
		input.bottleCanceled = false -- 1327
		play:cancelBottleAim(input) -- 1328
	end -- 1328
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1331
		if fe:canPickStoryTalent(play) then -- 1334
			play:chooseTalent(input.pickRoom - 1) -- 1335
		end -- 1335
	end -- 1335
	input.pickRoom = 0 -- 1338
	tickFrontend(frameDt) -- 1339
	renderTouchOverlay() -- 1340
end -- 1340
function registerPlay() -- 1344
	local reg = _G.package.loaded -- 1345
	reg["watch.play"] = play -- 1346
	reg["watch.room"] = ROOMS[current + 1].key -- 1347
end -- 1347
function ensurePlay(resume) -- 1351
	if storyRun == nil then -- 1354
		storyRun = createRun(20261124, "debug", profile) -- 1355
	end -- 1355
	finishedAutosaveRetryAt = 0 -- 1357
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1358
	registerPlay() -- 1359
	clock:reset() -- 1360
	if fe ~= nil then -- 1361
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1362
	end -- 1362
end -- 1362
function applyRoomTransition(p) -- 1367
	if p.wantRoom == "" then -- 1368
		return false -- 1369
	end -- 1369
	local key = p.wantRoom -- 1371
	p.wantRoom = "" -- 1372
	local idx = roomIndexByKey(key) -- 1373
	if idx < 0 then -- 1374
		return false -- 1375
	end -- 1375
	local profileSaved = flushProfile() -- 1380
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1381
		p.restartStory = false -- 1382
		if fe ~= nil then -- 1383
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1384
			fe.screen = "epilogue" -- 1385
		end -- 1385
		if input ~= nil then -- 1387
			input:clearTransient(true) -- 1387
		end -- 1387
		return true -- 1388
	end -- 1388
	local leaving = p:drainEvents() -- 1390
	if p.restartStory then -- 1391
		local nextSource = storyRun and storyRun.source or "debug" -- 1392
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1393
		storyRun = createRun(nextSeed, nextSource, profile) -- 1394
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1395
		storyRun.story.hp = storyRun.story.maxHp -- 1397
	end -- 1397
	current = idx -- 1399
	trimUnusedCache() -- 1400
	ensurePlay() -- 1401
	local fresh = play -- 1402
	if fresh ~= nil then -- 1403
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then -- 1404
			fresh.phase = "prologue-wake" -- 1405
		end -- 1405
		fresh:adoptEvents(leaving) -- 1407
	end -- 1407
	if not p.restartStory then -- 1409
		saveCurrentSession() -- 1410
	end -- 1410
	clock:reset() -- 1412
	return true -- 1413
end -- 1413
function tickFrontend(frameDt) -- 1416
	if fe == nil or input == nil then -- 1417
		return -- 1418
	end -- 1418
	if fe.screen ~= "play" then -- 1422
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1423
		local ____profilePending_result_142 -- 1424
		if profilePending() then -- 1424
			____profilePending_result_142 = flushProfileOnFrame() -- 1424
		else -- 1424
			____profilePending_result_142 = retryCleanup -- 1424
		end -- 1424
		local resumeCleanup = ____profilePending_result_142 -- 1424
		if resumeCleanup and play ~= nil then -- 1425
			clearFinishedAutosave(play) -- 1426
		end -- 1426
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1428
		input:consumeEdges() -- 1429
		if act.type == "splashDone" then -- 1430
			fe.menus:resetInput() -- 1431
			fe.screen = "title" -- 1432
		elseif act.type == "continue" then -- 1433
			if continueOfficialStory() == nil then -- 1434
				fe:showToast("读取存档失败", 2.2) -- 1435
			end -- 1435
		elseif act.type == "start" or act.type == "replayStory" then -- 1437
			if clearSessionForRestart() then -- 1438
				enterPlayRoom( -- 1438
					officialStartIndex(), -- 1438
					"official", -- 1438
					true -- 1438
				) -- 1438
			end -- 1438
		elseif act.type == "startTutorial" then -- 1439
			startTutorialStage() -- 1440
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1441
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1442
				fe.menus:confirmUnsavedExit(act) -- 1443
			else -- 1443
				enterPlayRoom( -- 1445
					act.roomIndex, -- 1445
					"chapter", -- 1445
					false, -- 1445
					nil, -- 1445
					act.route, -- 1445
					act.gatePreset, -- 1445
					act.zoneIdx -- 1445
				) -- 1445
			end -- 1445
		elseif act.type == "openChapters" then -- 1447
			fe.menus:setArchiveState(profile) -- 1448
			fe.menus:refreshSaveSlots() -- 1449
			fe.menus:openChapters() -- 1450
			fe.screen = "chapters" -- 1451
		elseif act.type == "openControls" then -- 1452
			fe.menus:resetInput() -- 1453
			fe.screen = "controls" -- 1454
		elseif act.type == "openSaves" then -- 1455
			fe.menus:openSaves(false) -- 1456
			fe.screen = "saves" -- 1457
		elseif act.type == "openSettings" then -- 1458
			fe.menus:openSettings() -- 1459
			fe.screen = "settings" -- 1460
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1461
			if loadOfficialSlot(act.slot) ~= nil then -- 1462
				fe:showToast( -- 1463
					"已读取" .. slotDisplayName(act.slot), -- 1463
					2 -- 1463
				) -- 1463
			else -- 1463
				fe:showToast("读取存档失败", 2.2) -- 1465
			end -- 1465
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1467
			deleteSaveSlotById(act.slot) -- 1468
		elseif act.type == "openHistory" then -- 1469
			fe.menus:openHistory(true) -- 1470
			fe.screen = "history" -- 1471
		elseif act.type == "backEpilogue" then -- 1472
			fe.menus:resetInput() -- 1473
			fe.screen = "epilogue" -- 1474
		elseif act.type == "backTitle" then -- 1475
			fe.menus:resetInput() -- 1476
			fe.screen = "title" -- 1477
		elseif act.type == "backPause" then -- 1478
			fe.menus:resetInput() -- 1479
			fe.screen = "play" -- 1480
		elseif act.type == "quit" then -- 1481
			quitGame() -- 1482
		end -- 1482
		return -- 1484
	end -- 1484
	if play == nil then -- 1488
		ensurePlay() -- 1489
	end -- 1489
	if play == nil then -- 1491
		return -- 1492
	end -- 1492
	local p = play -- 1494
	p.aimX = input.mx -- 1496
	p.aimY = input.my -- 1497
	local zoneTap = input.touchZoneTap -- 1499
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1500
		input.touchZoneTap = "" -- 1500
	end -- 1500
	if not p.paused and zoneTap ~= "" then -- 1503
		if zoneTap == "tactical:use" then -- 1504
			p:useTacticalItem() -- 1505
			input.fire.pressed = false -- 1506
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1507
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1508
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1509
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1510
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1511
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1512
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1513
			fe.roguelikeUi:closeLedger() -- 1514
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 1515
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1516
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1517
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1518
			fe:confirmCraftBenchFromTouch(p) -- 1519
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1520
			local cIdx = __TS__ParseInt( -- 1521
				string.sub(zoneTap, 12), -- 1521
				10 -- 1521
			) -- 1521
			if cIdx >= 0 then -- 1522
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1523
			end -- 1523
		elseif zoneTap == "tutorial:reset" and p.room.key == "tutorial" then -- 1525
			local ____opt_145 = p.tutorialDirector -- 1526
			if ____opt_145 ~= nil then -- 1526
				____opt_145:resetStep(p) -- 1526
			end -- 1526
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1527
			input.fire.pressed = false -- 1528
		elseif zoneTap == "tutorial:skip" and p.room.key == "tutorial" then -- 1529
			local ____opt_147 = p.tutorialDirector -- 1530
			if ____opt_147 ~= nil then -- 1530
				____opt_147:skipStep(p) -- 1530
			end -- 1530
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1531
			input.fire.pressed = false -- 1532
		elseif zoneTap == "jit:dismiss" then -- 1533
			local jitKind = fe.jitTip.activeKind -- 1534
			if jitKind == "reload" and not input.settings.reloadTipSeen then -- 1535
				input.settings.reloadTipSeen = true -- 1536
				saveControlSettings(input.settings) -- 1537
			elseif jitKind == "craft" and not input.settings.craftTipSeen then -- 1538
				input.settings.craftTipSeen = true -- 1539
				saveControlSettings(input.settings) -- 1540
			end -- 1540
			fe.jitTip:dismiss() -- 1542
			input.fire.pressed = false -- 1543
		end -- 1543
	end -- 1543
	if not p.paused and p.escortFailed then -- 1548
		local deathAction = "" -- 1549
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1550
			deathAction = "retry" -- 1551
		elseif zoneTap == "escort:title" then -- 1552
			deathAction = "title" -- 1553
		else -- 1553
			if input.navLeft or input.navPrevTab then -- 1555
				fe.roguelikeUi.deathSelected = 0 -- 1556
			elseif input.navRight or input.navNextTab then -- 1557
				fe.roguelikeUi.deathSelected = 1 -- 1558
			end -- 1558
			if input.pause.pressed or input.navBack then -- 1560
				deathAction = "title" -- 1561
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1562
				deathAction = "retry" -- 1563
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1564
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1565
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1566
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1568
			end -- 1568
		end -- 1568
		if deathAction == "retry" then -- 1571
			input:consumeEdges() -- 1572
			p:confirmEscortRestart() -- 1573
			applyRoomTransition(p) -- 1574
			return -- 1575
		end -- 1575
		if deathAction == "title" then -- 1577
			input:consumeEdges() -- 1578
			fe.audio:stopRoomTransient() -- 1579
			fe.menus:resetInput() -- 1580
			fe.screen = "title" -- 1581
			input:clearTransient(true) -- 1582
			return -- 1583
		end -- 1583
		input.pause.pressed = false -- 1585
		input.retry.pressed = false -- 1586
		input.fire.pressed = false -- 1587
	end -- 1587
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1590
		clock:reset() -- 1591
		fe:renderPlay( -- 1592
			frameDt, -- 1592
			p, -- 1592
			input, -- 1592
			stageVp.stageW, -- 1592
			stageVp.stageH -- 1592
		) -- 1592
		input:consumeEdges() -- 1593
		return -- 1594
	end -- 1594
	local offers = p:getStoryTalentOffers() -- 1597
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1598
		if fe.hud.talentSelected >= #offers then -- 1599
			fe.hud.talentSelected = 0 -- 1600
		end -- 1600
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1602
			local idx = __TS__ParseInt( -- 1603
				string.sub(zoneTap, 8), -- 1603
				10 -- 1603
			) -- 1603
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1604
				fe.hud.talentSelected = idx -- 1605
				input.fire.pressed = false -- 1606
			end -- 1606
		else -- 1606
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1609
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1612
			if totalDelta ~= 0 then -- 1613
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1614
				input.talentDelta = 0 -- 1615
			end -- 1615
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1617
				p:chooseTalent(fe.hud.talentSelected) -- 1618
				input.talentConfirm = false -- 1619
				input.fire.pressed = false -- 1620
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1621
				input.fire.pressed = false -- 1623
			end -- 1623
		end -- 1623
	end -- 1623
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1629
		if input.navConfirm then -- 1630
			input.interact.pressed = true -- 1631
		end -- 1631
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1633
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1634
			local profileSaved = flushProfile() -- 1635
			if profileSaved then -- 1636
				clearFinishedAutosave(p) -- 1636
			end -- 1636
			fe.audio:stopRoomTransient() -- 1637
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1638
			fe.screen = "epilogue" -- 1642
			input:clearTransient(true) -- 1643
			input:consumeEdges() -- 1644
			return -- 1645
		end -- 1645
	end -- 1645
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1649
		p:closeCraftBench() -- 1650
		input:consumeEdges() -- 1651
		return -- 1652
	end -- 1652
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1654
		input.pause.pressed = true -- 1655
		input.fire.pressed = false -- 1656
		input.fire.held = false -- 1657
		input.uiPressed = false -- 1658
	end -- 1658
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1660
		p.paused = true -- 1661
		p:cancelBottleAim(input) -- 1662
		saveCurrentSession() -- 1663
		fe.menus:openPause() -- 1664
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 1665
		input:clearTransient(true) -- 1666
		input:consumeEdges() -- 1667
	end -- 1667
	if p.paused then -- 1670
		clock:reset() -- 1672
		local pauseAct = fe:renderPlay( -- 1673
			frameDt, -- 1673
			p, -- 1673
			input, -- 1673
			stageVp.stageW, -- 1673
			stageVp.stageH -- 1673
		) -- 1673
		input:consumeEdges() -- 1674
		if pauseAct.type == "resume" then -- 1675
			p.paused = false -- 1676
		elseif pauseAct.type == "tutorialResetStep" then -- 1677
			p.paused = false -- 1678
			local ____opt_149 = p.tutorialDirector -- 1679
			if ____opt_149 ~= nil then -- 1679
				____opt_149:resetStep(p) -- 1679
			end -- 1679
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1680
		elseif pauseAct.type == "tutorialSkipStep" then -- 1681
			p.paused = false -- 1682
			local ____opt_151 = p.tutorialDirector -- 1683
			if ____opt_151 ~= nil then -- 1683
				____opt_151:skipStep(p) -- 1683
			end -- 1683
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1684
		elseif pauseAct.type == "retry" then -- 1685
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1686
				p:restartEscortRun() -- 1687
				applyRoomTransition(p) -- 1688
			else -- 1688
				resetGateHpBeforeRetry(p) -- 1690
				ensurePlay({checkpoint = p.checkpoint}) -- 1691
			end -- 1691
		elseif pauseAct.type == "openChapters" then -- 1693
			fe.audio:stopRoomTransient() -- 1694
			fe.audio:setPaused(false) -- 1695
			fe.menus:setArchiveState(profile) -- 1696
			fe.menus:refreshSaveSlots() -- 1697
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or nil) -- 1698
			fe.menus:openChapters(current, p.storyRoute, activeZone) -- 1703
			fe.screen = "chapters" -- 1704
		elseif pauseAct.type == "toggleFullscreen" then -- 1705
			toggleFullscreen() -- 1706
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1707
			saveToManualSlot(pauseAct.slot) -- 1708
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1709
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1710
				fe:showToast( -- 1711
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1711
					2 -- 1711
				) -- 1711
			else -- 1711
				fe:showToast("读取存档失败", 2.2) -- 1713
			end -- 1713
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1715
			deleteSaveSlotById(pauseAct.slot) -- 1716
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1717
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1718
				fe.menus:confirmUnsavedExit(pauseAct) -- 1719
			elseif pauseAct.type == "quit" then -- 1720
				quitGame(false) -- 1721
			else -- 1721
				fe.menus:refreshSaveSlots() -- 1723
				fe.audio:stopRoomTransient() -- 1724
				trimUnusedCache() -- 1725
				fe.menus:resetInput() -- 1726
				fe.screen = "title" -- 1727
			end -- 1727
		end -- 1727
		return -- 1730
	end -- 1730
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1733
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" -- 1734
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then -- 1737
		input:consumeEdges() -- 1738
		if p.room.key == "tutorial" then -- 1739
			local ____opt_153 = p.tutorialDirector -- 1740
			if ____opt_153 ~= nil then -- 1740
				____opt_153:resetStep(p) -- 1740
			end -- 1740
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1741
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then -- 1742
			p:restartEscortRun() -- 1744
			applyRoomTransition(p) -- 1745
		else -- 1745
			resetGateHpBeforeRetry(p) -- 1748
			ensurePlay({checkpoint = p.checkpoint}) -- 1749
		end -- 1749
		return -- 1751
	end -- 1751
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1754
	if worldPromptClick == "tap" then -- 1755
		input.interact.pressed = true -- 1756
		input.interact.held = true -- 1757
		input.frameInteractPressed = true -- 1758
		input.fire.pressed = false -- 1759
		input.fire.held = false -- 1760
	elseif worldPromptClick == "hold" then -- 1761
		if input.uiPressed or input.fire.pressed then -- 1762
			input.interact.pressed = true -- 1763
			input.frameInteractPressed = true -- 1764
		end -- 1764
		input.interact.held = true -- 1766
		input.fire.pressed = false -- 1767
		input.fire.held = false -- 1768
	end -- 1768
	local ____temp_157 = p.room.key == "tutorial" -- 1771
	if ____temp_157 then -- 1771
		local ____opt_155 = p.tutorialGuide -- 1771
		____temp_157 = (____opt_155 and ____opt_155.completed) == true -- 1771
	end -- 1771
	local tutorialDoneModal = ____temp_157 -- 1771
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1772
	local i = 0 -- 1773
	do -- 1773
		i = 0 -- 1774
		while i < steps do -- 1774
			input:beginStep(i == 0) -- 1775
			p:update(STEP, input) -- 1776
			input:endStep() -- 1777
			if p.wantRoom ~= "" then -- 1778
				break -- 1779
			end -- 1779
			i = i + 1 -- 1774
		end -- 1774
	end -- 1774
	if applyRoomTransition(p) then -- 1784
		return -- 1785
	end -- 1785
	local profileSaved = flushProfileOnFrame() -- 1789
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1790
		runPlaySeconds = runPlaySeconds + math.min( -- 1791
			0.1, -- 1791
			math.max(0, frameDt) -- 1791
		) -- 1791
		autosaveTimer = autosaveTimer + math.min( -- 1792
			0.1, -- 1792
			math.max(0, frameDt) -- 1792
		) -- 1792
		if autosaveCooldown > 0 then -- 1793
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1794
		end -- 1794
	end -- 1794
	if p.run.finished then -- 1797
		if profileSaved then -- 1798
			clearFinishedAutosave(p) -- 1798
		end -- 1798
	elseif p.sessionDirty then -- 1799
		if appClock >= autosaveRetryAt then -- 1800
			saveCurrentSession() -- 1800
		end -- 1800
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1801
		local sig = sessionMilestoneSignature(p) -- 1802
		if lastAutosaveSig == "" then -- 1803
			lastAutosaveSig = sig -- 1804
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1805
			saveCurrentSession() -- 1806
		end -- 1806
	end -- 1806
	local playAct = fe:renderPlay( -- 1809
		frameDt, -- 1809
		p, -- 1809
		input, -- 1809
		stageVp.stageW, -- 1809
		stageVp.stageH -- 1809
	) -- 1809
	if playAct.type == "tutorialResetStep" then -- 1810
		local ____opt_158 = p.tutorialDirector -- 1811
		if ____opt_158 ~= nil then -- 1811
			____opt_158:resetStep(p) -- 1811
		end -- 1811
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1812
	elseif playAct.type == "tutorialSkipStep" then -- 1813
		local ____opt_160 = p.tutorialDirector -- 1814
		if ____opt_160 ~= nil then -- 1814
			____opt_160:skipStep(p) -- 1814
		end -- 1814
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1815
	elseif playAct.type == "start" then -- 1816
		input:clearTransient(true) -- 1817
		if clearSessionForRestart() then -- 1818
			enterPlayRoom( -- 1818
				officialStartIndex(), -- 1818
				"official", -- 1818
				true -- 1818
			) -- 1818
		end -- 1818
	elseif playAct.type == "toTitle" then -- 1819
		fe.menus:refreshSaveSlots() -- 1820
		fe.audio:stopRoomTransient() -- 1821
		trimUnusedCache() -- 1822
		fe.menus:resetInput() -- 1823
		fe.screen = "title" -- 1824
		input:clearTransient(true) -- 1825
	end -- 1825
end -- 1825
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
lastKbmActivitySeq = 0 -- 60
pendingWinSizeSaveTimer = -1 -- 62
startupNoticeShown = false -- 63
lastSafeSig = "" -- 64
safeProbeTimer = 0 -- 65
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 66
local function isReleaseBuild() -- 102
	return isReleaseMode() -- 103
end -- 102
--- 统一应用「窗口/应用前台焦点」状态：真实 AppEvent 路径与验收模拟共用同一入口，
-- 保证音频挂起/恢复、电源空闲与前台判定只有一份实现。
local function applyWindowFocusState(focused, eventLabel) -- 110
	windowFocused = focused -- 111
	if fe ~= nil then -- 112
		if focused then -- 113
			fe.audio:setAppSuspended(false) -- 115
			local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 116
			fe.audio:setPaused(pausedNow) -- 117
			fe.audio:diagEvent(("focusGained(" .. eventLabel) .. ")") -- 118
		else -- 118
			fe.audio:diagEvent(("focusLost(" .. eventLabel) .. ")") -- 120
			fe.audio:setAppSuspended(true) -- 121
		end -- 121
	end -- 121
	syncPowerMode() -- 124
end -- 110
local function handleBackButton() -- 213
	if fe == nil then -- 214
		return -- 215
	end -- 215
	if fe.screen == "splash" then -- 217
		fe.menus:resetSplash() -- 218
		fe.screen = "title" -- 219
		fe.menus:resetInput() -- 220
		return -- 221
	end -- 221
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 223
		fe.menus:triggerBack() -- 224
		return -- 225
	end -- 225
	if fe.screen == "title" then -- 227
		if not canQuitApp() then -- 228
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 229
			return -- 230
		end -- 230
		if appClock - lastBackPressClock <= 2 then -- 232
			quitGame() -- 233
		else -- 233
			lastBackPressClock = appClock -- 235
			fe:showToast("再按一次返回退出游戏", 2) -- 236
		end -- 236
		return -- 238
	end -- 238
	if fe.screen == "play" and play ~= nil then -- 240
		if play.escortFailed then -- 241
			fe.audio:stopRoomTransient() -- 242
			fe.menus:resetInput() -- 243
			fe.screen = "title" -- 244
			if input ~= nil then -- 245
				input:clearTransient(true) -- 245
			end -- 245
			return -- 246
		end -- 246
		if fe.roguelikeUi:isLedgerOpen() then -- 248
			fe.roguelikeUi:closeLedger() -- 249
			return -- 250
		end -- 250
		if play.paused then -- 252
			fe.menus:triggerBack() -- 253
			return -- 254
		end -- 254
		if play.craftBench.active then -- 256
			play:closeCraftBench() -- 257
			return -- 258
		end -- 258
		play.paused = true -- 260
		play:cancelBottleAim(input) -- 261
		saveCurrentSession() -- 262
		fe.menus:openPause() -- 263
		if input ~= nil then -- 264
			input:clearTransient(true) -- 264
		end -- 264
	end -- 264
end -- 213
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 273
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 275
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 276
		quitGame() -- 277
		return -- 278
	end -- 278
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 281
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 282
		fe.screen = "play" -- 283
	end -- 283
	if fe.screen == "splash" then -- 285
		fe.menus:resetSplash() -- 286
		fe.screen = "title" -- 287
		fe.menus:focusQuit("title") -- 288
		fe:showToast( -- 289
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 289
			2.6 -- 289
		) -- 289
		return -- 290
	end -- 290
	if fe.screen == "play" and play ~= nil then -- 292
		if fe.roguelikeUi:isLedgerOpen() then -- 293
			fe.roguelikeUi:closeLedger() -- 294
		end -- 294
		if not play.paused then -- 296
			if play.craftBench.active then -- 297
				play:closeCraftBench() -- 298
			end -- 298
			play.paused = true -- 300
			play:cancelBottleAim(input) -- 301
			local saved = saveCurrentSession() -- 302
			fe.menus:openPause() -- 303
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 304
			if input ~= nil then -- 305
				input:clearTransient(true) -- 305
			end -- 305
			syncPowerMode() -- 306
			fe:showToast( -- 307
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 307
				3 -- 307
			) -- 307
			return -- 308
		end -- 308
		fe.menus:focusQuit("play") -- 310
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 311
		fe:showToast( -- 312
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 312
			2.6 -- 312
		) -- 312
		return -- 313
	end -- 313
	if fe.screen == "title" then -- 315
		fe.menus:focusQuit("title") -- 316
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 317
		fe:showToast( -- 318
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 318
			2.6 -- 318
		) -- 318
		return -- 319
	end -- 319
	fe.screen = "title" -- 321
	fe.menus:focusQuit("title") -- 322
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 323
	fe:showToast( -- 324
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 324
		2.6 -- 324
	) -- 324
end -- 273
function ____exports.start(parent, _initialMode, startScreen) -- 646
	if _initialMode == nil then -- 646
		_initialMode = 1 -- 646
	end -- 646
	if startScreen == nil then -- 646
		startScreen = "title" -- 646
	end -- 646
	root = parent -- 647
	local loaded = loadSave() -- 651
	profile = loaded.state -- 652
	profileStatus = loaded.status -- 653
	profileDetail = loaded.detail -- 654
	fe = __TS__New(WatchFrontend, parent) -- 655
	fe.screen = startScreen -- 656
	if startScreen == "splash" then -- 657
		fe.menus:resetSplash() -- 658
	end -- 658
	fe.menus:setArchiveState(profile) -- 660
	fe.menus:refreshSaveSlots() -- 661
	fe:setVisible(true) -- 662
	input = __TS__New(Input) -- 664
	fe.audio:applyUserVolumes(input.settings) -- 665
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 666
	if input.settings.muted then -- 667
		fe.audio:setAllMuted(true) -- 668
	end -- 668
	fe.menus.onToggleFullscreen = function() -- 670
		toggleFullscreen() -- 671
	end -- 670
	fe.menus.onViewportSettingsChanged = function() -- 673
		applySize() -- 674
	end -- 673
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 677
		do -- 677
			pcall(function() -- 677
				if input.settings.fullscreen then -- 679
					if not App.fullScreen then -- 680
						App.fullScreen = true -- 681
					end -- 681
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 683
					local curSize = App.winSize -- 684
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 685
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 687
					end -- 687
				end -- 687
			end) -- 687
		end -- 687
	end -- 687
	windowFocused = true -- 694
	lastAppliedIdle = nil -- 695
	startupNoticeShown = false -- 696
	syncPowerMode() -- 697
	input:attach( -- 698
		parent, -- 698
		{ -- 698
			onFirstUserGesture = function() -- 699
				onFirstUserGesture() -- 700
			end, -- 699
			onToggleFullscreen = function() -- 702
				toggleFullscreen() -- 703
			end, -- 702
			onKeyDownEvent = function(____, key) -- 705
				if input == nil then -- 706
					return -- 707
				end -- 707
				local kbmActive = input:isKbmMode() -- 709
				local modeLocked = input:isModeLocked() -- 710
				local allowKbmGameplay = kbmActive or not modeLocked -- 711
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 712
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 713
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 715
					if not allowKbmGameplay then -- 716
						return -- 718
					end -- 718
					if key == "1" or key == "2" or key == "3" then -- 720
						input:requestPickRoom(__TS__Number(key)) -- 721
						return -- 722
					end -- 722
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 724
						play:toggleArtifactWeapon() -- 725
						return -- 726
					end -- 726
				end -- 726
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 729
					if allowKbmGameplay then -- 730
						fe.menus:onKeyEvent(key) -- 731
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 732
						fe.menus:onKeyEvent(key) -- 736
					end -- 736
				end -- 736
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 739
					if key == "E" then -- 740
						input.interact.pressed = true -- 741
					elseif key == "Space" then -- 742
						input.jump.pressed = true -- 743
					elseif key == "Escape" then -- 744
						input.pause.pressed = true -- 745
					end -- 745
				end -- 745
			end -- 705
		} -- 705
	) -- 705
	parent:gslot( -- 752
		"AppChange", -- 752
		function(settingName) -- 752
			if settingName == "Size" then -- 753
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 754
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 755
				if curW > 0 and curH > 0 then -- 756
					viewW = curW -- 757
					viewH = curH -- 758
					applySize() -- 759
				end -- 759
				if input ~= nil and isDesktopNative() then -- 761
					pendingWinSizeSaveTimer = 0.45 -- 762
				end -- 762
				return -- 764
			end -- 764
			if input == nil or not isDesktopNative() then -- 766
				return -- 767
			end -- 767
			if settingName == "FullScreen" then -- 769
				do -- 769
					pcall(function() -- 769
						input.settings.fullscreen = App.fullScreen -- 771
						saveControlSettings(input.settings) -- 772
					end) -- 772
				end -- 772
			end -- 772
		end -- 752
	) -- 752
	parent:gslot( -- 780
		"AppEvent", -- 780
		function(eventType, payload) -- 780
			if eventType == "BackButton" then -- 781
				handleBackButton() -- 782
				return -- 783
			end -- 783
			if eventType == "LowMemory" then -- 785
				trimUnusedCache() -- 786
				return -- 787
			end -- 787
			if eventType == "WindowClose" then -- 789
				handleWindowClose(type(payload) == "number" and payload or nil) -- 790
				return -- 791
			end -- 791
			if eventType == "Quit" or eventType == "Shutdown" then -- 793
				flushProfile() -- 794
				saveCurrentSession() -- 795
				if input ~= nil then -- 796
					input:clearTransient(false) -- 796
				end -- 796
				if fe ~= nil then -- 797
					fe.audio:flushDiag() -- 797
				end -- 797
				return -- 798
			end -- 798
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 800
				windowFocused = false -- 801
				if play ~= nil and play.craftBench.active then -- 802
					play:closeCraftBench() -- 803
				end -- 803
				flushProfile() -- 805
				saveCurrentSession() -- 806
				if input ~= nil then -- 807
					input:clearTransient(true) -- 807
				end -- 807
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 808
					play.paused = true -- 809
					play:cancelBottleAim(input) -- 810
					fe.menus:openPause() -- 811
				end -- 811
				applyWindowFocusState(false, eventType) -- 813
				return -- 814
			end -- 814
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" or eventType == "WindowShown" then -- 816
				applyWindowFocusState(true, eventType) -- 817
				if isMobilePlatform() then -- 818
					safeProbeTimer = 0 -- 819
					refreshViewportIfSafeChanged() -- 820
				end -- 820
			end -- 820
		end -- 780
	) -- 780
	viewW = View.size.width -- 825
	viewH = View.size.height -- 826
	applySize() -- 827
	local reg = _G.package.loaded -- 830
	reg["watch.input"] = input -- 831
	reg["watch.touch"] = input:getTouchRouter() -- 832
	reg["watch.gamepad"] = input:getGamepadRouter() -- 833
	reg["watch.fe"] = { -- 834
		setWindowFocused = function(focused) -- 836
			applyWindowFocusState(focused, "debug-sim") -- 837
		end, -- 836
		setScreen = function(sc) -- 839
			if fe == nil then -- 840
				return -- 841
			end -- 841
			clock:reset() -- 843
			fe.screen = sc -- 844
			if sc == "splash" then -- 845
				fe.menus:resetSplash() -- 846
			elseif sc == "chapters" then -- 847
				fe.menus:setArchiveState(profile) -- 848
				fe.menus:openChapters() -- 849
			elseif sc == "epilogue" then -- 850
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 851
			elseif sc == "history" then -- 855
				fe.menus:openHistory(false) -- 856
			else -- 856
				fe.menus:resetInput() -- 858
			end -- 858
			if sc == "play" then -- 860
				ensurePlay() -- 861
			end -- 861
		end, -- 839
		jumpRoom = function(keyOrIdx) -- 864
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 865
			if idx >= 0 and idx < #ROOMS then -- 866
				enterPlayRoom(idx, "debug") -- 867
			end -- 867
		end, -- 864
		getPlay = function() return play end, -- 870
		getFrontend = function() return fe end, -- 871
		startStory = function(seed) -- 873
			enterPlayRoom( -- 874
				officialStartIndex(), -- 874
				"official", -- 874
				true, -- 874
				seed -- 874
			) -- 874
			return play -- 875
		end, -- 873
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 878
			enterPlayRoom( -- 879
				idx, -- 879
				"chapter", -- 879
				false, -- 879
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 879
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 880
				gatePreset -- 880
			) -- 880
			return play -- 881
		end, -- 878
		startTutorial = function() return startTutorialStage() end, -- 884
		getStoryRun = function() return storyRun end, -- 885
		getProfilePending = function() return profilePending() end, -- 886
		flushProfileNow = function() return flushProfile() end, -- 887
		getProfile = function() return profile end, -- 889
		getProfileStatus = function() return profileStatus end, -- 890
		getProfileDetail = function() return profileDetail end, -- 891
		useTestSave = function(name) -- 892
			setSaveFile(name) -- 893
			setSessionFile(name == "" and "" or name .. ".session") -- 894
			clearProfilePending() -- 895
			local loaded = loadSave() -- 896
			profile = loaded.state -- 897
			profileStatus = loaded.status -- 898
			profileDetail = loaded.detail -- 899
			if fe ~= nil then -- 900
				fe.menus:setArchiveState(profile) -- 900
			end -- 900
			if fe ~= nil then -- 901
				fe.menus:refreshSaveSlots() -- 901
			end -- 901
		end, -- 892
		useTestSession = function(name) -- 903
			setSessionFile(name) -- 904
			if fe ~= nil then -- 905
				fe.menus:refreshSaveSlots() -- 905
			end -- 905
		end, -- 903
		getSessionFile = getSessionFile, -- 907
		hasSessionSave = hasSessionSave, -- 908
		saveSessionNow = function() return saveCurrentSession() end, -- 909
		clearSessionNow = function() -- 910
			local ok = clearSession() -- 911
			if fe ~= nil then -- 912
				fe.menus:refreshSaveSlots() -- 912
			end -- 912
			return ok -- 913
		end, -- 910
		continueStory = function() return continueOfficialStory() end, -- 915
		listSaveSlots = function() return listSaveSlots() end, -- 916
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 917
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 918
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 919
		canSaveSession = function() return canSaveSession() end, -- 920
		saveNow = function() return saveSave(profile) end, -- 921
		getSaveFile = getSaveFile, -- 922
		isRelease = function() return isReleaseBuild() end, -- 923
		getReleaseVersion = function() -- 924
			local ____opt_63 = getReleaseConfig() -- 924
			return ____opt_63 and ____opt_63.version or "dev" -- 924
		end, -- 924
		toggleFullscreen = function() return toggleFullscreen() end, -- 925
		quitGame = function() return quitGame() end, -- 926
		handleBackButton = function() return handleBackButton() end, -- 927
		getViewport = function() return stageVp end, -- 928
		getTargetId = function() return getActiveTarget().id end, -- 929
		getTouchController = function() return input and input:getTouchControls() end, -- 930
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 931
		getGamepad = function() return input and input:getGamepadRouter() end, -- 932
		setGamepadSim = function(state) -- 933
			if input ~= nil then -- 934
				input:setGamepadSim(state) -- 934
			end -- 934
		end, -- 933
		injectTouch = function(phase, id, x, y, fromMouse) -- 936
			if input ~= nil then -- 937
				input:injectTouch( -- 937
					phase, -- 937
					id, -- 937
					x, -- 937
					y, -- 937
					fromMouse -- 937
				) -- 937
			end -- 937
		end, -- 936
		injectMouseEvent = function(phase, x, y, button) -- 939
			if input ~= nil then -- 940
				input:injectMouseEvent(phase, x, y, button) -- 940
			end -- 940
		end, -- 939
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 942
		setInputMode = function(m) -- 943
			if input ~= nil then -- 944
				input:setInputMode(m) -- 944
			end -- 944
		end, -- 943
		setModePref = function(pref) -- 946
			if input ~= nil then -- 947
				input:setModePref(pref) -- 947
			end -- 947
		end, -- 946
		applyViewportForTest = function(w, h) -- 949
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 950
				testViewportOverride = {w = w, h = h} -- 951
				viewW = w -- 952
				viewH = h -- 953
			else -- 953
				testViewportOverride = nil -- 955
				viewW = View.size.width -- 956
				viewH = View.size.height -- 957
			end -- 957
			applySize() -- 959
			return stageVp -- 960
		end, -- 949
		getToast = function() return fe and fe:getToastText() or "" end -- 962
	} -- 962
	if startScreen == "play" then -- 965
		ensurePlay() -- 966
	end -- 966
	parent:schedule(function(frameDt) -- 969
		tick(frameDt) -- 970
		return false -- 971
	end) -- 969
end -- 646
return ____exports -- 646
