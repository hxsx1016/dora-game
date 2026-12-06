-- [ts]: bgm.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 14
local Content = ____Dora.Content -- 14
local ____play = require("Script.watch.play") -- 15
local GATE_ROUTE_PERCENT = ____play.GATE_ROUTE_PERCENT -- 15
local BGM_ROOT = "assets/audio/bgm/" -- 20
local AMB_ROOT = "assets/audio/ambience/" -- 21
local FOL_ROOT = "assets/audio/foley/" -- 22
local CMB_ROOT = "assets/audio/combat/" -- 23
local NPC_ROOT = "assets/audio/npc/" -- 24
local UI_ROOT = "assets/audio/ui/" -- 25
local LAYER_COMBAT_PULSE = BGM_ROOT .. "layer_combat_pulse.ogg" -- 27
local LAYER_STEALTH_CHASE = BGM_ROOT .. "layer_stealth_chase.ogg" -- 28
local BGM_CATALOG = { -- 39
	splash = { -- 40
		id = "splash", -- 40
		path = BGM_ROOT .. "splash_brand.ogg", -- 40
		volume = 0.86, -- 40
		looping = false, -- 40
		loopPoint = 0, -- 40
		fadeIn = 0.05 -- 40
	}, -- 40
	title = { -- 41
		id = "title", -- 41
		path = BGM_ROOT .. "title_westward_watch.ogg", -- 41
		volume = 0.8, -- 41
		looping = true, -- 41
		loopPoint = 4, -- 41
		fadeIn = 0.85 -- 41
	}, -- 41
	tutorial = { -- 42
		id = "tutorial", -- 42
		path = BGM_ROOT .. "tutorial_drill.ogg", -- 42
		volume = 0.74, -- 42
		looping = true, -- 42
		loopPoint = 0, -- 42
		fadeIn = 1.2 -- 42
	}, -- 42
	prologue_alarm = { -- 43
		id = "prologue_alarm", -- 43
		path = BGM_ROOT .. "prologue_raid_alarm.ogg", -- 43
		volume = 0.74, -- 43
		looping = true, -- 43
		loopPoint = 0, -- 43
		fadeIn = 0.7 -- 43
	}, -- 43
	prologue = { -- 44
		id = "prologue", -- 44
		path = BGM_ROOT .. "prologue_ember_night.ogg", -- 44
		volume = 0.74, -- 44
		looping = true, -- 44
		loopPoint = 0, -- 44
		fadeIn = 1.6 -- 44
	}, -- 44
	street = { -- 45
		id = "street", -- 45
		path = BGM_ROOT .. "street_alley_tension.ogg", -- 45
		volume = 0.78, -- 45
		looping = true, -- 45
		loopPoint = 0, -- 45
		fadeIn = 1.4 -- 45
	}, -- 45
	checkpoint = { -- 46
		id = "checkpoint", -- 46
		path = BGM_ROOT .. "checkpoint_granary.ogg", -- 46
		volume = 0.76, -- 46
		looping = true, -- 46
		loopPoint = 0, -- 46
		fadeIn = 1.5 -- 46
	}, -- 46
	gate_siege = { -- 47
		id = "gate_siege", -- 47
		path = BGM_ROOT .. "gate_siege_45s.ogg", -- 47
		volume = 0.84, -- 47
		looping = true, -- 47
		loopPoint = 48, -- 47
		fadeIn = 0.6 -- 47
	}, -- 47
	gate_farewell = { -- 48
		id = "gate_farewell", -- 48
		path = BGM_ROOT .. "gate_farewell_cuff.ogg", -- 48
		volume = 0.7, -- 48
		looping = true, -- 48
		loopPoint = 0, -- 48
		fadeIn = 1.2 -- 48
	}, -- 48
	gate_count = { -- 49
		id = "gate_count", -- 49
		path = BGM_ROOT .. "gate_count_drone.ogg", -- 49
		volume = 0.5, -- 49
		looping = true, -- 49
		loopPoint = 0, -- 49
		fadeIn = 1.5 -- 49
	}, -- 49
	reunion = { -- 50
		id = "reunion", -- 50
		path = BGM_ROOT .. "reunion_hand_in_hand.ogg", -- 50
		volume = 0.8, -- 50
		looping = true, -- 50
		loopPoint = 0, -- 50
		fadeIn = 1.2 -- 50
	}, -- 50
	escort_combat = { -- 51
		id = "escort_combat", -- 51
		path = BGM_ROOT .. "escort_combat.ogg", -- 51
		volume = 0.8, -- 51
		looping = true, -- 51
		loopPoint = 4, -- 51
		fadeIn = 1 -- 51
	}, -- 51
	escort_bench = { -- 52
		id = "escort_bench", -- 52
		path = BGM_ROOT .. "escort_craft_bench.ogg", -- 52
		volume = 0.72, -- 52
		looping = true, -- 52
		loopPoint = 0, -- 52
		fadeIn = 1.6 -- 52
	}, -- 52
	escort_defeat = { -- 53
		id = "escort_defeat", -- 53
		path = BGM_ROOT .. "escort_defeat.ogg", -- 53
		volume = 0.76, -- 53
		looping = true, -- 53
		loopPoint = 0, -- 53
		fadeIn = 0.9 -- 53
	}, -- 53
	child_lone = { -- 54
		id = "child_lone", -- 54
		path = BGM_ROOT .. "child_lone_journey.ogg", -- 54
		volume = 0.72, -- 54
		looping = true, -- 54
		loopPoint = 0, -- 54
		fadeIn = 1.8 -- 54
	}, -- 54
	forest_stalk = { -- 55
		id = "forest_stalk", -- 55
		path = BGM_ROOT .. "forest_stalk_and_creek.ogg", -- 55
		volume = 0.72, -- 55
		looping = true, -- 55
		loopPoint = 0, -- 55
		fadeIn = 1.6 -- 55
	}, -- 55
	creek_dawn = { -- 56
		id = "creek_dawn", -- 56
		path = BGM_ROOT .. "creek_dawn_reflection.ogg", -- 56
		volume = 0.78, -- 56
		looping = true, -- 56
		loopPoint = 0, -- 56
		fadeIn = 2 -- 56
	}, -- 56
	ending_f03 = { -- 57
		id = "ending_f03", -- 57
		path = BGM_ROOT .. "ending_f03_lamp.ogg", -- 57
		volume = 0.84, -- 57
		looping = true, -- 57
		loopPoint = 32, -- 57
		fadeIn = 0.35 -- 57
	}, -- 57
	ending_m03 = { -- 58
		id = "ending_m03", -- 58
		path = BGM_ROOT .. "ending_m03_reunion.ogg", -- 58
		volume = 0.84, -- 58
		looping = true, -- 58
		loopPoint = 32, -- 58
		fadeIn = 0.35 -- 58
	}, -- 58
	museum = { -- 59
		id = "museum", -- 59
		path = BGM_ROOT .. "museum_dawn_peace.ogg", -- 59
		volume = 0.8, -- 59
		looping = true, -- 59
		loopPoint = 6, -- 59
		fadeIn = 1.8 -- 59
	} -- 59
} -- 59
local SOLDIER_STONE_STEPS = {FOL_ROOT .. "step_soldier_stone_1.ogg", FOL_ROOT .. "step_soldier_stone_2.ogg", FOL_ROOT .. "step_soldier_stone_3.ogg"} -- 62
local CHILD_STONE_STEPS = {FOL_ROOT .. "step_child_stone_1.ogg", FOL_ROOT .. "step_child_stone_2.ogg", FOL_ROOT .. "step_child_stone_3.ogg"} -- 67
local CHILD_MOSS_STEPS = {FOL_ROOT .. "step_child_moss_1.ogg", FOL_ROOT .. "step_child_moss_2.ogg"} -- 72
local CHILD_WATER_STEPS = {FOL_ROOT .. "step_child_water_1.ogg", FOL_ROOT .. "step_child_water_2.ogg"} -- 76
local RAIDER_SPOT_CUES = {NPC_ROOT .. "raider_spot_1.ogg", NPC_ROOT .. "raider_spot_2.ogg"} -- 80
local function clamp01(v) -- 85
	return math.max( -- 86
		0, -- 86
		math.min(1, v) -- 86
	) -- 86
