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
local STICK_DEAD_RATIO = 0.18 -- 235
local FIRE_STICK_DRAG_THRESHOLD_OV = 16 -- 236
local FIRE_STICK_MAX_R_OV = 54 -- 237
local BOTTLE_AIM_Y_OFFSET_UI = 12 -- 238
local SYNTHETIC_MOUSE_COOLDOWN_SEC = 0.25 -- 239
local function clamp(v, lo, hi) -- 241
	return v < lo and lo or (v > hi and hi or v) -- 242
end -- 241
local function hypot(dx, dy) -- 245
	return math.sqrt(dx * dx + dy * dy) -- 246
end -- 245
local function isInstantUiButton(id) -- 249
	return id == "pause" or id == "retry" or id == "mute" or id == "fullscreen" or id == "nav_up" or id == "nav_down" or id == "nav_left" or id == "nav_right" or id == "nav_confirm" or id == "nav_back" -- 250
end -- 249
____exports.TouchRouter = __TS__Class() -- 262
local TouchRouter = ____exports.TouchRouter -- 262
TouchRouter.name = "TouchRouter" -- 262
function TouchRouter.prototype.____constructor(self, sharedSettings, opts) -- 379
	self.fingers = {} -- 267
	self.ctx = { -- 269
		viewport = computeLandscapeSafeViewport(1280, 720), -- 270
		overlayScale = 1, -- 271
		overlayActive = false, -- 272
		allowAutoGameplayTouch = true, -- 273
		allowMouseOnOverlay = false, -- 274
		modal = true, -- 275
		gameplayActive = false, -- 276
		cutsceneBlocking = false, -- 277
		childMode = false, -- 278
		allowDepth = false, -- 279
		canShoot = false, -- 280
		canBottleAim = false, -- 281
		cartNearby = false, -- 282
		cartGripping = false, -- 283
		cartUsesToggle = false, -- 284
		coverNear = false, -- 285
		playerRolling = false, -- 286
		inLowArch = false, -- 287
		inTowerEnd = false, -- 288
		playerFacing = 1, -- 289
		playerScreenX = 640, -- 290
		playerScreenY = 240, -- 291
		enemyTargets = {}, -- 292
		stickZoneMaxX = 560, -- 293
		stickZoneMaxY = 600, -- 294
		stickDefaultX = 148, -- 295
		stickDefaultY = 144, -- 296
		stickMaxR = 64, -- 297
		stickFixedOrigin = false, -- 298
		buttons = {}, -- 299
		rectZones = {}, -- 300
		bottleCancelCenter = {x = 1120, y = 120, r = 44} -- 301
	} -- 301
	self.stickFingerId = -1 -- 304
	self.stickOriginX = 148 -- 305
	self.stickOriginY = 144 -- 306
	self.stickKnobX = 148 -- 307
	self.stickKnobY = 144 -- 308
	self.stickMoveX = 0 -- 309
	self.stickMoveY = 0 -- 310
	self.stickSlow = false -- 311
	self.coverToggled = false -- 313
	self.crouchToggled = false -- 314
	self.slowToggled = false -- 315
	self.cartGripLatched = false -- 316
	self.cartGripSeenActive = false -- 317
	self.coverNearSeen = false -- 318
	self.interactFingerId = -1 -- 320
	self.jumpFingerId = -1 -- 321
	self.fireFingerId = -1 -- 322
	self.fireStickDragging = false -- 323
	self.fireCancelHover = false -- 324
	self.fireOriginX = 1110 -- 325
	self.fireOriginY = 154 -- 326
	self.fireKnobX = 1110 -- 327
	self.fireKnobY = 154 -- 328
	self.bottleFingerId = -1 -- 329
	self.bottleFromDeckButton = false -- 330
	self.bottleOriginOvX = 0 -- 331
	self.bottleOriginOvY = 0 -- 332
	self.bottleCancelHover = false -- 333
	self.bottleFingerOvX = 0 -- 334
	self.bottleFingerOvY = 0 -- 335
	self.aimCanvasFingerId = -1 -- 336
	self.aimCanvasCancelHover = false -- 337
	self.modalFingerId = -1 -- 339
	self.uiX = 0 -- 340
	self.uiY = 0 -- 341
	self.uiPrevX = 0 -- 342
	self.uiPrevY = 0 -- 343
	self.uiHeld = false -- 344
	self.uiPressedQueue = false -- 345
	self.uiReleasedQueue = false -- 346
	self.hasAim = false -- 348
	self.aimX = 640 -- 349
	self.aimY = 300 -- 350
	self.qHadRealTouch = false -- 352
	self.qHadGameplayTouch = false -- 353
	self.qHadUiTouch = false -- 354
	self.qAnyTapBegan = false -- 355
	self.qTouchActionSeq = 0 -- 356
	self.qMouseConsumed = false -- 357
	self.qJumpPressed = false -- 358
	self.qInteractPressed = false -- 359
	self.qFirePressed = false -- 360
	self.qFlarePressed = false -- 361
	self.qPausePressed = false -- 362
	self.qRetryPressed = false -- 363
	self.qArtifactPressed = false -- 364
	self.qMutePressed = false -- 365
	self.qFullscreenPressed = false -- 366
	self.qBottleCanceled = false -- 367
	self.qNavUp = false -- 368
	self.qNavDown = false -- 369
	self.qNavLeft = false -- 370
	self.qNavRight = false -- 371
	self.qNavConfirm = false -- 372
	self.qNavBack = false -- 373
	self.qZoneTap = "" -- 374
	self.clockSec = 10 -- 376
	self.lastRealTouchClock = -10 -- 377
	self.settings = sharedSettings ~= nil and sharedSettings or defaultControlSettings() -- 380
	self.enableMouseCompat = (opts and opts.enableMouseCompat) == true -- 381
	self.enablePortrait = (opts and opts.enablePortrait) ~= false -- 382
end -- 379
function TouchRouter.prototype.attach(self, parent) -- 385
	if self.listenerNode ~= nil then -- 385
		return -- 387
	end -- 387
	local n = Node() -- 389
	n.size = Size(0, 0) -- 390
	n.position = Vec2(0, 0) -- 391
	n.order = 120 -- 392
	n.swallowTouches = false -- 393
	n.touchEnabled = true -- 394
	n:onTapBegan(function(touch) -- 395
		local loc = touch.viewLocation -- 396
		self:handleTouchBegan(touch.id, loc.x, loc.y, touch.fromMouse) -- 397
	end) -- 395
	n:onTapMoved(function(touch) -- 399
		local loc = touch.viewLocation -- 400
		self:handleTouchMoved(touch.id, loc.x, loc.y, touch.fromMouse) -- 401
	end) -- 399
	n:onTapEnded(function(touch) -- 403
		local loc = touch.viewLocation -- 404
		self:handleTouchEnded(touch.id, loc.x, loc.y, touch.fromMouse) -- 405
	end) -- 403
	n:addTo(parent) -- 407
	self.listenerNode = n -- 408
end -- 385
function TouchRouter.prototype.injectTouch(self, phase, id, viewX, viewY, fromMouse) -- 411
	if fromMouse == nil then -- 411
		fromMouse = false -- 416
	end -- 416
	if phase == "began" then -- 416
		self:handleTouchBegan(id, viewX, viewY, fromMouse) -- 419
	elseif phase == "moved" then -- 419
		self:handleTouchMoved(id, viewX, viewY, fromMouse) -- 421
	else -- 421
		self:handleTouchEnded(id, viewX, viewY, fromMouse) -- 423
	end -- 423
