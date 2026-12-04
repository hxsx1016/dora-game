-- [ts]: kbm_core.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 15
local App = ____Dora.App -- 15
local Keyboard = ____Dora.Keyboard -- 15
local Mouse = ____Dora.Mouse -- 15
local Node = ____Dora.Node -- 15
local Size = ____Dora.Size -- 15
local Vec2 = ____Dora.Vec2 -- 15
local View = ____Dora.View -- 15
local ____input_seq = require("Script.watch.input.input_seq") -- 16
local nextInputEventSeq = ____input_seq.nextInputEventSeq -- 16
local NAV_REPEAT_DELAY = 0.36 -- 84
local NAV_REPEAT_INTERVAL = 0.095 -- 85
local DEFAULT_MOUSE_MOVE_SWITCH_PX = 20 -- 86
local MOUSE_MOVE_WINDOW_SEC = 0.35 -- 87
--- 系统级/锁定键/媒体键不视为游戏键鼠输入，避免 Android 系统键或误碰大小写键抢切模式。
local IGNORED_SYSTEM_KEYS = { -- 90
	[""] = true, -- 91
	Unknown = true, -- 92
	Application = true, -- 93
	CapsLock = true, -- 94
	PrintScreen = true, -- 95
	ScrollLock = true, -- 96
	Pause = true, -- 97
	NumLock = true, -- 98
	VolumeUp = true, -- 99
	VolumeDown = true, -- 100
	AudioMute = true, -- 101
	Power = true, -- 102
	["AC Back"] = true, -- 103
	["AC Home"] = true, -- 104
	["AC Search"] = true -- 105
} -- 105
local function isIgnoredSystemKey(key) -- 108
	return IGNORED_SYSTEM_KEYS[key] == true -- 109
end -- 108
____exports.KbmPoller = __TS__Class() -- 112
local KbmPoller = ____exports.KbmPoller -- 112
KbmPoller.name = "KbmPoller" -- 112
function KbmPoller.prototype.____constructor(self) -- 112
	self.rawMouseX = -1 -- 113
	self.rawMouseY = -1 -- 114
	self.rawMouseInited = false -- 115
	self.prevMouseLeft = false -- 116
	self.prevMouseRight = false -- 117
	self.nativeMouseX = 0 -- 120
	self.nativeMouseY = 0 -- 121
	self.hasNativeMousePos = false -- 122
	self.moveBaselineInited = false -- 123
	self.moveBaseX = 0 -- 124
	self.moveBaseY = 0 -- 125
	self.moveAccumDist = 0 -- 126
	self.moveWindowElapsed = 0 -- 127
	self.lastUiScale = 1 -- 128
	self.lastVpW = 0 -- 129
	self.lastVpH = 0 -- 130
	self.mouseMoveSwitchPx = DEFAULT_MOUSE_MOVE_SWITCH_PX -- 131
	self.pendingMouseIntentMoved = false -- 132
	self.pendingMouseMoveSeq = 0 -- 133
	self.pendingMouseActionSeq = 0 -- 134
	self.latchTouchEvents = true -- 137
	self.disableIme = false -- 138
	self.pendingLeftPressed = false -- 139
	self.pendingLeftHeld = false -- 140
	self.pendingLeftReleased = false -- 141
	self.deferredLeftRelease = false -- 142
	self.pendingRightPressed = false -- 143
	self.pendingRightHeld = false -- 144
	self.hasPendingClickPos = false -- 145
	self.pendingClickX = 0 -- 146
	self.pendingClickY = 0 -- 147
	self.pendingWheelY = 0 -- 148
	self.ignoreStuckLeft = false -- 151
	self.ignoreStuckRight = false -- 152
	self.pendingKbPressed = false -- 155
	self.pendingKbActionSeq = 0 -- 156
	self.pendingLedgerToggle = false -- 157
	self.pendingPausePressed = false -- 158
	self.pendingBackSpacePressed = false -- 159
	self.pendingConfirm = false -- 160
	self.pendingInteractConfirm = false -- 161
	self.pendingRetryTap = false -- 162
	self.prevUp = false -- 164
	self.prevDown = false -- 165
	self.prevLeft = false -- 166
	self.prevRight = false -- 167
	self.prevConfirm = false -- 168
	self.prevConfirmWithE = false -- 169
	self.prevBackSpace = false -- 170
	self.prevCrouch = false -- 171
	self.prevPause = false -- 172
	self.prevRetry = false -- 173
	self.prevLedgerV = false -- 174
	self.prevAnyKbPolled = false -- 175
	self.holdUpT = 0 -- 177
	self.holdDownT = 0 -- 178
	self.holdLeftT = 0 -- 179
	self.holdRightT = 0 -- 180
	self.imeSuppressedOnce = false -- 183
