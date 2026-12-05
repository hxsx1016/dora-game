-- [ts]: audio.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__Delete = ____lualib.__TS__Delete -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 21
local Audio = ____Dora.Audio -- 21
local AudioBus = ____Dora.AudioBus -- 21
local AudioSource = ____Dora.AudioSource -- 21
local Cache = ____Dora.Cache -- 21
local Content = ____Dora.Content -- 21
local Node = ____Dora.Node -- 21
local thread = ____Dora.thread -- 21
local ____afterimage_artifact = require("Script.watch.fe.renderer.afterimage_artifact") -- 25
local isArtifactWeaponId = ____afterimage_artifact.isArtifactWeaponId -- 25
local ALL_TRACKS = { -- 97
	"voice", -- 97
	"wind", -- 97
	"water", -- 97
	"ambience", -- 97
	"sfx" -- 97
} -- 97
local MAX_PLAY_LOG = 256 -- 98
local MAX_BGM_LOG = 64 -- 99
local VOL_EPS = 0.0015 -- 100
--- 空村铁盆段内 X（与 village_undertable.ts VILLAGE_BASIN_OFFSET_X = 548 保持单一真源对齐）
local VILLAGE_BASIN_OFFSET_X = 548 -- 102
local VILLAGE_BASIN_HIT_RADIUS = 24 -- 103
local VILLAGE_SOFT_HIT_RADIUS = 34 -- 104
local UI_PREWARM_FILES = { -- 106
	"assets/audio/ui/menu_hover.ogg", -- 107
	"assets/audio/ui/menu_confirm.ogg", -- 108
	"assets/audio/ui/menu_back.ogg", -- 109
	"assets/audio/ui/game_start.ogg", -- 110
	"assets/audio/ui/pause_open.ogg", -- 111
	"assets/audio/ui/pause_close.ogg", -- 112
	"assets/audio/ui/setting_toggle.ogg", -- 113
	"assets/audio/ui/chapter_banner.ogg", -- 114
	"assets/audio/ui/talent_appear.ogg", -- 115
	"assets/audio/ui/talent_pick.ogg", -- 116
	"assets/audio/ui/segment_clear.ogg" -- 117
} -- 117
local VOICE_CUE_ROOT = "assets/audio/voice_cue/" -- 120
local SPEAKER_VOICE_CUES = { -- 121
	zhoushu = {VOICE_CUE_ROOT .. "zhoushu_1.ogg", VOICE_CUE_ROOT .. "zhoushu_2.ogg", VOICE_CUE_ROOT .. "zhoushu_3.ogg"}, -- 122
	xiaoman = {VOICE_CUE_ROOT .. "xiaoman_1.ogg", VOICE_CUE_ROOT .. "xiaoman_2.ogg", VOICE_CUE_ROOT .. "xiaoman_3.ogg"}, -- 127
	xiaoman_urgent = {VOICE_CUE_ROOT .. "xiaoman_urgent_1.ogg", VOICE_CUE_ROOT .. "xiaoman_urgent_2.ogg"}, -- 132
	raider = {VOICE_CUE_ROOT .. "raider_1.ogg", VOICE_CUE_ROOT .. "raider_2.ogg", VOICE_CUE_ROOT .. "raider_3.ogg"}, -- 136
	scavenger = {VOICE_CUE_ROOT .. "scavenger_1.ogg", VOICE_CUE_ROOT .. "scavenger_2.ogg", VOICE_CUE_ROOT .. "scavenger_3.ogg"}, -- 141
	guard = {VOICE_CUE_ROOT .. "guard_1.ogg", VOICE_CUE_ROOT .. "guard_2.ogg", VOICE_CUE_ROOT .. "guard_3.ogg"}, -- 146
	father = {VOICE_CUE_ROOT .. "father_1.ogg", VOICE_CUE_ROOT .. "father_2.ogg"}, -- 151
	mother = {VOICE_CUE_ROOT .. "mother_1.ogg", VOICE_CUE_ROOT .. "mother_2.ogg"}, -- 155
	narrator = {VOICE_CUE_ROOT .. "narrator_1.ogg", VOICE_CUE_ROOT .. "narrator_2.ogg"} -- 159
} -- 159
local function clamp01(v) -- 165
	return math.max( -- 166
		0, -- 166
		math.min(1, v) -- 166
	) -- 166
end -- 165
local function clampPan(v) -- 169
	return math.max( -- 170
		-0.85, -- 170
		math.min(0.85, v) -- 170
	) -- 170
end -- 169
--- Dora SSR Lua 运行时中，AudioBus / AudioSource 为带 __call 元表的可调用表（type 为 "table" 而非 "function"）。
-- 统一以 isCallableCtor 判定，避免音轨总线与循环声源在实机下退化失效。
local function isCallableCtor(ctor) -- 177
	return ctor ~= nil and (type(ctor) == "function" or type(ctor) == "table") -- 178
end -- 177
local function safeCreateBus() -- 181
	if not isCallableCtor(AudioBus) then -- 182
		return nil -- 183
	end -- 183
	do -- 183
		local function ____catch() -- 183
			return true, nil -- 188
		end -- 188
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 188
			return true, AudioBus() -- 186
		end) -- 186
		if not ____try then -- 186
			____hasReturned, ____returnValue = ____catch() -- 186
		end -- 186
		if ____hasReturned then -- 186
			return ____returnValue -- 185
		end -- 185
	end -- 185
end -- 181
local function safeCreateSource(path, autoRemove, bus) -- 192
	if not isCallableCtor(AudioSource) then -- 197
		return nil -- 198
	end -- 198
	do -- 198
		local function ____catch() -- 198
			return true, nil -- 203
		end -- 203
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 203
			return true, AudioSource(path, autoRemove, bus) -- 201
		end) -- 201
		if not ____try then -- 201
			____hasReturned, ____returnValue = ____catch() -- 201
		end -- 201
		if ____hasReturned then -- 201
			return ____returnValue -- 200
		end -- 200
	end -- 200
end -- 192
local function safeAudioPlay(path, loop) -- 207
	if type(Audio) == "nil" or type(Audio.play) ~= "function" then -- 208
		return 0 -- 209
	end -- 209
	do -- 209
		local function ____catch() -- 209
			return true, 0 -- 214
		end -- 214
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 214
			return true, Audio:play(path, loop) -- 212
		end) -- 212
		if not ____try then -- 212
			____hasReturned, ____returnValue = ____catch() -- 212
		end -- 212
		if ____hasReturned then -- 212
			return ____returnValue -- 211
		end -- 211
	end -- 211
end -- 207
local function safePlayBackground(src) -- 218
	do -- 218
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 218
			if type(src.playBackground) == "function" then -- 220
				return true, src:playBackground() -- 221
			end -- 221
		end) -- 221
		if ____try and ____hasReturned then -- 221
			return ____returnValue -- 219
		end -- 219
	end -- 219
	do -- 219
		local function ____catch() -- 219
			return true, false -- 229
		end -- 229
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 229
			return true, src:play() -- 227
		end) -- 227
		if not ____try then -- 227
			____hasReturned, ____returnValue = ____catch() -- 227
		end -- 227
		if ____hasReturned then -- 227
			return ____returnValue -- 226
		end -- 226
	end -- 226
end -- 218
local function safeSetLowpass(bus, active, cutoffHz, fadeSec, alreadyAttached) -- 233
	if bus == nil then -- 240
		return alreadyAttached -- 241
	end -- 241
	do -- 241
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 241
			if active then -- 244
				if not alreadyAttached then -- 245
					bus:setFilter(0, "BiquadResonant") -- 246
					bus:setFilterParameter(0, 1, 0) -- 247
					bus:setFilterParameter(0, 2, 7900) -- 248
					bus:setFilterParameter(0, 3, 1.15) -- 249
					bus:setFilterParameter(0, 0, 0) -- 250
				end -- 250
				bus:fadeFilterParameter( -- 252
					0, -- 252
					0, -- 252
					1, -- 252
					math.max(0.02, fadeSec) -- 252
				) -- 252
				bus:fadeFilterParameter( -- 253
					0, -- 253
					2, -- 253
					cutoffHz, -- 253
					math.max(0.02, fadeSec) -- 253
				) -- 253
				return true, true -- 254
			elseif alreadyAttached then -- 255
				bus:fadeFilterParameter( -- 256
					0, -- 256
					2, -- 256
					7900, -- 256
					math.max(0.02, fadeSec) -- 256
				) -- 256
				bus:fadeFilterParameter( -- 257
					0, -- 257
					0, -- 257
					0, -- 257
					math.max(0.02, fadeSec) -- 257
				) -- 257
			end -- 257
		end) -- 257
		if ____try and ____hasReturned then -- 257
			return ____returnValue -- 243
		end -- 243
	end -- 243
	return alreadyAttached -- 262
end -- 233
local function resolveExisting(preferred, fallback) -- 265
	if preferred ~= "" and Content:exist(preferred) then -- 266
		return preferred -- 267
	end -- 267
	return fallback -- 269
end -- 265
____exports.AudioDirector = __TS__Class() -- 272
local AudioDirector = ____exports.AudioDirector -- 272
AudioDirector.name = "AudioDirector" -- 272
function AudioDirector.prototype.____constructor(self) -- 341
	self.lastAppliedBgmBusGain = -1 -- 281
	self.lastAppliedUiBusGain = -1 -- 282
	self.bgmVolume = 1 -- 283
	self.bgmMuted = false -- 284
	self.userMasterVol = 1 -- 287
	self.userBgmVol = 0.8 -- 288
	self.userSfxVol = 0.9 -- 289
	self.userVoiceVol = 1 -- 290
	self.activeSources = {} -- 293
	self.activeHandlers = {} -- 294
	self.uiSources = {} -- 295
	self.uiHandlers = {} -- 296
	self.activeLoops = {} -- 297
	self.sceneAmbSlots = {} -- 298
	self.bgmFadeTimer = 0 -- 304
	self.bgmFadeDuration = 0 -- 305
	self.bgmTargetDuck = 1 -- 308
	self.bgmDuckGain = 1 -- 309
	self.bgmVoiceDuckHold = 0 -- 310
	self.bgmVoiceDuckFloor = 0.48 -- 311
	self.bgmManualDuck = 1 -- 312
	self.bgmPauseGain = 1 -- 313
	self.bgmMenuSubGain = 1 -- 314
	self.bgmMuffled = false -- 315
	self.menuSubMuffled = false -- 316
	self.spaceMuffled = false -- 317
	self.bgmFilterMode = "none" -- 318
	self.envFilterMode = "none" -- 319
	self.bgmFilterAttached = false -- 320
	self.windFilterAttached = false -- 321
	self.ambFilterAttached = false -- 322
	self.waterFilterAttached = false -- 323
	self.bgmLog = {} -- 324
	self.dedupeSet = {} -- 326
	self.playLog = {} -- 327
	self.uiCooldowns = {} -- 328
	self.foleyCooldowns = {} -- 329
	self.variantLastIdx = {} -- 330
	self.clockSec = 0 -- 331
	self.jitterSeq = 0 -- 332
	self.dialogueCueCount = 0 -- 333
	self.lastDialogueCueSpeaker = "" -- 334
	self.camCenterX = 0 -- 335
	self.camSpanX = 1000 -- 336
	self.paused = false -- 337
	self.appSuspended = false -- 338
	self.worldPlaySpeed = 1 -- 339
	self.buses = { -- 342
		voice = safeCreateBus(), -- 343
		wind = safeCreateBus(), -- 344
		water = safeCreateBus(), -- 345
		ambience = safeCreateBus(), -- 346
		sfx = safeCreateBus() -- 347
	} -- 347
	self.bgmBus = safeCreateBus() -- 349
	self.uiBus = safeCreateBus() -- 350
	self.trackVolumes = { -- 351
		voice = 1, -- 352
		wind = 1, -- 353
		water = 1, -- 354
		ambience = 1, -- 355
		sfx = 1 -- 356
	} -- 356
	self.trackMuted = { -- 358
		voice = false, -- 359
		wind = false, -- 360
		water = false, -- 361
		ambience = false, -- 362
		sfx = false -- 363
	} -- 363
	self.lastAppliedTrackGain = { -- 365
		voice = -1, -- 366
		wind = -1, -- 367
		water = -1, -- 368
		ambience = -1, -- 369
		sfx = -1 -- 370
	} -- 370
	self:syncAllBusGains() -- 372
end -- 341
function AudioDirector.prototype.attachHost(self, parent) -- 376
	if self.hostNode ~= nil then -- 377
		return -- 378
	end -- 378
	local n = Node() -- 380
	n.order = -1 -- 381
	n:addTo(parent) -- 382
	self.hostNode = n -- 383
end -- 376
function AudioDirector.prototype.prewarmUiAudio(self) -- 387
	local list = {} -- 388
	local i = 0 -- 389
	do -- 389
		i = 0 -- 390
		while i < #UI_PREWARM_FILES do -- 390
			local p = UI_PREWARM_FILES[i + 1] -- 391
			if Content:exist(p) then -- 392
				list[#list + 1] = p -- 393
			end -- 393
			i = i + 1 -- 390
		end -- 390
	end -- 390
	if #list == 0 then -- 396
		return -- 397
	end -- 397
	if type(thread) == "function" and type(Cache) ~= "nil" and type(Cache.loadAsync) == "function" then -- 399
		do -- 399
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 399
				thread(function() -- 401
					Cache:loadAsync(list) -- 402
					return true -- 403
				end) -- 401
				return true -- 405
			end) -- 405
			if ____try and ____hasReturned then -- 405
				return ____returnValue -- 400
			end -- 400
		end -- 400
	end -- 400
	if type(Cache) ~= "nil" and type(Cache.load) == "function" then -- 410
		do -- 410
			i = 0 -- 411
			while i < #list do -- 411
				do -- 411
					pcall(function() -- 411
						Cache:load(list[i + 1]) -- 413
					end) -- 413
				end -- 413
				i = i + 1 -- 411
			end -- 411
		end -- 411
	end -- 411
