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
local STICK_DEAD_RATIO = 0.18 -- 214
local FIRE_STICK_DRAG_THRESHOLD_OV = 16 -- 215
local FIRE_STICK_MAX_R_OV = 54 -- 216
local BOTTLE_AIM_Y_OFFSET_UI = 52 -- 217
local SYNTHETIC_MOUSE_COOLDOWN_SEC = 0.25 -- 218
local function clamp(v, lo, hi) -- 220
	return v < lo and lo or (v > hi and hi or v) -- 221
end -- 220
local function hypot(dx, dy) -- 224
	return math.sqrt(dx * dx + dy * dy) -- 225
end -- 224
local function isInstantUiButton(id) -- 228
	return id == "pause" or id == "retry" or id == "mute" or id == "fullscreen" or id == "nav_up" or id == "nav_down" or id == "nav_left" or id == "nav_right" or id == "nav_confirm" or id == "nav_back" -- 229
end -- 228
____exports.TouchRouter = __TS__Class() -- 241
local TouchRouter = ____exports.TouchRouter -- 241
TouchRouter.name = "TouchRouter" -- 241
function TouchRouter.prototype.____constructor(self, sharedSettings, opts) -- 354
	self.fingers = {} -- 246
	self.ctx = { -- 248
		viewport = computeLandscapeSafeViewport(1280, 720), -- 249
		overlayScale = 1, -- 250
		overlayActive = false, -- 251
		allowAutoGameplayTouch = true, -- 252
		allowMouseOnOverlay = false, -- 253
		modal = true, -- 254
		gameplayActive = false, -- 255
		cutsceneBlocking = false, -- 256
		childMode = false, -- 257
		allowDepth = false, -- 258
		canShoot = false, -- 259
		canBottleAim = false, -- 260
		cartNearby = false, -- 261
		cartGripping = false, -- 262
		cartUsesToggle = false, -- 263
		coverNear = false, -- 264
		playerRolling = false, -- 265
		inLowArch = false, -- 266
		inTowerEnd = false, -- 267
		playerFacing = 1, -- 268
		playerScreenX = 640, -- 269
		playerScreenY = 240, -- 270
		enemyTargets = {}, -- 271
		stickZoneMaxX = 560, -- 272
		stickZoneMaxY = 600, -- 273
		stickDefaultX = 148, -- 274
		stickDefaultY = 144, -- 275
		stickMaxR = 64, -- 276
		stickFixedOrigin = false, -- 277
		buttons = {}, -- 278
		rectZones = {}, -- 279
		bottleCancelCenter = {x = 1120, y = 120, r = 44} -- 280
	} -- 280
	self.stickFingerId = -1 -- 283
	self.stickOriginX = 148 -- 284
	self.stickOriginY = 144 -- 285
	self.stickKnobX = 148 -- 286
	self.stickKnobY = 144 -- 287
	self.stickMoveX = 0 -- 288
	self.stickMoveY = 0 -- 289
	self.stickSlow = false -- 290
	self.coverToggled = false -- 292
	self.crouchToggled = false -- 293
	self.slowToggled = false -- 294
	self.cartGripLatched = false -- 295
	self.cartGripSeenActive = false -- 296
	self.coverNearSeen = false -- 297
	self.interactFingerId = -1 -- 299
	self.jumpFingerId = -1 -- 300
	self.fireFingerId = -1 -- 301
	self.fireStickDragging = false -- 302
	self.fireOriginX = 1110 -- 303
	self.fireOriginY = 154 -- 304
	self.fireKnobX = 1110 -- 305
	self.fireKnobY = 154 -- 306
	self.bottleFingerId = -1 -- 307
	self.bottleOriginOvX = 0 -- 308
	self.bottleOriginOvY = 0 -- 309
	self.bottleCancelHover = false -- 310
	self.bottleFingerOvX = 0 -- 311
	self.bottleFingerOvY = 0 -- 312
	self.aimCanvasFingerId = -1 -- 313
	self.modalFingerId = -1 -- 315
	self.uiX = 0 -- 316
	self.uiY = 0 -- 317
	self.uiPrevX = 0 -- 318
	self.uiPrevY = 0 -- 319
	self.uiHeld = false -- 320
	self.uiPressedQueue = false -- 321
	self.uiReleasedQueue = false -- 322
	self.hasAim = false -- 324
	self.aimX = 640 -- 325
	self.aimY = 300 -- 326
	self.qHadRealTouch = false -- 328
	self.qHadGameplayTouch = false -- 329
	self.qHadUiTouch = false -- 330
	self.qAnyTapBegan = false -- 331
	self.qMouseConsumed = false -- 332
	self.qJumpPressed = false -- 333
	self.qInteractPressed = false -- 334
	self.qFirePressed = false -- 335
	self.qFlarePressed = false -- 336
	self.qPausePressed = false -- 337
	self.qRetryPressed = false -- 338
	self.qArtifactPressed = false -- 339
	self.qMutePressed = false -- 340
	self.qFullscreenPressed = false -- 341
	self.qBottleCanceled = false -- 342
	self.qNavUp = false -- 343
	self.qNavDown = false -- 344
	self.qNavLeft = false -- 345
	self.qNavRight = false -- 346
	self.qNavConfirm = false -- 347
	self.qNavBack = false -- 348
	self.qZoneTap = "" -- 349
	self.clockSec = 10 -- 351
	self.lastRealTouchClock = -10 -- 352
	self.settings = sharedSettings ~= nil and sharedSettings or defaultControlSettings() -- 355
	self.enableMouseCompat = (opts and opts.enableMouseCompat) == true -- 356
	self.enablePortrait = (opts and opts.enablePortrait) ~= false -- 357
end -- 354
function TouchRouter.prototype.attach(self, parent) -- 360
	if self.listenerNode ~= nil then -- 360
		return -- 362
	end -- 362
	local n = Node() -- 364
	n.size = Size(0, 0) -- 365
	n.position = Vec2(0, 0) -- 366
	n.order = 120 -- 367
	n.swallowTouches = false -- 368
	n.touchEnabled = true -- 369
	n:onTapBegan(function(touch) -- 370
		local loc = touch.viewLocation -- 371
		self:handleTouchBegan(touch.id, loc.x, loc.y, touch.fromMouse) -- 372
	end) -- 370
	n:onTapMoved(function(touch) -- 374
		local loc = touch.viewLocation -- 375
		self:handleTouchMoved(touch.id, loc.x, loc.y, touch.fromMouse) -- 376
	end) -- 374
	n:onTapEnded(function(touch) -- 378
		local loc = touch.viewLocation -- 379
		self:handleTouchEnded(touch.id, loc.x, loc.y, touch.fromMouse) -- 380
	end) -- 378
	n:addTo(parent) -- 382
	self.listenerNode = n -- 383
