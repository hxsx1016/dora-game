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
	"assets/audio/ui/menu_hover.wav", -- 107
	"assets/audio/ui/menu_confirm.wav", -- 108
	"assets/audio/ui/menu_back.wav", -- 109
	"assets/audio/ui/game_start.wav", -- 110
	"assets/audio/ui/pause_open.wav", -- 111
	"assets/audio/ui/pause_close.wav", -- 112
	"assets/audio/ui/setting_toggle.wav", -- 113
	"assets/audio/ui/chapter_banner.wav", -- 114
	"assets/audio/ui/talent_appear.wav", -- 115
	"assets/audio/ui/talent_pick.wav", -- 116
	"assets/audio/ui/segment_clear.wav" -- 117
} -- 117
local VOICE_CUE_ROOT = "assets/audio/voice_cue/" -- 120
local SPEAKER_VOICE_CUES = { -- 121
	zhoushu = {VOICE_CUE_ROOT .. "zhoushu_1.wav", VOICE_CUE_ROOT .. "zhoushu_2.wav", VOICE_CUE_ROOT .. "zhoushu_3.wav"}, -- 122
	xiaoman = {VOICE_CUE_ROOT .. "xiaoman_1.wav", VOICE_CUE_ROOT .. "xiaoman_2.wav", VOICE_CUE_ROOT .. "xiaoman_3.wav"}, -- 127
	xiaoman_urgent = {VOICE_CUE_ROOT .. "xiaoman_urgent_1.wav", VOICE_CUE_ROOT .. "xiaoman_urgent_2.wav"}, -- 132
	raider = {VOICE_CUE_ROOT .. "raider_1.wav", VOICE_CUE_ROOT .. "raider_2.wav", VOICE_CUE_ROOT .. "raider_3.wav"}, -- 136
	scavenger = {VOICE_CUE_ROOT .. "scavenger_1.wav", VOICE_CUE_ROOT .. "scavenger_2.wav", VOICE_CUE_ROOT .. "scavenger_3.wav"}, -- 141
	guard = {VOICE_CUE_ROOT .. "guard_1.wav", VOICE_CUE_ROOT .. "guard_2.wav", VOICE_CUE_ROOT .. "guard_3.wav"}, -- 146
	father = {VOICE_CUE_ROOT .. "father_1.wav", VOICE_CUE_ROOT .. "father_2.wav"}, -- 151
	mother = {VOICE_CUE_ROOT .. "mother_1.wav", VOICE_CUE_ROOT .. "mother_2.wav"}, -- 155
	narrator = {VOICE_CUE_ROOT .. "narrator_1.wav", VOICE_CUE_ROOT .. "narrator_2.wav"} -- 159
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
	local path = resolveExisting(picked, "assets/audio/ui/menu_hover.wav") -- 1377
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
	self:pruneStoppedSources() -- 1417
	local cueVol = clamp01(volume) -- 1418
	local bus = self.buses[track] -- 1419
	local src = safeCreateSource(path, false, bus) -- 1420
	if src ~= nil then -- 1421
		src.volume = bus ~= nil and cueVol or cueVol * self:effectiveTrackGain(track) -- 1422
		src.looping = false -- 1423
		if math.abs(pan) > 0.01 then -- 1424
			src.pan = clampPan(pan) -- 1425
		end -- 1425
		if isProtected then -- 1427
			do -- 1427
				pcall(function() -- 1427
					src:setProtected(true) -- 1429
				end) -- 1429
			end -- 1429
		end -- 1429
		if self.hostNode ~= nil then -- 1434
			src:addTo(self.hostNode) -- 1435
		end -- 1435
		if src:play() then -- 1437
			local ____self_activeSources_16 = self.activeSources -- 1438
			____self_activeSources_16[#____self_activeSources_16 + 1] = src -- 1438
			return true -- 1439
		end -- 1439
		src:removeFromParent(true) -- 1441
		return false -- 1442
	end -- 1442
	local h = safeAudioPlay(path, false) -- 1444
	if h > 0 then -- 1445
		local ____self_activeHandlers_17 = self.activeHandlers -- 1446
		____self_activeHandlers_17[#____self_activeHandlers_17 + 1] = h -- 1446
		return true -- 1447
	end -- 1447
	return false -- 1449
end -- 1407
function AudioDirector.prototype.setSceneAmbience(self, slotId, track, path, volume) -- 1455
	local prev = self.sceneAmbSlots[slotId] -- 1456
	local clampedVol = clamp01(volume) -- 1457
	local bus = self.buses[track] -- 1458
	local trackGain = self:effectiveTrackGain(track) -- 1459
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 1460
	if prev ~= nil and prev.path == path and prev.track == track then -- 1461
		prev.volume = clampedVol -- 1462
		if prev.source ~= nil and math.abs(prev.lastAppliedVol - targetVol) >= VOL_EPS then -- 1463
			prev.source.volume = targetVol -- 1464
			prev.lastAppliedVol = targetVol -- 1465
		end -- 1465
		return -- 1467
	end -- 1467
	if prev ~= nil then -- 1469
		self:stopSceneAmbience(slotId, 0.25) -- 1470
	end -- 1470
	local source -- 1472
	local handler -- 1473
	local lastAppliedVol = -1 -- 1474
	if path ~= "" and Content:exist(path) then -- 1475
		local created = safeCreateSource(path, false, bus) -- 1476
		if created ~= nil then -- 1477
			created.looping = true -- 1478
			created.volume = targetVol -- 1479
			if self.hostNode ~= nil then -- 1480
				created:addTo(self.hostNode) -- 1481
			end -- 1481
			if created:play() then -- 1483
				source = created -- 1484
				lastAppliedVol = targetVol -- 1485
			else -- 1485
				created:removeFromParent(true) -- 1487
			end -- 1487
		else -- 1487
			local h = safeAudioPlay(path, true) -- 1490
			if h > 0 then -- 1491
				handler = h -- 1492
			end -- 1492
		end -- 1492
	end -- 1492
	self.sceneAmbSlots[slotId] = { -- 1496
		track = track, -- 1496
		path = path, -- 1496
		volume = clampedVol, -- 1496
		lastAppliedVol = lastAppliedVol, -- 1496
		source = source, -- 1496
		handler = handler -- 1496
	} -- 1496
end -- 1455
function AudioDirector.prototype.stopSceneAmbience(self, slotId, fadeTime) -- 1499
	if fadeTime == nil then -- 1499
		fadeTime = 0.2 -- 1499
	end -- 1499
	local entry = self.sceneAmbSlots[slotId] -- 1500
	if entry == nil then -- 1501
		return -- 1502
	end -- 1502
	if entry.source ~= nil then -- 1504
		entry.source:stop(fadeTime) -- 1505
		entry.source:removeFromParent(true) -- 1506
	end -- 1506
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1508
		Audio:stop(entry.handler) -- 1509
	end -- 1509
	__TS__Delete(self.sceneAmbSlots, slotId) -- 1511
end -- 1499
function AudioDirector.prototype.setMenuAmbience(self, path, volume) -- 1515
	local clampedVol = clamp01(volume) -- 1516
	local bus = self.buses.ambience -- 1517
	local trackGain = self:effectiveTrackGain("ambience") -- 1518
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 1519
	if self.menuAmbSlot ~= nil and self.menuAmbSlot.path == path then -- 1520
		self.menuAmbSlot.volume = clampedVol -- 1521
		if self.menuAmbSlot.source ~= nil and math.abs(self.menuAmbSlot.lastAppliedVol - targetVol) >= VOL_EPS then -- 1522
			self.menuAmbSlot.source.volume = targetVol -- 1523
			self.menuAmbSlot.lastAppliedVol = targetVol -- 1524
		end -- 1524
		return -- 1526
	end -- 1526
	self:stopMenuAmbience(0.2) -- 1528
	local source -- 1529
	local handler -- 1530
	local lastAppliedVol = -1 -- 1531
	if path ~= "" and Content:exist(path) then -- 1532
		local created = safeCreateSource(path, false, bus) -- 1533
		if created ~= nil then -- 1534
			created.looping = true -- 1535
			created.volume = targetVol -- 1536
			if self.hostNode ~= nil then -- 1537
				created:addTo(self.hostNode) -- 1538
			end -- 1538
			if created:play() then -- 1540
				source = created -- 1541
				lastAppliedVol = targetVol -- 1542
			else -- 1542
				created:removeFromParent(true) -- 1544
			end -- 1544
		else -- 1544
			local h = safeAudioPlay(path, true) -- 1547
			if h > 0 then -- 1548
				handler = h -- 1549
			end -- 1549
		end -- 1549
	end -- 1549
	self.menuAmbSlot = { -- 1553
		track = "ambience", -- 1553
		path = path, -- 1553
		volume = clampedVol, -- 1553
		lastAppliedVol = lastAppliedVol, -- 1553
		source = source, -- 1553
		handler = handler -- 1553
	} -- 1553
end -- 1515
function AudioDirector.prototype.stopMenuAmbience(self, fadeTime) -- 1556
	if fadeTime == nil then -- 1556
		fadeTime = 0.25 -- 1556
	end -- 1556
	local entry = self.menuAmbSlot -- 1557
	if entry == nil then -- 1558
		return -- 1559
	end -- 1559
	if entry.source ~= nil then -- 1561
		entry.source:stop(fadeTime) -- 1562
		entry.source:removeFromParent(true) -- 1563
	end -- 1563
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1565
		Audio:stop(entry.handler) -- 1566
	end -- 1566
	self.menuAmbSlot = nil -- 1568
end -- 1556
function AudioDirector.prototype.playOnce(self, dedupeKey, track, path, volume, cueId, tick, seq, opts) -- 1577
	if volume == nil then -- 1581
		volume = 1 -- 1581
	end -- 1581
	if cueId == nil then -- 1582
		cueId = "" -- 1582
	end -- 1582
	if tick == nil then -- 1583
		tick = 0 -- 1583
	end -- 1583
	if seq == nil then -- 1584
		seq = -1 -- 1584
	end -- 1584
	if dedupeKey ~= "" and self.dedupeSet[dedupeKey] == true then -- 1587
		return false -- 1588
	end -- 1588
	if dedupeKey ~= "" then -- 1590
		self.dedupeSet[dedupeKey] = true -- 1591
	end -- 1591
	local cueVol = clamp01(volume) -- 1594
	local trackGain = self:effectiveTrackGain(track) -- 1595
	local effectiveVol = cueVol * trackGain -- 1596
	local playedBackend = false -- 1597
	if track == "voice" then -- 1599
		self:triggerVoiceDuck(1.8, 0.46) -- 1600
	end -- 1600
	if path ~= "" and Content:exist(path) then -- 1603
		self:pruneStoppedSources() -- 1604
		local bus = self.buses[track] -- 1605
		local src = safeCreateSource(path, false, bus) -- 1606
		if src ~= nil then -- 1607
			src.volume = bus ~= nil and cueVol or effectiveVol -- 1608
			src.looping = false -- 1609
			if (opts and opts.pan) ~= nil and math.abs(opts.pan) > 0.01 then -- 1610
				src.pan = clampPan(opts.pan) -- 1611
			end -- 1611
			if track == "voice" or (opts and opts.protected) == true then -- 1613
				do -- 1613
					pcall(function() -- 1613
						src:setProtected(true) -- 1615
					end) -- 1615
				end -- 1615
			end -- 1615
			if self.hostNode ~= nil then -- 1620
				src:addTo(self.hostNode) -- 1621
			end -- 1621
			playedBackend = src:play() -- 1623
			if playedBackend then -- 1624
				local ____self_activeSources_22 = self.activeSources -- 1625
				____self_activeSources_22[#____self_activeSources_22 + 1] = src -- 1625
			else -- 1625
				src:removeFromParent(true) -- 1627
			end -- 1627
		else -- 1627
			local handler = safeAudioPlay(path, false) -- 1630
			if handler > 0 then -- 1631
				local ____self_activeHandlers_23 = self.activeHandlers -- 1632
				____self_activeHandlers_23[#____self_activeHandlers_23 + 1] = handler -- 1632
				playedBackend = true -- 1633
			end -- 1633
		end -- 1633
	end -- 1633
	self:recordLog({ -- 1638
		tick = tick, -- 1639
		seq = seq, -- 1640
		track = track, -- 1641
		cueId = cueId ~= "" and cueId or (dedupeKey ~= "" and dedupeKey or path), -- 1642
		dedupeKey = dedupeKey, -- 1643
		path = path, -- 1644
		volume = clamp01(volume), -- 1645
		looped = false, -- 1646
		playedBackend = playedBackend -- 1647
	}) -- 1647
	return true -- 1649
end -- 1577
function AudioDirector.prototype.playLoop(self, loopId, track, path, volume, tick) -- 1653
	if volume == nil then -- 1657
		volume = 1 -- 1657
	end -- 1657
	if tick == nil then -- 1658
		tick = 0 -- 1658
	end -- 1658
	local prev = self.activeLoops[loopId] -- 1660
	local clampedVol = clamp01(volume) -- 1661
	local bus = self.buses[track] -- 1662
	local trackGain = self:effectiveTrackGain(track) -- 1663
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 1664
	if prev ~= nil and prev.path == path and prev.track == track then -- 1665
		prev.volume = clampedVol -- 1666
		if prev.source ~= nil and math.abs(prev.lastAppliedVol - targetVol) >= VOL_EPS then -- 1667
			prev.source.volume = targetVol -- 1668
			prev.lastAppliedVol = targetVol -- 1669
		end -- 1669
		return false -- 1671
	end -- 1671
	if prev ~= nil then -- 1673
		self:stopLoop(loopId, 0) -- 1674
	end -- 1674
	local source -- 1677
	local handler -- 1678
	local playedBackend = false -- 1679
	local lastAppliedVol = -1 -- 1680
	if path ~= "" and Content:exist(path) then -- 1681
		local created = safeCreateSource(path, false, bus) -- 1682
		if created ~= nil then -- 1683
			created.looping = true -- 1684
			created.volume = targetVol -- 1685
			if self.hostNode ~= nil then -- 1686
				created:addTo(self.hostNode) -- 1687
			end -- 1687
			playedBackend = created:play() -- 1689
			if playedBackend then -- 1690
				source = created -- 1691
				lastAppliedVol = targetVol -- 1692
			else -- 1692
				created:removeFromParent(true) -- 1694
			end -- 1694
		end -- 1694
		if not playedBackend then -- 1697
			local h = safeAudioPlay(path, true) -- 1698
			if h > 0 then -- 1699
				handler = h -- 1700
				playedBackend = true -- 1701
			end -- 1701
		end -- 1701
	end -- 1701
	self.activeLoops[loopId] = { -- 1706
		track = track, -- 1707
		path = path, -- 1708
		volume = clampedVol, -- 1709
		lastAppliedVol = lastAppliedVol, -- 1710
		source = source, -- 1711
		handler = handler -- 1712
	} -- 1712
	self:recordLog({ -- 1714
		tick = tick, -- 1715
		seq = -1, -- 1716
		track = track, -- 1717
		cueId = "loop:" .. loopId, -- 1718
		dedupeKey = "loop:" .. loopId, -- 1719
		path = path, -- 1720
		volume = clampedVol, -- 1721
		looped = true, -- 1722
		playedBackend = playedBackend -- 1723
	}) -- 1723
	return true -- 1725
end -- 1653
function AudioDirector.prototype.stopLoop(self, loopId, fadeTime) -- 1728
	if fadeTime == nil then -- 1728
		fadeTime = 0 -- 1728
	end -- 1728
	local entry = self.activeLoops[loopId] -- 1729
	if entry == nil then -- 1730
		return -- 1731
	end -- 1731
	if entry.source ~= nil then -- 1733
		entry.source:stop(fadeTime) -- 1734
		entry.source:removeFromParent(true) -- 1735
	end -- 1735
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1737
		Audio:stop(entry.handler) -- 1738
	end -- 1738
	__TS__Delete(self.activeLoops, loopId) -- 1740
end -- 1728
function AudioDirector.prototype.setPaused(self, paused) -- 1749
	if self.paused == paused then -- 1750
		return -- 1751
	end -- 1751
	self.paused = paused -- 1753
	self:refreshBgmFilter() -- 1754
	self:refreshEnvFilter() -- 1755
	self:syncAllBusGains() -- 1756
end -- 1749
function AudioDirector.prototype.setAppSuspended(self, suspended) -- 1763
	if self.appSuspended == suspended then -- 1764
		return -- 1765
	end -- 1765
	self.appSuspended = suspended -- 1767
	if type(Audio) ~= "nil" and type(Audio.setPauseAllCurrent) == "function" then -- 1768
		do -- 1768
			pcall(function() -- 1768
				Audio:setPauseAllCurrent(suspended) -- 1770
			end) -- 1770
		end -- 1770
	end -- 1770
end -- 1763
function AudioDirector.prototype.stopRoomTransient(self) -- 1782
	local i = 0 -- 1783
	do -- 1783
		i = 0 -- 1784
		while i < #self.activeSources do -- 1784
			local src = self.activeSources[i + 1] -- 1785
			if src.playing then -- 1786
				src:stop(0) -- 1787
			end -- 1787
			src:removeFromParent(true) -- 1789
			i = i + 1 -- 1784
		end -- 1784
	end -- 1784
	self.activeSources = {} -- 1791
	if type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1793
		do -- 1793
			i = 0 -- 1794
			while i < #self.activeHandlers do -- 1794
				Audio:stop(self.activeHandlers[i + 1]) -- 1795
				i = i + 1 -- 1794
			end -- 1794
		end -- 1794
	end -- 1794
	self.activeHandlers = {} -- 1798
	local loopIds = {} -- 1800
	for id in pairs(self.activeLoops) do -- 1801
		loopIds[#loopIds + 1] = id -- 1802
	end -- 1802
	do -- 1802
		i = 0 -- 1804
		while i < #loopIds do -- 1804
			self:stopLoop(loopIds[i + 1], 0) -- 1805
			i = i + 1 -- 1804
		end -- 1804
	end -- 1804
	local ambIds = {} -- 1808
	for id in pairs(self.sceneAmbSlots) do -- 1809
		ambIds[#ambIds + 1] = id -- 1810
	end -- 1810
	do -- 1810
		i = 0 -- 1812
		while i < #ambIds do -- 1812
			self:stopSceneAmbience(ambIds[i + 1], 0) -- 1813
			i = i + 1 -- 1812
		end -- 1812
	end -- 1812
	self.dedupeSet = {} -- 1816
	if self.paused then -- 1817
		self:setPaused(false) -- 1818
	end -- 1818
	self:setWorldPlaySpeed(1) -- 1820
	self:setSpaceMuffled(false) -- 1821
	self.bgmManualDuck = 1 -- 1822
	self.bgmVoiceDuckHold = 0 -- 1823
	self.bgmVoiceDuckFloor = 0.48 -- 1824
end -- 1782
function AudioDirector.prototype.ingestEvents(self, ev, p) -- 1832
	if self.paused or self.appSuspended or #ev.rawEvents == 0 then -- 1833
		return -- 1834
	end -- 1834
	local i = 0 -- 1836
	do -- 1836
		i = 0 -- 1837
		while i < #ev.rawEvents do -- 1837
			self:dispatchSingleEvent(ev.rawEvents[i + 1], ev.roomSessionId, ev.checkpoint, p) -- 1838
			i = i + 1 -- 1837
		end -- 1837
	end -- 1837
end -- 1832
function AudioDirector.prototype.panFromData(self, e, fallbackX) -- 1842
	local x = type(e.data.x) == "number" and e.data.x or (type(e.data.enemyX) == "number" and e.data.enemyX or (type(e.data.impactX) == "number" and e.data.impactX or fallbackX)) -- 1843
	return x ~= nil and x >= 0 and self:panForWorldX(x) or 0 -- 1848
end -- 1842
function AudioDirector.prototype.dispatchSingleEvent(self, e, roomSessionId, checkpoint, p) -- 1851
	local key = (((((((("r" .. tostring(roomSessionId)) .. ":cp") .. tostring(checkpoint)) .. ":t") .. tostring(e.tick)) .. ":s") .. tostring(e.seq)) .. ":") .. e.name -- 1857
	local name = e.name -- 1858
	if name == "knock" then -- 1860
		local roomTag = type(e.data.room) == "string" and e.data.room or p.room.key -- 1861
		local countNum = type(e.data.count) == "number" and e.data.count or 1 -- 1862
		local vol = countNum >= 2 and 0.94 or 0.86 -- 1863
		self:playOnce( -- 1864
			key, -- 1865
			"sfx", -- 1866
			"assets/audio/sfx/knock.wav", -- 1867
			vol, -- 1868
			(("knock:" .. roomTag) .. ":") .. tostring(countNum), -- 1869
			e.tick, -- 1870
			e.seq, -- 1871
			{pan = self:panFromData(e, p.player.x)} -- 1872
		) -- 1872
		return -- 1874
	end -- 1874
	if name == "shotResolved" then -- 1876
		local hit = e.data.hit == true -- 1877
		local weapon = p.equippedWeapon -- 1878
		local shotPath = "assets/audio/combat/shot.wav" -- 1879
		if weapon == "guide_lantern_gun" then -- 1880
			shotPath = resolveExisting("assets/audio/combat/shot_lantern_gun.wav", shotPath) -- 1881
		elseif weapon == "echo_gun" then -- 1882
			shotPath = resolveExisting("assets/audio/combat/shot_echo_gun.wav", shotPath) -- 1883
		elseif isArtifactWeaponId(weapon) then -- 1884
			shotPath = resolveExisting("assets/audio/combat/shot_time_shuttler.wav", shotPath) -- 1885
		end -- 1885
		self:playOnce( -- 1887
			key, -- 1888
			"sfx", -- 1889
			shotPath, -- 1890
			0.86, -- 1891
			hit and "shot:hit" or "shot:fire", -- 1892
			e.tick, -- 1893
			e.seq, -- 1894
			{pan = self:panForWorldX(p.player.x) * 0.4} -- 1895
		) -- 1895
		if hit then -- 1897
			local enemyPan = self:panFromData(e) -- 1898
			if e.data.shield == true then -- 1899
				local shieldPath = resolveExisting("assets/audio/combat/cover_block_shield.wav", "assets/audio/combat/cover_block.wav") -- 1900
				self:playOnce( -- 1901
					key .. ":shield", -- 1901
					"sfx", -- 1901
					shieldPath, -- 1901
					0.84, -- 1901
					"cover:shield", -- 1901
					e.tick, -- 1901
					e.seq, -- 1901
					{pan = enemyPan} -- 1901
				) -- 1901
			else -- 1901
				local downPath = "assets/audio/combat/enemy_down.wav" -- 1903
				if Content:exist(downPath) then -- 1904
					self:playOnce( -- 1905
						key .. ":down", -- 1905
						"sfx", -- 1905
						downPath, -- 1905
						0.78, -- 1905
						"combat:enemy_down", -- 1905
						e.tick, -- 1905
						e.seq, -- 1905
						{pan = enemyPan} -- 1905
					) -- 1905
				end -- 1905
				local downVocal = self:pickVariant("npc:raider_down", {"assets/audio/npc/raider_down_1.wav", "assets/audio/npc/raider_down_2.wav"}) -- 1908
				if Content:exist(downVocal) then -- 1912
					self:playNpcCue( -- 1913
						"npc:raider_down", -- 1913
						downVocal, -- 1913
						0.62, -- 1913
						enemyPan, -- 1913
						120, -- 1913
						"sfx" -- 1913
					) -- 1913
				end -- 1913
			end -- 1913
		end -- 1913
		return -- 1917
	end -- 1917
	if name == "trialShot" then -- 1919
		self:playOnce( -- 1920
			key, -- 1920
			"sfx", -- 1920
			"assets/audio/combat/shot.wav", -- 1920
			0.85, -- 1920
			"trial:shot", -- 1920
			e.tick, -- 1920
			e.seq -- 1920
		) -- 1920
		return -- 1921
	end -- 1921
	if name == "coverBlocked" then -- 1923
		local ent = type(e.data.entity) == "string" and e.data.entity or "" -- 1924
		local blockPath = "assets/audio/combat/cover_block.wav" -- 1925
		if (string.find(ent, "盾", nil, true) or 0) - 1 >= 0 then -- 1926
			blockPath = resolveExisting("assets/audio/combat/cover_block_shield.wav", blockPath) -- 1927
		elseif (string.find(ent, "木", nil, true) or 0) - 1 >= 0 or (string.find(ent, "柜", nil, true) or 0) - 1 >= 0 or (string.find(ent, "帘", nil, true) or 0) - 1 >= 0 or (string.find(ent, "板", nil, true) or 0) - 1 >= 0 then -- 1928
			blockPath = resolveExisting("assets/audio/combat/cover_block_wood.wav", blockPath) -- 1929
		elseif ent ~= "" then -- 1930
			blockPath = resolveExisting("assets/audio/combat/cover_block_stone.wav", blockPath) -- 1931
		end -- 1931
		local pan = self:panFromData(e) -- 1933
		self:playOnce( -- 1934
			key, -- 1934
			"sfx", -- 1934
			blockPath, -- 1934
			0.85, -- 1934
			"cover:blocked", -- 1934
			e.tick, -- 1934
			e.seq, -- 1934
			{pan = pan} -- 1934
		) -- 1934
		if type(e.data.enemyX) == "number" and Content:exist("assets/audio/combat/shot_enemy.wav") then -- 1935
			self:playOnce( -- 1936
				key .. ":eshot", -- 1936
				"sfx", -- 1936
				"assets/audio/combat/shot_enemy.wav", -- 1936
				0.56, -- 1936
				"combat:shot_enemy", -- 1936
				e.tick, -- 1936
				e.seq, -- 1936
				{pan = pan} -- 1936
			) -- 1936
			local whiz = self:pickVariant("combat:whiz", {"assets/audio/combat/bullet_whiz_1.wav", "assets/audio/combat/bullet_whiz_2.wav"}) -- 1938
			if Content:exist(whiz) then -- 1942
				self:playFoley( -- 1943
					"combat:whiz", -- 1943
					whiz, -- 1943
					0.44, -- 1943
					pan * 0.5, -- 1943
					160 -- 1943
				) -- 1943
			end -- 1943
		end -- 1943
		return -- 1946
	end -- 1946
	if name == "actorHit" then -- 1948
		local pan = self:panFromData(e) -- 1949
		self:playOnce( -- 1950
			key, -- 1950
			"sfx", -- 1950
			"assets/audio/combat/actor_hit.wav", -- 1950
			0.9, -- 1950
			"actor:hit", -- 1950
			e.tick, -- 1950
			e.seq, -- 1950
			{pan = pan * 0.4} -- 1950
		) -- 1950
		if type(e.data.enemyX) == "number" and Content:exist("assets/audio/combat/shot_enemy.wav") then -- 1951
			self:playOnce( -- 1952
				key .. ":eshot", -- 1952
				"sfx", -- 1952
				"assets/audio/combat/shot_enemy.wav", -- 1952
				0.62, -- 1952
				"combat:shot_enemy", -- 1952
				e.tick, -- 1952
				e.seq, -- 1952
				{pan = pan} -- 1952
			) -- 1952
		end -- 1952
		if not p.childMode and Content:exist("assets/audio/npc/zhoushu_hurt.wav") then -- 1954
			self:playNpcCue( -- 1955
				"npc:zhoushu_hurt", -- 1955
				"assets/audio/npc/zhoushu_hurt.wav", -- 1955
				0.66, -- 1955
				0, -- 1955
				220, -- 1955
				"voice" -- 1955
			) -- 1955
		end -- 1955
		return -- 1957
	end -- 1957
	if name == "gateFailed" then -- 1959
		if Content:exist("assets/audio/combat/campaign_failed.wav") then -- 1960
			self:playOnce( -- 1961
				key .. ":fail", -- 1961
				"sfx", -- 1961
				"assets/audio/combat/campaign_failed.wav", -- 1961
				0.86, -- 1961
				"combat:gate_failed", -- 1961
				e.tick, -- 1961
				e.seq -- 1961
			) -- 1961
		end -- 1961
		return -- 1963
	end -- 1963
	if name == "campaignFailed" then -- 1965
		self:playOnce( -- 1966
			key, -- 1966
			"sfx", -- 1966
			resolveExisting("assets/audio/combat/campaign_failed.wav", "assets/audio/combat/actor_hit.wav"), -- 1966
			0.88, -- 1966
			"combat:campaign_failed", -- 1966
			e.tick, -- 1966
			e.seq -- 1966
		) -- 1966
		return -- 1967
	end -- 1967
	if name == "gateRestart" then -- 1969
		self:playOnce( -- 1970
			key, -- 1970
			"sfx", -- 1970
			"assets/audio/combat/gate_winch_start.wav", -- 1970
			0.82, -- 1970
			"gate:winch_restart", -- 1970
			e.tick, -- 1970
			e.seq -- 1970
		) -- 1970
		return -- 1971
	end -- 1971
	if name == "bottleThrown" then -- 1973
		self:playOnce( -- 1974
			key, -- 1974
			"sfx", -- 1974
			"assets/audio/foley/bottle_throw.wav", -- 1974
			0.78, -- 1974
			"bottle:thrown", -- 1974
			e.tick, -- 1974
			e.seq, -- 1974
			{pan = self:panForWorldX(p.player.x)} -- 1974
		) -- 1974
		return -- 1975
	end -- 1975
	if name == "bottleLanded" then -- 1977
		local surface = "brick" -- 1978
		local landX = type(e.data.x) == "number" and e.data.x or p.bottleLandX -- 1979
		if type(e.data.surface) == "string" then -- 1980
			surface = e.data.surface -- 1981
		elseif p.room.key == "village" then -- 1982
			if math.abs(landX - (p.ox + VILLAGE_BASIN_OFFSET_X)) <= VILLAGE_BASIN_HIT_RADIUS then -- 1983
				surface = "iron" -- 1984
			elseif p.room.softX ~= nil and math.abs(landX - p.room.softX) <= VILLAGE_SOFT_HIT_RADIUS then -- 1985
				surface = "soft" -- 1986
			end -- 1986
		end -- 1986
		local path = surface == "iron" and "assets/audio/child/bottle_iron.wav" or (surface == "soft" and "assets/audio/child/bottle_soft.wav" or "assets/audio/child/bottle_brick.wav") -- 1989
		self:playOnce( -- 1992
			key, -- 1992
			"sfx", -- 1992
			path, -- 1992
			0.9, -- 1992
			"bottle:" .. surface, -- 1992
			e.tick, -- 1992
			e.seq, -- 1992
			{pan = self:panForWorldX(landX)} -- 1992
		) -- 1992
		return -- 1993
	end -- 1993
	if name == "cartDocked" then -- 1995
		self:playOnce( -- 1996
			key, -- 1996
			"sfx", -- 1996
			"assets/audio/child/cart_dock.wav", -- 1996
			0.88, -- 1996
			"cart:docked", -- 1996
			e.tick, -- 1996
			e.seq, -- 1996
			{pan = self:panFromData(e, p.cartAxle)} -- 1996
		) -- 1996
		return -- 1997
	end -- 1997
	if name == "fearChanged" then -- 1999
		local fear = type(e.data.fear) == "number" and e.data.fear or 0 -- 2000
		if fear >= 3 then -- 2001
			self:playOnce( -- 2002
				key, -- 2002
				"sfx", -- 2002
				"assets/audio/foley/fear_freeze.wav", -- 2002
				0.84, -- 2002
				"escort:fear_freeze", -- 2002
				e.tick, -- 2002
				e.seq -- 2002
			) -- 2002
		elseif e.data.exposed == true then -- 2003
			self:playOnce( -- 2004
				key, -- 2004
				"sfx", -- 2004
				"assets/audio/foley/fear_gasp.wav", -- 2004
				0.78, -- 2004
				"escort:fear_gasp", -- 2004
				e.tick, -- 2004
				e.seq -- 2004
			) -- 2004
		end -- 2004
		return -- 2006
	end -- 2006
	if name == "pickup" then -- 2008
		local kind = type(e.data.kind) == "string" and e.data.kind or "gear" -- 2009
		local pickPath = "assets/audio/interact/pickup_gear.wav" -- 2010
		if kind == "bell" then -- 2011
			pickPath = "assets/audio/interact/pickup_bell.wav" -- 2012
		elseif kind == "wood" or kind == "scrap" or kind == "wedge" then -- 2013
			pickPath = "assets/audio/interact/pickup_wood.wav" -- 2014
		end -- 2014
		self:playOnce( -- 2016
			key, -- 2016
			"sfx", -- 2016
			pickPath, -- 2016
			0.8, -- 2016
			"interact:pickup:" .. kind, -- 2016
			e.tick, -- 2016
			e.seq, -- 2016
			{pan = self:panFromData(e)} -- 2016
		) -- 2016
		return -- 2017
	end -- 2017
	if name == "pickupRejected" then -- 2019
		self:playOnce( -- 2020
			key, -- 2020
			"sfx", -- 2020
			"assets/audio/interact/pickup_rejected.wav", -- 2020
			0.68, -- 2020
			"interact:pickup_rejected", -- 2020
			e.tick, -- 2020
			e.seq -- 2020
		) -- 2020
		return -- 2021
	end -- 2021
	if name == "craftStart" then -- 2023
		self:playOnce( -- 2024
			key, -- 2024
			"sfx", -- 2024
			"assets/audio/interact/wedge_craft_loop.wav", -- 2024
			0.72, -- 2024
			"craft:start", -- 2024
			e.tick, -- 2024
			e.seq -- 2024
		) -- 2024
		return -- 2025
	end -- 2025
	if name == "craftDone" or name == "benchCraft" then -- 2027
		local recipeTag = type(e.data.recipeId) == "string" and ":" .. e.data.recipeId or (type(e.data.weapon) == "string" and ":" .. e.data.weapon or "") -- 2028
		self:playOnce( -- 2031
			key, -- 2031
			"sfx", -- 2031
			"assets/audio/combat/craft_done.wav", -- 2031
			0.88, -- 2031
			"craft:done" .. recipeTag, -- 2031
			e.tick, -- 2031
			e.seq -- 2031
		) -- 2031
		return -- 2032
	end -- 2032
	if name == "benchOpen" then -- 2034
		self:playOnce( -- 2035
			key, -- 2035
			"sfx", -- 2035
			"assets/audio/interact/bench_open.wav", -- 2035
			0.76, -- 2035
			"bench:open", -- 2035
			e.tick, -- 2035
			e.seq -- 2035
		) -- 2035
		return -- 2036
	end -- 2036
	if name == "benchClose" then -- 2038
		self:playOnce( -- 2039
			key, -- 2039
			"sfx", -- 2039
			"assets/audio/interact/bench_close.wav", -- 2039
			0.7, -- 2039
			"bench:close", -- 2039
			e.tick, -- 2039
			e.seq -- 2039
		) -- 2039
		return -- 2040
	end -- 2040
	if name == "benchEquip" then -- 2042
		self:playOnce( -- 2043
			key, -- 2043
			"sfx", -- 2043
			"assets/audio/interact/bench_equip.wav", -- 2043
			0.8, -- 2043
			"bench:equip", -- 2043
			e.tick, -- 2043
			e.seq -- 2043
		) -- 2043
		return -- 2044
	end -- 2044
	if name == "benchRejected" then -- 2046
		local recipeTag = type(e.data.recipeId) == "string" and ":" .. e.data.recipeId or "" -- 2047
		self:playOnce( -- 2048
			key, -- 2048
			"sfx", -- 2048
			"assets/audio/combat/craft_insufficient.wav", -- 2048
			0.76, -- 2048
			"craft:insufficient" .. recipeTag, -- 2048
			e.tick, -- 2048
			e.seq -- 2048
		) -- 2048
		return -- 2049
	end -- 2049
	if name == "propBroken" then -- 2051
		local phase = type(e.data.phase) == "string" and e.data.phase or "broken" -- 2052
		local propPath = phase == "crack" and "assets/audio/combat/prop_crack.wav" or "assets/audio/combat/prop_break.wav" -- 2053
		self:playOnce( -- 2054
			key, -- 2054
			"sfx", -- 2054
			propPath, -- 2054
			0.84, -- 2054
			"combat:prop_" .. phase, -- 2054
			e.tick, -- 2054
			e.seq, -- 2054
			{pan = self:panFromData(e)} -- 2054
		) -- 2054
		return -- 2055
	end -- 2055
	if name == "interactUsed" then -- 2057
		local kind = type(e.data.kind) == "string" and e.data.kind or "" -- 2058
		local path = "" -- 2059
		if kind == "wedge" then -- 2060
			path = "assets/audio/interact/wedge_place.wav" -- 2060
		elseif kind == "ammo" then -- 2061
			path = "assets/audio/interact/ammo_quickload.wav" -- 2061
		elseif kind == "shield" then -- 2062
			path = "assets/audio/interact/shield_deploy.wav" -- 2062
		elseif kind == "pass" then -- 2063
			path = "assets/audio/interact/pass_signal.wav" -- 2063
		elseif kind == "open_board" then -- 2064
			path = "assets/audio/interact/window_board_drop.wav" -- 2064
		elseif kind == "lower_curtain" then -- 2065
			path = "assets/audio/interact/curtain_lower.wav" -- 2065
		elseif kind == "raise_latch" then -- 2066
			path = "assets/audio/interact/latch_raise.wav" -- 2066
		elseif kind == "bridge" or kind == "drop_bridge" then -- 2067
			path = resolveExisting("assets/audio/interact/window_board_drop.wav", "assets/audio/interact/latch_raise.wav") -- 2067
		end -- 2067
		if path ~= "" then -- 2068
			self:playOnce( -- 2069
				key, -- 2069
				"sfx", -- 2069
				path, -- 2069
				0.86, -- 2069
				"interact:" .. kind, -- 2069
				e.tick, -- 2069
				e.seq, -- 2069
				{pan = self:panFromData(e)} -- 2069
			) -- 2069
		end -- 2069
		return -- 2071
	end -- 2071
	if name == "roomChange" then -- 2073
		self:playOnce( -- 2074
			key, -- 2074
			"sfx", -- 2074
			"assets/audio/ui/chapter_banner.wav", -- 2074
			0.62, -- 2074
			"ui:room_change", -- 2074
			e.tick, -- 2074
			e.seq -- 2074
		) -- 2074
		return -- 2075
	end -- 2075
	if name == "objectiveDone" or name == "segmentDone" then -- 2077
		self:playOnce( -- 2078
			key, -- 2078
			"sfx", -- 2078
			"assets/audio/ui/segment_clear.wav", -- 2078
			0.74, -- 2078
			"ui:" .. name, -- 2078
			e.tick, -- 2078
			e.seq -- 2078
		) -- 2078
		return -- 2079
	end -- 2079
	if name == "handHeld" then -- 2081
		self:playOnce( -- 2082
			key, -- 2082
			"sfx", -- 2082
			"assets/audio/gate/reunion_hold.wav", -- 2082
			0.9, -- 2082
			"gate:hand_held", -- 2082
			e.tick, -- 2082
			e.seq -- 2082
		) -- 2082
		return -- 2083
	end -- 2083
	if name == "handRelease" then -- 2085
		self:playOnce( -- 2086
			key, -- 2086
			"sfx", -- 2086
			"assets/audio/gate/reunion_release.wav", -- 2086
			0.7, -- 2086
			"gate:hand_release", -- 2086
			e.tick, -- 2086
			e.seq -- 2086
		) -- 2086
		return -- 2087
	end -- 2087
	if name == "carryStart" then -- 2089
		self:playOnce( -- 2090
			key, -- 2090
			"sfx", -- 2090
			"assets/audio/combat/carry_start.wav", -- 2090
			0.82, -- 2090
			"combat:carry_start", -- 2090
			e.tick, -- 2090
			e.seq -- 2090
		) -- 2090
		return -- 2091
	end -- 2091
	if name == "reloadOpen" then -- 2093
		self:playOnce( -- 2094
			key, -- 2094
			"sfx", -- 2094
			"assets/audio/combat/reload_open.wav", -- 2094
			0.8, -- 2094
			"reload:open", -- 2094
			e.tick, -- 2094
			e.seq -- 2094
		) -- 2094
		return -- 2095
	end -- 2095
	if name == "reloadNode" then -- 2097
		local nodeTag = type(e.data.node) == "number" and "" .. tostring(e.data.node) or "0" -- 2098
		local plen = type(e.data.pathLength) == "number" and math.max( -- 2099
			1, -- 2099
			math.min( -- 2099
				6, -- 2099
				math.floor(e.data.pathLength) -- 2099
			) -- 2099
		) or 1 -- 2099
		local nodePath = resolveExisting( -- 2100
			("assets/audio/combat/reload_node_" .. tostring(plen)) .. ".wav", -- 2100
			"assets/audio/combat/reload_node.wav" -- 2100
		) -- 2100
		self:playOnce( -- 2101
			key, -- 2101
			"sfx", -- 2101
			nodePath, -- 2101
			0.78, -- 2101
			"reload:node:" .. nodeTag, -- 2101
			e.tick, -- 2101
			e.seq -- 2101
		) -- 2101
		return -- 2102
	end -- 2102
	if name == "reloadInvalid" then -- 2104
		self:playOnce( -- 2105
			key, -- 2105
			"sfx", -- 2105
			"assets/audio/combat/reload_invalid.wav", -- 2105
			0.72, -- 2105
			"reload:invalid", -- 2105
			e.tick, -- 2105
			e.seq -- 2105
		) -- 2105
		return -- 2106
	end -- 2106
	if name == "reloadSolved" then -- 2108
		local eff = type(e.data.effect) == "string" and e.data.effect or "push" -- 2109
		self:playOnce( -- 2110
			key, -- 2110
			"sfx", -- 2110
			"assets/audio/combat/reload_solved.wav", -- 2110
			0.9, -- 2110
			"reload:solved:" .. eff, -- 2110
			e.tick, -- 2110
			e.seq -- 2110
		) -- 2110
		return -- 2111
	end -- 2111
	if name == "reloadTimeout" then -- 2113
		self:playOnce( -- 2114
			key, -- 2114
			"sfx", -- 2114
			"assets/audio/combat/reload_timeout.wav", -- 2114
			0.78, -- 2114
			"reload:timeout", -- 2114
			e.tick, -- 2114
			e.seq -- 2114
		) -- 2114
		return -- 2115
	end -- 2115
	if name == "reloadApplied" then -- 2117
		local eff = type(e.data.effect) == "string" and e.data.effect or "push" -- 2118
		local fxPath = eff == "echo" and "assets/audio/combat/reload_fx_echo.wav" or (eff == "light" and "assets/audio/combat/reload_fx_light.wav" or "assets/audio/combat/reload_fx_push.wav") -- 2119
		self:playOnce( -- 2122
			key, -- 2122
			"sfx", -- 2122
			fxPath, -- 2122
			0.84, -- 2122
			"reload:applied:" .. eff, -- 2122
			e.tick, -- 2122
			e.seq, -- 2122
			{pan = self:panFromData(e)} -- 2122
		) -- 2122
		return -- 2123
	end -- 2123
	if name == "artifactFound" then -- 2125
		self:playOnce( -- 2126
			key, -- 2126
			"sfx", -- 2126
			"assets/audio/museum/artifact_pickup.wav", -- 2126
			0.88, -- 2126
			"museum:artifact_found", -- 2126
			e.tick, -- 2126
			e.seq -- 2126
		) -- 2126
		return -- 2127
	end -- 2127
	if name == "museumStep" then -- 2129
		local step = type(e.data.step) == "string" and e.data.step or "" -- 2130
		local cnt = type(e.data.count) == "number" and e.data.count or 1 -- 2131
		if step == "cabinet" then -- 2132
			self:playOnce( -- 2133
				key, -- 2133
				"sfx", -- 2133
				"assets/audio/museum/weapon_holster.wav", -- 2133
				0.78, -- 2133
				"museum:step:cabinet", -- 2133
				e.tick, -- 2133
				e.seq -- 2133
			) -- 2133
		elseif step == "hall" then -- 2134
			self:playOnce( -- 2135
				key, -- 2135
				"sfx", -- 2135
				"assets/audio/museum/child_steps_echo.wav", -- 2135
				0.76, -- 2135
				"museum:step:hall", -- 2135
				e.tick, -- 2135
				e.seq -- 2135
			) -- 2135
		elseif step == "lamp" then -- 2136
			self:playOnce( -- 2137
				key, -- 2137
				"sfx", -- 2137
				"assets/audio/museum/lamp_turn.wav", -- 2137
				0.82, -- 2137
				"museum:step:lamp", -- 2137
				e.tick, -- 2137
				e.seq -- 2137
			) -- 2137
		elseif step == "knock" then -- 2138
			local knockPath = cnt >= 2 and "assets/audio/museum/knock_cabinet_second.wav" or "assets/audio/museum/knock_hall_first.wav" -- 2139
			self:playOnce( -- 2142
				key, -- 2142
				"sfx", -- 2142
				knockPath, -- 2142
				0.9, -- 2142
				"museum:step:knock:" .. tostring(cnt), -- 2142
				e.tick, -- 2142
				e.seq -- 2142
			) -- 2142
		end -- 2142
		return -- 2144
	end -- 2144
	if name == "museumDone" then -- 2146
		self:playOnce( -- 2147
			key, -- 2147
			"voice", -- 2147
			"assets/audio/museum/line_dawn.wav", -- 2147
			0.88, -- 2147
			"museum:done", -- 2147
			e.tick, -- 2147
			e.seq -- 2147
		) -- 2147
		return -- 2148
	end -- 2148
	if name == "storyBeat" then -- 2150
		local beat = type(e.data.beat) == "string" and e.data.beat or "" -- 2151
		local pan = self:panFromData(e) -- 2152
		if beat == "red_cart" then -- 2153
			self:playOnce( -- 2154
				key, -- 2154
				"sfx", -- 2154
				"assets/audio/child/cart_dock.wav", -- 2154
				0.84, -- 2154
				"story:red_cart", -- 2154
				e.tick, -- 2154
				e.seq, -- 2154
				{pan = pan} -- 2154
			) -- 2154
		elseif beat == "red_cart_memory" then -- 2155
			self:playOnce( -- 2156
				key, -- 2156
				"sfx", -- 2156
				"assets/audio/child/sewing_memory.wav", -- 2156
				0.86, -- 2156
				"story:red_cart_memory", -- 2156
				e.tick, -- 2156
				e.seq -- 2156
			) -- 2156
		elseif beat == "footstep_near" then -- 2157
			local pNear = resolveExisting("assets/audio/foley/step_scavenger_1.wav", "assets/audio/museum/hall_footstep.wav") -- 2158
			self:playOnce( -- 2159
				key, -- 2159
				"sfx", -- 2159
				pNear, -- 2159
				0.76, -- 2159
				"story:footstep_near", -- 2159
				e.tick, -- 2159
				e.seq, -- 2159
				{pan = pan} -- 2159
			) -- 2159
		elseif beat == "footstep_far" then -- 2160
			local pFar = resolveExisting("assets/audio/foley/step_scavenger_2.wav", "assets/audio/museum/hall_footstep.wav") -- 2161
			self:playOnce( -- 2162
				key, -- 2162
				"sfx", -- 2162
				pFar, -- 2162
				0.36, -- 2162
				"story:footstep_far", -- 2162
				e.tick, -- 2162
				e.seq, -- 2162
				{pan = pan} -- 2162
			) -- 2162
		elseif beat == "ditch" or beat == "path_burrow" then -- 2163
			self:playOnce( -- 2164
				key, -- 2164
				"sfx", -- 2164
				"assets/audio/child/twig_snap.wav", -- 2164
				0.76, -- 2164
				"story:" .. beat, -- 2164
				e.tick, -- 2164
				e.seq, -- 2164
				{pan = pan} -- 2164
			) -- 2164
		elseif beat == "path_ditch" then -- 2165
			self:playOnce( -- 2166
				key, -- 2166
				"sfx", -- 2166
				"assets/audio/child/dog_step.wav", -- 2166
				0.78, -- 2166
				"story:path_ditch", -- 2166
				e.tick, -- 2166
				e.seq, -- 2166
				{pan = pan} -- 2166
			) -- 2166
		elseif beat == "water_lantern" then -- 2167
			self:playOnce( -- 2168
				key, -- 2168
				"sfx", -- 2168
				"assets/audio/tower/lamp_move.wav", -- 2168
				0.74, -- 2168
				"story:water_lantern", -- 2168
				e.tick, -- 2168
				e.seq -- 2168
			) -- 2168
		elseif beat == "tower_door" then -- 2169
			self:playOnce( -- 2170
				key, -- 2170
				"sfx", -- 2170
				"assets/audio/tower/door_open.wav", -- 2170
				0.78, -- 2170
				"story:tower_door", -- 2170
				e.tick, -- 2170
				e.seq -- 2170
			) -- 2170
		elseif beat == "tower_threshold" then -- 2171
			local pStep = resolveExisting("assets/audio/foley/step_child_stone_1.wav", "assets/audio/museum/hall_footstep.wav") -- 2172
			self:playOnce( -- 2173
				key, -- 2173
				"sfx", -- 2173
				pStep, -- 2173
				0.68, -- 2173
				"story:tower_threshold", -- 2173
				e.tick, -- 2173
				e.seq -- 2173
			) -- 2173
		elseif beat == "tower_handover" then -- 2174
			self:playOnce( -- 2175
				key, -- 2175
				"sfx", -- 2175
				"assets/audio/tower/needle_case_place.wav", -- 2175
				0.86, -- 2175
				"story:tower_handover", -- 2175
				e.tick, -- 2175
				e.seq -- 2175
			) -- 2175
		elseif beat == "talent_picked" then -- 2176
			local pTal = resolveExisting("assets/audio/ui/talent_pick.wav", "assets/audio/combat/reload_solved.wav") -- 2177
			self:playOnce( -- 2178
				key, -- 2178
				"sfx", -- 2178
				pTal, -- 2178
				0.82, -- 2178
				"story:talent_picked", -- 2178
				e.tick, -- 2178
				e.seq -- 2178
			) -- 2178
		end -- 2178
	end -- 2178
end -- 1851
function AudioDirector.prototype.hasPlayed(self, dedupeKey) -- 2183
	return self.dedupeSet[dedupeKey] == true -- 2184
end -- 2183
function AudioDirector.prototype.getPlayLog(self) -- 2187
	return self.playLog -- 2188
end -- 2187
function AudioDirector.prototype.getLastEntry(self) -- 2191
	if #self.playLog == 0 then -- 2192
		return nil -- 2193
	end -- 2193
	return self.playLog[#self.playLog] -- 2195
end -- 2191
function AudioDirector.prototype.clearPlayLog(self) -- 2198
	self.playLog = {} -- 2199
end -- 2198
function AudioDirector.prototype.getTrackList(self) -- 2202
	return ALL_TRACKS -- 2203
end -- 2202
function AudioDirector.prototype.pruneStoppedSources(self) -- 2206
	local w = 0 -- 2207
	local i = 0 -- 2208
	do -- 2208
		i = 0 -- 2209
		while i < #self.activeSources do -- 2209
			local src = self.activeSources[i + 1] -- 2210
			if src.playing then -- 2211
				self.activeSources[w + 1] = src -- 2212
				w = w + 1 -- 2213
			else -- 2213
				src:removeFromParent(true) -- 2215
			end -- 2215
			i = i + 1 -- 2209
		end -- 2209
	end -- 2209
	__TS__ArraySetLength(self.activeSources, w) -- 2218
end -- 2206
function AudioDirector.prototype.pruneStoppedUiSources(self) -- 2221
	local w = 0 -- 2222
	local i = 0 -- 2223
	do -- 2223
		i = 0 -- 2224
		while i < #self.uiSources do -- 2224
			local src = self.uiSources[i + 1] -- 2225
			if src.playing then -- 2226
				self.uiSources[w + 1] = src -- 2227
				w = w + 1 -- 2228
			else -- 2228
				src:removeFromParent(true) -- 2230
			end -- 2230
			i = i + 1 -- 2224
		end -- 2224
	end -- 2224
	__TS__ArraySetLength(self.uiSources, w) -- 2233
end -- 2221
function AudioDirector.prototype.recordLog(self, entry) -- 2236
	local ____self_playLog_24 = self.playLog -- 2237
	____self_playLog_24[#____self_playLog_24 + 1] = entry -- 2237
	if #self.playLog > MAX_PLAY_LOG then -- 2238
		table.remove(self.playLog, 1) -- 2239
	end -- 2239
end -- 2236
return ____exports -- 2236
