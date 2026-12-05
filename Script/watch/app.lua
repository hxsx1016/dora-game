-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, isScriptedPhaseLocked, resetGateHpBeforeRetry, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, startTutorialStage, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, menuVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown, lastSafeSig, safeProbeTimer -- 1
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
function safeSigOf(s) -- 70
	return (((((tostring(s.left) .. ",") .. tostring(s.right)) .. ",") .. tostring(s.top)) .. ",") .. tostring(s.bottom) -- 71
end -- 71
function trimUnusedCache() -- 74
	do -- 74
		pcall(function() -- 74
			Cache:removeUnused() -- 76
		end) -- 76
	end -- 76
	if fe ~= nil then -- 76
		fe.audio:prewarmUiAudio() -- 80
	end -- 80
end -- 80
function refreshViewportIfSafeChanged() -- 83
	if root == nil or viewW <= 0 or viewH <= 0 then -- 83
		return -- 85
	end -- 85
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 87
	local sig = safeSigOf(probe.safe) -- 88
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 88
		applySize() -- 96
	end -- 96
end -- 96
function randomRunSeed() -- 100
	return math.max( -- 101
		1, -- 101
		math.floor(math.abs(App.rand)) % 2147483646 -- 101
	) -- 101
end -- 101
function syncPowerMode() -- 108
	if not isDesktopNative() then -- 108
		return -- 110
	end -- 110
	local wantIdle = not windowFocused -- 113
	if lastAppliedIdle == wantIdle then -- 113
		return -- 115
	end -- 115
	lastAppliedIdle = wantIdle -- 117
	do -- 117
		pcall(function() -- 117
			App.idled = wantIdle -- 119
		end) -- 119
	end -- 119
end -- 119
function onFirstUserGesture() -- 125
	if audioUnlocked or fe == nil then -- 125
		return -- 127
	end -- 127
	audioUnlocked = true -- 129
	fe.audio:unlockAndResyncAfterGesture() -- 130
end -- 130
function toggleFullscreen() -- 133
	if not canToggleFullscreen() then -- 133
		return false -- 135
	end -- 135
	do -- 135
		local function ____catch() -- 135
			return true, false -- 146
		end -- 146
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 146
			local next = not App.fullScreen -- 138
			App.fullScreen = next -- 139
			if input ~= nil then -- 139
				input.settings.fullscreen = next -- 141
				saveControlSettings(input.settings) -- 142
			end -- 142
			return true, next -- 144
		end) -- 144
		if not ____try then -- 144
			____hasReturned, ____returnValue = ____catch() -- 144
		end -- 144
		if ____hasReturned then -- 144
			return ____returnValue -- 137
		end -- 137
	end -- 137
end -- 137
function slotDisplayName(slot) -- 150
	if slot == "auto" then -- 150
		return "自动存档" -- 151
	end -- 151
	if slot == 1 then -- 151
		return "档案一" -- 152
	end -- 152
	if slot == 2 then -- 152
		return "档案二" -- 153
	end -- 153
	return "档案三" -- 154
end -- 154
function quitGame(saveBeforeQuit) -- 157
	if saveBeforeQuit == nil then -- 157
		saveBeforeQuit = true -- 157
	end -- 157
	flushProfile() -- 158
	if saveBeforeQuit then -- 158
		saveCurrentSession() -- 159
	end -- 159
	if input ~= nil and isDesktopNative() then -- 159
		do -- 159
			pcall(function() -- 159
				input.settings.fullscreen = App.fullScreen -- 162
				if not App.fullScreen then -- 162
					local ws = App.winSize -- 164
					if ws.width >= 640 and ws.height >= 360 then -- 164
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 166
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 167
					end -- 167
				end -- 167
				saveControlSettings(input.settings) -- 170
			end) -- 170
		end -- 170
	end -- 170
	if input ~= nil then -- 170
		input:clearTransient(false) -- 175
	end -- 175
	if fe ~= nil then -- 175
		fe.audio:stopRoomTransient() -- 177
	end -- 177
	if not canQuitApp() then -- 177
		current = 0 -- 181
		play = nil -- 182
		clock:reset() -- 183
		if fe ~= nil then -- 183
			fe.audio:stopRoomTransient() -- 185
			fe.screen = "title" -- 186
			fe.menus:resetInput() -- 187
		end -- 187
		return -- 189
	end -- 189
	App:shutdown() -- 191
end -- 191
function canSaveSession() -- 308
	if fe == nil or play == nil or storyRun == nil then -- 308
		return false -- 310
	end -- 310
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 312
	if fe.screen ~= "play" and not pausedChapters then -- 312
		return false -- 314
	end -- 314
	if storyRun.source ~= "official" or play.run.source ~= "official" or play.run.finished then -- 314
		return false -- 317
	end -- 317
	if play.room.key == "tutorial" or play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 317
		return false -- 320
	end -- 320
	return true -- 322
end -- 322
function clearSessionForRestart(profileSaved) -- 326
	if profileSaved == nil then -- 326
		profileSaved = flushProfile() -- 326
	end -- 326
	if not profileSaved then -- 326
		if fe ~= nil then -- 326
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 328
		end -- 328
		return false -- 329
	end -- 329
	if not clearSession() then -- 329
		if fe ~= nil then -- 329
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 332
		end -- 332
		return false -- 333
	end -- 333
	if fe ~= nil then -- 333
		fe.menus:refreshSaveSlots() -- 335
	end -- 335
	return true -- 336
end -- 336
function exportSessionWithMeta() -- 339
	if play == nil then -- 339
		return nil -- 341
	end -- 341
	local snap = play:exportSession() -- 343
	snap.savedAt = nowUnixSeconds() -- 344
	snap.playSeconds = math.max( -- 345
		0, -- 345
		math.floor(runPlaySeconds) -- 345
	) -- 345
	return snap -- 346
end -- 346
function sessionMilestoneSignature(p) -- 349
	local inv = p.run.inventory -- 350
	local takenCount = 0 -- 351
	for k in pairs(p.run.taken) do -- 352
		if p.run.taken[k] == true then -- 352
			takenCount = takenCount + 1 -- 353
		end -- 353
	end -- 353
	local segCount = 0 -- 355
	for k in pairs(p.run.story.segments) do -- 356
		if p.run.story.segments[k] == true then -- 356
			segCount = segCount + 1 -- 357
		end -- 357
	end -- 357
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 359
end -- 359
function saveCurrentSession() -- 372
	if not canSaveSession() or play == nil then -- 372
		return false -- 374
	end -- 374
	local snap = exportSessionWithMeta() -- 376
	if snap == nil then -- 376
		return false -- 378
	end -- 378
	local ok = saveSession(snap) -- 380
	play.sessionDirty = not ok -- 381
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 382
	if ok then -- 382
		autosaveTimer = 0 -- 384
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 385
		lastAutosaveSig = sessionMilestoneSignature(play) -- 386
	end -- 386
	if fe ~= nil then -- 386
		fe.menus:refreshSaveSlots() -- 388
	end -- 388
	return ok -- 389
end -- 389
function saveToManualSlot(slot) -- 392
	if not canSaveSession() or play == nil then -- 392
		if fe ~= nil then -- 392
			fe:showToast("当前段落无法手动存档", 2) -- 394
		end -- 394
		return false -- 395
	end -- 395
	local snap = exportSessionWithMeta() -- 397
	if snap == nil then -- 397
		return false -- 399
	end -- 399
	local ok = saveSlot(slot, snap) -- 401
	if fe ~= nil then -- 401
		fe.menus:refreshSaveSlots() -- 402
	end -- 402
	if ok then -- 402
		if fe ~= nil then -- 402
			fe:showToast( -- 404
				"已保存至" .. slotDisplayName(slot), -- 404
				2 -- 404
			) -- 404
		end -- 404
	else -- 404
		if fe ~= nil then -- 404
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 406
		end -- 406
	end -- 406
	return ok -- 408
end -- 408
function deleteSaveSlotById(slot) -- 411
	local ok = deleteSlot(slot) -- 412
	if fe ~= nil then -- 412
		fe.menus:refreshSaveSlots() -- 413
	end -- 413
	if fe ~= nil then -- 413
		fe:showToast( -- 414
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 414
			2 -- 414
		) -- 414
	end -- 414
	return ok -- 415
