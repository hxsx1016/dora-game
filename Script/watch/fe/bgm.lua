-- [ts]: bgm.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 14
local Content = ____Dora.Content -- 14
local ____play = require("Script.watch.play") -- 15
local GATE_ROUTE_PERCENT = ____play.GATE_ROUTE_PERCENT -- 15
local ____rooms = require("Script.watch.rooms") -- 16
local XIAOMAN_WORLD = ____rooms.XIAOMAN_WORLD -- 16
local BGM_ROOT = "assets/audio/bgm/" -- 21
local AMB_ROOT = "assets/audio/ambience/" -- 22
local FOL_ROOT = "assets/audio/foley/" -- 23
local CMB_ROOT = "assets/audio/combat/" -- 24
local NPC_ROOT = "assets/audio/npc/" -- 25
local UI_ROOT = "assets/audio/ui/" -- 26
local LAYER_COMBAT_PULSE = BGM_ROOT .. "layer_combat_pulse.ogg" -- 28
local LAYER_STEALTH_CHASE = BGM_ROOT .. "layer_stealth_chase.ogg" -- 29
local BGM_CATALOG = { -- 40
	splash = { -- 41
		id = "splash", -- 41
		path = BGM_ROOT .. "splash_brand.ogg", -- 41
		volume = 0.86, -- 41
		looping = false, -- 41
		loopPoint = 0, -- 41
		fadeIn = 0.05 -- 41
	}, -- 41
	title = { -- 42
		id = "title", -- 42
		path = BGM_ROOT .. "title_westward_watch.ogg", -- 42
		volume = 0.8, -- 42
		looping = true, -- 42
		loopPoint = 4, -- 42
		fadeIn = 0.85 -- 42
	}, -- 42
	tutorial = { -- 43
		id = "tutorial", -- 43
		path = BGM_ROOT .. "tutorial_drill.ogg", -- 43
		volume = 0.74, -- 43
		looping = true, -- 43
		loopPoint = 0, -- 43
		fadeIn = 1.2 -- 43
	}, -- 43
	prologue_alarm = { -- 44
		id = "prologue_alarm", -- 44
		path = BGM_ROOT .. "prologue_raid_alarm.ogg", -- 44
		volume = 0.74, -- 44
		looping = true, -- 44
		loopPoint = 0, -- 44
		fadeIn = 0.7 -- 44
	}, -- 44
	prologue = { -- 45
		id = "prologue", -- 45
		path = BGM_ROOT .. "prologue_ember_night.ogg", -- 45
		volume = 0.74, -- 45
		looping = true, -- 45
		loopPoint = 0, -- 45
		fadeIn = 1.6 -- 45
	}, -- 45
	street = { -- 46
		id = "street", -- 46
		path = BGM_ROOT .. "street_alley_tension.ogg", -- 46
		volume = 0.78, -- 46
		looping = true, -- 46
		loopPoint = 0, -- 46
		fadeIn = 1.4 -- 46
	}, -- 46
	checkpoint = { -- 47
		id = "checkpoint", -- 47
		path = BGM_ROOT .. "checkpoint_granary.ogg", -- 47
		volume = 0.76, -- 47
		looping = true, -- 47
		loopPoint = 0, -- 47
		fadeIn = 1.5 -- 47
	}, -- 47
	gate_siege = { -- 48
		id = "gate_siege", -- 48
		path = BGM_ROOT .. "gate_siege_45s.ogg", -- 48
		volume = 0.84, -- 48
		looping = true, -- 48
		loopPoint = 48, -- 48
		fadeIn = 0.6 -- 48
	}, -- 48
	gate_farewell = { -- 49
		id = "gate_farewell", -- 49
		path = BGM_ROOT .. "gate_farewell_cuff.ogg", -- 49
		volume = 0.7, -- 49
		looping = true, -- 49
		loopPoint = 0, -- 49
		fadeIn = 1.2 -- 49
	}, -- 49
	gate_count = { -- 50
		id = "gate_count", -- 50
		path = BGM_ROOT .. "gate_count_drone.ogg", -- 50
		volume = 0.5, -- 50
		looping = true, -- 50
		loopPoint = 0, -- 50
		fadeIn = 1.5 -- 50
	}, -- 50
	reunion = { -- 51
		id = "reunion", -- 51
		path = BGM_ROOT .. "reunion_hand_in_hand.ogg", -- 51
		volume = 0.8, -- 51
		looping = true, -- 51
		loopPoint = 0, -- 51
		fadeIn = 1.2 -- 51
	}, -- 51
	escort_combat = { -- 52
		id = "escort_combat", -- 52
		path = BGM_ROOT .. "escort_combat.ogg", -- 52
		volume = 0.8, -- 52
		looping = true, -- 52
		loopPoint = 4, -- 52
		fadeIn = 1 -- 52
	}, -- 52
	escort_bench = { -- 53
		id = "escort_bench", -- 53
		path = BGM_ROOT .. "escort_craft_bench.ogg", -- 53
		volume = 0.72, -- 53
		looping = true, -- 53
		loopPoint = 0, -- 53
		fadeIn = 1.6 -- 53
	}, -- 53
	escort_defeat = { -- 54
		id = "escort_defeat", -- 54
		path = BGM_ROOT .. "escort_defeat.ogg", -- 54
		volume = 0.76, -- 54
		looping = true, -- 54
		loopPoint = 0, -- 54
		fadeIn = 0.9 -- 54
	}, -- 54
	child_lone = { -- 55
		id = "child_lone", -- 55
		path = BGM_ROOT .. "child_lone_journey.ogg", -- 55
		volume = 0.72, -- 55
		looping = true, -- 55
		loopPoint = 0, -- 55
		fadeIn = 1.8 -- 55
	}, -- 55
	forest_stalk = { -- 56
		id = "forest_stalk", -- 56
		path = BGM_ROOT .. "forest_stalk_and_creek.ogg", -- 56
		volume = 0.72, -- 56
		looping = true, -- 56
		loopPoint = 0, -- 56
		fadeIn = 1.6 -- 56
	}, -- 56
	creek_dawn = { -- 57
		id = "creek_dawn", -- 57
		path = BGM_ROOT .. "creek_dawn_reflection.ogg", -- 57
		volume = 0.78, -- 57
		looping = true, -- 57
		loopPoint = 0, -- 57
		fadeIn = 2 -- 57
	}, -- 57
	ending_f03 = { -- 58
		id = "ending_f03", -- 58
		path = BGM_ROOT .. "ending_f03_lamp.ogg", -- 58
		volume = 0.84, -- 58
		looping = true, -- 58
		loopPoint = 32, -- 58
		fadeIn = 0.35 -- 58
	}, -- 58
	ending_m03 = { -- 59
		id = "ending_m03", -- 59
		path = BGM_ROOT .. "ending_m03_reunion.ogg", -- 59
		volume = 0.84, -- 59
		looping = true, -- 59
		loopPoint = 32, -- 59
		fadeIn = 0.35 -- 59
	}, -- 59
	museum = { -- 60
		id = "museum", -- 60
		path = BGM_ROOT .. "museum_dawn_peace.ogg", -- 60
		volume = 0.8, -- 60
		looping = true, -- 60
		loopPoint = 6, -- 60
		fadeIn = 1.8 -- 60
	} -- 60
} -- 60
local SOLDIER_STONE_STEPS = {FOL_ROOT .. "step_soldier_stone_1.ogg", FOL_ROOT .. "step_soldier_stone_2.ogg", FOL_ROOT .. "step_soldier_stone_3.ogg"} -- 63
local CHILD_STONE_STEPS = {FOL_ROOT .. "step_child_stone_1.ogg", FOL_ROOT .. "step_child_stone_2.ogg", FOL_ROOT .. "step_child_stone_3.ogg"} -- 68
local CHILD_MOSS_STEPS = {FOL_ROOT .. "step_child_moss_1.ogg", FOL_ROOT .. "step_child_moss_2.ogg"} -- 73
local CHILD_WATER_STEPS = {FOL_ROOT .. "step_child_water_1.ogg", FOL_ROOT .. "step_child_water_2.ogg"} -- 77
local RAIDER_SPOT_CUES = {NPC_ROOT .. "raider_spot_1.ogg", NPC_ROOT .. "raider_spot_2.ogg"} -- 81
local function clamp01(v) -- 86
	return math.max( -- 87
		0, -- 87
		math.min(1, v) -- 87
	) -- 87
