-- [ts]: app.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__Number = ____lualib.__TS__Number -- 1
local __TS__ParseInt = ____lualib.__TS__ParseInt -- 1
local ____exports = {} -- 1
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, runWindowFitProbe, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, isScriptedPhaseLocked, resetGateHpBeforeRetry, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, startTutorialStage, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, menuVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastKbmActivitySeq, lastAppliedIdle, pendingWinSizeSaveTimer, pendingWindowFitProbe, startupNoticeShown, lastSafeSig, safeProbeTimer, WINDOW_FIT_MARGIN_W, WINDOW_FIT_MARGIN_H, WINDOW_FIT_MIN_W, WINDOW_FIT_MIN_H, WINDOW_FIT_MAX -- 1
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
local roomIndexByKey = ____rooms.roomIndexByKey -- 3
local ____input = require("Script.watch.input") -- 4
local Input = ____input.Input -- 4
local ____play = require("Script.watch.play") -- 5
local Play = ____play.Play -- 5
local ____play_prompts = require("Script.watch.fe.ui.play_prompts") -- 6
local isCutsceneBlockingPlay = ____play_prompts.isCutsceneBlockingPlay -- 6
local ____clock = require("Script.watch.clock") -- 7
local STEP = ____clock.STEP -- 7
local StepClock = ____clock.StepClock -- 7
local ____controls_config = require("Script.watch.controls_config") -- 8
local saveControlSettings = ____controls_config.saveControlSettings -- 8
local ____platform = require("Script.watch.platform") -- 9
local canQuitApp = ____platform.canQuitApp -- 12
local canToggleFullscreen = ____platform.canToggleFullscreen -- 13
local computeMenuViewport = ____platform.computeMenuViewport -- 14
local computeStageViewport = ____platform.computeStageViewport -- 15
local getReleaseConfig = ____platform.getReleaseConfig -- 16
local isDesktopNative = ____platform.isDesktopNative -- 17
local isMobilePlatform = ____platform.isMobilePlatform -- 18
local isReleaseMode = ____platform.isReleaseMode -- 19
local ____frontend = require("Script.watch.fe.frontend") -- 21
local WatchFrontend = ____frontend.WatchFrontend -- 21
local ____run = require("Script.watch.run") -- 22
local createArchive = ____run.createArchive -- 22
local createRun = ____run.createRun -- 22
local createStoryTalents = ____run.createStoryTalents -- 22
local normalizeLegacyTalent = ____run.normalizeLegacyTalent -- 22
local ____tutorial_stage = require("Script.watch.tutorial_stage") -- 23
local TUTORIAL_ROOM = ____tutorial_stage.TUTORIAL_ROOM -- 23
local ____save = require("Script.watch.save") -- 24
local emptySave = ____save.emptySave -- 25
local loadSave = ____save.loadSave -- 25
local saveSave = ____save.saveSave -- 25
local setSaveFile = ____save.setSaveFile -- 25
local getSaveFile = ____save.getSaveFile -- 25
local markProfilePending = ____save.markProfilePending -- 26
local flushSaveProfile = ____save.flushProfile -- 26
local clearProfilePending = ____save.clearProfilePending -- 26
local profilePending = ____save.profilePending -- 26
local saveSession = ____save.saveSession -- 27
local clearSession = ____save.clearSession -- 27
local hasSessionSave = ____save.hasSessionSave -- 27
local setSessionFile = ____save.setSessionFile -- 27
local getSessionFile = ____save.getSessionFile -- 27
local listSaveSlots = ____save.listSaveSlots -- 28
local loadSlot = ____save.loadSlot -- 28
local saveSlot = ____save.saveSlot -- 28
local deleteSlot = ____save.deleteSlot -- 28
local nowUnixSeconds = ____save.nowUnixSeconds -- 28
function safeSigOf(s) -- 73
	return (((((tostring(s.left) .. ",") .. tostring(s.right)) .. ",") .. tostring(s.top)) .. ",") .. tostring(s.bottom) -- 74
end -- 74
function trimUnusedCache() -- 77
	do -- 77
		pcall(function() -- 77
			Cache:removeUnused() -- 79
		end) -- 79
	end -- 79
	if fe ~= nil then -- 79
		fe.audio:prewarmUiAudio() -- 83
	end -- 83
end -- 83
function refreshViewportIfSafeChanged() -- 86
	if root == nil or viewW <= 0 or viewH <= 0 then -- 86
		return -- 88
	end -- 88
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 90
	local sig = safeSigOf(probe.safe) -- 91
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then -- 91
		applySize() -- 99
	end -- 99
end -- 99
function randomRunSeed() -- 103
	return math.max( -- 104
		1, -- 104
		math.floor(math.abs(App.rand)) % 2147483646 -- 104
	) -- 104
end -- 104
--- 根据窗口位置推断桌面尺寸，把超出桌面的窗口尺寸钳回可见范围；无需调整时返回 undefined。
function ____exports.fitWindowSizeToDesktop(winW, winH, posX, posY) -- 118
	if not (winW > 0) or not (winH > 0) then -- 118
		return nil -- 120
	end -- 120
	local fitW = winW -- 122
	local fitH = winH -- 123
	if posX < -2 then -- 123
		local desktopW = math.floor(posX * 2 + winW + 0.5) -- 126
		if desktopW >= WINDOW_FIT_MIN_W and desktopW <= WINDOW_FIT_MAX and desktopW < fitW then -- 126
			fitW = math.max(WINDOW_FIT_MIN_W, desktopW - WINDOW_FIT_MARGIN_W) -- 128
		end -- 128
	end -- 128
	if posY < -2 then -- 128
		local desktopH = math.floor(posY * 2 + winH + 0.5) -- 132
		if desktopH >= WINDOW_FIT_MIN_H and desktopH <= WINDOW_FIT_MAX and desktopH < fitH then -- 132
			fitH = math.max(WINDOW_FIT_MIN_H, desktopH - WINDOW_FIT_MARGIN_H) -- 134
		end -- 134
	end -- 134
	if fitW >= winW - 1 and fitH >= winH - 1 then -- 134
		return nil -- 138
	end -- 138
	return Size( -- 140
		math.floor(fitW + 0.5), -- 140
		math.floor(fitH + 0.5) -- 140
	) -- 140
end -- 118
function runWindowFitProbe(frameDt) -- 150
	if pendingWindowFitProbe < 0 then -- 150
		return -- 152
	end -- 152
	pendingWindowFitProbe = pendingWindowFitProbe - frameDt -- 154
	if pendingWindowFitProbe > 0 then -- 154
		return -- 156
	end -- 156
	pendingWindowFitProbe = -1 -- 158
	do -- 158
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 158
			if App.fullScreen then -- 158
				return true -- 161
			end -- 161
			local ws = App.winSize -- 163
			local pos = App.winPosition -- 164
			local fitted = ____exports.fitWindowSizeToDesktop(ws.width, ws.height, pos.x, pos.y) -- 165
			if fitted == nil then -- 165
				return true -- 167
			end -- 167
			App.winSize = fitted -- 169
			if input ~= nil then -- 169
				input.settings.winWidth = math.floor(fitted.width + 0.5) -- 171
				input.settings.winHeight = math.floor(fitted.height + 0.5) -- 172
				saveControlSettings(input.settings) -- 173
			end -- 173
			if fe ~= nil and ws.width > 0 and fitted.width < ws.width * 0.85 then -- 173
				fe:showToast("窗口超出屏幕，已自动缩小", 3.5) -- 176
			end -- 176
		end) -- 176
		if ____try and ____hasReturned then -- 176
			return ____returnValue -- 159
		end -- 159
	end -- 159
end -- 159
function syncPowerMode() -- 211
	if not isDesktopNative() then -- 211
		return -- 213
	end -- 213
	local audioFadingOut = fe ~= nil and fe.audio:isSuspendFadingOut() -- 217
	local wantIdle = not windowFocused and not audioFadingOut -- 218
	if lastAppliedIdle == wantIdle then -- 218
		return -- 220
	end -- 220
	lastAppliedIdle = wantIdle -- 222
	do -- 222
		pcall(function() -- 222
			App.idled = wantIdle -- 224
		end) -- 224
	end -- 224
end -- 224
function onFirstUserGesture() -- 230
	if audioUnlocked or fe == nil then -- 230
		return -- 232
	end -- 232
	audioUnlocked = true -- 234
	fe.audio:unlockAndResyncAfterGesture() -- 235
end -- 235
function toggleFullscreen() -- 238
	if not canToggleFullscreen() then -- 238
		return false -- 240
	end -- 240
	do -- 240
		local function ____catch() -- 240
			return true, false -- 251
		end -- 251
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 251
			local next = not App.fullScreen -- 243
			App.fullScreen = next -- 244
			if input ~= nil then -- 244
				input.settings.fullscreen = next -- 246
				saveControlSettings(input.settings) -- 247
			end -- 247
			return true, next -- 249
		end) -- 249
		if not ____try then -- 249
			____hasReturned, ____returnValue = ____catch() -- 249
		end -- 249
		if ____hasReturned then -- 249
			return ____returnValue -- 242
		end -- 242
	end -- 242
end -- 242
function slotDisplayName(slot) -- 255
	if slot == "auto" then -- 255
		return "自动存档" -- 256
	end -- 256
	if slot == 1 then -- 256
		return "档案一" -- 257
	end -- 257
	if slot == 2 then -- 257
		return "档案二" -- 258
	end -- 258
	return "档案三" -- 259
