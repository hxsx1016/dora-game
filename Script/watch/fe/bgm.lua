-- [ts]: bgm.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 14
local Content = ____Dora.Content -- 14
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
local SOLDIER_STONE_STEPS = {FOL_ROOT .. "step_soldier_stone_1.wav", FOL_ROOT .. "step_soldier_stone_2.wav", FOL_ROOT .. "step_soldier_stone_3.wav"} -- 62
local CHILD_STONE_STEPS = {FOL_ROOT .. "step_child_stone_1.wav", FOL_ROOT .. "step_child_stone_2.wav", FOL_ROOT .. "step_child_stone_3.wav"} -- 67
local CHILD_MOSS_STEPS = {FOL_ROOT .. "step_child_moss_1.wav", FOL_ROOT .. "step_child_moss_2.wav"} -- 72
local CHILD_WATER_STEPS = {FOL_ROOT .. "step_child_water_1.wav", FOL_ROOT .. "step_child_water_2.wav"} -- 76
local RAIDER_SPOT_CUES = {NPC_ROOT .. "raider_spot_1.wav", NPC_ROOT .. "raider_spot_2.wav"} -- 80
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
end -- 89
function SoundscapeDirector.prototype.resetForRoom(self, p) -- 113
	self.boundRoomKey = p.room.key -- 114
	self.stepAccum = 0 -- 115
	self.partnerStepAccum = 0 -- 116
	self.prevOnGround = p.player.onGround -- 117
	self.prevVy = p.player.vy -- 118
	self.prevRollT = p.player.rollT -- 119
	self.prevCrouch = p.player.crouch -- 120
	self.prevCovered = p.player.covered -- 121
	self.prevHasBottle = p.hasBottle -- 122
	self.prevCartAxle = p.cartAxle -- 123
	self.prevPhase = p.phase -- 124
	self.prevWeapon = p.equippedWeapon -- 125
	self.prevOfferCount = #p:getStoryTalentOffers() -- 126
	self.prevEscortState = p.escort.state -- 127
	local ____opt_0 = p.tutorialGuide -- 128
	self.prevTutorialStep = ____opt_0 and ____opt_0.stepCurrent or 0 -- 128
	local ____opt_2 = p.tutorialGuide -- 129
	self.prevTutorialCompleted = (____opt_2 and ____opt_2.completed) == true -- 129
	self.lowHpPulseTimer = 0 -- 130
	self.enemyWarnPrev = {} -- 131
	self.enemyPrevX = {} -- 132
	self.enemyStepAccum = {} -- 133
	local i = 0 -- 134
	do -- 134
		i = 0 -- 135
		while i < #p.enemies do -- 135
			self.enemyPrevX[i] = p.enemies[i + 1].x -- 136
			self.enemyStepAccum[i] = 0 -- 137
			i = i + 1 -- 135
		end -- 135
	end -- 135
	self.gateTarpPlayed = false -- 139
end -- 113
function SoundscapeDirector.prototype.updateMenu(self, screen, audio, epilogueEnding) -- 148
	if epilogueEnding == nil then -- 151
		epilogueEnding = "lamp" -- 151
	end -- 151
	audio:stopBgmLayer(0.4) -- 153
	audio:setBgmManualDuck(1) -- 154
	if screen == "splash" then -- 156
		local spec = BGM_CATALOG.splash -- 157
		audio:setMenuSubscreenMuffled(false) -- 158
		audio:stopMenuAmbience(0.2) -- 159
		audio:playBgm(spec.id, spec.path, { -- 160
			volume = spec.volume, -- 161
			looping = false, -- 162
			loopPoint = 0, -- 163
			fadeIn = spec.fadeIn, -- 164
			restart = not self.lastSplashActive -- 165
		}) -- 165
		self.lastSplashActive = true -- 167
		return -- 168
	end -- 168
	self.lastSplashActive = false -- 170
	if screen == "epilogue" then -- 172
		local spec = epilogueEnding == "reunion" and BGM_CATALOG.ending_m03 or BGM_CATALOG.ending_f03 -- 173
		audio:setMenuSubscreenMuffled(false) -- 174
		audio:stopMenuAmbience(0.35) -- 175
		audio:playBgm(spec.id, spec.path, {volume = spec.volume, looping = spec.looping, loopPoint = spec.loopPoint, fadeIn = 1.2}) -- 176
		return -- 182
	end -- 182
	if screen == "history" then -- 185
		local spec = BGM_CATALOG.museum -- 186
		audio:setMenuSubscreenMuffled(false) -- 187
		audio:stopMenuAmbience(0.35) -- 188
		audio:playBgm(spec.id, spec.path, {volume = 0.68, looping = spec.looping, loopPoint = spec.loopPoint, fadeIn = 1.4}) -- 189
		return -- 195
	end -- 195
	local isSubscreen = screen == "chapters" or screen == "controls" or screen == "saves" or screen == "settings" -- 198
	audio:setMenuSubscreenMuffled(isSubscreen) -- 202
	local titleSpec = BGM_CATALOG.title -- 203
	audio:playBgm(titleSpec.id, titleSpec.path, {volume = titleSpec.volume, looping = titleSpec.looping, loopPoint = titleSpec.loopPoint, fadeIn = titleSpec.fadeIn}) -- 204
	audio:setMenuAmbience(AMB_ROOT .. "title_coastal_night_loop.ogg", isSubscreen and 0.18 or 0.32) -- 210
