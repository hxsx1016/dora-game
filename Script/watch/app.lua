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
function canSaveSession() -- 263
	if (fe and fe.screen) ~= "play" or play == nil or storyRun == nil then -- 263
		return false -- 265
	end -- 265
	if storyRun.source ~= "official" or play.run.finished then -- 265
		return false -- 268
	end -- 268
	if play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 268
		return false -- 271
	end -- 271
	return true -- 273
end -- 273
function clearSessionForRestart() -- 277
	if not clearSession() then -- 277
		if fe ~= nil then -- 277
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 279
		end -- 279
		return false -- 280
	end -- 280
	if fe ~= nil then -- 280
		fe.menus:refreshSaveSlots() -- 282
	end -- 282
	return true -- 283
end -- 283
function exportSessionWithMeta() -- 286
	if play == nil then -- 286
		return nil -- 288
	end -- 288
	local snap = play:exportSession() -- 290
	snap.savedAt = nowUnixSeconds() -- 291
	snap.playSeconds = math.max( -- 292
		0, -- 292
		math.floor(runPlaySeconds) -- 292
	) -- 292
	return snap -- 293
end -- 293
function sessionMilestoneSignature(p) -- 296
	local inv = p.run.inventory -- 297
	local takenCount = 0 -- 298
	for k in pairs(p.run.taken) do -- 299
		if p.run.taken[k] == true then -- 299
			takenCount = takenCount + 1 -- 300
		end -- 300
	end -- 300
	local segCount = 0 -- 302
	for k in pairs(p.run.story.segments) do -- 303
		if p.run.story.segments[k] == true then -- 303
			segCount = segCount + 1 -- 304
		end -- 304
	end -- 304
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 306
end -- 306
function saveCurrentSession() -- 319
	if not canSaveSession() or play == nil then -- 319
		return false -- 321
	end -- 321
	local snap = exportSessionWithMeta() -- 323
	if snap == nil then -- 323
		return false -- 325
	end -- 325
	local ok = saveSession(snap) -- 327
	play.sessionDirty = not ok -- 328
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 329
	if ok then -- 329
		autosaveTimer = 0 -- 331
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 332
		lastAutosaveSig = sessionMilestoneSignature(play) -- 333
	end -- 333
	if fe ~= nil then -- 333
		fe.menus:refreshSaveSlots() -- 335
	end -- 335
	return ok -- 336
end -- 336
function saveToManualSlot(slot) -- 339
	if not canSaveSession() or play == nil then -- 339
		if fe ~= nil then -- 339
			fe:showToast("当前段落无法手动存档", 2) -- 341
		end -- 341
		return false -- 342
	end -- 342
	local snap = exportSessionWithMeta() -- 344
	if snap == nil then -- 344
		return false -- 346
	end -- 346
	local ok = saveSlot(slot, snap) -- 348
	if fe ~= nil then -- 348
		fe.menus:refreshSaveSlots() -- 349
	end -- 349
	if ok then -- 349
		if fe ~= nil then -- 349
			fe:showToast( -- 351
				"已保存至" .. slotDisplayName(slot), -- 351
				2 -- 351
			) -- 351
		end -- 351
	else -- 351
		if fe ~= nil then -- 351
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 353
		end -- 353
	end -- 353
	return ok -- 355
end -- 355
function deleteSaveSlotById(slot) -- 358
	local ok = deleteSlot(slot) -- 359
	if fe ~= nil then -- 359
		fe.menus:refreshSaveSlots() -- 360
	end -- 360
	if fe ~= nil then -- 360
		fe:showToast( -- 361
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 361
			2 -- 361
		) -- 361
	end -- 361
	return ok -- 362
end -- 362
function continueOfficialStory() -- 365
	return loadOfficialSlot("auto") -- 366
