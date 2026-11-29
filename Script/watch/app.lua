-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, continueOfficialStory, loadOfficialSlot, flushProfile, officialStartIndex, roomIndexByKey, enterPlayRoom, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown -- 1
local ____Dora = require("Dora") -- 1
local App = ____Dora.App -- 1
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
local canQuitApp = ____platform.canQuitApp -- 10
local canToggleFullscreen = ____platform.canToggleFullscreen -- 11
local computeStageViewport = ____platform.computeStageViewport -- 12
local getReleaseConfig = ____platform.getReleaseConfig -- 13
local isDesktopNative = ____platform.isDesktopNative -- 14
local isReleaseMode = ____platform.isReleaseMode -- 15
local ____frontend = require("Script.watch.fe.frontend") -- 17
local WatchFrontend = ____frontend.WatchFrontend -- 17
local ____run = require("Script.watch.run") -- 18
local createRun = ____run.createRun -- 18
local createStoryTalents = ____run.createStoryTalents -- 18
local normalizeLegacyTalent = ____run.normalizeLegacyTalent -- 18
local ____save = require("Script.watch.save") -- 19
local emptySave = ____save.emptySave -- 20
local loadSave = ____save.loadSave -- 20
local saveSave = ____save.saveSave -- 20
local setSaveFile = ____save.setSaveFile -- 20
local getSaveFile = ____save.getSaveFile -- 20
local markProfilePending = ____save.markProfilePending -- 21
local flushSaveProfile = ____save.flushProfile -- 21
local clearProfilePending = ____save.clearProfilePending -- 21
local profilePending = ____save.profilePending -- 21
local saveSession = ____save.saveSession -- 22
local clearSession = ____save.clearSession -- 22
local hasSessionSave = ____save.hasSessionSave -- 22
local setSessionFile = ____save.setSessionFile -- 22
local getSessionFile = ____save.getSessionFile -- 22
local listSaveSlots = ____save.listSaveSlots -- 23
local loadSlot = ____save.loadSlot -- 23
local saveSlot = ____save.saveSlot -- 23
local deleteSlot = ____save.deleteSlot -- 23
local nowUnixSeconds = ____save.nowUnixSeconds -- 23
function randomRunSeed() -- 58
	return math.max( -- 59
		1, -- 59
		math.floor(math.abs(App.rand)) % 2147483646 -- 59
	) -- 59
end -- 59
function syncPowerMode() -- 66
	if not isDesktopNative() then -- 66
		return -- 68
	end -- 68
	local wantIdle = not windowFocused -- 71
	if lastAppliedIdle == wantIdle then -- 71
		return -- 73
	end -- 73
	lastAppliedIdle = wantIdle -- 75
	do -- 75
		pcall(function() -- 75
			App.idled = wantIdle -- 77
		end) -- 77
	end -- 77
end -- 77
function onFirstUserGesture() -- 83
	if audioUnlocked or fe == nil then -- 83
		return -- 85
	end -- 85
	audioUnlocked = true -- 87
	fe.audio:unlockAndResyncAfterGesture() -- 88
end -- 88
function toggleFullscreen() -- 91
	if not canToggleFullscreen() then -- 91
		return false -- 93
	end -- 93
	do -- 93
		local function ____catch() -- 93
			return true, false -- 104
		end -- 104
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 104
			local next = not App.fullScreen -- 96
			App.fullScreen = next -- 97
			if input ~= nil then -- 97
				input.settings.fullscreen = next -- 99
				saveControlSettings(input.settings) -- 100
			end -- 100
			return true, next -- 102
		end) -- 102
		if not ____try then -- 102
			____hasReturned, ____returnValue = ____catch() -- 102
		end -- 102
		if ____hasReturned then -- 102
			return ____returnValue -- 95
		end -- 95
	end -- 95
end -- 95
function slotDisplayName(slot) -- 108
	if slot == "auto" then -- 108
		return "自动存档" -- 109
	end -- 109
	if slot == 1 then -- 109
		return "档案一" -- 110
	end -- 110
	if slot == 2 then -- 110
		return "档案二" -- 111
	end -- 111
	return "档案三" -- 112
end -- 112
function quitGame() -- 115
	flushProfile() -- 116
	saveCurrentSession() -- 117
	if input ~= nil and isDesktopNative() then -- 117
		do -- 117
			pcall(function() -- 117
				input.settings.fullscreen = App.fullScreen -- 120
				if not App.fullScreen then -- 120
					local ws = App.winSize -- 122
					if ws.width >= 640 and ws.height >= 360 then -- 122
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 124
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 125
					end -- 125
				end -- 125
				saveControlSettings(input.settings) -- 128
			end) -- 128
		end -- 128
	end -- 128
	if input ~= nil then -- 128
		input:clearTransient(false) -- 133
	end -- 133
	if fe ~= nil then -- 133
		fe.audio:stopRoomTransient() -- 135
	end -- 135
	if not canQuitApp() then -- 135
		current = 0 -- 139
		play = nil -- 140
		clock:reset() -- 141
		if fe ~= nil then -- 141
			fe.audio:stopRoomTransient() -- 143
			fe.screen = "title" -- 144
			fe.menus:resetInput() -- 145
		end -- 145
		return -- 147
	end -- 147
	App:shutdown() -- 149
end -- 149
function canSaveSession() -- 265
	if (fe and fe.screen) ~= "play" or play == nil or storyRun == nil then -- 265
		return false -- 267
	end -- 267
	if storyRun.source ~= "official" or play.run.finished then -- 267
		return false -- 270
	end -- 270
	if play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 270
		return false -- 273
	end -- 273
	return true -- 275
end -- 275
function clearSessionForRestart() -- 279
	if not clearSession() then -- 279
		if fe ~= nil then -- 279
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 281
		end -- 281
		return false -- 282
	end -- 282
	if fe ~= nil then -- 282
		fe.menus:refreshSaveSlots() -- 284
	end -- 284
	return true -- 285
end -- 285
function exportSessionWithMeta() -- 288
	if play == nil then -- 288
		return nil -- 290
	end -- 290
	local snap = play:exportSession() -- 292
	snap.savedAt = nowUnixSeconds() -- 293
	snap.playSeconds = math.max( -- 294
		0, -- 294
		math.floor(runPlaySeconds) -- 294
	) -- 294
	return snap -- 295
end -- 295
function sessionMilestoneSignature(p) -- 298
	local inv = p.run.inventory -- 299
	local takenCount = 0 -- 300
	for k in pairs(p.run.taken) do -- 301
		if p.run.taken[k] == true then -- 301
			takenCount = takenCount + 1 -- 302
		end -- 302
	end -- 302
	local segCount = 0 -- 304
	for k in pairs(p.run.story.segments) do -- 305
		if p.run.story.segments[k] == true then -- 305
			segCount = segCount + 1 -- 306
		end -- 306
	end -- 306
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 308
end -- 308
function saveCurrentSession() -- 321
	if not canSaveSession() or play == nil then -- 321
		return false -- 323
	end -- 323
	local snap = exportSessionWithMeta() -- 325
	if snap == nil then -- 325
		return false -- 327
	end -- 327
	local ok = saveSession(snap) -- 329
	play.sessionDirty = not ok -- 330
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 331
	if ok then -- 331
		autosaveTimer = 0 -- 333
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 334
		lastAutosaveSig = sessionMilestoneSignature(play) -- 335
	end -- 335
	if fe ~= nil then -- 335
		fe.menus:refreshSaveSlots() -- 337
	end -- 337
	return ok -- 338