end -- 148
function SoundscapeDirector.prototype.updatePlay(self, dt, p, view, audio) -- 214
	audio:stopMenuAmbience(0.4) -- 215
	audio:setMenuSubscreenMuffled(false) -- 216
	self.lastSplashActive = false -- 217
	if self.boundRoomKey ~= p.room.key then -- 219
		self:resetForRoom(p) -- 220
	end -- 220
	if p.paused then -- 223
		return -- 224
	end -- 224
	self:syncPlayBgm(p, view, audio) -- 228
	self:syncAdaptiveLayer(p, view, audio) -- 231
	self:syncPlayAmbience(dt, p, view, audio) -- 234
	local inArch = p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 8 and p.player.x <= p.room.arch.x1 + 8 and p.player.y <= p.room.arch.y + p.room.arch.h -- 237
	local inCabinet = p.room.key == "prologue" and (p.phase == "prologue-wait" or p.phase == "prologue-hide") -- 241
	local inDitch = p.room.key == "village" and p.player.crouch and p.player.x >= p.ox + 540 -- 242
	audio:setSpaceMuffled(inArch or inCabinet or inDitch) -- 243
	self:syncFoley(dt, p, view, audio) -- 246
end -- 214
function SoundscapeDirector.prototype.syncPlayBgm(self, p, view, audio) -- 249
	local key = p.room.key -- 250
	local phase = p.phase -- 251
	local desired -- 252
	local manualDuck = 1 -- 253
	if key == "tutorial" then -- 255
		desired = BGM_CATALOG.tutorial -- 256
	elseif view.visualMode == "museum" or key == "museum" then -- 257
		local mp = view.archive.museumPhase -- 258
		if mp == "well_reflect" or mp == "return_cabinet" then -- 259
			desired = BGM_CATALOG.gate_count -- 260
			manualDuck = 0.45 -- 261
		else -- 261
			desired = BGM_CATALOG.museum -- 263
		end -- 263
	elseif key == "prologue" then -- 265
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" then -- 266
			desired = BGM_CATALOG.prologue_alarm -- 267
			if phase == "prologue-hide" then -- 268
				manualDuck = 0.68 -- 269
			end -- 269
		else -- 269
			desired = BGM_CATALOG.prologue -- 272
		end -- 272
	elseif key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" then -- 274
		desired = BGM_CATALOG.street -- 275
	elseif key == "checkpoint" or key == "c1-yard" or key == "c2-granary" then -- 276
		desired = BGM_CATALOG.checkpoint -- 277
	elseif key == "gate" then -- 278
		if phase == "gate-hold" then -- 279
			desired = BGM_CATALOG.gate_siege -- 280
		elseif phase == "gate-idle" then -- 281
			desired = BGM_CATALOG.checkpoint -- 282
			manualDuck = 0.65 -- 283
		elseif phase == "gate-send" or phase == "gate-farewell" then -- 284
			desired = BGM_CATALOG.gate_farewell -- 285
			manualDuck = phase == "gate-farewell" and 0.86 or 1 -- 286
		elseif phase == "gate-count" then -- 287
			desired = BGM_CATALOG.gate_count -- 288
			if view.countNumber >= 18 then -- 289
				manualDuck = 0 -- 290
			elseif view.countNumber >= 15 then -- 291
				manualDuck = 0.32 -- 292
			end -- 292
		elseif phase == "gate-hand" or view.storyRoute == "soldier" and view.gateReunion.completed then -- 294
			desired = BGM_CATALOG.reunion -- 295
		elseif phase == "gate-walk" then -- 296
			desired = view.storyRoute == "soldier" and BGM_CATALOG.reunion or BGM_CATALOG.child_lone -- 297
		else -- 297
			desired = BGM_CATALOG.gate_count -- 299
			manualDuck = 0.4 -- 300
		end -- 300
	elseif key == "gatepath" then -- 302
		desired = BGM_CATALOG.reunion -- 303
	elseif key == "escort3" then -- 304
		desired = BGM_CATALOG.escort_bench -- 305
	elseif key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" then -- 306
		desired = p.escortFailed and BGM_CATALOG.escort_defeat or BGM_CATALOG.escort_combat -- 307
	elseif key == "outside" or key == "village" then -- 308
		desired = BGM_CATALOG.child_lone -- 309
	elseif key == "forest" then -- 310
		desired = p.player.x >= p.ox + 1140 and BGM_CATALOG.creek_dawn or BGM_CATALOG.forest_stalk -- 311
	elseif key == "tower" then -- 312
		local endingActive = phase == "tower-knock" or phase == "tower-given" or phase == "tower-end" -- 313
		if endingActive then -- 314
			desired = view.storyRoute == "soldier" and BGM_CATALOG.ending_m03 or BGM_CATALOG.ending_f03 -- 315
		else -- 315
			desired = BGM_CATALOG.creek_dawn -- 317
			manualDuck = 0.72 -- 318
		end -- 318
	end -- 318
	audio:setBgmManualDuck(manualDuck) -- 322
	if desired == nil then -- 323
		if audio:getCurrentBgmId() ~= "" then -- 324
			audio:stopBgm(1.2) -- 325
		end -- 325
		return -- 327
	end -- 327
	local ____temp_4 -- 329
	if desired.id == "ending_f03" or desired.id == "ending_m03" then -- 329
		____temp_4 = self.prevPhase ~= "tower-knock" and self.prevPhase ~= "tower-given" and self.prevPhase ~= "tower-end" -- 330
	else -- 330
		____temp_4 = desired.id == "gate_siege" and self.prevPhase ~= "gate-hold" -- 331
	end -- 331
	local forceRestart = ____temp_4 -- 329
	audio:playBgm(desired.id, desired.path, { -- 333
		volume = desired.volume, -- 334
		looping = desired.looping, -- 335
		loopPoint = desired.loopPoint, -- 336
		fadeIn = desired.fadeIn, -- 337
		restart = forceRestart -- 338
	}) -- 338
