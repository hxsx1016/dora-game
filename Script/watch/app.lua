-- [ts]: app.ts
local ____lualib = require("lualib_bundle")
local __TS__New = ____lualib.__TS__New
local __TS__StringSplit = ____lualib.__TS__StringSplit
local __TS__Number = ____lualib.__TS__Number
local __TS__ParseInt = ____lualib.__TS__ParseInt
local ____exports = {}
local safeSigOf, trimUnusedCache, refreshViewportIfSafeChanged, randomRunSeed, syncPowerMode, onFirstUserGesture, toggleFullscreen, slotDisplayName, quitGame, canSaveSession, clearSessionForRestart, exportSessionWithMeta, sessionMilestoneSignature, saveCurrentSession, saveToManualSlot, deleteSaveSlotById, isScriptedPhaseLocked, resetGateHpBeforeRetry, continueOfficialStory, loadOfficialSlot, flushProfile, flushProfileOnFrame, clearFinishedAutosave, officialStartIndex, enterPlayRoom, startTutorialStage, applySize, syncFrameAdapters, renderTouchOverlay, tick, registerPlay, ensurePlay, applyRoomTransition, tickFrontend, root, storyRun, profile, profileStatus, current, viewW, viewH, input, play, fe, clock, stageVp, testViewportOverride, audioUnlocked, appClock, runPlaySeconds, autosaveTimer, AUTOSAVE_INTERVAL_AFTER_WRITE, autosaveCooldown, autosaveRetryAt, profileRetryAt, finishedAutosaveRetryAt, lastAutosaveSig, windowFocused, lastAppliedIdle, pendingWinSizeSaveTimer, startupNoticeShown, lastSafeSig, safeProbeTimer
local ____Dora = require("Dora")
local App = ____Dora.App
local Cache = ____Dora.Cache
local Size = ____Dora.Size
local Vec2 = ____Dora.Vec2
local View = ____Dora.View
local ____target = require("Script.watch.target")
local getActiveTarget = ____target.getActiveTarget
local ____rooms = require("Script.watch.rooms")
local ROOMS = ____rooms.ROOMS
local roomIndexByKey = ____rooms.roomIndexByKey
local ____input = require("Script.watch.input")
local Input = ____input.Input
local ____play = require("Script.watch.play")
local Play = ____play.Play
local ____play_prompts = require("Script.watch.fe.ui.play_prompts")
local isCutsceneBlockingPlay = ____play_prompts.isCutsceneBlockingPlay
local ____clock = require("Script.watch.clock")
local STEP = ____clock.STEP
local StepClock = ____clock.StepClock
local ____controls_config = require("Script.watch.controls_config")
local saveControlSettings = ____controls_config.saveControlSettings
local ____platform = require("Script.watch.platform")
local canQuitApp = ____platform.canQuitApp
local canToggleFullscreen = ____platform.canToggleFullscreen
local computeStageViewport = ____platform.computeStageViewport
local getReleaseConfig = ____platform.getReleaseConfig
local isDesktopNative = ____platform.isDesktopNative
local isMobilePlatform = ____platform.isMobilePlatform
local isReleaseMode = ____platform.isReleaseMode
local ____frontend = require("Script.watch.fe.frontend")
local WatchFrontend = ____frontend.WatchFrontend
local ____run = require("Script.watch.run")
local createArchive = ____run.createArchive
local createRun = ____run.createRun
local createStoryTalents = ____run.createStoryTalents
local normalizeLegacyTalent = ____run.normalizeLegacyTalent
local ____tutorial_stage = require("Script.watch.tutorial_stage")
local TUTORIAL_ROOM = ____tutorial_stage.TUTORIAL_ROOM
local ____save = require("Script.watch.save")
local emptySave = ____save.emptySave
local loadSave = ____save.loadSave
local saveSave = ____save.saveSave
local setSaveFile = ____save.setSaveFile
local getSaveFile = ____save.getSaveFile
local markProfilePending = ____save.markProfilePending
local flushSaveProfile = ____save.flushProfile
local clearProfilePending = ____save.clearProfilePending
local profilePending = ____save.profilePending
local saveSession = ____save.saveSession
local clearSession = ____save.clearSession
local hasSessionSave = ____save.hasSessionSave
local setSessionFile = ____save.setSessionFile
local getSessionFile = ____save.getSessionFile
local listSaveSlots = ____save.listSaveSlots
local loadSlot = ____save.loadSlot
local saveSlot = ____save.saveSlot
local deleteSlot = ____save.deleteSlot
local nowUnixSeconds = ____save.nowUnixSeconds
function safeSigOf(s)
	return (((((tostring(s.left) .. ",") .. tostring(s.right)) .. ",") .. tostring(s.top)) .. ",") .. tostring(s.bottom)
end
function trimUnusedCache()
	do
		pcall(function()
			Cache:removeUnused()
		end)
	end
	if fe ~= nil then
		fe.audio:prewarmUiAudio()
	end
end
function refreshViewportIfSafeChanged()
	if root == nil or viewW <= 0 or viewH <= 0 then
		return
	end
	local probe = computeStageViewport(viewW, viewH, input and input.settings.aspectMode)
	local sig = safeSigOf(probe.safe)
	if sig ~= lastSafeSig or probe.portraitScale ~= stageVp.portraitScale or probe.isPortrait ~= stageVp.isPortrait or probe.stageX ~= stageVp.stageX or probe.stageY ~= stageVp.stageY or probe.stageW ~= stageVp.stageW or probe.stageH ~= stageVp.stageH then
		applySize()
	end
end
function randomRunSeed()
	return math.max(
		1,
		math.floor(math.abs(App.rand)) % 2147483646
	)
end
function syncPowerMode()
	if not isDesktopNative() then
		return
	end
	local wantIdle = not windowFocused
	if lastAppliedIdle == wantIdle then
		return
	end
	lastAppliedIdle = wantIdle
	do
		pcall(function()
			App.idled = wantIdle
		end)
	end
end
function onFirstUserGesture()
	if audioUnlocked or fe == nil then
		return
	end
	audioUnlocked = true
	fe.audio:unlockAndResyncAfterGesture()
end
function toggleFullscreen()
	if not canToggleFullscreen() then
		return false
	end
	do
		local function ____catch()
			return true, false
		end
		local ____try, ____hasReturned, ____returnValue = pcall(function()
			local next = not App.fullScreen
			App.fullScreen = next
			if input ~= nil then
				input.settings.fullscreen = next
				saveControlSettings(input.settings)
			end
			return true, next
		end)
		if not ____try then
			____hasReturned, ____returnValue = ____catch()
		end
		if ____hasReturned then
			return ____returnValue
		end
	end
end
function slotDisplayName(slot)
	if slot == "auto" then
		return "自动存档"
	end
	if slot == 1 then
		return "档案一"
	end
	if slot == 2 then
		return "档案二"
	end
	return "档案三"
end
function quitGame(saveBeforeQuit)
	if saveBeforeQuit == nil then
		saveBeforeQuit = true
	end
	flushProfile()
	if saveBeforeQuit then
		saveCurrentSession()
	end
	if input ~= nil and isDesktopNative() then
		do
			pcall(function()
				input.settings.fullscreen = App.fullScreen
				if not App.fullScreen then
					local ws = App.winSize
					if ws.width >= 640 and ws.height >= 360 then
						input.settings.winWidth = math.floor(ws.width + 0.5)
						input.settings.winHeight = math.floor(ws.height + 0.5)
					end
				end
				saveControlSettings(input.settings)
			end)
		end
	end
	if input ~= nil then
		input:clearTransient(false)
	end
	if fe ~= nil then
		fe.audio:stopRoomTransient()
	end
	if not canQuitApp() then
		current = 0
		play = nil
		clock:reset()
		if fe ~= nil then
			fe.audio:stopRoomTransient()
			fe.screen = "title"
			fe.menus:resetInput()
		end
		return
	end
	App:shutdown()
end
function canSaveSession()
	if fe == nil or play == nil or storyRun == nil then
		return false
	end
	local pausedChapters = fe.screen == "chapters" and play.paused and fe.menus:isChoosingChapterFromPause()
	if fe.screen ~= "play" and not pausedChapters then
		return false
	end
	if storyRun.source ~= "official" or play.run.source ~= "official" or play.run.finished then
		return false
	end
	if play.room.key == "tutorial" or play.room.key == "museum" or play.room.key == "tower" and play.phase == "tower-end" then
		return false
	end
	return true
end
function clearSessionForRestart(profileSaved)
	if profileSaved == nil then
		profileSaved = flushProfile()
	end
	if not profileSaved then
		if fe ~= nil then
			fe:showToast("档案保存失败，已保留自动存档", 3)
		end
		return false
	end
	if not clearSession() then
		if fe ~= nil then
			fe:showToast("清理自动存档失败，请检查目录写权限后重试", 3)
		end
		return false
	end
	if fe ~= nil then
		fe.menus:refreshSaveSlots()
	end
	return true
