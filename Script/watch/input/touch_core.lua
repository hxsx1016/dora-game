-- [ts]: touch_core.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__Delete = ____lualib.__TS__Delete -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 12
local Node = ____Dora.Node -- 12
local Size = ____Dora.Size -- 12
local Vec2 = ____Dora.Vec2 -- 12
local ____aim_assist = require("Script.watch.input.aim_assist") -- 13
local pickSmartFireTarget = ____aim_assist.pickSmartFireTarget -- 15
local snapConeAim = ____aim_assist.snapConeAim -- 16
local snapPointAim = ____aim_assist.snapPointAim -- 17
local ____controls_config = require("Script.watch.controls_config") -- 19
local TOUCH_OPACITY_STEPS = ____controls_config.TOUCH_OPACITY_STEPS -- 21
local TOUCH_SCALE_STEPS = ____controls_config.TOUCH_SCALE_STEPS -- 22
local defaultControlSettings = ____controls_config.defaultControlSettings -- 23
local nextStepValue = ____controls_config.nextStepValue -- 24
local saveControlSettings = ____controls_config.saveControlSettings -- 25
local ____platform_mobile = require("Script.watch.platform_mobile") -- 27
local computeLandscapeSafeViewport = ____platform_mobile.computeLandscapeSafeViewport -- 28
local triggerMobileHaptics = ____platform_mobile.triggerMobileHaptics -- 29
local viewToStage = ____platform_mobile.viewToStage -- 30
local STICK_DEAD_RATIO = 0.18 -- 230
local FIRE_STICK_DRAG_THRESHOLD_OV = 16 -- 231
local FIRE_STICK_MAX_R_OV = 54 -- 232
local BOTTLE_AIM_Y_OFFSET_UI = 12 -- 233
local SYNTHETIC_MOUSE_COOLDOWN_SEC = 0.25 -- 234
local function clamp(v, lo, hi) -- 236
	return v < lo and lo or (v > hi and hi or v) -- 237
end -- 236
local function hypot(dx, dy) -- 240
	return math.sqrt(dx * dx + dy * dy) -- 241
end -- 240
local function isInstantUiButton(id) -- 244
	return id == "pause" or id == "retry" or id == "mute" or id == "fullscreen" or id == "nav_up" or id == "nav_down" or id == "nav_left" or id == "nav_right" or id == "nav_confirm" or id == "nav_back" -- 245
end -- 244
____exports.TouchRouter = __TS__Class() -- 257
local TouchRouter = ____exports.TouchRouter -- 257
TouchRouter.name = "TouchRouter" -- 257
function TouchRouter.prototype.____constructor(self, sharedSettings, opts) -- 373
	self.fingers = {} -- 262
	self.ctx = { -- 264
		viewport = computeLandscapeSafeViewport(1280, 720), -- 265
		overlayScale = 1, -- 266
		overlayActive = false, -- 267
		allowAutoGameplayTouch = true, -- 268
		allowMouseOnOverlay = false, -- 269
		modal = true, -- 270
		gameplayActive = false, -- 271
		cutsceneBlocking = false, -- 272
		childMode = false, -- 273
		allowDepth = false, -- 274
		canShoot = false, -- 275
		canBottleAim = false, -- 276
		cartNearby = false, -- 277
		cartGripping = false, -- 278
		cartUsesToggle = false, -- 279
		coverNear = false, -- 280
		playerRolling = false, -- 281
		inLowArch = false, -- 282
		inTowerEnd = false, -- 283
		playerFacing = 1, -- 284
		playerScreenX = 640, -- 285
		playerScreenY = 240, -- 286
		enemyTargets = {}, -- 287
		stickZoneMaxX = 560, -- 288
		stickZoneMaxY = 600, -- 289
		stickDefaultX = 148, -- 290
		stickDefaultY = 144, -- 291
		stickMaxR = 64, -- 292
		stickFixedOrigin = false, -- 293
		buttons = {}, -- 294
		rectZones = {}, -- 295
		bottleCancelCenter = {x = 1120, y = 120, r = 44} -- 296
	} -- 296
	self.stickFingerId = -1 -- 299
	self.stickOriginX = 148 -- 300
	self.stickOriginY = 144 -- 301
	self.stickKnobX = 148 -- 302
	self.stickKnobY = 144 -- 303
	self.stickMoveX = 0 -- 304
	self.stickMoveY = 0 -- 305
	self.stickSlow = false -- 306
	self.coverToggled = false -- 308
	self.crouchToggled = false -- 309
	self.slowToggled = false -- 310
	self.cartGripLatched = false -- 311
	self.cartGripSeenActive = false -- 312
	self.coverNearSeen = false -- 313
	self.interactFingerId = -1 -- 315
	self.jumpFingerId = -1 -- 316
	self.fireFingerId = -1 -- 317
	self.fireStickDragging = false -- 318
	self.fireCancelHover = false -- 319
	self.fireOriginX = 1110 -- 320
	self.fireOriginY = 154 -- 321
	self.fireKnobX = 1110 -- 322
	self.fireKnobY = 154 -- 323
	self.bottleFingerId = -1 -- 324
	self.bottleFromDeckButton = false -- 325
	self.bottleOriginOvX = 0 -- 326
	self.bottleOriginOvY = 0 -- 327
	self.bottleCancelHover = false -- 328
	self.bottleFingerOvX = 0 -- 329
	self.bottleFingerOvY = 0 -- 330
	self.aimCanvasFingerId = -1 -- 331
	self.aimCanvasCancelHover = false -- 332
	self.modalFingerId = -1 -- 334
	self.uiX = 0 -- 335
	self.uiY = 0 -- 336
	self.uiPrevX = 0 -- 337
	self.uiPrevY = 0 -- 338
	self.uiHeld = false -- 339
	self.uiPressedQueue = false -- 340
	self.uiReleasedQueue = false -- 341
	self.hasAim = false -- 343
	self.aimX = 640 -- 344
	self.aimY = 300 -- 345
	self.qHadRealTouch = false -- 347
	self.qHadGameplayTouch = false -- 348
	self.qHadUiTouch = false -- 349
	self.qAnyTapBegan = false -- 350
	self.qMouseConsumed = false -- 351
	self.qJumpPressed = false -- 352
	self.qInteractPressed = false -- 353
	self.qFirePressed = false -- 354
	self.qFlarePressed = false -- 355
	self.qPausePressed = false -- 356
	self.qRetryPressed = false -- 357
	self.qArtifactPressed = false -- 358
	self.qMutePressed = false -- 359
	self.qFullscreenPressed = false -- 360
	self.qBottleCanceled = false -- 361
	self.qNavUp = false -- 362
	self.qNavDown = false -- 363
	self.qNavLeft = false -- 364
	self.qNavRight = false -- 365
	self.qNavConfirm = false -- 366
	self.qNavBack = false -- 367
	self.qZoneTap = "" -- 368
	self.clockSec = 10 -- 370
	self.lastRealTouchClock = -10 -- 371
	self.settings = sharedSettings ~= nil and sharedSettings or defaultControlSettings() -- 374
	self.enableMouseCompat = (opts and opts.enableMouseCompat) == true -- 375
	self.enablePortrait = (opts and opts.enablePortrait) ~= false -- 376
end -- 373
function TouchRouter.prototype.attach(self, parent) -- 379
	if self.listenerNode ~= nil then -- 380
		return -- 381
	end -- 381
	local n = Node() -- 383
	n.size = Size(0, 0) -- 384
	n.position = Vec2(0, 0) -- 385
	n.order = 120 -- 386
	n.swallowTouches = false -- 387
	n.touchEnabled = true -- 388
	n:onTapBegan(function(touch) -- 389
		local loc = touch.viewLocation -- 390
		self:handleTouchBegan(touch.id, loc.x, loc.y, touch.fromMouse) -- 391
	end) -- 389
	n:onTapMoved(function(touch) -- 393
		local loc = touch.viewLocation -- 394
		self:handleTouchMoved(touch.id, loc.x, loc.y, touch.fromMouse) -- 395
	end) -- 393
	n:onTapEnded(function(touch) -- 397
		local loc = touch.viewLocation -- 398
		self:handleTouchEnded(touch.id, loc.x, loc.y, touch.fromMouse) -- 399
	end) -- 397
	n:addTo(parent) -- 401
	self.listenerNode = n -- 402