end -- 86
____exports.SoundscapeDirector = __TS__Class() -- 90
local SoundscapeDirector = ____exports.SoundscapeDirector -- 90
SoundscapeDirector.name = "SoundscapeDirector" -- 90
function SoundscapeDirector.prototype.____constructor(self) -- 90
	self.boundRoomKey = "" -- 91
	self.stepAccum = 0 -- 92
	self.partnerStepAccum = 0 -- 93
	self.prevOnGround = true -- 94
	self.prevVy = 0 -- 95
	self.prevRollT = 0 -- 96
	self.prevCrouch = false -- 97
	self.prevCovered = false -- 98
	self.prevHasBottle = false -- 99
	self.prevCartAxle = 0 -- 100
	self.prevPhase = "" -- 101
	self.prevWeapon = "" -- 102
	self.prevOfferCount = 0 -- 103
	self.prevEscortState = "" -- 104
	self.prevTutorialStep = 0 -- 105
	self.prevTutorialCompleted = false -- 106
	self.lowHpPulseTimer = 0 -- 107
	self.enemyWarnPrev = {} -- 108
	self.enemyPrevX = {} -- 109
	self.enemyStepAccum = {} -- 110
	self.gateTarpPlayed = false -- 111
	self.lastSplashActive = false -- 112
	self.undertableHeartbeatCd = 0 -- 113
	self.childIdleSec = 0 -- 114
	self.childSelfKnockCd = 0 -- 115
	self.childSelfKnockPending = -1 -- 116
end -- 90
function SoundscapeDirector.prototype.resetForRoom(self, p) -- 118
	self.boundRoomKey = p.room.key -- 119
	self.stepAccum = 0 -- 120
	self.partnerStepAccum = 0 -- 121
	self.prevOnGround = p.player.onGround -- 122
	self.prevVy = p.player.vy -- 123
	self.prevRollT = p.player.rollT -- 124
	self.prevCrouch = p.player.crouch -- 125
	self.prevCovered = p.player.covered -- 126
	self.prevHasBottle = p.hasBottle -- 127
	self.prevCartAxle = p.cartAxle -- 128
	self.prevPhase = p.phase -- 129
	self.prevWeapon = p.equippedWeapon -- 130
	self.prevOfferCount = #p:getStoryTalentOffers() -- 131
	self.prevEscortState = p.escort.state -- 132
	local ____opt_0 = p.tutorialGuide -- 132
	self.prevTutorialStep = ____opt_0 and ____opt_0.stepCurrent or 0 -- 133
	local ____opt_2 = p.tutorialGuide -- 133
	self.prevTutorialCompleted = (____opt_2 and ____opt_2.completed) == true -- 134
	self.lowHpPulseTimer = 0 -- 135
	self.enemyWarnPrev = {} -- 136
	self.enemyPrevX = {} -- 137
	self.enemyStepAccum = {} -- 138
	local i = 0 -- 139
	do -- 139
		i = 0 -- 140
		while i < #p.enemies do -- 140
			self.enemyPrevX[i] = p.enemies[i + 1].x -- 141
			self.enemyStepAccum[i] = 0 -- 142
			i = i + 1 -- 140
		end -- 140
	end -- 140
	self.gateTarpPlayed = false -- 144
	self.undertableHeartbeatCd = 0 -- 145
	self.childIdleSec = 0 -- 146
	self.childSelfKnockCd = 2 -- 147
	self.childSelfKnockPending = -1 -- 148
end -- 118
function SoundscapeDirector.prototype.updateMenu(self, screen, audio, epilogueEnding) -- 157
	if epilogueEnding == nil then -- 157
		epilogueEnding = "lamp" -- 160
	end -- 160
	audio:stopBgmLayer(0.4) -- 162
	audio:setBgmManualDuck(1) -- 163
	if screen == "splash" then -- 163
		local spec = BGM_CATALOG.splash -- 166
		audio:setMenuSubscreenMuffled(false) -- 167
		audio:stopMenuAmbience(0.2) -- 168
		audio:playBgm(spec.id, spec.path, { -- 169
			volume = spec.volume, -- 170
			looping = false, -- 171
			loopPoint = 0, -- 172
			fadeIn = spec.fadeIn, -- 173
			restart = not self.lastSplashActive -- 174
		}) -- 174
		self.lastSplashActive = true -- 176
		return -- 177
	end -- 177
	self.lastSplashActive = false -- 179
	if screen == "epilogue" then -- 179
		local spec = epilogueEnding == "reunion" and BGM_CATALOG.ending_m03 or BGM_CATALOG.ending_f03 -- 182
		audio:setMenuSubscreenMuffled(false) -- 183
		audio:stopMenuAmbience(0.35) -- 184
		audio:playBgm(spec.id, spec.path, {volume = spec.volume, looping = spec.looping, loopPoint = spec.loopPoint, fadeIn = 1.2}) -- 185
		return -- 191
	end -- 191
	if screen == "history" then -- 191
		local spec = BGM_CATALOG.museum -- 195
		audio:setMenuSubscreenMuffled(false) -- 196
		audio:stopMenuAmbience(0.35) -- 197
		audio:playBgm(spec.id, spec.path, {volume = 0.68, looping = spec.looping, loopPoint = spec.loopPoint, fadeIn = 1.4}) -- 198
		return -- 204
	end -- 204
	local isSubscreen = screen == "chapters" or screen == "controls" or screen == "saves" or screen == "settings" -- 207
	audio:setMenuSubscreenMuffled(isSubscreen) -- 211
	local titleSpec = BGM_CATALOG.title -- 212
	audio:playBgm(titleSpec.id, titleSpec.path, {volume = titleSpec.volume, looping = titleSpec.looping, loopPoint = titleSpec.loopPoint, fadeIn = titleSpec.fadeIn}) -- 213
	audio:setMenuAmbience(AMB_ROOT .. "title_coastal_night_loop.ogg", isSubscreen and 0.18 or 0.32) -- 219
