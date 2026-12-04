-- [ts]: narrative.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySome = ____lualib.__TS__ArraySome -- 1
local __TS__StringSplit = ____lualib.__TS__StringSplit -- 1
local __TS__StringTrim = ____lualib.__TS__StringTrim -- 1
local __TS__StringSlice = ____lualib.__TS__StringSlice -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 9
local Color = ____Dora.Color -- 9
local Rect = ____Dora.Rect -- 9
local Vec2 = ____Dora.Vec2 -- 9
local ____depth = require("Script.watch.depth") -- 10
local inReachDepth = ____depth.inReachDepth -- 10
local ____play = require("Script.watch.play") -- 11
local CART_REACH = ____play.CART_REACH -- 11
local GATE_COUNT_END = ____play.GATE_COUNT_END -- 11
local GATE_ROUTE_PERCENT = ____play.GATE_ROUTE_PERCENT -- 11
local gateCountAtTick = ____play.gateCountAtTick -- 11
local ____platform = require("Script.watch.platform") -- 13
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS -- 13
local ____dialogues = require("Script.watch.dialogues") -- 14
local MUTE_SFX_CAPTIONS = ____dialogues.MUTE_SFX_CAPTIONS -- 15
local NEEDLE_NOTE_LINES = ____dialogues.NEEDLE_NOTE_LINES -- 16
local dialogueById = ____dialogues.dialogueById -- 18
local dialogueTierOf = ____dialogues.dialogueTierOf -- 19
local speakerIdOf = ____dialogues.speakerIdOf -- 20
local ____target = require("Script.watch.target") -- 26
local getActiveTarget = ____target.getActiveTarget -- 26
local ____theme = require("Script.watch.fe.theme") -- 28
local PALETTE = ____theme.PALETTE -- 29
local drawBlossomDot = ____theme.drawBlossomDot -- 30
local drawHairline = ____theme.drawHairline -- 31
local drawLoneSeal = ____theme.drawLoneSeal -- 32
local drawMistCurve = ____theme.drawMistCurve -- 33
local drawSilkVeil = ____theme.drawSilkVeil -- 35
local fillRadialGlow = ____theme.fillRadialGlow -- 36
local themeOf = ____theme.themeOf -- 37
local toChineseUpper = ____theme.toChineseUpper -- 38
local toColor = ____theme.toColor -- 39
local visualTextWidth = ____theme.visualTextWidth -- 40
____exports.NarrativeRenderer = __TS__Class() -- 43
local NarrativeRenderer = ____exports.NarrativeRenderer -- 43
NarrativeRenderer.name = "NarrativeRenderer" -- 43
function NarrativeRenderer.prototype.____constructor(self) -- 43
	self.letterbox = 0 -- 45
	self.bannerT = 0 -- 47
	self.bannerMax = 2.8 -- 48
	self.wipeT = 0 -- 50
	self.lastRoomKey = "" -- 51
	self.time = 0 -- 52
	self.activeLineT = 0 -- 56
	self.activeLineElapsed = 0 -- 57
	self.activeLineSeq = 0 -- 58
	self.lastCuedSeq = 0 -- 59
	self.queuedLines = {} -- 60
	self.triggeredBeats = {} -- 61
	self.lastS2BoardOpen = false -- 62
	self.lastC1LatchRaised = false -- 63
	self.lastCartDocked = false -- 64
	self.lastEscortCalming = false -- 65
	self.lastFlashSeen = "" -- 66
	self.gateHoldCleared = false -- 67
	self.lastGatepathCarry = false -- 68
	self.muteCaption = "" -- 70
	self.muteCaptionT = 0 -- 71
end -- 43
function NarrativeRenderer.prototype.onEnterRoom(self, roomKey) -- 73
	self.lastRoomKey = roomKey -- 74
	self.bannerT = self.bannerMax -- 75
	self.wipeT = 1 -- 76
	self.activeLine = nil -- 77
	self.activeLineT = 0 -- 78
	self.activeLineElapsed = 0 -- 79
	self.queuedLines = {} -- 80
	self.triggeredBeats = {} -- 81
	self.lastS2BoardOpen = false -- 82
	self.lastC1LatchRaised = false -- 83
	self.lastCartDocked = false -- 84
	self.lastEscortCalming = false -- 85
	self.lastFlashSeen = "" -- 86
	self.gateHoldCleared = false -- 87
	self.lastGatepathCarry = false -- 88
	self.muteCaption = "" -- 89
	self.muteCaptionT = 0 -- 90
end -- 73
function NarrativeRenderer.prototype.setActiveLine(self, line) -- 93
	self.activeLine = line -- 94
	self.activeLineT = line ~= nil and line.duration or 0 -- 95
	self.activeLineElapsed = 0 -- 96
	if line ~= nil then -- 97
		self.activeLineSeq = self.activeLineSeq + 1 -- 98
	end -- 98
end -- 93
function NarrativeRenderer.prototype.getActiveDialogue(self) -- 103
	return { -- 104
		id = self.activeLine ~= nil and self.activeLine.id or "", -- 105
		who = self.activeLine ~= nil and self.activeLine.who or "", -- 106
		text = self.activeLine ~= nil and self.activeLine.text or "", -- 107
		muteCaption = self.muteCaptionT > 0 and self.muteCaption or "", -- 108
		tier = self.activeLine ~= nil and dialogueTierOf(self.activeLine) or "", -- 109
		speaker = self.activeLine ~= nil and speakerIdOf(self.activeLine) or "" -- 110
	} -- 110
end -- 103
function NarrativeRenderer.prototype.triggerOnce(self, beatKey, lineIds, replaceCurrent) -- 114
	if replaceCurrent == nil then -- 114
		replaceCurrent = false -- 114
	end -- 114
	if self.triggeredBeats[beatKey] then -- 115
		return -- 116
	end -- 116
	self.triggeredBeats[beatKey] = true -- 118
	if replaceCurrent then -- 119
		self:setActiveLine(nil) -- 120
		self.queuedLines = {} -- 121
	end -- 121
	local i = 0 -- 123
	do -- 123
		i = 0 -- 124
		while i < #lineIds do -- 124
			local d = dialogueById(lineIds[i + 1]) -- 125
			if d ~= nil then -- 126
				if self.activeLine == nil then -- 127
					self:setActiveLine(d) -- 128
				else -- 128
					local ____self_queuedLines_0 = self.queuedLines -- 130
					____self_queuedLines_0[#____self_queuedLines_0 + 1] = d -- 130
				end -- 130
			end -- 130
			i = i + 1 -- 124
		end -- 124
	end -- 124
end -- 114
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration) -- 136
	if duration == nil then -- 136
		duration = 1.9 -- 136
	end -- 136
	local txt = MUTE_SFX_CAPTIONS[key] -- 137
	if txt ~= nil and txt ~= "" then -- 138
		self.muteCaption = txt -- 139
		self.muteCaptionT = duration -- 140
	end -- 140