end -- 259
function quitGame(saveBeforeQuit) -- 262
	if saveBeforeQuit == nil then -- 262
		saveBeforeQuit = true -- 262
	end -- 262
	flushProfile() -- 263
	if saveBeforeQuit then -- 263
		saveCurrentSession() -- 264
	end -- 264
	if input ~= nil and isDesktopNative() then -- 264
		do -- 264
			pcall(function() -- 264
				input.settings.fullscreen = App.fullScreen -- 267
				if not App.fullScreen then -- 267
					local ws = App.winSize -- 269
					if ws.width >= 640 and ws.height >= 360 then -- 269
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 271
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 272
					end -- 272
				end -- 272
				saveControlSettings(input.settings) -- 275
			end) -- 275
		end -- 275
	end -- 275
	if input ~= nil then -- 275
		input:clearTransient(false) -- 280
	end -- 280
	if fe ~= nil then -- 280
		fe.audio:stopRoomTransient() -- 282
	end -- 282
	if not canQuitApp() then -- 282
		current = 0 -- 286
		play = nil -- 287
		clock:reset() -- 288
		if fe ~= nil then -- 288
			fe.audio:stopRoomTransient() -- 290
			fe.screen = "title" -- 291
			fe.menus:resetInput() -- 292
		end -- 292
		return -- 294
	end -- 294
	App:shutdown() -- 296
end -- 296
function canSaveSession() -- 413
	if fe == nil or play == nil or storyRun == nil then -- 413
		return false -- 415
	end -- 415
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 417
	if fe.screen ~= "play" and not pausedChapters then -- 417
		return false -- 419
	end -- 419
	if storyRun.source ~= "official" or play.run.source ~= "official" or play.run.finished then -- 419
		return false -- 422
	end -- 422
	if play.room.key == "tutorial" or play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 422
		return false -- 425
	end -- 425
	return true -- 427
end -- 427
function clearSessionForRestart(profileSaved) -- 431
	if profileSaved == nil then -- 431
		profileSaved = flushProfile() -- 431
	end -- 431
	if not profileSaved then -- 431
		if fe ~= nil then -- 431
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 433
		end -- 433
		return false -- 434
	end -- 434
	if not clearSession() then -- 434
		if fe ~= nil then -- 434
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 437
		end -- 437
		return false -- 438
	end -- 438
	if fe ~= nil then -- 438
		fe.menus:refreshSaveSlots() -- 440
	end -- 440
	return true -- 441
end -- 441
function exportSessionWithMeta() -- 444
	if play == nil then -- 444
		return nil -- 446
	end -- 446
	local snap = play:exportSession() -- 448
	snap.savedAt = nowUnixSeconds() -- 449
	snap.playSeconds = math.max( -- 450
		0, -- 450
		math.floor(runPlaySeconds) -- 450
	) -- 450
	return snap -- 451
end -- 451
function sessionMilestoneSignature(p) -- 454
	local inv = p.run.inventory -- 455
	local takenCount = 0 -- 456
	for k in pairs(p.run.taken) do -- 457
		if p.run.taken[k] == true then -- 457
			takenCount = takenCount + 1 -- 458
		end -- 458
	end -- 458
	local segCount = 0 -- 460
	for k in pairs(p.run.story.segments) do -- 461
		if p.run.story.segments[k] == true then -- 461
			segCount = segCount + 1 -- 462
		end -- 462
	end -- 462
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 464
end -- 464
function saveCurrentSession() -- 477
	if not canSaveSession() or play == nil then -- 477
		return false -- 479
	end -- 479
	local snap = exportSessionWithMeta() -- 481
	if snap == nil then -- 481
		return false -- 483
	end -- 483
	local ok = saveSession(snap) -- 485
	play.sessionDirty = not ok -- 486
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 487
	if ok then -- 487
		autosaveTimer = 0 -- 489
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 490
		lastAutosaveSig = sessionMilestoneSignature(play) -- 491
	end -- 491
	if fe ~= nil then -- 491
		fe.menus:refreshSaveSlots() -- 493
	end -- 493
	return ok -- 494
end -- 494
function saveToManualSlot(slot) -- 497
	if not canSaveSession() or play == nil then -- 497
		if fe ~= nil then -- 497
			fe:showToast("当前段落无法手动存档", 2) -- 499
		end -- 499
		return false -- 500
	end -- 500
	local snap = exportSessionWithMeta() -- 502
	if snap == nil then -- 502
		return false -- 504
	end -- 504
	local ok = saveSlot(slot, snap) -- 506
	if fe ~= nil then -- 506
		fe.menus:refreshSaveSlots() -- 507
	end -- 507
	if ok then -- 507
		if fe ~= nil then -- 507
			fe:showToast( -- 509
				"已保存至" .. slotDisplayName(slot), -- 509
				2 -- 509
			) -- 509
		end -- 509
	else -- 509
		if fe ~= nil then -- 509
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 511
		end -- 511
	end -- 511
	return ok -- 513
end -- 513
function deleteSaveSlotById(slot) -- 516
	local ok = deleteSlot(slot) -- 517
	if fe ~= nil then -- 517
		fe.menus:refreshSaveSlots() -- 518
	end -- 518
	if fe ~= nil then -- 518
		fe:showToast( -- 519
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 519
			2 -- 519
		) -- 519
	end -- 519
	return ok -- 520
end -- 520
function isScriptedPhaseLocked(roomKey, phase) -- 523
	if roomKey == "prologue" or roomKey == "city_night" then -- 523
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" then -- 523
			return true -- 527
		end -- 527
	end -- 527
	if roomKey == "gate" or roomKey == "city_night" then -- 527
		if phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" then -- 527
			return true -- 533
		end -- 533
	end -- 533
	if roomKey == "tower" then -- 533
		return phase == "tower-given" -- 537
	end -- 537
	return false -- 539
end -- 539
function resetGateHpBeforeRetry(p) -- 542
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then -- 542
		local previewHp = p:getGatePreviewHp() -- 545
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp -- 546
	end -- 546
end -- 546
function continueOfficialStory() -- 550
	return loadOfficialSlot("auto") -- 551
