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
				fe:showToast("窗口尺寸超出当前屏幕，已自动适配", 3.5) -- 176
			end -- 176
		end) -- 176
		if ____try and ____hasReturned then -- 176
			return ____returnValue -- 159
		end -- 159
	end -- 159
end -- 159
function syncPowerMode() -- 208
	if not isDesktopNative() then -- 208
		return -- 210
	end -- 210
	local wantIdle = not windowFocused -- 213
	if lastAppliedIdle == wantIdle then -- 213
		return -- 215
	end -- 215
	lastAppliedIdle = wantIdle -- 217
	do -- 217
		pcall(function() -- 217
			App.idled = wantIdle -- 219
		end) -- 219
	end -- 219
end -- 219
function onFirstUserGesture() -- 225
	if audioUnlocked or fe == nil then -- 225
		return -- 227
	end -- 227
	audioUnlocked = true -- 229
	fe.audio:unlockAndResyncAfterGesture() -- 230
end -- 230
function toggleFullscreen() -- 233
	if not canToggleFullscreen() then -- 233
		return false -- 235
	end -- 235
	do -- 235
		local function ____catch() -- 235
			return true, false -- 246
		end -- 246
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 246
			local next = not App.fullScreen -- 238
			App.fullScreen = next -- 239
			if input ~= nil then -- 239
				input.settings.fullscreen = next -- 241
				saveControlSettings(input.settings) -- 242
			end -- 242
			return true, next -- 244
		end) -- 244
		if not ____try then -- 244
			____hasReturned, ____returnValue = ____catch() -- 244
		end -- 244
		if ____hasReturned then -- 244
			return ____returnValue -- 237
		end -- 237
	end -- 237
end -- 237
function slotDisplayName(slot) -- 250
	if slot == "auto" then -- 250
		return "自动存档" -- 251
	end -- 251
	if slot == 1 then -- 251
		return "档案一" -- 252
	end -- 252
	if slot == 2 then -- 252
		return "档案二" -- 253
	end -- 253
	return "档案三" -- 254
end -- 254
function quitGame(saveBeforeQuit) -- 257
	if saveBeforeQuit == nil then -- 257
		saveBeforeQuit = true -- 257
	end -- 257
	flushProfile() -- 258
	if saveBeforeQuit then -- 258
		saveCurrentSession() -- 259
	end -- 259
	if input ~= nil and isDesktopNative() then -- 259
		do -- 259
			pcall(function() -- 259
				input.settings.fullscreen = App.fullScreen -- 262
				if not App.fullScreen then -- 262
					local ws = App.winSize -- 264
					if ws.width >= 640 and ws.height >= 360 then -- 264
						input.settings.winWidth = math.floor(ws.width + 0.5) -- 266
						input.settings.winHeight = math.floor(ws.height + 0.5) -- 267
					end -- 267
				end -- 267
				saveControlSettings(input.settings) -- 270
			end) -- 270
		end -- 270
	end -- 270
	if input ~= nil then -- 270
		input:clearTransient(false) -- 275
	end -- 275
	if fe ~= nil then -- 275
		fe.audio:stopRoomTransient() -- 277
	end -- 277
	if not canQuitApp() then -- 277
		current = 0 -- 281
		play = nil -- 282
		clock:reset() -- 283
		if fe ~= nil then -- 283
			fe.audio:stopRoomTransient() -- 285
			fe.screen = "title" -- 286
			fe.menus:resetInput() -- 287
		end -- 287
		return -- 289
	end -- 289
	App:shutdown() -- 291
end -- 291
function canSaveSession() -- 408
	if fe == nil or play == nil or storyRun == nil then -- 408
		return false -- 410
	end -- 410
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause() -- 412
	if fe.screen ~= "play" and not pausedChapters then -- 412
		return false -- 414
	end -- 414
	if storyRun.source ~= "official" or play.run.source ~= "official" or play.run.finished then -- 414
		return false -- 417
	end -- 417
	if play.room.key == "tutorial" or play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then -- 417
		return false -- 420
	end -- 420
	return true -- 422
end -- 422
function clearSessionForRestart(profileSaved) -- 426
	if profileSaved == nil then -- 426
		profileSaved = flushProfile() -- 426
	end -- 426
	if not profileSaved then -- 426
		if fe ~= nil then -- 426
			fe:showToast("档案保存失败，已保留自动存档", 3) -- 428
		end -- 428
		return false -- 429
	end -- 429
	if not clearSession() then -- 429
		if fe ~= nil then -- 429
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3) -- 432
		end -- 432
		return false -- 433
	end -- 433
	if fe ~= nil then -- 433
		fe.menus:refreshSaveSlots() -- 435
	end -- 435
	return true -- 436
end -- 436
function exportSessionWithMeta() -- 439
	if play == nil then -- 439
		return nil -- 441
	end -- 441
	local snap = play:exportSession() -- 443
	snap.savedAt = nowUnixSeconds() -- 444
	snap.playSeconds = math.max( -- 445
		0, -- 445
		math.floor(runPlaySeconds) -- 445
	) -- 445
	return snap -- 446
end -- 446
function sessionMilestoneSignature(p) -- 449
	local inv = p.run.inventory -- 450
	local takenCount = 0 -- 451
	for k in pairs(p.run.taken) do -- 452
		if p.run.taken[k] == true then -- 452
			takenCount = takenCount + 1 -- 453
		end -- 453
	end -- 453
	local segCount = 0 -- 455
	for k in pairs(p.run.story.segments) do -- 456
		if p.run.story.segments[k] == true then -- 456
			segCount = segCount + 1 -- 457
		end -- 457
	end -- 457
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon -- 459
end -- 459
function saveCurrentSession() -- 472
	if not canSaveSession() or play == nil then -- 472
		return false -- 474
	end -- 474
	local snap = exportSessionWithMeta() -- 476
	if snap == nil then -- 476
		return false -- 478
	end -- 478
	local ok = saveSession(snap) -- 480
	play.sessionDirty = not ok -- 481
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 482
	if ok then -- 482
		autosaveTimer = 0 -- 484
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 485
		lastAutosaveSig = sessionMilestoneSignature(play) -- 486
	end -- 486
	if fe ~= nil then -- 486
		fe.menus:refreshSaveSlots() -- 488
	end -- 488
	return ok -- 489
end -- 489
function saveToManualSlot(slot) -- 492
	if not canSaveSession() or play == nil then -- 492
		if fe ~= nil then -- 492
			fe:showToast("当前段落无法手动存档", 2) -- 494
		end -- 494
		return false -- 495
	end -- 495
	local snap = exportSessionWithMeta() -- 497
	if snap == nil then -- 497
		return false -- 499
	end -- 499
	local ok = saveSlot(slot, snap) -- 501
	if fe ~= nil then -- 501
		fe.menus:refreshSaveSlots() -- 502
	end -- 502
	if ok then -- 502
		if fe ~= nil then -- 502
			fe:showToast( -- 504
				"已保存至" .. slotDisplayName(slot), -- 504
				2 -- 504
			) -- 504
		end -- 504
	else -- 504
		if fe ~= nil then -- 504
			fe:showToast("保存失败，请检查目录写权限", 2.4) -- 506
		end -- 506
	end -- 506
	return ok -- 508
end -- 508
function deleteSaveSlotById(slot) -- 511
	local ok = deleteSlot(slot) -- 512
	if fe ~= nil then -- 512
		fe.menus:refreshSaveSlots() -- 513
	end -- 513
	if fe ~= nil then -- 513
		fe:showToast( -- 514
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败", -- 514
			2 -- 514
		) -- 514
	end -- 514
	return ok -- 515
end -- 515
function isScriptedPhaseLocked(roomKey, phase) -- 518
	if roomKey == "prologue" or roomKey == "city_night" then -- 518
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" then -- 518
			return true -- 522
		end -- 522
	end -- 522
	if roomKey == "gate" or roomKey == "city_night" then -- 522
		if phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" then -- 522
			return true -- 528
		end -- 528
	end -- 528
	if roomKey == "tower" then -- 528
		return phase == "tower-given" -- 532
	end -- 532
	return false -- 534
end -- 534
function resetGateHpBeforeRetry(p) -- 537
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then -- 537
		local previewHp = p:getGatePreviewHp() -- 540
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp -- 541
	end -- 541
end -- 541
function continueOfficialStory() -- 545
	return loadOfficialSlot("auto") -- 546
