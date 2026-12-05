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
	local inCabinet = p.room.key == "prologue" and (p.phase == "prologue-wait" or p.phase == "prologue-hide") -- 171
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
	elseif key == "prologue" then -- 192
		if phase == "prologue-wake" or phase == "prologue-shadow" or phase == "prologue-escape" or phase == "prologue-hide" then -- 193
			desired = nil -- 194
		else -- 194
			desired = BGM_CATALOG.prologue -- 196
		end -- 196
	elseif key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" then -- 198
		desired = BGM_CATALOG.street -- 199
	elseif key == "checkpoint" or key == "c1-yard" or key == "c2-granary" then -- 200
		desired = BGM_CATALOG.checkpoint -- 201
	elseif key == "gate" then -- 202
		if phase == "gate-hold" then -- 203
			desired = BGM_CATALOG.gate_siege -- 204
		elseif phase == "gate-idle" then -- 205
			desired = BGM_CATALOG.checkpoint -- 206
			manualDuck = 0.65 -- 207
		elseif phase == "gate-send" or phase == "gate-farewell" then -- 208
			desired = nil -- 209
		elseif phase == "gate-count" then -- 210
			desired = BGM_CATALOG.gate_count -- 211
			if view.countNumber >= 18 then -- 212
				manualDuck = 0 -- 213
			elseif view.countNumber >= 15 then -- 214
				manualDuck = 0.35 -- 215
			end -- 215
		elseif phase == "gate-hand" or view.storyRoute == "soldier" and view.gateReunion.completed then -- 217
			desired = BGM_CATALOG.reunion -- 218
		elseif phase == "gate-walk" then -- 219
			desired = view.storyRoute == "soldier" and BGM_CATALOG.reunion or BGM_CATALOG.child_lone -- 220
		else -- 220
			desired = BGM_CATALOG.gate_count -- 222
			manualDuck = 0.35 -- 223
		end -- 223
	elseif key == "gatepath" then -- 225
		desired = BGM_CATALOG.reunion -- 226
	elseif key == "escort3" then -- 227
		desired = BGM_CATALOG.escort_bench -- 228
	elseif key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" then -- 229
		desired = BGM_CATALOG.escort_combat -- 230
	elseif key == "outside" or key == "village" then -- 231
		desired = BGM_CATALOG.child_lone -- 232
	elseif key == "forest" then -- 233
		desired = p.player.x >= p.ox + 1140 and BGM_CATALOG.creek_dawn or BGM_CATALOG.forest_stalk -- 234
	elseif key == "tower" then -- 235
		local endingActive = phase == "tower-knock" or phase == "tower-given" or phase == "tower-end" -- 236
		if endingActive then -- 237
			desired = view.storyRoute == "soldier" and BGM_CATALOG.ending_m03 or BGM_CATALOG.ending_f03 -- 238
		else -- 238
			desired = BGM_CATALOG.creek_dawn -- 240
			manualDuck = 0.72 -- 241
		end -- 241
	end -- 241
	audio:setBgmManualDuck(manualDuck) -- 245
	if desired == nil then -- 246
		if audio:getCurrentBgmId() ~= "" then -- 247
			audio:stopBgm(1.2) -- 248
		end -- 248
		return -- 250
	end -- 250
	local ____temp_0 -- 252
	if desired.id == "ending_f03" or desired.id == "ending_m03" then -- 252
		____temp_0 = self.prevPhase ~= "tower-knock" and self.prevPhase ~= "tower-given" and self.prevPhase ~= "tower-end" -- 253
	else -- 253
		____temp_0 = desired.id == "gate_siege" and self.prevPhase ~= "gate-hold" -- 254
	end -- 254
	local forceRestart = ____temp_0 -- 252
	audio:playBgm(desired.id, desired.path, { -- 256
		volume = desired.volume, -- 257
		looping = desired.looping, -- 258
		loopPoint = desired.loopPoint, -- 259
		fadeIn = desired.fadeIn, -- 260
		restart = forceRestart -- 261
	}) -- 261
