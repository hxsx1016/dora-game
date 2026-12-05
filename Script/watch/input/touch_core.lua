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
local ____input_seq = require("Script.watch.input.input_seq") -- 19
local nextInputEventSeq = ____input_seq.nextInputEventSeq -- 19
local ____controls_config = require("Script.watch.controls_config") -- 20
local TOUCH_OPACITY_STEPS = ____controls_config.TOUCH_OPACITY_STEPS -- 23
local TOUCH_SCALE_STEPS = ____controls_config.TOUCH_SCALE_STEPS -- 24
local defaultControlSettings = ____controls_config.defaultControlSettings -- 25
local nextStepValue = ____controls_config.nextStepValue -- 26
local saveControlSettings = ____controls_config.saveControlSettings -- 27
local ____platform_mobile = require("Script.watch.platform_mobile") -- 29
local computeLandscapeSafeViewport = ____platform_mobile.computeLandscapeSafeViewport -- 30
local triggerMobileHaptics = ____platform_mobile.triggerMobileHaptics -- 31
local viewToStage = ____platform_mobile.viewToStage -- 32
local STICK_DEAD_RATIO = 0.18 -- 241
local FIRE_STICK_DRAG_THRESHOLD_OV = 16 -- 242
local FIRE_STICK_MAX_R_OV = 54 -- 243
local BOTTLE_AIM_Y_OFFSET_UI = 12 -- 244
local SYNTHETIC_MOUSE_COOLDOWN_SEC = 0.25 -- 245
local function clamp(v, lo, hi) -- 247
	return v < lo and lo or (v > hi and hi or v) -- 248
end -- 247
local function hypot(dx, dy) -- 251
	return math.sqrt(dx * dx + dy * dy) -- 252
end -- 251
local function isInstantUiButton(id) -- 255
	return id == "pause" or id == "retry" or id == "mute" or id == "fullscreen" or id == "nav_up" or id == "nav_down" or id == "nav_left" or id == "nav_right" or id == "nav_confirm" or id == "nav_back" -- 256
end -- 255
____exports.TouchRouter = __TS__Class() -- 268
local TouchRouter = ____exports.TouchRouter -- 268
TouchRouter.name = "TouchRouter" -- 268
function TouchRouter.prototype.____constructor(self, sharedSettings, opts) -- 386
	self.fingers = {} -- 273
	self.ctx = { -- 275
		viewport = computeLandscapeSafeViewport(1280, 720), -- 276
		overlayScale = 1, -- 277
		overlayActive = false, -- 278
		allowAutoGameplayTouch = true, -- 279
		allowMouseOnOverlay = false, -- 280
		modal = true, -- 281
		gameplayActive = false, -- 282
		cutsceneBlocking = false, -- 283
		childMode = false, -- 284
		allowDepth = false, -- 285
		canShoot = false, -- 286
		canBottleAim = false, -- 287
		cartNearby = false, -- 288
		cartGripping = false, -- 289
		cartUsesToggle = false, -- 290
		coverNear = false, -- 291
		playerRolling = false, -- 292
		inLowArch = false, -- 293
		inTowerEnd = false, -- 294
		playerFacing = 1, -- 295
		playerScreenX = 640, -- 296
		playerScreenY = 240, -- 297
		enemyTargets = {}, -- 298
		stickZoneMaxX = 560, -- 299
		stickZoneMaxY = 600, -- 300
		stickDefaultX = 148, -- 301
		stickDefaultY = 144, -- 302
		stickMaxR = 64, -- 303
		stickFixedOrigin = false, -- 304
		buttons = {}, -- 305
		rectZones = {}, -- 306
		bottleCancelCenter = {x = 1120, y = 120, r = 44} -- 307
	} -- 307
	self.stickFingerId = -1 -- 310
	self.stickOriginX = 148 -- 311
	self.stickOriginY = 144 -- 312
	self.stickKnobX = 148 -- 313
	self.stickKnobY = 144 -- 314
	self.stickMoveX = 0 -- 315
	self.stickMoveY = 0 -- 316
	self.stickSlow = false -- 317
	self.coverToggled = false -- 319
	self.crouchToggled = false -- 320
	self.slowToggled = false -- 321
	self.cartGripLatched = false -- 322
	self.cartGripSeenActive = false -- 323
	self.coverNearSeen = false -- 324
	self.interactFingerId = -1 -- 326
	self.jumpFingerId = -1 -- 327
	self.fireFingerId = -1 -- 328
	self.fireStickDragging = false -- 329
	self.fireCancelHover = false -- 330
	self.fireOriginX = 1110 -- 331
	self.fireOriginY = 154 -- 332
	self.fireKnobX = 1110 -- 333
	self.fireKnobY = 154 -- 334
	self.bottleFingerId = -1 -- 335
	self.bottleFromDeckButton = false -- 336
	self.bottleOriginOvX = 0 -- 337
	self.bottleOriginOvY = 0 -- 338
	self.bottleCancelHover = false -- 339
	self.bottleFingerOvX = 0 -- 340
	self.bottleFingerOvY = 0 -- 341
	self.aimCanvasFingerId = -1 -- 342
	self.aimCanvasCancelHover = false -- 343
	self.modalFingerId = -1 -- 345
	self.uiX = 0 -- 346
	self.uiY = 0 -- 347
	self.uiPrevX = 0 -- 348
	self.uiPrevY = 0 -- 349
	self.uiHeld = false -- 350
	self.uiPressedQueue = false -- 351
	self.uiReleasedQueue = false -- 352
	self.hasAim = false -- 354
	self.aimX = 640 -- 355
	self.aimY = 300 -- 356
	self.qHadRealTouch = false -- 358
	self.qHadGameplayTouch = false -- 359
	self.qHadUiTouch = false -- 360
	self.qAnyTapBegan = false -- 361
	self.qTouchActionSeq = 0 -- 362
	self.qMouseConsumed = false -- 363
	self.qJumpPressed = false -- 364
	self.qInteractPressed = false -- 365
	self.qFirePressed = false -- 366
	self.qFlarePressed = false -- 367
	self.qPausePressed = false -- 368
	self.qEmergencyPausePressed = false -- 369
	self.qRetryPressed = false -- 370
	self.qArtifactPressed = false -- 371
	self.qMutePressed = false -- 372
	self.qFullscreenPressed = false -- 373
	self.qBottleCanceled = false -- 374
	self.qNavUp = false -- 375
	self.qNavDown = false -- 376
	self.qNavLeft = false -- 377
	self.qNavRight = false -- 378
	self.qNavConfirm = false -- 379
	self.qNavBack = false -- 380
	self.qZoneTap = "" -- 381
	self.clockSec = 10 -- 383
	self.lastRealTouchClock = -10 -- 384
	self.settings = sharedSettings ~= nil and sharedSettings or defaultControlSettings() -- 387
	self.enableMouseCompat = (opts and opts.enableMouseCompat) == true -- 388
	self.enablePortrait = (opts and opts.enablePortrait) ~= false -- 389
end -- 386
function TouchRouter.prototype.attach(self, parent) -- 392
	if self.listenerNode ~= nil then -- 392
		return -- 394
	end -- 394
	local n = Node() -- 396
	n.size = Size(0, 0) -- 397
	n.position = Vec2(0, 0) -- 398
	n.order = 120 -- 399
	n.swallowTouches = false -- 400
	n.touchEnabled = true -- 401
	n:onTapBegan(function(touch) -- 402
		local loc = touch.viewLocation -- 403
		self:handleTouchBegan(touch.id, loc.x, loc.y, touch.fromMouse) -- 404
	end) -- 402
	n:onTapMoved(function(touch) -- 406
		local loc = touch.viewLocation -- 407
		self:handleTouchMoved(touch.id, loc.x, loc.y, touch.fromMouse) -- 408
	end) -- 406
	n:onTapEnded(function(touch) -- 410
		local loc = touch.viewLocation -- 411
		self:handleTouchEnded(touch.id, loc.x, loc.y, touch.fromMouse) -- 412
	end) -- 410
	n:addTo(parent) -- 414
	self.listenerNode = n -- 415
