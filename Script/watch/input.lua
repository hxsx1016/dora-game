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
function Input.prototype.getTouchPauseAvoidUi(self) -- 183
	local ctrl = self:getTouchControls() -- 184
	if ctrl ~= nil and type(ctrl.getTopRightStageAvoidUi) == "function" then -- 184
		return ctrl:getTopRightStageAvoidUi() -- 186
	end -- 186
	return nil -- 188
end -- 183
function Input.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 191
	if self.driver.injectTouch ~= nil then -- 191
		self.driver:injectTouch( -- 193
			phase, -- 193
			id, -- 193
			x, -- 193
			y, -- 193
			fromMouse -- 193
		) -- 193
	end -- 193
end -- 191
function Input.prototype.injectMouseEvent(self, phase, x, y, button) -- 197
	if self.driver.injectMouseEvent ~= nil then -- 197
		self.driver:injectMouseEvent(phase, x, y, button) -- 199
	end -- 199
end -- 197
function Input.prototype.setGamepadSim(self, state) -- 203
	if self.driver.setGamepadSim ~= nil then -- 203
		self.driver:setGamepadSim(state) -- 205
	end -- 205
end -- 203
function Input.prototype.setStageViewport(self, vp) -- 209
	self.stageVp = vp -- 210
end -- 209
function Input.prototype.getStageViewport(self) -- 213
	return self.stageVp -- 214
end -- 213
function Input.prototype.isTouchMode(self) -- 217
	return self.inputMode == "touch" -- 218
end -- 217
function Input.prototype.isGamepadMode(self) -- 221
	return self.inputMode == "gamepad" -- 222
end -- 221
function Input.prototype.isKbmMode(self) -- 225
	return self.inputMode == "kbm" -- 226
end -- 225
function Input.prototype.isModeLocked(self) -- 229
	return self.settings.modePref ~= "auto" -- 230
end -- 229
function Input.prototype.setInputMode(self, mode) -- 233
	if __TS__ArrayIndexOf(self.target.supportedModes, mode) < 0 then -- 233
		return -- 235
	end -- 235
	if self.inputMode == mode then -- 235
		return -- 237
	end -- 237
	self.inputMode = mode -- 238
	if self.driver.onInputModeChanged ~= nil then -- 238
		self.driver:onInputModeChanged(mode) -- 240
	end -- 240
end -- 233
function Input.prototype.setModePref(self, pref) -- 244
	if __TS__ArrayIndexOf(self.target.modePrefOrder, pref) < 0 then -- 244
		return -- 246
	end -- 246
	self.settings.modePref = pref -- 248
	if pref ~= "auto" then -- 248
		self:setInputMode(pref) -- 250
	end -- 250
	if self.driver.onInputModeChanged ~= nil then -- 250
		self.driver:onInputModeChanged(self.inputMode) -- 254
	end -- 254
	saveControlSettings(self.settings) -- 256
end -- 244
function Input.prototype.toggleModeLock(self) -- 260
	if self.settings.modePref == "auto" then -- 260
		local targetMode = __TS__ArrayIndexOf(self.target.supportedModes, self.inputMode) >= 0 and self.inputMode or self.target.defaultInputMode -- 262
		self:setModePref(targetMode) -- 265
		return true -- 266
	end -- 266
	self:setModePref("auto") -- 268
	return false -- 269
end -- 260
function Input.prototype.cycleLockedMode(self, delta) -- 273
	if delta == nil then -- 273
		delta = 1 -- 273
	end -- 273
	local modes = self.target.supportedModes -- 274
	if #modes <= 1 then -- 274
		return modes[1] or self.inputMode -- 276
	end -- 276
	local cur = self.settings.modePref ~= "auto" and self.settings.modePref or self.inputMode -- 278
	local idx = __TS__ArrayIndexOf(modes, cur) -- 279
	local base = idx >= 0 and idx or 0 -- 280
	local len = #modes -- 281
	local next = modes[(base + delta + len) % len + 1] -- 282
	self:setModePref(next) -- 283
	return next -- 284
end -- 273
function Input.prototype.cycleModePref(self, delta) -- 287
	if delta == nil then -- 287
		delta = 1 -- 287
	end -- 287
	local order = self.target.modePrefOrder -- 288
	if #order <= 1 then -- 288
		return order[1] or self.inputMode -- 290
	end -- 290
	local next = nextPrefInList(self.settings.modePref, order, delta) -- 292
	self:setModePref(next) -- 293
	return next -- 294
end -- 287
function Input.prototype.shouldShowTouchControls(self) -- 297
	return self.driver:shouldShowTouchControls(self, self.stageVp) -- 298
end -- 297
function Input.prototype.markKeyboardActivity(self) -- 301
	if not self.target.supportsKbm then -- 301
		return -- 303
	end -- 303
	self.userInteracted = true -- 305
	if self.settings.modePref == "auto" then -- 305
		self:setInputMode("kbm") -- 307
	end -- 307
