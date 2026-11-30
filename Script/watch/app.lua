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
function clearSessionForRestart(profileSaved) -- 278
	if profileSaved == nil then -- 278
		profileSaved = flushProfile() -- 278
	end -- 278
	if not profileSaved then -- 278
		if fe ~= nil then -- 278
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 280
		end -- 280
		return false -- 281
	end -- 281
	if not clearSession() then -- 281
		if fe ~= nil then -- 281
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 284
		end -- 284
		return false -- 285
	end -- 285
	if fe ~= nil then -- 285
		fe.menus:refreshSaveSlots() -- 287
	end -- 287
	return true -- 288
end -- 288
function exportSessionWithMeta() -- 291
	if play == nil then -- 291
		return nil -- 293
	end -- 293
	local snap = play:exportSession() -- 295
	snap.savedAt = nowUnixSeconds() -- 296
	snap.playSeconds = math.max( -- 297
		0, -- 297
		math.floor(runPlaySeconds) -- 297
	) -- 297
	return snap -- 298
end -- 298
function sessionMilestoneSignature(p) -- 301
	local inv = p.run.inventory -- 302
	local takenCount = 0 -- 303
	for k in pairs(p.run.taken) do -- 304
		if p.run.taken[k] == true then -- 304
			takenCount = takenCount + 1 -- 305
		end -- 305
	end -- 305
	local segCount = 0 -- 307
	for k in pairs(p.run.story.segments) do -- 308
		if p.run.story.segments[k] == true then -- 308
			segCount = segCount + 1 -- 309
		end -- 309
	end -- 309
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 311
end -- 311
function saveCurrentSession() -- 324
	if not canSaveSession() or play == nil then -- 324
		return false -- 326
	end -- 326
	local snap = exportSessionWithMeta() -- 328
	if snap == nil then -- 328
		return false -- 330
	end -- 330
	local ok = saveSession(snap) -- 332
	play.sessionDirty = not ok -- 333
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 334
	if ok then -- 334
		autosaveTimer = 0 -- 336
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 337
		lastAutosaveSig = sessionMilestoneSignature(play) -- 338
	end -- 338
	if fe ~= nil then -- 338
		fe.menus:refreshSaveSlots() -- 340
	end -- 340
	return ok -- 341
end -- 341
function saveToManualSlot(slot) -- 344
	if not canSaveSession() or play == nil then -- 344
		if fe ~= nil then -- 344
			fe:showToast("当前段落无法手动存档", 2) -- 346
		end -- 346
		return false -- 347
	end -- 347
	local snap = exportSessionWithMeta() -- 349
	if snap == nil then -- 349
		return false -- 351
	end -- 351
	local ok = saveSlot(slot, snap) -- 353
	if fe ~= nil then -- 353
		fe.menus:refreshSaveSlots() -- 354
	end -- 354
	if ok then -- 354
		if fe ~= nil then -- 354
			fe:showToast( -- 356
				"已保存至" .. slotDisplayName(slot), -- 356
				2 -- 356
			) -- 356
		end -- 356
	else -- 356
		if fe ~= nil then -- 356
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 358
		end -- 358
	end -- 358
	return ok -- 360
end -- 360
function deleteSaveSlotById(slot) -- 363
	local ok = deleteSlot(slot) -- 364
	if fe ~= nil then -- 364
		fe.menus:refreshSaveSlots() -- 365
	end -- 365
	if fe ~= nil then -- 365
		fe:showToast( -- 366
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 366
			2 -- 366
		) -- 366
	end -- 366
	return ok -- 367
end -- 367
function continueOfficialStory() -- 370
	return loadOfficialSlot("auto") -- 371