end -- 411
function TouchRouter.prototype.cycleOpacity(self) -- 427
	self.settings.touchOpacity = nextStepValue(self.settings.touchOpacity, TOUCH_OPACITY_STEPS, 1) -- 428
	saveControlSettings(self.settings) -- 429
	return self.settings.touchOpacity -- 430
end -- 427
function TouchRouter.prototype.cycleScale(self) -- 433
	self.settings.touchScale = nextStepValue(self.settings.touchScale, TOUCH_SCALE_STEPS, 1) -- 434
	saveControlSettings(self.settings) -- 435
	return self.settings.touchScale -- 436
end -- 433
function TouchRouter.prototype.toggleAimAssist(self) -- 439
	self.settings.aimAssist = not self.settings.aimAssist -- 440
	saveControlSettings(self.settings) -- 441
	return self.settings.aimAssist -- 442
end -- 439
function TouchRouter.prototype.toggleHaptics(self) -- 445
	self.settings.haptics = not self.settings.haptics -- 446
	saveControlSettings(self.settings) -- 447
	if self.settings.haptics then -- 447
		self:vibrate(0.018) -- 449
	end -- 449
	return self.settings.haptics -- 451
end -- 445
function TouchRouter.prototype.vibrate(self, seconds) -- 454
	triggerMobileHaptics(seconds, self.settings.haptics) -- 455
end -- 454
function TouchRouter.prototype.isSuppressingSyntheticMouse(self) -- 458
	if not self.enableMouseCompat then -- 458
		return false -- 460
	end -- 460
	if self:hasActiveRealFinger() then -- 460
		return true -- 463
	end -- 463
	return self.clockSec - self.lastRealTouchClock < SYNTHETIC_MOUSE_COOLDOWN_SEC -- 465
end -- 458
function TouchRouter.prototype.hasActiveRealFinger(self) -- 468
	for k in pairs(self.fingers) do -- 469
		local f = self.fingers[k] -- 470
		if f ~= nil and not f.fromMouse then -- 470
			return true -- 472
		end -- 472
	end -- 472
	return false -- 475
end -- 468
function TouchRouter.prototype.hasActiveMouseOverlayFinger(self) -- 478
	if not self.enableMouseCompat then -- 478
		return false -- 480
	end -- 480
	for k in pairs(self.fingers) do -- 482
		local f = self.fingers[k] -- 483
		if f ~= nil and f.fromMouse then -- 483
			return true -- 485
		end -- 485
	end -- 485
	return false -- 488
end -- 478
function TouchRouter.prototype.setFrameContext(self, next, dt) -- 491
	if self.enableMouseCompat then -- 491
		self.clockSec = self.clockSec + math.min( -- 493
			0.05, -- 493
			math.max(0, dt) -- 493
		) -- 493
	end -- 493
	local wasModal = self.ctx.modal -- 495
	local wasCutscene = self.ctx.cutsceneBlocking -- 496
	self.ctx = next -- 497
	if not wasModal and next.modal or not wasCutscene and next.cutsceneBlocking then -- 497
		self:releaseGameplayFingers() -- 500
	end -- 500
	if next.playerRolling then -- 500
		self.coverToggled = false -- 504
	end -- 504
	if self.coverToggled then -- 504
		if next.coverNear then -- 504
			self.coverNearSeen = true -- 508
		elseif self.coverNearSeen then -- 508
			self.coverToggled = false -- 510
			self.coverNearSeen = false -- 511
		end -- 511
	else -- 511
		self.coverNearSeen = false -- 514
	end -- 514
	if self.cartGripLatched then -- 514
		if next.cartGripping then -- 514
			self.cartGripSeenActive = true -- 519
		elseif not next.cartNearby or self.cartGripSeenActive then -- 519
			self.cartGripLatched = false -- 521
			self.cartGripSeenActive = false -- 522
		end -- 522
	else -- 522
		self.cartGripSeenActive = false -- 525
	end -- 525
	if not next.canBottleAim and self.bottleFingerId >= 0 then -- 525
		self:releaseFingerById(self.bottleFingerId) -- 529
	end -- 529
	if next.childMode then -- 529
		self.coverToggled = false -- 533
	else -- 533
		self.crouchToggled = false -- 535
		self.slowToggled = false -- 536
	end -- 536
end -- 491
function TouchRouter.prototype.releaseAll(self, keepToggles) -- 540
	if keepToggles == nil then -- 540
		keepToggles = false -- 540
	end -- 540
	self.fingers = {} -- 541
	self.stickFingerId = -1 -- 542
	self.stickMoveX = 0 -- 543
	self.stickMoveY = 0 -- 544
	self.stickSlow = false -- 545
	self.interactFingerId = -1 -- 546
	self.jumpFingerId = -1 -- 547
	self.fireFingerId = -1 -- 548
	self.fireStickDragging = false -- 549
	self.bottleFingerId = -1 -- 550
	self.bottleCancelHover = false -- 551
	self.aimCanvasFingerId = -1 -- 552
	self.modalFingerId = -1 -- 553
	self.uiHeld = false -- 554
	self.uiPressedQueue = false -- 555
	self.uiReleasedQueue = false -- 556
	if not keepToggles then -- 556
		self.coverToggled = false -- 558
		self.crouchToggled = false -- 559
		self.slowToggled = false -- 560
		self.cartGripLatched = false -- 561
		self.cartGripSeenActive = false -- 562
		self.coverNearSeen = false -- 563
		self.hasAim = false -- 564
	end -- 564
end -- 540
function TouchRouter.prototype.clearRoomStates(self) -- 568
	self:releaseAll(false) -- 569
	self.qTouchActionSeq = 0 -- 570
	self.qJumpPressed = false -- 571
	self.qInteractPressed = false -- 572
	self.qFirePressed = false -- 573
	self.qFlarePressed = false -- 574
	self.qPausePressed = false -- 575
	self.qRetryPressed = false -- 576
	self.qArtifactPressed = false -- 577
	self.qMutePressed = false -- 578
	self.qFullscreenPressed = false -- 579
	self.qBottleCanceled = false -- 580
	self.qNavUp = false -- 581
	self.qNavDown = false -- 582
	self.qNavLeft = false -- 583
	self.qNavRight = false -- 584
	self.qNavConfirm = false -- 585
	self.qNavBack = false -- 586
	self.qZoneTap = "" -- 587