end -- 338
function saveToManualSlot(slot) -- 341
	if not canSaveSession() or play == nil then -- 341
		if fe ~= nil then -- 341
			fe:showToast("当前段落无法手动存档", 2) -- 343
		end -- 343
		return false -- 344
	end -- 344
	local snap = exportSessionWithMeta() -- 346
	if snap == nil then -- 346
		return false -- 348
	end -- 348
	local ok = saveSlot(slot, snap) -- 350
	if fe ~= nil then -- 350
		fe.menus:refreshSaveSlots() -- 351
	end -- 351
	if ok then -- 351
		if fe ~= nil then -- 351
			fe:showToast( -- 353
				"已保存至" .. slotDisplayName(slot), -- 353
				2 -- 353
			) -- 353
		end -- 353
	else -- 353
		if fe ~= nil then -- 353
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 355
		end -- 355
	end -- 355
	return ok -- 357
end -- 357
function deleteSaveSlotById(slot) -- 360
	local ok = deleteSlot(slot) -- 361
	if fe ~= nil then -- 361
		fe.menus:refreshSaveSlots() -- 362
	end -- 362
	if fe ~= nil then -- 362
		fe:showToast( -- 363
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 363
			2 -- 363
		) -- 363
	end -- 363
	return ok -- 364
end -- 364
function continueOfficialStory() -- 367
	return loadOfficialSlot("auto") -- 368
end -- 368
function loadOfficialSlot(slot) -- 371
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 371
		play:confirmEscortRestart() -- 374
		applyRoomTransition(play) -- 375
		if fe ~= nil then -- 375
			fe.screen = "play" -- 376
		end -- 376
		return play -- 377
	end -- 377
	local res = loadSlot(slot) -- 379
	if res.status ~= "ok" or res.state == nil then -- 379
		if fe ~= nil then -- 379
			fe.menus:refreshSaveSlots() -- 381
		end -- 381
		return nil -- 382
	end -- 382
	local s = res.state -- 384
	local idx = roomIndexByKey(s.roomKey) -- 385
	if ROOMS[idx + 1].key ~= s.roomKey then -- 385
		return nil -- 387
	end -- 387
	autosaveRetryAt = 0 -- 389
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 390
	autosaveTimer = 0 -- 391
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 392
	lastAutosaveSig = "" -- 393
	storyRun = createRun(s.seed, "official", profile) -- 394
	storyRun.checkpoint = s.checkpoint -- 395
	storyRun.story.route = s.route -- 396
	storyRun.story.hp = s.hp -- 397
	storyRun.story.maxHp = s.maxHp -- 398
	storyRun.story.hpAtGate = s.hpAtGate -- 399
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 400
	storyRun.story.settled = s.settled -- 401
	storyRun.story.phase = s.phase -- 402
	storyRun.story.countTick = s.countTick -- 403
	storyRun.story.phaseTick = s.phaseTick -- 404
	storyRun.story.handTicks = s.handTicks -- 405
	storyRun.story.handDone = s.handDone -- 406
	storyRun.story.lineSaid = s.lineSaid -- 407
	storyRun.story.tied = s.tied -- 408
	storyRun.story.carry = s.carry -- 409
	storyRun.story.escortDone = s.escortDone -- 410
	storyRun.story.craftedWeapon = s.craftedWeapon -- 411
	storyRun.story.equippedWeapon = s.equippedWeapon -- 412
	storyRun.inventory.wood = s.wood -- 413
	storyRun.inventory.bell = s.bell -- 414
	storyRun.inventory.scrap = s.scrap -- 415
	storyRun.inventory.wedge = s.wedge -- 416
	storyRun.inventory.ammo = s.ammo -- 417
	storyRun.inventory.shield = s.shield -- 418
	storyRun.inventory.pass = s.pass -- 419
	storyRun.inventory.quickbelt = s.quickbelt -- 420
	local k = 0 -- 421
	do -- 421
		k = 0 -- 422
		while k < #s.taken do -- 422
			storyRun.taken[s.taken[k + 1]] = true -- 423
			k = k + 1 -- 422
		end -- 422
	end -- 422
	do -- 422
		k = 0 -- 425
		while k < #s.segments do -- 425
			storyRun.story.segments[s.segments[k + 1]] = true -- 426
			k = k + 1 -- 425
		end -- 425
	end -- 425
	if s.campaignRoute ~= nil then -- 425
		storyRun.route = s.campaignRoute -- 429
	end -- 429
	if s.joined ~= nil then -- 429
		storyRun.joined = s.joined -- 432
	end -- 432
	if s.c1Latch ~= nil then -- 432
		storyRun.c1Latch = s.c1Latch -- 435
	end -- 435
	if s.c2Latch ~= nil then -- 435
		storyRun.c2Latch = s.c2Latch -- 438
	end -- 438
	if s.props ~= nil then -- 438
		do -- 438
			k = 0 -- 441
			while k < #s.props do -- 441
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 442
				local pid = parts[1] -- 443
				if pid ~= nil and pid ~= "" then -- 443
					local ____storyRun_props_36 = storyRun.props -- 445
					local ____temp_32 -- 446
					if parts[2] == nil then -- 446
						____temp_32 = true -- 446
					else -- 446
						____temp_32 = parts[2] == "1" -- 446
					end -- 446
					local ____temp_34 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 447
					local ____temp_35 = parts[4] == "1" -- 448
					local ____temp_33 -- 449
					if parts[5] == "1" then -- 449
						____temp_33 = true -- 449
					else -- 449
						____temp_33 = nil -- 449
					end -- 449
					____storyRun_props_36[pid] = {broken = ____temp_32, hp = ____temp_34, wedge = ____temp_35, revealed = ____temp_33} -- 445
				end -- 445
				k = k + 1 -- 441
			end -- 441
		end -- 441
	end -- 441
	local stTalents = createStoryTalents(s.seed) -- 454
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 454
		stTalents.randomState = s.talentSeed -- 456
	end -- 456
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 456
		stTalents.attempt = s.escortAttempt -- 459
	end -- 459
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 459
		stTalents.variant = s.escortVariant -- 462
	end -- 462
	stTalents.deferred = s.talentDeferred == true -- 464
	stTalents.room = s.talentRoom or "" -- 465
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 465
		do -- 465
			k = 0 -- 467
			while k < #s.talentRanks do -- 467
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 468
				local ____temp_37 -- 469
				if parts[1] ~= nil then -- 469
					____temp_37 = normalizeLegacyTalent(parts[1]) -- 469
				else -- 469
					____temp_37 = nil -- 469
				end -- 469
				local norm = ____temp_37 -- 469
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 470
				if norm ~= nil and rk > 0 then -- 470
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 472
				end -- 472
				k = k + 1 -- 467
			end -- 467
		end -- 467
	else -- 467
		stTalents.ranks.vitality = s.talentVitality or 0 -- 477
		stTalents.ranks.focus = s.talentReload or 0 -- 478
		stTalents.ranks.guard = s.talentGuard or 0 -- 479
		stTalents.ranks.salvage = s.talentCraft or 0 -- 480
	end -- 480
	if s.talentOffers ~= nil then -- 480
		do -- 480
			k = 0 -- 483
			while k < #s.talentOffers do -- 483
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 484
				if norm ~= nil then -- 484
					local ____stTalents_offers_38 = stTalents.offers -- 484
					____stTalents_offers_38[#____stTalents_offers_38 + 1] = norm -- 486
				end -- 486
				k = k + 1 -- 483
			end -- 483
		end -- 483
	end -- 483
	storyRun.story.talents = stTalents -- 490
	current = idx -- 491
	clock:reset() -- 492
	if fe ~= nil then -- 492
		fe.screen = "play" -- 494
	end -- 494
	play = nil -- 496
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 497
	local cur = play -- 498
	if cur ~= nil then -- 498
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 498
			cur.cartAxle = s.cartAxle -- 501
			cur.cartDocked = s.cartDocked -- 502
		end -- 502
		if s.playerX ~= nil and s.playerX >= 0 then -- 502
			cur.player.x = math.max( -- 505
				cur.room.minX + 16, -- 505
				math.min(cur.room.maxX - 16, s.playerX) -- 505
			) -- 505
			cur.player.y = math.max(0, s.playerY or 0) -- 506
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 506
				cur.player.depth = math.max( -- 508
					cur.room.depth.min, -- 508
					math.min(cur.room.depth.max, s.playerDepth) -- 508
				) -- 508
			end -- 508
		end -- 508
		if cur.room.key == "gate" and s.gateTick ~= nil and s.gateTick > 0 then -- 508
			cur.gateTick = s.gateTick -- 512
		end -- 512
		if cur.room.key == "village" then -- 512
			if s.hasBottle == true then -- 512
				cur.hasBottle = true -- 515
			end -- 515
			if s.villagePassed == true then -- 515
				cur.passed = true -- 516
			end -- 516
		end -- 516
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 516
			cur.phase = "prologue-wake" -- 525
		end -- 525
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 525
			cur.carryOn = true -- 529
			storyRun.story.carry = true -- 530
		end -- 530
	end -- 530
	return play -- 533
end -- 533
function flushProfile() -- 832
	local cur = play -- 833
	if cur ~= nil and cur.archiveDirty then -- 833
		cur.archiveDirty = false -- 835
		markProfilePending(profile) -- 836
	end -- 836
	local ok = flushSaveProfile() -- 838
	if not ok and cur ~= nil then -- 838
		cur.archiveDirty = true -- 840
	end -- 840
	return ok -- 842
end -- 842
function officialStartIndex() -- 846
	local mp = profile.museumPhase -- 847
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 848
	return inMuseum and roomIndexByKey("museum") or 0 -- 849
end -- 849
function roomIndexByKey(key) -- 852
	local i = 0 -- 853
	do -- 853
		i = 0 -- 854
		while i < #ROOMS do -- 854
			if ROOMS[i + 1].key == key then -- 854
				return i -- 856
			end -- 856
			i = i + 1 -- 854
		end -- 854
	end -- 854
	return 0 -- 859
end -- 859
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride) -- 862
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 862
		targetRun.story.route = "child" -- 867
		targetRun.story.settled = true -- 868
		targetRun.story.countTick = 1440 -- 869
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 869
		targetRun.story.route = "soldier" -- 872
		targetRun.story.settled = true -- 873
		targetRun.joined = true -- 874
		targetRun.story.handDone = true -- 875
		targetRun.story.tied = true -- 876
		local ____targetRun_story_75 = targetRun.story -- 877
		targetRun.story.maxHpAtGate = 3 -- 877
		____targetRun_story_75.hpAtGate = 3 -- 877
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 877
			targetRun.story.carry = true -- 879
		end -- 879
		if roomKey == "escort4" or roomKey == "escort5" then -- 879
			targetRun.inventory.wood = 2 -- 882
			targetRun.inventory.bell = 1 -- 883
		end -- 883
		if roomKey == "escort3" then -- 883
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 886
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 887
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 888
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 889
		end -- 889
	end -- 889
