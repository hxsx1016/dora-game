-- [ts]: input.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local ____exports = {} -- 1
local ____controls_config = require("Script.watch.controls_config") -- 11
local loadControlSettings = ____controls_config.loadControlSettings -- 16
local nextPrefInList = ____controls_config.nextPrefInList -- 17
local saveControlSettings = ____controls_config.saveControlSettings -- 18
local ____target = require("Script.watch.target") -- 20
local getActiveTarget = ____target.getActiveTarget -- 20
local function emptyKey() -- 36
	return {held = false, pressed = false, released = false} -- 37
end -- 36
local function edge(state, held) -- 40
	local was = state.held -- 41
	state.held = held -- 42
	if held and not was then -- 42
		state.pressed = true -- 44
	end -- 44
	if not held and was then -- 44
		state.released = true -- 47
	end -- 47
	return state -- 49
end -- 40
____exports.Input = __TS__Class() -- 52
local Input = ____exports.Input -- 52
Input.name = "Input" -- 52
function Input.prototype.____constructor(self) -- 140
	self.moveX = 0 -- 53
	self.moveY = 0 -- 54
	self.jump = emptyKey() -- 56
	self.crouch = emptyKey() -- 57
	self.cover = emptyKey() -- 58
	self.interact = emptyKey() -- 59
	self.aim = emptyKey() -- 60
	self.fire = emptyKey() -- 61
	self.flare = emptyKey() -- 62
	self.pause = emptyKey() -- 63
	self.retry = emptyKey() -- 64
	self.toggleView = emptyKey() -- 65
	self.tab = emptyKey() -- 66
	self.pickRoom = 0 -- 68
	self.mx = 0 -- 71
	self.my = 0 -- 72
	self.inside = true -- 73
	self.mdx = 0 -- 74
	self.mdy = 0 -- 75
	self.uiX = 0 -- 78
	self.uiY = 0 -- 79
	self.uiDx = 0 -- 80
	self.uiDy = 0 -- 81
	self.uiInside = false -- 82
	self.uiHeld = false -- 83
	self.uiPressed = false -- 84
	self.uiReleased = false -- 85
	self.uiRightPressed = false -- 86
	self.uiWheelY = 0 -- 87
	self.settings = loadControlSettings() -- 89
	self.gamepadLayout = "xbox" -- 94
	self.userInteracted = false -- 95
	self.frameInteractPressed = false -- 97
	self.suppressPickRoomOnce = false -- 98
	self.artifactTogglePressed = false -- 100
	self.bottleCanceled = false -- 101
	self.touchZoneTap = "" -- 102
	self.muteTogglePressed = false -- 103
	self.fullscreenTogglePressed = false -- 104
	self.splashSkipPressed = false -- 105
	self.ledgerTogglePressed = false -- 106
	self.retryTapPressed = false -- 107
	self.navUp = false -- 109
	self.navDown = false -- 110
	self.navLeft = false -- 111
	self.navRight = false -- 112
	self.navConfirm = false -- 113
	self.navBack = false -- 114
	self.navPrevTab = false -- 115
	self.navNextTab = false -- 116
	self.reloadDirCol = 0 -- 119
	self.reloadDirRow = 0 -- 120
	self.reloadStepEdge = false -- 121
	self.reloadAutoStep = false -- 122
	self.reloadConfirm = false -- 123
	self.reloadReset = false -- 124
	self.craftConfirm = false -- 127
	self.craftCancel = false -- 128
	self.talentDelta = 0 -- 131
	self.talentConfirm = false -- 132
	self.retryHoldProgress = 0 -- 135
	self.lastPick = 0 -- 138
	self.target = getActiveTarget() -- 141
	if self.settings.modePref ~= "auto" and __TS__ArrayIndexOf(self.target.supportedModes, self.settings.modePref) < 0 then -- 141
		self.settings.modePref = "auto" -- 143
	end -- 143
	self.driver = self.target:createDriver(self.settings) -- 145
	self.stageVp = self.target:computeStageViewport(1280, 720, self.settings.aspectMode) -- 146
	self.gamepadLayout = self.settings.gamepadLayout -- 147
	self.inputMode = self.driver.defaultMode -- 148
	if self.settings.modePref ~= "auto" then -- 148
		self.inputMode = self.settings.modePref -- 150
	end -- 150
end -- 140
function Input.prototype.attach(self, parent, hooks) -- 154
	self.driver:attach(parent, hooks) -- 155
end -- 154
function Input.prototype.syncFrame(self, ctx) -- 158
	self.driver:syncFrame(ctx) -- 159
end -- 158
function Input.prototype.renderOverlay(self) -- 162
	self.driver:renderOverlay() -- 163
