-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, startTutorialStage, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown, lastSafeSig, safeProbeTimer -- 1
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
end -- 73
function refreshViewportIfSafeChanged() -- 79
	if root == nil or viewW <= 0 or viewH <= 0 then -- 79
		return -- 81
	end -- 81
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 83
	local sig = safeSigOf(probe.safe) -- 84
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 84
		applySize() -- 92
	end -- 92
end -- 92
function randomRunSeed() -- 96
	return math.max( -- 97
		1, -- 97
		math.floor(math.abs(App.rand)) % 2147483646 -- 97
	) -- 97
end -- 97
function syncPowerMode() -- 104
	if not isDesktopNative() then -- 104
		return -- 106
	end -- 106
	local wantIdle = not windowFocused -- 109
	if lastAppliedIdle == wantIdle then -- 109
		return -- 111
	end -- 111
	lastAppliedIdle = wantIdle -- 113
	do -- 113
		pcall(function() -- 113
			App.idled = wantIdle -- 115
		end) -- 115
	end -- 115
end -- 115
function onFirstUserGesture() -- 121
	if audioUnlocked or fe == nil then -- 121
		return -- 123
	end -- 123
	audioUnlocked = true -- 125
	fe.audio:unlockAndResyncAfterGesture() -- 126
end -- 126
function toggleFullscreen() -- 129
	if not canToggleFullscreen() then -- 129
		return false -- 131
	end -- 131
	do -- 131
		local function ____catch() -- 131
			return true, false -- 142
		end -- 142
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 142
			local next = not App.fullScreen -- 134
			App.fullScreen = next -- 135
			if input ~= nil then -- 135
				input.settings.fullscreen = next -- 137
				saveControlSettings(input.settings) -- 138
			end -- 138
			return true, next -- 140
		end) -- 140
		if not ____try then -- 140
			____hasReturned, ____returnValue = ____catch() -- 140
		end -- 140
		if ____hasReturned then -- 140
			return ____returnValue -- 133
		end -- 133
	end -- 133
end -- 133
function slotDisplayName(slot) -- 146
	if slot == "auto" then -- 146
		return "自动存档" -- 147
	end -- 147
	if slot == 1 then -- 147
		return "档案一" -- 148
	end -- 148
	if slot == 2 then -- 148
		return "档案二" -- 149
	end -- 149
	return "档案三" -- 150
end -- 150
function quitGame(saveBeforeQuit) -- 153
	if saveBeforeQuit == nil then -- 153
		saveBeforeQuit = true -- 153
	end -- 153
	flushProfile() -- 154
	if saveBeforeQuit then -- 154
		saveCurrentSession() -- 155
	end -- 155
	if input ~= nil and isDesktopNative() then -- 155
		do -- 155
			pcall(function() -- 155
				input.settings.fullscreen = App.fullScreen -- 158
				if not App.fullScreen then -- 158
					local ws = App.winSize -- 160
					if ws.width >= 640 and ws.height >= 360 then -- 160
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 162
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 163
					end -- 163
				end -- 163
				saveControlSettings(input.settings) -- 166
			end) -- 166
		end -- 166
	end -- 166
	if input ~= nil then -- 166
		input:clearTransient(false) -- 171
	end -- 171
	if fe ~= nil then -- 171
		fe.audio:stopRoomTransient() -- 173
	end -- 173
	if not canQuitApp() then -- 173
		current = 0 -- 177
		play = nil -- 178
		clock:reset() -- 179
		if fe ~= nil then -- 179
			fe.audio:stopRoomTransient() -- 181
			fe.screen = "title" -- 182
			fe.menus:resetInput() -- 183
		end -- 183
		return -- 185
	end -- 185
	App:shutdown() -- 187
end -- 187
function canSaveSession() -- 304
	if fe == nil or play == nil or storyRun == nil then -- 304
		return false -- 306
	end -- 306
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 308
	if fe.screen ~= "play" and not pausedChapters then -- 308
		return false -- 310
	end -- 310
	if storyRun.source ~= "official" or play.run.source ~= "official" or play.run.finished then -- 310
		return false -- 313
	end -- 313
	if play.room.key == "tutorial" or play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 313
		return false -- 316
	end -- 316
	return true -- 318
end -- 318
function clearSessionForRestart(profileSaved) -- 322
	if profileSaved == nil then -- 322
		profileSaved = flushProfile() -- 322
	end -- 322
	if not profileSaved then -- 322
		if fe ~= nil then -- 322
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 324
		end -- 324
		return false -- 325
	end -- 325
	if not clearSession() then -- 325
		if fe ~= nil then -- 325
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 328
		end -- 328
		return false -- 329
	end -- 329
	if fe ~= nil then -- 329
		fe.menus:refreshSaveSlots() -- 331
	end -- 331
	return true -- 332
end -- 332
function exportSessionWithMeta() -- 335
	if play == nil then -- 335
		return nil -- 337
	end -- 337
	local snap = play:exportSession() -- 339
	snap.savedAt = nowUnixSeconds() -- 340
	snap.playSeconds = math.max( -- 341
		0, -- 341
		math.floor(runPlaySeconds) -- 341
	) -- 341
	return snap -- 342
end -- 342
function sessionMilestoneSignature(p) -- 345
	local inv = p.run.inventory -- 346
	local takenCount = 0 -- 347
	for k in pairs(p.run.taken) do -- 348
		if p.run.taken[k] == true then -- 348
			takenCount = takenCount + 1 -- 349
		end -- 349
	end -- 349
	local segCount = 0 -- 351
	for k in pairs(p.run.story.segments) do -- 352
		if p.run.story.segments[k] == true then -- 352
			segCount = segCount + 1 -- 353
		end -- 353
	end -- 353
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 355
end -- 355
function saveCurrentSession() -- 368
	if not canSaveSession() or play == nil then -- 368
		return false -- 370
	end -- 370
	local snap = exportSessionWithMeta() -- 372
	if snap == nil then -- 372
		return false -- 374
	end -- 374
	local ok = saveSession(snap) -- 376
	play.sessionDirty = not ok -- 377
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 378
	if ok then -- 378
		autosaveTimer = 0 -- 380
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 381
		lastAutosaveSig = sessionMilestoneSignature(play) -- 382
	end -- 382
	if fe ~= nil then -- 382
		fe.menus:refreshSaveSlots() -- 384
	end -- 384
	return ok -- 385
end -- 385
function saveToManualSlot(slot) -- 388
	if not canSaveSession() or play == nil then -- 388
		if fe ~= nil then -- 388
			fe:showToast("当前段落无法手动存档", 2) -- 390
		end -- 390
		return false -- 391
	end -- 391
	local snap = exportSessionWithMeta() -- 393
	if snap == nil then -- 393
		return false -- 395
	end -- 395
	local ok = saveSlot(slot, snap) -- 397
	if fe ~= nil then -- 397
		fe.menus:refreshSaveSlots() -- 398
	end -- 398
	if ok then -- 398
		if fe ~= nil then -- 398
			fe:showToast( -- 400
				"已保存至" .. slotDisplayName(slot), -- 400
				2 -- 400
			) -- 400
		end -- 400
	else -- 400
		if fe ~= nil then -- 400
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 402
		end -- 402
	end -- 402
	return ok -- 404
end -- 404
function deleteSaveSlotById(slot) -- 407
	local ok = deleteSlot(slot) -- 408
	if fe ~= nil then -- 408
		fe.menus:refreshSaveSlots() -- 409
	end -- 409
	if fe ~= nil then -- 409
		fe:showToast( -- 410
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 410
			2 -- 410
		) -- 410
	end -- 410
	return ok -- 411
end -- 411
function continueOfficialStory() -- 414
	return loadOfficialSlot("auto") -- 415