end -- 157
function SoundscapeDirector.prototype.updatePlay(self, dt, p, view, audio) -- 223
	audio:stopMenuAmbience(0.4) -- 224
	audio:setMenuSubscreenMuffled(false) -- 225
	self.lastSplashActive = false -- 226
	if self.boundRoomKey ~= p.room.key then -- 226
		self:resetForRoom(p) -- 229
	end -- 229
	if p.paused then -- 229
		return -- 233
	end -- 233
	self:syncPlayBgm(p, view, audio) -- 237
	self:syncAdaptiveLayer(p, view, audio) -- 240
	self:syncPlayAmbience(dt, p, view, audio) -- 243
	local inArch = p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 8 and p.player.x <= p.room.arch.x1 + 8 and p.player.y <= p.room.arch.y + p.room.arch.h -- 246
	local inCabinet = (p.room.key == "prologue" or p.room.key == "city_night") and (p.phase == "prologue-wait" or p.phase == "prologue-hide") -- 250
	local inDitch = p.room.key == "village" and p.player.crouch and p.player.x >= p.ox + 540 or p.room.key == "xiaoman_journey" and p.player.x >= XIAOMAN_WORLD.culvertX0 - 12 and p.player.x <= XIAOMAN_WORLD.culvertX1 + 12 -- 251
	audio:setSpaceMuffled(inArch or inCabinet or inDitch) -- 253
	self:syncFoley(dt, p, view, audio) -- 256