end -- 162
function Input.prototype.getKbmPoller(self) -- 166
	local ____temp_0 -- 167
	if self.driver.getKbmPoller ~= nil then -- 167
		____temp_0 = self.driver:getKbmPoller() -- 167
	else -- 167
		____temp_0 = nil -- 167
	end -- 167
	return ____temp_0 -- 167
end -- 166
function Input.prototype.getTouchRouter(self) -- 170
	local ____temp_1 -- 171
	if self.driver.getTouchRouter ~= nil then -- 171
		____temp_1 = self.driver:getTouchRouter() -- 171
	else -- 171
		____temp_1 = nil -- 171
	end -- 171
	return ____temp_1 -- 171
end -- 170
function Input.prototype.getGamepadRouter(self) -- 174
	local ____temp_2 -- 175
	if self.driver.getGamepadRouter ~= nil then -- 175
		____temp_2 = self.driver:getGamepadRouter() -- 175
	else -- 175
		____temp_2 = nil -- 175
	end -- 175
	return ____temp_2 -- 175
end -- 174
function Input.prototype.getTouchControls(self) -- 178
	local ____temp_3 -- 179
	if self.driver.getTouchControls ~= nil then -- 179
		____temp_3 = self.driver:getTouchControls() -- 179
	else -- 179
		____temp_3 = nil -- 179
	end -- 179
	return ____temp_3 -- 179
end -- 178
function Input.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 182
	if self.driver.injectTouch ~= nil then -- 182
		self.driver:injectTouch( -- 184
			phase, -- 184
			id, -- 184
			x, -- 184
			y, -- 184
			fromMouse -- 184
		) -- 184
	end -- 184
end -- 182
function Input.prototype.injectMouseEvent(self, phase, x, y, button) -- 188
	if self.driver.injectMouseEvent ~= nil then -- 188
		self.driver:injectMouseEvent(phase, x, y, button) -- 190
	end -- 190
end -- 188
function Input.prototype.setGamepadSim(self, state) -- 194
	if self.driver.setGamepadSim ~= nil then -- 194
		self.driver:setGamepadSim(state) -- 196
	end -- 196
end -- 194
function Input.prototype.setStageViewport(self, vp) -- 200
	self.stageVp = vp -- 201
end -- 200
function Input.prototype.getStageViewport(self) -- 204
	return self.stageVp -- 205
end -- 204
function Input.prototype.isTouchMode(self) -- 208
	return self.inputMode == "touch" -- 209
end -- 208
function Input.prototype.isGamepadMode(self) -- 212
	return self.inputMode == "gamepad" -- 213
end -- 212
function Input.prototype.isKbmMode(self) -- 216
	return self.inputMode == "kbm" -- 217
end -- 216
function Input.prototype.setInputMode(self, mode) -- 220
	if __TS__ArrayIndexOf(self.target.supportedModes, mode) < 0 then -- 220
		return -- 222
	end -- 222
	if self.inputMode == mode then -- 222
		return -- 224
	end -- 224
	self.inputMode = mode -- 225
	if self.driver.onInputModeChanged ~= nil then -- 225
		self.driver:onInputModeChanged(mode) -- 227
	end -- 227
end -- 220
function Input.prototype.setModePref(self, pref) -- 231
	if __TS__ArrayIndexOf(self.target.modePrefOrder, pref) < 0 then -- 231
		return -- 233
	end -- 233
	self.settings.modePref = pref -- 235
	if pref ~= "auto" then -- 235
		self:setInputMode(pref) -- 237
	end -- 237
	if self.driver.onInputModeChanged ~= nil then -- 237
		self.driver:onInputModeChanged(self.inputMode) -- 241
	end -- 241
	saveControlSettings(self.settings) -- 243
end -- 231
function Input.prototype.cycleModePref(self, delta) -- 246
	if delta == nil then -- 246
		delta = 1 -- 246
	end -- 246
	local order = self.target.modePrefOrder -- 247
	if #order <= 1 then -- 247
		return order[1] or self.inputMode -- 249
	end -- 249
	local next = nextPrefInList(self.settings.modePref, order, delta) -- 251
	self:setModePref(next) -- 252
	return next -- 253
end -- 246
function Input.prototype.shouldShowTouchControls(self) -- 256
	return self.driver:shouldShowTouchControls(self, self.stageVp) -- 257
end -- 256
function Input.prototype.markKeyboardActivity(self) -- 260
	if not self.target.supportsKbm then -- 260
		return -- 262
	end -- 262
	self.userInteracted = true -- 264
	if self.settings.modePref == "auto" then -- 264
		self:setInputMode("kbm") -- 266
	end -- 266
