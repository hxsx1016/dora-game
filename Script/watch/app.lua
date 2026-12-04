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
	local probe = computeStageViewport(viewW, viewH) -- 82
	local sig = safeSigOf(probe.safe) -- 83
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait then -- 84
		applySize() -- 85
	end -- 85
end -- 85
function randomRunSeed() -- 89
	return math.max( -- 90
		1, -- 90
		math.floor(math.abs(App.rand)) % 2147483646 -- 90
	) -- 90
end -- 90
function syncPowerMode() -- 97
	if not isDesktopNative() then -- 98
		return -- 99
	end -- 99
	local wantIdle = not windowFocused -- 102
	if lastAppliedIdle == wantIdle then -- 103
		return -- 104
	end -- 104
	lastAppliedIdle = wantIdle -- 106
	do -- 106
		pcall(function() -- 106
			App.idled = wantIdle -- 108
		end) -- 108
	end -- 108
end -- 108
function onFirstUserGesture() -- 114
	if audioUnlocked or fe == nil then -- 115
		return -- 116
	end -- 116
	audioUnlocked = true -- 118
	fe.audio:unlockAndResyncAfterGesture() -- 119
end -- 119
function toggleFullscreen() -- 122
	if not canToggleFullscreen() then -- 123
		return false -- 124
	end -- 124
	do -- 124
		local function ____catch() -- 124
			return true, false -- 135
		end -- 135
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 135
			local next = not App.fullScreen -- 127
			App.fullScreen = next -- 128
			if input ~= nil then -- 129
				input.settings.fullscreen = next -- 130
				saveControlSettings(input.settings) -- 131
			end -- 131
			return true, next -- 133
		end) -- 133
		if not ____try then -- 133
			____hasReturned, ____returnValue = ____catch() -- 133
		end -- 133
		if ____hasReturned then -- 133
			return ____returnValue -- 126
		end -- 126
	end -- 126
end -- 126
function slotDisplayName(slot) -- 139
	if slot == "auto" then -- 140
		return "自动存档" -- 140
	end -- 140
	if slot == 1 then -- 141
		return "档案一" -- 141
	end -- 141
	if slot == 2 then -- 142
		return "档案二" -- 142
	end -- 142
	return "档案三" -- 143
end -- 143
function quitGame(saveBeforeQuit) -- 146
	if saveBeforeQuit == nil then -- 146
		saveBeforeQuit = true -- 146
	end -- 146
	flushProfile() -- 147
	if saveBeforeQuit then -- 148
		saveCurrentSession() -- 148
	end -- 148
	if input ~= nil and isDesktopNative() then -- 149
		do -- 149
			pcall(function() -- 149
				input.settings.fullscreen = App.fullScreen -- 151
				if not App.fullScreen then -- 152
					local ws = App.winSize -- 153
					if ws.width >= 640 and ws.height >= 360 then -- 154
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 155
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 156
					end -- 156
				end -- 156
				saveControlSettings(input.settings) -- 159
			end) -- 159
		end -- 159
	end -- 159
	if input ~= nil then -- 164
		input:clearTransient(false) -- 164
	end -- 164
	if fe ~= nil then -- 165
		fe.audio:stopRoomTransient() -- 166
	end -- 166
	if not canQuitApp() then -- 168
		current = 0 -- 170
		play = nil -- 171
		clock:reset() -- 172
		if fe ~= nil then -- 173
			fe.audio:stopRoomTransient() -- 174
			fe.screen = "title" -- 175
			fe.menus:resetInput() -- 176
		end -- 176
		return -- 178
	end -- 178
	App:shutdown() -- 180
end -- 180
function canSaveSession() -- 297
	if fe == nil or play == nil or storyRun == nil then -- 298
		return false -- 299
	end -- 299
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 301
	if fe.screen ~= "play" and not pausedChapters then -- 302
		return false -- 303
	end -- 303
	if storyRun.source ~= "official" or play.run.finished then -- 305
		return false -- 306
	end -- 306
	if play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 308
		return false -- 309
	end -- 309
	return true -- 311
end -- 311
function clearSessionForRestart(profileSaved) -- 315
	if profileSaved == nil then -- 315
		profileSaved = flushProfile() -- 315
	end -- 315
	if not profileSaved then -- 316
		if fe ~= nil then -- 317
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 317
		end -- 317
		return false -- 318
	end -- 318
	if not clearSession() then -- 320
		if fe ~= nil then -- 321
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 321
		end -- 321
		return false -- 322
	end -- 322
	if fe ~= nil then -- 324
		fe.menus:refreshSaveSlots() -- 324
	end -- 324
	return true -- 325
end -- 325
function exportSessionWithMeta() -- 328
	if play == nil then -- 329
		return nil -- 330
	end -- 330
	local snap = play:exportSession() -- 332
	snap.savedAt = nowUnixSeconds() -- 333
	snap.playSeconds = math.max( -- 334
		0, -- 334
		math.floor(runPlaySeconds) -- 334
	) -- 334
	return snap -- 335
end -- 335
function sessionMilestoneSignature(p) -- 338
	local inv = p.run.inventory -- 339
	local takenCount = 0 -- 340
	for k in pairs(p.run.taken) do -- 341
		if p.run.taken[k] == true then -- 342
			takenCount = takenCount + 1 -- 342
		end -- 342
	end -- 342
	local segCount = 0 -- 344
	for k in pairs(p.run.story.segments) do -- 345
		if p.run.story.segments[k] == true then -- 346
			segCount = segCount + 1 -- 346
		end -- 346
	end -- 346
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 348
end -- 348
function saveCurrentSession() -- 361
	if not canSaveSession() or play == nil then -- 362
		return false -- 363
	end -- 363
	local snap = exportSessionWithMeta() -- 365
	if snap == nil then -- 366
		return false -- 367
	end -- 367
	local ok = saveSession(snap) -- 369
	play.sessionDirty = not ok -- 370
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 371
	if ok then -- 372
		autosaveTimer = 0 -- 373
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 374
		lastAutosaveSig = sessionMilestoneSignature(play) -- 375
	end -- 375
	if fe ~= nil then -- 377
		fe.menus:refreshSaveSlots() -- 377
	end -- 377
	return ok -- 378
end -- 378
function saveToManualSlot(slot) -- 381
	if not canSaveSession() or play == nil then -- 382
		if fe ~= nil then -- 383
			fe:showToast("当前段落无法手动存档", 2) -- 383
		end -- 383
		return false -- 384
	end -- 384
	local snap = exportSessionWithMeta() -- 386
	if snap == nil then -- 387
		return false -- 388
	end -- 388
	local ok = saveSlot(slot, snap) -- 390
	if fe ~= nil then -- 391
		fe.menus:refreshSaveSlots() -- 391
	end -- 391
	if ok then -- 392
		if fe ~= nil then -- 393
			fe:showToast( -- 393
				"已保存至" .. slotDisplayName(slot), -- 393
				2 -- 393
			) -- 393
		end -- 393
	else -- 393
		if fe ~= nil then -- 395
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 395
		end -- 395
	end -- 395
	return ok -- 397