end -- 179
function SoundscapeDirector.prototype.syncPlayAmbience(self, dt, p, view, audio) -- 265
	local key = p.room.key -- 266
	local phase = p.phase -- 267
	if key == "prologue" and phase ~= "prologue-wake" and view.visualMode ~= "museum" then -- 270
		audio:setSceneAmbience("scene_main_amb", "ambience", "assets/audio/prologue/night_distant_fire.ogg", 0.24) -- 271
	elseif key == "street" or key == "s1-crossroad" or key == "s2-drygoods" or key == "s3-archway" then -- 272
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "street_fire_ember_loop.ogg", 0.34) -- 273
	elseif key == "checkpoint" or key == "c1-yard" or key == "c2-granary" then -- 274
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "checkpoint_wind_chains_loop.ogg", 0.36) -- 275
	elseif key == "gate" and (phase == "gate-idle" or phase == "gate-hold" or phase == "gate-send") then -- 276
		local gateWounded = p.maxHp > 0 and p.hp * 100 < GATE_ROUTE_PERCENT * p.maxHp -- 277
		local ambPath = phase == "gate-send" and gateWounded and "assets/audio/prologue/night_distant_fire.ogg" or AMB_ROOT .. "gate_siege_ambience_loop.ogg" -- 278
		local ambVol = phase == "gate-hold" and 0.42 or (gateWounded and 0.38 or 0.28) -- 281
		audio:setSceneAmbience("scene_main_amb", "ambience", ambPath, ambVol) -- 282
	elseif key == "gatepath" or key == "escort1" or key == "escort2" or key == "escort4" or key == "escort5" then -- 283
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_mountain_night_loop.ogg", 0.34) -- 284
	elseif key == "escort3" then -- 285
		audio:setSceneAmbience("scene_main_amb", "ambience", AMB_ROOT .. "escort_bench_lantern_loop.ogg", 0.38) -- 286
	else -- 286
		audio:stopSceneAmbience("scene_main_amb", 0.3) -- 288
	end -- 288
	if key == "gate" and phase == "gate-hold" then -- 292
		if self.prevPhase ~= "gate-hold" then -- 293
			audio:playFoley( -- 294
				"gate:winch_start", -- 294
				CMB_ROOT .. "gate_winch_start.wav", -- 294
				0.8, -- 294
				-0.25, -- 294
				250 -- 294
			) -- 294
			self.gateTarpPlayed = false -- 295
		end -- 295
		local progress = clamp01(p.gateTick / 2700) -- 297
		audio:setSceneAmbience("scene_winch_chain", "ambience", AMB_ROOT .. "gate_winch_chain_loop.ogg", 0.26 + progress * 0.16) -- 298
		if not self.gateTarpPlayed and p.gateTick >= 720 then -- 299
			self.gateTarpPlayed = true -- 300
			audio:playFoley( -- 301
				"gate:tarp_fall", -- 301
				CMB_ROOT .. "gate_tarp_fall.wav", -- 301
				0.72, -- 301
				0.18, -- 301
				500 -- 301
			) -- 301
		end -- 301
	else -- 301
		if key == "gate" and self.prevPhase == "gate-hold" and phase == "gate-send" then -- 304
			audio:playFoley( -- 305
				"gate:winch_lock", -- 305
				CMB_ROOT .. "gate_winch_lock.wav", -- 305
				0.88, -- 305
				-0.1, -- 305
				250 -- 305
			) -- 305
		end -- 305
		audio:stopSceneAmbience("scene_winch_chain", 0.25) -- 307
	end -- 307
	local nearCulvert = p.room.arch.h > 0 and p.player.x >= p.room.arch.x0 - 40 and p.player.x <= p.room.arch.x1 + 40 or key == "village" and p.player.x >= p.ox + 520 or key == "forest" and p.player.x >= p.ox + 830 and p.player.x <= p.ox + 1230 -- 311
	if nearCulvert and view.visualMode ~= "museum" then -- 314
		audio:setSceneAmbience("scene_culvert_drip", "water", AMB_ROOT .. "culvert_drip_echo_loop.ogg", 0.3) -- 315
	else -- 315
		audio:stopSceneAmbience("scene_culvert_drip", 0.35) -- 317
	end -- 317
	if key ~= "outside" and p.room.cart.bodyW > 0 and dt > 0.0001 then -- 321
		local speed = math.abs(p.cartAxle - self.prevCartAxle) / dt -- 322
		if speed > 4 then -- 323
			local vol = math.min(0.46, 0.18 + speed / 64 * 0.28) -- 324
			audio:setSceneAmbience("scene_cart_wheel", "ambience", "assets/audio/child/cart_wheel_loop.wav", vol) -- 325
		else -- 325
			audio:stopSceneAmbience("scene_cart_wheel", 0.12) -- 327
		end -- 327
	else -- 327
		audio:stopSceneAmbience("scene_cart_wheel", 0.12) -- 330
	end -- 330
	self.prevCartAxle = p.cartAxle -- 332