end -- 260
function Input.prototype.vibrate(self, seconds) -- 270
	self.driver:vibrate(seconds) -- 271
end -- 270
function Input.prototype.clearTransient(self, keepTouchToggles) -- 274
	if keepTouchToggles == nil then -- 274
		keepTouchToggles = false -- 274
	end -- 274
	self.driver:clearTransient(keepTouchToggles) -- 275
end -- 274
function Input.prototype.update(self, dt) -- 278
	if dt == nil then -- 278
		dt = 1 / 60 -- 278
	end -- 278
	self.driver:pollInto(self, dt) -- 279
end -- 278
function Input.prototype.applyKeyHeld(self, jump, crouch, cover, interact, aim, fire, flare, pause, retry, toggleView, tab) -- 283
	self.jump = edge(self.jump, jump) -- 296
	self.crouch = edge(self.crouch, crouch) -- 297
	self.cover = edge(self.cover, cover) -- 298
	self.interact = edge(self.interact, interact) -- 299
	self.aim = edge(self.aim, aim) -- 300
	self.fire = edge(self.fire, fire) -- 301
	self.flare = edge(self.flare, flare) -- 302
	self.pause = edge(self.pause, pause) -- 303
	self.retry = edge(self.retry, retry) -- 304
	self.toggleView = edge(self.toggleView, toggleView) -- 305
	self.tab = edge(self.tab, tab) -- 306
end -- 283
function Input.prototype.resetFrameSignals(self) -- 310
	self.artifactTogglePressed = false -- 311
	self.bottleCanceled = false -- 312
	self.touchZoneTap = "" -- 313
	self.muteTogglePressed = false -- 314
	self.fullscreenTogglePressed = false -- 315
	self.splashSkipPressed = false -- 316
	self.ledgerTogglePressed = false -- 317
	self.retryTapPressed = false -- 318
	self.uiWheelY = 0 -- 319
	self.navUp = false -- 321
	self.navDown = false -- 322
	self.navLeft = false -- 323
	self.navRight = false -- 324
	self.navConfirm = false -- 325
	self.navBack = false -- 326
	self.navPrevTab = false -- 327
	self.navNextTab = false -- 328
	self.reloadDirCol = 0 -- 330
	self.reloadDirRow = 0 -- 331
	self.reloadStepEdge = false -- 332
	self.reloadAutoStep = false -- 333
	self.reloadConfirm = false -- 334
	self.reloadReset = false -- 335
	self.craftConfirm = false -- 337
	self.craftCancel = false -- 338
	self.talentDelta = 0 -- 340
	self.talentConfirm = false -- 341
	self.retryHoldProgress = 0 -- 342
end -- 310
function Input.prototype.applyPickRoom(self, pick) -- 345
	if self.suppressPickRoomOnce then -- 345
		self.suppressPickRoomOnce = false -- 347
		self.pickRoom = 0 -- 348
	elseif pick ~= 0 and pick ~= self.lastPick then -- 348
		self.pickRoom = pick -- 350
	end -- 350
	self.lastPick = pick -- 352
end -- 345
function Input.prototype.consumePickRoom(self) -- 355
	self.pickRoom = 0 -- 356
	self.suppressPickRoomOnce = true -- 357
end -- 355
function Input.prototype.requestPickRoom(self, slot) -- 360
	if slot >= 1 and slot <= 3 then -- 360
		self.pickRoom = slot -- 362
	end -- 362
end -- 360
function Input.prototype.beginStep(self, first) -- 366
	if not first then -- 366
		self:clearEdges() -- 368
	end -- 368
end -- 366
function Input.prototype.endStep(self) -- 372
	self:clearEdges() -- 373
end -- 372
function Input.prototype.consumeEdges(self) -- 376
	self:clearEdges() -- 377
end -- 376
function Input.prototype.clearEdges(self) -- 380
	self.jump.pressed = false -- 381
	self.jump.released = false -- 382
	self.crouch.pressed = false -- 383
	self.crouch.released = false -- 384
	self.cover.pressed = false -- 385
	self.cover.released = false -- 386
	self.interact.pressed = false -- 387
	self.interact.released = false -- 388
	self.aim.pressed = false -- 389
	self.aim.released = false -- 390
	self.fire.pressed = false -- 391
	self.fire.released = false -- 392
	self.flare.pressed = false -- 393
	self.flare.released = false -- 394
	self.pause.pressed = false -- 395
	self.pause.released = false -- 396
	self.retry.pressed = false -- 397
	self.retry.released = false -- 398
	self.toggleView.pressed = false -- 399
	self.toggleView.released = false -- 400
	self.tab.pressed = false -- 401
	self.tab.released = false -- 402
end -- 380
return ____exports -- 380
