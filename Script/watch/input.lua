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
	if self.settings.modePref ~= "auto" and __TS__ArrayIndexOf(self.target.supportedModes, self.settings.modePref) < 0 then -- 145
		self.settings.modePref = "auto" -- 146
	end -- 146
	self.driver = self.target:createDriver(self.settings) -- 148
	self.stageVp = self.target:computeStageViewport(1280, 720, self.settings.aspectMode) -- 149
	self.gamepadLayout = self.settings.gamepadLayout -- 150
	self.inputMode = self.driver.defaultMode -- 151
	if self.settings.modePref ~= "auto" then -- 152
		self.inputMode = self.settings.modePref -- 153
	end -- 153
end -- 143
function Input.prototype.attach(self, parent, hooks) -- 157
	self.driver:attach(parent, hooks) -- 158
end -- 157
function Input.prototype.syncFrame(self, ctx) -- 161
	self.driver:syncFrame(ctx) -- 162
end -- 161
function Input.prototype.renderOverlay(self) -- 165
	self.driver:renderOverlay() -- 166
end -- 165
function Input.prototype.getKbmPoller(self) -- 169
	local ____temp_0 -- 170
	if self.driver.getKbmPoller ~= nil then -- 170
		____temp_0 = self.driver:getKbmPoller() -- 170
	else -- 170
		____temp_0 = nil -- 170
	end -- 170
	return ____temp_0 -- 170
end -- 169
function Input.prototype.getTouchRouter(self) -- 173
	local ____temp_1 -- 174
	if self.driver.getTouchRouter ~= nil then -- 174
		____temp_1 = self.driver:getTouchRouter() -- 174
	else -- 174
		____temp_1 = nil -- 174
	end -- 174
	return ____temp_1 -- 174
end -- 173
function Input.prototype.getGamepadRouter(self) -- 177
	local ____temp_2 -- 178
	if self.driver.getGamepadRouter ~= nil then -- 178
		____temp_2 = self.driver:getGamepadRouter() -- 178
	else -- 178
		____temp_2 = nil -- 178
	end -- 178
	return ____temp_2 -- 178
end -- 177
function Input.prototype.getTouchControls(self) -- 181
	local ____temp_3 -- 182
	if self.driver.getTouchControls ~= nil then -- 182
		____temp_3 = self.driver:getTouchControls() -- 182
	else -- 182
		____temp_3 = nil -- 182
	end -- 182
	return ____temp_3 -- 182
end -- 181
function Input.prototype.getTouchPauseAvoidUi(self) -- 186
	local ctrl = self:getTouchControls() -- 187
	if ctrl ~= nil and type(ctrl.getTopRightStageAvoidUi) == "function" then -- 188
		return ctrl:getTopRightStageAvoidUi() -- 189
	end -- 189
	return nil -- 191
end -- 186
function Input.prototype.injectTouch(self, phase, id, x, y, fromMouse) -- 194
	if self.driver.injectTouch ~= nil then -- 195
		self.driver:injectTouch( -- 196
			phase, -- 196
			id, -- 196
			x, -- 196
			y, -- 196
			fromMouse -- 196
		) -- 196
	end -- 196
end -- 194
function Input.prototype.injectMouseEvent(self, phase, x, y, button) -- 200
	if self.driver.injectMouseEvent ~= nil then -- 201
		self.driver:injectMouseEvent(phase, x, y, button) -- 202
	end -- 202
end -- 200
function Input.prototype.setGamepadSim(self, state) -- 206
	if self.driver.setGamepadSim ~= nil then -- 207
		self.driver:setGamepadSim(state) -- 208
	end -- 208
end -- 206
function Input.prototype.setStageViewport(self, vp) -- 212
	self.stageVp = vp -- 213
end -- 212
function Input.prototype.getStageViewport(self) -- 216
	return self.stageVp -- 217
end -- 216
function Input.prototype.isTouchMode(self) -- 220
	return self.inputMode == "touch" -- 221
end -- 220
function Input.prototype.isGamepadMode(self) -- 224
	return self.inputMode == "gamepad" -- 225