end -- 249
function SoundscapeDirector.prototype.syncAdaptiveLayer(self, p, view, audio) -- 343
	local key = p.room.key -- 344
	if view.visualMode == "museum" or p.escortFailed then -- 345
		audio:stopBgmLayer(0.5) -- 346
		return -- 347
	end -- 347
	local isCombatRoom = key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" or key == "checkpoint" or key == "c1-yard" or key == "c2-granary" or key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" -- 350
	if isCombatRoom then -- 362
		local alive = 0 -- 363
		local anyWarn = false -- 364
		local minDist = 9999 -- 365
		local i = 0 -- 366
		do -- 366
			i = 0 -- 367
			while i < #p.enemies do -- 367
				local en = p.enemies[i + 1] -- 368
				if en.alive and en.kind ~= "target" then -- 369
					alive = alive + 1 -- 370
					if en.warnT > 0 then -- 371
						anyWarn = true -- 372
					end -- 372
					local d = math.abs(en.x - p.player.x) -- 374
					if d < minDist then -- 375
						minDist = d -- 376
					end -- 376
				end -- 376
				i = i + 1 -- 367
			end -- 367
		end -- 367
		local targetMix = 0 -- 380
		if anyWarn then -- 381
			targetMix = 0.92 -- 382
		elseif alive > 0 and minDist < 420 then -- 383
			targetMix = 0.56 -- 384
		elseif alive > 0 and minDist < 680 then -- 385
			targetMix = 0.28 -- 386
		end -- 386
		audio:setBgmLayer( -- 388
			"combat_pulse", -- 388
			LAYER_COMBAT_PULSE, -- 388
			targetMix, -- 388
			0.62, -- 388
			2.8 -- 388
		) -- 388
		return -- 389
	end -- 389
	if key == "village" then -- 392
		local targetMix = 0 -- 393
		if p.scavState == "chase" then -- 394
			targetMix = 0.92 -- 395
		elseif p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 396
			targetMix = 0.38 -- 397
		end -- 397
		audio:setBgmLayer( -- 399
			"stealth_chase", -- 399
			LAYER_STEALTH_CHASE, -- 399
			targetMix, -- 399
			0.68, -- 399
			3.2 -- 399
		) -- 399
		return -- 400
	end -- 400
	if key == "forest" and p.player.x < p.ox + 1140 then -- 403
		local targetMix = 0 -- 404
		if p.dogState == "chase" then -- 405
			targetMix = 0.95 -- 406
		elseif p.dogState == "ear" or p.dogState == "sniff" then -- 407
			targetMix = 0.42 -- 408
		end -- 408
		audio:setBgmLayer( -- 410
			"stealth_chase", -- 410
			LAYER_STEALTH_CHASE, -- 410
			targetMix, -- 410
			0.68, -- 410
			3.2 -- 410
		) -- 410
		return -- 411
	end -- 411
	audio:stopBgmLayer(0.6) -- 414