end
function exportSessionWithMeta()
	if play == nil then
		return nil
	end
	local snap = play:exportSession()
	snap.savedAt = nowUnixSeconds()
	snap.playSeconds = math.max(
		0,
		math.floor(runPlaySeconds)
	)
	return snap
end
function sessionMilestoneSignature(p)
	local inv = p.run.inventory
	local takenCount = 0
	for k in pairs(p.run.taken) do
		if p.run.taken[k] == true then
			takenCount = takenCount + 1
		end
	end
	local segCount = 0
	for k in pairs(p.run.story.segments) do
		if p.run.story.segments[k] == true then
			segCount = segCount + 1
		end
	end
	return (((((((((((((((((((((((((((((p.room.key .. "|") .. tostring(p.checkpoint)) .. "|") .. p.phase) .. "|") .. tostring(p.run.story.hp)) .. "|") .. p.run.story.route) .. "|") .. tostring(inv.wood)) .. ":") .. tostring(inv.bell)) .. ":") .. tostring(inv.scrap)) .. ":") .. tostring(inv.wedge)) .. ":") .. tostring(inv.ammo)) .. "|") .. tostring(takenCount)) .. ":") .. tostring(segCount)) .. "|") .. (p.cartDocked and "1" or "0")) .. "|") .. (p.hasBottle and "1" or "0")) .. "|") .. (p.passed and "1" or "0")) .. "|") .. p.equippedWeapon
end
function saveCurrentSession()
	if not canSaveSession() or play == nil then
		return false
	end
	local snap = exportSessionWithMeta()
	if snap == nil then
		return false
	end
	local ok = saveSession(snap)
	play.sessionDirty = not ok
	autosaveRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE
	if ok then
		autosaveTimer = 0
		autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE
		lastAutosaveSig = sessionMilestoneSignature(play)
	end
	if fe ~= nil then
		fe.menus:refreshSaveSlots()
	end
	return ok
end
function saveToManualSlot(slot)
	if not canSaveSession() or play == nil then
		if fe ~= nil then
			fe:showToast("当前段落无法手动存档", 2)
		end
		return false
	end
	local snap = exportSessionWithMeta()
	if snap == nil then
		return false
	end
	local ok = saveSlot(slot, snap)
	if fe ~= nil then
		fe.menus:refreshSaveSlots()
	end
	if ok then
		if fe ~= nil then
			fe:showToast(
				"已保存至" .. slotDisplayName(slot),
				2
			)
		end
	else
		if fe ~= nil then
			fe:showToast("保存失败，请检查目录写权限", 2.4)
		end
	end
	return ok
end
function deleteSaveSlotById(slot)
	local ok = deleteSlot(slot)
	if fe ~= nil then
		fe.menus:refreshSaveSlots()
	end
	if fe ~= nil then
		fe:showToast(
			ok and "已删除" .. slotDisplayName(slot) or "删除存档失败",
			2
		)
	end
	return ok
end
function isScriptedPhaseLocked(roomKey, phase)
	if roomKey == "prologue" or roomKey == "city_night" then
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" or phase == "prologue-give" then
			return true
		end
	end
	if roomKey == "gate" or roomKey == "city_night" then
		if phase == "gate-farewell" or phase == "gate-count" or phase == "gate-wait" or phase == "gate-hand" then
			return true
		end
	end
	if roomKey == "tower" then
		return phase == "tower-given"
	end
	return false
end
function resetGateHpBeforeRetry(p)
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and not p.storySettled and p.phase ~= "gate-send" and storyRun ~= nil then
		local previewHp = p:getGatePreviewHp()
		storyRun.story.hp = previewHp > 0 and previewHp or p.maxHp
	end
end
function continueOfficialStory()
	return loadOfficialSlot("auto")