end -- 568
function TouchRouter.prototype.releaseGameplayFingers(self) -- 590
	local ids = {} -- 591
	for k in pairs(self.fingers) do -- 592
		local f = self.fingers[k] -- 593
		if f ~= nil and f.kind ~= "modal" then -- 593
			ids[#ids + 1] = f.id -- 595
		end -- 595
	end -- 595
	local i = 0 -- 598
	do -- 598
		i = 0 -- 599
		while i < #ids do -- 599
			self:releaseFingerById(ids[i + 1]) -- 600
			i = i + 1 -- 599
		end -- 599
	end -- 599
end -- 590
function TouchRouter.prototype.releaseFingerById(self, id) -- 604
	local f = self.fingers[id] -- 605
	if f == nil then -- 605
		return -- 606
	end -- 606
	__TS__Delete(self.fingers, id) -- 607
	if self.stickFingerId == id then -- 607
		self.stickFingerId = -1 -- 609
		self.stickMoveX = 0 -- 610
		self.stickMoveY = 0 -- 611
		self.stickSlow = false -- 612
	end -- 612
	if self.interactFingerId == id then -- 612
		self.interactFingerId = -1 -- 614
	end -- 614
	if self.jumpFingerId == id then -- 614
		self.jumpFingerId = -1 -- 615
	end -- 615
	if self.fireFingerId == id then -- 615
		self.fireFingerId = -1 -- 617
		self.fireStickDragging = false -- 618
		self.fireCancelHover = false -- 619
	end -- 619
	if self.bottleFingerId == id then -- 619
		self.bottleFingerId = -1 -- 622
		self.bottleFromDeckButton = false -- 623
		self.bottleCancelHover = false -- 624
	end -- 624
	if self.aimCanvasFingerId == id then -- 624
		self.aimCanvasFingerId = -1 -- 627
		self.aimCanvasCancelHover = false -- 628
	end -- 628
	if self.modalFingerId == id then -- 628
		self.modalFingerId = -1 -- 631
		self.uiHeld = false -- 632
	end -- 632
end -- 604
function TouchRouter.prototype.getStickVisual(self) -- 636
	local r = self.ctx.stickMaxR -- 637
	if self.stickFingerId >= 0 then -- 637
		return { -- 639
			active = true, -- 640
			originX = self.stickOriginX, -- 641
			originY = self.stickOriginY, -- 642
			knobX = self.stickKnobX, -- 643
			knobY = self.stickKnobY, -- 644
			radius = r, -- 645
			slowZone = self.stickSlow, -- 646
			allowDepth = self.ctx.allowDepth -- 647
		} -- 647
	end -- 647
	return { -- 650
		active = false, -- 651
		originX = self.ctx.stickDefaultX, -- 652
		originY = self.ctx.stickDefaultY, -- 653
		knobX = self.ctx.stickDefaultX, -- 654
		knobY = self.ctx.stickDefaultY, -- 655
		radius = r, -- 656
		slowZone = false, -- 657
		allowDepth = self.ctx.allowDepth -- 658
	} -- 658
end -- 636
function TouchRouter.prototype.getFireStickVisual(self) -- 662
	local cancel = self.ctx.fireCancelCenter or self.ctx.bottleCancelCenter -- 663
	local aimF = self.aimCanvasFingerId >= 0 and self.fingers[self.aimCanvasFingerId] or nil -- 664
	local stageAiming = aimF ~= nil and aimF.movedDistOv >= 10 -- 665
	local ____temp_6 = self.fireFingerId >= 0 -- 667
	local ____self_fireStickDragging_7 = self.fireStickDragging -- 668
	local ____stageAiming_8 = stageAiming -- 669
	local ____self_fireOriginX_9 = self.fireOriginX -- 670
	local ____self_fireOriginY_10 = self.fireOriginY -- 671
	local ____self_fireKnobX_11 = self.fireKnobX -- 672
	local ____self_fireKnobY_12 = self.fireKnobY -- 673
	local ____temp_13 = FIRE_STICK_MAX_R_OV * self.settings.touchScale -- 674
	local ____table_fireStickDragging_5 -- 675
	if self.fireStickDragging then -- 675
		____table_fireStickDragging_5 = self.fireCancelHover -- 675
	else -- 675
		local ____stageAiming_4 -- 675
		if stageAiming then -- 675
			____stageAiming_4 = self.aimCanvasCancelHover -- 675
		else -- 675
			____stageAiming_4 = false -- 675
		end -- 675
		____table_fireStickDragging_5 = ____stageAiming_4 -- 675
	end -- 675
	return { -- 666
		active = ____temp_6, -- 667
		dragging = ____self_fireStickDragging_7, -- 668
		stageAiming = ____stageAiming_8, -- 669
		originX = ____self_fireOriginX_9, -- 670
		originY = ____self_fireOriginY_10, -- 671
		knobX = ____self_fireKnobX_11, -- 672
		knobY = ____self_fireKnobY_12, -- 673
		radius = ____temp_13, -- 674
		cancelHover = ____table_fireStickDragging_5, -- 675
		cancelX = cancel.x, -- 676
		cancelY = cancel.y, -- 677
		cancelR = cancel.r -- 678
	} -- 678
end -- 662
function TouchRouter.prototype.getBottleDragVisual(self) -- 682
	return { -- 683
		active = self.bottleFingerId >= 0, -- 684
		cancelHover = self.bottleCancelHover, -- 685
		cancelX = self.ctx.bottleCancelCenter.x, -- 686
		cancelY = self.ctx.bottleCancelCenter.y, -- 687
		cancelR = self.ctx.bottleCancelCenter.r, -- 688
		fingerOvX = self.bottleFingerOvX, -- 689
		fingerOvY = self.bottleFingerOvY -- 690
	} -- 690
end -- 682
function TouchRouter.prototype.isButtonHeld(self, id) -- 694
	if id == "interact" then -- 694
		return self.interactFingerId >= 0 or self.cartGripLatched -- 695
	end -- 695
	if id == "jump" then -- 695
		return self.jumpFingerId >= 0 -- 696
	end -- 696
	if id == "fire" then -- 696
		return self.fireFingerId >= 0 -- 697
	end -- 697
	if id == "bottle" then -- 697
		return self.bottleFingerId >= 0 -- 698
	end -- 698
	if id == "cover" then -- 698
		local ____table_ctx_childMode_14 -- 699
		if self.ctx.childMode then -- 699
			____table_ctx_childMode_14 = self.slowToggled -- 699
		else -- 699
			____table_ctx_childMode_14 = self.coverToggled -- 699
		end -- 699
		return ____table_ctx_childMode_14 -- 699
	end -- 699
	if id == "crouch" then -- 699
		return self.crouchToggled -- 700
	end -- 700
	return false -- 701
end -- 694
function TouchRouter.prototype.consumeSnapshot(self) -- 704
	local uiDx = self.uiX - self.uiPrevX -- 705
	local uiDy = self.uiY - self.uiPrevY -- 706
	self.uiPrevX = self.uiX -- 707
	self.uiPrevY = self.uiY -- 708
	local cartHold = self.cartGripLatched and not self.ctx.cartUsesToggle -- 710
	local suppressSyntheticMouse = self:isSuppressingSyntheticMouse() -- 711
	local mouseConsumed = self.enableMouseCompat and (self.qMouseConsumed or self:hasActiveMouseOverlayFinger()) -- 712
	local ____self_qHadRealTouch_16 = self.qHadRealTouch -- 715
	local ____self_qHadGameplayTouch_17 = self.qHadGameplayTouch -- 716
	local ____self_qHadUiTouch_18 = self.qHadUiTouch -- 717
	local ____self_qAnyTapBegan_19 = self.qAnyTapBegan -- 718
	local ____self_qTouchActionSeq_20 = self.qTouchActionSeq -- 719
	local ____suppressSyntheticMouse_21 = suppressSyntheticMouse -- 720
	local ____self_stickMoveX_22 = self.stickMoveX -- 722
	local ____self_stickMoveY_23 = self.stickMoveY -- 723
	local ____temp_24 = self.jumpFingerId >= 0 -- 724
	local ____self_qJumpPressed_25 = self.qJumpPressed -- 725
	local ____self_crouchToggled_26 = self.crouchToggled -- 726
	local ____table_ctx_childMode_15 -- 727
	if self.ctx.childMode then -- 727
		____table_ctx_childMode_15 = self.slowToggled or self.stickSlow -- 727
	else -- 727
		____table_ctx_childMode_15 = self.coverToggled -- 727
	end -- 727
	local snap = { -- 714
		hadRealTouch = ____self_qHadRealTouch_16, -- 715
		hadGameplayTouch = ____self_qHadGameplayTouch_17, -- 716
		hadUiTouch = ____self_qHadUiTouch_18, -- 717
		anyTapBegan = ____self_qAnyTapBegan_19, -- 718
		touchActionSeq = ____self_qTouchActionSeq_20, -- 719
		suppressSyntheticMouse = ____suppressSyntheticMouse_21, -- 720
		mouseConsumedByOverlay = mouseConsumed, -- 721
		moveX = ____self_stickMoveX_22, -- 722
		moveY = ____self_stickMoveY_23, -- 723
		jumpHeld = ____temp_24, -- 724
		jumpPressed = ____self_qJumpPressed_25, -- 725
		crouchHeld = ____self_crouchToggled_26, -- 726
		coverHeld = ____table_ctx_childMode_15, -- 727
		interactHeld = self.interactFingerId >= 0 or cartHold, -- 728
		interactPressed = self.qInteractPressed, -- 729
		aimHeld = self.bottleFingerId >= 0, -- 730
		fireHeld = self.qFirePressed, -- 733
		firePressed = self.qFirePressed, -- 734
		flarePressed = self.qFlarePressed, -- 735
		pausePressed = self.qPausePressed, -- 736
		retryPressed = self.qRetryPressed, -- 737
		artifactPressed = self.qArtifactPressed, -- 738
		mutePressed = self.qMutePressed, -- 739
		fullscreenPressed = self.qFullscreenPressed, -- 740
		bottleCanceled = self.qBottleCanceled, -- 741
		navUp = self.qNavUp, -- 742
		navDown = self.qNavDown, -- 743
		navLeft = self.qNavLeft, -- 744
		navRight = self.qNavRight, -- 745
		navConfirm = self.qNavConfirm, -- 746
		navBack = self.qNavBack, -- 747
		hasAim = self.hasAim, -- 748
		aimX = self.aimX, -- 749
		aimY = self.aimY, -- 750
		uiHeld = self.uiHeld, -- 751
		uiPressed = self.uiPressedQueue, -- 752
		uiReleased = self.uiReleasedQueue, -- 753
		uiInside = self.uiHeld or self.uiPressedQueue or self.uiReleasedQueue, -- 754
		uiX = self.uiX, -- 755
		uiY = self.uiY, -- 756
		uiDx = uiDx, -- 757
		uiDy = uiDy, -- 758
		zoneTap = self.qZoneTap -- 759
	} -- 759
	self.qHadRealTouch = false -- 762
	self.qHadGameplayTouch = false -- 763
	self.qHadUiTouch = false -- 764
	self.qAnyTapBegan = false -- 765
	self.qTouchActionSeq = 0 -- 766
	self.qMouseConsumed = false -- 767
	self.qJumpPressed = false -- 768
	self.qInteractPressed = false -- 769
	self.qFirePressed = false -- 770
	self.qFlarePressed = false -- 771
	self.qPausePressed = false -- 772
	self.qRetryPressed = false -- 773
	self.qArtifactPressed = false -- 774
	self.qMutePressed = false -- 775
	self.qFullscreenPressed = false -- 776
	self.qBottleCanceled = false -- 777
	self.qNavUp = false -- 778
	self.qNavDown = false -- 779
	self.qNavLeft = false -- 780
	self.qNavRight = false -- 781
	self.qNavConfirm = false -- 782
	self.qNavBack = false -- 783
	self.qZoneTap = "" -- 784
	self.uiPressedQueue = false -- 785
	self.uiReleasedQueue = false -- 786
	return snap -- 787
end -- 704
function TouchRouter.prototype.mapReloadPadToStage(self, ovX, ovY) -- 790
	local pad = self.ctx.portraitReloadPad -- 791
	local vp = self.ctx.viewport -- 792
	if pad == nil then -- 792
		return {x = vp.stageW * 0.5, y = vp.stageH * 0.5} -- 794
	end -- 794
	local nx = (ovX - pad.cx) / math.max(1, pad.step) -- 796
	local ny = (ovY - pad.cy) / math.max(1, pad.step) -- 797
	local uiX = pad.wheelCx + nx * pad.wheelStep -- 798
	local uiY = pad.wheelCy - 6 + ny * pad.wheelStep -- 799
	return {x = uiX * vp.uiScale, y = uiY * vp.uiScale} -- 800
end -- 790
function TouchRouter.prototype.toOverlay(self, viewX, viewY) -- 803
	local sc = math.max(0.25, self.ctx.overlayScale) -- 804
	return {x = viewX / sc, y = viewY / sc} -- 805
end -- 803
function TouchRouter.prototype.hitTestRectZones(self, ovX, ovY) -- 808
	local pt = Vec2(ovX, ovY) -- 809
	local i = 0 -- 810
	do -- 810
		i = 0 -- 811
		while i < #self.ctx.rectZones do -- 811
			local z = self.ctx.rectZones[i + 1] -- 812
			if z.rect:containsPoint(pt) then -- 812
				return z -- 814
			end -- 814
			i = i + 1 -- 811
		end -- 811
	end -- 811
	return nil -- 817
end -- 808
function TouchRouter.prototype.hitTestButtons(self, ovX, ovY) -- 820
	local pt = Vec2(ovX, ovY) -- 821
	local best -- 822
	local bestDist = 1000000000 -- 823
	local i = 0 -- 824
	do -- 824
		i = 0 -- 825
		while i < #self.ctx.buttons do -- 825
			do -- 825
				local b = self.ctx.buttons[i + 1] -- 826
				if b.rect ~= nil then -- 826
					if b.rect:containsPoint(pt) then -- 826
						return b -- 829
					end -- 829
					goto __continue87 -- 831
				end -- 831
				local hitR = b.r * 1.12 -- 833
				local d = hypot(ovX - b.x, ovY - b.y) -- 834
				if d <= hitR and d < bestDist then -- 834
					bestDist = d -- 836
					best = b -- 837
				end -- 837
			end -- 837
			::__continue87:: -- 837
			i = i + 1 -- 825
		end -- 825
	end -- 825
	return best -- 840
end -- 820
function TouchRouter.prototype.handleTouchBegan(self, id, viewX, viewY, fromMouse) -- 843
	if fromMouse then -- 843
		if not self.enableMouseCompat or not self.ctx.allowMouseOnOverlay or not self.ctx.overlayActive then -- 843
			return -- 846
		end -- 846
		local vp = self.ctx.viewport -- 848
		local ov = self:toOverlay(viewX, viewY) -- 849
		local hitBtn = self:hitTestButtons(ov.x, ov.y) -- 850
		if hitBtn ~= nil then -- 850
			self.qMouseConsumed = true -- 852
			self.fingers[id] = { -- 853
				id = id, -- 854
				fromMouse = true, -- 855
				kind = "btn", -- 856
				btnId = hitBtn.id, -- 857
				startViewX = viewX, -- 858
				startViewY = viewY, -- 859
				curViewX = viewX, -- 860
				curViewY = viewY, -- 861
				startOvX = ov.x, -- 862
				startOvY = ov.y, -- 863
				curOvX = ov.x, -- 864
				curOvY = ov.y, -- 865
				movedDistOv = 0 -- 866
			} -- 866
			self:onButtonPressed( -- 868
				hitBtn, -- 868
				id, -- 868
				ov.x, -- 868
				ov.y, -- 868
				true -- 868
			) -- 868
			return -- 869
		end -- 869
		if self.enablePortrait and vp.isPortrait and self.ctx.gameplayActive and not self.ctx.modal and not self.ctx.cutsceneBlocking and viewY < vp.deckH and ov.x <= self.ctx.stickZoneMaxX and self.stickFingerId < 0 then -- 869
			self.qMouseConsumed = true -- 873
			self:startStick( -- 874
				id, -- 874
				viewX, -- 874
				viewY, -- 874
				ov.x, -- 874
				ov.y, -- 874
				true -- 874
			) -- 874
		end -- 874
		return -- 876
	end -- 876
	local vp = self.ctx.viewport -- 879
	local ov = self:toOverlay(viewX, viewY) -- 880
	local portrait = self.enablePortrait and vp.isPortrait -- 881
	if self.enableMouseCompat then -- 881
		self.lastRealTouchClock = self.clockSec -- 884
	end -- 884
	self.qHadRealTouch = true -- 886
	self.qAnyTapBegan = true -- 887
	self.qTouchActionSeq = nextInputEventSeq() -- 888
	if self.ctx.overlayActive then -- 888
		local btn = self:hitTestButtons(ov.x, ov.y) -- 891
		if btn ~= nil then -- 891
			if isInstantUiButton(btn.id) then -- 891
				self.qHadUiTouch = true -- 894
			else -- 894
				self.qHadGameplayTouch = true -- 896
			end -- 896
			self.fingers[id] = { -- 898
				id = id, -- 899
				fromMouse = false, -- 900
				kind = "btn", -- 901
				btnId = btn.id, -- 902
				startViewX = viewX, -- 903
				startViewY = viewY, -- 904
				curViewX = viewX, -- 905
				curViewY = viewY, -- 906
				startOvX = ov.x, -- 907
				startOvY = ov.y, -- 908
				curOvX = ov.x, -- 909
				curOvY = ov.y, -- 910
				movedDistOv = 0 -- 911
			} -- 911
			self:onButtonPressed( -- 913
				btn, -- 913
				id, -- 913
				ov.x, -- 913
				ov.y, -- 913
				false -- 913
			) -- 913
			return -- 914
		end -- 914
	end -- 914
	local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = viewX >= 0 and viewX <= vp.stageW and viewY >= 0 and viewY <= vp.stageH}) -- 918
	if self.ctx.gameplayActive and #self.ctx.rectZones > 0 then -- 918
		local zone = self:hitTestRectZones(ov.x, ov.y) -- 922
		if zone ~= nil then -- 922
			self.qHadUiTouch = true -- 924
			self.fingers[id] = { -- 925
				id = id, -- 926
				fromMouse = false, -- 927
				kind = "zone", -- 928
				zoneId = zone.id, -- 929
				startViewX = viewX, -- 930
				startViewY = viewY, -- 931
				curViewX = viewX, -- 932
				curViewY = viewY, -- 933
				startOvX = ov.x, -- 934
				startOvY = ov.y, -- 935
				curOvX = ov.x, -- 936
				curOvY = ov.y, -- 937
				movedDistOv = 0 -- 938
			} -- 938
			if zone.id == "pause" then -- 938
				self.qPausePressed = true -- 941
				self:vibrate(0.015) -- 942
			elseif zone.id == "retry" then -- 942
				self.qRetryPressed = true -- 944
				self:vibrate(0.015) -- 945
			elseif zone.id == "worldPrompt" then -- 945
				self:triggerInteractAction(id) -- 947
			else -- 947
				self.qZoneTap = zone.id -- 949
				self:vibrate(0.015) -- 950
			end -- 950
			return -- 952
		end -- 952
	end -- 952
	if self.ctx.modal or not self.ctx.gameplayActive then -- 952
		self.qHadUiTouch = true -- 959
		local ____portrait_27 -- 960
		if portrait then -- 960
			____portrait_27 = self.ctx.portraitReloadPad -- 960
		else -- 960
			____portrait_27 = nil -- 960
		end -- 960
		local rPad = ____portrait_27 -- 960
		local inReloadPad = rPad ~= nil and rPad.rect:containsPoint(Vec2(ov.x, ov.y)) -- 961
		if self.modalFingerId < 0 and (not portrait or stage.inside or inReloadPad) then -- 961
			local mapped = inReloadPad and self:mapReloadPadToStage(ov.x, ov.y) or ({x = stage.x, y = stage.y}) -- 963
			self.modalFingerId = id -- 964
			self.uiX = mapped.x -- 965
			self.uiY = mapped.y -- 966
			self.uiPrevX = mapped.x -- 967
			self.uiPrevY = mapped.y -- 968
			self.uiHeld = true -- 969
			self.uiPressedQueue = true -- 970
			self.fingers[id] = { -- 971
				id = id, -- 972
				fromMouse = false, -- 973
				kind = "modal", -- 974
				startViewX = viewX, -- 975
				startViewY = viewY, -- 976
				curViewX = viewX, -- 977
				curViewY = viewY, -- 978
				startOvX = ov.x, -- 979
				startOvY = ov.y, -- 980
				curOvX = ov.x, -- 981
				curOvY = ov.y, -- 982
				movedDistOv = 0, -- 983
				mappedReloadPad = inReloadPad -- 984
			} -- 984
		end -- 984
		return -- 987
	end -- 987
	if self.ctx.cutsceneBlocking then -- 987
		self.qHadUiTouch = true -- 992
		if self.ctx.inTowerEnd then -- 992
			self.qInteractPressed = true -- 994
			self:vibrate(0.015) -- 995
		end -- 995
		return -- 997
	end -- 997
	if not self.ctx.overlayActive then -- 997
		if self.ctx.allowAutoGameplayTouch then -- 997
			self.qHadGameplayTouch = true -- 1003
		end -- 1003
		return -- 1005
	end -- 1005
	self.qHadGameplayTouch = true -- 1007
	local ____portrait_28 -- 1009
	if portrait then -- 1009
		____portrait_28 = viewY < vp.deckH and ov.x <= self.ctx.stickZoneMaxX -- 1010
	else -- 1010
		____portrait_28 = ov.x <= self.ctx.stickZoneMaxX and ov.y <= self.ctx.stickZoneMaxY -- 1011
	end -- 1011
	local inStickZone = ____portrait_28 -- 1009
	if self.stickFingerId < 0 and inStickZone then -- 1009
		self:startStick( -- 1013
			id, -- 1013
			viewX, -- 1013
			viewY, -- 1013
			ov.x, -- 1013
			ov.y, -- 1013
			false -- 1013
		) -- 1013
		return -- 1014
	end -- 1014
	local ovH = vp.fullH / math.max(0.25, self.ctx.overlayScale) -- 1017
	local allowStageShoot = stage.inside and (portrait or ov.y <= ovH - 84) -- 1018
	if self.ctx.canBottleAim and self.bottleFingerId < 0 and allowStageShoot then -- 1018
		self.bottleFingerId = id -- 1022
		self.bottleFromDeckButton = false -- 1023
		self.bottleOriginOvX = ov.x -- 1024
		self.bottleOriginOvY = ov.y -- 1025
		self.bottleCancelHover = false -- 1026
		self.bottleFingerOvX = ov.x -- 1027
		self.bottleFingerOvY = ov.y -- 1028
		self.aimX = clamp( -- 1029
			stage.x, -- 1029
			16, -- 1029
			math.max(32, vp.stageW - 16) -- 1029
		) -- 1029
		self.aimY = clamp( -- 1030
			stage.y + BOTTLE_AIM_Y_OFFSET_UI * vp.uiScale, -- 1030
			16, -- 1030
			math.max(32, vp.stageH - 20) -- 1030
		) -- 1030
		self.hasAim = true -- 1031
		self:vibrate(0.014) -- 1032
		self.fingers[id] = { -- 1033
			id = id, -- 1034
			fromMouse = false, -- 1035
			kind = "btn", -- 1036
			btnId = "bottle", -- 1037
			startViewX = viewX, -- 1038
			startViewY = viewY, -- 1039
			curViewX = viewX, -- 1040
			curViewY = viewY, -- 1041
			startOvX = ov.x, -- 1042
			startOvY = ov.y, -- 1043
			curOvX = ov.x, -- 1044
			curOvY = ov.y, -- 1045
			movedDistOv = 0 -- 1046
		} -- 1046
		return -- 1048
	end -- 1048
	if self.ctx.canShoot and self.aimCanvasFingerId < 0 and allowStageShoot then -- 1048
		self.aimCanvasFingerId = id -- 1053
		self.aimCanvasCancelHover = false -- 1054
		local assisted = snapPointAim( -- 1055
			stage.x, -- 1056
			stage.y, -- 1057
			self.ctx.enemyTargets, -- 1058
			44 * vp.uiScale, -- 1059
			self.settings.aimAssist -- 1060
		) -- 1060
		self.aimX = assisted.x -- 1062
		self.aimY = assisted.y -- 1063
		self.hasAim = true -- 1064
		self.fingers[id] = { -- 1065
			id = id, -- 1066
			fromMouse = false, -- 1067
			kind = "aim_canvas", -- 1068
			startViewX = viewX, -- 1069
			startViewY = viewY, -- 1070
			curViewX = viewX, -- 1071
			curViewY = viewY, -- 1072
			startOvX = ov.x, -- 1073
			startOvY = ov.y, -- 1074
			curOvX = ov.x, -- 1075
			curOvY = ov.y, -- 1076
			movedDistOv = 0 -- 1077
		} -- 1077
	end -- 1077
