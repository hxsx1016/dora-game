-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, roomIndexByKey, enterPlayRoom, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown -- 1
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
function canSaveSession() -- 267
	if (fe and fe.screen) ~= "play" or play == nil or storyRun == nil then -- 267
		return false -- 269
	end -- 269
	if storyRun.source ~= "official" or play.run.finished then -- 269
		return false -- 272
	end -- 272
	if play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 272
		return false -- 275
	end -- 275
	return true -- 277
end -- 277
function clearSessionForRestart(profileSaved) -- 281
	if profileSaved == nil then -- 281
		profileSaved = flushProfile() -- 281
	end -- 281
	if not profileSaved then -- 281
		if fe ~= nil then -- 281
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 283
		end -- 283
		return false -- 284
	end -- 284
	if not clearSession() then -- 284
		if fe ~= nil then -- 284
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 287
		end -- 287
		return false -- 288
	end -- 288
	if fe ~= nil then -- 288
		fe.menus:refreshSaveSlots() -- 290
	end -- 290
	return true -- 291
end -- 291
function exportSessionWithMeta() -- 294
	if play == nil then -- 294
		return nil -- 296
	end -- 296
	local snap = play:exportSession() -- 298
	snap.savedAt = nowUnixSeconds() -- 299
	snap.playSeconds = math.max( -- 300
		0, -- 300
		math.floor(runPlaySeconds) -- 300
	) -- 300
	return snap -- 301
end -- 301
function sessionMilestoneSignature(p) -- 304
	local inv = p.run.inventory -- 305
	local takenCount = 0 -- 306
	for k in pairs(p.run.taken) do -- 307
		if p.run.taken[k] == true then -- 307
			takenCount = takenCount + 1 -- 308
		end -- 308
	end -- 308
	local segCount = 0 -- 310
	for k in pairs(p.run.story.segments) do -- 311
		if p.run.story.segments[k] == true then -- 311
			segCount = segCount + 1 -- 312
		end -- 312
	end -- 312
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 314
end -- 314
function saveCurrentSession() -- 327
	if not canSaveSession() or play == nil then -- 327
		return false -- 329
	end -- 329
	local snap = exportSessionWithMeta() -- 331
	if snap == nil then -- 331
		return false -- 333
	end -- 333
	local ok = saveSession(snap) -- 335
	play.sessionDirty = not ok -- 336
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 337
	if ok then -- 337
		autosaveTimer = 0 -- 339
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 340
		lastAutosaveSig = sessionMilestoneSignature(play) -- 341
	end -- 341
	if fe ~= nil then -- 341
		fe.menus:refreshSaveSlots() -- 343
	end -- 343
	return ok -- 344
end -- 344
function saveToManualSlot(slot) -- 347
	if not canSaveSession() or play == nil then -- 347
		if fe ~= nil then -- 347
			fe:showToast("当前段落无法手动存档", 2) -- 349
		end -- 349
		return false -- 350
	end -- 350
	local snap = exportSessionWithMeta() -- 352
	if snap == nil then -- 352
		return false -- 354
	end -- 354
	local ok = saveSlot(slot, snap) -- 356
	if fe ~= nil then -- 356
		fe.menus:refreshSaveSlots() -- 357
	end -- 357
	if ok then -- 357
		if fe ~= nil then -- 357
			fe:showToast( -- 359
				"已保存至" .. slotDisplayName(slot), -- 359
				2 -- 359
			) -- 359
		end -- 359
	else -- 359
		if fe ~= nil then -- 359
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 361
		end -- 361
	end -- 361
	return ok -- 363
end -- 363
function deleteSaveSlotById(slot) -- 366
	local ok = deleteSlot(slot) -- 367
	if fe ~= nil then -- 367
		fe.menus:refreshSaveSlots() -- 368
	end -- 368
	if fe ~= nil then -- 368
		fe:showToast( -- 369
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 369
			2 -- 369
		) -- 369
	end -- 369
	return ok -- 370
end -- 370
function continueOfficialStory() -- 373
	return loadOfficialSlot("auto") -- 374
