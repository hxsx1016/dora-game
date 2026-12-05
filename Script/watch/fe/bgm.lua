-- [ts]: bgm.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____play = require("Script.watch.play") -- 14
local GATE_ROUTE_PERCENT = ____play.GATE_ROUTE_PERCENT -- 14
local BGM_ROOT = "assets/audio/bgm/" -- 19
local AMB_ROOT = "assets/audio/ambience/" -- 20
local FOL_ROOT = "assets/audio/foley/" -- 21
local CMB_ROOT = "assets/audio/combat/" -- 22
local UI_ROOT = "assets/audio/ui/" -- 23
local BGM_CATALOG = { -- 34
	splash = { -- 35
		id = "splash", -- 35
		path = BGM_ROOT .. "splash_brand.ogg", -- 35
		volume = 0.86, -- 35
		looping = false, -- 35
		loopPoint = 0, -- 35
		fadeIn = 0.05 -- 35
	}, -- 35
	title = { -- 36
		id = "title", -- 36
		path = BGM_ROOT .. "title_westward_watch.ogg", -- 36
		volume = 0.8, -- 36
		looping = true, -- 36
		loopPoint = 8, -- 36
		fadeIn = 1.4 -- 36
	}, -- 36
	prologue = { -- 37
		id = "prologue", -- 37
		path = BGM_ROOT .. "prologue_ember_night.ogg", -- 37
		volume = 0.72, -- 37
		looping = true, -- 37
		loopPoint = 0, -- 37
		fadeIn = 1.8 -- 37
	}, -- 37
	street = { -- 38
		id = "street", -- 38
		path = BGM_ROOT .. "street_alley_tension.ogg", -- 38
		volume = 0.76, -- 38
		looping = true, -- 38
		loopPoint = 0, -- 38
		fadeIn = 1.5 -- 38
	}, -- 38
	checkpoint = { -- 39
		id = "checkpoint", -- 39
		path = BGM_ROOT .. "checkpoint_granary.ogg", -- 39
		volume = 0.74, -- 39
		looping = true, -- 39
		loopPoint = 0, -- 39
		fadeIn = 1.6 -- 39
	}, -- 39
	gate_siege = { -- 40
		id = "gate_siege", -- 40
		path = BGM_ROOT .. "gate_siege_45s.ogg", -- 40
		volume = 0.84, -- 40
		looping = true, -- 40
		loopPoint = 48, -- 40
		fadeIn = 0.8 -- 40
	}, -- 40
	gate_count = { -- 41
		id = "gate_count", -- 41
		path = BGM_ROOT .. "gate_count_drone.ogg", -- 41
		volume = 0.48, -- 41
		looping = true, -- 41
		loopPoint = 0, -- 41
		fadeIn = 1.8 -- 41
	}, -- 41
	reunion = { -- 42
		id = "reunion", -- 42
		path = BGM_ROOT .. "reunion_hand_in_hand.ogg", -- 42
		volume = 0.78, -- 42
		looping = true, -- 42
		loopPoint = 0, -- 42
		fadeIn = 1.6 -- 42
	}, -- 42
	escort_combat = { -- 43
		id = "escort_combat", -- 43
		path = BGM_ROOT .. "escort_combat.ogg", -- 43
		volume = 0.8, -- 43
		looping = true, -- 43
		loopPoint = 4, -- 43
		fadeIn = 1.2 -- 43
	}, -- 43
	escort_bench = { -- 44
		id = "escort_bench", -- 44
		path = BGM_ROOT .. "escort_craft_bench.ogg", -- 44
		volume = 0.72, -- 44
		looping = true, -- 44
		loopPoint = 0, -- 44
		fadeIn = 1.8 -- 44
	}, -- 44
	child_lone = { -- 45
		id = "child_lone", -- 45
		path = BGM_ROOT .. "child_lone_journey.ogg", -- 45
		volume = 0.68, -- 45
		looping = true, -- 45
		loopPoint = 0, -- 45
		fadeIn = 2 -- 45
	}, -- 45
	forest_stalk = { -- 46
		id = "forest_stalk", -- 46
		path = BGM_ROOT .. "forest_stalk_and_creek.ogg", -- 46
		volume = 0.7, -- 46
		looping = true, -- 46
		loopPoint = 0, -- 46
		fadeIn = 1.8 -- 46
	}, -- 46
	creek_dawn = { -- 47
		id = "creek_dawn", -- 47
		path = BGM_ROOT .. "creek_dawn_reflection.ogg", -- 47
		volume = 0.76, -- 47
		looping = true, -- 47
		loopPoint = 0, -- 47
		fadeIn = 2.2 -- 47
	}, -- 47
	ending_f03 = { -- 48
		id = "ending_f03", -- 48
		path = BGM_ROOT .. "ending_f03_lamp.ogg", -- 48
		volume = 0.84, -- 48
		looping = true, -- 48
		loopPoint = 32, -- 48
		fadeIn = 0.35 -- 48
	}, -- 48
	ending_m03 = { -- 49
		id = "ending_m03", -- 49
		path = BGM_ROOT .. "ending_m03_reunion.ogg", -- 49
		volume = 0.84, -- 49
		looping = true, -- 49
		loopPoint = 32, -- 49
		fadeIn = 0.35 -- 49
	}, -- 49
	museum = { -- 50
		id = "museum", -- 50
		path = BGM_ROOT .. "museum_dawn_peace.ogg", -- 50
		volume = 0.8, -- 50
		looping = true, -- 50
		loopPoint = 6, -- 50
		fadeIn = 2 -- 50
	} -- 50
} -- 50
local SOLDIER_STONE_STEPS = {FOL_ROOT .. "step_soldier_stone_1.wav", FOL_ROOT .. "step_soldier_stone_2.wav", FOL_ROOT .. "step_soldier_stone_3.wav"} -- 53
local CHILD_STONE_STEPS = {FOL_ROOT .. "step_child_stone_1.wav", FOL_ROOT .. "step_child_stone_2.wav", FOL_ROOT .. "step_child_stone_3.wav"} -- 58
local CHILD_MOSS_STEPS = {FOL_ROOT .. "step_child_moss_1.wav", FOL_ROOT .. "step_child_moss_2.wav"} -- 63
local CHILD_WATER_STEPS = {FOL_ROOT .. "step_child_water_1.wav", FOL_ROOT .. "step_child_water_2.wav"} -- 67
local function clamp01(v) -- 72
	return math.max( -- 73
		0, -- 73
		math.min(1, v) -- 73
	) -- 73
