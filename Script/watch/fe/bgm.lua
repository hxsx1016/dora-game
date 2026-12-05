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
	local inCabinet = p.room.key == "prologue" and (p.phase == "prologue-wait" or p.phase == "prologue-hide") -- 249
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
	elseif key == "prologue" then -- 273
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" then -- 274
			desired = BGM_CATALOG.prologue_alarm -- 275
			if phase == "prologue-hide" then -- 276
				manualDuck = 0.68 -- 277
			end -- 277
		else -- 277
			desired = BGM_CATALOG.prologue -- 280
		end -- 280
	elseif key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" then -- 282
		desired = BGM_CATALOG.street -- 283
	elseif key == "checkpoint" or key == "c1-yard" or key == "c2-granary" then -- 284
		desired = BGM_CATALOG.checkpoint -- 285
	elseif key == "gate" then -- 286
		if phase == "gate-hold" then -- 287
			desired = BGM_CATALOG.gate_siege -- 288
		elseif phase == "gate-idle" then -- 289
			desired = BGM_CATALOG.checkpoint -- 290
			manualDuck = 0.65 -- 291
		elseif phase == "gate-send" or phase == "gate-farewell" then -- 292
			desired = BGM_CATALOG.gate_farewell -- 293
			manualDuck = phase == "gate-farewell" and 0.86 or 1 -- 294
		elseif phase == "gate-count" then -- 295
			desired = BGM_CATALOG.gate_count -- 296
			if view.countNumber >= 18 then -- 297
				manualDuck = 0 -- 298
			elseif view.countNumber >= 15 then -- 299
				manualDuck = 0.32 -- 300
			end -- 300
		elseif phase == "gate-hand" or view.storyRoute == "soldier" and view.gateReunion.completed then -- 302
			desired = BGM_CATALOG.reunion -- 303
		elseif phase == "gate-walk" then -- 304
			desired = view.storyRoute == "soldier" and BGM_CATALOG.reunion or BGM_CATALOG.child_lone -- 305
		else -- 305
			desired = BGM_CATALOG.gate_count -- 307
			manualDuck = 0.4 -- 308
		end -- 308
	elseif key == "gatepath" then -- 310
		desired = BGM_CATALOG.reunion -- 311
	elseif key == "escort3" then -- 312
		desired = BGM_CATALOG.escort_bench -- 313
	elseif key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" then -- 314
		desired = p.escortFailed and BGM_CATALOG.escort_defeat or BGM_CATALOG.escort_combat -- 315
	elseif key == "outside" or key == "village" then -- 316
		desired = BGM_CATALOG.child_lone -- 317
	elseif key == "forest" then -- 318
		desired = p.player.x >= p.ox + 1140 and BGM_CATALOG.creek_dawn or BGM_CATALOG.forest_stalk -- 319
	elseif key == "tower" then -- 320
		local endingActive = phase == "tower-knock" or phase == "tower-given" or phase == "tower-end" -- 321
		if endingActive then -- 322
			desired = view.storyRoute == "soldier" and BGM_CATALOG.ending_m03 or BGM_CATALOG.ending_f03 -- 323
		else -- 323
			desired = BGM_CATALOG.creek_dawn -- 325
			manualDuck = 0.72 -- 326
		end -- 326
	end -- 326
	audio:setBgmManualDuck(manualDuck) -- 330
	if desired == nil then -- 331
		if audio:getCurrentBgmId() ~= "" then -- 332
			audio:stopBgm(1.2) -- 333
		end -- 333
		return -- 335
	end -- 335
	local ____temp_4 -- 337
	if desired.id == "ending_f03" or desired.id == "ending_m03" then -- 337
		____temp_4 = self.prevPhase ~= "tower-knock" and self.prevPhase ~= "tower-given" and self.prevPhase ~= "tower-end" -- 338
	else -- 338
		____temp_4 = desired.id == "gate_siege" and self.prevPhase ~= "gate-hold" -- 339
	end -- 339
	local forceRestart = ____temp_4 -- 337
	audio:playBgm(desired.id, desired.path, { -- 341
		volume = desired.volume, -- 342
		looping = desired.looping, -- 343
		loopPoint = desired.loopPoint, -- 344
		fadeIn = desired.fadeIn, -- 345
		restart = forceRestart -- 346
	}) -- 346