end -- 374
function loadOfficialSlot(slot) -- 377
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 377
		play:confirmEscortRestart() -- 380
		applyRoomTransition(play) -- 381
		if fe ~= nil then -- 381
			fe.screen = "play" -- 382
		end -- 382
		return play -- 383
	end -- 383
	local res = loadSlot(slot) -- 385
	if res.status ~= "ok" or res.state == nil then -- 385
		if fe ~= nil then -- 385
			fe.menus:refreshSaveSlots() -- 387
		end -- 387
		return nil -- 388
	end -- 388
	local s = res.state -- 390
	local idx = roomIndexByKey(s.roomKey) -- 391
	if ROOMS[idx + 1].key ~= s.roomKey then -- 391
		return nil -- 393
	end -- 393
	autosaveRetryAt = 0 -- 395
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 396
	autosaveTimer = 0 -- 397
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 398
	lastAutosaveSig = "" -- 399
	storyRun = createRun(s.seed, "official", profile) -- 400
	storyRun.checkpoint = s.checkpoint -- 401
	storyRun.story.route = s.route -- 402
	storyRun.story.hp = s.hp -- 403
	storyRun.story.maxHp = s.maxHp -- 404
	storyRun.story.hpAtGate = s.hpAtGate -- 405
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 406
	storyRun.story.settled = s.settled -- 407
	storyRun.story.phase = s.phase -- 408
	storyRun.story.countTick = s.countTick -- 409
	storyRun.story.phaseTick = s.phaseTick -- 410
	storyRun.story.handTicks = s.handTicks -- 411
	storyRun.story.handDone = s.handDone -- 412
	storyRun.story.lineSaid = s.lineSaid -- 413
	storyRun.story.tied = s.tied -- 414
	storyRun.story.carry = s.carry -- 415
	storyRun.story.escortDone = s.escortDone -- 416
	storyRun.story.craftedWeapon = s.craftedWeapon -- 417
	storyRun.story.equippedWeapon = s.equippedWeapon -- 418
	storyRun.inventory.wood = s.wood -- 419
	storyRun.inventory.bell = s.bell -- 420
	storyRun.inventory.scrap = s.scrap -- 421
	storyRun.inventory.wedge = s.wedge -- 422
	storyRun.inventory.ammo = s.ammo -- 423
	storyRun.inventory.shield = s.shield -- 424
	storyRun.inventory.pass = s.pass -- 425
	storyRun.inventory.quickbelt = s.quickbelt -- 426
	local k = 0 -- 427
	do -- 427
		k = 0 -- 428
		while k < #s.taken do -- 428
			storyRun.taken[s.taken[k + 1]] = true -- 429
			k = k + 1 -- 428
		end -- 428
	end -- 428
	do -- 428
		k = 0 -- 431
		while k < #s.segments do -- 431
			storyRun.story.segments[s.segments[k + 1]] = true -- 432
			k = k + 1 -- 431
		end -- 431
	end -- 431
	if s.campaignRoute ~= nil then -- 431
		storyRun.route = s.campaignRoute -- 435
	end -- 435
	if s.joined ~= nil then -- 435
		storyRun.joined = s.joined -- 438
	end -- 438
	if s.c1Latch ~= nil then -- 438
		storyRun.c1Latch = s.c1Latch -- 441
	end -- 441
	if s.c2Latch ~= nil then -- 441
		storyRun.c2Latch = s.c2Latch -- 444
	end -- 444
	if s.props ~= nil then -- 444
		do -- 444
			k = 0 -- 447
			while k < #s.props do -- 447
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 448
				local pid = parts[1] -- 449
				if pid ~= nil and pid ~= "" then -- 449
					local ____storyRun_props_38 = storyRun.props -- 451
					local ____temp_34 -- 452
					if parts[2] == nil then -- 452
						____temp_34 = true -- 452
					else -- 452
						____temp_34 = parts[2] == "1" -- 452
					end -- 452
					local ____temp_36 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 453
					local ____temp_37 = parts[4] == "1" -- 454
					local ____temp_35 -- 455
					if parts[5] == "1" then -- 455
						____temp_35 = true -- 455
					else -- 455
						____temp_35 = nil -- 455
					end -- 455
					____storyRun_props_38[pid] = {broken = ____temp_34, hp = ____temp_36, wedge = ____temp_37, revealed = ____temp_35} -- 451
				end -- 451
				k = k + 1 -- 447
			end -- 447
		end -- 447
	end -- 447
	local stTalents = createStoryTalents(s.seed) -- 460
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 460
		stTalents.randomState = s.talentSeed -- 462
	end -- 462
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 462
		stTalents.attempt = s.escortAttempt -- 465
	end -- 465
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 465
		stTalents.variant = s.escortVariant -- 468
	end -- 468
	stTalents.deferred = s.talentDeferred == true -- 470
	stTalents.room = s.talentRoom or "" -- 471
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 471
		do -- 471
			k = 0 -- 473
			while k < #s.talentRanks do -- 473
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 474
				local ____temp_39 -- 475
				if parts[1] ~= nil then -- 475
					____temp_39 = normalizeLegacyTalent(parts[1]) -- 475
				else -- 475
					____temp_39 = nil -- 475
				end -- 475
				local norm = ____temp_39 -- 475
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 476
				if norm ~= nil and rk > 0 then -- 476
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 478
				end -- 478
				k = k + 1 -- 473
			end -- 473
		end -- 473
	else -- 473
		stTalents.ranks.vitality = s.talentVitality or 0 -- 483
		stTalents.ranks.focus = s.talentReload or 0 -- 484
		stTalents.ranks.guard = s.talentGuard or 0 -- 485
		stTalents.ranks.salvage = s.talentCraft or 0 -- 486
	end -- 486
	if s.talentOffers ~= nil then -- 486
		do -- 486
			k = 0 -- 489
			while k < #s.talentOffers do -- 489
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 490
				if norm ~= nil then -- 490
					local ____stTalents_offers_40 = stTalents.offers -- 490
					____stTalents_offers_40[#____stTalents_offers_40 + 1] = norm -- 492
				end -- 492
				k = k + 1 -- 489
			end -- 489
		end -- 489
	end -- 489
	storyRun.story.talents = stTalents -- 496
	current = idx -- 497
	clock:reset() -- 498
	if fe ~= nil then -- 498
		fe.screen = "play" -- 500
	end -- 500
	play = nil -- 502
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 503
	local cur = play -- 504
	if cur ~= nil then -- 504
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 504
			cur.cartAxle = s.cartAxle -- 507
			cur.cartDocked = s.cartDocked -- 508
		end -- 508
		if s.playerX ~= nil and s.playerX >= 0 then -- 508
			cur.player.x = math.max( -- 511
				cur.room.minX + 16, -- 511
				math.min(cur.room.maxX - 16, s.playerX) -- 511
			) -- 511
			cur.player.y = math.max(0, s.playerY or 0) -- 512
			if cur.room.key == "tower" and cur.player.y < TOWER_DESK.h then -- 512
				local deskLeft = cur.ox + TOWER_DESK.x -- 515
				local half = cur.player.w / 2 -- 516
				if cur.player.x + half > deskLeft and cur.player.x - half < deskLeft + TOWER_DESK.w then -- 516
					cur.player.x = deskLeft - half -- 518
				end -- 518
			end -- 518
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 518
				cur.player.depth = math.max( -- 522
					cur.room.depth.min, -- 522
					math.min(cur.room.depth.max, s.playerDepth) -- 522
				) -- 522
			end -- 522
			if cur.room.key == "village" then -- 522
				local p = cur.player -- 526
				for ____, wall in ipairs(CULVERT_WALLS) do -- 527
					local left = cur.ox + wall.x -- 528
					if p.x + p.w / 2 > left and p.x - p.w / 2 < left + wall.w and p.y < wall.y + wall.h and p.y + p.h > wall.y and overlapsDepth(p.depth, wall.depth, ACTOR_DEPTH_HALF) then -- 528
						p.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 532
						break -- 533
					end -- 533
				end -- 533
			end -- 533
		end -- 533
		if cur.room.key == "gate" then -- 533
			cur:restoreGateSession(s) -- 539
		end -- 539
		if cur.room.key == "village" then -- 539
			if s.hasBottle == true then -- 539
				cur.hasBottle = true -- 542
			end -- 542
			if s.villagePassed == true then -- 542
				cur.passed = true -- 543
			end -- 543
		end -- 543
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 543
			cur.phase = "prologue-wake" -- 552
		end -- 552
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 552
			cur.carryOn = true -- 556
			storyRun.story.carry = true -- 557
		end -- 557
	end -- 557
	return play -- 560
end -- 560
function flushProfile() -- 858
	local cur = play -- 859
	if cur ~= nil and cur.archiveDirty then -- 859
		cur.archiveDirty = false -- 861
		markProfilePending(profile) -- 862
	end -- 862
	local ok = flushSaveProfile() -- 864
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 865
	if not ok and cur ~= nil then -- 865
		cur.archiveDirty = true -- 867
	end -- 867
	return ok -- 869
end -- 869
function flushProfileOnFrame() -- 872
	if profilePending() and appClock < profileRetryAt then -- 872
		return false -- 873
	end -- 873
	return flushProfile() -- 874
end -- 874
function clearFinishedAutosave(p) -- 877
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 877
		return -- 879
	end -- 879
	if hasSessionSave() then -- 879
		if not clearSession() then -- 879
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 882
			return -- 883
		end -- 883
		if fe ~= nil then -- 883
			fe.menus:refreshSaveSlots() -- 885
		end -- 885
	end -- 885
	finishedAutosaveRetryAt = nil -- 887
end -- 887
function officialStartIndex() -- 891
	local mp = profile.museumPhase -- 892
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 893
	return inMuseum and roomIndexByKey("museum") or 0 -- 894
end -- 894
function roomIndexByKey(key) -- 897
	local i = 0 -- 898
	do -- 898
		i = 0 -- 899
		while i < #ROOMS do -- 899
			if ROOMS[i + 1].key == key then -- 899
				return i -- 901
			end -- 901
			i = i + 1 -- 899
		end -- 899
	end -- 899
	return 0 -- 904
end -- 904
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride) -- 907
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 907
		targetRun.story.route = "child" -- 912
		targetRun.story.settled = true -- 913
		targetRun.story.countTick = 1440 -- 914
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 914
		targetRun.story.route = "soldier" -- 917
		targetRun.story.settled = true -- 918
		targetRun.joined = true -- 919
		targetRun.story.handDone = true -- 920
		targetRun.story.tied = true -- 921
		local ____targetRun_story_79 = targetRun.story -- 922
		targetRun.story.maxHpAtGate = 3 -- 922
		____targetRun_story_79.hpAtGate = 3 -- 922
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 922
			targetRun.story.carry = true -- 924
		end -- 924
		if roomKey == "escort4" or roomKey == "escort5" then -- 924
			targetRun.inventory.wood = 2 -- 927
			targetRun.inventory.bell = 1 -- 928
		end -- 928
		if roomKey == "escort3" then -- 928
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 931
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 932
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 933
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 934
		end -- 934
	end -- 934
