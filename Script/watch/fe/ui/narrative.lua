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
		local gateOpen = (____opt_5 and ____opt_5.broken) == true -- 233
		if not gateOpen and px >= ox + 440 and px <= ox + 700 then -- 233
			self:triggerOnce("s2_hint_board", {"D05"}) -- 235
		end -- 235
		if gateOpen and not self.lastS2BoardOpen then -- 235
			self:showMuteCaption("boardDrop", 2) -- 238
			self:triggerOnce("s2_board_drop", {"D42"}, true) -- 239
		end -- 239
		if interactPressed and (discovery and discovery.ready) then -- 239
			if discovery.id == "opt_shadowdisc" then -- 239
				p:turnShadowDisc() -- 245
			end -- 245
			self:triggerOnce(discovery.id, discovery.lines, true) -- 247
		end -- 247
		self.lastS2BoardOpen = gateOpen -- 249
		return -- 250
	end -- 250
	if key == "s3-archway" then -- 250
		if px >= ox + 660 and p.partner.alive and math.abs(p.partner.x - px) <= 150 then -- 250
			self:triggerOnce("s3_rejoin", {"D06"}) -- 255
		end -- 255
		return -- 257
	end -- 257
	if key == "c1-yard" then -- 257
		if px >= ox + 220 and px <= ox + 640 then -- 257
			self:triggerOnce("c1_enter", {"C1A", "C1B"}) -- 262
		end -- 262
		local latchRaised = p.run.c1Latch == true -- 264
		if latchRaised and not self.lastC1LatchRaised then -- 264
			self:showMuteCaption("latchOpen", 2) -- 266
			self:triggerOnce("c1_latch", {"C1C"}, true) -- 267
		end -- 267
		self.lastC1LatchRaised = latchRaised -- 269
		return -- 270
	end -- 270
	if key == "c2-granary" then -- 270
		if not p.cartDocked and px >= ox + 260 then -- 270
			self:triggerOnce("c2_groove", {"D07", "D43"}) -- 275
		end -- 275
		if p.cartDocked and not self.lastCartDocked then -- 275
			self:showMuteCaption("latchOpen", 2) -- 278
			self:triggerOnce("c2_docked", {"D08"}, true) -- 279
		end -- 279
		self.lastCartDocked = p.cartDocked -- 281
		return -- 282
	end -- 282
	if key == "gate" then -- 282
		if p.phase == "gate-idle" then -- 282
			self:triggerOnce("g1_winch", { -- 287
				"D09", -- 287
				"D44", -- 287
				"D45", -- 287
				"D59", -- 287
				"D60" -- 287
			}) -- 287
		elseif p.phase == "gate-hold" then -- 287
			if self.activeLine ~= nil then -- 287
				self.activeLine = nil -- 291
				self.activeLineT = 0 -- 292
				self.queuedLines = {} -- 293
			end -- 293
		elseif p.phase == "gate-send" then -- 293
			self:triggerOnce("g3_farewell", { -- 296
				"D10", -- 296
				"D25", -- 296
				"D26", -- 296
				"D61", -- 296
				"D62", -- 296
				"D46", -- 296
				"D47", -- 296
				"D12" -- 296
			}, true) -- 296
		elseif p.phase == "gate-farewell" or p.phase == "gate-count" then -- 296
			if self.activeLine ~= nil then -- 296
				self.activeLine = nil -- 300
				self.activeLineT = 0 -- 301
				self.queuedLines = {} -- 302
			end -- 302
		elseif p.phase == "gate-wait" then -- 302
			self:triggerOnce("g4_reunion_call", {"D48", "D49", "D50"}, true) -- 305
		elseif p.phase == "gate-hand" then -- 305
			if self.activeLine ~= nil then -- 305
				self.activeLine = nil -- 308
				self.activeLineT = 0 -- 309
				self.queuedLines = {} -- 310
			end -- 310
		end -- 310
		return -- 313
	end -- 313
	if key == "gatepath" then -- 313
		self:triggerOnce("g06_north", {"G06A", "G06B", "D51", "D52"}) -- 317
		return -- 318
	end -- 318
	if key == "escort1" then -- 318
		if px >= ox + 170 and px <= ox + 460 then -- 318
			self:triggerOnce("e1_start", {"E1A", "E1B"}) -- 324
		end -- 324
		return -- 326
	end -- 326
	if key == "escort2" then -- 326
		if px >= ox + 220 and px <= ox + 520 then -- 326
			self:triggerOnce("e2_granary", {"E2A", "E2B"}) -- 331
		end -- 331
		return -- 333
	end -- 333
	if key == "escort3" then -- 333
		if px >= ox + 440 and px <= ox + 710 then -- 333
			self:triggerOnce("e3_bench_rest", {"E3A", "E3B"}) -- 338
		end -- 338
		if events ~= nil and events.benchCrafted then -- 338
			self:triggerOnce("e3_bench_crafted", {"E3C"}, true) -- 341
		end -- 341
		return -- 343
	end -- 343
	if key == "escort4" then -- 343
		if px >= ox + 190 and px <= ox + 460 then -- 343
			self:triggerOnce("e4_cliff", {"E4A", "E4B"}) -- 348
		end -- 348
		return -- 350
	end -- 350
	if key == "escort5" then -- 350
		if px >= ox + 180 and px <= ox + 420 then -- 350
			self:triggerOnce("e5_dawn", {"E5A", "E5B"}) -- 355
		end -- 355
		return -- 357
	end -- 357
	if key == "outside" then -- 357
		if px >= ox + 760 and px <= ox + 1020 then -- 357
			self:triggerOnce("o3_salt_wind", {"O3_WIND"}) -- 363
		end -- 363
		if interactPressed and (discovery and discovery.ready) then -- 363
			self:triggerOnce(discovery.id, discovery.lines, true) -- 366
		end -- 366
		return -- 368
	end -- 368
	if key == "village" then -- 368
		if p.passed and px >= ox + 550 and px <= ox + 690 then -- 368
			self:triggerOnce("v3_grate_ask", {"D27"}) -- 374
			if interactPressed and (discovery and discovery.ready) and self.triggeredBeats.v3_grate_ask then -- 374
				self:triggerOnce(discovery.id, discovery.lines, true) -- 376
			end -- 376
		end -- 376
		return -- 379
	end -- 379
	if key == "forest" then -- 379
		local waterBeat = events ~= nil and __TS__ArraySome( -- 384
			events.storyBeats, -- 384
			function(____, b) return b.beat == "water_lantern" end -- 384
		) -- 384
		if waterBeat or px >= ox + 1190 then -- 384
			self:triggerOnce("f4_creek_lamp", {"F4_CREEK"}) -- 386
		end -- 386
		if interactPressed and (discovery and discovery.ready) then -- 386
			self:triggerOnce(discovery.id, discovery.lines, true) -- 389
		end -- 389
		return -- 391
	end -- 391
	if key == "tower" then -- 391
		if interactPressed and (discovery and discovery.ready) then -- 391
			self:triggerOnce(discovery.id, discovery.lines, true) -- 397
		elseif p.phase == "tower-enter" then -- 397
			self:triggerOnce("t2_knock", {"D14", "D15"}, true) -- 400
		elseif p.phase == "tower-desk" then -- 400
			if p.storyRoute == "soldier" then -- 400
				self:triggerOnce("t3_soldier_talk", { -- 403
					"D53", -- 403
					"D54", -- 403
					"D16", -- 403
					"D17", -- 403
					"D63", -- 403
					"D64" -- 403
				}) -- 403
			else -- 403
				self:triggerOnce("t3_child_talk", { -- 405
					"D16", -- 405
					"D17", -- 405
					"D63", -- 405
					"D64", -- 405
					"D18", -- 405
					"D19" -- 405
				}) -- 405
			end -- 405
		elseif p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 then -- 405
			self:triggerOnce("t3_reunion_end", {"D55", "D56", "D65"}, true) -- 409
		end -- 409
	end -- 409