end -- 379
function TouchRouter.prototype.injectTouch(self, phase, id, viewX, viewY, fromMouse) -- 405
	if fromMouse == nil then -- 410
		fromMouse = false -- 410
	end -- 410
	if phase == "began" then -- 412
		self:handleTouchBegan(id, viewX, viewY, fromMouse) -- 413
	elseif phase == "moved" then -- 414
		self:handleTouchMoved(id, viewX, viewY, fromMouse) -- 415
	else -- 415
		self:handleTouchEnded(id, viewX, viewY, fromMouse) -- 417
	end -- 417
end -- 405
function TouchRouter.prototype.cycleOpacity(self) -- 421
	self.settings.touchOpacity = nextStepValue(self.settings.touchOpacity, TOUCH_OPACITY_STEPS, 1) -- 422
	saveControlSettings(self.settings) -- 423
	return self.settings.touchOpacity -- 424
end -- 421
function TouchRouter.prototype.cycleScale(self) -- 427
	self.settings.touchScale = nextStepValue(self.settings.touchScale, TOUCH_SCALE_STEPS, 1) -- 428
	saveControlSettings(self.settings) -- 429
	return self.settings.touchScale -- 430
end -- 427
function TouchRouter.prototype.toggleAimAssist(self) -- 433
	self.settings.aimAssist = not self.settings.aimAssist -- 434
	saveControlSettings(self.settings) -- 435
	return self.settings.aimAssist -- 436
end -- 433
function TouchRouter.prototype.toggleHaptics(self) -- 439
	self.settings.haptics = not self.settings.haptics -- 440
	saveControlSettings(self.settings) -- 441
	if self.settings.haptics then -- 442
		self:vibrate(0.018) -- 443
	end -- 443
	return self.settings.haptics -- 445
end -- 439
function TouchRouter.prototype.vibrate(self, seconds) -- 448
	triggerMobileHaptics(seconds, self.settings.haptics) -- 449
end -- 448
function TouchRouter.prototype.isSuppressingSyntheticMouse(self) -- 452
	if not self.enableMouseCompat then -- 453
		return false -- 454
	end -- 454
	if self:hasActiveRealFinger() then -- 456
		return true -- 457
	end -- 457
	return self.clockSec - self.lastRealTouchClock < SYNTHETIC_MOUSE_COOLDOWN_SEC -- 459
end -- 452
function TouchRouter.prototype.hasActiveRealFinger(self) -- 462
	for k in pairs(self.fingers) do -- 463
		local f = self.fingers[k] -- 464
		if f ~= nil and not f.fromMouse then -- 465
			return true -- 466
		end -- 466
	end -- 466
	return false -- 469
end -- 462
function TouchRouter.prototype.hasActiveMouseOverlayFinger(self) -- 472
	if not self.enableMouseCompat then -- 473
		return false -- 474
	end -- 474
	for k in pairs(self.fingers) do -- 476
		local f = self.fingers[k] -- 477
		if f ~= nil and f.fromMouse then -- 478
			return true -- 479
		end -- 479
	end -- 479
	return false -- 482
end -- 472
function TouchRouter.prototype.setFrameContext(self, next, dt) -- 485
	if self.enableMouseCompat then -- 486
		self.clockSec = self.clockSec + math.min( -- 487
			0.05, -- 487
			math.max(0, dt) -- 487
		) -- 487
	end -- 487
	local wasModal = self.ctx.modal -- 489
	local wasCutscene = self.ctx.cutsceneBlocking -- 490
	self.ctx = next -- 491
	if not wasModal and next.modal or not wasCutscene and next.cutsceneBlocking then -- 493
		self:releaseGameplayFingers() -- 494
	end -- 494
	if next.playerRolling then -- 497
		self.coverToggled = false -- 498
	end -- 498
	if self.coverToggled then -- 500
		if next.coverNear then -- 501
			self.coverNearSeen = true -- 502
		elseif self.coverNearSeen then -- 503
			self.coverToggled = false -- 504
			self.coverNearSeen = false -- 505
		end -- 505
	else -- 505
		self.coverNearSeen = false -- 508
	end -- 508
	if self.cartGripLatched then -- 511
		if next.cartGripping then -- 512
			self.cartGripSeenActive = true -- 513
		elseif not next.cartNearby or self.cartGripSeenActive then -- 514
			self.cartGripLatched = false -- 515
			self.cartGripSeenActive = false -- 516
		end -- 516
	else -- 516
		self.cartGripSeenActive = false -- 519
	end -- 519
	if not next.canBottleAim and self.bottleFingerId >= 0 then -- 522
		self:releaseFingerById(self.bottleFingerId) -- 523
	end -- 523
	if next.childMode then -- 526
		self.coverToggled = false -- 527
	else -- 527
		self.crouchToggled = false -- 529
		self.slowToggled = false -- 530
	end -- 530
end -- 485
function TouchRouter.prototype.releaseAll(self, keepToggles) -- 534
	if keepToggles == nil then -- 534
		keepToggles = false -- 534
	end -- 534
	self.fingers = {} -- 535
	self.stickFingerId = -1 -- 536
	self.stickMoveX = 0 -- 537
	self.stickMoveY = 0 -- 538
	self.stickSlow = false -- 539
	self.interactFingerId = -1 -- 540
	self.jumpFingerId = -1 -- 541
	self.fireFingerId = -1 -- 542
	self.fireStickDragging = false -- 543
	self.bottleFingerId = -1 -- 544
	self.bottleCancelHover = false -- 545
	self.aimCanvasFingerId = -1 -- 546
	self.modalFingerId = -1 -- 547
	self.uiHeld = false -- 548
	self.uiPressedQueue = false -- 549
	self.uiReleasedQueue = false -- 550
	if not keepToggles then -- 551
		self.coverToggled = false -- 552
		self.crouchToggled = false -- 553
		self.slowToggled = false -- 554
		self.cartGripLatched = false -- 555
		self.cartGripSeenActive = false -- 556
		self.coverNearSeen = false -- 557
		self.hasAim = false -- 558
	end -- 558
end -- 534
function TouchRouter.prototype.clearRoomStates(self) -- 562
	self:releaseAll(false) -- 563
	self.qJumpPressed = false -- 564
	self.qInteractPressed = false -- 565
	self.qFirePressed = false -- 566
	self.qFlarePressed = false -- 567
	self.qPausePressed = false -- 568
	self.qRetryPressed = false -- 569
	self.qArtifactPressed = false -- 570
	self.qMutePressed = false -- 571
	self.qFullscreenPressed = false -- 572
	self.qBottleCanceled = false -- 573
	self.qNavUp = false -- 574
	self.qNavDown = false -- 575
	self.qNavLeft = false -- 576
	self.qNavRight = false -- 577
	self.qNavConfirm = false -- 578
	self.qNavBack = false -- 579
	self.qZoneTap = "" -- 580