end -- 223
function SoundscapeDirector.prototype.syncPlayBgm(self, p, view, audio) -- 259
	local key = p.room.key -- 260
	local phase = p.phase -- 261
	local desired -- 262
	local manualDuck = 1 -- 263
	if key == "tutorial" then -- 263
		desired = BGM_CATALOG.tutorial -- 266
	elseif view.visualMode == "museum" or key == "museum" then -- 266
		local mp = view.archive.museumPhase -- 268
		if mp == "well_reflect" or mp == "return_cabinet" then -- 268
			desired = BGM_CATALOG.gate_count -- 270
			manualDuck = 0.45 -- 271
		else -- 271
			desired = BGM_CATALOG.museum -- 273
		end -- 273
	elseif key == "city_night" then -- 273
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" then -- 273
			desired = BGM_CATALOG.prologue_alarm -- 277
			if phase == "prologue-hide" then -- 277
				manualDuck = 0.68 -- 279
			end -- 279
		elseif (string.find(phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 279
			desired = BGM_CATALOG.prologue -- 282
		elseif phase == "city-explore" then -- 282
			desired = p.player.x >= 2740 and BGM_CATALOG.checkpoint or BGM_CATALOG.street -- 284
		elseif phase == "gate-hold" then -- 284
			desired = BGM_CATALOG.gate_siege -- 286
		elseif phase == "gate-idle" then -- 286
			desired = BGM_CATALOG.checkpoint -- 288
			manualDuck = 0.65 -- 289
		elseif phase == "gate-send" or phase == "gate-farewell" then -- 289
			desired = BGM_CATALOG.gate_farewell -- 291
			manualDuck = phase == "gate-farewell" and 0.86 or 1 -- 292
		elseif phase == "gate-count" then -- 292
			desired = BGM_CATALOG.gate_count -- 294
			if view.countNumber >= 18 then -- 294
				manualDuck = 0 -- 295
			elseif view.countNumber >= 15 then -- 295
				manualDuck = 0.32 -- 296
			end -- 296
		elseif phase == "gate-hand" or view.storyRoute == "soldier" and view.gateReunion.completed then -- 296
			desired = BGM_CATALOG.reunion -- 298
		elseif phase == "gate-walk" then -- 298
			desired = view.storyRoute == "soldier" and BGM_CATALOG.reunion or BGM_CATALOG.child_lone -- 300
		else -- 300
			desired = BGM_CATALOG.gate_count -- 302
			manualDuck = 0.4 -- 303
		end -- 303
	elseif key == "north_road" then -- 303
		if p.escortFailed then -- 303
			desired = BGM_CATALOG.escort_defeat -- 307
		elseif p.player.x < 760 then -- 307
			desired = BGM_CATALOG.reunion -- 309
		elseif p.player.x >= 2420 and p.player.x <= 3080 then -- 309
			desired = BGM_CATALOG.escort_bench -- 311
		else -- 311
			desired = BGM_CATALOG.escort_combat -- 313
		end -- 313
	elseif key == "prologue" then -- 313
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" then -- 313
			desired = BGM_CATALOG.prologue_alarm -- 317
			if phase == "prologue-hide" then -- 317
				manualDuck = 0.68 -- 319
			end -- 319
		else -- 319
			desired = BGM_CATALOG.prologue -- 322
		end -- 322
	elseif key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" then -- 322
		desired = BGM_CATALOG.street -- 325
	elseif key == "checkpoint" or key == "c1-yard" or key == "c2-granary" then -- 325
		desired = BGM_CATALOG.checkpoint -- 327
	elseif key == "gate" then -- 327
		if phase == "gate-hold" then -- 327
			desired = BGM_CATALOG.gate_siege -- 330
		elseif phase == "gate-idle" then -- 330
			desired = BGM_CATALOG.checkpoint -- 332
			manualDuck = 0.65 -- 333
		elseif phase == "gate-send" or phase == "gate-farewell" then -- 333
			desired = BGM_CATALOG.gate_farewell -- 335
			manualDuck = phase == "gate-farewell" and 0.86 or 1 -- 336
		elseif phase == "gate-count" then -- 336
			desired = BGM_CATALOG.gate_count -- 338
			if view.countNumber >= 18 then -- 338
				manualDuck = 0 -- 340
			elseif view.countNumber >= 15 then -- 340
				manualDuck = 0.32 -- 342
			end -- 342
		elseif phase == "gate-hand" or view.storyRoute == "soldier" and view.gateReunion.completed then -- 342
			desired = BGM_CATALOG.reunion -- 345
		elseif phase == "gate-walk" then -- 345
			desired = view.storyRoute == "soldier" and BGM_CATALOG.reunion or BGM_CATALOG.child_lone -- 347
		else -- 347
			desired = BGM_CATALOG.gate_count -- 349
			manualDuck = 0.4 -- 350
		end -- 350
	elseif key == "gatepath" then -- 350
		desired = BGM_CATALOG.reunion -- 353
	elseif key == "xiaoman_journey" then -- 353
		if p.player.x < XIAOMAN_WORLD.towerApproachX and (string.find(phase, "tower-", nil, true) or 0) - 1 ~= 0 then -- 353
			local ambPath = p.player.x < XIAOMAN_WORLD.outsideEndX and AMB_ROOT .. "title_coastal_night_loop.ogg" or AMB_ROOT .. "escort_mountain_night_loop.ogg" -- 356
			audio:setSceneAmbience("scene_main_amb", "ambience", ambPath, p.player.x < XIAOMAN_WORLD.outsideEndX and 0.28 or 0.24) -- 359
		else -- 359
			audio:stopSceneAmbience("scene_main_amb", 0.3) -- 361
		end -- 361
	elseif key == "escort3" then -- 361
		desired = BGM_CATALOG.escort_bench -- 364
	elseif key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" then -- 364
		desired = p.escortFailed and BGM_CATALOG.escort_defeat or BGM_CATALOG.escort_combat -- 366
	elseif key == "xiaoman_journey" then -- 366
		local endingActive = phase == "tower-knock" or phase == "tower-given" or phase == "tower-end" -- 368
		if endingActive then -- 368
			desired = BGM_CATALOG.ending_f03 -- 370
		elseif p.player.x >= XIAOMAN_WORLD.towerApproachX or (string.find(phase, "tower-", nil, true) or 0) - 1 == 0 then -- 370
			desired = BGM_CATALOG.creek_dawn -- 372
			manualDuck = 0.72 -- 373
		elseif p.player.x >= XIAOMAN_WORLD.forestOffset + 1140 then -- 373
			desired = BGM_CATALOG.creek_dawn -- 375
		elseif p.player.x >= XIAOMAN_WORLD.culvertX1 then -- 375
			desired = BGM_CATALOG.forest_stalk -- 377
		else -- 377
			desired = BGM_CATALOG.child_lone -- 379
		end -- 379
	elseif key == "outside" or key == "village" then -- 379
		desired = BGM_CATALOG.child_lone -- 382
	elseif key == "forest" then -- 382
		desired = p.player.x >= p.ox + 1140 and BGM_CATALOG.creek_dawn or BGM_CATALOG.forest_stalk -- 384
	elseif key == "tower" then -- 384
		local endingActive = phase == "tower-knock" or phase == "tower-given" or phase == "tower-end" -- 386
		if endingActive then -- 386
			desired = view.storyRoute == "soldier" and BGM_CATALOG.ending_m03 or BGM_CATALOG.ending_f03 -- 388
		else -- 388
			desired = BGM_CATALOG.creek_dawn -- 390
			manualDuck = 0.72 -- 391
		end -- 391
	end -- 391
	audio:setBgmManualDuck(manualDuck) -- 395
	if desired == nil then -- 395
		if audio:getCurrentBgmId() ~= "" then -- 395
			audio:stopBgm(1.2) -- 398
		end -- 398
		return -- 400
	end -- 400
	local ____temp_4 -- 402
	if desired.id == "ending_f03" or desired.id == "ending_m03" then -- 402
		____temp_4 = self.prevPhase ~= "tower-knock" and self.prevPhase ~= "tower-given" and self.prevPhase ~= "tower-end" -- 403
	else -- 403
		____temp_4 = desired.id == "gate_siege" and self.prevPhase ~= "gate-hold" -- 404
	end -- 404
	local forceRestart = ____temp_4 -- 402
	audio:playBgm(desired.id, desired.path, { -- 406
		volume = desired.volume, -- 407
		looping = desired.looping, -- 408
		loopPoint = desired.loopPoint, -- 409
		fadeIn = desired.fadeIn, -- 410
		restart = forceRestart -- 411
	}) -- 411
end -- 259
function SoundscapeDirector.prototype.syncAdaptiveLayer(self, p, view, audio) -- 416
	local key = p.room.key -- 417
	if view.visualMode == "museum" or p.escortFailed then -- 417
		audio:stopBgmLayer(0.5) -- 419
		return -- 420
	end -- 420
	local isCombatRoom = key == "city_night" and p.phase == "city-explore" or key == "north_road" and p.player.x >= 760 and not (p.player.x >= 2420 and p.player.x <= 3080) or key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" or key == "checkpoint" or key == "c1-yard" or key == "c2-granary" or key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" -- 423
	if isCombatRoom then -- 423
		local alive = 0 -- 438
		local anyWarn = false -- 439
		local minDist = 9999 -- 440
		local i = 0 -- 441
		do -- 441
			i = 0 -- 442
			while i < #p.enemies do -- 442
				local en = p.enemies[i + 1] -- 443
				if en.alive and en.kind ~= "target" then -- 443
					alive = alive + 1 -- 445
					if en.warnT > 0 then -- 445
						anyWarn = true -- 447
					end -- 447
					local d = math.abs(en.x - p.player.x) -- 449
					if d < minDist then -- 449
						minDist = d -- 451
					end -- 451
				end -- 451
				i = i + 1 -- 442
			end -- 442
		end -- 442
		local targetMix = 0 -- 455
		if anyWarn then -- 455
			targetMix = 0.92 -- 457
		elseif alive > 0 and minDist < 420 then -- 457
			targetMix = 0.56 -- 459
		elseif alive > 0 and minDist < 680 then -- 459
			targetMix = 0.28 -- 461
		end -- 461
		audio:setBgmLayer( -- 463
			"combat_pulse", -- 463
			LAYER_COMBAT_PULSE, -- 463
			targetMix, -- 463
			0.62, -- 463
			2.8 -- 463
		) -- 463
		return -- 464
	end -- 464
	if key == "xiaoman_journey" then -- 464
		if p.player.x >= XIAOMAN_WORLD.outsideEndX and p.player.x <= XIAOMAN_WORLD.culvertX1 + 40 then -- 464
			local targetMix = 0 -- 469
			if p.scavState == "chase" then -- 469
				targetMix = 0.92 -- 470
			elseif p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" or p.scavState == "disengage" then -- 470
				targetMix = 0.38 -- 471
			end -- 471
			audio:setBgmLayer( -- 472
				"stealth_chase", -- 472
				LAYER_STEALTH_CHASE, -- 472
				targetMix, -- 472
				0.68, -- 472
				3.2 -- 472
			) -- 472
			return -- 473
		end -- 473
		if p.player.x > XIAOMAN_WORLD.culvertX1 + 40 and p.player.x < XIAOMAN_WORLD.forestOffset + 1140 then -- 473
			local targetMix = 0 -- 476
			if p.dogState == "chase" then -- 476
				targetMix = 0.95 -- 477
			elseif p.dogState == "ear" or p.dogState == "sniff" then -- 477
				targetMix = 0.42 -- 478
			end -- 478
			audio:setBgmLayer( -- 479
				"stealth_chase", -- 479
				LAYER_STEALTH_CHASE, -- 479
				targetMix, -- 479
				0.68, -- 479
				3.2 -- 479
			) -- 479
			return -- 480
		end -- 480
		audio:stopBgmLayer(0.6) -- 482
		return -- 483
	end -- 483
	if key == "village" then -- 483
		local targetMix = 0 -- 487
		if p.scavState == "chase" then -- 487
			targetMix = 0.92 -- 489
		elseif p.scavState == "turn" or p.scavState == "walk" or p.scavState == "stall" then -- 489
			targetMix = 0.38 -- 491
		end -- 491
		audio:setBgmLayer( -- 493
			"stealth_chase", -- 493
			LAYER_STEALTH_CHASE, -- 493
			targetMix, -- 493
			0.68, -- 493
			3.2 -- 493
		) -- 493
		return -- 494
	end -- 494
	if key == "forest" and p.player.x < p.ox + 1140 then -- 494
		local targetMix = 0 -- 498
		if p.dogState == "chase" then -- 498
			targetMix = 0.95 -- 500
		elseif p.dogState == "ear" or p.dogState == "sniff" then -- 500
			targetMix = 0.42 -- 502
		end -- 502
		audio:setBgmLayer( -- 504
			"stealth_chase", -- 504
			LAYER_STEALTH_CHASE, -- 504
			targetMix, -- 504
			0.68, -- 504
			3.2 -- 504
		) -- 504
		return -- 505
	end -- 505
	audio:stopBgmLayer(0.6) -- 508
end -- 416
function SoundscapeDirector.prototype.syncPlayAmbience(self, dt, p, view, audio) -- 511
	local key = p.room.key -- 512
	local phase = p.phase -- 513
	if key == "tutorial" then -- 513
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "title_coastal_night_loop.ogg", 0.16) -- 517
	elseif key == "city_night" then -- 517
		if phase == "prologue-wake" or view.visualMode == "museum" then -- 517
			audio:stopSceneAmbience("scene_main_amb", 0.3) -- 520
		elseif (string.find(phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 520
			audio:setSceneAmbience("scene_main_amb", "ambience", "assets/audio/prologue/night_distant_fire.ogg", 0.24) -- 522
		elseif phase == "city-explore" then -- 522
			if p.player.x >= 2740 then -- 522
				audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "checkpoint_wind_chains_loop.ogg", 0.36) -- 525
			else -- 525
				audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "street_fire_ember_loop.ogg", 0.34) -- 527
			end -- 527
		elseif phase == "gate-idle" or phase == "gate-hold" or phase == "gate-send" then -- 527
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 530
			local ambPath = phase == "gate-send" and gateWounded and "assets/audio/prologue/night_distant_fire.ogg" or AMB_ROOT .. "gate_siege_ambience_loop.ogg" -- 531
			local ambVol = phase == "gate-hold" and 0.42 or (gateWounded and 0.38 or 0.28) -- 534
			audio:setSceneAmbience("scene_main_amb", "ambience", ambPath, ambVol) -- 535
		else -- 535
			audio:stopSceneAmbience("scene_main_amb", 0.3) -- 537
		end -- 537
	elseif key == "north_road" then -- 537
		if p.player.x >= 2420 and p.player.x <= 3080 then -- 537
			audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_bench_lantern_loop.ogg", 0.38) -- 541
		else -- 541
			audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_mountain_night_loop.ogg", 0.34) -- 543
		end -- 543
	elseif key == "prologue" and phase ~= "prologue-wake" and view.visualMode ~= "museum" then -- 543
		audio:setSceneAmbience("scene_main_amb", "ambience", "assets/audio/prologue/night_distant_fire.ogg", 0.24) -- 546
	elseif key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" then -- 546
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "street_fire_ember_loop.ogg", 0.34) -- 548
	elseif key == "checkpoint" or key == "c1-yard" or key == "c2-granary" then -- 548
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "checkpoint_wind_chains_loop.ogg", 0.36) -- 550
	elseif key == "gate" and (phase == "gate-idle" or phase == "gate-hold" or phase == "gate-send") then -- 550
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 552
		local ambPath = phase == "gate-send" and gateWounded and "assets/audio/prologue/night_distant_fire.ogg" or AMB_ROOT .. "gate_siege_ambience_loop.ogg" -- 553
		local ambVol = phase == "gate-hold" and 0.42 or (gateWounded and 0.38 or 0.28) -- 556
		audio:setSceneAmbience("scene_main_amb", "ambience", ambPath, ambVol) -- 557
	elseif key == "gatepath" or key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" then -- 557
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_mountain_night_loop.ogg", 0.34) -- 559
	elseif key == "xiaoman_journey" then -- 559
		if p.player.x < XIAOMAN_WORLD.towerApproachX and (string.find(phase, "tower-", nil, true) or 0) - 1 ~= 0 then -- 559
			local ambPath = p.player.x < XIAOMAN_WORLD.outsideEndX and AMB_ROOT .. "title_coastal_night_loop.ogg" or AMB_ROOT .. "escort_mountain_night_loop.ogg" -- 562
			audio:setSceneAmbience("scene_main_amb", "ambience", ambPath, p.player.x < XIAOMAN_WORLD.outsideEndX and 0.28 or 0.24) -- 565
		else -- 565
			audio:stopSceneAmbience("scene_main_amb", 0.3) -- 567
		end -- 567
	elseif key == "escort3" then -- 567
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_bench_lantern_loop.ogg", 0.38) -- 570
	else -- 570
		audio:stopSceneAmbience("scene_main_amb", 0.3) -- 572
	end -- 572
	if (key == "gate" or key == "city_night") and phase == "gate-hold" then -- 572
		if self.prevPhase ~= "gate-hold" then -- 572
			audio:playFoley( -- 578
				"gate:winch_start", -- 578
				CMB_ROOT .. "gate_winch_start.ogg", -- 578
				0.8, -- 578
				-0.25, -- 578
				250 -- 578
			) -- 578
			self.gateTarpPlayed = false -- 579
		end -- 579
		local progress = clamp01(p.gateTick / 2700) -- 581
		audio:setSceneAmbience("scene_winch_chain", "ambience", AMB_ROOT .. "gate_winch_chain_loop.ogg", 0.26 + progress * 0.16) -- 582
		if not self.gateTarpPlayed and p.gateTick >= 720 then -- 582
			self.gateTarpPlayed = true -- 584
			audio:playFoley( -- 585
				"gate:tarp_fall", -- 585
				CMB_ROOT .. "gate_tarp_fall.ogg", -- 585
				0.72, -- 585
				0.18, -- 585
				500 -- 585
			) -- 585
		end -- 585
	else -- 585
		if (key == "gate" or key == "city_night") and self.prevPhase == "gate-hold" and phase == "gate-send" then -- 585
			audio:playFoley( -- 589
				"gate:winch_lock", -- 589
				CMB_ROOT .. "gate_winch_lock.ogg", -- 589
				0.88, -- 589
				-0.1, -- 589
				250 -- 589
			) -- 589
		end -- 589
		audio:stopSceneAmbience("scene_winch_chain", 0.25) -- 591
	end -- 591
	local nearCulvert = p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 40 and p.player.x <= p.room.arch.x1 + 40 or key == "village" and p.player.x >= p.ox + 520 or key == "forest" and p.player.x >= p.ox + 830 and p.player.x <= p.ox + 1230 or key == "xiaoman_journey" and (p.player.x >= XIAOMAN_WORLD.culvertX0 - 80 and p.player.x <= XIAOMAN_WORLD.culvertX1 + 80 or p.player.x >= XIAOMAN_WORLD.forestOffset + 830 and p.player.x <= XIAOMAN_WORLD.forestOffset + 1230) -- 595
	if nearCulvert and view.visualMode ~= "museum" then -- 595
		audio:setSceneAmbience("scene_culvert_drip", "water", AMB_ROOT .. "culvert_drip_echo_loop.ogg", 0.3) -- 603
	else -- 603
		audio:stopSceneAmbience("scene_culvert_drip", 0.35) -- 605
	end -- 605
	if key ~= "outside" and p.room.cart.bodyW > 0 and dt > 0.0001 then -- 605
		local speed = math.abs(p.cartAxle - self.prevCartAxle) / dt -- 610
		if speed > 4 then -- 610
			local vol = math.min(0.46, 0.18 + speed / 64 * 0.28) -- 612
			audio:setSceneAmbience("scene_cart_wheel", "ambience", "assets/audio/child/cart_wheel_loop.ogg", vol) -- 613
		else -- 613
			audio:stopSceneAmbience("scene_cart_wheel", 0.12) -- 615
		end -- 615
	else -- 615
		audio:stopSceneAmbience("scene_cart_wheel", 0.12) -- 618
	end -- 618
	self.prevCartAxle = p.cartAxle -- 620