end -- 546
function loadOfficialSlot(slot) -- 549
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then -- 549
		play:confirmEscortRestart() -- 552
		applyRoomTransition(play) -- 553
		if fe ~= nil then -- 553
			fe.screen = "play" -- 554
		end -- 554
		return play -- 555
	end -- 555
	local res = loadSlot(slot) -- 557
	if res.status ~= "ok" or res.state == nil then -- 557
		if fe ~= nil then -- 557
			fe.menus:refreshSaveSlots() -- 559
		end -- 559
		return nil -- 560
	end -- 560
	local s = res.state -- 562
	local idx = roomIndexByKey(s.roomKey) -- 563
	if idx < 0 then -- 563
		return nil -- 565
	end -- 565
	autosaveRetryAt = 0 -- 567
	runPlaySeconds = math.max(0, s.playSeconds or 0) -- 568
	autosaveTimer = 0 -- 569
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE -- 570
	lastAutosaveSig = "" -- 571
	storyRun = createRun(s.seed, "official", profile) -- 572
	storyRun.checkpoint = s.checkpoint -- 573
	storyRun.story.route = s.route -- 574
	storyRun.story.hp = s.hp -- 575
	storyRun.story.maxHp = s.maxHp -- 576
	storyRun.story.hpAtGate = s.hpAtGate -- 577
	storyRun.story.maxHpAtGate = s.maxHpAtGate -- 578
	storyRun.story.settled = s.settled -- 579
	storyRun.story.phase = s.phase -- 580
	storyRun.story.countTick = s.countTick -- 581
	storyRun.story.phaseTick = s.phaseTick -- 582
	storyRun.story.handTicks = s.handTicks -- 583
	storyRun.story.handDone = s.handDone -- 584
	storyRun.story.lineSaid = s.lineSaid -- 585
	storyRun.story.tied = s.tied -- 586
	storyRun.story.carry = s.carry -- 587
	storyRun.story.escortDone = s.escortDone -- 588
	storyRun.story.craftedWeapon = s.craftedWeapon -- 589
	storyRun.story.equippedWeapon = s.equippedWeapon -- 590
	storyRun.inventory.wood = s.wood -- 591
	storyRun.inventory.bell = s.bell -- 592
	storyRun.inventory.scrap = s.scrap -- 593
	storyRun.inventory.wedge = s.wedge -- 594
	storyRun.inventory.ammo = s.ammo -- 595
	storyRun.inventory.shield = s.shield -- 596
	storyRun.inventory.pass = s.pass -- 597
	storyRun.inventory.quickbelt = s.quickbelt -- 598
	local k = 0 -- 599
	do -- 599
		k = 0 -- 600
		while k < #s.taken do -- 600
			storyRun.taken[s.taken[k + 1]] = true -- 601
			k = k + 1 -- 600
		end -- 600
	end -- 600
	do -- 600
		k = 0 -- 603
		while k < #s.segments do -- 603
			storyRun.story.segments[s.segments[k + 1]] = true -- 604
			k = k + 1 -- 603
		end -- 603
	end -- 603
	if s.campaignRoute ~= nil then -- 603
		storyRun.route = s.campaignRoute -- 607
	end -- 607
	if s.joined ~= nil then -- 607
		storyRun.joined = s.joined -- 610
	end -- 610
	if s.c1Latch ~= nil then -- 610
		storyRun.c1Latch = s.c1Latch -- 613
	end -- 613
	if s.c2Latch ~= nil then -- 613
		storyRun.c2Latch = s.c2Latch -- 616
	end -- 616
	if s.props ~= nil then -- 616
		do -- 616
			k = 0 -- 619
			while k < #s.props do -- 619
				local parts = __TS__StringSplit(s.props[k + 1], ":") -- 620
				local pid = parts[1] -- 621
				if pid ~= nil and pid ~= "" then -- 621
					local ____storyRun_props_42 = storyRun.props -- 623
					local ____temp_38 -- 624
					if parts[2] == nil then -- 624
						____temp_38 = true -- 624
					else -- 624
						____temp_38 = parts[2] == "1" -- 624
					end -- 624
					local ____temp_40 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0) -- 625
					local ____temp_41 = parts[4] == "1" -- 626
					local ____temp_39 -- 627
					if parts[5] == "1" then -- 627
						____temp_39 = true -- 627
					else -- 627
						____temp_39 = nil -- 627
					end -- 627
					____storyRun_props_42[pid] = {broken = ____temp_38, hp = ____temp_40, wedge = ____temp_41, revealed = ____temp_39} -- 623
				end -- 623
				k = k + 1 -- 619
			end -- 619
		end -- 619
	end -- 619
	local stTalents = createStoryTalents(s.seed) -- 632
	if s.talentSeed ~= nil and s.talentSeed > 0 then -- 632
		stTalents.randomState = s.talentSeed -- 634
	end -- 634
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then -- 634
		stTalents.attempt = s.escortAttempt -- 637
	end -- 637
	if s.escortVariant ~= nil and s.escortVariant >= 0 then -- 637
		stTalents.variant = s.escortVariant -- 640
	end -- 640
	stTalents.deferred = s.talentDeferred == true -- 642
	stTalents.room = s.talentRoom or "" -- 643
	if s.talentRanks ~= nil and #s.talentRanks > 0 then -- 643
		do -- 643
			k = 0 -- 645
			while k < #s.talentRanks do -- 645
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":") -- 646
				local ____temp_43 -- 647
				if parts[1] ~= nil then -- 647
					____temp_43 = normalizeLegacyTalent(parts[1]) -- 647
				else -- 647
					____temp_43 = nil -- 647
				end -- 647
				local norm = ____temp_43 -- 647
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0 -- 648
				if norm ~= nil and rk > 0 then -- 648
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk) -- 650
				end -- 650
				k = k + 1 -- 645
			end -- 645
		end -- 645
	else -- 645
		stTalents.ranks.vitality = s.talentVitality or 0 -- 655
		stTalents.ranks.focus = s.talentReload or 0 -- 656
		stTalents.ranks.guard = s.talentGuard or 0 -- 657
		stTalents.ranks.salvage = s.talentCraft or 0 -- 658
	end -- 658
	if s.talentOffers ~= nil then -- 658
		do -- 658
			k = 0 -- 661
			while k < #s.talentOffers do -- 661
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1]) -- 662
				if norm ~= nil then -- 662
					local ____stTalents_offers_44 = stTalents.offers -- 662
					____stTalents_offers_44[#____stTalents_offers_44 + 1] = norm -- 664
				end -- 664
				k = k + 1 -- 661
			end -- 661
		end -- 661
	end -- 661
	storyRun.story.talents = stTalents -- 668
	current = idx -- 669
	clock:reset() -- 670
	if fe ~= nil then -- 670
		fe.screen = "play" -- 672
	end -- 672
	play = nil -- 674
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil) -- 675
	local cur = play -- 676
	if cur ~= nil then -- 676
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then -- 676
			cur.cartAxle = s.cartAxle -- 679
			cur.cartDocked = s.cartDocked -- 680
		end -- 680
		if (cur.room.key == "prologue" or cur.room.key == "city_night") and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then -- 680
			cur.phase = "prologue-wake" -- 689
		end -- 689
		if cur.room.key == "gate" or cur.room.key == "city_night" and (string.find(s.phase, "gate-", nil, true) or 0) - 1 == 0 then -- 689
			cur:restoreGateSession(s) -- 692
		end -- 692
		if cur.room.key == "north_road" and s.playerX ~= nil then -- 692
			if s.playerX >= 760 then -- 692
				cur.northCarryDone = true -- 695
			end -- 695
			if s.playerX >= 2460 then -- 695
				cur.northBenchRestDone = true -- 696
			end -- 696
		end -- 696
		if cur.room.key == "village" then -- 696
			if s.hasBottle == true then -- 696
				cur.hasBottle = true -- 699
			end -- 699
			if s.villagePassed == true then -- 699
				cur.passed = true -- 700
			end -- 700
		end -- 700
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then -- 700
			cur.carryOn = true -- 704
			storyRun.story.carry = true -- 705
		end -- 705
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase) -- 707
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then -- 707
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth) -- 709
		end -- 709
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not ((cur.room.key == "gate" or cur.room.key == "city_night") and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then -- 709
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth) -- 714
		end -- 714
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then -- 714
			cur:restoreBracedShield(s.bracedShieldHp) -- 717
		end -- 717
		cur:protectResumeNpcOverlap() -- 719
		cur.cam.x = cur.player.x -- 720
		cur.cam.y = cur.player.y + 46 -- 721
		if fe ~= nil then -- 721
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH) -- 722
		end -- 722
	end -- 722
	return play -- 724
end -- 724
function flushProfile() -- 1062
	local cur = play -- 1063
	if cur ~= nil and cur.archiveDirty then -- 1063
		cur.archiveDirty = false -- 1065
		markProfilePending(profile) -- 1066
	end -- 1066
	local ok = flushSaveProfile() -- 1068
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 1069
	if not ok and cur ~= nil then -- 1069
		cur.archiveDirty = true -- 1071
	end -- 1071
	if fe ~= nil then -- 1071
		fe.menus:setArchiveState(profile) -- 1073
	end -- 1073
	return ok -- 1074
end -- 1074
function flushProfileOnFrame() -- 1077
	if profilePending() and appClock < profileRetryAt then -- 1077
		return false -- 1078
	end -- 1078
	return flushProfile() -- 1079
end -- 1079
function clearFinishedAutosave(p) -- 1082
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then -- 1082
		return -- 1084
	end -- 1084
	if hasSessionSave() then -- 1084
		if not clearSession() then -- 1084
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE -- 1087
			return -- 1088
		end -- 1088
		if fe ~= nil then -- 1088
			fe.menus:refreshSaveSlots() -- 1090
		end -- 1090
	end -- 1090
	finishedAutosaveRetryAt = nil -- 1092