end -- 862
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute) -- 894
	if source == nil then -- 894
		source = "debug" -- 894
	end -- 894
	if fresh == nil then -- 894
		fresh = false -- 894
	end -- 894
	current = idx -- 895
	clock:reset() -- 896
	if fe ~= nil then -- 896
		fe.screen = "play" -- 898
	end -- 898
	play = nil -- 900
	if fresh or source == "chapter" or storyRun == nil then -- 900
		storyRun = createRun( -- 903
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 903
			source, -- 903
			profile -- 903
		) -- 903
		if fresh or source == "official" then -- 903
			autosaveRetryAt = 0 -- 905
			autosaveCooldown = 0 -- 906
			runPlaySeconds = 0 -- 907
			autosaveTimer = 0 -- 908
			lastAutosaveSig = "" -- 909
		end -- 909
		if source == "chapter" then -- 909
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 912
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute) -- 913
		end -- 913
	else -- 913
		storyRun.source = source -- 916
	end -- 916
	ensurePlay() -- 918
	local firstPlay = play -- 920
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 920
		firstPlay.phase = "prologue-wake" -- 923
	end -- 923
	flushProfile() -- 925
end -- 925
function applySize() -- 928
	if root == nil then -- 928
		return -- 930
	end -- 930
	root.size = Size(viewW, viewH) -- 932
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 933
	stageVp = computeStageViewport(viewW, viewH) -- 934
	if input ~= nil then -- 934
		input:setStageViewport(stageVp) -- 936
	end -- 936
	if fe ~= nil then -- 936
		fe:setStagePlacement(stageVp) -- 939
	end -- 939
