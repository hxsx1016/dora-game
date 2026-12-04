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
local MAX_CONTROLLER_SLOTS = 4 -- 118
local STICK_MENU_DEADZONE = 0.55 -- 119
local MENU_REPEAT_INITIAL = 0.38 -- 120
local MENU_REPEAT_INTERVAL = 0.13 -- 121
local TRIGGER_PRESS_THRESHOLD = 0.35 -- 122
local TRIGGER_RELEASE_THRESHOLD = 0.2 -- 123
local STICK_SWITCH_MIN_THRESHOLD = 0.35 -- 124
local STICK_SWITCH_DEADZONE_MARGIN = 0.15 -- 125
local STICK_SWITCH_DELTA_THRESHOLD = 0.12 -- 126
local RETRY_HOLD_SEC = 0.55 -- 127
local BOTTLE_AIM_SPEED_UI = 460 -- 128
local function emptyRaw() -- 153
	return { -- 154
		a = false, -- 155
		b = false, -- 155
		x = false, -- 155
		y = false, -- 155
		up = false, -- 156
		down = false, -- 156
		left = false, -- 156
		right = false, -- 156
		lb = false, -- 157
		rb = false, -- 157
		ls = false, -- 157
		rs = false, -- 157
		back = false, -- 158
		start = false, -- 158
		leftX = 0, -- 159
		leftY = 0, -- 159
		rightX = 0, -- 159
		rightY = 0, -- 159
		lt = 0, -- 160
		rt = 0 -- 160
	} -- 160
end -- 153
local function clamp(v, lo, hi) -- 164
	return v < lo and lo or (v > hi and hi or v) -- 165
end -- 164
local function hypot(dx, dy) -- 168
	return math.sqrt(dx * dx + dy * dy) -- 169
end -- 168
local function safeButtonPressed(id, btn) -- 172
	if type(Controller) == "nil" then -- 172
		return false -- 173
	end -- 173
	return Controller:isButtonPressed(id, btn) -- 174
end -- 172
local function safeButtonDown(id, btn) -- 177
	if type(Controller) == "nil" then -- 177
		return false -- 178
	end -- 178
	return Controller:isButtonDown(id, btn) -- 179
end -- 177
local function safeAxis(id, axis) -- 182
	if type(Controller) == "nil" then -- 182
		return 0 -- 183
	end -- 183
	local v = Controller:getAxis(id, axis) -- 184
	return type(v) == "number" and v or 0 -- 185
end -- 182
____exports.GamepadRouter = __TS__Class() -- 188
local GamepadRouter = ____exports.GamepadRouter -- 188
GamepadRouter.name = "GamepadRouter" -- 188
function GamepadRouter.prototype.____constructor(self, sharedSettings) -- 275
	self.activeControllerId = 0 -- 190
	self.latchedButtons = {} -- 194
	self.ctx = { -- 196
		stageW = 1280, -- 197
		stageH = 720, -- 198
		uiScale = 1, -- 199
		modal = true, -- 200
		gameplayActive = false, -- 201
		reloadActive = false, -- 202
		craftActive = false, -- 203
		talentOfferCount = 0, -- 204
		childMode = false, -- 205
		allowDepth = false, -- 206
		canShoot = false, -- 207
		canBottleAim = false, -- 208
		playerRolling = false, -- 209
		inLowArch = false, -- 210
		inTowerEnd = false, -- 211
		playerFacing = 1, -- 212
		playerScreenX = 640, -- 213
		playerScreenY = 240, -- 214
		enemyTargets = {} -- 215
	} -- 215
	self.prevA = false -- 218
	self.prevB = false -- 219
	self.prevX = false -- 220
	self.prevY = false -- 221
	self.prevUp = false -- 222
	self.prevDown = false -- 223
	self.prevLeft = false -- 224
	self.prevRight = false -- 225
	self.prevLb = false -- 226
	self.prevRb = false -- 227
	self.prevLs = false -- 228
	self.prevRs = false -- 229
	self.prevBack = false -- 230
	self.prevStart = false -- 231
	self.ltPressed = false -- 232
	self.rtPressed = false -- 233
	self.prevLtPressed = false -- 234
	self.prevRtPressed = false -- 235
	self.stickBaselineInited = false -- 238
	self.prevLeftStickActive = false -- 239
	self.prevRightStickActive = false -- 240
	self.prevLeftX = 0 -- 241
	self.prevLeftY = 0 -- 242
	self.prevRightX = 0 -- 243
	self.prevRightY = 0 -- 244
	self.lastAxisCallbackValues = {} -- 245
	self.pendingActionSeq = 0 -- 246
	self.pendingMotionSeq = 0 -- 247
	self.chordLocked = false -- 249
	self.backHoldSec = 0 -- 250
	self.backRetryFired = false -- 251
	self.crouchToggled = false -- 253
	self.bottleCancelLock = false -- 254
	self.repeatDirX = 0 -- 256
	self.repeatDirY = 0 -- 257
	self.repeatTimer = 0 -- 258
	self.reloadStickCol = 0 -- 260
	self.reloadStickRow = 0 -- 261
	self.reloadStickTimer = 0 -- 262
	self.reloadStickArmed = false -- 263
	self.aimAngle = 0 -- 265
	self.lastPlayerFacing = 1 -- 266
	self.aimX = 640 -- 267
	self.aimY = 260 -- 268
	self.bottleOffsetX = 160 -- 269
	self.bottleOffsetY = 0 -- 270
	self.wasBottleAiming = false -- 271
	self.lastDt = 1 / 60 -- 273
	self.settings = sharedSettings ~= nil and sharedSettings or defaultControlSettings() -- 276
