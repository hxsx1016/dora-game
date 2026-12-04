-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown, lastSafeSig, safeProbeTimer -- 66
local ____Dora = require("Dora") -- 1
local App = ____Dora.App -- 1
local Cache = ____Dora.Cache -- 1
local Size = ____Dora.Size -- 1
local Vec2 = ____Dora.Vec2 -- 1
local View = ____Dora.View -- 1
local ____target = require("Script.watch.target") -- 2
local getActiveTarget = ____target.getActiveTarget -- 2
local ____rooms = require("Script.watch.rooms") -- 3
local CULVERT = ____rooms.CULVERT -- 3
local CULVERT_WALLS = ____rooms.CULVERT_WALLS -- 3
local ROOMS = ____rooms.ROOMS -- 3
local TOWER_DESK = ____rooms.TOWER_DESK -- 3
local roomIndexByKey = ____rooms.roomIndexByKey -- 3
local ____input = require("Script.watch.input") -- 4
local Input = ____input.Input -- 4
local ____depth = require("Script.watch.depth") -- 5
local ACTOR_DEPTH_HALF = ____depth.ACTOR_DEPTH_HALF -- 5
local overlapsDepth = ____depth.overlapsDepth -- 5
local ____play = require("Script.watch.play") -- 6
local Play = ____play.Play -- 6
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
	if root == nil or viewW <= 0 or viewH <= 0 then -- 79
		return -- 80
	end -- 80
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 82
	local sig = safeSigOf(probe.safe) -- 83
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 84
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
	if not isDesktopNative() then -- 104
		return -- 105
	end -- 105
	local wantIdle = not windowFocused -- 108
	if lastAppliedIdle == wantIdle then -- 109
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
	if audioUnlocked or fe == nil then -- 121
		return -- 122
	end -- 122
	audioUnlocked = true -- 124
	fe.audio:unlockAndResyncAfterGesture() -- 125
end -- 125
function toggleFullscreen() -- 128
	if not canToggleFullscreen() then -- 129
		return false -- 130
	end -- 130
	do -- 130
		local function ____catch() -- 130
			return true, false -- 141
		end -- 141
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 141
			local next = not App.fullScreen -- 133
			App.fullScreen = next -- 134
			if input ~= nil then -- 135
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
	if slot == "auto" then -- 146
		return "自动存档" -- 146
	end -- 146
	if slot == 1 then -- 147
		return "档案一" -- 147
	end -- 147
	if slot == 2 then -- 148
		return "档案二" -- 148
	end -- 148
	return "档案三" -- 149
end -- 149
function quitGame(saveBeforeQuit) -- 152
	if saveBeforeQuit == nil then -- 152
		saveBeforeQuit = true -- 152
	end -- 152
	flushProfile() -- 153
	if saveBeforeQuit then -- 154
		saveCurrentSession() -- 154
	end -- 154
	if input ~= nil and isDesktopNative() then -- 155
		do -- 155
			pcall(function() -- 155
				input.settings.fullscreen = App.fullScreen -- 157
				if not App.fullScreen then -- 158
					local ws = App.winSize -- 159
					if ws.width >= 640 and ws.height >= 360 then -- 160
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 161
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 162
					end -- 162
				end -- 162
				saveControlSettings(input.settings) -- 165
			end) -- 165
		end -- 165
	end -- 165
	if input ~= nil then -- 170
		input:clearTransient(false) -- 170
	end -- 170
	if fe ~= nil then -- 171
		fe.audio:stopRoomTransient() -- 172
	end -- 172
	if not canQuitApp() then -- 174
		current = 0 -- 176
		play = nil -- 177
		clock:reset() -- 178
		if fe ~= nil then -- 179
			fe.audio:stopRoomTransient() -- 180
			fe.screen = "title" -- 181
			fe.menus:resetInput() -- 182
		end -- 182
		return -- 184
	end -- 184
	App:shutdown() -- 186
end -- 186
function canSaveSession() -- 303
	if fe == nil or play == nil or storyRun == nil then -- 304
		return false -- 305
	end -- 305
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 307
	if fe.screen ~= "play" and not pausedChapters then -- 308
		return false -- 309
	end -- 309
	if storyRun.source ~= "official" or play.run.finished then -- 311
		return false -- 312
	end -- 312
	if play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 314
		return false -- 315
	end -- 315
	return true -- 317
end -- 317
function clearSessionForRestart(profileSaved) -- 321
	if profileSaved == nil then -- 321
		profileSaved = flushProfile() -- 321
	end -- 321
	if not profileSaved then -- 322
		if fe ~= nil then -- 323
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 323
		end -- 323
		return false -- 324
	end -- 324
	if not clearSession() then -- 326
		if fe ~= nil then -- 327
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 327
		end -- 327
		return false -- 328
	end -- 328
	if fe ~= nil then -- 330
		fe.menus:refreshSaveSlots() -- 330
	end -- 330
	return true -- 331
end -- 331
function exportSessionWithMeta() -- 334
	if play == nil then -- 335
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
		if p.run.taken[k] == true then -- 348
			takenCount = takenCount + 1 -- 348
		end -- 348
	end -- 348
	local segCount = 0 -- 350
	for k in pairs(p.run.story.segments) do -- 351
		if p.run.story.segments[k] == true then -- 352
			segCount = segCount + 1 -- 352
		end -- 352
	end -- 352
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 354
end -- 354
function saveCurrentSession() -- 367
	if not canSaveSession() or play == nil then -- 368
		return false -- 369
	end -- 369
	local snap = exportSessionWithMeta() -- 371
	if snap == nil then -- 372
		return false -- 373
	end -- 373
	local ok = saveSession(snap) -- 375
	play.sessionDirty = not ok -- 376
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 377
	if ok then -- 378
		autosaveTimer = 0 -- 379
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 380
		lastAutosaveSig = sessionMilestoneSignature(play) -- 381
	end -- 381
	if fe ~= nil then -- 383
		fe.menus:refreshSaveSlots() -- 383
	end -- 383
	return ok -- 384
end -- 384
function saveToManualSlot(slot) -- 387
	if not canSaveSession() or play == nil then -- 388
		if fe ~= nil then -- 389
			fe:showToast("当前段落无法手动存档", 2) -- 389
		end -- 389
		return false -- 390
	end -- 390
	local snap = exportSessionWithMeta() -- 392
	if snap == nil then -- 393
		return false -- 394
	end -- 394
	local ok = saveSlot(slot, snap) -- 396
	if fe ~= nil then -- 397
		fe.menus:refreshSaveSlots() -- 397
	end -- 397
	if ok then -- 398
		if fe ~= nil then -- 399
			fe:showToast( -- 399
				"已保存至" .. slotDisplayName(slot), -- 399
				2 -- 399
			) -- 399
		end -- 399
	else -- 399
		if fe ~= nil then -- 401
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 401
		end -- 401
	end -- 401
	return ok -- 403
end -- 403
function deleteSaveSlotById(slot) -- 406
	local ok = deleteSlot(slot) -- 407
	if fe ~= nil then -- 408
		fe.menus:refreshSaveSlots() -- 408
	end -- 408
	if fe ~= nil then -- 409
		fe:showToast( -- 409
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 409
			2 -- 409
		) -- 409
	end -- 409
	return ok -- 410