end -- 397
function deleteSaveSlotById(slot) -- 400
	local ok = deleteSlot(slot) -- 401
	if fe ~= nil then -- 402
		fe.menus:refreshSaveSlots() -- 402
	end -- 402
	if fe ~= nil then -- 403
		fe:showToast( -- 403
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 403
			2 -- 403
		) -- 403
	end -- 403
	return ok -- 404
end -- 404
function continueOfficialStory() -- 407
	return loadOfficialSlot("auto") -- 408
end -- 408
function loadOfficialSlot(slot) -- 411
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 412
		play:confirmEscortRestart() -- 414
		applyRoomTransition(play) -- 415
		if fe ~= nil then -- 416
			fe.screen = "play" -- 416
		end -- 416
		return play -- 417
	end -- 417
	local res = loadSlot(slot) -- 419
	if res.status ~= "ok" or res.state == nil then -- 420
		if fe ~= nil then -- 421
			fe.menus:refreshSaveSlots() -- 421
		end -- 421
		return nil -- 422
	end -- 422
	local s = res.state -- 424
	local idx = roomIndexByKey(s.roomKey) -- 425
	if idx < 0 then -- 426
		return nil -- 427
	end -- 427
	autosaveRetryAt = 0 -- 429
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 430
	autosaveTimer = 0 -- 431
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 432
	lastAutosaveSig = "" -- 433
	storyRun = createRun(s.seed, "official", profile) -- 434
	storyRun.checkpoint = s.checkpoint -- 435
	storyRun.story.route = s.route -- 436
	storyRun.story.hp = s.hp -- 437
	storyRun.story.maxHp = s.maxHp -- 438
	storyRun.story.hpAtGate = s.hpAtGate -- 439
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 440
	storyRun.story.settled = s.settled -- 441
	storyRun.story.phase = s.phase -- 442
	storyRun.story.countTick = s.countTick -- 443
	storyRun.story.phaseTick = s.phaseTick -- 444
	storyRun.story.handTicks = s.handTicks -- 445
	storyRun.story.handDone = s.handDone -- 446
	storyRun.story.lineSaid = s.lineSaid -- 447
	storyRun.story.tied = s.tied -- 448
	storyRun.story.carry = s.carry -- 449
	storyRun.story.escortDone = s.escortDone -- 450
	storyRun.story.craftedWeapon = s.craftedWeapon -- 451
	storyRun.story.equippedWeapon = s.equippedWeapon -- 452
	storyRun.inventory.wood = s.wood -- 453
	storyRun.inventory.bell = s.bell -- 454
	storyRun.inventory.scrap = s.scrap -- 455
	storyRun.inventory.wedge = s.wedge -- 456
	storyRun.inventory.ammo = s.ammo -- 457
	storyRun.inventory.shield = s.shield -- 458
	storyRun.inventory.pass = s.pass -- 459
	storyRun.inventory.quickbelt = s.quickbelt -- 460
	local k = 0 -- 461
	do -- 461
		k = 0 -- 462
		while k < #s.taken do -- 462
			storyRun.taken[s.taken[k + 1]] = true -- 463
			k = k + 1 -- 462
		end -- 462
	end -- 462
	do -- 462
		k = 0 -- 465
		while k < #s.segments do -- 465
			storyRun.story.segments[s.segments[k + 1]] = true -- 466
			k = k + 1 -- 465
		end -- 465
	end -- 465
	if s.campaignRoute ~= nil then -- 468
		storyRun.route = s.campaignRoute -- 469
	end -- 469
	if s.joined ~= nil then -- 471
		storyRun.joined = s.joined -- 472
	end -- 472
	if s.c1Latch ~= nil then -- 474
		storyRun.c1Latch = s.c1Latch -- 475
	end -- 475
	if s.c2Latch ~= nil then -- 477
		storyRun.c2Latch = s.c2Latch -- 478
	end -- 478
	if s.props ~= nil then -- 480
		do -- 480
			k = 0 -- 481
			while k < #s.props do -- 481
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 482
				local pid = parts[1] -- 483
				if pid ~= nil and pid ~= "" then -- 484
					local ____storyRun_props_38 = storyRun.props -- 485
					local ____temp_34 -- 486
					if parts[2] == nil then -- 486
						____temp_34 = true -- 486
					else -- 486
						____temp_34 = parts[2] == "1" -- 486
					end -- 486
					local ____temp_36 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 487
					local ____temp_37 = parts[4] == "1" -- 488
					local ____temp_35 -- 489
					if parts[5] == "1" then -- 489
						____temp_35 = true -- 489
					else -- 489
						____temp_35 = nil -- 489
					end -- 489
					____storyRun_props_38[pid] = {broken = ____temp_34, hp = ____temp_36, wedge = ____temp_37, revealed = ____temp_35} -- 485
				end -- 485
				k = k + 1 -- 481
			end -- 481
		end -- 481
	end -- 481
	local stTalents = createStoryTalents(s.seed) -- 494
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 495
		stTalents.randomState = s.talentSeed -- 496
	end -- 496
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 498
		stTalents.attempt = s.escortAttempt -- 499
	end -- 499
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 501
		stTalents.variant = s.escortVariant -- 502
	end -- 502
	stTalents.deferred = s.talentDeferred == true -- 504
	stTalents.room = s.talentRoom or "" -- 505
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 506
		do -- 506
			k = 0 -- 507
			while k < #s.talentRanks do -- 507
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 508
				local ____temp_39 -- 509
				if parts[1] ~= nil then -- 509
					____temp_39 = normalizeLegacyTalent(parts[1]) -- 509
				else -- 509
					____temp_39 = nil -- 509
				end -- 509
				local norm = ____temp_39 -- 509
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 510
				if norm ~= nil and rk > 0 then -- 511
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 512
				end -- 512
				k = k + 1 -- 507
			end -- 507
		end -- 507
	else -- 507
		stTalents.ranks.vitality = s.talentVitality or 0 -- 517
		stTalents.ranks.focus = s.talentReload or 0 -- 518
		stTalents.ranks.guard = s.talentGuard or 0 -- 519
		stTalents.ranks.salvage = s.talentCraft or 0 -- 520
	end -- 520
	if s.talentOffers ~= nil then -- 522
		do -- 522
			k = 0 -- 523
			while k < #s.talentOffers do -- 523
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 524
				if norm ~= nil then -- 525
					local ____stTalents_offers_40 = stTalents.offers -- 526
					____stTalents_offers_40[#____stTalents_offers_40 + 1] = norm -- 526
				end -- 526
				k = k + 1 -- 523
			end -- 523
		end -- 523
	end -- 523
	storyRun.story.talents = stTalents -- 530
	current = idx -- 531
	clock:reset() -- 532
	if fe ~= nil then -- 533
		fe.screen = "play" -- 534
	end -- 534
	play = nil -- 536
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 537
	local cur = play -- 538
	if cur ~= nil then -- 539
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 540
			cur.cartAxle = s.cartAxle -- 541
			cur.cartDocked = s.cartDocked -- 542
		end -- 542
		if s.playerX ~= nil and s.playerX >= 0 then -- 544
			cur.player.x = math.max( -- 545
				cur.room.minX + 16, -- 545
				math.min(cur.room.maxX - 16, s.playerX) -- 545
			) -- 545
			cur.player.y = math.max(0, s.playerY or 0) -- 546
			if cur.room.key == "tower" and cur.player.y < TOWER_DESK.h then -- 548
				local deskLeft = cur.ox + TOWER_DESK.x -- 549
				local half = cur.player.w / 2 -- 550
				if cur.player.x + half > deskLeft and cur.player.x - half < deskLeft + TOWER_DESK.w then -- 551
					cur.player.x = deskLeft - half -- 552
				end -- 552
			end -- 552
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 555
				cur.player.depth = math.max( -- 556
					cur.room.depth.min, -- 556
					math.min(cur.room.depth.max, s.playerDepth) -- 556
				) -- 556
			end -- 556
			if cur.room.key == "village" then -- 558
				local p = cur.player -- 560
				for ____, wall in ipairs(CULVERT_WALLS) do -- 561
					local left = cur.ox + wall.x -- 562
					if p.x + p.w / 2 > left and p.x - p.w / 2 < left + wall.w and p.y < wall.y + wall.h and p.y + p.h > wall.y and overlapsDepth(p.depth, wall.depth, ACTOR_DEPTH_HALF) then -- 563
						p.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 566
						break -- 567
					end -- 567
				end -- 567
			end -- 567
		end -- 567
		if cur.room.key == "gate" then -- 572
			cur:restoreGateSession(s) -- 573
		end -- 573
		if cur.room.key == "village" then -- 575
			if s.hasBottle == true then -- 576
				cur.hasBottle = true -- 576
			end -- 576
			if s.villagePassed == true then -- 577
				cur.passed = true -- 577
			end -- 577
		end -- 577
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 580
			cur.phase = "prologue-wake" -- 586
		end -- 586
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 589
			cur.carryOn = true -- 590
			storyRun.story.carry = true -- 591
		end -- 591
	end -- 591
	return play -- 594
end -- 594
function flushProfile() -- 901
	local cur = play -- 902
	if cur ~= nil and cur.archiveDirty then -- 903
		cur.archiveDirty = false -- 904
		markProfilePending(profile) -- 905
	end -- 905
	local ok = flushSaveProfile() -- 907
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 908
	if not ok and cur ~= nil then -- 909
		cur.archiveDirty = true -- 910
	end -- 910
	return ok -- 912
end -- 912
function flushProfileOnFrame() -- 915
	if profilePending() and appClock < profileRetryAt then -- 916
		return false -- 916
	end -- 916
	return flushProfile() -- 917
end -- 917
function clearFinishedAutosave(p) -- 920
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 921
		return -- 922
	end -- 922
	if hasSessionSave() then -- 923
		if not clearSession() then -- 924
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 925
			return -- 926
		end -- 926
		if fe ~= nil then -- 928
			fe.menus:refreshSaveSlots() -- 928
		end -- 928
	end -- 928
	finishedAutosaveRetryAt = nil -- 930
end -- 930
function officialStartIndex() -- 934
	local mp = profile.museumPhase -- 935
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 936
	return inMuseum and math.max( -- 937
		0, -- 937
		roomIndexByKey("museum") -- 937
	) or 0 -- 937
end -- 937
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride) -- 940
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 943
		targetRun.story.route = "child" -- 945
		targetRun.story.settled = true -- 946
		targetRun.story.countTick = 1440 -- 947
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 948
		targetRun.story.route = "soldier" -- 950
		targetRun.story.settled = true -- 951
		targetRun.joined = true -- 952
		targetRun.story.handDone = true -- 953
		targetRun.story.tied = true -- 954
		local ____targetRun_story_79 = targetRun.story -- 955
		targetRun.story.maxHpAtGate = 3 -- 955
		____targetRun_story_79.hpAtGate = 3 -- 955
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 956
			targetRun.story.carry = true -- 957
		end -- 957
		if roomKey == "escort4" or roomKey == "escort5" then -- 959
			targetRun.inventory.wood = 2 -- 960
			targetRun.inventory.bell = 1 -- 961
		end -- 961
		if roomKey == "escort3" then -- 963
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 964
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 965
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 966
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 967
		end -- 967
	end -- 967