end -- 843
function TouchRouter.prototype.startStick(self, id, viewX, viewY, ovX, ovY, fromMouse) -- 1082
	local vp = self.ctx.viewport -- 1090
	local r = self.ctx.stickMaxR -- 1091
	local safeL = vp.safe.left / math.max(0.25, self.ctx.overlayScale) -- 1092
	local safeB = vp.safe.bottom / math.max(0.25, self.ctx.overlayScale) -- 1093
	local ox = self.ctx.stickDefaultX -- 1094
	local oy = self.ctx.stickDefaultY -- 1095
	if not self.ctx.stickFixedOrigin then -- 1095
		ox = clamp( -- 1097
			ovX, -- 1097
			safeL + r + 14, -- 1097
			math.max(safeL + r + 14, self.ctx.stickZoneMaxX - 18) -- 1097
		) -- 1097
		oy = clamp( -- 1098
			ovY, -- 1098
			safeB + r + 14, -- 1098
			math.max(safeB + r + 14, self.ctx.stickZoneMaxY - r * 0.6) -- 1098
		) -- 1098
	else -- 1098
		local softSpan = math.min(26, r * 0.45) -- 1101
		ox = clamp( -- 1102
			ovX, -- 1102
			math.max(safeL + r * 0.72, self.ctx.stickDefaultX - softSpan), -- 1102
			math.min(self.ctx.stickZoneMaxX - r * 0.6, self.ctx.stickDefaultX + softSpan) -- 1102
		) -- 1102
		oy = clamp( -- 1103
			ovY, -- 1103
			math.max(safeB + r * 0.72, self.ctx.stickDefaultY - softSpan), -- 1103
			math.min(self.ctx.stickZoneMaxY - r * 0.5, self.ctx.stickDefaultY + softSpan) -- 1103
		) -- 1103
	end -- 1103
	self.stickFingerId = id -- 1105
	self.stickOriginX = ox -- 1106
	self.stickOriginY = oy -- 1107
	self.stickKnobX = ovX -- 1108
	self.stickKnobY = ovY -- 1109
	self.fingers[id] = { -- 1110
		id = id, -- 1111
		fromMouse = fromMouse, -- 1112
		kind = "stick", -- 1113
		startViewX = viewX, -- 1114
		startViewY = viewY, -- 1115
		curViewX = viewX, -- 1116
		curViewY = viewY, -- 1117
		startOvX = ovX, -- 1118
		startOvY = ovY, -- 1119
		curOvX = ovX, -- 1120
		curOvY = ovY, -- 1121
		movedDistOv = 0 -- 1122
	} -- 1122
	self:updateStickFromOverlay(ovX, ovY) -- 1124
