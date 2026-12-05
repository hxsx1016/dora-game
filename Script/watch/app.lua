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
	local ____input_127 = input -- 1194
	local ____input_syncFrame_128 = input.syncFrame -- 1194
	local ____stageVp_119 = stageVp -- 1195
	local ____temp_120 = fe ~= nil and fe.screen or "title" -- 1197
	local ____storyRun_121 = storyRun -- 1199
	local ____isPlayMode_98 -- 1200
	if isPlayMode then -- 1200
		____isPlayMode_98 = fe and fe.cam -- 1200
	else -- 1200
		____isPlayMode_98 = nil -- 1200
	end -- 1200
	local ____input_122 = input -- 1201
	local ____temp_99 -- 1202
	if fe ~= nil then -- 1202
		____temp_99 = fe.contract:isAssistHintsEnabled() -- 1202
	else -- 1202
		____temp_99 = true -- 1202
	end -- 1202
	local ____temp_100 -- 1203
	if fe ~= nil then -- 1203
		____temp_100 = fe.audio:isAllMuted() -- 1203
	else -- 1203
		____temp_100 = false -- 1203
	end -- 1203
	local ____isFs_123 = isFs -- 1204
	local ____storyTalentBoxes_124 = storyTalentBoxes -- 1205
	local ____temp_101 -- 1206
	if p and fe then -- 1206
		____temp_101 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1206
	else -- 1206
		____temp_101 = nil -- 1206
	end -- 1206
	local ____temp_125 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1207
	local ____temp_126 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1208
	local ____p_reloadOpen_110 -- 1209
	if p and p.reloadOpen then -- 1209
		____p_reloadOpen_110 = fe and fe:getReloadWheelLayout() -- 1209
	else -- 1209
		____p_reloadOpen_110 = nil -- 1209
	end -- 1209
	local ____p_craftBench_active_115 -- 1210
	if p and p.craftBench.active then -- 1210
		____p_craftBench_active_115 = fe and fe:getCraftBenchSelectedIndex() -- 1210
	else -- 1210
		____p_craftBench_active_115 = nil -- 1210
	end -- 1210
	local ____temp_118 = fe and fe.roguelikeUi:isLedgerOpen() -- 1211
	if ____temp_118 == nil then -- 1211
		____temp_118 = false -- 1211
	end -- 1211
	____input_syncFrame_128(____input_127, { -- 1194
		viewport = ____stageVp_119, -- 1195
		mode = 1, -- 1196
		screen = ____temp_120, -- 1197
		play = p, -- 1198
		run = ____storyRun_121, -- 1199
		cam = ____isPlayMode_98, -- 1200
		input = ____input_122, -- 1201
		assistHintsEnabled = ____temp_99, -- 1202
		isMuted = ____temp_100, -- 1203
		isFullscreen = ____isFs_123, -- 1204
		storyTalentBoxes = ____storyTalentBoxes_124, -- 1205
		escortDeathBoxes = ____temp_101, -- 1206
		ledgerBox = ____temp_125, -- 1207
		talentToggleBox = ____temp_126, -- 1208
		reloadWheelLayout = ____p_reloadOpen_110, -- 1209
		craftSelectedIdx = ____p_craftBench_active_115, -- 1210
		ledgerOpen = ____temp_118, -- 1211
		settingsOpen = settingsOpen, -- 1212
		hudPauseBox = hudPauseBox, -- 1213
		dt = frameDt -- 1214
	}) -- 1214
end -- 1214
function renderTouchOverlay() -- 1218
	if input ~= nil then -- 1219
		input:renderOverlay() -- 1219
	end -- 1219
