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
local ALL_TRACKS = { -- 114
	"voice", -- 114
	"wind", -- 114
	"water", -- 114
	"ambience", -- 114
	"sfx" -- 114
} -- 114
local MAX_PLAY_LOG = 256 -- 115
local MAX_BGM_LOG = 64 -- 116
local VOL_EPS = 0.0015 -- 117
--- 切后台/失焦：总线淡出与淡入时长（秒）。硬切 setPauseAllCurrent 会在波形中途瞬断产生爆音。
local SUSPEND_FADE_OUT_SEC = 0.14 -- 119
local SUSPEND_FADE_IN_SEC = 0.2 -- 120
--- 挂起淡出归零后额外等待的静音缓冲时长（秒），确保音频线程先刷出一块零帧再 freeze SoLoud。
local SUSPEND_SILENCE_HOLD_SEC = 0.045 -- 122
--- 低通滤波器截止频率硬安全边界（Hz）：严守奈奎斯特余量，并在淡出结束后真正卸载滤波器。
local LOWPASS_MIN_HZ = 120 -- 124
local LOWPASS_MAX_HZ = 6000 -- 125
local LOWPASS_RELEASE_HZ = 5800 -- 126
local LOWPASS_DETACH_PAD_SEC = 0.06 -- 127
--- 慢时换弹/选卡聚焦期间环境轨平滑压暗倍率（取代危险且对子声部无效的 bus.playSpeed 缩放）。
local SLOWMO_ENV_GAIN = 0.55 -- 129
--- 单次 BGM 起播失败后的重试间隔（秒）与最大重试次数。
local BGM_RETRY_DELAY_SEC = 0.6 -- 131
local BGM_MAX_RETRY = 3 -- 132
--- 循环/环境槽首播失败后的重试节流间隔（秒）。
local LOOP_RETRY_DELAY_SEC = 0.8 -- 134
--- UI fallback 句柄数组上限（防止无 AudioSource 环境下无限增长）。
local MAX_UI_HANDLERS = 8 -- 136
--- 音频健康自检：连续多少帧「BGM 槽该响却不响」后强制恢复并写诊断日志。
local AUDIO_HEALTH_FRAMES = 90 -- 138
--- 运行时诊断日志（写在存档可写目录，Windows 便携包即 saves/ 下）。
local AUDIO_DIAG_FILE = "audio-diag.log" -- 140
local AUDIO_DIAG_MAX_LINES = 120 -- 141
--- 空村铁盆段内 X（与 village_undertable.ts VILLAGE_BASIN_OFFSET_X = 548 保持单一真源对齐）
local VILLAGE_BASIN_OFFSET_X = 548 -- 143
local VILLAGE_BASIN_HIT_RADIUS = 24 -- 144
local VILLAGE_SOFT_HIT_RADIUS = 34 -- 145
local UI_PREWARM_FILES = { -- 147
	"assets/audio/ui/menu_hover.ogg", -- 148
	"assets/audio/ui/menu_confirm.ogg", -- 149
	"assets/audio/ui/menu_back.ogg", -- 150
	"assets/audio/ui/game_start.ogg", -- 151
	"assets/audio/ui/pause_open.ogg", -- 152
	"assets/audio/ui/pause_close.ogg", -- 153
	"assets/audio/ui/setting_toggle.ogg", -- 154
	"assets/audio/ui/chapter_banner.ogg", -- 155
	"assets/audio/ui/talent_appear.ogg", -- 156
	"assets/audio/ui/talent_pick.ogg", -- 157
	"assets/audio/ui/segment_clear.ogg" -- 158
} -- 158
local VOICE_CUE_ROOT = "assets/audio/voice_cue/" -- 161
local SPEAKER_VOICE_CUES = { -- 162
	zhoushu = {VOICE_CUE_ROOT .. "zhoushu_1.ogg", VOICE_CUE_ROOT .. "zhoushu_2.ogg", VOICE_CUE_ROOT .. "zhoushu_3.ogg"}, -- 163
	xiaoman = {VOICE_CUE_ROOT .. "xiaoman_1.ogg", VOICE_CUE_ROOT .. "xiaoman_2.ogg", VOICE_CUE_ROOT .. "xiaoman_3.ogg"}, -- 168
	xiaoman_urgent = {VOICE_CUE_ROOT .. "xiaoman_urgent_1.ogg", VOICE_CUE_ROOT .. "xiaoman_urgent_2.ogg"}, -- 173
	raider = {VOICE_CUE_ROOT .. "raider_1.ogg", VOICE_CUE_ROOT .. "raider_2.ogg", VOICE_CUE_ROOT .. "raider_3.ogg"}, -- 177
	scavenger = {VOICE_CUE_ROOT .. "scavenger_1.ogg", VOICE_CUE_ROOT .. "scavenger_2.ogg", VOICE_CUE_ROOT .. "scavenger_3.ogg"}, -- 182
	guard = {VOICE_CUE_ROOT .. "guard_1.ogg", VOICE_CUE_ROOT .. "guard_2.ogg", VOICE_CUE_ROOT .. "guard_3.ogg"}, -- 187
	father = {VOICE_CUE_ROOT .. "father_1.ogg", VOICE_CUE_ROOT .. "father_2.ogg"}, -- 192
	mother = {VOICE_CUE_ROOT .. "mother_1.ogg", VOICE_CUE_ROOT .. "mother_2.ogg"}, -- 196
	narrator = {VOICE_CUE_ROOT .. "narrator_1.ogg", VOICE_CUE_ROOT .. "narrator_2.ogg"} -- 200
} -- 200
local function isFiniteNum(v) -- 206
	return v == v and v ~= math.huge and v ~= -math.huge -- 207
end -- 206
local function clamp01(v) -- 210
	if not isFiniteNum(v) then -- 210
		return 0 -- 212
	end -- 212
	return math.max( -- 214
		0, -- 214
		math.min(1, v) -- 214
	) -- 214
end -- 210
local function clampPan(v) -- 217
	if not isFiniteNum(v) then -- 217
		return 0 -- 219
	end -- 219
	return math.max( -- 221
		-0.85, -- 221
		math.min(0.85, v) -- 221
	) -- 221
end -- 217
local function clampLowpassHz(hz) -- 224
	if not isFiniteNum(hz) then -- 224
		return LOWPASS_RELEASE_HZ -- 226
	end -- 226
	return math.max( -- 228
		LOWPASS_MIN_HZ, -- 228
		math.min(LOWPASS_MAX_HZ, hz) -- 228
	) -- 228
end -- 224
--- Dora SSR Lua 运行时中，AudioBus / AudioSource 为带 __call 元表的可调用表（type 为 "table" 而非 "function"）。
-- 统一以 isCallableCtor 判定，避免音轨总线与循环声源在实机下退化失效。
local function isCallableCtor(ctor) -- 235
	return ctor ~= nil and (type(ctor) == "function" or type(ctor) == "table") -- 236
end -- 235
local function safeCreateBus() -- 239
	if not isCallableCtor(AudioBus) then -- 239
		return nil -- 241
	end -- 241
	do -- 241
		local function ____catch() -- 241
			return true, nil -- 246
		end -- 246
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 246
			return true, AudioBus() -- 244
		end) -- 244
		if not ____try then -- 244
			____hasReturned, ____returnValue = ____catch() -- 244
		end -- 244
		if ____hasReturned then -- 244
			return ____returnValue -- 243
		end -- 243
	end -- 243
end -- 239
local function safeCreateSource(path, autoRemove, bus) -- 250
	if not isCallableCtor(AudioSource) then -- 250
		return nil -- 256
	end -- 256
	do -- 256
		local function ____catch() -- 256
			return true, nil -- 261
		end -- 261
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 261
			return true, AudioSource(path, autoRemove, bus) -- 259
		end) -- 259
		if not ____try then -- 259
			____hasReturned, ____returnValue = ____catch() -- 259
		end -- 259
		if ____hasReturned then -- 259
			return ____returnValue -- 258
		end -- 258
	end -- 258
end -- 250
local function safeAudioPlay(path, loop) -- 265
	if type(Audio) == "nil" or type(Audio.play) ~= "function" then -- 265
		return 0 -- 267
	end -- 267
	do -- 267
		local function ____catch() -- 267
			return true, 0 -- 272
		end -- 272
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 272
			return true, Audio:play(path, loop) -- 270
		end) -- 270
		if not ____try then -- 270
			____hasReturned, ____returnValue = ____catch() -- 270
		end -- 270
		if ____hasReturned then -- 270
			return ____returnValue -- 269
		end -- 269
	end -- 269
end -- 265
local function safePlayBackground(src) -- 276
	do -- 276
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 276
			if type(src.playBackground) == "function" then -- 276
				return true, src:playBackground() -- 279
			end -- 279
		end) -- 279
		if ____try and ____hasReturned then -- 279
			return ____returnValue -- 277
		end -- 277
	end -- 277
	do -- 277
		local function ____catch() -- 277
			return true, false -- 287
		end -- 287
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 287
			return true, src:play() -- 285
		end) -- 285
		if not ____try then -- 285
			____hasReturned, ____returnValue = ____catch() -- 285
		end -- 285
		if ____hasReturned then -- 285
			return ____returnValue -- 284
		end -- 284
	end -- 284
end -- 276
local function safeSetLowpass(bus, active, cutoffHz, fadeSec, alreadyAttached) -- 291
	if bus == nil then -- 291
		return alreadyAttached -- 299
	end -- 299
	local safeCutoff = clampLowpassHz(cutoffHz) -- 301
	local safeFade = math.max( -- 302
		0.02, -- 302
		isFiniteNum(fadeSec) and fadeSec or 0.2 -- 302
	) -- 302
	do -- 302
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 302
			if active then -- 302
				if not alreadyAttached then -- 302
					bus:setFilter(0, "BiquadResonant") -- 306
					bus:setFilterParameter(0, 0, 0) -- 308
					bus:setFilterParameter(0, 1, 0) -- 309
					bus:setFilterParameter(0, 2, LOWPASS_RELEASE_HZ) -- 310
					bus:setFilterParameter(0, 3, 1.15) -- 311
					bus:setFilterParameter(0, 0, 0) -- 312
				end -- 312
				bus:fadeFilterParameter(0, 0, 1, safeFade) -- 314
				bus:fadeFilterParameter(0, 2, safeCutoff, safeFade) -- 315
				return true, true -- 316
			elseif alreadyAttached then -- 316
				bus:fadeFilterParameter(0, 2, LOWPASS_RELEASE_HZ, safeFade) -- 318
				bus:fadeFilterParameter(0, 0, 0, safeFade) -- 319
			end -- 319
		end) -- 319
		if ____try and ____hasReturned then -- 319
			return ____returnValue -- 303
		end -- 303
	end -- 303
	return alreadyAttached -- 324
end -- 291
local function safeClearLowpass(bus) -- 327
	if bus == nil then -- 327
		return -- 329
	end -- 329
	do -- 329
		pcall(function() -- 329
			bus:setFilter(0, "") -- 332
		end) -- 332
	end -- 332
end -- 327
local function resolveExisting(preferred, fallback) -- 338
	if preferred ~= "" and Content:exist(preferred) then -- 338
		return preferred -- 340
	end -- 340
	return fallback -- 342
end -- 338
____exports.AudioDirector = __TS__Class() -- 345
local AudioDirector = ____exports.AudioDirector -- 345
AudioDirector.name = "AudioDirector" -- 345
function AudioDirector.prototype.____constructor(self) -- 432
	self.lastAppliedBgmBusGain = -1 -- 354
	self.lastAppliedUiBusGain = -1 -- 355
	self.bgmVolume = 1 -- 356
	self.bgmMuted = false -- 357
	self.userMasterVol = 1 -- 360
	self.userBgmVol = 0.8 -- 361
	self.userSfxVol = 0.9 -- 362
	self.userVoiceVol = 1 -- 363
	self.activeSources = {} -- 366
	self.activeHandlers = {} -- 367
	self.uiSources = {} -- 368
	self.uiHandlers = {} -- 369
	self.activeLoops = {} -- 370
	self.sceneAmbSlots = {} -- 371
	self.bgmFadeTimer = 0 -- 377
	self.bgmFadeDuration = 0 -- 378
	self.bgmTargetDuck = 1 -- 381
	self.bgmDuckGain = 1 -- 382
	self.bgmVoiceDuckHold = 0 -- 383
	self.bgmVoiceDuckFloor = 0.48 -- 384
	self.bgmManualDuck = 1 -- 385
	self.bgmPauseGain = 1 -- 386
	self.bgmMenuSubGain = 1 -- 387
	self.bgmMuffled = false -- 388
	self.menuSubMuffled = false -- 389
	self.spaceMuffled = false -- 390
	self.bgmFilterMode = "none" -- 391
	self.envFilterMode = "none" -- 392
	self.bgmFilterAttached = false -- 393
	self.windFilterAttached = false -- 394
	self.ambFilterAttached = false -- 395
	self.waterFilterAttached = false -- 396
	self.bgmFilterDetachAt = -1 -- 397
	self.windFilterDetachAt = -1 -- 398
	self.ambFilterDetachAt = -1 -- 399
	self.waterFilterDetachAt = -1 -- 400
	self.worldSlowmoEnvGain = 1 -- 401
	self.bgmLog = {} -- 402
	self.dedupeSet = {} -- 404
	self.playLog = {} -- 405
	self.uiCooldowns = {} -- 406
	self.foleyCooldowns = {} -- 407
	self.variantLastIdx = {} -- 408
	self.clockSec = 0 -- 409
	self.jitterSeq = 0 -- 410
	self.dialogueCueCount = 0 -- 411
	self.lastDialogueCueSpeaker = "" -- 412
	self.camCenterX = 0 -- 413
	self.camSpanX = 1000 -- 414
	self.paused = false -- 415
	self.appSuspended = false -- 416
	self.worldPlaySpeed = 1 -- 417
	self.suspendGain = 1 -- 420
	self.suspendTarget = 1 -- 421
	self.suspendPausePending = false -- 422
	self.suspendHoldTimer = 0 -- 423
	self.retiringBgm = {} -- 425
	self.healthStallFrames = 0 -- 426
	self.bgmRecoverAttempts = 0 -- 427
	self.diagLines = {} -- 428
	self.diagDirty = false -- 429
	self.lastDiagFlushSec = -99 -- 430
	self.buses = { -- 433
		voice = safeCreateBus(), -- 434
		wind = safeCreateBus(), -- 435
		water = safeCreateBus(), -- 436
		ambience = safeCreateBus(), -- 437
		sfx = safeCreateBus() -- 438
	} -- 438
	self.bgmBus = safeCreateBus() -- 440
	self.uiBus = safeCreateBus() -- 441
	self.trackVolumes = { -- 442
		voice = 1, -- 443
		wind = 1, -- 444
		water = 1, -- 445
		ambience = 1, -- 446
		sfx = 1 -- 447
	} -- 447
	self.trackMuted = { -- 449
		voice = false, -- 450
		wind = false, -- 451
		water = false, -- 452
		ambience = false, -- 453
		sfx = false -- 454
	} -- 454
	self.lastAppliedTrackGain = { -- 456
		voice = -1, -- 457
		wind = -1, -- 458
		water = -1, -- 459
		ambience = -1, -- 460
		sfx = -1 -- 461
	} -- 461
	self:syncAllBusGains() -- 463
end -- 432
function AudioDirector.prototype.attachHost(self, parent) -- 467
	if self.hostNode ~= nil then -- 467
		return -- 469
	end -- 469
	local n = Node() -- 471
	n.order = -1 -- 472
	n:addTo(parent) -- 473
	self.hostNode = n -- 474
