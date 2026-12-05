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
	local wasMuffled = self.bgmMuffled -- 666
	local wantMuffle = next < 0.85 -- 667
	if wantMuffle ~= self.bgmMuffled then -- 668
		self.bgmMuffled = wantMuffle -- 669
		self:refreshBgmFilter() -- 670
		if wasMuffled and not wantMuffle then -- 671
			self:diagEvent("slowmo-exit") -- 674
		end -- 674
	end -- 674
	if math.abs(next - self.worldPlaySpeed) < 0.001 then -- 677
		return -- 678
	end -- 678
	self.worldPlaySpeed = next -- 680
	local worldTracks = {"wind", "water", "ambience", "sfx"} -- 684
	local i = 0 -- 685
	do -- 685
		i = 0 -- 686
		while i < #worldTracks do -- 686
			do -- 686
				local bus = self.buses[worldTracks[i + 1]] -- 687
				if bus == nil then -- 688
					goto __continue100 -- 689
				end -- 689
				do -- 689
					pcall(function() -- 689
						if type(bus.fadePlaySpeed) == "function" then -- 692
							bus:fadePlaySpeed(WORLD_SPEED_FADE_SEC, next) -- 693
						else -- 693
							bus.playSpeed = next -- 695
						end -- 695
					end) -- 695
				end -- 695
			end -- 695
			::__continue100:: -- 695
			i = i + 1 -- 686
		end -- 686
	end -- 686
end -- 663
function AudioDirector.prototype.setSpaceMuffled(self, muffled) -- 704
	if self.spaceMuffled == muffled then -- 705
		return -- 706
	end -- 706
	self.spaceMuffled = muffled -- 708
	self:refreshEnvFilter() -- 709
end -- 704
function AudioDirector.prototype.setMenuSubscreenMuffled(self, muffled) -- 713
	if self.menuSubMuffled == muffled then -- 714
		return -- 715
	end -- 715
	self.menuSubMuffled = muffled -- 717
	self:refreshBgmFilter() -- 718
end -- 713
function AudioDirector.prototype.refreshBgmFilter(self) -- 721
	local nextMode = "none" -- 722
	if self.bgmMuffled then -- 723
		nextMode = "slowmo" -- 724
	elseif self.paused then -- 725
		nextMode = "pause" -- 726
	elseif self.menuSubMuffled then -- 727
		nextMode = "menusub" -- 728
	end -- 728
	if nextMode == self.bgmFilterMode then -- 730
		return -- 731
	end -- 731
	self.bgmFilterMode = nextMode -- 733
	if nextMode == "slowmo" then -- 734
		self.bgmFilterAttached = safeSetLowpass( -- 735
			self.bgmBus, -- 735
			true, -- 735
			950, -- 735
			0.18, -- 735
			self.bgmFilterAttached -- 735
		) -- 735
	elseif nextMode == "pause" then -- 736
		self.bgmFilterAttached = safeSetLowpass( -- 737
			self.bgmBus, -- 737
			true, -- 737
			1350, -- 737
			0.22, -- 737
			self.bgmFilterAttached -- 737
		) -- 737
	elseif nextMode == "menusub" then -- 738
		self.bgmFilterAttached = safeSetLowpass( -- 739
			self.bgmBus, -- 739
			true, -- 739
			3600, -- 739
			0.25, -- 739
			self.bgmFilterAttached -- 739
		) -- 739
	else -- 739
		self.bgmFilterAttached = safeSetLowpass( -- 741
			self.bgmBus, -- 741
			false, -- 741
			7900, -- 741
			0.25, -- 741
			self.bgmFilterAttached -- 741
		) -- 741
	end -- 741
end -- 721
function AudioDirector.prototype.refreshEnvFilter(self) -- 745
	local nextMode = "none" -- 746
	if self.paused then -- 747
		nextMode = "pause" -- 748
	elseif self.spaceMuffled then -- 749
		nextMode = "space" -- 750
	end -- 750
	if nextMode == self.envFilterMode then -- 752
		return -- 753
	end -- 753
	self.envFilterMode = nextMode -- 755
	if nextMode == "pause" then -- 756
		self.windFilterAttached = safeSetLowpass( -- 757
			self.buses.wind, -- 757
			true, -- 757
			900, -- 757
			0.22, -- 757
			self.windFilterAttached -- 757
		) -- 757
		self.ambFilterAttached = safeSetLowpass( -- 758
			self.buses.ambience, -- 758
			true, -- 758
			1100, -- 758
			0.22, -- 758
			self.ambFilterAttached -- 758
		) -- 758
		self.waterFilterAttached = safeSetLowpass( -- 759
			self.buses.water, -- 759
			true, -- 759
			1000, -- 759
			0.22, -- 759
			self.waterFilterAttached -- 759
		) -- 759
	elseif nextMode == "space" then -- 760
		self.windFilterAttached = safeSetLowpass( -- 761
			self.buses.wind, -- 761
			true, -- 761
			1100, -- 761
			0.25, -- 761
			self.windFilterAttached -- 761
		) -- 761
		self.ambFilterAttached = safeSetLowpass( -- 762
			self.buses.ambience, -- 762
			true, -- 762
			1450, -- 762
			0.25, -- 762
			self.ambFilterAttached -- 762
		) -- 762
		self.waterFilterAttached = safeSetLowpass( -- 763
			self.buses.water, -- 763
			false, -- 763
			7900, -- 763
			0.25, -- 763
			self.waterFilterAttached -- 763
		) -- 763
	else -- 763
		self.windFilterAttached = safeSetLowpass( -- 765
			self.buses.wind, -- 765
			false, -- 765
			7900, -- 765
			0.25, -- 765
			self.windFilterAttached -- 765
		) -- 765
		self.ambFilterAttached = safeSetLowpass( -- 766
			self.buses.ambience, -- 766
			false, -- 766
			7900, -- 766
			0.25, -- 766
			self.ambFilterAttached -- 766
		) -- 766
		self.waterFilterAttached = safeSetLowpass( -- 767
			self.buses.water, -- 767
			false, -- 767
			7900, -- 767
			0.25, -- 767
			self.waterFilterAttached -- 767
		) -- 767
	end -- 767
end -- 745
function AudioDirector.prototype.effectiveTrackGain(self, track) -- 771
	if self.trackMuted[track] then -- 772
		return 0 -- 773
	end -- 773
	local userCat = track == "voice" and self.userVoiceVol or self.userSfxVol -- 775
	local pauseScale = 1 -- 776
	if self.paused then -- 777
		if track == "sfx" or track == "voice" then -- 778
			pauseScale = 0 -- 779
		else -- 779
			pauseScale = 0.28 -- 782
		end -- 782
	end -- 782
	return clamp01(self.trackVolumes[track] * self.userMasterVol * userCat * pauseScale * self.suspendGain) -- 785
end -- 771
function AudioDirector.prototype.effectiveUiGain(self) -- 788
	if self:isAllMuted() or self.trackMuted.sfx then -- 789
		return 0 -- 790
	end -- 790
	return clamp01(self.userMasterVol * self.userSfxVol * self.suspendGain) -- 792
end -- 788
function AudioDirector.prototype.effectiveBgmGain(self) -- 795
	if self.bgmMuted then -- 796
		return 0 -- 797
	end -- 797
	return clamp01(self.bgmVolume * self.bgmDuckGain * self.bgmPauseGain * self.bgmMenuSubGain * self.userMasterVol * self.userBgmVol * self.suspendGain) -- 799
end -- 795
function AudioDirector.prototype.syncBusGain(self, track) -- 810
	local bus = self.buses[track] -- 811
	local gain = self:effectiveTrackGain(track) -- 812
	if bus ~= nil then -- 813
		if math.abs(self.lastAppliedTrackGain[track] - gain) >= VOL_EPS then -- 814
			bus.volume = gain -- 815
			self.lastAppliedTrackGain[track] = gain -- 816
		end -- 816
		return -- 818
	end -- 818
	self.lastAppliedTrackGain[track] = gain -- 820
	for id in pairs(self.activeLoops) do -- 822
		local e = self.activeLoops[id] -- 823
		if e.track == track and e.source ~= nil then -- 824
			local v = e.volume * gain -- 825
			if math.abs(e.lastAppliedVol - v) >= VOL_EPS then -- 826
				e.source.volume = v -- 827
				e.lastAppliedVol = v -- 828
			end -- 828
		end -- 828
	end -- 828
	for id in pairs(self.sceneAmbSlots) do -- 832
		local e = self.sceneAmbSlots[id] -- 833
		if e.track == track and e.source ~= nil then -- 834
			local v = e.volume * gain -- 835
			if math.abs(e.lastAppliedVol - v) >= VOL_EPS then -- 836
				e.source.volume = v -- 837
				e.lastAppliedVol = v -- 838
			end -- 838
		end -- 838
	end -- 838
	if self.menuAmbSlot ~= nil and self.menuAmbSlot.track == track and self.menuAmbSlot.source ~= nil then -- 842
		local v = self.menuAmbSlot.volume * gain -- 843
		if math.abs(self.menuAmbSlot.lastAppliedVol - v) >= VOL_EPS then -- 844
			self.menuAmbSlot.source.volume = v -- 845
			self.menuAmbSlot.lastAppliedVol = v -- 846
		end -- 846
	end -- 846
end -- 810
function AudioDirector.prototype.syncUiBusGain(self) -- 851
	local gain = self:effectiveUiGain() -- 852
	if self.uiBus ~= nil and math.abs(self.lastAppliedUiBusGain - gain) >= VOL_EPS then -- 853
		self.uiBus.volume = gain -- 854
		self.lastAppliedUiBusGain = gain -- 855
	end -- 855
end -- 851
function AudioDirector.prototype.syncBgmBusGain(self) -- 859
	local gain = self:effectiveBgmGain() -- 860
	if self.bgmBus ~= nil then -- 861
		if math.abs(self.lastAppliedBgmBusGain - gain) >= VOL_EPS then -- 862
			self.bgmBus.volume = gain -- 863
			self.lastAppliedBgmBusGain = gain -- 864
		end -- 864
	else -- 864
		self.lastAppliedBgmBusGain = gain -- 867
		if self.bgmCurrent ~= nil then -- 868
			self:applyBgmSlotGain(self.bgmCurrent) -- 869
		end -- 869
		if self.bgmFading ~= nil then -- 871
			self:applyBgmSlotGain(self.bgmFading) -- 872
		end -- 872
		if self.bgmLayer ~= nil then -- 874
			self:applyBgmLayerGain(self.bgmLayer) -- 875
		end -- 875
	end -- 875
end -- 859
function AudioDirector.prototype.syncAllBusGains(self) -- 880
	local i = 0 -- 881
	do -- 881
		i = 0 -- 882
		while i < #ALL_TRACKS do -- 882
			self:syncBusGain(ALL_TRACKS[i + 1]) -- 883
			i = i + 1 -- 882
		end -- 882
	end -- 882
	self:syncBgmBusGain() -- 885
	self:syncUiBusGain() -- 886
end -- 880
function AudioDirector.prototype.applyBgmSlotGain(self, slot) -- 889
	if slot.source == nil then -- 890
		return -- 891
	end -- 891
	local cueVol = clamp01(slot.baseVolume * slot.currentFade) -- 893
	local target = self.bgmBus ~= nil and cueVol or cueVol * self:effectiveBgmGain() -- 894
	if math.abs(slot.lastAppliedVol - target) >= VOL_EPS then -- 895
		slot.source.volume = target -- 896
		slot.lastAppliedVol = target -- 897
	end -- 897
end -- 889
function AudioDirector.prototype.applyBgmLayerGain(self, layer) -- 901
	if layer.source == nil then -- 902
		return -- 903
	end -- 903
	local cueVol = clamp01(layer.baseVolume * layer.currentMix) -- 905
	local target = self.bgmBus ~= nil and cueVol or cueVol * self:effectiveBgmGain() -- 906
	if math.abs(layer.lastAppliedVol - target) >= VOL_EPS then -- 907
		layer.source.volume = target -- 908
		layer.lastAppliedVol = target -- 909
	end -- 909