end -- 562
function TouchRouter.prototype.releaseGameplayFingers(self) -- 583
	local ids = {} -- 584
	for k in pairs(self.fingers) do -- 585
		local f = self.fingers[k] -- 586
		if f ~= nil and f.kind ~= "modal" then -- 587
			ids[#ids + 1] = f.id -- 588
		end -- 588
	end -- 588
	local i = 0 -- 591
	do -- 591
		i = 0 -- 592
		while i < #ids do -- 592
			self:releaseFingerById(ids[i + 1]) -- 593
			i = i + 1 -- 592
		end -- 592
	end -- 592
end -- 583
function TouchRouter.prototype.releaseFingerById(self, id) -- 597
	local f = self.fingers[id] -- 598
	if f == nil then -- 599
		return -- 599
	end -- 599
	__TS__Delete(self.fingers, id) -- 600
	if self.stickFingerId == id then -- 601
		self.stickFingerId = -1 -- 602
		self.stickMoveX = 0 -- 603
		self.stickMoveY = 0 -- 604
		self.stickSlow = false -- 605
	end -- 605
	if self.interactFingerId == id then -- 607
		self.interactFingerId = -1 -- 607
	end -- 607
	if self.jumpFingerId == id then -- 608
		self.jumpFingerId = -1 -- 608
	end -- 608
	if self.fireFingerId == id then -- 609
		self.fireFingerId = -1 -- 610
		self.fireStickDragging = false -- 611
		self.fireCancelHover = false -- 612
	end -- 612
	if self.bottleFingerId == id then -- 614
		self.bottleFingerId = -1 -- 615
		self.bottleFromDeckButton = false -- 616
		self.bottleCancelHover = false -- 617
	end -- 617
	if self.aimCanvasFingerId == id then -- 619
		self.aimCanvasFingerId = -1 -- 620
		self.aimCanvasCancelHover = false -- 621
	end -- 621
	if self.modalFingerId == id then -- 623
		self.modalFingerId = -1 -- 624
		self.uiHeld = false -- 625
	end -- 625
end -- 597
function TouchRouter.prototype.getStickVisual(self) -- 629
	local r = self.ctx.stickMaxR -- 630
	if self.stickFingerId >= 0 then -- 631
		return { -- 632
			active = true, -- 633
			originX = self.stickOriginX, -- 634
			originY = self.stickOriginY, -- 635
			knobX = self.stickKnobX, -- 636
			knobY = self.stickKnobY, -- 637
			radius = r, -- 638
			slowZone = self.stickSlow, -- 639
			allowDepth = self.ctx.allowDepth -- 640
		} -- 640
	end -- 640
	return { -- 643
		active = false, -- 644
		originX = self.ctx.stickDefaultX, -- 645
		originY = self.ctx.stickDefaultY, -- 646
		knobX = self.ctx.stickDefaultX, -- 647
		knobY = self.ctx.stickDefaultY, -- 648
		radius = r, -- 649
		slowZone = false, -- 650
		allowDepth = self.ctx.allowDepth -- 651
	} -- 651
end -- 629
function TouchRouter.prototype.getFireStickVisual(self) -- 655
	local cancel = self.ctx.fireCancelCenter or self.ctx.bottleCancelCenter -- 656
	local aimF = self.aimCanvasFingerId >= 0 and self.fingers[self.aimCanvasFingerId] or nil -- 657
	local stageAiming = aimF ~= nil and aimF.movedDistOv >= 10 -- 658
	local ____temp_6 = self.fireFingerId >= 0 -- 660
	local ____self_fireStickDragging_7 = self.fireStickDragging -- 661
	local ____stageAiming_8 = stageAiming -- 662
	local ____self_fireOriginX_9 = self.fireOriginX -- 663
	local ____self_fireOriginY_10 = self.fireOriginY -- 664
	local ____self_fireKnobX_11 = self.fireKnobX -- 665
	local ____self_fireKnobY_12 = self.fireKnobY -- 666
	local ____temp_13 = FIRE_STICK_MAX_R_OV * self.settings.touchScale -- 667
	local ____table_fireStickDragging_5 -- 668
	if self.fireStickDragging then -- 668
		____table_fireStickDragging_5 = self.fireCancelHover -- 668
	else -- 668
		local ____stageAiming_4 -- 668
		if stageAiming then -- 668
			____stageAiming_4 = self.aimCanvasCancelHover -- 668
		else -- 668
			____stageAiming_4 = false -- 668
		end -- 668
		____table_fireStickDragging_5 = ____stageAiming_4 -- 668
	end -- 668
	return { -- 659
		active = ____temp_6, -- 660
		dragging = ____self_fireStickDragging_7, -- 661
		stageAiming = ____stageAiming_8, -- 662
		originX = ____self_fireOriginX_9, -- 663
		originY = ____self_fireOriginY_10, -- 664
		knobX = ____self_fireKnobX_11, -- 665
		knobY = ____self_fireKnobY_12, -- 666
		radius = ____temp_13, -- 667
		cancelHover = ____table_fireStickDragging_5, -- 668
		cancelX = cancel.x, -- 669
		cancelY = cancel.y, -- 670
		cancelR = cancel.r -- 671
	} -- 671
end -- 655
function TouchRouter.prototype.getBottleDragVisual(self) -- 675
	return { -- 676
		active = self.bottleFingerId >= 0, -- 677
		cancelHover = self.bottleCancelHover, -- 678
		cancelX = self.ctx.bottleCancelCenter.x, -- 679
		cancelY = self.ctx.bottleCancelCenter.y, -- 680
		cancelR = self.ctx.bottleCancelCenter.r, -- 681
		fingerOvX = self.bottleFingerOvX, -- 682
		fingerOvY = self.bottleFingerOvY -- 683
	} -- 683
end -- 675
function TouchRouter.prototype.isButtonHeld(self, id) -- 687
	if id == "interact" then -- 688
		return self.interactFingerId >= 0 or self.cartGripLatched -- 688
	end -- 688
	if id == "jump" then -- 689
		return self.jumpFingerId >= 0 -- 689
	end -- 689
	if id == "fire" then -- 690
		return self.fireFingerId >= 0 -- 690
	end -- 690
	if id == "bottle" then -- 691
		return self.bottleFingerId >= 0 -- 691
	end -- 691
	if id == "cover" then -- 692
		local ____table_ctx_childMode_14 -- 692
		if self.ctx.childMode then -- 692
			____table_ctx_childMode_14 = self.slowToggled -- 692
		else -- 692
			____table_ctx_childMode_14 = self.coverToggled -- 692
		end -- 692
		return ____table_ctx_childMode_14 -- 692
	end -- 692
	if id == "crouch" then -- 693
		return self.crouchToggled -- 693
	end -- 693
	return false -- 694
end -- 687
function TouchRouter.prototype.consumeSnapshot(self) -- 697
	local uiDx = self.uiX - self.uiPrevX -- 698
	local uiDy = self.uiY - self.uiPrevY -- 699
	self.uiPrevX = self.uiX -- 700
	self.uiPrevY = self.uiY -- 701
	local cartHold = self.cartGripLatched and not self.ctx.cartUsesToggle -- 703
	local suppressSyntheticMouse = self:isSuppressingSyntheticMouse() -- 704
	local mouseConsumed = self.enableMouseCompat and (self.qMouseConsumed or self:hasActiveMouseOverlayFinger()) -- 705
	local ____self_qHadRealTouch_16 = self.qHadRealTouch -- 708
	local ____self_qHadGameplayTouch_17 = self.qHadGameplayTouch -- 709
	local ____self_qHadUiTouch_18 = self.qHadUiTouch -- 710
	local ____self_qAnyTapBegan_19 = self.qAnyTapBegan -- 711
	local ____suppressSyntheticMouse_20 = suppressSyntheticMouse -- 712
	local ____self_stickMoveX_21 = self.stickMoveX -- 714
	local ____self_stickMoveY_22 = self.stickMoveY -- 715
	local ____temp_23 = self.jumpFingerId >= 0 -- 716
	local ____self_qJumpPressed_24 = self.qJumpPressed -- 717
	local ____self_crouchToggled_25 = self.crouchToggled -- 718
	local ____table_ctx_childMode_15 -- 719
	if self.ctx.childMode then -- 719
		____table_ctx_childMode_15 = self.slowToggled or self.stickSlow -- 719
	else -- 719
		____table_ctx_childMode_15 = self.coverToggled -- 719
	end -- 719
	local snap = { -- 707
		hadRealTouch = ____self_qHadRealTouch_16, -- 708
		hadGameplayTouch = ____self_qHadGameplayTouch_17, -- 709
		hadUiTouch = ____self_qHadUiTouch_18, -- 710
		anyTapBegan = ____self_qAnyTapBegan_19, -- 711
		suppressSyntheticMouse = ____suppressSyntheticMouse_20, -- 712
		mouseConsumedByOverlay = mouseConsumed, -- 713
		moveX = ____self_stickMoveX_21, -- 714
		moveY = ____self_stickMoveY_22, -- 715
		jumpHeld = ____temp_23, -- 716
		jumpPressed = ____self_qJumpPressed_24, -- 717
		crouchHeld = ____self_crouchToggled_25, -- 718
		coverHeld = ____table_ctx_childMode_15, -- 719
		interactHeld = self.interactFingerId >= 0 or cartHold, -- 720
		interactPressed = self.qInteractPressed, -- 721
		aimHeld = self.bottleFingerId >= 0, -- 722
		fireHeld = self.qFirePressed, -- 725
		firePressed = self.qFirePressed, -- 726
		flarePressed = self.qFlarePressed, -- 727
		pausePressed = self.qPausePressed, -- 728
		retryPressed = self.qRetryPressed, -- 729
		artifactPressed = self.qArtifactPressed, -- 730
		mutePressed = self.qMutePressed, -- 731
		fullscreenPressed = self.qFullscreenPressed, -- 732
		bottleCanceled = self.qBottleCanceled, -- 733
		navUp = self.qNavUp, -- 734
		navDown = self.qNavDown, -- 735
		navLeft = self.qNavLeft, -- 736
		navRight = self.qNavRight, -- 737
		navConfirm = self.qNavConfirm, -- 738
		navBack = self.qNavBack, -- 739
		hasAim = self.hasAim, -- 740
		aimX = self.aimX, -- 741
		aimY = self.aimY, -- 742
		uiHeld = self.uiHeld, -- 743
		uiPressed = self.uiPressedQueue, -- 744
		uiReleased = self.uiReleasedQueue, -- 745
		uiInside = self.uiHeld or self.uiPressedQueue or self.uiReleasedQueue, -- 746
		uiX = self.uiX, -- 747
		uiY = self.uiY, -- 748
		uiDx = uiDx, -- 749
		uiDy = uiDy, -- 750
		zoneTap = self.qZoneTap -- 751
	} -- 751
	self.qHadRealTouch = false -- 754
	self.qHadGameplayTouch = false -- 755
	self.qHadUiTouch = false -- 756
	self.qAnyTapBegan = false -- 757
	self.qMouseConsumed = false -- 758
	self.qJumpPressed = false -- 759
	self.qInteractPressed = false -- 760
	self.qFirePressed = false -- 761
	self.qFlarePressed = false -- 762
	self.qPausePressed = false -- 763
	self.qRetryPressed = false -- 764
	self.qArtifactPressed = false -- 765
	self.qMutePressed = false -- 766
	self.qFullscreenPressed = false -- 767
	self.qBottleCanceled = false -- 768
	self.qNavUp = false -- 769
	self.qNavDown = false -- 770
	self.qNavLeft = false -- 771
	self.qNavRight = false -- 772
	self.qNavConfirm = false -- 773
	self.qNavBack = false -- 774
	self.qZoneTap = "" -- 775
	self.uiPressedQueue = false -- 776
	self.uiReleasedQueue = false -- 777
	return snap -- 778
end -- 697
function TouchRouter.prototype.mapReloadPadToStage(self, ovX, ovY) -- 781
	local pad = self.ctx.portraitReloadPad -- 782
	local vp = self.ctx.viewport -- 783
	if pad == nil then -- 784
		return {x = vp.stageW * 0.5, y = vp.stageH * 0.5} -- 785
	end -- 785
	local nx = (ovX - pad.cx) / math.max(1, pad.step) -- 787
	local ny = (ovY - pad.cy) / math.max(1, pad.step) -- 788
	local uiX = pad.wheelCx + nx * pad.wheelStep -- 789
	local uiY = pad.wheelCy - 6 + ny * pad.wheelStep -- 790
	return {x = uiX * vp.uiScale, y = uiY * vp.uiScale} -- 791
end -- 781
function TouchRouter.prototype.toOverlay(self, viewX, viewY) -- 794
	local sc = math.max(0.25, self.ctx.overlayScale) -- 795
	return {x = viewX / sc, y = viewY / sc} -- 796
end -- 794
function TouchRouter.prototype.hitTestRectZones(self, ovX, ovY) -- 799
	local pt = Vec2(ovX, ovY) -- 800
	local i = 0 -- 801
	do -- 801
		i = 0 -- 802
		while i < #self.ctx.rectZones do -- 802
			local z = self.ctx.rectZones[i + 1] -- 803
			if z.rect:containsPoint(pt) then -- 804
				return z -- 805
			end -- 805
			i = i + 1 -- 802
		end -- 802
	end -- 802
	return nil -- 808
end -- 799
function TouchRouter.prototype.hitTestButtons(self, ovX, ovY) -- 811
	local pt = Vec2(ovX, ovY) -- 812
	local best -- 813
	local bestDist = 1000000000 -- 814
	local i = 0 -- 815
	do -- 815
		i = 0 -- 816
		while i < #self.ctx.buttons do -- 816
			do -- 816
				local b = self.ctx.buttons[i + 1] -- 817
				if b.rect ~= nil then -- 818
					if b.rect:containsPoint(pt) then -- 819
						return b -- 820
					end -- 820
					goto __continue87 -- 822
				end -- 822
				local hitR = b.r * 1.12 -- 824
				local d = hypot(ovX - b.x, ovY - b.y) -- 825
				if d <= hitR and d < bestDist then -- 826
					bestDist = d -- 827
					best = b -- 828
				end -- 828
			end -- 828
			::__continue87:: -- 828
			i = i + 1 -- 816
		end -- 816
	end -- 816
	return best -- 831
end -- 811
function TouchRouter.prototype.handleTouchBegan(self, id, viewX, viewY, fromMouse) -- 834
	if fromMouse then -- 835
		if not self.enableMouseCompat or not self.ctx.allowMouseOnOverlay or not self.ctx.overlayActive then -- 836
			return -- 837
		end -- 837
		local vp = self.ctx.viewport -- 839
		local ov = self:toOverlay(viewX, viewY) -- 840
		local hitBtn = self:hitTestButtons(ov.x, ov.y) -- 841
		if hitBtn ~= nil then -- 842
			self.qMouseConsumed = true -- 843
			self.fingers[id] = { -- 844
				id = id, -- 845
				fromMouse = true, -- 846
				kind = "btn", -- 847
				btnId = hitBtn.id, -- 848
				startViewX = viewX, -- 849
				startViewY = viewY, -- 850
				curViewX = viewX, -- 851
				curViewY = viewY, -- 852
				startOvX = ov.x, -- 853
				startOvY = ov.y, -- 854
				curOvX = ov.x, -- 855
				curOvY = ov.y, -- 856
				movedDistOv = 0 -- 857
			} -- 857
			self:onButtonPressed( -- 859
				hitBtn, -- 859
				id, -- 859
				ov.x, -- 859
				ov.y, -- 859
				true -- 859
			) -- 859
			return -- 860
		end -- 860
		if self.enablePortrait and vp.isPortrait and self.ctx.gameplayActive and not self.ctx.modal and not self.ctx.cutsceneBlocking and viewY < vp.deckH and ov.x <= self.ctx.stickZoneMaxX and self.stickFingerId < 0 then -- 862
			self.qMouseConsumed = true -- 864
			self:startStick( -- 865
				id, -- 865
				viewX, -- 865
				viewY, -- 865
				ov.x, -- 865
				ov.y, -- 865
				true -- 865
			) -- 865
		end -- 865
		return -- 867
	end -- 867
	local vp = self.ctx.viewport -- 870
	local ov = self:toOverlay(viewX, viewY) -- 871
	local portrait = self.enablePortrait and vp.isPortrait -- 872
	if self.enableMouseCompat then -- 874
		self.lastRealTouchClock = self.clockSec -- 875
	end -- 875
	self.qHadRealTouch = true -- 877
	self.qAnyTapBegan = true -- 878
	if self.ctx.overlayActive then -- 880
		local btn = self:hitTestButtons(ov.x, ov.y) -- 881
		if btn ~= nil then -- 882
			if isInstantUiButton(btn.id) then -- 883
				self.qHadUiTouch = true -- 884
			else -- 884
				self.qHadGameplayTouch = true -- 886
			end -- 886
			self.fingers[id] = { -- 888
				id = id, -- 889
				fromMouse = false, -- 890
				kind = "btn", -- 891
				btnId = btn.id, -- 892
				startViewX = viewX, -- 893
				startViewY = viewY, -- 894
				curViewX = viewX, -- 895
				curViewY = viewY, -- 896
				startOvX = ov.x, -- 897
				startOvY = ov.y, -- 898
				curOvX = ov.x, -- 899
				curOvY = ov.y, -- 900
				movedDistOv = 0 -- 901
			} -- 901
			self:onButtonPressed( -- 903
				btn, -- 903
				id, -- 903
				ov.x, -- 903
				ov.y, -- 903
				false -- 903
			) -- 903
			return -- 904
		end -- 904
	end -- 904
	local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = viewX >= 0 and viewX <= vp.stageW and viewY >= 0 and viewY <= vp.stageH}) -- 908
	if self.ctx.gameplayActive and #self.ctx.rectZones > 0 then -- 911
		local zone = self:hitTestRectZones(ov.x, ov.y) -- 912
		if zone ~= nil then -- 913
			self.qHadUiTouch = true -- 914
			self.fingers[id] = { -- 915
				id = id, -- 916
				fromMouse = false, -- 917
				kind = "zone", -- 918
				zoneId = zone.id, -- 919
				startViewX = viewX, -- 920
				startViewY = viewY, -- 921
				curViewX = viewX, -- 922
				curViewY = viewY, -- 923
				startOvX = ov.x, -- 924
				startOvY = ov.y, -- 925
				curOvX = ov.x, -- 926
				curOvY = ov.y, -- 927
				movedDistOv = 0 -- 928
			} -- 928
			if zone.id == "pause" then -- 930
				self.qPausePressed = true -- 931
				self:vibrate(0.015) -- 932
			elseif zone.id == "retry" then -- 933
				self.qRetryPressed = true -- 934
				self:vibrate(0.015) -- 935
			elseif zone.id == "worldPrompt" then -- 936
				self:triggerInteractAction(id) -- 937
			else -- 937
				self.qZoneTap = zone.id -- 939
				self:vibrate(0.015) -- 940
			end -- 940
			return -- 942
		end -- 942
	end -- 942
	if self.ctx.modal or not self.ctx.gameplayActive then -- 948
		self.qHadUiTouch = true -- 949
		local ____portrait_26 -- 950
		if portrait then -- 950
			____portrait_26 = self.ctx.portraitReloadPad -- 950
		else -- 950
			____portrait_26 = nil -- 950
		end -- 950
		local rPad = ____portrait_26 -- 950
		local inReloadPad = rPad ~= nil and rPad.rect:containsPoint(Vec2(ov.x, ov.y)) -- 951
		if self.modalFingerId < 0 and (not portrait or stage.inside or inReloadPad) then -- 952
			local mapped = inReloadPad and self:mapReloadPadToStage(ov.x, ov.y) or ({x = stage.x, y = stage.y}) -- 953
			self.modalFingerId = id -- 954
			self.uiX = mapped.x -- 955
			self.uiY = mapped.y -- 956
			self.uiPrevX = mapped.x -- 957
			self.uiPrevY = mapped.y -- 958
			self.uiHeld = true -- 959
			self.uiPressedQueue = true -- 960
			self.fingers[id] = { -- 961
				id = id, -- 962
				fromMouse = false, -- 963
				kind = "modal", -- 964
				startViewX = viewX, -- 965
				startViewY = viewY, -- 966
				curViewX = viewX, -- 967
				curViewY = viewY, -- 968
				startOvX = ov.x, -- 969
				startOvY = ov.y, -- 970
				curOvX = ov.x, -- 971
				curOvY = ov.y, -- 972
				movedDistOv = 0, -- 973
				mappedReloadPad = inReloadPad -- 974
			} -- 974
		end -- 974
		return -- 977
	end -- 977
	if self.ctx.cutsceneBlocking then -- 981
		self.qHadUiTouch = true -- 982
		if self.ctx.inTowerEnd then -- 983
			self.qInteractPressed = true -- 984
			self:vibrate(0.015) -- 985
		end -- 985
		return -- 987
	end -- 987
	if not self.ctx.overlayActive and not self.ctx.allowAutoGameplayTouch then -- 990
		return -- 991
	end -- 991
	self.qHadGameplayTouch = true -- 993
	local ____portrait_27 -- 995
	if portrait then -- 995
		____portrait_27 = viewY < vp.deckH and ov.x <= self.ctx.stickZoneMaxX -- 996
	else -- 996
		____portrait_27 = ov.x <= self.ctx.stickZoneMaxX and ov.y <= self.ctx.stickZoneMaxY -- 997
	end -- 997
	local inStickZone = ____portrait_27 -- 995
	if self.stickFingerId < 0 and inStickZone then -- 998
		self:startStick( -- 999
			id, -- 999
			viewX, -- 999
			viewY, -- 999
			ov.x, -- 999
			ov.y, -- 999
			false -- 999
		) -- 999
		return -- 1000
	end -- 1000
	local ovH = vp.fullH / math.max(0.25, self.ctx.overlayScale) -- 1003
	local allowStageShoot = stage.inside and (portrait or ov.y <= ovH - 84) -- 1004
	if self.ctx.canBottleAim and self.bottleFingerId < 0 and allowStageShoot then -- 1007
		self.bottleFingerId = id -- 1008
		self.bottleFromDeckButton = false -- 1009
		self.bottleOriginOvX = ov.x -- 1010
		self.bottleOriginOvY = ov.y -- 1011
		self.bottleCancelHover = false -- 1012
		self.bottleFingerOvX = ov.x -- 1013
		self.bottleFingerOvY = ov.y -- 1014
		self.aimX = clamp( -- 1015
			stage.x, -- 1015
			16, -- 1015
			math.max(32, vp.stageW - 16) -- 1015
		) -- 1015
		self.aimY = clamp( -- 1016
			stage.y + BOTTLE_AIM_Y_OFFSET_UI * vp.uiScale, -- 1016
			16, -- 1016
			math.max(32, vp.stageH - 20) -- 1016
		) -- 1016
		self.hasAim = true -- 1017
		self:vibrate(0.014) -- 1018
		self.fingers[id] = { -- 1019
			id = id, -- 1020
			fromMouse = false, -- 1021
			kind = "btn", -- 1022
			btnId = "bottle", -- 1023
			startViewX = viewX, -- 1024
			startViewY = viewY, -- 1025
			curViewX = viewX, -- 1026
			curViewY = viewY, -- 1027
			startOvX = ov.x, -- 1028
			startOvY = ov.y, -- 1029
			curOvX = ov.x, -- 1030
			curOvY = ov.y, -- 1031
			movedDistOv = 0 -- 1032
		} -- 1032
		return -- 1034
	end -- 1034
	if self.ctx.canShoot and self.aimCanvasFingerId < 0 and allowStageShoot then -- 1038
		self.aimCanvasFingerId = id -- 1039
		self.aimCanvasCancelHover = false -- 1040
		local assisted = snapPointAim( -- 1041
			stage.x, -- 1042
			stage.y, -- 1043
			self.ctx.enemyTargets, -- 1044
			44 * vp.uiScale, -- 1045
			self.settings.aimAssist -- 1046
		) -- 1046
		self.aimX = assisted.x -- 1048
		self.aimY = assisted.y -- 1049
		self.hasAim = true -- 1050
		self.fingers[id] = { -- 1051
			id = id, -- 1052
			fromMouse = false, -- 1053
			kind = "aim_canvas", -- 1054
			startViewX = viewX, -- 1055
			startViewY = viewY, -- 1056
			curViewX = viewX, -- 1057
			curViewY = viewY, -- 1058
			startOvX = ov.x, -- 1059
			startOvY = ov.y, -- 1060
			curOvX = ov.x, -- 1061
			curOvY = ov.y, -- 1062
			movedDistOv = 0 -- 1063
		} -- 1063
	end -- 1063