end -- 907
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute) -- 939
	if source == nil then -- 939
		source = "debug" -- 939
	end -- 939
	if fresh == nil then -- 939
		fresh = false -- 939
	end -- 939
	current = idx -- 940
	clock:reset() -- 941
	if fe ~= nil then -- 941
		fe.screen = "play" -- 943
	end -- 943
	play = nil -- 945
	if fresh or source == "chapter" or storyRun == nil then -- 945
		storyRun = createRun( -- 948
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 948
			source, -- 948
			profile -- 948
		) -- 948
		if fresh or source == "official" then -- 948
			autosaveRetryAt = 0 -- 950
			autosaveCooldown = 0 -- 951
			runPlaySeconds = 0 -- 952
			autosaveTimer = 0 -- 953
			lastAutosaveSig = "" -- 954
		end -- 954
		if source == "chapter" then -- 954
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 957
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute) -- 958
		end -- 958
	else -- 958
		storyRun.source = source -- 961
	end -- 961
	ensurePlay() -- 963
	local firstPlay = play -- 965
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 965
		firstPlay.phase = "prologue-wake" -- 968
	end -- 968
	flushProfile() -- 970
end -- 970
function applySize() -- 973
	if root == nil then -- 973
		return -- 975
	end -- 975
	root.size = Size(viewW, viewH) -- 977
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 978
	stageVp = computeStageViewport(viewW, viewH) -- 979
	if input ~= nil then -- 979
		input:setStageViewport(stageVp) -- 981
	end -- 981
	if fe ~= nil then -- 981
		fe:setStagePlacement(stageVp) -- 984
	end -- 984
end -- 984
function syncFrameAdapters(frameDt) -- 988
	if input == nil then -- 988
		return -- 990
	end -- 990
	local target = input.target -- 992
	if not target.supportsTouch and not target.supportsGamepad then -- 992
		return -- 994
	end -- 994
	local p = play -- 996
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 997
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 998
		p, -- 1000
		stageVp.stageW, -- 1000
		stageVp.stageH, -- 1000
		input:isTouchMode() -- 1000
	) or ({}) -- 1000
	local isFs = false -- 1003
	if target:canToggleFullscreen() then -- 1003
		do -- 1003
			local function ____catch() -- 1003
				isFs = false -- 1008
			end -- 1008
			local ____try = pcall(function() -- 1008
				isFs = App.fullScreen -- 1006
			end) -- 1006
			if not ____try then -- 1006
				____catch() -- 1006
			end -- 1006
		end -- 1006
	end -- 1006
	local ____input_98 = input -- 1011
	local ____input_syncFrame_99 = input.syncFrame -- 1011
	local ____stageVp_91 = stageVp -- 1012
	local ____temp_92 = fe ~= nil and fe.screen or "title" -- 1014
	local ____storyRun_93 = storyRun -- 1016
	local ____isPlayMode_82 -- 1017
	if isPlayMode then -- 1017
		____isPlayMode_82 = fe and fe.cam -- 1017
	else -- 1017
		____isPlayMode_82 = nil -- 1017
	end -- 1017
	local ____input_94 = input -- 1018
	local ____temp_83 -- 1019
	if fe ~= nil then -- 1019
		____temp_83 = fe.contract:isAssistHintsEnabled() -- 1019
	else -- 1019
		____temp_83 = true -- 1019
	end -- 1019
	local ____temp_84 -- 1020
	if fe ~= nil then -- 1020
		____temp_84 = fe.audio:isAllMuted() -- 1020
	else -- 1020
		____temp_84 = false -- 1020
	end -- 1020
	local ____isFs_95 = isFs -- 1021
	local ____storyTalentBoxes_96 = storyTalentBoxes -- 1022
	local ____temp_85 -- 1023
	if p and fe then -- 1023
		____temp_85 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1023
	else -- 1023
		____temp_85 = nil -- 1023
	end -- 1023
	local ____temp_97 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1024
	local ____temp_90 = fe and fe.roguelikeUi:isLedgerOpen() -- 1025
	if ____temp_90 == nil then -- 1025
		____temp_90 = false -- 1025
	end -- 1025
	____input_syncFrame_99(____input_98, { -- 1011
		viewport = ____stageVp_91, -- 1012
		mode = 1, -- 1013
		screen = ____temp_92, -- 1014
		play = p, -- 1015
		run = ____storyRun_93, -- 1016
		cam = ____isPlayMode_82, -- 1017
		input = ____input_94, -- 1018
		assistHintsEnabled = ____temp_83, -- 1019
		isMuted = ____temp_84, -- 1020
		isFullscreen = ____isFs_95, -- 1021
		storyTalentBoxes = ____storyTalentBoxes_96, -- 1022
		escortDeathBoxes = ____temp_85, -- 1023
		ledgerBox = ____temp_97, -- 1024
		ledgerOpen = ____temp_90, -- 1025
		dt = frameDt -- 1026
	}) -- 1026