end -- 551
function loadOfficialSlot(slot) -- 554
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 554
		play:confirmEscortRestart() -- 557
		applyRoomTransition(play) -- 558
		if fe ~= nil then -- 558
			fe.screen = "play" -- 559
		end -- 559
		return play -- 560
	end -- 560
	local res = loadSlot(slot) -- 562
	if res.status ~= "ok" or res.state == nil then -- 562
		if fe ~= nil then -- 562
			fe.menus:refreshSaveSlots() -- 564
		end -- 564
		return nil -- 565
	end -- 565
	local s = res.state -- 567
	local idx = roomIndexByKey(s.roomKey) -- 568
	if idx < 0 then -- 568
		return nil -- 570
	end -- 570
	autosaveRetryAt = 0 -- 572
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 573
	autosaveTimer = 0 -- 574
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 575
	lastAutosaveSig = "" -- 576
	storyRun = createRun(s.seed, "official", profile) -- 577
	storyRun.checkpoint = s.checkpoint -- 578
	storyRun.story.route = s.route -- 579
	storyRun.story.hp = s.hp -- 580
	storyRun.story.maxHp = s.maxHp -- 581
	storyRun.story.hpAtGate = s.hpAtGate -- 582
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 583
	storyRun.story.settled = s.settled -- 584
	storyRun.story.phase = s.phase -- 585
	storyRun.story.countTick = s.countTick -- 586
	storyRun.story.phaseTick = s.phaseTick -- 587
	storyRun.story.handTicks = s.handTicks -- 588
	storyRun.story.handDone = s.handDone -- 589
	storyRun.story.lineSaid = s.lineSaid -- 590
	storyRun.story.tied = s.tied -- 591
	storyRun.story.carry = s.carry -- 592
	storyRun.story.escortDone = s.escortDone -- 593
	storyRun.story.craftedWeapon = s.craftedWeapon -- 594
	storyRun.story.equippedWeapon = s.equippedWeapon -- 595
	storyRun.inventory.wood = s.wood -- 596
	storyRun.inventory.bell = s.bell -- 597
	storyRun.inventory.scrap = s.scrap -- 598
	storyRun.inventory.wedge = s.wedge -- 599
	storyRun.inventory.ammo = s.ammo -- 600
	storyRun.inventory.shield = s.shield -- 601
	storyRun.inventory.pass = s.pass -- 602
	storyRun.inventory.quickbelt = s.quickbelt -- 603
	local k = 0 -- 604
	do -- 604
		k = 0 -- 605
		while k < #s.taken do -- 605
			storyRun.taken[s.taken[k + 1]] = true -- 606
			k = k + 1 -- 605
		end -- 605
	end -- 605
	do -- 605
		k = 0 -- 608
		while k < #s.segments do -- 608
			storyRun.story.segments[s.segments[k + 1]] = true -- 609
			k = k + 1 -- 608
		end -- 608
	end -- 608
	if s.campaignRoute ~= nil then -- 608
		storyRun.route = s.campaignRoute -- 612
	end -- 612
	if s.joined ~= nil then -- 612
		storyRun.joined = s.joined -- 615
	end -- 615
	if s.c1Latch ~= nil then -- 615
		storyRun.c1Latch = s.c1Latch -- 618
	end -- 618
	if s.c2Latch ~= nil then -- 618
		storyRun.c2Latch = s.c2Latch -- 621
	end -- 621
	if s.props ~= nil then -- 621
		do -- 621
			k = 0 -- 624
			while k < #s.props do -- 624
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 625
				local pid = parts[1] -- 626
				if pid ~= nil and pid ~= "" then -- 626
					local ____storyRun_props_42 = storyRun.props -- 628
					local ____temp_38 -- 629
					if parts[2] == nil then -- 629
						____temp_38 = true -- 629
					else -- 629
						____temp_38 = parts[2] == "1" -- 629
					end -- 629
					local ____temp_40 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 630
					local ____temp_41 = parts[4] == "1" -- 631
					local ____temp_39 -- 632
					if parts[5] == "1" then -- 632
						____temp_39 = true -- 632
					else -- 632
						____temp_39 = nil -- 632
					end -- 632
					____storyRun_props_42[pid] = {broken = ____temp_38, hp = ____temp_40, wedge = ____temp_41, revealed = ____temp_39} -- 628
				end -- 628
				k = k + 1 -- 624
			end -- 624
		end -- 624
	end -- 624
	local stTalents = createStoryTalents(s.seed) -- 637
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 637
		stTalents.randomState = s.talentSeed -- 639
	end -- 639
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 639
		stTalents.attempt = s.escortAttempt -- 642
	end -- 642
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 642
		stTalents.variant = s.escortVariant -- 645
	end -- 645
	stTalents.deferred = s.talentDeferred == true -- 647
	stTalents.room = s.talentRoom or "" -- 648
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 648
		do -- 648
			k = 0 -- 650
			while k < #s.talentRanks do -- 650
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 651
				local ____temp_43 -- 652
				if parts[1] ~= nil then -- 652
					____temp_43 = normalizeLegacyTalent(parts[1]) -- 652
				else -- 652
					____temp_43 = nil -- 652
				end -- 652
				local norm = ____temp_43 -- 652
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 653
				if norm ~= nil and rk > 0 then -- 653
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 655
				end -- 655
				k = k + 1 -- 650
			end -- 650
		end -- 650
	else -- 650
		stTalents.ranks.vitality = s.talentVitality or 0 -- 660
		stTalents.ranks.focus = s.talentReload or 0 -- 661
		stTalents.ranks.guard = s.talentGuard or 0 -- 662
		stTalents.ranks.salvage = s.talentCraft or 0 -- 663
	end -- 663
	if s.talentOffers ~= nil then -- 663
		do -- 663
			k = 0 -- 666
			while k < #s.talentOffers do -- 666
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 667
				if norm ~= nil then -- 667
					local ____stTalents_offers_44 = stTalents.offers -- 667
					____stTalents_offers_44[#____stTalents_offers_44 + 1] = norm -- 669
				end -- 669
				k = k + 1 -- 666
			end -- 666
		end -- 666
	end -- 666
	storyRun.story.talents = stTalents -- 673
	current = idx -- 674
	clock:reset() -- 675
	if fe ~= nil then -- 675
		fe.screen = "play" -- 677
	end -- 677
	play = nil -- 679
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 680
	local cur = play -- 681
	if cur ~= nil then -- 681
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 681
			cur.cartAxle = s.cartAxle -- 684
			cur.cartDocked = s.cartDocked -- 685
		end -- 685
		if (cur.room.key == "prologue" or cur.room.key == "city_night") and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 685
			cur.phase = "prologue-wake" -- 694
		end -- 694
		if cur.room.key == "gate" or cur.room.key == "city_night" and (string.find(s.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 694
			cur:restoreGateSession(s) -- 697
		end -- 697
		if cur.room.key == "north_road" and s.playerX ~= nil then -- 697
			if s.playerX >= 760 then -- 697
				cur.northCarryDone = true -- 700
			end -- 700
			if s.playerX >= 2460 then -- 700
				cur.northBenchRestDone = true -- 701
			end -- 701
		end -- 701
		if cur.room.key == "village" then -- 701
			if s.hasBottle == true then -- 701
				cur.hasBottle = true -- 704
			end -- 704
			if s.villagePassed == true then -- 704
				cur.passed = true -- 705
			end -- 705
		end -- 705
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 705
			cur.carryOn = true -- 709
			storyRun.story.carry = true -- 710
		end -- 710
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase) -- 712
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then -- 712
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth) -- 714
		end -- 714
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not ((cur.room.key == "gate" or cur.room.key == "city_night") and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then -- 714
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth) -- 719
		end -- 719
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then -- 719
			cur:restoreBracedShield(s.bracedShieldHp) -- 722
		end -- 722
		cur:protectResumeNpcOverlap() -- 724
		cur.cam.x = cur.player.x -- 725
		cur.cam.y = cur.player.y + 46 -- 726
		if fe ~= nil then -- 726
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH) -- 727
		end -- 727
	end -- 727
	return play -- 729
end -- 729
function flushProfile() -- 1068
	local cur = play -- 1069
	if cur ~= nil and cur.archiveDirty then -- 1069
		cur.archiveDirty = false -- 1071
		markProfilePending(profile) -- 1072
	end -- 1072
	local ok = flushSaveProfile() -- 1074
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 1075
	if not ok and cur ~= nil then -- 1075
		cur.archiveDirty = true -- 1077
	end -- 1077
	if fe ~= nil then -- 1077
		fe.menus:setArchiveState(profile) -- 1079
	end -- 1079
	return ok -- 1080
end -- 1080
function flushProfileOnFrame() -- 1083
	if profilePending() and appClock < profileRetryAt then -- 1083
		return false -- 1084
	end -- 1084
	return flushProfile() -- 1085
end -- 1085
function clearFinishedAutosave(p) -- 1088
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 1088
		return -- 1090
	end -- 1090
	if hasSessionSave() then -- 1090
		if not clearSession() then -- 1090
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 1093
			return -- 1094
		end -- 1094
		if fe ~= nil then -- 1094
			fe.menus:refreshSaveSlots() -- 1096
		end -- 1096
	end -- 1096
	finishedAutosaveRetryAt = nil -- 1098
end -- 1098
function officialStartIndex() -- 1102
	local mp = profile.museumPhase -- 1103
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 1104
	if inMuseum then -- 1104
		return math.max( -- 1106
			0, -- 1106
			roomIndexByKey("museum") -- 1106
		) -- 1106
	end -- 1106
	local cn = roomIndexByKey("city_night") -- 1108
	return cn >= 0 and cn or 0 -- 1109
end -- 1109
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 1112
	if roomKey == "gate" or roomKey == "city_night" then -- 1112
		if gatePreset == "injured" then -- 1112
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 1122
		end -- 1122
		return -- 1124
	end -- 1124
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then -- 1124
		targetRun.joined = true -- 1127
		return -- 1128
	end -- 1128
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1128
		targetRun.story.route = "child" -- 1132
		targetRun.story.settled = true -- 1133
		targetRun.story.countTick = 1440 -- 1134
	elseif roomKey == "gatepath" or roomKey == "north_road" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 1134
		targetRun.story.route = "soldier" -- 1137
		targetRun.story.settled = true -- 1138
		targetRun.joined = true -- 1139
		targetRun.story.handDone = true -- 1140
		targetRun.story.tied = true -- 1141
		local ____targetRun_story_89 = targetRun.story -- 1142
		targetRun.story.maxHpAtGate = 3 -- 1142
		____targetRun_story_89.hpAtGate = 3 -- 1142
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1142
			targetRun.story.carry = true -- 1144
		end -- 1144
		if roomKey == "escort4" or roomKey == "escort5" then -- 1144
			targetRun.inventory.wood = 2 -- 1147
			targetRun.inventory.bell = 1 -- 1148
		end -- 1148
		if roomKey == "escort3" or roomKey == "north_road" then -- 1148
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1151
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1152
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1153
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1154
		end -- 1154
	end -- 1154
end -- 1112
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset, zoneIdx) -- 1159
	if source == nil then -- 1159
		source = "debug" -- 1161
	end -- 1161
	if fresh == nil then -- 1161
		fresh = false -- 1162
	end -- 1162
	current = idx -- 1168
	clock:reset() -- 1169
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1169
		fe.audio:setAppSuspended(false) -- 1172
		fe.audio:diagEvent("enter-room-resume:" .. tostring(ROOMS[idx + 1] ~= nil and ROOMS[idx + 1].key or idx)) -- 1173
	end -- 1173
	if fe ~= nil then -- 1173
		fe.screen = "play" -- 1176
	end -- 1176
	play = nil -- 1178
	if fresh or source == "chapter" or storyRun == nil then -- 1178
		storyRun = createRun( -- 1181
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1181
			source, -- 1181
			profile -- 1181
		) -- 1181
		if fresh or source == "official" then -- 1181
			autosaveRetryAt = 0 -- 1183
			autosaveCooldown = 0 -- 1184
			runPlaySeconds = 0 -- 1185
			autosaveTimer = 0 -- 1186
			lastAutosaveSig = "" -- 1187
		end -- 1187
		if source == "chapter" then -- 1187
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1190
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1191
		end -- 1191
	else -- 1191
		storyRun.source = source -- 1194
	end -- 1194
	ensurePlay() -- 1196
	local firstPlay = play -- 1198
	if firstPlay ~= nil then -- 1198
		local key = ROOMS[current + 1].key -- 1200
		if key == "city_night" and zoneIdx ~= nil and zoneIdx > 0 then -- 1200
			firstPlay:applyCityNightZone(zoneIdx) -- 1202
			if fe ~= nil then -- 1202
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1203
			end -- 1203
		elseif key == "north_road" and zoneIdx ~= nil then -- 1203
			firstPlay:applyNorthRoadZone(zoneIdx) -- 1205
			if fe ~= nil then -- 1205
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1206
			end -- 1206
		elseif (key == "prologue" or key == "city_night") and (fresh and source == "official" or source == "chapter") then -- 1206
			firstPlay.phase = "prologue-wake" -- 1209
		end -- 1209
	end -- 1209
	flushProfile() -- 1212
end -- 1212
function startTutorialStage() -- 1216
	clock:reset() -- 1217
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1217
		fe.audio:setAppSuspended(false) -- 1219
		fe.audio:diagEvent("enter-tutorial-resume") -- 1220
	end -- 1220
	if fe ~= nil then -- 1220
		fe.screen = "play" -- 1223
	end -- 1223
	local tutRun = createRun( -- 1225
		20261204, -- 1225
		"tutorial", -- 1225
		createArchive() -- 1225
	) -- 1225
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1226
	local reg = _G.package.loaded -- 1227
	reg["watch.play"] = play -- 1228
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1229
	if fe ~= nil then -- 1229
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1231
	end -- 1231
	return play -- 1233
