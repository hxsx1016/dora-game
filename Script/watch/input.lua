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
	if held and not was then -- 43
		state.pressed = true -- 44
	end -- 44
	if not held and was then -- 46
		state.released = true -- 47
	end -- 47
	return state -- 49
end -- 40
____exports.Input = __TS__Class() -- 52
local Input = ____exports.Input -- 52
Input.name = "Input" -- 52
function Input.prototype.____constructor(self) -- 142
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
	self.retryHoldProgress = 0 -- 137
	self.lastPick = 0 -- 140
	self.target = getActiveTarget() -- 143
	if self.settings.modePref ~= "auto" and __TS__ArrayIndexOf(self.target.supportedModes, self.settings.modePref) < 0 then -- 144
		self.settings.modePref = "auto" -- 145
	end -- 145
	self.driver = self.target:createDriver(self.settings) -- 147
	self.stageVp = self.target:computeStageViewport(1280, 720, self.settings.aspectMode) -- 148
	self.gamepadLayout = self.settings.gamepadLayout -- 149
	self.inputMode = self.driver.defaultMode -- 150
	if self.settings.modePref ~= "auto" then -- 151
		self.inputMode = self.settings.modePref -- 152
	end -- 152
end -- 142
function Input.prototype.attach(self, parent, hooks) -- 156
	self.driver:attach(parent, hooks) -- 157
end -- 156
function Input.prototype.syncFrame(self, ctx) -- 160
	self.driver:syncFrame(ctx) -- 161
end -- 160
function Input.prototype.renderOverlay(self) -- 164
	self.driver:renderOverlay() -- 165
end -- 164
function Input.prototype.getKbmPoller(self) -- 168
	local ____temp_0 -- 169
	if self.driver.getKbmPoller ~= nil then -- 169
		____temp_0 = self.driver:getKbmPoller() -- 169
	else -- 169
		____temp_0 = nil -- 169
	end -- 169
	return ____temp_0 -- 169
end -- 168
function Input.prototype.getTouchRouter(self) -- 172
	local ____temp_1 -- 173
	if self.driver.getTouchRouter ~= nil then -- 173
		____temp_1 = self.driver:getTouchRouter() -- 173
	else -- 173
		____temp_1 = nil -- 173
	end -- 173
	return ____temp_1 -- 173
end -- 172
function Input.prototype.getGamepadRouter(self) -- 176
	local ____temp_2 -- 177
	if self.driver.getGamepadRouter ~= nil then -- 177
		____temp_2 = self.driver:getGamepadRouter() -- 177
	else -- 177
		____temp_2 = nil -- 177
	end -- 177
	return ____temp_2 -- 177
end -- 176
function Input.prototype.getTouchControls(self) -- 180
	local ____temp_3 -- 181
	if self.driver.getTouchControls ~= nil then -- 181
		____temp_3 = self.driver:getTouchControls() -- 181
	else -- 181
		____temp_3 = nil -- 181
	end -- 181
	return ____temp_3 -- 181
end -- 180
function Input.prototype.getTouchPauseAvoidUi(self) -- 185
	local ctrl = self:getTouchControls() -- 186
	if ctrl ~= nil and type(ctrl.getTopRightStageAvoidUi) == "function" then -- 187
		return ctrl:getTopRightStageAvoidUi() -- 188
	end -- 188
	return nil -- 190
end -- 185
function Input.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 193
	if self.driver.injectTouch ~= nil then -- 194
		self.driver:injectTouch( -- 195
			phase, -- 195
			id, -- 195
			x, -- 195
			y, -- 195
			fromMouse -- 195
		) -- 195
	end -- 195
end -- 193
function Input.prototype.injectMouseEvent(self, phase, x, y, button) -- 199
	if self.driver.injectMouseEvent ~= nil then -- 200
		self.driver:injectMouseEvent(phase, x, y, button) -- 201
	end -- 201
end -- 199
function Input.prototype.setGamepadSim(self, state) -- 205
	if self.driver.setGamepadSim ~= nil then -- 206
		self.driver:setGamepadSim(state) -- 207
	end -- 207
end -- 205
function Input.prototype.setStageViewport(self, vp) -- 211
	self.stageVp = vp -- 212