end -- 901
function AudioDirector.prototype.startBgmSlotSource(self, slot) -- 913
	if slot.path == "" or not Content:exist(slot.path) then -- 914
		return false -- 915
	end -- 915
	local src = safeCreateSource(slot.path, false, self.bgmBus) -- 917
	if src ~= nil then -- 918
		src.looping = slot.looping -- 919
		if slot.looping and slot.loopPoint > 0.01 then -- 920
			do -- 920
				pcall(function() -- 920
					src:setLoopPoint(slot.loopPoint) -- 922
				end) -- 922
			end -- 922
		end -- 922
		do -- 922
			pcall(function() -- 922
				src:setProtected(true) -- 928
			end) -- 928
		end -- 928
		slot.source = src -- 932
		local initFade = math.max(0.001, slot.currentFade) -- 934
		local initCue = clamp01(slot.baseVolume * initFade) -- 935
		local initVol = self.bgmBus ~= nil and initCue or initCue * self:effectiveBgmGain() -- 936
		src.volume = math.max(0.001, initVol) -- 937
		slot.lastAppliedVol = src.volume -- 938
		if self.hostNode ~= nil then -- 939
			src:addTo(self.hostNode) -- 940
		end -- 940
		local ok = safePlayBackground(src) -- 942
		if ok then -- 943
			return true -- 944
		end -- 944
		src:removeFromParent(true) -- 946
		slot.source = nil -- 947
	end -- 947
	local h = safeAudioPlay(slot.path, slot.looping) -- 949
	if h > 0 then -- 950
		slot.handler = h -- 951
		return true -- 952
	end -- 952
	return false -- 954
end -- 913
function AudioDirector.prototype.startBgmLayerSource(self, layer) -- 957
	if layer.path == "" or not Content:exist(layer.path) then -- 958
		return false -- 959
	end -- 959
	local src = safeCreateSource(layer.path, false, self.bgmBus) -- 961
	if src ~= nil then -- 962
		src.looping = true -- 963
		do -- 963
			pcall(function() -- 963
				src:setProtected(true) -- 965
			end) -- 965
		end -- 965
		layer.source = src -- 969
		src.volume = 0.001 -- 970
		layer.lastAppliedVol = 0.001 -- 971
		if self.hostNode ~= nil then -- 972
			src:addTo(self.hostNode) -- 973
		end -- 973
		local ok = safePlayBackground(src) -- 975
		if ok then -- 976
			return true -- 977
		end -- 977
		src:removeFromParent(true) -- 979
		layer.source = nil -- 980
	end -- 980
	return false -- 982
end -- 957
function AudioDirector.prototype.disposeBgmSlot(self, slot, fadeSec) -- 985
	if fadeSec == nil then -- 985
		fadeSec = 0 -- 985
	end -- 985
	if slot == nil then -- 986
		return -- 987
	end -- 987
	if slot.source ~= nil then -- 989
		do -- 989
			pcall(function() -- 989
				slot.source:stop(fadeSec) -- 991
			end) -- 991
		end -- 991
		slot.source:removeFromParent(true) -- 995
		slot.source = nil -- 996
	end -- 996
	if slot.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 998
		Audio:stop(slot.handler) -- 999
		slot.handler = nil -- 1000
	end -- 1000
