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
	local probe = computeStageViewport(viewW, viewH) -- 82
	local sig = safeSigOf(probe.safe) -- 83
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait then -- 83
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
	if not isDesktopNative() then -- 97
		return -- 99
	end -- 99
	local wantIdle = not windowFocused -- 102
	if lastAppliedIdle == wantIdle then -- 102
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
	if audioUnlocked or fe == nil then -- 114
		return -- 116
	end -- 116
	audioUnlocked = true -- 118
	fe.audio:unlockAndResyncAfterGesture() -- 119
end -- 119
function toggleFullscreen() -- 122
	if not canToggleFullscreen() then -- 122
		return false -- 124
	end -- 124
	do -- 124
		local function ____catch() -- 124
			return true, false -- 135
		end -- 135
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 135
			local next = not App.fullScreen -- 127
			App.fullScreen = next -- 128
			if input ~= nil then -- 128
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
	if slot == "auto" then -- 139
		return "自动存档" -- 140
	end -- 140
	if slot == 1 then -- 140
		return "档案一" -- 141
	end -- 141
	if slot == 2 then -- 141
		return "档案二" -- 142
	end -- 142
	return "档案三" -- 143
end -- 143
function quitGame(saveBeforeQuit) -- 146
	if saveBeforeQuit == nil then -- 146
		saveBeforeQuit = true -- 146
	end -- 146
	flushProfile() -- 147
	if saveBeforeQuit then -- 147
		saveCurrentSession() -- 148
	end -- 148
	if input ~= nil and isDesktopNative() then -- 148
		do -- 148
			pcall(function() -- 148
				input.settings.fullscreen = App.fullScreen -- 151
				if not App.fullScreen then -- 151
					local ws = App.winSize -- 153
					if ws.width >= 640 and ws.height >= 360 then -- 153
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 155
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 156
					end -- 156
				end -- 156
				saveControlSettings(input.settings) -- 159
			end) -- 159
		end -- 159
	end -- 159
	if input ~= nil then -- 159
		input:clearTransient(false) -- 164
	end -- 164
	if fe ~= nil then -- 164
		fe.audio:stopRoomTransient() -- 166
	end -- 166
	if not canQuitApp() then -- 166
		current = 0 -- 170
		play = nil -- 171
		clock:reset() -- 172
		if fe ~= nil then -- 172
			fe.audio:stopRoomTransient() -- 174
			fe.screen = "title" -- 175
			fe.menus:resetInput() -- 176
		end -- 176
		return -- 178
	end -- 178
	App:shutdown() -- 180
end -- 180
function canSaveSession() -- 297
	if fe == nil or play == nil or storyRun == nil then -- 297
		return false -- 299
	end -- 299
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 301
	if fe.screen ~= "play" and not pausedChapters then -- 301
		return false -- 303
	end -- 303
	if storyRun.source ~= "official" or play.run.finished then -- 303
		return false -- 306
	end -- 306
	if play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 306
		return false -- 309
	end -- 309
	return true -- 311
end -- 311
function clearSessionForRestart(profileSaved) -- 315
	if profileSaved == nil then -- 315
		profileSaved = flushProfile() -- 315
	end -- 315
	if not profileSaved then -- 315
		if fe ~= nil then -- 315
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 317
		end -- 317
		return false -- 318
	end -- 318
	if not clearSession() then -- 318
		if fe ~= nil then -- 318
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 321
		end -- 321
		return false -- 322
	end -- 322
	if fe ~= nil then -- 322
		fe.menus:refreshSaveSlots() -- 324
	end -- 324
	return true -- 325
end -- 325
function exportSessionWithMeta() -- 328
	if play == nil then -- 328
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
		if p.run.taken[k] == true then -- 341
			takenCount = takenCount + 1 -- 342
		end -- 342
	end -- 342
	local segCount = 0 -- 344
	for k in pairs(p.run.story.segments) do -- 345
		if p.run.story.segments[k] == true then -- 345
			segCount = segCount + 1 -- 346
		end -- 346
	end -- 346
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 348
end -- 348
function saveCurrentSession() -- 361
	if not canSaveSession() or play == nil then -- 361
		return false -- 363
	end -- 363
	local snap = exportSessionWithMeta() -- 365
	if snap == nil then -- 365
		return false -- 367
	end -- 367
	local ok = saveSession(snap) -- 369
	play.sessionDirty = not ok -- 370
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 371
	if ok then -- 371
		autosaveTimer = 0 -- 373
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 374
		lastAutosaveSig = sessionMilestoneSignature(play) -- 375
	end -- 375
	if fe ~= nil then -- 375
		fe.menus:refreshSaveSlots() -- 377
	end -- 377
	return ok -- 378
end -- 378
function saveToManualSlot(slot) -- 381
	if not canSaveSession() or play == nil then -- 381
		if fe ~= nil then -- 381
			fe:showToast("当前段落无法手动存档", 2) -- 383
		end -- 383
		return false -- 384
	end -- 384
	local snap = exportSessionWithMeta() -- 386
	if snap == nil then -- 386
		return false -- 388
	end -- 388
	local ok = saveSlot(slot, snap) -- 390
	if fe ~= nil then -- 390
		fe.menus:refreshSaveSlots() -- 391
	end -- 391
	if ok then -- 391
		if fe ~= nil then -- 391
			fe:showToast( -- 393
				"已保存至" .. slotDisplayName(slot), -- 393
				2 -- 393
			) -- 393
		end -- 393
	else -- 393
		if fe ~= nil then -- 393
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 395
		end -- 395
	end -- 395
	return ok -- 397
