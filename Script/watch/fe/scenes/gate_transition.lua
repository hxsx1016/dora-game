-- [ts]: gate_transition.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 24
local Color = ____Dora.Color -- 24
local Rect = ____Dora.Rect -- 24
local Vec2 = ____Dora.Vec2 -- 24
local ____play = require("Script.watch.play") -- 25
local GATE_COUNT_END = ____play.GATE_COUNT_END -- 25
local ____target = require("Script.watch.target") -- 30
local getActiveTarget = ____target.getActiveTarget -- 30
local ____lowpoly = require("Script.watch.fe.renderer.lowpoly") -- 31
local GATE_NIGHTMARE_LIGHT = ____lowpoly.GATE_NIGHTMARE_LIGHT -- 32
local LP_BUCKET = ____lowpoly.LP_BUCKET -- 33
local LowpolyScene = ____lowpoly.LowpolyScene -- 35
local MING_MATERIALS = ____lowpoly.MING_MATERIALS -- 36
local clamp01 = ____lowpoly.clamp01 -- 37
local smoothstep = ____lowpoly.smoothstep -- 39
local ____theme = require("Script.watch.fe.theme") -- 42
local PALETTE = ____theme.PALETTE -- 43
local drawHairline = ____theme.drawHairline -- 44
local drawMistCurve = ____theme.drawMistCurve -- 45
local drawSilkVeil = ____theme.drawSilkVeil -- 46
local fillRadialGlow = ____theme.fillRadialGlow -- 47
local fillVGradRect = ____theme.fillVGradRect -- 48
local lerpRGBA = ____theme.lerpRGBA -- 49
local rgba = ____theme.rgba -- 50
local toColor = ____theme.toColor -- 51
local COUNT_ZH = { -- 54
	"", -- 55
	"一", -- 55
	"二", -- 55
	"三", -- 55
	"四", -- 55
	"五", -- 55
	"六", -- 55
	"七", -- 55
	"八", -- 55
	"九", -- 55
	"十", -- 55
	"十一", -- 56
	"十二", -- 56
	"十三", -- 56
	"十四", -- 56
	"十五", -- 56
	"十六", -- 56
	"十七", -- 56
	"十八", -- 56
	"十九", -- 56
	"二十" -- 56
} -- 56
local GATE_AUDIO_ROOT = "assets/audio/gate/" -- 59
local GATE_ANCHOR_FOOT_FRAC_X = 0.36 -- 60
local GATE_ANCHOR_FOOT_FRAC_Y = 0.27 -- 61
local GATE_ANCHOR_ZOOM = 1.15 -- 62
local GATE_FOCAL = 410 -- 63
local GATE_VP_FRAC_X = 0.56 -- 64
local GATE_VP_FRAC_Y = 0.54 -- 65
--- 与 cuff_shots.ts G05 抬镜回切像素风同步的时序常数（秒）
____exports.G05_PIXEL_RETURN_START = 0.25 -- 68
____exports.G05_PIXEL_RETURN_END = 1.15 -- 69
local function pad2(n) -- 95
	local v = math.max( -- 96
		0, -- 96
		math.floor(n) -- 96
	) -- 96
	return v < 10 and "0" .. tostring(v) or "" .. tostring(v) -- 97
end -- 95
local function countVoicePath(n) -- 100
	return ((GATE_AUDIO_ROOT .. "count_") .. pad2(n)) .. ".wav" -- 101
end -- 100
local function countVoiceVolume(n) -- 104
	if n == 19 then -- 105
		return 0.68 -- 106
	end -- 106
	if n == 18 then -- 108
		return 0.8 -- 109
	end -- 109
	if n == 20 then -- 111
		return 0.96 -- 112
	end -- 112
	return 0.84 -- 114
end -- 104
____exports.GateTransitionPlugin = __TS__Class() -- 117
local GateTransitionPlugin = ____exports.GateTransitionPlugin -- 117
GateTransitionPlugin.name = "GateTransitionPlugin" -- 117
function GateTransitionPlugin.prototype.____constructor(self) -- 117
	self.id = "fe-01-gate-transition" -- 118
	self.animTime = 0 -- 120
	self.active = false -- 121
	self.wasActive = false -- 122
	self.rawMorph = 0 -- 123
	self.effectiveMorph = 0 -- 124
	self.lastCountTick = -1 -- 125
	self.lastTriggeredCount = 0 -- 126
	self.countCueAge = 99 -- 127
	self.pendingBreath19 = false -- 128
	self.activeCountZh = "" -- 129
	self.g04LineAge = -1 -- 130
	self.g04LineTriggered = false -- 131
	self.reunionTimer = 0 -- 132
	self.reunionPixelReturn = 0 -- 133
	self.rehearsalKnockTimer = -1 -- 134
	self.rehearsalKnockStage = 0 -- 135
	self.lockFootX = 890 -- 136
	self.lockThresholdX = 848 -- 137
	self.subtitleCountShown = 0 -- 138
	self.gestureChangeCount = 0 -- 139
	self.lastGestureStage = 0 -- 140
	self.behindGateImpulse = 0 -- 141
	self.behindGateSilent = false -- 142
	self.behindGateCaption = "" -- 143
	self.behindGateCaptionAge = 99 -- 144
	self.activeProjection = { -- 145
		morph = 0, -- 146
		focal = GATE_FOCAL, -- 147
		vpFracX = GATE_VP_FRAC_X, -- 148
		vpFracY = GATE_VP_FRAC_Y, -- 149
		vpOffsetX = 0, -- 150
		vpOffsetY = 0, -- 151
		baseDepth = 0 -- 152
	} -- 152
end -- 117
function GateTransitionPlugin.prototype.onBindPlay(self, _p, _view) -- 155
	self:resetState() -- 156
end -- 155
function GateTransitionPlugin.prototype.resetState(self) -- 159
	self.animTime = 0 -- 160
	self.active = false -- 161
	self.wasActive = false -- 162
	self.rawMorph = 0 -- 163
	self.effectiveMorph = 0 -- 164
	self.lastCountTick = -1 -- 165
	self.lastTriggeredCount = 0 -- 166
	self.countCueAge = 99 -- 167
	self.pendingBreath19 = false -- 168
	self.activeCountZh = "" -- 169
	self.g04LineAge = -1 -- 170
	self.g04LineTriggered = false -- 171
	self.reunionTimer = 0 -- 172
	self.reunionPixelReturn = 0 -- 173
	self.rehearsalKnockTimer = -1 -- 174
	self.rehearsalKnockStage = 0 -- 175
	self.subtitleCountShown = 0 -- 176
	self.gestureChangeCount = 0 -- 177
	self.lastGestureStage = 0 -- 178
	self.behindGateImpulse = 0 -- 179
	self.behindGateSilent = false -- 180
	self.behindGateCaption = "" -- 181
	self.behindGateCaptionAge = 99 -- 182
end -- 159
function GateTransitionPlugin.prototype.getProjection(self) -- 185
	return self.activeProjection -- 186
