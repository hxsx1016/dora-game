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
function flushProfile() -- 912
	local cur = play -- 913
	if cur ~= nil and cur.archiveDirty then -- 913
		cur.archiveDirty = false -- 915
		markProfilePending(profile) -- 916
	end -- 916
	local ok = flushSaveProfile() -- 918
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 919
	if not ok and cur ~= nil then -- 919
		cur.archiveDirty = true -- 921
	end -- 921
	return ok -- 923
end -- 923
function flushProfileOnFrame() -- 926
	if profilePending() and appClock < profileRetryAt then -- 926
		return false -- 927
	end -- 927
	return flushProfile() -- 928
end -- 928
function clearFinishedAutosave(p) -- 931
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 931
		return -- 933
	end -- 933
	if hasSessionSave() then -- 933
		if not clearSession() then -- 933
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 936
			return -- 937
		end -- 937
		if fe ~= nil then -- 937
			fe.menus:refreshSaveSlots() -- 939
		end -- 939
	end -- 939
	finishedAutosaveRetryAt = nil -- 941
end -- 941
function officialStartIndex() -- 945
	local mp = profile.museumPhase -- 946
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 947
	return inMuseum and math.max( -- 948
		0, -- 948
		roomIndexByKey("museum") -- 948
	) or 0 -- 948
end -- 948
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride) -- 951
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 951
		targetRun.story.route = "child" -- 956
		targetRun.story.settled = true -- 957
		targetRun.story.countTick = 1440 -- 958
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 958
		targetRun.story.route = "soldier" -- 961
		targetRun.story.settled = true -- 962
		targetRun.joined = true -- 963
		targetRun.story.handDone = true -- 964
		targetRun.story.tied = true -- 965
		local ____targetRun_story_81 = targetRun.story -- 966
		targetRun.story.maxHpAtGate = 3 -- 966
		____targetRun_story_81.hpAtGate = 3 -- 966
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 966
			targetRun.story.carry = true -- 968
		end -- 968
		if roomKey == "escort4" or roomKey == "escort5" then -- 968
			targetRun.inventory.wood = 2 -- 971
			targetRun.inventory.bell = 1 -- 972
		end -- 972
		if roomKey == "escort3" then -- 972
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 975
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 976
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 977
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 978
		end -- 978
	end -- 978
end -- 951
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute) -- 983
	if source == nil then -- 983
		source = "debug" -- 983
	end -- 983
	if fresh == nil then -- 983
		fresh = false -- 983
	end -- 983
	current = idx -- 984
	clock:reset() -- 985
	if fe ~= nil then -- 985
		fe.screen = "play" -- 987
	end -- 987
	play = nil -- 989
	if fresh or source == "chapter" or storyRun == nil then -- 989
		storyRun = createRun( -- 992
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 992
			source, -- 992
			profile -- 992
		) -- 992
		if fresh or source == "official" then -- 992
			autosaveRetryAt = 0 -- 994
			autosaveCooldown = 0 -- 995
			runPlaySeconds = 0 -- 996
			autosaveTimer = 0 -- 997
			lastAutosaveSig = "" -- 998
		end -- 998
		if source == "chapter" then -- 998
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1001
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute) -- 1002
		end -- 1002
	else -- 1002
		storyRun.source = source -- 1005
	end -- 1005
	ensurePlay() -- 1007
	local firstPlay = play -- 1009
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 1009
		firstPlay.phase = "prologue-wake" -- 1012
	end -- 1012
	flushProfile() -- 1014
end -- 1014
function applySize() -- 1017
	if root == nil then -- 1017
		return -- 1019
	end -- 1019
	root.size = Size(viewW, viewH) -- 1021
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1022
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1023
	lastSafeSig = safeSigOf(stageVp.safe) -- 1024
	if input ~= nil then -- 1024
		input:setStageViewport(stageVp) -- 1026
	end -- 1026
	if fe ~= nil then -- 1026
		fe:setStagePlacement(stageVp) -- 1029
	end -- 1029
