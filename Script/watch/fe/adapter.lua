-- [ts]: adapter.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySort = ____lualib.__TS__ArraySort -- 1
local __TS__ArrayIsArray = ____lualib.__TS__ArrayIsArray -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew -- 1
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush -- 1
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread -- 1
local __TS__ArrayFind = ____lualib.__TS__ArrayFind -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local ____exports = {} -- 1
local ____escort = require("Script.watch.escort") -- 9
local CALM_REACH = ____escort.CALM_REACH -- 9
local ____depth = require("Script.watch.depth") -- 10
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 10
local inReachDepth = ____depth.inReachDepth -- 10
local ____rooms = require("Script.watch.rooms") -- 11
local DRYGOODS_WINDOW = ____rooms.DRYGOODS_WINDOW -- 11
local PROLOGUE_FEATURES = ____rooms.PROLOGUE_FEATURES -- 11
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
____exports.PlayAdapter = __TS__Class() -- 213
local PlayAdapter = ____exports.PlayAdapter -- 213
PlayAdapter.name = "PlayAdapter" -- 213
function PlayAdapter.prototype.____constructor(self) -- 213
	self.prevRoomKey = "" -- 214
	self.prevPhase = "" -- 215
	self.prevHp = 3 -- 216
	self.prevCoveredFlash = 0 -- 218
	self.prevRollT = 0 -- 219
	self.prevCalmTick = 0 -- 220
	self.prevKnocks = 0 -- 221
	self.prevBottleLandT = 0 -- 222
	self.prevCartDocked = false -- 223
	self.prevCheckpoint = -1 -- 224
	self.prevCaughtT = 0 -- 225
	self.prevGateSpawned = 0 -- 226
	self.prevAliveMask = {} -- 227
	self.roomSessionId = 0 -- 228
	self.eventSeq = 0 -- 229
end -- 213
function PlayAdapter.prototype.getRoomSessionId(self) -- 231
	return self.roomSessionId -- 232
end -- 231
function PlayAdapter.prototype.getEventSeq(self) -- 235
	return self.eventSeq -- 236
end -- 235
function PlayAdapter.prototype.emptyFrame(self, p) -- 239
	return ____exports.createEmptyFrameEvents(self.roomSessionId, self.eventSeq, p ~= nil and p.checkpoint or -1) -- 240