end -- 72
____exports.SoundscapeDirector = __TS__Class() -- 76
local SoundscapeDirector = ____exports.SoundscapeDirector -- 76
SoundscapeDirector.name = "SoundscapeDirector" -- 76
function SoundscapeDirector.prototype.____constructor(self) -- 76
	self.boundRoomKey = "" -- 77
	self.stepAccum = 0 -- 78
	self.partnerStepAccum = 0 -- 79
	self.stepIdx = 0 -- 80
	self.partnerStepIdx = 0 -- 81
	self.prevOnGround = true -- 82
	self.prevVy = 0 -- 83
	self.prevRollT = 0 -- 84
	self.prevCrouch = false -- 85
	self.prevHasBottle = false -- 86
	self.prevCartAxle = 0 -- 87
	self.prevPhase = "" -- 88
	self.prevWeapon = "" -- 89
	self.prevOfferCount = 0 -- 90
	self.enemyWarnPrev = {} -- 91
	self.gateTarpPlayed = false -- 92
	self.lastSplashActive = false -- 93
	self.undertableHeartbeatCd = 0 -- 94
	self.childIdleSec = 0 -- 95
	self.childSelfKnockCd = 0 -- 96
	self.childSelfKnockPending = -1 -- 97
end -- 76
function SoundscapeDirector.prototype.resetForRoom(self, p) -- 99
	self.boundRoomKey = p.room.key -- 100
	self.stepAccum = 0 -- 101
	self.partnerStepAccum = 0 -- 102
	self.prevOnGround = p.player.onGround -- 103
	self.prevVy = p.player.vy -- 104
	self.prevRollT = p.player.rollT -- 105
	self.prevCrouch = p.player.crouch -- 106
	self.prevHasBottle = p.hasBottle -- 107
	self.prevCartAxle = p.cartAxle -- 108
	self.prevPhase = p.phase -- 109
	self.prevWeapon = p.equippedWeapon -- 110
	self.prevOfferCount = #p:getStoryTalentOffers() -- 111
	self.enemyWarnPrev = {} -- 112
	self.gateTarpPlayed = false -- 113
	self.undertableHeartbeatCd = 0 -- 114
	self.childIdleSec = 0 -- 115
	self.childSelfKnockCd = 2 -- 116
	self.childSelfKnockPending = -1 -- 117
