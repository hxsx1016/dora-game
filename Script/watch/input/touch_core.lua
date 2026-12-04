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
local STICK_DEAD_RATIO = 0.18 -- 220
local FIRE_STICK_DRAG_THRESHOLD_OV = 16 -- 221
local FIRE_STICK_MAX_R_OV = 54 -- 222
local BOTTLE_AIM_Y_OFFSET_UI = 52 -- 223
local SYNTHETIC_MOUSE_COOLDOWN_SEC = 0.25 -- 224
local function clamp(v, lo, hi) -- 226
	return v < lo and lo or (v > hi and hi or v) -- 227
end -- 226
local function hypot(dx, dy) -- 230
	return math.sqrt(dx * dx + dy * dy) -- 231
end -- 230
local function isInstantUiButton(id) -- 234
	return id == "pause" or id == "retry" or id == "mute" or id == "fullscreen" or id == "nav_up" or id == "nav_down" or id == "nav_left" or id == "nav_right" or id == "nav_confirm" or id == "nav_back" -- 235
end -- 234
____exports.TouchRouter = __TS__Class() -- 247
local TouchRouter = ____exports.TouchRouter -- 247
TouchRouter.name = "TouchRouter" -- 247
function TouchRouter.prototype.____constructor(self, sharedSettings, opts) -- 362
	self.fingers = {} -- 252
	self.ctx = { -- 254
		viewport = computeLandscapeSafeViewport(1280, 720), -- 255
		overlayScale = 1, -- 256
		overlayActive = false, -- 257
		allowAutoGameplayTouch = true, -- 258
		allowMouseOnOverlay = false, -- 259
		modal = true, -- 260
		gameplayActive = false, -- 261
		cutsceneBlocking = false, -- 262
		childMode = false, -- 263
		allowDepth = false, -- 264
		canShoot = false, -- 265
		canBottleAim = false, -- 266
		cartNearby = false, -- 267
		cartGripping = false, -- 268
		cartUsesToggle = false, -- 269
		coverNear = false, -- 270
		playerRolling = false, -- 271
		inLowArch = false, -- 272
		inTowerEnd = false, -- 273
		playerFacing = 1, -- 274
		playerScreenX = 640, -- 275
		playerScreenY = 240, -- 276
		enemyTargets = {}, -- 277
		stickZoneMaxX = 560, -- 278
		stickZoneMaxY = 600, -- 279
		stickDefaultX = 148, -- 280
		stickDefaultY = 144, -- 281
		stickMaxR = 64, -- 282
		stickFixedOrigin = false, -- 283
		buttons = {}, -- 284
		rectZones = {}, -- 285
		bottleCancelCenter = {x = 1120, y = 120, r = 44} -- 286
	} -- 286
	self.stickFingerId = -1 -- 289
	self.stickOriginX = 148 -- 290
	self.stickOriginY = 144 -- 291
	self.stickKnobX = 148 -- 292
	self.stickKnobY = 144 -- 293
	self.stickMoveX = 0 -- 294
	self.stickMoveY = 0 -- 295
	self.stickSlow = false -- 296
	self.coverToggled = false -- 298
	self.crouchToggled = false -- 299
	self.slowToggled = false -- 300
	self.cartGripLatched = false -- 301
	self.cartGripSeenActive = false -- 302
	self.coverNearSeen = false -- 303
	self.interactFingerId = -1 -- 305
	self.jumpFingerId = -1 -- 306
	self.fireFingerId = -1 -- 307
	self.fireStickDragging = false -- 308
	self.fireCancelHover = false -- 309
	self.fireOriginX = 1110 -- 310
	self.fireOriginY = 154 -- 311
	self.fireKnobX = 1110 -- 312
	self.fireKnobY = 154 -- 313
	self.bottleFingerId = -1 -- 314
	self.bottleOriginOvX = 0 -- 315
	self.bottleOriginOvY = 0 -- 316
	self.bottleCancelHover = false -- 317
	self.bottleFingerOvX = 0 -- 318
	self.bottleFingerOvY = 0 -- 319
	self.aimCanvasFingerId = -1 -- 320
	self.aimCanvasCancelHover = false -- 321
	self.modalFingerId = -1 -- 323
	self.uiX = 0 -- 324
	self.uiY = 0 -- 325
	self.uiPrevX = 0 -- 326
	self.uiPrevY = 0 -- 327
	self.uiHeld = false -- 328
	self.uiPressedQueue = false -- 329
	self.uiReleasedQueue = false -- 330
	self.hasAim = false -- 332
	self.aimX = 640 -- 333
	self.aimY = 300 -- 334
	self.qHadRealTouch = false -- 336
	self.qHadGameplayTouch = false -- 337
	self.qHadUiTouch = false -- 338
	self.qAnyTapBegan = false -- 339
	self.qMouseConsumed = false -- 340
	self.qJumpPressed = false -- 341
	self.qInteractPressed = false -- 342
	self.qFirePressed = false -- 343
	self.qFlarePressed = false -- 344
	self.qPausePressed = false -- 345
	self.qRetryPressed = false -- 346
	self.qArtifactPressed = false -- 347
	self.qMutePressed = false -- 348
	self.qFullscreenPressed = false -- 349
	self.qBottleCanceled = false -- 350
	self.qNavUp = false -- 351
	self.qNavDown = false -- 352
	self.qNavLeft = false -- 353
	self.qNavRight = false -- 354
	self.qNavConfirm = false -- 355
	self.qNavBack = false -- 356
	self.qZoneTap = "" -- 357
	self.clockSec = 10 -- 359
	self.lastRealTouchClock = -10 -- 360
	self.settings = sharedSettings ~= nil and sharedSettings or defaultControlSettings() -- 363
	self.enableMouseCompat = (opts and opts.enableMouseCompat) == true -- 364
	self.enablePortrait = (opts and opts.enablePortrait) ~= false -- 365
end -- 362
function TouchRouter.prototype.attach(self, parent) -- 368
	if self.listenerNode ~= nil then -- 369
		return -- 370
	end -- 370
	local n = Node() -- 372
	n.size = Size(0, 0) -- 373
	n.position = Vec2(0, 0) -- 374
	n.order = 120 -- 375
	n.swallowTouches = false -- 376
	n.touchEnabled = true -- 377
	n:onTapBegan(function(touch) -- 378
		local loc = touch.viewLocation -- 379
		self:handleTouchBegan(touch.id, loc.x, loc.y, touch.fromMouse) -- 380
	end) -- 378
	n:onTapMoved(function(touch) -- 382
		local loc = touch.viewLocation -- 383
		self:handleTouchMoved(touch.id, loc.x, loc.y, touch.fromMouse) -- 384
	end) -- 382
	n:onTapEnded(function(touch) -- 386
		local loc = touch.viewLocation -- 387
		self:handleTouchEnded(touch.id, loc.x, loc.y, touch.fromMouse) -- 388
	end) -- 386
	n:addTo(parent) -- 390
	self.listenerNode = n -- 391