end -- 397
function deleteSaveSlotById(slot) -- 400
	local ok = deleteSlot(slot) -- 401
	if fe ~= nil then -- 401
		fe.menus:refreshSaveSlots() -- 402
	end -- 402
	if fe ~= nil then -- 402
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
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 411
		play:confirmEscortRestart() -- 414
		applyRoomTransition(play) -- 415
		if fe ~= nil then -- 415
			fe.screen = "play" -- 416
		end -- 416
		return play -- 417
	end -- 417
	local res = loadSlot(slot) -- 419
	if res.status ~= "ok" or res.state == nil then -- 419
		if fe ~= nil then -- 419
			fe.menus:refreshSaveSlots() -- 421
		end -- 421
		return nil -- 422
	end -- 422
	local s = res.state -- 424
	local idx = roomIndexByKey(s.roomKey) -- 425
	if idx < 0 then -- 425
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
	if s.campaignRoute ~= nil then -- 465
		storyRun.route = s.campaignRoute -- 469
	end -- 469
	if s.joined ~= nil then -- 469
		storyRun.joined = s.joined -- 472
	end -- 472
	if s.c1Latch ~= nil then -- 472
		storyRun.c1Latch = s.c1Latch -- 475
	end -- 475
	if s.c2Latch ~= nil then -- 475
		storyRun.c2Latch = s.c2Latch -- 478
	end -- 478
	if s.props ~= nil then -- 478
		do -- 478
			k = 0 -- 481
			while k < #s.props do -- 481
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 482
				local pid = parts[1] -- 483
				if pid ~= nil and pid ~= "" then -- 483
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
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 494
		stTalents.randomState = s.talentSeed -- 496
	end -- 496
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 496
		stTalents.attempt = s.escortAttempt -- 499
	end -- 499
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 499
		stTalents.variant = s.escortVariant -- 502
	end -- 502
	stTalents.deferred = s.talentDeferred == true -- 504
	stTalents.room = s.talentRoom or "" -- 505
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 505
		do -- 505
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
				if norm ~= nil and rk > 0 then -- 510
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
	if s.talentOffers ~= nil then -- 520
		do -- 520
			k = 0 -- 523
			while k < #s.talentOffers do -- 523
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 524
				if norm ~= nil then -- 524
					local ____stTalents_offers_40 = stTalents.offers -- 524
					____stTalents_offers_40[#____stTalents_offers_40 + 1] = norm -- 526
				end -- 526
				k = k + 1 -- 523
			end -- 523
		end -- 523
	end -- 523
	storyRun.story.talents = stTalents -- 530
	current = idx -- 531
	clock:reset() -- 532
	if fe ~= nil then -- 532
		fe.screen = "play" -- 534
	end -- 534
	play = nil -- 536
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 537
	local cur = play -- 538
	if cur ~= nil then -- 538
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 538
			cur.cartAxle = s.cartAxle -- 541
			cur.cartDocked = s.cartDocked -- 542
		end -- 542
		if s.playerX ~= nil and s.playerX >= 0 then -- 542
			cur.player.x = math.max( -- 545
				cur.room.minX + 16, -- 545
				math.min(cur.room.maxX - 16, s.playerX) -- 545
			) -- 545
			cur.player.y = math.max(0, s.playerY or 0) -- 546
			if cur.room.key == "tower" and cur.player.y < TOWER_DESK.h then -- 546
				local deskLeft = cur.ox + TOWER_DESK.x -- 549
				local half = cur.player.w / 2 -- 550
				if cur.player.x + half > deskLeft and cur.player.x - half < deskLeft + TOWER_DESK.w then -- 550
					cur.player.x = deskLeft - half -- 552
				end -- 552
			end -- 552
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 552
				cur.player.depth = math.max( -- 556
					cur.room.depth.min, -- 556
					math.min(cur.room.depth.max, s.playerDepth) -- 556
				) -- 556
			end -- 556
			if cur.room.key == "village" then -- 556
				local p = cur.player -- 560
				for ____, wall in ipairs(CULVERT_WALLS) do -- 561
					local left = cur.ox + wall.x -- 562
					if p.x + p.w / 2 > left and p.x - p.w / 2 < left + wall.w and p.y < wall.y + wall.h and p.y + p.h > wall.y and overlapsDepth(p.depth, wall.depth, ACTOR_DEPTH_HALF) then -- 562
						p.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 566
						break -- 567
					end -- 567
				end -- 567
			end -- 567
		end -- 567
		if cur.room.key == "gate" then -- 567
			cur:restoreGateSession(s) -- 573
		end -- 573
		if cur.room.key == "village" then -- 573
			if s.hasBottle == true then -- 573
				cur.hasBottle = true -- 576
			end -- 576
			if s.villagePassed == true then -- 576
				cur.passed = true -- 577
			end -- 577
		end -- 577
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 577
			cur.phase = "prologue-wake" -- 586
		end -- 586
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 586
			cur.carryOn = true -- 590
			storyRun.story.carry = true -- 591
		end -- 591
	end -- 591
	return play -- 594
end -- 594
function flushProfile() -- 903
	local cur = play -- 904
	if cur ~= nil and cur.archiveDirty then -- 904
		cur.archiveDirty = false -- 906
		markProfilePending(profile) -- 907
	end -- 907
	local ok = flushSaveProfile() -- 909
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 910
	if not ok and cur ~= nil then -- 910
		cur.archiveDirty = true -- 912
	end -- 912
	return ok -- 914
end -- 914
function flushProfileOnFrame() -- 917
	if profilePending() and appClock < profileRetryAt then -- 917
		return false -- 918
	end -- 918
	return flushProfile() -- 919
end -- 919
function clearFinishedAutosave(p) -- 922
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 922
		return -- 924
	end -- 924
	if hasSessionSave() then -- 924
		if not clearSession() then -- 924
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 927
			return -- 928
		end -- 928
		if fe ~= nil then -- 928
			fe.menus:refreshSaveSlots() -- 930
		end -- 930
	end -- 930
	finishedAutosaveRetryAt = nil -- 932
end -- 932
function officialStartIndex() -- 936
	local mp = profile.museumPhase -- 937
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 938
	return inMuseum and math.max( -- 939
		0, -- 939
		roomIndexByKey("museum") -- 939
	) or 0 -- 939
end -- 939
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride) -- 942
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 942
		targetRun.story.route = "child" -- 947
		targetRun.story.settled = true -- 948
		targetRun.story.countTick = 1440 -- 949
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 949
		targetRun.story.route = "soldier" -- 952
		targetRun.story.settled = true -- 953
		targetRun.joined = true -- 954
		targetRun.story.handDone = true -- 955
		targetRun.story.tied = true -- 956
		local ____targetRun_story_79 = targetRun.story -- 957
		targetRun.story.maxHpAtGate = 3 -- 957
		____targetRun_story_79.hpAtGate = 3 -- 957
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 957
			targetRun.story.carry = true -- 959
		end -- 959
		if roomKey == "escort4" or roomKey == "escort5" then -- 959
			targetRun.inventory.wood = 2 -- 962
			targetRun.inventory.bell = 1 -- 963
		end -- 963
		if roomKey == "escort3" then -- 963
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 966
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 967
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 968
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 969
		end -- 969
	end -- 969