end
function loadOfficialSlot(slot)
	if slot == "auto" and (play and play.escortFailed) and play.run.source == "official" and play.sessionDirty then
		play:confirmEscortRestart()
		applyRoomTransition(play)
		if fe ~= nil then
			fe.screen = "play"
		end
		return play
	end
	local res = loadSlot(slot)
	if res.status ~= "ok" or res.state == nil then
		if fe ~= nil then
			fe.menus:refreshSaveSlots()
		end
		return nil
	end
	local s = res.state
	local idx = roomIndexByKey(s.roomKey)
	if idx < 0 then
		return nil
	end
	autosaveRetryAt = 0
	runPlaySeconds = math.max(0, s.playSeconds or 0)
	autosaveTimer = 0
	autosaveCooldown = AUTOSAVE_INTERVAL_AFTER_WRITE
	lastAutosaveSig = ""
	storyRun = createRun(s.seed, "official", profile)
	storyRun.checkpoint = s.checkpoint
	storyRun.story.route = s.route
	storyRun.story.hp = s.hp
	storyRun.story.maxHp = s.maxHp
	storyRun.story.hpAtGate = s.hpAtGate
	storyRun.story.maxHpAtGate = s.maxHpAtGate
	storyRun.story.settled = s.settled
	storyRun.story.phase = s.phase
	storyRun.story.countTick = s.countTick
	storyRun.story.phaseTick = s.phaseTick
	storyRun.story.handTicks = s.handTicks
	storyRun.story.handDone = s.handDone
	storyRun.story.lineSaid = s.lineSaid
	storyRun.story.tied = s.tied
	storyRun.story.carry = s.carry
	storyRun.story.escortDone = s.escortDone
	storyRun.story.craftedWeapon = s.craftedWeapon
	storyRun.story.equippedWeapon = s.equippedWeapon
	storyRun.inventory.wood = s.wood
	storyRun.inventory.bell = s.bell
	storyRun.inventory.scrap = s.scrap
	storyRun.inventory.wedge = s.wedge
	storyRun.inventory.ammo = s.ammo
	storyRun.inventory.shield = s.shield
	storyRun.inventory.pass = s.pass
	storyRun.inventory.quickbelt = s.quickbelt
	local k = 0
	do
		k = 0
		while k < #s.taken do
			storyRun.taken[s.taken[k + 1]] = true
			k = k + 1
		end
	end
	do
		k = 0
		while k < #s.segments do
			storyRun.story.segments[s.segments[k + 1]] = true
			k = k + 1
		end
	end
	if s.campaignRoute ~= nil then
		storyRun.route = s.campaignRoute
	end
	if s.joined ~= nil then
		storyRun.joined = s.joined
	end
	if s.c1Latch ~= nil then
		storyRun.c1Latch = s.c1Latch
	end
	if s.c2Latch ~= nil then
		storyRun.c2Latch = s.c2Latch
	end
	if s.props ~= nil then
		do
			k = 0
			while k < #s.props do
				local parts = __TS__StringSplit(s.props[k + 1], ":")
				local pid = parts[1]
				if pid ~= nil and pid ~= "" then
					local ____storyRun_props_42 = storyRun.props
					local ____temp_38
					if parts[2] == nil then
						____temp_38 = true
					else
						____temp_38 = parts[2] == "1"
					end
					local ____temp_40 = parts[3] == nil and 0 or (tonumber(parts[3]) or 0)
					local ____temp_41 = parts[4] == "1"
					local ____temp_39
					if parts[5] == "1" then
						____temp_39 = true
					else
						____temp_39 = nil
					end
					____storyRun_props_42[pid] = {broken = ____temp_38, hp = ____temp_40, wedge = ____temp_41, revealed = ____temp_39}
				end
				k = k + 1
			end
		end
	end
	local stTalents = createStoryTalents(s.seed)
	if s.talentSeed ~= nil and s.talentSeed > 0 then
		stTalents.randomState = s.talentSeed
	end
	if s.escortAttempt ~= nil and s.escortAttempt >= 1 then
		stTalents.attempt = s.escortAttempt
	end
	if s.escortVariant ~= nil and s.escortVariant >= 0 then
		stTalents.variant = s.escortVariant
	end
	stTalents.deferred = s.talentDeferred == true
	stTalents.room = s.talentRoom or ""
	if s.talentRanks ~= nil and #s.talentRanks > 0 then
		do
			k = 0
			while k < #s.talentRanks do
				local parts = __TS__StringSplit(s.talentRanks[k + 1], ":")
				local ____temp_43
				if parts[1] ~= nil then
					____temp_43 = normalizeLegacyTalent(parts[1])
				else
					____temp_43 = nil
				end
				local norm = ____temp_43
				local rk = parts[2] ~= nil and (tonumber(parts[2]) or 0) or 0
				if norm ~= nil and rk > 0 then
					stTalents.ranks[norm] = (stTalents.ranks[norm] or 0) + math.floor(rk)
				end
				k = k + 1
			end
		end
	else
		stTalents.ranks.vitality = s.talentVitality or 0
		stTalents.ranks.focus = s.talentReload or 0
		stTalents.ranks.guard = s.talentGuard or 0
		stTalents.ranks.salvage = s.talentCraft or 0
	end
	if s.talentOffers ~= nil then
		do
			k = 0
			while k < #s.talentOffers do
				local norm = normalizeLegacyTalent(s.talentOffers[k + 1])
				if norm ~= nil then
					local ____stTalents_offers_44 = stTalents.offers
					____stTalents_offers_44[#____stTalents_offers_44 + 1] = norm
				end
				k = k + 1
			end
		end
	end
	storyRun.story.talents = stTalents
	current = idx
	clock:reset()
	if fe ~= nil then
		fe.screen = "play"
	end
	play = nil
	ensurePlay(s.checkpoint > 0 and ({checkpoint = s.checkpoint}) or nil)
	local cur = play
	if cur ~= nil then
		if s.cartAxle > 0 and cur.room.cart.bodyW > 0 then
			cur.cartAxle = s.cartAxle
			cur.cartDocked = s.cartDocked
		end
		if (cur.room.key == "prologue" or cur.room.key == "city_night") and (s.phase == "" or s.phase == "prologue-wake" or s.phase == "prologue-shadow" or s.phase == "prologue-escape" or s.phase == "prologue-hide") then
			cur.phase = "prologue-wake"
		end
		if cur.room.key == "gate" or cur.room.key == "city_night" and (string.find(s.phase, "gate-", nil, true) or 0) - 1 == 0 then
			cur:restoreGateSession(s)
		end
		if cur.room.key == "north_road" and s.playerX ~= nil then
			if s.playerX >= 760 then
				cur.northCarryDone = true
			end
			if s.playerX >= 2460 then
				cur.northBenchRestDone = true
			end
		end
		if cur.room.key == "village" then
			if s.hasBottle == true then
				cur.hasBottle = true
			end
			if s.villagePassed == true then
				cur.passed = true
			end
		end
		if (string.find(cur.room.key, "escort", nil, true) or 0) - 1 == 0 and s.route == "soldier" and not cur.craftBench.active and not cur.carryOn then
			cur.carryOn = true
			storyRun.story.carry = true
		end
		local scriptedLocked = isScriptedPhaseLocked(cur.room.key, cur.phase)
		if not scriptedLocked and s.playerX ~= nil and s.playerX >= 0 then
			cur:placeActorSafely(cur.player, s.playerX, s.playerY or 0, s.playerDepth or cur.player.depth)
		end
		if not scriptedLocked and s.partnerX ~= nil and s.partnerX >= 0 and cur.partner.alive and not cur.carryOn and not ((cur.room.key == "gate" or cur.room.key == "city_night") and (cur.phase == "gate-hold" or cur.phase == "gate-idle")) then
			cur:placeActorSafely(cur.partner, s.partnerX, s.partnerY or 0, s.partnerDepth or cur.partner.depth)
		end
		if s.bracedShieldHp ~= nil and s.bracedShieldHp > 0 then
			cur:restoreBracedShield(s.bracedShieldHp)
		end
		cur:protectResumeNpcOverlap()
		cur.cam.x = cur.player.x
		cur.cam.y = cur.player.y + 46
		if fe ~= nil then
			fe.cam:snap(cur, stageVp.stageW, stageVp.stageH)
		end
	end
	return play
end
function flushProfile()
	local cur = play
	if cur ~= nil and cur.archiveDirty then
		cur.archiveDirty = false
		markProfilePending(profile)
	end
	local ok = flushSaveProfile()
	profileRetryAt = ok and 0 or appClock + AUTOSAVE_INTERVAL_AFTER_WRITE
	if not ok and cur ~= nil then
		cur.archiveDirty = true
	end
	if fe ~= nil then
		fe.menus:setArchiveState(profile)
	end
	return ok
end
function flushProfileOnFrame()
	if profilePending() and appClock < profileRetryAt then
		return false
	end
	return flushProfile()
end
function clearFinishedAutosave(p)
	if p.run.source ~= "official" or not p.run.finished or finishedAutosaveRetryAt == nil or appClock < finishedAutosaveRetryAt then
		return
	end
	if hasSessionSave() then
		if not clearSession() then
			finishedAutosaveRetryAt = appClock + AUTOSAVE_INTERVAL_AFTER_WRITE
			return
		end
		if fe ~= nil then
			fe.menus:refreshSaveSlots()
		end
	end
	finishedAutosaveRetryAt = nil
end
function officialStartIndex()
	local mp = profile.museumPhase
	local inMuseum = mp == "well_reflect" or mp == "hall_walk" or mp == "lamp_turn" or mp == "return_cabinet"
	if inMuseum then
		return math.max(
			0,
			roomIndexByKey("museum")
		)
	end
	local cn = roomIndexByKey("city_night")
	return cn >= 0 and cn or 0
end
function ____exports.applyChapterPreviewRoute(targetRun, roomKey, routeOverride, gatePreset)
	if roomKey == "gate" or roomKey == "city_night" then
		if gatePreset == "injured" then
			targetRun.story.hp = math.max(1, targetRun.story.maxHp - 1)
		end
		return
	end
	if roomKey == "s2-drygoods" or roomKey == "s3-archway" then
		targetRun.joined = true
		return
	end
	if roomKey == "outside" or roomKey == "village" or roomKey == "forest" or roomKey == "tower" and routeOverride ~= "soldier" then
		targetRun.story.route = "child"
		targetRun.story.settled = true
		targetRun.story.countTick = 1440
	elseif roomKey == "gatepath" or roomKey == "north_road" or (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 or roomKey == "tower" and routeOverride == "soldier" then
		targetRun.story.route = "soldier"
		targetRun.story.settled = true
		targetRun.joined = true
		targetRun.story.handDone = true
		targetRun.story.tied = true
		local ____targetRun_story_87 = targetRun.story
		targetRun.story.maxHpAtGate = 3
		____targetRun_story_87.hpAtGate = 3
		if (string.find(roomKey, "escort", nil, true) or 0) - 1 == 0 then
			targetRun.story.carry = true
		end
		if roomKey == "escort4" or roomKey == "escort5" then
			targetRun.inventory.wood = 2
			targetRun.inventory.bell = 1
		end
		if roomKey == "escort3" or roomKey == "north_road" then
			targetRun.inventory.wood = math.max(targetRun.inventory.wood, 2)
			targetRun.inventory.scrap = math.max(targetRun.inventory.scrap, 2)
			targetRun.inventory.bell = math.max(targetRun.inventory.bell, 1)
			targetRun.inventory.wedge = math.max(targetRun.inventory.wedge, 1)
		end
	end
end
function enterPlayRoom(idx, source, fresh, seedOverride, chapterRoute, gatePreset, zoneIdx)
	if source == nil then
		source = "debug"
	end
	if fresh == nil then
		fresh = false
	end
	current = idx
	clock:reset()
	if fe ~= nil then
		fe.screen = "play"
	end
	play = nil
	if fresh or source == "chapter" or storyRun == nil then
		storyRun = createRun(
			seedOverride or (source == "debug" and 20261124 or randomRunSeed()),
			source,
			profile
		)
		if fresh or source == "official" then
			autosaveRetryAt = 0
			autosaveCooldown = 0
			runPlaySeconds = 0
			autosaveTimer = 0
			lastAutosaveSig = ""
		end
		if source == "chapter" then
			local targetKey = ROOMS[current + 1] ~= nil and ROOMS[current + 1].key or ""
			____exports.applyChapterPreviewRoute(storyRun, targetKey, chapterRoute, gatePreset)
		end
	else
		storyRun.source = source
	end
	ensurePlay()
	local firstPlay = play
	if firstPlay ~= nil then
		local key = ROOMS[current + 1].key
		if key == "city_night" and zoneIdx ~= nil and zoneIdx > 0 then
			firstPlay:applyCityNightZone(zoneIdx)
			if fe ~= nil then
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH)
			end
		elseif key == "north_road" and zoneIdx ~= nil then
			firstPlay:applyNorthRoadZone(zoneIdx)
			if fe ~= nil then
				fe.cam:snap(firstPlay, stageVp.stageW, stageVp.stageH)
			end
		elseif (key == "prologue" or key == "city_night") and (fresh and source == "official" or source == "chapter") then
			firstPlay.phase = "prologue-wake"
		end
	end
	flushProfile()
end
function startTutorialStage()
	clock:reset()
	if fe ~= nil then
		fe.screen = "play"
	end
	local tutRun = createRun(
		20261204,
		"tutorial",
		createArchive()
	)
	play = __TS__New(Play, TUTORIAL_ROOM, nil, tutRun)
	local reg = _G.package.loaded
	reg["watch.play"] = play
	reg["watch.room"] = TUTORIAL_ROOM.key
	if fe ~= nil then
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH)
	end
	return play