end -- 366
function loadOfficialSlot(slot) -- 369
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 369
		play:confirmEscortRestart() -- 372
		applyRoomTransition(play) -- 373
		if fe ~= nil then -- 373
			fe.screen = "play" -- 374
		end -- 374
		return play -- 375
	end -- 375
	local res = loadSlot(slot) -- 377
	if res.status ~= "ok" or res.state == nil then -- 377
		if fe ~= nil then -- 377
			fe.menus:refreshSaveSlots() -- 379
		end -- 379
		return nil -- 380
	end -- 380
	local s = res.state -- 382
	local idx = roomIndexByKey(s.roomKey) -- 383
	if ROOMS[idx + 1].key ~= s.roomKey then -- 383
		return nil -- 385
	end -- 385
	autosaveRetryAt = 0 -- 387
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 388
	autosaveTimer = 0 -- 389
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 390
	lastAutosaveSig = "" -- 391
	storyRun = createRun(s.seed, "official", profile) -- 392
	storyRun.checkpoint = s.checkpoint -- 393
	storyRun.story.route = s.route -- 394
	storyRun.story.hp = s.hp -- 395
	storyRun.story.maxHp = s.maxHp -- 396
	storyRun.story.hpAtGate = s.hpAtGate -- 397
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 398
	storyRun.story.settled = s.settled -- 399
	storyRun.story.phase = s.phase -- 400
	storyRun.story.countTick = s.countTick -- 401
	storyRun.story.phaseTick = s.phaseTick -- 402
	storyRun.story.handTicks = s.handTicks -- 403
	storyRun.story.handDone = s.handDone -- 404
	storyRun.story.lineSaid = s.lineSaid -- 405
	storyRun.story.tied = s.tied -- 406
	storyRun.story.carry = s.carry -- 407
	storyRun.story.escortDone = s.escortDone -- 408
	storyRun.story.craftedWeapon = s.craftedWeapon -- 409
	storyRun.story.equippedWeapon = s.equippedWeapon -- 410
	storyRun.inventory.wood = s.wood -- 411
	storyRun.inventory.bell = s.bell -- 412
	storyRun.inventory.scrap = s.scrap -- 413
	storyRun.inventory.wedge = s.wedge -- 414
	storyRun.inventory.ammo = s.ammo -- 415
	storyRun.inventory.shield = s.shield -- 416
	storyRun.inventory.pass = s.pass -- 417
	storyRun.inventory.quickbelt = s.quickbelt -- 418
	local k = 0 -- 419
	do -- 419
		k = 0 -- 420
		while k < #s.taken do -- 420
			storyRun.taken[s.taken[k + 1]] = true -- 421
			k = k + 1 -- 420
		end -- 420
	end -- 420
	do -- 420
		k = 0 -- 423
		while k < #s.segments do -- 423
			storyRun.story.segments[s.segments[k + 1]] = true -- 424
			k = k + 1 -- 423
		end -- 423
	end -- 423
	if s.campaignRoute ~= nil then -- 423
		storyRun.route = s.campaignRoute -- 427
	end -- 427
	if s.joined ~= nil then -- 427
		storyRun.joined = s.joined -- 430
	end -- 430
	if s.c1Latch ~= nil then -- 430
		storyRun.c1Latch = s.c1Latch -- 433
	end -- 433
	if s.c2Latch ~= nil then -- 433
		storyRun.c2Latch = s.c2Latch -- 436
	end -- 436
	if s.props ~= nil then -- 436
		do -- 436
			k = 0 -- 439
			while k < #s.props do -- 439
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 440
				local pid = parts[1] -- 441
				if pid ~= nil and pid ~= "" then -- 441
					local ____storyRun_props_36 = storyRun.props -- 443
					local ____temp_32 -- 444
					if parts[2] == nil then -- 444
						____temp_32 = true -- 444
					else -- 444
						____temp_32 = parts[2] == "1" -- 444
					end -- 444
					local ____temp_34 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 445
					local ____temp_35 = parts[4] == "1" -- 446
					local ____temp_33 -- 447
					if parts[5] == "1" then -- 447
						____temp_33 = true -- 447
					else -- 447
						____temp_33 = nil -- 447
					end -- 447
					____storyRun_props_36[pid] = {broken = ____temp_32, hp = ____temp_34, wedge = ____temp_35, revealed = ____temp_33} -- 443
				end -- 443
				k = k + 1 -- 439
			end -- 439
		end -- 439
	end -- 439
	local stTalents = createStoryTalents(s.seed) -- 452
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 452
		stTalents.randomState = s.talentSeed -- 454
	end -- 454
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 454
		stTalents.attempt = s.escortAttempt -- 457
	end -- 457
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 457
		stTalents.variant = s.escortVariant -- 460
	end -- 460
	stTalents.deferred = s.talentDeferred == true -- 462
	stTalents.room = s.talentRoom or "" -- 463
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 463
		do -- 463
			k = 0 -- 465
			while k < #s.talentRanks do -- 465
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 466
				local ____temp_37 -- 467
				if parts[1] ~= nil then -- 467
					____temp_37 = normalizeLegacyTalent(parts[1]) -- 467
				else -- 467
					____temp_37 = nil -- 467
				end -- 467
				local norm = ____temp_37 -- 467
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 468
				if norm ~= nil and rk > 0 then -- 468
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 470
				end -- 470
				k = k + 1 -- 465
			end -- 465
		end -- 465
	else -- 465
		stTalents.ranks.vitality = s.talentVitality or 0 -- 475
		stTalents.ranks.focus = s.talentReload or 0 -- 476
		stTalents.ranks.guard = s.talentGuard or 0 -- 477
		stTalents.ranks.salvage = s.talentCraft or 0 -- 478
	end -- 478
	if s.talentOffers ~= nil then -- 478
		do -- 478
			k = 0 -- 481
			while k < #s.talentOffers do -- 481
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 482
				if norm ~= nil then -- 482
					local ____stTalents_offers_38 = stTalents.offers -- 482
					____stTalents_offers_38[#____stTalents_offers_38 + 1] = norm -- 484
				end -- 484
				k = k + 1 -- 481
			end -- 481
		end -- 481
	end -- 481
	storyRun.story.talents = stTalents -- 488
	current = idx -- 489
	clock:reset() -- 490
	if fe ~= nil then -- 490
		fe.screen = "play" -- 492
	end -- 492
	play = nil -- 494
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 495
	local cur = play -- 496
	if cur ~= nil then -- 496
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 496
			cur.cartAxle = s.cartAxle -- 499
			cur.cartDocked = s.cartDocked -- 500
		end -- 500
		if s.playerX ~= nil and s.playerX >= 0 then -- 500
			cur.player.x = math.max( -- 503
				cur.room.minX + 16, -- 503
				math.min(cur.room.maxX - 16, s.playerX) -- 503
			) -- 503
			cur.player.y = math.max(0, s.playerY or 0) -- 504
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 504
				cur.player.depth = math.max( -- 506
					cur.room.depth.min, -- 506
					math.min(cur.room.depth.max, s.playerDepth) -- 506
				) -- 506
			end -- 506
		end -- 506
		if cur.room.key == "gate" and s.gateTick ~= nil and s.gateTick > 0 then -- 506
			cur.gateTick = s.gateTick -- 510
		end -- 510
		if cur.room.key == "village" then -- 510
			if s.hasBottle == true then -- 510
				cur.hasBottle = true -- 513
			end -- 513
			if s.villagePassed == true then -- 513
				cur.passed = true -- 514
			end -- 514
		end -- 514
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 514
			cur.phase = "prologue-wake" -- 523
		end -- 523
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 523
			cur.carryOn = true -- 527
			storyRun.story.carry = true -- 528
		end -- 528
	end -- 528
	return play -- 531
end -- 531
function flushProfile() -- 829
	local cur = play -- 830
	if cur ~= nil and cur.archiveDirty then -- 830
		cur.archiveDirty = false -- 832
		markProfilePending(profile) -- 833
	end -- 833
	local ok = flushSaveProfile() -- 835
	if not ok and cur ~= nil then -- 835
		cur.archiveDirty = true -- 837
	end -- 837
	return ok -- 839
end -- 839
function officialStartIndex() -- 843
	local mp = profile.museumPhase -- 844
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 845
	return inMuseum and roomIndexByKey("museum") or 0 -- 846
end -- 846
function roomIndexByKey(key) -- 849
	local i = 0 -- 850
	do -- 850
		i = 0 -- 851
		while i < #ROOMS do -- 851
			if ROOMS[i + 1].key == key then -- 851
				return i -- 853
			end -- 853
			i = i + 1 -- 851
		end -- 851
	end -- 851
	return 0 -- 856
end -- 856
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride) -- 859
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 859
		targetRun.story.route = "child" -- 864
		targetRun.story.settled = true -- 865
		targetRun.story.countTick = 1440 -- 866
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 866
		targetRun.story.route = "soldier" -- 869
		targetRun.story.settled = true -- 870
		targetRun.joined = true -- 871
		targetRun.story.handDone = true -- 872
		targetRun.story.tied = true -- 873
		local ____targetRun_story_75 = targetRun.story -- 874
		targetRun.story.maxHpAtGate = 3 -- 874
		____targetRun_story_75.hpAtGate = 3 -- 874
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 874
			targetRun.story.carry = true -- 876
		end -- 876
		if roomKey == "escort4" or roomKey == "escort5" then -- 876
			targetRun.inventory.wood = 2 -- 879
			targetRun.inventory.bell = 1 -- 880
		end -- 880
		if roomKey == "escort3" then -- 880
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 883
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 884
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 885
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 886
		end -- 886
	end -- 886
