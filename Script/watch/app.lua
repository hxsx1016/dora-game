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
local TOWER_DESK = ____rooms.TOWER_DESK -- 3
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
			if cur.room.key == "tower" and cur.player.y < TOWER_DESK.h then -- 504
				local deskLeft = cur.ox + TOWER_DESK.x -- 507
				local half = cur.player.w / 2 -- 508
				if cur.player.x + half > deskLeft and cur.player.x - half < deskLeft + TOWER_DESK.w then -- 508
					cur.player.x = deskLeft - half -- 510
				end -- 510
			end -- 510
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 510
				cur.player.depth = math.max( -- 514
					cur.room.depth.min, -- 514
					math.min(cur.room.depth.max, s.playerDepth) -- 514
				) -- 514
			end -- 514
		end -- 514
		if cur.room.key == "gate" and s.gateTick ~= nil and s.gateTick > 0 then -- 514
			cur.gateTick = s.gateTick -- 518
		end -- 518
		if cur.room.key == "village" then -- 518
			if s.hasBottle == true then -- 518
				cur.hasBottle = true -- 521
			end -- 521
			if s.villagePassed == true then -- 521
				cur.passed = true -- 522
			end -- 522
		end -- 522
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 522
			cur.phase = "prologue-wake" -- 531
		end -- 531
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 531
			cur.carryOn = true -- 535
			storyRun.story.carry = true -- 536
		end -- 536
	end -- 536
	return play -- 539
end -- 539
function flushProfile() -- 837
	local cur = play -- 838
	if cur ~= nil and cur.archiveDirty then -- 838
		cur.archiveDirty = false -- 840
		markProfilePending(profile) -- 841
	end -- 841
	local ok = flushSaveProfile() -- 843
	if not ok and cur ~= nil then -- 843
		cur.archiveDirty = true -- 845
	end -- 845
	return ok -- 847
end -- 847
function officialStartIndex() -- 851
	local mp = profile.museumPhase -- 852
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 853
	return inMuseum and roomIndexByKey("museum") or 0 -- 854
end -- 854
function roomIndexByKey(key) -- 857
	local i = 0 -- 858
	do -- 858
		i = 0 -- 859
		while i < #ROOMS do -- 859
			if ROOMS[i + 1].key == key then -- 859
				return i -- 861
			end -- 861
			i = i + 1 -- 859
		end -- 859
	end -- 859
	return 0 -- 864
end -- 864
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride) -- 867
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 867
		targetRun.story.route = "child" -- 872
		targetRun.story.settled = true -- 873
		targetRun.story.countTick = 1440 -- 874
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 874
		targetRun.story.route = "soldier" -- 877
		targetRun.story.settled = true -- 878
		targetRun.joined = true -- 879
		targetRun.story.handDone = true -- 880
		targetRun.story.tied = true -- 881
		local ____targetRun_story_75 = targetRun.story -- 882
		targetRun.story.maxHpAtGate = 3 -- 882
		____targetRun_story_75.hpAtGate = 3 -- 882
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 882
			targetRun.story.carry = true -- 884
		end -- 884
		if roomKey == "escort4" or roomKey == "escort5" then -- 884
			targetRun.inventory.wood = 2 -- 887
			targetRun.inventory.bell = 1 -- 888
		end -- 888
		if roomKey == "escort3" then -- 888
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 891
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 892
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 893
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 894
		end -- 894
	end -- 894
end -- 867
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute) -- 899
	if source == nil then -- 899
		source = "debug" -- 899
	end -- 899
	if fresh == nil then -- 899
		fresh = false -- 899
	end -- 899
	current = idx -- 900
	clock:reset() -- 901
	if fe ~= nil then -- 901
		fe.screen = "play" -- 903
	end -- 903
	play = nil -- 905
	if fresh or source == "chapter" or storyRun == nil then -- 905
		storyRun = createRun( -- 908
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 908
			source, -- 908
			profile -- 908
		) -- 908
		if fresh or source == "official" then -- 908
			autosaveRetryAt = 0 -- 910
			autosaveCooldown = 0 -- 911
			runPlaySeconds = 0 -- 912
			autosaveTimer = 0 -- 913
			lastAutosaveSig = "" -- 914
		end -- 914
		if source == "chapter" then -- 914
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 917
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute) -- 918
		end -- 918
	else -- 918
		storyRun.source = source -- 921
	end -- 921
	ensurePlay() -- 923
	local firstPlay = play -- 925
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 925
		firstPlay.phase = "prologue-wake" -- 928
	end -- 928
	flushProfile() -- 930
