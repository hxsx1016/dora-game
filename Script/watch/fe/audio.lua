-- [ts]: audio.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__Delete = ____lualib.__TS__Delete -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 14
local Audio = ____Dora.Audio -- 14
local AudioBus = ____Dora.AudioBus -- 14
local AudioSource = ____Dora.AudioSource -- 14
local Content = ____Dora.Content -- 14
local Node = ____Dora.Node -- 14
local ____afterimage_artifact = require("Script.watch.fe.renderer.afterimage_artifact") -- 18
local isArtifactWeaponId = ____afterimage_artifact.isArtifactWeaponId -- 18
local ALL_TRACKS = { -- 76
	"voice", -- 76
	"wind", -- 76
	"water", -- 76
	"ambience", -- 76
	"sfx" -- 76
} -- 76
local MAX_PLAY_LOG = 256 -- 77
local MAX_BGM_LOG = 64 -- 78
--- 空村铁盆段内 X（与 village_undertable.ts VILLAGE_BASIN_OFFSET_X = 548 保持单一真源对齐）
local VILLAGE_BASIN_OFFSET_X = 548 -- 80
local VILLAGE_BASIN_HIT_RADIUS = 24 -- 81
local VILLAGE_SOFT_HIT_RADIUS = 34 -- 82
local function clamp01(v) -- 84
	return math.max( -- 85
		0, -- 85
		math.min(1, v) -- 85
	) -- 85
end -- 84
local function clampPan(v) -- 88
	return math.max( -- 89
		-0.85, -- 89
		math.min(0.85, v) -- 89
	) -- 89
end -- 88
--- Dora SSR Lua 运行时中，AudioBus / AudioSource 为带 __call 元表的可调用表（type 为 "table" 而非 "function"）。
-- 统一以 isCallableCtor 判定，避免音轨总线与循环声源在实机下退化失效。
local function isCallableCtor(ctor) -- 96
	return ctor ~= nil and (type(ctor) == "function" or type(ctor) == "table") -- 97
end -- 96
local function safeCreateBus() -- 100
	if not isCallableCtor(AudioBus) then -- 101
		return nil -- 102
	end -- 102
	do -- 102
		local function ____catch() -- 102
			return true, nil -- 107
		end -- 107
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 107
			return true, AudioBus() -- 105
		end) -- 105
		if not ____try then -- 105
			____hasReturned, ____returnValue = ____catch() -- 105
		end -- 105
		if ____hasReturned then -- 105
			return ____returnValue -- 104
		end -- 104
	end -- 104
end -- 100
local function safeCreateSource(path, autoRemove, bus) -- 111
	if not isCallableCtor(AudioSource) then -- 116
		return nil -- 117
	end -- 117
	do -- 117
		local function ____catch() -- 117
			return true, nil -- 122
		end -- 122
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 122
			return true, AudioSource(path, autoRemove, bus) -- 120
		end) -- 120
		if not ____try then -- 120
			____hasReturned, ____returnValue = ____catch() -- 120
		end -- 120
		if ____hasReturned then -- 120
			return ____returnValue -- 119
		end -- 119
	end -- 119
end -- 111
local function safeAudioPlay(path, loop) -- 126
	if type(Audio) == "nil" or type(Audio.play) ~= "function" then -- 127
		return 0 -- 128
	end -- 128
	do -- 128
		local function ____catch() -- 128
			return true, 0 -- 133
		end -- 133
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 133
			return true, Audio:play(path, loop) -- 131
		end) -- 131
		if not ____try then -- 131
			____hasReturned, ____returnValue = ____catch() -- 131
		end -- 131
		if ____hasReturned then -- 131
			return ____returnValue -- 130
		end -- 130
	end -- 130
end -- 126
local function safeSetLowpass(bus, active, cutoffHz, fadeSec) -- 137
	if bus == nil then -- 138
		return -- 139
	end -- 139
	do -- 139
		pcall(function() -- 139
			if active then -- 142
				bus:setFilter(0, "BiquadResonant") -- 143
				bus:setFilterParameter(0, 0, 1) -- 144
				bus:setFilterParameter(0, 1, 0) -- 145
				bus:setFilterParameter(0, 3, 1.2) -- 146
				bus:fadeFilterParameter( -- 147
					0, -- 147
					2, -- 147
					cutoffHz, -- 147
					math.max(0.02, fadeSec) -- 147
				) -- 147
			else -- 147
				bus:fadeFilterParameter( -- 149
					0, -- 149
					2, -- 149
					7900, -- 149
					math.max(0.02, fadeSec) -- 149
				) -- 149
				bus:fadeFilterParameter( -- 150
					0, -- 150
					0, -- 150
					0, -- 150
					math.max(0.02, fadeSec) -- 150
				) -- 150
			end -- 150
		end) -- 150
	end -- 150
end -- 137
local function resolveExisting(preferred, fallback) -- 157
	if preferred ~= "" and Content:exist(preferred) then -- 158
		return preferred -- 159
	end -- 159
	return fallback -- 161
end -- 157
____exports.AudioDirector = __TS__Class() -- 164
local AudioDirector = ____exports.AudioDirector -- 164
AudioDirector.name = "AudioDirector" -- 164
function AudioDirector.prototype.____constructor(self) -- 210
	self.bgmVolume = 1 -- 170
	self.bgmMuted = false -- 171
	self.userMasterVol = 1 -- 174
	self.userBgmVol = 0.8 -- 175
	self.userSfxVol = 0.9 -- 176
	self.userVoiceVol = 1 -- 177
	self.activeSources = {} -- 179
	self.activeHandlers = {} -- 180
	self.activeLoops = {} -- 181
	self.sceneAmbSlots = {} -- 182
	self.bgmFadeTimer = 0 -- 187
	self.bgmFadeDuration = 0 -- 188
	self.bgmTargetDuck = 1 -- 189
	self.bgmDuckGain = 1 -- 190
	self.bgmVoiceDuckHold = 0 -- 191
	self.bgmManualDuck = 1 -- 192
	self.bgmMuffled = false -- 193
	self.spaceMuffled = false -- 194
	self.bgmLog = {} -- 195
	self.dedupeSet = {} -- 197
	self.playLog = {} -- 198
	self.uiCooldowns = {} -- 199
	self.foleyCooldowns = {} -- 200
	self.clockSec = 0 -- 201
	self.jitterSeq = 0 -- 202
	self.dialogueCueCount = 0 -- 203
	self.lastDialogueCueSpeaker = "" -- 204
	self.camCenterX = 0 -- 205
	self.camSpanX = 1000 -- 206
	self.paused = false -- 207
	self.worldPlaySpeed = 1 -- 208
	self.buses = { -- 211
		voice = safeCreateBus(), -- 212
		wind = safeCreateBus(), -- 213
		water = safeCreateBus(), -- 214
		ambience = safeCreateBus(), -- 215
		sfx = safeCreateBus() -- 216
	} -- 216
	self.bgmBus = safeCreateBus() -- 218
	self.trackVolumes = { -- 219
		voice = 1, -- 220
		wind = 1, -- 221
		water = 1, -- 222
		ambience = 1, -- 223
		sfx = 1 -- 224
	} -- 224
	self.trackMuted = { -- 226
		voice = false, -- 227
		wind = false, -- 228
		water = false, -- 229
		ambience = false, -- 230
		sfx = false -- 231
	} -- 231
	self:syncAllBusGains() -- 233
end -- 210
function AudioDirector.prototype.attachHost(self, parent) -- 237
	if self.hostNode ~= nil then -- 238
		return -- 239
	end -- 239
	local n = Node() -- 241
	n.order = -1 -- 242
	n:addTo(parent) -- 243
	self.hostNode = n -- 244
end -- 237
function AudioDirector.prototype.setCameraRef(self, centerX, worldSpanX) -- 248
	self.camCenterX = centerX -- 249
	self.camSpanX = math.max(240, worldSpanX) -- 250
end -- 248
function AudioDirector.prototype.panForWorldX(self, worldX) -- 254
	return clampPan((worldX - self.camCenterX) / (self.camSpanX * 0.48)) -- 255
end -- 254
function AudioDirector.prototype.applyUserVolumes(self, s) -- 259
	self.userMasterVol = clamp01(s.masterVol) -- 260
	self.userBgmVol = clamp01(s.bgmVol) -- 261
	self.userSfxVol = clamp01(s.sfxVol) -- 262
	self.userVoiceVol = clamp01(s.voiceVol) -- 263
	self:syncAllBusGains() -- 264
end -- 259
function AudioDirector.prototype.getUserVolumes(self) -- 267
	return {masterVol = self.userMasterVol, bgmVol = self.userBgmVol, sfxVol = self.userSfxVol, voiceVol = self.userVoiceVol} -- 268
end -- 267
function AudioDirector.prototype.isPaused(self) -- 276
	return self.paused -- 277
end -- 276
function AudioDirector.prototype.getTrackVolume(self, track) -- 280
	return self.trackVolumes[track] -- 281
end -- 280
function AudioDirector.prototype.setTrackVolume(self, track, volume) -- 284
	local clamped = clamp01(volume) -- 285
	self.trackVolumes[track] = clamped -- 286
	self:syncBusGain(track) -- 287
end -- 284
function AudioDirector.prototype.getBgmVolume(self) -- 290
	return self.bgmVolume -- 291
end -- 290
function AudioDirector.prototype.setBgmVolume(self, volume) -- 294
	self.bgmVolume = clamp01(volume) -- 295
	self:syncBgmBusGain() -- 296
end -- 294
function AudioDirector.prototype.isTrackMuted(self, track) -- 299
	return self.trackMuted[track] -- 300