end -- 940
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute) -- 972
	if source == nil then -- 972
		source = "debug" -- 972
	end -- 972
	if fresh == nil then -- 972
		fresh = false -- 972
	end -- 972
	current = idx -- 973
	clock:reset() -- 974
	if fe ~= nil then -- 975
		fe.screen = "play" -- 976
	end -- 976
	play = nil -- 978
	if fresh or source == "chapter" or storyRun == nil then -- 980
		storyRun = createRun( -- 981
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 981
			source, -- 981
			profile -- 981
		) -- 981
		if fresh or source == "official" then -- 982
			autosaveRetryAt = 0 -- 983
			autosaveCooldown = 0 -- 984
			runPlaySeconds = 0 -- 985
			autosaveTimer = 0 -- 986
			lastAutosaveSig = "" -- 987
		end -- 987
		if source == "chapter" then -- 989
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 990
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute) -- 991
		end -- 991
	else -- 991
		storyRun.source = source -- 994
	end -- 994
	ensurePlay() -- 996
	local firstPlay = play -- 998
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 999
		firstPlay.phase = "prologue-wake" -- 1001
	end -- 1001
	flushProfile() -- 1003
end -- 1003
function applySize() -- 1006
	if root == nil then -- 1007
		return -- 1008
	end -- 1008
	root.size = Size(viewW, viewH) -- 1010
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1011
	stageVp = computeStageViewport(viewW, viewH) -- 1012
	lastSafeSig = safeSigOf(stageVp.safe) -- 1013
	if input ~= nil then -- 1014
		input:setStageViewport(stageVp) -- 1015
	end -- 1015
	if fe ~= nil then -- 1017
		fe:setStagePlacement(stageVp) -- 1018
	end -- 1018