end -- 1092
function officialStartIndex() -- 1096
	local mp = profile.museumPhase -- 1097
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet" -- 1098
	if inMuseum then -- 1098
		return math.max( -- 1100
			0, -- 1100
			roomIndexByKey("museum") -- 1100
		) -- 1100
	end -- 1100
	local cn = roomIndexByKey("city_night") -- 1102
	return cn >= 0 and cn or 0 -- 1103
end -- 1103
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset) -- 1106
	if roomKey == "gate" or roomKey == "city_night" then -- 1106
		if gatePreset == "injured" then -- 1106
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1) -- 1116
		end -- 1116
		return -- 1118
	end -- 1118
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then -- 1118
		targetRun.joined = true -- 1121
		return -- 1122
	end -- 1122
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then -- 1122
		targetRun.story.route = "child" -- 1126
		targetRun.story.settled = true -- 1127
		targetRun.story.countTick = 1440 -- 1128
	elseif roomKey == "gatepath" or roomKey == "north_road" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then -- 1128
		targetRun.story.route = "soldier" -- 1131
		targetRun.story.settled = true -- 1132
		targetRun.joined = true -- 1133
		targetRun.story.handDone = true -- 1134
		targetRun.story.tied = true -- 1135
		local ____targetRun_story_89 = targetRun.story -- 1136
		targetRun.story.maxHpAtGate = 3 -- 1136
		____targetRun_story_89.hpAtGate = 3 -- 1136
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then -- 1136
			targetRun.story.carry = true -- 1138
		end -- 1138
		if roomKey == "escort4" or roomKey == "escort5" then -- 1138
			targetRun.inventory.wood = 2 -- 1141
			targetRun.inventory.bell = 1 -- 1142
		end -- 1142
		if roomKey == "escort3" or roomKey == "north_road" then -- 1142
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2) -- 1145
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2) -- 1146
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1) -- 1147
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1) -- 1148
		end -- 1148
	end -- 1148
end -- 1106
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset, zoneIdx) -- 1153
	if source == nil then -- 1153
		source = "debug" -- 1155
	end -- 1155
	if fresh == nil then -- 1155
		fresh = false -- 1156
	end -- 1156
	current = idx -- 1162
	clock:reset() -- 1163
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1163
		fe.audio:setAppSuspended(false) -- 1166
		fe.audio:diagEvent("enter-room-resume:" .. tostring(ROOMS[idx + 1] ~= nil and ROOMS[idx + 1].key or idx)) -- 1167
	end -- 1167
	if fe ~= nil then -- 1167
		fe.screen = "play" -- 1170
	end -- 1170
	play = nil -- 1172
	if fresh or source == "chapter" or storyRun == nil then -- 1172
		storyRun = createRun( -- 1175
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()), -- 1175
			source, -- 1175
			profile -- 1175
		) -- 1175
		if fresh or source == "official" then -- 1175
			autosaveRetryAt = 0 -- 1177
			autosaveCooldown = 0 -- 1178
			runPlaySeconds = 0 -- 1179
			autosaveTimer = 0 -- 1180
			lastAutosaveSig = "" -- 1181
		end -- 1181
		if source == "chapter" then -- 1181
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or "" -- 1184
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset) -- 1185
		end -- 1185
	else -- 1185
		storyRun.source = source -- 1188
	end -- 1188
	ensurePlay() -- 1190
	local firstPlay = play -- 1192
	if firstPlay ~= nil then -- 1192
		local key = ROOMS[current + 1].key -- 1194
		if key == "city_night" and zoneIdx ~= nil and zoneIdx > 0 then -- 1194
			firstPlay:applyCityNightZone(zoneIdx) -- 1196
			if fe ~= nil then -- 1196
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1197
			end -- 1197
		elseif key == "north_road" and zoneIdx ~= nil then -- 1197
			firstPlay:applyNorthRoadZone(zoneIdx) -- 1199
			if fe ~= nil then -- 1199
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH) -- 1200
			end -- 1200
		elseif (key == "prologue" or key == "city_night") and (fresh and source == "official" or source == "chapter") then -- 1200
			firstPlay.phase = "prologue-wake" -- 1203
		end -- 1203
	end -- 1203
	flushProfile() -- 1206
end -- 1206
function startTutorialStage() -- 1210
	clock:reset() -- 1211
	if fe ~= nil and fe.audio:isAppSuspended() then -- 1211
		fe.audio:setAppSuspended(false) -- 1213
		fe.audio:diagEvent("enter-tutorial-resume") -- 1214
	end -- 1214
	if fe ~= nil then -- 1214
		fe.screen = "play" -- 1217
	end -- 1217
	local tutRun = createRun( -- 1219
		20261204, -- 1219
		"tutorial", -- 1219
		createArchive() -- 1219
	) -- 1219
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun) -- 1220
	local reg = _G.package.loaded -- 1221
	reg["watch.play"] = play -- 1222
	reg["watch.room"] = TUTORIAL_ROOM.key -- 1223
	if fe ~= nil then -- 1223
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1225
	end -- 1225
	return play -- 1227
end -- 1227
function applySize() -- 1230
	if root == nil then -- 1230
		return -- 1232
	end -- 1232
	root.size = Size(viewW, viewH) -- 1234
	root.position = Vec2(-viewW / 2, -viewH / 2) -- 1235
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode) -- 1236
	menuVp = computeMenuViewport(stageVp) -- 1237
	lastSafeSig = safeSigOf(stageVp.safe) -- 1238
	if input ~= nil then -- 1238
		input:setStageViewport(stageVp) -- 1240
	end -- 1240
	if fe ~= nil then -- 1240
		fe:setStagePlacement(stageVp) -- 1243
	end -- 1243
end -- 1243
function syncFrameAdapters(frameDt) -- 1247
	if input == nil then -- 1247
		return -- 1249
	end -- 1249
	local target = input.target -- 1251
	if not target.supportsTouch and not target.supportsGamepad then -- 1251
		return -- 1253
	end -- 1253
	local p = play -- 1255
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil -- 1256
	local pausedPlay = isPlayMode and p ~= nil and p.paused -- 1258
	local fullscreenUi = fe ~= nil and fe:shouldUseFullscreenUi(pausedPlay) -- 1259
	local uiVp = fullscreenUi and menuVp or stageVp -- 1260
	local storyTalentBoxes = not fullscreenUi and target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes( -- 1261
		p, -- 1263
		stageVp.stageW, -- 1263
		stageVp.stageH, -- 1263
		input:isTouchMode() -- 1263
	) or ({}) -- 1263
	local isFs = false -- 1266
	if target:canToggleFullscreen() then -- 1266
		do -- 1266
			local function ____catch() -- 1266
				isFs = false -- 1271
			end -- 1271
			local ____try = pcall(function() -- 1271
				isFs = App.fullScreen -- 1269
			end) -- 1269
			if not ____try then -- 1269
				____catch() -- 1269
			end -- 1269
		end -- 1269
	end -- 1269
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings()) -- 1274
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait and not fullscreenUi -- 1276
	local hudPauseBox = not fullscreenUi and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1277
	local tutorialQuick = isPlayMode and fe ~= nil and p ~= nil and p.room.key == "tutorial" and p.tutorialGuide ~= nil and p.tutorialGuide.completed ~= true and not p.paused and fe:getTutorialQuickBoxes(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil -- 1283
	local ____temp_96 -- 1287
	if isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.reloadOpen and not p.craftBench.active and not p.talentModalActive and not p.escortFailed then -- 1287
		____temp_96 = fe:getJitTipCloseRect(stageVp.stageW, stageVp.stageH) -- 1289
	else -- 1289
		____temp_96 = nil -- 1290
	end -- 1290
	local jitTipClose = ____temp_96 -- 1287
	local ____input_128 = input -- 1291
	local ____input_syncFrame_129 = input.syncFrame -- 1291
	local ____temp_123 = fe ~= nil and fe.screen or "title" -- 1294
	local ____storyRun_124 = storyRun -- 1296
	local ____isPlayMode_99 -- 1297
	if isPlayMode then -- 1297
		____isPlayMode_99 = fe and fe.cam -- 1297
	else -- 1297
		____isPlayMode_99 = nil -- 1297
	end -- 1297
	local ____input_125 = input -- 1298
	local ____temp_100 -- 1299
	if fe ~= nil then -- 1299
		____temp_100 = fe.contract:isAssistHintsEnabled() -- 1299
	else -- 1299
		____temp_100 = true -- 1299
	end -- 1299
	local ____temp_101 -- 1300
	if fe ~= nil then -- 1300
		____temp_101 = fe.audio:isAllMuted() -- 1300
	else -- 1300
		____temp_101 = false -- 1300
	end -- 1300
	local ____isFs_126 = isFs -- 1301
	local ____storyTalentBoxes_127 = storyTalentBoxes -- 1302
	local ____temp_102 -- 1303
	if not fullscreenUi and p and fe then -- 1303
		____temp_102 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH) -- 1303
	else -- 1303
		____temp_102 = nil -- 1303
	end -- 1303
	local ____fullscreenUi_105 -- 1304
	if fullscreenUi then -- 1304
		____fullscreenUi_105 = nil -- 1304
	else -- 1304
		____fullscreenUi_105 = fe and fe.roguelikeUi:getLedgerButtonRect() -- 1304
	end -- 1304
	local ____fullscreenUi_108 -- 1305
	if fullscreenUi then -- 1305
		____fullscreenUi_108 = nil -- 1305
	else -- 1305
		____fullscreenUi_108 = fe and fe.roguelikeUi:getExpandToggleRect() -- 1305
	end -- 1305
	local ____temp_113 -- 1306
	if not fullscreenUi and (p and p.reloadOpen) then -- 1306
		____temp_113 = fe and fe:getReloadWheelLayout() -- 1306
	else -- 1306
		____temp_113 = nil -- 1306
	end -- 1306
	local ____temp_118 -- 1307
	if not fullscreenUi and (p and p.craftBench.active) then -- 1307
		____temp_118 = fe and fe:getCraftBenchSelectedIndex() -- 1307
	else -- 1307
		____temp_118 = nil -- 1307
	end -- 1307
	local ____temp_122 = not fullscreenUi -- 1308
	if ____temp_122 then -- 1308
		local ____temp_121 = fe and fe.roguelikeUi:isLedgerOpen() -- 1308
		if ____temp_121 == nil then -- 1308
			____temp_121 = false -- 1308
		end -- 1308
		____temp_122 = ____temp_121 -- 1308
	end -- 1308
	____input_syncFrame_129(____input_128, { -- 1291
		viewport = uiVp, -- 1292
		mode = 1, -- 1293
		screen = ____temp_123, -- 1294
		play = p, -- 1295
		run = ____storyRun_124, -- 1296
		cam = ____isPlayMode_99, -- 1297
		input = ____input_125, -- 1298
		assistHintsEnabled = ____temp_100, -- 1299
		isMuted = ____temp_101, -- 1300
		isFullscreen = ____isFs_126, -- 1301
		storyTalentBoxes = ____storyTalentBoxes_127, -- 1302
		escortDeathBoxes = ____temp_102, -- 1303
		ledgerBox = ____fullscreenUi_105, -- 1304
		talentToggleBox = ____fullscreenUi_108, -- 1305
		reloadWheelLayout = ____temp_113, -- 1306
		craftSelectedIdx = ____temp_118, -- 1307
		ledgerOpen = ____temp_122, -- 1308
		settingsOpen = settingsOpen, -- 1309
		hudPauseBox = hudPauseBox, -- 1310
		tutorialQuick = tutorialQuick, -- 1311
		jitTipClose = jitTipClose, -- 1312
		dt = frameDt -- 1313
	}) -- 1313
