-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown -- 1
local ____Dora = require("Dora") -- 1
local App = ____Dora.App -- 1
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
local canQuitApp = ____platform.canQuitApp -- 11
local canToggleFullscreen = ____platform.canToggleFullscreen -- 12
local computeStageViewport = ____platform.computeStageViewport -- 13
local getReleaseConfig = ____platform.getReleaseConfig -- 14
local isDesktopNative = ____platform.isDesktopNative -- 15
local isReleaseMode = ____platform.isReleaseMode -- 16
local ____frontend = require("Script.watch.fe.frontend") -- 18
local WatchFrontend = ____frontend.WatchFrontend -- 18
local ____run = require("Script.watch.run") -- 19
local createRun = ____run.createRun -- 19
local createStoryTalents = ____run.createStoryTalents -- 19
local normalizeLegacyTalent = ____run.normalizeLegacyTalent -- 19
local ____save = require("Script.watch.save") -- 20
local emptySave = ____save.emptySave -- 21
local loadSave = ____save.loadSave -- 21
local saveSave = ____save.saveSave -- 21
local setSaveFile = ____save.setSaveFile -- 21
local getSaveFile = ____save.getSaveFile -- 21
local markProfilePending = ____save.markProfilePending -- 22
local flushSaveProfile = ____save.flushProfile -- 22
local clearProfilePending = ____save.clearProfilePending -- 22
local profilePending = ____save.profilePending -- 22
local saveSession = ____save.saveSession -- 23
local clearSession = ____save.clearSession -- 23
local hasSessionSave = ____save.hasSessionSave -- 23
local setSessionFile = ____save.setSessionFile -- 23
local getSessionFile = ____save.getSessionFile -- 23
local listSaveSlots = ____save.listSaveSlots -- 24
local loadSlot = ____save.loadSlot -- 24
local saveSlot = ____save.saveSlot -- 24
local deleteSlot = ____save.deleteSlot -- 24
local nowUnixSeconds = ____save.nowUnixSeconds -- 24
function randomRunSeed() -- 62
	return math.max( -- 63
		1, -- 63
		math.floor(math.abs(App.rand)) % 2147483646 -- 63
	) -- 63
end -- 63
function syncPowerMode() -- 70
	if not isDesktopNative() then -- 70
		return -- 72
	end -- 72
	local wantIdle = not windowFocused -- 75
	if lastAppliedIdle == wantIdle then -- 75
		return -- 77
	end -- 77
	lastAppliedIdle = wantIdle -- 79
	do -- 79
		pcall(function() -- 79
			App.idled = wantIdle -- 81
		end) -- 81
	end -- 81
end -- 81
function onFirstUserGesture() -- 87
	if audioUnlocked or fe == nil then -- 87
		return -- 89
	end -- 89
	audioUnlocked = true -- 91
	fe.audio:unlockAndResyncAfterGesture() -- 92
end -- 92
function toggleFullscreen() -- 95
	if not canToggleFullscreen() then -- 95
		return false -- 97
	end -- 97
	do -- 97
		local function ____catch() -- 97
			return true, false -- 108
		end -- 108
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 108
			local next = not App.fullScreen -- 100
			App.fullScreen = next -- 101
			if input ~= nil then -- 101
				input.settings.fullscreen = next -- 103
				saveControlSettings(input.settings) -- 104
			end -- 104
			return true, next -- 106
		end) -- 106
		if not ____try then -- 106
			____hasReturned, ____returnValue = ____catch() -- 106
		end -- 106
		if ____hasReturned then -- 106
			return ____returnValue -- 99
		end -- 99
	end -- 99
end -- 99
function slotDisplayName(slot) -- 112
	if slot == "auto" then -- 112
		return "自动存档" -- 113
	end -- 113
	if slot == 1 then -- 113
		return "档案一" -- 114
	end -- 114
	if slot == 2 then -- 114
		return "档案二" -- 115
	end -- 115
	return "档案三" -- 116
end -- 116
function quitGame(saveBeforeQuit) -- 119
	if saveBeforeQuit == nil then -- 119
		saveBeforeQuit = true -- 119
	end -- 119
	flushProfile() -- 120
	if saveBeforeQuit then -- 120
		saveCurrentSession() -- 121
	end -- 121
	if input ~= nil and isDesktopNative() then -- 121
		do -- 121
			pcall(function() -- 121
				input.settings.fullscreen = App.fullScreen -- 124
				if not App.fullScreen then -- 124
					local ws = App.winSize -- 126
					if ws.width >= 640 and ws.height >= 360 then -- 126
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 128
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 129
					end -- 129
				end -- 129
				saveControlSettings(input.settings) -- 132
			end) -- 132
		end -- 132
	end -- 132
	if input ~= nil then -- 132
		input:clearTransient(false) -- 137
	end -- 137
	if fe ~= nil then -- 137
		fe.audio:stopRoomTransient() -- 139
	end -- 139
	if not canQuitApp() then -- 139
		current = 0 -- 143
		play = nil -- 144
		clock:reset() -- 145
		if fe ~= nil then -- 145
			fe.audio:stopRoomTransient() -- 147
			fe.screen = "title" -- 148
			fe.menus:resetInput() -- 149
		end -- 149
		return -- 151
	end -- 151
	App:shutdown() -- 153
end -- 153
function canSaveSession() -- 270
	if fe == nil or play == nil or storyRun == nil then -- 270
		return false -- 272
	end -- 272
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 274
	if fe.screen ~= "play" and not pausedChapters then -- 274
		return false -- 276
	end -- 276
	if storyRun.source ~= "official" or play.run.finished then -- 276
		return false -- 279
	end -- 279
	if play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 279
		return false -- 282
	end -- 282
	return true -- 284
end -- 284
function clearSessionForRestart(profileSaved) -- 288
	if profileSaved == nil then -- 288
		profileSaved = flushProfile() -- 288
	end -- 288
	if not profileSaved then -- 288
		if fe ~= nil then -- 288
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 290
		end -- 290
		return false -- 291
	end -- 291
	if not clearSession() then -- 291
		if fe ~= nil then -- 291
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 294
		end -- 294
		return false -- 295
	end -- 295
	if fe ~= nil then -- 295
		fe.menus:refreshSaveSlots() -- 297
	end -- 297
	return true -- 298
end -- 298
function exportSessionWithMeta() -- 301
	if play == nil then -- 301
		return nil -- 303
	end -- 303
	local snap = play:exportSession() -- 305
	snap.savedAt = nowUnixSeconds() -- 306
	snap.playSeconds = math.max( -- 307
		0, -- 307
		math.floor(runPlaySeconds) -- 307
	) -- 307
	return snap -- 308
