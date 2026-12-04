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
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 552
				cur.player.depth = math.max( -- 554
					cur.room.depth.min, -- 554
					math.min(cur.room.depth.max, s.playerDepth) -- 554
				) -- 554
			end -- 554
			if cur.room.key == "tower" and cur.player.y < TOWER_DESK.h and overlapsDepth(cur.player.depth, TOWER_DESK.depth, ACTOR_DEPTH_HALF) then -- 554
				local deskLeft = cur.ox + TOWER_DESK.x -- 559
				local half = cur.player.w / 2 -- 560
				if cur.player.x + half > deskLeft and cur.player.x - half < deskLeft + TOWER_DESK.w then -- 560
					cur.player.x = deskLeft - half -- 562
				end -- 562
			end -- 562
			if cur.room.key == "village" then -- 562
				local p = cur.player -- 567
				for ____, wall in ipairs(CULVERT_WALLS) do -- 568
					local left = cur.ox + wall.x -- 569
					if p.x + p.w / 2 > left and p.x - p.w / 2 < left + wall.w and p.y < wall.y + wall.h and p.y + p.h > wall.y and overlapsDepth(p.depth, wall.depth, ACTOR_DEPTH_HALF) then -- 569
						p.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 573
						break -- 574
					end -- 574
				end -- 574
			end -- 574
		end -- 574
		if cur.room.key == "gate" then -- 574
			cur:restoreGateSession(s) -- 580
		end -- 580
		if cur.room.key == "village" then -- 580
			if s.hasBottle == true then -- 580
				cur.hasBottle = true -- 583
			end -- 583
			if s.villagePassed == true then -- 583
				cur.passed = true -- 584
			end -- 584
		end -- 584
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 584
			cur.phase = "prologue-wake" -- 593
		end -- 593
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 593
			cur.carryOn = true -- 597
			storyRun.story.carry = true -- 598
		end -- 598
	end -- 598
	return play -- 601
end -- 601
function flushProfile() -- 935
	local cur = play -- 936
	if cur ~= nil and cur.archiveDirty then -- 936
		cur.archiveDirty = false -- 938
		markProfilePending(profile) -- 939
	end -- 939
	local ok = flushSaveProfile() -- 941
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 942
	if not ok and cur ~= nil then -- 942
		cur.archiveDirty = true -- 944
	end -- 944
	if fe ~= nil then -- 944
		fe.menus:setArchiveState(profile) -- 946
	end -- 946
	return ok -- 947
end -- 947
function flushProfileOnFrame() -- 950
	if profilePending() and appClock < profileRetryAt then -- 950
		return false -- 951
	end -- 951
	return flushProfile() -- 952
end -- 952
function clearFinishedAutosave(p) -- 955
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 955
		return -- 957
	end -- 957
	if hasSessionSave() then -- 957
		if not clearSession() then -- 957
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 960
			return -- 961
		end -- 961
		if fe ~= nil then -- 961
			fe.menus:refreshSaveSlots() -- 963
		end -- 963
	end -- 963
	finishedAutosaveRetryAt = nil -- 965
end -- 965
function officialStartIndex() -- 969
	local mp = profile.museumPhase -- 970
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 971
	return inMuseum and math.max( -- 972
		0, -- 972
		roomIndexByKey("museum") -- 972
	) or 0 -- 972
end -- 972
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 975
	if roomKey == "gate" then -- 975
		if gatePreset == "injured" then -- 975
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 985
		end -- 985
		return -- 987
	end -- 987
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 987
		targetRun.story.route = "child" -- 991
		targetRun.story.settled = true -- 992
		targetRun.story.countTick = 1440 -- 993
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 993
		targetRun.story.route = "soldier" -- 996
		targetRun.story.settled = true -- 997
		targetRun.joined = true -- 998
		targetRun.story.handDone = true -- 999
		targetRun.story.tied = true -- 1000
		local ____targetRun_story_83 = targetRun.story -- 1001
		targetRun.story.maxHpAtGate = 3 -- 1001
		____targetRun_story_83.hpAtGate = 3 -- 1001
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1001
			targetRun.story.carry = true -- 1003
		end -- 1003
		if roomKey == "escort4" or roomKey == "escort5" then -- 1003
			targetRun.inventory.wood = 2 -- 1006
			targetRun.inventory.bell = 1 -- 1007
		end -- 1007
		if roomKey == "escort3" then -- 1007
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1010
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1011
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1012
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1013
		end -- 1013
	end -- 1013