end -- 1018
function syncFrameAdapters(frameDt) -- 1022
	if input == nil then -- 1023
		return -- 1024
	end -- 1024
	local target = input.target -- 1026
	if not target.supportsTouch and not target.supportsGamepad then -- 1027
		return -- 1028
	end -- 1028
	local p = play -- 1030
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1031
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1032
		p, -- 1034
		stageVp.stageW, -- 1034
		stageVp.stageH, -- 1034
		input:isTouchMode() -- 1034
	) or ({}) -- 1035
	local isFs = false -- 1037
	if target:canToggleFullscreen() then -- 1038
		do -- 1038
			local function ____catch() -- 1038
				isFs = false -- 1042
			end -- 1042
			local ____try = pcall(function() -- 1042
				isFs = App.fullScreen -- 1040
			end) -- 1040
			if not ____try then -- 1040
				____catch() -- 1040
			end -- 1040
		end -- 1040
	end -- 1040
	local ____input_101 = input -- 1045
	local ____input_syncFrame_102 = input.syncFrame -- 1045
	local ____stageVp_93 = stageVp -- 1046
	local ____temp_94 = fe ~= nil and fe.screen or "title" -- 1048
	local ____storyRun_95 = storyRun -- 1050
	local ____isPlayMode_82 -- 1051
	if isPlayMode then -- 1051
		____isPlayMode_82 = fe and fe.cam -- 1051
	else -- 1051
		____isPlayMode_82 = nil -- 1051
	end -- 1051
	local ____input_96 = input -- 1052
	local ____temp_83 -- 1053
	if fe ~= nil then -- 1053
		____temp_83 = fe.contract:isAssistHintsEnabled() -- 1053
	else -- 1053
		____temp_83 = true -- 1053
	end -- 1053
	local ____temp_84 -- 1054
	if fe ~= nil then -- 1054
		____temp_84 = fe.audio:isAllMuted() -- 1054
	else -- 1054
		____temp_84 = false -- 1054
	end -- 1054
	local ____isFs_97 = isFs -- 1055
	local ____storyTalentBoxes_98 = storyTalentBoxes -- 1056
	local ____temp_85 -- 1057
	if p and fe then -- 1057
		____temp_85 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1057
	else -- 1057
		____temp_85 = nil -- 1057
	end -- 1057
	local ____temp_99 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1058
	local ____temp_100 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1059
	local ____temp_92 = fe and fe.roguelikeUi:isLedgerOpen() -- 1060
	if ____temp_92 == nil then -- 1060
		____temp_92 = false -- 1060
	end -- 1060
	____input_syncFrame_102(____input_101, { -- 1045
		viewport = ____stageVp_93, -- 1046
		mode = 1, -- 1047
		screen = ____temp_94, -- 1048
		play = p, -- 1049
		run = ____storyRun_95, -- 1050
		cam = ____isPlayMode_82, -- 1051
		input = ____input_96, -- 1052
		assistHintsEnabled = ____temp_83, -- 1053
		isMuted = ____temp_84, -- 1054
		isFullscreen = ____isFs_97, -- 1055
		storyTalentBoxes = ____storyTalentBoxes_98, -- 1056
		escortDeathBoxes = ____temp_85, -- 1057
		ledgerBox = ____temp_99, -- 1058
		talentToggleBox = ____temp_100, -- 1059
		ledgerOpen = ____temp_92, -- 1060
		dt = frameDt -- 1061
	}) -- 1061
end -- 1061
function renderTouchOverlay() -- 1065
	if input ~= nil then -- 1066
		input:renderOverlay() -- 1066
	end -- 1066
end -- 1066
function tick(frameDt) -- 1069
	appClock = appClock + math.min( -- 1070
		0.05, -- 1070
		math.max(0, frameDt) -- 1070
	) -- 1070
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1071
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1072
	if w ~= viewW or h ~= viewH then -- 1073
		viewW = w -- 1074
		viewH = h -- 1075
		applySize() -- 1076
	elseif isMobilePlatform() then -- 1077
		safeProbeTimer = safeProbeTimer + math.min( -- 1079
			0.1, -- 1079
			math.max(0, frameDt) -- 1079
		) -- 1079
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1080
			safeProbeTimer = 0 -- 1081
			refreshViewportIfSafeChanged() -- 1082
		end -- 1082
	end -- 1082
	if input == nil then -- 1085
		return -- 1086
	end -- 1086
	syncFrameAdapters(frameDt) -- 1088
	input:update(frameDt) -- 1089
	if input.userInteracted then -- 1091
		onFirstUserGesture() -- 1092
	end -- 1092
	if pendingWinSizeSaveTimer > 0 then -- 1094
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1095
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1096
			do -- 1096
				pcall(function() -- 1096
					if not App.fullScreen then -- 1098
						local ws = App.winSize -- 1099
						if ws.width >= 640 and ws.height >= 360 then -- 1100
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1101
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1102
							saveControlSettings(input.settings) -- 1103
						end -- 1103
					end -- 1103
				end) -- 1103
			end -- 1103
		end -- 1103
	end -- 1103
	if input.muteTogglePressed and fe ~= nil then -- 1111
		input.muteTogglePressed = false -- 1112
		local muted = fe.audio:toggleAllMuted() -- 1113
		input.settings.muted = muted -- 1114
		saveControlSettings(input.settings) -- 1115
	end -- 1115
	if input.fullscreenTogglePressed then -- 1117
		input.fullscreenTogglePressed = false -- 1118
		toggleFullscreen() -- 1119
	end -- 1119
	syncPowerMode() -- 1121
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1122
		startupNoticeShown = true -- 1123
		local rel = getReleaseConfig() -- 1124
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1125
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1126
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1127
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1128
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1129
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1130
		end -- 1130
	end -- 1130
	if input.artifactTogglePressed then -- 1133
		input.artifactTogglePressed = false -- 1134
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1135
			play:toggleArtifactWeapon() -- 1137
		end -- 1137
	end -- 1137
	if input.bottleCanceled and play ~= nil then -- 1140
		input.bottleCanceled = false -- 1141
		play:cancelBottleAim(input) -- 1142
	end -- 1142
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1145
		if fe:canPickStoryTalent(play) then -- 1148
			play:chooseTalent(input.pickRoom - 1) -- 1149
		end -- 1149
	end -- 1149
	input.pickRoom = 0 -- 1152
	tickFrontend(frameDt) -- 1153
	renderTouchOverlay() -- 1154
end -- 1154
function registerPlay() -- 1158
	local reg = _G.package.loaded -- 1159
	reg["watch.play"] = play -- 1160
	reg["watch.room"] = ROOMS[current + 1].key -- 1161
end -- 1161
function ensurePlay(resume) -- 1165
	if storyRun == nil then -- 1168
		storyRun = createRun(20261124, "debug", profile) -- 1169
	end -- 1169
	finishedAutosaveRetryAt = 0 -- 1171
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1172
	registerPlay() -- 1173
	clock:reset() -- 1174
	if fe ~= nil then -- 1175
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1176
	end -- 1176
end -- 1176
function applyRoomTransition(p) -- 1181
	if p.wantRoom == "" then -- 1182
		return false -- 1183
	end -- 1183
	local key = p.wantRoom -- 1185
	p.wantRoom = "" -- 1186
	local idx = roomIndexByKey(key) -- 1187
	if idx < 0 then -- 1188
		return false -- 1189
	end -- 1189
	local profileSaved = flushProfile() -- 1194
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1195
		p.restartStory = false -- 1196
		if fe ~= nil then -- 1197
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1198
			fe.screen = "epilogue" -- 1199
		end -- 1199
		if input ~= nil then -- 1201
			input:clearTransient(true) -- 1201
		end -- 1201
		return true -- 1202
	end -- 1202
	local leaving = p:drainEvents() -- 1204
	if p.restartStory then -- 1205
		local nextSource = storyRun and storyRun.source or "debug" -- 1206
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1207
		storyRun = createRun(nextSeed, nextSource, profile) -- 1208
	end -- 1208
	current = idx -- 1210
	trimUnusedCache() -- 1211
	ensurePlay() -- 1212
	local fresh = play -- 1213
	if fresh ~= nil then -- 1214
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1215
			fresh.phase = "prologue-wake" -- 1216
		end -- 1216
		fresh:adoptEvents(leaving) -- 1218
	end -- 1218
	if not p.restartStory then -- 1220
		saveCurrentSession() -- 1221
	end -- 1221
	clock:reset() -- 1223
	return true -- 1224
