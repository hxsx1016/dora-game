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
	if p ~= nil then -- 251
		local i = 0 -- 253
		do -- 253
			i = 0 -- 254
			while i < #p.enemies do -- 254
				local ____self_prevAliveMask_1 = self.prevAliveMask -- 254
				____self_prevAliveMask_1[#____self_prevAliveMask_1 + 1] = p.enemies[i + 1].alive -- 255
				i = i + 1 -- 254
			end -- 254
		end -- 254
	end -- 254
end -- 236
function PlayAdapter.prototype.sample(self, p) -- 261
	local roomChanged = self.prevRoomKey ~= "" and self.prevRoomKey ~= p.room.key -- 262
	if roomChanged then -- 262
		self:reset(p) -- 264
	end -- 264
	local rawEvents = p:drainEvents() -- 267
	if #rawEvents > 1 then -- 267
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
			if wasAlive and not p.enemies[i + 1].alive then -- 279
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
		if event.name == "knock" then -- 354
			knockPulse = true -- 357
			local x = event.data.x -- 358
			knockX = type(x) == "number" and x or p.player.x -- 359
			knockY = p.escort.state == "calming" and p.partner.y + p.partner.depth * DEPTH_Y_SCALE + 28 or p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.55 -- 360
		elseif event.name == "actorHit" or event.name == "gateFailed" then -- 360
			playerHit = true -- 364
		elseif event.name == "coverBlocked" then -- 364
			coverDeflect = true -- 366
		elseif event.name == "bottleLanded" then -- 366
			bottleLanded = true -- 368
			if type(event.data.x) == "number" then -- 368
				bottleLandX = event.data.x -- 370
			end -- 370
			if type(event.data.y) == "number" then -- 370
				bottleLandY = event.data.y -- 373
			end -- 373
		elseif event.name == "cartDocked" then -- 373
			cartJustDocked = true -- 376
		elseif event.name == "roomChange" then -- 376
			migratedRoomChange = true -- 378
		elseif event.name == "storyRouteLocked" then -- 378
			storyRouteLocked = true -- 380
		elseif event.name == "gateCountDone" and p.storyRoute == "soldier" then -- 380
			gateRested = true -- 382
		elseif event.name == "handHeld" then -- 382
			handJustTied = true -- 384
		elseif event.name == "handRelease" then -- 384
			handReleased = true -- 386
		elseif event.name == "storyLine" then -- 386
			storyLine = true -- 388
			storyLineText = type(event.data.text) == "string" and event.data.text or "" -- 389
		elseif event.name == "storyExit" then -- 389
			storyExit = true -- 391
			storyExitRoute = type(event.data.route) == "string" and event.data.route or "" -- 392
		elseif event.name == "carryStart" then -- 392
			carryStarted = true -- 394
		elseif event.name == "reloadOpen" then -- 394
			reloadOpened = true -- 396
		elseif event.name == "reloadSolved" then -- 396
			reloadSolved = true -- 398
			reloadEffect = type(event.data.effect) == "string" and event.data.effect or "" -- 399
		elseif event.name == "reloadApplied" then -- 399
			reloadApplied = true -- 401
			reloadAppliedEffect = type(event.data.effect) == "string" and event.data.effect or "" -- 402
		elseif event.name == "reloadTimeout" then -- 402
			reloadTimeout = true -- 404
		elseif event.name == "reloadInvalid" then -- 404
			reloadInvalid = true -- 406
		elseif event.name == "segmentDone" then -- 406
			segmentDone = true -- 408
			segmentKey = type(event.data.room) == "string" and event.data.room or "" -- 409
			segmentNext = type(event.data.next) == "string" and event.data.next or "" -- 410
		elseif event.name == "benchOpen" then -- 410
			benchOpened = true -- 412
		elseif event.name == "benchCraft" then -- 412
			benchCrafted = true -- 414
			benchCraftedWeapon = type(event.data.weapon) == "string" and event.data.weapon or "" -- 415
		elseif event.name == "benchEquip" then -- 415
			benchEquipped = true -- 417
		elseif event.name == "benchClose" then -- 417
			benchClosed = true -- 419
		elseif event.name == "benchRejected" then -- 419
			benchRejected = true -- 421
			benchRejectReason = type(event.data.reason) == "string" and event.data.reason or "" -- 422
		elseif event.name == "museumStep" then -- 422
			museumStep = true -- 424
			museumStepName = type(event.data.step) == "string" and event.data.step or "" -- 425
		elseif event.name == "museumDone" then -- 425
			museumDone = true -- 427
		elseif event.name == "storyBeat" then -- 427
			if event.data.beat == "talent_picked" then -- 427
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
		elseif event.name == "endingReached" then -- 438
			endingReached = true -- 441
			ending = type(event.data.ending) == "string" and event.data.ending or "" -- 442
			endingOfficial = event.data.official == true -- 443
			endingLines = __TS__ArrayIsArray(event.data.lines) and __TS__ArrayMap( -- 444
				event.data.lines, -- 445
				function(____, v) return type(v) == "string" and v or "" end -- 445
			) or ({}) -- 445
		elseif event.name == "campaignFailed" and event.data.reset == true then -- 445
			campaignFailedReset = true -- 448
			fallenBuild = event.data.fallenBuild -- 449
			campaignFailedRoom = type(event.data.room) == "string" and event.data.room or "" -- 450
		elseif event.name == "pickup" then -- 450
			pickupTaken = true -- 452
			pickupKind = type(event.data.kind) == "string" and event.data.kind or "" -- 453
			pickupLabel = type(event.data.label) == "string" and event.data.label or "" -- 454
		elseif event.name == "pickupRejected" then -- 454
			pickupRejected = true -- 456
			pickupRejectedKind = type(event.data.kind) == "string" and event.data.kind or "" -- 457
		elseif event.name == "craftStart" then -- 457
			craftStarted = true -- 459
		elseif event.name == "craftDone" then -- 459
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
			local ____self_prevAliveMask_3 = self.prevAliveMask -- 480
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
	if p.paused or not player.alive then -- 568
		return nil -- 570
	end -- 570
	if (room.key == "prologue" or room.key == "city_night") and p.phase == "prologue-wait" then -- 570
		local ____opt_9 = room.story -- 570
		local ____opt_7 = ____opt_9 and ____opt_9.prologue -- 570
		local reach = ____opt_7 and ____opt_7.giveReach or 46 -- 574
		if math.abs(player.x - p.partner.x) <= reach and inReachDepth(player.depth, p.partner.depth) then -- 574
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
	if not p.childMode and p.escort.state == "frozen" then -- 578
		if math.abs(player.x - p.partner.x) <= CALM_REACH and inReachDepth(player.depth, p.partner.depth) then -- 578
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
	local ____opt_11 = room.story -- 585
	local gate = ____opt_11 and ____opt_11.gate -- 588
	if gate ~= nil then -- 588
		if p.phase == "gate-idle" then -- 588
			local atWait = p:isGatePartnerReady() -- 591
			local nearWinch = p:isNearGateWinchZone() -- 592
			local atWinch = p:isAtGateWinch() -- 593
			local winchOnRight = player.x < gate.winchX -- 594
			local dirTag = winchOnRight and "→" or "←" -- 595
			if p.gateNeedConfirm then -- 595
				if nearWinch and atWait then -- 595
					return { -- 598
						x = gate.winchX, -- 598
						y = 84, -- 598
						keyTag = "E", -- 598
						label = "重新守门", -- 598
						urgent = true -- 598
					} -- 598
				end -- 598
				if atWait then -- 598
					return { -- 601
						x = player.x, -- 602
						y = player.y + player.h + 24, -- 603
						keyTag = dirTag, -- 604
						label = winchOnRight and "前往右侧绞盘重新守门" or "回左侧绞盘重新守门", -- 605
						urgent = true -- 606
					} -- 606
				end -- 606
			elseif atWait then -- 606
				if nearWinch and not atWinch then -- 606
					return { -- 611
						x = gate.winchX, -- 611
						y = 84, -- 611
						keyTag = "E", -- 611
						label = "启动绞盘守门", -- 611
						urgent = true -- 611
					} -- 611
				end -- 611
				if not nearWinch then -- 611
					return { -- 614
						x = player.x, -- 615
						y = player.y + player.h + 24, -- 616
						keyTag = dirTag, -- 617
						label = winchOnRight and "小满已就位 · 前往右侧绞盘" or "小满已就位 · 回左侧绞盘", -- 618
						urgent = true -- 619
					} -- 619
				end -- 619
			end -- 619
		end -- 619
		if p.phase == "gate-send" and math.abs(player.x - gate.doorX) <= 60 and inReachDepth(player.depth) then -- 619
			return { -- 625
				x = gate.doorX, -- 625
				y = 98, -- 625
				keyTag = "E", -- 625
				label = "送小满出城", -- 625
				urgent = true -- 625
			} -- 625
		end -- 625
		if p.phase == "gate-wait" then -- 625
			local ratio = math.max( -- 629
				0, -- 629
				math.min(1, p.handTicks / p.handNeedTicks) -- 629
			) -- 629
			return { -- 630
				x = gate.doorX + 30, -- 631
				y = 96, -- 631
				keyTag = p.handArmed and "按住 E" or "松开再按住 E", -- 632
				label = p.handTicks > 0 and "牵起小满" or "把手伸给她", -- 633
				urgent = p.handArmed, -- 634
				progress = ratio -- 634
			} -- 634
		end -- 634
		if p.phase == "gate-hand" then -- 634
			return { -- 638
				x = gate.doorX + 30, -- 638
				y = 96, -- 638
				keyTag = "E", -- 638
				label = "我们走吧。", -- 638
				urgent = false -- 638
			} -- 638
		end -- 638
		if p.phase == "gate-walk" then -- 638
			return { -- 641
				x = player.x, -- 641
				y = player.y + player.h + 22, -- 641
				keyTag = "→", -- 641
				label = "走向城外", -- 641
				urgent = false -- 641
			} -- 641
		end -- 641
	end -- 641
	if p.reloadOpen then -- 641
		local need = math.max( -- 647
			1, -- 647
			p:reloadNeedTicks() -- 647
		) -- 647
		local ratio = math.max( -- 648
			0, -- 648
			math.min(1, p.reloadAnswerTicks / need) -- 648
		) -- 648
		return { -- 649
			x = player.x, -- 650
			y = player.y + player.depth * DEPTH_Y_SCALE + player.h + 34, -- 650
			keyTag = "连线", -- 651
			label = "画到枪机复位", -- 651
			urgent = p.reloadAnswerTicks > need * 0.7, -- 651
			progress = ratio -- 651
		} -- 651
	end -- 651
	if p.reloadPendingEffect ~= "" then -- 651
		return { -- 655
			x = player.x, -- 656
			y = player.y + player.depth * DEPTH_Y_SCALE + player.h + 34, -- 656
			keyTag = "左键", -- 657
			label = "枪机已上势 · 打下一枪", -- 657
			urgent = false -- 657
		} -- 657
	end -- 657
	if room.key == "gatepath" and not p.carryOn then -- 657
		return { -- 661
			x = player.x, -- 661
			y = player.y + player.h + 24, -- 661
			keyTag = "→", -- 661
			label = "走到高石阶", -- 661
			urgent = false -- 661
		} -- 661
	end -- 661
	if p:inCraftBenchReach() then -- 661
		local bx = room.key == "north_road" and room.minX + 2620 or room.minX + 620 -- 664
		return { -- 665
			x = bx, -- 665
			y = 92, -- 665
			keyTag = "E", -- 665
			label = "在工台改制火铳", -- 665
			urgent = false -- 665
		} -- 665
	end -- 665
	if (room.key == "escort2" or room.key == "escort3" or room.key == "escort4" or room.key == "escort5") and p.carryOn then -- 665
		local hasAliveEnemy = false -- 668
		local ei = 0 -- 669
		do -- 669
			ei = 0 -- 670
			while ei < #p.enemies do -- 670
				if p.enemies[ei + 1].alive then -- 670
					hasAliveEnemy = true -- 672
					break -- 673
				end -- 673
				ei = ei + 1 -- 670
			end -- 670
		end -- 670
		local nearExit = room.campaign ~= nil and room.campaign.exitX - player.x <= 280 -- 676
		if not hasAliveEnemy or nearExit then -- 676
			return { -- 678
				x = player.x, -- 678
				y = player.y + player.h + 24, -- 678
				keyTag = "→", -- 678
				label = "带她走到出口", -- 678
				urgent = false -- 678
			} -- 678
		end -- 678
	end -- 678
	local cart = room.cart -- 682
	if (room.key == "checkpoint" or room.key == "outside" or room.key == "c2-granary" or room.key == "city_night" or room.key == "tutorial" and not p.childMode) and not p.cartDocked and cart.bodyW > 0 then -- 682
		local handleX = p.cartAxle + cart.handleOffset -- 684
		if p.gripping or p:cartHandleInReach() then -- 684
			return { -- 686
				x = handleX, -- 687
				y = cart.baseY + (cart.depth or 0) * DEPTH_Y_SCALE + cart.wheelR + cart.bodyH + 46, -- 688
				keyTag = (room.key == "c2-granary" or room.key == "city_night") and "E 握柄 + D" or "按住 E + D", -- 689
				label = room.key == "outside" and "向前拉车" or "向前推车", -- 690
				urgent = false -- 691
			} -- 691
		end -- 691
	end -- 691
	if room.key == "outside" and p.cartDocked and p.checkpoint < room.arch.x1 and player.y > room.arch.y + 22 then -- 691
		local stairs = room.stairs[1] -- 696
		if stairs ~= nil then -- 696
			return { -- 698
				x = stairs.x0, -- 698
				y = stairs.y0 + 30, -- 698
				keyTag = "←", -- 698
				label = "从石阶下到地面", -- 698
				urgent = false -- 698
			} -- 698
		end -- 698
	end -- 698
	local mechanism = p:nearbyCampaignMechanism() -- 702
	if (mechanism and mechanism.interact) ~= nil then -- 702
		local kind = mechanism.interact.kind -- 704
		local label = kind == "open_board" and "放下窗板" or (kind == "lower_curtain" and "放下木帘" or "抬起门锁") -- 705
		return { -- 706
			x = (mechanism.x0 + mechanism.x1) / 2, -- 706
			y = mechanism.y1 + 24, -- 706
			keyTag = "E", -- 706
			label = label, -- 706
			urgent = true -- 706
		} -- 706
	end -- 706
	local isBottleRoom = room.key == "village" or room.key == "tutorial" and p.childMode -- 709
	if isBottleRoom and p.scavChase then -- 709
		local ____player_crouch_15 -- 711
		if player.crouch then -- 711
			____player_crouch_15 = nil -- 711
		else -- 711
			____player_crouch_15 = { -- 711
				x = player.x, -- 712
				y = player.y + player.h + 22, -- 712
				keyTag = "按住 Ctrl", -- 712
				label = "蹲下躲避", -- 712
				urgent = true -- 712
			} -- 712
		end -- 712
		return ____player_crouch_15 -- 711
	end -- 711
	if isBottleRoom and not p.passed then -- 711
		local bottle = room.bottle -- 717
		if p.hasBottle then -- 717
			return { -- 719
				x = player.x, -- 720
				y = player.y + player.h + 26, -- 720
				keyTag = p.aimHold >= 0.12 and "松开 F" or "按住 F", -- 721
				label = p.aimHold >= 0.12 and "投瓶" or "瞄准铁盆", -- 722
				urgent = false -- 722
			} -- 722
		end -- 722
		if bottle ~= nil and p:canPickUpBottle() then -- 722
			return { -- 726
				x = bottle.x, -- 726
				y = bottle.y + 36, -- 726
				keyTag = "E", -- 726
				label = "拾起瓶子", -- 726
				urgent = false -- 726
			} -- 726
		end -- 726
	end -- 726
	local arch = room.arch -- 730
	local archDepthOk = arch.depth == nil or player.depth >= arch.depth.min - 12 and player.depth <= arch.depth.max + 12 -- 731
	if (isBottleRoom or room.key == "outside" and p.cartDocked) and arch.h > 0 and not player.crouch and player.y <= arch.y + 28 and player.x >= arch.x0 - 56 and player.x < arch.x1 and archDepthOk then -- 731
		return { -- 736
			x = (arch.x0 + arch.x1) * 0.5, -- 737
			y = arch.y + arch.h + 44, -- 737
			keyTag = "按住 Ctrl", -- 738
			label = room.key == "village" and "蹲着钻过桌下" or "蹲着穿过拱洞", -- 738
			urgent = false -- 738
		} -- 738
	end -- 738
	local ____opt_16 = room.story -- 738
	local museum = ____opt_16 and ____opt_16.museum -- 742
	if room.key == "museum" and museum ~= nil then -- 742
		local cabX = p.ox + 638 -- 744
		local lampX = p.ox + 1140 -- 745
		if p.phase == "museum-cabinet" then -- 745
			return { -- 747
				x = cabX, -- 747
				y = 64 + 44, -- 747
				keyTag = "E", -- 747
				label = "主展柜前 · 收枪观展", -- 747
				urgent = true -- 747
			} -- 747
		end -- 747
		if p.phase == "museum-hall" then -- 747
			local nearLamp = player.x >= p.ox + 1058 -- 750
			return { -- 751
				x = lampX, -- 752
				y = 120, -- 753
				keyTag = nearLamp and "E" or "→", -- 754
				label = nearLamp and "末厅 · 把灯转向西窗" or "沿展厅观展 · 前往末厅西窗", -- 755
				urgent = nearLamp -- 756
			} -- 756
		end -- 756
		if p.phase == "museum-lamp" then -- 756
			return { -- 760
				x = lampX, -- 760
				y = 120, -- 760
				keyTag = "E", -- 760
				label = "末厅 · 把灯转向西窗", -- 760
				urgent = true -- 760
			} -- 760
		end -- 760
		if p.phase == "museum-return" then -- 760
			return { -- 763
				x = cabX, -- 763
				y = 64 + 44, -- 763
				keyTag = "E", -- 763
				label = "回柜边 · 轻敲两下", -- 763
				urgent = true -- 763
			} -- 763
		end -- 763
		if p.phase == "museum-done" then -- 763
			return { -- 766
				x = cabX, -- 766
				y = 64 + 44, -- 766
				keyTag = "E", -- 766
				label = "回柜边 · 灯还亮着", -- 766
				urgent = false -- 766
			} -- 766
		end -- 766
		return nil -- 768
	end -- 768
	local ____opt_18 = room.story -- 768
	local tower = ____opt_18 and ____opt_18.tower -- 771
	if p.phase == "tower-wait" and tower ~= nil then -- 771
		local near = p:isNearTowerDoor() -- 773
		return { -- 774
			x = tower.doorX, -- 774
			y = 127, -- 774
			keyTag = near and "E" or "→", -- 774
			label = near and "敲木门" or "走到木门前", -- 774
			urgent = false -- 774
		} -- 774
	end -- 774
	if p.phase == "tower-enter" then -- 774
		return { -- 777
			x = p.ox + 605, -- 777
			y = 64, -- 777
			keyTag = "→", -- 777
			label = "跨过门槛 · 走到值夜桌前", -- 777
			urgent = false -- 777
		} -- 777
	end -- 777
	if p.phase == "tower-desk" then -- 777
		if not p:isNearTowerDesk() then -- 777
			return { -- 781
				x = p.ox + 605, -- 781
				y = 64, -- 781
				keyTag = "→", -- 781
				label = "走近值夜桌交物", -- 781
				urgent = false -- 781
			} -- 781
		end -- 781
		return { -- 783
			x = p.ox + 605, -- 784
			y = 64, -- 784
			keyTag = "按住 E", -- 784
			label = "交出红布袋、铜腰牌与纸条", -- 784
			progress = p.deskHold / 36, -- 785
			urgent = true -- 785
		} -- 785
	end -- 785
	if p.phase == "tower-given" then -- 785
		return { -- 789
			x = p.ox + 605, -- 789
			y = 64, -- 789
			keyTag = "", -- 789
			label = "看登记簿 · 西窗的灯", -- 789
			urgent = false -- 789
		} -- 789
	end -- 789
	if room.key ~= "prologue" and not p:isPrologueLike() and not p.childMode and p.coverNear and not p.coverHug and not p.gripping and p.escort.state ~= "calming" and (gate == nil or p.phase == "gate-hold" or p.phase == "city-explore") then -- 789
		return { -- 794
			x = player.x, -- 795
			y = player.y + player.depth * DEPTH_Y_SCALE + player.h + 25, -- 795
			keyTag = "按住 Shift", -- 796
			label = "贴靠掩体", -- 796
			urgent = gate ~= nil -- 796
		} -- 796
	end -- 796
	return nil -- 799
end -- 566
return ____exports -- 566