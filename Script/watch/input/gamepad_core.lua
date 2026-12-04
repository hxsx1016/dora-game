-- [ts]: gamepad_core.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 7
local Controller = ____Dora.Controller -- 7
local Node = ____Dora.Node -- 7
local Size = ____Dora.Size -- 7
local Vec2 = ____Dora.Vec2 -- 7
local ____aim_assist = require("Script.watch.input.aim_assist") -- 8
local snapConeAim = ____aim_assist.snapConeAim -- 8
local ____input_seq = require("Script.watch.input.input_seq") -- 9
local nextInputEventSeq = ____input_seq.nextInputEventSeq -- 9
local ____controls_config = require("Script.watch.controls_config") -- 10
local defaultControlSettings = ____controls_config.defaultControlSettings -- 13
local saveControlSettings = ____controls_config.saveControlSettings -- 14
local MAX_CONTROLLER_SLOTS = 4 -- 113
local STICK_MENU_DEADZONE = 0.55 -- 114
local MENU_REPEAT_INITIAL = 0.38 -- 115
local MENU_REPEAT_INTERVAL = 0.13 -- 116
local TRIGGER_PRESS_THRESHOLD = 0.35 -- 117
local TRIGGER_RELEASE_THRESHOLD = 0.2 -- 118
local STICK_SWITCH_MIN_THRESHOLD = 0.35 -- 119
local STICK_SWITCH_DEADZONE_MARGIN = 0.15 -- 120
local STICK_SWITCH_DELTA_THRESHOLD = 0.12 -- 121
local RETRY_HOLD_SEC = 0.55 -- 122
local BOTTLE_AIM_SPEED_UI = 460 -- 123
local function emptyRaw() -- 148
	return { -- 149
		a = false, -- 150
		b = false, -- 150
		x = false, -- 150
		y = false, -- 150
		up = false, -- 151
		down = false, -- 151
		left = false, -- 151
		right = false, -- 151
		lb = false, -- 152
		rb = false, -- 152
		ls = false, -- 152
		rs = false, -- 152
		back = false, -- 153
		start = false, -- 153
		leftX = 0, -- 154
		leftY = 0, -- 154
		rightX = 0, -- 154
		rightY = 0, -- 154
		lt = 0, -- 155
		rt = 0 -- 155
	} -- 155
end -- 148
local function clamp(v, lo, hi) -- 159
	return v < lo and lo or (v > hi and hi or v) -- 160
end -- 159
local function hypot(dx, dy) -- 163
	return math.sqrt(dx * dx + dy * dy) -- 164
end -- 163
local function safeButtonPressed(id, btn) -- 167
	if type(Controller) == "nil" then -- 167
		return false -- 168
	end -- 168
	return Controller:isButtonPressed(id, btn) -- 169
end -- 167
local function safeButtonDown(id, btn) -- 172
	if type(Controller) == "nil" then -- 172
		return false -- 173
	end -- 173
	return Controller:isButtonDown(id, btn) -- 174
end -- 172
local function safeAxis(id, axis) -- 177
	if type(Controller) == "nil" then -- 177
		return 0 -- 178
	end -- 178
	local v = Controller:getAxis(id, axis) -- 179
	return type(v) == "number" and v or 0 -- 180
end -- 177
____exports.GamepadRouter = __TS__Class() -- 183
local GamepadRouter = ____exports.GamepadRouter -- 183
GamepadRouter.name = "GamepadRouter" -- 183
function GamepadRouter.prototype.____constructor(self, sharedSettings) -- 270
	self.activeControllerId = 0 -- 185
	self.latchedButtons = {} -- 189
	self.ctx = { -- 191
		stageW = 1280, -- 192
		stageH = 720, -- 193
		uiScale = 1, -- 194
		modal = true, -- 195
		gameplayActive = false, -- 196
		reloadActive = false, -- 197
		craftActive = false, -- 198
		talentOfferCount = 0, -- 199
		childMode = false, -- 200
		allowDepth = false, -- 201
		canShoot = false, -- 202
		canBottleAim = false, -- 203
		playerRolling = false, -- 204
		inLowArch = false, -- 205
		inTowerEnd = false, -- 206
		playerFacing = 1, -- 207
		playerScreenX = 640, -- 208
		playerScreenY = 240, -- 209
		enemyTargets = {} -- 210
	} -- 210
	self.prevA = false -- 213
	self.prevB = false -- 214
	self.prevX = false -- 215
	self.prevY = false -- 216
	self.prevUp = false -- 217
	self.prevDown = false -- 218
	self.prevLeft = false -- 219
	self.prevRight = false -- 220
	self.prevLb = false -- 221
	self.prevRb = false -- 222
	self.prevLs = false -- 223
	self.prevRs = false -- 224
	self.prevBack = false -- 225
	self.prevStart = false -- 226
	self.ltPressed = false -- 227
	self.rtPressed = false -- 228
	self.prevLtPressed = false -- 229
	self.prevRtPressed = false -- 230
	self.stickBaselineInited = false -- 233
	self.prevLeftStickActive = false -- 234
	self.prevRightStickActive = false -- 235
	self.prevLeftX = 0 -- 236
	self.prevLeftY = 0 -- 237
	self.prevRightX = 0 -- 238
	self.prevRightY = 0 -- 239
	self.lastAxisCallbackValues = {} -- 240
	self.pendingActionSeq = 0 -- 241
	self.pendingMotionSeq = 0 -- 242
	self.chordLocked = false -- 244
	self.backHoldSec = 0 -- 245
	self.backRetryFired = false -- 246
	self.crouchToggled = false -- 248
	self.bottleCancelLock = false -- 249
	self.repeatDirX = 0 -- 251
	self.repeatDirY = 0 -- 252
	self.repeatTimer = 0 -- 253
	self.reloadStickCol = 0 -- 255
	self.reloadStickRow = 0 -- 256
	self.reloadStickTimer = 0 -- 257
	self.reloadStickArmed = false -- 258
	self.aimAngle = 0 -- 260
	self.lastPlayerFacing = 1 -- 261
	self.aimX = 640 -- 262
	self.aimY = 260 -- 263
	self.bottleOffsetX = 160 -- 264
	self.bottleOffsetY = 0 -- 265
	self.wasBottleAiming = false -- 266
	self.lastDt = 1 / 60 -- 268
	self.settings = sharedSettings ~= nil and sharedSettings or defaultControlSettings() -- 271