end -- 371
function loadOfficialSlot(slot) -- 374
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 374
		play:confirmEscortRestart() -- 377
		applyRoomTransition(play) -- 378
		if fe ~= nil then -- 378
			fe.screen = "play" -- 379
		end -- 379
		return play -- 380
	end -- 380
	local res = loadSlot(slot) -- 382
	if res.status ~= "ok" or res.state == nil then -- 382
		if fe ~= nil then -- 382
			fe.menus:refreshSaveSlots() -- 384
		end -- 384
		return nil -- 385
	end -- 385
	local s = res.state -- 387
	local idx = roomIndexByKey(s.roomKey) -- 388
	if ROOMS[idx + 1].key ~= s.roomKey then -- 388
		return nil -- 390
	end -- 390
	autosaveRetryAt = 0 -- 392
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 393
	autosaveTimer = 0 -- 394
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 395
	lastAutosaveSig = "" -- 396
	storyRun = createRun(s.seed, "official", profile) -- 397
	storyRun.checkpoint = s.checkpoint -- 398
	storyRun.story.route = s.route -- 399
	storyRun.story.hp = s.hp -- 400
	storyRun.story.maxHp = s.maxHp -- 401
	storyRun.story.hpAtGate = s.hpAtGate -- 402
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 403
	storyRun.story.settled = s.settled -- 404
	storyRun.story.phase = s.phase -- 405
	storyRun.story.countTick = s.countTick -- 406
	storyRun.story.phaseTick = s.phaseTick -- 407
	storyRun.story.handTicks = s.handTicks -- 408
	storyRun.story.handDone = s.handDone -- 409
	storyRun.story.lineSaid = s.lineSaid -- 410
	storyRun.story.tied = s.tied -- 411
	storyRun.story.carry = s.carry -- 412
	storyRun.story.escortDone = s.escortDone -- 413
	storyRun.story.craftedWeapon = s.craftedWeapon -- 414
	storyRun.story.equippedWeapon = s.equippedWeapon -- 415
	storyRun.inventory.wood = s.wood -- 416
	storyRun.inventory.bell = s.bell -- 417
	storyRun.inventory.scrap = s.scrap -- 418
	storyRun.inventory.wedge = s.wedge -- 419
	storyRun.inventory.ammo = s.ammo -- 420
	storyRun.inventory.shield = s.shield -- 421
	storyRun.inventory.pass = s.pass -- 422
	storyRun.inventory.quickbelt = s.quickbelt -- 423
	local k = 0 -- 424
	do -- 424
		k = 0 -- 425
		while k < #s.taken do -- 425
			storyRun.taken[s.taken[k + 1]] = true -- 426
			k = k + 1 -- 425
		end -- 425
	end -- 425
	do -- 425
		k = 0 -- 428
		while k < #s.segments do -- 428
			storyRun.story.segments[s.segments[k + 1]] = true -- 429
			k = k + 1 -- 428
		end -- 428
	end -- 428
	if s.campaignRoute ~= nil then -- 428
		storyRun.route = s.campaignRoute -- 432
	end -- 432
	if s.joined ~= nil then -- 432
		storyRun.joined = s.joined -- 435
	end -- 435
	if s.c1Latch ~= nil then -- 435
		storyRun.c1Latch = s.c1Latch -- 438
	end -- 438
	if s.c2Latch ~= nil then -- 438
		storyRun.c2Latch = s.c2Latch -- 441
	end -- 441
	if s.props ~= nil then -- 441
		do -- 441
			k = 0 -- 444
			while k < #s.props do -- 444
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 445
				local pid = parts[1] -- 446
				if pid ~= nil and pid ~= "" then -- 446
					local ____storyRun_props_38 = storyRun.props -- 448
					local ____temp_34 -- 449
					if parts[2] == nil then -- 449
						____temp_34 = true -- 449
					else -- 449
						____temp_34 = parts[2] == "1" -- 449
					end -- 449
					local ____temp_36 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 450
					local ____temp_37 = parts[4] == "1" -- 451
					local ____temp_35 -- 452
					if parts[5] == "1" then -- 452
						____temp_35 = true -- 452
					else -- 452
						____temp_35 = nil -- 452
					end -- 452
					____storyRun_props_38[pid] = {broken = ____temp_34, hp = ____temp_36, wedge = ____temp_37, revealed = ____temp_35} -- 448
				end -- 448
				k = k + 1 -- 444
			end -- 444
		end -- 444
	end -- 444
	local stTalents = createStoryTalents(s.seed) -- 457
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 457
		stTalents.randomState = s.talentSeed -- 459
	end -- 459
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 459
		stTalents.attempt = s.escortAttempt -- 462
	end -- 462
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 462
		stTalents.variant = s.escortVariant -- 465
	end -- 465
	stTalents.deferred = s.talentDeferred == true -- 467
	stTalents.room = s.talentRoom or "" -- 468
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 468
		do -- 468
			k = 0 -- 470
			while k < #s.talentRanks do -- 470
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 471
				local ____temp_39 -- 472
				if parts[1] ~= nil then -- 472
					____temp_39 = normalizeLegacyTalent(parts[1]) -- 472
				else -- 472
					____temp_39 = nil -- 472
				end -- 472
				local norm = ____temp_39 -- 472
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 473
				if norm ~= nil and rk > 0 then -- 473
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 475
				end -- 475
				k = k + 1 -- 470
			end -- 470
		end -- 470
	else -- 470
		stTalents.ranks.vitality = s.talentVitality or 0 -- 480
		stTalents.ranks.focus = s.talentReload or 0 -- 481
		stTalents.ranks.guard = s.talentGuard or 0 -- 482
		stTalents.ranks.salvage = s.talentCraft or 0 -- 483
	end -- 483
	if s.talentOffers ~= nil then -- 483
		do -- 483
			k = 0 -- 486
			while k < #s.talentOffers do -- 486
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 487
				if norm ~= nil then -- 487
					local ____stTalents_offers_40 = stTalents.offers -- 487
					____stTalents_offers_40[#____stTalents_offers_40 + 1] = norm -- 489
				end -- 489
				k = k + 1 -- 486
			end -- 486
		end -- 486
	end -- 486
	storyRun.story.talents = stTalents -- 493
	current = idx -- 494
	clock:reset() -- 495
	if fe ~= nil then -- 495
		fe.screen = "play" -- 497
	end -- 497
	play = nil -- 499
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 500
	local cur = play -- 501
	if cur ~= nil then -- 501
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 501
			cur.cartAxle = s.cartAxle -- 504
			cur.cartDocked = s.cartDocked -- 505
		end -- 505
		if s.playerX ~= nil and s.playerX >= 0 then -- 505
			cur.player.x = math.max( -- 508
				cur.room.minX + 16, -- 508
				math.min(cur.room.maxX - 16, s.playerX) -- 508
			) -- 508
			cur.player.y = math.max(0, s.playerY or 0) -- 509
			if cur.room.key == "tower" and cur.player.y < TOWER_DESK.h then -- 509
				local deskLeft = cur.ox + TOWER_DESK.x -- 512
				local half = cur.player.w / 2 -- 513
				if cur.player.x + half > deskLeft and cur.player.x - half < deskLeft + TOWER_DESK.w then -- 513
					cur.player.x = deskLeft - half -- 515
				end -- 515
			end -- 515
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 515
				cur.player.depth = math.max( -- 519
					cur.room.depth.min, -- 519
					math.min(cur.room.depth.max, s.playerDepth) -- 519
				) -- 519
			end -- 519
			if cur.room.key == "village" then -- 519
				local p = cur.player -- 523
				for ____, wall in ipairs(CULVERT_WALLS) do -- 524
					local left = cur.ox + wall.x -- 525
					if p.x + p.w / 2 > left and p.x - p.w / 2 < left + wall.w and p.y < wall.y + wall.h and p.y + p.h > wall.y and overlapsDepth(p.depth, wall.depth, ACTOR_DEPTH_HALF) then -- 525
						p.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 529
						break -- 530
					end -- 530
				end -- 530
			end -- 530
		end -- 530
		if cur.room.key == "gate" and s.gateTick ~= nil and s.gateTick > 0 then -- 530
			cur.gateTick = s.gateTick -- 536
		end -- 536
		if cur.room.key == "village" then -- 536
			if s.hasBottle == true then -- 536
				cur.hasBottle = true -- 539
			end -- 539
			if s.villagePassed == true then -- 539
				cur.passed = true -- 540
			end -- 540
		end -- 540
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 540
			cur.phase = "prologue-wake" -- 549
		end -- 549
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 549
			cur.carryOn = true -- 553
			storyRun.story.carry = true -- 554
		end -- 554
	end -- 554
	return play -- 557
end -- 557
function flushProfile() -- 855
	local cur = play -- 856
	if cur ~= nil and cur.archiveDirty then -- 856
		cur.archiveDirty = false -- 858
		markProfilePending(profile) -- 859
	end -- 859
	local ok = flushSaveProfile() -- 861
	if not ok and cur ~= nil then -- 861
		cur.archiveDirty = true -- 863
	end -- 863
	return ok -- 865
end -- 865
function officialStartIndex() -- 869
	local mp = profile.museumPhase -- 870
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 871
	return inMuseum and roomIndexByKey("museum") or 0 -- 872
end -- 872
function roomIndexByKey(key) -- 875
	local i = 0 -- 876
	do -- 876
		i = 0 -- 877
		while i < #ROOMS do -- 877
			if ROOMS[i + 1].key == key then -- 877
				return i -- 879
			end -- 879
			i = i + 1 -- 877
		end -- 877
	end -- 877
	return 0 -- 882
end -- 882
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride) -- 885
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 885
		targetRun.story.route = "child" -- 890
		targetRun.story.settled = true -- 891
		targetRun.story.countTick = 1440 -- 892
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 892
		targetRun.story.route = "soldier" -- 895
		targetRun.story.settled = true -- 896
		targetRun.joined = true -- 897
		targetRun.story.handDone = true -- 898
		targetRun.story.tied = true -- 899
		local ____targetRun_story_77 = targetRun.story -- 900
		targetRun.story.maxHpAtGate = 3 -- 900
		____targetRun_story_77.hpAtGate = 3 -- 900
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 900
			targetRun.story.carry = true -- 902
		end -- 902
		if roomKey == "escort4" or roomKey == "escort5" then -- 902
			targetRun.inventory.wood = 2 -- 905
			targetRun.inventory.bell = 1 -- 906
		end -- 906
		if roomKey == "escort3" then -- 906
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 909
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 910
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 911
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 912
		end -- 912
	end -- 912