end -- 415
function isScriptedPhaseLocked(roomKey, phase) -- 418
	if roomKey == "prologue" or roomKey == "city_night" then -- 418
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" then -- 418
			return true -- 422
		end -- 422
	end -- 422
	if roomKey == "gate" or roomKey == "city_night" then -- 422
		if phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" then -- 422
			return true -- 428
		end -- 428
	end -- 428
	if roomKey == "tower" then -- 428
		return phase == "tower-given" -- 432
	end -- 432
	return false -- 434
end -- 434
function resetGateHpBeforeRetry(p) -- 437
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then -- 437
		local previewHp = p:getGatePreviewHp() -- 440
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp -- 441
	end -- 441
end -- 441
function continueOfficialStory() -- 445
	return loadOfficialSlot("auto") -- 446
end -- 446
function loadOfficialSlot(slot) -- 449
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 449
		play:confirmEscortRestart() -- 452
		applyRoomTransition(play) -- 453
		if fe ~= nil then -- 453
			fe.screen = "play" -- 454
		end -- 454
		return play -- 455
	end -- 455
	local res = loadSlot(slot) -- 457
	if res.status ~= "ok" or res.state == nil then -- 457
		if fe ~= nil then -- 457
			fe.menus:refreshSaveSlots() -- 459
		end -- 459
		return nil -- 460
	end -- 460
	local s = res.state -- 462
	local idx = roomIndexByKey(s.roomKey) -- 463
	if idx < 0 then -- 463
		return nil -- 465
	end -- 465
	autosaveRetryAt = 0 -- 467
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 468
	autosaveTimer = 0 -- 469
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 470
	lastAutosaveSig = "" -- 471
	storyRun = createRun(s.seed, "official", profile) -- 472
	storyRun.checkpoint = s.checkpoint -- 473
	storyRun.story.route = s.route -- 474
	storyRun.story.hp = s.hp -- 475
	storyRun.story.maxHp = s.maxHp -- 476
	storyRun.story.hpAtGate = s.hpAtGate -- 477
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 478
	storyRun.story.settled = s.settled -- 479
	storyRun.story.phase = s.phase -- 480
	storyRun.story.countTick = s.countTick -- 481
	storyRun.story.phaseTick = s.phaseTick -- 482
	storyRun.story.handTicks = s.handTicks -- 483
	storyRun.story.handDone = s.handDone -- 484
	storyRun.story.lineSaid = s.lineSaid -- 485
	storyRun.story.tied = s.tied -- 486
	storyRun.story.carry = s.carry -- 487
	storyRun.story.escortDone = s.escortDone -- 488
	storyRun.story.craftedWeapon = s.craftedWeapon -- 489
	storyRun.story.equippedWeapon = s.equippedWeapon -- 490
	storyRun.inventory.wood = s.wood -- 491
	storyRun.inventory.bell = s.bell -- 492
	storyRun.inventory.scrap = s.scrap -- 493
	storyRun.inventory.wedge = s.wedge -- 494
	storyRun.inventory.ammo = s.ammo -- 495
	storyRun.inventory.shield = s.shield -- 496
	storyRun.inventory.pass = s.pass -- 497
	storyRun.inventory.quickbelt = s.quickbelt -- 498
	local k = 0 -- 499
	do -- 499
		k = 0 -- 500
		while k < #s.taken do -- 500
			storyRun.taken[s.taken[k + 1]] = true -- 501
			k = k + 1 -- 500
		end -- 500
	end -- 500
	do -- 500
		k = 0 -- 503
		while k < #s.segments do -- 503
			storyRun.story.segments[s.segments[k + 1]] = true -- 504
			k = k + 1 -- 503
		end -- 503
	end -- 503
	if s.campaignRoute ~= nil then -- 503
		storyRun.route = s.campaignRoute -- 507
	end -- 507
	if s.joined ~= nil then -- 507
		storyRun.joined = s.joined -- 510
	end -- 510
	if s.c1Latch ~= nil then -- 510
		storyRun.c1Latch = s.c1Latch -- 513
	end -- 513
	if s.c2Latch ~= nil then -- 513
		storyRun.c2Latch = s.c2Latch -- 516
	end -- 516
	if s.props ~= nil then -- 516
		do -- 516
			k = 0 -- 519
			while k < #s.props do -- 519
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 520
				local pid = parts[1] -- 521
				if pid ~= nil and pid ~= "" then -- 521
					local ____storyRun_props_42 = storyRun.props -- 523
					local ____temp_38 -- 524
					if parts[2] == nil then -- 524
						____temp_38 = true -- 524
					else -- 524
						____temp_38 = parts[2] == "1" -- 524
					end -- 524
					local ____temp_40 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 525
					local ____temp_41 = parts[4] == "1" -- 526
					local ____temp_39 -- 527
					if parts[5] == "1" then -- 527
						____temp_39 = true -- 527
					else -- 527
						____temp_39 = nil -- 527
					end -- 527
					____storyRun_props_42[pid] = {broken = ____temp_38, hp = ____temp_40, wedge = ____temp_41, revealed = ____temp_39} -- 523
				end -- 523
				k = k + 1 -- 519
			end -- 519
		end -- 519
	end -- 519
	local stTalents = createStoryTalents(s.seed) -- 532
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 532
		stTalents.randomState = s.talentSeed -- 534
	end -- 534
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 534
		stTalents.attempt = s.escortAttempt -- 537
	end -- 537
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 537
		stTalents.variant = s.escortVariant -- 540
	end -- 540
	stTalents.deferred = s.talentDeferred == true -- 542
	stTalents.room = s.talentRoom or "" -- 543
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 543
		do -- 543
			k = 0 -- 545
			while k < #s.talentRanks do -- 545
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 546
				local ____temp_43 -- 547
				if parts[1] ~= nil then -- 547
					____temp_43 = normalizeLegacyTalent(parts[1]) -- 547
				else -- 547
					____temp_43 = nil -- 547
				end -- 547
				local norm = ____temp_43 -- 547
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 548
				if norm ~= nil and rk > 0 then -- 548
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 550
				end -- 550
				k = k + 1 -- 545
			end -- 545
		end -- 545
	else -- 545
		stTalents.ranks.vitality = s.talentVitality or 0 -- 555
		stTalents.ranks.focus = s.talentReload or 0 -- 556
		stTalents.ranks.guard = s.talentGuard or 0 -- 557
		stTalents.ranks.salvage = s.talentCraft or 0 -- 558
	end -- 558
	if s.talentOffers ~= nil then -- 558
		do -- 558
			k = 0 -- 561
			while k < #s.talentOffers do -- 561
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 562
				if norm ~= nil then -- 562
					local ____stTalents_offers_44 = stTalents.offers -- 562
					____stTalents_offers_44[#____stTalents_offers_44 + 1] = norm -- 564
				end -- 564
				k = k + 1 -- 561
			end -- 561
		end -- 561
	end -- 561
	storyRun.story.talents = stTalents -- 568
	current = idx -- 569
	clock:reset() -- 570
	if fe ~= nil then -- 570
		fe.screen = "play" -- 572
	end -- 572
	play = nil -- 574
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 575
	local cur = play -- 576
	if cur ~= nil then -- 576
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 576
			cur.cartAxle = s.cartAxle -- 579
			cur.cartDocked = s.cartDocked -- 580
		end -- 580
		if (cur.room.key == "prologue" or cur.room.key == "city_night") and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 580
			cur.phase = "prologue-wake" -- 589
		end -- 589
		if cur.room.key == "gate" or cur.room.key == "city_night" and (string.find(s.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 589
			cur:restoreGateSession(s) -- 592
		end -- 592
		if cur.room.key == "north_road" and s.playerX ~= nil then -- 592
			if s.playerX >= 760 then -- 592
				cur.northCarryDone = true -- 595
			end -- 595
			if s.playerX >= 2460 then -- 595
				cur.northBenchRestDone = true -- 596
			end -- 596
		end -- 596
		if cur.room.key == "village" then -- 596
			if s.hasBottle == true then -- 596
				cur.hasBottle = true -- 599
			end -- 599
			if s.villagePassed == true then -- 599
				cur.passed = true -- 600
			end -- 600
		end -- 600
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 600
			cur.carryOn = true -- 604
			storyRun.story.carry = true -- 605
		end -- 605
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase) -- 607
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then -- 607
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth) -- 609
		end -- 609
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not ((cur.room.key == "gate" or cur.room.key == "city_night") and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then -- 609
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth) -- 614
		end -- 614
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then -- 614
			cur:restoreBracedShield(s.bracedShieldHp) -- 617
		end -- 617
		cur:protectResumeNpcOverlap() -- 619
		cur.cam.x = cur.player.x -- 620
		cur.cam.y = cur.player.y + 46 -- 621
		if fe ~= nil then -- 621
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH) -- 622
		end -- 622
	end -- 622
	return play -- 624
