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
local ____play = require("Script.watch.play") -- 10
local GATE_COUNT_END = ____play.GATE_COUNT_END -- 10
local gateCountAtTick = ____play.gateCountAtTick -- 10
local ____platform = require("Script.watch.platform") -- 12
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS -- 12
local ____dialogues = require("Script.watch.dialogues") -- 13
local MUTE_SFX_CAPTIONS = ____dialogues.MUTE_SFX_CAPTIONS -- 14
local NEEDLE_NOTE_LINES = ____dialogues.NEEDLE_NOTE_LINES -- 15
local dialogueById = ____dialogues.dialogueById -- 17
local ____adapter = require("Script.watch.fe.adapter") -- 19
local storyDiscoveryPoint = ____adapter.storyDiscoveryPoint -- 19
local ____target = require("Script.watch.target") -- 21
local getActiveTarget = ____target.getActiveTarget -- 21
local ____theme = require("Script.watch.fe.theme") -- 23
local PALETTE = ____theme.PALETTE -- 24
local drawBlossomDot = ____theme.drawBlossomDot -- 25
local drawHairline = ____theme.drawHairline -- 26
local drawLoneSeal = ____theme.drawLoneSeal -- 27
local drawMistCurve = ____theme.drawMistCurve -- 28
local drawSilkVeil = ____theme.drawSilkVeil -- 30
local fillRadialGlow = ____theme.fillRadialGlow -- 31
local themeOf = ____theme.themeOf -- 32
local toChineseUpper = ____theme.toChineseUpper -- 33
local toColor = ____theme.toColor -- 34
local visualTextWidth = ____theme.visualTextWidth -- 35
____exports.NarrativeRenderer = __TS__Class() -- 38
local NarrativeRenderer = ____exports.NarrativeRenderer -- 38
NarrativeRenderer.name = "NarrativeRenderer" -- 38
function NarrativeRenderer.prototype.____constructor(self) -- 38
	self.letterbox = 0 -- 40
	self.bannerT = 0 -- 42
	self.bannerMax = 2.8 -- 43
	self.wipeT = 0 -- 45
	self.lastRoomKey = "" -- 46
	self.time = 0 -- 47
	self.activeLineT = 0 -- 51
	self.queuedLines = {} -- 52
	self.triggeredBeats = {} -- 53
	self.lastS2BoardOpen = false -- 54
	self.lastC1LatchRaised = false -- 55
	self.lastCartDocked = false -- 56
	self.lastEscortCalming = false -- 57
	self.lastFlashSeen = "" -- 58
	self.muteCaption = "" -- 60
	self.muteCaptionT = 0 -- 61
end -- 38
function NarrativeRenderer.prototype.onEnterRoom(self, roomKey) -- 63
	self.lastRoomKey = roomKey -- 64
	self.bannerT = self.bannerMax -- 65
	self.wipeT = 1 -- 66
	self.activeLine = nil -- 67
	self.activeLineT = 0 -- 68
	self.queuedLines = {} -- 69
	self.triggeredBeats = {} -- 70
	self.lastS2BoardOpen = false -- 71
	self.lastC1LatchRaised = false -- 72
	self.lastCartDocked = false -- 73
	self.lastEscortCalming = false -- 74
	self.lastFlashSeen = "" -- 75
	self.muteCaption = "" -- 76
	self.muteCaptionT = 0 -- 77
end -- 63
function NarrativeRenderer.prototype.getActiveDialogue(self) -- 81
	return {id = self.activeLine ~= nil and self.activeLine.id or "", who = self.activeLine ~= nil and self.activeLine.who or "", text = self.activeLine ~= nil and self.activeLine.text or "", muteCaption = self.muteCaptionT > 0 and self.muteCaption or ""} -- 82
end -- 81
function NarrativeRenderer.prototype.availableDiscovery(self, p) -- 90
	local point = storyDiscoveryPoint(p) -- 91
	return point ~= nil and not self.triggeredBeats[point.id] and point or nil -- 92