end -- 265
function SoundscapeDirector.prototype.syncFoley(self, dt, p, view, audio) -- 335
	local key = p.room.key -- 336
	local inCutscene = view.visualMode == "museum" or key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-give") or key == "gate" and (p.phase == "gate-farewell" or p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand") or key == "tower" and (p.phase == "tower-knock" or p.phase == "tower-given" or p.phase == "tower-end") -- 337
	local offerCount = #p:getStoryTalentOffers() -- 343
	if offerCount > 0 and self.prevOfferCount == 0 then -- 344
		audio:playUi("ui:talent_appear", UI_ROOT .. "talent_appear.wav", 0.72, 0.2) -- 345
	end -- 345
	self.prevOfferCount = offerCount -- 347
	if not p.craftBench.active and self.prevWeapon ~= "" and p.equippedWeapon ~= self.prevWeapon then -- 350
		audio:playFoley( -- 351
			"weapon:switch", -- 351
			CMB_ROOT .. "weapon_switch_artifact.wav", -- 351
			0.78, -- 351
			0, -- 351
			140 -- 351
		) -- 351
	end -- 351
	self.prevWeapon = p.equippedWeapon -- 353
	if key == "village" and p.hasBottle and not self.prevHasBottle then -- 356
		audio:playFoley( -- 357
			"village:bottle_pickup", -- 357
			FOL_ROOT .. "bottle_pickup.wav", -- 357
			0.76, -- 357
			audio:panForWorldX(p.player.x), -- 357
			180 -- 357
		) -- 357
	end -- 357
	self.prevHasBottle = p.hasBottle -- 359
	if dt > 0 and key == "village" and p.childMode and p.player.crouch and p.room.scavenger ~= nil then -- 362
		local underTable = p.player.x >= p.ox + 286 and p.player.x <= p.ox + 432 -- 363
		local scavDist = math.abs(p.scavX - p.player.x) -- 364
		local scavDanger = p.scavState == "chase" or p.scavState == "turn" or scavDist <= 220 -- 365
		if underTable and scavDanger then -- 366
			self.undertableHeartbeatCd = self.undertableHeartbeatCd - dt -- 367
			if self.undertableHeartbeatCd <= 0 then -- 368
				local panic = clamp01(1 - scavDist / 240) -- 369
				audio:playFoley( -- 370
					"village:undertable_heartbeat", -- 371
					"assets/audio/prologue/heartbeat.wav", -- 372
					0.32 + panic * 0.28, -- 373
					0, -- 374
					420 -- 375
				) -- 375
				self.undertableHeartbeatCd = 0.88 - panic * 0.3 -- 377
			end -- 377
		else -- 377
			self.undertableHeartbeatCd = math.min(self.undertableHeartbeatCd, 0.2) -- 380
		end -- 380
	else -- 380
		self.undertableHeartbeatCd = 0 -- 383
	end -- 383
	if dt > 0 and p.childMode and not inCutscene and (key == "outside" or key == "village" or key == "forest") then -- 387
		local moving = math.abs(p.player.vx) > 6 or math.abs(p.player.depthSpeed) > 6 or not p.player.onGround or p.gripping or p.aimHold > 0 -- 388
		if moving then -- 389
			self.childIdleSec = 0 -- 390
			self.childSelfKnockPending = -1 -- 391
		else -- 391
			self.childIdleSec = self.childIdleSec + dt -- 393
			if self.childSelfKnockCd > 0 then -- 394
				self.childSelfKnockCd = math.max(0, self.childSelfKnockCd - dt) -- 395
			end -- 395
			if self.childSelfKnockPending >= 0 then -- 397
				self.childSelfKnockPending = self.childSelfKnockPending - dt -- 398
				if self.childSelfKnockPending <= 0 then -- 399
					self.childSelfKnockPending = -1 -- 400
					audio:playFoley( -- 401
						"child:self_knock_2", -- 401
						"assets/audio/sfx/knock.wav", -- 401
						0.22, -- 401
						audio:panForWorldX(p.player.x), -- 401
						120 -- 401
					) -- 401
				end -- 401
			elseif self.childIdleSec >= 3.2 and self.childSelfKnockCd <= 0 then -- 403
				audio:playFoley( -- 404
					"child:self_knock_1", -- 404
					"assets/audio/sfx/knock.wav", -- 404
					0.2, -- 404
					audio:panForWorldX(p.player.x), -- 404
					120 -- 404
				) -- 404
				self.childSelfKnockPending = 0.22 -- 405
				self.childSelfKnockCd = 9.5 -- 406
			end -- 406
		end -- 406
	else -- 406
		self.childIdleSec = 0 -- 410
		self.childSelfKnockPending = -1 -- 411
	end -- 411
	self:syncLocomotionAndCombatFoley(dt, p, audio, inCutscene) -- 414
	self.prevPhase = p.phase -- 415