end -- 1233
function applySize() -- 1236
	if root == nil then -- 1236
		return -- 1238
	end -- 1238
	root.size = Size(viewW, viewH) -- 1240
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1241
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1242
	menuVp = computeMenuViewport(stageVp) -- 1243
	lastSafeSig = safeSigOf(stageVp.safe) -- 1244
	if input ~= nil then -- 1244
		input:setStageViewport(stageVp) -- 1246
	end -- 1246
	if fe ~= nil then -- 1246
		fe:setStagePlacement(stageVp) -- 1249
	end -- 1249
end -- 1249
function syncFrameAdapters(frameDt) -- 1253
	if input == nil then -- 1253
		return -- 1255
	end -- 1255
	local target = input.target -- 1257
	if not target.supportsTouch and not target.supportsGamepad then -- 1257
		return -- 1259
	end -- 1259
	local p = play -- 1261
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1262
	local pausedPlay = isPlayMode and p ~= nil and p.paused -- 1264
	local fullscreenUi = fe ~= nil and fe:shouldUseFullscreenUi(pausedPlay) -- 1265
	local uiVp = fullscreenUi and menuVp or stageVp -- 1266
	local storyTalentBoxes = not fullscreenUi and target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1267
		p, -- 1269
		stageVp.stageW, -- 1269
		stageVp.stageH, -- 1269
		input:isTouchMode() -- 1269
	) or ({}) -- 1269
	local isFs = false -- 1272
	if target:canToggleFullscreen() then -- 1272
		do -- 1272
			local function ____catch() -- 1272
				isFs = false -- 1277
			end -- 1277
			local ____try = pcall(function() -- 1277
				isFs = App.fullScreen -- 1275
			end) -- 1275
			if not ____try then -- 1275
				____catch() -- 1275
			end -- 1275
		end -- 1275
	end -- 1275
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1280
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait and not fullscreenUi -- 1282
	local hudPauseBox = not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1283
	local tutorialQuick = not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and p.room.key == "tutorial" and p.tutorialGuide ~= nil and p.tutorialGuide.completed ~= true and not p.paused and fe:getTutorialQuickBoxes(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1289
	local ____temp_96 -- 1293
	if not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.reloadOpen and not p.craftBench.active and not p.talentModalActive and not p.escortFailed then -- 1293
		____temp_96 = fe:getJitTipCloseRect(stageVp.stageW, stageVp.stageH) -- 1295
	else -- 1295
		____temp_96 = nil -- 1296
	end -- 1296
	local jitTipClose = ____temp_96 -- 1293
	local ____input_128 = input -- 1297
	local ____input_syncFrame_129 = input.syncFrame -- 1297
	local ____temp_123 = fe ~= nil and fe.screen or "title" -- 1300
	local ____storyRun_124 = storyRun -- 1302
	local ____isPlayMode_99 -- 1303
	if isPlayMode then -- 1303
		____isPlayMode_99 = fe and fe.cam -- 1303
	else -- 1303
		____isPlayMode_99 = nil -- 1303
	end -- 1303
	local ____input_125 = input -- 1304
	local ____temp_100 -- 1305
	if fe ~= nil then -- 1305
		____temp_100 = fe.contract:isAssistHintsEnabled() -- 1305
	else -- 1305
		____temp_100 = true -- 1305
	end -- 1305
	local ____temp_101 -- 1306
	if fe ~= nil then -- 1306
		____temp_101 = fe.audio:isAllMuted() -- 1306
	else -- 1306
		____temp_101 = false -- 1306
	end -- 1306
	local ____isFs_126 = isFs -- 1307
	local ____storyTalentBoxes_127 = storyTalentBoxes -- 1308
	local ____temp_102 -- 1309
	if not fullscreenUi and p and fe then -- 1309
		____temp_102 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1309
	else -- 1309
		____temp_102 = nil -- 1309
	end -- 1309
	local ____fullscreenUi_105 -- 1310
	if fullscreenUi then -- 1310
		____fullscreenUi_105 = nil -- 1310
	else -- 1310
		____fullscreenUi_105 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1310
	end -- 1310
	local ____fullscreenUi_108 -- 1311
	if fullscreenUi then -- 1311
		____fullscreenUi_108 = nil -- 1311
	else -- 1311
		____fullscreenUi_108 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1311
	end -- 1311
	local ____temp_113 -- 1312
	if not fullscreenUi and (p and p.reloadOpen) then -- 1312
		____temp_113 = fe and fe:getReloadWheelLayout() -- 1312
	else -- 1312
		____temp_113 = nil -- 1312
	end -- 1312
	local ____temp_118 -- 1313
	if not fullscreenUi and (p and p.craftBench.active) then -- 1313
		____temp_118 = fe and fe:getCraftBenchSelectedIndex() -- 1313
	else -- 1313
		____temp_118 = nil -- 1313
	end -- 1313
	local ____temp_122 = not fullscreenUi -- 1314
	if ____temp_122 then -- 1314
		local ____temp_121 = fe and fe.roguelikeUi:isLedgerOpen() -- 1314
		if ____temp_121 == nil then -- 1314
			____temp_121 = false -- 1314
		end -- 1314
		____temp_122 = ____temp_121 -- 1314
	end -- 1314
	____input_syncFrame_129(____input_128, { -- 1297
		viewport = uiVp, -- 1298
		mode = 1, -- 1299
		screen = ____temp_123, -- 1300
		play = p, -- 1301
		run = ____storyRun_124, -- 1302
		cam = ____isPlayMode_99, -- 1303
		input = ____input_125, -- 1304
		assistHintsEnabled = ____temp_100, -- 1305
		isMuted = ____temp_101, -- 1306
		isFullscreen = ____isFs_126, -- 1307
		storyTalentBoxes = ____storyTalentBoxes_127, -- 1308
		escortDeathBoxes = ____temp_102, -- 1309
		ledgerBox = ____fullscreenUi_105, -- 1310
		talentToggleBox = ____fullscreenUi_108, -- 1311
		reloadWheelLayout = ____temp_113, -- 1312
		craftSelectedIdx = ____temp_118, -- 1313
		ledgerOpen = ____temp_122, -- 1314
		settingsOpen = settingsOpen, -- 1315
		hudPauseBox = hudPauseBox, -- 1316
		tutorialQuick = tutorialQuick, -- 1317
		jitTipClose = jitTipClose, -- 1318
		dt = frameDt -- 1319
	}) -- 1319
end -- 1319
function renderTouchOverlay() -- 1323
	if input ~= nil then -- 1323
		input:renderOverlay() -- 1324
	end -- 1324
end -- 1324
function tick(frameDt) -- 1327
	appClock = appClock + math.min( -- 1328
		0.05, -- 1328
		math.max(0, frameDt) -- 1328
	) -- 1328
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1329
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1330
	if w ~= viewW or h ~= viewH then -- 1330
		viewW = w -- 1332
		viewH = h -- 1333
		applySize() -- 1334
	elseif isMobilePlatform() then -- 1334
		safeProbeTimer = safeProbeTimer + math.min( -- 1337
			0.1, -- 1337
			math.max(0, frameDt) -- 1337
		) -- 1337
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1337
			safeProbeTimer = 0 -- 1339
			refreshViewportIfSafeChanged() -- 1340
		end -- 1340
	end -- 1340
	if input == nil then -- 1340
		return -- 1344
	end -- 1344
	local prevInputMode = input.inputMode -- 1346
	runWindowFitProbe(frameDt) -- 1347
	syncFrameAdapters(frameDt) -- 1348
	input:update(frameDt) -- 1349
	if input.inputMode ~= prevInputMode then -- 1349
		syncFrameAdapters(0) -- 1352
	end -- 1352
	if input.userInteracted then -- 1352
		onFirstUserGesture() -- 1356
	end -- 1356
	if input.kbmActivitySeq ~= lastKbmActivitySeq then -- 1356
		lastKbmActivitySeq = input.kbmActivitySeq -- 1361
		if not windowFocused then -- 1361
			windowFocused = true -- 1363
			syncPowerMode() -- 1364
		end -- 1364
	end -- 1364
	if fe ~= nil and windowFocused and fe.audio:isAppSuspended() then -- 1364
		local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 1370
		fe.audio:setPaused(pausedNow) -- 1371
		fe.audio:setAppSuspended(false) -- 1372
		fe.audio:diagEvent("watchdog-resume") -- 1373
	end -- 1373
	if pendingWinSizeSaveTimer > 0 then -- 1373
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1376
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1376
			do -- 1376
				pcall(function() -- 1376
					if not App.fullScreen then -- 1376
						local ws = App.winSize -- 1380
						if ws.width >= 640 and ws.height >= 360 then -- 1380
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1382
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1383
							saveControlSettings(input.settings) -- 1384
						end -- 1384
					end -- 1384
				end) -- 1384
			end -- 1384
		end -- 1384
	end -- 1384
	if input.muteTogglePressed and fe ~= nil then -- 1384
		input.muteTogglePressed = false -- 1393
		local muted = fe.audio:toggleAllMuted() -- 1394
		input.settings.muted = muted -- 1395
		saveControlSettings(input.settings) -- 1396
	end -- 1396
	if input.fullscreenTogglePressed then -- 1396
		input.fullscreenTogglePressed = false -- 1399
		toggleFullscreen() -- 1400
	end -- 1400
	syncPowerMode() -- 1402
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1402
		startupNoticeShown = true -- 1404
		local rel = getReleaseConfig() -- 1405
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1405
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1407
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1407
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1409
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1409
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1411
		end -- 1411
	end -- 1411
	if input.artifactTogglePressed then -- 1411
		input.artifactTogglePressed = false -- 1415
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1415
			play:toggleArtifactWeapon() -- 1418
		end -- 1418
	end -- 1418
	if input.bottleCanceled and play ~= nil then -- 1418
		input.bottleCanceled = false -- 1422
		play:cancelBottleAim(input) -- 1423
	end -- 1423
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1423
		if fe:canPickStoryTalent(play) then -- 1423
			play:chooseTalent(input.pickRoom - 1) -- 1430
		end -- 1430
	end -- 1430
	input.pickRoom = 0 -- 1433
	tickFrontend(frameDt) -- 1434
	renderTouchOverlay() -- 1435
end -- 1435
function registerPlay() -- 1439
	local reg = _G.package.loaded -- 1440
	reg["watch.play"] = play -- 1441
	reg["watch.room"] = ROOMS[current + 1].key -- 1442
end -- 1442
function ensurePlay(resume) -- 1446
	if storyRun == nil then -- 1446
		storyRun = createRun(20261124, "debug", profile) -- 1450
	end -- 1450
	finishedAutosaveRetryAt = 0 -- 1452
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1453
	registerPlay() -- 1454
	clock:reset() -- 1455
	if fe ~= nil then -- 1455
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1457
	end -- 1457
end -- 1457
function applyRoomTransition(p) -- 1462
	if p.wantRoom == "" then -- 1462
		return false -- 1464
	end -- 1464
	local key = p.wantRoom -- 1466
	p.wantRoom = "" -- 1467
	local idx = roomIndexByKey(key) -- 1468
	if idx < 0 then -- 1468
		return false -- 1470
	end -- 1470
	local profileSaved = flushProfile() -- 1475
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1475
		p.restartStory = false -- 1477
		if fe ~= nil then -- 1477
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1479
			fe.screen = "epilogue" -- 1480
		end -- 1480
		if input ~= nil then -- 1480
			input:clearTransient(true) -- 1482
		end -- 1482
		return true -- 1483
	end -- 1483
	local leaving = p:drainEvents() -- 1485
	if p.restartStory then -- 1485
		local nextSource = storyRun and storyRun.source or "debug" -- 1487
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1488
		storyRun = createRun(nextSeed, nextSource, profile) -- 1489
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1489
		storyRun.story.hp = storyRun.story.maxHp -- 1492
	end -- 1492
	current = idx -- 1494
	trimUnusedCache() -- 1495
	ensurePlay() -- 1496
	local fresh = play -- 1497
	if fresh ~= nil then -- 1497
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then -- 1497
			fresh.phase = "prologue-wake" -- 1500
		end -- 1500
		fresh:adoptEvents(leaving) -- 1502
	end -- 1502
	if not p.restartStory then -- 1502
		saveCurrentSession() -- 1505
	end -- 1505
	clock:reset() -- 1507
	return true -- 1508
end -- 1508
function tickFrontend(frameDt) -- 1511
	if fe == nil or input == nil then -- 1511
		return -- 1513
	end -- 1513
	if fe.screen ~= "play" then -- 1513
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1518
		local ____profilePending_result_142 -- 1519
		if profilePending() then -- 1519
			____profilePending_result_142 = flushProfileOnFrame() -- 1519
		else -- 1519
			____profilePending_result_142 = retryCleanup -- 1519
		end -- 1519
		local resumeCleanup = ____profilePending_result_142 -- 1519
		if resumeCleanup and play ~= nil then -- 1519
			clearFinishedAutosave(play) -- 1521
		end -- 1521
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1523
		input:consumeEdges() -- 1524
		if act.type == "splashDone" then -- 1524
			fe.menus:resetInput() -- 1526
			fe.screen = "title" -- 1527
		elseif act.type == "continue" then -- 1527
			if continueOfficialStory() == nil then -- 1527
				fe:showToast("读取存档失败", 2.2) -- 1530
			end -- 1530
		elseif act.type == "start" or act.type == "replayStory" then -- 1530
			if clearSessionForRestart() then -- 1530
				enterPlayRoom( -- 1533
					officialStartIndex(), -- 1533
					"official", -- 1533
					true -- 1533
				) -- 1533
			end -- 1533
		elseif act.type == "startTutorial" then -- 1533
			startTutorialStage() -- 1535
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1535
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1535
				fe.menus:confirmUnsavedExit(act) -- 1538
			else -- 1538
				enterPlayRoom( -- 1540
					act.roomIndex, -- 1540
					"chapter", -- 1540
					false, -- 1540
					nil, -- 1540
					act.route, -- 1540
					act.gatePreset, -- 1540
					act.zoneIdx -- 1540
				) -- 1540
			end -- 1540
		elseif act.type == "openChapters" then -- 1540
			fe.menus:setArchiveState(profile) -- 1543
			fe.menus:refreshSaveSlots() -- 1544
			fe.menus:openChapters() -- 1545
			fe.screen = "chapters" -- 1546
		elseif act.type == "openControls" then -- 1546
			fe.menus:resetInput() -- 1548
			fe.screen = "controls" -- 1549
		elseif act.type == "openSaves" then -- 1549
			fe.menus:openSaves(false) -- 1551
			fe.screen = "saves" -- 1552
		elseif act.type == "openSettings" then -- 1552
			fe.menus:openSettings() -- 1554
			fe.screen = "settings" -- 1555
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1555
			if loadOfficialSlot(act.slot) ~= nil then -- 1555
				fe:showToast( -- 1558
					"已读取" .. slotDisplayName(act.slot), -- 1558
					2 -- 1558
				) -- 1558
			else -- 1558
				fe:showToast("读取存档失败", 2.2) -- 1560
			end -- 1560
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1560
			deleteSaveSlotById(act.slot) -- 1563
		elseif act.type == "openHistory" then -- 1563
			fe.menus:openHistory(true) -- 1565
			fe.screen = "history" -- 1566
		elseif act.type == "backEpilogue" then -- 1566
			fe.menus:resetInput() -- 1568
			fe.screen = "epilogue" -- 1569
		elseif act.type == "backTitle" then -- 1569
			fe.menus:resetInput() -- 1571
			fe.screen = "title" -- 1572
		elseif act.type == "backPause" then -- 1572
			fe.menus:resetInput() -- 1574
			fe.screen = "play" -- 1575
		elseif act.type == "quit" then -- 1575
			quitGame() -- 1577
		end -- 1577
		return -- 1579
	end -- 1579
	if play == nil then -- 1579
		ensurePlay() -- 1584
	end -- 1584
	if play == nil then -- 1584
		return -- 1587
	end -- 1587
	local p = play -- 1589
	p.aimX = input.mx -- 1591
	p.aimY = input.my -- 1592
	local zoneTap = input.touchZoneTap -- 1594
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1594
		input.touchZoneTap = "" -- 1595
	end -- 1595
	if not p.paused and zoneTap ~= "" then -- 1595
		if zoneTap == "tactical:use" then -- 1595
			p:useTacticalItem() -- 1600
			input.fire.pressed = false -- 1601
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1601
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1603
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1603
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1605
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1605
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1607
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1607
			fe.roguelikeUi:closeLedger() -- 1609
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 1610
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1610
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1612
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1612
			fe:confirmCraftBenchFromTouch(p) -- 1614
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1614
			local cIdx = __TS__ParseInt( -- 1616
				string.sub(zoneTap, 12), -- 1616
				10 -- 1616
			) -- 1616
			if cIdx >= 0 then -- 1616
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1618
			end -- 1618
		elseif zoneTap == "tutorial:reset" and p.room.key == "tutorial" then -- 1618
			local ____opt_145 = p.tutorialDirector -- 1618
			if ____opt_145 ~= nil then -- 1618
				____opt_145:resetStep(p) -- 1621
			end -- 1621
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1622
			input.fire.pressed = false -- 1623
		elseif zoneTap == "tutorial:skip" and p.room.key == "tutorial" then -- 1623
			local ____opt_147 = p.tutorialDirector -- 1623
			if ____opt_147 ~= nil then -- 1623
				____opt_147:skipStep(p) -- 1625
			end -- 1625
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1626
			input.fire.pressed = false -- 1627
		elseif zoneTap == "jit:dismiss" then -- 1627
			local jitKind = fe.jitTip.activeKind -- 1629
			if jitKind == "reload" and not input.settings.reloadTipSeen then -- 1629
				input.settings.reloadTipSeen = true -- 1631
				saveControlSettings(input.settings) -- 1632
			elseif jitKind == "craft" and not input.settings.craftTipSeen then -- 1632
				input.settings.craftTipSeen = true -- 1634
				saveControlSettings(input.settings) -- 1635
			end -- 1635
			fe.jitTip:dismiss() -- 1637
			input.fire.pressed = false -- 1638
		end -- 1638
	end -- 1638
	if not p.paused and p.escortFailed then -- 1638
		local deathAction = "" -- 1644
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1644
			deathAction = "retry" -- 1646
		elseif zoneTap == "escort:title" then -- 1646
			deathAction = "title" -- 1648
		else -- 1648
			if input.navLeft or input.navPrevTab then -- 1648
				fe.roguelikeUi.deathSelected = 0 -- 1651
			elseif input.navRight or input.navNextTab then -- 1651
				fe.roguelikeUi.deathSelected = 1 -- 1653
			end -- 1653
			if input.pause.pressed or input.navBack then -- 1653
				deathAction = "title" -- 1656
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1656
				deathAction = "retry" -- 1658
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1658
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1660
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1660
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1663
			end -- 1663
		end -- 1663
		if deathAction == "retry" then -- 1663
			input:consumeEdges() -- 1667
			p:confirmEscortRestart() -- 1668
			applyRoomTransition(p) -- 1669
			return -- 1670
		end -- 1670
		if deathAction == "title" then -- 1670
			input:consumeEdges() -- 1673
			fe.audio:stopRoomTransient() -- 1674
			fe.menus:resetInput() -- 1675
			fe.screen = "title" -- 1676
			input:clearTransient(true) -- 1677
			return -- 1678
		end -- 1678
		input.pause.pressed = false -- 1680
		input.retry.pressed = false -- 1681
		input.fire.pressed = false -- 1682
	end -- 1682
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1682
		clock:reset() -- 1686
		fe:renderPlay( -- 1687
			frameDt, -- 1687
			p, -- 1687
			input, -- 1687
			stageVp.stageW, -- 1687
			stageVp.stageH -- 1687
		) -- 1687
		input:consumeEdges() -- 1688
		return -- 1689
	end -- 1689
	local offers = p:getStoryTalentOffers() -- 1692
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1692
		if fe.hud.talentSelected >= #offers then -- 1692
			fe.hud.talentSelected = 0 -- 1695
		end -- 1695
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1695
			local idx = __TS__ParseInt( -- 1698
				string.sub(zoneTap, 8), -- 1698
				10 -- 1698
			) -- 1698
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1698
				fe.hud.talentSelected = idx -- 1700
				input.fire.pressed = false -- 1701
			end -- 1701
		else -- 1701
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1704
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1707
			if totalDelta ~= 0 then -- 1707
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1709
				input.talentDelta = 0 -- 1710
			end -- 1710
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1710
				p:chooseTalent(fe.hud.talentSelected) -- 1713
				input.talentConfirm = false -- 1714
				input.fire.pressed = false -- 1715
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1715
				input.fire.pressed = false -- 1718
			end -- 1718
		end -- 1718
	end -- 1718
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1718
		if input.navConfirm then -- 1718
			input.interact.pressed = true -- 1726
		end -- 1726
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1728
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1728
			local profileSaved = flushProfile() -- 1730
			if profileSaved then -- 1730
				clearFinishedAutosave(p) -- 1731
			end -- 1731
			fe.audio:stopRoomTransient() -- 1732
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1733
			fe.screen = "epilogue" -- 1737
			input:clearTransient(true) -- 1738
			input:consumeEdges() -- 1739
			return -- 1740
		end -- 1740
	end -- 1740
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1740
		p:closeCraftBench() -- 1745
		input:consumeEdges() -- 1746
		return -- 1747
	end -- 1747
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1747
		input.pause.pressed = true -- 1750
		input.fire.pressed = false -- 1751
		input.fire.held = false -- 1752
		input.uiPressed = false -- 1753
	end -- 1753
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1753
		p.paused = true -- 1756
		p:cancelBottleAim(input) -- 1757
		saveCurrentSession() -- 1758
		fe.menus:openPause() -- 1759
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 1760
		input:clearTransient(true) -- 1761
		input:consumeEdges() -- 1762
	end -- 1762
	if p.paused then -- 1762
		clock:reset() -- 1767
		local pauseAct = fe:renderPlay( -- 1768
			frameDt, -- 1768
			p, -- 1768
			input, -- 1768
			stageVp.stageW, -- 1768
			stageVp.stageH -- 1768
		) -- 1768
		input:consumeEdges() -- 1769
		if pauseAct.type == "resume" then -- 1769
			p.paused = false -- 1771
		elseif pauseAct.type == "tutorialResetStep" then -- 1771
			p.paused = false -- 1773
			local ____opt_149 = p.tutorialDirector -- 1773
			if ____opt_149 ~= nil then -- 1773
				____opt_149:resetStep(p) -- 1774
			end -- 1774
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1775
		elseif pauseAct.type == "tutorialSkipStep" then -- 1775
			p.paused = false -- 1777
			local ____opt_151 = p.tutorialDirector -- 1777
			if ____opt_151 ~= nil then -- 1777
				____opt_151:skipStep(p) -- 1778
			end -- 1778
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1779
		elseif pauseAct.type == "retry" then -- 1779
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1779
				p:restartEscortRun() -- 1782
				applyRoomTransition(p) -- 1783
			else -- 1783
				resetGateHpBeforeRetry(p) -- 1785
				ensurePlay({checkpoint = p.checkpoint}) -- 1786
			end -- 1786
		elseif pauseAct.type == "openChapters" then -- 1786
			fe.audio:stopRoomTransient() -- 1789
			fe.audio:setPaused(false) -- 1790
			fe.menus:setArchiveState(profile) -- 1791
			fe.menus:refreshSaveSlots() -- 1792
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or nil) -- 1793
			fe.menus:openChapters(current, p.storyRoute, activeZone) -- 1798
			fe.screen = "chapters" -- 1799
		elseif pauseAct.type == "toggleFullscreen" then -- 1799
			toggleFullscreen() -- 1801
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1801
			saveToManualSlot(pauseAct.slot) -- 1803
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1803
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1803
				fe:showToast( -- 1806
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1806
					2 -- 1806
				) -- 1806
			else -- 1806
				fe:showToast("读取存档失败", 2.2) -- 1808
			end -- 1808
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1808
			deleteSaveSlotById(pauseAct.slot) -- 1811
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1811
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1811
				fe.menus:confirmUnsavedExit(pauseAct) -- 1814
			elseif pauseAct.type == "quit" then -- 1814
				quitGame(false) -- 1816
			else -- 1816
				fe.menus:refreshSaveSlots() -- 1818
				fe.audio:stopRoomTransient() -- 1819
				trimUnusedCache() -- 1820
				fe.menus:resetInput() -- 1821
				fe.screen = "title" -- 1822
			end -- 1822
		end -- 1822
		return -- 1825
	end -- 1825
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1828
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" -- 1829
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then -- 1829
		input:consumeEdges() -- 1833
		if p.room.key == "tutorial" then -- 1833
			local ____opt_153 = p.tutorialDirector -- 1833
			if ____opt_153 ~= nil then -- 1833
				____opt_153:resetStep(p) -- 1835
			end -- 1835
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1836
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then -- 1836
			p:restartEscortRun() -- 1839
			applyRoomTransition(p) -- 1840
		else -- 1840
			resetGateHpBeforeRetry(p) -- 1843
			ensurePlay({checkpoint = p.checkpoint}) -- 1844
		end -- 1844
		return -- 1846
	end -- 1846
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1849
	if worldPromptClick == "tap" then -- 1849
		input.interact.pressed = true -- 1851
		input.interact.held = true -- 1852
		input.frameInteractPressed = true -- 1853
		input.fire.pressed = false -- 1854
		input.fire.held = false -- 1855
	elseif worldPromptClick == "hold" then -- 1855
		if input.uiPressed or input.fire.pressed then -- 1855
			input.interact.pressed = true -- 1858
			input.frameInteractPressed = true -- 1859
		end -- 1859
		input.interact.held = true -- 1861
		input.fire.pressed = false -- 1862
		input.fire.held = false -- 1863
	end -- 1863
	local ____temp_157 = p.room.key == "tutorial" -- 1866
	if ____temp_157 then -- 1866
		local ____opt_155 = p.tutorialGuide -- 1866
		____temp_157 = (____opt_155 and ____opt_155.completed) == true -- 1866
	end -- 1866
	local tutorialDoneModal = ____temp_157 -- 1866
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1867
	local i = 0 -- 1868
	do -- 1868
		i = 0 -- 1869
		while i < steps do -- 1869
			input:beginStep(i == 0) -- 1870
			p:update(STEP, input) -- 1871
			input:endStep() -- 1872
			if p.wantRoom ~= "" then -- 1872
				break -- 1874
			end -- 1874
			i = i + 1 -- 1869
		end -- 1869
	end -- 1869
	if applyRoomTransition(p) then -- 1869
		return -- 1880
	end -- 1880
	local profileSaved = flushProfileOnFrame() -- 1884
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1884
		runPlaySeconds = runPlaySeconds + math.min( -- 1886
			0.1, -- 1886
			math.max(0, frameDt) -- 1886
		) -- 1886
		autosaveTimer = autosaveTimer + math.min( -- 1887
			0.1, -- 1887
			math.max(0, frameDt) -- 1887
		) -- 1887
		if autosaveCooldown > 0 then -- 1887
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1889
		end -- 1889
	end -- 1889
	if p.run.finished then -- 1889
		if profileSaved then -- 1889
			clearFinishedAutosave(p) -- 1893
		end -- 1893
	elseif p.sessionDirty then -- 1893
		if appClock >= autosaveRetryAt then -- 1893
			saveCurrentSession() -- 1895
		end -- 1895
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1895
		local sig = sessionMilestoneSignature(p) -- 1897
		if lastAutosaveSig == "" then -- 1897
			lastAutosaveSig = sig -- 1899
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1899
			saveCurrentSession() -- 1901
		end -- 1901
	end -- 1901
	local playAct = fe:renderPlay( -- 1904
		frameDt, -- 1904
		p, -- 1904
		input, -- 1904
		stageVp.stageW, -- 1904
		stageVp.stageH -- 1904
	) -- 1904
	if playAct.type == "tutorialResetStep" then -- 1904
		local ____opt_158 = p.tutorialDirector -- 1904
		if ____opt_158 ~= nil then -- 1904
			____opt_158:resetStep(p) -- 1906
		end -- 1906
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1907
	elseif playAct.type == "tutorialSkipStep" then -- 1907
		local ____opt_160 = p.tutorialDirector -- 1907
		if ____opt_160 ~= nil then -- 1907
			____opt_160:skipStep(p) -- 1909
		end -- 1909
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1910
	elseif playAct.type == "start" then -- 1910
		input:clearTransient(true) -- 1912
		if clearSessionForRestart() then -- 1912
			enterPlayRoom( -- 1913
				officialStartIndex(), -- 1913
				"official", -- 1913
				true -- 1913
			) -- 1913
		end -- 1913
	elseif playAct.type == "toTitle" then -- 1913
		fe.menus:refreshSaveSlots() -- 1915
		fe.audio:stopRoomTransient() -- 1916
		trimUnusedCache() -- 1917
		fe.menus:resetInput() -- 1918
		fe.screen = "title" -- 1919
		input:clearTransient(true) -- 1920
	end -- 1920