end -- 90
function NarrativeRenderer.prototype.triggerOnce(self, beatKey, lineIds, replaceCurrent) -- 95
	if replaceCurrent == nil then -- 95
		replaceCurrent = false -- 95
	end -- 95
	if self.triggeredBeats[beatKey] then -- 95
		return -- 97
	end -- 97
	self.triggeredBeats[beatKey] = true -- 99
	if replaceCurrent then -- 99
		self.activeLine = nil -- 101
		self.activeLineT = 0 -- 102
		self.queuedLines = {} -- 103
	end -- 103
	local i = 0 -- 105
	do -- 105
		i = 0 -- 106
		while i < #lineIds do -- 106
			local d = dialogueById(lineIds[i + 1]) -- 107
			if d ~= nil then -- 107
				if self.activeLine == nil then -- 107
					self.activeLine = d -- 110
					self.activeLineT = d.duration -- 111
				else -- 111
					local ____self_queuedLines_0 = self.queuedLines -- 111
					____self_queuedLines_0[#____self_queuedLines_0 + 1] = d -- 113
				end -- 113
			end -- 113
			i = i + 1 -- 106
		end -- 106
	end -- 106
end -- 95
function NarrativeRenderer.prototype.showMuteCaption(self, key, duration) -- 119
	if duration == nil then -- 119
		duration = 1.9 -- 119
	end -- 119
	local txt = MUTE_SFX_CAPTIONS[key] -- 120
	if txt ~= nil and txt ~= "" then -- 120
		self.muteCaption = txt -- 122
		self.muteCaptionT = duration -- 123
	end -- 123
end -- 119
function NarrativeRenderer.prototype.stepScriptedBeats(self, p, events, interactPressed) -- 127
	if interactPressed == nil then -- 127
		interactPressed = false -- 127
	end -- 127
	local key = p.room.key -- 128
	local ox = p.ox -- 129
	local px = p.player.x -- 130
	local discovery = self:availableDiscovery(p) -- 131
	if events ~= nil then -- 131
		if events.knockPulse then -- 131
			self:showMuteCaption("knockTwo", 1.8) -- 136
		end -- 136
		if events.cartJustDocked then -- 136
			self:showMuteCaption("cartDock", 2) -- 139
		end -- 139
		if events.bottleLanded then -- 139
			local isBasin = (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 -- 142
			self:showMuteCaption(isBasin and "basinRing" or "brickClink", 2) -- 143
		end -- 143
		local ei = 0 -- 145
		do -- 145
			ei = 0 -- 146
			while ei < #events.rawEvents do -- 146
				local ev = events.rawEvents[ei + 1] -- 147
				if ev.name == "storyBeat" and ev.data.beat == "tower_door" then -- 147
					self:showMuteCaption("knockReply", 2) -- 149
				end -- 149
				ei = ei + 1 -- 146
			end -- 146
		end -- 146
	end -- 146
	if p.flash ~= "" and p.flash ~= self.lastFlashSeen then -- 146
		self.lastFlashSeen = p.flash -- 154
		if (string.find(p.flash, "枯枝", nil, true) or 0) - 1 >= 0 then -- 154
			self:showMuteCaption("twigSnap", 1.8) -- 156
		elseif (string.find(p.flash, "铁盆", nil, true) or 0) - 1 >= 0 then -- 156
			self:showMuteCaption("basinRing", 1.8) -- 158
		elseif (string.find(p.flash, "砖", nil, true) or 0) - 1 >= 0 and key == "village" then -- 158
			self:showMuteCaption("brickClink", 1.8) -- 160
		end -- 160
	end -- 160
	local calmingNow = p.escort.state == "calming" -- 165
	if calmingNow and not self.lastEscortCalming then -- 165
		self:showMuteCaption("knockTwo", 2) -- 167
		self.triggeredBeats.calming_d04 = false -- 168
		self:triggerOnce("calming_d04", {"D04"}, true) -- 169
	end -- 169
	self.lastEscortCalming = calmingNow -- 171
	if key == "prologue" then -- 171
		if p.phase == "prologue-wake" then -- 171
			if p.introTick < 120 then -- 171
				self:triggerOnce("p0_wake_mom", {"D30"}, true) -- 177
			else -- 177
				self:triggerOnce("p0_wake_dad", {"D31"}, true) -- 179
			end -- 179
		elseif p.phase == "prologue-shadow" then -- 179
			if p.introTick < 90 then -- 179
				self:triggerOnce("p0_shadow_call", {"D32"}, true) -- 183
			else -- 183
				self:triggerOnce("p0_shadow_raider", {"D33"}, true) -- 185
			end -- 185
		elseif p.phase == "prologue-escape" then -- 185
			self:triggerOnce("p0_shadow_raider", {"D33"}) -- 188
		elseif p.phase == "prologue-hide" then -- 188
			if p.introTick < 17 then -- 188
				self.activeLine = nil -- 192
				self.activeLineT = 0 -- 193
				self.queuedLines = {} -- 194
			else -- 194
				self:triggerOnce("p0_cabinet_cry", {"D34"}, true) -- 196
			end -- 196
		elseif p.phase == "prologue-wait" then -- 196
			self:triggerOnce("p1_call", {"D35", "D36"}, true) -- 199
		elseif p.phase == "prologue-give" then -- 199
			self:triggerOnce("p2_give", { -- 202
				"D01", -- 202
				"D02", -- 202
				"D03", -- 202
				"D37", -- 202
				"D38" -- 202
			}, true) -- 202
		elseif p.phase == "prologue-follow" then -- 202
			if px >= ox + 420 then -- 202
				self:triggerOnce("p3_well", {"D21", "D22", "D39"}) -- 205
			elseif px >= ox + 300 then -- 205
				self:triggerOnce("p2_wall", {"D57", "D58"}) -- 207
			end -- 207
			local ____opt_1 = events -- 207
			if ____opt_1 and __TS__ArraySome( -- 207
				events and events.rawEvents, -- 210
				function(____, ev) return ev.name == "interactUsed" and ev.data.kind == "yard_pinwheel" end -- 210
			) then -- 210
				self:triggerOnce("opt_pinwheel", {"OPT_PINWHEEL"}) -- 211
			end -- 211
		end -- 211
		return -- 214
	end -- 214
	if key == "s1-crossroad" then -- 214
		if px < ox + 260 then -- 214
			self:triggerOnce("s1_standoff", {"D23", "D24"}) -- 219
		elseif px >= ox + 380 and self.activeLine ~= nil and self.activeLine.id == "D23" then -- 219
			self.activeLine = nil -- 222
			self.activeLineT = 0 -- 223
			self.queuedLines = {} -- 224
		end -- 224
		if px >= ox + 920 then -- 224
			self:triggerOnce("s1_after_fight", {"D40", "D41"}) -- 227
		end -- 227
		return -- 229
	end -- 229
	if key == "s2-drygoods" then -- 229
		local ____opt_5 = p.run.props.s2_board -- 229
		local boardReleased = (____opt_5 and ____opt_5.broken) == true -- 233
		local boardOpen = boardReleased and p:drygoodsBoardLift() == 0 -- 234
		if not boardReleased and p.run.route == "drygoods" and px >= ox + 290 and px <= ox + 520 then -- 234
			self:triggerOnce("s2_hint_board", {"D05"}) -- 236
		end -- 236
		if boardOpen and not self.lastS2BoardOpen then -- 236
			self:showMuteCaption("boardDrop", 2) -- 239
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 240
		end -- 240
		if interactPressed and (discovery and discovery.ready) then -- 240
			self:triggerOnce(discovery.id, discovery.lines, true) -- 244
		end -- 244
		self.lastS2BoardOpen = boardOpen -- 246
		return -- 247
	end -- 247
	if key == "s3-archway" then -- 247
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 247
			self:triggerOnce("s3_rejoin", {"D06"}) -- 252
		end -- 252
		return -- 254
	end -- 254
	if key == "c1-yard" then -- 254
		if px >= ox + 220 and px <= ox + 640 then -- 254
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 259
		end -- 259
		local latchRaised = p.run.c1Latch == true -- 261
		if latchRaised and not self.lastC1LatchRaised then -- 261
			self:showMuteCaption("latchOpen", 2) -- 263
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 264
		end -- 264
		self.lastC1LatchRaised = latchRaised -- 266
		return -- 267
	end -- 267
	if key == "c2-granary" then -- 267
		if not p.cartDocked and px >= ox + 260 then -- 267
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 272
		end -- 272
		if p.cartDocked and not self.lastCartDocked then -- 272
			self:showMuteCaption("latchOpen", 2) -- 275
			self:triggerOnce("c2_docked", {"D08"}, true) -- 276
		end -- 276
		self.lastCartDocked = p.cartDocked -- 278
		return -- 279
	end -- 279
	if key == "gate" then -- 279
		if p.phase == "gate-idle" then -- 279
			self:triggerOnce("g1_winch", { -- 284
				"D09", -- 284
				"D44", -- 284
				"D45", -- 284
				"D59", -- 284
				"D60" -- 284
			}) -- 284
		elseif p.phase == "gate-hold" then -- 284
			if self.activeLine ~= nil then -- 284
				self.activeLine = nil -- 288
				self.activeLineT = 0 -- 289
				self.queuedLines = {} -- 290
			end -- 290
		elseif p.phase == "gate-send" then -- 290
			self:triggerOnce("g3_farewell", { -- 293
				"D10", -- 293
				"D25", -- 293
				"D26", -- 293
				"D61", -- 293
				"D62", -- 293
				"D46", -- 293
				"D47", -- 293
				"D12" -- 293
			}, true) -- 293
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 293
			if self.activeLine ~= nil then -- 293
				self.activeLine = nil -- 297
				self.activeLineT = 0 -- 298
				self.queuedLines = {} -- 299
			end -- 299
		elseif p.phase == "gate-wait" then -- 299
			self:triggerOnce("g4_reunion_call", {"D48", "D49", "D50"}, true) -- 302
		elseif p.phase == "gate-hand" then -- 302
			if self.activeLine ~= nil then -- 302
				self.activeLine = nil -- 305
				self.activeLineT = 0 -- 306
				self.queuedLines = {} -- 307
			end -- 307
		end -- 307
		return -- 310
	end -- 310
	if key == "gatepath" then -- 310
		self:triggerOnce("g06_north", {"G06A", "G06B", "D51", "D52"}) -- 314
		return -- 315
	end -- 315
	if key == "escort1" then -- 315
		if px >= ox + 170 and px <= ox + 460 then -- 315
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 321
		end -- 321
		return -- 323
	end -- 323
	if key == "escort2" then -- 323
		if px >= ox + 220 and px <= ox + 520 then -- 323
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 328
		end -- 328
		return -- 330
	end -- 330
	if key == "escort3" then -- 330
		if px >= ox + 440 and px <= ox + 710 then -- 330
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 335
		end -- 335
		if events ~= nil and events.benchCrafted then -- 335
			self:triggerOnce("e3_bench_crafted", {"E3C"}, true) -- 338
		end -- 338
		return -- 340
	end -- 340
	if key == "escort4" then -- 340
		if px >= ox + 190 and px <= ox + 460 then -- 340
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 345
		end -- 345
		return -- 347
	end -- 347
	if key == "escort5" then -- 347
		if px >= ox + 180 and px <= ox + 420 then -- 347
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 352
		end -- 352
		return -- 354
	end -- 354
	if key == "outside" then -- 354
		if px >= ox + 760 and px <= ox + 1020 then -- 354
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 360
		end -- 360
		if interactPressed and (discovery and discovery.ready) then -- 360
			self:triggerOnce(discovery.id, discovery.lines, true) -- 363
		end -- 363
		return -- 365
	end -- 365
	if key == "village" then -- 365
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 365
			self:triggerOnce("v3_grate_ask", {"D27"}) -- 371
			if interactPressed and (discovery and discovery.ready) and self.triggeredBeats.v3_grate_ask then -- 371
				self:triggerOnce(discovery.id, discovery.lines, true) -- 373
			end -- 373
		end -- 373
		return -- 376
	end -- 376
	if key == "forest" then -- 376
		local waterBeat = events ~= nil and __TS__ArraySome( -- 381
			events.storyBeats, -- 381
			function(____, b) return b.beat == "water_lantern" end -- 381
		) -- 381
		if waterBeat or px >= ox + 1190 then -- 381
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 383
		end -- 383
		if interactPressed and (discovery and discovery.ready) then -- 383
			self:triggerOnce(discovery.id, discovery.lines, true) -- 386
		end -- 386
		return -- 388
	end -- 388
	if key == "tower" then -- 388
		if interactPressed and (discovery and discovery.ready) then -- 388
			self:triggerOnce(discovery.id, discovery.lines, true) -- 394
		elseif p.phase == "tower-enter" then -- 394
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 397
		elseif p.phase == "tower-desk" then -- 397
			if p.storyRoute == "soldier" then -- 397
				self:triggerOnce("t3_soldier_talk", { -- 400
					"D53", -- 400
					"D54", -- 400
					"D16", -- 400
					"D17", -- 400
					"D63", -- 400
					"D64" -- 400
				}) -- 400
			else -- 400
				self:triggerOnce("t3_child_talk", { -- 402
					"D16", -- 402
					"D17", -- 402
					"D63", -- 402
					"D64", -- 402
					"D18", -- 402
					"D19" -- 402
				}) -- 402
			end -- 402
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 402
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 406
		end -- 406
	end -- 406
end -- 127
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed) -- 411
	if interactPressed == nil then -- 411
		interactPressed = false -- 411
	end -- 411
	self.time = self.time + dt -- 412
	if self.lastRoomKey ~= p.room.key then -- 412
		self:onEnterRoom(p.room.key) -- 414
	end -- 414
	if self.muteCaptionT > 0 then -- 414
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 417
	end -- 417
	if self.activeLine ~= nil then -- 417
		self.activeLineT = self.activeLineT - dt -- 420
		if self.activeLineT <= 0 then -- 420
			local next = table.remove(self.queuedLines, 1) -- 422
			self.activeLine = next -- 423
			self.activeLineT = next ~= nil and next.duration or 0 -- 424
		end -- 424
	end -- 424
	self:stepScriptedBeats(p, events, interactPressed) -- 427
	local wantCinema = p.room.key == "prologue" and p.phase == "prologue-give" or p.room.key == "gate" and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or (p.room.key == "tower" or p.room.key == "museum") and p.phase ~= "tower-wait" -- 429
	local target = wantCinema and 1 or 0 -- 434
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 435
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 435
		self.bannerT = 0 -- 439
	end -- 439
	if self.bannerT > 0 then -- 439
		self.bannerT = math.max(0, self.bannerT - dt) -- 442
	end -- 442
	if self.wipeT > 0 then -- 442
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 445
	end -- 445
end -- 411
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 449
	if assistHintsEnabled == nil then -- 449
		assistHintsEnabled = false -- 458
	end -- 458
	if inputMode == nil then -- 458
		inputMode = "kbm" -- 459
	end -- 459
	if gamepadLayout == nil then -- 459
		gamepadLayout = "xbox" -- 460
	end -- 460
	if safe == nil then -- 460
		safe = ZERO_SAFE_INSETS -- 461
	end -- 461
	if self.letterbox > 0.01 then -- 461
		local barH = math.floor(70 * self.letterbox + 0.5) -- 465
		uiDraw:drawRect( -- 466
			Rect(0, h - barH, w, barH), -- 466
			Color(8, 10, 16, 242) -- 466
		) -- 466
		uiDraw:drawRect( -- 467
			Rect(0, 0, w, barH), -- 467
			Color(8, 10, 16, 242) -- 467
		) -- 467
		uiInkDraw:drawSegment( -- 468
			Vec2(0, h - barH), -- 468
			Vec2(w, h - barH), -- 468
			0.7, -- 468
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 468
		) -- 468
		uiInkDraw:drawSegment( -- 469
			Vec2(0, barH), -- 469
			Vec2(w, barH), -- 469
			0.7, -- 469
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 469
		) -- 469
	end -- 469
	if p.room.key == "gate" and p.phase == "gate-count" then -- 469
		self:drawGateCountOverlay( -- 474
			uiDraw, -- 474
			uiInkDraw, -- 474
			art, -- 474
			texts, -- 474
			p, -- 474
			w, -- 474
			h -- 474
		) -- 474
	end -- 474
	local showRegistry = p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 478
	if showRegistry then -- 478
		self:drawTowerRegistryCard( -- 480
			uiDraw, -- 480
			uiInkDraw, -- 480
			uiGlow, -- 480
			art, -- 480
			texts, -- 480
			p, -- 480
			w, -- 480
			h, -- 480
			assistHintsEnabled, -- 480
			inputMode, -- 480
			gamepadLayout -- 480
		) -- 480
	end -- 480
	if not p.paused and not showRegistry then -- 480
		self:drawSubtitleStrip( -- 485
			uiDraw, -- 485
			uiInkDraw, -- 485
			art, -- 485
			texts, -- 485
			p, -- 485
			w, -- 485
			h, -- 485
			assistHintsEnabled, -- 485
			inputMode, -- 485
			gamepadLayout, -- 485
			safe -- 485
		) -- 485
	end -- 485
	if self.bannerT > 0 and not p.paused then -- 485
		self:drawAreaBanner( -- 490
			uiDraw, -- 490
			uiInkDraw, -- 490
			art, -- 490
			texts, -- 490
			p.room.key, -- 490
			w, -- 490
			h -- 490
		) -- 490
	end -- 490
	if self.wipeT > 0.01 then -- 490
		local k = math.min(1, self.wipeT * 1.15) -- 495
		local a = math.floor(255 * k * k + 0.5) -- 496
		uiDraw:drawRect( -- 497
			Rect(0, 0, w, h), -- 497
			Color(9, 11, 17, a) -- 497
		) -- 497
		art:tryPlace( -- 498
			"ink_petal_mist", -- 498
			"wipe_mist", -- 498
			w * 0.5, -- 498
			h * 0.5, -- 498
			w * 0.65, -- 498
			h * 0.65, -- 498
			{ -- 498
				color = toColor(PALETTE.inkMist), -- 499
				opacity = 0.2 * self.wipeT, -- 499
				layer = 5 -- 499
			} -- 499
		) -- 499
	end -- 499
end -- 449
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe) -- 509
	if safe == nil then -- 509
		safe = ZERO_SAFE_INSETS -- 517
	end -- 517
	if p.paused then -- 517
		return -- 520
	end -- 520
	local key = p.room.key -- 522
	local allowDialogue = key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" or p.phase == "prologue-give") or key == "gate" and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 523
	local cx = w * 0.5 -- 533
	local cy = (key == "gate" and p.phase == "gate-wait" and 68 or 42) + safe.bottom * 0.5 -- 534
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 534
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 537
		local capY = cy + 44 -- 538
		drawSilkVeil( -- 539
			uiDraw, -- 539
			art, -- 539
			"cut_mute_veil", -- 539
			cx, -- 539
			capY, -- 539
			172, -- 539
			26, -- 539
			PALETTE.inkWarm, -- 539
			0.76 * capAlpha, -- 539
			0 -- 539
		) -- 539
		texts:put( -- 540
			"xs", -- 540
			self.muteCaption, -- 540
			cx, -- 540
			capY, -- 540
			toColor(PALETTE.amberCore), -- 540
			0.5, -- 540
			0.5, -- 540
			"Center", -- 540
			1.4, -- 540
			0.94 * capAlpha, -- 540
			0.08 -- 540
		) -- 540
	end -- 540
	if not allowDialogue or self.activeLine == nil then -- 540
		return -- 544
	end -- 544
	local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 546
	local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 549
	local urgent = self.activeLine.urgent == true -- 551
	local hasCue = cue ~= "" -- 552
	local textW = visualTextWidth(spoken, 18) -- 553
	local contentW = textW + (hasCue and 48 or 0) -- 554
	local stripW = math.min( -- 555
		w - 72 - safe.left - safe.right, -- 555
		math.max(500, contentW + 180) -- 555
	) -- 555
	local stripH = 50 -- 556
	drawSilkVeil( -- 558
		uiDraw, -- 558
		art, -- 558
		"cut_sub_veil", -- 558
		cx, -- 558
		cy, -- 558
		stripW, -- 558
		stripH, -- 558
		urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 558
		0.86, -- 558
		2 -- 558
	) -- 558
	drawHairline( -- 559
		uiInkDraw, -- 559
		art, -- 559
		"cut_sub_top", -- 559
		cx, -- 559
		cy + 21, -- 559
		stripW * 0.72, -- 559
		urgent and PALETTE.rouge or PALETTE.silkDim, -- 559
		urgent and 0.72 or 0.52, -- 559
		true, -- 559
		3 -- 559
	) -- 559
	if hasCue then -- 559
		local startX = cx - contentW * 0.5 -- 561
		local cueCol = urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 562
		drawBlossomDot( -- 563
			uiInkDraw, -- 563
			art, -- 563
			"cut_cue_dot", -- 563
			startX + 6, -- 563
			cy - 1, -- 563
			10, -- 563
			cueCol, -- 563
			0.94, -- 563
			4 -- 563
		) -- 563
		texts:put( -- 564
			"xs", -- 564
			cue, -- 564
			startX + 24, -- 564
			cy - 1, -- 564
			toColor(urgent and PALETTE.crimsonCore or cueCol), -- 564
			0.5, -- 564
			0.5, -- 564
			"Center", -- 564
			0, -- 564
			0.96, -- 564
			0.08 -- 564
		) -- 564
		uiInkDraw:drawSegment( -- 565
			Vec2(startX + 38, cy - 8), -- 565
			Vec2(startX + 38, cy + 6), -- 565
			0.75, -- 565
			toColor(PALETTE.silkDim, 115) -- 565
		) -- 565
		texts:put( -- 566
			"sm", -- 566
			spoken, -- 566
			startX + 48, -- 566
			cy - 1, -- 566
			toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 566
			0, -- 566
			0.5, -- 566
			"Left", -- 566
			0.9, -- 566
			0.98, -- 566
			0.08 -- 566
		) -- 566
	else -- 566
		texts:put( -- 568
			"sm", -- 568
			spoken, -- 568
			cx, -- 568
			cy - 1, -- 568
			toColor(PALETTE.textBright), -- 568
			0.5, -- 568
			0.5, -- 568
			"Center", -- 568
			1, -- 568
			0.98, -- 568
			0.08 -- 568
		) -- 568
	end -- 568