end -- 415
function loadOfficialSlot(slot) -- 418
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 418
		play:confirmEscortRestart() -- 421
		applyRoomTransition(play) -- 422
		if fe ~= nil then -- 422
			fe.screen = "play" -- 423
		end -- 423
		return play -- 424
	end -- 424
	local res = loadSlot(slot) -- 426
	if res.status ~= "ok" or res.state == nil then -- 426
		if fe ~= nil then -- 426
			fe.menus:refreshSaveSlots() -- 428
		end -- 428
		return nil -- 429
	end -- 429
	local s = res.state -- 431
	local idx = roomIndexByKey(s.roomKey) -- 432
	if idx < 0 then -- 432
		return nil -- 434
	end -- 434
	autosaveRetryAt = 0 -- 436
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 437
	autosaveTimer = 0 -- 438
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 439
	lastAutosaveSig = "" -- 440
	storyRun = createRun(s.seed, "official", profile) -- 441
	storyRun.checkpoint = s.checkpoint -- 442
	storyRun.story.route = s.route -- 443
	storyRun.story.hp = s.hp -- 444
	storyRun.story.maxHp = s.maxHp -- 445
	storyRun.story.hpAtGate = s.hpAtGate -- 446
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 447
	storyRun.story.settled = s.settled -- 448
	storyRun.story.phase = s.phase -- 449
	storyRun.story.countTick = s.countTick -- 450
	storyRun.story.phaseTick = s.phaseTick -- 451
	storyRun.story.handTicks = s.handTicks -- 452
	storyRun.story.handDone = s.handDone -- 453
	storyRun.story.lineSaid = s.lineSaid -- 454
	storyRun.story.tied = s.tied -- 455
	storyRun.story.carry = s.carry -- 456
	storyRun.story.escortDone = s.escortDone -- 457
	storyRun.story.craftedWeapon = s.craftedWeapon -- 458
	storyRun.story.equippedWeapon = s.equippedWeapon -- 459
	storyRun.inventory.wood = s.wood -- 460
	storyRun.inventory.bell = s.bell -- 461
	storyRun.inventory.scrap = s.scrap -- 462
	storyRun.inventory.wedge = s.wedge -- 463
	storyRun.inventory.ammo = s.ammo -- 464
	storyRun.inventory.shield = s.shield -- 465
	storyRun.inventory.pass = s.pass -- 466
	storyRun.inventory.quickbelt = s.quickbelt -- 467
	local k = 0 -- 468
	do -- 468
		k = 0 -- 469
		while k < #s.taken do -- 469
			storyRun.taken[s.taken[k + 1]] = true -- 470
			k = k + 1 -- 469
		end -- 469
	end -- 469
	do -- 469
		k = 0 -- 472
		while k < #s.segments do -- 472
			storyRun.story.segments[s.segments[k + 1]] = true -- 473
			k = k + 1 -- 472
		end -- 472
	end -- 472
	if s.campaignRoute ~= nil then -- 472
		storyRun.route = s.campaignRoute -- 476
	end -- 476
	if s.joined ~= nil then -- 476
		storyRun.joined = s.joined -- 479
	end -- 479
	if s.c1Latch ~= nil then -- 479
		storyRun.c1Latch = s.c1Latch -- 482
	end -- 482
	if s.c2Latch ~= nil then -- 482
		storyRun.c2Latch = s.c2Latch -- 485
	end -- 485
	if s.props ~= nil then -- 485
		do -- 485
			k = 0 -- 488
			while k < #s.props do -- 488
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 489
				local pid = parts[1] -- 490
				if pid ~= nil and pid ~= "" then -- 490
					local ____storyRun_props_40 = storyRun.props -- 492
					local ____temp_36 -- 493
					if parts[2] == nil then -- 493
						____temp_36 = true -- 493
					else -- 493
						____temp_36 = parts[2] == "1" -- 493
					end -- 493
					local ____temp_38 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 494
					local ____temp_39 = parts[4] == "1" -- 495
					local ____temp_37 -- 496
					if parts[5] == "1" then -- 496
						____temp_37 = true -- 496
					else -- 496
						____temp_37 = nil -- 496
					end -- 496
					____storyRun_props_40[pid] = {broken = ____temp_36, hp = ____temp_38, wedge = ____temp_39, revealed = ____temp_37} -- 492
				end -- 492
				k = k + 1 -- 488
			end -- 488
		end -- 488
	end -- 488
	local stTalents = createStoryTalents(s.seed) -- 501
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 501
		stTalents.randomState = s.talentSeed -- 503
	end -- 503
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 503
		stTalents.attempt = s.escortAttempt -- 506
	end -- 506
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 506
		stTalents.variant = s.escortVariant -- 509
	end -- 509
	stTalents.deferred = s.talentDeferred == true -- 511
	stTalents.room = s.talentRoom or "" -- 512
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 512
		do -- 512
			k = 0 -- 514
			while k < #s.talentRanks do -- 514
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 515
				local ____temp_41 -- 516
				if parts[1] ~= nil then -- 516
					____temp_41 = normalizeLegacyTalent(parts[1]) -- 516
				else -- 516
					____temp_41 = nil -- 516
				end -- 516
				local norm = ____temp_41 -- 516
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 517
				if norm ~= nil and rk > 0 then -- 517
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 519
				end -- 519
				k = k + 1 -- 514
			end -- 514
		end -- 514
	else -- 514
		stTalents.ranks.vitality = s.talentVitality or 0 -- 524
		stTalents.ranks.focus = s.talentReload or 0 -- 525
		stTalents.ranks.guard = s.talentGuard or 0 -- 526
		stTalents.ranks.salvage = s.talentCraft or 0 -- 527
	end -- 527
	if s.talentOffers ~= nil then -- 527
		do -- 527
			k = 0 -- 530
			while k < #s.talentOffers do -- 530
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 531
				if norm ~= nil then -- 531
					local ____stTalents_offers_42 = stTalents.offers -- 531
					____stTalents_offers_42[#____stTalents_offers_42 + 1] = norm -- 533
				end -- 533
				k = k + 1 -- 530
			end -- 530
		end -- 530
	end -- 530
	storyRun.story.talents = stTalents -- 537
	current = idx -- 538
	clock:reset() -- 539
	if fe ~= nil then -- 539
		fe.screen = "play" -- 541
	end -- 541
	play = nil -- 543
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 544
	local cur = play -- 545
	if cur ~= nil then -- 545
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 545
			cur.cartAxle = s.cartAxle -- 548
			cur.cartDocked = s.cartDocked -- 549
		end -- 549
		if s.playerX ~= nil and s.playerX >= 0 then -- 549
			cur.player.x = math.max( -- 552
				cur.room.minX + 16, -- 552
				math.min(cur.room.maxX - 16, s.playerX) -- 552
			) -- 552
			cur.player.y = math.max(0, s.playerY or 0) -- 553
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 553
				cur.player.depth = math.max( -- 555
					cur.room.depth.min, -- 555
					math.min(cur.room.depth.max, s.playerDepth) -- 555
				) -- 555
			end -- 555
			if cur.room.key == "tower" and cur.player.y < TOWER_DESK.h and overlapsDepth(cur.player.depth, TOWER_DESK.depth, ACTOR_DEPTH_HALF) then -- 555
				local deskLeft = cur.ox + TOWER_DESK.x -- 560
				local half = cur.player.w / 2 -- 561
				if cur.player.x + half > deskLeft and cur.player.x - half < deskLeft + TOWER_DESK.w then -- 561
					cur.player.x = deskLeft - half -- 563
				end -- 563
			end -- 563
			if cur.room.key == "village" then -- 563
				local p = cur.player -- 568
				for ____, wall in ipairs(CULVERT_WALLS) do -- 569
					local left = cur.ox + wall.x -- 570
					if p.x + p.w / 2 > left and p.x - p.w / 2 < left + wall.w and p.y < wall.y + wall.h and p.y + p.h > wall.y and overlapsDepth(p.depth, wall.depth, ACTOR_DEPTH_HALF) then -- 570
						p.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 574
						break -- 575
					end -- 575
				end -- 575
			end -- 575
		end -- 575
		if cur.room.key == "gate" then -- 575
			cur:restoreGateSession(s) -- 581
		end -- 581
		if cur.room.key == "village" then -- 581
			if s.hasBottle == true then -- 581
				cur.hasBottle = true -- 584
			end -- 584
			if s.villagePassed == true then -- 584
				cur.passed = true -- 585
			end -- 585
		end -- 585
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 585
			cur.phase = "prologue-wake" -- 594
		end -- 594
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 594
			cur.carryOn = true -- 598
			storyRun.story.carry = true -- 599
		end -- 599
	end -- 599
	return play -- 602
end -- 602
function flushProfile() -- 938
	local cur = play -- 939
	if cur ~= nil and cur.archiveDirty then -- 939
		cur.archiveDirty = false -- 941
		markProfilePending(profile) -- 942
	end -- 942
	local ok = flushSaveProfile() -- 944
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 945
	if not ok and cur ~= nil then -- 945
		cur.archiveDirty = true -- 947
	end -- 947
	if fe ~= nil then -- 947
		fe.menus:setArchiveState(profile) -- 949
	end -- 949
	return ok -- 950
end -- 950
function flushProfileOnFrame() -- 953
	if profilePending() and appClock < profileRetryAt then -- 953
		return false -- 954
	end -- 954
	return flushProfile() -- 955
end -- 955
function clearFinishedAutosave(p) -- 958
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 958
		return -- 960
	end -- 960
	if hasSessionSave() then -- 960
		if not clearSession() then -- 960
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 963
			return -- 964
		end -- 964
		if fe ~= nil then -- 964
			fe.menus:refreshSaveSlots() -- 966
		end -- 966
	end -- 966
	finishedAutosaveRetryAt = nil -- 968
end -- 968
function officialStartIndex() -- 972
	local mp = profile.museumPhase -- 973
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 974
	return inMuseum and math.max( -- 975
		0, -- 975
		roomIndexByKey("museum") -- 975
	) or 0 -- 975
end -- 975
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 978
	if roomKey == "gate" then -- 978
		if gatePreset == "injured" then -- 978
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 988
		end -- 988
		return -- 990
	end -- 990
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 990
		targetRun.story.route = "child" -- 994
		targetRun.story.settled = true -- 995
		targetRun.story.countTick = 1440 -- 996
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 996
		targetRun.story.route = "soldier" -- 999
		targetRun.story.settled = true -- 1000
		targetRun.joined = true -- 1001
		targetRun.story.handDone = true -- 1002
		targetRun.story.tied = true -- 1003
		local ____targetRun_story_83 = targetRun.story -- 1004
		targetRun.story.maxHpAtGate = 3 -- 1004
		____targetRun_story_83.hpAtGate = 3 -- 1004
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1004
			targetRun.story.carry = true -- 1006
		end -- 1006
		if roomKey == "escort4" or roomKey == "escort5" then -- 1006
			targetRun.inventory.wood = 2 -- 1009
			targetRun.inventory.bell = 1 -- 1010
		end -- 1010
		if roomKey == "escort3" then -- 1010
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1013
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1014
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1015
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1016
		end -- 1016
	end -- 1016
end -- 978
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset) -- 1021
	if source == nil then -- 1021
		source = "debug" -- 1023
	end -- 1023
	if fresh == nil then -- 1023
		fresh = false -- 1024
	end -- 1024
	current = idx -- 1029
	clock:reset() -- 1030
	if fe ~= nil then -- 1030
		fe.screen = "play" -- 1032
	end -- 1032
	play = nil -- 1034
	if fresh or source == "chapter" or storyRun == nil then -- 1034
		storyRun = createRun( -- 1037
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1037
			source, -- 1037
			profile -- 1037
		) -- 1037
		if fresh or source == "official" then -- 1037
			autosaveRetryAt = 0 -- 1039
			autosaveCooldown = 0 -- 1040
			runPlaySeconds = 0 -- 1041
			autosaveTimer = 0 -- 1042
			lastAutosaveSig = "" -- 1043
		end -- 1043
		if source == "chapter" then -- 1043
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1046
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1047
		end -- 1047
	else -- 1047
		storyRun.source = source -- 1050
	end -- 1050
	ensurePlay() -- 1052
	local firstPlay = play -- 1054
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 1054
		firstPlay.phase = "prologue-wake" -- 1057
	end -- 1057
	flushProfile() -- 1059