end -- 834
function TouchRouter.prototype.startStick(self, id, viewX, viewY, ovX, ovY, fromMouse) -- 1068
	local vp = self.ctx.viewport -- 1076
	local r = self.ctx.stickMaxR -- 1077
	local safeL = vp.safe.left / math.max(0.25, self.ctx.overlayScale) -- 1078
	local safeB = vp.safe.bottom / math.max(0.25, self.ctx.overlayScale) -- 1079
	local ox = self.ctx.stickDefaultX -- 1080
	local oy = self.ctx.stickDefaultY -- 1081
	if not self.ctx.stickFixedOrigin then -- 1082
		ox = clamp( -- 1083
			ovX, -- 1083
			safeL + r + 14, -- 1083
			math.max(safeL + r + 14, self.ctx.stickZoneMaxX - 18) -- 1083
		) -- 1083
		oy = clamp( -- 1084
			ovY, -- 1084
			safeB + r + 14, -- 1084
			math.max(safeB + r + 14, self.ctx.stickZoneMaxY - r * 0.6) -- 1084
		) -- 1084
	else -- 1084
		local softSpan = math.min(26, r * 0.45) -- 1087
		ox = clamp( -- 1088
			ovX, -- 1088
			math.max(safeL + r * 0.72, self.ctx.stickDefaultX - softSpan), -- 1088
			math.min(self.ctx.stickZoneMaxX - r * 0.6, self.ctx.stickDefaultX + softSpan) -- 1088
		) -- 1088
		oy = clamp( -- 1089
			ovY, -- 1089
			math.max(safeB + r * 0.72, self.ctx.stickDefaultY - softSpan), -- 1089
			math.min(self.ctx.stickZoneMaxY - r * 0.5, self.ctx.stickDefaultY + softSpan) -- 1089
		) -- 1089
	end -- 1089
	self.stickFingerId = id -- 1091
	self.stickOriginX = ox -- 1092
	self.stickOriginY = oy -- 1093
	self.stickKnobX = ovX -- 1094
	self.stickKnobY = ovY -- 1095
	self.fingers[id] = { -- 1096
		id = id, -- 1097
		fromMouse = fromMouse, -- 1098
		kind = "stick", -- 1099
		startViewX = viewX, -- 1100
		startViewY = viewY, -- 1101
		curViewX = viewX, -- 1102
		curViewY = viewY, -- 1103
		startOvX = ovX, -- 1104
		startOvY = ovY, -- 1105
		curOvX = ovX, -- 1106
		curOvY = ovY, -- 1107
		movedDistOv = 0 -- 1108
	} -- 1108
	self:updateStickFromOverlay(ovX, ovY) -- 1110
