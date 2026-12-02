-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, refreshTitleSessionFlag, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, continueOfficialStory, loadOfficialSlot, flushProfile, officialStartIndex, roomIndexByKey, enterPlayRoom, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, autosaveCooldown, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown, lastSafeSig, safeProbeTimer -- 1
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
local ____input = require("Script.watch.input") -- 4
local Input = ____input.Input -- 4
local ____play = require("Script.watch.play") -- 5
local Play = ____play.Play -- 5
local ____clock = require("Script.watch.clock") -- 6
local STEP = ____clock.STEP -- 6
local StepClock = ____clock.StepClock -- 6
local ____controls_config = require("Script.watch.controls_config") -- 7
local saveControlSettings = ____controls_config.saveControlSettings -- 7
local ____platform = require("Script.watch.platform") -- 8
local canQuitApp = ____platform.canQuitApp -- 11
local canToggleFullscreen = ____platform.canToggleFullscreen -- 12
local computeStageViewport = ____platform.computeStageViewport -- 13
local getReleaseConfig = ____platform.getReleaseConfig -- 14
local isDesktopNative = ____platform.isDesktopNative -- 15
local isMobilePlatform = ____platform.isMobilePlatform -- 16
local isReleaseMode = ____platform.isReleaseMode -- 17
local ____frontend = require("Script.watch.fe.frontend") -- 19
local WatchFrontend = ____frontend.WatchFrontend -- 19
local ____run = require("Script.watch.run") -- 20
local createRun = ____run.createRun -- 20
local createStoryTalents = ____run.createStoryTalents -- 20
local normalizeLegacyTalent = ____run.normalizeLegacyTalent -- 20
local ____save = require("Script.watch.save") -- 21
local emptySave = ____save.emptySave -- 22
local loadSave = ____save.loadSave -- 22
local saveSave = ____save.saveSave -- 22
local setSaveFile = ____save.setSaveFile -- 22
local getSaveFile = ____save.getSaveFile -- 22
local markProfilePending = ____save.markProfilePending -- 23
local flushSaveProfile = ____save.flushProfile -- 23
local clearProfilePending = ____save.clearProfilePending -- 23
local profilePending = ____save.profilePending -- 23
local loadSession = ____save.loadSession -- 24
local saveSession = ____save.saveSession -- 24
local clearSession = ____save.clearSession -- 24
local hasSessionSave = ____save.hasSessionSave -- 24
local setSessionFile = ____save.setSessionFile -- 24
local getSessionFile = ____save.getSessionFile -- 24
local listSaveSlots = ____save.listSaveSlots -- 25
local loadSlot = ____save.loadSlot -- 25
local saveSlot = ____save.saveSlot -- 25
local deleteSlot = ____save.deleteSlot -- 25
local nowUnixSeconds = ____save.nowUnixSeconds -- 25
function safeSigOf(s) -- 60
	return (((((tostring(s.left) .. ",") .. tostring(s.right)) .. ",") .. tostring(s.top)) .. ",") .. tostring(s.bottom) -- 61
end -- 61
function trimUnusedCache() -- 64
	do -- 64
		pcall(function() -- 64
			Cache:removeUnused() -- 66
		end) -- 66
	end -- 66
end -- 66
function refreshViewportIfSafeChanged() -- 72
	if root == nil or viewW <= 0 or viewH <= 0 then -- 72
		return -- 74
	end -- 74
	local probe = computeStageViewport(viewW, viewH) -- 76
	local sig = safeSigOf(probe.safe) -- 77
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait then -- 77
		applySize() -- 79
	end -- 79
end -- 79
function randomRunSeed() -- 83
	return math.max( -- 84
		1, -- 84
		math.floor(math.abs(App.rand)) % 2147483646 -- 84
	) -- 84
end -- 84
function syncPowerMode() -- 91
	if not isDesktopNative() then -- 91
		return -- 93
	end -- 93
	local wantIdle = not windowFocused -- 96
	if lastAppliedIdle == wantIdle then -- 96
		return -- 98
	end -- 98
	lastAppliedIdle = wantIdle -- 100
	do -- 100
		pcall(function() -- 100
			App.idled = wantIdle -- 102
		end) -- 102
	end -- 102
end -- 102
function onFirstUserGesture() -- 108
	if audioUnlocked or fe == nil then -- 108
		return -- 110
	end -- 110
	audioUnlocked = true -- 112
	fe.audio:unlockAndResyncAfterGesture() -- 113
end -- 113
function toggleFullscreen() -- 116
	if not canToggleFullscreen() then -- 116
		return false -- 118
	end -- 118
	do -- 118
		local function ____catch() -- 118
			return true, false -- 129
		end -- 129
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 129
			local next = not App.fullScreen -- 121
			App.fullScreen = next -- 122
			if input ~= nil then -- 122
				input.settings.fullscreen = next -- 124
				saveControlSettings(input.settings) -- 125
			end -- 125
			return true, next -- 127
		end) -- 127
		if not ____try then -- 127
			____hasReturned, ____returnValue = ____catch() -- 127
		end -- 127
		if ____hasReturned then -- 127
			return ____returnValue -- 120
		end -- 120
	end -- 120
end -- 120
function slotDisplayName(slot) -- 133
	if slot == "auto" then -- 133
		return "自动存档" -- 134
	end -- 134
	if slot == 1 then -- 134
		return "档案一" -- 135
	end -- 135
	if slot == 2 then -- 135
		return "档案二" -- 136
	end -- 136
	return "档案三" -- 137
end -- 137
function quitGame() -- 140
	flushProfile() -- 141
	saveCurrentSession() -- 142
	if input ~= nil and isDesktopNative() then -- 142
		do -- 142
			pcall(function() -- 142
				input.settings.fullscreen = App.fullScreen -- 145
				if not App.fullScreen then -- 145
					local ws = App.winSize -- 147
					if ws.width >= 640 and ws.height >= 360 then -- 147
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 149
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 150
					end -- 150
				end -- 150
				saveControlSettings(input.settings) -- 153
			end) -- 153
		end -- 153
	end -- 153
	if input ~= nil then -- 153
		input:clearTransient(false) -- 158
	end -- 158
	if fe ~= nil then -- 158
		fe.audio:stopRoomTransient() -- 160
	end -- 160
	if not canQuitApp() then -- 160
		current = 0 -- 164
		play = nil -- 165
		clock:reset() -- 166
		if fe ~= nil then -- 166
			fe.audio:stopRoomTransient() -- 168
			fe.screen = "title" -- 169
			fe.menus:resetInput() -- 170
		end -- 170
		return -- 172
	end -- 172
	App:shutdown() -- 174
end -- 174
function canSaveSession() -- 290
	if play == nil or storyRun == nil then -- 290
		return false -- 292
	end -- 292
	if storyRun.source ~= "official" or play.run.finished then -- 292
		return false -- 295
	end -- 295
	if play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 295
		return false -- 298
	end -- 298
	return true -- 300
end -- 300
function refreshTitleSessionFlag() -- 303
	if fe ~= nil then -- 303
		local has = hasSessionSave() -- 305
		fe.menus.hasSession = has -- 306
		if has then -- 306
			local loaded = loadSession() -- 308
			fe.menus:setSessionRoomKey(loaded.status == "ok" and loaded.state ~= nil and loaded.state.roomKey or "") -- 309
		else -- 309
			fe.menus:setSessionRoomKey("") -- 311
		end -- 311
		fe.menus:refreshSaveSlots() -- 313
	end -- 313