end -- 1029
function syncFrameAdapters(frameDt) -- 1033
	if input == nil then -- 1033
		return -- 1035
	end -- 1035
	local target = input.target -- 1037
	if not target.supportsTouch and not target.supportsGamepad then -- 1037
		return -- 1039
	end -- 1039
	local p = play -- 1041
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1042
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1043
		p, -- 1045
		stageVp.stageW, -- 1045
		stageVp.stageH, -- 1045
		input:isTouchMode() -- 1045
	) or ({}) -- 1045
	local isFs = false -- 1048
	if target:canToggleFullscreen() then -- 1048
		do -- 1048
			local function ____catch() -- 1048
				isFs = false -- 1053
			end -- 1053
			local ____try = pcall(function() -- 1053
				isFs = App.fullScreen -- 1051
			end) -- 1051
			if not ____try then -- 1051
				____catch() -- 1051
			end -- 1051
		end -- 1051
	end -- 1051
	local ____input_115 = input -- 1056
	local ____input_syncFrame_116 = input.syncFrame -- 1056
	local ____stageVp_107 = stageVp -- 1057
	local ____temp_108 = fe ~= nil and fe.screen or "title" -- 1059
	local ____storyRun_109 = storyRun -- 1061
	local ____isPlayMode_86 -- 1062
	if isPlayMode then -- 1062
		____isPlayMode_86 = fe and fe.cam -- 1062
	else -- 1062
		____isPlayMode_86 = nil -- 1062
	end -- 1062
	local ____input_110 = input -- 1063
	local ____temp_87 -- 1064
	if fe ~= nil then -- 1064
		____temp_87 = fe.contract:isAssistHintsEnabled() -- 1064
	else -- 1064
		____temp_87 = true -- 1064
	end -- 1064
	local ____temp_88 -- 1065
	if fe ~= nil then -- 1065
		____temp_88 = fe.audio:isAllMuted() -- 1065
	else -- 1065
		____temp_88 = false -- 1065
	end -- 1065
	local ____isFs_111 = isFs -- 1066
	local ____storyTalentBoxes_112 = storyTalentBoxes -- 1067
	local ____temp_89 -- 1068
	if p and fe then -- 1068
		____temp_89 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1068
	else -- 1068
		____temp_89 = nil -- 1068
	end -- 1068
	local ____temp_113 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1069
	local ____temp_114 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1070
	local ____p_reloadOpen_98 -- 1071
	if p and p.reloadOpen then -- 1071
		____p_reloadOpen_98 = fe and fe:getReloadWheelLayout() -- 1071
	else -- 1071
		____p_reloadOpen_98 = nil -- 1071
	end -- 1071
	local ____p_craftBench_active_103 -- 1072
	if p and p.craftBench.active then -- 1072
		____p_craftBench_active_103 = fe and fe:getCraftBenchSelectedIndex() -- 1072
	else -- 1072
		____p_craftBench_active_103 = nil -- 1072
	end -- 1072
	local ____temp_106 = fe and fe.roguelikeUi:isLedgerOpen() -- 1073
	if ____temp_106 == nil then -- 1073
		____temp_106 = false -- 1073
	end -- 1073
	____input_syncFrame_116(____input_115, { -- 1056
		viewport = ____stageVp_107, -- 1057
		mode = 1, -- 1058
		screen = ____temp_108, -- 1059
		play = p, -- 1060
		run = ____storyRun_109, -- 1061
		cam = ____isPlayMode_86, -- 1062
		input = ____input_110, -- 1063
		assistHintsEnabled = ____temp_87, -- 1064
		isMuted = ____temp_88, -- 1065
		isFullscreen = ____isFs_111, -- 1066
		storyTalentBoxes = ____storyTalentBoxes_112, -- 1067
		escortDeathBoxes = ____temp_89, -- 1068
		ledgerBox = ____temp_113, -- 1069
		talentToggleBox = ____temp_114, -- 1070
		reloadWheelLayout = ____p_reloadOpen_98, -- 1071
		craftSelectedIdx = ____p_craftBench_active_103, -- 1072
		ledgerOpen = ____temp_106, -- 1073
		dt = frameDt -- 1074
	}) -- 1074
end -- 1074
function renderTouchOverlay() -- 1078
	if input ~= nil then -- 1078
		input:renderOverlay() -- 1079
	end -- 1079