end -- 360
function TouchRouter.prototype.injectTouch(self, phase, id, viewX, viewY, fromMouse) -- 386
	if fromMouse == nil then -- 386
		fromMouse = false -- 391
	end -- 391
	if phase == "began" then -- 391
		self:handleTouchBegan(id, viewX, viewY, fromMouse) -- 394
	elseif phase == "moved" then -- 394
		self:handleTouchMoved(id, viewX, viewY, fromMouse) -- 396
	else -- 396
		self:handleTouchEnded(id, viewX, viewY, fromMouse) -- 398
	end -- 398
end -- 386
function TouchRouter.prototype.cycleOpacity(self) -- 402
	self.settings.touchOpacity = nextStepValue(self.settings.touchOpacity, TOUCH_OPACITY_STEPS, 1) -- 403
	saveControlSettings(self.settings) -- 404
	return self.settings.touchOpacity -- 405
end -- 402
function TouchRouter.prototype.cycleScale(self) -- 408
	self.settings.touchScale = nextStepValue(self.settings.touchScale, TOUCH_SCALE_STEPS, 1) -- 409
	saveControlSettings(self.settings) -- 410
	return self.settings.touchScale -- 411
end -- 408
function TouchRouter.prototype.toggleAimAssist(self) -- 414
	self.settings.aimAssist = not self.settings.aimAssist -- 415
	saveControlSettings(self.settings) -- 416
	return self.settings.aimAssist -- 417
end -- 414
function TouchRouter.prototype.toggleHaptics(self) -- 420
	self.settings.haptics = not self.settings.haptics -- 421
	saveControlSettings(self.settings) -- 422
	if self.settings.haptics then -- 422
		self:vibrate(0.018) -- 424
	end -- 424
	return self.settings.haptics -- 426
end -- 420
function TouchRouter.prototype.vibrate(self, seconds) -- 429
	triggerMobileHaptics(seconds, self.settings.haptics) -- 430
end -- 429
function TouchRouter.prototype.isSuppressingSyntheticMouse(self) -- 433
	if not self.enableMouseCompat then -- 433
		return false -- 435
	end -- 435
	if self:hasActiveRealFinger() then -- 435
		return true -- 438
	end -- 438
	return self.clockSec - self.lastRealTouchClock < SYNTHETIC_MOUSE_COOLDOWN_SEC -- 440
end -- 433
function TouchRouter.prototype.hasActiveRealFinger(self) -- 443
	for k in pairs(self.fingers) do -- 444
		local f = self.fingers[k] -- 445
		if f ~= nil and not f.fromMouse then -- 445
			return true -- 447
		end -- 447
	end -- 447
	return false -- 450
end -- 443
function TouchRouter.prototype.hasActiveMouseOverlayFinger(self) -- 453
	if not self.enableMouseCompat then -- 453
		return false -- 455
	end -- 455
	for k in pairs(self.fingers) do -- 457
		local f = self.fingers[k] -- 458
		if f ~= nil and f.fromMouse then -- 458
			return true -- 460
		end -- 460
	end -- 460
	return false -- 463
end -- 453
function TouchRouter.prototype.setFrameContext(self, next, dt) -- 466
	if self.enableMouseCompat then -- 466
		self.clockSec = self.clockSec + math.min( -- 468
			0.05, -- 468
			math.max(0, dt) -- 468
		) -- 468
	end -- 468
	local wasModal = self.ctx.modal -- 470
	local wasCutscene = self.ctx.cutsceneBlocking -- 471
	self.ctx = next -- 472
	if not wasModal and next.modal or not wasCutscene and next.cutsceneBlocking then -- 472
		self:releaseGameplayFingers() -- 475
	end -- 475
	if next.playerRolling then -- 475
		self.coverToggled = false -- 479
	end -- 479
	if self.coverToggled then -- 479
		if next.coverNear then -- 479
			self.coverNearSeen = true -- 483
		elseif self.coverNearSeen then -- 483
			self.coverToggled = false -- 485
			self.coverNearSeen = false -- 486
		end -- 486
	else -- 486
		self.coverNearSeen = false -- 489
	end -- 489
	if self.cartGripLatched then -- 489
		if next.cartGripping then -- 489
			self.cartGripSeenActive = true -- 494
		elseif not next.cartNearby or self.cartGripSeenActive then -- 494
			self.cartGripLatched = false -- 496
			self.cartGripSeenActive = false -- 497
		end -- 497
	else -- 497
		self.cartGripSeenActive = false -- 500
	end -- 500
	if not next.canBottleAim and self.bottleFingerId >= 0 then -- 500
		self:releaseFingerById(self.bottleFingerId) -- 504
	end -- 504
	if next.childMode then -- 504
		self.coverToggled = false -- 508
	else -- 508
		self.crouchToggled = false -- 510
		self.slowToggled = false -- 511
	end -- 511
end -- 466
function TouchRouter.prototype.releaseAll(self, keepToggles) -- 515
	if keepToggles == nil then -- 515
		keepToggles = false -- 515
	end -- 515
	self.fingers = {} -- 516
	self.stickFingerId = -1 -- 517
	self.stickMoveX = 0 -- 518
	self.stickMoveY = 0 -- 519
	self.stickSlow = false -- 520
	self.interactFingerId = -1 -- 521
	self.jumpFingerId = -1 -- 522
	self.fireFingerId = -1 -- 523
	self.fireStickDragging = false -- 524
	self.bottleFingerId = -1 -- 525
	self.bottleCancelHover = false -- 526
	self.aimCanvasFingerId = -1 -- 527
	self.modalFingerId = -1 -- 528
	self.uiHeld = false -- 529
	self.uiPressedQueue = false -- 530
	self.uiReleasedQueue = false -- 531
	if not keepToggles then -- 531
		self.coverToggled = false -- 533
		self.crouchToggled = false -- 534
		self.slowToggled = false -- 535
		self.cartGripLatched = false -- 536
		self.cartGripSeenActive = false -- 537
		self.coverNearSeen = false -- 538
		self.hasAim = false -- 539
	end -- 539