end -- 1313
function renderTouchOverlay() -- 1317
	if input ~= nil then -- 1317
		input:renderOverlay() -- 1318
	end -- 1318
end -- 1318
function tick(frameDt) -- 1321
	appClock = appClock + math.min( -- 1322
		0.05, -- 1322
		math.max(0, frameDt) -- 1322
	) -- 1322
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 1323
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 1324
	if w ~= viewW or h ~= viewH then -- 1324
		viewW = w -- 1326
		viewH = h -- 1327
		applySize() -- 1328
	elseif isMobilePlatform() then -- 1328
		safeProbeTimer = safeProbeTimer + math.min( -- 1331
			0.1, -- 1331
			math.max(0, frameDt) -- 1331
		) -- 1331
		if appClock <= 3 or safeProbeTimer >= 0.5 then -- 1331
			safeProbeTimer = 0 -- 1333
			refreshViewportIfSafeChanged() -- 1334
		end -- 1334
	end -- 1334
	if input == nil then -- 1334
		return -- 1338
	end -- 1338
	local prevInputMode = input.inputMode -- 1340
	runWindowFitProbe(frameDt) -- 1341
	syncFrameAdapters(frameDt) -- 1342
	input:update(frameDt) -- 1343
	if input.inputMode ~= prevInputMode then -- 1343
		syncFrameAdapters(0) -- 1346
	end -- 1346
	if input.userInteracted then -- 1346
		onFirstUserGesture() -- 1350
	end -- 1350
	if input.kbmActivitySeq ~= lastKbmActivitySeq then -- 1350
		lastKbmActivitySeq = input.kbmActivitySeq -- 1355
		if not windowFocused then -- 1355
			windowFocused = true -- 1357
			syncPowerMode() -- 1358
		end -- 1358
	end -- 1358
	if fe ~= nil and windowFocused and fe.audio:isAppSuspended() then -- 1358
		fe.audio:setAppSuspended(false) -- 1364
		local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 1365
		fe.audio:setPaused(pausedNow) -- 1366
		fe.audio:diagEvent("watchdog-resume") -- 1367
	end -- 1367
	if pendingWinSizeSaveTimer > 0 then -- 1367
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt -- 1370
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then -- 1370
			do -- 1370
				pcall(function() -- 1370
					if not App.fullScreen then -- 1370
						local ws = App.winSize -- 1374
						if ws.width >= 640 and ws.height >= 360 then -- 1374
							input.settings.winWidth = math.floor(ws.width + 0.5) -- 1376
							input.settings.winHeight = math.floor(ws.height + 0.5) -- 1377
							saveControlSettings(input.settings) -- 1378
						end -- 1378
					end -- 1378
				end) -- 1378
			end -- 1378
		end -- 1378
	end -- 1378
	if input.muteTogglePressed and fe ~= nil then -- 1378
		input.muteTogglePressed = false -- 1387
		local muted = fe.audio:toggleAllMuted() -- 1388
		input.settings.muted = muted -- 1389
		saveControlSettings(input.settings) -- 1390
	end -- 1390
	if input.fullscreenTogglePressed then -- 1390
		input.fullscreenTogglePressed = false -- 1393
		toggleFullscreen() -- 1394
	end -- 1394
	syncPowerMode() -- 1396
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then -- 1396
		startupNoticeShown = true -- 1398
		local rel = getReleaseConfig() -- 1399
		if rel ~= nil and rel.saveFallbackReason == "readonly" then -- 1399
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5) -- 1401
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then -- 1401
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5) -- 1403
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then -- 1403
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5) -- 1405
		end -- 1405
	end -- 1405
	if input.artifactTogglePressed then -- 1405
		input.artifactTogglePressed = false -- 1409
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 1409
			play:toggleArtifactWeapon() -- 1412
		end -- 1412
	end -- 1412
	if input.bottleCanceled and play ~= nil then -- 1412
		input.bottleCanceled = false -- 1416
		play:cancelBottleAim(input) -- 1417
	end -- 1417
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then -- 1417
		if fe:canPickStoryTalent(play) then -- 1417
			play:chooseTalent(input.pickRoom - 1) -- 1424
		end -- 1424
	end -- 1424
	input.pickRoom = 0 -- 1427
	tickFrontend(frameDt) -- 1428
	renderTouchOverlay() -- 1429
end -- 1429
function registerPlay() -- 1433
	local reg = _G.package.loaded -- 1434
	reg["watch.play"] = play -- 1435
	reg["watch.room"] = ROOMS[current + 1].key -- 1436
end -- 1436
function ensurePlay(resume) -- 1440
	if storyRun == nil then -- 1440
		storyRun = createRun(20261124, "debug", profile) -- 1444
	end -- 1444
	finishedAutosaveRetryAt = 0 -- 1446
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun) -- 1447
	registerPlay() -- 1448
	clock:reset() -- 1449
	if fe ~= nil then -- 1449
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH) -- 1451
	end -- 1451
end -- 1451
function applyRoomTransition(p) -- 1456
	if p.wantRoom == "" then -- 1456
		return false -- 1458
	end -- 1458
	local key = p.wantRoom -- 1460
	p.wantRoom = "" -- 1461
	local idx = roomIndexByKey(key) -- 1462
	if idx < 0 then -- 1462
		return false -- 1464
	end -- 1464
	local profileSaved = flushProfile() -- 1469
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then -- 1469
		p.restartStory = false -- 1471
		if fe ~= nil then -- 1471
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1473
			fe.screen = "epilogue" -- 1474
		end -- 1474
		if input ~= nil then -- 1474
			input:clearTransient(true) -- 1476
		end -- 1476
		return true -- 1477
	end -- 1477
	local leaving = p:drainEvents() -- 1479
	if p.restartStory then -- 1479
		local nextSource = storyRun and storyRun.source or "debug" -- 1481
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124 -- 1482
		storyRun = createRun(nextSeed, nextSource, profile) -- 1483
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then -- 1483
		storyRun.story.hp = storyRun.story.maxHp -- 1486
	end -- 1486
	current = idx -- 1488
	trimUnusedCache() -- 1489
	ensurePlay() -- 1490
	local fresh = play -- 1491
	if fresh ~= nil then -- 1491
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then -- 1491
			fresh.phase = "prologue-wake" -- 1494
		end -- 1494
		fresh:adoptEvents(leaving) -- 1496
	end -- 1496
	if not p.restartStory then -- 1496
		saveCurrentSession() -- 1499
	end -- 1499
	clock:reset() -- 1501
	return true -- 1502