end -- 368
function TouchRouter.prototype.injectTouch(self, phase, id, viewX, viewY, fromMouse) -- 394
	if fromMouse == nil then -- 399
		fromMouse = false -- 399
	end -- 399
	if phase == "began" then -- 401
		self:handleTouchBegan(id, viewX, viewY, fromMouse) -- 402
	elseif phase == "moved" then -- 403
		self:handleTouchMoved(id, viewX, viewY, fromMouse) -- 404
	else -- 404
		self:handleTouchEnded(id, viewX, viewY, fromMouse) -- 406
	end -- 406
end -- 394
function TouchRouter.prototype.cycleOpacity(self) -- 410
	self.settings.touchOpacity = nextStepValue(self.settings.touchOpacity, TOUCH_OPACITY_STEPS, 1) -- 411
	saveControlSettings(self.settings) -- 412
	return self.settings.touchOpacity -- 413
end -- 410
function TouchRouter.prototype.cycleScale(self) -- 416
	self.settings.touchScale = nextStepValue(self.settings.touchScale, TOUCH_SCALE_STEPS, 1) -- 417
	saveControlSettings(self.settings) -- 418
	return self.settings.touchScale -- 419
end -- 416
function TouchRouter.prototype.toggleAimAssist(self) -- 422
	self.settings.aimAssist = not self.settings.aimAssist -- 423
	saveControlSettings(self.settings) -- 424
	return self.settings.aimAssist -- 425
end -- 422
function TouchRouter.prototype.toggleHaptics(self) -- 428
	self.settings.haptics = not self.settings.haptics -- 429
	saveControlSettings(self.settings) -- 430
	if self.settings.haptics then -- 431
		self:vibrate(0.018) -- 432
	end -- 432
	return self.settings.haptics -- 434
end -- 428
function TouchRouter.prototype.vibrate(self, seconds) -- 437
	triggerMobileHaptics(seconds, self.settings.haptics) -- 438
end -- 437
function TouchRouter.prototype.isSuppressingSyntheticMouse(self) -- 441
	if not self.enableMouseCompat then -- 442
		return false -- 443
	end -- 443
	if self:hasActiveRealFinger() then -- 445
		return true -- 446
	end -- 446
	return self.clockSec - self.lastRealTouchClock < SYNTHETIC_MOUSE_COOLDOWN_SEC -- 448
end -- 441
function TouchRouter.prototype.hasActiveRealFinger(self) -- 451
	for k in pairs(self.fingers) do -- 452
		local f = self.fingers[k] -- 453
		if f ~= nil and not f.fromMouse then -- 454
			return true -- 455
		end -- 455
	end -- 455
	return false -- 458
end -- 451
function TouchRouter.prototype.hasActiveMouseOverlayFinger(self) -- 461
	if not self.enableMouseCompat then -- 462
		return false -- 463
	end -- 463
	for k in pairs(self.fingers) do -- 465
		local f = self.fingers[k] -- 466
		if f ~= nil and f.fromMouse then -- 467
			return true -- 468
		end -- 468
	end -- 468
	return false -- 471
end -- 461
function TouchRouter.prototype.setFrameContext(self, next, dt) -- 474
	if self.enableMouseCompat then -- 475
		self.clockSec = self.clockSec + math.min( -- 476
			0.05, -- 476
			math.max(0, dt) -- 476
		) -- 476
	end -- 476
	local wasModal = self.ctx.modal -- 478
	local wasCutscene = self.ctx.cutsceneBlocking -- 479
	self.ctx = next -- 480
	if not wasModal and next.modal or not wasCutscene and next.cutsceneBlocking then -- 482
		self:releaseGameplayFingers() -- 483
	end -- 483
	if next.playerRolling then -- 486
		self.coverToggled = false -- 487
	end -- 487
	if self.coverToggled then -- 489
		if next.coverNear then -- 490
			self.coverNearSeen = true -- 491
		elseif self.coverNearSeen then -- 492
			self.coverToggled = false -- 493
			self.coverNearSeen = false -- 494
		end -- 494
	else -- 494
		self.coverNearSeen = false -- 497
	end -- 497
	if self.cartGripLatched then -- 500
		if next.cartGripping then -- 501
			self.cartGripSeenActive = true -- 502
		elseif not next.cartNearby or self.cartGripSeenActive then -- 503
			self.cartGripLatched = false -- 504
			self.cartGripSeenActive = false -- 505
		end -- 505
	else -- 505
		self.cartGripSeenActive = false -- 508
	end -- 508
	if not next.canBottleAim and self.bottleFingerId >= 0 then -- 511
		self:releaseFingerById(self.bottleFingerId) -- 512
	end -- 512
	if next.childMode then -- 515
		self.coverToggled = false -- 516
	else -- 516
		self.crouchToggled = false -- 518
		self.slowToggled = false -- 519
	end -- 519
end -- 474
function TouchRouter.prototype.releaseAll(self, keepToggles) -- 523
	if keepToggles == nil then -- 523
		keepToggles = false -- 523
	end -- 523
	self.fingers = {} -- 524
	self.stickFingerId = -1 -- 525
	self.stickMoveX = 0 -- 526
	self.stickMoveY = 0 -- 527
	self.stickSlow = false -- 528
	self.interactFingerId = -1 -- 529
	self.jumpFingerId = -1 -- 530
	self.fireFingerId = -1 -- 531
	self.fireStickDragging = false -- 532
	self.bottleFingerId = -1 -- 533
	self.bottleCancelHover = false -- 534
	self.aimCanvasFingerId = -1 -- 535
	self.modalFingerId = -1 -- 536
	self.uiHeld = false -- 537
	self.uiPressedQueue = false -- 538
	self.uiReleasedQueue = false -- 539
	if not keepToggles then -- 540
		self.coverToggled = false -- 541
		self.crouchToggled = false -- 542
		self.slowToggled = false -- 543
		self.cartGripLatched = false -- 544
		self.cartGripSeenActive = false -- 545
		self.coverNearSeen = false -- 546
		self.hasAim = false -- 547
	end -- 547
end -- 523
function TouchRouter.prototype.clearRoomStates(self) -- 551
	self:releaseAll(false) -- 552
	self.qJumpPressed = false -- 553
	self.qInteractPressed = false -- 554
	self.qFirePressed = false -- 555
	self.qFlarePressed = false -- 556
	self.qPausePressed = false -- 557
	self.qRetryPressed = false -- 558
	self.qArtifactPressed = false -- 559
	self.qMutePressed = false -- 560
	self.qFullscreenPressed = false -- 561
	self.qBottleCanceled = false -- 562
	self.qNavUp = false -- 563
	self.qNavDown = false -- 564
	self.qNavLeft = false -- 565
	self.qNavRight = false -- 566
	self.qNavConfirm = false -- 567
	self.qNavBack = false -- 568
	self.qZoneTap = "" -- 569