end -- 313
function clearSessionForRestart() -- 318
	if not clearSession() then -- 318
		if fe ~= nil then -- 318
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 320
		end -- 320
		return false -- 321
	end -- 321
	refreshTitleSessionFlag() -- 323
	return true -- 324
end -- 324
function exportSessionWithMeta() -- 327
	if play == nil then -- 327
		return nil -- 329
	end -- 329
	local snap = play:exportSession() -- 331
	snap.savedAt = nowUnixSeconds() -- 332
	snap.playSeconds = math.max( -- 333
		0, -- 333
		math.floor(runPlaySeconds) -- 333
	) -- 333
	return snap -- 334
end -- 334
function sessionMilestoneSignature(p) -- 337
	local inv = p.run.inventory -- 338
	local takenCount = 0 -- 339
	for k in pairs(p.run.taken) do -- 340
		if p.run.taken[k] == true then -- 340
			takenCount = takenCount + 1 -- 341
		end -- 341
	end -- 341
	local segCount = 0 -- 343
	for k in pairs(p.run.story.segments) do -- 344
		if p.run.story.segments[k] == true then -- 344
			segCount = segCount + 1 -- 345
		end -- 345
	end -- 345
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 347
end -- 347
function saveCurrentSession() -- 360
	if not canSaveSession() or play == nil then -- 360
		return false -- 362
	end -- 362
	local snap = exportSessionWithMeta() -- 364
	if snap == nil then -- 364
		return false -- 366
	end -- 366
	local ok = saveSession(snap) -- 368
	play.sessionDirty = not ok -- 369
	if ok then -- 369
		autosaveTimer = 0 -- 371
		autosaveCooldown = 2.5 -- 372
		lastAutosaveSig = sessionMilestoneSignature(play) -- 373
	end -- 373
	refreshTitleSessionFlag() -- 375
	return ok -- 376
end -- 376
function saveToManualSlot(slot) -- 379
	if not canSaveSession() or play == nil then -- 379
		if fe ~= nil then -- 379
			fe:showToast("当前段落无法手动存档", 2) -- 381
		end -- 381
		return false -- 382
	end -- 382
	local snap = exportSessionWithMeta() -- 384
	if snap == nil then -- 384
		return false -- 386
	end -- 386
	local ok = saveSlot(slot, snap) -- 388
	refreshTitleSessionFlag() -- 389
	if ok then -- 389
		if fe ~= nil then -- 389
			fe:showToast( -- 391
				"已保存至" .. slotDisplayName(slot), -- 391
				2 -- 391
			) -- 391
		end -- 391
	else -- 391
		if fe ~= nil then -- 391
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 393
		end -- 393
	end -- 393
	return ok -- 395
end -- 395
function deleteSaveSlotById(slot) -- 398
	local ok = deleteSlot(slot) -- 399
	refreshTitleSessionFlag() -- 400
	if fe ~= nil then -- 400
		fe:showToast( -- 401
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 401
			2 -- 401
		) -- 401
	end -- 401
	return ok -- 402
end -- 402
function continueOfficialStory() -- 405
	return loadOfficialSlot("auto") -- 406
