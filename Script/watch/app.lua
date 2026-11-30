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
function randomRunSeed() -- 59
	return math.max( -- 60
		1, -- 60
		math.floor(math.abs(App.rand)) % 2147483646 -- 60
	) -- 60
end -- 60
function syncPowerMode() -- 67
	if not isDesktopNative() then -- 67
		return -- 69
	end -- 69
	local wantIdle = not windowFocused -- 72
	if lastAppliedIdle == wantIdle then -- 72
		return -- 74
	end -- 74
	lastAppliedIdle = wantIdle -- 76
	do -- 76
		pcall(function() -- 76
			App.idled = wantIdle -- 78
		end) -- 78
	end -- 78
end -- 78
function onFirstUserGesture() -- 84
	if audioUnlocked or fe == nil then -- 84
		return -- 86
	end -- 86
	audioUnlocked = true -- 88
	fe.audio:unlockAndResyncAfterGesture() -- 89
end -- 89
function toggleFullscreen() -- 92
	if not canToggleFullscreen() then -- 92
		return false -- 94
	end -- 94
	do -- 94
		local function ____catch() -- 94
			return true, false -- 105
		end -- 105
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 105
			local next = not App.fullScreen -- 97
			App.fullScreen = next -- 98
			if input ~= nil then -- 98
				input.settings.fullscreen = next -- 100
				saveControlSettings(input.settings) -- 101
			end -- 101
			return true, next -- 103
		end) -- 103
		if not ____try then -- 103
			____hasReturned, ____returnValue = ____catch() -- 103
		end -- 103
		if ____hasReturned then -- 103
			return ____returnValue -- 96
		end -- 96
	end -- 96
end -- 96
function slotDisplayName(slot) -- 109
	if slot == "auto" then -- 109
		return "自动存档" -- 110
	end -- 110
	if slot == 1 then -- 110
		return "档案一" -- 111
	end -- 111
	if slot == 2 then -- 111
		return "档案二" -- 112
	end -- 112
	return "档案三" -- 113
end -- 113
function quitGame() -- 116
	flushProfile() -- 117
	saveCurrentSession() -- 118
	if input ~= nil and isDesktopNative() then -- 118
		do -- 118
			pcall(function() -- 118
				input.settings.fullscreen = App.fullScreen -- 121
				if not App.fullScreen then -- 121
					local ws = App.winSize -- 123
					if ws.width >= 640 and ws.height >= 360 then -- 123
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 125
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 126
					end -- 126
				end -- 126
				saveControlSettings(input.settings) -- 129
			end) -- 129
		end -- 129
	end -- 129
	if input ~= nil then -- 129
		input:clearTransient(false) -- 134
	end -- 134
	if fe ~= nil then -- 134
		fe.audio:stopRoomTransient() -- 136
	end -- 136
	if not canQuitApp() then -- 136
		current = 0 -- 140
		play = nil -- 141
		clock:reset() -- 142
		if fe ~= nil then -- 142
			fe.audio:stopRoomTransient() -- 144
			fe.screen = "title" -- 145
			fe.menus:resetInput() -- 146
		end -- 146
		return -- 148
	end -- 148
	App:shutdown() -- 150
end -- 150
function canSaveSession() -- 264
	if (fe and fe.screen) ~= "play" or play == nil or storyRun == nil then -- 264
		return false -- 266
	end -- 266
	if storyRun.source ~= "official" or play.run.finished then -- 266
		return false -- 269
	end -- 269
	if play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 269
		return false -- 272
	end -- 272
	return true -- 274
end -- 274
function clearSessionForRestart() -- 278
	if not clearSession() then -- 278
		if fe ~= nil then -- 278
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 280
		end -- 280
		return false -- 281
	end -- 281
	if fe ~= nil then -- 281
		fe.menus:refreshSaveSlots() -- 283
	end -- 283
	return true -- 284
end -- 284
function exportSessionWithMeta() -- 287
	if play == nil then -- 287
		return nil -- 289
	end -- 289
	local snap = play:exportSession() -- 291
	snap.savedAt = nowUnixSeconds() -- 292
	snap.playSeconds = math.max( -- 293
		0, -- 293
		math.floor(runPlaySeconds) -- 293
	) -- 293
	return snap -- 294
end -- 294
function sessionMilestoneSignature(p) -- 297
	local inv = p.run.inventory -- 298
	local takenCount = 0 -- 299
	for k in pairs(p.run.taken) do -- 300
		if p.run.taken[k] == true then -- 300
			takenCount = takenCount + 1 -- 301
		end -- 301
	end -- 301
	local segCount = 0 -- 303
	for k in pairs(p.run.story.segments) do -- 304
		if p.run.story.segments[k] == true then -- 304
			segCount = segCount + 1 -- 305
		end -- 305
	end -- 305
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 307
end -- 307
function saveCurrentSession() -- 320
	if not canSaveSession() or play == nil then -- 320
		return false -- 322
	end -- 322
	local snap = exportSessionWithMeta() -- 324
	if snap == nil then -- 324
		return false -- 326
	end -- 326
	local ok = saveSession(snap) -- 328
	play.sessionDirty = not ok -- 329
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 330
	if ok then -- 330
		autosaveTimer = 0 -- 332
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 333
		lastAutosaveSig = sessionMilestoneSignature(play) -- 334
	end -- 334
	if fe ~= nil then -- 334
		fe.menus:refreshSaveSlots() -- 336
	end -- 336
	return ok -- 337
end -- 337
function saveToManualSlot(slot) -- 340
	if not canSaveSession() or play == nil then -- 340
		if fe ~= nil then -- 340
			fe:showToast("当前段落无法手动存档", 2) -- 342
		end -- 342
		return false -- 343
	end -- 343
	local snap = exportSessionWithMeta() -- 345
	if snap == nil then -- 345
		return false -- 347
	end -- 347
	local ok = saveSlot(slot, snap) -- 349
	if fe ~= nil then -- 349
		fe.menus:refreshSaveSlots() -- 350
	end -- 350
	if ok then -- 350
		if fe ~= nil then -- 350
			fe:showToast( -- 352
				"已保存至" .. slotDisplayName(slot), -- 352
				2 -- 352
			) -- 352
		end -- 352
	else -- 352
		if fe ~= nil then -- 352
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 354
		end -- 354
	end -- 354
	return ok -- 356
end -- 356
function deleteSaveSlotById(slot) -- 359
	local ok = deleteSlot(slot) -- 360
	if fe ~= nil then -- 360
		fe.menus:refreshSaveSlots() -- 361
	end -- 361
	if fe ~= nil then -- 361
		fe:showToast( -- 362
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 362
			2 -- 362
		) -- 362
	end -- 362
	return ok -- 363