end -- 975
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset) -- 1018
	if source == nil then -- 1018
		source = "debug" -- 1020
	end -- 1020
	if fresh == nil then -- 1020
		fresh = false -- 1021
	end -- 1021
	current = idx -- 1026
	clock:reset() -- 1027
	if fe ~= nil then -- 1027
		fe.screen = "play" -- 1029
	end -- 1029
	play = nil -- 1031
	if fresh or source == "chapter" or storyRun == nil then -- 1031
		storyRun = createRun( -- 1034
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1034
			source, -- 1034
			profile -- 1034
		) -- 1034
		if fresh or source == "official" then -- 1034
			autosaveRetryAt = 0 -- 1036
			autosaveCooldown = 0 -- 1037
			runPlaySeconds = 0 -- 1038
			autosaveTimer = 0 -- 1039
			lastAutosaveSig = "" -- 1040
		end -- 1040
		if source == "chapter" then -- 1040
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1043
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1044
		end -- 1044
	else -- 1044
		storyRun.source = source -- 1047
	end -- 1047
	ensurePlay() -- 1049
	local firstPlay = play -- 1051
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 1051
		firstPlay.phase = "prologue-wake" -- 1054
	end -- 1054
	flushProfile() -- 1056
end -- 1056
function applySize() -- 1059
	if root == nil then -- 1059
		return -- 1061
	end -- 1061
	root.size = Size(viewW, viewH) -- 1063
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1064
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1065
	lastSafeSig = safeSigOf(stageVp.safe) -- 1066
	if input ~= nil then -- 1066
		input:setStageViewport(stageVp) -- 1068
	end -- 1068
	if fe ~= nil then -- 1068
		fe:setStagePlacement(stageVp) -- 1071
	end -- 1071
end -- 1071
function syncFrameAdapters(frameDt) -- 1075
	if input == nil then -- 1075
		return -- 1077
	end -- 1077
	local target = input.target -- 1079
	if not target.supportsTouch and not target.supportsGamepad then -- 1079
		return -- 1081
	end -- 1081
	local p = play -- 1083
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1084
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1085
		p, -- 1087
		stageVp.stageW, -- 1087
		stageVp.stageH, -- 1087
		input:isTouchMode() -- 1087
	) or ({}) -- 1087
	local isFs = false -- 1090
	if target:canToggleFullscreen() then -- 1090
		do -- 1090
			local function ____catch() -- 1090
				isFs = false -- 1095
			end -- 1095
			local ____try = pcall(function() -- 1095
				isFs = App.fullScreen -- 1093
			end) -- 1093
			if not ____try then -- 1093
				____catch() -- 1093
			end -- 1093
		end -- 1093
	end -- 1093
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1098
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait -- 1100
	local hudPauseBox = isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1101
	local ____input_117 = input -- 1106
	local ____input_syncFrame_118 = input.syncFrame -- 1106
	local ____stageVp_109 = stageVp -- 1107
	local ____temp_110 = fe ~= nil and fe.screen or "title" -- 1109
	local ____storyRun_111 = storyRun -- 1111
	local ____isPlayMode_88 -- 1112
	if isPlayMode then -- 1112
		____isPlayMode_88 = fe and fe.cam -- 1112
	else -- 1112
		____isPlayMode_88 = nil -- 1112
	end -- 1112
	local ____input_112 = input -- 1113
	local ____temp_89 -- 1114
	if fe ~= nil then -- 1114
		____temp_89 = fe.contract:isAssistHintsEnabled() -- 1114
	else -- 1114
		____temp_89 = true -- 1114
	end -- 1114
	local ____temp_90 -- 1115
	if fe ~= nil then -- 1115
		____temp_90 = fe.audio:isAllMuted() -- 1115
	else -- 1115
		____temp_90 = false -- 1115
	end -- 1115
	local ____isFs_113 = isFs -- 1116
	local ____storyTalentBoxes_114 = storyTalentBoxes -- 1117
	local ____temp_91 -- 1118
	if p and fe then -- 1118
		____temp_91 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1118
	else -- 1118
		____temp_91 = nil -- 1118
	end -- 1118
	local ____temp_115 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1119
	local ____temp_116 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1120
	local ____p_reloadOpen_100 -- 1121
	if p and p.reloadOpen then -- 1121
		____p_reloadOpen_100 = fe and fe:getReloadWheelLayout() -- 1121
	else -- 1121
		____p_reloadOpen_100 = nil -- 1121
	end -- 1121
	local ____p_craftBench_active_105 -- 1122
	if p and p.craftBench.active then -- 1122
		____p_craftBench_active_105 = fe and fe:getCraftBenchSelectedIndex() -- 1122
	else -- 1122
		____p_craftBench_active_105 = nil -- 1122
	end -- 1122
	local ____temp_108 = fe and fe.roguelikeUi:isLedgerOpen() -- 1123
	if ____temp_108 == nil then -- 1123
		____temp_108 = false -- 1123
	end -- 1123
	____input_syncFrame_118(____input_117, { -- 1106
		viewport = ____stageVp_109, -- 1107
		mode = 1, -- 1108
		screen = ____temp_110, -- 1109
		play = p, -- 1110
		run = ____storyRun_111, -- 1111
		cam = ____isPlayMode_88, -- 1112
		input = ____input_112, -- 1113
		assistHintsEnabled = ____temp_89, -- 1114
		isMuted = ____temp_90, -- 1115
		isFullscreen = ____isFs_113, -- 1116
		storyTalentBoxes = ____storyTalentBoxes_114, -- 1117
		escortDeathBoxes = ____temp_91, -- 1118
		ledgerBox = ____temp_115, -- 1119
		talentToggleBox = ____temp_116, -- 1120
		reloadWheelLayout = ____p_reloadOpen_100, -- 1121
		craftSelectedIdx = ____p_craftBench_active_105, -- 1122
		ledgerOpen = ____temp_108, -- 1123
		settingsOpen = settingsOpen, -- 1124
		hudPauseBox = hudPauseBox, -- 1125
		dt = frameDt -- 1126
	}) -- 1126