end -- 885
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute) -- 917
	if source == nil then -- 917
		source = "debug" -- 917
	end -- 917
	if fresh == nil then -- 917
		fresh = false -- 917
	end -- 917
	current = idx -- 918
	clock:reset() -- 919
	if fe ~= nil then -- 919
		fe.screen = "play" -- 921
	end -- 921
	play = nil -- 923
	if fresh or source == "chapter" or storyRun == nil then -- 923
		storyRun = createRun( -- 926
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 926
			source, -- 926
			profile -- 926
		) -- 926
		if fresh or source == "official" then -- 926
			autosaveRetryAt = 0 -- 928
			autosaveCooldown = 0 -- 929
			runPlaySeconds = 0 -- 930
			autosaveTimer = 0 -- 931
			lastAutosaveSig = "" -- 932
		end -- 932
		if source == "chapter" then -- 932
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 935
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute) -- 936
		end -- 936
	else -- 936
		storyRun.source = source -- 939
	end -- 939
	ensurePlay() -- 941
	local firstPlay = play -- 943
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 943
		firstPlay.phase = "prologue-wake" -- 946
	end -- 946
	flushProfile() -- 948
end -- 948
function applySize() -- 951
	if root == nil then -- 951
		return -- 953
	end -- 953
	root.size = Size(viewW, viewH) -- 955
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 956
	stageVp = computeStageViewport(viewW, viewH) -- 957
	if input ~= nil then -- 957
		input:setStageViewport(stageVp) -- 959
	end -- 959
	if fe ~= nil then -- 959
		fe:setStagePlacement(stageVp) -- 962
	end -- 962