end -- 112
function KbmPoller.prototype.suppressIme(self) -- 185
	if not self.disableIme or self.imeNode == nil then -- 185
		return -- 187
	end -- 187
	do -- 187
		pcall(function() -- 187
			self.imeNode:attachIME() -- 192
			self.imeNode:detachIME() -- 193
			self.imeSuppressedOnce = true -- 194
		end) -- 194
	end -- 194
end -- 185
function KbmPoller.prototype.resetMouseMotionBaseline(self) -- 201
	self.moveBaselineInited = false -- 202
	self.moveAccumDist = 0 -- 203
	self.moveWindowElapsed = 0 -- 204
	self.pendingMouseIntentMoved = false -- 205
	self.pendingMouseMoveSeq = 0 -- 206
end -- 201
function KbmPoller.prototype.clearTransient(self) -- 209
	self.pendingLeftPressed = false -- 210
	self.pendingLeftHeld = false -- 211
	self.pendingLeftReleased = false -- 212
	self.deferredLeftRelease = false -- 213
	self.pendingRightPressed = false -- 214
	self.pendingRightHeld = false -- 215
	self.hasPendingClickPos = false -- 216
	self.pendingWheelY = 0 -- 217
	self.pendingKbPressed = false -- 218
	self.pendingKbActionSeq = 0 -- 219
	self.pendingMouseActionSeq = 0 -- 220
	self:resetMouseMotionBaseline() -- 221
	self.pendingLedgerToggle = false -- 222
	self.pendingPausePressed = false -- 223
	self.pendingBackSpacePressed = false -- 224
	self.pendingConfirm = false -- 225
	self.pendingInteractConfirm = false -- 226
	self.pendingRetryTap = false -- 227
	self.holdUpT = 0 -- 228
	self.holdDownT = 0 -- 229
	self.holdLeftT = 0 -- 230
	self.holdRightT = 0 -- 231
	self.prevMouseLeft = false -- 232
	self.prevMouseRight = false -- 233
	if self.latchTouchEvents then -- 233
		do -- 233
			pcall(function() -- 233
				if Mouse.leftButtonPressed then -- 233
					self.ignoreStuckLeft = true -- 237
				end -- 237
				if Mouse.rightButtonPressed then -- 237
					self.ignoreStuckRight = true -- 240
				end -- 240
			end) -- 240
		end -- 240
	end -- 240
end -- 209
function KbmPoller.prototype.injectMouseEvent(self, phase, x, y, button) -- 249
	if button == nil then -- 249
		button = 1 -- 249
	end -- 249
	if phase == "move" then -- 249
		self:recordNativeMouseMove(x, y) -- 251
	elseif phase == "began" then -- 251
		self:recordMouseButtonBegan(x, y, button, true) -- 253
	elseif phase == "ended" then -- 253
		self:recordMouseButtonEnded(button, true) -- 255
	elseif phase == "wheel" then -- 255
		self:recordMouseWheel(x, y) -- 257
	end -- 257