end -- 1126
function renderTouchOverlay() -- 1130
	if input ~= nil then -- 1130
		input:renderOverlay() -- 1131
	end -- 1131
end -- 1131
function tick(frameDt) -- 1134
	appClock = appClock + math.min( -- 1135
		0.05, -- 1135
		math.max(0, frameDt) -- 1135
	) -- 1135
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1136
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1137
	if w ~= viewW or h ~= viewH then -- 1137
		viewW = w -- 1139
		viewH = h -- 1140
		applySize() -- 1141
	elseif isMobilePlatform() then -- 1141
		safeProbeTimer = safeProbeTimer + math.min( -- 1144
			0.1, -- 1144
			math.max(0, frameDt) -- 1144
		) -- 1144
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1144
			safeProbeTimer = 0 -- 1146
			refreshViewportIfSafeChanged() -- 1147
		end -- 1147
	end -- 1147
	if input == nil then -- 1147
		return -- 1151
	end -- 1151
	local prevInputMode = input.inputMode -- 1153
	syncFrameAdapters(frameDt) -- 1154
	input:update(frameDt) -- 1155
	if input.inputMode ~= prevInputMode then -- 1155
		syncFrameAdapters(0) -- 1158
	end -- 1158
	if input.userInteracted then -- 1158
		onFirstUserGesture() -- 1162
	end -- 1162
	if pendingWinSizeSaveTimer > 0 then -- 1162
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1165
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1165
			do -- 1165
				pcall(function() -- 1165
					if not App.fullScreen then -- 1165
						local ws = App.winSize -- 1169
						if ws.width >= 640 and ws.height >= 360 then -- 1169
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1171
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1172
							saveControlSettings(input.settings) -- 1173
						end -- 1173
					end -- 1173
				end) -- 1173
			end -- 1173
		end -- 1173
	end -- 1173
	if input.muteTogglePressed and fe ~= nil then -- 1173
		input.muteTogglePressed = false -- 1182
		local muted = fe.audio:toggleAllMuted() -- 1183
		input.settings.muted = muted -- 1184
		saveControlSettings(input.settings) -- 1185
	end -- 1185
	if input.fullscreenTogglePressed then -- 1185
		input.fullscreenTogglePressed = false -- 1188
		toggleFullscreen() -- 1189
	end -- 1189
	syncPowerMode() -- 1191
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1191
		startupNoticeShown = true -- 1193
		local rel = getReleaseConfig() -- 1194
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1194
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1196
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1196
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1198
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1198
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1200
		end -- 1200
	end -- 1200
	if input.artifactTogglePressed then -- 1200
		input.artifactTogglePressed = false -- 1204
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1204
			play:toggleArtifactWeapon() -- 1207
		end -- 1207
	end -- 1207
	if input.bottleCanceled and play ~= nil then -- 1207
		input.bottleCanceled = false -- 1211
		play:cancelBottleAim(input) -- 1212
	end -- 1212
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1212
		if fe:canPickStoryTalent(play) then -- 1212
			play:chooseTalent(input.pickRoom - 1) -- 1219
		end -- 1219
	end -- 1219
	input.pickRoom = 0 -- 1222
	tickFrontend(frameDt) -- 1223
	renderTouchOverlay() -- 1224
end -- 1224
function registerPlay() -- 1228
	local reg = _G.package.loaded -- 1229
	reg["watch.play"] = play -- 1230
	reg["watch.room"] = ROOMS[current + 1].key -- 1231
end -- 1231
function ensurePlay(resume) -- 1235
	if storyRun == nil then -- 1235
		storyRun = createRun(20261124, "debug", profile) -- 1239
	end -- 1239
	finishedAutosaveRetryAt = 0 -- 1241
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1242
	registerPlay() -- 1243
	clock:reset() -- 1244
	if fe ~= nil then -- 1244
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1246
	end -- 1246