end -- 392
function TouchRouter.prototype.injectTouch(self, phase, id, viewX, viewY, fromMouse) -- 418
	if fromMouse == nil then -- 418
		fromMouse = false -- 423
	end -- 423
	if phase == "began" then -- 423
		self:handleTouchBegan(id, viewX, viewY, fromMouse) -- 426
	elseif phase == "moved" then -- 426
		self:handleTouchMoved(id, viewX, viewY, fromMouse) -- 428
	else -- 428
		self:handleTouchEnded(id, viewX, viewY, fromMouse) -- 430
	end -- 430
end -- 418
function TouchRouter.prototype.cycleOpacity(self) -- 434
	self.settings.touchOpacity = nextStepValue(self.settings.touchOpacity, TOUCH_OPACITY_STEPS, 1) -- 435
	saveControlSettings(self.settings) -- 436
	return self.settings.touchOpacity -- 437
end -- 434
function TouchRouter.prototype.cycleScale(self) -- 440
	self.settings.touchScale = nextStepValue(self.settings.touchScale, TOUCH_SCALE_STEPS, 1) -- 441
	saveControlSettings(self.settings) -- 442
	return self.settings.touchScale -- 443
end -- 440
function TouchRouter.prototype.toggleAimAssist(self) -- 446
	self.settings.aimAssist = not self.settings.aimAssist -- 447
	saveControlSettings(self.settings) -- 448
	return self.settings.aimAssist -- 449
end -- 446
function TouchRouter.prototype.toggleHaptics(self) -- 452
	self.settings.haptics = not self.settings.haptics -- 453
	saveControlSettings(self.settings) -- 454
	if self.settings.haptics then -- 454
		self:vibrate(0.018) -- 456
	end -- 456
	return self.settings.haptics -- 458
end -- 452
function TouchRouter.prototype.vibrate(self, seconds) -- 461
	triggerMobileHaptics(seconds, self.settings.haptics) -- 462
end -- 461
function TouchRouter.prototype.isSuppressingSyntheticMouse(self) -- 465
	if not self.enableMouseCompat then -- 465
		return false -- 467
	end -- 467
	if self:hasActiveRealFinger() then -- 467
		return true -- 470
	end -- 470
	return self.clockSec - self.lastRealTouchClock < SYNTHETIC_MOUSE_COOLDOWN_SEC -- 472
end -- 465
function TouchRouter.prototype.hasActiveRealFinger(self) -- 475
	for k in pairs(self.fingers) do -- 476
		local f = self.fingers[k] -- 477
		if f ~= nil and not f.fromMouse then -- 477
			return true -- 479
		end -- 479
	end -- 479
	return false -- 482
end -- 475
function TouchRouter.prototype.hasActiveMouseOverlayFinger(self) -- 485
	if not self.enableMouseCompat then -- 485
		return false -- 487
	end -- 487
	for k in pairs(self.fingers) do -- 489
		local f = self.fingers[k] -- 490
		if f ~= nil and f.fromMouse then -- 490
			return true -- 492
		end -- 492
	end -- 492
	return false -- 495
end -- 485
function TouchRouter.prototype.setFrameContext(self, next, dt) -- 498
	if self.enableMouseCompat then -- 498
		self.clockSec = self.clockSec + math.min( -- 500
			0.05, -- 500
			math.max(0, dt) -- 500
		) -- 500
	end -- 500
	local wasModal = self.ctx.modal -- 502
	local wasCutscene = self.ctx.cutsceneBlocking -- 503
	self.ctx = next -- 504
	if not wasModal and next.modal or not wasCutscene and next.cutsceneBlocking then -- 504
		self:releaseGameplayFingers() -- 507
	end -- 507
	if next.playerRolling then -- 507
		self.coverToggled = false -- 511
	end -- 511
	if self.coverToggled then -- 511
		if next.coverNear then -- 511
			self.coverNearSeen = true -- 515
		elseif self.coverNearSeen then -- 515
			self.coverToggled = false -- 517
			self.coverNearSeen = false -- 518
		end -- 518
	else -- 518
		self.coverNearSeen = false -- 521
	end -- 521
	if self.cartGripLatched then -- 521
		if next.cartGripping then -- 521
			self.cartGripSeenActive = true -- 526
		elseif not next.cartNearby or self.cartGripSeenActive then -- 526
			self.cartGripLatched = false -- 528
			self.cartGripSeenActive = false -- 529
		end -- 529
	else -- 529
		self.cartGripSeenActive = false -- 532
	end -- 532
	if not next.canBottleAim and self.bottleFingerId >= 0 then -- 532
		self:releaseFingerById(self.bottleFingerId) -- 536
	end -- 536
	if next.childMode then -- 536
		self.coverToggled = false -- 540
	else -- 540
		self.crouchToggled = false -- 542
		self.slowToggled = false -- 543
	end -- 543
end -- 498
function TouchRouter.prototype.releaseAll(self, keepToggles) -- 547
	if keepToggles == nil then -- 547
		keepToggles = false -- 547
	end -- 547
	self.fingers = {} -- 548
	self.stickFingerId = -1 -- 549
	self.stickMoveX = 0 -- 550
	self.stickMoveY = 0 -- 551
	self.stickSlow = false -- 552
	self.interactFingerId = -1 -- 553
	self.jumpFingerId = -1 -- 554
	self.fireFingerId = -1 -- 555
	self.fireStickDragging = false -- 556
	self.bottleFingerId = -1 -- 557
	self.bottleCancelHover = false -- 558
	self.aimCanvasFingerId = -1 -- 559
	self.modalFingerId = -1 -- 560
	self.uiHeld = false -- 561
	self.uiPressedQueue = false -- 562
	self.uiReleasedQueue = false -- 563
	if not keepToggles then -- 563
		self.coverToggled = false -- 565
		self.crouchToggled = false -- 566
		self.slowToggled = false -- 567
		self.cartGripLatched = false -- 568
		self.cartGripSeenActive = false -- 569
		self.coverNearSeen = false -- 570
		self.hasAim = false -- 571
	end -- 571
end -- 547
function TouchRouter.prototype.clearRoomStates(self) -- 575
	self:releaseAll(false) -- 576
	self.qTouchActionSeq = 0 -- 577
	self.qJumpPressed = false -- 578
	self.qInteractPressed = false -- 579
	self.qFirePressed = false -- 580
	self.qFlarePressed = false -- 581
	self.qPausePressed = false -- 582
	self.qEmergencyPausePressed = false -- 583
	self.qRetryPressed = false -- 584
	self.qArtifactPressed = false -- 585
	self.qMutePressed = false -- 586
	self.qFullscreenPressed = false -- 587
	self.qBottleCanceled = false -- 588
	self.qNavUp = false -- 589
	self.qNavDown = false -- 590
	self.qNavLeft = false -- 591
	self.qNavRight = false -- 592
	self.qNavConfirm = false -- 593
	self.qNavBack = false -- 594
	self.qZoneTap = "" -- 595