end -- 136
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed) -- 144
	if interactPressed == nil then -- 144
		interactPressed = false -- 144
	end -- 144
	local key = p.room.key -- 145
	local ox = p.ox -- 146
	local px = p.player.x -- 147
	if events ~= nil then -- 150
		if events.knockPulse then -- 151
			self:showMuteCaption("knockTwo", 1.8) -- 152
		end -- 152
		if events.cartJustDocked then -- 154
			self:showMuteCaption("cartDock", 2) -- 155
		end -- 155
		if events.bottleLanded then -- 157
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 158
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 159
		end -- 159
		local ei = 0 -- 161
		do -- 161
			ei = 0 -- 162
			while ei < #events.rawEvents do -- 162
				local ev = events.rawEvents[ei + 1] -- 163
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 164
					self:showMuteCaption("knockReply", 2) -- 165
				end -- 165
				ei = ei + 1 -- 162
			end -- 162
		end -- 162
	end -- 162
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 169
		self.lastFlashSeen = p.flash -- 170
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 171
			self:showMuteCaption("twigSnap", 1.8) -- 172
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 173
			self:showMuteCaption("basinRing", 1.8) -- 174
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 175
			self:showMuteCaption("brickClink", 1.8) -- 176
		end -- 176
	end -- 176
	local calmingNow = p.escort.state == "calming" -- 181
	if calmingNow and not self.lastEscortCalming then -- 182
		self:showMuteCaption("knockTwo", 2) -- 183
		self.triggeredBeats.calming_d04 = false -- 184
		self:triggerOnce("calming_d04", {"D04"}, true) -- 185
	end -- 185
	self.lastEscortCalming = calmingNow -- 187
	if key == "prologue" then -- 190
		if p.phase == "prologue-wake" then -- 191
			if p.introTick < 120 then -- 192
				self:triggerOnce("p0_wake_father", {"D30"}, true) -- 193
			else -- 193
				self:triggerOnce("p0_wake_mother", {"D31"}, true) -- 195
			end -- 195
		elseif p.phase == "prologue-shadow" then -- 197
			if p.introTick < 90 then -- 198
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 199
			else -- 199
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 201
			end -- 201
		elseif p.phase == "prologue-escape" then -- 203
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 204
			self:triggerOnce("p0_escape_cry", {"D34"}) -- 205
		elseif p.phase == "prologue-hide" then -- 206
			self.queuedLines = {} -- 208
			if self.activeLine ~= nil and self.activeLine.id ~= "D34" then -- 209
				self:setActiveLine(nil) -- 210
			elseif self.activeLine ~= nil and self.activeLineT > 0.65 then -- 211
				self.activeLineT = 0.65 -- 212
			end -- 212
		elseif p.phase == "prologue-wait" then -- 214
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 215
		elseif p.phase == "prologue-give" then -- 216
			self:triggerOnce("p2_give", {"D01", "D02", "D03"}, true) -- 218
		elseif p.phase == "prologue-follow" then -- 219
			if interactPressed and px >= ox + 420 and px <= ox + 560 and math.abs(p.player.y) < 20 then -- 221
				self:triggerOnce("p3_well", {"D21", "D22"}, true) -- 222
			end -- 222
			if interactPressed and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 225
				self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}, true) -- 226
			end -- 226
		end -- 226
		return -- 229
	end -- 229
	if key == "s1-crossroad" then -- 232
		if px < ox + 260 then -- 233
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 234
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 235
			self:setActiveLine(nil) -- 237
			self.queuedLines = {} -- 238
		end -- 238
		if px >= ox + 920 then -- 240
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 241
		end -- 241
		return -- 243
	end -- 243
	if key == "s2-drygoods" then -- 246
		local boardOpen = false -- 247
		local bi = 0 -- 248
		do -- 248
			bi = 0 -- 249
			while bi < #p.boxes do -- 249
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 250
					boardOpen = true -- 251
					break -- 252
				end -- 252
				bi = bi + 1 -- 249
			end -- 249
		end -- 249
		if not boardOpen and px >= ox + 290 and px <= ox + 520 then -- 255
			self:triggerOnce("s2_hint_board", {"D05"}) -- 256
		end -- 256
		if boardOpen and not self.lastS2BoardOpen then -- 258
			self:showMuteCaption("boardDrop", 2) -- 259
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 260
		end -- 260
		if boardOpen and interactPressed and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 263
			self:triggerOnce("opt_shadowdisc", {"OPT_SHADOWDISC"}, true) -- 264
		end -- 264
		if interactPressed and px >= ox + 1280 and px <= ox + 1440 and math.abs(p.player.y) < 20 then -- 267
			self:triggerOnce("opt_needlebox", {"OPT_NEEDLEBOX"}, true) -- 268
		end -- 268
		self.lastS2BoardOpen = boardOpen -- 270
		return -- 271
	end -- 271
	if key == "s3-archway" then -- 274
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 275
			self:triggerOnce("s3_rejoin", {"D06"}) -- 276
		end -- 276
		return -- 278
	end -- 278
	if key == "c1-yard" then -- 281
		if px >= ox + 220 and px <= ox + 640 then -- 282
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 283
		end -- 283
		local latchRaised = p.run.c1Latch == true -- 285
		if latchRaised and not self.lastC1LatchRaised then -- 286
			self:showMuteCaption("latchOpen", 2) -- 287
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 288
		end -- 288
		self.lastC1LatchRaised = latchRaised -- 290
		return -- 291
	end -- 291
	if key == "c2-granary" then -- 294
		if not p.cartDocked and px >= ox + 260 then -- 295
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 296
		end -- 296
		if p.cartDocked and not self.lastCartDocked then -- 298
			self:showMuteCaption("latchOpen", 2) -- 299
			self:triggerOnce("c2_docked", {"D08"}, true) -- 300
		end -- 300
		self.lastCartDocked = p.cartDocked -- 302
		return -- 303
	end -- 303
	if key == "gate" then -- 306
		if p.phase == "gate-idle" then -- 307
			self.gateHoldCleared = false -- 308
			self:triggerOnce("g1_winch", {"D59", "D60"}) -- 310
		elseif p.phase == "gate-hold" then -- 311
			if not self.gateHoldCleared then -- 313
				self.gateHoldCleared = true -- 314
				self:setActiveLine(nil) -- 315
				self.queuedLines = {} -- 316
			end -- 316
			if p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp then -- 318
				self:triggerOnce("g2_wound", {"GATE_WOUND"}, true) -- 319
			end -- 319
		elseif p.phase == "gate-send" then -- 321
			self:triggerOnce("g3_farewell", {"D10", "D45"}, true) -- 323
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 324
			if self.activeLine ~= nil then -- 326
				self:setActiveLine(nil) -- 327
				self.queuedLines = {} -- 328
			end -- 328
		elseif p.phase == "gate-wait" then -- 330
			self:triggerOnce("g4_reunion_call", {"D48", "D49"}, true) -- 331
		elseif p.phase == "gate-hand" then -- 332
			if self.activeLine ~= nil then -- 333
				self:setActiveLine(nil) -- 334
				self.queuedLines = {} -- 335
			end -- 335
		end -- 335
		return -- 338
	end -- 338
	if key == "gatepath" then -- 341
		self:triggerOnce("g06_north", {"G06A", "G06B"}) -- 342
		local carryingNow = p.phase == "gatepath-carry" or p.carryOn -- 343
		if carryingNow and not self.lastGatepathCarry then -- 344
			self:triggerOnce("g06_carry", {"G06C", "D51", "D52"}, true) -- 345
		end -- 345
		self.lastGatepathCarry = carryingNow -- 347
		return -- 348
	end -- 348
	if key == "escort1" then -- 352
		if px >= ox + 170 and px <= ox + 460 then -- 353
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 354
		end -- 354
		return -- 356
	end -- 356
	if key == "escort2" then -- 359
		if px >= ox + 220 and px <= ox + 520 then -- 360
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 361
		end -- 361
		return -- 363
	end -- 363
	if key == "escort3" then -- 366
		if px >= ox + 440 and px <= ox + 710 then -- 367
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 368
		end -- 368
		if events ~= nil and events.benchCrafted then -- 370
			local lineId = p.run.story.craftedWeapon == "lantern_gun" and "E3C_LANTERN" or "E3C" -- 371
			self:triggerOnce("e3_bench_crafted", {lineId}, true) -- 372
		end -- 372
		return -- 374
	end -- 374
	if key == "escort4" then -- 377
		if px >= ox + 190 and px <= ox + 460 then -- 378
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 379
		end -- 379
		return -- 381
	end -- 381
	if key == "escort5" then -- 384
		if px >= ox + 180 and px <= ox + 420 then -- 385
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 386
		end -- 386
		return -- 388
	end -- 388
	if key == "outside" then -- 391
		if px >= ox + 760 and px <= ox + 1020 then -- 393
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 394
		end -- 394
		if interactPressed and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 396
			self:triggerOnce("opt_shell", {"OPT_SHELL"}, true) -- 397
		end -- 397
		return -- 399
	end -- 399
	if key == "village" then -- 402
		if not p.passed and px >= ox + 170 and px <= ox + 420 then -- 404
			self:triggerOnce("v1_scav_motives", {"V1_SCAV"}) -- 405
		end -- 405
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 408
			self:triggerOnce("v3_grate_ask", {"D27"}) -- 409
			if interactPressed and self.triggeredBeats.v3_grate_ask then -- 410
				self:triggerOnce("v3_grate_reply", {"D28", "D29"}, true) -- 411
			end -- 411
		end -- 411
		return -- 414
	end -- 414
	if key == "forest" then -- 417
		local waterBeat = events ~= nil and __TS__ArraySome( -- 419
			events.storyBeats, -- 419
			function(____, b) return b.beat == "water_lantern" end -- 419
		) -- 419
		if waterBeat or px >= ox + 1190 then -- 420
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 421
		end -- 421
		if interactPressed and px >= ox + 300 and px <= ox + 400 and p.player.crouch then -- 423
			self:triggerOnce("opt_hollow", {"OPT_HOLLOW"}, true) -- 424
		end -- 424
		return -- 426
	end -- 426
	if key == "tower" then -- 429
		if p.phase == "tower-wait" and interactPressed and px >= ox + 300 and px <= ox + 385 then -- 431
			self:triggerOnce("opt_lantern", {"OPT_LANTERN"}, true) -- 432
		elseif p.phase == "tower-enter" then -- 433
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 435
		elseif p.phase == "tower-desk" then -- 436
			if p.storyRoute == "soldier" then -- 437
				self:triggerOnce("t3_soldier_talk", { -- 438
					"D53", -- 438
					"D54", -- 438
					"D16", -- 438
					"D17", -- 438
					"D63", -- 438
					"D64" -- 438
				}) -- 438
			else -- 438
				self:triggerOnce("t3_child_talk", { -- 440
					"D16", -- 440
					"D17", -- 440
					"D63", -- 440
					"D64", -- 440
					"D18", -- 440
					"D19" -- 440
				}) -- 440
			end -- 440
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 442
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 444
		end -- 444
	end -- 444