end -- 1224
function tickFrontend(frameDt) -- 1227
	if fe == nil or input == nil then -- 1228
		return -- 1229
	end -- 1229
	if fe.screen ~= "play" then -- 1233
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1234
		local ____profilePending_result_115 -- 1235
		if profilePending() then -- 1235
			____profilePending_result_115 = flushProfileOnFrame() -- 1235
		else -- 1235
			____profilePending_result_115 = retryCleanup -- 1235
		end -- 1235
		local resumeCleanup = ____profilePending_result_115 -- 1235
		if resumeCleanup and play ~= nil then -- 1236
			clearFinishedAutosave(play) -- 1237
		end -- 1237
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1239
		input:consumeEdges() -- 1240
		if act.type == "splashDone" then -- 1241
			fe.menus:resetInput() -- 1242
			fe.screen = "title" -- 1243
		elseif act.type == "continue" then -- 1244
			if continueOfficialStory() == nil then -- 1245
				fe:showToast("读取存档失败", 2.2) -- 1246
			end -- 1246
		elseif act.type == "start" or act.type == "replayStory" then -- 1248
			if clearSessionForRestart() then -- 1249
				enterPlayRoom( -- 1249
					officialStartIndex(), -- 1249
					"official", -- 1249
					true -- 1249
				) -- 1249
			end -- 1249
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1250
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1251
				fe.menus:confirmUnsavedExit(act) -- 1252
			else -- 1252
				enterPlayRoom( -- 1254
					act.roomIndex, -- 1254
					"chapter", -- 1254
					false, -- 1254
					nil, -- 1254
					act.route -- 1254
				) -- 1254
			end -- 1254
		elseif act.type == "openChapters" then -- 1256
			fe.menus:openChapters() -- 1257
			fe.screen = "chapters" -- 1258
		elseif act.type == "openControls" then -- 1259
			fe.menus:resetInput() -- 1260
			fe.screen = "controls" -- 1261
		elseif act.type == "openSaves" then -- 1262
			fe.menus:openSaves(false) -- 1263
			fe.screen = "saves" -- 1264
		elseif act.type == "openSettings" then -- 1265
			fe.menus:openSettings() -- 1266
			fe.screen = "settings" -- 1267
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1268
			if loadOfficialSlot(act.slot) ~= nil then -- 1269
				fe:showToast( -- 1270
					"已读取" .. slotDisplayName(act.slot), -- 1270
					2 -- 1270
				) -- 1270
			else -- 1270
				fe:showToast("读取存档失败", 2.2) -- 1272
			end -- 1272
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1274
			deleteSaveSlotById(act.slot) -- 1275
		elseif act.type == "openHistory" then -- 1276
			fe.menus:openHistory(true) -- 1277
			fe.screen = "history" -- 1278
		elseif act.type == "backEpilogue" then -- 1279
			fe.menus:resetInput() -- 1280
			fe.screen = "epilogue" -- 1281
		elseif act.type == "backTitle" then -- 1282
			fe.menus:resetInput() -- 1283
			fe.screen = "title" -- 1284
		elseif act.type == "backPause" then -- 1285
			fe.menus:resetInput() -- 1286
			fe.screen = "play" -- 1287
		elseif act.type == "quit" then -- 1288
			quitGame() -- 1289
		end -- 1289
		return -- 1291
	end -- 1291
	if play == nil then -- 1295
		ensurePlay() -- 1296
	end -- 1296
	if play == nil then -- 1298
		return -- 1299
	end -- 1299
	local p = play -- 1301
	p.aimX = input.mx -- 1303
	p.aimY = input.my -- 1304
	local zoneTap = input.touchZoneTap -- 1306
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1307
		input.touchZoneTap = "" -- 1307
	end -- 1307
	if not p.paused and p.escortFailed then -- 1310
		local deathAction = "" -- 1311
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1312
			deathAction = "retry" -- 1313
		elseif zoneTap == "escort:title" then -- 1314
			deathAction = "title" -- 1315
		else -- 1315
			if input.navLeft or input.navPrevTab then -- 1317
				fe.roguelikeUi.deathSelected = 0 -- 1318
			elseif input.navRight or input.navNextTab then -- 1319
				fe.roguelikeUi.deathSelected = 1 -- 1320
			end -- 1320
			if input.pause.pressed or input.navBack then -- 1322
				deathAction = "title" -- 1323
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1324
				deathAction = "retry" -- 1325
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1326
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1327
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1328
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1330
			end -- 1330
		end -- 1330
		if deathAction == "retry" then -- 1333
			input:consumeEdges() -- 1334
			p:confirmEscortRestart() -- 1335
			applyRoomTransition(p) -- 1336
			return -- 1337
		end -- 1337
		if deathAction == "title" then -- 1339
			input:consumeEdges() -- 1340
			fe.audio:stopRoomTransient() -- 1341
			fe.menus:resetInput() -- 1342
			fe.screen = "title" -- 1343
			input:clearTransient(true) -- 1344
			return -- 1345
		end -- 1345
		input.pause.pressed = false -- 1347
		input.retry.pressed = false -- 1348
		input.fire.pressed = false -- 1349
	end -- 1349
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1352
		clock:reset() -- 1353
		fe:renderPlay( -- 1354
			frameDt, -- 1354
			p, -- 1354
			input, -- 1354
			stageVp.stageW, -- 1354
			stageVp.stageH -- 1354
		) -- 1354
		input:consumeEdges() -- 1355
		return -- 1356
	end -- 1356
	local offers = p:getStoryTalentOffers() -- 1359
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1360
		if fe.hud.talentSelected >= #offers then -- 1361
			fe.hud.talentSelected = 0 -- 1362
		end -- 1362
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1364
			local idx = __TS__ParseInt( -- 1365
				string.sub(zoneTap, 8), -- 1365
				10 -- 1365
			) -- 1365
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1366
				fe.hud.talentSelected = idx -- 1367
				input.fire.pressed = false -- 1368
			end -- 1368
		else -- 1368
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1371
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1374
			if totalDelta ~= 0 then -- 1375
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1376
				input.talentDelta = 0 -- 1377
			end -- 1377
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1379
				p:chooseTalent(fe.hud.talentSelected) -- 1380
				input.talentConfirm = false -- 1381
				input.fire.pressed = false -- 1382
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1383
				input.fire.pressed = false -- 1385
			end -- 1385
		end -- 1385
	end -- 1385
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1391
		if input.navConfirm then -- 1392
			input.interact.pressed = true -- 1393
		end -- 1393
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1395
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1396
			local profileSaved = flushProfile() -- 1397
			if profileSaved then -- 1398
				clearFinishedAutosave(p) -- 1398
			end -- 1398
			fe.audio:stopRoomTransient() -- 1399
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1400
			fe.screen = "epilogue" -- 1404
			input:clearTransient(true) -- 1405
			input:consumeEdges() -- 1406
			return -- 1407
		end -- 1407
	end -- 1407
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1411
		p:closeCraftBench() -- 1412
		input:consumeEdges() -- 1413
		return -- 1414
	end -- 1414
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1416
		input.pause.pressed = true -- 1417
		input.fire.pressed = false -- 1418
		input.fire.held = false -- 1419
		input.uiPressed = false -- 1420
	end -- 1420
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1422
		p.paused = true -- 1423
		p:cancelBottleAim(input) -- 1424
		saveCurrentSession() -- 1425
		fe.menus:openPause() -- 1426
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1427
		input:clearTransient(true) -- 1428
		input:consumeEdges() -- 1429
	end -- 1429
	if p.paused then -- 1432
		clock:reset() -- 1434
		local pauseAct = fe:renderPlay( -- 1435
			frameDt, -- 1435
			p, -- 1435
			input, -- 1435
			stageVp.stageW, -- 1435
			stageVp.stageH -- 1435
		) -- 1435
		input:consumeEdges() -- 1436
		if pauseAct.type == "resume" then -- 1437
			p.paused = false -- 1438
		elseif pauseAct.type == "retry" then -- 1439
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1440
				p:restartEscortRun() -- 1441
				applyRoomTransition(p) -- 1442
			else -- 1442
				ensurePlay({checkpoint = p.checkpoint}) -- 1444
			end -- 1444
		elseif pauseAct.type == "openChapters" then -- 1446
			fe.audio:stopRoomTransient() -- 1447
			fe.audio:setPaused(false) -- 1448
			fe.menus:openChapters(current, p.storyRoute) -- 1449
			fe.screen = "chapters" -- 1450
		elseif pauseAct.type == "toggleFullscreen" then -- 1451
			toggleFullscreen() -- 1452
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1453
			saveToManualSlot(pauseAct.slot) -- 1454
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1455
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1456
				fe:showToast( -- 1457
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1457
					2 -- 1457
				) -- 1457
			else -- 1457
				fe:showToast("读取存档失败", 2.2) -- 1459
			end -- 1459
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1461
			deleteSaveSlotById(pauseAct.slot) -- 1462
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1463
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1464
				fe.menus:confirmUnsavedExit(pauseAct) -- 1465
			elseif pauseAct.type == "quit" then -- 1466
				quitGame(false) -- 1467
			else -- 1467
				fe.menus:refreshSaveSlots() -- 1469
				fe.audio:stopRoomTransient() -- 1470
				trimUnusedCache() -- 1471
				fe.menus:resetInput() -- 1472
				fe.screen = "title" -- 1473
			end -- 1473
		end -- 1473
		return -- 1476
	end -- 1476
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1479
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1480
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1482
		input:consumeEdges() -- 1483
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1484
			p:restartEscortRun() -- 1486
			applyRoomTransition(p) -- 1487
		else -- 1487
			ensurePlay({checkpoint = p.checkpoint}) -- 1490
		end -- 1490
		return -- 1492
	end -- 1492
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1495
	if worldPromptClick == "tap" then -- 1496
		input.interact.pressed = true -- 1497
		input.interact.held = true -- 1498
		input.frameInteractPressed = true -- 1499
		input.fire.pressed = false -- 1500
		input.fire.held = false -- 1501
	elseif worldPromptClick == "hold" then -- 1502
		if input.uiPressed or input.fire.pressed then -- 1503
			input.interact.pressed = true -- 1504
			input.frameInteractPressed = true -- 1505
		end -- 1505
		input.interact.held = true -- 1507
		input.fire.pressed = false -- 1508
		input.fire.held = false -- 1509
	end -- 1509
	local steps = clock:advance(frameDt) -- 1512
	local i = 0 -- 1513
	do -- 1513
		i = 0 -- 1514
		while i < steps do -- 1514
			input:beginStep(i == 0) -- 1515
			p:update(STEP, input) -- 1516
			input:endStep() -- 1517
			if p.wantRoom ~= "" then -- 1518
				break -- 1519
			end -- 1519
			i = i + 1 -- 1514
		end -- 1514
	end -- 1514
	if applyRoomTransition(p) then -- 1524
		return -- 1525
	end -- 1525
	local profileSaved = flushProfileOnFrame() -- 1529
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1530
		runPlaySeconds = runPlaySeconds + math.min( -- 1531
			0.1, -- 1531
			math.max(0, frameDt) -- 1531
		) -- 1531
		autosaveTimer = autosaveTimer + math.min( -- 1532
			0.1, -- 1532
			math.max(0, frameDt) -- 1532
		) -- 1532
		if autosaveCooldown > 0 then -- 1533
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1534
		end -- 1534
	end -- 1534
	if p.run.finished then -- 1537
		if profileSaved then -- 1538
			clearFinishedAutosave(p) -- 1538
		end -- 1538
	elseif p.sessionDirty then -- 1539
		if appClock >= autosaveRetryAt then -- 1540
			saveCurrentSession() -- 1540
		end -- 1540
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1541
		local sig = sessionMilestoneSignature(p) -- 1542
		if lastAutosaveSig == "" then -- 1543
			lastAutosaveSig = sig -- 1544
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1545
			saveCurrentSession() -- 1546
		end -- 1546
	end -- 1546
	fe:renderPlay( -- 1549
		frameDt, -- 1549
		p, -- 1549
		input, -- 1549
		stageVp.stageW, -- 1549
		stageVp.stageH -- 1549
	) -- 1549