end -- 249
function KbmPoller.prototype.recordNativeMouseMove(self, viewX, viewY) -- 261
	self.nativeMouseX = viewX -- 262
	self.nativeMouseY = viewY -- 263
	self.hasNativeMousePos = true -- 264
	if not self.moveBaselineInited then -- 264
		self.moveBaseX = viewX -- 267
		self.moveBaseY = viewY -- 268
		self.moveBaselineInited = true -- 269
		self.moveAccumDist = 0 -- 270
		self.moveWindowElapsed = 0 -- 271
		return -- 272
	end -- 272
	local dx = viewX - self.moveBaseX -- 275
	local dy = viewY - self.moveBaseY -- 276
	self.moveBaseX = viewX -- 277
	self.moveBaseY = viewY -- 278
	local step = math.sqrt(dx * dx + dy * dy) -- 280
	if step <= 0.01 then -- 280
		return -- 282
	end -- 282
	self.moveAccumDist = self.moveAccumDist + step -- 285
	self.moveWindowElapsed = 0 -- 286
	local thresh = math.max( -- 287
		14, -- 287
		math.min(36, self.mouseMoveSwitchPx * self.lastUiScale) -- 287
	) -- 287
	if self.moveAccumDist >= thresh then -- 287
		self.pendingMouseIntentMoved = true -- 289
		self.pendingMouseMoveSeq = nextInputEventSeq() -- 290
		self.moveAccumDist = 0 -- 291
	end -- 291
end -- 261
function KbmPoller.prototype.recordMouseButtonBegan(self, viewX, viewY, mouseButton, isMouse) -- 295
	self.nativeMouseX = viewX -- 296
	self.nativeMouseY = viewY -- 297
	self.hasNativeMousePos = true -- 298
	self.moveBaseX = viewX -- 299
	self.moveBaseY = viewY -- 300
	self.moveBaselineInited = true -- 301
	if isMouse and mouseButton == 2 then -- 301
		self.pendingRightPressed = true -- 304
		self.pendingRightHeld = true -- 305
		self.ignoreStuckRight = false -- 306
		self.pendingClickX = viewX -- 307
		self.pendingClickY = viewY -- 308
		self.hasPendingClickPos = true -- 309
		self.pendingMouseActionSeq = nextInputEventSeq() -- 310
	elseif not isMouse or mouseButton == 1 then -- 310
		self.pendingLeftPressed = true -- 312
		self.pendingLeftHeld = true -- 313
		self.ignoreStuckLeft = false -- 314
		self.pendingClickX = viewX -- 315
		self.pendingClickY = viewY -- 316
		self.hasPendingClickPos = true -- 317
		self.pendingMouseActionSeq = nextInputEventSeq() -- 318
	elseif isMouse and mouseButton == 3 then -- 318
		self.pendingMouseActionSeq = nextInputEventSeq() -- 320
	end -- 320
end -- 295
function KbmPoller.prototype.recordMouseButtonEnded(self, mouseButton, isMouse) -- 324
	if isMouse and mouseButton == 2 then -- 324
		self.pendingRightHeld = false -- 326
	elseif not isMouse or mouseButton == 1 then -- 326
		self.pendingLeftHeld = false -- 328
		self.pendingLeftReleased = true -- 329
	end -- 329
end -- 324
function KbmPoller.prototype.recordMouseWheel(self, dx, dy) -- 333
	self.pendingWheelY = self.pendingWheelY + dy -- 334
	if math.abs(dy) > 0.001 or math.abs(dx) > 0.001 then -- 334
		self.pendingMouseActionSeq = nextInputEventSeq() -- 336
	end -- 336