end -- 1026
function renderTouchOverlay() -- 1030
	if input ~= nil then -- 1030
		input:renderOverlay() -- 1031
	end -- 1031
end -- 1031
function tick(frameDt) -- 1034
	appClock = appClock + math.min( -- 1035
		0.05, -- 1035
		math.max(0, frameDt) -- 1035
	) -- 1035
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1036
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1037
	if w ~= viewW or h ~= viewH then -- 1037
		viewW = w -- 1039
		viewH = h -- 1040
		applySize() -- 1041
	end -- 1041
	if input == nil then -- 1041
		return -- 1044
	end -- 1044
	syncFrameAdapters(frameDt) -- 1046
	input:update(frameDt) -- 1047
	if input.userInteracted then -- 1047
		onFirstUserGesture() -- 1050
	end -- 1050
	if pendingWinSizeSaveTimer > 0 then -- 1050
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1053
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1053
			do -- 1053
				pcall(function() -- 1053
					if not App.fullScreen then -- 1053
						local ws = App.winSize -- 1057
						if ws.width >= 640 and ws.height >= 360 then -- 1057
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1059
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1060
							saveControlSettings(input.settings) -- 1061
						end -- 1061
					end -- 1061
				end) -- 1061
			end -- 1061
		end -- 1061
	end -- 1061
	if input.muteTogglePressed and fe ~= nil then -- 1061
		input.muteTogglePressed = false -- 1070
		local muted = fe.audio:toggleAllMuted() -- 1071
		input.settings.muted = muted -- 1072
		saveControlSettings(input.settings) -- 1073
	end -- 1073
	if input.fullscreenTogglePressed then -- 1073
		input.fullscreenTogglePressed = false -- 1076
		toggleFullscreen() -- 1077
	end -- 1077
	syncPowerMode() -- 1079
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1079
		startupNoticeShown = true -- 1081
		local rel = getReleaseConfig() -- 1082
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1082
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1084
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1084
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1086
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1086
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1088
		end -- 1088
	end -- 1088
	if input.artifactTogglePressed then -- 1088
		input.artifactTogglePressed = false -- 1092
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1092
			play:toggleArtifactWeapon() -- 1095
		end -- 1095
	end -- 1095
	if input.bottleCanceled and play ~= nil then -- 1095
		input.bottleCanceled = false -- 1099
		play:cancelBottleAim(input) -- 1100
	end -- 1100
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1100
		if fe:canPickStoryTalent(play) then -- 1100
			play:chooseTalent(input.pickRoom - 1) -- 1107
		end -- 1107
	end -- 1107
	input.pickRoom = 0 -- 1110
	tickFrontend(frameDt) -- 1111
	renderTouchOverlay() -- 1112
end -- 1112
function registerPlay() -- 1116
	local reg = _G.package.loaded -- 1117
	reg["watch.play"] = play -- 1118
	reg["watch.room"] = ROOMS[current + 1].key -- 1119
end -- 1119
function ensurePlay(resume) -- 1123
	if storyRun == nil then -- 1123
		storyRun = createRun(20261124, "debug", profile) -- 1127
	end -- 1127
	finishedAutosaveRetryAt = 0 -- 1129
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1130
	registerPlay() -- 1131
	clock:reset() -- 1132
	if fe ~= nil then -- 1132
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1134
	end -- 1134
end -- 1134
function applyRoomTransition(p) -- 1139
	if p.wantRoom == "" then -- 1139
		return false -- 1141
	end -- 1141
	local key = p.wantRoom -- 1143
	p.wantRoom = "" -- 1144
	local idx = -1 -- 1145
	local j = 0 -- 1146
	do -- 1146
		j = 0 -- 1147
		while j < #ROOMS do -- 1147
			if ROOMS[j + 1].key == key then -- 1147
				idx = j -- 1149
			end -- 1149
			j = j + 1 -- 1147
		end -- 1147
	end -- 1147
	if idx < 0 then -- 1147
		return false -- 1153
	end -- 1153
	local profileSaved = flushProfile() -- 1158
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1158
		p.restartStory = false -- 1160
		if fe ~= nil then -- 1160
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1162
			fe.screen = "epilogue" -- 1163
		end -- 1163
		if input ~= nil then -- 1163
			input:clearTransient(true) -- 1165
		end -- 1165
		return true -- 1166
	end -- 1166
	local leaving = p:drainEvents() -- 1168
	if p.restartStory then -- 1168
		local nextSource = storyRun and storyRun.source or "debug" -- 1170
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1171
		storyRun = createRun(nextSeed, nextSource, profile) -- 1172
	end -- 1172
	current = idx -- 1174
	ensurePlay() -- 1175
	local fresh = play -- 1176
	if fresh ~= nil then -- 1176
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1176
			fresh.phase = "prologue-wake" -- 1179
		end -- 1179
		fresh:adoptEvents(leaving) -- 1181
	end -- 1181
	if not p.restartStory then -- 1181
		saveCurrentSession() -- 1184
	end -- 1184
	clock:reset() -- 1186
	return true -- 1187