end -- 1079
function tick(frameDt) -- 1082
	appClock = appClock + math.min( -- 1083
		0.05, -- 1083
		math.max(0, frameDt) -- 1083
	) -- 1083
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1084
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1085
	if w ~= viewW or h ~= viewH then -- 1085
		viewW = w -- 1087
		viewH = h -- 1088
		applySize() -- 1089
	elseif isMobilePlatform() then -- 1089
		safeProbeTimer = safeProbeTimer + math.min( -- 1092
			0.1, -- 1092
			math.max(0, frameDt) -- 1092
		) -- 1092
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1092
			safeProbeTimer = 0 -- 1094
			refreshViewportIfSafeChanged() -- 1095
		end -- 1095
	end -- 1095
	if input == nil then -- 1095
		return -- 1099
	end -- 1099
	local prevInputMode = input.inputMode -- 1101
	syncFrameAdapters(frameDt) -- 1102
	input:update(frameDt) -- 1103
	if input.inputMode ~= prevInputMode then -- 1103
		syncFrameAdapters(0) -- 1106
	end -- 1106
	if input.userInteracted then -- 1106
		onFirstUserGesture() -- 1110
	end -- 1110
	if pendingWinSizeSaveTimer > 0 then -- 1110
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1113
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1113
			do -- 1113
				pcall(function() -- 1113
					if not App.fullScreen then -- 1113
						local ws = App.winSize -- 1117
						if ws.width >= 640 and ws.height >= 360 then -- 1117
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1119
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1120
							saveControlSettings(input.settings) -- 1121
						end -- 1121
					end -- 1121
				end) -- 1121
			end -- 1121
		end -- 1121
	end -- 1121
	if input.muteTogglePressed and fe ~= nil then -- 1121
		input.muteTogglePressed = false -- 1130
		local muted = fe.audio:toggleAllMuted() -- 1131
		input.settings.muted = muted -- 1132
		saveControlSettings(input.settings) -- 1133
	end -- 1133
	if input.fullscreenTogglePressed then -- 1133
		input.fullscreenTogglePressed = false -- 1136
		toggleFullscreen() -- 1137
	end -- 1137
	syncPowerMode() -- 1139
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1139
		startupNoticeShown = true -- 1141
		local rel = getReleaseConfig() -- 1142
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1142
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1144
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1144
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1146
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1146
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1148
		end -- 1148
	end -- 1148
	if input.artifactTogglePressed then -- 1148
		input.artifactTogglePressed = false -- 1152
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1152
			play:toggleArtifactWeapon() -- 1155
		end -- 1155
	end -- 1155
	if input.bottleCanceled and play ~= nil then -- 1155
		input.bottleCanceled = false -- 1159
		play:cancelBottleAim(input) -- 1160
	end -- 1160
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1160
		if fe:canPickStoryTalent(play) then -- 1160
			play:chooseTalent(input.pickRoom - 1) -- 1167
		end -- 1167
	end -- 1167
	input.pickRoom = 0 -- 1170
	tickFrontend(frameDt) -- 1171
	renderTouchOverlay() -- 1172
end -- 1172
function registerPlay() -- 1176
	local reg = _G.package.loaded -- 1177
	reg["watch.play"] = play -- 1178
	reg["watch.room"] = ROOMS[current + 1].key -- 1179
end -- 1179
function ensurePlay(resume) -- 1183
	if storyRun == nil then -- 1183
		storyRun = createRun(20261124, "debug", profile) -- 1187
	end -- 1187
	finishedAutosaveRetryAt = 0 -- 1189
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1190
	registerPlay() -- 1191
	clock:reset() -- 1192
	if fe ~= nil then -- 1192
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1194
	end -- 1194
end -- 1194
function applyRoomTransition(p) -- 1199
	if p.wantRoom == "" then -- 1199
		return false -- 1201
	end -- 1201
	local key = p.wantRoom -- 1203
	p.wantRoom = "" -- 1204
	local idx = roomIndexByKey(key) -- 1205
	if idx < 0 then -- 1205
		return false -- 1207
	end -- 1207
	local profileSaved = flushProfile() -- 1212
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1212
		p.restartStory = false -- 1214
		if fe ~= nil then -- 1214
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1216
			fe.screen = "epilogue" -- 1217
		end -- 1217
		if input ~= nil then -- 1217
			input:clearTransient(true) -- 1219
		end -- 1219
		return true -- 1220
	end -- 1220
	local leaving = p:drainEvents() -- 1222
	if p.restartStory then -- 1222
		local nextSource = storyRun and storyRun.source or "debug" -- 1224
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1225
		storyRun = createRun(nextSeed, nextSource, profile) -- 1226
	end -- 1226
	current = idx -- 1228
	trimUnusedCache() -- 1229
	ensurePlay() -- 1230
	local fresh = play -- 1231
	if fresh ~= nil then -- 1231
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1231
			fresh.phase = "prologue-wake" -- 1234
		end -- 1234
		fresh:adoptEvents(leaving) -- 1236
	end -- 1236
	if not p.restartStory then -- 1236
		saveCurrentSession() -- 1239
	end -- 1239
	clock:reset() -- 1241
	return true -- 1242