end -- 859
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute) -- 891
	if source == nil then -- 891
		source = "debug" -- 891
	end -- 891
	if fresh == nil then -- 891
		fresh = false -- 891
	end -- 891
	current = idx -- 892
	clock:reset() -- 893
	if fe ~= nil then -- 893
		fe.screen = "play" -- 895
	end -- 895
	play = nil -- 897
	if fresh or source == "chapter" or storyRun == nil then -- 897
		storyRun = createRun( -- 900
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 900
			source, -- 900
			profile -- 900
		) -- 900
		if fresh or source == "official" then -- 900
			autosaveRetryAt = 0 -- 902
			autosaveCooldown = 0 -- 903
			runPlaySeconds = 0 -- 904
			autosaveTimer = 0 -- 905
			lastAutosaveSig = "" -- 906
		end -- 906
		if source == "chapter" then -- 906
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 909
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute) -- 910
		end -- 910
	else -- 910
		storyRun.source = source -- 913
	end -- 913
	ensurePlay() -- 915
	local firstPlay = play -- 917
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 917
		firstPlay.phase = "prologue-wake" -- 920
	end -- 920
	flushProfile() -- 922
end -- 922
function applySize() -- 925
	if root == nil then -- 925
		return -- 927
	end -- 927
	root.size = Size(viewW, viewH) -- 929
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 930
	stageVp = computeStageViewport(viewW, viewH) -- 931
	if input ~= nil then -- 931
		input:setStageViewport(stageVp) -- 933
	end -- 933
	if fe ~= nil then -- 933
		fe:setStagePlacement(stageVp) -- 936
	end -- 936
end -- 936
function syncFrameAdapters(frameDt) -- 940
	if input == nil then -- 940
		return -- 942
	end -- 942
	local target = input.target -- 944
	if not target.supportsTouch and not target.supportsGamepad then -- 944
		return -- 946
	end -- 946
	local p = play -- 948
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 949
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 950
		p, -- 952
		stageVp.stageW, -- 952
		stageVp.stageH, -- 952
		input:isTouchMode() -- 952
	) or ({}) -- 952
	local isFs = false -- 955
	if target:canToggleFullscreen() then -- 955
		do -- 955
			local function ____catch() -- 955
				isFs = false -- 960
			end -- 960
			local ____try = pcall(function() -- 960
				isFs = App.fullScreen -- 958
			end) -- 958
			if not ____try then -- 958
				____catch() -- 958
			end -- 958
		end -- 958
	end -- 958
	local ____input_94 = input -- 963
	local ____input_syncFrame_95 = input.syncFrame -- 963
	local ____stageVp_87 = stageVp -- 964
	local ____temp_88 = fe ~= nil and fe.screen or "title" -- 966
	local ____storyRun_89 = storyRun -- 968
	local ____isPlayMode_78 -- 969
	if isPlayMode then -- 969
		____isPlayMode_78 = fe and fe.cam -- 969
	else -- 969
		____isPlayMode_78 = nil -- 969
	end -- 969
	local ____input_90 = input -- 970
	local ____temp_79 -- 971
	if fe ~= nil then -- 971
		____temp_79 = fe.contract:isAssistHintsEnabled() -- 971
	else -- 971
		____temp_79 = true -- 971
	end -- 971
	local ____temp_80 -- 972
	if fe ~= nil then -- 972
		____temp_80 = fe.audio:isAllMuted() -- 972
	else -- 972
		____temp_80 = false -- 972
	end -- 972
	local ____isFs_91 = isFs -- 973
	local ____storyTalentBoxes_92 = storyTalentBoxes -- 974
	local ____temp_81 -- 975
	if p and fe then -- 975
		____temp_81 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 975
	else -- 975
		____temp_81 = nil -- 975
	end -- 975
	local ____temp_93 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 976
	local ____temp_86 = fe and fe.roguelikeUi:isLedgerOpen() -- 977
	if ____temp_86 == nil then -- 977
		____temp_86 = false -- 977
	end -- 977
	____input_syncFrame_95(____input_94, { -- 963
		viewport = ____stageVp_87, -- 964
		mode = 1, -- 965
		screen = ____temp_88, -- 966
		play = p, -- 967
		run = ____storyRun_89, -- 968
		cam = ____isPlayMode_78, -- 969
		input = ____input_90, -- 970
		assistHintsEnabled = ____temp_79, -- 971
		isMuted = ____temp_80, -- 972
		isFullscreen = ____isFs_91, -- 973
		storyTalentBoxes = ____storyTalentBoxes_92, -- 974
		escortDeathBoxes = ____temp_81, -- 975
		ledgerBox = ____temp_93, -- 976
		ledgerOpen = ____temp_86, -- 977
		dt = frameDt -- 978
	}) -- 978