end -- 942
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute) -- 974
	if source == nil then -- 974
		source = "debug" -- 974
	end -- 974
	if fresh == nil then -- 974
		fresh = false -- 974
	end -- 974
	current = idx -- 975
	clock:reset() -- 976
	if fe ~= nil then -- 976
		fe.screen = "play" -- 978
	end -- 978
	play = nil -- 980
	if fresh or source == "chapter" or storyRun == nil then -- 980
		storyRun = createRun( -- 983
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 983
			source, -- 983
			profile -- 983
		) -- 983
		if fresh or source == "official" then -- 983
			autosaveRetryAt = 0 -- 985
			autosaveCooldown = 0 -- 986
			runPlaySeconds = 0 -- 987
			autosaveTimer = 0 -- 988
			lastAutosaveSig = "" -- 989
		end -- 989
		if source == "chapter" then -- 989
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 992
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute) -- 993
		end -- 993
	else -- 993
		storyRun.source = source -- 996
	end -- 996
	ensurePlay() -- 998
	local firstPlay = play -- 1000
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 1000
		firstPlay.phase = "prologue-wake" -- 1003
	end -- 1003
	flushProfile() -- 1005
end -- 1005
function applySize() -- 1008
	if root == nil then -- 1008
		return -- 1010
	end -- 1010
	root.size = Size(viewW, viewH) -- 1012
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1013
	stageVp = computeStageViewport(viewW, viewH) -- 1014
	lastSafeSig = safeSigOf(stageVp.safe) -- 1015
	if input ~= nil then -- 1015
		input:setStageViewport(stageVp) -- 1017
	end -- 1017
	if fe ~= nil then -- 1017
		fe:setStagePlacement(stageVp) -- 1020
	end -- 1020
end -- 1020
function syncFrameAdapters(frameDt) -- 1024
	if input == nil then -- 1024
		return -- 1026
	end -- 1026
	local target = input.target -- 1028
	if not target.supportsTouch and not target.supportsGamepad then -- 1028
		return -- 1030
	end -- 1030
	local p = play -- 1032
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1033
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1034
		p, -- 1036
		stageVp.stageW, -- 1036
		stageVp.stageH, -- 1036
		input:isTouchMode() -- 1036
	) or ({}) -- 1036
	local isFs = false -- 1039
	if target:canToggleFullscreen() then -- 1039
		do -- 1039
			local function ____catch() -- 1039
				isFs = false -- 1044
			end -- 1044
			local ____try = pcall(function() -- 1044
				isFs = App.fullScreen -- 1042
			end) -- 1042
			if not ____try then -- 1042
				____catch() -- 1042
			end -- 1042
		end -- 1042
	end -- 1042
	local ____input_111 = input -- 1047
	local ____input_syncFrame_112 = input.syncFrame -- 1047
	local ____stageVp_103 = stageVp -- 1048
	local ____temp_104 = fe ~= nil and fe.screen or "title" -- 1050
	local ____storyRun_105 = storyRun -- 1052
	local ____isPlayMode_82 -- 1053
	if isPlayMode then -- 1053
		____isPlayMode_82 = fe and fe.cam -- 1053
	else -- 1053
		____isPlayMode_82 = nil -- 1053
	end -- 1053
	local ____input_106 = input -- 1054
	local ____temp_83 -- 1055
	if fe ~= nil then -- 1055
		____temp_83 = fe.contract:isAssistHintsEnabled() -- 1055
	else -- 1055
		____temp_83 = true -- 1055
	end -- 1055
	local ____temp_84 -- 1056
	if fe ~= nil then -- 1056
		____temp_84 = fe.audio:isAllMuted() -- 1056
	else -- 1056
		____temp_84 = false -- 1056
	end -- 1056
	local ____isFs_107 = isFs -- 1057
	local ____storyTalentBoxes_108 = storyTalentBoxes -- 1058
	local ____temp_85 -- 1059
	if p and fe then -- 1059
		____temp_85 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1059
	else -- 1059
		____temp_85 = nil -- 1059
	end -- 1059
	local ____temp_109 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1060
	local ____temp_110 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1061
	local ____p_reloadOpen_94 -- 1062
	if p and p.reloadOpen then -- 1062
		____p_reloadOpen_94 = fe and fe:getReloadWheelLayout() -- 1062
	else -- 1062
		____p_reloadOpen_94 = nil -- 1062
	end -- 1062
	local ____p_craftBench_active_99 -- 1063
	if p and p.craftBench.active then -- 1063
		____p_craftBench_active_99 = fe and fe:getCraftBenchSelectedIndex() -- 1063
	else -- 1063
		____p_craftBench_active_99 = nil -- 1063
	end -- 1063
	local ____temp_102 = fe and fe.roguelikeUi:isLedgerOpen() -- 1064
	if ____temp_102 == nil then -- 1064
		____temp_102 = false -- 1064
	end -- 1064
	____input_syncFrame_112(____input_111, { -- 1047
		viewport = ____stageVp_103, -- 1048
		mode = 1, -- 1049
		screen = ____temp_104, -- 1050
		play = p, -- 1051
		run = ____storyRun_105, -- 1052
		cam = ____isPlayMode_82, -- 1053
		input = ____input_106, -- 1054
		assistHintsEnabled = ____temp_83, -- 1055
		isMuted = ____temp_84, -- 1056
		isFullscreen = ____isFs_107, -- 1057
		storyTalentBoxes = ____storyTalentBoxes_108, -- 1058
		escortDeathBoxes = ____temp_85, -- 1059
		ledgerBox = ____temp_109, -- 1060
		talentToggleBox = ____temp_110, -- 1061
		reloadWheelLayout = ____p_reloadOpen_94, -- 1062
		craftSelectedIdx = ____p_craftBench_active_99, -- 1063
		ledgerOpen = ____temp_102, -- 1064
		dt = frameDt -- 1065
	}) -- 1065
end -- 1065
function renderTouchOverlay() -- 1069
	if input ~= nil then -- 1069
		input:renderOverlay() -- 1070
	end -- 1070