end -- 1082
function TouchRouter.prototype.triggerInteractAction(self, id) -- 1127
	if self.ctx.cartNearby then -- 1127
		if self.cartGripLatched or self.ctx.cartGripping then -- 1127
			self.cartGripLatched = false -- 1130
			self.cartGripSeenActive = false -- 1131
			if self.ctx.cartUsesToggle then -- 1131
				self.qInteractPressed = true -- 1133
			end -- 1133
		else -- 1133
			self.cartGripLatched = true -- 1136
			self.cartGripSeenActive = false -- 1137
			self.qInteractPressed = true -- 1138
		end -- 1138
		self:vibrate(0.018) -- 1140
		return -- 1141
	end -- 1141
	self.interactFingerId = id -- 1143
	self.qInteractPressed = true -- 1144
	self:vibrate(0.015) -- 1145
end -- 1127
function TouchRouter.prototype.onButtonPressed(self, btn, id, ovX, ovY, fromMouse) -- 1148
	local vp = self.ctx.viewport -- 1155
	if btn.id == "interact" then -- 1155
		self:triggerInteractAction(id) -- 1157
	elseif btn.id == "jump" then -- 1157
		if self.ctx.childMode and self.ctx.inLowArch then -- 1157
			return -- 1161
		end -- 1161
		if self.ctx.childMode and self.crouchToggled then -- 1161
			self.crouchToggled = false -- 1164
		end -- 1164
		self.jumpFingerId = id -- 1166
		self.qJumpPressed = true -- 1167
		if not fromMouse then -- 1167
			self:vibrate(0.014) -- 1168
		end -- 1168
	elseif btn.id == "cover" then -- 1168
		if self.ctx.childMode then -- 1168
			self.slowToggled = not self.slowToggled -- 1171
		else -- 1171
			self.coverToggled = not self.coverToggled -- 1173
			self.coverNearSeen = self.ctx.coverNear -- 1174
		end -- 1174
		if not fromMouse then -- 1174
			self:vibrate(0.012) -- 1176
		end -- 1176
	elseif btn.id == "crouch" then -- 1176
		self.crouchToggled = not self.crouchToggled -- 1178
		if not fromMouse then -- 1178
			self:vibrate(0.012) -- 1179
		end -- 1179
	elseif btn.id == "artifact" then -- 1179
		self.qArtifactPressed = true -- 1181
		if not fromMouse then -- 1181
			self:vibrate(0.02) -- 1182
		end -- 1182
	elseif btn.id == "flare" then -- 1182
		self.qFlarePressed = true -- 1184
		if not fromMouse then -- 1184
			self:vibrate(0.018) -- 1185
		end -- 1185
	elseif btn.id == "pause" then -- 1185
		self.qPausePressed = true -- 1187
		if not fromMouse then -- 1187
			self:vibrate(0.014) -- 1188
		end -- 1188
	elseif btn.id == "retry" then -- 1188
		self.qRetryPressed = true -- 1190
		if not fromMouse then -- 1190
			self:vibrate(0.016) -- 1191
		end -- 1191
	elseif btn.id == "mute" then -- 1191
		self.qMutePressed = true -- 1193
	elseif btn.id == "fullscreen" then -- 1193
		self.qFullscreenPressed = true -- 1195
	elseif btn.id == "nav_up" then -- 1195
		self.qNavUp = true -- 1197
	elseif btn.id == "nav_down" then -- 1197
		self.qNavDown = true -- 1199
	elseif btn.id == "nav_left" then -- 1199
		self.qNavLeft = true -- 1201
	elseif btn.id == "nav_right" then -- 1201
		self.qNavRight = true -- 1203
	elseif btn.id == "nav_confirm" then -- 1203
		self.qNavConfirm = true -- 1205
	elseif btn.id == "nav_back" then -- 1205
		self.qNavBack = true -- 1207
	elseif btn.id == "fire" then -- 1207
		self.fireFingerId = id -- 1209
		self.fireStickDragging = false -- 1210
		self.fireOriginX = btn.x -- 1211
		self.fireOriginY = btn.y -- 1212
		self.fireKnobX = btn.x -- 1213
		self.fireKnobY = btn.y -- 1214
		local smart = pickSmartFireTarget( -- 1215
			self.ctx.playerScreenX, -- 1216
			self.ctx.playerScreenY, -- 1217
			self.stickMoveX < 0 and -1 or (self.stickMoveX > 0 and 1 or self.ctx.playerFacing), -- 1218
			vp.stageW, -- 1219
			vp.stageH, -- 1220
			vp.uiScale, -- 1221
			self.ctx.enemyTargets, -- 1222
			self.settings.aimAssist, -- 1223
			self.hasAim and ({x = self.aimX, y = self.aimY}) or nil -- 1224
		) -- 1224
		self.aimX = smart.x -- 1226
		self.aimY = smart.y -- 1227
		self.hasAim = true -- 1228
		if not fromMouse then -- 1228
			self:vibrate(0.012) -- 1229
		end -- 1229
	elseif btn.id == "bottle" then -- 1229
		self.bottleFingerId = id -- 1231
		self.bottleFromDeckButton = self.enablePortrait and vp.isPortrait -- 1232
		self.bottleOriginOvX = btn.x -- 1233
		self.bottleOriginOvY = btn.y -- 1234
		self.bottleCancelHover = false -- 1235
		self.bottleFingerOvX = ovX -- 1236
		self.bottleFingerOvY = ovY -- 1237
		local dir = self.ctx.playerFacing < 0 and -1 or 1 -- 1238
		self.aimX = clamp( -- 1239
			self.ctx.playerScreenX + dir * 180 * vp.uiScale, -- 1239
			24, -- 1239
			math.max(48, vp.stageW - 24) -- 1239
		) -- 1239
		self.aimY = clamp( -- 1240
			self.ctx.playerScreenY - 18 * vp.uiScale, -- 1240
			20, -- 1240
			math.max(40, vp.stageH - 48) -- 1240
		) -- 1240
		self.hasAim = true -- 1241
		if not fromMouse then -- 1241
			self:vibrate(0.015) -- 1242
		end -- 1242
	end -- 1242