end -- 962
function syncFrameAdapters(frameDt) -- 966
	if input == nil then -- 966
		return -- 968
	end -- 968
	local target = input.target -- 970
	if not target.supportsTouch and not target.supportsGamepad then -- 970
		return -- 972
	end -- 972
	local p = play -- 974
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 975
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 976
		p, -- 978
		stageVp.stageW, -- 978
		stageVp.stageH, -- 978
		input:isTouchMode() -- 978
	) or ({}) -- 978
	local isFs = false -- 981
	if target:canToggleFullscreen() then -- 981
		do -- 981
			local function ____catch() -- 981
				isFs = false -- 986
			end -- 986
			local ____try = pcall(function() -- 986
				isFs = App.fullScreen -- 984
			end) -- 984
			if not ____try then -- 984
				____catch() -- 984
			end -- 984
		end -- 984
	end -- 984
	local ____input_96 = input -- 989
	local ____input_syncFrame_97 = input.syncFrame -- 989
	local ____stageVp_89 = stageVp -- 990
	local ____temp_90 = fe ~= nil and fe.screen or "title" -- 992
	local ____storyRun_91 = storyRun -- 994
	local ____isPlayMode_80 -- 995
	if isPlayMode then -- 995
		____isPlayMode_80 = fe and fe.cam -- 995
	else -- 995
		____isPlayMode_80 = nil -- 995
	end -- 995
	local ____input_92 = input -- 996
	local ____temp_81 -- 997
	if fe ~= nil then -- 997
		____temp_81 = fe.contract:isAssistHintsEnabled() -- 997
	else -- 997
		____temp_81 = true -- 997
	end -- 997
	local ____temp_82 -- 998
	if fe ~= nil then -- 998
		____temp_82 = fe.audio:isAllMuted() -- 998
	else -- 998
		____temp_82 = false -- 998
	end -- 998
	local ____isFs_93 = isFs -- 999
	local ____storyTalentBoxes_94 = storyTalentBoxes -- 1000
	local ____temp_83 -- 1001
	if p and fe then -- 1001
		____temp_83 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1001
	else -- 1001
		____temp_83 = nil -- 1001
	end -- 1001
	local ____temp_95 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1002
	local ____temp_88 = fe and fe.roguelikeUi:isLedgerOpen() -- 1003
	if ____temp_88 == nil then -- 1003
		____temp_88 = false -- 1003
	end -- 1003
	____input_syncFrame_97(____input_96, { -- 989
		viewport = ____stageVp_89, -- 990
		mode = 1, -- 991
		screen = ____temp_90, -- 992
		play = p, -- 993
		run = ____storyRun_91, -- 994
		cam = ____isPlayMode_80, -- 995
		input = ____input_92, -- 996
		assistHintsEnabled = ____temp_81, -- 997
		isMuted = ____temp_82, -- 998
		isFullscreen = ____isFs_93, -- 999
		storyTalentBoxes = ____storyTalentBoxes_94, -- 1000
		escortDeathBoxes = ____temp_83, -- 1001
		ledgerBox = ____temp_95, -- 1002
		ledgerOpen = ____temp_88, -- 1003
		dt = frameDt -- 1004
	}) -- 1004
end -- 1004
function renderTouchOverlay() -- 1008
	if input ~= nil then -- 1008
		input:renderOverlay() -- 1009
	end -- 1009
end -- 1009
function tick(frameDt) -- 1012
	appClock = appClock + math.min( -- 1013
		0.05, -- 1013
		math.max(0, frameDt) -- 1013
	) -- 1013
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1014
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1015
	if w ~= viewW or h ~= viewH then -- 1015
		viewW = w -- 1017
		viewH = h -- 1018
		applySize() -- 1019
	end -- 1019
	if input == nil then -- 1019
		return -- 1022
	end -- 1022
	syncFrameAdapters(frameDt) -- 1024
	input:update(frameDt) -- 1025
	if input.userInteracted then -- 1025
		onFirstUserGesture() -- 1028
	end -- 1028
	if pendingWinSizeSaveTimer > 0 then -- 1028
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1031
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1031
			do -- 1031
				pcall(function() -- 1031
					if not App.fullScreen then -- 1031
						local ws = App.winSize -- 1035
						if ws.width >= 640 and ws.height >= 360 then -- 1035
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1037
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1038
							saveControlSettings(input.settings) -- 1039
						end -- 1039
					end -- 1039
				end) -- 1039
			end -- 1039
		end -- 1039
	end -- 1039
	if input.muteTogglePressed and fe ~= nil then -- 1039
		input.muteTogglePressed = false -- 1048
		local muted = fe.audio:toggleAllMuted() -- 1049
		input.settings.muted = muted -- 1050
		saveControlSettings(input.settings) -- 1051
	end -- 1051
	if input.fullscreenTogglePressed then -- 1051
		input.fullscreenTogglePressed = false -- 1054
		toggleFullscreen() -- 1055
	end -- 1055
	syncPowerMode() -- 1057
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1057
		startupNoticeShown = true -- 1059
		local rel = getReleaseConfig() -- 1060
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1060
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1062
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1062
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1064
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1064
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1066
		end -- 1066
	end -- 1066
	if input.artifactTogglePressed then -- 1066
		input.artifactTogglePressed = false -- 1070
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1070
			play:toggleArtifactWeapon() -- 1073
		end -- 1073
	end -- 1073
	if input.bottleCanceled and play ~= nil then -- 1073
		input.bottleCanceled = false -- 1077
		play:cancelBottleAim(input) -- 1078
	end -- 1078
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1078
		if fe:canPickStoryTalent(play) then -- 1078
			play:chooseTalent(input.pickRoom - 1) -- 1085
		end -- 1085
	end -- 1085
	input.pickRoom = 0 -- 1088
	tickFrontend(frameDt) -- 1089
	renderTouchOverlay() -- 1090
