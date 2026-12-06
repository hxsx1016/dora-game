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
local inReachDepth = ____depth.inReachDepth -- 10
function ____exports.createEmptyFrameEvents(roomSessionId, eventSeq, checkpoint) -- 115
	return { -- 120
		shotFired = false, -- 121
		shotHit = false, -- 122
		shotTrace = nil, -- 123
		enemyKilledX = -9999, -- 124
		enemyKilledY = 0, -- 125
		playerHit = false, -- 126
		coverDeflect = false, -- 127
		grazeDodge = false, -- 128
		kegExploded = false, -- 129
		kegExplodeX = 0, -- 130
		kegExplodeY = 0, -- 131
		kegExplodeDepth = 0, -- 132
		rollStarted = false, -- 133
		knockPulse = false, -- 134
		knockX = 0, -- 135
		knockY = 0, -- 136
		bottleLanded = false, -- 137
		bottleLandX = -1, -- 138
		bottleLandY = 0, -- 139
		cartJustDocked = false, -- 140
		checkpointJustHit = false, -- 141
		caughtTriggered = false, -- 142
		phaseChanged = false, -- 143
		roomChanged = false, -- 144
		gateWaveSpawned = false, -- 145
		storyRouteLocked = false, -- 146
		storyRoute = "", -- 147
		gateRested = false, -- 148
		handJustTied = false, -- 149
		handReleased = false, -- 150
		storyLine = false, -- 151
		storyLineText = "", -- 152
		storyExit = false, -- 153
		storyExitRoute = "", -- 154
		carryStarted = false, -- 155
		reloadOpened = false, -- 156
		reloadSolved = false, -- 157
		reloadEffect = "", -- 158
		reloadApplied = false, -- 159
		reloadAppliedEffect = "", -- 160
		reloadTimeout = false, -- 161
		reloadInvalid = false, -- 162
		segmentDone = false, -- 163
		segmentKey = "", -- 164
		segmentNext = "", -- 165
		benchOpened = false, -- 166
		benchCrafted = false, -- 167
		benchCraftedWeapon = "", -- 168
		benchEquipped = false, -- 169
		benchClosed = false, -- 170
		benchRejected = false, -- 171
		benchRejectReason = "", -- 172
		endingReached = false, -- 173
		ending = "", -- 174
		endingOfficial = false, -- 175
		endingLines = {}, -- 176
		museumStep = false, -- 177
		museumStepName = "", -- 178
		museumDone = false, -- 179
		storyBeats = {}, -- 180
		talentPicked = false, -- 181
		talentPickedId = "", -- 182
		talentPickedRank = 0, -- 183
		campaignFailedReset = false, -- 184
		campaignFailedRoom = "", -- 185
		pickupTaken = false, -- 186
		pickupKind = "", -- 187
		pickupLabel = "", -- 188
		pickupRejected = false, -- 189
		pickupRejectedKind = "", -- 190
		craftStarted = false, -- 191
		craftDone = false, -- 192
		rawEvents = {}, -- 193
		eventSeq = eventSeq, -- 194
		roomSessionId = roomSessionId, -- 195
		checkpoint = checkpoint, -- 196
		eventSummary = {} -- 197
	} -- 197
end -- 115
____exports.PlayAdapter = __TS__Class() -- 212
local PlayAdapter = ____exports.PlayAdapter -- 212
PlayAdapter.name = "PlayAdapter" -- 212
function PlayAdapter.prototype.____constructor(self) -- 212
	self.prevRoomKey = "" -- 213
	self.prevPhase = "" -- 214
	self.prevHp = 3 -- 215
	self.prevCoveredFlash = 0 -- 217
	self.prevRollT = 0 -- 218
	self.prevCalmTick = 0 -- 219
	self.prevKnocks = 0 -- 220
	self.prevBottleLandT = 0 -- 221
	self.prevCartDocked = false -- 222
	self.prevCheckpoint = -1 -- 223
	self.prevCaughtT = 0 -- 224
	self.prevGateSpawned = 0 -- 225
	self.prevAliveMask = {} -- 226
	self.roomSessionId = 0 -- 227
	self.eventSeq = 0 -- 228
end -- 212
function PlayAdapter.prototype.getRoomSessionId(self) -- 230
	return self.roomSessionId -- 231
end -- 230
function PlayAdapter.prototype.getEventSeq(self) -- 234
	return self.eventSeq -- 235
end -- 234
function PlayAdapter.prototype.emptyFrame(self, p) -- 238
	return ____exports.createEmptyFrameEvents(self.roomSessionId, self.eventSeq, p ~= nil and p.checkpoint or -1) -- 239