end -- 1549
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
local function isReleaseBuild() -- 93
	return isReleaseMode() -- 94
end -- 93
local function handleBackButton() -- 183
	if fe == nil then -- 184
		return -- 185
	end -- 185
	if fe.screen == "splash" then -- 187
		fe.menus:resetSplash() -- 188
		fe.screen = "title" -- 189
		fe.menus:resetInput() -- 190
		return -- 191
	end -- 191
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 193
		fe.menus:triggerBack() -- 194
		return -- 195
	end -- 195
	if fe.screen == "title" then -- 197
		if not canQuitApp() then -- 198
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 199
			return -- 200
		end -- 200
		if appClock - lastBackPressClock <= 2 then -- 202
			quitGame() -- 203
		else -- 203
			lastBackPressClock = appClock -- 205
			fe:showToast("再按一次返回退出游戏", 2) -- 206
		end -- 206
		return -- 208
	end -- 208
	if fe.screen == "play" and play ~= nil then -- 210
		if play.escortFailed then -- 211
			fe.audio:stopRoomTransient() -- 212
			fe.menus:resetInput() -- 213
			fe.screen = "title" -- 214
			if input ~= nil then -- 215
				input:clearTransient(true) -- 215
			end -- 215
			return -- 216
		end -- 216
		if fe.roguelikeUi:isLedgerOpen() then -- 218
			fe.roguelikeUi:closeLedger() -- 219
			return -- 220
		end -- 220
		if play.paused then -- 222
			fe.menus:triggerBack() -- 223
			return -- 224
		end -- 224
		if play.craftBench.active then -- 226
			play:closeCraftBench() -- 227
			return -- 228
		end -- 228
		play.paused = true -- 230
		play:cancelBottleAim(input) -- 231
		saveCurrentSession() -- 232
		fe.menus:openPause() -- 233
		if input ~= nil then -- 234
			input:clearTransient(true) -- 234
		end -- 234
	end -- 234