end -- 551
function TouchRouter.prototype.releaseGameplayFingers(self) -- 572
	local ids = {} -- 573
	for k in pairs(self.fingers) do -- 574
		local f = self.fingers[k] -- 575
		if f ~= nil and f.kind ~= "modal" then -- 576
			ids[#ids + 1] = f.id -- 577
		end -- 577
	end -- 577
	local i = 0 -- 580
	do -- 580
		i = 0 -- 581
		while i < #ids do -- 581
			self:releaseFingerById(ids[i + 1]) -- 582
			i = i + 1 -- 581
		end -- 581
	end -- 581
end -- 572
function TouchRouter.prototype.releaseFingerById(self, id) -- 586
	local f = self.fingers[id] -- 587
	if f == nil then -- 588
		return -- 588
	end -- 588
	__TS__Delete(self.fingers, id) -- 589
	if self.stickFingerId == id then -- 590
		self.stickFingerId = -1 -- 591
		self.stickMoveX = 0 -- 592
		self.stickMoveY = 0 -- 593
		self.stickSlow = false -- 594
	end -- 594
	if self.interactFingerId == id then -- 596
		self.interactFingerId = -1 -- 596
	end -- 596
	if self.jumpFingerId == id then -- 597
		self.jumpFingerId = -1 -- 597
	end -- 597
	if self.fireFingerId == id then -- 598
		self.fireFingerId = -1 -- 599
		self.fireStickDragging = false -- 600
		self.fireCancelHover = false -- 601
	end -- 601
	if self.bottleFingerId == id then -- 603
		self.bottleFingerId = -1 -- 604
		self.bottleCancelHover = false -- 605
	end -- 605
	if self.aimCanvasFingerId == id then -- 607
		self.aimCanvasFingerId = -1 -- 608
		self.aimCanvasCancelHover = false -- 609
	end -- 609
	if self.modalFingerId == id then -- 611
		self.modalFingerId = -1 -- 612
		self.uiHeld = false -- 613
	end -- 613
end -- 586
function TouchRouter.prototype.getStickVisual(self) -- 617
	local r = self.ctx.stickMaxR -- 618
	if self.stickFingerId >= 0 then -- 619
		return { -- 620
			active = true, -- 621
			originX = self.stickOriginX, -- 622
			originY = self.stickOriginY, -- 623
			knobX = self.stickKnobX, -- 624
			knobY = self.stickKnobY, -- 625
			radius = r, -- 626
			slowZone = self.stickSlow, -- 627
			allowDepth = self.ctx.allowDepth -- 628
		} -- 628
	end -- 628
	return { -- 631
		active = false, -- 632
		originX = self.ctx.stickDefaultX, -- 633
		originY = self.ctx.stickDefaultY, -- 634
		knobX = self.ctx.stickDefaultX, -- 635
		knobY = self.ctx.stickDefaultY, -- 636
		radius = r, -- 637
		slowZone = false, -- 638
		allowDepth = self.ctx.allowDepth -- 639
	} -- 639
end -- 617
function TouchRouter.prototype.getFireStickVisual(self) -- 643
	local cancel = self.ctx.fireCancelCenter or self.ctx.bottleCancelCenter -- 644
	local aimF = self.aimCanvasFingerId >= 0 and self.fingers[self.aimCanvasFingerId] or nil -- 645
	local stageAiming = aimF ~= nil and aimF.movedDistOv >= 10 -- 646
	local ____temp_6 = self.fireFingerId >= 0 -- 648
	local ____self_fireStickDragging_7 = self.fireStickDragging -- 649
	local ____stageAiming_8 = stageAiming -- 650
	local ____self_fireOriginX_9 = self.fireOriginX -- 651
	local ____self_fireOriginY_10 = self.fireOriginY -- 652
	local ____self_fireKnobX_11 = self.fireKnobX -- 653
	local ____self_fireKnobY_12 = self.fireKnobY -- 654
	local ____temp_13 = FIRE_STICK_MAX_R_OV * self.settings.touchScale -- 655
	local ____table_fireStickDragging_5 -- 656
	if self.fireStickDragging then -- 656
		____table_fireStickDragging_5 = self.fireCancelHover -- 656
	else -- 656
		local ____stageAiming_4 -- 656
		if stageAiming then -- 656
			____stageAiming_4 = self.aimCanvasCancelHover -- 656
		else -- 656
			____stageAiming_4 = false -- 656
		end -- 656
		____table_fireStickDragging_5 = ____stageAiming_4 -- 656
	end -- 656
	return { -- 647
		active = ____temp_6, -- 648
		dragging = ____self_fireStickDragging_7, -- 649
		stageAiming = ____stageAiming_8, -- 650
		originX = ____self_fireOriginX_9, -- 651
		originY = ____self_fireOriginY_10, -- 652
		knobX = ____self_fireKnobX_11, -- 653
		knobY = ____self_fireKnobY_12, -- 654
		radius = ____temp_13, -- 655
		cancelHover = ____table_fireStickDragging_5, -- 656
		cancelX = cancel.x, -- 657
		cancelY = cancel.y, -- 658
		cancelR = cancel.r -- 659
	} -- 659
end -- 643
function TouchRouter.prototype.getBottleDragVisual(self) -- 663
	return { -- 664
		active = self.bottleFingerId >= 0, -- 665
		cancelHover = self.bottleCancelHover, -- 666
		cancelX = self.ctx.bottleCancelCenter.x, -- 667
		cancelY = self.ctx.bottleCancelCenter.y, -- 668
		cancelR = self.ctx.bottleCancelCenter.r, -- 669
		fingerOvX = self.bottleFingerOvX, -- 670
		fingerOvY = self.bottleFingerOvY -- 671
	} -- 671
end -- 663
function TouchRouter.prototype.isButtonHeld(self, id) -- 675
	if id == "interact" then -- 676
		return self.interactFingerId >= 0 or self.cartGripLatched -- 676
	end -- 676
	if id == "jump" then -- 677
		return self.jumpFingerId >= 0 -- 677
	end -- 677
	if id == "fire" then -- 678
		return self.fireFingerId >= 0 -- 678
	end -- 678
	if id == "bottle" then -- 679
		return self.bottleFingerId >= 0 -- 679
	end -- 679
	if id == "cover" then -- 680
		local ____table_ctx_childMode_14 -- 680
		if self.ctx.childMode then -- 680
			____table_ctx_childMode_14 = self.slowToggled -- 680
		else -- 680
			____table_ctx_childMode_14 = self.coverToggled -- 680
		end -- 680
		return ____table_ctx_childMode_14 -- 680
	end -- 680
	if id == "crouch" then -- 681
		return self.crouchToggled -- 681
	end -- 681
	return false -- 682
end -- 675
function TouchRouter.prototype.consumeSnapshot(self) -- 685
	local uiDx = self.uiX - self.uiPrevX -- 686
	local uiDy = self.uiY - self.uiPrevY -- 687
	self.uiPrevX = self.uiX -- 688
	self.uiPrevY = self.uiY -- 689
	local cartHold = self.cartGripLatched and not self.ctx.cartUsesToggle -- 691
	local suppressSyntheticMouse = self:isSuppressingSyntheticMouse() -- 692
	local mouseConsumed = self.enableMouseCompat and (self.qMouseConsumed or self:hasActiveMouseOverlayFinger()) -- 693
	local ____self_qHadRealTouch_16 = self.qHadRealTouch -- 696
	local ____self_qHadGameplayTouch_17 = self.qHadGameplayTouch -- 697
	local ____self_qHadUiTouch_18 = self.qHadUiTouch -- 698
	local ____self_qAnyTapBegan_19 = self.qAnyTapBegan -- 699
	local ____suppressSyntheticMouse_20 = suppressSyntheticMouse -- 700
	local ____self_stickMoveX_21 = self.stickMoveX -- 702
	local ____self_stickMoveY_22 = self.stickMoveY -- 703
	local ____temp_23 = self.jumpFingerId >= 0 -- 704
	local ____self_qJumpPressed_24 = self.qJumpPressed -- 705
	local ____self_crouchToggled_25 = self.crouchToggled -- 706
	local ____table_ctx_childMode_15 -- 707
	if self.ctx.childMode then -- 707
		____table_ctx_childMode_15 = self.slowToggled or self.stickSlow -- 707
	else -- 707
		____table_ctx_childMode_15 = self.coverToggled -- 707
	end -- 707
	local snap = { -- 695
		hadRealTouch = ____self_qHadRealTouch_16, -- 696
		hadGameplayTouch = ____self_qHadGameplayTouch_17, -- 697
		hadUiTouch = ____self_qHadUiTouch_18, -- 698
		anyTapBegan = ____self_qAnyTapBegan_19, -- 699
		suppressSyntheticMouse = ____suppressSyntheticMouse_20, -- 700
		mouseConsumedByOverlay = mouseConsumed, -- 701
		moveX = ____self_stickMoveX_21, -- 702
		moveY = ____self_stickMoveY_22, -- 703
		jumpHeld = ____temp_23, -- 704
		jumpPressed = ____self_qJumpPressed_24, -- 705
		crouchHeld = ____self_crouchToggled_25, -- 706
		coverHeld = ____table_ctx_childMode_15, -- 707
		interactHeld = self.interactFingerId >= 0 or cartHold, -- 708
		interactPressed = self.qInteractPressed, -- 709
		aimHeld = self.bottleFingerId >= 0, -- 710
		fireHeld = self.qFirePressed, -- 713
		firePressed = self.qFirePressed, -- 714
		flarePressed = self.qFlarePressed, -- 715
		pausePressed = self.qPausePressed, -- 716
		retryPressed = self.qRetryPressed, -- 717
		artifactPressed = self.qArtifactPressed, -- 718
		mutePressed = self.qMutePressed, -- 719
		fullscreenPressed = self.qFullscreenPressed, -- 720
		bottleCanceled = self.qBottleCanceled, -- 721
		navUp = self.qNavUp, -- 722
		navDown = self.qNavDown, -- 723
		navLeft = self.qNavLeft, -- 724
		navRight = self.qNavRight, -- 725
		navConfirm = self.qNavConfirm, -- 726
		navBack = self.qNavBack, -- 727
		hasAim = self.hasAim, -- 728
		aimX = self.aimX, -- 729
		aimY = self.aimY, -- 730
		uiHeld = self.uiHeld, -- 731
		uiPressed = self.uiPressedQueue, -- 732
		uiReleased = self.uiReleasedQueue, -- 733
		uiInside = self.uiHeld or self.uiPressedQueue or self.uiReleasedQueue, -- 734
		uiX = self.uiX, -- 735
		uiY = self.uiY, -- 736
		uiDx = uiDx, -- 737
		uiDy = uiDy, -- 738
		zoneTap = self.qZoneTap -- 739
	} -- 739
	self.qHadRealTouch = false -- 742
	self.qHadGameplayTouch = false -- 743
	self.qHadUiTouch = false -- 744
	self.qAnyTapBegan = false -- 745
	self.qMouseConsumed = false -- 746
	self.qJumpPressed = false -- 747
	self.qInteractPressed = false -- 748
	self.qFirePressed = false -- 749
	self.qFlarePressed = false -- 750
	self.qPausePressed = false -- 751
	self.qRetryPressed = false -- 752
	self.qArtifactPressed = false -- 753
	self.qMutePressed = false -- 754
	self.qFullscreenPressed = false -- 755
	self.qBottleCanceled = false -- 756
	self.qNavUp = false -- 757
	self.qNavDown = false -- 758
	self.qNavLeft = false -- 759
	self.qNavRight = false -- 760
	self.qNavConfirm = false -- 761
	self.qNavBack = false -- 762
	self.qZoneTap = "" -- 763
	self.uiPressedQueue = false -- 764
	self.uiReleasedQueue = false -- 765
	return snap -- 766
end -- 685
function TouchRouter.prototype.toOverlay(self, viewX, viewY) -- 769
	local sc = math.max(0.25, self.ctx.overlayScale) -- 770
	return {x = viewX / sc, y = viewY / sc} -- 771
end -- 769
function TouchRouter.prototype.hitTestRectZones(self, ovX, ovY) -- 774
	local pt = Vec2(ovX, ovY) -- 775
	local i = 0 -- 776
	do -- 776
		i = 0 -- 777
		while i < #self.ctx.rectZones do -- 777
			local z = self.ctx.rectZones[i + 1] -- 778
			if z.rect:containsPoint(pt) then -- 779
				return z -- 780
			end -- 780
			i = i + 1 -- 777
		end -- 777
	end -- 777
	return nil -- 783
end -- 774
function TouchRouter.prototype.hitTestButtons(self, ovX, ovY) -- 786
	local pt = Vec2(ovX, ovY) -- 787
	local best -- 788
	local bestDist = 1000000000 -- 789
	local i = 0 -- 790
	do -- 790
		i = 0 -- 791
		while i < #self.ctx.buttons do -- 791
			do -- 791
				local b = self.ctx.buttons[i + 1] -- 792
				if b.rect ~= nil then -- 793
					if b.rect:containsPoint(pt) then -- 794
						return b -- 795
					end -- 795
					goto __continue85 -- 797
				end -- 797
				local hitR = b.r * 1.12 -- 799
				local d = hypot(ovX - b.x, ovY - b.y) -- 800
				if d <= hitR and d < bestDist then -- 801
					bestDist = d -- 802
					best = b -- 803
				end -- 803
			end -- 803
			::__continue85:: -- 803
			i = i + 1 -- 791
		end -- 791
	end -- 791
	return best -- 806
end -- 786
function TouchRouter.prototype.handleTouchBegan(self, id, viewX, viewY, fromMouse) -- 809
	if fromMouse then -- 810
		if not self.enableMouseCompat or not self.ctx.allowMouseOnOverlay or not self.ctx.overlayActive then -- 811
			return -- 812
		end -- 812
		local vp = self.ctx.viewport -- 814
		local ov = self:toOverlay(viewX, viewY) -- 815
		local hitBtn = self:hitTestButtons(ov.x, ov.y) -- 816
		if hitBtn ~= nil then -- 817
			self.qMouseConsumed = true -- 818
			self.fingers[id] = { -- 819
				id = id, -- 820
				fromMouse = true, -- 821
				kind = "btn", -- 822
				btnId = hitBtn.id, -- 823
				startViewX = viewX, -- 824
				startViewY = viewY, -- 825
				curViewX = viewX, -- 826
				curViewY = viewY, -- 827
				startOvX = ov.x, -- 828
				startOvY = ov.y, -- 829
				curOvX = ov.x, -- 830
				curOvY = ov.y, -- 831
				movedDistOv = 0 -- 832
			} -- 832
			self:onButtonPressed( -- 834
				hitBtn, -- 834
				id, -- 834
				ov.x, -- 834
				ov.y, -- 834
				true -- 834
			) -- 834
			return -- 835
		end -- 835
		if self.enablePortrait and vp.isPortrait and self.ctx.gameplayActive and not self.ctx.modal and not self.ctx.cutsceneBlocking and viewY < vp.deckH and ov.x <= self.ctx.stickZoneMaxX and self.stickFingerId < 0 then -- 837
			self.qMouseConsumed = true -- 839
			self:startStick( -- 840
				id, -- 840
				viewX, -- 840
				viewY, -- 840
				ov.x, -- 840
				ov.y, -- 840
				true -- 840
			) -- 840
		end -- 840
		return -- 842
	end -- 842
	local vp = self.ctx.viewport -- 845
	local ov = self:toOverlay(viewX, viewY) -- 846
	local portrait = self.enablePortrait and vp.isPortrait -- 847
	if self.enableMouseCompat then -- 849
		self.lastRealTouchClock = self.clockSec -- 850
	end -- 850
	self.qHadRealTouch = true -- 852
	self.qAnyTapBegan = true -- 853
	if self.ctx.overlayActive then -- 855
		local btn = self:hitTestButtons(ov.x, ov.y) -- 856
		if btn ~= nil then -- 857
			if isInstantUiButton(btn.id) then -- 858
				self.qHadUiTouch = true -- 859
			else -- 859
				self.qHadGameplayTouch = true -- 861
			end -- 861
			self.fingers[id] = { -- 863
				id = id, -- 864
				fromMouse = false, -- 865
				kind = "btn", -- 866
				btnId = btn.id, -- 867
				startViewX = viewX, -- 868
				startViewY = viewY, -- 869
				curViewX = viewX, -- 870
				curViewY = viewY, -- 871
				startOvX = ov.x, -- 872
				startOvY = ov.y, -- 873
				curOvX = ov.x, -- 874
				curOvY = ov.y, -- 875
				movedDistOv = 0 -- 876
			} -- 876
			self:onButtonPressed( -- 878
				btn, -- 878
				id, -- 878
				ov.x, -- 878
				ov.y, -- 878
				false -- 878
			) -- 878
			return -- 879
		end -- 879
	end -- 879
	local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = viewX >= 0 and viewX <= vp.stageW and viewY >= 0 and viewY <= vp.stageH}) -- 883
	if self.ctx.gameplayActive and #self.ctx.rectZones > 0 then -- 886
		local zone = self:hitTestRectZones(ov.x, ov.y) -- 887
		if zone ~= nil then -- 888
			self.qHadUiTouch = true -- 889
			self.fingers[id] = { -- 890
				id = id, -- 891
				fromMouse = false, -- 892
				kind = "zone", -- 893
				zoneId = zone.id, -- 894
				startViewX = viewX, -- 895
				startViewY = viewY, -- 896
				curViewX = viewX, -- 897
				curViewY = viewY, -- 898
				startOvX = ov.x, -- 899
				startOvY = ov.y, -- 900
				curOvX = ov.x, -- 901
				curOvY = ov.y, -- 902
				movedDistOv = 0 -- 903
			} -- 903
			if zone.id == "pause" then -- 905
				self.qPausePressed = true -- 906
				self:vibrate(0.015) -- 907
			elseif zone.id == "retry" then -- 908
				self.qRetryPressed = true -- 909
				self:vibrate(0.015) -- 910
			elseif zone.id == "worldPrompt" then -- 911
				self:triggerInteractAction(id) -- 912
			else -- 912
				self.qZoneTap = zone.id -- 914
				self:vibrate(0.015) -- 915
			end -- 915
			return -- 917
		end -- 917
	end -- 917
	if self.ctx.modal or not self.ctx.gameplayActive then -- 922
		self.qHadUiTouch = true -- 923
		if self.modalFingerId < 0 and (not portrait or stage.inside) then -- 924
			self.modalFingerId = id -- 925
			self.uiX = stage.x -- 926
			self.uiY = stage.y -- 927
			self.uiPrevX = stage.x -- 928
			self.uiPrevY = stage.y -- 929
			self.uiHeld = true -- 930
			self.uiPressedQueue = true -- 931
			self.fingers[id] = { -- 932
				id = id, -- 933
				fromMouse = false, -- 934
				kind = "modal", -- 935
				startViewX = viewX, -- 936
				startViewY = viewY, -- 937
				curViewX = viewX, -- 938
				curViewY = viewY, -- 939
				startOvX = ov.x, -- 940
				startOvY = ov.y, -- 941
				curOvX = ov.x, -- 942
				curOvY = ov.y, -- 943
				movedDistOv = 0 -- 944
			} -- 944
		end -- 944
		return -- 947
	end -- 947
	if self.ctx.cutsceneBlocking then -- 951
		self.qHadUiTouch = true -- 952
		if self.ctx.inTowerEnd then -- 953
			self.qInteractPressed = true -- 954
			self:vibrate(0.015) -- 955
		end -- 955
		return -- 957
	end -- 957
	if not self.ctx.overlayActive and not self.ctx.allowAutoGameplayTouch then -- 960
		return -- 961
	end -- 961
	self.qHadGameplayTouch = true -- 963
	local ____portrait_26 -- 965
	if portrait then -- 965
		____portrait_26 = viewY < vp.deckH and ov.x <= self.ctx.stickZoneMaxX -- 966
	else -- 966
		____portrait_26 = ov.x <= self.ctx.stickZoneMaxX and ov.y <= self.ctx.stickZoneMaxY -- 967
	end -- 967
	local inStickZone = ____portrait_26 -- 965
	if self.stickFingerId < 0 and inStickZone then -- 968
		self:startStick( -- 969
			id, -- 969
			viewX, -- 969
			viewY, -- 969
			ov.x, -- 969
			ov.y, -- 969
			false -- 969
		) -- 969
		return -- 970
	end -- 970
	local ovH = vp.fullH / math.max(0.25, self.ctx.overlayScale) -- 974
	local allowStageShoot = stage.inside and (portrait or ov.y <= ovH - 84) -- 975
	if self.ctx.canShoot and self.aimCanvasFingerId < 0 and allowStageShoot then -- 976
		self.aimCanvasFingerId = id -- 977
		self.aimCanvasCancelHover = false -- 978
		local assisted = snapPointAim( -- 979
			stage.x, -- 980
			stage.y, -- 981
			self.ctx.enemyTargets, -- 982
			44 * vp.uiScale, -- 983
			self.settings.aimAssist -- 984
		) -- 984
		self.aimX = assisted.x -- 986
		self.aimY = assisted.y -- 987
		self.hasAim = true -- 988
		self.fingers[id] = { -- 989
			id = id, -- 990
			fromMouse = false, -- 991
			kind = "aim_canvas", -- 992
			startViewX = viewX, -- 993
			startViewY = viewY, -- 994
			curViewX = viewX, -- 995
			curViewY = viewY, -- 996
			startOvX = ov.x, -- 997
			startOvY = ov.y, -- 998
			curOvX = ov.x, -- 999
			curOvY = ov.y, -- 1000
			movedDistOv = 0 -- 1001
		} -- 1001
	end -- 1001