end -- 410
function continueOfficialStory() -- 413
	return loadOfficialSlot("auto") -- 414
end -- 414
function loadOfficialSlot(slot) -- 417
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 418
		play:confirmEscortRestart() -- 420
		applyRoomTransition(play) -- 421
		if fe ~= nil then -- 422
			fe.screen = "play" -- 422
		end -- 422
		return play -- 423
	end -- 423
	local res = loadSlot(slot) -- 425
	if res.status ~= "ok" or res.state == nil then -- 426
		if fe ~= nil then -- 427
			fe.menus:refreshSaveSlots() -- 427
		end -- 427
		return nil -- 428
	end -- 428
	local s = res.state -- 430
	local idx = roomIndexByKey(s.roomKey) -- 431
	if idx < 0 then -- 432
		return nil -- 433
	end -- 433
	autosaveRetryAt = 0 -- 435
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 436
	autosaveTimer = 0 -- 437
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 438
	lastAutosaveSig = "" -- 439
	storyRun = createRun(s.seed, "official", profile) -- 440
	storyRun.checkpoint = s.checkpoint -- 441
	storyRun.story.route = s.route -- 442
	storyRun.story.hp = s.hp -- 443
	storyRun.story.maxHp = s.maxHp -- 444
	storyRun.story.hpAtGate = s.hpAtGate -- 445
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 446
	storyRun.story.settled = s.settled -- 447
	storyRun.story.phase = s.phase -- 448
	storyRun.story.countTick = s.countTick -- 449
	storyRun.story.phaseTick = s.phaseTick -- 450
	storyRun.story.handTicks = s.handTicks -- 451
	storyRun.story.handDone = s.handDone -- 452
	storyRun.story.lineSaid = s.lineSaid -- 453
	storyRun.story.tied = s.tied -- 454
	storyRun.story.carry = s.carry -- 455
	storyRun.story.escortDone = s.escortDone -- 456
	storyRun.story.craftedWeapon = s.craftedWeapon -- 457
	storyRun.story.equippedWeapon = s.equippedWeapon -- 458
	storyRun.inventory.wood = s.wood -- 459
	storyRun.inventory.bell = s.bell -- 460
	storyRun.inventory.scrap = s.scrap -- 461
	storyRun.inventory.wedge = s.wedge -- 462
	storyRun.inventory.ammo = s.ammo -- 463
	storyRun.inventory.shield = s.shield -- 464
	storyRun.inventory.pass = s.pass -- 465
	storyRun.inventory.quickbelt = s.quickbelt -- 466
	local k = 0 -- 467
	do -- 467
		k = 0 -- 468
		while k < #s.taken do -- 468
			storyRun.taken[s.taken[k + 1]] = true -- 469
			k = k + 1 -- 468
		end -- 468
	end -- 468
	do -- 468
		k = 0 -- 471
		while k < #s.segments do -- 471
			storyRun.story.segments[s.segments[k + 1]] = true -- 472
			k = k + 1 -- 471
		end -- 471
	end -- 471
	if s.campaignRoute ~= nil then -- 474
		storyRun.route = s.campaignRoute -- 475
	end -- 475
	if s.joined ~= nil then -- 477
		storyRun.joined = s.joined -- 478
	end -- 478
	if s.c1Latch ~= nil then -- 480
		storyRun.c1Latch = s.c1Latch -- 481
	end -- 481
	if s.c2Latch ~= nil then -- 483
		storyRun.c2Latch = s.c2Latch -- 484
	end -- 484
	if s.props ~= nil then -- 486
		do -- 486
			k = 0 -- 487
			while k < #s.props do -- 487
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 488
				local pid = parts[1] -- 489
				if pid ~= nil and pid ~= "" then -- 490
					local ____storyRun_props_40 = storyRun.props -- 491
					local ____temp_36 -- 492
					if parts[2] == nil then -- 492
						____temp_36 = true -- 492
					else -- 492
						____temp_36 = parts[2] == "1" -- 492
					end -- 492
					local ____temp_38 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 493
					local ____temp_39 = parts[4] == "1" -- 494
					local ____temp_37 -- 495
					if parts[5] == "1" then -- 495
						____temp_37 = true -- 495
					else -- 495
						____temp_37 = nil -- 495
					end -- 495
					____storyRun_props_40[pid] = {broken = ____temp_36, hp = ____temp_38, wedge = ____temp_39, revealed = ____temp_37} -- 491
				end -- 491
				k = k + 1 -- 487
			end -- 487
		end -- 487
	end -- 487
	local stTalents = createStoryTalents(s.seed) -- 500
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 501
		stTalents.randomState = s.talentSeed -- 502
	end -- 502
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 504
		stTalents.attempt = s.escortAttempt -- 505
	end -- 505
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 507
		stTalents.variant = s.escortVariant -- 508
	end -- 508
	stTalents.deferred = s.talentDeferred == true -- 510
	stTalents.room = s.talentRoom or "" -- 511
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 512
		do -- 512
			k = 0 -- 513
			while k < #s.talentRanks do -- 513
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 514
				local ____temp_41 -- 515
				if parts[1] ~= nil then -- 515
					____temp_41 = normalizeLegacyTalent(parts[1]) -- 515
				else -- 515
					____temp_41 = nil -- 515
				end -- 515
				local norm = ____temp_41 -- 515
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 516
				if norm ~= nil and rk > 0 then -- 517
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 518
				end -- 518
				k = k + 1 -- 513
			end -- 513
		end -- 513
	else -- 513
		stTalents.ranks.vitality = s.talentVitality or 0 -- 523
		stTalents.ranks.focus = s.talentReload or 0 -- 524
		stTalents.ranks.guard = s.talentGuard or 0 -- 525
		stTalents.ranks.salvage = s.talentCraft or 0 -- 526
	end -- 526
	if s.talentOffers ~= nil then -- 528
		do -- 528
			k = 0 -- 529
			while k < #s.talentOffers do -- 529
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 530
				if norm ~= nil then -- 531
					local ____stTalents_offers_42 = stTalents.offers -- 532
					____stTalents_offers_42[#____stTalents_offers_42 + 1] = norm -- 532
				end -- 532
				k = k + 1 -- 529
			end -- 529
		end -- 529
	end -- 529
	storyRun.story.talents = stTalents -- 536
	current = idx -- 537
	clock:reset() -- 538
	if fe ~= nil then -- 539
		fe.screen = "play" -- 540
	end -- 540
	play = nil -- 542
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 543
	local cur = play -- 544
	if cur ~= nil then -- 545
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 546
			cur.cartAxle = s.cartAxle -- 547
			cur.cartDocked = s.cartDocked -- 548
		end -- 548
		if s.playerX ~= nil and s.playerX >= 0 then -- 550
			cur.player.x = math.max( -- 551
				cur.room.minX + 16, -- 551
				math.min(cur.room.maxX - 16, s.playerX) -- 551
			) -- 551
			cur.player.y = math.max(0, s.playerY or 0) -- 552
			if cur.room.key == "tower" and cur.player.y < TOWER_DESK.h then -- 554
				local deskLeft = cur.ox + TOWER_DESK.x -- 555
				local half = cur.player.w / 2 -- 556
				if cur.player.x + half > deskLeft and cur.player.x - half < deskLeft + TOWER_DESK.w then -- 557
					cur.player.x = deskLeft - half -- 558
				end -- 558
			end -- 558
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 561
				cur.player.depth = math.max( -- 562
					cur.room.depth.min, -- 562
					math.min(cur.room.depth.max, s.playerDepth) -- 562
				) -- 562
			end -- 562
			if cur.room.key == "village" then -- 564
				local p = cur.player -- 566
				for ____, wall in ipairs(CULVERT_WALLS) do -- 567
					local left = cur.ox + wall.x -- 568
					if p.x + p.w / 2 > left and p.x - p.w / 2 < left + wall.w and p.y < wall.y + wall.h and p.y + p.h > wall.y and overlapsDepth(p.depth, wall.depth, ACTOR_DEPTH_HALF) then -- 569
						p.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 572
						break -- 573
					end -- 573
				end -- 573
			end -- 573
		end -- 573
		if cur.room.key == "gate" then -- 578
			cur:restoreGateSession(s) -- 579
		end -- 579
		if cur.room.key == "village" then -- 581
			if s.hasBottle == true then -- 582
				cur.hasBottle = true -- 582
			end -- 582
			if s.villagePassed == true then -- 583
				cur.passed = true -- 583
			end -- 583
		end -- 583
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 586
			cur.phase = "prologue-wake" -- 592
		end -- 592
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 595
			cur.carryOn = true -- 596
			storyRun.story.carry = true -- 597
		end -- 597
	end -- 597
	return play -- 600
end -- 600
function flushProfile() -- 915
	local cur = play -- 916
	if cur ~= nil and cur.archiveDirty then -- 917
		cur.archiveDirty = false -- 918
		markProfilePending(profile) -- 919
	end -- 919
	local ok = flushSaveProfile() -- 921
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 922
	if not ok and cur ~= nil then -- 923
		cur.archiveDirty = true -- 924
	end -- 924
	if fe ~= nil then -- 926
		fe.menus:setArchiveState(profile) -- 926
	end -- 926
	return ok -- 927
end -- 927
function flushProfileOnFrame() -- 930
	if profilePending() and appClock < profileRetryAt then -- 931
		return false -- 931
	end -- 931
	return flushProfile() -- 932
end -- 932
function clearFinishedAutosave(p) -- 935
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 936
		return -- 937
	end -- 937
	if hasSessionSave() then -- 938
		if not clearSession() then -- 939
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 940
			return -- 941
		end -- 941
		if fe ~= nil then -- 943
			fe.menus:refreshSaveSlots() -- 943
		end -- 943
	end -- 943
	finishedAutosaveRetryAt = nil -- 945
end -- 945
function officialStartIndex() -- 949
	local mp = profile.museumPhase -- 950
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 951
	return inMuseum and math.max( -- 952
		0, -- 952
		roomIndexByKey("museum") -- 952
	) or 0 -- 952
end -- 952
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 955
	if roomKey == "gate" then -- 963
		if gatePreset == "injured" then -- 964
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 965
		end -- 965
		return -- 967
	end -- 967
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 969
		targetRun.story.route = "child" -- 971
		targetRun.story.settled = true -- 972
		targetRun.story.countTick = 1440 -- 973
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 974
		targetRun.story.route = "soldier" -- 976
		targetRun.story.settled = true -- 977
		targetRun.joined = true -- 978
		targetRun.story.handDone = true -- 979
		targetRun.story.tied = true -- 980
		local ____targetRun_story_85 = targetRun.story -- 981
		targetRun.story.maxHpAtGate = 3 -- 981
		____targetRun_story_85.hpAtGate = 3 -- 981
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 982
			targetRun.story.carry = true -- 983
		end -- 983
		if roomKey == "escort4" or roomKey == "escort5" then -- 985
			targetRun.inventory.wood = 2 -- 986
			targetRun.inventory.bell = 1 -- 987
		end -- 987
		if roomKey == "escort3" then -- 989
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 990
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 991
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 992
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 993
		end -- 993
	end -- 993
end -- 955
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset) -- 998
	if source == nil then -- 1000
		source = "debug" -- 1000
	end -- 1000
	if fresh == nil then -- 1001
		fresh = false -- 1001
	end -- 1001
	current = idx -- 1006
	clock:reset() -- 1007
	if fe ~= nil then -- 1008
		fe.screen = "play" -- 1009
	end -- 1009
	play = nil -- 1011
	if fresh or source == "chapter" or storyRun == nil then -- 1013
		storyRun = createRun( -- 1014
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1014
			source, -- 1014
			profile -- 1014
		) -- 1014
		if fresh or source == "official" then -- 1015
			autosaveRetryAt = 0 -- 1016
			autosaveCooldown = 0 -- 1017
			runPlaySeconds = 0 -- 1018
			autosaveTimer = 0 -- 1019
			lastAutosaveSig = "" -- 1020
		end -- 1020
		if source == "chapter" then -- 1022
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1023
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1024
		end -- 1024
	else -- 1024
		storyRun.source = source -- 1027
	end -- 1027
	ensurePlay() -- 1029
	local firstPlay = play -- 1031
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 1032
		firstPlay.phase = "prologue-wake" -- 1034
	end -- 1034
	flushProfile() -- 1036