end -- 99
function SoundscapeDirector.prototype.updateMenu(self, screen, audio) -- 121
	if screen == "splash" then -- 122
		local spec = BGM_CATALOG.splash -- 123
		audio:stopMenuAmbience(0.2) -- 124
		audio:playBgm(spec.id, spec.path, { -- 125
			volume = spec.volume, -- 126
			looping = false, -- 127
			loopPoint = 0, -- 128
			fadeIn = spec.fadeIn, -- 129
			restart = not self.lastSplashActive -- 130
		}) -- 130
		self.lastSplashActive = true -- 132
		return -- 133
	end -- 133
	self.lastSplashActive = false -- 135
	local titleSpec = BGM_CATALOG.title -- 136
	audio:setBgmManualDuck(1) -- 137
	audio:playBgm(titleSpec.id, titleSpec.path, {volume = titleSpec.volume, looping = titleSpec.looping, loopPoint = titleSpec.loopPoint, fadeIn = titleSpec.fadeIn}) -- 138
	audio:setMenuAmbience(AMB_ROOT .. "title_coastal_night_loop.ogg", 0.34) -- 144
end -- 121
function SoundscapeDirector.prototype.updatePlay(self, dt, p, view, audio) -- 148
	audio:stopMenuAmbience(0.4) -- 149
	self.lastSplashActive = false -- 150
	if self.boundRoomKey ~= p.room.key then -- 152
		self:resetForRoom(p) -- 153
	end -- 153
	if p.paused then -- 156
		return -- 157
	end -- 157
	self:syncPlayBgm(p, view, audio) -- 161
	self:syncPlayAmbience(dt, p, view, audio) -- 164
	local inArch = p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 8 and p.player.x <= p.room.arch.x1 + 8 and p.player.y <= p.room.arch.y + p.room.arch.h -- 167
	local inCabinet = (p.room.key == "prologue" or p.room.key == "city_night") and (p.phase == "prologue-wait" or p.phase == "prologue-hide") -- 171
	local inDitch = p.room.key == "village" and p.player.crouch and p.player.x >= p.ox + 540 -- 172
	audio:setSpaceMuffled(inArch or inCabinet or inDitch) -- 173
	self:syncFoley(dt, p, view, audio) -- 176