end -- 1502
function tickFrontend(frameDt) -- 1505
	if fe == nil or input == nil then -- 1505
		return -- 1507
	end -- 1507
	if fe.screen ~= "play" then -- 1507
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0 -- 1512
		local ____profilePending_result_142 -- 1513
		if profilePending() then -- 1513
			____profilePending_result_142 = flushProfileOnFrame() -- 1513
		else -- 1513
			____profilePending_result_142 = retryCleanup -- 1513
		end -- 1513
		local resumeCleanup = ____profilePending_result_142 -- 1513
		if resumeCleanup and play ~= nil then -- 1513
			clearFinishedAutosave(play) -- 1515
		end -- 1515
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH) -- 1517
		input:consumeEdges() -- 1518
		if act.type == "splashDone" then -- 1518
			fe.menus:resetInput() -- 1520
			fe.screen = "title" -- 1521
		elseif act.type == "continue" then -- 1521
			if continueOfficialStory() == nil then -- 1521
				fe:showToast("读取存档失败", 2.2) -- 1524
			end -- 1524
		elseif act.type == "start" or act.type == "replayStory" then -- 1524
			if clearSessionForRestart() then -- 1524
				enterPlayRoom( -- 1527
					officialStartIndex(), -- 1527
					"official", -- 1527
					true -- 1527
				) -- 1527
			end -- 1527
		elseif act.type == "startTutorial" then -- 1527
			startTutorialStage() -- 1529
		elseif act.type == "jump" and act.roomIndex ~= nil then -- 1529
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1529
				fe.menus:confirmUnsavedExit(act) -- 1532
			else -- 1532
				enterPlayRoom( -- 1534
					act.roomIndex, -- 1534
					"chapter", -- 1534
					false, -- 1534
					nil, -- 1534
					act.route, -- 1534
					act.gatePreset, -- 1534
					act.zoneIdx -- 1534
				) -- 1534
			end -- 1534
		elseif act.type == "openChapters" then -- 1534
			fe.menus:setArchiveState(profile) -- 1537
			fe.menus:refreshSaveSlots() -- 1538
			fe.menus:openChapters() -- 1539
			fe.screen = "chapters" -- 1540
		elseif act.type == "openControls" then -- 1540
			fe.menus:resetInput() -- 1542
			fe.screen = "controls" -- 1543
		elseif act.type == "openSaves" then -- 1543
			fe.menus:openSaves(false) -- 1545
			fe.screen = "saves" -- 1546
		elseif act.type == "openSettings" then -- 1546
			fe.menus:openSettings() -- 1548
			fe.screen = "settings" -- 1549
		elseif act.type == "loadSlot" and act.slot ~= nil then -- 1549
			if loadOfficialSlot(act.slot) ~= nil then -- 1549
				fe:showToast( -- 1552
					"已读取" .. slotDisplayName(act.slot), -- 1552
					2 -- 1552
				) -- 1552
			else -- 1552
				fe:showToast("读取存档失败", 2.2) -- 1554
			end -- 1554
		elseif act.type == "deleteSlot" and act.slot ~= nil then -- 1554
			deleteSaveSlotById(act.slot) -- 1557
		elseif act.type == "openHistory" then -- 1557
			fe.menus:openHistory(true) -- 1559
			fe.screen = "history" -- 1560
		elseif act.type == "backEpilogue" then -- 1560
			fe.menus:resetInput() -- 1562
			fe.screen = "epilogue" -- 1563
		elseif act.type == "backTitle" then -- 1563
			fe.menus:resetInput() -- 1565
			fe.screen = "title" -- 1566
		elseif act.type == "backPause" then -- 1566
			fe.menus:resetInput() -- 1568
			fe.screen = "play" -- 1569
		elseif act.type == "quit" then -- 1569
			quitGame() -- 1571
		end -- 1571
		return -- 1573
	end -- 1573
	if play == nil then -- 1573
		ensurePlay() -- 1578
	end -- 1578
	if play == nil then -- 1578
		return -- 1581
	end -- 1581
	local p = play -- 1583
	p.aimX = input.mx -- 1585
	p.aimY = input.my -- 1586
	local zoneTap = input.touchZoneTap -- 1588
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then -- 1588
		input.touchZoneTap = "" -- 1589
	end -- 1589
	if not p.paused and zoneTap ~= "" then -- 1589
		if zoneTap == "tactical:use" then -- 1589
			p:useTacticalItem() -- 1594
			input.fire.pressed = false -- 1595
		elseif zoneTap == "reload:reset" and p.reloadOpen then -- 1595
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0}) -- 1597
		elseif zoneTap == "reload:cancel" and p.reloadOpen then -- 1597
			fe.contract:submitIntent(p, {kind = "reloadCancel"}) -- 1599
		elseif zoneTap == "reload:ammo" and p.reloadOpen then -- 1599
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"}) -- 1601
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then -- 1601
			fe.roguelikeUi:closeLedger() -- 1603
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 1604
		elseif zoneTap == "craft:close" and p.craftBench.active then -- 1604
			fe.contract:submitIntent(p, {kind = "craftClose"}) -- 1606
		elseif zoneTap == "craft:confirm" and p.craftBench.active then -- 1606
			fe:confirmCraftBenchFromTouch(p) -- 1608
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then -- 1608
			local cIdx = __TS__ParseInt( -- 1610
				string.sub(zoneTap, 12), -- 1610
				10 -- 1610
			) -- 1610
			if cIdx >= 0 then -- 1610
				fe:selectCraftBenchCardFromTouch(p, cIdx) -- 1612
			end -- 1612
		elseif zoneTap == "tutorial:reset" and p.room.key == "tutorial" then -- 1612
			local ____opt_145 = p.tutorialDirector -- 1612
			if ____opt_145 ~= nil then -- 1612
				____opt_145:resetStep(p) -- 1615
			end -- 1615
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1616
			input.fire.pressed = false -- 1617
		elseif zoneTap == "tutorial:skip" and p.room.key == "tutorial" then -- 1617
			local ____opt_147 = p.tutorialDirector -- 1617
			if ____opt_147 ~= nil then -- 1617
				____opt_147:skipStep(p) -- 1619
			end -- 1619
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1620
			input.fire.pressed = false -- 1621
		elseif zoneTap == "jit:dismiss" then -- 1621
			local jitKind = fe.jitTip.activeKind -- 1623
			if jitKind == "reload" and not input.settings.reloadTipSeen then -- 1623
				input.settings.reloadTipSeen = true -- 1625
				saveControlSettings(input.settings) -- 1626
			elseif jitKind == "craft" and not input.settings.craftTipSeen then -- 1626
				input.settings.craftTipSeen = true -- 1628
				saveControlSettings(input.settings) -- 1629
			end -- 1629
			fe.jitTip:dismiss() -- 1631
			input.fire.pressed = false -- 1632
		end -- 1632
	end -- 1632
	if not p.paused and p.escortFailed then -- 1632
		local deathAction = "" -- 1638
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then -- 1638
			deathAction = "retry" -- 1640
		elseif zoneTap == "escort:title" then -- 1640
			deathAction = "title" -- 1642
		else -- 1642
			if input.navLeft or input.navPrevTab then -- 1642
				fe.roguelikeUi.deathSelected = 0 -- 1645
			elseif input.navRight or input.navNextTab then -- 1645
				fe.roguelikeUi.deathSelected = 1 -- 1647
			end -- 1647
			if input.pause.pressed or input.navBack then -- 1647
				deathAction = "title" -- 1650
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then -- 1650
				deathAction = "retry" -- 1652
			elseif p.escortFailedTicks >= 24 and input.navConfirm then -- 1652
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title" -- 1654
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then -- 1654
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH) -- 1657
			end -- 1657
		end -- 1657
		if deathAction == "retry" then -- 1657
			input:consumeEdges() -- 1661
			p:confirmEscortRestart() -- 1662
			applyRoomTransition(p) -- 1663
			return -- 1664
		end -- 1664
		if deathAction == "title" then -- 1664
			input:consumeEdges() -- 1667
			fe.audio:stopRoomTransient() -- 1668
			fe.menus:resetInput() -- 1669
			fe.screen = "title" -- 1670
			input:clearTransient(true) -- 1671
			return -- 1672
		end -- 1672
		input.pause.pressed = false -- 1674
		input.retry.pressed = false -- 1675
		input.fire.pressed = false -- 1676
	end -- 1676
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then -- 1676
		clock:reset() -- 1680
		fe:renderPlay( -- 1681
			frameDt, -- 1681
			p, -- 1681
			input, -- 1681
			stageVp.stageW, -- 1681
			stageVp.stageH -- 1681
		) -- 1681
		input:consumeEdges() -- 1682
		return -- 1683
	end -- 1683
	local offers = p:getStoryTalentOffers() -- 1686
	if fe:canPickStoryTalent(p) and #offers > 0 then -- 1686
		if fe.hud.talentSelected >= #offers then -- 1686
			fe.hud.talentSelected = 0 -- 1689
		end -- 1689
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then -- 1689
			local idx = __TS__ParseInt( -- 1692
				string.sub(zoneTap, 8), -- 1692
				10 -- 1692
			) -- 1692
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then -- 1692
				fe.hud.talentSelected = idx -- 1694
				input.fire.pressed = false -- 1695
			end -- 1695
		else -- 1695
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0 -- 1698
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta -- 1701
			if totalDelta ~= 0 then -- 1701
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers -- 1703
				input.talentDelta = 0 -- 1704
			end -- 1704
			if input.talentConfirm or p.talentModalActive and input.navConfirm then -- 1704
				p:chooseTalent(fe.hud.talentSelected) -- 1707
				input.talentConfirm = false -- 1708
				input.fire.pressed = false -- 1709
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then -- 1709
				input.fire.pressed = false -- 1712
			end -- 1712
		end -- 1712
	end -- 1712
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then -- 1712
		if input.navConfirm then -- 1712
			input.interact.pressed = true -- 1720
		end -- 1720
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed) -- 1722
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then -- 1722
			local profileSaved = flushProfile() -- 1724
			if profileSaved then -- 1724
				clearFinishedAutosave(p) -- 1725
			end -- 1725
			fe.audio:stopRoomTransient() -- 1726
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 1727
			fe.screen = "epilogue" -- 1731
			input:clearTransient(true) -- 1732
			input:consumeEdges() -- 1733
			return -- 1734
		end -- 1734
	end -- 1734
	if not p.paused and p.craftBench.active and input.pause.pressed then -- 1734
		p:closeCraftBench() -- 1739
		input:consumeEdges() -- 1740
		return -- 1741
	end -- 1741
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then -- 1741
		input.pause.pressed = true -- 1744
		input.fire.pressed = false -- 1745
		input.fire.held = false -- 1746
		input.uiPressed = false -- 1747
	end -- 1747
	if not p.paused and not p.escortFailed and input.pause.pressed then -- 1747
		p.paused = true -- 1750
		p:cancelBottleAim(input) -- 1751
		saveCurrentSession() -- 1752
		fe.menus:openPause() -- 1753
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 1754
		input:clearTransient(true) -- 1755
		input:consumeEdges() -- 1756
	end -- 1756
	if p.paused then -- 1756
		clock:reset() -- 1761
		local pauseAct = fe:renderPlay( -- 1762
			frameDt, -- 1762
			p, -- 1762
			input, -- 1762
			stageVp.stageW, -- 1762
			stageVp.stageH -- 1762
		) -- 1762
		input:consumeEdges() -- 1763
		if pauseAct.type == "resume" then -- 1763
			p.paused = false -- 1765
		elseif pauseAct.type == "tutorialResetStep" then -- 1765
			p.paused = false -- 1767
			local ____opt_149 = p.tutorialDirector -- 1767
			if ____opt_149 ~= nil then -- 1767
				____opt_149:resetStep(p) -- 1768
			end -- 1768
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1769
		elseif pauseAct.type == "tutorialSkipStep" then -- 1769
			p.paused = false -- 1771
			local ____opt_151 = p.tutorialDirector -- 1771
			if ____opt_151 ~= nil then -- 1771
				____opt_151:skipStep(p) -- 1772
			end -- 1772
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1773
		elseif pauseAct.type == "retry" then -- 1773
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then -- 1773
				p:restartEscortRun() -- 1776
				applyRoomTransition(p) -- 1777
			else -- 1777
				resetGateHpBeforeRetry(p) -- 1779
				ensurePlay({checkpoint = p.checkpoint}) -- 1780
			end -- 1780
		elseif pauseAct.type == "openChapters" then -- 1780
			fe.audio:stopRoomTransient() -- 1783
			fe.audio:setPaused(false) -- 1784
			fe.menus:setArchiveState(profile) -- 1785
			fe.menus:refreshSaveSlots() -- 1786
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or nil) -- 1787
			fe.menus:openChapters(current, p.storyRoute, activeZone) -- 1792
			fe.screen = "chapters" -- 1793
		elseif pauseAct.type == "toggleFullscreen" then -- 1793
			toggleFullscreen() -- 1795
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then -- 1795
			saveToManualSlot(pauseAct.slot) -- 1797
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then -- 1797
			if loadOfficialSlot(pauseAct.slot) ~= nil then -- 1797
				fe:showToast( -- 1800
					"已读取" .. slotDisplayName(pauseAct.slot), -- 1800
					2 -- 1800
				) -- 1800
			else -- 1800
				fe:showToast("读取存档失败", 2.2) -- 1802
			end -- 1802
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then -- 1802
			deleteSaveSlotById(pauseAct.slot) -- 1805
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then -- 1805
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then -- 1805
				fe.menus:confirmUnsavedExit(pauseAct) -- 1808
			elseif pauseAct.type == "quit" then -- 1808
				quitGame(false) -- 1810
			else -- 1810
				fe.menus:refreshSaveSlots() -- 1812
				fe.audio:stopRoomTransient() -- 1813
				trimUnusedCache() -- 1814
				fe.menus:resetInput() -- 1815
				fe.screen = "title" -- 1816
			end -- 1816
		end -- 1816
		return -- 1819
	end -- 1819
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 1822
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait" -- 1823
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then -- 1823
		input:consumeEdges() -- 1827
		if p.room.key == "tutorial" then -- 1827
			local ____opt_153 = p.tutorialDirector -- 1827
			if ____opt_153 ~= nil then -- 1827
				____opt_153:resetStep(p) -- 1829
			end -- 1829
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1830
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then -- 1830
			p:restartEscortRun() -- 1833
			applyRoomTransition(p) -- 1834
		else -- 1834
			resetGateHpBeforeRetry(p) -- 1837
			ensurePlay({checkpoint = p.checkpoint}) -- 1838
		end -- 1838
		return -- 1840
	end -- 1840
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH) -- 1843
	if worldPromptClick == "tap" then -- 1843
		input.interact.pressed = true -- 1845
		input.interact.held = true -- 1846
		input.frameInteractPressed = true -- 1847
		input.fire.pressed = false -- 1848
		input.fire.held = false -- 1849
	elseif worldPromptClick == "hold" then -- 1849
		if input.uiPressed or input.fire.pressed then -- 1849
			input.interact.pressed = true -- 1852
			input.frameInteractPressed = true -- 1853
		end -- 1853
		input.interact.held = true -- 1855
		input.fire.pressed = false -- 1856
		input.fire.held = false -- 1857
	end -- 1857
	local ____temp_157 = p.room.key == "tutorial" -- 1860
	if ____temp_157 then -- 1860
		local ____opt_155 = p.tutorialGuide -- 1860
		____temp_157 = (____opt_155 and ____opt_155.completed) == true -- 1860
	end -- 1860
	local tutorialDoneModal = ____temp_157 -- 1860
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt) -- 1861
	local i = 0 -- 1862
	do -- 1862
		i = 0 -- 1863
		while i < steps do -- 1863
			input:beginStep(i == 0) -- 1864
			p:update(STEP, input) -- 1865
			input:endStep() -- 1866
			if p.wantRoom ~= "" then -- 1866
				break -- 1868
			end -- 1868
			i = i + 1 -- 1863
		end -- 1863
	end -- 1863
	if applyRoomTransition(p) then -- 1863
		return -- 1874
	end -- 1874
	local profileSaved = flushProfileOnFrame() -- 1878
	if p.run.source == "official" and not p.paused and not p.run.finished then -- 1878
		runPlaySeconds = runPlaySeconds + math.min( -- 1880
			0.1, -- 1880
			math.max(0, frameDt) -- 1880
		) -- 1880
		autosaveTimer = autosaveTimer + math.min( -- 1881
			0.1, -- 1881
			math.max(0, frameDt) -- 1881
		) -- 1881
		if autosaveCooldown > 0 then -- 1881
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt) -- 1883
		end -- 1883
	end -- 1883
	if p.run.finished then -- 1883
		if profileSaved then -- 1883
			clearFinishedAutosave(p) -- 1887
		end -- 1887
	elseif p.sessionDirty then -- 1887
		if appClock >= autosaveRetryAt then -- 1887
			saveCurrentSession() -- 1889
		end -- 1889
	elseif canSaveSession() and autosaveCooldown <= 0 then -- 1889
		local sig = sessionMilestoneSignature(p) -- 1891
		if lastAutosaveSig == "" then -- 1891
			lastAutosaveSig = sig -- 1893
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then -- 1893
			saveCurrentSession() -- 1895
		end -- 1895
	end -- 1895
	local playAct = fe:renderPlay( -- 1898
		frameDt, -- 1898
		p, -- 1898
		input, -- 1898
		stageVp.stageW, -- 1898
		stageVp.stageH -- 1898
	) -- 1898
	if playAct.type == "tutorialResetStep" then -- 1898
		local ____opt_158 = p.tutorialDirector -- 1898
		if ____opt_158 ~= nil then -- 1898
			____opt_158:resetStep(p) -- 1900
		end -- 1900
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1901
	elseif playAct.type == "tutorialSkipStep" then -- 1901
		local ____opt_160 = p.tutorialDirector -- 1901
		if ____opt_160 ~= nil then -- 1901
			____opt_160:skipStep(p) -- 1903
		end -- 1903
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH) -- 1904
	elseif playAct.type == "start" then -- 1904
		input:clearTransient(true) -- 1906
		if clearSessionForRestart() then -- 1906
			enterPlayRoom( -- 1907
				officialStartIndex(), -- 1907
				"official", -- 1907
				true -- 1907
			) -- 1907
		end -- 1907
	elseif playAct.type == "toTitle" then -- 1907
		fe.menus:refreshSaveSlots() -- 1909
		fe.audio:stopRoomTransient() -- 1910
		trimUnusedCache() -- 1911
		fe.menus:resetInput() -- 1912
		fe.screen = "title" -- 1913
		input:clearTransient(true) -- 1914
	end -- 1914