end -- 1090
function registerPlay() -- 1094
	local reg = _G.package.loaded -- 1095
	reg["watch.play"] = play -- 1096
	reg["watch.room"] = ROOMS[current + 1].key -- 1097
end -- 1097
function ensurePlay(resume) -- 1101
	if storyRun == nil then -- 1101
		storyRun = createRun(20261124, "debug", profile) -- 1105
	end -- 1105
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1107
	registerPlay() -- 1108
	clock:reset() -- 1109
	if fe ~= nil then -- 1109
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1111
	end -- 1111
end -- 1111
function applyRoomTransition(p) -- 1116
	if p.wantRoom == "" then -- 1116
		return false -- 1118
	end -- 1118
	local key = p.wantRoom -- 1120
	p.wantRoom = "" -- 1121
	local idx = -1 -- 1122
	local j = 0 -- 1123
	do -- 1123
		j = 0 -- 1124
		while j < #ROOMS do -- 1124
			if ROOMS[j + 1].key == key then -- 1124
				idx = j -- 1126
			end -- 1126
			j = j + 1 -- 1124
		end -- 1124
	end -- 1124
	if idx < 0 then -- 1124
		return false -- 1130
	end -- 1130
	local profileSaved = flushProfile() -- 1135
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1135
		p.restartStory = false -- 1137
		if fe ~= nil then -- 1137
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1139
			fe.screen = "epilogue" -- 1140
		end -- 1140
		if input ~= nil then -- 1140
			input:clearTransient(true) -- 1142
		end -- 1142
		return true -- 1143
	end -- 1143
	local leaving = p:drainEvents() -- 1145
	if p.restartStory then -- 1145
		local nextSource = storyRun and storyRun.source or "debug" -- 1147
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1148
		storyRun = createRun(nextSeed, nextSource, profile) -- 1149
	end -- 1149
	current = idx -- 1151
	ensurePlay() -- 1152
	local fresh = play -- 1153
	if fresh ~= nil then -- 1153
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1153
			fresh.phase = "prologue-wake" -- 1156
		end -- 1156
		fresh:adoptEvents(leaving) -- 1158
	end -- 1158
	if not p.restartStory then -- 1158
		saveCurrentSession() -- 1161
	end -- 1161
	clock:reset() -- 1163
	return true -- 1164