end -- 978
function renderTouchOverlay() -- 982
	if input ~= nil then -- 982
		input:renderOverlay() -- 983
	end -- 983
end -- 983
function tick(frameDt) -- 986
	appClock = appClock + math.min( -- 987
		0.05, -- 987
		math.max(0, frameDt) -- 987
	) -- 987
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 988
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 989
	if w ~= viewW or h ~= viewH then -- 989
		viewW = w -- 991
		viewH = h -- 992
		applySize() -- 993
	end -- 993
	if input == nil then -- 993
		return -- 996
	end -- 996
	syncFrameAdapters(frameDt) -- 998
	input:update(frameDt) -- 999
	if input.userInteracted then -- 999
		onFirstUserGesture() -- 1002
	end -- 1002
	if pendingWinSizeSaveTimer > 0 then -- 1002
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1005
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1005
			do -- 1005
				pcall(function() -- 1005
					if not App.fullScreen then -- 1005
						local ws = App.winSize -- 1009
						if ws.width >= 640 and ws.height >= 360 then -- 1009
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1011
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1012
							saveControlSettings(input.settings) -- 1013
						end -- 1013
					end -- 1013
				end) -- 1013
			end -- 1013
		end -- 1013
	end -- 1013
	if input.muteTogglePressed and fe ~= nil then -- 1013
		input.muteTogglePressed = false -- 1022
		local muted = fe.audio:toggleAllMuted() -- 1023
		input.settings.muted = muted -- 1024
		saveControlSettings(input.settings) -- 1025
	end -- 1025
	if input.fullscreenTogglePressed then -- 1025
		input.fullscreenTogglePressed = false -- 1028
		toggleFullscreen() -- 1029
	end -- 1029
	syncPowerMode() -- 1031
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1031
		startupNoticeShown = true -- 1033
		local rel = getReleaseConfig() -- 1034
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1034
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1036
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1036
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1038
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1038
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1040
		end -- 1040
	end -- 1040
	if input.artifactTogglePressed then -- 1040
		input.artifactTogglePressed = false -- 1044
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1044
			play:toggleArtifactWeapon() -- 1047
		end -- 1047
	end -- 1047
	if input.bottleCanceled and play ~= nil then -- 1047
		input.bottleCanceled = false -- 1051
		play:cancelBottleAim(input) -- 1052
	end -- 1052
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1052
		if fe:canPickStoryTalent(play) then -- 1052
			play:chooseTalent(input.pickRoom - 1) -- 1059
		end -- 1059
	end -- 1059
	input.pickRoom = 0 -- 1062
	tickFrontend(frameDt) -- 1063
	renderTouchOverlay() -- 1064
end -- 1064
function registerPlay() -- 1068
	local reg = _G.package.loaded -- 1069
	reg["watch.play"] = play -- 1070
	reg["watch.room"] = ROOMS[current + 1].key -- 1071
end -- 1071
function ensurePlay(resume) -- 1075
	if storyRun == nil then -- 1075
		storyRun = createRun(20261124, "debug", profile) -- 1079
	end -- 1079
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1081
	registerPlay() -- 1082
	clock:reset() -- 1083
	if fe ~= nil then -- 1083
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1085
	end -- 1085
end -- 1085
function applyRoomTransition(p) -- 1090
	if p.wantRoom == "" then -- 1090
		return false -- 1092
	end -- 1092
	local key = p.wantRoom -- 1094
	p.wantRoom = "" -- 1095
	local idx = -1 -- 1096
	local j = 0 -- 1097
	do -- 1097
		j = 0 -- 1098
		while j < #ROOMS do -- 1098
			if ROOMS[j + 1].key == key then -- 1098
				idx = j -- 1100
			end -- 1100
			j = j + 1 -- 1098
		end -- 1098
	end -- 1098
	if idx < 0 then -- 1098
		return false -- 1104
	end -- 1104
	flushProfile() -- 1109
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart() then -- 1109
		p.restartStory = false -- 1111
		if fe ~= nil then -- 1111
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1113
			fe.screen = "epilogue" -- 1114
		end -- 1114
		if input ~= nil then -- 1114
			input:clearTransient(true) -- 1116
		end -- 1116
		return true -- 1117
	end -- 1117
	local leaving = p:drainEvents() -- 1119
	if p.restartStory then -- 1119
		local nextSource = storyRun and storyRun.source or "debug" -- 1121
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1122
		storyRun = createRun(nextSeed, nextSource, profile) -- 1123
	end -- 1123
	current = idx -- 1125
	ensurePlay() -- 1126
	local fresh = play -- 1127
	if fresh ~= nil then -- 1127
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1127
			fresh.phase = "prologue-wake" -- 1130
		end -- 1130
		fresh:adoptEvents(leaving) -- 1132
	end -- 1132
	if not p.restartStory then -- 1132
		saveCurrentSession() -- 1135
	end -- 1135
	clock:reset() -- 1137
	return true -- 1138