end -- 985
function AudioDirector.prototype.retireBgmSlot(self, slot, fadeSec) -- 1008
	if slot == nil then -- 1009
		return -- 1010
	end -- 1010
	local fade = math.max(0.03, fadeSec) -- 1012
	if slot.source ~= nil then -- 1013
		do -- 1013
			pcall(function() -- 1013
				slot.source:stop(fade) -- 1015
			end) -- 1015
		end -- 1015
		local ____self_retiringBgm_0 = self.retiringBgm -- 1019
		____self_retiringBgm_0[#____self_retiringBgm_0 + 1] = {source = slot.source, handler = nil, removeAt = self.clockSec + fade + 0.15} -- 1019
		slot.source = nil -- 1020
	end -- 1020
	if slot.handler ~= nil then -- 1022
		local ____self_retiringBgm_1 = self.retiringBgm -- 1023
		____self_retiringBgm_1[#____self_retiringBgm_1 + 1] = {source = nil, handler = slot.handler, removeAt = self.clockSec + fade + 0.15} -- 1023
		slot.handler = nil -- 1024
	end -- 1024
end -- 1008
function AudioDirector.prototype.sweepRetiringBgm(self) -- 1028
	if #self.retiringBgm == 0 then -- 1029
		return -- 1030
	end -- 1030
	local w = 0 -- 1032
	do -- 1032
		local i = 0 -- 1033
		while i < #self.retiringBgm do -- 1033
			do -- 1033
				local r = self.retiringBgm[i + 1] -- 1034
				if self.clockSec < r.removeAt then -- 1035
					self.retiringBgm[w + 1] = r -- 1036
					w = w + 1 -- 1037
					goto __continue193 -- 1038
				end -- 1038
				if r.source ~= nil then -- 1040
					do -- 1040
						pcall(function() -- 1040
							r.source:removeFromParent(true) -- 1042
						end) -- 1042
					end -- 1042
				end -- 1042
				if r.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1047
					do -- 1047
						pcall(function() -- 1047
							Audio:stop(r.handler) -- 1049
						end) -- 1049
					end -- 1049
				end -- 1049
			end -- 1049
			::__continue193:: -- 1049
			i = i + 1 -- 1033
		end -- 1033
	end -- 1033
	__TS__ArraySetLength(self.retiringBgm, w) -- 1055
end -- 1028
function AudioDirector.prototype.retryStalledBgm(self) -- 1062
	local slot = self.bgmCurrent -- 1063
	if slot == nil or slot.source ~= nil or slot.handler ~= nil then -- 1064
		return -- 1065
	end -- 1065
	if slot.retryAt < 0 or self.clockSec < slot.retryAt then -- 1067
		return -- 1068
	end -- 1068
	if slot.retryCount >= BGM_MAX_RETRY then -- 1070
		slot.retryAt = -1 -- 1071
		return -- 1072
	end -- 1072
	slot.retryCount = slot.retryCount + 1 -- 1074
	slot.retryAt = self.clockSec + BGM_RETRY_DELAY_SEC -- 1075
	local ok = self:startBgmSlotSource(slot) -- 1076
	self:diagLog( -- 1077
		"warn", -- 1077
		(((((("bgm retry " .. tostring(slot.retryCount)) .. "/") .. tostring(BGM_MAX_RETRY)) .. " ") .. slot.id) .. " ok=") .. tostring(ok) -- 1077
	) -- 1077
end -- 1062
function AudioDirector.prototype.noteFrameHealth(self, paused) -- 1084
	if paused or self.appSuspended or self.suspendGain <= 0.001 then -- 1085
		self.healthStallFrames = 0 -- 1086
		return -- 1087
	end -- 1087
	local slot = self.bgmCurrent -- 1089
	if slot == nil or not slot.looping then -- 1090
		self.healthStallFrames = 0 -- 1092
		return -- 1093
	end -- 1093
	local dead = slot.source == nil and slot.handler == nil -- 1095
	local silent = slot.source ~= nil and not slot.source.playing -- 1096
	local lowFade = self.bgmFadeDuration <= 0.01 and slot.currentFade < 0.05 -- 1097
	if not dead and not silent and not lowFade then -- 1098
		self.healthStallFrames = 0 -- 1099
		return -- 1100
	end -- 1100
	self.healthStallFrames = self.healthStallFrames + 1 -- 1102
	if self.healthStallFrames < AUDIO_HEALTH_FRAMES then -- 1103
		return -- 1104
	end -- 1104
	self.healthStallFrames = 0 -- 1106
	self:diagLog( -- 1107
		"warn", -- 1108
		(((((((((("bgm stalled: id=" .. slot.id) .. " dead=") .. tostring(dead)) .. " silent=") .. tostring(silent)) .. " fade=") .. __TS__NumberToFixed(slot.currentFade, 3)) .. " paused=") .. tostring(self.paused)) .. " suspended=") .. tostring(self.appSuspended) -- 1109
	) -- 1109
	self:recoverBgm() -- 1112
end -- 1084
function AudioDirector.prototype.recoverBgm(self) -- 1116
	local slot = self.bgmCurrent -- 1117
	if slot == nil then -- 1118
		return false -- 1119
	end -- 1119
	if slot.source ~= nil then -- 1121
		do -- 1121
			pcall(function() -- 1121
				slot.source:stop(0.05) -- 1123
			end) -- 1123
		end -- 1123
		slot.source:removeFromParent(true) -- 1127
		slot.source = nil -- 1128
	end -- 1128
	slot.handler = nil -- 1130
	slot.retryAt = -1 -- 1131
	slot.retryCount = 0 -- 1132
	if slot.currentFade < 0.05 then -- 1133
		slot.currentFade = 1 -- 1135
		slot.fadeFrom = 1 -- 1136
	end -- 1136
	local ok = self:startBgmSlotSource(slot) -- 1138
	self:applyBgmSlotGain(slot) -- 1139
	self:diagLog( -- 1140
		"warn", -- 1140
		(("bgm recovered: id=" .. slot.id) .. " ok=") .. tostring(ok) -- 1140
	) -- 1140
	return ok -- 1141
end -- 1116
function AudioDirector.prototype.diagLog(self, tag, message) -- 1145
	local line = (((("[t=" .. __TS__NumberToFixed(self.clockSec, 2)) .. "][") .. tag) .. "] ") .. message -- 1146
	local ____self_diagLines_2 = self.diagLines -- 1147
	____self_diagLines_2[#____self_diagLines_2 + 1] = line -- 1147
	self.diagDirty = true -- 1148
	if #self.diagLines > AUDIO_DIAG_MAX_LINES then -- 1149
		table.remove(self.diagLines, 1) -- 1150
	end -- 1150
end -- 1145
function AudioDirector.prototype.diagEvent(self, message) -- 1155
	self:diagLog( -- 1156
		"app", -- 1156
		(((((((((message .. " paused=") .. tostring(self.paused)) .. " suspended=") .. tostring(self.appSuspended)) .. " bgm=") .. (self.bgmCurrent ~= nil and self.bgmCurrent.id or "-")) .. " fade=") .. (self.bgmCurrent ~= nil and __TS__NumberToFixed(self.bgmCurrent.currentFade, 3) or "-")) .. " speed=") .. __TS__NumberToFixed(self.worldPlaySpeed, 2) -- 1156
	) -- 1156
end -- 1155
function AudioDirector.prototype.flushDiag(self) -- 1163
	if #self.diagLines == 0 or not self.diagDirty then -- 1164
		return -- 1165
	end -- 1165
	self.diagDirty = false -- 1167
	self.lastDiagFlushSec = self.clockSec -- 1168
	do -- 1168
		pcall(function() -- 1168
			Content:save( -- 1170
				AUDIO_DIAG_FILE, -- 1170
				table.concat(self.diagLines, "\n") .. "\n" -- 1170
			) -- 1170
		end) -- 1170
	end -- 1170
end -- 1163
function AudioDirector.prototype.maybeFlushDiag(self) -- 1176
	if self.diagDirty and self.clockSec - self.lastDiagFlushSec >= 2 then -- 1177
		self:flushDiag() -- 1178
	end -- 1178
end -- 1176
function AudioDirector.prototype.disposeBgmLayer(self, layer) -- 1182
	if layer == nil then -- 1183
		return -- 1184
	end -- 1184
	if layer.source ~= nil then -- 1186
		do -- 1186
			pcall(function() -- 1186
				layer.source:stop(0) -- 1188
			end) -- 1188
		end -- 1188
		layer.source:removeFromParent(true) -- 1192
		layer.source = nil -- 1193
	end -- 1193
	if layer.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1195
		Audio:stop(layer.handler) -- 1196
		layer.handler = nil -- 1197
	end -- 1197
end -- 1182
function AudioDirector.prototype.playBgm(self, id, path, opts) -- 1206
	local vol = clamp01(opts and opts.volume or 0.85) -- 1207
	local fadeIn = math.max(0, opts and opts.fadeIn or 1.4) -- 1208
	local ____temp_9 = opts and opts.looping -- 1209
	if ____temp_9 == nil then -- 1209
		____temp_9 = true -- 1209
	end -- 1209
	local looping = ____temp_9 -- 1209
	local loopPoint = math.max(0, opts and opts.loopPoint or 0) -- 1210
	local restart = (opts and opts.restart) == true -- 1211
	if not restart and self.bgmCurrent ~= nil and self.bgmCurrent.id == id and self.bgmCurrent.path == path then -- 1213
		if math.abs(self.bgmCurrent.baseVolume - vol) >= VOL_EPS then -- 1214
			self.bgmCurrent.baseVolume = vol -- 1215
			self:applyBgmSlotGain(self.bgmCurrent) -- 1216
		end -- 1216
		if self.bgmCurrent.source == nil and self.bgmCurrent.handler == nil and self.bgmCurrent.retryAt < 0 and self.bgmCurrent.retryCount < BGM_MAX_RETRY then -- 1219
			self.bgmCurrent.retryAt = self.clockSec + 0.05 -- 1221
		end -- 1221
		return false -- 1223
	end -- 1223
	if self.bgmFading ~= nil then -- 1227
		self:retireBgmSlot(self.bgmFading, 0.25) -- 1228
		self.bgmFading = nil -- 1229
	end -- 1229
	if self.bgmCurrent ~= nil then -- 1231
		if fadeIn > 0.05 then -- 1232
			local outgoing = self.bgmCurrent -- 1233
			outgoing.fadeFrom = math.max(0.001, outgoing.currentFade) -- 1234
			self.bgmFading = outgoing -- 1235
		else -- 1235
			self:retireBgmSlot( -- 1237
				self.bgmCurrent, -- 1237
				math.max(0.05, opts and opts.fadeOut or 0.25) -- 1237
			) -- 1237
		end -- 1237
		self.bgmCurrent = nil -- 1239
	end -- 1239
	local startFade = fadeIn > 0.05 and 0.001 or 1 -- 1242
	local nextSlot = { -- 1243
		id = id, -- 1244
		path = path, -- 1245
		baseVolume = vol, -- 1246
		currentFade = startFade, -- 1247
		lastAppliedVol = -1, -- 1248
		looping = looping, -- 1249
		loopPoint = loopPoint, -- 1250
		source = nil, -- 1251
		handler = nil, -- 1252
		fadeFrom = startFade, -- 1253
		retryAt = -1, -- 1254
		retryCount = 0 -- 1255
	} -- 1255
	local playedBackend = self:startBgmSlotSource(nextSlot) -- 1257
	if not playedBackend then -- 1258
		nextSlot.retryAt = self.clockSec + BGM_RETRY_DELAY_SEC -- 1260
		self:diagLog("warn", "bgm start failed, retry queued: " .. id) -- 1261
	end -- 1261
	self.bgmCurrent = nextSlot -- 1263
	self.bgmFadeDuration = fadeIn -- 1264
	self.bgmFadeTimer = 0 -- 1265
	local ____self_bgmLog_16 = self.bgmLog -- 1267
	____self_bgmLog_16[#____self_bgmLog_16 + 1] = { -- 1267
		id = id, -- 1267
		path = path, -- 1267
		looping = looping, -- 1267
		loopPoint = loopPoint, -- 1267
		playedBackend = playedBackend -- 1267
	} -- 1267
	if #self.bgmLog > MAX_BGM_LOG then -- 1268
		table.remove(self.bgmLog, 1) -- 1269
	end -- 1269
	return true -- 1271
end -- 1206
function AudioDirector.prototype.stopBgm(self, fadeSec) -- 1274
	if fadeSec == nil then -- 1274
		fadeSec = 1 -- 1274
	end -- 1274
	self:stopBgmLayer(fadeSec) -- 1275
	if self.bgmFading ~= nil then -- 1276
		self:retireBgmSlot(self.bgmFading, 0.2) -- 1277
		self.bgmFading = nil -- 1278
	end -- 1278
	if self.bgmCurrent == nil then -- 1280
		return -- 1281
	end -- 1281
	if fadeSec > 0.05 then -- 1283
		local outgoing = self.bgmCurrent -- 1284
		outgoing.fadeFrom = math.max(0.001, outgoing.currentFade) -- 1285
		self.bgmFading = outgoing -- 1286
		self.bgmCurrent = nil -- 1287
		self.bgmFadeDuration = fadeSec -- 1288
		self.bgmFadeTimer = 0 -- 1289
	else -- 1289
		self:retireBgmSlot(self.bgmCurrent, 0.2) -- 1291
		self.bgmCurrent = nil -- 1292
		self.bgmFadeDuration = 0 -- 1293
		self.bgmFadeTimer = 0 -- 1294
	end -- 1294
end -- 1274
function AudioDirector.prototype.setBgmLayer(self, id, path, targetMix, baseVolume, fadeSpeed) -- 1303
	if baseVolume == nil then -- 1303
		baseVolume = 0.68 -- 1303
	end -- 1303
	if fadeSpeed == nil then -- 1303
		fadeSpeed = 2.6 -- 1303
	end -- 1303
	local clampedMix = clamp01(targetMix) -- 1304
	local clampedBase = clamp01(baseVolume) -- 1305
	if self.bgmLayer ~= nil and self.bgmLayer.id == id and self.bgmLayer.path == path then -- 1306
		self.bgmLayer.targetMix = clampedMix -- 1307
		self.bgmLayer.baseVolume = clampedBase -- 1308
		self.bgmLayer.fadeSpeed = math.max(0.5, fadeSpeed) -- 1309
		if clampedMix > 0.01 and self.bgmLayer.source == nil and self.bgmLayer.handler == nil then -- 1310
			self:startBgmLayerSource(self.bgmLayer) -- 1311
		end -- 1311
		return -- 1313
	end -- 1313
	if clampedMix <= 0.01 then -- 1315
		if self.bgmLayer ~= nil then -- 1316
			self.bgmLayer.targetMix = 0 -- 1317
			self.bgmLayer.fadeSpeed = math.max(1.2, fadeSpeed) -- 1318
		end -- 1318
		return -- 1320
	end -- 1320
	if self.bgmLayer ~= nil then -- 1322
		self:disposeBgmLayer(self.bgmLayer) -- 1323
		self.bgmLayer = nil -- 1324
	end -- 1324
	if path == "" or not Content:exist(path) then -- 1326
		return -- 1327
	end -- 1327
	local layer = { -- 1329
		id = id, -- 1330
		path = path, -- 1331
		baseVolume = clampedBase, -- 1332
		currentMix = 0.001, -- 1333
		targetMix = clampedMix, -- 1334
		fadeSpeed = math.max(0.5, fadeSpeed), -- 1335
		lastAppliedVol = -1, -- 1336
		source = nil, -- 1337
		handler = nil -- 1338
	} -- 1338
	if self:startBgmLayerSource(layer) then -- 1340
		self.bgmLayer = layer -- 1341
	end -- 1341
end -- 1303
function AudioDirector.prototype.stopBgmLayer(self, fadeSec) -- 1345
	if fadeSec == nil then -- 1345
		fadeSec = 0.6 -- 1345
	end -- 1345
	if self.bgmLayer == nil then -- 1346
		return -- 1347
	end -- 1347
	if fadeSec <= 0.05 then -- 1349
		self:disposeBgmLayer(self.bgmLayer) -- 1350
		self.bgmLayer = nil -- 1351
	else -- 1351
		self.bgmLayer.targetMix = 0 -- 1353
		self.bgmLayer.fadeSpeed = math.max(1.2, 2.2 / fadeSec) -- 1354
	end -- 1354
end -- 1345
function AudioDirector.prototype.getActiveBgmLayerId(self) -- 1358
	return self.bgmLayer ~= nil and self.bgmLayer.targetMix > 0.01 and self.bgmLayer.id or "" -- 1359
end -- 1358
function AudioDirector.prototype.setBgmManualDuck(self, gain) -- 1363
	local clamped = clamp01(gain) -- 1364
	if math.abs(self.bgmManualDuck - clamped) < VOL_EPS then -- 1365
		return -- 1366
	end -- 1366
	self.bgmManualDuck = clamped -- 1368
end -- 1363
function AudioDirector.prototype.triggerVoiceDuck(self, holdSec, duckFloor) -- 1372
	if holdSec == nil then -- 1372
		holdSec = 1.6 -- 1372
	end -- 1372
	if duckFloor == nil then -- 1372
		duckFloor = 0.48 -- 1372
	end -- 1372
	local clampedFloor = clamp01(duckFloor) -- 1373
	if self.bgmVoiceDuckHold <= 0 or clampedFloor < self.bgmVoiceDuckFloor then -- 1374
		self.bgmVoiceDuckFloor = clampedFloor -- 1375
	end -- 1375
	if holdSec > self.bgmVoiceDuckHold then -- 1377
		self.bgmVoiceDuckHold = holdSec -- 1378
	end -- 1378
end -- 1372
function AudioDirector.prototype.getCurrentBgmId(self) -- 1382
	return self.bgmCurrent ~= nil and self.bgmCurrent.id or "" -- 1383
end -- 1382
function AudioDirector.prototype.isBgmPlaying(self) -- 1386
	if self.bgmCurrent == nil then -- 1387
		return false -- 1388
	end -- 1388
	return self.bgmCurrent.source ~= nil and self.bgmCurrent.source.playing or self.bgmCurrent.handler ~= nil -- 1390
end -- 1386
function AudioDirector.prototype.getBgmLog(self) -- 1394
	return self.bgmLog -- 1395
end -- 1394
function AudioDirector.prototype.getActiveUiSourceCount(self) -- 1398
	self:pruneStoppedUiSources() -- 1399
	return #self.uiSources + #self.uiHandlers -- 1400
end -- 1398
function AudioDirector.prototype.update(self, dt) -- 1404
	local safeDt = math.min( -- 1405
		0.1, -- 1405
		math.max(0, dt) -- 1405
	) -- 1405
	self.clockSec = self.clockSec + safeDt -- 1406
	if not self:advanceSuspendFade(safeDt) then -- 1408
		return -- 1409
	end -- 1409
	self:sweepRetiringBgm() -- 1412
	self:retryStalledBgm() -- 1413
	if self.bgmFadeDuration > 0.01 and (self.bgmCurrent ~= nil or self.bgmFading ~= nil) then -- 1416
		self.bgmFadeTimer = math.min(self.bgmFadeDuration, self.bgmFadeTimer + safeDt) -- 1417
		local u = clamp01(self.bgmFadeTimer / self.bgmFadeDuration) -- 1418
		if self.bgmCurrent ~= nil then -- 1419
			local incoming = self.bgmCurrent -- 1420
			local from = clamp01(incoming.fadeFrom) -- 1421
			incoming.currentFade = math.max( -- 1422
				0.001, -- 1422
				from + (1 - from) * math.sin(u * math.pi * 0.5) -- 1422
			) -- 1422
			self:applyBgmSlotGain(incoming) -- 1423
		end -- 1423
		if self.bgmFading ~= nil then -- 1425
			local outgoing = self.bgmFading -- 1426
			outgoing.currentFade = math.max( -- 1429
				0, -- 1429
				clamp01(outgoing.fadeFrom) * math.cos(u * math.pi * 0.5) -- 1429
			) -- 1429
			self:applyBgmSlotGain(outgoing) -- 1430
			if u >= 0.999 then -- 1431
				self:disposeBgmSlot(self.bgmFading, 0) -- 1432
				self.bgmFading = nil -- 1433
			end -- 1433
		end -- 1433
		if u >= 0.999 then -- 1436
			self.bgmFadeDuration = 0 -- 1437
		end -- 1437
	end -- 1437
	if self.bgmLayer ~= nil then -- 1442
		local layer = self.bgmLayer -- 1443
		local target = self.paused and 0 or layer.targetMix -- 1444
		if math.abs(target - layer.currentMix) > 0.002 then -- 1445
			local step = math.min(1, safeDt * layer.fadeSpeed) -- 1446
			layer.currentMix = layer.currentMix + (target - layer.currentMix) * step -- 1447
			self:applyBgmLayerGain(layer) -- 1448
		end -- 1448
		if layer.targetMix <= 0.002 and layer.currentMix <= 0.006 then -- 1450
			self:disposeBgmLayer(layer) -- 1451
			self.bgmLayer = nil -- 1452
		end -- 1452
	end -- 1452
	local bgmDirty = false -- 1457
	if not self.paused and self.bgmVoiceDuckHold > 0 then -- 1458
		self.bgmVoiceDuckHold = math.max(0, self.bgmVoiceDuckHold - safeDt) -- 1459
		if self.bgmVoiceDuckHold <= 0 then -- 1460
			self.bgmVoiceDuckFloor = 0.48 -- 1461
		end -- 1461
	end -- 1461
	local voiceDuck = self.bgmVoiceDuckHold > 0 and self.bgmVoiceDuckFloor or 1 -- 1464
	self.bgmTargetDuck = math.min(voiceDuck, self.bgmManualDuck) -- 1465
	if math.abs(self.bgmTargetDuck - self.bgmDuckGain) > 0.002 then -- 1466
		local speed = self.bgmTargetDuck < self.bgmDuckGain and 7.5 or 2.2 -- 1467
		self.bgmDuckGain = self.bgmDuckGain + (self.bgmTargetDuck - self.bgmDuckGain) * math.min(1, safeDt * speed) -- 1468
		bgmDirty = true -- 1469
	end -- 1469
	local wantPauseGain = self.paused and 0.42 or 1 -- 1472
	if math.abs(wantPauseGain - self.bgmPauseGain) > 0.002 then -- 1473
		self.bgmPauseGain = self.bgmPauseGain + (wantPauseGain - self.bgmPauseGain) * math.min(1, safeDt * 7) -- 1474
		bgmDirty = true -- 1475
	end -- 1475
	local wantMenuSubGain = self.menuSubMuffled and 0.8 or 1 -- 1478
	if math.abs(wantMenuSubGain - self.bgmMenuSubGain) > 0.002 then -- 1479
		self.bgmMenuSubGain = self.bgmMenuSubGain + (wantMenuSubGain - self.bgmMenuSubGain) * math.min(1, safeDt * 5) -- 1480
		bgmDirty = true -- 1481
	end -- 1481
	if bgmDirty then -- 1484
		self:syncBgmBusGain() -- 1485
	end -- 1485
	self:maybeFlushDiag() -- 1488
end -- 1404
function AudioDirector.prototype.playUi(self, cueId, path, volume, cooldownSec) -- 1496
	if volume == nil then -- 1496
		volume = 0.72 -- 1496
	end -- 1496
	if cooldownSec == nil then -- 1496
		cooldownSec = 0.045 -- 1496
	end -- 1496
	if self.appSuspended then -- 1497
		return false -- 1498
	end -- 1498
	local prevAt = self.uiCooldowns[cueId] or -99 -- 1500
	if self.clockSec - prevAt < cooldownSec then -- 1501
		return false -- 1502
	end -- 1502
	self.uiCooldowns[cueId] = self.clockSec -- 1504
	return self:playUiFireAndForget(path, volume) -- 1505
end -- 1496
function AudioDirector.prototype.playUiFireAndForget(self, path, volume) -- 1508
	if path == "" or not Content:exist(path) then -- 1509
		return false -- 1510
	end -- 1510
	self:pruneStoppedUiSources() -- 1512
	while #self.uiSources >= 8 do -- 1514
		local oldest = table.remove(self.uiSources, 1) -- 1515
		if oldest ~= nil then -- 1516
			if oldest.playing then -- 1517
				oldest:stop(0.02) -- 1518
			end -- 1518
			oldest:removeFromParent(true) -- 1520
		end -- 1520
	end -- 1520
	local cueVol = clamp01(volume) -- 1523
	local bus = self.uiBus or self.buses.sfx -- 1524
	local src = safeCreateSource(path, false, bus) -- 1525
	if src ~= nil then -- 1526
		src.volume = bus ~= nil and cueVol or cueVol * self:effectiveUiGain() -- 1527
		src.looping = false -- 1528
		do -- 1528
			pcall(function() -- 1528
				src:setProtected(true) -- 1530
			end) -- 1530
		end -- 1530
		if self.hostNode ~= nil then -- 1534
			src:addTo(self.hostNode) -- 1535
		end -- 1535
		if src:play() then -- 1537
			local ____self_uiSources_17 = self.uiSources -- 1538
			____self_uiSources_17[#____self_uiSources_17 + 1] = src -- 1538
			return true -- 1539
		end -- 1539
		src:removeFromParent(true) -- 1541
		return false -- 1542
	end -- 1542
	local h = safeAudioPlay(path, false) -- 1544
	if h > 0 then -- 1545
		local ____self_uiHandlers_18 = self.uiHandlers -- 1546
		____self_uiHandlers_18[#____self_uiHandlers_18 + 1] = h -- 1546
		return true -- 1547
	end -- 1547
	return false -- 1549
end -- 1508
function AudioDirector.prototype.playFoley(self, cueId, path, volume, pan, cooldownMs) -- 1555
	if volume == nil then -- 1558
		volume = 0.65 -- 1558
	end -- 1558
	if pan == nil then -- 1559
		pan = 0 -- 1559
	end -- 1559
	if cooldownMs == nil then -- 1560
		cooldownMs = 60 -- 1560
	end -- 1560
	if self.paused or self.appSuspended then -- 1562
		return false -- 1563
	end -- 1563
	local prevAt = self.foleyCooldowns[cueId] or -99 -- 1565
	if (self.clockSec - prevAt) * 1000 < cooldownMs then -- 1566
		return false -- 1567
	end -- 1567
	self.foleyCooldowns[cueId] = self.clockSec -- 1569
	self.jitterSeq = (self.jitterSeq + 1) % 7 -- 1570
	local jitter = 0.94 + self.jitterSeq * 0.02 -- 1571
	return self:playFireAndForget( -- 1572
		"sfx", -- 1572
		path, -- 1572
		clamp01(volume * jitter), -- 1572
		pan, -- 1572
		false -- 1572
	) -- 1572
end -- 1555
function AudioDirector.prototype.playNpcCue(self, cueId, path, volume, pan, cooldownMs, track) -- 1576
	if volume == nil then -- 1579
		volume = 0.68 -- 1579
	end -- 1579
	if pan == nil then -- 1580
		pan = 0 -- 1580
	end -- 1580
	if cooldownMs == nil then -- 1581
		cooldownMs = 180 -- 1581
	end -- 1581
	if track == nil then -- 1582
		track = "sfx" -- 1582
	end -- 1582
	if self.paused or self.appSuspended then -- 1584
		return false -- 1585
	end -- 1585
	local prevAt = self.foleyCooldowns[cueId] or -99 -- 1587
	if (self.clockSec - prevAt) * 1000 < cooldownMs then -- 1588
		return false -- 1589
	end -- 1589
	self.foleyCooldowns[cueId] = self.clockSec -- 1591
	self.jitterSeq = (self.jitterSeq + 1) % 7 -- 1592
	local jitter = 0.93 + self.jitterSeq * 0.022 -- 1593
	if track == "voice" then -- 1594
		self:triggerVoiceDuck(0.65, 0.78) -- 1595
	end -- 1595
	return self:playFireAndForget( -- 1597
		track, -- 1597
		path, -- 1597
		clamp01(volume * jitter), -- 1597
		pan, -- 1597
		track == "voice" -- 1597
	) -- 1597
end -- 1576
function AudioDirector.prototype.playDiscoveryCue(self, discoveryId, path, volume, pan) -- 1601
	if volume == nil then -- 1601
		volume = 0.84 -- 1601
	end -- 1601
	if pan == nil then -- 1601
		pan = 0 -- 1601
	end -- 1601
	if self.paused or self.appSuspended then -- 1602
		return false -- 1603
	end -- 1603
	local key = "disc:" .. discoveryId -- 1605
	local prevAt = self.foleyCooldowns[key] or -99 -- 1606
	if self.clockSec - prevAt < 0.8 then -- 1607
		return false -- 1608
	end -- 1608
	self.foleyCooldowns[key] = self.clockSec -- 1610
	self:triggerVoiceDuck(1.4, 0.74) -- 1611
	return self:playFireAndForget( -- 1612
		"sfx", -- 1612
		path, -- 1612
		volume, -- 1612
		pan, -- 1612
		true -- 1612
	) -- 1612
end -- 1601
function AudioDirector.prototype.playDialogueCue(self, speaker, worldX, urgent) -- 1620
	if urgent == nil then -- 1620
		urgent = false -- 1620
	end -- 1620
	if self.paused or self.appSuspended then -- 1621
		return false -- 1622
	end -- 1622
	local spKey = speaker ~= "" and speaker or "narrator" -- 1624
	local cueKey = "dlg:" .. spKey -- 1625
	local prevAt = self.foleyCooldowns[cueKey] or -99 -- 1626
	if (self.clockSec - prevAt) * 1000 < 140 then -- 1627
		return false -- 1628
	end -- 1628
	self.foleyCooldowns[cueKey] = self.clockSec -- 1630
	local poolName = spKey -- 1632
	if spKey == "xiaoman" and urgent then -- 1633
		poolName = "xiaoman_urgent" -- 1634
	end -- 1634
	local pool = SPEAKER_VOICE_CUES[poolName] or SPEAKER_VOICE_CUES.narrator -- 1636
	local picked = self:pickVariant("vc:" .. poolName, pool) -- 1637
	local path = resolveExisting(picked, "assets/audio/ui/menu_hover.ogg") -- 1639
	local vol = 0.62 -- 1641
	if spKey == "zhoushu" then -- 1642
		vol = urgent and 0.7 or 0.58 -- 1643
	elseif spKey == "xiaoman" then -- 1644
		vol = urgent and 0.74 or 0.64 -- 1645
	elseif spKey == "raider" then -- 1646
		vol = 0.72 -- 1647
	elseif spKey == "scavenger" then -- 1648
		vol = 0.68 -- 1649
	elseif spKey == "guard" or spKey == "father" then -- 1650
		vol = 0.64 -- 1651
	elseif spKey == "mother" then -- 1652
		vol = urgent and 0.72 or 0.62 -- 1653
	else -- 1653
		vol = 0.48 -- 1655
	end -- 1655
	local pan = worldX ~= nil and worldX >= 0 and self:panForWorldX(worldX) * 0.65 or 0 -- 1658
	self:triggerVoiceDuck(0.55, 0.82) -- 1659
	self.dialogueCueCount = self.dialogueCueCount + 1 -- 1660
	self.lastDialogueCueSpeaker = speaker -- 1661
	return self:playFireAndForget( -- 1662
		"voice", -- 1662
		path, -- 1662
		vol, -- 1662
		pan, -- 1662
		true -- 1662
	) -- 1662
end -- 1620
function AudioDirector.prototype.getDialogueCueStats(self) -- 1665
	return {count = self.dialogueCueCount, lastSpeaker = self.lastDialogueCueSpeaker} -- 1666
end -- 1665
function AudioDirector.prototype.playFireAndForget(self, track, path, volume, pan, isProtected) -- 1669
	if path == "" or not Content:exist(path) then -- 1676
		return false -- 1677
	end -- 1677
	self:pruneStoppedSources(11) -- 1680
	local cueVol = clamp01(volume) -- 1681
	local bus = self.buses[track] -- 1682
	local src = safeCreateSource(path, false, bus) -- 1683
	if src ~= nil then -- 1684
		src.volume = bus ~= nil and cueVol or cueVol * self:effectiveTrackGain(track) -- 1685
		src.looping = false -- 1686
		if math.abs(pan) > 0.01 then -- 1687
			src.pan = clampPan(pan) -- 1688
		end -- 1688
		if isProtected then -- 1690
			do -- 1690
				pcall(function() -- 1690
					src:setProtected(true) -- 1692
				end) -- 1692
			end -- 1692
		end -- 1692
		if self.hostNode ~= nil then -- 1697
			src:addTo(self.hostNode) -- 1698
		end -- 1698
		if src:play() then -- 1700
			local ____self_activeSources_19 = self.activeSources -- 1701
			____self_activeSources_19[#____self_activeSources_19 + 1] = src -- 1701
			return true -- 1702
		end -- 1702
		src:removeFromParent(true) -- 1704
		return false -- 1705
	end -- 1705
	local h = safeAudioPlay(path, false) -- 1707
	if h > 0 then -- 1708
		local ____self_activeHandlers_20 = self.activeHandlers -- 1709
		____self_activeHandlers_20[#____self_activeHandlers_20 + 1] = h -- 1709
		return true -- 1710
	end -- 1710
	return false -- 1712
end -- 1669
function AudioDirector.prototype.setSceneAmbience(self, slotId, track, path, volume) -- 1718
	local prev = self.sceneAmbSlots[slotId] -- 1719
	local clampedVol = clamp01(volume) -- 1720
	local bus = self.buses[track] -- 1721
	local trackGain = self:effectiveTrackGain(track) -- 1722
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 1723
	if prev ~= nil and prev.path == path and prev.track == track then -- 1724
		prev.volume = clampedVol -- 1725
		if prev.source ~= nil and math.abs(prev.lastAppliedVol - targetVol) >= VOL_EPS then -- 1726
			prev.source.volume = targetVol -- 1727
			prev.lastAppliedVol = targetVol -- 1728
		end -- 1728
		return -- 1730
	end -- 1730
	if prev ~= nil then -- 1732
		self:stopSceneAmbience(slotId, 0.25) -- 1733
	end -- 1733
	local source -- 1735
	local handler -- 1736
	local lastAppliedVol = -1 -- 1737
	if path ~= "" and Content:exist(path) then -- 1738
		local created = safeCreateSource(path, false, bus) -- 1739
		if created ~= nil then -- 1740
			created.looping = true -- 1741
			created.volume = targetVol -- 1742
			if self.hostNode ~= nil then -- 1743
				created:addTo(self.hostNode) -- 1744
			end -- 1744
			if created:play() then -- 1746
				source = created -- 1747
				lastAppliedVol = targetVol -- 1748
			else -- 1748
				created:removeFromParent(true) -- 1750
			end -- 1750
		else -- 1750
			local h = safeAudioPlay(path, true) -- 1753
			if h > 0 then -- 1754
				handler = h -- 1755
			end -- 1755
		end -- 1755
	end -- 1755
	self.sceneAmbSlots[slotId] = { -- 1759
		track = track, -- 1759
		path = path, -- 1759
		volume = clampedVol, -- 1759
		lastAppliedVol = lastAppliedVol, -- 1759
		source = source, -- 1759
		handler = handler -- 1759
	} -- 1759
end -- 1718
function AudioDirector.prototype.stopSceneAmbience(self, slotId, fadeTime) -- 1762
	if fadeTime == nil then -- 1762
		fadeTime = 0.2 -- 1762
	end -- 1762
	local entry = self.sceneAmbSlots[slotId] -- 1763
	if entry == nil then -- 1764
		return -- 1765
	end -- 1765
	if entry.source ~= nil then -- 1767
		entry.source:stop(fadeTime) -- 1768
		entry.source:removeFromParent(true) -- 1769
	end -- 1769
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1771
		Audio:stop(entry.handler) -- 1772
	end -- 1772
	__TS__Delete(self.sceneAmbSlots, slotId) -- 1774
end -- 1762
function AudioDirector.prototype.setMenuAmbience(self, path, volume) -- 1778
	local clampedVol = clamp01(volume) -- 1779
	local bus = self.buses.ambience -- 1780
	local trackGain = self:effectiveTrackGain("ambience") -- 1781
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 1782
	if self.menuAmbSlot ~= nil and self.menuAmbSlot.path == path then -- 1783
		self.menuAmbSlot.volume = clampedVol -- 1784
		if self.menuAmbSlot.source ~= nil and math.abs(self.menuAmbSlot.lastAppliedVol - targetVol) >= VOL_EPS then -- 1785
			self.menuAmbSlot.source.volume = targetVol -- 1786
			self.menuAmbSlot.lastAppliedVol = targetVol -- 1787
		end -- 1787
		return -- 1789
	end -- 1789
	self:stopMenuAmbience(0.2) -- 1791
	local source -- 1792
	local handler -- 1793
	local lastAppliedVol = -1 -- 1794
	if path ~= "" and Content:exist(path) then -- 1795
		local created = safeCreateSource(path, false, bus) -- 1796
		if created ~= nil then -- 1797
			created.looping = true -- 1798
			created.volume = targetVol -- 1799
			if self.hostNode ~= nil then -- 1800
				created:addTo(self.hostNode) -- 1801
			end -- 1801
			if created:play() then -- 1803
				source = created -- 1804
				lastAppliedVol = targetVol -- 1805
			else -- 1805
				created:removeFromParent(true) -- 1807
			end -- 1807
		else -- 1807
			local h = safeAudioPlay(path, true) -- 1810
			if h > 0 then -- 1811
				handler = h -- 1812
			end -- 1812
		end -- 1812
	end -- 1812
	self.menuAmbSlot = { -- 1816
		track = "ambience", -- 1816
		path = path, -- 1816
		volume = clampedVol, -- 1816
		lastAppliedVol = lastAppliedVol, -- 1816
		source = source, -- 1816
		handler = handler -- 1816
	} -- 1816
end -- 1778
function AudioDirector.prototype.stopMenuAmbience(self, fadeTime) -- 1819
	if fadeTime == nil then -- 1819
		fadeTime = 0.25 -- 1819
	end -- 1819
	local entry = self.menuAmbSlot -- 1820
	if entry == nil then -- 1821
		return -- 1822
	end -- 1822
	if entry.source ~= nil then -- 1824
		entry.source:stop(fadeTime) -- 1825
		entry.source:removeFromParent(true) -- 1826
	end -- 1826
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1828
		Audio:stop(entry.handler) -- 1829
	end -- 1829
	self.menuAmbSlot = nil -- 1831
end -- 1819
function AudioDirector.prototype.playOnce(self, dedupeKey, track, path, volume, cueId, tick, seq, opts) -- 1840
	if volume == nil then -- 1844
		volume = 1 -- 1844
	end -- 1844
	if cueId == nil then -- 1845
		cueId = "" -- 1845
	end -- 1845
	if tick == nil then -- 1846
		tick = 0 -- 1846
	end -- 1846
	if seq == nil then -- 1847
		seq = -1 -- 1847
	end -- 1847
	if dedupeKey ~= "" and self.dedupeSet[dedupeKey] == true then -- 1850
		return false -- 1851
	end -- 1851
	if dedupeKey ~= "" then -- 1853
		self.dedupeSet[dedupeKey] = true -- 1854
	end -- 1854
	local cueVol = clamp01(volume) -- 1857
	local trackGain = self:effectiveTrackGain(track) -- 1858
	local effectiveVol = cueVol * trackGain -- 1859
	local playedBackend = false -- 1860
	if track == "voice" then -- 1862
		self:triggerVoiceDuck(1.8, 0.46) -- 1863
	end -- 1863
	if path ~= "" and Content:exist(path) then -- 1866
		self:pruneStoppedSources(11) -- 1867
		local bus = self.buses[track] -- 1868
		local src = safeCreateSource(path, false, bus) -- 1869
		if src ~= nil then -- 1870
			src.volume = bus ~= nil and cueVol or effectiveVol -- 1871
			src.looping = false -- 1872
			if (opts and opts.pan) ~= nil and math.abs(opts.pan) > 0.01 then -- 1873
				src.pan = clampPan(opts.pan) -- 1874
			end -- 1874
			if track == "voice" or (opts and opts.protected) == true then -- 1876
				do -- 1876
					pcall(function() -- 1876
						src:setProtected(true) -- 1878
					end) -- 1878
				end -- 1878
			end -- 1878
			if self.hostNode ~= nil then -- 1883
				src:addTo(self.hostNode) -- 1884
			end -- 1884
			playedBackend = src:play() -- 1886
			if playedBackend then -- 1887
				local ____self_activeSources_25 = self.activeSources -- 1888
				____self_activeSources_25[#____self_activeSources_25 + 1] = src -- 1888
			else -- 1888
				src:removeFromParent(true) -- 1890
			end -- 1890
		else -- 1890
			local handler = safeAudioPlay(path, false) -- 1893
			if handler > 0 then -- 1894
				local ____self_activeHandlers_26 = self.activeHandlers -- 1895
				____self_activeHandlers_26[#____self_activeHandlers_26 + 1] = handler -- 1895
				playedBackend = true -- 1896
			end -- 1896
		end -- 1896
	end -- 1896
	self:recordLog({ -- 1901
		tick = tick, -- 1902
		seq = seq, -- 1903
		track = track, -- 1904
		cueId = cueId ~= "" and cueId or (dedupeKey ~= "" and dedupeKey or path), -- 1905
		dedupeKey = dedupeKey, -- 1906
		path = path, -- 1907
		volume = clamp01(volume), -- 1908
		looped = false, -- 1909
		playedBackend = playedBackend -- 1910
	}) -- 1910
	return true -- 1912
end -- 1840
function AudioDirector.prototype.playLoop(self, loopId, track, path, volume, tick) -- 1916
	if volume == nil then -- 1920
		volume = 1 -- 1920
	end -- 1920
	if tick == nil then -- 1921
		tick = 0 -- 1921
	end -- 1921
	local prev = self.activeLoops[loopId] -- 1923
	local clampedVol = clamp01(volume) -- 1924
	local bus = self.buses[track] -- 1925
	local trackGain = self:effectiveTrackGain(track) -- 1926
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 1927
	if prev ~= nil and prev.path == path and prev.track == track then -- 1928
		prev.volume = clampedVol -- 1929
		if prev.source ~= nil and math.abs(prev.lastAppliedVol - targetVol) >= VOL_EPS then -- 1930
			prev.source.volume = targetVol -- 1931
			prev.lastAppliedVol = targetVol -- 1932
		end -- 1932
		return false -- 1934
	end -- 1934
	if prev ~= nil then -- 1936
		self:stopLoop(loopId, 0) -- 1937
	end -- 1937
	local source -- 1940
	local handler -- 1941
	local playedBackend = false -- 1942
	local lastAppliedVol = -1 -- 1943
	if path ~= "" and Content:exist(path) then -- 1944
		local created = safeCreateSource(path, false, bus) -- 1945
		if created ~= nil then -- 1946
			created.looping = true -- 1947
			created.volume = targetVol -- 1948
			if self.hostNode ~= nil then -- 1949
				created:addTo(self.hostNode) -- 1950
			end -- 1950
			playedBackend = created:play() -- 1952
			if playedBackend then -- 1953
				source = created -- 1954
				lastAppliedVol = targetVol -- 1955
			else -- 1955
				created:removeFromParent(true) -- 1957
			end -- 1957
		end -- 1957
		if not playedBackend then -- 1960
			local h = safeAudioPlay(path, true) -- 1961
			if h > 0 then -- 1962
				handler = h -- 1963
				playedBackend = true -- 1964
			end -- 1964
		end -- 1964
	end -- 1964
	self.activeLoops[loopId] = { -- 1969
		track = track, -- 1970
		path = path, -- 1971
		volume = clampedVol, -- 1972
		lastAppliedVol = lastAppliedVol, -- 1973
		source = source, -- 1974
		handler = handler -- 1975
	} -- 1975
	self:recordLog({ -- 1977
		tick = tick, -- 1978
		seq = -1, -- 1979
		track = track, -- 1980
		cueId = "loop:" .. loopId, -- 1981
		dedupeKey = "loop:" .. loopId, -- 1982
		path = path, -- 1983
		volume = clampedVol, -- 1984
		looped = true, -- 1985
		playedBackend = playedBackend -- 1986
	}) -- 1986
	return true -- 1988
end -- 1916
function AudioDirector.prototype.stopLoop(self, loopId, fadeTime) -- 1991
	if fadeTime == nil then -- 1991
		fadeTime = 0 -- 1991
	end -- 1991
	local entry = self.activeLoops[loopId] -- 1992
	if entry == nil then -- 1993
		return -- 1994
	end -- 1994
	if entry.source ~= nil then -- 1996
		entry.source:stop(fadeTime) -- 1997
		entry.source:removeFromParent(true) -- 1998
	end -- 1998
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 2000
		Audio:stop(entry.handler) -- 2001
	end -- 2001
	__TS__Delete(self.activeLoops, loopId) -- 2003
end -- 1991
function AudioDirector.prototype.setPaused(self, paused) -- 2012
	if self.paused == paused then -- 2013
		return -- 2014
	end -- 2014
	self.paused = paused -- 2016
	self:refreshBgmFilter() -- 2017
	self:refreshEnvFilter() -- 2018
	self:syncAllBusGains() -- 2019
end -- 2012
function AudioDirector.prototype.setAppSuspended(self, suspended) -- 2029
	if self.appSuspended == suspended then -- 2030
		return -- 2031
	end -- 2031
	self.appSuspended = suspended -- 2033
	self.suspendTarget = suspended and 0 or 1 -- 2034
	if suspended then -- 2035
		self.suspendPausePending = true -- 2037
		self:diagEvent("suspend") -- 2038
		self:flushDiag() -- 2040
		return -- 2041
	end -- 2041
	self.suspendPausePending = false -- 2043
	self:setSoLoudPaused(false) -- 2045
	self.bgmPauseGain = self.paused and 0.42 or 1 -- 2047
	self:syncAllBusGains() -- 2048
	self:diagEvent("resume") -- 2049
end -- 2029
function AudioDirector.prototype.getSuspendGain(self) -- 2053
	return self.suspendGain -- 2054
end -- 2053
function AudioDirector.prototype.setSoLoudPaused(self, paused) -- 2057
	if type(Audio) == "nil" or type(Audio.setPauseAllCurrent) ~= "function" then -- 2058
		return -- 2059
	end -- 2059
	do -- 2059
		pcall(function() -- 2059
			Audio:setPauseAllCurrent(paused) -- 2062
		end) -- 2062
	end -- 2062
end -- 2057
function AudioDirector.prototype.advanceSuspendFade(self, safeDt) -- 2072
	if self.suspendGain ~= self.suspendTarget then -- 2073
		local fadingOut = self.suspendTarget < self.suspendGain -- 2074
		local dur = fadingOut and SUSPEND_FADE_OUT_SEC or SUSPEND_FADE_IN_SEC -- 2075
		local step = safeDt / math.max(0.02, dur) -- 2076
		self.suspendGain = clamp01(self.suspendGain + (fadingOut and -step or step)) -- 2077
		if fadingOut and self.suspendGain <= 0.0001 then -- 2078
			self.suspendGain = 0 -- 2079
			if self.suspendPausePending then -- 2080
				self.suspendPausePending = false -- 2081
				self:setSoLoudPaused(true) -- 2083
			end -- 2083
		elseif not fadingOut and self.suspendGain >= 0.9999 then -- 2085
			self.suspendGain = 1 -- 2086
		end -- 2086
		self:syncAllBusGains() -- 2088
	end -- 2088
	return not (self.appSuspended and self.suspendGain <= 0.0001 and not self.suspendPausePending) -- 2090
end -- 2072
function AudioDirector.prototype.stopRoomTransient(self) -- 2098
	local i = 0 -- 2099
	do -- 2099
		i = 0 -- 2100
		while i < #self.activeSources do -- 2100
			local src = self.activeSources[i + 1] -- 2101
			if src.playing then -- 2102
				src:stop(0) -- 2103
			end -- 2103
			src:removeFromParent(true) -- 2105
			i = i + 1 -- 2100
		end -- 2100
	end -- 2100
	self.activeSources = {} -- 2107
	if type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 2109
		do -- 2109
			i = 0 -- 2110
			while i < #self.activeHandlers do -- 2110
				Audio:stop(self.activeHandlers[i + 1]) -- 2111
				i = i + 1 -- 2110
			end -- 2110
		end -- 2110
	end -- 2110
	self.activeHandlers = {} -- 2114
	local loopIds = {} -- 2116
	for id in pairs(self.activeLoops) do -- 2117
		loopIds[#loopIds + 1] = id -- 2118
	end -- 2118
	do -- 2118
		i = 0 -- 2120
		while i < #loopIds do -- 2120
			self:stopLoop(loopIds[i + 1], 0) -- 2121
			i = i + 1 -- 2120
		end -- 2120
	end -- 2120
	local ambIds = {} -- 2124
	for id in pairs(self.sceneAmbSlots) do -- 2125
		ambIds[#ambIds + 1] = id -- 2126
	end -- 2126
	do -- 2126
		i = 0 -- 2128
		while i < #ambIds do -- 2128
			self:stopSceneAmbience(ambIds[i + 1], 0) -- 2129
			i = i + 1 -- 2128
		end -- 2128
	end -- 2128
	self.dedupeSet = {} -- 2132
	if self.paused then -- 2133
		self:setPaused(false) -- 2134
	end -- 2134
	self:setWorldPlaySpeed(1) -- 2136
	self:setSpaceMuffled(false) -- 2137
	self.bgmManualDuck = 1 -- 2138
	self.bgmVoiceDuckHold = 0 -- 2139
	self.bgmVoiceDuckFloor = 0.48 -- 2140
end -- 2098
function AudioDirector.prototype.ingestEvents(self, ev, p) -- 2148
	if self.paused or self.appSuspended or #ev.rawEvents == 0 then -- 2149
		return -- 2150
	end -- 2150
	local i = 0 -- 2152
	do -- 2152
		i = 0 -- 2153
		while i < #ev.rawEvents do -- 2153
			self:dispatchSingleEvent(ev.rawEvents[i + 1], ev.roomSessionId, ev.checkpoint, p) -- 2154
			i = i + 1 -- 2153
		end -- 2153
	end -- 2153
end -- 2148
function AudioDirector.prototype.panFromData(self, e, fallbackX) -- 2158
	local x = type(e.data.x) == "number" and e.data.x or (type(e.data.enemyX) == "number" and e.data.enemyX or (type(e.data.impactX) == "number" and e.data.impactX or fallbackX)) -- 2159
	return x ~= nil and x >= 0 and self:panForWorldX(x) or 0 -- 2164
end -- 2158
function AudioDirector.prototype.dispatchSingleEvent(self, e, roomSessionId, checkpoint, p) -- 2167
	local key = (((((((("r" .. tostring(roomSessionId)) .. ":cp") .. tostring(checkpoint)) .. ":t") .. tostring(e.tick)) .. ":s") .. tostring(e.seq)) .. ":") .. e.name -- 2173
	local name = e.name -- 2174
	if name == "knock" then -- 2176
		local roomTag = type(e.data.room) == "string" and e.data.room or p.room.key -- 2177
		local countNum = type(e.data.count) == "number" and e.data.count or 1 -- 2178
		local vol = countNum >= 2 and 0.94 or 0.86 -- 2179
		self:playOnce( -- 2180
			key, -- 2181
			"sfx", -- 2182
			"assets/audio/sfx/knock.ogg", -- 2183
			vol, -- 2184
			(("knock:" .. roomTag) .. ":") .. tostring(countNum), -- 2185
			e.tick, -- 2186
			e.seq, -- 2187
			{pan = self:panFromData(e, p.player.x)} -- 2188
		) -- 2188
		return -- 2190
	end -- 2190
	if name == "shotResolved" then -- 2192
		local hit = e.data.hit == true -- 2193
		local weapon = p.equippedWeapon -- 2194
		local shotPath = "assets/audio/combat/shot.ogg" -- 2195
		if weapon == "guide_lantern_gun" then -- 2196
			shotPath = resolveExisting("assets/audio/combat/shot_lantern_gun.ogg", shotPath) -- 2197
		elseif weapon == "echo_gun" then -- 2198
			shotPath = resolveExisting("assets/audio/combat/shot_echo_gun.ogg", shotPath) -- 2199
		elseif isArtifactWeaponId(weapon) then -- 2200
			shotPath = resolveExisting("assets/audio/combat/shot_time_shuttler.ogg", shotPath) -- 2201
		end -- 2201
		self:playOnce( -- 2203
			key, -- 2204
			"sfx", -- 2205
			shotPath, -- 2206
			0.86, -- 2207
			hit and "shot:hit" or "shot:fire", -- 2208
			e.tick, -- 2209
			e.seq, -- 2210
			{pan = self:panForWorldX(p.player.x) * 0.4} -- 2211
		) -- 2211
		if hit then -- 2213
			local enemyPan = self:panFromData(e) -- 2214
			if e.data.shield == true then -- 2215
				local shieldPath = resolveExisting("assets/audio/combat/cover_block_shield.ogg", "assets/audio/combat/cover_block.ogg") -- 2216
				self:playOnce( -- 2217
					key .. ":shield", -- 2217
					"sfx", -- 2217
					shieldPath, -- 2217
					0.84, -- 2217
					"cover:shield", -- 2217
					e.tick, -- 2217
					e.seq, -- 2217
					{pan = enemyPan} -- 2217
				) -- 2217
			else -- 2217
				local downPath = "assets/audio/combat/enemy_down.ogg" -- 2219
				if Content:exist(downPath) then -- 2220
					self:playOnce( -- 2221
						key .. ":down", -- 2221
						"sfx", -- 2221
						downPath, -- 2221
						0.78, -- 2221
						"combat:enemy_down", -- 2221
						e.tick, -- 2221
						e.seq, -- 2221
						{pan = enemyPan} -- 2221
					) -- 2221
				end -- 2221
				local downVocal = self:pickVariant("npc:raider_down", {"assets/audio/npc/raider_down_1.ogg", "assets/audio/npc/raider_down_2.ogg"}) -- 2224
				if Content:exist(downVocal) then -- 2228
					self:playNpcCue( -- 2229
						"npc:raider_down", -- 2229
						downVocal, -- 2229
						0.62, -- 2229
						enemyPan, -- 2229
						120, -- 2229
						"sfx" -- 2229
					) -- 2229
				end -- 2229
			end -- 2229
		end -- 2229
		return -- 2233
	end -- 2233
	if name == "trialShot" then -- 2235
		self:playOnce( -- 2236
			key, -- 2236
			"sfx", -- 2236
			"assets/audio/combat/shot.ogg", -- 2236
			0.85, -- 2236
			"trial:shot", -- 2236
			e.tick, -- 2236
			e.seq -- 2236
		) -- 2236
		return -- 2237
	end -- 2237
	if name == "coverBlocked" then -- 2239
		local ent = type(e.data.entity) == "string" and e.data.entity or "" -- 2240
		local blockPath = "assets/audio/combat/cover_block.ogg" -- 2241
		if (string.find(ent, "盾", nil, true) or 0) - 1 >= 0 then -- 2242
			blockPath = resolveExisting("assets/audio/combat/cover_block_shield.ogg", blockPath) -- 2243
		elseif (string.find(ent, "木", nil, true) or 0) - 1 >= 0 or (string.find(ent, "柜", nil, true) or 0) - 1 >= 0 or (string.find(ent, "帘", nil, true) or 0) - 1 >= 0 or (string.find(ent, "板", nil, true) or 0) - 1 >= 0 then -- 2244
			blockPath = resolveExisting("assets/audio/combat/cover_block_wood.ogg", blockPath) -- 2245
		elseif ent ~= "" then -- 2246
			blockPath = resolveExisting("assets/audio/combat/cover_block_stone.ogg", blockPath) -- 2247
		end -- 2247
		local pan = self:panFromData(e) -- 2249
		self:playOnce( -- 2250
			key, -- 2250
			"sfx", -- 2250
			blockPath, -- 2250
			0.85, -- 2250
			"cover:blocked", -- 2250
			e.tick, -- 2250
			e.seq, -- 2250
			{pan = pan} -- 2250
		) -- 2250
		if type(e.data.enemyX) == "number" and Content:exist("assets/audio/combat/shot_enemy.ogg") then -- 2251
			self:playOnce( -- 2252
				key .. ":eshot", -- 2252
				"sfx", -- 2252
				"assets/audio/combat/shot_enemy.ogg", -- 2252
				0.56, -- 2252
				"combat:shot_enemy", -- 2252
				e.tick, -- 2252
				e.seq, -- 2252
				{pan = pan} -- 2252
			) -- 2252
			local whiz = self:pickVariant("combat:whiz", {"assets/audio/combat/bullet_whiz_1.ogg", "assets/audio/combat/bullet_whiz_2.ogg"}) -- 2254
			if Content:exist(whiz) then -- 2258
				self:playFoley( -- 2259
					"combat:whiz", -- 2259
					whiz, -- 2259
					0.44, -- 2259
					pan * 0.5, -- 2259
					160 -- 2259
				) -- 2259
			end -- 2259
		end -- 2259
		return -- 2262
	end -- 2262
	if name == "actorHit" then -- 2264
		local pan = self:panFromData(e) -- 2265
		self:playOnce( -- 2266
			key, -- 2266
			"sfx", -- 2266
			"assets/audio/combat/actor_hit.ogg", -- 2266
			0.9, -- 2266
			"actor:hit", -- 2266
			e.tick, -- 2266
			e.seq, -- 2266
			{pan = pan * 0.4} -- 2266
		) -- 2266
		if type(e.data.enemyX) == "number" and Content:exist("assets/audio/combat/shot_enemy.ogg") then -- 2267
			self:playOnce( -- 2268
				key .. ":eshot", -- 2268
				"sfx", -- 2268
				"assets/audio/combat/shot_enemy.ogg", -- 2268
				0.62, -- 2268
				"combat:shot_enemy", -- 2268
				e.tick, -- 2268
				e.seq, -- 2268
				{pan = pan} -- 2268
			) -- 2268
		end -- 2268
		if not p.childMode and Content:exist("assets/audio/npc/zhoushu_hurt.ogg") then -- 2270
			self:playNpcCue( -- 2271
				"npc:zhoushu_hurt", -- 2271
				"assets/audio/npc/zhoushu_hurt.ogg", -- 2271
				0.66, -- 2271
				0, -- 2271
				220, -- 2271
				"voice" -- 2271
			) -- 2271
		end -- 2271
		return -- 2273
	end -- 2273
	if name == "gateFailed" then -- 2275
		if Content:exist("assets/audio/combat/campaign_failed.ogg") then -- 2276
			self:playOnce( -- 2277
				key .. ":fail", -- 2277
				"sfx", -- 2277
				"assets/audio/combat/campaign_failed.ogg", -- 2277
				0.86, -- 2277
				"combat:gate_failed", -- 2277
				e.tick, -- 2277
				e.seq -- 2277
			) -- 2277
		end -- 2277
		return -- 2279
	end -- 2279
	if name == "campaignFailed" then -- 2281
		self:playOnce( -- 2282
			key, -- 2282
			"sfx", -- 2282
			resolveExisting("assets/audio/combat/campaign_failed.ogg", "assets/audio/combat/actor_hit.ogg"), -- 2282
			0.88, -- 2282
			"combat:campaign_failed", -- 2282
			e.tick, -- 2282
			e.seq -- 2282
		) -- 2282
		return -- 2283
	end -- 2283
	if name == "gateRestart" then -- 2285
		self:playOnce( -- 2286
			key, -- 2286
			"sfx", -- 2286
			"assets/audio/combat/gate_winch_start.ogg", -- 2286
			0.82, -- 2286
			"gate:winch_restart", -- 2286
			e.tick, -- 2286
			e.seq -- 2286
		) -- 2286
		return -- 2287
	end -- 2287
	if name == "bottleThrown" then -- 2289
		self:playOnce( -- 2290
			key, -- 2290
			"sfx", -- 2290
			"assets/audio/foley/bottle_throw.ogg", -- 2290
			0.78, -- 2290
			"bottle:thrown", -- 2290
			e.tick, -- 2290
			e.seq, -- 2290
			{pan = self:panForWorldX(p.player.x)} -- 2290
		) -- 2290
		return -- 2291
	end -- 2291
	if name == "bottleLanded" then -- 2293
		local surface = "brick" -- 2294
		local landX = type(e.data.x) == "number" and e.data.x or p.bottleLandX -- 2295
		if type(e.data.surface) == "string" then -- 2296
			surface = e.data.surface -- 2297
		elseif p.room.key == "village" then -- 2298
			if math.abs(landX - (p.ox + VILLAGE_BASIN_OFFSET_X)) <= VILLAGE_BASIN_HIT_RADIUS then -- 2299
				surface = "iron" -- 2300
			elseif p.room.softX ~= nil and math.abs(landX - p.room.softX) <= VILLAGE_SOFT_HIT_RADIUS then -- 2301
				surface = "soft" -- 2302
			end -- 2302
		end -- 2302
		local path = surface == "iron" and "assets/audio/child/bottle_iron.ogg" or (surface == "soft" and "assets/audio/child/bottle_soft.ogg" or "assets/audio/child/bottle_brick.ogg") -- 2305
		self:playOnce( -- 2308
			key, -- 2308
			"sfx", -- 2308
			path, -- 2308
			0.9, -- 2308
			"bottle:" .. surface, -- 2308
			e.tick, -- 2308
			e.seq, -- 2308
			{pan = self:panForWorldX(landX)} -- 2308
		) -- 2308
		return -- 2309
	end -- 2309
	if name == "cartDocked" then -- 2311
		self:playOnce( -- 2312
			key, -- 2312
			"sfx", -- 2312
			"assets/audio/child/cart_dock.ogg", -- 2312
			0.88, -- 2312
			"cart:docked", -- 2312
			e.tick, -- 2312
			e.seq, -- 2312
			{pan = self:panFromData(e, p.cartAxle)} -- 2312
		) -- 2312
		return -- 2313
	end -- 2313
	if name == "fearChanged" then -- 2315
		local fear = type(e.data.fear) == "number" and e.data.fear or 0 -- 2316
		if fear >= 3 then -- 2317
			self:playOnce( -- 2318
				key, -- 2318
				"sfx", -- 2318
				"assets/audio/foley/fear_freeze.ogg", -- 2318
				0.84, -- 2318
				"escort:fear_freeze", -- 2318
				e.tick, -- 2318
				e.seq -- 2318
			) -- 2318
		elseif e.data.exposed == true then -- 2319
			self:playOnce( -- 2320
				key, -- 2320
				"sfx", -- 2320
				"assets/audio/foley/fear_gasp.ogg", -- 2320
				0.78, -- 2320
				"escort:fear_gasp", -- 2320
				e.tick, -- 2320
				e.seq -- 2320
			) -- 2320
		end -- 2320
		return -- 2322
	end -- 2322
	if name == "pickup" then -- 2324
		local kind = type(e.data.kind) == "string" and e.data.kind or "gear" -- 2325
		local pickPath = "assets/audio/interact/pickup_gear.ogg" -- 2326
		if kind == "bell" then -- 2327
			pickPath = "assets/audio/interact/pickup_bell.ogg" -- 2328
		elseif kind == "wood" or kind == "scrap" or kind == "wedge" then -- 2329
			pickPath = "assets/audio/interact/pickup_wood.ogg" -- 2330
		end -- 2330
		self:playOnce( -- 2332
			key, -- 2332
			"sfx", -- 2332
			pickPath, -- 2332
			0.8, -- 2332
			"interact:pickup:" .. kind, -- 2332
			e.tick, -- 2332
			e.seq, -- 2332
			{pan = self:panFromData(e)} -- 2332
		) -- 2332
		return -- 2333
	end -- 2333
	if name == "pickupRejected" then -- 2335
		self:playOnce( -- 2336
			key, -- 2336
			"sfx", -- 2336
			"assets/audio/interact/pickup_rejected.ogg", -- 2336
			0.68, -- 2336
			"interact:pickup_rejected", -- 2336
			e.tick, -- 2336
			e.seq -- 2336
		) -- 2336
		return -- 2337
	end -- 2337
	if name == "craftStart" then -- 2339
		self:playOnce( -- 2340
			key, -- 2340
			"sfx", -- 2340
			"assets/audio/interact/wedge_craft_loop.ogg", -- 2340
			0.72, -- 2340
			"craft:start", -- 2340
			e.tick, -- 2340
			e.seq -- 2340
		) -- 2340
		return -- 2341
	end -- 2341
	if name == "craftDone" or name == "benchCraft" then -- 2343
		local recipeTag = type(e.data.recipeId) == "string" and ":" .. e.data.recipeId or (type(e.data.weapon) == "string" and ":" .. e.data.weapon or "") -- 2344
		self:playOnce( -- 2347
			key, -- 2347
			"sfx", -- 2347
			"assets/audio/combat/craft_done.ogg", -- 2347
			0.88, -- 2347
			"craft:done" .. recipeTag, -- 2347
			e.tick, -- 2347
			e.seq -- 2347
		) -- 2347
		return -- 2348
	end -- 2348
	if name == "benchOpen" then -- 2350
		self:playOnce( -- 2351
			key, -- 2351
			"sfx", -- 2351
			"assets/audio/interact/bench_open.ogg", -- 2351
			0.76, -- 2351
			"bench:open", -- 2351
			e.tick, -- 2351
			e.seq -- 2351
		) -- 2351
		return -- 2352
	end -- 2352
	if name == "benchClose" then -- 2354
		self:playOnce( -- 2355
			key, -- 2355
			"sfx", -- 2355
			"assets/audio/interact/bench_close.ogg", -- 2355
			0.7, -- 2355
			"bench:close", -- 2355
			e.tick, -- 2355
			e.seq -- 2355
		) -- 2355
		return -- 2356
	end -- 2356
	if name == "benchEquip" then -- 2358
		self:playOnce( -- 2359
			key, -- 2359
			"sfx", -- 2359
			"assets/audio/interact/bench_equip.ogg", -- 2359
			0.8, -- 2359
			"bench:equip", -- 2359
			e.tick, -- 2359
			e.seq -- 2359
		) -- 2359
		return -- 2360
	end -- 2360
	if name == "benchRejected" then -- 2362
		local recipeTag = type(e.data.recipeId) == "string" and ":" .. e.data.recipeId or "" -- 2363
		self:playOnce( -- 2364
			key, -- 2364
			"sfx", -- 2364
			"assets/audio/combat/craft_insufficient.ogg", -- 2364
			0.76, -- 2364
			"craft:insufficient" .. recipeTag, -- 2364
			e.tick, -- 2364
			e.seq -- 2364
		) -- 2364
		return -- 2365
	end -- 2365
	if name == "propBroken" then -- 2367
		local phase = type(e.data.phase) == "string" and e.data.phase or "broken" -- 2368
		local propPath = phase == "crack" and "assets/audio/combat/prop_crack.ogg" or "assets/audio/combat/prop_break.ogg" -- 2369
		self:playOnce( -- 2370
			key, -- 2370
			"sfx", -- 2370
			propPath, -- 2370
			0.84, -- 2370
			"combat:prop_" .. phase, -- 2370
			e.tick, -- 2370
			e.seq, -- 2370
			{pan = self:panFromData(e)} -- 2370
		) -- 2370
		return -- 2371
	end -- 2371
	if name == "interactUsed" then -- 2373
		local kind = type(e.data.kind) == "string" and e.data.kind or "" -- 2374
		local path = "" -- 2375
		if kind == "wedge" then -- 2376
			path = "assets/audio/interact/wedge_place.ogg" -- 2376
		elseif kind == "ammo" then -- 2377
			path = "assets/audio/interact/ammo_quickload.ogg" -- 2377
		elseif kind == "shield" then -- 2378
			path = "assets/audio/interact/shield_deploy.ogg" -- 2378
		elseif kind == "pass" then -- 2379
			path = "assets/audio/interact/pass_signal.ogg" -- 2379
		elseif kind == "open_board" then -- 2380
			path = "assets/audio/interact/window_board_drop.ogg" -- 2380
		elseif kind == "lower_curtain" then -- 2381
			path = "assets/audio/interact/curtain_lower.ogg" -- 2381
		elseif kind == "raise_latch" then -- 2382
			path = "assets/audio/interact/latch_raise.ogg" -- 2382
		elseif kind == "bridge" or kind == "drop_bridge" then -- 2383
			path = resolveExisting("assets/audio/interact/window_board_drop.ogg", "assets/audio/interact/latch_raise.ogg") -- 2383
		end -- 2383
		if path ~= "" then -- 2384
			self:playOnce( -- 2385
				key, -- 2385
				"sfx", -- 2385
				path, -- 2385
				0.86, -- 2385
				"interact:" .. kind, -- 2385
				e.tick, -- 2385
				e.seq, -- 2385
				{pan = self:panFromData(e)} -- 2385
			) -- 2385
		end -- 2385
		return -- 2387
	end -- 2387
	if name == "roomChange" then -- 2389
		self:playOnce( -- 2390
			key, -- 2390
			"sfx", -- 2390
			"assets/audio/ui/chapter_banner.ogg", -- 2390
			0.62, -- 2390
			"ui:room_change", -- 2390
			e.tick, -- 2390
			e.seq -- 2390
		) -- 2390
		return -- 2391
	end -- 2391
	if name == "objectiveDone" or name == "segmentDone" then -- 2393
		self:playOnce( -- 2394
			key, -- 2394
			"sfx", -- 2394
			"assets/audio/ui/segment_clear.ogg", -- 2394
			0.74, -- 2394
			"ui:" .. name, -- 2394
			e.tick, -- 2394
			e.seq -- 2394
		) -- 2394
		return -- 2395
	end -- 2395
	if name == "handHeld" then -- 2397
		self:playOnce( -- 2398
			key, -- 2398
			"sfx", -- 2398
			"assets/audio/gate/reunion_hold.ogg", -- 2398
			0.9, -- 2398
			"gate:hand_held", -- 2398
			e.tick, -- 2398
			e.seq -- 2398
		) -- 2398
		return -- 2399
	end -- 2399
	if name == "handRelease" then -- 2401
		self:playOnce( -- 2402
			key, -- 2402
			"sfx", -- 2402
			"assets/audio/gate/reunion_release.ogg", -- 2402
			0.7, -- 2402
			"gate:hand_release", -- 2402
			e.tick, -- 2402
			e.seq -- 2402
		) -- 2402
		return -- 2403
	end -- 2403
	if name == "carryStart" then -- 2405
		self:playOnce( -- 2406
			key, -- 2406
			"sfx", -- 2406
			"assets/audio/combat/carry_start.ogg", -- 2406
			0.82, -- 2406
			"combat:carry_start", -- 2406
			e.tick, -- 2406
			e.seq -- 2406
		) -- 2406
		return -- 2407
	end -- 2407
	if name == "reloadOpen" then -- 2409
		self:playOnce( -- 2410
			key, -- 2410
			"sfx", -- 2410
			"assets/audio/combat/reload_open.ogg", -- 2410
			0.8, -- 2410
			"reload:open", -- 2410
			e.tick, -- 2410
			e.seq -- 2410
		) -- 2410
		return -- 2411
	end -- 2411
	if name == "reloadNode" then -- 2413
		local nodeTag = type(e.data.node) == "number" and "" .. tostring(e.data.node) or "0" -- 2414
		local plen = type(e.data.pathLength) == "number" and math.max( -- 2415
			1, -- 2415
			math.min( -- 2415
				6, -- 2415
				math.floor(e.data.pathLength) -- 2415
			) -- 2415
		) or 1 -- 2415
		local nodePath = resolveExisting( -- 2416
			("assets/audio/combat/reload_node_" .. tostring(plen)) .. ".ogg", -- 2416
			"assets/audio/combat/reload_node.ogg" -- 2416
		) -- 2416
		self:playOnce( -- 2417
			key, -- 2417
			"sfx", -- 2417
			nodePath, -- 2417
			0.78, -- 2417
			"reload:node:" .. nodeTag, -- 2417
			e.tick, -- 2417
			e.seq -- 2417
		) -- 2417
		return -- 2418
	end -- 2418
	if name == "reloadInvalid" then -- 2420
		self:playOnce( -- 2421
			key, -- 2421
			"sfx", -- 2421
			"assets/audio/combat/reload_invalid.ogg", -- 2421
			0.72, -- 2421
			"reload:invalid", -- 2421
			e.tick, -- 2421
			e.seq -- 2421
		) -- 2421
		return -- 2422
	end -- 2422
	if name == "reloadSolved" then -- 2424
		local eff = type(e.data.effect) == "string" and e.data.effect or "push" -- 2425
		self:playOnce( -- 2426
			key, -- 2426
			"sfx", -- 2426
			"assets/audio/combat/reload_solved.ogg", -- 2426
			0.9, -- 2426
			"reload:solved:" .. eff, -- 2426
			e.tick, -- 2426
			e.seq -- 2426
		) -- 2426
		return -- 2427
	end -- 2427
	if name == "reloadTimeout" then -- 2429
		self:playOnce( -- 2430
			key, -- 2430
			"sfx", -- 2430
			"assets/audio/combat/reload_timeout.ogg", -- 2430
			0.78, -- 2430
			"reload:timeout", -- 2430
			e.tick, -- 2430
			e.seq -- 2430
		) -- 2430
		return -- 2431
	end -- 2431
	if name == "reloadApplied" then -- 2433
		local eff = type(e.data.effect) == "string" and e.data.effect or "push" -- 2434
		local fxPath = eff == "echo" and "assets/audio/combat/reload_fx_echo.ogg" or (eff == "light" and "assets/audio/combat/reload_fx_light.ogg" or "assets/audio/combat/reload_fx_push.ogg") -- 2435
		self:playOnce( -- 2438
			key, -- 2438
			"sfx", -- 2438
			fxPath, -- 2438
			0.84, -- 2438
			"reload:applied:" .. eff, -- 2438
			e.tick, -- 2438
			e.seq, -- 2438
			{pan = self:panFromData(e)} -- 2438
		) -- 2438
		return -- 2439
	end -- 2439
	if name == "artifactFound" then -- 2441
		self:playOnce( -- 2442
			key, -- 2442
			"sfx", -- 2442
			"assets/audio/museum/artifact_pickup.ogg", -- 2442
			0.88, -- 2442
			"museum:artifact_found", -- 2442
			e.tick, -- 2442
			e.seq -- 2442
		) -- 2442
		return -- 2443
	end -- 2443
	if name == "museumStep" then -- 2445
		local step = type(e.data.step) == "string" and e.data.step or "" -- 2446
		local cnt = type(e.data.count) == "number" and e.data.count or 1 -- 2447
		if step == "cabinet" then -- 2448
			self:playOnce( -- 2449
				key, -- 2449
				"sfx", -- 2449
				"assets/audio/museum/weapon_holster.ogg", -- 2449
				0.78, -- 2449
				"museum:step:cabinet", -- 2449
				e.tick, -- 2449
				e.seq -- 2449
			) -- 2449
		elseif step == "hall" then -- 2450
			self:playOnce( -- 2451
				key, -- 2451
				"sfx", -- 2451
				"assets/audio/museum/child_steps_echo.ogg", -- 2451
				0.76, -- 2451
				"museum:step:hall", -- 2451
				e.tick, -- 2451
				e.seq -- 2451
			) -- 2451
		elseif step == "lamp" then -- 2452
			self:playOnce( -- 2453
				key, -- 2453
				"sfx", -- 2453
				"assets/audio/museum/lamp_turn.ogg", -- 2453
				0.82, -- 2453
				"museum:step:lamp", -- 2453
				e.tick, -- 2453
				e.seq -- 2453
			) -- 2453
		elseif step == "knock" then -- 2454
			local knockPath = cnt >= 2 and "assets/audio/museum/knock_cabinet_second.ogg" or "assets/audio/museum/knock_hall_first.ogg" -- 2455
			self:playOnce( -- 2458
				key, -- 2458
				"sfx", -- 2458
				knockPath, -- 2458
				0.9, -- 2458
				"museum:step:knock:" .. tostring(cnt), -- 2458
				e.tick, -- 2458
				e.seq -- 2458
			) -- 2458
		end -- 2458
		return -- 2460
	end -- 2460
	if name == "museumDone" then -- 2462
		self:playOnce( -- 2463
			key, -- 2463
			"voice", -- 2463
			"assets/audio/museum/line_dawn.ogg", -- 2463
			0.88, -- 2463
			"museum:done", -- 2463
			e.tick, -- 2463
			e.seq -- 2463
		) -- 2463
		return -- 2464
	end -- 2464
	if name == "storyBeat" then -- 2466
		local beat = type(e.data.beat) == "string" and e.data.beat or "" -- 2467
		local pan = self:panFromData(e) -- 2468
		if beat == "red_cart" then -- 2469
			self:playOnce( -- 2470
				key, -- 2470
				"sfx", -- 2470
				"assets/audio/child/cart_dock.ogg", -- 2470
				0.84, -- 2470
				"story:red_cart", -- 2470
				e.tick, -- 2470
				e.seq, -- 2470
				{pan = pan} -- 2470
			) -- 2470
		elseif beat == "red_cart_memory" then -- 2471
			self:playOnce( -- 2472
				key, -- 2472
				"sfx", -- 2472
				"assets/audio/child/sewing_memory.ogg", -- 2472
				0.86, -- 2472
				"story:red_cart_memory", -- 2472
				e.tick, -- 2472
				e.seq -- 2472
			) -- 2472
		elseif beat == "footstep_near" then -- 2473
			local pNear = resolveExisting("assets/audio/foley/step_scavenger_1.ogg", "assets/audio/museum/hall_footstep.ogg") -- 2474
			self:playOnce( -- 2475
				key, -- 2475
				"sfx", -- 2475
				pNear, -- 2475
				0.76, -- 2475
				"story:footstep_near", -- 2475
				e.tick, -- 2475
				e.seq, -- 2475
				{pan = pan} -- 2475
			) -- 2475
		elseif beat == "footstep_far" then -- 2476
			local pFar = resolveExisting("assets/audio/foley/step_scavenger_2.ogg", "assets/audio/museum/hall_footstep.ogg") -- 2477
			self:playOnce( -- 2478
				key, -- 2478
				"sfx", -- 2478
				pFar, -- 2478
				0.36, -- 2478
				"story:footstep_far", -- 2478
				e.tick, -- 2478
				e.seq, -- 2478
				{pan = pan} -- 2478
			) -- 2478
		elseif beat == "ditch" or beat == "path_burrow" then -- 2479
			self:playOnce( -- 2480
				key, -- 2480
				"sfx", -- 2480
				"assets/audio/child/twig_snap.ogg", -- 2480
				0.76, -- 2480
				"story:" .. beat, -- 2480
				e.tick, -- 2480
				e.seq, -- 2480
				{pan = pan} -- 2480
			) -- 2480
		elseif beat == "path_ditch" then -- 2481
			self:playOnce( -- 2482
				key, -- 2482
				"sfx", -- 2482
				"assets/audio/child/dog_step.ogg", -- 2482
				0.78, -- 2482
				"story:path_ditch", -- 2482
				e.tick, -- 2482
				e.seq, -- 2482
				{pan = pan} -- 2482
			) -- 2482
		elseif beat == "water_lantern" then -- 2483
			self:playOnce( -- 2484
				key, -- 2484
				"sfx", -- 2484
				"assets/audio/tower/lamp_move.ogg", -- 2484
				0.74, -- 2484
				"story:water_lantern", -- 2484
				e.tick, -- 2484
				e.seq -- 2484
			) -- 2484
		elseif beat == "tower_door" then -- 2485
			self:playOnce( -- 2486
				key, -- 2486
				"sfx", -- 2486
				"assets/audio/tower/door_open.ogg", -- 2486
				0.78, -- 2486
				"story:tower_door", -- 2486
				e.tick, -- 2486
				e.seq -- 2486
			) -- 2486
		elseif beat == "tower_threshold" then -- 2487
			local pStep = resolveExisting("assets/audio/foley/step_child_stone_1.ogg", "assets/audio/museum/hall_footstep.ogg") -- 2488
			self:playOnce( -- 2489
				key, -- 2489
				"sfx", -- 2489
				pStep, -- 2489
				0.68, -- 2489
				"story:tower_threshold", -- 2489
				e.tick, -- 2489
				e.seq -- 2489
			) -- 2489
		elseif beat == "tower_handover" then -- 2490
			self:playOnce( -- 2491
				key, -- 2491
				"sfx", -- 2491
				"assets/audio/tower/needle_case_place.ogg", -- 2491
				0.86, -- 2491
				"story:tower_handover", -- 2491
				e.tick, -- 2491
				e.seq -- 2491
			) -- 2491
		elseif beat == "talent_picked" then -- 2492
			local pTal = resolveExisting("assets/audio/ui/talent_pick.ogg", "assets/audio/combat/reload_solved.ogg") -- 2493
			self:playOnce( -- 2494
				key, -- 2494
				"sfx", -- 2494
				pTal, -- 2494
				0.82, -- 2494
				"story:talent_picked", -- 2494
				e.tick, -- 2494
				e.seq -- 2494
			) -- 2494
		end -- 2494
	end -- 2494
end -- 2167
function AudioDirector.prototype.hasPlayed(self, dedupeKey) -- 2499
	return self.dedupeSet[dedupeKey] == true -- 2500
end -- 2499
function AudioDirector.prototype.getPlayLog(self) -- 2503
	return self.playLog -- 2504
end -- 2503
function AudioDirector.prototype.getLastEntry(self) -- 2507
	if #self.playLog == 0 then -- 2508
		return nil -- 2509
	end -- 2509
	return self.playLog[#self.playLog] -- 2511
end -- 2507
function AudioDirector.prototype.clearPlayLog(self) -- 2514
	self.playLog = {} -- 2515
end -- 2514
function AudioDirector.prototype.getTrackList(self) -- 2518
	return ALL_TRACKS -- 2519
end -- 2518
function AudioDirector.prototype.pruneStoppedSources(self, maxKeep) -- 2522
	local w = 0 -- 2523
	local i = 0 -- 2524
	do -- 2524
		i = 0 -- 2525
		while i < #self.activeSources do -- 2525
			local src = self.activeSources[i + 1] -- 2526
			if src.playing then -- 2527
				self.activeSources[w + 1] = src -- 2528
				w = w + 1 -- 2529
			else -- 2529
				src:removeFromParent(true) -- 2531
			end -- 2531
			i = i + 1 -- 2525
		end -- 2525
	end -- 2525
	__TS__ArraySetLength(self.activeSources, w) -- 2534
	if maxKeep ~= nil and #self.activeSources > maxKeep then -- 2535
		local drop = #self.activeSources - maxKeep -- 2536
		local d = 0 -- 2537
		do -- 2537
			d = 0 -- 2538
			while d < drop do -- 2538
				local old = self.activeSources[d + 1] -- 2539
				old:stop(0) -- 2540
				old:removeFromParent(true) -- 2541
				d = d + 1 -- 2538
			end -- 2538
		end -- 2538
		local k = 0 -- 2543
		do -- 2543
			k = 0 -- 2544
			while k < maxKeep do -- 2544
				self.activeSources[k + 1] = self.activeSources[k + drop + 1] -- 2545
				k = k + 1 -- 2544
			end -- 2544
		end -- 2544
		__TS__ArraySetLength(self.activeSources, maxKeep) -- 2547
	end -- 2547
end -- 2522
function AudioDirector.prototype.pruneStoppedUiSources(self) -- 2551
	local w = 0 -- 2552
	local i = 0 -- 2553
	do -- 2553
		i = 0 -- 2554
		while i < #self.uiSources do -- 2554
			local src = self.uiSources[i + 1] -- 2555
			if src.playing then -- 2556
				self.uiSources[w + 1] = src -- 2557
				w = w + 1 -- 2558
			else -- 2558
				src:removeFromParent(true) -- 2560
			end -- 2560
			i = i + 1 -- 2554
		end -- 2554
	end -- 2554
	__TS__ArraySetLength(self.uiSources, w) -- 2563
end -- 2551
function AudioDirector.prototype.recordLog(self, entry) -- 2566
	local ____self_playLog_27 = self.playLog -- 2567
	____self_playLog_27[#____self_playLog_27 + 1] = entry -- 2567
	if #self.playLog > MAX_PLAY_LOG then -- 2568
		table.remove(self.playLog, 1) -- 2569
	end -- 2569
end -- 2566
return ____exports -- 2566