end -- 299
function AudioDirector.prototype.setTrackMuted(self, track, muted) -- 303
	self.trackMuted[track] = muted -- 304
	self:syncBusGain(track) -- 305
end -- 303
function AudioDirector.prototype.isAllMuted(self) -- 309
	local i = 0 -- 310
	do -- 310
		i = 0 -- 311
		while i < #ALL_TRACKS do -- 311
			if not self.trackMuted[ALL_TRACKS[i + 1]] then -- 312
				return false -- 313
			end -- 313
			i = i + 1 -- 311
		end -- 311
	end -- 311
	return true -- 316
end -- 309
function AudioDirector.prototype.setAllMuted(self, muted) -- 320
	local i = 0 -- 321
	do -- 321
		i = 0 -- 322
		while i < #ALL_TRACKS do -- 322
			self:setTrackMuted(ALL_TRACKS[i + 1], muted) -- 323
			i = i + 1 -- 322
		end -- 322
	end -- 322
	self.bgmMuted = muted -- 325
	self:syncBgmBusGain() -- 326
end -- 320
function AudioDirector.prototype.toggleAllMuted(self) -- 330
	local next = not self:isAllMuted() -- 331
	self:setAllMuted(next) -- 332
	return next -- 333
end -- 330
function AudioDirector.prototype.unlockAndResyncAfterGesture(self) -- 340
	self:syncAllBusGains() -- 341
	if self.paused then -- 342
		return -- 343
	end -- 343
	self:resyncLoopMap(self.activeLoops) -- 345
	self:resyncLoopMap(self.sceneAmbSlots) -- 346
	if self.menuAmbSlot ~= nil then -- 347
		self:resyncSingleLoop(self.menuAmbSlot) -- 348
	end -- 348
	if self.bgmCurrent ~= nil then -- 350
		local slot = self.bgmCurrent -- 351
		local stillPlaying = slot.source ~= nil and slot.source.playing -- 352
		if not stillPlaying and slot.handler == nil and slot.path ~= "" and Content:exist(slot.path) then -- 353
			self:startBgmSlotSource(slot) -- 354
		else -- 354
			self:applyBgmSlotGain(slot) -- 356
		end -- 356
	end -- 356
end -- 340
function AudioDirector.prototype.resyncLoopMap(self, map) -- 361
	for loopId in pairs(map) do -- 362
		self:resyncSingleLoop(map[loopId]) -- 363
	end -- 363
end -- 361
function AudioDirector.prototype.resyncSingleLoop(self, entry) -- 367
	local bus = self.buses[entry.track] -- 368
	local trackGain = self:effectiveTrackGain(entry.track) -- 369
	local stillPlaying = entry.source ~= nil and entry.source.playing -- 370
	if stillPlaying or entry.handler ~= nil then -- 371
		if entry.source ~= nil then -- 372
			entry.source.volume = bus ~= nil and entry.volume or entry.volume * trackGain -- 373
		end -- 373
		return -- 375
	end -- 375
	if entry.path ~= "" and Content:exist(entry.path) then -- 377
		local created = safeCreateSource(entry.path, false, bus) -- 378
		if created ~= nil then -- 379
			created.looping = true -- 380
			created.volume = bus ~= nil and entry.volume or entry.volume * trackGain -- 381
			if self.hostNode ~= nil then -- 382
				created:addTo(self.hostNode) -- 383
			end -- 383
			if created:play() then -- 385
				entry.source = created -- 386
			else -- 386
				created:removeFromParent(true) -- 388
			end -- 388
		else -- 388
			local h = safeAudioPlay(entry.path, true) -- 391
			if h > 0 then -- 392
				entry.handler = h -- 393
			end -- 393
		end -- 393
	end -- 393
end -- 367
function AudioDirector.prototype.setWorldPlaySpeed(self, speed) -- 400
	local next = math.max( -- 401
		0.25, -- 401
		math.min(2, speed) -- 401
	) -- 401
	local wantMuffle = next < 0.85 -- 402
	if wantMuffle ~= self.bgmMuffled then -- 403
		self.bgmMuffled = wantMuffle -- 404
		safeSetLowpass(self.bgmBus, wantMuffle, 950, wantMuffle and 0.18 or 0.24) -- 405
	end -- 405
	if math.abs(next - self.worldPlaySpeed) < 0.001 then -- 407
		return -- 408
	end -- 408
	self.worldPlaySpeed = next -- 410
	local worldTracks = {"wind", "water", "ambience", "sfx"} -- 411
	local i = 0 -- 412
	do -- 412
		i = 0 -- 413
		while i < #worldTracks do -- 413
			local bus = self.buses[worldTracks[i + 1]] -- 414
			if bus ~= nil then -- 415
				bus.playSpeed = next -- 416
			end -- 416
			i = i + 1 -- 413
		end -- 413
	end -- 413
end -- 400
function AudioDirector.prototype.setSpaceMuffled(self, muffled) -- 422
	if self.spaceMuffled == muffled then -- 423
		return -- 424
	end -- 424
	self.spaceMuffled = muffled -- 426
	safeSetLowpass(self.buses.wind, muffled, 1100, 0.25) -- 427
	safeSetLowpass(self.buses.ambience, muffled, 1450, 0.25) -- 428
end -- 422
function AudioDirector.prototype.effectiveTrackGain(self, track) -- 431
	if self.trackMuted[track] then -- 432
		return 0 -- 433
	end -- 433
	local userCat = track == "voice" and self.userVoiceVol or self.userSfxVol -- 435
	return clamp01(self.trackVolumes[track] * self.userMasterVol * userCat) -- 436
end -- 431
function AudioDirector.prototype.effectiveBgmGain(self) -- 439
	if self.bgmMuted then -- 440
		return 0 -- 441
	end -- 441
	return clamp01(self.bgmVolume * self.bgmDuckGain * self.userMasterVol * self.userBgmVol) -- 443
end -- 439
function AudioDirector.prototype.syncBusGain(self, track) -- 446
	local bus = self.buses[track] -- 447
	local gain = self:effectiveTrackGain(track) -- 448
	if bus ~= nil then -- 449
		bus.volume = gain -- 450
	end -- 450
	if bus == nil then -- 453
		for id in pairs(self.activeLoops) do -- 454
			local e = self.activeLoops[id] -- 455
			if e.track == track and e.source ~= nil then -- 456
				e.source.volume = e.volume * gain -- 457
			end -- 457
		end -- 457
		for id in pairs(self.sceneAmbSlots) do -- 460
			local e = self.sceneAmbSlots[id] -- 461
			if e.track == track and e.source ~= nil then -- 462
				e.source.volume = e.volume * gain -- 463
			end -- 463
		end -- 463
		if self.menuAmbSlot ~= nil and self.menuAmbSlot.track == track and self.menuAmbSlot.source ~= nil then -- 466
			self.menuAmbSlot.source.volume = self.menuAmbSlot.volume * gain -- 467
		end -- 467
	end -- 467
end -- 446
function AudioDirector.prototype.syncBgmBusGain(self) -- 472
	local gain = self:effectiveBgmGain() -- 473
	if self.bgmBus ~= nil then -- 474
		self.bgmBus.volume = gain -- 475
	end -- 475
	if self.bgmCurrent ~= nil then -- 477
		self:applyBgmSlotGain(self.bgmCurrent) -- 478
	end -- 478
	if self.bgmFading ~= nil then -- 480
		self:applyBgmSlotGain(self.bgmFading) -- 481
	end -- 481
end -- 472
function AudioDirector.prototype.syncAllBusGains(self) -- 485
	local i = 0 -- 486
	do -- 486
		i = 0 -- 487
		while i < #ALL_TRACKS do -- 487
			self:syncBusGain(ALL_TRACKS[i + 1]) -- 488
			i = i + 1 -- 487
		end -- 487
	end -- 487
	self:syncBgmBusGain() -- 490
end -- 485
function AudioDirector.prototype.applyBgmSlotGain(self, slot) -- 493
	if slot.source == nil then -- 494
		return -- 495
	end -- 495
	local cueVol = clamp01(slot.baseVolume * slot.currentFade) -- 497
	slot.source.volume = self.bgmBus ~= nil and cueVol or cueVol * self:effectiveBgmGain() -- 498
end -- 493
function AudioDirector.prototype.startBgmSlotSource(self, slot) -- 501
	if slot.path == "" or not Content:exist(slot.path) then -- 502
		return false -- 503
	end -- 503
	local src = safeCreateSource(slot.path, false, self.bgmBus) -- 505
	if src ~= nil then -- 506
		src.looping = slot.looping -- 507
		if slot.looping and slot.loopPoint > 0.01 then -- 508
			do -- 508
				pcall(function() -- 508
					src:setLoopPoint(slot.loopPoint) -- 510
				end) -- 510
			end -- 510
		end -- 510
		do -- 510
			pcall(function() -- 510
				src:setProtected(true) -- 516
			end) -- 516
		end -- 516
		slot.source = src -- 520
		self:applyBgmSlotGain(slot) -- 521
		if self.hostNode ~= nil then -- 522
			src:addTo(self.hostNode) -- 523
		end -- 523
		local ok = src:play() -- 525
		if ok then -- 526
			return true -- 527
		end -- 527
		src:removeFromParent(true) -- 529
		slot.source = nil -- 530
	end -- 530
	local h = safeAudioPlay(slot.path, slot.looping) -- 532
	if h > 0 then -- 533
		slot.handler = h -- 534
		return true -- 535
	end -- 535
	return false -- 537