end -- 809
function TouchRouter.prototype.startStick(self, id, viewX, viewY, ovX, ovY, fromMouse) -- 1006
	local vp = self.ctx.viewport -- 1014
	local r = self.ctx.stickMaxR -- 1015
	local safeL = vp.safe.left / math.max(0.25, self.ctx.overlayScale) -- 1016
	local safeB = vp.safe.bottom / math.max(0.25, self.ctx.overlayScale) -- 1017
	local ox = self.ctx.stickDefaultX -- 1018
	local oy = self.ctx.stickDefaultY -- 1019
	if not self.ctx.stickFixedOrigin then -- 1020
		ox = clamp( -- 1021
			ovX, -- 1021
			safeL + r + 14, -- 1021
			math.max(safeL + r + 14, self.ctx.stickZoneMaxX - 18) -- 1021
		) -- 1021
		oy = clamp( -- 1022
			ovY, -- 1022
			safeB + r + 14, -- 1022
			math.max(safeB + r + 14, self.ctx.stickZoneMaxY - r * 0.6) -- 1022
		) -- 1022
	else -- 1022
		local softSpan = math.min(26, r * 0.45) -- 1025
		ox = clamp( -- 1026
			ovX, -- 1026
			math.max(safeL + r * 0.72, self.ctx.stickDefaultX - softSpan), -- 1026
			math.min(self.ctx.stickZoneMaxX - r * 0.6, self.ctx.stickDefaultX + softSpan) -- 1026
		) -- 1026
		oy = clamp( -- 1027
			ovY, -- 1027
			math.max(safeB + r * 0.72, self.ctx.stickDefaultY - softSpan), -- 1027
			math.min(self.ctx.stickZoneMaxY - r * 0.5, self.ctx.stickDefaultY + softSpan) -- 1027
		) -- 1027
	end -- 1027
	self.stickFingerId = id -- 1029
	self.stickOriginX = ox -- 1030
	self.stickOriginY = oy -- 1031
	self.stickKnobX = ovX -- 1032
	self.stickKnobY = ovY -- 1033
	self.fingers[id] = { -- 1034
		id = id, -- 1035
		fromMouse = fromMouse, -- 1036
		kind = "stick", -- 1037
		startViewX = viewX, -- 1038
		startViewY = viewY, -- 1039
		curViewX = viewX, -- 1040
		curViewY = viewY, -- 1041
		startOvX = ovX, -- 1042
		startOvY = ovY, -- 1043
		curOvX = ovX, -- 1044
		curOvY = ovY, -- 1045
		movedDistOv = 0 -- 1046
	} -- 1046
	self:updateStickFromOverlay(ovX, ovY) -- 1048