end -- 343
function SoundscapeDirector.prototype.syncPlayAmbience(self, dt, p, view, audio) -- 417
	local key = p.room.key -- 418
	local phase = p.phase -- 419
	if key == "tutorial" then -- 422
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "title_coastal_night_loop.ogg", 0.16) -- 423
	elseif key == "prologue" and phase ~= "prologue-wake" and view.visualMode ~= "museum" then -- 424
		audio:setSceneAmbience("scene_main_amb", "ambience", "assets/audio/prologue/night_distant_fire.ogg", 0.24) -- 425
	elseif key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" then -- 426
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "street_fire_ember_loop.ogg", 0.34) -- 427
	elseif key == "checkpoint" or key == "c1-yard" or key == "c2-granary" then -- 428
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "checkpoint_wind_chains_loop.ogg", 0.36) -- 429
	elseif key == "gate" and (phase == "gate-idle" or phase == "gate-hold" or phase == "gate-send") then -- 430
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "gate_siege_ambience_loop.ogg", phase == "gate-hold" and 0.42 or 0.28) -- 431
	elseif key == "gatepath" or key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" then -- 432
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_mountain_night_loop.ogg", 0.34) -- 433
	elseif key == "escort3" then -- 434
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_bench_lantern_loop.ogg", 0.38) -- 435
	else -- 435
		audio:stopSceneAmbience("scene_main_amb", 0.3) -- 437
	end -- 437
	if key == "gate" and phase == "gate-hold" then -- 441
		if self.prevPhase ~= "gate-hold" then -- 442
			audio:playFoley( -- 443
				"gate:winch_start", -- 443
				CMB_ROOT .. "gate_winch_start.wav", -- 443
				0.8, -- 443
				-0.25, -- 443
				250 -- 443
			) -- 443
			self.gateTarpPlayed = false -- 444
		end -- 444
		local progress = clamp01(p.gateTick / 2700) -- 446
		audio:setSceneAmbience("scene_winch_chain", "ambience", AMB_ROOT .. "gate_winch_chain_loop.ogg", 0.26 + progress * 0.16) -- 447
		if not self.gateTarpPlayed and p.gateTick >= 720 then -- 448
			self.gateTarpPlayed = true -- 449
			audio:playFoley( -- 450
				"gate:tarp_fall", -- 450
				CMB_ROOT .. "gate_tarp_fall.wav", -- 450
				0.72, -- 450
				0.18, -- 450
				500 -- 450
			) -- 450
		end -- 450
	else -- 450
		if key == "gate" and self.prevPhase == "gate-hold" and phase == "gate-send" then -- 453
			audio:playFoley( -- 454
				"gate:winch_lock", -- 454
				CMB_ROOT .. "gate_winch_lock.wav", -- 454
				0.88, -- 454
				-0.1, -- 454
				250 -- 454
			) -- 454
		end -- 454
		audio:stopSceneAmbience("scene_winch_chain", 0.25) -- 456
	end -- 456
	local nearCulvert = p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 40 and p.player.x <= p.room.arch.x1 + 40 or key == "village" and p.player.x >= p.ox + 520 or key == "forest" and p.player.x >= p.ox + 830 and p.player.x <= p.ox + 1230 -- 460
	if nearCulvert and view.visualMode ~= "museum" then -- 463
		audio:setSceneAmbience("scene_culvert_drip", "water", AMB_ROOT .. "culvert_drip_echo_loop.ogg", 0.3) -- 464
	else -- 464
		audio:stopSceneAmbience("scene_culvert_drip", 0.35) -- 466
	end -- 466
	if key ~= "outside" and p.room.cart.bodyW > 0 and dt > 0.0001 then -- 470
		local speed = math.abs(p.cartAxle - self.prevCartAxle) / dt -- 471
		if speed > 4 then -- 472
			local vol = math.min(0.46, 0.18 + speed / 64 * 0.28) -- 473
			audio:setSceneAmbience("scene_cart_wheel", "ambience", "assets/audio/child/cart_wheel_loop.wav", vol) -- 474
		else -- 474
			audio:stopSceneAmbience("scene_cart_wheel", 0.12) -- 476
		end -- 476
	else -- 476
		audio:stopSceneAmbience("scene_cart_wheel", 0.12) -- 479
	end -- 479
	self.prevCartAxle = p.cartAxle -- 481
