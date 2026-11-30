-- [ts]: kbm_core.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 13
local App = ____Dora.App -- 13
local Keyboard = ____Dora.Keyboard -- 13
local Mouse = ____Dora.Mouse -- 13
local Node = ____Dora.Node -- 13
local Size = ____Dora.Size -- 13
local Vec2 = ____Dora.Vec2 -- 13
local View = ____Dora.View -- 13
local NAV_REPEAT_DELAY = 0.36 -- 70
local NAV_REPEAT_INTERVAL = 0.095 -- 71
____exports.KbmPoller = __TS__Class() -- 73
local KbmPoller = ____exports.KbmPoller -- 73
KbmPoller.name = "KbmPoller" -- 73
function KbmPoller.prototype.____constructor(self) -- 73
	self.rawMouseX = -1 -- 74
	self.rawMouseY = -1 -- 75
	self.rawMouseInited = false -- 76
	self.prevMouseLeft = false -- 77
	self.prevMouseRight = false -- 78
	self.latchTouchEvents = true -- 81
	self.disableIme = false -- 82
	self.pendingLeftPressed = false -- 83
	self.pendingLeftHeld = false -- 84
	self.pendingLeftReleased = false -- 85
	self.deferredLeftRelease = false -- 86
	self.pendingRightPressed = false -- 87
	self.pendingRightHeld = false -- 88
	self.hasPendingClickPos = false -- 89
	self.pendingClickX = 0 -- 90
	self.pendingClickY = 0 -- 91
	self.pendingWheelY = 0 -- 92
	self.ignoreStuckLeft = false -- 95
	self.ignoreStuckRight = false -- 96
	self.pendingLedgerToggle = false -- 99
	self.pendingPausePressed = false -- 100
	self.pendingBackSpacePressed = false -- 101
	self.pendingConfirm = false -- 102
	self.pendingInteractConfirm = false -- 103
	self.pendingRetryTap = false -- 104
	self.prevUp = false -- 106
	self.prevDown = false -- 107
	self.prevLeft = false -- 108
	self.prevRight = false -- 109
	self.prevConfirm = false -- 110
	self.prevConfirmWithE = false -- 111
	self.prevBackSpace = false -- 112
	self.prevCrouch = false -- 113
	self.prevPause = false -- 114
	self.prevRetry = false -- 115
	self.prevLedgerV = false -- 116
	self.holdUpT = 0 -- 118
	self.holdDownT = 0 -- 119
	self.holdLeftT = 0 -- 120
	self.holdRightT = 0 -- 121
	self.imeSuppressedOnce = false -- 124
end -- 73
function KbmPoller.prototype.suppressIme(self) -- 126
	if not self.disableIme or self.imeNode == nil then -- 126
		return -- 128
	end -- 128
	do -- 128
		pcall(function() -- 128
			self.imeNode:attachIME() -- 133
			self.imeNode:detachIME() -- 134
			self.imeSuppressedOnce = true -- 135
		end) -- 135
	end -- 135
end -- 126
function KbmPoller.prototype.clearTransient(self) -- 141
	self.pendingLeftPressed = false -- 142
	self.pendingLeftHeld = false -- 143
	self.pendingLeftReleased = false -- 144
	self.deferredLeftRelease = false -- 145
	self.pendingRightPressed = false -- 146
	self.pendingRightHeld = false -- 147
	self.hasPendingClickPos = false -- 148
	self.pendingWheelY = 0 -- 149
	self.pendingLedgerToggle = false -- 150
	self.pendingPausePressed = false -- 151
	self.pendingBackSpacePressed = false -- 152
	self.pendingConfirm = false -- 153
	self.pendingInteractConfirm = false -- 154
	self.pendingRetryTap = false -- 155
	self.holdUpT = 0 -- 156
	self.holdDownT = 0 -- 157
	self.holdLeftT = 0 -- 158
	self.holdRightT = 0 -- 159
	self.prevMouseLeft = false -- 160
	self.prevMouseRight = false -- 161
	do -- 161
		pcall(function() -- 161
			if Mouse.leftButtonPressed then -- 161
				self.ignoreStuckLeft = true -- 164
			end -- 164
			if Mouse.rightButtonPressed then -- 164
				self.ignoreStuckRight = true -- 167
			end -- 167
		end) -- 167
	end -- 167