end -- 275
function GamepadRouter.prototype.attach(self, parent) -- 279
	if self.listenerNode ~= nil then -- 279
		return -- 281
	end -- 281
	local n = Node() -- 283
	n.size = Size(0, 0) -- 284
	n.position = Vec2(0, 0) -- 285
	n.order = 115 -- 286
	n.controllerEnabled = true -- 287
	n.touchEnabled = false -- 288
	n:onButtonDown(function(controllerId, buttonName) -- 290
		self.activeControllerId = controllerId -- 291
		self.latchedButtons[buttonName] = true -- 292
		self.pendingActionSeq = nextInputEventSeq() -- 293
	end) -- 290
	n:onAxis(function(controllerId, axisName, value) -- 296
		local key = (tostring(controllerId) .. ":") .. axisName -- 297
		local prev = self.lastAxisCallbackValues[key] -- 298
		self.lastAxisCallbackValues[key] = value -- 299
		if math.abs(value) > STICK_SWITCH_MIN_THRESHOLD then -- 299
			self.activeControllerId = controllerId -- 301
		end -- 301
		if prev == nil then -- 301
			return -- 304
		end -- 304
		local crossedUp = math.abs(value) >= STICK_SWITCH_MIN_THRESHOLD and math.abs(prev) < STICK_SWITCH_MIN_THRESHOLD -- 306
		local movedSignificantly = math.abs(value) >= STICK_SWITCH_MIN_THRESHOLD and math.abs(value - prev) >= STICK_SWITCH_DELTA_THRESHOLD -- 307
		if crossedUp or movedSignificantly then -- 307
			self.pendingMotionSeq = nextInputEventSeq() -- 310
		end -- 310
	end) -- 296
	n:addTo(parent) -- 314
	self.listenerNode = n -- 315
end -- 279
function GamepadRouter.prototype.setSimulatedState(self, state) -- 318
	self.simState = state -- 319
end -- 318
function GamepadRouter.prototype.toggleLayout(self) -- 322
	self.settings.gamepadLayout = self.settings.gamepadLayout == "xbox" and "nintendo" or "xbox" -- 323
	saveControlSettings(self.settings) -- 324
	return self.settings.gamepadLayout -- 325
end -- 322
function GamepadRouter.prototype.toggleAimAssist(self) -- 328
	self.settings.aimAssist = not self.settings.aimAssist -- 329
	saveControlSettings(self.settings) -- 330
	return self.settings.aimAssist -- 331
end -- 328
function GamepadRouter.prototype.toggleCrouchMode(self) -- 334
	self.settings.crouchToggle = not self.settings.crouchToggle -- 335
	if not self.settings.crouchToggle then -- 335
		self.crouchToggled = false -- 337
	end -- 337
	saveControlSettings(self.settings) -- 339
	return self.settings.crouchToggle -- 340
end -- 334
function GamepadRouter.prototype.setFrameContext(self, next, dt) -- 343
	self.lastDt = math.min( -- 344
		0.05, -- 344
		math.max(0.001, dt) -- 344
	) -- 344
	local wasChild = self.ctx.childMode -- 345
	local wasReload = self.ctx.reloadActive -- 346
	self.ctx = next -- 347
	if wasChild ~= next.childMode or next.modal then -- 347
		self.crouchToggled = false -- 349
	end -- 349
	if next.reloadActive and not wasReload then -- 349
		self.reloadStickCol = 0 -- 352
		self.reloadStickRow = 0 -- 353
		self.reloadStickTimer = 0 -- 354
		self.reloadStickArmed = false -- 355
	end -- 355
	if not next.canBottleAim then -- 355
		self.wasBottleAiming = false -- 358
		self.bottleCancelLock = false -- 359
	end -- 359
end -- 343
function GamepadRouter.prototype.clearTransient(self) -- 363
	self.latchedButtons = {} -- 364
	self.pendingActionSeq = 0 -- 365
	self.pendingMotionSeq = 0 -- 366
	self.backHoldSec = 0 -- 367
	self.backRetryFired = false -- 368
	self.chordLocked = false -- 369
	self.crouchToggled = false -- 370
	self.bottleCancelLock = false -- 371
	self.wasBottleAiming = false -- 372
	self.repeatDirX = 0 -- 373
	self.repeatDirY = 0 -- 374
	self.repeatTimer = 0 -- 375
