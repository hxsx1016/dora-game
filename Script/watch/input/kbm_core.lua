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
local NAV_REPEAT_DELAY = 0.36 -- 86
local NAV_REPEAT_INTERVAL = 0.095 -- 87
local DEFAULT_MOUSE_MOVE_SWITCH_PX = 20 -- 88
local MOUSE_MOVE_WINDOW_SEC = 0.35 -- 89
--- 系统级/锁定键/媒体键不视为游戏键鼠输入，避免 Android 系统键或误碰大小写键抢切模式。
local IGNORED_SYSTEM_KEYS = { -- 92
	[""] = true, -- 93
	Unknown = true, -- 94
	Application = true, -- 95
	CapsLock = true, -- 96
	PrintScreen = true, -- 97
	ScrollLock = true, -- 98
	Pause = true, -- 99
	NumLock = true, -- 100
	VolumeUp = true, -- 101
	VolumeDown = true, -- 102
	AudioMute = true, -- 103
	Power = true, -- 104
	["AC Back"] = true, -- 105
	["AC Home"] = true, -- 106
	["AC Search"] = true -- 107
} -- 107
local function isIgnoredSystemKey(key) -- 110
	return IGNORED_SYSTEM_KEYS[key] == true -- 111
end -- 110
____exports.KbmPoller = __TS__Class() -- 114
local KbmPoller = ____exports.KbmPoller -- 114
KbmPoller.name = "KbmPoller" -- 114
function KbmPoller.prototype.____constructor(self) -- 114
	self.rawMouseX = -1 -- 115
	self.rawMouseY = -1 -- 116
	self.rawMouseInited = false -- 117
	self.prevMouseLeft = false -- 118
	self.prevMouseRight = false -- 119
	self.nativeMouseX = 0 -- 122
	self.nativeMouseY = 0 -- 123
	self.hasNativeMousePos = false -- 124
	self.moveBaselineInited = false -- 125
	self.moveBaseX = 0 -- 126
	self.moveBaseY = 0 -- 127
	self.moveAccumDist = 0 -- 128
	self.moveWindowElapsed = 0 -- 129
	self.lastUiScale = 1 -- 130
	self.lastVpW = 0 -- 131
	self.lastVpH = 0 -- 132
	self.mouseMoveSwitchPx = DEFAULT_MOUSE_MOVE_SWITCH_PX -- 133
	self.pendingMouseIntentMoved = false -- 134
	self.pendingMouseMoveSeq = 0 -- 135
	self.pendingMouseActionSeq = 0 -- 136
	self.latchTouchEvents = true -- 139
	self.disableIme = false -- 140
	self.pendingLeftPressed = false -- 141
	self.pendingLeftHeld = false -- 142
	self.pendingLeftReleased = false -- 143
	self.deferredLeftRelease = false -- 144
	self.pendingRightPressed = false -- 145
	self.pendingRightHeld = false -- 146
	self.hasPendingClickPos = false -- 147
	self.pendingClickX = 0 -- 148
	self.pendingClickY = 0 -- 149
	self.pendingWheelY = 0 -- 150
	self.ignoreStuckLeft = false -- 153
	self.ignoreStuckRight = false -- 154
	self.pendingKbPressed = false -- 157
	self.pendingKbActionSeq = 0 -- 158
	self.pendingLedgerToggle = false -- 159
	self.pendingPausePressed = false -- 160
	self.pendingBackSpacePressed = false -- 161
	self.pendingConfirm = false -- 162
	self.pendingInteractConfirm = false -- 163
	self.pendingRetryTap = false -- 164
	self.prevUp = false -- 166
	self.prevDown = false -- 167
	self.prevLeft = false -- 168
	self.prevRight = false -- 169
	self.prevConfirm = false -- 170
	self.prevConfirmWithE = false -- 171
	self.prevBackSpace = false -- 172
	self.prevCrouch = false -- 173
	self.prevPause = false -- 174
	self.prevRetry = false -- 175
	self.prevLedgerV = false -- 176
	self.prevAnyKbPolled = false -- 177
	self.holdUpT = 0 -- 179
	self.holdDownT = 0 -- 180
	self.holdLeftT = 0 -- 181
	self.holdRightT = 0 -- 182
	self.imeSuppressedOnce = false -- 185
