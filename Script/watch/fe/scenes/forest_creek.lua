-- [ts]: forest_creek.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
local __TS__New = ____lualib.__TS__New -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 18
local Color = ____Dora.Color -- 18
local Content = ____Dora.Content -- 18
local Rect = ____Dora.Rect -- 18
local Vec2 = ____Dora.Vec2 -- 18
local ____rooms = require("Script.watch.rooms") -- 20
local FOREST_BUSH_ZONES = ____rooms.FOREST_BUSH_ZONES -- 20
local ____lowpoly = require("Script.watch.fe.renderer.lowpoly") -- 24
local DIORAMA_TEX_CLIP = ____lowpoly.DIORAMA_TEX_CLIP -- 25
local FOREST_CREEK_LIGHT = ____lowpoly.FOREST_CREEK_LIGHT -- 26
local LP_BUCKET = ____lowpoly.LP_BUCKET -- 27
local LowpolyScene = ____lowpoly.LowpolyScene -- 30
local MING_MATERIALS = ____lowpoly.MING_MATERIALS -- 31
local clamp01 = ____lowpoly.clamp01 -- 32
local projectWorld3D = ____lowpoly.projectWorld3D -- 33
local smoothstep = ____lowpoly.smoothstep -- 34
local vec3 = ____lowpoly.vec3 -- 35
local ____theme = require("Script.watch.fe.theme") -- 37
local fillRadialGlow = ____theme.fillRadialGlow -- 38
local fillVGradRect = ____theme.fillVGradRect -- 39
local lerpRGBA = ____theme.lerpRGBA -- 40
local rgba = ____theme.rgba -- 41
local toColor = ____theme.toColor -- 42
local CHILD_AUDIO_ROOT = "assets/audio/child/" -- 45
--- 林径枯枝集群位置（段内 X）
local TWIG_OFFSETS = {235, 455, 865, 1115} -- 48
local MAT_MOSS_GROUND = { -- 73
	base = rgba(44, 58, 52, 255), -- 74
	edge = rgba(108, 134, 122, 115), -- 75
	minShade = 0.28, -- 76
	rimBoost = 0.2, -- 77
	bottomAo = 0.32, -- 78
	texture = DIORAMA_TEX_CLIP .. "ming_stone", -- 79
	textureTint = rgba(132, 154, 142, 255), -- 80
	subdivX = 4, -- 81
	subdivY = 2 -- 82
} -- 82
local MAT_PINE_TRUNK = { -- 85
	base = rgba(46, 38, 34, 255), -- 86
	edge = rgba(98, 92, 86, 100), -- 87
	minShade = 0.24, -- 88
	rimBoost = 0.16, -- 89
	bottomAo = 0.38, -- 90
	texture = DIORAMA_TEX_CLIP .. "ming_timber", -- 91
	textureTint = rgba(126, 112, 102, 255), -- 92
	subdivX = 2, -- 93
	subdivY = 3 -- 94
} -- 94
local MAT_PINE_NEEDLE = { -- 97
	base = rgba(24, 42, 38, 255), -- 98
	edge = rgba(78, 108, 98, 105), -- 99
	minShade = 0.22, -- 100
	rimBoost = 0.18, -- 101
	bottomAo = 0.36 -- 102
} -- 102
local MAT_ROOT_ARCH = { -- 105
	base = rgba(58, 46, 38, 255), -- 106
	edge = rgba(146, 134, 116, 130), -- 107
	minShade = 0.26, -- 108
	rimBoost = 0.24, -- 109
	bottomAo = 0.34, -- 110
	texture = DIORAMA_TEX_CLIP .. "ming_timber", -- 111
	textureTint = rgba(146, 126, 108, 255), -- 112
	subdivX = 2, -- 113
	subdivY = 2 -- 114
} -- 114
local MAT_CANAL_STONE = { -- 117
	base = rgba(68, 78, 86, 255), -- 118
	edge = rgba(164, 186, 198, 145), -- 119
	minShade = 0.3, -- 120
	rimBoost = 0.28, -- 121
	bottomAo = 0.28, -- 122
	texture = DIORAMA_TEX_CLIP .. "ming_stone", -- 123
	textureTint = rgba(168, 184, 196, 255), -- 124
	subdivX = 2, -- 125
	subdivY = 2 -- 126
} -- 126
local MAT_GRASS_BACK = { -- 129
	base = rgba(36, 56, 50, 255), -- 130
	edge = rgba(96, 128, 116, 105), -- 131
	minShade = 0.28, -- 132
	rimBoost = 0.16, -- 133
	bottomAo = 0.32 -- 134
} -- 134
local MAT_CREEK_WATER = { -- 137
	base = rgba(24, 38, 48, 255), -- 138
	edge = rgba(120, 152, 168, 90), -- 139
	minShade = 0.44, -- 140
	rimBoost = 0.22, -- 141
	bottomAo = 0.1, -- 142
	texture = DIORAMA_TEX_CLIP .. "ming_water", -- 143
	textureTint = rgba(188, 212, 224, 255), -- 144
	subdivX = 6, -- 145
	subdivY = 3 -- 146
} -- 146
local MAT_TWIG = { -- 149
	base = rgba(114, 92, 68, 255), -- 150
	edge = rgba(188, 166, 134, 190), -- 151
	minShade = 0.3, -- 152
	rimBoost = 0.26, -- 153
	bottomAo = 0.2 -- 154
} -- 154
local function drawUiTri(uiDraw, p0, p1, p2, c0, c1, c2, invScale) -- 157
	uiDraw:drawVertices({ -- 167
		{ -- 168
			Vec2(p0.x * invScale, p0.y * invScale), -- 168
			c0 -- 168
		}, -- 168
		{ -- 169
			Vec2(p1.x * invScale, p1.y * invScale), -- 169
			c1 -- 169
		}, -- 169
		{ -- 170
			Vec2(p2.x * invScale, p2.y * invScale), -- 170
			c2 -- 170
		} -- 170
	}) -- 170