end -- 1068
function TouchRouter.prototype.triggerInteractAction(self, id) -- 1113
	if self.ctx.cartNearby then -- 1114
		if self.cartGripLatched or self.ctx.cartGripping then -- 1115
			self.cartGripLatched = false -- 1116
			self.cartGripSeenActive = false -- 1117
			if self.ctx.cartUsesToggle then -- 1118
				self.qInteractPressed = true -- 1119
			end -- 1119
		else -- 1119
			self.cartGripLatched = true -- 1122
			self.cartGripSeenActive = false -- 1123
			self.qInteractPressed = true -- 1124
		end -- 1124
		self:vibrate(0.018) -- 1126
		return -- 1127
	end -- 1127
	self.interactFingerId = id -- 1129
	self.qInteractPressed = true -- 1130
	self:vibrate(0.015) -- 1131
end -- 1113
function TouchRouter.prototype.onButtonPressed(self, btn, id, ovX, ovY, fromMouse) -- 1134
	local vp = self.ctx.viewport -- 1141
	if btn.id == "interact" then -- 1142
		self:triggerInteractAction(id) -- 1143
	elseif btn.id == "jump" then -- 1144
		if self.ctx.childMode and self.ctx.inLowArch then -- 1146
			return -- 1147
		end -- 1147
		if self.ctx.childMode and self.crouchToggled then -- 1149
			self.crouchToggled = false -- 1150
		end -- 1150
		self.jumpFingerId = id -- 1152
		self.qJumpPressed = true -- 1153
		if not fromMouse then -- 1154
			self:vibrate(0.014) -- 1154
		end -- 1154
	elseif btn.id == "cover" then -- 1155
		if self.ctx.childMode then -- 1156
			self.slowToggled = not self.slowToggled -- 1157
		else -- 1157
			self.coverToggled = not self.coverToggled -- 1159
			self.coverNearSeen = self.ctx.coverNear -- 1160
		end -- 1160
		if not fromMouse then -- 1162
			self:vibrate(0.012) -- 1162
		end -- 1162
	elseif btn.id == "crouch" then -- 1163
		self.crouchToggled = not self.crouchToggled -- 1164
		if not fromMouse then -- 1165
			self:vibrate(0.012) -- 1165
		end -- 1165
	elseif btn.id == "artifact" then -- 1166
		self.qArtifactPressed = true -- 1167
		if not fromMouse then -- 1168
			self:vibrate(0.02) -- 1168
		end -- 1168
	elseif btn.id == "flare" then -- 1169
		self.qFlarePressed = true -- 1170
		if not fromMouse then -- 1171
			self:vibrate(0.018) -- 1171
		end -- 1171
	elseif btn.id == "pause" then -- 1172
		self.qPausePressed = true -- 1173
		if not fromMouse then -- 1174
			self:vibrate(0.014) -- 1174
		end -- 1174
	elseif btn.id == "retry" then -- 1175
		self.qRetryPressed = true -- 1176
		if not fromMouse then -- 1177
			self:vibrate(0.016) -- 1177
		end -- 1177
	elseif btn.id == "mute" then -- 1178
		self.qMutePressed = true -- 1179
	elseif btn.id == "fullscreen" then -- 1180
		self.qFullscreenPressed = true -- 1181
	elseif btn.id == "nav_up" then -- 1182
		self.qNavUp = true -- 1183
	elseif btn.id == "nav_down" then -- 1184
		self.qNavDown = true -- 1185
	elseif btn.id == "nav_left" then -- 1186
		self.qNavLeft = true -- 1187
	elseif btn.id == "nav_right" then -- 1188
		self.qNavRight = true -- 1189
	elseif btn.id == "nav_confirm" then -- 1190
		self.qNavConfirm = true -- 1191
	elseif btn.id == "nav_back" then -- 1192
		self.qNavBack = true -- 1193
	elseif btn.id == "fire" then -- 1194
		self.fireFingerId = id -- 1195
		self.fireStickDragging = false -- 1196
		self.fireOriginX = btn.x -- 1197
		self.fireOriginY = btn.y -- 1198
		self.fireKnobX = btn.x -- 1199
		self.fireKnobY = btn.y -- 1200
		local smart = pickSmartFireTarget( -- 1201
			self.ctx.playerScreenX, -- 1202
			self.ctx.playerScreenY, -- 1203
			self.stickMoveX < 0 and -1 or (self.stickMoveX > 0 and 1 or self.ctx.playerFacing), -- 1204
			vp.stageW, -- 1205
			vp.stageH, -- 1206
			vp.uiScale, -- 1207
			self.ctx.enemyTargets, -- 1208
			self.settings.aimAssist, -- 1209
			self.hasAim and ({x = self.aimX, y = self.aimY}) or nil -- 1210
		) -- 1210
		self.aimX = smart.x -- 1212
		self.aimY = smart.y -- 1213
		self.hasAim = true -- 1214
		if not fromMouse then -- 1215
			self:vibrate(0.012) -- 1215
		end -- 1215
	elseif btn.id == "bottle" then -- 1216
		self.bottleFingerId = id -- 1217
		self.bottleFromDeckButton = self.enablePortrait and vp.isPortrait -- 1218
		self.bottleOriginOvX = btn.x -- 1219
		self.bottleOriginOvY = btn.y -- 1220
		self.bottleCancelHover = false -- 1221
		self.bottleFingerOvX = ovX -- 1222
		self.bottleFingerOvY = ovY -- 1223
		local dir = self.ctx.playerFacing < 0 and -1 or 1 -- 1224
		self.aimX = clamp( -- 1225
			self.ctx.playerScreenX + dir * 180 * vp.uiScale, -- 1225
			24, -- 1225
			math.max(48, vp.stageW - 24) -- 1225
		) -- 1225
		self.aimY = clamp( -- 1226
			self.ctx.playerScreenY - 18 * vp.uiScale, -- 1226
			20, -- 1226
			math.max(40, vp.stageH - 48) -- 1226
		) -- 1226
		self.hasAim = true -- 1227
		if not fromMouse then -- 1228
			self:vibrate(0.015) -- 1228
		end -- 1228
	end -- 1228
