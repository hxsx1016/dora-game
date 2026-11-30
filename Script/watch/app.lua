-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, roomIndexByKey, enterPlayRoom, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown -- 1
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
function randomRunSeed() -- 60
	return math.max( -- 61
		1, -- 61
		math.floor(math.abs(App.rand)) % 2147483646 -- 61
	) -- 61
end -- 61
function syncPowerMode() -- 68
	if not isDesktopNative() then -- 68
		return -- 70
	end -- 70
	local wantIdle = not windowFocused -- 73
	if lastAppliedIdle == wantIdle then -- 73
		return -- 75
	end -- 75
	lastAppliedIdle = wantIdle -- 77
	do -- 77
		pcall(function() -- 77
			App.idled = wantIdle -- 79
		end) -- 79
	end -- 79
end -- 79
function onFirstUserGesture() -- 85
	if audioUnlocked or fe == nil then -- 85
		return -- 87
	end -- 87
	audioUnlocked = true -- 89
	fe.audio:unlockAndResyncAfterGesture() -- 90
end -- 90
function toggleFullscreen() -- 93
	if not canToggleFullscreen() then -- 93
		return false -- 95
	end -- 95
	do -- 95
		local function ____catch() -- 95
			return true, false -- 106
		end -- 106
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 106
			local next = not App.fullScreen -- 98
			App.fullScreen = next -- 99
			if input ~= nil then -- 99
				input.settings.fullscreen = next -- 101
				saveControlSettings(input.settings) -- 102
			end -- 102
			return true, next -- 104
		end) -- 104
		if not ____try then -- 104
			____hasReturned, ____returnValue = ____catch() -- 104
		end -- 104
		if ____hasReturned then -- 104
			return ____returnValue -- 97
		end -- 97
	end -- 97
end -- 97
function slotDisplayName(slot) -- 110
	if slot == "auto" then -- 110
		return "自动存档" -- 111
	end -- 111
	if slot == 1 then -- 111
		return "档案一" -- 112
	end -- 112
	if slot == 2 then -- 112
		return "档案二" -- 113
	end -- 113
	return "档案三" -- 114
end -- 114
function quitGame() -- 117
	flushProfile() -- 118
	saveCurrentSession() -- 119
	if input ~= nil and isDesktopNative() then -- 119
		do -- 119
			pcall(function() -- 119
				input.settings.fullscreen = App.fullScreen -- 122
				if not App.fullScreen then -- 122
					local ws = App.winSize -- 124
					if ws.width >= 640 and ws.height >= 360 then -- 124
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 126
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 127
					end -- 127
				end -- 127
				saveControlSettings(input.settings) -- 130
			end) -- 130
		end -- 130
	end -- 130
	if input ~= nil then -- 130
		input:clearTransient(false) -- 135
	end -- 135
	if fe ~= nil then -- 135
		fe.audio:stopRoomTransient() -- 137
	end -- 137
	if not canQuitApp() then -- 137
		current = 0 -- 141
		play = nil -- 142
		clock:reset() -- 143
		if fe ~= nil then -- 143
			fe.audio:stopRoomTransient() -- 145
			fe.screen = "title" -- 146
			fe.menus:resetInput() -- 147
		end -- 147
		return -- 149
	end -- 149
	App:shutdown() -- 151
end -- 151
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
function clearSessionForRestart(profileSaved) -- 279
	if profileSaved == nil then -- 279
		profileSaved = flushProfile() -- 279
	end -- 279
	if not profileSaved then -- 279
		if fe ~= nil then -- 279
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 281
		end -- 281
		return false -- 282
	end -- 282
	if not clearSession() then -- 282
		if fe ~= nil then -- 282
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 285
		end -- 285
		return false -- 286
	end -- 286
	if fe ~= nil then -- 286
		fe.menus:refreshSaveSlots() -- 288
	end -- 288
	return true -- 289
end -- 289
function exportSessionWithMeta() -- 292
	if play == nil then -- 292
		return nil -- 294
	end -- 294
	local snap = play:exportSession() -- 296
	snap.savedAt = nowUnixSeconds() -- 297
	snap.playSeconds = math.max( -- 298
		0, -- 298
		math.floor(runPlaySeconds) -- 298
	) -- 298
	return snap -- 299
end -- 299
function sessionMilestoneSignature(p) -- 302
	local inv = p.run.inventory -- 303
	local takenCount = 0 -- 304
	for k in pairs(p.run.taken) do -- 305
		if p.run.taken[k] == true then -- 305
			takenCount = takenCount + 1 -- 306
		end -- 306
	end -- 306
	local segCount = 0 -- 308
	for k in pairs(p.run.story.segments) do -- 309
		if p.run.story.segments[k] == true then -- 309
			segCount = segCount + 1 -- 310
		end -- 310
	end -- 310
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 312
end -- 312
function saveCurrentSession() -- 325
	if not canSaveSession() or play == nil then -- 325
		return false -- 327
	end -- 327
	local snap = exportSessionWithMeta() -- 329
	if snap == nil then -- 329
		return false -- 331
	end -- 331
	local ok = saveSession(snap) -- 333
	play.sessionDirty = not ok -- 334
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 335
	if ok then -- 335
		autosaveTimer = 0 -- 337
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 338
		lastAutosaveSig = sessionMilestoneSignature(play) -- 339
	end -- 339
	if fe ~= nil then -- 339
		fe.menus:refreshSaveSlots() -- 341
	end -- 341
	return ok -- 342
end -- 342
function saveToManualSlot(slot) -- 345
	if not canSaveSession() or play == nil then -- 345
		if fe ~= nil then -- 345
			fe:showToast("当前段落无法手动存档", 2) -- 347
		end -- 347
		return false -- 348
	end -- 348
	local snap = exportSessionWithMeta() -- 350
	if snap == nil then -- 350
		return false -- 352
	end -- 352
	local ok = saveSlot(slot, snap) -- 354
	if fe ~= nil then -- 354
		fe.menus:refreshSaveSlots() -- 355
	end -- 355
	if ok then -- 355
		if fe ~= nil then -- 355
			fe:showToast( -- 357
				"已保存至" .. slotDisplayName(slot), -- 357
				2 -- 357
			) -- 357
		end -- 357
	else -- 357
		if fe ~= nil then -- 357
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 359
		end -- 359
	end -- 359
	return ok -- 361