end -- 144
function NarrativeRenderer.prototype.speakerWorldX(self, p, line) -- 449
	local sp = speakerIdOf(line) -- 450
	if sp == "zhoushu" then -- 451
		if not p.childMode then -- 452
			return p.player.x -- 452
		end -- 452
		return p.partner.alive and p.partner.x or nil -- 453
	end -- 453
	if sp == "xiaoman" then -- 455
		if p.childMode then -- 456
			return p.player.x -- 456
		end -- 456
		if p.carryOn then -- 457
			return p.player.x -- 457
		end -- 457
		return p.partner.alive and p.partner.x or p.player.x -- 458
	end -- 458
	if sp == "raider" then -- 460
		local bestX -- 461
		local bestDist = 1000000000 -- 462
		local i = 0 -- 463
		do -- 463
			i = 0 -- 464
			while i < #p.enemies do -- 464
				local e = p.enemies[i + 1] -- 465
				if e.alive then -- 466
					local d = math.abs(e.x - p.player.x) -- 467
					if d < bestDist then -- 468
						bestDist = d -- 469
						bestX = e.x -- 470
					end -- 470
				end -- 470
				i = i + 1 -- 464
			end -- 464
		end -- 464
		return bestX -- 474
	end -- 474
	if sp == "scavenger" then -- 476
		return p.scavX > 0 and p.scavX or p.ox + 520 -- 477
	end -- 477
	if sp == "guard" then -- 479
		return p.ox + 600 -- 480
	end -- 480
	return nil -- 482
end -- 449
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed, audio) -- 485
	if interactPressed == nil then -- 485
		interactPressed = false -- 485
	end -- 485
	self.time = self.time + dt -- 486
	if self.lastRoomKey ~= p.room.key then -- 487
		self:onEnterRoom(p.room.key) -- 488
	end -- 488
	if self.muteCaptionT > 0 then -- 490
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 491
	end -- 491
	if self.activeLine ~= nil then -- 493
		self.activeLineElapsed = self.activeLineElapsed + dt -- 494
		self.activeLineT = self.activeLineT - dt -- 495
		if self.activeLineT <= 0 then -- 496
			local next = table.remove(self.queuedLines, 1) -- 497
			self:setActiveLine(next) -- 498
		end -- 498
	end -- 498
	self:stepScriptedBeats(p, events, interactPressed) -- 501
	if audio ~= nil and self.activeLine ~= nil and self.activeLineSeq ~= self.lastCuedSeq then -- 504
		self.lastCuedSeq = self.activeLineSeq -- 505
		if self.activeLine.voiced ~= true then -- 506
			audio:playDialogueCue( -- 507
				speakerIdOf(self.activeLine), -- 508
				self:speakerWorldX(p, self.activeLine), -- 509
				self.activeLine.urgent == true -- 510
			) -- 510
		end -- 510
	end -- 510
	local wantCinema = p.room.key == "prologue" and p.phase == "prologue-give" or p.room.key == "gate" and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or (p.room.key == "tower" or p.room.key == "museum") and p.phase ~= "tower-wait" -- 515
	local target = wantCinema and 1 or 0 -- 520
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 521
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 524
		self.bannerT = 0 -- 525
	end -- 525
	if self.bannerT > 0 then -- 527
		self.bannerT = math.max(0, self.bannerT - dt) -- 528
	end -- 528
	if self.wipeT > 0 then -- 530
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 531
	end -- 531
end -- 485
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe, cam, uiScale, worldPromptActive) -- 535
	if assistHintsEnabled == nil then -- 544
		assistHintsEnabled = true -- 544
	end -- 544
	if inputMode == nil then -- 545
		inputMode = "kbm" -- 545
	end -- 545
	if gamepadLayout == nil then -- 546
		gamepadLayout = "xbox" -- 546
	end -- 546
	if safe == nil then -- 547
		safe = ZERO_SAFE_INSETS -- 547
	end -- 547
	if uiScale == nil then -- 549
		uiScale = 1 -- 549
	end -- 549
	if worldPromptActive == nil then -- 550
		worldPromptActive = false -- 550
	end -- 550
	if self.letterbox > 0.01 then -- 553
		local barH = math.floor(70 * self.letterbox + 0.5) -- 554
		uiDraw:drawRect( -- 555
			Rect(0, h - barH, w, barH), -- 555
			Color(8, 10, 16, 242) -- 555
		) -- 555
		uiDraw:drawRect( -- 556
			Rect(0, 0, w, barH), -- 556
			Color(8, 10, 16, 242) -- 556
		) -- 556
		uiInkDraw:drawSegment( -- 557
			Vec2(0, h - barH), -- 557
			Vec2(w, h - barH), -- 557
			0.7, -- 557
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 557
		) -- 557
		uiInkDraw:drawSegment( -- 558
			Vec2(0, barH), -- 558
			Vec2(w, barH), -- 558
			0.7, -- 558
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 558
		) -- 558
	end -- 558
	if p.room.key == "gate" and p.phase == "gate-count" then -- 562
		self:drawGateCountOverlay( -- 563
			uiDraw, -- 563
			uiInkDraw, -- 563
			art, -- 563
			texts, -- 563
			p, -- 563
			w, -- 563
			h -- 563
		) -- 563
	end -- 563
	local showRegistry = p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 567
	if showRegistry then -- 568
		self:drawTowerRegistryCard( -- 569
			uiDraw, -- 569
			uiInkDraw, -- 569
			uiGlow, -- 569
			art, -- 569
			texts, -- 569
			p, -- 569
			w, -- 569
			h, -- 569
			assistHintsEnabled, -- 569
			inputMode, -- 569
			gamepadLayout -- 569
		) -- 569
	end -- 569
	if not p.paused and not showRegistry then -- 573
		self:drawGuidanceStrip( -- 574
			uiDraw, -- 574
			uiInkDraw, -- 574
			art, -- 574
			texts, -- 574
			p, -- 574
			w, -- 574
			h, -- 574
			assistHintsEnabled, -- 574
			inputMode, -- 574
			gamepadLayout, -- 574
			safe -- 574
		) -- 574
		self:drawDialogueStrip( -- 575
			uiDraw, -- 575
			uiInkDraw, -- 575
			uiGlow, -- 575
			art, -- 575
			texts, -- 575
			p, -- 575
			w, -- 575
			h, -- 575
			inputMode, -- 575
			safe, -- 575
			cam, -- 575
			uiScale, -- 575
			worldPromptActive -- 575
		) -- 575
	end -- 575
	if self.bannerT > 0 and not p.paused then -- 579
		self:drawAreaBanner( -- 580
			uiDraw, -- 580
			uiInkDraw, -- 580
			art, -- 580
			texts, -- 580
			p.room.key, -- 580
			w, -- 580
			h -- 580
		) -- 580
	end -- 580
	if self.wipeT > 0.01 then -- 584
		local k = math.min(1, self.wipeT * 1.15) -- 585
		local a = math.floor(255 * k * k + 0.5) -- 586
		uiDraw:drawRect( -- 587
			Rect(0, 0, w, h), -- 587
			Color(9, 11, 17, a) -- 587
		) -- 587
		art:tryPlace( -- 588
			"ink_petal_mist", -- 588
			"wipe_mist", -- 588
			w * 0.5, -- 588
			h * 0.5, -- 588
			w * 0.65, -- 588
			h * 0.65, -- 588
			{ -- 588
				color = toColor(PALETTE.inkMist), -- 589
				opacity = 0.2 * self.wipeT, -- 589
				layer = 5 -- 589
			} -- 589
		) -- 589
	end -- 589