end -- 501
function AudioDirector.prototype.disposeBgmSlot(self, slot, fadeSec) -- 540
	if fadeSec == nil then -- 540
		fadeSec = 0 -- 540
	end -- 540
	if slot == nil then -- 541
		return -- 542
	end -- 542
	if slot.source ~= nil then -- 544
		do -- 544
			pcall(function() -- 544
				slot.source:stop(fadeSec) -- 546
			end) -- 546
		end -- 546
		slot.source:removeFromParent(true) -- 550
		slot.source = nil -- 551
	end -- 551
	if slot.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 553
		Audio:stop(slot.handler) -- 554
		slot.handler = nil -- 555
	end -- 555
end -- 540
function AudioDirector.prototype.playBgm(self, id, path, opts) -- 564
	local vol = clamp01(opts and opts.volume or 0.85) -- 565
	local fadeIn = math.max(0, opts and opts.fadeIn or 1.4) -- 566
	local ____temp_6 = opts and opts.looping -- 567
	if ____temp_6 == nil then -- 567
		____temp_6 = true -- 567
	end -- 567
	local looping = ____temp_6 -- 567
	local loopPoint = math.max(0, opts and opts.loopPoint or 0) -- 568
	local restart = (opts and opts.restart) == true -- 569
	if not restart and self.bgmCurrent ~= nil and self.bgmCurrent.id == id and self.bgmCurrent.path == path then -- 571
		self.bgmCurrent.baseVolume = vol -- 572
		self:applyBgmSlotGain(self.bgmCurrent) -- 573
		return false -- 574
	end -- 574
	if self.bgmFading ~= nil then -- 578
		self:disposeBgmSlot(self.bgmFading, 0) -- 579
		self.bgmFading = nil -- 580
	end -- 580
	if self.bgmCurrent ~= nil then -- 582
		if fadeIn > 0.05 then -- 583
			self.bgmFading = self.bgmCurrent -- 584
		else -- 584
			self:disposeBgmSlot(self.bgmCurrent, opts and opts.fadeOut or 0) -- 586
		end -- 586
		self.bgmCurrent = nil -- 588
	end -- 588
	local nextSlot = { -- 591
		id = id, -- 592
		path = path, -- 593
		baseVolume = vol, -- 594
		currentFade = fadeIn > 0.05 and 0 or 1, -- 595
		looping = looping, -- 596
		loopPoint = loopPoint, -- 597
		source = nil, -- 598
		handler = nil -- 599
	} -- 599
	local playedBackend = self:startBgmSlotSource(nextSlot) -- 601
	self.bgmCurrent = nextSlot -- 602
	self.bgmFadeDuration = fadeIn -- 603
	self.bgmFadeTimer = 0 -- 604
	local ____self_bgmLog_13 = self.bgmLog -- 606
	____self_bgmLog_13[#____self_bgmLog_13 + 1] = { -- 606
		id = id, -- 606
		path = path, -- 606
		looping = looping, -- 606
		loopPoint = loopPoint, -- 606
		playedBackend = playedBackend -- 606
	} -- 606
	if #self.bgmLog > MAX_BGM_LOG then -- 607
		table.remove(self.bgmLog, 1) -- 608
	end -- 608
	return true -- 610
end -- 564
function AudioDirector.prototype.stopBgm(self, fadeSec) -- 613
	if fadeSec == nil then -- 613
		fadeSec = 1 -- 613
	end -- 613
	if self.bgmFading ~= nil then -- 614
		self:disposeBgmSlot(self.bgmFading, 0) -- 615
		self.bgmFading = nil -- 616
	end -- 616
	if self.bgmCurrent == nil then -- 618
		return -- 619
	end -- 619
	if fadeSec > 0.05 then -- 621
		self.bgmFading = self.bgmCurrent -- 622
		self.bgmCurrent = nil -- 623
		self.bgmFadeDuration = fadeSec -- 624
		self.bgmFadeTimer = 0 -- 625
	else -- 625
		self:disposeBgmSlot(self.bgmCurrent, 0) -- 627
		self.bgmCurrent = nil -- 628
		self.bgmFadeDuration = 0 -- 629
		self.bgmFadeTimer = 0 -- 630
	end -- 630
end -- 613
function AudioDirector.prototype.setBgmManualDuck(self, gain) -- 635
	self.bgmManualDuck = clamp01(gain) -- 636
end -- 635
function AudioDirector.prototype.triggerVoiceDuck(self, holdSec) -- 640
	if holdSec == nil then -- 640
		holdSec = 1.6 -- 640
	end -- 640
	if holdSec > self.bgmVoiceDuckHold then -- 641
		self.bgmVoiceDuckHold = holdSec -- 642
	end -- 642
end -- 640
function AudioDirector.prototype.getCurrentBgmId(self) -- 646
	return self.bgmCurrent ~= nil and self.bgmCurrent.id or "" -- 647
end -- 646
function AudioDirector.prototype.getBgmLog(self) -- 650
	return self.bgmLog -- 651
end -- 650
function AudioDirector.prototype.update(self, dt) -- 655
	local safeDt = math.min( -- 656
		0.1, -- 656
		math.max(0, dt) -- 656
	) -- 656
	self.clockSec = self.clockSec + safeDt -- 657
	if self.paused then -- 658
		return -- 659
	end -- 659
	if self.bgmFadeDuration > 0.01 and (self.bgmCurrent ~= nil or self.bgmFading ~= nil) then -- 663
		self.bgmFadeTimer = math.min(self.bgmFadeDuration, self.bgmFadeTimer + safeDt) -- 664
		local u = clamp01(self.bgmFadeTimer / self.bgmFadeDuration) -- 665
		local inGain = math.sin(u * math.pi * 0.5) -- 666
		local outGain = math.cos(u * math.pi * 0.5) -- 667
		if self.bgmCurrent ~= nil then -- 668
			self.bgmCurrent.currentFade = inGain -- 669
			self:applyBgmSlotGain(self.bgmCurrent) -- 670
		end -- 670
		if self.bgmFading ~= nil then -- 672
			self.bgmFading.currentFade = outGain -- 673
			self:applyBgmSlotGain(self.bgmFading) -- 674
			if u >= 0.999 then -- 675
				self:disposeBgmSlot(self.bgmFading, 0) -- 676
				self.bgmFading = nil -- 677
			end -- 677
		end -- 677
		if u >= 0.999 then -- 680
			self.bgmFadeDuration = 0 -- 681
		end -- 681
	end -- 681
	if self.bgmVoiceDuckHold > 0 then -- 686
		self.bgmVoiceDuckHold = math.max(0, self.bgmVoiceDuckHold - safeDt) -- 687
	end -- 687
	local voiceDuck = self.bgmVoiceDuckHold > 0 and 0.48 or 1 -- 689
	self.bgmTargetDuck = math.min(voiceDuck, self.bgmManualDuck) -- 690
	if math.abs(self.bgmTargetDuck - self.bgmDuckGain) > 0.002 then -- 691
		local speed = self.bgmTargetDuck < self.bgmDuckGain and 7.5 or 2.2 -- 692
		self.bgmDuckGain = self.bgmDuckGain + (self.bgmTargetDuck - self.bgmDuckGain) * math.min(1, safeDt * speed) -- 693
		self:syncBgmBusGain() -- 694
	end -- 694
end -- 655
function AudioDirector.prototype.playUi(self, cueId, path, volume, cooldownSec) -- 701
	if volume == nil then -- 701
		volume = 0.72 -- 701
	end -- 701
	if cooldownSec == nil then -- 701
		cooldownSec = 0.045 -- 701
	end -- 701
	local prevAt = self.uiCooldowns[cueId] or -99 -- 702
	if self.clockSec - prevAt < cooldownSec then -- 703
		return false -- 704
	end -- 704
	self.uiCooldowns[cueId] = self.clockSec -- 706
	return self:playFireAndForget( -- 707
		"sfx", -- 707
		path, -- 707
		volume, -- 707
		0, -- 707
		false -- 707
	) -- 707
end -- 701
function AudioDirector.prototype.playFoley(self, cueId, path, volume, pan, cooldownMs) -- 713
	if volume == nil then -- 716
		volume = 0.65 -- 716
	end -- 716
	if pan == nil then -- 717
		pan = 0 -- 717
	end -- 717
	if cooldownMs == nil then -- 718
		cooldownMs = 60 -- 718
	end -- 718
	if self.paused then -- 720
		return false -- 721
	end -- 721
	local prevAt = self.foleyCooldowns[cueId] or -99 -- 723
	if (self.clockSec - prevAt) * 1000 < cooldownMs then -- 724
		return false -- 725
	end -- 725
	self.foleyCooldowns[cueId] = self.clockSec -- 727
	self.jitterSeq = (self.jitterSeq + 1) % 7 -- 728
	local jitter = 0.94 + self.jitterSeq * 0.02 -- 729
	return self:playFireAndForget( -- 730
		"sfx", -- 730
		path, -- 730
		clamp01(volume * jitter), -- 730
		pan, -- 730
		false -- 730
	) -- 730
