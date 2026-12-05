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
	if not self.settings.aspectModeExplicit then -- 141
		local defaultAspectMode = self.target:getPlatformCaps().defaultAspectMode -- 145
		if self.settings.aspectMode ~= defaultAspectMode then -- 145
			self.settings.aspectMode = defaultAspectMode -- 147
		end -- 147
	end -- 147
	if self.settings.modePref ~= "auto" and __TS__ArrayIndexOf(self.target.supportedModes, self.settings.modePref) < 0 then -- 147
		self.settings.modePref = "auto" -- 151
	end -- 151
	self.driver = self.target:createDriver(self.settings) -- 153
	self.stageVp = self.target:computeStageViewport(1280, 720, self.settings.aspectMode) -- 154
	self.gamepadLayout = self.settings.gamepadLayout -- 155
	self.inputMode = self.driver.defaultMode -- 156
	if self.settings.modePref ~= "auto" then -- 156
		self.inputMode = self.settings.modePref -- 158
	end -- 158
end -- 140
function Input.prototype.attach(self, parent, hooks) -- 162
	self.driver:attach(parent, hooks) -- 163
end -- 162
function Input.prototype.syncFrame(self, ctx) -- 166
	self.driver:syncFrame(ctx) -- 167
end -- 166
function Input.prototype.renderOverlay(self) -- 170
	self.driver:renderOverlay() -- 171
end -- 170
function Input.prototype.getKbmPoller(self) -- 174
	local ____temp_0 -- 175
	if self.driver.getKbmPoller ~= nil then -- 175
		____temp_0 = self.driver:getKbmPoller() -- 175
	else -- 175
		____temp_0 = nil -- 175
	end -- 175
	return ____temp_0 -- 175
end -- 174
function Input.prototype.getTouchRouter(self) -- 178
	local ____temp_1 -- 179
	if self.driver.getTouchRouter ~= nil then -- 179
		____temp_1 = self.driver:getTouchRouter() -- 179
	else -- 179
		____temp_1 = nil -- 179
	end -- 179
	return ____temp_1 -- 179
end -- 178
function Input.prototype.getGamepadRouter(self) -- 182
	local ____temp_2 -- 183
	if self.driver.getGamepadRouter ~= nil then -- 183
		____temp_2 = self.driver:getGamepadRouter() -- 183
	else -- 183
		____temp_2 = nil -- 183
	end -- 183
	return ____temp_2 -- 183
end -- 182
function Input.prototype.getTouchControls(self) -- 186
	local ____temp_3 -- 187
	if self.driver.getTouchControls ~= nil then -- 187
		____temp_3 = self.driver:getTouchControls() -- 187
	else -- 187
		____temp_3 = nil -- 187
	end -- 187
	return ____temp_3 -- 187
end -- 186
function Input.prototype.getTouchPauseAvoidUi(self) -- 191
	local ctrl = self:getTouchControls() -- 192
	if ctrl ~= nil and type(ctrl.getTopRightStageAvoidUi) == "function" then -- 192
		return ctrl:getTopRightStageAvoidUi() -- 194
	end -- 194
	return nil -- 196
end -- 191
function Input.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 199
	if self.driver.injectTouch ~= nil then -- 199
		self.driver:injectTouch( -- 201
			phase, -- 201
			id, -- 201
			x, -- 201
			y, -- 201
			fromMouse -- 201
		) -- 201
	end -- 201
end -- 199
function Input.prototype.injectMouseEvent(self, phase, x, y, button) -- 205
	if self.driver.injectMouseEvent ~= nil then -- 205
		self.driver:injectMouseEvent(phase, x, y, button) -- 207
	end -- 207
end -- 205
function Input.prototype.setGamepadSim(self, state) -- 211
	if self.driver.setGamepadSim ~= nil then -- 211
		self.driver:setGamepadSim(state) -- 213
	end -- 213
end -- 211
function Input.prototype.setStageViewport(self, vp) -- 217
	self.stageVp = vp -- 218
end -- 217
function Input.prototype.getStageViewport(self) -- 221
	return self.stageVp -- 222