end -- 1070
function tick(frameDt) -- 1073
	appClock = appClock + math.min( -- 1074
		0.05, -- 1074
		math.max(0, frameDt) -- 1074
	) -- 1074
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1075
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1076
	if w ~= viewW or h ~= viewH then -- 1076
		viewW = w -- 1078
		viewH = h -- 1079
		applySize() -- 1080
	elseif isMobilePlatform() then -- 1080
		safeProbeTimer = safeProbeTimer + math.min( -- 1083
			0.1, -- 1083
			math.max(0, frameDt) -- 1083
		) -- 1083
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1083
			safeProbeTimer = 0 -- 1085
			refreshViewportIfSafeChanged() -- 1086
		end -- 1086
	end -- 1086
	if input == nil then -- 1086
		return -- 1090
	end -- 1090
	local prevInputMode = input.inputMode -- 1092
	syncFrameAdapters(frameDt) -- 1093
	input:update(frameDt) -- 1094
	if input.inputMode ~= prevInputMode then -- 1094
		syncFrameAdapters(0) -- 1097
	end -- 1097
	if input.userInteracted then -- 1097
		onFirstUserGesture() -- 1101
	end -- 1101
	if pendingWinSizeSaveTimer > 0 then -- 1101
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1104
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1104
			do -- 1104
				pcall(function() -- 1104
					if not App.fullScreen then -- 1104
						local ws = App.winSize -- 1108
						if ws.width >= 640 and ws.height >= 360 then -- 1108
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1110
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1111
							saveControlSettings(input.settings) -- 1112
						end -- 1112
					end -- 1112
				end) -- 1112
			end -- 1112
		end -- 1112
	end -- 1112
	if input.muteTogglePressed and fe ~= nil then -- 1112
		input.muteTogglePressed = false -- 1121
		local muted = fe.audio:toggleAllMuted() -- 1122
		input.settings.muted = muted -- 1123
		saveControlSettings(input.settings) -- 1124
	end -- 1124
	if input.fullscreenTogglePressed then -- 1124
		input.fullscreenTogglePressed = false -- 1127
		toggleFullscreen() -- 1128
	end -- 1128
	syncPowerMode() -- 1130
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1130
		startupNoticeShown = true -- 1132
		local rel = getReleaseConfig() -- 1133
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1133
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1135
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1135
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1137
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1137
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1139
		end -- 1139
	end -- 1139
	if input.artifactTogglePressed then -- 1139
		input.artifactTogglePressed = false -- 1143
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1143
			play:toggleArtifactWeapon() -- 1146
		end -- 1146
	end -- 1146
	if input.bottleCanceled and play ~= nil then -- 1146
		input.bottleCanceled = false -- 1150
		play:cancelBottleAim(input) -- 1151
	end -- 1151
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1151
		if fe:canPickStoryTalent(play) then -- 1151
			play:chooseTalent(input.pickRoom - 1) -- 1158
		end -- 1158
	end -- 1158
	input.pickRoom = 0 -- 1161
	tickFrontend(frameDt) -- 1162
	renderTouchOverlay() -- 1163
end -- 1163
function registerPlay() -- 1167
	local reg = _G.package.loaded -- 1168
	reg["watch.play"] = play -- 1169
	reg["watch.room"] = ROOMS[current + 1].key -- 1170
end -- 1170
function ensurePlay(resume) -- 1174
	if storyRun == nil then -- 1174
		storyRun = createRun(20261124, "debug", profile) -- 1178
	end -- 1178
	finishedAutosaveRetryAt = 0 -- 1180
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1181
	registerPlay() -- 1182
	clock:reset() -- 1183
	if fe ~= nil then -- 1183
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1185
	end -- 1185
end -- 1185
function applyRoomTransition(p) -- 1190
	if p.wantRoom == "" then -- 1190
		return false -- 1192
	end -- 1192
	local key = p.wantRoom -- 1194
	p.wantRoom = "" -- 1195
	local idx = roomIndexByKey(key) -- 1196
	if idx < 0 then -- 1196
		return false -- 1198
	end -- 1198
	local profileSaved = flushProfile() -- 1203
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1203
		p.restartStory = false -- 1205
		if fe ~= nil then -- 1205
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1207
			fe.screen = "epilogue" -- 1208
		end -- 1208
		if input ~= nil then -- 1208
			input:clearTransient(true) -- 1210
		end -- 1210
		return true -- 1211
	end -- 1211
	local leaving = p:drainEvents() -- 1213
	if p.restartStory then -- 1213
		local nextSource = storyRun and storyRun.source or "debug" -- 1215
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1216
		storyRun = createRun(nextSeed, nextSource, profile) -- 1217
	end -- 1217
	current = idx -- 1219
	trimUnusedCache() -- 1220
	ensurePlay() -- 1221
	local fresh = play -- 1222
	if fresh ~= nil then -- 1222
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1222
			fresh.phase = "prologue-wake" -- 1225
		end -- 1225
		fresh:adoptEvents(leaving) -- 1227
	end -- 1227
	if not p.restartStory then -- 1227
		saveCurrentSession() -- 1230
	end -- 1230
	clock:reset() -- 1232
	return true -- 1233