end -- 1138
function tickFrontend(frameDt) -- 1141
	if fe == nil or input == nil then -- 1141
		return -- 1143
	end -- 1143
	if fe.screen ~= "play" then -- 1143
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1148
		input:consumeEdges() -- 1149
		if act.type == "splashDone" then -- 1149
			fe.menus:resetInput() -- 1151
			fe.screen = "title" -- 1152
		elseif act.type == "continue" then -- 1152
			if continueOfficialStory() == nil then -- 1152
				fe:showToast("读取存档失败", 2.2) -- 1155
			end -- 1155
		elseif act.type == "start" or act.type == "replayStory" then -- 1155
			if clearSessionForRestart() then -- 1155
				enterPlayRoom( -- 1158
					officialStartIndex(), -- 1158
					"official", -- 1158
					true -- 1158
				) -- 1158
			end -- 1158
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1158
			enterPlayRoom( -- 1160
				act.roomIndex, -- 1160
				"chapter", -- 1160
				false, -- 1160
				nil, -- 1160
				act.route -- 1160
			) -- 1160
		elseif act.type == "openChapters" then -- 1160
			fe.menus:openChapters() -- 1162
			fe.screen = "chapters" -- 1163
		elseif act.type == "openControls" then -- 1163
			fe.menus:resetInput() -- 1165
			fe.screen = "controls" -- 1166
		elseif act.type == "openSaves" then -- 1166
			fe.menus:openSaves(false) -- 1168
			fe.screen = "saves" -- 1169
		elseif act.type == "openSettings" then -- 1169
			fe.menus:openSettings() -- 1171
			fe.screen = "settings" -- 1172
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1172
			if loadOfficialSlot(act.slot) ~= nil then -- 1172
				fe:showToast( -- 1175
					"已读取" .. slotDisplayName(act.slot), -- 1175
					2 -- 1175
				) -- 1175
			else -- 1175
				fe:showToast("读取存档失败", 2.2) -- 1177
			end -- 1177
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1177
			deleteSaveSlotById(act.slot) -- 1180
		elseif act.type == "openHistory" then -- 1180
			fe.menus:openHistory(true) -- 1182
			fe.screen = "history" -- 1183
		elseif act.type == "backEpilogue" then -- 1183
			fe.menus:resetInput() -- 1185
			fe.screen = "epilogue" -- 1186
		elseif act.type == "backTitle" then -- 1186
			fe.menus:resetInput() -- 1188
			fe.screen = "title" -- 1189
		elseif act.type == "backPause" then -- 1189
			fe.menus:resetInput() -- 1191
			fe.screen = "play" -- 1192
		elseif act.type == "quit" then -- 1192
			quitGame() -- 1194
		end -- 1194
		return -- 1196
	end -- 1196
	if play == nil then -- 1196
		ensurePlay() -- 1201
	end -- 1201
	if play == nil then -- 1201
		return -- 1204
	end -- 1204
	local p = play -- 1206
	p.aimX = input.mx -- 1208
	p.aimY = input.my -- 1209
	local zoneTap = input.touchZoneTap -- 1211
	if zoneTap ~= "ledger:toggle" then -- 1211
		input.touchZoneTap = "" -- 1212
	end -- 1212
	if not p.paused and p.escortFailed then -- 1212
		local deathAction = "" -- 1216
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1216
			deathAction = "retry" -- 1218
		elseif zoneTap == "escort:title" then -- 1218
			deathAction = "title" -- 1220
		else -- 1220
			if input.navLeft or input.navPrevTab then -- 1220
				fe.roguelikeUi.deathSelected = 0 -- 1223
			elseif input.navRight or input.navNextTab then -- 1223
				fe.roguelikeUi.deathSelected = 1 -- 1225
			end -- 1225
			if input.pause.pressed or input.navBack then -- 1225
				deathAction = "title" -- 1228
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1228
				deathAction = "retry" -- 1230
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1230
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1232
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1232
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1235
			end -- 1235
		end -- 1235
		if deathAction == "retry" then -- 1235
			input:consumeEdges() -- 1239
			p:confirmEscortRestart() -- 1240
			applyRoomTransition(p) -- 1241
			return -- 1242
		end -- 1242
		if deathAction == "title" then -- 1242
			input:consumeEdges() -- 1245
			fe.audio:stopRoomTransient() -- 1246
			fe.menus:resetInput() -- 1247
			fe.screen = "title" -- 1248
			input:clearTransient(true) -- 1249
			return -- 1250
		end -- 1250
		input.pause.pressed = false -- 1252
		input.retry.pressed = false -- 1253
		input.fire.pressed = false -- 1254
	end -- 1254
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1254
		clock:reset() -- 1258
		fe:renderPlay( -- 1259
			frameDt, -- 1259
			p, -- 1259
			input, -- 1259
			stageVp.stageW, -- 1259
			stageVp.stageH -- 1259
		) -- 1259
		input:consumeEdges() -- 1260
		return -- 1261
	end -- 1261
	local offers = p:getStoryTalentOffers() -- 1264
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1264
		if fe.hud.talentSelected >= #offers then -- 1264
			fe.hud.talentSelected = 0 -- 1267
		end -- 1267
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1267
			local idx = __TS__ParseInt( -- 1270
				string.sub(zoneTap, 8), -- 1270
				10 -- 1270
			) -- 1270
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1270
				fe.hud.talentSelected = idx -- 1272
				input.fire.pressed = false -- 1273
			end -- 1273
		else -- 1273
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1276
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1279
			if totalDelta ~= 0 then -- 1279
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1281
				input.talentDelta = 0 -- 1282
			end -- 1282
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1282
				p:chooseTalent(fe.hud.talentSelected) -- 1285
				input.talentConfirm = false -- 1286
				input.fire.pressed = false -- 1287
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1287
				input.fire.pressed = false -- 1290
			end -- 1290
		end -- 1290
	end -- 1290
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1290
		if input.navConfirm then -- 1290
			input.interact.pressed = true -- 1298
		end -- 1298
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1300
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1300
			flushProfile() -- 1302
			if p.run.source == "official" and hasSessionSave() then -- 1302
				clearSession() -- 1304
				fe.menus:refreshSaveSlots() -- 1305
			end -- 1305
			fe.audio:stopRoomTransient() -- 1307
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1308
			fe.screen = "epilogue" -- 1312
			input:clearTransient(true) -- 1313
			input:consumeEdges() -- 1314
			return -- 1315
		end -- 1315
	end -- 1315
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1315
		p:closeCraftBench() -- 1320
		input:consumeEdges() -- 1321
		return -- 1322
	end -- 1322
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1322
		input.pause.pressed = true -- 1325
		input.fire.pressed = false -- 1326
		input.fire.held = false -- 1327
		input.uiPressed = false -- 1328
	end -- 1328
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1328
		p.paused = true -- 1331
		p:cancelBottleAim(input) -- 1332
		saveCurrentSession() -- 1333
		fe.menus:openPause() -- 1334
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1335
		input:clearTransient(true) -- 1336
		input:consumeEdges() -- 1337
	end -- 1337
	if p.paused then -- 1337
		clock:reset() -- 1342
		local pauseAct = fe:renderPlay( -- 1343
			frameDt, -- 1343
			p, -- 1343
			input, -- 1343
			stageVp.stageW, -- 1343
			stageVp.stageH -- 1343
		) -- 1343
		input:consumeEdges() -- 1344
		if pauseAct.type == "resume" then -- 1344
			p.paused = false -- 1346
		elseif pauseAct.type == "retry" then -- 1346
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1346
				p:restartEscortRun() -- 1349
				applyRoomTransition(p) -- 1350
			else -- 1350
				ensurePlay({checkpoint = p.checkpoint}) -- 1352
			end -- 1352
		elseif pauseAct.type == "openChapters" then -- 1352
			fe.audio:stopRoomTransient() -- 1355
			fe.audio:setPaused(false) -- 1356
			fe.menus:openChapters(current) -- 1357
			fe.screen = "chapters" -- 1358
		elseif pauseAct.type == "toggleFullscreen" then -- 1358
			toggleFullscreen() -- 1360
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1360
			saveToManualSlot(pauseAct.slot) -- 1362
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1362
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1362
				fe:showToast( -- 1365
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1365
					2 -- 1365
				) -- 1365
			else -- 1365
				fe:showToast("读取存档失败", 2.2) -- 1367
			end -- 1367
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1367
			deleteSaveSlotById(pauseAct.slot) -- 1370
		elseif pauseAct.type == "quit" then -- 1370
			quitGame() -- 1372
		elseif pauseAct.type == "toTitle" then -- 1372
			saveCurrentSession() -- 1374
			fe.menus:resetInput() -- 1375
			fe.screen = "title" -- 1376
		end -- 1376
		return -- 1378
	end -- 1378
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1381
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1382
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1382
		input:consumeEdges() -- 1385
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1385
			p:restartEscortRun() -- 1388
			applyRoomTransition(p) -- 1389
		else -- 1389
			ensurePlay({checkpoint = p.checkpoint}) -- 1392
		end -- 1392
		return -- 1394
	end -- 1394
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1397
	if worldPromptClick == "tap" then -- 1397
		input.interact.pressed = true -- 1399
		input.interact.held = true -- 1400
		input.frameInteractPressed = true -- 1401
		input.fire.pressed = false -- 1402
		input.fire.held = false -- 1403
	elseif worldPromptClick == "hold" then -- 1403
		if input.uiPressed or input.fire.pressed then -- 1403
			input.interact.pressed = true -- 1406
			input.frameInteractPressed = true -- 1407
		end -- 1407
		input.interact.held = true -- 1409
		input.fire.pressed = false -- 1410
		input.fire.held = false -- 1411
	end -- 1411
	local steps = clock:advance(frameDt) -- 1414
	local i = 0 -- 1415
	do -- 1415
		i = 0 -- 1416
		while i < steps do -- 1416
			input:beginStep(i == 0) -- 1417
			p:update(STEP, input) -- 1418
			input:endStep() -- 1419
			if p.wantRoom ~= "" then -- 1419
				break -- 1421
			end -- 1421
			i = i + 1 -- 1416
		end -- 1416
	end -- 1416
	if applyRoomTransition(p) then -- 1416
		return -- 1427
	end -- 1427
	flushProfile() -- 1431
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1431
		runPlaySeconds = runPlaySeconds + math.min( -- 1433
			0.1, -- 1433
			math.max(0, frameDt) -- 1433
		) -- 1433
		autosaveTimer = autosaveTimer + math.min( -- 1434
			0.1, -- 1434
			math.max(0, frameDt) -- 1434
		) -- 1434
		if autosaveCooldown > 0 then -- 1434
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1436
		end -- 1436
	end -- 1436
	if p.run.finished and p.run.source == "official" and hasSessionSave() then -- 1436
		clearSession() -- 1440
		fe.menus:refreshSaveSlots() -- 1441
	elseif p.sessionDirty then -- 1441
		if appClock >= autosaveRetryAt then -- 1441
			saveCurrentSession() -- 1443
		end -- 1443
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1443
		local sig = sessionMilestoneSignature(p) -- 1445
		if lastAutosaveSig == "" then -- 1445
			lastAutosaveSig = sig -- 1447
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1447
			saveCurrentSession() -- 1449
		end -- 1449
	end -- 1449
	fe:renderPlay( -- 1452
		frameDt, -- 1452
		p, -- 1452
		input, -- 1452
		stageVp.stageW, -- 1452
		stageVp.stageH -- 1452
	) -- 1452