end -- 1242
function tickFrontend(frameDt) -- 1245
	if fe == nil or input == nil then -- 1245
		return -- 1247
	end -- 1247
	if fe.screen ~= "play" then -- 1247
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1252
		local ____profilePending_result_129 -- 1253
		if profilePending() then -- 1253
			____profilePending_result_129 = flushProfileOnFrame() -- 1253
		else -- 1253
			____profilePending_result_129 = retryCleanup -- 1253
		end -- 1253
		local resumeCleanup = ____profilePending_result_129 -- 1253
		if resumeCleanup and play ~= nil then -- 1253
			clearFinishedAutosave(play) -- 1255
		end -- 1255
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1257
		input:consumeEdges() -- 1258
		if act.type == "splashDone" then -- 1258
			fe.menus:resetInput() -- 1260
			fe.screen = "title" -- 1261
		elseif act.type == "continue" then -- 1261
			if continueOfficialStory() == nil then -- 1261
				fe:showToast("读取存档失败", 2.2) -- 1264
			end -- 1264
		elseif act.type == "start" or act.type == "replayStory" then -- 1264
			if clearSessionForRestart() then -- 1264
				enterPlayRoom( -- 1267
					officialStartIndex(), -- 1267
					"official", -- 1267
					true -- 1267
				) -- 1267
			end -- 1267
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1267
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1267
				fe.menus:confirmUnsavedExit(act) -- 1270
			else -- 1270
				enterPlayRoom( -- 1272
					act.roomIndex, -- 1272
					"chapter", -- 1272
					false, -- 1272
					nil, -- 1272
					act.route -- 1272
				) -- 1272
			end -- 1272
		elseif act.type == "openChapters" then -- 1272
			fe.menus:openChapters() -- 1275
			fe.screen = "chapters" -- 1276
		elseif act.type == "openControls" then -- 1276
			fe.menus:resetInput() -- 1278
			fe.screen = "controls" -- 1279
		elseif act.type == "openSaves" then -- 1279
			fe.menus:openSaves(false) -- 1281
			fe.screen = "saves" -- 1282
		elseif act.type == "openSettings" then -- 1282
			fe.menus:openSettings() -- 1284
			fe.screen = "settings" -- 1285
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1285
			if loadOfficialSlot(act.slot) ~= nil then -- 1285
				fe:showToast( -- 1288
					"已读取" .. slotDisplayName(act.slot), -- 1288
					2 -- 1288
				) -- 1288
			else -- 1288
				fe:showToast("读取存档失败", 2.2) -- 1290
			end -- 1290
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1290
			deleteSaveSlotById(act.slot) -- 1293
		elseif act.type == "openHistory" then -- 1293
			fe.menus:openHistory(true) -- 1295
			fe.screen = "history" -- 1296
		elseif act.type == "backEpilogue" then -- 1296
			fe.menus:resetInput() -- 1298
			fe.screen = "epilogue" -- 1299
		elseif act.type == "backTitle" then -- 1299
			fe.menus:resetInput() -- 1301
			fe.screen = "title" -- 1302
		elseif act.type == "backPause" then -- 1302
			fe.menus:resetInput() -- 1304
			fe.screen = "play" -- 1305
		elseif act.type == "quit" then -- 1305
			quitGame() -- 1307
		end -- 1307
		return -- 1309
	end -- 1309
	if play == nil then -- 1309
		ensurePlay() -- 1314
	end -- 1314
	if play == nil then -- 1314
		return -- 1317
	end -- 1317
	local p = play -- 1319
	p.aimX = input.mx -- 1321
	p.aimY = input.my -- 1322
	local zoneTap = input.touchZoneTap -- 1324
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1324
		input.touchZoneTap = "" -- 1325
	end -- 1325
	if not p.paused and zoneTap ~= "" then -- 1325
		if zoneTap == "tactical:use" then -- 1325
			p:useTacticalItem() -- 1330
			input.fire.pressed = false -- 1331
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1331
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1333
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1333
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1335
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1335
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1337
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1337
			fe.roguelikeUi:closeLedger() -- 1339
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1340
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1340
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1342
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1342
			fe:confirmCraftBenchFromTouch(p) -- 1344
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1344
			local cIdx = __TS__ParseInt( -- 1346
				string.sub(zoneTap, 12), -- 1346
				10 -- 1346
			) -- 1346
			if cIdx >= 0 then -- 1346
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1348
			end -- 1348
		end -- 1348
	end -- 1348
	if not p.paused and p.escortFailed then -- 1348
		local deathAction = "" -- 1355
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1355
			deathAction = "retry" -- 1357
		elseif zoneTap == "escort:title" then -- 1357
			deathAction = "title" -- 1359
		else -- 1359
			if input.navLeft or input.navPrevTab then -- 1359
				fe.roguelikeUi.deathSelected = 0 -- 1362
			elseif input.navRight or input.navNextTab then -- 1362
				fe.roguelikeUi.deathSelected = 1 -- 1364
			end -- 1364
			if input.pause.pressed or input.navBack then -- 1364
				deathAction = "title" -- 1367
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1367
				deathAction = "retry" -- 1369
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1369
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1371
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1371
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1374
			end -- 1374
		end -- 1374
		if deathAction == "retry" then -- 1374
			input:consumeEdges() -- 1378
			p:confirmEscortRestart() -- 1379
			applyRoomTransition(p) -- 1380
			return -- 1381
		end -- 1381
		if deathAction == "title" then -- 1381
			input:consumeEdges() -- 1384
			fe.audio:stopRoomTransient() -- 1385
			fe.menus:resetInput() -- 1386
			fe.screen = "title" -- 1387
			input:clearTransient(true) -- 1388
			return -- 1389
		end -- 1389
		input.pause.pressed = false -- 1391
		input.retry.pressed = false -- 1392
		input.fire.pressed = false -- 1393
	end -- 1393
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1393
		clock:reset() -- 1397
		fe:renderPlay( -- 1398
			frameDt, -- 1398
			p, -- 1398
			input, -- 1398
			stageVp.stageW, -- 1398
			stageVp.stageH -- 1398
		) -- 1398
		input:consumeEdges() -- 1399
		return -- 1400
	end -- 1400
	local offers = p:getStoryTalentOffers() -- 1403
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1403
		if fe.hud.talentSelected >= #offers then -- 1403
			fe.hud.talentSelected = 0 -- 1406
		end -- 1406
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1406
			local idx = __TS__ParseInt( -- 1409
				string.sub(zoneTap, 8), -- 1409
				10 -- 1409
			) -- 1409
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1409
				fe.hud.talentSelected = idx -- 1411
				input.fire.pressed = false -- 1412
			end -- 1412
		else -- 1412
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1415
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1418
			if totalDelta ~= 0 then -- 1418
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1420
				input.talentDelta = 0 -- 1421
			end -- 1421
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1421
				p:chooseTalent(fe.hud.talentSelected) -- 1424
				input.talentConfirm = false -- 1425
				input.fire.pressed = false -- 1426
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1426
				input.fire.pressed = false -- 1429
			end -- 1429
		end -- 1429
	end -- 1429
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1429
		if input.navConfirm then -- 1429
			input.interact.pressed = true -- 1437
		end -- 1437
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1439
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1439
			local profileSaved = flushProfile() -- 1441
			if profileSaved then -- 1441
				clearFinishedAutosave(p) -- 1442
			end -- 1442
			fe.audio:stopRoomTransient() -- 1443
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1444
			fe.screen = "epilogue" -- 1448
			input:clearTransient(true) -- 1449
			input:consumeEdges() -- 1450
			return -- 1451
		end -- 1451
	end -- 1451
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1451
		p:closeCraftBench() -- 1456
		input:consumeEdges() -- 1457
		return -- 1458
	end -- 1458
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1458
		input.pause.pressed = true -- 1461
		input.fire.pressed = false -- 1462
		input.fire.held = false -- 1463
		input.uiPressed = false -- 1464
	end -- 1464
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1464
		p.paused = true -- 1467
		p:cancelBottleAim(input) -- 1468
		saveCurrentSession() -- 1469
		fe.menus:openPause() -- 1470
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1471
		input:clearTransient(true) -- 1472
		input:consumeEdges() -- 1473
	end -- 1473
	if p.paused then -- 1473
		clock:reset() -- 1478
		local pauseAct = fe:renderPlay( -- 1479
			frameDt, -- 1479
			p, -- 1479
			input, -- 1479
			stageVp.stageW, -- 1479
			stageVp.stageH -- 1479
		) -- 1479
		input:consumeEdges() -- 1480
		if pauseAct.type == "resume" then -- 1480
			p.paused = false -- 1482
		elseif pauseAct.type == "retry" then -- 1482
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1482
				p:restartEscortRun() -- 1485
				applyRoomTransition(p) -- 1486
			else -- 1486
				ensurePlay({checkpoint = p.checkpoint}) -- 1488
			end -- 1488
		elseif pauseAct.type == "openChapters" then -- 1488
			fe.audio:stopRoomTransient() -- 1491
			fe.audio:setPaused(false) -- 1492
			fe.menus:openChapters(current, p.storyRoute) -- 1493
			fe.screen = "chapters" -- 1494
		elseif pauseAct.type == "toggleFullscreen" then -- 1494
			toggleFullscreen() -- 1496
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1496
			saveToManualSlot(pauseAct.slot) -- 1498
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1498
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1498
				fe:showToast( -- 1501
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1501
					2 -- 1501
				) -- 1501
			else -- 1501
				fe:showToast("读取存档失败", 2.2) -- 1503
			end -- 1503
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1503
			deleteSaveSlotById(pauseAct.slot) -- 1506
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1506
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1506
				fe.menus:confirmUnsavedExit(pauseAct) -- 1509
			elseif pauseAct.type == "quit" then -- 1509
				quitGame(false) -- 1511
			else -- 1511
				fe.menus:refreshSaveSlots() -- 1513
				fe.audio:stopRoomTransient() -- 1514
				trimUnusedCache() -- 1515
				fe.menus:resetInput() -- 1516
				fe.screen = "title" -- 1517
			end -- 1517
		end -- 1517
		return -- 1520
	end -- 1520
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1523
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1524
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1524
		input:consumeEdges() -- 1527
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1527
			p:restartEscortRun() -- 1530
			applyRoomTransition(p) -- 1531
		else -- 1531
			ensurePlay({checkpoint = p.checkpoint}) -- 1534
		end -- 1534
		return -- 1536
	end -- 1536
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1539
	if worldPromptClick == "tap" then -- 1539
		input.interact.pressed = true -- 1541
		input.interact.held = true -- 1542
		input.frameInteractPressed = true -- 1543
		input.fire.pressed = false -- 1544
		input.fire.held = false -- 1545
	elseif worldPromptClick == "hold" then -- 1545
		if input.uiPressed or input.fire.pressed then -- 1545
			input.interact.pressed = true -- 1548
			input.frameInteractPressed = true -- 1549
		end -- 1549
		input.interact.held = true -- 1551
		input.fire.pressed = false -- 1552
		input.fire.held = false -- 1553
	end -- 1553
	local steps = clock:advance(frameDt) -- 1556
	local i = 0 -- 1557
	do -- 1557
		i = 0 -- 1558
		while i < steps do -- 1558
			input:beginStep(i == 0) -- 1559
			p:update(STEP, input) -- 1560
			input:endStep() -- 1561
			if p.wantRoom ~= "" then -- 1561
				break -- 1563
			end -- 1563
			i = i + 1 -- 1558
		end -- 1558
	end -- 1558
	if applyRoomTransition(p) then -- 1558
		return -- 1569
	end -- 1569
	local profileSaved = flushProfileOnFrame() -- 1573
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1573
		runPlaySeconds = runPlaySeconds + math.min( -- 1575
			0.1, -- 1575
			math.max(0, frameDt) -- 1575
		) -- 1575
		autosaveTimer = autosaveTimer + math.min( -- 1576
			0.1, -- 1576
			math.max(0, frameDt) -- 1576
		) -- 1576
		if autosaveCooldown > 0 then -- 1576
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1578
		end -- 1578
	end -- 1578
	if p.run.finished then -- 1578
		if profileSaved then -- 1578
			clearFinishedAutosave(p) -- 1582
		end -- 1582
	elseif p.sessionDirty then -- 1582
		if appClock >= autosaveRetryAt then -- 1582
			saveCurrentSession() -- 1584
		end -- 1584
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1584
		local sig = sessionMilestoneSignature(p) -- 1586
		if lastAutosaveSig == "" then -- 1586
			lastAutosaveSig = sig -- 1588
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1588
			saveCurrentSession() -- 1590
		end -- 1590
	end -- 1590
	fe:renderPlay( -- 1593
		frameDt, -- 1593
		p, -- 1593
		input, -- 1593
		stageVp.stageW, -- 1593
		stageVp.stageH -- 1593
	) -- 1593