end -- 361
function deleteSaveSlotById(slot) -- 364
	local ok = deleteSlot(slot) -- 365
	if fe ~= nil then -- 365
		fe.menus:refreshSaveSlots() -- 366
	end -- 366
	if fe ~= nil then -- 366
		fe:showToast( -- 367
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 367
			2 -- 367
		) -- 367
	end -- 367
	return ok -- 368
end -- 368
function continueOfficialStory() -- 371
	return loadOfficialSlot("auto") -- 372
end -- 372
function loadOfficialSlot(slot) -- 375
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 375
		play:confirmEscortRestart() -- 378
		applyRoomTransition(play) -- 379
		if fe ~= nil then -- 379
			fe.screen = "play" -- 380
		end -- 380
		return play -- 381
	end -- 381
	local res = loadSlot(slot) -- 383
	if res.status ~= "ok" or res.state == nil then -- 383
		if fe ~= nil then -- 383
			fe.menus:refreshSaveSlots() -- 385
		end -- 385
		return nil -- 386
	end -- 386
	local s = res.state -- 388
	local idx = roomIndexByKey(s.roomKey) -- 389
	if ROOMS[idx + 1].key ~= s.roomKey then -- 389
		return nil -- 391
	end -- 391
	autosaveRetryAt = 0 -- 393
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 394
	autosaveTimer = 0 -- 395
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 396
	lastAutosaveSig = "" -- 397
	storyRun = createRun(s.seed, "official", profile) -- 398
	storyRun.checkpoint = s.checkpoint -- 399
	storyRun.story.route = s.route -- 400
	storyRun.story.hp = s.hp -- 401
	storyRun.story.maxHp = s.maxHp -- 402
	storyRun.story.hpAtGate = s.hpAtGate -- 403
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 404
	storyRun.story.settled = s.settled -- 405
	storyRun.story.phase = s.phase -- 406
	storyRun.story.countTick = s.countTick -- 407
	storyRun.story.phaseTick = s.phaseTick -- 408
	storyRun.story.handTicks = s.handTicks -- 409
	storyRun.story.handDone = s.handDone -- 410
	storyRun.story.lineSaid = s.lineSaid -- 411
	storyRun.story.tied = s.tied -- 412
	storyRun.story.carry = s.carry -- 413
	storyRun.story.escortDone = s.escortDone -- 414
	storyRun.story.craftedWeapon = s.craftedWeapon -- 415
	storyRun.story.equippedWeapon = s.equippedWeapon -- 416
	storyRun.inventory.wood = s.wood -- 417
	storyRun.inventory.bell = s.bell -- 418
	storyRun.inventory.scrap = s.scrap -- 419
	storyRun.inventory.wedge = s.wedge -- 420
	storyRun.inventory.ammo = s.ammo -- 421
	storyRun.inventory.shield = s.shield -- 422
	storyRun.inventory.pass = s.pass -- 423
	storyRun.inventory.quickbelt = s.quickbelt -- 424
	local k = 0 -- 425
	do -- 425
		k = 0 -- 426
		while k < #s.taken do -- 426
			storyRun.taken[s.taken[k + 1]] = true -- 427
			k = k + 1 -- 426
		end -- 426
	end -- 426
	do -- 426
		k = 0 -- 429
		while k < #s.segments do -- 429
			storyRun.story.segments[s.segments[k + 1]] = true -- 430
			k = k + 1 -- 429
		end -- 429
	end -- 429
	if s.campaignRoute ~= nil then -- 429
		storyRun.route = s.campaignRoute -- 433
	end -- 433
	if s.joined ~= nil then -- 433
		storyRun.joined = s.joined -- 436
	end -- 436
	if s.c1Latch ~= nil then -- 436
		storyRun.c1Latch = s.c1Latch -- 439
	end -- 439
	if s.c2Latch ~= nil then -- 439
		storyRun.c2Latch = s.c2Latch -- 442
	end -- 442
	if s.props ~= nil then -- 442
		do -- 442
			k = 0 -- 445
			while k < #s.props do -- 445
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 446
				local pid = parts[1] -- 447
				if pid ~= nil and pid ~= "" then -- 447
					local ____storyRun_props_38 = storyRun.props -- 449
					local ____temp_34 -- 450
					if parts[2] == nil then -- 450
						____temp_34 = true -- 450
					else -- 450
						____temp_34 = parts[2] == "1" -- 450
					end -- 450
					local ____temp_36 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 451
					local ____temp_37 = parts[4] == "1" -- 452
					local ____temp_35 -- 453
					if parts[5] == "1" then -- 453
						____temp_35 = true -- 453
					else -- 453
						____temp_35 = nil -- 453
					end -- 453
					____storyRun_props_38[pid] = {broken = ____temp_34, hp = ____temp_36, wedge = ____temp_37, revealed = ____temp_35} -- 449
				end -- 449
				k = k + 1 -- 445
			end -- 445
		end -- 445
	end -- 445
	local stTalents = createStoryTalents(s.seed) -- 458
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 458
		stTalents.randomState = s.talentSeed -- 460
	end -- 460
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 460
		stTalents.attempt = s.escortAttempt -- 463
	end -- 463
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 463
		stTalents.variant = s.escortVariant -- 466
	end -- 466
	stTalents.deferred = s.talentDeferred == true -- 468
	stTalents.room = s.talentRoom or "" -- 469
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 469
		do -- 469
			k = 0 -- 471
			while k < #s.talentRanks do -- 471
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 472
				local ____temp_39 -- 473
				if parts[1] ~= nil then -- 473
					____temp_39 = normalizeLegacyTalent(parts[1]) -- 473
				else -- 473
					____temp_39 = nil -- 473
				end -- 473
				local norm = ____temp_39 -- 473
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 474
				if norm ~= nil and rk > 0 then -- 474
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 476
				end -- 476
				k = k + 1 -- 471
			end -- 471
		end -- 471
	else -- 471
		stTalents.ranks.vitality = s.talentVitality or 0 -- 481
		stTalents.ranks.focus = s.talentReload or 0 -- 482
		stTalents.ranks.guard = s.talentGuard or 0 -- 483
		stTalents.ranks.salvage = s.talentCraft or 0 -- 484
	end -- 484
	if s.talentOffers ~= nil then -- 484
		do -- 484
			k = 0 -- 487
			while k < #s.talentOffers do -- 487
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 488
				if norm ~= nil then -- 488
					local ____stTalents_offers_40 = stTalents.offers -- 488
					____stTalents_offers_40[#____stTalents_offers_40 + 1] = norm -- 490
				end -- 490
				k = k + 1 -- 487
			end -- 487
		end -- 487
	end -- 487
	storyRun.story.talents = stTalents -- 494
	current = idx -- 495
	clock:reset() -- 496
	if fe ~= nil then -- 496
		fe.screen = "play" -- 498
	end -- 498
	play = nil -- 500
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 501
	local cur = play -- 502
	if cur ~= nil then -- 502
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 502
			cur.cartAxle = s.cartAxle -- 505
			cur.cartDocked = s.cartDocked -- 506
		end -- 506
		if s.playerX ~= nil and s.playerX >= 0 then -- 506
			cur.player.x = math.max( -- 509
				cur.room.minX + 16, -- 509
				math.min(cur.room.maxX - 16, s.playerX) -- 509
			) -- 509
			cur.player.y = math.max(0, s.playerY or 0) -- 510
			if cur.room.key == "tower" and cur.player.y < TOWER_DESK.h then -- 510
				local deskLeft = cur.ox + TOWER_DESK.x -- 513
				local half = cur.player.w / 2 -- 514
				if cur.player.x + half > deskLeft and cur.player.x - half < deskLeft + TOWER_DESK.w then -- 514
					cur.player.x = deskLeft - half -- 516
				end -- 516
			end -- 516
			if cur.room.depth ~= nil and s.playerDepth ~= nil then -- 516
				cur.player.depth = math.max( -- 520
					cur.room.depth.min, -- 520
					math.min(cur.room.depth.max, s.playerDepth) -- 520
				) -- 520
			end -- 520
			if cur.room.key == "village" then -- 520
				local p = cur.player -- 524
				for ____, wall in ipairs(CULVERT_WALLS) do -- 525
					local left = cur.ox + wall.x -- 526
					if p.x + p.w / 2 > left and p.x - p.w / 2 < left + wall.w and p.y < wall.y + wall.h and p.y + p.h > wall.y and overlapsDepth(p.depth, wall.depth, ACTOR_DEPTH_HALF) then -- 526
						p.depth = CULVERT.front - ACTOR_DEPTH_HALF -- 530
						break -- 531
					end -- 531
				end -- 531
			end -- 531
		end -- 531
		if cur.room.key == "gate" and s.gateTick ~= nil and s.gateTick > 0 then -- 531
			cur.gateTick = s.gateTick -- 537
		end -- 537
		if cur.room.key == "village" then -- 537
			if s.hasBottle == true then -- 537
				cur.hasBottle = true -- 540
			end -- 540
			if s.villagePassed == true then -- 540
				cur.passed = true -- 541
			end -- 541
		end -- 541
		if cur.room.key == "prologue" and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 541
			cur.phase = "prologue-wake" -- 550
		end -- 550
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 550
			cur.carryOn = true -- 554
			storyRun.story.carry = true -- 555
		end -- 555
	end -- 555
	return play -- 558
end -- 558
function flushProfile() -- 856
	local cur = play -- 857
	if cur ~= nil and cur.archiveDirty then -- 857
		cur.archiveDirty = false -- 859
		markProfilePending(profile) -- 860
	end -- 860
	local ok = flushSaveProfile() -- 862
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 863
	if not ok and cur ~= nil then -- 863
		cur.archiveDirty = true -- 865
	end -- 865
	return ok -- 867
end -- 867
function flushProfileOnFrame() -- 870
	if profilePending() and appClock < profileRetryAt then -- 870
		return false -- 871
	end -- 871
	return flushProfile() -- 872
end -- 872
function clearFinishedAutosave(p) -- 875
	if p.run.source == "official" and p.run.finished and hasSessionSave() and clearSession() then -- 875
		if fe ~= nil then -- 875
			fe.menus:refreshSaveSlots() -- 877
		end -- 877
	end -- 877
end -- 877
function officialStartIndex() -- 882
	local mp = profile.museumPhase -- 883
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 884
	return inMuseum and roomIndexByKey("museum") or 0 -- 885
end -- 885
function roomIndexByKey(key) -- 888
	local i = 0 -- 889
	do -- 889
		i = 0 -- 890
		while i < #ROOMS do -- 890
			if ROOMS[i + 1].key == key then -- 890
				return i -- 892
			end -- 892
			i = i + 1 -- 890
		end -- 890
	end -- 890
	return 0 -- 895
end -- 895
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride) -- 898
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 898
		targetRun.story.route = "child" -- 903
		targetRun.story.settled = true -- 904
		targetRun.story.countTick = 1440 -- 905
	elseif roomKey == "gatepath" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 905
		targetRun.story.route = "soldier" -- 908
		targetRun.story.settled = true -- 909
		targetRun.joined = true -- 910
		targetRun.story.handDone = true -- 911
		targetRun.story.tied = true -- 912
		local ____targetRun_story_79 = targetRun.story -- 913
		targetRun.story.maxHpAtGate = 3 -- 913
		____targetRun_story_79.hpAtGate = 3 -- 913
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 913
			targetRun.story.carry = true -- 915
		end -- 915
		if roomKey == "escort4" or roomKey == "escort5" then -- 915
			targetRun.inventory.wood = 2 -- 918
			targetRun.inventory.bell = 1 -- 919
		end -- 919
		if roomKey == "escort3" then -- 919
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 922
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 923
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 924
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 925
		end -- 925
	end -- 925
