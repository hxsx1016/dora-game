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
function Input.prototype.isModeLocked(self) -- 220
	return self.settings.modePref ~= "auto" -- 221
end -- 220
function Input.prototype.setInputMode(self, mode) -- 224
	if __TS__ArrayIndexOf(self.target.supportedModes, mode) < 0 then -- 224
		return -- 226
	end -- 226
	if self.inputMode == mode then -- 226
		return -- 228
	end -- 228
	self.inputMode = mode -- 229
	if self.driver.onInputModeChanged ~= nil then -- 229
		self.driver:onInputModeChanged(mode) -- 231
	end -- 231
end -- 224
function Input.prototype.setModePref(self, pref) -- 235
	if __TS__ArrayIndexOf(self.target.modePrefOrder, pref) < 0 then -- 235
		return -- 237
	end -- 237
	self.settings.modePref = pref -- 239
	if pref ~= "auto" then -- 239
		self:setInputMode(pref) -- 241
	end -- 241
	if self.driver.onInputModeChanged ~= nil then -- 241
		self.driver:onInputModeChanged(self.inputMode) -- 245
	end -- 245
	saveControlSettings(self.settings) -- 247
end -- 235
function Input.prototype.toggleModeLock(self) -- 251
	if self.settings.modePref == "auto" then -- 251
		local targetMode = __TS__ArrayIndexOf(self.target.supportedModes, self.inputMode) >= 0 and self.inputMode or self.target.defaultInputMode -- 253
		self:setModePref(targetMode) -- 256
		return true -- 257
	end -- 257
	self:setModePref("auto") -- 259
	return false -- 260
end -- 251
function Input.prototype.cycleLockedMode(self, delta) -- 264
	if delta == nil then -- 264
		delta = 1 -- 264
	end -- 264
	local modes = self.target.supportedModes -- 265
	if #modes <= 1 then -- 265
		return modes[1] or self.inputMode -- 267
	end -- 267
	local cur = self.settings.modePref ~= "auto" and self.settings.modePref or self.inputMode -- 269
	local idx = __TS__ArrayIndexOf(modes, cur) -- 270
	local base = idx >= 0 and idx or 0 -- 271
	local len = #modes -- 272
	local next = modes[(base + delta + len) % len + 1] -- 273
	self:setModePref(next) -- 274
	return next -- 275
end -- 264
function Input.prototype.cycleModePref(self, delta) -- 278
	if delta == nil then -- 278
		delta = 1 -- 278
	end -- 278
	local order = self.target.modePrefOrder -- 279
	if #order <= 1 then -- 279
		return order[1] or self.inputMode -- 281
	end -- 281
	local next = nextPrefInList(self.settings.modePref, order, delta) -- 283
	self:setModePref(next) -- 284
	return next -- 285
end -- 278
function Input.prototype.shouldShowTouchControls(self) -- 288
	return self.driver:shouldShowTouchControls(self, self.stageVp) -- 289
end -- 288
function Input.prototype.markKeyboardActivity(self) -- 292
	if not self.target.supportsKbm then -- 292
		return -- 294
	end -- 294
	self.userInteracted = true -- 296
	if self.settings.modePref == "auto" then -- 296
		self:setInputMode("kbm") -- 298
	end -- 298
end -- 292
function Input.prototype.vibrate(self, seconds) -- 302
	self.driver:vibrate(seconds) -- 303
end -- 302
function Input.prototype.clearTransient(self, keepTouchToggles) -- 306
	if keepTouchToggles == nil then -- 306
		keepTouchToggles = false -- 306
	end -- 306
	self.driver:clearTransient(keepTouchToggles) -- 307
end -- 306
function Input.prototype.update(self, dt) -- 310
	if dt == nil then -- 310
		dt = 1 / 60 -- 310
	end -- 310
	self.driver:pollInto(self, dt) -- 311