end -- 127
function NarrativeRenderer.prototype.update(self, dt, p, events, interactPressed) -- 414
	if interactPressed == nil then -- 414
		interactPressed = false -- 414
	end -- 414
	self.time = self.time + dt -- 415
	if self.lastRoomKey ~= p.room.key then -- 415
		self:onEnterRoom(p.room.key) -- 417
	end -- 417
	if self.muteCaptionT > 0 then -- 417
		self.muteCaptionT = math.max(0, self.muteCaptionT - dt) -- 420
	end -- 420
	if self.activeLine ~= nil then -- 420
		self.activeLineT = self.activeLineT - dt -- 423
		if self.activeLineT <= 0 then -- 423
			local next = table.remove(self.queuedLines, 1) -- 425
			self.activeLine = next -- 426
			self.activeLineT = next ~= nil and next.duration or 0 -- 427
		end -- 427
	end -- 427
	self:stepScriptedBeats(p, events, interactPressed) -- 430
	local wantCinema = p.room.key == "prologue" and p.phase == "prologue-give" or p.room.key == "gate" and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or p.reloadOpen or (p.room.key == "tower" or p.room.key == "museum") and p.phase ~= "tower-wait" -- 432
	local target = wantCinema and 1 or 0 -- 437
	self.letterbox = self.letterbox + (target - self.letterbox) * math.min(1, dt * 4.5) -- 438
	if p.room.key == "tower" and p.phase ~= "tower-wait" then -- 438
		self.bannerT = 0 -- 442
	end -- 442
	if self.bannerT > 0 then -- 442
		self.bannerT = math.max(0, self.bannerT - dt) -- 445
	end -- 445
	if self.wipeT > 0 then -- 445
		self.wipeT = math.max(0, self.wipeT - dt * 2.4) -- 448
	end -- 448
end -- 414
function NarrativeRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 452
	if assistHintsEnabled == nil then -- 452
		assistHintsEnabled = false -- 461
	end -- 461
	if inputMode == nil then -- 461
		inputMode = "kbm" -- 462
	end -- 462
	if gamepadLayout == nil then -- 462
		gamepadLayout = "xbox" -- 463
	end -- 463
	if safe == nil then -- 463
		safe = ZERO_SAFE_INSETS -- 464
	end -- 464
	if self.letterbox > 0.01 then -- 464
		local barH = math.floor(70 * self.letterbox + 0.5) -- 468
		uiDraw:drawRect( -- 469
			Rect(0, h - barH, w, barH), -- 469
			Color(8, 10, 16, 242) -- 469
		) -- 469
		uiDraw:drawRect( -- 470
			Rect(0, 0, w, barH), -- 470
			Color(8, 10, 16, 242) -- 470
		) -- 470
		uiInkDraw:drawSegment( -- 471
			Vec2(0, h - barH), -- 471
			Vec2(w, h - barH), -- 471
			0.7, -- 471
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 471
		) -- 471
		uiInkDraw:drawSegment( -- 472
			Vec2(0, barH), -- 472
			Vec2(w, barH), -- 472
			0.7, -- 472
			toColor(PALETTE.silkDim, 70 * self.letterbox) -- 472
		) -- 472
	end -- 472
	if p.room.key == "gate" and p.phase == "gate-count" then -- 472
		self:drawGateCountOverlay( -- 477
			uiDraw, -- 477
			uiInkDraw, -- 477
			art, -- 477
			texts, -- 477
			p, -- 477
			w, -- 477
			h -- 477
		) -- 477
	end -- 477
	local showRegistry = p.room.key == "tower" and (p.phase == "tower-end" or p.phase == "tower-given" and p.phaseTick >= 120) -- 481
	if showRegistry then -- 481
		self:drawTowerRegistryCard( -- 483
			uiDraw, -- 483
			uiInkDraw, -- 483
			uiGlow, -- 483
			art, -- 483
			texts, -- 483
			p, -- 483
			w, -- 483
			h, -- 483
			assistHintsEnabled, -- 483
			inputMode, -- 483
			gamepadLayout -- 483
		) -- 483
	end -- 483
	if not p.paused and not showRegistry then -- 483
		self:drawSubtitleStrip( -- 488
			uiDraw, -- 488
			uiInkDraw, -- 488
			art, -- 488
			texts, -- 488
			p, -- 488
			w, -- 488
			h, -- 488
			assistHintsEnabled, -- 488
			inputMode, -- 488
			gamepadLayout, -- 488
			safe -- 488
		) -- 488
	end -- 488
	if self.bannerT > 0 and not p.paused then -- 488
		self:drawAreaBanner( -- 493
			uiDraw, -- 493
			uiInkDraw, -- 493
			art, -- 493
			texts, -- 493
			p.room.key, -- 493
			w, -- 493
			h -- 493
		) -- 493
	end -- 493
	if self.wipeT > 0.01 then -- 493
		local k = math.min(1, self.wipeT * 1.15) -- 498
		local a = math.floor(255 * k * k + 0.5) -- 499
		uiDraw:drawRect( -- 500
			Rect(0, 0, w, h), -- 500
			Color(9, 11, 17, a) -- 500
		) -- 500
		art:tryPlace( -- 501
			"ink_petal_mist", -- 501
			"wipe_mist", -- 501
			w * 0.5, -- 501
			h * 0.5, -- 501
			w * 0.65, -- 501
			h * 0.65, -- 501
			{ -- 501
				color = toColor(PALETTE.inkMist), -- 502
				opacity = 0.2 * self.wipeT, -- 502
				layer = 5 -- 502
			} -- 502
		) -- 502
	end -- 502