end
function applySize()
	if root == nil then
		return
	end
	root.size = Size(viewW, viewH)
	root.position = Vec2(-viewW / 2, -viewH / 2)
	stageVp = computeStageViewport(viewW, viewH, input and input.settings.aspectMode)
	lastSafeSig = safeSigOf(stageVp.safe)
	if input ~= nil then
		input:setStageViewport(stageVp)
	end
	if fe ~= nil then
		fe:setStagePlacement(stageVp)
	end
end
function syncFrameAdapters(frameDt)
	if input == nil then
		return
	end
	local target = input.target
	if not target.supportsTouch and not target.supportsGamepad then
		return
	end
	local p = play
	local isPlayMode = fe ~= nil and fe.screen == "play" and p ~= nil
	local storyTalentBoxes = target.supportsTouch and isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.craftBench.active and not p.reloadOpen and fe:getStoryTalentBoxes(
		p,
		stageVp.stageW,
		stageVp.stageH,
		input:isTouchMode()
	) or ({})
	local isFs = false
	if target:canToggleFullscreen() then
		do
			local function ____catch()
				isFs = false
			end
			local ____try = pcall(function()
				isFs = App.fullScreen
			end)
			if not ____try then
				____catch()
			end
		end
	end
	local settingsOpen = fe ~= nil and (fe.screen == "settings" or isPlayMode and p ~= nil and p.paused and fe.menus:isShowingPauseSettings())
	local touchOverlayVisible = input:shouldShowTouchControls() and not stageVp.isPortrait
	local hudPauseBox = isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.escortFailed and not p.craftBench.active and not p.reloadOpen and not p.talentModalActive and not fe.roguelikeUi:isLedgerOpen() and fe:getHudPauseRect(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil
	local tutorialQuick = isPlayMode and fe ~= nil and p ~= nil and p.room.key == "tutorial" and p.tutorialGuide ~= nil and p.tutorialGuide.completed ~= true and not p.paused and fe:getTutorialQuickBoxes(stageVp.stageW, stageVp.stageH, touchOverlayVisible) or nil
	local ____temp_94
	if isPlayMode and fe ~= nil and p ~= nil and not p.paused and not p.reloadOpen and not p.craftBench.active and not p.talentModalActive and not p.escortFailed then
		____temp_94 = fe:getJitTipCloseRect(stageVp.stageW, stageVp.stageH)
	else
		____temp_94 = nil
	end
	local jitTipClose = ____temp_94
	local ____input_126 = input
	local ____input_syncFrame_127 = input.syncFrame
	local ____stageVp_118 = stageVp
	local ____temp_119 = fe ~= nil and fe.screen or "title"
	local ____storyRun_120 = storyRun
	local ____isPlayMode_97
	if isPlayMode then
		____isPlayMode_97 = fe and fe.cam
	else
		____isPlayMode_97 = nil
	end
	local ____input_121 = input
	local ____temp_98
	if fe ~= nil then
		____temp_98 = fe.contract:isAssistHintsEnabled()
	else
		____temp_98 = true
	end
	local ____temp_99
	if fe ~= nil then
		____temp_99 = fe.audio:isAllMuted()
	else
		____temp_99 = false
	end
	local ____isFs_122 = isFs
	local ____storyTalentBoxes_123 = storyTalentBoxes
	local ____temp_100
	if p and fe then
		____temp_100 = fe:getEscortDeathBoxes(p, stageVp.stageW, stageVp.stageH)
	else
		____temp_100 = nil
	end
	local ____temp_124 = fe and fe.roguelikeUi:getLedgerButtonRect()
	local ____temp_125 = fe and fe.roguelikeUi:getExpandToggleRect()
	local ____p_reloadOpen_109
	if p and p.reloadOpen then
		____p_reloadOpen_109 = fe and fe:getReloadWheelLayout()
	else
		____p_reloadOpen_109 = nil
	end
	local ____p_craftBench_active_114
	if p and p.craftBench.active then
		____p_craftBench_active_114 = fe and fe:getCraftBenchSelectedIndex()
	else
		____p_craftBench_active_114 = nil
	end
	local ____temp_117 = fe and fe.roguelikeUi:isLedgerOpen()
	if ____temp_117 == nil then
		____temp_117 = false
	end
	____input_syncFrame_127(____input_126, {
		viewport = ____stageVp_118,
		mode = 1,
		screen = ____temp_119,
		play = p,
		run = ____storyRun_120,
		cam = ____isPlayMode_97,
		input = ____input_121,
		assistHintsEnabled = ____temp_98,
		isMuted = ____temp_99,
		isFullscreen = ____isFs_122,
		storyTalentBoxes = ____storyTalentBoxes_123,
		escortDeathBoxes = ____temp_100,
		ledgerBox = ____temp_124,
		talentToggleBox = ____temp_125,
		reloadWheelLayout = ____p_reloadOpen_109,
		craftSelectedIdx = ____p_craftBench_active_114,
		ledgerOpen = ____temp_117,
		settingsOpen = settingsOpen,
		hudPauseBox = hudPauseBox,
		tutorialQuick = tutorialQuick,
		jitTipClose = jitTipClose,
		dt = frameDt
	})
end
function renderTouchOverlay()
	if input ~= nil then
		input:renderOverlay()
	end
end
function tick(frameDt)
	appClock = appClock + math.min(
		0.05,
		math.max(0, frameDt)
	)
	local w = testViewportOverride ~= nil and testViewportOverride.w or View.size.width
	local h = testViewportOverride ~= nil and testViewportOverride.h or View.size.height
	if w ~= viewW or h ~= viewH then
		viewW = w
		viewH = h
		applySize()
	elseif isMobilePlatform() then
		safeProbeTimer = safeProbeTimer + math.min(
			0.1,
			math.max(0, frameDt)
		)
		if appClock <= 3 or safeProbeTimer >= 0.5 then
			safeProbeTimer = 0
			refreshViewportIfSafeChanged()
		end
	end
	if input == nil then
		return
	end
	local prevInputMode = input.inputMode
	syncFrameAdapters(frameDt)
	input:update(frameDt)
	if input.inputMode ~= prevInputMode then
		syncFrameAdapters(0)
	end
	if input.userInteracted then
		onFirstUserGesture()
	end
	if pendingWinSizeSaveTimer > 0 then
		pendingWinSizeSaveTimer = pendingWinSizeSaveTimer - frameDt
		if pendingWinSizeSaveTimer <= 0 and isDesktopNative() then
			do
				pcall(function()
					if not App.fullScreen then
						local ws = App.winSize
						if ws.width >= 640 and ws.height >= 360 then
							input.settings.winWidth = math.floor(ws.width + 0.5)
							input.settings.winHeight = math.floor(ws.height + 0.5)
							saveControlSettings(input.settings)
						end
					end
				end)
			end
		end
	end
	if input.muteTogglePressed and fe ~= nil then
		input.muteTogglePressed = false
		local muted = fe.audio:toggleAllMuted()
		input.settings.muted = muted
		saveControlSettings(input.settings)
	end
	if input.fullscreenTogglePressed then
		input.fullscreenTogglePressed = false
		toggleFullscreen()
	end
	syncPowerMode()
	if not startupNoticeShown and fe ~= nil and fe.screen == "title" then
		startupNoticeShown = true
		local rel = getReleaseConfig()
		if rel ~= nil and rel.saveFallbackReason == "readonly" then
			fe:showToast("游戏目录不可写，存档已自动回退至用户目录", 4.5)
		elseif rel ~= nil and rel.migratedFrom ~= nil and rel.migratedFrom ~= "" then
			fe:showToast("已自动迁移旧存档至 saves 目录", 3.5)
		elseif profileStatus == "corrupt" or profileStatus == "unsupported" then
			fe:showToast(profileStatus == "unsupported" and "主档案版本不兼容" or "主档案损坏", 4.5)
		end
	end
	if input.artifactTogglePressed then
		input.artifactTogglePressed = false
		if (fe and fe.screen) == "play" and play ~= nil and not play.paused and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then
			play:toggleArtifactWeapon()
		end
	end
	if input.bottleCanceled and play ~= nil then
		input.bottleCanceled = false
		play:cancelBottleAim(input)
	end
	if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.craftBench.active and not play.reloadOpen and not play.escortFailed and #play:getStoryTalentOffers() > 0 and input.pickRoom >= 1 and input.pickRoom <= 3 then
		if fe:canPickStoryTalent(play) then
			play:chooseTalent(input.pickRoom - 1)
		end
	end
	input.pickRoom = 0
	tickFrontend(frameDt)
	renderTouchOverlay()
end
function registerPlay()
	local reg = _G.package.loaded
	reg["watch.play"] = play
	reg["watch.room"] = ROOMS[current + 1].key
end
function ensurePlay(resume)
	if storyRun == nil then
		storyRun = createRun(20261124, "debug", profile)
	end
	finishedAutosaveRetryAt = 0
	play = __TS__New(Play, ROOMS[current + 1], resume, storyRun)
	registerPlay()
	clock:reset()
	if fe ~= nil then
		fe:bindPlay(play, stageVp.stageW, stageVp.stageH)
	end
end
function applyRoomTransition(p)
	if p.wantRoom == "" then
		return false
	end
	local key = p.wantRoom
	p.wantRoom = ""
	local idx = roomIndexByKey(key)
	if idx < 0 then
		return false
	end
	local profileSaved = flushProfile()
	if p.restartStory and (storyRun and storyRun.source) == "official" and not clearSessionForRestart(profileSaved) then
		p.restartStory = false
		if fe ~= nil then
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared)
			fe.screen = "epilogue"
		end
		if input ~= nil then
			input:clearTransient(true)
		end
		return true
	end
	local leaving = p:drainEvents()
	if p.restartStory then
		local nextSource = storyRun and storyRun.source or "debug"
		local nextSeed = nextSource == "official" and randomRunSeed() or 20261124
		storyRun = createRun(nextSeed, nextSource, profile)
	elseif key == "gate" and (p.room.key == "c2-granary" or p.room.key == "checkpoint") and storyRun ~= nil then
		storyRun.story.hp = storyRun.story.maxHp
	end
	current = idx
	trimUnusedCache()
	ensurePlay()
	local fresh = play
	if fresh ~= nil then
		if p.restartStory and (ROOMS[current + 1].key == "prologue" or ROOMS[current + 1].key == "city_night") and (storyRun and storyRun.source) == "official" then
			fresh.phase = "prologue-wake"
		end
		fresh:adoptEvents(leaving)
	end
	if not p.restartStory then
		saveCurrentSession()
	end
	clock:reset()
	return true