end -- 85
____exports.SoundscapeDirector = __TS__Class() -- 89
local SoundscapeDirector = ____exports.SoundscapeDirector -- 89
SoundscapeDirector.name = "SoundscapeDirector" -- 89
function SoundscapeDirector.prototype.____constructor(self) -- 89
	self.boundRoomKey = "" -- 90
	self.stepAccum = 0 -- 91
	self.partnerStepAccum = 0 -- 92
	self.prevOnGround = true -- 93
	self.prevVy = 0 -- 94
	self.prevRollT = 0 -- 95
	self.prevCrouch = false -- 96
	self.prevCovered = false -- 97
	self.prevHasBottle = false -- 98
	self.prevCartAxle = 0 -- 99
	self.prevPhase = "" -- 100
	self.prevWeapon = "" -- 101
	self.prevOfferCount = 0 -- 102
	self.prevEscortState = "" -- 103
	self.prevTutorialStep = 0 -- 104
	self.prevTutorialCompleted = false -- 105
	self.lowHpPulseTimer = 0 -- 106
	self.enemyWarnPrev = {} -- 107
	self.enemyPrevX = {} -- 108
	self.enemyStepAccum = {} -- 109
	self.gateTarpPlayed = false -- 110
	self.lastSplashActive = false -- 111
	self.undertableHeartbeatCd = 0 -- 112
	self.childIdleSec = 0 -- 113
	self.childSelfKnockCd = 0 -- 114
	self.childSelfKnockPending = -1 -- 115
end -- 89
function SoundscapeDirector.prototype.resetForRoom(self, p) -- 117
	self.boundRoomKey = p.room.key -- 118
	self.stepAccum = 0 -- 119
	self.partnerStepAccum = 0 -- 120
	self.prevOnGround = p.player.onGround -- 121
	self.prevVy = p.player.vy -- 122
	self.prevRollT = p.player.rollT -- 123
	self.prevCrouch = p.player.crouch -- 124
	self.prevCovered = p.player.covered -- 125
	self.prevHasBottle = p.hasBottle -- 126
	self.prevCartAxle = p.cartAxle -- 127
	self.prevPhase = p.phase -- 128
	self.prevWeapon = p.equippedWeapon -- 129
	self.prevOfferCount = #p:getStoryTalentOffers() -- 130
	self.prevEscortState = p.escort.state -- 131
	local ____opt_0 = p.tutorialGuide -- 132
	self.prevTutorialStep = ____opt_0 and ____opt_0.stepCurrent or 0 -- 132
	local ____opt_2 = p.tutorialGuide -- 133
	self.prevTutorialCompleted = (____opt_2 and ____opt_2.completed) == true -- 133
	self.lowHpPulseTimer = 0 -- 134
	self.enemyWarnPrev = {} -- 135
	self.enemyPrevX = {} -- 136
	self.enemyStepAccum = {} -- 137
	local i = 0 -- 138
	do -- 138
		i = 0 -- 139
		while i < #p.enemies do -- 139
			self.enemyPrevX[i] = p.enemies[i + 1].x -- 140
			self.enemyStepAccum[i] = 0 -- 141
			i = i + 1 -- 139
		end -- 139
	end -- 139
	self.gateTarpPlayed = false -- 143
	self.undertableHeartbeatCd = 0 -- 144
	self.childIdleSec = 0 -- 145
	self.childSelfKnockCd = 2 -- 146
	self.childSelfKnockPending = -1 -- 147