end -- 257
function SoundscapeDirector.prototype.syncAdaptiveLayer(self, p, view, audio) -- 351
	local key = p.room.key -- 352
	if view.visualMode == "museum" or p.escortFailed then -- 353
		audio:stopBgmLayer(0.5) -- 354
		return -- 355
	end -- 355
	local isCombatRoom = key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" or key == "checkpoint" or key == "c1-yard" or key == "c2-granary" or key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" -- 358
	if isCombatRoom then -- 370
		local alive = 0 -- 371
		local anyWarn = false -- 372
		local minDist = 9999 -- 373
		local i = 0 -- 374
		do -- 374
			i = 0 -- 375
			while i < #p.enemies do -- 375
				local en = p.enemies[i + 1] -- 376
				if en.alive and en.kind ~= "target" then -- 377
					alive = alive + 1 -- 378
					if en.warnT > 0 then -- 379
						anyWarn = true -- 380
					end -- 380
					local d = math.abs(en.x - p.player.x) -- 382
					if d < minDist then -- 383
						minDist = d -- 384
					end -- 384
				end -- 384
				i = i + 1 -- 375
			end -- 375
		end -- 375
		local targetMix = 0 -- 388
		if anyWarn then -- 389
			targetMix = 0.92 -- 390
		elseif alive > 0 and minDist < 420 then -- 391
			targetMix = 0.56 -- 392
		elseif alive > 0 and minDist < 680 then -- 393
			targetMix = 0.28 -- 394
		end -- 394
		audio:setBgmLayer( -- 396
			"combat_pulse", -- 396
			LAYER_COMBAT_PULSE, -- 396
			targetMix, -- 396
			0.62, -- 396
			2.8 -- 396
		) -- 396
		return -- 397
	end -- 397
	if key == "village" then -- 400
		local targetMix = 0 -- 401
		if p.scavState == "chase" then -- 402
			targetMix = 0.92 -- 403
		elseif p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 404
			targetMix = 0.38 -- 405
		end -- 405
		audio:setBgmLayer( -- 407
			"stealth_chase", -- 407
			LAYER_STEALTH_CHASE, -- 407
			targetMix, -- 407
			0.68, -- 407
			3.2 -- 407
		) -- 407
		return -- 408
	end -- 408
	if key == "forest" and p.player.x < p.ox + 1140 then -- 411
		local targetMix = 0 -- 412
		if p.dogState == "chase" then -- 413
			targetMix = 0.95 -- 414
		elseif p.dogState == "ear" or p.dogState == "sniff" then -- 415
			targetMix = 0.42 -- 416
		end -- 416
		audio:setBgmLayer( -- 418
			"stealth_chase", -- 418
			LAYER_STEALTH_CHASE, -- 418
			targetMix, -- 418
			0.68, -- 418
			3.2 -- 418
		) -- 418
		return -- 419
	end -- 419
	audio:stopBgmLayer(0.6) -- 422