end
function tickFrontend(frameDt)
	if fe == nil or input == nil then
		return
	end
	if fe.screen ~= "play" then
		local retryCleanup = (finishedAutosaveRetryAt or 0) > 0
		local ____profilePending_result_140
		if profilePending() then
			____profilePending_result_140 = flushProfileOnFrame()
		else
			____profilePending_result_140 = retryCleanup
		end
		local resumeCleanup = ____profilePending_result_140
		if resumeCleanup and play ~= nil then
			clearFinishedAutosave(play)
		end
		local act = fe:renderMenu(frameDt, input, stageVp.stageW, stageVp.stageH)
		input:consumeEdges()
		if act.type == "splashDone" then
			fe.menus:resetInput()
			fe.screen = "title"
		elseif act.type == "continue" then
			if continueOfficialStory() == nil then
				fe:showToast("读取存档失败", 2.2)
			end
		elseif act.type == "start" or act.type == "replayStory" then
			if clearSessionForRestart() then
				enterPlayRoom(
					officialStartIndex(),
					"official",
					true
				)
			end
		elseif act.type == "startTutorial" then
			startTutorialStage()
		elseif act.type == "jump" and act.roomIndex ~= nil then
			if play and play.sessionDirty and not act.discardUnsaved and canSaveSession() and not saveCurrentSession() then
				fe.menus:confirmUnsavedExit(act)
			else
				enterPlayRoom(
					act.roomIndex,
					"chapter",
					false,
					nil,
					act.route,
					act.gatePreset,
					act.zoneIdx
				)
			end
		elseif act.type == "openChapters" then
			fe.menus:setArchiveState(profile)
			fe.menus:refreshSaveSlots()
			fe.menus:openChapters()
			fe.screen = "chapters"
		elseif act.type == "openControls" then
			fe.menus:resetInput()
			fe.screen = "controls"
		elseif act.type == "openSaves" then
			fe.menus:openSaves(false)
			fe.screen = "saves"
		elseif act.type == "openSettings" then
			fe.menus:openSettings()
			fe.screen = "settings"
		elseif act.type == "loadSlot" and act.slot ~= nil then
			if loadOfficialSlot(act.slot) ~= nil then
				fe:showToast(
					"已读取" .. slotDisplayName(act.slot),
					2
				)
			else
				fe:showToast("读取存档失败", 2.2)
			end
		elseif act.type == "deleteSlot" and act.slot ~= nil then
			deleteSaveSlotById(act.slot)
		elseif act.type == "openHistory" then
			fe.menus:openHistory(true)
			fe.screen = "history"
		elseif act.type == "backEpilogue" then
			fe.menus:resetInput()
			fe.screen = "epilogue"
		elseif act.type == "backTitle" then
			fe.menus:resetInput()
			fe.screen = "title"
		elseif act.type == "backPause" then
			fe.menus:resetInput()
			fe.screen = "play"
		elseif act.type == "quit" then
			quitGame()
		end
		return
	end
	if play == nil then
		ensurePlay()
	end
	if play == nil then
		return
	end
	local p = play
	p.aimX = input.mx
	p.aimY = input.my
	local zoneTap = input.touchZoneTap
	if zoneTap ~= "ledger:toggle" and zoneTap ~= "talent:toggle" then
		input.touchZoneTap = ""
	end
	if not p.paused and zoneTap ~= "" then
		if zoneTap == "tactical:use" then
			p:useTacticalItem()
			input.fire.pressed = false
		elseif zoneTap == "reload:reset" and p.reloadOpen then
			fe.contract:submitIntent(p, {kind = "reloadTapNode", node = 0})
		elseif zoneTap == "reload:cancel" and p.reloadOpen then
			fe.contract:submitIntent(p, {kind = "reloadCancel"})
		elseif zoneTap == "reload:ammo" and p.reloadOpen then
			fe.contract:submitIntent(p, {kind = "reloadUseAmmo"})
		elseif zoneTap == "ledger:close" and fe.roguelikeUi:isLedgerOpen() then
			fe.roguelikeUi:closeLedger()
			fe.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.wav", 0.54, 0.08)
		elseif zoneTap == "craft:close" and p.craftBench.active then
			fe.contract:submitIntent(p, {kind = "craftClose"})
		elseif zoneTap == "craft:confirm" and p.craftBench.active then
			fe:confirmCraftBenchFromTouch(p)
		elseif (string.find(zoneTap, "craft:card:", nil, true) or 0) - 1 == 0 and p.craftBench.active then
			local cIdx = __TS__ParseInt(
				string.sub(zoneTap, 12),
				10
			)
			if cIdx >= 0 then
				fe:selectCraftBenchCardFromTouch(p, cIdx)
			end
		elseif zoneTap == "tutorial:reset" and p.room.key == "tutorial" then
			local ____opt_143 = p.tutorialDirector
			if ____opt_143 ~= nil then
				____opt_143:resetStep(p)
			end
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH)
			input.fire.pressed = false
		elseif zoneTap == "tutorial:skip" and p.room.key == "tutorial" then
			local ____opt_145 = p.tutorialDirector
			if ____opt_145 ~= nil then
				____opt_145:skipStep(p)
			end
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH)
			input.fire.pressed = false
		elseif zoneTap == "jit:dismiss" then
			local jitKind = fe.jitTip.activeKind
			if jitKind == "reload" and not input.settings.reloadTipSeen then
				input.settings.reloadTipSeen = true
				saveControlSettings(input.settings)
			elseif jitKind == "craft" and not input.settings.craftTipSeen then
				input.settings.craftTipSeen = true
				saveControlSettings(input.settings)
			end
			fe.jitTip:dismiss()
			input.fire.pressed = false
		end
	end
	if not p.paused and p.escortFailed then
		local deathAction = ""
		if zoneTap == "escort:retry" and p.escortFailedTicks >= 12 then
			deathAction = "retry"
		elseif zoneTap == "escort:title" then
			deathAction = "title"
		else
			if input.navLeft or input.navPrevTab then
				fe.roguelikeUi.deathSelected = 0
			elseif input.navRight or input.navNextTab then
				fe.roguelikeUi.deathSelected = 1
			end
			if input.pause.pressed or input.navBack then
				deathAction = "title"
			elseif p.escortFailedTicks >= 24 and (input.retry.pressed or input.retryTapPressed) then
				deathAction = "retry"
			elseif p.escortFailedTicks >= 24 and input.navConfirm then
				deathAction = fe.roguelikeUi.deathSelected == 0 and "retry" or "title"
			elseif p.escortFailedTicks >= 12 and (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) then
				deathAction = fe:tryPickEscortDeathAtPointer(p, input, stageVp.stageW, stageVp.stageH)
			end
		end
		if deathAction == "retry" then
			input:consumeEdges()
			p:confirmEscortRestart()
			applyRoomTransition(p)
			return
		end
		if deathAction == "title" then
			input:consumeEdges()
			fe.audio:stopRoomTransient()
			fe.menus:resetInput()
			fe.screen = "title"
			input:clearTransient(true)
			return
		end
		input.pause.pressed = false
		input.retry.pressed = false
		input.fire.pressed = false
	end
	if not p.paused and fe.roguelikeUi:isLedgerOpen() then
		clock:reset()
		fe:renderPlay(
			frameDt,
			p,
			input,
			stageVp.stageW,
			stageVp.stageH
		)
		input:consumeEdges()
		return
	end
	local offers = p:getStoryTalentOffers()
	if fe:canPickStoryTalent(p) and #offers > 0 then
		if fe.hud.talentSelected >= #offers then
			fe.hud.talentSelected = 0
		end
		if (string.find(zoneTap, "talent:", nil, true) or 0) - 1 == 0 then
			local idx = __TS__ParseInt(
				string.sub(zoneTap, 8),
				10
			)
			if idx >= 0 and idx < #offers and p:chooseTalent(idx) then
				fe.hud.talentSelected = idx
				input.fire.pressed = false
			end
		else
			local navDelta = p.talentModalActive and ((input.navRight or input.navNextTab) and 1 or 0) - ((input.navLeft or input.navPrevTab) and 1 or 0) or 0
			local totalDelta = navDelta ~= 0 and navDelta or input.talentDelta
			if totalDelta ~= 0 then
				fe.hud.talentSelected = (fe.hud.talentSelected + totalDelta + #offers) % #offers
				input.talentDelta = 0
			end
			if input.talentConfirm or p.talentModalActive and input.navConfirm then
				p:chooseTalent(fe.hud.talentSelected)
				input.talentConfirm = false
				input.fire.pressed = false
			elseif (input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed) and fe:tryPickTalentAtPointer(p, input, stageVp.stageW, stageVp.stageH) then
				input.fire.pressed = false
			end
		end
	end
	if not p.paused and p.room.key == "tower" and p.phase == "tower-end" then
		if input.navConfirm then
			input.interact.pressed = true
		end
		local towerMouseContinue = input.inputMode ~= "gamepad" and (input.uiPressed or input.fire.pressed)
		if p:towerEndReady() and (input.interact.pressed or input.retry.pressed or input.retryTapPressed or towerMouseContinue) then
			local profileSaved = flushProfile()
			if profileSaved then
				clearFinishedAutosave(p)
			end
			fe.audio:stopRoomTransient()
			fe.menus:openEpilogue(p.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared)
			fe.screen = "epilogue"
			input:clearTransient(true)
			input:consumeEdges()
			return
		end
	end
	if not p.paused and p.craftBench.active and input.pause.pressed then
		p:closeCraftBench()
		input:consumeEdges()
		return
	end
	if not p.paused and not p.escortFailed and fe:tryClickHudPause(p, input, stageVp.stageW, stageVp.stageH) then
		input.pause.pressed = true
		input.fire.pressed = false
		input.fire.held = false
		input.uiPressed = false
	end
	if not p.paused and not p.escortFailed and input.pause.pressed then
		p.paused = true
		p:cancelBottleAim(input)
		saveCurrentSession()
		fe.menus:openPause()
		fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08)
		input:clearTransient(true)
		input:consumeEdges()
	end
	if p.paused then
		clock:reset()
		local pauseAct = fe:renderPlay(
			frameDt,
			p,
			input,
			stageVp.stageW,
			stageVp.stageH
		)
		input:consumeEdges()
		if pauseAct.type == "resume" then
			p.paused = false
		elseif pauseAct.type == "tutorialResetStep" then
			p.paused = false
			local ____opt_147 = p.tutorialDirector
			if ____opt_147 ~= nil then
				____opt_147:resetStep(p)
			end
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH)
		elseif pauseAct.type == "tutorialSkipStep" then
			p.paused = false
			local ____opt_149 = p.tutorialDirector
			if ____opt_149 ~= nil then
				____opt_149:skipStep(p)
			end
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH)
		elseif pauseAct.type == "retry" then
			if p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() then
				p:restartEscortRun()
				applyRoomTransition(p)
			else
				resetGateHpBeforeRetry(p)
				ensurePlay({checkpoint = p.checkpoint})
			end
		elseif pauseAct.type == "openChapters" then
			fe.audio:stopRoomTransient()
			fe.audio:setPaused(false)
			fe.menus:setArchiveState(profile)
			fe.menus:refreshSaveSlots()
			local activeZone = p.room.key == "city_night" and p.cityZone or (p.room.key == "north_road" and (p.player.x - p.ox < 1900 and 0 or (p.player.x - p.ox < 3600 and 1 or 2)) or nil)
			fe.menus:openChapters(current, p.storyRoute, activeZone)
			fe.screen = "chapters"
		elseif pauseAct.type == "toggleFullscreen" then
			toggleFullscreen()
		elseif pauseAct.type == "saveSlot" and pauseAct.slot ~= nil then
			saveToManualSlot(pauseAct.slot)
		elseif pauseAct.type == "loadSlot" and pauseAct.slot ~= nil then
			if loadOfficialSlot(pauseAct.slot) ~= nil then
				fe:showToast(
					"已读取" .. slotDisplayName(pauseAct.slot),
					2
				)
			else
				fe:showToast("读取存档失败", 2.2)
			end
		elseif pauseAct.type == "deleteSlot" and pauseAct.slot ~= nil then
			deleteSaveSlotById(pauseAct.slot)
		elseif pauseAct.type == "quit" or pauseAct.type == "toTitle" then
			if not pauseAct.discardUnsaved and canSaveSession() and not saveCurrentSession() then
				fe.menus:confirmUnsavedExit(pauseAct)
			elseif pauseAct.type == "quit" then
				quitGame(false)
			else
				fe.menus:refreshSaveSlots()
				fe.audio:stopRoomTransient()
				trimUnusedCache()
				fe.menus:resetInput()
				fe.screen = "title"
			end
		end
		return
	end
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait"
	local inCutscene = isCutsceneBlockingPlay(p) or (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" or (p.room.key == "gate" or p.room.key == "city_night") and p.phase == "gate-wait"
	if input.retry.pressed and not inTowerEnding and not inCutscene and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() then
		input:consumeEdges()
		if p.room.key == "tutorial" then
			local ____opt_151 = p.tutorialDirector
			if ____opt_151 ~= nil then
				____opt_151:resetStep(p)
			end
			fe.cam:snap(p, stageVp.stageW, stageVp.stageH)
		elseif p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() and p.room.key ~= "north_road" then
			p:restartEscortRun()
			applyRoomTransition(p)
		else
			resetGateHpBeforeRetry(p)
			ensurePlay({checkpoint = p.checkpoint})
		end
		return
	end
	local worldPromptClick = fe:tryClickWorldPrompt(p, input, stageVp.stageW, stageVp.stageH)
	if worldPromptClick == "tap" then
		input.interact.pressed = true
		input.interact.held = true
		input.frameInteractPressed = true
		input.fire.pressed = false
		input.fire.held = false
	elseif worldPromptClick == "hold" then
		if input.uiPressed or input.fire.pressed then
			input.interact.pressed = true
			input.frameInteractPressed = true
		end
		input.interact.held = true
		input.fire.pressed = false
		input.fire.held = false
	end
	local ____temp_155 = p.room.key == "tutorial"
	if ____temp_155 then
		local ____opt_153 = p.tutorialGuide
		____temp_155 = (____opt_153 and ____opt_153.completed) == true
	end
	local tutorialDoneModal = ____temp_155
	local steps = tutorialDoneModal and 0 or clock:advance(frameDt)
	local i = 0
	do
		i = 0
		while i < steps do
			input:beginStep(i == 0)
			p:update(STEP, input)
			input:endStep()
			if p.wantRoom ~= "" then
				break
			end
			i = i + 1
		end
	end
	if applyRoomTransition(p) then
		return
	end
	local profileSaved = flushProfileOnFrame()
	if p.run.source == "official" and not p.paused and not p.run.finished then
		runPlaySeconds = runPlaySeconds + math.min(
			0.1,
			math.max(0, frameDt)
		)
		autosaveTimer = autosaveTimer + math.min(
			0.1,
			math.max(0, frameDt)
		)
		if autosaveCooldown > 0 then
			autosaveCooldown = math.max(0, autosaveCooldown - frameDt)
		end
	end
	if p.run.finished then
		if profileSaved then
			clearFinishedAutosave(p)
		end
	elseif p.sessionDirty then
		if appClock >= autosaveRetryAt then
			saveCurrentSession()
		end
	elseif canSaveSession() and autosaveCooldown <= 0 then
		local sig = sessionMilestoneSignature(p)
		if lastAutosaveSig == "" then
			lastAutosaveSig = sig
		elseif sig ~= lastAutosaveSig or autosaveTimer >= 20 then
			saveCurrentSession()
		end
	end
	local playAct = fe:renderPlay(
		frameDt,
		p,
		input,
		stageVp.stageW,
		stageVp.stageH
	)
	if playAct.type == "tutorialResetStep" then
		local ____opt_156 = p.tutorialDirector
		if ____opt_156 ~= nil then
			____opt_156:resetStep(p)
		end
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH)
	elseif playAct.type == "tutorialSkipStep" then
		local ____opt_158 = p.tutorialDirector
		if ____opt_158 ~= nil then
			____opt_158:skipStep(p)
		end
		fe.cam:snap(p, stageVp.stageW, stageVp.stageH)
	elseif playAct.type == "start" then
		input:clearTransient(true)
		if clearSessionForRestart() then
			enterPlayRoom(
				officialStartIndex(),
				"official",
				true
			)
		end
	elseif playAct.type == "toTitle" then
		fe.menus:refreshSaveSlots()
		fe.audio:stopRoomTransient()
		trimUnusedCache()
		fe.menus:resetInput()
		fe.screen = "title"
		input:clearTransient(true)
	end