end -- 1164
function tickFrontend(frameDt) -- 1167
	if fe == nil or input == nil then -- 1167
		return -- 1169
	end -- 1169
	if fe.screen ~= "play" then -- 1169
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1174
		input:consumeEdges() -- 1175
		if act.type == "splashDone" then -- 1175
			fe.menus:resetInput() -- 1177
			fe.screen = "title" -- 1178
		elseif act.type == "continue" then -- 1178
			if continueOfficialStory() == nil then -- 1178
				fe:showToast("读取存档失败", 2.2) -- 1181
			end -- 1181
		elseif act.type == "start" or act.type == "replayStory" then -- 1181
			if clearSessionForRestart() then -- 1181
				enterPlayRoom( -- 1184
					officialStartIndex(), -- 1184
					"official", -- 1184
					true -- 1184
				) -- 1184
			end -- 1184
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1184
			enterPlayRoom( -- 1186
				act.roomIndex, -- 1186
				"chapter", -- 1186
				false, -- 1186
				nil, -- 1186
				act.route -- 1186
			) -- 1186
		elseif act.type == "openChapters" then -- 1186
			fe.menus:openChapters() -- 1188
			fe.screen = "chapters" -- 1189
		elseif act.type == "openControls" then -- 1189
			fe.menus:resetInput() -- 1191
			fe.screen = "controls" -- 1192
		elseif act.type == "openSaves" then -- 1192
			fe.menus:openSaves(false) -- 1194
			fe.screen = "saves" -- 1195
		elseif act.type == "openSettings" then -- 1195
			fe.menus:openSettings() -- 1197
			fe.screen = "settings" -- 1198
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1198
			if loadOfficialSlot(act.slot) ~= nil then -- 1198
				fe:showToast( -- 1201
					"已读取" .. slotDisplayName(act.slot), -- 1201
					2 -- 1201
				) -- 1201
			else -- 1201
				fe:showToast("读取存档失败", 2.2) -- 1203
			end -- 1203
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1203
			deleteSaveSlotById(act.slot) -- 1206
		elseif act.type == "openHistory" then -- 1206
			fe.menus:openHistory(true) -- 1208
			fe.screen = "history" -- 1209
		elseif act.type == "backEpilogue" then -- 1209
			fe.menus:resetInput() -- 1211
			fe.screen = "epilogue" -- 1212
		elseif act.type == "backTitle" then -- 1212
			fe.menus:resetInput() -- 1214
			fe.screen = "title" -- 1215
		elseif act.type == "backPause" then -- 1215
			fe.menus:resetInput() -- 1217
			fe.screen = "play" -- 1218
		elseif act.type == "quit" then -- 1218
			quitGame() -- 1220
		end -- 1220
		return -- 1222
	end -- 1222
	if play == nil then -- 1222
		ensurePlay() -- 1227
	end -- 1227
	if play == nil then -- 1227
		return -- 1230
	end -- 1230
	local p = play -- 1232
	p.aimX = input.mx -- 1234
	p.aimY = input.my -- 1235
	local zoneTap = input.touchZoneTap -- 1237
	if zoneTap ~= "ledger:toggle" then -- 1237
		input.touchZoneTap = "" -- 1238
	end -- 1238
	if not p.paused and p.escortFailed then -- 1238
		local deathAction = "" -- 1242
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1242
			deathAction = "retry" -- 1244
		elseif zoneTap == "escort:title" then -- 1244
			deathAction = "title" -- 1246
		else -- 1246
			if input.navLeft or input.navPrevTab then -- 1246
				fe.roguelikeUi.deathSelected = 0 -- 1249
			elseif input.navRight or input.navNextTab then -- 1249
				fe.roguelikeUi.deathSelected = 1 -- 1251
			end -- 1251
			if input.pause.pressed or input.navBack then -- 1251
				deathAction = "title" -- 1254
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1254
				deathAction = "retry" -- 1256
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1256
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1258
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1258
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1261
			end -- 1261
		end -- 1261
		if deathAction == "retry" then -- 1261
			input:consumeEdges() -- 1265
			p:confirmEscortRestart() -- 1266
			applyRoomTransition(p) -- 1267
			return -- 1268
		end -- 1268
		if deathAction == "title" then -- 1268
			input:consumeEdges() -- 1271
			fe.audio:stopRoomTransient() -- 1272
			fe.menus:resetInput() -- 1273
			fe.screen = "title" -- 1274
			input:clearTransient(true) -- 1275
			return -- 1276
		end -- 1276
		input.pause.pressed = false -- 1278
		input.retry.pressed = false -- 1279
		input.fire.pressed = false -- 1280
	end -- 1280
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1280
		clock:reset() -- 1284
		fe:renderPlay( -- 1285
			frameDt, -- 1285
			p, -- 1285
			input, -- 1285
			stageVp.stageW, -- 1285
			stageVp.stageH -- 1285
		) -- 1285
		input:consumeEdges() -- 1286
		return -- 1287
	end -- 1287
	local offers = p:getStoryTalentOffers() -- 1290
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1290
		if fe.hud.talentSelected >= #offers then -- 1290
			fe.hud.talentSelected = 0 -- 1293
		end -- 1293
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1293
			local idx = __TS__ParseInt( -- 1296
				string.sub(zoneTap, 8), -- 1296
				10 -- 1296
			) -- 1296
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1296
				fe.hud.talentSelected = idx -- 1298
				input.fire.pressed = false -- 1299
			end -- 1299
		else -- 1299
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1302
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1305
			if totalDelta ~= 0 then -- 1305
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1307
				input.talentDelta = 0 -- 1308
			end -- 1308
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1308
				p:chooseTalent(fe.hud.talentSelected) -- 1311
				input.talentConfirm = false -- 1312
				input.fire.pressed = false -- 1313
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1313
				input.fire.pressed = false -- 1316
			end -- 1316
		end -- 1316
	end -- 1316
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1316
		if input.navConfirm then -- 1316
			input.interact.pressed = true -- 1324
		end -- 1324
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1326
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1326
			local profileSaved = flushProfile() -- 1328
			if profileSaved and p.run.source == "official" and hasSessionSave() then -- 1328
				clearSession() -- 1330
				fe.menus:refreshSaveSlots() -- 1331
			end -- 1331
			fe.audio:stopRoomTransient() -- 1333
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1334
			fe.screen = "epilogue" -- 1338
			input:clearTransient(true) -- 1339
			input:consumeEdges() -- 1340
			return -- 1341
		end -- 1341
	end -- 1341
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1341
		p:closeCraftBench() -- 1346
		input:consumeEdges() -- 1347
		return -- 1348
	end -- 1348
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1348
		input.pause.pressed = true -- 1351
		input.fire.pressed = false -- 1352
		input.fire.held = false -- 1353
		input.uiPressed = false -- 1354
	end -- 1354
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1354
		p.paused = true -- 1357
		p:cancelBottleAim(input) -- 1358
		saveCurrentSession() -- 1359
		fe.menus:openPause() -- 1360
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1361
		input:clearTransient(true) -- 1362
		input:consumeEdges() -- 1363
	end -- 1363
	if p.paused then -- 1363
		clock:reset() -- 1368
		local pauseAct = fe:renderPlay( -- 1369
			frameDt, -- 1369
			p, -- 1369
			input, -- 1369
			stageVp.stageW, -- 1369
			stageVp.stageH -- 1369
		) -- 1369
		input:consumeEdges() -- 1370
		if pauseAct.type == "resume" then -- 1370
			p.paused = false -- 1372
		elseif pauseAct.type == "retry" then -- 1372
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1372
				p:restartEscortRun() -- 1375
				applyRoomTransition(p) -- 1376
			else -- 1376
				ensurePlay({checkpoint = p.checkpoint}) -- 1378
			end -- 1378
		elseif pauseAct.type == "openChapters" then -- 1378
			fe.audio:stopRoomTransient() -- 1381
			fe.audio:setPaused(false) -- 1382
			fe.menus:openChapters(current) -- 1383
			fe.screen = "chapters" -- 1384
		elseif pauseAct.type == "toggleFullscreen" then -- 1384
			toggleFullscreen() -- 1386
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1386
			saveToManualSlot(pauseAct.slot) -- 1388
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1388
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1388
				fe:showToast( -- 1391
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1391
					2 -- 1391
				) -- 1391
			else -- 1391
				fe:showToast("读取存档失败", 2.2) -- 1393
			end -- 1393
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1393
			deleteSaveSlotById(pauseAct.slot) -- 1396
		elseif pauseAct.type == "quit" then -- 1396
			quitGame() -- 1398
		elseif pauseAct.type == "toTitle" then -- 1398
			saveCurrentSession() -- 1400
			fe.menus:resetInput() -- 1401
			fe.screen = "title" -- 1402
		end -- 1402
		return -- 1404
	end -- 1404
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1407
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 1408
	if input.retry.pressed and not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive then -- 1408
		input:consumeEdges() -- 1411
		if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1411
			p:restartEscortRun() -- 1414
			applyRoomTransition(p) -- 1415
		else -- 1415
			ensurePlay({checkpoint = p.checkpoint}) -- 1418
		end -- 1418
		return -- 1420
	end -- 1420
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1423
	if worldPromptClick == "tap" then -- 1423
		input.interact.pressed = true -- 1425
		input.interact.held = true -- 1426
		input.frameInteractPressed = true -- 1427
		input.fire.pressed = false -- 1428
		input.fire.held = false -- 1429
	elseif worldPromptClick == "hold" then -- 1429
		if input.uiPressed or input.fire.pressed then -- 1429
			input.interact.pressed = true -- 1432
			input.frameInteractPressed = true -- 1433
		end -- 1433
		input.interact.held = true -- 1435
		input.fire.pressed = false -- 1436
		input.fire.held = false -- 1437
	end -- 1437
	local steps = clock:advance(frameDt) -- 1440
	local i = 0 -- 1441
	do -- 1441
		i = 0 -- 1442
		while i < steps do -- 1442
			input:beginStep(i == 0) -- 1443
			p:update(STEP, input) -- 1444
			input:endStep() -- 1445
			if p.wantRoom ~= "" then -- 1445
				break -- 1447
			end -- 1447
			i = i + 1 -- 1442
		end -- 1442
	end -- 1442
	if applyRoomTransition(p) then -- 1442
		return -- 1453
	end -- 1453
	local profileSaved = flushProfile() -- 1457
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1457
		runPlaySeconds = runPlaySeconds + math.min( -- 1459
			0.1, -- 1459
			math.max(0, frameDt) -- 1459
		) -- 1459
		autosaveTimer = autosaveTimer + math.min( -- 1460
			0.1, -- 1460
			math.max(0, frameDt) -- 1460
		) -- 1460
		if autosaveCooldown > 0 then -- 1460
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1462
		end -- 1462
	end -- 1462
	if profileSaved and p.run.finished and p.run.source == "official" and hasSessionSave() then -- 1462
		clearSession() -- 1466
		fe.menus:refreshSaveSlots() -- 1467
	elseif p.sessionDirty then -- 1467
		if appClock >= autosaveRetryAt then -- 1467
			saveCurrentSession() -- 1469
		end -- 1469
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1469
		local sig = sessionMilestoneSignature(p) -- 1471
		if lastAutosaveSig == "" then -- 1471
			lastAutosaveSig = sig -- 1473
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1473
			saveCurrentSession() -- 1475
		end -- 1475
	end -- 1475
	fe:renderPlay( -- 1478
		frameDt, -- 1478
		p, -- 1478
		input, -- 1478
		stageVp.stageW, -- 1478
		stageVp.stageH -- 1478
	) -- 1478