end -- 452
function NarrativeRenderer.prototype.drawCutsceneDialogue(self, uiDraw, uiInkDraw, art, texts, p, w, h, safe) -- 512
	if safe == nil then -- 512
		safe = ZERO_SAFE_INSETS -- 520
	end -- 520
	if p.paused then -- 520
		return -- 523
	end -- 523
	local key = p.room.key -- 525
	local allowDialogue = key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide" or p.phase == "prologue-give") or key == "gate" and p.phase == "gate-wait" or key == "tower" and p.phase == "tower-end" and p.storyRoute == "soldier" and p.phaseTick >= 200 -- 526
	local cx = w * 0.5 -- 536
	local cy = (key == "gate" and p.phase == "gate-wait" and 68 or 42) + safe.bottom * 0.5 -- 537
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 537
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 540
		local capY = cy + 44 -- 541
		drawSilkVeil( -- 542
			uiDraw, -- 542
			art, -- 542
			"cut_mute_veil", -- 542
			cx, -- 542
			capY, -- 542
			172, -- 542
			26, -- 542
			PALETTE.inkWarm, -- 542
			0.76 * capAlpha, -- 542
			0 -- 542
		) -- 542
		texts:put( -- 543
			"xs", -- 543
			self.muteCaption, -- 543
			cx, -- 543
			capY, -- 543
			toColor(PALETTE.amberCore), -- 543
			0.5, -- 543
			0.5, -- 543
			"Center", -- 543
			1.4, -- 543
			0.94 * capAlpha, -- 543
			0.08 -- 543
		) -- 543
	end -- 543
	if not allowDialogue or self.activeLine == nil then -- 543
		return -- 547
	end -- 547
	local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 549
	local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 552
	local urgent = self.activeLine.urgent == true -- 554
	local hasCue = cue ~= "" -- 555
	local textW = visualTextWidth(spoken, 18) -- 556
	local contentW = textW + (hasCue and 48 or 0) -- 557
	local stripW = math.min( -- 558
		w - 72 - safe.left - safe.right, -- 558
		math.max(500, contentW + 180) -- 558
	) -- 558
	local stripH = 50 -- 559
	drawSilkVeil( -- 561
		uiDraw, -- 561
		art, -- 561
		"cut_sub_veil", -- 561
		cx, -- 561
		cy, -- 561
		stripW, -- 561
		stripH, -- 561
		urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 561
		0.86, -- 561
		2 -- 561
	) -- 561
	drawHairline( -- 562
		uiInkDraw, -- 562
		art, -- 562
		"cut_sub_top", -- 562
		cx, -- 562
		cy + 21, -- 562
		stripW * 0.72, -- 562
		urgent and PALETTE.rouge or PALETTE.silkDim, -- 562
		urgent and 0.72 or 0.52, -- 562
		true, -- 562
		3 -- 562
	) -- 562
	if hasCue then -- 562
		local startX = cx - contentW * 0.5 -- 564
		local cueCol = urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 565
		drawBlossomDot( -- 566
			uiInkDraw, -- 566
			art, -- 566
			"cut_cue_dot", -- 566
			startX + 6, -- 566
			cy - 1, -- 566
			10, -- 566
			cueCol, -- 566
			0.94, -- 566
			4 -- 566
		) -- 566
		texts:put( -- 567
			"xs", -- 567
			cue, -- 567
			startX + 24, -- 567
			cy - 1, -- 567
			toColor(urgent and PALETTE.crimsonCore or cueCol), -- 567
			0.5, -- 567
			0.5, -- 567
			"Center", -- 567
			0, -- 567
			0.96, -- 567
			0.08 -- 567
		) -- 567
		uiInkDraw:drawSegment( -- 568
			Vec2(startX + 38, cy - 8), -- 568
			Vec2(startX + 38, cy + 6), -- 568
			0.75, -- 568
			toColor(PALETTE.silkDim, 115) -- 568
		) -- 568
		texts:put( -- 569
			"sm", -- 569
			spoken, -- 569
			startX + 48, -- 569
			cy - 1, -- 569
			toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 569
			0, -- 569
			0.5, -- 569
			"Left", -- 569
			0.9, -- 569
			0.98, -- 569
			0.08 -- 569
		) -- 569
	else -- 569
		texts:put( -- 571
			"sm", -- 571
			spoken, -- 571
			cx, -- 571
			cy - 1, -- 571
			toColor(PALETTE.textBright), -- 571
			0.5, -- 571
			0.5, -- 571
			"Center", -- 571
			1, -- 571
			0.98, -- 571
			0.08 -- 571
		) -- 571
	end -- 571