end -- 509
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 572
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 573
end -- 572
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 595
	if not self:isKeyHintSegment(fl) then -- 595
		return fl -- 597
	end -- 597
	local parts = __TS__StringSplit(fl, " · ") -- 599
	if #parts <= 1 then -- 599
		return "" -- 601
	end -- 601
	local kept = {} -- 603
	local i = 0 -- 604
	do -- 604
		i = 0 -- 605
		while i < #parts do -- 605
			local seg = __TS__StringTrim(parts[i + 1]) -- 606
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 606
				kept[#kept + 1] = seg -- 608
			end -- 608
			i = i + 1 -- 605
		end -- 605
	end -- 605
	return table.concat(kept, " · ") -- 611
end -- 595
function NarrativeRenderer.prototype.drawSubtitleStrip(self, uiDraw, uiInkDraw, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 614
	local cx = w * 0.5 -- 627
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 628
	local cy = (self.letterbox > 0.4 and 36 or 42) + touchLift + safe.bottom * 0.5 -- 629
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 629
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 633
		local capY = cy + 44 -- 634
		drawSilkVeil( -- 635
			uiDraw, -- 635
			art, -- 635
			"mute_sfx_veil", -- 635
			cx, -- 635
			capY, -- 635
			172, -- 635
			26, -- 635
			PALETTE.inkWarm, -- 635
			0.76 * capAlpha, -- 635
			0 -- 635
		) -- 635
		texts:put( -- 636
			"xs", -- 636
			self.muteCaption, -- 636
			cx, -- 636
			capY, -- 636
			toColor(PALETTE.amberCore), -- 636
			0.5, -- 636
			0.5, -- 636
			"Center", -- 636
			1.4, -- 636
			0.94 * capAlpha, -- 636
			0.08 -- 636
		) -- 636
	end -- 636
	local rawLine = self:composeNarrativeLine(p, assistHintsEnabled) -- 639
	if rawLine.text == "" then -- 639
		return -- 641
	end -- 641
	local line = { -- 643
		cue = rawLine.cue, -- 644
		text = assistHintsEnabled and getActiveTarget():adaptHintSentence(rawLine.text, inputMode, gamepadLayout) or rawLine.text, -- 645
		urgent = rawLine.urgent -- 646
	} -- 646
	local hasCue = line.cue ~= "" -- 648
	local textW = visualTextWidth(line.text, 18) -- 649
	local contentW = textW + (hasCue and 48 or 0) -- 650
	local stripW = math.min( -- 651
		w - 72 - safe.left - safe.right, -- 651
		math.max(540, contentW + 210) -- 651
	) -- 651
	local stripH = 54 -- 652
	drawSilkVeil( -- 655
		uiDraw, -- 655
		art, -- 655
		"sub_veil", -- 655
		cx, -- 655
		cy, -- 655
		stripW, -- 655
		stripH, -- 655
		line.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 655
		0.84, -- 655
		-1 -- 655
	) -- 655
	local railCol = line.urgent and PALETTE.rouge or PALETTE.silkDim -- 657
	drawHairline( -- 658
		uiInkDraw, -- 658
		art, -- 658
		"sub_top_line", -- 658
		cx, -- 658
		cy + 23, -- 658
		stripW * 0.72, -- 658
		railCol, -- 658
		line.urgent and 0.72 or 0.52, -- 658
		true, -- 658
		2 -- 658
	) -- 658
	if hasCue then -- 658
		local startX = cx - contentW * 0.5 -- 661
		local cueCol = line.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 662
		drawBlossomDot( -- 663
			uiInkDraw, -- 663
			art, -- 663
			"sub_cue_dot", -- 663
			startX + 6, -- 663
			cy - 1, -- 663
			10, -- 663
			cueCol, -- 663
			0.94, -- 663
			4 -- 663
		) -- 663
		texts:put( -- 664
			"xs", -- 664
			line.cue, -- 664
			startX + 24, -- 664
			cy - 1, -- 664
			toColor(line.urgent and PALETTE.crimsonCore or cueCol), -- 664
			0.5, -- 664
			0.5, -- 664
			"Center", -- 664
			0, -- 664
			0.96, -- 664
			0.08 -- 664
		) -- 664
		uiInkDraw:drawSegment( -- 665
			Vec2(startX + 38, cy - 8), -- 665
			Vec2(startX + 38, cy + 6), -- 665
			0.75, -- 665
			toColor(PALETTE.silkDim, 115) -- 665
		) -- 665
		texts:put( -- 666
			"sm", -- 666
			line.text, -- 666
			startX + 48, -- 666
			cy - 1, -- 666
			toColor(line.urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 666
			0, -- 666
			0.5, -- 666
			"Left", -- 666
			0.9, -- 666
			0.98, -- 666
			0.08 -- 666
		) -- 666
	else -- 666
		texts:put( -- 668
			"sm", -- 668
			line.text, -- 668
			cx, -- 668
			cy - 1, -- 668
			toColor(PALETTE.textBright), -- 668
			0.5, -- 668
			0.5, -- 668
			"Center", -- 668
			1, -- 668
			0.98, -- 668
			0.08 -- 668
		) -- 668
	end -- 668
end -- 614
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 673
	local key = p.room.key -- 674
	local theme = themeOf(key) -- 675
	if key == "gate" and p.phase == "gate-count" then -- 675
		if p.countTick >= GATE_COUNT_END then -- 675
			return {cue = "", text = "……二十了。我往北去了。", urgent = false} -- 679
		end -- 679
		return {cue = "", text = "铁门合拢了。她在门外安静地数着数，等里面的人出来……", urgent = false} -- 685
	end -- 685
	if not assistHintsEnabled then -- 685
		if self.activeLine ~= nil then -- 685
			local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 691
			local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 694
			return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 696
		end -- 696
		if key == "prologue" and p.phase == "prologue-give" then -- 696
			return {cue = "", text = "他把纸条仔细塞进指南针皮套里，递到她手里。", urgent = false} -- 699
		end -- 699
		if key == "checkpoint" and p.escort.state == "calming" then -- 699
			return {cue = "", text = "咚、咚。敲两下 —— 这是只属于两个人的暗号。", urgent = false} -- 702
		end -- 702
		if key == "tower" then -- 702
			if p.phase == "tower-knock" then -- 702
				return {cue = "", text = "咚、咚。她照着他教过的节奏，敲响了北塔的门。", urgent = false} -- 706
			end -- 706
			if p.phase == "tower-given" then -- 706
				return {cue = "", text = "门开了。提灯的守卫接过指南针与纸条，翻开了登记簿最后一页。", urgent = false} -- 709
			end -- 709
		end -- 709
		if p.flash ~= "" and p.flashT > 0 and p.flash ~= "翻滚结束" then -- 709
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 714
			if cleanFlash ~= "" then -- 714
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 716
				local text = cleanFlash -- 717
				local cue = isDanger and "危" or (p.childMode and "潜" or "战") -- 718
				if key == "tower" or key == "prologue" then -- 718
					cue = "" -- 720
				end -- 720
				if text == "命中" then -- 720
					text = "倭寇击倒" -- 723
				elseif text == "打空" then -- 723
					text = "铅丸偏离或被掩体阻挡" -- 725
				elseif text == "翻滚" then -- 725
					text = "伏身滑铲" -- 727
				end -- 727
				return {cue = cue, text = text, urgent = isDanger} -- 729
			end -- 729
		end -- 729
		return {cue = "", text = "", urgent = false} -- 732
	end -- 732
	if key == "gate" and p.phase == "gate-hold" then -- 732
		local threatened = false -- 736
		local hasAliveEnemy = false -- 737
		local i = 0 -- 738
		do -- 738
			i = 0 -- 739
			while i < #p.enemies do -- 739
				if p.enemies[i + 1].alive then -- 739
					hasAliveEnemy = true -- 741
					if p.enemies[i + 1].warnT > 0 then -- 741
						threatened = true -- 743
					end -- 743
				end -- 743
				i = i + 1 -- 739
			end -- 739
		end -- 739
		if threatened then -- 739
			return {cue = "警", text = "倭寇举铳瞄准 —— 贴住街垒按住 [SHIFT] 挡下，或左键先手击倒", urgent = true} -- 748
		end -- 748
		if p.coverHug then -- 748
			if hasAliveEnemy and not p.coverBlocking then -- 748
				return {cue = "警", text = "此侧背向来敌，无法挡弹 —— 贴靠街垒左侧按住 [SHIFT]", urgent = true} -- 752
			end -- 752
			return {cue = "掩", text = "已贴靠掩体。左键发射火铳压制来敌，守满四十五秒", urgent = false} -- 754
		end -- 754
		return {cue = "守", text = "靠近街垒按住 [SHIFT] 贴掩体，左键发铳守住城门", urgent = false} -- 756
	end -- 756
	if key == "gate" and p.phase == "gate-count" then -- 756
		if p.countTick >= GATE_COUNT_END then -- 756
			return {cue = "", text = "……二十了。我往北去了。", urgent = false} -- 761
		end -- 761
		return {cue = "", text = "铁门合拢了。她在门外安静地数着数，等里面的人出来……", urgent = false} -- 767
	end -- 767
	if self.activeLine ~= nil then -- 767
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 771
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 774
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 776
	end -- 776
	if p.flash ~= "" and p.flashT > 0 and p.flash ~= "翻滚结束" then -- 776
		local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 780
		local text = p.flash -- 781
		local cue = isDanger and "危" or (p.childMode and "潜" or "战") -- 782
		if key == "tower" or key == "prologue" then -- 782
			cue = "" -- 784
		end -- 784
		if text == "命中" then -- 784
			text = "倭寇击倒 —— 继续推进并留意掩体" -- 787
		elseif text == "打空" then -- 787
			text = "铅丸偏离或被掩体阻挡" -- 789
		elseif text == "翻滚" then -- 789
			text = "伏身滑铲" -- 791
		end -- 791
		return {cue = cue, text = text, urgent = isDanger} -- 793
	end -- 793
	if key == "prologue" then -- 793
		if p.phase == "prologue-wait" then -- 793
			return {cue = "", text = "按住 [W] 向里走，绕过石柱和倒柜，再用 [S] 靠近小满", urgent = false} -- 798
		end -- 798
		if p.phase == "prologue-give" then -- 798
			return {cue = "", text = "他把纸条仔细塞进指南针皮套里，递到她手里。", urgent = false} -- 801
		end -- 801
		return {cue = "", text = "带小满往右，从两根门柱之间穿过", urgent = false} -- 803
	end -- 803
	if key == "street" then -- 803
		local alive = 0 -- 807
		local i = 0 -- 808
		do -- 808
			i = 0 -- 809
			while i < #p.enemies do -- 809
				if p.enemies[i + 1].alive then -- 809
					alive = alive + 1 -- 810
				end -- 810
				i = i + 1 -- 809
			end -- 809
		end -- 809
		if alive > 0 then -- 809
			return {cue = "战", text = "前方有倭寇。鼠标瞄准，左键发射火铳，按 [W/S] 绕开柜台", urgent = false} -- 813
		end -- 813
		return {cue = "", text = "带小满穿过右侧门洞，进入检查站", urgent = false} -- 815
	end -- 815
	if key == "checkpoint" then -- 815
		if p.escort.state == "frozen" then -- 815
			return {cue = "危", text = "铳声吓住了小满，她蹲在原地不走了 —— 走近按 [E] 敲两下安抚她", urgent = true} -- 820
		end -- 820
		if p.escort.state == "calming" then -- 820
			return {cue = "", text = "咚、咚。敲两下 —— 这是只属于两个人的暗号。", urgent = false} -- 823
		end -- 823
		if not p.cartDocked then -- 823
			return {cue = "机", text = "清障并护送小满穿过检查站，按住 [E]+[D] 把红布板车推入装卸窝", urgent = false} -- 826
		end -- 826
		return {cue = "归", text = "车轮落窝了。带小满从右侧门洞出去", urgent = false} -- 828
	end -- 828
	if key == "gate" then -- 828
		if p.phase == "gate-idle" then -- 828
			return {cue = p.gateNeedConfirm and "警" or "", text = p.gateNeedConfirm and "倒地后已退回绞盘。按 [E] 确认重新就位，再守四十五秒" or "小满正走向门洞等待点。走到左侧绞盘就位，守住最后四十五秒", urgent = p.gateNeedConfirm} -- 833
		end -- 833
		if p.phase == "gate-send" then -- 833
			return {cue = "", text = "四十五秒守满了。走到右侧城门边，按 [E] 把小满送出城去", urgent = false} -- 840
		end -- 840
		return {cue = "", text = "她迈出了第一步。沿着门外小道向前，离开这座沦陷的城", urgent = false} -- 842
	end -- 842
	if key == "outside" then -- 842
		if not p.cartDocked then -- 842
			return {cue = "", text = "上层装卸台停着那辆系着红布的板车。按住 [E]+[D] 拉入空窝，让开下层拱洞", urgent = false} -- 847
		end -- 847
		if p.checkpoint < p.room.arch.x1 then -- 847
			return {cue = "潜", text = "沿左侧石阶下到地面，按住 [CTRL] 蹲伏穿过矮拱洞", urgent = false} -- 850
		end -- 850
		return {cue = "", text = "穿过矮拱，沿墙根小路向北塔灯火前行", urgent = false} -- 852
	end -- 852
	if key == "village" then -- 852
		if p.scavChase then -- 852
			return {cue = "危", text = "拾荒者追上来了！按住 [CTRL] 钻进桌底甩开视线", urgent = true} -- 857
		end -- 857
		if p.passed then -- 857
			return {cue = "", text = "越过了第一院。继续向右，走进通往北塔的森林", urgent = false} -- 860
		end -- 860
		if p.hasBottle then -- 860
			return {cue = "诱", text = "按住 [F] 瞄准右侧砖地，松开投瓶 —— 引开拾荒者后按 [CTRL] 钻过桌下", urgent = false} -- 863
		end -- 863
		if p.bottleFly ~= nil then -- 863
			return {cue = "潜", text = "瓶子正落向砖地，屏息等拾荒者被声响引开", urgent = false} -- 866
		end -- 866
		if p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 866
			return {cue = "潜", text = "拾荒者循声走开了 —— 趁隙按住 [CTRL] 钻过桌下", urgent = false} -- 869
		end -- 869
		return {cue = "", text = "废村院里游荡着拾荒者。走到瓶架旁按 [E] 拾瓶，设法引开他", urgent = false} -- 871
	end -- 871
	if key == "forest" then -- 871
		if p.dogState == "chase" then -- 871
			return {cue = "危", text = "猎犬追上来了 —— 速按 [CTRL] 蹲进草丛匿迹！", urgent = true} -- 876
		end -- 876
		if p.dogState == "ear" then -- 876
			return {cue = "警", text = "猎犬竖起了耳朵 —— 立刻按住 [CTRL] 蹲下别出声！", urgent = true} -- 879
		end -- 879
		return {cue = "", text = "林间有猎犬巡逻。按住 [SHIFT] 轻步慢走或 [CTRL] 伏低，绕开猎犬抵达北塔", urgent = false} -- 881
	end -- 881
	if key == "tower" then -- 881
		if p.phase == "tower-wait" then -- 881
			return {cue = "", text = "北塔的灯终于近在眼前。走到门廊前，按 [E] 敲两下", urgent = false} -- 886
		end -- 886
		if p.phase == "tower-knock" then -- 886
			return {cue = "", text = "咚、咚。她照着他教过的节奏，敲响了北塔的门。", urgent = false} -- 889
		end -- 889
		if p.phase == "tower-given" then -- 889
			return {cue = "", text = "门开了。提灯的守卫接过指南针与纸条，翻开了登记簿最后一页。", urgent = false} -- 892
		end -- 892
		return {cue = "", text = "抵达北塔。按 [E] 重新开始一段新的守望，或按 [ESC] 打开菜单", urgent = false} -- 894
	end -- 894
	return {cue = "", text = theme.introWhisper, urgent = false} -- 897
end -- 673
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 900
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 909
	local countNum = gateCountAtTick(p.countTick) -- 910
	uiDraw:drawRect( -- 911
		Rect(0, 0, w, h), -- 911
		Color( -- 911
			7, -- 911
			9, -- 911
			15, -- 911
			math.floor(78 + frac * 116 + 0.5) -- 911
		) -- 911
	) -- 911
	local cy = h * 0.56 -- 913
	art:tryPlace( -- 914
		"ink_petal_mist", -- 914
		"gate_count_mist", -- 914
		w * 0.5, -- 914
		cy, -- 914
		290, -- 914
		220, -- 914
		{ -- 914
			color = toColor(PALETTE.inkMist), -- 915
			opacity = 0.34 + frac * 0.2, -- 915
			layer = 0 -- 915
		} -- 915
	) -- 915
	drawMistCurve( -- 917
		art, -- 917
		"gate_count_wisp", -- 917
		w * 0.5, -- 917
		cy - 8, -- 917
		420, -- 917
		76, -- 917
		PALETTE.jadeMist, -- 917
		0.22, -- 917
		0 -- 917
	) -- 917
	local numZh = toChineseUpper(countNum) -- 919
	texts:put( -- 920
		"title", -- 920
		numZh, -- 920
		w * 0.5, -- 920
		cy + 8, -- 920
		toColor(PALETTE.textBright), -- 920
		0.5, -- 920
		0.5, -- 920
		"Center", -- 920
		12, -- 920
		0.42 + frac * 0.56, -- 920
		0.1 -- 920
	) -- 920
	drawHairline( -- 921
		uiInkDraw, -- 921
		art, -- 921
		"gate_count_div", -- 921
		w * 0.5, -- 921
		cy - 34, -- 921
		240, -- 921
		PALETTE.silkDim, -- 921
		0.62, -- 921
		true, -- 921
		2 -- 921
	) -- 921
	texts:put( -- 922
		"sm", -- 922
		"城外静候 · 默数至二十", -- 922
		w * 0.5, -- 922
		cy - 58, -- 922
		toColor(PALETTE.textMid), -- 922
		0.5, -- 922
		0.5, -- 922
		"Center", -- 922
		3.4, -- 922
		0.84, -- 922
		0.08 -- 922
	) -- 922
end -- 900
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 932
	local cardW = 588 -- 945
	local cardH = 382 -- 946
	local cx = (w - cardW) * 0.5 -- 947
	local cy = (h - cardH) * 0.5 + 10 -- 948
	local midX = w * 0.5 -- 949
	local midY = cy + cardH * 0.5 -- 950
	uiDraw:drawRect( -- 953
		Rect(0, 0, w, h), -- 953
		Color(7, 9, 15, 174) -- 953
	) -- 953
	art:tryPlace( -- 954
		"ink_frame_mask", -- 954
		"reg_shadow", -- 954
		midX, -- 954
		midY - 6, -- 954
		cardW + 58, -- 954
		cardH + 50, -- 954
		{ -- 954
			color = toColor(PALETTE.voidDark), -- 955
			opacity = 0.82, -- 955
			layer = -1 -- 955
		} -- 955
	) -- 955
	if not art:tryPlace( -- 955
		"ink_song_paper", -- 959
		"registry_song_paper", -- 959
		midX, -- 959
		midY, -- 959
		cardW, -- 959
		cardH, -- 959
		{opacity = 0.98, layer = 1} -- 959
	) then -- 959
		uiDraw:drawRect( -- 960
			Rect(cx, cy, cardW, cardH), -- 960
			toColor(PALETTE.xuanPaper, 246), -- 960
			1, -- 960
			toColor(PALETTE.silkDim, 180) -- 960
		) -- 960
	end -- 960
	fillRadialGlow( -- 962
		uiGlow, -- 962
		midX, -- 962
		midY + 46, -- 962
		240, -- 962
		130, -- 962
		Color(235, 224, 202, 14), -- 962
		Color(235, 224, 202, 0), -- 962
		14 -- 962
	) -- 962
	local padX = 46 -- 965
	local padY = 36 -- 966
	local inX = cx + padX -- 967
	local inY = cy + padY -- 968
	local inW = cardW - padX * 2 -- 969
	local inH = cardH - padY * 2 -- 970
	local redSilk = toColor(PALETTE.rouge, 118) -- 971
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 972
	uiInkDraw:drawRect( -- 974
		Rect(inX, inY, inW, inH), -- 974
		Color(0, 0, 0, 0), -- 974
		0.9, -- 974
		redSilk -- 974
	) -- 974
	uiInkDraw:drawRect( -- 975
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 975
		Color(0, 0, 0, 0), -- 975
		0.55, -- 975
		redSilkFaint -- 975
	) -- 975
	local headY = inY + inH - 28 -- 978
	texts:put( -- 979
		"md", -- 979
		"北塔入塔登记簿 · 末页", -- 979
		inX + 20, -- 979
		headY, -- 979
		toColor(PALETTE.xuanInk), -- 979
		0, -- 979
		0.5, -- 979
		"Left", -- 979
		2.4, -- 979
		0.94, -- 979
		0 -- 979
	) -- 979
	texts:put( -- 980
		"xs", -- 980
		"守望行记", -- 980
		inX + inW - 20, -- 980
		headY, -- 980
		toColor(PALETTE.xuanInkSub), -- 980
		1, -- 980
		0.5, -- 980
		"Right", -- 980
		2, -- 980
		0.78, -- 980
		0 -- 980
	) -- 980
	uiInkDraw:drawSegment( -- 981
		Vec2(inX + 14, headY - 22), -- 981
		Vec2(inX + inW - 14, headY - 22), -- 981
		0.85, -- 981
		redSilk -- 981
	) -- 981
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 984
	local row1Y = headY - 56 -- 985
	texts:put( -- 986
		"sm", -- 986
		"肆拾壹   小满 · 持黄铜指南针与纸条 · 已入塔", -- 986
		inX + 20, -- 986
		row1Y, -- 986
		toColor(PALETTE.xuanInk), -- 986
		0, -- 986
		0.5, -- 986
		"Left", -- 986
		0.8, -- 986
		0.94, -- 986
		0 -- 986
	) -- 986
	texts:put( -- 987
		"xs", -- 988
		reunion and "附注：兄妹并肩抵塔；怀铜针、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 989
		inX + 20, -- 990
		row1Y - 28, -- 991
		toColor(PALETTE.xuanInkSub), -- 992
		0, -- 993
		0.5, -- 994
		"Left", -- 995
		0.6, -- 996
		0.88, -- 997
		0 -- 998
	) -- 998
	uiInkDraw:drawSegment( -- 1000
		Vec2(inX + 16, row1Y - 48), -- 1000
		Vec2(inX + inW - 16, row1Y - 48), -- 1000
		0.65, -- 1000
		redSilkFaint -- 1000
	) -- 1000
	local blankY = row1Y - 80 -- 1003
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 1004
	if reunion then -- 1004
		texts:put( -- 1006
			"sm", -- 1006
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 1006
			inX + 20, -- 1006
			blankY, -- 1006
			toColor(PALETTE.xuanInk), -- 1006
			0, -- 1006
			0.5, -- 1006
			"Left", -- 1006
			0.8, -- 1006
			0.94, -- 1006
			0 -- 1006
		) -- 1006
		texts:put( -- 1007
			"xs", -- 1007
			"附注：门内断后脱身，同抵北塔值夜室。", -- 1007
			inX + 20, -- 1007
			blankY - 26, -- 1007
			toColor(PALETTE.xuanInkSub), -- 1007
			0, -- 1007
			0.5, -- 1007
			"Left", -- 1007
			0.6, -- 1007
			0.86, -- 1007
			0 -- 1007
		) -- 1007
	else -- 1007
		texts:put( -- 1009
			"sm", -- 1009
			"肆拾贰", -- 1009
			inX + 20, -- 1009
			blankY, -- 1009
			toColor(PALETTE.rouge), -- 1009
			0, -- 1009
			0.5, -- 1009
			"Left", -- 1009
			1, -- 1009
			0.92, -- 1009
			0 -- 1009
		) -- 1009
		uiInkDraw:drawSegment( -- 1010
			Vec2(inX + 94, blankY - 7), -- 1010
			Vec2(inX + inW - 116, blankY - 7), -- 1010
			0.95, -- 1010
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 1010
		) -- 1010
		texts:put( -- 1011
			"xs", -- 1011
			"（空行留待）", -- 1011
			inX + inW - 104, -- 1011
			blankY, -- 1011
			toColor(PALETTE.xuanInkSub), -- 1011
			0, -- 1011
			0.5, -- 1011
			"Left", -- 1011
			1, -- 1011
			0.82 * pulse, -- 1011
			0 -- 1011
		) -- 1011
	end -- 1011
	if p.phase == "tower-end" then -- 1011
		local signY = inY + 46 -- 1016
		texts:put( -- 1017
			"banner", -- 1017
			"向西守望", -- 1017
			midX - 18, -- 1017
			signY, -- 1017
			toColor(PALETTE.xuanInk), -- 1017
			0.5, -- 1017
			0.5, -- 1017
			"Center", -- 1017
			6.5, -- 1017
			0.92, -- 1017
			0 -- 1017
		) -- 1017
		drawLoneSeal( -- 1018
			uiInkDraw, -- 1018
			art, -- 1018
			texts, -- 1018
			"reg_lone_seal", -- 1018
			midX + 86, -- 1018
			signY, -- 1018
			22, -- 1018
			42, -- 1018
			"守", -- 1018
			"望", -- 1018
			PALETTE.sealRed, -- 1018
			PALETTE.sealText, -- 1018
			0.92, -- 1018
			4 -- 1018
		) -- 1018
		drawSilkVeil( -- 1020
			uiDraw, -- 1020
			art, -- 1020
			"reg_hint_veil", -- 1020
			midX, -- 1020
			cy - 28, -- 1020
			360, -- 1020
			32, -- 1020
			PALETTE.inkWash, -- 1020
			0.72, -- 1020
			0 -- 1020
		) -- 1020
		local rawEndHint = assistHintsEnabled and "按 E 再次启程     ·     Esc 暂歇" or "Esc 暂歇" -- 1021
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 1022
		texts:put( -- 1023
			"xs", -- 1023
			endHint, -- 1023
			midX, -- 1023
			cy - 28, -- 1023
			toColor(PALETTE.textMid), -- 1023
			0.5, -- 1023
			0.5, -- 1023
			"Center", -- 1023
			1.6, -- 1023
			0.92, -- 1023
			0.08 -- 1023
		) -- 1023
	end -- 1023
end -- 932
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h) -- 1027
	local theme = themeOf(roomKey) -- 1036
	local t = self.bannerT / self.bannerMax -- 1037
	local alpha = 1 -- 1038
	if t > 0.82 then -- 1038
		alpha = (1 - t) / 0.18 -- 1040
	elseif t < 0.28 then -- 1040
		alpha = t / 0.28 -- 1042
	end -- 1042
	local cx = w * 0.5 -- 1044
	local cy = h * 0.77 -- 1045
	local spread = math.min(1, alpha * 1.15) -- 1046
	drawSilkVeil( -- 1049
		uiDraw, -- 1049
		art, -- 1049
		"banner_veil", -- 1049
		cx, -- 1049
		cy - 2, -- 1049
		480 * spread + 100, -- 1049
		92, -- 1049
		PALETTE.inkWash, -- 1049
		0.76 * alpha, -- 1049
		-1 -- 1049
	) -- 1049
	drawMistCurve( -- 1050
		art, -- 1050
		"banner_mist", -- 1050
		cx, -- 1050
		cy + 4, -- 1050
		460 * spread, -- 1050
		72, -- 1050
		theme.accent, -- 1050
		0.28 * alpha, -- 1050
		0 -- 1050
	) -- 1050
	drawHairline( -- 1051
		uiInkDraw, -- 1051
		art, -- 1051
		"banner_line", -- 1051
		cx, -- 1051
		cy - 16, -- 1051
		320 * spread, -- 1051
		PALETTE.silkLine, -- 1051
		0.64 * alpha, -- 1051
		false, -- 1051
		2 -- 1051
	) -- 1051
	local sep = " · " -- 1054
	local idx = (string.find(theme.titleZh, sep, nil, true) or 0) - 1 -- 1055
	local dotCol = roomKey == "gate" and PALETTE.rouge or PALETTE.silkLine -- 1056
	if theme.backdropKey ~= nil then -- 1056
		texts:put( -- 1058
			"lg", -- 1058
			theme.titleZh, -- 1058
			cx, -- 1058
			cy + 14, -- 1058
			toColor(PALETTE.textBright), -- 1058
			0.5, -- 1059
			0.5, -- 1059
			"Center", -- 1059
			1, -- 1059
			alpha, -- 1059
			0.1 -- 1059
		) -- 1059
	elseif idx > 0 then -- 1059
		local leftPart = __TS__StringSlice(theme.titleZh, 0, idx) -- 1061
		local rightPart = __TS__StringSlice(theme.titleZh, idx + #sep) -- 1062
		local lw = visualTextWidth(leftPart, 42) -- 1063
		local rw = visualTextWidth(rightPart, 42) -- 1064
		local dotGap = 28 -- 1065
		local totalW = lw + rw + dotGap -- 1066
		local leftEdge = cx - totalW * 0.5 -- 1067
		local dotX = leftEdge + lw + dotGap * 0.5 -- 1068
		texts:put( -- 1070
			"banner", -- 1070
			leftPart, -- 1070
			leftEdge, -- 1070
			cy + 14, -- 1070
			toColor(PALETTE.textBright), -- 1070
			0, -- 1070
			0.5, -- 1070
			"Left", -- 1070
			2, -- 1070
			alpha, -- 1070
			0.1 -- 1070
		) -- 1070
		drawBlossomDot( -- 1071
			uiInkDraw, -- 1071
			art, -- 1071
			"banner_mid_dot", -- 1071
			dotX, -- 1071
			cy + 12, -- 1071
			11, -- 1071
			dotCol, -- 1071
			0.92 * alpha, -- 1071
			4 -- 1071
		) -- 1071
		texts:put( -- 1072
			"banner", -- 1072
			rightPart, -- 1072
			dotX + dotGap * 0.5, -- 1072
			cy + 14, -- 1072
			toColor(PALETTE.textBright), -- 1072
			0, -- 1072
			0.5, -- 1072
			"Left", -- 1072
			2, -- 1072
			alpha, -- 1072
			0.1 -- 1072
		) -- 1072
	else -- 1072
		texts:put( -- 1074
			"banner", -- 1074
			theme.titleZh, -- 1074
			cx, -- 1074
			cy + 14, -- 1074
			toColor(PALETTE.textBright), -- 1074
			0.5, -- 1074
			0.5, -- 1074
			"Center", -- 1074
			3, -- 1074
			alpha, -- 1074
			0.1 -- 1074
		) -- 1074
	end -- 1074
	texts:put( -- 1076
		"xs", -- 1076
		(theme.actCode .. "  ·  ") .. theme.volumeTagZh, -- 1076
		cx, -- 1076
		cy - 34, -- 1076
		toColor(PALETTE.textMid), -- 1076
		0.5, -- 1076
		0.5, -- 1076
		"Center", -- 1076
		2.2, -- 1076
		0.82 * alpha, -- 1076
		0.08 -- 1076
	) -- 1076
end -- 1027
return ____exports -- 1027