end -- 1452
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
		play:cancelBottleAim(input) -- 200
		saveCurrentSession() -- 201
		fe.menus:openPause() -- 202
		if input ~= nil then -- 202
			input:clearTransient(true) -- 203
		end -- 203
	end -- 203
end -- 152
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 212
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 214
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 214
		quitGame() -- 216
		return -- 217
	end -- 217
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 220
	if fe.screen == "splash" then -- 220
		fe.menus:resetSplash() -- 222
		fe.screen = "title" -- 223
		fe.menus:focusQuit("title") -- 224
		fe:showToast( -- 225
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 225
			2.6 -- 225
		) -- 225
		return -- 226
	end -- 226
	if fe.screen == "play" and play ~= nil then -- 226
		if fe.roguelikeUi:isLedgerOpen() then -- 226
			fe.roguelikeUi:closeLedger() -- 230
		end -- 230
		if not play.paused then -- 230
			if play.craftBench.active then -- 230
				play:closeCraftBench() -- 234
			end -- 234
			play.paused = true -- 236
			play:cancelBottleAim(input) -- 237
			local saved = saveCurrentSession() -- 238
			fe.menus:openPause() -- 239
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 240
			if input ~= nil then -- 240
				input:clearTransient(true) -- 241
			end -- 241
			syncPowerMode() -- 242
			fe:showToast( -- 243
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 243
				3 -- 243
			) -- 243
			return -- 244
		end -- 244
		fe.menus:focusQuit("play") -- 246
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 247
		fe:showToast( -- 248
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 248
			2.6 -- 248
		) -- 248
		return -- 249
	end -- 249
	if fe.screen == "title" then -- 249
		fe.menus:focusQuit("title") -- 252
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 253
		fe:showToast( -- 254
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 254
			2.6 -- 254
		) -- 254
		return -- 255
	end -- 255
	fe.screen = "title" -- 257
	fe.menus:focusQuit("title") -- 258
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 259
	fe:showToast( -- 260
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 260
		2.6 -- 260
	) -- 260