end -- 335
function SoundscapeDirector.prototype.syncLocomotionAndCombatFoley(self, dt, p, audio, suppressLocomotion) -- 418
	local a = p.player -- 419
	local pan = audio:panForWorldX(a.x) -- 420
	if not suppressLocomotion and dt > 0 then -- 422
		if a.rollT > 0 and self.prevRollT <= 0 then -- 424
			audio:playFoley( -- 425
				"foley:roll", -- 425
				FOL_ROOT .. "soldier_roll.wav", -- 425
				0.74, -- 425
				pan, -- 425
				220 -- 425
			) -- 425
		end -- 425
		if not a.onGround and self.prevOnGround and a.vy > 80 then -- 429
			local jPath = p.childMode and FOL_ROOT .. "jump_child.wav" or FOL_ROOT .. "jump_soldier.wav" -- 430
			audio:playFoley( -- 431
				"foley:jump", -- 431
				jPath, -- 431
				0.56, -- 431
				pan, -- 431
				160 -- 431
			) -- 431
		elseif a.onGround and not self.prevOnGround and self.prevVy < -60 then -- 432
			local lPath = p.childMode and FOL_ROOT .. "land_child.wav" or FOL_ROOT .. "land_soldier.wav" -- 433
			local impactVol = clamp01(0.36 + math.min( -- 434
				1, -- 434
				math.abs(self.prevVy) / 420 -- 434
			) * 0.42) -- 434
			audio:playFoley( -- 435
				"foley:land", -- 435
				lPath, -- 435
				impactVol, -- 435
				pan, -- 435
				120 -- 435
			) -- 435
		end -- 435
		if a.crouch and not self.prevCrouch and a.onGround then -- 439
			audio:playFoley( -- 440
				"foley:crouch", -- 440
				FOL_ROOT .. "crouch_rustle.wav", -- 440
				0.34, -- 440
				pan, -- 440
				180 -- 440
			) -- 440
		end -- 440
		local speedX = math.abs(a.vx) -- 444
		if a.onGround and a.rollT <= 0 and speedX > 12 then -- 445
			self.stepAccum = self.stepAccum + speedX * dt -- 446
			local stride = p.childMode and (a.crouch and 26 or 34) or 48 -- 447
			if self.stepAccum >= stride then -- 448
				self.stepAccum = self.stepAccum - stride -- 449
				self.stepIdx = self.stepIdx + 1 -- 450
				local stepInfo = self:pickPlayerFootstep(p, self.stepIdx) -- 451
				audio:playFoley( -- 452
					"foley:step", -- 452
					stepInfo.path, -- 452
					stepInfo.vol, -- 452
					pan, -- 452
					140 -- 452
				) -- 452
			end -- 452
		elseif speedX <= 4 then -- 454
			self.stepAccum = math.min(self.stepAccum, 16) -- 455
		end -- 455
		if p.room.key == "gatepath" and not p.childMode and p.partner.alive and math.abs(p.partner.vx) > 8 then -- 459
			self.partnerStepAccum = self.partnerStepAccum + math.abs(p.partner.vx) * dt -- 460
			if self.partnerStepAccum >= 32 then -- 461
				self.partnerStepAccum = self.partnerStepAccum - 32 -- 462
				self.partnerStepIdx = self.partnerStepIdx + 1 -- 463
				local cPath = CHILD_STONE_STEPS[self.partnerStepIdx % #CHILD_STONE_STEPS + 1] -- 464
				audio:playFoley( -- 465
					"foley:partner_step", -- 465
					cPath, -- 465
					0.44, -- 465
					audio:panForWorldX(p.partner.x), -- 465
					140 -- 465
				) -- 465
			end -- 465
		end -- 465
	end -- 465
	local i = 0 -- 471
	do -- 471
		i = 0 -- 472
		while i < #p.enemies do -- 472
			local en = p.enemies[i + 1] -- 473
			local warnNow = en.alive and en.warnT > 0 -- 474
			local warnWas = self.enemyWarnPrev[i] == true -- 475
			if warnNow and not warnWas then -- 476
				audio:playFoley( -- 477
					"combat:enemy_warn:" .. tostring(i), -- 477
					CMB_ROOT .. "enemy_warn.wav", -- 477
					0.68, -- 477
					audio:panForWorldX(en.x), -- 477
					300 -- 477
				) -- 477
			end -- 477
			self.enemyWarnPrev[i] = warnNow -- 479
			i = i + 1 -- 472
		end -- 472
	end -- 472
	self.prevOnGround = a.onGround -- 482
	self.prevVy = a.vy -- 483
	self.prevRollT = a.rollT -- 484
	self.prevCrouch = a.crouch -- 485
end -- 418
function SoundscapeDirector.prototype.pickPlayerFootstep(self, p, idx) -- 488
	if not p.childMode then -- 489
		return {path = SOLDIER_STONE_STEPS[idx % #SOLDIER_STONE_STEPS + 1], vol = p.player.crouch and 0.34 or 0.54} -- 490
	end -- 490
	local key = p.room.key -- 495
	local slowFactor = p.player.crouch and 0.52 or (math.abs(p.player.vx) <= 95 and 0.68 or 1) -- 496
	if key == "forest" then -- 497
		if p.player.x >= p.ox + 1310 then -- 498
			return {path = CHILD_WATER_STEPS[idx % #CHILD_WATER_STEPS + 1], vol = 0.46 * slowFactor} -- 499
		end -- 499
		return {path = CHILD_MOSS_STEPS[idx % #CHILD_MOSS_STEPS + 1], vol = 0.36 * slowFactor} -- 501
	end -- 501
	if key == "village" and p.player.x >= p.ox + 540 then -- 503
		return {path = CHILD_WATER_STEPS[idx % #CHILD_WATER_STEPS + 1], vol = 0.42 * slowFactor} -- 504
	end -- 504
	return {path = CHILD_STONE_STEPS[idx % #CHILD_STONE_STEPS + 1], vol = 0.48 * slowFactor} -- 506
end -- 488
return ____exports -- 488