end -- 898
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute) -- 930
	if source == nil then -- 930
		source = "debug" -- 930
	end -- 930
	if fresh == nil then -- 930
		fresh = false -- 930
	end -- 930
	current = idx -- 931
	clock:reset() -- 932
	if fe ~= nil then -- 932
		fe.screen = "play" -- 934
	end -- 934
	play = nil -- 936
	if fresh or source == "chapter" or storyRun == nil then -- 936
		storyRun = createRun( -- 939
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 939
			source, -- 939
			profile -- 939
		) -- 939
		if fresh or source == "official" then -- 939
			autosaveRetryAt = 0 -- 941
			autosaveCooldown = 0 -- 942
			runPlaySeconds = 0 -- 943
			autosaveTimer = 0 -- 944
			lastAutosaveSig = "" -- 945
		end -- 945
		if source == "chapter" then -- 945
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 948
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute) -- 949
		end -- 949
	else -- 949
		storyRun.source = source -- 952
	end -- 952
	ensurePlay() -- 954
	local firstPlay = play -- 956
	if firstPlay ~= nil and ROOMS[current + 1].key == "prologue" and (fresh and source == "official" or source == "chapter") then -- 956
		firstPlay.phase = "prologue-wake" -- 959
	end -- 959
	flushProfile() -- 961