end -- 238
function PlayAdapter.prototype.reset(self, p) -- 246
	self.roomSessionId = self.roomSessionId + 1 -- 247
	self.prevRoomKey = p ~= nil and p.room.key or "" -- 248
	self.prevPhase = p ~= nil and p.phase or "" -- 249
	self.prevHp = p ~= nil and p.hp or 3 -- 250
	self.prevTrace = nil -- 251
	self.prevCoveredFlash = 0 -- 252
	self.prevRollT = 0 -- 253
	self.prevCalmTick = 0 -- 254
	self.prevKnocks = 0 -- 255
	self.prevBottleLandT = 0 -- 256
	local ____temp_0 -- 257
	if p ~= nil then -- 257
		____temp_0 = p.cartDocked -- 257
	else -- 257
		____temp_0 = false -- 257
	end -- 257
	self.prevCartDocked = ____temp_0 -- 257
	self.prevCheckpoint = p ~= nil and p.checkpoint or -1 -- 258
	self.prevCaughtT = 0 -- 259
	self.prevGateSpawned = p ~= nil and p.gateSpawned or 0 -- 260
	self.prevAliveMask = {} -- 261
	if p ~= nil then -- 261
		local i = 0 -- 263
		do -- 263
			i = 0 -- 264
			while i < #p.enemies do -- 264
				local ____self_prevAliveMask_1 = self.prevAliveMask -- 264
				____self_prevAliveMask_1[#____self_prevAliveMask_1 + 1] = p.enemies[i + 1].alive -- 265
				i = i + 1 -- 264
			end -- 264
		end -- 264
	end -- 264
end -- 246
function PlayAdapter.prototype.sample(self, p) -- 271
	local roomChanged = self.prevRoomKey ~= "" and self.prevRoomKey ~= p.room.key -- 272
	if roomChanged then -- 272
		self:reset(p) -- 274
	end -- 274
	local rawEvents = p:drainEvents() -- 277
	if #rawEvents > 1 then -- 277
		__TS__ArraySort( -- 280
			rawEvents, -- 280
			function(____, a, b) return a.seq ~= b.seq and a.seq - b.seq or a.tick - b.tick end -- 280
		) -- 280
	end -- 280
	local eventSummary = {} -- 282
	local shotFired = p.trace ~= nil and p.trace ~= self.prevTrace -- 283
	local shotHit = shotFired and p.trace ~= nil and p.trace.hit -- 284
	local enemyKilledX = -9999 -- 285
	local enemyKilledY = 0 -- 286
	local i = 0 -- 287
	do -- 287
		i = 0 -- 288
		while i < #p.enemies do -- 288
			local ____temp_2 -- 289
			if i < #self.prevAliveMask then -- 289
				____temp_2 = self.prevAliveMask[i + 1] -- 289
			else -- 289
				____temp_2 = true -- 289
			end -- 289
			local wasAlive = ____temp_2 -- 289
			if wasAlive and not p.enemies[i + 1].alive then -- 289
				enemyKilledX = p.enemies[i + 1].x -- 291
				enemyKilledY = p.enemies[i + 1].y + p.enemies[i + 1].h * 0.55 -- 292
			end -- 292
			i = i + 1 -- 288
		end -- 288
	end -- 288
	local playerHit = p.hp < self.prevHp or self.prevPhase == "gate-hold" and p.phase == "gate-idle" and p.gateNeedConfirm -- 296
	local coverDeflect = p.coveredFlash > self.prevCoveredFlash + 0.05 -- 297
	local grazeDodge = false -- 298
	local kegExploded = false -- 299
	local kegExplodeX = 0 -- 300
	local kegExplodeY = 0 -- 301
	local kegExplodeDepth = 0 -- 302
	local rollStarted = p.player.rollT > 0 and self.prevRollT <= 0 -- 303
	local knockPulse = false -- 306
	local knockX = p.player.x -- 307
	local knockY = p.player.y + p.player.h * 0.5 -- 308
	local bottleLanded = p.bottleLandT > self.prevBottleLandT + 0.1 and p.bottleLandX >= 0 -- 310
	local bottleLandX = p.bottleLandX -- 311
	local bottleLandY = p.bottleLandY -- 312
	local cartJustDocked = p.cartDocked and not self.prevCartDocked -- 313
	local checkpointJustHit = p.checkpoint >= 0 and p.checkpoint ~= self.prevCheckpoint -- 314
	local caughtTriggered = p.caughtT > 0 and self.prevCaughtT <= 0 -- 315
	local phaseChanged = self.prevPhase ~= "" and self.prevPhase ~= p.phase -- 316
	local gateWaveSpawned = p.gateSpawned > self.prevGateSpawned -- 317
	local migratedRoomChange = false -- 318
	local storyRouteLocked = false -- 320
	local gateRested = false -- 321
	local handJustTied = false -- 322
	local handReleased = false -- 323
	local storyLine = false -- 324
	local storyLineText = "" -- 325
	local storyExit = false -- 326
	local storyExitRoute = "" -- 327
	local carryStarted = false -- 328
	local reloadOpened = false -- 329
	local reloadSolved = false -- 330
	local reloadEffect = "" -- 331
	local reloadApplied = false -- 332
	local reloadAppliedEffect = "" -- 333
	local reloadTimeout = false -- 334
	local reloadInvalid = false -- 335
	local segmentDone = false -- 336
	local segmentKey = "" -- 337
	local segmentNext = "" -- 338
	local benchOpened = false -- 339
	local benchCrafted = false -- 340
	local benchCraftedWeapon = "" -- 341
	local benchEquipped = false -- 342
	local benchClosed = false -- 343
	local benchRejected = false -- 344
	local benchRejectReason = "" -- 345
	local endingReached = false -- 346
	local museumStep = false -- 347
	local museumStepName = "" -- 348
	local museumDone = false -- 349
	local ending = "" -- 350
	local endingOfficial = false -- 351
	local endingLines = {} -- 352
	local storyBeats = {} -- 353
	local talentPicked = false -- 354
	local talentPickedId = "" -- 355
	local talentPickedRank = 0 -- 356
	local campaignFailedReset = false -- 357
	local campaignFailedRoom = "" -- 358
	local fallenBuild -- 359
	local pickupTaken = false -- 360
	local pickupKind = "" -- 361
	local pickupLabel = "" -- 362
	local pickupRejected = false -- 363
	local pickupRejectedKind = "" -- 364
	local craftStarted = false -- 365
	local craftDone = false -- 366
	for ____, event in ipairs(rawEvents) do -- 367
		self.eventSeq = self.eventSeq + 1 -- 368
		eventSummary[#eventSummary + 1] = (((tostring(event.seq) .. "@") .. tostring(event.tick)) .. ":") .. event.name -- 369
		if event.name == "knock" then -- 369
			knockPulse = true -- 372
			local x = event.data.x -- 373
			knockX = type(x) == "number" and x or p.player.x -- 374
			knockY = p.escort.state == "calming" and p.partner.y + 28 or p.player.y + p.player.h * 0.55 -- 375
		elseif event.name == "actorHit" or event.name == "gateFailed" then -- 375
			playerHit = true -- 379
		elseif event.name == "coverBlocked" then -- 379
			coverDeflect = true -- 381
		elseif event.name == "grazeDodge" then -- 381
			grazeDodge = true -- 383
		elseif event.name == "kegExplode" then -- 383
			kegExploded = true -- 385
			kegExplodeX = type(event.data.x) == "number" and event.data.x or p.player.x -- 386
			kegExplodeY = type(event.data.y) == "number" and event.data.y or 0 -- 387
			kegExplodeDepth = type(event.data.depth) == "number" and event.data.depth or 0 -- 388
		elseif event.name == "bottleLanded" then -- 388
			bottleLanded = true -- 390
			if type(event.data.x) == "number" then -- 390
				bottleLandX = event.data.x -- 392
			end -- 392
			if type(event.data.y) == "number" then -- 392
				bottleLandY = event.data.y -- 395
			end -- 395
		elseif event.name == "cartDocked" then -- 395
			cartJustDocked = true -- 398
		elseif event.name == "roomChange" then -- 398
			migratedRoomChange = true -- 400
		elseif event.name == "storyRouteLocked" then -- 400
			storyRouteLocked = true -- 402
		elseif event.name == "gateCountDone" and p.storyRoute == "soldier" then -- 402
			gateRested = true -- 404
		elseif event.name == "handHeld" then -- 404
			handJustTied = true -- 406
		elseif event.name == "handRelease" then -- 406
			handReleased = true -- 408
		elseif event.name == "storyLine" then -- 408
			storyLine = true -- 410
			storyLineText = type(event.data.text) == "string" and event.data.text or "" -- 411
		elseif event.name == "storyExit" then -- 411
			storyExit = true -- 413
			storyExitRoute = type(event.data.route) == "string" and event.data.route or "" -- 414
		elseif event.name == "carryStart" then -- 414
			carryStarted = true -- 416
		elseif event.name == "reloadOpen" then -- 416
			reloadOpened = true -- 418
		elseif event.name == "reloadSolved" then -- 418
			reloadSolved = true -- 420
			reloadEffect = type(event.data.effect) == "string" and event.data.effect or "" -- 421
		elseif event.name == "reloadApplied" then -- 421
			reloadApplied = true -- 423
			reloadAppliedEffect = type(event.data.effect) == "string" and event.data.effect or "" -- 424
		elseif event.name == "reloadTimeout" then -- 424
			reloadTimeout = true -- 426
		elseif event.name == "reloadInvalid" then -- 426
			reloadInvalid = true -- 428
		elseif event.name == "segmentDone" then -- 428
			segmentDone = true -- 430
			segmentKey = type(event.data.room) == "string" and event.data.room or "" -- 431
			segmentNext = type(event.data.next) == "string" and event.data.next or "" -- 432
		elseif event.name == "benchOpen" then -- 432
			benchOpened = true -- 434
		elseif event.name == "benchCraft" then -- 434
			benchCrafted = true -- 436
			benchCraftedWeapon = type(event.data.weapon) == "string" and event.data.weapon or "" -- 437
		elseif event.name == "benchEquip" then -- 437
			benchEquipped = true -- 439
		elseif event.name == "benchClose" then -- 439
			benchClosed = true -- 441
		elseif event.name == "benchRejected" then -- 441
			benchRejected = true -- 443
			benchRejectReason = type(event.data.reason) == "string" and event.data.reason or "" -- 444
		elseif event.name == "museumStep" then -- 444
			museumStep = true -- 446
			museumStepName = type(event.data.step) == "string" and event.data.step or "" -- 447
		elseif event.name == "museumDone" then -- 447
			museumDone = true -- 449
		elseif event.name == "storyBeat" then -- 449
			if event.data.beat == "talent_picked" then -- 449
				talentPicked = true -- 452
				talentPickedId = type(event.data.talent) == "string" and event.data.talent or "" -- 453
				talentPickedRank = type(event.data.rank) == "number" and event.data.rank or 1 -- 454
			end -- 454
			storyBeats[#storyBeats + 1] = { -- 456
				beat = type(event.data.beat) == "string" and event.data.beat or "", -- 457
				x = type(event.data.x) == "number" and event.data.x or p.player.x, -- 458
				room = type(event.data.room) == "string" and event.data.room or p.room.key, -- 459
				item = type(event.data.item) == "string" and event.data.item or "" -- 460
			} -- 460
		elseif event.name == "endingReached" then -- 460
			endingReached = true -- 463
			ending = type(event.data.ending) == "string" and event.data.ending or "" -- 464
			endingOfficial = event.data.official == true -- 465
			endingLines = __TS__ArrayIsArray(event.data.lines) and __TS__ArrayMap( -- 466
				event.data.lines, -- 467
				function(____, v) return type(v) == "string" and v or "" end -- 467
			) or ({}) -- 467
		elseif event.name == "campaignFailed" and event.data.reset == true then -- 467
			campaignFailedReset = true -- 470
			fallenBuild = event.data.fallenBuild -- 471
			campaignFailedRoom = type(event.data.room) == "string" and event.data.room or "" -- 472
		elseif event.name == "pickup" then -- 472
			pickupTaken = true -- 474
			pickupKind = type(event.data.kind) == "string" and event.data.kind or "" -- 475
			pickupLabel = type(event.data.label) == "string" and event.data.label or "" -- 476
		elseif event.name == "pickupRejected" then -- 476
			pickupRejected = true -- 478
			pickupRejectedKind = type(event.data.kind) == "string" and event.data.kind or "" -- 479
		elseif event.name == "craftStart" then -- 479
			craftStarted = true -- 481
		elseif event.name == "craftDone" then -- 481
			craftDone = true -- 483
		end -- 483
	end -- 483
	self.prevRoomKey = p.room.key -- 488
	self.prevPhase = p.phase -- 489
	self.prevHp = p.hp -- 490
	self.prevTrace = p.trace -- 491
	self.prevCoveredFlash = p.coveredFlash -- 492
	self.prevRollT = p.player.rollT -- 493
	self.prevCalmTick = p.escort.calmTick -- 494
	self.prevKnocks = p.knocks -- 495
	self.prevBottleLandT = p.bottleLandT -- 496
	self.prevCartDocked = p.cartDocked -- 497
	self.prevCheckpoint = p.checkpoint -- 498
	self.prevCaughtT = p.caughtT -- 499
	self.prevGateSpawned = p.gateSpawned -- 500
	self.prevAliveMask = {} -- 501
	do -- 501
		i = 0 -- 502
		while i < #p.enemies do -- 502
			local ____self_prevAliveMask_3 = self.prevAliveMask -- 502
			____self_prevAliveMask_3[#____self_prevAliveMask_3 + 1] = p.enemies[i + 1].alive -- 503
			i = i + 1 -- 502
		end -- 502
	end -- 502
	local ____shotFired_5 = shotFired -- 507
	local ____shotHit_6 = shotHit -- 508
	local ____shotFired_4 -- 509
	if shotFired then -- 509
		____shotFired_4 = p.trace -- 509
	else -- 509
		____shotFired_4 = nil -- 509
	end -- 509
	return { -- 506
		shotFired = ____shotFired_5, -- 507
		shotHit = ____shotHit_6, -- 508
		shotTrace = ____shotFired_4, -- 509
		enemyKilledX = enemyKilledX, -- 510
		enemyKilledY = enemyKilledY, -- 511
		playerHit = playerHit, -- 512
		coverDeflect = coverDeflect, -- 513
		grazeDodge = grazeDodge, -- 514
		kegExploded = kegExploded, -- 515
		kegExplodeX = kegExplodeX, -- 516
		kegExplodeY = kegExplodeY, -- 517
		kegExplodeDepth = kegExplodeDepth, -- 518
		rollStarted = rollStarted, -- 519
		knockPulse = knockPulse, -- 520
		knockX = knockX, -- 521
		knockY = knockY, -- 522
		bottleLanded = bottleLanded, -- 523
		bottleLandX = bottleLandX, -- 524
		bottleLandY = bottleLandY, -- 525
		cartJustDocked = cartJustDocked, -- 526
		checkpointJustHit = checkpointJustHit, -- 527
		caughtTriggered = caughtTriggered, -- 528
		phaseChanged = phaseChanged, -- 529
		roomChanged = roomChanged or migratedRoomChange, -- 530
		gateWaveSpawned = gateWaveSpawned, -- 531
		storyRouteLocked = storyRouteLocked, -- 533
		storyRoute = p.storyRoute, -- 534
		gateRested = gateRested, -- 535
		handJustTied = handJustTied, -- 536
		handReleased = handReleased, -- 537
		storyLine = storyLine, -- 538
		storyLineText = storyLineText, -- 539
		storyExit = storyExit, -- 540
		storyExitRoute = storyExitRoute, -- 541
		carryStarted = carryStarted, -- 542
		reloadOpened = reloadOpened, -- 543
		reloadSolved = reloadSolved, -- 544
		reloadEffect = reloadEffect, -- 545
		reloadApplied = reloadApplied, -- 546
		reloadAppliedEffect = reloadAppliedEffect, -- 547
		reloadTimeout = reloadTimeout, -- 548
		reloadInvalid = reloadInvalid, -- 549
		segmentDone = segmentDone, -- 550
		segmentKey = segmentKey, -- 551
		segmentNext = segmentNext, -- 552
		benchOpened = benchOpened, -- 553
		benchCrafted = benchCrafted, -- 554
		benchCraftedWeapon = benchCraftedWeapon, -- 555
		benchEquipped = benchEquipped, -- 556
		benchClosed = benchClosed, -- 557
		benchRejected = benchRejected, -- 558
		benchRejectReason = benchRejectReason, -- 559
		endingReached = endingReached, -- 560
		ending = ending, -- 561
		endingOfficial = endingOfficial, -- 562
		endingLines = endingLines, -- 563
		museumStep = museumStep, -- 564
		museumStepName = museumStepName, -- 565
		museumDone = museumDone, -- 566
		storyBeats = storyBeats, -- 567
		talentPicked = talentPicked, -- 568
		talentPickedId = talentPickedId, -- 569
		talentPickedRank = talentPickedRank, -- 570
		campaignFailedReset = campaignFailedReset, -- 571
		campaignFailedRoom = campaignFailedRoom, -- 572
		fallenBuild = fallenBuild, -- 573
		pickupTaken = pickupTaken, -- 574
		pickupKind = pickupKind, -- 575
		pickupLabel = pickupLabel, -- 576
		pickupRejected = pickupRejected, -- 577
		pickupRejectedKind = pickupRejectedKind, -- 578
		craftStarted = craftStarted, -- 579
		craftDone = craftDone, -- 580
		rawEvents = rawEvents, -- 582
		eventSeq = self.eventSeq, -- 583
		roomSessionId = self.roomSessionId, -- 584
		checkpoint = p.checkpoint, -- 585
		eventSummary = eventSummary -- 586
	} -- 586
end -- 271
--- 每次只展示最相关的就近操作。走到可触发的位置才显示按键。
function ____exports.deriveWorldPrompt(p) -- 593
	local room = p.room -- 594
	local player = p.player -- 595
	if p.paused or not player.alive then -- 595
		return nil -- 597
	end -- 597
	if (room.key == "prologue" or room.key == "city_night") and p.phase == "prologue-wait" then -- 597
		local ____opt_9 = room.story -- 597
		local ____opt_7 = ____opt_9 and ____opt_9.prologue -- 597
		local reach = ____opt_7 and ____opt_7.giveReach or 46 -- 601
		if math.abs(player.x - p.partner.x) <= reach and inReachDepth(player.depth, p.partner.depth) then -- 601
			return { -- 603
				x = p.partner.x, -- 603
				y = p.partner.y + p.partner.h + 22, -- 603
				depth = p.partner.depth, -- 603
				keyTag = "E", -- 603
				label = "递出红布袋与铜腰牌", -- 603
				urgent = false -- 603
			} -- 603
		end -- 603
		return nil -- 605
	end -- 605
	if not p.childMode and p.escort.state == "frozen" then -- 605
		if math.abs(player.x - p.partner.x) <= CALM_REACH and inReachDepth(player.depth, p.partner.depth) then -- 605
			return { -- 610
				x = p.partner.x, -- 610
				y = p.partner.y + p.partner.h + 22, -- 610
				depth = p.partner.depth, -- 610
				keyTag = "E", -- 610
				label = "安抚小满", -- 610
				urgent = true -- 610
			} -- 610
		end -- 610
		return nil -- 612
	end -- 612
	local ____opt_11 = room.story -- 612
	local gate = ____opt_11 and ____opt_11.gate -- 615
	if gate ~= nil then -- 615
		if p.phase == "gate-idle" then -- 615
			local atWait = p:isGatePartnerReady() -- 618
			local nearWinch = p:isNearGateWinchZone() -- 619
			local atWinch = p:isAtGateWinch() -- 620
			local winchOnRight = player.x < gate.winchX -- 621
			local dirTag = winchOnRight and "→" or "←" -- 622
			if p.gateNeedConfirm then -- 622
				if nearWinch and atWait then -- 622
					return { -- 625
						x = gate.winchX, -- 625
						y = 84, -- 625
						keyTag = "E", -- 625
						label = "重新守门", -- 625
						urgent = true -- 625
					} -- 625
				end -- 625
				if atWait then -- 625
					return { -- 628
						x = player.x, -- 629
						y = player.y + player.h + 24, -- 630
						keyTag = dirTag, -- 631
						label = winchOnRight and "前往右侧绞盘重新守门" or "回左侧绞盘重新守门", -- 632
						urgent = true -- 633
					} -- 633
				end -- 633
			elseif atWait then -- 633
				if nearWinch and not atWinch then -- 633
					return { -- 638
						x = gate.winchX, -- 638
						y = 84, -- 638
						keyTag = "E", -- 638
						label = "启动绞盘守门", -- 638
						urgent = true -- 638
					} -- 638
				end -- 638
				if not nearWinch then -- 638
					return { -- 641
						x = player.x, -- 642
						y = player.y + player.h + 24, -- 643
						keyTag = dirTag, -- 644
						label = winchOnRight and "小满已就位 · 前往右侧绞盘" or "小满已就位 · 回左侧绞盘", -- 645
						urgent = true -- 646
					} -- 646
				end -- 646
			end -- 646
		end -- 646
		if p.phase == "gate-send" and math.abs(player.x - gate.doorX) <= 60 and inReachDepth(player.depth) then -- 646
			return { -- 652
				x = gate.doorX, -- 652
				y = 98, -- 652
				keyTag = "E", -- 652
				label = "送小满出城", -- 652
				urgent = true -- 652
			} -- 652
		end -- 652
		if p.phase == "gate-wait" then -- 652
			local ratio = math.max( -- 656
				0, -- 656
				math.min(1, p.handTicks / p.handNeedTicks) -- 656
			) -- 656
			return { -- 657
				x = gate.doorX + 30, -- 658
				y = 96, -- 658
				keyTag = p.handArmed and "按住 E" or "松开再按住 E", -- 659
				label = p.handTicks > 0 and "牵起小满" or "把手伸给她", -- 660
				urgent = p.handArmed, -- 661
				progress = ratio -- 661
			} -- 661
		end -- 661
		if p.phase == "gate-hand" then -- 661
			return { -- 665
				x = gate.doorX + 30, -- 665
				y = 96, -- 665
				keyTag = "E", -- 665
				label = "我们走吧。", -- 665
				urgent = false -- 665
			} -- 665
		end -- 665
		if p.phase == "gate-walk" then -- 665
			return { -- 668
				x = player.x, -- 668
				y = player.y + player.h + 22, -- 668
				keyTag = "→", -- 668
				label = "走向城外", -- 668
				urgent = false -- 668
			} -- 668
		end -- 668
	end -- 668
	if p.reloadOpen then -- 668
		local need = math.max( -- 674
			1, -- 674
			p:reloadNeedTicks() -- 674
		) -- 674
		local ratio = math.max( -- 675
			0, -- 675
			math.min(1, p.reloadAnswerTicks / need) -- 675
		) -- 675
		return { -- 676
			x = player.x, -- 677
			y = player.y + player.h + 34, -- 677
			depth = player.depth, -- 677
			keyTag = "连线", -- 678
			label = "画到枪机复位", -- 678
			urgent = p.reloadAnswerTicks > need * 0.7, -- 678
			progress = ratio -- 678
		} -- 678
	end -- 678
	if p.reloadPendingEffect ~= "" then -- 678
		return { -- 682
			x = player.x, -- 683
			y = player.y + player.h + 34, -- 683
			depth = player.depth, -- 683
			keyTag = "左键", -- 684
			label = "枪机已上势 · 打下一枪", -- 684
			urgent = false -- 684
		} -- 684
	end -- 684
	if room.key == "gatepath" and not p.carryOn then -- 684
		return { -- 688
			x = player.x, -- 688
			y = player.y + player.h + 24, -- 688
			keyTag = "→", -- 688
			label = "走到高石阶", -- 688
			urgent = false -- 688
		} -- 688
	end -- 688
	if p:inCraftBenchReach() then -- 688
		local bx = room.key == "north_road" and room.minX + 2620 or room.minX + 620 -- 691
		return { -- 692
			x = bx, -- 692
			y = 92, -- 692
			keyTag = "E", -- 692
			label = "在工台改制火铳", -- 692
			urgent = false -- 692
		} -- 692
	end -- 692
	if (room.key == "escort2" or room.key == "escort3" or room.key == "escort4" or room.key == "escort5") and p.carryOn then -- 692
		local hasAliveEnemy = false -- 695
		local ei = 0 -- 696
		do -- 696
			ei = 0 -- 697
			while ei < #p.enemies do -- 697
				if p.enemies[ei + 1].alive then -- 697
					hasAliveEnemy = true -- 699
					break -- 700
				end -- 700
				ei = ei + 1 -- 697
			end -- 697
		end -- 697
		local nearExit = room.campaign ~= nil and room.campaign.exitX - player.x <= 280 -- 703
		if not hasAliveEnemy or nearExit then -- 703
			return { -- 705
				x = player.x, -- 705
				y = player.y + player.h + 24, -- 705
				keyTag = "→", -- 705
				label = "带她走到出口", -- 705
				urgent = false -- 705
			} -- 705
		end -- 705
	end -- 705
	local cart = room.cart -- 709
	if (room.key == "checkpoint" or room.key == "outside" or room.key == "c2-granary" or room.key == "city_night" or room.key == "tutorial" and not p.childMode) and not p.cartDocked and cart.bodyW > 0 then -- 709
		local handleX = p.cartAxle + cart.handleOffset -- 711
		if p.gripping or p:cartHandleInReach() then -- 711
			return { -- 713
				x = handleX, -- 714
				y = cart.baseY + cart.wheelR + cart.bodyH + 46, -- 715
				depth = cart.depth or 0, -- 716
				keyTag = (room.key == "c2-granary" or room.key == "city_night") and "E 握柄 + D" or "按住 E + D", -- 717
				label = room.key == "outside" and "向前拉车" or "向前推车", -- 718
				urgent = false -- 719
			} -- 719
		end -- 719
	end -- 719
	if room.key == "outside" and p.cartDocked and p.checkpoint < room.arch.x1 and player.y > room.arch.y + 22 then -- 719
		local stairs = room.stairs[1] -- 724
		if stairs ~= nil then -- 724
			return { -- 726
				x = stairs.x0, -- 726
				y = stairs.y0 + 30, -- 726
				keyTag = "←", -- 726
				label = "从石阶下到地面", -- 726
				urgent = false -- 726
			} -- 726
		end -- 726
	end -- 726
	local mechanism = p:nearbyCampaignMechanism() -- 730
	if (mechanism and mechanism.interact) ~= nil then -- 730
		local kind = mechanism.interact.kind -- 732
		local label = kind == "open_board" and "放下窗板" or (kind == "lower_curtain" and "放下木帘" or "抬起门锁") -- 733
		return { -- 734
			x = (mechanism.x0 + mechanism.x1) / 2, -- 734
			y = mechanism.y1 + 24, -- 734
			keyTag = "E", -- 734
			label = label, -- 734
			urgent = true -- 734
		} -- 734
	end -- 734
	local isBottleRoom = room.key == "village" or room.key == "tutorial" and p.childMode -- 737
	if isBottleRoom and p.scavChase then -- 737
		local ____player_crouch_15 -- 739
		if player.crouch then -- 739
			____player_crouch_15 = nil -- 739
		else -- 739
			____player_crouch_15 = { -- 739
				x = player.x, -- 740
				y = player.y + player.h + 22, -- 740
				keyTag = "按住 Ctrl", -- 740
				label = "蹲下躲避", -- 740
				urgent = true -- 740
			} -- 740
		end -- 740
		return ____player_crouch_15 -- 739
	end -- 739
	if isBottleRoom and not p.passed then -- 739
		local bottle = room.bottle -- 745
		if p.hasBottle then -- 745
			return { -- 747
				x = player.x, -- 748
				y = player.y + player.h + 26, -- 748
				keyTag = p.aimHold >= 0.12 and "松开 F" or "按住 F", -- 749
				label = p.aimHold >= 0.12 and "投瓶" or "瞄准铁盆", -- 750
				urgent = false -- 750
			} -- 750
		end -- 750
		if bottle ~= nil and p:canPickUpBottle() then -- 750
			return { -- 754
				x = bottle.x, -- 754
				y = bottle.y + 36, -- 754
				keyTag = "E", -- 754
				label = "拾起瓶子", -- 754
				urgent = false -- 754
			} -- 754
		end -- 754
	end -- 754
	local arch = room.arch -- 758
	local archDepthOk = arch.depth == nil or player.depth >= arch.depth.min - 12 and player.depth <= arch.depth.max + 12 -- 759
	if (isBottleRoom or room.key == "outside" and p.cartDocked) and arch.h > 0 and not player.crouch and player.y <= arch.y + 28 and player.x >= arch.x0 - 56 and player.x < arch.x1 and archDepthOk then -- 759
		return { -- 764
			x = (arch.x0 + arch.x1) * 0.5, -- 765
			y = arch.y + arch.h + 44, -- 765
			keyTag = "按住 Ctrl", -- 766
			label = room.key == "village" and "蹲着钻过桌下" or "蹲着穿过拱洞", -- 766
			urgent = false -- 766
		} -- 766
	end -- 766
	local ____opt_16 = room.story -- 766
	local museum = ____opt_16 and ____opt_16.museum -- 770
	if room.key == "museum" and museum ~= nil then -- 770
		if p.phase == "museum-cabinet" then -- 770
			return { -- 773
				x = museum.cabinetX, -- 773
				y = 64 + 44, -- 773
				keyTag = "E", -- 773
				label = "玻璃柜前 · 收枪入袖", -- 773
				urgent = true -- 773
			} -- 773
		end -- 773
		if p.phase == "museum-hall" then -- 773
			local reachedHall = player.x >= p.ox + museum.hallX -- 776
			return { -- 777
				x = museum.hallX, -- 778
				y = 120, -- 779
				keyTag = reachedHall and "E" or "走到", -- 780
				label = reachedHall and "西厅那头 · 倾听脚步" or "西厅那头 · 孩子的脚步", -- 781
				urgent = reachedHall -- 782
			} -- 782
		end -- 782
		if p.phase == "museum-lamp" then -- 782
			return { -- 786
				x = museum.lampX, -- 786
				y = 120, -- 786
				keyTag = "E", -- 786
				label = "末厅 · 把灯转向西窗", -- 786
				urgent = true -- 786
			} -- 786
		end -- 786
		if p.phase == "museum-return" then -- 786
			return { -- 789
				x = museum.cabinetX, -- 789
				y = 64 + 44, -- 789
				keyTag = "E", -- 789
				label = "回柜边 · 轻敲两下", -- 789
				urgent = true -- 789
			} -- 789
		end -- 789
		if p.phase == "museum-done" then -- 789
			return { -- 792
				x = museum.cabinetX, -- 792
				y = 64 + 44, -- 792
				keyTag = "E", -- 792
				label = "回柜边 · 灯还亮着", -- 792
				urgent = false -- 792
			} -- 792
		end -- 792
		return nil -- 794
	end -- 794
	local ____opt_18 = room.story -- 794
	local tower = ____opt_18 and ____opt_18.tower -- 797
	if p.phase == "tower-wait" and tower ~= nil then -- 797
		local near = p:isNearTowerDoor() -- 799
		return { -- 800
			x = tower.doorX, -- 800
			y = 127, -- 800
			keyTag = near and "E" or "→", -- 800
			label = near and "敲木门" or "走到木门前", -- 800
			urgent = false -- 800
		} -- 800
	end -- 800
	if p.phase == "tower-enter" then -- 800
		return { -- 803
			x = p.ox + 605, -- 803
			y = 64, -- 803
			keyTag = "→", -- 803
			label = "跨过门槛 · 走到值夜桌前", -- 803
			urgent = false -- 803
		} -- 803
	end -- 803
	if p.phase == "tower-desk" then -- 803
		if not p:isNearTowerDesk() then -- 803
			return { -- 807
				x = p.ox + 605, -- 807
				y = 64, -- 807
				keyTag = "→", -- 807
				label = "走近值夜桌交物", -- 807
				urgent = false -- 807
			} -- 807
		end -- 807
		return { -- 809
			x = p.ox + 605, -- 810
			y = 64, -- 810
			keyTag = "按住 E", -- 810
			label = "交出红布袋、铜腰牌与纸条", -- 810
			progress = p.deskHold / 36, -- 811
			urgent = true -- 811
		} -- 811
	end -- 811
	if p.phase == "tower-given" then -- 811
		return { -- 815
			x = p.ox + 605, -- 815
			y = 64, -- 815
			keyTag = "", -- 815
			label = "看登记簿 · 西窗的灯", -- 815
			urgent = false -- 815
		} -- 815
	end -- 815
	if room.key ~= "prologue" and not p:isPrologueLike() and not p.childMode and p.coverNear and not p.coverHug and not p.gripping and p.escort.state ~= "calming" and (gate == nil or p.phase == "gate-hold" or p.phase == "city-explore") then -- 815
		return { -- 820
			x = player.x, -- 821
			y = player.y + player.h + 25, -- 821
			depth = player.depth, -- 821
			keyTag = "按住 Shift", -- 822
			label = "贴靠掩体", -- 822
			urgent = gate ~= nil -- 822
		} -- 822
	end -- 822
	return nil -- 825
end -- 593
return ____exports -- 593