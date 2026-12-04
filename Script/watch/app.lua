-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown, lastSafeSig, safeProbeTimer -- 1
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
function continueOfficialStory() -- 413
	return loadOfficialSlot("auto") -- 414
end -- 414
function loadOfficialSlot(slot) -- 417
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 417
		play:confirmEscortRestart() -- 420
		applyRoomTransition(play) -- 421
		if fe ~= nil then -- 421
			fe.screen = "play" -- 422
		end -- 422
		return play -- 423
	end -- 423
	local res = loadSlot(slot) -- 425
	if res.status ~= "ok" or res.state == nil then -- 425
		if fe ~= nil then -- 425
			fe.menus:refreshSaveSlots() -- 427
		end -- 427
		return nil -- 428
	end -- 428
	local s = res.state -- 430
	local idx = roomIndexByKey(s.roomKey) -- 431
	if idx < 0 then -- 431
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
	if s.campaignRoute ~= nil then -- 471
		storyRun.route = s.campaignRoute -- 475
	end -- 475
	if s.joined ~= nil then -- 475
		storyRun.joined = s.joined -- 478
	end -- 478
	if s.c1Latch ~= nil then -- 478
		storyRun.c1Latch = s.c1Latch -- 481
	end -- 481
	if s.c2Latch ~= nil then -- 481
		storyRun.c2Latch = s.c2Latch -- 484
	end -- 484
	if s.props ~= nil then -- 484
		do -- 484
			k = 0 -- 487
			while k < #s.props do -- 487
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 488
				local pid = parts[1] -- 489
				if pid ~= nil and pid ~= "" then -- 489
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
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 500
		stTalents.randomState = s.talentSeed -- 502
	end -- 502
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 502
		stTalents.attempt = s.escortAttempt -- 505
	end -- 505
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 505
		stTalents.variant = s.escortVariant -- 508
	end -- 508
	stTalents.deferred = s.talentDeferred == true -- 510
	stTalents.room = s.talentRoom or "" -- 511
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 511
		do -- 511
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
				if norm ~= nil and rk > 0 then -- 516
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
	if s.talentOffers ~= nil then -- 526
		do -- 526
			k = 0 -- 529
			while k < #s.talentOffers do -- 529
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 530
				if norm ~= nil then -- 530
					local ____stTalents_offers_42 = stTalents.offers -- 530
					____stTalents_offers_42[#____stTalents_offers_42 + 1] = norm -- 532
				end -- 532
				k = k + 1 -- 529
			end -- 529
		end -- 529
	end -- 529
	storyRun.story.talents = stTalents -- 536
	current = idx -- 537
	clock:reset() -- 538
	if fe ~= nil then -- 538
		fe.screen = "play" -- 540
	end -- 540
	play = nil -- 542
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 543
	local cur = play -- 544
	if cur ~= nil then -- 544
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 544
			cur.cartAxle = s.cartAxle -- 547
			cur.cartDocked = s.cartDocked -- 548
		end -- 548
		if s.playerX ~= nil and s.playerX >= 0 then -- 548
			cur.player.x = math.max( -- 551
				cur.room.minX + 16, -- 551
				math.min(cur.room.maxX - 16, s.playerX) -- 551
			) -- 551
			cur.player.y = math.max(0, s.playerY or 0) -- 552
			if cur.room.key == "tower" and cur.player.y < TOWER_DESK.h then -- 552
				local deskLeft = cur.ox + TOWER_DESK.x -- 555
				local half = cur.player.w / 2 -- 556
				if cur.player.x + half > deskLeft and cur.player.x - half < deskLeft + TOWER_DESK.w then -- 556
					cur.player.x = deskLeft - half -- 558
				end -- 558
			end -- 558
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 558
				cur.player.depth = math.max( -- 562
					cur.room.depth.min, -- 562
					math.min(cur.room.depth.max, s.playerDepth) -- 562
				) -- 562
			end -- 562
			if cur.room.key == "village" then -- 562
				local p = cur.player -- 566
				for ____, wall in ipairs(CULVERT_WALLS) do -- 567
					local left = cur.ox + wall.x -- 568
					if p.x + p.w / 2 > left and p.x - p.w / 2 < left + wall.w and p.y < wall.y + wall.h and p.y + p.h > wall.y and overlapsDepth(p.depth, wall.depth, ACTOR_DEPTH_HALF) then -- 568
						p.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 572
						break -- 573
					end -- 573
				end -- 573
			end -- 573
		end -- 573
		if cur.room.key == "gate" then -- 573
			cur:restoreGateSession(s) -- 579
		end -- 579
		if cur.room.key == "village" then -- 579
			if s.hasBottle == true then -- 579
				cur.hasBottle = true -- 582
			end -- 582
			if s.villagePassed == true then -- 582
				cur.passed = true -- 583
			end -- 583
		end -- 583
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 583
			cur.phase = "prologue-wake" -- 592
		end -- 592
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 592
			cur.carryOn = true -- 596
			storyRun.story.carry = true -- 597
		end -- 597
	end -- 597
	return play -- 600
end -- 600
function flushProfile() -- 910
	local cur = play -- 911
	if cur ~= nil and cur.archiveDirty then -- 911
		cur.archiveDirty = false -- 913
		markProfilePending(profile) -- 914
	end -- 914
	local ok = flushSaveProfile() -- 916
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 917
	if not ok and cur ~= nil then -- 917
		cur.archiveDirty = true -- 919
	end -- 919
	return ok -- 921
end -- 921
function flushProfileOnFrame() -- 924
	if profilePending() and appClock < profileRetryAt then -- 924
		return false -- 925
	end -- 925
	return flushProfile() -- 926
end -- 926
function clearFinishedAutosave(p) -- 929
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 929
		return -- 931
	end -- 931
	if hasSessionSave() then -- 931
		if not clearSession() then -- 931
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 934
			return -- 935
		end -- 935
		if fe ~= nil then -- 935
			fe.menus:refreshSaveSlots() -- 937
		end -- 937
	end -- 937
	finishedAutosaveRetryAt = nil -- 939
end -- 939
function officialStartIndex() -- 943
	local mp = profile.museumPhase -- 944
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 945
	return inMuseum and math.max( -- 946
		0, -- 946
		roomIndexByKey("museum") -- 946
	) or 0 -- 946
end -- 946
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride) -- 949
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 949
		targetRun.story.route = "child" -- 954
		targetRun.story.settled = true -- 955
		targetRun.story.countTick = 1440 -- 956
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 956
		targetRun.story.route = "soldier" -- 959
		targetRun.story.settled = true -- 960
		targetRun.joined = true -- 961
		targetRun.story.handDone = true -- 962
		targetRun.story.tied = true -- 963
		local ____targetRun_story_81 = targetRun.story -- 964
		targetRun.story.maxHpAtGate = 3 -- 964
		____targetRun_story_81.hpAtGate = 3 -- 964
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 964
			targetRun.story.carry = true -- 966
		end -- 966
		if roomKey == "escort4" or roomKey == "escort5" then -- 966
			targetRun.inventory.wood = 2 -- 969
			targetRun.inventory.bell = 1 -- 970
		end -- 970
		if roomKey == "escort3" then -- 970
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 973
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 974
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 975
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 976
		end -- 976
	end -- 976