end -- 308
function sessionMilestoneSignature(p) -- 311
	local inv = p.run.inventory -- 312
	local takenCount = 0 -- 313
	for k in pairs(p.run.taken) do -- 314
		if p.run.taken[k] == true then -- 314
			takenCount = takenCount + 1 -- 315
		end -- 315
	end -- 315
	local segCount = 0 -- 317
	for k in pairs(p.run.story.segments) do -- 318
		if p.run.story.segments[k] == true then -- 318
			segCount = segCount + 1 -- 319
		end -- 319
	end -- 319
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 321
end -- 321
function saveCurrentSession() -- 334
	if not canSaveSession() or play == nil then -- 334
		return false -- 336
	end -- 336
	local snap = exportSessionWithMeta() -- 338
	if snap == nil then -- 338
		return false -- 340
	end -- 340
	local ok = saveSession(snap) -- 342
	play.sessionDirty = not ok -- 343
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 344
	if ok then -- 344
		autosaveTimer = 0 -- 346
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 347
		lastAutosaveSig = sessionMilestoneSignature(play) -- 348
	end -- 348
	if fe ~= nil then -- 348
		fe.menus:refreshSaveSlots() -- 350
	end -- 350
	return ok -- 351
end -- 351
function saveToManualSlot(slot) -- 354
	if not canSaveSession() or play == nil then -- 354
		if fe ~= nil then -- 354
			fe:showToast("当前段落无法手动存档", 2) -- 356
		end -- 356
		return false -- 357
	end -- 357
	local snap = exportSessionWithMeta() -- 359
	if snap == nil then -- 359
		return false -- 361
	end -- 361
	local ok = saveSlot(slot, snap) -- 363
	if fe ~= nil then -- 363
		fe.menus:refreshSaveSlots() -- 364
	end -- 364
	if ok then -- 364
		if fe ~= nil then -- 364
			fe:showToast( -- 366
				"已保存至" .. slotDisplayName(slot), -- 366
				2 -- 366
			) -- 366
		end -- 366
	else -- 366
		if fe ~= nil then -- 366
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 368
		end -- 368
	end -- 368
	return ok -- 370
end -- 370
function deleteSaveSlotById(slot) -- 373
	local ok = deleteSlot(slot) -- 374
	if fe ~= nil then -- 374
		fe.menus:refreshSaveSlots() -- 375
	end -- 375
	if fe ~= nil then -- 375
		fe:showToast( -- 376
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 376
			2 -- 376
		) -- 376
	end -- 376
	return ok -- 377
end -- 377
function continueOfficialStory() -- 380
	return loadOfficialSlot("auto") -- 381