end -- 535
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe) -- 599
	if safe == nil then -- 607
		safe = ZERO_SAFE_INSETS -- 607
	end -- 607
	if p.paused then -- 609
		return -- 610
	end -- 610
	local key = p.room.key -- 612
	local allowDialogue = key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" and self.activeLine ~= nil and self.activeLine.id == "D34" or p.phase == "prologue-give") or key == "gate" and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 613
	local cx = w * 0.5 -- 623
	local cy = (key == "gate" and p.phase == "gate-wait" and 68 or 42) + safe.bottom * 0.5 -- 624
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 626
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 627
		local capY = cy + 44 -- 628
		drawSilkVeil( -- 629
			uiDraw, -- 629
			art, -- 629
			"cut_mute_veil", -- 629
			cx, -- 629
			capY, -- 629
			172, -- 629
			26, -- 629
			PALETTE.inkWarm, -- 629
			0.76 * capAlpha, -- 629
			0 -- 629
		) -- 629
		texts:put( -- 630
			"xs", -- 630
			self.muteCaption, -- 630
			cx, -- 630
			capY, -- 630
			toColor(PALETTE.amberCore), -- 630
			0.5, -- 630
			0.5, -- 630
			"Center", -- 630
			1.4, -- 630
			0.94 * capAlpha, -- 630
			0.08 -- 630
		) -- 630
	end -- 630
	if not allowDialogue or self.activeLine == nil then -- 633
		return -- 634
	end -- 634
	local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 636
	local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 639
	local urgent = self.activeLine.urgent == true -- 641
	local hasCue = cue ~= "" -- 642
	local textW = visualTextWidth(spoken, 18) -- 643
	local contentW = textW + (hasCue and 48 or 0) -- 644
	local stripW = math.min( -- 645
		w - 72 - safe.left - safe.right, -- 645
		math.max(500, contentW + 180) -- 645
	) -- 645
	local stripH = 50 -- 646
	drawSilkVeil( -- 648
		uiDraw, -- 648
		art, -- 648
		"cut_sub_veil", -- 648
		cx, -- 648
		cy, -- 648
		stripW, -- 648
		stripH, -- 648
		urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 648
		0.86, -- 648
		2 -- 648
	) -- 648
	drawHairline( -- 649
		uiInkDraw, -- 649
		art, -- 649
		"cut_sub_top", -- 649
		cx, -- 649
		cy + 21, -- 649
		stripW * 0.72, -- 649
		urgent and PALETTE.rouge or PALETTE.silkDim, -- 649
		urgent and 0.72 or 0.52, -- 649
		true, -- 649
		3 -- 649
	) -- 649
	if hasCue then -- 650
		local startX = cx - contentW * 0.5 -- 651
		local cueCol = urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 652
		drawBlossomDot( -- 653
			uiInkDraw, -- 653
			art, -- 653
			"cut_cue_dot", -- 653
			startX + 6, -- 653
			cy - 1, -- 653
			10, -- 653
			cueCol, -- 653
			0.94, -- 653
			4 -- 653
		) -- 653
		texts:put( -- 654
			"xs", -- 654
			cue, -- 654
			startX + 24, -- 654
			cy - 1, -- 654
			toColor(urgent and PALETTE.crimsonCore or cueCol), -- 654
			0.5, -- 654
			0.5, -- 654
			"Center", -- 654
			0, -- 654
			0.96, -- 654
			0.08 -- 654
		) -- 654
		uiInkDraw:drawSegment( -- 655
			Vec2(startX + 38, cy - 8), -- 655
			Vec2(startX + 38, cy + 6), -- 655
			0.75, -- 655
			toColor(PALETTE.silkDim, 115) -- 655
		) -- 655
		texts:put( -- 656
			"sm", -- 656
			spoken, -- 656
			startX + 48, -- 656
			cy - 1, -- 656
			toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 656
			0, -- 656
			0.5, -- 656
			"Left", -- 656
			0.9, -- 656
			0.98, -- 656
			0.08 -- 656
		) -- 656
	else -- 656
		texts:put( -- 658
			"sm", -- 658
			spoken, -- 658
			cx, -- 658
			cy - 1, -- 658
			toColor(PALETTE.textBright), -- 658
			0.5, -- 658
			0.5, -- 658
			"Center", -- 658
			1, -- 658
			0.98, -- 658
			0.08 -- 658
		) -- 658
	end -- 658
end -- 599
function NarrativeRenderer.prototype.isCombatNoiseFlash(self, fl) -- 663
	return fl == "命中" or fl == "打空" or fl == "翻滚" or fl == "翻滚结束" or (string.find(fl, "敌兵出现", nil, true) or 0) - 1 == 0 or (string.find(fl, "盾面挡下", nil, true) or 0) - 1 == 0 -- 664