end -- 1233
function tickFrontend(frameDt) -- 1236
	if fe == nil or input == nil then -- 1236
		return -- 1238
	end -- 1238
	if fe.screen ~= "play" then -- 1238
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1243
		local ____profilePending_result_125 -- 1244
		if profilePending() then -- 1244
			____profilePending_result_125 = flushProfileOnFrame() -- 1244
		else -- 1244
			____profilePending_result_125 = retryCleanup -- 1244
		end -- 1244
		local resumeCleanup = ____profilePending_result_125 -- 1244
		if resumeCleanup and play ~= nil then -- 1244
			clearFinishedAutosave(play) -- 1246
		end -- 1246
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1248
		input:consumeEdges() -- 1249
		if act.type == "splashDone" then -- 1249
			fe.menus:resetInput() -- 1251
			fe.screen = "title" -- 1252
		elseif act.type == "continue" then -- 1252
			if continueOfficialStory() == nil then -- 1252
				fe:showToast("读取存档失败", 2.2) -- 1255
			end -- 1255
		elseif act.type == "start" or act.type == "replayStory" then -- 1255
			if clearSessionForRestart() then -- 1255
				enterPlayRoom( -- 1258
					officialStartIndex(), -- 1258
					"official", -- 1258
					true -- 1258
				) -- 1258
			end -- 1258
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1258
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1258
				fe.menus:confirmUnsavedExit(act) -- 1261
			else -- 1261
				enterPlayRoom( -- 1263
					act.roomIndex, -- 1263
					"chapter", -- 1263
					false, -- 1263
					nil, -- 1263
					act.route -- 1263
				) -- 1263
			end -- 1263
		elseif act.type == "openChapters" then -- 1263
			fe.menus:openChapters() -- 1266
			fe.screen = "chapters" -- 1267
		elseif act.type == "openControls" then -- 1267
			fe.menus:resetInput() -- 1269
			fe.screen = "controls" -- 1270
		elseif act.type == "openSaves" then -- 1270
			fe.menus:openSaves(false) -- 1272
			fe.screen = "saves" -- 1273
		elseif act.type == "openSettings" then -- 1273
			fe.menus:openSettings() -- 1275
			fe.screen = "settings" -- 1276
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1276
			if loadOfficialSlot(act.slot) ~= nil then -- 1276
				fe:showToast( -- 1279
					"已读取" .. slotDisplayName(act.slot), -- 1279
					2 -- 1279
				) -- 1279
			else -- 1279
				fe:showToast("读取存档失败", 2.2) -- 1281
			end -- 1281
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1281
			deleteSaveSlotById(act.slot) -- 1284
		elseif act.type == "openHistory" then -- 1284
			fe.menus:openHistory(true) -- 1286
			fe.screen = "history" -- 1287
		elseif act.type == "backEpilogue" then -- 1287
			fe.menus:resetInput() -- 1289
			fe.screen = "epilogue" -- 1290
		elseif act.type == "backTitle" then -- 1290
			fe.menus:resetInput() -- 1292
			fe.screen = "title" -- 1293
		elseif act.type == "backPause" then -- 1293
			fe.menus:resetInput() -- 1295
			fe.screen = "play" -- 1296
		elseif act.type == "quit" then -- 1296
			quitGame() -- 1298
		end -- 1298
		return -- 1300
	end -- 1300
	if play == nil then -- 1300
		ensurePlay() -- 1305
	end -- 1305
	if play == nil then -- 1305
		return -- 1308
	end -- 1308
	local p = play -- 1310
	p.aimX = input.mx -- 1312
	p.aimY = input.my -- 1313
	local zoneTap = input.touchZoneTap -- 1315
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1315
		input.touchZoneTap = "" -- 1316
	end -- 1316
	if not p.paused and zoneTap ~= "" then -- 1316
		if zoneTap == "tactical:use" then -- 1316
			p:useTacticalItem() -- 1321
			input.fire.pressed = false -- 1322
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1322
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1324
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1324
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1326
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1326
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1328
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1328
			fe.roguelikeUi:closeLedger() -- 1330
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08) -- 1331
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1331
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1333
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1333
			fe:confirmCraftBenchFromTouch(p) -- 1335
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1335
			local cIdx = __TS__ParseInt( -- 1337
				string.sub(zoneTap, 12), -- 1337
				10 -- 1337
			) -- 1337
			if cIdx >= 0 then -- 1337
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1339
			end -- 1339
		end -- 1339
	end -- 1339
	if not p.paused and p.escortFailed then -- 1339
		local deathAction = "" -- 1346
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1346
			deathAction = "retry" -- 1348
		elseif zoneTap == "escort:title" then -- 1348
			deathAction = "title" -- 1350
		else -- 1350
			if input.navLeft or input.navPrevTab then -- 1350
				fe.roguelikeUi.deathSelected = 0 -- 1353
			elseif input.navRight or input.navNextTab then -- 1353
				fe.roguelikeUi.deathSelected = 1 -- 1355
			end -- 1355
			if input.pause.pressed or input.navBack then -- 1355
				deathAction = "title" -- 1358
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1358
				deathAction = "retry" -- 1360
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1360
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1362
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1362
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1365
			end -- 1365
		end -- 1365
		if deathAction == "retry" then -- 1365
			input:consumeEdges() -- 1369
			p:confirmEscortRestart() -- 1370
			applyRoomTransition(p) -- 1371
			return -- 1372
		end -- 1372
		if deathAction == "title" then -- 1372
			input:consumeEdges() -- 1375
			fe.audio:stopRoomTransient() -- 1376
			fe.menus:resetInput() -- 1377
			fe.screen = "title" -- 1378
			input:clearTransient(true) -- 1379
			return -- 1380
		end -- 1380
		input.pause.pressed = false -- 1382
		input.retry.pressed = false -- 1383
		input.fire.pressed = false -- 1384
	end -- 1384
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1384
		clock:reset() -- 1388
		fe:renderPlay( -- 1389
			frameDt, -- 1389
			p, -- 1389
			input, -- 1389
			stageVp.stageW, -- 1389
			stageVp.stageH -- 1389
		) -- 1389
		input:consumeEdges() -- 1390
		return -- 1391
	end -- 1391
	local offers = p:getStoryTalentOffers() -- 1394
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1394
		if fe.hud.talentSelected >= #offers then -- 1394
			fe.hud.talentSelected = 0 -- 1397
		end -- 1397
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1397
			local idx = __TS__ParseInt( -- 1400
				string.sub(zoneTap, 8), -- 1400
				10 -- 1400
			) -- 1400
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1400
				fe.hud.talentSelected = idx -- 1402
				input.fire.pressed = false -- 1403
			end -- 1403
		else -- 1403
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1406
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1409
			if totalDelta ~= 0 then -- 1409
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1411
				input.talentDelta = 0 -- 1412
			end -- 1412
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1412
				p:chooseTalent(fe.hud.talentSelected) -- 1415
				input.talentConfirm = false -- 1416
				input.fire.pressed = false -- 1417
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1417
				input.fire.pressed = false -- 1420
			end -- 1420
		end -- 1420
	end -- 1420
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1420
		if input.navConfirm then -- 1420
			input.interact.pressed = true -- 1428
		end -- 1428
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1430
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1430
			local profileSaved = flushProfile() -- 1432
			if profileSaved then -- 1432
				clearFinishedAutosave(p) -- 1433
			end -- 1433
			fe.audio:stopRoomTransient() -- 1434
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1435
			fe.screen = "epilogue" -- 1439
			input:clearTransient(true) -- 1440
			input:consumeEdges() -- 1441
			return -- 1442
		end -- 1442
	end -- 1442
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1442
		p:closeCraftBench() -- 1447
		input:consumeEdges() -- 1448
		return -- 1449
	end -- 1449
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1449
		input.pause.pressed = true -- 1452
		input.fire.pressed = false -- 1453
		input.fire.held = false -- 1454
		input.uiPressed = false -- 1455
	end -- 1455
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1455
		p.paused = true -- 1458
		p:cancelBottleAim(input) -- 1459
		saveCurrentSession() -- 1460
		fe.menus:openPause() -- 1461
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1462
		input:clearTransient(true) -- 1463
		input:consumeEdges() -- 1464
	end -- 1464
	if p.paused then -- 1464
		clock:reset() -- 1469
		local pauseAct = fe:renderPlay( -- 1470
			frameDt, -- 1470
			p, -- 1470
			input, -- 1470
			stageVp.stageW, -- 1470
			stageVp.stageH -- 1470
		) -- 1470
		input:consumeEdges() -- 1471
		if pauseAct.type == "resume" then -- 1471
			p.paused = false -- 1473
		elseif pauseAct.type == "retry" then -- 1473
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1473
				p:restartEscortRun() -- 1476
				applyRoomTransition(p) -- 1477
			else -- 1477
				ensurePlay({checkpoint = p.checkpoint}) -- 1479
			end -- 1479
		elseif pauseAct.type == "openChapters" then -- 1479
			fe.audio:stopRoomTransient() -- 1482
			fe.audio:setPaused(false) -- 1483
			fe.menus:openChapters(current, p.storyRoute) -- 1484
			fe.screen = "chapters" -- 1485
		elseif pauseAct.type == "toggleFullscreen" then -- 1485
			toggleFullscreen() -- 1487
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1487
			saveToManualSlot(pauseAct.slot) -- 1489
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1489
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1489
				fe:showToast( -- 1492
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1492
					2 -- 1492
				) -- 1492
			else -- 1492
				fe:showToast("读取存档失败", 2.2) -- 1494
			end -- 1494
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1494
			deleteSaveSlotById(pauseAct.slot) -- 1497
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1497
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1497
				fe.menus:confirmUnsavedExit(pauseAct) -- 1500
			elseif pauseAct.type == "quit" then -- 1500
				quitGame(false) -- 1502
			else -- 1502
				fe.menus:refreshSaveSlots() -- 1504
				fe.audio:stopRoomTransient() -- 1505
				trimUnusedCache() -- 1506
				fe.menus:resetInput() -- 1507
				fe.screen = "title" -- 1508
			end -- 1508
		end -- 1508
		return -- 1511
	end -- 1511
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1514
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1515
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1515
		input:consumeEdges() -- 1518
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1518
			p:restartEscortRun() -- 1521
			applyRoomTransition(p) -- 1522
		else -- 1522
			ensurePlay({checkpoint = p.checkpoint}) -- 1525
		end -- 1525
		return -- 1527
	end -- 1527
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1530
	if worldPromptClick == "tap" then -- 1530
		input.interact.pressed = true -- 1532
		input.interact.held = true -- 1533
		input.frameInteractPressed = true -- 1534
		input.fire.pressed = false -- 1535
		input.fire.held = false -- 1536
	elseif worldPromptClick == "hold" then -- 1536
		if input.uiPressed or input.fire.pressed then -- 1536
			input.interact.pressed = true -- 1539
			input.frameInteractPressed = true -- 1540
		end -- 1540
		input.interact.held = true -- 1542
		input.fire.pressed = false -- 1543
		input.fire.held = false -- 1544
	end -- 1544
	local steps = clock:advance(frameDt) -- 1547
	local i = 0 -- 1548
	do -- 1548
		i = 0 -- 1549
		while i < steps do -- 1549
			input:beginStep(i == 0) -- 1550
			p:update(STEP, input) -- 1551
			input:endStep() -- 1552
			if p.wantRoom ~= "" then -- 1552
				break -- 1554
			end -- 1554
			i = i + 1 -- 1549
		end -- 1549
	end -- 1549
	if applyRoomTransition(p) then -- 1549
		return -- 1560
	end -- 1560
	local profileSaved = flushProfileOnFrame() -- 1564
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1564
		runPlaySeconds = runPlaySeconds + math.min( -- 1566
			0.1, -- 1566
			math.max(0, frameDt) -- 1566
		) -- 1566
		autosaveTimer = autosaveTimer + math.min( -- 1567
			0.1, -- 1567
			math.max(0, frameDt) -- 1567
		) -- 1567
		if autosaveCooldown > 0 then -- 1567
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1569
		end -- 1569
	end -- 1569
	if p.run.finished then -- 1569
		if profileSaved then -- 1569
			clearFinishedAutosave(p) -- 1573
		end -- 1573
	elseif p.sessionDirty then -- 1573
		if appClock >= autosaveRetryAt then -- 1573
			saveCurrentSession() -- 1575
		end -- 1575
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1575
		local sig = sessionMilestoneSignature(p) -- 1577
		if lastAutosaveSig == "" then -- 1577
			lastAutosaveSig = sig -- 1579
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1579
			saveCurrentSession() -- 1581
		end -- 1581
	end -- 1581
	fe:renderPlay( -- 1584
		frameDt, -- 1584
		p, -- 1584
		input, -- 1584
		stageVp.stageW, -- 1584
		stageVp.stageH -- 1584
	) -- 1584
