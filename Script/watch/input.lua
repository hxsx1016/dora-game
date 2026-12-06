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
function Input.prototype.____constructor(self) -- 143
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
	self.kbmActivitySeq = 0 -- 97
	self.frameInteractPressed = false -- 99
	self.suppressPickRoomOnce = false -- 100
	self.artifactTogglePressed = false -- 102
	self.bottleCanceled = false -- 103
	self.touchZoneTap = "" -- 104
	self.muteTogglePressed = false -- 105
	self.fullscreenTogglePressed = false -- 106
	self.splashSkipPressed = false -- 107
	self.ledgerTogglePressed = false -- 108
	self.retryTapPressed = false -- 109
	self.navUp = false -- 111
	self.navDown = false -- 112
	self.navLeft = false -- 113
	self.navRight = false -- 114
	self.navConfirm = false -- 115
	self.navBack = false -- 116
	self.navPrevTab = false -- 117
	self.navNextTab = false -- 118
	self.reloadDirCol = 0 -- 121
	self.reloadDirRow = 0 -- 122
	self.reloadStepEdge = false -- 123
	self.reloadAutoStep = false -- 124
	self.reloadConfirm = false -- 125
	self.reloadReset = false -- 126
	self.craftConfirm = false -- 129
	self.craftCancel = false -- 130
	self.talentDelta = 0 -- 133
	self.talentConfirm = false -- 134
	self.talentToggle = false -- 135
	self.retryHoldProgress = 0 -- 138
	self.lastPick = 0 -- 141
	self.target = getActiveTarget() -- 144
	if not self.settings.aspectModeExplicit then -- 144
		local defaultAspectMode = self.target:getPlatformCaps().defaultAspectMode -- 148
		if self.settings.aspectMode ~= defaultAspectMode then -- 148
			self.settings.aspectMode = defaultAspectMode -- 150
		end -- 150
	end -- 150
	if self.settings.modePref ~= "auto" and __TS__ArrayIndexOf(self.target.supportedModes, self.settings.modePref) < 0 then -- 150
		self.settings.modePref = "auto" -- 154
	end -- 154
	self.driver = self.target:createDriver(self.settings) -- 156
	self.stageVp = self.target:computeStageViewport(1280, 720, self.settings.aspectMode) -- 157
	self.gamepadLayout = self.settings.gamepadLayout -- 158
	self.inputMode = self.driver.defaultMode -- 159
	if self.settings.modePref ~= "auto" then -- 159
		self.inputMode = self.settings.modePref -- 161
	end -- 161
end -- 143
function Input.prototype.attach(self, parent, hooks) -- 165
	self.driver:attach(parent, hooks) -- 166
end -- 165
function Input.prototype.syncFrame(self, ctx) -- 169
	self.driver:syncFrame(ctx) -- 170
end -- 169
function Input.prototype.renderOverlay(self) -- 173
	self.driver:renderOverlay() -- 174
end -- 173
function Input.prototype.getKbmPoller(self) -- 177
	local ____temp_0 -- 178
	if self.driver.getKbmPoller ~= nil then -- 178
		____temp_0 = self.driver:getKbmPoller() -- 178
	else -- 178
		____temp_0 = nil -- 178
	end -- 178
	return ____temp_0 -- 178
end -- 177
function Input.prototype.getTouchRouter(self) -- 181
	local ____temp_1 -- 182
	if self.driver.getTouchRouter ~= nil then -- 182
		____temp_1 = self.driver:getTouchRouter() -- 182
	else -- 182
		____temp_1 = nil -- 182
	end -- 182
	return ____temp_1 -- 182
end -- 181
function Input.prototype.getGamepadRouter(self) -- 185
	local ____temp_2 -- 186
	if self.driver.getGamepadRouter ~= nil then -- 186
		____temp_2 = self.driver:getGamepadRouter() -- 186
	else -- 186
		____temp_2 = nil -- 186
	end -- 186
	return ____temp_2 -- 186
end -- 185
function Input.prototype.getTouchControls(self) -- 189
	local ____temp_3 -- 190
	if self.driver.getTouchControls ~= nil then -- 190
		____temp_3 = self.driver:getTouchControls() -- 190
	else -- 190
		____temp_3 = nil -- 190
	end -- 190
	return ____temp_3 -- 190
end -- 189
function Input.prototype.getTouchPauseAvoidUi(self) -- 194
	local ctrl = self:getTouchControls() -- 195
	if ctrl ~= nil and type(ctrl.getTopRightStageAvoidUi) == "function" then -- 195
		return ctrl:getTopRightStageAvoidUi() -- 197
	end -- 197
	return nil -- 199