end -- 117
function SoundscapeDirector.prototype.updateMenu(self, screen, audio, epilogueEnding) -- 156
	if epilogueEnding == nil then -- 159
		epilogueEnding = "lamp" -- 159
	end -- 159
	audio:stopBgmLayer(0.4) -- 161
	audio:setBgmManualDuck(1) -- 162
	if screen == "splash" then -- 164
		local spec = BGM_CATALOG.splash -- 165
		audio:setMenuSubscreenMuffled(false) -- 166
		audio:stopMenuAmbience(0.2) -- 167
		audio:playBgm(spec.id, spec.path, { -- 168
			volume = spec.volume, -- 169
			looping = false, -- 170
			loopPoint = 0, -- 171
			fadeIn = spec.fadeIn, -- 172
			restart = not self.lastSplashActive -- 173
		}) -- 173
		self.lastSplashActive = true -- 175
		return -- 176
	end -- 176
	self.lastSplashActive = false -- 178
	if screen == "epilogue" then -- 180
		local spec = epilogueEnding == "reunion" and BGM_CATALOG.ending_m03 or BGM_CATALOG.ending_f03 -- 181
		audio:setMenuSubscreenMuffled(false) -- 182
		audio:stopMenuAmbience(0.35) -- 183
		audio:playBgm(spec.id, spec.path, {volume = spec.volume, looping = spec.looping, loopPoint = spec.loopPoint, fadeIn = 1.2}) -- 184
		return -- 190
	end -- 190
	if screen == "history" then -- 193
		local spec = BGM_CATALOG.museum -- 194
		audio:setMenuSubscreenMuffled(false) -- 195
		audio:stopMenuAmbience(0.35) -- 196
		audio:playBgm(spec.id, spec.path, {volume = 0.68, looping = spec.looping, loopPoint = spec.loopPoint, fadeIn = 1.4}) -- 197
		return -- 203
	end -- 203
	local isSubscreen = screen == "chapters" or screen == "controls" or screen == "saves" or screen == "settings" -- 206
	audio:setMenuSubscreenMuffled(isSubscreen) -- 210
	local titleSpec = BGM_CATALOG.title -- 211
	audio:playBgm(titleSpec.id, titleSpec.path, {volume = titleSpec.volume, looping = titleSpec.looping, loopPoint = titleSpec.loopPoint, fadeIn = titleSpec.fadeIn}) -- 212
	audio:setMenuAmbience(AMB_ROOT .. "title_coastal_night_loop.ogg", isSubscreen and 0.18 or 0.32) -- 218
end -- 156
function SoundscapeDirector.prototype.updatePlay(self, dt, p, view, audio) -- 222
	audio:stopMenuAmbience(0.4) -- 223
	audio:setMenuSubscreenMuffled(false) -- 224
	self.lastSplashActive = false -- 225
	if self.boundRoomKey ~= p.room.key then -- 227
		self:resetForRoom(p) -- 228
	end -- 228
	if p.paused then -- 231
		return -- 232
	end -- 232
	self:syncPlayBgm(p, view, audio) -- 236
	self:syncAdaptiveLayer(p, view, audio) -- 239
	self:syncPlayAmbience(dt, p, view, audio) -- 242
	local inArch = p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 8 and p.player.x <= p.room.arch.x1 + 8 and p.player.y <= p.room.arch.y + p.room.arch.h -- 245
	local inCabinet = (p.room.key == "prologue" or p.room.key == "city_night") and (p.phase == "prologue-wait" or p.phase == "prologue-hide") -- 249
	local inDitch = p.room.key == "village" and p.player.crouch and p.player.x >= p.ox + 540 -- 250
	audio:setSpaceMuffled(inArch or inCabinet or inDitch) -- 251
	self:syncFoley(dt, p, view, audio) -- 254