end -- 406
function loadOfficialSlot(slot) -- 409
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 409
		play:confirmEscortRestart() -- 412
		applyRoomTransition(play) -- 413
		if fe ~= nil then -- 413
			fe.screen = "play" -- 414
		end -- 414
		return play -- 415
	end -- 415
	local res = loadSlot(slot) -- 417
	if res.status ~= "ok" or res.state == nil then -- 417
		refreshTitleSessionFlag() -- 419
		return nil -- 420
	end -- 420
	local s = res.state -- 422
	local idx = roomIndexByKey(s.roomKey) -- 423
	if ROOMS[idx + 1].key ~= s.roomKey then -- 423
		return nil -- 425
	end -- 425
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 427
	autosaveTimer = 0 -- 428
	autosaveCooldown = 2.5 -- 429
	lastAutosaveSig = "" -- 430
	storyRun = createRun(s.seed, "official", profile) -- 431
	storyRun.checkpoint = s.checkpoint -- 432
	storyRun.story.route = s.route -- 433
	storyRun.story.hp = s.hp -- 434
	storyRun.story.maxHp = s.maxHp -- 435
	storyRun.story.hpAtGate = s.hpAtGate -- 436
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 437
	storyRun.story.settled = s.settled -- 438
	storyRun.story.phase = s.phase -- 439
	storyRun.story.countTick = s.countTick -- 440
	storyRun.story.phaseTick = s.phaseTick -- 441
	storyRun.story.handTicks = s.handTicks -- 442
	storyRun.story.handDone = s.handDone -- 443
	storyRun.story.lineSaid = s.lineSaid -- 444
	storyRun.story.tied = s.tied -- 445
	storyRun.story.carry = s.carry -- 446
	storyRun.story.escortDone = s.escortDone -- 447
	storyRun.story.craftedWeapon = s.craftedWeapon -- 448
	storyRun.story.equippedWeapon = s.equippedWeapon -- 449
	storyRun.inventory.wood = s.wood -- 450
	storyRun.inventory.bell = s.bell -- 451
	storyRun.inventory.scrap = s.scrap -- 452
	storyRun.inventory.wedge = s.wedge -- 453
	storyRun.inventory.ammo = s.ammo -- 454
	storyRun.inventory.shield = s.shield -- 455
	storyRun.inventory.pass = s.pass -- 456
	storyRun.inventory.quickbelt = s.quickbelt -- 457
	local k = 0 -- 458
	do -- 458
		k = 0 -- 459
		while k < #s.taken do -- 459
			storyRun.taken[s.taken[k + 1]] = true -- 460
			k = k + 1 -- 459
		end -- 459
	end -- 459
	do -- 459
		k = 0 -- 462
		while k < #s.segments do -- 462
			storyRun.story.segments[s.segments[k + 1]] = true -- 463
			k = k + 1 -- 462
		end -- 462
	end -- 462
	if s.campaignRoute ~= nil then -- 462
		storyRun.route = s.campaignRoute -- 466
	end -- 466
	if s.joined ~= nil then -- 466
		storyRun.joined = s.joined -- 469
	end -- 469
	if s.c1Latch ~= nil then -- 469
		storyRun.c1Latch = s.c1Latch -- 472
	end -- 472
	if s.c2Latch ~= nil then -- 472
		storyRun.c2Latch = s.c2Latch -- 475
	end -- 475
	if s.props ~= nil then -- 475
		do -- 475
			k = 0 -- 478
			while k < #s.props do -- 478
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 479
				local pid = parts[1] -- 480
				if pid ~= nil and pid ~= "" then -- 480
					local ____storyRun_props_24 = storyRun.props -- 482
					local ____temp_20 -- 483
					if parts[2] == nil then -- 483
						____temp_20 = true -- 483
					else -- 483
						____temp_20 = parts[2] == "1" -- 483
					end -- 483
					local ____temp_22 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 484
					local ____temp_23 = parts[4] == "1" -- 485
					local ____temp_21 -- 486
					if parts[5] == "1" then -- 486
						____temp_21 = true -- 486
					else -- 486
						____temp_21 = nil -- 486
					end -- 486
					____storyRun_props_24[pid] = {broken = ____temp_20, hp = ____temp_22, wedge = ____temp_23, revealed = ____temp_21} -- 482
				end -- 482
				k = k + 1 -- 478
			end -- 478
		end -- 478
	end -- 478
	local stTalents = createStoryTalents(s.seed) -- 491
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 491
		stTalents.randomState = s.talentSeed -- 493
	end -- 493
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 493
		stTalents.attempt = s.escortAttempt -- 496
	end -- 496
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 496
		stTalents.variant = s.escortVariant -- 499
	end -- 499
	stTalents.deferred = s.talentDeferred == true -- 501
	stTalents.room = s.talentRoom or "" -- 502
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 502
		do -- 502
			k = 0 -- 504
			while k < #s.talentRanks do -- 504
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 505
				local ____temp_25 -- 506
				if parts[1] ~= nil then -- 506
					____temp_25 = normalizeLegacyTalent(parts[1]) -- 506
				else -- 506
					____temp_25 = nil -- 506
				end -- 506
				local norm = ____temp_25 -- 506
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 507
				if norm ~= nil and rk > 0 then -- 507
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 509
				end -- 509
				k = k + 1 -- 504
			end -- 504
		end -- 504
	else -- 504
		stTalents.ranks.vitality = s.talentVitality or 0 -- 514
		stTalents.ranks.focus = s.talentReload or 0 -- 515
		stTalents.ranks.guard = s.talentGuard or 0 -- 516
		stTalents.ranks.salvage = s.talentCraft or 0 -- 517
	end -- 517
	if s.talentOffers ~= nil then -- 517
		do -- 517
			k = 0 -- 520
			while k < #s.talentOffers do -- 520
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 521
				if norm ~= nil then -- 521
					local ____stTalents_offers_26 = stTalents.offers -- 521
					____stTalents_offers_26[#____stTalents_offers_26 + 1] = norm -- 523
				end -- 523
				k = k + 1 -- 520
			end -- 520
		end -- 520
	end -- 520
	storyRun.story.talents = stTalents -- 527
	current = idx -- 528
	clock:reset() -- 529
	if fe ~= nil then -- 529
		fe.screen = "play" -- 531
	end -- 531
	play = nil -- 533
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 534
	local cur = play -- 535
	if cur ~= nil then -- 535
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 535
			cur.cartAxle = s.cartAxle -- 538
			cur.cartDocked = s.cartDocked -- 539
		end -- 539
		if s.playerX ~= nil and s.playerX >= 0 then -- 539
			cur.player.x = math.max( -- 542
				cur.room.minX + 16, -- 542
				math.min(cur.room.maxX - 16, s.playerX) -- 542
			) -- 542
			cur.player.y = math.max(0, s.playerY or 0) -- 543
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 543
				cur.player.depth = math.max( -- 545
					cur.room.depth.min, -- 545
					math.min(cur.room.depth.max, s.playerDepth) -- 545
				) -- 545
			end -- 545
		end -- 545
		if cur.room.key == "gate" and s.gateTick ~= nil and s.gateTick > 0 then -- 545
			cur.gateTick = s.gateTick -- 549
		end -- 549
		if cur.room.key == "village" then -- 549
			if s.hasBottle == true then -- 549
				cur.hasBottle = true -- 552
			end -- 552
			if s.villagePassed == true then -- 552
				cur.passed = true -- 553
			end -- 553
		end -- 553
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 553
			cur.phase = "prologue-wake" -- 562
		end -- 562
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 562
			cur.carryOn = true -- 566
			storyRun.story.carry = true -- 567
		end -- 567
	end -- 567
	return play -- 570
end -- 570
function flushProfile() -- 888
	local cur = play -- 889
	if cur ~= nil and cur.archiveDirty then -- 889
		cur.archiveDirty = false -- 891
		markProfilePending(profile) -- 892
	end -- 892
	local ok = flushSaveProfile() -- 894
	if not ok and cur ~= nil then -- 894
		cur.archiveDirty = true -- 896
	end -- 896
	return ok -- 898
end -- 898
function officialStartIndex() -- 902
	local mp = profile.museumPhase -- 903
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 904
	return inMuseum and roomIndexByKey("museum") or 0 -- 905
end -- 905
function roomIndexByKey(key) -- 908
	local i = 0 -- 909
	do -- 909
		i = 0 -- 910
		while i < #ROOMS do -- 910
			if ROOMS[i + 1].key == key then -- 910
				return i -- 912
			end -- 912
			i = i + 1 -- 910
		end -- 910
	end -- 910
	return 0 -- 915
end -- 915
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride) -- 918
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 918
		targetRun.story.route = "child" -- 923
		targetRun.story.settled = true -- 924
		targetRun.story.countTick = 1440 -- 925
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 925
		targetRun.story.route = "soldier" -- 928
		targetRun.story.settled = true -- 929
		targetRun.joined = true -- 930
		targetRun.story.handDone = true -- 931
		targetRun.story.tied = true -- 932
		local ____targetRun_story_57 = targetRun.story -- 933
		targetRun.story.maxHpAtGate = 3 -- 933
		____targetRun_story_57.hpAtGate = 3 -- 933
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 933
			targetRun.story.carry = true -- 935
		end -- 935
		if roomKey == "escort4" or roomKey == "escort5" then -- 935
			targetRun.inventory.wood = 2 -- 938
			targetRun.inventory.bell = 1 -- 939
		end -- 939
		if roomKey == "escort3" then -- 939
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 942
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 943
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 944
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 945
		end -- 945
	end -- 945
end -- 918
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute) -- 950
	if source == nil then -- 950
		source = "debug" -- 950
	end -- 950
	if fresh == nil then -- 950
		fresh = false -- 950
	end -- 950
	current = idx -- 951
	clock:reset() -- 952
	if fe ~= nil then -- 952
		fe.screen = "play" -- 954
	end -- 954
	play = nil -- 956
	if fresh or source == "chapter" or storyRun == nil then -- 956
		storyRun = createRun( -- 959
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 959
			source, -- 959
			profile -- 959
		) -- 959
		if fresh or source == "official" then -- 959
			runPlaySeconds = 0 -- 961
			autosaveTimer = 0 -- 962
			lastAutosaveSig = "" -- 963
		end -- 963
		if source == "chapter" then -- 963
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 966
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute) -- 967
		end -- 967
	else -- 967
		storyRun.source = source -- 970
	end -- 970
	ensurePlay() -- 972
	local firstPlay = play -- 974
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 974
		firstPlay.phase = "prologue-wake" -- 977
	end -- 977
	flushProfile() -- 979
end -- 979
function applySize() -- 982
	if root == nil then -- 982
		return -- 984
	end -- 984
	root.size = Size(viewW, viewH) -- 986
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 987
	stageVp = computeStageViewport(viewW, viewH) -- 988
	lastSafeSig = safeSigOf(stageVp.safe) -- 989
	if input ~= nil then -- 989
		input:setStageViewport(stageVp) -- 991
	end -- 991
	if fe ~= nil then -- 991
		fe:setStagePlacement(stageVp) -- 994
	end -- 994