end -- 1036
function applySize() -- 1039
	if root == nil then -- 1040
		return -- 1041
	end -- 1041
	root.size = Size(viewW, viewH) -- 1043
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1044
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1045
	lastSafeSig = safeSigOf(stageVp.safe) -- 1046
	if input ~= nil then -- 1047
		input:setStageViewport(stageVp) -- 1048
	end -- 1048
	if fe ~= nil then -- 1050
		fe:setStagePlacement(stageVp) -- 1051
	end -- 1051
end -- 1051
function syncFrameAdapters(frameDt) -- 1055
	if input == nil then -- 1056
		return -- 1057
	end -- 1057
	local target = input.target -- 1059
	if not target.supportsTouch and not target.supportsGamepad then -- 1060
		return -- 1061
	end -- 1061
	local p = play -- 1063
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1064
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1065
		p, -- 1067
		stageVp.stageW, -- 1067
		stageVp.stageH, -- 1067
		input:isTouchMode() -- 1067
	) or ({}) -- 1068
	local isFs = false -- 1070
	if target:canToggleFullscreen() then -- 1071
		do -- 1071
			local function ____catch() -- 1071
				isFs = false -- 1075
			end -- 1075
			local ____try = pcall(function() -- 1075
				isFs = App.fullScreen -- 1073
			end) -- 1073
			if not ____try then -- 1073
				____catch() -- 1073
			end -- 1073
		end -- 1073
	end -- 1073
	local ____input_119 = input -- 1078
	local ____input_syncFrame_120 = input.syncFrame -- 1078
	local ____stageVp_111 = stageVp -- 1079
	local ____temp_112 = fe ~= nil and fe.screen or "title" -- 1081
	local ____storyRun_113 = storyRun -- 1083
	local ____isPlayMode_90 -- 1084
	if isPlayMode then -- 1084
		____isPlayMode_90 = fe and fe.cam -- 1084
	else -- 1084
		____isPlayMode_90 = nil -- 1084
	end -- 1084
	local ____input_114 = input -- 1085
	local ____temp_91 -- 1086
	if fe ~= nil then -- 1086
		____temp_91 = fe.contract:isAssistHintsEnabled() -- 1086
	else -- 1086
		____temp_91 = true -- 1086
	end -- 1086
	local ____temp_92 -- 1087
	if fe ~= nil then -- 1087
		____temp_92 = fe.audio:isAllMuted() -- 1087
	else -- 1087
		____temp_92 = false -- 1087
	end -- 1087
	local ____isFs_115 = isFs -- 1088
	local ____storyTalentBoxes_116 = storyTalentBoxes -- 1089
	local ____temp_93 -- 1090
	if p and fe then -- 1090
		____temp_93 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1090
	else -- 1090
		____temp_93 = nil -- 1090
	end -- 1090
	local ____temp_117 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1091
	local ____temp_118 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1092
	local ____p_reloadOpen_102 -- 1093
	if p and p.reloadOpen then -- 1093
		____p_reloadOpen_102 = fe and fe:getReloadWheelLayout() -- 1093
	else -- 1093
		____p_reloadOpen_102 = nil -- 1093
	end -- 1093
	local ____p_craftBench_active_107 -- 1094
	if p and p.craftBench.active then -- 1094
		____p_craftBench_active_107 = fe and fe:getCraftBenchSelectedIndex() -- 1094
	else -- 1094
		____p_craftBench_active_107 = nil -- 1094
	end -- 1094
	local ____temp_110 = fe and fe.roguelikeUi:isLedgerOpen() -- 1095
	if ____temp_110 == nil then -- 1095
		____temp_110 = false -- 1095
	end -- 1095
	____input_syncFrame_120(____input_119, { -- 1078
		viewport = ____stageVp_111, -- 1079
		mode = 1, -- 1080
		screen = ____temp_112, -- 1081
		play = p, -- 1082
		run = ____storyRun_113, -- 1083
		cam = ____isPlayMode_90, -- 1084
		input = ____input_114, -- 1085
		assistHintsEnabled = ____temp_91, -- 1086
		isMuted = ____temp_92, -- 1087
		isFullscreen = ____isFs_115, -- 1088
		storyTalentBoxes = ____storyTalentBoxes_116, -- 1089
		escortDeathBoxes = ____temp_93, -- 1090
		ledgerBox = ____temp_117, -- 1091
		talentToggleBox = ____temp_118, -- 1092
		reloadWheelLayout = ____p_reloadOpen_102, -- 1093
		craftSelectedIdx = ____p_craftBench_active_107, -- 1094
		ledgerOpen = ____temp_110, -- 1095
		dt = frameDt -- 1096
	}) -- 1096