end -- 222
function SoundscapeDirector.prototype.syncPlayBgm(self, p, view, audio) -- 257
	local key = p.room.key -- 258
	local phase = p.phase -- 259
	local desired -- 260
	local manualDuck = 1 -- 261
	if key == "tutorial" then -- 263
		desired = BGM_CATALOG.tutorial -- 264
	elseif view.visualMode == "museum" or key == "museum" then -- 265
		local mp = view.archive.museumPhase -- 266
		if mp == "well_reflect" or mp == "return_cabinet" then -- 267
			desired = BGM_CATALOG.gate_count -- 268
			manualDuck = 0.45 -- 269
		else -- 269
			desired = BGM_CATALOG.museum -- 271
		end -- 271
	elseif key == "city_night" then -- 273
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" then -- 274
			desired = BGM_CATALOG.prologue_alarm -- 275
			if phase == "prologue-hide" then -- 276
				manualDuck = 0.68 -- 277
			end -- 277
		elseif (string.find(phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 279
			desired = BGM_CATALOG.prologue -- 280
		elseif phase == "city-explore" then -- 281
			desired = p.player.x >= 2740 and BGM_CATALOG.checkpoint or BGM_CATALOG.street -- 282
		elseif phase == "gate-hold" then -- 283
			desired = BGM_CATALOG.gate_siege -- 284
		elseif phase == "gate-idle" then -- 285
			desired = BGM_CATALOG.checkpoint -- 286
			manualDuck = 0.65 -- 287
		elseif phase == "gate-send" or phase == "gate-farewell" then -- 288
			desired = BGM_CATALOG.gate_farewell -- 289
			manualDuck = phase == "gate-farewell" and 0.86 or 1 -- 290
		elseif phase == "gate-count" then -- 291
			desired = BGM_CATALOG.gate_count -- 292
			if view.countNumber >= 18 then -- 293
				manualDuck = 0 -- 293
			elseif view.countNumber >= 15 then -- 294
				manualDuck = 0.32 -- 294
			end -- 294
		elseif phase == "gate-hand" or view.storyRoute == "soldier" and view.gateReunion.completed then -- 295
			desired = BGM_CATALOG.reunion -- 296
		elseif phase == "gate-walk" then -- 297
			desired = view.storyRoute == "soldier" and BGM_CATALOG.reunion or BGM_CATALOG.child_lone -- 298
		else -- 298
			desired = BGM_CATALOG.gate_count -- 300
			manualDuck = 0.4 -- 301
		end -- 301
	elseif key == "north_road" then -- 303
		if p.escortFailed then -- 304
			desired = BGM_CATALOG.escort_defeat -- 305
		elseif p.player.x < 760 then -- 306
			desired = BGM_CATALOG.reunion -- 307
		elseif p.player.x >= 2420 and p.player.x <= 3080 then -- 308
			desired = BGM_CATALOG.escort_bench -- 309
		else -- 309
			desired = BGM_CATALOG.escort_combat -- 311
		end -- 311
	elseif key == "prologue" then -- 313
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" then -- 314
			desired = BGM_CATALOG.prologue_alarm -- 315
			if phase == "prologue-hide" then -- 316
				manualDuck = 0.68 -- 317
			end -- 317
		else -- 317
			desired = BGM_CATALOG.prologue -- 320
		end -- 320
	elseif key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" then -- 322
		desired = BGM_CATALOG.street -- 323
	elseif key == "checkpoint" or key == "c1-yard" or key == "c2-granary" then -- 324
		desired = BGM_CATALOG.checkpoint -- 325
	elseif key == "gate" then -- 326
		if phase == "gate-hold" then -- 327
			desired = BGM_CATALOG.gate_siege -- 328
		elseif phase == "gate-idle" then -- 329
			desired = BGM_CATALOG.checkpoint -- 330
			manualDuck = 0.65 -- 331
		elseif phase == "gate-send" or phase == "gate-farewell" then -- 332
			desired = BGM_CATALOG.gate_farewell -- 333
			manualDuck = phase == "gate-farewell" and 0.86 or 1 -- 334
		elseif phase == "gate-count" then -- 335
			desired = BGM_CATALOG.gate_count -- 336
			if view.countNumber >= 18 then -- 337
				manualDuck = 0 -- 338
			elseif view.countNumber >= 15 then -- 339
				manualDuck = 0.32 -- 340
			end -- 340
		elseif phase == "gate-hand" or view.storyRoute == "soldier" and view.gateReunion.completed then -- 342
			desired = BGM_CATALOG.reunion -- 343
		elseif phase == "gate-walk" then -- 344
			desired = view.storyRoute == "soldier" and BGM_CATALOG.reunion or BGM_CATALOG.child_lone -- 345
		else -- 345
			desired = BGM_CATALOG.gate_count -- 347
			manualDuck = 0.4 -- 348
		end -- 348
	elseif key == "gatepath" then -- 350
		desired = BGM_CATALOG.reunion -- 351
	elseif key == "escort3" then -- 352
		desired = BGM_CATALOG.escort_bench -- 353
	elseif key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" then -- 354
		desired = p.escortFailed and BGM_CATALOG.escort_defeat or BGM_CATALOG.escort_combat -- 355
	elseif key == "outside" or key == "village" then -- 356
		desired = BGM_CATALOG.child_lone -- 357
	elseif key == "forest" then -- 358
		desired = p.player.x >= p.ox + 1140 and BGM_CATALOG.creek_dawn or BGM_CATALOG.forest_stalk -- 359
	elseif key == "tower" then -- 360
		local endingActive = phase == "tower-knock" or phase == "tower-given" or phase == "tower-end" -- 361
		if endingActive then -- 362
			desired = view.storyRoute == "soldier" and BGM_CATALOG.ending_m03 or BGM_CATALOG.ending_f03 -- 363
		else -- 363
			desired = BGM_CATALOG.creek_dawn -- 365
			manualDuck = 0.72 -- 366
		end -- 366
	end -- 366
	audio:setBgmManualDuck(manualDuck) -- 370
	if desired == nil then -- 371
		if audio:getCurrentBgmId() ~= "" then -- 372
			audio:stopBgm(1.2) -- 373
		end -- 373
		return -- 375
	end -- 375
	local ____temp_4 -- 377
	if desired.id == "ending_f03" or desired.id == "ending_m03" then -- 377
		____temp_4 = self.prevPhase ~= "tower-knock" and self.prevPhase ~= "tower-given" and self.prevPhase ~= "tower-end" -- 378
	else -- 378
		____temp_4 = desired.id == "gate_siege" and self.prevPhase ~= "gate-hold" -- 379
	end -- 379
	local forceRestart = ____temp_4 -- 377
	audio:playBgm(desired.id, desired.path, { -- 381
		volume = desired.volume, -- 382
		looping = desired.looping, -- 383
		loopPoint = desired.loopPoint, -- 384
		fadeIn = desired.fadeIn, -- 385
		restart = forceRestart -- 386
	}) -- 386
end -- 257
function SoundscapeDirector.prototype.syncAdaptiveLayer(self, p, view, audio) -- 391
	local key = p.room.key -- 392
	if view.visualMode == "museum" or p.escortFailed then -- 393
		audio:stopBgmLayer(0.5) -- 394
		return -- 395
	end -- 395
	local isCombatRoom = key == "city_night" and p.phase == "city-explore" or key == "north_road" and p.player.x >= 760 and not (p.player.x >= 2420 and p.player.x <= 3080) or key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" or key == "checkpoint" or key == "c1-yard" or key == "c2-granary" or key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" -- 398
	if isCombatRoom then -- 412
		local alive = 0 -- 413
		local anyWarn = false -- 414
		local minDist = 9999 -- 415
		local i = 0 -- 416
		do -- 416
			i = 0 -- 417
			while i < #p.enemies do -- 417
				local en = p.enemies[i + 1] -- 418
				if en.alive and en.kind ~= "target" then -- 419
					alive = alive + 1 -- 420
					if en.warnT > 0 then -- 421
						anyWarn = true -- 422
					end -- 422
					local d = math.abs(en.x - p.player.x) -- 424
					if d < minDist then -- 425
						minDist = d -- 426
					end -- 426
				end -- 426
				i = i + 1 -- 417
			end -- 417
		end -- 417
		local targetMix = 0 -- 430
		if anyWarn then -- 431
			targetMix = 0.92 -- 432
		elseif alive > 0 and minDist < 420 then -- 433
			targetMix = 0.56 -- 434
		elseif alive > 0 and minDist < 680 then -- 435
			targetMix = 0.28 -- 436
		end -- 436
		audio:setBgmLayer( -- 438
			"combat_pulse", -- 438
			LAYER_COMBAT_PULSE, -- 438
			targetMix, -- 438
			0.62, -- 438
			2.8 -- 438
		) -- 438
		return -- 439
	end -- 439
	if key == "village" then -- 442
		local targetMix = 0 -- 443
		if p.scavState == "chase" then -- 444
			targetMix = 0.92 -- 445
		elseif p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 446
			targetMix = 0.38 -- 447
		end -- 447
		audio:setBgmLayer( -- 449
			"stealth_chase", -- 449
			LAYER_STEALTH_CHASE, -- 449
			targetMix, -- 449
			0.68, -- 449
			3.2 -- 449
		) -- 449
		return -- 450
	end -- 450
	if key == "forest" and p.player.x < p.ox + 1140 then -- 453
		local targetMix = 0 -- 454
		if p.dogState == "chase" then -- 455
			targetMix = 0.95 -- 456
		elseif p.dogState == "ear" or p.dogState == "sniff" then -- 457
			targetMix = 0.42 -- 458
		end -- 458
		audio:setBgmLayer( -- 460
			"stealth_chase", -- 460
			LAYER_STEALTH_CHASE, -- 460
			targetMix, -- 460
			0.68, -- 460
			3.2 -- 460
		) -- 460
		return -- 461
	end -- 461
	audio:stopBgmLayer(0.6) -- 464
end -- 391
function SoundscapeDirector.prototype.syncPlayAmbience(self, dt, p, view, audio) -- 467
	local key = p.room.key -- 468
	local phase = p.phase -- 469
	if key == "tutorial" then -- 472
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "title_coastal_night_loop.ogg", 0.16) -- 473
	elseif key == "city_night" then -- 474
		if phase == "prologue-wake" or view.visualMode == "museum" then -- 475
			audio:stopSceneAmbience("scene_main_amb", 0.3) -- 476
		elseif (string.find(phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 477
			audio:setSceneAmbience("scene_main_amb", "ambience", "assets/audio/prologue/night_distant_fire.ogg", 0.24) -- 478
		elseif phase == "city-explore" then -- 479
			if p.player.x >= 2740 then -- 480
				audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "checkpoint_wind_chains_loop.ogg", 0.36) -- 481
			else -- 481
				audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "street_fire_ember_loop.ogg", 0.34) -- 483
			end -- 483
		elseif phase == "gate-idle" or phase == "gate-hold" or phase == "gate-send" then -- 485
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 486
			local ambPath = phase == "gate-send" and gateWounded and "assets/audio/prologue/night_distant_fire.ogg" or AMB_ROOT .. "gate_siege_ambience_loop.ogg" -- 487
			local ambVol = phase == "gate-hold" and 0.42 or (gateWounded and 0.38 or 0.28) -- 490
			audio:setSceneAmbience("scene_main_amb", "ambience", ambPath, ambVol) -- 491
		else -- 491
			audio:stopSceneAmbience("scene_main_amb", 0.3) -- 493
		end -- 493
	elseif key == "north_road" then -- 495
		if p.player.x >= 2420 and p.player.x <= 3080 then -- 496
			audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_bench_lantern_loop.ogg", 0.38) -- 497
		else -- 497
			audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_mountain_night_loop.ogg", 0.34) -- 499
		end -- 499
	elseif key == "prologue" and phase ~= "prologue-wake" and view.visualMode ~= "museum" then -- 501
		audio:setSceneAmbience("scene_main_amb", "ambience", "assets/audio/prologue/night_distant_fire.ogg", 0.24) -- 502
	elseif key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" then -- 503
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "street_fire_ember_loop.ogg", 0.34) -- 504
	elseif key == "checkpoint" or key == "c1-yard" or key == "c2-granary" then -- 505
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "checkpoint_wind_chains_loop.ogg", 0.36) -- 506
	elseif key == "gate" and (phase == "gate-idle" or phase == "gate-hold" or phase == "gate-send") then -- 507
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 508
		local ambPath = phase == "gate-send" and gateWounded and "assets/audio/prologue/night_distant_fire.ogg" or AMB_ROOT .. "gate_siege_ambience_loop.ogg" -- 509
		local ambVol = phase == "gate-hold" and 0.42 or (gateWounded and 0.38 or 0.28) -- 512
		audio:setSceneAmbience("scene_main_amb", "ambience", ambPath, ambVol) -- 513
	elseif key == "gatepath" or key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" then -- 514
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_mountain_night_loop.ogg", 0.34) -- 515
	elseif key == "escort3" then -- 516
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_bench_lantern_loop.ogg", 0.38) -- 517
	else -- 517
		audio:stopSceneAmbience("scene_main_amb", 0.3) -- 519
	end -- 519
	if (key == "gate" or key == "city_night") and phase == "gate-hold" then -- 523
		if self.prevPhase ~= "gate-hold" then -- 524
			audio:playFoley( -- 525
				"gate:winch_start", -- 525
				CMB_ROOT .. "gate_winch_start.ogg", -- 525
				0.8, -- 525
				-0.25, -- 525
				250 -- 525
			) -- 525
			self.gateTarpPlayed = false -- 526
		end -- 526
		local progress = clamp01(p.gateTick / 2700) -- 528
		audio:setSceneAmbience("scene_winch_chain", "ambience", AMB_ROOT .. "gate_winch_chain_loop.ogg", 0.26 + progress * 0.16) -- 529
		if not self.gateTarpPlayed and p.gateTick >= 720 then -- 530
			self.gateTarpPlayed = true -- 531
			audio:playFoley( -- 532
				"gate:tarp_fall", -- 532
				CMB_ROOT .. "gate_tarp_fall.ogg", -- 532
				0.72, -- 532
				0.18, -- 532
				500 -- 532
			) -- 532
		end -- 532
	else -- 532
		if (key == "gate" or key == "city_night") and self.prevPhase == "gate-hold" and phase == "gate-send" then -- 535
			audio:playFoley( -- 536
				"gate:winch_lock", -- 536
				CMB_ROOT .. "gate_winch_lock.ogg", -- 536
				0.88, -- 536
				-0.1, -- 536
				250 -- 536
			) -- 536
		end -- 536
		audio:stopSceneAmbience("scene_winch_chain", 0.25) -- 538
	end -- 538
	local nearCulvert = p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 40 and p.player.x <= p.room.arch.x1 + 40 or key == "village" and p.player.x >= p.ox + 520 or key == "forest" and p.player.x >= p.ox + 830 and p.player.x <= p.ox + 1230 -- 542
	if nearCulvert and view.visualMode ~= "museum" then -- 545
		audio:setSceneAmbience("scene_culvert_drip", "water", AMB_ROOT .. "culvert_drip_echo_loop.ogg", 0.3) -- 546
	else -- 546
		audio:stopSceneAmbience("scene_culvert_drip", 0.35) -- 548
	end -- 548
	if key ~= "outside" and p.room.cart.bodyW > 0 and dt > 0.0001 then -- 552
		local speed = math.abs(p.cartAxle - self.prevCartAxle) / dt -- 553
		if speed > 4 then -- 554
			local vol = math.min(0.46, 0.18 + speed / 64 * 0.28) -- 555
			audio:setSceneAmbience("scene_cart_wheel", "ambience", "assets/audio/child/cart_wheel_loop.ogg", vol) -- 556
		else -- 556
			audio:stopSceneAmbience("scene_cart_wheel", 0.12) -- 558
		end -- 558
	else -- 558
		audio:stopSceneAmbience("scene_cart_wheel", 0.12) -- 561
	end -- 561
	self.prevCartAxle = p.cartAxle -- 563