end -- 1059
function startTutorialStage() -- 1063
	clock:reset() -- 1064
	if fe ~= nil then -- 1064
		fe.screen = "play" -- 1066
	end -- 1066
	local tutRun = createRun( -- 1068
		20261204, -- 1068
		"tutorial", -- 1068
		createArchive() -- 1068
	) -- 1068
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1069
	local reg = _G.package.loaded -- 1070
	reg["watch.play"] = play -- 1071
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1072
	if fe ~= nil then -- 1072
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1074
	end -- 1074
	return play -- 1076
end -- 1076
function applySize() -- 1079
	if root == nil then -- 1079
		return -- 1081
	end -- 1081
	root.size = Size(viewW, viewH) -- 1083
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1084
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1085
	lastSafeSig = safeSigOf(stageVp.safe) -- 1086
	if input ~= nil then -- 1086
		input:setStageViewport(stageVp) -- 1088
	end -- 1088
	if fe ~= nil then -- 1088
		fe:setStagePlacement(stageVp) -- 1091
	end -- 1091
end -- 1091
function syncFrameAdapters(frameDt) -- 1095
	if input == nil then -- 1095
		return -- 1097
	end -- 1097
	local target = input.target -- 1099
	if not target.supportsTouch and not target.supportsGamepad then -- 1099
		return -- 1101
	end -- 1101
	local p = play -- 1103
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1104
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1105
		p, -- 1107
		stageVp.stageW, -- 1107
		stageVp.stageH, -- 1107
		input:isTouchMode() -- 1107
	) or ({}) -- 1107
	local isFs = false -- 1110
	if target:canToggleFullscreen() then -- 1110
		do -- 1110
			local function ____catch() -- 1110
				isFs = false -- 1115
			end -- 1115
			local ____try = pcall(function() -- 1115
				isFs = App.fullScreen -- 1113
			end) -- 1113
			if not ____try then -- 1113
				____catch() -- 1113
			end -- 1113
		end -- 1113
	end -- 1113
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1118
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait -- 1120
	local hudPauseBox = isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1121
	local ____input_117 = input -- 1126
	local ____input_syncFrame_118 = input.syncFrame -- 1126
	local ____stageVp_109 = stageVp -- 1127
	local ____temp_110 = fe ~= nil and fe.screen or "title" -- 1129
	local ____storyRun_111 = storyRun -- 1131
	local ____isPlayMode_88 -- 1132
	if isPlayMode then -- 1132
		____isPlayMode_88 = fe and fe.cam -- 1132
	else -- 1132
		____isPlayMode_88 = nil -- 1132
	end -- 1132
	local ____input_112 = input -- 1133
	local ____temp_89 -- 1134
	if fe ~= nil then -- 1134
		____temp_89 = fe.contract:isAssistHintsEnabled() -- 1134
	else -- 1134
		____temp_89 = true -- 1134
	end -- 1134
	local ____temp_90 -- 1135
	if fe ~= nil then -- 1135
		____temp_90 = fe.audio:isAllMuted() -- 1135
	else -- 1135
		____temp_90 = false -- 1135
	end -- 1135
	local ____isFs_113 = isFs -- 1136
	local ____storyTalentBoxes_114 = storyTalentBoxes -- 1137
	local ____temp_91 -- 1138
	if p and fe then -- 1138
		____temp_91 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1138
	else -- 1138
		____temp_91 = nil -- 1138
	end -- 1138
	local ____temp_115 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1139
	local ____temp_116 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1140
	local ____p_reloadOpen_100 -- 1141
	if p and p.reloadOpen then -- 1141
		____p_reloadOpen_100 = fe and fe:getReloadWheelLayout() -- 1141
	else -- 1141
		____p_reloadOpen_100 = nil -- 1141
	end -- 1141
	local ____p_craftBench_active_105 -- 1142
	if p and p.craftBench.active then -- 1142
		____p_craftBench_active_105 = fe and fe:getCraftBenchSelectedIndex() -- 1142
	else -- 1142
		____p_craftBench_active_105 = nil -- 1142
	end -- 1142
	local ____temp_108 = fe and fe.roguelikeUi:isLedgerOpen() -- 1143
	if ____temp_108 == nil then -- 1143
		____temp_108 = false -- 1143
	end -- 1143
	____input_syncFrame_118(____input_117, { -- 1126
		viewport = ____stageVp_109, -- 1127
		mode = 1, -- 1128
		screen = ____temp_110, -- 1129
		play = p, -- 1130
		run = ____storyRun_111, -- 1131
		cam = ____isPlayMode_88, -- 1132
		input = ____input_112, -- 1133
		assistHintsEnabled = ____temp_89, -- 1134
		isMuted = ____temp_90, -- 1135
		isFullscreen = ____isFs_113, -- 1136
		storyTalentBoxes = ____storyTalentBoxes_114, -- 1137
		escortDeathBoxes = ____temp_91, -- 1138
		ledgerBox = ____temp_115, -- 1139
		talentToggleBox = ____temp_116, -- 1140
		reloadWheelLayout = ____p_reloadOpen_100, -- 1141
		craftSelectedIdx = ____p_craftBench_active_105, -- 1142
		ledgerOpen = ____temp_108, -- 1143
		settingsOpen = settingsOpen, -- 1144
		hudPauseBox = hudPauseBox, -- 1145
		dt = frameDt -- 1146
	}) -- 1146