end -- 333
function KbmPoller.prototype.attach(self, parent, hooks, options) -- 340
	self.latchTouchEvents = (options and options.latchTouchEvents) ~= false -- 341
	self.disableIme = (options and options.disableIme) == true -- 342
	if (options and options.mouseMoveSwitchPx) ~= nil and options.mouseMoveSwitchPx > 0 then -- 342
		self.mouseMoveSwitchPx = options.mouseMoveSwitchPx -- 344
	end -- 344
	parent:onKeyDown(function(key) -- 347
		local keyStr = key -- 348
		if isIgnoredSystemKey(keyStr) then -- 348
			return -- 350
		end -- 350
		self.pendingKbPressed = true -- 352
		self.pendingKbActionSeq = nextInputEventSeq() -- 353
		if hooks.onFirstUserGesture ~= nil then -- 353
			hooks:onFirstUserGesture() -- 355
		end -- 355
		if self.disableIme and not self.imeSuppressedOnce then -- 355
			self:suppressIme() -- 358
		end -- 358
		if key == "F11" or key == "Return" and (Keyboard:isKeyPressed("LAlt") or Keyboard:isKeyPressed("RAlt")) then -- 358
			if hooks.onToggleFullscreen ~= nil then -- 358
				hooks:onToggleFullscreen() -- 364
			end -- 364
			return -- 366
		end -- 366
		if key == "Return" or key == "Space" then -- 366
			self.pendingConfirm = true -- 369
		elseif key == "E" then -- 369
			self.pendingInteractConfirm = true -- 371
		elseif key == "V" then -- 371
			self.pendingLedgerToggle = true -- 373
		elseif key == "Escape" then -- 373
			self.pendingPausePressed = true -- 375
		elseif key == "BackSpace" then -- 375
			self.pendingBackSpacePressed = true -- 377
		elseif key == "R" then -- 377
			self.pendingRetryTap = true -- 379
		end -- 379
		if hooks.onKeyDownEvent ~= nil then -- 379
			hooks:onKeyDownEvent(keyStr) -- 382
		end -- 382
	end) -- 347
	local pointerNode = Node() -- 387
	pointerNode.size = Size(16384, 16384) -- 388
	pointerNode.anchor = Vec2(0.5, 0.5) -- 389
	pointerNode.position = Vec2(0, 0) -- 390
	pointerNode.order = 120 -- 391
	pointerNode.swallowTouches = false -- 392
	pointerNode.swallowMouseWheel = false -- 393
	pointerNode.touchEnabled = true -- 394
	pointerNode:onTapBegan(function(touch) -- 395
		local isMouse = touch.fromMouse == true -- 396
		if not isMouse and not self.latchTouchEvents then -- 396
			return -- 398
		end -- 398
		if hooks.onFirstUserGesture ~= nil then -- 398
			hooks:onFirstUserGesture() -- 401
		end -- 401
		if self.disableIme and not self.imeSuppressedOnce then -- 401
			self:suppressIme() -- 404
		end -- 404
		local vl = touch.viewLocation -- 406
		self:recordMouseButtonBegan(vl.x, vl.y, touch.mouseButton, isMouse) -- 407
	end) -- 395
	pointerNode:onTapEnded(function(touch) -- 409
		local isMouse = touch.fromMouse == true -- 410
		if not isMouse and not self.latchTouchEvents then -- 410
			return -- 412
		end -- 412
		self:recordMouseButtonEnded(touch.mouseButton, isMouse) -- 414
	end) -- 409
	pointerNode:onMouseMove(function(touch) -- 416
		if touch.fromMouse == false then -- 416
			return -- 418
		end -- 418
		local vl = touch.viewLocation -- 420
		self:recordNativeMouseMove(vl.x, vl.y) -- 421
	end) -- 416
	pointerNode:onMouseWheel(function(delta) -- 423
		self:recordMouseWheel(delta.x, delta.y) -- 424
	end) -- 423
	pointerNode:gslot( -- 426
		"AppEvent", -- 426
		function(eventType) -- 426
			if eventType == "WindowFocusLost" then -- 426
				self:clearTransient() -- 428
				return -- 429
			end -- 429
			if eventType == "WindowFocusGained" or eventType == "WindowShown" then -- 429
				self:resetMouseMotionBaseline() -- 432
				if self.disableIme then -- 432
					self:suppressIme() -- 434
				end -- 434
			end -- 434
		end -- 426
	) -- 426
	pointerNode:addTo(parent) -- 438
	if self.disableIme then -- 438
		local imeGuard = Node() -- 441
		imeGuard.visible = false -- 442
		imeGuard:addTo(parent) -- 443
		self.imeNode = imeGuard -- 444
		local bootFrames = 0 -- 446
		imeGuard:schedule(function() -- 447
			bootFrames = bootFrames + 1 -- 448
			if bootFrames == 3 or bootFrames == 15 then -- 448
				self:suppressIme() -- 450
			end -- 450
			return bootFrames >= 15 -- 452
		end) -- 447
	end -- 447