end -- 1246
function applyRoomTransition(p) -- 1251
	if p.wantRoom == "" then -- 1251
		return false -- 1253
	end -- 1253
	local key = p.wantRoom -- 1255
	p.wantRoom = "" -- 1256
	local idx = roomIndexByKey(key) -- 1257
	if idx < 0 then -- 1257
		return false -- 1259
	end -- 1259
	local profileSaved = flushProfile() -- 1264
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1264
		p.restartStory = false -- 1266
		if fe ~= nil then -- 1266
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1268
			fe.screen = "epilogue" -- 1269
		end -- 1269
		if input ~= nil then -- 1269
			input:clearTransient(true) -- 1271
		end -- 1271
		return true -- 1272
	end -- 1272
	local leaving = p:drainEvents() -- 1274
	if p.restartStory then -- 1274
		local nextSource = storyRun and storyRun.source or "debug" -- 1276
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1277
		storyRun = createRun(nextSeed, nextSource, profile) -- 1278
	end -- 1278
	current = idx -- 1280
	trimUnusedCache() -- 1281
	ensurePlay() -- 1282
	local fresh = play -- 1283
	if fresh ~= nil then -- 1283
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1283
			fresh.phase = "prologue-wake" -- 1286
		end -- 1286
		fresh:adoptEvents(leaving) -- 1288
	end -- 1288
	if not p.restartStory then -- 1288
		saveCurrentSession() -- 1291
	end -- 1291
	clock:reset() -- 1293
	return true -- 1294