end -- 511
function SoundscapeDirector.prototype.syncFoley(self, dt, p, view, audio) -- 623
	local key = p.room.key -- 624
	local inCutscene = view.visualMode == "museum" or (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-give") or (key == "gate" or key == "city_night") and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or (key == "tower" or key == "xiaoman_journey") and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") -- 625
	if key == "tutorial" and p.tutorialGuide ~= nil then -- 625
		local curStep = p.tutorialGuide.stepCurrent -- 632
		local done = p.tutorialGuide.completed -- 633
		if self.prevTutorialStep > 0 and curStep > self.prevTutorialStep or done and not self.prevTutorialCompleted then -- 633
			audio:playUi("ui:tutorial_clear", UI_ROOT .. "segment_clear.ogg", 0.72, 0.25) -- 635
		end -- 635
		self.prevTutorialStep = curStep -- 637
		self.prevTutorialCompleted = done -- 638
	end -- 638
	local offerCount = #p:getStoryTalentOffers() -- 642
	if offerCount > 0 and self.prevOfferCount == 0 then -- 642
		audio:playUi("ui:talent_appear", UI_ROOT .. "talent_appear.ogg", 0.72, 0.2) -- 644
	end -- 644
	self.prevOfferCount = offerCount -- 646
	if not p.craftBench.active and self.prevWeapon ~= "" and p.equippedWeapon ~= self.prevWeapon then -- 646
		audio:playFoley( -- 650
			"weapon:switch", -- 650
			CMB_ROOT .. "weapon_switch_artifact.ogg", -- 650
			0.78, -- 650
			0, -- 650
			140 -- 650
		) -- 650
	end -- 650
	self.prevWeapon = p.equippedWeapon -- 652
	if (key == "village" or key == "xiaoman_journey" or key == "tutorial") and p.hasBottle and not self.prevHasBottle then -- 652
		audio:playFoley( -- 656
			"village:bottle_pickup", -- 656
			FOL_ROOT .. "bottle_pickup.ogg", -- 656
			0.76, -- 656
			audio:panForWorldX(p.player.x), -- 656
			180 -- 656
		) -- 656
	end -- 656
	self.prevHasBottle = p.hasBottle -- 658
	if self.prevEscortState == "calming" and p.escort.state == "follow" then -- 658
		local sighPath = NPC_ROOT .. "xiaoman_calm_sigh.ogg" -- 662
		if Content:exist(sighPath) then -- 662
			audio:playNpcCue( -- 664
				"npc:xiaoman_calm", -- 664
				sighPath, -- 664
				0.64, -- 664
				audio:panForWorldX(p.partner.x), -- 664
				400, -- 664
				"voice" -- 664
			) -- 664
		end -- 664
	end -- 664
	self.prevEscortState = p.escort.state -- 667
	local lowHpWarning = not inCutscene and not p.childMode and not p.escortFailed and key ~= "tutorial" and (p.hp == 1 and p.maxHp >= 2 or (key == "gate" or key == "city_night") and p.phase == "gate-hold" and p.hp * 100 < GATE_ROUTE_PERCENT * math.max(1, p.maxHp)) -- 670
	if lowHpWarning and dt > 0 then -- 670
		self.lowHpPulseTimer = self.lowHpPulseTimer + dt -- 676
		if self.lowHpPulseTimer >= 1.05 then -- 676
			self.lowHpPulseTimer = 0 -- 678
			audio:playFoley( -- 679
				"combat:low_hp_hb", -- 679
				"assets/audio/prologue/heartbeat.ogg", -- 679
				0.3, -- 679
				0, -- 679
				900 -- 679
			) -- 679
		end -- 679
	else -- 679
		self.lowHpPulseTimer = 0.75 -- 682
	end -- 682
	if dt > 0 and (key == "village" or key == "xiaoman_journey") and p.childMode and p.player.crouch and p.room.scavenger ~= nil then -- 682
		local ____temp_5 -- 687
		if key == "xiaoman_journey" then -- 687
			____temp_5 = p.player.x >= XIAOMAN_WORLD.villageTableX0 - 18 and p.player.x <= XIAOMAN_WORLD.villageTableX1 + 16 -- 688
		else -- 688
			____temp_5 = p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 689
		end -- 689
		local underTable = ____temp_5 -- 687
		local scavDist = math.abs(p.scavX - p.player.x) -- 690
		local scavDanger = p.scavState == "chase" or p.scavState == "turn" or scavDist <= 220 -- 691
		if underTable and scavDanger then -- 691
			self.undertableHeartbeatCd = self.undertableHeartbeatCd - dt -- 693
			if self.undertableHeartbeatCd <= 0 then -- 693
				local panic = clamp01(1 - scavDist / 240) -- 695
				audio:playFoley( -- 696
					"village:undertable_heartbeat", -- 697
					"assets/audio/prologue/heartbeat.ogg", -- 698
					0.32 + panic * 0.28, -- 699
					0, -- 700
					420 -- 701
				) -- 701
				self.undertableHeartbeatCd = 0.88 - panic * 0.3 -- 703
			end -- 703
		else -- 703
			self.undertableHeartbeatCd = math.min(self.undertableHeartbeatCd, 0.2) -- 706
		end -- 706
	else -- 706
		self.undertableHeartbeatCd = 0 -- 709
	end -- 709
	if dt > 0 and p.childMode and not inCutscene and (key == "outside" or key == "village" or key == "forest" or key == "xiaoman_journey" and p.phase == "journey") then -- 709
		local moving = math.abs(p.player.vx) > 6 or math.abs(p.player.depthSpeed) > 6 or not p.player.onGround or p.gripping or p.aimHold > 0 -- 717
		if moving then -- 717
			self.childIdleSec = 0 -- 719
			self.childSelfKnockPending = -1 -- 720
		else -- 720
			self.childIdleSec = self.childIdleSec + dt -- 722
			if self.childSelfKnockCd > 0 then -- 722
				self.childSelfKnockCd = math.max(0, self.childSelfKnockCd - dt) -- 724
			end -- 724
			if self.childSelfKnockPending >= 0 then -- 724
				self.childSelfKnockPending = self.childSelfKnockPending - dt -- 727
				if self.childSelfKnockPending <= 0 then -- 727
					self.childSelfKnockPending = -1 -- 729
					audio:playFoley( -- 730
						"child:self_knock_2", -- 730
						"assets/audio/sfx/knock.ogg", -- 730
						0.22, -- 730
						audio:panForWorldX(p.player.x), -- 730
						120 -- 730
					) -- 730
				end -- 730
			elseif self.childIdleSec >= 3.2 and self.childSelfKnockCd <= 0 then -- 730
				audio:playFoley( -- 733
					"child:self_knock_1", -- 733
					"assets/audio/sfx/knock.ogg", -- 733
					0.2, -- 733
					audio:panForWorldX(p.player.x), -- 733
					120 -- 733
				) -- 733
				self.childSelfKnockPending = 0.22 -- 734
				self.childSelfKnockCd = 9.5 -- 735
			end -- 735
		end -- 735
	else -- 735
		self.childIdleSec = 0 -- 739
		self.childSelfKnockPending = -1 -- 740
	end -- 740
	self:syncLocomotionAndCombatFoley(dt, p, audio, inCutscene) -- 743
	self.prevPhase = p.phase -- 744