end -- 148
function SoundscapeDirector.prototype.syncPlayBgm(self, p, view, audio) -- 179
	local key = p.room.key -- 180
	local phase = p.phase -- 181
	local desired -- 182
	local manualDuck = 1 -- 183
	if view.visualMode == "museum" or key == "museum" then -- 185
		local mp = view.archive.museumPhase -- 186
		if mp == "well_reflect" or mp == "return_cabinet" then -- 187
			desired = nil -- 188
		else -- 188
			desired = BGM_CATALOG.museum -- 190
		end -- 190
	elseif key == "city_night" then -- 192
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" then -- 193
			desired = nil -- 194
		elseif (string.find(phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 195
			desired = BGM_CATALOG.prologue -- 196
		elseif phase == "city-explore" then -- 197
			desired = p.player.x >= 2740 and BGM_CATALOG.checkpoint or BGM_CATALOG.street -- 198
		elseif phase == "gate-hold" then -- 199
			desired = BGM_CATALOG.gate_siege -- 200
		elseif phase == "gate-idle" then -- 201
			desired = BGM_CATALOG.checkpoint -- 202
			manualDuck = 0.65 -- 203
		elseif phase == "gate-send" or phase == "gate-farewell" then -- 204
			desired = nil -- 205
		elseif phase == "gate-count" then -- 206
			desired = BGM_CATALOG.gate_count -- 207
			if view.countNumber >= 18 then -- 208
				manualDuck = 0 -- 208
			elseif view.countNumber >= 15 then -- 209
				manualDuck = 0.35 -- 209
			end -- 209
		elseif phase == "gate-hand" or view.storyRoute == "soldier" and view.gateReunion.completed then -- 210
			desired = BGM_CATALOG.reunion -- 211
		elseif phase == "gate-walk" then -- 212
			desired = view.storyRoute == "soldier" and BGM_CATALOG.reunion or BGM_CATALOG.child_lone -- 213
		else -- 213
			desired = BGM_CATALOG.gate_count -- 215
			manualDuck = 0.35 -- 216
		end -- 216
	elseif key == "north_road" then -- 218
		if p.player.x < 760 then -- 219
			desired = BGM_CATALOG.reunion -- 220
		elseif p.player.x >= 2420 and p.player.x <= 3080 then -- 221
			desired = BGM_CATALOG.escort_bench -- 222
		else -- 222
			desired = BGM_CATALOG.escort_combat -- 224
		end -- 224
	elseif key == "prologue" then -- 226
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" then -- 227
			desired = nil -- 228
		else -- 228
			desired = BGM_CATALOG.prologue -- 230
		end -- 230
	elseif key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" then -- 232
		desired = BGM_CATALOG.street -- 233
	elseif key == "checkpoint" or key == "c1-yard" or key == "c2-granary" then -- 234
		desired = BGM_CATALOG.checkpoint -- 235
	elseif key == "gate" then -- 236
		if phase == "gate-hold" then -- 237
			desired = BGM_CATALOG.gate_siege -- 238
		elseif phase == "gate-idle" then -- 239
			desired = BGM_CATALOG.checkpoint -- 240
			manualDuck = 0.65 -- 241
		elseif phase == "gate-send" or phase == "gate-farewell" then -- 242
			desired = nil -- 243
		elseif phase == "gate-count" then -- 244
			desired = BGM_CATALOG.gate_count -- 245
			if view.countNumber >= 18 then -- 246
				manualDuck = 0 -- 247
			elseif view.countNumber >= 15 then -- 248
				manualDuck = 0.35 -- 249
			end -- 249
		elseif phase == "gate-hand" or view.storyRoute == "soldier" and view.gateReunion.completed then -- 251
			desired = BGM_CATALOG.reunion -- 252
		elseif phase == "gate-walk" then -- 253
			desired = view.storyRoute == "soldier" and BGM_CATALOG.reunion or BGM_CATALOG.child_lone -- 254
		else -- 254
			desired = BGM_CATALOG.gate_count -- 256
			manualDuck = 0.35 -- 257
		end -- 257
	elseif key == "gatepath" then -- 259
		desired = BGM_CATALOG.reunion -- 260
	elseif key == "escort3" then -- 261
		desired = BGM_CATALOG.escort_bench -- 262
	elseif key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" then -- 263
		desired = BGM_CATALOG.escort_combat -- 264
	elseif key == "outside" or key == "village" then -- 265
		desired = BGM_CATALOG.child_lone -- 266
	elseif key == "forest" then -- 267
		desired = p.player.x >= p.ox + 1140 and BGM_CATALOG.creek_dawn or BGM_CATALOG.forest_stalk -- 268
	elseif key == "tower" then -- 269
		local endingActive = phase == "tower-knock" or phase == "tower-given" or phase == "tower-end" -- 270
		if endingActive then -- 271
			desired = view.storyRoute == "soldier" and BGM_CATALOG.ending_m03 or BGM_CATALOG.ending_f03 -- 272
		else -- 272
			desired = BGM_CATALOG.creek_dawn -- 274
			manualDuck = 0.72 -- 275
		end -- 275
	end -- 275
	audio:setBgmManualDuck(manualDuck) -- 279
	if desired == nil then -- 280
		if audio:getCurrentBgmId() ~= "" then -- 281
			audio:stopBgm(1.2) -- 282
		end -- 282
		return -- 284
	end -- 284
	local ____temp_0 -- 286
	if desired.id == "ending_f03" or desired.id == "ending_m03" then -- 286
		____temp_0 = self.prevPhase ~= "tower-knock" and self.prevPhase ~= "tower-given" and self.prevPhase ~= "tower-end" -- 287
	else -- 287
		____temp_0 = desired.id == "gate_siege" and self.prevPhase ~= "gate-hold" -- 288
	end -- 288
	local forceRestart = ____temp_0 -- 286
	audio:playBgm(desired.id, desired.path, { -- 290
		volume = desired.volume, -- 291
		looping = desired.looping, -- 292
		loopPoint = desired.loopPoint, -- 293
		fadeIn = desired.fadeIn, -- 294
		restart = forceRestart -- 295
	}) -- 295
end -- 179
function SoundscapeDirector.prototype.syncPlayAmbience(self, dt, p, view, audio) -- 299
	local key = p.room.key -- 300
	local phase = p.phase -- 301
	if key == "city_night" then -- 304
		if phase == "prologue-wake" or view.visualMode == "museum" then -- 305
			audio:stopSceneAmbience("scene_main_amb", 0.3) -- 306
		elseif (string.find(phase, "prologue-", nil, true) or 0) - 1 == 0 then -- 307
			audio:setSceneAmbience("scene_main_amb", "ambience", "assets/audio/prologue/night_distant_fire.ogg", 0.24) -- 308
		elseif phase == "city-explore" then -- 309
			if p.player.x >= 2740 then -- 310
				audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "checkpoint_wind_chains_loop.ogg", 0.36) -- 311
			else -- 311
				audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "street_fire_ember_loop.ogg", 0.34) -- 313
			end -- 313
		elseif phase == "gate-idle" or phase == "gate-hold" or phase == "gate-send" then -- 315
			local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 316
			local ambPath = phase == "gate-send" and gateWounded and "assets/audio/prologue/night_distant_fire.ogg" or AMB_ROOT .. "gate_siege_ambience_loop.ogg" -- 317
			local ambVol = phase == "gate-hold" and 0.42 or (gateWounded and 0.38 or 0.28) -- 320
			audio:setSceneAmbience("scene_main_amb", "ambience", ambPath, ambVol) -- 321
		else -- 321
			audio:stopSceneAmbience("scene_main_amb", 0.3) -- 323
		end -- 323
	elseif key == "north_road" then -- 325
		if p.player.x >= 2420 and p.player.x <= 3080 then -- 326
			audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_bench_lantern_loop.ogg", 0.38) -- 327
		else -- 327
			audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_mountain_night_loop.ogg", 0.34) -- 329
		end -- 329
	elseif key == "prologue" and phase ~= "prologue-wake" and view.visualMode ~= "museum" then -- 331
		audio:setSceneAmbience("scene_main_amb", "ambience", "assets/audio/prologue/night_distant_fire.ogg", 0.24) -- 332
	elseif key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" then -- 333
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "street_fire_ember_loop.ogg", 0.34) -- 334
	elseif key == "checkpoint" or key == "c1-yard" or key == "c2-granary" then -- 335
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "checkpoint_wind_chains_loop.ogg", 0.36) -- 336
	elseif key == "gate" and (phase == "gate-idle" or phase == "gate-hold" or phase == "gate-send") then -- 337
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 338
		local ambPath = phase == "gate-send" and gateWounded and "assets/audio/prologue/night_distant_fire.ogg" or AMB_ROOT .. "gate_siege_ambience_loop.ogg" -- 339
		local ambVol = phase == "gate-hold" and 0.42 or (gateWounded and 0.38 or 0.28) -- 342
		audio:setSceneAmbience("scene_main_amb", "ambience", ambPath, ambVol) -- 343
	elseif key == "gatepath" or key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" then -- 344
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_mountain_night_loop.ogg", 0.34) -- 345
	elseif key == "escort3" then -- 346
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_bench_lantern_loop.ogg", 0.38) -- 347
	else -- 347
		audio:stopSceneAmbience("scene_main_amb", 0.3) -- 349
	end -- 349
	if (key == "gate" or key == "city_night") and phase == "gate-hold" then -- 353
		if self.prevPhase ~= "gate-hold" then -- 354
			audio:playFoley( -- 355
				"gate:winch_start", -- 355
				CMB_ROOT .. "gate_winch_start.wav", -- 355
				0.8, -- 355
				-0.25, -- 355
				250 -- 355
			) -- 355
			self.gateTarpPlayed = false -- 356
		end -- 356
		local progress = clamp01(p.gateTick / 2700) -- 358
		audio:setSceneAmbience("scene_winch_chain", "ambience", AMB_ROOT .. "gate_winch_chain_loop.ogg", 0.26 + progress * 0.16) -- 359
		if not self.gateTarpPlayed and p.gateTick >= 720 then -- 360
			self.gateTarpPlayed = true -- 361
			audio:playFoley( -- 362
				"gate:tarp_fall", -- 362
				CMB_ROOT .. "gate_tarp_fall.wav", -- 362
				0.72, -- 362
				0.18, -- 362
				500 -- 362
			) -- 362
		end -- 362
	else -- 362
		if (key == "gate" or key == "city_night") and self.prevPhase == "gate-hold" and phase == "gate-send" then -- 365
			audio:playFoley( -- 366
				"gate:winch_lock", -- 366
				CMB_ROOT .. "gate_winch_lock.wav", -- 366
				0.88, -- 366
				-0.1, -- 366
				250 -- 366
			) -- 366
		end -- 366
		audio:stopSceneAmbience("scene_winch_chain", 0.25) -- 368
	end -- 368
	local nearCulvert = p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 40 and p.player.x <= p.room.arch.x1 + 40 or key == "village" and p.player.x >= p.ox + 520 or key == "forest" and p.player.x >= p.ox + 830 and p.player.x <= p.ox + 1230 -- 372
	if nearCulvert and view.visualMode ~= "museum" then -- 375
		audio:setSceneAmbience("scene_culvert_drip", "water", AMB_ROOT .. "culvert_drip_echo_loop.ogg", 0.3) -- 376
	else -- 376
		audio:stopSceneAmbience("scene_culvert_drip", 0.35) -- 378
	end -- 378
	if key ~= "outside" and p.room.cart.bodyW > 0 and dt > 0.0001 then -- 382
		local speed = math.abs(p.cartAxle - self.prevCartAxle) / dt -- 383
		if speed > 4 then -- 384
			local vol = math.min(0.46, 0.18 + speed / 64 * 0.28) -- 385
			audio:setSceneAmbience("scene_cart_wheel", "ambience", "assets/audio/child/cart_wheel_loop.wav", vol) -- 386
		else -- 386
			audio:stopSceneAmbience("scene_cart_wheel", 0.12) -- 388
		end -- 388
	else -- 388
		audio:stopSceneAmbience("scene_cart_wheel", 0.12) -- 391
	end -- 391
	self.prevCartAxle = p.cartAxle -- 393