end -- 363
function continueOfficialStory() -- 366
	return loadOfficialSlot("auto") -- 367
end -- 367
function loadOfficialSlot(slot) -- 370
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 370
		play:confirmEscortRestart() -- 373
		applyRoomTransition(play) -- 374
		if fe ~= nil then -- 374
			fe.screen = "play" -- 375
		end -- 375
		return play -- 376
	end -- 376
	local res = loadSlot(slot) -- 378
	if res.status ~= "ok" or res.state == nil then -- 378
		if fe ~= nil then -- 378
			fe.menus:refreshSaveSlots() -- 380
		end -- 380
		return nil -- 381
	end -- 381
	local s = res.state -- 383
	local idx = roomIndexByKey(s.roomKey) -- 384
	if ROOMS[idx + 1].key ~= s.roomKey then -- 384
		return nil -- 386
	end -- 386
	autosaveRetryAt = 0 -- 388
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 389
	autosaveTimer = 0 -- 390
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 391
	lastAutosaveSig = "" -- 392
	storyRun = createRun(s.seed, "official", profile) -- 393
	storyRun.checkpoint = s.checkpoint -- 394
	storyRun.story.route = s.route -- 395
	storyRun.story.hp = s.hp -- 396
	storyRun.story.maxHp = s.maxHp -- 397
	storyRun.story.hpAtGate = s.hpAtGate -- 398
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 399
	storyRun.story.settled = s.settled -- 400
	storyRun.story.phase = s.phase -- 401
	storyRun.story.countTick = s.countTick -- 402
	storyRun.story.phaseTick = s.phaseTick -- 403
	storyRun.story.handTicks = s.handTicks -- 404
	storyRun.story.handDone = s.handDone -- 405
	storyRun.story.lineSaid = s.lineSaid -- 406
	storyRun.story.tied = s.tied -- 407
	storyRun.story.carry = s.carry -- 408
	storyRun.story.escortDone = s.escortDone -- 409
	storyRun.story.craftedWeapon = s.craftedWeapon -- 410
	storyRun.story.equippedWeapon = s.equippedWeapon -- 411
	storyRun.inventory.wood = s.wood -- 412
	storyRun.inventory.bell = s.bell -- 413
	storyRun.inventory.scrap = s.scrap -- 414
	storyRun.inventory.wedge = s.wedge -- 415
	storyRun.inventory.ammo = s.ammo -- 416
	storyRun.inventory.shield = s.shield -- 417
	storyRun.inventory.pass = s.pass -- 418
	storyRun.inventory.quickbelt = s.quickbelt -- 419
	local k = 0 -- 420
	do -- 420
		k = 0 -- 421
		while k < #s.taken do -- 421
			storyRun.taken[s.taken[k + 1]] = true -- 422
			k = k + 1 -- 421
		end -- 421
	end -- 421
	do -- 421
		k = 0 -- 424
		while k < #s.segments do -- 424
			storyRun.story.segments[s.segments[k + 1]] = true -- 425
			k = k + 1 -- 424
		end -- 424
	end -- 424
	if s.campaignRoute ~= nil then -- 424
		storyRun.route = s.campaignRoute -- 428
	end -- 428
	if s.joined ~= nil then -- 428
		storyRun.joined = s.joined -- 431
	end -- 431
	if s.c1Latch ~= nil then -- 431
		storyRun.c1Latch = s.c1Latch -- 434
	end -- 434
	if s.c2Latch ~= nil then -- 434
		storyRun.c2Latch = s.c2Latch -- 437
	end -- 437
	if s.props ~= nil then -- 437
		do -- 437
			k = 0 -- 440
			while k < #s.props do -- 440
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 441
				local pid = parts[1] -- 442
				if pid ~= nil and pid ~= "" then -- 442
					local ____storyRun_props_36 = storyRun.props -- 444
					local ____temp_32 -- 445
					if parts[2] == nil then -- 445
						____temp_32 = true -- 445
					else -- 445
						____temp_32 = parts[2] == "1" -- 445
					end -- 445
					local ____temp_34 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 446
					local ____temp_35 = parts[4] == "1" -- 447
					local ____temp_33 -- 448
					if parts[5] == "1" then -- 448
						____temp_33 = true -- 448
					else -- 448
						____temp_33 = nil -- 448
					end -- 448
					____storyRun_props_36[pid] = {broken = ____temp_32, hp = ____temp_34, wedge = ____temp_35, revealed = ____temp_33} -- 444
				end -- 444
				k = k + 1 -- 440
			end -- 440
		end -- 440
	end -- 440
	local stTalents = createStoryTalents(s.seed) -- 453
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 453
		stTalents.randomState = s.talentSeed -- 455
	end -- 455
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 455
		stTalents.attempt = s.escortAttempt -- 458
	end -- 458
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 458
		stTalents.variant = s.escortVariant -- 461
	end -- 461
	stTalents.deferred = s.talentDeferred == true -- 463
	stTalents.room = s.talentRoom or "" -- 464
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 464
		do -- 464
			k = 0 -- 466
			while k < #s.talentRanks do -- 466
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 467
				local ____temp_37 -- 468
				if parts[1] ~= nil then -- 468
					____temp_37 = normalizeLegacyTalent(parts[1]) -- 468
				else -- 468
					____temp_37 = nil -- 468
				end -- 468
				local norm = ____temp_37 -- 468
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 469
				if norm ~= nil and rk > 0 then -- 469
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 471
				end -- 471
				k = k + 1 -- 466
			end -- 466
		end -- 466
	else -- 466
		stTalents.ranks.vitality = s.talentVitality or 0 -- 476
		stTalents.ranks.focus = s.talentReload or 0 -- 477
		stTalents.ranks.guard = s.talentGuard or 0 -- 478
		stTalents.ranks.salvage = s.talentCraft or 0 -- 479
	end -- 479
	if s.talentOffers ~= nil then -- 479
		do -- 479
			k = 0 -- 482
			while k < #s.talentOffers do -- 482
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 483
				if norm ~= nil then -- 483
					local ____stTalents_offers_38 = stTalents.offers -- 483
					____stTalents_offers_38[#____stTalents_offers_38 + 1] = norm -- 485
				end -- 485
				k = k + 1 -- 482
			end -- 482
		end -- 482
	end -- 482
	storyRun.story.talents = stTalents -- 489
	current = idx -- 490
	clock:reset() -- 491
	if fe ~= nil then -- 491
		fe.screen = "play" -- 493
	end -- 493
	play = nil -- 495
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 496
	local cur = play -- 497
	if cur ~= nil then -- 497
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 497
			cur.cartAxle = s.cartAxle -- 500
			cur.cartDocked = s.cartDocked -- 501
		end -- 501
		if s.playerX ~= nil and s.playerX >= 0 then -- 501
			cur.player.x = math.max( -- 504
				cur.room.minX + 16, -- 504
				math.min(cur.room.maxX - 16, s.playerX) -- 504
			) -- 504
			cur.player.y = math.max(0, s.playerY or 0) -- 505
			if cur.room.key == "tower" and cur.player.y < TOWER_DESK.h then -- 505
				local deskLeft = cur.ox + TOWER_DESK.x -- 508
				local half = cur.player.w / 2 -- 509
				if cur.player.x + half > deskLeft and cur.player.x - half < deskLeft + TOWER_DESK.w then -- 509
					cur.player.x = deskLeft - half -- 511
				end -- 511
			end -- 511
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 511
				cur.player.depth = math.max( -- 515
					cur.room.depth.min, -- 515
					math.min(cur.room.depth.max, s.playerDepth) -- 515
				) -- 515
			end -- 515
			if cur.room.key == "village" then -- 515
				local p = cur.player -- 519
				for ____, wall in ipairs(CULVERT_WALLS) do -- 520
					local left = cur.ox + wall.x -- 521
					if p.x + p.w / 2 > left and p.x - p.w / 2 < left + wall.w and p.y < wall.y + wall.h and p.y + p.h > wall.y and overlapsDepth(p.depth, wall.depth, ACTOR_DEPTH_HALF) then -- 521
						p.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 525
						break -- 526
					end -- 526
				end -- 526
			end -- 526
		end -- 526
		if cur.room.key == "gate" and s.gateTick ~= nil and s.gateTick > 0 then -- 526
			cur.gateTick = s.gateTick -- 532
		end -- 532
		if cur.room.key == "village" then -- 532
			if s.hasBottle == true then -- 532
				cur.hasBottle = true -- 535
			end -- 535
			if s.villagePassed == true then -- 535
				cur.passed = true -- 536
			end -- 536
		end -- 536
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 536
			cur.phase = "prologue-wake" -- 545
		end -- 545
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 545
			cur.carryOn = true -- 549
			storyRun.story.carry = true -- 550
		end -- 550
	end -- 550
	return play -- 553
end -- 553
function flushProfile() -- 851
	local cur = play -- 852
	if cur ~= nil and cur.archiveDirty then -- 852
		cur.archiveDirty = false -- 854
		markProfilePending(profile) -- 855
	end -- 855
	local ok = flushSaveProfile() -- 857
	if not ok and cur ~= nil then -- 857
		cur.archiveDirty = true -- 859
	end -- 859
	return ok -- 861
end -- 861
function officialStartIndex() -- 865
	local mp = profile.museumPhase -- 866
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 867
	return inMuseum and roomIndexByKey("museum") or 0 -- 868
end -- 868
function roomIndexByKey(key) -- 871
	local i = 0 -- 872
	do -- 872
		i = 0 -- 873
		while i < #ROOMS do -- 873
			if ROOMS[i + 1].key == key then -- 873
				return i -- 875
			end -- 875
			i = i + 1 -- 873
		end -- 873
	end -- 873
	return 0 -- 878
end -- 878
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride) -- 881
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 881
		targetRun.story.route = "child" -- 886
		targetRun.story.settled = true -- 887
		targetRun.story.countTick = 1440 -- 888
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 888
		targetRun.story.route = "soldier" -- 891
		targetRun.story.settled = true -- 892
		targetRun.joined = true -- 893
		targetRun.story.handDone = true -- 894
		targetRun.story.tied = true -- 895
		local ____targetRun_story_75 = targetRun.story -- 896
		targetRun.story.maxHpAtGate = 3 -- 896
		____targetRun_story_75.hpAtGate = 3 -- 896
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 896
			targetRun.story.carry = true -- 898
		end -- 898
		if roomKey == "escort4" or roomKey == "escort5" then -- 898
			targetRun.inventory.wood = 2 -- 901
			targetRun.inventory.bell = 1 -- 902
		end -- 902
		if roomKey == "escort3" then -- 902
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 905
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 906
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 907
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 908
		end -- 908
	end -- 908