end -- 1920
profile = emptySave() -- 36
profileStatus = "missing" -- 37
local profileDetail = "" -- 38
current = 0 -- 39
viewW = 0 -- 40
viewH = 0 -- 41
clock = __TS__New(StepClock) -- 45
stageVp = computeStageViewport(1280, 720) -- 46
menuVp = computeMenuViewport(stageVp) -- 48
audioUnlocked = false -- 50
appClock = 0 -- 51
local lastBackPressClock = -10 -- 52
runPlaySeconds = 0 -- 53
autosaveTimer = 0 -- 54
AUTOSAVE_INTERVAL_AFTER_WRITE = 2.5 -- 55
autosaveCooldown = 0 -- 56
autosaveRetryAt = 0 -- 57
profileRetryAt = 0 -- 58
finishedAutosaveRetryAt = 0 -- 60
lastAutosaveSig = "" -- 61
windowFocused = true -- 62
lastKbmActivitySeq = 0 -- 63
pendingWinSizeSaveTimer = -1 -- 65
pendingWindowFitProbe = -1 -- 67
startupNoticeShown = false -- 68
lastSafeSig = "" -- 69
safeProbeTimer = 0 -- 70
local WINDOW_CLOSE_FORCE_COUNT = 4 -- 71
local WINDOW_FIT_PROBE_DELAY = 0.6 -- 110
WINDOW_FIT_MARGIN_W = 16 -- 111
WINDOW_FIT_MARGIN_H = 56 -- 112
WINDOW_FIT_MIN_W = 640 -- 113
WINDOW_FIT_MIN_H = 360 -- 114
WINDOW_FIT_MAX = 16384 -- 115
local function scheduleWindowFitProbe() -- 143
	if not isDesktopNative() or not canToggleFullscreen() or testViewportOverride ~= nil then -- 143
		return -- 145
	end -- 145
	pendingWindowFitProbe = WINDOW_FIT_PROBE_DELAY -- 147
