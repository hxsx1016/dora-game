-- [ts]: input.ts
local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf
local ____exports = {}
local ____controls_config = require("Script.watch.controls_config")
local loadControlSettings = ____controls_config.loadControlSettings
local nextPrefInList = ____controls_config.nextPrefInList
local saveControlSettings = ____controls_config.saveControlSettings
local ____target = require("Script.watch.target")
local getActiveTarget = ____target.getActiveTarget
local function emptyKey()
	return {held = false, pressed = false, released = false}
end
local function edge(state, held)
	local was = state.held
	state.held = held
	if held and not was then
		state.pressed = true
	end
	if not held and was then
		state.released = true
	end
	return state
end
____exports.Input = __TS__Class()
local Input = ____exports.Input
Input.name = "Input"
function Input.prototype.____constructor(self)
	self.moveX = 0
	self.moveY = 0
	self.jump = emptyKey()
	self.crouch = emptyKey()
	self.cover = emptyKey()
	self.interact = emptyKey()
	self.aim = emptyKey()
	self.fire = emptyKey()
	self.flare = emptyKey()
	self.pause = emptyKey()
	self.retry = emptyKey()
	self.toggleView = emptyKey()
	self.tab = emptyKey()
	self.pickRoom = 0
	self.mx = 0
	self.my = 0
	self.inside = true
	self.mdx = 0
	self.mdy = 0
	self.uiX = 0
	self.uiY = 0
	self.uiDx = 0
	self.uiDy = 0
	self.uiInside = false
	self.uiHeld = false
	self.uiPressed = false
	self.uiReleased = false
	self.uiRightPressed = false
	self.uiWheelY = 0
	self.settings = loadControlSettings()
	self.gamepadLayout = "xbox"
	self.userInteracted = false
	self.frameInteractPressed = false
	self.suppressPickRoomOnce = false
	self.artifactTogglePressed = false
	self.bottleCanceled = false
	self.touchZoneTap = ""
	self.muteTogglePressed = false
	self.fullscreenTogglePressed = false
	self.splashSkipPressed = false
	self.ledgerTogglePressed = false
	self.retryTapPressed = false
	self.navUp = false
	self.navDown = false
	self.navLeft = false
	self.navRight = false
	self.navConfirm = false
	self.navBack = false
	self.navPrevTab = false
	self.navNextTab = false
	self.reloadDirCol = 0
	self.reloadDirRow = 0
	self.reloadStepEdge = false
	self.reloadAutoStep = false
	self.reloadConfirm = false
	self.reloadReset = false
	self.craftConfirm = false
	self.craftCancel = false
	self.talentDelta = 0
	self.talentConfirm = false
	self.talentToggle = false
	self.retryHoldProgress = 0
	self.lastPick = 0
	self.target = getActiveTarget()
	if self.settings.modePref ~= "auto" and __TS__ArrayIndexOf(self.target.supportedModes, self.settings.modePref) < 0 then
		self.settings.modePref = "auto"
	end
	self.driver = self.target:createDriver(self.settings)
	self.stageVp = self.target:computeStageViewport(1280, 720, self.settings.aspectMode)
	self.gamepadLayout = self.settings.gamepadLayout
	self.inputMode = self.driver.defaultMode
	if self.settings.modePref ~= "auto" then
		self.inputMode = self.settings.modePref
	end
end
function Input.prototype.attach(self, parent, hooks)
	self.driver:attach(parent, hooks)
end
function Input.prototype.syncFrame(self, ctx)
	self.driver:syncFrame(ctx)
end
function Input.prototype.renderOverlay(self)
	self.driver:renderOverlay()
end
function Input.prototype.getKbmPoller(self)
	local ____temp_0
	if self.driver.getKbmPoller ~= nil then
		____temp_0 = self.driver:getKbmPoller()
	else
		____temp_0 = nil
	end
	return ____temp_0