end -- 1006
function TouchRouter.prototype.triggerInteractAction(self, id) -- 1051
	if self.ctx.cartNearby then -- 1052
		if self.cartGripLatched or self.ctx.cartGripping then -- 1053
			self.cartGripLatched = false -- 1054
			self.cartGripSeenActive = false -- 1055
			if self.ctx.cartUsesToggle then -- 1056
				self.qInteractPressed = true -- 1057
			end -- 1057
		else -- 1057
			self.cartGripLatched = true -- 1060
			self.cartGripSeenActive = false -- 1061
			self.qInteractPressed = true -- 1062
		end -- 1062
		self:vibrate(0.018) -- 1064
		return -- 1065
	end -- 1065
	self.interactFingerId = id -- 1067
	self.qInteractPressed = true -- 1068
	self:vibrate(0.015) -- 1069
end -- 1051
function TouchRouter.prototype.onButtonPressed(self, btn, id, ovX, ovY, fromMouse) -- 1072
	local vp = self.ctx.viewport -- 1079
	if btn.id == "interact" then -- 1080
		self:triggerInteractAction(id) -- 1081
	elseif btn.id == "jump" then -- 1082
		if self.ctx.childMode and self.ctx.inLowArch then -- 1084
			return -- 1085
		end -- 1085
		if self.ctx.childMode and self.crouchToggled then -- 1087
			self.crouchToggled = false -- 1088
		end -- 1088
		self.jumpFingerId = id -- 1090
		self.qJumpPressed = true -- 1091
		if not fromMouse then -- 1092
			self:vibrate(0.014) -- 1092
		end -- 1092
	elseif btn.id == "cover" then -- 1093
		if self.ctx.childMode then -- 1094
			self.slowToggled = not self.slowToggled -- 1095
		else -- 1095
			self.coverToggled = not self.coverToggled -- 1097
			self.coverNearSeen = self.ctx.coverNear -- 1098
		end -- 1098
		if not fromMouse then -- 1100
			self:vibrate(0.012) -- 1100
		end -- 1100
	elseif btn.id == "crouch" then -- 1101
		self.crouchToggled = not self.crouchToggled -- 1102
		if not fromMouse then -- 1103
			self:vibrate(0.012) -- 1103
		end -- 1103
	elseif btn.id == "artifact" then -- 1104
		self.qArtifactPressed = true -- 1105
		if not fromMouse then -- 1106
			self:vibrate(0.02) -- 1106
		end -- 1106
	elseif btn.id == "flare" then -- 1107
		self.qFlarePressed = true -- 1108
		if not fromMouse then -- 1109
			self:vibrate(0.018) -- 1109
		end -- 1109
	elseif btn.id == "pause" then -- 1110
		self.qPausePressed = true -- 1111
		if not fromMouse then -- 1112
			self:vibrate(0.014) -- 1112
		end -- 1112
	elseif btn.id == "retry" then -- 1113
		self.qRetryPressed = true -- 1114
		if not fromMouse then -- 1115
			self:vibrate(0.016) -- 1115
		end -- 1115
	elseif btn.id == "mute" then -- 1116
		self.qMutePressed = true -- 1117
	elseif btn.id == "fullscreen" then -- 1118
		self.qFullscreenPressed = true -- 1119
	elseif btn.id == "nav_up" then -- 1120
		self.qNavUp = true -- 1121
	elseif btn.id == "nav_down" then -- 1122
		self.qNavDown = true -- 1123
	elseif btn.id == "nav_left" then -- 1124
		self.qNavLeft = true -- 1125
	elseif btn.id == "nav_right" then -- 1126
		self.qNavRight = true -- 1127
	elseif btn.id == "nav_confirm" then -- 1128
		self.qNavConfirm = true -- 1129
	elseif btn.id == "nav_back" then -- 1130
		self.qNavBack = true -- 1131
	elseif btn.id == "fire" then -- 1132
		self.fireFingerId = id -- 1133
		self.fireStickDragging = false -- 1134
		self.fireOriginX = btn.x -- 1135
		self.fireOriginY = btn.y -- 1136
		self.fireKnobX = btn.x -- 1137
		self.fireKnobY = btn.y -- 1138
		local smart = pickSmartFireTarget( -- 1139
			self.ctx.playerScreenX, -- 1140
			self.ctx.playerScreenY, -- 1141
			self.stickMoveX < 0 and -1 or (self.stickMoveX > 0 and 1 or self.ctx.playerFacing), -- 1142
			vp.stageW, -- 1143
			vp.stageH, -- 1144
			vp.uiScale, -- 1145
			self.ctx.enemyTargets, -- 1146
			self.settings.aimAssist, -- 1147
			self.hasAim and ({x = self.aimX, y = self.aimY}) or nil -- 1148
		) -- 1148
		self.aimX = smart.x -- 1150
		self.aimY = smart.y -- 1151
		self.hasAim = true -- 1152
		if not fromMouse then -- 1153
			self:vibrate(0.012) -- 1153
		end -- 1153
	elseif btn.id == "bottle" then -- 1154
		self.bottleFingerId = id -- 1155
		self.bottleOriginOvX = btn.x -- 1156
		self.bottleOriginOvY = btn.y -- 1157
		self.bottleCancelHover = false -- 1158
		self.bottleFingerOvX = ovX -- 1159
		self.bottleFingerOvY = ovY -- 1160
		local dir = self.ctx.playerFacing < 0 and -1 or 1 -- 1161
		self.aimX = clamp( -- 1162
			self.ctx.playerScreenX + dir * 180 * vp.uiScale, -- 1162
			24, -- 1162
			math.max(48, vp.stageW - 24) -- 1162
		) -- 1162
		self.aimY = clamp( -- 1163
			self.ctx.playerScreenY - 18 * vp.uiScale, -- 1163
			20, -- 1163
			math.max(40, vp.stageH - 48) -- 1163
		) -- 1163
		self.hasAim = true -- 1164
		if not fromMouse then -- 1165
			self:vibrate(0.015) -- 1165
		end -- 1165
	end -- 1165