end -- 143
local function isReleaseBuild() -- 183
	return isReleaseMode() -- 184
end -- 183
--- 统一应用「窗口/应用前台焦点」状态：真实 AppEvent 路径与验收模拟共用同一入口，
-- 保证音频挂起/恢复、电源空闲与前台判定只有一份实现。
local function applyWindowFocusState(focused, eventLabel) -- 191
	windowFocused = focused -- 192
	if fe ~= nil then -- 192
		if focused then -- 192
			local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 196
			fe.audio:setPaused(pausedNow) -- 197
			fe.audio:setAppSuspended(false) -- 198
			fe.audio:diagEvent(("focusGained(" .. eventLabel) .. ")") -- 199
		else -- 199
			local immediateFreeze = eventLabel == "DidEnterBackground" or not isDesktopNative() and eventLabel == "WillEnterBackground" -- 202
			fe.audio:diagEvent(("focusLost(" .. eventLabel) .. ")") -- 204
			fe.audio:setAppSuspended(true, immediateFreeze) -- 205
		end -- 205
	end -- 205
	syncPowerMode() -- 208
end -- 191
local function handleBackButton() -- 299
	if fe == nil then -- 299
		return -- 301
	end -- 301
	if fe.screen == "splash" then -- 301
		fe.menus:resetSplash() -- 304
		fe.screen = "title" -- 305
		fe.menus:resetInput() -- 306
		return -- 307
	end -- 307
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 307
		fe.menus:triggerBack() -- 310
		return -- 311
	end -- 311
	if fe.screen == "title" then -- 311
		if not canQuitApp() then -- 311
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 315
			return -- 316
		end -- 316
		if appClock - lastBackPressClock <= 2 then -- 316
			quitGame() -- 319
		else -- 319
			lastBackPressClock = appClock -- 321
			fe:showToast("再按一次返回退出游戏", 2) -- 322
		end -- 322
		return -- 324
	end -- 324
	if fe.screen == "play" and play ~= nil then -- 324
		if play.escortFailed then -- 324
			fe.audio:stopRoomTransient() -- 328
			fe.menus:resetInput() -- 329
			fe.screen = "title" -- 330
			if input ~= nil then -- 330
				input:clearTransient(true) -- 331
			end -- 331
			return -- 332
		end -- 332
		if fe.roguelikeUi:isLedgerOpen() then -- 332
			fe.roguelikeUi:closeLedger() -- 335
			return -- 336
		end -- 336
		if play.paused then -- 336
			fe.menus:triggerBack() -- 339
			return -- 340
		end -- 340
		if play.craftBench.active then -- 340
			play:closeCraftBench() -- 343
			return -- 344
		end -- 344
		play.paused = true -- 346
		play:cancelBottleAim(input) -- 347
		saveCurrentSession() -- 348
		fe.menus:openPause() -- 349
		if input ~= nil then -- 349
			input:clearTransient(true) -- 350
		end -- 350
	end -- 350