end -- 1146
function renderTouchOverlay() -- 1150
	if input ~= nil then -- 1150
		input:renderOverlay() -- 1151
	end -- 1151
end -- 1151
function tick(frameDt) -- 1154
	appClock = appClock + math.min( -- 1155
		0.05, -- 1155
		math.max(0, frameDt) -- 1155
	) -- 1155
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1156
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1157
	if w ~= viewW or h ~= viewH then -- 1157
		viewW = w -- 1159
		viewH = h -- 1160
		applySize() -- 1161
	elseif isMobilePlatform() then -- 1161
		safeProbeTimer = safeProbeTimer + math.min( -- 1164
			0.1, -- 1164
			math.max(0, frameDt) -- 1164
		) -- 1164
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1164
			safeProbeTimer = 0 -- 1166
			refreshViewportIfSafeChanged() -- 1167
		end -- 1167
	end -- 1167
	if input == nil then -- 1167
		return -- 1171
	end -- 1171
	local prevInputMode = input.inputMode -- 1173
	syncFrameAdapters(frameDt) -- 1174
	input:update(frameDt) -- 1175
	if input.inputMode ~= prevInputMode then -- 1175
		syncFrameAdapters(0) -- 1178
	end -- 1178
	if input.userInteracted then -- 1178
		onFirstUserGesture() -- 1182
	end -- 1182
	if pendingWinSizeSaveTimer > 0 then -- 1182
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1185
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1185
			do -- 1185
				pcall(function() -- 1185
					if not App.fullScreen then -- 1185
						local ws = App.winSize -- 1189
						if ws.width >= 640 and ws.height >= 360 then -- 1189
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1191
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1192
							saveControlSettings(input.settings) -- 1193
						end -- 1193
					end -- 1193
				end) -- 1193
			end -- 1193
		end -- 1193
	end -- 1193
	if input.muteTogglePressed and fe ~= nil then -- 1193
		input.muteTogglePressed = false -- 1202
		local muted = fe.audio:toggleAllMuted() -- 1203
		input.settings.muted = muted -- 1204
		saveControlSettings(input.settings) -- 1205
	end -- 1205
	if input.fullscreenTogglePressed then -- 1205
		input.fullscreenTogglePressed = false -- 1208
		toggleFullscreen() -- 1209
	end -- 1209
	syncPowerMode() -- 1211
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1211
		startupNoticeShown = true -- 1213
		local rel = getReleaseConfig() -- 1214
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1214
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1216
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1216
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1218
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1218
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1220
		end -- 1220
	end -- 1220
	if input.artifactTogglePressed then -- 1220
		input.artifactTogglePressed = false -- 1224
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1224
			play:toggleArtifactWeapon() -- 1227
		end -- 1227
	end -- 1227
	if input.bottleCanceled and play ~= nil then -- 1227
		input.bottleCanceled = false -- 1231
		play:cancelBottleAim(input) -- 1232
	end -- 1232
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1232
		if fe:canPickStoryTalent(play) then -- 1232
			play:chooseTalent(input.pickRoom - 1) -- 1239
		end -- 1239
	end -- 1239
	input.pickRoom = 0 -- 1242
	tickFrontend(frameDt) -- 1243
	renderTouchOverlay() -- 1244
end -- 1244
function registerPlay() -- 1248
	local reg = _G.package.loaded -- 1249
	reg["watch.play"] = play -- 1250
	reg["watch.room"] = ROOMS[current + 1].key -- 1251
end -- 1251
function ensurePlay(resume) -- 1255
	if storyRun == nil then -- 1255
		storyRun = createRun(20261124, "debug", profile) -- 1259
	end -- 1259
	finishedAutosaveRetryAt = 0 -- 1261
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1262
	registerPlay() -- 1263
	clock:reset() -- 1264
	if fe ~= nil then -- 1264
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1266
	end -- 1266
end -- 1266
function applyRoomTransition(p) -- 1271
	if p.wantRoom == "" then -- 1271
		return false -- 1273
	end -- 1273
	local key = p.wantRoom -- 1275
	p.wantRoom = "" -- 1276
	local idx = roomIndexByKey(key) -- 1277
	if idx < 0 then -- 1277
		return false -- 1279
	end -- 1279
	local profileSaved = flushProfile() -- 1284
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1284
		p.restartStory = false -- 1286
		if fe ~= nil then -- 1286
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1288
			fe.screen = "epilogue" -- 1289
		end -- 1289
		if input ~= nil then -- 1289
			input:clearTransient(true) -- 1291
		end -- 1291
		return true -- 1292
	end -- 1292
	local leaving = p:drainEvents() -- 1294
	if p.restartStory then -- 1294
		local nextSource = storyRun and storyRun.source or "debug" -- 1296
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1297
		storyRun = createRun(nextSeed, nextSource, profile) -- 1298
	end -- 1298
	current = idx -- 1300
	trimUnusedCache() -- 1301
	ensurePlay() -- 1302
	local fresh = play -- 1303
	if fresh ~= nil then -- 1303
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1303
			fresh.phase = "prologue-wake" -- 1306
		end -- 1306
		fresh:adoptEvents(leaving) -- 1308
	end -- 1308
	if not p.restartStory then -- 1308
		saveCurrentSession() -- 1311
	end -- 1311
	clock:reset() -- 1313
	return true -- 1314