end -- 211
function Input.prototype.getStageViewport(self) -- 215
	return self.stageVp -- 216
end -- 215
function Input.prototype.isTouchMode(self) -- 219
	return self.inputMode == "touch" -- 220
end -- 219
function Input.prototype.isGamepadMode(self) -- 223
	return self.inputMode == "gamepad" -- 224
end -- 223
function Input.prototype.isKbmMode(self) -- 227
	return self.inputMode == "kbm" -- 228
end -- 227
function Input.prototype.isModeLocked(self) -- 231
	return self.settings.modePref ~= "auto" -- 232
end -- 231
function Input.prototype.setInputMode(self, mode) -- 235
	if __TS__ArrayIndexOf(self.target.supportedModes, mode) < 0 then -- 236
		return -- 237
	end -- 237
	if self.inputMode == mode then -- 239
		return -- 239
	end -- 239
	self.inputMode = mode -- 240
	if self.driver.onInputModeChanged ~= nil then -- 241
		self.driver:onInputModeChanged(mode) -- 242
	end -- 242
end -- 235
function Input.prototype.setModePref(self, pref) -- 246
	if __TS__ArrayIndexOf(self.target.modePrefOrder, pref) < 0 then -- 247
		return -- 248
	end -- 248
	self.settings.modePref = pref -- 250
	if pref ~= "auto" then -- 251
		self:setInputMode(pref) -- 252
	end -- 252
	if self.driver.onInputModeChanged ~= nil then -- 255
		self.driver:onInputModeChanged(self.inputMode) -- 256
	end -- 256
	saveControlSettings(self.settings) -- 258
end -- 246
function Input.prototype.toggleModeLock(self) -- 262
	if self.settings.modePref == "auto" then -- 263
		local targetMode = __TS__ArrayIndexOf(self.target.supportedModes, self.inputMode) >= 0 and self.inputMode or self.target.defaultInputMode -- 264
		self:setModePref(targetMode) -- 267
		return true -- 268
	end -- 268
	self:setModePref("auto") -- 270
	return false -- 271
end -- 262
function Input.prototype.cycleLockedMode(self, delta) -- 275
	if delta == nil then -- 275
		delta = 1 -- 275
	end -- 275
	local modes = self.target.supportedModes -- 276
	if #modes <= 1 then -- 277
		return modes[1] or self.inputMode -- 278
	end -- 278
	local cur = self.settings.modePref ~= "auto" and self.settings.modePref or self.inputMode -- 280
	local idx = __TS__ArrayIndexOf(modes, cur) -- 281
	local base = idx >= 0 and idx or 0 -- 282
	local len = #modes -- 283
	local next = modes[(base + delta + len) % len + 1] -- 284
	self:setModePref(next) -- 285
	return next -- 286
end -- 275
function Input.prototype.cycleModePref(self, delta) -- 289
	if delta == nil then -- 289
		delta = 1 -- 289
	end -- 289
	local order = self.target.modePrefOrder -- 290
	if #order <= 1 then -- 291
		return order[1] or self.inputMode -- 292
	end -- 292
	local next = nextPrefInList(self.settings.modePref, order, delta) -- 294
	self:setModePref(next) -- 295
	return next -- 296
end -- 289
function Input.prototype.shouldShowTouchControls(self) -- 299
	return self.driver:shouldShowTouchControls(self, self.stageVp) -- 300
end -- 299
function Input.prototype.markKeyboardActivity(self) -- 303
	if not self.target.supportsKbm then -- 304
		return -- 305
	end -- 305
	self.userInteracted = true -- 307
	self.kbmActivitySeq = self.kbmActivitySeq + 1 -- 308
	if self.settings.modePref == "auto" then -- 309
		self:setInputMode("kbm") -- 310
	end -- 310
end -- 303
function Input.prototype.vibrate(self, seconds) -- 314
	self.driver:vibrate(seconds) -- 315
end -- 314
function Input.prototype.clearTransient(self, keepTouchToggles) -- 318
	if keepTouchToggles == nil then -- 318
		keepTouchToggles = false -- 318
	end -- 318
	self.driver:clearTransient(keepTouchToggles) -- 319
end -- 318
function Input.prototype.update(self, dt) -- 322
	if dt == nil then -- 322
		dt = 1 / 60 -- 322
	end -- 322
	self.driver:pollInto(self, dt) -- 323