end -- 1148
function TouchRouter.prototype.updateStickFromOverlay(self, ovX, ovY) -- 1246
	local maxR = math.max(24, self.ctx.stickMaxR) -- 1247
	local dead = maxR * STICK_DEAD_RATIO -- 1248
	local dx = ovX - self.stickOriginX -- 1249
	local dy = ovY - self.stickOriginY -- 1250
	local dist = hypot(dx, dy) -- 1251
	if not self.ctx.stickFixedOrigin and dist > maxR * 1.12 then -- 1251
		local vp = self.ctx.viewport -- 1255
		local safeL = vp.safe.left / math.max(0.25, self.ctx.overlayScale) -- 1256
		local safeB = vp.safe.bottom / math.max(0.25, self.ctx.overlayScale) -- 1257
		local pull = dist - maxR * 1.12 -- 1258
		local nxDir = dx / dist -- 1259
		local nyDir = dy / dist -- 1260
		self.stickOriginX = clamp( -- 1261
			self.stickOriginX + nxDir * pull, -- 1262
			safeL + maxR * 0.72, -- 1263
			math.max(safeL + maxR * 0.72, self.ctx.stickZoneMaxX - 18) -- 1264
		) -- 1264
		self.stickOriginY = clamp( -- 1266
			self.stickOriginY + nyDir * pull, -- 1267
			safeB + maxR * 0.72, -- 1268
			math.max(safeB + maxR * 0.72, self.ctx.stickZoneMaxY - maxR * 0.5) -- 1269
		) -- 1269
		dx = ovX - self.stickOriginX -- 1271
		dy = ovY - self.stickOriginY -- 1272
		dist = hypot(dx, dy) -- 1273
	end -- 1273
	if dist <= 0.001 then -- 1273
		self.stickKnobX = self.stickOriginX -- 1277
		self.stickKnobY = self.stickOriginY -- 1278
		self.stickMoveX = 0 -- 1279
		self.stickMoveY = 0 -- 1280
		self.stickSlow = false -- 1281
		return -- 1282
	end -- 1282
	local clamped = math.min(dist, maxR) -- 1284
	self.stickKnobX = self.stickOriginX + dx / dist * clamped -- 1285
	self.stickKnobY = self.stickOriginY + dy / dist * clamped -- 1286
	if dist < dead then -- 1286
		self.stickMoveX = 0 -- 1289
		self.stickMoveY = 0 -- 1290
		self.stickSlow = false -- 1291
		return -- 1292
	end -- 1292
	local nx = dx / dist * (clamped / maxR) -- 1294
	local ny = dy / dist * (clamped / maxR) -- 1295
	local absNx = math.abs(nx) -- 1296
	local absNy = math.abs(ny) -- 1297
	self.stickMoveX = absNx >= 0.22 and (nx > 0 and 1 or -1) or 0 -- 1299
	if self.ctx.allowDepth then -- 1299
		if absNx < 0.22 then -- 1299
			self.stickMoveY = absNy >= 0.3 and (ny > 0 and -1 or 1) or 0 -- 1303
		else -- 1303
			local ratio = absNy / absNx -- 1305
			if self.stickMoveY ~= 0 then -- 1305
				self.stickMoveY = absNy >= 0.34 and ratio >= 0.48 and (ny > 0 and -1 or 1) or 0 -- 1307
			else -- 1307
				self.stickMoveY = absNy >= 0.44 and ratio >= 0.62 and (ny > 0 and -1 or 1) or 0 -- 1309
			end -- 1309
		end -- 1309
	else -- 1309
		self.stickMoveY = 0 -- 1313
	end -- 1313
	local movingAny = self.stickMoveX ~= 0 or self.stickMoveY ~= 0 -- 1316
	self.stickSlow = self.ctx.childMode and movingAny and clamped < maxR * 0.64 -- 1317