end -- 185
function GateTransitionPlugin.prototype.getDebugState(self) -- 189
	local earToDoor = self.active and self.lastCountTick >= 1080 and self.lastCountTick < GATE_COUNT_END -- 190
	local breathPause = self.active and self.lastCountTick >= 1260 and self.lastCountTick < GATE_COUNT_END -- 191
	return { -- 192
		active = self.active, -- 193
		morph = self.rawMorph, -- 194
		effectiveMorph = self.effectiveMorph, -- 195
		countTick = math.max(0, self.lastCountTick), -- 196
		countNumber = self.lastTriggeredCount, -- 197
		lastTriggeredCount = self.lastTriggeredCount, -- 198
		earToDoor = earToDoor, -- 199
		breathPause = breathPause, -- 200
		g04Idle = self.g04LineTriggered, -- 201
		g05Waiting = self.rehearsalKnockStage > 0 and self.reunionTimer <= 0, -- 202
		reunionTimer = self.reunionTimer, -- 203
		reunionPixelReturn = self.reunionPixelReturn, -- 204
		thresholdWorldX = self.lockThresholdX, -- 205
		footWorldX = self.lockFootX, -- 206
		rehearsalKnockStage = self.rehearsalKnockStage, -- 207
		subtitleCountShown = self.subtitleCountShown, -- 208
		gestureChangeCount = self.gestureChangeCount, -- 209
		behindGateImpulse = self.behindGateImpulse, -- 210
		behindGateSilent = self.behindGateSilent -- 211
	} -- 211
end -- 189
function GateTransitionPlugin.prototype.shouldActivate(self, p, view) -- 215
	if p.room.key ~= "gate" and p.room.key ~= "city_night" then -- 216
		return false -- 217
	end -- 217
	if p.phase == "gate-count" or p.phase == "gate-wait" or p.phase == "gate-hand" then -- 219
		return true -- 220
	end -- 220
	if p.phase == "gate-walk" and view.storyRoute ~= "soldier" then -- 222
		return true -- 223
	end -- 223
	return false -- 225
end -- 215
function GateTransitionPlugin.prototype.gestureStageForTick(self, tick, view) -- 228
	if view.storyRoute == "soldier" and (view.gateReunion.completed or view.gateReunion.active) then -- 229
		return 5 -- 230
	end -- 230
	if tick >= view.countDurationTicks then -- 232
		return 4 -- 233
	end -- 233
	if tick >= 1260 then -- 235
		return 3 -- 236
	end -- 236
	if tick >= 1080 then -- 238
		return 2 -- 239
	end -- 239
	if tick >= 480 then -- 241
		return 1 -- 242
	end -- 242
	return 0 -- 244