end -- 930
function applySize() -- 933
	if root == nil then -- 933
		return -- 935
	end -- 935
	root.size = Size(viewW, viewH) -- 937
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 938
	stageVp = computeStageViewport(viewW, viewH) -- 939
	if input ~= nil then -- 939
		input:setStageViewport(stageVp) -- 941
	end -- 941
	if fe ~= nil then -- 941
		fe:setStagePlacement(stageVp) -- 944
	end -- 944
end -- 944
function syncFrameAdapters(frameDt) -- 948
	if input == nil then -- 948
		return -- 950
	end -- 950
	local target = input.target -- 952
	if not target.supportsTouch and not target.supportsGamepad then -- 952
		return -- 954
	end -- 954
	local p = play -- 956
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 957
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 958
		p, -- 960
		stageVp.stageW, -- 960
		stageVp.stageH, -- 960
		input:isTouchMode() -- 960
	) or ({}) -- 960
	local isFs = false -- 963
	if target:canToggleFullscreen() then -- 963
		do -- 963
			local function ____catch() -- 963
				isFs = false -- 968
			end -- 968
			local ____try = pcall(function() -- 968
				isFs = App.fullScreen -- 966
			end) -- 966
			if not ____try then -- 966
				____catch() -- 966
			end -- 966
		end -- 966
	end -- 966
	local ____input_94 = input -- 971
	local ____input_syncFrame_95 = input.syncFrame -- 971
	local ____stageVp_87 = stageVp -- 972
	local ____temp_88 = fe ~= nil and fe.screen or "title" -- 974
	local ____storyRun_89 = storyRun -- 976
	local ____isPlayMode_78 -- 977
	if isPlayMode then -- 977
		____isPlayMode_78 = fe and fe.cam -- 977
	else -- 977
		____isPlayMode_78 = nil -- 977
	end -- 977
	local ____input_90 = input -- 978
	local ____temp_79 -- 979
	if fe ~= nil then -- 979
		____temp_79 = fe.contract:isAssistHintsEnabled() -- 979
	else -- 979
		____temp_79 = true -- 979
	end -- 979
	local ____temp_80 -- 980
	if fe ~= nil then -- 980
		____temp_80 = fe.audio:isAllMuted() -- 980
	else -- 980
		____temp_80 = false -- 980
	end -- 980
	local ____isFs_91 = isFs -- 981
	local ____storyTalentBoxes_92 = storyTalentBoxes -- 982
	local ____temp_81 -- 983
	if p and fe then -- 983
		____temp_81 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 983
	else -- 983
		____temp_81 = nil -- 983
	end -- 983
	local ____temp_93 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 984
	local ____temp_86 = fe and fe.roguelikeUi:isLedgerOpen() -- 985
	if ____temp_86 == nil then -- 985
		____temp_86 = false -- 985
	end -- 985
	____input_syncFrame_95(____input_94, { -- 971
		viewport = ____stageVp_87, -- 972
		mode = 1, -- 973
		screen = ____temp_88, -- 974
		play = p, -- 975
		run = ____storyRun_89, -- 976
		cam = ____isPlayMode_78, -- 977
		input = ____input_90, -- 978
		assistHintsEnabled = ____temp_79, -- 979
		isMuted = ____temp_80, -- 980
		isFullscreen = ____isFs_91, -- 981
		storyTalentBoxes = ____storyTalentBoxes_92, -- 982
		escortDeathBoxes = ____temp_81, -- 983
		ledgerBox = ____temp_93, -- 984
		ledgerOpen = ____temp_86, -- 985
		dt = frameDt -- 986
	}) -- 986
end -- 986
function renderTouchOverlay() -- 990
	if input ~= nil then -- 990
		input:renderOverlay() -- 991
	end -- 991