end -- 949
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute) -- 981
	if source == nil then -- 981
		source = "debug" -- 981
	end -- 981
	if fresh == nil then -- 981
		fresh = false -- 981
	end -- 981
	current = idx -- 982
	clock:reset() -- 983
	if fe ~= nil then -- 983
		fe.screen = "play" -- 985
	end -- 985
	play = nil -- 987
	if fresh or source == "chapter" or storyRun == nil then -- 987
		storyRun = createRun( -- 990
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 990
			source, -- 990
			profile -- 990
		) -- 990
		if fresh or source == "official" then -- 990
			autosaveRetryAt = 0 -- 992
			autosaveCooldown = 0 -- 993
			runPlaySeconds = 0 -- 994
			autosaveTimer = 0 -- 995
			lastAutosaveSig = "" -- 996
		end -- 996
		if source == "chapter" then -- 996
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 999
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute) -- 1000
		end -- 1000
	else -- 1000
		storyRun.source = source -- 1003
	end -- 1003
	ensurePlay() -- 1005
	local firstPlay = play -- 1007
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 1007
		firstPlay.phase = "prologue-wake" -- 1010
	end -- 1010
	flushProfile() -- 1012
end -- 1012
function applySize() -- 1015
	if root == nil then -- 1015
		return -- 1017
	end -- 1017
	root.size = Size(viewW, viewH) -- 1019
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1020
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1021
	lastSafeSig = safeSigOf(stageVp.safe) -- 1022
	if input ~= nil then -- 1022
		input:setStageViewport(stageVp) -- 1024
	end -- 1024
	if fe ~= nil then -- 1024
		fe:setStagePlacement(stageVp) -- 1027
	end -- 1027