end -- 114
function KbmPoller.prototype.suppressIme(self) -- 187
	if not self.disableIme or self.imeNode == nil then -- 187
		return -- 189
	end -- 189
	do -- 189
		pcall(function() -- 189
			self.imeNode:attachIME() -- 194
			self.imeNode:detachIME() -- 195
			self.imeSuppressedOnce = true -- 196
		end) -- 196
	end -- 196
end -- 187
function KbmPoller.prototype.resetMouseMotionBaseline(self) -- 203
	self.moveBaselineInited = false -- 204
	self.moveAccumDist = 0 -- 205
	self.moveWindowElapsed = 0 -- 206
	self.pendingMouseIntentMoved = false -- 207
	self.pendingMouseMoveSeq = 0 -- 208
end -- 203
function KbmPoller.prototype.clearTransient(self) -- 211
	self.pendingLeftPressed = false -- 212
	self.pendingLeftHeld = false -- 213
	self.pendingLeftReleased = false -- 214
	self.deferredLeftRelease = false -- 215
	self.pendingRightPressed = false -- 216
	self.pendingRightHeld = false -- 217
	self.hasPendingClickPos = false -- 218
	self.pendingWheelY = 0 -- 219
	self.pendingKbPressed = false -- 220
	self.pendingKbActionSeq = 0 -- 221
	self.pendingMouseActionSeq = 0 -- 222
	self:resetMouseMotionBaseline() -- 223
	self.pendingLedgerToggle = false -- 224
	self.pendingPausePressed = false -- 225
	self.pendingBackSpacePressed = false -- 226
	self.pendingConfirm = false -- 227
	self.pendingInteractConfirm = false -- 228
	self.pendingRetryTap = false -- 229
	self.holdUpT = 0 -- 230
	self.holdDownT = 0 -- 231
	self.holdLeftT = 0 -- 232
	self.holdRightT = 0 -- 233
	self.prevMouseLeft = false -- 234
	self.prevMouseRight = false -- 235
	if self.latchTouchEvents then -- 235
		do -- 235
			pcall(function() -- 235
				if Mouse.leftButtonPressed then -- 235
					self.ignoreStuckLeft = true -- 239
				end -- 239
				if Mouse.rightButtonPressed then -- 239
					self.ignoreStuckRight = true -- 242
				end -- 242
			end) -- 242
		end -- 242
	end -- 242
end -- 211
function KbmPoller.prototype.injectMouseEvent(self, phase, x, y, button) -- 251
	if button == nil then -- 251
		button = 1 -- 251
	end -- 251
	if phase == "move" then -- 251
		self:recordNativeMouseMove(x, y) -- 253
	elseif phase == "began" then -- 253
		self:recordMouseButtonBegan(x, y, button, true) -- 255
	elseif phase == "ended" then -- 255
		self:recordMouseButtonEnded(button, true) -- 257
	elseif phase == "wheel" then -- 257
		self:recordMouseWheel(x, y) -- 259
	end -- 259