end -- 1134
function TouchRouter.prototype.updateStickFromOverlay(self, ovX, ovY) -- 1232
	local maxR = math.max(24, self.ctx.stickMaxR) -- 1233
	local dead = maxR * STICK_DEAD_RATIO -- 1234
	local dx = ovX - self.stickOriginX -- 1235
	local dy = ovY - self.stickOriginY -- 1236
	local dist = hypot(dx, dy) -- 1237
	if not self.ctx.stickFixedOrigin and dist > maxR * 1.12 then -- 1240
		local vp = self.ctx.viewport -- 1241
		local safeL = vp.safe.left / math.max(0.25, self.ctx.overlayScale) -- 1242
		local safeB = vp.safe.bottom / math.max(0.25, self.ctx.overlayScale) -- 1243
		local pull = dist - maxR * 1.12 -- 1244
		local nxDir = dx / dist -- 1245
		local nyDir = dy / dist -- 1246
		self.stickOriginX = clamp( -- 1247
			self.stickOriginX + nxDir * pull, -- 1248
			safeL + maxR * 0.72, -- 1249
			math.max(safeL + maxR * 0.72, self.ctx.stickZoneMaxX - 18) -- 1250
		) -- 1250
		self.stickOriginY = clamp( -- 1252
			self.stickOriginY + nyDir * pull, -- 1253
			safeB + maxR * 0.72, -- 1254
			math.max(safeB + maxR * 0.72, self.ctx.stickZoneMaxY - maxR * 0.5) -- 1255
		) -- 1255
		dx = ovX - self.stickOriginX -- 1257
		dy = ovY - self.stickOriginY -- 1258
		dist = hypot(dx, dy) -- 1259
	end -- 1259
	if dist <= 0.001 then -- 1262
		self.stickKnobX = self.stickOriginX -- 1263
		self.stickKnobY = self.stickOriginY -- 1264
		self.stickMoveX = 0 -- 1265
		self.stickMoveY = 0 -- 1266
		self.stickSlow = false -- 1267
		return -- 1268
	end -- 1268
	local clamped = math.min(dist, maxR) -- 1270
	self.stickKnobX = self.stickOriginX + dx / dist * clamped -- 1271
	self.stickKnobY = self.stickOriginY + dy / dist * clamped -- 1272
	if dist < dead then -- 1274
		self.stickMoveX = 0 -- 1275
		self.stickMoveY = 0 -- 1276
		self.stickSlow = false -- 1277
		return -- 1278
	end -- 1278
	local nx = dx / dist * (clamped / maxR) -- 1280
	local ny = dy / dist * (clamped / maxR) -- 1281
	local absNx = math.abs(nx) -- 1282
	local absNy = math.abs(ny) -- 1283
	self.stickMoveX = absNx >= 0.22 and (nx > 0 and 1 or -1) or 0 -- 1285
	if self.ctx.allowDepth then -- 1286
		if absNx < 0.22 then -- 1288
			self.stickMoveY = absNy >= 0.3 and (ny > 0 and -1 or 1) or 0 -- 1289
		else -- 1289
			local ratio = absNy / absNx -- 1291
			if self.stickMoveY ~= 0 then -- 1292
				self.stickMoveY = absNy >= 0.34 and ratio >= 0.48 and (ny > 0 and -1 or 1) or 0 -- 1293
			else -- 1293
				self.stickMoveY = absNy >= 0.44 and ratio >= 0.62 and (ny > 0 and -1 or 1) or 0 -- 1295
			end -- 1295
		end -- 1295
	else -- 1295
		self.stickMoveY = 0 -- 1299
	end -- 1299
	local movingAny = self.stickMoveX ~= 0 or self.stickMoveY ~= 0 -- 1302
	self.stickSlow = self.ctx.childMode and movingAny and clamped < maxR * 0.64 -- 1303
