-- [ts]: adapter.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySort = ____lualib.__TS__ArraySort -- 1
local __TS__ArrayIsArray = ____lualib.__TS__ArrayIsArray -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local ____exports = {} -- 1
local ____escort = require("Script.watch.escort") -- 9
local CALM_REACH = ____escort.CALM_REACH -- 9
local ____depth = require("Script.watch.depth") -- 10
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 10
local inReachDepth = ____depth.inReachDepth -- 10
function ____exports.createEmptyFrameEvents(roomSessionId, eventSeq, checkpoint) -- 110
	return { -- 115
		shotFired = false, -- 116
		shotHit = false, -- 117
		shotTrace = nil, -- 118
		enemyKilledX = -9999, -- 119
		enemyKilledY = 0, -- 120
		playerHit = false, -- 121
		coverDeflect = false, -- 122
		rollStarted = false, -- 123
		knockPulse = false, -- 124
		knockX = 0, -- 125
		knockY = 0, -- 126
		bottleLanded = false, -- 127
		bottleLandX = -1, -- 128
		bottleLandY = 0, -- 129
		cartJustDocked = false, -- 130
		checkpointJustHit = false, -- 131
		caughtTriggered = false, -- 132
		phaseChanged = false, -- 133
		roomChanged = false, -- 134
		gateWaveSpawned = false, -- 135
		storyRouteLocked = false, -- 136
		storyRoute = "", -- 137
		gateRested = false, -- 138
		handJustTied = false, -- 139
		handReleased = false, -- 140
		storyLine = false, -- 141
		storyLineText = "", -- 142
		storyExit = false, -- 143
		storyExitRoute = "", -- 144
		carryStarted = false, -- 145
		reloadOpened = false, -- 146
		reloadSolved = false, -- 147
		reloadEffect = "", -- 148
		reloadApplied = false, -- 149
		reloadAppliedEffect = "", -- 150
		reloadTimeout = false, -- 151
		reloadInvalid = false, -- 152
		segmentDone = false, -- 153
		segmentKey = "", -- 154
		segmentNext = "", -- 155
		benchOpened = false, -- 156
		benchCrafted = false, -- 157
		benchCraftedWeapon = "", -- 158
		benchEquipped = false, -- 159
		benchClosed = false, -- 160
		benchRejected = false, -- 161
		benchRejectReason = "", -- 162
		endingReached = false, -- 163
		ending = "", -- 164
		endingOfficial = false, -- 165
		endingLines = {}, -- 166
		museumStep = false, -- 167
		museumStepName = "", -- 168
		museumDone = false, -- 169
		storyBeats = {}, -- 170
		talentPicked = false, -- 171
		talentPickedId = "", -- 172
		talentPickedRank = 0, -- 173
		campaignFailedReset = false, -- 174
		campaignFailedRoom = "", -- 175
		pickupTaken = false, -- 176
		pickupKind = "", -- 177
		pickupLabel = "", -- 178
		pickupRejected = false, -- 179
		pickupRejectedKind = "", -- 180
		craftStarted = false, -- 181
		craftDone = false, -- 182
		rawEvents = {}, -- 183
		eventSeq = eventSeq, -- 184
		roomSessionId = roomSessionId, -- 185
		checkpoint = checkpoint, -- 186
		eventSummary = {} -- 187
	} -- 187
end -- 110
____exports.PlayAdapter = __TS__Class() -- 202
local PlayAdapter = ____exports.PlayAdapter -- 202
PlayAdapter.name = "PlayAdapter" -- 202
function PlayAdapter.prototype.____constructor(self) -- 202
	self.prevRoomKey = "" -- 203
	self.prevPhase = "" -- 204
	self.prevHp = 3 -- 205
	self.prevCoveredFlash = 0 -- 207
	self.prevRollT = 0 -- 208
	self.prevCalmTick = 0 -- 209
	self.prevKnocks = 0 -- 210
	self.prevBottleLandT = 0 -- 211
	self.prevCartDocked = false -- 212
	self.prevCheckpoint = -1 -- 213
	self.prevCaughtT = 0 -- 214
	self.prevGateSpawned = 0 -- 215
	self.prevAliveMask = {} -- 216
	self.roomSessionId = 0 -- 217
	self.eventSeq = 0 -- 218
end -- 202
function PlayAdapter.prototype.getRoomSessionId(self) -- 220
	return self.roomSessionId -- 221
end -- 220
function PlayAdapter.prototype.getEventSeq(self) -- 224
	return self.eventSeq -- 225
end -- 224
function PlayAdapter.prototype.emptyFrame(self, p) -- 228
	return ____exports.createEmptyFrameEvents(self.roomSessionId, self.eventSeq, p ~= nil and p.checkpoint or -1) -- 229