end -- 467
function SoundscapeDirector.prototype.syncFoley(self, dt, p, view, audio) -- 566
	local key = p.room.key -- 567
	local inCutscene = view.visualMode == "museum" or (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-give") or (key == "gate" or key == "city_night") and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") -- 568
	if key == "tutorial" and p.tutorialGuide ~= nil then -- 574
		local curStep = p.tutorialGuide.stepCurrent -- 575
		local done = p.tutorialGuide.completed -- 576
		if self.prevTutorialStep > 0 and curStep > self.prevTutorialStep or done and not self.prevTutorialCompleted then -- 577
			audio:playUi("ui:tutorial_clear", UI_ROOT .. "segment_clear.ogg", 0.72, 0.25) -- 578
		end -- 578
		self.prevTutorialStep = curStep -- 580
		self.prevTutorialCompleted = done -- 581
	end -- 581
	local offerCount = #p:getStoryTalentOffers() -- 585
	if offerCount > 0 and self.prevOfferCount == 0 then -- 586
		audio:playUi("ui:talent_appear", UI_ROOT .. "talent_appear.ogg", 0.72, 0.2) -- 587
	end -- 587
	self.prevOfferCount = offerCount -- 589
	if not p.craftBench.active and self.prevWeapon ~= "" and p.equippedWeapon ~= self.prevWeapon then -- 592
		audio:playFoley( -- 593
			"weapon:switch", -- 593
			CMB_ROOT .. "weapon_switch_artifact.ogg", -- 593
			0.78, -- 593
			0, -- 593
			140 -- 593
		) -- 593
	end -- 593
	self.prevWeapon = p.equippedWeapon -- 595
	if (key == "village" or key == "tutorial") and p.hasBottle and not self.prevHasBottle then -- 598
		audio:playFoley( -- 599
			"village:bottle_pickup", -- 599
			FOL_ROOT .. "bottle_pickup.ogg", -- 599
			0.76, -- 599
			audio:panForWorldX(p.player.x), -- 599
			180 -- 599
		) -- 599
	end -- 599
	self.prevHasBottle = p.hasBottle -- 601
	if self.prevEscortState == "calming" and p.escort.state == "follow" then -- 604
		local sighPath = NPC_ROOT .. "xiaoman_calm_sigh.ogg" -- 605
		if Content:exist(sighPath) then -- 606
			audio:playNpcCue( -- 607
				"npc:xiaoman_calm", -- 607
				sighPath, -- 607
				0.64, -- 607
				audio:panForWorldX(p.partner.x), -- 607
				400, -- 607
				"voice" -- 607
			) -- 607
		end -- 607
	end -- 607
	self.prevEscortState = p.escort.state -- 610
	local lowHpWarning = not inCutscene and not p.childMode and not p.escortFailed and key ~= "tutorial" and (p.hp == 1 and p.maxHp >= 2 or (key == "gate" or key == "city_night") and p.phase == "gate-hold" and p.hp * 100 < GATE_ROUTE_PERCENT * math.max(1, p.maxHp)) -- 613
	if lowHpWarning and dt > 0 then -- 618
		self.lowHpPulseTimer = self.lowHpPulseTimer + dt -- 619
		if self.lowHpPulseTimer >= 1.05 then -- 620
			self.lowHpPulseTimer = 0 -- 621
			audio:playFoley( -- 622
				"combat:low_hp_hb", -- 622
				"assets/audio/prologue/heartbeat.ogg", -- 622
				0.3, -- 622
				0, -- 622
				900 -- 622
			) -- 622
		end -- 622
	else -- 622
		self.lowHpPulseTimer = 0.75 -- 625
	end -- 625
	if dt > 0 and key == "village" and p.childMode and p.player.crouch and p.room.scavenger ~= nil then -- 629
		local underTable = p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 630
		local scavDist = math.abs(p.scavX - p.player.x) -- 631
		local scavDanger = p.scavState == "chase" or p.scavState == "turn" or scavDist <= 220 -- 632
		if underTable and scavDanger then -- 633
			self.undertableHeartbeatCd = self.undertableHeartbeatCd - dt -- 634
			if self.undertableHeartbeatCd <= 0 then -- 635
				local panic = clamp01(1 - scavDist / 240) -- 636
				audio:playFoley( -- 637
					"village:undertable_heartbeat", -- 638
					"assets/audio/prologue/heartbeat.ogg", -- 639
					0.32 + panic * 0.28, -- 640
					0, -- 641
					420 -- 642
				) -- 642
				self.undertableHeartbeatCd = 0.88 - panic * 0.3 -- 644
			end -- 644
		else -- 644
			self.undertableHeartbeatCd = math.min(self.undertableHeartbeatCd, 0.2) -- 647
		end -- 647
	else -- 647
		self.undertableHeartbeatCd = 0 -- 650
	end -- 650
	if dt > 0 and p.childMode and not inCutscene and (key == "outside" or key == "village" or key == "forest") then -- 654
		local moving = math.abs(p.player.vx) > 6 or math.abs(p.player.depthSpeed) > 6 or not p.player.onGround or p.gripping or p.aimHold > 0 -- 655
		if moving then -- 656
			self.childIdleSec = 0 -- 657
			self.childSelfKnockPending = -1 -- 658
		else -- 658
			self.childIdleSec = self.childIdleSec + dt -- 660
			if self.childSelfKnockCd > 0 then -- 661
				self.childSelfKnockCd = math.max(0, self.childSelfKnockCd - dt) -- 662
			end -- 662
			if self.childSelfKnockPending >= 0 then -- 664
				self.childSelfKnockPending = self.childSelfKnockPending - dt -- 665
				if self.childSelfKnockPending <= 0 then -- 666
					self.childSelfKnockPending = -1 -- 667
					audio:playFoley( -- 668
						"child:self_knock_2", -- 668
						"assets/audio/sfx/knock.ogg", -- 668
						0.22, -- 668
						audio:panForWorldX(p.player.x), -- 668
						120 -- 668
					) -- 668
				end -- 668
			elseif self.childIdleSec >= 3.2 and self.childSelfKnockCd <= 0 then -- 670
				audio:playFoley( -- 671
					"child:self_knock_1", -- 671
					"assets/audio/sfx/knock.ogg", -- 671
					0.2, -- 671
					audio:panForWorldX(p.player.x), -- 671
					120 -- 671
				) -- 671
				self.childSelfKnockPending = 0.22 -- 672
				self.childSelfKnockCd = 9.5 -- 673
			end -- 673
		end -- 673
	else -- 673
		self.childIdleSec = 0 -- 677
		self.childSelfKnockPending = -1 -- 678
	end -- 678
	self:syncLocomotionAndCombatFoley(dt, p, audio, inCutscene) -- 681
	self.prevPhase = p.phase -- 682