end -- 1096
function renderTouchOverlay() -- 1100
	if input ~= nil then -- 1101
		input:renderOverlay() -- 1101
	end -- 1101
end -- 1101
function tick(frameDt) -- 1104
	appClock = appClock + math.min( -- 1105
		0.05, -- 1105
		math.max(0, frameDt) -- 1105
	) -- 1105
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1106
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1107
	if w ~= viewW or h ~= viewH then -- 1108
		viewW = w -- 1109
		viewH = h -- 1110
		applySize() -- 1111
	elseif isMobilePlatform() then -- 1112
		safeProbeTimer = safeProbeTimer + math.min( -- 1114
			0.1, -- 1114
			math.max(0, frameDt) -- 1114
		) -- 1114
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1115
			safeProbeTimer = 0 -- 1116
			refreshViewportIfSafeChanged() -- 1117
		end -- 1117
	end -- 1117
	if input == nil then -- 1120
		return -- 1121
	end -- 1121
	local prevInputMode = input.inputMode -- 1123
	syncFrameAdapters(frameDt) -- 1124
	input:update(frameDt) -- 1125
	if input.inputMode ~= prevInputMode then -- 1126
		syncFrameAdapters(0) -- 1128
	end -- 1128
	if input.userInteracted then -- 1131
		onFirstUserGesture() -- 1132
	end -- 1132
	if pendingWinSizeSaveTimer > 0 then -- 1134
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1135
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1136
			do -- 1136
				pcall(function() -- 1136
					if not App.fullScreen then -- 1138
						local ws = App.winSize -- 1139
						if ws.width >= 640 and ws.height >= 360 then -- 1140
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1141
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1142
							saveControlSettings(input.settings) -- 1143
						end -- 1143
					end -- 1143
				end) -- 1143
			end -- 1143
		end -- 1143
	end -- 1143
	if input.muteTogglePressed and fe ~= nil then -- 1151
		input.muteTogglePressed = false -- 1152
		local muted = fe.audio:toggleAllMuted() -- 1153
		input.settings.muted = muted -- 1154
		saveControlSettings(input.settings) -- 1155
	end -- 1155
	if input.fullscreenTogglePressed then -- 1157
		input.fullscreenTogglePressed = false -- 1158
		toggleFullscreen() -- 1159
	end -- 1159
	syncPowerMode() -- 1161
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1162
		startupNoticeShown = true -- 1163
		local rel = getReleaseConfig() -- 1164
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1165
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1166
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1167
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1168
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1169
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1170
		end -- 1170
	end -- 1170
	if input.artifactTogglePressed then -- 1173
		input.artifactTogglePressed = false -- 1174
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1175
			play:toggleArtifactWeapon() -- 1177
		end -- 1177
	end -- 1177
	if input.bottleCanceled and play ~= nil then -- 1180
		input.bottleCanceled = false -- 1181
		play:cancelBottleAim(input) -- 1182
	end -- 1182
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1185
		if fe:canPickStoryTalent(play) then -- 1188
			play:chooseTalent(input.pickRoom - 1) -- 1189
		end -- 1189
	end -- 1189
	input.pickRoom = 0 -- 1192
	tickFrontend(frameDt) -- 1193
	renderTouchOverlay() -- 1194
end -- 1194
function registerPlay() -- 1198
	local reg = _G.package.loaded -- 1199
	reg["watch.play"] = play -- 1200
	reg["watch.room"] = ROOMS[current + 1].key -- 1201
end -- 1201
function ensurePlay(resume) -- 1205
	if storyRun == nil then -- 1208
		storyRun = createRun(20261124, "debug", profile) -- 1209
	end -- 1209
	finishedAutosaveRetryAt = 0 -- 1211
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1212
	registerPlay() -- 1213
	clock:reset() -- 1214
	if fe ~= nil then -- 1215
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1216
	end -- 1216