end -- 351
function SoundscapeDirector.prototype.syncPlayAmbience(self, dt, p, view, audio) -- 425
	local key = p.room.key -- 426
	local phase = p.phase -- 427
	if key == "tutorial" then -- 430
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "title_coastal_night_loop.ogg", 0.16) -- 431
	elseif key == "prologue" and phase ~= "prologue-wake" and view.visualMode ~= "museum" then -- 432
		audio:setSceneAmbience("scene_main_amb", "ambience", "assets/audio/prologue/night_distant_fire.ogg", 0.24) -- 433
	elseif key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" then -- 434
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "street_fire_ember_loop.ogg", 0.34) -- 435
	elseif key == "checkpoint" or key == "c1-yard" or key == "c2-granary" then -- 436
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "checkpoint_wind_chains_loop.ogg", 0.36) -- 437
	elseif key == "gate" and (phase == "gate-idle" or phase == "gate-hold" or phase == "gate-send") then -- 438
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 439
		local ambPath = phase == "gate-send" and gateWounded and "assets/audio/prologue/night_distant_fire.ogg" or AMB_ROOT .. "gate_siege_ambience_loop.ogg" -- 440
		local ambVol = phase == "gate-hold" and 0.42 or (gateWounded and 0.38 or 0.28) -- 443
		audio:setSceneAmbience("scene_main_amb", "ambience", ambPath, ambVol) -- 444
	elseif key == "gatepath" or key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" then -- 445
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_mountain_night_loop.ogg", 0.34) -- 446
	elseif key == "escort3" then -- 447
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_bench_lantern_loop.ogg", 0.38) -- 448
	else -- 448
		audio:stopSceneAmbience("scene_main_amb", 0.3) -- 450
	end -- 450
	if key == "gate" and phase == "gate-hold" then -- 454
		if self.prevPhase ~= "gate-hold" then -- 455
			audio:playFoley( -- 456
				"gate:winch_start", -- 456
				CMB_ROOT .. "gate_winch_start.wav", -- 456
				0.8, -- 456
				-0.25, -- 456
				250 -- 456
			) -- 456
			self.gateTarpPlayed = false -- 457
		end -- 457
		local progress = clamp01(p.gateTick / 2700) -- 459
		audio:setSceneAmbience("scene_winch_chain", "ambience", AMB_ROOT .. "gate_winch_chain_loop.ogg", 0.26 + progress * 0.16) -- 460
		if not self.gateTarpPlayed and p.gateTick >= 720 then -- 461
			self.gateTarpPlayed = true -- 462
			audio:playFoley( -- 463
				"gate:tarp_fall", -- 463
				CMB_ROOT .. "gate_tarp_fall.wav", -- 463
				0.72, -- 463
				0.18, -- 463
				500 -- 463
			) -- 463
		end -- 463
	else -- 463
		if key == "gate" and self.prevPhase == "gate-hold" and phase == "gate-send" then -- 466
			audio:playFoley( -- 467
				"gate:winch_lock", -- 467
				CMB_ROOT .. "gate_winch_lock.wav", -- 467
				0.88, -- 467
				-0.1, -- 467
				250 -- 467
			) -- 467
		end -- 467
		audio:stopSceneAmbience("scene_winch_chain", 0.25) -- 469
	end -- 469
	local nearCulvert = p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 40 and p.player.x <= p.room.arch.x1 + 40 or key == "village" and p.player.x >= p.ox + 520 or key == "forest" and p.player.x >= p.ox + 830 and p.player.x <= p.ox + 1230 -- 473
	if nearCulvert and view.visualMode ~= "museum" then -- 476
		audio:setSceneAmbience("scene_culvert_drip", "water", AMB_ROOT .. "culvert_drip_echo_loop.ogg", 0.3) -- 477
	else -- 477
		audio:stopSceneAmbience("scene_culvert_drip", 0.35) -- 479
	end -- 479
	if key ~= "outside" and p.room.cart.bodyW > 0 and dt > 0.0001 then -- 483
		local speed = math.abs(p.cartAxle - self.prevCartAxle) / dt -- 484
		if speed > 4 then -- 485
			local vol = math.min(0.46, 0.18 + speed / 64 * 0.28) -- 486
			audio:setSceneAmbience("scene_cart_wheel", "ambience", "assets/audio/child/cart_wheel_loop.wav", vol) -- 487
		else -- 487
			audio:stopSceneAmbience("scene_cart_wheel", 0.12) -- 489
		end -- 489
	else -- 489
		audio:stopSceneAmbience("scene_cart_wheel", 0.12) -- 492
	end -- 492
	self.prevCartAxle = p.cartAxle -- 494
