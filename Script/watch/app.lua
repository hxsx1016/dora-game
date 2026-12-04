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
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 553
				cur.player.depth = math.max( -- 554
					cur.room.depth.min, -- 554
					math.min(cur.room.depth.max, s.playerDepth) -- 554
				) -- 554
			end -- 554
			if cur.room.key == "tower" and cur.player.y < TOWER_DESK.h and overlapsDepth(cur.player.depth, TOWER_DESK.depth, ACTOR_DEPTH_HALF) then -- 557
				local deskLeft = cur.ox + TOWER_DESK.x -- 559
				local half = cur.player.w / 2 -- 560
				if cur.player.x + half > deskLeft and cur.player.x - half < deskLeft + TOWER_DESK.w then -- 561
					cur.player.x = deskLeft - half -- 562
				end -- 562
			end -- 562
			if cur.room.key == "village" then -- 565
				local p = cur.player -- 567
				for ____, wall in ipairs(CULVERT_WALLS) do -- 568
					local left = cur.ox + wall.x -- 569
					if p.x + p.w / 2 > left and p.x - p.w / 2 < left + wall.w and p.y < wall.y + wall.h and p.y + p.h > wall.y and overlapsDepth(p.depth, wall.depth, ACTOR_DEPTH_HALF) then -- 570
						p.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 573
						break -- 574
					end -- 574
				end -- 574
			end -- 574
		end -- 574
		if cur.room.key == "gate" then -- 579
			cur:restoreGateSession(s) -- 580
		end -- 580
		if cur.room.key == "village" then -- 582
			if s.hasBottle == true then -- 583
				cur.hasBottle = true -- 583
			end -- 583
			if s.villagePassed == true then -- 584
				cur.passed = true -- 584
			end -- 584
		end -- 584
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 587
			cur.phase = "prologue-wake" -- 593
		end -- 593
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 596
			cur.carryOn = true -- 597
			storyRun.story.carry = true -- 598
		end -- 598
	end -- 598
	return play -- 601
end -- 601
function flushProfile() -- 916
	local cur = play -- 917
	if cur ~= nil and cur.archiveDirty then -- 918
		cur.archiveDirty = false -- 919
		markProfilePending(profile) -- 920
	end -- 920
	local ok = flushSaveProfile() -- 922
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 923
	if not ok and cur ~= nil then -- 924
		cur.archiveDirty = true -- 925
	end -- 925
	if fe ~= nil then -- 927
		fe.menus:setArchiveState(profile) -- 927
	end -- 927
	return ok -- 928
end -- 928
function flushProfileOnFrame() -- 931
	if profilePending() and appClock < profileRetryAt then -- 932
		return false -- 932
	end -- 932
	return flushProfile() -- 933
end -- 933
function clearFinishedAutosave(p) -- 936
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 937
		return -- 938
	end -- 938
	if hasSessionSave() then -- 939
		if not clearSession() then -- 940
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 941
			return -- 942
		end -- 942
		if fe ~= nil then -- 944
			fe.menus:refreshSaveSlots() -- 944
		end -- 944
	end -- 944
	finishedAutosaveRetryAt = nil -- 946
end -- 946
function officialStartIndex() -- 950
	local mp = profile.museumPhase -- 951
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 952
	return inMuseum and math.max( -- 953
		0, -- 953
		roomIndexByKey("museum") -- 953
	) or 0 -- 953
end -- 953
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 956
	if roomKey == "gate" then -- 964
		if gatePreset == "injured" then -- 965
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 966
		end -- 966
		return -- 968
	end -- 968
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 970
		targetRun.story.route = "child" -- 972
		targetRun.story.settled = true -- 973
		targetRun.story.countTick = 1440 -- 974
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 975
		targetRun.story.route = "soldier" -- 977
		targetRun.story.settled = true -- 978
		targetRun.joined = true -- 979
		targetRun.story.handDone = true -- 980
		targetRun.story.tied = true -- 981
		local ____targetRun_story_85 = targetRun.story -- 982
		targetRun.story.maxHpAtGate = 3 -- 982
		____targetRun_story_85.hpAtGate = 3 -- 982
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 983
			targetRun.story.carry = true -- 984
		end -- 984
		if roomKey == "escort4" or roomKey == "escort5" then -- 986
			targetRun.inventory.wood = 2 -- 987
			targetRun.inventory.bell = 1 -- 988
		end -- 988
		if roomKey == "escort3" then -- 990
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 991
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 992
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 993
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 994
		end -- 994
	end -- 994