end -- 1584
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
	if fe == nil then -- 183
		return -- 185
	end -- 185
	if fe.screen == "splash" then -- 185
		fe.menus:resetSplash() -- 188
		fe.screen = "title" -- 189
		fe.menus:resetInput() -- 190
		return -- 191
	end -- 191
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 191
		fe.menus:triggerBack() -- 194
		return -- 195
	end -- 195
	if fe.screen == "title" then -- 195
		if not canQuitApp() then -- 195
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 199
			return -- 200
		end -- 200
		if appClock - lastBackPressClock <= 2 then -- 200
			quitGame() -- 203
		else -- 203
			lastBackPressClock = appClock -- 205
			fe:showToast("再按一次返回退出游戏", 2) -- 206
		end -- 206
		return -- 208
	end -- 208
	if fe.screen == "play" and play ~= nil then -- 208
		if play.escortFailed then -- 208
			fe.audio:stopRoomTransient() -- 212
			fe.menus:resetInput() -- 213
			fe.screen = "title" -- 214
			if input ~= nil then -- 214
				input:clearTransient(true) -- 215
			end -- 215
			return -- 216
		end -- 216
		if fe.roguelikeUi:isLedgerOpen() then -- 216
			fe.roguelikeUi:closeLedger() -- 219
			return -- 220
		end -- 220
		if play.paused then -- 220
			fe.menus:triggerBack() -- 223
			return -- 224
		end -- 224
		if play.craftBench.active then -- 224
			play:closeCraftBench() -- 227
			return -- 228
		end -- 228
		play.paused = true -- 230
		play:cancelBottleAim(input) -- 231
		saveCurrentSession() -- 232
		fe.menus:openPause() -- 233
		if input ~= nil then -- 233
			input:clearTransient(true) -- 234
		end -- 234
	end -- 234