end -- 417
function SoundscapeDirector.prototype.syncFoley(self, dt, p, view, audio) -- 484
	local key = p.room.key -- 485
	local inCutscene = view.visualMode == "museum" or key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-give") or key == "gate" and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") -- 486
	if key == "tutorial" and p.tutorialGuide ~= nil then -- 492
		local curStep = p.tutorialGuide.stepCurrent -- 493
		local done = p.tutorialGuide.completed -- 494
		if self.prevTutorialStep > 0 and curStep > self.prevTutorialStep or done and not self.prevTutorialCompleted then -- 495
			audio:playUi("ui:tutorial_clear", UI_ROOT .. "segment_clear.wav", 0.72, 0.25) -- 496
		end -- 496
		self.prevTutorialStep = curStep -- 498
		self.prevTutorialCompleted = done -- 499
	end -- 499
	local offerCount = #p:getStoryTalentOffers() -- 503
	if offerCount > 0 and self.prevOfferCount == 0 then -- 504
		audio:playUi("ui:talent_appear", UI_ROOT .. "talent_appear.wav", 0.72, 0.2) -- 505
	end -- 505
	self.prevOfferCount = offerCount -- 507
	if not p.craftBench.active and self.prevWeapon ~= "" and p.equippedWeapon ~= self.prevWeapon then -- 510
		audio:playFoley( -- 511
			"weapon:switch", -- 511
			CMB_ROOT .. "weapon_switch_artifact.wav", -- 511
			0.78, -- 511
			0, -- 511
			140 -- 511
		) -- 511
	end -- 511
	self.prevWeapon = p.equippedWeapon -- 513
	if (key == "village" or key == "tutorial") and p.hasBottle and not self.prevHasBottle then -- 516
		audio:playFoley( -- 517
			"village:bottle_pickup", -- 517
			FOL_ROOT .. "bottle_pickup.wav", -- 517
			0.76, -- 517
			audio:panForWorldX(p.player.x), -- 517
			180 -- 517
		) -- 517
	end -- 517
	self.prevHasBottle = p.hasBottle -- 519
	if self.prevEscortState == "calming" and p.escort.state == "follow" then -- 522
		local sighPath = NPC_ROOT .. "xiaoman_calm_sigh.wav" -- 523
		if Content:exist(sighPath) then -- 524
			audio:playNpcCue( -- 525
				"npc:xiaoman_calm", -- 525
				sighPath, -- 525
				0.64, -- 525
				audio:panForWorldX(p.partner.x), -- 525
				400, -- 525
				"voice" -- 525
			) -- 525
		end -- 525
	end -- 525
	self.prevEscortState = p.escort.state -- 528
	local lowHpWarning = not inCutscene and not p.childMode and not p.escortFailed and key ~= "tutorial" and (p.hp == 1 and p.maxHp >= 2 or key == "gate" and p.phase == "gate-hold" and p.hp * 100 < 80 * math.max(1, p.maxHp)) -- 531
	if lowHpWarning and dt > 0 then -- 536
		self.lowHpPulseTimer = self.lowHpPulseTimer + dt -- 537
		if self.lowHpPulseTimer >= 1.05 then -- 538
			self.lowHpPulseTimer = 0 -- 539
			audio:playFoley( -- 540
				"combat:low_hp_hb", -- 540
				"assets/audio/prologue/heartbeat.wav", -- 540
				0.3, -- 540
				0, -- 540
				900 -- 540
			) -- 540
		end -- 540
	else -- 540
		self.lowHpPulseTimer = 0.75 -- 543
	end -- 543
	self:syncLocomotionAndCombatFoley(dt, p, audio, inCutscene) -- 546
	self.prevPhase = p.phase -- 547