end -- 939
function syncFrameAdapters(frameDt) -- 943
	if input == nil then -- 943
		return -- 945
	end -- 945
	local target = input.target -- 947
	if not target.supportsTouch and not target.supportsGamepad then -- 947
		return -- 949
	end -- 949
	local p = play -- 951
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 952
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 953
		p, -- 955
		stageVp.stageW, -- 955
		stageVp.stageH, -- 955
		input:isTouchMode() -- 955
	) or ({}) -- 955
	local isFs = false -- 958
	if target:canToggleFullscreen() then -- 958
		do -- 958
			local function ____catch() -- 958
				isFs = false -- 963
			end -- 963
			local ____try = pcall(function() -- 963
				isFs = App.fullScreen -- 961
			end) -- 961
			if not ____try then -- 961
				____catch() -- 961
			end -- 961
		end -- 961
	end -- 961
	local ____input_94 = input -- 966
	local ____input_syncFrame_95 = input.syncFrame -- 966
	local ____stageVp_87 = stageVp -- 967
	local ____temp_88 = fe ~= nil and fe.screen or "title" -- 969
	local ____storyRun_89 = storyRun -- 971
	local ____isPlayMode_78 -- 972
	if isPlayMode then -- 972
		____isPlayMode_78 = fe and fe.cam -- 972
	else -- 972
		____isPlayMode_78 = nil -- 972
	end -- 972
	local ____input_90 = input -- 973
	local ____temp_79 -- 974
	if fe ~= nil then -- 974
		____temp_79 = fe.contract:isAssistHintsEnabled() -- 974
	else -- 974
		____temp_79 = true -- 974
	end -- 974
	local ____temp_80 -- 975
	if fe ~= nil then -- 975
		____temp_80 = fe.audio:isAllMuted() -- 975
	else -- 975
		____temp_80 = false -- 975
	end -- 975
	local ____isFs_91 = isFs -- 976
	local ____storyTalentBoxes_92 = storyTalentBoxes -- 977
	local ____temp_81 -- 978
	if p and fe then -- 978
		____temp_81 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 978
	else -- 978
		____temp_81 = nil -- 978
	end -- 978
	local ____temp_93 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 979
	local ____temp_86 = fe and fe.roguelikeUi:isLedgerOpen() -- 980
	if ____temp_86 == nil then -- 980
		____temp_86 = false -- 980
	end -- 980
	____input_syncFrame_95(____input_94, { -- 966
		viewport = ____stageVp_87, -- 967
		mode = 1, -- 968
		screen = ____temp_88, -- 969
		play = p, -- 970
		run = ____storyRun_89, -- 971
		cam = ____isPlayMode_78, -- 972
		input = ____input_90, -- 973
		assistHintsEnabled = ____temp_79, -- 974
		isMuted = ____temp_80, -- 975
		isFullscreen = ____isFs_91, -- 976
		storyTalentBoxes = ____storyTalentBoxes_92, -- 977
		escortDeathBoxes = ____temp_81, -- 978
		ledgerBox = ____temp_93, -- 979
		ledgerOpen = ____temp_86, -- 980
		dt = frameDt -- 981
	}) -- 981
end -- 981
function renderTouchOverlay() -- 985
	if input ~= nil then -- 985
		input:renderOverlay() -- 986
	end -- 986
end -- 986
function tick(frameDt) -- 989
	appClock = appClock + math.min( -- 990
		0.05, -- 990
		math.max(0, frameDt) -- 990
	) -- 990
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 991
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 992
	if w ~= viewW or h ~= viewH then -- 992
		viewW = w -- 994
		viewH = h -- 995
		applySize() -- 996
	end -- 996
	if input == nil then -- 996
		return -- 999
	end -- 999
	syncFrameAdapters(frameDt) -- 1001
	input:update(frameDt) -- 1002
	if input.userInteracted then -- 1002
		onFirstUserGesture() -- 1005
	end -- 1005
	if pendingWinSizeSaveTimer > 0 then -- 1005
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1008
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1008
			do -- 1008
				pcall(function() -- 1008
					if not App.fullScreen then -- 1008
						local ws = App.winSize -- 1012
						if ws.width >= 640 and ws.height >= 360 then -- 1012
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1014
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1015
							saveControlSettings(input.settings) -- 1016
						end -- 1016
					end -- 1016
				end) -- 1016
			end -- 1016
		end -- 1016
	end -- 1016
	if input.muteTogglePressed and fe ~= nil then -- 1016
		input.muteTogglePressed = false -- 1025
		local muted = fe.audio:toggleAllMuted() -- 1026
		input.settings.muted = muted -- 1027
		saveControlSettings(input.settings) -- 1028
	end -- 1028
	if input.fullscreenTogglePressed then -- 1028
		input.fullscreenTogglePressed = false -- 1031
		toggleFullscreen() -- 1032
	end -- 1032
	syncPowerMode() -- 1034
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1034
		startupNoticeShown = true -- 1036
		local rel = getReleaseConfig() -- 1037
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1037
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1039
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1039
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1041
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1041
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1043
		end -- 1043
	end -- 1043
	if input.artifactTogglePressed then -- 1043
		input.artifactTogglePressed = false -- 1047
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1047
			play:toggleArtifactWeapon() -- 1050
		end -- 1050
	end -- 1050
	if input.bottleCanceled and play ~= nil then -- 1050
		input.bottleCanceled = false -- 1054
		play.aimHold = 0 -- 1055
		play.bottleAimX = -1 -- 1056
	end -- 1056
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1056
		if fe:canPickStoryTalent(play) then -- 1056
			play:chooseTalent(input.pickRoom - 1) -- 1063
		end -- 1063
	end -- 1063
	input.pickRoom = 0 -- 1066
	tickFrontend(frameDt) -- 1067
	renderTouchOverlay() -- 1068
end -- 1068
function registerPlay() -- 1072
	local reg = _G.package.loaded -- 1073
	reg["watch.play"] = play -- 1074
	reg["watch.room"] = ROOMS[current + 1].key -- 1075
end -- 1075
function ensurePlay(resume) -- 1079
	if storyRun == nil then -- 1079
		storyRun = createRun(20261124, "debug", profile) -- 1083
	end -- 1083
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1085
	registerPlay() -- 1086
	clock:reset() -- 1087
	if fe ~= nil then -- 1087
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1089
	end -- 1089
end -- 1089
function applyRoomTransition(p) -- 1094
	if p.wantRoom == "" then -- 1094
		return false -- 1096
	end -- 1096
	local key = p.wantRoom -- 1098
	p.wantRoom = "" -- 1099
	local idx = -1 -- 1100
	local j = 0 -- 1101
	do -- 1101
		j = 0 -- 1102
		while j < #ROOMS do -- 1102
			if ROOMS[j + 1].key == key then -- 1102
				idx = j -- 1104
			end -- 1104
			j = j + 1 -- 1102
		end -- 1102
	end -- 1102
	if idx < 0 then -- 1102
		return false -- 1108
	end -- 1108
	flushProfile() -- 1113
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart() then -- 1113
		p.restartStory = false -- 1115
		if fe ~= nil then -- 1115
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1117
			fe.screen = "epilogue" -- 1118
		end -- 1118
		if input ~= nil then -- 1118
			input:clearTransient(true) -- 1120
		end -- 1120
		return true -- 1121
	end -- 1121
	local leaving = p:drainEvents() -- 1123
	if p.restartStory then -- 1123
		local nextSource = storyRun and storyRun.source or "debug" -- 1125
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1126
		storyRun = createRun(nextSeed, nextSource, profile) -- 1127
	end -- 1127
	current = idx -- 1129
	ensurePlay() -- 1130
	local fresh = play -- 1131
	if fresh ~= nil then -- 1131
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1131
			fresh.phase = "prologue-wake" -- 1134
		end -- 1134
		fresh:adoptEvents(leaving) -- 1136
	end -- 1136
	if not p.restartStory then -- 1136
		saveCurrentSession() -- 1139
	end -- 1139
	clock:reset() -- 1141
	return true -- 1142