end -- 1027
function syncFrameAdapters(frameDt) -- 1031
	if input == nil then -- 1031
		return -- 1033
	end -- 1033
	local target = input.target -- 1035
	if not target.supportsTouch and not target.supportsGamepad then -- 1035
		return -- 1037
	end -- 1037
	local p = play -- 1039
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1040
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1041
		p, -- 1043
		stageVp.stageW, -- 1043
		stageVp.stageH, -- 1043
		input:isTouchMode() -- 1043
	) or ({}) -- 1043
	local isFs = false -- 1046
	if target:canToggleFullscreen() then -- 1046
		do -- 1046
			local function ____catch() -- 1046
				isFs = false -- 1051
			end -- 1051
			local ____try = pcall(function() -- 1051
				isFs = App.fullScreen -- 1049
			end) -- 1049
			if not ____try then -- 1049
				____catch() -- 1049
			end -- 1049
		end -- 1049
	end -- 1049
	local ____input_115 = input -- 1054
	local ____input_syncFrame_116 = input.syncFrame -- 1054
	local ____stageVp_107 = stageVp -- 1055
	local ____temp_108 = fe ~= nil and fe.screen or "title" -- 1057
	local ____storyRun_109 = storyRun -- 1059
	local ____isPlayMode_86 -- 1060
	if isPlayMode then -- 1060
		____isPlayMode_86 = fe and fe.cam -- 1060
	else -- 1060
		____isPlayMode_86 = nil -- 1060
	end -- 1060
	local ____input_110 = input -- 1061
	local ____temp_87 -- 1062
	if fe ~= nil then -- 1062
		____temp_87 = fe.contract:isAssistHintsEnabled() -- 1062
	else -- 1062
		____temp_87 = true -- 1062
	end -- 1062
	local ____temp_88 -- 1063
	if fe ~= nil then -- 1063
		____temp_88 = fe.audio:isAllMuted() -- 1063
	else -- 1063
		____temp_88 = false -- 1063
	end -- 1063
	local ____isFs_111 = isFs -- 1064
	local ____storyTalentBoxes_112 = storyTalentBoxes -- 1065
	local ____temp_89 -- 1066
	if p and fe then -- 1066
		____temp_89 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1066
	else -- 1066
		____temp_89 = nil -- 1066
	end -- 1066
	local ____temp_113 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1067
	local ____temp_114 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1068
	local ____p_reloadOpen_98 -- 1069
	if p and p.reloadOpen then -- 1069
		____p_reloadOpen_98 = fe and fe:getReloadWheelLayout() -- 1069
	else -- 1069
		____p_reloadOpen_98 = nil -- 1069
	end -- 1069
	local ____p_craftBench_active_103 -- 1070
	if p and p.craftBench.active then -- 1070
		____p_craftBench_active_103 = fe and fe:getCraftBenchSelectedIndex() -- 1070
	else -- 1070
		____p_craftBench_active_103 = nil -- 1070
	end -- 1070
	local ____temp_106 = fe and fe.roguelikeUi:isLedgerOpen() -- 1071
	if ____temp_106 == nil then -- 1071
		____temp_106 = false -- 1071
	end -- 1071
	____input_syncFrame_116(____input_115, { -- 1054
		viewport = ____stageVp_107, -- 1055
		mode = 1, -- 1056
		screen = ____temp_108, -- 1057
		play = p, -- 1058
		run = ____storyRun_109, -- 1059
		cam = ____isPlayMode_86, -- 1060
		input = ____input_110, -- 1061
		assistHintsEnabled = ____temp_87, -- 1062
		isMuted = ____temp_88, -- 1063
		isFullscreen = ____isFs_111, -- 1064
		storyTalentBoxes = ____storyTalentBoxes_112, -- 1065
		escortDeathBoxes = ____temp_89, -- 1066
		ledgerBox = ____temp_113, -- 1067
		talentToggleBox = ____temp_114, -- 1068
		reloadWheelLayout = ____p_reloadOpen_98, -- 1069
		craftSelectedIdx = ____p_craftBench_active_103, -- 1070
		ledgerOpen = ____temp_106, -- 1071
		dt = frameDt -- 1072
	}) -- 1072
end -- 1072
function renderTouchOverlay() -- 1076
	if input ~= nil then -- 1076
		input:renderOverlay() -- 1077
	end -- 1077
end -- 1077
function tick(frameDt) -- 1080
	appClock = appClock + math.min( -- 1081
		0.05, -- 1081
		math.max(0, frameDt) -- 1081
	) -- 1081
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1082
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1083
	if w ~= viewW or h ~= viewH then -- 1083
		viewW = w -- 1085
		viewH = h -- 1086
		applySize() -- 1087
	elseif isMobilePlatform() then -- 1087
		safeProbeTimer = safeProbeTimer + math.min( -- 1090
			0.1, -- 1090
			math.max(0, frameDt) -- 1090
		) -- 1090
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1090
			safeProbeTimer = 0 -- 1092
			refreshViewportIfSafeChanged() -- 1093
		end -- 1093
	end -- 1093
	if input == nil then -- 1093
		return -- 1097
	end -- 1097
	syncFrameAdapters(frameDt) -- 1099
	input:update(frameDt) -- 1100
	if input.userInteracted then -- 1100
		onFirstUserGesture() -- 1103
	end -- 1103
	if pendingWinSizeSaveTimer > 0 then -- 1103
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1106
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1106
			do -- 1106
				pcall(function() -- 1106
					if not App.fullScreen then -- 1106
						local ws = App.winSize -- 1110
						if ws.width >= 640 and ws.height >= 360 then -- 1110
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1112
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1113
							saveControlSettings(input.settings) -- 1114
						end -- 1114
					end -- 1114
				end) -- 1114
			end -- 1114
		end -- 1114
	end -- 1114
	if input.muteTogglePressed and fe ~= nil then -- 1114
		input.muteTogglePressed = false -- 1123
		local muted = fe.audio:toggleAllMuted() -- 1124
		input.settings.muted = muted -- 1125
		saveControlSettings(input.settings) -- 1126
	end -- 1126
	if input.fullscreenTogglePressed then -- 1126
		input.fullscreenTogglePressed = false -- 1129
		toggleFullscreen() -- 1130
	end -- 1130
	syncPowerMode() -- 1132
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1132
		startupNoticeShown = true -- 1134
		local rel = getReleaseConfig() -- 1135
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1135
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1137
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1137
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1139
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1139
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1141
		end -- 1141
	end -- 1141
	if input.artifactTogglePressed then -- 1141
		input.artifactTogglePressed = false -- 1145
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1145
			play:toggleArtifactWeapon() -- 1148
		end -- 1148
	end -- 1148
	if input.bottleCanceled and play ~= nil then -- 1148
		input.bottleCanceled = false -- 1152
		play:cancelBottleAim(input) -- 1153
	end -- 1153
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1153
		if fe:canPickStoryTalent(play) then -- 1153
			play:chooseTalent(input.pickRoom - 1) -- 1160
		end -- 1160
	end -- 1160
	input.pickRoom = 0 -- 1163
	tickFrontend(frameDt) -- 1164
	renderTouchOverlay() -- 1165