end -- 299
function SoundscapeDirector.prototype.syncFoley(self, dt, p, view, audio) -- 396
	local key = p.room.key -- 397
	local inCutscene = view.visualMode == "museum" or (key == "prologue" or key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-give") or (key == "gate" or key == "city_night") and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") -- 398
	local offerCount = #p:getStoryTalentOffers() -- 404
	if offerCount > 0 and self.prevOfferCount == 0 then -- 405
		audio:playUi("ui:talent_appear", UI_ROOT .. "talent_appear.wav", 0.72, 0.2) -- 406
	end -- 406
	self.prevOfferCount = offerCount -- 408
	if not p.craftBench.active and self.prevWeapon ~= "" and p.equippedWeapon ~= self.prevWeapon then -- 411
		audio:playFoley( -- 412
			"weapon:switch", -- 412
			CMB_ROOT .. "weapon_switch_artifact.wav", -- 412
			0.78, -- 412
			0, -- 412
			140 -- 412
		) -- 412
	end -- 412
	self.prevWeapon = p.equippedWeapon -- 414
	if key == "village" and p.hasBottle and not self.prevHasBottle then -- 417
		audio:playFoley( -- 418
			"village:bottle_pickup", -- 418
			FOL_ROOT .. "bottle_pickup.wav", -- 418
			0.76, -- 418
			audio:panForWorldX(p.player.x), -- 418
			180 -- 418
		) -- 418
	end -- 418
	self.prevHasBottle = p.hasBottle -- 420
	if dt > 0 and key == "village" and p.childMode and p.player.crouch and p.room.scavenger ~= nil then -- 423
		local underTable = p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 424
		local scavDist = math.abs(p.scavX - p.player.x) -- 425
		local scavDanger = p.scavState == "chase" or p.scavState == "turn" or scavDist <= 220 -- 426
		if underTable and scavDanger then -- 427
			self.undertableHeartbeatCd = self.undertableHeartbeatCd - dt -- 428
			if self.undertableHeartbeatCd <= 0 then -- 429
				local panic = clamp01(1 - scavDist / 240) -- 430
				audio:playFoley( -- 431
					"village:undertable_heartbeat", -- 432
					"assets/audio/prologue/heartbeat.wav", -- 433
					0.32 + panic * 0.28, -- 434
					0, -- 435
					420 -- 436
				) -- 436
				self.undertableHeartbeatCd = 0.88 - panic * 0.3 -- 438
			end -- 438
		else -- 438
			self.undertableHeartbeatCd = math.min(self.undertableHeartbeatCd, 0.2) -- 441
		end -- 441
	else -- 441
		self.undertableHeartbeatCd = 0 -- 444
	end -- 444
	if dt > 0 and p.childMode and not inCutscene and (key == "outside" or key == "village" or key == "forest") then -- 448
		local moving = math.abs(p.player.vx) > 6 or math.abs(p.player.depthSpeed) > 6 or not p.player.onGround or p.gripping or p.aimHold > 0 -- 449
		if moving then -- 450
			self.childIdleSec = 0 -- 451
			self.childSelfKnockPending = -1 -- 452
		else -- 452
			self.childIdleSec = self.childIdleSec + dt -- 454
			if self.childSelfKnockCd > 0 then -- 455
				self.childSelfKnockCd = math.max(0, self.childSelfKnockCd - dt) -- 456
			end -- 456
			if self.childSelfKnockPending >= 0 then -- 458
				self.childSelfKnockPending = self.childSelfKnockPending - dt -- 459
				if self.childSelfKnockPending <= 0 then -- 460
					self.childSelfKnockPending = -1 -- 461
					audio:playFoley( -- 462
						"child:self_knock_2", -- 462
						"assets/audio/sfx/knock.wav", -- 462
						0.22, -- 462
						audio:panForWorldX(p.player.x), -- 462
						120 -- 462
					) -- 462
				end -- 462
			elseif self.childIdleSec >= 3.2 and self.childSelfKnockCd <= 0 then -- 464
				audio:playFoley( -- 465
					"child:self_knock_1", -- 465
					"assets/audio/sfx/knock.wav", -- 465
					0.2, -- 465
					audio:panForWorldX(p.player.x), -- 465
					120 -- 465
				) -- 465
				self.childSelfKnockPending = 0.22 -- 466
				self.childSelfKnockCd = 9.5 -- 467
			end -- 467
		end -- 467
	else -- 467
		self.childIdleSec = 0 -- 471
		self.childSelfKnockPending = -1 -- 472
	end -- 472
	self:syncLocomotionAndCombatFoley(dt, p, audio, inCutscene) -- 475
	self.prevPhase = p.phase -- 476