end -- 713
function AudioDirector.prototype.playDialogueCue(self, speaker, worldX, urgent) -- 738
	if urgent == nil then -- 738
		urgent = false -- 738
	end -- 738
	if self.paused then -- 739
		return false -- 740
	end -- 740
	local cueKey = "dlg:" .. (speaker ~= "" and speaker or "narrator") -- 742
	local prevAt = self.foleyCooldowns[cueKey] or -99 -- 743
	if (self.clockSec - prevAt) * 1000 < 140 then -- 744
		return false -- 745
	end -- 745
	self.foleyCooldowns[cueKey] = self.clockSec -- 747
	local path = "assets/audio/ui/menu_hover.wav" -- 748
	local vol = 0.44 -- 749
	if speaker == "zhoushu" then -- 750
		path = "assets/audio/ui/menu_confirm.wav" -- 751
		vol = urgent and 0.46 or 0.34 -- 752
	elseif speaker == "xiaoman" then -- 753
		path = "assets/audio/ui/menu_hover.wav" -- 754
		vol = urgent and 0.56 or 0.46 -- 755
	elseif speaker == "raider" then -- 756
		path = "assets/audio/ui/setting_toggle.wav" -- 757
		vol = 0.48 -- 758
	elseif speaker == "guard" or speaker == "father" or speaker == "scavenger" then -- 759
		path = "assets/audio/ui/menu_back.wav" -- 760
		vol = 0.42 -- 761
	elseif speaker == "mother" then -- 762
		path = "assets/audio/ui/menu_hover.wav" -- 763
		vol = urgent and 0.52 or 0.42 -- 764
	else -- 764
		path = "assets/audio/ui/menu_hover.wav" -- 766
		vol = 0.32 -- 767
	end -- 767
	local pan = worldX ~= nil and worldX >= 0 and self:panForWorldX(worldX) * 0.65 or 0 -- 769
	self.dialogueCueCount = self.dialogueCueCount + 1 -- 770
	self.lastDialogueCueSpeaker = speaker -- 771
	return self:playFireAndForget( -- 772
		"voice", -- 772
		path, -- 772
		vol, -- 772
		pan, -- 772
		false -- 772
	) -- 772
end -- 738
function AudioDirector.prototype.getDialogueCueStats(self) -- 775
	return {count = self.dialogueCueCount, lastSpeaker = self.lastDialogueCueSpeaker} -- 776