end -- 381
function loadOfficialSlot(slot) -- 384
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 384
		play:confirmEscortRestart() -- 387
		applyRoomTransition(play) -- 388
		if fe ~= nil then -- 388
			fe.screen = "play" -- 389
		end -- 389
		return play -- 390
	end -- 390
	local res = loadSlot(slot) -- 392
	if res.status ~= "ok" or res.state == nil then -- 392
		if fe ~= nil then -- 392
			fe.menus:refreshSaveSlots() -- 394
		end -- 394
		return nil -- 395
	end -- 395
	local s = res.state -- 397
	local idx = roomIndexByKey(s.roomKey) -- 398
	if idx < 0 then -- 398
		return nil -- 400
	end -- 400
	autosaveRetryAt = 0 -- 402
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 403
	autosaveTimer = 0 -- 404
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 405
	lastAutosaveSig = "" -- 406
	storyRun = createRun(s.seed, "official", profile) -- 407
	storyRun.checkpoint = s.checkpoint -- 408
	storyRun.story.route = s.route -- 409
	storyRun.story.hp = s.hp -- 410
	storyRun.story.maxHp = s.maxHp -- 411
	storyRun.story.hpAtGate = s.hpAtGate -- 412
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 413
	storyRun.story.settled = s.settled -- 414
	storyRun.story.phase = s.phase -- 415
	storyRun.story.countTick = s.countTick -- 416
	storyRun.story.phaseTick = s.phaseTick -- 417
	storyRun.story.handTicks = s.handTicks -- 418
	storyRun.story.handDone = s.handDone -- 419
	storyRun.story.lineSaid = s.lineSaid -- 420
	storyRun.story.tied = s.tied -- 421
	storyRun.story.carry = s.carry -- 422
	storyRun.story.escortDone = s.escortDone -- 423
	storyRun.story.craftedWeapon = s.craftedWeapon -- 424
	storyRun.story.equippedWeapon = s.equippedWeapon -- 425
	storyRun.inventory.wood = s.wood -- 426
	storyRun.inventory.bell = s.bell -- 427
	storyRun.inventory.scrap = s.scrap -- 428
	storyRun.inventory.wedge = s.wedge -- 429
	storyRun.inventory.ammo = s.ammo -- 430
	storyRun.inventory.shield = s.shield -- 431
	storyRun.inventory.pass = s.pass -- 432
	storyRun.inventory.quickbelt = s.quickbelt -- 433
	local k = 0 -- 434
	do -- 434
		k = 0 -- 435
		while k < #s.taken do -- 435
			storyRun.taken[s.taken[k + 1]] = true -- 436
			k = k + 1 -- 435
		end -- 435
	end -- 435
	do -- 435
		k = 0 -- 438
		while k < #s.segments do -- 438
			storyRun.story.segments[s.segments[k + 1]] = true -- 439
			k = k + 1 -- 438
		end -- 438
	end -- 438
	if s.campaignRoute ~= nil then -- 438
		storyRun.route = s.campaignRoute -- 442
	end -- 442
	if s.joined ~= nil then -- 442
		storyRun.joined = s.joined -- 445
	end -- 445
	if s.c1Latch ~= nil then -- 445
		storyRun.c1Latch = s.c1Latch -- 448
	end -- 448
	if s.c2Latch ~= nil then -- 448
		storyRun.c2Latch = s.c2Latch -- 451
	end -- 451
	if s.props ~= nil then -- 451
		do -- 451
			k = 0 -- 454
			while k < #s.props do -- 454
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 455
				local pid = parts[1] -- 456
				if pid ~= nil and pid ~= "" then -- 456
					local ____storyRun_props_38 = storyRun.props -- 458
					local ____temp_34 -- 459
					if parts[2] == nil then -- 459
						____temp_34 = true -- 459
					else -- 459
						____temp_34 = parts[2] == "1" -- 459
					end -- 459
					local ____temp_36 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 460
					local ____temp_37 = parts[4] == "1" -- 461
					local ____temp_35 -- 462
					if parts[5] == "1" then -- 462
						____temp_35 = true -- 462
					else -- 462
						____temp_35 = nil -- 462
					end -- 462
					____storyRun_props_38[pid] = {broken = ____temp_34, hp = ____temp_36, wedge = ____temp_37, revealed = ____temp_35} -- 458
				end -- 458
				k = k + 1 -- 454
			end -- 454
		end -- 454
	end -- 454
	local stTalents = createStoryTalents(s.seed) -- 467
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 467
		stTalents.randomState = s.talentSeed -- 469
	end -- 469
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 469
		stTalents.attempt = s.escortAttempt -- 472
	end -- 472
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 472
		stTalents.variant = s.escortVariant -- 475
	end -- 475
	stTalents.deferred = s.talentDeferred == true -- 477
	stTalents.room = s.talentRoom or "" -- 478
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 478
		do -- 478
			k = 0 -- 480
			while k < #s.talentRanks do -- 480
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 481
				local ____temp_39 -- 482
				if parts[1] ~= nil then -- 482
					____temp_39 = normalizeLegacyTalent(parts[1]) -- 482
				else -- 482
					____temp_39 = nil -- 482
				end -- 482
				local norm = ____temp_39 -- 482
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 483
				if norm ~= nil and rk > 0 then -- 483
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 485
				end -- 485
				k = k + 1 -- 480
			end -- 480
		end -- 480
	else -- 480
		stTalents.ranks.vitality = s.talentVitality or 0 -- 490
		stTalents.ranks.focus = s.talentReload or 0 -- 491
		stTalents.ranks.guard = s.talentGuard or 0 -- 492
		stTalents.ranks.salvage = s.talentCraft or 0 -- 493
	end -- 493
	if s.talentOffers ~= nil then -- 493
		do -- 493
			k = 0 -- 496
			while k < #s.talentOffers do -- 496
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 497
				if norm ~= nil then -- 497
					local ____stTalents_offers_40 = stTalents.offers -- 497
					____stTalents_offers_40[#____stTalents_offers_40 + 1] = norm -- 499
				end -- 499
				k = k + 1 -- 496
			end -- 496
		end -- 496
	end -- 496
	storyRun.story.talents = stTalents -- 503
	current = idx -- 504
	clock:reset() -- 505
	if fe ~= nil then -- 505
		fe.screen = "play" -- 507
	end -- 507
	play = nil -- 509
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 510
	local cur = play -- 511
	if cur ~= nil then -- 511
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 511
			cur.cartAxle = s.cartAxle -- 514
			cur.cartDocked = s.cartDocked -- 515
		end -- 515
		if s.playerX ~= nil and s.playerX >= 0 then -- 515
			cur.player.x = math.max( -- 518
				cur.room.minX + 16, -- 518
				math.min(cur.room.maxX - 16, s.playerX) -- 518
			) -- 518
			cur.player.y = math.max(0, s.playerY or 0) -- 519
			if cur.room.key == "tower" and cur.player.y < TOWER_DESK.h then -- 519
				local deskLeft = cur.ox + TOWER_DESK.x -- 522
				local half = cur.player.w / 2 -- 523
				if cur.player.x + half > deskLeft and cur.player.x - half < deskLeft + TOWER_DESK.w then -- 523
					cur.player.x = deskLeft - half -- 525
				end -- 525
			end -- 525
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 525
				cur.player.depth = math.max( -- 529
					cur.room.depth.min, -- 529
					math.min(cur.room.depth.max, s.playerDepth) -- 529
				) -- 529
			end -- 529
			if cur.room.key == "village" then -- 529
				local p = cur.player -- 533
				for ____, wall in ipairs(CULVERT_WALLS) do -- 534
					local left = cur.ox + wall.x -- 535
					if p.x + p.w / 2 > left and p.x - p.w / 2 < left + wall.w and p.y < wall.y + wall.h and p.y + p.h > wall.y and overlapsDepth(p.depth, wall.depth, ACTOR_DEPTH_HALF) then -- 535
						p.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 539
						break -- 540
					end -- 540
				end -- 540
			end -- 540
		end -- 540
		if cur.room.key == "gate" then -- 540
			cur:restoreGateSession(s) -- 546
		end -- 546
		if cur.room.key == "village" then -- 546
			if s.hasBottle == true then -- 546
				cur.hasBottle = true -- 549
			end -- 549
			if s.villagePassed == true then -- 549
				cur.passed = true -- 550
			end -- 550
		end -- 550
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 550
			cur.phase = "prologue-wake" -- 559
		end -- 559
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 559
			cur.carryOn = true -- 563
			storyRun.story.carry = true -- 564
		end -- 564
	end -- 564
	return play -- 567
end -- 567
function flushProfile() -- 855
	local cur = play -- 856
	if cur ~= nil and cur.archiveDirty then -- 856
		cur.archiveDirty = false -- 858
		markProfilePending(profile) -- 859
	end -- 859
	local ok = flushSaveProfile() -- 861
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 862
	if not ok and cur ~= nil then -- 862
		cur.archiveDirty = true -- 864
	end -- 864
	return ok -- 866
end -- 866
function flushProfileOnFrame() -- 869
	if profilePending() and appClock < profileRetryAt then -- 869
		return false -- 870
	end -- 870
	return flushProfile() -- 871
end -- 871
function clearFinishedAutosave(p) -- 874
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 874
		return -- 876
	end -- 876
	if hasSessionSave() then -- 876
		if not clearSession() then -- 876
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 879
			return -- 880
		end -- 880
		if fe ~= nil then -- 880
			fe.menus:refreshSaveSlots() -- 882
		end -- 882
	end -- 882
	finishedAutosaveRetryAt = nil -- 884
end -- 884
function officialStartIndex() -- 888
	local mp = profile.museumPhase -- 889
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 890
	return inMuseum and math.max( -- 891
		0, -- 891
		roomIndexByKey("museum") -- 891
	) or 0 -- 891
end -- 891
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride) -- 894
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 894
		targetRun.story.route = "child" -- 899
		targetRun.story.settled = true -- 900
		targetRun.story.countTick = 1440 -- 901
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 901
		targetRun.story.route = "soldier" -- 904
		targetRun.story.settled = true -- 905
		targetRun.joined = true -- 906
		targetRun.story.handDone = true -- 907
		targetRun.story.tied = true -- 908
		local ____targetRun_story_79 = targetRun.story -- 909
		targetRun.story.maxHpAtGate = 3 -- 909
		____targetRun_story_79.hpAtGate = 3 -- 909
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 909
			targetRun.story.carry = true -- 911
		end -- 911
		if roomKey == "escort4" or roomKey == "escort5" then -- 911
			targetRun.inventory.wood = 2 -- 914
			targetRun.inventory.bell = 1 -- 915
		end -- 915
		if roomKey == "escort3" then -- 915
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 918
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 919
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 920
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 921
		end -- 921
	end -- 921
end -- 894
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute) -- 926
	if source == nil then -- 926
		source = "debug" -- 926
	end -- 926
	if fresh == nil then -- 926
		fresh = false -- 926
	end -- 926
	current = idx -- 927
	clock:reset() -- 928
	if fe ~= nil then -- 928
		fe.screen = "play" -- 930
	end -- 930
	play = nil -- 932
	if fresh or source == "chapter" or storyRun == nil then -- 932
		storyRun = createRun( -- 935
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 935
			source, -- 935
			profile -- 935
		) -- 935
		if fresh or source == "official" then -- 935
			autosaveRetryAt = 0 -- 937
			autosaveCooldown = 0 -- 938
			runPlaySeconds = 0 -- 939
			autosaveTimer = 0 -- 940
			lastAutosaveSig = "" -- 941
		end -- 941
		if source == "chapter" then -- 941
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 944
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute) -- 945
		end -- 945
	else -- 945
		storyRun.source = source -- 948
	end -- 948
	ensurePlay() -- 950
	local firstPlay = play -- 952
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 952
		firstPlay.phase = "prologue-wake" -- 955
	end -- 955
	flushProfile() -- 957