end -- 387
function AudioDirector.prototype.setCameraRef(self, centerX, worldSpanX) -- 422
	self.camCenterX = centerX -- 423
	self.camSpanX = math.max(240, worldSpanX) -- 424
end -- 422
function AudioDirector.prototype.panForWorldX(self, worldX) -- 428
	return clampPan((worldX - self.camCenterX) / (self.camSpanX * 0.48)) -- 429
end -- 428
function AudioDirector.prototype.pickVariant(self, poolKey, candidates) -- 433
	if #candidates == 0 then -- 434
		return "" -- 435
	end -- 435
	if #candidates == 1 then -- 437
		return candidates[1] -- 438
	end -- 438
	local prev = self.variantLastIdx[poolKey] or -1 -- 440
	self.jitterSeq = (self.jitterSeq + 1) % 97 -- 441
	local idx = (prev + 1 + self.jitterSeq % (#candidates - 1)) % #candidates -- 442
	if idx == prev then -- 443
		idx = (prev + 1) % #candidates -- 444
	end -- 444
	self.variantLastIdx[poolKey] = idx -- 446
	return candidates[idx + 1] -- 447
end -- 433
function AudioDirector.prototype.applyUserVolumes(self, s) -- 451
	self.userMasterVol = clamp01(s.masterVol) -- 452
	self.userBgmVol = clamp01(s.bgmVol) -- 453
	self.userSfxVol = clamp01(s.sfxVol) -- 454
	self.userVoiceVol = clamp01(s.voiceVol) -- 455
	self:syncAllBusGains() -- 456
end -- 451
function AudioDirector.prototype.getUserVolumes(self) -- 459
	return {masterVol = self.userMasterVol, bgmVol = self.userBgmVol, sfxVol = self.userSfxVol, voiceVol = self.userVoiceVol} -- 460
end -- 459
function AudioDirector.prototype.isPaused(self) -- 468
	return self.paused -- 469
end -- 468
function AudioDirector.prototype.isAppSuspended(self) -- 472
	return self.appSuspended -- 473
end -- 472
function AudioDirector.prototype.getTrackVolume(self, track) -- 476
	return self.trackVolumes[track] -- 477
end -- 476
function AudioDirector.prototype.setTrackVolume(self, track, volume) -- 480
	local clamped = clamp01(volume) -- 481
	if math.abs(self.trackVolumes[track] - clamped) < VOL_EPS then -- 482
		return -- 483
	end -- 483
	self.trackVolumes[track] = clamped -- 485
	self:syncBusGain(track) -- 486
end -- 480
function AudioDirector.prototype.getBgmVolume(self) -- 489
	return self.bgmVolume -- 490
end -- 489
function AudioDirector.prototype.setBgmVolume(self, volume) -- 493
	local clamped = clamp01(volume) -- 494
	if math.abs(self.bgmVolume - clamped) < VOL_EPS then -- 495
		return -- 496
	end -- 496
	self.bgmVolume = clamped -- 498
	self:syncBgmBusGain() -- 499
end -- 493
function AudioDirector.prototype.isTrackMuted(self, track) -- 502
	return self.trackMuted[track] -- 503
end -- 502
function AudioDirector.prototype.setTrackMuted(self, track, muted) -- 506
	if self.trackMuted[track] == muted then -- 507
		return -- 508
	end -- 508
	self.trackMuted[track] = muted -- 510
	self:syncBusGain(track) -- 511
	if track == "sfx" then -- 512
		self:syncUiBusGain() -- 513
	end -- 513
end -- 506
function AudioDirector.prototype.isAllMuted(self) -- 518
	local i = 0 -- 519
	do -- 519
		i = 0 -- 520
		while i < #ALL_TRACKS do -- 520
			if not self.trackMuted[ALL_TRACKS[i + 1]] then -- 521
				return false -- 522
			end -- 522
			i = i + 1 -- 520
		end -- 520
	end -- 520
	return true -- 525
end -- 518
function AudioDirector.prototype.setAllMuted(self, muted) -- 529
	local i = 0 -- 530
	do -- 530
		i = 0 -- 531
		while i < #ALL_TRACKS do -- 531
			self.trackMuted[ALL_TRACKS[i + 1]] = muted -- 532
			self:syncBusGain(ALL_TRACKS[i + 1]) -- 533
			i = i + 1 -- 531
		end -- 531
	end -- 531
	self.bgmMuted = muted -- 535
	self:syncBgmBusGain() -- 536
	self:syncUiBusGain() -- 537
end -- 529
function AudioDirector.prototype.toggleAllMuted(self) -- 541
	local next = not self:isAllMuted() -- 542
	self:setAllMuted(next) -- 543
	return next -- 544
end -- 541
function AudioDirector.prototype.unlockAndResyncAfterGesture(self) -- 552
	self:prewarmUiAudio() -- 553
	self:syncAllBusGains() -- 554
	if self.appSuspended then -- 555
		return -- 556
	end -- 556
	self:resyncLoopMap(self.activeLoops) -- 558
	self:resyncLoopMap(self.sceneAmbSlots) -- 559
	if self.menuAmbSlot ~= nil then -- 560
		self:resyncSingleLoop(self.menuAmbSlot) -- 561
	end -- 561
	if self.bgmCurrent ~= nil then -- 563
		local slot = self.bgmCurrent -- 564
		local stillPlaying = slot.source ~= nil and slot.source.playing -- 565
		if not stillPlaying and slot.handler == nil and slot.path ~= "" and Content:exist(slot.path) then -- 566
			self:startBgmSlotSource(slot) -- 567
		else -- 567
			self:applyBgmSlotGain(slot) -- 569
		end -- 569
	end -- 569
	if self.bgmLayer ~= nil and self.bgmLayer.targetMix > 0.01 then -- 572
		local layer = self.bgmLayer -- 573
		local stillPlaying = layer.source ~= nil and layer.source.playing -- 574
		if not stillPlaying and layer.handler == nil and layer.path ~= "" and Content:exist(layer.path) then -- 575
			self:startBgmLayerSource(layer) -- 576
		else -- 576
			self:applyBgmLayerGain(layer) -- 578
		end -- 578
	end -- 578
end -- 552
function AudioDirector.prototype.resyncLoopMap(self, map) -- 583
	for loopId in pairs(map) do -- 584
		self:resyncSingleLoop(map[loopId]) -- 585
	end -- 585
end -- 583
function AudioDirector.prototype.resyncSingleLoop(self, entry) -- 589
	local bus = self.buses[entry.track] -- 590
	local trackGain = self:effectiveTrackGain(entry.track) -- 591
	local targetVol = bus ~= nil and entry.volume or entry.volume * trackGain -- 592
	local stillPlaying = entry.source ~= nil and entry.source.playing -- 593
	if stillPlaying or entry.handler ~= nil then -- 594
		if entry.source ~= nil and math.abs(entry.lastAppliedVol - targetVol) >= VOL_EPS then -- 595
			entry.source.volume = targetVol -- 596
			entry.lastAppliedVol = targetVol -- 597
		end -- 597
		return -- 599
	end -- 599
	if entry.path ~= "" and Content:exist(entry.path) then -- 601
		local created = safeCreateSource(entry.path, false, bus) -- 602
		if created ~= nil then -- 603
			created.looping = true -- 604
			created.volume = targetVol -- 605
			if self.hostNode ~= nil then -- 606
				created:addTo(self.hostNode) -- 607
			end -- 607
			if created:play() then -- 609
				entry.source = created -- 610
				entry.lastAppliedVol = targetVol -- 611
			else -- 611
				created:removeFromParent(true) -- 613
			end -- 613
		else -- 613
			local h = safeAudioPlay(entry.path, true) -- 616
			if h > 0 then -- 617
				entry.handler = h -- 618
			end -- 618
		end -- 618
	end -- 618
end -- 589
function AudioDirector.prototype.setWorldPlaySpeed(self, speed) -- 625
	local next = math.max( -- 626
		0.25, -- 626
		math.min(2, speed) -- 626
	) -- 626
	local wantMuffle = next < 0.85 -- 627
	if wantMuffle ~= self.bgmMuffled then -- 628
		self.bgmMuffled = wantMuffle -- 629
		self:refreshBgmFilter() -- 630
	end -- 630
	if math.abs(next - self.worldPlaySpeed) < 0.001 then -- 632
		return -- 633
	end -- 633
	self.worldPlaySpeed = next -- 635
	local worldTracks = {"wind", "water", "ambience", "sfx"} -- 637
	local i = 0 -- 638
	do -- 638
		i = 0 -- 639
		while i < #worldTracks do -- 639
			local bus = self.buses[worldTracks[i + 1]] -- 640
			if bus ~= nil then -- 641
				bus.playSpeed = next -- 642
			end -- 642
			i = i + 1 -- 639
		end -- 639
	end -- 639
end -- 625
function AudioDirector.prototype.setSpaceMuffled(self, muffled) -- 648
	if self.spaceMuffled == muffled then -- 649
		return -- 650
	end -- 650
	self.spaceMuffled = muffled -- 652
	self:refreshEnvFilter() -- 653
end -- 648
function AudioDirector.prototype.setMenuSubscreenMuffled(self, muffled) -- 657
	if self.menuSubMuffled == muffled then -- 658
		return -- 659
	end -- 659
	self.menuSubMuffled = muffled -- 661
	self:refreshBgmFilter() -- 662
end -- 657
function AudioDirector.prototype.refreshBgmFilter(self) -- 665
	local nextMode = "none" -- 666
	if self.bgmMuffled then -- 667
		nextMode = "slowmo" -- 668
	elseif self.paused then -- 669
		nextMode = "pause" -- 670
	elseif self.menuSubMuffled then -- 671
		nextMode = "menusub" -- 672
	end -- 672
	if nextMode == self.bgmFilterMode then -- 674
		return -- 675
	end -- 675
	self.bgmFilterMode = nextMode -- 677
	if nextMode == "slowmo" then -- 678
		self.bgmFilterAttached = safeSetLowpass( -- 679
			self.bgmBus, -- 679
			true, -- 679
			950, -- 679
			0.18, -- 679
			self.bgmFilterAttached -- 679
		) -- 679
	elseif nextMode == "pause" then -- 680
		self.bgmFilterAttached = safeSetLowpass( -- 681
			self.bgmBus, -- 681
			true, -- 681
			1350, -- 681
			0.22, -- 681
			self.bgmFilterAttached -- 681
		) -- 681
	elseif nextMode == "menusub" then -- 682
		self.bgmFilterAttached = safeSetLowpass( -- 683
			self.bgmBus, -- 683
			true, -- 683
			3600, -- 683
			0.25, -- 683
			self.bgmFilterAttached -- 683
		) -- 683
	else -- 683
		self.bgmFilterAttached = safeSetLowpass( -- 685
			self.bgmBus, -- 685
			false, -- 685
			7900, -- 685
			0.25, -- 685
			self.bgmFilterAttached -- 685
		) -- 685
	end -- 685
end -- 665
function AudioDirector.prototype.refreshEnvFilter(self) -- 689
	local nextMode = "none" -- 690
	if self.paused then -- 691
		nextMode = "pause" -- 692
	elseif self.spaceMuffled then -- 693
		nextMode = "space" -- 694
	end -- 694
	if nextMode == self.envFilterMode then -- 696
		return -- 697
	end -- 697
	self.envFilterMode = nextMode -- 699
	if nextMode == "pause" then -- 700
		self.windFilterAttached = safeSetLowpass( -- 701
			self.buses.wind, -- 701
			true, -- 701
			900, -- 701
			0.22, -- 701
			self.windFilterAttached -- 701
		) -- 701
		self.ambFilterAttached = safeSetLowpass( -- 702
			self.buses.ambience, -- 702
			true, -- 702
			1100, -- 702
			0.22, -- 702
			self.ambFilterAttached -- 702
		) -- 702
		self.waterFilterAttached = safeSetLowpass( -- 703
			self.buses.water, -- 703
			true, -- 703
			1000, -- 703
			0.22, -- 703
			self.waterFilterAttached -- 703
		) -- 703
	elseif nextMode == "space" then -- 704
		self.windFilterAttached = safeSetLowpass( -- 705
			self.buses.wind, -- 705
			true, -- 705
			1100, -- 705
			0.25, -- 705
			self.windFilterAttached -- 705
		) -- 705
		self.ambFilterAttached = safeSetLowpass( -- 706
			self.buses.ambience, -- 706
			true, -- 706
			1450, -- 706
			0.25, -- 706
			self.ambFilterAttached -- 706
		) -- 706
		self.waterFilterAttached = safeSetLowpass( -- 707
			self.buses.water, -- 707
			false, -- 707
			7900, -- 707
			0.25, -- 707
			self.waterFilterAttached -- 707
		) -- 707
	else -- 707
		self.windFilterAttached = safeSetLowpass( -- 709
			self.buses.wind, -- 709
			false, -- 709
			7900, -- 709
			0.25, -- 709
			self.windFilterAttached -- 709
		) -- 709
		self.ambFilterAttached = safeSetLowpass( -- 710
			self.buses.ambience, -- 710
			false, -- 710
			7900, -- 710
			0.25, -- 710
			self.ambFilterAttached -- 710
		) -- 710
		self.waterFilterAttached = safeSetLowpass( -- 711
			self.buses.water, -- 711
			false, -- 711
			7900, -- 711
			0.25, -- 711
			self.waterFilterAttached -- 711
		) -- 711
	end -- 711
end -- 689
function AudioDirector.prototype.effectiveTrackGain(self, track) -- 715
	if self.trackMuted[track] then -- 716
		return 0 -- 717
	end -- 717
	local userCat = track == "voice" and self.userVoiceVol or self.userSfxVol -- 719
	local pauseScale = 1 -- 720
	if self.paused then -- 721
		if track == "sfx" or track == "voice" then -- 722
			pauseScale = 0 -- 723
		else -- 723
			pauseScale = 0.28 -- 726
		end -- 726
	end -- 726
	return clamp01(self.trackVolumes[track] * self.userMasterVol * userCat * pauseScale) -- 729
end -- 715
function AudioDirector.prototype.effectiveUiGain(self) -- 732
	if self:isAllMuted() or self.trackMuted.sfx then -- 733
		return 0 -- 734
	end -- 734
	return clamp01(self.userMasterVol * self.userSfxVol) -- 736
end -- 732
function AudioDirector.prototype.effectiveBgmGain(self) -- 739
	if self.bgmMuted then -- 740
		return 0 -- 741
	end -- 741
	return clamp01(self.bgmVolume * self.bgmDuckGain * self.bgmPauseGain * self.bgmMenuSubGain * self.userMasterVol * self.userBgmVol) -- 743
end -- 739
function AudioDirector.prototype.syncBusGain(self, track) -- 753
	local bus = self.buses[track] -- 754
	local gain = self:effectiveTrackGain(track) -- 755
	if bus ~= nil then -- 756
		if math.abs(self.lastAppliedTrackGain[track] - gain) >= VOL_EPS then -- 757
			bus.volume = gain -- 758
			self.lastAppliedTrackGain[track] = gain -- 759
		end -- 759
		return -- 761
	end -- 761
	self.lastAppliedTrackGain[track] = gain -- 763
	for id in pairs(self.activeLoops) do -- 765
		local e = self.activeLoops[id] -- 766
		if e.track == track and e.source ~= nil then -- 767
			local v = e.volume * gain -- 768
			if math.abs(e.lastAppliedVol - v) >= VOL_EPS then -- 769
				e.source.volume = v -- 770
				e.lastAppliedVol = v -- 771
			end -- 771
		end -- 771
	end -- 771
	for id in pairs(self.sceneAmbSlots) do -- 775
		local e = self.sceneAmbSlots[id] -- 776
		if e.track == track and e.source ~= nil then -- 777
			local v = e.volume * gain -- 778
			if math.abs(e.lastAppliedVol - v) >= VOL_EPS then -- 779
				e.source.volume = v -- 780
				e.lastAppliedVol = v -- 781
			end -- 781
		end -- 781
	end -- 781
	if self.menuAmbSlot ~= nil and self.menuAmbSlot.track == track and self.menuAmbSlot.source ~= nil then -- 785
		local v = self.menuAmbSlot.volume * gain -- 786
		if math.abs(self.menuAmbSlot.lastAppliedVol - v) >= VOL_EPS then -- 787
			self.menuAmbSlot.source.volume = v -- 788
			self.menuAmbSlot.lastAppliedVol = v -- 789
		end -- 789
	end -- 789
end -- 753
function AudioDirector.prototype.syncUiBusGain(self) -- 794
	local gain = self:effectiveUiGain() -- 795
	if self.uiBus ~= nil and math.abs(self.lastAppliedUiBusGain - gain) >= VOL_EPS then -- 796
		self.uiBus.volume = gain -- 797
		self.lastAppliedUiBusGain = gain -- 798
	end -- 798
end -- 794
function AudioDirector.prototype.syncBgmBusGain(self) -- 802
	local gain = self:effectiveBgmGain() -- 803
	if self.bgmBus ~= nil then -- 804
		if math.abs(self.lastAppliedBgmBusGain - gain) >= VOL_EPS then -- 805
			self.bgmBus.volume = gain -- 806
			self.lastAppliedBgmBusGain = gain -- 807
		end -- 807
	else -- 807
		self.lastAppliedBgmBusGain = gain -- 810
		if self.bgmCurrent ~= nil then -- 811
			self:applyBgmSlotGain(self.bgmCurrent) -- 812
		end -- 812
		if self.bgmFading ~= nil then -- 814
			self:applyBgmSlotGain(self.bgmFading) -- 815
		end -- 815
		if self.bgmLayer ~= nil then -- 817
			self:applyBgmLayerGain(self.bgmLayer) -- 818
		end -- 818
	end -- 818
end -- 802
function AudioDirector.prototype.syncAllBusGains(self) -- 823
	local i = 0 -- 824
	do -- 824
		i = 0 -- 825
		while i < #ALL_TRACKS do -- 825
			self:syncBusGain(ALL_TRACKS[i + 1]) -- 826
			i = i + 1 -- 825
		end -- 825
	end -- 825
	self:syncBgmBusGain() -- 828
	self:syncUiBusGain() -- 829
end -- 823
function AudioDirector.prototype.applyBgmSlotGain(self, slot) -- 832
	if slot.source == nil then -- 833
		return -- 834
	end -- 834
	local cueVol = clamp01(slot.baseVolume * slot.currentFade) -- 836
	local target = self.bgmBus ~= nil and cueVol or cueVol * self:effectiveBgmGain() -- 837
	if math.abs(slot.lastAppliedVol - target) >= VOL_EPS then -- 838
		slot.source.volume = target -- 839
		slot.lastAppliedVol = target -- 840
	end -- 840
end -- 832
function AudioDirector.prototype.applyBgmLayerGain(self, layer) -- 844
	if layer.source == nil then -- 845
		return -- 846
	end -- 846
	local cueVol = clamp01(layer.baseVolume * layer.currentMix) -- 848
	local target = self.bgmBus ~= nil and cueVol or cueVol * self:effectiveBgmGain() -- 849
	if math.abs(layer.lastAppliedVol - target) >= VOL_EPS then -- 850
		layer.source.volume = target -- 851
		layer.lastAppliedVol = target -- 852
	end -- 852
end -- 844
function AudioDirector.prototype.startBgmSlotSource(self, slot) -- 856
	if slot.path == "" or not Content:exist(slot.path) then -- 857
		return false -- 858
	end -- 858
	local src = safeCreateSource(slot.path, false, self.bgmBus) -- 860
	if src ~= nil then -- 861
		src.looping = slot.looping -- 862
		if slot.looping and slot.loopPoint > 0.01 then -- 863
			do -- 863
				pcall(function() -- 863
					src:setLoopPoint(slot.loopPoint) -- 865
				end) -- 865
			end -- 865
		end -- 865
		do -- 865
			pcall(function() -- 865
				src:setProtected(true) -- 871
			end) -- 871
		end -- 871
		slot.source = src -- 875
		local initFade = math.max(0.001, slot.currentFade) -- 877
		local initCue = clamp01(slot.baseVolume * initFade) -- 878
		local initVol = self.bgmBus ~= nil and initCue or initCue * self:effectiveBgmGain() -- 879
		src.volume = math.max(0.001, initVol) -- 880
		slot.lastAppliedVol = src.volume -- 881
		if self.hostNode ~= nil then -- 882
			src:addTo(self.hostNode) -- 883
		end -- 883
		local ok = safePlayBackground(src) -- 885
		if ok then -- 886
			return true -- 887
		end -- 887
		src:removeFromParent(true) -- 889
		slot.source = nil -- 890
	end -- 890
	local h = safeAudioPlay(slot.path, slot.looping) -- 892
	if h > 0 then -- 893
		slot.handler = h -- 894
		return true -- 895
	end -- 895
	return false -- 897
end -- 856
function AudioDirector.prototype.startBgmLayerSource(self, layer) -- 900
	if layer.path == "" or not Content:exist(layer.path) then -- 901
		return false -- 902
	end -- 902
	local src = safeCreateSource(layer.path, false, self.bgmBus) -- 904
	if src ~= nil then -- 905
		src.looping = true -- 906
		do -- 906
			pcall(function() -- 906
				src:setProtected(true) -- 908
			end) -- 908
		end -- 908
		layer.source = src -- 912
		src.volume = 0.001 -- 913
		layer.lastAppliedVol = 0.001 -- 914
		if self.hostNode ~= nil then -- 915
			src:addTo(self.hostNode) -- 916
		end -- 916
		local ok = safePlayBackground(src) -- 918
		if ok then -- 919
			return true -- 920
		end -- 920
		src:removeFromParent(true) -- 922
		layer.source = nil -- 923
	end -- 923
	return false -- 925
end -- 900
function AudioDirector.prototype.disposeBgmSlot(self, slot, fadeSec) -- 928
	if fadeSec == nil then -- 928
		fadeSec = 0 -- 928
	end -- 928
	if slot == nil then -- 929
		return -- 930
	end -- 930
	if slot.source ~= nil then -- 932
		do -- 932
			pcall(function() -- 932
				slot.source:stop(fadeSec) -- 934
			end) -- 934
		end -- 934
		slot.source:removeFromParent(true) -- 938
		slot.source = nil -- 939
	end -- 939
	if slot.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 941
		Audio:stop(slot.handler) -- 942
		slot.handler = nil -- 943
	end -- 943
end -- 928
function AudioDirector.prototype.disposeBgmLayer(self, layer) -- 947
	if layer == nil then -- 948
		return -- 949
	end -- 949
	if layer.source ~= nil then -- 951
		do -- 951
			pcall(function() -- 951
				layer.source:stop(0) -- 953
			end) -- 953
		end -- 953
		layer.source:removeFromParent(true) -- 957
		layer.source = nil -- 958
	end -- 958
	if layer.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 960
		Audio:stop(layer.handler) -- 961
		layer.handler = nil -- 962
	end -- 962
end -- 947
function AudioDirector.prototype.playBgm(self, id, path, opts) -- 971
	local vol = clamp01(opts and opts.volume or 0.85) -- 972
	local fadeIn = math.max(0, opts and opts.fadeIn or 1.4) -- 973
	local ____temp_6 = opts and opts.looping -- 974
	if ____temp_6 == nil then -- 974
		____temp_6 = true -- 974
	end -- 974
	local looping = ____temp_6 -- 974
	local loopPoint = math.max(0, opts and opts.loopPoint or 0) -- 975
	local restart = (opts and opts.restart) == true -- 976
	if not restart and self.bgmCurrent ~= nil and self.bgmCurrent.id == id and self.bgmCurrent.path == path then -- 978
		if math.abs(self.bgmCurrent.baseVolume - vol) >= VOL_EPS then -- 979
			self.bgmCurrent.baseVolume = vol -- 980
			self:applyBgmSlotGain(self.bgmCurrent) -- 981
		end -- 981
		return false -- 983
	end -- 983
	if self.bgmFading ~= nil then -- 987
		self:disposeBgmSlot(self.bgmFading, 0) -- 988
		self.bgmFading = nil -- 989
	end -- 989
	if self.bgmCurrent ~= nil then -- 991
		if fadeIn > 0.05 then -- 992
			self.bgmFading = self.bgmCurrent -- 993
		else -- 993
			self:disposeBgmSlot(self.bgmCurrent, opts and opts.fadeOut or 0) -- 995
		end -- 995
		self.bgmCurrent = nil -- 997
	end -- 997
	local nextSlot = { -- 1000
		id = id, -- 1001
		path = path, -- 1002
		baseVolume = vol, -- 1003
		currentFade = fadeIn > 0.05 and 0.001 or 1, -- 1004
		lastAppliedVol = -1, -- 1005
		looping = looping, -- 1006
		loopPoint = loopPoint, -- 1007
		source = nil, -- 1008
		handler = nil -- 1009
	} -- 1009
	local playedBackend = self:startBgmSlotSource(nextSlot) -- 1011
	self.bgmCurrent = nextSlot -- 1012
	self.bgmFadeDuration = fadeIn -- 1013
	self.bgmFadeTimer = 0 -- 1014
	local ____self_bgmLog_13 = self.bgmLog -- 1016
	____self_bgmLog_13[#____self_bgmLog_13 + 1] = { -- 1016
		id = id, -- 1016
		path = path, -- 1016
		looping = looping, -- 1016
		loopPoint = loopPoint, -- 1016
		playedBackend = playedBackend -- 1016
	} -- 1016
	if #self.bgmLog > MAX_BGM_LOG then -- 1017
		table.remove(self.bgmLog, 1) -- 1018
	end -- 1018
	return true -- 1020
end -- 971
function AudioDirector.prototype.stopBgm(self, fadeSec) -- 1023
	if fadeSec == nil then -- 1023
		fadeSec = 1 -- 1023
	end -- 1023
	self:stopBgmLayer(fadeSec) -- 1024
	if self.bgmFading ~= nil then -- 1025
		self:disposeBgmSlot(self.bgmFading, 0) -- 1026
		self.bgmFading = nil -- 1027
	end -- 1027
	if self.bgmCurrent == nil then -- 1029
		return -- 1030
	end -- 1030
	if fadeSec > 0.05 then -- 1032
		self.bgmFading = self.bgmCurrent -- 1033
		self.bgmCurrent = nil -- 1034
		self.bgmFadeDuration = fadeSec -- 1035
		self.bgmFadeTimer = 0 -- 1036
	else -- 1036
		self:disposeBgmSlot(self.bgmCurrent, 0) -- 1038
		self.bgmCurrent = nil -- 1039
		self.bgmFadeDuration = 0 -- 1040
		self.bgmFadeTimer = 0 -- 1041
	end -- 1041
end -- 1023
function AudioDirector.prototype.setBgmLayer(self, id, path, targetMix, baseVolume, fadeSpeed) -- 1050
	if baseVolume == nil then -- 1050
		baseVolume = 0.68 -- 1050
	end -- 1050
	if fadeSpeed == nil then -- 1050
		fadeSpeed = 2.6 -- 1050
	end -- 1050
	local clampedMix = clamp01(targetMix) -- 1051
	local clampedBase = clamp01(baseVolume) -- 1052
	if self.bgmLayer ~= nil and self.bgmLayer.id == id and self.bgmLayer.path == path then -- 1053
		self.bgmLayer.targetMix = clampedMix -- 1054
		self.bgmLayer.baseVolume = clampedBase -- 1055
		self.bgmLayer.fadeSpeed = math.max(0.5, fadeSpeed) -- 1056
		if clampedMix > 0.01 and self.bgmLayer.source == nil and self.bgmLayer.handler == nil then -- 1057
			self:startBgmLayerSource(self.bgmLayer) -- 1058
		end -- 1058
		return -- 1060
	end -- 1060
	if clampedMix <= 0.01 then -- 1062
		if self.bgmLayer ~= nil then -- 1063
			self.bgmLayer.targetMix = 0 -- 1064
			self.bgmLayer.fadeSpeed = math.max(1.2, fadeSpeed) -- 1065
		end -- 1065
		return -- 1067
	end -- 1067
	if self.bgmLayer ~= nil then -- 1069
		self:disposeBgmLayer(self.bgmLayer) -- 1070
		self.bgmLayer = nil -- 1071
	end -- 1071
	if path == "" or not Content:exist(path) then -- 1073
		return -- 1074
	end -- 1074
	local layer = { -- 1076
		id = id, -- 1077
		path = path, -- 1078
		baseVolume = clampedBase, -- 1079
		currentMix = 0.001, -- 1080
		targetMix = clampedMix, -- 1081
		fadeSpeed = math.max(0.5, fadeSpeed), -- 1082
		lastAppliedVol = -1, -- 1083
		source = nil, -- 1084
		handler = nil -- 1085
	} -- 1085
	if self:startBgmLayerSource(layer) then -- 1087
		self.bgmLayer = layer -- 1088
	end -- 1088
end -- 1050
function AudioDirector.prototype.stopBgmLayer(self, fadeSec) -- 1092
	if fadeSec == nil then -- 1092
		fadeSec = 0.6 -- 1092
	end -- 1092
	if self.bgmLayer == nil then -- 1093
		return -- 1094
	end -- 1094
	if fadeSec <= 0.05 then -- 1096
		self:disposeBgmLayer(self.bgmLayer) -- 1097
		self.bgmLayer = nil -- 1098
	else -- 1098
		self.bgmLayer.targetMix = 0 -- 1100
		self.bgmLayer.fadeSpeed = math.max(1.2, 2.2 / fadeSec) -- 1101
	end -- 1101
end -- 1092
function AudioDirector.prototype.getActiveBgmLayerId(self) -- 1105
	return self.bgmLayer ~= nil and self.bgmLayer.targetMix > 0.01 and self.bgmLayer.id or "" -- 1106
end -- 1105
function AudioDirector.prototype.setBgmManualDuck(self, gain) -- 1110
	local clamped = clamp01(gain) -- 1111
	if math.abs(self.bgmManualDuck - clamped) < VOL_EPS then -- 1112
		return -- 1113
	end -- 1113
	self.bgmManualDuck = clamped -- 1115
end -- 1110
function AudioDirector.prototype.triggerVoiceDuck(self, holdSec, duckFloor) -- 1119
	if holdSec == nil then -- 1119
		holdSec = 1.6 -- 1119
	end -- 1119
	if duckFloor == nil then -- 1119
		duckFloor = 0.48 -- 1119
	end -- 1119
	local clampedFloor = clamp01(duckFloor) -- 1120
	if self.bgmVoiceDuckHold <= 0 or clampedFloor < self.bgmVoiceDuckFloor then -- 1121
		self.bgmVoiceDuckFloor = clampedFloor -- 1122
	end -- 1122
	if holdSec > self.bgmVoiceDuckHold then -- 1124
		self.bgmVoiceDuckHold = holdSec -- 1125
	end -- 1125
end -- 1119
function AudioDirector.prototype.getCurrentBgmId(self) -- 1129
	return self.bgmCurrent ~= nil and self.bgmCurrent.id or "" -- 1130
end -- 1129
function AudioDirector.prototype.isBgmPlaying(self) -- 1133
	if self.bgmCurrent == nil then -- 1134
		return false -- 1135
	end -- 1135
	return self.bgmCurrent.source ~= nil and self.bgmCurrent.source.playing or self.bgmCurrent.handler ~= nil -- 1137
end -- 1133
function AudioDirector.prototype.getBgmLog(self) -- 1141
	return self.bgmLog -- 1142
end -- 1141
function AudioDirector.prototype.getActiveUiSourceCount(self) -- 1145
	self:pruneStoppedUiSources() -- 1146
	return #self.uiSources + #self.uiHandlers -- 1147
end -- 1145
function AudioDirector.prototype.update(self, dt) -- 1151
	local safeDt = math.min( -- 1152
		0.1, -- 1152
		math.max(0, dt) -- 1152
	) -- 1152
	self.clockSec = self.clockSec + safeDt -- 1153
	if self.appSuspended then -- 1154
		return -- 1155
	end -- 1155
	if self.bgmFadeDuration > 0.01 and (self.bgmCurrent ~= nil or self.bgmFading ~= nil) then -- 1159
		self.bgmFadeTimer = math.min(self.bgmFadeDuration, self.bgmFadeTimer + safeDt) -- 1160
		local u = clamp01(self.bgmFadeTimer / self.bgmFadeDuration) -- 1161
		local inGain = math.max( -- 1162
			0.001, -- 1162
			math.sin(u * math.pi * 0.5) -- 1162
		) -- 1162
		local outGain = math.cos(u * math.pi * 0.5) -- 1163
		if self.bgmCurrent ~= nil then -- 1164
			self.bgmCurrent.currentFade = inGain -- 1165
			self:applyBgmSlotGain(self.bgmCurrent) -- 1166
		end -- 1166
		if self.bgmFading ~= nil then -- 1168
			self.bgmFading.currentFade = outGain -- 1169
			self:applyBgmSlotGain(self.bgmFading) -- 1170
			if u >= 0.999 then -- 1171
				self:disposeBgmSlot(self.bgmFading, 0) -- 1172
				self.bgmFading = nil -- 1173
			end -- 1173
		end -- 1173
		if u >= 0.999 then -- 1176
			self.bgmFadeDuration = 0 -- 1177
		end -- 1177
	end -- 1177
	if self.bgmLayer ~= nil then -- 1182
		local layer = self.bgmLayer -- 1183
		local target = self.paused and 0 or layer.targetMix -- 1184
		if math.abs(target - layer.currentMix) > 0.002 then -- 1185
			local step = math.min(1, safeDt * layer.fadeSpeed) -- 1186
			layer.currentMix = layer.currentMix + (target - layer.currentMix) * step -- 1187
			self:applyBgmLayerGain(layer) -- 1188
		end -- 1188
		if layer.targetMix <= 0.002 and layer.currentMix <= 0.006 then -- 1190
			self:disposeBgmLayer(layer) -- 1191
			self.bgmLayer = nil -- 1192
		end -- 1192
	end -- 1192
	local bgmDirty = false -- 1197
	if not self.paused and self.bgmVoiceDuckHold > 0 then -- 1198
		self.bgmVoiceDuckHold = math.max(0, self.bgmVoiceDuckHold - safeDt) -- 1199
		if self.bgmVoiceDuckHold <= 0 then -- 1200
			self.bgmVoiceDuckFloor = 0.48 -- 1201
		end -- 1201
	end -- 1201
	local voiceDuck = self.bgmVoiceDuckHold > 0 and self.bgmVoiceDuckFloor or 1 -- 1204
	self.bgmTargetDuck = math.min(voiceDuck, self.bgmManualDuck) -- 1205
	if math.abs(self.bgmTargetDuck - self.bgmDuckGain) > 0.002 then -- 1206
		local speed = self.bgmTargetDuck < self.bgmDuckGain and 7.5 or 2.2 -- 1207
		self.bgmDuckGain = self.bgmDuckGain + (self.bgmTargetDuck - self.bgmDuckGain) * math.min(1, safeDt * speed) -- 1208
		bgmDirty = true -- 1209
	end -- 1209
	local wantPauseGain = self.paused and 0.42 or 1 -- 1212
	if math.abs(wantPauseGain - self.bgmPauseGain) > 0.002 then -- 1213
		self.bgmPauseGain = self.bgmPauseGain + (wantPauseGain - self.bgmPauseGain) * math.min(1, safeDt * 7) -- 1214
		bgmDirty = true -- 1215
	end -- 1215
	local wantMenuSubGain = self.menuSubMuffled and 0.8 or 1 -- 1218
	if math.abs(wantMenuSubGain - self.bgmMenuSubGain) > 0.002 then -- 1219
		self.bgmMenuSubGain = self.bgmMenuSubGain + (wantMenuSubGain - self.bgmMenuSubGain) * math.min(1, safeDt * 5) -- 1220
		bgmDirty = true -- 1221
	end -- 1221
	if bgmDirty then -- 1224
		self:syncBgmBusGain() -- 1225
	end -- 1225
end -- 1151
function AudioDirector.prototype.playUi(self, cueId, path, volume, cooldownSec) -- 1234
	if volume == nil then -- 1234
		volume = 0.72 -- 1234
	end -- 1234
	if cooldownSec == nil then -- 1234
		cooldownSec = 0.045 -- 1234
	end -- 1234
	if self.appSuspended then -- 1235
		return false -- 1236
	end -- 1236
	local prevAt = self.uiCooldowns[cueId] or -99 -- 1238
	if self.clockSec - prevAt < cooldownSec then -- 1239
		return false -- 1240
	end -- 1240
	self.uiCooldowns[cueId] = self.clockSec -- 1242
	return self:playUiFireAndForget(path, volume) -- 1243
end -- 1234
function AudioDirector.prototype.playUiFireAndForget(self, path, volume) -- 1246
	if path == "" or not Content:exist(path) then -- 1247
		return false -- 1248
	end -- 1248
	self:pruneStoppedUiSources() -- 1250
	while #self.uiSources >= 8 do -- 1252
		local oldest = table.remove(self.uiSources, 1) -- 1253
		if oldest ~= nil then -- 1254
			if oldest.playing then -- 1255
				oldest:stop(0.02) -- 1256
			end -- 1256
			oldest:removeFromParent(true) -- 1258
		end -- 1258
	end -- 1258
	local cueVol = clamp01(volume) -- 1261
	local bus = self.uiBus or self.buses.sfx -- 1262
	local src = safeCreateSource(path, false, bus) -- 1263
	if src ~= nil then -- 1264
		src.volume = bus ~= nil and cueVol or cueVol * self:effectiveUiGain() -- 1265
		src.looping = false -- 1266
		do -- 1266
			pcall(function() -- 1266
				src:setProtected(true) -- 1268
			end) -- 1268
		end -- 1268
		if self.hostNode ~= nil then -- 1272
			src:addTo(self.hostNode) -- 1273
		end -- 1273
		if src:play() then -- 1275
			local ____self_uiSources_14 = self.uiSources -- 1276
			____self_uiSources_14[#____self_uiSources_14 + 1] = src -- 1276
			return true -- 1277
		end -- 1277
		src:removeFromParent(true) -- 1279
		return false -- 1280
	end -- 1280
	local h = safeAudioPlay(path, false) -- 1282
	if h > 0 then -- 1283
		local ____self_uiHandlers_15 = self.uiHandlers -- 1284
		____self_uiHandlers_15[#____self_uiHandlers_15 + 1] = h -- 1284
		return true -- 1285
	end -- 1285
	return false -- 1287
end -- 1246
function AudioDirector.prototype.playFoley(self, cueId, path, volume, pan, cooldownMs) -- 1293
	if volume == nil then -- 1296
		volume = 0.65 -- 1296
	end -- 1296
	if pan == nil then -- 1297
		pan = 0 -- 1297
	end -- 1297
	if cooldownMs == nil then -- 1298
		cooldownMs = 60 -- 1298
	end -- 1298
	if self.paused or self.appSuspended then -- 1300
		return false -- 1301
	end -- 1301
	local prevAt = self.foleyCooldowns[cueId] or -99 -- 1303
	if (self.clockSec - prevAt) * 1000 < cooldownMs then -- 1304
		return false -- 1305
	end -- 1305
	self.foleyCooldowns[cueId] = self.clockSec -- 1307
	self.jitterSeq = (self.jitterSeq + 1) % 7 -- 1308
	local jitter = 0.94 + self.jitterSeq * 0.02 -- 1309
	return self:playFireAndForget( -- 1310
		"sfx", -- 1310
		path, -- 1310
		clamp01(volume * jitter), -- 1310
		pan, -- 1310
		false -- 1310
	) -- 1310
end -- 1293
function AudioDirector.prototype.playNpcCue(self, cueId, path, volume, pan, cooldownMs, track) -- 1314
	if volume == nil then -- 1317
		volume = 0.68 -- 1317
	end -- 1317
	if pan == nil then -- 1318
		pan = 0 -- 1318
	end -- 1318
	if cooldownMs == nil then -- 1319
		cooldownMs = 180 -- 1319
	end -- 1319
	if track == nil then -- 1320
		track = "sfx" -- 1320
	end -- 1320
	if self.paused or self.appSuspended then -- 1322
		return false -- 1323
	end -- 1323
	local prevAt = self.foleyCooldowns[cueId] or -99 -- 1325
	if (self.clockSec - prevAt) * 1000 < cooldownMs then -- 1326
		return false -- 1327
	end -- 1327
	self.foleyCooldowns[cueId] = self.clockSec -- 1329
	self.jitterSeq = (self.jitterSeq + 1) % 7 -- 1330
	local jitter = 0.93 + self.jitterSeq * 0.022 -- 1331
	if track == "voice" then -- 1332
		self:triggerVoiceDuck(0.65, 0.78) -- 1333
	end -- 1333
	return self:playFireAndForget( -- 1335
		track, -- 1335
		path, -- 1335
		clamp01(volume * jitter), -- 1335
		pan, -- 1335
		track == "voice" -- 1335
	) -- 1335
end -- 1314
function AudioDirector.prototype.playDiscoveryCue(self, discoveryId, path, volume, pan) -- 1339
	if volume == nil then -- 1339
		volume = 0.84 -- 1339
	end -- 1339
	if pan == nil then -- 1339
		pan = 0 -- 1339
	end -- 1339
	if self.paused or self.appSuspended then -- 1340
		return false -- 1341
	end -- 1341
	local key = "disc:" .. discoveryId -- 1343
	local prevAt = self.foleyCooldowns[key] or -99 -- 1344
	if self.clockSec - prevAt < 0.8 then -- 1345
		return false -- 1346
	end -- 1346
	self.foleyCooldowns[key] = self.clockSec -- 1348
	self:triggerVoiceDuck(1.4, 0.74) -- 1349
	return self:playFireAndForget( -- 1350
		"sfx", -- 1350
		path, -- 1350
		volume, -- 1350
		pan, -- 1350
		true -- 1350
	) -- 1350
end -- 1339
function AudioDirector.prototype.playDialogueCue(self, speaker, worldX, urgent) -- 1358
	if urgent == nil then -- 1358
		urgent = false -- 1358
	end -- 1358
	if self.paused or self.appSuspended then -- 1359
		return false -- 1360
	end -- 1360
	local spKey = speaker ~= "" and speaker or "narrator" -- 1362
	local cueKey = "dlg:" .. spKey -- 1363
	local prevAt = self.foleyCooldowns[cueKey] or -99 -- 1364
	if (self.clockSec - prevAt) * 1000 < 140 then -- 1365
		return false -- 1366
	end -- 1366
	self.foleyCooldowns[cueKey] = self.clockSec -- 1368
	local poolName = spKey -- 1370
	if spKey == "xiaoman" and urgent then -- 1371
		poolName = "xiaoman_urgent" -- 1372
	end -- 1372
	local pool = SPEAKER_VOICE_CUES[poolName] or SPEAKER_VOICE_CUES.narrator -- 1374
	local picked = self:pickVariant("vc:" .. poolName, pool) -- 1375
	local path = resolveExisting(picked, "assets/audio/ui/menu_hover.ogg") -- 1377
	local vol = 0.62 -- 1379
	if spKey == "zhoushu" then -- 1380
		vol = urgent and 0.7 or 0.58 -- 1381
	elseif spKey == "xiaoman" then -- 1382
		vol = urgent and 0.74 or 0.64 -- 1383
	elseif spKey == "raider" then -- 1384
		vol = 0.72 -- 1385
	elseif spKey == "scavenger" then -- 1386
		vol = 0.68 -- 1387
	elseif spKey == "guard" or spKey == "father" then -- 1388
		vol = 0.64 -- 1389
	elseif spKey == "mother" then -- 1390
		vol = urgent and 0.72 or 0.62 -- 1391
	else -- 1391
		vol = 0.48 -- 1393
	end -- 1393
	local pan = worldX ~= nil and worldX >= 0 and self:panForWorldX(worldX) * 0.65 or 0 -- 1396
	self:triggerVoiceDuck(0.55, 0.82) -- 1397
	self.dialogueCueCount = self.dialogueCueCount + 1 -- 1398
	self.lastDialogueCueSpeaker = speaker -- 1399
	return self:playFireAndForget( -- 1400
		"voice", -- 1400
		path, -- 1400
		vol, -- 1400
		pan, -- 1400
		true -- 1400
	) -- 1400
end -- 1358
function AudioDirector.prototype.getDialogueCueStats(self) -- 1403
	return {count = self.dialogueCueCount, lastSpeaker = self.lastDialogueCueSpeaker} -- 1404
end -- 1403
function AudioDirector.prototype.playFireAndForget(self, track, path, volume, pan, isProtected) -- 1407
	if path == "" or not Content:exist(path) then -- 1414
		return false -- 1415
	end -- 1415
	self:pruneStoppedSources(11) -- 1418
	local cueVol = clamp01(volume) -- 1419
	local bus = self.buses[track] -- 1420
	local src = safeCreateSource(path, false, bus) -- 1421
	if src ~= nil then -- 1422
		src.volume = bus ~= nil and cueVol or cueVol * self:effectiveTrackGain(track) -- 1423
		src.looping = false -- 1424
		if math.abs(pan) > 0.01 then -- 1425
			src.pan = clampPan(pan) -- 1426
		end -- 1426
		if isProtected then -- 1428
			do -- 1428
				pcall(function() -- 1428
					src:setProtected(true) -- 1430
				end) -- 1430
			end -- 1430
		end -- 1430
		if self.hostNode ~= nil then -- 1435
			src:addTo(self.hostNode) -- 1436
		end -- 1436
		if src:play() then -- 1438
			local ____self_activeSources_16 = self.activeSources -- 1439
			____self_activeSources_16[#____self_activeSources_16 + 1] = src -- 1439
			return true -- 1440
		end -- 1440
		src:removeFromParent(true) -- 1442
		return false -- 1443
	end -- 1443
	local h = safeAudioPlay(path, false) -- 1445
	if h > 0 then -- 1446
		local ____self_activeHandlers_17 = self.activeHandlers -- 1447
		____self_activeHandlers_17[#____self_activeHandlers_17 + 1] = h -- 1447
		return true -- 1448
	end -- 1448
	return false -- 1450
end -- 1407
function AudioDirector.prototype.setSceneAmbience(self, slotId, track, path, volume) -- 1456
	local prev = self.sceneAmbSlots[slotId] -- 1457
	local clampedVol = clamp01(volume) -- 1458
	local bus = self.buses[track] -- 1459
	local trackGain = self:effectiveTrackGain(track) -- 1460
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 1461
	if prev ~= nil and prev.path == path and prev.track == track then -- 1462
		prev.volume = clampedVol -- 1463
		if prev.source ~= nil and math.abs(prev.lastAppliedVol - targetVol) >= VOL_EPS then -- 1464
			prev.source.volume = targetVol -- 1465
			prev.lastAppliedVol = targetVol -- 1466
		end -- 1466
		return -- 1468
	end -- 1468
	if prev ~= nil then -- 1470
		self:stopSceneAmbience(slotId, 0.25) -- 1471
	end -- 1471
	local source -- 1473
	local handler -- 1474
	local lastAppliedVol = -1 -- 1475
	if path ~= "" and Content:exist(path) then -- 1476
		local created = safeCreateSource(path, false, bus) -- 1477
		if created ~= nil then -- 1478
			created.looping = true -- 1479
			created.volume = targetVol -- 1480
			if self.hostNode ~= nil then -- 1481
				created:addTo(self.hostNode) -- 1482
			end -- 1482
			if created:play() then -- 1484
				source = created -- 1485
				lastAppliedVol = targetVol -- 1486
			else -- 1486
				created:removeFromParent(true) -- 1488
			end -- 1488
		else -- 1488
			local h = safeAudioPlay(path, true) -- 1491
			if h > 0 then -- 1492
				handler = h -- 1493
			end -- 1493
		end -- 1493
	end -- 1493
	self.sceneAmbSlots[slotId] = { -- 1497
		track = track, -- 1497
		path = path, -- 1497
		volume = clampedVol, -- 1497
		lastAppliedVol = lastAppliedVol, -- 1497
		source = source, -- 1497
		handler = handler -- 1497
	} -- 1497
end -- 1456
function AudioDirector.prototype.stopSceneAmbience(self, slotId, fadeTime) -- 1500
	if fadeTime == nil then -- 1500
		fadeTime = 0.2 -- 1500
	end -- 1500
	local entry = self.sceneAmbSlots[slotId] -- 1501
	if entry == nil then -- 1502
		return -- 1503
	end -- 1503
	if entry.source ~= nil then -- 1505
		entry.source:stop(fadeTime) -- 1506
		entry.source:removeFromParent(true) -- 1507
	end -- 1507
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1509
		Audio:stop(entry.handler) -- 1510
	end -- 1510
	__TS__Delete(self.sceneAmbSlots, slotId) -- 1512
end -- 1500
function AudioDirector.prototype.setMenuAmbience(self, path, volume) -- 1516
	local clampedVol = clamp01(volume) -- 1517
	local bus = self.buses.ambience -- 1518
	local trackGain = self:effectiveTrackGain("ambience") -- 1519
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 1520
	if self.menuAmbSlot ~= nil and self.menuAmbSlot.path == path then -- 1521
		self.menuAmbSlot.volume = clampedVol -- 1522
		if self.menuAmbSlot.source ~= nil and math.abs(self.menuAmbSlot.lastAppliedVol - targetVol) >= VOL_EPS then -- 1523
			self.menuAmbSlot.source.volume = targetVol -- 1524
			self.menuAmbSlot.lastAppliedVol = targetVol -- 1525
		end -- 1525
		return -- 1527
	end -- 1527
	self:stopMenuAmbience(0.2) -- 1529
	local source -- 1530
	local handler -- 1531
	local lastAppliedVol = -1 -- 1532
	if path ~= "" and Content:exist(path) then -- 1533
		local created = safeCreateSource(path, false, bus) -- 1534
		if created ~= nil then -- 1535
			created.looping = true -- 1536
			created.volume = targetVol -- 1537
			if self.hostNode ~= nil then -- 1538
				created:addTo(self.hostNode) -- 1539
			end -- 1539
			if created:play() then -- 1541
				source = created -- 1542
				lastAppliedVol = targetVol -- 1543
			else -- 1543
				created:removeFromParent(true) -- 1545
			end -- 1545
		else -- 1545
			local h = safeAudioPlay(path, true) -- 1548
			if h > 0 then -- 1549
				handler = h -- 1550
			end -- 1550
		end -- 1550
	end -- 1550
	self.menuAmbSlot = { -- 1554
		track = "ambience", -- 1554
		path = path, -- 1554
		volume = clampedVol, -- 1554
		lastAppliedVol = lastAppliedVol, -- 1554
		source = source, -- 1554
		handler = handler -- 1554
	} -- 1554
end -- 1516
function AudioDirector.prototype.stopMenuAmbience(self, fadeTime) -- 1557
	if fadeTime == nil then -- 1557
		fadeTime = 0.25 -- 1557
	end -- 1557
	local entry = self.menuAmbSlot -- 1558
	if entry == nil then -- 1559
		return -- 1560
	end -- 1560
	if entry.source ~= nil then -- 1562
		entry.source:stop(fadeTime) -- 1563
		entry.source:removeFromParent(true) -- 1564
	end -- 1564
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1566
		Audio:stop(entry.handler) -- 1567
	end -- 1567
	self.menuAmbSlot = nil -- 1569
end -- 1557
function AudioDirector.prototype.playOnce(self, dedupeKey, track, path, volume, cueId, tick, seq, opts) -- 1578
	if volume == nil then -- 1582
		volume = 1 -- 1582
	end -- 1582
	if cueId == nil then -- 1583
		cueId = "" -- 1583
	end -- 1583
	if tick == nil then -- 1584
		tick = 0 -- 1584
	end -- 1584
	if seq == nil then -- 1585
		seq = -1 -- 1585
	end -- 1585
	if dedupeKey ~= "" and self.dedupeSet[dedupeKey] == true then -- 1588
		return false -- 1589
	end -- 1589
	if dedupeKey ~= "" then -- 1591
		self.dedupeSet[dedupeKey] = true -- 1592
	end -- 1592
	local cueVol = clamp01(volume) -- 1595
	local trackGain = self:effectiveTrackGain(track) -- 1596
	local effectiveVol = cueVol * trackGain -- 1597
	local playedBackend = false -- 1598
	if track == "voice" then -- 1600
		self:triggerVoiceDuck(1.8, 0.46) -- 1601
	end -- 1601
	if path ~= "" and Content:exist(path) then -- 1604
		self:pruneStoppedSources(11) -- 1605
		local bus = self.buses[track] -- 1606
		local src = safeCreateSource(path, false, bus) -- 1607
		if src ~= nil then -- 1608
			src.volume = bus ~= nil and cueVol or effectiveVol -- 1609
			src.looping = false -- 1610
			if (opts and opts.pan) ~= nil and math.abs(opts.pan) > 0.01 then -- 1611
				src.pan = clampPan(opts.pan) -- 1612
			end -- 1612
			if track == "voice" or (opts and opts.protected) == true then -- 1614
				do -- 1614
					pcall(function() -- 1614
						src:setProtected(true) -- 1616
					end) -- 1616
				end -- 1616
			end -- 1616
			if self.hostNode ~= nil then -- 1621
				src:addTo(self.hostNode) -- 1622
			end -- 1622
			playedBackend = src:play() -- 1624
			if playedBackend then -- 1625
				local ____self_activeSources_22 = self.activeSources -- 1626
				____self_activeSources_22[#____self_activeSources_22 + 1] = src -- 1626
			else -- 1626
				src:removeFromParent(true) -- 1628
			end -- 1628
		else -- 1628
			local handler = safeAudioPlay(path, false) -- 1631
			if handler > 0 then -- 1632
				local ____self_activeHandlers_23 = self.activeHandlers -- 1633
				____self_activeHandlers_23[#____self_activeHandlers_23 + 1] = handler -- 1633
				playedBackend = true -- 1634
			end -- 1634
		end -- 1634
	end -- 1634
	self:recordLog({ -- 1639
		tick = tick, -- 1640
		seq = seq, -- 1641
		track = track, -- 1642
		cueId = cueId ~= "" and cueId or (dedupeKey ~= "" and dedupeKey or path), -- 1643
		dedupeKey = dedupeKey, -- 1644
		path = path, -- 1645
		volume = clamp01(volume), -- 1646
		looped = false, -- 1647
		playedBackend = playedBackend -- 1648
	}) -- 1648
	return true -- 1650
end -- 1578
function AudioDirector.prototype.playLoop(self, loopId, track, path, volume, tick) -- 1654
	if volume == nil then -- 1658
		volume = 1 -- 1658
	end -- 1658
	if tick == nil then -- 1659
		tick = 0 -- 1659
	end -- 1659
	local prev = self.activeLoops[loopId] -- 1661
	local clampedVol = clamp01(volume) -- 1662
	local bus = self.buses[track] -- 1663
	local trackGain = self:effectiveTrackGain(track) -- 1664
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 1665
	if prev ~= nil and prev.path == path and prev.track == track then -- 1666
		prev.volume = clampedVol -- 1667
		if prev.source ~= nil and math.abs(prev.lastAppliedVol - targetVol) >= VOL_EPS then -- 1668
			prev.source.volume = targetVol -- 1669
			prev.lastAppliedVol = targetVol -- 1670
		end -- 1670
		return false -- 1672
	end -- 1672
	if prev ~= nil then -- 1674
		self:stopLoop(loopId, 0) -- 1675
	end -- 1675
	local source -- 1678
	local handler -- 1679
	local playedBackend = false -- 1680
	local lastAppliedVol = -1 -- 1681
	if path ~= "" and Content:exist(path) then -- 1682
		local created = safeCreateSource(path, false, bus) -- 1683
		if created ~= nil then -- 1684
			created.looping = true -- 1685
			created.volume = targetVol -- 1686
			if self.hostNode ~= nil then -- 1687
				created:addTo(self.hostNode) -- 1688
			end -- 1688
			playedBackend = created:play() -- 1690
			if playedBackend then -- 1691
				source = created -- 1692
				lastAppliedVol = targetVol -- 1693
			else -- 1693
				created:removeFromParent(true) -- 1695
			end -- 1695
		end -- 1695
		if not playedBackend then -- 1698
			local h = safeAudioPlay(path, true) -- 1699
			if h > 0 then -- 1700
				handler = h -- 1701
				playedBackend = true -- 1702
			end -- 1702
		end -- 1702
	end -- 1702
	self.activeLoops[loopId] = { -- 1707
		track = track, -- 1708
		path = path, -- 1709
		volume = clampedVol, -- 1710
		lastAppliedVol = lastAppliedVol, -- 1711
		source = source, -- 1712
		handler = handler -- 1713
	} -- 1713
	self:recordLog({ -- 1715
		tick = tick, -- 1716
		seq = -1, -- 1717
		track = track, -- 1718
		cueId = "loop:" .. loopId, -- 1719
		dedupeKey = "loop:" .. loopId, -- 1720
		path = path, -- 1721
		volume = clampedVol, -- 1722
		looped = true, -- 1723
		playedBackend = playedBackend -- 1724
	}) -- 1724
	return true -- 1726
end -- 1654
function AudioDirector.prototype.stopLoop(self, loopId, fadeTime) -- 1729
	if fadeTime == nil then -- 1729
		fadeTime = 0 -- 1729
	end -- 1729
	local entry = self.activeLoops[loopId] -- 1730
	if entry == nil then -- 1731
		return -- 1732
	end -- 1732
	if entry.source ~= nil then -- 1734
		entry.source:stop(fadeTime) -- 1735
		entry.source:removeFromParent(true) -- 1736
	end -- 1736
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1738
		Audio:stop(entry.handler) -- 1739
	end -- 1739
	__TS__Delete(self.activeLoops, loopId) -- 1741
end -- 1729
function AudioDirector.prototype.setPaused(self, paused) -- 1750
	if self.paused == paused then -- 1751
		return -- 1752
	end -- 1752
	self.paused = paused -- 1754
	self:refreshBgmFilter() -- 1755
	self:refreshEnvFilter() -- 1756
	self:syncAllBusGains() -- 1757
end -- 1750
function AudioDirector.prototype.setAppSuspended(self, suspended) -- 1764
	if self.appSuspended == suspended then -- 1765
		return -- 1766
	end -- 1766
	self.appSuspended = suspended -- 1768
	if type(Audio) ~= "nil" and type(Audio.setPauseAllCurrent) == "function" then -- 1769
		do -- 1769
			pcall(function() -- 1769
				Audio:setPauseAllCurrent(suspended) -- 1771
			end) -- 1771
		end -- 1771
	end -- 1771
end -- 1764
function AudioDirector.prototype.stopRoomTransient(self) -- 1783
	local i = 0 -- 1784
	do -- 1784
		i = 0 -- 1785
		while i < #self.activeSources do -- 1785
			local src = self.activeSources[i + 1] -- 1786
			if src.playing then -- 1787
				src:stop(0) -- 1788
			end -- 1788
			src:removeFromParent(true) -- 1790
			i = i + 1 -- 1785
		end -- 1785
	end -- 1785
	self.activeSources = {} -- 1792
	if type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1794
		do -- 1794
			i = 0 -- 1795
			while i < #self.activeHandlers do -- 1795
				Audio:stop(self.activeHandlers[i + 1]) -- 1796
				i = i + 1 -- 1795
			end -- 1795
		end -- 1795
	end -- 1795
	self.activeHandlers = {} -- 1799
	local loopIds = {} -- 1801
	for id in pairs(self.activeLoops) do -- 1802
		loopIds[#loopIds + 1] = id -- 1803
	end -- 1803
	do -- 1803
		i = 0 -- 1805
		while i < #loopIds do -- 1805
			self:stopLoop(loopIds[i + 1], 0) -- 1806
			i = i + 1 -- 1805
		end -- 1805
	end -- 1805
	local ambIds = {} -- 1809
	for id in pairs(self.sceneAmbSlots) do -- 1810
		ambIds[#ambIds + 1] = id -- 1811
	end -- 1811
	do -- 1811
		i = 0 -- 1813
		while i < #ambIds do -- 1813
			self:stopSceneAmbience(ambIds[i + 1], 0) -- 1814
			i = i + 1 -- 1813
		end -- 1813
	end -- 1813
	self.dedupeSet = {} -- 1817
	if self.paused then -- 1818
		self:setPaused(false) -- 1819
	end -- 1819
	self:setWorldPlaySpeed(1) -- 1821
	self:setSpaceMuffled(false) -- 1822
	self.bgmManualDuck = 1 -- 1823
	self.bgmVoiceDuckHold = 0 -- 1824
	self.bgmVoiceDuckFloor = 0.48 -- 1825
end -- 1783
function AudioDirector.prototype.ingestEvents(self, ev, p) -- 1833
	if self.paused or self.appSuspended or #ev.rawEvents == 0 then -- 1834
		return -- 1835
	end -- 1835
	local i = 0 -- 1837
	do -- 1837
		i = 0 -- 1838
		while i < #ev.rawEvents do -- 1838
			self:dispatchSingleEvent(ev.rawEvents[i + 1], ev.roomSessionId, ev.checkpoint, p) -- 1839
			i = i + 1 -- 1838
		end -- 1838
	end -- 1838
end -- 1833
function AudioDirector.prototype.panFromData(self, e, fallbackX) -- 1843
	local x = type(e.data.x) == "number" and e.data.x or (type(e.data.enemyX) == "number" and e.data.enemyX or (type(e.data.impactX) == "number" and e.data.impactX or fallbackX)) -- 1844
	return x ~= nil and x >= 0 and self:panForWorldX(x) or 0 -- 1849
end -- 1843
function AudioDirector.prototype.dispatchSingleEvent(self, e, roomSessionId, checkpoint, p) -- 1852
	local key = (((((((("r" .. tostring(roomSessionId)) .. ":cp") .. tostring(checkpoint)) .. ":t") .. tostring(e.tick)) .. ":s") .. tostring(e.seq)) .. ":") .. e.name -- 1858
	local name = e.name -- 1859
	if name == "knock" then -- 1861
		local roomTag = type(e.data.room) == "string" and e.data.room or p.room.key -- 1862
		local countNum = type(e.data.count) == "number" and e.data.count or 1 -- 1863
		local vol = countNum >= 2 and 0.94 or 0.86 -- 1864
		self:playOnce( -- 1865
			key, -- 1866
			"sfx", -- 1867
			"assets/audio/sfx/knock.ogg", -- 1868
			vol, -- 1869
			(("knock:" .. roomTag) .. ":") .. tostring(countNum), -- 1870
			e.tick, -- 1871
			e.seq, -- 1872
			{pan = self:panFromData(e, p.player.x)} -- 1873
		) -- 1873
		return -- 1875
	end -- 1875
	if name == "shotResolved" then -- 1877
		local hit = e.data.hit == true -- 1878
		local weapon = p.equippedWeapon -- 1879
		local shotPath = "assets/audio/combat/shot.ogg" -- 1880
		if weapon == "guide_lantern_gun" then -- 1881
			shotPath = resolveExisting("assets/audio/combat/shot_lantern_gun.ogg", shotPath) -- 1882
		elseif weapon == "echo_gun" then -- 1883
			shotPath = resolveExisting("assets/audio/combat/shot_echo_gun.ogg", shotPath) -- 1884
		elseif isArtifactWeaponId(weapon) then -- 1885
			shotPath = resolveExisting("assets/audio/combat/shot_time_shuttler.ogg", shotPath) -- 1886
		end -- 1886
		self:playOnce( -- 1888
			key, -- 1889
			"sfx", -- 1890
			shotPath, -- 1891
			0.86, -- 1892
			hit and "shot:hit" or "shot:fire", -- 1893
			e.tick, -- 1894
			e.seq, -- 1895
			{pan = self:panForWorldX(p.player.x) * 0.4} -- 1896
		) -- 1896
		if hit then -- 1898
			local enemyPan = self:panFromData(e) -- 1899
			if e.data.shield == true then -- 1900
				local shieldPath = resolveExisting("assets/audio/combat/cover_block_shield.ogg", "assets/audio/combat/cover_block.ogg") -- 1901
				self:playOnce( -- 1902
					key .. ":shield", -- 1902
					"sfx", -- 1902
					shieldPath, -- 1902
					0.84, -- 1902
					"cover:shield", -- 1902
					e.tick, -- 1902
					e.seq, -- 1902
					{pan = enemyPan} -- 1902
				) -- 1902
			else -- 1902
				local downPath = "assets/audio/combat/enemy_down.ogg" -- 1904
				if Content:exist(downPath) then -- 1905
					self:playOnce( -- 1906
						key .. ":down", -- 1906
						"sfx", -- 1906
						downPath, -- 1906
						0.78, -- 1906
						"combat:enemy_down", -- 1906
						e.tick, -- 1906
						e.seq, -- 1906
						{pan = enemyPan} -- 1906
					) -- 1906
				end -- 1906
				local downVocal = self:pickVariant("npc:raider_down", {"assets/audio/npc/raider_down_1.ogg", "assets/audio/npc/raider_down_2.ogg"}) -- 1909
				if Content:exist(downVocal) then -- 1913
					self:playNpcCue( -- 1914
						"npc:raider_down", -- 1914
						downVocal, -- 1914
						0.62, -- 1914
						enemyPan, -- 1914
						120, -- 1914
						"sfx" -- 1914
					) -- 1914
				end -- 1914
			end -- 1914
		end -- 1914
		return -- 1918
	end -- 1918
	if name == "trialShot" then -- 1920
		self:playOnce( -- 1921
			key, -- 1921
			"sfx", -- 1921
			"assets/audio/combat/shot.ogg", -- 1921
			0.85, -- 1921
			"trial:shot", -- 1921
			e.tick, -- 1921
			e.seq -- 1921
		) -- 1921
		return -- 1922
	end -- 1922
	if name == "coverBlocked" then -- 1924
		local ent = type(e.data.entity) == "string" and e.data.entity or "" -- 1925
		local blockPath = "assets/audio/combat/cover_block.ogg" -- 1926
		if (string.find(ent, "盾", nil, true) or 0) - 1 >= 0 then -- 1927
			blockPath = resolveExisting("assets/audio/combat/cover_block_shield.ogg", blockPath) -- 1928
		elseif (string.find(ent, "木", nil, true) or 0) - 1 >= 0 or (string.find(ent, "柜", nil, true) or 0) - 1 >= 0 or (string.find(ent, "帘", nil, true) or 0) - 1 >= 0 or (string.find(ent, "板", nil, true) or 0) - 1 >= 0 then -- 1929
			blockPath = resolveExisting("assets/audio/combat/cover_block_wood.ogg", blockPath) -- 1930
		elseif ent ~= "" then -- 1931
			blockPath = resolveExisting("assets/audio/combat/cover_block_stone.ogg", blockPath) -- 1932
		end -- 1932
		local pan = self:panFromData(e) -- 1934
		self:playOnce( -- 1935
			key, -- 1935
			"sfx", -- 1935
			blockPath, -- 1935
			0.85, -- 1935
			"cover:blocked", -- 1935
			e.tick, -- 1935
			e.seq, -- 1935
			{pan = pan} -- 1935
		) -- 1935
		if type(e.data.enemyX) == "number" and Content:exist("assets/audio/combat/shot_enemy.ogg") then -- 1936
			self:playOnce( -- 1937
				key .. ":eshot", -- 1937
				"sfx", -- 1937
				"assets/audio/combat/shot_enemy.ogg", -- 1937
				0.56, -- 1937
				"combat:shot_enemy", -- 1937
				e.tick, -- 1937
				e.seq, -- 1937
				{pan = pan} -- 1937
			) -- 1937
			local whiz = self:pickVariant("combat:whiz", {"assets/audio/combat/bullet_whiz_1.ogg", "assets/audio/combat/bullet_whiz_2.ogg"}) -- 1939
			if Content:exist(whiz) then -- 1943
				self:playFoley( -- 1944
					"combat:whiz", -- 1944
					whiz, -- 1944
					0.44, -- 1944
					pan * 0.5, -- 1944
					160 -- 1944
				) -- 1944
			end -- 1944
		end -- 1944
		return -- 1947
	end -- 1947
	if name == "actorHit" then -- 1949
		local pan = self:panFromData(e) -- 1950
		self:playOnce( -- 1951
			key, -- 1951
			"sfx", -- 1951
			"assets/audio/combat/actor_hit.ogg", -- 1951
			0.9, -- 1951
			"actor:hit", -- 1951
			e.tick, -- 1951
			e.seq, -- 1951
			{pan = pan * 0.4} -- 1951
		) -- 1951
		if type(e.data.enemyX) == "number" and Content:exist("assets/audio/combat/shot_enemy.ogg") then -- 1952
			self:playOnce( -- 1953
				key .. ":eshot", -- 1953
				"sfx", -- 1953
				"assets/audio/combat/shot_enemy.ogg", -- 1953
				0.62, -- 1953
				"combat:shot_enemy", -- 1953
				e.tick, -- 1953
				e.seq, -- 1953
				{pan = pan} -- 1953
			) -- 1953
		end -- 1953
		if not p.childMode and Content:exist("assets/audio/npc/zhoushu_hurt.ogg") then -- 1955
			self:playNpcCue( -- 1956
				"npc:zhoushu_hurt", -- 1956
				"assets/audio/npc/zhoushu_hurt.ogg", -- 1956
				0.66, -- 1956
				0, -- 1956
				220, -- 1956
				"voice" -- 1956
			) -- 1956
		end -- 1956
		return -- 1958
	end -- 1958
	if name == "gateFailed" then -- 1960
		if Content:exist("assets/audio/combat/campaign_failed.ogg") then -- 1961
			self:playOnce( -- 1962
				key .. ":fail", -- 1962
				"sfx", -- 1962
				"assets/audio/combat/campaign_failed.ogg", -- 1962
				0.86, -- 1962
				"combat:gate_failed", -- 1962
				e.tick, -- 1962
				e.seq -- 1962
			) -- 1962
		end -- 1962
		return -- 1964
	end -- 1964
	if name == "campaignFailed" then -- 1966
		self:playOnce( -- 1967
			key, -- 1967
			"sfx", -- 1967
			resolveExisting("assets/audio/combat/campaign_failed.ogg", "assets/audio/combat/actor_hit.ogg"), -- 1967
			0.88, -- 1967
			"combat:campaign_failed", -- 1967
			e.tick, -- 1967
			e.seq -- 1967
		) -- 1967
		return -- 1968
	end -- 1968
	if name == "gateRestart" then -- 1970
		self:playOnce( -- 1971
			key, -- 1971
			"sfx", -- 1971
			"assets/audio/combat/gate_winch_start.ogg", -- 1971
			0.82, -- 1971
			"gate:winch_restart", -- 1971
			e.tick, -- 1971
			e.seq -- 1971
		) -- 1971
		return -- 1972
	end -- 1972
	if name == "bottleThrown" then -- 1974
		self:playOnce( -- 1975
			key, -- 1975
			"sfx", -- 1975
			"assets/audio/foley/bottle_throw.ogg", -- 1975
			0.78, -- 1975
			"bottle:thrown", -- 1975
			e.tick, -- 1975
			e.seq, -- 1975
			{pan = self:panForWorldX(p.player.x)} -- 1975
		) -- 1975
		return -- 1976
	end -- 1976
	if name == "bottleLanded" then -- 1978
		local surface = "brick" -- 1979
		local landX = type(e.data.x) == "number" and e.data.x or p.bottleLandX -- 1980
		if type(e.data.surface) == "string" then -- 1981
			surface = e.data.surface -- 1982
		elseif p.room.key == "village" then -- 1983
			if math.abs(landX - (p.ox + VILLAGE_BASIN_OFFSET_X)) <= VILLAGE_BASIN_HIT_RADIUS then -- 1984
				surface = "iron" -- 1985
			elseif p.room.softX ~= nil and math.abs(landX - p.room.softX) <= VILLAGE_SOFT_HIT_RADIUS then -- 1986
				surface = "soft" -- 1987
			end -- 1987
		end -- 1987
		local path = surface == "iron" and "assets/audio/child/bottle_iron.ogg" or (surface == "soft" and "assets/audio/child/bottle_soft.ogg" or "assets/audio/child/bottle_brick.ogg") -- 1990
		self:playOnce( -- 1993
			key, -- 1993
			"sfx", -- 1993
			path, -- 1993
			0.9, -- 1993
			"bottle:" .. surface, -- 1993
			e.tick, -- 1993
			e.seq, -- 1993
			{pan = self:panForWorldX(landX)} -- 1993
		) -- 1993
		return -- 1994
	end -- 1994
	if name == "cartDocked" then -- 1996
		self:playOnce( -- 1997
			key, -- 1997
			"sfx", -- 1997
			"assets/audio/child/cart_dock.ogg", -- 1997
			0.88, -- 1997
			"cart:docked", -- 1997
			e.tick, -- 1997
			e.seq, -- 1997
			{pan = self:panFromData(e, p.cartAxle)} -- 1997
		) -- 1997
		return -- 1998
	end -- 1998
	if name == "fearChanged" then -- 2000
		local fear = type(e.data.fear) == "number" and e.data.fear or 0 -- 2001
		if fear >= 3 then -- 2002
			self:playOnce( -- 2003
				key, -- 2003
				"sfx", -- 2003
				"assets/audio/foley/fear_freeze.ogg", -- 2003
				0.84, -- 2003
				"escort:fear_freeze", -- 2003
				e.tick, -- 2003
				e.seq -- 2003
			) -- 2003
		elseif e.data.exposed == true then -- 2004
			self:playOnce( -- 2005
				key, -- 2005
				"sfx", -- 2005
				"assets/audio/foley/fear_gasp.ogg", -- 2005
				0.78, -- 2005
				"escort:fear_gasp", -- 2005
				e.tick, -- 2005
				e.seq -- 2005
			) -- 2005
		end -- 2005
		return -- 2007
	end -- 2007
	if name == "pickup" then -- 2009
		local kind = type(e.data.kind) == "string" and e.data.kind or "gear" -- 2010
		local pickPath = "assets/audio/interact/pickup_gear.ogg" -- 2011
		if kind == "bell" then -- 2012
			pickPath = "assets/audio/interact/pickup_bell.ogg" -- 2013
		elseif kind == "wood" or kind == "scrap" or kind == "wedge" then -- 2014
			pickPath = "assets/audio/interact/pickup_wood.ogg" -- 2015
		end -- 2015
		self:playOnce( -- 2017
			key, -- 2017
			"sfx", -- 2017
			pickPath, -- 2017
			0.8, -- 2017
			"interact:pickup:" .. kind, -- 2017
			e.tick, -- 2017
			e.seq, -- 2017
			{pan = self:panFromData(e)} -- 2017
		) -- 2017
		return -- 2018
	end -- 2018
	if name == "pickupRejected" then -- 2020
		self:playOnce( -- 2021
			key, -- 2021
			"sfx", -- 2021
			"assets/audio/interact/pickup_rejected.ogg", -- 2021
			0.68, -- 2021
			"interact:pickup_rejected", -- 2021
			e.tick, -- 2021
			e.seq -- 2021
		) -- 2021
		return -- 2022
	end -- 2022
	if name == "craftStart" then -- 2024
		self:playOnce( -- 2025
			key, -- 2025
			"sfx", -- 2025
			"assets/audio/interact/wedge_craft_loop.ogg", -- 2025
			0.72, -- 2025
			"craft:start", -- 2025
			e.tick, -- 2025
			e.seq -- 2025
		) -- 2025
		return -- 2026
	end -- 2026
	if name == "craftDone" or name == "benchCraft" then -- 2028
		local recipeTag = type(e.data.recipeId) == "string" and ":" .. e.data.recipeId or (type(e.data.weapon) == "string" and ":" .. e.data.weapon or "") -- 2029
		self:playOnce( -- 2032
			key, -- 2032
			"sfx", -- 2032
			"assets/audio/combat/craft_done.ogg", -- 2032
			0.88, -- 2032
			"craft:done" .. recipeTag, -- 2032
			e.tick, -- 2032
			e.seq -- 2032
		) -- 2032
		return -- 2033
	end -- 2033
	if name == "benchOpen" then -- 2035
		self:playOnce( -- 2036
			key, -- 2036
			"sfx", -- 2036
			"assets/audio/interact/bench_open.ogg", -- 2036
			0.76, -- 2036
			"bench:open", -- 2036
			e.tick, -- 2036
			e.seq -- 2036
		) -- 2036
		return -- 2037
	end -- 2037
	if name == "benchClose" then -- 2039
		self:playOnce( -- 2040
			key, -- 2040
			"sfx", -- 2040
			"assets/audio/interact/bench_close.ogg", -- 2040
			0.7, -- 2040
			"bench:close", -- 2040
			e.tick, -- 2040
			e.seq -- 2040
		) -- 2040
		return -- 2041
	end -- 2041
	if name == "benchEquip" then -- 2043
		self:playOnce( -- 2044
			key, -- 2044
			"sfx", -- 2044
			"assets/audio/interact/bench_equip.ogg", -- 2044
			0.8, -- 2044
			"bench:equip", -- 2044
			e.tick, -- 2044
			e.seq -- 2044
		) -- 2044
		return -- 2045
	end -- 2045
	if name == "benchRejected" then -- 2047
		local recipeTag = type(e.data.recipeId) == "string" and ":" .. e.data.recipeId or "" -- 2048
		self:playOnce( -- 2049
			key, -- 2049
			"sfx", -- 2049
			"assets/audio/combat/craft_insufficient.ogg", -- 2049
			0.76, -- 2049
			"craft:insufficient" .. recipeTag, -- 2049
			e.tick, -- 2049
			e.seq -- 2049
		) -- 2049
		return -- 2050
	end -- 2050
	if name == "propBroken" then -- 2052
		local phase = type(e.data.phase) == "string" and e.data.phase or "broken" -- 2053
		local propPath = phase == "crack" and "assets/audio/combat/prop_crack.ogg" or "assets/audio/combat/prop_break.ogg" -- 2054
		self:playOnce( -- 2055
			key, -- 2055
			"sfx", -- 2055
			propPath, -- 2055
			0.84, -- 2055
			"combat:prop_" .. phase, -- 2055
			e.tick, -- 2055
			e.seq, -- 2055
			{pan = self:panFromData(e)} -- 2055
		) -- 2055
		return -- 2056
	end -- 2056
	if name == "interactUsed" then -- 2058
		local kind = type(e.data.kind) == "string" and e.data.kind or "" -- 2059
		local path = "" -- 2060
		if kind == "wedge" then -- 2061
			path = "assets/audio/interact/wedge_place.ogg" -- 2061
		elseif kind == "ammo" then -- 2062
			path = "assets/audio/interact/ammo_quickload.ogg" -- 2062
		elseif kind == "shield" then -- 2063
			path = "assets/audio/interact/shield_deploy.ogg" -- 2063
		elseif kind == "pass" then -- 2064
			path = "assets/audio/interact/pass_signal.ogg" -- 2064
		elseif kind == "open_board" then -- 2065
			path = "assets/audio/interact/window_board_drop.ogg" -- 2065
		elseif kind == "lower_curtain" then -- 2066
			path = "assets/audio/interact/curtain_lower.ogg" -- 2066
		elseif kind == "raise_latch" then -- 2067
			path = "assets/audio/interact/latch_raise.ogg" -- 2067
		elseif kind == "bridge" or kind == "drop_bridge" then -- 2068
			path = resolveExisting("assets/audio/interact/window_board_drop.ogg", "assets/audio/interact/latch_raise.ogg") -- 2068
		end -- 2068
		if path ~= "" then -- 2069
			self:playOnce( -- 2070
				key, -- 2070
				"sfx", -- 2070
				path, -- 2070
				0.86, -- 2070
				"interact:" .. kind, -- 2070
				e.tick, -- 2070
				e.seq, -- 2070
				{pan = self:panFromData(e)} -- 2070
			) -- 2070
		end -- 2070
		return -- 2072
	end -- 2072
	if name == "roomChange" then -- 2074
		self:playOnce( -- 2075
			key, -- 2075
			"sfx", -- 2075
			"assets/audio/ui/chapter_banner.ogg", -- 2075
			0.62, -- 2075
			"ui:room_change", -- 2075
			e.tick, -- 2075
			e.seq -- 2075
		) -- 2075
		return -- 2076
	end -- 2076
	if name == "objectiveDone" or name == "segmentDone" then -- 2078
		self:playOnce( -- 2079
			key, -- 2079
			"sfx", -- 2079
			"assets/audio/ui/segment_clear.ogg", -- 2079
			0.74, -- 2079
			"ui:" .. name, -- 2079
			e.tick, -- 2079
			e.seq -- 2079
		) -- 2079
		return -- 2080
	end -- 2080
	if name == "handHeld" then -- 2082
		self:playOnce( -- 2083
			key, -- 2083
			"sfx", -- 2083
			"assets/audio/gate/reunion_hold.ogg", -- 2083
			0.9, -- 2083
			"gate:hand_held", -- 2083
			e.tick, -- 2083
			e.seq -- 2083
		) -- 2083
		return -- 2084
	end -- 2084
	if name == "handRelease" then -- 2086
		self:playOnce( -- 2087
			key, -- 2087
			"sfx", -- 2087
			"assets/audio/gate/reunion_release.ogg", -- 2087
			0.7, -- 2087
			"gate:hand_release", -- 2087
			e.tick, -- 2087
			e.seq -- 2087
		) -- 2087
		return -- 2088
	end -- 2088
	if name == "carryStart" then -- 2090
		self:playOnce( -- 2091
			key, -- 2091
			"sfx", -- 2091
			"assets/audio/combat/carry_start.ogg", -- 2091
			0.82, -- 2091
			"combat:carry_start", -- 2091
			e.tick, -- 2091
			e.seq -- 2091
		) -- 2091
		return -- 2092
	end -- 2092
	if name == "reloadOpen" then -- 2094
		self:playOnce( -- 2095
			key, -- 2095
			"sfx", -- 2095
			"assets/audio/combat/reload_open.ogg", -- 2095
			0.8, -- 2095
			"reload:open", -- 2095
			e.tick, -- 2095
			e.seq -- 2095
		) -- 2095
		return -- 2096
	end -- 2096
	if name == "reloadNode" then -- 2098
		local nodeTag = type(e.data.node) == "number" and "" .. tostring(e.data.node) or "0" -- 2099
		local plen = type(e.data.pathLength) == "number" and math.max( -- 2100
			1, -- 2100
			math.min( -- 2100
				6, -- 2100
				math.floor(e.data.pathLength) -- 2100
			) -- 2100
		) or 1 -- 2100
		local nodePath = resolveExisting( -- 2101
			("assets/audio/combat/reload_node_" .. tostring(plen)) .. ".ogg", -- 2101
			"assets/audio/combat/reload_node.ogg" -- 2101
		) -- 2101
		self:playOnce( -- 2102
			key, -- 2102
			"sfx", -- 2102
			nodePath, -- 2102
			0.78, -- 2102
			"reload:node:" .. nodeTag, -- 2102
			e.tick, -- 2102
			e.seq -- 2102
		) -- 2102
		return -- 2103
	end -- 2103
	if name == "reloadInvalid" then -- 2105
		self:playOnce( -- 2106
			key, -- 2106
			"sfx", -- 2106
			"assets/audio/combat/reload_invalid.ogg", -- 2106
			0.72, -- 2106
			"reload:invalid", -- 2106
			e.tick, -- 2106
			e.seq -- 2106
		) -- 2106
		return -- 2107
	end -- 2107
	if name == "reloadSolved" then -- 2109
		local eff = type(e.data.effect) == "string" and e.data.effect or "push" -- 2110
		self:playOnce( -- 2111
			key, -- 2111
			"sfx", -- 2111
			"assets/audio/combat/reload_solved.ogg", -- 2111
			0.9, -- 2111
			"reload:solved:" .. eff, -- 2111
			e.tick, -- 2111
			e.seq -- 2111
		) -- 2111
		return -- 2112
	end -- 2112
	if name == "reloadTimeout" then -- 2114
		self:playOnce( -- 2115
			key, -- 2115
			"sfx", -- 2115
			"assets/audio/combat/reload_timeout.ogg", -- 2115
			0.78, -- 2115
			"reload:timeout", -- 2115
			e.tick, -- 2115
			e.seq -- 2115
		) -- 2115
		return -- 2116
	end -- 2116
	if name == "reloadApplied" then -- 2118
		local eff = type(e.data.effect) == "string" and e.data.effect or "push" -- 2119
		local fxPath = eff == "echo" and "assets/audio/combat/reload_fx_echo.ogg" or (eff == "light" and "assets/audio/combat/reload_fx_light.ogg" or "assets/audio/combat/reload_fx_push.ogg") -- 2120
		self:playOnce( -- 2123
			key, -- 2123
			"sfx", -- 2123
			fxPath, -- 2123
			0.84, -- 2123
			"reload:applied:" .. eff, -- 2123
			e.tick, -- 2123
			e.seq, -- 2123
			{pan = self:panFromData(e)} -- 2123
		) -- 2123
		return -- 2124
	end -- 2124
	if name == "artifactFound" then -- 2126
		self:playOnce( -- 2127
			key, -- 2127
			"sfx", -- 2127
			"assets/audio/museum/artifact_pickup.ogg", -- 2127
			0.88, -- 2127
			"museum:artifact_found", -- 2127
			e.tick, -- 2127
			e.seq -- 2127
		) -- 2127
		return -- 2128
	end -- 2128
	if name == "museumStep" then -- 2130
		local step = type(e.data.step) == "string" and e.data.step or "" -- 2131
		local cnt = type(e.data.count) == "number" and e.data.count or 1 -- 2132
		if step == "cabinet" then -- 2133
			self:playOnce( -- 2134
				key, -- 2134
				"sfx", -- 2134
				"assets/audio/museum/weapon_holster.ogg", -- 2134
				0.78, -- 2134
				"museum:step:cabinet", -- 2134
				e.tick, -- 2134
				e.seq -- 2134
			) -- 2134
		elseif step == "hall" then -- 2135
			self:playOnce( -- 2136
				key, -- 2136
				"sfx", -- 2136
				"assets/audio/museum/child_steps_echo.ogg", -- 2136
				0.76, -- 2136
				"museum:step:hall", -- 2136
				e.tick, -- 2136
				e.seq -- 2136
			) -- 2136
		elseif step == "lamp" then -- 2137
			self:playOnce( -- 2138
				key, -- 2138
				"sfx", -- 2138
				"assets/audio/museum/lamp_turn.ogg", -- 2138
				0.82, -- 2138
				"museum:step:lamp", -- 2138
				e.tick, -- 2138
				e.seq -- 2138
			) -- 2138
		elseif step == "knock" then -- 2139
			local knockPath = cnt >= 2 and "assets/audio/museum/knock_cabinet_second.ogg" or "assets/audio/museum/knock_hall_first.ogg" -- 2140
			self:playOnce( -- 2143
				key, -- 2143
				"sfx", -- 2143
				knockPath, -- 2143
				0.9, -- 2143
				"museum:step:knock:" .. tostring(cnt), -- 2143
				e.tick, -- 2143
				e.seq -- 2143
			) -- 2143
		end -- 2143
		return -- 2145
	end -- 2145
	if name == "museumDone" then -- 2147
		self:playOnce( -- 2148
			key, -- 2148
			"voice", -- 2148
			"assets/audio/museum/line_dawn.ogg", -- 2148
			0.88, -- 2148
			"museum:done", -- 2148
			e.tick, -- 2148
			e.seq -- 2148
		) -- 2148
		return -- 2149
	end -- 2149
	if name == "storyBeat" then -- 2151
		local beat = type(e.data.beat) == "string" and e.data.beat or "" -- 2152
		local pan = self:panFromData(e) -- 2153
		if beat == "red_cart" then -- 2154
			self:playOnce( -- 2155
				key, -- 2155
				"sfx", -- 2155
				"assets/audio/child/cart_dock.ogg", -- 2155
				0.84, -- 2155
				"story:red_cart", -- 2155
				e.tick, -- 2155
				e.seq, -- 2155
				{pan = pan} -- 2155
			) -- 2155
		elseif beat == "red_cart_memory" then -- 2156
			self:playOnce( -- 2157
				key, -- 2157
				"sfx", -- 2157
				"assets/audio/child/sewing_memory.ogg", -- 2157
				0.86, -- 2157
				"story:red_cart_memory", -- 2157
				e.tick, -- 2157
				e.seq -- 2157
			) -- 2157
		elseif beat == "footstep_near" then -- 2158
			local pNear = resolveExisting("assets/audio/foley/step_scavenger_1.ogg", "assets/audio/museum/hall_footstep.ogg") -- 2159
			self:playOnce( -- 2160
				key, -- 2160
				"sfx", -- 2160
				pNear, -- 2160
				0.76, -- 2160
				"story:footstep_near", -- 2160
				e.tick, -- 2160
				e.seq, -- 2160
				{pan = pan} -- 2160
			) -- 2160
		elseif beat == "footstep_far" then -- 2161
			local pFar = resolveExisting("assets/audio/foley/step_scavenger_2.ogg", "assets/audio/museum/hall_footstep.ogg") -- 2162
			self:playOnce( -- 2163
				key, -- 2163
				"sfx", -- 2163
				pFar, -- 2163
				0.36, -- 2163
				"story:footstep_far", -- 2163
				e.tick, -- 2163
				e.seq, -- 2163
				{pan = pan} -- 2163
			) -- 2163
		elseif beat == "ditch" or beat == "path_burrow" then -- 2164
			self:playOnce( -- 2165
				key, -- 2165
				"sfx", -- 2165
				"assets/audio/child/twig_snap.ogg", -- 2165
				0.76, -- 2165
				"story:" .. beat, -- 2165
				e.tick, -- 2165
				e.seq, -- 2165
				{pan = pan} -- 2165
			) -- 2165
		elseif beat == "path_ditch" then -- 2166
			self:playOnce( -- 2167
				key, -- 2167
				"sfx", -- 2167
				"assets/audio/child/dog_step.ogg", -- 2167
				0.78, -- 2167
				"story:path_ditch", -- 2167
				e.tick, -- 2167
				e.seq, -- 2167
				{pan = pan} -- 2167
			) -- 2167
		elseif beat == "water_lantern" then -- 2168
			self:playOnce( -- 2169
				key, -- 2169
				"sfx", -- 2169
				"assets/audio/tower/lamp_move.ogg", -- 2169
				0.74, -- 2169
				"story:water_lantern", -- 2169
				e.tick, -- 2169
				e.seq -- 2169
			) -- 2169
		elseif beat == "tower_door" then -- 2170
			self:playOnce( -- 2171
				key, -- 2171
				"sfx", -- 2171
				"assets/audio/tower/door_open.ogg", -- 2171
				0.78, -- 2171
				"story:tower_door", -- 2171
				e.tick, -- 2171
				e.seq -- 2171
			) -- 2171
		elseif beat == "tower_threshold" then -- 2172
			local pStep = resolveExisting("assets/audio/foley/step_child_stone_1.ogg", "assets/audio/museum/hall_footstep.ogg") -- 2173
			self:playOnce( -- 2174
				key, -- 2174
				"sfx", -- 2174
				pStep, -- 2174
				0.68, -- 2174
				"story:tower_threshold", -- 2174
				e.tick, -- 2174
				e.seq -- 2174
			) -- 2174
		elseif beat == "tower_handover" then -- 2175
			self:playOnce( -- 2176
				key, -- 2176
				"sfx", -- 2176
				"assets/audio/tower/needle_case_place.ogg", -- 2176
				0.86, -- 2176
				"story:tower_handover", -- 2176
				e.tick, -- 2176
				e.seq -- 2176
			) -- 2176
		elseif beat == "talent_picked" then -- 2177
			local pTal = resolveExisting("assets/audio/ui/talent_pick.ogg", "assets/audio/combat/reload_solved.ogg") -- 2178
			self:playOnce( -- 2179
				key, -- 2179
				"sfx", -- 2179
				pTal, -- 2179
				0.82, -- 2179
				"story:talent_picked", -- 2179
				e.tick, -- 2179
				e.seq -- 2179
			) -- 2179
		end -- 2179
	end -- 2179
end -- 1852
function AudioDirector.prototype.hasPlayed(self, dedupeKey) -- 2184
	return self.dedupeSet[dedupeKey] == true -- 2185
end -- 2184
function AudioDirector.prototype.getPlayLog(self) -- 2188
	return self.playLog -- 2189
end -- 2188
function AudioDirector.prototype.getLastEntry(self) -- 2192
	if #self.playLog == 0 then -- 2193
		return nil -- 2194
	end -- 2194
	return self.playLog[#self.playLog] -- 2196
end -- 2192
function AudioDirector.prototype.clearPlayLog(self) -- 2199
	self.playLog = {} -- 2200
end -- 2199
function AudioDirector.prototype.getTrackList(self) -- 2203
	return ALL_TRACKS -- 2204
end -- 2203
function AudioDirector.prototype.pruneStoppedSources(self, maxKeep) -- 2207
	local w = 0 -- 2208
	local i = 0 -- 2209
	do -- 2209
		i = 0 -- 2210
		while i < #self.activeSources do -- 2210
			local src = self.activeSources[i + 1] -- 2211
			if src.playing then -- 2212
				self.activeSources[w + 1] = src -- 2213
				w = w + 1 -- 2214
			else -- 2214
				src:removeFromParent(true) -- 2216
			end -- 2216
			i = i + 1 -- 2210
		end -- 2210
	end -- 2210
	__TS__ArraySetLength(self.activeSources, w) -- 2219
	if maxKeep ~= nil and #self.activeSources > maxKeep then -- 2220
		local drop = #self.activeSources - maxKeep -- 2221
		local d = 0 -- 2222
		do -- 2222
			d = 0 -- 2223
			while d < drop do -- 2223
				local old = self.activeSources[d + 1] -- 2224
				old:stop(0) -- 2225
				old:removeFromParent(true) -- 2226
				d = d + 1 -- 2223
			end -- 2223
		end -- 2223
		local k = 0 -- 2228
		do -- 2228
			k = 0 -- 2229
			while k < maxKeep do -- 2229
				self.activeSources[k + 1] = self.activeSources[k + drop + 1] -- 2230
				k = k + 1 -- 2229
			end -- 2229
		end -- 2229
		__TS__ArraySetLength(self.activeSources, maxKeep) -- 2232
	end -- 2232
end -- 2207
function AudioDirector.prototype.pruneStoppedUiSources(self) -- 2236
	local w = 0 -- 2237
	local i = 0 -- 2238
	do -- 2238
		i = 0 -- 2239
		while i < #self.uiSources do -- 2239
			local src = self.uiSources[i + 1] -- 2240
			if src.playing then -- 2241
				self.uiSources[w + 1] = src -- 2242
				w = w + 1 -- 2243
			else -- 2243
				src:removeFromParent(true) -- 2245
			end -- 2245
			i = i + 1 -- 2239
		end -- 2239
	end -- 2239
	__TS__ArraySetLength(self.uiSources, w) -- 2248
end -- 2236
function AudioDirector.prototype.recordLog(self, entry) -- 2251
	local ____self_playLog_24 = self.playLog -- 2252
	____self_playLog_24[#____self_playLog_24 + 1] = entry -- 2252
	if #self.playLog > MAX_PLAY_LOG then -- 2253
		table.remove(self.playLog, 1) -- 2254
	end -- 2254
end -- 2251
return ____exports -- 2251