end -- 270
function GamepadRouter.prototype.attach(self, parent) -- 274
	if self.listenerNode ~= nil then -- 274
		return -- 276
	end -- 276
	local n = Node() -- 278
	n.size = Size(0, 0) -- 279
	n.position = Vec2(0, 0) -- 280
	n.order = 115 -- 281
	n.controllerEnabled = true -- 282
	n.touchEnabled = false -- 283
	n:onButtonDown(function(controllerId, buttonName) -- 285
		self.activeControllerId = controllerId -- 286
		self.latchedButtons[buttonName] = true -- 287
		self.pendingActionSeq = nextInputEventSeq() -- 288
	end) -- 285
	n:onAxis(function(controllerId, axisName, value) -- 291
		local key = (tostring(controllerId) .. ":") .. axisName -- 292
		local prev = self.lastAxisCallbackValues[key] -- 293
		self.lastAxisCallbackValues[key] = value -- 294
		if math.abs(value) > STICK_SWITCH_MIN_THRESHOLD then -- 294
			self.activeControllerId = controllerId -- 296
		end -- 296
		if prev == nil then -- 296
			return -- 299
		end -- 299
		local crossedUp = math.abs(value) >= STICK_SWITCH_MIN_THRESHOLD and math.abs(prev) < STICK_SWITCH_MIN_THRESHOLD -- 301
		local movedSignificantly = math.abs(value) >= STICK_SWITCH_MIN_THRESHOLD and math.abs(value - prev) >= STICK_SWITCH_DELTA_THRESHOLD -- 302
		if crossedUp or movedSignificantly then -- 302
			self.pendingMotionSeq = nextInputEventSeq() -- 305
		end -- 305
	end) -- 291
	n:addTo(parent) -- 309
	self.listenerNode = n -- 310
end -- 274
function GamepadRouter.prototype.setSimulatedState(self, state) -- 313
	self.simState = state -- 314
end -- 313
function GamepadRouter.prototype.toggleLayout(self) -- 317
	self.settings.gamepadLayout = self.settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 318
	saveControlSettings(self.settings) -- 319
	return self.settings.gamepadLayout -- 320
end -- 317
function GamepadRouter.prototype.toggleAimAssist(self) -- 323
	self.settings.aimAssist = not self.settings.aimAssist -- 324
	saveControlSettings(self.settings) -- 325
	return self.settings.aimAssist -- 326
end -- 323
function GamepadRouter.prototype.toggleCrouchMode(self) -- 329
	self.settings.crouchToggle = not self.settings.crouchToggle -- 330
	if not self.settings.crouchToggle then -- 330
		self.crouchToggled = false -- 332
	end -- 332
	saveControlSettings(self.settings) -- 334
	return self.settings.crouchToggle -- 335
end -- 329
function GamepadRouter.prototype.setFrameContext(self, next, dt) -- 338
	self.lastDt = math.min( -- 339
		0.05, -- 339
		math.max(0.001, dt) -- 339
	) -- 339
	local wasChild = self.ctx.childMode -- 340
	local wasReload = self.ctx.reloadActive -- 341
	self.ctx = next -- 342
	if wasChild ~= next.childMode or next.modal then -- 342
		self.crouchToggled = false -- 344
	end -- 344
	if next.reloadActive and not wasReload then -- 344
		self.reloadStickCol = 0 -- 347
		self.reloadStickRow = 0 -- 348
		self.reloadStickTimer = 0 -- 349
		self.reloadStickArmed = false -- 350
	end -- 350
	if not next.canBottleAim then -- 350
		self.wasBottleAiming = false -- 353
		self.bottleCancelLock = false -- 354
	end -- 354