end -- 183
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 243
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 245
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 245
		quitGame() -- 247
		return -- 248
	end -- 248
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 251
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 251
		fe.screen = "play" -- 253
	end -- 253
	if fe.screen == "splash" then -- 253
		fe.menus:resetSplash() -- 256
		fe.screen = "title" -- 257
		fe.menus:focusQuit("title") -- 258
		fe:showToast( -- 259
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 259
			2.6 -- 259
		) -- 259
		return -- 260
	end -- 260
	if fe.screen == "play" and play ~= nil then -- 260
		if fe.roguelikeUi:isLedgerOpen() then -- 260
			fe.roguelikeUi:closeLedger() -- 264
		end -- 264
		if not play.paused then -- 264
			if play.craftBench.active then -- 264
				play:closeCraftBench() -- 268
			end -- 268
			play.paused = true -- 270
			play:cancelBottleAim(input) -- 271
			local saved = saveCurrentSession() -- 272
			fe.menus:openPause() -- 273
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 274
			if input ~= nil then -- 274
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
	if fe.screen == "title" then -- 283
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
	if startScreen == "splash" then -- 607
		fe.menus:resetSplash() -- 609
	end -- 609
	fe.menus:refreshSaveSlots() -- 611
	fe:setVisible(true) -- 612
	input = __TS__New(Input) -- 614
	fe.audio:applyUserVolumes(input.settings) -- 615
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 616
	if input.settings.muted then -- 616
		fe.audio:setAllMuted(true) -- 618
	end -- 618
	fe.menus.onToggleFullscreen = function() -- 620
		toggleFullscreen() -- 621
	end -- 620
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 620
		do -- 620
			pcall(function() -- 620
				if input.settings.fullscreen then -- 620
					if not App.fullScreen then -- 620
						App.fullScreen = true -- 628
					end -- 628
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 628
					local curSize = App.winSize -- 631
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 631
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
			end, -- 646
			onToggleFullscreen = function() -- 649
				toggleFullscreen() -- 650
			end, -- 649
			onKeyDownEvent = function(____, key) -- 652
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 652
					if key == "1" or key == "2" or key == "3" then -- 652
						if input ~= nil then -- 652
							input:requestPickRoom(__TS__Number(key)) -- 655
						end -- 655
						return -- 656
					end -- 656
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 656
						play:toggleArtifactWeapon() -- 659
						return -- 660
					end -- 660
				end -- 660
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 663
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 663
					fe.menus:onKeyEvent(key) -- 665
				end -- 665
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 665
					if key == "E" then -- 665
						input.interact.pressed = true -- 669
					elseif key == "Space" then -- 669
						input.jump.pressed = true -- 671
					elseif key == "Escape" then -- 671
						input.pause.pressed = true -- 673
					end -- 673
				end -- 673
			end -- 652
		} -- 652
	) -- 652
	parent:gslot( -- 680
		"AppChange", -- 680
		function(settingName) -- 680
			if settingName == "Size" then -- 680
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 682
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 683
				if curW > 0 and curH > 0 then -- 683
					viewW = curW -- 685
					viewH = curH -- 686
					applySize() -- 687
				end -- 687
				if input ~= nil and isDesktopNative() then -- 687
					pendingWinSizeSaveTimer = 0.45 -- 690
				end -- 690
				return -- 692
			end -- 692
			if input == nil or not isDesktopNative() then -- 692
				return -- 695
			end -- 695
			if settingName == "FullScreen" then -- 695
				do -- 695
					pcall(function() -- 695
						input.settings.fullscreen = App.fullScreen -- 699
						saveControlSettings(input.settings) -- 700
					end) -- 700
				end -- 700
			end -- 700
		end -- 680
	) -- 680
	parent:gslot( -- 708
		"AppEvent", -- 708
		function(eventType, payload) -- 708
			if eventType == "BackButton" then -- 708
				handleBackButton() -- 710
				return -- 711
			end -- 711
			if eventType == "LowMemory" then -- 711
				trimUnusedCache() -- 714
				return -- 715
			end -- 715
			if eventType == "WindowClose" then -- 715
				handleWindowClose(type(payload) == "number" and payload or nil) -- 718
				return -- 719
			end -- 719
			if eventType == "Quit" or eventType == "Shutdown" then -- 719
				flushProfile() -- 722
				saveCurrentSession() -- 723
				if input ~= nil then -- 723
					input:clearTransient(false) -- 724
				end -- 724
				return -- 725
			end -- 725
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 725
				windowFocused = false -- 728
				flushProfile() -- 729
				saveCurrentSession() -- 730
				if input ~= nil then -- 730
					input:clearTransient(true) -- 731
				end -- 731
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 731
					play.paused = true -- 733
					play:cancelBottleAim(input) -- 734
					fe.menus:openPause() -- 735
				end -- 735
				if fe ~= nil then -- 735
					fe.audio:setPaused(true) -- 738
				end -- 738
				syncPowerMode() -- 740
				return -- 741
			end -- 741
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 741
				windowFocused = true -- 744
				if fe ~= nil then -- 744
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 746
					fe.audio:setPaused(paused) -- 747
				end -- 747
				syncPowerMode() -- 749
				if isMobilePlatform() then -- 749
					safeProbeTimer = 0 -- 751
					refreshViewportIfSafeChanged() -- 752
				end -- 752
			end -- 752
		end -- 708
	) -- 708
	viewW = View.size.width -- 757
	viewH = View.size.height -- 758
	applySize() -- 759
	local reg = _G.package.loaded -- 762
	reg["watch.input"] = input -- 763
	reg["watch.touch"] = input:getTouchRouter() -- 764
	reg["watch.gamepad"] = input:getGamepadRouter() -- 765
	reg["watch.fe"] = { -- 766
		setScreen = function(sc) -- 767
			if fe == nil then -- 767
				return -- 769
			end -- 769
			clock:reset() -- 771
			fe.screen = sc -- 772
			if sc == "splash" then -- 772
				fe.menus:resetSplash() -- 774
			elseif sc == "chapters" then -- 774
				fe.menus:openChapters() -- 776
			elseif sc == "epilogue" then -- 776
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 778
			elseif sc == "history" then -- 778
				fe.menus:openHistory(false) -- 783
			else -- 783
				fe.menus:resetInput() -- 785
			end -- 785
			if sc == "play" then -- 785
				ensurePlay() -- 788
			end -- 788
		end, -- 767
		jumpRoom = function(keyOrIdx) -- 791
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 792
			if idx >= 0 and idx < #ROOMS then -- 792
				enterPlayRoom(idx, "debug") -- 794
			end -- 794
		end, -- 791
		getPlay = function() return play end, -- 797
		getFrontend = function() return fe end, -- 798
		startStory = function(seed) -- 800
			enterPlayRoom( -- 801
				officialStartIndex(), -- 801
				"official", -- 801
				true, -- 801
				seed -- 801
			) -- 801
			return play -- 802
		end, -- 800
		previewChapter = function(idx, routeOrSeed, seed) -- 805
			enterPlayRoom( -- 806
				idx, -- 806
				"chapter", -- 806
				false, -- 806
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 806
				type(routeOrSeed) == "string" and routeOrSeed or nil -- 807
			) -- 807
			return play -- 808
		end, -- 805
		getStoryRun = function() return storyRun end, -- 810
		getProfilePending = function() return profilePending() end, -- 811
		flushProfileNow = function() return flushProfile() end, -- 812
		getProfile = function() return profile end, -- 814
		getProfileStatus = function() return profileStatus end, -- 815
		getProfileDetail = function() return profileDetail end, -- 816
		useTestSave = function(name) -- 817
			setSaveFile(name) -- 818
			setSessionFile(name == "" and "" or name .. ".session") -- 819
			clearProfilePending() -- 820
			local loaded = loadSave() -- 821
			profile = loaded.state -- 822
			profileStatus = loaded.status -- 823
			profileDetail = loaded.detail -- 824
			if fe ~= nil then -- 824
				fe.menus:refreshSaveSlots() -- 825
			end -- 825
		end, -- 817
		useTestSession = function(name) -- 827
			setSessionFile(name) -- 828
			if fe ~= nil then -- 828
				fe.menus:refreshSaveSlots() -- 829
			end -- 829
		end, -- 827
		getSessionFile = getSessionFile, -- 831
		hasSessionSave = hasSessionSave, -- 832
		saveSessionNow = function() return saveCurrentSession() end, -- 833
		clearSessionNow = function() -- 834
			local ok = clearSession() -- 835
			if fe ~= nil then -- 835
				fe.menus:refreshSaveSlots() -- 836
			end -- 836
			return ok -- 837
		end, -- 834
		continueStory = function() return continueOfficialStory() end, -- 839
		listSaveSlots = function() return listSaveSlots() end, -- 840
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 841
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 842
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 843
		canSaveSession = function() return canSaveSession() end, -- 844
		saveNow = function() return saveSave(profile) end, -- 845
		getSaveFile = getSaveFile, -- 846
		isRelease = function() return isReleaseBuild() end, -- 847
		getReleaseVersion = function() -- 848
			local ____opt_55 = getReleaseConfig() -- 848
			return ____opt_55 and ____opt_55.version or "dev" -- 848
		end, -- 848
		toggleFullscreen = function() return toggleFullscreen() end, -- 849
		quitGame = function() return quitGame() end, -- 850
		handleBackButton = function() return handleBackButton() end, -- 851
		getViewport = function() return stageVp end, -- 852
		getTargetId = function() return getActiveTarget().id end, -- 853
		getTouchController = function() return input and input:getTouchControls() end, -- 854
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 855
		getGamepad = function() return input and input:getGamepadRouter() end, -- 856
		setGamepadSim = function(state) -- 857
			if input ~= nil then -- 857
				input:setGamepadSim(state) -- 858
			end -- 858
		end, -- 857
		injectTouch = function(phase, id, x, y, fromMouse) -- 860
			if input ~= nil then -- 860
				input:injectTouch( -- 861
					phase, -- 861
					id, -- 861
					x, -- 861
					y, -- 861
					fromMouse -- 861
				) -- 861
			end -- 861
		end, -- 860
		injectMouseEvent = function(phase, x, y, button) -- 863
			if input ~= nil then -- 863
				input:injectMouseEvent(phase, x, y, button) -- 864
			end -- 864
		end, -- 863
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 866
		setInputMode = function(m) -- 867
			if input ~= nil then -- 867
				input:setInputMode(m) -- 868
			end -- 868
		end, -- 867
		setModePref = function(pref) -- 870
			if input ~= nil then -- 870
				input:setModePref(pref) -- 871
			end -- 871
		end, -- 870
		applyViewportForTest = function(w, h) -- 873
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 873
				testViewportOverride = {w = w, h = h} -- 875
				viewW = w -- 876
				viewH = h -- 877
			else -- 877
				testViewportOverride = nil -- 879
				viewW = View.size.width -- 880
				viewH = View.size.height -- 881
			end -- 881
			applySize() -- 883
			return stageVp -- 884
		end, -- 873
		getToast = function() return fe and fe:getToastText() or "" end -- 886
	} -- 886
	if startScreen == "play" then -- 886
		ensurePlay() -- 890
	end -- 890
	parent:schedule(function(frameDt) -- 893
		tick(frameDt) -- 894
		return false -- 895
	end) -- 893
end -- 597
return ____exports -- 597