end -- 994
function syncFrameAdapters(frameDt) -- 998
	if input == nil then -- 998
		return -- 1000
	end -- 1000
	local target = input.target -- 1002
	if not target.supportsTouch and not target.supportsGamepad then -- 1002
		return -- 1004
	end -- 1004
	local p = play -- 1006
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1007
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1008
		p, -- 1010
		stageVp.stageW, -- 1010
		stageVp.stageH, -- 1010
		input:isTouchMode() -- 1010
	) or ({}) -- 1010
	local isFs = false -- 1013
	if target:canToggleFullscreen() then -- 1013
		do -- 1013
			local function ____catch() -- 1013
				isFs = false -- 1018
			end -- 1018
			local ____try = pcall(function() -- 1018
				isFs = App.fullScreen -- 1016
			end) -- 1016
			if not ____try then -- 1016
				____catch() -- 1016
			end -- 1016
		end -- 1016
	end -- 1016
	local ____input_76 = input -- 1021
	local ____input_syncFrame_77 = input.syncFrame -- 1021
	local ____stageVp_69 = stageVp -- 1022
	local ____temp_70 = fe ~= nil and fe.screen or "title" -- 1024
	local ____storyRun_71 = storyRun -- 1026
	local ____isPlayMode_60 -- 1027
	if isPlayMode then -- 1027
		____isPlayMode_60 = fe and fe.cam -- 1027
	else -- 1027
		____isPlayMode_60 = nil -- 1027
	end -- 1027
	local ____input_72 = input -- 1028
	local ____temp_61 -- 1029
	if fe ~= nil then -- 1029
		____temp_61 = fe.contract:isAssistHintsEnabled() -- 1029
	else -- 1029
		____temp_61 = true -- 1029
	end -- 1029
	local ____temp_62 -- 1030
	if fe ~= nil then -- 1030
		____temp_62 = fe.audio:isAllMuted() -- 1030
	else -- 1030
		____temp_62 = false -- 1030
	end -- 1030
	local ____isFs_73 = isFs -- 1031
	local ____storyTalentBoxes_74 = storyTalentBoxes -- 1032
	local ____temp_63 -- 1033
	if p and fe then -- 1033
		____temp_63 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1033
	else -- 1033
		____temp_63 = nil -- 1033
	end -- 1033
	local ____temp_75 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1034
	local ____temp_68 = fe and fe.roguelikeUi:isLedgerOpen() -- 1035
	if ____temp_68 == nil then -- 1035
		____temp_68 = false -- 1035
	end -- 1035
	____input_syncFrame_77(____input_76, { -- 1021
		viewport = ____stageVp_69, -- 1022
		mode = 1, -- 1023
		screen = ____temp_70, -- 1024
		play = p, -- 1025
		run = ____storyRun_71, -- 1026
		cam = ____isPlayMode_60, -- 1027
		input = ____input_72, -- 1028
		assistHintsEnabled = ____temp_61, -- 1029
		isMuted = ____temp_62, -- 1030
		isFullscreen = ____isFs_73, -- 1031
		storyTalentBoxes = ____storyTalentBoxes_74, -- 1032
		escortDeathBoxes = ____temp_63, -- 1033
		ledgerBox = ____temp_75, -- 1034
		ledgerOpen = ____temp_68, -- 1035
		dt = frameDt -- 1036
	}) -- 1036
end -- 1036
function renderTouchOverlay() -- 1040
	if input ~= nil then -- 1040
		input:renderOverlay() -- 1041
	end -- 1041
end -- 1041
function tick(frameDt) -- 1044
	appClock = appClock + math.min( -- 1045
		0.05, -- 1045
		math.max(0, frameDt) -- 1045
	) -- 1045
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1046
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1047
	if w ~= viewW or h ~= viewH then -- 1047
		viewW = w -- 1049
		viewH = h -- 1050
		applySize() -- 1051
	elseif isMobilePlatform() then -- 1051
		safeProbeTimer = safeProbeTimer + math.min( -- 1054
			0.1, -- 1054
			math.max(0, frameDt) -- 1054
		) -- 1054
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1054
			safeProbeTimer = 0 -- 1056
			refreshViewportIfSafeChanged() -- 1057
		end -- 1057
	end -- 1057
	if input == nil then -- 1057
		return -- 1061
	end -- 1061
	syncFrameAdapters(frameDt) -- 1063
	input:update(frameDt) -- 1064
	if input.userInteracted then -- 1064
		onFirstUserGesture() -- 1067
	end -- 1067
	if pendingWinSizeSaveTimer > 0 then -- 1067
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1070
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1070
			do -- 1070
				pcall(function() -- 1070
					if not App.fullScreen then -- 1070
						local ws = App.winSize -- 1074
						if ws.width >= 640 and ws.height >= 360 then -- 1074
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1076
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1077
							saveControlSettings(input.settings) -- 1078
						end -- 1078
					end -- 1078
				end) -- 1078
			end -- 1078
		end -- 1078
	end -- 1078
	if input.muteTogglePressed and fe ~= nil then -- 1078
		input.muteTogglePressed = false -- 1087
		local muted = fe.audio:toggleAllMuted() -- 1088
		input.settings.muted = muted -- 1089
		saveControlSettings(input.settings) -- 1090
	end -- 1090
	if input.fullscreenTogglePressed then -- 1090
		input.fullscreenTogglePressed = false -- 1093
		toggleFullscreen() -- 1094
	end -- 1094
	syncPowerMode() -- 1096
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1096
		startupNoticeShown = true -- 1098
		local rel = getReleaseConfig() -- 1099
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1099
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1101
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1101
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1103
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1103
			fe:showToast("主档案异常，原件已备份至 backups 目录", 4.5) -- 1105
		end -- 1105
	end -- 1105
	if input.artifactTogglePressed then -- 1105
		input.artifactTogglePressed = false -- 1109
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1109
			play:toggleArtifactWeapon() -- 1112
		end -- 1112
	end -- 1112
	if input.bottleCanceled and play ~= nil then -- 1112
		input.bottleCanceled = false -- 1116
		play.aimHold = 0 -- 1117
		play.bottleAimX = -1 -- 1118
	end -- 1118
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1118
		if fe:canPickStoryTalent(play) then -- 1118
			play:chooseTalent(input.pickRoom - 1) -- 1125
		end -- 1125
	end -- 1125
	input.pickRoom = 0 -- 1128
	tickFrontend(frameDt) -- 1129
	renderTouchOverlay() -- 1130
end -- 1130
function registerPlay() -- 1134
	local reg = _G.package.loaded -- 1135
	reg["watch.play"] = play -- 1136
	reg["watch.room"] = ROOMS[current + 1].key -- 1137
end -- 1137
function ensurePlay(resume) -- 1141
	if storyRun == nil then -- 1141
		storyRun = createRun(20261124, "debug", profile) -- 1145
	end -- 1145
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1147
	registerPlay() -- 1148
	clock:reset() -- 1149
	if fe ~= nil then -- 1149
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1151
	end -- 1151