end -- 183
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 243
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 245
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 246
		quitGame() -- 247
		return -- 248
	end -- 248
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 251
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 252
		fe.screen = "play" -- 253
	end -- 253
	if fe.screen == "splash" then -- 255
		fe.menus:resetSplash() -- 256
		fe.screen = "title" -- 257
		fe.menus:focusQuit("title") -- 258
		fe:showToast( -- 259
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 259
			2.6 -- 259
		) -- 259
		return -- 260
	end -- 260
	if fe.screen == "play" and play ~= nil then -- 262
		if fe.roguelikeUi:isLedgerOpen() then -- 263
			fe.roguelikeUi:closeLedger() -- 264
		end -- 264
		if not play.paused then -- 266
			if play.craftBench.active then -- 267
				play:closeCraftBench() -- 268
			end -- 268
			play.paused = true -- 270
			play:cancelBottleAim(input) -- 271
			local saved = saveCurrentSession() -- 272
			fe.menus:openPause() -- 273
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 274
			if input ~= nil then -- 275
				input:clearTransient(true) -- 275
			end -- 275
			syncPowerMode() -- 276
			fe:showToast( -- 277
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 277
				3 -- 277
			) -- 277
			return -- 278
		end -- 278
		fe.menus:focusQuit("play") -- 280
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 281
		fe:showToast( -- 282
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 282
			2.6 -- 282
		) -- 282
		return -- 283
	end -- 283
	if fe.screen == "title" then -- 285
		fe.menus:focusQuit("title") -- 286
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 287
		fe:showToast( -- 288
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 288
			2.6 -- 288
		) -- 288
		return -- 289
	end -- 289
	fe.screen = "title" -- 291
	fe.menus:focusQuit("title") -- 292
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 293
	fe:showToast( -- 294
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 294
		2.6 -- 294
	) -- 294