end -- 624
function flushProfile() -- 964
	local cur = play -- 965
	if cur ~= nil and cur.archiveDirty then -- 965
		cur.archiveDirty = false -- 967
		markProfilePending(profile) -- 968
	end -- 968
	local ok = flushSaveProfile() -- 970
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 971
	if not ok and cur ~= nil then -- 971
		cur.archiveDirty = true -- 973
	end -- 973
	if fe ~= nil then -- 973
		fe.menus:setArchiveState(profile) -- 975
	end -- 975
	return ok -- 976
end -- 976
function flushProfileOnFrame() -- 979
	if profilePending() and appClock < profileRetryAt then -- 979
		return false -- 980
	end -- 980
	return flushProfile() -- 981
end -- 981
function clearFinishedAutosave(p) -- 984
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 984
		return -- 986
	end -- 986
	if hasSessionSave() then -- 986
		if not clearSession() then -- 986
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 989
			return -- 990
		end -- 990
		if fe ~= nil then -- 990
			fe.menus:refreshSaveSlots() -- 992
		end -- 992
	end -- 992
	finishedAutosaveRetryAt = nil -- 994
end -- 994
function officialStartIndex() -- 998
	local mp = profile.museumPhase -- 999
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 1000
	if inMuseum then -- 1000
		return math.max( -- 1002
			0, -- 1002
			roomIndexByKey("museum") -- 1002
		) -- 1002
	end -- 1002
	local cn = roomIndexByKey("city_night") -- 1004
	return cn >= 0 and cn or 0 -- 1005
end -- 1005
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 1008
	if roomKey == "gate" or roomKey == "city_night" then -- 1008
		if gatePreset == "injured" then -- 1008
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 1018
		end -- 1018
		return -- 1020
	end -- 1020
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then -- 1020
		targetRun.joined = true -- 1023
		return -- 1024
	end -- 1024
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1024
		targetRun.story.route = "child" -- 1028
		targetRun.story.settled = true -- 1029
		targetRun.story.countTick = 1440 -- 1030
	elseif roomKey == "gatepath" or roomKey == "north_road" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 1030
		targetRun.story.route = "soldier" -- 1033
		targetRun.story.settled = true -- 1034
		targetRun.joined = true -- 1035
		targetRun.story.handDone = true -- 1036
		targetRun.story.tied = true -- 1037
		local ____targetRun_story_87 = targetRun.story -- 1038
		targetRun.story.maxHpAtGate = 3 -- 1038
		____targetRun_story_87.hpAtGate = 3 -- 1038
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1038
			targetRun.story.carry = true -- 1040
		end -- 1040
		if roomKey == "escort4" or roomKey == "escort5" then -- 1040
			targetRun.inventory.wood = 2 -- 1043
			targetRun.inventory.bell = 1 -- 1044
		end -- 1044
		if roomKey == "escort3" or roomKey == "north_road" then -- 1044
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1047
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1048
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1049
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1050
		end -- 1050
	end -- 1050
end -- 1008
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset, zoneIdx) -- 1055
	if source == nil then -- 1055
		source = "debug" -- 1057
	end -- 1057
	if fresh == nil then -- 1057
		fresh = false -- 1058
	end -- 1058
	current = idx -- 1064
	clock:reset() -- 1065
	if fe ~= nil then -- 1065
		fe.screen = "play" -- 1067
	end -- 1067
	play = nil -- 1069
	if fresh or source == "chapter" or storyRun == nil then -- 1069
		storyRun = createRun( -- 1072
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1072
			source, -- 1072
			profile -- 1072
		) -- 1072
		if fresh or source == "official" then -- 1072
			autosaveRetryAt = 0 -- 1074
			autosaveCooldown = 0 -- 1075
			runPlaySeconds = 0 -- 1076
			autosaveTimer = 0 -- 1077
			lastAutosaveSig = "" -- 1078
		end -- 1078
		if source == "chapter" then -- 1078
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1081
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1082
		end -- 1082
	else -- 1082
		storyRun.source = source -- 1085
	end -- 1085
	ensurePlay() -- 1087
	local firstPlay = play -- 1089
	if firstPlay ~= nil then -- 1089
		local key = ROOMS[current + 1].key -- 1091
		if key == "city_night" and zoneIdx ~= nil and zoneIdx > 0 then -- 1091
			firstPlay:applyCityNightZone(zoneIdx) -- 1093
			if fe ~= nil then -- 1093
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1094
			end -- 1094
		elseif key == "north_road" and zoneIdx ~= nil then -- 1094
			firstPlay:applyNorthRoadZone(zoneIdx) -- 1096
			if fe ~= nil then -- 1096
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1097
			end -- 1097
		elseif (key == "prologue" or key == "city_night") and (fresh and source == "official" or source == "chapter") then -- 1097
			firstPlay.phase = "prologue-wake" -- 1100
		end -- 1100
	end -- 1100
	flushProfile() -- 1103
end -- 1103
function startTutorialStage() -- 1107
	clock:reset() -- 1108
	if fe ~= nil then -- 1108
		fe.screen = "play" -- 1110
	end -- 1110
	local tutRun = createRun( -- 1112
		20261204, -- 1112
		"tutorial", -- 1112
		createArchive() -- 1112
	) -- 1112
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1113
	local reg = _G.package.loaded -- 1114
	reg["watch.play"] = play -- 1115
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1116
	if fe ~= nil then -- 1116
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1118
	end -- 1118
	return play -- 1120
end -- 1120
function applySize() -- 1123
	if root == nil then -- 1123
		return -- 1125
	end -- 1125
	root.size = Size(viewW, viewH) -- 1127
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1128
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1129
	menuVp = computeMenuViewport(stageVp) -- 1130
	lastSafeSig = safeSigOf(stageVp.safe) -- 1131
	if input ~= nil then -- 1131
		input:setStageViewport(stageVp) -- 1133
	end -- 1133
	if fe ~= nil then -- 1133
		fe:setStagePlacement(stageVp) -- 1136
	end -- 1136