end -- 1246
function TouchRouter.prototype.handleTouchMoved(self, id, viewX, viewY, fromMouse) -- 1320
	local f = self.fingers[id] -- 1321
	if f == nil then -- 1321
		return -- 1323
	end -- 1323
	if self.enableMouseCompat then -- 1323
		if not fromMouse then -- 1323
			self.lastRealTouchClock = self.clockSec -- 1327
		else -- 1327
			self.qMouseConsumed = true -- 1329
		end -- 1329
	end -- 1329
	local vp = self.ctx.viewport -- 1332
	local portrait = self.enablePortrait and vp.isPortrait -- 1333
	local ov = self:toOverlay(viewX, viewY) -- 1334
	f.movedDistOv = f.movedDistOv + hypot(ov.x - f.curOvX, ov.y - f.curOvY) -- 1335
	f.curViewX = viewX -- 1336
	f.curViewY = viewY -- 1337
	f.curOvX = ov.x -- 1338
	f.curOvY = ov.y -- 1339
	if f.kind == "modal" and self.modalFingerId == id then -- 1339
		if f.mappedReloadPad == true then -- 1339
			local mapped = self:mapReloadPadToStage(ov.x, ov.y) -- 1343
			self.uiX = mapped.x -- 1344
			self.uiY = mapped.y -- 1345
		else -- 1345
			local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1347
			self.uiX = stage.x -- 1348
			self.uiY = stage.y -- 1349
		end -- 1349
		return -- 1351
	end -- 1351
	if f.kind == "stick" and self.stickFingerId == id then -- 1351
		self:updateStickFromOverlay(ov.x, ov.y) -- 1355
		return -- 1356
	end -- 1356
	if f.kind == "aim_canvas" and self.aimCanvasFingerId == id then -- 1356
		local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1360
		local cancel = self.ctx.fireCancelCenter or self.ctx.bottleCancelCenter -- 1361
		local inCancelRing = f.movedDistOv >= 10 and hypot(ov.x - cancel.x, ov.y - cancel.y) <= cancel.r -- 1362
		self.aimCanvasCancelHover = inCancelRing or portrait and not stage.inside -- 1363
		if not self.aimCanvasCancelHover then -- 1363
			local assisted = snapPointAim( -- 1365
				clamp( -- 1366
					stage.x, -- 1366
					8, -- 1366
					math.max(16, vp.stageW - 8) -- 1366
				), -- 1366
				clamp( -- 1367
					stage.y, -- 1367
					8, -- 1367
					math.max(16, vp.stageH - 8) -- 1367
				), -- 1367
				self.ctx.enemyTargets, -- 1368
				38 * vp.uiScale, -- 1369
				self.settings.aimAssist -- 1370
			) -- 1370
			self.aimX = assisted.x -- 1372
			self.aimY = assisted.y -- 1373
			self.hasAim = true -- 1374
		end -- 1374
		return -- 1376
	end -- 1376
	if f.kind == "btn" and f.btnId == "fire" and self.fireFingerId == id then -- 1376
		local maxR = FIRE_STICK_MAX_R_OV * self.settings.touchScale -- 1380
		local dx = ov.x - self.fireOriginX -- 1381
		local dy = ov.y - self.fireOriginY -- 1382
		local dist = hypot(dx, dy) -- 1383
		local clamped = math.min(dist, maxR) -- 1384
		self.fireKnobX = dist > 0.001 and self.fireOriginX + dx / dist * clamped or self.fireOriginX -- 1385
		self.fireKnobY = dist > 0.001 and self.fireOriginY + dy / dist * clamped or self.fireOriginY -- 1386
		if dist >= FIRE_STICK_DRAG_THRESHOLD_OV * self.settings.touchScale then -- 1386
			self.fireStickDragging = true -- 1388
			f.firedOnDrag = true -- 1389
			local cancel = self.ctx.fireCancelCenter or self.ctx.bottleCancelCenter -- 1390
			self.fireCancelHover = hypot(ov.x - cancel.x, ov.y - cancel.y) <= cancel.r -- 1391
			if not self.fireCancelHover then -- 1391
				local pt = snapConeAim( -- 1393
					self.ctx.playerScreenX, -- 1394
					self.ctx.playerScreenY, -- 1395
					dx / dist, -- 1396
					dy / dist, -- 1397
					260 * vp.uiScale, -- 1398
					vp.stageW, -- 1399
					vp.stageH, -- 1400
					self.ctx.enemyTargets, -- 1401
					self.settings.aimAssist -- 1402
				) -- 1402
				self.aimX = pt.x -- 1404
				self.aimY = pt.y -- 1405
				self.hasAim = true -- 1406
			end -- 1406
		else -- 1406
			self.fireCancelHover = false -- 1409
		end -- 1409
		return -- 1411
	end -- 1411
	if f.kind == "btn" and f.btnId == "bottle" and self.bottleFingerId == id then -- 1411
		self.bottleFingerOvX = ov.x -- 1415
		self.bottleFingerOvY = ov.y -- 1416
		local cancel = self.ctx.bottleCancelCenter -- 1417
		local dCancel = hypot(ov.x - cancel.x, ov.y - cancel.y) -- 1418
		self.bottleCancelHover = dCancel <= cancel.r -- 1419
		if not self.bottleCancelHover then -- 1419
			local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1421
			if portrait and self.bottleFromDeckButton then -- 1421
				local dx = ov.x - self.bottleOriginOvX -- 1425
				local dy = ov.y - self.bottleOriginOvY -- 1426
				local dir = self.ctx.playerFacing < 0 and -1 or 1 -- 1427
				local baseForward = dir * math.min(180 * vp.uiScale, vp.stageW * 0.28) -- 1428
				self.aimX = clamp( -- 1429
					self.ctx.playerScreenX + baseForward + dx * 2.2, -- 1429
					16, -- 1429
					math.max(32, vp.stageW - 16) -- 1429
				) -- 1429
				self.aimY = clamp( -- 1430
					self.ctx.playerScreenY + dy * 1.4, -- 1430
					16, -- 1430
					math.max(32, vp.stageH - 16) -- 1430
				) -- 1430
			else -- 1430
				self.aimX = clamp( -- 1432
					stage.x, -- 1432
					16, -- 1432
					math.max(32, vp.stageW - 16) -- 1432
				) -- 1432
				self.aimY = clamp( -- 1433
					stage.y + BOTTLE_AIM_Y_OFFSET_UI * vp.uiScale, -- 1433
					16, -- 1433
					math.max(32, vp.stageH - 20) -- 1433
				) -- 1433
			end -- 1433
			self.hasAim = true -- 1435
		end -- 1435
	end -- 1435