end -- 1216
function applyRoomTransition(p) -- 1221
	if p.wantRoom == "" then -- 1222
		return false -- 1223
	end -- 1223
	local key = p.wantRoom -- 1225
	p.wantRoom = "" -- 1226
	local idx = roomIndexByKey(key) -- 1227
	if idx < 0 then -- 1228
		return false -- 1229
	end -- 1229
	local profileSaved = flushProfile() -- 1234
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1235
		p.restartStory = false -- 1236
		if fe ~= nil then -- 1237
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1238
			fe.screen = "epilogue" -- 1239
		end -- 1239
		if input ~= nil then -- 1241
			input:clearTransient(true) -- 1241
		end -- 1241
		return true -- 1242
	end -- 1242
	local leaving = p:drainEvents() -- 1244
	if p.restartStory then -- 1245
		local nextSource = storyRun and storyRun.source or "debug" -- 1246
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1247
		storyRun = createRun(nextSeed, nextSource, profile) -- 1248
	end -- 1248
	current = idx -- 1250
	trimUnusedCache() -- 1251
	ensurePlay() -- 1252
	local fresh = play -- 1253
	if fresh ~= nil then -- 1254
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1255
			fresh.phase = "prologue-wake" -- 1256
		end -- 1256
		fresh:adoptEvents(leaving) -- 1258
	end -- 1258
	if not p.restartStory then -- 1260
		saveCurrentSession() -- 1261
	end -- 1261
	clock:reset() -- 1263
	return true -- 1264