end -- 881
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute) -- 913
	if source == nil then -- 913
		source = "debug" -- 913
	end -- 913
	if fresh == nil then -- 913
		fresh = false -- 913
	end -- 913
	current = idx -- 914
	clock:reset() -- 915
	if fe ~= nil then -- 915
		fe.screen = "play" -- 917
	end -- 917
	play = nil -- 919
	if fresh or source == "chapter" or storyRun == nil then -- 919
		storyRun = createRun( -- 922
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 922
			source, -- 922
			profile -- 922
		) -- 922
		if fresh or source == "official" then -- 922
			autosaveRetryAt = 0 -- 924
			autosaveCooldown = 0 -- 925
			runPlaySeconds = 0 -- 926
			autosaveTimer = 0 -- 927
			lastAutosaveSig = "" -- 928
		end -- 928
		if source == "chapter" then -- 928
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 931
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute) -- 932
		end -- 932
	else -- 932
		storyRun.source = source -- 935
	end -- 935
	ensurePlay() -- 937
	local firstPlay = play -- 939
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 939
		firstPlay.phase = "prologue-wake" -- 942
	end -- 942
	flushProfile() -- 944
end -- 944
function applySize() -- 947
	if root == nil then -- 947
		return -- 949
	end -- 949
	root.size = Size(viewW, viewH) -- 951
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 952
	stageVp = computeStageViewport(viewW, viewH) -- 953
	if input ~= nil then -- 953
		input:setStageViewport(stageVp) -- 955
	end -- 955
	if fe ~= nil then -- 955
		fe:setStagePlacement(stageVp) -- 958
	end -- 958