end -- 322
function Input.prototype.applyKeyHeld(self, jump, crouch, cover, interact, aim, fire, flare, pause, retry, toggleView, tab) -- 327
	self.jump = edge(self.jump, jump) -- 340
	self.crouch = edge(self.crouch, crouch) -- 341
	self.cover = edge(self.cover, cover) -- 342
	self.interact = edge(self.interact, interact) -- 343
	self.aim = edge(self.aim, aim) -- 344
	self.fire = edge(self.fire, fire) -- 345
	self.flare = edge(self.flare, flare) -- 346
	self.pause = edge(self.pause, pause) -- 347
	self.retry = edge(self.retry, retry) -- 348
	self.toggleView = edge(self.toggleView, toggleView) -- 349
	self.tab = edge(self.tab, tab) -- 350
end -- 327
function Input.prototype.resetFrameSignals(self) -- 354
	self.artifactTogglePressed = false -- 355
	self.bottleCanceled = false -- 356
	self.touchZoneTap = "" -- 357
	self.muteTogglePressed = false -- 358
	self.fullscreenTogglePressed = false -- 359
	self.splashSkipPressed = false -- 360
	self.ledgerTogglePressed = false -- 361
	self.retryTapPressed = false -- 362
	self.uiWheelY = 0 -- 363
	self.navUp = false -- 365
	self.navDown = false -- 366
	self.navLeft = false -- 367
	self.navRight = false -- 368
	self.navConfirm = false -- 369
	self.navBack = false -- 370
	self.navPrevTab = false -- 371
	self.navNextTab = false -- 372
	self.reloadDirCol = 0 -- 374
	self.reloadDirRow = 0 -- 375
	self.reloadStepEdge = false -- 376
	self.reloadAutoStep = false -- 377
	self.reloadConfirm = false -- 378
	self.reloadReset = false -- 379
	self.craftConfirm = false -- 381
	self.craftCancel = false -- 382
	self.talentDelta = 0 -- 384
	self.talentConfirm = false -- 385
	self.retryHoldProgress = 0 -- 386
end -- 354
function Input.prototype.applyPickRoom(self, pick) -- 389
	if self.suppressPickRoomOnce then -- 390
		self.suppressPickRoomOnce = false -- 391
		self.pickRoom = 0 -- 392
	elseif pick ~= 0 and pick ~= self.lastPick then -- 393
		self.pickRoom = pick -- 394
	end -- 394
	self.lastPick = pick -- 396
end -- 389
function Input.prototype.consumePickRoom(self) -- 399
	self.pickRoom = 0 -- 400
	self.suppressPickRoomOnce = true -- 401
end -- 399
function Input.prototype.requestPickRoom(self, slot) -- 404
	if slot >= 1 and slot <= 3 then -- 405
		self.pickRoom = slot -- 406
	end -- 406
end -- 404
function Input.prototype.beginStep(self, first) -- 410
	if not first then -- 411
		self:clearEdges() -- 412
	end -- 412
end -- 410
function Input.prototype.endStep(self) -- 416
	self:clearEdges() -- 417
end -- 416
function Input.prototype.consumeEdges(self) -- 420
	self:clearEdges() -- 421
end -- 420
function Input.prototype.clearEdges(self) -- 424
	self.jump.pressed = false -- 425
	self.jump.released = false -- 426
	self.crouch.pressed = false -- 427
	self.crouch.released = false -- 428
	self.cover.pressed = false -- 429
	self.cover.released = false -- 430
	self.interact.pressed = false -- 431
	self.interact.released = false -- 432
	self.aim.pressed = false -- 433
	self.aim.released = false -- 434
	self.fire.pressed = false -- 435
	self.fire.released = false -- 436
	self.flare.pressed = false -- 437
	self.flare.released = false -- 438
	self.pause.pressed = false -- 439
	self.pause.released = false -- 440
	self.retry.pressed = false -- 441
	self.retry.released = false -- 442
	self.toggleView.pressed = false -- 443
	self.toggleView.released = false -- 444
	self.tab.pressed = false -- 445
	self.tab.released = false -- 446
end -- 424
return ____exports -- 424