end -- 1136
function syncFrameAdapters(frameDt) -- 1140
	if input == nil then -- 1140
		return -- 1142
	end -- 1142
	local target = input.target -- 1144
	if not target.supportsTouch and not target.supportsGamepad then -- 1144
		return -- 1146
	end -- 1146
	local p = play -- 1148
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1149
	local pausedPlay = isPlayMode and p ~= nil and p.paused -- 1151
	local fullscreenUi = fe ~= nil and fe:shouldUseFullscreenUi(pausedPlay) -- 1152
	local uiVp = fullscreenUi and menuVp or stageVp -- 1153
	local storyTalentBoxes = not fullscreenUi and target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1154
		p, -- 1156
		stageVp.stageW, -- 1156
		stageVp.stageH, -- 1156
		input:isTouchMode() -- 1156
	) or ({}) -- 1156
	local isFs = false -- 1159
	if target:canToggleFullscreen() then -- 1159
		do -- 1159
			local function ____catch() -- 1159
				isFs = false -- 1164
			end -- 1164
			local ____try = pcall(function() -- 1164
				isFs = App.fullScreen -- 1162
			end) -- 1162
			if not ____try then -- 1162
				____catch() -- 1162
			end -- 1162
		end -- 1162
	end -- 1162
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1167
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait and not fullscreenUi -- 1169
	local hudPauseBox = not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1170
	local ____input_125 = input -- 1175
	local ____input_syncFrame_126 = input.syncFrame -- 1175
	local ____temp_120 = fe ~= nil and fe.screen or "title" -- 1178
	local ____storyRun_121 = storyRun -- 1180
	local ____isPlayMode_96 -- 1181
	if isPlayMode then -- 1181
		____isPlayMode_96 = fe and fe.cam -- 1181
	else -- 1181
		____isPlayMode_96 = nil -- 1181
	end -- 1181
	local ____input_122 = input -- 1182
	local ____temp_97 -- 1183
	if fe ~= nil then -- 1183
		____temp_97 = fe.contract:isAssistHintsEnabled() -- 1183
	else -- 1183
		____temp_97 = true -- 1183
	end -- 1183
	local ____temp_98 -- 1184
	if fe ~= nil then -- 1184
		____temp_98 = fe.audio:isAllMuted() -- 1184
	else -- 1184
		____temp_98 = false -- 1184
	end -- 1184
	local ____isFs_123 = isFs -- 1185
	local ____storyTalentBoxes_124 = storyTalentBoxes -- 1186
	local ____temp_99 -- 1187
	if not fullscreenUi and p and fe then -- 1187
		____temp_99 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1187
	else -- 1187
		____temp_99 = nil -- 1187
	end -- 1187
	local ____fullscreenUi_102 -- 1188
	if fullscreenUi then -- 1188
		____fullscreenUi_102 = nil -- 1188
	else -- 1188
		____fullscreenUi_102 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1188
	end -- 1188
	local ____fullscreenUi_105 -- 1189
	if fullscreenUi then -- 1189
		____fullscreenUi_105 = nil -- 1189
	else -- 1189
		____fullscreenUi_105 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1189
	end -- 1189
	local ____temp_110 -- 1190
	if not fullscreenUi and (p and p.reloadOpen) then -- 1190
		____temp_110 = fe and fe:getReloadWheelLayout() -- 1190
	else -- 1190
		____temp_110 = nil -- 1190
	end -- 1190
	local ____temp_115 -- 1191
	if not fullscreenUi and (p and p.craftBench.active) then -- 1191
		____temp_115 = fe and fe:getCraftBenchSelectedIndex() -- 1191
	else -- 1191
		____temp_115 = nil -- 1191
	end -- 1191
	local ____temp_119 = not fullscreenUi -- 1192
	if ____temp_119 then -- 1192
		local ____temp_118 = fe and fe.roguelikeUi:isLedgerOpen() -- 1192
		if ____temp_118 == nil then -- 1192
			____temp_118 = false -- 1192
		end -- 1192
		____temp_119 = ____temp_118 -- 1192
	end -- 1192
	____input_syncFrame_126(____input_125, { -- 1175
		viewport = uiVp, -- 1176
		mode = 1, -- 1177
		screen = ____temp_120, -- 1178
		play = p, -- 1179
		run = ____storyRun_121, -- 1180
		cam = ____isPlayMode_96, -- 1181
		input = ____input_122, -- 1182
		assistHintsEnabled = ____temp_97, -- 1183
		isMuted = ____temp_98, -- 1184
		isFullscreen = ____isFs_123, -- 1185
		storyTalentBoxes = ____storyTalentBoxes_124, -- 1186
		escortDeathBoxes = ____temp_99, -- 1187
		ledgerBox = ____fullscreenUi_102, -- 1188
		talentToggleBox = ____fullscreenUi_105, -- 1189
		reloadWheelLayout = ____temp_110, -- 1190
		craftSelectedIdx = ____temp_115, -- 1191
		ledgerOpen = ____temp_119, -- 1192
		settingsOpen = settingsOpen, -- 1193
		hudPauseBox = hudPauseBox, -- 1194
		dt = frameDt -- 1195
	}) -- 1195
end -- 1195
function renderTouchOverlay() -- 1199
	if input ~= nil then -- 1199
		input:renderOverlay() -- 1200
	end -- 1200
end -- 1200
function tick(frameDt) -- 1203
	appClock = appClock + math.min( -- 1204
		0.05, -- 1204
		math.max(0, frameDt) -- 1204
	) -- 1204
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1205
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1206
	if w ~= viewW or h ~= viewH then -- 1206
		viewW = w -- 1208
		viewH = h -- 1209
		applySize() -- 1210
	elseif isMobilePlatform() then -- 1210
		safeProbeTimer = safeProbeTimer + math.min( -- 1213
			0.1, -- 1213
			math.max(0, frameDt) -- 1213
		) -- 1213
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1213
			safeProbeTimer = 0 -- 1215
			refreshViewportIfSafeChanged() -- 1216
		end -- 1216
	end -- 1216
	if input == nil then -- 1216
		return -- 1220
	end -- 1220
	local prevInputMode = input.inputMode -- 1222
	syncFrameAdapters(frameDt) -- 1223
	input:update(frameDt) -- 1224
	if input.inputMode ~= prevInputMode then -- 1224
		syncFrameAdapters(0) -- 1227
	end -- 1227
	if input.userInteracted then -- 1227
		onFirstUserGesture() -- 1231
	end -- 1231
	if pendingWinSizeSaveTimer > 0 then -- 1231
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1234
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1234
			do -- 1234
				pcall(function() -- 1234
					if not App.fullScreen then -- 1234
						local ws = App.winSize -- 1238
						if ws.width >= 640 and ws.height >= 360 then -- 1238
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1240
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1241
							saveControlSettings(input.settings) -- 1242
						end -- 1242
					end -- 1242
				end) -- 1242
			end -- 1242
		end -- 1242
	end -- 1242
	if input.muteTogglePressed and fe ~= nil then -- 1242
		input.muteTogglePressed = false -- 1251
		local muted = fe.audio:toggleAllMuted() -- 1252
		input.settings.muted = muted -- 1253
		saveControlSettings(input.settings) -- 1254
	end -- 1254
	if input.fullscreenTogglePressed then -- 1254
		input.fullscreenTogglePressed = false -- 1257
		toggleFullscreen() -- 1258
	end -- 1258
	syncPowerMode() -- 1260
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1260
		startupNoticeShown = true -- 1262
		local rel = getReleaseConfig() -- 1263
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1263
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1265
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1265
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1267
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1267
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1269
		end -- 1269
	end -- 1269
	if input.artifactTogglePressed then -- 1269
		input.artifactTogglePressed = false -- 1273
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1273
			play:toggleArtifactWeapon() -- 1276
		end -- 1276
	end -- 1276
	if input.bottleCanceled and play ~= nil then -- 1276
		input.bottleCanceled = false -- 1280
		play:cancelBottleAim(input) -- 1281
	end -- 1281
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1281
		if fe:canPickStoryTalent(play) then -- 1281
			play:chooseTalent(input.pickRoom - 1) -- 1288
		end -- 1288
	end -- 1288
	input.pickRoom = 0 -- 1291
	tickFrontend(frameDt) -- 1292
	renderTouchOverlay() -- 1293
end -- 1293
function registerPlay() -- 1297
	local reg = _G.package.loaded -- 1298
	reg["watch.play"] = play -- 1299
	reg["watch.room"] = ROOMS[current + 1].key -- 1300
end -- 1300
function ensurePlay(resume) -- 1304
	if storyRun == nil then -- 1304
		storyRun = createRun(20261124, "debug", profile) -- 1308
	end -- 1308
	finishedAutosaveRetryAt = 0 -- 1310
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1311
	registerPlay() -- 1312
	clock:reset() -- 1313
	if fe ~= nil then -- 1313
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1315
	end -- 1315