end -- 1165
function registerPlay() -- 1169
	local reg = _G.package.loaded -- 1170
	reg["watch.play"] = play -- 1171
	reg["watch.room"] = ROOMS[current + 1].key -- 1172
end -- 1172
function ensurePlay(resume) -- 1176
	if storyRun == nil then -- 1176
		storyRun = createRun(20261124, "debug", profile) -- 1180
	end -- 1180
	finishedAutosaveRetryAt = 0 -- 1182
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1183
	registerPlay() -- 1184
	clock:reset() -- 1185
	if fe ~= nil then -- 1185
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1187
	end -- 1187
end -- 1187
function applyRoomTransition(p) -- 1192
	if p.wantRoom == "" then -- 1192
		return false -- 1194
	end -- 1194
	local key = p.wantRoom -- 1196
	p.wantRoom = "" -- 1197
	local idx = roomIndexByKey(key) -- 1198
	if idx < 0 then -- 1198
		return false -- 1200
	end -- 1200
	local profileSaved = flushProfile() -- 1205
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1205
		p.restartStory = false -- 1207
		if fe ~= nil then -- 1207
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1209
			fe.screen = "epilogue" -- 1210
		end -- 1210
		if input ~= nil then -- 1210
			input:clearTransient(true) -- 1212
		end -- 1212
		return true -- 1213
	end -- 1213
	local leaving = p:drainEvents() -- 1215
	if p.restartStory then -- 1215
		local nextSource = storyRun and storyRun.source or "debug" -- 1217
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1218
		storyRun = createRun(nextSeed, nextSource, profile) -- 1219
	end -- 1219
	current = idx -- 1221
	trimUnusedCache() -- 1222
	ensurePlay() -- 1223
	local fresh = play -- 1224
	if fresh ~= nil then -- 1224
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1224
			fresh.phase = "prologue-wake" -- 1227
		end -- 1227
		fresh:adoptEvents(leaving) -- 1229
	end -- 1229
	if not p.restartStory then -- 1229
		saveCurrentSession() -- 1232
	end -- 1232
	clock:reset() -- 1234
	return true -- 1235