end -- 425
function SoundscapeDirector.prototype.syncFoley(self, dt, p, view, audio) -- 497
	local key = p.room.key -- 498
	local inCutscene = view.visualMode == "museum" or key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-give") or key == "gate" and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") -- 499
	if key == "tutorial" and p.tutorialGuide ~= nil then -- 505
		local curStep = p.tutorialGuide.stepCurrent -- 506
		local done = p.tutorialGuide.completed -- 507
		if self.prevTutorialStep > 0 and curStep > self.prevTutorialStep or done and not self.prevTutorialCompleted then -- 508
			audio:playUi("ui:tutorial_clear", UI_ROOT .. "segment_clear.wav", 0.72, 0.25) -- 509
		end -- 509
		self.prevTutorialStep = curStep -- 511
		self.prevTutorialCompleted = done -- 512
	end -- 512
	local offerCount = #p:getStoryTalentOffers() -- 516
	if offerCount > 0 and self.prevOfferCount == 0 then -- 517
		audio:playUi("ui:talent_appear", UI_ROOT .. "talent_appear.wav", 0.72, 0.2) -- 518
	end -- 518
	self.prevOfferCount = offerCount -- 520
	if not p.craftBench.active and self.prevWeapon ~= "" and p.equippedWeapon ~= self.prevWeapon then -- 523
		audio:playFoley( -- 524
			"weapon:switch", -- 524
			CMB_ROOT .. "weapon_switch_artifact.wav", -- 524
			0.78, -- 524
			0, -- 524
			140 -- 524
		) -- 524
	end -- 524
	self.prevWeapon = p.equippedWeapon -- 526
	if (key == "village" or key == "tutorial") and p.hasBottle and not self.prevHasBottle then -- 529
		audio:playFoley( -- 530
			"village:bottle_pickup", -- 530
			FOL_ROOT .. "bottle_pickup.wav", -- 530
			0.76, -- 530
			audio:panForWorldX(p.player.x), -- 530
			180 -- 530
		) -- 530
	end -- 530
	self.prevHasBottle = p.hasBottle -- 532
	if self.prevEscortState == "calming" and p.escort.state == "follow" then -- 535
		local sighPath = NPC_ROOT .. "xiaoman_calm_sigh.wav" -- 536
		if Content:exist(sighPath) then -- 537
			audio:playNpcCue( -- 538
				"npc:xiaoman_calm", -- 538
				sighPath, -- 538
				0.64, -- 538
				audio:panForWorldX(p.partner.x), -- 538
				400, -- 538
				"voice" -- 538
			) -- 538
		end -- 538
	end -- 538
	self.prevEscortState = p.escort.state -- 541
	local lowHpWarning = not inCutscene and not p.childMode and not p.escortFailed and key ~= "tutorial" and (p.hp == 1 and p.maxHp >= 2 or key == "gate" and p.phase == "gate-hold" and p.hp * 100 < GATE_ROUTE_PERCENT * math.max(1, p.maxHp)) -- 544
	if lowHpWarning and dt > 0 then -- 549
		self.lowHpPulseTimer = self.lowHpPulseTimer + dt -- 550
		if self.lowHpPulseTimer >= 1.05 then -- 551
			self.lowHpPulseTimer = 0 -- 552
			audio:playFoley( -- 553
				"combat:low_hp_hb", -- 553
				"assets/audio/prologue/heartbeat.wav", -- 553
				0.3, -- 553
				0, -- 553
				900 -- 553
			) -- 553
		end -- 553
	else -- 553
		self.lowHpPulseTimer = 0.75 -- 556
	end -- 556
	if dt > 0 and key == "village" and p.childMode and p.player.crouch and p.room.scavenger ~= nil then -- 560
		local underTable = p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 561
		local scavDist = math.abs(p.scavX - p.player.x) -- 562
		local scavDanger = p.scavState == "chase" or p.scavState == "turn" or scavDist <= 220 -- 563
		if underTable and scavDanger then -- 564
			self.undertableHeartbeatCd = self.undertableHeartbeatCd - dt -- 565
			if self.undertableHeartbeatCd <= 0 then -- 566
				local panic = clamp01(1 - scavDist / 240) -- 567
				audio:playFoley( -- 568
					"village:undertable_heartbeat", -- 569
					"assets/audio/prologue/heartbeat.wav", -- 570
					0.32 + panic * 0.28, -- 571
					0, -- 572
					420 -- 573
				) -- 573
				self.undertableHeartbeatCd = 0.88 - panic * 0.3 -- 575
			end -- 575
		else -- 575
			self.undertableHeartbeatCd = math.min(self.undertableHeartbeatCd, 0.2) -- 578
		end -- 578
	else -- 578
		self.undertableHeartbeatCd = 0 -- 581
	end -- 581
	if dt > 0 and p.childMode and not inCutscene and (key == "outside" or key == "village" or key == "forest") then -- 585
		local moving = math.abs(p.player.vx) > 6 or math.abs(p.player.depthSpeed) > 6 or not p.player.onGround or p.gripping or p.aimHold > 0 -- 586
		if moving then -- 587
			self.childIdleSec = 0 -- 588
			self.childSelfKnockPending = -1 -- 589
		else -- 589
			self.childIdleSec = self.childIdleSec + dt -- 591
			if self.childSelfKnockCd > 0 then -- 592
				self.childSelfKnockCd = math.max(0, self.childSelfKnockCd - dt) -- 593
			end -- 593
			if self.childSelfKnockPending >= 0 then -- 595
				self.childSelfKnockPending = self.childSelfKnockPending - dt -- 596
				if self.childSelfKnockPending <= 0 then -- 597
					self.childSelfKnockPending = -1 -- 598
					audio:playFoley( -- 599
						"child:self_knock_2", -- 599
						"assets/audio/sfx/knock.wav", -- 599
						0.22, -- 599
						audio:panForWorldX(p.player.x), -- 599
						120 -- 599
					) -- 599
				end -- 599
			elseif self.childIdleSec >= 3.2 and self.childSelfKnockCd <= 0 then -- 601
				audio:playFoley( -- 602
					"child:self_knock_1", -- 602
					"assets/audio/sfx/knock.wav", -- 602
					0.2, -- 602
					audio:panForWorldX(p.player.x), -- 602
					120 -- 602
				) -- 602
				self.childSelfKnockPending = 0.22 -- 603
				self.childSelfKnockCd = 9.5 -- 604
			end -- 604
		end -- 604
	else -- 604
		self.childIdleSec = 0 -- 608
		self.childSelfKnockPending = -1 -- 609
	end -- 609
	self:syncLocomotionAndCombatFoley(dt, p, audio, inCutscene) -- 612
	self.prevPhase = p.phase -- 613