end -- 194
function Input.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 202
	if self.driver.injectTouch ~= nil then -- 202
		self.driver:injectTouch( -- 204
			phase, -- 204
			id, -- 204
			x, -- 204
			y, -- 204
			fromMouse -- 204
		) -- 204
	end -- 204
end -- 202
function Input.prototype.injectMouseEvent(self, phase, x, y, button) -- 208
	if self.driver.injectMouseEvent ~= nil then -- 208
		self.driver:injectMouseEvent(phase, x, y, button) -- 210
	end -- 210
end -- 208
function Input.prototype.setGamepadSim(self, state) -- 214
	if self.driver.setGamepadSim ~= nil then -- 214
		self.driver:setGamepadSim(state) -- 216
	end -- 216
end -- 214
function Input.prototype.setStageViewport(self, vp) -- 220
	self.stageVp = vp -- 221
end -- 220
function Input.prototype.getStageViewport(self) -- 224
	return self.stageVp -- 225
end -- 224
function Input.prototype.isTouchMode(self) -- 228
	return self.inputMode == "touch" -- 229
end -- 228
function Input.prototype.isGamepadMode(self) -- 232
	return self.inputMode == "gamepad" -- 233
end -- 232
function Input.prototype.isKbmMode(self) -- 236
	return self.inputMode == "kbm" -- 237
end -- 236
function Input.prototype.isModeLocked(self) -- 240
	return self.settings.modePref ~= "auto" -- 241
end -- 240
function Input.prototype.setInputMode(self, mode) -- 244
	if __TS__ArrayIndexOf(self.target.supportedModes, mode) < 0 then -- 244
		return -- 246
	end -- 246
	if self.inputMode == mode then -- 246
		return -- 248
	end -- 248
	self.inputMode = mode -- 249
	if self.driver.onInputModeChanged ~= nil then -- 249
		self.driver:onInputModeChanged(mode) -- 251
	end -- 251
end -- 244
function Input.prototype.setModePref(self, pref) -- 255
	if __TS__ArrayIndexOf(self.target.modePrefOrder, pref) < 0 then -- 255
		return -- 257
	end -- 257
	self.settings.modePref = pref -- 259
	if pref ~= "auto" then -- 259
		self:setInputMode(pref) -- 261
	end -- 261
	if self.driver.onInputModeChanged ~= nil then -- 261
		self.driver:onInputModeChanged(self.inputMode) -- 265
	end -- 265
	saveControlSettings(self.settings) -- 267
end -- 255
function Input.prototype.toggleModeLock(self) -- 271
	if self.settings.modePref == "auto" then -- 271
		local targetMode = __TS__ArrayIndexOf(self.target.supportedModes, self.inputMode) >= 0 and self.inputMode or self.target.defaultInputMode -- 273
		self:setModePref(targetMode) -- 276
		return true -- 277
	end -- 277
	self:setModePref("auto") -- 279
	return false -- 280
end -- 271
function Input.prototype.cycleLockedMode(self, delta) -- 284
	if delta == nil then -- 284
		delta = 1 -- 284
	end -- 284
	local modes = self.target.supportedModes -- 285
	if #modes <= 1 then -- 285
		return modes[1] or self.inputMode -- 287
	end -- 287
	local cur = self.settings.modePref ~= "auto" and self.settings.modePref or self.inputMode -- 289
	local idx = __TS__ArrayIndexOf(modes, cur) -- 290
	local base = idx >= 0 and idx or 0 -- 291
	local len = #modes -- 292
	local next = modes[(base + delta + len) % len + 1] -- 293
	self:setModePref(next) -- 294
	return next -- 295
end -- 284
function Input.prototype.cycleModePref(self, delta) -- 298
	if delta == nil then -- 298
		delta = 1 -- 298
	end -- 298
	local order = self.target.modePrefOrder -- 299
	if #order <= 1 then -- 299
		return order[1] or self.inputMode -- 301
	end -- 301
	local next = nextPrefInList(self.settings.modePref, order, delta) -- 303
	self:setModePref(next) -- 304
	return next -- 305
end -- 298
function Input.prototype.shouldShowTouchControls(self) -- 308
	return self.driver:shouldShowTouchControls(self, self.stageVp) -- 309
end -- 308
function Input.prototype.markKeyboardActivity(self) -- 312
	if not self.target.supportsKbm then -- 312
		return -- 314
	end -- 314
	self.userInteracted = true -- 316
	self.kbmActivitySeq = self.kbmActivitySeq + 1 -- 317
	if self.settings.modePref == "auto" then -- 317
		self:setInputMode("kbm") -- 319
	end -- 319
end -- 312
function Input.prototype.vibrate(self, seconds) -- 323
	self.driver:vibrate(seconds) -- 324