end -- 1315
function applyRoomTransition(p) -- 1320
	if p.wantRoom == "" then -- 1320
		return false -- 1322
	end -- 1322
	local key = p.wantRoom -- 1324
	p.wantRoom = "" -- 1325
	local idx = roomIndexByKey(key) -- 1326
	if idx < 0 then -- 1326
		return false -- 1328
	end -- 1328
	local profileSaved = flushProfile() -- 1333
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1333
		p.restartStory = false -- 1335
		if fe ~= nil then -- 1335
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1337
			fe.screen = "epilogue" -- 1338
		end -- 1338
		if input ~= nil then -- 1338
			input:clearTransient(true) -- 1340
		end -- 1340
		return true -- 1341
	end -- 1341
	local leaving = p:drainEvents() -- 1343
	if p.restartStory then -- 1343
		local nextSource = storyRun and storyRun.source or "debug" -- 1345
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1346
		storyRun = createRun(nextSeed, nextSource, profile) -- 1347
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1347
		storyRun.story.hp = storyRun.story.maxHp -- 1350
	end -- 1350
	current = idx -- 1352
	trimUnusedCache() -- 1353
	ensurePlay() -- 1354
	local fresh = play -- 1355
	if fresh ~= nil then -- 1355
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then -- 1355
			fresh.phase = "prologue-wake" -- 1358
		end -- 1358
		fresh:adoptEvents(leaving) -- 1360
	end -- 1360
	if not p.restartStory then -- 1360
		saveCurrentSession() -- 1363
	end -- 1363
	clock:reset() -- 1365
	return true -- 1366