end
function Input.prototype.getTouchRouter(self)
	local ____temp_1
	if self.driver.getTouchRouter ~= nil then
		____temp_1 = self.driver:getTouchRouter()
	else
		____temp_1 = nil
	end
	return ____temp_1
end
function Input.prototype.getGamepadRouter(self)
	local ____temp_2
	if self.driver.getGamepadRouter ~= nil then
		____temp_2 = self.driver:getGamepadRouter()
	else
		____temp_2 = nil
	end
	return ____temp_2
end
function Input.prototype.getTouchControls(self)
	local ____temp_3
	if self.driver.getTouchControls ~= nil then
		____temp_3 = self.driver:getTouchControls()
	else
		____temp_3 = nil
	end
	return ____temp_3
end
function Input.prototype.getTouchPauseAvoidUi(self)
	local ctrl = self:getTouchControls()
	if ctrl ~= nil and type(ctrl.getTopRightStageAvoidUi) == "function" then
		return ctrl:getTopRightStageAvoidUi()
	end
	return nil
end
function Input.prototype.injectTouch(self, phase, id, x, y, fromMouse)
	if self.driver.injectTouch ~= nil then
		self.driver:injectTouch(
			phase,
			id,
			x,
			y,
			fromMouse
		)
	end
end
function Input.prototype.injectMouseEvent(self, phase, x, y, button)
	if self.driver.injectMouseEvent ~= nil then
		self.driver:injectMouseEvent(phase, x, y, button)
	end
end
function Input.prototype.setGamepadSim(self, state)
	if self.driver.setGamepadSim ~= nil then
		self.driver:setGamepadSim(state)
	end
end
function Input.prototype.setStageViewport(self, vp)
	self.stageVp = vp
end
function Input.prototype.getStageViewport(self)
	return self.stageVp
end
function Input.prototype.isTouchMode(self)
	return self.inputMode == "touch"
end
function Input.prototype.isGamepadMode(self)
	return self.inputMode == "gamepad"
end
function Input.prototype.isKbmMode(self)
	return self.inputMode == "kbm"
end
function Input.prototype.isModeLocked(self)
	return self.settings.modePref ~= "auto"
end
function Input.prototype.setInputMode(self, mode)
	if __TS__ArrayIndexOf(self.target.supportedModes, mode) < 0 then
		return
	end
	if self.inputMode == mode then
		return
	end
	self.inputMode = mode
	if self.driver.onInputModeChanged ~= nil then
		self.driver:onInputModeChanged(mode)
	end
end
function Input.prototype.setModePref(self, pref)
	if __TS__ArrayIndexOf(self.target.modePrefOrder, pref) < 0 then
		return
	end
	self.settings.modePref = pref
	if pref ~= "auto" then
		self:setInputMode(pref)
	end
	if self.driver.onInputModeChanged ~= nil then
		self.driver:onInputModeChanged(self.inputMode)
	end
	saveControlSettings(self.settings)
end
function Input.prototype.toggleModeLock(self)
	if self.settings.modePref == "auto" then
		local targetMode = __TS__ArrayIndexOf(self.target.supportedModes, self.inputMode) >= 0 and self.inputMode or self.target.defaultInputMode
		self:setModePref(targetMode)
		return true
	end
	self:setModePref("auto")
	return false
end
function Input.prototype.cycleLockedMode(self, delta)
	if delta == nil then
		delta = 1
	end
	local modes = self.target.supportedModes
	if #modes <= 1 then
		return modes[1] or self.inputMode
	end
	local cur = self.settings.modePref ~= "auto" and self.settings.modePref or self.inputMode
	local idx = __TS__ArrayIndexOf(modes, cur)
	local base = idx >= 0 and idx or 0
	local len = #modes
	local next = modes[(base + delta + len) % len + 1]
	self:setModePref(next)
	return next
end
function Input.prototype.cycleModePref(self, delta)
	if delta == nil then
		delta = 1
	end
	local order = self.target.modePrefOrder
	if #order <= 1 then
		return order[1] or self.inputMode
	end
	local next = nextPrefInList(self.settings.modePref, order, delta)
	self:setModePref(next)
	return next