end -- 497
function SoundscapeDirector.prototype.syncLocomotionAndCombatFoley(self, dt, p, audio, suppressLocomotion) -- 616
	local a = p.player -- 617
	local pan = audio:panForWorldX(a.x) -- 618
	if not suppressLocomotion and dt > 0 then -- 620
		if a.rollT > 0 and self.prevRollT <= 0 then -- 622
			audio:playFoley( -- 623
				"foley:roll", -- 623
				FOL_ROOT .. "soldier_roll.wav", -- 623
				0.74, -- 623
				pan, -- 623
				220 -- 623
			) -- 623
		end -- 623
		if not a.onGround and self.prevOnGround and a.vy > 80 then -- 627
			local jPath = p.childMode and FOL_ROOT .. "jump_child.wav" or FOL_ROOT .. "jump_soldier.wav" -- 628
			audio:playFoley( -- 629
				"foley:jump", -- 629
				jPath, -- 629
				0.56, -- 629
				pan, -- 629
				160 -- 629
			) -- 629
		elseif a.onGround and not self.prevOnGround and self.prevVy < -60 then -- 630
			local lPath = p.childMode and FOL_ROOT .. "land_child.wav" or FOL_ROOT .. "land_soldier.wav" -- 631
			local impactVol = clamp01(0.36 + math.min( -- 632
				1, -- 632
				math.abs(self.prevVy) / 420 -- 632
			) * 0.42) -- 632
			audio:playFoley( -- 633
				"foley:land", -- 633
				lPath, -- 633
				impactVol, -- 633
				pan, -- 633
				120 -- 633
			) -- 633
		end -- 633
		if a.crouch and not self.prevCrouch and a.onGround then -- 637
			audio:playFoley( -- 638
				"foley:crouch", -- 638
				FOL_ROOT .. "crouch_rustle.wav", -- 638
				0.34, -- 638
				pan, -- 638
				180 -- 638
			) -- 638
		elseif a.covered and not self.prevCovered and a.onGround then -- 639
			audio:playFoley( -- 640
				"foley:cover", -- 640
				FOL_ROOT .. "crouch_rustle.wav", -- 640
				0.26, -- 640
				pan, -- 640
				220 -- 640
			) -- 640
		end -- 640
		local speedX = math.abs(a.vx) -- 644
		if a.onGround and a.rollT <= 0 and speedX > 12 then -- 645
			self.stepAccum = self.stepAccum + speedX * dt -- 646
			local stride = p.childMode and (a.crouch and 26 or 34) or 48 -- 647
			if self.stepAccum >= stride then -- 648
				self.stepAccum = self.stepAccum - stride -- 649
				local stepInfo = self:pickPlayerFootstep(p, audio) -- 650
				audio:playFoley( -- 651
					"foley:step", -- 651
					stepInfo.path, -- 651
					stepInfo.vol, -- 651
					pan, -- 651
					140 -- 651
				) -- 651
			end -- 651
		elseif speedX <= 4 then -- 653
			self.stepAccum = math.min(self.stepAccum, 16) -- 654
		end -- 654
		if not p.childMode and not p.carryOn and p.partner.alive and math.abs(p.partner.vx) > 8 then -- 658
			self.partnerStepAccum = self.partnerStepAccum + math.abs(p.partner.vx) * dt -- 659
			if self.partnerStepAccum >= 34 then -- 660
				self.partnerStepAccum = self.partnerStepAccum - 34 -- 661
				local dist = math.abs(p.partner.x - a.x) -- 662
				if dist < 460 then -- 663
					local atten = clamp01(1 - dist / 460) -- 664
					local baseVol = p.room.key == "gatepath" and 0.46 or 0.34 -- 665
					local cPath = audio:pickVariant("step:partner", CHILD_STONE_STEPS) -- 666
					audio:playFoley( -- 667
						"foley:partner_step", -- 667
						cPath, -- 667
						baseVol * (0.35 + 0.65 * atten), -- 667
						audio:panForWorldX(p.partner.x), -- 667
						150 -- 667
					) -- 667
				end -- 667
			end -- 667
		end -- 667
	end -- 667
	local i = 0 -- 674
	do -- 674
		i = 0 -- 675
		while i < #p.enemies do -- 675
			local en = p.enemies[i + 1] -- 676
			local warnNow = en.alive and en.warnT > 0 -- 677
			local warnWas = self.enemyWarnPrev[i] == true -- 678
			if warnNow and not warnWas then -- 679
				local enPan = audio:panForWorldX(en.x) -- 680
				audio:playFoley( -- 681
					"combat:enemy_warn:" .. tostring(i), -- 681
					CMB_ROOT .. "enemy_warn.wav", -- 681
					0.68, -- 681
					enPan, -- 681
					300 -- 681
				) -- 681
				if en.kind ~= "target" then -- 682
					local spotPath = audio:pickVariant("npc:raider_spot", RAIDER_SPOT_CUES) -- 683
					if Content:exist(spotPath) then -- 684
						audio:playNpcCue( -- 685
							"npc:raider_spot:" .. tostring(i), -- 685
							spotPath, -- 685
							0.56, -- 685
							enPan, -- 685
							1800, -- 685
							"sfx" -- 685
						) -- 685
					end -- 685
				end -- 685
			end -- 685
			self.enemyWarnPrev[i] = warnNow -- 689
			if not suppressLocomotion and en.alive and en.kind ~= "target" then -- 691
				local prevX = self.enemyPrevX[i] or en.x -- 692
				local dx = math.abs(en.x - prevX) -- 693
				if dx > 0.05 then -- 694
					local acc = (self.enemyStepAccum[i] or 0) + dx -- 695
					if acc >= 46 then -- 696
						self.enemyStepAccum[i] = acc - 46 -- 697
						local dist = math.abs(en.x - a.x) -- 698
						if dist < 420 then -- 699
							local atten = clamp01(1 - dist / 420) -- 700
							local stepPath = audio:pickVariant("step:enemy", SOLDIER_STONE_STEPS) -- 701
							audio:playFoley( -- 702
								"npc:enemy_step:" .. tostring(i), -- 702
								stepPath, -- 702
								0.2 + 0.28 * atten, -- 702
								audio:panForWorldX(en.x), -- 702
								240 -- 702
							) -- 702
						end -- 702
					else -- 702
						self.enemyStepAccum[i] = acc -- 705
					end -- 705
				end -- 705
				self.enemyPrevX[i] = en.x -- 708
			end -- 708
			i = i + 1 -- 675
		end -- 675
	end -- 675
	self.prevOnGround = a.onGround -- 712
	self.prevVy = a.vy -- 713
	self.prevRollT = a.rollT -- 714
	self.prevCrouch = a.crouch -- 715
	self.prevCovered = a.covered -- 716