end -- 141
function KbmPoller.prototype.attach(self, parent, hooks, options) -- 174
	self.latchTouchEvents = (options and options.latchTouchEvents) ~= false -- 175
	self.disableIme = (options and options.disableIme) == true -- 176
	parent:onKeyDown(function(key) -- 178
		if hooks.onFirstUserGesture ~= nil then -- 178
			hooks:onFirstUserGesture() -- 180
		end -- 180
		if self.disableIme and not self.imeSuppressedOnce then -- 180
			self:suppressIme() -- 183
		end -- 183
		if key == "F11" or key == "Return" and (Keyboard:isKeyPressed("LAlt") or Keyboard:isKeyPressed("RAlt")) then -- 183
			if hooks.onToggleFullscreen ~= nil then -- 183
				hooks:onToggleFullscreen() -- 189
			end -- 189
			return -- 191
		end -- 191
		if key == "Return" or key == "Space" then -- 191
			self.pendingConfirm = true -- 194
		elseif key == "E" then -- 194
			self.pendingInteractConfirm = true -- 196
		elseif key == "V" then -- 196
			self.pendingLedgerToggle = true -- 198
		elseif key == "Escape" then -- 198
			self.pendingPausePressed = true -- 200
		elseif key == "BackSpace" then -- 200
			self.pendingBackSpacePressed = true -- 202
		elseif key == "R" then -- 202
			self.pendingRetryTap = true -- 204
		end -- 204
		if hooks.onKeyDownEvent ~= nil then -- 204
			hooks:onKeyDownEvent(key) -- 207
		end -- 207
	end) -- 178
	local pointerNode = Node() -- 212
	pointerNode.size = Size(16384, 16384) -- 213
	pointerNode.anchor = Vec2(0.5, 0.5) -- 214
	pointerNode.position = Vec2(0, 0) -- 215
	pointerNode.order = 120 -- 216
	pointerNode.swallowTouches = false -- 217
	pointerNode.swallowMouseWheel = false -- 218
	pointerNode.touchEnabled = true -- 219
	pointerNode:onTapBegan(function(touch) -- 220
		local isMouse = touch.fromMouse == true -- 221
		if not isMouse and not self.latchTouchEvents then -- 221
			return -- 223
		end -- 223
		if hooks.onFirstUserGesture ~= nil then -- 223
			hooks:onFirstUserGesture() -- 226
		end -- 226
		if self.disableIme and not self.imeSuppressedOnce then -- 226
			self:suppressIme() -- 229
		end -- 229
		local vl = touch.viewLocation -- 231
		if isMouse and touch.mouseButton == 2 then -- 231
			self.pendingRightPressed = true -- 233
			self.pendingRightHeld = true -- 234
			self.ignoreStuckRight = false -- 235
			self.pendingClickX = vl.x -- 236
			self.pendingClickY = vl.y -- 237
			self.hasPendingClickPos = true -- 238
		elseif not isMouse or touch.mouseButton == 1 then -- 238
			self.pendingLeftPressed = true -- 240
			self.pendingLeftHeld = true -- 241
			self.ignoreStuckLeft = false -- 242
			self.pendingClickX = vl.x -- 243
			self.pendingClickY = vl.y -- 244
			self.hasPendingClickPos = true -- 245
		end -- 245
	end) -- 220
	pointerNode:onTapEnded(function(touch) -- 248
		local isMouse = touch.fromMouse == true -- 249
		if not isMouse and not self.latchTouchEvents then -- 249
			return -- 251
		end -- 251
		if isMouse and touch.mouseButton == 2 then -- 251
			self.pendingRightHeld = false -- 254
		elseif not isMouse or touch.mouseButton == 1 then -- 254
			self.pendingLeftHeld = false -- 256
			self.pendingLeftReleased = true -- 257
		end -- 257
	end) -- 248
	pointerNode:onMouseWheel(function(delta) -- 260
		self.pendingWheelY = self.pendingWheelY + delta.y -- 261
	end) -- 260
	pointerNode:gslot( -- 263
		"AppEvent", -- 263
		function(eventType) -- 263
			if eventType == "WindowFocusLost" then -- 263
				self:clearTransient() -- 265
				return -- 266
			end -- 266
			if self.disableIme and (eventType == "WindowFocusGained" or eventType == "WindowShown") then -- 266
				self:suppressIme() -- 269
			end -- 269
		end -- 263
	) -- 263
	pointerNode:addTo(parent) -- 272
	if self.disableIme then -- 272
		local imeGuard = Node() -- 275
		imeGuard.visible = false -- 276
		imeGuard:addTo(parent) -- 277
		self.imeNode = imeGuard -- 278
		local bootFrames = 0 -- 280
		imeGuard:schedule(function() -- 281
			bootFrames = bootFrames + 1 -- 282
			if bootFrames == 3 or bootFrames == 15 then -- 282
				self:suppressIme() -- 284
			end -- 284
			return bootFrames >= 15 -- 286
		end) -- 281
	end -- 281