end -- 1151
function applyRoomTransition(p) -- 1156
	if p.wantRoom == "" then -- 1156
		return false -- 1158
	end -- 1158
	local key = p.wantRoom -- 1160
	p.wantRoom = "" -- 1161
	local idx = -1 -- 1162
	local j = 0 -- 1163
	do -- 1163
		j = 0 -- 1164
		while j < #ROOMS do -- 1164
			if ROOMS[j + 1].key == key then -- 1164
				idx = j -- 1166
			end -- 1166
			j = j + 1 -- 1164
		end -- 1164
	end -- 1164
	if idx < 0 then -- 1164
		return false -- 1170
	end -- 1170
	flushProfile() -- 1175
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart() then -- 1175
		p.restartStory = false -- 1177
		if fe ~= nil then -- 1177
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1179
			fe.screen = "epilogue" -- 1180
		end -- 1180
		if input ~= nil then -- 1180
			input:clearTransient(true) -- 1182
		end -- 1182
		return true -- 1183
	end -- 1183
	local leaving = p:drainEvents() -- 1185
	if p.restartStory then -- 1185
		local nextSource = storyRun and storyRun.source or "debug" -- 1187
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1188
		storyRun = createRun(nextSeed, nextSource, profile) -- 1189
	end -- 1189
	current = idx -- 1191
	trimUnusedCache() -- 1192
	ensurePlay() -- 1193
	local fresh = play -- 1194
	if fresh ~= nil then -- 1194
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1194
			fresh.phase = "prologue-wake" -- 1197
		end -- 1197
		fresh:adoptEvents(leaving) -- 1199
	end -- 1199
	if not p.restartStory then -- 1199
		saveCurrentSession() -- 1202
	end -- 1202
	clock:reset() -- 1204
	return true -- 1205
end -- 1205
function tickFrontend(frameDt) -- 1208
	if fe == nil or input == nil then -- 1208
		return -- 1210
	end -- 1210
	if fe.screen ~= "play" then -- 1210
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1215
		input:consumeEdges() -- 1216
		if act.type == "splashDone" then -- 1216
			fe.menus:resetInput() -- 1218
			fe.screen = "title" -- 1219
		elseif act.type == "continue" then -- 1219
			if continueOfficialStory() == nil then -- 1219
				fe:showToast("读取存档失败", 2.2) -- 1222
			end -- 1222
		elseif act.type == "start" or act.type == "replayStory" then -- 1222
			if clearSessionForRestart() then -- 1222
				enterPlayRoom( -- 1225
					officialStartIndex(), -- 1225
					"official", -- 1225
					true -- 1225
				) -- 1225
			end -- 1225
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1225
			enterPlayRoom( -- 1227
				act.roomIndex, -- 1227
				"chapter", -- 1227
				false, -- 1227
				nil, -- 1227
				act.route -- 1227
			) -- 1227
		elseif act.type == "openChapters" then -- 1227
			fe.menus:openChapters() -- 1229
			fe.screen = "chapters" -- 1230
		elseif act.type == "openControls" then -- 1230
			fe.menus:resetInput() -- 1232
			fe.screen = "controls" -- 1233
		elseif act.type == "openSaves" then -- 1233
			fe.menus:openSaves(false) -- 1235
			fe.screen = "saves" -- 1236
		elseif act.type == "openSettings" then -- 1236
			fe.menus:openSettings() -- 1238
			fe.screen = "settings" -- 1239
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1239
			if loadOfficialSlot(act.slot) ~= nil then -- 1239
				fe:showToast( -- 1242
					"已读取" .. slotDisplayName(act.slot), -- 1242
					2 -- 1242
				) -- 1242
			else -- 1242
				fe:showToast("读取存档失败", 2.2) -- 1244
			end -- 1244
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1244
			deleteSaveSlotById(act.slot) -- 1247
		elseif act.type == "openHistory" then -- 1247
			fe.menus:openHistory(true) -- 1249
			fe.screen = "history" -- 1250
		elseif act.type == "backEpilogue" then -- 1250
			fe.menus:resetInput() -- 1252
			fe.screen = "epilogue" -- 1253
		elseif act.type == "backTitle" then -- 1253
			fe.menus:resetInput() -- 1255
			fe.screen = "title" -- 1256
		elseif act.type == "backPause" then -- 1256
			fe.menus:resetInput() -- 1258
			fe.screen = "play" -- 1259
		elseif act.type == "quit" then -- 1259
			quitGame() -- 1261
		end -- 1261
		return -- 1263
	end -- 1263
	if play == nil then -- 1263
		ensurePlay() -- 1268
	end -- 1268
	if play == nil then -- 1268
		return -- 1271
	end -- 1271
	local p = play -- 1273
	p.aimX = input.mx -- 1275
	p.aimY = input.my -- 1276
	local zoneTap = input.touchZoneTap -- 1278
	if zoneTap ~= "ledger:toggle" then -- 1278
		input.touchZoneTap = "" -- 1279
	end -- 1279
	if not p.paused and p.escortFailed then -- 1279
		local deathAction = "" -- 1283
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1283
			deathAction = "retry" -- 1285
		elseif zoneTap == "escort:title" then -- 1285
			deathAction = "title" -- 1287
		else -- 1287
			if input.navLeft or input.navPrevTab then -- 1287
				fe.roguelikeUi.deathSelected = 0 -- 1290
			elseif input.navRight or input.navNextTab then -- 1290
				fe.roguelikeUi.deathSelected = 1 -- 1292
			end -- 1292
			if input.pause.pressed or input.navBack then -- 1292
				deathAction = "title" -- 1295
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1295
				deathAction = "retry" -- 1297
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1297
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1299
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1299
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1302
			end -- 1302
		end -- 1302
		if deathAction == "retry" then -- 1302
			input:consumeEdges() -- 1306
			p:confirmEscortRestart() -- 1307
			applyRoomTransition(p) -- 1308
			return -- 1309
		end -- 1309
		if deathAction == "title" then -- 1309
			input:consumeEdges() -- 1312
			fe.audio:stopRoomTransient() -- 1313
			fe.menus:resetInput() -- 1314
			fe.screen = "title" -- 1315
			input:clearTransient(true) -- 1316
			return -- 1317
		end -- 1317
		input.pause.pressed = false -- 1319
		input.retry.pressed = false -- 1320
		input.fire.pressed = false -- 1321
	end -- 1321
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1321
		clock:reset() -- 1325
		fe:renderPlay( -- 1326
			frameDt, -- 1326
			p, -- 1326
			input, -- 1326
			stageVp.stageW, -- 1326
			stageVp.stageH -- 1326
		) -- 1326
		input:consumeEdges() -- 1327
		return -- 1328
	end -- 1328
	local offers = p:getStoryTalentOffers() -- 1331
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1331
		if fe.hud.talentSelected >= #offers then -- 1331
			fe.hud.talentSelected = 0 -- 1334
		end -- 1334
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1334
			local idx = __TS__ParseInt( -- 1337
				string.sub(zoneTap, 8), -- 1337
				10 -- 1337
			) -- 1337
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1337
				fe.hud.talentSelected = idx -- 1339
				input.fire.pressed = false -- 1340
			end -- 1340
		else -- 1340
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1343
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1346
			if totalDelta ~= 0 then -- 1346
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1348
				input.talentDelta = 0 -- 1349
			end -- 1349
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1349
				p:chooseTalent(fe.hud.talentSelected) -- 1352
				input.talentConfirm = false -- 1353
				input.fire.pressed = false -- 1354
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1354
				input.fire.pressed = false -- 1357
			end -- 1357
		end -- 1357
	end -- 1357
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1357
		if input.navConfirm then -- 1357
			input.interact.pressed = true -- 1365
		end -- 1365
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1367
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1367
			flushProfile() -- 1369
			if p.run.source == "official" and hasSessionSave() then -- 1369
				clearSession() -- 1371
				refreshTitleSessionFlag() -- 1372
			end -- 1372
			fe.audio:stopRoomTransient() -- 1374
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1375
			fe.screen = "epilogue" -- 1379
			input:clearTransient(true) -- 1380
			input:consumeEdges() -- 1381
			return -- 1382
		end -- 1382
	end -- 1382
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1382
		p:closeCraftBench() -- 1387
		input:consumeEdges() -- 1388
		return -- 1389
	end -- 1389
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1389
		input.pause.pressed = true -- 1392
		input.fire.pressed = false -- 1393
		input.fire.held = false -- 1394
		input.uiPressed = false -- 1395
	end -- 1395
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1395
		p.paused = true -- 1398
		p.aimHold = 0 -- 1399
		p.bottleAimX = -1 -- 1400
		saveCurrentSession() -- 1401
		fe.menus:openPause() -- 1402
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1403
		input:clearTransient(true) -- 1404
		input:consumeEdges() -- 1405
	end -- 1405
	if p.paused then -- 1405
		clock:reset() -- 1410
		local pauseAct = fe:renderPlay( -- 1411
			frameDt, -- 1411
			p, -- 1411
			input, -- 1411
			stageVp.stageW, -- 1411
			stageVp.stageH -- 1411
		) -- 1411
		input:consumeEdges() -- 1412
		if pauseAct.type == "resume" then -- 1412
			p.paused = false -- 1414
		elseif pauseAct.type == "retry" then -- 1414
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1414
				p:restartEscortRun() -- 1417
				applyRoomTransition(p) -- 1418
			else -- 1418
				ensurePlay({checkpoint = p.checkpoint}) -- 1420
			end -- 1420
		elseif pauseAct.type == "openChapters" then -- 1420
			fe.audio:stopRoomTransient() -- 1423
			fe.audio:setPaused(false) -- 1424
			fe.menus:openChapters(current) -- 1425
			fe.screen = "chapters" -- 1426
		elseif pauseAct.type == "toggleFullscreen" then -- 1426
			toggleFullscreen() -- 1428
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1428
			saveToManualSlot(pauseAct.slot) -- 1430
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1430
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1430
				fe:showToast( -- 1433
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1433
					2 -- 1433
				) -- 1433
			else -- 1433
				fe:showToast("读取存档失败", 2.2) -- 1435
			end -- 1435
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1435
			deleteSaveSlotById(pauseAct.slot) -- 1438
		elseif pauseAct.type == "quit" then -- 1438
			quitGame() -- 1440
		elseif pauseAct.type == "toTitle" then -- 1440
			saveCurrentSession() -- 1442
			refreshTitleSessionFlag() -- 1443
			fe.audio:stopRoomTransient() -- 1444
			trimUnusedCache() -- 1445
			fe.menus:resetInput() -- 1446
			fe.screen = "title" -- 1447
		end -- 1447
		return -- 1449
	end -- 1449
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1452
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1453
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1453
		input:consumeEdges() -- 1456
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1456
			p:restartEscortRun() -- 1459
			applyRoomTransition(p) -- 1460
		else -- 1460
			ensurePlay({checkpoint = p.checkpoint}) -- 1463
		end -- 1463
		return -- 1465
	end -- 1465
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1468
	if worldPromptClick == "tap" then -- 1468
		input.interact.pressed = true -- 1470
		input.interact.held = true -- 1471
		input.frameInteractPressed = true -- 1472
		input.fire.pressed = false -- 1473
		input.fire.held = false -- 1474
	elseif worldPromptClick == "hold" then -- 1474
		if input.uiPressed or input.fire.pressed then -- 1474
			input.interact.pressed = true -- 1477
			input.frameInteractPressed = true -- 1478
		end -- 1478
		input.interact.held = true -- 1480
		input.fire.pressed = false -- 1481
		input.fire.held = false -- 1482
	end -- 1482
	local steps = clock:advance(frameDt) -- 1485
	local i = 0 -- 1486
	do -- 1486
		i = 0 -- 1487
		while i < steps do -- 1487
			input:beginStep(i == 0) -- 1488
			p:update(STEP, input) -- 1489
			input:endStep() -- 1490
			if p.wantRoom ~= "" then -- 1490
				break -- 1492
			end -- 1492
			i = i + 1 -- 1487
		end -- 1487
	end -- 1487
	if applyRoomTransition(p) then -- 1487
		return -- 1498
	end -- 1498
	flushProfile() -- 1502
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1502
		runPlaySeconds = runPlaySeconds + math.min( -- 1504
			0.1, -- 1504
			math.max(0, frameDt) -- 1504
		) -- 1504
		autosaveTimer = autosaveTimer + math.min( -- 1505
			0.1, -- 1505
			math.max(0, frameDt) -- 1505
		) -- 1505
		if autosaveCooldown > 0 then -- 1505
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1507
		end -- 1507
	end -- 1507
	if p.run.finished and p.run.source == "official" and hasSessionSave() then -- 1507
		clearSession() -- 1511
		refreshTitleSessionFlag() -- 1512
	elseif p.sessionDirty then -- 1512
		saveCurrentSession() -- 1514
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1514
		local sig = sessionMilestoneSignature(p) -- 1516
		if lastAutosaveSig == "" then -- 1516
			lastAutosaveSig = sig -- 1518
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1518
			saveCurrentSession() -- 1520
		end -- 1520
	end -- 1520
	fe:renderPlay( -- 1523
		frameDt, -- 1523
		p, -- 1523
		input, -- 1523
		stageVp.stageW, -- 1523
		stageVp.stageH -- 1523
	) -- 1523