end -- 1072
function TouchRouter.prototype.updateStickFromOverlay(self, ovX, ovY) -- 1169
	local maxR = math.max(24, self.ctx.stickMaxR) -- 1170
	local dead = maxR * STICK_DEAD_RATIO -- 1171
	local dx = ovX - self.stickOriginX -- 1172
	local dy = ovY - self.stickOriginY -- 1173
	local dist = hypot(dx, dy) -- 1174
	if not self.ctx.stickFixedOrigin and dist > maxR * 1.12 then -- 1177
		local vp = self.ctx.viewport -- 1178
		local safeL = vp.safe.left / math.max(0.25, self.ctx.overlayScale) -- 1179
		local safeB = vp.safe.bottom / math.max(0.25, self.ctx.overlayScale) -- 1180
		local pull = dist - maxR * 1.12 -- 1181
		local nxDir = dx / dist -- 1182
		local nyDir = dy / dist -- 1183
		self.stickOriginX = clamp( -- 1184
			self.stickOriginX + nxDir * pull, -- 1185
			safeL + maxR * 0.72, -- 1186
			math.max(safeL + maxR * 0.72, self.ctx.stickZoneMaxX - 18) -- 1187
		) -- 1187
		self.stickOriginY = clamp( -- 1189
			self.stickOriginY + nyDir * pull, -- 1190
			safeB + maxR * 0.72, -- 1191
			math.max(safeB + maxR * 0.72, self.ctx.stickZoneMaxY - maxR * 0.5) -- 1192
		) -- 1192
		dx = ovX - self.stickOriginX -- 1194
		dy = ovY - self.stickOriginY -- 1195
		dist = hypot(dx, dy) -- 1196
	end -- 1196
	if dist <= 0.001 then -- 1199
		self.stickKnobX = self.stickOriginX -- 1200
		self.stickKnobY = self.stickOriginY -- 1201
		self.stickMoveX = 0 -- 1202
		self.stickMoveY = 0 -- 1203
		self.stickSlow = false -- 1204
		return -- 1205
	end -- 1205
	local clamped = math.min(dist, maxR) -- 1207
	self.stickKnobX = self.stickOriginX + dx / dist * clamped -- 1208
	self.stickKnobY = self.stickOriginY + dy / dist * clamped -- 1209
	if dist < dead then -- 1211
		self.stickMoveX = 0 -- 1212
		self.stickMoveY = 0 -- 1213
		self.stickSlow = false -- 1214
		return -- 1215
	end -- 1215
	local nx = dx / dist * (clamped / maxR) -- 1217
	local ny = dy / dist * (clamped / maxR) -- 1218
	local absNx = math.abs(nx) -- 1219
	local absNy = math.abs(ny) -- 1220
	self.stickMoveX = absNx >= 0.22 and (nx > 0 and 1 or -1) or 0 -- 1222
	if self.ctx.allowDepth then -- 1223
		if absNx < 0.22 then -- 1225
			self.stickMoveY = absNy >= 0.3 and (ny > 0 and -1 or 1) or 0 -- 1226
		else -- 1226
			local ratio = absNy / absNx -- 1228
			if self.stickMoveY ~= 0 then -- 1229
				self.stickMoveY = absNy >= 0.34 and ratio >= 0.48 and (ny > 0 and -1 or 1) or 0 -- 1230
			else -- 1230
				self.stickMoveY = absNy >= 0.44 and ratio >= 0.62 and (ny > 0 and -1 or 1) or 0 -- 1232
			end -- 1232
		end -- 1232
	else -- 1232
		self.stickMoveY = 0 -- 1236
	end -- 1236
	local movingAny = self.stickMoveX ~= 0 or self.stickMoveY ~= 0 -- 1239
	self.stickSlow = self.ctx.childMode and movingAny and clamped < maxR * 0.64 -- 1240