end -- 957
function applySize() -- 960
	if root == nil then -- 960
		return -- 962
	end -- 962
	root.size = Size(viewW, viewH) -- 964
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 965
	stageVp = computeStageViewport(viewW, viewH) -- 966
	if input ~= nil then -- 966
		input:setStageViewport(stageVp) -- 968
	end -- 968
	if fe ~= nil then -- 968
		fe:setStagePlacement(stageVp) -- 971
	end -- 971
end -- 971
function syncFrameAdapters(frameDt) -- 975
	if input == nil then -- 975
		return -- 977
	end -- 977
	local target = input.target -- 979
	if not target.supportsTouch and not target.supportsGamepad then -- 979
		return -- 981
	end -- 981
	local p = play -- 983
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 984
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 985
		p, -- 987
		stageVp.stageW, -- 987
		stageVp.stageH, -- 987
		input:isTouchMode() -- 987
	) or ({}) -- 987
	local isFs = false -- 990
	if target:canToggleFullscreen() then -- 990
		do -- 990
			local function ____catch() -- 990
				isFs = false -- 995
			end -- 995
			local ____try = pcall(function() -- 995
				isFs = App.fullScreen -- 993
			end) -- 993
			if not ____try then -- 993
				____catch() -- 993
			end -- 993
		end -- 993
	end -- 993
	local ____input_98 = input -- 998
	local ____input_syncFrame_99 = input.syncFrame -- 998
	local ____stageVp_91 = stageVp -- 999
	local ____temp_92 = fe ~= nil and fe.screen or "title" -- 1001
	local ____storyRun_93 = storyRun -- 1003
	local ____isPlayMode_82 -- 1004
	if isPlayMode then -- 1004
		____isPlayMode_82 = fe and fe.cam -- 1004
	else -- 1004
		____isPlayMode_82 = nil -- 1004
	end -- 1004
	local ____input_94 = input -- 1005
	local ____temp_83 -- 1006
	if fe ~= nil then -- 1006
		____temp_83 = fe.contract:isAssistHintsEnabled() -- 1006
	else -- 1006
		____temp_83 = true -- 1006
	end -- 1006
	local ____temp_84 -- 1007
	if fe ~= nil then -- 1007
		____temp_84 = fe.audio:isAllMuted() -- 1007
	else -- 1007
		____temp_84 = false -- 1007
	end -- 1007
	local ____isFs_95 = isFs -- 1008
	local ____storyTalentBoxes_96 = storyTalentBoxes -- 1009
	local ____temp_85 -- 1010
	if p and fe then -- 1010
		____temp_85 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1010
	else -- 1010
		____temp_85 = nil -- 1010
	end -- 1010
	local ____temp_97 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1011
	local ____temp_90 = fe and fe.roguelikeUi:isLedgerOpen() -- 1012
	if ____temp_90 == nil then -- 1012
		____temp_90 = false -- 1012
	end -- 1012
	____input_syncFrame_99(____input_98, { -- 998
		viewport = ____stageVp_91, -- 999
		mode = 1, -- 1000
		screen = ____temp_92, -- 1001
		play = p, -- 1002
		run = ____storyRun_93, -- 1003
		cam = ____isPlayMode_82, -- 1004
		input = ____input_94, -- 1005
		assistHintsEnabled = ____temp_83, -- 1006
		isMuted = ____temp_84, -- 1007
		isFullscreen = ____isFs_95, -- 1008
		storyTalentBoxes = ____storyTalentBoxes_96, -- 1009
		escortDeathBoxes = ____temp_85, -- 1010
		ledgerBox = ____temp_97, -- 1011
		ledgerOpen = ____temp_90, -- 1012
		dt = frameDt -- 1013
	}) -- 1013
end -- 1013
function renderTouchOverlay() -- 1017
	if input ~= nil then -- 1017
		input:renderOverlay() -- 1018
	end -- 1018
end -- 1018
function tick(frameDt) -- 1021
	appClock = appClock + math.min( -- 1022
		0.05, -- 1022
		math.max(0, frameDt) -- 1022
	) -- 1022
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1023
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1024
	if w ~= viewW or h ~= viewH then -- 1024
		viewW = w -- 1026
		viewH = h -- 1027
		applySize() -- 1028
	end -- 1028
	if input == nil then -- 1028
		return -- 1031
	end -- 1031
	syncFrameAdapters(frameDt) -- 1033
	input:update(frameDt) -- 1034
	if input.userInteracted then -- 1034
		onFirstUserGesture() -- 1037
	end -- 1037
	if pendingWinSizeSaveTimer > 0 then -- 1037
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1040
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1040
			do -- 1040
				pcall(function() -- 1040
					if not App.fullScreen then -- 1040
						local ws = App.winSize -- 1044
						if ws.width >= 640 and ws.height >= 360 then -- 1044
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1046
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1047
							saveControlSettings(input.settings) -- 1048
						end -- 1048
					end -- 1048
				end) -- 1048
			end -- 1048
		end -- 1048
	end -- 1048
	if input.muteTogglePressed and fe ~= nil then -- 1048
		input.muteTogglePressed = false -- 1057
		local muted = fe.audio:toggleAllMuted() -- 1058
		input.settings.muted = muted -- 1059
		saveControlSettings(input.settings) -- 1060
	end -- 1060
	if input.fullscreenTogglePressed then -- 1060
		input.fullscreenTogglePressed = false -- 1063
		toggleFullscreen() -- 1064
	end -- 1064
	syncPowerMode() -- 1066
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1066
		startupNoticeShown = true -- 1068
		local rel = getReleaseConfig() -- 1069
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1069
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1071
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1071
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1073
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1073
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1075
		end -- 1075
	end -- 1075
	if input.artifactTogglePressed then -- 1075
		input.artifactTogglePressed = false -- 1079
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1079
			play:toggleArtifactWeapon() -- 1082
		end -- 1082
	end -- 1082
	if input.bottleCanceled and play ~= nil then -- 1082
		input.bottleCanceled = false -- 1086
		play:cancelBottleAim(input) -- 1087
	end -- 1087
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1087
		if fe:canPickStoryTalent(play) then -- 1087
			play:chooseTalent(input.pickRoom - 1) -- 1094
		end -- 1094
	end -- 1094
	input.pickRoom = 0 -- 1097
	tickFrontend(frameDt) -- 1098
	renderTouchOverlay() -- 1099
end -- 1099
function registerPlay() -- 1103
	local reg = _G.package.loaded -- 1104
	reg["watch.play"] = play -- 1105
	reg["watch.room"] = ROOMS[current + 1].key -- 1106
end -- 1106
function ensurePlay(resume) -- 1110
	if storyRun == nil then -- 1110
		storyRun = createRun(20261124, "debug", profile) -- 1114
	end -- 1114
	finishedAutosaveRetryAt = 0 -- 1116
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1117
	registerPlay() -- 1118
	clock:reset() -- 1119
	if fe ~= nil then -- 1119
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1121
	end -- 1121