end -- 1187
function tickFrontend(frameDt) -- 1190
	if fe == nil or input == nil then -- 1190
		return -- 1192
	end -- 1192
	if fe.screen ~= "play" then -- 1192
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1197
		local ____profilePending_result_112 -- 1198
		if profilePending() then -- 1198
			____profilePending_result_112 = flushProfileOnFrame() -- 1198
		else -- 1198
			____profilePending_result_112 = retryCleanup -- 1198
		end -- 1198
		local resumeCleanup = ____profilePending_result_112 -- 1198
		if resumeCleanup and play ~= nil then -- 1198
			clearFinishedAutosave(play) -- 1200
		end -- 1200
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1202
		input:consumeEdges() -- 1203
		if act.type == "splashDone" then -- 1203
			fe.menus:resetInput() -- 1205
			fe.screen = "title" -- 1206
		elseif act.type == "continue" then -- 1206
			if continueOfficialStory() == nil then -- 1206
				fe:showToast("读取存档失败", 2.2) -- 1209
			end -- 1209
		elseif act.type == "start" or act.type == "replayStory" then -- 1209
			if clearSessionForRestart() then -- 1209
				enterPlayRoom( -- 1212
					officialStartIndex(), -- 1212
					"official", -- 1212
					true -- 1212
				) -- 1212
			end -- 1212
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1212
			enterPlayRoom( -- 1214
				act.roomIndex, -- 1214
				"chapter", -- 1214
				false, -- 1214
				nil, -- 1214
				act.route -- 1214
			) -- 1214
		elseif act.type == "openChapters" then -- 1214
			fe.menus:openChapters() -- 1216
			fe.screen = "chapters" -- 1217
		elseif act.type == "openControls" then -- 1217
			fe.menus:resetInput() -- 1219
			fe.screen = "controls" -- 1220
		elseif act.type == "openSaves" then -- 1220
			fe.menus:openSaves(false) -- 1222
			fe.screen = "saves" -- 1223
		elseif act.type == "openSettings" then -- 1223
			fe.menus:openSettings() -- 1225
			fe.screen = "settings" -- 1226
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1226
			if loadOfficialSlot(act.slot) ~= nil then -- 1226
				fe:showToast( -- 1229
					"已读取" .. slotDisplayName(act.slot), -- 1229
					2 -- 1229
				) -- 1229
			else -- 1229
				fe:showToast("读取存档失败", 2.2) -- 1231
			end -- 1231
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1231
			deleteSaveSlotById(act.slot) -- 1234
		elseif act.type == "openHistory" then -- 1234
			fe.menus:openHistory(true) -- 1236
			fe.screen = "history" -- 1237
		elseif act.type == "backEpilogue" then -- 1237
			fe.menus:resetInput() -- 1239
			fe.screen = "epilogue" -- 1240
		elseif act.type == "backTitle" then -- 1240
			fe.menus:resetInput() -- 1242
			fe.screen = "title" -- 1243
		elseif act.type == "backPause" then -- 1243
			fe.menus:resetInput() -- 1245
			fe.screen = "play" -- 1246
		elseif act.type == "quit" then -- 1246
			quitGame() -- 1248
		end -- 1248
		return -- 1250
	end -- 1250
	if play == nil then -- 1250
		ensurePlay() -- 1255
	end -- 1255
	if play == nil then -- 1255
		return -- 1258
	end -- 1258
	local p = play -- 1260
	p.aimX = input.mx -- 1262
	p.aimY = input.my -- 1263
	local zoneTap = input.touchZoneTap -- 1265
	if zoneTap ~= "ledger:toggle" then -- 1265
		input.touchZoneTap = "" -- 1266
	end -- 1266
	if not p.paused and p.escortFailed then -- 1266
		local deathAction = "" -- 1270
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1270
			deathAction = "retry" -- 1272
		elseif zoneTap == "escort:title" then -- 1272
			deathAction = "title" -- 1274
		else -- 1274
			if input.navLeft or input.navPrevTab then -- 1274
				fe.roguelikeUi.deathSelected = 0 -- 1277
			elseif input.navRight or input.navNextTab then -- 1277
				fe.roguelikeUi.deathSelected = 1 -- 1279
			end -- 1279
			if input.pause.pressed or input.navBack then -- 1279
				deathAction = "title" -- 1282
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1282
				deathAction = "retry" -- 1284
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1284
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1286
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1286
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1289
			end -- 1289
		end -- 1289
		if deathAction == "retry" then -- 1289
			input:consumeEdges() -- 1293
			p:confirmEscortRestart() -- 1294
			applyRoomTransition(p) -- 1295
			return -- 1296
		end -- 1296
		if deathAction == "title" then -- 1296
			input:consumeEdges() -- 1299
			fe.audio:stopRoomTransient() -- 1300
			fe.menus:resetInput() -- 1301
			fe.screen = "title" -- 1302
			input:clearTransient(true) -- 1303
			return -- 1304
		end -- 1304
		input.pause.pressed = false -- 1306
		input.retry.pressed = false -- 1307
		input.fire.pressed = false -- 1308
	end -- 1308
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1308
		clock:reset() -- 1312
		fe:renderPlay( -- 1313
			frameDt, -- 1313
			p, -- 1313
			input, -- 1313
			stageVp.stageW, -- 1313
			stageVp.stageH -- 1313
		) -- 1313
		input:consumeEdges() -- 1314
		return -- 1315
	end -- 1315
	local offers = p:getStoryTalentOffers() -- 1318
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1318
		if fe.hud.talentSelected >= #offers then -- 1318
			fe.hud.talentSelected = 0 -- 1321
		end -- 1321
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1321
			local idx = __TS__ParseInt( -- 1324
				string.sub(zoneTap, 8), -- 1324
				10 -- 1324
			) -- 1324
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1324
				fe.hud.talentSelected = idx -- 1326
				input.fire.pressed = false -- 1327
			end -- 1327
		else -- 1327
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1330
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1333
			if totalDelta ~= 0 then -- 1333
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1335
				input.talentDelta = 0 -- 1336
			end -- 1336
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1336
				p:chooseTalent(fe.hud.talentSelected) -- 1339
				input.talentConfirm = false -- 1340
				input.fire.pressed = false -- 1341
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1341
				input.fire.pressed = false -- 1344
			end -- 1344
		end -- 1344
	end -- 1344
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1344
		if input.navConfirm then -- 1344
			input.interact.pressed = true -- 1352
		end -- 1352
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1354
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1354
			local profileSaved = flushProfile() -- 1356
			if profileSaved then -- 1356
				clearFinishedAutosave(p) -- 1357
			end -- 1357
			fe.audio:stopRoomTransient() -- 1358
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1359
			fe.screen = "epilogue" -- 1363
			input:clearTransient(true) -- 1364
			input:consumeEdges() -- 1365
			return -- 1366
		end -- 1366
	end -- 1366
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1366
		p:closeCraftBench() -- 1371
		input:consumeEdges() -- 1372
		return -- 1373
	end -- 1373
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1373
		input.pause.pressed = true -- 1376
		input.fire.pressed = false -- 1377
		input.fire.held = false -- 1378
		input.uiPressed = false -- 1379
	end -- 1379
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1379
		p.paused = true -- 1382
		p:cancelBottleAim(input) -- 1383
		saveCurrentSession() -- 1384
		fe.menus:openPause() -- 1385
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1386
		input:clearTransient(true) -- 1387
		input:consumeEdges() -- 1388
	end -- 1388
	if p.paused then -- 1388
		clock:reset() -- 1393
		local pauseAct = fe:renderPlay( -- 1394
			frameDt, -- 1394
			p, -- 1394
			input, -- 1394
			stageVp.stageW, -- 1394
			stageVp.stageH -- 1394
		) -- 1394
		input:consumeEdges() -- 1395
		if pauseAct.type == "resume" then -- 1395
			p.paused = false -- 1397
		elseif pauseAct.type == "retry" then -- 1397
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1397
				p:restartEscortRun() -- 1400
				applyRoomTransition(p) -- 1401
			else -- 1401
				ensurePlay({checkpoint = p.checkpoint}) -- 1403
			end -- 1403
		elseif pauseAct.type == "openChapters" then -- 1403
			fe.audio:stopRoomTransient() -- 1406
			fe.audio:setPaused(false) -- 1407
			fe.menus:openChapters(current) -- 1408
			fe.screen = "chapters" -- 1409
		elseif pauseAct.type == "toggleFullscreen" then -- 1409
			toggleFullscreen() -- 1411
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1411
			saveToManualSlot(pauseAct.slot) -- 1413
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1413
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1413
				fe:showToast( -- 1416
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1416
					2 -- 1416
				) -- 1416
			else -- 1416
				fe:showToast("读取存档失败", 2.2) -- 1418
			end -- 1418
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1418
			deleteSaveSlotById(pauseAct.slot) -- 1421
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1421
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1421
				fe.menus:confirmUnsavedExit(pauseAct.type) -- 1424
			elseif pauseAct.type == "quit" then -- 1424
				quitGame(false) -- 1426
			else -- 1426
				fe.menus:resetInput() -- 1428
				fe.screen = "title" -- 1429
			end -- 1429
		end -- 1429
		return -- 1432
	end -- 1432
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1435
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1436
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1436
		input:consumeEdges() -- 1439
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1439
			p:restartEscortRun() -- 1442
			applyRoomTransition(p) -- 1443
		else -- 1443
			ensurePlay({checkpoint = p.checkpoint}) -- 1446
		end -- 1446
		return -- 1448
	end -- 1448
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1451
	if worldPromptClick == "tap" then -- 1451
		input.interact.pressed = true -- 1453
		input.interact.held = true -- 1454
		input.frameInteractPressed = true -- 1455
		input.fire.pressed = false -- 1456
		input.fire.held = false -- 1457
	elseif worldPromptClick == "hold" then -- 1457
		if input.uiPressed or input.fire.pressed then -- 1457
			input.interact.pressed = true -- 1460
			input.frameInteractPressed = true -- 1461
		end -- 1461
		input.interact.held = true -- 1463
		input.fire.pressed = false -- 1464
		input.fire.held = false -- 1465
	end -- 1465
	local steps = clock:advance(frameDt) -- 1468
	local i = 0 -- 1469
	do -- 1469
		i = 0 -- 1470
		while i < steps do -- 1470
			input:beginStep(i == 0) -- 1471
			p:update(STEP, input) -- 1472
			input:endStep() -- 1473
			if p.wantRoom ~= "" then -- 1473
				break -- 1475
			end -- 1475
			i = i + 1 -- 1470
		end -- 1470
	end -- 1470
	if applyRoomTransition(p) then -- 1470
		return -- 1481
	end -- 1481
	local profileSaved = flushProfileOnFrame() -- 1485
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1485
		runPlaySeconds = runPlaySeconds + math.min( -- 1487
			0.1, -- 1487
			math.max(0, frameDt) -- 1487
		) -- 1487
		autosaveTimer = autosaveTimer + math.min( -- 1488
			0.1, -- 1488
			math.max(0, frameDt) -- 1488
		) -- 1488
		if autosaveCooldown > 0 then -- 1488
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1490
		end -- 1490
	end -- 1490
	if p.run.finished then -- 1490
		if profileSaved then -- 1490
			clearFinishedAutosave(p) -- 1494
		end -- 1494
	elseif p.sessionDirty then -- 1494
		if appClock >= autosaveRetryAt then -- 1494
			saveCurrentSession() -- 1496
		end -- 1496
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1496
		local sig = sessionMilestoneSignature(p) -- 1498
		if lastAutosaveSig == "" then -- 1498
			lastAutosaveSig = sig -- 1500
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1500
			saveCurrentSession() -- 1502
		end -- 1502
	end -- 1502
	fe:renderPlay( -- 1505
		frameDt, -- 1505
		p, -- 1505
		input, -- 1505
		stageVp.stageW, -- 1505
		stageVp.stageH -- 1505
	) -- 1505