end -- 1264
function tickFrontend(frameDt) -- 1267
	if fe == nil or input == nil then -- 1268
		return -- 1269
	end -- 1269
	if fe.screen ~= "play" then -- 1273
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1274
		local ____profilePending_result_133 -- 1275
		if profilePending() then -- 1275
			____profilePending_result_133 = flushProfileOnFrame() -- 1275
		else -- 1275
			____profilePending_result_133 = retryCleanup -- 1275
		end -- 1275
		local resumeCleanup = ____profilePending_result_133 -- 1275
		if resumeCleanup and play ~= nil then -- 1276
			clearFinishedAutosave(play) -- 1277
		end -- 1277
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1279
		input:consumeEdges() -- 1280
		if act.type == "splashDone" then -- 1281
			fe.menus:resetInput() -- 1282
			fe.screen = "title" -- 1283
		elseif act.type == "continue" then -- 1284
			if continueOfficialStory() == nil then -- 1285
				fe:showToast("读取存档失败", 2.2) -- 1286
			end -- 1286
		elseif act.type == "start" or act.type == "replayStory" then -- 1288
			if clearSessionForRestart() then -- 1289
				enterPlayRoom( -- 1289
					officialStartIndex(), -- 1289
					"official", -- 1289
					true -- 1289
				) -- 1289
			end -- 1289
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1290
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1291
				fe.menus:confirmUnsavedExit(act) -- 1292
			else -- 1292
				enterPlayRoom( -- 1294
					act.roomIndex, -- 1294
					"chapter", -- 1294
					false, -- 1294
					nil, -- 1294
					act.route, -- 1294
					act.gatePreset -- 1294
				) -- 1294
			end -- 1294
		elseif act.type == "openChapters" then -- 1296
			fe.menus:setArchiveState(profile) -- 1297
			fe.menus:refreshSaveSlots() -- 1298
			fe.menus:openChapters() -- 1299
			fe.screen = "chapters" -- 1300
		elseif act.type == "openControls" then -- 1301
			fe.menus:resetInput() -- 1302
			fe.screen = "controls" -- 1303
		elseif act.type == "openSaves" then -- 1304
			fe.menus:openSaves(false) -- 1305
			fe.screen = "saves" -- 1306
		elseif act.type == "openSettings" then -- 1307
			fe.menus:openSettings() -- 1308
			fe.screen = "settings" -- 1309
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1310
			if loadOfficialSlot(act.slot) ~= nil then -- 1311
				fe:showToast( -- 1312
					"已读取" .. slotDisplayName(act.slot), -- 1312
					2 -- 1312
				) -- 1312
			else -- 1312
				fe:showToast("读取存档失败", 2.2) -- 1314
			end -- 1314
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1316
			deleteSaveSlotById(act.slot) -- 1317
		elseif act.type == "openHistory" then -- 1318
			fe.menus:openHistory(true) -- 1319
			fe.screen = "history" -- 1320
		elseif act.type == "backEpilogue" then -- 1321
			fe.menus:resetInput() -- 1322
			fe.screen = "epilogue" -- 1323
		elseif act.type == "backTitle" then -- 1324
			fe.menus:resetInput() -- 1325
			fe.screen = "title" -- 1326
		elseif act.type == "backPause" then -- 1327
			fe.menus:resetInput() -- 1328
			fe.screen = "play" -- 1329
		elseif act.type == "quit" then -- 1330
			quitGame() -- 1331
		end -- 1331
		return -- 1333
	end -- 1333
	if play == nil then -- 1337
		ensurePlay() -- 1338
	end -- 1338
	if play == nil then -- 1340
		return -- 1341
	end -- 1341
	local p = play -- 1343
	p.aimX = input.mx -- 1345
	p.aimY = input.my -- 1346
	local zoneTap = input.touchZoneTap -- 1348
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1349
		input.touchZoneTap = "" -- 1349
	end -- 1349
	if not p.paused and zoneTap ~= "" then -- 1352
		if zoneTap == "tactical:use" then -- 1353
			p:useTacticalItem() -- 1354
			input.fire.pressed = false -- 1355
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1356
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1357
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1358
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1359
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1360
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1361
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1362
			fe.roguelikeUi:closeLedger() -- 1363
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1364
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1365
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1366
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1367
			fe:confirmCraftBenchFromTouch(p) -- 1368
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1369
			local cIdx = __TS__ParseInt( -- 1370
				string.sub(zoneTap, 12), -- 1370
				10 -- 1370
			) -- 1370
			if cIdx >= 0 then -- 1371
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1372
			end -- 1372
		end -- 1372
	end -- 1372
	if not p.paused and p.escortFailed then -- 1378
		local deathAction = "" -- 1379
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1380
			deathAction = "retry" -- 1381
		elseif zoneTap == "escort:title" then -- 1382
			deathAction = "title" -- 1383
		else -- 1383
			if input.navLeft or input.navPrevTab then -- 1385
				fe.roguelikeUi.deathSelected = 0 -- 1386
			elseif input.navRight or input.navNextTab then -- 1387
				fe.roguelikeUi.deathSelected = 1 -- 1388
			end -- 1388
			if input.pause.pressed or input.navBack then -- 1390
				deathAction = "title" -- 1391
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1392
				deathAction = "retry" -- 1393
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1394
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1395
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1396
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1398
			end -- 1398
		end -- 1398
		if deathAction == "retry" then -- 1401
			input:consumeEdges() -- 1402
			p:confirmEscortRestart() -- 1403
			applyRoomTransition(p) -- 1404
			return -- 1405
		end -- 1405
		if deathAction == "title" then -- 1407
			input:consumeEdges() -- 1408
			fe.audio:stopRoomTransient() -- 1409
			fe.menus:resetInput() -- 1410
			fe.screen = "title" -- 1411
			input:clearTransient(true) -- 1412
			return -- 1413
		end -- 1413
		input.pause.pressed = false -- 1415
		input.retry.pressed = false -- 1416
		input.fire.pressed = false -- 1417
	end -- 1417
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1420
		clock:reset() -- 1421
		fe:renderPlay( -- 1422
			frameDt, -- 1422
			p, -- 1422
			input, -- 1422
			stageVp.stageW, -- 1422
			stageVp.stageH -- 1422
		) -- 1422
		input:consumeEdges() -- 1423
		return -- 1424
	end -- 1424
	local offers = p:getStoryTalentOffers() -- 1427
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1428
		if fe.hud.talentSelected >= #offers then -- 1429
			fe.hud.talentSelected = 0 -- 1430
		end -- 1430
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1432
			local idx = __TS__ParseInt( -- 1433
				string.sub(zoneTap, 8), -- 1433
				10 -- 1433
			) -- 1433
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1434
				fe.hud.talentSelected = idx -- 1435
				input.fire.pressed = false -- 1436
			end -- 1436
		else -- 1436
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1439
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1442
			if totalDelta ~= 0 then -- 1443
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1444
				input.talentDelta = 0 -- 1445
			end -- 1445
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1447
				p:chooseTalent(fe.hud.talentSelected) -- 1448
				input.talentConfirm = false -- 1449
				input.fire.pressed = false -- 1450
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1451
				input.fire.pressed = false -- 1453
			end -- 1453
		end -- 1453
	end -- 1453
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1459
		if input.navConfirm then -- 1460
			input.interact.pressed = true -- 1461
		end -- 1461
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1463
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1464
			local profileSaved = flushProfile() -- 1465
			if profileSaved then -- 1466
				clearFinishedAutosave(p) -- 1466
			end -- 1466
			fe.audio:stopRoomTransient() -- 1467
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1468
			fe.screen = "epilogue" -- 1472
			input:clearTransient(true) -- 1473
			input:consumeEdges() -- 1474
			return -- 1475
		end -- 1475
	end -- 1475
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1479
		p:closeCraftBench() -- 1480
		input:consumeEdges() -- 1481
		return -- 1482
	end -- 1482
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1484
		input.pause.pressed = true -- 1485
		input.fire.pressed = false -- 1486
		input.fire.held = false -- 1487
		input.uiPressed = false -- 1488
	end -- 1488
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1490
		p.paused = true -- 1491
		p:cancelBottleAim(input) -- 1492
		saveCurrentSession() -- 1493
		fe.menus:openPause() -- 1494
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1495
		input:clearTransient(true) -- 1496
		input:consumeEdges() -- 1497
	end -- 1497
	if p.paused then -- 1500
		clock:reset() -- 1502
		local pauseAct = fe:renderPlay( -- 1503
			frameDt, -- 1503
			p, -- 1503
			input, -- 1503
			stageVp.stageW, -- 1503
			stageVp.stageH -- 1503
		) -- 1503
		input:consumeEdges() -- 1504
		if pauseAct.type == "resume" then -- 1505
			p.paused = false -- 1506
		elseif pauseAct.type == "retry" then -- 1507
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1508
				p:restartEscortRun() -- 1509
				applyRoomTransition(p) -- 1510
			else -- 1510
				ensurePlay({checkpoint = p.checkpoint}) -- 1512
			end -- 1512
		elseif pauseAct.type == "openChapters" then -- 1514
			fe.audio:stopRoomTransient() -- 1515
			fe.audio:setPaused(false) -- 1516
			fe.menus:setArchiveState(profile) -- 1517
			fe.menus:refreshSaveSlots() -- 1518
			fe.menus:openChapters(current, p.storyRoute) -- 1519
			fe.screen = "chapters" -- 1520
		elseif pauseAct.type == "toggleFullscreen" then -- 1521
			toggleFullscreen() -- 1522
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1523
			saveToManualSlot(pauseAct.slot) -- 1524
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1525
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1526
				fe:showToast( -- 1527
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1527
					2 -- 1527
				) -- 1527
			else -- 1527
				fe:showToast("读取存档失败", 2.2) -- 1529
			end -- 1529
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1531
			deleteSaveSlotById(pauseAct.slot) -- 1532
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1533
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1534
				fe.menus:confirmUnsavedExit(pauseAct) -- 1535
			elseif pauseAct.type == "quit" then -- 1536
				quitGame(false) -- 1537
			else -- 1537
				fe.menus:refreshSaveSlots() -- 1539
				fe.audio:stopRoomTransient() -- 1540
				trimUnusedCache() -- 1541
				fe.menus:resetInput() -- 1542
				fe.screen = "title" -- 1543
			end -- 1543
		end -- 1543
		return -- 1546
	end -- 1546
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1549
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1550
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1552
		input:consumeEdges() -- 1553
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1554
			p:restartEscortRun() -- 1556
			applyRoomTransition(p) -- 1557
		else -- 1557
			ensurePlay({checkpoint = p.checkpoint}) -- 1560
		end -- 1560
		return -- 1562
	end -- 1562
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1565
	if worldPromptClick == "tap" then -- 1566
		input.interact.pressed = true -- 1567
		input.interact.held = true -- 1568
		input.frameInteractPressed = true -- 1569
		input.fire.pressed = false -- 1570
		input.fire.held = false -- 1571
	elseif worldPromptClick == "hold" then -- 1572
		if input.uiPressed or input.fire.pressed then -- 1573
			input.interact.pressed = true -- 1574
			input.frameInteractPressed = true -- 1575
		end -- 1575
		input.interact.held = true -- 1577
		input.fire.pressed = false -- 1578
		input.fire.held = false -- 1579
	end -- 1579
	local steps = clock:advance(frameDt) -- 1582
	local i = 0 -- 1583
	do -- 1583
		i = 0 -- 1584
		while i < steps do -- 1584
			input:beginStep(i == 0) -- 1585
			p:update(STEP, input) -- 1586
			input:endStep() -- 1587
			if p.wantRoom ~= "" then -- 1588
				break -- 1589
			end -- 1589
			i = i + 1 -- 1584
		end -- 1584
	end -- 1584
	if applyRoomTransition(p) then -- 1594
		return -- 1595
	end -- 1595
	local profileSaved = flushProfileOnFrame() -- 1599
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1600
		runPlaySeconds = runPlaySeconds + math.min( -- 1601
			0.1, -- 1601
			math.max(0, frameDt) -- 1601
		) -- 1601
		autosaveTimer = autosaveTimer + math.min( -- 1602
			0.1, -- 1602
			math.max(0, frameDt) -- 1602
		) -- 1602
		if autosaveCooldown > 0 then -- 1603
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1604
		end -- 1604
	end -- 1604
	if p.run.finished then -- 1607
		if profileSaved then -- 1608
			clearFinishedAutosave(p) -- 1608
		end -- 1608
	elseif p.sessionDirty then -- 1609
		if appClock >= autosaveRetryAt then -- 1610
			saveCurrentSession() -- 1610
		end -- 1610
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1611
		local sig = sessionMilestoneSignature(p) -- 1612
		if lastAutosaveSig == "" then -- 1613
			lastAutosaveSig = sig -- 1614
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1615
			saveCurrentSession() -- 1616
		end -- 1616
	end -- 1616
	fe:renderPlay( -- 1619
		frameDt, -- 1619
		p, -- 1619
		input, -- 1619
		stageVp.stageW, -- 1619
		stageVp.stageH -- 1619
	) -- 1619