end -- 299
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 359
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 361
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 361
		quitGame() -- 363
		return -- 364
	end -- 364
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 367
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 367
		fe.screen = "play" -- 369
	end -- 369
	if fe.screen == "splash" then -- 369
		fe.menus:resetSplash() -- 372
		fe.screen = "title" -- 373
		fe.menus:focusQuit("title") -- 374
		fe:showToast( -- 375
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 375
			2.6 -- 375
		) -- 375
		return -- 376
	end -- 376
	if fe.screen == "play" and play ~= nil then -- 376
		if fe.roguelikeUi:isLedgerOpen() then -- 376
			fe.roguelikeUi:closeLedger() -- 380
		end -- 380
		if not play.paused then -- 380
			if play.craftBench.active then -- 380
				play:closeCraftBench() -- 384
			end -- 384
			play.paused = true -- 386
			play:cancelBottleAim(input) -- 387
			local saved = saveCurrentSession() -- 388
			fe.menus:openPause() -- 389
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 390
			if input ~= nil then -- 390
				input:clearTransient(true) -- 391
			end -- 391
			syncPowerMode() -- 392
			fe:showToast( -- 393
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 393
				3 -- 393
			) -- 393
			return -- 394
		end -- 394
		fe.menus:focusQuit("play") -- 396
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 397
		fe:showToast( -- 398
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 398
			2.6 -- 398
		) -- 398
		return -- 399
	end -- 399
	if fe.screen == "title" then -- 399
		fe.menus:focusQuit("title") -- 402
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 403
		fe:showToast( -- 404
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 404
			2.6 -- 404
		) -- 404
		return -- 405
	end -- 405
	fe.screen = "title" -- 407
	fe.menus:focusQuit("title") -- 408
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 409
	fe:showToast( -- 410
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 410
		2.6 -- 410
	) -- 410