end -- 1914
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
			fe.audio:setAppSuspended(false) -- 196
			local pausedNow = play ~= nil and play.paused and fe.screen == "play" -- 197
			fe.audio:setPaused(pausedNow) -- 198
			fe.audio:diagEvent(("focusGained(" .. eventLabel) .. ")") -- 199
		else -- 199
			fe.audio:diagEvent(("focusLost(" .. eventLabel) .. ")") -- 201
			fe.audio:setAppSuspended(true) -- 202
		end -- 202
	end -- 202
	syncPowerMode() -- 205
end -- 191
local function handleBackButton() -- 294
	if fe == nil then -- 294
		return -- 296
	end -- 296
	if fe.screen == "splash" then -- 296
		fe.menus:resetSplash() -- 299
		fe.screen = "title" -- 300
		fe.menus:resetInput() -- 301
		return -- 302
	end -- 302
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then -- 302
		fe.menus:triggerBack() -- 305
		return -- 306
	end -- 306
	if fe.screen == "title" then -- 306
		if not canQuitApp() then -- 306
			fe:showToast("按系统返回主界面或切换应用离开", 1.8) -- 310
			return -- 311
		end -- 311
		if appClock - lastBackPressClock <= 2 then -- 311
			quitGame() -- 314
		else -- 314
			lastBackPressClock = appClock -- 316
			fe:showToast("再按一次返回退出游戏", 2) -- 317
		end -- 317
		return -- 319
	end -- 319
	if fe.screen == "play" and play ~= nil then -- 319
		if play.escortFailed then -- 319
			fe.audio:stopRoomTransient() -- 323
			fe.menus:resetInput() -- 324
			fe.screen = "title" -- 325
			if input ~= nil then -- 325
				input:clearTransient(true) -- 326
			end -- 326
			return -- 327
		end -- 327
		if fe.roguelikeUi:isLedgerOpen() then -- 327
			fe.roguelikeUi:closeLedger() -- 330
			return -- 331
		end -- 331
		if play.paused then -- 331
			fe.menus:triggerBack() -- 334
			return -- 335
		end -- 335
		if play.craftBench.active then -- 335
			play:closeCraftBench() -- 338
			return -- 339
		end -- 339
		play.paused = true -- 341
		play:cancelBottleAim(input) -- 342
		saveCurrentSession() -- 343
		fe.menus:openPause() -- 344
		if input ~= nil then -- 344
			input:clearTransient(true) -- 345
		end -- 345
	end -- 345