end -- 515
function TouchRouter.prototype.clearRoomStates(self) -- 543
	self:releaseAll(false) -- 544
	self.qJumpPressed = false -- 545
	self.qInteractPressed = false -- 546
	self.qFirePressed = false -- 547
	self.qFlarePressed = false -- 548
	self.qPausePressed = false -- 549
	self.qRetryPressed = false -- 550
	self.qArtifactPressed = false -- 551
	self.qMutePressed = false -- 552
	self.qFullscreenPressed = false -- 553
	self.qBottleCanceled = false -- 554
	self.qNavUp = false -- 555
	self.qNavDown = false -- 556
	self.qNavLeft = false -- 557
	self.qNavRight = false -- 558
	self.qNavConfirm = false -- 559
	self.qNavBack = false -- 560
	self.qZoneTap = "" -- 561
end -- 543
function TouchRouter.prototype.releaseGameplayFingers(self) -- 564
	local ids = {} -- 565
	for k in pairs(self.fingers) do -- 566
		local f = self.fingers[k] -- 567
		if f ~= nil and f.kind ~= "modal" then -- 567
			ids[#ids + 1] = f.id -- 569
		end -- 569
	end -- 569
	local i = 0 -- 572
	do -- 572
		i = 0 -- 573
		while i < #ids do -- 573
			self:releaseFingerById(ids[i + 1]) -- 574
			i = i + 1 -- 573
		end -- 573
	end -- 573
end -- 564
function TouchRouter.prototype.releaseFingerById(self, id) -- 578
	local f = self.fingers[id] -- 579
	if f == nil then -- 579
		return -- 580
	end -- 580
	__TS__Delete(self.fingers, id) -- 581
	if self.stickFingerId == id then -- 581
		self.stickFingerId = -1 -- 583
		self.stickMoveX = 0 -- 584
		self.stickMoveY = 0 -- 585
		self.stickSlow = false -- 586
	end -- 586
	if self.interactFingerId == id then -- 586
		self.interactFingerId = -1 -- 588
	end -- 588
	if self.jumpFingerId == id then -- 588
		self.jumpFingerId = -1 -- 589
	end -- 589
	if self.fireFingerId == id then -- 589
		self.fireFingerId = -1 -- 591
		self.fireStickDragging = false -- 592
	end -- 592
	if self.bottleFingerId == id then -- 592
		self.bottleFingerId = -1 -- 595
		self.bottleCancelHover = false -- 596
	end -- 596
	if self.aimCanvasFingerId == id then -- 596
		self.aimCanvasFingerId = -1 -- 598
	end -- 598
	if self.modalFingerId == id then -- 598
		self.modalFingerId = -1 -- 600
		self.uiHeld = false -- 601
	end -- 601
end -- 578
function TouchRouter.prototype.getStickVisual(self) -- 605
	local r = self.ctx.stickMaxR -- 606
	if self.stickFingerId >= 0 then -- 606
		return { -- 608
			active = true, -- 609
			originX = self.stickOriginX, -- 610
			originY = self.stickOriginY, -- 611
			knobX = self.stickKnobX, -- 612
			knobY = self.stickKnobY, -- 613
			radius = r, -- 614
			slowZone = self.stickSlow, -- 615
			allowDepth = self.ctx.allowDepth -- 616
		} -- 616
	end -- 616
	return { -- 619
		active = false, -- 620
		originX = self.ctx.stickDefaultX, -- 621
		originY = self.ctx.stickDefaultY, -- 622
		knobX = self.ctx.stickDefaultX, -- 623
		knobY = self.ctx.stickDefaultY, -- 624
		radius = r, -- 625
		slowZone = false, -- 626
		allowDepth = self.ctx.allowDepth -- 627
	} -- 627
end -- 605
function TouchRouter.prototype.getFireStickVisual(self) -- 631
	return { -- 632
		active = self.fireFingerId >= 0, -- 633
		dragging = self.fireStickDragging, -- 634
		originX = self.fireOriginX, -- 635
		originY = self.fireOriginY, -- 636
		knobX = self.fireKnobX, -- 637
		knobY = self.fireKnobY, -- 638
		radius = FIRE_STICK_MAX_R_OV * self.settings.touchScale -- 639
	} -- 639
end -- 631
function TouchRouter.prototype.getBottleDragVisual(self) -- 643
	return { -- 644
		active = self.bottleFingerId >= 0, -- 645
		cancelHover = self.bottleCancelHover, -- 646
		cancelX = self.ctx.bottleCancelCenter.x, -- 647
		cancelY = self.ctx.bottleCancelCenter.y, -- 648
		cancelR = self.ctx.bottleCancelCenter.r, -- 649
		fingerOvX = self.bottleFingerOvX, -- 650
		fingerOvY = self.bottleFingerOvY -- 651
	} -- 651
end -- 643
function TouchRouter.prototype.isButtonHeld(self, id) -- 655
	if id == "interact" then -- 655
		return self.interactFingerId >= 0 or self.cartGripLatched -- 656
	end -- 656
	if id == "jump" then -- 656
		return self.jumpFingerId >= 0 -- 657
	end -- 657
	if id == "fire" then -- 657
		return self.fireFingerId >= 0 -- 658
	end -- 658
	if id == "bottle" then -- 658
		return self.bottleFingerId >= 0 -- 659
	end -- 659
	if id == "cover" then -- 659
		local ____table_ctx_childMode_4 -- 660
		if self.ctx.childMode then -- 660
			____table_ctx_childMode_4 = self.slowToggled -- 660
		else -- 660
			____table_ctx_childMode_4 = self.coverToggled -- 660
		end -- 660
		return ____table_ctx_childMode_4 -- 660
	end -- 660
	if id == "crouch" then -- 660
		return self.crouchToggled -- 661
	end -- 661
	return false -- 662
end -- 655
function TouchRouter.prototype.consumeSnapshot(self) -- 665
	local uiDx = self.uiX - self.uiPrevX -- 666
	local uiDy = self.uiY - self.uiPrevY -- 667
	self.uiPrevX = self.uiX -- 668
	self.uiPrevY = self.uiY -- 669
	local cartHold = self.cartGripLatched and not self.ctx.cartUsesToggle -- 671
	local suppressSyntheticMouse = self:isSuppressingSyntheticMouse() -- 672
	local mouseConsumed = self.enableMouseCompat and (self.qMouseConsumed or self:hasActiveMouseOverlayFinger()) -- 673
	local ____self_qHadRealTouch_6 = self.qHadRealTouch -- 676
	local ____self_qHadGameplayTouch_7 = self.qHadGameplayTouch -- 677
	local ____self_qHadUiTouch_8 = self.qHadUiTouch -- 678
	local ____self_qAnyTapBegan_9 = self.qAnyTapBegan -- 679
	local ____suppressSyntheticMouse_10 = suppressSyntheticMouse -- 680
	local ____self_stickMoveX_11 = self.stickMoveX -- 682
	local ____self_stickMoveY_12 = self.stickMoveY -- 683
	local ____temp_13 = self.jumpFingerId >= 0 -- 684
	local ____self_qJumpPressed_14 = self.qJumpPressed -- 685
	local ____self_crouchToggled_15 = self.crouchToggled -- 686
	local ____table_ctx_childMode_5 -- 687
	if self.ctx.childMode then -- 687
		____table_ctx_childMode_5 = self.slowToggled or self.stickSlow -- 687
	else -- 687
		____table_ctx_childMode_5 = self.coverToggled -- 687
	end -- 687
	local snap = { -- 675
		hadRealTouch = ____self_qHadRealTouch_6, -- 676
		hadGameplayTouch = ____self_qHadGameplayTouch_7, -- 677
		hadUiTouch = ____self_qHadUiTouch_8, -- 678
		anyTapBegan = ____self_qAnyTapBegan_9, -- 679
		suppressSyntheticMouse = ____suppressSyntheticMouse_10, -- 680
		mouseConsumedByOverlay = mouseConsumed, -- 681
		moveX = ____self_stickMoveX_11, -- 682
		moveY = ____self_stickMoveY_12, -- 683
		jumpHeld = ____temp_13, -- 684
		jumpPressed = ____self_qJumpPressed_14, -- 685
		crouchHeld = ____self_crouchToggled_15, -- 686
		coverHeld = ____table_ctx_childMode_5, -- 687
		interactHeld = self.interactFingerId >= 0 or cartHold, -- 688
		interactPressed = self.qInteractPressed, -- 689
		aimHeld = self.bottleFingerId >= 0, -- 690
		fireHeld = self.fireFingerId >= 0 or self.aimCanvasFingerId >= 0, -- 691
		firePressed = self.qFirePressed, -- 692
		flarePressed = self.qFlarePressed, -- 693
		pausePressed = self.qPausePressed, -- 694
		retryPressed = self.qRetryPressed, -- 695
		artifactPressed = self.qArtifactPressed, -- 696
		mutePressed = self.qMutePressed, -- 697
		fullscreenPressed = self.qFullscreenPressed, -- 698
		bottleCanceled = self.qBottleCanceled, -- 699
		navUp = self.qNavUp, -- 700
		navDown = self.qNavDown, -- 701
		navLeft = self.qNavLeft, -- 702
		navRight = self.qNavRight, -- 703
		navConfirm = self.qNavConfirm, -- 704
		navBack = self.qNavBack, -- 705
		hasAim = self.hasAim, -- 706
		aimX = self.aimX, -- 707
		aimY = self.aimY, -- 708
		uiHeld = self.uiHeld, -- 709
		uiPressed = self.uiPressedQueue, -- 710
		uiReleased = self.uiReleasedQueue, -- 711
		uiInside = self.uiHeld or self.uiPressedQueue or self.uiReleasedQueue, -- 712
		uiX = self.uiX, -- 713
		uiY = self.uiY, -- 714
		uiDx = uiDx, -- 715
		uiDy = uiDy, -- 716
		zoneTap = self.qZoneTap -- 717
	} -- 717
	self.qHadRealTouch = false -- 720
	self.qHadGameplayTouch = false -- 721
	self.qHadUiTouch = false -- 722
	self.qAnyTapBegan = false -- 723
	self.qMouseConsumed = false -- 724
	self.qJumpPressed = false -- 725
	self.qInteractPressed = false -- 726
	self.qFirePressed = false -- 727
	self.qFlarePressed = false -- 728
	self.qPausePressed = false -- 729
	self.qRetryPressed = false -- 730
	self.qArtifactPressed = false -- 731
	self.qMutePressed = false -- 732
	self.qFullscreenPressed = false -- 733
	self.qBottleCanceled = false -- 734
	self.qNavUp = false -- 735
	self.qNavDown = false -- 736
	self.qNavLeft = false -- 737
	self.qNavRight = false -- 738
	self.qNavConfirm = false -- 739
	self.qNavBack = false -- 740
	self.qZoneTap = "" -- 741
	self.uiPressedQueue = false -- 742
	self.uiReleasedQueue = false -- 743
	return snap -- 744
end -- 665
function TouchRouter.prototype.toOverlay(self, viewX, viewY) -- 747
	local sc = math.max(0.25, self.ctx.overlayScale) -- 748
	return {x = viewX / sc, y = viewY / sc} -- 749
end -- 747
function TouchRouter.prototype.hitTestRectZones(self, ovX, ovY) -- 752
	local pt = Vec2(ovX, ovY) -- 753
	local i = 0 -- 754
	do -- 754
		i = 0 -- 755
		while i < #self.ctx.rectZones do -- 755
			local z = self.ctx.rectZones[i + 1] -- 756
			if z.rect:containsPoint(pt) then -- 756
				return z -- 758
			end -- 758
			i = i + 1 -- 755
		end -- 755
	end -- 755
	return nil -- 761
end -- 752
function TouchRouter.prototype.hitTestButtons(self, ovX, ovY) -- 764
	local pt = Vec2(ovX, ovY) -- 765
	local best -- 766
	local bestDist = 1000000000 -- 767
	local i = 0 -- 768
	do -- 768
		i = 0 -- 769
		while i < #self.ctx.buttons do -- 769
			do -- 769
				local b = self.ctx.buttons[i + 1] -- 770
				if b.rect ~= nil then -- 770
					if b.rect:containsPoint(pt) then -- 770
						return b -- 773
					end -- 773
					goto __continue85 -- 775
				end -- 775
				local hitR = b.r * 1.22 -- 777
				local d = hypot(ovX - b.x, ovY - b.y) -- 778
				if d <= hitR and d < bestDist then -- 778
					bestDist = d -- 780
					best = b -- 781
				end -- 781
			end -- 781
			::__continue85:: -- 781
			i = i + 1 -- 769
		end -- 769
	end -- 769
	return best -- 784
end -- 764
function TouchRouter.prototype.handleTouchBegan(self, id, viewX, viewY, fromMouse) -- 787
	if fromMouse then -- 787
		if not self.enableMouseCompat or not self.ctx.allowMouseOnOverlay or not self.ctx.overlayActive then -- 787
			return -- 790
		end -- 790
		local vp = self.ctx.viewport -- 792
		local ov = self:toOverlay(viewX, viewY) -- 793
		local hitBtn = self:hitTestButtons(ov.x, ov.y) -- 794
		if hitBtn ~= nil then -- 794
			self.qMouseConsumed = true -- 796
			self.fingers[id] = { -- 797
				id = id, -- 798
				fromMouse = true, -- 799
				kind = "btn", -- 800
				btnId = hitBtn.id, -- 801
				startViewX = viewX, -- 802
				startViewY = viewY, -- 803
				curViewX = viewX, -- 804
				curViewY = viewY, -- 805
				startOvX = ov.x, -- 806
				startOvY = ov.y, -- 807
				curOvX = ov.x, -- 808
				curOvY = ov.y, -- 809
				movedDistOv = 0 -- 810
			} -- 810
			self:onButtonPressed( -- 812
				hitBtn, -- 812
				id, -- 812
				ov.x, -- 812
				ov.y, -- 812
				true -- 812
			) -- 812
			return -- 813
		end -- 813
		if self.enablePortrait and vp.isPortrait and self.ctx.gameplayActive and not self.ctx.modal and not self.ctx.cutsceneBlocking and viewY < vp.deckH and ov.x <= self.ctx.stickZoneMaxX and self.stickFingerId < 0 then -- 813
			self.qMouseConsumed = true -- 817
			self:startStick( -- 818
				id, -- 818
				viewX, -- 818
				viewY, -- 818
				ov.x, -- 818
				ov.y, -- 818
				true -- 818
			) -- 818
		end -- 818
		return -- 820
	end -- 820
	local vp = self.ctx.viewport -- 823
	local ov = self:toOverlay(viewX, viewY) -- 824
	local portrait = self.enablePortrait and vp.isPortrait -- 825
	if self.enableMouseCompat then -- 825
		self.lastRealTouchClock = self.clockSec -- 828
	end -- 828
	self.qHadRealTouch = true -- 830
	self.qAnyTapBegan = true -- 831
	if self.ctx.overlayActive then -- 831
		local btn = self:hitTestButtons(ov.x, ov.y) -- 834
		if btn ~= nil then -- 834
			if isInstantUiButton(btn.id) then -- 834
				self.qHadUiTouch = true -- 837
			else -- 837
				self.qHadGameplayTouch = true -- 839
			end -- 839
			self.fingers[id] = { -- 841
				id = id, -- 842
				fromMouse = false, -- 843
				kind = "btn", -- 844
				btnId = btn.id, -- 845
				startViewX = viewX, -- 846
				startViewY = viewY, -- 847
				curViewX = viewX, -- 848
				curViewY = viewY, -- 849
				startOvX = ov.x, -- 850
				startOvY = ov.y, -- 851
				curOvX = ov.x, -- 852
				curOvY = ov.y, -- 853
				movedDistOv = 0 -- 854
			} -- 854
			self:onButtonPressed( -- 856
				btn, -- 856
				id, -- 856
				ov.x, -- 856
				ov.y, -- 856
				false -- 856
			) -- 856
			return -- 857
		end -- 857
	end -- 857
	local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = viewX >= 0 and viewX <= vp.stageW and viewY >= 0 and viewY <= vp.stageH}) -- 861
	if self.ctx.gameplayActive and #self.ctx.rectZones > 0 then -- 861
		local zone = self:hitTestRectZones(ov.x, ov.y) -- 865
		if zone ~= nil then -- 865
			self.qHadUiTouch = true -- 867
			self.fingers[id] = { -- 868
				id = id, -- 869
				fromMouse = false, -- 870
				kind = "zone", -- 871
				zoneId = zone.id, -- 872
				startViewX = viewX, -- 873
				startViewY = viewY, -- 874
				curViewX = viewX, -- 875
				curViewY = viewY, -- 876
				startOvX = ov.x, -- 877
				startOvY = ov.y, -- 878
				curOvX = ov.x, -- 879
				curOvY = ov.y, -- 880
				movedDistOv = 0 -- 881
			} -- 881
			if zone.id == "pause" then -- 881
				self.qPausePressed = true -- 884
				self:vibrate(0.015) -- 885
			elseif zone.id == "retry" then -- 885
				self.qRetryPressed = true -- 887
				self:vibrate(0.015) -- 888
			elseif zone.id == "worldPrompt" then -- 888
				self:triggerInteractAction(id) -- 890
			else -- 890
				self.qZoneTap = zone.id -- 892
				self:vibrate(0.015) -- 893
			end -- 893
			return -- 895
		end -- 895
	end -- 895
	if self.ctx.modal or not self.ctx.gameplayActive then -- 895
		self.qHadUiTouch = true -- 901
		if self.modalFingerId < 0 and (not portrait or stage.inside) then -- 901
			self.modalFingerId = id -- 903
			self.uiX = stage.x -- 904
			self.uiY = stage.y -- 905
			self.uiPrevX = stage.x -- 906
			self.uiPrevY = stage.y -- 907
			self.uiHeld = true -- 908
			self.uiPressedQueue = true -- 909
			self.fingers[id] = { -- 910
				id = id, -- 911
				fromMouse = false, -- 912
				kind = "modal", -- 913
				startViewX = viewX, -- 914
				startViewY = viewY, -- 915
				curViewX = viewX, -- 916
				curViewY = viewY, -- 917
				startOvX = ov.x, -- 918
				startOvY = ov.y, -- 919
				curOvX = ov.x, -- 920
				curOvY = ov.y, -- 921
				movedDistOv = 0 -- 922
			} -- 922
		end -- 922
		return -- 925
	end -- 925
	if self.ctx.cutsceneBlocking then -- 925
		self.qHadUiTouch = true -- 930
		if self.ctx.inTowerEnd then -- 930
			self.qInteractPressed = true -- 932
			self:vibrate(0.015) -- 933
		end -- 933
		return -- 935
	end -- 935
	if not self.ctx.overlayActive and not self.ctx.allowAutoGameplayTouch then -- 935
		return -- 939
	end -- 939
	self.qHadGameplayTouch = true -- 941
	local ____portrait_16 -- 943
	if portrait then -- 943
		____portrait_16 = viewY < vp.deckH and ov.x <= self.ctx.stickZoneMaxX -- 944
	else -- 944
		____portrait_16 = ov.x <= self.ctx.stickZoneMaxX and ov.y <= self.ctx.stickZoneMaxY -- 945
	end -- 945
	local inStickZone = ____portrait_16 -- 943
	if self.stickFingerId < 0 and inStickZone then -- 943
		self:startStick( -- 947
			id, -- 947
			viewX, -- 947
			viewY, -- 947
			ov.x, -- 947
			ov.y, -- 947
			false -- 947
		) -- 947
		return -- 948
	end -- 948
	local ovH = vp.fullH / math.max(0.25, self.ctx.overlayScale) -- 951
	local allowStageShoot = stage.inside and (portrait or ov.y <= ovH - 84) -- 952
	if self.ctx.canShoot and self.aimCanvasFingerId < 0 and allowStageShoot then -- 952
		self.aimCanvasFingerId = id -- 954
		local assisted = snapPointAim( -- 955
			stage.x, -- 956
			stage.y, -- 957
			self.ctx.enemyTargets, -- 958
			44 * vp.uiScale, -- 959
			self.settings.aimAssist -- 960
		) -- 960
		self.aimX = assisted.x -- 962
		self.aimY = assisted.y -- 963
		self.hasAim = true -- 964
		self.qFirePressed = true -- 965
		self:vibrate(0.016) -- 966
		self.fingers[id] = { -- 967
			id = id, -- 968
			fromMouse = false, -- 969
			kind = "aim_canvas", -- 970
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
	end -- 979
end -- 787
function TouchRouter.prototype.startStick(self, id, viewX, viewY, ovX, ovY, fromMouse) -- 984
	local vp = self.ctx.viewport -- 992
	local r = self.ctx.stickMaxR -- 993
	local ox = self.ctx.stickDefaultX -- 994
	local oy = self.ctx.stickDefaultY -- 995
	if not self.ctx.stickFixedOrigin then -- 995
		local safeL = vp.safe.left / math.max(0.25, self.ctx.overlayScale) -- 997
		local safeB = vp.safe.bottom / math.max(0.25, self.ctx.overlayScale) -- 998
		ox = clamp( -- 999
			ovX, -- 999
			safeL + r + 14, -- 999
			math.max(safeL + r + 14, self.ctx.stickZoneMaxX - 18) -- 999
		) -- 999
		oy = clamp( -- 1000
			ovY, -- 1000
			safeB + r + 14, -- 1000
			math.max(safeB + r + 14, self.ctx.stickZoneMaxY - r * 0.6) -- 1000
		) -- 1000
	end -- 1000
	self.stickFingerId = id -- 1002
	self.stickOriginX = ox -- 1003
	self.stickOriginY = oy -- 1004
	self.stickKnobX = ovX -- 1005
	self.stickKnobY = ovY -- 1006
	self.fingers[id] = { -- 1007
		id = id, -- 1008
		fromMouse = fromMouse, -- 1009
		kind = "stick", -- 1010
		startViewX = viewX, -- 1011
		startViewY = viewY, -- 1012
		curViewX = viewX, -- 1013
		curViewY = viewY, -- 1014
		startOvX = ovX, -- 1015
		startOvY = ovY, -- 1016
		curOvX = ovX, -- 1017
		curOvY = ovY, -- 1018
		movedDistOv = 0 -- 1019
	} -- 1019
	self:updateStickFromOverlay(ovX, ovY) -- 1021
end -- 984
function TouchRouter.prototype.triggerInteractAction(self, id) -- 1024
	if self.ctx.cartNearby then -- 1024
		if self.cartGripLatched or self.ctx.cartGripping then -- 1024
			self.cartGripLatched = false -- 1027
			self.cartGripSeenActive = false -- 1028
			if self.ctx.cartUsesToggle then -- 1028
				self.qInteractPressed = true -- 1030
			end -- 1030
		else -- 1030
			self.cartGripLatched = true -- 1033
			self.cartGripSeenActive = false -- 1034
			self.qInteractPressed = true -- 1035
		end -- 1035
		self:vibrate(0.018) -- 1037
		return -- 1038
	end -- 1038
	self.interactFingerId = id -- 1040
	self.qInteractPressed = true -- 1041
	self:vibrate(0.015) -- 1042
end -- 1024
function TouchRouter.prototype.onButtonPressed(self, btn, id, ovX, ovY, fromMouse) -- 1045
	local vp = self.ctx.viewport -- 1052
	if btn.id == "interact" then -- 1052
		self:triggerInteractAction(id) -- 1054
	elseif btn.id == "jump" then -- 1054
		if self.ctx.childMode and self.crouchToggled and not self.ctx.inLowArch then -- 1054
			self.crouchToggled = false -- 1057
		end -- 1057
		self.jumpFingerId = id -- 1059
		self.qJumpPressed = true -- 1060
		if not fromMouse then -- 1060
			self:vibrate(0.014) -- 1061
		end -- 1061
	elseif btn.id == "cover" then -- 1061
		if self.ctx.childMode then -- 1061
			self.slowToggled = not self.slowToggled -- 1064
		else -- 1064
			self.coverToggled = not self.coverToggled -- 1066
			self.coverNearSeen = self.ctx.coverNear -- 1067
		end -- 1067
		if not fromMouse then -- 1067
			self:vibrate(0.012) -- 1069
		end -- 1069
	elseif btn.id == "crouch" then -- 1069
		self.crouchToggled = not self.crouchToggled -- 1071
		if not fromMouse then -- 1071
			self:vibrate(0.012) -- 1072
		end -- 1072
	elseif btn.id == "artifact" then -- 1072
		self.qArtifactPressed = true -- 1074
		if not fromMouse then -- 1074
			self:vibrate(0.02) -- 1075
		end -- 1075
	elseif btn.id == "flare" then -- 1075
		self.qFlarePressed = true -- 1077
		if not fromMouse then -- 1077
			self:vibrate(0.018) -- 1078
		end -- 1078
	elseif btn.id == "pause" then -- 1078
		self.qPausePressed = true -- 1080
		if not fromMouse then -- 1080
			self:vibrate(0.014) -- 1081
		end -- 1081
	elseif btn.id == "retry" then -- 1081
		self.qRetryPressed = true -- 1083
		if not fromMouse then -- 1083
			self:vibrate(0.016) -- 1084
		end -- 1084
	elseif btn.id == "mute" then -- 1084
		self.qMutePressed = true -- 1086
	elseif btn.id == "fullscreen" then -- 1086
		self.qFullscreenPressed = true -- 1088
	elseif btn.id == "nav_up" then -- 1088
		self.qNavUp = true -- 1090
	elseif btn.id == "nav_down" then -- 1090
		self.qNavDown = true -- 1092
	elseif btn.id == "nav_left" then -- 1092
		self.qNavLeft = true -- 1094
	elseif btn.id == "nav_right" then -- 1094
		self.qNavRight = true -- 1096
	elseif btn.id == "nav_confirm" then -- 1096
		self.qNavConfirm = true -- 1098
	elseif btn.id == "nav_back" then -- 1098
		self.qNavBack = true -- 1100
	elseif btn.id == "fire" then -- 1100
		self.fireFingerId = id -- 1102
		self.fireStickDragging = false -- 1103
		self.fireOriginX = btn.x -- 1104
		self.fireOriginY = btn.y -- 1105
		self.fireKnobX = btn.x -- 1106
		self.fireKnobY = btn.y -- 1107
		local smart = pickSmartFireTarget( -- 1108
			self.ctx.playerScreenX, -- 1109
			self.ctx.playerScreenY, -- 1110
			self.stickMoveX < 0 and -1 or (self.stickMoveX > 0 and 1 or self.ctx.playerFacing), -- 1111
			vp.stageW, -- 1112
			vp.stageH, -- 1113
			vp.uiScale, -- 1114
			self.ctx.enemyTargets, -- 1115
			self.settings.aimAssist, -- 1116
			self.hasAim and ({x = self.aimX, y = self.aimY}) or nil -- 1117
		) -- 1117
		self.aimX = smart.x -- 1119
		self.aimY = smart.y -- 1120
		self.hasAim = true -- 1121
		if not fromMouse then -- 1121
			self:vibrate(0.012) -- 1122
		end -- 1122
	elseif btn.id == "bottle" then -- 1122
		self.bottleFingerId = id -- 1124
		self.bottleOriginOvX = btn.x -- 1125
		self.bottleOriginOvY = btn.y -- 1126
		self.bottleCancelHover = false -- 1127
		self.bottleFingerOvX = ovX -- 1128
		self.bottleFingerOvY = ovY -- 1129
		local dir = self.ctx.playerFacing < 0 and -1 or 1 -- 1130
		self.aimX = clamp( -- 1131
			self.ctx.playerScreenX + dir * 180 * vp.uiScale, -- 1131
			24, -- 1131
			math.max(48, vp.stageW - 24) -- 1131
		) -- 1131
		self.aimY = clamp( -- 1132
			self.ctx.playerScreenY - 18 * vp.uiScale, -- 1132
			20, -- 1132
			math.max(40, vp.stageH - 48) -- 1132
		) -- 1132
		self.hasAim = true -- 1133
		if not fromMouse then -- 1133
			self:vibrate(0.015) -- 1134
		end -- 1134
	end -- 1134
end -- 1045
function TouchRouter.prototype.updateStickFromOverlay(self, ovX, ovY) -- 1138
	local maxR = math.max(24, self.ctx.stickMaxR) -- 1139
	local dead = maxR * STICK_DEAD_RATIO -- 1140
	local dx = ovX - self.stickOriginX -- 1141
	local dy = ovY - self.stickOriginY -- 1142
	local dist = hypot(dx, dy) -- 1143
	if dist <= 0.001 then -- 1143
		self.stickKnobX = self.stickOriginX -- 1145
		self.stickKnobY = self.stickOriginY -- 1146
		self.stickMoveX = 0 -- 1147
		self.stickMoveY = 0 -- 1148
		self.stickSlow = false -- 1149
		return -- 1150
	end -- 1150
	local clamped = math.min(dist, maxR) -- 1152
	self.stickKnobX = self.stickOriginX + dx / dist * clamped -- 1153
	self.stickKnobY = self.stickOriginY + dy / dist * clamped -- 1154
	if dist < dead then -- 1154
		self.stickMoveX = 0 -- 1157
		self.stickMoveY = 0 -- 1158
		self.stickSlow = false -- 1159
		return -- 1160
	end -- 1160
	local nx = dx / dist * (clamped / maxR) -- 1162
	local ny = dy / dist * (clamped / maxR) -- 1163
	self.stickMoveX = math.abs(nx) >= 0.22 and (nx > 0 and 1 or -1) or 0 -- 1165
	if self.ctx.allowDepth then -- 1165
		self.stickMoveY = math.abs(ny) >= 0.3 and (ny > 0 and -1 or 1) or 0 -- 1167
	else -- 1167
		self.stickMoveY = 0 -- 1169
	end -- 1169
	self.stickSlow = self.ctx.childMode and self.stickMoveX ~= 0 and clamped < maxR * 0.56 -- 1171
end -- 1138
function TouchRouter.prototype.handleTouchMoved(self, id, viewX, viewY, fromMouse) -- 1174
	local f = self.fingers[id] -- 1175
	if f == nil then -- 1175
		return -- 1177
	end -- 1177
	if self.enableMouseCompat then -- 1177
		if not fromMouse then -- 1177
			self.lastRealTouchClock = self.clockSec -- 1181
		else -- 1181
			self.qMouseConsumed = true -- 1183
		end -- 1183
	end -- 1183
	local vp = self.ctx.viewport -- 1186
	local portrait = self.enablePortrait and vp.isPortrait -- 1187
	local ov = self:toOverlay(viewX, viewY) -- 1188
	f.movedDistOv = f.movedDistOv + hypot(ov.x - f.curOvX, ov.y - f.curOvY) -- 1189
	f.curViewX = viewX -- 1190
	f.curViewY = viewY -- 1191
	f.curOvX = ov.x -- 1192
	f.curOvY = ov.y -- 1193
	if f.kind == "modal" and self.modalFingerId == id then -- 1193
		local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1196
		self.uiX = stage.x -- 1197
		self.uiY = stage.y -- 1198
		return -- 1199
	end -- 1199
	if f.kind == "stick" and self.stickFingerId == id then -- 1199
		self:updateStickFromOverlay(ov.x, ov.y) -- 1203
		return -- 1204
	end -- 1204
	if f.kind == "aim_canvas" and self.aimCanvasFingerId == id then -- 1204
		local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1208
		local assisted = snapPointAim( -- 1209
			clamp( -- 1210
				stage.x, -- 1210
				8, -- 1210
				math.max(16, vp.stageW - 8) -- 1210
			), -- 1210
			clamp( -- 1211
				stage.y, -- 1211
				8, -- 1211
				math.max(16, vp.stageH - 8) -- 1211
			), -- 1211
			self.ctx.enemyTargets, -- 1212
			34 * vp.uiScale, -- 1213
			self.settings.aimAssist -- 1214
		) -- 1214
		self.aimX = assisted.x -- 1216
		self.aimY = assisted.y -- 1217
		self.hasAim = true -- 1218
		return -- 1219
	end -- 1219
	if f.kind == "btn" and f.btnId == "fire" and self.fireFingerId == id then -- 1219
		local maxR = FIRE_STICK_MAX_R_OV * self.settings.touchScale -- 1223
		local dx = ov.x - self.fireOriginX -- 1224
		local dy = ov.y - self.fireOriginY -- 1225
		local dist = hypot(dx, dy) -- 1226
		local clamped = math.min(dist, maxR) -- 1227
		self.fireKnobX = dist > 0.001 and self.fireOriginX + dx / dist * clamped or self.fireOriginX -- 1228
		self.fireKnobY = dist > 0.001 and self.fireOriginY + dy / dist * clamped or self.fireOriginY -- 1229
		if dist >= FIRE_STICK_DRAG_THRESHOLD_OV * self.settings.touchScale then -- 1229
			self.fireStickDragging = true -- 1231
			f.firedOnDrag = true -- 1232
			local pt = snapConeAim( -- 1233
				self.ctx.playerScreenX, -- 1234
				self.ctx.playerScreenY, -- 1235
				dx / dist, -- 1236
				dy / dist, -- 1237
				260 * vp.uiScale, -- 1238
				vp.stageW, -- 1239
				vp.stageH, -- 1240
				self.ctx.enemyTargets, -- 1241
				self.settings.aimAssist -- 1242
			) -- 1242
			self.aimX = pt.x -- 1244
			self.aimY = pt.y -- 1245
			self.hasAim = true -- 1246
		end -- 1246
		return -- 1248
	end -- 1248
	if f.kind == "btn" and f.btnId == "bottle" and self.bottleFingerId == id then -- 1248
		self.bottleFingerOvX = ov.x -- 1252
		self.bottleFingerOvY = ov.y -- 1253
		local cancel = self.ctx.bottleCancelCenter -- 1254
		local dCancel = hypot(ov.x - cancel.x, ov.y - cancel.y) -- 1255
		self.bottleCancelHover = dCancel <= cancel.r -- 1256
		if not self.bottleCancelHover then -- 1256
			local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1258
			if portrait and not stage.inside then -- 1258
				local dx = ov.x - self.bottleOriginOvX -- 1260
				local dy = ov.y - self.bottleOriginOvY -- 1261
				local dir = self.ctx.playerFacing < 0 and -1 or 1 -- 1262
				local baseForward = dir * math.min(180 * vp.uiScale, vp.stageW * 0.28) -- 1263
				self.aimX = clamp( -- 1264
					self.ctx.playerScreenX + baseForward + dx * 2.2, -- 1264
					16, -- 1264
					math.max(32, vp.stageW - 16) -- 1264
				) -- 1264
				self.aimY = clamp( -- 1265
					self.ctx.playerScreenY + dy * 1.4, -- 1265
					16, -- 1265
					math.max(32, vp.stageH - 16) -- 1265
				) -- 1265
			else -- 1265
				self.aimX = clamp( -- 1267
					stage.x, -- 1267
					16, -- 1267
					math.max(32, vp.stageW - 16) -- 1267
				) -- 1267
				self.aimY = clamp( -- 1268
					stage.y + BOTTLE_AIM_Y_OFFSET_UI * vp.uiScale, -- 1268
					16, -- 1268
					math.max(32, vp.stageH - 28) -- 1268
				) -- 1268
			end -- 1268
			self.hasAim = true -- 1270
		end -- 1270
	end -- 1270
end -- 1174
function TouchRouter.prototype.handleTouchEnded(self, id, viewX, viewY, fromMouse) -- 1275
	local f = self.fingers[id] -- 1276
	if f == nil then -- 1276
		return -- 1278
	end -- 1278
	if self.enableMouseCompat then -- 1278
		if not fromMouse then -- 1278
			self.lastRealTouchClock = self.clockSec -- 1282
		else -- 1282
			self.qMouseConsumed = true -- 1284
		end -- 1284
	end -- 1284
	local vp = self.ctx.viewport -- 1287
	local portrait = self.enablePortrait and vp.isPortrait -- 1288
	local ov = self:toOverlay(viewX, viewY) -- 1289
	if f.kind == "modal" and self.modalFingerId == id then -- 1289
		local stage = portrait and viewToStage(viewX, viewY, vp) or ({x = viewX, y = viewY, inside = true}) -- 1291
		self.uiX = stage.x -- 1292
		self.uiY = stage.y -- 1293
		self.uiHeld = false -- 1294
		self.uiReleasedQueue = true -- 1295
		self.modalFingerId = -1 -- 1296
		__TS__Delete(self.fingers, id) -- 1297
		return -- 1298
	end -- 1298
	if f.kind == "btn" and f.btnId == "fire" and self.fireFingerId == id then -- 1298
		if self.ctx.canShoot then -- 1298
			self.qFirePressed = true -- 1303
			if not fromMouse then -- 1303
				self:vibrate(0.016) -- 1304
			end -- 1304
		end -- 1304
	elseif f.kind == "btn" and f.btnId == "bottle" and self.bottleFingerId == id then -- 1304
		local cancel = self.ctx.bottleCancelCenter -- 1307
		local dCancel = hypot(ov.x - cancel.x, ov.y - cancel.y) -- 1308
		if dCancel <= cancel.r then -- 1308
			self.qBottleCanceled = true -- 1310
			if not fromMouse then -- 1310
				self:vibrate(0.012) -- 1311
			end -- 1311
		end -- 1311
	end -- 1311
	self:releaseFingerById(id) -- 1315
end -- 1275
return ____exports -- 1275