end -- 575
function TouchRouter.prototype.releaseGameplayFingers(self) -- 598
	local ids = {} -- 599
	for k in pairs(self.fingers) do -- 600
		local f = self.fingers[k] -- 601
		if f ~= nil and f.kind ~= "modal" then -- 601
			ids[#ids + 1] = f.id -- 603
		end -- 603
	end -- 603
	local i = 0 -- 606
	do -- 606
		i = 0 -- 607
		while i < #ids do -- 607
			self:releaseFingerById(ids[i + 1]) -- 608
			i = i + 1 -- 607
		end -- 607
	end -- 607
end -- 598
function TouchRouter.prototype.releaseFingerById(self, id) -- 612
	local f = self.fingers[id] -- 613
	if f == nil then -- 613
		return -- 614
	end -- 614
	__TS__Delete(self.fingers, id) -- 615
	if self.stickFingerId == id then -- 615
		self.stickFingerId = -1 -- 617
		self.stickMoveX = 0 -- 618
		self.stickMoveY = 0 -- 619
		self.stickSlow = false -- 620
	end -- 620
	if self.interactFingerId == id then -- 620
		self.interactFingerId = -1 -- 622
	end -- 622
	if self.jumpFingerId == id then -- 622
		self.jumpFingerId = -1 -- 623
	end -- 623
	if self.fireFingerId == id then -- 623
		self.fireFingerId = -1 -- 625
		self.fireStickDragging = false -- 626
		self.fireCancelHover = false -- 627
	end -- 627
	if self.bottleFingerId == id then -- 627
		self.bottleFingerId = -1 -- 630
		self.bottleFromDeckButton = false -- 631
		self.bottleCancelHover = false -- 632
	end -- 632
	if self.aimCanvasFingerId == id then -- 632
		self.aimCanvasFingerId = -1 -- 635
		self.aimCanvasCancelHover = false -- 636
	end -- 636
	if self.modalFingerId == id then -- 636
		self.modalFingerId = -1 -- 639
		self.uiHeld = false -- 640
	end -- 640
end -- 612
function TouchRouter.prototype.getStickVisual(self) -- 644
	local r = self.ctx.stickMaxR -- 645
	if self.stickFingerId >= 0 then -- 645
		return { -- 647
			active = true, -- 648
			originX = self.stickOriginX, -- 649
			originY = self.stickOriginY, -- 650
			knobX = self.stickKnobX, -- 651
			knobY = self.stickKnobY, -- 652
			radius = r, -- 653
			slowZone = self.stickSlow, -- 654
			allowDepth = self.ctx.allowDepth -- 655
		} -- 655
	end -- 655
	return { -- 658
		active = false, -- 659
		originX = self.ctx.stickDefaultX, -- 660
		originY = self.ctx.stickDefaultY, -- 661
		knobX = self.ctx.stickDefaultX, -- 662
		knobY = self.ctx.stickDefaultY, -- 663
		radius = r, -- 664
		slowZone = false, -- 665
		allowDepth = self.ctx.allowDepth -- 666
	} -- 666
end -- 644
function TouchRouter.prototype.getFireStickVisual(self) -- 670
	local cancel = self.ctx.fireCancelCenter or self.ctx.bottleCancelCenter -- 671
	local aimF = self.aimCanvasFingerId >= 0 and self.fingers[self.aimCanvasFingerId] or nil -- 672
	local stageAiming = aimF ~= nil and aimF.movedDistOv >= 10 -- 673
	local ____temp_6 = self.fireFingerId >= 0 -- 675
	local ____self_fireStickDragging_7 = self.fireStickDragging -- 676
	local ____stageAiming_8 = stageAiming -- 677
	local ____self_fireOriginX_9 = self.fireOriginX -- 678
	local ____self_fireOriginY_10 = self.fireOriginY -- 679
	local ____self_fireKnobX_11 = self.fireKnobX -- 680
	local ____self_fireKnobY_12 = self.fireKnobY -- 681
	local ____temp_13 = FIRE_STICK_MAX_R_OV * self.settings.touchScale -- 682
	local ____table_fireStickDragging_5 -- 683
	if self.fireStickDragging then -- 683
		____table_fireStickDragging_5 = self.fireCancelHover -- 683
	else -- 683
		local ____stageAiming_4 -- 683
		if stageAiming then -- 683
			____stageAiming_4 = self.aimCanvasCancelHover -- 683
		else -- 683
			____stageAiming_4 = false -- 683
		end -- 683
		____table_fireStickDragging_5 = ____stageAiming_4 -- 683
	end -- 683
	return { -- 674
		active = ____temp_6, -- 675
		dragging = ____self_fireStickDragging_7, -- 676
		stageAiming = ____stageAiming_8, -- 677
		originX = ____self_fireOriginX_9, -- 678
		originY = ____self_fireOriginY_10, -- 679
		knobX = ____self_fireKnobX_11, -- 680
		knobY = ____self_fireKnobY_12, -- 681
		radius = ____temp_13, -- 682
		cancelHover = ____table_fireStickDragging_5, -- 683
		cancelX = cancel.x, -- 684
		cancelY = cancel.y, -- 685
		cancelR = cancel.r -- 686
	} -- 686
end -- 670
function TouchRouter.prototype.getBottleDragVisual(self) -- 690
	return { -- 691
		active = self.bottleFingerId >= 0, -- 692
		cancelHover = self.bottleCancelHover, -- 693
		cancelX = self.ctx.bottleCancelCenter.x, -- 694
		cancelY = self.ctx.bottleCancelCenter.y, -- 695
		cancelR = self.ctx.bottleCancelCenter.r, -- 696
		fingerOvX = self.bottleFingerOvX, -- 697
		fingerOvY = self.bottleFingerOvY -- 698
	} -- 698
end -- 690
function TouchRouter.prototype.isButtonHeld(self, id) -- 702
	if id == "interact" then -- 702
		return self.interactFingerId >= 0 or self.cartGripLatched -- 703
	end -- 703
	if id == "jump" then -- 703
		return self.jumpFingerId >= 0 -- 704
	end -- 704
	if id == "fire" then -- 704
		return self.fireFingerId >= 0 -- 705
	end -- 705
	if id == "bottle" then -- 705
		return self.bottleFingerId >= 0 -- 706
	end -- 706
	if id == "cover" then -- 706
		local ____table_ctx_childMode_14 -- 707
		if self.ctx.childMode then -- 707
			____table_ctx_childMode_14 = self.slowToggled -- 707
		else -- 707
			____table_ctx_childMode_14 = self.coverToggled -- 707
		end -- 707
		return ____table_ctx_childMode_14 -- 707
	end -- 707
	if id == "crouch" then -- 707
		return self.crouchToggled -- 708
	end -- 708
	return false -- 709
end -- 702
function TouchRouter.prototype.consumeSnapshot(self) -- 712
	local uiDx = self.uiX - self.uiPrevX -- 713
	local uiDy = self.uiY - self.uiPrevY -- 714
	self.uiPrevX = self.uiX -- 715
	self.uiPrevY = self.uiY -- 716
	local cartHold = self.cartGripLatched and not self.ctx.cartUsesToggle -- 718
	local suppressSyntheticMouse = self:isSuppressingSyntheticMouse() -- 719
	local mouseConsumed = self.enableMouseCompat and (self.qMouseConsumed or self:hasActiveMouseOverlayFinger()) -- 720
	local ____self_qHadRealTouch_16 = self.qHadRealTouch -- 723
	local ____self_qHadGameplayTouch_17 = self.qHadGameplayTouch -- 724
	local ____self_qHadUiTouch_18 = self.qHadUiTouch -- 725
	local ____self_qAnyTapBegan_19 = self.qAnyTapBegan -- 726
	local ____self_qTouchActionSeq_20 = self.qTouchActionSeq -- 727
	local ____suppressSyntheticMouse_21 = suppressSyntheticMouse -- 728
	local ____self_stickMoveX_22 = self.stickMoveX -- 730
	local ____self_stickMoveY_23 = self.stickMoveY -- 731
	local ____temp_24 = self.jumpFingerId >= 0 -- 732
	local ____self_qJumpPressed_25 = self.qJumpPressed -- 733
	local ____self_crouchToggled_26 = self.crouchToggled -- 734
	local ____table_ctx_childMode_15 -- 735
	if self.ctx.childMode then -- 735
		____table_ctx_childMode_15 = self.slowToggled or self.stickSlow -- 735
	else -- 735
		____table_ctx_childMode_15 = self.coverToggled -- 735
	end -- 735
	local snap = { -- 722
		hadRealTouch = ____self_qHadRealTouch_16, -- 723
		hadGameplayTouch = ____self_qHadGameplayTouch_17, -- 724
		hadUiTouch = ____self_qHadUiTouch_18, -- 725
		anyTapBegan = ____self_qAnyTapBegan_19, -- 726
		touchActionSeq = ____self_qTouchActionSeq_20, -- 727
		suppressSyntheticMouse = ____suppressSyntheticMouse_21, -- 728
		mouseConsumedByOverlay = mouseConsumed, -- 729
		moveX = ____self_stickMoveX_22, -- 730
		moveY = ____self_stickMoveY_23, -- 731
		jumpHeld = ____temp_24, -- 732
		jumpPressed = ____self_qJumpPressed_25, -- 733
		crouchHeld = ____self_crouchToggled_26, -- 734
		coverHeld = ____table_ctx_childMode_15, -- 735
		interactHeld = self.interactFingerId >= 0 or cartHold, -- 736
		interactPressed = self.qInteractPressed, -- 737
		aimHeld = self.bottleFingerId >= 0, -- 738
		fireHeld = self.qFirePressed, -- 741
		firePressed = self.qFirePressed, -- 742
		flarePressed = self.qFlarePressed, -- 743
		pausePressed = self.qPausePressed, -- 744
		emergencyPausePressed = self.qEmergencyPausePressed, -- 745
		retryPressed = self.qRetryPressed, -- 746
		artifactPressed = self.qArtifactPressed, -- 747
		mutePressed = self.qMutePressed, -- 748
		fullscreenPressed = self.qFullscreenPressed, -- 749
		bottleCanceled = self.qBottleCanceled, -- 750
		navUp = self.qNavUp, -- 751
		navDown = self.qNavDown, -- 752
		navLeft = self.qNavLeft, -- 753
		navRight = self.qNavRight, -- 754
		navConfirm = self.qNavConfirm, -- 755
		navBack = self.qNavBack, -- 756
		hasAim = self.hasAim, -- 757
		aimX = self.aimX, -- 758
		aimY = self.aimY, -- 759
		uiHeld = self.uiHeld, -- 760
		uiPressed = self.uiPressedQueue, -- 761
		uiReleased = self.uiReleasedQueue, -- 762
		uiInside = self.uiHeld or self.uiPressedQueue or self.uiReleasedQueue, -- 763
		uiX = self.uiX, -- 764
		uiY = self.uiY, -- 765
		uiDx = uiDx, -- 766
		uiDy = uiDy, -- 767
		zoneTap = self.qZoneTap -- 768
	} -- 768
	self.qHadRealTouch = false -- 771
	self.qHadGameplayTouch = false -- 772
	self.qHadUiTouch = false -- 773
	self.qAnyTapBegan = false -- 774
	self.qTouchActionSeq = 0 -- 775
	self.qMouseConsumed = false -- 776
	self.qJumpPressed = false -- 777
	self.qInteractPressed = false -- 778
	self.qFirePressed = false -- 779
	self.qFlarePressed = false -- 780
	self.qPausePressed = false -- 781
	self.qEmergencyPausePressed = false -- 782
	self.qRetryPressed = false -- 783
	self.qArtifactPressed = false -- 784
	self.qMutePressed = false -- 785
	self.qFullscreenPressed = false -- 786
	self.qBottleCanceled = false -- 787
	self.qNavUp = false -- 788
	self.qNavDown = false -- 789
	self.qNavLeft = false -- 790
	self.qNavRight = false -- 791
	self.qNavConfirm = false -- 792
	self.qNavBack = false -- 793
	self.qZoneTap = "" -- 794
	self.uiPressedQueue = false -- 795
	self.uiReleasedQueue = false -- 796
	return snap -- 797
end -- 712
function TouchRouter.prototype.mapReloadPadToStage(self, ovX, ovY) -- 800
	local pad = self.ctx.portraitReloadPad -- 801
	local vp = self.ctx.viewport -- 802
	if pad == nil then -- 802
		return {x = vp.stageW * 0.5, y = vp.stageH * 0.5} -- 804
	end -- 804
	local nx = (ovX - pad.cx) / math.max(1, pad.step) -- 806
	local ny = (ovY - pad.cy) / math.max(1, pad.step) -- 807
	local uiX = pad.wheelCx + nx * pad.wheelStep -- 808
	local uiY = pad.wheelCy - 6 + ny * pad.wheelStep -- 809
	return {x = uiX * vp.uiScale, y = uiY * vp.uiScale} -- 810
end -- 800
function TouchRouter.prototype.toOverlay(self, viewX, viewY) -- 813
	local sc = math.max(0.25, self.ctx.overlayScale) -- 814
	return {x = viewX / sc, y = viewY / sc} -- 815
end -- 813
function TouchRouter.prototype.hitTestRectZones(self, ovX, ovY) -- 818
	local pt = Vec2(ovX, ovY) -- 819
	local i = 0 -- 820
	do -- 820
		i = 0 -- 821
		while i < #self.ctx.rectZones do -- 821
			local z = self.ctx.rectZones[i + 1] -- 822
			if z.rect:containsPoint(pt) then -- 822
				return z -- 824
			end -- 824
			i = i + 1 -- 821
		end -- 821
	end -- 821
	return nil -- 827
end -- 818
function TouchRouter.prototype.hitsPauseButton(self, viewX, viewY) -- 831
	local ov = self:toOverlay(viewX, viewY) -- 832
	local pt = Vec2(ov.x, ov.y) -- 833
	local i = 0 -- 834
	do -- 834
		i = 0 -- 835
		while i < #self.ctx.buttons do -- 835
			do -- 835
				local b = self.ctx.buttons[i + 1] -- 836
				if b.id ~= "pause" then -- 836
					goto __continue87 -- 837
				end -- 837
				if b.rect ~= nil then -- 837
					if b.rect:containsPoint(pt) then -- 837
						return true -- 840
					end -- 840
				elseif hypot(ov.x - b.x, ov.y - b.y) <= b.r * 1.12 then -- 840
					return true -- 843
				end -- 843
			end -- 843
			::__continue87:: -- 843
			i = i + 1 -- 835
		end -- 835
	end -- 835
	return false -- 846
end -- 831
function TouchRouter.prototype.hitTestButtons(self, ovX, ovY) -- 849
	local pt = Vec2(ovX, ovY) -- 850
	local best -- 851
	local bestDist = 1000000000 -- 852
	local i = 0 -- 853
	do -- 853
		i = 0 -- 854
		while i < #self.ctx.buttons do -- 854
			do -- 854
				local b = self.ctx.buttons[i + 1] -- 855
				if b.rect ~= nil then -- 855
					if b.rect:containsPoint(pt) then -- 855
						return b -- 858
					end -- 858
					goto __continue94 -- 860
				end -- 860
				local hitR = b.r * 1.12 -- 862
				local d = hypot(ovX - b.x, ovY - b.y) -- 863
				if d <= hitR and d < bestDist then -- 863
					bestDist = d -- 865
					best = b -- 866
				end -- 866
			end -- 866
			::__continue94:: -- 866
			i = i + 1 -- 854
		end -- 854
	end -- 854
	return best -- 869
end -- 849
function TouchRouter.prototype.handleTouchBegan(self, id, viewX, viewY, fromMouse) -- 872
	if fromMouse then -- 872
		if not self.enableMouseCompat or not self.ctx.allowMouseOnOverlay or not self.ctx.overlayActive then -- 872
			return -- 875
		end -- 875
		local vp = self.ctx.viewport -- 877
		local ov = self:toOverlay(viewX, viewY) -- 878
		local hitBtn = self:hitTestButtons(ov.x, ov.y) -- 879
		if hitBtn ~= nil then -- 879
			self.qMouseConsumed = true -- 881
			self.fingers[id] = { -- 882
				id = id, -- 883
				fromMouse = true, -- 884
				kind = "btn", -- 885
				btnId = hitBtn.id, -- 886
				startViewX = viewX, -- 887
				startViewY = viewY, -- 888
				curViewX = viewX, -- 889
				curViewY = viewY, -- 890
				startOvX = ov.x, -- 891
				startOvY = ov.y, -- 892
				curOvX = ov.x, -- 893
				curOvY = ov.y, -- 894
				movedDistOv = 0 -- 895
			} -- 895
			self:onButtonPressed( -- 897
				hitBtn, -- 897
				id, -- 897
				ov.x, -- 897
				ov.y, -- 897
				true -- 897
			) -- 897
			return -- 898
		end -- 898
		if self.enablePortrait and vp.isPortrait and self.ctx.gameplayActive and not self.ctx.modal and not self.ctx.cutsceneBlocking and viewY < self:portraitStickRegionTop(vp) and ov.x <= self.ctx.stickZoneMaxX and self.stickFingerId < 0 then -- 898
			self.qMouseConsumed = true -- 902
			self:startStick( -- 903
				id, -- 903
				viewX, -- 903
				viewY, -- 903
				ov.x, -- 903
				ov.y, -- 903
				true -- 903
			) -- 903
		end -- 903
		return -- 905
	end -- 905
	local vp = self.ctx.viewport -- 908
	local ov = self:toOverlay(viewX, viewY) -- 909
	local portrait = self.enablePortrait and vp.isPortrait -- 910
	if self.enableMouseCompat then -- 910
		self.lastRealTouchClock = self.clockSec -- 913
	end -- 913
	self.qHadRealTouch = true -- 915
	self.qAnyTapBegan = true -- 916
	self.qTouchActionSeq = nextInputEventSeq() -- 917
	if self.ctx.modeLocked == true and not self.ctx.overlayActive and self.ctx.inMenuScreen ~= true then -- 917
		if self.ctx.gameplayActive and not self.ctx.modal and #self.ctx.rectZones > 0 then -- 917
			local zone = self:hitTestRectZones(ov.x, ov.y) -- 922
			if zone ~= nil and zone.id == "emergencyPause" then -- 922
				self.qEmergencyPausePressed = true -- 924
				self:vibrate(0.014) -- 925
			end -- 925
		end -- 925
		return -- 928
	end -- 928
	if self.ctx.overlayActive then -- 928
		local btn = self:hitTestButtons(ov.x, ov.y) -- 932
		if btn ~= nil then -- 932
			if isInstantUiButton(btn.id) then -- 932
				self.qHadUiTouch = true -- 935
			else -- 935
				self.qHadGameplayTouch = true -- 937
			end -- 937
			self.fingers[id] = { -- 939
				id = id, -- 940
				fromMouse = false, -- 941
				kind = "btn", -- 942
				btnId = btn.id, -- 943
				startViewX = viewX, -- 944
				startViewY = viewY, -- 945
				curViewX = viewX, -- 946
				curViewY = viewY, -- 947
				startOvX = ov.x, -- 948
				startOvY = ov.y, -- 949
				curOvX = ov.x, -- 950
				curOvY = ov.y, -- 951
				movedDistOv = 0 -- 952
			} -- 952
			self:onButtonPressed( -- 954
				btn, -- 954
				id, -- 954
				ov.x, -- 954
				ov.y, -- 954
				false -- 954
			) -- 954
			return -- 955
		end -- 955
	end -- 955
	local stage = viewToStage(viewX, viewY, vp) -- 959
	if self.ctx.gameplayActive and #self.ctx.rectZones > 0 then -- 959
		local zone = self:hitTestRectZones(ov.x, ov.y) -- 963
		if zone ~= nil then -- 963
			self.qHadUiTouch = true -- 965
			self.fingers[id] = { -- 966
				id = id, -- 967
				fromMouse = false, -- 968
				kind = "zone", -- 969
				zoneId = zone.id, -- 970
				startViewX = viewX, -- 971
				startViewY = viewY, -- 972
				curViewX = viewX, -- 973
				curViewY = viewY, -- 974
				startOvX = ov.x, -- 975
				startOvY = ov.y, -- 976
				curOvX = ov.x, -- 977
				curOvY = ov.y, -- 978
				movedDistOv = 0 -- 979
			} -- 979
			if zone.id == "pause" then -- 979
				self.qPausePressed = true -- 982
				self:vibrate(0.015) -- 983
			elseif zone.id == "retry" then -- 983
				self.qRetryPressed = true -- 985
				self:vibrate(0.015) -- 986
			elseif zone.id == "worldPrompt" then -- 986
				self:triggerInteractAction(id) -- 988
			else -- 988
				self.qZoneTap = zone.id -- 990
				self:vibrate(0.015) -- 991
			end -- 991
			return -- 993
		end -- 993
	end -- 993
	if self.ctx.modal or not self.ctx.gameplayActive then -- 993
		self.qHadUiTouch = true -- 1000
		local ____portrait_27 -- 1001
		if portrait then -- 1001
			____portrait_27 = self.ctx.portraitReloadPad -- 1001
		else -- 1001
			____portrait_27 = nil -- 1001
		end -- 1001
		local rPad = ____portrait_27 -- 1001
		local inReloadPad = rPad ~= nil and rPad.rect:containsPoint(Vec2(ov.x, ov.y)) -- 1002
		if self.modalFingerId < 0 and (stage.inside or inReloadPad) then -- 1002
			local mapped = inReloadPad and self:mapReloadPadToStage(ov.x, ov.y) or ({x = stage.x, y = stage.y}) -- 1004
			self.modalFingerId = id -- 1005
			self.uiX = mapped.x -- 1006
			self.uiY = mapped.y -- 1007
			self.uiPrevX = mapped.x -- 1008
			self.uiPrevY = mapped.y -- 1009
			self.uiHeld = true -- 1010
			self.uiPressedQueue = true -- 1011
			self.fingers[id] = { -- 1012
				id = id, -- 1013
				fromMouse = false, -- 1014
				kind = "modal", -- 1015
				startViewX = viewX, -- 1016
				startViewY = viewY, -- 1017
				curViewX = viewX, -- 1018
				curViewY = viewY, -- 1019
				startOvX = ov.x, -- 1020
				startOvY = ov.y, -- 1021
				curOvX = ov.x, -- 1022
				curOvY = ov.y, -- 1023
				movedDistOv = 0, -- 1024
				mappedReloadPad = inReloadPad -- 1025
			} -- 1025
		end -- 1025
		return -- 1028
	end -- 1028
	if self.ctx.cutsceneBlocking then -- 1028
		self.qHadUiTouch = true -- 1033
		if self.ctx.inTowerEnd then -- 1033
			self.qInteractPressed = true -- 1035
			self:vibrate(0.015) -- 1036
		end -- 1036
		return -- 1038
	end -- 1038
	if not self.ctx.overlayActive then -- 1038
		if self.ctx.allowAutoGameplayTouch then -- 1038
			self.qHadGameplayTouch = true -- 1044
		end -- 1044
		return -- 1046
	end -- 1046
	self.qHadGameplayTouch = true -- 1048
	local ____portrait_28 -- 1050
	if portrait then -- 1050
		____portrait_28 = viewY < self:portraitStickRegionTop(vp) and ov.x <= self.ctx.stickZoneMaxX -- 1051
	else -- 1051
		____portrait_28 = ov.x <= self.ctx.stickZoneMaxX and ov.y <= self.ctx.stickZoneMaxY -- 1052
	end -- 1052
	local inStickZone = ____portrait_28 -- 1050
	if self.stickFingerId < 0 and inStickZone then -- 1050
		self:startStick( -- 1054
			id, -- 1054
			viewX, -- 1054
			viewY, -- 1054
			ov.x, -- 1054
			ov.y, -- 1054
			false -- 1054
		) -- 1054
		return -- 1055
	end -- 1055
	local ovH = vp.fullH / math.max(0.25, self.ctx.overlayScale) -- 1058
	local allowStageShoot = stage.inside and (portrait or ov.y <= ovH - 84) -- 1059
	if self.ctx.canBottleAim and self.bottleFingerId < 0 and allowStageShoot then -- 1059
		self.bottleFingerId = id -- 1063
		self.bottleFromDeckButton = false -- 1064
		self.bottleOriginOvX = ov.x -- 1065
		self.bottleOriginOvY = ov.y -- 1066
		self.bottleCancelHover = false -- 1067
		self.bottleFingerOvX = ov.x -- 1068
		self.bottleFingerOvY = ov.y -- 1069
		self.aimX = clamp( -- 1070
			stage.x, -- 1070
			16, -- 1070
			math.max(32, vp.stageW - 16) -- 1070
		) -- 1070
		self.aimY = clamp( -- 1071
			stage.y + BOTTLE_AIM_Y_OFFSET_UI * vp.uiScale, -- 1071
			16, -- 1071
			math.max(32, vp.stageH - 20) -- 1071
		) -- 1071
		self.hasAim = true -- 1072
		self:vibrate(0.014) -- 1073
		self.fingers[id] = { -- 1074
			id = id, -- 1075
			fromMouse = false, -- 1076
			kind = "btn", -- 1077
			btnId = "bottle", -- 1078
			startViewX = viewX, -- 1079
			startViewY = viewY, -- 1080
			curViewX = viewX, -- 1081
			curViewY = viewY, -- 1082
			startOvX = ov.x, -- 1083
			startOvY = ov.y, -- 1084
			curOvX = ov.x, -- 1085
			curOvY = ov.y, -- 1086
			movedDistOv = 0 -- 1087
		} -- 1087
		return -- 1089
	end -- 1089
	if self.ctx.canShoot and self.aimCanvasFingerId < 0 and allowStageShoot then -- 1089
		self.aimCanvasFingerId = id -- 1094
		self.aimCanvasCancelHover = false -- 1095
		local assisted = snapPointAim( -- 1096
			stage.x, -- 1097
			stage.y, -- 1098
			self.ctx.enemyTargets, -- 1099
			44 * vp.uiScale, -- 1100
			self.settings.aimAssist -- 1101
		) -- 1101
		self.aimX = assisted.x -- 1103
		self.aimY = assisted.y -- 1104
		self.hasAim = true -- 1105
		self.fingers[id] = { -- 1106
			id = id, -- 1107
			fromMouse = false, -- 1108
			kind = "aim_canvas", -- 1109
			startViewX = viewX, -- 1110
			startViewY = viewY, -- 1111
			curViewX = viewX, -- 1112
			curViewY = viewY, -- 1113
			startOvX = ov.x, -- 1114
			startOvY = ov.y, -- 1115
			curOvX = ov.x, -- 1116
			curOvY = ov.y, -- 1117
			movedDistOv = 0 -- 1118
		} -- 1118
	end -- 1118
end -- 872
function TouchRouter.prototype.portraitStickRegionTop(self, vp) -- 1124
	if vp.portraitUi and vp.controlDeckTop > 0 then -- 1124
		return vp.controlDeckTop -- 1126
	end -- 1126
	return vp.deckH -- 1128
end -- 1124
function TouchRouter.prototype.startStick(self, id, viewX, viewY, ovX, ovY, fromMouse) -- 1131
	local vp = self.ctx.viewport -- 1139
	local r = self.ctx.stickMaxR -- 1140
	local safeL = vp.safe.left / math.max(0.25, self.ctx.overlayScale) -- 1141
	local safeB = vp.safe.bottom / math.max(0.25, self.ctx.overlayScale) -- 1142
	local ox = self.ctx.stickDefaultX -- 1143
	local oy = self.ctx.stickDefaultY -- 1144
	if not self.ctx.stickFixedOrigin then -- 1144
		ox = clamp( -- 1146
			ovX, -- 1146
			safeL + r + 14, -- 1146
			math.max(safeL + r + 14, self.ctx.stickZoneMaxX - 18) -- 1146
		) -- 1146
		oy = clamp( -- 1147
			ovY, -- 1147
			safeB + r + 14, -- 1147
			math.max(safeB + r + 14, self.ctx.stickZoneMaxY - r * 0.6) -- 1147
		) -- 1147
	else -- 1147
		local softSpan = math.min(26, r * 0.45) -- 1150
		ox = clamp( -- 1151
			ovX, -- 1151
			math.max(safeL + r * 0.72, self.ctx.stickDefaultX - softSpan), -- 1151
			math.min(self.ctx.stickZoneMaxX - r * 0.6, self.ctx.stickDefaultX + softSpan) -- 1151
		) -- 1151
		oy = clamp( -- 1152
			ovY, -- 1152
			math.max(safeB + r * 0.72, self.ctx.stickDefaultY - softSpan), -- 1152
			math.min(self.ctx.stickZoneMaxY - r * 0.5, self.ctx.stickDefaultY + softSpan) -- 1152
		) -- 1152
	end -- 1152
	self.stickFingerId = id -- 1154
	self.stickOriginX = ox -- 1155
	self.stickOriginY = oy -- 1156
	self.stickKnobX = ovX -- 1157
	self.stickKnobY = ovY -- 1158
	self.fingers[id] = { -- 1159
		id = id, -- 1160
		fromMouse = fromMouse, -- 1161
		kind = "stick", -- 1162
		startViewX = viewX, -- 1163
		startViewY = viewY, -- 1164
		curViewX = viewX, -- 1165
		curViewY = viewY, -- 1166
		startOvX = ovX, -- 1167
		startOvY = ovY, -- 1168
		curOvX = ovX, -- 1169
		curOvY = ovY, -- 1170
		movedDistOv = 0 -- 1171
	} -- 1171
	self:updateStickFromOverlay(ovX, ovY) -- 1173
end -- 1131
function TouchRouter.prototype.triggerInteractAction(self, id) -- 1176
	if self.ctx.cartNearby then -- 1176
		if self.cartGripLatched or self.ctx.cartGripping then -- 1176
			self.cartGripLatched = false -- 1179
			self.cartGripSeenActive = false -- 1180
			if self.ctx.cartUsesToggle then -- 1180
				self.qInteractPressed = true -- 1182
			end -- 1182
		else -- 1182
			self.cartGripLatched = true -- 1185
			self.cartGripSeenActive = false -- 1186
			self.qInteractPressed = true -- 1187
		end -- 1187
		self:vibrate(0.018) -- 1189
		return -- 1190
	end -- 1190
	self.interactFingerId = id -- 1192
	self.qInteractPressed = true -- 1193
	self:vibrate(0.015) -- 1194
end -- 1176
function TouchRouter.prototype.onButtonPressed(self, btn, id, ovX, ovY, fromMouse) -- 1197
	local vp = self.ctx.viewport -- 1204
	if btn.id == "interact" then -- 1204
		self:triggerInteractAction(id) -- 1206
	elseif btn.id == "jump" then -- 1206
		if self.ctx.childMode and self.ctx.inLowArch then -- 1206
			return -- 1210
		end -- 1210
		if self.ctx.childMode and self.crouchToggled then -- 1210
			self.crouchToggled = false -- 1213
		end -- 1213
		self.jumpFingerId = id -- 1215
		self.qJumpPressed = true -- 1216
		if not fromMouse then -- 1216
			self:vibrate(0.014) -- 1217
		end -- 1217
	elseif btn.id == "cover" then -- 1217
		if self.ctx.childMode then -- 1217
			self.slowToggled = not self.slowToggled -- 1220
		else -- 1220
			self.coverToggled = not self.coverToggled -- 1222
			self.coverNearSeen = self.ctx.coverNear -- 1223
		end -- 1223
		if not fromMouse then -- 1223
			self:vibrate(0.012) -- 1225
		end -- 1225
	elseif btn.id == "crouch" then -- 1225
		self.crouchToggled = not self.crouchToggled -- 1227
		if not fromMouse then -- 1227
			self:vibrate(0.012) -- 1228
		end -- 1228
	elseif btn.id == "artifact" then -- 1228
		self.qArtifactPressed = true -- 1230
		if not fromMouse then -- 1230
			self:vibrate(0.02) -- 1231
		end -- 1231
	elseif btn.id == "flare" then -- 1231
		self.qFlarePressed = true -- 1233
		if not fromMouse then -- 1233
			self:vibrate(0.018) -- 1234
		end -- 1234
	elseif btn.id == "pause" then -- 1234
		self.qPausePressed = true -- 1236
		if not fromMouse then -- 1236
			self:vibrate(0.014) -- 1237
		end -- 1237
	elseif btn.id == "retry" then -- 1237
		self.qRetryPressed = true -- 1239
		if not fromMouse then -- 1239
			self:vibrate(0.016) -- 1240
		end -- 1240
	elseif btn.id == "mute" then -- 1240
		self.qMutePressed = true -- 1242
	elseif btn.id == "fullscreen" then -- 1242
		self.qFullscreenPressed = true -- 1244
	elseif btn.id == "nav_up" then -- 1244
		self.qNavUp = true -- 1246
	elseif btn.id == "nav_down" then -- 1246
		self.qNavDown = true -- 1248
	elseif btn.id == "nav_left" then -- 1248
		self.qNavLeft = true -- 1250
	elseif btn.id == "nav_right" then -- 1250
		self.qNavRight = true -- 1252
	elseif btn.id == "nav_confirm" then -- 1252
		self.qNavConfirm = true -- 1254
	elseif btn.id == "nav_back" then -- 1254
		self.qNavBack = true -- 1256
	elseif btn.id == "fire" then -- 1256
		self.fireFingerId = id -- 1258
		self.fireStickDragging = false -- 1259
		self.fireOriginX = btn.x -- 1260
		self.fireOriginY = btn.y -- 1261
		self.fireKnobX = btn.x -- 1262
		self.fireKnobY = btn.y -- 1263
		local smart = pickSmartFireTarget( -- 1264
			self.ctx.playerScreenX, -- 1265
			self.ctx.playerScreenY, -- 1266
			self.stickMoveX < 0 and -1 or (self.stickMoveX > 0 and 1 or self.ctx.playerFacing), -- 1267
			vp.stageW, -- 1268
			vp.stageH, -- 1269
			vp.uiScale, -- 1270
			self.ctx.enemyTargets, -- 1271
			self.settings.aimAssist, -- 1272
			self.hasAim and ({x = self.aimX, y = self.aimY}) or nil -- 1273
		) -- 1273
		self.aimX = smart.x -- 1275
		self.aimY = smart.y -- 1276
		self.hasAim = true -- 1277
		if not fromMouse then -- 1277
			self:vibrate(0.012) -- 1278
		end -- 1278
	elseif btn.id == "bottle" then -- 1278
		self.bottleFingerId = id -- 1280
		self.bottleFromDeckButton = self.enablePortrait and vp.isPortrait -- 1281
		self.bottleOriginOvX = btn.x -- 1282
		self.bottleOriginOvY = btn.y -- 1283
		self.bottleCancelHover = false -- 1284
		self.bottleFingerOvX = ovX -- 1285
		self.bottleFingerOvY = ovY -- 1286
		local dir = self.ctx.playerFacing < 0 and -1 or 1 -- 1287
		self.aimX = clamp( -- 1288
			self.ctx.playerScreenX + dir * 180 * vp.uiScale, -- 1288
			24, -- 1288
			math.max(48, vp.stageW - 24) -- 1288
		) -- 1288
		self.aimY = clamp( -- 1289
			self.ctx.playerScreenY - 18 * vp.uiScale, -- 1289
			20, -- 1289
			math.max(40, vp.stageH - 48) -- 1289
		) -- 1289
		self.hasAim = true -- 1290
		if not fromMouse then -- 1290
			self:vibrate(0.015) -- 1291
		end -- 1291
	end -- 1291
end -- 1197
function TouchRouter.prototype.updateStickFromOverlay(self, ovX, ovY) -- 1295
	local maxR = math.max(24, self.ctx.stickMaxR) -- 1296
	local dead = maxR * STICK_DEAD_RATIO -- 1297
	local dx = ovX - self.stickOriginX -- 1298
	local dy = ovY - self.stickOriginY -- 1299
	local dist = hypot(dx, dy) -- 1300
	if not self.ctx.stickFixedOrigin and dist > maxR * 1.12 then -- 1300
		local vp = self.ctx.viewport -- 1304
		local safeL = vp.safe.left / math.max(0.25, self.ctx.overlayScale) -- 1305
		local safeB = vp.safe.bottom / math.max(0.25, self.ctx.overlayScale) -- 1306
		local pull = dist - maxR * 1.12 -- 1307
		local nxDir = dx / dist -- 1308
		local nyDir = dy / dist -- 1309
		self.stickOriginX = clamp( -- 1310
			self.stickOriginX + nxDir * pull, -- 1311
			safeL + maxR * 0.72, -- 1312
			math.max(safeL + maxR * 0.72, self.ctx.stickZoneMaxX - 18) -- 1313
		) -- 1313
		self.stickOriginY = clamp( -- 1315
			self.stickOriginY + nyDir * pull, -- 1316
			safeB + maxR * 0.72, -- 1317
			math.max(safeB + maxR * 0.72, self.ctx.stickZoneMaxY - maxR * 0.5) -- 1318
		) -- 1318
		dx = ovX - self.stickOriginX -- 1320
		dy = ovY - self.stickOriginY -- 1321
		dist = hypot(dx, dy) -- 1322
	end -- 1322
	if dist <= 0.001 then -- 1322
		self.stickKnobX = self.stickOriginX -- 1326
		self.stickKnobY = self.stickOriginY -- 1327
		self.stickMoveX = 0 -- 1328
		self.stickMoveY = 0 -- 1329
		self.stickSlow = false -- 1330
		return -- 1331
	end -- 1331
	local clamped = math.min(dist, maxR) -- 1333
	self.stickKnobX = self.stickOriginX + dx / dist * clamped -- 1334
	self.stickKnobY = self.stickOriginY + dy / dist * clamped -- 1335
	if dist < dead then -- 1335
		self.stickMoveX = 0 -- 1338
		self.stickMoveY = 0 -- 1339
		self.stickSlow = false -- 1340
		return -- 1341
	end -- 1341
	local nx = dx / dist * (clamped / maxR) -- 1343
	local ny = dy / dist * (clamped / maxR) -- 1344
	local absNx = math.abs(nx) -- 1345
	local absNy = math.abs(ny) -- 1346
	self.stickMoveX = absNx >= 0.22 and (nx > 0 and 1 or -1) or 0 -- 1348
	if self.ctx.allowDepth then -- 1348
		if absNx < 0.22 then -- 1348
			self.stickMoveY = absNy >= 0.3 and (ny > 0 and -1 or 1) or 0 -- 1352
		else -- 1352
			local ratio = absNy / absNx -- 1354
			if self.stickMoveY ~= 0 then -- 1354
				self.stickMoveY = absNy >= 0.34 and ratio >= 0.48 and (ny > 0 and -1 or 1) or 0 -- 1356
			else -- 1356
				self.stickMoveY = absNy >= 0.44 and ratio >= 0.62 and (ny > 0 and -1 or 1) or 0 -- 1358
			end -- 1358
		end -- 1358
	else -- 1358
		self.stickMoveY = 0 -- 1362
	end -- 1362
	local movingAny = self.stickMoveX ~= 0 or self.stickMoveY ~= 0 -- 1365
	self.stickSlow = self.ctx.childMode and movingAny and clamped < maxR * 0.64 -- 1366
end -- 1295
function TouchRouter.prototype.handleTouchMoved(self, id, viewX, viewY, fromMouse) -- 1369
	local f = self.fingers[id] -- 1370
	if f == nil then -- 1370
		return -- 1372
	end -- 1372
	if self.enableMouseCompat then -- 1372
		if not fromMouse then -- 1372
			self.lastRealTouchClock = self.clockSec -- 1376
		else -- 1376
			self.qMouseConsumed = true -- 1378
		end -- 1378
	end -- 1378
	local vp = self.ctx.viewport -- 1381
	local portrait = self.enablePortrait and vp.isPortrait -- 1382
	local ov = self:toOverlay(viewX, viewY) -- 1383
	f.movedDistOv = f.movedDistOv + hypot(ov.x - f.curOvX, ov.y - f.curOvY) -- 1384
	f.curViewX = viewX -- 1385
	f.curViewY = viewY -- 1386
	f.curOvX = ov.x -- 1387
	f.curOvY = ov.y -- 1388
	if f.kind == "modal" and self.modalFingerId == id then -- 1388
		if f.mappedReloadPad == true then -- 1388
			local mapped = self:mapReloadPadToStage(ov.x, ov.y) -- 1392
			self.uiX = mapped.x -- 1393
			self.uiY = mapped.y -- 1394
		else -- 1394
			local stage = viewToStage(viewX, viewY, vp) -- 1396
			self.uiX = stage.x -- 1397
			self.uiY = stage.y -- 1398
		end -- 1398
		return -- 1400
	end -- 1400
	if f.kind == "stick" and self.stickFingerId == id then -- 1400
		self:updateStickFromOverlay(ov.x, ov.y) -- 1404
		return -- 1405
	end -- 1405
	if f.kind == "aim_canvas" and self.aimCanvasFingerId == id then -- 1405
		local stage = viewToStage(viewX, viewY, vp) -- 1409
		local cancel = self.ctx.fireCancelCenter or self.ctx.bottleCancelCenter -- 1410
		local inCancelRing = f.movedDistOv >= 10 and hypot(ov.x - cancel.x, ov.y - cancel.y) <= cancel.r -- 1411
		self.aimCanvasCancelHover = inCancelRing or portrait and not stage.inside -- 1412
		if not self.aimCanvasCancelHover then -- 1412
			local assisted = snapPointAim( -- 1414
				clamp( -- 1415
					stage.x, -- 1415
					8, -- 1415
					math.max(16, vp.stageW - 8) -- 1415
				), -- 1415
				clamp( -- 1416
					stage.y, -- 1416
					8, -- 1416
					math.max(16, vp.stageH - 8) -- 1416
				), -- 1416
				self.ctx.enemyTargets, -- 1417
				38 * vp.uiScale, -- 1418
				self.settings.aimAssist -- 1419
			) -- 1419
			self.aimX = assisted.x -- 1421
			self.aimY = assisted.y -- 1422
			self.hasAim = true -- 1423
		end -- 1423
		return -- 1425
	end -- 1425
	if f.kind == "btn" and f.btnId == "fire" and self.fireFingerId == id then -- 1425
		local maxR = FIRE_STICK_MAX_R_OV * self.settings.touchScale -- 1429
		local dx = ov.x - self.fireOriginX -- 1430
		local dy = ov.y - self.fireOriginY -- 1431
		local dist = hypot(dx, dy) -- 1432
		local clamped = math.min(dist, maxR) -- 1433
		self.fireKnobX = dist > 0.001 and self.fireOriginX + dx / dist * clamped or self.fireOriginX -- 1434
		self.fireKnobY = dist > 0.001 and self.fireOriginY + dy / dist * clamped or self.fireOriginY -- 1435
		if dist >= FIRE_STICK_DRAG_THRESHOLD_OV * self.settings.touchScale then -- 1435
			self.fireStickDragging = true -- 1437
			f.firedOnDrag = true -- 1438
			local cancel = self.ctx.fireCancelCenter or self.ctx.bottleCancelCenter -- 1439
			self.fireCancelHover = hypot(ov.x - cancel.x, ov.y - cancel.y) <= cancel.r -- 1440
			if not self.fireCancelHover then -- 1440
				local pt = snapConeAim( -- 1442
					self.ctx.playerScreenX, -- 1443
					self.ctx.playerScreenY, -- 1444
					dx / dist, -- 1445
					dy / dist, -- 1446
					260 * vp.uiScale, -- 1447
					vp.stageW, -- 1448
					vp.stageH, -- 1449
					self.ctx.enemyTargets, -- 1450
					self.settings.aimAssist -- 1451
				) -- 1451
				self.aimX = pt.x -- 1453
				self.aimY = pt.y -- 1454
				self.hasAim = true -- 1455
			end -- 1455
		else -- 1455
			self.fireCancelHover = false -- 1458
		end -- 1458
		return -- 1460
	end -- 1460
	if f.kind == "btn" and f.btnId == "bottle" and self.bottleFingerId == id then -- 1460
		self.bottleFingerOvX = ov.x -- 1464
		self.bottleFingerOvY = ov.y -- 1465
		local cancel = self.ctx.bottleCancelCenter -- 1466
		local dCancel = hypot(ov.x - cancel.x, ov.y - cancel.y) -- 1467
		self.bottleCancelHover = dCancel <= cancel.r -- 1468
		if not self.bottleCancelHover then -- 1468
			local stage = viewToStage(viewX, viewY, vp) -- 1470
			if portrait and self.bottleFromDeckButton then -- 1470
				local dx = ov.x - self.bottleOriginOvX -- 1474
				local dy = ov.y - self.bottleOriginOvY -- 1475
				local dir = self.ctx.playerFacing < 0 and -1 or 1 -- 1476
				local baseForward = dir * math.min(180 * vp.uiScale, vp.stageW * 0.28) -- 1477
				self.aimX = clamp( -- 1478
					self.ctx.playerScreenX + baseForward + dx * 2.2, -- 1478
					16, -- 1478
					math.max(32, vp.stageW - 16) -- 1478
				) -- 1478
				self.aimY = clamp( -- 1479
					self.ctx.playerScreenY + dy * 1.4, -- 1479
					16, -- 1479
					math.max(32, vp.stageH - 16) -- 1479
				) -- 1479
			else -- 1479
				self.aimX = clamp( -- 1481
					stage.x, -- 1481
					16, -- 1481
					math.max(32, vp.stageW - 16) -- 1481
				) -- 1481
				self.aimY = clamp( -- 1482
					stage.y + BOTTLE_AIM_Y_OFFSET_UI * vp.uiScale, -- 1482
					16, -- 1482
					math.max(32, vp.stageH - 20) -- 1482
				) -- 1482
			end -- 1482
			self.hasAim = true -- 1484
		end -- 1484
	end -- 1484
end -- 1369
function TouchRouter.prototype.handleTouchEnded(self, id, viewX, viewY, fromMouse) -- 1489
	local f = self.fingers[id] -- 1490
	if f == nil then -- 1490
		return -- 1492
	end -- 1492
	if self.enableMouseCompat then -- 1492
		if not fromMouse then -- 1492
			self.lastRealTouchClock = self.clockSec -- 1496
		else -- 1496
			self.qMouseConsumed = true -- 1498
		end -- 1498
	end -- 1498
	local vp = self.ctx.viewport -- 1501
	local portrait = self.enablePortrait and vp.isPortrait -- 1502
	local ov = self:toOverlay(viewX, viewY) -- 1503
	if f.kind == "modal" and self.modalFingerId == id then -- 1503
		if f.mappedReloadPad == true then -- 1503
			local mapped = self:mapReloadPadToStage(ov.x, ov.y) -- 1506
			self.uiX = mapped.x -- 1507
			self.uiY = mapped.y -- 1508
		else -- 1508
			local stage = viewToStage(viewX, viewY, vp) -- 1510
			self.uiX = stage.x -- 1511
			self.uiY = stage.y -- 1512
		end -- 1512
		self.uiHeld = false -- 1514
		self.uiReleasedQueue = true -- 1515
		self.modalFingerId = -1 -- 1516
		__TS__Delete(self.fingers, id) -- 1517
		return -- 1518
	end -- 1518
	if f.kind == "aim_canvas" and self.aimCanvasFingerId == id then -- 1518
		if self.ctx.canShoot and not self.aimCanvasCancelHover then -- 1518
			self.qFirePressed = true -- 1523
			if not fromMouse then -- 1523
				self:vibrate(0.016) -- 1524
			end -- 1524
		elseif self.aimCanvasCancelHover and not fromMouse then -- 1524
			self:vibrate(0.01) -- 1526
		end -- 1526
	elseif f.kind == "btn" and f.btnId == "fire" and self.fireFingerId == id then -- 1526
		if self.ctx.canShoot and not self.fireCancelHover then -- 1526
			self.qFirePressed = true -- 1530
			if not fromMouse then -- 1530
				self:vibrate(0.016) -- 1531
			end -- 1531
		elseif self.fireCancelHover and not fromMouse then -- 1531
			self:vibrate(0.01) -- 1533
		end -- 1533
	elseif f.kind == "btn" and f.btnId == "bottle" and self.bottleFingerId == id then -- 1533
		local cancel = self.ctx.bottleCancelCenter -- 1536
		local dCancel = hypot(ov.x - cancel.x, ov.y - cancel.y) -- 1537
		if dCancel <= cancel.r then -- 1537
			self.qBottleCanceled = true -- 1539
			if not fromMouse then -- 1539
				self:vibrate(0.012) -- 1540
			end -- 1540
		end -- 1540
	end -- 1540
	self:releaseFingerById(id) -- 1544
end -- 1489
return ____exports -- 1489