end -- 224
function Input.prototype.isKbmMode(self) -- 228
	return self.inputMode == "kbm" -- 229
end -- 228
function Input.prototype.isModeLocked(self) -- 232
	return self.settings.modePref ~= "auto" -- 233
end -- 232
function Input.prototype.setInputMode(self, mode) -- 236
	if __TS__ArrayIndexOf(self.target.supportedModes, mode) < 0 then -- 237
		return -- 238
	end -- 238
	if self.inputMode == mode then -- 240
		return -- 240
	end -- 240
	self.inputMode = mode -- 241
	if self.driver.onInputModeChanged ~= nil then -- 242
		self.driver:onInputModeChanged(mode) -- 243
	end -- 243
end -- 236
function Input.prototype.setModePref(self, pref) -- 247
	if __TS__ArrayIndexOf(self.target.modePrefOrder, pref) < 0 then -- 248
		return -- 249
	end -- 249
	self.settings.modePref = pref -- 251
	if pref ~= "auto" then -- 252
		self:setInputMode(pref) -- 253
	end -- 253
	if self.driver.onInputModeChanged ~= nil then -- 256
		self.driver:onInputModeChanged(self.inputMode) -- 257
	end -- 257
	saveControlSettings(self.settings) -- 259
end -- 247
function Input.prototype.toggleModeLock(self) -- 263
	if self.settings.modePref == "auto" then -- 264
		local targetMode = __TS__ArrayIndexOf(self.target.supportedModes, self.inputMode) >= 0 and self.inputMode or self.target.defaultInputMode -- 265
		self:setModePref(targetMode) -- 268
		return true -- 269
	end -- 269
	self:setModePref("auto") -- 271
	return false -- 272
end -- 263
function Input.prototype.cycleLockedMode(self, delta) -- 276
	if delta == nil then -- 276
		delta = 1 -- 276
	end -- 276
	local modes = self.target.supportedModes -- 277
	if #modes <= 1 then -- 278
		return modes[1] or self.inputMode -- 279
	end -- 279
	local cur = self.settings.modePref ~= "auto" and self.settings.modePref or self.inputMode -- 281
	local idx = __TS__ArrayIndexOf(modes, cur) -- 282
	local base = idx >= 0 and idx or 0 -- 283
	local len = #modes -- 284
	local next = modes[(base + delta + len) % len + 1] -- 285
	self:setModePref(next) -- 286
	return next -- 287
end -- 276
function Input.prototype.cycleModePref(self, delta) -- 290
	if delta == nil then -- 290
		delta = 1 -- 290
	end -- 290
	local order = self.target.modePrefOrder -- 291
	if #order <= 1 then -- 292
		return order[1] or self.inputMode -- 293
	end -- 293
	local next = nextPrefInList(self.settings.modePref, order, delta) -- 295
	self:setModePref(next) -- 296
	return next -- 297
end -- 290
function Input.prototype.shouldShowTouchControls(self) -- 300
	return self.driver:shouldShowTouchControls(self, self.stageVp) -- 301
end -- 300
function Input.prototype.markKeyboardActivity(self) -- 304
	if not self.target.supportsKbm then -- 305
		return -- 306
	end -- 306
	self.userInteracted = true -- 308
	self.kbmActivitySeq = self.kbmActivitySeq + 1 -- 309
	if self.settings.modePref == "auto" then -- 310
		self:setInputMode("kbm") -- 311
	end -- 311
end -- 304
function Input.prototype.vibrate(self, seconds) -- 315
	self.driver:vibrate(seconds) -- 316
end -- 315
function Input.prototype.clearTransient(self, keepTouchToggles) -- 319
	if keepTouchToggles == nil then -- 319
		keepTouchToggles = false -- 319
	end -- 319
	self.driver:clearTransient(keepTouchToggles) -- 320
end -- 319
function Input.prototype.update(self, dt) -- 323
	if dt == nil then -- 323
		dt = 1 / 60 -- 323
	end -- 323
	self.driver:pollInto(self, dt) -- 324