end -- 1169
function TouchRouter.prototype.handleTouchMoved(self, id, viewX, viewY, fromMouse) -- 1243
	local f = self.fingers[id] -- 1244
	if f == nil then -- 1245
		return -- 1246
	end -- 1246
	if self.enableMouseCompat then -- 1248
		if not fromMouse then -- 1249
			self.lastRealTouchClock = self.clockSec -- 1250
		else -- 1250
			self.qMouseConsumed = true -- 1252
		end -- 1252
	end -- 1252
	local vp = self.ctx.viewport -- 1255
	local portrait = self.enablePortrait and vp.isPortrait -- 1256
	local ov = self:toOverlay(viewX, viewY) -- 1257
	f.movedDistOv = f.movedDistOv + hypot(ov.x - f.curOvX, ov.y - f.curOvY) -- 1258
	f.curViewX = viewX -- 1259
	f.curViewY = viewY -- 1260
	f.curOvX = ov.x -- 1261
	f.curOvY = ov.y -- 1262
	if f.kind == "modal" and self.modalFingerId == id then -- 1264
		local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1265
		self.uiX = stage.x -- 1266
		self.uiY = stage.y -- 1267
		return -- 1268
	end -- 1268
	if f.kind == "stick" and self.stickFingerId == id then -- 1271
		self:updateStickFromOverlay(ov.x, ov.y) -- 1272
		return -- 1273
	end -- 1273
	if f.kind == "aim_canvas" and self.aimCanvasFingerId == id then -- 1276
		local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1277
		local cancel = self.ctx.fireCancelCenter or self.ctx.bottleCancelCenter -- 1278
		local inCancelRing = f.movedDistOv >= 10 and hypot(ov.x - cancel.x, ov.y - cancel.y) <= cancel.r -- 1279
		self.aimCanvasCancelHover = inCancelRing or portrait and not stage.inside -- 1280
		if not self.aimCanvasCancelHover then -- 1281
			local assisted = snapPointAim( -- 1282
				clamp( -- 1283
					stage.x, -- 1283
					8, -- 1283
					math.max(16, vp.stageW - 8) -- 1283
				), -- 1283
				clamp( -- 1284
					stage.y, -- 1284
					8, -- 1284
					math.max(16, vp.stageH - 8) -- 1284
				), -- 1284
				self.ctx.enemyTargets, -- 1285
				38 * vp.uiScale, -- 1286
				self.settings.aimAssist -- 1287
			) -- 1287
			self.aimX = assisted.x -- 1289
			self.aimY = assisted.y -- 1290
			self.hasAim = true -- 1291
		end -- 1291
		return -- 1293
	end -- 1293
	if f.kind == "btn" and f.btnId == "fire" and self.fireFingerId == id then -- 1296
		local maxR = FIRE_STICK_MAX_R_OV * self.settings.touchScale -- 1297
		local dx = ov.x - self.fireOriginX -- 1298
		local dy = ov.y - self.fireOriginY -- 1299
		local dist = hypot(dx, dy) -- 1300
		local clamped = math.min(dist, maxR) -- 1301
		self.fireKnobX = dist > 0.001 and self.fireOriginX + dx / dist * clamped or self.fireOriginX -- 1302
		self.fireKnobY = dist > 0.001 and self.fireOriginY + dy / dist * clamped or self.fireOriginY -- 1303
		if dist >= FIRE_STICK_DRAG_THRESHOLD_OV * self.settings.touchScale then -- 1304
			self.fireStickDragging = true -- 1305
			f.firedOnDrag = true -- 1306
			local cancel = self.ctx.fireCancelCenter or self.ctx.bottleCancelCenter -- 1307
			self.fireCancelHover = hypot(ov.x - cancel.x, ov.y - cancel.y) <= cancel.r -- 1308
			if not self.fireCancelHover then -- 1309
				local pt = snapConeAim( -- 1310
					self.ctx.playerScreenX, -- 1311
					self.ctx.playerScreenY, -- 1312
					dx / dist, -- 1313
					dy / dist, -- 1314
					260 * vp.uiScale, -- 1315
					vp.stageW, -- 1316
					vp.stageH, -- 1317
					self.ctx.enemyTargets, -- 1318
					self.settings.aimAssist -- 1319
				) -- 1319
				self.aimX = pt.x -- 1321
				self.aimY = pt.y -- 1322
				self.hasAim = true -- 1323
			end -- 1323
		else -- 1323
			self.fireCancelHover = false -- 1326
		end -- 1326
		return -- 1328
	end -- 1328
	if f.kind == "btn" and f.btnId == "bottle" and self.bottleFingerId == id then -- 1331
		self.bottleFingerOvX = ov.x -- 1332
		self.bottleFingerOvY = ov.y -- 1333
		local cancel = self.ctx.bottleCancelCenter -- 1334
		local dCancel = hypot(ov.x - cancel.x, ov.y - cancel.y) -- 1335
		self.bottleCancelHover = dCancel <= cancel.r -- 1336
		if not self.bottleCancelHover then -- 1337
			local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1338
			if portrait and not stage.inside then -- 1339
				local dx = ov.x - self.bottleOriginOvX -- 1340
				local dy = ov.y - self.bottleOriginOvY -- 1341
				local dir = self.ctx.playerFacing < 0 and -1 or 1 -- 1342
				local baseForward = dir * math.min(180 * vp.uiScale, vp.stageW * 0.28) -- 1343
				self.aimX = clamp( -- 1344
					self.ctx.playerScreenX + baseForward + dx * 2.2, -- 1344
					16, -- 1344
					math.max(32, vp.stageW - 16) -- 1344
				) -- 1344
				self.aimY = clamp( -- 1345
					self.ctx.playerScreenY + dy * 1.4, -- 1345
					16, -- 1345
					math.max(32, vp.stageH - 16) -- 1345
				) -- 1345
			else -- 1345
				self.aimX = clamp( -- 1347
					stage.x, -- 1347
					16, -- 1347
					math.max(32, vp.stageW - 16) -- 1347
				) -- 1347
				self.aimY = clamp( -- 1348
					stage.y + BOTTLE_AIM_Y_OFFSET_UI * vp.uiScale, -- 1348
					16, -- 1348
					math.max(32, vp.stageH - 28) -- 1348
				) -- 1348
			end -- 1348
			self.hasAim = true -- 1350
		end -- 1350
	end -- 1350