end -- 512
function NarrativeRenderer.prototype.isKeyHintSegment(self, seg) -- 575
	return (string.find(seg, "按 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "点 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 E", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按住 F", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Shift", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 Ctrl", nil, true) or 0) - 1 >= 0 or (string.find(seg, "A/D", nil, true) or 0) - 1 >= 0 or (string.find(seg, "限时", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 再玩", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拉开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 敲", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 递", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 送", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 交", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 拿", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 开", nil, true) or 0) - 1 >= 0 or (string.find(seg, "E 选", nil, true) or 0) - 1 >= 0 or (string.find(seg, "按 1", nil, true) or 0) - 1 >= 0 -- 576
end -- 575
function NarrativeRenderer.prototype.stripKeyHintClause(self, fl) -- 598
	if not self:isKeyHintSegment(fl) then -- 598
		return fl -- 600
	end -- 600
	local parts = __TS__StringSplit(fl, " · ") -- 602
	if #parts <= 1 then -- 602
		return "" -- 604
	end -- 604
	local kept = {} -- 606
	local i = 0 -- 607
	do -- 607
		i = 0 -- 608
		while i < #parts do -- 608
			local seg = __TS__StringTrim(parts[i + 1]) -- 609
			if seg ~= "" and not self:isKeyHintSegment(seg) then -- 609
				kept[#kept + 1] = seg -- 611
			end -- 611
			i = i + 1 -- 608
		end -- 608
	end -- 608
	return table.concat(kept, " · ") -- 614
end -- 598
function NarrativeRenderer.prototype.drawSubtitleStrip(self, uiDraw, uiInkDraw, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 617
	local cx = w * 0.5 -- 630
	local touchLift = inputMode == "touch" and self.letterbox <= 0.4 and 22 or 0 -- 631
	local cy = (self.letterbox > 0.4 and 36 or 42) + touchLift + safe.bottom * 0.5 -- 632
	if self.muteCaptionT > 0 and self.muteCaption ~= "" then -- 632
		local capAlpha = math.min(1, self.muteCaptionT * 2.5) -- 636
		local capY = cy + 44 -- 637
		drawSilkVeil( -- 638
			uiDraw, -- 638
			art, -- 638
			"mute_sfx_veil", -- 638
			cx, -- 638
			capY, -- 638
			172, -- 638
			26, -- 638
			PALETTE.inkWarm, -- 638
			0.76 * capAlpha, -- 638
			0 -- 638
		) -- 638
		texts:put( -- 639
			"xs", -- 639
			self.muteCaption, -- 639
			cx, -- 639
			capY, -- 639
			toColor(PALETTE.amberCore), -- 639
			0.5, -- 639
			0.5, -- 639
			"Center", -- 639
			1.4, -- 639
			0.94 * capAlpha, -- 639
			0.08 -- 639
		) -- 639
	end -- 639
	local rawLine = self:composeNarrativeLine(p, assistHintsEnabled) -- 642
	if rawLine.text == "" then -- 642
		return -- 644
	end -- 644
	local line = { -- 646
		cue = rawLine.cue, -- 647
		text = assistHintsEnabled and getActiveTarget():adaptHintSentence(rawLine.text, inputMode, gamepadLayout) or rawLine.text, -- 648
		urgent = rawLine.urgent -- 649
	} -- 649
	local hasCue = line.cue ~= "" -- 651
	local textW = visualTextWidth(line.text, 18) -- 652
	local contentW = textW + (hasCue and 48 or 0) -- 653
	local stripW = math.min( -- 654
		w - 72 - safe.left - safe.right, -- 654
		math.max(540, contentW + 210) -- 654
	) -- 654
	local stripH = 54 -- 655
	drawSilkVeil( -- 658
		uiDraw, -- 658
		art, -- 658
		"sub_veil", -- 658
		cx, -- 658
		cy, -- 658
		stripW, -- 658
		stripH, -- 658
		line.urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 658
		0.84, -- 658
		-1 -- 658
	) -- 658
	local railCol = line.urgent and PALETTE.rouge or PALETTE.silkDim -- 660
	drawHairline( -- 661
		uiInkDraw, -- 661
		art, -- 661
		"sub_top_line", -- 661
		cx, -- 661
		cy + 23, -- 661
		stripW * 0.72, -- 661
		railCol, -- 661
		line.urgent and 0.72 or 0.52, -- 661
		true, -- 661
		2 -- 661
	) -- 661
	if hasCue then -- 661
		local startX = cx - contentW * 0.5 -- 664
		local cueCol = line.urgent and PALETTE.rouge or (p.childMode and PALETTE.amber or PALETTE.cyan) -- 665
		drawBlossomDot( -- 666
			uiInkDraw, -- 666
			art, -- 666
			"sub_cue_dot", -- 666
			startX + 6, -- 666
			cy - 1, -- 666
			10, -- 666
			cueCol, -- 666
			0.94, -- 666
			4 -- 666
		) -- 666
		texts:put( -- 667
			"xs", -- 667
			line.cue, -- 667
			startX + 24, -- 667
			cy - 1, -- 667
			toColor(line.urgent and PALETTE.crimsonCore or cueCol), -- 667
			0.5, -- 667
			0.5, -- 667
			"Center", -- 667
			0, -- 667
			0.96, -- 667
			0.08 -- 667
		) -- 667
		uiInkDraw:drawSegment( -- 668
			Vec2(startX + 38, cy - 8), -- 668
			Vec2(startX + 38, cy + 6), -- 668
			0.75, -- 668
			toColor(PALETTE.silkDim, 115) -- 668
		) -- 668
		texts:put( -- 669
			"sm", -- 669
			line.text, -- 669
			startX + 48, -- 669
			cy - 1, -- 669
			toColor(line.urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 669
			0, -- 669
			0.5, -- 669
			"Left", -- 669
			0.9, -- 669
			0.98, -- 669
			0.08 -- 669
		) -- 669
	else -- 669
		texts:put( -- 671
			"sm", -- 671
			line.text, -- 671
			cx, -- 671
			cy - 1, -- 671
			toColor(PALETTE.textBright), -- 671
			0.5, -- 671
			0.5, -- 671
			"Center", -- 671
			1, -- 671
			0.98, -- 671
			0.08 -- 671
		) -- 671
	end -- 671
end -- 617
function NarrativeRenderer.prototype.composeNarrativeLine(self, p, assistHintsEnabled) -- 676
	local key = p.room.key -- 677
	local theme = themeOf(key) -- 678
	if key == "gate" and p.phase == "gate-count" then -- 678
		if p.countTick >= GATE_COUNT_END then -- 678
			return {cue = "", text = "……二十了。我往北去了。", urgent = false} -- 682
		end -- 682
		return {cue = "", text = "铁门合拢了。她在门外安静地数着数，等里面的人出来……", urgent = false} -- 688
	end -- 688
	if not assistHintsEnabled then -- 688
		if self.activeLine ~= nil then -- 688
			local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 694
			local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 697
			return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 699
		end -- 699
		if key == "prologue" and p.phase == "prologue-give" then -- 699
			return {cue = "", text = "他把纸条仔细塞进指南针皮套里，递到她手里。", urgent = false} -- 702
		end -- 702
		if key == "checkpoint" and p.escort.state == "calming" then -- 702
			return {cue = "", text = "咚、咚。敲两下 —— 这是只属于两个人的暗号。", urgent = false} -- 705
		end -- 705
		if key == "tower" then -- 705
			if p.phase == "tower-knock" then -- 705
				return {cue = "", text = "咚、咚。她照着他教过的节奏，敲响了北塔的门。", urgent = false} -- 709
			end -- 709
			if p.phase == "tower-given" then -- 709
				return {cue = "", text = "门开了。提灯的守卫接过指南针与纸条，翻开了登记簿最后一页。", urgent = false} -- 712
			end -- 712
		end -- 712
		if p.flash ~= "" and p.flashT > 0 and p.flash ~= "翻滚结束" then -- 712
			local cleanFlash = self:stripKeyHintClause(p.flash) -- 717
			if cleanFlash ~= "" then -- 717
				local isDanger = (string.find(cleanFlash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(cleanFlash, "追", nil, true) or 0) - 1 >= 0 -- 719
				local text = cleanFlash -- 720
				local cue = isDanger and "危" or (p.childMode and "潜" or "战") -- 721
				if key == "tower" or key == "prologue" then -- 721
					cue = "" -- 723
				end -- 723
				if text == "命中" then -- 723
					text = "倭寇击倒" -- 726
				elseif text == "打空" then -- 726
					text = "铅丸偏离或被掩体阻挡" -- 728
				elseif text == "翻滚" then -- 728
					text = "伏身滑铲" -- 730
				end -- 730
				return {cue = cue, text = text, urgent = isDanger} -- 732
			end -- 732
		end -- 732
		return {cue = "", text = "", urgent = false} -- 735
	end -- 735
	if key == "gate" and p.phase == "gate-hold" then -- 735
		local threatened = false -- 739
		local hasAliveEnemy = false -- 740
		local i = 0 -- 741
		do -- 741
			i = 0 -- 742
			while i < #p.enemies do -- 742
				if p.enemies[i + 1].alive then -- 742
					hasAliveEnemy = true -- 744
					if p.enemies[i + 1].warnT > 0 then -- 744
						threatened = true -- 746
					end -- 746
				end -- 746
				i = i + 1 -- 742
			end -- 742
		end -- 742
		if threatened then -- 742
			return {cue = "警", text = "倭寇举铳瞄准 —— 贴住街垒按住 [SHIFT] 挡下，或左键先手击倒", urgent = true} -- 751
		end -- 751
		if p.coverHug then -- 751
			if hasAliveEnemy and not p.coverBlocking then -- 751
				return {cue = "警", text = "此侧背向来敌，无法挡弹 —— 贴靠街垒左侧按住 [SHIFT]", urgent = true} -- 755
			end -- 755
			return {cue = "掩", text = "已贴靠掩体。左键发射火铳压制来敌，守满四十五秒", urgent = false} -- 757
		end -- 757
		return {cue = "守", text = "靠近街垒按住 [SHIFT] 贴掩体，左键发铳守住城门", urgent = false} -- 759
	end -- 759
	if key == "gate" and p.phase == "gate-count" then -- 759
		if p.countTick >= GATE_COUNT_END then -- 759
			return {cue = "", text = "……二十了。我往北去了。", urgent = false} -- 764
		end -- 764
		return {cue = "", text = "铁门合拢了。她在门外安静地数着数，等里面的人出来……", urgent = false} -- 770
	end -- 770
	if self.activeLine ~= nil then -- 770
		local spoken = self.activeLine.who ~= "" and ((self.activeLine.who .. "：「") .. self.activeLine.text) .. "」" or self.activeLine.text -- 774
		local cue = self.activeLine.who == "周戍" and "兄" or (self.activeLine.who == "小满" and "妹" or "") -- 777
		return {cue = cue, text = spoken, urgent = self.activeLine.urgent == true} -- 779
	end -- 779
	if p.flash ~= "" and p.flashT > 0 and p.flash ~= "翻滚结束" then -- 779
		local isDanger = (string.find(p.flash, "中弹", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "被抓", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "击倒", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "看见", nil, true) or 0) - 1 >= 0 or (string.find(p.flash, "追", nil, true) or 0) - 1 >= 0 -- 783
		local text = p.flash -- 784
		local cue = isDanger and "危" or (p.childMode and "潜" or "战") -- 785
		if key == "tower" or key == "prologue" then -- 785
			cue = "" -- 787
		end -- 787
		if text == "命中" then -- 787
			text = "倭寇击倒 —— 继续推进并留意掩体" -- 790
		elseif text == "打空" then -- 790
			text = "铅丸偏离或被掩体阻挡" -- 792
		elseif text == "翻滚" then -- 792
			text = "伏身滑铲" -- 794
		end -- 794
		return {cue = cue, text = text, urgent = isDanger} -- 796
	end -- 796
	if key == "prologue" then -- 796
		if p.phase == "prologue-wait" then -- 796
			return {cue = "", text = "按住 [W] 向里走，绕过石柱和倒柜，再用 [S] 靠近小满", urgent = false} -- 801
		end -- 801
		if p.phase == "prologue-give" then -- 801
			return {cue = "", text = "他把纸条仔细塞进指南针皮套里，递到她手里。", urgent = false} -- 804
		end -- 804
		return {cue = "", text = "带小满往右，从两根门柱之间穿过", urgent = false} -- 806
	end -- 806
	if key == "street" then -- 806
		local alive = 0 -- 810
		local i = 0 -- 811
		do -- 811
			i = 0 -- 812
			while i < #p.enemies do -- 812
				if p.enemies[i + 1].alive then -- 812
					alive = alive + 1 -- 813
				end -- 813
				i = i + 1 -- 812
			end -- 812
		end -- 812
		if alive > 0 then -- 812
			return {cue = "战", text = "前方有倭寇。鼠标瞄准，左键发射火铳，按 [W/S] 绕开柜台", urgent = false} -- 816
		end -- 816
		return {cue = "", text = "带小满穿过右侧门洞，进入检查站", urgent = false} -- 818
	end -- 818
	if key == "checkpoint" then -- 818
		if p.escort.state == "frozen" then -- 818
			return {cue = "危", text = "铳声吓住了小满，她蹲在原地不走了 —— 走近按 [E] 敲两下安抚她", urgent = true} -- 823
		end -- 823
		if p.escort.state == "calming" then -- 823
			return {cue = "", text = "咚、咚。敲两下 —— 这是只属于两个人的暗号。", urgent = false} -- 826
		end -- 826
		if not p.cartDocked then -- 826
			return {cue = "机", text = "清障并护送小满穿过检查站，按住 [E]+[D] 把红布板车推入装卸窝", urgent = false} -- 829
		end -- 829
		return {cue = "归", text = "车轮落窝了。带小满从右侧门洞出去", urgent = false} -- 831
	end -- 831
	if key == "gate" then -- 831
		if p.phase == "gate-idle" then -- 831
			return {cue = p.gateNeedConfirm and "警" or "", text = p.gateNeedConfirm and "倒地后已退回绞盘。按 [E] 确认重新就位，再守四十五秒" or "小满正走向门洞等待点。走到左侧绞盘就位，守住最后四十五秒", urgent = p.gateNeedConfirm} -- 836
		end -- 836
		if p.phase == "gate-send" then -- 836
			return {cue = "", text = "四十五秒守满了。走到右侧城门边，按 [E] 把小满送出城去", urgent = false} -- 843
		end -- 843
		return {cue = "", text = "她迈出了第一步。沿着门外小道向前，离开这座沦陷的城", urgent = false} -- 845
	end -- 845
	if key == "outside" then -- 845
		if not p.cartDocked then -- 845
			return {cue = "", text = "上层装卸台停着那辆系着红布的板车。按住 [E]+[D] 拉入空窝，让开下层拱洞", urgent = false} -- 850
		end -- 850
		if p.checkpoint < p.room.arch.x1 then -- 850
			return {cue = "潜", text = "沿左侧石阶下到地面，按住 [CTRL] 蹲伏穿过矮拱洞", urgent = false} -- 853
		end -- 853
		return {cue = "", text = "穿过矮拱，沿墙根小路向北塔灯火前行", urgent = false} -- 855
	end -- 855
	if key == "village" then -- 855
		if p.scavChase then -- 855
			return {cue = "危", text = "拾荒者追上来了！按住 [CTRL] 钻进桌底甩开视线", urgent = true} -- 860
		end -- 860
		if p.passed then -- 860
			return {cue = "", text = "越过了第一院。继续向右，走进通往北塔的森林", urgent = false} -- 863
		end -- 863
		if p.hasBottle then -- 863
			return {cue = "诱", text = "按住 [F] 瞄准右侧砖地，松开投瓶 —— 引开拾荒者后按 [CTRL] 钻过桌下", urgent = false} -- 866
		end -- 866
		if p.bottleFly ~= nil then -- 866
			return {cue = "潜", text = "瓶子正落向砖地，屏息等拾荒者被声响引开", urgent = false} -- 869
		end -- 869
		if p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 869
			return {cue = "潜", text = "拾荒者循声走开了 —— 趁隙按住 [CTRL] 钻过桌下", urgent = false} -- 872
		end -- 872
		return {cue = "", text = "废村院里游荡着拾荒者。走到瓶架旁按 [E] 拾瓶，设法引开他", urgent = false} -- 874
	end -- 874
	if key == "forest" then -- 874
		if p.dogState == "chase" then -- 874
			return {cue = "危", text = "猎犬追上来了 —— 速按 [CTRL] 蹲进草丛匿迹！", urgent = true} -- 879
		end -- 879
		if p.dogState == "ear" then -- 879
			return {cue = "警", text = "猎犬竖起了耳朵 —— 立刻按住 [CTRL] 蹲下别出声！", urgent = true} -- 882
		end -- 882
		return {cue = "", text = "林间有猎犬巡逻。按住 [SHIFT] 轻步慢走或 [CTRL] 伏低，绕开猎犬抵达北塔", urgent = false} -- 884
	end -- 884
	if key == "tower" then -- 884
		if p.phase == "tower-wait" then -- 884
			return {cue = "", text = "北塔的灯终于近在眼前。走到门廊前，按 [E] 敲两下", urgent = false} -- 889
		end -- 889
		if p.phase == "tower-knock" then -- 889
			return {cue = "", text = "咚、咚。她照着他教过的节奏，敲响了北塔的门。", urgent = false} -- 892
		end -- 892
		if p.phase == "tower-given" then -- 892
			return {cue = "", text = "门开了。提灯的守卫接过指南针与纸条，翻开了登记簿最后一页。", urgent = false} -- 895
		end -- 895
		return {cue = "", text = "抵达北塔。按 [E] 重新开始一段新的守望，或按 [ESC] 打开菜单", urgent = false} -- 897
	end -- 897
	return {cue = "", text = theme.introWhisper, urgent = false} -- 900
end -- 676
function NarrativeRenderer.prototype.drawGateCountOverlay(self, uiDraw, uiInkDraw, art, texts, p, w, h) -- 903
	local frac = math.min(1, p.countTick / GATE_COUNT_END) -- 912
	local countNum = gateCountAtTick(p.countTick) -- 913
	uiDraw:drawRect( -- 914
		Rect(0, 0, w, h), -- 914
		Color( -- 914
			7, -- 914
			9, -- 914
			15, -- 914
			math.floor(78 + frac * 116 + 0.5) -- 914
		) -- 914
	) -- 914
	local cy = h * 0.56 -- 916
	art:tryPlace( -- 917
		"ink_petal_mist", -- 917
		"gate_count_mist", -- 917
		w * 0.5, -- 917
		cy, -- 917
		290, -- 917
		220, -- 917
		{ -- 917
			color = toColor(PALETTE.inkMist), -- 918
			opacity = 0.34 + frac * 0.2, -- 918
			layer = 0 -- 918
		} -- 918
	) -- 918
	drawMistCurve( -- 920
		art, -- 920
		"gate_count_wisp", -- 920
		w * 0.5, -- 920
		cy - 8, -- 920
		420, -- 920
		76, -- 920
		PALETTE.jadeMist, -- 920
		0.22, -- 920
		0 -- 920
	) -- 920
	local numZh = toChineseUpper(countNum) -- 922
	texts:put( -- 923
		"title", -- 923
		numZh, -- 923
		w * 0.5, -- 923
		cy + 8, -- 923
		toColor(PALETTE.textBright), -- 923
		0.5, -- 923
		0.5, -- 923
		"Center", -- 923
		12, -- 923
		0.42 + frac * 0.56, -- 923
		0.1 -- 923
	) -- 923
	drawHairline( -- 924
		uiInkDraw, -- 924
		art, -- 924
		"gate_count_div", -- 924
		w * 0.5, -- 924
		cy - 34, -- 924
		240, -- 924
		PALETTE.silkDim, -- 924
		0.62, -- 924
		true, -- 924
		2 -- 924
	) -- 924
	texts:put( -- 925
		"sm", -- 925
		"城外静候 · 默数至二十", -- 925
		w * 0.5, -- 925
		cy - 58, -- 925
		toColor(PALETTE.textMid), -- 925
		0.5, -- 925
		0.5, -- 925
		"Center", -- 925
		3.4, -- 925
		0.84, -- 925
		0.08 -- 925
	) -- 925
end -- 903
function NarrativeRenderer.prototype.drawTowerRegistryCard(self, uiDraw, uiInkDraw, uiGlow, art, texts, p, w, h, assistHintsEnabled, inputMode, gamepadLayout) -- 935
	local cardW = 588 -- 948
	local cardH = 382 -- 949
	local cx = (w - cardW) * 0.5 -- 950
	local cy = (h - cardH) * 0.5 + 10 -- 951
	local midX = w * 0.5 -- 952
	local midY = cy + cardH * 0.5 -- 953
	uiDraw:drawRect( -- 956
		Rect(0, 0, w, h), -- 956
		Color(7, 9, 15, 174) -- 956
	) -- 956
	art:tryPlace( -- 957
		"ink_frame_mask", -- 957
		"reg_shadow", -- 957
		midX, -- 957
		midY - 6, -- 957
		cardW + 58, -- 957
		cardH + 50, -- 957
		{ -- 957
			color = toColor(PALETTE.voidDark), -- 958
			opacity = 0.82, -- 958
			layer = -1 -- 958
		} -- 958
	) -- 958
	if not art:tryPlace( -- 958
		"ink_song_paper", -- 962
		"registry_song_paper", -- 962
		midX, -- 962
		midY, -- 962
		cardW, -- 962
		cardH, -- 962
		{opacity = 0.98, layer = 1} -- 962
	) then -- 962
		uiDraw:drawRect( -- 963
			Rect(cx, cy, cardW, cardH), -- 963
			toColor(PALETTE.xuanPaper, 246), -- 963
			1, -- 963
			toColor(PALETTE.silkDim, 180) -- 963
		) -- 963
	end -- 963
	fillRadialGlow( -- 965
		uiGlow, -- 965
		midX, -- 965
		midY + 46, -- 965
		240, -- 965
		130, -- 965
		Color(235, 224, 202, 14), -- 965
		Color(235, 224, 202, 0), -- 965
		14 -- 965
	) -- 965
	local padX = 46 -- 968
	local padY = 36 -- 969
	local inX = cx + padX -- 970
	local inY = cy + padY -- 971
	local inW = cardW - padX * 2 -- 972
	local inH = cardH - padY * 2 -- 973
	local redSilk = toColor(PALETTE.rouge, 118) -- 974
	local redSilkFaint = toColor(PALETTE.rouge, 64) -- 975
	uiInkDraw:drawRect( -- 977
		Rect(inX, inY, inW, inH), -- 977
		Color(0, 0, 0, 0), -- 977
		0.9, -- 977
		redSilk -- 977
	) -- 977
	uiInkDraw:drawRect( -- 978
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 978
		Color(0, 0, 0, 0), -- 978
		0.55, -- 978
		redSilkFaint -- 978
	) -- 978
	local headY = inY + inH - 28 -- 981
	texts:put( -- 982
		"md", -- 982
		"北塔入塔登记簿 · 末页", -- 982
		inX + 20, -- 982
		headY, -- 982
		toColor(PALETTE.xuanInk), -- 982
		0, -- 982
		0.5, -- 982
		"Left", -- 982
		2.4, -- 982
		0.94, -- 982
		0 -- 982
	) -- 982
	texts:put( -- 983
		"xs", -- 983
		"守望行记", -- 983
		inX + inW - 20, -- 983
		headY, -- 983
		toColor(PALETTE.xuanInkSub), -- 983
		1, -- 983
		0.5, -- 983
		"Right", -- 983
		2, -- 983
		0.78, -- 983
		0 -- 983
	) -- 983
	uiInkDraw:drawSegment( -- 984
		Vec2(inX + 14, headY - 22), -- 984
		Vec2(inX + inW - 14, headY - 22), -- 984
		0.85, -- 984
		redSilk -- 984
	) -- 984
	local reunion = #p.endingLines >= 2 and p.endingLines[2] ~= "" or p.storyRoute == "soldier" -- 987
	local row1Y = headY - 56 -- 988
	texts:put( -- 989
		"sm", -- 989
		"肆拾壹   小满 · 持黄铜指南针与纸条 · 已入塔", -- 989
		inX + 20, -- 989
		row1Y, -- 989
		toColor(PALETTE.xuanInk), -- 989
		0, -- 989
		0.5, -- 989
		"Left", -- 989
		0.8, -- 989
		0.94, -- 989
		0 -- 989
	) -- 989
	texts:put( -- 990
		"xs", -- 991
		reunion and "附注：兄妹并肩抵塔；怀铜针、手书一纸。" or (("附注：" .. NEEDLE_NOTE_LINES[1]) .. " —— ") .. NEEDLE_NOTE_LINES[2], -- 992
		inX + 20, -- 993
		row1Y - 28, -- 994
		toColor(PALETTE.xuanInkSub), -- 995
		0, -- 996
		0.5, -- 997
		"Left", -- 998
		0.6, -- 999
		0.88, -- 1000
		0 -- 1001
	) -- 1001
	uiInkDraw:drawSegment( -- 1003
		Vec2(inX + 16, row1Y - 48), -- 1003
		Vec2(inX + inW - 16, row1Y - 48), -- 1003
		0.65, -- 1003
		redSilkFaint -- 1003
	) -- 1003
	local blankY = row1Y - 80 -- 1006
	local pulse = 0.66 + 0.34 * math.sin(self.time * 2.2) -- 1007
	if reunion then -- 1007
		texts:put( -- 1009
			"sm", -- 1009
			"肆拾贰   周戍 · 兄妹同行 · 已入塔", -- 1009
			inX + 20, -- 1009
			blankY, -- 1009
			toColor(PALETTE.xuanInk), -- 1009
			0, -- 1009
			0.5, -- 1009
			"Left", -- 1009
			0.8, -- 1009
			0.94, -- 1009
			0 -- 1009
		) -- 1009
		texts:put( -- 1010
			"xs", -- 1010
			"附注：门内断后脱身，同抵北塔值夜室。", -- 1010
			inX + 20, -- 1010
			blankY - 26, -- 1010
			toColor(PALETTE.xuanInkSub), -- 1010
			0, -- 1010
			0.5, -- 1010
			"Left", -- 1010
			0.6, -- 1010
			0.86, -- 1010
			0 -- 1010
		) -- 1010
	else -- 1010
		texts:put( -- 1012
			"sm", -- 1012
			"肆拾贰", -- 1012
			inX + 20, -- 1012
			blankY, -- 1012
			toColor(PALETTE.rouge), -- 1012
			0, -- 1012
			0.5, -- 1012
			"Left", -- 1012
			1, -- 1012
			0.92, -- 1012
			0 -- 1012
		) -- 1012
		uiInkDraw:drawSegment( -- 1013
			Vec2(inX + 94, blankY - 7), -- 1013
			Vec2(inX + inW - 116, blankY - 7), -- 1013
			0.95, -- 1013
			toColor(PALETTE.xuanInkSub, 155 * pulse) -- 1013
		) -- 1013
		texts:put( -- 1014
			"xs", -- 1014
			"（空行留待）", -- 1014
			inX + inW - 104, -- 1014
			blankY, -- 1014
			toColor(PALETTE.xuanInkSub), -- 1014
			0, -- 1014
			0.5, -- 1014
			"Left", -- 1014
			1, -- 1014
			0.82 * pulse, -- 1014
			0 -- 1014
		) -- 1014
	end -- 1014
	if p.phase == "tower-end" then -- 1014
		local signY = inY + 46 -- 1019
		texts:put( -- 1020
			"banner", -- 1020
			"向西守望", -- 1020
			midX - 18, -- 1020
			signY, -- 1020
			toColor(PALETTE.xuanInk), -- 1020
			0.5, -- 1020
			0.5, -- 1020
			"Center", -- 1020
			6.5, -- 1020
			0.92, -- 1020
			0 -- 1020
		) -- 1020
		drawLoneSeal( -- 1021
			uiInkDraw, -- 1021
			art, -- 1021
			texts, -- 1021
			"reg_lone_seal", -- 1021
			midX + 86, -- 1021
			signY, -- 1021
			22, -- 1021
			42, -- 1021
			"守", -- 1021
			"望", -- 1021
			PALETTE.sealRed, -- 1021
			PALETTE.sealText, -- 1021
			0.92, -- 1021
			4 -- 1021
		) -- 1021
		drawSilkVeil( -- 1023
			uiDraw, -- 1023
			art, -- 1023
			"reg_hint_veil", -- 1023
			midX, -- 1023
			cy - 28, -- 1023
			360, -- 1023
			32, -- 1023
			PALETTE.inkWash, -- 1023
			0.72, -- 1023
			0 -- 1023
		) -- 1023
		local rawEndHint = assistHintsEnabled and "按 E 再次启程     ·     Esc 暂歇" or "Esc 暂歇" -- 1024
		local endHint = getActiveTarget():adaptHintSentence(rawEndHint, inputMode, gamepadLayout) -- 1025
		texts:put( -- 1026
			"xs", -- 1026
			endHint, -- 1026
			midX, -- 1026
			cy - 28, -- 1026
			toColor(PALETTE.textMid), -- 1026
			0.5, -- 1026
			0.5, -- 1026
			"Center", -- 1026
			1.6, -- 1026
			0.92, -- 1026
			0.08 -- 1026
		) -- 1026
	end -- 1026
end -- 935
function NarrativeRenderer.prototype.drawAreaBanner(self, uiDraw, uiInkDraw, art, texts, roomKey, w, h) -- 1030
	local theme = themeOf(roomKey) -- 1039
	local t = self.bannerT / self.bannerMax -- 1040
	local alpha = 1 -- 1041
	if t > 0.82 then -- 1041
		alpha = (1 - t) / 0.18 -- 1043
	elseif t < 0.28 then -- 1043
		alpha = t / 0.28 -- 1045
	end -- 1045
	local cx = w * 0.5 -- 1047
	local cy = h * 0.77 -- 1048
	local spread = math.min(1, alpha * 1.15) -- 1049
	drawSilkVeil( -- 1052
		uiDraw, -- 1052
		art, -- 1052
		"banner_veil", -- 1052
		cx, -- 1052
		cy - 2, -- 1052
		480 * spread + 100, -- 1052
		92, -- 1052
		PALETTE.inkWash, -- 1052
		0.76 * alpha, -- 1052
		-1 -- 1052
	) -- 1052
	drawMistCurve( -- 1053
		art, -- 1053
		"banner_mist", -- 1053
		cx, -- 1053
		cy + 4, -- 1053
		460 * spread, -- 1053
		72, -- 1053
		theme.accent, -- 1053
		0.28 * alpha, -- 1053
		0 -- 1053
	) -- 1053
	drawHairline( -- 1054
		uiInkDraw, -- 1054
		art, -- 1054
		"banner_line", -- 1054
		cx, -- 1054
		cy - 16, -- 1054
		320 * spread, -- 1054
		PALETTE.silkLine, -- 1054
		0.64 * alpha, -- 1054
		false, -- 1054
		2 -- 1054
	) -- 1054
	local sep = " · " -- 1057
	local idx = (string.find(theme.titleZh, sep, nil, true) or 0) - 1 -- 1058
	local dotCol = roomKey == "gate" and PALETTE.rouge or PALETTE.silkLine -- 1059
	if theme.backdropKey ~= nil then -- 1059
		texts:put( -- 1061
			"lg", -- 1061
			theme.titleZh, -- 1061
			cx, -- 1061
			cy + 14, -- 1061
			toColor(PALETTE.textBright), -- 1061
			0.5, -- 1062
			0.5, -- 1062
			"Center", -- 1062
			1, -- 1062
			alpha, -- 1062
			0.1 -- 1062
		) -- 1062
	elseif idx > 0 then -- 1062
		local leftPart = __TS__StringSlice(theme.titleZh, 0, idx) -- 1064
		local rightPart = __TS__StringSlice(theme.titleZh, idx + #sep) -- 1065
		local lw = visualTextWidth(leftPart, 42) -- 1066
		local rw = visualTextWidth(rightPart, 42) -- 1067
		local dotGap = 28 -- 1068
		local totalW = lw + rw + dotGap -- 1069
		local leftEdge = cx - totalW * 0.5 -- 1070
		local dotX = leftEdge + lw + dotGap * 0.5 -- 1071
		texts:put( -- 1073
			"banner", -- 1073
			leftPart, -- 1073
			leftEdge, -- 1073
			cy + 14, -- 1073
			toColor(PALETTE.textBright), -- 1073
			0, -- 1073
			0.5, -- 1073
			"Left", -- 1073
			2, -- 1073
			alpha, -- 1073
			0.1 -- 1073
		) -- 1073
		drawBlossomDot( -- 1074
			uiInkDraw, -- 1074
			art, -- 1074
			"banner_mid_dot", -- 1074
			dotX, -- 1074
			cy + 12, -- 1074
			11, -- 1074
			dotCol, -- 1074
			0.92 * alpha, -- 1074
			4 -- 1074
		) -- 1074
		texts:put( -- 1075
			"banner", -- 1075
			rightPart, -- 1075
			dotX + dotGap * 0.5, -- 1075
			cy + 14, -- 1075
			toColor(PALETTE.textBright), -- 1075
			0, -- 1075
			0.5, -- 1075
			"Left", -- 1075
			2, -- 1075
			alpha, -- 1075
			0.1 -- 1075
		) -- 1075
	else -- 1075
		texts:put( -- 1077
			"banner", -- 1077
			theme.titleZh, -- 1077
			cx, -- 1077
			cy + 14, -- 1077
			toColor(PALETTE.textBright), -- 1077
			0.5, -- 1077
			0.5, -- 1077
			"Center", -- 1077
			3, -- 1077
			alpha, -- 1077
			0.1 -- 1077
		) -- 1077
	end -- 1077
	texts:put( -- 1079
		"xs", -- 1079
		(theme.actCode .. "  ·  ") .. theme.volumeTagZh, -- 1079
		cx, -- 1079
		cy - 34, -- 1079
		toColor(PALETTE.textMid), -- 1079
		0.5, -- 1079
		0.5, -- 1079
		"Center", -- 1079
		2.2, -- 1079
		0.82 * alpha, -- 1079
		0.08 -- 1079
	) -- 1079
end -- 1030
return ____exports -- 1030