end -- 1235
function tickFrontend(frameDt) -- 1238
	if fe == nil or input == nil then -- 1238
		return -- 1240
	end -- 1240
	if fe.screen ~= "play" then -- 1240
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1245
		local ____profilePending_result_129 -- 1246
		if profilePending() then -- 1246
			____profilePending_result_129 = flushProfileOnFrame() -- 1246
		else -- 1246
			____profilePending_result_129 = retryCleanup -- 1246
		end -- 1246
		local resumeCleanup = ____profilePending_result_129 -- 1246
		if resumeCleanup and play ~= nil then -- 1246
			clearFinishedAutosave(play) -- 1248
		end -- 1248
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1250
		input:consumeEdges() -- 1251
		if act.type == "splashDone" then -- 1251
			fe.menus:resetInput() -- 1253
			fe.screen = "title" -- 1254
		elseif act.type == "continue" then -- 1254
			if continueOfficialStory() == nil then -- 1254
				fe:showToast("读取存档失败", 2.2) -- 1257
			end -- 1257
		elseif act.type == "start" or act.type == "replayStory" then -- 1257
			if clearSessionForRestart() then -- 1257
				enterPlayRoom( -- 1260
					officialStartIndex(), -- 1260
					"official", -- 1260
					true -- 1260
				) -- 1260
			end -- 1260
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1260
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1260
				fe.menus:confirmUnsavedExit(act) -- 1263
			else -- 1263
				enterPlayRoom( -- 1265
					act.roomIndex, -- 1265
					"chapter", -- 1265
					false, -- 1265
					nil, -- 1265
					act.route -- 1265
				) -- 1265
			end -- 1265
		elseif act.type == "openChapters" then -- 1265
			fe.menus:openChapters() -- 1268
			fe.screen = "chapters" -- 1269
		elseif act.type == "openControls" then -- 1269
			fe.menus:resetInput() -- 1271
			fe.screen = "controls" -- 1272
		elseif act.type == "openSaves" then -- 1272
			fe.menus:openSaves(false) -- 1274
			fe.screen = "saves" -- 1275
		elseif act.type == "openSettings" then -- 1275
			fe.menus:openSettings() -- 1277
			fe.screen = "settings" -- 1278
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1278
			if loadOfficialSlot(act.slot) ~= nil then -- 1278
				fe:showToast( -- 1281
					"已读取" .. slotDisplayName(act.slot), -- 1281
					2 -- 1281
				) -- 1281
			else -- 1281
				fe:showToast("读取存档失败", 2.2) -- 1283
			end -- 1283
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1283
			deleteSaveSlotById(act.slot) -- 1286
		elseif act.type == "openHistory" then -- 1286
			fe.menus:openHistory(true) -- 1288
			fe.screen = "history" -- 1289
		elseif act.type == "backEpilogue" then -- 1289
			fe.menus:resetInput() -- 1291
			fe.screen = "epilogue" -- 1292
		elseif act.type == "backTitle" then -- 1292
			fe.menus:resetInput() -- 1294
			fe.screen = "title" -- 1295
		elseif act.type == "backPause" then -- 1295
			fe.menus:resetInput() -- 1297
			fe.screen = "play" -- 1298
		elseif act.type == "quit" then -- 1298
			quitGame() -- 1300
		end -- 1300
		return -- 1302
	end -- 1302
	if play == nil then -- 1302
		ensurePlay() -- 1307
	end -- 1307
	if play == nil then -- 1307
		return -- 1310
	end -- 1310
	local p = play -- 1312
	p.aimX = input.mx -- 1314
	p.aimY = input.my -- 1315
	local zoneTap = input.touchZoneTap -- 1317
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1317
		input.touchZoneTap = "" -- 1318
	end -- 1318
	if not p.paused and zoneTap ~= "" then -- 1318
		if zoneTap == "tactical:use" then -- 1318
			p:useTacticalItem() -- 1323
			input.fire.pressed = false -- 1324
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1324
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1326
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1326
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1328
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1328
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1330
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1330
			fe.roguelikeUi:closeLedger() -- 1332
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1333
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1333
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1335
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1335
			fe:confirmCraftBenchFromTouch(p) -- 1337
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1337
			local cIdx = __TS__ParseInt( -- 1339
				string.sub(zoneTap, 12), -- 1339
				10 -- 1339
			) -- 1339
			if cIdx >= 0 then -- 1339
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1341
			end -- 1341
		end -- 1341
	end -- 1341
	if not p.paused and p.escortFailed then -- 1341
		local deathAction = "" -- 1348
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1348
			deathAction = "retry" -- 1350
		elseif zoneTap == "escort:title" then -- 1350
			deathAction = "title" -- 1352
		else -- 1352
			if input.navLeft or input.navPrevTab then -- 1352
				fe.roguelikeUi.deathSelected = 0 -- 1355
			elseif input.navRight or input.navNextTab then -- 1355
				fe.roguelikeUi.deathSelected = 1 -- 1357
			end -- 1357
			if input.pause.pressed or input.navBack then -- 1357
				deathAction = "title" -- 1360
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1360
				deathAction = "retry" -- 1362
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1362
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1364
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1364
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1367
			end -- 1367
		end -- 1367
		if deathAction == "retry" then -- 1367
			input:consumeEdges() -- 1371
			p:confirmEscortRestart() -- 1372
			applyRoomTransition(p) -- 1373
			return -- 1374
		end -- 1374
		if deathAction == "title" then -- 1374
			input:consumeEdges() -- 1377
			fe.audio:stopRoomTransient() -- 1378
			fe.menus:resetInput() -- 1379
			fe.screen = "title" -- 1380
			input:clearTransient(true) -- 1381
			return -- 1382
		end -- 1382
		input.pause.pressed = false -- 1384
		input.retry.pressed = false -- 1385
		input.fire.pressed = false -- 1386
	end -- 1386
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1386
		clock:reset() -- 1390
		fe:renderPlay( -- 1391
			frameDt, -- 1391
			p, -- 1391
			input, -- 1391
			stageVp.stageW, -- 1391
			stageVp.stageH -- 1391
		) -- 1391
		input:consumeEdges() -- 1392
		return -- 1393
	end -- 1393
	local offers = p:getStoryTalentOffers() -- 1396
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1396
		if fe.hud.talentSelected >= #offers then -- 1396
			fe.hud.talentSelected = 0 -- 1399
		end -- 1399
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1399
			local idx = __TS__ParseInt( -- 1402
				string.sub(zoneTap, 8), -- 1402
				10 -- 1402
			) -- 1402
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1402
				fe.hud.talentSelected = idx -- 1404
				input.fire.pressed = false -- 1405
			end -- 1405
		else -- 1405
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1408
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1411
			if totalDelta ~= 0 then -- 1411
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1413
				input.talentDelta = 0 -- 1414
			end -- 1414
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1414
				p:chooseTalent(fe.hud.talentSelected) -- 1417
				input.talentConfirm = false -- 1418
				input.fire.pressed = false -- 1419
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1419
				input.fire.pressed = false -- 1422
			end -- 1422
		end -- 1422
	end -- 1422
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1422
		if input.navConfirm then -- 1422
			input.interact.pressed = true -- 1430
		end -- 1430
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1432
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1432
			local profileSaved = flushProfile() -- 1434
			if profileSaved then -- 1434
				clearFinishedAutosave(p) -- 1435
			end -- 1435
			fe.audio:stopRoomTransient() -- 1436
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1437
			fe.screen = "epilogue" -- 1441
			input:clearTransient(true) -- 1442
			input:consumeEdges() -- 1443
			return -- 1444
		end -- 1444
	end -- 1444
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1444
		p:closeCraftBench() -- 1449
		input:consumeEdges() -- 1450
		return -- 1451
	end -- 1451
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1451
		input.pause.pressed = true -- 1454
		input.fire.pressed = false -- 1455
		input.fire.held = false -- 1456
		input.uiPressed = false -- 1457
	end -- 1457
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1457
		p.paused = true -- 1460
		p:cancelBottleAim(input) -- 1461
		saveCurrentSession() -- 1462
		fe.menus:openPause() -- 1463
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1464
		input:clearTransient(true) -- 1465
		input:consumeEdges() -- 1466
	end -- 1466
	if p.paused then -- 1466
		clock:reset() -- 1471
		local pauseAct = fe:renderPlay( -- 1472
			frameDt, -- 1472
			p, -- 1472
			input, -- 1472
			stageVp.stageW, -- 1472
			stageVp.stageH -- 1472
		) -- 1472
		input:consumeEdges() -- 1473
		if pauseAct.type == "resume" then -- 1473
			p.paused = false -- 1475
		elseif pauseAct.type == "retry" then -- 1475
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1475
				p:restartEscortRun() -- 1478
				applyRoomTransition(p) -- 1479
			else -- 1479
				ensurePlay({checkpoint = p.checkpoint}) -- 1481
			end -- 1481
		elseif pauseAct.type == "openChapters" then -- 1481
			fe.audio:stopRoomTransient() -- 1484
			fe.audio:setPaused(false) -- 1485
			fe.menus:openChapters(current, p.storyRoute) -- 1486
			fe.screen = "chapters" -- 1487
		elseif pauseAct.type == "toggleFullscreen" then -- 1487
			toggleFullscreen() -- 1489
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1489
			saveToManualSlot(pauseAct.slot) -- 1491
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1491
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1491
				fe:showToast( -- 1494
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1494
					2 -- 1494
				) -- 1494
			else -- 1494
				fe:showToast("读取存档失败", 2.2) -- 1496
			end -- 1496
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1496
			deleteSaveSlotById(pauseAct.slot) -- 1499
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1499
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1499
				fe.menus:confirmUnsavedExit(pauseAct) -- 1502
			elseif pauseAct.type == "quit" then -- 1502
				quitGame(false) -- 1504
			else -- 1504
				fe.menus:refreshSaveSlots() -- 1506
				fe.audio:stopRoomTransient() -- 1507
				trimUnusedCache() -- 1508
				fe.menus:resetInput() -- 1509
				fe.screen = "title" -- 1510
			end -- 1510
		end -- 1510
		return -- 1513
	end -- 1513
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1516
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1517
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1517
		input:consumeEdges() -- 1520
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1520
			p:restartEscortRun() -- 1523
			applyRoomTransition(p) -- 1524
		else -- 1524
			ensurePlay({checkpoint = p.checkpoint}) -- 1527
		end -- 1527
		return -- 1529
	end -- 1529
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1532
	if worldPromptClick == "tap" then -- 1532
		input.interact.pressed = true -- 1534
		input.interact.held = true -- 1535
		input.frameInteractPressed = true -- 1536
		input.fire.pressed = false -- 1537
		input.fire.held = false -- 1538
	elseif worldPromptClick == "hold" then -- 1538
		if input.uiPressed or input.fire.pressed then -- 1538
			input.interact.pressed = true -- 1541
			input.frameInteractPressed = true -- 1542
		end -- 1542
		input.interact.held = true -- 1544
		input.fire.pressed = false -- 1545
		input.fire.held = false -- 1546
	end -- 1546
	local steps = clock:advance(frameDt) -- 1549
	local i = 0 -- 1550
	do -- 1550
		i = 0 -- 1551
		while i < steps do -- 1551
			input:beginStep(i == 0) -- 1552
			p:update(STEP, input) -- 1553
			input:endStep() -- 1554
			if p.wantRoom ~= "" then -- 1554
				break -- 1556
			end -- 1556
			i = i + 1 -- 1551
		end -- 1551
	end -- 1551
	if applyRoomTransition(p) then -- 1551
		return -- 1562
	end -- 1562
	local profileSaved = flushProfileOnFrame() -- 1566
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1566
		runPlaySeconds = runPlaySeconds + math.min( -- 1568
			0.1, -- 1568
			math.max(0, frameDt) -- 1568
		) -- 1568
		autosaveTimer = autosaveTimer + math.min( -- 1569
			0.1, -- 1569
			math.max(0, frameDt) -- 1569
		) -- 1569
		if autosaveCooldown > 0 then -- 1569
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1571
		end -- 1571
	end -- 1571
	if p.run.finished then -- 1571
		if profileSaved then -- 1571
			clearFinishedAutosave(p) -- 1575
		end -- 1575
	elseif p.sessionDirty then -- 1575
		if appClock >= autosaveRetryAt then -- 1575
			saveCurrentSession() -- 1577
		end -- 1577
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1577
		local sig = sessionMilestoneSignature(p) -- 1579
		if lastAutosaveSig == "" then -- 1579
			lastAutosaveSig = sig -- 1581
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1581
			saveCurrentSession() -- 1583
		end -- 1583
	end -- 1583
	fe:renderPlay( -- 1586
		frameDt, -- 1586
		p, -- 1586
		input, -- 1586
		stageVp.stageW, -- 1586
		stageVp.stageH -- 1586
	) -- 1586