end -- 1142
function tickFrontend(frameDt) -- 1145
	if fe == nil or input == nil then -- 1145
		return -- 1147
	end -- 1147
	if fe.screen ~= "play" then -- 1147
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1152
		input:consumeEdges() -- 1153
		if act.type == "splashDone" then -- 1153
			fe.menus:resetInput() -- 1155
			fe.screen = "title" -- 1156
		elseif act.type == "continue" then -- 1156
			if continueOfficialStory() == nil then -- 1156
				fe:showToast("读取存档失败", 2.2) -- 1159
			end -- 1159
		elseif act.type == "start" or act.type == "replayStory" then -- 1159
			if clearSessionForRestart() then -- 1159
				enterPlayRoom( -- 1162
					officialStartIndex(), -- 1162
					"official", -- 1162
					true -- 1162
				) -- 1162
			end -- 1162
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1162
			enterPlayRoom( -- 1164
				act.roomIndex, -- 1164
				"chapter", -- 1164
				false, -- 1164
				nil, -- 1164
				act.route -- 1164
			) -- 1164
		elseif act.type == "openChapters" then -- 1164
			fe.menus:openChapters() -- 1166
			fe.screen = "chapters" -- 1167
		elseif act.type == "openControls" then -- 1167
			fe.menus:resetInput() -- 1169
			fe.screen = "controls" -- 1170
		elseif act.type == "openSaves" then -- 1170
			fe.menus:openSaves(false) -- 1172
			fe.screen = "saves" -- 1173
		elseif act.type == "openSettings" then -- 1173
			fe.menus:openSettings() -- 1175
			fe.screen = "settings" -- 1176
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1176
			if loadOfficialSlot(act.slot) ~= nil then -- 1176
				fe:showToast( -- 1179
					"已读取" .. slotDisplayName(act.slot), -- 1179
					2 -- 1179
				) -- 1179
			else -- 1179
				fe:showToast("读取存档失败", 2.2) -- 1181
			end -- 1181
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1181
			deleteSaveSlotById(act.slot) -- 1184
		elseif act.type == "openHistory" then -- 1184
			fe.menus:openHistory(true) -- 1186
			fe.screen = "history" -- 1187
		elseif act.type == "backEpilogue" then -- 1187
			fe.menus:resetInput() -- 1189
			fe.screen = "epilogue" -- 1190
		elseif act.type == "backTitle" then -- 1190
			fe.menus:resetInput() -- 1192
			fe.screen = "title" -- 1193
		elseif act.type == "backPause" then -- 1193
			fe.menus:resetInput() -- 1195
			fe.screen = "play" -- 1196
		elseif act.type == "quit" then -- 1196
			quitGame() -- 1198
		end -- 1198
		return -- 1200
	end -- 1200
	if play == nil then -- 1200
		ensurePlay() -- 1205
	end -- 1205
	if play == nil then -- 1205
		return -- 1208
	end -- 1208
	local p = play -- 1210
	p.aimX = input.mx -- 1212
	p.aimY = input.my -- 1213
	local zoneTap = input.touchZoneTap -- 1215
	if zoneTap ~= "ledger:toggle" then -- 1215
		input.touchZoneTap = "" -- 1216
	end -- 1216
	if not p.paused and p.escortFailed then -- 1216
		local deathAction = "" -- 1220
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1220
			deathAction = "retry" -- 1222
		elseif zoneTap == "escort:title" then -- 1222
			deathAction = "title" -- 1224
		else -- 1224
			if input.navLeft or input.navPrevTab then -- 1224
				fe.roguelikeUi.deathSelected = 0 -- 1227
			elseif input.navRight or input.navNextTab then -- 1227
				fe.roguelikeUi.deathSelected = 1 -- 1229
			end -- 1229
			if input.pause.pressed or input.navBack then -- 1229
				deathAction = "title" -- 1232
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1232
				deathAction = "retry" -- 1234
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1234
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1236
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1236
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1239
			end -- 1239
		end -- 1239
		if deathAction == "retry" then -- 1239
			input:consumeEdges() -- 1243
			p:confirmEscortRestart() -- 1244
			applyRoomTransition(p) -- 1245
			return -- 1246
		end -- 1246
		if deathAction == "title" then -- 1246
			input:consumeEdges() -- 1249
			fe.audio:stopRoomTransient() -- 1250
			fe.menus:resetInput() -- 1251
			fe.screen = "title" -- 1252
			input:clearTransient(true) -- 1253
			return -- 1254
		end -- 1254
		input.pause.pressed = false -- 1256
		input.retry.pressed = false -- 1257
		input.fire.pressed = false -- 1258
	end -- 1258
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1258
		clock:reset() -- 1262
		fe:renderPlay( -- 1263
			frameDt, -- 1263
			p, -- 1263
			input, -- 1263
			stageVp.stageW, -- 1263
			stageVp.stageH -- 1263
		) -- 1263
		input:consumeEdges() -- 1264
		return -- 1265
	end -- 1265
	local offers = p:getStoryTalentOffers() -- 1268
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1268
		if fe.hud.talentSelected >= #offers then -- 1268
			fe.hud.talentSelected = 0 -- 1271
		end -- 1271
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1271
			local idx = __TS__ParseInt( -- 1274
				string.sub(zoneTap, 8), -- 1274
				10 -- 1274
			) -- 1274
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1274
				fe.hud.talentSelected = idx -- 1276
				input.fire.pressed = false -- 1277
			end -- 1277
		else -- 1277
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1280
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1283
			if totalDelta ~= 0 then -- 1283
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1285
				input.talentDelta = 0 -- 1286
			end -- 1286
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1286
				p:chooseTalent(fe.hud.talentSelected) -- 1289
				input.talentConfirm = false -- 1290
				input.fire.pressed = false -- 1291
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1291
				input.fire.pressed = false -- 1294
			end -- 1294
		end -- 1294
	end -- 1294
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1294
		if input.navConfirm then -- 1294
			input.interact.pressed = true -- 1302
		end -- 1302
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1304
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1304
			flushProfile() -- 1306
			if p.run.source == "official" and hasSessionSave() then -- 1306
				clearSession() -- 1308
				fe.menus:refreshSaveSlots() -- 1309
			end -- 1309
			fe.audio:stopRoomTransient() -- 1311
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1312
			fe.screen = "epilogue" -- 1316
			input:clearTransient(true) -- 1317
			input:consumeEdges() -- 1318
			return -- 1319
		end -- 1319
	end -- 1319
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1319
		p:closeCraftBench() -- 1324
		input:consumeEdges() -- 1325
		return -- 1326
	end -- 1326
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1326
		input.pause.pressed = true -- 1329
		input.fire.pressed = false -- 1330
		input.fire.held = false -- 1331
		input.uiPressed = false -- 1332
	end -- 1332
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1332
		p.paused = true -- 1335
		p.aimHold = 0 -- 1336
		p.bottleAimX = -1 -- 1337
		saveCurrentSession() -- 1338
		fe.menus:openPause() -- 1339
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1340
		input:clearTransient(true) -- 1341
		input:consumeEdges() -- 1342
	end -- 1342
	if p.paused then -- 1342
		clock:reset() -- 1347
		local pauseAct = fe:renderPlay( -- 1348
			frameDt, -- 1348
			p, -- 1348
			input, -- 1348
			stageVp.stageW, -- 1348
			stageVp.stageH -- 1348
		) -- 1348
		input:consumeEdges() -- 1349
		if pauseAct.type == "resume" then -- 1349
			p.paused = false -- 1351
		elseif pauseAct.type == "retry" then -- 1351
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1351
				p:restartEscortRun() -- 1354
				applyRoomTransition(p) -- 1355
			else -- 1355
				ensurePlay({checkpoint = p.checkpoint}) -- 1357
			end -- 1357
		elseif pauseAct.type == "openChapters" then -- 1357
			fe.audio:stopRoomTransient() -- 1360
			fe.audio:setPaused(false) -- 1361
			fe.menus:openChapters(current) -- 1362
			fe.screen = "chapters" -- 1363
		elseif pauseAct.type == "toggleFullscreen" then -- 1363
			toggleFullscreen() -- 1365
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1365
			saveToManualSlot(pauseAct.slot) -- 1367
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1367
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1367
				fe:showToast( -- 1370
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1370
					2 -- 1370
				) -- 1370
			else -- 1370
				fe:showToast("读取存档失败", 2.2) -- 1372
			end -- 1372
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1372
			deleteSaveSlotById(pauseAct.slot) -- 1375
		elseif pauseAct.type == "quit" then -- 1375
			quitGame() -- 1377
		elseif pauseAct.type == "toTitle" then -- 1377
			saveCurrentSession() -- 1379
			fe.menus:resetInput() -- 1380
			fe.screen = "title" -- 1381
		end -- 1381
		return -- 1383
	end -- 1383
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1386
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1387
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1387
		input:consumeEdges() -- 1390
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1390
			p:restartEscortRun() -- 1393
			applyRoomTransition(p) -- 1394
		else -- 1394
			ensurePlay({checkpoint = p.checkpoint}) -- 1397
		end -- 1397
		return -- 1399
	end -- 1399
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1402
	if worldPromptClick == "tap" then -- 1402
		input.interact.pressed = true -- 1404
		input.interact.held = true -- 1405
		input.frameInteractPressed = true -- 1406
		input.fire.pressed = false -- 1407
		input.fire.held = false -- 1408
	elseif worldPromptClick == "hold" then -- 1408
		if input.uiPressed or input.fire.pressed then -- 1408
			input.interact.pressed = true -- 1411
			input.frameInteractPressed = true -- 1412
		end -- 1412
		input.interact.held = true -- 1414
		input.fire.pressed = false -- 1415
		input.fire.held = false -- 1416
	end -- 1416
	local steps = clock:advance(frameDt) -- 1419
	local i = 0 -- 1420
	do -- 1420
		i = 0 -- 1421
		while i < steps do -- 1421
			input:beginStep(i == 0) -- 1422
			p:update(STEP, input) -- 1423
			input:endStep() -- 1424
			if p.wantRoom ~= "" then -- 1424
				break -- 1426
			end -- 1426
			i = i + 1 -- 1421
		end -- 1421
	end -- 1421
	if applyRoomTransition(p) then -- 1421
		return -- 1432
	end -- 1432
	flushProfile() -- 1436
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1436
		runPlaySeconds = runPlaySeconds + math.min( -- 1438
			0.1, -- 1438
			math.max(0, frameDt) -- 1438
		) -- 1438
		autosaveTimer = autosaveTimer + math.min( -- 1439
			0.1, -- 1439
			math.max(0, frameDt) -- 1439
		) -- 1439
		if autosaveCooldown > 0 then -- 1439
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1441
		end -- 1441
	end -- 1441
	if p.run.finished and p.run.source == "official" and hasSessionSave() then -- 1441
		clearSession() -- 1445
		fe.menus:refreshSaveSlots() -- 1446
	elseif p.sessionDirty then -- 1446
		if appClock >= autosaveRetryAt then -- 1446
			saveCurrentSession() -- 1448
		end -- 1448
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1448
		local sig = sessionMilestoneSignature(p) -- 1450
		if lastAutosaveSig == "" then -- 1450
			lastAutosaveSig = sig -- 1452
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1452
			saveCurrentSession() -- 1454
		end -- 1454
	end -- 1454
	fe:renderPlay( -- 1457
		frameDt, -- 1457
		p, -- 1457
		input, -- 1457
		stageVp.stageW, -- 1457
		stageVp.stageH -- 1457
	) -- 1457