end -- 961
function applySize() -- 964
	if root == nil then -- 964
		return -- 966
	end -- 966
	root.size = Size(viewW, viewH) -- 968
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 969
	stageVp = computeStageViewport(viewW, viewH) -- 970
	if input ~= nil then -- 970
		input:setStageViewport(stageVp) -- 972
	end -- 972
	if fe ~= nil then -- 972
		fe:setStagePlacement(stageVp) -- 975
	end -- 975
end -- 975
function syncFrameAdapters(frameDt) -- 979
	if input == nil then -- 979
		return -- 981
	end -- 981
	local target = input.target -- 983
	if not target.supportsTouch and not target.supportsGamepad then -- 983
		return -- 985
	end -- 985
	local p = play -- 987
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 988
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 989
		p, -- 991
		stageVp.stageW, -- 991
		stageVp.stageH, -- 991
		input:isTouchMode() -- 991
	) or ({}) -- 991
	local isFs = false -- 994
	if target:canToggleFullscreen() then -- 994
		do -- 994
			local function ____catch() -- 994
				isFs = false -- 999
			end -- 999
			local ____try = pcall(function() -- 999
				isFs = App.fullScreen -- 997
			end) -- 997
			if not ____try then -- 997
				____catch() -- 997
			end -- 997
		end -- 997
	end -- 997
	local ____input_98 = input -- 1002
	local ____input_syncFrame_99 = input.syncFrame -- 1002
	local ____stageVp_91 = stageVp -- 1003
	local ____temp_92 = fe ~= nil and fe.screen or "title" -- 1005
	local ____storyRun_93 = storyRun -- 1007
	local ____isPlayMode_82 -- 1008
	if isPlayMode then -- 1008
		____isPlayMode_82 = fe and fe.cam -- 1008
	else -- 1008
		____isPlayMode_82 = nil -- 1008
	end -- 1008
	local ____input_94 = input -- 1009
	local ____temp_83 -- 1010
	if fe ~= nil then -- 1010
		____temp_83 = fe.contract:isAssistHintsEnabled() -- 1010
	else -- 1010
		____temp_83 = true -- 1010
	end -- 1010
	local ____temp_84 -- 1011
	if fe ~= nil then -- 1011
		____temp_84 = fe.audio:isAllMuted() -- 1011
	else -- 1011
		____temp_84 = false -- 1011
	end -- 1011
	local ____isFs_95 = isFs -- 1012
	local ____storyTalentBoxes_96 = storyTalentBoxes -- 1013
	local ____temp_85 -- 1014
	if p and fe then -- 1014
		____temp_85 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1014
	else -- 1014
		____temp_85 = nil -- 1014
	end -- 1014
	local ____temp_97 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1015
	local ____temp_90 = fe and fe.roguelikeUi:isLedgerOpen() -- 1016
	if ____temp_90 == nil then -- 1016
		____temp_90 = false -- 1016
	end -- 1016
	____input_syncFrame_99(____input_98, { -- 1002
		viewport = ____stageVp_91, -- 1003
		mode = 1, -- 1004
		screen = ____temp_92, -- 1005
		play = p, -- 1006
		run = ____storyRun_93, -- 1007
		cam = ____isPlayMode_82, -- 1008
		input = ____input_94, -- 1009
		assistHintsEnabled = ____temp_83, -- 1010
		isMuted = ____temp_84, -- 1011
		isFullscreen = ____isFs_95, -- 1012
		storyTalentBoxes = ____storyTalentBoxes_96, -- 1013
		escortDeathBoxes = ____temp_85, -- 1014
		ledgerBox = ____temp_97, -- 1015
		ledgerOpen = ____temp_90, -- 1016
		dt = frameDt -- 1017
	}) -- 1017
end -- 1017
function renderTouchOverlay() -- 1021
	if input ~= nil then -- 1021
		input:renderOverlay() -- 1022
	end -- 1022
end -- 1022
function tick(frameDt) -- 1025
	appClock = appClock + math.min( -- 1026
		0.05, -- 1026
		math.max(0, frameDt) -- 1026
	) -- 1026
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1027
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1028
	if w ~= viewW or h ~= viewH then -- 1028
		viewW = w -- 1030
		viewH = h -- 1031
		applySize() -- 1032
	end -- 1032
	if input == nil then -- 1032
		return -- 1035
	end -- 1035
	syncFrameAdapters(frameDt) -- 1037
	input:update(frameDt) -- 1038
	if input.userInteracted then -- 1038
		onFirstUserGesture() -- 1041
	end -- 1041
	if pendingWinSizeSaveTimer > 0 then -- 1041
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1044
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1044
			do -- 1044
				pcall(function() -- 1044
					if not App.fullScreen then -- 1044
						local ws = App.winSize -- 1048
						if ws.width >= 640 and ws.height >= 360 then -- 1048
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1050
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1051
							saveControlSettings(input.settings) -- 1052
						end -- 1052
					end -- 1052
				end) -- 1052
			end -- 1052
		end -- 1052
	end -- 1052
	if input.muteTogglePressed and fe ~= nil then -- 1052
		input.muteTogglePressed = false -- 1061
		local muted = fe.audio:toggleAllMuted() -- 1062
		input.settings.muted = muted -- 1063
		saveControlSettings(input.settings) -- 1064
	end -- 1064
	if input.fullscreenTogglePressed then -- 1064
		input.fullscreenTogglePressed = false -- 1067
		toggleFullscreen() -- 1068
	end -- 1068
	syncPowerMode() -- 1070
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1070
		startupNoticeShown = true -- 1072
		local rel = getReleaseConfig() -- 1073
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1073
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1075
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1075
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1077
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1077
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1079
		end -- 1079
	end -- 1079
	if input.artifactTogglePressed then -- 1079
		input.artifactTogglePressed = false -- 1083
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1083
			play:toggleArtifactWeapon() -- 1086
		end -- 1086
	end -- 1086
	if input.bottleCanceled and play ~= nil then -- 1086
		input.bottleCanceled = false -- 1090
		play:cancelBottleAim(input) -- 1091
	end -- 1091
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1091
		if fe:canPickStoryTalent(play) then -- 1091
			play:chooseTalent(input.pickRoom - 1) -- 1098
		end -- 1098
	end -- 1098
	input.pickRoom = 0 -- 1101
	tickFrontend(frameDt) -- 1102
	renderTouchOverlay() -- 1103