end -- 338
function GamepadRouter.prototype.clearTransient(self) -- 358
	self.latchedButtons = {} -- 359
	self.pendingActionSeq = 0 -- 360
	self.pendingMotionSeq = 0 -- 361
	self.backHoldSec = 0 -- 362
	self.backRetryFired = false -- 363
	self.chordLocked = false -- 364
	self.crouchToggled = false -- 365
	self.bottleCancelLock = false -- 366
	self.wasBottleAiming = false -- 367
	self.repeatDirX = 0 -- 368
	self.repeatDirY = 0 -- 369
	self.repeatTimer = 0 -- 370
end -- 358
function GamepadRouter.prototype.sampleRaw(self) -- 373
	if self.simState ~= nil then -- 373
		local s = self.simState -- 375
		return { -- 376
			a = s.a == true, -- 377
			b = s.b == true, -- 378
			x = s.x == true, -- 379
			y = s.y == true, -- 380
			up = s.up == true, -- 381
			down = s.down == true, -- 382
			left = s.left == true, -- 383
			right = s.right == true, -- 384
			lb = s.lb == true, -- 385
			rb = s.rb == true, -- 386
			ls = s.ls == true, -- 387
			rs = s.rs == true, -- 388
			back = s.back == true, -- 389
			start = s.start == true, -- 390
			leftX = s.leftX or 0, -- 391
			leftY = s.leftY or 0, -- 392
			rightX = s.rightX or 0, -- 393
			rightY = s.rightY or 0, -- 394
			lt = s.lt or 0, -- 395
			rt = s.rt or 0 -- 396
		} -- 396
	end -- 396
	local out = emptyRaw() -- 400
	if type(Controller) == "nil" then -- 400
		return out -- 402
	end -- 402
	local cid = 0 -- 405
	do -- 405
		cid = 0 -- 406
		while cid < MAX_CONTROLLER_SLOTS do -- 406
			local a = safeButtonPressed(cid, "a") or safeButtonDown(cid, "a") -- 407
			local b = safeButtonPressed(cid, "b") or safeButtonDown(cid, "b") -- 408
			local x = safeButtonPressed(cid, "x") or safeButtonDown(cid, "x") -- 409
			local y = safeButtonPressed(cid, "y") or safeButtonDown(cid, "y") -- 410
			local up = safeButtonPressed(cid, "dpup") or safeButtonDown(cid, "dpup") -- 411
			local down = safeButtonPressed(cid, "dpdown") or safeButtonDown(cid, "dpdown") -- 412
			local left = safeButtonPressed(cid, "dpleft") or safeButtonDown(cid, "dpleft") -- 413
			local right = safeButtonPressed(cid, "dpright") or safeButtonDown(cid, "dpright") -- 414
			local lb = safeButtonPressed(cid, "leftshoulder") or safeButtonDown(cid, "leftshoulder") -- 415
			local rb = safeButtonPressed(cid, "rightshoulder") or safeButtonDown(cid, "rightshoulder") -- 416
			local ls = safeButtonPressed(cid, "leftstick") or safeButtonDown(cid, "leftstick") -- 417
			local rs = safeButtonPressed(cid, "rightstick") or safeButtonDown(cid, "rightstick") -- 418
			local back = safeButtonPressed(cid, "back") or safeButtonDown(cid, "back") -- 419
			local start = safeButtonPressed(cid, "start") or safeButtonDown(cid, "start") -- 420
			local lx = safeAxis(cid, "leftx") -- 422
			local ly = safeAxis(cid, "lefty") -- 423
			local rx = safeAxis(cid, "rightx") -- 424
			local ry = safeAxis(cid, "righty") -- 425
			local lt = math.max( -- 426
				0, -- 426
				safeAxis(cid, "lefttrigger") -- 426
			) -- 426
			local rt = math.max( -- 427
				0, -- 427
				safeAxis(cid, "righttrigger") -- 427
			) -- 427
			local anyBtn = a or b or x or y or up or down or left or right or lb or rb or ls or rs or back or start -- 429
			local anyAxis = math.abs(lx) > 0.25 or math.abs(ly) > 0.25 or math.abs(rx) > 0.25 or math.abs(ry) > 0.25 or lt > 0.25 or rt > 0.25 -- 430
			if anyBtn or anyAxis then -- 430
				self.activeControllerId = cid -- 432
			end -- 432
			if a then -- 432
				out.a = true -- 434
			end -- 434
			if b then -- 434
				out.b = true -- 435
			end -- 435
			if x then -- 435
				out.x = true -- 436
			end -- 436
			if y then -- 436
				out.y = true -- 437
			end -- 437
			if up then -- 437
				out.up = true -- 438
			end -- 438
			if down then -- 438
				out.down = true -- 439
			end -- 439
			if left then -- 439
				out.left = true -- 440
			end -- 440
			if right then -- 440
				out.right = true -- 441
			end -- 441
			if lb then -- 441
				out.lb = true -- 442
			end -- 442
			if rb then -- 442
				out.rb = true -- 443
			end -- 443
			if ls then -- 443
				out.ls = true -- 444
			end -- 444
			if rs then -- 444
				out.rs = true -- 445
			end -- 445
			if back then -- 445
				out.back = true -- 446
			end -- 446
			if start then -- 446
				out.start = true -- 447
			end -- 447
			if math.abs(lx) > math.abs(out.leftX) then -- 447
				out.leftX = lx -- 449
			end -- 449
			if math.abs(ly) > math.abs(out.leftY) then -- 449
				out.leftY = ly -- 450
			end -- 450
			if math.abs(rx) > math.abs(out.rightX) then -- 450
				out.rightX = rx -- 451
			end -- 451
			if math.abs(ry) > math.abs(out.rightY) then -- 451
				out.rightY = ry -- 452
			end -- 452
			if lt > out.lt then -- 452
				out.lt = lt -- 453
			end -- 453
			if rt > out.rt then -- 453
				out.rt = rt -- 454
			end -- 454
			cid = cid + 1 -- 406
		end -- 406
	end -- 406
	if self.latchedButtons.a then -- 406
		out.a = true -- 457
	end -- 457
	if self.latchedButtons.b then -- 457
		out.b = true -- 458
	end -- 458
	if self.latchedButtons.x then -- 458
		out.x = true -- 459
	end -- 459
	if self.latchedButtons.y then -- 459
		out.y = true -- 460
	end -- 460
	if self.latchedButtons.dpup then -- 460
		out.up = true -- 461
	end -- 461
	if self.latchedButtons.dpdown then -- 461
		out.down = true -- 462
	end -- 462
	if self.latchedButtons.dpleft then -- 462
		out.left = true -- 463
	end -- 463
	if self.latchedButtons.dpright then -- 463
		out.right = true -- 464
	end -- 464
	if self.latchedButtons.leftshoulder then -- 464
		out.lb = true -- 465
	end -- 465
	if self.latchedButtons.rightshoulder then -- 465
		out.rb = true -- 466
	end -- 466
	if self.latchedButtons.leftstick then -- 466
		out.ls = true -- 467
	end -- 467
	if self.latchedButtons.rightstick then -- 467
		out.rs = true -- 468
	end -- 468
	if self.latchedButtons.back then -- 468
		out.back = true -- 469
	end -- 469
	if self.latchedButtons.start then -- 469
		out.start = true -- 470
	end -- 470
	self.latchedButtons = {} -- 471
	return out -- 473
