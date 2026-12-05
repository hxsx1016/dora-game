-- [ts]: audio.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
local __TS__NumberToFixed = ____lualib.__TS__NumberToFixed -- 1
local __TS__Delete = ____lualib.__TS__Delete -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 23
local Audio = ____Dora.Audio -- 23
local AudioBus = ____Dora.AudioBus -- 23
local AudioSource = ____Dora.AudioSource -- 23
local Cache = ____Dora.Cache -- 23
local Content = ____Dora.Content -- 23
local Node = ____Dora.Node -- 23
local thread = ____Dora.thread -- 23
local ____afterimage_artifact = require("Script.watch.fe.renderer.afterimage_artifact") -- 27
local isArtifactWeaponId = ____afterimage_artifact.isArtifactWeaponId -- 27
local ALL_TRACKS = { -- 111
	"voice", -- 111
	"wind", -- 111
	"water", -- 111
	"ambience", -- 111
	"sfx" -- 111
} -- 111
local MAX_PLAY_LOG = 256 -- 112
local MAX_BGM_LOG = 64 -- 113
local VOL_EPS = 0.0015 -- 114
--- 切后台/失焦：总线淡出与淡入时长（秒）。硬切 setPauseAllCurrent 会在波形中途瞬断产生爆音。
local SUSPEND_FADE_OUT_SEC = 0.14 -- 116
local SUSPEND_FADE_IN_SEC = 0.2 -- 117
--- 慢时换弹等 worldPlaySpeed 变化的总线淡变时长（秒），避免换弹完成瞬间音高/相位硬跳。
local WORLD_SPEED_FADE_SEC = 0.12 -- 119
--- 单次 BGM 起播失败后的重试间隔（秒）与最大重试次数。
local BGM_RETRY_DELAY_SEC = 0.6 -- 121
local BGM_MAX_RETRY = 3 -- 122
--- 音频健康自检：连续多少帧「BGM 槽该响却不响」后强制恢复并写诊断日志。
local AUDIO_HEALTH_FRAMES = 90 -- 124
--- 运行时诊断日志（写在存档可写目录，Windows 便携包即 saves/ 下）。
local AUDIO_DIAG_FILE = "audio-diag.log" -- 126
local AUDIO_DIAG_MAX_LINES = 120 -- 127
--- 空村铁盆段内 X（与 village_undertable.ts VILLAGE_BASIN_OFFSET_X = 548 保持单一真源对齐）
local VILLAGE_BASIN_OFFSET_X = 548 -- 129
local VILLAGE_BASIN_HIT_RADIUS = 24 -- 130
local VILLAGE_SOFT_HIT_RADIUS = 34 -- 131
local UI_PREWARM_FILES = { -- 133
	"assets/audio/ui/menu_hover.ogg", -- 134
	"assets/audio/ui/menu_confirm.ogg", -- 135
	"assets/audio/ui/menu_back.ogg", -- 136
	"assets/audio/ui/game_start.ogg", -- 137
	"assets/audio/ui/pause_open.ogg", -- 138
	"assets/audio/ui/pause_close.ogg", -- 139
	"assets/audio/ui/setting_toggle.ogg", -- 140
	"assets/audio/ui/chapter_banner.ogg", -- 141
	"assets/audio/ui/talent_appear.ogg", -- 142
	"assets/audio/ui/talent_pick.ogg", -- 143
	"assets/audio/ui/segment_clear.ogg" -- 144
} -- 144
local VOICE_CUE_ROOT = "assets/audio/voice_cue/" -- 147
local SPEAKER_VOICE_CUES = { -- 148
	zhoushu = {VOICE_CUE_ROOT .. "zhoushu_1.ogg", VOICE_CUE_ROOT .. "zhoushu_2.ogg", VOICE_CUE_ROOT .. "zhoushu_3.ogg"}, -- 149
	xiaoman = {VOICE_CUE_ROOT .. "xiaoman_1.ogg", VOICE_CUE_ROOT .. "xiaoman_2.ogg", VOICE_CUE_ROOT .. "xiaoman_3.ogg"}, -- 154
	xiaoman_urgent = {VOICE_CUE_ROOT .. "xiaoman_urgent_1.ogg", VOICE_CUE_ROOT .. "xiaoman_urgent_2.ogg"}, -- 159
	raider = {VOICE_CUE_ROOT .. "raider_1.ogg", VOICE_CUE_ROOT .. "raider_2.ogg", VOICE_CUE_ROOT .. "raider_3.ogg"}, -- 163
	scavenger = {VOICE_CUE_ROOT .. "scavenger_1.ogg", VOICE_CUE_ROOT .. "scavenger_2.ogg", VOICE_CUE_ROOT .. "scavenger_3.ogg"}, -- 168
	guard = {VOICE_CUE_ROOT .. "guard_1.ogg", VOICE_CUE_ROOT .. "guard_2.ogg", VOICE_CUE_ROOT .. "guard_3.ogg"}, -- 173
	father = {VOICE_CUE_ROOT .. "father_1.ogg", VOICE_CUE_ROOT .. "father_2.ogg"}, -- 178
	mother = {VOICE_CUE_ROOT .. "mother_1.ogg", VOICE_CUE_ROOT .. "mother_2.ogg"}, -- 182
	narrator = {VOICE_CUE_ROOT .. "narrator_1.ogg", VOICE_CUE_ROOT .. "narrator_2.ogg"} -- 186
} -- 186
local function clamp01(v) -- 192
	return math.max( -- 193
		0, -- 193
		math.min(1, v) -- 193
	) -- 193
end -- 192
local function clampPan(v) -- 196
	return math.max( -- 197
		-0.85, -- 197
		math.min(0.85, v) -- 197
	) -- 197
end -- 196
--- Dora SSR Lua 运行时中，AudioBus / AudioSource 为带 __call 元表的可调用表（type 为 "table" 而非 "function"）。
-- 统一以 isCallableCtor 判定，避免音轨总线与循环声源在实机下退化失效。
local function isCallableCtor(ctor) -- 204
	return ctor ~= nil and (type(ctor) == "function" or type(ctor) == "table") -- 205
end -- 204
local function safeCreateBus() -- 208
	if not isCallableCtor(AudioBus) then -- 209
		return nil -- 210
	end -- 210
	do -- 210
		local function ____catch() -- 210
			return true, nil -- 215
		end -- 215
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 215
			return true, AudioBus() -- 213
		end) -- 213
		if not ____try then -- 213
			____hasReturned, ____returnValue = ____catch() -- 213
		end -- 213
		if ____hasReturned then -- 213
			return ____returnValue -- 212
		end -- 212
	end -- 212
end -- 208
local function safeCreateSource(path, autoRemove, bus) -- 219
	if not isCallableCtor(AudioSource) then -- 224
		return nil -- 225
	end -- 225
	do -- 225
		local function ____catch() -- 225
			return true, nil -- 230
		end -- 230
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 230
			return true, AudioSource(path, autoRemove, bus) -- 228
		end) -- 228
		if not ____try then -- 228
			____hasReturned, ____returnValue = ____catch() -- 228
		end -- 228
		if ____hasReturned then -- 228
			return ____returnValue -- 227
		end -- 227
	end -- 227
end -- 219
local function safeAudioPlay(path, loop) -- 234
	if type(Audio) == "nil" or type(Audio.play) ~= "function" then -- 235
		return 0 -- 236
	end -- 236
	do -- 236
		local function ____catch() -- 236
			return true, 0 -- 241
		end -- 241
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 241
			return true, Audio:play(path, loop) -- 239
		end) -- 239
		if not ____try then -- 239
			____hasReturned, ____returnValue = ____catch() -- 239
		end -- 239
		if ____hasReturned then -- 239
			return ____returnValue -- 238
		end -- 238
	end -- 238
end -- 234
local function safePlayBackground(src) -- 245
	do -- 245
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 245
			if type(src.playBackground) == "function" then -- 247
				return true, src:playBackground() -- 248
			end -- 248
		end) -- 248
		if ____try and ____hasReturned then -- 248
			return ____returnValue -- 246
		end -- 246
	end -- 246
	do -- 246
		local function ____catch() -- 246
			return true, false -- 256
		end -- 256
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 256
			return true, src:play() -- 254
		end) -- 254
		if not ____try then -- 254
			____hasReturned, ____returnValue = ____catch() -- 254
		end -- 254
		if ____hasReturned then -- 254
			return ____returnValue -- 253
		end -- 253
	end -- 253
end -- 245
local function safeSetLowpass(bus, active, cutoffHz, fadeSec, alreadyAttached) -- 260
	if bus == nil then -- 267
		return alreadyAttached -- 268
	end -- 268
	do -- 268
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 268
			if active then -- 271
				if not alreadyAttached then -- 272
					bus:setFilter(0, "BiquadResonant") -- 273
					bus:setFilterParameter(0, 1, 0) -- 274
					bus:setFilterParameter(0, 2, 7900) -- 275
					bus:setFilterParameter(0, 3, 1.15) -- 276
					bus:setFilterParameter(0, 0, 0) -- 277
				end -- 277
				bus:fadeFilterParameter( -- 279
					0, -- 279
					0, -- 279
					1, -- 279
					math.max(0.02, fadeSec) -- 279
				) -- 279
				bus:fadeFilterParameter( -- 280
					0, -- 280
					2, -- 280
					cutoffHz, -- 280
					math.max(0.02, fadeSec) -- 280
				) -- 280
				return true, true -- 281
			elseif alreadyAttached then -- 282
				bus:fadeFilterParameter( -- 283
					0, -- 283
					2, -- 283
					7900, -- 283
					math.max(0.02, fadeSec) -- 283
				) -- 283
				bus:fadeFilterParameter( -- 284
					0, -- 284
					0, -- 284
					0, -- 284
					math.max(0.02, fadeSec) -- 284
				) -- 284
			end -- 284
		end) -- 284
		if ____try and ____hasReturned then -- 284
			return ____returnValue -- 270
		end -- 270
	end -- 270
	return alreadyAttached -- 289
end -- 260
local function resolveExisting(preferred, fallback) -- 292
	if preferred ~= "" and Content:exist(preferred) then -- 293
		return preferred -- 294
	end -- 294
	return fallback -- 296
end -- 292
____exports.AudioDirector = __TS__Class() -- 299
local AudioDirector = ____exports.AudioDirector -- 299
AudioDirector.name = "AudioDirector" -- 299
function AudioDirector.prototype.____constructor(self) -- 379
	self.lastAppliedBgmBusGain = -1 -- 308
	self.lastAppliedUiBusGain = -1 -- 309
	self.bgmVolume = 1 -- 310
	self.bgmMuted = false -- 311
	self.userMasterVol = 1 -- 314
	self.userBgmVol = 0.8 -- 315
	self.userSfxVol = 0.9 -- 316
	self.userVoiceVol = 1 -- 317
	self.activeSources = {} -- 320
	self.activeHandlers = {} -- 321
	self.uiSources = {} -- 322
	self.uiHandlers = {} -- 323
	self.activeLoops = {} -- 324
	self.sceneAmbSlots = {} -- 325
	self.bgmFadeTimer = 0 -- 331
	self.bgmFadeDuration = 0 -- 332
	self.bgmTargetDuck = 1 -- 335
	self.bgmDuckGain = 1 -- 336
	self.bgmVoiceDuckHold = 0 -- 337
	self.bgmVoiceDuckFloor = 0.48 -- 338
	self.bgmManualDuck = 1 -- 339
	self.bgmPauseGain = 1 -- 340
	self.bgmMenuSubGain = 1 -- 341
	self.bgmMuffled = false -- 342
	self.menuSubMuffled = false -- 343
	self.spaceMuffled = false -- 344
	self.bgmFilterMode = "none" -- 345
	self.envFilterMode = "none" -- 346
	self.bgmFilterAttached = false -- 347
	self.windFilterAttached = false -- 348
	self.ambFilterAttached = false -- 349
	self.waterFilterAttached = false -- 350
	self.bgmLog = {} -- 351
	self.dedupeSet = {} -- 353
	self.playLog = {} -- 354
	self.uiCooldowns = {} -- 355
	self.foleyCooldowns = {} -- 356
	self.variantLastIdx = {} -- 357
	self.clockSec = 0 -- 358
	self.jitterSeq = 0 -- 359
	self.dialogueCueCount = 0 -- 360
	self.lastDialogueCueSpeaker = "" -- 361
	self.camCenterX = 0 -- 362
	self.camSpanX = 1000 -- 363
	self.paused = false -- 364
	self.appSuspended = false -- 365
	self.worldPlaySpeed = 1 -- 366
	self.suspendGain = 1 -- 369
	self.suspendTarget = 1 -- 370
	self.suspendPausePending = false -- 371
	self.retiringBgm = {} -- 373
	self.healthStallFrames = 0 -- 374
	self.diagLines = {} -- 375
	self.diagDirty = false -- 376
	self.lastDiagFlushSec = -99 -- 377
	self.buses = { -- 380
		voice = safeCreateBus(), -- 381
		wind = safeCreateBus(), -- 382
		water = safeCreateBus(), -- 383
		ambience = safeCreateBus(), -- 384
		sfx = safeCreateBus() -- 385
	} -- 385
	self.bgmBus = safeCreateBus() -- 387
	self.uiBus = safeCreateBus() -- 388
	self.trackVolumes = { -- 389
		voice = 1, -- 390
		wind = 1, -- 391
		water = 1, -- 392
		ambience = 1, -- 393
		sfx = 1 -- 394
	} -- 394
	self.trackMuted = { -- 396
		voice = false, -- 397
		wind = false, -- 398
		water = false, -- 399
		ambience = false, -- 400
		sfx = false -- 401
	} -- 401
	self.lastAppliedTrackGain = { -- 403
		voice = -1, -- 404
		wind = -1, -- 405
		water = -1, -- 406
		ambience = -1, -- 407
		sfx = -1 -- 408
	} -- 408
	self:syncAllBusGains() -- 410
end -- 379
function AudioDirector.prototype.attachHost(self, parent) -- 414
	if self.hostNode ~= nil then -- 415
		return -- 416
	end -- 416
	local n = Node() -- 418
	n.order = -1 -- 419
	n:addTo(parent) -- 420
	self.hostNode = n -- 421
end -- 414
function AudioDirector.prototype.prewarmUiAudio(self) -- 425
	local list = {} -- 426
	local i = 0 -- 427
	do -- 427
		i = 0 -- 428
		while i < #UI_PREWARM_FILES do -- 428
			local p = UI_PREWARM_FILES[i + 1] -- 429
			if Content:exist(p) then -- 430
				list[#list + 1] = p -- 431
			end -- 431
			i = i + 1 -- 428
		end -- 428
	end -- 428
	if #list == 0 then -- 434
		return -- 435
	end -- 435
	if type(thread) == "function" and type(Cache) ~= "nil" and type(Cache.loadAsync) == "function" then -- 437
		do -- 437
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 437
				thread(function() -- 439
					Cache:loadAsync(list) -- 440
					return true -- 441
				end) -- 439
				return true -- 443
			end) -- 443
			if ____try and ____hasReturned then -- 443
				return ____returnValue -- 438
			end -- 438
		end -- 438
	end -- 438
	if type(Cache) ~= "nil" and type(Cache.load) == "function" then -- 448
		do -- 448
			i = 0 -- 449
			while i < #list do -- 449
				do -- 449
					pcall(function() -- 449
						Cache:load(list[i + 1]) -- 451
					end) -- 451
				end -- 451
				i = i + 1 -- 449
			end -- 449
		end -- 449
	end -- 449