end -- 1457
profile = emptySave() -- 31
profileStatus = "missing" -- 32
local profileDetail = "" -- 33
current = 0 -- 34
viewW = 0 -- 35
viewH = 0 -- 36
clock = __TS__New(StepClock) -- 40
stageVp = computeStageViewport(1280, 720) -- 41
audioUnlocked = false -- 43
appClock = 0 -- 44
local lastBackPressClock = -10 -- 45
runPlaySeconds = 0 -- 46
autosaveTimer = 0 -- 47
AUTOSAVE_INTERVAL_AFTER_WRITE = 2.5 -- 48
autosaveCooldown = 0 -- 49
autosaveRetryAt = 0 -- 50
lastAutosaveSig = "" -- 51
windowFocused = true -- 52
pendingWinSizeSaveTimer = -1 -- 54
startupNoticeShown = false -- 55
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 56
local function isReleaseBuild() -- 62
	return isReleaseMode() -- 63
end -- 62
local function handleBackButton() -- 152
	if fe == nil then -- 152
		return -- 154
	end -- 154
	if fe.screen == "splash" then -- 154
		fe.menus:resetSplash() -- 157
		fe.screen = "title" -- 158
		fe.menus:resetInput() -- 159
		return -- 160
	end -- 160
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 160
		fe.menus:triggerBack() -- 163
		return -- 164
	end -- 164
	if fe.screen == "title" then -- 164
		if not canQuitApp() then -- 164
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 168
			return -- 169
		end -- 169
		if appClock - lastBackPressClock <= 2 then -- 169
			quitGame() -- 172
		else -- 172
			lastBackPressClock = appClock -- 174
			fe:showToast("再按一次返回退出游戏", 2) -- 175
		end -- 175
		return -- 177
	end -- 177
	if fe.screen == "play" and play ~= nil then -- 177
		if play.escortFailed then -- 177
			fe.audio:stopRoomTransient() -- 181
			fe.menus:resetInput() -- 182
			fe.screen = "title" -- 183
			if input ~= nil then -- 183
				input:clearTransient(true) -- 184
			end -- 184
			return -- 185
		end -- 185
		if fe.roguelikeUi:isLedgerOpen() then -- 185
			fe.roguelikeUi:closeLedger() -- 188
			return -- 189
		end -- 189
		if play.paused then -- 189
			fe.menus:triggerBack() -- 192
			return -- 193
		end -- 193
		if play.craftBench.active then -- 193
			play:closeCraftBench() -- 196
			return -- 197
		end -- 197
		play.paused = true -- 199
		play.aimHold = 0 -- 200
		play.bottleAimX = -1 -- 201
		saveCurrentSession() -- 202
		fe.menus:openPause() -- 203
		if input ~= nil then -- 203
			input:clearTransient(true) -- 204
		end -- 204
	end -- 204