end -- 1121
function applyRoomTransition(p) -- 1126
	if p.wantRoom == "" then -- 1126
		return false -- 1128
	end -- 1128
	local key = p.wantRoom -- 1130
	p.wantRoom = "" -- 1131
	local idx = roomIndexByKey(key) -- 1132
	if idx < 0 then -- 1132
		return false -- 1134
	end -- 1134
	local profileSaved = flushProfile() -- 1139
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1139
		p.restartStory = false -- 1141
		if fe ~= nil then -- 1141
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1143
			fe.screen = "epilogue" -- 1144
		end -- 1144
		if input ~= nil then -- 1144
			input:clearTransient(true) -- 1146
		end -- 1146
		return true -- 1147
	end -- 1147
	local leaving = p:drainEvents() -- 1149
	if p.restartStory then -- 1149
		local nextSource = storyRun and storyRun.source or "debug" -- 1151
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1152
		storyRun = createRun(nextSeed, nextSource, profile) -- 1153
	end -- 1153
	current = idx -- 1155
	ensurePlay() -- 1156
	local fresh = play -- 1157
	if fresh ~= nil then -- 1157
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1157
			fresh.phase = "prologue-wake" -- 1160
		end -- 1160
		fresh:adoptEvents(leaving) -- 1162
	end -- 1162
	if not p.restartStory then -- 1162
		saveCurrentSession() -- 1165
	end -- 1165
	clock:reset() -- 1167
	return true -- 1168