end -- 991
function tick(frameDt) -- 994
	appClock = appClock + math.min( -- 995
		0.05, -- 995
		math.max(0, frameDt) -- 995
	) -- 995
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 996
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 997
	if w ~= viewW or h ~= viewH then -- 997
		viewW = w -- 999
		viewH = h -- 1000
		applySize() -- 1001
	end -- 1001
	if input == nil then -- 1001
		return -- 1004
	end -- 1004
	syncFrameAdapters(frameDt) -- 1006
	input:update(frameDt) -- 1007
	if input.userInteracted then -- 1007
		onFirstUserGesture() -- 1010
	end -- 1010
	if pendingWinSizeSaveTimer > 0 then -- 1010
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1013
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1013
			do -- 1013
				pcall(function() -- 1013
					if not App.fullScreen then -- 1013
						local ws = App.winSize -- 1017
						if ws.width >= 640 and ws.height >= 360 then -- 1017
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1019
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1020
							saveControlSettings(input.settings) -- 1021
						end -- 1021
					end -- 1021
				end) -- 1021
			end -- 1021
		end -- 1021
	end -- 1021
	if input.muteTogglePressed and fe ~= nil then -- 1021
		input.muteTogglePressed = false -- 1030
		local muted = fe.audio:toggleAllMuted() -- 1031
		input.settings.muted = muted -- 1032
		saveControlSettings(input.settings) -- 1033
	end -- 1033
	if input.fullscreenTogglePressed then -- 1033
		input.fullscreenTogglePressed = false -- 1036
		toggleFullscreen() -- 1037
	end -- 1037
	syncPowerMode() -- 1039
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1039
		startupNoticeShown = true -- 1041
		local rel = getReleaseConfig() -- 1042
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1042
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1044
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1044
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1046
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1046
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1048
		end -- 1048
	end -- 1048
	if input.artifactTogglePressed then -- 1048
		input.artifactTogglePressed = false -- 1052
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1052
			play:toggleArtifactWeapon() -- 1055
		end -- 1055
	end -- 1055
	if input.bottleCanceled and play ~= nil then -- 1055
		input.bottleCanceled = false -- 1059
		play:cancelBottleAim(input) -- 1060
	end -- 1060
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1060
		if fe:canPickStoryTalent(play) then -- 1060
			play:chooseTalent(input.pickRoom - 1) -- 1067
		end -- 1067
	end -- 1067
	input.pickRoom = 0 -- 1070
	tickFrontend(frameDt) -- 1071
	renderTouchOverlay() -- 1072
end -- 1072
function registerPlay() -- 1076
	local reg = _G.package.loaded -- 1077
	reg["watch.play"] = play -- 1078
	reg["watch.room"] = ROOMS[current + 1].key -- 1079
end -- 1079
function ensurePlay(resume) -- 1083
	if storyRun == nil then -- 1083
		storyRun = createRun(20261124, "debug", profile) -- 1087
	end -- 1087
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1089
	registerPlay() -- 1090
	clock:reset() -- 1091
	if fe ~= nil then -- 1091
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1093
	end -- 1093
end -- 1093
function applyRoomTransition(p) -- 1098
	if p.wantRoom == "" then -- 1098
		return false -- 1100
	end -- 1100
	local key = p.wantRoom -- 1102
	p.wantRoom = "" -- 1103
	local idx = -1 -- 1104
	local j = 0 -- 1105
	do -- 1105
		j = 0 -- 1106
		while j < #ROOMS do -- 1106
			if ROOMS[j + 1].key == key then -- 1106
				idx = j -- 1108
			end -- 1108
			j = j + 1 -- 1106
		end -- 1106
	end -- 1106
	if idx < 0 then -- 1106
		return false -- 1112
	end -- 1112
	flushProfile() -- 1117
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart() then -- 1117
		p.restartStory = false -- 1119
		if fe ~= nil then -- 1119
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1121
			fe.screen = "epilogue" -- 1122
		end -- 1122
		if input ~= nil then -- 1122
			input:clearTransient(true) -- 1124
		end -- 1124
		return true -- 1125
	end -- 1125
	local leaving = p:drainEvents() -- 1127
	if p.restartStory then -- 1127
		local nextSource = storyRun and storyRun.source or "debug" -- 1129
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1130
		storyRun = createRun(nextSeed, nextSource, profile) -- 1131
	end -- 1131
	current = idx -- 1133
	ensurePlay() -- 1134
	local fresh = play -- 1135
	if fresh ~= nil then -- 1135
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1135
			fresh.phase = "prologue-wake" -- 1138
		end -- 1138
		fresh:adoptEvents(leaving) -- 1140
	end -- 1140
	if not p.restartStory then -- 1140
		saveCurrentSession() -- 1143
	end -- 1143
	clock:reset() -- 1145
	return true -- 1146