end -- 484
function SoundscapeDirector.prototype.syncLocomotionAndCombatFoley(self, dt, p, audio, suppressLocomotion) -- 550
	local a = p.player -- 551
	local pan = audio:panForWorldX(a.x) -- 552
	if not suppressLocomotion and dt > 0 then -- 554
		if a.rollT > 0 and self.prevRollT <= 0 then -- 556
			audio:playFoley( -- 557
				"foley:roll", -- 557
				FOL_ROOT .. "soldier_roll.wav", -- 557
				0.74, -- 557
				pan, -- 557
				220 -- 557
			) -- 557
		end -- 557
		if not a.onGround and self.prevOnGround and a.vy > 80 then -- 561
			local jPath = p.childMode and FOL_ROOT .. "jump_child.wav" or FOL_ROOT .. "jump_soldier.wav" -- 562
			audio:playFoley( -- 563
				"foley:jump", -- 563
				jPath, -- 563
				0.56, -- 563
				pan, -- 563
				160 -- 563
			) -- 563
		elseif a.onGround and not self.prevOnGround and self.prevVy < -60 then -- 564
			local lPath = p.childMode and FOL_ROOT .. "land_child.wav" or FOL_ROOT .. "land_soldier.wav" -- 565
			local impactVol = clamp01(0.36 + math.min( -- 566
				1, -- 566
				math.abs(self.prevVy) / 420 -- 566
			) * 0.42) -- 566
			audio:playFoley( -- 567
				"foley:land", -- 567
				lPath, -- 567
				impactVol, -- 567
				pan, -- 567
				120 -- 567
			) -- 567
		end -- 567
		if a.crouch and not self.prevCrouch and a.onGround then -- 571
			audio:playFoley( -- 572
				"foley:crouch", -- 572
				FOL_ROOT .. "crouch_rustle.wav", -- 572
				0.34, -- 572
				pan, -- 572
				180 -- 572
			) -- 572
		elseif a.covered and not self.prevCovered and a.onGround then -- 573
			audio:playFoley( -- 574
				"foley:cover", -- 574
				FOL_ROOT .. "crouch_rustle.wav", -- 574
				0.26, -- 574
				pan, -- 574
				220 -- 574
			) -- 574
		end -- 574
		local speedX = math.abs(a.vx) -- 578
		if a.onGround and a.rollT <= 0 and speedX > 12 then -- 579
			self.stepAccum = self.stepAccum + speedX * dt -- 580
			local stride = p.childMode and (a.crouch and 26 or 34) or 48 -- 581
			if self.stepAccum >= stride then -- 582
				self.stepAccum = self.stepAccum - stride -- 583
				local stepInfo = self:pickPlayerFootstep(p, audio) -- 584
				audio:playFoley( -- 585
					"foley:step", -- 585
					stepInfo.path, -- 585
					stepInfo.vol, -- 585
					pan, -- 585
					140 -- 585
				) -- 585
			end -- 585
		elseif speedX <= 4 then -- 587
			self.stepAccum = math.min(self.stepAccum, 16) -- 588
		end -- 588
		if not p.childMode and not p.carryOn and p.partner.alive and math.abs(p.partner.vx) > 8 then -- 592
			self.partnerStepAccum = self.partnerStepAccum + math.abs(p.partner.vx) * dt -- 593
			if self.partnerStepAccum >= 34 then -- 594
				self.partnerStepAccum = self.partnerStepAccum - 34 -- 595
				local dist = math.abs(p.partner.x - a.x) -- 596
				if dist < 460 then -- 597
					local atten = clamp01(1 - dist / 460) -- 598
					local baseVol = p.room.key == "gatepath" and 0.46 or 0.34 -- 599
					local cPath = audio:pickVariant("step:partner", CHILD_STONE_STEPS) -- 600
					audio:playFoley( -- 601
						"foley:partner_step", -- 601
						cPath, -- 601
						baseVol * (0.35 + 0.65 * atten), -- 601
						audio:panForWorldX(p.partner.x), -- 601
						150 -- 601
					) -- 601
				end -- 601
			end -- 601
		end -- 601
	end -- 601
	local i = 0 -- 608
	do -- 608
		i = 0 -- 609
		while i < #p.enemies do -- 609
			local en = p.enemies[i + 1] -- 610
			local warnNow = en.alive and en.warnT > 0 -- 611
			local warnWas = self.enemyWarnPrev[i] == true -- 612
			if warnNow and not warnWas then -- 613
				local enPan = audio:panForWorldX(en.x) -- 614
				audio:playFoley( -- 615
					"combat:enemy_warn:" .. tostring(i), -- 615
					CMB_ROOT .. "enemy_warn.wav", -- 615
					0.68, -- 615
					enPan, -- 615
					300 -- 615
				) -- 615
				if en.kind ~= "target" then -- 616
					local spotPath = audio:pickVariant("npc:raider_spot", RAIDER_SPOT_CUES) -- 617
					if Content:exist(spotPath) then -- 618
						audio:playNpcCue( -- 619
							"npc:raider_spot:" .. tostring(i), -- 619
							spotPath, -- 619
							0.56, -- 619
							enPan, -- 619
							1800, -- 619
							"sfx" -- 619
						) -- 619
					end -- 619
				end -- 619
			end -- 619
			self.enemyWarnPrev[i] = warnNow -- 623
			if not suppressLocomotion and en.alive and en.kind ~= "target" then -- 625
				local prevX = self.enemyPrevX[i] or en.x -- 626
				local dx = math.abs(en.x - prevX) -- 627
				if dx > 0.05 then -- 628
					local acc = (self.enemyStepAccum[i] or 0) + dx -- 629
					if acc >= 46 then -- 630
						self.enemyStepAccum[i] = acc - 46 -- 631
						local dist = math.abs(en.x - a.x) -- 632
						if dist < 420 then -- 633
							local atten = clamp01(1 - dist / 420) -- 634
							local stepPath = audio:pickVariant("step:enemy", SOLDIER_STONE_STEPS) -- 635
							audio:playFoley( -- 636
								"npc:enemy_step:" .. tostring(i), -- 636
								stepPath, -- 636
								0.2 + 0.28 * atten, -- 636
								audio:panForWorldX(en.x), -- 636
								240 -- 636
							) -- 636
						end -- 636
					else -- 636
						self.enemyStepAccum[i] = acc -- 639
					end -- 639
				end -- 639
				self.enemyPrevX[i] = en.x -- 642
			end -- 642
			i = i + 1 -- 609
		end -- 609
	end -- 609
	self.prevOnGround = a.onGround -- 646
	self.prevVy = a.vy -- 647
	self.prevRollT = a.rollT -- 648
	self.prevCrouch = a.crouch -- 649
	self.prevCovered = a.covered -- 650