end -- 958
function syncFrameAdapters(frameDt) -- 962
	if input == nil then -- 962
		return -- 964
	end -- 964
	local target = input.target -- 966
	if not target.supportsTouch and not target.supportsGamepad then -- 966
		return -- 968
	end -- 968
	local p = play -- 970
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 971
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 972
		p, -- 974
		stageVp.stageW, -- 974
		stageVp.stageH, -- 974
		input:isTouchMode() -- 974
	) or ({}) -- 974
	local isFs = false -- 977
	if target:canToggleFullscreen() then -- 977
		do -- 977
			local function ____catch() -- 977
				isFs = false -- 982
			end -- 982
			local ____try = pcall(function() -- 982
				isFs = App.fullScreen -- 980
			end) -- 980
			if not ____try then -- 980
				____catch() -- 980
			end -- 980
		end -- 980
	end -- 980
	local ____input_94 = input -- 985
	local ____input_syncFrame_95 = input.syncFrame -- 985
	local ____stageVp_87 = stageVp -- 986
	local ____temp_88 = fe ~= nil and fe.screen or "title" -- 988
	local ____storyRun_89 = storyRun -- 990
	local ____isPlayMode_78 -- 991
	if isPlayMode then -- 991
		____isPlayMode_78 = fe and fe.cam -- 991
	else -- 991
		____isPlayMode_78 = nil -- 991
	end -- 991
	local ____input_90 = input -- 992
	local ____temp_79 -- 993
	if fe ~= nil then -- 993
		____temp_79 = fe.contract:isAssistHintsEnabled() -- 993
	else -- 993
		____temp_79 = true -- 993
	end -- 993
	local ____temp_80 -- 994
	if fe ~= nil then -- 994
		____temp_80 = fe.audio:isAllMuted() -- 994
	else -- 994
		____temp_80 = false -- 994
	end -- 994
	local ____isFs_91 = isFs -- 995
	local ____storyTalentBoxes_92 = storyTalentBoxes -- 996
	local ____temp_81 -- 997
	if p and fe then -- 997
		____temp_81 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 997
	else -- 997
		____temp_81 = nil -- 997
	end -- 997
	local ____temp_93 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 998
	local ____temp_86 = fe and fe.roguelikeUi:isLedgerOpen() -- 999
	if ____temp_86 == nil then -- 999
		____temp_86 = false -- 999
	end -- 999
	____input_syncFrame_95(____input_94, { -- 985
		viewport = ____stageVp_87, -- 986
		mode = 1, -- 987
		screen = ____temp_88, -- 988
		play = p, -- 989
		run = ____storyRun_89, -- 990
		cam = ____isPlayMode_78, -- 991
		input = ____input_90, -- 992
		assistHintsEnabled = ____temp_79, -- 993
		isMuted = ____temp_80, -- 994
		isFullscreen = ____isFs_91, -- 995
		storyTalentBoxes = ____storyTalentBoxes_92, -- 996
		escortDeathBoxes = ____temp_81, -- 997
		ledgerBox = ____temp_93, -- 998
		ledgerOpen = ____temp_86, -- 999
		dt = frameDt -- 1000
	}) -- 1000
end -- 1000
function renderTouchOverlay() -- 1004
	if input ~= nil then -- 1004
		input:renderOverlay() -- 1005
	end -- 1005
end -- 1005
function tick(frameDt) -- 1008
	appClock = appClock + math.min( -- 1009
		0.05, -- 1009
		math.max(0, frameDt) -- 1009
	) -- 1009
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1010
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1011
	if w ~= viewW or h ~= viewH then -- 1011
		viewW = w -- 1013
		viewH = h -- 1014
		applySize() -- 1015
	end -- 1015
	if input == nil then -- 1015
		return -- 1018
	end -- 1018
	syncFrameAdapters(frameDt) -- 1020
	input:update(frameDt) -- 1021
	if input.userInteracted then -- 1021
		onFirstUserGesture() -- 1024
	end -- 1024
	if pendingWinSizeSaveTimer > 0 then -- 1024
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1027
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1027
			do -- 1027
				pcall(function() -- 1027
					if not App.fullScreen then -- 1027
						local ws = App.winSize -- 1031
						if ws.width >= 640 and ws.height >= 360 then -- 1031
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1033
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1034
							saveControlSettings(input.settings) -- 1035
						end -- 1035
					end -- 1035
				end) -- 1035
			end -- 1035
		end -- 1035
	end -- 1035
	if input.muteTogglePressed and fe ~= nil then -- 1035
		input.muteTogglePressed = false -- 1044
		local muted = fe.audio:toggleAllMuted() -- 1045
		input.settings.muted = muted -- 1046
		saveControlSettings(input.settings) -- 1047
	end -- 1047
	if input.fullscreenTogglePressed then -- 1047
		input.fullscreenTogglePressed = false -- 1050
		toggleFullscreen() -- 1051
	end -- 1051
	syncPowerMode() -- 1053
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1053
		startupNoticeShown = true -- 1055
		local rel = getReleaseConfig() -- 1056
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1056
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1058
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1058
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1060
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1060
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1062
		end -- 1062
	end -- 1062
	if input.artifactTogglePressed then -- 1062
		input.artifactTogglePressed = false -- 1066
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1066
			play:toggleArtifactWeapon() -- 1069
		end -- 1069
	end -- 1069
	if input.bottleCanceled and play ~= nil then -- 1069
		input.bottleCanceled = false -- 1073
		play:cancelBottleAim(input) -- 1074
	end -- 1074
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1074
		if fe:canPickStoryTalent(play) then -- 1074
			play:chooseTalent(input.pickRoom - 1) -- 1081
		end -- 1081
	end -- 1081
	input.pickRoom = 0 -- 1084
	tickFrontend(frameDt) -- 1085
	renderTouchOverlay() -- 1086
end -- 1086
function registerPlay() -- 1090
	local reg = _G.package.loaded -- 1091
	reg["watch.play"] = play -- 1092
	reg["watch.room"] = ROOMS[current + 1].key -- 1093
end -- 1093
function ensurePlay(resume) -- 1097
	if storyRun == nil then -- 1097
		storyRun = createRun(20261124, "debug", profile) -- 1101
	end -- 1101
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1103
	registerPlay() -- 1104
	clock:reset() -- 1105
	if fe ~= nil then -- 1105
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1107
	end -- 1107
end -- 1107
function applyRoomTransition(p) -- 1112
	if p.wantRoom == "" then -- 1112
		return false -- 1114
	end -- 1114
	local key = p.wantRoom -- 1116
	p.wantRoom = "" -- 1117
	local idx = -1 -- 1118
	local j = 0 -- 1119
	do -- 1119
		j = 0 -- 1120
		while j < #ROOMS do -- 1120
			if ROOMS[j + 1].key == key then -- 1120
				idx = j -- 1122
			end -- 1122
			j = j + 1 -- 1120
		end -- 1120
	end -- 1120
	if idx < 0 then -- 1120
		return false -- 1126
	end -- 1126
	flushProfile() -- 1131
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart() then -- 1131
		p.restartStory = false -- 1133
		if fe ~= nil then -- 1133
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1135
			fe.screen = "epilogue" -- 1136
		end -- 1136
		if input ~= nil then -- 1136
			input:clearTransient(true) -- 1138
		end -- 1138
		return true -- 1139
	end -- 1139
	local leaving = p:drainEvents() -- 1141
	if p.restartStory then -- 1141
		local nextSource = storyRun and storyRun.source or "debug" -- 1143
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1144
		storyRun = createRun(nextSeed, nextSource, profile) -- 1145
	end -- 1145
	current = idx -- 1147
	ensurePlay() -- 1148
	local fresh = play -- 1149
	if fresh ~= nil then -- 1149
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1149
			fresh.phase = "prologue-wake" -- 1152
		end -- 1152
		fresh:adoptEvents(leaving) -- 1154
	end -- 1154
	if not p.restartStory then -- 1154
		saveCurrentSession() -- 1157
	end -- 1157
	clock:reset() -- 1159
	return true -- 1160