end -- 1593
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
			end, -- 655
			onToggleFullscreen = function() -- 658
				toggleFullscreen() -- 659
			end, -- 658
			onKeyDownEvent = function(____, key) -- 661
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 661
					if key == "1" or key == "2" or key == "3" then -- 661
						if input ~= nil then -- 661
							input:requestPickRoom(__TS__Number(key)) -- 664
						end -- 664
						return -- 665
					end -- 665
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 665
						play:toggleArtifactWeapon() -- 668
						return -- 669
					end -- 669
				end -- 669
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 672
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 672
					fe.menus:onKeyEvent(key) -- 674
				end -- 674
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 674
					if key == "E" then -- 674
						input.interact.pressed = true -- 678
					elseif key == "Space" then -- 678
						input.jump.pressed = true -- 680
					elseif key == "Escape" then -- 680
						input.pause.pressed = true -- 682
					end -- 682
				end -- 682
			end -- 661
		} -- 661
	) -- 661
	parent:gslot( -- 689
		"AppChange", -- 689
		function(settingName) -- 689
			if settingName == "Size" then -- 689
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 691
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 692
				if curW > 0 and curH > 0 then -- 692
					viewW = curW -- 694
					viewH = curH -- 695
					applySize() -- 696
				end -- 696
				if input ~= nil and isDesktopNative() then -- 696
					pendingWinSizeSaveTimer = 0.45 -- 699
				end -- 699
				return -- 701
			end -- 701
			if input == nil or not isDesktopNative() then -- 701
				return -- 704
			end -- 704
			if settingName == "FullScreen" then -- 704
				do -- 704
					pcall(function() -- 704
						input.settings.fullscreen = App.fullScreen -- 708
						saveControlSettings(input.settings) -- 709
					end) -- 709
				end -- 709
			end -- 709
		end -- 689
	) -- 689
	parent:gslot( -- 717
		"AppEvent", -- 717
		function(eventType, payload) -- 717
			if eventType == "BackButton" then -- 717
				handleBackButton() -- 719
				return -- 720
			end -- 720
			if eventType == "LowMemory" then -- 720
				trimUnusedCache() -- 723
				return -- 724
			end -- 724
			if eventType == "WindowClose" then -- 724
				handleWindowClose(type(payload) == "number" and payload or nil) -- 727
				return -- 728
			end -- 728
			if eventType == "Quit" or eventType == "Shutdown" then -- 728
				flushProfile() -- 731
				saveCurrentSession() -- 732
				if input ~= nil then -- 732
					input:clearTransient(false) -- 733
				end -- 733
				return -- 734
			end -- 734
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 734
				windowFocused = false -- 737
				flushProfile() -- 738
				saveCurrentSession() -- 739
				if input ~= nil then -- 739
					input:clearTransient(true) -- 740
				end -- 740
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 740
					play.paused = true -- 742
					play:cancelBottleAim(input) -- 743
					fe.menus:openPause() -- 744
				end -- 744
				if fe ~= nil then -- 744
					fe.audio:setPaused(true) -- 747
				end -- 747
				syncPowerMode() -- 749
				return -- 750
			end -- 750
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 750
				windowFocused = true -- 753
				if fe ~= nil then -- 753
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 755
					fe.audio:setPaused(paused) -- 756
				end -- 756
				syncPowerMode() -- 758
				if isMobilePlatform() then -- 758
					safeProbeTimer = 0 -- 760
					refreshViewportIfSafeChanged() -- 761
				end -- 761
			end -- 761
		end -- 717
	) -- 717
	viewW = View.size.width -- 766
	viewH = View.size.height -- 767
	applySize() -- 768
	local reg = _G.package.loaded -- 771
	reg["watch.input"] = input -- 772
	reg["watch.touch"] = input:getTouchRouter() -- 773
	reg["watch.gamepad"] = input:getGamepadRouter() -- 774
	reg["watch.fe"] = { -- 775
		setScreen = function(sc) -- 776
			if fe == nil then -- 776
				return -- 778
			end -- 778
			clock:reset() -- 780
			fe.screen = sc -- 781
			if sc == "splash" then -- 781
				fe.menus:resetSplash() -- 783
			elseif sc == "chapters" then -- 783
				fe.menus:openChapters() -- 785
			elseif sc == "epilogue" then -- 785
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 787
			elseif sc == "history" then -- 787
				fe.menus:openHistory(false) -- 792
			else -- 792
				fe.menus:resetInput() -- 794
			end -- 794
			if sc == "play" then -- 794
				ensurePlay() -- 797
			end -- 797
		end, -- 776
		jumpRoom = function(keyOrIdx) -- 800
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 801
			if idx >= 0 and idx < #ROOMS then -- 801
				enterPlayRoom(idx, "debug") -- 803
			end -- 803
		end, -- 800
		getPlay = function() return play end, -- 806
		getFrontend = function() return fe end, -- 807
		startStory = function(seed) -- 809
			enterPlayRoom( -- 810
				officialStartIndex(), -- 810
				"official", -- 810
				true, -- 810
				seed -- 810
			) -- 810
			return play -- 811
		end, -- 809
		previewChapter = function(idx, routeOrSeed, seed) -- 814
			enterPlayRoom( -- 815
				idx, -- 815
				"chapter", -- 815
				false, -- 815
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 815
				type(routeOrSeed) == "string" and routeOrSeed or nil -- 816
			) -- 816
			return play -- 817
		end, -- 814
		getStoryRun = function() return storyRun end, -- 819
		getProfilePending = function() return profilePending() end, -- 820
		flushProfileNow = function() return flushProfile() end, -- 821
		getProfile = function() return profile end, -- 823
		getProfileStatus = function() return profileStatus end, -- 824
		getProfileDetail = function() return profileDetail end, -- 825
		useTestSave = function(name) -- 826
			setSaveFile(name) -- 827
			setSessionFile(name == "" and "" or name .. ".session") -- 828
			clearProfilePending() -- 829
			local loaded = loadSave() -- 830
			profile = loaded.state -- 831
			profileStatus = loaded.status -- 832
			profileDetail = loaded.detail -- 833
			if fe ~= nil then -- 833
				fe.menus:refreshSaveSlots() -- 834
			end -- 834
		end, -- 826
		useTestSession = function(name) -- 836
			setSessionFile(name) -- 837
			if fe ~= nil then -- 837
				fe.menus:refreshSaveSlots() -- 838
			end -- 838
		end, -- 836
		getSessionFile = getSessionFile, -- 840
		hasSessionSave = hasSessionSave, -- 841
		saveSessionNow = function() return saveCurrentSession() end, -- 842
		clearSessionNow = function() -- 843
			local ok = clearSession() -- 844
			if fe ~= nil then -- 844
				fe.menus:refreshSaveSlots() -- 845
			end -- 845
			return ok -- 846
		end, -- 843
		continueStory = function() return continueOfficialStory() end, -- 848
		listSaveSlots = function() return listSaveSlots() end, -- 849
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 850
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 851
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 852
		canSaveSession = function() return canSaveSession() end, -- 853
		saveNow = function() return saveSave(profile) end, -- 854
		getSaveFile = getSaveFile, -- 855
		isRelease = function() return isReleaseBuild() end, -- 856
		getReleaseVersion = function() -- 857
			local ____opt_57 = getReleaseConfig() -- 857
			return ____opt_57 and ____opt_57.version or "dev" -- 857
		end, -- 857
		toggleFullscreen = function() return toggleFullscreen() end, -- 858
		quitGame = function() return quitGame() end, -- 859
		handleBackButton = function() return handleBackButton() end, -- 860
		getViewport = function() return stageVp end, -- 861
		getTargetId = function() return getActiveTarget().id end, -- 862
		getTouchController = function() return input and input:getTouchControls() end, -- 863
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 864
		getGamepad = function() return input and input:getGamepadRouter() end, -- 865
		setGamepadSim = function(state) -- 866
			if input ~= nil then -- 866
				input:setGamepadSim(state) -- 867
			end -- 867
		end, -- 866
		injectTouch = function(phase, id, x, y, fromMouse) -- 869
			if input ~= nil then -- 869
				input:injectTouch( -- 870
					phase, -- 870
					id, -- 870
					x, -- 870
					y, -- 870
					fromMouse -- 870
				) -- 870
			end -- 870
		end, -- 869
		injectMouseEvent = function(phase, x, y, button) -- 872
			if input ~= nil then -- 872
				input:injectMouseEvent(phase, x, y, button) -- 873
			end -- 873
		end, -- 872
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 875
		setInputMode = function(m) -- 876
			if input ~= nil then -- 876
				input:setInputMode(m) -- 877
			end -- 877
		end, -- 876
		setModePref = function(pref) -- 879
			if input ~= nil then -- 879
				input:setModePref(pref) -- 880
			end -- 880
		end, -- 879
		applyViewportForTest = function(w, h) -- 882
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 882
				testViewportOverride = {w = w, h = h} -- 884
				viewW = w -- 885
				viewH = h -- 886
			else -- 886
				testViewportOverride = nil -- 888
				viewW = View.size.width -- 889
				viewH = View.size.height -- 890
			end -- 890
			applySize() -- 892
			return stageVp -- 893
		end, -- 882
		getToast = function() return fe and fe:getToastText() or "" end -- 895
	} -- 895
	if startScreen == "play" then -- 895
		ensurePlay() -- 899
	end -- 899
	parent:schedule(function(frameDt) -- 902
		tick(frameDt) -- 903
		return false -- 904
	end) -- 902
end -- 603
return ____exports -- 603