end -- 310
function Input.prototype.applyKeyHeld(self, jump, crouch, cover, interact, aim, fire, flare, pause, retry, toggleView, tab) -- 315
	self.jump = edge(self.jump, jump) -- 328
	self.crouch = edge(self.crouch, crouch) -- 329
	self.cover = edge(self.cover, cover) -- 330
	self.interact = edge(self.interact, interact) -- 331
	self.aim = edge(self.aim, aim) -- 332
	self.fire = edge(self.fire, fire) -- 333
	self.flare = edge(self.flare, flare) -- 334
	self.pause = edge(self.pause, pause) -- 335
	self.retry = edge(self.retry, retry) -- 336
	self.toggleView = edge(self.toggleView, toggleView) -- 337
	self.tab = edge(self.tab, tab) -- 338
end -- 315
function Input.prototype.resetFrameSignals(self) -- 342
	self.artifactTogglePressed = false -- 343
	self.bottleCanceled = false -- 344
	self.touchZoneTap = "" -- 345
	self.muteTogglePressed = false -- 346
	self.fullscreenTogglePressed = false -- 347
	self.splashSkipPressed = false -- 348
	self.ledgerTogglePressed = false -- 349
	self.retryTapPressed = false -- 350
	self.uiWheelY = 0 -- 351
	self.navUp = false -- 353
	self.navDown = false -- 354
	self.navLeft = false -- 355
	self.navRight = false -- 356
	self.navConfirm = false -- 357
	self.navBack = false -- 358
	self.navPrevTab = false -- 359
	self.navNextTab = false -- 360
	self.reloadDirCol = 0 -- 362
	self.reloadDirRow = 0 -- 363
	self.reloadStepEdge = false -- 364
	self.reloadAutoStep = false -- 365
	self.reloadConfirm = false -- 366
	self.reloadReset = false -- 367
	self.craftConfirm = false -- 369
	self.craftCancel = false -- 370
	self.talentDelta = 0 -- 372
	self.talentConfirm = false -- 373
	self.retryHoldProgress = 0 -- 374
end -- 342
function Input.prototype.applyPickRoom(self, pick) -- 377
	if self.suppressPickRoomOnce then -- 377
		self.suppressPickRoomOnce = false -- 379
		self.pickRoom = 0 -- 380
	elseif pick ~= 0 and pick ~= self.lastPick then -- 380
		self.pickRoom = pick -- 382
	end -- 382
	self.lastPick = pick -- 384
end -- 377
function Input.prototype.consumePickRoom(self) -- 387
	self.pickRoom = 0 -- 388
	self.suppressPickRoomOnce = true -- 389
end -- 387
function Input.prototype.requestPickRoom(self, slot) -- 392
	if slot >= 1 and slot <= 3 then -- 392
		self.pickRoom = slot -- 394
	end -- 394
end -- 392
function Input.prototype.beginStep(self, first) -- 398
	if not first then -- 398
		self:clearEdges() -- 400
	end -- 400
end -- 398
function Input.prototype.endStep(self) -- 404
	self:clearEdges() -- 405
end -- 404
function Input.prototype.consumeEdges(self) -- 408
	self:clearEdges() -- 409
end -- 408
function Input.prototype.clearEdges(self) -- 412
	self.jump.pressed = false -- 413
	self.jump.released = false -- 414
	self.crouch.pressed = false -- 415
	self.crouch.released = false -- 416
	self.cover.pressed = false -- 417
	self.cover.released = false -- 418
	self.interact.pressed = false -- 419
	self.interact.released = false -- 420
	self.aim.pressed = false -- 421
	self.aim.released = false -- 422
	self.fire.pressed = false -- 423
	self.fire.released = false -- 424
	self.flare.pressed = false -- 425
	self.flare.released = false -- 426
	self.pause.pressed = false -- 427
	self.pause.released = false -- 428
	self.retry.pressed = false -- 429
	self.retry.released = false -- 430
	self.toggleView.pressed = false -- 431
	self.toggleView.released = false -- 432
	self.tab.pressed = false -- 433
	self.tab.released = false -- 434
end -- 412
return ____exports -- 412