end -- 212
function ____exports.start(parent, _initialMode, startScreen) -- 534
	if _initialMode == nil then -- 534
		_initialMode = 1 -- 534
	end -- 534
	if startScreen == nil then -- 534
		startScreen = "title" -- 534
	end -- 534
	root = parent -- 535
	local loaded = loadSave() -- 539
	profile = loaded.state -- 540
	profileStatus = loaded.status -- 541
	profileDetail = loaded.detail -- 542
	fe = __TS__New(WatchFrontend, parent) -- 543
	fe.screen = startScreen -- 544
	if startScreen == "splash" then -- 544
		fe.menus:resetSplash() -- 546
	end -- 546
	fe.menus:refreshSaveSlots() -- 548
	fe:setVisible(true) -- 549
	input = __TS__New(Input) -- 551
	fe.audio:applyUserVolumes(input.settings) -- 552
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 553
	if input.settings.muted then -- 553
		fe.audio:setAllMuted(true) -- 555
	end -- 555
	fe.menus.onToggleFullscreen = function() -- 557
		toggleFullscreen() -- 558
	end -- 557
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 557
		do -- 557
			pcall(function() -- 557
				if input.settings.fullscreen then -- 557
					if not App.fullScreen then -- 557
						App.fullScreen = true -- 565
					end -- 565
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 565
					local curSize = App.winSize -- 568
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 568
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 571
					end -- 571
				end -- 571
			end) -- 571
		end -- 571
	end -- 571
	windowFocused = true -- 578
	lastAppliedIdle = nil -- 579
	startupNoticeShown = false -- 580
	syncPowerMode() -- 581
	input:attach( -- 582
		parent, -- 582
		{ -- 582
			onFirstUserGesture = function() -- 583
				onFirstUserGesture() -- 584
				if input ~= nil then -- 584
					input:markKeyboardActivity() -- 585
				end -- 585
			end, -- 583
			onToggleFullscreen = function() -- 587
				toggleFullscreen() -- 588
			end, -- 587
			onKeyDownEvent = function(____, key) -- 590
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 590
					if key == "1" or key == "2" or key == "3" then -- 590
						if input ~= nil then -- 590
							input:requestPickRoom(__TS__Number(key)) -- 593
						end -- 593
						return -- 594
					end -- 594
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 594
						play:toggleArtifactWeapon() -- 597
						return -- 598
					end -- 598
				end -- 598
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 601
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 601
					fe.menus:onKeyEvent(key) -- 603
				end -- 603
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 603
					if key == "E" then -- 603
						input.interact.pressed = true -- 607
					elseif key == "Space" then -- 607
						input.jump.pressed = true -- 609
					elseif key == "Escape" then -- 609
						input.pause.pressed = true -- 611
					end -- 611
				end -- 611
			end -- 590
		} -- 590
	) -- 590
	parent:gslot( -- 618
		"AppChange", -- 618
		function(settingName) -- 618
			if input == nil or not isDesktopNative() then -- 618
				return -- 620
			end -- 620
			if settingName == "FullScreen" then -- 620
				do -- 620
					pcall(function() -- 620
						input.settings.fullscreen = App.fullScreen -- 624
						saveControlSettings(input.settings) -- 625
					end) -- 625
				end -- 625
			elseif settingName == "Size" then -- 625
				pendingWinSizeSaveTimer = 0.45 -- 630
			end -- 630
		end -- 618
	) -- 618
	parent:gslot( -- 635
		"AppEvent", -- 635
		function(eventType, payload) -- 635
			if eventType == "BackButton" then -- 635
				handleBackButton() -- 637
				return -- 638
			end -- 638
			if eventType == "WindowClose" then -- 638
				handleWindowClose(type(payload) == "number" and payload or nil) -- 641
				return -- 642
			end -- 642
			if eventType == "Quit" or eventType == "Shutdown" then -- 642
				flushProfile() -- 645
				saveCurrentSession() -- 646
				if input ~= nil then -- 646
					input:clearTransient(false) -- 647
				end -- 647
				return -- 648
			end -- 648
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 648
				windowFocused = false -- 651
				flushProfile() -- 652
				saveCurrentSession() -- 653
				if input ~= nil then -- 653
					input:clearTransient(true) -- 654
				end -- 654
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 654
					play.paused = true -- 656
					play:cancelBottleAim(input) -- 657
					fe.menus:openPause() -- 658
				end -- 658
				if fe ~= nil then -- 658
					fe.audio:setPaused(true) -- 661
				end -- 661
				syncPowerMode() -- 663
				return -- 664
			end -- 664
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 664
				windowFocused = true -- 667
				if fe ~= nil then -- 667
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 669
					fe.audio:setPaused(paused) -- 670
				end -- 670
				syncPowerMode() -- 672
			end -- 672
		end -- 635
	) -- 635
	viewW = View.size.width -- 676
	viewH = View.size.height -- 677
	applySize() -- 678
	local reg = _G.package.loaded -- 681
	reg["watch.input"] = input -- 682
	reg["watch.touch"] = input:getTouchRouter() -- 683
	reg["watch.gamepad"] = input:getGamepadRouter() -- 684
	reg["watch.fe"] = { -- 685
		setScreen = function(sc) -- 686
			if fe == nil then -- 686
				return -- 688
			end -- 688
			clock:reset() -- 690
			fe.screen = sc -- 691
			if sc == "splash" then -- 691
				fe.menus:resetSplash() -- 693
			elseif sc == "chapters" then -- 693
				fe.menus:openChapters() -- 695
			elseif sc == "epilogue" then -- 695
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 697
			elseif sc == "history" then -- 697
				fe.menus:openHistory(false) -- 702
			else -- 702
				fe.menus:resetInput() -- 704
			end -- 704
			if sc == "play" then -- 704
				ensurePlay() -- 707
			end -- 707
		end, -- 686
		jumpRoom = function(keyOrIdx) -- 710
			local idx = -1 -- 711
			if type(keyOrIdx) == "number" then -- 711
				idx = keyOrIdx -- 713
			else -- 713
				local k = 0 -- 715
				do -- 715
					k = 0 -- 716
					while k < #ROOMS do -- 716
						if ROOMS[k + 1].key == keyOrIdx then -- 716
							idx = k -- 718
						end -- 718
						k = k + 1 -- 716
					end -- 716
				end -- 716
			end -- 716
			if idx >= 0 and idx < #ROOMS then -- 716
				enterPlayRoom(idx, "debug") -- 723
			end -- 723
		end, -- 710
		getPlay = function() return play end, -- 726
		getFrontend = function() return fe end, -- 727
		startStory = function(seed) -- 729
			enterPlayRoom( -- 730
				officialStartIndex(), -- 730
				"official", -- 730
				true, -- 730
				seed -- 730
			) -- 730
			return play -- 731
		end, -- 729
		previewChapter = function(idx, routeOrSeed, seed) -- 734
			enterPlayRoom( -- 735
				idx, -- 735
				"chapter", -- 735
				false, -- 735
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 735
				type(routeOrSeed) == "string" and routeOrSeed or nil -- 736
			) -- 736
			return play -- 737
		end, -- 734
		getStoryRun = function() return storyRun end, -- 739
		getProfilePending = function() return profilePending() end, -- 740
		flushProfileNow = function() return flushProfile() end, -- 741
		getProfile = function() return profile end, -- 743
		getProfileStatus = function() return profileStatus end, -- 744
		getProfileDetail = function() return profileDetail end, -- 745
		useTestSave = function(name) -- 746
			setSaveFile(name) -- 747
			setSessionFile(name == "" and "" or name .. ".session") -- 748
			clearProfilePending() -- 749
			local loaded = loadSave() -- 750
			profile = loaded.state -- 751
			profileStatus = loaded.status -- 752
			profileDetail = loaded.detail -- 753
			if fe ~= nil then -- 753
				fe.menus:refreshSaveSlots() -- 754
			end -- 754
		end, -- 746
		useTestSession = function(name) -- 756
			setSessionFile(name) -- 757
			if fe ~= nil then -- 757
				fe.menus:refreshSaveSlots() -- 758
			end -- 758
		end, -- 756
		getSessionFile = getSessionFile, -- 760
		hasSessionSave = hasSessionSave, -- 761
		saveSessionNow = function() return saveCurrentSession() end, -- 762
		clearSessionNow = function() -- 763
			local ok = clearSession() -- 764
			if fe ~= nil then -- 764
				fe.menus:refreshSaveSlots() -- 765
			end -- 765
			return ok -- 766
		end, -- 763
		continueStory = function() return continueOfficialStory() end, -- 768
		listSaveSlots = function() return listSaveSlots() end, -- 769
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 770
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 771
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 772
		canSaveSession = function() return canSaveSession() end, -- 773
		saveNow = function() return saveSave(profile) end, -- 774
		getSaveFile = getSaveFile, -- 775
		isRelease = function() return isReleaseBuild() end, -- 776
		getReleaseVersion = function() -- 777
			local ____opt_55 = getReleaseConfig() -- 777
			return ____opt_55 and ____opt_55.version or "dev" -- 777
		end, -- 777
		toggleFullscreen = function() return toggleFullscreen() end, -- 778
		quitGame = function() return quitGame() end, -- 779
		handleBackButton = function() return handleBackButton() end, -- 780
		getViewport = function() return stageVp end, -- 781
		getTargetId = function() return getActiveTarget().id end, -- 782
		getTouchController = function() return input and input:getTouchControls() end, -- 783
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 784
		getGamepad = function() return input and input:getGamepadRouter() end, -- 785
		setGamepadSim = function(state) -- 786
			if input ~= nil then -- 786
				input:setGamepadSim(state) -- 787
			end -- 787
		end, -- 786
		injectTouch = function(phase, id, x, y, fromMouse) -- 789
			if input ~= nil then -- 789
				input:injectTouch( -- 790
					phase, -- 790
					id, -- 790
					x, -- 790
					y, -- 790
					fromMouse -- 790
				) -- 790
			end -- 790
		end, -- 789
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 792
		setInputMode = function(m) -- 793
			if input ~= nil then -- 793
				input:setInputMode(m) -- 794
			end -- 794
		end, -- 793
		setModePref = function(pref) -- 796
			if input ~= nil then -- 796
				input:setModePref(pref) -- 797
			end -- 797
		end, -- 796
		applyViewportForTest = function(w, h) -- 799
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 799
				testViewportOverride = {w = w, h = h} -- 801
				viewW = w -- 802
				viewH = h -- 803
			else -- 803
				testViewportOverride = nil -- 805
				viewW = View.size.width -- 806
				viewH = View.size.height -- 807
			end -- 807
			applySize() -- 809
			return stageVp -- 810
		end, -- 799
		getToast = function() return fe and fe:getToastText() or "" end -- 812
	} -- 812
	if startScreen == "play" then -- 812
		ensurePlay() -- 816
	end -- 816
	parent:schedule(function(frameDt) -- 819
		tick(frameDt) -- 820
		return false -- 821
	end) -- 819
end -- 534
return ____exports -- 534