end -- 1146
function tickFrontend(frameDt) -- 1149
	if fe == nil or input == nil then -- 1149
		return -- 1151
	end -- 1151
	if fe.screen ~= "play" then -- 1151
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1156
		input:consumeEdges() -- 1157
		if act.type == "splashDone" then -- 1157
			fe.menus:resetInput() -- 1159
			fe.screen = "title" -- 1160
		elseif act.type == "continue" then -- 1160
			if continueOfficialStory() == nil then -- 1160
				fe:showToast("读取存档失败", 2.2) -- 1163
			end -- 1163
		elseif act.type == "start" or act.type == "replayStory" then -- 1163
			if clearSessionForRestart() then -- 1163
				enterPlayRoom( -- 1166
					officialStartIndex(), -- 1166
					"official", -- 1166
					true -- 1166
				) -- 1166
			end -- 1166
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1166
			enterPlayRoom( -- 1168
				act.roomIndex, -- 1168
				"chapter", -- 1168
				false, -- 1168
				nil, -- 1168
				act.route -- 1168
			) -- 1168
		elseif act.type == "openChapters" then -- 1168
			fe.menus:openChapters() -- 1170
			fe.screen = "chapters" -- 1171
		elseif act.type == "openControls" then -- 1171
			fe.menus:resetInput() -- 1173
			fe.screen = "controls" -- 1174
		elseif act.type == "openSaves" then -- 1174
			fe.menus:openSaves(false) -- 1176
			fe.screen = "saves" -- 1177
		elseif act.type == "openSettings" then -- 1177
			fe.menus:openSettings() -- 1179
			fe.screen = "settings" -- 1180
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1180
			if loadOfficialSlot(act.slot) ~= nil then -- 1180
				fe:showToast( -- 1183
					"已读取" .. slotDisplayName(act.slot), -- 1183
					2 -- 1183
				) -- 1183
			else -- 1183
				fe:showToast("读取存档失败", 2.2) -- 1185
			end -- 1185
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1185
			deleteSaveSlotById(act.slot) -- 1188
		elseif act.type == "openHistory" then -- 1188
			fe.menus:openHistory(true) -- 1190
			fe.screen = "history" -- 1191
		elseif act.type == "backEpilogue" then -- 1191
			fe.menus:resetInput() -- 1193
			fe.screen = "epilogue" -- 1194
		elseif act.type == "backTitle" then -- 1194
			fe.menus:resetInput() -- 1196
			fe.screen = "title" -- 1197
		elseif act.type == "backPause" then -- 1197
			fe.menus:resetInput() -- 1199
			fe.screen = "play" -- 1200
		elseif act.type == "quit" then -- 1200
			quitGame() -- 1202
		end -- 1202
		return -- 1204
	end -- 1204
	if play == nil then -- 1204
		ensurePlay() -- 1209
	end -- 1209
	if play == nil then -- 1209
		return -- 1212
	end -- 1212
	local p = play -- 1214
	p.aimX = input.mx -- 1216
	p.aimY = input.my -- 1217
	local zoneTap = input.touchZoneTap -- 1219
	if zoneTap ~= "ledger:toggle" then -- 1219
		input.touchZoneTap = "" -- 1220
	end -- 1220
	if not p.paused and p.escortFailed then -- 1220
		local deathAction = "" -- 1224
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1224
			deathAction = "retry" -- 1226
		elseif zoneTap == "escort:title" then -- 1226
			deathAction = "title" -- 1228
		else -- 1228
			if input.navLeft or input.navPrevTab then -- 1228
				fe.roguelikeUi.deathSelected = 0 -- 1231
			elseif input.navRight or input.navNextTab then -- 1231
				fe.roguelikeUi.deathSelected = 1 -- 1233
			end -- 1233
			if input.pause.pressed or input.navBack then -- 1233
				deathAction = "title" -- 1236
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1236
				deathAction = "retry" -- 1238
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1238
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1240
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1240
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1243
			end -- 1243
		end -- 1243
		if deathAction == "retry" then -- 1243
			input:consumeEdges() -- 1247
			p:confirmEscortRestart() -- 1248
			applyRoomTransition(p) -- 1249
			return -- 1250
		end -- 1250
		if deathAction == "title" then -- 1250
			input:consumeEdges() -- 1253
			fe.audio:stopRoomTransient() -- 1254
			fe.menus:resetInput() -- 1255
			fe.screen = "title" -- 1256
			input:clearTransient(true) -- 1257
			return -- 1258
		end -- 1258
		input.pause.pressed = false -- 1260
		input.retry.pressed = false -- 1261
		input.fire.pressed = false -- 1262
	end -- 1262
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1262
		clock:reset() -- 1266
		fe:renderPlay( -- 1267
			frameDt, -- 1267
			p, -- 1267
			input, -- 1267
			stageVp.stageW, -- 1267
			stageVp.stageH -- 1267
		) -- 1267
		input:consumeEdges() -- 1268
		return -- 1269
	end -- 1269
	local offers = p:getStoryTalentOffers() -- 1272
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1272
		if fe.hud.talentSelected >= #offers then -- 1272
			fe.hud.talentSelected = 0 -- 1275
		end -- 1275
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1275
			local idx = __TS__ParseInt( -- 1278
				string.sub(zoneTap, 8), -- 1278
				10 -- 1278
			) -- 1278
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1278
				fe.hud.talentSelected = idx -- 1280
				input.fire.pressed = false -- 1281
			end -- 1281
		else -- 1281
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1284
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1287
			if totalDelta ~= 0 then -- 1287
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1289
				input.talentDelta = 0 -- 1290
			end -- 1290
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1290
				p:chooseTalent(fe.hud.talentSelected) -- 1293
				input.talentConfirm = false -- 1294
				input.fire.pressed = false -- 1295
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1295
				input.fire.pressed = false -- 1298
			end -- 1298
		end -- 1298
	end -- 1298
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1298
		if input.navConfirm then -- 1298
			input.interact.pressed = true -- 1306
		end -- 1306
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1308
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1308
			flushProfile() -- 1310
			if p.run.source == "official" and hasSessionSave() then -- 1310
				clearSession() -- 1312
				fe.menus:refreshSaveSlots() -- 1313
			end -- 1313
			fe.audio:stopRoomTransient() -- 1315
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1316
			fe.screen = "epilogue" -- 1320
			input:clearTransient(true) -- 1321
			input:consumeEdges() -- 1322
			return -- 1323
		end -- 1323
	end -- 1323
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1323
		p:closeCraftBench() -- 1328
		input:consumeEdges() -- 1329
		return -- 1330
	end -- 1330
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1330
		input.pause.pressed = true -- 1333
		input.fire.pressed = false -- 1334
		input.fire.held = false -- 1335
		input.uiPressed = false -- 1336
	end -- 1336
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1336
		p.paused = true -- 1339
		p:cancelBottleAim(input) -- 1340
		saveCurrentSession() -- 1341
		fe.menus:openPause() -- 1342
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1343
		input:clearTransient(true) -- 1344
		input:consumeEdges() -- 1345
	end -- 1345
	if p.paused then -- 1345
		clock:reset() -- 1350
		local pauseAct = fe:renderPlay( -- 1351
			frameDt, -- 1351
			p, -- 1351
			input, -- 1351
			stageVp.stageW, -- 1351
			stageVp.stageH -- 1351
		) -- 1351
		input:consumeEdges() -- 1352
		if pauseAct.type == "resume" then -- 1352
			p.paused = false -- 1354
		elseif pauseAct.type == "retry" then -- 1354
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1354
				p:restartEscortRun() -- 1357
				applyRoomTransition(p) -- 1358
			else -- 1358
				ensurePlay({checkpoint = p.checkpoint}) -- 1360
			end -- 1360
		elseif pauseAct.type == "openChapters" then -- 1360
			fe.audio:stopRoomTransient() -- 1363
			fe.audio:setPaused(false) -- 1364
			fe.menus:openChapters(current) -- 1365
			fe.screen = "chapters" -- 1366
		elseif pauseAct.type == "toggleFullscreen" then -- 1366
			toggleFullscreen() -- 1368
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1368
			saveToManualSlot(pauseAct.slot) -- 1370
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1370
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1370
				fe:showToast( -- 1373
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1373
					2 -- 1373
				) -- 1373
			else -- 1373
				fe:showToast("读取存档失败", 2.2) -- 1375
			end -- 1375
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1375
			deleteSaveSlotById(pauseAct.slot) -- 1378
		elseif pauseAct.type == "quit" then -- 1378
			quitGame() -- 1380
		elseif pauseAct.type == "toTitle" then -- 1380
			saveCurrentSession() -- 1382
			fe.menus:resetInput() -- 1383
			fe.screen = "title" -- 1384
		end -- 1384
		return -- 1386
	end -- 1386
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1389
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1390
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1390
		input:consumeEdges() -- 1393
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1393
			p:restartEscortRun() -- 1396
			applyRoomTransition(p) -- 1397
		else -- 1397
			ensurePlay({checkpoint = p.checkpoint}) -- 1400
		end -- 1400
		return -- 1402
	end -- 1402
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1405
	if worldPromptClick == "tap" then -- 1405
		input.interact.pressed = true -- 1407
		input.interact.held = true -- 1408
		input.frameInteractPressed = true -- 1409
		input.fire.pressed = false -- 1410
		input.fire.held = false -- 1411
	elseif worldPromptClick == "hold" then -- 1411
		if input.uiPressed or input.fire.pressed then -- 1411
			input.interact.pressed = true -- 1414
			input.frameInteractPressed = true -- 1415
		end -- 1415
		input.interact.held = true -- 1417
		input.fire.pressed = false -- 1418
		input.fire.held = false -- 1419
	end -- 1419
	local steps = clock:advance(frameDt) -- 1422
	local i = 0 -- 1423
	do -- 1423
		i = 0 -- 1424
		while i < steps do -- 1424
			input:beginStep(i == 0) -- 1425
			p:update(STEP, input) -- 1426
			input:endStep() -- 1427
			if p.wantRoom ~= "" then -- 1427
				break -- 1429
			end -- 1429
			i = i + 1 -- 1424
		end -- 1424
	end -- 1424
	if applyRoomTransition(p) then -- 1424
		return -- 1435
	end -- 1435
	flushProfile() -- 1439
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1439
		runPlaySeconds = runPlaySeconds + math.min( -- 1441
			0.1, -- 1441
			math.max(0, frameDt) -- 1441
		) -- 1441
		autosaveTimer = autosaveTimer + math.min( -- 1442
			0.1, -- 1442
			math.max(0, frameDt) -- 1442
		) -- 1442
		if autosaveCooldown > 0 then -- 1442
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1444
		end -- 1444
	end -- 1444
	if p.run.finished and p.run.source == "official" and hasSessionSave() then -- 1444
		clearSession() -- 1448
		fe.menus:refreshSaveSlots() -- 1449
	elseif p.sessionDirty then -- 1449
		if appClock >= autosaveRetryAt then -- 1449
			saveCurrentSession() -- 1451
		end -- 1451
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1451
		local sig = sessionMilestoneSignature(p) -- 1453
		if lastAutosaveSig == "" then -- 1453
			lastAutosaveSig = sig -- 1455
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1455
			saveCurrentSession() -- 1457
		end -- 1457
	end -- 1457
	fe:renderPlay( -- 1460
		frameDt, -- 1460
		p, -- 1460
		input, -- 1460
		stageVp.stageW, -- 1460
		stageVp.stageH -- 1460
	) -- 1460