end -- 1586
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
	if startScreen == "splash" then -- 613
		fe.menus:resetSplash() -- 615
	end -- 615
	fe.menus:refreshSaveSlots() -- 617
	fe:setVisible(true) -- 618
	input = __TS__New(Input) -- 620
	fe.audio:applyUserVolumes(input.settings) -- 621
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 622
	if input.settings.muted then -- 622
		fe.audio:setAllMuted(true) -- 624
	end -- 624
	fe.menus.onToggleFullscreen = function() -- 626
		toggleFullscreen() -- 627
	end -- 626
	fe.menus.onViewportSettingsChanged = function() -- 629
		applySize() -- 630
	end -- 629
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 629
		do -- 629
			pcall(function() -- 629
				if input.settings.fullscreen then -- 629
					if not App.fullScreen then -- 629
						App.fullScreen = true -- 637
					end -- 637
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 637
					local curSize = App.winSize -- 640
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 640
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 643
					end -- 643
				end -- 643
			end) -- 643
		end -- 643
	end -- 643
	windowFocused = true -- 650
	lastAppliedIdle = nil -- 651
	startupNoticeShown = false -- 652
	syncPowerMode() -- 653
	input:attach( -- 654
		parent, -- 654
		{ -- 654
			onFirstUserGesture = function() -- 655
				onFirstUserGesture() -- 656
				if input ~= nil then -- 656
					input:markKeyboardActivity() -- 657
				end -- 657
			end, -- 655
			onToggleFullscreen = function() -- 659
				toggleFullscreen() -- 660
			end, -- 659
			onKeyDownEvent = function(____, key) -- 662
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 662
					if key == "1" or key == "2" or key == "3" then -- 662
						if input ~= nil then -- 662
							input:requestPickRoom(__TS__Number(key)) -- 665
						end -- 665
						return -- 666
					end -- 666
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 666
						play:toggleArtifactWeapon() -- 669
						return -- 670
					end -- 670
				end -- 670
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 673
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 673
					fe.menus:onKeyEvent(key) -- 675
				end -- 675
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 675
					if key == "E" then -- 675
						input.interact.pressed = true -- 679
					elseif key == "Space" then -- 679
						input.jump.pressed = true -- 681
					elseif key == "Escape" then -- 681
						input.pause.pressed = true -- 683
					end -- 683
				end -- 683
			end -- 662
		} -- 662
	) -- 662
	parent:gslot( -- 690
		"AppChange", -- 690
		function(settingName) -- 690
			if settingName == "Size" then -- 690
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 692
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 693
				if curW > 0 and curH > 0 then -- 693
					viewW = curW -- 695
					viewH = curH -- 696
					applySize() -- 697
				end -- 697
				if input ~= nil and isDesktopNative() then -- 697
					pendingWinSizeSaveTimer = 0.45 -- 700
				end -- 700
				return -- 702
			end -- 702
			if input == nil or not isDesktopNative() then -- 702
				return -- 705
			end -- 705
			if settingName == "FullScreen" then -- 705
				do -- 705
					pcall(function() -- 705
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
			if eventType == "BackButton" then -- 718
				handleBackButton() -- 720
				return -- 721
			end -- 721
			if eventType == "LowMemory" then -- 721
				trimUnusedCache() -- 724
				return -- 725
			end -- 725
			if eventType == "WindowClose" then -- 725
				handleWindowClose(type(payload) == "number" and payload or nil) -- 728
				return -- 729
			end -- 729
			if eventType == "Quit" or eventType == "Shutdown" then -- 729
				flushProfile() -- 732
				saveCurrentSession() -- 733
				if input ~= nil then -- 733
					input:clearTransient(false) -- 734
				end -- 734
				return -- 735
			end -- 735
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 735
				windowFocused = false -- 738
				flushProfile() -- 739
				saveCurrentSession() -- 740
				if input ~= nil then -- 740
					input:clearTransient(true) -- 741
				end -- 741
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 741
					play.paused = true -- 743
					play:cancelBottleAim(input) -- 744
					fe.menus:openPause() -- 745
				end -- 745
				if fe ~= nil then -- 745
					fe.audio:setPaused(true) -- 748
				end -- 748
				syncPowerMode() -- 750
				return -- 751
			end -- 751
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 751
				windowFocused = true -- 754
				if fe ~= nil then -- 754
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 756
					fe.audio:setPaused(paused) -- 757
				end -- 757
				syncPowerMode() -- 759
				if isMobilePlatform() then -- 759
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
			if fe == nil then -- 777
				return -- 779
			end -- 779
			clock:reset() -- 781
			fe.screen = sc -- 782
			if sc == "splash" then -- 782
				fe.menus:resetSplash() -- 784
			elseif sc == "chapters" then -- 784
				fe.menus:openChapters() -- 786
			elseif sc == "epilogue" then -- 786
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 788
			elseif sc == "history" then -- 788
				fe.menus:openHistory(false) -- 793
			else -- 793
				fe.menus:resetInput() -- 795
			end -- 795
			if sc == "play" then -- 795
				ensurePlay() -- 798
			end -- 798
		end, -- 777
		jumpRoom = function(keyOrIdx) -- 801
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 802
			if idx >= 0 and idx < #ROOMS then -- 802
				enterPlayRoom(idx, "debug") -- 804
			end -- 804
		end, -- 801
		getPlay = function() return play end, -- 807
		getFrontend = function() return fe end, -- 808
		startStory = function(seed) -- 810
			enterPlayRoom( -- 811
				officialStartIndex(), -- 811
				"official", -- 811
				true, -- 811
				seed -- 811
			) -- 811
			return play -- 812
		end, -- 810
		previewChapter = function(idx, routeOrSeed, seed) -- 815
			enterPlayRoom( -- 816
				idx, -- 816
				"chapter", -- 816
				false, -- 816
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 816
				type(routeOrSeed) == "string" and routeOrSeed or nil -- 817
			) -- 817
			return play -- 818
		end, -- 815
		getStoryRun = function() return storyRun end, -- 820
		getProfilePending = function() return profilePending() end, -- 821
		flushProfileNow = function() return flushProfile() end, -- 822
		getProfile = function() return profile end, -- 824
		getProfileStatus = function() return profileStatus end, -- 825
		getProfileDetail = function() return profileDetail end, -- 826
		useTestSave = function(name) -- 827
			setSaveFile(name) -- 828
			setSessionFile(name == "" and "" or name .. ".session") -- 829
			clearProfilePending() -- 830
			local loaded = loadSave() -- 831
			profile = loaded.state -- 832
			profileStatus = loaded.status -- 833
			profileDetail = loaded.detail -- 834
			if fe ~= nil then -- 834
				fe.menus:refreshSaveSlots() -- 835
			end -- 835
		end, -- 827
		useTestSession = function(name) -- 837
			setSessionFile(name) -- 838
			if fe ~= nil then -- 838
				fe.menus:refreshSaveSlots() -- 839
			end -- 839
		end, -- 837
		getSessionFile = getSessionFile, -- 841
		hasSessionSave = hasSessionSave, -- 842
		saveSessionNow = function() return saveCurrentSession() end, -- 843
		clearSessionNow = function() -- 844
			local ok = clearSession() -- 845
			if fe ~= nil then -- 845
				fe.menus:refreshSaveSlots() -- 846
			end -- 846
			return ok -- 847
		end, -- 844
		continueStory = function() return continueOfficialStory() end, -- 849
		listSaveSlots = function() return listSaveSlots() end, -- 850
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 851
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 852
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 853
		canSaveSession = function() return canSaveSession() end, -- 854
		saveNow = function() return saveSave(profile) end, -- 855
		getSaveFile = getSaveFile, -- 856
		isRelease = function() return isReleaseBuild() end, -- 857
		getReleaseVersion = function() -- 858
			local ____opt_59 = getReleaseConfig() -- 858
			return ____opt_59 and ____opt_59.version or "dev" -- 858
		end, -- 858
		toggleFullscreen = function() return toggleFullscreen() end, -- 859
		quitGame = function() return quitGame() end, -- 860
		handleBackButton = function() return handleBackButton() end, -- 861
		getViewport = function() return stageVp end, -- 862
		getTargetId = function() return getActiveTarget().id end, -- 863
		getTouchController = function() return input and input:getTouchControls() end, -- 864
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 865
		getGamepad = function() return input and input:getGamepadRouter() end, -- 866
		setGamepadSim = function(state) -- 867
			if input ~= nil then -- 867
				input:setGamepadSim(state) -- 868
			end -- 868
		end, -- 867
		injectTouch = function(phase, id, x, y, fromMouse) -- 870
			if input ~= nil then -- 870
				input:injectTouch( -- 871
					phase, -- 871
					id, -- 871
					x, -- 871
					y, -- 871
					fromMouse -- 871
				) -- 871
			end -- 871
		end, -- 870
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 873
		setInputMode = function(m) -- 874
			if input ~= nil then -- 874
				input:setInputMode(m) -- 875
			end -- 875
		end, -- 874
		setModePref = function(pref) -- 877
			if input ~= nil then -- 877
				input:setModePref(pref) -- 878
			end -- 878
		end, -- 877
		applyViewportForTest = function(w, h) -- 880
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 880
				testViewportOverride = {w = w, h = h} -- 882
				viewW = w -- 883
				viewH = h -- 884
			else -- 884
				testViewportOverride = nil -- 886
				viewW = View.size.width -- 887
				viewH = View.size.height -- 888
			end -- 888
			applySize() -- 890
			return stageVp -- 891
		end, -- 880
		getToast = function() return fe and fe:getToastText() or "" end -- 893
	} -- 893
	if startScreen == "play" then -- 893
		ensurePlay() -- 897
	end -- 897
	parent:schedule(function(frameDt) -- 900
		tick(frameDt) -- 901
		return false -- 902
	end) -- 900
end -- 603
return ____exports -- 603