end -- 1232
function TouchRouter.prototype.handleTouchMoved(self, id, viewX, viewY, fromMouse) -- 1306
	local f = self.fingers[id] -- 1307
	if f == nil then -- 1308
		return -- 1309
	end -- 1309
	if self.enableMouseCompat then -- 1311
		if not fromMouse then -- 1312
			self.lastRealTouchClock = self.clockSec -- 1313
		else -- 1313
			self.qMouseConsumed = true -- 1315
		end -- 1315
	end -- 1315
	local vp = self.ctx.viewport -- 1318
	local portrait = self.enablePortrait and vp.isPortrait -- 1319
	local ov = self:toOverlay(viewX, viewY) -- 1320
	f.movedDistOv = f.movedDistOv + hypot(ov.x - f.curOvX, ov.y - f.curOvY) -- 1321
	f.curViewX = viewX -- 1322
	f.curViewY = viewY -- 1323
	f.curOvX = ov.x -- 1324
	f.curOvY = ov.y -- 1325
	if f.kind == "modal" and self.modalFingerId == id then -- 1327
		if f.mappedReloadPad == true then -- 1328
			local mapped = self:mapReloadPadToStage(ov.x, ov.y) -- 1329
			self.uiX = mapped.x -- 1330
			self.uiY = mapped.y -- 1331
		else -- 1331
			local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1333
			self.uiX = stage.x -- 1334
			self.uiY = stage.y -- 1335
		end -- 1335
		return -- 1337
	end -- 1337
	if f.kind == "stick" and self.stickFingerId == id then -- 1340
		self:updateStickFromOverlay(ov.x, ov.y) -- 1341
		return -- 1342
	end -- 1342
	if f.kind == "aim_canvas" and self.aimCanvasFingerId == id then -- 1345
		local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1346
		local cancel = self.ctx.fireCancelCenter or self.ctx.bottleCancelCenter -- 1347
		local inCancelRing = f.movedDistOv >= 10 and hypot(ov.x - cancel.x, ov.y - cancel.y) <= cancel.r -- 1348
		self.aimCanvasCancelHover = inCancelRing or portrait and not stage.inside -- 1349
		if not self.aimCanvasCancelHover then -- 1350
			local assisted = snapPointAim( -- 1351
				clamp( -- 1352
					stage.x, -- 1352
					8, -- 1352
					math.max(16, vp.stageW - 8) -- 1352
				), -- 1352
				clamp( -- 1353
					stage.y, -- 1353
					8, -- 1353
					math.max(16, vp.stageH - 8) -- 1353
				), -- 1353
				self.ctx.enemyTargets, -- 1354
				38 * vp.uiScale, -- 1355
				self.settings.aimAssist -- 1356
			) -- 1356
			self.aimX = assisted.x -- 1358
			self.aimY = assisted.y -- 1359
			self.hasAim = true -- 1360
		end -- 1360
		return -- 1362
	end -- 1362
	if f.kind == "btn" and f.btnId == "fire" and self.fireFingerId == id then -- 1365
		local maxR = FIRE_STICK_MAX_R_OV * self.settings.touchScale -- 1366
		local dx = ov.x - self.fireOriginX -- 1367
		local dy = ov.y - self.fireOriginY -- 1368
		local dist = hypot(dx, dy) -- 1369
		local clamped = math.min(dist, maxR) -- 1370
		self.fireKnobX = dist > 0.001 and self.fireOriginX + dx / dist * clamped or self.fireOriginX -- 1371
		self.fireKnobY = dist > 0.001 and self.fireOriginY + dy / dist * clamped or self.fireOriginY -- 1372
		if dist >= FIRE_STICK_DRAG_THRESHOLD_OV * self.settings.touchScale then -- 1373
			self.fireStickDragging = true -- 1374
			f.firedOnDrag = true -- 1375
			local cancel = self.ctx.fireCancelCenter or self.ctx.bottleCancelCenter -- 1376
			self.fireCancelHover = hypot(ov.x - cancel.x, ov.y - cancel.y) <= cancel.r -- 1377
			if not self.fireCancelHover then -- 1378
				local pt = snapConeAim( -- 1379
					self.ctx.playerScreenX, -- 1380
					self.ctx.playerScreenY, -- 1381
					dx / dist, -- 1382
					dy / dist, -- 1383
					260 * vp.uiScale, -- 1384
					vp.stageW, -- 1385
					vp.stageH, -- 1386
					self.ctx.enemyTargets, -- 1387
					self.settings.aimAssist -- 1388
				) -- 1388
				self.aimX = pt.x -- 1390
				self.aimY = pt.y -- 1391
				self.hasAim = true -- 1392
			end -- 1392
		else -- 1392
			self.fireCancelHover = false -- 1395
		end -- 1395
		return -- 1397
	end -- 1397
	if f.kind == "btn" and f.btnId == "bottle" and self.bottleFingerId == id then -- 1400
		self.bottleFingerOvX = ov.x -- 1401
		self.bottleFingerOvY = ov.y -- 1402
		local cancel = self.ctx.bottleCancelCenter -- 1403
		local dCancel = hypot(ov.x - cancel.x, ov.y - cancel.y) -- 1404
		self.bottleCancelHover = dCancel <= cancel.r -- 1405
		if not self.bottleCancelHover then -- 1406
			local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1407
			if portrait and self.bottleFromDeckButton then -- 1410
				local dx = ov.x - self.bottleOriginOvX -- 1411
				local dy = ov.y - self.bottleOriginOvY -- 1412
				local dir = self.ctx.playerFacing < 0 and -1 or 1 -- 1413
				local baseForward = dir * math.min(180 * vp.uiScale, vp.stageW * 0.28) -- 1414
				self.aimX = clamp( -- 1415
					self.ctx.playerScreenX + baseForward + dx * 2.2, -- 1415
					16, -- 1415
					math.max(32, vp.stageW - 16) -- 1415
				) -- 1415
				self.aimY = clamp( -- 1416
					self.ctx.playerScreenY + dy * 1.4, -- 1416
					16, -- 1416
					math.max(32, vp.stageH - 16) -- 1416
				) -- 1416
			else -- 1416
				self.aimX = clamp( -- 1418
					stage.x, -- 1418
					16, -- 1418
					math.max(32, vp.stageW - 16) -- 1418
				) -- 1418
				self.aimY = clamp( -- 1419
					stage.y + BOTTLE_AIM_Y_OFFSET_UI * vp.uiScale, -- 1419
					16, -- 1419
					math.max(32, vp.stageH - 20) -- 1419
				) -- 1419
			end -- 1419
			self.hasAim = true -- 1421
		end -- 1421
	end -- 1421