end -- 157
local function drawUiQuad(uiDraw, p0, p1, p2, p3, cBot, cTop, invScale) -- 174
	local v0 = Vec2(p0.x * invScale, p0.y * invScale) -- 184
	local v1 = Vec2(p1.x * invScale, p1.y * invScale) -- 185
	local v2 = Vec2(p2.x * invScale, p2.y * invScale) -- 186
	local v3 = Vec2(p3.x * invScale, p3.y * invScale) -- 187
	uiDraw:drawVertices({{v0, cBot}, {v1, cBot}, {v2, cTop}}) -- 188
	uiDraw:drawVertices({{v0, cBot}, {v2, cTop}, {v3, cTop}}) -- 193
end -- 174
____exports.ForestCreekScene = __TS__Class() -- 200
local ForestCreekScene = ____exports.ForestCreekScene -- 200
ForestCreekScene.name = "ForestCreekScene" -- 200
function ForestCreekScene.prototype.____constructor(self) -- 200
	self.animTime = 0 -- 201
	self.active = false -- 202
	self.ripplePhase = 0 -- 203
	self.creekReveal = 0 -- 204
	self.creekWaterVol = 0 -- 205
	self.twigSnapCount = 0 -- 207
	self.twigTriggered = {} -- 208
	self.xiaomanListenTimer = 0 -- 209
	self.xiaomanListenDir = 1 -- 210
	self.prevDogState = "patrol" -- 212
	self.dogAlertCount = 0 -- 213
	self.dogStepCount = 0 -- 214
	self.dogStepAccum = 0 -- 215
	self.prevDogX = 0 -- 216
	self.splinters = {} -- 218
	self.rng = 9417 -- 219
	self.proj = { -- 221
		morph = 1, -- 222
		focal = 405, -- 223
		vpFracX = 0.54, -- 224
		vpFracY = 0.5, -- 225
		vpOffsetX = 0, -- 226
		vpOffsetY = 0, -- 227
		baseDepth = 0 -- 228
	} -- 228
end -- 200
function ForestCreekScene.prototype.reset(self) -- 231
	self.animTime = 0 -- 232
	self.active = false -- 233
	self.ripplePhase = 0 -- 234
	self.creekReveal = 0 -- 235
	self.creekWaterVol = 0 -- 236
	self.twigSnapCount = 0 -- 237
	self.twigTriggered = {} -- 238
	self.xiaomanListenTimer = 0 -- 239
	self.xiaomanListenDir = 1 -- 240
	self.prevDogState = "patrol" -- 241
	self.dogAlertCount = 0 -- 242
	self.dogStepCount = 0 -- 243
	self.dogStepAccum = 0 -- 244
	self.prevDogX = 0 -- 245
	self.splinters = {} -- 246
end -- 231
function ForestCreekScene.prototype.rand(self) -- 249
	self.rng = (self.rng * 1664525 + 1013904223) % 4294967296 -- 250
	return self.rng / 4294967296 -- 251
end -- 249
function ForestCreekScene.prototype.getProjection(self) -- 254
	return self.proj -- 255
end -- 254
function ForestCreekScene.prototype.getDebugState(self, p) -- 258
	local px = p ~= nil and p.player.x or 0 -- 259
	local ox = p ~= nil and p.ox or 0 -- 260
	local reflectionVisible = self.active and px >= ox + 1140 -- 261
	local trueLampVisible = self.active and self.creekReveal >= 0.35 -- 262
	return { -- 263
		active = self.active, -- 264
		twigSnapCount = self.twigSnapCount, -- 265
		xiaomanListenTimer = self.xiaomanListenTimer, -- 266
		dogAlertCount = self.dogAlertCount, -- 267
		dogStepCount = self.dogStepCount, -- 268
		creekReveal = self.creekReveal, -- 269
		ripplePhase = self.ripplePhase, -- 270
		trueLampVisible = trueLampVisible, -- 271
		reflectionVisible = reflectionVisible, -- 272
		creekWaterVol = self.creekWaterVol -- 273
	} -- 273