end -- 1219
function tick(frameDt) -- 1222
	appClock = appClock + math.min( -- 1223
		0.05, -- 1223
		math.max(0, frameDt) -- 1223
	) -- 1223
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1224
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1225
	if w ~= viewW or h ~= viewH then -- 1226
		viewW = w -- 1227
		viewH = h -- 1228
		applySize() -- 1229
	elseif isMobilePlatform() then -- 1230
		safeProbeTimer = safeProbeTimer + math.min( -- 1232
			0.1, -- 1232
			math.max(0, frameDt) -- 1232
		) -- 1232
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1233
			safeProbeTimer = 0 -- 1234
			refreshViewportIfSafeChanged() -- 1235
		end -- 1235
	end -- 1235
	if input == nil then -- 1238
		return -- 1239
	end -- 1239
	local prevInputMode = input.inputMode -- 1241
	syncFrameAdapters(frameDt) -- 1242
	input:update(frameDt) -- 1243
	if input.inputMode ~= prevInputMode then -- 1244
		syncFrameAdapters(0) -- 1246
	end -- 1246
	if input.userInteracted then -- 1249
		onFirstUserGesture() -- 1250
	end -- 1250
	if input.kbmActivitySeq ~= lastKbmActivitySeq then -- 1254
		lastKbmActivitySeq = input.kbmActivitySeq -- 1255
		if not windowFocused then -- 1256
			windowFocused = true -- 1257
			syncPowerMode() -- 1258
		end -- 1258
	end -- 1258
	if fe ~= nil and windowFocused and fe.audio:isAppSuspended() then -- 1263
		fe.audio:setAppSuspended(false) -- 1264
		local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 1265
		fe.audio:setPaused(pausedNow) -- 1266
		fe.audio:diagEvent("watchdog-resume") -- 1267
	end -- 1267
	if pendingWinSizeSaveTimer > 0 then -- 1269
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1270
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1271
			do -- 1271
				pcall(function() -- 1271
					if not App.fullScreen then -- 1273
						local ws = App.winSize -- 1274
						if ws.width >= 640 and ws.height >= 360 then -- 1275
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1276
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1277
							saveControlSettings(input.settings) -- 1278
						end -- 1278
					end -- 1278
				end) -- 1278
			end -- 1278
		end -- 1278
	end -- 1278
	if input.muteTogglePressed and fe ~= nil then -- 1286
		input.muteTogglePressed = false -- 1287
		local muted = fe.audio:toggleAllMuted() -- 1288
		input.settings.muted = muted -- 1289
		saveControlSettings(input.settings) -- 1290
	end -- 1290
	if input.fullscreenTogglePressed then -- 1292
		input.fullscreenTogglePressed = false -- 1293
		toggleFullscreen() -- 1294
	end -- 1294
	syncPowerMode() -- 1296
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1297
		startupNoticeShown = true -- 1298
		local rel = getReleaseConfig() -- 1299
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1300
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1301
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1302
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1303
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1304
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1305
		end -- 1305
	end -- 1305
	if input.artifactTogglePressed then -- 1308
		input.artifactTogglePressed = false -- 1309
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1310
			play:toggleArtifactWeapon() -- 1312
		end -- 1312
	end -- 1312
	if input.bottleCanceled and play ~= nil then -- 1315
		input.bottleCanceled = false -- 1316
		play:cancelBottleAim(input) -- 1317
	end -- 1317
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1320
		if fe:canPickStoryTalent(play) then -- 1323
			play:chooseTalent(input.pickRoom - 1) -- 1324
		end -- 1324
	end -- 1324
	input.pickRoom = 0 -- 1327
	tickFrontend(frameDt) -- 1328
	renderTouchOverlay() -- 1329
end -- 1329
function registerPlay() -- 1333
	local reg = _G.package.loaded -- 1334
	reg["watch.play"] = play -- 1335
	reg["watch.room"] = ROOMS[current + 1].key -- 1336
end -- 1336
function ensurePlay(resume) -- 1340
	if storyRun == nil then -- 1343
		storyRun = createRun(20261124, "debug", profile) -- 1344
	end -- 1344
	finishedAutosaveRetryAt = 0 -- 1346
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1347
	registerPlay() -- 1348
	clock:reset() -- 1349
	if fe ~= nil then -- 1350
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1351
	end -- 1351