end -- 616
function SoundscapeDirector.prototype.pickPlayerFootstep(self, p, audio) -- 719
	if not p.childMode then -- 720
		return { -- 721
			path = audio:pickVariant("step:soldier_stone", SOLDIER_STONE_STEPS), -- 722
			vol = p.player.crouch and 0.34 or 0.54 -- 723
		} -- 723
	end -- 723
	local key = p.room.key -- 726
	local slowFactor = p.player.crouch and 0.52 or (math.abs(p.player.vx) <= 95 and 0.68 or 1) -- 727
	if key == "forest" then -- 728
		if p.player.x >= p.ox + 1310 then -- 729
			return { -- 730
				path = audio:pickVariant("step:child_water", CHILD_WATER_STEPS), -- 730
				vol = 0.46 * slowFactor -- 730
			} -- 730
		end -- 730
		return { -- 732
			path = audio:pickVariant("step:child_moss", CHILD_MOSS_STEPS), -- 732
			vol = 0.36 * slowFactor -- 732
		} -- 732
	end -- 732
	if key == "village" and p.player.x >= p.ox + 540 then -- 734
		return { -- 735
			path = audio:pickVariant("step:child_water", CHILD_WATER_STEPS), -- 735
			vol = 0.42 * slowFactor -- 735
		} -- 735
	end -- 735
	return { -- 737
		path = audio:pickVariant("step:child_stone", CHILD_STONE_STEPS), -- 738
		vol = 0.48 * slowFactor -- 739
	} -- 739
end -- 719
return ____exports -- 719