end
function Input.prototype.shouldShowTouchControls(self)
	return self.driver:shouldShowTouchControls(self, self.stageVp)
end
function Input.prototype.markKeyboardActivity(self)
	if not self.target.supportsKbm then
		return
	end
	self.userInteracted = true
	if self.settings.modePref == "auto" then
		self:setInputMode("kbm")
	end
end
function Input.prototype.vibrate(self, seconds)
	self.driver:vibrate(seconds)
end
function Input.prototype.clearTransient(self, keepTouchToggles)
	if keepTouchToggles == nil then
		keepTouchToggles = false
	end
	self.driver:clearTransient(keepTouchToggles)
end
function Input.prototype.update(self, dt)
	if dt == nil then
		dt = 1 / 60
	end
	self.driver:pollInto(self, dt)
end
function Input.prototype.applyKeyHeld(self, jump, crouch, cover, interact, aim, fire, flare, pause, retry, toggleView, tab)
	self.jump = edge(self.jump, jump)
	self.crouch = edge(self.crouch, crouch)
	self.cover = edge(self.cover, cover)
	self.interact = edge(self.interact, interact)
	self.aim = edge(self.aim, aim)
	self.fire = edge(self.fire, fire)
	self.flare = edge(self.flare, flare)
	self.pause = edge(self.pause, pause)
	self.retry = edge(self.retry, retry)
	self.toggleView = edge(self.toggleView, toggleView)
	self.tab = edge(self.tab, tab)
end
function Input.prototype.resetFrameSignals(self)
	self.artifactTogglePressed = false
	self.bottleCanceled = false
	self.touchZoneTap = ""
	self.muteTogglePressed = false
	self.fullscreenTogglePressed = false
	self.splashSkipPressed = false
	self.ledgerTogglePressed = false
	self.retryTapPressed = false
	self.uiWheelY = 0
	self.navUp = false
	self.navDown = false
	self.navLeft = false
	self.navRight = false
	self.navConfirm = false
	self.navBack = false
	self.navPrevTab = false
	self.navNextTab = false
	self.reloadDirCol = 0
	self.reloadDirRow = 0
	self.reloadStepEdge = false
	self.reloadAutoStep = false
	self.reloadConfirm = false
	self.reloadReset = false
	self.craftConfirm = false
	self.craftCancel = false
	self.talentDelta = 0
	self.talentConfirm = false
	self.talentToggle = false
	self.retryHoldProgress = 0
end
function Input.prototype.applyPickRoom(self, pick)
	if self.suppressPickRoomOnce then
		self.suppressPickRoomOnce = false
		self.pickRoom = 0
	elseif pick ~= 0 and pick ~= self.lastPick then
		self.pickRoom = pick
	end
	self.lastPick = pick
end
function Input.prototype.consumePickRoom(self)
	self.pickRoom = 0
	self.suppressPickRoomOnce = true
end
function Input.prototype.requestPickRoom(self, slot)
	if slot >= 1 and slot <= 3 then
		self.pickRoom = slot
	end
end
function Input.prototype.beginStep(self, first)
	if not first then
		self:clearEdges()
	end
end
function Input.prototype.endStep(self)
	self:clearEdges()
end
function Input.prototype.consumeEdges(self)
	self:clearEdges()
end
function Input.prototype.clearEdges(self)
	self.jump.pressed = false
	self.jump.released = false
	self.crouch.pressed = false
	self.crouch.released = false
	self.cover.pressed = false
	self.cover.released = false
	self.interact.pressed = false
	self.interact.released = false
	self.aim.pressed = false
	self.aim.released = false
	self.fire.pressed = false
	self.fire.released = false
	self.flare.pressed = false
	self.flare.released = false
	self.pause.pressed = false
	self.pause.released = false
	self.retry.pressed = false
	self.retry.released = false
	self.toggleView.pressed = false
	self.toggleView.released = false
	self.tab.pressed = false
	self.tab.released = false
end
return ____exports