end -- 956
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset) -- 999
	if source == nil then -- 1001
		source = "debug" -- 1001
	end -- 1001
	if fresh == nil then -- 1002
		fresh = false -- 1002
	end -- 1002
	current = idx -- 1007
	clock:reset() -- 1008
	if fe ~= nil then -- 1009
		fe.screen = "play" -- 1010
	end -- 1010
	play = nil -- 1012
	if fresh or source == "chapter" or storyRun == nil then -- 1014
		storyRun = createRun( -- 1015
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1015
			source, -- 1015
			profile -- 1015
		) -- 1015
		if fresh or source == "official" then -- 1016
			autosaveRetryAt = 0 -- 1017
			autosaveCooldown = 0 -- 1018
			runPlaySeconds = 0 -- 1019
			autosaveTimer = 0 -- 1020
			lastAutosaveSig = "" -- 1021
		end -- 1021
		if source == "chapter" then -- 1023
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1024
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1025
		end -- 1025
	else -- 1025
		storyRun.source = source -- 1028
	end -- 1028
	ensurePlay() -- 1030
	local firstPlay = play -- 1032
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 1033
		firstPlay.phase = "prologue-wake" -- 1035
	end -- 1035
	flushProfile() -- 1037
end -- 1037
function applySize() -- 1040
	if root == nil then -- 1041
		return -- 1042
	end -- 1042
	root.size = Size(viewW, viewH) -- 1044
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1045
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1046
	lastSafeSig = safeSigOf(stageVp.safe) -- 1047
	if input ~= nil then -- 1048
		input:setStageViewport(stageVp) -- 1049
	end -- 1049
	if fe ~= nil then -- 1051
		fe:setStagePlacement(stageVp) -- 1052
	end -- 1052
end -- 1052
function syncFrameAdapters(frameDt) -- 1056
	if input == nil then -- 1057
		return -- 1058
	end -- 1058
	local target = input.target -- 1060
	if not target.supportsTouch and not target.supportsGamepad then -- 1061
		return -- 1062
	end -- 1062
	local p = play -- 1064
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1065
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1066
		p, -- 1068
		stageVp.stageW, -- 1068
		stageVp.stageH, -- 1068
		input:isTouchMode() -- 1068
	) or ({}) -- 1069
	local isFs = false -- 1071
	if target:canToggleFullscreen() then -- 1072
		do -- 1072
			local function ____catch() -- 1072
				isFs = false -- 1076
			end -- 1076
			local ____try = pcall(function() -- 1076
				isFs = App.fullScreen -- 1074
			end) -- 1074
			if not ____try then -- 1074
				____catch() -- 1074
			end -- 1074
		end -- 1074
	end -- 1074
	local ____input_119 = input -- 1079
	local ____input_syncFrame_120 = input.syncFrame -- 1079
	local ____stageVp_111 = stageVp -- 1080
	local ____temp_112 = fe ~= nil and fe.screen or "title" -- 1082
	local ____storyRun_113 = storyRun -- 1084
	local ____isPlayMode_90 -- 1085
	if isPlayMode then -- 1085
		____isPlayMode_90 = fe and fe.cam -- 1085
	else -- 1085
		____isPlayMode_90 = nil -- 1085
	end -- 1085
	local ____input_114 = input -- 1086
	local ____temp_91 -- 1087
	if fe ~= nil then -- 1087
		____temp_91 = fe.contract:isAssistHintsEnabled() -- 1087
	else -- 1087
		____temp_91 = true -- 1087
	end -- 1087
	local ____temp_92 -- 1088
	if fe ~= nil then -- 1088
		____temp_92 = fe.audio:isAllMuted() -- 1088
	else -- 1088
		____temp_92 = false -- 1088
	end -- 1088
	local ____isFs_115 = isFs -- 1089
	local ____storyTalentBoxes_116 = storyTalentBoxes -- 1090
	local ____temp_93 -- 1091
	if p and fe then -- 1091
		____temp_93 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1091
	else -- 1091
		____temp_93 = nil -- 1091
	end -- 1091
	local ____temp_117 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1092
	local ____temp_118 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1093
	local ____p_reloadOpen_102 -- 1094
	if p and p.reloadOpen then -- 1094
		____p_reloadOpen_102 = fe and fe:getReloadWheelLayout() -- 1094
	else -- 1094
		____p_reloadOpen_102 = nil -- 1094
	end -- 1094
	local ____p_craftBench_active_107 -- 1095
	if p and p.craftBench.active then -- 1095
		____p_craftBench_active_107 = fe and fe:getCraftBenchSelectedIndex() -- 1095
	else -- 1095
		____p_craftBench_active_107 = nil -- 1095
	end -- 1095
	local ____temp_110 = fe and fe.roguelikeUi:isLedgerOpen() -- 1096
	if ____temp_110 == nil then -- 1096
		____temp_110 = false -- 1096
	end -- 1096
	____input_syncFrame_120(____input_119, { -- 1079
		viewport = ____stageVp_111, -- 1080
		mode = 1, -- 1081
		screen = ____temp_112, -- 1082
		play = p, -- 1083
		run = ____storyRun_113, -- 1084
		cam = ____isPlayMode_90, -- 1085
		input = ____input_114, -- 1086
		assistHintsEnabled = ____temp_91, -- 1087
		isMuted = ____temp_92, -- 1088
		isFullscreen = ____isFs_115, -- 1089
		storyTalentBoxes = ____storyTalentBoxes_116, -- 1090
		escortDeathBoxes = ____temp_93, -- 1091
		ledgerBox = ____temp_117, -- 1092
		talentToggleBox = ____temp_118, -- 1093
		reloadWheelLayout = ____p_reloadOpen_102, -- 1094
		craftSelectedIdx = ____p_craftBench_active_107, -- 1095
		ledgerOpen = ____temp_110, -- 1096
		dt = frameDt -- 1097
	}) -- 1097