end -- 1351
function applyRoomTransition(p) -- 1356
	if p.wantRoom == "" then -- 1357
		return false -- 1358
	end -- 1358
	local key = p.wantRoom -- 1360
	p.wantRoom = "" -- 1361
	local idx = roomIndexByKey(key) -- 1362
	if idx < 0 then -- 1363
		return false -- 1364
	end -- 1364
	local profileSaved = flushProfile() -- 1369
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1370
		p.restartStory = false -- 1371
		if fe ~= nil then -- 1372
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1373
			fe.screen = "epilogue" -- 1374
		end -- 1374
		if input ~= nil then -- 1376
			input:clearTransient(true) -- 1376
		end -- 1376
		return true -- 1377
	end -- 1377
	local leaving = p:drainEvents() -- 1379
	if p.restartStory then -- 1380
		local nextSource = storyRun and storyRun.source or "debug" -- 1381
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1382
		storyRun = createRun(nextSeed, nextSource, profile) -- 1383
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1384
		storyRun.story.hp = storyRun.story.maxHp -- 1386
	end -- 1386
	current = idx -- 1388
	trimUnusedCache() -- 1389
	ensurePlay() -- 1390
	local fresh = play -- 1391
	if fresh ~= nil then -- 1392
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then -- 1393
			fresh.phase = "prologue-wake" -- 1394
		end -- 1394
		fresh:adoptEvents(leaving) -- 1396
	end -- 1396
	if not p.restartStory then -- 1398
		saveCurrentSession() -- 1399
	end -- 1399
	clock:reset() -- 1401
	return true -- 1402