end -- 1366
function tickFrontend(frameDt) -- 1369
	if fe == nil or input == nil then -- 1369
		return -- 1371
	end -- 1371
	if fe.screen ~= "play" then -- 1371
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1376
		local ____profilePending_result_139 -- 1377
		if profilePending() then -- 1377
			____profilePending_result_139 = flushProfileOnFrame() -- 1377
		else -- 1377
			____profilePending_result_139 = retryCleanup -- 1377
		end -- 1377
		local resumeCleanup = ____profilePending_result_139 -- 1377
		if resumeCleanup and play ~= nil then -- 1377
			clearFinishedAutosave(play) -- 1379
		end -- 1379
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1381
		input:consumeEdges() -- 1382
		if act.type == "splashDone" then -- 1382
			fe.menus:resetInput() -- 1384
			fe.screen = "title" -- 1385
		elseif act.type == "continue" then -- 1385
			if continueOfficialStory() == nil then -- 1385
				fe:showToast("读取存档失败", 2.2) -- 1388
			end -- 1388
		elseif act.type == "start" or act.type == "replayStory" then -- 1388
			if clearSessionForRestart() then -- 1388
				enterPlayRoom( -- 1391
					officialStartIndex(), -- 1391
					"official", -- 1391
					true -- 1391
				) -- 1391
			end -- 1391
		elseif act.type == "startTutorial" then -- 1391
			startTutorialStage() -- 1393
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1393
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1393
				fe.menus:confirmUnsavedExit(act) -- 1396
			else -- 1396
				enterPlayRoom( -- 1398
					act.roomIndex, -- 1398
					"chapter", -- 1398
					false, -- 1398
					nil, -- 1398
					act.route, -- 1398
					act.gatePreset, -- 1398
					act.zoneIdx -- 1398
				) -- 1398
			end -- 1398
		elseif act.type == "openChapters" then -- 1398
			fe.menus:setArchiveState(profile) -- 1401
			fe.menus:refreshSaveSlots() -- 1402
			fe.menus:openChapters() -- 1403
			fe.screen = "chapters" -- 1404
		elseif act.type == "openControls" then -- 1404
			fe.menus:resetInput() -- 1406
			fe.screen = "controls" -- 1407
		elseif act.type == "openSaves" then -- 1407
			fe.menus:openSaves(false) -- 1409
			fe.screen = "saves" -- 1410
		elseif act.type == "openSettings" then -- 1410
			fe.menus:openSettings() -- 1412
			fe.screen = "settings" -- 1413
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1413
			if loadOfficialSlot(act.slot) ~= nil then -- 1413
				fe:showToast( -- 1416
					"已读取" .. slotDisplayName(act.slot), -- 1416
					2 -- 1416
				) -- 1416
			else -- 1416
				fe:showToast("读取存档失败", 2.2) -- 1418
			end -- 1418
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1418
			deleteSaveSlotById(act.slot) -- 1421
		elseif act.type == "openHistory" then -- 1421
			fe.menus:openHistory(true) -- 1423
			fe.screen = "history" -- 1424
		elseif act.type == "backEpilogue" then -- 1424
			fe.menus:resetInput() -- 1426
			fe.screen = "epilogue" -- 1427
		elseif act.type == "backTitle" then -- 1427
			fe.menus:resetInput() -- 1429
			fe.screen = "title" -- 1430
		elseif act.type == "backPause" then -- 1430
			fe.menus:resetInput() -- 1432
			fe.screen = "play" -- 1433
		elseif act.type == "quit" then -- 1433
			quitGame() -- 1435
		end -- 1435
		return -- 1437
	end -- 1437
	if play == nil then -- 1437
		ensurePlay() -- 1442
	end -- 1442
	if play == nil then -- 1442
		return -- 1445
	end -- 1445
	local p = play -- 1447
	p.aimX = input.mx -- 1449
	p.aimY = input.my -- 1450
	local zoneTap = input.touchZoneTap -- 1452
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1452
		input.touchZoneTap = "" -- 1453
	end -- 1453
	if not p.paused and zoneTap ~= "" then -- 1453
		if zoneTap == "tactical:use" then -- 1453
			p:useTacticalItem() -- 1458
			input.fire.pressed = false -- 1459
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1459
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1461
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1461
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1463
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1463
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1465
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1465
			fe.roguelikeUi:closeLedger() -- 1467
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1468
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1468
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1470
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1470
			fe:confirmCraftBenchFromTouch(p) -- 1472
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1472
			local cIdx = __TS__ParseInt( -- 1474
				string.sub(zoneTap, 12), -- 1474
				10 -- 1474
			) -- 1474
			if cIdx >= 0 then -- 1474
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1476
			end -- 1476
		end -- 1476
	end -- 1476
	if not p.paused and p.escortFailed then -- 1476
		local deathAction = "" -- 1483
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1483
			deathAction = "retry" -- 1485
		elseif zoneTap == "escort:title" then -- 1485
			deathAction = "title" -- 1487
		else -- 1487
			if input.navLeft or input.navPrevTab then -- 1487
				fe.roguelikeUi.deathSelected = 0 -- 1490
			elseif input.navRight or input.navNextTab then -- 1490
				fe.roguelikeUi.deathSelected = 1 -- 1492
			end -- 1492
			if input.pause.pressed or input.navBack then -- 1492
				deathAction = "title" -- 1495
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1495
				deathAction = "retry" -- 1497
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1497
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1499
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1499
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1502
			end -- 1502
		end -- 1502
		if deathAction == "retry" then -- 1502
			input:consumeEdges() -- 1506
			p:confirmEscortRestart() -- 1507
			applyRoomTransition(p) -- 1508
			return -- 1509
		end -- 1509
		if deathAction == "title" then -- 1509
			input:consumeEdges() -- 1512
			fe.audio:stopRoomTransient() -- 1513
			fe.menus:resetInput() -- 1514
			fe.screen = "title" -- 1515
			input:clearTransient(true) -- 1516
			return -- 1517
		end -- 1517
		input.pause.pressed = false -- 1519
		input.retry.pressed = false -- 1520
		input.fire.pressed = false -- 1521
	end -- 1521
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1521
		clock:reset() -- 1525
		fe:renderPlay( -- 1526
			frameDt, -- 1526
			p, -- 1526
			input, -- 1526
			stageVp.stageW, -- 1526
			stageVp.stageH -- 1526
		) -- 1526
		input:consumeEdges() -- 1527
		return -- 1528
	end -- 1528
	local offers = p:getStoryTalentOffers() -- 1531
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1531
		if fe.hud.talentSelected >= #offers then -- 1531
			fe.hud.talentSelected = 0 -- 1534
		end -- 1534
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1534
			local idx = __TS__ParseInt( -- 1537
				string.sub(zoneTap, 8), -- 1537
				10 -- 1537
			) -- 1537
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1537
				fe.hud.talentSelected = idx -- 1539
				input.fire.pressed = false -- 1540
			end -- 1540
		else -- 1540
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1543
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1546
			if totalDelta ~= 0 then -- 1546
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1548
				input.talentDelta = 0 -- 1549
			end -- 1549
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1549
				p:chooseTalent(fe.hud.talentSelected) -- 1552
				input.talentConfirm = false -- 1553
				input.fire.pressed = false -- 1554
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1554
				input.fire.pressed = false -- 1557
			end -- 1557
		end -- 1557
	end -- 1557
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1557
		if input.navConfirm then -- 1557
			input.interact.pressed = true -- 1565
		end -- 1565
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1567
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1567
			local profileSaved = flushProfile() -- 1569
			if profileSaved then -- 1569
				clearFinishedAutosave(p) -- 1570
			end -- 1570
			fe.audio:stopRoomTransient() -- 1571
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1572
			fe.screen = "epilogue" -- 1576
			input:clearTransient(true) -- 1577
			input:consumeEdges() -- 1578
			return -- 1579
		end -- 1579
	end -- 1579
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1579
		p:closeCraftBench() -- 1584
		input:consumeEdges() -- 1585
		return -- 1586
	end -- 1586
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1586
		input.pause.pressed = true -- 1589
		input.fire.pressed = false -- 1590
		input.fire.held = false -- 1591
		input.uiPressed = false -- 1592
	end -- 1592
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1592
		p.paused = true -- 1595
		p:cancelBottleAim(input) -- 1596
		saveCurrentSession() -- 1597
		fe.menus:openPause() -- 1598
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1599
		input:clearTransient(true) -- 1600
		input:consumeEdges() -- 1601
	end -- 1601
	if p.paused then -- 1601
		clock:reset() -- 1606
		local pauseAct = fe:renderPlay( -- 1607
			frameDt, -- 1607
			p, -- 1607
			input, -- 1607
			stageVp.stageW, -- 1607
			stageVp.stageH -- 1607
		) -- 1607
		input:consumeEdges() -- 1608
		if pauseAct.type == "resume" then -- 1608
			p.paused = false -- 1610
		elseif pauseAct.type == "tutorialResetStep" then -- 1610
			p.paused = false -- 1612
			local ____opt_142 = p.tutorialDirector -- 1612
			if ____opt_142 ~= nil then -- 1612
				____opt_142:resetStep(p) -- 1613
			end -- 1613
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1614
		elseif pauseAct.type == "tutorialSkipStep" then -- 1614
			p.paused = false -- 1616
			local ____opt_144 = p.tutorialDirector -- 1616
			if ____opt_144 ~= nil then -- 1616
				____opt_144:skipStep(p) -- 1617
			end -- 1617
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1618
		elseif pauseAct.type == "retry" then -- 1618
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1618
				p:restartEscortRun() -- 1621
				applyRoomTransition(p) -- 1622
			else -- 1622
				resetGateHpBeforeRetry(p) -- 1624
				ensurePlay({checkpoint = p.checkpoint}) -- 1625
			end -- 1625
		elseif pauseAct.type == "openChapters" then -- 1625
			fe.audio:stopRoomTransient() -- 1628
			fe.audio:setPaused(false) -- 1629
			fe.menus:setArchiveState(profile) -- 1630
			fe.menus:refreshSaveSlots() -- 1631
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or nil) -- 1632
			fe.menus:openChapters(current, p.storyRoute, activeZone) -- 1637
			fe.screen = "chapters" -- 1638
		elseif pauseAct.type == "toggleFullscreen" then -- 1638
			toggleFullscreen() -- 1640
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1640
			saveToManualSlot(pauseAct.slot) -- 1642
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1642
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1642
				fe:showToast( -- 1645
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1645
					2 -- 1645
				) -- 1645
			else -- 1645
				fe:showToast("读取存档失败", 2.2) -- 1647
			end -- 1647
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1647
			deleteSaveSlotById(pauseAct.slot) -- 1650
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1650
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1650
				fe.menus:confirmUnsavedExit(pauseAct) -- 1653
			elseif pauseAct.type == "quit" then -- 1653
				quitGame(false) -- 1655
			else -- 1655
				fe.menus:refreshSaveSlots() -- 1657
				fe.audio:stopRoomTransient() -- 1658
				trimUnusedCache() -- 1659
				fe.menus:resetInput() -- 1660
				fe.screen = "title" -- 1661
			end -- 1661
		end -- 1661
		return -- 1664
	end -- 1664
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1667
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" -- 1668
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then -- 1668
		input:consumeEdges() -- 1672
		if p.room.key == "tutorial" then -- 1672
			local ____opt_146 = p.tutorialDirector -- 1672
			if ____opt_146 ~= nil then -- 1672
				____opt_146:resetStep(p) -- 1674
			end -- 1674
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1675
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then -- 1675
			p:restartEscortRun() -- 1678
			applyRoomTransition(p) -- 1679
		else -- 1679
			resetGateHpBeforeRetry(p) -- 1682
			ensurePlay({checkpoint = p.checkpoint}) -- 1683
		end -- 1683
		return -- 1685
	end -- 1685
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1688
	if worldPromptClick == "tap" then -- 1688
		input.interact.pressed = true -- 1690
		input.interact.held = true -- 1691
		input.frameInteractPressed = true -- 1692
		input.fire.pressed = false -- 1693
		input.fire.held = false -- 1694
	elseif worldPromptClick == "hold" then -- 1694
		if input.uiPressed or input.fire.pressed then -- 1694
			input.interact.pressed = true -- 1697
			input.frameInteractPressed = true -- 1698
		end -- 1698
		input.interact.held = true -- 1700
		input.fire.pressed = false -- 1701
		input.fire.held = false -- 1702
	end -- 1702
	local ____temp_150 = p.room.key == "tutorial" -- 1705
	if ____temp_150 then -- 1705
		local ____opt_148 = p.tutorialGuide -- 1705
		____temp_150 = (____opt_148 and ____opt_148.completed) == true -- 1705
	end -- 1705
	local tutorialDoneModal = ____temp_150 -- 1705
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1706
	local i = 0 -- 1707
	do -- 1707
		i = 0 -- 1708
		while i < steps do -- 1708
			input:beginStep(i == 0) -- 1709
			p:update(STEP, input) -- 1710
			input:endStep() -- 1711
			if p.wantRoom ~= "" then -- 1711
				break -- 1713
			end -- 1713
			i = i + 1 -- 1708
		end -- 1708
	end -- 1708
	if applyRoomTransition(p) then -- 1708
		return -- 1719
	end -- 1719
	local profileSaved = flushProfileOnFrame() -- 1723
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1723
		runPlaySeconds = runPlaySeconds + math.min( -- 1725
			0.1, -- 1725
			math.max(0, frameDt) -- 1725
		) -- 1725
		autosaveTimer = autosaveTimer + math.min( -- 1726
			0.1, -- 1726
			math.max(0, frameDt) -- 1726
		) -- 1726
		if autosaveCooldown > 0 then -- 1726
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1728
		end -- 1728
	end -- 1728
	if p.run.finished then -- 1728
		if profileSaved then -- 1728
			clearFinishedAutosave(p) -- 1732
		end -- 1732
	elseif p.sessionDirty then -- 1732
		if appClock >= autosaveRetryAt then -- 1732
			saveCurrentSession() -- 1734
		end -- 1734
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1734
		local sig = sessionMilestoneSignature(p) -- 1736
		if lastAutosaveSig == "" then -- 1736
			lastAutosaveSig = sig -- 1738
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1738
			saveCurrentSession() -- 1740
		end -- 1740
	end -- 1740
	local playAct = fe:renderPlay( -- 1743
		frameDt, -- 1743
		p, -- 1743
		input, -- 1743
		stageVp.stageW, -- 1743
		stageVp.stageH -- 1743
	) -- 1743
	if playAct.type == "tutorialResetStep" then -- 1743
		local ____opt_151 = p.tutorialDirector -- 1743
		if ____opt_151 ~= nil then -- 1743
			____opt_151:resetStep(p) -- 1745
		end -- 1745
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1746
	elseif playAct.type == "tutorialSkipStep" then -- 1746
		local ____opt_153 = p.tutorialDirector -- 1746
		if ____opt_153 ~= nil then -- 1746
			____opt_153:skipStep(p) -- 1748
		end -- 1748
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1749
	elseif playAct.type == "start" then -- 1749
		input:clearTransient(true) -- 1751
		if clearSessionForRestart() then -- 1751
			enterPlayRoom( -- 1752
				officialStartIndex(), -- 1752
				"official", -- 1752
				true -- 1752
			) -- 1752
		end -- 1752
	elseif playAct.type == "toTitle" then -- 1752
		fe.menus:refreshSaveSlots() -- 1754
		fe.audio:stopRoomTransient() -- 1755
		trimUnusedCache() -- 1756
		fe.menus:resetInput() -- 1757
		fe.screen = "title" -- 1758
		input:clearTransient(true) -- 1759
	end -- 1759