end -- 359
function ____exports.start(parent, _initialMode, startScreen) -- 732
	if _initialMode == nil then -- 732
		_initialMode = 1 -- 732
	end -- 732
	if startScreen == nil then -- 732
		startScreen = "title" -- 732
	end -- 732
	root = parent -- 733
	local loaded = loadSave() -- 737
	profile = loaded.state -- 738
	profileStatus = loaded.status -- 739
	profileDetail = loaded.detail -- 740
	fe = __TS__New(WatchFrontend, parent) -- 741
	fe.screen = startScreen -- 742
	if startScreen == "splash" then -- 742
		fe.menus:resetSplash() -- 744
	end -- 744
	fe.menus:setArchiveState(profile) -- 746
	fe.menus:refreshSaveSlots() -- 747
	fe:setVisible(true) -- 748
	input = __TS__New(Input) -- 750
	fe.audio:applyUserVolumes(input.settings) -- 751
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 752
	if input.settings.muted then -- 752
		fe.audio:setAllMuted(true) -- 754
	end -- 754
	fe.menus.onToggleFullscreen = function() -- 756
		toggleFullscreen() -- 757
	end -- 756
	fe.menus.onViewportSettingsChanged = function() -- 759
		applySize() -- 760
	end -- 759
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 759
		do -- 759
			pcall(function() -- 759
				if input.settings.fullscreen then -- 759
					if not App.fullScreen then -- 759
						App.fullScreen = true -- 767
					end -- 767
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 767
					local curSize = App.winSize -- 770
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 770
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 773
						scheduleWindowFitProbe() -- 775
					end -- 775
				end -- 775
			end) -- 775
		end -- 775
	end -- 775
	windowFocused = true -- 782
	lastAppliedIdle = nil -- 783
	startupNoticeShown = false -- 784
	syncPowerMode() -- 785
	input:attach( -- 786
		parent, -- 786
		{ -- 786
			onFirstUserGesture = function() -- 787
				onFirstUserGesture() -- 788
			end, -- 787
			onToggleFullscreen = function() -- 790
				toggleFullscreen() -- 791
			end, -- 790
			onKeyDownEvent = function(____, key) -- 793
				if input == nil then -- 793
					return -- 795
				end -- 795
				local kbmActive = input:isKbmMode() -- 797
				local modeLocked = input:isModeLocked() -- 798
				local allowKbmGameplay = kbmActive or not modeLocked -- 799
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 800
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 801
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 801
					if not allowKbmGameplay then -- 801
						return -- 806
					end -- 806
					if key == "1" or key == "2" or key == "3" then -- 806
						input:requestPickRoom(__TS__Number(key)) -- 809
						return -- 810
					end -- 810
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 810
						play:toggleArtifactWeapon() -- 813
						return -- 814
					end -- 814
				end -- 814
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 814
					if allowKbmGameplay then -- 814
						fe.menus:onKeyEvent(key) -- 819
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 819
						fe.menus:onKeyEvent(key) -- 824
					end -- 824
				end -- 824
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 824
					if key == "E" then -- 824
						input.interact.pressed = true -- 829
					elseif key == "Space" then -- 829
						input.jump.pressed = true -- 831
					elseif key == "Escape" then -- 831
						input.pause.pressed = true -- 833
					end -- 833
				end -- 833
			end -- 793
		} -- 793
	) -- 793
	parent:gslot( -- 840
		"AppChange", -- 840
		function(settingName) -- 840
			if settingName == "Size" then -- 840
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 842
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 843
				if curW > 0 and curH > 0 then -- 843
					viewW = curW -- 845
					viewH = curH -- 846
					applySize() -- 847
				end -- 847
				if input ~= nil and isDesktopNative() then -- 847
					pendingWinSizeSaveTimer = 0.45 -- 850
				end -- 850
				return -- 852
			end -- 852
			if input == nil or not isDesktopNative() then -- 852
				return -- 855
			end -- 855
			if settingName == "FullScreen" then -- 855
				do -- 855
					pcall(function() -- 855
						input.settings.fullscreen = App.fullScreen -- 859
						saveControlSettings(input.settings) -- 860
					end) -- 860
				end -- 860
			end -- 860
		end -- 840
	) -- 840
	parent:gslot( -- 868
		"AppEvent", -- 868
		function(eventType, payload) -- 868
			if eventType == "BackButton" then -- 868
				handleBackButton() -- 870
				return -- 871
			end -- 871
			if eventType == "LowMemory" then -- 871
				trimUnusedCache() -- 874
				return -- 875
			end -- 875
			if eventType == "WindowClose" then -- 875
				handleWindowClose(type(payload) == "number" and payload or nil) -- 878
				return -- 879
			end -- 879
			if eventType == "Quit" or eventType == "Shutdown" then -- 879
				flushProfile() -- 882
				saveCurrentSession() -- 883
				if input ~= nil then -- 883
					input:clearTransient(false) -- 884
				end -- 884
				if fe ~= nil then -- 884
					fe.audio:flushDiag() -- 885
				end -- 885
				return -- 886
			end -- 886
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 886
				windowFocused = false -- 889
				if play ~= nil and play.craftBench.active then -- 889
					play:closeCraftBench() -- 891
				end -- 891
				flushProfile() -- 893
				saveCurrentSession() -- 894
				if input ~= nil then -- 894
					input:clearTransient(true) -- 895
				end -- 895
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 895
					play.paused = true -- 897
					play:cancelBottleAim(input) -- 898
					fe.menus:openPause() -- 899
					fe.audio:setPaused(true) -- 900
				end -- 900
				applyWindowFocusState(false, eventType) -- 902
				return -- 903
			end -- 903
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" or eventType == "WindowShown" then -- 903
				applyWindowFocusState(true, eventType) -- 906
				if isMobilePlatform() then -- 906
					safeProbeTimer = 0 -- 908
					refreshViewportIfSafeChanged() -- 909
				end -- 909
			end -- 909
		end -- 868
	) -- 868
	viewW = View.size.width -- 914
	viewH = View.size.height -- 915
	applySize() -- 916
	local reg = _G.package.loaded -- 919
	reg["watch.input"] = input -- 920
	reg["watch.touch"] = input:getTouchRouter() -- 921
	reg["watch.gamepad"] = input:getGamepadRouter() -- 922
	reg["watch.fe"] = { -- 923
		setWindowFocused = function(focused) -- 925
			applyWindowFocusState(focused, "debug-sim") -- 926
		end, -- 925
		setScreen = function(sc) -- 928
			if fe == nil then -- 928
				return -- 930
			end -- 930
			clock:reset() -- 932
			fe.screen = sc -- 933
			if sc == "splash" then -- 933
				fe.menus:resetSplash() -- 935
			elseif sc == "chapters" then -- 935
				fe.menus:setArchiveState(profile) -- 937
				fe.menus:openChapters() -- 938
			elseif sc == "epilogue" then -- 938
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 940
			elseif sc == "history" then -- 940
				fe.menus:openHistory(false) -- 945
			else -- 945
				fe.menus:resetInput() -- 947
			end -- 947
			if sc == "play" then -- 947
				ensurePlay() -- 950
			end -- 950
		end, -- 928
		jumpRoom = function(keyOrIdx) -- 953
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 954
			if idx >= 0 and idx < #ROOMS then -- 954
				enterPlayRoom(idx, "debug") -- 956
			end -- 956
		end, -- 953
		getPlay = function() return play end, -- 959
		getFrontend = function() return fe end, -- 960
		startStory = function(seed) -- 962
			enterPlayRoom( -- 963
				officialStartIndex(), -- 963
				"official", -- 963
				true, -- 963
				seed -- 963
			) -- 963
			return play -- 964
		end, -- 962
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 967
			enterPlayRoom( -- 968
				idx, -- 968
				"chapter", -- 968
				false, -- 968
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 968
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 969
				gatePreset -- 969
			) -- 969
			return play -- 970
		end, -- 967
		startTutorial = function() return startTutorialStage() end, -- 973
		getStoryRun = function() return storyRun end, -- 974
		getProfilePending = function() return profilePending() end, -- 975
		flushProfileNow = function() return flushProfile() end, -- 976
		getProfile = function() return profile end, -- 978
		getProfileStatus = function() return profileStatus end, -- 979
		getProfileDetail = function() return profileDetail end, -- 980
		useTestSave = function(name) -- 981
			setSaveFile(name) -- 982
			setSessionFile(name == "" and "" or name .. ".session") -- 983
			clearProfilePending() -- 984
			local loaded = loadSave() -- 985
			profile = loaded.state -- 986
			profileStatus = loaded.status -- 987
			profileDetail = loaded.detail -- 988
			if fe ~= nil then -- 988
				fe.menus:setArchiveState(profile) -- 989
			end -- 989
			if fe ~= nil then -- 989
				fe.menus:refreshSaveSlots() -- 990
			end -- 990
		end, -- 981
		useTestSession = function(name) -- 992
			setSessionFile(name) -- 993
			if fe ~= nil then -- 993
				fe.menus:refreshSaveSlots() -- 994
			end -- 994
		end, -- 992
		getSessionFile = getSessionFile, -- 996
		hasSessionSave = hasSessionSave, -- 997
		saveSessionNow = function() return saveCurrentSession() end, -- 998
		clearSessionNow = function() -- 999
			local ok = clearSession() -- 1000
			if fe ~= nil then -- 1000
				fe.menus:refreshSaveSlots() -- 1001
			end -- 1001
			return ok -- 1002
		end, -- 999
		continueStory = function() return continueOfficialStory() end, -- 1004
		listSaveSlots = function() return listSaveSlots() end, -- 1005
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 1006
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 1007
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 1008
		canSaveSession = function() return canSaveSession() end, -- 1009
		saveNow = function() return saveSave(profile) end, -- 1010
		getSaveFile = getSaveFile, -- 1011
		isRelease = function() return isReleaseBuild() end, -- 1012
		getReleaseVersion = function() -- 1013
			local ____opt_63 = getReleaseConfig() -- 1013
			return ____opt_63 and ____opt_63.version or "dev" -- 1013
		end, -- 1013
		toggleFullscreen = function() return toggleFullscreen() end, -- 1014
		quitGame = function() return quitGame() end, -- 1015
		handleBackButton = function() return handleBackButton() end, -- 1016
		getViewport = function() return stageVp end, -- 1017
		getTargetId = function() return getActiveTarget().id end, -- 1018
		getTouchController = function() return input and input:getTouchControls() end, -- 1019
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 1020
		getGamepad = function() return input and input:getGamepadRouter() end, -- 1021
		setGamepadSim = function(state) -- 1022
			if input ~= nil then -- 1022
				input:setGamepadSim(state) -- 1023
			end -- 1023
		end, -- 1022
		injectTouch = function(phase, id, x, y, fromMouse) -- 1025
			if input ~= nil then -- 1025
				input:injectTouch( -- 1026
					phase, -- 1026
					id, -- 1026
					x, -- 1026
					y, -- 1026
					fromMouse -- 1026
				) -- 1026
			end -- 1026
		end, -- 1025
		injectMouseEvent = function(phase, x, y, button) -- 1028
			if input ~= nil then -- 1028
				input:injectMouseEvent(phase, x, y, button) -- 1029
			end -- 1029
		end, -- 1028
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 1031
		setInputMode = function(m) -- 1032
			if input ~= nil then -- 1032
				input:setInputMode(m) -- 1033
			end -- 1033
		end, -- 1032
		setModePref = function(pref) -- 1035
			if input ~= nil then -- 1035
				input:setModePref(pref) -- 1036
			end -- 1036
		end, -- 1035
		applyViewportForTest = function(w, h) -- 1038
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 1038
				testViewportOverride = {w = w, h = h} -- 1040
				viewW = w -- 1041
				viewH = h -- 1042
			else -- 1042
				testViewportOverride = nil -- 1044
				viewW = View.size.width -- 1045
				viewH = View.size.height -- 1046
			end -- 1046
			applySize() -- 1048
			return stageVp -- 1049
		end, -- 1038
		getToast = function() return fe and fe:getToastText() or "" end -- 1051
	} -- 1051
	if startScreen == "play" then -- 1051
		ensurePlay() -- 1055
	end -- 1055
	parent:schedule(function(frameDt) -- 1058
		tick(frameDt) -- 1059
		return false -- 1060
	end) -- 1058
end -- 732
return ____exports -- 732