end -- 1478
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
function ____exports.start(parent, _initialMode, startScreen) -- 560
	if _initialMode == nil then -- 560
		_initialMode = 1 -- 560
	end -- 560
	if startScreen == nil then -- 560
		startScreen = "title" -- 560
	end -- 560
	root = parent -- 561
	local loaded = loadSave() -- 565
	profile = loaded.state -- 566
	profileStatus = loaded.status -- 567
	profileDetail = loaded.detail -- 568
	fe = __TS__New(WatchFrontend, parent) -- 569
	fe.screen = startScreen -- 570
	if startScreen == "splash" then -- 570
		fe.menus:resetSplash() -- 572
	end -- 572
	fe.menus:refreshSaveSlots() -- 574
	fe:setVisible(true) -- 575
	input = __TS__New(Input) -- 577
	fe.audio:applyUserVolumes(input.settings) -- 578
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 579
	if input.settings.muted then -- 579
		fe.audio:setAllMuted(true) -- 581
	end -- 581
	fe.menus.onToggleFullscreen = function() -- 583
		toggleFullscreen() -- 584
	end -- 583
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 583
		do -- 583
			pcall(function() -- 583
				if input.settings.fullscreen then -- 583
					if not App.fullScreen then -- 583
						App.fullScreen = true -- 591
					end -- 591
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 591
					local curSize = App.winSize -- 594
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 594
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 597
					end -- 597
				end -- 597
			end) -- 597
		end -- 597
	end -- 597
	windowFocused = true -- 604
	lastAppliedIdle = nil -- 605
	startupNoticeShown = false -- 606
	syncPowerMode() -- 607
	input:attach( -- 608
		parent, -- 608
		{ -- 608
			onFirstUserGesture = function() -- 609
				onFirstUserGesture() -- 610
				if input ~= nil then -- 610
					input:markKeyboardActivity() -- 611
				end -- 611
			end, -- 609
			onToggleFullscreen = function() -- 613
				toggleFullscreen() -- 614
			end, -- 613
			onKeyDownEvent = function(____, key) -- 616
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 616
					if key == "1" or key == "2" or key == "3" then -- 616
						if input ~= nil then -- 616
							input:requestPickRoom(__TS__Number(key)) -- 619
						end -- 619
						return -- 620
					end -- 620
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 620
						play:toggleArtifactWeapon() -- 623
						return -- 624
					end -- 624
				end -- 624
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 627
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 627
					fe.menus:onKeyEvent(key) -- 629
				end -- 629
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 629
					if key == "E" then -- 629
						input.interact.pressed = true -- 633
					elseif key == "Space" then -- 633
						input.jump.pressed = true -- 635
					elseif key == "Escape" then -- 635
						input.pause.pressed = true -- 637
					end -- 637
				end -- 637
			end -- 616
		} -- 616
	) -- 616
	parent:gslot( -- 644
		"AppChange", -- 644
		function(settingName) -- 644
			if input == nil or not isDesktopNative() then -- 644
				return -- 646
			end -- 646
			if settingName == "FullScreen" then -- 646
				do -- 646
					pcall(function() -- 646
						input.settings.fullscreen = App.fullScreen -- 650
						saveControlSettings(input.settings) -- 651
					end) -- 651
				end -- 651
			elseif settingName == "Size" then -- 651
				pendingWinSizeSaveTimer = 0.45 -- 656
			end -- 656
		end -- 644
	) -- 644
	parent:gslot( -- 661
		"AppEvent", -- 661
		function(eventType, payload) -- 661
			if eventType == "BackButton" then -- 661
				handleBackButton() -- 663
				return -- 664
			end -- 664
			if eventType == "WindowClose" then -- 664
				handleWindowClose(type(payload) == "number" and payload or nil) -- 667
				return -- 668
			end -- 668
			if eventType == "Quit" or eventType == "Shutdown" then -- 668
				flushProfile() -- 671
				saveCurrentSession() -- 672
				if input ~= nil then -- 672
					input:clearTransient(false) -- 673
				end -- 673
				return -- 674
			end -- 674
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 674
				windowFocused = false -- 677
				flushProfile() -- 678
				saveCurrentSession() -- 679
				if input ~= nil then -- 679
					input:clearTransient(true) -- 680
				end -- 680
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 680
					play.paused = true -- 682
					play:cancelBottleAim(input) -- 683
					fe.menus:openPause() -- 684
				end -- 684
				if fe ~= nil then -- 684
					fe.audio:setPaused(true) -- 687
				end -- 687
				syncPowerMode() -- 689
				return -- 690
			end -- 690
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 690
				windowFocused = true -- 693
				if fe ~= nil then -- 693
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 695
					fe.audio:setPaused(paused) -- 696
				end -- 696
				syncPowerMode() -- 698
			end -- 698
		end -- 661
	) -- 661
	viewW = View.size.width -- 702
	viewH = View.size.height -- 703
	applySize() -- 704
	local reg = _G.package.loaded -- 707
	reg["watch.input"] = input -- 708
	reg["watch.touch"] = input:getTouchRouter() -- 709
	reg["watch.gamepad"] = input:getGamepadRouter() -- 710
	reg["watch.fe"] = { -- 711
		setScreen = function(sc) -- 712
			if fe == nil then -- 712
				return -- 714
			end -- 714
			clock:reset() -- 716
			fe.screen = sc -- 717
			if sc == "splash" then -- 717
				fe.menus:resetSplash() -- 719
			elseif sc == "chapters" then -- 719
				fe.menus:openChapters() -- 721
			elseif sc == "epilogue" then -- 721
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 723
			elseif sc == "history" then -- 723
				fe.menus:openHistory(false) -- 728
			else -- 728
				fe.menus:resetInput() -- 730
			end -- 730
			if sc == "play" then -- 730
				ensurePlay() -- 733
			end -- 733
		end, -- 712
		jumpRoom = function(keyOrIdx) -- 736
			local idx = -1 -- 737
			if type(keyOrIdx) == "number" then -- 737
				idx = keyOrIdx -- 739
			else -- 739
				local k = 0 -- 741
				do -- 741
					k = 0 -- 742
					while k < #ROOMS do -- 742
						if ROOMS[k + 1].key == keyOrIdx then -- 742
							idx = k -- 744
						end -- 744
						k = k + 1 -- 742
					end -- 742
				end -- 742
			end -- 742
			if idx >= 0 and idx < #ROOMS then -- 742
				enterPlayRoom(idx, "debug") -- 749
			end -- 749
		end, -- 736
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
end -- 560
return ____exports -- 560