end -- 258
function ForestCreekScene.prototype.update(self, ctx) -- 277
	local p = ctx.p -- 278
	self.active = true -- 279
	local ox = p.ox -- 280
	ctx.cam:setAnchorLock(nil) -- 283
	self.creekReveal = smoothstep(ox + 1310, ox + 1435, p.player.x) -- 286
	if not ctx.paused and ctx.worldDt > 0 then -- 286
		local dt = ctx.worldDt -- 289
		self.animTime = self.animTime + dt -- 290
		self.ripplePhase = self.ripplePhase + dt * 2.4 -- 292
		if self.xiaomanListenTimer > 0 then -- 292
			self.xiaomanListenTimer = math.max(0, self.xiaomanListenTimer - dt) -- 295
		end -- 295
		local movingFast = not p.player.crouch and (math.abs(p.player.vx) > 10 or not p.player.onGround) -- 299
		local i = 0 -- 300
		do -- 300
			i = 0 -- 301
			while i < #TWIG_OFFSETS do -- 301
				local tx = ox + TWIG_OFFSETS[i + 1] -- 302
				local lastSnapAt = self.twigTriggered[i] or -99 -- 303
				if movingFast and math.abs(p.player.x - tx) <= 18 and p.player.y <= 8 and self.animTime - lastSnapAt > 2.4 then -- 303
					self.twigTriggered[i] = self.animTime -- 305
					self:triggerTwigSnap(ctx, tx, p.dogX >= p.player.x and 1 or -1) -- 306
				end -- 306
				i = i + 1 -- 301
			end -- 301
		end -- 301
		if p.room.story ~= nil and p.room.story.dog ~= nil then -- 301
			if p.dogState == "ear" and self.prevDogState ~= "ear" then -- 301
				self.dogAlertCount = self.dogAlertCount + 1 -- 313
				self:triggerTwigSnap(ctx, p.player.x, p.dogX >= p.player.x and 1 or -1) -- 314
				ctx.audio:playOnce( -- 315
					(("fe04:forest:dog_alert:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(self.dogAlertCount), -- 316
					"sfx", -- 317
					CHILD_AUDIO_ROOT .. "dog_alert.wav", -- 318
					0.82, -- 319
					"fe04:forest:dog_alert", -- 320
					p.ticks, -- 321
					-1, -- 321
					{pan = ctx.audio:panForWorldX(p.dogX)} -- 323
				) -- 323
			elseif p.dogState == "chase" and self.prevDogState ~= "chase" then -- 323
				self.dogAlertCount = self.dogAlertCount + 1 -- 326
				local chasePath = Content:exist("assets/audio/foley/dog_chase_bark.wav") and "assets/audio/foley/dog_chase_bark.wav" or CHILD_AUDIO_ROOT .. "dog_alert.wav" -- 327
				ctx.audio:playOnce( -- 330
					(("fe04:forest:dog_chase:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(self.dogAlertCount), -- 331
					"sfx", -- 332
					chasePath, -- 333
					0.9, -- 334
					"fe04:forest:dog_chase", -- 335
					p.ticks, -- 336
					-1, -- 336
					{pan = ctx.audio:panForWorldX(p.dogX)} -- 338
				) -- 338
			end -- 338
			local dogDx = math.abs(p.dogX - self.prevDogX) -- 342
			if dogDx > 0.01 and (p.dogState == "patrol" or p.dogState == "chase" or p.dogState == "back") then -- 342
				self.dogStepAccum = self.dogStepAccum + dogDx -- 344
				local stepStride = p.dogState == "chase" and 28 or 42 -- 345
				if self.dogStepAccum >= stepStride then -- 345
					self.dogStepAccum = 0 -- 347
					local dist = math.abs(p.player.x - p.dogX) -- 348
					if dist < 420 then -- 348
						self.dogStepCount = self.dogStepCount + 1 -- 350
						local vol = 0.24 + 0.48 * clamp01(1 - dist / 420) -- 351
						ctx.audio:playOnce( -- 352
							(("fe04:forest:dog_step:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(self.dogStepCount), -- 353
							"sfx", -- 354
							CHILD_AUDIO_ROOT .. "dog_step.wav", -- 355
							vol, -- 356
							"fe04:forest:dog_step", -- 357
							p.ticks, -- 358
							-1, -- 358
							{pan = ctx.audio:panForWorldX(p.dogX)} -- 360
						) -- 360
					end -- 360
				end -- 360
			end -- 360
			self.prevDogX = p.dogX -- 365
			self.prevDogState = p.dogState -- 366
		end -- 366
		local w = 0 -- 370
		do -- 370
			i = 0 -- 371
			while i < #self.splinters do -- 371
				local sp = self.splinters[i + 1] -- 372
				sp.life = sp.life - dt -- 373
				if sp.life > 0 then -- 373
					sp.vy = sp.vy - 320 * dt -- 375
					sp.x = sp.x + sp.vx * dt -- 376
					sp.y = sp.y + sp.vy * dt -- 377
					if sp.y < 0 then -- 377
						sp.y = 0 -- 379
						sp.vy = 0 -- 380
						sp.vx = sp.vx * 0.4 -- 381
					end -- 381
					self.splinters[w + 1] = sp -- 383
					w = w + 1 -- 384
				end -- 384
				i = i + 1 -- 371
			end -- 371
		end -- 371
		__TS__ArraySetLength(self.splinters, w) -- 371
		local creekApproach = smoothstep(ox + 1140, ox + 1410, p.player.x) -- 390
		local windVol = 0.34 * (1 - creekApproach * 0.42) -- 391
		self.creekWaterVol = 0.02 + 0.54 * creekApproach -- 392
		ctx.audio:playLoop( -- 393
			"fe04_forest_wind", -- 393
			"wind", -- 393
			CHILD_AUDIO_ROOT .. "forest_wind_loop.ogg", -- 393
			windVol, -- 393
			p.ticks -- 393
		) -- 393
		if creekApproach > 0.02 then -- 393
			ctx.audio:playLoop( -- 395
				"fe04_creek_water", -- 395
				"water", -- 395
				CHILD_AUDIO_ROOT .. "creek_loop.ogg", -- 395
				self.creekWaterVol, -- 395
				p.ticks -- 395
			) -- 395
		else -- 395
			ctx.audio:stopLoop("fe04_creek_water", 0.25) -- 397
		end -- 397
	end -- 397
	self.proj = { -- 401
		morph = 1, -- 402
		focal = 405, -- 403
		vpFracX = 0.54, -- 404
		vpFracY = 0.5, -- 405
		vpOffsetX = math.sin(self.animTime * 0.55) * 1.8, -- 406
		vpOffsetY = math.cos(self.animTime * 0.72) * 1.2, -- 407
		baseDepth = 0 -- 408
	} -- 408
end -- 277
function ForestCreekScene.prototype.triggerTwigSnap(self, ctx, worldX, listenDir) -- 412
	self.twigSnapCount = self.twigSnapCount + 1 -- 413
	self.xiaomanListenTimer = 0.52 -- 414
	self.xiaomanListenDir = listenDir >= 0 and 1 or -1 -- 415
	ctx.audio:playOnce( -- 416
		(("fe04:forest:twig:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(self.twigSnapCount), -- 417
		"sfx", -- 418
		CHILD_AUDIO_ROOT .. "twig_snap.wav", -- 419
		0.84, -- 420
		"fe04:forest:twig_snap", -- 421
		ctx.p.ticks, -- 422
		-1, -- 422
		{pan = ctx.audio:panForWorldX(worldX)} -- 424
	) -- 424
	local i = 0 -- 426
	do -- 426
		i = 0 -- 427
		while i < 6 do -- 427
			local ang = (0.2 + self:rand() * 0.6) * math.pi -- 428
			local spd = 45 + self:rand() * 75 -- 429
			local ____self_splinters_0 = self.splinters -- 429
			____self_splinters_0[#____self_splinters_0 + 1] = { -- 430
				x = worldX + (self:rand() - 0.5) * 10, -- 431
				y = 2, -- 432
				vx = math.cos(ang) * spd * (self:rand() > 0.5 and 1 or -1), -- 433
				vy = math.sin(ang) * spd, -- 434
				len = 3.5 + self:rand() * 3.5, -- 435
				life = 0.38 + self:rand() * 0.22, -- 436
				maxLife = 0.6 -- 437
			} -- 437
			i = i + 1 -- 427
		end -- 427
	end -- 427
end -- 412
function ForestCreekScene.prototype.drawBackdrop(self, bgDraw, bgGlow, _backdropArt, ctx) -- 442
	local p = ctx.p -- 448
	local cam = ctx.cam -- 449
	local ox = p.ox -- 450
	local w = cam.viewW -- 451
	local h = cam.viewH -- 452
	local dawn = smoothstep(ox + 1120, ox + 1460, p.player.x) -- 455
	local skyTop = lerpRGBA( -- 456
		rgba(8, 14, 18, 255), -- 456
		rgba(16, 26, 38, 255), -- 456
		dawn -- 456
	) -- 456
	local skyMid = lerpRGBA( -- 457
		rgba(16, 28, 32, 255), -- 457
		rgba(32, 46, 62, 255), -- 457
		dawn -- 457
	) -- 457
	local skyHor = lerpRGBA( -- 458
		rgba(28, 44, 48, 255), -- 458
		rgba(62, 78, 94, 255), -- 458
		dawn -- 458
	) -- 458
	local splitY = h * 0.46 -- 459
	fillVGradRect( -- 460
		bgDraw, -- 460
		0, -- 460
		splitY, -- 460
		w, -- 460
		h - splitY, -- 460
		toColor(skyMid), -- 460
		toColor(skyTop) -- 460
	) -- 460
	fillVGradRect( -- 461
		bgDraw, -- 461
		0, -- 461
		0, -- 461
		w, -- 461
		splitY, -- 461
		toColor(skyHor), -- 461
		toColor(skyMid) -- 461
	) -- 461
	local scene = __TS__New(LowpolyScene, cam, self.proj, FOREST_CREEK_LIGHT) -- 463
	scene:addDistantRidge( -- 466
		{ -- 467
			{x = ox - 180, y = 128}, -- 468
			{x = ox + 220, y = 186}, -- 469
			{x = ox + 620, y = 152}, -- 470
			{x = ox + 1040, y = 204}, -- 471
			{x = ox + 1420, y = 168}, -- 472
			{x = ox + 1780, y = 196} -- 473
		}, -- 473
		-40, -- 473
		460, -- 476
		MING_MATERIALS.distantHill, -- 477
		{bucket = LP_BUCKET.BACKDROP} -- 478
	) -- 478
	local treeXs = { -- 482
		80, -- 482
		210, -- 482
		360, -- 482
		510, -- 482
		670, -- 482
		840, -- 482
		1010, -- 482
		1180, -- 482
		1290 -- 482
	} -- 482
	local i = 0 -- 483
	do -- 483
		i = 0 -- 484
		while i < #treeXs do -- 484
			local tx = ox + treeXs[i + 1] -- 485
			local tz = 185 + i % 3 * 42 -- 486
			local useB = i % 2 == 1 -- 487
			local framePath = useB and "assets/art/diorama_cutouts.clip|pine_gnarled_b" or "assets/art/diorama_cutouts.clip|pine_gnarled_a" -- 488
			local treeH = 215 + i % 3 * 26 -- 491
			local treeW = useB and treeH * (308 / 364) or treeH * (400 / 310) -- 492
			local depthDim = math.max(0.45, 1 - (tz - 170) / 360) -- 493
			scene:addCutout3D( -- 494
				framePath, -- 494
				tx, -- 494
				-12, -- 494
				tz, -- 494
				treeW, -- 494
				treeH, -- 494
				{ -- 494
					bucket = LP_BUCKET.BACKDROP, -- 495
					facing = i % 3 == 0 and -1 or 1, -- 496
					anchorX = 0.5, -- 497
					anchorY = 0, -- 498
					color = rgba( -- 499
						math.floor(92 * depthDim + 18 + 0.5), -- 500
						math.floor(118 * depthDim + 24 + 0.5), -- 501
						math.floor(124 * depthDim + 28 + 0.5), -- 502
						255 -- 503
					), -- 503
					opacity = 0.92, -- 505
					sortBias = 0.04 + i % 3 * 0.01 -- 506
				} -- 506
			) -- 506
			i = i + 1 -- 484
		end -- 484
	end -- 484
	local towerX = ox + 1525 -- 511
	scene:addCutout3D( -- 512
		"assets/art/diorama_cutouts.clip|north_tower_distant", -- 513
		towerX, -- 514
		34, -- 515
		340, -- 516
		126, -- 517
		162, -- 518
		{ -- 519
			bucket = LP_BUCKET.BACKDROP, -- 520
			anchorX = 0.5, -- 521
			anchorY = 0, -- 522
			color = rgba(154, 174, 192, 255), -- 523
			opacity = 0.95, -- 524
			sortBias = 0.14 -- 525
		} -- 525
	) -- 525
	scene:addFogBand( -- 530
		ox - 160, -- 530
		ox + 1780, -- 530
		-30, -- 530
		148, -- 530
		250, -- 530
		rgba(28, 42, 48, 255), -- 530
		0.62, -- 530
		0.06, -- 530
		{bucket = LP_BUCKET.BACKDROP} -- 530
	) -- 530
	scene:flush(bgDraw, bgGlow, ctx.dioramaBg) -- 534
	local lampPulse = 0.84 + 0.16 * math.sin(self.animTime * 2.3) -- 537
	local lampPt = projectWorld3D( -- 538
		towerX - 4, -- 538
		146, -- 538
		330, -- 538
		cam, -- 538
		self.proj -- 538
	) -- 538
	fillRadialGlow( -- 539
		bgGlow, -- 540
		lampPt.x, -- 541
		lampPt.y, -- 542
		42 * lampPulse, -- 543
		42 * lampPulse, -- 544
		Color( -- 545
			246, -- 545
			208, -- 545
			134, -- 545
			math.floor(115 * lampPulse + 0.5) -- 545
		), -- 545
		Color(232, 176, 86, 0), -- 546
		16 -- 547
	) -- 547
	bgDraw:drawRect( -- 549
		Rect(lampPt.x - 3.5, lampPt.y - 5.5, 7, 11), -- 549
		Color(255, 232, 174, 240) -- 549
	) -- 549
	bgGlow:drawDot( -- 550
		Vec2(lampPt.x, lampPt.y), -- 550
		3.4, -- 550
		Color(255, 246, 218, 250) -- 550
	) -- 550
	return true -- 552
end -- 442
function ForestCreekScene.prototype.drawWorld(self, fgDraw, fgGlow, _worldArt, ctx) -- 555
	local p = ctx.p -- 561
	local cam = ctx.cam -- 562
	local ox = p.ox -- 563
	local scene = __TS__New(LowpolyScene, cam, self.proj, FOREST_CREEK_LIGHT) -- 564
	scene:addBox({ -- 567
		x0 = ox - 40, -- 568
		x1 = ox + 1190, -- 569
		y0 = -52, -- 570
		y1 = 0, -- 571
		z0 = -26, -- 572
		z1 = 92, -- 573
		material = MAT_MOSS_GROUND, -- 574
		bucket = LP_BUCKET.MIDGROUND, -- 575
		highlightTopEdge = true, -- 576
		edgeWidth = 0.7 -- 577
	}) -- 577
	scene:addBox({ -- 580
		x0 = ox + 1180, -- 581
		x1 = ox + 1620, -- 582
		y0 = -14, -- 583
		y1 = 0, -- 584
		z0 = -10, -- 585
		z1 = 24, -- 586
		material = MING_MATERIALS.mingStoneStep, -- 587
		bucket = LP_BUCKET.WALK_DECK, -- 588
		highlightTopEdge = true, -- 589
		edgeWidth = 0.9 -- 590
	}) -- 590
	scene:addWavingQuad3D( -- 593
		vec3(ox + 1170, -6, -44), -- 594
		vec3(ox + 1640, -6, -44), -- 595
		vec3(ox + 1640, -2, -10), -- 596
		vec3(ox + 1170, -2, -10), -- 597
		MAT_CREEK_WATER, -- 598
		{ -- 599
			ampX = 3.4, -- 599
			ampY = 1.4, -- 599
			phase = self.ripplePhase, -- 599
			freqU = 5.2, -- 599
			freqV = 3.1, -- 599
			pin = "none" -- 599
		}, -- 599
		{bucket = LP_BUCKET.WALK_DECK, sortBias = 0.08, subdivX = 6, subdivY = 3} -- 600
	) -- 600
	scene:addWavingQuad3D( -- 602
		vec3(ox + 1170, -2, 24), -- 603
		vec3(ox + 1660, -2, 24), -- 604
		vec3(ox + 1660, 4, 196), -- 605
		vec3(ox + 1170, 4, 196), -- 606
		MAT_CREEK_WATER, -- 607
		{ -- 608
			ampX = 4.2, -- 608
			ampY = 1.6, -- 608
			phase = self.ripplePhase * 0.88 + 1.2, -- 608
			freqU = 6.4, -- 608
			freqV = 3.6, -- 608
			pin = "none" -- 608
		}, -- 608
		{bucket = LP_BUCKET.MIDGROUND, sortBias = 0.04, subdivX = 6, subdivY = 4} -- 609
	) -- 609
	local midTrunks = { -- 613
		150, -- 613
		415, -- 613
		650, -- 613
		910, -- 613
		1255 -- 613
	} -- 613
	local i = 0 -- 614
	do -- 614
		i = 0 -- 615
		while i < #midTrunks do -- 615
			local tx = ox + midTrunks[i + 1] -- 616
			local tz = 42 + i % 2 * 18 -- 617
			local useB = i % 2 == 0 -- 618
			local framePath = useB and "assets/art/diorama_cutouts.clip|pine_gnarled_b" or "assets/art/diorama_cutouts.clip|pine_gnarled_a" -- 619
			local treeH = 228 + i % 2 * 24 -- 622
			local treeW = useB and treeH * (308 / 364) or treeH * (400 / 310) -- 623
			scene:addCutout3D( -- 624
				framePath, -- 624
				tx, -- 624
				-8, -- 624
				tz, -- 624
				treeW, -- 624
				treeH, -- 624
				{ -- 624
					bucket = LP_BUCKET.MIDGROUND, -- 625
					facing = i % 2 == 0 and 1 or -1, -- 626
					anchorX = 0.5, -- 627
					anchorY = 0, -- 628
					color = rgba(142, 164, 168, 255), -- 629
					opacity = 0.96, -- 630
					sortBias = 0.06 -- 631
				} -- 631
			) -- 631
			i = i + 1 -- 615
		end -- 615
	end -- 615
	do -- 615
		i = 0 -- 636
		while i < #p.room.stairs do -- 636
			local st = p.room.stairs[i + 1] -- 637
			scene:addBox({ -- 638
				x0 = st.x0, -- 639
				x1 = st.x1, -- 640
				y0 = 0, -- 641
				y1 = st.y1, -- 642
				z0 = -14, -- 643
				z1 = 42, -- 644
				material = i == 1 and MAT_ROOT_ARCH or MING_MATERIALS.mingStoneStep, -- 645
				bucket = LP_BUCKET.WALK_DECK, -- 646
				highlightTopEdge = true, -- 647
				edgeWidth = 0.9 -- 648
			}) -- 648
			i = i + 1 -- 636
		end -- 636
	end -- 636
	scene:addCutout3D( -- 654
		"assets/art/diorama_cutouts.clip|root_archway", -- 655
		ox + 348, -- 656
		-4, -- 656
		18, -- 658
		148, -- 659
		100, -- 660
		{ -- 661
			bucket = LP_BUCKET.MIDGROUND, -- 662
			anchorX = 0.5, -- 663
			anchorY = 0, -- 664
			color = rgba(176, 194, 186, 255), -- 665
			opacity = 0.98, -- 666
			sortBias = 0.14 -- 667
		} -- 667
	) -- 667
	scene:addBox({ -- 671
		x0 = ox + 690, -- 672
		x1 = ox + 810, -- 673
		y0 = -10, -- 674
		y1 = 5, -- 675
		z0 = 26, -- 676
		z1 = 60, -- 677
		material = MAT_CANAL_STONE, -- 678
		bucket = LP_BUCKET.MIDGROUND, -- 679
		highlightTopEdge = true, -- 680
		edgeWidth = 0.9 -- 681
	}) -- 681
	scene:addQuad3D( -- 683
		vec3(ox + 706, 5, 28), -- 684
		vec3(ox + 742, 5, 28), -- 685
		vec3(ox + 736, 20, 44), -- 686
		vec3(ox + 700, 18, 44), -- 687
		MAT_CANAL_STONE, -- 688
		{bucket = LP_BUCKET.MIDGROUND, sortBias = 0.22, edgeWidth = 1} -- 689
	) -- 689
	do -- 689
		i = 0 -- 693
		while i < #FOREST_BUSH_ZONES do -- 693
			local bz = FOREST_BUSH_ZONES[i + 1] -- 694
			self:buildGrassCluster( -- 695
				scene, -- 695
				ox + bz.x0, -- 695
				ox + bz.x1, -- 695
				0, -- 695
				36, -- 695
				8 -- 695
			) -- 695
			i = i + 1 -- 693
		end -- 693
	end -- 693
	do -- 693
		i = 0 -- 697
		while i < #p.room.solids do -- 697
			local s = p.room.solids[i + 1] -- 698
			if s.x >= ox + 1500 then -- 698
				scene:addBox({ -- 701
					x0 = s.x, -- 702
					x1 = s.x + s.w, -- 703
					y0 = s.y, -- 704
					y1 = s.y + s.h, -- 705
					z0 = 10, -- 706
					z1 = 72, -- 707
					material = MING_MATERIALS.mingBrickDark, -- 708
					bucket = LP_BUCKET.MIDGROUND, -- 709
					highlightTopEdge = true -- 710
				}) -- 710
			end -- 710
			i = i + 1 -- 697
		end -- 697
	end -- 697
	do -- 697
		i = 0 -- 716
		while i < #TWIG_OFFSETS do -- 716
			local tx = ox + TWIG_OFFSETS[i + 1] -- 717
			scene:addTri3D( -- 718
				vec3(tx - 12, 0.8, -5), -- 719
				vec3(tx + 12, 0.8, -3), -- 720
				vec3(tx + 3, 6.2, 2), -- 721
				MAT_TWIG, -- 722
				{bucket = LP_BUCKET.PROP, sortBias = 0.15, edgeWidth = 1} -- 723
			) -- 723
			scene:addTri3D( -- 725
				vec3(tx - 8, 0.8, 3), -- 726
				vec3(tx + 14, 0.8, 5), -- 727
				vec3(tx - 2, 5.2, -2), -- 728
				MAT_TWIG, -- 729
				{bucket = LP_BUCKET.PROP, sortBias = 0.16, edgeWidth = 0.9} -- 730
			) -- 730
			i = i + 1 -- 716
		end -- 716
	end -- 716
	scene:addContactShadow( -- 735
		p.player.x, -- 735
		p.player.y, -- 735
		14, -- 735
		10, -- 735
		0.8, -- 735
		{bucket = LP_BUCKET.PROP, sortBias = 0.45} -- 735
	) -- 735
	if p.room.story ~= nil and p.room.story.dog ~= nil then -- 735
		scene:addContactShadow( -- 737
			p.dogX, -- 737
			0, -- 737
			18, -- 737
			11, -- 737
			0.82, -- 737
			{bucket = LP_BUCKET.PROP, sortBias = 0.44} -- 737
		) -- 737
	end -- 737
	scene:flush(fgDraw, fgGlow, ctx.dioramaWorld) -- 740
	self:drawCreekWaterReflection(fgDraw, fgGlow, p, cam) -- 743
	do -- 743
		i = 0 -- 746
		while i < #self.splinters do -- 746
			local sp = self.splinters[i + 1] -- 747
			local a = clamp01(sp.life / sp.maxLife) -- 748
			local sx = cam:sx(sp.x) -- 749
			local sy = cam:sy(sp.y) -- 750
			fgDraw:drawSegment( -- 751
				Vec2(sx - sp.len, sy - 1), -- 751
				Vec2(sx + sp.len, sy + 2), -- 751
				1.3, -- 751
				Color( -- 751
					204, -- 751
					182, -- 751
					146, -- 751
					math.floor(235 * a + 0.5) -- 751
				) -- 751
			) -- 751
			i = i + 1 -- 746
		end -- 746
	end -- 746
	return true -- 754
end -- 555
function ForestCreekScene.prototype.buildGrassCluster(self, scene, x0, x1, y0, h, z) -- 757
	local count = math.max( -- 758
		7, -- 758
		math.floor((x1 - x0) / 10) -- 758
	) -- 758
	local span = (x1 - x0) / count -- 759
	local k = 0 -- 760
	do -- 760
		k = 0 -- 761
		while k < count do -- 761
			local bx = x0 + (k + 0.5) * span -- 762
			local lean = (k * 29 % 11 - 5) * 1.3 -- 763
			local sway = math.sin(self.animTime * 1.9 + bx * 0.06) * 2.8 + lean -- 764
			local tipH = h * (0.58 + k * 37 % 10 * 0.048) -- 765
			scene:addTri3D( -- 766
				vec3(bx - span * 0.42, y0, z), -- 767
				vec3(bx + span * 0.42, y0, z), -- 768
				vec3(bx + sway, y0 + tipH, z - 2), -- 769
				MAT_GRASS_BACK, -- 770
				{bucket = LP_BUCKET.PROP, sortBias = 0.1 + k * 0.005, edgeWidth = 0.45} -- 771
			) -- 771
			k = k + 1 -- 761
		end -- 761
	end -- 761
end -- 757
function ForestCreekScene.prototype.drawCreekWaterReflection(self, fgDraw, fgGlow, p, cam) -- 776
	local ox = p.ox -- 782
	if cam:sx(ox + 1230) > cam.viewW + 120 then -- 782
		return -- 784
	end -- 784
	local lampPulse = 0.84 + 0.16 * math.sin(self.animTime * 2.3) -- 786
	local reflCenterX = ox + 1438 -- 787
	local r = 0 -- 790
	do -- 790
		r = 0 -- 791
		while r < 10 do -- 791
			local z = r < 4 and -34 + r * 6 or 32 + (r - 4) * 24 -- 792
			local wx = ox + 1295 + r * 32 + math.sin(self.ripplePhase * 0.75 + r * 1.4) * 14 -- 793
			local pL = projectWorld3D( -- 794
				wx - 26, -- 794
				-3, -- 794
				z, -- 794
				cam, -- 794
				self.proj -- 794
			) -- 794
			local pR = projectWorld3D( -- 795
				wx + 26, -- 795
				-3, -- 795
				z, -- 795
				cam, -- 795
				self.proj -- 795
			) -- 795
			fgGlow:drawSegment( -- 796
				Vec2(pL.x, pL.y), -- 796
				Vec2(pR.x, pR.y), -- 796
				1.1, -- 796
				Color(146, 178, 198, 72) -- 796
			) -- 796
			r = r + 1 -- 791
		end -- 791
	end -- 791
	local bands = 9 -- 800
	do -- 800
		r = 0 -- 801
		while r < bands do -- 801
			local frac = r / (bands - 1) -- 802
			local z = -34 + frac * 22 -- 803
			local drift = math.sin(self.ripplePhase * (1.25 + frac * 0.4) + r * 1.35) * (6 + frac * 9) -- 804
			local halfW = (18 - frac * 8) * (0.75 + 0.25 * math.cos(self.ripplePhase * 1.7 + r)) -- 805
			local wy = -4.5 + frac * 2.5 -- 806
			local pL = projectWorld3D( -- 807
				reflCenterX + drift - halfW, -- 807
				wy, -- 807
				z, -- 807
				cam, -- 807
				self.proj -- 807
			) -- 807
			local pR = projectWorld3D( -- 808
				reflCenterX + drift + halfW, -- 808
				wy, -- 808
				z, -- 808
				cam, -- 808
				self.proj -- 808
			) -- 808
			local a = (0.42 + 0.5 * (1 - frac)) * lampPulse -- 809
			fgDraw:drawSegment( -- 810
				Vec2(pL.x, pL.y), -- 810
				Vec2(pR.x, pR.y), -- 810
				2.1 - frac * 0.7, -- 810
				Color( -- 810
					242, -- 810
					198, -- 810
					118, -- 810
					math.floor(190 * a + 0.5) -- 810
				) -- 810
			) -- 810
			fgGlow:drawSegment( -- 811
				Vec2(pL.x, pL.y), -- 811
				Vec2(pR.x, pR.y), -- 811
				3.6 - frac * 1.1, -- 811
				Color( -- 811
					248, -- 811
					214, -- 811
					140, -- 811
					math.floor(135 * a + 0.5) -- 811
				) -- 811
			) -- 811
			r = r + 1 -- 801
		end -- 801
	end -- 801
	local poolP = projectWorld3D( -- 814
		reflCenterX + 22, -- 814
		0, -- 814
		56, -- 814
		cam, -- 814
		self.proj -- 814
	) -- 814
	fillRadialGlow( -- 815
		fgGlow, -- 816
		poolP.x, -- 817
		poolP.y, -- 818
		58 * lampPulse, -- 819
		18 * lampPulse, -- 820
		Color( -- 821
			246, -- 821
			206, -- 821
			128, -- 821
			math.floor(92 * lampPulse + 0.5) -- 821
		), -- 821
		Color(232, 174, 88, 0), -- 822
		16 -- 823
	) -- 823
end -- 776
function ForestCreekScene.prototype.drawPropsOverlay(self, _fgDraw, _fgGlow, _worldArt, _ctx) -- 828
	return true -- 834
end -- 828
function ForestCreekScene.prototype.drawActorsOverlay(self, fgDraw, fgGlow, worldArt, ctx) -- 838
	local p = ctx.p -- 844
	local cam = ctx.cam -- 845
	local px = cam:sx(p.player.x) -- 848
	local pTopY = cam:sy(p.player.y + p.player.h) -- 849
	local fDir = p.player.facing >= 0 and 1 or -1 -- 850
	local shY = pTopY - cam:len(16.5) -- 851
	fgDraw:drawSegment( -- 852
		Vec2( -- 853
			px - fDir * cam:len(7.5), -- 853
			shY - cam:len(4) -- 853
		), -- 853
		Vec2( -- 854
			px - fDir * cam:len(5.5), -- 854
			shY + cam:len(3.5) -- 854
		), -- 854
		1.3, -- 855
		Color(196, 212, 220, 145) -- 856
	) -- 856
	fgDraw:drawSegment( -- 858
		Vec2( -- 859
			px - fDir * cam:len(5.5), -- 859
			shY + cam:len(3.5) -- 859
		), -- 859
		Vec2( -- 860
			px + fDir * cam:len(3.5), -- 860
			shY + cam:len(5.2) -- 860
		), -- 860
		1.2, -- 861
		Color(206, 220, 228, 135) -- 862
	) -- 862
	if self.xiaomanListenTimer > 0 then -- 862
		local k = smoothstep(0, 0.12, self.xiaomanListenTimer) * clamp01(self.xiaomanListenTimer / 0.52) -- 867
		local earX = px + self.xiaomanListenDir * cam:len(8) -- 868
		local earY = pTopY - cam:len(10) -- 869
		local r1 = cam:len(6.5 + (1 - k) * 8) -- 870
		local r2 = cam:len(11.5 + (1 - k) * 11) -- 871
		local startAng = self.xiaomanListenDir > 0 and -34 or 146 -- 872
		local endAng = self.xiaomanListenDir > 0 and 34 or 214 -- 873
		fgDraw:drawArc( -- 874
			Vec2(earX, earY), -- 874
			r1, -- 874
			startAng, -- 874
			endAng, -- 874
			1.3, -- 874
			Color( -- 874
				224, -- 874
				218, -- 874
				198, -- 874
				math.floor(185 * k + 0.5) -- 874
			) -- 874
		) -- 874
		fgGlow:drawArc( -- 875
			Vec2(earX, earY), -- 875
			r2, -- 875
			startAng, -- 875
			endAng, -- 875
			1.1, -- 875
			Color( -- 875
				204, -- 875
				218, -- 875
				224, -- 875
				math.floor(135 * k + 0.5) -- 875
			) -- 875
		) -- 875
	end -- 875
	if p.room.story ~= nil and p.room.story.dog ~= nil then -- 875
		local alert = p.dogState == "ear" or p.dogState == "chase" -- 880
		local f = p.dogState == "chase" and (p.player.x >= p.dogX and 1 or -1) or p.dogDir -- 881
		local headX = cam:sx(p.dogX + f * 11) -- 882
		local headY = cam:sy(23.5) -- 883
		local earH = cam:len(alert and 7.6 or 4.8) -- 884
		local earCol = alert and Color(224, 222, 212, 220) or Color(176, 194, 202, 170) -- 885
		fgDraw:drawPolygon( -- 886
			{ -- 886
				Vec2(headX - f * 3.4, headY), -- 887
				Vec2(headX - f * 0.8, headY + earH), -- 888
				Vec2(headX + f * 2.4, headY + 0.8) -- 889
			}, -- 889
			Color(38, 36, 34, 235), -- 890
			1.1, -- 890
			earCol -- 890
		) -- 890
		if alert then -- 890
			local waveR = cam:len(8 + self.animTime * 20 % 13) -- 892
			fgGlow:drawArc( -- 893
				Vec2(headX, headY + earH * 0.75), -- 893
				waveR, -- 893
				42, -- 893
				138, -- 893
				1.2, -- 893
				Color(226, 208, 174, 145) -- 893
			) -- 893
		end -- 893
	end -- 893
	if ctx.paused then -- 893
		local pX = cam.viewW * (0.78 + self.creekReveal * 0.24) -- 899
		worldArt:tryPlace( -- 900
			"pine", -- 900
			"fe04_pause_creek_branch", -- 900
			pX, -- 900
			cam.viewH * 0.42, -- 900
			cam.viewW * 0.48, -- 900
			cam.viewH * 0.62, -- 900
			{ -- 900
				color = Color(14, 20, 22, 255), -- 901
				opacity = 0.9 * (1 - self.creekReveal * 0.7), -- 902
				layer = 5300 -- 903
			} -- 903
		) -- 903
	end -- 903
end -- 838
function ForestCreekScene.prototype.drawForegroundOverlay(self, uiDraw, _uiInkDraw, uiArt, _uiGlow, ctx) -- 914
	local p = ctx.p -- 921
	local cam = ctx.cam -- 922
	local ox = p.ox -- 923
	local inv = 1 / math.max(0.25, ctx.uiScale) -- 924
	local i = 0 -- 927
	do -- 927
		i = 0 -- 928
		while i < #FOREST_BUSH_ZONES do -- 928
			local bz = FOREST_BUSH_ZONES[i + 1] -- 929
			local bw = bz.x1 - bz.x0 -- 930
			local blades = math.max( -- 931
				7, -- 931
				math.floor(bw / 10) -- 931
			) -- 931
			local span = bw / blades -- 932
			local k = 0 -- 933
			do -- 933
				k = 0 -- 934
				while k < blades do -- 934
					local bx = ox + bz.x0 + (k + 0.5) * span -- 935
					local lean = (k * 23 % 9 - 4) * 1.6 -- 936
					local sway = math.sin(self.animTime * 2.1 + bx * 0.06) * 2.6 + lean -- 937
					local tipH = math.min(22, 28 * (0.48 + k * 19 % 7 * 0.048)) -- 938
					local pL = projectWorld3D( -- 939
						bx - span * 0.36, -- 939
						-2, -- 939
						-18, -- 939
						cam, -- 939
						self.proj -- 939
					) -- 939
					local pR = projectWorld3D( -- 940
						bx + span * 0.36, -- 940
						-2, -- 940
						-18, -- 940
						cam, -- 940
						self.proj -- 940
					) -- 940
					local pT = projectWorld3D( -- 941
						bx + sway, -- 941
						tipH, -- 941
						-20, -- 941
						cam, -- 941
						self.proj -- 941
					) -- 941
					drawUiTri( -- 942
						uiDraw, -- 942
						pL, -- 942
						pR, -- 942
						pT, -- 942
						Color(14, 26, 22, 232), -- 942
						Color(20, 36, 30, 232), -- 942
						Color(46, 78, 64, 224), -- 942
						inv -- 942
					) -- 942
					k = k + 1 -- 934
				end -- 934
			end -- 934
			i = i + 1 -- 928
		end -- 928
	end -- 928
	local nearCreek = smoothstep(ox + 1060, ox + 1240, p.player.x) -- 948
	if nearCreek > 0.02 then -- 948
		local uw = ctx.uiW -- 950
		local uh = ctx.uiH -- 951
		local partShift = self.creekReveal * uw * 0.4 -- 952
		local liftShift = self.creekReveal * uh * 0.18 -- 953
		local boughOp = clamp01(nearCreek * (1 - self.creekReveal * 0.34)) -- 954
		local sway = math.sin(self.animTime * 1.45) * 6 -- 955
		local boughTint = Color(34, 52, 50, 255) -- 956
		uiArt:tryPlacePath( -- 959
			"assets/art/diorama_cutouts.clip|fg_pine_bough", -- 960
			"forest_fg_bough_right_main", -- 961
			uw * 0.78 + partShift + sway * 0.5, -- 962
			uh * 0.78 + liftShift, -- 963
			uw * 0.56, -- 964
			uh * 0.46, -- 965
			{ -- 966
				anchorX = 0.5, -- 967
				anchorY = 0.5, -- 968
				facing = -1, -- 969
				angle = 4 + math.sin(self.animTime * 1.2) * 1.4, -- 970
				color = boughTint, -- 971
				opacity = 0.96 * boughOp, -- 972
				smooth = true, -- 973
				layer = 0 -- 974
			} -- 974
		) -- 974
		uiArt:tryPlacePath( -- 977
			"assets/art/diorama_cutouts.clip|fg_pine_bough", -- 978
			"forest_fg_bough_right_sub", -- 979
			uw * 0.94 + partShift * 0.85 + sway * 0.3, -- 980
			uh * 0.66 + liftShift * 0.8, -- 981
			uw * 0.42, -- 982
			uh * 0.34, -- 983
			{ -- 984
				anchorX = 0.5, -- 985
				anchorY = 0.5, -- 986
				facing = -1, -- 987
				angle = -8, -- 988
				color = Color(24, 38, 38, 255), -- 989
				opacity = 0.9 * boughOp, -- 990
				smooth = true, -- 991
				layer = 0 -- 992
			} -- 992
		) -- 992
		local lShift = self.creekReveal * uw * 0.24 -- 996
		uiArt:tryPlacePath( -- 997
			"assets/art/diorama_cutouts.clip|fg_pine_bough", -- 998
			"forest_fg_bough_left", -- 999
			uw * 0.16 - lShift - sway * 0.4, -- 1000
			uh * 0.82 + liftShift * 0.55, -- 1001
			uw * 0.44, -- 1002
			uh * 0.36, -- 1003
			{ -- 1004
				anchorX = 0.5, -- 1005
				anchorY = 0.5, -- 1006
				facing = 1, -- 1007
				angle = -6 - math.sin(self.animTime * 1.1) * 1.2, -- 1008
				color = boughTint, -- 1009
				opacity = 0.88 * boughOp, -- 1010
				smooth = true, -- 1011
				layer = 0 -- 1012
			} -- 1012
		) -- 1012
	end -- 1012
	return false -- 1017
end -- 914
return ____exports -- 914