end
profile = emptySave()
profileStatus = "missing"
local profileDetail = ""
current = 0
viewW = 0
viewH = 0
clock = __TS__New(StepClock)
stageVp = computeStageViewport(1280, 720)
audioUnlocked = false
appClock = 0
local lastBackPressClock = -10
runPlaySeconds = 0
autosaveTimer = 0
AUTOSAVE_INTERVAL_AFTER_WRITE = 2.5
autosaveCooldown = 0
autosaveRetryAt = 0
profileRetryAt = 0
finishedAutosaveRetryAt = 0
lastAutosaveSig = ""
windowFocused = true
pendingWinSizeSaveTimer = -1
startupNoticeShown = false
lastSafeSig = ""
safeProbeTimer = 0
local WINDOW_CLOSE_FORCE_COUNT = 4
local function isReleaseBuild()
	return isReleaseMode()
end
local function handleBackButton()
	if fe == nil then
		return
	end
	if fe.screen == "splash" then
		fe.menus:resetSplash()
		fe.screen = "title"
		fe.menus:resetInput()
		return
	end
	if fe.screen == "chapters" or fe.screen == "controls" or fe.screen == "saves" or fe.screen == "settings" or fe.screen == "epilogue" or fe.screen == "history" then
		fe.menus:triggerBack()
		return
	end
	if fe.screen == "title" then
		if not canQuitApp() then
			fe:showToast("按系统返回主界面或切换应用离开", 1.8)
			return
		end
		if appClock - lastBackPressClock <= 2 then
			quitGame()
		else
			lastBackPressClock = appClock
			fe:showToast("再按一次返回退出游戏", 2)
		end
		return
	end
	if fe.screen == "play" and play ~= nil then
		if play.escortFailed then
			fe.audio:stopRoomTransient()
			fe.menus:resetInput()
			fe.screen = "title"
			if input ~= nil then
				input:clearTransient(true)
			end
			return
		end
		if fe.roguelikeUi:isLedgerOpen() then
			fe.roguelikeUi:closeLedger()
			return
		end
		if play.paused then
			fe.menus:triggerBack()
			return
		end
		if play.craftBench.active then
			play:closeCraftBench()
			return
		end
		play.paused = true
		play:cancelBottleAim(input)
		saveCurrentSession()
		fe.menus:openPause()
		if input ~= nil then
			input:clearTransient(true)
		end
	end
