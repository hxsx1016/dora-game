-- [ts]: adapter.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySort = ____lualib.__TS__ArraySort -- 1
local __TS__ArrayIsArray = ____lualib.__TS__ArrayIsArray -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local ____exports = {} -- 1
local ____rooms = require("Script.watch.rooms") -- 9
local XIAOMAN_WORLD = ____rooms.XIAOMAN_WORLD -- 9
local ____escort = require("Script.watch.escort") -- 10
local CALM_REACH = ____escort.CALM_REACH -- 10
local ____depth = require("Script.watch.depth") -- 11
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 11
local inReachDepth = ____depth.inReachDepth -- 11
function ____exports.createEmptyFrameEvents(roomSessionId, eventSeq, checkpoint) -- 111
	return { -- 116
		shotFired = false, -- 117
		shotHit = false, -- 118
		shotTrace = nil, -- 119
		enemyKilledX = -9999, -- 120
		enemyKilledY = 0, -- 121
		playerHit = false, -- 122
		coverDeflect = false, -- 123
		rollStarted = false, -- 124
		knockPulse = false, -- 125
		knockX = 0, -- 126
		knockY = 0, -- 127
		bottleLanded = false, -- 128
		bottleLandX = -1, -- 129
		bottleLandY = 0, -- 130
		cartJustDocked = false, -- 131
		checkpointJustHit = false, -- 132
		caughtTriggered = false, -- 133
		phaseChanged = false, -- 134
		roomChanged = false, -- 135
		gateWaveSpawned = false, -- 136
		storyRouteLocked = false, -- 137
		storyRoute = "", -- 138
		gateRested = false, -- 139
		handJustTied = false, -- 140
		handReleased = false, -- 141
		storyLine = false, -- 142
		storyLineText = "", -- 143
		storyExit = false, -- 144
		storyExitRoute = "", -- 145
		carryStarted = false, -- 146
		reloadOpened = false, -- 147
		reloadSolved = false, -- 148
		reloadEffect = "", -- 149
		reloadApplied = false, -- 150
		reloadAppliedEffect = "", -- 151
		reloadTimeout = false, -- 152
		reloadInvalid = false, -- 153
		segmentDone = false, -- 154
		segmentKey = "", -- 155
		segmentNext = "", -- 156
		benchOpened = false, -- 157
		benchCrafted = false, -- 158
		benchCraftedWeapon = "", -- 159
		benchEquipped = false, -- 160
		benchClosed = false, -- 161
		benchRejected = false, -- 162
		benchRejectReason = "", -- 163
		endingReached = false, -- 164
		ending = "", -- 165
		endingOfficial = false, -- 166
		endingLines = {}, -- 167
		museumStep = false, -- 168
		museumStepName = "", -- 169
		museumDone = false, -- 170
		storyBeats = {}, -- 171
		talentPicked = false, -- 172
		talentPickedId = "", -- 173
		talentPickedRank = 0, -- 174
		campaignFailedReset = false, -- 175
		campaignFailedRoom = "", -- 176
		pickupTaken = false, -- 177
		pickupKind = "", -- 178
		pickupLabel = "", -- 179
		pickupRejected = false, -- 180
		pickupRejectedKind = "", -- 181
		craftStarted = false, -- 182
		craftDone = false, -- 183
		rawEvents = {}, -- 184
		eventSeq = eventSeq, -- 185
		roomSessionId = roomSessionId, -- 186
		checkpoint = checkpoint, -- 187
		eventSummary = {} -- 188
	} -- 188
end -- 111
____exports.PlayAdapter = __TS__Class() -- 203
local PlayAdapter = ____exports.PlayAdapter -- 203
PlayAdapter.name = "PlayAdapter" -- 203
function PlayAdapter.prototype.____constructor(self) -- 203
	self.prevRoomKey = "" -- 204
	self.prevPhase = "" -- 205
	self.prevHp = 3 -- 206
	self.prevCoveredFlash = 0 -- 208
	self.prevRollT = 0 -- 209
	self.prevCalmTick = 0 -- 210
	self.prevKnocks = 0 -- 211
	self.prevBottleLandT = 0 -- 212
	self.prevCartDocked = false -- 213
	self.prevCheckpoint = -1 -- 214
	self.prevCaughtT = 0 -- 215
	self.prevGateSpawned = 0 -- 216
	self.prevAliveMask = {} -- 217
	self.roomSessionId = 0 -- 218
	self.eventSeq = 0 -- 219
end -- 203
function PlayAdapter.prototype.getRoomSessionId(self) -- 221
	return self.roomSessionId -- 222
end -- 221
function PlayAdapter.prototype.getEventSeq(self) -- 225
	return self.eventSeq -- 226
end -- 225
function PlayAdapter.prototype.emptyFrame(self, p) -- 229
	return ____exports.createEmptyFrameEvents(self.roomSessionId, self.eventSeq, p ~= nil and p.checkpoint or -1) -- 230