end -- 301
function Input.prototype.vibrate(self, seconds) -- 311
	self.driver:vibrate(seconds) -- 312
end -- 311
function Input.prototype.clearTransient(self, keepTouchToggles) -- 315
	if keepTouchToggles == nil then -- 315
		keepTouchToggles = false -- 315
	end -- 315
	self.driver:clearTransient(keepTouchToggles) -- 316
end -- 315
function Input.prototype.update(self, dt) -- 319
	if dt == nil then -- 319
		dt = 1 / 60 -- 319
	end -- 319
	self.driver:pollInto(self, dt) -- 320
end -- 319
function Input.prototype.applyKeyHeld(self, jump, crouch, cover, interact, aim, fire, flare, pause, retry, toggleView, tab) -- 324
	self.jump = edge(self.jump, jump) -- 337
	self.crouch = edge(self.crouch, crouch) -- 338
	self.cover = edge(self.cover, cover) -- 339
	self.interact = edge(self.interact, interact) -- 340
	self.aim = edge(self.aim, aim) -- 341
	self.fire = edge(self.fire, fire) -- 342
	self.flare = edge(self.flare, flare) -- 343
	self.pause = edge(self.pause, pause) -- 344
	self.retry = edge(self.retry, retry) -- 345
	self.toggleView = edge(self.toggleView, toggleView) -- 346
	self.tab = edge(self.tab, tab) -- 347
end -- 324
function Input.prototype.resetFrameSignals(self) -- 351
	self.artifactTogglePressed = false -- 352
	self.bottleCanceled = false -- 353
	self.touchZoneTap = "" -- 354
	self.muteTogglePressed = false -- 355
	self.fullscreenTogglePressed = false -- 356
	self.splashSkipPressed = false -- 357
	self.ledgerTogglePressed = false -- 358
	self.retryTapPressed = false -- 359
	self.uiWheelY = 0 -- 360
	self.navUp = false -- 362
	self.navDown = false -- 363
	self.navLeft = false -- 364
	self.navRight = false -- 365
	self.navConfirm = false -- 366
	self.navBack = false -- 367
	self.navPrevTab = false -- 368
	self.navNextTab = false -- 369
	self.reloadDirCol = 0 -- 371
	self.reloadDirRow = 0 -- 372
	self.reloadStepEdge = false -- 373
	self.reloadAutoStep = false -- 374
	self.reloadConfirm = false -- 375
	self.reloadReset = false -- 376
	self.craftConfirm = false -- 378
	self.craftCancel = false -- 379
	self.talentDelta = 0 -- 381
	self.talentConfirm = false -- 382
	self.retryHoldProgress = 0 -- 383
end -- 351
function Input.prototype.applyPickRoom(self, pick) -- 386
	if self.suppressPickRoomOnce then -- 386
		self.suppressPickRoomOnce = false -- 388
		self.pickRoom = 0 -- 389
	elseif pick ~= 0 and pick ~= self.lastPick then -- 389
		self.pickRoom = pick -- 391
	end -- 391
	self.lastPick = pick -- 393
end -- 386
function Input.prototype.consumePickRoom(self) -- 396
	self.pickRoom = 0 -- 397
	self.suppressPickRoomOnce = true -- 398
end -- 396
function Input.prototype.requestPickRoom(self, slot) -- 401
	if slot >= 1 and slot <= 3 then -- 401
		self.pickRoom = slot -- 403
	end -- 403
end -- 401
function Input.prototype.beginStep(self, first) -- 407
	if not first then -- 407
		self:clearEdges() -- 409
	end -- 409
end -- 407
function Input.prototype.endStep(self) -- 413
	self:clearEdges() -- 414
end -- 413
function Input.prototype.consumeEdges(self) -- 417
	self:clearEdges() -- 418
end -- 417
function Input.prototype.clearEdges(self) -- 421
	self.jump.pressed = false -- 422
	self.jump.released = false -- 423
	self.crouch.pressed = false -- 424
	self.crouch.released = false -- 425
	self.cover.pressed = false -- 426
	self.cover.released = false -- 427
	self.interact.pressed = false -- 428
	self.interact.released = false -- 429
	self.aim.pressed = false -- 430
	self.aim.released = false -- 431
	self.fire.pressed = false -- 432
	self.fire.released = false -- 433
	self.flare.pressed = false -- 434
	self.flare.released = false -- 435
	self.pause.pressed = false -- 436
	self.pause.released = false -- 437
	self.retry.pressed = false -- 438
	self.retry.released = false -- 439
	self.toggleView.pressed = false -- 440
	self.toggleView.released = false -- 441
	self.tab.pressed = false -- 442
	self.tab.released = false -- 443
end -- 421
return ____exports -- 421