end -- 467
function AudioDirector.prototype.prewarmUiAudio(self) -- 478
	local list = {} -- 479
	local i = 0 -- 480
	do -- 480
		i = 0 -- 481
		while i < #UI_PREWARM_FILES do -- 481
			local p = UI_PREWARM_FILES[i + 1] -- 482
			if Content:exist(p) then -- 482
				list[#list + 1] = p -- 484
			end -- 484
			i = i + 1 -- 481
		end -- 481
	end -- 481
	if #list == 0 then -- 481
		return -- 488
	end -- 488
	if type(thread) == "function" and type(Cache) ~= "nil" and type(Cache.loadAsync) == "function" then -- 488
		do -- 488
			local ____try, ____hasReturned, ____returnValue = pcall(function() -- 488
				thread(function() -- 492
					Cache:loadAsync(list) -- 493
					return true -- 494
				end) -- 492
				return true -- 496
			end) -- 496
			if ____try and ____hasReturned then -- 496
				return ____returnValue -- 491
			end -- 491
		end -- 491
	end -- 491
	if type(Cache) ~= "nil" and type(Cache.load) == "function" then -- 491
		do -- 491
			i = 0 -- 502
			while i < #list do -- 502
				do -- 502
					pcall(function() -- 502
						Cache:load(list[i + 1]) -- 504
					end) -- 504
				end -- 504
				i = i + 1 -- 502
			end -- 502
		end -- 502
	end -- 502
end -- 478
function AudioDirector.prototype.setCameraRef(self, centerX, worldSpanX) -- 513
	self.camCenterX = centerX -- 514
	self.camSpanX = math.max(240, worldSpanX) -- 515
end -- 513
function AudioDirector.prototype.panForWorldX(self, worldX) -- 519
	return clampPan((worldX - self.camCenterX) / (self.camSpanX * 0.48)) -- 520
end -- 519
function AudioDirector.prototype.pickVariant(self, poolKey, candidates) -- 524
	if #candidates == 0 then -- 524
		return "" -- 526
	end -- 526
	if #candidates == 1 then -- 526
		return candidates[1] -- 529
	end -- 529
	local prev = self.variantLastIdx[poolKey] or -1 -- 531
	self.jitterSeq = (self.jitterSeq + 1) % 97 -- 532
	local idx = (prev + 1 + self.jitterSeq % (#candidates - 1)) % #candidates -- 533
	if idx == prev then -- 533
		idx = (prev + 1) % #candidates -- 535
	end -- 535
	self.variantLastIdx[poolKey] = idx -- 537
	return candidates[idx + 1] -- 538
end -- 524
function AudioDirector.prototype.applyUserVolumes(self, s) -- 542
	local nextMaster = clamp01(s.masterVol) -- 543
	local nextBgm = clamp01(s.bgmVol) -- 544
	local nextSfx = clamp01(s.sfxVol) -- 545
	local nextVoice = clamp01(s.voiceVol) -- 546
	if nextMaster > self.userMasterVol + VOL_EPS and self:isAllMuted() then -- 546
		self:setAllMuted(false) -- 549
	else -- 549
		if nextBgm > self.userBgmVol + VOL_EPS and self.bgmMuted then -- 549
			self.bgmMuted = false -- 552
		end -- 552
		if nextSfx > self.userSfxVol + VOL_EPS and self.trackMuted.sfx then -- 552
			self.trackMuted.sfx = false -- 555
			self.trackMuted.wind = false -- 556
			self.trackMuted.water = false -- 557
			self.trackMuted.ambience = false -- 558
		end -- 558
		if nextVoice > self.userVoiceVol + VOL_EPS and self.trackMuted.voice then -- 558
			self.trackMuted.voice = false -- 561
		end -- 561
	end -- 561
	self.userMasterVol = nextMaster -- 564
	self.userBgmVol = nextBgm -- 565
	self.userSfxVol = nextSfx -- 566
	self.userVoiceVol = nextVoice -- 567
	self:syncAllBusGains() -- 568
end -- 542
function AudioDirector.prototype.getUserVolumes(self) -- 571
	return {masterVol = self.userMasterVol, bgmVol = self.userBgmVol, sfxVol = self.userSfxVol, voiceVol = self.userVoiceVol} -- 572
end -- 571
function AudioDirector.prototype.isPaused(self) -- 580
	return self.paused -- 581
end -- 580
function AudioDirector.prototype.isAppSuspended(self) -- 584
	return self.appSuspended -- 585
end -- 584
function AudioDirector.prototype.getTrackVolume(self, track) -- 588
	return self.trackVolumes[track] -- 589
end -- 588
function AudioDirector.prototype.setTrackVolume(self, track, volume) -- 592
	local clamped = clamp01(volume) -- 593
	if math.abs(self.trackVolumes[track] - clamped) < VOL_EPS then -- 593
		return -- 595
	end -- 595
	self.trackVolumes[track] = clamped -- 597
	self:syncBusGain(track) -- 598
end -- 592
function AudioDirector.prototype.getBgmVolume(self) -- 601
	return self.bgmVolume -- 602
end -- 601
function AudioDirector.prototype.setBgmVolume(self, volume) -- 605
	local clamped = clamp01(volume) -- 606
	if math.abs(self.bgmVolume - clamped) < VOL_EPS then -- 606
		return -- 608
	end -- 608
	self.bgmVolume = clamped -- 610
	self:syncBgmBusGain() -- 611
end -- 605
function AudioDirector.prototype.isTrackMuted(self, track) -- 614
	return self.trackMuted[track] -- 615
end -- 614
function AudioDirector.prototype.setTrackMuted(self, track, muted) -- 618
	if self.trackMuted[track] == muted then -- 618
		return -- 620
	end -- 620
	self.trackMuted[track] = muted -- 622
	self:syncBusGain(track) -- 623
	if track == "sfx" then -- 623
		self:syncUiBusGain() -- 625
	end -- 625
end -- 618
function AudioDirector.prototype.isAllMuted(self) -- 630
	if not self.bgmMuted then -- 630
		return false -- 632
	end -- 632
	local i = 0 -- 634
	do -- 634
		i = 0 -- 635
		while i < #ALL_TRACKS do -- 635
			if not self.trackMuted[ALL_TRACKS[i + 1]] then -- 635
				return false -- 637
			end -- 637
			i = i + 1 -- 635
		end -- 635
	end -- 635
	return true -- 640
end -- 630
function AudioDirector.prototype.setAllMuted(self, muted) -- 644
	local i = 0 -- 645
	do -- 645
		i = 0 -- 646
		while i < #ALL_TRACKS do -- 646
			self.trackMuted[ALL_TRACKS[i + 1]] = muted -- 647
			self:syncBusGain(ALL_TRACKS[i + 1]) -- 648
			i = i + 1 -- 646
		end -- 646
	end -- 646
	self.bgmMuted = muted -- 650
	self:syncBgmBusGain() -- 651
	self:syncUiBusGain() -- 652
end -- 644
function AudioDirector.prototype.toggleAllMuted(self) -- 656
	local next = not self:isAllMuted() -- 657
	self:setAllMuted(next) -- 658
	return next -- 659
end -- 656
function AudioDirector.prototype.unlockAndResyncAfterGesture(self) -- 667
	self:prewarmUiAudio() -- 668
	self:syncAllBusGains() -- 669
	if self.appSuspended then -- 669
		return -- 671
	end -- 671
	self:resyncLoopMap(self.activeLoops) -- 673
	self:resyncLoopMap(self.sceneAmbSlots) -- 674
	if self.menuAmbSlot ~= nil then -- 674
		self:resyncSingleLoop(self.menuAmbSlot) -- 676
	end -- 676
	if self.bgmCurrent ~= nil then -- 676
		local slot = self.bgmCurrent -- 679
		local stillPlaying = slot.source ~= nil and slot.source.playing -- 680
		local shouldStart = slot.looping or not slot.startedOnce -- 682
		if not stillPlaying and slot.handler == nil and shouldStart and slot.path ~= "" and Content:exist(slot.path) then -- 682
			self:startBgmSlotSource(slot) -- 684
		else -- 684
			self:applyBgmSlotGain(slot) -- 686
		end -- 686
	end -- 686
	if self.bgmLayer ~= nil and self.bgmLayer.targetMix > 0.01 then -- 686
		local layer = self.bgmLayer -- 690
		local stillPlaying = layer.source ~= nil and layer.source.playing -- 691
		if not stillPlaying and layer.handler == nil and layer.path ~= "" and Content:exist(layer.path) then -- 691
			self:startBgmLayerSource(layer) -- 693
		else -- 693
			self:applyBgmLayerGain(layer) -- 695
		end -- 695
	end -- 695
end -- 667
function AudioDirector.prototype.resyncLoopMap(self, map) -- 700
	for loopId in pairs(map) do -- 701
		self:resyncSingleLoop(map[loopId]) -- 702
	end -- 702
end -- 700
function AudioDirector.prototype.resyncSingleLoop(self, entry) -- 706
	local bus = self.buses[entry.track] -- 707
	local trackGain = self:effectiveTrackGain(entry.track) -- 708
	local targetVol = bus ~= nil and entry.volume or entry.volume * trackGain -- 709
	local stillPlaying = entry.source ~= nil and entry.source.playing -- 710
	if stillPlaying or entry.handler ~= nil then -- 710
		if entry.source ~= nil and math.abs(entry.lastAppliedVol - targetVol) >= VOL_EPS then -- 710
			entry.source.volume = targetVol -- 713
			entry.lastAppliedVol = targetVol -- 714
		end -- 714
		return -- 716
	end -- 716
	if entry.source ~= nil then -- 716
		do -- 716
			pcall(function() -- 716
				entry.source:removeFromParent(true) -- 720
			end) -- 720
		end -- 720
		entry.source = nil -- 724
	end -- 724
	if entry.path ~= "" and Content:exist(entry.path) then -- 724
		local created = safeCreateSource(entry.path, false, bus) -- 727
		if created ~= nil then -- 727
			created.looping = true -- 729
			created.volume = targetVol -- 730
			if self.hostNode ~= nil then -- 730
				created:addTo(self.hostNode) -- 732
			end -- 732
			if created:play() then -- 732
				entry.source = created -- 735
				entry.lastAppliedVol = targetVol -- 736
			else -- 736
				created:removeFromParent(true) -- 738
			end -- 738
		else -- 738
			local h = safeAudioPlay(entry.path, true) -- 741
			if h > 0 then -- 741
				entry.handler = h -- 743
			end -- 743
		end -- 743
	end -- 743
end -- 706
function AudioDirector.prototype.setWorldPlaySpeed(self, speed) -- 756
	local next = isFiniteNum(speed) and math.max( -- 757
		0.25, -- 757
		math.min(2, speed) -- 757
	) or 1 -- 757
	local wasMuffled = self.bgmMuffled -- 758
	local wantMuffle = next < 0.85 -- 759
	if wantMuffle ~= self.bgmMuffled then -- 759
		self.bgmMuffled = wantMuffle -- 761
		self:refreshBgmFilter() -- 762
		self:refreshEnvFilter() -- 763
		if wasMuffled and not wantMuffle then -- 763
			self:diagEvent("slowmo-exit") -- 765
		end -- 765
	end -- 765
	if math.abs(next - self.worldPlaySpeed) < 0.001 then -- 765
		return -- 769
	end -- 769
	self.worldPlaySpeed = next -- 771
end -- 756
function AudioDirector.prototype.setSpaceMuffled(self, muffled) -- 775
	if self.spaceMuffled == muffled then -- 775
		return -- 777
	end -- 777
	self.spaceMuffled = muffled -- 779
	self:refreshEnvFilter() -- 780
end -- 775
function AudioDirector.prototype.setMenuSubscreenMuffled(self, muffled) -- 784
	if self.menuSubMuffled == muffled then -- 784
		return -- 786
	end -- 786
	self.menuSubMuffled = muffled -- 788
	self:refreshBgmFilter() -- 789
end -- 784
function AudioDirector.prototype.refreshBgmFilter(self) -- 792
	local nextMode = "none" -- 793
	if self.paused then -- 793
		nextMode = "pause" -- 795
	elseif self.bgmMuffled then -- 795
		nextMode = "slowmo" -- 797
	elseif self.menuSubMuffled then -- 797
		nextMode = "menusub" -- 799
	end -- 799
	if nextMode == self.bgmFilterMode then -- 799
		return -- 802
	end -- 802
	self.bgmFilterMode = nextMode -- 804
	if nextMode == "slowmo" then -- 804
		self.bgmFilterDetachAt = -1 -- 806
		self.bgmFilterAttached = safeSetLowpass( -- 807
			self.bgmBus, -- 807
			true, -- 807
			950, -- 807
			0.18, -- 807
			self.bgmFilterAttached -- 807
		) -- 807
	elseif nextMode == "pause" then -- 807
		self.bgmFilterDetachAt = -1 -- 809
		self.bgmFilterAttached = safeSetLowpass( -- 810
			self.bgmBus, -- 810
			true, -- 810
			1350, -- 810
			0.22, -- 810
			self.bgmFilterAttached -- 810
		) -- 810
	elseif nextMode == "menusub" then -- 810
		self.bgmFilterDetachAt = -1 -- 812
		self.bgmFilterAttached = safeSetLowpass( -- 813
			self.bgmBus, -- 813
			true, -- 813
			3600, -- 813
			0.25, -- 813
			self.bgmFilterAttached -- 813
		) -- 813
	else -- 813
		self.bgmFilterAttached = safeSetLowpass( -- 815
			self.bgmBus, -- 815
			false, -- 815
			LOWPASS_RELEASE_HZ, -- 815
			0.25, -- 815
			self.bgmFilterAttached -- 815
		) -- 815
		if self.bgmFilterAttached then -- 815
			self.bgmFilterDetachAt = self.clockSec + 0.25 + LOWPASS_DETACH_PAD_SEC -- 817
		end -- 817
	end -- 817
end -- 792
function AudioDirector.prototype.refreshEnvFilter(self) -- 822
	local nextMode = "none" -- 823
	if self.paused then -- 823
		nextMode = "pause" -- 825
	elseif self.spaceMuffled then -- 825
		nextMode = "space" -- 827
	elseif self.bgmMuffled then -- 827
		nextMode = "slowmo" -- 829
	end -- 829
	if nextMode == self.envFilterMode then -- 829
		return -- 832
	end -- 832
	self.envFilterMode = nextMode -- 834
	if nextMode == "pause" then -- 834
		self.windFilterDetachAt = -1 -- 836
		self.ambFilterDetachAt = -1 -- 837
		self.waterFilterDetachAt = -1 -- 838
		self.windFilterAttached = safeSetLowpass( -- 839
			self.buses.wind, -- 839
			true, -- 839
			900, -- 839
			0.22, -- 839
			self.windFilterAttached -- 839
		) -- 839
		self.ambFilterAttached = safeSetLowpass( -- 840
			self.buses.ambience, -- 840
			true, -- 840
			1100, -- 840
			0.22, -- 840
			self.ambFilterAttached -- 840
		) -- 840
		self.waterFilterAttached = safeSetLowpass( -- 841
			self.buses.water, -- 841
			true, -- 841
			1000, -- 841
			0.22, -- 841
			self.waterFilterAttached -- 841
		) -- 841
	elseif nextMode == "space" then -- 841
		self.windFilterDetachAt = -1 -- 843
		self.ambFilterDetachAt = -1 -- 844
		self.windFilterAttached = safeSetLowpass( -- 845
			self.buses.wind, -- 845
			true, -- 845
			1100, -- 845
			0.25, -- 845
			self.windFilterAttached -- 845
		) -- 845
		self.ambFilterAttached = safeSetLowpass( -- 846
			self.buses.ambience, -- 846
			true, -- 846
			1450, -- 846
			0.25, -- 846
			self.ambFilterAttached -- 846
		) -- 846
		self.waterFilterAttached = safeSetLowpass( -- 847
			self.buses.water, -- 847
			false, -- 847
			LOWPASS_RELEASE_HZ, -- 847
			0.25, -- 847
			self.waterFilterAttached -- 847
		) -- 847
		if self.waterFilterAttached then -- 847
			self.waterFilterDetachAt = self.clockSec + 0.25 + LOWPASS_DETACH_PAD_SEC -- 849
		end -- 849
	elseif nextMode == "slowmo" then -- 849
		self.windFilterDetachAt = -1 -- 852
		self.ambFilterDetachAt = -1 -- 853
		self.waterFilterDetachAt = -1 -- 854
		self.windFilterAttached = safeSetLowpass( -- 855
			self.buses.wind, -- 855
			true, -- 855
			1200, -- 855
			0.18, -- 855
			self.windFilterAttached -- 855
		) -- 855
		self.ambFilterAttached = safeSetLowpass( -- 856
			self.buses.ambience, -- 856
			true, -- 856
			1500, -- 856
			0.18, -- 856
			self.ambFilterAttached -- 856
		) -- 856
		self.waterFilterAttached = safeSetLowpass( -- 857
			self.buses.water, -- 857
			true, -- 857
			1300, -- 857
			0.18, -- 857
			self.waterFilterAttached -- 857
		) -- 857
	else -- 857
		self.windFilterAttached = safeSetLowpass( -- 859
			self.buses.wind, -- 859
			false, -- 859
			LOWPASS_RELEASE_HZ, -- 859
			0.25, -- 859
			self.windFilterAttached -- 859
		) -- 859
		self.ambFilterAttached = safeSetLowpass( -- 860
			self.buses.ambience, -- 860
			false, -- 860
			LOWPASS_RELEASE_HZ, -- 860
			0.25, -- 860
			self.ambFilterAttached -- 860
		) -- 860
		self.waterFilterAttached = safeSetLowpass( -- 861
			self.buses.water, -- 861
			false, -- 861
			LOWPASS_RELEASE_HZ, -- 861
			0.25, -- 861
			self.waterFilterAttached -- 861
		) -- 861
		local detachAt = self.clockSec + 0.25 + LOWPASS_DETACH_PAD_SEC -- 862
		if self.windFilterAttached then -- 862
			self.windFilterDetachAt = detachAt -- 864
		end -- 864
		if self.ambFilterAttached then -- 864
			self.ambFilterDetachAt = detachAt -- 867
		end -- 867
		if self.waterFilterAttached then -- 867
			self.waterFilterDetachAt = detachAt -- 870
		end -- 870
	end -- 870
end -- 822
function AudioDirector.prototype.sweepDetachingFilters(self) -- 876
	if self.bgmFilterDetachAt >= 0 and self.clockSec >= self.bgmFilterDetachAt then -- 876
		self.bgmFilterDetachAt = -1 -- 878
		if self.bgmFilterMode == "none" and self.bgmFilterAttached then -- 878
			safeClearLowpass(self.bgmBus) -- 880
			self.bgmFilterAttached = false -- 881
		end -- 881
	end -- 881
	if self.windFilterDetachAt >= 0 and self.clockSec >= self.windFilterDetachAt then -- 881
		self.windFilterDetachAt = -1 -- 885
		if self.envFilterMode == "none" and self.windFilterAttached then -- 885
			safeClearLowpass(self.buses.wind) -- 887
			self.windFilterAttached = false -- 888
		end -- 888
	end -- 888
	if self.ambFilterDetachAt >= 0 and self.clockSec >= self.ambFilterDetachAt then -- 888
		self.ambFilterDetachAt = -1 -- 892
		if self.envFilterMode == "none" and self.ambFilterAttached then -- 892
			safeClearLowpass(self.buses.ambience) -- 894
			self.ambFilterAttached = false -- 895
		end -- 895
	end -- 895
	if self.waterFilterDetachAt >= 0 and self.clockSec >= self.waterFilterDetachAt then -- 895
		self.waterFilterDetachAt = -1 -- 899
		if (self.envFilterMode == "none" or self.envFilterMode == "space") and self.waterFilterAttached then -- 899
			safeClearLowpass(self.buses.water) -- 901
			self.waterFilterAttached = false -- 902
		end -- 902
	end -- 902
end -- 876
function AudioDirector.prototype.effectiveTrackGain(self, track) -- 907
	if self.trackMuted[track] then -- 907
		return 0 -- 909
	end -- 909
	local userCat = track == "voice" and self.userVoiceVol or self.userSfxVol -- 911
	local pauseScale = 1 -- 912
	if self.paused then -- 912
		if track == "sfx" or track == "voice" then -- 912
			pauseScale = 0 -- 915
		else -- 915
			pauseScale = 0.28 -- 918
		end -- 918
	end -- 918
	local slowmoScale = (track == "wind" or track == "water" or track == "ambience") and self.worldSlowmoEnvGain or 1 -- 921
	return clamp01(self.trackVolumes[track] * self.userMasterVol * userCat * pauseScale * slowmoScale * self.suspendGain) -- 924
end -- 907
function AudioDirector.prototype.effectiveUiGain(self) -- 927
	if self:isAllMuted() or self.trackMuted.sfx then -- 927
		return 0 -- 929
	end -- 929
	return clamp01(self.userMasterVol * self.userSfxVol * self.suspendGain) -- 931
end -- 927
function AudioDirector.prototype.effectiveBgmGain(self) -- 934
	if self.bgmMuted then -- 934
		return 0 -- 936
	end -- 936
	return clamp01(self.bgmVolume * self.bgmDuckGain * self.bgmPauseGain * self.bgmMenuSubGain * self.userMasterVol * self.userBgmVol * self.suspendGain) -- 938
end -- 934
function AudioDirector.prototype.syncBusGain(self, track) -- 949
	local bus = self.buses[track] -- 950
	local gain = self:effectiveTrackGain(track) -- 951
	if bus ~= nil then -- 951
		if math.abs(self.lastAppliedTrackGain[track] - gain) >= VOL_EPS then -- 951
			bus.volume = gain -- 954
			self.lastAppliedTrackGain[track] = gain -- 955
		end -- 955
		return -- 957
	end -- 957
	self.lastAppliedTrackGain[track] = gain -- 959
	for id in pairs(self.activeLoops) do -- 961
		local e = self.activeLoops[id] -- 962
		if e.track == track and e.source ~= nil then -- 962
			local v = e.volume * gain -- 964
			if math.abs(e.lastAppliedVol - v) >= VOL_EPS then -- 964
				e.source.volume = v -- 966
				e.lastAppliedVol = v -- 967
			end -- 967
		end -- 967
	end -- 967
	for id in pairs(self.sceneAmbSlots) do -- 971
		local e = self.sceneAmbSlots[id] -- 972
		if e.track == track and e.source ~= nil then -- 972
			local v = e.volume * gain -- 974
			if math.abs(e.lastAppliedVol - v) >= VOL_EPS then -- 974
				e.source.volume = v -- 976
				e.lastAppliedVol = v -- 977
			end -- 977
		end -- 977
	end -- 977
	if self.menuAmbSlot ~= nil and self.menuAmbSlot.track == track and self.menuAmbSlot.source ~= nil then -- 977
		local v = self.menuAmbSlot.volume * gain -- 982
		if math.abs(self.menuAmbSlot.lastAppliedVol - v) >= VOL_EPS then -- 982
			self.menuAmbSlot.source.volume = v -- 984
			self.menuAmbSlot.lastAppliedVol = v -- 985
		end -- 985
	end -- 985
end -- 949
function AudioDirector.prototype.syncUiBusGain(self) -- 990
	local gain = self:effectiveUiGain() -- 991
	if self.uiBus ~= nil and math.abs(self.lastAppliedUiBusGain - gain) >= VOL_EPS then -- 991
		self.uiBus.volume = gain -- 993
		self.lastAppliedUiBusGain = gain -- 994
	end -- 994
end -- 990
function AudioDirector.prototype.syncBgmBusGain(self) -- 998
	local gain = self:effectiveBgmGain() -- 999
	if self.bgmBus ~= nil then -- 999
		if math.abs(self.lastAppliedBgmBusGain - gain) >= VOL_EPS then -- 999
			self.bgmBus.volume = gain -- 1002
			self.lastAppliedBgmBusGain = gain -- 1003
		end -- 1003
	else -- 1003
		self.lastAppliedBgmBusGain = gain -- 1006
		if self.bgmCurrent ~= nil then -- 1006
			self:applyBgmSlotGain(self.bgmCurrent) -- 1008
		end -- 1008
		if self.bgmFading ~= nil then -- 1008
			self:applyBgmSlotGain(self.bgmFading) -- 1011
		end -- 1011
		if self.bgmLayer ~= nil then -- 1011
			self:applyBgmLayerGain(self.bgmLayer) -- 1014
		end -- 1014
	end -- 1014
end -- 998
function AudioDirector.prototype.syncAllBusGains(self) -- 1019
	local i = 0 -- 1020
	do -- 1020
		i = 0 -- 1021
		while i < #ALL_TRACKS do -- 1021
			self:syncBusGain(ALL_TRACKS[i + 1]) -- 1022
			i = i + 1 -- 1021
		end -- 1021
	end -- 1021
	self:syncBgmBusGain() -- 1024
	self:syncUiBusGain() -- 1025
end -- 1019
function AudioDirector.prototype.applyBgmSlotGain(self, slot) -- 1028
	if slot.source == nil then -- 1028
		return -- 1030
	end -- 1030
	local cueVol = clamp01(slot.baseVolume * slot.currentFade) -- 1032
	local target = self.bgmBus ~= nil and cueVol or cueVol * self:effectiveBgmGain() -- 1033
	if math.abs(slot.lastAppliedVol - target) >= VOL_EPS then -- 1033
		slot.source.volume = target -- 1035
		slot.lastAppliedVol = target -- 1036
	end -- 1036
end -- 1028
function AudioDirector.prototype.applyBgmLayerGain(self, layer) -- 1040
	if layer.source == nil then -- 1040
		return -- 1042
	end -- 1042
	local cueVol = clamp01(layer.baseVolume * layer.currentMix) -- 1044
	local target = self.bgmBus ~= nil and cueVol or cueVol * self:effectiveBgmGain() -- 1045
	if math.abs(layer.lastAppliedVol - target) >= VOL_EPS then -- 1045
		layer.source.volume = target -- 1047
		layer.lastAppliedVol = target -- 1048
	end -- 1048
end -- 1040
function AudioDirector.prototype.startBgmSlotSource(self, slot) -- 1052
	if slot.path == "" or not Content:exist(slot.path) then -- 1052
		return false -- 1054
	end -- 1054
	local src = safeCreateSource(slot.path, false, self.bgmBus) -- 1056
	if src ~= nil then -- 1056
		src.looping = slot.looping -- 1058
		if slot.looping and slot.loopPoint > 0.01 then -- 1058
			do -- 1058
				pcall(function() -- 1058
					src:setLoopPoint(slot.loopPoint) -- 1061
				end) -- 1061
			end -- 1061
		end -- 1061
		do -- 1061
			pcall(function() -- 1061
				src:setProtected(true) -- 1067
			end) -- 1067
		end -- 1067
		slot.source = src -- 1071
		local initFade = math.max(0.001, slot.currentFade) -- 1073
		local initCue = clamp01(slot.baseVolume * initFade) -- 1074
		local initVol = self.bgmBus ~= nil and initCue or initCue * self:effectiveBgmGain() -- 1075
		src.volume = math.max(0.001, initVol) -- 1076
		slot.lastAppliedVol = src.volume -- 1077
		if self.hostNode ~= nil then -- 1077
			src:addTo(self.hostNode) -- 1079
		end -- 1079
		local ok = safePlayBackground(src) -- 1081
		if ok then -- 1081
			slot.startedOnce = true -- 1083
			return true -- 1084
		end -- 1084
		src:removeFromParent(true) -- 1086
		slot.source = nil -- 1087
	end -- 1087
	local h = safeAudioPlay(slot.path, slot.looping) -- 1089
	if h > 0 then -- 1089
		slot.handler = h -- 1091
		slot.startedOnce = true -- 1092
		return true -- 1093
	end -- 1093
	return false -- 1095
end -- 1052
function AudioDirector.prototype.startBgmLayerSource(self, layer) -- 1098
	if layer.path == "" or not Content:exist(layer.path) then -- 1098
		return false -- 1100
	end -- 1100
	local src = safeCreateSource(layer.path, false, self.bgmBus) -- 1102
	if src ~= nil then -- 1102
		src.looping = true -- 1104
		do -- 1104
			pcall(function() -- 1104
				src:setProtected(true) -- 1106
			end) -- 1106
		end -- 1106
		layer.source = src -- 1110
		src.volume = 0.001 -- 1111
		layer.lastAppliedVol = 0.001 -- 1112
		if self.hostNode ~= nil then -- 1112
			src:addTo(self.hostNode) -- 1114
		end -- 1114
		local ok = safePlayBackground(src) -- 1116
		if ok then -- 1116
			return true -- 1118
		end -- 1118
		src:removeFromParent(true) -- 1120
		layer.source = nil -- 1121
	end -- 1121
	return false -- 1123
end -- 1098
function AudioDirector.prototype.disposeBgmSlot(self, slot, fadeSec) -- 1126
	if fadeSec == nil then -- 1126
		fadeSec = 0 -- 1126
	end -- 1126
	if slot == nil then -- 1126
		return -- 1128
	end -- 1128
	if slot.source ~= nil then -- 1128
		do -- 1128
			pcall(function() -- 1128
				slot.source:stop(fadeSec) -- 1132
			end) -- 1132
		end -- 1132
		slot.source:removeFromParent(true) -- 1136
		slot.source = nil -- 1137
	end -- 1137
	if slot.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1137
		Audio:stop(slot.handler) -- 1140
		slot.handler = nil -- 1141
	end -- 1141
end -- 1126
function AudioDirector.prototype.retireSource(self, src, fadeSec) -- 1146
	if src == nil then -- 1146
		return -- 1148
	end -- 1148
	local fade = math.max(0.02, fadeSec) -- 1150
	do -- 1150
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 1150
			if src.playing then -- 1150
				src:stop(fade) -- 1153
				local ____self_retiringBgm_0 = self.retiringBgm -- 1153
				____self_retiringBgm_0[#____self_retiringBgm_0 + 1] = {source = src, handler = nil, removeAt = self.clockSec + fade + 0.08} -- 1154
				return true -- 1155
			end -- 1155
		end) -- 1155
		if ____try and ____hasReturned then -- 1155
			return ____returnValue -- 1151
		end -- 1151
	end -- 1151
	do -- 1151
		pcall(function() -- 1151
			src:removeFromParent(true) -- 1161
		end) -- 1161
	end -- 1161
end -- 1146
function AudioDirector.prototype.retireBgmSlot(self, slot, fadeSec) -- 1171
	if slot == nil then -- 1171
		return -- 1173
	end -- 1173
	local fade = math.max(0.03, fadeSec) -- 1175
	if slot.source ~= nil then -- 1175
		do -- 1175
			pcall(function() -- 1175
				slot.source:stop(fade) -- 1178
			end) -- 1178
		end -- 1178
		local ____self_retiringBgm_1 = self.retiringBgm -- 1178
		____self_retiringBgm_1[#____self_retiringBgm_1 + 1] = {source = slot.source, handler = nil, removeAt = self.clockSec + fade + 0.15} -- 1182
		slot.source = nil -- 1183
	end -- 1183
	if slot.handler ~= nil then -- 1183
		local ____self_retiringBgm_2 = self.retiringBgm -- 1183
		____self_retiringBgm_2[#____self_retiringBgm_2 + 1] = {source = nil, handler = slot.handler, removeAt = self.clockSec + fade + 0.15} -- 1186
		slot.handler = nil -- 1187
	end -- 1187
end -- 1171
function AudioDirector.prototype.sweepRetiringBgm(self) -- 1191
	if #self.retiringBgm == 0 then -- 1191
		return -- 1193
	end -- 1193
	local w = 0 -- 1195
	do -- 1195
		local i = 0 -- 1196
		while i < #self.retiringBgm do -- 1196
			do -- 1196
				local r = self.retiringBgm[i + 1] -- 1197
				if self.clockSec < r.removeAt then -- 1197
					self.retiringBgm[w + 1] = r -- 1199
					w = w + 1 -- 1200
					goto __continue224 -- 1201
				end -- 1201
				if r.source ~= nil then -- 1201
					do -- 1201
						pcall(function() -- 1201
							r.source:removeFromParent(true) -- 1205
						end) -- 1205
					end -- 1205
				end -- 1205
				if r.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1205
					do -- 1205
						pcall(function() -- 1205
							Audio:stop(r.handler) -- 1212
						end) -- 1212
					end -- 1212
				end -- 1212
			end -- 1212
			::__continue224:: -- 1212
			i = i + 1 -- 1196
		end -- 1196
	end -- 1196
	__TS__ArraySetLength(self.retiringBgm, w) -- 1196
end -- 1191
function AudioDirector.prototype.retryStalledBgm(self) -- 1225
	local slot = self.bgmCurrent -- 1226
	if slot == nil or slot.source ~= nil or slot.handler ~= nil then -- 1226
		return -- 1228
	end -- 1228
	if slot.retryAt < 0 or self.clockSec < slot.retryAt then -- 1228
		return -- 1231
	end -- 1231
	if slot.retryCount >= BGM_MAX_RETRY then -- 1231
		slot.retryAt = -1 -- 1234
		return -- 1235
	end -- 1235
	slot.retryCount = slot.retryCount + 1 -- 1237
	slot.retryAt = self.clockSec + BGM_RETRY_DELAY_SEC -- 1238
	local ok = self:startBgmSlotSource(slot) -- 1239
	self:diagLog( -- 1240
		"warn", -- 1240
		(((((("bgm retry " .. tostring(slot.retryCount)) .. "/") .. tostring(BGM_MAX_RETRY)) .. " ") .. slot.id) .. " ok=") .. tostring(ok) -- 1240
	) -- 1240
end -- 1225
function AudioDirector.prototype.noteFrameHealth(self, paused) -- 1247
	if paused or self.appSuspended or self.suspendGain <= 0.001 then -- 1247
		self.healthStallFrames = 0 -- 1249
		return -- 1250
	end -- 1250
	local slot = self.bgmCurrent -- 1252
	if slot == nil or not slot.looping then -- 1252
		self.healthStallFrames = 0 -- 1255
		return -- 1256
	end -- 1256
	local dead = slot.source == nil and slot.handler == nil -- 1258
	local silent = slot.source ~= nil and not slot.source.playing -- 1259
	local lowFade = self.bgmFadeDuration <= 0.01 and slot.currentFade < 0.05 -- 1260
	if not dead and not silent and not lowFade then -- 1260
		self.healthStallFrames = 0 -- 1262
		self.bgmRecoverAttempts = 0 -- 1263
		return -- 1264
	end -- 1264
	if self.bgmRecoverAttempts >= BGM_MAX_RETRY then -- 1264
		self.healthStallFrames = 0 -- 1268
		return -- 1269
	end -- 1269
	self.healthStallFrames = self.healthStallFrames + 1 -- 1271
	if self.healthStallFrames < AUDIO_HEALTH_FRAMES then -- 1271
		return -- 1273
	end -- 1273
	self.healthStallFrames = 0 -- 1275
	self.bgmRecoverAttempts = self.bgmRecoverAttempts + 1 -- 1276
	self:diagLog( -- 1277
		"warn", -- 1278
		(((((((((((((("bgm stalled (" .. tostring(self.bgmRecoverAttempts)) .. "/") .. tostring(BGM_MAX_RETRY)) .. "): id=") .. slot.id) .. " dead=") .. tostring(dead)) .. " silent=") .. tostring(silent)) .. " fade=") .. __TS__NumberToFixed(slot.currentFade, 3)) .. " paused=") .. tostring(self.paused)) .. " suspended=") .. tostring(self.appSuspended) -- 1279
	) -- 1279
	self:recoverBgm() -- 1283
end -- 1247
function AudioDirector.prototype.recoverBgm(self) -- 1287
	local slot = self.bgmCurrent -- 1288
	if slot == nil then -- 1288
		return false -- 1290
	end -- 1290
	if slot.source ~= nil then -- 1290
		self:retireSource(slot.source, 0.05) -- 1293
		slot.source = nil -- 1294
	end -- 1294
	if slot.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1294
		do -- 1294
			pcall(function() -- 1294
				Audio:stop(slot.handler) -- 1298
			end) -- 1298
		end -- 1298
		slot.handler = nil -- 1302
	end -- 1302
	slot.retryAt = -1 -- 1304
	if slot.currentFade < 0.05 then -- 1304
		slot.currentFade = 1 -- 1307
		slot.fadeFrom = 1 -- 1308
	end -- 1308
	local ok = self:startBgmSlotSource(slot) -- 1310
	self:applyBgmSlotGain(slot) -- 1311
	self:diagLog( -- 1312
		"warn", -- 1312
		(("bgm recovered: id=" .. slot.id) .. " ok=") .. tostring(ok) -- 1312
	) -- 1312
	return ok -- 1313
end -- 1287
function AudioDirector.prototype.diagLog(self, tag, message) -- 1317
	local line = (((("[t=" .. __TS__NumberToFixed(self.clockSec, 2)) .. "][") .. tag) .. "] ") .. message -- 1318
	local ____self_diagLines_3 = self.diagLines -- 1318
	____self_diagLines_3[#____self_diagLines_3 + 1] = line -- 1319
	self.diagDirty = true -- 1320
	if #self.diagLines > AUDIO_DIAG_MAX_LINES then -- 1320
		table.remove(self.diagLines, 1) -- 1322
	end -- 1322
end -- 1317
function AudioDirector.prototype.diagEvent(self, message) -- 1327
	self:diagLog( -- 1328
		"app", -- 1328
		(((((((((message .. " paused=") .. tostring(self.paused)) .. " suspended=") .. tostring(self.appSuspended)) .. " bgm=") .. (self.bgmCurrent ~= nil and self.bgmCurrent.id or "-")) .. " fade=") .. (self.bgmCurrent ~= nil and __TS__NumberToFixed(self.bgmCurrent.currentFade, 3) or "-")) .. " speed=") .. __TS__NumberToFixed(self.worldPlaySpeed, 2) -- 1328
	) -- 1328
end -- 1327
function AudioDirector.prototype.flushDiag(self) -- 1335
	if #self.diagLines == 0 or not self.diagDirty then -- 1335
		return -- 1337
	end -- 1337
	self.diagDirty = false -- 1339
	self.lastDiagFlushSec = self.clockSec -- 1340
	do -- 1340
		pcall(function() -- 1340
			Content:save( -- 1342
				AUDIO_DIAG_FILE, -- 1342
				table.concat(self.diagLines, "\n") .. "\n" -- 1342
			) -- 1342
		end) -- 1342
	end -- 1342
end -- 1335
function AudioDirector.prototype.maybeFlushDiag(self) -- 1348
	if self.diagDirty and self.clockSec - self.lastDiagFlushSec >= 2 then -- 1348
		self:flushDiag() -- 1350
	end -- 1350
end -- 1348
function AudioDirector.prototype.disposeBgmLayer(self, layer, fadeSec) -- 1354
	if fadeSec == nil then -- 1354
		fadeSec = 0.05 -- 1354
	end -- 1354
	if layer == nil then -- 1354
		return -- 1356
	end -- 1356
	if layer.source ~= nil then -- 1356
		if fadeSec > 0.01 then -- 1356
			self:retireSource(layer.source, fadeSec) -- 1360
		else -- 1360
			do -- 1360
				pcall(function() -- 1360
					layer.source:stop(0) -- 1363
				end) -- 1363
			end -- 1363
			layer.source:removeFromParent(true) -- 1367
		end -- 1367
		layer.source = nil -- 1369
	end -- 1369
	if layer.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1369
		Audio:stop(layer.handler) -- 1372
		layer.handler = nil -- 1373
	end -- 1373
end -- 1354
function AudioDirector.prototype.playBgm(self, id, path, opts) -- 1382
	local vol = clamp01(opts and opts.volume or 0.85) -- 1383
	local fadeIn = math.max(0, opts and opts.fadeIn or 1.4) -- 1384
	local ____temp_10 = opts and opts.looping -- 1385
	if ____temp_10 == nil then -- 1385
		____temp_10 = true -- 1385
	end -- 1385
	local looping = ____temp_10 -- 1385
	local loopPoint = math.max(0, opts and opts.loopPoint or 0) -- 1386
	local restart = (opts and opts.restart) == true -- 1387
	if not restart and self.bgmCurrent ~= nil and self.bgmCurrent.id == id and self.bgmCurrent.path == path then -- 1387
		if math.abs(self.bgmCurrent.baseVolume - vol) >= VOL_EPS then -- 1387
			self.bgmCurrent.baseVolume = vol -- 1391
			self:applyBgmSlotGain(self.bgmCurrent) -- 1392
		end -- 1392
		if self.bgmCurrent.source == nil and self.bgmCurrent.handler == nil and self.bgmCurrent.retryAt < 0 and self.bgmCurrent.retryCount < BGM_MAX_RETRY then -- 1392
			self.bgmCurrent.retryAt = self.clockSec + 0.05 -- 1397
		end -- 1397
		return false -- 1399
	end -- 1399
	if self.bgmFading ~= nil then -- 1399
		self:retireBgmSlot(self.bgmFading, 0.25) -- 1404
		self.bgmFading = nil -- 1405
	end -- 1405
	if self.bgmCurrent ~= nil then -- 1405
		if fadeIn > 0.05 then -- 1405
			local outgoing = self.bgmCurrent -- 1409
			outgoing.fadeFrom = math.max(0.001, outgoing.currentFade) -- 1410
			self.bgmFading = outgoing -- 1411
		else -- 1411
			self:retireBgmSlot( -- 1413
				self.bgmCurrent, -- 1413
				math.max(0.05, opts and opts.fadeOut or 0.25) -- 1413
			) -- 1413
		end -- 1413
		self.bgmCurrent = nil -- 1415
	end -- 1415
	local startFade = fadeIn > 0.05 and 0.001 or 1 -- 1418
	local nextSlot = { -- 1419
		id = id, -- 1420
		path = path, -- 1421
		baseVolume = vol, -- 1422
		currentFade = startFade, -- 1423
		lastAppliedVol = -1, -- 1424
		looping = looping, -- 1425
		loopPoint = loopPoint, -- 1426
		source = nil, -- 1427
		handler = nil, -- 1428
		fadeFrom = startFade, -- 1429
		retryAt = -1, -- 1430
		retryCount = 0, -- 1431
		startedOnce = false -- 1432
	} -- 1432
	self.bgmRecoverAttempts = 0 -- 1434
	self.healthStallFrames = 0 -- 1435
	local playedBackend = false -- 1437
	if not self.appSuspended then -- 1437
		playedBackend = self:startBgmSlotSource(nextSlot) -- 1439
		if not playedBackend then -- 1439
			nextSlot.retryAt = self.clockSec + BGM_RETRY_DELAY_SEC -- 1442
			self:diagLog("warn", "bgm start failed, retry queued: " .. id) -- 1443
		end -- 1443
	end -- 1443
	self.bgmCurrent = nextSlot -- 1446
	self.bgmFadeDuration = fadeIn -- 1447
	self.bgmFadeTimer = 0 -- 1448
	local ____self_bgmLog_17 = self.bgmLog -- 1448
	____self_bgmLog_17[#____self_bgmLog_17 + 1] = { -- 1450
		id = id, -- 1450
		path = path, -- 1450
		looping = looping, -- 1450
		loopPoint = loopPoint, -- 1450
		playedBackend = playedBackend -- 1450
	} -- 1450
	if #self.bgmLog > MAX_BGM_LOG then -- 1450
		table.remove(self.bgmLog, 1) -- 1452
	end -- 1452
	return true -- 1454
end -- 1382
function AudioDirector.prototype.stopBgm(self, fadeSec) -- 1457
	if fadeSec == nil then -- 1457
		fadeSec = 1 -- 1457
	end -- 1457
	self:stopBgmLayer(fadeSec) -- 1458
	if self.bgmFading ~= nil then -- 1458
		self:retireBgmSlot(self.bgmFading, 0.2) -- 1460
		self.bgmFading = nil -- 1461
	end -- 1461
	if self.bgmCurrent == nil then -- 1461
		return -- 1464
	end -- 1464
	if fadeSec > 0.05 then -- 1464
		local outgoing = self.bgmCurrent -- 1467
		outgoing.fadeFrom = math.max(0.001, outgoing.currentFade) -- 1468
		self.bgmFading = outgoing -- 1469
		self.bgmCurrent = nil -- 1470
		self.bgmFadeDuration = fadeSec -- 1471
		self.bgmFadeTimer = 0 -- 1472
	else -- 1472
		self:retireBgmSlot(self.bgmCurrent, 0.2) -- 1474
		self.bgmCurrent = nil -- 1475
		self.bgmFadeDuration = 0 -- 1476
		self.bgmFadeTimer = 0 -- 1477
	end -- 1477
end -- 1457
function AudioDirector.prototype.setBgmLayer(self, id, path, targetMix, baseVolume, fadeSpeed) -- 1486
	if baseVolume == nil then -- 1486
		baseVolume = 0.68 -- 1486
	end -- 1486
	if fadeSpeed == nil then -- 1486
		fadeSpeed = 2.6 -- 1486
	end -- 1486
	local clampedMix = clamp01(targetMix) -- 1487
	local clampedBase = clamp01(baseVolume) -- 1488
	if self.bgmLayer ~= nil and self.bgmLayer.id == id and self.bgmLayer.path == path then -- 1488
		self.bgmLayer.targetMix = clampedMix -- 1490
		self.bgmLayer.baseVolume = clampedBase -- 1491
		self.bgmLayer.fadeSpeed = math.max(0.5, fadeSpeed) -- 1492
		if not self.appSuspended and clampedMix > 0.01 and self.bgmLayer.source == nil and self.bgmLayer.handler == nil then -- 1492
			self:startBgmLayerSource(self.bgmLayer) -- 1494
		end -- 1494
		return -- 1496
	end -- 1496
	if clampedMix <= 0.01 then -- 1496
		if self.bgmLayer ~= nil then -- 1496
			self.bgmLayer.targetMix = 0 -- 1500
			self.bgmLayer.fadeSpeed = math.max(1.2, fadeSpeed) -- 1501
		end -- 1501
		return -- 1503
	end -- 1503
	if self.bgmLayer ~= nil then -- 1503
		self:disposeBgmLayer(self.bgmLayer, 0.06) -- 1506
		self.bgmLayer = nil -- 1507
	end -- 1507
	if path == "" or not Content:exist(path) then -- 1507
		return -- 1510
	end -- 1510
	local layer = { -- 1512
		id = id, -- 1513
		path = path, -- 1514
		baseVolume = clampedBase, -- 1515
		currentMix = 0.001, -- 1516
		targetMix = clampedMix, -- 1517
		fadeSpeed = math.max(0.5, fadeSpeed), -- 1518
		lastAppliedVol = -1, -- 1519
		source = nil, -- 1520
		handler = nil -- 1521
	} -- 1521
	if self.appSuspended then -- 1521
		self.bgmLayer = layer -- 1524
		return -- 1525
	end -- 1525
	if self:startBgmLayerSource(layer) then -- 1525
		self.bgmLayer = layer -- 1528
	end -- 1528
end -- 1486
function AudioDirector.prototype.stopBgmLayer(self, fadeSec) -- 1532
	if fadeSec == nil then -- 1532
		fadeSec = 0.6 -- 1532
	end -- 1532
	if self.bgmLayer == nil then -- 1532
		return -- 1534
	end -- 1534
	if fadeSec <= 0.05 then -- 1534
		self:disposeBgmLayer(self.bgmLayer) -- 1537
		self.bgmLayer = nil -- 1538
	else -- 1538
		self.bgmLayer.targetMix = 0 -- 1540
		self.bgmLayer.fadeSpeed = math.max(1.2, 2.2 / fadeSec) -- 1541
	end -- 1541
end -- 1532
function AudioDirector.prototype.getActiveBgmLayerId(self) -- 1545
	return self.bgmLayer ~= nil and self.bgmLayer.targetMix > 0.01 and self.bgmLayer.id or "" -- 1546
end -- 1545
function AudioDirector.prototype.setBgmManualDuck(self, gain) -- 1550
	local clamped = clamp01(gain) -- 1551
	if math.abs(self.bgmManualDuck - clamped) < VOL_EPS then -- 1551
		return -- 1553
	end -- 1553
	self.bgmManualDuck = clamped -- 1555
end -- 1550
function AudioDirector.prototype.triggerVoiceDuck(self, holdSec, duckFloor) -- 1559
	if holdSec == nil then -- 1559
		holdSec = 1.6 -- 1559
	end -- 1559
	if duckFloor == nil then -- 1559
		duckFloor = 0.48 -- 1559
	end -- 1559
	local clampedFloor = clamp01(duckFloor) -- 1560
	if self.bgmVoiceDuckHold <= 0 or clampedFloor < self.bgmVoiceDuckFloor then -- 1560
		self.bgmVoiceDuckFloor = clampedFloor -- 1562
	end -- 1562
	if holdSec > self.bgmVoiceDuckHold then -- 1562
		self.bgmVoiceDuckHold = holdSec -- 1565
	end -- 1565
end -- 1559
function AudioDirector.prototype.getCurrentBgmId(self) -- 1569
	return self.bgmCurrent ~= nil and self.bgmCurrent.id or "" -- 1570
end -- 1569
function AudioDirector.prototype.isBgmPlaying(self) -- 1573
	if self.bgmCurrent == nil then -- 1573
		return false -- 1575
	end -- 1575
	return self.bgmCurrent.source ~= nil and self.bgmCurrent.source.playing or self.bgmCurrent.handler ~= nil -- 1577
end -- 1573
function AudioDirector.prototype.getBgmLog(self) -- 1581
	return self.bgmLog -- 1582
end -- 1581
function AudioDirector.prototype.getActiveUiSourceCount(self) -- 1585
	self:pruneStoppedUiSources() -- 1586
	return #self.uiSources + #self.uiHandlers -- 1587
end -- 1585
function AudioDirector.prototype.update(self, dt) -- 1591
	local safeDt = math.min( -- 1592
		0.1, -- 1592
		math.max(0, dt) -- 1592
	) -- 1592
	self.clockSec = self.clockSec + safeDt -- 1593
	if not self:advanceSuspendFade(safeDt) then -- 1593
		return -- 1596
	end -- 1596
	self:sweepRetiringBgm() -- 1599
	self:sweepDetachingFilters() -- 1600
	self:retryStalledBgm() -- 1601
	if self.bgmFadeDuration > 0.01 and (self.bgmCurrent ~= nil or self.bgmFading ~= nil) then -- 1601
		self.bgmFadeTimer = math.min(self.bgmFadeDuration, self.bgmFadeTimer + safeDt) -- 1605
		local u = clamp01(self.bgmFadeTimer / self.bgmFadeDuration) -- 1606
		if self.bgmCurrent ~= nil then -- 1606
			local incoming = self.bgmCurrent -- 1608
			local from = clamp01(incoming.fadeFrom) -- 1609
			incoming.currentFade = math.max( -- 1610
				0.001, -- 1610
				from + (1 - from) * math.sin(u * math.pi * 0.5) -- 1610
			) -- 1610
			self:applyBgmSlotGain(incoming) -- 1611
		end -- 1611
		if self.bgmFading ~= nil then -- 1611
			local outgoing = self.bgmFading -- 1614
			outgoing.currentFade = math.max( -- 1617
				0, -- 1617
				clamp01(outgoing.fadeFrom) * math.cos(u * math.pi * 0.5) -- 1617
			) -- 1617
			self:applyBgmSlotGain(outgoing) -- 1618
			if u >= 0.999 then -- 1618
				self:retireBgmSlot(self.bgmFading, 0.03) -- 1621
				self.bgmFading = nil -- 1622
			end -- 1622
		end -- 1622
		if u >= 0.999 then -- 1622
			self.bgmFadeDuration = 0 -- 1626
		end -- 1626
	end -- 1626
	if self.bgmLayer ~= nil then -- 1626
		local layer = self.bgmLayer -- 1632
		local target = self.paused and 0 or layer.targetMix -- 1633
		if math.abs(target - layer.currentMix) > 0.002 then -- 1633
			local step = math.min(1, safeDt * layer.fadeSpeed) -- 1635
			layer.currentMix = layer.currentMix + (target - layer.currentMix) * step -- 1636
			self:applyBgmLayerGain(layer) -- 1637
		end -- 1637
		if layer.targetMix <= 0.002 and layer.currentMix <= 0.006 then -- 1637
			self:disposeBgmLayer(layer, 0.04) -- 1640
			self.bgmLayer = nil -- 1641
		end -- 1641
	end -- 1641
	local bgmDirty = false -- 1646
	if not self.paused and self.bgmVoiceDuckHold > 0 then -- 1646
		self.bgmVoiceDuckHold = math.max(0, self.bgmVoiceDuckHold - safeDt) -- 1648
		if self.bgmVoiceDuckHold <= 0 then -- 1648
			self.bgmVoiceDuckFloor = 0.48 -- 1650
		end -- 1650
	end -- 1650
	local voiceDuck = self.bgmVoiceDuckHold > 0 and self.bgmVoiceDuckFloor or 1 -- 1653
	self.bgmTargetDuck = math.min(voiceDuck, self.bgmManualDuck) -- 1654
	if math.abs(self.bgmTargetDuck - self.bgmDuckGain) > 0.002 then -- 1654
		local speed = self.bgmTargetDuck < self.bgmDuckGain and 7.5 or 2.2 -- 1656
		self.bgmDuckGain = self.bgmDuckGain + (self.bgmTargetDuck - self.bgmDuckGain) * math.min(1, safeDt * speed) -- 1657
		bgmDirty = true -- 1658
	end -- 1658
	local wantPauseGain = self.paused and 0.42 or 1 -- 1661
	if math.abs(wantPauseGain - self.bgmPauseGain) > 0.002 then -- 1661
		self.bgmPauseGain = self.bgmPauseGain + (wantPauseGain - self.bgmPauseGain) * math.min(1, safeDt * 7) -- 1663
		bgmDirty = true -- 1664
	end -- 1664
	local wantMenuSubGain = self.menuSubMuffled and 0.8 or 1 -- 1667
	if math.abs(wantMenuSubGain - self.bgmMenuSubGain) > 0.002 then -- 1667
		self.bgmMenuSubGain = self.bgmMenuSubGain + (wantMenuSubGain - self.bgmMenuSubGain) * math.min(1, safeDt * 5) -- 1669
		bgmDirty = true -- 1670
	end -- 1670
	local wantSlowmoEnvGain = self.bgmMuffled and not self.paused and SLOWMO_ENV_GAIN or 1 -- 1673
	if math.abs(wantSlowmoEnvGain - self.worldSlowmoEnvGain) > 0.002 then -- 1673
		local envSpeed = wantSlowmoEnvGain < self.worldSlowmoEnvGain and 9 or 6 -- 1675
		self.worldSlowmoEnvGain = self.worldSlowmoEnvGain + (wantSlowmoEnvGain - self.worldSlowmoEnvGain) * math.min(1, safeDt * envSpeed) -- 1676
		self:syncBusGain("wind") -- 1677
		self:syncBusGain("water") -- 1678
		self:syncBusGain("ambience") -- 1679
	end -- 1679
	if bgmDirty then -- 1679
		self:syncBgmBusGain() -- 1683
	end -- 1683
	self:maybeFlushDiag() -- 1686
end -- 1591
function AudioDirector.prototype.playUi(self, cueId, path, volume, cooldownSec) -- 1694
	if volume == nil then -- 1694
		volume = 0.72 -- 1694
	end -- 1694
	if cooldownSec == nil then -- 1694
		cooldownSec = 0.045 -- 1694
	end -- 1694
	if self.appSuspended then -- 1694
		return false -- 1696
	end -- 1696
	local prevAt = self.uiCooldowns[cueId] or -99 -- 1698
	if self.clockSec - prevAt < cooldownSec then -- 1698
		return false -- 1700
	end -- 1700
	self.uiCooldowns[cueId] = self.clockSec -- 1702
	return self:playUiFireAndForget(path, volume) -- 1703
end -- 1694
function AudioDirector.prototype.playUiFireAndForget(self, path, volume) -- 1706
	if path == "" or not Content:exist(path) then -- 1706
		return false -- 1708
	end -- 1708
	self:pruneStoppedUiSources() -- 1710
	while #self.uiSources >= 8 do -- 1710
		local oldest = table.remove(self.uiSources, 1) -- 1713
		if oldest ~= nil then -- 1713
			if oldest.playing then -- 1713
				oldest:stop(0.02) -- 1716
			end -- 1716
			oldest:removeFromParent(true) -- 1718
		end -- 1718
	end -- 1718
	local cueVol = clamp01(volume) -- 1721
	local bus = self.uiBus or self.buses.sfx -- 1722
	local src = safeCreateSource(path, false, bus) -- 1723
	if src ~= nil then -- 1723
		src.volume = bus ~= nil and cueVol or cueVol * self:effectiveUiGain() -- 1725
		src.looping = false -- 1726
		do -- 1726
			pcall(function() -- 1726
				src:setProtected(true) -- 1728
			end) -- 1728
		end -- 1728
		if self.hostNode ~= nil then -- 1728
			src:addTo(self.hostNode) -- 1733
		end -- 1733
		if src:play() then -- 1733
			local ____self_uiSources_18 = self.uiSources -- 1733
			____self_uiSources_18[#____self_uiSources_18 + 1] = src -- 1736
			return true -- 1737
		end -- 1737
		src:removeFromParent(true) -- 1739
		return false -- 1740
	end -- 1740
	local h = safeAudioPlay(path, false) -- 1742
	if h > 0 then -- 1742
		local ____self_uiHandlers_19 = self.uiHandlers -- 1742
		____self_uiHandlers_19[#____self_uiHandlers_19 + 1] = h -- 1744
		while #self.uiHandlers > MAX_UI_HANDLERS do -- 1744
			table.remove(self.uiHandlers, 1) -- 1746
		end -- 1746
		return true -- 1748
	end -- 1748
	return false -- 1750
end -- 1706
function AudioDirector.prototype.playFoley(self, cueId, path, volume, pan, cooldownMs) -- 1756
	if volume == nil then -- 1756
		volume = 0.65 -- 1759
	end -- 1759
	if pan == nil then -- 1759
		pan = 0 -- 1760
	end -- 1760
	if cooldownMs == nil then -- 1760
		cooldownMs = 60 -- 1761
	end -- 1761
	if self.paused or self.appSuspended then -- 1761
		return false -- 1764
	end -- 1764
	local prevAt = self.foleyCooldowns[cueId] or -99 -- 1766
	if (self.clockSec - prevAt) * 1000 < cooldownMs then -- 1766
		return false -- 1768
	end -- 1768
	self.foleyCooldowns[cueId] = self.clockSec -- 1770
	self.jitterSeq = (self.jitterSeq + 1) % 7 -- 1771
	local jitter = 0.94 + self.jitterSeq * 0.02 -- 1772
	return self:playFireAndForget( -- 1773
		"sfx", -- 1773
		path, -- 1773
		clamp01(volume * jitter), -- 1773
		pan, -- 1773
		false -- 1773
	) -- 1773
end -- 1756
function AudioDirector.prototype.playNpcCue(self, cueId, path, volume, pan, cooldownMs, track) -- 1777
	if volume == nil then -- 1777
		volume = 0.68 -- 1780
	end -- 1780
	if pan == nil then -- 1780
		pan = 0 -- 1781
	end -- 1781
	if cooldownMs == nil then -- 1781
		cooldownMs = 180 -- 1782
	end -- 1782
	if track == nil then -- 1782
		track = "sfx" -- 1783
	end -- 1783
	if self.paused or self.appSuspended then -- 1783
		return false -- 1786
	end -- 1786
	local prevAt = self.foleyCooldowns[cueId] or -99 -- 1788
	if (self.clockSec - prevAt) * 1000 < cooldownMs then -- 1788
		return false -- 1790
	end -- 1790
	self.foleyCooldowns[cueId] = self.clockSec -- 1792
	self.jitterSeq = (self.jitterSeq + 1) % 7 -- 1793
	local jitter = 0.93 + self.jitterSeq * 0.022 -- 1794
	if track == "voice" then -- 1794
		self:triggerVoiceDuck(0.65, 0.78) -- 1796
	end -- 1796
	return self:playFireAndForget( -- 1798
		track, -- 1798
		path, -- 1798
		clamp01(volume * jitter), -- 1798
		pan, -- 1798
		track == "voice" -- 1798
	) -- 1798
end -- 1777
function AudioDirector.prototype.playDiscoveryCue(self, discoveryId, path, volume, pan) -- 1802
	if volume == nil then -- 1802
		volume = 0.84 -- 1802
	end -- 1802
	if pan == nil then -- 1802
		pan = 0 -- 1802
	end -- 1802
	if self.paused or self.appSuspended then -- 1802
		return false -- 1804
	end -- 1804
	local key = "disc:" .. discoveryId -- 1806
	local prevAt = self.foleyCooldowns[key] or -99 -- 1807
	if self.clockSec - prevAt < 0.8 then -- 1807
		return false -- 1809
	end -- 1809
	self.foleyCooldowns[key] = self.clockSec -- 1811
	self:triggerVoiceDuck(1.4, 0.74) -- 1812
	return self:playFireAndForget( -- 1813
		"sfx", -- 1813
		path, -- 1813
		volume, -- 1813
		pan, -- 1813
		true -- 1813
	) -- 1813
end -- 1802
function AudioDirector.prototype.playDialogueCue(self, speaker, worldX, urgent) -- 1821
	if urgent == nil then -- 1821
		urgent = false -- 1821
	end -- 1821
	if self.paused or self.appSuspended then -- 1821
		return false -- 1823
	end -- 1823
	local spKey = speaker ~= "" and speaker or "narrator" -- 1825
	local cueKey = "dlg:" .. spKey -- 1826
	local prevAt = self.foleyCooldowns[cueKey] or -99 -- 1827
	if (self.clockSec - prevAt) * 1000 < 140 then -- 1827
		return false -- 1829
	end -- 1829
	self.foleyCooldowns[cueKey] = self.clockSec -- 1831
	local poolName = spKey -- 1833
	if spKey == "xiaoman" and urgent then -- 1833
		poolName = "xiaoman_urgent" -- 1835
	end -- 1835
	local pool = SPEAKER_VOICE_CUES[poolName] or SPEAKER_VOICE_CUES.narrator -- 1837
	local picked = self:pickVariant("vc:" .. poolName, pool) -- 1838
	local path = resolveExisting(picked, "assets/audio/ui/menu_hover.ogg") -- 1840
	local vol = 0.62 -- 1842
	if spKey == "zhoushu" then -- 1842
		vol = urgent and 0.7 or 0.58 -- 1844
	elseif spKey == "xiaoman" then -- 1844
		vol = urgent and 0.74 or 0.64 -- 1846
	elseif spKey == "raider" then -- 1846
		vol = 0.72 -- 1848
	elseif spKey == "scavenger" then -- 1848
		vol = 0.68 -- 1850
	elseif spKey == "guard" or spKey == "father" then -- 1850
		vol = 0.64 -- 1852
	elseif spKey == "mother" then -- 1852
		vol = urgent and 0.72 or 0.62 -- 1854
	else -- 1854
		vol = 0.48 -- 1856
	end -- 1856
	local pan = worldX ~= nil and worldX >= 0 and self:panForWorldX(worldX) * 0.65 or 0 -- 1859
	self:triggerVoiceDuck(0.55, 0.82) -- 1860
	self.dialogueCueCount = self.dialogueCueCount + 1 -- 1861
	self.lastDialogueCueSpeaker = speaker -- 1862
	return self:playFireAndForget( -- 1863
		"voice", -- 1863
		path, -- 1863
		vol, -- 1863
		pan, -- 1863
		true -- 1863
	) -- 1863
end -- 1821
function AudioDirector.prototype.getDialogueCueStats(self) -- 1866
	return {count = self.dialogueCueCount, lastSpeaker = self.lastDialogueCueSpeaker} -- 1867
end -- 1866
function AudioDirector.prototype.playFireAndForget(self, track, path, volume, pan, isProtected) -- 1870
	if path == "" or not Content:exist(path) then -- 1870
		return false -- 1878
	end -- 1878
	self:pruneStoppedSources(11) -- 1881
	local cueVol = clamp01(volume) -- 1882
	local bus = self.buses[track] -- 1883
	local src = safeCreateSource(path, false, bus) -- 1884
	if src ~= nil then -- 1884
		src.volume = bus ~= nil and cueVol or cueVol * self:effectiveTrackGain(track) -- 1886
		src.looping = false -- 1887
		if math.abs(pan) > 0.01 then -- 1887
			src.pan = clampPan(pan) -- 1889
		end -- 1889
		if isProtected then -- 1889
			do -- 1889
				pcall(function() -- 1889
					src:setProtected(true) -- 1893
				end) -- 1893
			end -- 1893
		end -- 1893
		if self.hostNode ~= nil then -- 1893
			src:addTo(self.hostNode) -- 1899
		end -- 1899
		if src:play() then -- 1899
			local ____self_activeSources_20 = self.activeSources -- 1899
			____self_activeSources_20[#____self_activeSources_20 + 1] = src -- 1902
			return true -- 1903
		end -- 1903
		src:removeFromParent(true) -- 1905
		return false -- 1906
	end -- 1906
	local h = safeAudioPlay(path, false) -- 1908
	if h > 0 then -- 1908
		local ____self_activeHandlers_21 = self.activeHandlers -- 1908
		____self_activeHandlers_21[#____self_activeHandlers_21 + 1] = h -- 1910
		return true -- 1911
	end -- 1911
	return false -- 1913
end -- 1870
function AudioDirector.prototype.setSceneAmbience(self, slotId, track, path, volume) -- 1919
	local prev = self.sceneAmbSlots[slotId] -- 1920
	local clampedVol = clamp01(volume) -- 1921
	local bus = self.buses[track] -- 1922
	local trackGain = self:effectiveTrackGain(track) -- 1923
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 1924
	if prev ~= nil and prev.path == path and prev.track == track then -- 1924
		prev.volume = clampedVol -- 1926
		local alive = prev.source ~= nil and prev.source.playing or prev.handler ~= nil -- 1927
		if alive then -- 1927
			if prev.source ~= nil and math.abs(prev.lastAppliedVol - targetVol) >= VOL_EPS then -- 1927
				prev.source.volume = targetVol -- 1930
				prev.lastAppliedVol = targetVol -- 1931
			end -- 1931
			return -- 1933
		end -- 1933
		if self.appSuspended or self.clockSec - prev.lastRetryAt < LOOP_RETRY_DELAY_SEC then -- 1933
			return -- 1936
		end -- 1936
		prev.lastRetryAt = self.clockSec -- 1938
		self:resyncSingleLoop(prev) -- 1939
		return -- 1940
	end -- 1940
	if prev ~= nil then -- 1940
		self:stopSceneAmbience(slotId, 0.25) -- 1943
	end -- 1943
	local source -- 1945
	local handler -- 1946
	local lastAppliedVol = -1 -- 1947
	if not self.appSuspended and path ~= "" and Content:exist(path) then -- 1947
		local created = safeCreateSource(path, false, bus) -- 1949
		if created ~= nil then -- 1949
			created.looping = true -- 1951
			created.volume = targetVol -- 1952
			if self.hostNode ~= nil then -- 1952
				created:addTo(self.hostNode) -- 1954
			end -- 1954
			if created:play() then -- 1954
				source = created -- 1957
				lastAppliedVol = targetVol -- 1958
			else -- 1958
				created:removeFromParent(true) -- 1960
			end -- 1960
		else -- 1960
			local h = safeAudioPlay(path, true) -- 1963
			if h > 0 then -- 1963
				handler = h -- 1965
			end -- 1965
		end -- 1965
	end -- 1965
	self.sceneAmbSlots[slotId] = { -- 1969
		track = track, -- 1970
		path = path, -- 1971
		volume = clampedVol, -- 1972
		lastAppliedVol = lastAppliedVol, -- 1973
		source = source, -- 1974
		handler = handler, -- 1975
		lastRetryAt = self.clockSec -- 1976
	} -- 1976
end -- 1919
function AudioDirector.prototype.stopSceneAmbience(self, slotId, fadeTime) -- 1980
	if fadeTime == nil then -- 1980
		fadeTime = 0.2 -- 1980
	end -- 1980
	local entry = self.sceneAmbSlots[slotId] -- 1981
	if entry == nil then -- 1981
		return -- 1983
	end -- 1983
	if entry.source ~= nil then -- 1983
		if fadeTime > 0.01 then -- 1983
			self:retireSource(entry.source, fadeTime) -- 1987
		else -- 1987
			entry.source:stop(0) -- 1989
			entry.source:removeFromParent(true) -- 1990
		end -- 1990
	end -- 1990
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1990
		Audio:stop(entry.handler) -- 1994
	end -- 1994
	__TS__Delete(self.sceneAmbSlots, slotId) -- 1996
end -- 1980
function AudioDirector.prototype.setMenuAmbience(self, path, volume) -- 2000
	local clampedVol = clamp01(volume) -- 2001
	local bus = self.buses.ambience -- 2002
	local trackGain = self:effectiveTrackGain("ambience") -- 2003
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 2004
	if self.menuAmbSlot ~= nil and self.menuAmbSlot.path == path then -- 2004
		self.menuAmbSlot.volume = clampedVol -- 2006
		local alive = self.menuAmbSlot.source ~= nil and self.menuAmbSlot.source.playing or self.menuAmbSlot.handler ~= nil -- 2007
		if alive then -- 2007
			if self.menuAmbSlot.source ~= nil and math.abs(self.menuAmbSlot.lastAppliedVol - targetVol) >= VOL_EPS then -- 2007
				self.menuAmbSlot.source.volume = targetVol -- 2011
				self.menuAmbSlot.lastAppliedVol = targetVol -- 2012
			end -- 2012
			return -- 2014
		end -- 2014
		if self.appSuspended or self.clockSec - self.menuAmbSlot.lastRetryAt < LOOP_RETRY_DELAY_SEC then -- 2014
			return -- 2017
		end -- 2017
		self.menuAmbSlot.lastRetryAt = self.clockSec -- 2019
		self:resyncSingleLoop(self.menuAmbSlot) -- 2020
		return -- 2021
	end -- 2021
	self:stopMenuAmbience(0.2) -- 2023
	local source -- 2024
	local handler -- 2025
	local lastAppliedVol = -1 -- 2026
	if not self.appSuspended and path ~= "" and Content:exist(path) then -- 2026
		local created = safeCreateSource(path, false, bus) -- 2028
		if created ~= nil then -- 2028
			created.looping = true -- 2030
			created.volume = targetVol -- 2031
			if self.hostNode ~= nil then -- 2031
				created:addTo(self.hostNode) -- 2033
			end -- 2033
			if created:play() then -- 2033
				source = created -- 2036
				lastAppliedVol = targetVol -- 2037
			else -- 2037
				created:removeFromParent(true) -- 2039
			end -- 2039
		else -- 2039
			local h = safeAudioPlay(path, true) -- 2042
			if h > 0 then -- 2042
				handler = h -- 2044
			end -- 2044
		end -- 2044
	end -- 2044
	self.menuAmbSlot = { -- 2048
		track = "ambience", -- 2049
		path = path, -- 2050
		volume = clampedVol, -- 2051
		lastAppliedVol = lastAppliedVol, -- 2052
		source = source, -- 2053
		handler = handler, -- 2054
		lastRetryAt = self.clockSec -- 2055
	} -- 2055
end -- 2000
function AudioDirector.prototype.stopMenuAmbience(self, fadeTime) -- 2059
	if fadeTime == nil then -- 2059
		fadeTime = 0.25 -- 2059
	end -- 2059
	local entry = self.menuAmbSlot -- 2060
	if entry == nil then -- 2060
		return -- 2062
	end -- 2062
	if entry.source ~= nil then -- 2062
		if fadeTime > 0.01 then -- 2062
			self:retireSource(entry.source, fadeTime) -- 2066
		else -- 2066
			entry.source:stop(0) -- 2068
			entry.source:removeFromParent(true) -- 2069
		end -- 2069
	end -- 2069
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 2069
		Audio:stop(entry.handler) -- 2073
	end -- 2073
	self.menuAmbSlot = nil -- 2075
end -- 2059
function AudioDirector.prototype.playOnce(self, dedupeKey, track, path, volume, cueId, tick, seq, opts) -- 2084
	if volume == nil then -- 2084
		volume = 1 -- 2088
	end -- 2088
	if cueId == nil then -- 2088
		cueId = "" -- 2089
	end -- 2089
	if tick == nil then -- 2089
		tick = 0 -- 2090
	end -- 2090
	if seq == nil then -- 2090
		seq = -1 -- 2091
	end -- 2091
	if dedupeKey ~= "" and self.dedupeSet[dedupeKey] == true then -- 2091
		return false -- 2095
	end -- 2095
	if dedupeKey ~= "" then -- 2095
		self.dedupeSet[dedupeKey] = true -- 2098
	end -- 2098
	local cueVol = clamp01(volume) -- 2101
	local trackGain = self:effectiveTrackGain(track) -- 2102
	local effectiveVol = cueVol * trackGain -- 2103
	local playedBackend = false -- 2104
	if track == "voice" then -- 2104
		self:triggerVoiceDuck(1.8, 0.46) -- 2107
	end -- 2107
	if not self.appSuspended and path ~= "" and Content:exist(path) then -- 2107
		self:pruneStoppedSources(11) -- 2111
		local bus = self.buses[track] -- 2112
		local src = safeCreateSource(path, false, bus) -- 2113
		if src ~= nil then -- 2113
			src.volume = bus ~= nil and cueVol or effectiveVol -- 2115
			src.looping = false -- 2116
			if (opts and opts.pan) ~= nil and math.abs(opts.pan) > 0.01 then -- 2116
				src.pan = clampPan(opts.pan) -- 2118
			end -- 2118
			if track == "voice" or (opts and opts.protected) == true then -- 2118
				do -- 2118
					pcall(function() -- 2118
						src:setProtected(true) -- 2122
					end) -- 2122
				end -- 2122
			end -- 2122
			if self.hostNode ~= nil then -- 2122
				src:addTo(self.hostNode) -- 2128
			end -- 2128
			playedBackend = src:play() -- 2130
			if playedBackend then -- 2130
				local ____self_activeSources_26 = self.activeSources -- 2130
				____self_activeSources_26[#____self_activeSources_26 + 1] = src -- 2132
			else -- 2132
				src:removeFromParent(true) -- 2134
			end -- 2134
		else -- 2134
			local handler = safeAudioPlay(path, false) -- 2137
			if handler > 0 then -- 2137
				local ____self_activeHandlers_27 = self.activeHandlers -- 2137
				____self_activeHandlers_27[#____self_activeHandlers_27 + 1] = handler -- 2139
				playedBackend = true -- 2140
			end -- 2140
		end -- 2140
	end -- 2140
	self:recordLog({ -- 2145
		tick = tick, -- 2146
		seq = seq, -- 2147
		track = track, -- 2148
		cueId = cueId ~= "" and cueId or (dedupeKey ~= "" and dedupeKey or path), -- 2149
		dedupeKey = dedupeKey, -- 2150
		path = path, -- 2151
		volume = clamp01(volume), -- 2152
		looped = false, -- 2153
		playedBackend = playedBackend -- 2154
	}) -- 2154
	return true -- 2156
end -- 2084
function AudioDirector.prototype.playLoop(self, loopId, track, path, volume, tick) -- 2160
	if volume == nil then -- 2160
		volume = 1 -- 2164
	end -- 2164
	if tick == nil then -- 2164
		tick = 0 -- 2165
	end -- 2165
	local prev = self.activeLoops[loopId] -- 2167
	local clampedVol = clamp01(volume) -- 2168
	local bus = self.buses[track] -- 2169
	local trackGain = self:effectiveTrackGain(track) -- 2170
	local targetVol = bus ~= nil and clampedVol or clampedVol * trackGain -- 2171
	if prev ~= nil and prev.path == path and prev.track == track then -- 2171
		prev.volume = clampedVol -- 2173
		local alive = prev.source ~= nil and prev.source.playing or prev.handler ~= nil -- 2174
		if alive then -- 2174
			if prev.source ~= nil and math.abs(prev.lastAppliedVol - targetVol) >= VOL_EPS then -- 2174
				prev.source.volume = targetVol -- 2177
				prev.lastAppliedVol = targetVol -- 2178
			end -- 2178
			return false -- 2180
		end -- 2180
		if self.appSuspended or self.clockSec - prev.lastRetryAt < LOOP_RETRY_DELAY_SEC then -- 2180
			return false -- 2183
		end -- 2183
		prev.lastRetryAt = self.clockSec -- 2185
		self:resyncSingleLoop(prev) -- 2186
		return false -- 2187
	end -- 2187
	if prev ~= nil then -- 2187
		self:stopLoop(loopId, 0.05) -- 2190
	end -- 2190
	local source -- 2193
	local handler -- 2194
	local playedBackend = false -- 2195
	local lastAppliedVol = -1 -- 2196
	if not self.appSuspended and path ~= "" and Content:exist(path) then -- 2196
		local created = safeCreateSource(path, false, bus) -- 2198
		if created ~= nil then -- 2198
			created.looping = true -- 2200
			created.volume = targetVol -- 2201
			if self.hostNode ~= nil then -- 2201
				created:addTo(self.hostNode) -- 2203
			end -- 2203
			playedBackend = created:play() -- 2205
			if playedBackend then -- 2205
				source = created -- 2207
				lastAppliedVol = targetVol -- 2208
			else -- 2208
				created:removeFromParent(true) -- 2210
			end -- 2210
		end -- 2210
		if not playedBackend then -- 2210
			local h = safeAudioPlay(path, true) -- 2214
			if h > 0 then -- 2214
				handler = h -- 2216
				playedBackend = true -- 2217
			end -- 2217
		end -- 2217
	end -- 2217
	self.activeLoops[loopId] = { -- 2222
		track = track, -- 2223
		path = path, -- 2224
		volume = clampedVol, -- 2225
		lastAppliedVol = lastAppliedVol, -- 2226
		source = source, -- 2227
		handler = handler, -- 2228
		lastRetryAt = self.clockSec -- 2229
	} -- 2229
	self:recordLog({ -- 2231
		tick = tick, -- 2232
		seq = -1, -- 2233
		track = track, -- 2234
		cueId = "loop:" .. loopId, -- 2235
		dedupeKey = "loop:" .. loopId, -- 2236
		path = path, -- 2237
		volume = clampedVol, -- 2238
		looped = true, -- 2239
		playedBackend = playedBackend -- 2240
	}) -- 2240
	return true -- 2242
end -- 2160
function AudioDirector.prototype.stopLoop(self, loopId, fadeTime) -- 2245
	if fadeTime == nil then -- 2245
		fadeTime = 0 -- 2245
	end -- 2245
	local entry = self.activeLoops[loopId] -- 2246
	if entry == nil then -- 2246
		return -- 2248
	end -- 2248
	if entry.source ~= nil then -- 2248
		if fadeTime > 0.01 then -- 2248
			self:retireSource(entry.source, fadeTime) -- 2252
		else -- 2252
			entry.source:stop(0) -- 2254
			entry.source:removeFromParent(true) -- 2255
		end -- 2255
	end -- 2255
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 2255
		Audio:stop(entry.handler) -- 2259
	end -- 2259
	__TS__Delete(self.activeLoops, loopId) -- 2261
end -- 2245
function AudioDirector.prototype.setPaused(self, paused) -- 2270
	if self.paused == paused then -- 2270
		return -- 2272
	end -- 2272
	self.paused = paused -- 2274
	self:refreshBgmFilter() -- 2275
	self:refreshEnvFilter() -- 2276
	self:syncAllBusGains() -- 2277
end -- 2270
function AudioDirector.prototype.setAppSuspended(self, suspended, immediate) -- 2288
	if immediate == nil then -- 2288
		immediate = false -- 2288
	end -- 2288
	if self.appSuspended == suspended then -- 2288
		if suspended and immediate and (self.suspendGain > 0.0001 or self.suspendPausePending) then -- 2288
			self.suspendGain = 0 -- 2292
			self.suspendTarget = 0 -- 2293
			self.suspendPausePending = false -- 2294
			self.suspendHoldTimer = 0 -- 2295
			self:syncAllBusGains() -- 2296
			self:setSoLoudPaused(true) -- 2297
			self:diagEvent("suspend-immediate") -- 2298
			self:flushDiag() -- 2299
		end -- 2299
		return -- 2301
	end -- 2301
	self.appSuspended = suspended -- 2303
	self.suspendTarget = suspended and 0 or 1 -- 2304
	if suspended then -- 2304
		if immediate then -- 2304
			self.suspendGain = 0 -- 2307
			self.suspendPausePending = false -- 2308
			self.suspendHoldTimer = 0 -- 2309
			self:syncAllBusGains() -- 2310
			self:setSoLoudPaused(true) -- 2311
			self:diagEvent("suspend-immediate") -- 2312
			self:flushDiag() -- 2313
			return -- 2314
		end -- 2314
		self.suspendPausePending = true -- 2317
		self.suspendHoldTimer = 0 -- 2318
		self:diagEvent("suspend") -- 2319
		self:flushDiag() -- 2321
		return -- 2322
	end -- 2322
	self.suspendPausePending = false -- 2324
	self.suspendHoldTimer = 0 -- 2325
	self.bgmPauseGain = self.paused and 0.42 or 1 -- 2327
	self:syncAllBusGains() -- 2328
	self:setSoLoudPaused(false) -- 2330
	self:resyncAfterResume() -- 2332
	self:diagEvent("resume") -- 2333
end -- 2288
function AudioDirector.prototype.isSuspendFadingOut(self) -- 2337
	return self.appSuspended and (self.suspendGain > 0.0001 or self.suspendPausePending) -- 2338
end -- 2337
function AudioDirector.prototype.resyncAfterResume(self) -- 2341
	self:resyncLoopMap(self.activeLoops) -- 2342
	self:resyncLoopMap(self.sceneAmbSlots) -- 2343
	if self.menuAmbSlot ~= nil then -- 2343
		self:resyncSingleLoop(self.menuAmbSlot) -- 2345
	end -- 2345
	if self.bgmCurrent ~= nil then -- 2345
		local slot = self.bgmCurrent -- 2348
		local stillPlaying = slot.source ~= nil and slot.source.playing -- 2349
		local shouldStart = slot.looping or not slot.startedOnce -- 2350
		if not stillPlaying and slot.handler == nil and shouldStart and slot.path ~= "" and Content:exist(slot.path) then -- 2350
			if not self:startBgmSlotSource(slot) then -- 2350
				slot.retryAt = self.clockSec + BGM_RETRY_DELAY_SEC -- 2353
			end -- 2353
		else -- 2353
			self:applyBgmSlotGain(slot) -- 2356
		end -- 2356
	end -- 2356
	if self.bgmLayer ~= nil and self.bgmLayer.targetMix > 0.01 then -- 2356
		local layer = self.bgmLayer -- 2360
		local stillPlaying = layer.source ~= nil and layer.source.playing -- 2361
		if not stillPlaying and layer.handler == nil and layer.path ~= "" and Content:exist(layer.path) then -- 2361
			self:startBgmLayerSource(layer) -- 2363
		else -- 2363
			self:applyBgmLayerGain(layer) -- 2365
		end -- 2365
	end -- 2365
end -- 2341
function AudioDirector.prototype.getSuspendGain(self) -- 2371
	return self.suspendGain -- 2372
end -- 2371
function AudioDirector.prototype.setSoLoudPaused(self, paused) -- 2375
	if type(Audio) == "nil" or type(Audio.setPauseAllCurrent) ~= "function" then -- 2375
		return -- 2377
	end -- 2377
	do -- 2377
		pcall(function() -- 2377
			Audio:setPauseAllCurrent(paused) -- 2380
		end) -- 2380
	end -- 2380
end -- 2375
function AudioDirector.prototype.advanceSuspendFade(self, safeDt) -- 2390
	if self.suspendGain ~= self.suspendTarget then -- 2390
		local fadingOut = self.suspendTarget < self.suspendGain -- 2392
		local dur = fadingOut and SUSPEND_FADE_OUT_SEC or SUSPEND_FADE_IN_SEC -- 2393
		local step = safeDt / math.max(0.02, dur) -- 2394
		self.suspendGain = clamp01(self.suspendGain + (fadingOut and -step or step)) -- 2395
		if fadingOut and self.suspendGain <= 0.0001 then -- 2395
			self.suspendGain = 0 -- 2397
			if self.suspendPausePending and self.suspendHoldTimer <= 0 then -- 2397
				self.suspendHoldTimer = SUSPEND_SILENCE_HOLD_SEC -- 2400
			end -- 2400
		elseif not fadingOut and self.suspendGain >= 0.9999 then -- 2400
			self.suspendGain = 1 -- 2403
		end -- 2403
		self:syncAllBusGains() -- 2405
	elseif self.appSuspended and self.suspendPausePending and self.suspendGain <= 0.0001 then -- 2405
		self.suspendHoldTimer = self.suspendHoldTimer - safeDt -- 2407
		if self.suspendHoldTimer <= 0 then -- 2407
			self.suspendHoldTimer = 0 -- 2409
			self.suspendPausePending = false -- 2410
			self:setSoLoudPaused(true) -- 2411
		end -- 2411
	end -- 2411
	return not (self.appSuspended and self.suspendGain <= 0.0001 and not self.suspendPausePending) -- 2414
end -- 2390
function AudioDirector.prototype.stopRoomTransient(self) -- 2422
	local i = 0 -- 2423
	do -- 2423
		i = 0 -- 2424
		while i < #self.activeSources do -- 2424
			local src = self.activeSources[i + 1] -- 2425
			if src.playing then -- 2425
				self:retireSource(src, 0.04) -- 2427
			else -- 2427
				src:removeFromParent(true) -- 2429
			end -- 2429
			i = i + 1 -- 2424
		end -- 2424
	end -- 2424
	self.activeSources = {} -- 2432
	if type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 2432
		do -- 2432
			i = 0 -- 2435
			while i < #self.activeHandlers do -- 2435
				Audio:stop(self.activeHandlers[i + 1]) -- 2436
				i = i + 1 -- 2435
			end -- 2435
		end -- 2435
	end -- 2435
	self.activeHandlers = {} -- 2439
	local loopIds = {} -- 2441
	for id in pairs(self.activeLoops) do -- 2442
		loopIds[#loopIds + 1] = id -- 2443
	end -- 2443
	do -- 2443
		i = 0 -- 2445
		while i < #loopIds do -- 2445
			self:stopLoop(loopIds[i + 1], 0.06) -- 2446
			i = i + 1 -- 2445
		end -- 2445
	end -- 2445
	local ambIds = {} -- 2449
	for id in pairs(self.sceneAmbSlots) do -- 2450
		ambIds[#ambIds + 1] = id -- 2451
	end -- 2451
	do -- 2451
		i = 0 -- 2453
		while i < #ambIds do -- 2453
			self:stopSceneAmbience(ambIds[i + 1], 0.06) -- 2454
			i = i + 1 -- 2453
		end -- 2453
	end -- 2453
	self.dedupeSet = {} -- 2457
	if self.paused then -- 2457
		self:setPaused(false) -- 2459
	end -- 2459
	self:setWorldPlaySpeed(1) -- 2461
	self:setSpaceMuffled(false) -- 2462
	self.bgmManualDuck = 1 -- 2463
	self.bgmVoiceDuckHold = 0 -- 2464
	self.bgmVoiceDuckFloor = 0.48 -- 2465
end -- 2422
function AudioDirector.prototype.ingestEvents(self, ev, p) -- 2473
	if self.paused or self.appSuspended or #ev.rawEvents == 0 then -- 2473
		return -- 2475
	end -- 2475
	local i = 0 -- 2477
	do -- 2477
		i = 0 -- 2478
		while i < #ev.rawEvents do -- 2478
			self:dispatchSingleEvent(ev.rawEvents[i + 1], ev.roomSessionId, ev.checkpoint, p) -- 2479
			i = i + 1 -- 2478
		end -- 2478
	end -- 2478
end -- 2473
function AudioDirector.prototype.panFromData(self, e, fallbackX) -- 2483
	local x = type(e.data.x) == "number" and e.data.x or (type(e.data.enemyX) == "number" and e.data.enemyX or (type(e.data.impactX) == "number" and e.data.impactX or fallbackX)) -- 2484
	return x ~= nil and x >= 0 and self:panForWorldX(x) or 0 -- 2489
end -- 2483
function AudioDirector.prototype.dispatchSingleEvent(self, e, roomSessionId, checkpoint, p) -- 2492
	local key = (((((((("r" .. tostring(roomSessionId)) .. ":cp") .. tostring(checkpoint)) .. ":t") .. tostring(e.tick)) .. ":s") .. tostring(e.seq)) .. ":") .. e.name -- 2498
	local name = e.name -- 2499
	if name == "knock" then -- 2499
		local roomTag = type(e.data.room) == "string" and e.data.room or p.room.key -- 2502
		local countNum = type(e.data.count) == "number" and e.data.count or 1 -- 2503
		local vol = countNum >= 2 and 0.94 or 0.86 -- 2504
		self:playOnce( -- 2505
			key, -- 2506
			"sfx", -- 2507
			"assets/audio/sfx/knock.ogg", -- 2508
			vol, -- 2509
			(("knock:" .. roomTag) .. ":") .. tostring(countNum), -- 2510
			e.tick, -- 2511
			e.seq, -- 2512
			{pan = self:panFromData(e, p.player.x)} -- 2513
		) -- 2513
		return -- 2515
	end -- 2515
	if name == "shotResolved" then -- 2515
		local hit = e.data.hit == true -- 2518
		local weapon = p.equippedWeapon -- 2519
		local shotPath = "assets/audio/combat/shot.ogg" -- 2520
		if weapon == "guide_lantern_gun" then -- 2520
			shotPath = resolveExisting("assets/audio/combat/shot_lantern_gun.ogg", shotPath) -- 2522
		elseif weapon == "echo_gun" then -- 2522
			shotPath = resolveExisting("assets/audio/combat/shot_echo_gun.ogg", shotPath) -- 2524
		elseif isArtifactWeaponId(weapon) then -- 2524
			shotPath = resolveExisting("assets/audio/combat/shot_time_shuttler.ogg", shotPath) -- 2526
		end -- 2526
		self:playOnce( -- 2528
			key, -- 2529
			"sfx", -- 2530
			shotPath, -- 2531
			0.86, -- 2532
			hit and "shot:hit" or "shot:fire", -- 2533
			e.tick, -- 2534
			e.seq, -- 2535
			{pan = self:panForWorldX(p.player.x) * 0.4} -- 2536
		) -- 2536
		if hit then -- 2536
			local enemyPan = self:panFromData(e) -- 2539
			if e.data.shield == true then -- 2539
				local shieldPath = resolveExisting("assets/audio/combat/cover_block_shield.ogg", "assets/audio/combat/cover_block.ogg") -- 2541
				self:playOnce( -- 2542
					key .. ":shield", -- 2542
					"sfx", -- 2542
					shieldPath, -- 2542
					0.84, -- 2542
					"cover:shield", -- 2542
					e.tick, -- 2542
					e.seq, -- 2542
					{pan = enemyPan} -- 2542
				) -- 2542
			else -- 2542
				local downPath = "assets/audio/combat/enemy_down.ogg" -- 2544
				if Content:exist(downPath) then -- 2544
					self:playOnce( -- 2546
						key .. ":down", -- 2546
						"sfx", -- 2546
						downPath, -- 2546
						0.78, -- 2546
						"combat:enemy_down", -- 2546
						e.tick, -- 2546
						e.seq, -- 2546
						{pan = enemyPan} -- 2546
					) -- 2546
				end -- 2546
				local downVocal = self:pickVariant("npc:raider_down", {"assets/audio/npc/raider_down_1.ogg", "assets/audio/npc/raider_down_2.ogg"}) -- 2549
				if Content:exist(downVocal) then -- 2549
					self:playNpcCue( -- 2554
						"npc:raider_down", -- 2554
						downVocal, -- 2554
						0.62, -- 2554
						enemyPan, -- 2554
						120, -- 2554
						"sfx" -- 2554
					) -- 2554
				end -- 2554
			end -- 2554
		end -- 2554
		return -- 2558
	end -- 2558
	if name == "trialShot" then -- 2558
		self:playOnce( -- 2561
			key, -- 2561
			"sfx", -- 2561
			"assets/audio/combat/shot.ogg", -- 2561
			0.85, -- 2561
			"trial:shot", -- 2561
			e.tick, -- 2561
			e.seq -- 2561
		) -- 2561
		return -- 2562
	end -- 2562
	if name == "coverBlocked" then -- 2562
		local ent = type(e.data.entity) == "string" and e.data.entity or "" -- 2565
		local blockPath = "assets/audio/combat/cover_block.ogg" -- 2566
		if (string.find(ent, "盾", nil, true) or 0) - 1 >= 0 then -- 2566
			blockPath = resolveExisting("assets/audio/combat/cover_block_shield.ogg", blockPath) -- 2568
		elseif (string.find(ent, "木", nil, true) or 0) - 1 >= 0 or (string.find(ent, "柜", nil, true) or 0) - 1 >= 0 or (string.find(ent, "帘", nil, true) or 0) - 1 >= 0 or (string.find(ent, "板", nil, true) or 0) - 1 >= 0 then -- 2568
			blockPath = resolveExisting("assets/audio/combat/cover_block_wood.ogg", blockPath) -- 2570
		elseif ent ~= "" then -- 2570
			blockPath = resolveExisting("assets/audio/combat/cover_block_stone.ogg", blockPath) -- 2572
		end -- 2572
		local pan = self:panFromData(e) -- 2574
		self:playOnce( -- 2575
			key, -- 2575
			"sfx", -- 2575
			blockPath, -- 2575
			0.85, -- 2575
			"cover:blocked", -- 2575
			e.tick, -- 2575
			e.seq, -- 2575
			{pan = pan} -- 2575
		) -- 2575
		if type(e.data.enemyX) == "number" and Content:exist("assets/audio/combat/shot_enemy.ogg") then -- 2575
			self:playOnce( -- 2577
				key .. ":eshot", -- 2577
				"sfx", -- 2577
				"assets/audio/combat/shot_enemy.ogg", -- 2577
				0.56, -- 2577
				"combat:shot_enemy", -- 2577
				e.tick, -- 2577
				e.seq, -- 2577
				{pan = pan} -- 2577
			) -- 2577
			local whiz = self:pickVariant("combat:whiz", {"assets/audio/combat/bullet_whiz_1.ogg", "assets/audio/combat/bullet_whiz_2.ogg"}) -- 2579
			if Content:exist(whiz) then -- 2579
				self:playFoley( -- 2584
					"combat:whiz", -- 2584
					whiz, -- 2584
					0.44, -- 2584
					pan * 0.5, -- 2584
					160 -- 2584
				) -- 2584
			end -- 2584
		end -- 2584
		return -- 2587
	end -- 2587
	if name == "actorHit" then -- 2587
		local pan = self:panFromData(e) -- 2590
		self:playOnce( -- 2591
			key, -- 2591
			"sfx", -- 2591
			"assets/audio/combat/actor_hit.ogg", -- 2591
			0.9, -- 2591
			"actor:hit", -- 2591
			e.tick, -- 2591
			e.seq, -- 2591
			{pan = pan * 0.4} -- 2591
		) -- 2591
		if type(e.data.enemyX) == "number" and Content:exist("assets/audio/combat/shot_enemy.ogg") then -- 2591
			self:playOnce( -- 2593
				key .. ":eshot", -- 2593
				"sfx", -- 2593
				"assets/audio/combat/shot_enemy.ogg", -- 2593
				0.62, -- 2593
				"combat:shot_enemy", -- 2593
				e.tick, -- 2593
				e.seq, -- 2593
				{pan = pan} -- 2593
			) -- 2593
		end -- 2593
		if not p.childMode and Content:exist("assets/audio/npc/zhoushu_hurt.ogg") then -- 2593
			self:playNpcCue( -- 2596
				"npc:zhoushu_hurt", -- 2596
				"assets/audio/npc/zhoushu_hurt.ogg", -- 2596
				0.66, -- 2596
				0, -- 2596
				220, -- 2596
				"voice" -- 2596
			) -- 2596
		end -- 2596
		return -- 2598
	end -- 2598
	if name == "gateFailed" then -- 2598
		if Content:exist("assets/audio/combat/campaign_failed.ogg") then -- 2598
			self:playOnce( -- 2602
				key .. ":fail", -- 2602
				"sfx", -- 2602
				"assets/audio/combat/campaign_failed.ogg", -- 2602
				0.86, -- 2602
				"combat:gate_failed", -- 2602
				e.tick, -- 2602
				e.seq -- 2602
			) -- 2602
		end -- 2602
		return -- 2604
	end -- 2604
	if name == "campaignFailed" then -- 2604
		self:playOnce( -- 2607
			key, -- 2607
			"sfx", -- 2607
			resolveExisting("assets/audio/combat/campaign_failed.ogg", "assets/audio/combat/actor_hit.ogg"), -- 2607
			0.88, -- 2607
			"combat:campaign_failed", -- 2607
			e.tick, -- 2607
			e.seq -- 2607
		) -- 2607
		return -- 2608
	end -- 2608
	if name == "gateRestart" then -- 2608
		self:playOnce( -- 2611
			key, -- 2611
			"sfx", -- 2611
			"assets/audio/combat/gate_winch_start.ogg", -- 2611
			0.82, -- 2611
			"gate:winch_restart", -- 2611
			e.tick, -- 2611
			e.seq -- 2611
		) -- 2611
		return -- 2612
	end -- 2612
	if name == "bottleThrown" then -- 2612
		self:playOnce( -- 2615
			key, -- 2615
			"sfx", -- 2615
			"assets/audio/foley/bottle_throw.ogg", -- 2615
			0.78, -- 2615
			"bottle:thrown", -- 2615
			e.tick, -- 2615
			e.seq, -- 2615
			{pan = self:panForWorldX(p.player.x)} -- 2615
		) -- 2615
		return -- 2616
	end -- 2616
	if name == "bottleLanded" then -- 2616
		local surface = "brick" -- 2619
		local landX = type(e.data.x) == "number" and e.data.x or p.bottleLandX -- 2620
		if type(e.data.surface) == "string" then -- 2620
			surface = e.data.surface -- 2622
		elseif p.room.key == "village" or p.room.key == "xiaoman_journey" then -- 2622
			local bx = p.room.basinX ~= nil and p.room.basinX or p.ox + VILLAGE_BASIN_OFFSET_X -- 2624
			if math.abs(landX - bx) <= VILLAGE_BASIN_HIT_RADIUS then -- 2624
				surface = "iron" -- 2626
			elseif p.room.softX ~= nil and math.abs(landX - p.room.softX) <= VILLAGE_SOFT_HIT_RADIUS then -- 2626
				surface = "soft" -- 2628
			end -- 2628
		end -- 2628
		local path = surface == "iron" and "assets/audio/child/bottle_iron.ogg" or (surface == "soft" and "assets/audio/child/bottle_soft.ogg" or "assets/audio/child/bottle_brick.ogg") -- 2631
		self:playOnce( -- 2634
			key, -- 2634
			"sfx", -- 2634
			path, -- 2634
			0.9, -- 2634
			"bottle:" .. surface, -- 2634
			e.tick, -- 2634
			e.seq, -- 2634
			{pan = self:panForWorldX(landX)} -- 2634
		) -- 2634
		return -- 2635
	end -- 2635
	if name == "cartDocked" then -- 2635
		self:playOnce( -- 2638
			key, -- 2638
			"sfx", -- 2638
			"assets/audio/child/cart_dock.ogg", -- 2638
			0.88, -- 2638
			"cart:docked", -- 2638
			e.tick, -- 2638
			e.seq, -- 2638
			{pan = self:panFromData(e, p.cartAxle)} -- 2638
		) -- 2638
		return -- 2639
	end -- 2639
	if name == "fearChanged" then -- 2639
		local fear = type(e.data.fear) == "number" and e.data.fear or 0 -- 2642
		if fear >= 3 then -- 2642
			self:playOnce( -- 2644
				key, -- 2644
				"sfx", -- 2644
				"assets/audio/foley/fear_freeze.ogg", -- 2644
				0.84, -- 2644
				"escort:fear_freeze", -- 2644
				e.tick, -- 2644
				e.seq -- 2644
			) -- 2644
		elseif e.data.exposed == true then -- 2644
			self:playOnce( -- 2646
				key, -- 2646
				"sfx", -- 2646
				"assets/audio/foley/fear_gasp.ogg", -- 2646
				0.78, -- 2646
				"escort:fear_gasp", -- 2646
				e.tick, -- 2646
				e.seq -- 2646
			) -- 2646
		end -- 2646
		return -- 2648
	end -- 2648
	if name == "pickup" then -- 2648
		local kind = type(e.data.kind) == "string" and e.data.kind or "gear" -- 2651
		local pickPath = "assets/audio/interact/pickup_gear.ogg" -- 2652
		if kind == "bell" then -- 2652
			pickPath = "assets/audio/interact/pickup_bell.ogg" -- 2654
		elseif kind == "wood" or kind == "scrap" or kind == "wedge" then -- 2654
			pickPath = "assets/audio/interact/pickup_wood.ogg" -- 2656
		end -- 2656
		self:playOnce( -- 2658
			key, -- 2658
			"sfx", -- 2658
			pickPath, -- 2658
			0.8, -- 2658
			"interact:pickup:" .. kind, -- 2658
			e.tick, -- 2658
			e.seq, -- 2658
			{pan = self:panFromData(e)} -- 2658
		) -- 2658
		return -- 2659
	end -- 2659
	if name == "pickupRejected" then -- 2659
		self:playOnce( -- 2662
			key, -- 2662
			"sfx", -- 2662
			"assets/audio/interact/pickup_rejected.ogg", -- 2662
			0.68, -- 2662
			"interact:pickup_rejected", -- 2662
			e.tick, -- 2662
			e.seq -- 2662
		) -- 2662
		return -- 2663
	end -- 2663
	if name == "craftStart" then -- 2663
		self:playOnce( -- 2666
			key, -- 2666
			"sfx", -- 2666
			"assets/audio/interact/wedge_craft_loop.ogg", -- 2666
			0.72, -- 2666
			"craft:start", -- 2666
			e.tick, -- 2666
			e.seq -- 2666
		) -- 2666
		return -- 2667
	end -- 2667
	if name == "craftDone" or name == "benchCraft" then -- 2667
		local recipeTag = type(e.data.recipeId) == "string" and ":" .. e.data.recipeId or (type(e.data.weapon) == "string" and ":" .. e.data.weapon or "") -- 2670
		self:playOnce( -- 2673
			key, -- 2673
			"sfx", -- 2673
			"assets/audio/combat/craft_done.ogg", -- 2673
			0.88, -- 2673
			"craft:done" .. recipeTag, -- 2673
			e.tick, -- 2673
			e.seq -- 2673
		) -- 2673
		return -- 2674
	end -- 2674
	if name == "benchOpen" then -- 2674
		self:playOnce( -- 2677
			key, -- 2677
			"sfx", -- 2677
			"assets/audio/interact/bench_open.ogg", -- 2677
			0.76, -- 2677
			"bench:open", -- 2677
			e.tick, -- 2677
			e.seq -- 2677
		) -- 2677
		return -- 2678
	end -- 2678
	if name == "benchClose" then -- 2678
		self:playOnce( -- 2681
			key, -- 2681
			"sfx", -- 2681
			"assets/audio/interact/bench_close.ogg", -- 2681
			0.7, -- 2681
			"bench:close", -- 2681
			e.tick, -- 2681
			e.seq -- 2681
		) -- 2681
		return -- 2682
	end -- 2682
	if name == "benchEquip" then -- 2682
		self:playOnce( -- 2685
			key, -- 2685
			"sfx", -- 2685
			"assets/audio/interact/bench_equip.ogg", -- 2685
			0.8, -- 2685
			"bench:equip", -- 2685
			e.tick, -- 2685
			e.seq -- 2685
		) -- 2685
		return -- 2686
	end -- 2686
	if name == "benchRejected" then -- 2686
		local recipeTag = type(e.data.recipeId) == "string" and ":" .. e.data.recipeId or "" -- 2689
		self:playOnce( -- 2690
			key, -- 2690
			"sfx", -- 2690
			"assets/audio/combat/craft_insufficient.ogg", -- 2690
			0.76, -- 2690
			"craft:insufficient" .. recipeTag, -- 2690
			e.tick, -- 2690
			e.seq -- 2690
		) -- 2690
		return -- 2691
	end -- 2691
	if name == "propBroken" then -- 2691
		local phase = type(e.data.phase) == "string" and e.data.phase or "broken" -- 2694
		local propPath = phase == "crack" and "assets/audio/combat/prop_crack.ogg" or "assets/audio/combat/prop_break.ogg" -- 2695
		self:playOnce( -- 2696
			key, -- 2696
			"sfx", -- 2696
			propPath, -- 2696
			0.84, -- 2696
			"combat:prop_" .. phase, -- 2696
			e.tick, -- 2696
			e.seq, -- 2696
			{pan = self:panFromData(e)} -- 2696
		) -- 2696
		return -- 2697
	end -- 2697
	if name == "interactUsed" then -- 2697
		local kind = type(e.data.kind) == "string" and e.data.kind or "" -- 2700
		local path = "" -- 2701
		if kind == "wedge" then -- 2701
			path = "assets/audio/interact/wedge_place.ogg" -- 2702
		elseif kind == "ammo" then -- 2702
			path = "assets/audio/interact/ammo_quickload.ogg" -- 2703
		elseif kind == "shield" then -- 2703
			path = "assets/audio/interact/shield_deploy.ogg" -- 2704
		elseif kind == "pass" then -- 2704
			path = "assets/audio/interact/pass_signal.ogg" -- 2705
		elseif kind == "open_board" then -- 2705
			path = "assets/audio/interact/window_board_drop.ogg" -- 2706
		elseif kind == "lower_curtain" then -- 2706
			path = "assets/audio/interact/curtain_lower.ogg" -- 2707
		elseif kind == "raise_latch" then -- 2707
			path = "assets/audio/interact/latch_raise.ogg" -- 2708
		elseif kind == "bridge" or kind == "drop_bridge" then -- 2708
			path = resolveExisting("assets/audio/interact/window_board_drop.ogg", "assets/audio/interact/latch_raise.ogg") -- 2709
		end -- 2709
		if path ~= "" then -- 2709
			self:playOnce( -- 2711
				key, -- 2711
				"sfx", -- 2711
				path, -- 2711
				0.86, -- 2711
				"interact:" .. kind, -- 2711
				e.tick, -- 2711
				e.seq, -- 2711
				{pan = self:panFromData(e)} -- 2711
			) -- 2711
		end -- 2711
		return -- 2713
	end -- 2713
	if name == "roomChange" then -- 2713
		self:playOnce( -- 2716
			key, -- 2716
			"sfx", -- 2716
			"assets/audio/ui/chapter_banner.ogg", -- 2716
			0.62, -- 2716
			"ui:room_change", -- 2716
			e.tick, -- 2716
			e.seq -- 2716
		) -- 2716
		return -- 2717
	end -- 2717
	if name == "objectiveDone" or name == "segmentDone" then -- 2717
		self:playOnce( -- 2720
			key, -- 2720
			"sfx", -- 2720
			"assets/audio/ui/segment_clear.ogg", -- 2720
			0.74, -- 2720
			"ui:" .. name, -- 2720
			e.tick, -- 2720
			e.seq -- 2720
		) -- 2720
		return -- 2721
	end -- 2721
	if name == "handHeld" then -- 2721
		self:playOnce( -- 2724
			key, -- 2724
			"sfx", -- 2724
			"assets/audio/gate/reunion_hold.ogg", -- 2724
			0.9, -- 2724
			"gate:hand_held", -- 2724
			e.tick, -- 2724
			e.seq -- 2724
		) -- 2724
		return -- 2725
	end -- 2725
	if name == "handRelease" then -- 2725
		self:playOnce( -- 2728
			key, -- 2728
			"sfx", -- 2728
			"assets/audio/gate/reunion_release.ogg", -- 2728
			0.7, -- 2728
			"gate:hand_release", -- 2728
			e.tick, -- 2728
			e.seq -- 2728
		) -- 2728
		return -- 2729
	end -- 2729
	if name == "carryStart" then -- 2729
		self:playOnce( -- 2732
			key, -- 2732
			"sfx", -- 2732
			"assets/audio/combat/carry_start.ogg", -- 2732
			0.82, -- 2732
			"combat:carry_start", -- 2732
			e.tick, -- 2732
			e.seq -- 2732
		) -- 2732
		return -- 2733
	end -- 2733
	if name == "reloadOpen" then -- 2733
		self:playOnce( -- 2736
			key, -- 2736
			"sfx", -- 2736
			"assets/audio/combat/reload_open.ogg", -- 2736
			0.8, -- 2736
			"reload:open", -- 2736
			e.tick, -- 2736
			e.seq -- 2736
		) -- 2736
		return -- 2737
	end -- 2737
	if name == "reloadNode" then -- 2737
		local nodeTag = type(e.data.node) == "number" and "" .. tostring(e.data.node) or "0" -- 2740
		local plen = type(e.data.pathLength) == "number" and math.max( -- 2741
			1, -- 2741
			math.min( -- 2741
				6, -- 2741
				math.floor(e.data.pathLength) -- 2741
			) -- 2741
		) or 1 -- 2741
		local nodePath = resolveExisting( -- 2742
			("assets/audio/combat/reload_node_" .. tostring(plen)) .. ".ogg", -- 2742
			"assets/audio/combat/reload_node.ogg" -- 2742
		) -- 2742
		self:playOnce( -- 2743
			key, -- 2743
			"sfx", -- 2743
			nodePath, -- 2743
			0.78, -- 2743
			"reload:node:" .. nodeTag, -- 2743
			e.tick, -- 2743
			e.seq -- 2743
		) -- 2743
		return -- 2744
	end -- 2744
	if name == "reloadInvalid" then -- 2744
		self:playOnce( -- 2747
			key, -- 2747
			"sfx", -- 2747
			"assets/audio/combat/reload_invalid.ogg", -- 2747
			0.72, -- 2747
			"reload:invalid", -- 2747
			e.tick, -- 2747
			e.seq -- 2747
		) -- 2747
		return -- 2748
	end -- 2748
	if name == "reloadSolved" then -- 2748
		local eff = type(e.data.effect) == "string" and e.data.effect or "push" -- 2751
		self:playOnce( -- 2752
			key, -- 2752
			"sfx", -- 2752
			"assets/audio/combat/reload_solved.ogg", -- 2752
			0.9, -- 2752
			"reload:solved:" .. eff, -- 2752
			e.tick, -- 2752
			e.seq -- 2752
		) -- 2752
		return -- 2753
	end -- 2753
	if name == "reloadTimeout" then -- 2753
		self:playOnce( -- 2756
			key, -- 2756
			"sfx", -- 2756
			"assets/audio/combat/reload_timeout.ogg", -- 2756
			0.78, -- 2756
			"reload:timeout", -- 2756
			e.tick, -- 2756
			e.seq -- 2756
		) -- 2756
		return -- 2757
	end -- 2757
	if name == "reloadApplied" then -- 2757
		local eff = type(e.data.effect) == "string" and e.data.effect or "push" -- 2760
		local fxPath = eff == "echo" and "assets/audio/combat/reload_fx_echo.ogg" or (eff == "light" and "assets/audio/combat/reload_fx_light.ogg" or "assets/audio/combat/reload_fx_push.ogg") -- 2761
		self:playOnce( -- 2764
			key, -- 2764
			"sfx", -- 2764
			fxPath, -- 2764
			0.84, -- 2764
			"reload:applied:" .. eff, -- 2764
			e.tick, -- 2764
			e.seq, -- 2764
			{pan = self:panFromData(e)} -- 2764
		) -- 2764
		return -- 2765
	end -- 2765
	if name == "artifactFound" then -- 2765
		self:playOnce( -- 2768
			key, -- 2768
			"sfx", -- 2768
			"assets/audio/museum/artifact_pickup.ogg", -- 2768
			0.88, -- 2768
			"museum:artifact_found", -- 2768
			e.tick, -- 2768
			e.seq -- 2768
		) -- 2768
		return -- 2769
	end -- 2769
	if name == "museumStep" then -- 2769
		local step = type(e.data.step) == "string" and e.data.step or "" -- 2772
		local cnt = type(e.data.count) == "number" and e.data.count or 1 -- 2773
		if step == "cabinet" then -- 2773
			self:playOnce( -- 2775
				key, -- 2775
				"sfx", -- 2775
				"assets/audio/museum/weapon_holster.ogg", -- 2775
				0.78, -- 2775
				"museum:step:cabinet", -- 2775
				e.tick, -- 2775
				e.seq -- 2775
			) -- 2775
		elseif step == "hall" then -- 2775
			self:playOnce( -- 2777
				key, -- 2777
				"sfx", -- 2777
				"assets/audio/museum/child_steps_echo.ogg", -- 2777
				0.76, -- 2777
				"museum:step:hall", -- 2777
				e.tick, -- 2777
				e.seq -- 2777
			) -- 2777
		elseif step == "lamp" then -- 2777
			self:playOnce( -- 2779
				key, -- 2779
				"sfx", -- 2779
				"assets/audio/museum/lamp_turn.ogg", -- 2779
				0.82, -- 2779
				"museum:step:lamp", -- 2779
				e.tick, -- 2779
				e.seq -- 2779
			) -- 2779
		elseif step == "knock" then -- 2779
			local knockPath = cnt >= 2 and "assets/audio/museum/knock_cabinet_second.ogg" or "assets/audio/museum/knock_hall_first.ogg" -- 2781
			self:playOnce( -- 2784
				key, -- 2784
				"sfx", -- 2784
				knockPath, -- 2784
				0.9, -- 2784
				"museum:step:knock:" .. tostring(cnt), -- 2784
				e.tick, -- 2784
				e.seq -- 2784
			) -- 2784
		end -- 2784
		return -- 2786
	end -- 2786
	if name == "museumDone" then -- 2786
		self:playOnce( -- 2789
			key, -- 2789
			"voice", -- 2789
			"assets/audio/museum/line_dawn.ogg", -- 2789
			0.88, -- 2789
			"museum:done", -- 2789
			e.tick, -- 2789
			e.seq -- 2789
		) -- 2789
		return -- 2790
	end -- 2790
	if name == "storyBeat" then -- 2790
		local beat = type(e.data.beat) == "string" and e.data.beat or "" -- 2793
		local pan = self:panFromData(e) -- 2794
		if beat == "red_cart" then -- 2794
			self:playOnce( -- 2796
				key, -- 2796
				"sfx", -- 2796
				"assets/audio/child/cart_dock.ogg", -- 2796
				0.84, -- 2796
				"story:red_cart", -- 2796
				e.tick, -- 2796
				e.seq, -- 2796
				{pan = pan} -- 2796
			) -- 2796
		elseif beat == "red_cart_memory" then -- 2796
			self:playOnce( -- 2798
				key, -- 2798
				"sfx", -- 2798
				"assets/audio/child/sewing_memory.ogg", -- 2798
				0.86, -- 2798
				"story:red_cart_memory", -- 2798
				e.tick, -- 2798
				e.seq -- 2798
			) -- 2798
		elseif beat == "footstep_near" then -- 2798
			local pNear = resolveExisting("assets/audio/foley/step_scavenger_1.ogg", "assets/audio/museum/hall_footstep.ogg") -- 2800
			self:playOnce( -- 2801
				key, -- 2801
				"sfx", -- 2801
				pNear, -- 2801
				0.76, -- 2801
				"story:footstep_near", -- 2801
				e.tick, -- 2801
				e.seq, -- 2801
				{pan = pan} -- 2801
			) -- 2801
		elseif beat == "footstep_far" then -- 2801
			local pFar = resolveExisting("assets/audio/foley/step_scavenger_2.ogg", "assets/audio/museum/hall_footstep.ogg") -- 2803
			self:playOnce( -- 2804
				key, -- 2804
				"sfx", -- 2804
				pFar, -- 2804
				0.36, -- 2804
				"story:footstep_far", -- 2804
				e.tick, -- 2804
				e.seq, -- 2804
				{pan = pan} -- 2804
			) -- 2804
		elseif beat == "ditch" or beat == "path_burrow" then -- 2804
			self:playOnce( -- 2806
				key, -- 2806
				"sfx", -- 2806
				"assets/audio/child/twig_snap.ogg", -- 2806
				0.76, -- 2806
				"story:" .. beat, -- 2806
				e.tick, -- 2806
				e.seq, -- 2806
				{pan = pan} -- 2806
			) -- 2806
		elseif beat == "path_ditch" then -- 2806
			self:playOnce( -- 2808
				key, -- 2808
				"sfx", -- 2808
				"assets/audio/child/dog_step.ogg", -- 2808
				0.78, -- 2808
				"story:path_ditch", -- 2808
				e.tick, -- 2808
				e.seq, -- 2808
				{pan = pan} -- 2808
			) -- 2808
		elseif beat == "water_lantern" then -- 2808
			self:playOnce( -- 2810
				key, -- 2810
				"sfx", -- 2810
				"assets/audio/tower/lamp_move.ogg", -- 2810
				0.74, -- 2810
				"story:water_lantern", -- 2810
				e.tick, -- 2810
				e.seq -- 2810
			) -- 2810
		elseif beat == "tower_door" then -- 2810
			self:playOnce( -- 2812
				key, -- 2812
				"sfx", -- 2812
				"assets/audio/tower/door_open.ogg", -- 2812
				0.78, -- 2812
				"story:tower_door", -- 2812
				e.tick, -- 2812
				e.seq -- 2812
			) -- 2812
		elseif beat == "tower_threshold" then -- 2812
			local pStep = resolveExisting("assets/audio/foley/step_child_stone_1.ogg", "assets/audio/museum/hall_footstep.ogg") -- 2814
			self:playOnce( -- 2815
				key, -- 2815
				"sfx", -- 2815
				pStep, -- 2815
				0.68, -- 2815
				"story:tower_threshold", -- 2815
				e.tick, -- 2815
				e.seq -- 2815
			) -- 2815
		elseif beat == "tower_handover" then -- 2815
			self:playOnce( -- 2817
				key, -- 2817
				"sfx", -- 2817
				"assets/audio/tower/needle_case_place.ogg", -- 2817
				0.86, -- 2817
				"story:tower_handover", -- 2817
				e.tick, -- 2817
				e.seq -- 2817
			) -- 2817
		elseif beat == "talent_picked" then -- 2817
			local pTal = resolveExisting("assets/audio/ui/talent_pick.ogg", "assets/audio/combat/reload_solved.ogg") -- 2819
			self:playOnce( -- 2820
				key, -- 2820
				"sfx", -- 2820
				pTal, -- 2820
				0.82, -- 2820
				"story:talent_picked", -- 2820
				e.tick, -- 2820
				e.seq -- 2820
			) -- 2820
		end -- 2820
	end -- 2820
end -- 2492
function AudioDirector.prototype.hasPlayed(self, dedupeKey) -- 2825
	return self.dedupeSet[dedupeKey] == true -- 2826
end -- 2825
function AudioDirector.prototype.getPlayLog(self) -- 2829
	return self.playLog -- 2830
end -- 2829
function AudioDirector.prototype.getLastEntry(self) -- 2833
	if #self.playLog == 0 then -- 2833
		return nil -- 2835
	end -- 2835
	return self.playLog[#self.playLog] -- 2837
end -- 2833
function AudioDirector.prototype.clearPlayLog(self) -- 2840
	self.playLog = {} -- 2841
end -- 2840
function AudioDirector.prototype.getTrackList(self) -- 2844
	return ALL_TRACKS -- 2845
end -- 2844
function AudioDirector.prototype.pruneStoppedSources(self, maxKeep) -- 2848
	local w = 0 -- 2849
	local i = 0 -- 2850
	do -- 2850
		i = 0 -- 2851
		while i < #self.activeSources do -- 2851
			local src = self.activeSources[i + 1] -- 2852
			if src.playing then -- 2852
				self.activeSources[w + 1] = src -- 2854
				w = w + 1 -- 2855
			else -- 2855
				src:removeFromParent(true) -- 2857
			end -- 2857
			i = i + 1 -- 2851
		end -- 2851
	end -- 2851
	__TS__ArraySetLength(self.activeSources, w) -- 2851
	if maxKeep ~= nil and #self.activeSources > maxKeep then -- 2851
		local drop = #self.activeSources - maxKeep -- 2862
		local d = 0 -- 2863
		do -- 2863
			d = 0 -- 2864
			while d < drop do -- 2864
				local old = self.activeSources[d + 1] -- 2865
				self:retireSource(old, 0.03) -- 2866
				d = d + 1 -- 2864
			end -- 2864
		end -- 2864
		local k = 0 -- 2868
		do -- 2868
			k = 0 -- 2869
			while k < maxKeep do -- 2869
				self.activeSources[k + 1] = self.activeSources[k + drop + 1] -- 2870
				k = k + 1 -- 2869
			end -- 2869
		end -- 2869
		__TS__ArraySetLength(self.activeSources, maxKeep) -- 2869
	end -- 2869
end -- 2848
function AudioDirector.prototype.pruneStoppedUiSources(self) -- 2876
	local w = 0 -- 2877
	local i = 0 -- 2878
	do -- 2878
		i = 0 -- 2879
		while i < #self.uiSources do -- 2879
			local src = self.uiSources[i + 1] -- 2880
			if src.playing then -- 2880
				self.uiSources[w + 1] = src -- 2882
				w = w + 1 -- 2883
			else -- 2883
				src:removeFromParent(true) -- 2885
			end -- 2885
			i = i + 1 -- 2879
		end -- 2879
	end -- 2879
	__TS__ArraySetLength(self.uiSources, w) -- 2879
end -- 2876
function AudioDirector.prototype.recordLog(self, entry) -- 2891
	local ____self_playLog_28 = self.playLog -- 2891
	____self_playLog_28[#____self_playLog_28 + 1] = entry -- 2892
	if #self.playLog > MAX_PLAY_LOG then -- 2892
		table.remove(self.playLog, 1) -- 2894
	end -- 2894
end -- 2891
return ____exports -- 2891