end -- 251
function KbmPoller.prototype.recordNativeMouseMove(self, viewX, viewY) -- 263
	self.nativeMouseX = viewX -- 264
	self.nativeMouseY = viewY -- 265
	self.hasNativeMousePos = true -- 266
	if not self.moveBaselineInited then -- 266
		self.moveBaseX = viewX -- 269
		self.moveBaseY = viewY -- 270
		self.moveBaselineInited = true -- 271
		self.moveAccumDist = 0 -- 272
		self.moveWindowElapsed = 0 -- 273
		return -- 274
	end -- 274
	local dx = viewX - self.moveBaseX -- 277
	local dy = viewY - self.moveBaseY -- 278
	self.moveBaseX = viewX -- 279
	self.moveBaseY = viewY -- 280
	local step = math.sqrt(dx * dx + dy * dy) -- 282
	if step <= 0.01 then -- 282
		return -- 284
	end -- 284
	self.moveAccumDist = self.moveAccumDist + step -- 287
	self.moveWindowElapsed = 0 -- 288
	local thresh = math.max( -- 289
		14, -- 289
		math.min(36, self.mouseMoveSwitchPx * self.lastUiScale) -- 289
	) -- 289
	if self.moveAccumDist >= thresh then -- 289
		self.pendingMouseIntentMoved = true -- 291
		self.pendingMouseMoveSeq = nextInputEventSeq() -- 292
		self.moveAccumDist = 0 -- 293
	end -- 293
end -- 263
function KbmPoller.prototype.recordMouseButtonBegan(self, viewX, viewY, mouseButton, isMouse) -- 297
	self.nativeMouseX = viewX -- 298
	self.nativeMouseY = viewY -- 299
	self.hasNativeMousePos = true -- 300
	self.moveBaseX = viewX -- 301
	self.moveBaseY = viewY -- 302
	self.moveBaselineInited = true -- 303
	if isMouse and mouseButton == 2 then -- 303
		self.pendingRightPressed = true -- 306
		self.pendingRightHeld = true -- 307
		self.ignoreStuckRight = false -- 308
		self.pendingClickX = viewX -- 309
		self.pendingClickY = viewY -- 310
		self.hasPendingClickPos = true -- 311
		self.pendingMouseActionSeq = nextInputEventSeq() -- 312
	elseif not isMouse or mouseButton == 1 then -- 312
		self.pendingLeftPressed = true -- 314
		self.pendingLeftHeld = true -- 315
		self.ignoreStuckLeft = false -- 316
		self.pendingClickX = viewX -- 317
		self.pendingClickY = viewY -- 318
		self.hasPendingClickPos = true -- 319
		self.pendingMouseActionSeq = nextInputEventSeq() -- 320
	elseif isMouse and mouseButton == 3 then -- 320
		self.pendingMouseActionSeq = nextInputEventSeq() -- 322
	end -- 322
end -- 297
function KbmPoller.prototype.recordMouseButtonEnded(self, mouseButton, isMouse) -- 326
	if isMouse and mouseButton == 2 then -- 326
		self.pendingRightHeld = false -- 328
	elseif not isMouse or mouseButton == 1 then -- 328
		self.pendingLeftHeld = false -- 330
		self.pendingLeftReleased = true -- 331
	end -- 331
end -- 326
function KbmPoller.prototype.recordMouseWheel(self, dx, dy) -- 335
	self.pendingWheelY = self.pendingWheelY + dy -- 336
	if math.abs(dy) > 0.001 or math.abs(dx) > 0.001 then -- 336
		self.pendingMouseActionSeq = nextInputEventSeq() -- 338
	end -- 338