end -- 1103
function registerPlay() -- 1107
	local reg = _G.package.loaded -- 1108
	reg["watch.play"] = play -- 1109
	reg["watch.room"] = ROOMS[current + 1].key -- 1110
end -- 1110
function ensurePlay(resume) -- 1114
	if storyRun == nil then -- 1114
		storyRun = createRun(20261124, "debug", profile) -- 1118
	end -- 1118
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1120
	registerPlay() -- 1121
	clock:reset() -- 1122
	if fe ~= nil then -- 1122
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1124
	end -- 1124
end -- 1124
function applyRoomTransition(p) -- 1129
	if p.wantRoom == "" then -- 1129
		return false -- 1131
	end -- 1131
	local key = p.wantRoom -- 1133
	p.wantRoom = "" -- 1134
	local idx = -1 -- 1135
	local j = 0 -- 1136
	do -- 1136
		j = 0 -- 1137
		while j < #ROOMS do -- 1137
			if ROOMS[j + 1].key == key then -- 1137
				idx = j -- 1139
			end -- 1139
			j = j + 1 -- 1137
		end -- 1137
	end -- 1137
	if idx < 0 then -- 1137
		return false -- 1143
	end -- 1143
	local profileSaved = flushProfile() -- 1148
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1148
		p.restartStory = false -- 1150
		if fe ~= nil then -- 1150
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1152
			fe.screen = "epilogue" -- 1153
		end -- 1153
		if input ~= nil then -- 1153
			input:clearTransient(true) -- 1155
		end -- 1155
		return true -- 1156
	end -- 1156
	local leaving = p:drainEvents() -- 1158
	if p.restartStory then -- 1158
		local nextSource = storyRun and storyRun.source or "debug" -- 1160
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1161
		storyRun = createRun(nextSeed, nextSource, profile) -- 1162
	end -- 1162
	current = idx -- 1164
	ensurePlay() -- 1165
	local fresh = play -- 1166
	if fresh ~= nil then -- 1166
		if p.restartStory and ROOMS[current + 1].key == "prologue" and (storyRun and storyRun.source) == "official" then -- 1166
			fresh.phase = "prologue-wake" -- 1169
		end -- 1169
		fresh:adoptEvents(leaving) -- 1171
	end -- 1171
	if not p.restartStory then -- 1171
		saveCurrentSession() -- 1174
	end -- 1174
	clock:reset() -- 1176
	return true -- 1177