end -- 1619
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
	if fe == nil then -- 190
		return -- 191
	end -- 191
	if fe.screen == "splash" then -- 193
		fe.menus:resetSplash() -- 194
		fe.screen = "title" -- 195
		fe.menus:resetInput() -- 196
		return -- 197
	end -- 197
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 199
		fe.menus:triggerBack() -- 200
		return -- 201
	end -- 201
	if fe.screen == "title" then -- 203
		if not canQuitApp() then -- 204
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 205
			return -- 206
		end -- 206
		if appClock - lastBackPressClock <= 2 then -- 208
			quitGame() -- 209
		else -- 209
			lastBackPressClock = appClock -- 211
			fe:showToast("再按一次返回退出游戏", 2) -- 212
		end -- 212
		return -- 214
	end -- 214
	if fe.screen == "play" and play ~= nil then -- 216
		if play.escortFailed then -- 217
			fe.audio:stopRoomTransient() -- 218
			fe.menus:resetInput() -- 219
			fe.screen = "title" -- 220
			if input ~= nil then -- 221
				input:clearTransient(true) -- 221
			end -- 221
			return -- 222
		end -- 222
		if fe.roguelikeUi:isLedgerOpen() then -- 224
			fe.roguelikeUi:closeLedger() -- 225
			return -- 226
		end -- 226
		if play.paused then -- 228
			fe.menus:triggerBack() -- 229
			return -- 230
		end -- 230
		if play.craftBench.active then -- 232
			play:closeCraftBench() -- 233
			return -- 234
		end -- 234
		play.paused = true -- 236
		play:cancelBottleAim(input) -- 237
		saveCurrentSession() -- 238
		fe.menus:openPause() -- 239
		if input ~= nil then -- 240
			input:clearTransient(true) -- 240
		end -- 240
	end -- 240