end -- 1160
function tickFrontend(frameDt) -- 1163
	if fe == nil or input == nil then -- 1163
		return -- 1165
	end -- 1165
	if fe.screen ~= "play" then -- 1165
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1170
		input:consumeEdges() -- 1171
		if act.type == "splashDone" then -- 1171
			fe.menus:resetInput() -- 1173
			fe.screen = "title" -- 1174
		elseif act.type == "continue" then -- 1174
			if continueOfficialStory() == nil then -- 1174
				fe:showToast("读取存档失败", 2.2) -- 1177
			end -- 1177
		elseif act.type == "start" or act.type == "replayStory" then -- 1177
			if clearSessionForRestart() then -- 1177
				enterPlayRoom( -- 1180
					officialStartIndex(), -- 1180
					"official", -- 1180
					true -- 1180
				) -- 1180
			end -- 1180
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1180
			enterPlayRoom( -- 1182
				act.roomIndex, -- 1182
				"chapter", -- 1182
				false, -- 1182
				nil, -- 1182
				act.route -- 1182
			) -- 1182
		elseif act.type == "openChapters" then -- 1182
			fe.menus:openChapters() -- 1184
			fe.screen = "chapters" -- 1185
		elseif act.type == "openControls" then -- 1185
			fe.menus:resetInput() -- 1187
			fe.screen = "controls" -- 1188
		elseif act.type == "openSaves" then -- 1188
			fe.menus:openSaves(false) -- 1190
			fe.screen = "saves" -- 1191
		elseif act.type == "openSettings" then -- 1191
			fe.menus:openSettings() -- 1193
			fe.screen = "settings" -- 1194
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1194
			if loadOfficialSlot(act.slot) ~= nil then -- 1194
				fe:showToast( -- 1197
					"已读取" .. slotDisplayName(act.slot), -- 1197
					2 -- 1197
				) -- 1197
			else -- 1197
				fe:showToast("读取存档失败", 2.2) -- 1199
			end -- 1199
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1199
			deleteSaveSlotById(act.slot) -- 1202
		elseif act.type == "openHistory" then -- 1202
			fe.menus:openHistory(true) -- 1204
			fe.screen = "history" -- 1205
		elseif act.type == "backEpilogue" then -- 1205
			fe.menus:resetInput() -- 1207
			fe.screen = "epilogue" -- 1208
		elseif act.type == "backTitle" then -- 1208
			fe.menus:resetInput() -- 1210
			fe.screen = "title" -- 1211
		elseif act.type == "backPause" then -- 1211
			fe.menus:resetInput() -- 1213
			fe.screen = "play" -- 1214
		elseif act.type == "quit" then -- 1214
			quitGame() -- 1216
		end -- 1216
		return -- 1218
	end -- 1218
	if play == nil then -- 1218
		ensurePlay() -- 1223
	end -- 1223
	if play == nil then -- 1223
		return -- 1226
	end -- 1226
	local p = play -- 1228
	p.aimX = input.mx -- 1230
	p.aimY = input.my -- 1231
	local zoneTap = input.touchZoneTap -- 1233
	if zoneTap ~= "ledger:toggle" then -- 1233
		input.touchZoneTap = "" -- 1234
	end -- 1234
	if not p.paused and p.escortFailed then -- 1234
		local deathAction = "" -- 1238
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1238
			deathAction = "retry" -- 1240
		elseif zoneTap == "escort:title" then -- 1240
			deathAction = "title" -- 1242
		else -- 1242
			if input.navLeft or input.navPrevTab then -- 1242
				fe.roguelikeUi.deathSelected = 0 -- 1245
			elseif input.navRight or input.navNextTab then -- 1245
				fe.roguelikeUi.deathSelected = 1 -- 1247
			end -- 1247
			if input.pause.pressed or input.navBack then -- 1247
				deathAction = "title" -- 1250
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1250
				deathAction = "retry" -- 1252
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1252
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1254
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1254
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1257
			end -- 1257
		end -- 1257
		if deathAction == "retry" then -- 1257
			input:consumeEdges() -- 1261
			p:confirmEscortRestart() -- 1262
			applyRoomTransition(p) -- 1263
			return -- 1264
		end -- 1264
		if deathAction == "title" then -- 1264
			input:consumeEdges() -- 1267
			fe.audio:stopRoomTransient() -- 1268
			fe.menus:resetInput() -- 1269
			fe.screen = "title" -- 1270
			input:clearTransient(true) -- 1271
			return -- 1272
		end -- 1272
		input.pause.pressed = false -- 1274
		input.retry.pressed = false -- 1275
		input.fire.pressed = false -- 1276
	end -- 1276
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1276
		clock:reset() -- 1280
		fe:renderPlay( -- 1281
			frameDt, -- 1281
			p, -- 1281
			input, -- 1281
			stageVp.stageW, -- 1281
			stageVp.stageH -- 1281
		) -- 1281
		input:consumeEdges() -- 1282
		return -- 1283
	end -- 1283
	local offers = p:getStoryTalentOffers() -- 1286
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1286
		if fe.hud.talentSelected >= #offers then -- 1286
			fe.hud.talentSelected = 0 -- 1289
		end -- 1289
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1289
			local idx = __TS__ParseInt( -- 1292
				string.sub(zoneTap, 8), -- 1292
				10 -- 1292
			) -- 1292
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1292
				fe.hud.talentSelected = idx -- 1294
				input.fire.pressed = false -- 1295
			end -- 1295
		else -- 1295
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1298
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1301
			if totalDelta ~= 0 then -- 1301
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1303
				input.talentDelta = 0 -- 1304
			end -- 1304
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1304
				p:chooseTalent(fe.hud.talentSelected) -- 1307
				input.talentConfirm = false -- 1308
				input.fire.pressed = false -- 1309
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1309
				input.fire.pressed = false -- 1312
			end -- 1312
		end -- 1312
	end -- 1312
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1312
		if input.navConfirm then -- 1312
			input.interact.pressed = true -- 1320
		end -- 1320
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1322
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1322
			flushProfile() -- 1324
			if p.run.source == "official" and hasSessionSave() then -- 1324
				clearSession() -- 1326
				fe.menus:refreshSaveSlots() -- 1327
			end -- 1327
			fe.audio:stopRoomTransient() -- 1329
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1330
			fe.screen = "epilogue" -- 1334
			input:clearTransient(true) -- 1335
			input:consumeEdges() -- 1336
			return -- 1337
		end -- 1337
	end -- 1337
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1337
		p:closeCraftBench() -- 1342
		input:consumeEdges() -- 1343
		return -- 1344
	end -- 1344
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1344
		input.pause.pressed = true -- 1347
		input.fire.pressed = false -- 1348
		input.fire.held = false -- 1349
		input.uiPressed = false -- 1350
	end -- 1350
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1350
		p.paused = true -- 1353
		p:cancelBottleAim(input) -- 1354
		saveCurrentSession() -- 1355
		fe.menus:openPause() -- 1356
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1357
		input:clearTransient(true) -- 1358
		input:consumeEdges() -- 1359
	end -- 1359
	if p.paused then -- 1359
		clock:reset() -- 1364
		local pauseAct = fe:renderPlay( -- 1365
			frameDt, -- 1365
			p, -- 1365
			input, -- 1365
			stageVp.stageW, -- 1365
			stageVp.stageH -- 1365
		) -- 1365
		input:consumeEdges() -- 1366
		if pauseAct.type == "resume" then -- 1366
			p.paused = false -- 1368
		elseif pauseAct.type == "retry" then -- 1368
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1368
				p:restartEscortRun() -- 1371
				applyRoomTransition(p) -- 1372
			else -- 1372
				ensurePlay({checkpoint = p.checkpoint}) -- 1374
			end -- 1374
		elseif pauseAct.type == "openChapters" then -- 1374
			fe.audio:stopRoomTransient() -- 1377
			fe.audio:setPaused(false) -- 1378
			fe.menus:openChapters(current) -- 1379
			fe.screen = "chapters" -- 1380
		elseif pauseAct.type == "toggleFullscreen" then -- 1380
			toggleFullscreen() -- 1382
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1382
			saveToManualSlot(pauseAct.slot) -- 1384
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1384
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1384
				fe:showToast( -- 1387
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1387
					2 -- 1387
				) -- 1387
			else -- 1387
				fe:showToast("读取存档失败", 2.2) -- 1389
			end -- 1389
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1389
			deleteSaveSlotById(pauseAct.slot) -- 1392
		elseif pauseAct.type == "quit" then -- 1392
			quitGame() -- 1394
		elseif pauseAct.type == "toTitle" then -- 1394
			saveCurrentSession() -- 1396
			fe.menus:resetInput() -- 1397
			fe.screen = "title" -- 1398
		end -- 1398
		return -- 1400
	end -- 1400
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1403
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1404
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1404
		input:consumeEdges() -- 1407
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1407
			p:restartEscortRun() -- 1410
			applyRoomTransition(p) -- 1411
		else -- 1411
			ensurePlay({checkpoint = p.checkpoint}) -- 1414
		end -- 1414
		return -- 1416
	end -- 1416
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1419
	if worldPromptClick == "tap" then -- 1419
		input.interact.pressed = true -- 1421
		input.interact.held = true -- 1422
		input.frameInteractPressed = true -- 1423
		input.fire.pressed = false -- 1424
		input.fire.held = false -- 1425
	elseif worldPromptClick == "hold" then -- 1425
		if input.uiPressed or input.fire.pressed then -- 1425
			input.interact.pressed = true -- 1428
			input.frameInteractPressed = true -- 1429
		end -- 1429
		input.interact.held = true -- 1431
		input.fire.pressed = false -- 1432
		input.fire.held = false -- 1433
	end -- 1433
	local steps = clock:advance(frameDt) -- 1436
	local i = 0 -- 1437
	do -- 1437
		i = 0 -- 1438
		while i < steps do -- 1438
			input:beginStep(i == 0) -- 1439
			p:update(STEP, input) -- 1440
			input:endStep() -- 1441
			if p.wantRoom ~= "" then -- 1441
				break -- 1443
			end -- 1443
			i = i + 1 -- 1438
		end -- 1438
	end -- 1438
	if applyRoomTransition(p) then -- 1438
		return -- 1449
	end -- 1449
	flushProfile() -- 1453
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1453
		runPlaySeconds = runPlaySeconds + math.min( -- 1455
			0.1, -- 1455
			math.max(0, frameDt) -- 1455
		) -- 1455
		autosaveTimer = autosaveTimer + math.min( -- 1456
			0.1, -- 1456
			math.max(0, frameDt) -- 1456
		) -- 1456
		if autosaveCooldown > 0 then -- 1456
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1458
		end -- 1458
	end -- 1458
	if p.run.finished and p.run.source == "official" and hasSessionSave() then -- 1458
		clearSession() -- 1462
		fe.menus:refreshSaveSlots() -- 1463
	elseif p.sessionDirty then -- 1463
		if appClock >= autosaveRetryAt then -- 1463
			saveCurrentSession() -- 1465
		end -- 1465
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1465
		local sig = sessionMilestoneSignature(p) -- 1467
		if lastAutosaveSig == "" then -- 1467
			lastAutosaveSig = sig -- 1469
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1469
			saveCurrentSession() -- 1471
		end -- 1471
	end -- 1471
	fe:renderPlay( -- 1474
		frameDt, -- 1474
		p, -- 1474
		input, -- 1474
		stageVp.stageW, -- 1474
		stageVp.stageH -- 1474
	) -- 1474