end -- 294
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount) -- 354
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1 -- 356
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then -- 356
		quitGame() -- 358
		return -- 359
	end -- 359
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count) -- 362
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then -- 362
		fe.screen = "play" -- 364
	end -- 364
	if fe.screen == "splash" then -- 364
		fe.menus:resetSplash() -- 367
		fe.screen = "title" -- 368
		fe.menus:focusQuit("title") -- 369
		fe:showToast( -- 370
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出", -- 370
			2.6 -- 370
		) -- 370
		return -- 371
	end -- 371
	if fe.screen == "play" and play ~= nil then -- 371
		if fe.roguelikeUi:isLedgerOpen() then -- 371
			fe.roguelikeUi:closeLedger() -- 375
		end -- 375
		if not play.paused then -- 375
			if play.craftBench.active then -- 375
				play:closeCraftBench() -- 379
			end -- 379
			play.paused = true -- 381
			play:cancelBottleAim(input) -- 382
			local saved = saveCurrentSession() -- 383
			fe.menus:openPause() -- 384
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 385
			if input ~= nil then -- 385
				input:clearTransient(true) -- 386
			end -- 386
			syncPowerMode() -- 387
			fe:showToast( -- 388
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）", -- 388
				3 -- 388
			) -- 388
			return -- 389
		end -- 389
		fe.menus:focusQuit("play") -- 391
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 392
		fe:showToast( -- 393
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 393
			2.6 -- 393
		) -- 393
		return -- 394
	end -- 394
	if fe.screen == "title" then -- 394
		fe.menus:focusQuit("title") -- 397
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 398
		fe:showToast( -- 399
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出", -- 399
			2.6 -- 399
		) -- 399
		return -- 400
	end -- 400
	fe.screen = "title" -- 402
	fe.menus:focusQuit("title") -- 403
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 404
	fe:showToast( -- 405
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出", -- 405
		2.6 -- 405
	) -- 405