end -- 663
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 672
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 673
end -- 672
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 695
	if not self:isKeyHintSegment(fl) then -- 696
		return fl -- 697
	end -- 697
	local parts = __TS__StringSplit(fl, " · ") -- 699
	if #parts <= 1 then -- 700
		return "" -- 701
	end -- 701
	local kept = {} -- 703
	local i = 0 -- 704
	do -- 704
		i = 0 -- 705
		while i < #parts do -- 705
			local seg = __TS__StringTrim(parts[i + 1]) -- 706
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 707
				kept[#kept + 1] = seg -- 708
			end -- 708
			i = i + 1 -- 705
		end -- 705
	end -- 705
	return table.concat(kept, " · ") -- 711
end -- 695
function NarrativeRenderer.prototype.drawGuidanceStrip(self, uiDraw, uiInkDraw, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 719
	if self.letterbox > 0.45 then -- 732
		return -- 733
	end -- 733
	local raw = self:composeGuidanceLine(p, assistHintsEnabled) -- 735
	if raw.text == "" then -- 736
		return -- 737
	end -- 737
	local text = assistHintsEnabled and getActiveTarget():adaptHintSentence(raw.text, inputMode, gamepadLayout) or raw.text -- 739
	local cx = w * 0.5 -- 742
	local hasGateTopHud = p.room.key == "gate" and (p.phase == "gate-idle" or p.phase == "gate-hold" or p.phase == "gate-wait" or p.phase == "gate-hand") -- 743
	local hasChecklistTopHud = assistHintsEnabled and (p.room.key == "checkpoint" or p.room.key == "outside") -- 744
	local hasTalentTopHud = #p:getStoryTalentOffers() > 0 and not p.craftBench.active and not p.reloadOpen -- 745
	if hasTalentTopHud and not raw.urgent then -- 746
		return -- 747
	end -- 747
	local topOffset = hasGateTopHud and 102 or (hasChecklistTopHud and 84 or 42) -- 749
	local cy = h - topOffset - safe.top -- 750
	local hasCue = raw.cue ~= "" -- 751
	local textW = visualTextWidth(text, 15) -- 752
	local contentW = textW + (hasCue and 36 or 0) -- 753
	local stripW = math.min( -- 754
		w - 360 - safe.left - safe.right, -- 754
		math.max(240, contentW + 76) -- 754
	) -- 754
	local stripH = 30 -- 755
	local alpha = self.bannerT > 1.8 and not raw.urgent and 0.55 or 0.9 -- 756
	drawSilkVeil( -- 758
		uiDraw, -- 758
		art, -- 758
		"guide_top_veil", -- 758
		cx, -- 758
		cy, -- 758
		stripW, -- 758
		stripH, -- 758
		raw.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 758
		0.68 * alpha, -- 758
		-1 -- 758
	) -- 758
	drawHairline( -- 759
		uiInkDraw, -- 759
		art, -- 759
		"guide_top_line", -- 759
		cx, -- 759
		cy + 13, -- 759
		stripW * 0.56, -- 759
		raw.urgent and PALETTE.rouge or PALETTE.silkDim, -- 759
		(raw.urgent and 0.64 or 0.34) * alpha, -- 759
		false, -- 759
		2 -- 759
	) -- 759
	if hasCue then -- 761
		local startX = cx - contentW * 0.5 -- 762
		local cueCol = raw.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 763
		drawBlossomDot( -- 764
			uiInkDraw, -- 764
			art, -- 764
			"guide_cue_dot", -- 764
			startX + 4, -- 764
			cy, -- 764
			8, -- 764
			cueCol, -- 764
			0.88 * alpha, -- 764
			4 -- 764
		) -- 764
		texts:put( -- 765
			"xs", -- 765
			raw.cue, -- 765
			startX + 18, -- 765
			cy, -- 765
			toColor(raw.urgent and PALETTE.crimsonCore or cueCol), -- 765
			0.5, -- 765
			0.5, -- 765
			"Center", -- 765
			0, -- 765
			0.94 * alpha, -- 765
			0.08 -- 765
		) -- 765
		uiInkDraw:drawSegment( -- 766
			Vec2(startX + 29, cy - 6), -- 766
			Vec2(startX + 29, cy + 6), -- 766
			0.65, -- 766
			toColor(PALETTE.silkDim, 95 * alpha) -- 766
		) -- 766
		texts:put( -- 767
			"xs", -- 767
			text, -- 767
			startX + 36, -- 767
			cy, -- 767
			toColor(raw.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 767
			0, -- 767
			0.5, -- 767
			"Left", -- 767
			0.6, -- 767
			0.94 * alpha, -- 767
			0.08 -- 767
		) -- 767
	else -- 767
		texts:put( -- 769
			"xs", -- 769
			text, -- 769
			cx, -- 769
			cy, -- 769
			toColor(raw.urgent and PALETTE.crimsonCore or PALETTE.textMid), -- 769
			0.5, -- 769
			0.5, -- 769
			"Center", -- 769
			0.6, -- 769
			0.92 * alpha, -- 769
			0.08 -- 769
		) -- 769
	end -- 769
end -- 719
function NarrativeRenderer.prototype.drawDialogueStrip(self, uiDraw, uiInkDraw, _uiGlow, art, texts, p, w, h, inputMode, safe, _cam, _uiScale, _worldPromptActive) -- 778
	if _uiScale == nil then -- 790
		_uiScale = 1 -- 790
	end -- 790
	if _worldPromptActive == nil then -- 791
		_worldPromptActive = false -- 791
	end -- 791
	local cx = w * 0.5 -- 793
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 794
	local cy = (self.letterbox > 0.4 and 36 or 44) + touchLift + safe.bottom * 0.5 -- 795
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 798
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 799
		local capY = cy + 44 -- 800
		drawSilkVeil( -- 801
			uiDraw, -- 801
			art, -- 801
			"mute_sfx_veil", -- 801
			cx, -- 801
			capY, -- 801
			172, -- 801
			26, -- 801
			PALETTE.inkWarm, -- 801
			0.76 * capAlpha, -- 801
			0 -- 801
		) -- 801
		texts:put( -- 802
			"xs", -- 802
			self.muteCaption, -- 802
			cx, -- 802
			capY, -- 802
			toColor(PALETTE.amberCore), -- 802
			0.5, -- 802
			0.5, -- 802
			"Center", -- 802
			1.4, -- 802
			0.94 * capAlpha, -- 802
			0.08 -- 802
		) -- 802
	end -- 802
	if p.room.key == "gate" and p.phase == "gate-count" then -- 805
		local countText = p.countTick >= GATE_COUNT_END and "小满：「……二十了。我往北去了。」" or "铁门合拢了。她在门外安静地数着数，等里面的人出来……" -- 806
		local stripW = math.min( -- 809
			w - 72 - safe.left - safe.right, -- 809
			math.max( -- 809
				520, -- 809
				visualTextWidth(countText, 18) + 160 -- 809
			) -- 809
		) -- 809
		drawSilkVeil( -- 810
			uiDraw, -- 810
			art, -- 810
			"sub_veil", -- 810
			cx, -- 810
			cy, -- 810
			stripW, -- 810
			52, -- 810
			PALETTE.inkWash, -- 810
			0.84, -- 810
			-1 -- 810
		) -- 810
		drawHairline( -- 811
			uiInkDraw, -- 811
			art, -- 811
			"sub_top_line", -- 811
			cx, -- 811
			cy + 22, -- 811
			stripW * 0.72, -- 811
			PALETTE.silkDim, -- 811
			0.52, -- 811
			true, -- 811
			2 -- 811
		) -- 811
		texts:put( -- 812
			"sm", -- 812
			countText, -- 812
			cx, -- 812
			cy - 1, -- 812
			toColor(PALETTE.textBright), -- 812
			0.5, -- 812
			0.5, -- 812
			"Center", -- 812
			1, -- 812
			0.98, -- 812
			0.08 -- 812
		) -- 812
		return -- 813
	end -- 813
	if self.activeLine == nil then -- 816
		return -- 817
	end -- 817
	local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 820
	local sp = speakerIdOf(self.activeLine) -- 823
	local cue = sp == "zhoushu" and "兄" or (sp == "xiaoman" and "妹" or (sp == "raider" and "寇" or (sp == "guard" and "卒" or (sp == "scavenger" and "民" or "")))) -- 824
	local urgent = self.activeLine.urgent == true -- 829
	local hasCue = cue ~= "" -- 830
	local textW = visualTextWidth(spoken, 18) -- 831
	local contentW = textW + (hasCue and 48 or 0) -- 832
	local stripW = math.min( -- 833
		w - 72 - safe.left - safe.right, -- 833
		math.max(540, contentW + 200) -- 833
	) -- 833
	local stripH = 54 -- 834
	drawSilkVeil( -- 836
		uiDraw, -- 836
		art, -- 836
		"sub_veil", -- 836
		cx, -- 836
		cy, -- 836
		stripW, -- 836
		stripH, -- 836
		urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 836
		0.88, -- 836
		-1 -- 836
	) -- 836
	local railCol = urgent and PALETTE.rouge or (sp == "xiaoman" and PALETTE.amber or (sp == "zhoushu" and PALETTE.cyan or PALETTE.silkDim)) -- 837
	drawHairline( -- 838
		uiInkDraw, -- 838
		art, -- 838
		"sub_top_line", -- 838
		cx, -- 838
		cy + 23, -- 838
		stripW * 0.72, -- 838
		railCol, -- 838
		urgent and 0.78 or 0.62, -- 838
		true, -- 838
		2 -- 838
	) -- 838
	if hasCue then -- 840
		local startX = cx - contentW * 0.5 -- 841
		drawBlossomDot( -- 842
			uiInkDraw, -- 842
			art, -- 842
			"sub_cue_dot", -- 842
			startX + 6, -- 842
			cy - 1, -- 842
			10, -- 842
			railCol, -- 842
			0.94, -- 842
			4 -- 842
		) -- 842
		texts:put( -- 843
			"xs", -- 843
			cue, -- 843
			startX + 24, -- 843
			cy - 1, -- 843
			toColor(urgent and PALETTE.crimsonCore or railCol), -- 843
			0.5, -- 843
			0.5, -- 843
			"Center", -- 843
			0, -- 843
			0.96, -- 843
			0.08 -- 843
		) -- 843
		uiInkDraw:drawSegment( -- 844
			Vec2(startX + 38, cy - 8), -- 844
			Vec2(startX + 38, cy + 6), -- 844
			0.75, -- 844
			toColor(PALETTE.silkDim, 115) -- 844
		) -- 844
		texts:put( -- 845
			"sm", -- 845
			spoken, -- 845
			startX + 48, -- 845
			cy - 1, -- 845
			toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 845
			0, -- 845
			0.5, -- 845
			"Left", -- 845
			0.9, -- 845
			0.98, -- 845
			0.08 -- 845
		) -- 845
	else -- 845
		texts:put( -- 847
			"sm", -- 847
			spoken, -- 847
			cx, -- 847
			cy - 1, -- 847
			toColor(PALETTE.textBright), -- 847
			0.5, -- 847
			0.5, -- 847
			"Center", -- 847
			1, -- 847
			0.98, -- 847
			0.08 -- 847
		) -- 847
	end -- 847
end -- 778
function NarrativeRenderer.prototype.granaryCue(self, p, showKeys) -- 852
	local ____p_1 = p -- 853
	local player = ____p_1.player -- 853
	local room = ____p_1.room -- 853
	if p.cartDocked then -- 854
		if p.run.c2Latch then -- 855
			local ____opt_2 = room.campaign -- 856
			local exit = ____opt_2 and ____opt_2.exitX -- 856
			if exit ~= nil and player.x >= exit then -- 857
				return "在棚口等小满跟上" -- 857
			end -- 857
			return "带小满沿中道往右出棚" -- 858
		end -- 858
		return showKeys and "到轮窝右边的中道，靠近连杆按 [E] 抬闩" or "到轮窝右边的中道，靠近连杆抬闩" -- 860
	end -- 860
	if p.gripping then -- 862
		return "往右把车推入轮窝" -- 862
	end -- 862
	if p:cartHandleInReach() then -- 863
		return showKeys and "按 [E] 握车柄，再往右推车" or "握住车柄，往右推车" -- 863
	end -- 863
	local ____opt_4 = room.companion -- 865
	local bypass = ____opt_4 and ____opt_4.groundBypass -- 865
	if bypass ~= nil and player.x - player.w / 2 < bypass.x1 then -- 866
		if player.x + player.w / 2 <= bypass.x0 then -- 867
			return "从远处绕到粮袋后面，再往右走" -- 867
		end -- 867
		return "沿粮袋后面往右走，过了矮台再回到中道" -- 868
	end -- 868
	local track = room.cart.depth or 0 -- 870
	if not inReachDepth(player.depth, track) then -- 871
		return player.depth > track and "往近处回到中道，找板车左侧的车柄" or "往远处回到中道，找板车左侧的车柄" -- 872
	end -- 872
	local handleX = p.cartAxle + room.cart.handleOffset -- 874
	if math.abs(player.x - handleX) <= CART_REACH then -- 875
		return "落到地面，靠近车柄" -- 875
	end -- 875
	return player.x < handleX and "往右走到车柄旁" or "往左回到车柄旁" -- 876
end -- 852
function NarrativeRenderer.prototype.composeGuidanceLine(self, p, assistHintsEnabled) -- 880
	local key = p.room.key -- 881
	if key == "gate" and (p.phase == "gate-count" or p.phase == "gate-farewell" or p.phase == "gate-hand") then -- 882
		return {cue = "", text = "", urgent = false} -- 883
	end -- 883
	if key == "prologue" and p.phase == "prologue-give" then -- 885
		return {cue = "", text = "", urgent = false} -- 886
	end -- 886
	if key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") then -- 888
		return {cue = "", text = "", urgent = false} -- 889
	end -- 889
	if not assistHintsEnabled then -- 892
		if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 893
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 894
			if cleanFlash ~= "" then -- 895
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 896
				local cue = isDanger and "危" or ((key == "tower" or key == "prologue") and "" or (p.childMode and "潜" or "")) -- 897
				return {cue = cue, text = cleanFlash, urgent = isDanger} -- 898
			end -- 898
		end -- 898
		if key == "c2-granary" then -- 901
			return { -- 902
				cue = "", -- 902
				text = self:granaryCue(p, false), -- 902
				urgent = false -- 902
			} -- 902
		end -- 902
		if p.childMode and key == "outside" and p.checkpoint < p.room.arch.x1 then -- 904
			local text = not p.cartDocked and "红布车右边伸着车柄，前面是个空车窝。" or (p.player.y > p.room.arch.y + 1 and "车轮落进窝里，左边的石阶通向拱下。" or "拱下的铁栓收起来了，伏低身子就能过去。") -- 905
			return {cue = "", text = text, urgent = false} -- 908
		end -- 908
		if p.childMode and key == "tower" then -- 910
			if p.phase == "tower-wait" then -- 911
				return {cue = "", text = "木门里透出灯光，照旧轻敲两下。", urgent = false} -- 911
			end -- 911
			if p.phase == "tower-enter" then -- 912
				return {cue = "", text = "跨过门槛，走向值夜桌。", urgent = false} -- 912
			end -- 912
			if p.phase == "tower-desk" then -- 913
				return {cue = "", text = "将针套、指南针与纸条轻放案前。", urgent = false} -- 913
			end -- 913
		end -- 913
		return {cue = "", text = "", urgent = false} -- 915
	end -- 915
	if key == "gate" and p.phase == "gate-hold" then -- 918
		local threatened = false -- 919
		local hasAliveEnemy = false -- 920
		local i = 0 -- 921
		do -- 921
			i = 0 -- 922
			while i < #p.enemies do -- 922
				if p.enemies[i + 1].alive then -- 923
					hasAliveEnemy = true -- 924
					if p.enemies[i + 1].warnT > 0 then -- 925
						threatened = true -- 926
					end -- 926
				end -- 926
				i = i + 1 -- 922
			end -- 922
		end -- 922
		if threatened then -- 930
			return {cue = "警", text = "倭寇举铳 —— 贴街垒按住 [SHIFT] 挡弹或先手击倒", urgent = true} -- 931
		end -- 931
		if p.coverHug and hasAliveEnemy and not p.coverBlocking then -- 933
			return {cue = "警", text = "背向来敌无法挡弹 —— 换至街垒左侧贴靠", urgent = true} -- 934
		end -- 934
		return {cue = "守", text = "贴掩体按住 [SHIFT] 挡弹，左键发铳守满四十五秒", urgent = false} -- 936
	end -- 936
	if p.flash ~= "" and p.flashT > 0 and not self:isCombatNoiseFlash(p.flash) then -- 939
		local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 940
		if isDanger or (string.find(p.flash, "受惊", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "缺料", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "改制", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "退回", nil, true) or 0) - 1 >= 0 then -- 941
			return {cue = isDanger and "危" or "", text = p.flash, urgent = isDanger} -- 942
		end -- 942
	end -- 942
	if key == "prologue" then -- 946
		if p.phase == "prologue-wait" then -- 947
			return {cue = "行", text = "按 [W/S] 绕过倒柜靠近小满，按 [E] 递针套", urgent = false} -- 948
		end -- 948
		return {cue = "行", text = "带小满往右穿过门柱", urgent = false} -- 950
	end -- 950
	if key == "street" then -- 953
		local alive = 0 -- 954
		local i = 0 -- 955
		do -- 955
			i = 0 -- 956
			while i < #p.enemies do -- 956
				if p.enemies[i + 1].alive then -- 957
					alive = alive + 1 -- 957
				end -- 957
				i = i + 1 -- 956
			end -- 956
		end -- 956
		if alive > 0 then -- 959
			return {cue = "战", text = "左键瞄射倭寇，[W/S] 切换前后车道借掩体推进", urgent = false} -- 960
		end -- 960
		return {cue = "行", text = "带小满从右侧门洞前往检查站", urgent = false} -- 962
	end -- 962
	if key == "c2-granary" then -- 965
		return { -- 966
			cue = "机", -- 966
			text = self:granaryCue(p, true), -- 966
			urgent = false -- 966
		} -- 966
	end -- 966
	if key == "checkpoint" then -- 969
		if p.escort.state == "frozen" then -- 970
			return {cue = "危", text = "小满受惊停步 —— 走近按 [E] 轻敲两下安抚", urgent = true} -- 971
		end -- 971
		if not p.cartDocked then -- 973
			return {cue = "机", text = "按住 [E]+[D] 将红布板车推入装卸窝", urgent = false} -- 974
		end -- 974
		return {cue = "行", text = "车轮落窝，带小满向右出检查站", urgent = false} -- 976
	end -- 976
	if key == "gate" then -- 979
		if p.phase == "gate-idle" then -- 980
			return {cue = p.gateNeedConfirm and "警" or "守", text = p.gateNeedConfirm and "按 [E] 确认重新就位守门" or "走到左侧绞盘就位，待小满至门洞开启守点", urgent = p.gateNeedConfirm} -- 981
		end -- 981
		if p.phase == "gate-send" then -- 987
			return {cue = "行", text = "走到右侧城门边，按 [E] 送小满出城", urgent = false} -- 988
		end -- 988
		return {cue = "行", text = "沿门外小道向右前往北塔", urgent = false} -- 990
	end -- 990
	if key == "outside" then -- 993
		if not p.cartDocked then -- 994
			if p.gripping or p:cartHandleInReach() then -- 995
				return {cue = "机", text = "按住 [E]+[D] 把红布车拉进右侧车窝", urgent = false} -- 996
			end -- 996
			local text = p.player.y < p.room.cart.baseY - 25 and "沿左侧石阶上台，去找红布车右柄" or (p.player.x > p.cartAxle + p.room.cart.handleOffset and "向左走回红布车右柄" or "向右走到红布车的右柄") -- 998
			return {cue = "行", text = text, urgent = false} -- 1001
		end -- 1001
		if p.checkpoint < p.room.arch.x1 then -- 1003
			local text = p.player.y > p.room.arch.y + 1 and "车轮落窝了，返回左侧石阶下到地面" or "按住 [CTRL] 蹲伏向右穿过矮拱" -- 1004
			return {cue = "潜", text = text, urgent = false} -- 1007
		end -- 1007
		return {cue = "行", text = "沿墙根小路向北塔灯火前行", urgent = false} -- 1009
	end -- 1009
	if key == "village" then -- 1012
		if p.scavChase then -- 1013
			return {cue = "危", text = "拾荒者追来 —— 按住 [CTRL] 钻进桌底甩开视线", urgent = true} -- 1014
		end -- 1014
		if p.passed then -- 1016
			return {cue = "潜", text = "走到右侧后墙暗渠口，蹲伏钻入", urgent = false} -- 1017
		end -- 1017
		if p.hasBottle then -- 1019
			return {cue = "诱", text = "按住 [F] 瞄准右侧砖地松开投瓶，再按 [CTRL] 钻过桌底", urgent = false} -- 1020
		end -- 1020
		if p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 1022
			return {cue = "潜", text = "拾荒者被声响引开 —— 趁隙按住 [CTRL] 钻过桌底", urgent = false} -- 1023
		end -- 1023
		return {cue = "潜", text = "到瓶架旁按 [E] 拾陶瓶，投响引开拾荒者", urgent = false} -- 1025
	end -- 1025
	if key == "forest" then -- 1028
		if p.dogState == "chase" then -- 1029
			return {cue = "危", text = "猎犬追来 —— 速按 [CTRL] 蹲进草丛或钻入树根窄洞", urgent = true} -- 1030
		end -- 1030
		if p.dogState == "ear" then -- 1032
			return {cue = "警", text = "猎犬竖耳警觉 —— 立刻按住 [CTRL] 伏低别出声", urgent = true} -- 1033
		end -- 1033
		return {cue = "潜", text = "按住 [SHIFT] 轻步或 [CTRL] 伏低避开猎犬，沿北向林径赴塔", urgent = false} -- 1035
	end -- 1035
	if key == "tower" then -- 1038
		if p.phase == "tower-wait" then -- 1039
			return {cue = "行", text = "走到木门前按 [E] 轻叩两下", urgent = false} -- 1040
		end -- 1040
		if p.phase == "tower-enter" then -- 1042
			return {cue = "行", text = "向右跨过门槛，走向值夜桌", urgent = false} -- 1043
		end -- 1043
		if p.phase == "tower-desk" then -- 1045
			return {cue = "行", text = "值夜桌前按住 [E] 递出针套、指南针与字条", urgent = false} -- 1046
		end -- 1046
	end -- 1046
	return {cue = "", text = "", urgent = false} -- 1050
end -- 880
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 1054
	if self.activeLine ~= nil then -- 1055
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 1056
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 1059
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 1061
	end -- 1061
	return self:composeGuidanceLine(p, assistHintsEnabled) -- 1063
end -- 1054
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 1066
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 1075
	local countNum = gateCountAtTick(p.countTick) -- 1076
	uiDraw:drawRect( -- 1077
		Rect(0, 0, w, h), -- 1077
		Color( -- 1077
			7, -- 1077
			9, -- 1077
			15, -- 1077
			math.floor(78 + frac * 116 + 0.5) -- 1077
		) -- 1077
	) -- 1077
	local cy = h * 0.56 -- 1079
	art:tryPlace( -- 1080
		"ink_petal_mist", -- 1080
		"gate_count_mist", -- 1080
		w * 0.5, -- 1080
		cy, -- 1080
		290, -- 1080
		220, -- 1080
		{ -- 1080
			color = toColor(PALETTE.inkMist), -- 1081
			opacity = 0.34 + frac * 0.2, -- 1081
			layer = 0 -- 1081
		} -- 1081
	) -- 1081
	drawMistCurve( -- 1083
		art, -- 1083
		"gate_count_wisp", -- 1083
		w * 0.5, -- 1083
		cy - 8, -- 1083
		420, -- 1083
		76, -- 1083
		PALETTE.jadeMist, -- 1083
		0.22, -- 1083
		0 -- 1083
	) -- 1083
	local numZh = toChineseUpper(countNum) -- 1085
	texts:put( -- 1086
		"title", -- 1086
		numZh, -- 1086
		w * 0.5, -- 1086
		cy + 8, -- 1086
		toColor(PALETTE.textBright), -- 1086
		0.5, -- 1086
		0.5, -- 1086
		"Center", -- 1086
		12, -- 1086
		0.42 + frac * 0.56, -- 1086
		0.1 -- 1086
	) -- 1086
	drawHairline( -- 1087
		uiInkDraw, -- 1087
		art, -- 1087
		"gate_count_div", -- 1087
		w * 0.5, -- 1087
		cy - 34, -- 1087
		240, -- 1087
		PALETTE.silkDim, -- 1087
		0.62, -- 1087
		true, -- 1087
		2 -- 1087
	) -- 1087
	texts:put( -- 1088
		"sm", -- 1088
		"城外静候 · 默数至二十", -- 1088
		w * 0.5, -- 1088
		cy - 58, -- 1088
		toColor(PALETTE.textMid), -- 1088
		0.5, -- 1088
		0.5, -- 1088
		"Center", -- 1088
		3.4, -- 1088
		0.84, -- 1088
		0.08 -- 1088
	) -- 1088
end -- 1066
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 1098
	local cardW = 588 -- 1111
	local cardH = 382 -- 1112
	local cx = (w - cardW) * 0.5 -- 1113
	local cy = (h - cardH) * 0.5 + 10 -- 1114
	local midX = w * 0.5 -- 1115
	local midY = cy + cardH * 0.5 -- 1116
	uiDraw:drawRect( -- 1119
		Rect(0, 0, w, h), -- 1119
		Color(7, 9, 15, 174) -- 1119
	) -- 1119
	art:tryPlace( -- 1120
		"ink_frame_mask", -- 1120
		"reg_shadow", -- 1120
		midX, -- 1120
		midY - 6, -- 1120
		cardW + 58, -- 1120
		cardH + 50, -- 1120
		{ -- 1120
			color = toColor(PALETTE.voidDark), -- 1121
			opacity = 0.82, -- 1121
			layer = -1 -- 1121
		} -- 1121
	) -- 1121
	if not art:tryPlace( -- 1125
		"ink_song_paper", -- 1125
		"registry_song_paper", -- 1125
		midX, -- 1125
		midY, -- 1125
		cardW, -- 1125
		cardH, -- 1125
		{opacity = 0.98, layer = 1} -- 1125
	) then -- 1125
		uiDraw:drawRect( -- 1126
			Rect(cx, cy, cardW, cardH), -- 1126
			toColor(PALETTE.xuanPaper, 246), -- 1126
			1, -- 1126
			toColor(PALETTE.silkDim, 180) -- 1126
		) -- 1126
	end -- 1126
	fillRadialGlow( -- 1128
		uiGlow, -- 1128
		midX, -- 1128
		midY + 46, -- 1128
		240, -- 1128
		130, -- 1128
		Color(235, 224, 202, 14), -- 1128
		Color(235, 224, 202, 0), -- 1128
		14 -- 1128
	) -- 1128
	local padX = 46 -- 1131
	local padY = 36 -- 1132
	local inX = cx + padX -- 1133
	local inY = cy + padY -- 1134
	local inW = cardW - padX * 2 -- 1135
	local inH = cardH - padY * 2 -- 1136
	local redSilk = toColor(PALETTE.rouge, 118) -- 1137
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 1138
	uiInkDraw:drawRect( -- 1140
		Rect(inX, inY, inW, inH), -- 1140
		Color(0, 0, 0, 0), -- 1140
		0.9, -- 1140
		redSilk -- 1140
	) -- 1140
	uiInkDraw:drawRect( -- 1141
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 1141
		Color(0, 0, 0, 0), -- 1141
		0.55, -- 1141
		redSilkFaint -- 1141
	) -- 1141
	local headY = inY + inH - 28 -- 1144
	texts:put( -- 1145
		"md", -- 1145
		"北塔入塔登记簿 · 末页", -- 1145
		inX + 20, -- 1145
		headY, -- 1145
		toColor(PALETTE.xuanInk), -- 1145
		0, -- 1145
		0.5, -- 1145
		"Left", -- 1145
		2.4, -- 1145
		0.94, -- 1145
		0 -- 1145
	) -- 1145
	texts:put( -- 1146
		"xs", -- 1146
		"守望行记", -- 1146
		inX + inW - 20, -- 1146
		headY, -- 1146
		toColor(PALETTE.xuanInkSub), -- 1146
		1, -- 1146
		0.5, -- 1146
		"Right", -- 1146
		2, -- 1146
		0.78, -- 1146
		0 -- 1146
	) -- 1146
	uiInkDraw:drawSegment( -- 1147
		Vec2(inX + 14, headY - 22), -- 1147
		Vec2(inX + inW - 14, headY - 22), -- 1147
		0.85, -- 1147
		redSilk -- 1147
	) -- 1147
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 1150
	local row1Y = headY - 56 -- 1151
	texts:put( -- 1152
		"sm", -- 1152
		"肆拾壹   小满 · 持黄铜指南针与纸条 · 已入塔", -- 1152
		inX + 20, -- 1152
		row1Y, -- 1152
		toColor(PALETTE.xuanInk), -- 1152
		0, -- 1152
		0.5, -- 1152
		"Left", -- 1152
		0.8, -- 1152
		0.94, -- 1152
		0 -- 1152
	) -- 1152
	texts:put( -- 1153
		"xs", -- 1154
		reunion and "附注：兄妹并肩抵塔；怀铜针、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 1155
		inX + 20, -- 1156
		row1Y - 28, -- 1157
		toColor(PALETTE.xuanInkSub), -- 1158
		0, -- 1159
		0.5, -- 1160
		"Left", -- 1161
		0.6, -- 1162
		0.88, -- 1163
		0 -- 1164
	) -- 1164
	uiInkDraw:drawSegment( -- 1166
		Vec2(inX + 16, row1Y - 48), -- 1166
		Vec2(inX + inW - 16, row1Y - 48), -- 1166
		0.65, -- 1166
		redSilkFaint -- 1166
	) -- 1166
	local blankY = row1Y - 80 -- 1169
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 1170
	if reunion then -- 1171
		texts:put( -- 1172
			"sm", -- 1172
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 1172
			inX + 20, -- 1172
			blankY, -- 1172
			toColor(PALETTE.xuanInk), -- 1172
			0, -- 1172
			0.5, -- 1172
			"Left", -- 1172
			0.8, -- 1172
			0.94, -- 1172
			0 -- 1172
		) -- 1172
		texts:put( -- 1173
			"xs", -- 1173
			"附注：门内断后脱身，同抵北塔值夜室。", -- 1173
			inX + 20, -- 1173
			blankY - 26, -- 1173
			toColor(PALETTE.xuanInkSub), -- 1173
			0, -- 1173
			0.5, -- 1173
			"Left", -- 1173
			0.6, -- 1173
			0.86, -- 1173
			0 -- 1173
		) -- 1173
	else -- 1173
		texts:put( -- 1175
			"sm", -- 1175
			"肆拾贰", -- 1175
			inX + 20, -- 1175
			blankY, -- 1175
			toColor(PALETTE.rouge), -- 1175
			0, -- 1175
			0.5, -- 1175
			"Left", -- 1175
			1, -- 1175
			0.92, -- 1175
			0 -- 1175
		) -- 1175
		uiInkDraw:drawSegment( -- 1176
			Vec2(inX + 94, blankY - 7), -- 1176
			Vec2(inX + inW - 116, blankY - 7), -- 1176
			0.95, -- 1176
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 1176
		) -- 1176
		texts:put( -- 1177
			"xs", -- 1177
			"（空行留待）", -- 1177
			inX + inW - 104, -- 1177
			blankY, -- 1177
			toColor(PALETTE.xuanInkSub), -- 1177
			0, -- 1177
			0.5, -- 1177
			"Left", -- 1177
			1, -- 1177
			0.82 * pulse, -- 1177
			0 -- 1177
		) -- 1177
	end -- 1177
	if p.phase == "tower-end" then -- 1181
		local signY = inY + 46 -- 1182
		texts:put( -- 1183
			"banner", -- 1183
			"向西守望", -- 1183
			midX - 18, -- 1183
			signY, -- 1183
			toColor(PALETTE.xuanInk), -- 1183
			0.5, -- 1183
			0.5, -- 1183
			"Center", -- 1183
			6.5, -- 1183
			0.92, -- 1183
			0 -- 1183
		) -- 1183
		drawLoneSeal( -- 1184
			uiInkDraw, -- 1184
			art, -- 1184
			texts, -- 1184
			"reg_lone_seal", -- 1184
			midX + 86, -- 1184
			signY, -- 1184
			22, -- 1184
			42, -- 1184
			"守", -- 1184
			"望", -- 1184
			PALETTE.sealRed, -- 1184
			PALETTE.sealText, -- 1184
			0.92, -- 1184
			4 -- 1184
		) -- 1184
		drawSilkVeil( -- 1186
			uiDraw, -- 1186
			art, -- 1186
			"reg_hint_veil", -- 1186
			midX, -- 1186
			cy - 28, -- 1186
			390, -- 1186
			32, -- 1186
			PALETTE.inkWash, -- 1186
			0.72, -- 1186
			0 -- 1186
		) -- 1186
		local rawEndHint = assistHintsEnabled and (inputMode == "kbm" and "按 E / 左键继续     ·     Esc 暂歇" or "按 E 再次启程     ·     Esc 暂歇") or "Esc 暂歇" -- 1187
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 1190
		texts:put( -- 1191
			"xs", -- 1191
			endHint, -- 1191
			midX, -- 1191
			cy - 28, -- 1191
			toColor(PALETTE.textMid), -- 1191
			0.5, -- 1191
			0.5, -- 1191
			"Center", -- 1191
			1.6, -- 1191
			0.92, -- 1191
			0.08 -- 1191
		) -- 1191
	end -- 1191
end -- 1098
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h) -- 1195
	local theme = themeOf(roomKey) -- 1204
	local t = self.bannerT / self.bannerMax -- 1205
	local alpha = 1 -- 1206
	if t > 0.82 then -- 1207
		alpha = (1 - t) / 0.18 -- 1208
	elseif t < 0.28 then -- 1209
		alpha = t / 0.28 -- 1210
	end -- 1210
	local cx = w * 0.5 -- 1212
	local cy = h * 0.77 -- 1213
	local spread = math.min(1, alpha * 1.15) -- 1214
	drawSilkVeil( -- 1217
		uiDraw, -- 1217
		art, -- 1217
		"banner_veil", -- 1217
		cx, -- 1217
		cy - 2, -- 1217
		480 * spread + 100, -- 1217
		92, -- 1217
		PALETTE.inkWash, -- 1217
		0.76 * alpha, -- 1217
		-1 -- 1217
	) -- 1217
	drawMistCurve( -- 1218
		art, -- 1218
		"banner_mist", -- 1218
		cx, -- 1218
		cy + 4, -- 1218
		460 * spread, -- 1218
		72, -- 1218
		theme.accent, -- 1218
		0.28 * alpha, -- 1218
		0 -- 1218
	) -- 1218
	drawHairline( -- 1219
		uiInkDraw, -- 1219
		art, -- 1219
		"banner_line", -- 1219
		cx, -- 1219
		cy - 16, -- 1219
		320 * spread, -- 1219
		PALETTE.silkLine, -- 1219
		0.64 * alpha, -- 1219
		false, -- 1219
		2 -- 1219
	) -- 1219
	local sep = " · " -- 1222
	local idx = (string.find(theme.titleZh, sep, nil, true) or 0) - 1 -- 1223
	local dotCol = roomKey == "gate" and PALETTE.rouge or PALETTE.silkLine -- 1224
	if theme.backdropKey ~= nil then -- 1225
		texts:put( -- 1226
			"lg", -- 1226
			theme.titleZh, -- 1226
			cx, -- 1226
			cy + 14, -- 1226
			toColor(PALETTE.textBright), -- 1226
			0.5, -- 1227
			0.5, -- 1227
			"Center", -- 1227
			1, -- 1227
			alpha, -- 1227
			0.1 -- 1227
		) -- 1227
	elseif idx > 0 then -- 1228
		local leftPart = __TS__StringSlice(theme.titleZh, 0, idx) -- 1229
		local rightPart = __TS__StringSlice(theme.titleZh, idx + #sep) -- 1230
		local lw = visualTextWidth(leftPart, 42) -- 1231
		local rw = visualTextWidth(rightPart, 42) -- 1232
		local dotGap = 28 -- 1233
		local totalW = lw + rw + dotGap -- 1234
		local leftEdge = cx - totalW * 0.5 -- 1235
		local dotX = leftEdge + lw + dotGap * 0.5 -- 1236
		texts:put( -- 1238
			"banner", -- 1238
			leftPart, -- 1238
			leftEdge, -- 1238
			cy + 14, -- 1238
			toColor(PALETTE.textBright), -- 1238
			0, -- 1238
			0.5, -- 1238
			"Left", -- 1238
			2, -- 1238
			alpha, -- 1238
			0.1 -- 1238
		) -- 1238
		drawBlossomDot( -- 1239
			uiInkDraw, -- 1239
			art, -- 1239
			"banner_mid_dot", -- 1239
			dotX, -- 1239
			cy + 12, -- 1239
			11, -- 1239
			dotCol, -- 1239
			0.92 * alpha, -- 1239
			4 -- 1239
		) -- 1239
		texts:put( -- 1240
			"banner", -- 1240
			rightPart, -- 1240
			dotX + dotGap * 0.5, -- 1240
			cy + 14, -- 1240
			toColor(PALETTE.textBright), -- 1240
			0, -- 1240
			0.5, -- 1240
			"Left", -- 1240
			2, -- 1240
			alpha, -- 1240
			0.1 -- 1240
		) -- 1240
	else -- 1240
		texts:put( -- 1242
			"banner", -- 1242
			theme.titleZh, -- 1242
			cx, -- 1242
			cy + 14, -- 1242
			toColor(PALETTE.textBright), -- 1242
			0.5, -- 1242
			0.5, -- 1242
			"Center", -- 1242
			3, -- 1242
			alpha, -- 1242
			0.1 -- 1242
		) -- 1242
	end -- 1242
	texts:put( -- 1244
		"xs", -- 1244
		(theme.actCode .. "  ·  ") .. theme.volumeTagZh, -- 1244
		cx, -- 1244
		cy - 34, -- 1244
		toColor(PALETTE.textMid), -- 1244
		0.5, -- 1244
		0.5, -- 1244
		"Center", -- 1244
		2.2, -- 1244
		0.82 * alpha, -- 1244
		0.08 -- 1244
	) -- 1244
end -- 1195
return ____exports -- 1195