end -- 221
function Input.prototype.isTouchMode(self) -- 225
	return self.inputMode == "touch" -- 226
end -- 225
function Input.prototype.isGamepadMode(self) -- 229
	return self.inputMode == "gamepad" -- 230
end -- 229
function Input.prototype.isKbmMode(self) -- 233
	return self.inputMode == "kbm" -- 234
end -- 233
function Input.prototype.isModeLocked(self) -- 237
	return self.settings.modePref ~= "auto" -- 238
end -- 237
function Input.prototype.setInputMode(self, mode) -- 241
	if __TS__ArrayIndexOf(self.target.supportedModes, mode) < 0 then -- 241
		return -- 243
	end -- 243
	if self.inputMode == mode then -- 243
		return -- 245
	end -- 245
	self.inputMode = mode -- 246
	if self.driver.onInputModeChanged ~= nil then -- 246
		self.driver:onInputModeChanged(mode) -- 248
	end -- 248
end -- 241
function Input.prototype.setModePref(self, pref) -- 252
	if __TS__ArrayIndexOf(self.target.modePrefOrder, pref) < 0 then -- 252
		return -- 254
	end -- 254
	self.settings.modePref = pref -- 256
	if pref ~= "auto" then -- 256
		self:setInputMode(pref) -- 258
	end -- 258
	if self.driver.onInputModeChanged ~= nil then -- 258
		self.driver:onInputModeChanged(self.inputMode) -- 262
	end -- 262
	saveControlSettings(self.settings) -- 264
end -- 252
function Input.prototype.toggleModeLock(self) -- 268
	if self.settings.modePref == "auto" then -- 268
		local targetMode = __TS__ArrayIndexOf(self.target.supportedModes, self.inputMode) >= 0 and self.inputMode or self.target.defaultInputMode -- 270
		self:setModePref(targetMode) -- 273
		return true -- 274
	end -- 274
	self:setModePref("auto") -- 276
	return false -- 277
end -- 268
function Input.prototype.cycleLockedMode(self, delta) -- 281
	if delta == nil then -- 281
		delta = 1 -- 281
	end -- 281
	local modes = self.target.supportedModes -- 282
	if #modes <= 1 then -- 282
		return modes[1] or self.inputMode -- 284
	end -- 284
	local cur = self.settings.modePref ~= "auto" and self.settings.modePref or self.inputMode -- 286
	local idx = __TS__ArrayIndexOf(modes, cur) -- 287
	local base = idx >= 0 and idx or 0 -- 288
	local len = #modes -- 289
	local next = modes[(base + delta + len) % len + 1] -- 290
	self:setModePref(next) -- 291
	return next -- 292
end -- 281
function Input.prototype.cycleModePref(self, delta) -- 295
	if delta == nil then -- 295
		delta = 1 -- 295
	end -- 295
	local order = self.target.modePrefOrder -- 296
	if #order <= 1 then -- 296
		return order[1] or self.inputMode -- 298
	end -- 298
	local next = nextPrefInList(self.settings.modePref, order, delta) -- 300
	self:setModePref(next) -- 301
	return next -- 302
end -- 295
function Input.prototype.shouldShowTouchControls(self) -- 305
	return self.driver:shouldShowTouchControls(self, self.stageVp) -- 306
end -- 305
function Input.prototype.markKeyboardActivity(self) -- 309
	if not self.target.supportsKbm then -- 309
		return -- 311
	end -- 311
	self.userInteracted = true -- 313
	if self.settings.modePref == "auto" then -- 313
		self:setInputMode("kbm") -- 315
	end -- 315
end -- 309
function Input.prototype.vibrate(self, seconds) -- 319
	self.driver:vibrate(seconds) -- 320
end -- 319
function Input.prototype.clearTransient(self, keepTouchToggles) -- 323
	if keepTouchToggles == nil then -- 323
		keepTouchToggles = false -- 323
	end -- 323
	self.driver:clearTransient(keepTouchToggles) -- 324
end -- 323
function Input.prototype.update(self, dt) -- 327
	if dt == nil then -- 327
		dt = 1 / 60 -- 327
	end -- 327
	self.driver:pollInto(self, dt) -- 328