end -- 363
function GamepadRouter.prototype.sampleRaw(self) -- 378
	if self.simState ~= nil then -- 378
		local s = self.simState -- 380
		return { -- 381
			a = s.a == true, -- 382
			b = s.b == true, -- 383
			x = s.x == true, -- 384
			y = s.y == true, -- 385
			up = s.up == true, -- 386
			down = s.down == true, -- 387
			left = s.left == true, -- 388
			right = s.right == true, -- 389
			lb = s.lb == true, -- 390
			rb = s.rb == true, -- 391
			ls = s.ls == true, -- 392
			rs = s.rs == true, -- 393
			back = s.back == true, -- 394
			start = s.start == true, -- 395
			leftX = s.leftX or 0, -- 396
			leftY = s.leftY or 0, -- 397
			rightX = s.rightX or 0, -- 398
			rightY = s.rightY or 0, -- 399
			lt = s.lt or 0, -- 400
			rt = s.rt or 0 -- 401
		} -- 401
	end -- 401
	local out = emptyRaw() -- 405
	if type(Controller) == "nil" then -- 405
		return out -- 407
	end -- 407
	local cid = 0 -- 410
	do -- 410
		cid = 0 -- 411
		while cid < MAX_CONTROLLER_SLOTS do -- 411
			local a = safeButtonPressed(cid, "a") or safeButtonDown(cid, "a") -- 412
			local b = safeButtonPressed(cid, "b") or safeButtonDown(cid, "b") -- 413
			local x = safeButtonPressed(cid, "x") or safeButtonDown(cid, "x") -- 414
			local y = safeButtonPressed(cid, "y") or safeButtonDown(cid, "y") -- 415
			local up = safeButtonPressed(cid, "dpup") or safeButtonDown(cid, "dpup") -- 416
			local down = safeButtonPressed(cid, "dpdown") or safeButtonDown(cid, "dpdown") -- 417
			local left = safeButtonPressed(cid, "dpleft") or safeButtonDown(cid, "dpleft") -- 418
			local right = safeButtonPressed(cid, "dpright") or safeButtonDown(cid, "dpright") -- 419
			local lb = safeButtonPressed(cid, "leftshoulder") or safeButtonDown(cid, "leftshoulder") -- 420
			local rb = safeButtonPressed(cid, "rightshoulder") or safeButtonDown(cid, "rightshoulder") -- 421
			local ls = safeButtonPressed(cid, "leftstick") or safeButtonDown(cid, "leftstick") -- 422
			local rs = safeButtonPressed(cid, "rightstick") or safeButtonDown(cid, "rightstick") -- 423
			local back = safeButtonPressed(cid, "back") or safeButtonDown(cid, "back") -- 424
			local start = safeButtonPressed(cid, "start") or safeButtonDown(cid, "start") -- 425
			local lx = safeAxis(cid, "leftx") -- 427
			local ly = safeAxis(cid, "lefty") -- 428
			local rx = safeAxis(cid, "rightx") -- 429
			local ry = safeAxis(cid, "righty") -- 430
			local lt = math.max( -- 431
				0, -- 431
				safeAxis(cid, "lefttrigger") -- 431
			) -- 431
			local rt = math.max( -- 432
				0, -- 432
				safeAxis(cid, "righttrigger") -- 432
			) -- 432
			local anyBtn = a or b or x or y or up or down or left or right or lb or rb or ls or rs or back or start -- 434
			local anyAxis = math.abs(lx) > 0.25 or math.abs(ly) > 0.25 or math.abs(rx) > 0.25 or math.abs(ry) > 0.25 or lt > 0.25 or rt > 0.25 -- 435
			if anyBtn or anyAxis then -- 435
				self.activeControllerId = cid -- 437
			end -- 437
			if a then -- 437
				out.a = true -- 439
			end -- 439
			if b then -- 439
				out.b = true -- 440
			end -- 440
			if x then -- 440
				out.x = true -- 441
			end -- 441
			if y then -- 441
				out.y = true -- 442
			end -- 442
			if up then -- 442
				out.up = true -- 443
			end -- 443
			if down then -- 443
				out.down = true -- 444
			end -- 444
			if left then -- 444
				out.left = true -- 445
			end -- 445
			if right then -- 445
				out.right = true -- 446
			end -- 446
			if lb then -- 446
				out.lb = true -- 447
			end -- 447
			if rb then -- 447
				out.rb = true -- 448
			end -- 448
			if ls then -- 448
				out.ls = true -- 449
			end -- 449
			if rs then -- 449
				out.rs = true -- 450
			end -- 450
			if back then -- 450
				out.back = true -- 451
			end -- 451
			if start then -- 451
				out.start = true -- 452
			end -- 452
			if math.abs(lx) > math.abs(out.leftX) then -- 452
				out.leftX = lx -- 454
			end -- 454
			if math.abs(ly) > math.abs(out.leftY) then -- 454
				out.leftY = ly -- 455
			end -- 455
			if math.abs(rx) > math.abs(out.rightX) then -- 455
				out.rightX = rx -- 456
			end -- 456
			if math.abs(ry) > math.abs(out.rightY) then -- 456
				out.rightY = ry -- 457
			end -- 457
			if lt > out.lt then -- 457
				out.lt = lt -- 458
			end -- 458
			if rt > out.rt then -- 458
				out.rt = rt -- 459
			end -- 459
			cid = cid + 1 -- 411
		end -- 411
	end -- 411
	if self.latchedButtons.a then -- 411
		out.a = true -- 462
	end -- 462
	if self.latchedButtons.b then -- 462
		out.b = true -- 463
	end -- 463
	if self.latchedButtons.x then -- 463
		out.x = true -- 464
	end -- 464
	if self.latchedButtons.y then -- 464
		out.y = true -- 465
	end -- 465
	if self.latchedButtons.dpup then -- 465
		out.up = true -- 466
	end -- 466
	if self.latchedButtons.dpdown then -- 466
		out.down = true -- 467
	end -- 467
	if self.latchedButtons.dpleft then -- 467
		out.left = true -- 468
	end -- 468
	if self.latchedButtons.dpright then -- 468
		out.right = true -- 469
	end -- 469
	if self.latchedButtons.leftshoulder then -- 469
		out.lb = true -- 470
	end -- 470
	if self.latchedButtons.rightshoulder then -- 470
		out.rb = true -- 471
	end -- 471
	if self.latchedButtons.leftstick then -- 471
		out.ls = true -- 472
	end -- 472
	if self.latchedButtons.rightstick then -- 472
		out.rs = true -- 473
	end -- 473
	if self.latchedButtons.back then -- 473
		out.back = true -- 474
	end -- 474
	if self.latchedButtons.start then -- 474
		out.start = true -- 475
	end -- 475
	self.latchedButtons = {} -- 476
	return out -- 478