end -- 1168
function tickFrontend(frameDt) -- 1171
	if fe == nil or input == nil then -- 1171
		return -- 1173
	end -- 1173
	if fe.screen ~= "play" then -- 1173
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1178
		local ____profilePending_result_112 -- 1179
		if profilePending() then -- 1179
			____profilePending_result_112 = flushProfileOnFrame() -- 1179
		else -- 1179
			____profilePending_result_112 = retryCleanup -- 1179
		end -- 1179
		local resumeCleanup = ____profilePending_result_112 -- 1179
		if resumeCleanup and play ~= nil then -- 1179
			clearFinishedAutosave(play) -- 1181
		end -- 1181
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1183
		input:consumeEdges() -- 1184
		if act.type == "splashDone" then -- 1184
			fe.menus:resetInput() -- 1186
			fe.screen = "title" -- 1187
		elseif act.type == "continue" then -- 1187
			if continueOfficialStory() == nil then -- 1187
				fe:showToast("读取存档失败", 2.2) -- 1190
			end -- 1190
		elseif act.type == "start" or act.type == "replayStory" then -- 1190
			if clearSessionForRestart() then -- 1190
				enterPlayRoom( -- 1193
					officialStartIndex(), -- 1193
					"official", -- 1193
					true -- 1193
				) -- 1193
			end -- 1193
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1193
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1193
				fe.menus:confirmUnsavedExit(act) -- 1196
			else -- 1196
				enterPlayRoom( -- 1198
					act.roomIndex, -- 1198
					"chapter", -- 1198
					false, -- 1198
					nil, -- 1198
					act.route -- 1198
				) -- 1198
			end -- 1198
		elseif act.type == "openChapters" then -- 1198
			fe.menus:openChapters() -- 1201
			fe.screen = "chapters" -- 1202
		elseif act.type == "openControls" then -- 1202
			fe.menus:resetInput() -- 1204
			fe.screen = "controls" -- 1205
		elseif act.type == "openSaves" then -- 1205
			fe.menus:openSaves(false) -- 1207
			fe.screen = "saves" -- 1208
		elseif act.type == "openSettings" then -- 1208
			fe.menus:openSettings() -- 1210
			fe.screen = "settings" -- 1211
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1211
			if loadOfficialSlot(act.slot) ~= nil then -- 1211
				fe:showToast( -- 1214
					"已读取" .. slotDisplayName(act.slot), -- 1214
					2 -- 1214
				) -- 1214
			else -- 1214
				fe:showToast("读取存档失败", 2.2) -- 1216
			end -- 1216
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1216
			deleteSaveSlotById(act.slot) -- 1219
		elseif act.type == "openHistory" then -- 1219
			fe.menus:openHistory(true) -- 1221
			fe.screen = "history" -- 1222
		elseif act.type == "backEpilogue" then -- 1222
			fe.menus:resetInput() -- 1224
			fe.screen = "epilogue" -- 1225
		elseif act.type == "backTitle" then -- 1225
			fe.menus:resetInput() -- 1227
			fe.screen = "title" -- 1228
		elseif act.type == "backPause" then -- 1228
			fe.menus:resetInput() -- 1230
			fe.screen = "play" -- 1231
		elseif act.type == "quit" then -- 1231
			quitGame() -- 1233
		end -- 1233
		return -- 1235
	end -- 1235
	if play == nil then -- 1235
		ensurePlay() -- 1240
	end -- 1240
	if play == nil then -- 1240
		return -- 1243
	end -- 1243
	local p = play -- 1245
	p.aimX = input.mx -- 1247
	p.aimY = input.my -- 1248
	local zoneTap = input.touchZoneTap -- 1250
	if zoneTap ~= "ledger:toggle" then -- 1250
		input.touchZoneTap = "" -- 1251
	end -- 1251
	if not p.paused and p.escortFailed then -- 1251
		local deathAction = "" -- 1255
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1255
			deathAction = "retry" -- 1257
		elseif zoneTap == "escort:title" then -- 1257
			deathAction = "title" -- 1259
		else -- 1259
			if input.navLeft or input.navPrevTab then -- 1259
				fe.roguelikeUi.deathSelected = 0 -- 1262
			elseif input.navRight or input.navNextTab then -- 1262
				fe.roguelikeUi.deathSelected = 1 -- 1264
			end -- 1264
			if input.pause.pressed or input.navBack then -- 1264
				deathAction = "title" -- 1267
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1267
				deathAction = "retry" -- 1269
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1269
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1271
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1271
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1274
			end -- 1274
		end -- 1274
		if deathAction == "retry" then -- 1274
			input:consumeEdges() -- 1278
			p:confirmEscortRestart() -- 1279
			applyRoomTransition(p) -- 1280
			return -- 1281
		end -- 1281
		if deathAction == "title" then -- 1281
			input:consumeEdges() -- 1284
			fe.audio:stopRoomTransient() -- 1285
			fe.menus:resetInput() -- 1286
			fe.screen = "title" -- 1287
			input:clearTransient(true) -- 1288
			return -- 1289
		end -- 1289
		input.pause.pressed = false -- 1291
		input.retry.pressed = false -- 1292
		input.fire.pressed = false -- 1293
	end -- 1293
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1293
		clock:reset() -- 1297
		fe:renderPlay( -- 1298
			frameDt, -- 1298
			p, -- 1298
			input, -- 1298
			stageVp.stageW, -- 1298
			stageVp.stageH -- 1298
		) -- 1298
		input:consumeEdges() -- 1299
		return -- 1300
	end -- 1300
	local offers = p:getStoryTalentOffers() -- 1303
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1303
		if fe.hud.talentSelected >= #offers then -- 1303
			fe.hud.talentSelected = 0 -- 1306
		end -- 1306
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1306
			local idx = __TS__ParseInt( -- 1309
				string.sub(zoneTap, 8), -- 1309
				10 -- 1309
			) -- 1309
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1309
				fe.hud.talentSelected = idx -- 1311
				input.fire.pressed = false -- 1312
			end -- 1312
		else -- 1312
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1315
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1318
			if totalDelta ~= 0 then -- 1318
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1320
				input.talentDelta = 0 -- 1321
			end -- 1321
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1321
				p:chooseTalent(fe.hud.talentSelected) -- 1324
				input.talentConfirm = false -- 1325
				input.fire.pressed = false -- 1326
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1326
				input.fire.pressed = false -- 1329
			end -- 1329
		end -- 1329
	end -- 1329
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1329
		if input.navConfirm then -- 1329
			input.interact.pressed = true -- 1337
		end -- 1337
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1339
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1339
			local profileSaved = flushProfile() -- 1341
			if profileSaved then -- 1341
				clearFinishedAutosave(p) -- 1342
			end -- 1342
			fe.audio:stopRoomTransient() -- 1343
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1344
			fe.screen = "epilogue" -- 1348
			input:clearTransient(true) -- 1349
			input:consumeEdges() -- 1350
			return -- 1351
		end -- 1351
	end -- 1351
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1351
		p:closeCraftBench() -- 1356
		input:consumeEdges() -- 1357
		return -- 1358
	end -- 1358
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1358
		input.pause.pressed = true -- 1361
		input.fire.pressed = false -- 1362
		input.fire.held = false -- 1363
		input.uiPressed = false -- 1364
	end -- 1364
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1364
		p.paused = true -- 1367
		p:cancelBottleAim(input) -- 1368
		saveCurrentSession() -- 1369
		fe.menus:openPause() -- 1370
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1371
		input:clearTransient(true) -- 1372
		input:consumeEdges() -- 1373
	end -- 1373
	if p.paused then -- 1373
		clock:reset() -- 1378
		local pauseAct = fe:renderPlay( -- 1379
			frameDt, -- 1379
			p, -- 1379
			input, -- 1379
			stageVp.stageW, -- 1379
			stageVp.stageH -- 1379
		) -- 1379
		input:consumeEdges() -- 1380
		if pauseAct.type == "resume" then -- 1380
			p.paused = false -- 1382
		elseif pauseAct.type == "retry" then -- 1382
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1382
				p:restartEscortRun() -- 1385
				applyRoomTransition(p) -- 1386
			else -- 1386
				ensurePlay({checkpoint = p.checkpoint}) -- 1388
			end -- 1388
		elseif pauseAct.type == "openChapters" then -- 1388
			fe.audio:stopRoomTransient() -- 1391
			fe.audio:setPaused(false) -- 1392
			fe.menus:openChapters(current, p.storyRoute) -- 1393
			fe.screen = "chapters" -- 1394
		elseif pauseAct.type == "toggleFullscreen" then -- 1394
			toggleFullscreen() -- 1396
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1396
			saveToManualSlot(pauseAct.slot) -- 1398
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1398
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1398
				fe:showToast( -- 1401
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1401
					2 -- 1401
				) -- 1401
			else -- 1401
				fe:showToast("读取存档失败", 2.2) -- 1403
			end -- 1403
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1403
			deleteSaveSlotById(pauseAct.slot) -- 1406
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1406
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1406
				fe.menus:confirmUnsavedExit(pauseAct) -- 1409
			elseif pauseAct.type == "quit" then -- 1409
				quitGame(false) -- 1411
			else -- 1411
				fe.menus:resetInput() -- 1413
				fe.screen = "title" -- 1414
			end -- 1414
		end -- 1414
		return -- 1417
	end -- 1417
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1420
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1421
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1421
		input:consumeEdges() -- 1424
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1424
			p:restartEscortRun() -- 1427
			applyRoomTransition(p) -- 1428
		else -- 1428
			ensurePlay({checkpoint = p.checkpoint}) -- 1431
		end -- 1431
		return -- 1433
	end -- 1433
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1436
	if worldPromptClick == "tap" then -- 1436
		input.interact.pressed = true -- 1438
		input.interact.held = true -- 1439
		input.frameInteractPressed = true -- 1440
		input.fire.pressed = false -- 1441
		input.fire.held = false -- 1442
	elseif worldPromptClick == "hold" then -- 1442
		if input.uiPressed or input.fire.pressed then -- 1442
			input.interact.pressed = true -- 1445
			input.frameInteractPressed = true -- 1446
		end -- 1446
		input.interact.held = true -- 1448
		input.fire.pressed = false -- 1449
		input.fire.held = false -- 1450
	end -- 1450
	local steps = clock:advance(frameDt) -- 1453
	local i = 0 -- 1454
	do -- 1454
		i = 0 -- 1455
		while i < steps do -- 1455
			input:beginStep(i == 0) -- 1456
			p:update(STEP, input) -- 1457
			input:endStep() -- 1458
			if p.wantRoom ~= "" then -- 1458
				break -- 1460
			end -- 1460
			i = i + 1 -- 1455
		end -- 1455
	end -- 1455
	if applyRoomTransition(p) then -- 1455
		return -- 1466
	end -- 1466
	local profileSaved = flushProfileOnFrame() -- 1470
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1470
		runPlaySeconds = runPlaySeconds + math.min( -- 1472
			0.1, -- 1472
			math.max(0, frameDt) -- 1472
		) -- 1472
		autosaveTimer = autosaveTimer + math.min( -- 1473
			0.1, -- 1473
			math.max(0, frameDt) -- 1473
		) -- 1473
		if autosaveCooldown > 0 then -- 1473
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1475
		end -- 1475
	end -- 1475
	if p.run.finished then -- 1475
		if profileSaved then -- 1475
			clearFinishedAutosave(p) -- 1479
		end -- 1479
	elseif p.sessionDirty then -- 1479
		if appClock >= autosaveRetryAt then -- 1479
			saveCurrentSession() -- 1481
		end -- 1481
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1481
		local sig = sessionMilestoneSignature(p) -- 1483
		if lastAutosaveSig == "" then -- 1483
			lastAutosaveSig = sig -- 1485
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1485
			saveCurrentSession() -- 1487
		end -- 1487
	end -- 1487
	fe:renderPlay( -- 1490
		frameDt, -- 1490
		p, -- 1490
		input, -- 1490
		stageVp.stageW, -- 1490
		stageVp.stageH -- 1490
	) -- 1490
end -- 1490
profile = emptySave() -- 32
profileStatus = "missing" -- 33
local profileDetail = "" -- 34
current = 0 -- 35
viewW = 0 -- 36
viewH = 0 -- 37
clock = __TS__New(StepClock) -- 41
stageVp = computeStageViewport(1280, 720) -- 42
audioUnlocked = false -- 44
appClock = 0 -- 45
local lastBackPressClock = -10 -- 46
runPlaySeconds = 0 -- 47
autosaveTimer = 0 -- 48
AUTOSAVE_INTERVAL_AFTER_WRITE = 2.5 -- 49
autosaveCooldown = 0 -- 50
autosaveRetryAt = 0 -- 51
profileRetryAt = 0 -- 52
finishedAutosaveRetryAt = 0 -- 54
lastAutosaveSig = "" -- 55
windowFocused = true -- 56
pendingWinSizeSaveTimer = -1 -- 58
startupNoticeShown = false -- 59
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 60
local function isReleaseBuild() -- 66
	return isReleaseMode() -- 67