end -- 623
function SoundscapeDirector.prototype.syncLocomotionAndCombatFoley(self, dt, p, audio, suppressLocomotion) -- 747
	local a = p.player -- 748
	local pan = audio:panForWorldX(a.x) -- 749
	if not suppressLocomotion and dt > 0 then -- 749
		if a.rollT > 0 and self.prevRollT <= 0 then -- 749
			audio:playFoley( -- 754
				"foley:roll", -- 754
				FOL_ROOT .. "soldier_roll.ogg", -- 754
				0.74, -- 754
				pan, -- 754
				220 -- 754
			) -- 754
		end -- 754
		if not a.onGround and self.prevOnGround and a.vy > 80 then -- 754
			local jPath = p.childMode and FOL_ROOT .. "jump_child.ogg" or FOL_ROOT .. "jump_soldier.ogg" -- 759
			audio:playFoley( -- 760
				"foley:jump", -- 760
				jPath, -- 760
				0.56, -- 760
				pan, -- 760
				160 -- 760
			) -- 760
		elseif a.onGround and not self.prevOnGround and self.prevVy < -60 then -- 760
			local lPath = p.childMode and FOL_ROOT .. "land_child.ogg" or FOL_ROOT .. "land_soldier.ogg" -- 762
			local impactVol = clamp01(0.36 + math.min( -- 763
				1, -- 763
				math.abs(self.prevVy) / 420 -- 763
			) * 0.42) -- 763
			audio:playFoley( -- 764
				"foley:land", -- 764
				lPath, -- 764
				impactVol, -- 764
				pan, -- 764
				120 -- 764
			) -- 764
		end -- 764
		if a.crouch and not self.prevCrouch and a.onGround then -- 764
			audio:playFoley( -- 769
				"foley:crouch", -- 769
				FOL_ROOT .. "crouch_rustle.ogg", -- 769
				0.34, -- 769
				pan, -- 769
				180 -- 769
			) -- 769
		elseif a.covered and not self.prevCovered and a.onGround then -- 769
			audio:playFoley( -- 771
				"foley:cover", -- 771
				FOL_ROOT .. "crouch_rustle.ogg", -- 771
				0.26, -- 771
				pan, -- 771
				220 -- 771
			) -- 771
		end -- 771
		local speedX = math.abs(a.vx) -- 775
		if a.onGround and a.rollT <= 0 and speedX > 12 then -- 775
			self.stepAccum = self.stepAccum + speedX * dt -- 777
			local stride = p.childMode and (a.crouch and 26 or 34) or 48 -- 778
			if self.stepAccum >= stride then -- 778
				self.stepAccum = self.stepAccum - stride -- 780
				local stepInfo = self:pickPlayerFootstep(p, audio) -- 781
				audio:playFoley( -- 782
					"foley:step", -- 782
					stepInfo.path, -- 782
					stepInfo.vol, -- 782
					pan, -- 782
					140 -- 782
				) -- 782
			end -- 782
		elseif speedX <= 4 then -- 782
			self.stepAccum = math.min(self.stepAccum, 16) -- 785
		end -- 785
		if not p.childMode and not p.carryOn and p.partner.alive and math.abs(p.partner.vx) > 8 then -- 785
			self.partnerStepAccum = self.partnerStepAccum + math.abs(p.partner.vx) * dt -- 790
			if self.partnerStepAccum >= 34 then -- 790
				self.partnerStepAccum = self.partnerStepAccum - 34 -- 792
				local dist = math.abs(p.partner.x - a.x) -- 793
				if dist < 460 then -- 793
					local atten = clamp01(1 - dist / 460) -- 795
					local baseVol = (p.room.key == "gatepath" or p.room.key == "north_road" and p.player.x < 760) and 0.46 or 0.34 -- 796
					local cPath = audio:pickVariant("step:partner", CHILD_STONE_STEPS) -- 797
					audio:playFoley( -- 798
						"foley:partner_step", -- 798
						cPath, -- 798
						baseVol * (0.35 + 0.65 * atten), -- 798
						audio:panForWorldX(p.partner.x), -- 798
						150 -- 798
					) -- 798
				end -- 798
			end -- 798
		end -- 798
	end -- 798
	local i = 0 -- 805
	do -- 805
		i = 0 -- 806
		while i < #p.enemies do -- 806
			local en = p.enemies[i + 1] -- 807
			local warnNow = en.alive and en.warnT > 0 -- 808
			local warnWas = self.enemyWarnPrev[i] == true -- 809
			if warnNow and not warnWas then -- 809
				local enPan = audio:panForWorldX(en.x) -- 811
				audio:playFoley( -- 812
					"combat:enemy_warn:" .. tostring(i), -- 812
					CMB_ROOT .. "enemy_warn.ogg", -- 812
					0.68, -- 812
					enPan, -- 812
					300 -- 812
				) -- 812
				if en.kind ~= "target" then -- 812
					local spotPath = audio:pickVariant("npc:raider_spot", RAIDER_SPOT_CUES) -- 814
					if Content:exist(spotPath) then -- 814
						audio:playNpcCue( -- 816
							"npc:raider_spot:" .. tostring(i), -- 816
							spotPath, -- 816
							0.56, -- 816
							enPan, -- 816
							1800, -- 816
							"sfx" -- 816
						) -- 816
					end -- 816
				end -- 816
			end -- 816
			self.enemyWarnPrev[i] = warnNow -- 820
			if not suppressLocomotion and en.alive and en.kind ~= "target" then -- 820
				local prevX = self.enemyPrevX[i] or en.x -- 823
				local dx = math.abs(en.x - prevX) -- 824
				if dx > 0.05 then -- 824
					local acc = (self.enemyStepAccum[i] or 0) + dx -- 826
					if acc >= 46 then -- 826
						self.enemyStepAccum[i] = acc - 46 -- 828
						local dist = math.abs(en.x - a.x) -- 829
						if dist < 420 then -- 829
							local atten = clamp01(1 - dist / 420) -- 831
							local stepPath = audio:pickVariant("step:enemy", SOLDIER_STONE_STEPS) -- 832
							audio:playFoley( -- 833
								"npc:enemy_step:" .. tostring(i), -- 833
								stepPath, -- 833
								0.2 + 0.28 * atten, -- 833
								audio:panForWorldX(en.x), -- 833
								240 -- 833
							) -- 833
						end -- 833
					else -- 833
						self.enemyStepAccum[i] = acc -- 836
					end -- 836
				end -- 836
				self.enemyPrevX[i] = en.x -- 839
			end -- 839
			i = i + 1 -- 806
		end -- 806
	end -- 806
	self.prevOnGround = a.onGround -- 843
	self.prevVy = a.vy -- 844
	self.prevRollT = a.rollT -- 845
	self.prevCrouch = a.crouch -- 846
	self.prevCovered = a.covered -- 847