end
--- Windows 窗口右上角「×」拦截状态机：
-- - 单次点击：局内自动存档并弹出 ESC 暂歇菜单；若已在暂歇/标题页则将光标聚焦至「退出游戏」；
-- - 2 秒内连续点击 4 次：立即安全落盘并强制退出（原生 C++ 渲染线程亦同步计数兜底，主循环卡死也可强退）。
local function handleWindowClose(nativeCount)
	local count = nativeCount ~= nil and nativeCount > 0 and math.floor(nativeCount) or 1
	if count >= WINDOW_CLOSE_FORCE_COUNT or fe == nil then
		quitGame()
		return
	end
	local remain = math.max(1, WINDOW_CLOSE_FORCE_COUNT - count)
	if fe.screen == "chapters" and fe.menus:isChoosingChapterFromPause() and (play and play.paused) then
		fe.screen = "play"
	end
	if fe.screen == "splash" then
		fe.menus:resetSplash()
		fe.screen = "title"
		fe.menus:focusQuit("title")
		fe:showToast(
			("已跳过片头 · 再连点关闭 " .. tostring(remain)) .. " 次可强制退出",
			2.6
		)
		return
	end
	if fe.screen == "play" and play ~= nil then
		if fe.roguelikeUi:isLedgerOpen() then
			fe.roguelikeUi:closeLedger()
		end
		if not play.paused then
			if play.craftBench.active then
				play:closeCraftBench()
			end
			play.paused = true
			play:cancelBottleAim(input)
			local saved = saveCurrentSession()
			fe.menus:openPause()
			fe.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08)
			if input ~= nil then
				input:clearTransient(true)
			end
			syncPowerMode()
			fe:showToast(
				(((saved and "已暂歇并自动存档" or "已暂歇") .. " · 如需强制退出请连点关闭（还差 ") .. tostring(remain)) .. " 次）",
				3
			)
			return
		end
		fe.menus:focusQuit("play")
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045)
		fe:showToast(
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出",
			2.6
		)
		return
	end
	if fe.screen == "title" then
		fe.menus:focusQuit("title")
		fe.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045)
		fe:showToast(
			("点击「退出游戏」安全退出 · 连点关闭还差 " .. tostring(remain)) .. " 次强制退出",
			2.6
		)
		return
	end
	fe.screen = "title"
	fe.menus:focusQuit("title")
	fe.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05)
	fe:showToast(
		("已返回标题 · 点击「退出游戏」或再连点关闭 " .. tostring(remain)) .. " 次强制退出",
		2.6
	)