end -- 566
function SoundscapeDirector.prototype.syncLocomotionAndCombatFoley(self, dt, p, audio, suppressLocomotion) -- 685
	local a = p.player -- 686
	local pan = audio:panForWorldX(a.x) -- 687
	if not suppressLocomotion and dt > 0 then -- 689
		if a.rollT > 0 and self.prevRollT <= 0 then -- 691
			audio:playFoley( -- 692
				"foley:roll", -- 692
				FOL_ROOT .. "soldier_roll.ogg", -- 692
				0.74, -- 692
				pan, -- 692
				220 -- 692
			) -- 692
		end -- 692
		if not a.onGround and self.prevOnGround and a.vy > 80 then -- 696
			local jPath = p.childMode and FOL_ROOT .. "jump_child.ogg" or FOL_ROOT .. "jump_soldier.ogg" -- 697
			audio:playFoley( -- 698
				"foley:jump", -- 698
				jPath, -- 698
				0.56, -- 698
				pan, -- 698
				160 -- 698
			) -- 698
		elseif a.onGround and not self.prevOnGround and self.prevVy < -60 then -- 699
			local lPath = p.childMode and FOL_ROOT .. "land_child.ogg" or FOL_ROOT .. "land_soldier.ogg" -- 700
			local impactVol = clamp01(0.36 + math.min( -- 701
				1, -- 701
				math.abs(self.prevVy) / 420 -- 701
			) * 0.42) -- 701
			audio:playFoley( -- 702
				"foley:land", -- 702
				lPath, -- 702
				impactVol, -- 702
				pan, -- 702
				120 -- 702
			) -- 702
		end -- 702
		if a.crouch and not self.prevCrouch and a.onGround then -- 706
			audio:playFoley( -- 707
				"foley:crouch", -- 707
				FOL_ROOT .. "crouch_rustle.ogg", -- 707
				0.34, -- 707
				pan, -- 707
				180 -- 707
			) -- 707
		elseif a.covered and not self.prevCovered and a.onGround then -- 708
			audio:playFoley( -- 709
				"foley:cover", -- 709
				FOL_ROOT .. "crouch_rustle.ogg", -- 709
				0.26, -- 709
				pan, -- 709
				220 -- 709
			) -- 709
		end -- 709
		local speedX = math.abs(a.vx) -- 713
		if a.onGround and a.rollT <= 0 and speedX > 12 then -- 714
			self.stepAccum = self.stepAccum + speedX * dt -- 715
			local stride = p.childMode and (a.crouch and 26 or 34) or 48 -- 716
			if self.stepAccum >= stride then -- 717
				self.stepAccum = self.stepAccum - stride -- 718
				local stepInfo = self:pickPlayerFootstep(p, audio) -- 719
				audio:playFoley( -- 720
					"foley:step", -- 720
					stepInfo.path, -- 720
					stepInfo.vol, -- 720
					pan, -- 720
					140 -- 720
				) -- 720
			end -- 720
		elseif speedX <= 4 then -- 722
			self.stepAccum = math.min(self.stepAccum, 16) -- 723
		end -- 723
		if not p.childMode and not p.carryOn and p.partner.alive and math.abs(p.partner.vx) > 8 then -- 727
			self.partnerStepAccum = self.partnerStepAccum + math.abs(p.partner.vx) * dt -- 728
			if self.partnerStepAccum >= 34 then -- 729
				self.partnerStepAccum = self.partnerStepAccum - 34 -- 730
				local dist = math.abs(p.partner.x - a.x) -- 731
				if dist < 460 then -- 732
					local atten = clamp01(1 - dist / 460) -- 733
					local baseVol = (p.room.key == "gatepath" or p.room.key == "north_road" and p.player.x < 760) and 0.46 or 0.34 -- 734
					local cPath = audio:pickVariant("step:partner", CHILD_STONE_STEPS) -- 735
					audio:playFoley( -- 736
						"foley:partner_step", -- 736
						cPath, -- 736
						baseVol * (0.35 + 0.65 * atten), -- 736
						audio:panForWorldX(p.partner.x), -- 736
						150 -- 736
					) -- 736
				end -- 736
			end -- 736
		end -- 736
	end -- 736
	local i = 0 -- 743
	do -- 743
		i = 0 -- 744
		while i < #p.enemies do -- 744
			local en = p.enemies[i + 1] -- 745
			local warnNow = en.alive and en.warnT > 0 -- 746
			local warnWas = self.enemyWarnPrev[i] == true -- 747
			if warnNow and not warnWas then -- 748
				local enPan = audio:panForWorldX(en.x) -- 749
				audio:playFoley( -- 750
					"combat:enemy_warn:" .. tostring(i), -- 750
					CMB_ROOT .. "enemy_warn.ogg", -- 750
					0.68, -- 750
					enPan, -- 750
					300 -- 750
				) -- 750
				if en.kind ~= "target" then -- 751
					local spotPath = audio:pickVariant("npc:raider_spot", RAIDER_SPOT_CUES) -- 752
					if Content:exist(spotPath) then -- 753
						audio:playNpcCue( -- 754
							"npc:raider_spot:" .. tostring(i), -- 754
							spotPath, -- 754
							0.56, -- 754
							enPan, -- 754
							1800, -- 754
							"sfx" -- 754
						) -- 754
					end -- 754
				end -- 754
			end -- 754
			self.enemyWarnPrev[i] = warnNow -- 758
			if not suppressLocomotion and en.alive and en.kind ~= "target" then -- 760
				local prevX = self.enemyPrevX[i] or en.x -- 761
				local dx = math.abs(en.x - prevX) -- 762
				if dx > 0.05 then -- 763
					local acc = (self.enemyStepAccum[i] or 0) + dx -- 764
					if acc >= 46 then -- 765
						self.enemyStepAccum[i] = acc - 46 -- 766
						local dist = math.abs(en.x - a.x) -- 767
						if dist < 420 then -- 768
							local atten = clamp01(1 - dist / 420) -- 769
							local stepPath = audio:pickVariant("step:enemy", SOLDIER_STONE_STEPS) -- 770
							audio:playFoley( -- 771
								"npc:enemy_step:" .. tostring(i), -- 771
								stepPath, -- 771
								0.2 + 0.28 * atten, -- 771
								audio:panForWorldX(en.x), -- 771
								240 -- 771
							) -- 771
						end -- 771
					else -- 771
						self.enemyStepAccum[i] = acc -- 774
					end -- 774
				end -- 774
				self.enemyPrevX[i] = en.x -- 777
			end -- 777
			i = i + 1 -- 744
		end -- 744
	end -- 744
	self.prevOnGround = a.onGround -- 781
	self.prevVy = a.vy -- 782
	self.prevRollT = a.rollT -- 783
	self.prevCrouch = a.crouch -- 784
	self.prevCovered = a.covered -- 785