end -- 747
function SoundscapeDirector.prototype.pickPlayerFootstep(self, p, audio) -- 850
	if not p.childMode then -- 850
		return { -- 852
			path = audio:pickVariant("step:soldier_stone", SOLDIER_STONE_STEPS), -- 853
			vol = p.player.crouch and 0.34 or 0.54 -- 854
		} -- 854
	end -- 854
	local key = p.room.key -- 857
	local slowFactor = p.player.crouch and 0.52 or (math.abs(p.player.vx) <= 95 and 0.68 or 1) -- 858
	if key == "xiaoman_journey" then -- 858
		local px = p.player.x -- 860
		if px >= XIAOMAN_WORLD.culvertX0 - 10 and px <= XIAOMAN_WORLD.culvertX1 + 20 or px >= XIAOMAN_WORLD.forestCreekX0 and px <= XIAOMAN_WORLD.forestCreekX1 + 40 then -- 860
			return { -- 863
				path = audio:pickVariant("step:child_water", CHILD_WATER_STEPS), -- 863
				vol = 0.44 * slowFactor -- 863
			} -- 863
		end -- 863
		if px > XIAOMAN_WORLD.culvertX1 + 20 and px < XIAOMAN_WORLD.forestEndX then -- 863
			return { -- 866
				path = audio:pickVariant("step:child_moss", CHILD_MOSS_STEPS), -- 866
				vol = 0.36 * slowFactor -- 866
			} -- 866
		end -- 866
		return { -- 868
			path = audio:pickVariant("step:child_stone", CHILD_STONE_STEPS), -- 868
			vol = 0.48 * slowFactor -- 868
		} -- 868
	end -- 868
	if key == "forest" then -- 868
		if p.player.x >= p.ox + 1310 then -- 868
			return { -- 872
				path = audio:pickVariant("step:child_water", CHILD_WATER_STEPS), -- 872
				vol = 0.46 * slowFactor -- 872
			} -- 872
		end -- 872
		return { -- 874
			path = audio:pickVariant("step:child_moss", CHILD_MOSS_STEPS), -- 874
			vol = 0.36 * slowFactor -- 874
		} -- 874
	end -- 874
	if key == "village" and p.player.x >= p.ox + 540 then -- 874
		return { -- 877
			path = audio:pickVariant("step:child_water", CHILD_WATER_STEPS), -- 877
			vol = 0.42 * slowFactor -- 877
		} -- 877
	end -- 877
	return { -- 879
		path = audio:pickVariant("step:child_stone", CHILD_STONE_STEPS), -- 880
		vol = 0.48 * slowFactor -- 881
	} -- 881
end -- 850
return ____exports -- 850