end -- 1505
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
	if fe.screen == "splash" then -- 224
		fe.menus:resetSplash() -- 226
		fe.screen = "title" -- 227
		fe.menus:focusQuit("title") -- 228
		fe:showToast( -- 229
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 229
			2.6 -- 229
		) -- 229
		return -- 230
	end -- 230
	if fe.screen == "play" and play ~= nil then -- 230
		if fe.roguelikeUi:isLedgerOpen() then -- 230
			fe.roguelikeUi:closeLedger() -- 234
		end -- 234
		if not play.paused then -- 234
			if play.craftBench.active then -- 234
				play:closeCraftBench() -- 238
			end -- 238
			play.paused = true -- 240
			play:cancelBottleAim(input) -- 241
			local saved = saveCurrentSession() -- 242
			fe.menus:openPause() -- 243
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 244
			if input ~= nil then -- 244
				input:clearTransient(true) -- 245
			end -- 245
			syncPowerMode() -- 246
			fe:showToast( -- 247
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 247
				3 -- 247
			) -- 247
			return -- 248
		end -- 248
		fe.menus:focusQuit("play") -- 250
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 251
		fe:showToast( -- 252
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 252
			2.6 -- 252
		) -- 252
		return -- 253
	end -- 253
	if fe.screen == "title" then -- 253
		fe.menus:focusQuit("title") -- 256
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 257
		fe:showToast( -- 258
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 258
			2.6 -- 258
		) -- 258
		return -- 259
	end -- 259
	fe.screen = "title" -- 261
	fe.menus:focusQuit("title") -- 262
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 263
	fe:showToast( -- 264
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 264
		2.6 -- 264
	) -- 264