end -- 1523
profile = emptySave() -- 33
profileStatus = "missing" -- 34
local profileDetail = "" -- 35
current = 0 -- 36
viewW = 0 -- 37
viewH = 0 -- 38
clock = __TS__New(StepClock) -- 42
stageVp = computeStageViewport(1280, 720) -- 43
audioUnlocked = false -- 45
appClock = 0 -- 46
local lastBackPressClock = -10 -- 47
runPlaySeconds = 0 -- 48
autosaveTimer = 0 -- 49
autosaveCooldown = 0 -- 50
lastAutosaveSig = "" -- 51
windowFocused = true -- 52
pendingWinSizeSaveTimer = -1 -- 54
startupNoticeShown = false -- 55
lastSafeSig = "" -- 56
safeProbeTimer = 0 -- 57
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 58
local function isReleaseBuild() -- 87
	return isReleaseMode() -- 88
end -- 87
local function handleBackButton() -- 177
	if fe == nil then -- 177
		return -- 179
	end -- 179
	if fe.screen == "splash" then -- 179
		fe.menus:resetSplash() -- 182
		fe.screen = "title" -- 183
		fe.menus:resetInput() -- 184
		return -- 185
	end -- 185
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 185
		fe.menus:triggerBack() -- 188
		return -- 189
	end -- 189
	if fe.screen == "title" then -- 189
		if not canQuitApp() then -- 189
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 193
			return -- 194
		end -- 194
		if appClock - lastBackPressClock <= 2 then -- 194
			quitGame() -- 197
		else -- 197
			lastBackPressClock = appClock -- 199
			fe:showToast("再按一次返回退出游戏", 2) -- 200
		end -- 200
		return -- 202
	end -- 202
	if fe.screen == "play" and play ~= nil then -- 202
		if play.escortFailed then -- 202
			fe.audio:stopRoomTransient() -- 206
			fe.menus:resetInput() -- 207
			fe.screen = "title" -- 208
			if input ~= nil then -- 208
				input:clearTransient(true) -- 209
			end -- 209
			return -- 210
		end -- 210
		if fe.roguelikeUi:isLedgerOpen() then -- 210
			fe.roguelikeUi:closeLedger() -- 213
			return -- 214
		end -- 214
		if play.paused then -- 214
			fe.menus:triggerBack() -- 217
			return -- 218
		end -- 218
		if play.craftBench.active then -- 218
			play:closeCraftBench() -- 221
			return -- 222
		end -- 222
		play.paused = true -- 224
		play.aimHold = 0 -- 225
		play.bottleAimX = -1 -- 226
		saveCurrentSession() -- 227
		fe.menus:openPause() -- 228
		if input ~= nil then -- 228
			input:clearTransient(true) -- 229
		end -- 229
	end -- 229