end -- 373
function GamepadRouter.prototype.consumeSnapshot(self) -- 476
	local dt = self.lastDt -- 477
	local raw = self:sampleRaw() -- 478
	local ____table_ltPressed_0 -- 480
	if self.ltPressed then -- 480
		____table_ltPressed_0 = raw.lt > TRIGGER_RELEASE_THRESHOLD -- 480
	else -- 480
		____table_ltPressed_0 = raw.lt > TRIGGER_PRESS_THRESHOLD -- 480
	end -- 480
	local ltNow = ____table_ltPressed_0 -- 480
	local ____table_rtPressed_1 -- 481
	if self.rtPressed then -- 481
		____table_rtPressed_1 = raw.rt > TRIGGER_RELEASE_THRESHOLD -- 481
	else -- 481
		____table_rtPressed_1 = raw.rt > TRIGGER_PRESS_THRESHOLD -- 481
	end -- 481
	local rtNow = ____table_rtPressed_1 -- 481
	self.ltPressed = ltNow -- 482
	self.rtPressed = rtNow -- 483
	local aPressed = raw.a and not self.prevA -- 485
	local bPressed = raw.b and not self.prevB -- 486
	local xPressed = raw.x and not self.prevX -- 487
	local yPressed = raw.y and not self.prevY -- 488
	local upPressed = raw.up and not self.prevUp -- 489
	local downPressed = raw.down and not self.prevDown -- 490
	local leftPressed = raw.left and not self.prevLeft -- 491
	local rightPressed = raw.right and not self.prevRight -- 492
	local lbPressed = raw.lb and not self.prevLb -- 493
	local rbPressed = raw.rb and not self.prevRb -- 494
	local lsPressed = raw.ls and not self.prevLs -- 495
	local rsPressed = raw.rs and not self.prevRs -- 496
	local backPressed = raw.back and not self.prevBack -- 497
	local startPressed = raw.start and not self.prevStart -- 498
	local ltEdge = ltNow and not self.prevLtPressed -- 499
	local rtEdge = rtNow and not self.prevRtPressed -- 500
	local dzL = self.settings.deadzoneLeft -- 502
	local dzR = self.settings.deadzoneRight -- 503
	local lMag = hypot(raw.leftX, raw.leftY) -- 504
	local rMag = hypot(raw.rightX, raw.rightY) -- 505
	local hadGamepadHeld = raw.a or raw.b or raw.x or raw.y or raw.up or raw.down or raw.left or raw.right or raw.lb or raw.rb or raw.ls or raw.rs or raw.back or raw.start or ltNow or rtNow or lMag > dzL or rMag > dzR -- 506
	local anyButtonPressed = aPressed or bPressed or xPressed or yPressed or startPressed or lbPressed or rbPressed -- 511
	local anyActionEdge = anyButtonPressed or upPressed or downPressed or leftPressed or rightPressed or lsPressed or rsPressed or backPressed or ltEdge or rtEdge -- 512
	local stickSwitchL = math.max(dzL + STICK_SWITCH_DEADZONE_MARGIN, STICK_SWITCH_MIN_THRESHOLD) -- 515
	local stickSwitchR = math.max(dzR + STICK_SWITCH_DEADZONE_MARGIN, STICK_SWITCH_MIN_THRESHOLD) -- 516
	local leftStickActive = lMag >= stickSwitchL -- 517
	local rightStickActive = rMag >= stickSwitchR -- 518
	local stickIntent = false -- 520
	if not self.stickBaselineInited and self.simState == nil then -- 520
		self.stickBaselineInited = true -- 523
		self.prevLeftStickActive = leftStickActive -- 524
		self.prevRightStickActive = rightStickActive -- 525
		self.prevLeftX = raw.leftX -- 526
		self.prevLeftY = raw.leftY -- 527
		self.prevRightX = raw.rightX -- 528
		self.prevRightY = raw.rightY -- 529
	else -- 529
		self.stickBaselineInited = true -- 531
		local leftDelta = hypot(raw.leftX - self.prevLeftX, raw.leftY - self.prevLeftY) -- 532
		local rightDelta = hypot(raw.rightX - self.prevRightX, raw.rightY - self.prevRightY) -- 533
		local leftIntent = leftStickActive and (not self.prevLeftStickActive or leftDelta >= STICK_SWITCH_DELTA_THRESHOLD) -- 534
		local rightIntent = rightStickActive and (not self.prevRightStickActive or rightDelta >= STICK_SWITCH_DELTA_THRESHOLD) -- 536
		stickIntent = leftIntent or rightIntent -- 538
		self.prevLeftStickActive = leftStickActive -- 539
		self.prevRightStickActive = rightStickActive -- 540
		self.prevLeftX = raw.leftX -- 541
		self.prevLeftY = raw.leftY -- 542
		self.prevRightX = raw.rightX -- 543
		self.prevRightY = raw.rightY -- 544
	end -- 544
	local gamepadActionSeq = self.pendingActionSeq -- 547
	local gamepadMotionSeq = self.pendingMotionSeq -- 548
	self.pendingActionSeq = 0 -- 549
	self.pendingMotionSeq = 0 -- 550
	if anyActionEdge and gamepadActionSeq == 0 then -- 550
		gamepadActionSeq = nextInputEventSeq() -- 552
	end -- 552
	if stickIntent and gamepadMotionSeq == 0 then -- 552
		gamepadMotionSeq = nextInputEventSeq() -- 555
	end -- 555
	local hadGamepadInput = gamepadActionSeq > 0 or gamepadMotionSeq > 0 -- 557
	local pausePressed = false -- 560
	local retryPressed = false -- 561
	if raw.back and raw.start then -- 561
		self.chordLocked = true -- 563
		self.backHoldSec = 0 -- 564
		self.backRetryFired = false -- 565
	elseif self.chordLocked then -- 565
		if not raw.back and not raw.start then -- 565
			self.chordLocked = false -- 568
		end -- 568
		self.backHoldSec = 0 -- 570
		self.backRetryFired = false -- 571
	else -- 571
		if startPressed and not raw.back then -- 571
			pausePressed = true -- 574
		end -- 574
		if raw.back and not raw.start and self.ctx.gameplayActive and not self.ctx.modal and not self.ctx.inTowerEnd then -- 574
			self.backHoldSec = self.backHoldSec + dt -- 577
			if self.backHoldSec >= RETRY_HOLD_SEC and not self.backRetryFired then -- 577
				retryPressed = true -- 579
				self.backRetryFired = true -- 580
			end -- 580
		else -- 580
			self.backHoldSec = 0 -- 583
			self.backRetryFired = false -- 584
		end -- 584
	end -- 584
	local retryHoldProgress = raw.back and not self.chordLocked and not raw.start and self.ctx.gameplayActive and not self.ctx.modal and clamp(self.backHoldSec / RETRY_HOLD_SEC, 0, 1) or 0 -- 587
	local dpadX = (raw.right and 1 or 0) - (raw.left and 1 or 0) -- 592
	local dpadY = (raw.down and 1 or 0) - (raw.up and 1 or 0) -- 593
	local stickMoveX = 0 -- 594
	local stickMoveY = 0 -- 595
	local stickSlowWalk = false -- 596
	if lMag > dzL then -- 596
		local normMag = clamp( -- 598
			(lMag - dzL) / math.max(0.05, 1 - dzL), -- 598
			0, -- 598
			1 -- 598
		) -- 598
		local nx = raw.leftX / lMag -- 599
		local ny = raw.leftY / lMag -- 600
		if self.ctx.allowDepth then -- 600
			local maxAxis = math.max( -- 602
				math.abs(nx), -- 602
				math.abs(ny), -- 602
				0.001 -- 602
			) -- 602
			stickMoveX = clamp(nx / maxAxis * normMag, -1, 1) -- 603
			stickMoveY = clamp(ny / maxAxis * normMag, -1, 1) -- 604
		else -- 604
			if math.abs(raw.leftX) > dzL * 0.85 then -- 604
				stickMoveX = raw.leftX > 0 and 1 or -1 -- 607
				if lMag < 0.56 then -- 607
					stickSlowWalk = true -- 609
				end -- 609
			end -- 609
			if raw.leftY > 0.65 and math.abs(raw.leftY) > math.abs(raw.leftX) * 1.15 then -- 609
				stickMoveY = 1 -- 613
			elseif raw.leftY < -0.65 and math.abs(raw.leftY) > math.abs(raw.leftX) * 1.15 then -- 613
				stickMoveY = -1 -- 615
			end -- 615
		end -- 615
	end -- 615
	local bottleSteerLocksMove = self.ctx.gameplayActive and self.ctx.childMode and self.ctx.canBottleAim and (rtNow or raw.x) and not self.bottleCancelLock and rMag <= dzR -- 619
	local moveX = bottleSteerLocksMove and 0 or (dpadX ~= 0 and dpadX or stickMoveX) -- 621
	local moveY = bottleSteerLocksMove and 0 or (dpadY ~= 0 and dpadY or stickMoveY) -- 622
	local sMenuX = math.abs(raw.leftX) >= STICK_MENU_DEADZONE and (raw.leftX > 0 and 1 or -1) or 0 -- 625
	local sMenuY = math.abs(raw.leftY) >= STICK_MENU_DEADZONE and (raw.leftY > 0 and 1 or -1) or 0 -- 626
	local stickNavX = 0 -- 627
	local stickNavY = 0 -- 628
	if sMenuX == 0 and sMenuY == 0 then -- 628
		self.repeatDirX = 0 -- 630
		self.repeatDirY = 0 -- 631
		self.repeatTimer = 0 -- 632
	elseif sMenuX ~= self.repeatDirX or sMenuY ~= self.repeatDirY then -- 632
		self.repeatDirX = sMenuX -- 634
		self.repeatDirY = sMenuY -- 635
		self.repeatTimer = MENU_REPEAT_INITIAL -- 636
		stickNavX = sMenuX -- 637
		stickNavY = sMenuY -- 638
	else -- 638
		self.repeatTimer = self.repeatTimer - dt -- 640
		if self.repeatTimer <= 0 then -- 640
			self.repeatTimer = MENU_REPEAT_INTERVAL -- 642
			stickNavX = sMenuX -- 643
			stickNavY = sMenuY -- 644
		end -- 644
	end -- 644
	local navUp = upPressed or stickNavY < 0 -- 648
	local navDown = downPressed or stickNavY > 0 -- 649
	local navLeft = leftPressed or stickNavX < 0 -- 650
	local navRight = rightPressed or stickNavX > 0 -- 651
	local ____temp_2 -- 652
	if self.settings.gamepadLayout == "nintendo" then -- 652
		____temp_2 = bPressed -- 652
	else -- 652
		____temp_2 = aPressed -- 652
	end -- 652
	local navConfirm = ____temp_2 -- 652
	local ____temp_3 -- 653
	if self.settings.gamepadLayout == "nintendo" then -- 653
		____temp_3 = aPressed -- 653
	else -- 653
		____temp_3 = bPressed -- 653
	end -- 653
	local navBack = ____temp_3 -- 653
	local navPrevTab = lbPressed -- 654
	local navNextTab = rbPressed -- 655
	local reloadDirCol = 0 -- 658
	local reloadDirRow = 0 -- 659
	local reloadStepEdge = false -- 660
	local reloadAutoStep = false -- 661
	if self.ctx.reloadActive then -- 661
		local dpCol = (rightPressed and 1 or 0) - (leftPressed and 1 or 0) -- 663
		local dpRow = (upPressed and 1 or 0) - (downPressed and 1 or 0) -- 664
		if dpCol ~= 0 or dpRow ~= 0 then -- 664
			reloadDirCol = dpCol -- 666
			reloadDirRow = dpRow -- 667
			reloadStepEdge = true -- 668
		else -- 668
			local rMagL = hypot(raw.leftX, raw.leftY) -- 670
			if rMagL >= 0.45 then -- 670
				local ux = raw.leftX / rMagL -- 672
				local uy = -raw.leftY / rMagL -- 673
				local qCol = ux > 0.38 and 1 or (ux < -0.38 and -1 or 0) -- 674
				local qRow = uy > 0.38 and 1 or (uy < -0.38 and -1 or 0) -- 675
				if qCol ~= self.reloadStickCol or qRow ~= self.reloadStickRow then -- 675
					self.reloadStickCol = qCol -- 677
					self.reloadStickRow = qRow -- 678
					self.reloadStickTimer = 0.24 -- 679
					self.reloadStickArmed = true -- 680
					reloadDirCol = qCol -- 681
					reloadDirRow = qRow -- 682
					reloadStepEdge = true -- 683
					reloadAutoStep = true -- 684
				elseif self.reloadStickArmed then -- 684
					self.reloadStickTimer = self.reloadStickTimer - dt -- 686
					if self.reloadStickTimer <= 0 then -- 686
						self.reloadStickTimer = 0.16 -- 688
						reloadDirCol = qCol -- 689
						reloadDirRow = qRow -- 690
						reloadStepEdge = true -- 691
						reloadAutoStep = true -- 692
					end -- 692
				end -- 692
			else -- 692
				self.reloadStickCol = 0 -- 696
				self.reloadStickRow = 0 -- 697
				self.reloadStickTimer = 0 -- 698
				self.reloadStickArmed = false -- 699
			end -- 699
		end -- 699
	end -- 699
	local ____temp_4 -- 703
	if self.settings.gamepadLayout == "nintendo" then -- 703
		____temp_4 = bPressed -- 703
	else -- 703
		____temp_4 = aPressed -- 703
	end -- 703
	local gpReloadConfirmBtn = ____temp_4 -- 703
	local ____temp_5 -- 704
	if self.settings.gamepadLayout == "nintendo" then -- 704
		____temp_5 = aPressed -- 704
	else -- 704
		____temp_5 = bPressed -- 704
	end -- 704
	local gpReloadResetBtn = ____temp_5 -- 704
	local reloadConfirm = self.ctx.reloadActive and (gpReloadConfirmBtn or yPressed or rtEdge) -- 705
	local reloadReset = self.ctx.reloadActive and (gpReloadResetBtn or xPressed) -- 706
	local talentDelta = 0 -- 709
	local talentConfirm = false -- 710
	if self.ctx.talentOfferCount > 0 and not self.ctx.reloadActive and not self.ctx.craftActive then -- 710
		if lbPressed then -- 710
			talentDelta = talentDelta - 1 -- 712
		end -- 712
		if rbPressed then -- 712
			talentDelta = talentDelta + 1 -- 713
		end -- 713
		if lsPressed or rsPressed or raw.lb and rbPressed or raw.rb and lbPressed then -- 713
			talentConfirm = true -- 715
		end -- 715
	end -- 715
	local gpActive = self.ctx.gameplayActive and not self.ctx.modal and not self.ctx.reloadActive and not self.ctx.craftActive -- 720
	local jumpHeld = false -- 721
	local jumpPressed = false -- 722
	local crouchHeld = false -- 723
	local crouchPressed = false -- 724
	local coverHeld = false -- 725
	local interactHeld = false -- 726
	local interactPressed = false -- 727
	local aimHeld = false -- 728
	local aimPressed = false -- 729
	local bottleCanceled = false -- 730
	local fireHeld = false -- 731
	local firePressed = false -- 732
	local flareHeld = false -- 733
	local flarePressed = false -- 734
	local artifactPressed = false -- 735
	if gpActive then -- 735
		jumpHeld = raw.a -- 738
		jumpPressed = aPressed -- 739
		if self.settings.crouchToggle and self.ctx.childMode then -- 739
			if bPressed and not self.wasBottleAiming then -- 739
				self.crouchToggled = not self.crouchToggled -- 743
				crouchPressed = true -- 744
			end -- 744
			crouchHeld = self.crouchToggled -- 746
		else -- 746
			crouchHeld = raw.b and not self.wasBottleAiming -- 748
			crouchPressed = bPressed and not self.wasBottleAiming -- 749
		end -- 749
		coverHeld = ltNow or raw.lb or self.ctx.childMode and stickSlowWalk -- 752
		interactHeld = raw.y or raw.rb -- 753
		interactPressed = yPressed or rbPressed -- 754
		if self.ctx.childMode then -- 754
			local rawBottleBtn = rtNow or raw.x -- 757
			if self.ctx.canBottleAim then -- 757
				if self.bottleCancelLock then -- 757
					if not rawBottleBtn then -- 757
						self.bottleCancelLock = false -- 761
					end -- 761
					aimHeld = false -- 763
				elseif rawBottleBtn and bPressed and self.wasBottleAiming then -- 763
					bottleCanceled = true -- 765
					self.bottleCancelLock = true -- 766
					self.wasBottleAiming = false -- 767
					aimHeld = false -- 768
				else -- 768
					aimHeld = rawBottleBtn -- 770
					aimPressed = (rtEdge or xPressed) and not self.wasBottleAiming -- 771
					self.wasBottleAiming = rawBottleBtn -- 772
				end -- 772
			else -- 772
				self.wasBottleAiming = false -- 775
				self.bottleCancelLock = false -- 776
			end -- 776
		else -- 776
			fireHeld = rtNow or raw.x -- 779
			firePressed = rtEdge or xPressed -- 780
			flareHeld = raw.b or raw.rs and self.ctx.talentOfferCount == 0 -- 781
			flarePressed = bPressed or rsPressed and self.ctx.talentOfferCount == 0 -- 782
			if lsPressed and self.ctx.talentOfferCount == 0 then -- 782
				artifactPressed = true -- 784
			end -- 784
		end -- 784
	end -- 784
	local hasAim = false -- 790
	local scale = math.max(0.25, self.ctx.uiScale) -- 791
	if gpActive and not self.ctx.childMode and self.ctx.canShoot then -- 791
		if rMag > dzR then -- 791
			self.aimAngle = math.atan(-raw.rightY, raw.rightX) -- 794
		elseif self.ctx.playerFacing ~= self.lastPlayerFacing then -- 794
			self.aimAngle = self.ctx.playerFacing >= 0 and 0 or math.pi -- 796
		end -- 796
		self.lastPlayerFacing = self.ctx.playerFacing -- 798
		local pt = snapConeAim( -- 799
			self.ctx.playerScreenX, -- 800
			self.ctx.playerScreenY, -- 801
			math.cos(self.aimAngle), -- 802
			math.sin(self.aimAngle), -- 803
			215 * scale, -- 804
			self.ctx.stageW, -- 805
			self.ctx.stageH, -- 806
			self.ctx.enemyTargets, -- 807
			self.settings.aimAssist -- 808
		) -- 808
		self.aimX = pt.x -- 810
		self.aimY = pt.y -- 811
		hasAim = true -- 812
	elseif gpActive and self.ctx.childMode and self.ctx.canBottleAim then -- 812
		if aimPressed then -- 812
			self.bottleOffsetX = self.ctx.playerFacing * 155 * scale -- 815
			self.bottleOffsetY = 0 -- 816
		end -- 816
		if aimHeld then -- 816
			local steerX = rMag > dzR and raw.rightX or (lMag > dzL and raw.leftX or 0) -- 819
			local steerY = rMag > dzR and -raw.rightY or (lMag > dzL and -raw.leftY or 0) -- 820
			self.bottleOffsetX = clamp(self.bottleOffsetX + steerX * BOTTLE_AIM_SPEED_UI * scale * dt, -self.ctx.stageW * 0.48, self.ctx.stageW * 0.48) -- 821
			self.bottleOffsetY = clamp(self.bottleOffsetY + steerY * BOTTLE_AIM_SPEED_UI * 0.7 * scale * dt, -self.ctx.stageH * 0.35, self.ctx.stageH * 0.45) -- 826
			self.aimX = clamp( -- 831
				self.ctx.playerScreenX + self.bottleOffsetX, -- 831
				16, -- 831
				math.max(32, self.ctx.stageW - 16) -- 831
			) -- 831
			self.aimY = clamp( -- 832
				self.ctx.playerScreenY + self.bottleOffsetY, -- 832
				16, -- 832
				math.max(32, self.ctx.stageH - 16) -- 832
			) -- 832
			hasAim = true -- 833
		end -- 833
	end -- 833
	self.prevA = raw.a -- 837
	self.prevB = raw.b -- 838
	self.prevX = raw.x -- 839
	self.prevY = raw.y -- 840
	self.prevUp = raw.up -- 841
	self.prevDown = raw.down -- 842
	self.prevLeft = raw.left -- 843
	self.prevRight = raw.right -- 844
	self.prevLb = raw.lb -- 845
	self.prevRb = raw.rb -- 846
	self.prevLs = raw.ls -- 847
	self.prevRs = raw.rs -- 848
	self.prevBack = raw.back -- 849
	self.prevStart = raw.start -- 850
	self.prevLtPressed = ltNow -- 851
	self.prevRtPressed = rtNow -- 852
	return { -- 854
		hadGamepadInput = hadGamepadInput, -- 855
		hadGamepadHeld = hadGamepadHeld, -- 856
		gamepadActionSeq = gamepadActionSeq, -- 857
		gamepadMotionSeq = gamepadMotionSeq, -- 858
		anyButtonPressed = anyButtonPressed, -- 859
		moveX = moveX, -- 860
		moveY = moveY, -- 861
		jumpHeld = jumpHeld, -- 862
		jumpPressed = jumpPressed, -- 863
		crouchHeld = crouchHeld, -- 864
		crouchPressed = crouchPressed, -- 865
		coverHeld = coverHeld, -- 866
		interactHeld = interactHeld, -- 867
		interactPressed = interactPressed, -- 868
		aimHeld = aimHeld, -- 869
		aimPressed = aimPressed, -- 870
		bottleCanceled = bottleCanceled, -- 871
		fireHeld = fireHeld, -- 872
		firePressed = firePressed, -- 873
		flareHeld = flareHeld, -- 874
		flarePressed = flarePressed, -- 875
		pausePressed = pausePressed, -- 876
		retryPressed = retryPressed, -- 877
		retryHoldProgress = retryHoldProgress, -- 878
		artifactPressed = artifactPressed, -- 879
		hasAim = hasAim, -- 880
		aimX = self.aimX, -- 881
		aimY = self.aimY, -- 882
		navUp = navUp, -- 883
		navDown = navDown, -- 884
		navLeft = navLeft, -- 885
		navRight = navRight, -- 886
		navConfirm = navConfirm, -- 887
		navBack = navBack, -- 888
		navPrevTab = navPrevTab, -- 889
		navNextTab = navNextTab, -- 890
		reloadDirCol = reloadDirCol, -- 891
		reloadDirRow = reloadDirRow, -- 892
		reloadStepEdge = reloadStepEdge, -- 893
		reloadAutoStep = reloadAutoStep, -- 894
		reloadConfirm = reloadConfirm, -- 895
		reloadReset = reloadReset, -- 896
		talentDelta = talentDelta, -- 897
		talentConfirm = talentConfirm -- 898
	} -- 898
end -- 476
return ____exports -- 476