end -- 1314
function tickFrontend(frameDt) -- 1317
	if fe == nil or input == nil then -- 1317
		return -- 1319
	end -- 1319
	if fe.screen ~= "play" then -- 1319
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1324
		local ____profilePending_result_131 -- 1325
		if profilePending() then -- 1325
			____profilePending_result_131 = flushProfileOnFrame() -- 1325
		else -- 1325
			____profilePending_result_131 = retryCleanup -- 1325
		end -- 1325
		local resumeCleanup = ____profilePending_result_131 -- 1325
		if resumeCleanup and play ~= nil then -- 1325
			clearFinishedAutosave(play) -- 1327
		end -- 1327
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1329
		input:consumeEdges() -- 1330
		if act.type == "splashDone" then -- 1330
			fe.menus:resetInput() -- 1332
			fe.screen = "title" -- 1333
		elseif act.type == "continue" then -- 1333
			if continueOfficialStory() == nil then -- 1333
				fe:showToast("读取存档失败", 2.2) -- 1336
			end -- 1336
		elseif act.type == "start" or act.type == "replayStory" then -- 1336
			if clearSessionForRestart() then -- 1336
				enterPlayRoom( -- 1339
					officialStartIndex(), -- 1339
					"official", -- 1339
					true -- 1339
				) -- 1339
			end -- 1339
		elseif act.type == "startTutorial" then -- 1339
			startTutorialStage() -- 1341
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1341
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1341
				fe.menus:confirmUnsavedExit(act) -- 1344
			else -- 1344
				enterPlayRoom( -- 1346
					act.roomIndex, -- 1346
					"chapter", -- 1346
					false, -- 1346
					nil, -- 1346
					act.route, -- 1346
					act.gatePreset -- 1346
				) -- 1346
			end -- 1346
		elseif act.type == "openChapters" then -- 1346
			fe.menus:setArchiveState(profile) -- 1349
			fe.menus:refreshSaveSlots() -- 1350
			fe.menus:openChapters() -- 1351
			fe.screen = "chapters" -- 1352
		elseif act.type == "openControls" then -- 1352
			fe.menus:resetInput() -- 1354
			fe.screen = "controls" -- 1355
		elseif act.type == "openSaves" then -- 1355
			fe.menus:openSaves(false) -- 1357
			fe.screen = "saves" -- 1358
		elseif act.type == "openSettings" then -- 1358
			fe.menus:openSettings() -- 1360
			fe.screen = "settings" -- 1361
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1361
			if loadOfficialSlot(act.slot) ~= nil then -- 1361
				fe:showToast( -- 1364
					"已读取" .. slotDisplayName(act.slot), -- 1364
					2 -- 1364
				) -- 1364
			else -- 1364
				fe:showToast("读取存档失败", 2.2) -- 1366
			end -- 1366
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1366
			deleteSaveSlotById(act.slot) -- 1369
		elseif act.type == "openHistory" then -- 1369
			fe.menus:openHistory(true) -- 1371
			fe.screen = "history" -- 1372
		elseif act.type == "backEpilogue" then -- 1372
			fe.menus:resetInput() -- 1374
			fe.screen = "epilogue" -- 1375
		elseif act.type == "backTitle" then -- 1375
			fe.menus:resetInput() -- 1377
			fe.screen = "title" -- 1378
		elseif act.type == "backPause" then -- 1378
			fe.menus:resetInput() -- 1380
			fe.screen = "play" -- 1381
		elseif act.type == "quit" then -- 1381
			quitGame() -- 1383
		end -- 1383
		return -- 1385
	end -- 1385
	if play == nil then -- 1385
		ensurePlay() -- 1390
	end -- 1390
	if play == nil then -- 1390
		return -- 1393
	end -- 1393
	local p = play -- 1395
	p.aimX = input.mx -- 1397
	p.aimY = input.my -- 1398
	local zoneTap = input.touchZoneTap -- 1400
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1400
		input.touchZoneTap = "" -- 1401
	end -- 1401
	if not p.paused and zoneTap ~= "" then -- 1401
		if zoneTap == "tactical:use" then -- 1401
			p:useTacticalItem() -- 1406
			input.fire.pressed = false -- 1407
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1407
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1409
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1409
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1411
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1411
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1413
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1413
			fe.roguelikeUi:closeLedger() -- 1415
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1416
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1416
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1418
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1418
			fe:confirmCraftBenchFromTouch(p) -- 1420
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1420
			local cIdx = __TS__ParseInt( -- 1422
				string.sub(zoneTap, 12), -- 1422
				10 -- 1422
			) -- 1422
			if cIdx >= 0 then -- 1422
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1424
			end -- 1424
		end -- 1424
	end -- 1424
	if not p.paused and p.escortFailed then -- 1424
		local deathAction = "" -- 1431
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1431
			deathAction = "retry" -- 1433
		elseif zoneTap == "escort:title" then -- 1433
			deathAction = "title" -- 1435
		else -- 1435
			if input.navLeft or input.navPrevTab then -- 1435
				fe.roguelikeUi.deathSelected = 0 -- 1438
			elseif input.navRight or input.navNextTab then -- 1438
				fe.roguelikeUi.deathSelected = 1 -- 1440
			end -- 1440
			if input.pause.pressed or input.navBack then -- 1440
				deathAction = "title" -- 1443
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1443
				deathAction = "retry" -- 1445
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1445
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1447
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1447
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1450
			end -- 1450
		end -- 1450
		if deathAction == "retry" then -- 1450
			input:consumeEdges() -- 1454
			p:confirmEscortRestart() -- 1455
			applyRoomTransition(p) -- 1456
			return -- 1457
		end -- 1457
		if deathAction == "title" then -- 1457
			input:consumeEdges() -- 1460
			fe.audio:stopRoomTransient() -- 1461
			fe.menus:resetInput() -- 1462
			fe.screen = "title" -- 1463
			input:clearTransient(true) -- 1464
			return -- 1465
		end -- 1465
		input.pause.pressed = false -- 1467
		input.retry.pressed = false -- 1468
		input.fire.pressed = false -- 1469
	end -- 1469
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1469
		clock:reset() -- 1473
		fe:renderPlay( -- 1474
			frameDt, -- 1474
			p, -- 1474
			input, -- 1474
			stageVp.stageW, -- 1474
			stageVp.stageH -- 1474
		) -- 1474
		input:consumeEdges() -- 1475
		return -- 1476
	end -- 1476
	local offers = p:getStoryTalentOffers() -- 1479
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1479
		if fe.hud.talentSelected >= #offers then -- 1479
			fe.hud.talentSelected = 0 -- 1482
		end -- 1482
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1482
			local idx = __TS__ParseInt( -- 1485
				string.sub(zoneTap, 8), -- 1485
				10 -- 1485
			) -- 1485
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1485
				fe.hud.talentSelected = idx -- 1487
				input.fire.pressed = false -- 1488
			end -- 1488
		else -- 1488
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1491
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1494
			if totalDelta ~= 0 then -- 1494
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1496
				input.talentDelta = 0 -- 1497
			end -- 1497
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1497
				p:chooseTalent(fe.hud.talentSelected) -- 1500
				input.talentConfirm = false -- 1501
				input.fire.pressed = false -- 1502
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1502
				input.fire.pressed = false -- 1505
			end -- 1505
		end -- 1505
	end -- 1505
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1505
		if input.navConfirm then -- 1505
			input.interact.pressed = true -- 1513
		end -- 1513
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1515
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1515
			local profileSaved = flushProfile() -- 1517
			if profileSaved then -- 1517
				clearFinishedAutosave(p) -- 1518
			end -- 1518
			fe.audio:stopRoomTransient() -- 1519
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1520
			fe.screen = "epilogue" -- 1524
			input:clearTransient(true) -- 1525
			input:consumeEdges() -- 1526
			return -- 1527
		end -- 1527
	end -- 1527
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1527
		p:closeCraftBench() -- 1532
		input:consumeEdges() -- 1533
		return -- 1534
	end -- 1534
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1534
		input.pause.pressed = true -- 1537
		input.fire.pressed = false -- 1538
		input.fire.held = false -- 1539
		input.uiPressed = false -- 1540
	end -- 1540
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1540
		p.paused = true -- 1543
		p:cancelBottleAim(input) -- 1544
		saveCurrentSession() -- 1545
		fe.menus:openPause() -- 1546
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1547
		input:clearTransient(true) -- 1548
		input:consumeEdges() -- 1549
	end -- 1549
	if p.paused then -- 1549
		clock:reset() -- 1554
		local pauseAct = fe:renderPlay( -- 1555
			frameDt, -- 1555
			p, -- 1555
			input, -- 1555
			stageVp.stageW, -- 1555
			stageVp.stageH -- 1555
		) -- 1555
		input:consumeEdges() -- 1556
		if pauseAct.type == "resume" then -- 1556
			p.paused = false -- 1558
		elseif pauseAct.type == "tutorialResetStep" then -- 1558
			p.paused = false -- 1560
			local ____opt_134 = p.tutorialDirector -- 1560
			if ____opt_134 ~= nil then -- 1560
				____opt_134:resetStep(p) -- 1561
			end -- 1561
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1562
		elseif pauseAct.type == "tutorialSkipStep" then -- 1562
			p.paused = false -- 1564
			local ____opt_136 = p.tutorialDirector -- 1564
			if ____opt_136 ~= nil then -- 1564
				____opt_136:skipStep(p) -- 1565
			end -- 1565
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1566
		elseif pauseAct.type == "retry" then -- 1566
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1566
				p:restartEscortRun() -- 1569
				applyRoomTransition(p) -- 1570
			else -- 1570
				ensurePlay({checkpoint = p.checkpoint}) -- 1572
			end -- 1572
		elseif pauseAct.type == "openChapters" then -- 1572
			fe.audio:stopRoomTransient() -- 1575
			fe.audio:setPaused(false) -- 1576
			fe.menus:setArchiveState(profile) -- 1577
			fe.menus:refreshSaveSlots() -- 1578
			fe.menus:openChapters(current, p.storyRoute) -- 1579
			fe.screen = "chapters" -- 1580
		elseif pauseAct.type == "toggleFullscreen" then -- 1580
			toggleFullscreen() -- 1582
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1582
			saveToManualSlot(pauseAct.slot) -- 1584
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1584
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1584
				fe:showToast( -- 1587
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1587
					2 -- 1587
				) -- 1587
			else -- 1587
				fe:showToast("读取存档失败", 2.2) -- 1589
			end -- 1589
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1589
			deleteSaveSlotById(pauseAct.slot) -- 1592
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1592
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1592
				fe.menus:confirmUnsavedExit(pauseAct) -- 1595
			elseif pauseAct.type == "quit" then -- 1595
				quitGame(false) -- 1597
			else -- 1597
				fe.menus:refreshSaveSlots() -- 1599
				fe.audio:stopRoomTransient() -- 1600
				trimUnusedCache() -- 1601
				fe.menus:resetInput() -- 1602
				fe.screen = "title" -- 1603
			end -- 1603
		end -- 1603
		return -- 1606
	end -- 1606
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1609
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1610
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1610
		input:consumeEdges() -- 1613
		if p.room.key == "tutorial" then -- 1613
			local ____opt_138 = p.tutorialDirector -- 1613
			if ____opt_138 ~= nil then -- 1613
				____opt_138:resetStep(p) -- 1615
			end -- 1615
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1616
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1616
			p:restartEscortRun() -- 1619
			applyRoomTransition(p) -- 1620
		else -- 1620
			ensurePlay({checkpoint = p.checkpoint}) -- 1623
		end -- 1623
		return -- 1625
	end -- 1625
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1628
	if worldPromptClick == "tap" then -- 1628
		input.interact.pressed = true -- 1630
		input.interact.held = true -- 1631
		input.frameInteractPressed = true -- 1632
		input.fire.pressed = false -- 1633
		input.fire.held = false -- 1634
	elseif worldPromptClick == "hold" then -- 1634
		if input.uiPressed or input.fire.pressed then -- 1634
			input.interact.pressed = true -- 1637
			input.frameInteractPressed = true -- 1638
		end -- 1638
		input.interact.held = true -- 1640
		input.fire.pressed = false -- 1641
		input.fire.held = false -- 1642
	end -- 1642
	local ____temp_142 = p.room.key == "tutorial" -- 1645
	if ____temp_142 then -- 1645
		local ____opt_140 = p.tutorialGuide -- 1645
		____temp_142 = (____opt_140 and ____opt_140.completed) == true -- 1645
	end -- 1645
	local tutorialDoneModal = ____temp_142 -- 1645
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1646
	local i = 0 -- 1647
	do -- 1647
		i = 0 -- 1648
		while i < steps do -- 1648
			input:beginStep(i == 0) -- 1649
			p:update(STEP, input) -- 1650
			input:endStep() -- 1651
			if p.wantRoom ~= "" then -- 1651
				break -- 1653
			end -- 1653
			i = i + 1 -- 1648
		end -- 1648
	end -- 1648
	if applyRoomTransition(p) then -- 1648
		return -- 1659
	end -- 1659
	local profileSaved = flushProfileOnFrame() -- 1663
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1663
		runPlaySeconds = runPlaySeconds + math.min( -- 1665
			0.1, -- 1665
			math.max(0, frameDt) -- 1665
		) -- 1665
		autosaveTimer = autosaveTimer + math.min( -- 1666
			0.1, -- 1666
			math.max(0, frameDt) -- 1666
		) -- 1666
		if autosaveCooldown > 0 then -- 1666
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1668
		end -- 1668
	end -- 1668
	if p.run.finished then -- 1668
		if profileSaved then -- 1668
			clearFinishedAutosave(p) -- 1672
		end -- 1672
	elseif p.sessionDirty then -- 1672
		if appClock >= autosaveRetryAt then -- 1672
			saveCurrentSession() -- 1674
		end -- 1674
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1674
		local sig = sessionMilestoneSignature(p) -- 1676
		if lastAutosaveSig == "" then -- 1676
			lastAutosaveSig = sig -- 1678
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1678
			saveCurrentSession() -- 1680
		end -- 1680
	end -- 1680
	local playAct = fe:renderPlay( -- 1683
		frameDt, -- 1683
		p, -- 1683
		input, -- 1683
		stageVp.stageW, -- 1683
		stageVp.stageH -- 1683
	) -- 1683
	if playAct.type == "tutorialResetStep" then -- 1683
		local ____opt_143 = p.tutorialDirector -- 1683
		if ____opt_143 ~= nil then -- 1683
			____opt_143:resetStep(p) -- 1685
		end -- 1685
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1686
	elseif playAct.type == "tutorialSkipStep" then -- 1686
		local ____opt_145 = p.tutorialDirector -- 1686
		if ____opt_145 ~= nil then -- 1686
			____opt_145:skipStep(p) -- 1688
		end -- 1688
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1689
	elseif playAct.type == "start" then -- 1689
		input:clearTransient(true) -- 1691
		if clearSessionForRestart() then -- 1691
			enterPlayRoom( -- 1692
				officialStartIndex(), -- 1692
				"official", -- 1692
				true -- 1692
			) -- 1692
		end -- 1692
	elseif playAct.type == "toTitle" then -- 1692
		fe.menus:refreshSaveSlots() -- 1694
		fe.audio:stopRoomTransient() -- 1695
		trimUnusedCache() -- 1696
		fe.menus:resetInput() -- 1697
		fe.screen = "title" -- 1698
		input:clearTransient(true) -- 1699
	end -- 1699