end -- 1759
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
pendingWinSizeSaveTimer = -1 -- 64
startupNoticeShown = false -- 65
lastSafeSig = "" -- 66
safeProbeTimer = 0 -- 67
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 68
local function isReleaseBuild() -- 104
	return isReleaseMode() -- 105
end -- 104
local function handleBackButton() -- 194
	if fe == nil then -- 194
		return -- 196
	end -- 196
	if fe.screen == "splash" then -- 196
		fe.menus:resetSplash() -- 199
		fe.screen = "title" -- 200
		fe.menus:resetInput() -- 201
		return -- 202
	end -- 202
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 202
		fe.menus:triggerBack() -- 205
		return -- 206
	end -- 206
	if fe.screen == "title" then -- 206
		if not canQuitApp() then -- 206
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 210
			return -- 211
		end -- 211
		if appClock - lastBackPressClock <= 2 then -- 211
			quitGame() -- 214
		else -- 214
			lastBackPressClock = appClock -- 216
			fe:showToast("再按一次返回退出游戏", 2) -- 217
		end -- 217
		return -- 219
	end -- 219
	if fe.screen == "play" and play ~= nil then -- 219
		if play.escortFailed then -- 219
			fe.audio:stopRoomTransient() -- 223
			fe.menus:resetInput() -- 224
			fe.screen = "title" -- 225
			if input ~= nil then -- 225
				input:clearTransient(true) -- 226
			end -- 226
			return -- 227
		end -- 227
		if fe.roguelikeUi:isLedgerOpen() then -- 227
			fe.roguelikeUi:closeLedger() -- 230
			return -- 231
		end -- 231
		if play.paused then -- 231
			fe.menus:triggerBack() -- 234
			return -- 235
		end -- 235
		if play.craftBench.active then -- 235
			play:closeCraftBench() -- 238
			return -- 239
		end -- 239
		play.paused = true -- 241
		play:cancelBottleAim(input) -- 242
		saveCurrentSession() -- 243
		fe.menus:openPause() -- 244
		if input ~= nil then -- 244
			input:clearTransient(true) -- 245
		end -- 245
	end -- 245
end -- 194
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 254
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 256
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 256
		quitGame() -- 258
		return -- 259
	end -- 259
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 262
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 262
		fe.screen = "play" -- 264
	end -- 264
	if fe.screen == "splash" then -- 264
		fe.menus:resetSplash() -- 267
		fe.screen = "title" -- 268
		fe.menus:focusQuit("title") -- 269
		fe:showToast( -- 270
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 270
			2.6 -- 270
		) -- 270
		return -- 271
	end -- 271
	if fe.screen == "play" and play ~= nil then -- 271
		if fe.roguelikeUi:isLedgerOpen() then -- 271
			fe.roguelikeUi:closeLedger() -- 275
		end -- 275
		if not play.paused then -- 275
			if play.craftBench.active then -- 275
				play:closeCraftBench() -- 279
			end -- 279
			play.paused = true -- 281
			play:cancelBottleAim(input) -- 282
			local saved = saveCurrentSession() -- 283
			fe.menus:openPause() -- 284
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 285
			if input ~= nil then -- 285
				input:clearTransient(true) -- 286
			end -- 286
			syncPowerMode() -- 287
			fe:showToast( -- 288
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 288
				3 -- 288
			) -- 288
			return -- 289
		end -- 289
		fe.menus:focusQuit("play") -- 291
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 292
		fe:showToast( -- 293
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 293
			2.6 -- 293
		) -- 293
		return -- 294
	end -- 294
	if fe.screen == "title" then -- 294
		fe.menus:focusQuit("title") -- 297
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 298
		fe:showToast( -- 299
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 299
			2.6 -- 299
		) -- 299
		return -- 300
	end -- 300
	fe.screen = "title" -- 302
	fe.menus:focusQuit("title") -- 303
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 304
	fe:showToast( -- 305
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 305
		2.6 -- 305
	) -- 305