end -- 177
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 238
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 240
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 240
		quitGame() -- 242
		return -- 243
	end -- 243
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 246
	if fe.screen == "splash" then -- 246
		fe.menus:resetSplash() -- 248
		fe.screen = "title" -- 249
		fe.menus:focusQuit("title") -- 250
		fe:showToast( -- 251
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 251
			2.6 -- 251
		) -- 251
		return -- 252
	end -- 252
	if fe.screen == "play" and play ~= nil then -- 252
		if fe.roguelikeUi:isLedgerOpen() then -- 252
			fe.roguelikeUi:closeLedger() -- 256
		end -- 256
		if not play.paused then -- 256
			if play.craftBench.active then -- 256
				play:closeCraftBench() -- 260
			end -- 260
			play.paused = true -- 262
			play.aimHold = 0 -- 263
			play.bottleAimX = -1 -- 264
			saveCurrentSession() -- 265
			fe.menus:openPause() -- 266
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 267
			if input ~= nil then -- 267
				input:clearTransient(true) -- 268
			end -- 268
			syncPowerMode() -- 269
			fe:showToast( -- 270
				("已暂歇并自动存档 · 如需强制退出请连点关闭（还差 " .. tostring(remain)) .. " 次）", -- 270
				3 -- 270
			) -- 270
			return -- 271
		end -- 271
		fe.menus:focusQuit("play") -- 273
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 274
		fe:showToast( -- 275
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 275
			2.6 -- 275
		) -- 275
		return -- 276
	end -- 276
	if fe.screen == "title" then -- 276
		fe.menus:focusQuit("title") -- 279
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 280
		fe:showToast( -- 281
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 281
			2.6 -- 281
		) -- 281
		return -- 282
	end -- 282
	fe.screen = "title" -- 284
	fe.menus:focusQuit("title") -- 285
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 286
	fe:showToast( -- 287
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 287
		2.6 -- 287
	) -- 287