end -- 1294
function tickFrontend(frameDt) -- 1297
	if fe == nil or input == nil then -- 1297
		return -- 1299
	end -- 1299
	if fe.screen ~= "play" then -- 1299
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1304
		local ____profilePending_result_131 -- 1305
		if profilePending() then -- 1305
			____profilePending_result_131 = flushProfileOnFrame() -- 1305
		else -- 1305
			____profilePending_result_131 = retryCleanup -- 1305
		end -- 1305
		local resumeCleanup = ____profilePending_result_131 -- 1305
		if resumeCleanup and play ~= nil then -- 1305
			clearFinishedAutosave(play) -- 1307
		end -- 1307
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1309
		input:consumeEdges() -- 1310
		if act.type == "splashDone" then -- 1310
			fe.menus:resetInput() -- 1312
			fe.screen = "title" -- 1313
		elseif act.type == "continue" then -- 1313
			if continueOfficialStory() == nil then -- 1313
				fe:showToast("读取存档失败", 2.2) -- 1316
			end -- 1316
		elseif act.type == "start" or act.type == "replayStory" then -- 1316
			if clearSessionForRestart() then -- 1316
				enterPlayRoom( -- 1319
					officialStartIndex(), -- 1319
					"official", -- 1319
					true -- 1319
				) -- 1319
			end -- 1319
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1319
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1319
				fe.menus:confirmUnsavedExit(act) -- 1322
			else -- 1322
				enterPlayRoom( -- 1324
					act.roomIndex, -- 1324
					"chapter", -- 1324
					false, -- 1324
					nil, -- 1324
					act.route, -- 1324
					act.gatePreset -- 1324
				) -- 1324
			end -- 1324
		elseif act.type == "openChapters" then -- 1324
			fe.menus:setArchiveState(profile) -- 1327
			fe.menus:refreshSaveSlots() -- 1328
			fe.menus:openChapters() -- 1329
			fe.screen = "chapters" -- 1330
		elseif act.type == "openControls" then -- 1330
			fe.menus:resetInput() -- 1332
			fe.screen = "controls" -- 1333
		elseif act.type == "openSaves" then -- 1333
			fe.menus:openSaves(false) -- 1335
			fe.screen = "saves" -- 1336
		elseif act.type == "openSettings" then -- 1336
			fe.menus:openSettings() -- 1338
			fe.screen = "settings" -- 1339
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1339
			if loadOfficialSlot(act.slot) ~= nil then -- 1339
				fe:showToast( -- 1342
					"已读取" .. slotDisplayName(act.slot), -- 1342
					2 -- 1342
				) -- 1342
			else -- 1342
				fe:showToast("读取存档失败", 2.2) -- 1344
			end -- 1344
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1344
			deleteSaveSlotById(act.slot) -- 1347
		elseif act.type == "openHistory" then -- 1347
			fe.menus:openHistory(true) -- 1349
			fe.screen = "history" -- 1350
		elseif act.type == "backEpilogue" then -- 1350
			fe.menus:resetInput() -- 1352
			fe.screen = "epilogue" -- 1353
		elseif act.type == "backTitle" then -- 1353
			fe.menus:resetInput() -- 1355
			fe.screen = "title" -- 1356
		elseif act.type == "backPause" then -- 1356
			fe.menus:resetInput() -- 1358
			fe.screen = "play" -- 1359
		elseif act.type == "quit" then -- 1359
			quitGame() -- 1361
		end -- 1361
		return -- 1363
	end -- 1363
	if play == nil then -- 1363
		ensurePlay() -- 1368
	end -- 1368
	if play == nil then -- 1368
		return -- 1371
	end -- 1371
	local p = play -- 1373
	p.aimX = input.mx -- 1375
	p.aimY = input.my -- 1376
	local zoneTap = input.touchZoneTap -- 1378
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1378
		input.touchZoneTap = "" -- 1379
	end -- 1379
	if not p.paused and zoneTap ~= "" then -- 1379
		if zoneTap == "tactical:use" then -- 1379
			p:useTacticalItem() -- 1384
			input.fire.pressed = false -- 1385
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1385
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1387
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1387
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1389
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1389
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1391
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1391
			fe.roguelikeUi:closeLedger() -- 1393
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1394
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1394
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1396
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1396
			fe:confirmCraftBenchFromTouch(p) -- 1398
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1398
			local cIdx = __TS__ParseInt( -- 1400
				string.sub(zoneTap, 12), -- 1400
				10 -- 1400
			) -- 1400
			if cIdx >= 0 then -- 1400
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1402
			end -- 1402
		end -- 1402
	end -- 1402
	if not p.paused and p.escortFailed then -- 1402
		local deathAction = "" -- 1409
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1409
			deathAction = "retry" -- 1411
		elseif zoneTap == "escort:title" then -- 1411
			deathAction = "title" -- 1413
		else -- 1413
			if input.navLeft or input.navPrevTab then -- 1413
				fe.roguelikeUi.deathSelected = 0 -- 1416
			elseif input.navRight or input.navNextTab then -- 1416
				fe.roguelikeUi.deathSelected = 1 -- 1418
			end -- 1418
			if input.pause.pressed or input.navBack then -- 1418
				deathAction = "title" -- 1421
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1421
				deathAction = "retry" -- 1423
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1423
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1425
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1425
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1428
			end -- 1428
		end -- 1428
		if deathAction == "retry" then -- 1428
			input:consumeEdges() -- 1432
			p:confirmEscortRestart() -- 1433
			applyRoomTransition(p) -- 1434
			return -- 1435
		end -- 1435
		if deathAction == "title" then -- 1435
			input:consumeEdges() -- 1438
			fe.audio:stopRoomTransient() -- 1439
			fe.menus:resetInput() -- 1440
			fe.screen = "title" -- 1441
			input:clearTransient(true) -- 1442
			return -- 1443
		end -- 1443
		input.pause.pressed = false -- 1445
		input.retry.pressed = false -- 1446
		input.fire.pressed = false -- 1447
	end -- 1447
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1447
		clock:reset() -- 1451
		fe:renderPlay( -- 1452
			frameDt, -- 1452
			p, -- 1452
			input, -- 1452
			stageVp.stageW, -- 1452
			stageVp.stageH -- 1452
		) -- 1452
		input:consumeEdges() -- 1453
		return -- 1454
	end -- 1454
	local offers = p:getStoryTalentOffers() -- 1457
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1457
		if fe.hud.talentSelected >= #offers then -- 1457
			fe.hud.talentSelected = 0 -- 1460
		end -- 1460
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1460
			local idx = __TS__ParseInt( -- 1463
				string.sub(zoneTap, 8), -- 1463
				10 -- 1463
			) -- 1463
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1463
				fe.hud.talentSelected = idx -- 1465
				input.fire.pressed = false -- 1466
			end -- 1466
		else -- 1466
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1469
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1472
			if totalDelta ~= 0 then -- 1472
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1474
				input.talentDelta = 0 -- 1475
			end -- 1475
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1475
				p:chooseTalent(fe.hud.talentSelected) -- 1478
				input.talentConfirm = false -- 1479
				input.fire.pressed = false -- 1480
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1480
				input.fire.pressed = false -- 1483
			end -- 1483
		end -- 1483
	end -- 1483
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1483
		if input.navConfirm then -- 1483
			input.interact.pressed = true -- 1491
		end -- 1491
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1493
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1493
			local profileSaved = flushProfile() -- 1495
			if profileSaved then -- 1495
				clearFinishedAutosave(p) -- 1496
			end -- 1496
			fe.audio:stopRoomTransient() -- 1497
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1498
			fe.screen = "epilogue" -- 1502
			input:clearTransient(true) -- 1503
			input:consumeEdges() -- 1504
			return -- 1505
		end -- 1505
	end -- 1505
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1505
		p:closeCraftBench() -- 1510
		input:consumeEdges() -- 1511
		return -- 1512
	end -- 1512
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1512
		input.pause.pressed = true -- 1515
		input.fire.pressed = false -- 1516
		input.fire.held = false -- 1517
		input.uiPressed = false -- 1518
	end -- 1518
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1518
		p.paused = true -- 1521
		p:cancelBottleAim(input) -- 1522
		saveCurrentSession() -- 1523
		fe.menus:openPause() -- 1524
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1525
		input:clearTransient(true) -- 1526
		input:consumeEdges() -- 1527
	end -- 1527
	if p.paused then -- 1527
		clock:reset() -- 1532
		local pauseAct = fe:renderPlay( -- 1533
			frameDt, -- 1533
			p, -- 1533
			input, -- 1533
			stageVp.stageW, -- 1533
			stageVp.stageH -- 1533
		) -- 1533
		input:consumeEdges() -- 1534
		if pauseAct.type == "resume" then -- 1534
			p.paused = false -- 1536
		elseif pauseAct.type == "retry" then -- 1536
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1536
				p:restartEscortRun() -- 1539
				applyRoomTransition(p) -- 1540
			else -- 1540
				ensurePlay({checkpoint = p.checkpoint}) -- 1542
			end -- 1542
		elseif pauseAct.type == "openChapters" then -- 1542
			fe.audio:stopRoomTransient() -- 1545
			fe.audio:setPaused(false) -- 1546
			fe.menus:setArchiveState(profile) -- 1547
			fe.menus:refreshSaveSlots() -- 1548
			fe.menus:openChapters(current, p.storyRoute) -- 1549
			fe.screen = "chapters" -- 1550
		elseif pauseAct.type == "toggleFullscreen" then -- 1550
			toggleFullscreen() -- 1552
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1552
			saveToManualSlot(pauseAct.slot) -- 1554
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1554
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1554
				fe:showToast( -- 1557
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1557
					2 -- 1557
				) -- 1557
			else -- 1557
				fe:showToast("读取存档失败", 2.2) -- 1559
			end -- 1559
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1559
			deleteSaveSlotById(pauseAct.slot) -- 1562
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1562
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1562
				fe.menus:confirmUnsavedExit(pauseAct) -- 1565
			elseif pauseAct.type == "quit" then -- 1565
				quitGame(false) -- 1567
			else -- 1567
				fe.menus:refreshSaveSlots() -- 1569
				fe.audio:stopRoomTransient() -- 1570
				trimUnusedCache() -- 1571
				fe.menus:resetInput() -- 1572
				fe.screen = "title" -- 1573
			end -- 1573
		end -- 1573
		return -- 1576
	end -- 1576
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1579
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1580
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1580
		input:consumeEdges() -- 1583
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1583
			p:restartEscortRun() -- 1586
			applyRoomTransition(p) -- 1587
		else -- 1587
			ensurePlay({checkpoint = p.checkpoint}) -- 1590
		end -- 1590
		return -- 1592
	end -- 1592
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1595
	if worldPromptClick == "tap" then -- 1595
		input.interact.pressed = true -- 1597
		input.interact.held = true -- 1598
		input.frameInteractPressed = true -- 1599
		input.fire.pressed = false -- 1600
		input.fire.held = false -- 1601
	elseif worldPromptClick == "hold" then -- 1601
		if input.uiPressed or input.fire.pressed then -- 1601
			input.interact.pressed = true -- 1604
			input.frameInteractPressed = true -- 1605
		end -- 1605
		input.interact.held = true -- 1607
		input.fire.pressed = false -- 1608
		input.fire.held = false -- 1609
	end -- 1609
	local steps = clock:advance(frameDt) -- 1612
	local i = 0 -- 1613
	do -- 1613
		i = 0 -- 1614
		while i < steps do -- 1614
			input:beginStep(i == 0) -- 1615
			p:update(STEP, input) -- 1616
			input:endStep() -- 1617
			if p.wantRoom ~= "" then -- 1617
				break -- 1619
			end -- 1619
			i = i + 1 -- 1614
		end -- 1614
	end -- 1614
	if applyRoomTransition(p) then -- 1614
		return -- 1625
	end -- 1625
	local profileSaved = flushProfileOnFrame() -- 1629
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1629
		runPlaySeconds = runPlaySeconds + math.min( -- 1631
			0.1, -- 1631
			math.max(0, frameDt) -- 1631
		) -- 1631
		autosaveTimer = autosaveTimer + math.min( -- 1632
			0.1, -- 1632
			math.max(0, frameDt) -- 1632
		) -- 1632
		if autosaveCooldown > 0 then -- 1632
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1634
		end -- 1634
	end -- 1634
	if p.run.finished then -- 1634
		if profileSaved then -- 1634
			clearFinishedAutosave(p) -- 1638
		end -- 1638
	elseif p.sessionDirty then -- 1638
		if appClock >= autosaveRetryAt then -- 1638
			saveCurrentSession() -- 1640
		end -- 1640
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1640
		local sig = sessionMilestoneSignature(p) -- 1642
		if lastAutosaveSig == "" then -- 1642
			lastAutosaveSig = sig -- 1644
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1644
			saveCurrentSession() -- 1646
		end -- 1646
	end -- 1646
	fe:renderPlay( -- 1649
		frameDt, -- 1649
		p, -- 1649
		input, -- 1649
		stageVp.stageW, -- 1649
		stageVp.stageH -- 1649
	) -- 1649