end -- 228
function PlayAdapter.prototype.reset(self, p) -- 236
	self.roomSessionId = self.roomSessionId + 1 -- 237
	self.prevRoomKey = p ~= nil and p.room.key or "" -- 238
	self.prevPhase = p ~= nil and p.phase or "" -- 239
	self.prevHp = p ~= nil and p.hp or 3 -- 240
	self.prevTrace = nil -- 241
	self.prevCoveredFlash = 0 -- 242
	self.prevRollT = 0 -- 243
	self.prevCalmTick = 0 -- 244
	self.prevKnocks = 0 -- 245
	self.prevBottleLandT = 0 -- 246
	local ____temp_0 -- 247
	if p ~= nil then -- 247
		____temp_0 = p.cartDocked -- 247
	else -- 247
		____temp_0 = false -- 247
	end -- 247
	self.prevCartDocked = ____temp_0 -- 247
	self.prevCheckpoint = p ~= nil and p.checkpoint or -1 -- 248
	self.prevCaughtT = 0 -- 249
	self.prevGateSpawned = p ~= nil and p.gateSpawned or 0 -- 250
	self.prevAliveMask = {} -- 251
	if p ~= nil then -- 252
		local i = 0 -- 253
		do -- 253
			i = 0 -- 254
			while i < #p.enemies do -- 254
				local ____self_prevAliveMask_1 = self.prevAliveMask -- 255
				____self_prevAliveMask_1[#____self_prevAliveMask_1 + 1] = p.enemies[i + 1].alive -- 255
				i = i + 1 -- 254
			end -- 254
		end -- 254
	end -- 254
end -- 236
function PlayAdapter.prototype.sample(self, p) -- 261
	local roomChanged = self.prevRoomKey ~= "" and self.prevRoomKey ~= p.room.key -- 262
	if roomChanged then -- 263
		self:reset(p) -- 264
	end -- 264
	local rawEvents = p:drainEvents() -- 267
	if #rawEvents > 1 then -- 269
		__TS__ArraySort( -- 270
			rawEvents, -- 270
			function(____, a, b) return a.seq ~= b.seq and a.seq - b.seq or a.tick - b.tick end -- 270
		) -- 270
	end -- 270
	local eventSummary = {} -- 272
	local shotFired = p.trace ~= nil and p.trace ~= self.prevTrace -- 273
	local shotHit = shotFired and p.trace ~= nil and p.trace.hit -- 274
	local enemyKilledX = -9999 -- 275
	local enemyKilledY = 0 -- 276
	local i = 0 -- 277
	do -- 277
		i = 0 -- 278
		while i < #p.enemies do -- 278
			local ____temp_2 -- 279
			if i < #self.prevAliveMask then -- 279
				____temp_2 = self.prevAliveMask[i + 1] -- 279
			else -- 279
				____temp_2 = true -- 279
			end -- 279
			local wasAlive = ____temp_2 -- 279
			if wasAlive and not p.enemies[i + 1].alive then -- 280
				enemyKilledX = p.enemies[i + 1].x -- 281
				enemyKilledY = p.enemies[i + 1].y + (p.enemies[i + 1].depth or 0) * DEPTH_Y_SCALE + p.enemies[i + 1].h * 0.55 -- 282
			end -- 282
			i = i + 1 -- 278
		end -- 278
	end -- 278
	local playerHit = p.hp < self.prevHp or self.prevPhase == "gate-hold" and p.phase == "gate-idle" and p.gateNeedConfirm -- 286
	local coverDeflect = p.coveredFlash > self.prevCoveredFlash + 0.05 -- 287
	local rollStarted = p.player.rollT > 0 and self.prevRollT <= 0 -- 288
	local knockPulse = false -- 291
	local knockX = p.player.x -- 292
	local knockY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.5 -- 293
	local bottleLanded = p.bottleLandT > self.prevBottleLandT + 0.1 and p.bottleLandX >= 0 -- 295
	local bottleLandX = p.bottleLandX -- 296
	local bottleLandY = p.bottleLandY -- 297
	local cartJustDocked = p.cartDocked and not self.prevCartDocked -- 298
	local checkpointJustHit = p.checkpoint >= 0 and p.checkpoint ~= self.prevCheckpoint -- 299
	local caughtTriggered = p.caughtT > 0 and self.prevCaughtT <= 0 -- 300
	local phaseChanged = self.prevPhase ~= "" and self.prevPhase ~= p.phase -- 301
	local gateWaveSpawned = p.gateSpawned > self.prevGateSpawned -- 302
	local migratedRoomChange = false -- 303
	local storyRouteLocked = false -- 305
	local gateRested = false -- 306
	local handJustTied = false -- 307
	local handReleased = false -- 308
	local storyLine = false -- 309
	local storyLineText = "" -- 310
	local storyExit = false -- 311
	local storyExitRoute = "" -- 312
	local carryStarted = false -- 313
	local reloadOpened = false -- 314
	local reloadSolved = false -- 315
	local reloadEffect = "" -- 316
	local reloadApplied = false -- 317
	local reloadAppliedEffect = "" -- 318
	local reloadTimeout = false -- 319
	local reloadInvalid = false -- 320
	local segmentDone = false -- 321
	local segmentKey = "" -- 322
	local segmentNext = "" -- 323
	local benchOpened = false -- 324
	local benchCrafted = false -- 325
	local benchCraftedWeapon = "" -- 326
	local benchEquipped = false -- 327
	local benchClosed = false -- 328
	local benchRejected = false -- 329
	local benchRejectReason = "" -- 330
	local endingReached = false -- 331
	local museumStep = false -- 332
	local museumStepName = "" -- 333
	local museumDone = false -- 334
	local ending = "" -- 335
	local endingOfficial = false -- 336
	local endingLines = {} -- 337
	local storyBeats = {} -- 338
	local talentPicked = false -- 339
	local talentPickedId = "" -- 340
	local talentPickedRank = 0 -- 341
	local campaignFailedReset = false -- 342
	local campaignFailedRoom = "" -- 343
	local fallenBuild -- 344
	local pickupTaken = false -- 345
	local pickupKind = "" -- 346
	local pickupLabel = "" -- 347
	local pickupRejected = false -- 348
	local pickupRejectedKind = "" -- 349
	local craftStarted = false -- 350
	local craftDone = false -- 351
	for ____, event in ipairs(rawEvents) do -- 352
		self.eventSeq = self.eventSeq + 1 -- 353
		eventSummary[#eventSummary + 1] = (((tostring(event.seq) .. "@") .. tostring(event.tick)) .. ":") .. event.name -- 354
		if event.name == "knock" then -- 356
			knockPulse = true -- 357
			local x = event.data.x -- 358
			knockX = type(x) == "number" and x or p.player.x -- 359
			knockY = p.escort.state == "calming" and p.partner.y + p.partner.depth * DEPTH_Y_SCALE + 28 or p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.55 -- 360
		elseif event.name == "actorHit" or event.name == "gateFailed" then -- 363
			playerHit = true -- 364
		elseif event.name == "coverBlocked" then -- 365
			coverDeflect = true -- 366
		elseif event.name == "bottleLanded" then -- 367
			bottleLanded = true -- 368
			if type(event.data.x) == "number" then -- 369
				bottleLandX = event.data.x -- 370
			end -- 370
			if type(event.data.y) == "number" then -- 372
				bottleLandY = event.data.y -- 373
			end -- 373
		elseif event.name == "cartDocked" then -- 375
			cartJustDocked = true -- 376
		elseif event.name == "roomChange" then -- 377
			migratedRoomChange = true -- 378
		elseif event.name == "storyRouteLocked" then -- 379
			storyRouteLocked = true -- 380
		elseif event.name == "gateCountDone" and p.storyRoute == "soldier" then -- 381
			gateRested = true -- 382
		elseif event.name == "handHeld" then -- 383
			handJustTied = true -- 384
		elseif event.name == "handRelease" then -- 385
			handReleased = true -- 386
		elseif event.name == "storyLine" then -- 387
			storyLine = true -- 388
			storyLineText = type(event.data.text) == "string" and event.data.text or "" -- 389
		elseif event.name == "storyExit" then -- 390
			storyExit = true -- 391
			storyExitRoute = type(event.data.route) == "string" and event.data.route or "" -- 392
		elseif event.name == "carryStart" then -- 393
			carryStarted = true -- 394
		elseif event.name == "reloadOpen" then -- 395
			reloadOpened = true -- 396
		elseif event.name == "reloadSolved" then -- 397
			reloadSolved = true -- 398
			reloadEffect = type(event.data.effect) == "string" and event.data.effect or "" -- 399
		elseif event.name == "reloadApplied" then -- 400
			reloadApplied = true -- 401
			reloadAppliedEffect = type(event.data.effect) == "string" and event.data.effect or "" -- 402
		elseif event.name == "reloadTimeout" then -- 403
			reloadTimeout = true -- 404
		elseif event.name == "reloadInvalid" then -- 405
			reloadInvalid = true -- 406
		elseif event.name == "segmentDone" then -- 407
			segmentDone = true -- 408
			segmentKey = type(event.data.room) == "string" and event.data.room or "" -- 409
			segmentNext = type(event.data.next) == "string" and event.data.next or "" -- 410
		elseif event.name == "benchOpen" then -- 411
			benchOpened = true -- 412
		elseif event.name == "benchCraft" then -- 413
			benchCrafted = true -- 414
			benchCraftedWeapon = type(event.data.weapon) == "string" and event.data.weapon or "" -- 415
		elseif event.name == "benchEquip" then -- 416
			benchEquipped = true -- 417
		elseif event.name == "benchClose" then -- 418
			benchClosed = true -- 419
		elseif event.name == "benchRejected" then -- 420
			benchRejected = true -- 421
			benchRejectReason = type(event.data.reason) == "string" and event.data.reason or "" -- 422
		elseif event.name == "museumStep" then -- 423
			museumStep = true -- 424
			museumStepName = type(event.data.step) == "string" and event.data.step or "" -- 425
		elseif event.name == "museumDone" then -- 426
			museumDone = true -- 427
		elseif event.name == "storyBeat" then -- 428
			if event.data.beat == "talent_picked" then -- 429
				talentPicked = true -- 430
				talentPickedId = type(event.data.talent) == "string" and event.data.talent or "" -- 431
				talentPickedRank = type(event.data.rank) == "number" and event.data.rank or 1 -- 432
			end -- 432
			storyBeats[#storyBeats + 1] = { -- 434
				beat = type(event.data.beat) == "string" and event.data.beat or "", -- 435
				x = type(event.data.x) == "number" and event.data.x or p.player.x, -- 436
				room = type(event.data.room) == "string" and event.data.room or p.room.key, -- 437
				item = type(event.data.item) == "string" and event.data.item or "" -- 438
			} -- 438
		elseif event.name == "endingReached" then -- 440
			endingReached = true -- 441
			ending = type(event.data.ending) == "string" and event.data.ending or "" -- 442
			endingOfficial = event.data.official == true -- 443
			endingLines = __TS__ArrayIsArray(event.data.lines) and __TS__ArrayMap( -- 444
				event.data.lines, -- 445
				function(____, v) return type(v) == "string" and v or "" end -- 445
			) or ({}) -- 446
		elseif event.name == "campaignFailed" and event.data.reset == true then -- 447
			campaignFailedReset = true -- 448
			fallenBuild = event.data.fallenBuild -- 449
			campaignFailedRoom = type(event.data.room) == "string" and event.data.room or "" -- 450
		elseif event.name == "pickup" then -- 451
			pickupTaken = true -- 452
			pickupKind = type(event.data.kind) == "string" and event.data.kind or "" -- 453
			pickupLabel = type(event.data.label) == "string" and event.data.label or "" -- 454
		elseif event.name == "pickupRejected" then -- 455
			pickupRejected = true -- 456
			pickupRejectedKind = type(event.data.kind) == "string" and event.data.kind or "" -- 457
		elseif event.name == "craftStart" then -- 458
			craftStarted = true -- 459
		elseif event.name == "craftDone" then -- 460
			craftDone = true -- 461
		end -- 461
	end -- 461
	self.prevRoomKey = p.room.key -- 466
	self.prevPhase = p.phase -- 467
	self.prevHp = p.hp -- 468
	self.prevTrace = p.trace -- 469
	self.prevCoveredFlash = p.coveredFlash -- 470
	self.prevRollT = p.player.rollT -- 471
	self.prevCalmTick = p.escort.calmTick -- 472
	self.prevKnocks = p.knocks -- 473
	self.prevBottleLandT = p.bottleLandT -- 474
	self.prevCartDocked = p.cartDocked -- 475
	self.prevCheckpoint = p.checkpoint -- 476
	self.prevCaughtT = p.caughtT -- 477
	self.prevGateSpawned = p.gateSpawned -- 478
	self.prevAliveMask = {} -- 479
	do -- 479
		i = 0 -- 480
		while i < #p.enemies do -- 480
			local ____self_prevAliveMask_3 = self.prevAliveMask -- 481
			____self_prevAliveMask_3[#____self_prevAliveMask_3 + 1] = p.enemies[i + 1].alive -- 481
			i = i + 1 -- 480
		end -- 480
	end -- 480
	local ____shotFired_5 = shotFired -- 485
	local ____shotHit_6 = shotHit -- 486
	local ____shotFired_4 -- 487
	if shotFired then -- 487
		____shotFired_4 = p.trace -- 487
	else -- 487
		____shotFired_4 = nil -- 487
	end -- 487
	return { -- 484
		shotFired = ____shotFired_5, -- 485
		shotHit = ____shotHit_6, -- 486
		shotTrace = ____shotFired_4, -- 487
		enemyKilledX = enemyKilledX, -- 488
		enemyKilledY = enemyKilledY, -- 489
		playerHit = playerHit, -- 490
		coverDeflect = coverDeflect, -- 491
		rollStarted = rollStarted, -- 492
		knockPulse = knockPulse, -- 493
		knockX = knockX, -- 494
		knockY = knockY, -- 495
		bottleLanded = bottleLanded, -- 496
		bottleLandX = bottleLandX, -- 497
		bottleLandY = bottleLandY, -- 498
		cartJustDocked = cartJustDocked, -- 499
		checkpointJustHit = checkpointJustHit, -- 500
		caughtTriggered = caughtTriggered, -- 501
		phaseChanged = phaseChanged, -- 502
		roomChanged = roomChanged or migratedRoomChange, -- 503
		gateWaveSpawned = gateWaveSpawned, -- 504
		storyRouteLocked = storyRouteLocked, -- 506
		storyRoute = p.storyRoute, -- 507
		gateRested = gateRested, -- 508
		handJustTied = handJustTied, -- 509
		handReleased = handReleased, -- 510
		storyLine = storyLine, -- 511
		storyLineText = storyLineText, -- 512
		storyExit = storyExit, -- 513
		storyExitRoute = storyExitRoute, -- 514
		carryStarted = carryStarted, -- 515
		reloadOpened = reloadOpened, -- 516
		reloadSolved = reloadSolved, -- 517
		reloadEffect = reloadEffect, -- 518
		reloadApplied = reloadApplied, -- 519
		reloadAppliedEffect = reloadAppliedEffect, -- 520
		reloadTimeout = reloadTimeout, -- 521
		reloadInvalid = reloadInvalid, -- 522
		segmentDone = segmentDone, -- 523
		segmentKey = segmentKey, -- 524
		segmentNext = segmentNext, -- 525
		benchOpened = benchOpened, -- 526
		benchCrafted = benchCrafted, -- 527
		benchCraftedWeapon = benchCraftedWeapon, -- 528
		benchEquipped = benchEquipped, -- 529
		benchClosed = benchClosed, -- 530
		benchRejected = benchRejected, -- 531
		benchRejectReason = benchRejectReason, -- 532
		endingReached = endingReached, -- 533
		ending = ending, -- 534
		endingOfficial = endingOfficial, -- 535
		endingLines = endingLines, -- 536
		museumStep = museumStep, -- 537
		museumStepName = museumStepName, -- 538
		museumDone = museumDone, -- 539
		storyBeats = storyBeats, -- 540
		talentPicked = talentPicked, -- 541
		talentPickedId = talentPickedId, -- 542
		talentPickedRank = talentPickedRank, -- 543
		campaignFailedReset = campaignFailedReset, -- 544
		campaignFailedRoom = campaignFailedRoom, -- 545
		fallenBuild = fallenBuild, -- 546
		pickupTaken = pickupTaken, -- 547
		pickupKind = pickupKind, -- 548
		pickupLabel = pickupLabel, -- 549
		pickupRejected = pickupRejected, -- 550
		pickupRejectedKind = pickupRejectedKind, -- 551
		craftStarted = craftStarted, -- 552
		craftDone = craftDone, -- 553
		rawEvents = rawEvents, -- 555
		eventSeq = self.eventSeq, -- 556
		roomSessionId = self.roomSessionId, -- 557
		checkpoint = p.checkpoint, -- 558
		eventSummary = eventSummary -- 559
	} -- 559
end -- 261
--- 每次只展示最相关的就近操作。走到可触发的位置才显示按键。
function ____exports.deriveWorldPrompt(p) -- 566
	local room = p.room -- 567
	local player = p.player -- 568
	if p.paused or not player.alive then -- 569
		return nil -- 570
	end -- 570
	if (room.key == "prologue" or room.key == "city_night") and p.phase == "prologue-wait" then -- 573
		local ____opt_9 = room.story -- 574
		local ____opt_7 = ____opt_9 and ____opt_9.prologue -- 574
		local reach = ____opt_7 and ____opt_7.giveReach or 46 -- 574
		if math.abs(player.x - p.partner.x) <= reach and inReachDepth(player.depth, p.partner.depth) then -- 575
			return { -- 576
				x = p.partner.x, -- 576
				y = p.partner.y + p.partner.depth * DEPTH_Y_SCALE + p.partner.h + 22, -- 576
				keyTag = "E", -- 576
				label = "递出红布袋与铜腰牌", -- 576
				urgent = false -- 576
			} -- 576
		end -- 576
		return nil -- 578
	end -- 578
	if not p.childMode and p.escort.state == "frozen" then -- 581
		if math.abs(player.x - p.partner.x) <= CALM_REACH and inReachDepth(player.depth, p.partner.depth) then -- 582
			return { -- 583
				x = p.partner.x, -- 583
				y = p.partner.y + p.partner.depth * DEPTH_Y_SCALE + p.partner.h + 22, -- 583
				keyTag = "E", -- 583
				label = "安抚小满", -- 583
				urgent = true -- 583
			} -- 583
		end -- 583
		return nil -- 585
	end -- 585
	local ____opt_11 = room.story -- 588
	local gate = ____opt_11 and ____opt_11.gate -- 588
	if gate ~= nil then -- 589
		if p.phase == "gate-idle" then -- 590
			local atWait = p:isGatePartnerReady() -- 591
			local nearWinch = p:isNearGateWinchZone() -- 592
			local atWinch = p:isAtGateWinch() -- 593
			if p.gateNeedConfirm then -- 594
				if nearWinch and atWait then -- 595
					return { -- 596
						x = gate.winchX, -- 596
						y = 84, -- 596
						keyTag = "E", -- 596
						label = "重新守门", -- 596
						urgent = true -- 596
					} -- 596
				end -- 596
				if atWait then -- 598
					return { -- 599
						x = player.x, -- 599
						y = player.y + player.h + 24, -- 599
						keyTag = "←", -- 599
						label = "回左侧绞盘重新守门", -- 599
						urgent = true -- 599
					} -- 599
				end -- 599
			elseif atWait then -- 601
				if nearWinch and not atWinch then -- 602
					return { -- 603
						x = gate.winchX, -- 603
						y = 84, -- 603
						keyTag = "E", -- 603
						label = "启动绞盘守门", -- 603
						urgent = true -- 603
					} -- 603
				end -- 603
				if not nearWinch then -- 605
					return { -- 606
						x = player.x, -- 606
						y = player.y + player.h + 24, -- 606
						keyTag = "←", -- 606
						label = "小满已就位 · 回左侧绞盘", -- 606
						urgent = true -- 606
					} -- 606
				end -- 606
			end -- 606
		end -- 606
		if p.phase == "gate-send" and math.abs(player.x - gate.doorX) <= 60 and inReachDepth(player.depth) then -- 610
			return { -- 611
				x = gate.doorX, -- 611
				y = 98, -- 611
				keyTag = "E", -- 611
				label = "送小满出城", -- 611
				urgent = true -- 611
			} -- 611
		end -- 611
		if p.phase == "gate-wait" then -- 613
			local ratio = math.max( -- 615
				0, -- 615
				math.min(1, p.handTicks / p.handNeedTicks) -- 615
			) -- 615
			return { -- 616
				x = gate.doorX + 30, -- 617
				y = 96, -- 617
				keyTag = p.handArmed and "按住 E" or "松开再按住 E", -- 618
				label = p.handTicks > 0 and "牵起小满" or "把手伸给她", -- 619
				urgent = p.handArmed, -- 620
				progress = ratio -- 620
			} -- 620
		end -- 620
		if p.phase == "gate-hand" then -- 623
			return { -- 624
				x = gate.doorX + 30, -- 624
				y = 96, -- 624
				keyTag = "E", -- 624
				label = "我们走吧。", -- 624
				urgent = false -- 624
			} -- 624
		end -- 624
		if p.phase == "gate-walk" then -- 626
			return { -- 627
				x = player.x, -- 627
				y = player.y + player.h + 22, -- 627
				keyTag = "→", -- 627
				label = "走向城外", -- 627
				urgent = false -- 627
			} -- 627
		end -- 627
	end -- 627
	if p.reloadOpen then -- 632
		local need = math.max( -- 633
			1, -- 633
			p:reloadNeedTicks() -- 633
		) -- 633
		local ratio = math.max( -- 634
			0, -- 634
			math.min(1, p.reloadAnswerTicks / need) -- 634
		) -- 634
		return { -- 635
			x = player.x, -- 636
			y = player.y + player.depth * DEPTH_Y_SCALE + player.h + 34, -- 636
			keyTag = "连线", -- 637
			label = "画到枪机复位", -- 637
			urgent = p.reloadAnswerTicks > need * 0.7, -- 637
			progress = ratio -- 637
		} -- 637
	end -- 637
	if p.reloadPendingEffect ~= "" then -- 640
		return { -- 641
			x = player.x, -- 642
			y = player.y + player.depth * DEPTH_Y_SCALE + player.h + 34, -- 642
			keyTag = "左键", -- 643
			label = "枪机已上势 · 打下一枪", -- 643
			urgent = false -- 643
		} -- 643
	end -- 643
	if room.key == "gatepath" and not p.carryOn then -- 646
		return { -- 647
			x = player.x, -- 647
			y = player.y + player.h + 24, -- 647
			keyTag = "→", -- 647
			label = "走到高石阶", -- 647
			urgent = false -- 647
		} -- 647
	end -- 647
	if p:inCraftBenchReach() then -- 649
		local bx = room.key == "north_road" and room.minX + 2620 or room.minX + 620 -- 650
		return { -- 651
			x = bx, -- 651
			y = 92, -- 651
			keyTag = "E", -- 651
			label = "在工台改制火铳", -- 651
			urgent = false -- 651
		} -- 651
	end -- 651
	if (room.key == "escort2" or room.key == "escort3" or room.key == "escort4" or room.key == "escort5") and p.carryOn then -- 653
		local hasAliveEnemy = false -- 654
		local ei = 0 -- 655
		do -- 655
			ei = 0 -- 656
			while ei < #p.enemies do -- 656
				if p.enemies[ei + 1].alive then -- 657
					hasAliveEnemy = true -- 658
					break -- 659
				end -- 659
				ei = ei + 1 -- 656
			end -- 656
		end -- 656
		local nearExit = room.campaign ~= nil and room.campaign.exitX - player.x <= 280 -- 662
		if not hasAliveEnemy or nearExit then -- 663
			return { -- 664
				x = player.x, -- 664
				y = player.y + player.h + 24, -- 664
				keyTag = "→", -- 664
				label = "带她走到出口", -- 664
				urgent = false -- 664
			} -- 664
		end -- 664
	end -- 664
	local cart = room.cart -- 668
	if (room.key == "checkpoint" or room.key == "outside" or room.key == "c2-granary" or room.key == "city_night" or room.key == "tutorial" and not p.childMode) and not p.cartDocked and cart.bodyW > 0 then -- 669
		local handleX = p.cartAxle + cart.handleOffset -- 670
		if p.gripping or p:cartHandleInReach() then -- 671
			return { -- 672
				x = handleX, -- 673
				y = cart.baseY + (cart.depth or 0) * DEPTH_Y_SCALE + cart.wheelR + cart.bodyH + 46, -- 674
				keyTag = (room.key == "c2-granary" or room.key == "city_night") and "E 握柄 + D" or "按住 E + D", -- 675
				label = room.key == "outside" and "向前拉车" or "向前推车", -- 676
				urgent = false -- 677
			} -- 677
		end -- 677
		if room.key == "outside" then -- 680
			return { -- 681
				x = handleX, -- 682
				y = cart.baseY + cart.bodyH + 36, -- 682
				keyTag = player.x > handleX and "←" or "→", -- 683
				label = "红布车右柄", -- 683
				urgent = false -- 683
			} -- 683
		end -- 683
	end -- 683
	if room.key == "outside" and p.cartDocked and p.checkpoint < room.arch.x1 and player.y > room.arch.y + 22 then -- 687
		local stairs = room.stairs[1] -- 688
		if stairs ~= nil then -- 689
			return { -- 690
				x = stairs.x0, -- 690
				y = stairs.y0 + 30, -- 690
				keyTag = "←", -- 690
				label = "从石阶下到地面", -- 690
				urgent = false -- 690
			} -- 690
		end -- 690
	end -- 690
	local mechanism = p:nearbyCampaignMechanism() -- 694
	if (mechanism and mechanism.interact) ~= nil then -- 695
		local kind = mechanism.interact.kind -- 696
		local label = kind == "open_board" and "放下窗板" or (kind == "lower_curtain" and "放下木帘" or "抬起门锁") -- 697
		return { -- 698
			x = (mechanism.x0 + mechanism.x1) / 2, -- 698
			y = mechanism.y1 + 24, -- 698
			keyTag = "E", -- 698
			label = label, -- 698
			urgent = true -- 698
		} -- 698
	end -- 698
	local isBottleRoom = room.key == "village" or room.key == "tutorial" and p.childMode -- 701
	if isBottleRoom and p.scavChase then -- 702
		local ____player_crouch_15 -- 703
		if player.crouch then -- 703
			____player_crouch_15 = nil -- 703
		else -- 703
			____player_crouch_15 = { -- 703
				x = player.x, -- 704
				y = player.y + player.h + 22, -- 704
				keyTag = "按住 Ctrl", -- 704
				label = "蹲下躲避", -- 704
				urgent = true -- 704
			} -- 704
		end -- 704
		return ____player_crouch_15 -- 703
	end -- 703
	if isBottleRoom and not p.passed then -- 708
		local bottle = room.bottle -- 709
		if p.hasBottle then -- 710
			return { -- 711
				x = player.x, -- 712
				y = player.y + player.h + 26, -- 712
				keyTag = p.aimHold >= 0.12 and "松开 F" or "按住 F", -- 713
				label = p.aimHold >= 0.12 and "投瓶" or "瞄准铁盆", -- 714
				urgent = false -- 714
			} -- 714
		end -- 714
		if bottle ~= nil and p:canPickUpBottle() then -- 717
			return { -- 718
				x = bottle.x, -- 718
				y = bottle.y + 36, -- 718
				keyTag = "E", -- 718
				label = "拾起瓶子", -- 718
				urgent = false -- 718
			} -- 718
		end -- 718
	end -- 718
	local arch = room.arch -- 722
	local archDepthOk = arch.depth == nil or player.depth >= arch.depth.min - 12 and player.depth <= arch.depth.max + 12 -- 723
	if (isBottleRoom or room.key == "outside" and p.cartDocked) and arch.h > 0 and not player.crouch and player.y <= arch.y + 28 and player.x >= arch.x0 - 56 and player.x < arch.x1 and archDepthOk then -- 725
		return { -- 728
			x = (arch.x0 + arch.x1) * 0.5, -- 729
			y = arch.y + arch.h + 44, -- 729
			keyTag = "按住 Ctrl", -- 730
			label = room.key == "village" and "蹲着钻过桌下" or "蹲着穿过拱洞", -- 730
			urgent = false -- 730
		} -- 730
	end -- 730
	local ____opt_16 = room.story -- 734
	local museum = ____opt_16 and ____opt_16.museum -- 734
	if room.key == "museum" and museum ~= nil then -- 735
		if p.phase == "museum-cabinet" then -- 736
			return { -- 737
				x = museum.cabinetX, -- 737
				y = 64 + 44, -- 737
				keyTag = "E", -- 737
				label = "玻璃柜前 · 收枪入袖", -- 737
				urgent = true -- 737
			} -- 737
		end -- 737
		if p.phase == "museum-hall" then -- 739
			local reachedHall = player.x >= p.ox + museum.hallX -- 740
			return { -- 741
				x = museum.hallX, -- 742
				y = 120, -- 743
				keyTag = reachedHall and "E" or "走到", -- 744
				label = reachedHall and "西厅那头 · 倾听脚步" or "西厅那头 · 孩子的脚步", -- 745
				urgent = reachedHall -- 746
			} -- 746
		end -- 746
		if p.phase == "museum-lamp" then -- 749
			return { -- 750
				x = museum.lampX, -- 750
				y = 120, -- 750
				keyTag = "E", -- 750
				label = "末厅 · 把灯转向西窗", -- 750
				urgent = true -- 750
			} -- 750
		end -- 750
		if p.phase == "museum-return" then -- 752
			return { -- 753
				x = museum.cabinetX, -- 753
				y = 64 + 44, -- 753
				keyTag = "E", -- 753
				label = "回柜边 · 轻敲两下", -- 753
				urgent = true -- 753
			} -- 753
		end -- 753
		if p.phase == "museum-done" then -- 755
			return { -- 756
				x = museum.cabinetX, -- 756
				y = 64 + 44, -- 756
				keyTag = "E", -- 756
				label = "回柜边 · 灯还亮着", -- 756
				urgent = false -- 756
			} -- 756
		end -- 756
		return nil -- 758
	end -- 758
	local ____opt_18 = room.story -- 761
	local tower = ____opt_18 and ____opt_18.tower -- 761
	if p.phase == "tower-wait" and tower ~= nil then -- 762
		local near = p:isNearTowerDoor() -- 763
		return { -- 764
			x = tower.doorX, -- 764
			y = 127, -- 764
			keyTag = near and "E" or "→", -- 764
			label = near and "敲木门" or "走到木门前", -- 764
			urgent = false -- 764
		} -- 764
	end -- 764
	if p.phase == "tower-enter" then -- 766
		return { -- 767
			x = p.ox + 605, -- 767
			y = 64, -- 767
			keyTag = "→", -- 767
			label = "跨过门槛 · 走到值夜桌前", -- 767
			urgent = false -- 767
		} -- 767
	end -- 767
	if p.phase == "tower-desk" then -- 769
		if not p:isNearTowerDesk() then -- 770
			return { -- 771
				x = p.ox + 605, -- 771
				y = 64, -- 771
				keyTag = "→", -- 771
				label = "走近值夜桌交物", -- 771
				urgent = false -- 771
			} -- 771
		end -- 771
		return { -- 773
			x = p.ox + 605, -- 774
			y = 64, -- 774
			keyTag = "按住 E", -- 774
			label = "交出红布袋、铜腰牌与纸条", -- 774
			progress = p.deskHold / 36, -- 775
			urgent = true -- 775
		} -- 775
	end -- 775
	if p.phase == "tower-given" then -- 778
		return { -- 779
			x = p.ox + 605, -- 779
			y = 64, -- 779
			keyTag = "", -- 779
			label = "看登记簿 · 西窗的灯", -- 779
			urgent = false -- 779
		} -- 779
	end -- 779
	if room.key ~= "prologue" and not p:isPrologueLike() and not p.childMode and p.coverNear and not p.coverHug and not p.gripping and p.escort.state ~= "calming" and (gate == nil or p.phase == "gate-hold" or p.phase == "city-explore") then -- 782
		return { -- 784
			x = player.x, -- 785
			y = player.y + player.depth * DEPTH_Y_SCALE + player.h + 25, -- 785
			keyTag = "按住 Shift", -- 786
			label = "贴靠掩体", -- 786
			urgent = gate ~= nil -- 786
		} -- 786
	end -- 786
	return nil -- 789
end -- 566
return ____exports -- 566