end -- 1097
function renderTouchOverlay() -- 1101
	if input ~= nil then -- 1102
		input:renderOverlay() -- 1102
	end -- 1102
end -- 1102
function tick(frameDt) -- 1105
	appClock = appClock + math.min( -- 1106
		0.05, -- 1106
		math.max(0, frameDt) -- 1106
	) -- 1106
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1107
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1108
	if w ~= viewW or h ~= viewH then -- 1109
		viewW = w -- 1110
		viewH = h -- 1111
		applySize() -- 1112
	elseif isMobilePlatform() then -- 1113
		safeProbeTimer = safeProbeTimer + math.min( -- 1115
			0.1, -- 1115
			math.max(0, frameDt) -- 1115
		) -- 1115
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1116
			safeProbeTimer = 0 -- 1117
			refreshViewportIfSafeChanged() -- 1118
		end -- 1118
	end -- 1118
	if input == nil then -- 1121
		return -- 1122
	end -- 1122
	local prevInputMode = input.inputMode -- 1124
	syncFrameAdapters(frameDt) -- 1125
	input:update(frameDt) -- 1126
	if input.inputMode ~= prevInputMode then -- 1127
		syncFrameAdapters(0) -- 1129
	end -- 1129
	if input.userInteracted then -- 1132
		onFirstUserGesture() -- 1133
	end -- 1133
	if pendingWinSizeSaveTimer > 0 then -- 1135
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1136
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1137
			do -- 1137
				pcall(function() -- 1137
					if not App.fullScreen then -- 1139
						local ws = App.winSize -- 1140
						if ws.width >= 640 and ws.height >= 360 then -- 1141
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1142
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1143
							saveControlSettings(input.settings) -- 1144
						end -- 1144
					end -- 1144
				end) -- 1144
			end -- 1144
		end -- 1144
	end -- 1144
	if input.muteTogglePressed and fe ~= nil then -- 1152
		input.muteTogglePressed = false -- 1153
		local muted = fe.audio:toggleAllMuted() -- 1154
		input.settings.muted = muted -- 1155
		saveControlSettings(input.settings) -- 1156
	end -- 1156
	if input.fullscreenTogglePressed then -- 1158
		input.fullscreenTogglePressed = false -- 1159
		toggleFullscreen() -- 1160
	end -- 1160
	syncPowerMode() -- 1162
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1163
		startupNoticeShown = true -- 1164
		local rel = getReleaseConfig() -- 1165
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1166
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1167
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1168
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1169
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1170
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1171
		end -- 1171
	end -- 1171
	if input.artifactTogglePressed then -- 1174
		input.artifactTogglePressed = false -- 1175
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1176
			play:toggleArtifactWeapon() -- 1178
		end -- 1178
	end -- 1178
	if input.bottleCanceled and play ~= nil then -- 1181
		input.bottleCanceled = false -- 1182
		play:cancelBottleAim(input) -- 1183
	end -- 1183
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1186
		if fe:canPickStoryTalent(play) then -- 1189
			play:chooseTalent(input.pickRoom - 1) -- 1190
		end -- 1190
	end -- 1190
	input.pickRoom = 0 -- 1193
	tickFrontend(frameDt) -- 1194
	renderTouchOverlay() -- 1195
end -- 1195
function registerPlay() -- 1199
	local reg = _G.package.loaded -- 1200
	reg["watch.play"] = play -- 1201
	reg["watch.room"] = ROOMS[current + 1].key -- 1202
end -- 1202
function ensurePlay(resume) -- 1206
	if storyRun == nil then -- 1209
		storyRun = createRun(20261124, "debug", profile) -- 1210
	end -- 1210
	finishedAutosaveRetryAt = 0 -- 1212
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1213
	registerPlay() -- 1214
	clock:reset() -- 1215
	if fe ~= nil then -- 1216
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1217
	end -- 1217
end -- 1217
function applyRoomTransition(p) -- 1222
	if p.wantRoom == "" then -- 1223
		return false -- 1224
	end -- 1224
	local key = p.wantRoom -- 1226
	p.wantRoom = "" -- 1227
	local idx = roomIndexByKey(key) -- 1228
	if idx < 0 then -- 1229
		return false -- 1230
	end -- 1230
	local profileSaved = flushProfile() -- 1235
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1236
		p.restartStory = false -- 1237
		if fe ~= nil then -- 1238
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1239
			fe.screen = "epilogue" -- 1240
		end -- 1240
		if input ~= nil then -- 1242
			input:clearTransient(true) -- 1242
		end -- 1242
		return true -- 1243
	end -- 1243
	local leaving = p:drainEvents() -- 1245
	if p.restartStory then -- 1246
		local nextSource = storyRun and storyRun.source or "debug" -- 1247
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1248
		storyRun = createRun(nextSeed, nextSource, profile) -- 1249
	end -- 1249
	current = idx -- 1251
	trimUnusedCache() -- 1252
	ensurePlay() -- 1253
	local fresh = play -- 1254
	if fresh ~= nil then -- 1255
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1256
			fresh.phase = "prologue-wake" -- 1257
		end -- 1257
		fresh:adoptEvents(leaving) -- 1259
	end -- 1259
	if not p.restartStory then -- 1261
		saveCurrentSession() -- 1262
	end -- 1262
	clock:reset() -- 1264
	return true -- 1265