end -- 354
function ____exports.start(parent, _initialMode, startScreen) -- 727
	if _initialMode == nil then -- 727
		_initialMode = 1 -- 727
	end -- 727
	if startScreen == nil then -- 727
		startScreen = "title" -- 727
	end -- 727
	root = parent -- 728
	local loaded = loadSave() -- 732
	profile = loaded.state -- 733
	profileStatus = loaded.status -- 734
	profileDetail = loaded.detail -- 735
	fe = __TS__New(WatchFrontend, parent) -- 736
	fe.screen = startScreen -- 737
	if startScreen == "splash" then -- 737
		fe.menus:resetSplash() -- 739
	end -- 739
	fe.menus:setArchiveState(profile) -- 741
	fe.menus:refreshSaveSlots() -- 742
	fe:setVisible(true) -- 743
	input = __TS__New(Input) -- 745
	fe.audio:applyUserVolumes(input.settings) -- 746
	fe.contract:setAssistHintsEnabled(input.settings.assistHints) -- 747
	if input.settings.muted then -- 747
		fe.audio:setAllMuted(true) -- 749
	end -- 749
	fe.menus.onToggleFullscreen = function() -- 751
		toggleFullscreen() -- 752
	end -- 751
	fe.menus.onViewportSettingsChanged = function() -- 754
		applySize() -- 755
	end -- 754
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then -- 754
		do -- 754
			pcall(function() -- 754
				if input.settings.fullscreen then -- 754
					if not App.fullScreen then -- 754
						App.fullScreen = true -- 762
					end -- 762
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then -- 762
					local curSize = App.winSize -- 765
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then -- 765
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight) -- 768
						scheduleWindowFitProbe() -- 770
					end -- 770
				end -- 770
			end) -- 770
		end -- 770
	end -- 770
	windowFocused = true -- 777
	lastAppliedIdle = nil -- 778
	startupNoticeShown = false -- 779
	syncPowerMode() -- 780
	input:attach( -- 781
		parent, -- 781
		{ -- 781
			onFirstUserGesture = function() -- 782
				onFirstUserGesture() -- 783
			end, -- 782
			onToggleFullscreen = function() -- 785
				toggleFullscreen() -- 786
			end, -- 785
			onKeyDownEvent = function(____, key) -- 788
				if input == nil then -- 788
					return -- 790
				end -- 790
				local kbmActive = input:isKbmMode() -- 792
				local modeLocked = input:isModeLocked() -- 793
				local allowKbmGameplay = kbmActive or not modeLocked -- 794
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused -- 795
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings()) -- 796
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then -- 796
					if not allowKbmGameplay then -- 796
						return -- 801
					end -- 801
					if key == "1" or key == "2" or key == "3" then -- 801
						input:requestPickRoom(__TS__Number(key)) -- 804
						return -- 805
					end -- 805
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then -- 805
						play:toggleArtifactWeapon() -- 808
						return -- 809
					end -- 809
				end -- 809
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then -- 809
					if allowKbmGameplay then -- 809
						fe.menus:onKeyEvent(key) -- 814
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then -- 814
						fe.menus:onKeyEvent(key) -- 819
					end -- 819
				end -- 819
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then -- 819
					if key == "E" then -- 819
						input.interact.pressed = true -- 824
					elseif key == "Space" then -- 824
						input.jump.pressed = true -- 826
					elseif key == "Escape" then -- 826
						input.pause.pressed = true -- 828
					end -- 828
				end -- 828
			end -- 788
		} -- 788
	) -- 788
	parent:gslot( -- 835
		"AppChange", -- 835
		function(settingName) -- 835
			if settingName == "Size" then -- 835
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width -- 837
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height -- 838
				if curW > 0 and curH > 0 then -- 838
					viewW = curW -- 840
					viewH = curH -- 841
					applySize() -- 842
				end -- 842
				if input ~= nil and isDesktopNative() then -- 842
					pendingWinSizeSaveTimer = 0.45 -- 845
				end -- 845
				return -- 847
			end -- 847
			if input == nil or not isDesktopNative() then -- 847
				return -- 850
			end -- 850
			if settingName == "FullScreen" then -- 850
				do -- 850
					pcall(function() -- 850
						input.settings.fullscreen = App.fullScreen -- 854
						saveControlSettings(input.settings) -- 855
					end) -- 855
				end -- 855
			end -- 855
		end -- 835
	) -- 835
	parent:gslot( -- 863
		"AppEvent", -- 863
		function(eventType, payload) -- 863
			if eventType == "BackButton" then -- 863
				handleBackButton() -- 865
				return -- 866
			end -- 866
			if eventType == "LowMemory" then -- 866
				trimUnusedCache() -- 869
				return -- 870
			end -- 870
			if eventType == "WindowClose" then -- 870
				handleWindowClose(type(payload) == "number" and payload or nil) -- 873
				return -- 874
			end -- 874
			if eventType == "Quit" or eventType == "Shutdown" then -- 874
				flushProfile() -- 877
				saveCurrentSession() -- 878
				if input ~= nil then -- 878
					input:clearTransient(false) -- 879
				end -- 879
				if fe ~= nil then -- 879
					fe.audio:flushDiag() -- 880
				end -- 880
				return -- 881
			end -- 881
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then -- 881
				windowFocused = false -- 884
				if play ~= nil and play.craftBench.active then -- 884
					play:closeCraftBench() -- 886
				end -- 886
				flushProfile() -- 888
				saveCurrentSession() -- 889
				if input ~= nil then -- 889
					input:clearTransient(true) -- 890
				end -- 890
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then -- 890
					play.paused = true -- 892
					play:cancelBottleAim(input) -- 893
					fe.menus:openPause() -- 894
				end -- 894
				applyWindowFocusState(false, eventType) -- 896
				return -- 897
			end -- 897
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" or eventType == "WindowShown" then -- 897
				applyWindowFocusState(true, eventType) -- 900
				if isMobilePlatform() then -- 900
					safeProbeTimer = 0 -- 902
					refreshViewportIfSafeChanged() -- 903
				end -- 903
			end -- 903
		end -- 863
	) -- 863
	viewW = View.size.width -- 908
	viewH = View.size.height -- 909
	applySize() -- 910
	local reg = _G.package.loaded -- 913
	reg["watch.input"] = input -- 914
	reg["watch.touch"] = input:getTouchRouter() -- 915
	reg["watch.gamepad"] = input:getGamepadRouter() -- 916
	reg["watch.fe"] = { -- 917
		setWindowFocused = function(focused) -- 919
			applyWindowFocusState(focused, "debug-sim") -- 920
		end, -- 919
		setScreen = function(sc) -- 922
			if fe == nil then -- 922
				return -- 924
			end -- 924
			clock:reset() -- 926
			fe.screen = sc -- 927
			if sc == "splash" then -- 927
				fe.menus:resetSplash() -- 929
			elseif sc == "chapters" then -- 929
				fe.menus:setArchiveState(profile) -- 931
				fe.menus:openChapters() -- 932
			elseif sc == "epilogue" then -- 932
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared) -- 934
			elseif sc == "history" then -- 934
				fe.menus:openHistory(false) -- 939
			else -- 939
				fe.menus:resetInput() -- 941
			end -- 941
			if sc == "play" then -- 941
				ensurePlay() -- 944
			end -- 944
		end, -- 922
		jumpRoom = function(keyOrIdx) -- 947
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx) -- 948
			if idx >= 0 and idx < #ROOMS then -- 948
				enterPlayRoom(idx, "debug") -- 950
			end -- 950
		end, -- 947
		getPlay = function() return play end, -- 953
		getFrontend = function() return fe end, -- 954
		startStory = function(seed) -- 956
			enterPlayRoom( -- 957
				officialStartIndex(), -- 957
				"official", -- 957
				true, -- 957
				seed -- 957
			) -- 957
			return play -- 958
		end, -- 956
		previewChapter = function(idx, routeOrSeed, seed, gatePreset) -- 961
			enterPlayRoom( -- 962
				idx, -- 962
				"chapter", -- 962
				false, -- 962
				type(routeOrSeed) == "number" and routeOrSeed or seed, -- 962
				type(routeOrSeed) == "string" and routeOrSeed or nil, -- 963
				gatePreset -- 963
			) -- 963
			return play -- 964
		end, -- 961
		startTutorial = function() return startTutorialStage() end, -- 967
		getStoryRun = function() return storyRun end, -- 968
		getProfilePending = function() return profilePending() end, -- 969
		flushProfileNow = function() return flushProfile() end, -- 970
		getProfile = function() return profile end, -- 972
		getProfileStatus = function() return profileStatus end, -- 973
		getProfileDetail = function() return profileDetail end, -- 974
		useTestSave = function(name) -- 975
			setSaveFile(name) -- 976
			setSessionFile(name == "" and "" or name .. ".session") -- 977
			clearProfilePending() -- 978
			local loaded = loadSave() -- 979
			profile = loaded.state -- 980
			profileStatus = loaded.status -- 981
			profileDetail = loaded.detail -- 982
			if fe ~= nil then -- 982
				fe.menus:setArchiveState(profile) -- 983
			end -- 983
			if fe ~= nil then -- 983
				fe.menus:refreshSaveSlots() -- 984
			end -- 984
		end, -- 975
		useTestSession = function(name) -- 986
			setSessionFile(name) -- 987
			if fe ~= nil then -- 987
				fe.menus:refreshSaveSlots() -- 988
			end -- 988
		end, -- 986
		getSessionFile = getSessionFile, -- 990
		hasSessionSave = hasSessionSave, -- 991
		saveSessionNow = function() return saveCurrentSession() end, -- 992
		clearSessionNow = function() -- 993
			local ok = clearSession() -- 994
			if fe ~= nil then -- 994
				fe.menus:refreshSaveSlots() -- 995
			end -- 995
			return ok -- 996
		end, -- 993
		continueStory = function() return continueOfficialStory() end, -- 998
		listSaveSlots = function() return listSaveSlots() end, -- 999
		saveToSlot = function(slot) return saveToManualSlot(slot) end, -- 1000
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end, -- 1001
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end, -- 1002
		canSaveSession = function() return canSaveSession() end, -- 1003
		saveNow = function() return saveSave(profile) end, -- 1004
		getSaveFile = getSaveFile, -- 1005
		isRelease = function() return isReleaseBuild() end, -- 1006
		getReleaseVersion = function() -- 1007
			local ____opt_63 = getReleaseConfig() -- 1007
			return ____opt_63 and ____opt_63.version or "dev" -- 1007
		end, -- 1007
		toggleFullscreen = function() return toggleFullscreen() end, -- 1008
		quitGame = function() return quitGame() end, -- 1009
		handleBackButton = function() return handleBackButton() end, -- 1010
		getViewport = function() return stageVp end, -- 1011
		getTargetId = function() return getActiveTarget().id end, -- 1012
		getTouchController = function() return input and input:getTouchControls() end, -- 1013
		getTouchRouter = function() return input and input:getTouchRouter() end, -- 1014
		getGamepad = function() return input and input:getGamepadRouter() end, -- 1015
		setGamepadSim = function(state) -- 1016
			if input ~= nil then -- 1016
				input:setGamepadSim(state) -- 1017
			end -- 1017
		end, -- 1016
		injectTouch = function(phase, id, x, y, fromMouse) -- 1019
			if input ~= nil then -- 1019
				input:injectTouch( -- 1020
					phase, -- 1020
					id, -- 1020
					x, -- 1020
					y, -- 1020
					fromMouse -- 1020
				) -- 1020
			end -- 1020
		end, -- 1019
		injectMouseEvent = function(phase, x, y, button) -- 1022
			if input ~= nil then -- 1022
				input:injectMouseEvent(phase, x, y, button) -- 1023
			end -- 1023
		end, -- 1022
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end, -- 1025
		setInputMode = function(m) -- 1026
			if input ~= nil then -- 1026
				input:setInputMode(m) -- 1027
			end -- 1027
		end, -- 1026
		setModePref = function(pref) -- 1029
			if input ~= nil then -- 1029
				input:setModePref(pref) -- 1030
			end -- 1030
		end, -- 1029
		applyViewportForTest = function(w, h) -- 1032
			if w ~= nil and h ~= nil and w > 0 and h > 0 then -- 1032
				testViewportOverride = {w = w, h = h} -- 1034
				viewW = w -- 1035
				viewH = h -- 1036
			else -- 1036
				testViewportOverride = nil -- 1038
				viewW = View.size.width -- 1039
				viewH = View.size.height -- 1040
			end -- 1040
			applySize() -- 1042
			return stageVp -- 1043
		end, -- 1032
		getToast = function() return fe and fe:getToastText() or "" end -- 1045
	} -- 1045
	if startScreen == "play" then -- 1045
		ensurePlay() -- 1049
	end -- 1049
	parent:schedule(function(frameDt) -- 1052
		tick(frameDt) -- 1053
		return false -- 1054
	end) -- 1052
end -- 727
return ____exports -- 727