end -- 323
function Input.prototype.clearTransient(self, keepTouchToggles) -- 327
	if keepTouchToggles == nil then -- 327
		keepTouchToggles = false -- 327
	end -- 327
	self.driver:clearTransient(keepTouchToggles) -- 328
end -- 327
function Input.prototype.update(self, dt) -- 331
	if dt == nil then -- 331
		dt = 1 / 60 -- 331
	end -- 331
	self.driver:pollInto(self, dt) -- 332
end -- 331
function Input.prototype.applyKeyHeld(self, jump, crouch, cover, interact, aim, fire, flare, pause, retry, toggleView, tab) -- 336
	self.jump = edge(self.jump, jump) -- 349
	self.crouch = edge(self.crouch, crouch) -- 350
	self.cover = edge(self.cover, cover) -- 351
	self.interact = edge(self.interact, interact) -- 352
	self.aim = edge(self.aim, aim) -- 353
	self.fire = edge(self.fire, fire) -- 354
	self.flare = edge(self.flare, flare) -- 355
	self.pause = edge(self.pause, pause) -- 356
	self.retry = edge(self.retry, retry) -- 357
	self.toggleView = edge(self.toggleView, toggleView) -- 358
	self.tab = edge(self.tab, tab) -- 359
end -- 336
function Input.prototype.resetFrameSignals(self) -- 363
	self.artifactTogglePressed = false -- 364
	self.bottleCanceled = false -- 365
	self.touchZoneTap = "" -- 366
	self.muteTogglePressed = false -- 367
	self.fullscreenTogglePressed = false -- 368
	self.splashSkipPressed = false -- 369
	self.ledgerTogglePressed = false -- 370
	self.retryTapPressed = false -- 371
	self.uiWheelY = 0 -- 372
	self.navUp = false -- 374
	self.navDown = false -- 375
	self.navLeft = false -- 376
	self.navRight = false -- 377
	self.navConfirm = false -- 378
	self.navBack = false -- 379
	self.navPrevTab = false -- 380
	self.navNextTab = false -- 381
	self.reloadDirCol = 0 -- 383
	self.reloadDirRow = 0 -- 384
	self.reloadStepEdge = false -- 385
	self.reloadAutoStep = false -- 386
	self.reloadConfirm = false -- 387
	self.reloadReset = false -- 388
	self.craftConfirm = false -- 390
	self.craftCancel = false -- 391
	self.talentDelta = 0 -- 393
	self.talentConfirm = false -- 394
	self.talentToggle = false -- 395
	self.retryHoldProgress = 0 -- 396
end -- 363
function Input.prototype.applyPickRoom(self, pick) -- 399
	if self.suppressPickRoomOnce then -- 399
		self.suppressPickRoomOnce = false -- 401
		self.pickRoom = 0 -- 402
	elseif pick ~= 0 and pick ~= self.lastPick then -- 402
		self.pickRoom = pick -- 404
	end -- 404
	self.lastPick = pick -- 406
end -- 399
function Input.prototype.consumePickRoom(self) -- 409
	self.pickRoom = 0 -- 410
	self.suppressPickRoomOnce = true -- 411
end -- 409
function Input.prototype.requestPickRoom(self, slot) -- 414
	if slot >= 1 and slot <= 3 then -- 414
		self.pickRoom = slot -- 416
	end -- 416
end -- 414
function Input.prototype.beginStep(self, first) -- 420
	if not first then -- 420
		self:clearEdges() -- 422
	end -- 422
end -- 420
function Input.prototype.endStep(self) -- 426
	self:clearEdges() -- 427
end -- 426
function Input.prototype.consumeEdges(self) -- 430
	self:clearEdges() -- 431
end -- 430
function Input.prototype.clearEdges(self) -- 434
	self.jump.pressed = false -- 435
	self.jump.released = false -- 436
	self.crouch.pressed = false -- 437
	self.crouch.released = false -- 438
	self.cover.pressed = false -- 439
	self.cover.released = false -- 440
	self.interact.pressed = false -- 441
	self.interact.released = false -- 442
	self.aim.pressed = false -- 443
	self.aim.released = false -- 444
	self.fire.pressed = false -- 445
	self.fire.released = false -- 446
	self.flare.pressed = false -- 447
	self.flare.released = false -- 448
	self.pause.pressed = false -- 449
	self.pause.released = false -- 450
	self.retry.pressed = false -- 451
	self.retry.released = false -- 452
	self.toggleView.pressed = false -- 453
	self.toggleView.released = false -- 454
	self.tab.pressed = false -- 455
	self.tab.released = false -- 456
end -- 434
return ____exports -- 434