end -- 335
function KbmPoller.prototype.attach(self, parent, hooks, options) -- 342
	self.latchTouchEvents = (options and options.latchTouchEvents) ~= false -- 343
	self.disableIme = (options and options.disableIme) == true -- 344
	if (options and options.mouseMoveSwitchPx) ~= nil and options.mouseMoveSwitchPx > 0 then -- 344
		self.mouseMoveSwitchPx = options.mouseMoveSwitchPx -- 346
	end -- 346
	parent:onKeyDown(function(key) -- 349
		local keyStr = key -- 350
		if isIgnoredSystemKey(keyStr) then -- 350
			return -- 352
		end -- 352
		self.pendingKbPressed = true -- 354
		self.pendingKbActionSeq = nextInputEventSeq() -- 355
		if hooks.onFirstUserGesture ~= nil then -- 355
			hooks:onFirstUserGesture() -- 357
		end -- 357
		if self.disableIme and not self.imeSuppressedOnce then -- 357
			self:suppressIme() -- 360
		end -- 360
		if key == "F11" or key == "Return" and (Keyboard:isKeyPressed("LAlt") or Keyboard:isKeyPressed("RAlt")) then -- 360
			if hooks.onToggleFullscreen ~= nil then -- 360
				hooks:onToggleFullscreen() -- 366
			end -- 366
			return -- 368
		end -- 368
		if key == "Return" or key == "Space" then -- 368
			self.pendingConfirm = true -- 371
		elseif key == "E" then -- 371
			self.pendingInteractConfirm = true -- 373
		elseif key == "V" then -- 373
			self.pendingLedgerToggle = true -- 375
		elseif key == "Escape" then -- 375
			self.pendingPausePressed = true -- 377
		elseif key == "BackSpace" then -- 377
			self.pendingBackSpacePressed = true -- 379
		elseif key == "R" then -- 379
			self.pendingRetryTap = true -- 381
		end -- 381
		if hooks.onKeyDownEvent ~= nil then -- 381
			hooks:onKeyDownEvent(keyStr) -- 384
		end -- 384
	end) -- 349
	local pointerNode = Node() -- 389
	pointerNode.size = Size(16384, 16384) -- 390
	pointerNode.anchor = Vec2(0.5, 0.5) -- 391
	pointerNode.position = Vec2(0, 0) -- 392
	pointerNode.order = 120 -- 393
	pointerNode.swallowTouches = false -- 394
	pointerNode.swallowMouseWheel = false -- 395
	pointerNode.touchEnabled = true -- 396
	pointerNode:onTapBegan(function(touch) -- 397
		local isMouse = touch.fromMouse == true -- 398
		if not isMouse and not self.latchTouchEvents then -- 398
			return -- 400
		end -- 400
		if hooks.onFirstUserGesture ~= nil then -- 400
			hooks:onFirstUserGesture() -- 403
		end -- 403
		if self.disableIme and not self.imeSuppressedOnce then -- 403
			self:suppressIme() -- 406
		end -- 406
		local vl = touch.viewLocation -- 408
		self:recordMouseButtonBegan(vl.x, vl.y, touch.mouseButton, isMouse) -- 409
	end) -- 397
	pointerNode:onTapEnded(function(touch) -- 411
		local isMouse = touch.fromMouse == true -- 412
		if not isMouse and not self.latchTouchEvents then -- 412
			return -- 414
		end -- 414
		self:recordMouseButtonEnded(touch.mouseButton, isMouse) -- 416
	end) -- 411
	pointerNode:onMouseMove(function(touch) -- 418
		if touch.fromMouse == false then -- 418
			return -- 420
		end -- 420
		local vl = touch.viewLocation -- 422
		self:recordNativeMouseMove(vl.x, vl.y) -- 423
	end) -- 418
	pointerNode:onMouseWheel(function(delta) -- 425
		self:recordMouseWheel(delta.x, delta.y) -- 426
	end) -- 425
	pointerNode:gslot( -- 428
		"AppEvent", -- 428
		function(eventType) -- 428
			if eventType == "WindowFocusLost" then -- 428
				self:clearTransient() -- 430
				return -- 431
			end -- 431
			if eventType == "WindowFocusGained" or eventType == "WindowShown" then -- 431
				self:resetMouseMotionBaseline() -- 434
				if self.disableIme then -- 434
					self:suppressIme() -- 436
				end -- 436
			end -- 436
		end -- 428
	) -- 428
	pointerNode:addTo(parent) -- 440
	if self.disableIme then -- 440
		local imeGuard = Node() -- 443
		imeGuard.visible = false -- 444
		imeGuard:addTo(parent) -- 445
		self.imeNode = imeGuard -- 446
		local bootFrames = 0 -- 448
		imeGuard:schedule(function() -- 449
			bootFrames = bootFrames + 1 -- 450
			if bootFrames == 3 or bootFrames == 15 then -- 450
				self:suppressIme() -- 452
			end -- 452
			return bootFrames >= 15 -- 454
		end) -- 449
	end -- 449