end -- 174
function KbmPoller.prototype.stepRepeat(self, held, prevHeld, holdT, dt) -- 291
	if not held then -- 291
		return {false, 0} -- 293
	end -- 293
	if not prevHeld then -- 293
		return {true, 0} -- 296
	end -- 296
	local nextT = holdT + dt -- 298
	if nextT >= NAV_REPEAT_DELAY then -- 298
		return {true, NAV_REPEAT_DELAY - NAV_REPEAT_INTERVAL} -- 300
	end -- 300
	return {false, nextT} -- 302
end -- 291
function KbmPoller.prototype.sample(self, vp, dt) -- 305
	if dt == nil then -- 305
		dt = 1 / 60 -- 305
	end -- 305
	local safeDt = math.min( -- 306
		0.05, -- 306
		math.max(0.001, dt) -- 306
	) -- 306
	local vs = App.visualSize -- 309
	local vw = View.size.width > 0 and View.size.width or vp.fullW -- 310
	local vh = View.size.height > 0 and View.size.height or vp.fullH -- 311
	local sw = vs.width > 0 and vs.width or 1 -- 312
	local sh = vs.height > 0 and vs.height or 1 -- 313
	local p = Mouse.position -- 314
	local fullX = p.x * vw / sw -- 315
	local fullY = vh - p.y * vh / sh -- 316
	if self.hasPendingClickPos then -- 316
		fullX = self.pendingClickX -- 318
		fullY = self.pendingClickY -- 319
		self.hasPendingClickPos = false -- 320
	end -- 320
	local rawLeft = Mouse.leftButtonPressed -- 323
	if self.ignoreStuckLeft and not rawLeft then -- 323
		self.ignoreStuckLeft = false -- 325
	end -- 325
	local ____table_ignoreStuckLeft_4 -- 327
	if self.ignoreStuckLeft then -- 327
		____table_ignoreStuckLeft_4 = false -- 327
	else -- 327
		____table_ignoreStuckLeft_4 = rawLeft -- 327
	end -- 327
	local polledLeft = ____table_ignoreStuckLeft_4 -- 327
	local rawRight = Mouse.rightButtonPressed -- 329
	if self.ignoreStuckRight and not rawRight then -- 329
		self.ignoreStuckRight = false -- 331
	end -- 331
	local ____table_ignoreStuckRight_5 -- 333
	if self.ignoreStuckRight then -- 333
		____table_ignoreStuckRight_5 = false -- 333
	else -- 333
		____table_ignoreStuckRight_5 = rawRight -- 333
	end -- 333
	local polledRight = ____table_ignoreStuckRight_5 -- 333
	local mouseLeft -- 335
	local mouseLeftPressed -- 336
	local mouseLeftReleased -- 337
	if self.pendingLeftPressed then -- 337
		mouseLeftPressed = true -- 339
		mouseLeft = true -- 340
		mouseLeftReleased = false -- 341
		if self.pendingLeftReleased and not polledLeft and not self.pendingLeftHeld then -- 341
			self.deferredLeftRelease = true -- 344
		end -- 344
		self.pendingLeftPressed = false -- 346
		self.pendingLeftReleased = false -- 347
	elseif self.deferredLeftRelease then -- 347
		self.deferredLeftRelease = false -- 349
		mouseLeft = polledLeft or self.pendingLeftHeld -- 350
		mouseLeftPressed = false -- 351
		mouseLeftReleased = not mouseLeft -- 352
	else -- 352
		mouseLeft = polledLeft or self.pendingLeftHeld -- 354
		mouseLeftPressed = mouseLeft and not self.prevMouseLeft -- 355
		mouseLeftReleased = not mouseLeft and self.prevMouseLeft or self.pendingLeftReleased -- 356
		self.pendingLeftReleased = false -- 357
	end -- 357
	local mouseRight -- 360
	local mouseRightPressed -- 361
	if self.pendingRightPressed then -- 361
		mouseRightPressed = true -- 363
		mouseRight = true -- 364
		self.pendingRightPressed = false -- 365
	else -- 365
		mouseRight = polledRight or self.pendingRightHeld -- 367
		mouseRightPressed = mouseRight and not self.prevMouseRight -- 368
	end -- 368
	local mouseMoved = self.rawMouseInited and math.abs(fullX - self.rawMouseX) + math.abs(fullY - self.rawMouseY) >= 2 -- 371
	local mouseClicked = mouseLeftPressed or mouseRightPressed -- 373
	local mouseWheelY = self.pendingWheelY -- 374
	self.pendingWheelY = 0 -- 375
	self.rawMouseX = fullX -- 377
	self.rawMouseY = fullY -- 378
	self.rawMouseInited = true -- 379
	self.prevMouseLeft = mouseLeft -- 380
	self.prevMouseRight = mouseRight -- 381
	local stX = vp.stageW > 0 and vp.stageX or 0 -- 383
	local stY = vp.stageH > 0 and vp.stageY or 0 -- 384
	local stW = vp.stageW > 0 and vp.stageW or vw -- 385
	local stH = vp.stageH > 0 and vp.stageH or vh -- 386
	local mouseStageX = fullX - stX -- 387
	local mouseStageY = fullY - stY -- 388
	local mouseInsideStage = mouseStageX >= 0 and mouseStageX <= stW and mouseStageY >= 0 and mouseStageY <= stH -- 389
	local left = Keyboard:isKeyPressed("A") or Keyboard:isKeyPressed("Left") -- 392
	local right = Keyboard:isKeyPressed("D") or Keyboard:isKeyPressed("Right") -- 393
	local up = Keyboard:isKeyPressed("W") or Keyboard:isKeyPressed("Up") -- 394
	local down = Keyboard:isKeyPressed("S") or Keyboard:isKeyPressed("Down") -- 395
	local jump = Keyboard:isKeyPressed("Space") -- 396
	local crouch = Keyboard:isKeyPressed("LCtrl") or Keyboard:isKeyPressed("RCtrl") or Keyboard:isKeyPressed("C") -- 397
	local cover = Keyboard:isKeyPressed("LShift") or Keyboard:isKeyPressed("RShift") -- 398
	local interact = Keyboard:isKeyPressed("E") -- 399
	local aim = Keyboard:isKeyPressed("F") -- 400
	local flare = Keyboard:isKeyPressed("Q") -- 401
	local pause = Keyboard:isKeyPressed("Escape") -- 402
	local retry = Keyboard:isKeyPressed("R") -- 403
	local toggleView = Keyboard:isKeyPressed("G") -- 404
	local tab = Keyboard:isKeyPressed("Tab") -- 405
	local ledgerV = Keyboard:isKeyPressed("V") -- 406
	local ret = Keyboard:isKeyPressed("Return") -- 407
	local bs = Keyboard:isKeyPressed("BackSpace") -- 408
	local n1 = Keyboard:isKeyPressed("1") -- 409
	local n2 = Keyboard:isKeyPressed("2") -- 410
	local n3 = Keyboard:isKeyPressed("3") -- 411
	local confirm = ret or jump -- 413
	local confirmWithE = confirm or interact -- 414
	local navUp, nextUpT = table.unpack( -- 416
		self:stepRepeat(up, self.prevUp, self.holdUpT, safeDt), -- 416
		1, -- 416
		2 -- 416
	) -- 416
	local navDown, nextDownT = table.unpack( -- 417
		self:stepRepeat(down, self.prevDown, self.holdDownT, safeDt), -- 417
		1, -- 417
		2 -- 417
	) -- 417
	local navLeft, nextLeftT = table.unpack( -- 418
		self:stepRepeat(left, self.prevLeft, self.holdLeftT, safeDt), -- 418
		1, -- 418
		2 -- 418
	) -- 418
	local navRight, nextRightT = table.unpack( -- 419
		self:stepRepeat(right, self.prevRight, self.holdRightT, safeDt), -- 419
		1, -- 419
		2 -- 419
	) -- 419
	self.holdUpT = nextUpT -- 420
	self.holdDownT = nextDownT -- 421
	self.holdLeftT = nextLeftT -- 422
	self.holdRightT = nextRightT -- 423
	local navConfirm = self.pendingConfirm or confirm and not self.prevConfirm -- 425
	local uiConfirmWithE = self.pendingConfirm or self.pendingInteractConfirm or confirmWithE and not self.prevConfirmWithE -- 426
	local uiBackSpace = bs and not self.prevBackSpace or self.pendingBackSpacePressed -- 427
	local crouchPressed = crouch and not self.prevCrouch -- 428
	local pausePressed = pause and not self.prevPause or self.pendingPausePressed -- 429
	local retryTapPressed = retry and not self.prevRetry or self.pendingRetryTap -- 430
	local ledgerTogglePressed = ledgerV and not self.prevLedgerV or self.pendingLedgerToggle -- 431
	self.pendingBackSpacePressed = false -- 433
	self.pendingConfirm = false -- 434
	self.pendingInteractConfirm = false -- 435
	self.pendingPausePressed = false -- 436
	self.pendingRetryTap = false -- 437
	self.pendingLedgerToggle = false -- 438
	self.prevUp = up -- 440
	self.prevDown = down -- 441
	self.prevLeft = left -- 442
	self.prevRight = right -- 443
	self.prevConfirm = confirm -- 444
	self.prevConfirmWithE = confirmWithE -- 445
	self.prevBackSpace = bs -- 446
	self.prevCrouch = crouch -- 447
	self.prevPause = pause -- 448
	self.prevRetry = retry -- 449
	self.prevLedgerV = ledgerV -- 450
	local anyKb = left or right or up or down or jump or crouch or cover or interact or aim or flare or pause or retry or toggleView or tab or ledgerV or n1 or n2 or n3 or ret or bs or uiConfirmWithE -- 452
	return { -- 456
		mouseStageX = mouseStageX, -- 457
		mouseStageY = mouseStageY, -- 458
		mouseInsideStage = mouseInsideStage, -- 459
		mouseLeft = mouseLeft, -- 460
		mouseLeftPressed = mouseLeftPressed, -- 461
		mouseLeftReleased = mouseLeftReleased, -- 462
		mouseRight = mouseRight, -- 463
		mouseRightPressed = mouseRightPressed, -- 464
		mouseMoved = mouseMoved, -- 465
		mouseClicked = mouseClicked, -- 466
		mouseWheelY = mouseWheelY, -- 467
		moveX = (right and 1 or 0) - (left and 1 or 0), -- 468
		moveY = (down and 1 or 0) - (up and 1 or 0), -- 469
		jump = jump, -- 470
		crouch = crouch, -- 471
		crouchPressed = crouchPressed, -- 472
		cover = cover, -- 473
		interact = interact, -- 474
		aim = aim, -- 475
		flare = flare, -- 476
		pause = pause, -- 477
		pausePressed = pausePressed, -- 478
		retry = retry, -- 479
		retryTapPressed = retryTapPressed, -- 480
		toggleView = toggleView, -- 481
		tab = tab, -- 482
		pick = n1 and 1 or (n2 and 2 or (n3 and 3 or 0)), -- 483
		anyKb = anyKb, -- 484
		ledgerTogglePressed = ledgerTogglePressed, -- 485
		navUp = navUp, -- 486
		navDown = navDown, -- 487
		navLeft = navLeft, -- 488
		navRight = navRight, -- 489
		navConfirm = navConfirm, -- 490
		navBack = false, -- 491
		uiConfirmWithE = uiConfirmWithE, -- 492
		uiBackSpace = uiBackSpace -- 493
	} -- 493
end -- 305
return ____exports -- 305