end -- 238
function ____exports.start(parent, _initialMode, startScreen) -- 573
	if _initialMode == nil then -- 573
		_initialMode = 1 -- 573
	end -- 573
	if startScreen == nil then -- 573
		startScreen = "title" -- 573
	end -- 573
	root = parent -- 574
	local loaded = loadSave() -- 578
	profile = loaded.state -- 579
	profileStatus = loaded.status -- 580
	profileDetail = loaded.detail -- 581
	fe = __TS__New(WatchFrontend, parent) -- 582
	fe.screen = startScreen -- 583
	if startScreen == "splash" then -- 583
		fe.menus:resetSplash() -- 585
	end -- 585
	refreshTitleSessionFlag() -- 587
	fe:setVisible(true) -- 588
	input = __TS__New(Input) -- 590
	fe.audio:applyUserVolumes(input.settings) -- 591
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 592
	if input.settings.muted then -- 592
		fe.audio:setAllMuted(true) -- 594
	end -- 594
	fe.menus.onToggleFullscreen = function() -- 596
		toggleFullscreen() -- 597
	end -- 596
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 596
		do -- 596
			pcall(function() -- 596
				if input.settings.fullscreen then -- 596
					if not App.fullScreen then -- 596
						App.fullScreen = true -- 604
					end -- 604
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 604
					local curSize = App.winSize -- 607
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 607
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 610
					end -- 610
				end -- 610
			end) -- 610
		end -- 610
	end -- 610
	windowFocused = true -- 617
	lastAppliedIdle = nil -- 618
	startupNoticeShown = false -- 619
	syncPowerMode() -- 620
	input:attach( -- 621
		parent, -- 621
		{ -- 621
			onFirstUserGesture = function() -- 622
				onFirstUserGesture() -- 623
				if input ~= nil then -- 623
					input:markKeyboardActivity() -- 624
				end -- 624
			end, -- 622
			onToggleFullscreen = function() -- 626
				toggleFullscreen() -- 627
			end, -- 626
			onKeyDownEvent = function(____, key) -- 629
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 629
					if key == "1" or key == "2" or key == "3" then -- 629
						if input ~= nil then -- 629
							input:requestPickRoom(__TS__Number(key)) -- 632
						end -- 632
						return -- 633
					end -- 633
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 633
						play:toggleArtifactWeapon() -- 636
						return -- 637
					end -- 637
				end -- 637
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 640
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 640
					fe.menus:onKeyEvent(key) -- 642
				end -- 642
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 642
					if key == "E" then -- 642
						input.interact.pressed = true -- 646
					elseif key == "Space" then -- 646
						input.jump.pressed = true -- 648
					elseif key == "Escape" then -- 648
						input.pause.pressed = true -- 650
					end -- 650
				end -- 650
			end -- 629
		} -- 629
	) -- 629
	parent:gslot( -- 657
		"AppChange", -- 657
		function(settingName) -- 657
			if settingName == "Size" then -- 657
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 659
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 660
				if curW > 0 and curH > 0 then -- 660
					viewW = curW -- 662
					viewH = curH -- 663
					applySize() -- 664
				end -- 664
				if input ~= nil and isDesktopNative() then -- 664
					pendingWinSizeSaveTimer = 0.45 -- 667
				end -- 667
				return -- 669
			end -- 669
			if input == nil or not isDesktopNative() then -- 669
				return -- 672
			end -- 672
			if settingName == "FullScreen" then -- 672
				do -- 672
					pcall(function() -- 672
						input.settings.fullscreen = App.fullScreen -- 676
						saveControlSettings(input.settings) -- 677
					end) -- 677
				end -- 677
			end -- 677
		end -- 657
	) -- 657
	parent:gslot( -- 685
		"AppEvent", -- 685
		function(eventType, payload) -- 685
			if eventType == "BackButton" then -- 685
				handleBackButton() -- 687
				return -- 688
			end -- 688
			if eventType == "LowMemory" then -- 688
				trimUnusedCache() -- 691
				return -- 692
			end -- 692
			if eventType == "WindowClose" then -- 692
				handleWindowClose(type(payload) == "number" and payload or nil) -- 695
				return -- 696
			end -- 696
			if eventType == "Quit" or eventType == "Shutdown" then -- 696
				flushProfile() -- 699
				saveCurrentSession() -- 700
				if input ~= nil then -- 700
					input:clearTransient(false) -- 701
				end -- 701
				return -- 702
			end -- 702
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 702
				windowFocused = false -- 705
				flushProfile() -- 706
				saveCurrentSession() -- 707
				if input ~= nil then -- 707
					input:clearTransient(true) -- 708
				end -- 708
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 708
					play.paused = true -- 710
					play.aimHold = 0 -- 711
					play.bottleAimX = -1 -- 712
					fe.menus:openPause() -- 713
				end -- 713
				if fe ~= nil then -- 713
					fe.audio:setPaused(true) -- 716
				end -- 716
				syncPowerMode() -- 718
				return -- 719
			end -- 719
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 719
				windowFocused = true -- 722
				if fe ~= nil then -- 722
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 724
					fe.audio:setPaused(paused) -- 725
				end -- 725
				syncPowerMode() -- 727
				if isMobilePlatform() then -- 727
					safeProbeTimer = 0 -- 729
					refreshViewportIfSafeChanged() -- 730
				end -- 730
			end -- 730
		end -- 685
	) -- 685
	viewW = View.size.width -- 735
	viewH = View.size.height -- 736
	applySize() -- 737
	local reg = _G.package.loaded -- 740
	reg["watch.input"] = input -- 741
	reg["watch.touch"] = input:getTouchRouter() -- 742
	reg["watch.gamepad"] = input:getGamepadRouter() -- 743
	reg["watch.fe"] = { -- 744
		setScreen = function(sc) -- 745
			if fe == nil then -- 745
				return -- 747
			end -- 747
			clock:reset() -- 749
			fe.screen = sc -- 750
			if sc == "splash" then -- 750
				fe.menus:resetSplash() -- 752
			elseif sc == "chapters" then -- 752
				fe.menus:openChapters() -- 754
			elseif sc == "epilogue" then -- 754
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 756
			elseif sc == "history" then -- 756
				fe.menus:openHistory(false) -- 761
			else -- 761
				fe.menus:resetInput() -- 763
			end -- 763
			if sc == "play" then -- 763
				ensurePlay() -- 766
			end -- 766
		end, -- 745
		jumpRoom = function(keyOrIdx) -- 769
			local idx = -1 -- 770
			if type(keyOrIdx) == "number" then -- 770
				idx = keyOrIdx -- 772
			else -- 772
				local k = 0 -- 774
				do -- 774
					k = 0 -- 775
					while k < #ROOMS do -- 775
						if ROOMS[k + 1].key == keyOrIdx then -- 775
							idx = k -- 777
						end -- 777
						k = k + 1 -- 775
					end -- 775
				end -- 775
			end -- 775
			if idx >= 0 and idx < #ROOMS then -- 775
				enterPlayRoom(idx, "debug") -- 782
			end -- 782
		end, -- 769
		getPlay = function() return play end, -- 785
		getFrontend = function() return fe end, -- 786
		startStory = function(seed) -- 788
			enterPlayRoom( -- 789
				officialStartIndex(), -- 789
				"official", -- 789
				true, -- 789
				seed -- 789
			) -- 789
			return play -- 790
		end, -- 788
		previewChapter = function(idx, routeOrSeed, seed) -- 793
			enterPlayRoom( -- 794
				idx, -- 794
				"chapter", -- 794
				false, -- 794
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 794
				type(routeOrSeed) == "string" and routeOrSeed or nil -- 795
			) -- 795
			return play -- 796
		end, -- 793
		getStoryRun = function() return storyRun end, -- 798
		getProfilePending = function() return profilePending() end, -- 799
		flushProfileNow = function() return flushProfile() end, -- 800
		getProfile = function() return profile end, -- 802
		getProfileStatus = function() return profileStatus end, -- 803
		getProfileDetail = function() return profileDetail end, -- 804
		useTestSave = function(name) -- 805
			setSaveFile(name) -- 806
			setSessionFile(name == "" and "" or name .. ".session") -- 807
			clearProfilePending() -- 808
			local loaded = loadSave() -- 809
			profile = loaded.state -- 810
			profileStatus = loaded.status -- 811
			profileDetail = loaded.detail -- 812
			refreshTitleSessionFlag() -- 813
		end, -- 805
		useTestSession = function(name) -- 815
			setSessionFile(name) -- 816
			refreshTitleSessionFlag() -- 817
		end, -- 815
		getSessionFile = getSessionFile, -- 819
		hasSessionSave = hasSessionSave, -- 820
		saveSessionNow = function() return saveCurrentSession() end, -- 821
		clearSessionNow = function() -- 822
			local ok = clearSession() -- 823
			refreshTitleSessionFlag() -- 824
			return ok -- 825
		end, -- 822
		continueStory = function() return continueOfficialStory() end, -- 827
		listSaveSlots = function() return listSaveSlots() end, -- 828
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 829
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 830
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 831
		canSaveSession = function() return canSaveSession() end, -- 832
		saveNow = function() return saveSave(profile) end, -- 833
		getSaveFile = getSaveFile, -- 834
		isRelease = function() return isReleaseBuild() end, -- 835
		getReleaseVersion = function() -- 836
			local ____opt_37 = getReleaseConfig() -- 836
			return ____opt_37 and ____opt_37.version or "dev" -- 836
		end, -- 836
		toggleFullscreen = function() return toggleFullscreen() end, -- 837
		quitGame = function() return quitGame() end, -- 838
		handleBackButton = function() return handleBackButton() end, -- 839
		getViewport = function() return stageVp end, -- 840
		getTargetId = function() return getActiveTarget().id end, -- 841
		getTouchController = function() return input and input:getTouchControls() end, -- 842
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 843
		getGamepad = function() return input and input:getGamepadRouter() end, -- 844
		setGamepadSim = function(state) -- 845
			if input ~= nil then -- 845
				input:setGamepadSim(state) -- 846
			end -- 846
		end, -- 845
		injectTouch = function(phase, id, x, y, fromMouse) -- 848
			if input ~= nil then -- 848
				input:injectTouch( -- 849
					phase, -- 849
					id, -- 849
					x, -- 849
					y, -- 849
					fromMouse -- 849
				) -- 849
			end -- 849
		end, -- 848
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 851
		setInputMode = function(m) -- 852
			if input ~= nil then -- 852
				input:setInputMode(m) -- 853
			end -- 853
		end, -- 852
		setModePref = function(pref) -- 855
			if input ~= nil then -- 855
				input:setModePref(pref) -- 856
			end -- 856
		end, -- 855
		applyViewportForTest = function(w, h) -- 858
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 858
				testViewportOverride = {w = w, h = h} -- 860
				viewW = w -- 861
				viewH = h -- 862
			else -- 862
				testViewportOverride = nil -- 864
				viewW = View.size.width -- 865
				viewH = View.size.height -- 866
			end -- 866
			applySize() -- 868
			return stageVp -- 869
		end, -- 858
		getToast = function() return fe and fe:getToastText() or "" end -- 871
	} -- 871
	if startScreen == "play" then -- 871
		ensurePlay() -- 875
	end -- 875
	parent:schedule(function(frameDt) -- 878
		tick(frameDt) -- 879
		return false -- 880
	end) -- 878
end -- 573
return ____exports -- 573