end -- 1265
function tickFrontend(frameDt) -- 1268
	if fe == nil or input == nil then -- 1269
		return -- 1270
	end -- 1270
	if fe.screen ~= "play" then -- 1274
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1275
		local ____profilePending_result_133 -- 1276
		if profilePending() then -- 1276
			____profilePending_result_133 = flushProfileOnFrame() -- 1276
		else -- 1276
			____profilePending_result_133 = retryCleanup -- 1276
		end -- 1276
		local resumeCleanup = ____profilePending_result_133 -- 1276
		if resumeCleanup and play ~= nil then -- 1277
			clearFinishedAutosave(play) -- 1278
		end -- 1278
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1280
		input:consumeEdges() -- 1281
		if act.type == "splashDone" then -- 1282
			fe.menus:resetInput() -- 1283
			fe.screen = "title" -- 1284
		elseif act.type == "continue" then -- 1285
			if continueOfficialStory() == nil then -- 1286
				fe:showToast("读取存档失败", 2.2) -- 1287
			end -- 1287
		elseif act.type == "start" or act.type == "replayStory" then -- 1289
			if clearSessionForRestart() then -- 1290
				enterPlayRoom( -- 1290
					officialStartIndex(), -- 1290
					"official", -- 1290
					true -- 1290
				) -- 1290
			end -- 1290
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1291
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1292
				fe.menus:confirmUnsavedExit(act) -- 1293
			else -- 1293
				enterPlayRoom( -- 1295
					act.roomIndex, -- 1295
					"chapter", -- 1295
					false, -- 1295
					nil, -- 1295
					act.route, -- 1295
					act.gatePreset -- 1295
				) -- 1295
			end -- 1295
		elseif act.type == "openChapters" then -- 1297
			fe.menus:setArchiveState(profile) -- 1298
			fe.menus:refreshSaveSlots() -- 1299
			fe.menus:openChapters() -- 1300
			fe.screen = "chapters" -- 1301
		elseif act.type == "openControls" then -- 1302
			fe.menus:resetInput() -- 1303
			fe.screen = "controls" -- 1304
		elseif act.type == "openSaves" then -- 1305
			fe.menus:openSaves(false) -- 1306
			fe.screen = "saves" -- 1307
		elseif act.type == "openSettings" then -- 1308
			fe.menus:openSettings() -- 1309
			fe.screen = "settings" -- 1310
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1311
			if loadOfficialSlot(act.slot) ~= nil then -- 1312
				fe:showToast( -- 1313
					"已读取" .. slotDisplayName(act.slot), -- 1313
					2 -- 1313
				) -- 1313
			else -- 1313
				fe:showToast("读取存档失败", 2.2) -- 1315
			end -- 1315
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1317
			deleteSaveSlotById(act.slot) -- 1318
		elseif act.type == "openHistory" then -- 1319
			fe.menus:openHistory(true) -- 1320
			fe.screen = "history" -- 1321
		elseif act.type == "backEpilogue" then -- 1322
			fe.menus:resetInput() -- 1323
			fe.screen = "epilogue" -- 1324
		elseif act.type == "backTitle" then -- 1325
			fe.menus:resetInput() -- 1326
			fe.screen = "title" -- 1327
		elseif act.type == "backPause" then -- 1328
			fe.menus:resetInput() -- 1329
			fe.screen = "play" -- 1330
		elseif act.type == "quit" then -- 1331
			quitGame() -- 1332
		end -- 1332
		return -- 1334
	end -- 1334
	if play == nil then -- 1338
		ensurePlay() -- 1339
	end -- 1339
	if play == nil then -- 1341
		return -- 1342
	end -- 1342
	local p = play -- 1344
	p.aimX = input.mx -- 1346
	p.aimY = input.my -- 1347
	local zoneTap = input.touchZoneTap -- 1349
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1350
		input.touchZoneTap = "" -- 1350
	end -- 1350
	if not p.paused and zoneTap ~= "" then -- 1353
		if zoneTap == "tactical:use" then -- 1354
			p:useTacticalItem() -- 1355
			input.fire.pressed = false -- 1356
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1357
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1358
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1359
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1360
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1361
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1362
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1363
			fe.roguelikeUi:closeLedger() -- 1364
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1365
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1366
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1367
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1368
			fe:confirmCraftBenchFromTouch(p) -- 1369
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1370
			local cIdx = __TS__ParseInt( -- 1371
				string.sub(zoneTap, 12), -- 1371
				10 -- 1371
			) -- 1371
			if cIdx >= 0 then -- 1372
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1373
			end -- 1373
		end -- 1373
	end -- 1373
	if not p.paused and p.escortFailed then -- 1379
		local deathAction = "" -- 1380
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1381
			deathAction = "retry" -- 1382
		elseif zoneTap == "escort:title" then -- 1383
			deathAction = "title" -- 1384
		else -- 1384
			if input.navLeft or input.navPrevTab then -- 1386
				fe.roguelikeUi.deathSelected = 0 -- 1387
			elseif input.navRight or input.navNextTab then -- 1388
				fe.roguelikeUi.deathSelected = 1 -- 1389
			end -- 1389
			if input.pause.pressed or input.navBack then -- 1391
				deathAction = "title" -- 1392
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1393
				deathAction = "retry" -- 1394
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1395
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1396
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1397
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1399
			end -- 1399
		end -- 1399
		if deathAction == "retry" then -- 1402
			input:consumeEdges() -- 1403
			p:confirmEscortRestart() -- 1404
			applyRoomTransition(p) -- 1405
			return -- 1406
		end -- 1406
		if deathAction == "title" then -- 1408
			input:consumeEdges() -- 1409
			fe.audio:stopRoomTransient() -- 1410
			fe.menus:resetInput() -- 1411
			fe.screen = "title" -- 1412
			input:clearTransient(true) -- 1413
			return -- 1414
		end -- 1414
		input.pause.pressed = false -- 1416
		input.retry.pressed = false -- 1417
		input.fire.pressed = false -- 1418
	end -- 1418
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1421
		clock:reset() -- 1422
		fe:renderPlay( -- 1423
			frameDt, -- 1423
			p, -- 1423
			input, -- 1423
			stageVp.stageW, -- 1423
			stageVp.stageH -- 1423
		) -- 1423
		input:consumeEdges() -- 1424
		return -- 1425
	end -- 1425
	local offers = p:getStoryTalentOffers() -- 1428
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1429
		if fe.hud.talentSelected >= #offers then -- 1430
			fe.hud.talentSelected = 0 -- 1431
		end -- 1431
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1433
			local idx = __TS__ParseInt( -- 1434
				string.sub(zoneTap, 8), -- 1434
				10 -- 1434
			) -- 1434
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1435
				fe.hud.talentSelected = idx -- 1436
				input.fire.pressed = false -- 1437
			end -- 1437
		else -- 1437
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1440
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1443
			if totalDelta ~= 0 then -- 1444
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1445
				input.talentDelta = 0 -- 1446
			end -- 1446
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1448
				p:chooseTalent(fe.hud.talentSelected) -- 1449
				input.talentConfirm = false -- 1450
				input.fire.pressed = false -- 1451
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1452
				input.fire.pressed = false -- 1454
			end -- 1454
		end -- 1454
	end -- 1454
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1460
		if input.navConfirm then -- 1461
			input.interact.pressed = true -- 1462
		end -- 1462
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1464
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1465
			local profileSaved = flushProfile() -- 1466
			if profileSaved then -- 1467
				clearFinishedAutosave(p) -- 1467
			end -- 1467
			fe.audio:stopRoomTransient() -- 1468
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1469
			fe.screen = "epilogue" -- 1473
			input:clearTransient(true) -- 1474
			input:consumeEdges() -- 1475
			return -- 1476
		end -- 1476
	end -- 1476
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1480
		p:closeCraftBench() -- 1481
		input:consumeEdges() -- 1482
		return -- 1483
	end -- 1483
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1485
		input.pause.pressed = true -- 1486
		input.fire.pressed = false -- 1487
		input.fire.held = false -- 1488
		input.uiPressed = false -- 1489
	end -- 1489
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1491
		p.paused = true -- 1492
		p:cancelBottleAim(input) -- 1493
		saveCurrentSession() -- 1494
		fe.menus:openPause() -- 1495
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1496
		input:clearTransient(true) -- 1497
		input:consumeEdges() -- 1498
	end -- 1498
	if p.paused then -- 1501
		clock:reset() -- 1503
		local pauseAct = fe:renderPlay( -- 1504
			frameDt, -- 1504
			p, -- 1504
			input, -- 1504
			stageVp.stageW, -- 1504
			stageVp.stageH -- 1504
		) -- 1504
		input:consumeEdges() -- 1505
		if pauseAct.type == "resume" then -- 1506
			p.paused = false -- 1507
		elseif pauseAct.type == "retry" then -- 1508
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1509
				p:restartEscortRun() -- 1510
				applyRoomTransition(p) -- 1511
			else -- 1511
				ensurePlay({checkpoint = p.checkpoint}) -- 1513
			end -- 1513
		elseif pauseAct.type == "openChapters" then -- 1515
			fe.audio:stopRoomTransient() -- 1516
			fe.audio:setPaused(false) -- 1517
			fe.menus:setArchiveState(profile) -- 1518
			fe.menus:refreshSaveSlots() -- 1519
			fe.menus:openChapters(current, p.storyRoute) -- 1520
			fe.screen = "chapters" -- 1521
		elseif pauseAct.type == "toggleFullscreen" then -- 1522
			toggleFullscreen() -- 1523
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1524
			saveToManualSlot(pauseAct.slot) -- 1525
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1526
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1527
				fe:showToast( -- 1528
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1528
					2 -- 1528
				) -- 1528
			else -- 1528
				fe:showToast("读取存档失败", 2.2) -- 1530
			end -- 1530
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1532
			deleteSaveSlotById(pauseAct.slot) -- 1533
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1534
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1535
				fe.menus:confirmUnsavedExit(pauseAct) -- 1536
			elseif pauseAct.type == "quit" then -- 1537
				quitGame(false) -- 1538
			else -- 1538
				fe.menus:refreshSaveSlots() -- 1540
				fe.audio:stopRoomTransient() -- 1541
				trimUnusedCache() -- 1542
				fe.menus:resetInput() -- 1543
				fe.screen = "title" -- 1544
			end -- 1544
		end -- 1544
		return -- 1547
	end -- 1547
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1550
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1551
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1553
		input:consumeEdges() -- 1554
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1555
			p:restartEscortRun() -- 1557
			applyRoomTransition(p) -- 1558
		else -- 1558
			ensurePlay({checkpoint = p.checkpoint}) -- 1561
		end -- 1561
		return -- 1563
	end -- 1563
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1566
	if worldPromptClick == "tap" then -- 1567
		input.interact.pressed = true -- 1568
		input.interact.held = true -- 1569
		input.frameInteractPressed = true -- 1570
		input.fire.pressed = false -- 1571
		input.fire.held = false -- 1572
	elseif worldPromptClick == "hold" then -- 1573
		if input.uiPressed or input.fire.pressed then -- 1574
			input.interact.pressed = true -- 1575
			input.frameInteractPressed = true -- 1576
		end -- 1576
		input.interact.held = true -- 1578
		input.fire.pressed = false -- 1579
		input.fire.held = false -- 1580
	end -- 1580
	local steps = clock:advance(frameDt) -- 1583
	local i = 0 -- 1584
	do -- 1584
		i = 0 -- 1585
		while i < steps do -- 1585
			input:beginStep(i == 0) -- 1586
			p:update(STEP, input) -- 1587
			input:endStep() -- 1588
			if p.wantRoom ~= "" then -- 1589
				break -- 1590
			end -- 1590
			i = i + 1 -- 1585
		end -- 1585
	end -- 1585
	if applyRoomTransition(p) then -- 1595
		return -- 1596
	end -- 1596
	local profileSaved = flushProfileOnFrame() -- 1600
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1601
		runPlaySeconds = runPlaySeconds + math.min( -- 1602
			0.1, -- 1602
			math.max(0, frameDt) -- 1602
		) -- 1602
		autosaveTimer = autosaveTimer + math.min( -- 1603
			0.1, -- 1603
			math.max(0, frameDt) -- 1603
		) -- 1603
		if autosaveCooldown > 0 then -- 1604
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1605
		end -- 1605
	end -- 1605
	if p.run.finished then -- 1608
		if profileSaved then -- 1609
			clearFinishedAutosave(p) -- 1609
		end -- 1609
	elseif p.sessionDirty then -- 1610
		if appClock >= autosaveRetryAt then -- 1611
			saveCurrentSession() -- 1611
		end -- 1611
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1612
		local sig = sessionMilestoneSignature(p) -- 1613
		if lastAutosaveSig == "" then -- 1614
			lastAutosaveSig = sig -- 1615
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1616
			saveCurrentSession() -- 1617
		end -- 1617
	end -- 1617
	fe:renderPlay( -- 1620
		frameDt, -- 1620
		p, -- 1620
		input, -- 1620
		stageVp.stageW, -- 1620
		stageVp.stageH -- 1620
	) -- 1620