end -- 323
function Input.prototype.applyKeyHeld(self, jump, crouch, cover, interact, aim, fire, flare, pause, retry, toggleView, tab) -- 328
	self.jump = edge(self.jump, jump) -- 341
	self.crouch = edge(self.crouch, crouch) -- 342
	self.cover = edge(self.cover, cover) -- 343
	self.interact = edge(self.interact, interact) -- 344
	self.aim = edge(self.aim, aim) -- 345
	self.fire = edge(self.fire, fire) -- 346
	self.flare = edge(self.flare, flare) -- 347
	self.pause = edge(self.pause, pause) -- 348
	self.retry = edge(self.retry, retry) -- 349
	self.toggleView = edge(self.toggleView, toggleView) -- 350
	self.tab = edge(self.tab, tab) -- 351
end -- 328
function Input.prototype.resetFrameSignals(self) -- 355
	self.artifactTogglePressed = false -- 356
	self.bottleCanceled = false -- 357
	self.touchZoneTap = "" -- 358
	self.muteTogglePressed = false -- 359
	self.fullscreenTogglePressed = false -- 360
	self.splashSkipPressed = false -- 361
	self.ledgerTogglePressed = false -- 362
	self.retryTapPressed = false -- 363
	self.uiWheelY = 0 -- 364
	self.navUp = false -- 366
	self.navDown = false -- 367
	self.navLeft = false -- 368
	self.navRight = false -- 369
	self.navConfirm = false -- 370
	self.navBack = false -- 371
	self.navPrevTab = false -- 372
	self.navNextTab = false -- 373
	self.reloadDirCol = 0 -- 375
	self.reloadDirRow = 0 -- 376
	self.reloadStepEdge = false -- 377
	self.reloadAutoStep = false -- 378
	self.reloadConfirm = false -- 379
	self.reloadReset = false -- 380
	self.craftConfirm = false -- 382
	self.craftCancel = false -- 383
	self.talentDelta = 0 -- 385
	self.talentConfirm = false -- 386
	self.talentToggle = false -- 387
	self.retryHoldProgress = 0 -- 388
end -- 355
function Input.prototype.applyPickRoom(self, pick) -- 391
	if self.suppressPickRoomOnce then -- 392
		self.suppressPickRoomOnce = false -- 393
		self.pickRoom = 0 -- 394
	elseif pick ~= 0 and pick ~= self.lastPick then -- 395
		self.pickRoom = pick -- 396
	end -- 396
	self.lastPick = pick -- 398
end -- 391
function Input.prototype.consumePickRoom(self) -- 401
	self.pickRoom = 0 -- 402
	self.suppressPickRoomOnce = true -- 403
end -- 401
function Input.prototype.requestPickRoom(self, slot) -- 406
	if slot >= 1 and slot <= 3 then -- 407
		self.pickRoom = slot -- 408
	end -- 408
end -- 406
function Input.prototype.beginStep(self, first) -- 412
	if not first then -- 413
		self:clearEdges() -- 414
	end -- 414
end -- 412
function Input.prototype.endStep(self) -- 418
	self:clearEdges() -- 419
end -- 418
function Input.prototype.consumeEdges(self) -- 422
	self:clearEdges() -- 423
end -- 422
function Input.prototype.clearEdges(self) -- 426
	self.jump.pressed = false -- 427
	self.jump.released = false -- 428
	self.crouch.pressed = false -- 429
	self.crouch.released = false -- 430
	self.cover.pressed = false -- 431
	self.cover.released = false -- 432
	self.interact.pressed = false -- 433
	self.interact.released = false -- 434
	self.aim.pressed = false -- 435
	self.aim.released = false -- 436
	self.fire.pressed = false -- 437
	self.fire.released = false -- 438
	self.flare.pressed = false -- 439
	self.flare.released = false -- 440
	self.pause.pressed = false -- 441
	self.pause.released = false -- 442
	self.retry.pressed = false -- 443
	self.retry.released = false -- 444
	self.toggleView.pressed = false -- 445
	self.toggleView.released = false -- 446
	self.tab.pressed = false -- 447
	self.tab.released = false -- 448
end -- 426
return ____exports -- 426