end -- 378
function GamepadRouter.prototype.consumeSnapshot(self) -- 481
	local dt = self.lastDt -- 482
	local raw = self:sampleRaw() -- 483
	local ____table_ltPressed_0 -- 485
	if self.ltPressed then -- 485
		____table_ltPressed_0 = raw.lt > TRIGGER_RELEASE_THRESHOLD -- 485
	else -- 485
		____table_ltPressed_0 = raw.lt > TRIGGER_PRESS_THRESHOLD -- 485
	end -- 485
	local ltNow = ____table_ltPressed_0 -- 485
	local ____table_rtPressed_1 -- 486
	if self.rtPressed then -- 486
		____table_rtPressed_1 = raw.rt > TRIGGER_RELEASE_THRESHOLD -- 486
	else -- 486
		____table_rtPressed_1 = raw.rt > TRIGGER_PRESS_THRESHOLD -- 486
	end -- 486
	local rtNow = ____table_rtPressed_1 -- 486
	self.ltPressed = ltNow -- 487
	self.rtPressed = rtNow -- 488
	local aPressed = raw.a and not self.prevA -- 490
	local bPressed = raw.b and not self.prevB -- 491
	local xPressed = raw.x and not self.prevX -- 492
	local yPressed = raw.y and not self.prevY -- 493
	local upPressed = raw.up and not self.prevUp -- 494
	local downPressed = raw.down and not self.prevDown -- 495
	local leftPressed = raw.left and not self.prevLeft -- 496
	local rightPressed = raw.right and not self.prevRight -- 497
	local lbPressed = raw.lb and not self.prevLb -- 498
	local rbPressed = raw.rb and not self.prevRb -- 499
	local lsPressed = raw.ls and not self.prevLs -- 500
	local rsPressed = raw.rs and not self.prevRs -- 501
	local backPressed = raw.back and not self.prevBack -- 502
	local startPressed = raw.start and not self.prevStart -- 503
	local ltEdge = ltNow and not self.prevLtPressed -- 504
	local rtEdge = rtNow and not self.prevRtPressed -- 505
	local dzL = self.settings.deadzoneLeft -- 507
	local dzR = self.settings.deadzoneRight -- 508
	local lMag = hypot(raw.leftX, raw.leftY) -- 509
	local rMag = hypot(raw.rightX, raw.rightY) -- 510
	local hadGamepadHeld = raw.a or raw.b or raw.x or raw.y or raw.up or raw.down or raw.left or raw.right or raw.lb or raw.rb or raw.ls or raw.rs or raw.back or raw.start or ltNow or rtNow or lMag > dzL or rMag > dzR -- 511
	local anyButtonPressed = aPressed or bPressed or xPressed or yPressed or startPressed or lbPressed or rbPressed -- 516
	local anyActionEdge = anyButtonPressed or upPressed or downPressed or leftPressed or rightPressed or lsPressed or rsPressed or backPressed or ltEdge or rtEdge -- 517
	local stickSwitchL = math.max(dzL + STICK_SWITCH_DEADZONE_MARGIN, STICK_SWITCH_MIN_THRESHOLD) -- 520
	local stickSwitchR = math.max(dzR + STICK_SWITCH_DEADZONE_MARGIN, STICK_SWITCH_MIN_THRESHOLD) -- 521
	local leftStickActive = lMag >= stickSwitchL -- 522
	local rightStickActive = rMag >= stickSwitchR -- 523
	local stickIntent = false -- 525
	if not self.stickBaselineInited and self.simState == nil then -- 525
		self.stickBaselineInited = true -- 528
		self.prevLeftStickActive = leftStickActive -- 529
		self.prevRightStickActive = rightStickActive -- 530
		self.prevLeftX = raw.leftX -- 531
		self.prevLeftY = raw.leftY -- 532
		self.prevRightX = raw.rightX -- 533
		self.prevRightY = raw.rightY -- 534
	else -- 534
		self.stickBaselineInited = true -- 536
		local leftDelta = hypot(raw.leftX - self.prevLeftX, raw.leftY - self.prevLeftY) -- 537
		local rightDelta = hypot(raw.rightX - self.prevRightX, raw.rightY - self.prevRightY) -- 538
		local leftIntent = leftStickActive and (not self.prevLeftStickActive or leftDelta >= STICK_SWITCH_DELTA_THRESHOLD) -- 539
		local rightIntent = rightStickActive and (not self.prevRightStickActive or rightDelta >= STICK_SWITCH_DELTA_THRESHOLD) -- 541
		stickIntent = leftIntent or rightIntent -- 543
		self.prevLeftStickActive = leftStickActive -- 544
		self.prevRightStickActive = rightStickActive -- 545
		self.prevLeftX = raw.leftX -- 546
		self.prevLeftY = raw.leftY -- 547
		self.prevRightX = raw.rightX -- 548
		self.prevRightY = raw.rightY -- 549
	end -- 549
	local gamepadActionSeq = self.pendingActionSeq -- 552
	local gamepadMotionSeq = self.pendingMotionSeq -- 553
	self.pendingActionSeq = 0 -- 554
	self.pendingMotionSeq = 0 -- 555
	if anyActionEdge and gamepadActionSeq == 0 then -- 555
		gamepadActionSeq = nextInputEventSeq() -- 557
	end -- 557
	if stickIntent and gamepadMotionSeq == 0 then -- 557
		gamepadMotionSeq = nextInputEventSeq() -- 560
	end -- 560
	local hadGamepadInput = gamepadActionSeq > 0 or gamepadMotionSeq > 0 -- 562
	local pausePressed = false -- 565
	local retryPressed = false -- 566
	if raw.back and raw.start then -- 566
		self.chordLocked = true -- 568
		self.backHoldSec = 0 -- 569
		self.backRetryFired = false -- 570
	elseif self.chordLocked then -- 570
		if not raw.back and not raw.start then -- 570
			self.chordLocked = false -- 573
		end -- 573
		self.backHoldSec = 0 -- 575
		self.backRetryFired = false -- 576
	else -- 576
		if startPressed and not raw.back then -- 576
			pausePressed = true -- 579
		end -- 579
		if raw.back and not raw.start and self.ctx.gameplayActive and not self.ctx.modal and not self.ctx.inTowerEnd then -- 579
			self.backHoldSec = self.backHoldSec + dt -- 582
			if self.backHoldSec >= RETRY_HOLD_SEC and not self.backRetryFired then -- 582
				retryPressed = true -- 584
				self.backRetryFired = true -- 585
			end -- 585
		else -- 585
			self.backHoldSec = 0 -- 588
			self.backRetryFired = false -- 589
		end -- 589
	end -- 589
	local retryHoldProgress = raw.back and not self.chordLocked and not raw.start and self.ctx.gameplayActive and not self.ctx.modal and clamp(self.backHoldSec / RETRY_HOLD_SEC, 0, 1) or 0 -- 592
	local dpadX = (raw.right and 1 or 0) - (raw.left and 1 or 0) -- 597
	local dpadY = (raw.down and 1 or 0) - (raw.up and 1 or 0) -- 598
	local stickMoveX = 0 -- 599
	local stickMoveY = 0 -- 600
	local stickSlowWalk = false -- 601
	if lMag > dzL then -- 601
		local normMag = clamp( -- 603
			(lMag - dzL) / math.max(0.05, 1 - dzL), -- 603
			0, -- 603
			1 -- 603
		) -- 603
		local nx = raw.leftX / lMag -- 604
		local ny = raw.leftY / lMag -- 605
		if self.ctx.allowDepth then -- 605
			local maxAxis = math.max( -- 607
				math.abs(nx), -- 607
				math.abs(ny), -- 607
				0.001 -- 607
			) -- 607
			stickMoveX = clamp(nx / maxAxis * normMag, -1, 1) -- 608
			stickMoveY = clamp(ny / maxAxis * normMag, -1, 1) -- 609
		else -- 609
			if math.abs(raw.leftX) > dzL * 0.85 then -- 609
				stickMoveX = raw.leftX > 0 and 1 or -1 -- 612
				if lMag < 0.56 then -- 612
					stickSlowWalk = true -- 614
				end -- 614
			end -- 614
			if raw.leftY > 0.65 and math.abs(raw.leftY) > math.abs(raw.leftX) * 1.15 then -- 614
				stickMoveY = 1 -- 618
			elseif raw.leftY < -0.65 and math.abs(raw.leftY) > math.abs(raw.leftX) * 1.15 then -- 618
				stickMoveY = -1 -- 620
			end -- 620
		end -- 620
	end -- 620
	local bottleSteerLocksMove = self.ctx.gameplayActive and self.ctx.childMode and self.ctx.canBottleAim and (rtNow or raw.x) and not self.bottleCancelLock and rMag <= dzR -- 624
	local moveX = bottleSteerLocksMove and 0 or (dpadX ~= 0 and dpadX or stickMoveX) -- 626
	local moveY = bottleSteerLocksMove and 0 or (dpadY ~= 0 and dpadY or stickMoveY) -- 627
	local sMenuX = math.abs(raw.leftX) >= STICK_MENU_DEADZONE and (raw.leftX > 0 and 1 or -1) or 0 -- 630
	local sMenuY = math.abs(raw.leftY) >= STICK_MENU_DEADZONE and (raw.leftY > 0 and 1 or -1) or 0 -- 631
	local stickNavX = 0 -- 632
	local stickNavY = 0 -- 633
	if sMenuX == 0 and sMenuY == 0 then -- 633
		self.repeatDirX = 0 -- 635
		self.repeatDirY = 0 -- 636
		self.repeatTimer = 0 -- 637
	elseif sMenuX ~= self.repeatDirX or sMenuY ~= self.repeatDirY then -- 637
		self.repeatDirX = sMenuX -- 639
		self.repeatDirY = sMenuY -- 640
		self.repeatTimer = MENU_REPEAT_INITIAL -- 641
		stickNavX = sMenuX -- 642
		stickNavY = sMenuY -- 643
	else -- 643
		self.repeatTimer = self.repeatTimer - dt -- 645
		if self.repeatTimer <= 0 then -- 645
			self.repeatTimer = MENU_REPEAT_INTERVAL -- 647
			stickNavX = sMenuX -- 648
			stickNavY = sMenuY -- 649
		end -- 649
	end -- 649
	local navUp = upPressed or stickNavY < 0 -- 653
	local navDown = downPressed or stickNavY > 0 -- 654
	local navLeft = leftPressed or stickNavX < 0 -- 655
	local navRight = rightPressed or stickNavX > 0 -- 656
	local ____temp_2 -- 657
	if self.settings.gamepadLayout == "nintendo" then -- 657
		____temp_2 = bPressed -- 657
	else -- 657
		____temp_2 = aPressed -- 657
	end -- 657
	local navConfirm = ____temp_2 -- 657
	local ____temp_3 -- 658
	if self.settings.gamepadLayout == "nintendo" then -- 658
		____temp_3 = aPressed -- 658
	else -- 658
		____temp_3 = bPressed -- 658
	end -- 658
	local navBack = ____temp_3 -- 658
	local navPrevTab = lbPressed -- 659
	local navNextTab = rbPressed -- 660
	local reloadDirCol = 0 -- 663
	local reloadDirRow = 0 -- 664
	local reloadStepEdge = false -- 665
	local reloadAutoStep = false -- 666
	if self.ctx.reloadActive then -- 666
		local dpCol = (rightPressed and 1 or 0) - (leftPressed and 1 or 0) -- 668
		local dpRow = (upPressed and 1 or 0) - (downPressed and 1 or 0) -- 669
		if dpCol ~= 0 or dpRow ~= 0 then -- 669
			reloadDirCol = dpCol -- 671
			reloadDirRow = dpRow -- 672
			reloadStepEdge = true -- 673
		else -- 673
			local rMagL = hypot(raw.leftX, raw.leftY) -- 675
			if rMagL >= 0.45 then -- 675
				local ux = raw.leftX / rMagL -- 677
				local uy = -raw.leftY / rMagL -- 678
				local qCol = ux > 0.38 and 1 or (ux < -0.38 and -1 or 0) -- 679
				local qRow = uy > 0.38 and 1 or (uy < -0.38 and -1 or 0) -- 680
				if qCol ~= self.reloadStickCol or qRow ~= self.reloadStickRow then -- 680
					self.reloadStickCol = qCol -- 682
					self.reloadStickRow = qRow -- 683
					self.reloadStickTimer = 0.24 -- 684
					self.reloadStickArmed = true -- 685
					reloadDirCol = qCol -- 686
					reloadDirRow = qRow -- 687
					reloadStepEdge = true -- 688
					reloadAutoStep = true -- 689
				elseif self.reloadStickArmed then -- 689
					self.reloadStickTimer = self.reloadStickTimer - dt -- 691
					if self.reloadStickTimer <= 0 then -- 691
						self.reloadStickTimer = 0.16 -- 693
						reloadDirCol = qCol -- 694
						reloadDirRow = qRow -- 695
						reloadStepEdge = true -- 696
						reloadAutoStep = true -- 697
					end -- 697
				end -- 697
			else -- 697
				self.reloadStickCol = 0 -- 701
				self.reloadStickRow = 0 -- 702
				self.reloadStickTimer = 0 -- 703
				self.reloadStickArmed = false -- 704
			end -- 704
		end -- 704
	end -- 704
	local ____temp_4 -- 708
	if self.settings.gamepadLayout == "nintendo" then -- 708
		____temp_4 = bPressed -- 708
	else -- 708
		____temp_4 = aPressed -- 708
	end -- 708
	local gpReloadConfirmBtn = ____temp_4 -- 708
	local ____temp_5 -- 709
	if self.settings.gamepadLayout == "nintendo" then -- 709
		____temp_5 = aPressed -- 709
	else -- 709
		____temp_5 = bPressed -- 709
	end -- 709
	local gpReloadResetBtn = ____temp_5 -- 709
	local reloadConfirm = self.ctx.reloadActive and (gpReloadConfirmBtn or yPressed or rtEdge) -- 710
	local reloadReset = self.ctx.reloadActive and (gpReloadResetBtn or xPressed) -- 711
	local talentDelta = 0 -- 714
	local talentConfirm = false -- 715
	if self.ctx.talentOfferCount > 0 and not self.ctx.reloadActive and not self.ctx.craftActive then -- 715
		if lbPressed then -- 715
			talentDelta = talentDelta - 1 -- 717
		end -- 717
		if rbPressed then -- 717
			talentDelta = talentDelta + 1 -- 718
		end -- 718
		if lsPressed or rsPressed or raw.lb and rbPressed or raw.rb and lbPressed then -- 718
			talentConfirm = true -- 720
		end -- 720
	end -- 720
	local gpActive = self.ctx.gameplayActive and not self.ctx.modal and not self.ctx.reloadActive and not self.ctx.craftActive -- 725
	local jumpHeld = false -- 726
	local jumpPressed = false -- 727
	local crouchHeld = false -- 728
	local crouchPressed = false -- 729
	local coverHeld = false -- 730
	local interactHeld = false -- 731
	local interactPressed = false -- 732
	local aimHeld = false -- 733
	local aimPressed = false -- 734
	local bottleCanceled = false -- 735
	local fireHeld = false -- 736
	local firePressed = false -- 737
	local flareHeld = false -- 738
	local flarePressed = false -- 739
	local artifactPressed = false -- 740
	if gpActive then -- 740
		jumpHeld = raw.a -- 743
		jumpPressed = aPressed -- 744
		if self.settings.crouchToggle and self.ctx.childMode then -- 744
			if bPressed and not self.wasBottleAiming then -- 744
				self.crouchToggled = not self.crouchToggled -- 748
				crouchPressed = true -- 749
			end -- 749
			crouchHeld = self.crouchToggled -- 751
		else -- 751
			crouchHeld = raw.b and not self.wasBottleAiming -- 753
			crouchPressed = bPressed and not self.wasBottleAiming -- 754
		end -- 754
		coverHeld = ltNow or raw.lb or self.ctx.childMode and stickSlowWalk -- 757
		interactHeld = raw.y or raw.rb -- 758
		interactPressed = yPressed or rbPressed -- 759
		if self.ctx.childMode then -- 759
			local rawBottleBtn = rtNow or raw.x -- 762
			if self.ctx.canBottleAim then -- 762
				if self.bottleCancelLock then -- 762
					if not rawBottleBtn then -- 762
						self.bottleCancelLock = false -- 766
					end -- 766
					aimHeld = false -- 768
				elseif rawBottleBtn and bPressed and self.wasBottleAiming then -- 768
					bottleCanceled = true -- 770
					self.bottleCancelLock = true -- 771
					self.wasBottleAiming = false -- 772
					aimHeld = false -- 773
				else -- 773
					aimHeld = rawBottleBtn -- 775
					aimPressed = (rtEdge or xPressed) and not self.wasBottleAiming -- 776
					self.wasBottleAiming = rawBottleBtn -- 777
				end -- 777
			else -- 777
				self.wasBottleAiming = false -- 780
				self.bottleCancelLock = false -- 781
			end -- 781
		else -- 781
			fireHeld = rtNow or raw.x -- 784
			firePressed = rtEdge or xPressed -- 785
			flareHeld = raw.b or raw.rs and self.ctx.talentOfferCount == 0 -- 786
			flarePressed = bPressed or rsPressed and self.ctx.talentOfferCount == 0 -- 787
			if lsPressed and self.ctx.talentOfferCount == 0 then -- 787
				artifactPressed = true -- 789
			end -- 789
		end -- 789
	end -- 789
	local hasAim = false -- 795
	local scale = math.max(0.25, self.ctx.uiScale) -- 796
	if gpActive and not self.ctx.childMode and self.ctx.canShoot then -- 796
		if rMag > dzR then -- 796
			self.aimAngle = math.atan(-raw.rightY, raw.rightX) -- 799
		elseif self.ctx.playerFacing ~= self.lastPlayerFacing then -- 799
			self.aimAngle = self.ctx.playerFacing >= 0 and 0 or math.pi -- 801
		end -- 801
		self.lastPlayerFacing = self.ctx.playerFacing -- 803
		local pt = snapConeAim( -- 804
			self.ctx.playerScreenX, -- 805
			self.ctx.playerScreenY, -- 806
			math.cos(self.aimAngle), -- 807
			math.sin(self.aimAngle), -- 808
			215 * scale, -- 809
			self.ctx.stageW, -- 810
			self.ctx.stageH, -- 811
			self.ctx.enemyTargets, -- 812
			self.settings.aimAssist -- 813
		) -- 813
		self.aimX = pt.x -- 815
		self.aimY = pt.y -- 816
		hasAim = true -- 817
	elseif gpActive and self.ctx.childMode and self.ctx.canBottleAim then -- 817
		if aimPressed then -- 817
			self.bottleOffsetX = self.ctx.playerFacing * 155 * scale -- 820
			self.bottleOffsetY = 0 -- 821
		end -- 821
		if aimHeld then -- 821
			local steerX = rMag > dzR and raw.rightX or (lMag > dzL and raw.leftX or 0) -- 824
			local steerY = rMag > dzR and -raw.rightY or (lMag > dzL and -raw.leftY or 0) -- 825
			self.bottleOffsetX = clamp(self.bottleOffsetX + steerX * BOTTLE_AIM_SPEED_UI * scale * dt, -self.ctx.stageW * 0.48, self.ctx.stageW * 0.48) -- 826
			self.bottleOffsetY = clamp(self.bottleOffsetY + steerY * BOTTLE_AIM_SPEED_UI * 0.7 * scale * dt, -self.ctx.stageH * 0.35, self.ctx.stageH * 0.45) -- 831
			self.aimX = clamp( -- 836
				self.ctx.playerScreenX + self.bottleOffsetX, -- 836
				16, -- 836
				math.max(32, self.ctx.stageW - 16) -- 836
			) -- 836
			self.aimY = clamp( -- 837
				self.ctx.playerScreenY + self.bottleOffsetY, -- 837
				16, -- 837
				math.max(32, self.ctx.stageH - 16) -- 837
			) -- 837
			hasAim = true -- 838
		end -- 838
	end -- 838
	self.prevA = raw.a -- 842
	self.prevB = raw.b -- 843
	self.prevX = raw.x -- 844
	self.prevY = raw.y -- 845
	self.prevUp = raw.up -- 846
	self.prevDown = raw.down -- 847
	self.prevLeft = raw.left -- 848
	self.prevRight = raw.right -- 849
	self.prevLb = raw.lb -- 850
	self.prevRb = raw.rb -- 851
	self.prevLs = raw.ls -- 852
	self.prevRs = raw.rs -- 853
	self.prevBack = raw.back -- 854
	self.prevStart = raw.start -- 855
	self.prevLtPressed = ltNow -- 856
	self.prevRtPressed = rtNow -- 857
	return { -- 859
		hadGamepadInput = hadGamepadInput, -- 860
		hadGamepadHeld = hadGamepadHeld, -- 861
		gamepadActionSeq = gamepadActionSeq, -- 862
		gamepadMotionSeq = gamepadMotionSeq, -- 863
		anyButtonPressed = anyButtonPressed, -- 864
		moveX = moveX, -- 865
		moveY = moveY, -- 866
		jumpHeld = jumpHeld, -- 867
		jumpPressed = jumpPressed, -- 868
		crouchHeld = crouchHeld, -- 869
		crouchPressed = crouchPressed, -- 870
		coverHeld = coverHeld, -- 871
		interactHeld = interactHeld, -- 872
		interactPressed = interactPressed, -- 873
		aimHeld = aimHeld, -- 874
		aimPressed = aimPressed, -- 875
		bottleCanceled = bottleCanceled, -- 876
		fireHeld = fireHeld, -- 877
		firePressed = firePressed, -- 878
		flareHeld = flareHeld, -- 879
		flarePressed = flarePressed, -- 880
		pausePressed = pausePressed, -- 881
		retryPressed = retryPressed, -- 882
		retryHoldProgress = retryHoldProgress, -- 883
		artifactPressed = artifactPressed, -- 884
		hasAim = hasAim, -- 885
		aimX = self.aimX, -- 886
		aimY = self.aimY, -- 887
		navUp = navUp, -- 888
		navDown = navDown, -- 889
		navLeft = navLeft, -- 890
		navRight = navRight, -- 891
		dpadUp = upPressed, -- 892
		dpadDown = downPressed, -- 893
		dpadLeft = leftPressed, -- 894
		dpadRight = rightPressed, -- 895
		navConfirm = navConfirm, -- 896
		navBack = navBack, -- 897
		navPrevTab = navPrevTab, -- 898
		navNextTab = navNextTab, -- 899
		reloadDirCol = reloadDirCol, -- 900
		reloadDirRow = reloadDirRow, -- 901
		reloadStepEdge = reloadStepEdge, -- 902
		reloadAutoStep = reloadAutoStep, -- 903
		reloadConfirm = reloadConfirm, -- 904
		reloadReset = reloadReset, -- 905
		talentDelta = talentDelta, -- 906
		talentConfirm = talentConfirm -- 907
	} -- 907
end -- 481
return ____exports -- 481