end -- 1460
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
function ____exports.start(parent, _initialMode, startScreen) -- 542
	if _initialMode == nil then -- 542
		_initialMode = 1 -- 542
	end -- 542
	if startScreen == nil then -- 542
		startScreen = "title" -- 542
	end -- 542
	root = parent -- 543
	local loaded = loadSave() -- 547
	profile = loaded.state -- 548
	profileStatus = loaded.status -- 549
	profileDetail = loaded.detail -- 550
	fe = __TS__New(WatchFrontend, parent) -- 551
	fe.screen = startScreen -- 552
	if startScreen == "splash" then -- 552
		fe.menus:resetSplash() -- 554
	end -- 554
	fe.menus:refreshSaveSlots() -- 556
	fe:setVisible(true) -- 557
	input = __TS__New(Input) -- 559
	fe.audio:applyUserVolumes(input.settings) -- 560
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 561
	if input.settings.muted then -- 561
		fe.audio:setAllMuted(true) -- 563
	end -- 563
	fe.menus.onToggleFullscreen = function() -- 565
		toggleFullscreen() -- 566
	end -- 565
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 565
		do -- 565
			pcall(function() -- 565
				if input.settings.fullscreen then -- 565
					if not App.fullScreen then -- 565
						App.fullScreen = true -- 573
					end -- 573
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 573
					local curSize = App.winSize -- 576
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 576
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 579
					end -- 579
				end -- 579
			end) -- 579
		end -- 579
	end -- 579
	windowFocused = true -- 586
	lastAppliedIdle = nil -- 587
	startupNoticeShown = false -- 588
	syncPowerMode() -- 589
	input:attach( -- 590
		parent, -- 590
		{ -- 590
			onFirstUserGesture = function() -- 591
				onFirstUserGesture() -- 592
				if input ~= nil then -- 592
					input:markKeyboardActivity() -- 593
				end -- 593
			end, -- 591
			onToggleFullscreen = function() -- 595
				toggleFullscreen() -- 596
			end, -- 595
			onKeyDownEvent = function(____, key) -- 598
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 598
					if key == "1" or key == "2" or key == "3" then -- 598
						if input ~= nil then -- 598
							input:requestPickRoom(__TS__Number(key)) -- 601
						end -- 601
						return -- 602
					end -- 602
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 602
						play:toggleArtifactWeapon() -- 605
						return -- 606
					end -- 606
				end -- 606
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 609
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 609
					fe.menus:onKeyEvent(key) -- 611
				end -- 611
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 611
					if key == "E" then -- 611
						input.interact.pressed = true -- 615
					elseif key == "Space" then -- 615
						input.jump.pressed = true -- 617
					elseif key == "Escape" then -- 617
						input.pause.pressed = true -- 619
					end -- 619
				end -- 619
			end -- 598
		} -- 598
	) -- 598
	parent:gslot( -- 626
		"AppChange", -- 626
		function(settingName) -- 626
			if input == nil or not isDesktopNative() then -- 626
				return -- 628
			end -- 628
			if settingName == "FullScreen" then -- 628
				do -- 628
					pcall(function() -- 628
						input.settings.fullscreen = App.fullScreen -- 632
						saveControlSettings(input.settings) -- 633
					end) -- 633
				end -- 633
			elseif settingName == "Size" then -- 633
				pendingWinSizeSaveTimer = 0.45 -- 638
			end -- 638
		end -- 626
	) -- 626
	parent:gslot( -- 643
		"AppEvent", -- 643
		function(eventType, payload) -- 643
			if eventType == "BackButton" then -- 643
				handleBackButton() -- 645
				return -- 646
			end -- 646
			if eventType == "WindowClose" then -- 646
				handleWindowClose(type(payload) == "number" and payload or nil) -- 649
				return -- 650
			end -- 650
			if eventType == "Quit" or eventType == "Shutdown" then -- 650
				flushProfile() -- 653
				saveCurrentSession() -- 654
				if input ~= nil then -- 654
					input:clearTransient(false) -- 655
				end -- 655
				return -- 656
			end -- 656
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 656
				windowFocused = false -- 659
				flushProfile() -- 660
				saveCurrentSession() -- 661
				if input ~= nil then -- 661
					input:clearTransient(true) -- 662
				end -- 662
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 662
					play.paused = true -- 664
					play:cancelBottleAim(input) -- 665
					fe.menus:openPause() -- 666
				end -- 666
				if fe ~= nil then -- 666
					fe.audio:setPaused(true) -- 669
				end -- 669
				syncPowerMode() -- 671
				return -- 672
			end -- 672
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 672
				windowFocused = true -- 675
				if fe ~= nil then -- 675
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 677
					fe.audio:setPaused(paused) -- 678
				end -- 678
				syncPowerMode() -- 680
			end -- 680
		end -- 643
	) -- 643
	viewW = View.size.width -- 684
	viewH = View.size.height -- 685
	applySize() -- 686
	local reg = _G.package.loaded -- 689
	reg["watch.input"] = input -- 690
	reg["watch.touch"] = input:getTouchRouter() -- 691
	reg["watch.gamepad"] = input:getGamepadRouter() -- 692
	reg["watch.fe"] = { -- 693
		setScreen = function(sc) -- 694
			if fe == nil then -- 694
				return -- 696
			end -- 696
			clock:reset() -- 698
			fe.screen = sc -- 699
			if sc == "splash" then -- 699
				fe.menus:resetSplash() -- 701
			elseif sc == "chapters" then -- 701
				fe.menus:openChapters() -- 703
			elseif sc == "epilogue" then -- 703
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 705
			elseif sc == "history" then -- 705
				fe.menus:openHistory(false) -- 710
			else -- 710
				fe.menus:resetInput() -- 712
			end -- 712
			if sc == "play" then -- 712
				ensurePlay() -- 715
			end -- 715
		end, -- 694
		jumpRoom = function(keyOrIdx) -- 718
			local idx = -1 -- 719
			if type(keyOrIdx) == "number" then -- 719
				idx = keyOrIdx -- 721
			else -- 721
				local k = 0 -- 723
				do -- 723
					k = 0 -- 724
					while k < #ROOMS do -- 724
						if ROOMS[k + 1].key == keyOrIdx then -- 724
							idx = k -- 726
						end -- 726
						k = k + 1 -- 724
					end -- 724
				end -- 724
			end -- 724
			if idx >= 0 and idx < #ROOMS then -- 724
				enterPlayRoom(idx, "debug") -- 731
			end -- 731
		end, -- 718
		getPlay = function() return play end, -- 734
		getFrontend = function() return fe end, -- 735
		startStory = function(seed) -- 737
			enterPlayRoom( -- 738
				officialStartIndex(), -- 738
				"official", -- 738
				true, -- 738
				seed -- 738
			) -- 738
			return play -- 739
		end, -- 737
		previewChapter = function(idx, routeOrSeed, seed) -- 742
			enterPlayRoom( -- 743
				idx, -- 743
				"chapter", -- 743
				false, -- 743
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 743
				type(routeOrSeed) == "string" and routeOrSeed or nil -- 744
			) -- 744
			return play -- 745
		end, -- 742
		getStoryRun = function() return storyRun end, -- 747
		getProfilePending = function() return profilePending() end, -- 748
		flushProfileNow = function() return flushProfile() end, -- 749
		getProfile = function() return profile end, -- 751
		getProfileStatus = function() return profileStatus end, -- 752
		getProfileDetail = function() return profileDetail end, -- 753
		useTestSave = function(name) -- 754
			setSaveFile(name) -- 755
			setSessionFile(name == "" and "" or name .. ".session") -- 756
			clearProfilePending() -- 757
			local loaded = loadSave() -- 758
			profile = loaded.state -- 759
			profileStatus = loaded.status -- 760
			profileDetail = loaded.detail -- 761
			if fe ~= nil then -- 761
				fe.menus:refreshSaveSlots() -- 762
			end -- 762
		end, -- 754
		useTestSession = function(name) -- 764
			setSessionFile(name) -- 765
			if fe ~= nil then -- 765
				fe.menus:refreshSaveSlots() -- 766
			end -- 766
		end, -- 764
		getSessionFile = getSessionFile, -- 768
		hasSessionSave = hasSessionSave, -- 769
		saveSessionNow = function() return saveCurrentSession() end, -- 770
		clearSessionNow = function() -- 771
			local ok = clearSession() -- 772
			if fe ~= nil then -- 772
				fe.menus:refreshSaveSlots() -- 773
			end -- 773
			return ok -- 774
		end, -- 771
		continueStory = function() return continueOfficialStory() end, -- 776
		listSaveSlots = function() return listSaveSlots() end, -- 777
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 778
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 779
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 780
		canSaveSession = function() return canSaveSession() end, -- 781
		saveNow = function() return saveSave(profile) end, -- 782
		getSaveFile = getSaveFile, -- 783
		isRelease = function() return isReleaseBuild() end, -- 784
		getReleaseVersion = function() -- 785
			local ____opt_55 = getReleaseConfig() -- 785
			return ____opt_55 and ____opt_55.version or "dev" -- 785
		end, -- 785
		toggleFullscreen = function() return toggleFullscreen() end, -- 786
		quitGame = function() return quitGame() end, -- 787
		handleBackButton = function() return handleBackButton() end, -- 788
		getViewport = function() return stageVp end, -- 789
		getTargetId = function() return getActiveTarget().id end, -- 790
		getTouchController = function() return input and input:getTouchControls() end, -- 791
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 792
		getGamepad = function() return input and input:getGamepadRouter() end, -- 793
		setGamepadSim = function(state) -- 794
			if input ~= nil then -- 794
				input:setGamepadSim(state) -- 795
			end -- 795
		end, -- 794
		injectTouch = function(phase, id, x, y, fromMouse) -- 797
			if input ~= nil then -- 797
				input:injectTouch( -- 798
					phase, -- 798
					id, -- 798
					x, -- 798
					y, -- 798
					fromMouse -- 798
				) -- 798
			end -- 798
		end, -- 797
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 800
		setInputMode = function(m) -- 801
			if input ~= nil then -- 801
				input:setInputMode(m) -- 802
			end -- 802
		end, -- 801
		setModePref = function(pref) -- 804
			if input ~= nil then -- 804
				input:setModePref(pref) -- 805
			end -- 805
		end, -- 804
		applyViewportForTest = function(w, h) -- 807
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 807
				testViewportOverride = {w = w, h = h} -- 809
				viewW = w -- 810
				viewH = h -- 811
			else -- 811
				testViewportOverride = nil -- 813
				viewW = View.size.width -- 814
				viewH = View.size.height -- 815
			end -- 815
			applySize() -- 817
			return stageVp -- 818
		end, -- 807
		getToast = function() return fe and fe:getToastText() or "" end -- 820
	} -- 820
	if startScreen == "play" then -- 820
		ensurePlay() -- 824
	end -- 824
	parent:schedule(function(frameDt) -- 827
		tick(frameDt) -- 828
		return false -- 829
	end) -- 827
end -- 542
return ____exports -- 542