end -- 1474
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
lastAutosaveSig = "" -- 52
windowFocused = true -- 53
pendingWinSizeSaveTimer = -1 -- 55
startupNoticeShown = false -- 56
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 57
local function isReleaseBuild() -- 63
	return isReleaseMode() -- 64
end -- 63
local function handleBackButton() -- 153
	if fe == nil then -- 153
		return -- 155
	end -- 155
	if fe.screen == "splash" then -- 155
		fe.menus:resetSplash() -- 158
		fe.screen = "title" -- 159
		fe.menus:resetInput() -- 160
		return -- 161
	end -- 161
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 161
		fe.menus:triggerBack() -- 164
		return -- 165
	end -- 165
	if fe.screen == "title" then -- 165
		if not canQuitApp() then -- 165
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 169
			return -- 170
		end -- 170
		if appClock - lastBackPressClock <= 2 then -- 170
			quitGame() -- 173
		else -- 173
			lastBackPressClock = appClock -- 175
			fe:showToast("再按一次返回退出游戏", 2) -- 176
		end -- 176
		return -- 178
	end -- 178
	if fe.screen == "play" and play ~= nil then -- 178
		if play.escortFailed then -- 178
			fe.audio:stopRoomTransient() -- 182
			fe.menus:resetInput() -- 183
			fe.screen = "title" -- 184
			if input ~= nil then -- 184
				input:clearTransient(true) -- 185
			end -- 185
			return -- 186
		end -- 186
		if fe.roguelikeUi:isLedgerOpen() then -- 186
			fe.roguelikeUi:closeLedger() -- 189
			return -- 190
		end -- 190
		if play.paused then -- 190
			fe.menus:triggerBack() -- 193
			return -- 194
		end -- 194
		if play.craftBench.active then -- 194
			play:closeCraftBench() -- 197
			return -- 198
		end -- 198
		play.paused = true -- 200
		play:cancelBottleAim(input) -- 201
		saveCurrentSession() -- 202
		fe.menus:openPause() -- 203
		if input ~= nil then -- 203
			input:clearTransient(true) -- 204
		end -- 204
	end -- 204