end -- 229
function PlayAdapter.prototype.reset(self, p) -- 237
	self.roomSessionId = self.roomSessionId + 1 -- 238
	self.prevRoomKey = p ~= nil and p.room.key or "" -- 239
	self.prevPhase = p ~= nil and p.phase or "" -- 240
	self.prevHp = p ~= nil and p.hp or 3 -- 241
	self.prevTrace = nil -- 242
	self.prevCoveredFlash = 0 -- 243
	self.prevRollT = 0 -- 244
	self.prevCalmTick = 0 -- 245
	self.prevKnocks = 0 -- 246
	self.prevBottleLandT = 0 -- 247
	local ____temp_0 -- 248
	if p ~= nil then -- 248
		____temp_0 = p.cartDocked -- 248
	else -- 248
		____temp_0 = false -- 248
	end -- 248
	self.prevCartDocked = ____temp_0 -- 248
	self.prevCheckpoint = p ~= nil and p.checkpoint or -1 -- 249
	self.prevCaughtT = 0 -- 250
	self.prevGateSpawned = p ~= nil and p.gateSpawned or 0 -- 251
	self.prevAliveMask = {} -- 252
	if p ~= nil then -- 252
		local i = 0 -- 254
		do -- 254
			i = 0 -- 255
			while i < #p.enemies do -- 255
				local ____self_prevAliveMask_1 = self.prevAliveMask -- 255
				____self_prevAliveMask_1[#____self_prevAliveMask_1 + 1] = p.enemies[i + 1].alive -- 256
				i = i + 1 -- 255
			end -- 255
		end -- 255
	end -- 255
end -- 237
function PlayAdapter.prototype.sample(self, p) -- 262
	local roomChanged = self.prevRoomKey ~= "" and self.prevRoomKey ~= p.room.key -- 263
	if roomChanged then -- 263
		self:reset(p) -- 265
	end -- 265
	local rawEvents = p:drainEvents() -- 268
	if #rawEvents > 1 then -- 268
		__TS__ArraySort( -- 271
			rawEvents, -- 271
			function(____, a, b) return a.seq ~= b.seq and a.seq - b.seq or a.tick - b.tick end -- 271
		) -- 271
	end -- 271
	local eventSummary = {} -- 273
	local shotFired = p.trace ~= nil and p.trace ~= self.prevTrace -- 274
	local shotHit = shotFired and p.trace ~= nil and p.trace.hit -- 275
	local enemyKilledX = -9999 -- 276
	local enemyKilledY = 0 -- 277
	local i = 0 -- 278
	do -- 278
		i = 0 -- 279
		while i < #p.enemies do -- 279
			local ____temp_2 -- 280
			if i < #self.prevAliveMask then -- 280
				____temp_2 = self.prevAliveMask[i + 1] -- 280
			else -- 280
				____temp_2 = true -- 280
			end -- 280
			local wasAlive = ____temp_2 -- 280
			if wasAlive and not p.enemies[i + 1].alive then -- 280
				enemyKilledX = p.enemies[i + 1].x -- 282
				enemyKilledY = p.enemies[i + 1].y + (p.enemies[i + 1].depth or 0) * DEPTH_Y_SCALE + p.enemies[i + 1].h * 0.55 -- 283
			end -- 283
			i = i + 1 -- 279
		end -- 279
	end -- 279
	local playerHit = p.hp < self.prevHp or self.prevPhase == "gate-hold" and p.phase == "gate-idle" and p.gateNeedConfirm -- 287
	local coverDeflect = p.coveredFlash > self.prevCoveredFlash + 0.05 -- 288
	local rollStarted = p.player.rollT > 0 and self.prevRollT <= 0 -- 289
	local knockPulse = false -- 292
	local knockX = p.player.x -- 293
	local knockY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.5 -- 294
	local bottleLanded = p.bottleLandT > self.prevBottleLandT + 0.1 and p.bottleLandX >= 0 -- 296
	local bottleLandX = p.bottleLandX -- 297
	local bottleLandY = p.bottleLandY -- 298
	local cartJustDocked = p.cartDocked and not self.prevCartDocked -- 299
	local checkpointJustHit = p.checkpoint >= 0 and p.checkpoint ~= self.prevCheckpoint -- 300
	local caughtTriggered = p.caughtT > 0 and self.prevCaughtT <= 0 -- 301
	local phaseChanged = self.prevPhase ~= "" and self.prevPhase ~= p.phase -- 302
	local gateWaveSpawned = p.gateSpawned > self.prevGateSpawned -- 303
	local migratedRoomChange = false -- 304
	local storyRouteLocked = false -- 306
	local gateRested = false -- 307
	local handJustTied = false -- 308
	local handReleased = false -- 309
	local storyLine = false -- 310
	local storyLineText = "" -- 311
	local storyExit = false -- 312
	local storyExitRoute = "" -- 313
	local carryStarted = false -- 314
	local reloadOpened = false -- 315
	local reloadSolved = false -- 316
	local reloadEffect = "" -- 317
	local reloadApplied = false -- 318
	local reloadAppliedEffect = "" -- 319
	local reloadTimeout = false -- 320
	local reloadInvalid = false -- 321
	local segmentDone = false -- 322
	local segmentKey = "" -- 323
	local segmentNext = "" -- 324
	local benchOpened = false -- 325
	local benchCrafted = false -- 326
	local benchCraftedWeapon = "" -- 327
	local benchEquipped = false -- 328
	local benchClosed = false -- 329
	local benchRejected = false -- 330
	local benchRejectReason = "" -- 331
	local endingReached = false -- 332
	local museumStep = false -- 333
	local museumStepName = "" -- 334
	local museumDone = false -- 335
	local ending = "" -- 336
	local endingOfficial = false -- 337
	local endingLines = {} -- 338
	local storyBeats = {} -- 339
	local talentPicked = false -- 340
	local talentPickedId = "" -- 341
	local talentPickedRank = 0 -- 342
	local campaignFailedReset = false -- 343
	local campaignFailedRoom = "" -- 344
	local fallenBuild -- 345
	local pickupTaken = false -- 346
	local pickupKind = "" -- 347
	local pickupLabel = "" -- 348
	local pickupRejected = false -- 349
	local pickupRejectedKind = "" -- 350
	local craftStarted = false -- 351
	local craftDone = false -- 352
	for ____, event in ipairs(rawEvents) do -- 353
		self.eventSeq = self.eventSeq + 1 -- 354
		eventSummary[#eventSummary + 1] = (((tostring(event.seq) .. "@") .. tostring(event.tick)) .. ":") .. event.name -- 355
		if event.name == "knock" then -- 355
			knockPulse = true -- 358
			local x = event.data.x -- 359
			knockX = type(x) == "number" and x or p.player.x -- 360
			knockY = p.escort.state == "calming" and p.partner.y + p.partner.depth * DEPTH_Y_SCALE + 28 or p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.55 -- 361
		elseif event.name == "actorHit" or event.name == "gateFailed" then -- 361
			playerHit = true -- 365
		elseif event.name == "coverBlocked" then -- 365
			coverDeflect = true -- 367
		elseif event.name == "bottleLanded" then -- 367
			bottleLanded = true -- 369
			if type(event.data.x) == "number" then -- 369
				bottleLandX = event.data.x -- 371
			end -- 371
			if type(event.data.y) == "number" then -- 371
				bottleLandY = event.data.y -- 374
			end -- 374
		elseif event.name == "cartDocked" then -- 374
			cartJustDocked = true -- 377
		elseif event.name == "roomChange" then -- 377
			migratedRoomChange = true -- 379
		elseif event.name == "storyRouteLocked" then -- 379
			storyRouteLocked = true -- 381
		elseif event.name == "gateCountDone" and p.storyRoute == "soldier" then -- 381
			gateRested = true -- 383
		elseif event.name == "handHeld" then -- 383
			handJustTied = true -- 385
		elseif event.name == "handRelease" then -- 385
			handReleased = true -- 387
		elseif event.name == "storyLine" then -- 387
			storyLine = true -- 389
			storyLineText = type(event.data.text) == "string" and event.data.text or "" -- 390
		elseif event.name == "storyExit" then -- 390
			storyExit = true -- 392
			storyExitRoute = type(event.data.route) == "string" and event.data.route or "" -- 393
		elseif event.name == "carryStart" then -- 393
			carryStarted = true -- 395
		elseif event.name == "reloadOpen" then -- 395
			reloadOpened = true -- 397
		elseif event.name == "reloadSolved" then -- 397
			reloadSolved = true -- 399
			reloadEffect = type(event.data.effect) == "string" and event.data.effect or "" -- 400
		elseif event.name == "reloadApplied" then -- 400
			reloadApplied = true -- 402
			reloadAppliedEffect = type(event.data.effect) == "string" and event.data.effect or "" -- 403
		elseif event.name == "reloadTimeout" then -- 403
			reloadTimeout = true -- 405
		elseif event.name == "reloadInvalid" then -- 405
			reloadInvalid = true -- 407
		elseif event.name == "segmentDone" then -- 407
			segmentDone = true -- 409
			segmentKey = type(event.data.room) == "string" and event.data.room or "" -- 410
			segmentNext = type(event.data.next) == "string" and event.data.next or "" -- 411
		elseif event.name == "benchOpen" then -- 411
			benchOpened = true -- 413
		elseif event.name == "benchCraft" then -- 413
			benchCrafted = true -- 415
			benchCraftedWeapon = type(event.data.weapon) == "string" and event.data.weapon or "" -- 416
		elseif event.name == "benchEquip" then -- 416
			benchEquipped = true -- 418
		elseif event.name == "benchClose" then -- 418
			benchClosed = true -- 420
		elseif event.name == "benchRejected" then -- 420
			benchRejected = true -- 422
			benchRejectReason = type(event.data.reason) == "string" and event.data.reason or "" -- 423
		elseif event.name == "museumStep" then -- 423
			museumStep = true -- 425
			museumStepName = type(event.data.step) == "string" and event.data.step or "" -- 426
		elseif event.name == "museumDone" then -- 426
			museumDone = true -- 428
		elseif event.name == "storyBeat" then -- 428
			if event.data.beat == "talent_picked" then -- 428
				talentPicked = true -- 431
				talentPickedId = type(event.data.talent) == "string" and event.data.talent or "" -- 432
				talentPickedRank = type(event.data.rank) == "number" and event.data.rank or 1 -- 433
			end -- 433
			storyBeats[#storyBeats + 1] = { -- 435
				beat = type(event.data.beat) == "string" and event.data.beat or "", -- 436
				x = type(event.data.x) == "number" and event.data.x or p.player.x, -- 437
				room = type(event.data.room) == "string" and event.data.room or p.room.key, -- 438
				item = type(event.data.item) == "string" and event.data.item or "" -- 439
			} -- 439
		elseif event.name == "endingReached" then -- 439
			endingReached = true -- 442
			ending = type(event.data.ending) == "string" and event.data.ending or "" -- 443
			endingOfficial = event.data.official == true -- 444
			endingLines = __TS__ArrayIsArray(event.data.lines) and __TS__ArrayMap( -- 445
				event.data.lines, -- 446
				function(____, v) return type(v) == "string" and v or "" end -- 446
			) or ({}) -- 446
		elseif event.name == "campaignFailed" and event.data.reset == true then -- 446
			campaignFailedReset = true -- 449
			fallenBuild = event.data.fallenBuild -- 450
			campaignFailedRoom = type(event.data.room) == "string" and event.data.room or "" -- 451
		elseif event.name == "pickup" then -- 451
			pickupTaken = true -- 453
			pickupKind = type(event.data.kind) == "string" and event.data.kind or "" -- 454
			pickupLabel = type(event.data.label) == "string" and event.data.label or "" -- 455
		elseif event.name == "pickupRejected" then -- 455
			pickupRejected = true -- 457
			pickupRejectedKind = type(event.data.kind) == "string" and event.data.kind or "" -- 458
		elseif event.name == "craftStart" then -- 458
			craftStarted = true -- 460
		elseif event.name == "craftDone" then -- 460
			craftDone = true -- 462
		end -- 462
	end -- 462
	self.prevRoomKey = p.room.key -- 467
	self.prevPhase = p.phase -- 468
	self.prevHp = p.hp -- 469
	self.prevTrace = p.trace -- 470
	self.prevCoveredFlash = p.coveredFlash -- 471
	self.prevRollT = p.player.rollT -- 472
	self.prevCalmTick = p.escort.calmTick -- 473
	self.prevKnocks = p.knocks -- 474
	self.prevBottleLandT = p.bottleLandT -- 475
	self.prevCartDocked = p.cartDocked -- 476
	self.prevCheckpoint = p.checkpoint -- 477
	self.prevCaughtT = p.caughtT -- 478
	self.prevGateSpawned = p.gateSpawned -- 479
	self.prevAliveMask = {} -- 480
	do -- 480
		i = 0 -- 481
		while i < #p.enemies do -- 481
			local ____self_prevAliveMask_3 = self.prevAliveMask -- 481
			____self_prevAliveMask_3[#____self_prevAliveMask_3 + 1] = p.enemies[i + 1].alive -- 482
			i = i + 1 -- 481
		end -- 481
	end -- 481
	local ____shotFired_5 = shotFired -- 486
	local ____shotHit_6 = shotHit -- 487
	local ____shotFired_4 -- 488
	if shotFired then -- 488
		____shotFired_4 = p.trace -- 488
	else -- 488
		____shotFired_4 = nil -- 488
	end -- 488
	return { -- 485
		shotFired = ____shotFired_5, -- 486
		shotHit = ____shotHit_6, -- 487
		shotTrace = ____shotFired_4, -- 488
		enemyKilledX = enemyKilledX, -- 489
		enemyKilledY = enemyKilledY, -- 490
		playerHit = playerHit, -- 491
		coverDeflect = coverDeflect, -- 492
		rollStarted = rollStarted, -- 493
		knockPulse = knockPulse, -- 494
		knockX = knockX, -- 495
		knockY = knockY, -- 496
		bottleLanded = bottleLanded, -- 497
		bottleLandX = bottleLandX, -- 498
		bottleLandY = bottleLandY, -- 499
		cartJustDocked = cartJustDocked, -- 500
		checkpointJustHit = checkpointJustHit, -- 501
		caughtTriggered = caughtTriggered, -- 502
		phaseChanged = phaseChanged, -- 503
		roomChanged = roomChanged or migratedRoomChange, -- 504
		gateWaveSpawned = gateWaveSpawned, -- 505
		storyRouteLocked = storyRouteLocked, -- 507
		storyRoute = p.storyRoute, -- 508
		gateRested = gateRested, -- 509
		handJustTied = handJustTied, -- 510
		handReleased = handReleased, -- 511
		storyLine = storyLine, -- 512
		storyLineText = storyLineText, -- 513
		storyExit = storyExit, -- 514
		storyExitRoute = storyExitRoute, -- 515
		carryStarted = carryStarted, -- 516
		reloadOpened = reloadOpened, -- 517
		reloadSolved = reloadSolved, -- 518
		reloadEffect = reloadEffect, -- 519
		reloadApplied = reloadApplied, -- 520
		reloadAppliedEffect = reloadAppliedEffect, -- 521
		reloadTimeout = reloadTimeout, -- 522
		reloadInvalid = reloadInvalid, -- 523
		segmentDone = segmentDone, -- 524
		segmentKey = segmentKey, -- 525
		segmentNext = segmentNext, -- 526
		benchOpened = benchOpened, -- 527
		benchCrafted = benchCrafted, -- 528
		benchCraftedWeapon = benchCraftedWeapon, -- 529
		benchEquipped = benchEquipped, -- 530
		benchClosed = benchClosed, -- 531
		benchRejected = benchRejected, -- 532
		benchRejectReason = benchRejectReason, -- 533
		endingReached = endingReached, -- 534
		ending = ending, -- 535
		endingOfficial = endingOfficial, -- 536
		endingLines = endingLines, -- 537
		museumStep = museumStep, -- 538
		museumStepName = museumStepName, -- 539
		museumDone = museumDone, -- 540
		storyBeats = storyBeats, -- 541
		talentPicked = talentPicked, -- 542
		talentPickedId = talentPickedId, -- 543
		talentPickedRank = talentPickedRank, -- 544
		campaignFailedReset = campaignFailedReset, -- 545
		campaignFailedRoom = campaignFailedRoom, -- 546
		fallenBuild = fallenBuild, -- 547
		pickupTaken = pickupTaken, -- 548
		pickupKind = pickupKind, -- 549
		pickupLabel = pickupLabel, -- 550
		pickupRejected = pickupRejected, -- 551
		pickupRejectedKind = pickupRejectedKind, -- 552
		craftStarted = craftStarted, -- 553
		craftDone = craftDone, -- 554
		rawEvents = rawEvents, -- 556
		eventSeq = self.eventSeq, -- 557
		roomSessionId = self.roomSessionId, -- 558
		checkpoint = p.checkpoint, -- 559
		eventSummary = eventSummary -- 560
	} -- 560
end -- 262
--- 每次只展示最相关的就近操作。走到可触发的位置才显示按键。
function ____exports.deriveWorldPrompt(p) -- 567
	local room = p.room -- 568
	local player = p.player -- 569
	if p.paused or not player.alive then -- 569
		return nil -- 571
	end -- 571
	if (room.key == "prologue" or room.key == "city_night") and p.phase == "prologue-wait" then -- 571
		local ____opt_9 = room.story -- 571
		local ____opt_7 = ____opt_9 and ____opt_9.prologue -- 571
		local reach = ____opt_7 and ____opt_7.giveReach or 46 -- 575
		if math.abs(player.x - p.partner.x) <= reach and inReachDepth(player.depth, p.partner.depth) then -- 575
			return { -- 577
				x = p.partner.x, -- 577
				y = p.partner.y + p.partner.depth * DEPTH_Y_SCALE + p.partner.h + 22, -- 577
				keyTag = "E", -- 577
				label = "递出红布袋与铜腰牌", -- 577
				urgent = false -- 577
			} -- 577
		end -- 577
		return nil -- 579
	end -- 579
	if not p.childMode and p.escort.state == "frozen" then -- 579
		if math.abs(player.x - p.partner.x) <= CALM_REACH and inReachDepth(player.depth, p.partner.depth) then -- 579
			return { -- 584
				x = p.partner.x, -- 584
				y = p.partner.y + p.partner.depth * DEPTH_Y_SCALE + p.partner.h + 22, -- 584
				keyTag = "E", -- 584
				label = "安抚小满", -- 584
				urgent = true -- 584
			} -- 584
		end -- 584
		return nil -- 586
	end -- 586
	local ____opt_11 = room.story -- 586
	local gate = ____opt_11 and ____opt_11.gate -- 589
	if gate ~= nil then -- 589
		if p.phase == "gate-idle" then -- 589
			local atWait = p:isGatePartnerReady() -- 592
			local nearWinch = p:isNearGateWinchZone() -- 593
			local atWinch = p:isAtGateWinch() -- 594
			local winchOnRight = player.x < gate.winchX -- 595
			local dirTag = winchOnRight and "→" or "←" -- 596
			if p.gateNeedConfirm then -- 596
				if nearWinch and atWait then -- 596
					return { -- 599
						x = gate.winchX, -- 599
						y = 84, -- 599
						keyTag = "E", -- 599
						label = "重新守门", -- 599
						urgent = true -- 599
					} -- 599
				end -- 599
				if atWait then -- 599
					return { -- 602
						x = player.x, -- 603
						y = player.y + player.h + 24, -- 604
						keyTag = dirTag, -- 605
						label = winchOnRight and "前往右侧绞盘重新守门" or "回左侧绞盘重新守门", -- 606
						urgent = true -- 607
					} -- 607
				end -- 607
			elseif atWait then -- 607
				if nearWinch and not atWinch then -- 607
					return { -- 612
						x = gate.winchX, -- 612
						y = 84, -- 612
						keyTag = "E", -- 612
						label = "启动绞盘守门", -- 612
						urgent = true -- 612
					} -- 612
				end -- 612
				if not nearWinch then -- 612
					return { -- 615
						x = player.x, -- 616
						y = player.y + player.h + 24, -- 617
						keyTag = dirTag, -- 618
						label = winchOnRight and "小满已就位 · 前往右侧绞盘" or "小满已就位 · 回左侧绞盘", -- 619
						urgent = true -- 620
					} -- 620
				end -- 620
			end -- 620
		end -- 620
		if p.phase == "gate-send" and math.abs(player.x - gate.doorX) <= 60 and inReachDepth(player.depth) then -- 620
			return { -- 626
				x = gate.doorX, -- 626
				y = 98, -- 626
				keyTag = "E", -- 626
				label = "送小满出城", -- 626
				urgent = true -- 626
			} -- 626
		end -- 626
		if p.phase == "gate-wait" then -- 626
			local ratio = math.max( -- 630
				0, -- 630
				math.min(1, p.handTicks / p.handNeedTicks) -- 630
			) -- 630
			return { -- 631
				x = gate.doorX + 30, -- 632
				y = 96, -- 632
				keyTag = p.handArmed and "按住 E" or "松开再按住 E", -- 633
				label = p.handTicks > 0 and "牵起小满" or "把手伸给她", -- 634
				urgent = p.handArmed, -- 635
				progress = ratio -- 635
			} -- 635
		end -- 635
		if p.phase == "gate-hand" then -- 635
			return { -- 639
				x = gate.doorX + 30, -- 639
				y = 96, -- 639
				keyTag = "E", -- 639
				label = "我们走吧。", -- 639
				urgent = false -- 639
			} -- 639
		end -- 639
		if p.phase == "gate-walk" then -- 639
			return { -- 642
				x = player.x, -- 642
				y = player.y + player.h + 22, -- 642
				keyTag = "→", -- 642
				label = "走向城外", -- 642
				urgent = false -- 642
			} -- 642
		end -- 642
	end -- 642
	if p.reloadOpen then -- 642
		local need = math.max( -- 648
			1, -- 648
			p:reloadNeedTicks() -- 648
		) -- 648
		local ratio = math.max( -- 649
			0, -- 649
			math.min(1, p.reloadAnswerTicks / need) -- 649
		) -- 649
		return { -- 650
			x = player.x, -- 651
			y = player.y + player.depth * DEPTH_Y_SCALE + player.h + 34, -- 651
			keyTag = "连线", -- 652
			label = "画到枪机复位", -- 652
			urgent = p.reloadAnswerTicks > need * 0.7, -- 652
			progress = ratio -- 652
		} -- 652
	end -- 652
	if p.reloadPendingEffect ~= "" then -- 652
		return { -- 656
			x = player.x, -- 657
			y = player.y + player.depth * DEPTH_Y_SCALE + player.h + 34, -- 657
			keyTag = "左键", -- 658
			label = "枪机已上势 · 打下一枪", -- 658
			urgent = false -- 658
		} -- 658
	end -- 658
	if room.key == "gatepath" and not p.carryOn then -- 658
		return { -- 662
			x = player.x, -- 662
			y = player.y + player.h + 24, -- 662
			keyTag = "→", -- 662
			label = "走到高石阶", -- 662
			urgent = false -- 662
		} -- 662
	end -- 662
	if p:inCraftBenchReach() then -- 662
		local bx = room.key == "north_road" and room.minX + 2620 or room.minX + 620 -- 665
		return { -- 666
			x = bx, -- 666
			y = 92, -- 666
			keyTag = "E", -- 666
			label = "在工台改制火铳", -- 666
			urgent = false -- 666
		} -- 666
	end -- 666
	if (room.key == "escort2" or room.key == "escort3" or room.key == "escort4" or room.key == "escort5") and p.carryOn then -- 666
		local hasAliveEnemy = false -- 669
		local ei = 0 -- 670
		do -- 670
			ei = 0 -- 671
			while ei < #p.enemies do -- 671
				if p.enemies[ei + 1].alive then -- 671
					hasAliveEnemy = true -- 673
					break -- 674
				end -- 674
				ei = ei + 1 -- 671
			end -- 671
		end -- 671
		local nearExit = room.campaign ~= nil and room.campaign.exitX - player.x <= 280 -- 677
		if not hasAliveEnemy or nearExit then -- 677
			return { -- 679
				x = player.x, -- 679
				y = player.y + player.h + 24, -- 679
				keyTag = "→", -- 679
				label = "带她走到出口", -- 679
				urgent = false -- 679
			} -- 679
		end -- 679
	end -- 679
	local cart = room.cart -- 683
	if (room.key == "checkpoint" or room.key == "outside" or room.key == "xiaoman_journey" or room.key == "c2-granary" or room.key == "city_night" or room.key == "tutorial" and not p.childMode) and not p.cartDocked and cart.bodyW > 0 then -- 683
		local handleX = p.cartAxle + cart.handleOffset -- 685
		if p.gripping or p:cartHandleInReach() then -- 685
			return { -- 687
				x = handleX, -- 688
				y = cart.baseY + (cart.depth or 0) * DEPTH_Y_SCALE + cart.wheelR + cart.bodyH + 46, -- 689
				keyTag = (room.key == "c2-granary" or room.key == "city_night") and "E 握柄 + D" or "按住 E + D", -- 690
				label = (room.key == "outside" or room.key == "xiaoman_journey") and "向前拉车" or "向前推车", -- 691
				urgent = false -- 692
			} -- 692
		end -- 692
	end -- 692
	if (room.key == "outside" or room.key == "xiaoman_journey") and p.cartDocked and p.checkpoint < room.arch.x1 and player.y > room.arch.y + 22 and player.x < room.arch.x1 + 240 then -- 692
		local stairs = room.stairs[1] -- 697
		if stairs ~= nil then -- 697
			return { -- 699
				x = stairs.x0, -- 699
				y = stairs.y0 + 30, -- 699
				keyTag = "←", -- 699
				label = "从石阶下到地面", -- 699
				urgent = false -- 699
			} -- 699
		end -- 699
	end -- 699
	local mechanism = p:nearbyCampaignMechanism() -- 703
	if (mechanism and mechanism.interact) ~= nil then -- 703
		local kind = mechanism.interact.kind -- 705
		local label = kind == "open_board" and "放下窗板" or (kind == "lower_curtain" and "放下木帘" or "抬起门锁") -- 706
		return { -- 707
			x = (mechanism.x0 + mechanism.x1) / 2, -- 707
			y = mechanism.y1 + 24, -- 707
			keyTag = "E", -- 707
			label = label, -- 707
			urgent = true -- 707
		} -- 707
	end -- 707
	local isBottleRoom = room.key == "village" or room.key == "xiaoman_journey" and player.x >= XIAOMAN_WORLD.outsideEndX and player.x <= XIAOMAN_WORLD.culvertX1 + 20 or room.key == "tutorial" and p.childMode -- 710
	if isBottleRoom and p.scavChase then -- 710
		local ____player_crouch_15 -- 714
		if player.crouch then -- 714
			____player_crouch_15 = nil -- 714
		else -- 714
			____player_crouch_15 = { -- 714
				x = player.x, -- 715
				y = player.y + player.h + 22, -- 715
				keyTag = "按住 Ctrl", -- 715
				label = "蹲下躲避", -- 715
				urgent = true -- 715
			} -- 715
		end -- 715
		return ____player_crouch_15 -- 714
	end -- 714
	if isBottleRoom and not p.passed then -- 714
		local bottle = room.bottle -- 720
		if p.hasBottle then -- 720
			return { -- 722
				x = player.x, -- 723
				y = player.y + player.h + 26, -- 723
				keyTag = p.aimHold >= 0.12 and "松开 F" or "按住 F", -- 724
				label = p.aimHold >= 0.12 and "投瓶" or "瞄准铁盆", -- 725
				urgent = false -- 725
			} -- 725
		end -- 725
		if bottle ~= nil and p:canPickUpBottle() then -- 725
			return { -- 729
				x = bottle.x, -- 729
				y = bottle.y + 36, -- 729
				keyTag = "E", -- 729
				label = "拾起瓶子", -- 729
				urgent = false -- 729
			} -- 729
		end -- 729
	end -- 729
	if room.key == "xiaoman_journey" and not player.crouch then -- 729
		local arch = room.arch -- 735
		local archDepthOk = arch.depth == nil or player.depth >= arch.depth.min - 12 and player.depth <= arch.depth.max + 12 -- 736
		if p.cartDocked and arch.h > 0 and player.y <= arch.y + 28 and player.x >= arch.x0 - 56 and player.x < arch.x1 and archDepthOk then -- 736
			return { -- 738
				x = (arch.x0 + arch.x1) * 0.5, -- 738
				y = arch.y + arch.h + 44, -- 738
				keyTag = "按住 Ctrl", -- 738
				label = "蹲着穿过拱洞", -- 738
				urgent = false -- 738
			} -- 738
		end -- 738
		local ____table = room.arches ~= nil and #room.arches > 0 and room.arches[1] or nil -- 740
		if ____table ~= nil and ____table.h > 0 and player.y <= ____table.y + 28 and player.x >= ____table.x0 - 56 and player.x < ____table.x1 then -- 740
			local tDepthOk = ____table.depth == nil or player.depth >= ____table.depth.min - 12 and player.depth <= ____table.depth.max + 12 -- 742
			if tDepthOk then -- 742
				return { -- 744
					x = (____table.x0 + ____table.x1) * 0.5, -- 744
					y = ____table.y + ____table.h + 44, -- 744
					keyTag = "按住 Ctrl", -- 744
					label = "蹲着钻过桌下", -- 744
					urgent = false -- 744
				} -- 744
			end -- 744
		end -- 744
		if player.x >= XIAOMAN_WORLD.culvertX0 - 70 and player.x <= XIAOMAN_WORLD.culvertX1 - 20 and player.y <= 24 then -- 744
			return { -- 748
				x = XIAOMAN_WORLD.culvertX0 + 30, -- 748
				y = 74, -- 748
				keyTag = "按住 Ctrl + D", -- 748
				label = "蹲着钻过右墙暗渠", -- 748
				urgent = false -- 748
			} -- 748
		end -- 748
	end -- 748
	local arch = room.arch -- 752
	local archDepthOk = arch.depth == nil or player.depth >= arch.depth.min - 12 and player.depth <= arch.depth.max + 12 -- 753
	if room.key ~= "xiaoman_journey" and (isBottleRoom or room.key == "outside" and p.cartDocked) and arch.h > 0 and not player.crouch and player.y <= arch.y + 28 and player.x >= arch.x0 - 56 and player.x < arch.x1 and archDepthOk then -- 753
		return { -- 758
			x = (arch.x0 + arch.x1) * 0.5, -- 759
			y = arch.y + arch.h + 44, -- 759
			keyTag = "按住 Ctrl", -- 760
			label = room.key == "village" and "蹲着钻过桌下" or "蹲着穿过拱洞", -- 760
			urgent = false -- 760
		} -- 760
	end -- 760
	local ____opt_16 = room.story -- 760
	local museum = ____opt_16 and ____opt_16.museum -- 764
	if room.key == "museum" and museum ~= nil then -- 764
		local cabX = p.ox + 638 -- 766
		local lampX = p.ox + 1140 -- 767
		if p.phase == "museum-cabinet" then -- 767
			return { -- 769
				x = cabX, -- 769
				y = 64 + 44, -- 769
				keyTag = "E", -- 769
				label = "主展柜前 · 收枪观展", -- 769
				urgent = true -- 769
			} -- 769
		end -- 769
		if p.phase == "museum-hall" then -- 769
			local nearLamp = player.x >= p.ox + 1058 -- 772
			return { -- 773
				x = lampX, -- 774
				y = 120, -- 775
				keyTag = nearLamp and "E" or "→", -- 776
				label = nearLamp and "末厅 · 把灯转向西窗" or "沿展厅观展 · 前往末厅西窗", -- 777
				urgent = nearLamp -- 778
			} -- 778
		end -- 778
		if p.phase == "museum-lamp" then -- 778
			return { -- 782
				x = lampX, -- 782
				y = 120, -- 782
				keyTag = "E", -- 782
				label = "末厅 · 把灯转向西窗", -- 782
				urgent = true -- 782
			} -- 782
		end -- 782
		if p.phase == "museum-return" then -- 782
			return { -- 785
				x = cabX, -- 785
				y = 64 + 44, -- 785
				keyTag = "E", -- 785
				label = "回柜边 · 轻敲两下", -- 785
				urgent = true -- 785
			} -- 785
		end -- 785
		if p.phase == "museum-done" then -- 785
			return { -- 788
				x = cabX, -- 788
				y = 64 + 44, -- 788
				keyTag = "E", -- 788
				label = "回柜边 · 灯还亮着", -- 788
				urgent = false -- 788
			} -- 788
		end -- 788
		return nil -- 790
	end -- 790
	local ____opt_18 = room.story -- 790
	local tower = ____opt_18 and ____opt_18.tower -- 793
	local towerOx = room.key == "xiaoman_journey" and XIAOMAN_WORLD.towerOffset or p.ox -- 794
	if p.phase == "tower-wait" and tower ~= nil then -- 794
		local near = p:isNearTowerDoor() -- 796
		return { -- 797
			x = tower.doorX, -- 797
			y = 127, -- 797
			keyTag = near and "E" or "→", -- 797
			label = near and "敲木门" or "走到木门前", -- 797
			urgent = false -- 797
		} -- 797
	end -- 797
	if p.phase == "tower-enter" then -- 797
		return { -- 800
			x = towerOx + 605, -- 800
			y = 64, -- 800
			keyTag = "→", -- 800
			label = "跨过门槛 · 走到值夜桌前", -- 800
			urgent = false -- 800
		} -- 800
	end -- 800
	if p.phase == "tower-desk" then -- 800
		if not p:isNearTowerDesk() then -- 800
			return { -- 804
				x = towerOx + 605, -- 804
				y = 64, -- 804
				keyTag = "→", -- 804
				label = "走近值夜桌交物", -- 804
				urgent = false -- 804
			} -- 804
		end -- 804
		return { -- 806
			x = towerOx + 605, -- 807
			y = 64, -- 807
			keyTag = "按住 E", -- 807
			label = "交出红布袋、铜腰牌与纸条", -- 807
			progress = p.deskHold / 36, -- 808
			urgent = true -- 808
		} -- 808
	end -- 808
	if p.phase == "tower-given" then -- 808
		return { -- 812
			x = towerOx + 605, -- 812
			y = 64, -- 812
			keyTag = "", -- 812
			label = "看登记簿 · 西窗的灯", -- 812
			urgent = false -- 812
		} -- 812
	end -- 812
	if room.key ~= "prologue" and not p:isPrologueLike() and not p.childMode and p.coverNear and not p.coverHug and not p.gripping and p.escort.state ~= "calming" and (gate == nil or p.phase == "gate-hold" or p.phase == "city-explore") then -- 812
		return { -- 817
			x = player.x, -- 818
			y = player.y + player.depth * DEPTH_Y_SCALE + player.h + 25, -- 818
			keyTag = "按住 Shift", -- 819
			label = "贴靠掩体", -- 819
			urgent = gate ~= nil -- 819
		} -- 819
	end -- 819
	return nil -- 822
end -- 567
return ____exports -- 567