end -- 340
function KbmPoller.prototype.stepRepeat(self, held, prevHeld, holdT, dt) -- 457
	if not held then -- 457
		return {false, 0} -- 459
	end -- 459
	if not prevHeld then -- 459
		return {true, 0} -- 462
	end -- 462
	local nextT = holdT + dt -- 464
	if nextT >= NAV_REPEAT_DELAY then -- 464
		return {true, NAV_REPEAT_DELAY - NAV_REPEAT_INTERVAL} -- 466
	end -- 466
	return {false, nextT} -- 468
end -- 457
function KbmPoller.prototype.sample(self, vp, dt) -- 471
	if dt == nil then -- 471
		dt = 1 / 60 -- 471
	end -- 471
	local safeDt = math.min( -- 472
		0.05, -- 472
		math.max(0.001, dt) -- 472
	) -- 472
	self.lastUiScale = math.max(0.25, vp.uiScale > 0 and vp.uiScale or 1) -- 473
	local vpChanged = self.lastVpW > 0 and self.lastVpH > 0 and (math.abs(vp.fullW - self.lastVpW) > 1 or math.abs(vp.fullH - self.lastVpH) > 1) -- 476
	self.lastVpW = vp.fullW -- 478
	self.lastVpH = vp.fullH -- 479
	if vpChanged then -- 479
		self:resetMouseMotionBaseline() -- 481
	end -- 481
	if self.moveAccumDist > 0 then -- 481
		self.moveWindowElapsed = self.moveWindowElapsed + safeDt -- 485
		if self.moveWindowElapsed >= MOUSE_MOVE_WINDOW_SEC then -- 485
			self.moveAccumDist = 0 -- 487
			self.moveWindowElapsed = 0 -- 488
		end -- 488
	end -- 488
	local vs = App.visualSize -- 493
	local vw = View.size.width > 0 and View.size.width or vp.fullW -- 494
	local vh = View.size.height > 0 and View.size.height or vp.fullH -- 495
	local sw = vs.width > 0 and vs.width or 1 -- 496
	local sh = vs.height > 0 and vs.height or 1 -- 497
	local fullX -- 498
	local fullY -- 499
	if self.hasPendingClickPos then -- 499
		fullX = self.pendingClickX -- 501
		fullY = self.pendingClickY -- 502
		self.hasPendingClickPos = false -- 503
	elseif not self.latchTouchEvents and self.hasNativeMousePos then -- 503
		fullX = self.nativeMouseX -- 505
		fullY = self.nativeMouseY -- 506
	else -- 506
		local p = Mouse.position -- 508
		fullX = p.x * vw / sw -- 509
		fullY = vh - p.y * vh / sh -- 510
	end -- 510
	local polledLeft = false -- 514
	local polledRight = false -- 515
	if self.latchTouchEvents then -- 515
		local rawLeft = Mouse.leftButtonPressed -- 517
		if self.ignoreStuckLeft and not rawLeft then -- 517
			self.ignoreStuckLeft = false -- 519
		end -- 519
		local ____table_ignoreStuckLeft_6 -- 521
		if self.ignoreStuckLeft then -- 521
			____table_ignoreStuckLeft_6 = false -- 521
		else -- 521
			____table_ignoreStuckLeft_6 = rawLeft -- 521
		end -- 521
		polledLeft = ____table_ignoreStuckLeft_6 -- 521
		local rawRight = Mouse.rightButtonPressed -- 523
		if self.ignoreStuckRight and not rawRight then -- 523
			self.ignoreStuckRight = false -- 525
		end -- 525
		local ____table_ignoreStuckRight_7 -- 527
		if self.ignoreStuckRight then -- 527
			____table_ignoreStuckRight_7 = false -- 527
		else -- 527
			____table_ignoreStuckRight_7 = rawRight -- 527
		end -- 527
		polledRight = ____table_ignoreStuckRight_7 -- 527
	end -- 527
	local mouseLeft -- 530
	local mouseLeftPressed -- 531
	local mouseLeftReleased -- 532
	if self.pendingLeftPressed then -- 532
		mouseLeftPressed = true -- 534
		mouseLeft = true -- 535
		mouseLeftReleased = false -- 536
		if self.pendingLeftReleased and not polledLeft and not self.pendingLeftHeld then -- 536
			self.deferredLeftRelease = true -- 539
		end -- 539
		self.pendingLeftPressed = false -- 541
		self.pendingLeftReleased = false -- 542
	elseif self.deferredLeftRelease then -- 542
		self.deferredLeftRelease = false -- 544
		mouseLeft = polledLeft or self.pendingLeftHeld -- 545
		mouseLeftPressed = false -- 546
		mouseLeftReleased = not mouseLeft -- 547
	else -- 547
		mouseLeft = polledLeft or self.pendingLeftHeld -- 549
		mouseLeftPressed = mouseLeft and not self.prevMouseLeft -- 550
		mouseLeftReleased = not mouseLeft and self.prevMouseLeft or self.pendingLeftReleased -- 551
		self.pendingLeftReleased = false -- 552
	end -- 552
	local mouseRight -- 555
	local mouseRightPressed -- 556
	if self.pendingRightPressed then -- 556
		mouseRightPressed = true -- 558
		mouseRight = true -- 559
		self.pendingRightPressed = false -- 560
	else -- 560
		mouseRight = polledRight or self.pendingRightHeld -- 562
		mouseRightPressed = mouseRight and not self.prevMouseRight -- 563
	end -- 563
	local mouseIntentMoved = self.pendingMouseIntentMoved -- 566
	local kbmMotionSeq = self.pendingMouseMoveSeq -- 567
	self.pendingMouseIntentMoved = false -- 568
	self.pendingMouseMoveSeq = 0 -- 569
	local mouseMoved -- 571
	if not self.latchTouchEvents then -- 571
		mouseMoved = mouseIntentMoved -- 574
	else -- 574
		local polledMoved = self.rawMouseInited and not vpChanged and math.abs(fullX - self.rawMouseX) + math.abs(fullY - self.rawMouseY) >= 2 -- 576
		mouseMoved = mouseIntentMoved or polledMoved -- 578
		if mouseMoved and kbmMotionSeq == 0 then -- 578
			kbmMotionSeq = nextInputEventSeq() -- 580
		end -- 580
	end -- 580
	local mouseClicked = mouseLeftPressed or mouseRightPressed -- 584
	local mouseWheelY = self.pendingWheelY -- 585
	self.pendingWheelY = 0 -- 586
	local mouseWheelMoved = math.abs(mouseWheelY) > 0.001 -- 587
	local anyRealMouseEvent = mouseClicked or mouseWheelMoved or mouseIntentMoved -- 588
	local mouseActionSeq = self.pendingMouseActionSeq -- 590
	self.pendingMouseActionSeq = 0 -- 591
	if (mouseClicked or mouseWheelMoved) and mouseActionSeq == 0 then -- 591
		mouseActionSeq = nextInputEventSeq() -- 593
	end -- 593
	self.rawMouseX = fullX -- 596
	self.rawMouseY = fullY -- 597
	self.rawMouseInited = true -- 598
	self.prevMouseLeft = mouseLeft -- 599
	self.prevMouseRight = mouseRight -- 600
	local stX = vp.stageW > 0 and vp.stageX or 0 -- 602
	local stY = vp.stageH > 0 and vp.stageY or 0 -- 603
	local stW = vp.stageW > 0 and vp.stageW or vw -- 604
	local stH = vp.stageH > 0 and vp.stageH or vh -- 605
	local mouseStageX = fullX - stX -- 606
	local mouseStageY = fullY - stY -- 607
	local mouseInsideStage = mouseStageX >= 0 and mouseStageX <= stW and mouseStageY >= 0 and mouseStageY <= stH -- 608
	local left = Keyboard:isKeyPressed("A") or Keyboard:isKeyPressed("Left") -- 611
	local right = Keyboard:isKeyPressed("D") or Keyboard:isKeyPressed("Right") -- 612
	local up = Keyboard:isKeyPressed("W") or Keyboard:isKeyPressed("Up") -- 613
	local down = Keyboard:isKeyPressed("S") or Keyboard:isKeyPressed("Down") -- 614
	local jump = Keyboard:isKeyPressed("Space") -- 615
	local crouch = Keyboard:isKeyPressed("LCtrl") or Keyboard:isKeyPressed("RCtrl") or Keyboard:isKeyPressed("C") -- 616
	local cover = Keyboard:isKeyPressed("LShift") or Keyboard:isKeyPressed("RShift") -- 617
	local interact = Keyboard:isKeyPressed("E") -- 618
	local aim = Keyboard:isKeyPressed("F") -- 619
	local flare = Keyboard:isKeyPressed("Q") -- 620
	local pause = Keyboard:isKeyPressed("Escape") -- 621
	local retry = Keyboard:isKeyPressed("R") -- 622
	local toggleView = Keyboard:isKeyPressed("G") -- 623
	local tab = Keyboard:isKeyPressed("Tab") -- 624
	local ledgerV = Keyboard:isKeyPressed("V") -- 625
	local ret = Keyboard:isKeyPressed("Return") -- 626
	local bs = Keyboard:isKeyPressed("BackSpace") -- 627
	local n1 = Keyboard:isKeyPressed("1") -- 628
	local n2 = Keyboard:isKeyPressed("2") -- 629
	local n3 = Keyboard:isKeyPressed("3") -- 630
	local confirm = ret or jump -- 632
	local confirmWithE = confirm or interact -- 633
	local navUp, nextUpT = table.unpack( -- 635
		self:stepRepeat(up, self.prevUp, self.holdUpT, safeDt), -- 635
		1, -- 635
		2 -- 635
	) -- 635
	local navDown, nextDownT = table.unpack( -- 636
		self:stepRepeat(down, self.prevDown, self.holdDownT, safeDt), -- 636
		1, -- 636
		2 -- 636
	) -- 636
	local navLeft, nextLeftT = table.unpack( -- 637
		self:stepRepeat(left, self.prevLeft, self.holdLeftT, safeDt), -- 637
		1, -- 637
		2 -- 637
	) -- 637
	local navRight, nextRightT = table.unpack( -- 638
		self:stepRepeat(right, self.prevRight, self.holdRightT, safeDt), -- 638
		1, -- 638
		2 -- 638
	) -- 638
	self.holdUpT = nextUpT -- 639
	self.holdDownT = nextDownT -- 640
	self.holdLeftT = nextLeftT -- 641
	self.holdRightT = nextRightT -- 642
	local navConfirm = self.pendingConfirm or confirm and not self.prevConfirm -- 644
	local uiConfirmWithE = self.pendingConfirm or self.pendingInteractConfirm or confirmWithE and not self.prevConfirmWithE -- 645
	local uiBackSpace = bs and not self.prevBackSpace or self.pendingBackSpacePressed -- 646
	local crouchPressed = crouch and not self.prevCrouch -- 647
	local pausePressed = pause and not self.prevPause or self.pendingPausePressed -- 648
	local retryTapPressed = retry and not self.prevRetry or self.pendingRetryTap -- 649
	local ledgerTogglePressed = ledgerV and not self.prevLedgerV or self.pendingLedgerToggle -- 650
	self.pendingBackSpacePressed = false -- 652
	self.pendingConfirm = false -- 653
	self.pendingInteractConfirm = false -- 654
	self.pendingPausePressed = false -- 655
	self.pendingRetryTap = false -- 656
	self.pendingLedgerToggle = false -- 657
	local anyKbPolled = left or right or up or down or jump or crouch or cover or interact or aim or flare or pause or retry or toggleView or tab or ledgerV or n1 or n2 or n3 or ret or bs -- 659
	local kbEdgePolled = anyKbPolled and not self.prevAnyKbPolled or navConfirm or uiConfirmWithE or uiBackSpace or crouchPressed or pausePressed or retryTapPressed or ledgerTogglePressed -- 662
	local kbPressed = self.pendingKbPressed or kbEdgePolled -- 665
	local kbActionSeq = self.pendingKbActionSeq -- 666
	self.pendingKbPressed = false -- 667
	self.pendingKbActionSeq = 0 -- 668
	if kbPressed and kbActionSeq == 0 then -- 668
		kbActionSeq = nextInputEventSeq() -- 670
	end -- 670
	local kbmActionSeq = kbActionSeq > mouseActionSeq and kbActionSeq or mouseActionSeq -- 673
	self.prevUp = up -- 675
	self.prevDown = down -- 676
	self.prevLeft = left -- 677
	self.prevRight = right -- 678
	self.prevConfirm = confirm -- 679
	self.prevConfirmWithE = confirmWithE -- 680
	self.prevBackSpace = bs -- 681
	self.prevCrouch = crouch -- 682
	self.prevPause = pause -- 683
	self.prevRetry = retry -- 684
	self.prevLedgerV = ledgerV -- 685
	self.prevAnyKbPolled = anyKbPolled -- 686
	local anyKb = anyKbPolled or kbPressed -- 688
	return { -- 690
		mouseStageX = mouseStageX, -- 691
		mouseStageY = mouseStageY, -- 692
		mouseInsideStage = mouseInsideStage, -- 693
		mouseLeft = mouseLeft, -- 694
		mouseLeftPressed = mouseLeftPressed, -- 695
		mouseLeftReleased = mouseLeftReleased, -- 696
		mouseRight = mouseRight, -- 697
		mouseRightPressed = mouseRightPressed, -- 698
		mouseMoved = mouseMoved, -- 699
		mouseIntentMoved = mouseIntentMoved, -- 700
		mouseClicked = mouseClicked, -- 701
		mouseWheelY = mouseWheelY, -- 702
		mouseWheelMoved = mouseWheelMoved, -- 703
		anyRealMouseEvent = anyRealMouseEvent, -- 704
		moveX = (right and 1 or 0) - (left and 1 or 0), -- 705
		moveY = (down and 1 or 0) - (up and 1 or 0), -- 706
		jump = jump, -- 707
		crouch = crouch, -- 708
		crouchPressed = crouchPressed, -- 709
		cover = cover, -- 710
		interact = interact, -- 711
		aim = aim, -- 712
		flare = flare, -- 713
		pause = pause, -- 714
		pausePressed = pausePressed, -- 715
		retry = retry, -- 716
		retryTapPressed = retryTapPressed, -- 717
		toggleView = toggleView, -- 718
		tab = tab, -- 719
		pick = n1 and 1 or (n2 and 2 or (n3 and 3 or 0)), -- 720
		anyKb = anyKb, -- 721
		kbPressed = kbPressed, -- 722
		ledgerTogglePressed = ledgerTogglePressed, -- 723
		kbmActionSeq = kbmActionSeq, -- 724
		kbmMotionSeq = kbmMotionSeq, -- 725
		navUp = navUp, -- 726
		navDown = navDown, -- 727
		navLeft = navLeft, -- 728
		navRight = navRight, -- 729
		navConfirm = navConfirm, -- 730
		navBack = false, -- 731
		uiConfirmWithE = uiConfirmWithE, -- 732
		uiBackSpace = uiBackSpace -- 733
	} -- 733
end -- 471
return ____exports -- 471