end -- 153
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
			play:cancelBottleAim(input) -- 238
			local saved = saveCurrentSession() -- 239
			fe.menus:openPause() -- 240
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 241
			if input ~= nil then -- 241
				input:clearTransient(true) -- 242
			end -- 242
			syncPowerMode() -- 243
			fe:showToast( -- 244
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 244
				3 -- 244
			) -- 244
			return -- 245
		end -- 245
		fe.menus:focusQuit("play") -- 247
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 248
		fe:showToast( -- 249
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 249
			2.6 -- 249
		) -- 249
		return -- 250
	end -- 250
	if fe.screen == "title" then -- 250
		fe.menus:focusQuit("title") -- 253
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 254
		fe:showToast( -- 255
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 255
			2.6 -- 255
		) -- 255
		return -- 256
	end -- 256
	fe.screen = "title" -- 258
	fe.menus:focusQuit("title") -- 259
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 260
	fe:showToast( -- 261
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 261
		2.6 -- 261
	) -- 261
end -- 213
function ____exports.start(parent, _initialMode, startScreen) -- 556
	if _initialMode == nil then -- 556
		_initialMode = 1 -- 556
	end -- 556
	if startScreen == nil then -- 556
		startScreen = "title" -- 556
	end -- 556
	root = parent -- 557
	local loaded = loadSave() -- 561
	profile = loaded.state -- 562
	profileStatus = loaded.status -- 563
	profileDetail = loaded.detail -- 564
	fe = __TS__New(WatchFrontend, parent) -- 565
	fe.screen = startScreen -- 566
	if startScreen == "splash" then -- 566
		fe.menus:resetSplash() -- 568
	end -- 568
	fe.menus:refreshSaveSlots() -- 570
	fe:setVisible(true) -- 571
	input = __TS__New(Input) -- 573
	fe.audio:applyUserVolumes(input.settings) -- 574
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 575
	if input.settings.muted then -- 575
		fe.audio:setAllMuted(true) -- 577
	end -- 577
	fe.menus.onToggleFullscreen = function() -- 579
		toggleFullscreen() -- 580
	end -- 579
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 579
		do -- 579
			pcall(function() -- 579
				if input.settings.fullscreen then -- 579
					if not App.fullScreen then -- 579
						App.fullScreen = true -- 587
					end -- 587
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 587
					local curSize = App.winSize -- 590
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 590
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 593
					end -- 593
				end -- 593
			end) -- 593
		end -- 593
	end -- 593
	windowFocused = true -- 600
	lastAppliedIdle = nil -- 601
	startupNoticeShown = false -- 602
	syncPowerMode() -- 603
	input:attach( -- 604
		parent, -- 604
		{ -- 604
			onFirstUserGesture = function() -- 605
				onFirstUserGesture() -- 606
				if input ~= nil then -- 606
					input:markKeyboardActivity() -- 607
				end -- 607
			end, -- 605
			onToggleFullscreen = function() -- 609
				toggleFullscreen() -- 610
			end, -- 609
			onKeyDownEvent = function(____, key) -- 612
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 612
					if key == "1" or key == "2" or key == "3" then -- 612
						if input ~= nil then -- 612
							input:requestPickRoom(__TS__Number(key)) -- 615
						end -- 615
						return -- 616
					end -- 616
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 616
						play:toggleArtifactWeapon() -- 619
						return -- 620
					end -- 620
				end -- 620
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 623
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 623
					fe.menus:onKeyEvent(key) -- 625
				end -- 625
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 625
					if key == "E" then -- 625
						input.interact.pressed = true -- 629
					elseif key == "Space" then -- 629
						input.jump.pressed = true -- 631
					elseif key == "Escape" then -- 631
						input.pause.pressed = true -- 633
					end -- 633
				end -- 633
			end -- 612
		} -- 612
	) -- 612
	parent:gslot( -- 640
		"AppChange", -- 640
		function(settingName) -- 640
			if input == nil or not isDesktopNative() then -- 640
				return -- 642
			end -- 642
			if settingName == "FullScreen" then -- 642
				do -- 642
					pcall(function() -- 642
						input.settings.fullscreen = App.fullScreen -- 646
						saveControlSettings(input.settings) -- 647
					end) -- 647
				end -- 647
			elseif settingName == "Size" then -- 647
				pendingWinSizeSaveTimer = 0.45 -- 652
			end -- 652
		end -- 640
	) -- 640
	parent:gslot( -- 657
		"AppEvent", -- 657
		function(eventType, payload) -- 657
			if eventType == "BackButton" then -- 657
				handleBackButton() -- 659
				return -- 660
			end -- 660
			if eventType == "WindowClose" then -- 660
				handleWindowClose(type(payload) == "number" and payload or nil) -- 663
				return -- 664
			end -- 664
			if eventType == "Quit" or eventType == "Shutdown" then -- 664
				flushProfile() -- 667
				saveCurrentSession() -- 668
				if input ~= nil then -- 668
					input:clearTransient(false) -- 669
				end -- 669
				return -- 670
			end -- 670
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 670
				windowFocused = false -- 673
				flushProfile() -- 674
				saveCurrentSession() -- 675
				if input ~= nil then -- 675
					input:clearTransient(true) -- 676
				end -- 676
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 676
					play.paused = true -- 678
					play:cancelBottleAim(input) -- 679
					fe.menus:openPause() -- 680
				end -- 680
				if fe ~= nil then -- 680
					fe.audio:setPaused(true) -- 683
				end -- 683
				syncPowerMode() -- 685
				return -- 686
			end -- 686
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 686
				windowFocused = true -- 689
				if fe ~= nil then -- 689
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 691
					fe.audio:setPaused(paused) -- 692
				end -- 692
				syncPowerMode() -- 694
			end -- 694
		end -- 657
	) -- 657
	viewW = View.size.width -- 698
	viewH = View.size.height -- 699
	applySize() -- 700
	local reg = _G.package.loaded -- 703
	reg["watch.input"] = input -- 704
	reg["watch.touch"] = input:getTouchRouter() -- 705
	reg["watch.gamepad"] = input:getGamepadRouter() -- 706
	reg["watch.fe"] = { -- 707
		setScreen = function(sc) -- 708
			if fe == nil then -- 708
				return -- 710
			end -- 710
			clock:reset() -- 712
			fe.screen = sc -- 713
			if sc == "splash" then -- 713
				fe.menus:resetSplash() -- 715
			elseif sc == "chapters" then -- 715
				fe.menus:openChapters() -- 717
			elseif sc == "epilogue" then -- 717
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 719
			elseif sc == "history" then -- 719
				fe.menus:openHistory(false) -- 724
			else -- 724
				fe.menus:resetInput() -- 726
			end -- 726
			if sc == "play" then -- 726
				ensurePlay() -- 729
			end -- 729
		end, -- 708
		jumpRoom = function(keyOrIdx) -- 732
			local idx = -1 -- 733
			if type(keyOrIdx) == "number" then -- 733
				idx = keyOrIdx -- 735
			else -- 735
				local k = 0 -- 737
				do -- 737
					k = 0 -- 738
					while k < #ROOMS do -- 738
						if ROOMS[k + 1].key == keyOrIdx then -- 738
							idx = k -- 740
						end -- 740
						k = k + 1 -- 738
					end -- 738
				end -- 738
			end -- 738
			if idx >= 0 and idx < #ROOMS then -- 738
				enterPlayRoom(idx, "debug") -- 745
			end -- 745
		end, -- 732
		getPlay = function() return play end, -- 748
		getFrontend = function() return fe end, -- 749
		startStory = function(seed) -- 751
			enterPlayRoom( -- 752
				officialStartIndex(), -- 752
				"official", -- 752
				true, -- 752
				seed -- 752
			) -- 752
			return play -- 753
		end, -- 751
		previewChapter = function(idx, routeOrSeed, seed) -- 756
			enterPlayRoom( -- 757
				idx, -- 757
				"chapter", -- 757
				false, -- 757
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 757
				type(routeOrSeed) == "string" and routeOrSeed or nil -- 758
			) -- 758
			return play -- 759
		end, -- 756
		getStoryRun = function() return storyRun end, -- 761
		getProfilePending = function() return profilePending() end, -- 762
		flushProfileNow = function() return flushProfile() end, -- 763
		getProfile = function() return profile end, -- 765
		getProfileStatus = function() return profileStatus end, -- 766
		getProfileDetail = function() return profileDetail end, -- 767
		useTestSave = function(name) -- 768
			setSaveFile(name) -- 769
			setSessionFile(name == "" and "" or name .. ".session") -- 770
			clearProfilePending() -- 771
			local loaded = loadSave() -- 772
			profile = loaded.state -- 773
			profileStatus = loaded.status -- 774
			profileDetail = loaded.detail -- 775
			if fe ~= nil then -- 775
				fe.menus:refreshSaveSlots() -- 776
			end -- 776
		end, -- 768
		useTestSession = function(name) -- 778
			setSessionFile(name) -- 779
			if fe ~= nil then -- 779
				fe.menus:refreshSaveSlots() -- 780
			end -- 780
		end, -- 778
		getSessionFile = getSessionFile, -- 782
		hasSessionSave = hasSessionSave, -- 783
		saveSessionNow = function() return saveCurrentSession() end, -- 784
		clearSessionNow = function() -- 785
			local ok = clearSession() -- 786
			if fe ~= nil then -- 786
				fe.menus:refreshSaveSlots() -- 787
			end -- 787
			return ok -- 788
		end, -- 785
		continueStory = function() return continueOfficialStory() end, -- 790
		listSaveSlots = function() return listSaveSlots() end, -- 791
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 792
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 793
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 794
		canSaveSession = function() return canSaveSession() end, -- 795
		saveNow = function() return saveSave(profile) end, -- 796
		getSaveFile = getSaveFile, -- 797
		isRelease = function() return isReleaseBuild() end, -- 798
		getReleaseVersion = function() -- 799
			local ____opt_55 = getReleaseConfig() -- 799
			return ____opt_55 and ____opt_55.version or "dev" -- 799
		end, -- 799
		toggleFullscreen = function() return toggleFullscreen() end, -- 800
		quitGame = function() return quitGame() end, -- 801
		handleBackButton = function() return handleBackButton() end, -- 802
		getViewport = function() return stageVp end, -- 803
		getTargetId = function() return getActiveTarget().id end, -- 804
		getTouchController = function() return input and input:getTouchControls() end, -- 805
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 806
		getGamepad = function() return input and input:getGamepadRouter() end, -- 807
		setGamepadSim = function(state) -- 808
			if input ~= nil then -- 808
				input:setGamepadSim(state) -- 809
			end -- 809
		end, -- 808
		injectTouch = function(phase, id, x, y, fromMouse) -- 811
			if input ~= nil then -- 811
				input:injectTouch( -- 812
					phase, -- 812
					id, -- 812
					x, -- 812
					y, -- 812
					fromMouse -- 812
				) -- 812
			end -- 812
		end, -- 811
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 814
		setInputMode = function(m) -- 815
			if input ~= nil then -- 815
				input:setInputMode(m) -- 816
			end -- 816
		end, -- 815
		setModePref = function(pref) -- 818
			if input ~= nil then -- 818
				input:setModePref(pref) -- 819
			end -- 819
		end, -- 818
		applyViewportForTest = function(w, h) -- 821
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 821
				testViewportOverride = {w = w, h = h} -- 823
				viewW = w -- 824
				viewH = h -- 825
			else -- 825
				testViewportOverride = nil -- 827
				viewW = View.size.width -- 828
				viewH = View.size.height -- 829
			end -- 829
			applySize() -- 831
			return stageVp -- 832
		end, -- 821
		getToast = function() return fe and fe:getToastText() or "" end -- 834
	} -- 834
	if startScreen == "play" then -- 834
		ensurePlay() -- 838
	end -- 838
	parent:schedule(function(frameDt) -- 841
		tick(frameDt) -- 842
		return false -- 843
	end) -- 841
end -- 556
return ____exports -- 556