end -- 1649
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
	if startScreen == "splash" then -- 614
		fe.menus:resetSplash() -- 616
	end -- 616
	fe.menus:setArchiveState(profile) -- 618
	fe.menus:refreshSaveSlots() -- 619
	fe:setVisible(true) -- 620
	input = __TS__New(Input) -- 622
	fe.audio:applyUserVolumes(input.settings) -- 623
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 624
	if input.settings.muted then -- 624
		fe.audio:setAllMuted(true) -- 626
	end -- 626
	fe.menus.onToggleFullscreen = function() -- 628
		toggleFullscreen() -- 629
	end -- 628
	fe.menus.onViewportSettingsChanged = function() -- 631
		applySize() -- 632
	end -- 631
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 631
		do -- 631
			pcall(function() -- 631
				if input.settings.fullscreen then -- 631
					if not App.fullScreen then -- 631
						App.fullScreen = true -- 639
					end -- 639
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 639
					local curSize = App.winSize -- 642
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 642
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
				if input == nil then -- 663
					return -- 665
				end -- 665
				local kbmActive = input:isKbmMode() -- 667
				local modeLocked = input:isModeLocked() -- 668
				local allowKbmGameplay = kbmActive or not modeLocked -- 669
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 670
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 671
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 671
					if not allowKbmGameplay then -- 671
						return -- 676
					end -- 676
					if key == "1" or key == "2" or key == "3" then -- 676
						input:requestPickRoom(__TS__Number(key)) -- 679
						return -- 680
					end -- 680
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 680
						play:toggleArtifactWeapon() -- 683
						return -- 684
					end -- 684
				end -- 684
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 684
					if allowKbmGameplay then -- 684
						fe.menus:onKeyEvent(key) -- 689
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 689
						fe.menus:onKeyEvent(key) -- 694
					end -- 694
				end -- 694
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 694
					if key == "E" then -- 694
						input.interact.pressed = true -- 699
					elseif key == "Space" then -- 699
						input.jump.pressed = true -- 701
					elseif key == "Escape" then -- 701
						input.pause.pressed = true -- 703
					end -- 703
				end -- 703
			end -- 663
		} -- 663
	) -- 663
	parent:gslot( -- 710
		"AppChange", -- 710
		function(settingName) -- 710
			if settingName == "Size" then -- 710
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 712
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 713
				if curW > 0 and curH > 0 then -- 713
					viewW = curW -- 715
					viewH = curH -- 716
					applySize() -- 717
				end -- 717
				if input ~= nil and isDesktopNative() then -- 717
					pendingWinSizeSaveTimer = 0.45 -- 720
				end -- 720
				return -- 722
			end -- 722
			if input == nil or not isDesktopNative() then -- 722
				return -- 725
			end -- 725
			if settingName == "FullScreen" then -- 725
				do -- 725
					pcall(function() -- 725
						input.settings.fullscreen = App.fullScreen -- 729
						saveControlSettings(input.settings) -- 730
					end) -- 730
				end -- 730
			end -- 730
		end -- 710
	) -- 710
	parent:gslot( -- 738
		"AppEvent", -- 738
		function(eventType, payload) -- 738
			if eventType == "BackButton" then -- 738
				handleBackButton() -- 740
				return -- 741
			end -- 741
			if eventType == "LowMemory" then -- 741
				trimUnusedCache() -- 744
				return -- 745
			end -- 745
			if eventType == "WindowClose" then -- 745
				handleWindowClose(type(payload) == "number" and payload or nil) -- 748
				return -- 749
			end -- 749
			if eventType == "Quit" or eventType == "Shutdown" then -- 749
				flushProfile() -- 752
				saveCurrentSession() -- 753
				if input ~= nil then -- 753
					input:clearTransient(false) -- 754
				end -- 754
				return -- 755
			end -- 755
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 755
				windowFocused = false -- 758
				flushProfile() -- 759
				saveCurrentSession() -- 760
				if input ~= nil then -- 760
					input:clearTransient(true) -- 761
				end -- 761
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 761
					play.paused = true -- 763
					play:cancelBottleAim(input) -- 764
					fe.menus:openPause() -- 765
				end -- 765
				if fe ~= nil then -- 765
					fe.audio:setPaused(true) -- 768
				end -- 768
				syncPowerMode() -- 770
				return -- 771
			end -- 771
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 771
				windowFocused = true -- 774
				if fe ~= nil then -- 774
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 776
					fe.audio:setPaused(paused) -- 777
				end -- 777
				syncPowerMode() -- 779
				if isMobilePlatform() then -- 779
					safeProbeTimer = 0 -- 781
					refreshViewportIfSafeChanged() -- 782
				end -- 782
			end -- 782
		end -- 738
	) -- 738
	viewW = View.size.width -- 787
	viewH = View.size.height -- 788
	applySize() -- 789
	local reg = _G.package.loaded -- 792
	reg["watch.input"] = input -- 793
	reg["watch.touch"] = input:getTouchRouter() -- 794
	reg["watch.gamepad"] = input:getGamepadRouter() -- 795
	reg["watch.fe"] = { -- 796
		setScreen = function(sc) -- 797
			if fe == nil then -- 797
				return -- 799
			end -- 799
			clock:reset() -- 801
			fe.screen = sc -- 802
			if sc == "splash" then -- 802
				fe.menus:resetSplash() -- 804
			elseif sc == "chapters" then -- 804
				fe.menus:setArchiveState(profile) -- 806
				fe.menus:openChapters() -- 807
			elseif sc == "epilogue" then -- 807
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 809
			elseif sc == "history" then -- 809
				fe.menus:openHistory(false) -- 814
			else -- 814
				fe.menus:resetInput() -- 816
			end -- 816
			if sc == "play" then -- 816
				ensurePlay() -- 819
			end -- 819
		end, -- 797
		jumpRoom = function(keyOrIdx) -- 822
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 823
			if idx >= 0 and idx < #ROOMS then -- 823
				enterPlayRoom(idx, "debug") -- 825
			end -- 825
		end, -- 822
		getPlay = function() return play end, -- 828
		getFrontend = function() return fe end, -- 829
		startStory = function(seed) -- 831
			enterPlayRoom( -- 832
				officialStartIndex(), -- 832
				"official", -- 832
				true, -- 832
				seed -- 832
			) -- 832
			return play -- 833
		end, -- 831
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 836
			enterPlayRoom( -- 837
				idx, -- 837
				"chapter", -- 837
				false, -- 837
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 837
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 838
				gatePreset -- 838
			) -- 838
			return play -- 839
		end, -- 836
		getStoryRun = function() return storyRun end, -- 841
		getProfilePending = function() return profilePending() end, -- 842
		flushProfileNow = function() return flushProfile() end, -- 843
		getProfile = function() return profile end, -- 845
		getProfileStatus = function() return profileStatus end, -- 846
		getProfileDetail = function() return profileDetail end, -- 847
		useTestSave = function(name) -- 848
			setSaveFile(name) -- 849
			setSessionFile(name == "" and "" or name .. ".session") -- 850
			clearProfilePending() -- 851
			local loaded = loadSave() -- 852
			profile = loaded.state -- 853
			profileStatus = loaded.status -- 854
			profileDetail = loaded.detail -- 855
			if fe ~= nil then -- 855
				fe.menus:setArchiveState(profile) -- 856
			end -- 856
			if fe ~= nil then -- 856
				fe.menus:refreshSaveSlots() -- 857
			end -- 857
		end, -- 848
		useTestSession = function(name) -- 859
			setSessionFile(name) -- 860
			if fe ~= nil then -- 860
				fe.menus:refreshSaveSlots() -- 861
			end -- 861
		end, -- 859
		getSessionFile = getSessionFile, -- 863
		hasSessionSave = hasSessionSave, -- 864
		saveSessionNow = function() return saveCurrentSession() end, -- 865
		clearSessionNow = function() -- 866
			local ok = clearSession() -- 867
			if fe ~= nil then -- 867
				fe.menus:refreshSaveSlots() -- 868
			end -- 868
			return ok -- 869
		end, -- 866
		continueStory = function() return continueOfficialStory() end, -- 871
		listSaveSlots = function() return listSaveSlots() end, -- 872
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 873
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 874
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 875
		canSaveSession = function() return canSaveSession() end, -- 876
		saveNow = function() return saveSave(profile) end, -- 877
		getSaveFile = getSaveFile, -- 878
		isRelease = function() return isReleaseBuild() end, -- 879
		getReleaseVersion = function() -- 880
			local ____opt_57 = getReleaseConfig() -- 880
			return ____opt_57 and ____opt_57.version or "dev" -- 880
		end, -- 880
		toggleFullscreen = function() return toggleFullscreen() end, -- 881
		quitGame = function() return quitGame() end, -- 882
		handleBackButton = function() return handleBackButton() end, -- 883
		getViewport = function() return stageVp end, -- 884
		getTargetId = function() return getActiveTarget().id end, -- 885
		getTouchController = function() return input and input:getTouchControls() end, -- 886
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 887
		getGamepad = function() return input and input:getGamepadRouter() end, -- 888
		setGamepadSim = function(state) -- 889
			if input ~= nil then -- 889
				input:setGamepadSim(state) -- 890
			end -- 890
		end, -- 889
		injectTouch = function(phase, id, x, y, fromMouse) -- 892
			if input ~= nil then -- 892
				input:injectTouch( -- 893
					phase, -- 893
					id, -- 893
					x, -- 893
					y, -- 893
					fromMouse -- 893
				) -- 893
			end -- 893
		end, -- 892
		injectMouseEvent = function(phase, x, y, button) -- 895
			if input ~= nil then -- 895
				input:injectMouseEvent(phase, x, y, button) -- 896
			end -- 896
		end, -- 895
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 898
		setInputMode = function(m) -- 899
			if input ~= nil then -- 899
				input:setInputMode(m) -- 900
			end -- 900
		end, -- 899
		setModePref = function(pref) -- 902
			if input ~= nil then -- 902
				input:setModePref(pref) -- 903
			end -- 903
		end, -- 902
		applyViewportForTest = function(w, h) -- 905
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 905
				testViewportOverride = {w = w, h = h} -- 907
				viewW = w -- 908
				viewH = h -- 909
			else -- 909
				testViewportOverride = nil -- 911
				viewW = View.size.width -- 912
				viewH = View.size.height -- 913
			end -- 913
			applySize() -- 915
			return stageVp -- 916
		end, -- 905
		getToast = function() return fe and fe:getToastText() or "" end -- 918
	} -- 918
	if startScreen == "play" then -- 918
		ensurePlay() -- 922
	end -- 922
	parent:schedule(function(frameDt) -- 925
		tick(frameDt) -- 926
		return false -- 927
	end) -- 925
end -- 604
return ____exports -- 604