end -- 1402
function tickFrontend(frameDt) -- 1405
	if fe == nil or input == nil then -- 1406
		return -- 1407
	end -- 1407
	if fe.screen ~= "play" then -- 1411
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1412
		local ____profilePending_result_141 -- 1413
		if profilePending() then -- 1413
			____profilePending_result_141 = flushProfileOnFrame() -- 1413
		else -- 1413
			____profilePending_result_141 = retryCleanup -- 1413
		end -- 1413
		local resumeCleanup = ____profilePending_result_141 -- 1413
		if resumeCleanup and play ~= nil then -- 1414
			clearFinishedAutosave(play) -- 1415
		end -- 1415
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1417
		input:consumeEdges() -- 1418
		if act.type == "splashDone" then -- 1419
			fe.menus:resetInput() -- 1420
			fe.screen = "title" -- 1421
		elseif act.type == "continue" then -- 1422
			if continueOfficialStory() == nil then -- 1423
				fe:showToast("读取存档失败", 2.2) -- 1424
			end -- 1424
		elseif act.type == "start" or act.type == "replayStory" then -- 1426
			if clearSessionForRestart() then -- 1427
				enterPlayRoom( -- 1427
					officialStartIndex(), -- 1427
					"official", -- 1427
					true -- 1427
				) -- 1427
			end -- 1427
		elseif act.type == "startTutorial" then -- 1428
			startTutorialStage() -- 1429
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1430
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1431
				fe.menus:confirmUnsavedExit(act) -- 1432
			else -- 1432
				enterPlayRoom( -- 1434
					act.roomIndex, -- 1434
					"chapter", -- 1434
					false, -- 1434
					nil, -- 1434
					act.route, -- 1434
					act.gatePreset, -- 1434
					act.zoneIdx -- 1434
				) -- 1434
			end -- 1434
		elseif act.type == "openChapters" then -- 1436
			fe.menus:setArchiveState(profile) -- 1437
			fe.menus:refreshSaveSlots() -- 1438
			fe.menus:openChapters() -- 1439
			fe.screen = "chapters" -- 1440
		elseif act.type == "openControls" then -- 1441
			fe.menus:resetInput() -- 1442
			fe.screen = "controls" -- 1443
		elseif act.type == "openSaves" then -- 1444
			fe.menus:openSaves(false) -- 1445
			fe.screen = "saves" -- 1446
		elseif act.type == "openSettings" then -- 1447
			fe.menus:openSettings() -- 1448
			fe.screen = "settings" -- 1449
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1450
			if loadOfficialSlot(act.slot) ~= nil then -- 1451
				fe:showToast( -- 1452
					"已读取" .. slotDisplayName(act.slot), -- 1452
					2 -- 1452
				) -- 1452
			else -- 1452
				fe:showToast("读取存档失败", 2.2) -- 1454
			end -- 1454
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1456
			deleteSaveSlotById(act.slot) -- 1457
		elseif act.type == "openHistory" then -- 1458
			fe.menus:openHistory(true) -- 1459
			fe.screen = "history" -- 1460
		elseif act.type == "backEpilogue" then -- 1461
			fe.menus:resetInput() -- 1462
			fe.screen = "epilogue" -- 1463
		elseif act.type == "backTitle" then -- 1464
			fe.menus:resetInput() -- 1465
			fe.screen = "title" -- 1466
		elseif act.type == "backPause" then -- 1467
			fe.menus:resetInput() -- 1468
			fe.screen = "play" -- 1469
		elseif act.type == "quit" then -- 1470
			quitGame() -- 1471
		end -- 1471
		return -- 1473
	end -- 1473
	if play == nil then -- 1477
		ensurePlay() -- 1478
	end -- 1478
	if play == nil then -- 1480
		return -- 1481
	end -- 1481
	local p = play -- 1483
	p.aimX = input.mx -- 1485
	p.aimY = input.my -- 1486
	local zoneTap = input.touchZoneTap -- 1488
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1489
		input.touchZoneTap = "" -- 1489
	end -- 1489
	if not p.paused and zoneTap ~= "" then -- 1492
		if zoneTap == "tactical:use" then -- 1493
			p:useTacticalItem() -- 1494
			input.fire.pressed = false -- 1495
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1496
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1497
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1498
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1499
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1500
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1501
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1502
			fe.roguelikeUi:closeLedger() -- 1503
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 1504
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1505
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1506
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1507
			fe:confirmCraftBenchFromTouch(p) -- 1508
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1509
			local cIdx = __TS__ParseInt( -- 1510
				string.sub(zoneTap, 12), -- 1510
				10 -- 1510
			) -- 1510
			if cIdx >= 0 then -- 1511
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1512
			end -- 1512
		end -- 1512
	end -- 1512
	if not p.paused and p.escortFailed then -- 1518
		local deathAction = "" -- 1519
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1520
			deathAction = "retry" -- 1521
		elseif zoneTap == "escort:title" then -- 1522
			deathAction = "title" -- 1523
		else -- 1523
			if input.navLeft or input.navPrevTab then -- 1525
				fe.roguelikeUi.deathSelected = 0 -- 1526
			elseif input.navRight or input.navNextTab then -- 1527
				fe.roguelikeUi.deathSelected = 1 -- 1528
			end -- 1528
			if input.pause.pressed or input.navBack then -- 1530
				deathAction = "title" -- 1531
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1532
				deathAction = "retry" -- 1533
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1534
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1535
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1536
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1538
			end -- 1538
		end -- 1538
		if deathAction == "retry" then -- 1541
			input:consumeEdges() -- 1542
			p:confirmEscortRestart() -- 1543
			applyRoomTransition(p) -- 1544
			return -- 1545
		end -- 1545
		if deathAction == "title" then -- 1547
			input:consumeEdges() -- 1548
			fe.audio:stopRoomTransient() -- 1549
			fe.menus:resetInput() -- 1550
			fe.screen = "title" -- 1551
			input:clearTransient(true) -- 1552
			return -- 1553
		end -- 1553
		input.pause.pressed = false -- 1555
		input.retry.pressed = false -- 1556
		input.fire.pressed = false -- 1557
	end -- 1557
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1560
		clock:reset() -- 1561
		fe:renderPlay( -- 1562
			frameDt, -- 1562
			p, -- 1562
			input, -- 1562
			stageVp.stageW, -- 1562
			stageVp.stageH -- 1562
		) -- 1562
		input:consumeEdges() -- 1563
		return -- 1564
	end -- 1564
	local offers = p:getStoryTalentOffers() -- 1567
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1568
		if fe.hud.talentSelected >= #offers then -- 1569
			fe.hud.talentSelected = 0 -- 1570
		end -- 1570
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1572
			local idx = __TS__ParseInt( -- 1573
				string.sub(zoneTap, 8), -- 1573
				10 -- 1573
			) -- 1573
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1574
				fe.hud.talentSelected = idx -- 1575
				input.fire.pressed = false -- 1576
			end -- 1576
		else -- 1576
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1579
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1582
			if totalDelta ~= 0 then -- 1583
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1584
				input.talentDelta = 0 -- 1585
			end -- 1585
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1587
				p:chooseTalent(fe.hud.talentSelected) -- 1588
				input.talentConfirm = false -- 1589
				input.fire.pressed = false -- 1590
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1591
				input.fire.pressed = false -- 1593
			end -- 1593
		end -- 1593
	end -- 1593
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1599
		if input.navConfirm then -- 1600
			input.interact.pressed = true -- 1601
		end -- 1601
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1603
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1604
			local profileSaved = flushProfile() -- 1605
			if profileSaved then -- 1606
				clearFinishedAutosave(p) -- 1606
			end -- 1606
			fe.audio:stopRoomTransient() -- 1607
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1608
			fe.screen = "epilogue" -- 1612
			input:clearTransient(true) -- 1613
			input:consumeEdges() -- 1614
			return -- 1615
		end -- 1615
	end -- 1615
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1619
		p:closeCraftBench() -- 1620
		input:consumeEdges() -- 1621
		return -- 1622
	end -- 1622
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1624
		input.pause.pressed = true -- 1625
		input.fire.pressed = false -- 1626
		input.fire.held = false -- 1627
		input.uiPressed = false -- 1628
	end -- 1628
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1630
		p.paused = true -- 1631
		p:cancelBottleAim(input) -- 1632
		saveCurrentSession() -- 1633
		fe.menus:openPause() -- 1634
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 1635
		input:clearTransient(true) -- 1636
		input:consumeEdges() -- 1637
	end -- 1637
	if p.paused then -- 1640
		clock:reset() -- 1642
		local pauseAct = fe:renderPlay( -- 1643
			frameDt, -- 1643
			p, -- 1643
			input, -- 1643
			stageVp.stageW, -- 1643
			stageVp.stageH -- 1643
		) -- 1643
		input:consumeEdges() -- 1644
		if pauseAct.type == "resume" then -- 1645
			p.paused = false -- 1646
		elseif pauseAct.type == "tutorialResetStep" then -- 1647
			p.paused = false -- 1648
			local ____opt_144 = p.tutorialDirector -- 1649
			if ____opt_144 ~= nil then -- 1649
				____opt_144:resetStep(p) -- 1649
			end -- 1649
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1650
		elseif pauseAct.type == "tutorialSkipStep" then -- 1651
			p.paused = false -- 1652
			local ____opt_146 = p.tutorialDirector -- 1653
			if ____opt_146 ~= nil then -- 1653
				____opt_146:skipStep(p) -- 1653
			end -- 1653
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1654
		elseif pauseAct.type == "retry" then -- 1655
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1656
				p:restartEscortRun() -- 1657
				applyRoomTransition(p) -- 1658
			else -- 1658
				resetGateHpBeforeRetry(p) -- 1660
				ensurePlay({checkpoint = p.checkpoint}) -- 1661
			end -- 1661
		elseif pauseAct.type == "openChapters" then -- 1663
			fe.audio:stopRoomTransient() -- 1664
			fe.audio:setPaused(false) -- 1665
			fe.menus:setArchiveState(profile) -- 1666
			fe.menus:refreshSaveSlots() -- 1667
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or nil) -- 1668
			fe.menus:openChapters(current, p.storyRoute, activeZone) -- 1673
			fe.screen = "chapters" -- 1674
		elseif pauseAct.type == "toggleFullscreen" then -- 1675
			toggleFullscreen() -- 1676
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1677
			saveToManualSlot(pauseAct.slot) -- 1678
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1679
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1680
				fe:showToast( -- 1681
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1681
					2 -- 1681
				) -- 1681
			else -- 1681
				fe:showToast("读取存档失败", 2.2) -- 1683
			end -- 1683
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1685
			deleteSaveSlotById(pauseAct.slot) -- 1686
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1687
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1688
				fe.menus:confirmUnsavedExit(pauseAct) -- 1689
			elseif pauseAct.type == "quit" then -- 1690
				quitGame(false) -- 1691
			else -- 1691
				fe.menus:refreshSaveSlots() -- 1693
				fe.audio:stopRoomTransient() -- 1694
				trimUnusedCache() -- 1695
				fe.menus:resetInput() -- 1696
				fe.screen = "title" -- 1697
			end -- 1697
		end -- 1697
		return -- 1700
	end -- 1700
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1703
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" -- 1704
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then -- 1707
		input:consumeEdges() -- 1708
		if p.room.key == "tutorial" then -- 1709
			local ____opt_148 = p.tutorialDirector -- 1710
			if ____opt_148 ~= nil then -- 1710
				____opt_148:resetStep(p) -- 1710
			end -- 1710
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1711
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then -- 1712
			p:restartEscortRun() -- 1714
			applyRoomTransition(p) -- 1715
		else -- 1715
			resetGateHpBeforeRetry(p) -- 1718
			ensurePlay({checkpoint = p.checkpoint}) -- 1719
		end -- 1719
		return -- 1721
	end -- 1721
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1724
	if worldPromptClick == "tap" then -- 1725
		input.interact.pressed = true -- 1726
		input.interact.held = true -- 1727
		input.frameInteractPressed = true -- 1728
		input.fire.pressed = false -- 1729
		input.fire.held = false -- 1730
	elseif worldPromptClick == "hold" then -- 1731
		if input.uiPressed or input.fire.pressed then -- 1732
			input.interact.pressed = true -- 1733
			input.frameInteractPressed = true -- 1734
		end -- 1734
		input.interact.held = true -- 1736
		input.fire.pressed = false -- 1737
		input.fire.held = false -- 1738
	end -- 1738
	local ____temp_152 = p.room.key == "tutorial" -- 1741
	if ____temp_152 then -- 1741
		local ____opt_150 = p.tutorialGuide -- 1741
		____temp_152 = (____opt_150 and ____opt_150.completed) == true -- 1741
	end -- 1741
	local tutorialDoneModal = ____temp_152 -- 1741
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1742
	local i = 0 -- 1743
	do -- 1743
		i = 0 -- 1744
		while i < steps do -- 1744
			input:beginStep(i == 0) -- 1745
			p:update(STEP, input) -- 1746
			input:endStep() -- 1747
			if p.wantRoom ~= "" then -- 1748
				break -- 1749
			end -- 1749
			i = i + 1 -- 1744
		end -- 1744
	end -- 1744
	if applyRoomTransition(p) then -- 1754
		return -- 1755
	end -- 1755
	local profileSaved = flushProfileOnFrame() -- 1759
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1760
		runPlaySeconds = runPlaySeconds + math.min( -- 1761
			0.1, -- 1761
			math.max(0, frameDt) -- 1761
		) -- 1761
		autosaveTimer = autosaveTimer + math.min( -- 1762
			0.1, -- 1762
			math.max(0, frameDt) -- 1762
		) -- 1762
		if autosaveCooldown > 0 then -- 1763
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1764
		end -- 1764
	end -- 1764
	if p.run.finished then -- 1767
		if profileSaved then -- 1768
			clearFinishedAutosave(p) -- 1768
		end -- 1768
	elseif p.sessionDirty then -- 1769
		if appClock >= autosaveRetryAt then -- 1770
			saveCurrentSession() -- 1770
		end -- 1770
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1771
		local sig = sessionMilestoneSignature(p) -- 1772
		if lastAutosaveSig == "" then -- 1773
			lastAutosaveSig = sig -- 1774
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1775
			saveCurrentSession() -- 1776
		end -- 1776
	end -- 1776
	local playAct = fe:renderPlay( -- 1779
		frameDt, -- 1779
		p, -- 1779
		input, -- 1779
		stageVp.stageW, -- 1779
		stageVp.stageH -- 1779
	) -- 1779
	if playAct.type == "tutorialResetStep" then -- 1780
		local ____opt_153 = p.tutorialDirector -- 1781
		if ____opt_153 ~= nil then -- 1781
			____opt_153:resetStep(p) -- 1781
		end -- 1781
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1782
	elseif playAct.type == "tutorialSkipStep" then -- 1783
		local ____opt_155 = p.tutorialDirector -- 1784
		if ____opt_155 ~= nil then -- 1784
			____opt_155:skipStep(p) -- 1784
		end -- 1784
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1785
	elseif playAct.type == "start" then -- 1786
		input:clearTransient(true) -- 1787
		if clearSessionForRestart() then -- 1788
			enterPlayRoom( -- 1788
				officialStartIndex(), -- 1788
				"official", -- 1788
				true -- 1788
			) -- 1788
		end -- 1788
	elseif playAct.type == "toTitle" then -- 1789
		fe.menus:refreshSaveSlots() -- 1790
		fe.audio:stopRoomTransient() -- 1791
		trimUnusedCache() -- 1792
		fe.menus:resetInput() -- 1793
		fe.screen = "title" -- 1794
		input:clearTransient(true) -- 1795
	end -- 1795
end -- 1795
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