end -- 327
function Input.prototype.applyKeyHeld(self, jump, crouch, cover, interact, aim, fire, flare, pause, retry, toggleView, tab) -- 332
	self.jump = edge(self.jump, jump) -- 345
	self.crouch = edge(self.crouch, crouch) -- 346
	self.cover = edge(self.cover, cover) -- 347
	self.interact = edge(self.interact, interact) -- 348
	self.aim = edge(self.aim, aim) -- 349
	self.fire = edge(self.fire, fire) -- 350
	self.flare = edge(self.flare, flare) -- 351
	self.pause = edge(self.pause, pause) -- 352
	self.retry = edge(self.retry, retry) -- 353
	self.toggleView = edge(self.toggleView, toggleView) -- 354
	self.tab = edge(self.tab, tab) -- 355
end -- 332
function Input.prototype.resetFrameSignals(self) -- 359
	self.artifactTogglePressed = false -- 360
	self.bottleCanceled = false -- 361
	self.touchZoneTap = "" -- 362
	self.muteTogglePressed = false -- 363
	self.fullscreenTogglePressed = false -- 364
	self.splashSkipPressed = false -- 365
	self.ledgerTogglePressed = false -- 366
	self.retryTapPressed = false -- 367
	self.uiWheelY = 0 -- 368
	self.navUp = false -- 370
	self.navDown = false -- 371
	self.navLeft = false -- 372
	self.navRight = false -- 373
	self.navConfirm = false -- 374
	self.navBack = false -- 375
	self.navPrevTab = false -- 376
	self.navNextTab = false -- 377
	self.reloadDirCol = 0 -- 379
	self.reloadDirRow = 0 -- 380
	self.reloadStepEdge = false -- 381
	self.reloadAutoStep = false -- 382
	self.reloadConfirm = false -- 383
	self.reloadReset = false -- 384
	self.craftConfirm = false -- 386
	self.craftCancel = false -- 387
	self.talentDelta = 0 -- 389
	self.talentConfirm = false -- 390
	self.retryHoldProgress = 0 -- 391
end -- 359
function Input.prototype.applyPickRoom(self, pick) -- 394
	if self.suppressPickRoomOnce then -- 394
		self.suppressPickRoomOnce = false -- 396
		self.pickRoom = 0 -- 397
	elseif pick ~= 0 and pick ~= self.lastPick then -- 397
		self.pickRoom = pick -- 399
	end -- 399
	self.lastPick = pick -- 401
end -- 394
function Input.prototype.consumePickRoom(self) -- 404
	self.pickRoom = 0 -- 405
	self.suppressPickRoomOnce = true -- 406
end -- 404
function Input.prototype.requestPickRoom(self, slot) -- 409
	if slot >= 1 and slot <= 3 then -- 409
		self.pickRoom = slot -- 411
	end -- 411
end -- 409
function Input.prototype.beginStep(self, first) -- 415
	if not first then -- 415
		self:clearEdges() -- 417
	end -- 417
end -- 415
function Input.prototype.endStep(self) -- 421
	self:clearEdges() -- 422
end -- 421
function Input.prototype.consumeEdges(self) -- 425
	self:clearEdges() -- 426
end -- 425
function Input.prototype.clearEdges(self) -- 429
	self.jump.pressed = false -- 430
	self.jump.released = false -- 431
	self.crouch.pressed = false -- 432
	self.crouch.released = false -- 433
	self.cover.pressed = false -- 434
	self.cover.released = false -- 435
	self.interact.pressed = false -- 436
	self.interact.released = false -- 437
	self.aim.pressed = false -- 438
	self.aim.released = false -- 439
	self.fire.pressed = false -- 440
	self.fire.released = false -- 441
	self.flare.pressed = false -- 442
	self.flare.released = false -- 443
	self.pause.pressed = false -- 444
	self.pause.released = false -- 445
	self.retry.pressed = false -- 446
	self.retry.released = false -- 447
	self.toggleView.pressed = false -- 448
	self.toggleView.released = false -- 449
	self.tab.pressed = false -- 450
	self.tab.released = false -- 451
end -- 429
return ____exports -- 429