end -- 152
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 213
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 215
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 215
		quitGame() -- 217
		return -- 218
	end -- 218
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 221
	if fe.screen == "splash" then -- 221
		fe.menus:resetSplash() -- 223
		fe.screen = "title" -- 224
		fe.menus:focusQuit("title") -- 225
		fe:showToast( -- 226
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 226
			2.6 -- 226
		) -- 226
		return -- 227
	end -- 227
	if fe.screen == "play" and play ~= nil then -- 227
		if fe.roguelikeUi:isLedgerOpen() then -- 227
			fe.roguelikeUi:closeLedger() -- 231
		end -- 231
		if not play.paused then -- 231
			if play.craftBench.active then -- 231
				play:closeCraftBench() -- 235
			end -- 235
			play.paused = true -- 237
			play.aimHold = 0 -- 238
			play.bottleAimX = -1 -- 239
			local saved = saveCurrentSession() -- 240
			fe.menus:openPause() -- 241
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 242
			if input ~= nil then -- 242
				input:clearTransient(true) -- 243
			end -- 243
			syncPowerMode() -- 244
			fe:showToast( -- 245
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 245
				3 -- 245
			) -- 245
			return -- 246
		end -- 246
		fe.menus:focusQuit("play") -- 248
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 249
		fe:showToast( -- 250
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 250
			2.6 -- 250
		) -- 250
		return -- 251
	end -- 251
	if fe.screen == "title" then -- 251
		fe.menus:focusQuit("title") -- 254
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 255
		fe:showToast( -- 256
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 256
			2.6 -- 256
		) -- 256
		return -- 257
	end -- 257
	fe.screen = "title" -- 259
	fe.menus:focusQuit("title") -- 260
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 261
	fe:showToast( -- 262
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 262
		2.6 -- 262
	) -- 262