end
function ____exports.start(parent, _initialMode, startScreen)
	if _initialMode == nil then
		_initialMode = 1
	end
	if startScreen == nil then
		startScreen = "title"
	end
	root = parent
	local loaded = loadSave()
	profile = loaded.state
	profileStatus = loaded.status
	profileDetail = loaded.detail
	fe = __TS__New(WatchFrontend, parent)
	fe.screen = startScreen
	if startScreen == "splash" then
		fe.menus:resetSplash()
	end
	fe.menus:setArchiveState(profile)
	fe.menus:refreshSaveSlots()
	fe:setVisible(true)
	input = __TS__New(Input)
	fe.audio:applyUserVolumes(input.settings)
	fe.contract:setAssistHintsEnabled(input.settings.assistHints)
	if input.settings.muted then
		fe.audio:setAllMuted(true)
	end
	fe.menus.onToggleFullscreen = function()
		toggleFullscreen()
	end
	fe.menus.onViewportSettingsChanged = function()
		applySize()
	end
	if isDesktopNative() and canToggleFullscreen() and testViewportOverride == nil then
		do
			pcall(function()
				if input.settings.fullscreen then
					if not App.fullScreen then
						App.fullScreen = true
					end
				elseif input.settings.winWidth >= 640 and input.settings.winHeight >= 360 then
					local curSize = App.winSize
					if math.abs(curSize.width - input.settings.winWidth) > 2 or math.abs(curSize.height - input.settings.winHeight) > 2 then
						App.winSize = Size(input.settings.winWidth, input.settings.winHeight)
					end
				end
			end)
		end
	end
	windowFocused = true
	lastAppliedIdle = nil
	startupNoticeShown = false
	syncPowerMode()
	input:attach(
		parent,
		{
			onFirstUserGesture = function()
				onFirstUserGesture()
			end,
			onToggleFullscreen = function()
				toggleFullscreen()
			end,
			onKeyDownEvent = function(____, key)
				if input == nil then
					return
				end
				local kbmActive = input:isKbmMode()
				local modeLocked = input:isModeLocked()
				local allowKbmGameplay = kbmActive or not modeLocked
				local inPausedPlay = fe ~= nil and fe.screen == "play" and play ~= nil and play.paused
				local inSettings = fe ~= nil and (fe.screen == "settings" or inPausedPlay and fe.menus:isShowingPauseSettings())
				if (fe and fe.screen) == "play" and play ~= nil and not play.paused then
					if not allowKbmGameplay then
						return
					end
					if key == "1" or key == "2" or key == "3" then
						input:requestPickRoom(__TS__Number(key))
						return
					end
					if key == "T" and not play.escortFailed and not play.talentModalActive and not fe.roguelikeUi:isLedgerOpen() then
						play:toggleArtifactWeapon()
						return
					end
				end
				if fe ~= nil and (fe.screen ~= "play" or inPausedPlay) then
					if allowKbmGameplay then
						fe.menus:onKeyEvent(key)
					elseif inSettings and (key == "Up" or key == "Down" or key == "Left" or key == "Right" or key == "W" or key == "S" or key == "A" or key == "D" or key == "Return" or key == "Space" or key == "Escape") then
						fe.menus:onKeyEvent(key)
					end
				end
				if allowKbmGameplay and fe ~= nil and fe.screen == "play" and not inPausedPlay then
					if key == "E" then
						input.interact.pressed = true
					elseif key == "Space" then
						input.jump.pressed = true
					elseif key == "Escape" then
						input.pause.pressed = true
					end
				end
			end
		}
	)
	parent:gslot(
		"AppChange",
		function(settingName)
			if settingName == "Size" then
				local curW = testViewportOverride ~= nil and testViewportOverride.w or View.size.width
				local curH = testViewportOverride ~= nil and testViewportOverride.h or View.size.height
				if curW > 0 and curH > 0 then
					viewW = curW
					viewH = curH
					applySize()
				end
				if input ~= nil and isDesktopNative() then
					pendingWinSizeSaveTimer = 0.45
				end
				return
			end
			if input == nil or not isDesktopNative() then
				return
			end
			if settingName == "FullScreen" then
				do
					pcall(function()
						input.settings.fullscreen = App.fullScreen
						saveControlSettings(input.settings)
					end)
				end
			end
		end
	)
	parent:gslot(
		"AppEvent",
		function(eventType, payload)
			if eventType == "BackButton" then
				handleBackButton()
				return
			end
			if eventType == "LowMemory" then
				trimUnusedCache()
				return
			end
			if eventType == "WindowClose" then
				handleWindowClose(type(payload) == "number" and payload or nil)
				return
			end
			if eventType == "Quit" or eventType == "Shutdown" then
				flushProfile()
				saveCurrentSession()
				if input ~= nil then
					input:clearTransient(false)
				end
				return
			end
			if eventType == "WillEnterBackground" or eventType == "DidEnterBackground" or eventType == "WindowFocusLost" then
				windowFocused = false
				if play ~= nil and play.craftBench.active then
					play:closeCraftBench()
				end
				flushProfile()
				saveCurrentSession()
				if input ~= nil then
					input:clearTransient(true)
				end
				if fe ~= nil and fe.screen == "play" and play ~= nil and not play.paused and not play.escortFailed then
					play.paused = true
					play:cancelBottleAim(input)
					fe.menus:openPause()
				end
				if fe ~= nil then
					fe.audio:setAppSuspended(true)
				end
				syncPowerMode()
				return
			end
			if eventType == "DidEnterForeground" or eventType == "WindowFocusGained" then
				windowFocused = true
				if fe ~= nil then
					fe.audio:setAppSuspended(false)
					local paused = play ~= nil and play.paused and fe.screen == "play"
					fe.audio:setPaused(paused)
				end
				syncPowerMode()
				if isMobilePlatform() then
					safeProbeTimer = 0
					refreshViewportIfSafeChanged()
				end
			end
		end
	)
	viewW = View.size.width
	viewH = View.size.height
	applySize()
	local reg = _G.package.loaded
	reg["watch.input"] = input
	reg["watch.touch"] = input:getTouchRouter()
	reg["watch.gamepad"] = input:getGamepadRouter()
	reg["watch.fe"] = {
		setScreen = function(sc)
			if fe == nil then
				return
			end
			clock:reset()
			fe.screen = sc
			if sc == "splash" then
				fe.menus:resetSplash()
			elseif sc == "chapters" then
				fe.menus:setArchiveState(profile)
				fe.menus:openChapters()
			elseif sc == "epilogue" then
				fe.menus:openEpilogue(play ~= nil and play.storyRoute == "soldier" and "reunion" or "lamp", profile.childCleared and profile.soldierCleared)
			elseif sc == "history" then
				fe.menus:openHistory(false)
			else
				fe.menus:resetInput()
			end
			if sc == "play" then
				ensurePlay()
			end
		end,
		jumpRoom = function(keyOrIdx)
			local idx = type(keyOrIdx) == "number" and keyOrIdx or roomIndexByKey(keyOrIdx)
			if idx >= 0 and idx < #ROOMS then
				enterPlayRoom(idx, "debug")
			end
		end,
		getPlay = function() return play end,
		getFrontend = function() return fe end,
		startStory = function(seed)
			enterPlayRoom(
				officialStartIndex(),
				"official",
				true,
				seed
			)
			return play
		end,
		previewChapter = function(idx, routeOrSeed, seed, gatePreset)
			enterPlayRoom(
				idx,
				"chapter",
				false,
				type(routeOrSeed) == "number" and routeOrSeed or seed,
				type(routeOrSeed) == "string" and routeOrSeed or nil,
				gatePreset
			)
			return play
		end,
		startTutorial = function() return startTutorialStage() end,
		getStoryRun = function() return storyRun end,
		getProfilePending = function() return profilePending() end,
		flushProfileNow = function() return flushProfile() end,
		getProfile = function() return profile end,
		getProfileStatus = function() return profileStatus end,
		getProfileDetail = function() return profileDetail end,
		useTestSave = function(name)
			setSaveFile(name)
			setSessionFile(name == "" and "" or name .. ".session")
			clearProfilePending()
			local loaded = loadSave()
			profile = loaded.state
			profileStatus = loaded.status
			profileDetail = loaded.detail
			if fe ~= nil then
				fe.menus:setArchiveState(profile)
			end
			if fe ~= nil then
				fe.menus:refreshSaveSlots()
			end
		end,
		useTestSession = function(name)
			setSessionFile(name)
			if fe ~= nil then
				fe.menus:refreshSaveSlots()
			end
		end,
		getSessionFile = getSessionFile,
		hasSessionSave = hasSessionSave,
		saveSessionNow = function() return saveCurrentSession() end,
		clearSessionNow = function()
			local ok = clearSession()
			if fe ~= nil then
				fe.menus:refreshSaveSlots()
			end
			return ok
		end,
		continueStory = function() return continueOfficialStory() end,
		listSaveSlots = function() return listSaveSlots() end,
		saveToSlot = function(slot) return saveToManualSlot(slot) end,
		loadFromSlot = function(slot) return loadOfficialSlot(slot) end,
		deleteSlot = function(slot) return deleteSaveSlotById(slot) end,
		canSaveSession = function() return canSaveSession() end,
		saveNow = function() return saveSave(profile) end,
		getSaveFile = getSaveFile,
		isRelease = function() return isReleaseBuild() end,
		getReleaseVersion = function()
			local ____opt_61 = getReleaseConfig()
			return ____opt_61 and ____opt_61.version or "dev"
		end,
		toggleFullscreen = function() return toggleFullscreen() end,
		quitGame = function() return quitGame() end,
		handleBackButton = function() return handleBackButton() end,
		getViewport = function() return stageVp end,
		getTargetId = function() return getActiveTarget().id end,
		getTouchController = function() return input and input:getTouchControls() end,
		getTouchRouter = function() return input and input:getTouchRouter() end,
		getGamepad = function() return input and input:getGamepadRouter() end,
		setGamepadSim = function(state)
			if input ~= nil then
				input:setGamepadSim(state)
			end
		end,
		injectTouch = function(phase, id, x, y, fromMouse)
			if input ~= nil then
				input:injectTouch(
					phase,
					id,
					x,
					y,
					fromMouse
				)
			end
		end,
		injectMouseEvent = function(phase, x, y, button)
			if input ~= nil then
				input:injectMouseEvent(phase, x, y, button)
			end
		end,
		getInputMode = function() return input and input.inputMode or getActiveTarget().defaultInputMode end,
		setInputMode = function(m)
			if input ~= nil then
				input:setInputMode(m)
			end
		end,
		setModePref = function(pref)
			if input ~= nil then
				input:setModePref(pref)
			end
		end,
		applyViewportForTest = function(w, h)
			if w ~= nil and h ~= nil and w > 0 and h > 0 then
				testViewportOverride = {w = w, h = h}
				viewW = w
				viewH = h
			else
				testViewportOverride = nil
				viewW = View.size.width
				viewH = View.size.height
			end
			applySize()
			return stageVp
		end,
		getToast = function() return fe and fe:getToastText() or "" end
	}
	if startScreen == "play" then
		ensurePlay()
	end
	parent:schedule(function(frameDt)
		tick(frameDt)
		return false
	end)
end
return ____exports