end -- 1177
function tickFrontend(frameDt) -- 1180
	if fe == nil or input == nil then -- 1180
		return -- 1182
	end -- 1182
	if fe.screen ~= "play" then -- 1182
		if profilePending() and flushProfileOnFrame() and play ~= nil then -- 1182
			clearFinishedAutosave(play) -- 1188
		end -- 1188
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1190
		input:consumeEdges() -- 1191
		if act.type == "splashDone" then -- 1191
			fe.menus:resetInput() -- 1193
			fe.screen = "title" -- 1194
		elseif act.type == "continue" then -- 1194
			if continueOfficialStory() == nil then -- 1194
				fe:showToast("读取存档失败", 2.2) -- 1197
			end -- 1197
		elseif act.type == "start" or act.type == "replayStory" then -- 1197
			if clearSessionForRestart() then -- 1197
				enterPlayRoom( -- 1200
					officialStartIndex(), -- 1200
					"official", -- 1200
					true -- 1200
				) -- 1200
			end -- 1200
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1200
			enterPlayRoom( -- 1202
				act.roomIndex, -- 1202
				"chapter", -- 1202
				false, -- 1202
				nil, -- 1202
				act.route -- 1202
			) -- 1202
		elseif act.type == "openChapters" then -- 1202
			fe.menus:openChapters() -- 1204
			fe.screen = "chapters" -- 1205
		elseif act.type == "openControls" then -- 1205
			fe.menus:resetInput() -- 1207
			fe.screen = "controls" -- 1208
		elseif act.type == "openSaves" then -- 1208
			fe.menus:openSaves(false) -- 1210
			fe.screen = "saves" -- 1211
		elseif act.type == "openSettings" then -- 1211
			fe.menus:openSettings() -- 1213
			fe.screen = "settings" -- 1214
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1214
			if loadOfficialSlot(act.slot) ~= nil then -- 1214
				fe:showToast( -- 1217
					"已读取" .. slotDisplayName(act.slot), -- 1217
					2 -- 1217
				) -- 1217
			else -- 1217
				fe:showToast("读取存档失败", 2.2) -- 1219
			end -- 1219
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1219
			deleteSaveSlotById(act.slot) -- 1222
		elseif act.type == "openHistory" then -- 1222
			fe.menus:openHistory(true) -- 1224
			fe.screen = "history" -- 1225
		elseif act.type == "backEpilogue" then -- 1225
			fe.menus:resetInput() -- 1227
			fe.screen = "epilogue" -- 1228
		elseif act.type == "backTitle" then -- 1228
			fe.menus:resetInput() -- 1230
			fe.screen = "title" -- 1231
		elseif act.type == "backPause" then -- 1231
			fe.menus:resetInput() -- 1233
			fe.screen = "play" -- 1234
		elseif act.type == "quit" then -- 1234
			quitGame() -- 1236
		end -- 1236
		return -- 1238
	end -- 1238
	if play == nil then -- 1238
		ensurePlay() -- 1243
	end -- 1243
	if play == nil then -- 1243
		return -- 1246
	end -- 1246
	local p = play -- 1248
	p.aimX = input.mx -- 1250
	p.aimY = input.my -- 1251
	local zoneTap = input.touchZoneTap -- 1253
	if zoneTap ~= "ledger:toggle" then -- 1253
		input.touchZoneTap = "" -- 1254
	end -- 1254
	if not p.paused and p.escortFailed then -- 1254
		local deathAction = "" -- 1258
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1258
			deathAction = "retry" -- 1260
		elseif zoneTap == "escort:title" then -- 1260
			deathAction = "title" -- 1262
		else -- 1262
			if input.navLeft or input.navPrevTab then -- 1262
				fe.roguelikeUi.deathSelected = 0 -- 1265
			elseif input.navRight or input.navNextTab then -- 1265
				fe.roguelikeUi.deathSelected = 1 -- 1267
			end -- 1267
			if input.pause.pressed or input.navBack then -- 1267
				deathAction = "title" -- 1270
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1270
				deathAction = "retry" -- 1272
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1272
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1274
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1274
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1277
			end -- 1277
		end -- 1277
		if deathAction == "retry" then -- 1277
			input:consumeEdges() -- 1281
			p:confirmEscortRestart() -- 1282
			applyRoomTransition(p) -- 1283
			return -- 1284
		end -- 1284
		if deathAction == "title" then -- 1284
			input:consumeEdges() -- 1287
			fe.audio:stopRoomTransient() -- 1288
			fe.menus:resetInput() -- 1289
			fe.screen = "title" -- 1290
			input:clearTransient(true) -- 1291
			return -- 1292
		end -- 1292
		input.pause.pressed = false -- 1294
		input.retry.pressed = false -- 1295
		input.fire.pressed = false -- 1296
	end -- 1296
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1296
		clock:reset() -- 1300
		fe:renderPlay( -- 1301
			frameDt, -- 1301
			p, -- 1301
			input, -- 1301
			stageVp.stageW, -- 1301
			stageVp.stageH -- 1301
		) -- 1301
		input:consumeEdges() -- 1302
		return -- 1303
	end -- 1303
	local offers = p:getStoryTalentOffers() -- 1306
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1306
		if fe.hud.talentSelected >= #offers then -- 1306
			fe.hud.talentSelected = 0 -- 1309
		end -- 1309
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1309
			local idx = __TS__ParseInt( -- 1312
				string.sub(zoneTap, 8), -- 1312
				10 -- 1312
			) -- 1312
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1312
				fe.hud.talentSelected = idx -- 1314
				input.fire.pressed = false -- 1315
			end -- 1315
		else -- 1315
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1318
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1321
			if totalDelta ~= 0 then -- 1321
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1323
				input.talentDelta = 0 -- 1324
			end -- 1324
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1324
				p:chooseTalent(fe.hud.talentSelected) -- 1327
				input.talentConfirm = false -- 1328
				input.fire.pressed = false -- 1329
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1329
				input.fire.pressed = false -- 1332
			end -- 1332
		end -- 1332
	end -- 1332
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1332
		if input.navConfirm then -- 1332
			input.interact.pressed = true -- 1340
		end -- 1340
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1342
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1342
			local profileSaved = flushProfile() -- 1344
			if profileSaved then -- 1344
				clearFinishedAutosave(p) -- 1345
			end -- 1345
			fe.audio:stopRoomTransient() -- 1346
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1347
			fe.screen = "epilogue" -- 1351
			input:clearTransient(true) -- 1352
			input:consumeEdges() -- 1353
			return -- 1354
		end -- 1354
	end -- 1354
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1354
		p:closeCraftBench() -- 1359
		input:consumeEdges() -- 1360
		return -- 1361
	end -- 1361
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1361
		input.pause.pressed = true -- 1364
		input.fire.pressed = false -- 1365
		input.fire.held = false -- 1366
		input.uiPressed = false -- 1367
	end -- 1367
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1367
		p.paused = true -- 1370
		p:cancelBottleAim(input) -- 1371
		saveCurrentSession() -- 1372
		fe.menus:openPause() -- 1373
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 1374
		input:clearTransient(true) -- 1375
		input:consumeEdges() -- 1376
	end -- 1376
	if p.paused then -- 1376
		clock:reset() -- 1381
		local pauseAct = fe:renderPlay( -- 1382
			frameDt, -- 1382
			p, -- 1382
			input, -- 1382
			stageVp.stageW, -- 1382
			stageVp.stageH -- 1382
		) -- 1382
		input:consumeEdges() -- 1383
		if pauseAct.type == "resume" then -- 1383
			p.paused = false -- 1385
		elseif pauseAct.type == "retry" then -- 1385
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1385
				p:restartEscortRun() -- 1388
				applyRoomTransition(p) -- 1389
			else -- 1389
				ensurePlay({checkpoint = p.checkpoint}) -- 1391
			end -- 1391
		elseif pauseAct.type == "openChapters" then -- 1391
			fe.audio:stopRoomTransient() -- 1394
			fe.audio:setPaused(false) -- 1395
			fe.menus:openChapters(current) -- 1396
			fe.screen = "chapters" -- 1397
		elseif pauseAct.type == "toggleFullscreen" then -- 1397
			toggleFullscreen() -- 1399
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1399
			saveToManualSlot(pauseAct.slot) -- 1401
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1401
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1401
				fe:showToast( -- 1404
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1404
					2 -- 1404
				) -- 1404
			else -- 1404
				fe:showToast("读取存档失败", 2.2) -- 1406
			end -- 1406
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1406
			deleteSaveSlotById(pauseAct.slot) -- 1409
		elseif pauseAct.type == "quit" then -- 1409
			quitGame() -- 1411
		elseif pauseAct.type == "toTitle" then -- 1411
			saveCurrentSession() -- 1413
			fe.menus:resetInput() -- 1414
			fe.screen = "title" -- 1415
		end -- 1415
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
lastAutosaveSig = "" -- 53
windowFocused = true -- 54
pendingWinSizeSaveTimer = -1 -- 56
startupNoticeShown = false -- 57
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 58
local function isReleaseBuild() -- 64
	return isReleaseMode() -- 65
end -- 64
local function handleBackButton() -- 154
	if fe == nil then -- 154
		return -- 156
	end -- 156
	if fe.screen == "splash" then -- 156
		fe.menus:resetSplash() -- 159
		fe.screen = "title" -- 160
		fe.menus:resetInput() -- 161
		return -- 162
	end -- 162
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 162
		fe.menus:triggerBack() -- 165
		return -- 166
	end -- 166
	if fe.screen == "title" then -- 166
		if not canQuitApp() then -- 166
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 170
			return -- 171
		end -- 171
		if appClock - lastBackPressClock <= 2 then -- 171
			quitGame() -- 174
		else -- 174
			lastBackPressClock = appClock -- 176
			fe:showToast("再按一次返回退出游戏", 2) -- 177
		end -- 177
		return -- 179
	end -- 179
	if fe.screen == "play" and play ~= nil then -- 179
		if play.escortFailed then -- 179
			fe.audio:stopRoomTransient() -- 183
			fe.menus:resetInput() -- 184
			fe.screen = "title" -- 185
			if input ~= nil then -- 185
				input:clearTransient(true) -- 186
			end -- 186
			return -- 187
		end -- 187
		if fe.roguelikeUi:isLedgerOpen() then -- 187
			fe.roguelikeUi:closeLedger() -- 190
			return -- 191
		end -- 191
		if play.paused then -- 191
			fe.menus:triggerBack() -- 194
			return -- 195
		end -- 195
		if play.craftBench.active then -- 195
			play:closeCraftBench() -- 198
			return -- 199
		end -- 199
		play.paused = true -- 201
		play:cancelBottleAim(input) -- 202
		saveCurrentSession() -- 203
		fe.menus:openPause() -- 204
		if input ~= nil then -- 204
			input:clearTransient(true) -- 205
		end -- 205
	end -- 205