end -- 213
function ____exports.start(parent, _initialMode, startScreen) -- 536
	if _initialMode == nil then -- 536
		_initialMode = 1 -- 536
	end -- 536
	if startScreen == nil then -- 536
		startScreen = "title" -- 536
	end -- 536
	root = parent -- 537
	local loaded = loadSave() -- 541
	profile = loaded.state -- 542
	profileStatus = loaded.status -- 543
	profileDetail = loaded.detail -- 544
	fe = __TS__New(WatchFrontend, parent) -- 545
	fe.screen = startScreen -- 546
	if startScreen == "splash" then -- 546
		fe.menus:resetSplash() -- 548
	end -- 548
	fe.menus:refreshSaveSlots() -- 550
	fe:setVisible(true) -- 551
	input = __TS__New(Input) -- 553
	fe.audio:applyUserVolumes(input.settings) -- 554
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 555
	if input.settings.muted then -- 555
		fe.audio:setAllMuted(true) -- 557
	end -- 557
	fe.menus.onToggleFullscreen = function() -- 559
		toggleFullscreen() -- 560
	end -- 559
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 559
		do -- 559
			pcall(function() -- 559
				if input.settings.fullscreen then -- 559
					if not App.fullScreen then -- 559
						App.fullScreen = true -- 567
					end -- 567
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 567
					local curSize = App.winSize -- 570
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 570
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 573
					end -- 573
				end -- 573
			end) -- 573
		end -- 573
	end -- 573
	windowFocused = true -- 580
	lastAppliedIdle = nil -- 581
	startupNoticeShown = false -- 582
	syncPowerMode() -- 583
	input:attach( -- 584
		parent, -- 584
		{ -- 584
			onFirstUserGesture = function() -- 585
				onFirstUserGesture() -- 586
				if input ~= nil then -- 586
					input:markKeyboardActivity() -- 587
				end -- 587
			end, -- 585
			onToggleFullscreen = function() -- 589
				toggleFullscreen() -- 590
			end, -- 589
			onKeyDownEvent = function(____, key) -- 592
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 592
					if key == "1" or key == "2" or key == "3" then -- 592
						if input ~= nil then -- 592
							input:requestPickRoom(__TS__Number(key)) -- 595
						end -- 595
						return -- 596
					end -- 596
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 596
						play:toggleArtifactWeapon() -- 599
						return -- 600
					end -- 600
				end -- 600
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 603
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 603
					fe.menus:onKeyEvent(key) -- 605
				end -- 605
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 605
					if key == "E" then -- 605
						input.interact.pressed = true -- 609
					elseif key == "Space" then -- 609
						input.jump.pressed = true -- 611
					elseif key == "Escape" then -- 611
						input.pause.pressed = true -- 613
					end -- 613
				end -- 613
			end -- 592
		} -- 592
	) -- 592
	parent:gslot( -- 620
		"AppChange", -- 620
		function(settingName) -- 620
			if input == nil or not isDesktopNative() then -- 620
				return -- 622
			end -- 622
			if settingName == "FullScreen" then -- 622
				do -- 622
					pcall(function() -- 622
						input.settings.fullscreen = App.fullScreen -- 626
						saveControlSettings(input.settings) -- 627
					end) -- 627
				end -- 627
			elseif settingName == "Size" then -- 627
				pendingWinSizeSaveTimer = 0.45 -- 632
			end -- 632
		end -- 620
	) -- 620
	parent:gslot( -- 637
		"AppEvent", -- 637
		function(eventType, payload) -- 637
			if eventType == "BackButton" then -- 637
				handleBackButton() -- 639
				return -- 640
			end -- 640
			if eventType == "WindowClose" then -- 640
				handleWindowClose(type(payload) == "number" and payload or nil) -- 643
				return -- 644
			end -- 644
			if eventType == "Quit" or eventType == "Shutdown" then -- 644
				flushProfile() -- 647
				saveCurrentSession() -- 648
				if input ~= nil then -- 648
					input:clearTransient(false) -- 649
				end -- 649
				return -- 650
			end -- 650
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 650
				windowFocused = false -- 653
				flushProfile() -- 654
				saveCurrentSession() -- 655
				if input ~= nil then -- 655
					input:clearTransient(true) -- 656
				end -- 656
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 656
					play.paused = true -- 658
					play.aimHold = 0 -- 659
					play.bottleAimX = -1 -- 660
					fe.menus:openPause() -- 661
				end -- 661
				if fe ~= nil then -- 661
					fe.audio:setPaused(true) -- 664
				end -- 664
				syncPowerMode() -- 666
				return -- 667
			end -- 667
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 667
				windowFocused = true -- 670
				if fe ~= nil then -- 670
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 672
					fe.audio:setPaused(paused) -- 673
				end -- 673
				syncPowerMode() -- 675
			end -- 675
		end -- 637
	) -- 637
	viewW = View.size.width -- 679
	viewH = View.size.height -- 680
	applySize() -- 681
	local reg = _G.package.loaded -- 684
	reg["watch.input"] = input -- 685
	reg["watch.touch"] = input:getTouchRouter() -- 686
	reg["watch.gamepad"] = input:getGamepadRouter() -- 687
	reg["watch.fe"] = { -- 688
		setScreen = function(sc) -- 689
			if fe == nil then -- 689
				return -- 691
			end -- 691
			clock:reset() -- 693
			fe.screen = sc -- 694
			if sc == "splash" then -- 694
				fe.menus:resetSplash() -- 696
			elseif sc == "chapters" then -- 696
				fe.menus:openChapters() -- 698
			elseif sc == "epilogue" then -- 698
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 700
			elseif sc == "history" then -- 700
				fe.menus:openHistory(false) -- 705
			else -- 705
				fe.menus:resetInput() -- 707
			end -- 707
			if sc == "play" then -- 707
				ensurePlay() -- 710
			end -- 710
		end, -- 689
		jumpRoom = function(keyOrIdx) -- 713
			local idx = -1 -- 714
			if type(keyOrIdx) == "number" then -- 714
				idx = keyOrIdx -- 716
			else -- 716
				local k = 0 -- 718
				do -- 718
					k = 0 -- 719
					while k < #ROOMS do -- 719
						if ROOMS[k + 1].key == keyOrIdx then -- 719
							idx = k -- 721
						end -- 721
						k = k + 1 -- 719
					end -- 719
				end -- 719
			end -- 719
			if idx >= 0 and idx < #ROOMS then -- 719
				enterPlayRoom(idx, "debug") -- 726
			end -- 726
		end, -- 713
		getPlay = function() return play end, -- 729
		getFrontend = function() return fe end, -- 730
		startStory = function(seed) -- 732
			enterPlayRoom( -- 733
				officialStartIndex(), -- 733
				"official", -- 733
				true, -- 733
				seed -- 733
			) -- 733
			return play -- 734
		end, -- 732
		previewChapter = function(idx, routeOrSeed, seed) -- 737
			enterPlayRoom( -- 738
				idx, -- 738
				"chapter", -- 738
				false, -- 738
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 738
				type(routeOrSeed) == "string" and routeOrSeed or nil -- 739
			) -- 739
			return play -- 740
		end, -- 737
		getStoryRun = function() return storyRun end, -- 742
		getProfilePending = function() return profilePending() end, -- 743
		flushProfileNow = function() return flushProfile() end, -- 744
		getProfile = function() return profile end, -- 746
		getProfileStatus = function() return profileStatus end, -- 747
		getProfileDetail = function() return profileDetail end, -- 748
		useTestSave = function(name) -- 749
			setSaveFile(name) -- 750
			setSessionFile(name == "" and "" or name .. ".session") -- 751
			clearProfilePending() -- 752
			local loaded = loadSave() -- 753
			profile = loaded.state -- 754
			profileStatus = loaded.status -- 755
			profileDetail = loaded.detail -- 756
			if fe ~= nil then -- 756
				fe.menus:refreshSaveSlots() -- 757
			end -- 757
		end, -- 749
		useTestSession = function(name) -- 759
			setSessionFile(name) -- 760
			if fe ~= nil then -- 760
				fe.menus:refreshSaveSlots() -- 761
			end -- 761
		end, -- 759
		getSessionFile = getSessionFile, -- 763
		hasSessionSave = hasSessionSave, -- 764
		saveSessionNow = function() return saveCurrentSession() end, -- 765
		clearSessionNow = function() -- 766
			local ok = clearSession() -- 767
			if fe ~= nil then -- 767
				fe.menus:refreshSaveSlots() -- 768
			end -- 768
			return ok -- 769
		end, -- 766
		continueStory = function() return continueOfficialStory() end, -- 771
		listSaveSlots = function() return listSaveSlots() end, -- 772
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 773
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 774
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 775
		canSaveSession = function() return canSaveSession() end, -- 776
		saveNow = function() return saveSave(profile) end, -- 777
		getSaveFile = getSaveFile, -- 778
		isRelease = function() return isReleaseBuild() end, -- 779
		getReleaseVersion = function() -- 780
			local ____opt_55 = getReleaseConfig() -- 780
			return ____opt_55 and ____opt_55.version or "dev" -- 780
		end, -- 780
		toggleFullscreen = function() return toggleFullscreen() end, -- 781
		quitGame = function() return quitGame() end, -- 782
		handleBackButton = function() return handleBackButton() end, -- 783
		getViewport = function() return stageVp end, -- 784
		getTargetId = function() return getActiveTarget().id end, -- 785
		getTouchController = function() return input and input:getTouchControls() end, -- 786
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 787
		getGamepad = function() return input and input:getGamepadRouter() end, -- 788
		setGamepadSim = function(state) -- 789
			if input ~= nil then -- 789
				input:setGamepadSim(state) -- 790
			end -- 790
		end, -- 789
		injectTouch = function(phase, id, x, y, fromMouse) -- 792
			if input ~= nil then -- 792
				input:injectTouch( -- 793
					phase, -- 793
					id, -- 793
					x, -- 793
					y, -- 793
					fromMouse -- 793
				) -- 793
			end -- 793
		end, -- 792
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 795
		setInputMode = function(m) -- 796
			if input ~= nil then -- 796
				input:setInputMode(m) -- 797
			end -- 797
		end, -- 796
		setModePref = function(pref) -- 799
			if input ~= nil then -- 799
				input:setModePref(pref) -- 800
			end -- 800
		end, -- 799
		applyViewportForTest = function(w, h) -- 802
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 802
				testViewportOverride = {w = w, h = h} -- 804
				viewW = w -- 805
				viewH = h -- 806
			else -- 806
				testViewportOverride = nil -- 808
				viewW = View.size.width -- 809
				viewH = View.size.height -- 810
			end -- 810
			applySize() -- 812
			return stageVp -- 813
		end, -- 802
		getToast = function() return fe and fe:getToastText() or "" end -- 815
	} -- 815
	if startScreen == "play" then -- 815
		ensurePlay() -- 819
	end -- 819
	parent:schedule(function(frameDt) -- 822
		tick(frameDt) -- 823
		return false -- 824
	end) -- 822
end -- 536
return ____exports -- 536