end -- 228
function GateTransitionPlugin.prototype.update(self, ctx) -- 247
	local p = ctx.p -- 248
	local view = ctx.view -- 249
	local want = self:shouldActivate(p, view) -- 250
	if not want then -- 252
		if self.wasActive then -- 253
			ctx.cam:setAnchorLock(nil) -- 254
			ctx.audio:stopLoop("gate_wind", 0.25) -- 255
			ctx.audio:stopLoop("gate_water", 0.25) -- 256
			ctx.audio:stopLoop("gate_breath", 0.2) -- 257
			self.wasActive = false -- 258
		end -- 258
		self.active = false -- 260
		return -- 261
	end -- 261
	self.active = true -- 264
	local justEntered = not self.wasActive -- 265
	self.wasActive = true -- 266
	local ____opt_0 = p.room.story -- 268
	local g = ____opt_0 and ____opt_0.gate -- 268
	local doorX = g ~= nil and g.doorX or p.ox + 860 -- 269
	self.lockThresholdX = doorX + 14 -- 271
	self.lockFootX = p.player.x -- 272
	if not ctx.paused then -- 274
		self.animTime = self.animTime + ctx.worldDt -- 275
		if self.countCueAge < 20 then -- 276
			self.countCueAge = self.countCueAge + ctx.worldDt -- 277
		end -- 277
		if self.g04LineAge >= 0 and self.g04LineAge < 20 then -- 279
			self.g04LineAge = self.g04LineAge + ctx.worldDt -- 280
		end -- 280
		if self.behindGateImpulse > 0 then -- 282
			self.behindGateImpulse = math.max(0, self.behindGateImpulse - ctx.worldDt * 1.45) -- 283
		end -- 283
		if self.behindGateCaptionAge < 20 then -- 285
			self.behindGateCaptionAge = self.behindGateCaptionAge + ctx.worldDt -- 286
		end -- 286
	end -- 286
	if p.phase == "gate-wait" or p.phase == "gate-hand" or p.phase == "gate-walk" then -- 291
		self.rawMorph = 1 -- 292
	else -- 292
		self.rawMorph = clamp01(view.countElapsedTicks / math.max(1, view.countDurationTicks)) -- 294
	end -- 294
	local reunionDone = p.phase == "gate-hand" or view.storyRoute == "soldier" and view.gateReunion.completed -- 298
	if reunionDone then -- 299
		if not ctx.paused then -- 300
			self.reunionTimer = self.reunionTimer + ctx.worldDt -- 301
		end -- 301
		self.reunionPixelReturn = smoothstep(____exports.G05_PIXEL_RETURN_START, ____exports.G05_PIXEL_RETURN_END, self.reunionTimer) -- 303
		self.effectiveMorph = clamp01(1 - self.reunionPixelReturn) -- 304
	else -- 304
		self.reunionTimer = 0 -- 306
		self.reunionPixelReturn = 0 -- 307
		self.effectiveMorph = self.rawMorph -- 308
	end -- 308
	local lockCamera = (p.phase == "gate-count" or p.phase == "gate-wait") and self.reunionPixelReturn < 0.98 -- 312
	if lockCamera then -- 313
		local tiltLift = self.reunionPixelReturn * 0.055 -- 315
		ctx.cam:setAnchorLock({ -- 316
			footWorldX = self.lockFootX, -- 317
			footWorldY = p.player.y, -- 318
			footDepth = p.player.depth, -- 319
			thresholdWorldX = self.lockThresholdX, -- 320
			screenFootFracX = GATE_ANCHOR_FOOT_FRAC_X, -- 321
			screenFootFracY = GATE_ANCHOR_FOOT_FRAC_Y - tiltLift, -- 322
			zoomOverride = GATE_ANCHOR_ZOOM + self.reunionPixelReturn * 0.07 -- 323
		}) -- 323
	else -- 323
		ctx.cam:setAnchorLock(nil) -- 326
	end -- 326
	local breathPhase = self.animTime * 1.35 -- 330
	local breatheAmp = self.effectiveMorph > 0.01 and p.phase == "gate-count" and 1 - self.reunionPixelReturn or 0 -- 331
	self.activeProjection = { -- 332
		morph = self.effectiveMorph, -- 333
		focal = GATE_FOCAL, -- 334
		vpFracX = GATE_VP_FRAC_X, -- 335
		vpFracY = GATE_VP_FRAC_Y, -- 336
		vpOffsetX = math.sin(breathPhase * 0.7) * 3.5 * breatheAmp, -- 337
		vpOffsetY = math.cos(breathPhase) * 2.5 * breatheAmp, -- 338
		baseDepth = p.player.depth -- 339
	} -- 339
	local tick = view.countElapsedTicks -- 343
	local countNum = math.max( -- 344
		1, -- 344
		math.min(20, view.countNumber) -- 344
	) -- 344
	local jumped = self.lastCountTick >= 0 and (tick < self.lastCountTick or tick - self.lastCountTick > 36) -- 345
	local stage = self:gestureStageForTick(tick, view) -- 346
	self.behindGateSilent = view.storyRoute ~= "soldier" and tick >= 652 -- 348
	if justEntered and tick > 12 then -- 349
		self.lastTriggeredCount = countNum -- 351
		self.activeCountZh = COUNT_ZH[countNum + 1] or "" -- 352
		self.countCueAge = 0.6 -- 353
		self.lastGestureStage = stage -- 354
		if tick >= view.countDurationTicks and view.storyRoute ~= "soldier" then -- 355
			self.g04LineTriggered = true -- 356
			self.g04LineAge = 0.5 -- 357
		end -- 357
	elseif jumped then -- 359
		self.pendingBreath19 = false -- 360
		self.lastTriggeredCount = countNum -- 361
		self.activeCountZh = COUNT_ZH[countNum + 1] or "" -- 362
		self.countCueAge = 0.35 -- 363
		self.lastGestureStage = stage -- 364
		if tick < view.countDurationTicks then -- 365
			self.g04LineTriggered = false -- 366
			self.g04LineAge = -1 -- 367
			self.rehearsalKnockTimer = -1 -- 368
			self.rehearsalKnockStage = 0 -- 369
		end -- 369
	elseif not ctx.paused and (p.phase == "gate-count" or p.phase == "gate-wait") then -- 371
		if countNum > self.lastTriggeredCount then -- 372
			self.lastTriggeredCount = countNum -- 373
			self.activeCountZh = COUNT_ZH[countNum + 1] or "" -- 374
			self.countCueAge = 0 -- 375
			self.pendingBreath19 = countNum == 19 -- 376
			self.subtitleCountShown = self.subtitleCountShown + 1 -- 377
			local dedupeKey = (("gate:count:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(countNum) -- 378
			ctx.audio:playOnce( -- 379
				dedupeKey, -- 380
				"voice", -- 381
				countVoicePath(countNum), -- 382
				countVoiceVolume(countNum), -- 383
				"gate:count:" .. tostring(countNum), -- 384
				tick -- 385
			) -- 385
			if view.storyRoute ~= "soldier" and not view.isRehearsal and p.phase == "gate-count" then -- 388
				local sid = ctx.events.roomSessionId -- 389
				if countNum == 2 then -- 390
					self.behindGateImpulse = 0.42 -- 391
					self.behindGateCaption = "[门内落闩沉响]" -- 392
					self.behindGateCaptionAge = 0 -- 393
					ctx.audio:playOnce( -- 394
						"gate:behind:lock:" .. tostring(sid), -- 394
						"sfx", -- 394
						"assets/audio/combat/gate_winch_lock.wav", -- 394
						0.46, -- 394
						"gate:behind:lock", -- 394
						tick -- 394
					) -- 394
				elseif countNum == 5 then -- 395
					self.behindGateImpulse = 0.65 -- 396
					self.behindGateCaption = "[门内闷沉铳声]" -- 397
					self.behindGateCaptionAge = 0 -- 398
					ctx.audio:playOnce( -- 399
						"gate:behind:shot1:" .. tostring(sid), -- 399
						"sfx", -- 399
						"assets/audio/prologue/distant_gunflash.wav", -- 399
						0.54, -- 399
						"gate:behind:shot1", -- 399
						tick -- 399
					) -- 399
				elseif countNum == 8 then -- 400
					self.behindGateImpulse = 0.72 -- 401
					self.behindGateCaption = "[门内兵刃骚动]" -- 402
					self.behindGateCaptionAge = 0 -- 403
					ctx.audio:playOnce( -- 404
						"gate:behind:clash:" .. tostring(sid), -- 404
						"sfx", -- 404
						"assets/audio/prologue/door_commotion.wav", -- 404
						0.52, -- 404
						"gate:behind:clash", -- 404
						tick -- 404
					) -- 404
				elseif countNum == 10 then -- 405
					self.behindGateImpulse = 0.82 -- 406
					self.behindGateCaption = "[门内急促铳声]" -- 407
					self.behindGateCaptionAge = 0 -- 408
					ctx.audio:playOnce( -- 409
						"gate:behind:shot2:" .. tostring(sid), -- 409
						"sfx", -- 409
						"assets/audio/prologue/distant_gunflash.wav", -- 409
						0.62, -- 409
						"gate:behind:shot2", -- 409
						tick -- 409
					) -- 409
				elseif countNum == 12 then -- 410
					self.behindGateImpulse = 1 -- 411
					self.behindGateCaption = "[门板重撞后骤寂]" -- 412
					self.behindGateCaptionAge = 0 -- 413
					ctx.audio:playOnce( -- 414
						"gate:behind:thud:" .. tostring(sid), -- 414
						"sfx", -- 414
						"assets/audio/prologue/shadow_strike.wav", -- 414
						0.68, -- 414
						"gate:behind:thud", -- 414
						tick -- 414
					) -- 414
				end -- 414
			end -- 414
		end -- 414
		if stage ~= self.lastGestureStage then -- 418
			self.lastGestureStage = stage -- 419
			self.gestureChangeCount = self.gestureChangeCount + 1 -- 420
		end -- 420
	end -- 420
	if self.pendingBreath19 and self.countCueAge >= 0.78 and not ctx.paused and p.phase == "gate-count" then -- 424
		self.pendingBreath19 = false -- 425
		ctx.audio:playOnce( -- 426
			"gate:breath19:" .. tostring(ctx.events.roomSessionId), -- 427
			"voice", -- 428
			GATE_AUDIO_ROOT .. "breath_soft.wav", -- 429
			0.48, -- 430
			"gate:breath_19", -- 431
			tick -- 432
		) -- 432
	end -- 432
	local isChildWait = p.phase == "gate-count" and tick >= view.countDurationTicks and view.storyRoute ~= "soldier" -- 437
	if isChildWait and not self.g04LineTriggered and not ctx.paused then -- 440
		self.g04LineTriggered = true -- 441
		self.g04LineAge = 0 -- 442
	end -- 442
	local isSoldierWait = view.storyRoute == "soldier" and (p.phase == "gate-wait" or p.phase == "gate-count" and view.gateReunion.active and not view.gateReunion.completed) -- 446
	if isSoldierWait and view.isRehearsal and not ctx.paused then -- 448
		if self.rehearsalKnockTimer < 0 then -- 449
			self.rehearsalKnockTimer = 0 -- 450
			self.rehearsalKnockStage = 1 -- 451
			ctx.audio:playOnce( -- 452
				"gate:rehearsal:knock:1:" .. tostring(ctx.events.roomSessionId), -- 453
				"sfx", -- 454
				GATE_AUDIO_ROOT .. "knock_wall.wav", -- 455
				0.88, -- 456
				"knock:gate:1", -- 457
				tick -- 458
			) -- 458
		else -- 458
			self.rehearsalKnockTimer = self.rehearsalKnockTimer + ctx.worldDt -- 461
			if self.rehearsalKnockStage < 2 and self.rehearsalKnockTimer >= 12 / 60 then -- 462
				self.rehearsalKnockStage = 2 -- 463
				ctx.audio:playOnce( -- 464
					"gate:rehearsal:knock:2:" .. tostring(ctx.events.roomSessionId), -- 465
					"sfx", -- 466
					GATE_AUDIO_ROOT .. "knock_wall.wav", -- 467
					0.92, -- 468
					"knock:gate:2", -- 469
					tick -- 470
				) -- 470
			end -- 470
		end -- 470
	end -- 470
	if not ctx.paused then -- 477
		local voiceDuck = p.phase == "gate-count" and countNum >= 18 and 0.32 + 0.68 * smoothstep(0.95, 1.55, self.countCueAge) or 1 -- 478
		local reunionCalm = reunionDone and 1 - self.reunionPixelReturn * 0.55 or 1 -- 480
		local windVol = (0.18 + 0.46 * self.effectiveMorph) * voiceDuck * reunionCalm -- 481
		local waterVol = (0.28 + 0.24 * self.effectiveMorph) * voiceDuck -- 482
		ctx.audio:playLoop( -- 483
			"gate_wind", -- 483
			"wind", -- 483
			GATE_AUDIO_ROOT .. "wind_loop.ogg", -- 483
			windVol, -- 483
			tick -- 483
		) -- 483
		ctx.audio:playLoop( -- 484
			"gate_water", -- 484
			"water", -- 484
			GATE_AUDIO_ROOT .. "water_moat_loop.ogg", -- 484
			waterVol, -- 484
			tick -- 484
		) -- 484
		if isChildWait then -- 485
			ctx.audio:playLoop( -- 486
				"gate_breath", -- 486
				"ambience", -- 486
				GATE_AUDIO_ROOT .. "breath_soft.wav", -- 486
				0.24, -- 486
				tick -- 486
			) -- 486
		else -- 486
			ctx.audio:stopLoop("gate_breath", 0.2) -- 488
		end -- 488
	end -- 488
	self.lastCountTick = tick -- 492
end -- 247
function GateTransitionPlugin.prototype.drawBackdrop(self, bgDraw, bgGlow, backdropArt, ctx) -- 495
	if not self.active then -- 501
		return false -- 502
	end -- 502
	local cam = ctx.cam -- 504
	local w = cam.viewW -- 505
	local h = cam.viewH -- 506
	local m = self.effectiveMorph -- 507
	local skyTop = lerpRGBA( -- 510
		rgba(14, 10, 14, 255), -- 510
		rgba(8, 13, 22, 255), -- 510
		m -- 510
	) -- 510
	local skyBot = lerpRGBA( -- 511
		rgba(36, 22, 26, 255), -- 511
		rgba(22, 34, 48, 255), -- 511
		m -- 511
	) -- 511
	fillVGradRect( -- 512
		bgDraw, -- 512
		0, -- 512
		0, -- 512
		w, -- 512
		h, -- 512
		toColor(skyBot), -- 512
		toColor(skyTop) -- 512
	) -- 512
	local artW = math.max(w * 1.08, h * 16 / 9 * 1.1) -- 517
	local artH = artW * 9 / 16 -- 518
	local artX = w * 0.5 -- 519
	local artY = (h - artH) * 0.5 -- 520
	local w0 = 1 - smoothstep(0.05, 0.28, m) -- 522
	local w1 = smoothstep(0.04, 0.25, m) * (1 - smoothstep(0.32, 0.55, m)) -- 523
	local w2 = smoothstep(0.28, 0.5, m) * (1 - smoothstep(0.58, 0.8, m)) -- 524
	local w3 = smoothstep(0.54, 0.76, m) * (1 - smoothstep(0.82, 0.98, m)) -- 525
	local w4 = smoothstep(0.78, 0.96, m) -- 526
	if w0 > 0.01 then -- 528
		backdropArt:tryPlace( -- 529
			"bgFar_gate", -- 529
			"gate_px_stage0", -- 529
			artX, -- 529
			artY, -- 529
			artW, -- 529
			artH, -- 529
			{opacity = w0, layer = 0} -- 529
		) -- 529
	end -- 529
	if w1 > 0.01 then -- 531
		backdropArt:tryPlace( -- 532
			"slide_gate_01", -- 532
			"gate_px_stage1", -- 532
			artX, -- 532
			artY, -- 532
			artW, -- 532
			artH, -- 532
			{opacity = w1, layer = 1} -- 532
		) -- 532
	end -- 532
	if w2 > 0.01 then -- 534
		backdropArt:tryPlace( -- 535
			"slide_gate_02", -- 535
			"gate_px_stage2", -- 535
			artX, -- 535
			artY, -- 535
			artW, -- 535
			artH, -- 535
			{opacity = w2, layer = 2} -- 535
		) -- 535
	end -- 535
	if w3 > 0.01 then -- 537
		backdropArt:tryPlace( -- 538
			"slide_gate_03", -- 538
			"gate_px_stage3", -- 538
			artX, -- 538
			artY, -- 538
			artW, -- 538
			artH, -- 538
			{opacity = w3, layer = 3} -- 538
		) -- 538
	end -- 538
	if w4 > 0.01 then -- 540
		backdropArt:tryPlace( -- 541
			"slide_gate_04", -- 541
			"gate_px_stage4", -- 541
			artX, -- 541
			artY, -- 541
			artW, -- 541
			artH, -- 541
			{opacity = w4, layer = 4} -- 541
		) -- 541
	end -- 541
	local beaconVis = smoothstep(0.55, 0.88, m) -- 545
	if beaconVis > 0.02 then -- 546
		local pulse = 0.82 + 0.18 * math.sin(self.animTime * 2.1) -- 547
		fillRadialGlow( -- 548
			bgGlow, -- 549
			w * 0.86, -- 550
			h * 0.64, -- 551
			26 * beaconVis * pulse, -- 552
			26 * beaconVis * pulse, -- 553
			Color( -- 554
				246, -- 554
				212, -- 554
				148, -- 554
				math.floor(78 * beaconVis * pulse + 0.5) -- 554
			), -- 554
			Color(232, 180, 96, 0), -- 555
			14 -- 556
		) -- 556
	end -- 556
	return true -- 560
end -- 495
function GateTransitionPlugin.prototype.drawWorld(self, fgDraw, fgGlow, worldArt, ctx) -- 563
	if not self.active then -- 569
		return false -- 570
	end -- 570
	local p = ctx.p -- 572
	local cam = ctx.cam -- 573
	local m = self.effectiveMorph -- 574
	local thX = self.lockThresholdX -- 575
	local doorLeft = thX - 108 -- 576
	local scene = __TS__New(LowpolyScene, cam, self.activeProjection, GATE_NIGHTMARE_LIGHT) -- 578
	local closeFrac = p.phase == "gate-count" and 0.44 + 0.56 * clamp01(ctx.view.countElapsedTicks / 360) or 1 -- 581
	local stepReveal = smoothstep(0.18, 0.58, m) -- 586
	if stepReveal > 0.01 then -- 587
		local stairSpec = { -- 588
			x0 = thX + 108, -- 589
			x1 = thX + 292, -- 590
			y0 = -56, -- 591
			y1 = 2, -- 592
			steps = 5, -- 593
			label = "外壕石阶" -- 594
		} -- 594
		local k = 0 -- 597
		local n = stairSpec.steps + 1 -- 598
		local stepW = (stairSpec.x1 - stairSpec.x0) / n -- 599
		do -- 599
			k = 0 -- 600
			while k < n do -- 600
				local wy = stairSpec.y1 - (stairSpec.y1 - stairSpec.y0) * (k / math.max(1, n - 1)) -- 601
				local sx0 = stairSpec.x0 + k * stepW -- 602
				local sx1 = sx0 + stepW + 1 -- 603
				scene:addBox({ -- 604
					x0 = sx0, -- 605
					x1 = sx1, -- 606
					y0 = -78, -- 607
					y1 = wy, -- 608
					z0 = 26, -- 609
					z1 = 106, -- 610
					material = MING_MATERIALS.mingStoneStep, -- 611
					bucket = LP_BUCKET.MIDGROUND, -- 612
					opacity = stepReveal, -- 613
					sortBias = k * 0.02, -- 614
					highlightTopEdge = true, -- 615
					edgeWidth = 0.9 -- 616
				}) -- 616
				k = k + 1 -- 600
			end -- 600
		end -- 600
	end -- 600
	local wallReveal = smoothstep(0.02, 0.22, m) -- 623
	local frameLightStrength = smoothstep(0.1, 0.34, m) * (1 - 0.35 * smoothstep(0.85, 1, m)) -- 624
	if wallReveal > 0.01 then -- 625
		scene:addBox({ -- 626
			x0 = doorLeft - 140, -- 627
			x1 = thX - 18, -- 628
			y0 = -60, -- 629
			y1 = 230, -- 630
			z0 = -12, -- 631
			z1 = 88, -- 632
			material = MING_MATERIALS.mingBrick, -- 633
			bucket = LP_BUCKET.MIDGROUND, -- 634
			opacity = wallReveal, -- 635
			highlightTopEdge = true, -- 636
			edgeWidth = 0.75 -- 637
		}) -- 637
		scene:addBox({ -- 640
			x0 = thX - 18, -- 641
			x1 = thX, -- 642
			y0 = 0, -- 643
			y1 = 162, -- 644
			z0 = -6, -- 645
			z1 = 72, -- 646
			material = MING_MATERIALS.mingStoneStep, -- 647
			bucket = LP_BUCKET.MIDGROUND, -- 648
			opacity = wallReveal, -- 649
			sortBias = 0.08, -- 650
			highlightTopEdge = true, -- 651
			edgeWidth = 0.9 -- 652
		}) -- 652
		scene:addBox({ -- 655
			x0 = doorLeft - 40, -- 656
			x1 = thX + 76, -- 657
			y0 = 160, -- 658
			y1 = 214, -- 659
			z0 = -14, -- 660
			z1 = 82, -- 661
			material = MING_MATERIALS.mingBrickDark, -- 662
			bucket = LP_BUCKET.MIDGROUND, -- 663
			opacity = wallReveal, -- 664
			sortBias = 0.12, -- 665
			highlightTopEdge = true, -- 666
			edgeWidth = 0.8 -- 667
		}) -- 667
	end -- 667
	if frameLightStrength > 0.02 then -- 672
		scene:addLightShaft( -- 673
			thX + 16, -- 674
			thX + 34, -- 674
			160, -- 674
			thX - 4, -- 675
			thX + 24, -- 675
			0, -- 675
			16, -- 676
			rgba(220, 234, 248, 255), -- 677
			0.24 * frameLightStrength, -- 678
			0.04 * frameLightStrength -- 679
		) -- 679
		local pBotNear = scene:project(thX, 0, -6) -- 682
		local pBotFar = scene:project(thX, 0, 72) -- 683
		local pTopFar = scene:project(thX, 160, 72) -- 684
		local pTopNear = scene:project(thX, 160, -6) -- 685
		local glowA = math.floor(140 * frameLightStrength + 0.5) -- 686
		fgGlow:drawVertices({ -- 687
			{ -- 688
				Vec2(pBotNear.x, pBotNear.y), -- 688
				Color(224, 236, 248, glowA) -- 688
			}, -- 688
			{ -- 689
				Vec2(pBotFar.x, pBotFar.y), -- 689
				Color( -- 689
					168, -- 689
					196, -- 689
					224, -- 689
					math.floor(glowA * 0.25 + 0.5) -- 689
				) -- 689
			}, -- 689
			{ -- 690
				Vec2(pTopFar.x, pTopFar.y), -- 690
				Color( -- 690
					168, -- 690
					196, -- 690
					224, -- 690
					math.floor(glowA * 0.25 + 0.5) -- 690
				) -- 690
			}, -- 690
			{ -- 691
				Vec2(pBotNear.x, pBotNear.y), -- 691
				Color(224, 236, 248, glowA) -- 691
			}, -- 691
			{ -- 692
				Vec2(pTopFar.x, pTopFar.y), -- 692
				Color( -- 692
					168, -- 692
					196, -- 692
					224, -- 692
					math.floor(glowA * 0.25 + 0.5) -- 692
				) -- 692
			}, -- 692
			{ -- 693
				Vec2(pTopNear.x, pTopNear.y), -- 693
				Color(224, 236, 248, glowA) -- 693
			} -- 693
		}) -- 693
	end -- 693
	local doorAlpha = 1 - self.reunionPixelReturn -- 698
	local doorBotY = 160 * (1 - closeFrac) -- 699
	if 160 - doorBotY > 2 and doorAlpha > 0.02 then -- 700
		scene:addBox({ -- 701
			x0 = thX - 122, -- 702
			x1 = thX - 2, -- 703
			y0 = doorBotY, -- 704
			y1 = 160, -- 705
			z0 = 4, -- 706
			z1 = 22, -- 707
			material = MING_MATERIALS.mingTimberDark, -- 708
			bucket = LP_BUCKET.MIDGROUND, -- 709
			opacity = doorAlpha, -- 710
			sortBias = 0.04, -- 711
			edgeWidth = 0.9 -- 712
		}) -- 712
		local bandYs = {doorBotY + 12, doorBotY + 42, doorBotY + 72} -- 715
		local bi = 0 -- 716
		do -- 716
			bi = 0 -- 717
			while bi < #bandYs do -- 717
				local byBand = bandYs[bi + 1] -- 718
				if byBand + 6 < 158 then -- 719
					scene:addBox({ -- 720
						x0 = thX - 120, -- 721
						x1 = thX - 4, -- 722
						y0 = byBand, -- 723
						y1 = byBand + 6, -- 724
						z0 = 2, -- 725
						z1 = 10, -- 726
						material = MING_MATERIALS.mingIron, -- 727
						bucket = LP_BUCKET.MIDGROUND, -- 728
						opacity = doorAlpha, -- 729
						sortBias = 0.06, -- 730
						edgeWidth = 0.5 -- 731
					}) -- 731
				end -- 731
				bi = bi + 1 -- 717
			end -- 717
		end -- 717
		if closeFrac < 0.98 then -- 736
			local gapAlpha = (1 - closeFrac) * 0.65 * doorAlpha -- 737
			scene:addLightShaft( -- 738
				thX - 96, -- 739
				thX - 2, -- 739
				math.max(4, doorBotY), -- 739
				thX - 86, -- 740
				thX + 26, -- 740
				0, -- 740
				2, -- 741
				rgba(232, 188, 128, 255), -- 742
				gapAlpha * 0.42, -- 743
				gapAlpha * 0.14 -- 744
			) -- 744
		end -- 744
	end -- 744
	scene:addBox({ -- 750
		x0 = thX - 10, -- 751
		x1 = thX + 12, -- 752
		y0 = -12, -- 753
		y1 = 2, -- 754
		z0 = -14, -- 755
		z1 = 28, -- 756
		material = MING_MATERIALS.mingStoneStep, -- 757
		bucket = LP_BUCKET.WALK_DECK, -- 758
		sortBias = 0.02, -- 759
		highlightTopEdge = true, -- 760
		edgeWidth = 1.1 -- 761
	}) -- 761
	scene:addBox({ -- 765
		x0 = doorLeft - 140, -- 766
		x1 = thX + 132, -- 767
		y0 = -68, -- 768
		y1 = 0, -- 769
		z0 = -20, -- 770
		z1 = 42, -- 771
		material = MING_MATERIALS.mingBrickDark, -- 772
		bucket = LP_BUCKET.WALK_DECK, -- 773
		sortBias = 0, -- 774
		highlightTopEdge = true, -- 775
		edgeWidth = 0.85 -- 776
	}) -- 776
	local plankReveal = smoothstep(0.14, 0.52, m) -- 780
	if plankReveal > 0.01 then -- 781
		local overhangZ0 = -10 - 48 * plankReveal -- 782
		scene:addPlankDeck( -- 783
			thX + 58, -- 784
			thX + 340, -- 785
			0, -- 786
			overhangZ0, -- 787
			22, -- 788
			5, -- 789
			11, -- 790
			MING_MATERIALS.mingTimber, -- 791
			{ -- 792
				bucket = LP_BUCKET.WALK_DECK, -- 793
				opacity = plankReveal, -- 794
				sortBias = 0.25, -- 795
				withPosts = true, -- 796
				postBottomY = -78 -- 797
			} -- 797
		) -- 797
		scene:addBox({ -- 801
			x0 = thX + 244, -- 802
			x1 = thX + 260, -- 803
			y0 = 0, -- 804
			y1 = 38, -- 805
			z0 = -12, -- 806
			z1 = 6, -- 807
			material = MING_MATERIALS.mingTimberDark, -- 808
			bucket = LP_BUCKET.PROP, -- 809
			opacity = plankReveal, -- 810
			highlightTopEdge = true -- 811
		}) -- 811
		local clothReveal = smoothstep(0.28, 0.55, m) -- 814
		if clothReveal > 0.02 then -- 815
			local clothX = cam:sx(thX + 244) -- 816
			local clothY = cam:sy(32, p.player.depth) -- 817
			worldArt:tryPlace( -- 818
				"fe_red_cloth", -- 818
				"gate_px_red_cloth", -- 818
				clothX, -- 818
				clothY, -- 818
				cam:len(30), -- 818
				cam:len(22), -- 818
				{ -- 818
					frame = math.floor(self.animTime * 4.5), -- 819
					opacity = clothReveal * 0.96, -- 820
					layer = 36 -- 821
				} -- 821
			) -- 821
		end -- 821
		local towerX = thX + 320 -- 826
		local towerBaseY = 18 -- 827
		local towerZ = 250 -- 828
		scene:addDistantRidge( -- 829
			{ -- 829
				{x = towerX - 148, y = -22}, -- 830
				{x = towerX - 98, y = -2}, -- 831
				{x = towerX - 43, y = towerBaseY + 3}, -- 832
				{x = towerX + 43, y = towerBaseY + 3}, -- 833
				{x = towerX + 94, y = 3}, -- 834
				{x = towerX + 151, y = -20} -- 835
			}, -- 835
			-62, -- 836
			towerZ, -- 836
			MING_MATERIALS.distantHill, -- 836
			{bucket = LP_BUCKET.BACKDROP, opacity = 0.88 * plankReveal, sortBias = 0.04} -- 836
		) -- 836
		scene:addCutout3D( -- 841
			"assets/art/diorama_cutouts.clip|north_tower_distant", -- 842
			towerX, -- 843
			towerBaseY, -- 844
			towerZ, -- 845
			74, -- 846
			95, -- 847
			{ -- 848
				bucket = LP_BUCKET.BACKDROP, -- 849
				opacity = 0.72 * plankReveal, -- 850
				color = rgba(146, 164, 186, 255), -- 851
				anchorX = 0.5, -- 852
				anchorY = 0, -- 853
				sortBias = 0.1 -- 854
			} -- 854
		) -- 854
		scene:addCutout3D( -- 857
			"assets/art/diorama_cutouts.clip|ming_eave_ruin", -- 858
			thX - 56, -- 859
			148, -- 860
			22, -- 861
			146, -- 862
			96, -- 863
			{ -- 864
				bucket = LP_BUCKET.MIDGROUND, -- 865
				opacity = 0.9, -- 866
				color = rgba(168, 184, 202, 255), -- 867
				anchorX = 0.5, -- 868
				anchorY = 0, -- 869
				sortBias = 0.12 -- 870
			} -- 870
		) -- 870
	end -- 870
	scene:addContactShadow( -- 876
		p.player.x, -- 876
		p.player.y, -- 876
		16, -- 876
		12, -- 876
		0.62 + 0.28 * m, -- 876
		{bucket = LP_BUCKET.PROP, sortBias = 0.45} -- 876
	) -- 876
	scene:flush(fgDraw, fgGlow, ctx.dioramaWorld) -- 882
	local hidePartnerInside = self.reunionPixelReturn < 0.85 and closeFrac > 0.6 -- 886
	if hidePartnerInside then -- 887
		local front = 4 -- 888
		local wallRightX = scene:project(thX - 1, 0, front).x -- 889
		local wallLeftX = scene:project(doorLeft - 140, 0, front).x -- 890
		local wallW = math.max(2, wallRightX - wallLeftX) -- 891
		local wallTopY = scene:project(thX - 1, 164, front).y -- 892
		local wallBotY = scene:project(thX - 1, 0, front).y -- 893
		local wallH = math.max(2, wallTopY - wallBotY) -- 894
		local wallOp = clamp01((closeFrac - 0.6) / 0.28) * (1 - self.reunionPixelReturn) -- 895
		worldArt:tryPlacePath( -- 896
			"assets/art/tex_diorama_ming.clip|ming_brick", -- 897
			"gate_closed_wall_mask", -- 898
			(wallLeftX + wallRightX) * 0.5, -- 899
			wallBotY, -- 900
			wallW, -- 901
			wallH, -- 902
			{ -- 903
				anchorX = 0.5, -- 904
				anchorY = 0, -- 905
				layer = 4102, -- 906
				color = Color(76, 84, 98, 255), -- 907
				opacity = wallOp, -- 908
				smooth = true -- 909
			} -- 909
		) -- 909
		local doorPanelL = scene:project(thX - 122, doorBotY, front) -- 912
		local doorPanelR = scene:project(thX - 2, doorBotY, front) -- 913
		local doorTop = scene:project(thX - 2, 160, front) -- 914
		worldArt:tryPlacePath( -- 915
			"assets/art/cutscene_story_parts.clip|tower_porch_door", -- 916
			"gate_closed_door_leaf", -- 917
			(doorPanelL.x + doorPanelR.x) * 0.5, -- 918
			doorPanelR.y, -- 919
			math.max(2, doorPanelR.x - doorPanelL.x), -- 920
			math.max(2, doorTop.y - doorPanelR.y), -- 921
			{ -- 922
				anchorX = 0.5, -- 923
				anchorY = 0, -- 924
				layer = 4103, -- 925
				color = Color(156, 148, 140, 255), -- 926
				opacity = wallOp, -- 927
				smooth = true -- 928
			} -- 928
		) -- 928
	end -- 928
	local fgBeamAlpha = smoothstep(0.42, 0.95, m) * (1 - self.reunionPixelReturn) -- 934
	if fgBeamAlpha > 0.02 then -- 935
		local pRight = scene:project(thX + 318, 128, -54) -- 936
		worldArt:tryPlacePath( -- 937
			"assets/art/diorama_cutouts.clip|fg_pine_bough", -- 938
			"gate_fg_pine_right", -- 939
			pRight.x, -- 940
			pRight.y, -- 941
			cam:len(168), -- 942
			cam:len(108), -- 943
			{ -- 944
				anchorX = 0.5, -- 945
				anchorY = 0.5, -- 946
				facing = -1, -- 947
				color = Color(36, 48, 56, 255), -- 948
				opacity = 0.88 * fgBeamAlpha, -- 949
				smooth = true, -- 950
				layer = 5200 -- 951
			} -- 951
		) -- 951
	end -- 951
	return true -- 956
end -- 563
function GateTransitionPlugin.prototype.drawPropsOverlay(self, _fgDraw, _fgGlow, _worldArt, ctx) -- 959
	return self.active and ctx.p.phase ~= "gate-walk" -- 966
end -- 959
function GateTransitionPlugin.prototype.drawActorsOverlay(self, fgDraw, fgGlow, _worldArt, ctx) -- 969
	if not self.active then -- 975
		return -- 976
	end -- 976
	local p = ctx.p -- 978
	local view = ctx.view -- 979
	local cam = ctx.cam -- 980
	local tick = view.countElapsedTicks -- 981
	local cx = cam:sx(p.player.x) -- 982
	local by = cam:sy(p.player.y, p.player.depth) -- 983
	local H = cam:len(p.player.h) -- 984
	if p.phase == "gate-count" and tick >= 1080 and tick < view.countDurationTicks then -- 987
		local leanK = smoothstep(1080, 1130, tick) -- 988
		local doorSx = cam:sx(self.lockThresholdX) -- 989
		local headY = by + H * 0.8 -- 990
		local earPulse = 0.55 + 0.45 * math.sin(self.animTime * 2.2) -- 992
		fgGlow:drawArc( -- 993
			Vec2(doorSx + 4, headY), -- 994
			12 + (1 - earPulse) * 8, -- 995
			-38, -- 996
			38, -- 997
			1.1, -- 998
			Color( -- 999
				214, -- 999
				224, -- 999
				236, -- 999
				math.floor(78 * leanK * earPulse + 0.5) -- 999
			) -- 999
		) -- 999
		if tick >= 1260 then -- 1002
			local breathCycle = self.animTime * 0.7 % 1 -- 1003
			local bAlpha = math.sin(breathCycle * math.pi) * 0.48 -- 1004
			local bx = cx - 10 - breathCycle * 18 -- 1005
			local bY = headY - 4 + breathCycle * 6 -- 1006
			fillRadialGlow( -- 1007
				fgGlow, -- 1008
				bx, -- 1009
				bY, -- 1010
				12 + breathCycle * 10, -- 1011
				7 + breathCycle * 6, -- 1012
				Color( -- 1013
					220, -- 1013
					232, -- 1013
					244, -- 1013
					math.floor(110 * bAlpha + 0.5) -- 1013
				), -- 1013
				Color(180, 204, 228, 0), -- 1014
				12 -- 1015
			) -- 1015
		end -- 1015
	end -- 1015
	local isChildIdle = p.phase == "gate-count" and tick >= view.countDurationTicks and view.storyRoute ~= "soldier" -- 1021
	if isChildIdle then -- 1024
		local pouchX = cx + cam:len(6) -- 1025
		local pouchY = by + H * 0.48 -- 1026
		local pulse = 0.72 + 0.28 * math.sin(self.animTime * 2.4) -- 1027
		fillRadialGlow( -- 1028
			fgGlow, -- 1029
			pouchX, -- 1030
			pouchY, -- 1031
			18 * pulse, -- 1032
			18 * pulse, -- 1033
			Color( -- 1034
				236, -- 1034
				198, -- 1034
				128, -- 1034
				math.floor(64 * pulse + 0.5) -- 1034
			), -- 1034
			Color(220, 168, 86, 0), -- 1035
			12 -- 1036
		) -- 1036
		fgGlow:drawDot( -- 1038
			Vec2(pouchX, pouchY), -- 1038
			2.1, -- 1038
			toColor( -- 1038
				PALETTE.amberCore, -- 1038
				math.floor(190 * pulse + 0.5) -- 1038
			) -- 1038
		) -- 1038
	end -- 1038
	local isSoldierWait = view.storyRoute == "soldier" and not view.gateReunion.completed and (p.phase == "gate-wait" or p.phase == "gate-count" and view.gateReunion.active) -- 1042
	if isSoldierWait then -- 1045
		local wallSx = cam:sx(self.lockThresholdX + 2) -- 1046
		local knockY = by + H * 0.56 -- 1047
		local ringCycle = self.animTime * 0.85 % 1 -- 1048
		local r1 = 8 + ringCycle * 34 -- 1049
		local a1 = (1 - ringCycle) * 0.72 -- 1050
		fgGlow:drawRing( -- 1051
			Vec2(wallSx, knockY), -- 1051
			math.max(1, r1 - 1.5), -- 1051
			r1, -- 1051
			Color(0, 0, 0, 0), -- 1051
			1.3, -- 1051
			toColor(PALETTE.amber, 210 * a1) -- 1051
		) -- 1051
		local handX = cx - cam:len(10) -- 1053
		local handY = by + H * 0.62 + math.sin(self.animTime * 2.6) * 2 -- 1054
		fgDraw:drawSegment( -- 1055
			Vec2( -- 1055
				cx - cam:len(3), -- 1055
				by + H * 0.56 -- 1055
			), -- 1055
			Vec2(handX, handY), -- 1055
			2.4, -- 1055
			Color(230, 206, 182, 220) -- 1055
		) -- 1055
		fgGlow:drawDot( -- 1056
			Vec2(handX, handY), -- 1056
			2.4, -- 1056
			toColor(PALETTE.amberCore, 165) -- 1056
		) -- 1056
	end -- 1056
end -- 969
function GateTransitionPlugin.prototype.drawCutsceneOverlay(self, uiDraw, uiInkDraw, uiArt, _uiGlow, ctx) -- 1060
	if not self.active then -- 1067
		return false -- 1068
	end -- 1068
	local p = ctx.p -- 1070
	local view = ctx.view -- 1071
	local w = ctx.uiW -- 1072
	local h = ctx.uiH -- 1073
	if p.phase == "gate-walk" then -- 1076
		return false -- 1077
	end -- 1077
	local barH = math.floor(52 * (1 - self.reunionPixelReturn * 0.35) + 0.5) -- 1081
	uiDraw:drawRect( -- 1082
		Rect(0, h - barH, w, barH), -- 1082
		Color(8, 10, 16, 236) -- 1082
	) -- 1082
	uiDraw:drawRect( -- 1083
		Rect(0, 0, w, barH), -- 1083
		Color(8, 10, 16, 236) -- 1083
	) -- 1083
	uiInkDraw:drawSegment( -- 1084
		Vec2(0, h - barH), -- 1084
		Vec2(w, h - barH), -- 1084
		0.7, -- 1084
		toColor(PALETTE.silkDim, 68) -- 1084
	) -- 1084
	uiInkDraw:drawSegment( -- 1085
		Vec2(0, barH), -- 1085
		Vec2(w, barH), -- 1085
		0.7, -- 1085
		toColor(PALETTE.silkDim, 68) -- 1085
	) -- 1085
	local inCounting = p.phase == "gate-count" and view.countElapsedTicks < view.countDurationTicks -- 1088
	if inCounting and self.activeCountZh ~= "" then -- 1089
		local isBreathNum = view.countNumber == 19 -- 1090
		local fadeIn = smoothstep(0, 0.16, self.countCueAge) -- 1091
		local holdOut = 1 - smoothstep(isBreathNum and 2.1 or 1.15, isBreathNum and 2.85 or 1.65, self.countCueAge) -- 1092
		local numAlpha = clamp01(fadeIn * math.max(0.28, holdOut)) * (isBreathNum and 0.68 or 0.9) -- 1093
		local nx = w * 0.84 -- 1095
		local ny = h * 0.74 -- 1096
		drawMistCurve( -- 1097
			uiArt, -- 1097
			"gate_whisper_mist", -- 1097
			nx, -- 1097
			ny, -- 1097
			190, -- 1097
			44, -- 1097
			PALETTE.jadeMist, -- 1097
			0.18 * numAlpha, -- 1097
			0 -- 1097
		) -- 1097
		ctx.texts:put( -- 1098
			"banner", -- 1099
			self.activeCountZh, -- 1100
			nx, -- 1101
			ny + 6, -- 1102
			toColor(PALETTE.textBright), -- 1103
			0.5, -- 1104
			0.5, -- 1105
			"Center", -- 1106
			4, -- 1107
			numAlpha, -- 1108
			0.1 -- 1109
		) -- 1109
		local isChildCount = view.storyRoute ~= "soldier" -- 1112
		local whisperText = ("「" .. self.activeCountZh) .. "……」" -- 1113
		if view.countNumber == 18 then -- 1114
			whisperText = isChildCount and "「十八……哥？」" or "「十八……」" -- 1115
		elseif view.countNumber == 19 then -- 1116
			whisperText = isChildCount and "「……十、九……哥你在里头吗……」" or "「……十九……」" -- 1117
		elseif isChildCount and view.countNumber == 12 then -- 1118
			whisperText = "「十二……！」" -- 1119
		elseif isChildCount and view.countNumber == 14 then -- 1120
			whisperText = "「十四……里头怎么没声了……」" -- 1121
		end -- 1121
		local subW = math.max(320, #whisperText * 18 + 64) -- 1123
		drawSilkVeil( -- 1124
			uiDraw, -- 1124
			uiArt, -- 1124
			"gate_count_sub_veil", -- 1124
			w * 0.5, -- 1124
			26, -- 1124
			subW, -- 1124
			36, -- 1124
			PALETTE.inkWash, -- 1124
			0.76 * numAlpha, -- 1124
			-1 -- 1124
		) -- 1124
		ctx.texts:put( -- 1125
			"sm", -- 1125
			whisperText, -- 1125
			w * 0.5, -- 1125
			26, -- 1125
			toColor(view.countNumber >= 14 and isChildCount and PALETTE.textBright or PALETTE.textMid), -- 1125
			0.5, -- 1125
			0.5, -- 1125
			"Center", -- 1125
			1.2, -- 1125
			numAlpha, -- 1125
			0.08 -- 1125
		) -- 1125
		if isChildCount and self.behindGateCaption ~= "" and self.behindGateCaptionAge < 1.9 then -- 1127
			local capA = smoothstep(0, 0.14, self.behindGateCaptionAge) * (1 - smoothstep(1.25, 1.9, self.behindGateCaptionAge)) -- 1128
			if capA > 0.02 then -- 1129
				drawSilkVeil( -- 1130
					uiDraw, -- 1130
					uiArt, -- 1130
					"gate_behind_sfx_veil", -- 1130
					w * 0.24, -- 1130
					h - barH - 28, -- 1130
					224, -- 1130
					28, -- 1130
					PALETTE.inkWarm, -- 1130
					0.74 * capA, -- 1130
					0 -- 1130
				) -- 1130
				ctx.texts:put( -- 1131
					"xs", -- 1131
					self.behindGateCaption, -- 1131
					w * 0.24, -- 1131
					h - barH - 28, -- 1131
					toColor(PALETTE.amberCore), -- 1131
					0.5, -- 1131
					0.5, -- 1131
					"Center", -- 1131
					1.2, -- 1131
					0.94 * capA, -- 1131
					0.08 -- 1131
				) -- 1131
			end -- 1131
		end -- 1131
		return true -- 1134
	end -- 1134
	local isChildDone = p.phase == "gate-count" and view.countElapsedTicks >= view.countDurationTicks and view.storyRoute ~= "soldier" -- 1138
	if isChildDone then -- 1141
		local age = self.g04LineAge >= 0 and self.g04LineAge or 0.6 -- 1142
		local secondBeat = age >= 2.55 -- 1143
		local lineText = secondBeat and "「……哥只是腿疼走得慢。我先去北塔等你。」" or "「……二十了。哥？你怎么还不出来……」" -- 1144
		local lineAlpha = secondBeat and smoothstep(2.55, 2.85, age) * (1 - smoothstep(5.8, 7.2, age)) or smoothstep(0, 0.25, age) * (1 - smoothstep(2.25, 2.55, age)) -- 1147
		if lineAlpha > 0.02 then -- 1150
			drawSilkVeil( -- 1151
				uiDraw, -- 1151
				uiArt, -- 1151
				"gate_g04_veil", -- 1151
				w * 0.5, -- 1151
				26, -- 1151
				560, -- 1151
				38, -- 1151
				PALETTE.inkWash, -- 1151
				0.8 * lineAlpha, -- 1151
				-1 -- 1151
			) -- 1151
			drawHairline( -- 1152
				uiInkDraw, -- 1152
				uiArt, -- 1152
				"gate_g04_line", -- 1152
				w * 0.5, -- 1152
				44, -- 1152
				380, -- 1152
				secondBeat and PALETTE.silkDim or PALETTE.rougeSoft, -- 1152
				0.52 * lineAlpha, -- 1152
				true, -- 1152
				2 -- 1152
			) -- 1152
			ctx.texts:put( -- 1153
				"sm", -- 1154
				lineText, -- 1155
				w * 0.5, -- 1156
				26, -- 1157
				toColor(PALETTE.textBright), -- 1158
				0.5, -- 1159
				0.5, -- 1160
				"Center", -- 1161
				1.1, -- 1162
				lineAlpha, -- 1163
				0.08 -- 1164
			) -- 1164
		end -- 1164
		if view.assistHintsEnabled then -- 1167
			ctx.texts:put( -- 1168
				"xs", -- 1169
				getActiveTarget():adaptHintSentence("松开后重新按方向键迈步", ctx.input.inputMode, ctx.input.gamepadLayout), -- 1170
				w * 0.5, -- 1171
				h - 26, -- 1172
				toColor(PALETTE.textDim), -- 1173
				0.5, -- 1174
				0.5, -- 1175
				"Center", -- 1176
				1.2, -- 1177
				0.78, -- 1178
				0.08 -- 1179
			) -- 1179
		end -- 1179
		return true -- 1182
	end -- 1182
	return true -- 1186
end -- 1060
function ____exports.createGateTransitionPlugin() -- 1190
	return __TS__New(____exports.GateTransitionPlugin) -- 1191
end -- 1190
return ____exports -- 1190