end -- 425
function AudioDirector.prototype.setCameraRef(self, centerX, worldSpanX) -- 460
	self.camCenterX = centerX -- 461
	self.camSpanX = math.max(240, worldSpanX) -- 462
end -- 460
function AudioDirector.prototype.panForWorldX(self, worldX) -- 466
	return clampPan((worldX - self.camCenterX) / (self.camSpanX * 0.48)) -- 467
end -- 466
function AudioDirector.prototype.pickVariant(self, poolKey, candidates) -- 471
	if #candidates == 0 then -- 472
		return "" -- 473
	end -- 473
	if #candidates == 1 then -- 475
		return candidates[1] -- 476
	end -- 476
	local prev = self.variantLastIdx[poolKey] or -1 -- 478
	self.jitterSeq = (self.jitterSeq + 1) % 97 -- 479
	local idx = (prev + 1 + self.jitterSeq % (#candidates - 1)) % #candidates -- 480
	if idx == prev then -- 481
		idx = (prev + 1) % #candidates -- 482
	end -- 482
	self.variantLastIdx[poolKey] = idx -- 484
	return candidates[idx + 1] -- 485
end -- 471
function AudioDirector.prototype.applyUserVolumes(self, s) -- 489
	self.userMasterVol = clamp01(s.masterVol) -- 490
	self.userBgmVol = clamp01(s.bgmVol) -- 491
	self.userSfxVol = clamp01(s.sfxVol) -- 492
	self.userVoiceVol = clamp01(s.voiceVol) -- 493
	self:syncAllBusGains() -- 494
end -- 489
function AudioDirector.prototype.getUserVolumes(self) -- 497
	return {masterVol = self.userMasterVol, bgmVol = self.userBgmVol, sfxVol = self.userSfxVol, voiceVol = self.userVoiceVol} -- 498
end -- 497
function AudioDirector.prototype.isPaused(self) -- 506
	return self.paused -- 507
end -- 506
function AudioDirector.prototype.isAppSuspended(self) -- 510
	return self.appSuspended -- 511
end -- 510
function AudioDirector.prototype.getTrackVolume(self, track) -- 514
	return self.trackVolumes[track] -- 515
end -- 514
function AudioDirector.prototype.setTrackVolume(self, track, volume) -- 518
	local clamped = clamp01(volume) -- 519
	if math.abs(self.trackVolumes[track] - clamped) < VOL_EPS then -- 520
		return -- 521
	end -- 521
	self.trackVolumes[track] = clamped -- 523
	self:syncBusGain(track) -- 524
end -- 518
function AudioDirector.prototype.getBgmVolume(self) -- 527
	return self.bgmVolume -- 528
end -- 527
function AudioDirector.prototype.setBgmVolume(self, volume) -- 531
	local clamped = clamp01(volume) -- 532
	if math.abs(self.bgmVolume - clamped) < VOL_EPS then -- 533
		return -- 534
	end -- 534
	self.bgmVolume = clamped -- 536
	self:syncBgmBusGain() -- 537
end -- 531
function AudioDirector.prototype.isTrackMuted(self, track) -- 540
	return self.trackMuted[track] -- 541
end -- 540
function AudioDirector.prototype.setTrackMuted(self, track, muted) -- 544
	if self.trackMuted[track] == muted then -- 545
		return -- 546
	end -- 546
	self.trackMuted[track] = muted -- 548
	self:syncBusGain(track) -- 549
	if track == "sfx" then -- 550
		self:syncUiBusGain() -- 551
	end -- 551
end -- 544
function AudioDirector.prototype.isAllMuted(self) -- 556
	local i = 0 -- 557
	do -- 557
		i = 0 -- 558
		while i < #ALL_TRACKS do -- 558
			if not self.trackMuted[ALL_TRACKS[i + 1]] then -- 559
				return false -- 560
			end -- 560
			i = i + 1 -- 558
		end -- 558
	end -- 558
	return true -- 563
end -- 556
function AudioDirector.prototype.setAllMuted(self, muted) -- 567
	local i = 0 -- 568
	do -- 568
		i = 0 -- 569
		while i < #ALL_TRACKS do -- 569
			self.trackMuted[ALL_TRACKS[i + 1]] = muted -- 570
			self:syncBusGain(ALL_TRACKS[i + 1]) -- 571
			i = i + 1 -- 569
		end -- 569
	end -- 569
	self.bgmMuted = muted -- 573
	self:syncBgmBusGain() -- 574
	self:syncUiBusGain() -- 575
end -- 567
function AudioDirector.prototype.toggleAllMuted(self) -- 579
	local next = not self:isAllMuted() -- 580
	self:setAllMuted(next) -- 581
	return next -- 582
end -- 579
function AudioDirector.prototype.unlockAndResyncAfterGesture(self) -- 590
	self:prewarmUiAudio() -- 591
	self:syncAllBusGains() -- 592
	if self.appSuspended then -- 593
		return -- 594
	end -- 594
	self:resyncLoopMap(self.activeLoops) -- 596
	self:resyncLoopMap(self.sceneAmbSlots) -- 597
	if self.menuAmbSlot ~= nil then -- 598
		self:resyncSingleLoop(self.menuAmbSlot) -- 599
	end -- 599
	if self.bgmCurrent ~= nil then -- 601
		local slot = self.bgmCurrent -- 602
		local stillPlaying = slot.source ~= nil and slot.source.playing -- 603
		if not stillPlaying and slot.handler == nil and slot.path ~= "" and Content:exist(slot.path) then -- 604
			self:startBgmSlotSource(slot) -- 605
		else -- 605
			self:applyBgmSlotGain(slot) -- 607
		end -- 607
	end -- 607
	if self.bgmLayer ~= nil and self.bgmLayer.targetMix > 0.01 then -- 610
		local layer = self.bgmLayer -- 611
		local stillPlaying = layer.source ~= nil and layer.source.playing -- 612
		if not stillPlaying and layer.handler == nil and layer.path ~= "" and Content:exist(layer.path) then -- 613
			self:startBgmLayerSource(layer) -- 614
		else -- 614
			self:applyBgmLayerGain(layer) -- 616
		end -- 616
	end -- 616
end -- 590
function AudioDirector.prototype.resyncLoopMap(self, map) -- 621
	for loopId in pairs(map) do -- 622
		self:resyncSingleLoop(map[loopId]) -- 623
	end -- 623
end -- 621
function AudioDirector.prototype.resyncSingleLoop(self, entry) -- 627
	local bus = self.buses[entry.track] -- 628
	local trackGain = self:effectiveTrackGain(entry.track) -- 629
	local targetVol = bus ~= nil and entry.volume or entry.volume * trackGain -- 630
	local stillPlaying = entry.source ~= nil and entry.source.playing -- 631
	if stillPlaying or entry.handler ~= nil then -- 632
		if entry.source ~= nil and math.abs(entry.lastAppliedVol - targetVol) >= VOL_EPS then -- 633
			entry.source.volume = targetVol -- 634
			entry.lastAppliedVol = targetVol -- 635
		end -- 635
		return -- 637
	end -- 637
	if entry.path ~= "" and Content:exist(entry.path) then -- 639
		local created = safeCreateSource(entry.path, false, bus) -- 640
		if created ~= nil then -- 641
			created.looping = true -- 642
			created.volume = targetVol -- 643
			if self.hostNode ~= nil then -- 644
				created:addTo(self.hostNode) -- 645
			end -- 645
			if created:play() then -- 647
				entry.source = created -- 648
				entry.lastAppliedVol = targetVol -- 649
			else -- 649
				created:removeFromParent(true) -- 651
			end -- 651
		else -- 651
			local h = safeAudioPlay(entry.path, true) -- 654
			if h > 0 then -- 655
				entry.handler = h -- 656
			end -- 656
		end -- 656
	end -- 656
end -- 627
function AudioDirector.prototype.setWorldPlaySpeed(self, speed) -- 663
	local next = speed == speed and math.max( -- 665
		0.25, -- 665
		math.min(2, speed) -- 665
	) or 1 -- 665
	local wantMuffle = next < 0.85 -- 666
	if wantMuffle ~= self.bgmMuffled then -- 667
		self.bgmMuffled = wantMuffle -- 668
		self:refreshBgmFilter() -- 669
	end -- 669
	if math.abs(next - self.worldPlaySpeed) < 0.001 then -- 671
		return -- 672
	end -- 672
	self.worldPlaySpeed = next -- 674
	local worldTracks = {"wind", "water", "ambience", "sfx"} -- 678
	local i = 0 -- 679
	do -- 679
		i = 0 -- 680
		while i < #worldTracks do -- 680
			do -- 680
				local bus = self.buses[worldTracks[i + 1]] -- 681
				if bus == nil then -- 682
					goto __continue99 -- 683
				end -- 683
				do -- 683
					pcall(function() -- 683
						if type(bus.fadePlaySpeed) == "function" then -- 686
							bus:fadePlaySpeed(WORLD_SPEED_FADE_SEC, next) -- 687
						else -- 687
							bus.playSpeed = next -- 689
						end -- 689
					end) -- 689
				end -- 689
			end -- 689
			::__continue99:: -- 689
			i = i + 1 -- 680
		end -- 680
	end -- 680
end -- 663
function AudioDirector.prototype.setSpaceMuffled(self, muffled) -- 698
	if self.spaceMuffled == muffled then -- 699
		return -- 700
	end -- 700
	self.spaceMuffled = muffled -- 702
	self:refreshEnvFilter() -- 703
end -- 698
function AudioDirector.prototype.setMenuSubscreenMuffled(self, muffled) -- 707
	if self.menuSubMuffled == muffled then -- 708
		return -- 709
	end -- 709
	self.menuSubMuffled = muffled -- 711
	self:refreshBgmFilter() -- 712
end -- 707
function AudioDirector.prototype.refreshBgmFilter(self) -- 715
	local nextMode = "none" -- 716
	if self.bgmMuffled then -- 717
		nextMode = "slowmo" -- 718
	elseif self.paused then -- 719
		nextMode = "pause" -- 720
	elseif self.menuSubMuffled then -- 721
		nextMode = "menusub" -- 722
	end -- 722
	if nextMode == self.bgmFilterMode then -- 724
		return -- 725
	end -- 725
	self.bgmFilterMode = nextMode -- 727
	if nextMode == "slowmo" then -- 728
		self.bgmFilterAttached = safeSetLowpass( -- 729
			self.bgmBus, -- 729
			true, -- 729
			950, -- 729
			0.18, -- 729
			self.bgmFilterAttached -- 729
		) -- 729
	elseif nextMode == "pause" then -- 730
		self.bgmFilterAttached = safeSetLowpass( -- 731
			self.bgmBus, -- 731
			true, -- 731
			1350, -- 731
			0.22, -- 731
			self.bgmFilterAttached -- 731
		) -- 731
	elseif nextMode == "menusub" then -- 732
		self.bgmFilterAttached = safeSetLowpass( -- 733
			self.bgmBus, -- 733
			true, -- 733
			3600, -- 733
			0.25, -- 733
			self.bgmFilterAttached -- 733
		) -- 733
	else -- 733
		self.bgmFilterAttached = safeSetLowpass( -- 735
			self.bgmBus, -- 735
			false, -- 735
			7900, -- 735
			0.25, -- 735
			self.bgmFilterAttached -- 735
		) -- 735
	end -- 735
end -- 715
function AudioDirector.prototype.refreshEnvFilter(self) -- 739
	local nextMode = "none" -- 740
	if self.paused then -- 741
		nextMode = "pause" -- 742
	elseif self.spaceMuffled then -- 743
		nextMode = "space" -- 744
	end -- 744
	if nextMode == self.envFilterMode then -- 746
		return -- 747
	end -- 747
	self.envFilterMode = nextMode -- 749
	if nextMode == "pause" then -- 750
		self.windFilterAttached = safeSetLowpass( -- 751
			self.buses.wind, -- 751
			true, -- 751
			900, -- 751
			0.22, -- 751
			self.windFilterAttached -- 751
		) -- 751
		self.ambFilterAttached = safeSetLowpass( -- 752
			self.buses.ambience, -- 752
			true, -- 752
			1100, -- 752
			0.22, -- 752
			self.ambFilterAttached -- 752
		) -- 752
		self.waterFilterAttached = safeSetLowpass( -- 753
			self.buses.water, -- 753
			true, -- 753
			1000, -- 753
			0.22, -- 753
			self.waterFilterAttached -- 753
		) -- 753
	elseif nextMode == "space" then -- 754
		self.windFilterAttached = safeSetLowpass( -- 755
			self.buses.wind, -- 755
			true, -- 755
			1100, -- 755
			0.25, -- 755
			self.windFilterAttached -- 755
		) -- 755
		self.ambFilterAttached = safeSetLowpass( -- 756
			self.buses.ambience, -- 756
			true, -- 756
			1450, -- 756
			0.25, -- 756
			self.ambFilterAttached -- 756
		) -- 756
		self.waterFilterAttached = safeSetLowpass( -- 757
			self.buses.water, -- 757
			false, -- 757
			7900, -- 757
			0.25, -- 757
			self.waterFilterAttached -- 757
		) -- 757
	else -- 757
		self.windFilterAttached = safeSetLowpass( -- 759
			self.buses.wind, -- 759
			false, -- 759
			7900, -- 759
			0.25, -- 759
			self.windFilterAttached -- 759
		) -- 759
		self.ambFilterAttached = safeSetLowpass( -- 760
			self.buses.ambience, -- 760
			false, -- 760
			7900, -- 760
			0.25, -- 760
			self.ambFilterAttached -- 760
		) -- 760
		self.waterFilterAttached = safeSetLowpass( -- 761
			self.buses.water, -- 761
			false, -- 761
			7900, -- 761
			0.25, -- 761
			self.waterFilterAttached -- 761
		) -- 761
	end -- 761
end -- 739
function AudioDirector.prototype.effectiveTrackGain(self, track) -- 765
	if self.trackMuted[track] then -- 766
		return 0 -- 767
	end -- 767
	local userCat = track == "voice" and self.userVoiceVol or self.userSfxVol -- 769
	local pauseScale = 1 -- 770
	if self.paused then -- 771
		if track == "sfx" or track == "voice" then -- 772
			pauseScale = 0 -- 773
		else -- 773
			pauseScale = 0.28 -- 776
		end -- 776
	end -- 776
	return clamp01(self.trackVolumes[track] * self.userMasterVol * userCat * pauseScale * self.suspendGain) -- 779
end -- 765
function AudioDirector.prototype.effectiveUiGain(self) -- 782
	if self:isAllMuted() or self.trackMuted.sfx then -- 783
		return 0 -- 784
	end -- 784
	return clamp01(self.userMasterVol * self.userSfxVol * self.suspendGain) -- 786
end -- 782
function AudioDirector.prototype.effectiveBgmGain(self) -- 789
	if self.bgmMuted then -- 790
		return 0 -- 791
	end -- 791
	return clamp01(self.bgmVolume * self.bgmDuckGain * self.bgmPauseGain * self.bgmMenuSubGain * self.userMasterVol * self.userBgmVol * self.suspendGain) -- 793
end -- 789
function AudioDirector.prototype.syncBusGain(self, track) -- 804
	local bus = self.buses[track] -- 805
	local gain = self:effectiveTrackGain(track) -- 806
	if bus ~= nil then -- 807
		if math.abs(self.lastAppliedTrackGain[track] - gain) >= VOL_EPS then -- 808
			bus.volume = gain -- 809
			self.lastAppliedTrackGain[track] = gain -- 810
		end -- 810
		return -- 812
	end -- 812
	self.lastAppliedTrackGain[track] = gain -- 814
	for id in pairs(self.activeLoops) do -- 816
		local e = self.activeLoops[id] -- 817
		if e.track == track and e.source ~= nil then -- 818
			local v = e.volume * gain -- 819
			if math.abs(e.lastAppliedVol - v) >= VOL_EPS then -- 820
				e.source.volume = v -- 821
				e.lastAppliedVol = v -- 822
			end -- 822
		end -- 822
	end -- 822
	for id in pairs(self.sceneAmbSlots) do -- 826
		local e = self.sceneAmbSlots[id] -- 827
		if e.track == track and e.source ~= nil then -- 828
			local v = e.volume * gain -- 829
			if math.abs(e.lastAppliedVol - v) >= VOL_EPS then -- 830
				e.source.volume = v -- 831
				e.lastAppliedVol = v -- 832
			end -- 832
		end -- 832
	end -- 832
	if self.menuAmbSlot ~= nil and self.menuAmbSlot.track == track and self.menuAmbSlot.source ~= nil then -- 836
		local v = self.menuAmbSlot.volume * gain -- 837
		if math.abs(self.menuAmbSlot.lastAppliedVol - v) >= VOL_EPS then -- 838
			self.menuAmbSlot.source.volume = v -- 839
			self.menuAmbSlot.lastAppliedVol = v -- 840
		end -- 840
	end -- 840
end -- 804
function AudioDirector.prototype.syncUiBusGain(self) -- 845
	local gain = self:effectiveUiGain() -- 846
	if self.uiBus ~= nil and math.abs(self.lastAppliedUiBusGain - gain) >= VOL_EPS then -- 847
		self.uiBus.volume = gain -- 848
		self.lastAppliedUiBusGain = gain -- 849
	end -- 849
end -- 845
function AudioDirector.prototype.syncBgmBusGain(self) -- 853
	local gain = self:effectiveBgmGain() -- 854
	if self.bgmBus ~= nil then -- 855
		if math.abs(self.lastAppliedBgmBusGain - gain) >= VOL_EPS then -- 856
			self.bgmBus.volume = gain -- 857
			self.lastAppliedBgmBusGain = gain -- 858
		end -- 858
	else -- 858
		self.lastAppliedBgmBusGain = gain -- 861
		if self.bgmCurrent ~= nil then -- 862
			self:applyBgmSlotGain(self.bgmCurrent) -- 863
		end -- 863
		if self.bgmFading ~= nil then -- 865
			self:applyBgmSlotGain(self.bgmFading) -- 866
		end -- 866
		if self.bgmLayer ~= nil then -- 868
			self:applyBgmLayerGain(self.bgmLayer) -- 869
		end -- 869
	end -- 869
end -- 853
function AudioDirector.prototype.syncAllBusGains(self) -- 874
	local i = 0 -- 875
	do -- 875
		i = 0 -- 876
		while i < #ALL_TRACKS do -- 876
			self:syncBusGain(ALL_TRACKS[i + 1]) -- 877
			i = i + 1 -- 876
		end -- 876
	end -- 876
	self:syncBgmBusGain() -- 879
	self:syncUiBusGain() -- 880
end -- 874
function AudioDirector.prototype.applyBgmSlotGain(self, slot) -- 883
	if slot.source == nil then -- 884
		return -- 885
	end -- 885
	local cueVol = clamp01(slot.baseVolume * slot.currentFade) -- 887
	local target = self.bgmBus ~= nil and cueVol or cueVol * self:effectiveBgmGain() -- 888
	if math.abs(slot.lastAppliedVol - target) >= VOL_EPS then -- 889
		slot.source.volume = target -- 890
		slot.lastAppliedVol = target -- 891
	end -- 891
end -- 883
function AudioDirector.prototype.applyBgmLayerGain(self, layer) -- 895
	if layer.source == nil then -- 896
		return -- 897
	end -- 897
	local cueVol = clamp01(layer.baseVolume * layer.currentMix) -- 899
	local target = self.bgmBus ~= nil and cueVol or cueVol * self:effectiveBgmGain() -- 900
	if math.abs(layer.lastAppliedVol - target) >= VOL_EPS then -- 901
		layer.source.volume = target -- 902
		layer.lastAppliedVol = target -- 903
	end -- 903
end -- 895
function AudioDirector.prototype.startBgmSlotSource(self, slot) -- 907
	if slot.path == "" or not Content:exist(slot.path) then -- 908
		return false -- 909
	end -- 909
	local src = safeCreateSource(slot.path, false, self.bgmBus) -- 911
	if src ~= nil then -- 912
		src.looping = slot.looping -- 913
		if slot.looping and slot.loopPoint > 0.01 then -- 914
			do -- 914
				pcall(function() -- 914
					src:setLoopPoint(slot.loopPoint) -- 916
				end) -- 916
			end -- 916
		end -- 916
		do -- 916
			pcall(function() -- 916
				src:setProtected(true) -- 922
			end) -- 922
		end -- 922
		slot.source = src -- 926
		local initFade = math.max(0.001, slot.currentFade) -- 928
		local initCue = clamp01(slot.baseVolume * initFade) -- 929
		local initVol = self.bgmBus ~= nil and initCue or initCue * self:effectiveBgmGain() -- 930
		src.volume = math.max(0.001, initVol) -- 931
		slot.lastAppliedVol = src.volume -- 932
		if self.hostNode ~= nil then -- 933
			src:addTo(self.hostNode) -- 934
		end -- 934
		local ok = safePlayBackground(src) -- 936
		if ok then -- 937
			return true -- 938
		end -- 938
		src:removeFromParent(true) -- 940
		slot.source = nil -- 941
	end -- 941
	local h = safeAudioPlay(slot.path, slot.looping) -- 943
	if h > 0 then -- 944
		slot.handler = h -- 945
		return true -- 946
	end -- 946
	return false -- 948
end -- 907
function AudioDirector.prototype.startBgmLayerSource(self, layer) -- 951
	if layer.path == "" or not Content:exist(layer.path) then -- 952
		return false -- 953
	end -- 953
	local src = safeCreateSource(layer.path, false, self.bgmBus) -- 955
	if src ~= nil then -- 956
		src.looping = true -- 957
		do -- 957
			pcall(function() -- 957
				src:setProtected(true) -- 959
			end) -- 959
		end -- 959
		layer.source = src -- 963
		src.volume = 0.001 -- 964
		layer.lastAppliedVol = 0.001 -- 965
		if self.hostNode ~= nil then -- 966
			src:addTo(self.hostNode) -- 967
		end -- 967
		local ok = safePlayBackground(src) -- 969
		if ok then -- 970
			return true -- 971
		end -- 971
		src:removeFromParent(true) -- 973
		layer.source = nil -- 974
	end -- 974
	return false -- 976
end -- 951
function AudioDirector.prototype.disposeBgmSlot(self, slot, fadeSec) -- 979
	if fadeSec == nil then -- 979
		fadeSec = 0 -- 979
	end -- 979
	if slot == nil then -- 980
		return -- 981
	end -- 981
	if slot.source ~= nil then -- 983
		do -- 983
			pcall(function() -- 983
				slot.source:stop(fadeSec) -- 985
			end) -- 985
		end -- 985
		slot.source:removeFromParent(true) -- 989
		slot.source = nil -- 990
	end -- 990
	if slot.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 992
		Audio:stop(slot.handler) -- 993
		slot.handler = nil -- 994
	end -- 994
end -- 979
function AudioDirector.prototype.retireBgmSlot(self, slot, fadeSec) -- 1002
	if slot == nil then -- 1003
		return -- 1004
	end -- 1004
	local fade = math.max(0.03, fadeSec) -- 1006
	if slot.source ~= nil then -- 1007
		do -- 1007
			pcall(function() -- 1007
				slot.source:stop(fade) -- 1009
			end) -- 1009
		end -- 1009
		local ____self_retiringBgm_0 = self.retiringBgm -- 1013
		____self_retiringBgm_0[#____self_retiringBgm_0 + 1] = {source = slot.source, handler = nil, removeAt = self.clockSec + fade + 0.15} -- 1013
		slot.source = nil -- 1014
	end -- 1014
	if slot.handler ~= nil then -- 1016
		local ____self_retiringBgm_1 = self.retiringBgm -- 1017
		____self_retiringBgm_1[#____self_retiringBgm_1 + 1] = {source = nil, handler = slot.handler, removeAt = self.clockSec + fade + 0.15} -- 1017
		slot.handler = nil -- 1018
	end -- 1018
end -- 1002
function AudioDirector.prototype.sweepRetiringBgm(self) -- 1022
	if #self.retiringBgm == 0 then -- 1023
		return -- 1024
	end -- 1024
	local w = 0 -- 1026
	do -- 1026
		local i = 0 -- 1027
		while i < #self.retiringBgm do -- 1027
			do -- 1027
				local r = self.retiringBgm[i + 1] -- 1028
				if self.clockSec < r.removeAt then -- 1029
					self.retiringBgm[w + 1] = r -- 1030
					w = w + 1 -- 1031
					goto __continue192 -- 1032
				end -- 1032
				if r.source ~= nil then -- 1034
					do -- 1034
						pcall(function() -- 1034
							r.source:removeFromParent(true) -- 1036
						end) -- 1036
					end -- 1036
				end -- 1036
				if r.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1041
					do -- 1041
						pcall(function() -- 1041
							Audio:stop(r.handler) -- 1043
						end) -- 1043
					end -- 1043
				end -- 1043
			end -- 1043
			::__continue192:: -- 1043
			i = i + 1 -- 1027
		end -- 1027
	end -- 1027
	__TS__ArraySetLength(self.retiringBgm, w) -- 1049
end -- 1022
function AudioDirector.prototype.retryStalledBgm(self) -- 1056
	local slot = self.bgmCurrent -- 1057
	if slot == nil or slot.source ~= nil or slot.handler ~= nil then -- 1058
		return -- 1059
	end -- 1059
	if slot.retryAt < 0 or self.clockSec < slot.retryAt then -- 1061
		return -- 1062
	end -- 1062
	if slot.retryCount >= BGM_MAX_RETRY then -- 1064
		slot.retryAt = -1 -- 1065
		return -- 1066
	end -- 1066
	slot.retryCount = slot.retryCount + 1 -- 1068
	slot.retryAt = self.clockSec + BGM_RETRY_DELAY_SEC -- 1069
	local ok = self:startBgmSlotSource(slot) -- 1070
	self:diagLog( -- 1071
		"warn", -- 1071
		(((((("bgm retry " .. tostring(slot.retryCount)) .. "/") .. tostring(BGM_MAX_RETRY)) .. " ") .. slot.id) .. " ok=") .. tostring(ok) -- 1071
	) -- 1071
end -- 1056
function AudioDirector.prototype.noteFrameHealth(self, paused) -- 1078
	if paused or self.appSuspended or self.suspendGain <= 0.001 then -- 1079
		self.healthStallFrames = 0 -- 1080
		return -- 1081
	end -- 1081
	local slot = self.bgmCurrent -- 1083
	if slot == nil or not slot.looping then -- 1084
		self.healthStallFrames = 0 -- 1086
		return -- 1087
	end -- 1087
	local dead = slot.source == nil and slot.handler == nil -- 1089
	local silent = slot.source ~= nil and not slot.source.playing -- 1090
	local lowFade = self.bgmFadeDuration <= 0.01 and slot.currentFade < 0.05 -- 1091
	if not dead and not silent and not lowFade then -- 1092
		self.healthStallFrames = 0 -- 1093
		return -- 1094
	end -- 1094
	self.healthStallFrames = self.healthStallFrames + 1 -- 1096
	if self.healthStallFrames < AUDIO_HEALTH_FRAMES then -- 1097
		return -- 1098
	end -- 1098
	self.healthStallFrames = 0 -- 1100
	self:diagLog( -- 1101
		"warn", -- 1102
		(((((((((("bgm stalled: id=" .. slot.id) .. " dead=") .. tostring(dead)) .. " silent=") .. tostring(silent)) .. " fade=") .. __TS__NumberToFixed(slot.currentFade, 3)) .. " paused=") .. tostring(self.paused)) .. " suspended=") .. tostring(self.appSuspended) -- 1103
	) -- 1103
	self:recoverBgm() -- 1106
end -- 1078
function AudioDirector.prototype.recoverBgm(self) -- 1110
	local slot = self.bgmCurrent -- 1111
	if slot == nil then -- 1112
		return false -- 1113
	end -- 1113
	if slot.source ~= nil then -- 1115
		do -- 1115
			pcall(function() -- 1115
				slot.source:stop(0.05) -- 1117
			end) -- 1117
		end -- 1117
		slot.source:removeFromParent(true) -- 1121
		slot.source = nil -- 1122
	end -- 1122
	slot.handler = nil -- 1124
	slot.retryAt = -1 -- 1125
	slot.retryCount = 0 -- 1126
	if slot.currentFade < 0.05 then -- 1127
		slot.currentFade = 1 -- 1129
		slot.fadeFrom = 1 -- 1130
	end -- 1130
	local ok = self:startBgmSlotSource(slot) -- 1132
	self:applyBgmSlotGain(slot) -- 1133
	self:diagLog( -- 1134
		"warn", -- 1134
		(("bgm recovered: id=" .. slot.id) .. " ok=") .. tostring(ok) -- 1134
	) -- 1134
	return ok -- 1135
end -- 1110
function AudioDirector.prototype.diagLog(self, tag, message) -- 1139
	local line = (((("[t=" .. __TS__NumberToFixed(self.clockSec, 2)) .. "][") .. tag) .. "] ") .. message -- 1140
	local ____self_diagLines_2 = self.diagLines -- 1141
	____self_diagLines_2[#____self_diagLines_2 + 1] = line -- 1141
	self.diagDirty = true -- 1142
	if #self.diagLines > AUDIO_DIAG_MAX_LINES then -- 1143
		table.remove(self.diagLines, 1) -- 1144
	end -- 1144
end -- 1139
function AudioDirector.prototype.diagEvent(self, message) -- 1149
	self:diagLog( -- 1150
		"app", -- 1150
		(((((((((message .. " paused=") .. tostring(self.paused)) .. " suspended=") .. tostring(self.appSuspended)) .. " bgm=") .. (self.bgmCurrent ~= nil and self.bgmCurrent.id or "-")) .. " fade=") .. (self.bgmCurrent ~= nil and __TS__NumberToFixed(self.bgmCurrent.currentFade, 3) or "-")) .. " speed=") .. __TS__NumberToFixed(self.worldPlaySpeed, 2) -- 1150
	) -- 1150
end -- 1149
function AudioDirector.prototype.flushDiag(self) -- 1157
	if #self.diagLines == 0 or not self.diagDirty then -- 1158
		return -- 1159
	end -- 1159
	self.diagDirty = false -- 1161
	self.lastDiagFlushSec = self.clockSec -- 1162
	do -- 1162
		pcall(function() -- 1162
			Content:save( -- 1164
				AUDIO_DIAG_FILE, -- 1164
				table.concat(self.diagLines, "\n") .. "\n" -- 1164
			) -- 1164
		end) -- 1164
	end -- 1164
end -- 1157
function AudioDirector.prototype.maybeFlushDiag(self) -- 1170
	if self.diagDirty and self.clockSec - self.lastDiagFlushSec >= 2 then -- 1171
		self:flushDiag() -- 1172
	end -- 1172
end -- 1170
function AudioDirector.prototype.disposeBgmLayer(self, layer) -- 1176
	if layer == nil then -- 1177
		return -- 1178
	end -- 1178
	if layer.source ~= nil then -- 1180
		do -- 1180
			pcall(function() -- 1180
				layer.source:stop(0) -- 1182
			end) -- 1182
		end -- 1182
		layer.source:removeFromParent(true) -- 1186
		layer.source = nil -- 1187
	end -- 1187
	if layer.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1189
		Audio:stop(layer.handler) -- 1190
		layer.handler = nil -- 1191
	end -- 1191
end -- 1176
function AudioDirector.prototype.playBgm(self, id, path, opts) -- 1200
	local vol = clamp01(opts and opts.volume or 0.85) -- 1201
	local fadeIn = math.max(0, opts and opts.fadeIn or 1.4) -- 1202
	local ____temp_9 = opts and opts.looping -- 1203
	if ____temp_9 == nil then -- 1203
		____temp_9 = true -- 1203
	end -- 1203
	local looping = ____temp_9 -- 1203
	local loopPoint = math.max(0, opts and opts.loopPoint or 0) -- 1204
	local restart = (opts and opts.restart) == true -- 1205
	if not restart and self.bgmCurrent ~= nil and self.bgmCurrent.id == id and self.bgmCurrent.path == path then -- 1207
		if math.abs(self.bgmCurrent.baseVolume - vol) >= VOL_EPS then -- 1208
			self.bgmCurrent.baseVolume = vol -- 1209
			self:applyBgmSlotGain(self.bgmCurrent) -- 1210
		end -- 1210
		if self.bgmCurrent.source == nil and self.bgmCurrent.handler == nil and self.bgmCurrent.retryAt < 0 and self.bgmCurrent.retryCount < BGM_MAX_RETRY then -- 1213
			self.bgmCurrent.retryAt = self.clockSec + 0.05 -- 1215
		end -- 1215
		return false -- 1217
	end -- 1217
	if self.bgmFading ~= nil then -- 1221
		self:retireBgmSlot(self.bgmFading, 0.25) -- 1222
		self.bgmFading = nil -- 1223
	end -- 1223
	if self.bgmCurrent ~= nil then -- 1225
		if fadeIn > 0.05 then -- 1226
			local outgoing = self.bgmCurrent -- 1227
			outgoing.fadeFrom = math.max(0.001, outgoing.currentFade) -- 1228
			self.bgmFading = outgoing -- 1229
		else -- 1229
			self:retireBgmSlot( -- 1231
				self.bgmCurrent, -- 1231
				math.max(0.05, opts and opts.fadeOut or 0.25) -- 1231
			) -- 1231
		end -- 1231
		self.bgmCurrent = nil -- 1233
	end -- 1233
	local startFade = fadeIn > 0.05 and 0.001 or 1 -- 1236
	local nextSlot = { -- 1237
		id = id, -- 1238
		path = path, -- 1239
		baseVolume = vol, -- 1240
		currentFade = startFade, -- 1241
		lastAppliedVol = -1, -- 1242
		looping = looping, -- 1243
		loopPoint = loopPoint, -- 1244
		source = nil, -- 1245
		handler = nil, -- 1246
		fadeFrom = startFade, -- 1247
		retryAt = -1, -- 1248
		retryCount = 0 -- 1249
	} -- 1249
	local playedBackend = self:startBgmSlotSource(nextSlot) -- 1251
	if not playedBackend then -- 1252
		nextSlot.retryAt = self.clockSec + BGM_RETRY_DELAY_SEC -- 1254
		self:diagLog("warn", "bgm start failed, retry queued: " .. id) -- 1255
	end -- 1255
	self.bgmCurrent = nextSlot -- 1257
	self.bgmFadeDuration = fadeIn -- 1258
	self.bgmFadeTimer = 0 -- 1259
	local ____self_bgmLog_16 = self.bgmLog -- 1261
	____self_bgmLog_16[#____self_bgmLog_16 + 1] = { -- 1261
		id = id, -- 1261
		path = path, -- 1261
		looping = looping, -- 1261
		loopPoint = loopPoint, -- 1261
		playedBackend = playedBackend -- 1261
	} -- 1261
	if #self.bgmLog > MAX_BGM_LOG then -- 1262
		table.remove(self.bgmLog, 1) -- 1263
	end -- 1263
	return true -- 1265
end -- 1200
function AudioDirector.prototype.stopBgm(self, fadeSec) -- 1268
	if fadeSec == nil then -- 1268
		fadeSec = 1 -- 1268
	end -- 1268
	self:stopBgmLayer(fadeSec) -- 1269
	if self.bgmFading ~= nil then -- 1270
		self:retireBgmSlot(self.bgmFading, 0.2) -- 1271
		self.bgmFading = nil -- 1272
	end -- 1272
	if self.bgmCurrent == nil then -- 1274
		return -- 1275
	end -- 1275
	if fadeSec > 0.05 then -- 1277
		local outgoing = self.bgmCurrent -- 1278
		outgoing.fadeFrom = math.max(0.001, outgoing.currentFade) -- 1279
		self.bgmFading = outgoing -- 1280
		self.bgmCurrent = nil -- 1281
		self.bgmFadeDuration = fadeSec -- 1282
		self.bgmFadeTimer = 0 -- 1283
	else -- 1283
		self:retireBgmSlot(self.bgmCurrent, 0.2) -- 1285
		self.bgmCurrent = nil -- 1286
		self.bgmFadeDuration = 0 -- 1287
		self.bgmFadeTimer = 0 -- 1288
	end -- 1288
end -- 1268
function AudioDirector.prototype.setBgmLayer(self, id, path, targetMix, baseVolume, fadeSpeed) -- 1297
	if baseVolume == nil then -- 1297
		baseVolume = 0.68 -- 1297
	end -- 1297
	if fadeSpeed == nil then -- 1297
		fadeSpeed = 2.6 -- 1297
	end -- 1297
	local clampedMix = clamp01(targetMix) -- 1298
	local clampedBase = clamp01(baseVolume) -- 1299
	if self.bgmLayer ~= nil and self.bgmLayer.id == id and self.bgmLayer.path == path then -- 1300
		self.bgmLayer.targetMix = clampedMix -- 1301
		self.bgmLayer.baseVolume = clampedBase -- 1302
		self.bgmLayer.fadeSpeed = math.max(0.5, fadeSpeed) -- 1303
		if clampedMix > 0.01 and self.bgmLayer.source == nil and self.bgmLayer.handler == nil then -- 1304
			self:startBgmLayerSource(self.bgmLayer) -- 1305
		end -- 1305
		return -- 1307
	end -- 1307
	if clampedMix <= 0.01 then -- 1309
		if self.bgmLayer ~= nil then -- 1310
			self.bgmLayer.targetMix = 0 -- 1311
			self.bgmLayer.fadeSpeed = math.max(1.2, fadeSpeed) -- 1312
		end -- 1312
		return -- 1314
	end -- 1314
	if self.bgmLayer ~= nil then -- 1316
		self:disposeBgmLayer(self.bgmLayer) -- 1317
		self.bgmLayer = nil -- 1318
	end -- 1318
	if path == "" or not Content:exist(path) then -- 1320
		return -- 1321
	end -- 1321
	local layer = { -- 1323
		id = id, -- 1324
		path = path, -- 1325
		baseVolume = clampedBase, -- 1326
		currentMix = 0.001, -- 1327
		targetMix = clampedMix, -- 1328
		fadeSpeed = math.max(0.5, fadeSpeed), -- 1329
		lastAppliedVol = -1, -- 1330
		source = nil, -- 1331
		handler = nil -- 1332
	} -- 1332
	if self:startBgmLayerSource(layer) then -- 1334
		self.bgmLayer = layer -- 1335
	end -- 1335
end -- 1297
function AudioDirector.prototype.stopBgmLayer(self, fadeSec) -- 1339
	if fadeSec == nil then -- 1339
		fadeSec = 0.6 -- 1339
	end -- 1339
	if self.bgmLayer == nil then -- 1340
		return -- 1341
	end -- 1341
	if fadeSec <= 0.05 then -- 1343
		self:disposeBgmLayer(self.bgmLayer) -- 1344
		self.bgmLayer = nil -- 1345
	else -- 1345
		self.bgmLayer.targetMix = 0 -- 1347
		self.bgmLayer.fadeSpeed = math.max(1.2, 2.2 / fadeSec) -- 1348
	end -- 1348
end -- 1339
function AudioDirector.prototype.getActiveBgmLayerId(self) -- 1352
	return self.bgmLayer ~= nil and self.bgmLayer.targetMix > 0.01 and self.bgmLayer.id or "" -- 1353
end -- 1352
function AudioDirector.prototype.setBgmManualDuck(self, gain) -- 1357
	local clamped = clamp01(gain) -- 1358
	if math.abs(self.bgmManualDuck - clamped) < VOL_EPS then -- 1359
		return -- 1360
	end -- 1360
	self.bgmManualDuck = clamped -- 1362
end -- 1357
function AudioDirector.prototype.triggerVoiceDuck(self, holdSec, duckFloor) -- 1366
	if holdSec == nil then -- 1366
		holdSec = 1.6 -- 1366
	end -- 1366
	if duckFloor == nil then -- 1366
		duckFloor = 0.48 -- 1366
	end -- 1366
	local clampedFloor = clamp01(duckFloor) -- 1367
	if self.bgmVoiceDuckHold <= 0 or clampedFloor < self.bgmVoiceDuckFloor then -- 1368
		self.bgmVoiceDuckFloor = clampedFloor -- 1369
	end -- 1369
	if holdSec > self.bgmVoiceDuckHold then -- 1371
		self.bgmVoiceDuckHold = holdSec -- 1372
	end -- 1372
end -- 1366
function AudioDirector.prototype.getCurrentBgmId(self) -- 1376
	return self.bgmCurrent ~= nil and self.bgmCurrent.id or "" -- 1377
end -- 1376
function AudioDirector.prototype.isBgmPlaying(self) -- 1380
	if self.bgmCurrent == nil then -- 1381
		return false -- 1382
	end -- 1382
	return self.bgmCurrent.source ~= nil and self.bgmCurrent.source.playing or self.bgmCurrent.handler ~= nil -- 1384
end -- 1380
function AudioDirector.prototype.getBgmLog(self) -- 1388
	return self.bgmLog -- 1389
end -- 1388
function AudioDirector.prototype.getActiveUiSourceCount(self) -- 1392
	self:pruneStoppedUiSources() -- 1393
	return #self.uiSources + #self.uiHandlers -- 1394
end -- 1392
function AudioDirector.prototype.update(self, dt) -- 1398
	local safeDt = math.min( -- 1399
		0.1, -- 1399
		math.max(0, dt) -- 1399
	) -- 1399
	self.clockSec = self.clockSec + safeDt -- 1400
	if not self:advanceSuspendFade(safeDt) then -- 1402
		return -- 1403
	end -- 1403
	self:sweepRetiringBgm() -- 1406
	self:retryStalledBgm() -- 1407
	if self.bgmFadeDuration > 0.01 and (self.bgmCurrent ~= nil or self.bgmFading ~= nil) then -- 1410
		self.bgmFadeTimer = math.min(self.bgmFadeDuration, self.bgmFadeTimer + safeDt) -- 1411
		local u = clamp01(self.bgmFadeTimer / self.bgmFadeDuration) -- 1412
		if self.bgmCurrent ~= nil then -- 1413
			local incoming = self.bgmCurrent -- 1414
			local from = clamp01(incoming.fadeFrom) -- 1415
			incoming.currentFade = math.max( -- 1416
				0.001, -- 1416
				from + (1 - from) * math.sin(u * math.pi * 0.5) -- 1416
			) -- 1416
			self:applyBgmSlotGain(incoming) -- 1417
		end -- 1417
		if self.bgmFading ~= nil then -- 1419
			local outgoing = self.bgmFading -- 1420
			outgoing.currentFade = math.max( -- 1423
				0, -- 1423
				clamp01(outgoing.fadeFrom) * math.cos(u * math.pi * 0.5) -- 1423
			) -- 1423
			self:applyBgmSlotGain(outgoing) -- 1424
			if u >= 0.999 then -- 1425
				self:disposeBgmSlot(self.bgmFading, 0) -- 1426
				self.bgmFading = nil -- 1427
			end -- 1427
		end -- 1427
		if u >= 0.999 then -- 1430
			self.bgmFadeDuration = 0 -- 1431
		end -- 1431
	end -- 1431
	if self.bgmLayer ~= nil then -- 1436
		local layer = self.bgmLayer -- 1437
		local target = self.paused and 0 or layer.targetMix -- 1438
		if math.abs(target - layer.currentMix) > 0.002 then -- 1439
			local step = math.min(1, safeDt * layer.fadeSpeed) -- 1440
			layer.currentMix = layer.currentMix + (target - layer.currentMix) * step -- 1441
			self:applyBgmLayerGain(layer) -- 1442
		end -- 1442
		if layer.targetMix <= 0.002 and layer.currentMix <= 0.006 then -- 1444
			self:disposeBgmLayer(layer) -- 1445
			self.bgmLayer = nil -- 1446
		end -- 1446
	end -- 1446
	local bgmDirty = false -- 1451
	if not self.paused and self.bgmVoiceDuckHold > 0 then -- 1452
		self.bgmVoiceDuckHold = math.max(0, self.bgmVoiceDuckHold - safeDt) -- 1453
		if self.bgmVoiceDuckHold <= 0 then -- 1454
			self.bgmVoiceDuckFloor = 0.48 -- 1455
		end -- 1455
	end -- 1455
	local voiceDuck = self.bgmVoiceDuckHold > 0 and self.bgmVoiceDuckFloor or 1 -- 1458
	self.bgmTargetDuck = math.min(voiceDuck, self.bgmManualDuck) -- 1459
	if math.abs(self.bgmTargetDuck - self.bgmDuckGain) > 0.002 then -- 1460
		local speed = self.bgmTargetDuck < self.bgmDuckGain and 7.5 or 2.2 -- 1461
		self.bgmDuckGain = self.bgmDuckGain + (self.bgmTargetDuck - self.bgmDuckGain) * math.min(1, safeDt * speed) -- 1462
		bgmDirty = true -- 1463
	end -- 1463
	local wantPauseGain = self.paused and 0.42 or 1 -- 1466
	if math.abs(wantPauseGain - self.bgmPauseGain) > 0.002 then -- 1467
		self.bgmPauseGain = self.bgmPauseGain + (wantPauseGain - self.bgmPauseGain) * math.min(1, safeDt * 7) -- 1468
		bgmDirty = true -- 1469
	end -- 1469
	local wantMenuSubGain = self.menuSubMuffled and 0.8 or 1 -- 1472
	if math.abs(wantMenuSubGain - self.bgmMenuSubGain) > 0.002 then -- 1473
		self.bgmMenuSubGain = self.bgmMenuSubGain + (wantMenuSubGain - self.bgmMenuSubGain) * math.min(1, safeDt * 5) -- 1474
		bgmDirty = true -- 1475
	end -- 1475
	if bgmDirty then -- 1478
		self:syncBgmBusGain() -- 1479
	end -- 1479
	self:maybeFlushDiag() -- 1482
end -- 1398
function AudioDirector.prototype.playUi(self, cueId, path, volume, cooldownSec) -- 1490
	if volume == nil then -- 1490
		volume = 0.72 -- 1490
	end -- 1490
	if cooldownSec == nil then -- 1490
		cooldownSec = 0.045 -- 1490
	end -- 1490
	if self.appSuspended then -- 1491
		return false -- 1492
	end -- 1492
	local prevAt = self.uiCooldowns[cueId] or -99 -- 1494
	if self.clockSec - prevAt < cooldownSec then -- 1495
		return false -- 1496
	end -- 1496
	self.uiCooldowns[cueId] = self.clockSec -- 1498
	return self:playUiFireAndForget(path, volume) -- 1499
end -- 1490
function AudioDirector.prototype.playUiFireAndForget(self, path, volume) -- 1502
	if path == "" or not Content:exist(path) then -- 1503
		return false -- 1504
	end -- 1504
	self:pruneStoppedUiSources() -- 1506
	while #self.uiSources >= 8 do -- 1508
		local oldest = table.remove(self.uiSources, 1) -- 1509
		if oldest ~= nil then -- 1510
			if oldest.playing then -- 1511
				oldest:stop(0.02) -- 1512
			end -- 1512
			oldest:removeFromParent(true) -- 1514
		end -- 1514
	end -- 1514
	local cueVol = clamp01(volume) -- 1517
	local bus = self.uiBus or self.buses.sfx -- 1518
	local src = safeCreateSource(path, false, bus) -- 1519
	if src ~= nil then -- 1520
		src.volume = bus ~= nil and cueVol or cueVol * self:effectiveUiGain() -- 1521
		src.looping = false -- 1522
		do -- 1522
			pcall(function() -- 1522
				src:setProtected(true) -- 1524
			end) -- 1524
		end -- 1524
		if self.hostNode ~= nil then -- 1528
			src:addTo(self.hostNode) -- 1529
		end -- 1529
		if src:play() then -- 1531
			local ____self_uiSources_17 = self.uiSources -- 1532
			____self_uiSources_17[#____self_uiSources_17 + 1] = src -- 1532
			return true -- 1533
		end -- 1533
		src:removeFromParent(true) -- 1535
		return false -- 1536
	end -- 1536
	local h = safeAudioPlay(path, false) -- 1538
	if h > 0 then -- 1539
		local ____self_uiHandlers_18 = self.uiHandlers -- 1540
		____self_uiHandlers_18[#____self_uiHandlers_18 + 1] = h -- 1540
		return true -- 1541
	end -- 1541
	return false -- 1543
end -- 1502
function AudioDirector.prototype.playFoley(self, cueId, path, volume, pan, cooldownMs) -- 1549
	if volume == nil then -- 1552
		volume = 0.65 -- 1552
	end -- 1552
	if pan == nil then -- 1553
		pan = 0 -- 1553
	end -- 1553
	if cooldownMs == nil then -- 1554
		cooldownMs = 60 -- 1554
	end -- 1554
	if self.paused or self.appSuspended then -- 1556
		return false -- 1557
	end -- 1557
	local prevAt = self.foleyCooldowns[cueId] or -99 -- 1559
	if (self.clockSec - prevAt) * 1000 < cooldownMs then -- 1560
		return false -- 1561
	end -- 1561
	self.foleyCooldowns[cueId] = self.clockSec -- 1563
	self.jitterSeq = (self.jitterSeq + 1) % 7 -- 1564
	local jitter = 0.94 + self.jitterSeq * 0.02 -- 1565
	return self:playFireAndForget( -- 1566
		"sfx", -- 1566
		path, -- 1566
		clamp01(volume * jitter), -- 1566
		pan, -- 1566
		false -- 1566
	) -- 1566
end -- 1549
function AudioDirector.prototype.playNpcCue(self, cueId, path, volume, pan, cooldownMs, track) -- 1570
	if volume == nil then -- 1573
		volume = 0.68 -- 1573
	end -- 1573
	if pan == nil then -- 1574
		pan = 0 -- 1574
	end -- 1574
	if cooldownMs == nil then -- 1575
		cooldownMs = 180 -- 1575
	end -- 1575
	if track == nil then -- 1576
		track = "sfx" -- 1576
	end -- 1576
	if self.paused or self.appSuspended then -- 1578
		return false -- 1579
	end -- 1579
	local prevAt = self.foleyCooldowns[cueId] or -99 -- 1581
	if (self.clockSec - prevAt) * 1000 < cooldownMs then -- 1582
		return false -- 1583
	end -- 1583
	self.foleyCooldowns[cueId] = self.clockSec -- 1585
	self.jitterSeq = (self.jitterSeq + 1) % 7 -- 1586
	local jitter = 0.93 + self.jitterSeq * 0.022 -- 1587
	if track == "voice" then -- 1588
		self:triggerVoiceDuck(0.65, 0.78) -- 1589
	end -- 1589
	return self:playFireAndForget( -- 1591
		track, -- 1591
		path, -- 1591
		clamp01(volume * jitter), -- 1591
		pan, -- 1591
		track == "voice" -- 1591
	) -- 1591
end -- 1570
function AudioDirector.prototype.playDiscoveryCue(self, discoveryId, path, volume, pan) -- 1595
	if volume == nil then -- 1595
		volume = 0.84 -- 1595
	end -- 1595
	if pan == nil then -- 1595
		pan = 0 -- 1595
	end -- 1595
	if self.paused or self.appSuspended then -- 1596
		return false -- 1597
	end -- 1597
	local key = "disc:" .. discoveryId -- 1599
	local prevAt = self.foleyCooldowns[key] or -99 -- 1600
	if self.clockSec - prevAt < 0.8 then -- 1601
		return false -- 1602
	end -- 1602
	self.foleyCooldowns[key] = self.clockSec -- 1604
	self:triggerVoiceDuck(1.4, 0.74) -- 1605
	return self:playFireAndForget( -- 1606
		"sfx", -- 1606
		path, -- 1606
		volume, -- 1606
		pan, -- 1606
		true -- 1606
	) -- 1606
end -- 1595
function AudioDirector.prototype.playDialogueCue(self, speaker, worldX, urgent) -- 1614
	if urgent == nil then -- 1614
		urgent = false -- 1614
	end -- 1614
	if self.paused or self.appSuspended then -- 1615
		return false -- 1616
	end -- 1616
	local spKey = speaker ~= "" and speaker or "narrator" -- 1618
	local cueKey = "dlg:" .. spKey -- 1619
	local prevAt = self.foleyCooldowns[cueKey] or -99 -- 1620
	if (self.clockSec - prevAt) * 1000 < 140 then -- 1621
		return false -- 1622
	end -- 1622
	self.foleyCooldowns[cueKey] = self.clockSec -- 1624
	local poolName = spKey -- 1626
	if spKey == "xiaoman" and urgent then -- 1627
		poolName = "xiaoman_urgent" -- 1628
	end -- 1628
	local pool = SPEAKER_VOICE_CUES[poolName] or SPEAKER_VOICE_CUES.narrator -- 1630
	local picked = self:pickVariant("vc:" .. poolName, pool) -- 1631
	local path = resolveExisting(picked, "assets/audio/ui/menu_hover.ogg") -- 1633
	local vol = 0.62 -- 1635
	if spKey == "zhoushu" then -- 1636
		vol = urgent and 0.7 or 0.58 -- 1637
	elseif spKey == "xiaoman" then -- 1638
		vol = urgent and 0.74 or 0.64 -- 1639
	elseif spKey == "raider" then -- 1640
		vol = 0.72 -- 1641
	elseif spKey == "scavenger" then -- 1642
		vol = 0.68 -- 1643
	elseif spKey == "guard" or spKey == "father" then -- 1644
		vol = 0.64 -- 1645
	elseif spKey == "mother" then -- 1646
		vol = urgent and 0.72 or 0.62 -- 1647
	else -- 1647
		vol = 0.48 -- 1649
	end -- 1649
	local pan = worldX ~= nil and worldX >= 0 and self:panForWorldX(worldX) * 0.65 or 0 -- 1652
	self:triggerVoiceDuck(0.55, 0.82) -- 1653
	self.dialogueCueCount = self.dialogueCueCount + 1 -- 1654
	self.lastDialogueCueSpeaker = speaker -- 1655
	return self:playFireAndForget( -- 1656
		"voice", -- 1656
		path, -- 1656
		vol, -- 1656
		pan, -- 1656
		true -- 1656
	) -- 1656
end -- 1614
function AudioDirector.prototype.getDialogueCueStats(self) -- 1659
	return {count = self.dialogueCueCount, lastSpeaker = self.lastDialogueCueSpeaker} -- 1660
end -- 1659
function AudioDirector.prototype.playFireAndForget(self, track, path, volume, pan, isProtected) -- 1663
	if path == "" or not Content:exist(path) then -- 1670
		return false -- 1671
	end -- 1671
	self:pruneStoppedSources(11) -- 1674
	local cueVol = clamp01(volume) -- 1675
	local bus = self.buses[track] -- 1676
	local src = safeCreateSource(path, false, bus) -- 1677
	if src ~= nil then -- 1678
		src.volume = bus ~= nil and cueVol or cueVol * self:effectiveTrackGain(track) -- 1679
		src.looping = false -- 1680
		if math.abs(pan) > 0.01 then -- 1681
			src.pan = clampPan(pan) -- 1682
		end -- 1682
		if isProtected then -- 1684
			do -- 1684
				pcall(function() -- 1684
					src:setProtected(true) -- 1686
				end) -- 1686
			end -- 1686
		end -- 1686
		if self.hostNode ~= nil then -- 1691
			src:addTo(self.hostNode) -- 1692
		end -- 1692
		if src:play() then -- 1694
			local ____self_activeSources_19 = self.activeSources -- 1695
			____self_activeSources_19[#____self_activeSources_19 + 1] = src -- 1695
			return true -- 1696
		end -- 1696
		src:removeFromParent(true) -- 1698
		return false -- 1699
	end -- 1699
	local h = safeAudioPlay(path, false) -- 1701
	if h > 0 then -- 1702
		local ____self_activeHandlers_20 = self.activeHandlers -- 1703
		____self_activeHandlers_20[#____self_activeHandlers_20 + 1] = h -- 1703
		return true -- 1704
	end -- 1704
	return false -- 1706
end -- 1663
function AudioDirector.prototype.setSceneAmbience(self, slotId, track, path, volume) -- 1712
	local prev = self.sceneAmbSlots[slotId] -- 1713
	local clampedVol = clamp01(volume) -- 1714
	local bus = self.buses[track] -- 1715
	local trackGain = self:effectiveTrackGain(track) -- 1716
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 1717
	if prev ~= nil and prev.path == path and prev.track == track then -- 1718
		prev.volume = clampedVol -- 1719
		if prev.source ~= nil and math.abs(prev.lastAppliedVol - targetVol) >= VOL_EPS then -- 1720
			prev.source.volume = targetVol -- 1721
			prev.lastAppliedVol = targetVol -- 1722
		end -- 1722
		return -- 1724
	end -- 1724
	if prev ~= nil then -- 1726
		self:stopSceneAmbience(slotId, 0.25) -- 1727
	end -- 1727
	local source -- 1729
	local handler -- 1730
	local lastAppliedVol = -1 -- 1731
	if path ~= "" and Content:exist(path) then -- 1732
		local created = safeCreateSource(path, false, bus) -- 1733
		if created ~= nil then -- 1734
			created.looping = true -- 1735
			created.volume = targetVol -- 1736
			if self.hostNode ~= nil then -- 1737
				created:addTo(self.hostNode) -- 1738
			end -- 1738
			if created:play() then -- 1740
				source = created -- 1741
				lastAppliedVol = targetVol -- 1742
			else -- 1742
				created:removeFromParent(true) -- 1744
			end -- 1744
		else -- 1744
			local h = safeAudioPlay(path, true) -- 1747
			if h > 0 then -- 1748
				handler = h -- 1749
			end -- 1749
		end -- 1749
	end -- 1749
	self.sceneAmbSlots[slotId] = { -- 1753
		track = track, -- 1753
		path = path, -- 1753
		volume = clampedVol, -- 1753
		lastAppliedVol = lastAppliedVol, -- 1753
		source = source, -- 1753
		handler = handler -- 1753
	} -- 1753
end -- 1712
function AudioDirector.prototype.stopSceneAmbience(self, slotId, fadeTime) -- 1756
	if fadeTime == nil then -- 1756
		fadeTime = 0.2 -- 1756
	end -- 1756
	local entry = self.sceneAmbSlots[slotId] -- 1757
	if entry == nil then -- 1758
		return -- 1759
	end -- 1759
	if entry.source ~= nil then -- 1761
		entry.source:stop(fadeTime) -- 1762
		entry.source:removeFromParent(true) -- 1763
	end -- 1763
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1765
		Audio:stop(entry.handler) -- 1766
	end -- 1766
	__TS__Delete(self.sceneAmbSlots, slotId) -- 1768
end -- 1756
function AudioDirector.prototype.setMenuAmbience(self, path, volume) -- 1772
	local clampedVol = clamp01(volume) -- 1773
	local bus = self.buses.ambience -- 1774
	local trackGain = self:effectiveTrackGain("ambience") -- 1775
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 1776
	if self.menuAmbSlot ~= nil and self.menuAmbSlot.path == path then -- 1777
		self.menuAmbSlot.volume = clampedVol -- 1778
		if self.menuAmbSlot.source ~= nil and math.abs(self.menuAmbSlot.lastAppliedVol - targetVol) >= VOL_EPS then -- 1779
			self.menuAmbSlot.source.volume = targetVol -- 1780
			self.menuAmbSlot.lastAppliedVol = targetVol -- 1781
		end -- 1781
		return -- 1783
	end -- 1783
	self:stopMenuAmbience(0.2) -- 1785
	local source -- 1786
	local handler -- 1787
	local lastAppliedVol = -1 -- 1788
	if path ~= "" and Content:exist(path) then -- 1789
		local created = safeCreateSource(path, false, bus) -- 1790
		if created ~= nil then -- 1791
			created.looping = true -- 1792
			created.volume = targetVol -- 1793
			if self.hostNode ~= nil then -- 1794
				created:addTo(self.hostNode) -- 1795
			end -- 1795
			if created:play() then -- 1797
				source = created -- 1798
				lastAppliedVol = targetVol -- 1799
			else -- 1799
				created:removeFromParent(true) -- 1801
			end -- 1801
		else -- 1801
			local h = safeAudioPlay(path, true) -- 1804
			if h > 0 then -- 1805
				handler = h -- 1806
			end -- 1806
		end -- 1806
	end -- 1806
	self.menuAmbSlot = { -- 1810
		track = "ambience", -- 1810
		path = path, -- 1810
		volume = clampedVol, -- 1810
		lastAppliedVol = lastAppliedVol, -- 1810
		source = source, -- 1810
		handler = handler -- 1810
	} -- 1810
end -- 1772
function AudioDirector.prototype.stopMenuAmbience(self, fadeTime) -- 1813
	if fadeTime == nil then -- 1813
		fadeTime = 0.25 -- 1813
	end -- 1813
	local entry = self.menuAmbSlot -- 1814
	if entry == nil then -- 1815
		return -- 1816
	end -- 1816
	if entry.source ~= nil then -- 1818
		entry.source:stop(fadeTime) -- 1819
		entry.source:removeFromParent(true) -- 1820
	end -- 1820
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1822
		Audio:stop(entry.handler) -- 1823
	end -- 1823
	self.menuAmbSlot = nil -- 1825
end -- 1813
function AudioDirector.prototype.playOnce(self, dedupeKey, track, path, volume, cueId, tick, seq, opts) -- 1834
	if volume == nil then -- 1838
		volume = 1 -- 1838
	end -- 1838
	if cueId == nil then -- 1839
		cueId = "" -- 1839
	end -- 1839
	if tick == nil then -- 1840
		tick = 0 -- 1840
	end -- 1840
	if seq == nil then -- 1841
		seq = -1 -- 1841
	end -- 1841
	if dedupeKey ~= "" and self.dedupeSet[dedupeKey] == true then -- 1844
		return false -- 1845
	end -- 1845
	if dedupeKey ~= "" then -- 1847
		self.dedupeSet[dedupeKey] = true -- 1848
	end -- 1848
	local cueVol = clamp01(volume) -- 1851
	local trackGain = self:effectiveTrackGain(track) -- 1852
	local effectiveVol = cueVol * trackGain -- 1853
	local playedBackend = false -- 1854
	if track == "voice" then -- 1856
		self:triggerVoiceDuck(1.8, 0.46) -- 1857
	end -- 1857
	if path ~= "" and Content:exist(path) then -- 1860
		self:pruneStoppedSources(11) -- 1861
		local bus = self.buses[track] -- 1862
		local src = safeCreateSource(path, false, bus) -- 1863
		if src ~= nil then -- 1864
			src.volume = bus ~= nil and cueVol or effectiveVol -- 1865
			src.looping = false -- 1866
			if (opts and opts.pan) ~= nil and math.abs(opts.pan) > 0.01 then -- 1867
				src.pan = clampPan(opts.pan) -- 1868
			end -- 1868
			if track == "voice" or (opts and opts.protected) == true then -- 1870
				do -- 1870
					pcall(function() -- 1870
						src:setProtected(true) -- 1872
					end) -- 1872
				end -- 1872
			end -- 1872
			if self.hostNode ~= nil then -- 1877
				src:addTo(self.hostNode) -- 1878
			end -- 1878
			playedBackend = src:play() -- 1880
			if playedBackend then -- 1881
				local ____self_activeSources_25 = self.activeSources -- 1882
				____self_activeSources_25[#____self_activeSources_25 + 1] = src -- 1882
			else -- 1882
				src:removeFromParent(true) -- 1884
			end -- 1884
		else -- 1884
			local handler = safeAudioPlay(path, false) -- 1887
			if handler > 0 then -- 1888
				local ____self_activeHandlers_26 = self.activeHandlers -- 1889
				____self_activeHandlers_26[#____self_activeHandlers_26 + 1] = handler -- 1889
				playedBackend = true -- 1890
			end -- 1890
		end -- 1890
	end -- 1890
	self:recordLog({ -- 1895
		tick = tick, -- 1896
		seq = seq, -- 1897
		track = track, -- 1898
		cueId = cueId ~= "" and cueId or (dedupeKey ~= "" and dedupeKey or path), -- 1899
		dedupeKey = dedupeKey, -- 1900
		path = path, -- 1901
		volume = clamp01(volume), -- 1902
		looped = false, -- 1903
		playedBackend = playedBackend -- 1904
	}) -- 1904
	return true -- 1906
end -- 1834
function AudioDirector.prototype.playLoop(self, loopId, track, path, volume, tick) -- 1910
	if volume == nil then -- 1914
		volume = 1 -- 1914
	end -- 1914
	if tick == nil then -- 1915
		tick = 0 -- 1915
	end -- 1915
	local prev = self.activeLoops[loopId] -- 1917
	local clampedVol = clamp01(volume) -- 1918
	local bus = self.buses[track] -- 1919
	local trackGain = self:effectiveTrackGain(track) -- 1920
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 1921
	if prev ~= nil and prev.path == path and prev.track == track then -- 1922
		prev.volume = clampedVol -- 1923
		if prev.source ~= nil and math.abs(prev.lastAppliedVol - targetVol) >= VOL_EPS then -- 1924
			prev.source.volume = targetVol -- 1925
			prev.lastAppliedVol = targetVol -- 1926
		end -- 1926
		return false -- 1928
	end -- 1928
	if prev ~= nil then -- 1930
		self:stopLoop(loopId, 0) -- 1931
	end -- 1931
	local source -- 1934
	local handler -- 1935
	local playedBackend = false -- 1936
	local lastAppliedVol = -1 -- 1937
	if path ~= "" and Content:exist(path) then -- 1938
		local created = safeCreateSource(path, false, bus) -- 1939
		if created ~= nil then -- 1940
			created.looping = true -- 1941
			created.volume = targetVol -- 1942
			if self.hostNode ~= nil then -- 1943
				created:addTo(self.hostNode) -- 1944
			end -- 1944
			playedBackend = created:play() -- 1946
			if playedBackend then -- 1947
				source = created -- 1948
				lastAppliedVol = targetVol -- 1949
			else -- 1949
				created:removeFromParent(true) -- 1951
			end -- 1951
		end -- 1951
		if not playedBackend then -- 1954
			local h = safeAudioPlay(path, true) -- 1955
			if h > 0 then -- 1956
				handler = h -- 1957
				playedBackend = true -- 1958
			end -- 1958
		end -- 1958
	end -- 1958
	self.activeLoops[loopId] = { -- 1963
		track = track, -- 1964
		path = path, -- 1965
		volume = clampedVol, -- 1966
		lastAppliedVol = lastAppliedVol, -- 1967
		source = source, -- 1968
		handler = handler -- 1969
	} -- 1969
	self:recordLog({ -- 1971
		tick = tick, -- 1972
		seq = -1, -- 1973
		track = track, -- 1974
		cueId = "loop:" .. loopId, -- 1975
		dedupeKey = "loop:" .. loopId, -- 1976
		path = path, -- 1977
		volume = clampedVol, -- 1978
		looped = true, -- 1979
		playedBackend = playedBackend -- 1980
	}) -- 1980
	return true -- 1982
end -- 1910
function AudioDirector.prototype.stopLoop(self, loopId, fadeTime) -- 1985
	if fadeTime == nil then -- 1985
		fadeTime = 0 -- 1985
	end -- 1985
	local entry = self.activeLoops[loopId] -- 1986
	if entry == nil then -- 1987
		return -- 1988
	end -- 1988
	if entry.source ~= nil then -- 1990
		entry.source:stop(fadeTime) -- 1991
		entry.source:removeFromParent(true) -- 1992
	end -- 1992
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1994
		Audio:stop(entry.handler) -- 1995
	end -- 1995
	__TS__Delete(self.activeLoops, loopId) -- 1997
end -- 1985
function AudioDirector.prototype.setPaused(self, paused) -- 2006
	if self.paused == paused then -- 2007
		return -- 2008
	end -- 2008
	self.paused = paused -- 2010
	self:refreshBgmFilter() -- 2011
	self:refreshEnvFilter() -- 2012
	self:syncAllBusGains() -- 2013
end -- 2006
function AudioDirector.prototype.setAppSuspended(self, suspended) -- 2023
	if self.appSuspended == suspended then -- 2024
		return -- 2025
	end -- 2025
	self.appSuspended = suspended -- 2027
	self.suspendTarget = suspended and 0 or 1 -- 2028
	if suspended then -- 2029
		self.suspendPausePending = true -- 2031
		self:diagEvent("suspend") -- 2032
		self:flushDiag() -- 2034
		return -- 2035
	end -- 2035
	self.suspendPausePending = false -- 2037
	self:setSoLoudPaused(false) -- 2039
	self.bgmPauseGain = self.paused and 0.42 or 1 -- 2041
	self:syncAllBusGains() -- 2042
	self:diagEvent("resume") -- 2043
end -- 2023
function AudioDirector.prototype.getSuspendGain(self) -- 2047
	return self.suspendGain -- 2048
end -- 2047
function AudioDirector.prototype.setSoLoudPaused(self, paused) -- 2051
	if type(Audio) == "nil" or type(Audio.setPauseAllCurrent) ~= "function" then -- 2052
		return -- 2053
	end -- 2053
	do -- 2053
		pcall(function() -- 2053
			Audio:setPauseAllCurrent(paused) -- 2056
		end) -- 2056
	end -- 2056
end -- 2051
function AudioDirector.prototype.advanceSuspendFade(self, safeDt) -- 2066
	if self.suspendGain ~= self.suspendTarget then -- 2067
		local fadingOut = self.suspendTarget < self.suspendGain -- 2068
		local dur = fadingOut and SUSPEND_FADE_OUT_SEC or SUSPEND_FADE_IN_SEC -- 2069
		local step = safeDt / math.max(0.02, dur) -- 2070
		self.suspendGain = clamp01(self.suspendGain + (fadingOut and -step or step)) -- 2071
		if fadingOut and self.suspendGain <= 0.0001 then -- 2072
			self.suspendGain = 0 -- 2073
			if self.suspendPausePending then -- 2074
				self.suspendPausePending = false -- 2075
				self:setSoLoudPaused(true) -- 2077
			end -- 2077
		elseif not fadingOut and self.suspendGain >= 0.9999 then -- 2079
			self.suspendGain = 1 -- 2080
		end -- 2080
		self:syncAllBusGains() -- 2082
	end -- 2082
	return not (self.appSuspended and self.suspendGain <= 0.0001 and not self.suspendPausePending) -- 2084
end -- 2066
function AudioDirector.prototype.stopRoomTransient(self) -- 2092
	local i = 0 -- 2093
	do -- 2093
		i = 0 -- 2094
		while i < #self.activeSources do -- 2094
			local src = self.activeSources[i + 1] -- 2095
			if src.playing then -- 2096
				src:stop(0) -- 2097
			end -- 2097
			src:removeFromParent(true) -- 2099
			i = i + 1 -- 2094
		end -- 2094
	end -- 2094
	self.activeSources = {} -- 2101
	if type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 2103
		do -- 2103
			i = 0 -- 2104
			while i < #self.activeHandlers do -- 2104
				Audio:stop(self.activeHandlers[i + 1]) -- 2105
				i = i + 1 -- 2104
			end -- 2104
		end -- 2104
	end -- 2104
	self.activeHandlers = {} -- 2108
	local loopIds = {} -- 2110
	for id in pairs(self.activeLoops) do -- 2111
		loopIds[#loopIds + 1] = id -- 2112
	end -- 2112
	do -- 2112
		i = 0 -- 2114
		while i < #loopIds do -- 2114
			self:stopLoop(loopIds[i + 1], 0) -- 2115
			i = i + 1 -- 2114
		end -- 2114
	end -- 2114
	local ambIds = {} -- 2118
	for id in pairs(self.sceneAmbSlots) do -- 2119
		ambIds[#ambIds + 1] = id -- 2120
	end -- 2120
	do -- 2120
		i = 0 -- 2122
		while i < #ambIds do -- 2122
			self:stopSceneAmbience(ambIds[i + 1], 0) -- 2123
			i = i + 1 -- 2122
		end -- 2122
	end -- 2122
	self.dedupeSet = {} -- 2126
	if self.paused then -- 2127
		self:setPaused(false) -- 2128
	end -- 2128
	self:setWorldPlaySpeed(1) -- 2130
	self:setSpaceMuffled(false) -- 2131
	self.bgmManualDuck = 1 -- 2132
	self.bgmVoiceDuckHold = 0 -- 2133
	self.bgmVoiceDuckFloor = 0.48 -- 2134
end -- 2092
function AudioDirector.prototype.ingestEvents(self, ev, p) -- 2142
	if self.paused or self.appSuspended or #ev.rawEvents == 0 then -- 2143
		return -- 2144
	end -- 2144
	local i = 0 -- 2146
	do -- 2146
		i = 0 -- 2147
		while i < #ev.rawEvents do -- 2147
			self:dispatchSingleEvent(ev.rawEvents[i + 1], ev.roomSessionId, ev.checkpoint, p) -- 2148
			i = i + 1 -- 2147
		end -- 2147
	end -- 2147
end -- 2142
function AudioDirector.prototype.panFromData(self, e, fallbackX) -- 2152
	local x = type(e.data.x) == "number" and e.data.x or (type(e.data.enemyX) == "number" and e.data.enemyX or (type(e.data.impactX) == "number" and e.data.impactX or fallbackX)) -- 2153
	return x ~= nil and x >= 0 and self:panForWorldX(x) or 0 -- 2158
end -- 2152
function AudioDirector.prototype.dispatchSingleEvent(self, e, roomSessionId, checkpoint, p) -- 2161
	local key = (((((((("r" .. tostring(roomSessionId)) .. ":cp") .. tostring(checkpoint)) .. ":t") .. tostring(e.tick)) .. ":s") .. tostring(e.seq)) .. ":") .. e.name -- 2167
	local name = e.name -- 2168
	if name == "knock" then -- 2170
		local roomTag = type(e.data.room) == "string" and e.data.room or p.room.key -- 2171
		local countNum = type(e.data.count) == "number" and e.data.count or 1 -- 2172
		local vol = countNum >= 2 and 0.94 or 0.86 -- 2173
		self:playOnce( -- 2174
			key, -- 2175
			"sfx", -- 2176
			"assets/audio/sfx/knock.ogg", -- 2177
			vol, -- 2178
			(("knock:" .. roomTag) .. ":") .. tostring(countNum), -- 2179
			e.tick, -- 2180
			e.seq, -- 2181
			{pan = self:panFromData(e, p.player.x)} -- 2182
		) -- 2182
		return -- 2184
	end -- 2184
	if name == "shotResolved" then -- 2186
		local hit = e.data.hit == true -- 2187
		local weapon = p.equippedWeapon -- 2188
		local shotPath = "assets/audio/combat/shot.ogg" -- 2189
		if weapon == "guide_lantern_gun" then -- 2190
			shotPath = resolveExisting("assets/audio/combat/shot_lantern_gun.ogg", shotPath) -- 2191
		elseif weapon == "echo_gun" then -- 2192
			shotPath = resolveExisting("assets/audio/combat/shot_echo_gun.ogg", shotPath) -- 2193
		elseif isArtifactWeaponId(weapon) then -- 2194
			shotPath = resolveExisting("assets/audio/combat/shot_time_shuttler.ogg", shotPath) -- 2195
		end -- 2195
		self:playOnce( -- 2197
			key, -- 2198
			"sfx", -- 2199
			shotPath, -- 2200
			0.86, -- 2201
			hit and "shot:hit" or "shot:fire", -- 2202
			e.tick, -- 2203
			e.seq, -- 2204
			{pan = self:panForWorldX(p.player.x) * 0.4} -- 2205
		) -- 2205
		if hit then -- 2207
			local enemyPan = self:panFromData(e) -- 2208
			if e.data.shield == true then -- 2209
				local shieldPath = resolveExisting("assets/audio/combat/cover_block_shield.ogg", "assets/audio/combat/cover_block.ogg") -- 2210
				self:playOnce( -- 2211
					key .. ":shield", -- 2211
					"sfx", -- 2211
					shieldPath, -- 2211
					0.84, -- 2211
					"cover:shield", -- 2211
					e.tick, -- 2211
					e.seq, -- 2211
					{pan = enemyPan} -- 2211
				) -- 2211
			else -- 2211
				local downPath = "assets/audio/combat/enemy_down.ogg" -- 2213
				if Content:exist(downPath) then -- 2214
					self:playOnce( -- 2215
						key .. ":down", -- 2215
						"sfx", -- 2215
						downPath, -- 2215
						0.78, -- 2215
						"combat:enemy_down", -- 2215
						e.tick, -- 2215
						e.seq, -- 2215
						{pan = enemyPan} -- 2215
					) -- 2215
				end -- 2215
				local downVocal = self:pickVariant("npc:raider_down", {"assets/audio/npc/raider_down_1.ogg", "assets/audio/npc/raider_down_2.ogg"}) -- 2218
				if Content:exist(downVocal) then -- 2222
					self:playNpcCue( -- 2223
						"npc:raider_down", -- 2223
						downVocal, -- 2223
						0.62, -- 2223
						enemyPan, -- 2223
						120, -- 2223
						"sfx" -- 2223
					) -- 2223
				end -- 2223
			end -- 2223
		end -- 2223
		return -- 2227
	end -- 2227
	if name == "trialShot" then -- 2229
		self:playOnce( -- 2230
			key, -- 2230
			"sfx", -- 2230
			"assets/audio/combat/shot.ogg", -- 2230
			0.85, -- 2230
			"trial:shot", -- 2230
			e.tick, -- 2230
			e.seq -- 2230
		) -- 2230
		return -- 2231
	end -- 2231
	if name == "coverBlocked" then -- 2233
		local ent = type(e.data.entity) == "string" and e.data.entity or "" -- 2234
		local blockPath = "assets/audio/combat/cover_block.ogg" -- 2235
		if (string.find(ent, "盾", nil, true) or 0) - 1 >= 0 then -- 2236
			blockPath = resolveExisting("assets/audio/combat/cover_block_shield.ogg", blockPath) -- 2237
		elseif (string.find(ent, "木", nil, true) or 0) - 1 >= 0 or (string.find(ent, "柜", nil, true) or 0) - 1 >= 0 or (string.find(ent, "帘", nil, true) or 0) - 1 >= 0 or (string.find(ent, "板", nil, true) or 0) - 1 >= 0 then -- 2238
			blockPath = resolveExisting("assets/audio/combat/cover_block_wood.ogg", blockPath) -- 2239
		elseif ent ~= "" then -- 2240
			blockPath = resolveExisting("assets/audio/combat/cover_block_stone.ogg", blockPath) -- 2241
		end -- 2241
		local pan = self:panFromData(e) -- 2243
		self:playOnce( -- 2244
			key, -- 2244
			"sfx", -- 2244
			blockPath, -- 2244
			0.85, -- 2244
			"cover:blocked", -- 2244
			e.tick, -- 2244
			e.seq, -- 2244
			{pan = pan} -- 2244
		) -- 2244
		if type(e.data.enemyX) == "number" and Content:exist("assets/audio/combat/shot_enemy.ogg") then -- 2245
			self:playOnce( -- 2246
				key .. ":eshot", -- 2246
				"sfx", -- 2246
				"assets/audio/combat/shot_enemy.ogg", -- 2246
				0.56, -- 2246
				"combat:shot_enemy", -- 2246
				e.tick, -- 2246
				e.seq, -- 2246
				{pan = pan} -- 2246
			) -- 2246
			local whiz = self:pickVariant("combat:whiz", {"assets/audio/combat/bullet_whiz_1.ogg", "assets/audio/combat/bullet_whiz_2.ogg"}) -- 2248
			if Content:exist(whiz) then -- 2252
				self:playFoley( -- 2253
					"combat:whiz", -- 2253
					whiz, -- 2253
					0.44, -- 2253
					pan * 0.5, -- 2253
					160 -- 2253
				) -- 2253
			end -- 2253
		end -- 2253
		return -- 2256
	end -- 2256
	if name == "actorHit" then -- 2258
		local pan = self:panFromData(e) -- 2259
		self:playOnce( -- 2260
			key, -- 2260
			"sfx", -- 2260
			"assets/audio/combat/actor_hit.ogg", -- 2260
			0.9, -- 2260
			"actor:hit", -- 2260
			e.tick, -- 2260
			e.seq, -- 2260
			{pan = pan * 0.4} -- 2260
		) -- 2260
		if type(e.data.enemyX) == "number" and Content:exist("assets/audio/combat/shot_enemy.ogg") then -- 2261
			self:playOnce( -- 2262
				key .. ":eshot", -- 2262
				"sfx", -- 2262
				"assets/audio/combat/shot_enemy.ogg", -- 2262
				0.62, -- 2262
				"combat:shot_enemy", -- 2262
				e.tick, -- 2262
				e.seq, -- 2262
				{pan = pan} -- 2262
			) -- 2262
		end -- 2262
		if not p.childMode and Content:exist("assets/audio/npc/zhoushu_hurt.ogg") then -- 2264
			self:playNpcCue( -- 2265
				"npc:zhoushu_hurt", -- 2265
				"assets/audio/npc/zhoushu_hurt.ogg", -- 2265
				0.66, -- 2265
				0, -- 2265
				220, -- 2265
				"voice" -- 2265
			) -- 2265
		end -- 2265
		return -- 2267
	end -- 2267
	if name == "gateFailed" then -- 2269
		if Content:exist("assets/audio/combat/campaign_failed.ogg") then -- 2270
			self:playOnce( -- 2271
				key .. ":fail", -- 2271
				"sfx", -- 2271
				"assets/audio/combat/campaign_failed.ogg", -- 2271
				0.86, -- 2271
				"combat:gate_failed", -- 2271
				e.tick, -- 2271
				e.seq -- 2271
			) -- 2271
		end -- 2271
		return -- 2273
	end -- 2273
	if name == "campaignFailed" then -- 2275
		self:playOnce( -- 2276
			key, -- 2276
			"sfx", -- 2276
			resolveExisting("assets/audio/combat/campaign_failed.ogg", "assets/audio/combat/actor_hit.ogg"), -- 2276
			0.88, -- 2276
			"combat:campaign_failed", -- 2276
			e.tick, -- 2276
			e.seq -- 2276
		) -- 2276
		return -- 2277
	end -- 2277
	if name == "gateRestart" then -- 2279
		self:playOnce( -- 2280
			key, -- 2280
			"sfx", -- 2280
			"assets/audio/combat/gate_winch_start.ogg", -- 2280
			0.82, -- 2280
			"gate:winch_restart", -- 2280
			e.tick, -- 2280
			e.seq -- 2280
		) -- 2280
		return -- 2281
	end -- 2281
	if name == "bottleThrown" then -- 2283
		self:playOnce( -- 2284
			key, -- 2284
			"sfx", -- 2284
			"assets/audio/foley/bottle_throw.ogg", -- 2284
			0.78, -- 2284
			"bottle:thrown", -- 2284
			e.tick, -- 2284
			e.seq, -- 2284
			{pan = self:panForWorldX(p.player.x)} -- 2284
		) -- 2284
		return -- 2285
	end -- 2285
	if name == "bottleLanded" then -- 2287
		local surface = "brick" -- 2288
		local landX = type(e.data.x) == "number" and e.data.x or p.bottleLandX -- 2289
		if type(e.data.surface) == "string" then -- 2290
			surface = e.data.surface -- 2291
		elseif p.room.key == "village" then -- 2292
			if math.abs(landX - (p.ox + VILLAGE_BASIN_OFFSET_X)) <= VILLAGE_BASIN_HIT_RADIUS then -- 2293
				surface = "iron" -- 2294
			elseif p.room.softX ~= nil and math.abs(landX - p.room.softX) <= VILLAGE_SOFT_HIT_RADIUS then -- 2295
				surface = "soft" -- 2296
			end -- 2296
		end -- 2296
		local path = surface == "iron" and "assets/audio/child/bottle_iron.ogg" or (surface == "soft" and "assets/audio/child/bottle_soft.ogg" or "assets/audio/child/bottle_brick.ogg") -- 2299
		self:playOnce( -- 2302
			key, -- 2302
			"sfx", -- 2302
			path, -- 2302
			0.9, -- 2302
			"bottle:" .. surface, -- 2302
			e.tick, -- 2302
			e.seq, -- 2302
			{pan = self:panForWorldX(landX)} -- 2302
		) -- 2302
		return -- 2303
	end -- 2303
	if name == "cartDocked" then -- 2305
		self:playOnce( -- 2306
			key, -- 2306
			"sfx", -- 2306
			"assets/audio/child/cart_dock.ogg", -- 2306
			0.88, -- 2306
			"cart:docked", -- 2306
			e.tick, -- 2306
			e.seq, -- 2306
			{pan = self:panFromData(e, p.cartAxle)} -- 2306
		) -- 2306
		return -- 2307
	end -- 2307
	if name == "fearChanged" then -- 2309
		local fear = type(e.data.fear) == "number" and e.data.fear or 0 -- 2310
		if fear >= 3 then -- 2311
			self:playOnce( -- 2312
				key, -- 2312
				"sfx", -- 2312
				"assets/audio/foley/fear_freeze.ogg", -- 2312
				0.84, -- 2312
				"escort:fear_freeze", -- 2312
				e.tick, -- 2312
				e.seq -- 2312
			) -- 2312
		elseif e.data.exposed == true then -- 2313
			self:playOnce( -- 2314
				key, -- 2314
				"sfx", -- 2314
				"assets/audio/foley/fear_gasp.ogg", -- 2314
				0.78, -- 2314
				"escort:fear_gasp", -- 2314
				e.tick, -- 2314
				e.seq -- 2314
			) -- 2314
		end -- 2314
		return -- 2316
	end -- 2316
	if name == "pickup" then -- 2318
		local kind = type(e.data.kind) == "string" and e.data.kind or "gear" -- 2319
		local pickPath = "assets/audio/interact/pickup_gear.ogg" -- 2320
		if kind == "bell" then -- 2321
			pickPath = "assets/audio/interact/pickup_bell.ogg" -- 2322
		elseif kind == "wood" or kind == "scrap" or kind == "wedge" then -- 2323
			pickPath = "assets/audio/interact/pickup_wood.ogg" -- 2324
		end -- 2324
		self:playOnce( -- 2326
			key, -- 2326
			"sfx", -- 2326
			pickPath, -- 2326
			0.8, -- 2326
			"interact:pickup:" .. kind, -- 2326
			e.tick, -- 2326
			e.seq, -- 2326
			{pan = self:panFromData(e)} -- 2326
		) -- 2326
		return -- 2327
	end -- 2327
	if name == "pickupRejected" then -- 2329
		self:playOnce( -- 2330
			key, -- 2330
			"sfx", -- 2330
			"assets/audio/interact/pickup_rejected.ogg", -- 2330
			0.68, -- 2330
			"interact:pickup_rejected", -- 2330
			e.tick, -- 2330
			e.seq -- 2330
		) -- 2330
		return -- 2331
	end -- 2331
	if name == "craftStart" then -- 2333
		self:playOnce( -- 2334
			key, -- 2334
			"sfx", -- 2334
			"assets/audio/interact/wedge_craft_loop.ogg", -- 2334
			0.72, -- 2334
			"craft:start", -- 2334
			e.tick, -- 2334
			e.seq -- 2334
		) -- 2334
		return -- 2335
	end -- 2335
	if name == "craftDone" or name == "benchCraft" then -- 2337
		local recipeTag = type(e.data.recipeId) == "string" and ":" .. e.data.recipeId or (type(e.data.weapon) == "string" and ":" .. e.data.weapon or "") -- 2338
		self:playOnce( -- 2341
			key, -- 2341
			"sfx", -- 2341
			"assets/audio/combat/craft_done.ogg", -- 2341
			0.88, -- 2341
			"craft:done" .. recipeTag, -- 2341
			e.tick, -- 2341
			e.seq -- 2341
		) -- 2341
		return -- 2342
	end -- 2342
	if name == "benchOpen" then -- 2344
		self:playOnce( -- 2345
			key, -- 2345
			"sfx", -- 2345
			"assets/audio/interact/bench_open.ogg", -- 2345
			0.76, -- 2345
			"bench:open", -- 2345
			e.tick, -- 2345
			e.seq -- 2345
		) -- 2345
		return -- 2346
	end -- 2346
	if name == "benchClose" then -- 2348
		self:playOnce( -- 2349
			key, -- 2349
			"sfx", -- 2349
			"assets/audio/interact/bench_close.ogg", -- 2349
			0.7, -- 2349
			"bench:close", -- 2349
			e.tick, -- 2349
			e.seq -- 2349
		) -- 2349
		return -- 2350
	end -- 2350
	if name == "benchEquip" then -- 2352
		self:playOnce( -- 2353
			key, -- 2353
			"sfx", -- 2353
			"assets/audio/interact/bench_equip.ogg", -- 2353
			0.8, -- 2353
			"bench:equip", -- 2353
			e.tick, -- 2353
			e.seq -- 2353
		) -- 2353
		return -- 2354
	end -- 2354
	if name == "benchRejected" then -- 2356
		local recipeTag = type(e.data.recipeId) == "string" and ":" .. e.data.recipeId or "" -- 2357
		self:playOnce( -- 2358
			key, -- 2358
			"sfx", -- 2358
			"assets/audio/combat/craft_insufficient.ogg", -- 2358
			0.76, -- 2358
			"craft:insufficient" .. recipeTag, -- 2358
			e.tick, -- 2358
			e.seq -- 2358
		) -- 2358
		return -- 2359
	end -- 2359
	if name == "propBroken" then -- 2361
		local phase = type(e.data.phase) == "string" and e.data.phase or "broken" -- 2362
		local propPath = phase == "crack" and "assets/audio/combat/prop_crack.ogg" or "assets/audio/combat/prop_break.ogg" -- 2363
		self:playOnce( -- 2364
			key, -- 2364
			"sfx", -- 2364
			propPath, -- 2364
			0.84, -- 2364
			"combat:prop_" .. phase, -- 2364
			e.tick, -- 2364
			e.seq, -- 2364
			{pan = self:panFromData(e)} -- 2364
		) -- 2364
		return -- 2365
	end -- 2365
	if name == "interactUsed" then -- 2367
		local kind = type(e.data.kind) == "string" and e.data.kind or "" -- 2368
		local path = "" -- 2369
		if kind == "wedge" then -- 2370
			path = "assets/audio/interact/wedge_place.ogg" -- 2370
		elseif kind == "ammo" then -- 2371
			path = "assets/audio/interact/ammo_quickload.ogg" -- 2371
		elseif kind == "shield" then -- 2372
			path = "assets/audio/interact/shield_deploy.ogg" -- 2372
		elseif kind == "pass" then -- 2373
			path = "assets/audio/interact/pass_signal.ogg" -- 2373
		elseif kind == "open_board" then -- 2374
			path = "assets/audio/interact/window_board_drop.ogg" -- 2374
		elseif kind == "lower_curtain" then -- 2375
			path = "assets/audio/interact/curtain_lower.ogg" -- 2375
		elseif kind == "raise_latch" then -- 2376
			path = "assets/audio/interact/latch_raise.ogg" -- 2376
		elseif kind == "bridge" or kind == "drop_bridge" then -- 2377
			path = resolveExisting("assets/audio/interact/window_board_drop.ogg", "assets/audio/interact/latch_raise.ogg") -- 2377
		end -- 2377
		if path ~= "" then -- 2378
			self:playOnce( -- 2379
				key, -- 2379
				"sfx", -- 2379
				path, -- 2379
				0.86, -- 2379
				"interact:" .. kind, -- 2379
				e.tick, -- 2379
				e.seq, -- 2379
				{pan = self:panFromData(e)} -- 2379
			) -- 2379
		end -- 2379
		return -- 2381
	end -- 2381
	if name == "roomChange" then -- 2383
		self:playOnce( -- 2384
			key, -- 2384
			"sfx", -- 2384
			"assets/audio/ui/chapter_banner.ogg", -- 2384
			0.62, -- 2384
			"ui:room_change", -- 2384
			e.tick, -- 2384
			e.seq -- 2384
		) -- 2384
		return -- 2385
	end -- 2385
	if name == "objectiveDone" or name == "segmentDone" then -- 2387
		self:playOnce( -- 2388
			key, -- 2388
			"sfx", -- 2388
			"assets/audio/ui/segment_clear.ogg", -- 2388
			0.74, -- 2388
			"ui:" .. name, -- 2388
			e.tick, -- 2388
			e.seq -- 2388
		) -- 2388
		return -- 2389
	end -- 2389
	if name == "handHeld" then -- 2391
		self:playOnce( -- 2392
			key, -- 2392
			"sfx", -- 2392
			"assets/audio/gate/reunion_hold.ogg", -- 2392
			0.9, -- 2392
			"gate:hand_held", -- 2392
			e.tick, -- 2392
			e.seq -- 2392
		) -- 2392
		return -- 2393
	end -- 2393
	if name == "handRelease" then -- 2395
		self:playOnce( -- 2396
			key, -- 2396
			"sfx", -- 2396
			"assets/audio/gate/reunion_release.ogg", -- 2396
			0.7, -- 2396
			"gate:hand_release", -- 2396
			e.tick, -- 2396
			e.seq -- 2396
		) -- 2396
		return -- 2397
	end -- 2397
	if name == "carryStart" then -- 2399
		self:playOnce( -- 2400
			key, -- 2400
			"sfx", -- 2400
			"assets/audio/combat/carry_start.ogg", -- 2400
			0.82, -- 2400
			"combat:carry_start", -- 2400
			e.tick, -- 2400
			e.seq -- 2400
		) -- 2400
		return -- 2401
	end -- 2401
	if name == "reloadOpen" then -- 2403
		self:playOnce( -- 2404
			key, -- 2404
			"sfx", -- 2404
			"assets/audio/combat/reload_open.ogg", -- 2404
			0.8, -- 2404
			"reload:open", -- 2404
			e.tick, -- 2404
			e.seq -- 2404
		) -- 2404
		return -- 2405
	end -- 2405
	if name == "reloadNode" then -- 2407
		local nodeTag = type(e.data.node) == "number" and "" .. tostring(e.data.node) or "0" -- 2408
		local plen = type(e.data.pathLength) == "number" and math.max( -- 2409
			1, -- 2409
			math.min( -- 2409
				6, -- 2409
				math.floor(e.data.pathLength) -- 2409
			) -- 2409
		) or 1 -- 2409
		local nodePath = resolveExisting( -- 2410
			("assets/audio/combat/reload_node_" .. tostring(plen)) .. ".ogg", -- 2410
			"assets/audio/combat/reload_node.ogg" -- 2410
		) -- 2410
		self:playOnce( -- 2411
			key, -- 2411
			"sfx", -- 2411
			nodePath, -- 2411
			0.78, -- 2411
			"reload:node:" .. nodeTag, -- 2411
			e.tick, -- 2411
			e.seq -- 2411
		) -- 2411
		return -- 2412
	end -- 2412
	if name == "reloadInvalid" then -- 2414
		self:playOnce( -- 2415
			key, -- 2415
			"sfx", -- 2415
			"assets/audio/combat/reload_invalid.ogg", -- 2415
			0.72, -- 2415
			"reload:invalid", -- 2415
			e.tick, -- 2415
			e.seq -- 2415
		) -- 2415
		return -- 2416
	end -- 2416
	if name == "reloadSolved" then -- 2418
		local eff = type(e.data.effect) == "string" and e.data.effect or "push" -- 2419
		self:playOnce( -- 2420
			key, -- 2420
			"sfx", -- 2420
			"assets/audio/combat/reload_solved.ogg", -- 2420
			0.9, -- 2420
			"reload:solved:" .. eff, -- 2420
			e.tick, -- 2420
			e.seq -- 2420
		) -- 2420
		return -- 2421
	end -- 2421
	if name == "reloadTimeout" then -- 2423
		self:playOnce( -- 2424
			key, -- 2424
			"sfx", -- 2424
			"assets/audio/combat/reload_timeout.ogg", -- 2424
			0.78, -- 2424
			"reload:timeout", -- 2424
			e.tick, -- 2424
			e.seq -- 2424
		) -- 2424
		return -- 2425
	end -- 2425
	if name == "reloadApplied" then -- 2427
		local eff = type(e.data.effect) == "string" and e.data.effect or "push" -- 2428
		local fxPath = eff == "echo" and "assets/audio/combat/reload_fx_echo.ogg" or (eff == "light" and "assets/audio/combat/reload_fx_light.ogg" or "assets/audio/combat/reload_fx_push.ogg") -- 2429
		self:playOnce( -- 2432
			key, -- 2432
			"sfx", -- 2432
			fxPath, -- 2432
			0.84, -- 2432
			"reload:applied:" .. eff, -- 2432
			e.tick, -- 2432
			e.seq, -- 2432
			{pan = self:panFromData(e)} -- 2432
		) -- 2432
		return -- 2433
	end -- 2433
	if name == "artifactFound" then -- 2435
		self:playOnce( -- 2436
			key, -- 2436
			"sfx", -- 2436
			"assets/audio/museum/artifact_pickup.ogg", -- 2436
			0.88, -- 2436
			"museum:artifact_found", -- 2436
			e.tick, -- 2436
			e.seq -- 2436
		) -- 2436
		return -- 2437
	end -- 2437
	if name == "museumStep" then -- 2439
		local step = type(e.data.step) == "string" and e.data.step or "" -- 2440
		local cnt = type(e.data.count) == "number" and e.data.count or 1 -- 2441
		if step == "cabinet" then -- 2442
			self:playOnce( -- 2443
				key, -- 2443
				"sfx", -- 2443
				"assets/audio/museum/weapon_holster.ogg", -- 2443
				0.78, -- 2443
				"museum:step:cabinet", -- 2443
				e.tick, -- 2443
				e.seq -- 2443
			) -- 2443
		elseif step == "hall" then -- 2444
			self:playOnce( -- 2445
				key, -- 2445
				"sfx", -- 2445
				"assets/audio/museum/child_steps_echo.ogg", -- 2445
				0.76, -- 2445
				"museum:step:hall", -- 2445
				e.tick, -- 2445
				e.seq -- 2445
			) -- 2445
		elseif step == "lamp" then -- 2446
			self:playOnce( -- 2447
				key, -- 2447
				"sfx", -- 2447
				"assets/audio/museum/lamp_turn.ogg", -- 2447
				0.82, -- 2447
				"museum:step:lamp", -- 2447
				e.tick, -- 2447
				e.seq -- 2447
			) -- 2447
		elseif step == "knock" then -- 2448
			local knockPath = cnt >= 2 and "assets/audio/museum/knock_cabinet_second.ogg" or "assets/audio/museum/knock_hall_first.ogg" -- 2449
			self:playOnce( -- 2452
				key, -- 2452
				"sfx", -- 2452
				knockPath, -- 2452
				0.9, -- 2452
				"museum:step:knock:" .. tostring(cnt), -- 2452
				e.tick, -- 2452
				e.seq -- 2452
			) -- 2452
		end -- 2452
		return -- 2454
	end -- 2454
	if name == "museumDone" then -- 2456
		self:playOnce( -- 2457
			key, -- 2457
			"voice", -- 2457
			"assets/audio/museum/line_dawn.ogg", -- 2457
			0.88, -- 2457
			"museum:done", -- 2457
			e.tick, -- 2457
			e.seq -- 2457
		) -- 2457
		return -- 2458
	end -- 2458
	if name == "storyBeat" then -- 2460
		local beat = type(e.data.beat) == "string" and e.data.beat or "" -- 2461
		local pan = self:panFromData(e) -- 2462
		if beat == "red_cart" then -- 2463
			self:playOnce( -- 2464
				key, -- 2464
				"sfx", -- 2464
				"assets/audio/child/cart_dock.ogg", -- 2464
				0.84, -- 2464
				"story:red_cart", -- 2464
				e.tick, -- 2464
				e.seq, -- 2464
				{pan = pan} -- 2464
			) -- 2464
		elseif beat == "red_cart_memory" then -- 2465
			self:playOnce( -- 2466
				key, -- 2466
				"sfx", -- 2466
				"assets/audio/child/sewing_memory.ogg", -- 2466
				0.86, -- 2466
				"story:red_cart_memory", -- 2466
				e.tick, -- 2466
				e.seq -- 2466
			) -- 2466
		elseif beat == "footstep_near" then -- 2467
			local pNear = resolveExisting("assets/audio/foley/step_scavenger_1.ogg", "assets/audio/museum/hall_footstep.ogg") -- 2468
			self:playOnce( -- 2469
				key, -- 2469
				"sfx", -- 2469
				pNear, -- 2469
				0.76, -- 2469
				"story:footstep_near", -- 2469
				e.tick, -- 2469
				e.seq, -- 2469
				{pan = pan} -- 2469
			) -- 2469
		elseif beat == "footstep_far" then -- 2470
			local pFar = resolveExisting("assets/audio/foley/step_scavenger_2.ogg", "assets/audio/museum/hall_footstep.ogg") -- 2471
			self:playOnce( -- 2472
				key, -- 2472
				"sfx", -- 2472
				pFar, -- 2472
				0.36, -- 2472
				"story:footstep_far", -- 2472
				e.tick, -- 2472
				e.seq, -- 2472
				{pan = pan} -- 2472
			) -- 2472
		elseif beat == "ditch" or beat == "path_burrow" then -- 2473
			self:playOnce( -- 2474
				key, -- 2474
				"sfx", -- 2474
				"assets/audio/child/twig_snap.ogg", -- 2474
				0.76, -- 2474
				"story:" .. beat, -- 2474
				e.tick, -- 2474
				e.seq, -- 2474
				{pan = pan} -- 2474
			) -- 2474
		elseif beat == "path_ditch" then -- 2475
			self:playOnce( -- 2476
				key, -- 2476
				"sfx", -- 2476
				"assets/audio/child/dog_step.ogg", -- 2476
				0.78, -- 2476
				"story:path_ditch", -- 2476
				e.tick, -- 2476
				e.seq, -- 2476
				{pan = pan} -- 2476
			) -- 2476
		elseif beat == "water_lantern" then -- 2477
			self:playOnce( -- 2478
				key, -- 2478
				"sfx", -- 2478
				"assets/audio/tower/lamp_move.ogg", -- 2478
				0.74, -- 2478
				"story:water_lantern", -- 2478
				e.tick, -- 2478
				e.seq -- 2478
			) -- 2478
		elseif beat == "tower_door" then -- 2479
			self:playOnce( -- 2480
				key, -- 2480
				"sfx", -- 2480
				"assets/audio/tower/door_open.ogg", -- 2480
				0.78, -- 2480
				"story:tower_door", -- 2480
				e.tick, -- 2480
				e.seq -- 2480
			) -- 2480
		elseif beat == "tower_threshold" then -- 2481
			local pStep = resolveExisting("assets/audio/foley/step_child_stone_1.ogg", "assets/audio/museum/hall_footstep.ogg") -- 2482
			self:playOnce( -- 2483
				key, -- 2483
				"sfx", -- 2483
				pStep, -- 2483
				0.68, -- 2483
				"story:tower_threshold", -- 2483
				e.tick, -- 2483
				e.seq -- 2483
			) -- 2483
		elseif beat == "tower_handover" then -- 2484
			self:playOnce( -- 2485
				key, -- 2485
				"sfx", -- 2485
				"assets/audio/tower/needle_case_place.ogg", -- 2485
				0.86, -- 2485
				"story:tower_handover", -- 2485
				e.tick, -- 2485
				e.seq -- 2485
			) -- 2485
		elseif beat == "talent_picked" then -- 2486
			local pTal = resolveExisting("assets/audio/ui/talent_pick.ogg", "assets/audio/combat/reload_solved.ogg") -- 2487
			self:playOnce( -- 2488
				key, -- 2488
				"sfx", -- 2488
				pTal, -- 2488
				0.82, -- 2488
				"story:talent_picked", -- 2488
				e.tick, -- 2488
				e.seq -- 2488
			) -- 2488
		end -- 2488
	end -- 2488
end -- 2161
function AudioDirector.prototype.hasPlayed(self, dedupeKey) -- 2493
	return self.dedupeSet[dedupeKey] == true -- 2494
end -- 2493
function AudioDirector.prototype.getPlayLog(self) -- 2497
	return self.playLog -- 2498
end -- 2497
function AudioDirector.prototype.getLastEntry(self) -- 2501
	if #self.playLog == 0 then -- 2502
		return nil -- 2503
	end -- 2503
	return self.playLog[#self.playLog] -- 2505
end -- 2501
function AudioDirector.prototype.clearPlayLog(self) -- 2508
	self.playLog = {} -- 2509
end -- 2508
function AudioDirector.prototype.getTrackList(self) -- 2512
	return ALL_TRACKS -- 2513
end -- 2512
function AudioDirector.prototype.pruneStoppedSources(self, maxKeep) -- 2516
	local w = 0 -- 2517
	local i = 0 -- 2518
	do -- 2518
		i = 0 -- 2519
		while i < #self.activeSources do -- 2519
			local src = self.activeSources[i + 1] -- 2520
			if src.playing then -- 2521
				self.activeSources[w + 1] = src -- 2522
				w = w + 1 -- 2523
			else -- 2523
				src:removeFromParent(true) -- 2525
			end -- 2525
			i = i + 1 -- 2519
		end -- 2519
	end -- 2519
	__TS__ArraySetLength(self.activeSources, w) -- 2528
	if maxKeep ~= nil and #self.activeSources > maxKeep then -- 2529
		local drop = #self.activeSources - maxKeep -- 2530
		local d = 0 -- 2531
		do -- 2531
			d = 0 -- 2532
			while d < drop do -- 2532
				local old = self.activeSources[d + 1] -- 2533
				old:stop(0) -- 2534
				old:removeFromParent(true) -- 2535
				d = d + 1 -- 2532
			end -- 2532
		end -- 2532
		local k = 0 -- 2537
		do -- 2537
			k = 0 -- 2538
			while k < maxKeep do -- 2538
				self.activeSources[k + 1] = self.activeSources[k + drop + 1] -- 2539
				k = k + 1 -- 2538
			end -- 2538
		end -- 2538
		__TS__ArraySetLength(self.activeSources, maxKeep) -- 2541
	end -- 2541
end -- 2516
function AudioDirector.prototype.pruneStoppedUiSources(self) -- 2545
	local w = 0 -- 2546
	local i = 0 -- 2547
	do -- 2547
		i = 0 -- 2548
		while i < #self.uiSources do -- 2548
			local src = self.uiSources[i + 1] -- 2549
			if src.playing then -- 2550
				self.uiSources[w + 1] = src -- 2551
				w = w + 1 -- 2552
			else -- 2552
				src:removeFromParent(true) -- 2554
			end -- 2554
			i = i + 1 -- 2548
		end -- 2548
	end -- 2548
	__TS__ArraySetLength(self.uiSources, w) -- 2557
end -- 2545
function AudioDirector.prototype.recordLog(self, entry) -- 2560
	local ____self_playLog_27 = self.playLog -- 2561
	____self_playLog_27[#____self_playLog_27 + 1] = entry -- 2561
	if #self.playLog > MAX_PLAY_LOG then -- 2562
		table.remove(self.playLog, 1) -- 2563
	end -- 2563
end -- 2560
return ____exports -- 2560