end -- 1699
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
local function isReleaseBuild() -- 100
	return isReleaseMode() -- 101
end -- 100
local function handleBackButton() -- 190
	if fe == nil then -- 190
		return -- 192
	end -- 192
	if fe.screen == "splash" then -- 192
		fe.menus:resetSplash() -- 195
		fe.screen = "title" -- 196
		fe.menus:resetInput() -- 197
		return -- 198
	end -- 198
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 198
		fe.menus:triggerBack() -- 201
		return -- 202
	end -- 202
	if fe.screen == "title" then -- 202
		if not canQuitApp() then -- 202
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 206
			return -- 207
		end -- 207
		if appClock - lastBackPressClock <= 2 then -- 207
			quitGame() -- 210
		else -- 210
			lastBackPressClock = appClock -- 212
			fe:showToast("再按一次返回退出游戏", 2) -- 213
		end -- 213
		return -- 215
	end -- 215
	if fe.screen == "play" and play ~= nil then -- 215
		if play.escortFailed then -- 215
			fe.audio:stopRoomTransient() -- 219
			fe.menus:resetInput() -- 220
			fe.screen = "title" -- 221
			if input ~= nil then -- 221
				input:clearTransient(true) -- 222
			end -- 222
			return -- 223
		end -- 223
		if fe.roguelikeUi:isLedgerOpen() then -- 223
			fe.roguelikeUi:closeLedger() -- 226
			return -- 227
		end -- 227
		if play.paused then -- 227
			fe.menus:triggerBack() -- 230
			return -- 231
		end -- 231
		if play.craftBench.active then -- 231
			play:closeCraftBench() -- 234
			return -- 235
		end -- 235
		play.paused = true -- 237
		play:cancelBottleAim(input) -- 238
		saveCurrentSession() -- 239
		fe.menus:openPause() -- 240
		if input ~= nil then -- 240
			input:clearTransient(true) -- 241
		end -- 241
	end -- 241