end -- 550
function SoundscapeDirector.prototype.pickPlayerFootstep(self, p, audio) -- 653
	if not p.childMode then -- 654
		return { -- 655
			path = audio:pickVariant("step:soldier_stone", SOLDIER_STONE_STEPS), -- 656
			vol = p.player.crouch and 0.34 or 0.54 -- 657
		} -- 657
	end -- 657
	local key = p.room.key -- 660
	local slowFactor = p.player.crouch and 0.52 or (math.abs(p.player.vx) <= 95 and 0.68 or 1) -- 661
	if key == "forest" then -- 662
		if p.player.x >= p.ox + 1310 then -- 663
			return { -- 664
				path = audio:pickVariant("step:child_water", CHILD_WATER_STEPS), -- 664
				vol = 0.46 * slowFactor -- 664
			} -- 664
		end -- 664
		return { -- 666
			path = audio:pickVariant("step:child_moss", CHILD_MOSS_STEPS), -- 666
			vol = 0.36 * slowFactor -- 666
		} -- 666
	end -- 666
	if key == "village" and p.player.x >= p.ox + 540 then -- 668
		return { -- 669
			path = audio:pickVariant("step:child_water", CHILD_WATER_STEPS), -- 669
			vol = 0.42 * slowFactor -- 669
		} -- 669
	end -- 669
	return { -- 671
		path = audio:pickVariant("step:child_stone", CHILD_STONE_STEPS), -- 672
		vol = 0.48 * slowFactor -- 673
	} -- 673
end -- 653
return ____exports -- 653