end -- 154
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 214
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 216
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 216
		quitGame() -- 218
		return -- 219
	end -- 219
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 222
	if fe.screen == "splash" then -- 222
		fe.menus:resetSplash() -- 224
		fe.screen = "title" -- 225
		fe.menus:focusQuit("title") -- 226
		fe:showToast( -- 227
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 227
			2.6 -- 227
		) -- 227
		return -- 228
	end -- 228
	if fe.screen == "play" and play ~= nil then -- 228
		if fe.roguelikeUi:isLedgerOpen() then -- 228
			fe.roguelikeUi:closeLedger() -- 232
		end -- 232
		if not play.paused then -- 232
			if play.craftBench.active then -- 232
				play:closeCraftBench() -- 236
			end -- 236
			play.paused = true -- 238
			play:cancelBottleAim(input) -- 239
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
end -- 214
function ____exports.start(parent, _initialMode, startScreen) -- 561
	if _initialMode == nil then -- 561
		_initialMode = 1 -- 561
	end -- 561
	if startScreen == nil then -- 561
		startScreen = "title" -- 561
	end -- 561
	root = parent -- 562
	local loaded = loadSave() -- 566
	profile = loaded.state -- 567
	profileStatus = loaded.status -- 568
	profileDetail = loaded.detail -- 569
	fe = __TS__New(WatchFrontend, parent) -- 570
	fe.screen = startScreen -- 571
	if startScreen == "splash" then -- 571
		fe.menus:resetSplash() -- 573
	end -- 573
	fe.menus:refreshSaveSlots() -- 575
	fe:setVisible(true) -- 576
	input = __TS__New(Input) -- 578
	fe.audio:applyUserVolumes(input.settings) -- 579
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 580
	if input.settings.muted then -- 580
		fe.audio:setAllMuted(true) -- 582
	end -- 582
	fe.menus.onToggleFullscreen = function() -- 584
		toggleFullscreen() -- 585
	end -- 584
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 584
		do -- 584
			pcall(function() -- 584
				if input.settings.fullscreen then -- 584
					if not App.fullScreen then -- 584
						App.fullScreen = true -- 592
					end -- 592
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 592
					local curSize = App.winSize -- 595
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 595
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 598
					end -- 598
				end -- 598
			end) -- 598
		end -- 598
	end -- 598
	windowFocused = true -- 605
	lastAppliedIdle = nil -- 606
	startupNoticeShown = false -- 607
	syncPowerMode() -- 608
	input:attach( -- 609
		parent, -- 609
		{ -- 609
			onFirstUserGesture = function() -- 610
				onFirstUserGesture() -- 611
				if input ~= nil then -- 611
					input:markKeyboardActivity() -- 612
				end -- 612
			end, -- 610
			onToggleFullscreen = function() -- 614
				toggleFullscreen() -- 615
			end, -- 614
			onKeyDownEvent = function(____, key) -- 617
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 617
					if key == "1" or key == "2" or key == "3" then -- 617
						if input ~= nil then -- 617
							input:requestPickRoom(__TS__Number(key)) -- 620
						end -- 620
						return -- 621
					end -- 621
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 621
						play:toggleArtifactWeapon() -- 624
						return -- 625
					end -- 625
				end -- 625
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 628
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 628
					fe.menus:onKeyEvent(key) -- 630
				end -- 630
				if input ~= nil and (fe ~= nil and fe.screen == "play" and not inPausedPlay) then -- 630
					if key == "E" then -- 630
						input.interact.pressed = true -- 634
					elseif key == "Space" then -- 634
						input.jump.pressed = true -- 636
					elseif key == "Escape" then -- 636
						input.pause.pressed = true -- 638
					end -- 638
				end -- 638
			end -- 617
		} -- 617
	) -- 617
	parent:gslot( -- 645
		"AppChange", -- 645
		function(settingName) -- 645
			if input == nil or not isDesktopNative() then -- 645
				return -- 647
			end -- 647
			if settingName == "FullScreen" then -- 647
				do -- 647
					pcall(function() -- 647
						input.settings.fullscreen = App.fullScreen -- 651
						saveControlSettings(input.settings) -- 652
					end) -- 652
				end -- 652
			elseif settingName == "Size" then -- 652
				pendingWinSizeSaveTimer = 0.45 -- 657
			end -- 657
		end -- 645
	) -- 645
	parent:gslot( -- 662
		"AppEvent", -- 662
		function(eventType, payload) -- 662
			if eventType == "BackButton" then -- 662
				handleBackButton() -- 664
				return -- 665
			end -- 665
			if eventType == "WindowClose" then -- 665
				handleWindowClose(type(payload) == "number" and payload or nil) -- 668
				return -- 669
			end -- 669
			if eventType == "Quit" or eventType == "Shutdown" then -- 669
				flushProfile() -- 672
				saveCurrentSession() -- 673
				if input ~= nil then -- 673
					input:clearTransient(false) -- 674
				end -- 674
				return -- 675
			end -- 675
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 675
				windowFocused = false -- 678
				flushProfile() -- 679
				saveCurrentSession() -- 680
				if input ~= nil then -- 680
					input:clearTransient(true) -- 681
				end -- 681
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 681
					play.paused = true -- 683
					play:cancelBottleAim(input) -- 684
					fe.menus:openPause() -- 685
				end -- 685
				if fe ~= nil then -- 685
					fe.audio:setPaused(true) -- 688
				end -- 688
				syncPowerMode() -- 690
				return -- 691
			end -- 691
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then -- 691
				windowFocused = true -- 694
				if fe ~= nil then -- 694
					local paused = play ~= nil and play.paused and fe.screen == "play" -- 696
					fe.audio:setPaused(paused) -- 697
				end -- 697
				syncPowerMode() -- 699
			end -- 699
		end -- 662
	) -- 662
	viewW = View.size.width -- 703
	viewH = View.size.height -- 704
	applySize() -- 705
	local reg = _G.package.loaded -- 708
	reg["watch.input"] = input -- 709
	reg["watch.touch"] = input:getTouchRouter() -- 710
	reg["watch.gamepad"] = input:getGamepadRouter() -- 711
	reg["watch.fe"] = { -- 712
		setScreen = function(sc) -- 713
			if fe == nil then -- 713
				return -- 715
			end -- 715
			clock:reset() -- 717
			fe.screen = sc -- 718
			if sc == "splash" then -- 718
				fe.menus:resetSplash() -- 720
			elseif sc == "chapters" then -- 720
				fe.menus:openChapters() -- 722
			elseif sc == "epilogue" then -- 722
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 724
			elseif sc == "history" then -- 724
				fe.menus:openHistory(false) -- 729
			else -- 729
				fe.menus:resetInput() -- 731
			end -- 731
			if sc == "play" then -- 731
				ensurePlay() -- 734
			end -- 734
		end, -- 713
		jumpRoom = function(keyOrIdx) -- 737
			local idx = -1 -- 738
			if type(keyOrIdx) == "number" then -- 738
				idx = keyOrIdx -- 740
			else -- 740
				local k = 0 -- 742
				do -- 742
					k = 0 -- 743
					while k < #ROOMS do -- 743
						if ROOMS[k + 1].key == keyOrIdx then -- 743
							idx = k -- 745
						end -- 745
						k = k + 1 -- 743
					end -- 743
				end -- 743
			end -- 743
			if idx >= 0 and idx < #ROOMS then -- 743
				enterPlayRoom(idx, "debug") -- 750
			end -- 750
		end, -- 737
		getPlay = function() return play end, -- 753
		getFrontend = function() return fe end, -- 754
		startStory = function(seed) -- 756
			enterPlayRoom( -- 757
				officialStartIndex(), -- 757
				"official", -- 757
				true, -- 757
				seed -- 757
			) -- 757
			return play -- 758
		end, -- 756
		previewChapter = function(idx, routeOrSeed, seed) -- 761
			enterPlayRoom( -- 762
				idx, -- 762
				"chapter", -- 762
				false, -- 762
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 762
				type(routeOrSeed) == "string" and routeOrSeed or nil -- 763
			) -- 763
			return play -- 764
		end, -- 761
		getStoryRun = function() return storyRun end, -- 766
		getProfilePending = function() return profilePending() end, -- 767
		flushProfileNow = function() return flushProfile() end, -- 768
		getProfile = function() return profile end, -- 770
		getProfileStatus = function() return profileStatus end, -- 771
		getProfileDetail = function() return profileDetail end, -- 772
		useTestSave = function(name) -- 773
			setSaveFile(name) -- 774
			setSessionFile(name == "" and "" or name .. ".session") -- 775
			clearProfilePending() -- 776
			local loaded = loadSave() -- 777
			profile = loaded.state -- 778
			profileStatus = loaded.status -- 779
			profileDetail = loaded.detail -- 780
			if fe ~= nil then -- 780
				fe.menus:refreshSaveSlots() -- 781
			end -- 781
		end, -- 773
		useTestSession = function(name) -- 783
			setSessionFile(name) -- 784
			if fe ~= nil then -- 784
				fe.menus:refreshSaveSlots() -- 785
			end -- 785
		end, -- 783
		getSessionFile = getSessionFile, -- 787
		hasSessionSave = hasSessionSave, -- 788
		saveSessionNow = function() return saveCurrentSession() end, -- 789
		clearSessionNow = function() -- 790
			local ok = clearSession() -- 791
			if fe ~= nil then -- 791
				fe.menus:refreshSaveSlots() -- 792
			end -- 792
			return ok -- 793
		end, -- 790
		continueStory = function() return continueOfficialStory() end, -- 795
		listSaveSlots = function() return listSaveSlots() end, -- 796
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 797
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 798
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 799
		canSaveSession = function() return canSaveSession() end, -- 800
		saveNow = function() return saveSave(profile) end, -- 801
		getSaveFile = getSaveFile, -- 802
		isRelease = function() return isReleaseBuild() end, -- 803
		getReleaseVersion = function() -- 804
			local ____opt_57 = getReleaseConfig() -- 804
			return ____opt_57 and ____opt_57.version or "dev" -- 804
		end, -- 804
		toggleFullscreen = function() return toggleFullscreen() end, -- 805
		quitGame = function() return quitGame() end, -- 806
		handleBackButton = function() return handleBackButton() end, -- 807
		getViewport = function() return stageVp end, -- 808
		getTargetId = function() return getActiveTarget().id end, -- 809
		getTouchController = function() return input and input:getTouchControls() end, -- 810
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 811
		getGamepad = function() return input and input:getGamepadRouter() end, -- 812
		setGamepadSim = function(state) -- 813
			if input ~= nil then -- 813
				input:setGamepadSim(state) -- 814
			end -- 814
		end, -- 813
		injectTouch = function(phase, id, x, y, fromMouse) -- 816
			if input ~= nil then -- 816
				input:injectTouch( -- 817
					phase, -- 817
					id, -- 817
					x, -- 817
					y, -- 817
					fromMouse -- 817
				) -- 817
			end -- 817
		end, -- 816
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 819
		setInputMode = function(m) -- 820
			if input ~= nil then -- 820
				input:setInputMode(m) -- 821
			end -- 821
		end, -- 820
		setModePref = function(pref) -- 823
			if input ~= nil then -- 823
				input:setModePref(pref) -- 824
			end -- 824
		end, -- 823
		applyViewportForTest = function(w, h) -- 826
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 826
				testViewportOverride = {w = w, h = h} -- 828
				viewW = w -- 829
				viewH = h -- 830
			else -- 830
				testViewportOverride = nil -- 832
				viewW = View.size.width -- 833
				viewH = View.size.height -- 834
			end -- 834
			applySize() -- 836
			return stageVp -- 837
		end, -- 826
		getToast = function() return fe and fe:getToastText() or "" end -- 839
	} -- 839
	if startScreen == "play" then -- 839
		ensurePlay() -- 843
	end -- 843
	parent:schedule(function(frameDt) -- 846
		tick(frameDt) -- 847
		return false -- 848
	end) -- 846
end -- 561
return ____exports -- 561