end -- 685
function SoundscapeDirector.prototype.pickPlayerFootstep(self, p, audio) -- 788
	if not p.childMode then -- 789
		return { -- 790
			path = audio:pickVariant("step:soldier_stone", SOLDIER_STONE_STEPS), -- 791
			vol = p.player.crouch and 0.34 or 0.54 -- 792
		} -- 792
	end -- 792
	local key = p.room.key -- 795
	local slowFactor = p.player.crouch and 0.52 or (math.abs(p.player.vx) <= 95 and 0.68 or 1) -- 796
	if key == "forest" then -- 797
		if p.player.x >= p.ox + 1310 then -- 798
			return { -- 799
				path = audio:pickVariant("step:child_water", CHILD_WATER_STEPS), -- 799
				vol = 0.46 * slowFactor -- 799
			} -- 799
		end -- 799
		return { -- 801
			path = audio:pickVariant("step:child_moss", CHILD_MOSS_STEPS), -- 801
			vol = 0.36 * slowFactor -- 801
		} -- 801
	end -- 801
	if key == "village" and p.player.x >= p.ox + 540 then -- 803
		return { -- 804
			path = audio:pickVariant("step:child_water", CHILD_WATER_STEPS), -- 804
			vol = 0.42 * slowFactor -- 804
		} -- 804
	end -- 804
	return { -- 806
		path = audio:pickVariant("step:child_stone", CHILD_STONE_STEPS), -- 807
		vol = 0.48 * slowFactor -- 808
	} -- 808
end -- 788
return ____exports -- 788