end -- 239
function PlayAdapter.prototype.reset(self, p) -- 247
	self.roomSessionId = self.roomSessionId + 1 -- 248
	self.prevRoomKey = p ~= nil and p.room.key or "" -- 249
	self.prevPhase = p ~= nil and p.phase or "" -- 250
	self.prevHp = p ~= nil and p.hp or 3 -- 251
	self.prevTrace = nil -- 252
	self.prevCoveredFlash = 0 -- 253
	self.prevRollT = 0 -- 254
	self.prevCalmTick = 0 -- 255
	self.prevKnocks = 0 -- 256
	self.prevBottleLandT = 0 -- 257
	local ____temp_0 -- 258
	if p ~= nil then -- 258
		____temp_0 = p.cartDocked -- 258
	else -- 258
		____temp_0 = false -- 258
	end -- 258
	self.prevCartDocked = ____temp_0 -- 258
	self.prevCheckpoint = p ~= nil and p.checkpoint or -1 -- 259
	self.prevCaughtT = 0 -- 260
	self.prevGateSpawned = p ~= nil and p.gateSpawned or 0 -- 261
	self.prevAliveMask = {} -- 262
	if p ~= nil then -- 262
		local i = 0 -- 264
		do -- 264
			i = 0 -- 265
			while i < #p.enemies do -- 265
				local ____self_prevAliveMask_1 = self.prevAliveMask -- 265
				____self_prevAliveMask_1[#____self_prevAliveMask_1 + 1] = p.enemies[i + 1].alive -- 266
				i = i + 1 -- 265
			end -- 265
		end -- 265
	end -- 265
end -- 247
function PlayAdapter.prototype.sample(self, p) -- 272
	local roomChanged = self.prevRoomKey ~= "" and self.prevRoomKey ~= p.room.key -- 273
	if roomChanged then -- 273
		self:reset(p) -- 275
	end -- 275
	local rawEvents = p:drainEvents() -- 278
	if #rawEvents > 1 then -- 278
		__TS__ArraySort( -- 281
			rawEvents, -- 281
			function(____, a, b) return a.seq ~= b.seq and a.seq - b.seq or a.tick - b.tick end -- 281
		) -- 281
	end -- 281
	local eventSummary = {} -- 283
	local shotFired = p.trace ~= nil and p.trace ~= self.prevTrace -- 284
	local shotHit = shotFired and p.trace ~= nil and p.trace.hit -- 285
	local enemyKilledX = -9999 -- 286
	local enemyKilledY = 0 -- 287
	local i = 0 -- 288
	do -- 288
		i = 0 -- 289
		while i < #p.enemies do -- 289
			local ____temp_2 -- 290
			if i < #self.prevAliveMask then -- 290
				____temp_2 = self.prevAliveMask[i + 1] -- 290
			else -- 290
				____temp_2 = true -- 290
			end -- 290
			local wasAlive = ____temp_2 -- 290
			if wasAlive and not p.enemies[i + 1].alive then -- 290
				enemyKilledX = p.enemies[i + 1].x -- 292
				enemyKilledY = p.enemies[i + 1].y + (p.enemies[i + 1].depth or 0) * DEPTH_Y_SCALE + p.enemies[i + 1].h * 0.55 -- 293
			end -- 293
			i = i + 1 -- 289
		end -- 289
	end -- 289
	local playerHit = p.hp < self.prevHp or self.prevPhase == "gate-hold" and p.phase == "gate-idle" and p.gateNeedConfirm -- 297
	local coverDeflect = p.coveredFlash > self.prevCoveredFlash + 0.05 -- 298
	local rollStarted = p.player.rollT > 0 and self.prevRollT <= 0 -- 299
	local knockPulse = false -- 302
	local knockX = p.player.x -- 303
	local knockY = p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.5 -- 304
	local bottleLanded = p.bottleLandT > self.prevBottleLandT + 0.1 and p.bottleLandX >= 0 -- 306
	local bottleLandX = p.bottleLandX -- 307
	local bottleLandY = p.bottleLandY -- 308
	local cartJustDocked = p.cartDocked and not self.prevCartDocked -- 309
	local checkpointJustHit = p.checkpoint >= 0 and p.checkpoint ~= self.prevCheckpoint -- 310
	local caughtTriggered = p.caughtT > 0 and self.prevCaughtT <= 0 -- 311
	local phaseChanged = self.prevPhase ~= "" and self.prevPhase ~= p.phase -- 312
	local gateWaveSpawned = p.gateSpawned > self.prevGateSpawned -- 313
	local migratedRoomChange = false -- 314
	local storyRouteLocked = false -- 316
	local gateRested = false -- 317
	local handJustTied = false -- 318
	local handReleased = false -- 319
	local storyLine = false -- 320
	local storyLineText = "" -- 321
	local storyExit = false -- 322
	local storyExitRoute = "" -- 323
	local carryStarted = false -- 324
	local reloadOpened = false -- 325
	local reloadSolved = false -- 326
	local reloadEffect = "" -- 327
	local reloadApplied = false -- 328
	local reloadAppliedEffect = "" -- 329
	local reloadTimeout = false -- 330
	local reloadInvalid = false -- 331
	local segmentDone = false -- 332
	local segmentKey = "" -- 333
	local segmentNext = "" -- 334
	local benchOpened = false -- 335
	local benchCrafted = false -- 336
	local benchCraftedWeapon = "" -- 337
	local benchEquipped = false -- 338
	local benchClosed = false -- 339
	local benchRejected = false -- 340
	local benchRejectReason = "" -- 341
	local endingReached = false -- 342
	local museumStep = false -- 343
	local museumStepName = "" -- 344
	local museumDone = false -- 345
	local ending = "" -- 346
	local endingOfficial = false -- 347
	local endingLines = {} -- 348
	local storyBeats = {} -- 349
	local talentPicked = false -- 350
	local talentPickedId = "" -- 351
	local talentPickedRank = 0 -- 352
	local campaignFailedReset = false -- 353
	local campaignFailedRoom = "" -- 354
	local fallenBuild -- 355
	local pickupTaken = false -- 356
	local pickupKind = "" -- 357
	local pickupLabel = "" -- 358
	local pickupRejected = false -- 359
	local pickupRejectedKind = "" -- 360
	local craftStarted = false -- 361
	local craftDone = false -- 362
	for ____, event in ipairs(rawEvents) do -- 363
		self.eventSeq = self.eventSeq + 1 -- 364
		eventSummary[#eventSummary + 1] = (((tostring(event.seq) .. "@") .. tostring(event.tick)) .. ":") .. event.name -- 365
		if event.name == "knock" then -- 365
			knockPulse = true -- 368
			local x = event.data.x -- 369
			knockX = type(x) == "number" and x or p.player.x -- 370
			knockY = p.escort.state == "calming" and p.partner.y + p.partner.depth * DEPTH_Y_SCALE + 28 or p.player.y + p.player.depth * DEPTH_Y_SCALE + p.player.h * 0.55 -- 371
		elseif event.name == "actorHit" or event.name == "gateFailed" then -- 371
			playerHit = true -- 375
		elseif event.name == "coverBlocked" then -- 375
			coverDeflect = true -- 377
		elseif event.name == "bottleLanded" then -- 377
			bottleLanded = true -- 379
			if type(event.data.x) == "number" then -- 379
				bottleLandX = event.data.x -- 381
			end -- 381
			if type(event.data.y) == "number" then -- 381
				bottleLandY = event.data.y -- 384
			end -- 384
		elseif event.name == "cartDocked" then -- 384
			cartJustDocked = true -- 387
		elseif event.name == "roomChange" then -- 387
			migratedRoomChange = true -- 389
		elseif event.name == "storyRouteLocked" then -- 389
			storyRouteLocked = true -- 391
		elseif event.name == "gateCountDone" and p.storyRoute == "soldier" then -- 391
			gateRested = true -- 393
		elseif event.name == "handHeld" then -- 393
			handJustTied = true -- 395
		elseif event.name == "handRelease" then -- 395
			handReleased = true -- 397
		elseif event.name == "storyLine" then -- 397
			storyLine = true -- 399
			storyLineText = type(event.data.text) == "string" and event.data.text or "" -- 400
		elseif event.name == "storyExit" then -- 400
			storyExit = true -- 402
			storyExitRoute = type(event.data.route) == "string" and event.data.route or "" -- 403
		elseif event.name == "carryStart" then -- 403
			carryStarted = true -- 405
		elseif event.name == "reloadOpen" then -- 405
			reloadOpened = true -- 407
		elseif event.name == "reloadSolved" then -- 407
			reloadSolved = true -- 409
			reloadEffect = type(event.data.effect) == "string" and event.data.effect or "" -- 410
		elseif event.name == "reloadApplied" then -- 410
			reloadApplied = true -- 412
			reloadAppliedEffect = type(event.data.effect) == "string" and event.data.effect or "" -- 413
		elseif event.name == "reloadTimeout" then -- 413
			reloadTimeout = true -- 415
		elseif event.name == "reloadInvalid" then -- 415
			reloadInvalid = true -- 417
		elseif event.name == "segmentDone" then -- 417
			segmentDone = true -- 419
			segmentKey = type(event.data.room) == "string" and event.data.room or "" -- 420
			segmentNext = type(event.data.next) == "string" and event.data.next or "" -- 421
		elseif event.name == "benchOpen" then -- 421
			benchOpened = true -- 423
		elseif event.name == "benchCraft" then -- 423
			benchCrafted = true -- 425
			benchCraftedWeapon = type(event.data.weapon) == "string" and event.data.weapon or "" -- 426
		elseif event.name == "benchEquip" then -- 426
			benchEquipped = true -- 428
		elseif event.name == "benchClose" then -- 428
			benchClosed = true -- 430
		elseif event.name == "benchRejected" then -- 430
			benchRejected = true -- 432
			benchRejectReason = type(event.data.reason) == "string" and event.data.reason or "" -- 433
		elseif event.name == "museumStep" then -- 433
			museumStep = true -- 435
			museumStepName = type(event.data.step) == "string" and event.data.step or "" -- 436
		elseif event.name == "museumDone" then -- 436
			museumDone = true -- 438
		elseif event.name == "storyBeat" then -- 438
			if event.data.beat == "talent_picked" then -- 438
				talentPicked = true -- 441
				talentPickedId = type(event.data.talent) == "string" and event.data.talent or "" -- 442
				talentPickedRank = type(event.data.rank) == "number" and event.data.rank or 1 -- 443
			end -- 443
			storyBeats[#storyBeats + 1] = { -- 445
				beat = type(event.data.beat) == "string" and event.data.beat or "", -- 446
				x = type(event.data.x) == "number" and event.data.x or p.player.x, -- 447
				room = type(event.data.room) == "string" and event.data.room or p.room.key, -- 448
				item = type(event.data.item) == "string" and event.data.item or "" -- 449
			} -- 449
		elseif event.name == "endingReached" then -- 449
			endingReached = true -- 452
			ending = type(event.data.ending) == "string" and event.data.ending or "" -- 453
			endingOfficial = event.data.official == true -- 454
			endingLines = __TS__ArrayIsArray(event.data.lines) and __TS__ArrayMap( -- 455
				event.data.lines, -- 456
				function(____, v) return type(v) == "string" and v or "" end -- 456
			) or ({}) -- 456
		elseif event.name == "campaignFailed" and event.data.reset == true then -- 456
			campaignFailedReset = true -- 459
			fallenBuild = event.data.fallenBuild -- 460
			campaignFailedRoom = type(event.data.room) == "string" and event.data.room or "" -- 461
		elseif event.name == "pickup" then -- 461
			pickupTaken = true -- 463
			pickupKind = type(event.data.kind) == "string" and event.data.kind or "" -- 464
			pickupLabel = type(event.data.label) == "string" and event.data.label or "" -- 465
		elseif event.name == "pickupRejected" then -- 465
			pickupRejected = true -- 467
			pickupRejectedKind = type(event.data.kind) == "string" and event.data.kind or "" -- 468
		elseif event.name == "craftStart" then -- 468
			craftStarted = true -- 470
		elseif event.name == "craftDone" then -- 470
			craftDone = true -- 472
		end -- 472
	end -- 472
	self.prevRoomKey = p.room.key -- 477
	self.prevPhase = p.phase -- 478
	self.prevHp = p.hp -- 479
	self.prevTrace = p.trace -- 480
	self.prevCoveredFlash = p.coveredFlash -- 481
	self.prevRollT = p.player.rollT -- 482
	self.prevCalmTick = p.escort.calmTick -- 483
	self.prevKnocks = p.knocks -- 484
	self.prevBottleLandT = p.bottleLandT -- 485
	self.prevCartDocked = p.cartDocked -- 486
	self.prevCheckpoint = p.checkpoint -- 487
	self.prevCaughtT = p.caughtT -- 488
	self.prevGateSpawned = p.gateSpawned -- 489
	self.prevAliveMask = {} -- 490
	do -- 490
		i = 0 -- 491
		while i < #p.enemies do -- 491
			local ____self_prevAliveMask_3 = self.prevAliveMask -- 491
			____self_prevAliveMask_3[#____self_prevAliveMask_3 + 1] = p.enemies[i + 1].alive -- 492
			i = i + 1 -- 491
		end -- 491
	end -- 491
	local ____shotFired_5 = shotFired -- 496
	local ____shotHit_6 = shotHit -- 497
	local ____shotFired_4 -- 498
	if shotFired then -- 498
		____shotFired_4 = p.trace -- 498
	else -- 498
		____shotFired_4 = nil -- 498
	end -- 498
	return { -- 495
		shotFired = ____shotFired_5, -- 496
		shotHit = ____shotHit_6, -- 497
		shotTrace = ____shotFired_4, -- 498
		enemyKilledX = enemyKilledX, -- 499
		enemyKilledY = enemyKilledY, -- 500
		playerHit = playerHit, -- 501
		coverDeflect = coverDeflect, -- 502
		rollStarted = rollStarted, -- 503
		knockPulse = knockPulse, -- 504
		knockX = knockX, -- 505
		knockY = knockY, -- 506
		bottleLanded = bottleLanded, -- 507
		bottleLandX = bottleLandX, -- 508
		bottleLandY = bottleLandY, -- 509
		cartJustDocked = cartJustDocked, -- 510
		checkpointJustHit = checkpointJustHit, -- 511
		caughtTriggered = caughtTriggered, -- 512
		phaseChanged = phaseChanged, -- 513
		roomChanged = roomChanged or migratedRoomChange, -- 514
		gateWaveSpawned = gateWaveSpawned, -- 515
		storyRouteLocked = storyRouteLocked, -- 517
		storyRoute = p.storyRoute, -- 518
		gateRested = gateRested, -- 519
		handJustTied = handJustTied, -- 520
		handReleased = handReleased, -- 521
		storyLine = storyLine, -- 522
		storyLineText = storyLineText, -- 523
		storyExit = storyExit, -- 524
		storyExitRoute = storyExitRoute, -- 525
		carryStarted = carryStarted, -- 526
		reloadOpened = reloadOpened, -- 527
		reloadSolved = reloadSolved, -- 528
		reloadEffect = reloadEffect, -- 529
		reloadApplied = reloadApplied, -- 530
		reloadAppliedEffect = reloadAppliedEffect, -- 531
		reloadTimeout = reloadTimeout, -- 532
		reloadInvalid = reloadInvalid, -- 533
		segmentDone = segmentDone, -- 534
		segmentKey = segmentKey, -- 535
		segmentNext = segmentNext, -- 536
		benchOpened = benchOpened, -- 537
		benchCrafted = benchCrafted, -- 538
		benchCraftedWeapon = benchCraftedWeapon, -- 539
		benchEquipped = benchEquipped, -- 540
		benchClosed = benchClosed, -- 541
		benchRejected = benchRejected, -- 542
		benchRejectReason = benchRejectReason, -- 543
		endingReached = endingReached, -- 544
		ending = ending, -- 545
		endingOfficial = endingOfficial, -- 546
		endingLines = endingLines, -- 547
		museumStep = museumStep, -- 548
		museumStepName = museumStepName, -- 549
		museumDone = museumDone, -- 550
		storyBeats = storyBeats, -- 551
		talentPicked = talentPicked, -- 552
		talentPickedId = talentPickedId, -- 553
		talentPickedRank = talentPickedRank, -- 554
		campaignFailedReset = campaignFailedReset, -- 555
		campaignFailedRoom = campaignFailedRoom, -- 556
		fallenBuild = fallenBuild, -- 557
		pickupTaken = pickupTaken, -- 558
		pickupKind = pickupKind, -- 559
		pickupLabel = pickupLabel, -- 560
		pickupRejected = pickupRejected, -- 561
		pickupRejectedKind = pickupRejectedKind, -- 562
		craftStarted = craftStarted, -- 563
		craftDone = craftDone, -- 564
		rawEvents = rawEvents, -- 566
		eventSeq = self.eventSeq, -- 567
		roomSessionId = self.roomSessionId, -- 568
		checkpoint = p.checkpoint, -- 569
		eventSummary = eventSummary -- 570
	} -- 570
end -- 272
--- 旁白发现的标记与触发共用范围，避免标牌显示了却按不动。
function ____exports.storyDiscoveryPoint(p) -- 577
	local key = p.room.key -- 578
	local x = p.player.x - p.ox -- 579
	local floor = math.abs(p.player.y) < 20 -- 580
	local ____temp_9 = key == "s2-drygoods" -- 581
	if ____temp_9 then -- 581
		local ____opt_7 = p.run.props.s2_board -- 581
		____temp_9 = (____opt_7 and ____opt_7.broken) == true -- 581
	end -- 581
	if ____temp_9 then -- 581
		local ____opt_10 = p.run.props.opt_shadowdisc -- 581
		local turned = (____opt_10 and ____opt_10.broken) == true -- 582
		return { -- 583
			id = "opt_shadowdisc", -- 584
			x = p.ox + 730, -- 584
			y = 66, -- 584
			depth = 12, -- 584
			keyTag = "E", -- 584
			label = turned and "影戏盘 · 人影已合" or "转动影戏盘", -- 585
			urgent = false, -- 586
			ready = not turned and floor and x >= 680 and x <= 800, -- 586
			lines = {"OPT_SHADOWDISC", "OPT_SHADOWDISC_2", "OPT_SHADOWDISC_3"} -- 587
		} -- 587
	end -- 587
	if key == "outside" then -- 587
		return { -- 591
			id = "opt_shell", -- 591
			x = p.ox + 890, -- 591
			y = 48, -- 591
			keyTag = "E", -- 591
			label = "拨动贝壳风铃", -- 591
			urgent = false, -- 592
			ready = floor and x >= 830 and x <= 950, -- 592
			lines = {"OPT_SHELL"} -- 592
		} -- 592
	end -- 592
	if key == "village" and p.passed then -- 592
		return { -- 595
			id = "v3_grate_reply", -- 595
			x = p.ox + 621, -- 595
			y = 57, -- 595
			keyTag = "E", -- 595
			label = "隔着石栅回应", -- 595
			urgent = false, -- 596
			ready = x >= 550 and x <= 690, -- 596
			lines = {"D28", "D29"} -- 596
		} -- 596
	end -- 596
	if key == "forest" then -- 596
		return { -- 599
			id = "opt_hollow", -- 599
			x = p.ox + 350, -- 599
			y = 48, -- 599
			keyTag = "E", -- 599
			label = "拨开洞口落叶", -- 599
			urgent = false, -- 600
			ready = p.player.crouch and x >= 300 and x <= 400, -- 600
			lines = {"OPT_HOLLOW"} -- 600
		} -- 600
	end -- 600
	if key == "tower" and p.phase == "tower-wait" then -- 600
		return { -- 603
			id = "opt_lantern", -- 603
			x = p.ox + 344, -- 603
			y = 87, -- 603
			keyTag = "E", -- 603
			label = "扶正风灯", -- 603
			urgent = false, -- 604
			ready = x >= 300 and x <= 385, -- 604
			lines = {"OPT_LANTERN"} -- 604
		} -- 604
	end -- 604
	return nil -- 606
end -- 577
--- 场景内的操作锚点。未进入交互范围时只标物件，不显示按键。
function ____exports.worldInteractionPoints(p) -- 610
	local points = {} -- 611
	if p.paused or not p.player.alive or p.caughtT > 0 or p.wantRoom ~= "" or p.reloadOpen or p.craftBench.active then -- 611
		return points -- 612
	end -- 612
	local a = p.player -- 613
	local q = p.partner -- 614
	local room = p.room -- 615
	local key = room.key -- 616
	local function add(id, x, y, depth, label, ready, keyTag, urgent, progress) -- 617
		if keyTag == nil then -- 617
			keyTag = "E" -- 618
		end -- 618
		if urgent == nil then -- 618
			urgent = false -- 618
		end -- 618
		points[#points + 1] = { -- 619
			id = id, -- 619
			x = x, -- 619
			y = y, -- 619
			depth = depth, -- 619
			label = label, -- 619
			ready = ready, -- 619
			keyTag = keyTag, -- 619
			urgent = urgent, -- 619
			progress = progress -- 619
		} -- 619
	end -- 617
	if not p.childMode and q.alive and p.escort.state == "frozen" then -- 617
		add( -- 622
			"calm", -- 622
			q.x, -- 622
			q.h + q.y + 24, -- 622
			q.depth, -- 622
			"安抚小满", -- 622
			math.abs(a.x - q.x) <= CALM_REACH and inReachDepth(a.depth, q.depth), -- 622
			"E", -- 622
			true -- 622
		) -- 622
	end -- 622
	if key == "prologue" then -- 622
		if p.phase == "prologue-wait" then -- 622
			local ____array_17 = __TS__SparseArrayNew( -- 622
				"cabinet", -- 626
				q.x, -- 626
				q.y + q.h + 22, -- 626
				q.depth, -- 626
				"递出针套" -- 626
			) -- 626
			local ____math_abs_result_16 = math.abs(a.x - q.x) -- 627
			local ____opt_14 = room.story -- 627
			local ____opt_12 = ____opt_14 and ____opt_14.prologue -- 627
			__TS__SparseArrayPush( -- 627
				____array_17, -- 627
				____math_abs_result_16 <= (____opt_12 and ____opt_12.giveReach or 46) and inReachDepth(a.depth, q.depth) -- 627
			) -- 627
			add(__TS__SparseArraySpread(____array_17)) -- 626
			local take = p:wellWindow() and not p.wellTaken -- 628
			if take or p:canPersistProgress() and p.archive.artifactOwned and not p.archive.museumSeen then -- 628
				add( -- 630
					"well-secret", -- 630
					p.ox + p.wellX, -- 630
					PROLOGUE_FEATURES.well.promptY, -- 630
					PROLOGUE_FEATURES.well.depth, -- 630
					take and "俯身看井" or "进入纪念展厅", -- 631
					math.abs(a.x - p.ox - p.wellX) <= 44 and a.y < 20 and inReachDepth(a.depth) -- 631
				) -- 631
			end -- 631
		elseif p.phase == "prologue-follow" then -- 631
			local nearby = p:nearbyPrologueFeature() -- 634
			for ____, kind in ipairs({"niche", "well"}) do -- 635
				if p.ticks >= p.prologueFeatureUntil[kind] then -- 635
					local f = PROLOGUE_FEATURES[kind] -- 637
					add( -- 638
						kind, -- 638
						p.ox + f.x, -- 638
						f.promptY, -- 638
						f.depth, -- 638
						f.prompt, -- 638
						nearby == kind -- 638
					) -- 638
				end -- 638
			end -- 638
		end -- 638
	end -- 638
	local mechanism = p:nearbyCampaignMechanism() -- 643
	if p.isCampaign then -- 643
		for ____, b in ipairs(p.boxes) do -- 645
			do -- 645
				if not b.interact or b.hidden or b.broken or b.id == "c2_latch" and not p.cartDocked then -- 645
					goto __continue77 -- 646
				end -- 646
				local kind = b.interact.kind -- 647
				local depth = b.depth == nil and 0 or (b.depth.min + b.depth.max) * 0.5 -- 648
				local center = (b.x0 + b.x1) * 0.5 -- 649
				if kind == "open_board" then -- 649
					add( -- 651
						"s2_board", -- 651
						p.ox + DRYGOODS_WINDOW.x + DRYGOODS_WINDOW.width * 0.5, -- 651
						DRYGOODS_WINDOW.height + DRYGOODS_WINDOW.sill + 14, -- 652
						0, -- 652
						"拉开布行门牌", -- 652
						mechanism == b -- 652
					) -- 652
				else -- 652
					add( -- 654
						b.id or (kind .. ":") .. tostring(b.x0), -- 654
						center, -- 654
						b.y1 + 15, -- 654
						depth, -- 654
						kind == "lower_curtain" and "放下木帘" or "抬起门闩", -- 655
						mechanism == b -- 655
					) -- 655
				end -- 655
			end -- 655
			::__continue77:: -- 655
		end -- 655
	end -- 655
	if key == "escort3" then -- 655
		add( -- 660
			"bench", -- 660
			room.minX + 620, -- 660
			74, -- 660
			0, -- 660
			"在工台制作", -- 660
			a.x >= room.minX + 472 and a.x <= room.minX + 710 and a.y < 60 -- 660
		) -- 660
	end -- 660
	local cart = room.cart -- 662
	if not p.cartDocked and cart.bodyW > 0 then -- 662
		if key == "outside" then -- 662
			local red = __TS__ArrayFind( -- 665
				p.boxes, -- 665
				function(____, b) return b.id == "outside_red_cart" and b.x0 < p.ox + 250 end -- 665
			) -- 665
			if red ~= nil then -- 665
				local x = (red.x0 + red.x1) * 0.5 -- 667
				add( -- 668
					"red-cart", -- 668
					x, -- 668
					red.y1 + 15, -- 668
					0, -- 668
					"拉开挡路的红布车", -- 668
					math.abs(a.x - x) <= 70 and math.abs(a.y - 96) <= 26 -- 668
				) -- 668
			end -- 668
		end -- 668
		local campaign = key == "c2-granary" -- 671
		add( -- 672
			"cart", -- 672
			p.cartAxle + cart.handleOffset, -- 672
			cart.baseY + cart.wheelR + cart.bodyH + 16, -- 672
			cart.depth or 0, -- 672
			p.gripping and (campaign and "松开车把" or "松手放开车把") or (key == "outside" and "握住车把拉车" or "握住车把推车"), -- 673
			not p.escort.stopped and (p.gripping or p:cartHandleInReach()), -- 674
			p.gripping and (campaign and "E" or "松开 E") or (campaign and "E" or "按住 E") -- 675
		) -- 675
	end -- 675
	local ____opt_18 = room.story -- 675
	local gate = ____opt_18 and ____opt_18.gate -- 677
	if gate ~= nil then -- 677
		if p.phase == "gate-idle" then -- 677
			local ready = math.abs(a.x - gate.winchX) <= 24 and a.y < 20 and inReachDepth(a.depth) and q.alive and math.abs(q.x - gate.waitX) <= 60 -- 680
			add( -- 682
				"winch", -- 682
				gate.winchX, -- 682
				84, -- 682
				0, -- 682
				p.gateNeedConfirm and "重新守门" or "到绞盘就位", -- 682
				p.gateNeedConfirm and ready and p.gateRestartArmed -- 683
			) -- 683
		elseif p.phase == "gate-send" then -- 683
			add( -- 685
				"send", -- 685
				gate.doorX, -- 685
				98, -- 685
				0, -- 685
				"送小满出城", -- 685
				math.abs(a.x - gate.doorX) <= 60 and inReachDepth(a.depth) -- 685
			) -- 685
		elseif p.phase == "gate-wait" then -- 685
			add( -- 687
				"reunion", -- 687
				gate.doorX + 30, -- 687
				96, -- 687
				0, -- 687
				"牵起小满", -- 687
				true, -- 687
				p.handArmed and "按住 E" or "松开再按住 E", -- 688
				false, -- 688
				p.handTicks / math.max(1, p.handNeedTicks) -- 688
			) -- 688
		end -- 688
	end -- 688
	if key == "village" and not p.hasBottle and p.bottleFly == nil and p.bottleLandT <= 0 and room.bottle ~= nil then -- 688
		local b = room.bottle -- 692
		local dx = a.x - b.x -- 693
		local dy = a.y + a.h * 0.5 - b.y -- 694
		add( -- 695
			"bottle", -- 695
			b.x, -- 695
			b.y + 23, -- 695
			0, -- 695
			"拾起瓶子", -- 695
			not p.scavChase and dx * dx + dy * dy < 56 * 56 -- 695
		) -- 695
	end -- 695
	if key == "village" and p.passed then -- 695
		add( -- 698
			"culvert", -- 698
			p.ox + 600, -- 698
			36, -- 698
			0, -- 698
			"蹲下钻过暗渠", -- 698
			a.x >= p.ox + 535 and a.x <= p.ox + 640 and a.y < 20 and not a.crouch, -- 698
			"按住 Ctrl" -- 698
		) -- 698
	end -- 698
	local ____opt_20 = room.story -- 698
	local tower = ____opt_20 and ____opt_20.tower -- 700
	if tower ~= nil and p.phase == "tower-wait" then -- 700
		add( -- 702
			"tower-door", -- 702
			tower.doorX, -- 702
			119, -- 702
			0, -- 702
			"轻敲两下", -- 702
			math.abs(a.x - tower.doorX) <= 50 -- 702
		) -- 702
	elseif key == "tower" and (p.phase == "tower-enter" or p.phase == "tower-desk") then -- 702
		local x = p.ox + 605 -- 704
		add( -- 705
			"tower-desk", -- 705
			x, -- 705
			67, -- 705
			0, -- 705
			"交出针套和纸条", -- 705
			p.phase == "tower-desk" and math.abs(a.x - x) <= 80 and a.y < 20, -- 705
			"按住 E", -- 706
			false, -- 706
			p.deskHold / 36 -- 706
		) -- 706
	end -- 706
	return points -- 708
end -- 610
function ____exports.nearestReadyInteraction(p, points) -- 711
	local best -- 712
	for ____, point in ipairs(points) do -- 713
		if point.ready and (best == nil or point.id == "calm" and best.id ~= "calm" or best.id ~= "calm" and math.abs(point.x - p.player.x) < math.abs(best.x - p.player.x)) then -- 713
			best = point -- 716
		end -- 716
	end -- 716
	return best -- 719
end -- 711
--- 每次只展示最相关的就近操作。走到可触发的位置才显示按键。
function ____exports.deriveWorldPrompt(p) -- 723
	local room = p.room -- 724
	local player = p.player -- 725
	if p.paused or not player.alive then -- 725
		return nil -- 727
	end -- 727
	local interaction = ____exports.nearestReadyInteraction( -- 729
		p, -- 729
		____exports.worldInteractionPoints(p) -- 729
	) -- 729
	if interaction ~= nil then -- 729
		return __TS__ObjectAssign({}, interaction, {y = interaction.y + (interaction.depth or 0) * DEPTH_Y_SCALE}) -- 731
	end -- 731
	if room.key == "prologue" and p.phase == "prologue-wait" or p.escort.state == "frozen" then -- 731
		return nil -- 734
	end -- 734
	local ____opt_22 = room.story -- 734
	local gate = ____opt_22 and ____opt_22.gate -- 736
	if gate ~= nil then -- 736
		if p.phase == "gate-walk" then -- 736
			return { -- 739
				x = player.x, -- 739
				y = player.y + player.h + 22, -- 739
				keyTag = "→", -- 739
				label = "走向城外", -- 739
				urgent = false -- 739
			} -- 739
		end -- 739
	end -- 739
	if p.reloadOpen then -- 739
		local need = math.max( -- 745
			1, -- 745
			p:reloadNeedTicks() -- 745
		) -- 745
		local ratio = math.max( -- 746
			0, -- 746
			math.min(1, p.reloadAnswerTicks / need) -- 746
		) -- 746
		return { -- 747
			x = player.x, -- 748
			y = player.y + player.depth * DEPTH_Y_SCALE + player.h + 34, -- 748
			keyTag = "连线", -- 749
			label = "画到枪机复位", -- 749
			urgent = p.reloadAnswerTicks > need * 0.7, -- 749
			progress = ratio -- 749
		} -- 749
	end -- 749
	if p.reloadPendingEffect ~= "" then -- 749
		return { -- 753
			x = player.x, -- 754
			y = player.y + player.depth * DEPTH_Y_SCALE + player.h + 34, -- 754
			keyTag = "左键", -- 755
			label = "枪机已上势 · 打下一枪", -- 755
			urgent = false -- 755
		} -- 755
	end -- 755
	if room.key == "gatepath" and not p.carryOn then -- 755
		return { -- 759
			x = player.x, -- 759
			y = player.y + player.h + 24, -- 759
			keyTag = "→", -- 759
			label = "走到高石阶", -- 759
			urgent = false -- 759
		} -- 759
	end -- 759
	if (room.key == "escort2" or room.key == "escort3" or room.key == "escort4" or room.key == "escort5") and p.carryOn then -- 759
		return { -- 762
			x = player.x, -- 762
			y = player.y + player.h + 24, -- 762
			keyTag = "→", -- 762
			label = "带她走到出口", -- 762
			urgent = false -- 762
		} -- 762
	end -- 762
	if room.key == "village" and p.scavChase then -- 762
		local ____player_crouch_24 -- 766
		if player.crouch then -- 766
			____player_crouch_24 = nil -- 766
		else -- 766
			____player_crouch_24 = { -- 766
				x = player.x, -- 767
				y = player.y + player.h + 22, -- 767
				keyTag = "按住 Ctrl", -- 767
				label = "蹲下躲避", -- 767
				urgent = true -- 767
			} -- 767
		end -- 767
		return ____player_crouch_24 -- 766
	end -- 766
	if room.key == "village" and not p.passed then -- 766
		if p.hasBottle then -- 766
			return { -- 773
				x = player.x, -- 774
				y = player.y + player.h + 26, -- 774
				keyTag = p.aimHold >= 0.12 and "松开 F" or "按住 F", -- 775
				label = p.aimHold >= 0.12 and "投瓶" or "瞄准砖地", -- 776
				urgent = false -- 776
			} -- 776
		end -- 776
	end -- 776
	local arch = room.arch -- 781
	if (room.key == "village" or room.key == "outside" and p.cartDocked) and arch.h > 0 and not player.crouch and player.y <= arch.y + 28 and player.x >= arch.x0 - 56 and player.x < arch.x1 then -- 781
		return { -- 785
			x = (arch.x0 + arch.x1) * 0.5, -- 786
			y = arch.y + arch.h + 44, -- 786
			keyTag = "按住 Ctrl", -- 787
			label = room.key == "outside" and "蹲着穿过拱洞" or "蹲着钻过桌下", -- 787
			urgent = false -- 787
		} -- 787
	end -- 787
	local ____opt_25 = room.story -- 787
	local museum = ____opt_25 and ____opt_25.museum -- 791
	if room.key == "museum" and museum ~= nil then -- 791
		if p.phase == "museum-cabinet" and player.x <= p.ox + museum.cabinetX + 60 then -- 791
			return { -- 794
				x = museum.cabinetX, -- 794
				y = 64 + 44, -- 794
				keyTag = "E", -- 794
				label = "玻璃柜前 · 收枪入袖", -- 794
				urgent = true -- 794
			} -- 794
		end -- 794
		if p.phase == "museum-hall" then -- 794
			return player.x >= p.ox + museum.hallX and ({ -- 797
				x = museum.hallX, -- 798
				y = 120, -- 798
				keyTag = "E", -- 798
				label = "循着脚步去西窗", -- 798
				urgent = false -- 798
			}) or nil -- 798
		end -- 798
		if p.phase == "museum-lamp" and player.x >= p.ox + museum.lampX - 72 then -- 798
			return { -- 802
				x = museum.lampX, -- 802
				y = 120, -- 802
				keyTag = "E", -- 802
				label = "末厅 · 把灯转向西窗", -- 802
				urgent = true -- 802
			} -- 802
		end -- 802
		if p.phase == "museum-return" and player.x <= p.ox + museum.cabinetX + 60 then -- 802
			return { -- 805
				x = museum.cabinetX, -- 805
				y = 64 + 44, -- 805
				keyTag = "E", -- 805
				label = "回柜边 · 轻敲两下", -- 805
				urgent = true -- 805
			} -- 805
		end -- 805
		if p.phase == "museum-done" then -- 805
			return { -- 808
				x = museum.cabinetX, -- 808
				y = 64 + 44, -- 808
				keyTag = "E", -- 808
				label = "回柜边 · 灯还亮着", -- 808
				urgent = false -- 808
			} -- 808
		end -- 808
		return nil -- 810
	end -- 810
	if p.phase == "tower-enter" then -- 810
		return { -- 814
			x = 605, -- 814
			y = 64, -- 814
			keyTag = "→", -- 814
			label = "跨过门槛 · 走到值夜桌前", -- 814
			urgent = false -- 814
		} -- 814
	end -- 814
	if p.phase == "tower-given" then -- 814
		return { -- 817
			x = 605, -- 817
			y = 64, -- 817
			keyTag = "", -- 817
			label = "看登记簿 · 西窗的灯", -- 817
			urgent = false -- 817
		} -- 817
	end -- 817
	if room.key ~= "prologue" and not p.childMode and p.coverNear and not p.coverHug and not p.gripping and p.escort.state ~= "calming" and (gate == nil or p.phase == "gate-hold") then -- 817
		return { -- 822
			x = player.x, -- 823
			y = player.y + player.depth * DEPTH_Y_SCALE + player.h + 25, -- 823
			keyTag = "按住 Shift", -- 824
			label = "贴靠掩体", -- 824
			urgent = gate ~= nil -- 824
		} -- 824
	end -- 824
	return nil -- 827
end -- 723
return ____exports -- 723