end -- 189
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 249
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 251
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 252
		quitGame() -- 253
		return -- 254
	end -- 254
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 257
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 258
		fe.screen = "play" -- 259
	end -- 259
	if fe.screen == "splash" then -- 261
		fe.menus:resetSplash() -- 262
		fe.screen = "title" -- 263
		fe.menus:focusQuit("title") -- 264
		fe:showToast( -- 265
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 265
			2.6 -- 265
		) -- 265
		return -- 266
	end -- 266
	if fe.screen == "play" and play ~= nil then -- 268
		if fe.roguelikeUi:isLedgerOpen() then -- 269
			fe.roguelikeUi:closeLedger() -- 270
		end -- 270
		if not play.paused then -- 272
			if play.craftBench.active then -- 273
				play:closeCraftBench() -- 274
			end -- 274
			play.paused = true -- 276
			play:cancelBottleAim(input) -- 277
			local saved = saveCurrentSession() -- 278
			fe.menus:openPause() -- 279
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 280
			if input ~= nil then -- 281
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
	if fe.screen == "title" then -- 291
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
function ____exports.start(parent, _initialMode, startScreen) -- 603
	if _initialMode == nil then -- 603
		_initialMode = 1 -- 603
	end -- 603
	if startScreen == nil then -- 603
		startScreen = "title" -- 603
	end -- 603
	root = parent -- 604
	local loaded = loadSave() -- 608
	profile = loaded.state -- 609
	profileStatus = loaded.status -- 610
	profileDetail = loaded.detail -- 611
	fe = __TS__New(WatchFrontend, parent) -- 612
	fe.screen = startScreen -- 613
	if startScreen == "splash" then -- 614
		fe.menus:resetSplash() -- 615
	end -- 615
	fe.menus:setArchiveState(profile) -- 617
	fe.menus:refreshSaveSlots() -- 618
	fe:setVisible(true) -- 619
	input = __TS__New(Input) -- 621
	fe.audio:applyUserVolumes(input.settings) -- 622
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 623
	if input.settings.muted then -- 624
		fe.audio:setAllMuted(true) -- 625
	end -- 625
	fe.menus.onToggleFullscreen = function() -- 627
		toggleFullscreen() -- 628
	end -- 627
	fe.menus.onViewportSettingsChanged = function() -- 630
		applySize() -- 631
	end -- 630
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 634
		do -- 634
			pcall(function() -- 634
				if input.settings.fullscreen then -- 636
					if not App.fullScreen then -- 637
						App.fullScreen = true -- 638
					end -- 638
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 640
					local curSize = App.winSize -- 641
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 642
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 644
					end -- 644
				end -- 644
			end) -- 644
		end -- 644
	end -- 644
	windowFocused = true -- 651
	lastAppliedIdle = nil -- 652
	startupNoticeShown = false -- 653
	syncPowerMode() -- 654
	input:attach( -- 655
		parent, -- 655
		{ -- 655
			onFirstUserGesture = function() -- 656
				onFirstUserGesture() -- 657
			end, -- 656
			onToggleFullscreen = function() -- 659
				toggleFullscreen() -- 660
			end, -- 659
			onKeyDownEvent = function(____, key) -- 662
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 663
					if key == "1" or key == "2" or key == "3" then -- 664
						if input ~= nil then -- 665
							input:requestPickRoom(__TS__Number(key)) -- 665
						end -- 665
						return -- 666
					end -- 666
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 668
						play:toggleArtifactWeapon() -- 669
						return -- 670
					end -- 670
				end -- 670
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 673
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 674
					fe.menus:onKeyEvent(key) -- 675
				end -- 675
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 677
					if key == "E" then -- 678
						input.interact.pressed = true -- 679
					elseif key == "Space" then -- 680
						input.jump.pressed = true -- 681
					elseif key == "Escape" then -- 682
						input.pause.pressed = true -- 683
					end -- 683
				end -- 683
			end -- 662
		} -- 662
	) -- 662
	parent:gslot( -- 690
		"AppChange", -- 690
		function(settingName) -- 690
			if settingName == "Size" then -- 691
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 692
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 693
				if curW > 0 and curH > 0 then -- 694
					viewW = curW -- 695
					viewH = curH -- 696
					applySize() -- 697
				end -- 697
				if input ~= nil and isDesktopNative() then -- 699
					pendingWinSizeSaveTimer = 0.45 -- 700
				end -- 700
				return -- 702
			end -- 702
			if input == nil or not isDesktopNative() then -- 704
				return -- 705
			end -- 705
			if settingName == "FullScreen" then -- 707
				do -- 707
					pcall(function() -- 707
						input.settings.fullscreen = App.fullScreen -- 709
						saveControlSettings(input.settings) -- 710
					end) -- 710
				end -- 710
			end -- 710
		end -- 690
	) -- 690
	parent:gslot( -- 718
		"AppEvent", -- 718
		function(eventType, payload) -- 718
			if eventType == "BackButton" then -- 719
				handleBackButton() -- 720
				return -- 721
			end -- 721
			if eventType == "LowMemory" then -- 723
				trimUnusedCache() -- 724
				return -- 725
			end -- 725
			if eventType == "WindowClose" then -- 727
				handleWindowClose(type(payload) == "number" and payload or nil) -- 728
				return -- 729
			end -- 729
			if eventType == "Quit" or eventType == "Shutdown" then -- 731
				flushProfile() -- 732
				saveCurrentSession() -- 733
				if input ~= nil then -- 734
					input:clearTransient(false) -- 734
				end -- 734
				return -- 735
			end -- 735
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 737
				windowFocused = false -- 738
				flushProfile() -- 739
				saveCurrentSession() -- 740
				if input ~= nil then -- 741
					input:clearTransient(true) -- 741
				end -- 741
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 742
					play.paused = true -- 743
					play:cancelBottleAim(input) -- 744
					fe.menus:openPause() -- 745
				end -- 745
				if fe ~= nil then -- 747
					fe.audio:setPaused(true) -- 748
				end -- 748
				syncPowerMode() -- 750
				return -- 751
			end -- 751
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 753
				windowFocused = true -- 754
				if fe ~= nil then -- 755
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 756
					fe.audio:setPaused(paused) -- 757
				end -- 757
				syncPowerMode() -- 759
				if isMobilePlatform() then -- 760
					safeProbeTimer = 0 -- 761
					refreshViewportIfSafeChanged() -- 762
				end -- 762
			end -- 762
		end -- 718
	) -- 718
	viewW = View.size.width -- 767
	viewH = View.size.height -- 768
	applySize() -- 769
	local reg = _G.package.loaded -- 772
	reg["watch.input"] = input -- 773
	reg["watch.touch"] = input:getTouchRouter() -- 774
	reg["watch.gamepad"] = input:getGamepadRouter() -- 775
	reg["watch.fe"] = { -- 776
		setScreen = function(sc) -- 777
			if fe == nil then -- 778
				return -- 779
			end -- 779
			clock:reset() -- 781
			fe.screen = sc -- 782
			if sc == "splash" then -- 783
				fe.menus:resetSplash() -- 784
			elseif sc == "chapters" then -- 785
				fe.menus:setArchiveState(profile) -- 786
				fe.menus:openChapters() -- 787
			elseif sc == "epilogue" then -- 788
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 789
			elseif sc == "history" then -- 793
				fe.menus:openHistory(false) -- 794
			else -- 794
				fe.menus:resetInput() -- 796
			end -- 796
			if sc == "play" then -- 798
				ensurePlay() -- 799
			end -- 799
		end, -- 777
		jumpRoom = function(keyOrIdx) -- 802
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 803
			if idx >= 0 and idx < #ROOMS then -- 804
				enterPlayRoom(idx, "debug") -- 805
			end -- 805
		end, -- 802
		getPlay = function() return play end, -- 808
		getFrontend = function() return fe end, -- 809
		startStory = function(seed) -- 811
			enterPlayRoom( -- 812
				officialStartIndex(), -- 812
				"official", -- 812
				true, -- 812
				seed -- 812
			) -- 812
			return play -- 813
		end, -- 811
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 816
			enterPlayRoom( -- 817
				idx, -- 817
				"chapter", -- 817
				false, -- 817
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 817
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 818
				gatePreset -- 818
			) -- 818
			return play -- 819
		end, -- 816
		getStoryRun = function() return storyRun end, -- 821
		getProfilePending = function() return profilePending() end, -- 822
		flushProfileNow = function() return flushProfile() end, -- 823
		getProfile = function() return profile end, -- 825
		getProfileStatus = function() return profileStatus end, -- 826
		getProfileDetail = function() return profileDetail end, -- 827
		useTestSave = function(name) -- 828
			setSaveFile(name) -- 829
			setSessionFile(name == "" and "" or name .. ".session") -- 830
			clearProfilePending() -- 831
			local loaded = loadSave() -- 832
			profile = loaded.state -- 833
			profileStatus = loaded.status -- 834
			profileDetail = loaded.detail -- 835
			if fe ~= nil then -- 836
				fe.menus:setArchiveState(profile) -- 836
			end -- 836
			if fe ~= nil then -- 837
				fe.menus:refreshSaveSlots() -- 837
			end -- 837
		end, -- 828
		useTestSession = function(name) -- 839
			setSessionFile(name) -- 840
			if fe ~= nil then -- 841
				fe.menus:refreshSaveSlots() -- 841
			end -- 841
		end, -- 839
		getSessionFile = getSessionFile, -- 843
		hasSessionSave = hasSessionSave, -- 844
		saveSessionNow = function() return saveCurrentSession() end, -- 845
		clearSessionNow = function() -- 846
			local ok = clearSession() -- 847
			if fe ~= nil then -- 848
				fe.menus:refreshSaveSlots() -- 848
			end -- 848
			return ok -- 849
		end, -- 846
		continueStory = function() return continueOfficialStory() end, -- 851
		listSaveSlots = function() return listSaveSlots() end, -- 852
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 853
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 854
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 855
		canSaveSession = function() return canSaveSession() end, -- 856
		saveNow = function() return saveSave(profile) end, -- 857
		getSaveFile = getSaveFile, -- 858
		isRelease = function() return isReleaseBuild() end, -- 859
		getReleaseVersion = function() -- 860
			local ____opt_59 = getReleaseConfig() -- 860
			return ____opt_59 and ____opt_59.version or "dev" -- 860
		end, -- 860
		toggleFullscreen = function() return toggleFullscreen() end, -- 861
		quitGame = function() return quitGame() end, -- 862
		handleBackButton = function() return handleBackButton() end, -- 863
		getViewport = function() return stageVp end, -- 864
		getTargetId = function() return getActiveTarget().id end, -- 865
		getTouchController = function() return input and input:getTouchControls() end, -- 866
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 867
		getGamepad = function() return input and input:getGamepadRouter() end, -- 868
		setGamepadSim = function(state) -- 869
			if input ~= nil then -- 870
				input:setGamepadSim(state) -- 870
			end -- 870
		end, -- 869
		injectTouch = function(phase, id, x, y, fromMouse) -- 872
			if input ~= nil then -- 873
				input:injectTouch( -- 873
					phase, -- 873
					id, -- 873
					x, -- 873
					y, -- 873
					fromMouse -- 873
				) -- 873
			end -- 873
		end, -- 872
		injectMouseEvent = function(phase, x, y, button) -- 875
			if input ~= nil then -- 876
				input:injectMouseEvent(phase, x, y, button) -- 876
			end -- 876
		end, -- 875
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 878
		setInputMode = function(m) -- 879
			if input ~= nil then -- 880
				input:setInputMode(m) -- 880
			end -- 880
		end, -- 879
		setModePref = function(pref) -- 882
			if input ~= nil then -- 883
				input:setModePref(pref) -- 883
			end -- 883
		end, -- 882
		applyViewportForTest = function(w, h) -- 885
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 886
				testViewportOverride = {w = w, h = h} -- 887
				viewW = w -- 888
				viewH = h -- 889
			else -- 889
				testViewportOverride = nil -- 891
				viewW = View.size.width -- 892
				viewH = View.size.height -- 893
			end -- 893
			applySize() -- 895
			return stageVp -- 896
		end, -- 885
		getToast = function() return fe and fe:getToastText() or "" end -- 898
	} -- 898
	if startScreen == "play" then -- 901
		ensurePlay() -- 902
	end -- 902
	parent:schedule(function(frameDt) -- 905
		tick(frameDt) -- 906
		return false -- 907
	end) -- 905
end -- 603
return ____exports -- 603