end -- 254
function ____exports.start(parent, _initialMode, startScreen) -- 627
	if _initialMode == nil then -- 627
		_initialMode = 1 -- 627
	end -- 627
	if startScreen == nil then -- 627
		startScreen = "title" -- 627
	end -- 627
	root = parent -- 628
	local loaded = loadSave() -- 632
	profile = loaded.state -- 633
	profileStatus = loaded.status -- 634
	profileDetail = loaded.detail -- 635
	fe = __TS__New(WatchFrontend, parent) -- 636
	fe.screen = startScreen -- 637
	if startScreen == "splash" then -- 637
		fe.menus:resetSplash() -- 639
	end -- 639
	fe.menus:setArchiveState(profile) -- 641
	fe.menus:refreshSaveSlots() -- 642
	fe:setVisible(true) -- 643
	input = __TS__New(Input) -- 645
	fe.audio:applyUserVolumes(input.settings) -- 646
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 647
	if input.settings.muted then -- 647
		fe.audio:setAllMuted(true) -- 649
	end -- 649
	fe.menus.onToggleFullscreen = function() -- 651
		toggleFullscreen() -- 652
	end -- 651
	fe.menus.onViewportSettingsChanged = function() -- 654
		applySize() -- 655
	end -- 654
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 654
		do -- 654
			pcall(function() -- 654
				if input.settings.fullscreen then -- 654
					if not App.fullScreen then -- 654
						App.fullScreen = true -- 662
					end -- 662
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 662
					local curSize = App.winSize -- 665
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 665
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 668
					end -- 668
				end -- 668
			end) -- 668
		end -- 668
	end -- 668
	windowFocused = true -- 675
	lastAppliedIdle = nil -- 676
	startupNoticeShown = false -- 677
	syncPowerMode() -- 678
	input:attach( -- 679
		parent, -- 679
		{ -- 679
			onFirstUserGesture = function() -- 680
				onFirstUserGesture() -- 681
			end, -- 680
			onToggleFullscreen = function() -- 683
				toggleFullscreen() -- 684
			end, -- 683
			onKeyDownEvent = function(____, key) -- 686
				if input == nil then -- 686
					return -- 688
				end -- 688
				local kbmActive = input:isKbmMode() -- 690
				local modeLocked = input:isModeLocked() -- 691
				local allowKbmGameplay = kbmActive or not modeLocked -- 692
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 693
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 694
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 694
					if not allowKbmGameplay then -- 694
						return -- 699
					end -- 699
					if key == "1" or key == "2" or key == "3" then -- 699
						input:requestPickRoom(__TS__Number(key)) -- 702
						return -- 703
					end -- 703
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 703
						play:toggleArtifactWeapon() -- 706
						return -- 707
					end -- 707
				end -- 707
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 707
					if allowKbmGameplay then -- 707
						fe.menus:onKeyEvent(key) -- 712
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 712
						fe.menus:onKeyEvent(key) -- 717
					end -- 717
				end -- 717
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 717
					if key == "E" then -- 717
						input.interact.pressed = true -- 722
					elseif key == "Space" then -- 722
						input.jump.pressed = true -- 724
					elseif key == "Escape" then -- 724
						input.pause.pressed = true -- 726
					end -- 726
				end -- 726
			end -- 686
		} -- 686
	) -- 686
	parent:gslot( -- 733
		"AppChange", -- 733
		function(settingName) -- 733
			if settingName == "Size" then -- 733
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 735
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 736
				if curW > 0 and curH > 0 then -- 736
					viewW = curW -- 738
					viewH = curH -- 739
					applySize() -- 740
				end -- 740
				if input ~= nil and isDesktopNative() then -- 740
					pendingWinSizeSaveTimer = 0.45 -- 743
				end -- 743
				return -- 745
			end -- 745
			if input == nil or not isDesktopNative() then -- 745
				return -- 748
			end -- 748
			if settingName == "FullScreen" then -- 748
				do -- 748
					pcall(function() -- 748
						input.settings.fullscreen = App.fullScreen -- 752
						saveControlSettings(input.settings) -- 753
					end) -- 753
				end -- 753
			end -- 753
		end -- 733
	) -- 733
	parent:gslot( -- 761
		"AppEvent", -- 761
		function(eventType, payload) -- 761
			if eventType == "BackButton" then -- 761
				handleBackButton() -- 763
				return -- 764
			end -- 764
			if eventType == "LowMemory" then -- 764
				trimUnusedCache() -- 767
				return -- 768
			end -- 768
			if eventType == "WindowClose" then -- 768
				handleWindowClose(type(payload) == "number" and payload or nil) -- 771
				return -- 772
			end -- 772
			if eventType == "Quit" or eventType == "Shutdown" then -- 772
				flushProfile() -- 775
				saveCurrentSession() -- 776
				if input ~= nil then -- 776
					input:clearTransient(false) -- 777
				end -- 777
				return -- 778
			end -- 778
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 778
				windowFocused = false -- 781
				if play ~= nil and play.craftBench.active then -- 781
					play:closeCraftBench() -- 783
				end -- 783
				flushProfile() -- 785
				saveCurrentSession() -- 786
				if input ~= nil then -- 786
					input:clearTransient(true) -- 787
				end -- 787
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 787
					play.paused = true -- 789
					play:cancelBottleAim(input) -- 790
					fe.menus:openPause() -- 791
				end -- 791
				if fe ~= nil then -- 791
					fe.audio:setAppSuspended(true) -- 794
				end -- 794
				syncPowerMode() -- 796
				return -- 797
			end -- 797
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 797
				windowFocused = true -- 800
				if fe ~= nil then -- 800
					fe.audio:setAppSuspended(false) -- 802
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 803
					fe.audio:setPaused(paused) -- 804
				end -- 804
				syncPowerMode() -- 806
				if isMobilePlatform() then -- 806
					safeProbeTimer = 0 -- 808
					refreshViewportIfSafeChanged() -- 809
				end -- 809
			end -- 809
		end -- 761
	) -- 761
	viewW = View.size.width -- 814
	viewH = View.size.height -- 815
	applySize() -- 816
	local reg = _G.package.loaded -- 819
	reg["watch.input"] = input -- 820
	reg["watch.touch"] = input:getTouchRouter() -- 821
	reg["watch.gamepad"] = input:getGamepadRouter() -- 822
	reg["watch.fe"] = { -- 823
		setScreen = function(sc) -- 824
			if fe == nil then -- 824
				return -- 826
			end -- 826
			clock:reset() -- 828
			fe.screen = sc -- 829
			if sc == "splash" then -- 829
				fe.menus:resetSplash() -- 831
			elseif sc == "chapters" then -- 831
				fe.menus:setArchiveState(profile) -- 833
				fe.menus:openChapters() -- 834
			elseif sc == "epilogue" then -- 834
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 836
			elseif sc == "history" then -- 836
				fe.menus:openHistory(false) -- 841
			else -- 841
				fe.menus:resetInput() -- 843
			end -- 843
			if sc == "play" then -- 843
				ensurePlay() -- 846
			end -- 846
		end, -- 824
		jumpRoom = function(keyOrIdx) -- 849
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 850
			if idx >= 0 and idx < #ROOMS then -- 850
				enterPlayRoom(idx, "debug") -- 852
			end -- 852
		end, -- 849
		getPlay = function() return play end, -- 855
		getFrontend = function() return fe end, -- 856
		startStory = function(seed) -- 858
			enterPlayRoom( -- 859
				officialStartIndex(), -- 859
				"official", -- 859
				true, -- 859
				seed -- 859
			) -- 859
			return play -- 860
		end, -- 858
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 863
			enterPlayRoom( -- 864
				idx, -- 864
				"chapter", -- 864
				false, -- 864
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 864
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 865
				gatePreset -- 865
			) -- 865
			return play -- 866
		end, -- 863
		startTutorial = function() return startTutorialStage() end, -- 869
		getStoryRun = function() return storyRun end, -- 870
		getProfilePending = function() return profilePending() end, -- 871
		flushProfileNow = function() return flushProfile() end, -- 872
		getProfile = function() return profile end, -- 874
		getProfileStatus = function() return profileStatus end, -- 875
		getProfileDetail = function() return profileDetail end, -- 876
		useTestSave = function(name) -- 877
			setSaveFile(name) -- 878
			setSessionFile(name == "" and "" or name .. ".session") -- 879
			clearProfilePending() -- 880
			local loaded = loadSave() -- 881
			profile = loaded.state -- 882
			profileStatus = loaded.status -- 883
			profileDetail = loaded.detail -- 884
			if fe ~= nil then -- 884
				fe.menus:setArchiveState(profile) -- 885
			end -- 885
			if fe ~= nil then -- 885
				fe.menus:refreshSaveSlots() -- 886
			end -- 886
		end, -- 877
		useTestSession = function(name) -- 888
			setSessionFile(name) -- 889
			if fe ~= nil then -- 889
				fe.menus:refreshSaveSlots() -- 890
			end -- 890
		end, -- 888
		getSessionFile = getSessionFile, -- 892
		hasSessionSave = hasSessionSave, -- 893
		saveSessionNow = function() return saveCurrentSession() end, -- 894
		clearSessionNow = function() -- 895
			local ok = clearSession() -- 896
			if fe ~= nil then -- 896
				fe.menus:refreshSaveSlots() -- 897
			end -- 897
			return ok -- 898
		end, -- 895
		continueStory = function() return continueOfficialStory() end, -- 900
		listSaveSlots = function() return listSaveSlots() end, -- 901
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 902
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 903
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 904
		canSaveSession = function() return canSaveSession() end, -- 905
		saveNow = function() return saveSave(profile) end, -- 906
		getSaveFile = getSaveFile, -- 907
		isRelease = function() return isReleaseBuild() end, -- 908
		getReleaseVersion = function() -- 909
			local ____opt_61 = getReleaseConfig() -- 909
			return ____opt_61 and ____opt_61.version or "dev" -- 909
		end, -- 909
		toggleFullscreen = function() return toggleFullscreen() end, -- 910
		quitGame = function() return quitGame() end, -- 911
		handleBackButton = function() return handleBackButton() end, -- 912
		getViewport = function() return stageVp end, -- 913
		getTargetId = function() return getActiveTarget().id end, -- 914
		getTouchController = function() return input and input:getTouchControls() end, -- 915
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 916
		getGamepad = function() return input and input:getGamepadRouter() end, -- 917
		setGamepadSim = function(state) -- 918
			if input ~= nil then -- 918
				input:setGamepadSim(state) -- 919
			end -- 919
		end, -- 918
		injectTouch = function(phase, id, x, y, fromMouse) -- 921
			if input ~= nil then -- 921
				input:injectTouch( -- 922
					phase, -- 922
					id, -- 922
					x, -- 922
					y, -- 922
					fromMouse -- 922
				) -- 922
			end -- 922
		end, -- 921
		injectMouseEvent = function(phase, x, y, button) -- 924
			if input ~= nil then -- 924
				input:injectMouseEvent(phase, x, y, button) -- 925
			end -- 925
		end, -- 924
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 927
		setInputMode = function(m) -- 928
			if input ~= nil then -- 928
				input:setInputMode(m) -- 929
			end -- 929
		end, -- 928
		setModePref = function(pref) -- 931
			if input ~= nil then -- 931
				input:setModePref(pref) -- 932
			end -- 932
		end, -- 931
		applyViewportForTest = function(w, h) -- 934
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 934
				testViewportOverride = {w = w, h = h} -- 936
				viewW = w -- 937
				viewH = h -- 938
			else -- 938
				testViewportOverride = nil -- 940
				viewW = View.size.width -- 941
				viewH = View.size.height -- 942
			end -- 942
			applySize() -- 944
			return stageVp -- 945
		end, -- 934
		getToast = function() return fe and fe:getToastText() or "" end -- 947
	} -- 947
	if startScreen == "play" then -- 947
		ensurePlay() -- 951
	end -- 951
	parent:schedule(function(frameDt) -- 954
		tick(frameDt) -- 955
		return false -- 956
	end) -- 954
end -- 627
return ____exports -- 627