end -- 190
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 250
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 252
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 252
		quitGame() -- 254
		return -- 255
	end -- 255
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 258
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 258
		fe.screen = "play" -- 260
	end -- 260
	if fe.screen == "splash" then -- 260
		fe.menus:resetSplash() -- 263
		fe.screen = "title" -- 264
		fe.menus:focusQuit("title") -- 265
		fe:showToast( -- 266
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 266
			2.6 -- 266
		) -- 266
		return -- 267
	end -- 267
	if fe.screen == "play" and play ~= nil then -- 267
		if fe.roguelikeUi:isLedgerOpen() then -- 267
			fe.roguelikeUi:closeLedger() -- 271
		end -- 271
		if not play.paused then -- 271
			if play.craftBench.active then -- 271
				play:closeCraftBench() -- 275
			end -- 275
			play.paused = true -- 277
			play:cancelBottleAim(input) -- 278
			local saved = saveCurrentSession() -- 279
			fe.menus:openPause() -- 280
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 281
			if input ~= nil then -- 281
				input:clearTransient(true) -- 282
			end -- 282
			syncPowerMode() -- 283
			fe:showToast( -- 284
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 284
				3 -- 284
			) -- 284
			return -- 285
		end -- 285
		fe.menus:focusQuit("play") -- 287
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 288
		fe:showToast( -- 289
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 289
			2.6 -- 289
		) -- 289
		return -- 290
	end -- 290
	if fe.screen == "title" then -- 290
		fe.menus:focusQuit("title") -- 293
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 294
		fe:showToast( -- 295
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 295
			2.6 -- 295
		) -- 295
		return -- 296
	end -- 296
	fe.screen = "title" -- 298
	fe.menus:focusQuit("title") -- 299
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 300
	fe:showToast( -- 301
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 301
		2.6 -- 301
	) -- 301