end -- 243
function ____exports.start(parent, _initialMode, startScreen) -- 597
	if _initialMode == nil then -- 597
		_initialMode = 1 -- 597
	end -- 597
	if startScreen == nil then -- 597
		startScreen = "title" -- 597
	end -- 597
	root = parent -- 598
	local loaded = loadSave() -- 602
	profile = loaded.state -- 603
	profileStatus = loaded.status -- 604
	profileDetail = loaded.detail -- 605
	fe = __TS__New(WatchFrontend, parent) -- 606
	fe.screen = startScreen -- 607
	if startScreen == "splash" then -- 608
		fe.menus:resetSplash() -- 609
	end -- 609
	fe.menus:refreshSaveSlots() -- 611
	fe:setVisible(true) -- 612
	input = __TS__New(Input) -- 614
	fe.audio:applyUserVolumes(input.settings) -- 615
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 616
	if input.settings.muted then -- 617
		fe.audio:setAllMuted(true) -- 618
	end -- 618
	fe.menus.onToggleFullscreen = function() -- 620
		toggleFullscreen() -- 621
	end -- 620
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 624
		do -- 624
			pcall(function() -- 624
				if input.settings.fullscreen then -- 626
					if not App.fullScreen then -- 627
						App.fullScreen = true -- 628
					end -- 628
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 630
					local curSize = App.winSize -- 631
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 632
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 634
					end -- 634
				end -- 634
			end) -- 634
		end -- 634
	end -- 634
	windowFocused = true -- 641
	lastAppliedIdle = nil -- 642
	startupNoticeShown = false -- 643
	syncPowerMode() -- 644
	input:attach( -- 645
		parent, -- 645
		{ -- 645
			onFirstUserGesture = function() -- 646
				onFirstUserGesture() -- 647
				if input ~= nil then -- 648
					input:markKeyboardActivity() -- 648
				end -- 648
			end, -- 646
			onToggleFullscreen = function() -- 650
				toggleFullscreen() -- 651
			end, -- 650
			onKeyDownEvent = function(____, key) -- 653
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 654
					if key == "1" or key == "2" or key == "3" then -- 655
						if input ~= nil then -- 656
							input:requestPickRoom(__TS__Number(key)) -- 656
						end -- 656
						return -- 657
					end -- 657
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 659
						play:toggleArtifactWeapon() -- 660
						return -- 661
					end -- 661
				end -- 661
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 664
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 665
					fe.menus:onKeyEvent(key) -- 666
				end -- 666
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 668
					if key == "E" then -- 669
						input.interact.pressed = true -- 670
					elseif key == "Space" then -- 671
						input.jump.pressed = true -- 672
					elseif key == "Escape" then -- 673
						input.pause.pressed = true -- 674
					end -- 674
				end -- 674
			end -- 653
		} -- 653
	) -- 653
	parent:gslot( -- 681
		"AppChange", -- 681
		function(settingName) -- 681
			if settingName == "Size" then -- 682
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 683
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 684
				if curW > 0 and curH > 0 then -- 685
					viewW = curW -- 686
					viewH = curH -- 687
					applySize() -- 688
				end -- 688
				if input ~= nil and isDesktopNative() then -- 690
					pendingWinSizeSaveTimer = 0.45 -- 691
				end -- 691
				return -- 693
			end -- 693
			if input == nil or not isDesktopNative() then -- 695
				return -- 696
			end -- 696
			if settingName == "FullScreen" then -- 698
				do -- 698
					pcall(function() -- 698
						input.settings.fullscreen = App.fullScreen -- 700
						saveControlSettings(input.settings) -- 701
					end) -- 701
				end -- 701
			end -- 701
		end -- 681
	) -- 681
	parent:gslot( -- 709
		"AppEvent", -- 709
		function(eventType, payload) -- 709
			if eventType == "BackButton" then -- 710
				handleBackButton() -- 711
				return -- 712
			end -- 712
			if eventType == "LowMemory" then -- 714
				trimUnusedCache() -- 715
				return -- 716
			end -- 716
			if eventType == "WindowClose" then -- 718
				handleWindowClose(type(payload) == "number" and payload or nil) -- 719
				return -- 720
			end -- 720
			if eventType == "Quit" or eventType == "Shutdown" then -- 722
				flushProfile() -- 723
				saveCurrentSession() -- 724
				if input ~= nil then -- 725
					input:clearTransient(false) -- 725
				end -- 725
				return -- 726
			end -- 726
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 728
				windowFocused = false -- 729
				flushProfile() -- 730
				saveCurrentSession() -- 731
				if input ~= nil then -- 732
					input:clearTransient(true) -- 732
				end -- 732
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 733
					play.paused = true -- 734
					play:cancelBottleAim(input) -- 735
					fe.menus:openPause() -- 736
				end -- 736
				if fe ~= nil then -- 738
					fe.audio:setPaused(true) -- 739
				end -- 739
				syncPowerMode() -- 741
				return -- 742
			end -- 742
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 744
				windowFocused = true -- 745
				if fe ~= nil then -- 746
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 747
					fe.audio:setPaused(paused) -- 748
				end -- 748
				syncPowerMode() -- 750
				if isMobilePlatform() then -- 751
					safeProbeTimer = 0 -- 752
					refreshViewportIfSafeChanged() -- 753
				end -- 753
			end -- 753
		end -- 709
	) -- 709
	viewW = View.size.width -- 758
	viewH = View.size.height -- 759
	applySize() -- 760
	local reg = _G.package.loaded -- 763
	reg["watch.input"] = input -- 764
	reg["watch.touch"] = input:getTouchRouter() -- 765
	reg["watch.gamepad"] = input:getGamepadRouter() -- 766
	reg["watch.fe"] = { -- 767
		setScreen = function(sc) -- 768
			if fe == nil then -- 769
				return -- 770
			end -- 770
			clock:reset() -- 772
			fe.screen = sc -- 773
			if sc == "splash" then -- 774
				fe.menus:resetSplash() -- 775
			elseif sc == "chapters" then -- 776
				fe.menus:openChapters() -- 777
			elseif sc == "epilogue" then -- 778
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 779
			elseif sc == "history" then -- 783
				fe.menus:openHistory(false) -- 784
			else -- 784
				fe.menus:resetInput() -- 786
			end -- 786
			if sc == "play" then -- 788
				ensurePlay() -- 789
			end -- 789
		end, -- 768
		jumpRoom = function(keyOrIdx) -- 792
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 793
			if idx >= 0 and idx < #ROOMS then -- 794
				enterPlayRoom(idx, "debug") -- 795
			end -- 795
		end, -- 792
		getPlay = function() return play end, -- 798
		getFrontend = function() return fe end, -- 799
		startStory = function(seed) -- 801
			enterPlayRoom( -- 802
				officialStartIndex(), -- 802
				"official", -- 802
				true, -- 802
				seed -- 802
			) -- 802
			return play -- 803
		end, -- 801
		previewChapter = function(idx, routeOrSeed, seed) -- 806
			enterPlayRoom( -- 807
				idx, -- 807
				"chapter", -- 807
				false, -- 807
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 807
				type(routeOrSeed) == "string" and routeOrSeed or nil -- 808
			) -- 808
			return play -- 809
		end, -- 806
		getStoryRun = function() return storyRun end, -- 811
		getProfilePending = function() return profilePending() end, -- 812
		flushProfileNow = function() return flushProfile() end, -- 813
		getProfile = function() return profile end, -- 815
		getProfileStatus = function() return profileStatus end, -- 816
		getProfileDetail = function() return profileDetail end, -- 817
		useTestSave = function(name) -- 818
			setSaveFile(name) -- 819
			setSessionFile(name == "" and "" or name .. ".session") -- 820
			clearProfilePending() -- 821
			local loaded = loadSave() -- 822
			profile = loaded.state -- 823
			profileStatus = loaded.status -- 824
			profileDetail = loaded.detail -- 825
			if fe ~= nil then -- 826
				fe.menus:refreshSaveSlots() -- 826
			end -- 826
		end, -- 818
		useTestSession = function(name) -- 828
			setSessionFile(name) -- 829
			if fe ~= nil then -- 830
				fe.menus:refreshSaveSlots() -- 830
			end -- 830
		end, -- 828
		getSessionFile = getSessionFile, -- 832
		hasSessionSave = hasSessionSave, -- 833
		saveSessionNow = function() return saveCurrentSession() end, -- 834
		clearSessionNow = function() -- 835
			local ok = clearSession() -- 836
			if fe ~= nil then -- 837
				fe.menus:refreshSaveSlots() -- 837
			end -- 837
			return ok -- 838
		end, -- 835
		continueStory = function() return continueOfficialStory() end, -- 840
		listSaveSlots = function() return listSaveSlots() end, -- 841
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 842
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 843
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 844
		canSaveSession = function() return canSaveSession() end, -- 845
		saveNow = function() return saveSave(profile) end, -- 846
		getSaveFile = getSaveFile, -- 847
		isRelease = function() return isReleaseBuild() end, -- 848
		getReleaseVersion = function() -- 849
			local ____opt_57 = getReleaseConfig() -- 849
			return ____opt_57 and ____opt_57.version or "dev" -- 849
		end, -- 849
		toggleFullscreen = function() return toggleFullscreen() end, -- 850
		quitGame = function() return quitGame() end, -- 851
		handleBackButton = function() return handleBackButton() end, -- 852
		getViewport = function() return stageVp end, -- 853
		getTargetId = function() return getActiveTarget().id end, -- 854
		getTouchController = function() return input and input:getTouchControls() end, -- 855
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 856
		getGamepad = function() return input and input:getGamepadRouter() end, -- 857
		setGamepadSim = function(state) -- 858
			if input ~= nil then -- 859
				input:setGamepadSim(state) -- 859
			end -- 859
		end, -- 858
		injectTouch = function(phase, id, x, y, fromMouse) -- 861
			if input ~= nil then -- 862
				input:injectTouch( -- 862
					phase, -- 862
					id, -- 862
					x, -- 862
					y, -- 862
					fromMouse -- 862
				) -- 862
			end -- 862
		end, -- 861
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 864
		setInputMode = function(m) -- 865
			if input ~= nil then -- 866
				input:setInputMode(m) -- 866
			end -- 866
		end, -- 865
		setModePref = function(pref) -- 868
			if input ~= nil then -- 869
				input:setModePref(pref) -- 869
			end -- 869
		end, -- 868
		applyViewportForTest = function(w, h) -- 871
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 872
				testViewportOverride = {w = w, h = h} -- 873
				viewW = w -- 874
				viewH = h -- 875
			else -- 875
				testViewportOverride = nil -- 877
				viewW = View.size.width -- 878
				viewH = View.size.height -- 879
			end -- 879
			applySize() -- 881
			return stageVp -- 882
		end, -- 871
		getToast = function() return fe and fe:getToastText() or "" end -- 884
	} -- 884
	if startScreen == "play" then -- 887
		ensurePlay() -- 888
	end -- 888
	parent:schedule(function(frameDt) -- 891
		tick(frameDt) -- 892
		return false -- 893
	end) -- 891
end -- 597
return ____exports -- 597