end -- 66
local function handleBackButton() -- 156
	if fe == nil then -- 156
		return -- 158
	end -- 158
	if fe.screen == "splash" then -- 158
		fe.menus:resetSplash() -- 161
		fe.screen = "title" -- 162
		fe.menus:resetInput() -- 163
		return -- 164
	end -- 164
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 164
		fe.menus:triggerBack() -- 167
		return -- 168
	end -- 168
	if fe.screen == "title" then -- 168
		if not canQuitApp() then -- 168
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 172
			return -- 173
		end -- 173
		if appClock - lastBackPressClock <= 2 then -- 173
			quitGame() -- 176
		else -- 176
			lastBackPressClock = appClock -- 178
			fe:showToast("再按一次返回退出游戏", 2) -- 179
		end -- 179
		return -- 181
	end -- 181
	if fe.screen == "play" and play ~= nil then -- 181
		if play.escortFailed then -- 181
			fe.audio:stopRoomTransient() -- 185
			fe.menus:resetInput() -- 186
			fe.screen = "title" -- 187
			if input ~= nil then -- 187
				input:clearTransient(true) -- 188
			end -- 188
			return -- 189
		end -- 189
		if fe.roguelikeUi:isLedgerOpen() then -- 189
			fe.roguelikeUi:closeLedger() -- 192
			return -- 193
		end -- 193
		if play.paused then -- 193
			fe.menus:triggerBack() -- 196
			return -- 197
		end -- 197
		if play.craftBench.active then -- 197
			play:closeCraftBench() -- 200
			return -- 201
		end -- 201
		play.paused = true -- 203
		play:cancelBottleAim(input) -- 204
		saveCurrentSession() -- 205
		fe.menus:openPause() -- 206
		if input ~= nil then -- 206
			input:clearTransient(true) -- 207
		end -- 207
	end -- 207
end -- 156
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 216
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 218
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 218
		quitGame() -- 220
		return -- 221
	end -- 221
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 224
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 224
		fe.screen = "play" -- 226
	end -- 226
	if fe.screen == "splash" then -- 226
		fe.menus:resetSplash() -- 229
		fe.screen = "title" -- 230
		fe.menus:focusQuit("title") -- 231
		fe:showToast( -- 232
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 232
			2.6 -- 232
		) -- 232
		return -- 233
	end -- 233
	if fe.screen == "play" and play ~= nil then -- 233
		if fe.roguelikeUi:isLedgerOpen() then -- 233
			fe.roguelikeUi:closeLedger() -- 237
		end -- 237
		if not play.paused then -- 237
			if play.craftBench.active then -- 237
				play:closeCraftBench() -- 241
			end -- 241
			play.paused = true -- 243
			play:cancelBottleAim(input) -- 244
			local saved = saveCurrentSession() -- 245
			fe.menus:openPause() -- 246
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 247
			if input ~= nil then -- 247
				input:clearTransient(true) -- 248
			end -- 248
			syncPowerMode() -- 249
			fe:showToast( -- 250
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 250
				3 -- 250
			) -- 250
			return -- 251
		end -- 251
		fe.menus:focusQuit("play") -- 253
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 254
		fe:showToast( -- 255
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 255
			2.6 -- 255
		) -- 255
		return -- 256
	end -- 256
	if fe.screen == "title" then -- 256
		fe.menus:focusQuit("title") -- 259
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 260
		fe:showToast( -- 261
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 261
			2.6 -- 261
		) -- 261
		return -- 262
	end -- 262
	fe.screen = "title" -- 264
	fe.menus:focusQuit("title") -- 265
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 266
	fe:showToast( -- 267
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 267
		2.6 -- 267
	) -- 267