end -- 1320
function TouchRouter.prototype.handleTouchEnded(self, id, viewX, viewY, fromMouse) -- 1440
	local f = self.fingers[id] -- 1441
	if f == nil then -- 1441
		return -- 1443
	end -- 1443
	if self.enableMouseCompat then -- 1443
		if not fromMouse then -- 1443
			self.lastRealTouchClock = self.clockSec -- 1447
		else -- 1447
			self.qMouseConsumed = true -- 1449
		end -- 1449
	end -- 1449
	local vp = self.ctx.viewport -- 1452
	local portrait = self.enablePortrait and vp.isPortrait -- 1453
	local ov = self:toOverlay(viewX, viewY) -- 1454
	if f.kind == "modal" and self.modalFingerId == id then -- 1454
		if f.mappedReloadPad == true then -- 1454
			local mapped = self:mapReloadPadToStage(ov.x, ov.y) -- 1457
			self.uiX = mapped.x -- 1458
			self.uiY = mapped.y -- 1459
		else -- 1459
			local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1461
			self.uiX = stage.x -- 1462
			self.uiY = stage.y -- 1463
		end -- 1463
		self.uiHeld = false -- 1465
		self.uiReleasedQueue = true -- 1466
		self.modalFingerId = -1 -- 1467
		__TS__Delete(self.fingers, id) -- 1468
		return -- 1469
	end -- 1469
	if f.kind == "aim_canvas" and self.aimCanvasFingerId == id then -- 1469
		if self.ctx.canShoot and not self.aimCanvasCancelHover then -- 1469
			self.qFirePressed = true -- 1474
			if not fromMouse then -- 1474
				self:vibrate(0.016) -- 1475
			end -- 1475
		elseif self.aimCanvasCancelHover and not fromMouse then -- 1475
			self:vibrate(0.01) -- 1477
		end -- 1477
	elseif f.kind == "btn" and f.btnId == "fire" and self.fireFingerId == id then -- 1477
		if self.ctx.canShoot and not self.fireCancelHover then -- 1477
			self.qFirePressed = true -- 1481
			if not fromMouse then -- 1481
				self:vibrate(0.016) -- 1482
			end -- 1482
		elseif self.fireCancelHover and not fromMouse then -- 1482
			self:vibrate(0.01) -- 1484
		end -- 1484
	elseif f.kind == "btn" and f.btnId == "bottle" and self.bottleFingerId == id then -- 1484
		local cancel = self.ctx.bottleCancelCenter -- 1487
		local dCancel = hypot(ov.x - cancel.x, ov.y - cancel.y) -- 1488
		if dCancel <= cancel.r then -- 1488
			self.qBottleCanceled = true -- 1490
			if not fromMouse then -- 1490
				self:vibrate(0.012) -- 1491
			end -- 1491
		end -- 1491
	end -- 1491
	self:releaseFingerById(id) -- 1495
end -- 1440
return ____exports -- 1440