end -- 775
function AudioDirector.prototype.playFireAndForget(self, track, path, volume, pan, isProtected) -- 779
	if path == "" or not Content:exist(path) then -- 786
		return false -- 787
	end -- 787
	self:pruneStoppedSources() -- 789
	local cueVol = clamp01(volume) -- 790
	local bus = self.buses[track] -- 791
	local src = safeCreateSource(path, false, bus) -- 792
	if src ~= nil then -- 793
		src.volume = bus ~= nil and cueVol or cueVol * self:effectiveTrackGain(track) -- 794
		src.looping = false -- 795
		if math.abs(pan) > 0.01 then -- 796
			src.pan = clampPan(pan) -- 797
		end -- 797
		if isProtected then -- 799
			do -- 799
				pcall(function() -- 799
					src:setProtected(true) -- 801
				end) -- 801
			end -- 801
		end -- 801
		if self.hostNode ~= nil then -- 806
			src:addTo(self.hostNode) -- 807
		end -- 807
		if src:play() then -- 809
			local ____self_activeSources_14 = self.activeSources -- 810
			____self_activeSources_14[#____self_activeSources_14 + 1] = src -- 810
			return true -- 811
		end -- 811
		src:removeFromParent(true) -- 813
		return false -- 814
	end -- 814
	local h = safeAudioPlay(path, false) -- 816
	if h > 0 then -- 817
		local ____self_activeHandlers_15 = self.activeHandlers -- 818
		____self_activeHandlers_15[#____self_activeHandlers_15 + 1] = h -- 818
		return true -- 819
	end -- 819
	return false -- 821
end -- 779
function AudioDirector.prototype.setSceneAmbience(self, slotId, track, path, volume) -- 827
	local prev = self.sceneAmbSlots[slotId] -- 828
	local clampedVol = clamp01(volume) -- 829
	local bus = self.buses[track] -- 830
	local trackGain = self:effectiveTrackGain(track) -- 831
	if prev ~= nil and prev.path == path and prev.track == track then -- 832
		prev.volume = clampedVol -- 833
		if prev.source ~= nil then -- 834
			prev.source.volume = bus ~= nil and clampedVol or clampedVol * trackGain -- 835
		end -- 835
		return -- 837
	end -- 837
	if prev ~= nil then -- 839
		self:stopSceneAmbience(slotId, 0.25) -- 840
	end -- 840
	local source -- 842
	local handler -- 843
	if path ~= "" and Content:exist(path) then -- 844
		local created = safeCreateSource(path, false, bus) -- 845
		if created ~= nil then -- 846
			created.looping = true -- 847
			created.volume = bus ~= nil and clampedVol or clampedVol * trackGain -- 848
			if self.hostNode ~= nil then -- 849
				created:addTo(self.hostNode) -- 850
			end -- 850
			if created:play() then -- 852
				source = created -- 853
			else -- 853
				created:removeFromParent(true) -- 855
			end -- 855
		else -- 855
			local h = safeAudioPlay(path, true) -- 858
			if h > 0 then -- 859
				handler = h -- 860
			end -- 860
		end -- 860
	end -- 860
	self.sceneAmbSlots[slotId] = { -- 864
		track = track, -- 864
		path = path, -- 864
		volume = clampedVol, -- 864
		source = source, -- 864
		handler = handler -- 864
	} -- 864
end -- 827
function AudioDirector.prototype.stopSceneAmbience(self, slotId, fadeTime) -- 867
	if fadeTime == nil then -- 867
		fadeTime = 0.2 -- 867
	end -- 867
	local entry = self.sceneAmbSlots[slotId] -- 868
	if entry == nil then -- 869
		return -- 870
	end -- 870
	if entry.source ~= nil then -- 872
		entry.source:stop(fadeTime) -- 873
		entry.source:removeFromParent(true) -- 874
	end -- 874
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 876
		Audio:stop(entry.handler) -- 877
	end -- 877
	__TS__Delete(self.sceneAmbSlots, slotId) -- 879
end -- 867
function AudioDirector.prototype.setMenuAmbience(self, path, volume) -- 883
	local clampedVol = clamp01(volume) -- 884
	local bus = self.buses.ambience -- 885
	local trackGain = self:effectiveTrackGain("ambience") -- 886
	if self.menuAmbSlot ~= nil and self.menuAmbSlot.path == path then -- 887
		self.menuAmbSlot.volume = clampedVol -- 888
		if self.menuAmbSlot.source ~= nil then -- 889
			self.menuAmbSlot.source.volume = bus ~= nil and clampedVol or clampedVol * trackGain -- 890
		end -- 890
		return -- 892
	end -- 892
	self:stopMenuAmbience(0.2) -- 894
	local source -- 895
	local handler -- 896
	if path ~= "" and Content:exist(path) then -- 897
		local created = safeCreateSource(path, false, bus) -- 898
		if created ~= nil then -- 899
			created.looping = true -- 900
			created.volume = bus ~= nil and clampedVol or clampedVol * trackGain -- 901
			if self.hostNode ~= nil then -- 902
				created:addTo(self.hostNode) -- 903
			end -- 903
			if created:play() then -- 905
				source = created -- 906
			else -- 906
				created:removeFromParent(true) -- 908
			end -- 908
		else -- 908
			local h = safeAudioPlay(path, true) -- 911
			if h > 0 then -- 912
				handler = h -- 913
			end -- 913
		end -- 913
	end -- 913
	self.menuAmbSlot = { -- 917
		track = "ambience", -- 917
		path = path, -- 917
		volume = clampedVol, -- 917
		source = source, -- 917
		handler = handler -- 917
	} -- 917
end -- 883
function AudioDirector.prototype.stopMenuAmbience(self, fadeTime) -- 920
	if fadeTime == nil then -- 920
		fadeTime = 0.25 -- 920
	end -- 920
	local entry = self.menuAmbSlot -- 921
	if entry == nil then -- 922
		return -- 923
	end -- 923
	if entry.source ~= nil then -- 925
		entry.source:stop(fadeTime) -- 926
		entry.source:removeFromParent(true) -- 927
	end -- 927
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 929
		Audio:stop(entry.handler) -- 930
	end -- 930
	self.menuAmbSlot = nil -- 932
end -- 920
function AudioDirector.prototype.playOnce(self, dedupeKey, track, path, volume, cueId, tick, seq, opts) -- 941
	if volume == nil then -- 945
		volume = 1 -- 945
	end -- 945
	if cueId == nil then -- 946
		cueId = "" -- 946
	end -- 946
	if tick == nil then -- 947
		tick = 0 -- 947
	end -- 947
	if seq == nil then -- 948
		seq = -1 -- 948
	end -- 948
	if dedupeKey ~= "" and self.dedupeSet[dedupeKey] == true then -- 951
		return false -- 952
	end -- 952
	if dedupeKey ~= "" then -- 954
		self.dedupeSet[dedupeKey] = true -- 955
	end -- 955
	local cueVol = clamp01(volume) -- 958
	local trackGain = self:effectiveTrackGain(track) -- 959
	local effectiveVol = cueVol * trackGain -- 960
	local playedBackend = false -- 961
	if track == "voice" then -- 963
		self:triggerVoiceDuck(1.8) -- 964
	end -- 964
	if path ~= "" and Content:exist(path) then -- 967
		self:pruneStoppedSources() -- 968
		local bus = self.buses[track] -- 969
		local src = safeCreateSource(path, false, bus) -- 970
		if src ~= nil then -- 971
			src.volume = bus ~= nil and cueVol or effectiveVol -- 972
			src.looping = false -- 973
			if (opts and opts.pan) ~= nil and math.abs(opts.pan) > 0.01 then -- 974
				src.pan = clampPan(opts.pan) -- 975
			end -- 975
			if track == "voice" or (opts and opts.protected) == true then -- 977
				do -- 977
					pcall(function() -- 977
						src:setProtected(true) -- 979
					end) -- 979
				end -- 979
			end -- 979
			if self.hostNode ~= nil then -- 984
				src:addTo(self.hostNode) -- 985
			end -- 985
			playedBackend = src:play() -- 987
			if playedBackend then -- 988
				local ____self_activeSources_20 = self.activeSources -- 989
				____self_activeSources_20[#____self_activeSources_20 + 1] = src -- 989
			else -- 989
				src:removeFromParent(true) -- 991
			end -- 991
		else -- 991
			local handler = safeAudioPlay(path, false) -- 994
			if handler > 0 then -- 995
				local ____self_activeHandlers_21 = self.activeHandlers -- 996
				____self_activeHandlers_21[#____self_activeHandlers_21 + 1] = handler -- 996
				playedBackend = true -- 997
			end -- 997
		end -- 997
	end -- 997
	self:recordLog({ -- 1002
		tick = tick, -- 1003
		seq = seq, -- 1004
		track = track, -- 1005
		cueId = cueId ~= "" and cueId or (dedupeKey ~= "" and dedupeKey or path), -- 1006
		dedupeKey = dedupeKey, -- 1007
		path = path, -- 1008
		volume = clamp01(volume), -- 1009
		looped = false, -- 1010
		playedBackend = playedBackend -- 1011
	}) -- 1011
	return true -- 1013
end -- 941
function AudioDirector.prototype.playLoop(self, loopId, track, path, volume, tick) -- 1017
	if volume == nil then -- 1021
		volume = 1 -- 1021
	end -- 1021
	if tick == nil then -- 1022
		tick = 0 -- 1022
	end -- 1022
	local prev = self.activeLoops[loopId] -- 1024
	local clampedVol = clamp01(volume) -- 1025
	local bus = self.buses[track] -- 1026
	local trackGain = self:effectiveTrackGain(track) -- 1027
	if prev ~= nil and prev.path == path and prev.track == track then -- 1028
		prev.volume = clampedVol -- 1029
		if prev.source ~= nil then -- 1030
			prev.source.volume = bus ~= nil and clampedVol or clampedVol * trackGain -- 1031
		end -- 1031
		return false -- 1033
	end -- 1033
	if prev ~= nil then -- 1035
		self:stopLoop(loopId, 0) -- 1036
	end -- 1036
	local source -- 1039
	local handler -- 1040
	local playedBackend = false -- 1041
	if path ~= "" and Content:exist(path) then -- 1042
		local created = safeCreateSource(path, false, bus) -- 1043
		if created ~= nil then -- 1044
			created.looping = true -- 1045
			created.volume = bus ~= nil and clampedVol or clampedVol * trackGain -- 1046
			if self.hostNode ~= nil then -- 1047
				created:addTo(self.hostNode) -- 1048
			end -- 1048
			playedBackend = created:play() -- 1050
			if playedBackend then -- 1051
				source = created -- 1052
			else -- 1052
				created:removeFromParent(true) -- 1054
			end -- 1054
		end -- 1054
		if not playedBackend then -- 1057
			local h = safeAudioPlay(path, true) -- 1058
			if h > 0 then -- 1059
				handler = h -- 1060
				playedBackend = true -- 1061
			end -- 1061
		end -- 1061
	end -- 1061
	self.activeLoops[loopId] = { -- 1066
		track = track, -- 1067
		path = path, -- 1068
		volume = clampedVol, -- 1069
		source = source, -- 1070
		handler = handler -- 1071
	} -- 1071
	self:recordLog({ -- 1073
		tick = tick, -- 1074
		seq = -1, -- 1075
		track = track, -- 1076
		cueId = "loop:" .. loopId, -- 1077
		dedupeKey = "loop:" .. loopId, -- 1078
		path = path, -- 1079
		volume = clampedVol, -- 1080
		looped = true, -- 1081
		playedBackend = playedBackend -- 1082
	}) -- 1082
	return true -- 1084
end -- 1017
function AudioDirector.prototype.stopLoop(self, loopId, fadeTime) -- 1087
	if fadeTime == nil then -- 1087
		fadeTime = 0 -- 1087
	end -- 1087
	local entry = self.activeLoops[loopId] -- 1088
	if entry == nil then -- 1089
		return -- 1090
	end -- 1090
	if entry.source ~= nil then -- 1092
		entry.source:stop(fadeTime) -- 1093
		entry.source:removeFromParent(true) -- 1094
	end -- 1094
	if entry.handler ~= nil and type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1096
		Audio:stop(entry.handler) -- 1097
	end -- 1097
	__TS__Delete(self.activeLoops, loopId) -- 1099
end -- 1087
function AudioDirector.prototype.setPaused(self, paused) -- 1103
	if self.paused == paused then -- 1104
		return -- 1105
	end -- 1105
	self.paused = paused -- 1107
	if type(Audio) ~= "nil" and type(Audio.setPauseAllCurrent) == "function" then -- 1108
		do -- 1108
			pcall(function() -- 1108
				Audio:setPauseAllCurrent(paused) -- 1110
			end) -- 1110
		end -- 1110
	end -- 1110
end -- 1103
function AudioDirector.prototype.stopRoomTransient(self) -- 1118
	local i = 0 -- 1119
	do -- 1119
		i = 0 -- 1120
		while i < #self.activeSources do -- 1120
			local src = self.activeSources[i + 1] -- 1121
			if src.playing then -- 1122
				src:stop(0) -- 1123
			end -- 1123
			src:removeFromParent(true) -- 1125
			i = i + 1 -- 1120
		end -- 1120
	end -- 1120
	self.activeSources = {} -- 1127
	if type(Audio) ~= "nil" and type(Audio.stop) == "function" then -- 1129
		do -- 1129
			i = 0 -- 1130
			while i < #self.activeHandlers do -- 1130
				Audio:stop(self.activeHandlers[i + 1]) -- 1131
				i = i + 1 -- 1130
			end -- 1130
		end -- 1130
	end -- 1130
	self.activeHandlers = {} -- 1134
	local loopIds = {} -- 1136
	for id in pairs(self.activeLoops) do -- 1137
		loopIds[#loopIds + 1] = id -- 1138
	end -- 1138
	do -- 1138
		i = 0 -- 1140
		while i < #loopIds do -- 1140
			self:stopLoop(loopIds[i + 1], 0) -- 1141
			i = i + 1 -- 1140
		end -- 1140
	end -- 1140
	local ambIds = {} -- 1144
	for id in pairs(self.sceneAmbSlots) do -- 1145
		ambIds[#ambIds + 1] = id -- 1146
	end -- 1146
	do -- 1146
		i = 0 -- 1148
		while i < #ambIds do -- 1148
			self:stopSceneAmbience(ambIds[i + 1], 0) -- 1149
			i = i + 1 -- 1148
		end -- 1148
	end -- 1148
	self.dedupeSet = {} -- 1152
	if self.paused then -- 1153
		self:setPaused(false) -- 1154
	end -- 1154
	self:setWorldPlaySpeed(1) -- 1156
	self:setSpaceMuffled(false) -- 1157
	self.bgmManualDuck = 1 -- 1158
	self.bgmVoiceDuckHold = 0 -- 1159
end -- 1118
function AudioDirector.prototype.ingestEvents(self, ev, p) -- 1167
	if self.paused or #ev.rawEvents == 0 then -- 1168
		return -- 1169
	end -- 1169
	local i = 0 -- 1171
	do -- 1171
		i = 0 -- 1172
		while i < #ev.rawEvents do -- 1172
			self:dispatchSingleEvent(ev.rawEvents[i + 1], ev.roomSessionId, ev.checkpoint, p) -- 1173
			i = i + 1 -- 1172
		end -- 1172
	end -- 1172
end -- 1167
function AudioDirector.prototype.panFromData(self, e, fallbackX) -- 1177
	local x = type(e.data.x) == "number" and e.data.x or (type(e.data.enemyX) == "number" and e.data.enemyX or (type(e.data.impactX) == "number" and e.data.impactX or fallbackX)) -- 1178
	return x ~= nil and x >= 0 and self:panForWorldX(x) or 0 -- 1183
end -- 1177
function AudioDirector.prototype.dispatchSingleEvent(self, e, roomSessionId, checkpoint, p) -- 1186
	local key = (((((((("r" .. tostring(roomSessionId)) .. ":cp") .. tostring(checkpoint)) .. ":t") .. tostring(e.tick)) .. ":s") .. tostring(e.seq)) .. ":") .. e.name -- 1192
	local name = e.name -- 1193
	if name == "knock" then -- 1195
		local roomTag = type(e.data.room) == "string" and e.data.room or p.room.key -- 1196
		local countNum = type(e.data.count) == "number" and e.data.count or 1 -- 1197
		local vol = countNum >= 2 and 0.94 or 0.86 -- 1198
		self:playOnce( -- 1199
			key, -- 1200
			"sfx", -- 1201
			"assets/audio/sfx/knock.wav", -- 1202
			vol, -- 1203
			(("knock:" .. roomTag) .. ":") .. tostring(countNum), -- 1204
			e.tick, -- 1205
			e.seq, -- 1206
			{pan = self:panFromData(e, p.player.x)} -- 1207
		) -- 1207
		return -- 1209
	end -- 1209
	if name == "shotResolved" then -- 1211
		local hit = e.data.hit == true -- 1212
		local weapon = p.equippedWeapon -- 1213
		local shotPath = "assets/audio/combat/shot.wav" -- 1214
		if weapon == "guide_lantern_gun" then -- 1215
			shotPath = resolveExisting("assets/audio/combat/shot_lantern_gun.wav", shotPath) -- 1216
		elseif weapon == "echo_gun" then -- 1217
			shotPath = resolveExisting("assets/audio/combat/shot_echo_gun.wav", shotPath) -- 1218
		elseif isArtifactWeaponId(weapon) then -- 1219
			shotPath = resolveExisting("assets/audio/combat/shot_time_shuttler.wav", shotPath) -- 1220
		end -- 1220
		self:playOnce( -- 1222
			key, -- 1223
			"sfx", -- 1224
			shotPath, -- 1225
			0.86, -- 1226
			hit and "shot:hit" or "shot:fire", -- 1227
			e.tick, -- 1228
			e.seq, -- 1229
			{pan = self:panForWorldX(p.player.x) * 0.4} -- 1230
		) -- 1230
		if hit then -- 1232
			local enemyPan = self:panFromData(e) -- 1233
			if e.data.shield == true then -- 1234
				local shieldPath = resolveExisting("assets/audio/combat/cover_block_shield.wav", "assets/audio/combat/cover_block.wav") -- 1235
				self:playOnce( -- 1236
					key .. ":shield", -- 1236
					"sfx", -- 1236
					shieldPath, -- 1236
					0.84, -- 1236
					"cover:shield", -- 1236
					e.tick, -- 1236
					e.seq, -- 1236
					{pan = enemyPan} -- 1236
				) -- 1236
			else -- 1236
				local downPath = "assets/audio/combat/enemy_down.wav" -- 1238
				if Content:exist(downPath) then -- 1239
					self:playOnce( -- 1240
						key .. ":down", -- 1240
						"sfx", -- 1240
						downPath, -- 1240
						0.78, -- 1240
						"combat:enemy_down", -- 1240
						e.tick, -- 1240
						e.seq, -- 1240
						{pan = enemyPan} -- 1240
					) -- 1240
				end -- 1240
			end -- 1240
		end -- 1240
		return -- 1244
	end -- 1244
	if name == "trialShot" then -- 1246
		self:playOnce( -- 1247
			key, -- 1247
			"sfx", -- 1247
			"assets/audio/combat/shot.wav", -- 1247
			0.85, -- 1247
			"trial:shot", -- 1247
			e.tick, -- 1247
			e.seq -- 1247
		) -- 1247
		return -- 1248
	end -- 1248
	if name == "coverBlocked" then -- 1250
		local ent = type(e.data.entity) == "string" and e.data.entity or "" -- 1251
		local blockPath = "assets/audio/combat/cover_block.wav" -- 1252
		if (string.find(ent, "盾", nil, true) or 0) - 1 >= 0 then -- 1253
			blockPath = resolveExisting("assets/audio/combat/cover_block_shield.wav", blockPath) -- 1254
		elseif (string.find(ent, "木", nil, true) or 0) - 1 >= 0 or (string.find(ent, "柜", nil, true) or 0) - 1 >= 0 or (string.find(ent, "帘", nil, true) or 0) - 1 >= 0 or (string.find(ent, "板", nil, true) or 0) - 1 >= 0 then -- 1255
			blockPath = resolveExisting("assets/audio/combat/cover_block_wood.wav", blockPath) -- 1256
		elseif ent ~= "" then -- 1257
			blockPath = resolveExisting("assets/audio/combat/cover_block_stone.wav", blockPath) -- 1258
		end -- 1258
		local pan = self:panFromData(e) -- 1260
		self:playOnce( -- 1261
			key, -- 1261
			"sfx", -- 1261
			blockPath, -- 1261
			0.85, -- 1261
			"cover:blocked", -- 1261
			e.tick, -- 1261
			e.seq, -- 1261
			{pan = pan} -- 1261
		) -- 1261
		if type(e.data.enemyX) == "number" and Content:exist("assets/audio/combat/shot_enemy.wav") then -- 1262
			self:playOnce( -- 1263
				key .. ":eshot", -- 1263
				"sfx", -- 1263
				"assets/audio/combat/shot_enemy.wav", -- 1263
				0.56, -- 1263
				"combat:shot_enemy", -- 1263
				e.tick, -- 1263
				e.seq, -- 1263
				{pan = pan} -- 1263
			) -- 1263
		end -- 1263
		return -- 1265
	end -- 1265
	if name == "actorHit" then -- 1267
		local pan = self:panFromData(e) -- 1268
		self:playOnce( -- 1269
			key, -- 1269
			"sfx", -- 1269
			"assets/audio/combat/actor_hit.wav", -- 1269
			0.9, -- 1269
			"actor:hit", -- 1269
			e.tick, -- 1269
			e.seq, -- 1269
			{pan = pan * 0.4} -- 1269
		) -- 1269
		if type(e.data.enemyX) == "number" and Content:exist("assets/audio/combat/shot_enemy.wav") then -- 1270
			self:playOnce( -- 1271
				key .. ":eshot", -- 1271
				"sfx", -- 1271
				"assets/audio/combat/shot_enemy.wav", -- 1271
				0.62, -- 1271
				"combat:shot_enemy", -- 1271
				e.tick, -- 1271
				e.seq, -- 1271
				{pan = pan} -- 1271
			) -- 1271
		end -- 1271
		return -- 1273
	end -- 1273
	if name == "gateFailed" then -- 1275
		if Content:exist("assets/audio/combat/campaign_failed.wav") then -- 1276
			self:playOnce( -- 1277
				key .. ":fail", -- 1277
				"sfx", -- 1277
				"assets/audio/combat/campaign_failed.wav", -- 1277
				0.86, -- 1277
				"combat:gate_failed", -- 1277
				e.tick, -- 1277
				e.seq -- 1277
			) -- 1277
		end -- 1277
		return -- 1279
	end -- 1279
	if name == "campaignFailed" then -- 1281
		self:playOnce( -- 1282
			key, -- 1282
			"sfx", -- 1282
			resolveExisting("assets/audio/combat/campaign_failed.wav", "assets/audio/combat/actor_hit.wav"), -- 1282
			0.88, -- 1282
			"combat:campaign_failed", -- 1282
			e.tick, -- 1282
			e.seq -- 1282
		) -- 1282
		return -- 1283
	end -- 1283
	if name == "gateRestart" then -- 1285
		self:playOnce( -- 1286
			key, -- 1286
			"sfx", -- 1286
			"assets/audio/combat/gate_winch_start.wav", -- 1286
			0.82, -- 1286
			"gate:winch_restart", -- 1286
			e.tick, -- 1286
			e.seq -- 1286
		) -- 1286
		return -- 1287
	end -- 1287
	if name == "bottleThrown" then -- 1289
		self:playOnce( -- 1290
			key, -- 1290
			"sfx", -- 1290
			"assets/audio/foley/bottle_throw.wav", -- 1290
			0.78, -- 1290
			"bottle:thrown", -- 1290
			e.tick, -- 1290
			e.seq, -- 1290
			{pan = self:panForWorldX(p.player.x)} -- 1290
		) -- 1290
		return -- 1291
	end -- 1291
	if name == "bottleLanded" then -- 1293
		local surface = "brick" -- 1294
		local landX = type(e.data.x) == "number" and e.data.x or p.bottleLandX -- 1295
		if type(e.data.surface) == "string" then -- 1296
			surface = e.data.surface -- 1297
		elseif p.room.key == "village" then -- 1298
			if math.abs(landX - (p.ox + VILLAGE_BASIN_OFFSET_X)) <= VILLAGE_BASIN_HIT_RADIUS then -- 1299
				surface = "iron" -- 1300
			elseif p.room.softX ~= nil and math.abs(landX - p.room.softX) <= VILLAGE_SOFT_HIT_RADIUS then -- 1301
				surface = "soft" -- 1302
			end -- 1302
		end -- 1302
		local path = surface == "iron" and "assets/audio/child/bottle_iron.wav" or (surface == "soft" and "assets/audio/child/bottle_soft.wav" or "assets/audio/child/bottle_brick.wav") -- 1305
		self:playOnce( -- 1308
			key, -- 1308
			"sfx", -- 1308
			path, -- 1308
			0.9, -- 1308
			"bottle:" .. surface, -- 1308
			e.tick, -- 1308
			e.seq, -- 1308
			{pan = self:panForWorldX(landX)} -- 1308
		) -- 1308
		return -- 1309
	end -- 1309
	if name == "cartDocked" then -- 1311
		self:playOnce( -- 1312
			key, -- 1312
			"sfx", -- 1312
			"assets/audio/child/cart_dock.wav", -- 1312
			0.88, -- 1312
			"cart:docked", -- 1312
			e.tick, -- 1312
			e.seq, -- 1312
			{pan = self:panFromData(e, p.cartAxle)} -- 1312
		) -- 1312
		return -- 1313
	end -- 1313
	if name == "fearChanged" then -- 1315
		local fear = type(e.data.fear) == "number" and e.data.fear or 0 -- 1316
		if fear >= 3 then -- 1317
			self:playOnce( -- 1318
				key, -- 1318
				"sfx", -- 1318
				"assets/audio/foley/fear_freeze.wav", -- 1318
				0.84, -- 1318
				"escort:fear_freeze", -- 1318
				e.tick, -- 1318
				e.seq -- 1318
			) -- 1318
		elseif e.data.exposed == true then -- 1319
			self:playOnce( -- 1320
				key, -- 1320
				"sfx", -- 1320
				"assets/audio/foley/fear_gasp.wav", -- 1320
				0.78, -- 1320
				"escort:fear_gasp", -- 1320
				e.tick, -- 1320
				e.seq -- 1320
			) -- 1320
		end -- 1320
		return -- 1322
	end -- 1322
	if name == "pickup" then -- 1324
		local kind = type(e.data.kind) == "string" and e.data.kind or "gear" -- 1325
		local pickPath = "assets/audio/interact/pickup_gear.wav" -- 1326
		if kind == "bell" then -- 1327
			pickPath = "assets/audio/interact/pickup_bell.wav" -- 1328
		elseif kind == "wood" or kind == "scrap" or kind == "wedge" then -- 1329
			pickPath = "assets/audio/interact/pickup_wood.wav" -- 1330
		end -- 1330
		self:playOnce( -- 1332
			key, -- 1332
			"sfx", -- 1332
			pickPath, -- 1332
			0.8, -- 1332
			"interact:pickup:" .. kind, -- 1332
			e.tick, -- 1332
			e.seq, -- 1332
			{pan = self:panFromData(e)} -- 1332
		) -- 1332
		return -- 1333
	end -- 1333
	if name == "pickupRejected" then -- 1335
		self:playOnce( -- 1336
			key, -- 1336
			"sfx", -- 1336
			"assets/audio/interact/pickup_rejected.wav", -- 1336
			0.68, -- 1336
			"interact:pickup_rejected", -- 1336
			e.tick, -- 1336
			e.seq -- 1336
		) -- 1336
		return -- 1337
	end -- 1337
	if name == "craftStart" then -- 1339
		self:playOnce( -- 1340
			key, -- 1340
			"sfx", -- 1340
			"assets/audio/interact/wedge_craft_loop.wav", -- 1340
			0.72, -- 1340
			"craft:start", -- 1340
			e.tick, -- 1340
			e.seq -- 1340
		) -- 1340
		return -- 1341
	end -- 1341
	if name == "craftDone" or name == "benchCraft" then -- 1343
		local recipeTag = type(e.data.recipeId) == "string" and ":" .. e.data.recipeId or (type(e.data.weapon) == "string" and ":" .. e.data.weapon or "") -- 1344
		self:playOnce( -- 1347
			key, -- 1347
			"sfx", -- 1347
			"assets/audio/combat/craft_done.wav", -- 1347
			0.88, -- 1347
			"craft:done" .. recipeTag, -- 1347
			e.tick, -- 1347
			e.seq -- 1347
		) -- 1347
		return -- 1348
	end -- 1348
	if name == "benchOpen" then -- 1350
		self:playOnce( -- 1351
			key, -- 1351
			"sfx", -- 1351
			"assets/audio/interact/bench_open.wav", -- 1351
			0.76, -- 1351
			"bench:open", -- 1351
			e.tick, -- 1351
			e.seq -- 1351
		) -- 1351
		return -- 1352
	end -- 1352
	if name == "benchClose" then -- 1354
		self:playOnce( -- 1355
			key, -- 1355
			"sfx", -- 1355
			"assets/audio/interact/bench_close.wav", -- 1355
			0.7, -- 1355
			"bench:close", -- 1355
			e.tick, -- 1355
			e.seq -- 1355
		) -- 1355
		return -- 1356
	end -- 1356
	if name == "benchEquip" then -- 1358
		self:playOnce( -- 1359
			key, -- 1359
			"sfx", -- 1359
			"assets/audio/interact/bench_equip.wav", -- 1359
			0.8, -- 1359
			"bench:equip", -- 1359
			e.tick, -- 1359
			e.seq -- 1359
		) -- 1359
		return -- 1360
	end -- 1360
	if name == "benchRejected" then -- 1362
		local recipeTag = type(e.data.recipeId) == "string" and ":" .. e.data.recipeId or "" -- 1363
		self:playOnce( -- 1364
			key, -- 1364
			"sfx", -- 1364
			"assets/audio/combat/craft_insufficient.wav", -- 1364
			0.76, -- 1364
			"craft:insufficient" .. recipeTag, -- 1364
			e.tick, -- 1364
			e.seq -- 1364
		) -- 1364
		return -- 1365
	end -- 1365
	if name == "propBroken" then -- 1367
		local phase = type(e.data.phase) == "string" and e.data.phase or "broken" -- 1368
		local propPath = phase == "crack" and "assets/audio/combat/prop_crack.wav" or "assets/audio/combat/prop_break.wav" -- 1369
		self:playOnce( -- 1370
			key, -- 1370
			"sfx", -- 1370
			propPath, -- 1370
			0.84, -- 1370
			"combat:prop_" .. phase, -- 1370
			e.tick, -- 1370
			e.seq, -- 1370
			{pan = self:panFromData(e)} -- 1370
		) -- 1370
		return -- 1371
	end -- 1371
	if name == "interactUsed" then -- 1373
		local kind = type(e.data.kind) == "string" and e.data.kind or "" -- 1374
		local path = "" -- 1375
		if kind == "wedge" then -- 1376
			path = "assets/audio/interact/wedge_place.wav" -- 1376
		elseif kind == "ammo" then -- 1377
			path = "assets/audio/interact/ammo_quickload.wav" -- 1377
		elseif kind == "shield" then -- 1378
			path = "assets/audio/interact/shield_deploy.wav" -- 1378
		elseif kind == "pass" then -- 1379
			path = "assets/audio/interact/pass_signal.wav" -- 1379
		elseif kind == "open_board" then -- 1380
			path = "assets/audio/interact/window_board_drop.wav" -- 1380
		elseif kind == "lower_curtain" then -- 1381
			path = "assets/audio/interact/curtain_lower.wav" -- 1381
		elseif kind == "raise_latch" then -- 1382
			path = "assets/audio/interact/latch_raise.wav" -- 1382
		end -- 1382
		if path ~= "" then -- 1383
			self:playOnce( -- 1384
				key, -- 1384
				"sfx", -- 1384
				path, -- 1384
				0.86, -- 1384
				"interact:" .. kind, -- 1384
				e.tick, -- 1384
				e.seq, -- 1384
				{pan = self:panFromData(e)} -- 1384
			) -- 1384
		end -- 1384
		return -- 1386
	end -- 1386
	if name == "roomChange" then -- 1388
		self:playOnce( -- 1389
			key, -- 1389
			"sfx", -- 1389
			"assets/audio/ui/chapter_banner.wav", -- 1389
			0.62, -- 1389
			"ui:room_change", -- 1389
			e.tick, -- 1389
			e.seq -- 1389
		) -- 1389
		return -- 1390
	end -- 1390
	if name == "objectiveDone" or name == "segmentDone" then -- 1392
		self:playOnce( -- 1393
			key, -- 1393
			"sfx", -- 1393
			"assets/audio/ui/segment_clear.wav", -- 1393
			0.74, -- 1393
			"ui:" .. name, -- 1393
			e.tick, -- 1393
			e.seq -- 1393
		) -- 1393
		return -- 1394
	end -- 1394
	if name == "handHeld" then -- 1396
		self:playOnce( -- 1397
			key, -- 1397
			"sfx", -- 1397
			"assets/audio/gate/reunion_hold.wav", -- 1397
			0.9, -- 1397
			"gate:hand_held", -- 1397
			e.tick, -- 1397
			e.seq -- 1397
		) -- 1397
		return -- 1398
	end -- 1398
	if name == "handRelease" then -- 1400
		self:playOnce( -- 1401
			key, -- 1401
			"sfx", -- 1401
			"assets/audio/gate/reunion_release.wav", -- 1401
			0.7, -- 1401
			"gate:hand_release", -- 1401
			e.tick, -- 1401
			e.seq -- 1401
		) -- 1401
		return -- 1402
	end -- 1402
	if name == "carryStart" then -- 1404
		self:playOnce( -- 1405
			key, -- 1405
			"sfx", -- 1405
			"assets/audio/combat/carry_start.wav", -- 1405
			0.82, -- 1405
			"combat:carry_start", -- 1405
			e.tick, -- 1405
			e.seq -- 1405
		) -- 1405
		return -- 1406
	end -- 1406
	if name == "reloadOpen" then -- 1408
		self:playOnce( -- 1409
			key, -- 1409
			"sfx", -- 1409
			"assets/audio/combat/reload_open.wav", -- 1409
			0.8, -- 1409
			"reload:open", -- 1409
			e.tick, -- 1409
			e.seq -- 1409
		) -- 1409
		return -- 1410
	end -- 1410
	if name == "reloadNode" then -- 1412
		local nodeTag = type(e.data.node) == "number" and "" .. tostring(e.data.node) or "0" -- 1413
		local plen = type(e.data.pathLength) == "number" and math.max( -- 1414
			1, -- 1414
			math.min( -- 1414
				6, -- 1414
				math.floor(e.data.pathLength) -- 1414
			) -- 1414
		) or 1 -- 1414
		local nodePath = resolveExisting( -- 1415
			("assets/audio/combat/reload_node_" .. tostring(plen)) .. ".wav", -- 1415
			"assets/audio/combat/reload_node.wav" -- 1415
		) -- 1415
		self:playOnce( -- 1416
			key, -- 1416
			"sfx", -- 1416
			nodePath, -- 1416
			0.78, -- 1416
			"reload:node:" .. nodeTag, -- 1416
			e.tick, -- 1416
			e.seq -- 1416
		) -- 1416
		return -- 1417
	end -- 1417
	if name == "reloadInvalid" then -- 1419
		self:playOnce( -- 1420
			key, -- 1420
			"sfx", -- 1420
			"assets/audio/combat/reload_invalid.wav", -- 1420
			0.72, -- 1420
			"reload:invalid", -- 1420
			e.tick, -- 1420
			e.seq -- 1420
		) -- 1420
		return -- 1421
	end -- 1421
	if name == "reloadSolved" then -- 1423
		local eff = type(e.data.effect) == "string" and e.data.effect or "push" -- 1424
		self:playOnce( -- 1425
			key, -- 1425
			"sfx", -- 1425
			"assets/audio/combat/reload_solved.wav", -- 1425
			0.9, -- 1425
			"reload:solved:" .. eff, -- 1425
			e.tick, -- 1425
			e.seq -- 1425
		) -- 1425
		return -- 1426
	end -- 1426
	if name == "reloadTimeout" then -- 1428
		self:playOnce( -- 1429
			key, -- 1429
			"sfx", -- 1429
			"assets/audio/combat/reload_timeout.wav", -- 1429
			0.78, -- 1429
			"reload:timeout", -- 1429
			e.tick, -- 1429
			e.seq -- 1429
		) -- 1429
		return -- 1430
	end -- 1430
	if name == "reloadApplied" then -- 1432
		local eff = type(e.data.effect) == "string" and e.data.effect or "push" -- 1433
		local fxPath = eff == "echo" and "assets/audio/combat/reload_fx_echo.wav" or (eff == "light" and "assets/audio/combat/reload_fx_light.wav" or "assets/audio/combat/reload_fx_push.wav") -- 1434
		self:playOnce( -- 1437
			key, -- 1437
			"sfx", -- 1437
			fxPath, -- 1437
			0.84, -- 1437
			"reload:applied:" .. eff, -- 1437
			e.tick, -- 1437
			e.seq, -- 1437
			{pan = self:panFromData(e)} -- 1437
		) -- 1437
		return -- 1438
	end -- 1438
	if name == "artifactFound" then -- 1440
		self:playOnce( -- 1441
			key, -- 1441
			"sfx", -- 1441
			"assets/audio/museum/artifact_pickup.wav", -- 1441
			0.88, -- 1441
			"museum:artifact_found", -- 1441
			e.tick, -- 1441
			e.seq -- 1441
		) -- 1441
		return -- 1442
	end -- 1442
	if name == "museumStep" then -- 1444
		local step = type(e.data.step) == "string" and e.data.step or "" -- 1445
		local cnt = type(e.data.count) == "number" and e.data.count or 1 -- 1446
		if step == "cabinet" then -- 1447
			self:playOnce( -- 1448
				key, -- 1448
				"sfx", -- 1448
				"assets/audio/museum/weapon_holster.wav", -- 1448
				0.78, -- 1448
				"museum:step:cabinet", -- 1448
				e.tick, -- 1448
				e.seq -- 1448
			) -- 1448
		elseif step == "hall" then -- 1449
			self:playOnce( -- 1450
				key, -- 1450
				"sfx", -- 1450
				"assets/audio/museum/child_steps_echo.wav", -- 1450
				0.76, -- 1450
				"museum:step:hall", -- 1450
				e.tick, -- 1450
				e.seq -- 1450
			) -- 1450
		elseif step == "lamp" then -- 1451
			self:playOnce( -- 1452
				key, -- 1452
				"sfx", -- 1452
				"assets/audio/museum/lamp_turn.wav", -- 1452
				0.82, -- 1452
				"museum:step:lamp", -- 1452
				e.tick, -- 1452
				e.seq -- 1452
			) -- 1452
		elseif step == "knock" then -- 1453
			local knockPath = cnt >= 2 and "assets/audio/museum/knock_cabinet_second.wav" or "assets/audio/museum/knock_hall_first.wav" -- 1454
			self:playOnce( -- 1457
				key, -- 1457
				"sfx", -- 1457
				knockPath, -- 1457
				0.9, -- 1457
				"museum:step:knock:" .. tostring(cnt), -- 1457
				e.tick, -- 1457
				e.seq -- 1457
			) -- 1457
		end -- 1457
		return -- 1459
	end -- 1459
	if name == "museumDone" then -- 1461
		self:playOnce( -- 1462
			key, -- 1462
			"voice", -- 1462
			"assets/audio/museum/line_dawn.wav", -- 1462
			0.88, -- 1462
			"museum:done", -- 1462
			e.tick, -- 1462
			e.seq -- 1462
		) -- 1462
		return -- 1463
	end -- 1463
	if name == "storyBeat" then -- 1465
		local beat = type(e.data.beat) == "string" and e.data.beat or "" -- 1466
		local pan = self:panFromData(e) -- 1467
		if beat == "red_cart" then -- 1468
			self:playOnce( -- 1469
				key, -- 1469
				"sfx", -- 1469
				"assets/audio/child/cart_dock.wav", -- 1469
				0.84, -- 1469
				"story:red_cart", -- 1469
				e.tick, -- 1469
				e.seq, -- 1469
				{pan = pan} -- 1469
			) -- 1469
		elseif beat == "red_cart_memory" then -- 1470
			self:playOnce( -- 1471
				key, -- 1471
				"sfx", -- 1471
				"assets/audio/child/sewing_memory.wav", -- 1471
				0.86, -- 1471
				"story:red_cart_memory", -- 1471
				e.tick, -- 1471
				e.seq -- 1471
			) -- 1471
		elseif beat == "footstep_near" then -- 1472
			local pNear = resolveExisting("assets/audio/foley/step_scavenger_1.wav", "assets/audio/museum/hall_footstep.wav") -- 1473
			self:playOnce( -- 1474
				key, -- 1474
				"sfx", -- 1474
				pNear, -- 1474
				0.76, -- 1474
				"story:footstep_near", -- 1474
				e.tick, -- 1474
				e.seq, -- 1474
				{pan = pan} -- 1474
			) -- 1474
		elseif beat == "footstep_far" then -- 1475
			local pFar = resolveExisting("assets/audio/foley/step_scavenger_2.wav", "assets/audio/museum/hall_footstep.wav") -- 1476
			self:playOnce( -- 1477
				key, -- 1477
				"sfx", -- 1477
				pFar, -- 1477
				0.36, -- 1477
				"story:footstep_far", -- 1477
				e.tick, -- 1477
				e.seq, -- 1477
				{pan = pan} -- 1477
			) -- 1477
		elseif beat == "ditch" or beat == "path_burrow" then -- 1478
			self:playOnce( -- 1479
				key, -- 1479
				"sfx", -- 1479
				"assets/audio/child/twig_snap.wav", -- 1479
				0.76, -- 1479
				"story:" .. beat, -- 1479
				e.tick, -- 1479
				e.seq, -- 1479
				{pan = pan} -- 1479
			) -- 1479
		elseif beat == "path_ditch" then -- 1480
			self:playOnce( -- 1481
				key, -- 1481
				"sfx", -- 1481
				"assets/audio/child/dog_step.wav", -- 1481
				0.78, -- 1481
				"story:path_ditch", -- 1481
				e.tick, -- 1481
				e.seq, -- 1481
				{pan = pan} -- 1481
			) -- 1481
		elseif beat == "water_lantern" then -- 1482
			self:playOnce( -- 1483
				key, -- 1483
				"sfx", -- 1483
				"assets/audio/tower/lamp_move.wav", -- 1483
				0.74, -- 1483
				"story:water_lantern", -- 1483
				e.tick, -- 1483
				e.seq -- 1483
			) -- 1483
		elseif beat == "tower_door" then -- 1484
			self:playOnce( -- 1485
				key, -- 1485
				"sfx", -- 1485
				"assets/audio/tower/door_open.wav", -- 1485
				0.78, -- 1485
				"story:tower_door", -- 1485
				e.tick, -- 1485
				e.seq -- 1485
			) -- 1485
		elseif beat == "tower_threshold" then -- 1486
			local pStep = resolveExisting("assets/audio/foley/step_child_stone_1.wav", "assets/audio/museum/hall_footstep.wav") -- 1487
			self:playOnce( -- 1488
				key, -- 1488
				"sfx", -- 1488
				pStep, -- 1488
				0.68, -- 1488
				"story:tower_threshold", -- 1488
				e.tick, -- 1488
				e.seq -- 1488
			) -- 1488
		elseif beat == "tower_handover" then -- 1489
			self:playOnce( -- 1490
				key, -- 1490
				"sfx", -- 1490
				"assets/audio/tower/needle_case_place.wav", -- 1490
				0.86, -- 1490
				"story:tower_handover", -- 1490
				e.tick, -- 1490
				e.seq -- 1490
			) -- 1490
		elseif beat == "talent_picked" then -- 1491
			local pTal = resolveExisting("assets/audio/ui/talent_pick.wav", "assets/audio/combat/reload_solved.wav") -- 1492
			self:playOnce( -- 1493
				key, -- 1493
				"sfx", -- 1493
				pTal, -- 1493
				0.82, -- 1493
				"story:talent_picked", -- 1493
				e.tick, -- 1493
				e.seq -- 1493
			) -- 1493
		end -- 1493
	end -- 1493
end -- 1186
function AudioDirector.prototype.hasPlayed(self, dedupeKey) -- 1498
	return self.dedupeSet[dedupeKey] == true -- 1499
end -- 1498
function AudioDirector.prototype.getPlayLog(self) -- 1502
	return self.playLog -- 1503
end -- 1502
function AudioDirector.prototype.getLastEntry(self) -- 1506
	if #self.playLog == 0 then -- 1507
		return nil -- 1508
	end -- 1508
	return self.playLog[#self.playLog] -- 1510
end -- 1506
function AudioDirector.prototype.clearPlayLog(self) -- 1513
	self.playLog = {} -- 1514
end -- 1513
function AudioDirector.prototype.getTrackList(self) -- 1517
	return ALL_TRACKS -- 1518
end -- 1517
function AudioDirector.prototype.pruneStoppedSources(self) -- 1521
	local w = 0 -- 1522
	local i = 0 -- 1523
	do -- 1523
		i = 0 -- 1524
		while i < #self.activeSources do -- 1524
			local src = self.activeSources[i + 1] -- 1525
			if src.playing then -- 1526
				self.activeSources[w + 1] = src -- 1527
				w = w + 1 -- 1528
			else -- 1528
				src:removeFromParent(true) -- 1530
			end -- 1530
			i = i + 1 -- 1524
		end -- 1524
	end -- 1524
	__TS__ArraySetLength(self.activeSources, w) -- 1533
end -- 1521
function AudioDirector.prototype.recordLog(self, entry) -- 1536
	local ____self_playLog_22 = self.playLog -- 1537
	____self_playLog_22[#____self_playLog_22 + 1] = entry -- 1537
	if #self.playLog > MAX_PLAY_LOG then -- 1538
		table.remove(self.playLog, 1) -- 1539
	end -- 1539
end -- 1536
return ____exports -- 1536