end -- 216
function ____exports.start(parent, _initialMode, startScreen) -- 570
	if _initialMode == nil then -- 570
		_initialMode = 1 -- 570
	end -- 570
	if startScreen == nil then -- 570
		startScreen = "title" -- 570
	end -- 570
	root = parent -- 571
	local loaded = loadSave() -- 575
	profile = loaded.state -- 576
	profileStatus = loaded.status -- 577
	profileDetail = loaded.detail -- 578
	fe = __TS__New(WatchFrontend, parent) -- 579
	fe.screen = startScreen -- 580
	if startScreen == "splash" then -- 580
		fe.menus:resetSplash() -- 582
	end -- 582
	fe.menus:refreshSaveSlots() -- 584
	fe:setVisible(true) -- 585
	input = __TS__New(Input) -- 587
	fe.audio:applyUserVolumes(input.settings) -- 588
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 589
	if input.settings.muted then -- 589
		fe.audio:setAllMuted(true) -- 591
	end -- 591
	fe.menus.onToggleFullscreen = function() -- 593
		toggleFullscreen() -- 594
	end -- 593
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 593
		do -- 593
			pcall(function() -- 593
				if input.settings.fullscreen then -- 593
					if not App.fullScreen then -- 593
						App.fullScreen = true -- 601
					end -- 601
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 601
					local curSize = App.winSize -- 604
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 604
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 607
					end -- 607
				end -- 607
			end) -- 607
		end -- 607
	end -- 607
	windowFocused = true -- 614
	lastAppliedIdle = nil -- 615
	startupNoticeShown = false -- 616
	syncPowerMode() -- 617
	input:attach( -- 618
		parent, -- 618
		{ -- 618
			onFirstUserGesture = function() -- 619
				onFirstUserGesture() -- 620
				if input ~= nil then -- 620
					input:markKeyboardActivity() -- 621
				end -- 621
			end, -- 619
			onToggleFullscreen = function() -- 623
				toggleFullscreen() -- 624
			end, -- 623
			onKeyDownEvent = function(____, key) -- 626
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 626
					if key == "1" or key == "2" or key == "3" then -- 626
						if input ~= nil then -- 626
							input:requestPickRoom(__TS__Number(key)) -- 629
						end -- 629
						return -- 630
					end -- 630
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 630
						play:toggleArtifactWeapon() -- 633
						return -- 634
					end -- 634
				end -- 634
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 637
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 637
					fe.menus:onKeyEvent(key) -- 639
				end -- 639
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 639
					if key == "E" then -- 639
						input.interact.pressed = true -- 643
					elseif key == "Space" then -- 643
						input.jump.pressed = true -- 645
					elseif key == "Escape" then -- 645
						input.pause.pressed = true -- 647
					end -- 647
				end -- 647
			end -- 626
		} -- 626
	) -- 626
	parent:gslot( -- 654
		"AppChange", -- 654
		function(settingName) -- 654
			if input == nil or not isDesktopNative() then -- 654
				return -- 656
			end -- 656
			if settingName == "FullScreen" then -- 656
				do -- 656
					pcall(function() -- 656
						input.settings.fullscreen = App.fullScreen -- 660
						saveControlSettings(input.settings) -- 661
					end) -- 661
				end -- 661
			elseif settingName == "Size" then -- 661
				pendingWinSizeSaveTimer = 0.45 -- 666
			end -- 666
		end -- 654
	) -- 654
	parent:gslot( -- 671
		"AppEvent", -- 671
		function(eventType, payload) -- 671
			if eventType == "BackButton" then -- 671
				handleBackButton() -- 673
				return -- 674
			end -- 674
			if eventType == "WindowClose" then -- 674
				handleWindowClose(type(payload) == "number" and payload or nil) -- 677
				return -- 678
			end -- 678
			if eventType == "Quit" or eventType == "Shutdown" then -- 678
				flushProfile() -- 681
				saveCurrentSession() -- 682
				if input ~= nil then -- 682
					input:clearTransient(false) -- 683
				end -- 683
				return -- 684
			end -- 684
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 684
				windowFocused = false -- 687
				flushProfile() -- 688
				saveCurrentSession() -- 689
				if input ~= nil then -- 689
					input:clearTransient(true) -- 690
				end -- 690
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 690
					play.paused = true -- 692
					play:cancelBottleAim(input) -- 693
					fe.menus:openPause() -- 694
				end -- 694
				if fe ~= nil then -- 694
					fe.audio:setPaused(true) -- 697
				end -- 697
				syncPowerMode() -- 699
				return -- 700
			end -- 700
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 700
				windowFocused = true -- 703
				if fe ~= nil then -- 703
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 705
					fe.audio:setPaused(paused) -- 706
				end -- 706
				syncPowerMode() -- 708
			end -- 708
		end -- 671
	) -- 671
	viewW = View.size.width -- 712
	viewH = View.size.height -- 713
	applySize() -- 714
	local reg = _G.package.loaded -- 717
	reg["watch.input"] = input -- 718
	reg["watch.touch"] = input:getTouchRouter() -- 719
	reg["watch.gamepad"] = input:getGamepadRouter() -- 720
	reg["watch.fe"] = { -- 721
		setScreen = function(sc) -- 722
			if fe == nil then -- 722
				return -- 724
			end -- 724
			clock:reset() -- 726
			fe.screen = sc -- 727
			if sc == "splash" then -- 727
				fe.menus:resetSplash() -- 729
			elseif sc == "chapters" then -- 729
				fe.menus:openChapters() -- 731
			elseif sc == "epilogue" then -- 731
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 733
			elseif sc == "history" then -- 733
				fe.menus:openHistory(false) -- 738
			else -- 738
				fe.menus:resetInput() -- 740
			end -- 740
			if sc == "play" then -- 740
				ensurePlay() -- 743
			end -- 743
		end, -- 722
		jumpRoom = function(keyOrIdx) -- 746
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 747
			if idx >= 0 and idx < #ROOMS then -- 747
				enterPlayRoom(idx, "debug") -- 749
			end -- 749
		end, -- 746
		getPlay = function() return play end, -- 752
		getFrontend = function() return fe end, -- 753
		startStory = function(seed) -- 755
			enterPlayRoom( -- 756
				officialStartIndex(), -- 756
				"official", -- 756
				true, -- 756
				seed -- 756
			) -- 756
			return play -- 757
		end, -- 755
		previewChapter = function(idx, routeOrSeed, seed) -- 760
			enterPlayRoom( -- 761
				idx, -- 761
				"chapter", -- 761
				false, -- 761
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 761
				type(routeOrSeed) == "string" and routeOrSeed or nil -- 762
			) -- 762
			return play -- 763
		end, -- 760
		getStoryRun = function() return storyRun end, -- 765
		getProfilePending = function() return profilePending() end, -- 766
		flushProfileNow = function() return flushProfile() end, -- 767
		getProfile = function() return profile end, -- 769
		getProfileStatus = function() return profileStatus end, -- 770
		getProfileDetail = function() return profileDetail end, -- 771
		useTestSave = function(name) -- 772
			setSaveFile(name) -- 773
			setSessionFile(name == "" and "" or name .. ".session") -- 774
			clearProfilePending() -- 775
			local loaded = loadSave() -- 776
			profile = loaded.state -- 777
			profileStatus = loaded.status -- 778
			profileDetail = loaded.detail -- 779
			if fe ~= nil then -- 779
				fe.menus:refreshSaveSlots() -- 780
			end -- 780
		end, -- 772
		useTestSession = function(name) -- 782
			setSessionFile(name) -- 783
			if fe ~= nil then -- 783
				fe.menus:refreshSaveSlots() -- 784
			end -- 784
		end, -- 782
		getSessionFile = getSessionFile, -- 786
		hasSessionSave = hasSessionSave, -- 787
		saveSessionNow = function() return saveCurrentSession() end, -- 788
		clearSessionNow = function() -- 789
			local ok = clearSession() -- 790
			if fe ~= nil then -- 790
				fe.menus:refreshSaveSlots() -- 791
			end -- 791
			return ok -- 792
		end, -- 789
		continueStory = function() return continueOfficialStory() end, -- 794
		listSaveSlots = function() return listSaveSlots() end, -- 795
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 796
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 797
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 798
		canSaveSession = function() return canSaveSession() end, -- 799
		saveNow = function() return saveSave(profile) end, -- 800
		getSaveFile = getSaveFile, -- 801
		isRelease = function() return isReleaseBuild() end, -- 802
		getReleaseVersion = function() -- 803
			local ____opt_57 = getReleaseConfig() -- 803
			return ____opt_57 and ____opt_57.version or "dev" -- 803
		end, -- 803
		toggleFullscreen = function() return toggleFullscreen() end, -- 804
		quitGame = function() return quitGame() end, -- 805
		handleBackButton = function() return handleBackButton() end, -- 806
		getViewport = function() return stageVp end, -- 807
		getTargetId = function() return getActiveTarget().id end, -- 808
		getTouchController = function() return input and input:getTouchControls() end, -- 809
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 810
		getGamepad = function() return input and input:getGamepadRouter() end, -- 811
		setGamepadSim = function(state) -- 812
			if input ~= nil then -- 812
				input:setGamepadSim(state) -- 813
			end -- 813
		end, -- 812
		injectTouch = function(phase, id, x, y, fromMouse) -- 815
			if input ~= nil then -- 815
				input:injectTouch( -- 816
					phase, -- 816
					id, -- 816
					x, -- 816
					y, -- 816
					fromMouse -- 816
				) -- 816
			end -- 816
		end, -- 815
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 818
		setInputMode = function(m) -- 819
			if input ~= nil then -- 819
				input:setInputMode(m) -- 820
			end -- 820
		end, -- 819
		setModePref = function(pref) -- 822
			if input ~= nil then -- 822
				input:setModePref(pref) -- 823
			end -- 823
		end, -- 822
		applyViewportForTest = function(w, h) -- 825
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 825
				testViewportOverride = {w = w, h = h} -- 827
				viewW = w -- 828
				viewH = h -- 829
			else -- 829
				testViewportOverride = nil -- 831
				viewW = View.size.width -- 832
				viewH = View.size.height -- 833
			end -- 833
			applySize() -- 835
			return stageVp -- 836
		end, -- 825
		getToast = function() return fe and fe:getToastText() or "" end -- 838
	} -- 838
	if startScreen == "play" then -- 838
		ensurePlay() -- 842
	end -- 842
	parent:schedule(function(frameDt) -- 845
		tick(frameDt) -- 846
		return false -- 847
	end) -- 845
end -- 570
return ____exports -- 570