end -- 342
function KbmPoller.prototype.stepRepeat(self, held, prevHeld, holdT, dt) -- 459
	if not held then -- 459
		return {false, 0} -- 461
	end -- 461
	if not prevHeld then -- 461
		return {true, 0} -- 464
	end -- 464
	local nextT = holdT + dt -- 466
	if nextT >= NAV_REPEAT_DELAY then -- 466
		return {true, NAV_REPEAT_DELAY - NAV_REPEAT_INTERVAL} -- 468
	end -- 468
	return {false, nextT} -- 470
end -- 459
function KbmPoller.prototype.sample(self, vp, dt) -- 473
	if dt == nil then -- 473
		dt = 1 / 60 -- 473
	end -- 473
	local safeDt = math.min( -- 474
		0.05, -- 474
		math.max(0.001, dt) -- 474
	) -- 474
	self.lastUiScale = math.max(0.25, vp.uiScale > 0 and vp.uiScale or 1) -- 475
	local vpChanged = self.lastVpW > 0 and self.lastVpH > 0 and (math.abs(vp.fullW - self.lastVpW) > 1 or math.abs(vp.fullH - self.lastVpH) > 1) -- 478
	self.lastVpW = vp.fullW -- 480
	self.lastVpH = vp.fullH -- 481
	if vpChanged then -- 481
		self:resetMouseMotionBaseline() -- 483
	end -- 483
	if self.moveAccumDist > 0 then -- 483
		self.moveWindowElapsed = self.moveWindowElapsed + safeDt -- 487
		if self.moveWindowElapsed >= MOUSE_MOVE_WINDOW_SEC then -- 487
			self.moveAccumDist = 0 -- 489
			self.moveWindowElapsed = 0 -- 490
		end -- 490
	end -- 490
	local vs = App.visualSize -- 495
	local vw = View.size.width > 0 and View.size.width or vp.fullW -- 496
	local vh = View.size.height > 0 and View.size.height or vp.fullH -- 497
	local sw = vs.width > 0 and vs.width or 1 -- 498
	local sh = vs.height > 0 and vs.height or 1 -- 499
	local fullX -- 500
	local fullY -- 501
	if self.hasPendingClickPos then -- 501
		fullX = self.pendingClickX -- 503
		fullY = self.pendingClickY -- 504
		self.hasPendingClickPos = false -- 505
	elseif not self.latchTouchEvents and self.hasNativeMousePos then -- 505
		fullX = self.nativeMouseX -- 507
		fullY = self.nativeMouseY -- 508
	else -- 508
		local p = Mouse.position -- 510
		fullX = p.x * vw / sw -- 511
		fullY = vh - p.y * vh / sh -- 512
	end -- 512
	local polledLeft = false -- 516
	local polledRight = false -- 517
	if self.latchTouchEvents then -- 517
		local rawLeft = Mouse.leftButtonPressed -- 519
		if self.ignoreStuckLeft and not rawLeft then -- 519
			self.ignoreStuckLeft = false -- 521
		end -- 521
		local ____table_ignoreStuckLeft_6 -- 523
		if self.ignoreStuckLeft then -- 523
			____table_ignoreStuckLeft_6 = false -- 523
		else -- 523
			____table_ignoreStuckLeft_6 = rawLeft -- 523
		end -- 523
		polledLeft = ____table_ignoreStuckLeft_6 -- 523
		local rawRight = Mouse.rightButtonPressed -- 525
		if self.ignoreStuckRight and not rawRight then -- 525
			self.ignoreStuckRight = false -- 527
		end -- 527
		local ____table_ignoreStuckRight_7 -- 529
		if self.ignoreStuckRight then -- 529
			____table_ignoreStuckRight_7 = false -- 529
		else -- 529
			____table_ignoreStuckRight_7 = rawRight -- 529
		end -- 529
		polledRight = ____table_ignoreStuckRight_7 -- 529
	end -- 529
	local mouseLeft -- 532
	local mouseLeftPressed -- 533
	local mouseLeftReleased -- 534
	if self.pendingLeftPressed then -- 534
		mouseLeftPressed = true -- 536
		mouseLeft = true -- 537
		mouseLeftReleased = false -- 538
		if self.pendingLeftReleased and not polledLeft and not self.pendingLeftHeld then -- 538
			self.deferredLeftRelease = true -- 541
		end -- 541
		self.pendingLeftPressed = false -- 543
		self.pendingLeftReleased = false -- 544
	elseif self.deferredLeftRelease then -- 544
		self.deferredLeftRelease = false -- 546
		mouseLeft = polledLeft or self.pendingLeftHeld -- 547
		mouseLeftPressed = false -- 548
		mouseLeftReleased = not mouseLeft -- 549
	else -- 549
		mouseLeft = polledLeft or self.pendingLeftHeld -- 551
		mouseLeftPressed = mouseLeft and not self.prevMouseLeft -- 552
		mouseLeftReleased = not mouseLeft and self.prevMouseLeft or self.pendingLeftReleased -- 553
		self.pendingLeftReleased = false -- 554
	end -- 554
	local mouseRight -- 557
	local mouseRightPressed -- 558
	if self.pendingRightPressed then -- 558
		mouseRightPressed = true -- 560
		mouseRight = true -- 561
		self.pendingRightPressed = false -- 562
	else -- 562
		mouseRight = polledRight or self.pendingRightHeld -- 564
		mouseRightPressed = mouseRight and not self.prevMouseRight -- 565
	end -- 565
	local mouseIntentMoved = self.pendingMouseIntentMoved -- 568
	local kbmMotionSeq = self.pendingMouseMoveSeq -- 569
	self.pendingMouseIntentMoved = false -- 570
	self.pendingMouseMoveSeq = 0 -- 571
	local mouseMoved -- 573
	if not self.latchTouchEvents then -- 573
		mouseMoved = mouseIntentMoved -- 576
	else -- 576
		local polledMoved = self.rawMouseInited and not vpChanged and math.abs(fullX - self.rawMouseX) + math.abs(fullY - self.rawMouseY) >= 2 -- 578
		mouseMoved = mouseIntentMoved or polledMoved -- 580
		if mouseMoved and kbmMotionSeq == 0 then -- 580
			kbmMotionSeq = nextInputEventSeq() -- 582
		end -- 582
	end -- 582
	local mouseClicked = mouseLeftPressed or mouseRightPressed -- 586
	local mouseWheelY = self.pendingWheelY -- 587
	self.pendingWheelY = 0 -- 588
	local mouseWheelMoved = math.abs(mouseWheelY) > 0.001 -- 589
	local anyRealMouseEvent = mouseClicked or mouseWheelMoved or mouseIntentMoved -- 590
	local mouseActionSeq = self.pendingMouseActionSeq -- 592
	self.pendingMouseActionSeq = 0 -- 593
	if (mouseClicked or mouseWheelMoved) and mouseActionSeq == 0 then -- 593
		mouseActionSeq = nextInputEventSeq() -- 595
	end -- 595
	self.rawMouseX = fullX -- 598
	self.rawMouseY = fullY -- 599
	self.rawMouseInited = true -- 600
	self.prevMouseLeft = mouseLeft -- 601
	self.prevMouseRight = mouseRight -- 602
	local stX = vp.stageW > 0 and vp.stageX or 0 -- 604
	local stY = vp.stageH > 0 and vp.stageY or 0 -- 605
	local stW = vp.stageW > 0 and vp.stageW or vw -- 606
	local stH = vp.stageH > 0 and vp.stageH or vh -- 607
	local mouseStageX = fullX - stX -- 608
	local mouseStageY = fullY - stY -- 609
	local mouseInsideStage = mouseStageX >= 0 and mouseStageX <= stW and mouseStageY >= 0 and mouseStageY <= stH -- 610
	local left = Keyboard:isKeyPressed("A") or Keyboard:isKeyPressed("Left") -- 613
	local right = Keyboard:isKeyPressed("D") or Keyboard:isKeyPressed("Right") -- 614
	local up = Keyboard:isKeyPressed("W") or Keyboard:isKeyPressed("Up") -- 615
	local down = Keyboard:isKeyPressed("S") or Keyboard:isKeyPressed("Down") -- 616
	local jump = Keyboard:isKeyPressed("Space") -- 617
	local crouch = Keyboard:isKeyPressed("LCtrl") or Keyboard:isKeyPressed("RCtrl") or Keyboard:isKeyPressed("C") -- 618
	local cover = Keyboard:isKeyPressed("LShift") or Keyboard:isKeyPressed("RShift") -- 619
	local interact = Keyboard:isKeyPressed("E") -- 620
	local aim = Keyboard:isKeyPressed("F") -- 621
	local flare = Keyboard:isKeyPressed("Q") -- 622
	local pause = Keyboard:isKeyPressed("Escape") -- 623
	local retry = Keyboard:isKeyPressed("R") -- 624
	local toggleView = Keyboard:isKeyPressed("G") -- 625
	local tab = Keyboard:isKeyPressed("Tab") -- 626
	local ledgerV = Keyboard:isKeyPressed("V") -- 627
	local ret = Keyboard:isKeyPressed("Return") -- 628
	local bs = Keyboard:isKeyPressed("BackSpace") -- 629
	local n1 = Keyboard:isKeyPressed("1") -- 630
	local n2 = Keyboard:isKeyPressed("2") -- 631
	local n3 = Keyboard:isKeyPressed("3") -- 632
	local confirm = ret or jump -- 634
	local confirmWithE = confirm or interact -- 635
	local navUp, nextUpT = table.unpack( -- 637
		self:stepRepeat(up, self.prevUp, self.holdUpT, safeDt), -- 637
		1, -- 637
		2 -- 637
	) -- 637
	local navDown, nextDownT = table.unpack( -- 638
		self:stepRepeat(down, self.prevDown, self.holdDownT, safeDt), -- 638
		1, -- 638
		2 -- 638
	) -- 638
	local navLeft, nextLeftT = table.unpack( -- 639
		self:stepRepeat(left, self.prevLeft, self.holdLeftT, safeDt), -- 639
		1, -- 639
		2 -- 639
	) -- 639
	local navRight, nextRightT = table.unpack( -- 640
		self:stepRepeat(right, self.prevRight, self.holdRightT, safeDt), -- 640
		1, -- 640
		2 -- 640
	) -- 640
	self.holdUpT = nextUpT -- 641
	self.holdDownT = nextDownT -- 642
	self.holdLeftT = nextLeftT -- 643
	self.holdRightT = nextRightT -- 644
	local navConfirm = self.pendingConfirm or confirm and not self.prevConfirm -- 646
	local uiConfirmWithE = self.pendingConfirm or self.pendingInteractConfirm or confirmWithE and not self.prevConfirmWithE -- 647
	local uiBackSpace = bs and not self.prevBackSpace or self.pendingBackSpacePressed -- 648
	local crouchPressed = crouch and not self.prevCrouch -- 649
	local pausePressed = pause and not self.prevPause or self.pendingPausePressed -- 650
	local retryTapPressed = retry and not self.prevRetry or self.pendingRetryTap -- 651
	local ledgerTogglePressed = ledgerV and not self.prevLedgerV or self.pendingLedgerToggle -- 652
	self.pendingBackSpacePressed = false -- 654
	self.pendingConfirm = false -- 655
	self.pendingInteractConfirm = false -- 656
	self.pendingPausePressed = false -- 657
	self.pendingRetryTap = false -- 658
	self.pendingLedgerToggle = false -- 659
	local anyKbPolled = left or right or up or down or jump or crouch or cover or interact or aim or flare or pause or retry or toggleView or tab or ledgerV or n1 or n2 or n3 or ret or bs -- 661
	local kbEdgePolled = anyKbPolled and not self.prevAnyKbPolled or navConfirm or uiConfirmWithE or uiBackSpace or crouchPressed or pausePressed or retryTapPressed or ledgerTogglePressed -- 664
	local kbPressed = self.pendingKbPressed or kbEdgePolled -- 667
	local kbActionSeq = self.pendingKbActionSeq -- 668
	self.pendingKbPressed = false -- 669
	self.pendingKbActionSeq = 0 -- 670
	if kbPressed and kbActionSeq == 0 then -- 670
		kbActionSeq = nextInputEventSeq() -- 672
	end -- 672
	local kbmActionSeq = kbActionSeq > mouseActionSeq and kbActionSeq or mouseActionSeq -- 675
	self.prevUp = up -- 677
	self.prevDown = down -- 678
	self.prevLeft = left -- 679
	self.prevRight = right -- 680
	self.prevConfirm = confirm -- 681
	self.prevConfirmWithE = confirmWithE -- 682
	self.prevBackSpace = bs -- 683
	self.prevCrouch = crouch -- 684
	self.prevPause = pause -- 685
	self.prevRetry = retry -- 686
	self.prevLedgerV = ledgerV -- 687
	self.prevAnyKbPolled = anyKbPolled -- 688
	local anyKb = anyKbPolled or kbPressed -- 690
	return { -- 692
		mouseViewX = fullX, -- 693
		mouseViewY = fullY, -- 694
		mouseStageX = mouseStageX, -- 695
		mouseStageY = mouseStageY, -- 696
		mouseInsideStage = mouseInsideStage, -- 697
		mouseLeft = mouseLeft, -- 698
		mouseLeftPressed = mouseLeftPressed, -- 699
		mouseLeftReleased = mouseLeftReleased, -- 700
		mouseRight = mouseRight, -- 701
		mouseRightPressed = mouseRightPressed, -- 702
		mouseMoved = mouseMoved, -- 703
		mouseIntentMoved = mouseIntentMoved, -- 704
		mouseClicked = mouseClicked, -- 705
		mouseWheelY = mouseWheelY, -- 706
		mouseWheelMoved = mouseWheelMoved, -- 707
		anyRealMouseEvent = anyRealMouseEvent, -- 708
		moveX = (right and 1 or 0) - (left and 1 or 0), -- 709
		moveY = (down and 1 or 0) - (up and 1 or 0), -- 710
		jump = jump, -- 711
		crouch = crouch, -- 712
		crouchPressed = crouchPressed, -- 713
		cover = cover, -- 714
		interact = interact, -- 715
		aim = aim, -- 716
		flare = flare, -- 717
		pause = pause, -- 718
		pausePressed = pausePressed, -- 719
		retry = retry, -- 720
		retryTapPressed = retryTapPressed, -- 721
		toggleView = toggleView, -- 722
		tab = tab, -- 723
		pick = n1 and 1 or (n2 and 2 or (n3 and 3 or 0)), -- 724
		anyKb = anyKb, -- 725
		kbPressed = kbPressed, -- 726
		ledgerTogglePressed = ledgerTogglePressed, -- 727
		kbmActionSeq = kbmActionSeq, -- 728
		kbmMotionSeq = kbmMotionSeq, -- 729
		navUp = navUp, -- 730
		navDown = navDown, -- 731
		navLeft = navLeft, -- 732
		navRight = navRight, -- 733
		navConfirm = navConfirm, -- 734
		navBack = false, -- 735
		uiConfirmWithE = uiConfirmWithE, -- 736
		uiBackSpace = uiBackSpace -- 737
	} -- 737
end -- 473
return ____exports -- 473