end -- 1243
function TouchRouter.prototype.handleTouchEnded(self, id, viewX, viewY, fromMouse) -- 1355
	local f = self.fingers[id] -- 1356
	if f == nil then -- 1357
		return -- 1358
	end -- 1358
	if self.enableMouseCompat then -- 1360
		if not fromMouse then -- 1361
			self.lastRealTouchClock = self.clockSec -- 1362
		else -- 1362
			self.qMouseConsumed = true -- 1364
		end -- 1364
	end -- 1364
	local vp = self.ctx.viewport -- 1367
	local portrait = self.enablePortrait and vp.isPortrait -- 1368
	local ov = self:toOverlay(viewX, viewY) -- 1369
	if f.kind == "modal" and self.modalFingerId == id then -- 1370
		local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1371
		self.uiX = stage.x -- 1372
		self.uiY = stage.y -- 1373
		self.uiHeld = false -- 1374
		self.uiReleasedQueue = true -- 1375
		self.modalFingerId = -1 -- 1376
		__TS__Delete(self.fingers, id) -- 1377
		return -- 1378
	end -- 1378
	if f.kind == "aim_canvas" and self.aimCanvasFingerId == id then -- 1381
		if self.ctx.canShoot and not self.aimCanvasCancelHover then -- 1382
			self.qFirePressed = true -- 1383
			if not fromMouse then -- 1384
				self:vibrate(0.016) -- 1384
			end -- 1384
		elseif self.aimCanvasCancelHover and not fromMouse then -- 1385
			self:vibrate(0.01) -- 1386
		end -- 1386
	elseif f.kind == "btn" and f.btnId == "fire" and self.fireFingerId == id then -- 1388
		if self.ctx.canShoot and not self.fireCancelHover then -- 1389
			self.qFirePressed = true -- 1390
			if not fromMouse then -- 1391
				self:vibrate(0.016) -- 1391
			end -- 1391
		elseif self.fireCancelHover and not fromMouse then -- 1392
			self:vibrate(0.01) -- 1393
		end -- 1393
	elseif f.kind == "btn" and f.btnId == "bottle" and self.bottleFingerId == id then -- 1395
		local cancel = self.ctx.bottleCancelCenter -- 1396
		local dCancel = hypot(ov.x - cancel.x, ov.y - cancel.y) -- 1397
		if dCancel <= cancel.r then -- 1398
			self.qBottleCanceled = true -- 1399
			if not fromMouse then -- 1400
				self:vibrate(0.012) -- 1400
			end -- 1400
		end -- 1400
	end -- 1400
	self:releaseFingerById(id) -- 1404
end -- 1355
return ____exports -- 1355