end -- 1620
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
function ____exports.start(parent, _initialMode, startScreen) -- 604
	if _initialMode == nil then -- 604
		_initialMode = 1 -- 604
	end -- 604
	if startScreen == nil then -- 604
		startScreen = "title" -- 604
	end -- 604
	root = parent -- 605
	local loaded = loadSave() -- 609
	profile = loaded.state -- 610
	profileStatus = loaded.status -- 611
	profileDetail = loaded.detail -- 612
	fe = __TS__New(WatchFrontend, parent) -- 613
	fe.screen = startScreen -- 614
	if startScreen == "splash" then -- 615
		fe.menus:resetSplash() -- 616
	end -- 616
	fe.menus:setArchiveState(profile) -- 618
	fe.menus:refreshSaveSlots() -- 619
	fe:setVisible(true) -- 620
	input = __TS__New(Input) -- 622
	fe.audio:applyUserVolumes(input.settings) -- 623
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 624
	if input.settings.muted then -- 625
		fe.audio:setAllMuted(true) -- 626
	end -- 626
	fe.menus.onToggleFullscreen = function() -- 628
		toggleFullscreen() -- 629
	end -- 628
	fe.menus.onViewportSettingsChanged = function() -- 631
		applySize() -- 632
	end -- 631
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 635
		do -- 635
			pcall(function() -- 635
				if input.settings.fullscreen then -- 637
					if not App.fullScreen then -- 638
						App.fullScreen = true -- 639
					end -- 639
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 641
					local curSize = App.winSize -- 642
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 643
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 645
					end -- 645
				end -- 645
			end) -- 645
		end -- 645
	end -- 645
	windowFocused = true -- 652
	lastAppliedIdle = nil -- 653
	startupNoticeShown = false -- 654
	syncPowerMode() -- 655
	input:attach( -- 656
		parent, -- 656
		{ -- 656
			onFirstUserGesture = function() -- 657
				onFirstUserGesture() -- 658
			end, -- 657
			onToggleFullscreen = function() -- 660
				toggleFullscreen() -- 661
			end, -- 660
			onKeyDownEvent = function(____, key) -- 663
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 664
					if key == "1" or key == "2" or key == "3" then -- 665
						if input ~= nil then -- 666
							input:requestPickRoom(__TS__Number(key)) -- 666
						end -- 666
						return -- 667
					end -- 667
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 669
						play:toggleArtifactWeapon() -- 670
						return -- 671
					end -- 671
				end -- 671
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 674
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 675
					fe.menus:onKeyEvent(key) -- 676
				end -- 676
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 678
					if key == "E" then -- 679
						input.interact.pressed = true -- 680
					elseif key == "Space" then -- 681
						input.jump.pressed = true -- 682
					elseif key == "Escape" then -- 683
						input.pause.pressed = true -- 684
					end -- 684
				end -- 684
			end -- 663
		} -- 663
	) -- 663
	parent:gslot( -- 691
		"AppChange", -- 691
		function(settingName) -- 691
			if settingName == "Size" then -- 692
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 693
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 694
				if curW > 0 and curH > 0 then -- 695
					viewW = curW -- 696
					viewH = curH -- 697
					applySize() -- 698
				end -- 698
				if input ~= nil and isDesktopNative() then -- 700
					pendingWinSizeSaveTimer = 0.45 -- 701
				end -- 701
				return -- 703
			end -- 703
			if input == nil or not isDesktopNative() then -- 705
				return -- 706
			end -- 706
			if settingName == "FullScreen" then -- 708
				do -- 708
					pcall(function() -- 708
						input.settings.fullscreen = App.fullScreen -- 710
						saveControlSettings(input.settings) -- 711
					end) -- 711
				end -- 711
			end -- 711
		end -- 691
	) -- 691
	parent:gslot( -- 719
		"AppEvent", -- 719
		function(eventType, payload) -- 719
			if eventType == "BackButton" then -- 720
				handleBackButton() -- 721
				return -- 722
			end -- 722
			if eventType == "LowMemory" then -- 724
				trimUnusedCache() -- 725
				return -- 726
			end -- 726
			if eventType == "WindowClose" then -- 728
				handleWindowClose(type(payload) == "number" and payload or nil) -- 729
				return -- 730
			end -- 730
			if eventType == "Quit" or eventType == "Shutdown" then -- 732
				flushProfile() -- 733
				saveCurrentSession() -- 734
				if input ~= nil then -- 735
					input:clearTransient(false) -- 735
				end -- 735
				return -- 736
			end -- 736
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 738
				windowFocused = false -- 739
				flushProfile() -- 740
				saveCurrentSession() -- 741
				if input ~= nil then -- 742
					input:clearTransient(true) -- 742
				end -- 742
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 743
					play.paused = true -- 744
					play:cancelBottleAim(input) -- 745
					fe.menus:openPause() -- 746
				end -- 746
				if fe ~= nil then -- 748
					fe.audio:setPaused(true) -- 749
				end -- 749
				syncPowerMode() -- 751
				return -- 752
			end -- 752
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 754
				windowFocused = true -- 755
				if fe ~= nil then -- 756
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 757
					fe.audio:setPaused(paused) -- 758
				end -- 758
				syncPowerMode() -- 760
				if isMobilePlatform() then -- 761
					safeProbeTimer = 0 -- 762
					refreshViewportIfSafeChanged() -- 763
				end -- 763
			end -- 763
		end -- 719
	) -- 719
	viewW = View.size.width -- 768
	viewH = View.size.height -- 769
	applySize() -- 770
	local reg = _G.package.loaded -- 773
	reg["watch.input"] = input -- 774
	reg["watch.touch"] = input:getTouchRouter() -- 775
	reg["watch.gamepad"] = input:getGamepadRouter() -- 776
	reg["watch.fe"] = { -- 777
		setScreen = function(sc) -- 778
			if fe == nil then -- 779
				return -- 780
			end -- 780
			clock:reset() -- 782
			fe.screen = sc -- 783
			if sc == "splash" then -- 784
				fe.menus:resetSplash() -- 785
			elseif sc == "chapters" then -- 786
				fe.menus:setArchiveState(profile) -- 787
				fe.menus:openChapters() -- 788
			elseif sc == "epilogue" then -- 789
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 790
			elseif sc == "history" then -- 794
				fe.menus:openHistory(false) -- 795
			else -- 795
				fe.menus:resetInput() -- 797
			end -- 797
			if sc == "play" then -- 799
				ensurePlay() -- 800
			end -- 800
		end, -- 778
		jumpRoom = function(keyOrIdx) -- 803
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 804
			if idx >= 0 and idx < #ROOMS then -- 805
				enterPlayRoom(idx, "debug") -- 806
			end -- 806
		end, -- 803
		getPlay = function() return play end, -- 809
		getFrontend = function() return fe end, -- 810
		startStory = function(seed) -- 812
			enterPlayRoom( -- 813
				officialStartIndex(), -- 813
				"official", -- 813
				true, -- 813
				seed -- 813
			) -- 813
			return play -- 814
		end, -- 812
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 817
			enterPlayRoom( -- 818
				idx, -- 818
				"chapter", -- 818
				false, -- 818
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 818
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 819
				gatePreset -- 819
			) -- 819
			return play -- 820
		end, -- 817
		getStoryRun = function() return storyRun end, -- 822
		getProfilePending = function() return profilePending() end, -- 823
		flushProfileNow = function() return flushProfile() end, -- 824
		getProfile = function() return profile end, -- 826
		getProfileStatus = function() return profileStatus end, -- 827
		getProfileDetail = function() return profileDetail end, -- 828
		useTestSave = function(name) -- 829
			setSaveFile(name) -- 830
			setSessionFile(name == "" and "" or name .. ".session") -- 831
			clearProfilePending() -- 832
			local loaded = loadSave() -- 833
			profile = loaded.state -- 834
			profileStatus = loaded.status -- 835
			profileDetail = loaded.detail -- 836
			if fe ~= nil then -- 837
				fe.menus:setArchiveState(profile) -- 837
			end -- 837
			if fe ~= nil then -- 838
				fe.menus:refreshSaveSlots() -- 838
			end -- 838
		end, -- 829
		useTestSession = function(name) -- 840
			setSessionFile(name) -- 841
			if fe ~= nil then -- 842
				fe.menus:refreshSaveSlots() -- 842
			end -- 842
		end, -- 840
		getSessionFile = getSessionFile, -- 844
		hasSessionSave = hasSessionSave, -- 845
		saveSessionNow = function() return saveCurrentSession() end, -- 846
		clearSessionNow = function() -- 847
			local ok = clearSession() -- 848
			if fe ~= nil then -- 849
				fe.menus:refreshSaveSlots() -- 849
			end -- 849
			return ok -- 850
		end, -- 847
		continueStory = function() return continueOfficialStory() end, -- 852
		listSaveSlots = function() return listSaveSlots() end, -- 853
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 854
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 855
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 856
		canSaveSession = function() return canSaveSession() end, -- 857
		saveNow = function() return saveSave(profile) end, -- 858
		getSaveFile = getSaveFile, -- 859
		isRelease = function() return isReleaseBuild() end, -- 860
		getReleaseVersion = function() -- 861
			local ____opt_59 = getReleaseConfig() -- 861
			return ____opt_59 and ____opt_59.version or "dev" -- 861
		end, -- 861
		toggleFullscreen = function() return toggleFullscreen() end, -- 862
		quitGame = function() return quitGame() end, -- 863
		handleBackButton = function() return handleBackButton() end, -- 864
		getViewport = function() return stageVp end, -- 865
		getTargetId = function() return getActiveTarget().id end, -- 866
		getTouchController = function() return input and input:getTouchControls() end, -- 867
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 868
		getGamepad = function() return input and input:getGamepadRouter() end, -- 869
		setGamepadSim = function(state) -- 870
			if input ~= nil then -- 871
				input:setGamepadSim(state) -- 871
			end -- 871
		end, -- 870
		injectTouch = function(phase, id, x, y, fromMouse) -- 873
			if input ~= nil then -- 874
				input:injectTouch( -- 874
					phase, -- 874
					id, -- 874
					x, -- 874
					y, -- 874
					fromMouse -- 874
				) -- 874
			end -- 874
		end, -- 873
		injectMouseEvent = function(phase, x, y, button) -- 876
			if input ~= nil then -- 877
				input:injectMouseEvent(phase, x, y, button) -- 877
			end -- 877
		end, -- 876
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 879
		setInputMode = function(m) -- 880
			if input ~= nil then -- 881
				input:setInputMode(m) -- 881
			end -- 881
		end, -- 880
		setModePref = function(pref) -- 883
			if input ~= nil then -- 884
				input:setModePref(pref) -- 884
			end -- 884
		end, -- 883
		applyViewportForTest = function(w, h) -- 886
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 887
				testViewportOverride = {w = w, h = h} -- 888
				viewW = w -- 889
				viewH = h -- 890
			else -- 890
				testViewportOverride = nil -- 892
				viewW = View.size.width -- 893
				viewH = View.size.height -- 894
			end -- 894
			applySize() -- 896
			return stageVp -- 897
		end, -- 886
		getToast = function() return fe and fe:getToastText() or "" end -- 899
	} -- 899
	if startScreen == "play" then -- 902
		ensurePlay() -- 903
	end -- 903
	parent:schedule(function(frameDt) -- 906
		tick(frameDt) -- 907
		return false -- 908
	end) -- 906
end -- 604
return ____exports -- 604