end -- 1306
function TouchRouter.prototype.handleTouchEnded(self, id, viewX, viewY, fromMouse) -- 1426
	local f = self.fingers[id] -- 1427
	if f == nil then -- 1428
		return -- 1429
	end -- 1429
	if self.enableMouseCompat then -- 1431
		if not fromMouse then -- 1432
			self.lastRealTouchClock = self.clockSec -- 1433
		else -- 1433
			self.qMouseConsumed = true -- 1435
		end -- 1435
	end -- 1435
	local vp = self.ctx.viewport -- 1438
	local portrait = self.enablePortrait and vp.isPortrait -- 1439
	local ov = self:toOverlay(viewX, viewY) -- 1440
	if f.kind == "modal" and self.modalFingerId == id then -- 1441
		if f.mappedReloadPad == true then -- 1442
			local mapped = self:mapReloadPadToStage(ov.x, ov.y) -- 1443
			self.uiX = mapped.x -- 1444
			self.uiY = mapped.y -- 1445
		else -- 1445
			local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1447
			self.uiX = stage.x -- 1448
			self.uiY = stage.y -- 1449
		end -- 1449
		self.uiHeld = false -- 1451
		self.uiReleasedQueue = true -- 1452
		self.modalFingerId = -1 -- 1453
		__TS__Delete(self.fingers, id) -- 1454
		return -- 1455
	end -- 1455
	if f.kind == "aim_canvas" and self.aimCanvasFingerId == id then -- 1458
		if self.ctx.canShoot and not self.aimCanvasCancelHover then -- 1459
			self.qFirePressed = true -- 1460
			if not fromMouse then -- 1461
				self:vibrate(0.016) -- 1461
			end -- 1461
		elseif self.aimCanvasCancelHover and not fromMouse then -- 1462
			self:vibrate(0.01) -- 1463
		end -- 1463
	elseif f.kind == "btn" and f.btnId == "fire" and self.fireFingerId == id then -- 1465
		if self.ctx.canShoot and not self.fireCancelHover then -- 1466
			self.qFirePressed = true -- 1467
			if not fromMouse then -- 1468
				self:vibrate(0.016) -- 1468
			end -- 1468
		elseif self.fireCancelHover and not fromMouse then -- 1469
			self:vibrate(0.01) -- 1470
		end -- 1470
	elseif f.kind == "btn" and f.btnId == "bottle" and self.bottleFingerId == id then -- 1472
		local cancel = self.ctx.bottleCancelCenter -- 1473
		local dCancel = hypot(ov.x - cancel.x, ov.y - cancel.y) -- 1474
		if dCancel <= cancel.r then -- 1475
			self.qBottleCanceled = true -- 1476
			if not fromMouse then -- 1477
				self:vibrate(0.012) -- 1477
			end -- 1477
		end -- 1477
	end -- 1477
	self:releaseFingerById(id) -- 1481
end -- 1426
return ____exports -- 1426