end -- 216
function ____exports.start(parent, _initialMode, startScreen) -- 563
	if _initialMode == nil then -- 563
		_initialMode = 1 -- 563
	end -- 563
	if startScreen == nil then -- 563
		startScreen = "title" -- 563
	end -- 563
	root = parent -- 564
	local loaded = loadSave() -- 568
	profile = loaded.state -- 569
	profileStatus = loaded.status -- 570
	profileDetail = loaded.detail -- 571
	fe = __TS__New(WatchFrontend, parent) -- 572
	fe.screen = startScreen -- 573
	if startScreen == "splash" then -- 573
		fe.menus:resetSplash() -- 575
	end -- 575
	fe.menus:refreshSaveSlots() -- 577
	fe:setVisible(true) -- 578
	input = __TS__New(Input) -- 580
	fe.audio:applyUserVolumes(input.settings) -- 581
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 582
	if input.settings.muted then -- 582
		fe.audio:setAllMuted(true) -- 584
	end -- 584
	fe.menus.onToggleFullscreen = function() -- 586
		toggleFullscreen() -- 587
	end -- 586
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 586
		do -- 586
			pcall(function() -- 586
				if input.settings.fullscreen then -- 586
					if not App.fullScreen then -- 586
						App.fullScreen = true -- 594
					end -- 594
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 594
					local curSize = App.winSize -- 597
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 597
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 600
					end -- 600
				end -- 600
			end) -- 600
		end -- 600
	end -- 600
	windowFocused = true -- 607
	lastAppliedIdle = nil -- 608
	startupNoticeShown = false -- 609
	syncPowerMode() -- 610
	input:attach( -- 611
		parent, -- 611
		{ -- 611
			onFirstUserGesture = function() -- 612
				onFirstUserGesture() -- 613
				if input ~= nil then -- 613
					input:markKeyboardActivity() -- 614
				end -- 614
			end, -- 612
			onToggleFullscreen = function() -- 616
				toggleFullscreen() -- 617
			end, -- 616
			onKeyDownEvent = function(____, key) -- 619
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 619
					if key == "1" or key == "2" or key == "3" then -- 619
						if input ~= nil then -- 619
							input:requestPickRoom(__TS__Number(key)) -- 622
						end -- 622
						return -- 623
					end -- 623
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 623
						play:toggleArtifactWeapon() -- 626
						return -- 627
					end -- 627
				end -- 627
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 630
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 630
					fe.menus:onKeyEvent(key) -- 632
				end -- 632
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 632
					if key == "E" then -- 632
						input.interact.pressed = true -- 636
					elseif key == "Space" then -- 636
						input.jump.pressed = true -- 638
					elseif key == "Escape" then -- 638
						input.pause.pressed = true -- 640
					end -- 640
				end -- 640
			end -- 619
		} -- 619
	) -- 619
	parent:gslot( -- 647
		"AppChange", -- 647
		function(settingName) -- 647
			if input == nil or not isDesktopNative() then -- 647
				return -- 649
			end -- 649
			if settingName == "FullScreen" then -- 649
				do -- 649
					pcall(function() -- 649
						input.settings.fullscreen = App.fullScreen -- 653
						saveControlSettings(input.settings) -- 654
					end) -- 654
				end -- 654
			elseif settingName == "Size" then -- 654
				pendingWinSizeSaveTimer = 0.45 -- 659
			end -- 659
		end -- 647
	) -- 647
	parent:gslot( -- 664
		"AppEvent", -- 664
		function(eventType, payload) -- 664
			if eventType == "BackButton" then -- 664
				handleBackButton() -- 666
				return -- 667
			end -- 667
			if eventType == "WindowClose" then -- 667
				handleWindowClose(type(payload) == "number" and payload or nil) -- 670
				return -- 671
			end -- 671
			if eventType == "Quit" or eventType == "Shutdown" then -- 671
				flushProfile() -- 674
				saveCurrentSession() -- 675
				if input ~= nil then -- 675
					input:clearTransient(false) -- 676
				end -- 676
				return -- 677
			end -- 677
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 677
				windowFocused = false -- 680
				flushProfile() -- 681
				saveCurrentSession() -- 682
				if input ~= nil then -- 682
					input:clearTransient(true) -- 683
				end -- 683
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 683
					play.paused = true -- 685
					play:cancelBottleAim(input) -- 686
					fe.menus:openPause() -- 687
				end -- 687
				if fe ~= nil then -- 687
					fe.audio:setPaused(true) -- 690
				end -- 690
				syncPowerMode() -- 692
				return -- 693
			end -- 693
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 693
				windowFocused = true -- 696
				if fe ~= nil then -- 696
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 698
					fe.audio:setPaused(paused) -- 699
				end -- 699
				syncPowerMode() -- 701
			end -- 701
		end -- 664
	) -- 664
	viewW = View.size.width -- 705
	viewH = View.size.height -- 706
	applySize() -- 707
	local reg = _G.package.loaded -- 710
	reg["watch.input"] = input -- 711
	reg["watch.touch"] = input:getTouchRouter() -- 712
	reg["watch.gamepad"] = input:getGamepadRouter() -- 713
	reg["watch.fe"] = { -- 714
		setScreen = function(sc) -- 715
			if fe == nil then -- 715
				return -- 717
			end -- 717
			clock:reset() -- 719
			fe.screen = sc -- 720
			if sc == "splash" then -- 720
				fe.menus:resetSplash() -- 722
			elseif sc == "chapters" then -- 722
				fe.menus:openChapters() -- 724
			elseif sc == "epilogue" then -- 724
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 726
			elseif sc == "history" then -- 726
				fe.menus:openHistory(false) -- 731
			else -- 731
				fe.menus:resetInput() -- 733
			end -- 733
			if sc == "play" then -- 733
				ensurePlay() -- 736
			end -- 736
		end, -- 715
		jumpRoom = function(keyOrIdx) -- 739
			local idx = -1 -- 740
			if type(keyOrIdx) == "number" then -- 740
				idx = keyOrIdx -- 742
			else -- 742
				local k = 0 -- 744
				do -- 744
					k = 0 -- 745
					while k < #ROOMS do -- 745
						if ROOMS[k + 1].key == keyOrIdx then -- 745
							idx = k -- 747
						end -- 747
						k = k + 1 -- 745
					end -- 745
				end -- 745
			end -- 745
			if idx >= 0 and idx < #ROOMS then -- 745
				enterPlayRoom(idx, "debug") -- 752
			end -- 752
		end, -- 739
		getPlay = function() return play end, -- 755
		getFrontend = function() return fe end, -- 756
		startStory = function(seed) -- 758
			enterPlayRoom( -- 759
				officialStartIndex(), -- 759
				"official", -- 759
				true, -- 759
				seed -- 759
			) -- 759
			return play -- 760
		end, -- 758
		previewChapter = function(idx, routeOrSeed, seed) -- 763
			enterPlayRoom( -- 764
				idx, -- 764
				"chapter", -- 764
				false, -- 764
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 764
				type(routeOrSeed) == "string" and routeOrSeed or nil -- 765
			) -- 765
			return play -- 766
		end, -- 763
		getStoryRun = function() return storyRun end, -- 768
		getProfilePending = function() return profilePending() end, -- 769
		flushProfileNow = function() return flushProfile() end, -- 770
		getProfile = function() return profile end, -- 772
		getProfileStatus = function() return profileStatus end, -- 773
		getProfileDetail = function() return profileDetail end, -- 774
		useTestSave = function(name) -- 775
			setSaveFile(name) -- 776
			setSessionFile(name == "" and "" or name .. ".session") -- 777
			clearProfilePending() -- 778
			local loaded = loadSave() -- 779
			profile = loaded.state -- 780
			profileStatus = loaded.status -- 781
			profileDetail = loaded.detail -- 782
			if fe ~= nil then -- 782
				fe.menus:refreshSaveSlots() -- 783
			end -- 783
		end, -- 775
		useTestSession = function(name) -- 785
			setSessionFile(name) -- 786
			if fe ~= nil then -- 786
				fe.menus:refreshSaveSlots() -- 787
			end -- 787
		end, -- 785
		getSessionFile = getSessionFile, -- 789
		hasSessionSave = hasSessionSave, -- 790
		saveSessionNow = function() return saveCurrentSession() end, -- 791
		clearSessionNow = function() -- 792
			local ok = clearSession() -- 793
			if fe ~= nil then -- 793
				fe.menus:refreshSaveSlots() -- 794
			end -- 794
			return ok -- 795
		end, -- 792
		continueStory = function() return continueOfficialStory() end, -- 797
		listSaveSlots = function() return listSaveSlots() end, -- 798
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 799
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 800
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 801
		canSaveSession = function() return canSaveSession() end, -- 802
		saveNow = function() return saveSave(profile) end, -- 803
		getSaveFile = getSaveFile, -- 804
		isRelease = function() return isReleaseBuild() end, -- 805
		getReleaseVersion = function() -- 806
			local ____opt_57 = getReleaseConfig() -- 806
			return ____opt_57 and ____opt_57.version or "dev" -- 806
		end, -- 806
		toggleFullscreen = function() return toggleFullscreen() end, -- 807
		quitGame = function() return quitGame() end, -- 808
		handleBackButton = function() return handleBackButton() end, -- 809
		getViewport = function() return stageVp end, -- 810
		getTargetId = function() return getActiveTarget().id end, -- 811
		getTouchController = function() return input and input:getTouchControls() end, -- 812
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 813
		getGamepad = function() return input and input:getGamepadRouter() end, -- 814
		setGamepadSim = function(state) -- 815
			if input ~= nil then -- 815
				input:setGamepadSim(state) -- 816
			end -- 816
		end, -- 815
		injectTouch = function(phase, id, x, y, fromMouse) -- 818
			if input ~= nil then -- 818
				input:injectTouch( -- 819
					phase, -- 819
					id, -- 819
					x, -- 819
					y, -- 819
					fromMouse -- 819
				) -- 819
			end -- 819
		end, -- 818
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 821
		setInputMode = function(m) -- 822
			if input ~= nil then -- 822
				input:setInputMode(m) -- 823
			end -- 823
		end, -- 822
		setModePref = function(pref) -- 825
			if input ~= nil then -- 825
				input:setModePref(pref) -- 826
			end -- 826
		end, -- 825
		applyViewportForTest = function(w, h) -- 828
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 828
				testViewportOverride = {w = w, h = h} -- 830
				viewW = w -- 831
				viewH = h -- 832
			else -- 832
				testViewportOverride = nil -- 834
				viewW = View.size.width -- 835
				viewH = View.size.height -- 836
			end -- 836
			applySize() -- 838
			return stageVp -- 839
		end, -- 828
		getToast = function() return fe and fe:getToastText() or "" end -- 841
	} -- 841
	if startScreen == "play" then -- 841
		ensurePlay() -- 845
	end -- 845
	parent:schedule(function(frameDt) -- 848
		tick(frameDt) -- 849
		return false -- 850
	end) -- 848
end -- 563
return ____exports -- 563