end -- 250
function ____exports.start(parent, _initialMode, startScreen) -- 605
	if _initialMode == nil then -- 605
		_initialMode = 1 -- 605
	end -- 605
	if startScreen == nil then -- 605
		startScreen = "title" -- 605
	end -- 605
	root = parent -- 606
	local loaded = loadSave() -- 610
	profile = loaded.state -- 611
	profileStatus = loaded.status -- 612
	profileDetail = loaded.detail -- 613
	fe = __TS__New(WatchFrontend, parent) -- 614
	fe.screen = startScreen -- 615
	if startScreen == "splash" then -- 615
		fe.menus:resetSplash() -- 617
	end -- 617
	fe.menus:setArchiveState(profile) -- 619
	fe.menus:refreshSaveSlots() -- 620
	fe:setVisible(true) -- 621
	input = __TS__New(Input) -- 623
	fe.audio:applyUserVolumes(input.settings) -- 624
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 625
	if input.settings.muted then -- 625
		fe.audio:setAllMuted(true) -- 627
	end -- 627
	fe.menus.onToggleFullscreen = function() -- 629
		toggleFullscreen() -- 630
	end -- 629
	fe.menus.onViewportSettingsChanged = function() -- 632
		applySize() -- 633
	end -- 632
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 632
		do -- 632
			pcall(function() -- 632
				if input.settings.fullscreen then -- 632
					if not App.fullScreen then -- 632
						App.fullScreen = true -- 640
					end -- 640
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 640
					local curSize = App.winSize -- 643
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 643
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 646
					end -- 646
				end -- 646
			end) -- 646
		end -- 646
	end -- 646
	windowFocused = true -- 653
	lastAppliedIdle = nil -- 654
	startupNoticeShown = false -- 655
	syncPowerMode() -- 656
	input:attach( -- 657
		parent, -- 657
		{ -- 657
			onFirstUserGesture = function() -- 658
				onFirstUserGesture() -- 659
			end, -- 658
			onToggleFullscreen = function() -- 661
				toggleFullscreen() -- 662
			end, -- 661
			onKeyDownEvent = function(____, key) -- 664
				if input == nil then -- 664
					return -- 666
				end -- 666
				local kbmActive = input:isKbmMode() -- 668
				local modeLocked = input:isModeLocked() -- 669
				local allowKbmGameplay = kbmActive or not modeLocked -- 670
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 671
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 672
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 672
					if not allowKbmGameplay then -- 672
						return -- 677
					end -- 677
					if key == "1" or key == "2" or key == "3" then -- 677
						input:requestPickRoom(__TS__Number(key)) -- 680
						return -- 681
					end -- 681
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 681
						play:toggleArtifactWeapon() -- 684
						return -- 685
					end -- 685
				end -- 685
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 685
					if allowKbmGameplay then -- 685
						fe.menus:onKeyEvent(key) -- 690
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 690
						fe.menus:onKeyEvent(key) -- 695
					end -- 695
				end -- 695
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 695
					if key == "E" then -- 695
						input.interact.pressed = true -- 700
					elseif key == "Space" then -- 700
						input.jump.pressed = true -- 702
					elseif key == "Escape" then -- 702
						input.pause.pressed = true -- 704
					end -- 704
				end -- 704
			end -- 664
		} -- 664
	) -- 664
	parent:gslot( -- 711
		"AppChange", -- 711
		function(settingName) -- 711
			if settingName == "Size" then -- 711
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 713
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 714
				if curW > 0 and curH > 0 then -- 714
					viewW = curW -- 716
					viewH = curH -- 717
					applySize() -- 718
				end -- 718
				if input ~= nil and isDesktopNative() then -- 718
					pendingWinSizeSaveTimer = 0.45 -- 721
				end -- 721
				return -- 723
			end -- 723
			if input == nil or not isDesktopNative() then -- 723
				return -- 726
			end -- 726
			if settingName == "FullScreen" then -- 726
				do -- 726
					pcall(function() -- 726
						input.settings.fullscreen = App.fullScreen -- 730
						saveControlSettings(input.settings) -- 731
					end) -- 731
				end -- 731
			end -- 731
		end -- 711
	) -- 711
	parent:gslot( -- 739
		"AppEvent", -- 739
		function(eventType, payload) -- 739
			if eventType == "BackButton" then -- 739
				handleBackButton() -- 741
				return -- 742
			end -- 742
			if eventType == "LowMemory" then -- 742
				trimUnusedCache() -- 745
				return -- 746
			end -- 746
			if eventType == "WindowClose" then -- 746
				handleWindowClose(type(payload) == "number" and payload or nil) -- 749
				return -- 750
			end -- 750
			if eventType == "Quit" or eventType == "Shutdown" then -- 750
				flushProfile() -- 753
				saveCurrentSession() -- 754
				if input ~= nil then -- 754
					input:clearTransient(false) -- 755
				end -- 755
				return -- 756
			end -- 756
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 756
				windowFocused = false -- 759
				flushProfile() -- 760
				saveCurrentSession() -- 761
				if input ~= nil then -- 761
					input:clearTransient(true) -- 762
				end -- 762
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 762
					play.paused = true -- 764
					play:cancelBottleAim(input) -- 765
					fe.menus:openPause() -- 766
				end -- 766
				if fe ~= nil then -- 766
					fe.audio:setPaused(true) -- 769
				end -- 769
				syncPowerMode() -- 771
				return -- 772
			end -- 772
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 772
				windowFocused = true -- 775
				if fe ~= nil then -- 775
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 777
					fe.audio:setPaused(paused) -- 778
				end -- 778
				syncPowerMode() -- 780
				if isMobilePlatform() then -- 780
					safeProbeTimer = 0 -- 782
					refreshViewportIfSafeChanged() -- 783
				end -- 783
			end -- 783
		end -- 739
	) -- 739
	viewW = View.size.width -- 788
	viewH = View.size.height -- 789
	applySize() -- 790
	local reg = _G.package.loaded -- 793
	reg["watch.input"] = input -- 794
	reg["watch.touch"] = input:getTouchRouter() -- 795
	reg["watch.gamepad"] = input:getGamepadRouter() -- 796
	reg["watch.fe"] = { -- 797
		setScreen = function(sc) -- 798
			if fe == nil then -- 798
				return -- 800
			end -- 800
			clock:reset() -- 802
			fe.screen = sc -- 803
			if sc == "splash" then -- 803
				fe.menus:resetSplash() -- 805
			elseif sc == "chapters" then -- 805
				fe.menus:setArchiveState(profile) -- 807
				fe.menus:openChapters() -- 808
			elseif sc == "epilogue" then -- 808
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 810
			elseif sc == "history" then -- 810
				fe.menus:openHistory(false) -- 815
			else -- 815
				fe.menus:resetInput() -- 817
			end -- 817
			if sc == "play" then -- 817
				ensurePlay() -- 820
			end -- 820
		end, -- 798
		jumpRoom = function(keyOrIdx) -- 823
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 824
			if idx >= 0 and idx < #ROOMS then -- 824
				enterPlayRoom(idx, "debug") -- 826
			end -- 826
		end, -- 823
		getPlay = function() return play end, -- 829
		getFrontend = function() return fe end, -- 830
		startStory = function(seed) -- 832
			enterPlayRoom( -- 833
				officialStartIndex(), -- 833
				"official", -- 833
				true, -- 833
				seed -- 833
			) -- 833
			return play -- 834
		end, -- 832
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 837
			enterPlayRoom( -- 838
				idx, -- 838
				"chapter", -- 838
				false, -- 838
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 838
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 839
				gatePreset -- 839
			) -- 839
			return play -- 840
		end, -- 837
		startTutorial = function() return startTutorialStage() end, -- 843
		getStoryRun = function() return storyRun end, -- 844
		getProfilePending = function() return profilePending() end, -- 845
		flushProfileNow = function() return flushProfile() end, -- 846
		getProfile = function() return profile end, -- 848
		getProfileStatus = function() return profileStatus end, -- 849
		getProfileDetail = function() return profileDetail end, -- 850
		useTestSave = function(name) -- 851
			setSaveFile(name) -- 852
			setSessionFile(name == "" and "" or name .. ".session") -- 853
			clearProfilePending() -- 854
			local loaded = loadSave() -- 855
			profile = loaded.state -- 856
			profileStatus = loaded.status -- 857
			profileDetail = loaded.detail -- 858
			if fe ~= nil then -- 858
				fe.menus:setArchiveState(profile) -- 859
			end -- 859
			if fe ~= nil then -- 859
				fe.menus:refreshSaveSlots() -- 860
			end -- 860
		end, -- 851
		useTestSession = function(name) -- 862
			setSessionFile(name) -- 863
			if fe ~= nil then -- 863
				fe.menus:refreshSaveSlots() -- 864
			end -- 864
		end, -- 862
		getSessionFile = getSessionFile, -- 866
		hasSessionSave = hasSessionSave, -- 867
		saveSessionNow = function() return saveCurrentSession() end, -- 868
		clearSessionNow = function() -- 869
			local ok = clearSession() -- 870
			if fe ~= nil then -- 870
				fe.menus:refreshSaveSlots() -- 871
			end -- 871
			return ok -- 872
		end, -- 869
		continueStory = function() return continueOfficialStory() end, -- 874
		listSaveSlots = function() return listSaveSlots() end, -- 875
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 876
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 877
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 878
		canSaveSession = function() return canSaveSession() end, -- 879
		saveNow = function() return saveSave(profile) end, -- 880
		getSaveFile = getSaveFile, -- 881
		isRelease = function() return isReleaseBuild() end, -- 882
		getReleaseVersion = function() -- 883
			local ____opt_57 = getReleaseConfig() -- 883
			return ____opt_57 and ____opt_57.version or "dev" -- 883
		end, -- 883
		toggleFullscreen = function() return toggleFullscreen() end, -- 884
		quitGame = function() return quitGame() end, -- 885
		handleBackButton = function() return handleBackButton() end, -- 886
		getViewport = function() return stageVp end, -- 887
		getTargetId = function() return getActiveTarget().id end, -- 888
		getTouchController = function() return input and input:getTouchControls() end, -- 889
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 890
		getGamepad = function() return input and input:getGamepadRouter() end, -- 891
		setGamepadSim = function(state) -- 892
			if input ~= nil then -- 892
				input:setGamepadSim(state) -- 893
			end -- 893
		end, -- 892
		injectTouch = function(phase, id, x, y, fromMouse) -- 895
			if input ~= nil then -- 895
				input:injectTouch( -- 896
					phase, -- 896
					id, -- 896
					x, -- 896
					y, -- 896
					fromMouse -- 896
				) -- 896
			end -- 896
		end, -- 895
		injectMouseEvent = function(phase, x, y, button) -- 898
			if input ~= nil then -- 898
				input:injectMouseEvent(phase, x, y, button) -- 899
			end -- 899
		end, -- 898
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 901
		setInputMode = function(m) -- 902
			if input ~= nil then -- 902
				input:setInputMode(m) -- 903
			end -- 903
		end, -- 902
		setModePref = function(pref) -- 905
			if input ~= nil then -- 905
				input:setModePref(pref) -- 906
			end -- 906
		end, -- 905
		applyViewportForTest = function(w, h) -- 908
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 908
				testViewportOverride = {w = w, h = h} -- 910
				viewW = w -- 911
				viewH = h -- 912
			else -- 912
				testViewportOverride = nil -- 914
				viewW = View.size.width -- 915
				viewH = View.size.height -- 916
			end -- 916
			applySize() -- 918
			return stageVp -- 919
		end, -- 908
		getToast = function() return fe and fe:getToastText() or "" end -- 921
	} -- 921
	if startScreen == "play" then -- 921
		ensurePlay() -- 925
	end -- 925
	parent:schedule(function(frameDt) -- 928
		tick(frameDt) -- 929
		return false -- 930
	end) -- 928
end -- 605
return ____exports -- 605