end -- 396
function SoundscapeDirector.prototype.syncLocomotionAndCombatFoley(self, dt, p, audio, suppressLocomotion) -- 479
	local a = p.player -- 480
	local pan = audio:panForWorldX(a.x) -- 481
	if not suppressLocomotion and dt > 0 then -- 483
		if a.rollT > 0 and self.prevRollT <= 0 then -- 485
			audio:playFoley( -- 486
				"foley:roll", -- 486
				FOL_ROOT .. "soldier_roll.wav", -- 486
				0.74, -- 486
				pan, -- 486
				220 -- 486
			) -- 486
		end -- 486
		if not a.onGround and self.prevOnGround and a.vy > 80 then -- 490
			local jPath = p.childMode and FOL_ROOT .. "jump_child.wav" or FOL_ROOT .. "jump_soldier.wav" -- 491
			audio:playFoley( -- 492
				"foley:jump", -- 492
				jPath, -- 492
				0.56, -- 492
				pan, -- 492
				160 -- 492
			) -- 492
		elseif a.onGround and not self.prevOnGround and self.prevVy < -60 then -- 493
			local lPath = p.childMode and FOL_ROOT .. "land_child.wav" or FOL_ROOT .. "land_soldier.wav" -- 494
			local impactVol = clamp01(0.36 + math.min( -- 495
				1, -- 495
				math.abs(self.prevVy) / 420 -- 495
			) * 0.42) -- 495
			audio:playFoley( -- 496
				"foley:land", -- 496
				lPath, -- 496
				impactVol, -- 496
				pan, -- 496
				120 -- 496
			) -- 496
		end -- 496
		if a.crouch and not self.prevCrouch and a.onGround then -- 500
			audio:playFoley( -- 501
				"foley:crouch", -- 501
				FOL_ROOT .. "crouch_rustle.wav", -- 501
				0.34, -- 501
				pan, -- 501
				180 -- 501
			) -- 501
		end -- 501
		local speedX = math.abs(a.vx) -- 505
		if a.onGround and a.rollT <= 0 and speedX > 12 then -- 506
			self.stepAccum = self.stepAccum + speedX * dt -- 507
			local stride = p.childMode and (a.crouch and 26 or 34) or 48 -- 508
			if self.stepAccum >= stride then -- 509
				self.stepAccum = self.stepAccum - stride -- 510
				self.stepIdx = self.stepIdx + 1 -- 511
				local stepInfo = self:pickPlayerFootstep(p, self.stepIdx) -- 512
				audio:playFoley( -- 513
					"foley:step", -- 513
					stepInfo.path, -- 513
					stepInfo.vol, -- 513
					pan, -- 513
					140 -- 513
				) -- 513
			end -- 513
		elseif speedX <= 4 then -- 515
			self.stepAccum = math.min(self.stepAccum, 16) -- 516
		end -- 516
		if p.room.key == "gatepath" and not p.childMode and p.partner.alive and math.abs(p.partner.vx) > 8 then -- 520
			self.partnerStepAccum = self.partnerStepAccum + math.abs(p.partner.vx) * dt -- 521
			if self.partnerStepAccum >= 32 then -- 522
				self.partnerStepAccum = self.partnerStepAccum - 32 -- 523
				self.partnerStepIdx = self.partnerStepIdx + 1 -- 524
				local cPath = CHILD_STONE_STEPS[self.partnerStepIdx % #CHILD_STONE_STEPS + 1] -- 525
				audio:playFoley( -- 526
					"foley:partner_step", -- 526
					cPath, -- 526
					0.44, -- 526
					audio:panForWorldX(p.partner.x), -- 526
					140 -- 526
				) -- 526
			end -- 526
		end -- 526
	end -- 526
	local i = 0 -- 532
	do -- 532
		i = 0 -- 533
		while i < #p.enemies do -- 533
			local en = p.enemies[i + 1] -- 534
			local warnNow = en.alive and en.warnT > 0 -- 535
			local warnWas = self.enemyWarnPrev[i] == true -- 536
			if warnNow and not warnWas then -- 537
				audio:playFoley( -- 538
					"combat:enemy_warn:" .. tostring(i), -- 538
					CMB_ROOT .. "enemy_warn.wav", -- 538
					0.68, -- 538
					audio:panForWorldX(en.x), -- 538
					300 -- 538
				) -- 538
			end -- 538
			self.enemyWarnPrev[i] = warnNow -- 540
			i = i + 1 -- 533
		end -- 533
	end -- 533
	self.prevOnGround = a.onGround -- 543
	self.prevVy = a.vy -- 544
	self.prevRollT = a.rollT -- 545
	self.prevCrouch = a.crouch -- 546
end -- 479
function SoundscapeDirector.prototype.pickPlayerFootstep(self, p, idx) -- 549
	if not p.childMode then -- 550
		return {path = SOLDIER_STONE_STEPS[idx % #SOLDIER_STONE_STEPS + 1], vol = p.player.crouch and 0.34 or 0.54} -- 551
	end -- 551
	local key = p.room.key -- 556
	local slowFactor = p.player.crouch and 0.52 or (math.abs(p.player.vx) <= 95 and 0.68 or 1) -- 557
	if key == "forest" then -- 558
		if p.player.x >= p.ox + 1310 then -- 559
			return {path = CHILD_WATER_STEPS[idx % #CHILD_WATER_STEPS + 1], vol = 0.46 * slowFactor} -- 560
		end -- 560
		return {path = CHILD_MOSS_STEPS[idx % #CHILD_MOSS_STEPS + 1], vol = 0.36 * slowFactor} -- 562
	end -- 562
	if key == "village" and p.player.x >= p.ox + 540 then -- 564
		return {path = CHILD_WATER_STEPS[idx % #CHILD_WATER_STEPS + 1], vol = 0.42 * slowFactor} -- 565
	end -- 565
	return {path = CHILD_STONE_STEPS[idx % #CHILD_STONE_STEPS + 1], vol = 0.48 * slowFactor} -- 567
end -- 549
return ____exports -- 549
