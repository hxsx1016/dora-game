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
local ____lowpoly = require("Script.watch.fe.renderer.lowpoly") -- 23
local DIORAMA_TEX_CLIP = ____lowpoly.DIORAMA_TEX_CLIP -- 24
local FOREST_CREEK_LIGHT = ____lowpoly.FOREST_CREEK_LIGHT -- 25
local LP_BUCKET = ____lowpoly.LP_BUCKET -- 26
local LowpolyScene = ____lowpoly.LowpolyScene -- 29
local MING_MATERIALS = ____lowpoly.MING_MATERIALS -- 30
local clamp01 = ____lowpoly.clamp01 -- 31
local projectWorld3D = ____lowpoly.projectWorld3D -- 32
local smoothstep = ____lowpoly.smoothstep -- 33
local vec3 = ____lowpoly.vec3 -- 34
local ____theme = require("Script.watch.fe.theme") -- 36
local fillRadialGlow = ____theme.fillRadialGlow -- 37
local fillVGradRect = ____theme.fillVGradRect -- 38
local lerpRGBA = ____theme.lerpRGBA -- 39
local rgba = ____theme.rgba -- 40
local toColor = ____theme.toColor -- 41
local CHILD_AUDIO_ROOT = "assets/audio/child/" -- 44
--- 林径枯枝集群位置（段内 X）
local TWIG_OFFSETS = {235, 455, 865, 1115} -- 47
local MAT_MOSS_GROUND = { -- 72
	base = rgba(44, 58, 52, 255), -- 73
	edge = rgba(108, 134, 122, 115), -- 74
	minShade = 0.28, -- 75
	rimBoost = 0.2, -- 76
	bottomAo = 0.32, -- 77
	texture = DIORAMA_TEX_CLIP .. "ming_stone", -- 78
	textureTint = rgba(132, 154, 142, 255), -- 79
	subdivX = 4, -- 80
	subdivY = 2 -- 81
} -- 81
local MAT_PINE_TRUNK = { -- 84
	base = rgba(46, 38, 34, 255), -- 85
	edge = rgba(98, 92, 86, 100), -- 86
	minShade = 0.24, -- 87
	rimBoost = 0.16, -- 88
	bottomAo = 0.38, -- 89
	texture = DIORAMA_TEX_CLIP .. "ming_timber", -- 90
	textureTint = rgba(126, 112, 102, 255), -- 91
	subdivX = 2, -- 92
	subdivY = 3 -- 93
} -- 93
local MAT_PINE_NEEDLE = { -- 96
	base = rgba(24, 42, 38, 255), -- 97
	edge = rgba(78, 108, 98, 105), -- 98
	minShade = 0.22, -- 99
	rimBoost = 0.18, -- 100
	bottomAo = 0.36 -- 101
} -- 101
local MAT_ROOT_ARCH = { -- 104
	base = rgba(58, 46, 38, 255), -- 105
	edge = rgba(146, 134, 116, 130), -- 106
	minShade = 0.26, -- 107
	rimBoost = 0.24, -- 108
	bottomAo = 0.34, -- 109
	texture = DIORAMA_TEX_CLIP .. "ming_timber", -- 110
	textureTint = rgba(146, 126, 108, 255), -- 111
	subdivX = 2, -- 112
	subdivY = 2 -- 113
} -- 113
local MAT_CANAL_STONE = { -- 116
	base = rgba(68, 78, 86, 255), -- 117
	edge = rgba(164, 186, 198, 145), -- 118
	minShade = 0.3, -- 119
	rimBoost = 0.28, -- 120
	bottomAo = 0.28, -- 121
	texture = DIORAMA_TEX_CLIP .. "ming_stone", -- 122
	textureTint = rgba(168, 184, 196, 255), -- 123
	subdivX = 2, -- 124
	subdivY = 2 -- 125
} -- 125
local MAT_GRASS_BACK = { -- 128
	base = rgba(36, 56, 50, 255), -- 129
	edge = rgba(96, 128, 116, 105), -- 130
	minShade = 0.28, -- 131
	rimBoost = 0.16, -- 132
	bottomAo = 0.32 -- 133
} -- 133
local MAT_CREEK_WATER = { -- 136
	base = rgba(24, 38, 48, 255), -- 137
	edge = rgba(120, 152, 168, 90), -- 138
	minShade = 0.44, -- 139
	rimBoost = 0.22, -- 140
	bottomAo = 0.1, -- 141
	texture = DIORAMA_TEX_CLIP .. "ming_water", -- 142
	textureTint = rgba(188, 212, 224, 255), -- 143
	subdivX = 6, -- 144
	subdivY = 3 -- 145
} -- 145
local MAT_TWIG = { -- 148
	base = rgba(114, 92, 68, 255), -- 149
	edge = rgba(188, 166, 134, 190), -- 150
	minShade = 0.3, -- 151
	rimBoost = 0.26, -- 152
	bottomAo = 0.2 -- 153
} -- 153
local function drawUiTri(uiDraw, p0, p1, p2, c0, c1, c2, invScale) -- 156
	uiDraw:drawVertices({ -- 166
		{ -- 167
			Vec2(p0.x * invScale, p0.y * invScale), -- 167
			c0 -- 167
		}, -- 167
		{ -- 168
			Vec2(p1.x * invScale, p1.y * invScale), -- 168
			c1 -- 168
		}, -- 168
		{ -- 169
			Vec2(p2.x * invScale, p2.y * invScale), -- 169
			c2 -- 169
		} -- 169
	}) -- 169
end -- 156
local function drawUiQuad(uiDraw, p0, p1, p2, p3, cBot, cTop, invScale) -- 173
	local v0 = Vec2(p0.x * invScale, p0.y * invScale) -- 183
	local v1 = Vec2(p1.x * invScale, p1.y * invScale) -- 184
	local v2 = Vec2(p2.x * invScale, p2.y * invScale) -- 185
	local v3 = Vec2(p3.x * invScale, p3.y * invScale) -- 186
	uiDraw:drawVertices({{v0, cBot}, {v1, cBot}, {v2, cTop}}) -- 187
	uiDraw:drawVertices({{v0, cBot}, {v2, cTop}, {v3, cTop}}) -- 192
end -- 173
____exports.ForestCreekScene = __TS__Class() -- 199
local ForestCreekScene = ____exports.ForestCreekScene -- 199
ForestCreekScene.name = "ForestCreekScene" -- 199
function ForestCreekScene.prototype.____constructor(self) -- 199
	self.animTime = 0 -- 200
	self.active = false -- 201
	self.ripplePhase = 0 -- 202
	self.creekReveal = 0 -- 203
	self.creekWaterVol = 0 -- 204
	self.twigSnapCount = 0 -- 206
	self.twigTriggered = {} -- 207
	self.xiaomanListenTimer = 0 -- 208
	self.xiaomanListenDir = 1 -- 209
	self.prevDogState = "patrol" -- 211
	self.dogAlertCount = 0 -- 212
	self.dogStepCount = 0 -- 213
	self.dogStepAccum = 0 -- 214
	self.prevDogX = 0 -- 215
	self.splinters = {} -- 217
	self.rng = 9417 -- 218
	self.proj = { -- 220
		morph = 1, -- 221
		focal = 405, -- 222
		vpFracX = 0.54, -- 223
		vpFracY = 0.5, -- 224
		vpOffsetX = 0, -- 225
		vpOffsetY = 0, -- 226
		baseDepth = 0 -- 227
	} -- 227
end -- 199
function ForestCreekScene.prototype.reset(self) -- 230
	self.animTime = 0 -- 231
	self.active = false -- 232
	self.ripplePhase = 0 -- 233
	self.creekReveal = 0 -- 234
	self.creekWaterVol = 0 -- 235
	self.twigSnapCount = 0 -- 236
	self.twigTriggered = {} -- 237
	self.xiaomanListenTimer = 0 -- 238
	self.xiaomanListenDir = 1 -- 239
	self.prevDogState = "patrol" -- 240
	self.dogAlertCount = 0 -- 241
	self.dogStepCount = 0 -- 242
	self.dogStepAccum = 0 -- 243
	self.prevDogX = 0 -- 244
	self.splinters = {} -- 245
end -- 230
function ForestCreekScene.prototype.rand(self) -- 248
	self.rng = (self.rng * 1664525 + 1013904223) % 4294967296 -- 249
	return self.rng / 4294967296 -- 250
end -- 248
function ForestCreekScene.prototype.getProjection(self) -- 253
	return self.proj -- 254
end -- 253
function ForestCreekScene.prototype.getDebugState(self, p) -- 257
	local px = p ~= nil and p.player.x or 0 -- 258
	local ox = p ~= nil and p.ox or 0 -- 259
	local reflectionVisible = self.active and px >= ox + 1140 -- 260
	local trueLampVisible = self.active and self.creekReveal >= 0.35 -- 261
	return { -- 262
		active = self.active, -- 263
		twigSnapCount = self.twigSnapCount, -- 264
		xiaomanListenTimer = self.xiaomanListenTimer, -- 265
		dogAlertCount = self.dogAlertCount, -- 266
		dogStepCount = self.dogStepCount, -- 267
		creekReveal = self.creekReveal, -- 268
		ripplePhase = self.ripplePhase, -- 269
		trueLampVisible = trueLampVisible, -- 270
		reflectionVisible = reflectionVisible, -- 271
		creekWaterVol = self.creekWaterVol -- 272
	} -- 272
end -- 257
function ForestCreekScene.prototype.update(self, ctx) -- 276
	local p = ctx.p -- 277
	self.active = true -- 278
	local ox = p.ox -- 279
	ctx.cam:setAnchorLock(nil) -- 282
	self.creekReveal = smoothstep(ox + 1310, ox + 1435, p.player.x) -- 285
	if not ctx.paused and ctx.worldDt > 0 then -- 287
		local dt = ctx.worldDt -- 288
		self.animTime = self.animTime + dt -- 289
		self.ripplePhase = self.ripplePhase + dt * 2.4 -- 291
		if self.xiaomanListenTimer > 0 then -- 293
			self.xiaomanListenTimer = math.max(0, self.xiaomanListenTimer - dt) -- 294
		end -- 294
		local movingFast = not p.player.crouch and (math.abs(p.player.vx) > 10 or not p.player.onGround) -- 298
		local i = 0 -- 299
		do -- 299
			i = 0 -- 300
			while i < #TWIG_OFFSETS do -- 300
				local tx = ox + TWIG_OFFSETS[i + 1] -- 301
				local lastSnapAt = self.twigTriggered[i] or -99 -- 302
				if movingFast and math.abs(p.player.x - tx) <= 18 and p.player.y <= 8 and self.animTime - lastSnapAt > 2.4 then -- 303
					self.twigTriggered[i] = self.animTime -- 304
					self:triggerTwigSnap(ctx, tx, p.dogX >= p.player.x and 1 or -1) -- 305
				end -- 305
				i = i + 1 -- 300
			end -- 300
		end -- 300
		if p.room.story ~= nil and p.room.story.dog ~= nil then -- 310
			if p.dogState == "ear" and self.prevDogState ~= "ear" then -- 311
				self.dogAlertCount = self.dogAlertCount + 1 -- 312
				self:triggerTwigSnap(ctx, p.player.x, p.dogX >= p.player.x and 1 or -1) -- 313
				ctx.audio:playOnce( -- 314
					(("fe04:forest:dog_alert:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(self.dogAlertCount), -- 315
					"sfx", -- 316
					CHILD_AUDIO_ROOT .. "dog_alert.wav", -- 317
					0.82, -- 318
					"fe04:forest:dog_alert", -- 319
					p.ticks, -- 320
					-1, -- 321
					{pan = ctx.audio:panForWorldX(p.dogX)} -- 322
				) -- 322
			elseif p.dogState == "chase" and self.prevDogState ~= "chase" then -- 324
				self.dogAlertCount = self.dogAlertCount + 1 -- 325
				local chasePath = Content:exist("assets/audio/foley/dog_chase_bark.wav") and "assets/audio/foley/dog_chase_bark.wav" or CHILD_AUDIO_ROOT .. "dog_alert.wav" -- 326
				ctx.audio:playOnce( -- 329
					(("fe04:forest:dog_chase:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(self.dogAlertCount), -- 330
					"sfx", -- 331
					chasePath, -- 332
					0.9, -- 333
					"fe04:forest:dog_chase", -- 334
					p.ticks, -- 335
					-1, -- 336
					{pan = ctx.audio:panForWorldX(p.dogX)} -- 337
				) -- 337
			end -- 337
			local dogDx = math.abs(p.dogX - self.prevDogX) -- 341
			if dogDx > 0.01 and (p.dogState == "patrol" or p.dogState == "chase" or p.dogState == "back") then -- 342
				self.dogStepAccum = self.dogStepAccum + dogDx -- 343
				local stepStride = p.dogState == "chase" and 28 or 42 -- 344
				if self.dogStepAccum >= stepStride then -- 345
					self.dogStepAccum = 0 -- 346
					local dist = math.abs(p.player.x - p.dogX) -- 347
					if dist < 420 then -- 348
						self.dogStepCount = self.dogStepCount + 1 -- 349
						local vol = 0.24 + 0.48 * clamp01(1 - dist / 420) -- 350
						ctx.audio:playOnce( -- 351
							(("fe04:forest:dog_step:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(self.dogStepCount), -- 352
							"sfx", -- 353
							CHILD_AUDIO_ROOT .. "dog_step.wav", -- 354
							vol, -- 355
							"fe04:forest:dog_step", -- 356
							p.ticks, -- 357
							-1, -- 358
							{pan = ctx.audio:panForWorldX(p.dogX)} -- 359
						) -- 359
					end -- 359
				end -- 359
			end -- 359
			if p.dogState == "sniff" then -- 364
				local sniffDist = math.abs(p.player.x - p.dogX) -- 365
				local sniffVol = 0.24 + 0.36 * clamp01(1 - sniffDist / 360) -- 366
				ctx.audio:setSceneAmbience("fe04_dog_sniff", "sfx", CHILD_AUDIO_ROOT .. "dog_sniff_loop.wav", sniffVol) -- 367
			else -- 367
				ctx.audio:stopSceneAmbience("fe04_dog_sniff", 0.2) -- 369
			end -- 369
			self.prevDogX = p.dogX -- 371
			self.prevDogState = p.dogState -- 372
		else -- 372
			ctx.audio:stopSceneAmbience("fe04_dog_sniff", 0.2) -- 374
		end -- 374
		local w = 0 -- 378
		do -- 378
			i = 0 -- 379
			while i < #self.splinters do -- 379
				local sp = self.splinters[i + 1] -- 380
				sp.life = sp.life - dt -- 381
				if sp.life > 0 then -- 382
					sp.vy = sp.vy - 320 * dt -- 383
					sp.x = sp.x + sp.vx * dt -- 384
					sp.y = sp.y + sp.vy * dt -- 385
					if sp.y < 0 then -- 386
						sp.y = 0 -- 387
						sp.vy = 0 -- 388
						sp.vx = sp.vx * 0.4 -- 389
					end -- 389
					self.splinters[w + 1] = sp -- 391
					w = w + 1 -- 392
				end -- 392
				i = i + 1 -- 379
			end -- 379
		end -- 379
		__TS__ArraySetLength(self.splinters, w) -- 395
		local creekApproach = smoothstep(ox + 1140, ox + 1410, p.player.x) -- 398
		local windVol = 0.34 * (1 - creekApproach * 0.42) -- 399
		self.creekWaterVol = 0.02 + 0.54 * creekApproach -- 400
		ctx.audio:playLoop( -- 401
			"fe04_forest_wind", -- 401
			"wind", -- 401
			CHILD_AUDIO_ROOT .. "forest_wind_loop.ogg", -- 401
			windVol, -- 401
			p.ticks -- 401
		) -- 401
		if creekApproach > 0.02 then -- 402
			ctx.audio:playLoop( -- 403
				"fe04_creek_water", -- 403
				"water", -- 403
				CHILD_AUDIO_ROOT .. "creek_loop.ogg", -- 403
				self.creekWaterVol, -- 403
				p.ticks -- 403
			) -- 403
		else -- 403
			ctx.audio:stopLoop("fe04_creek_water", 0.25) -- 405
		end -- 405
	end -- 405
	self.proj = { -- 409
		morph = 1, -- 410
		focal = 405, -- 411
		vpFracX = 0.54, -- 412
		vpFracY = 0.5, -- 413
		vpOffsetX = math.sin(self.animTime * 0.55) * 1.8, -- 414
		vpOffsetY = math.cos(self.animTime * 0.72) * 1.2, -- 415
		baseDepth = 0 -- 416
	} -- 416
end -- 276
function ForestCreekScene.prototype.triggerTwigSnap(self, ctx, worldX, listenDir) -- 420
	self.twigSnapCount = self.twigSnapCount + 1 -- 421
	self.xiaomanListenTimer = 0.52 -- 422
	self.xiaomanListenDir = listenDir >= 0 and 1 or -1 -- 423
	ctx.audio:playOnce( -- 424
		(("fe04:forest:twig:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(self.twigSnapCount), -- 425
		"sfx", -- 426
		CHILD_AUDIO_ROOT .. "twig_snap.wav", -- 427
		0.84, -- 428
		"fe04:forest:twig_snap", -- 429
		ctx.p.ticks, -- 430
		-1, -- 431
		{pan = ctx.audio:panForWorldX(worldX)} -- 432
	) -- 432
	local i = 0 -- 434
	do -- 434
		i = 0 -- 435
		while i < 6 do -- 435
			local ang = (0.2 + self:rand() * 0.6) * math.pi -- 436
			local spd = 45 + self:rand() * 75 -- 437
			local ____self_splinters_0 = self.splinters -- 438
			____self_splinters_0[#____self_splinters_0 + 1] = { -- 438
				x = worldX + (self:rand() - 0.5) * 10, -- 439
				y = 2, -- 440
				vx = math.cos(ang) * spd * (self:rand() > 0.5 and 1 or -1), -- 441
				vy = math.sin(ang) * spd, -- 442
				len = 3.5 + self:rand() * 3.5, -- 443
				life = 0.38 + self:rand() * 0.22, -- 444
				maxLife = 0.6 -- 445
			} -- 445
			i = i + 1 -- 435
		end -- 435
	end -- 435
end -- 420
function ForestCreekScene.prototype.drawBackdrop(self, bgDraw, bgGlow, _backdropArt, ctx) -- 450
	local p = ctx.p -- 456
	local cam = ctx.cam -- 457
	local ox = p.ox -- 458
	local w = cam.viewW -- 459
	local h = cam.viewH -- 460
	local dawn = smoothstep(ox + 1120, ox + 1460, p.player.x) -- 463
	local skyTop = lerpRGBA( -- 464
		rgba(8, 14, 18, 255), -- 464
		rgba(16, 26, 38, 255), -- 464
		dawn -- 464
	) -- 464
	local skyMid = lerpRGBA( -- 465
		rgba(16, 28, 32, 255), -- 465
		rgba(32, 46, 62, 255), -- 465
		dawn -- 465
	) -- 465
	local skyHor = lerpRGBA( -- 466
		rgba(28, 44, 48, 255), -- 466
		rgba(62, 78, 94, 255), -- 466
		dawn -- 466
	) -- 466
	local splitY = h * 0.46 -- 467
	fillVGradRect( -- 468
		bgDraw, -- 468
		0, -- 468
		splitY, -- 468
		w, -- 468
		h - splitY, -- 468
		toColor(skyMid), -- 468
		toColor(skyTop) -- 468
	) -- 468
	fillVGradRect( -- 469
		bgDraw, -- 469
		0, -- 469
		0, -- 469
		w, -- 469
		splitY, -- 469
		toColor(skyHor), -- 469
		toColor(skyMid) -- 469
	) -- 469
	local scene = __TS__New(LowpolyScene, cam, self.proj, FOREST_CREEK_LIGHT) -- 471
	scene:addDistantRidge( -- 474
		{ -- 475
			{x = ox - 180, y = 128}, -- 476
			{x = ox + 220, y = 186}, -- 477
			{x = ox + 620, y = 152}, -- 478
			{x = ox + 1040, y = 204}, -- 479
			{x = ox + 1420, y = 168}, -- 480
			{x = ox + 1780, y = 196} -- 481
		}, -- 481
		-40, -- 483
		460, -- 484
		MING_MATERIALS.distantHill, -- 485
		{bucket = LP_BUCKET.BACKDROP} -- 486
	) -- 486
	local treeXs = { -- 490
		80, -- 490
		210, -- 490
		360, -- 490
		510, -- 490
		670, -- 490
		840, -- 490
		1010, -- 490
		1180, -- 490
		1290 -- 490
	} -- 490
	local i = 0 -- 491
	do -- 491
		i = 0 -- 492
		while i < #treeXs do -- 492
			local tx = ox + treeXs[i + 1] -- 493
			local tz = 185 + i % 3 * 42 -- 494
			local useB = i % 2 == 1 -- 495
			local framePath = useB and "assets/art/diorama_cutouts.clip|pine_gnarled_b" or "assets/art/diorama_cutouts.clip|pine_gnarled_a" -- 496
			local treeH = 215 + i % 3 * 26 -- 499
			local treeW = useB and treeH * (308 / 364) or treeH * (400 / 310) -- 500
			local depthDim = math.max(0.45, 1 - (tz - 170) / 360) -- 501
			scene:addCutout3D( -- 502
				framePath, -- 502
				tx, -- 502
				-12, -- 502
				tz, -- 502
				treeW, -- 502
				treeH, -- 502
				{ -- 502
					bucket = LP_BUCKET.BACKDROP, -- 503
					facing = i % 3 == 0 and -1 or 1, -- 504
					anchorX = 0.5, -- 505
					anchorY = 0, -- 506
					color = rgba( -- 507
						math.floor(92 * depthDim + 18 + 0.5), -- 508
						math.floor(118 * depthDim + 24 + 0.5), -- 509
						math.floor(124 * depthDim + 28 + 0.5), -- 510
						255 -- 511
					), -- 511
					opacity = 0.92, -- 513
					sortBias = 0.04 + i % 3 * 0.01 -- 514
				} -- 514
			) -- 514
			i = i + 1 -- 492
		end -- 492
	end -- 492
	local towerX = ox + 1525 -- 519
	scene:addCutout3D( -- 520
		"assets/art/diorama_cutouts.clip|north_tower_distant", -- 521
		towerX, -- 522
		34, -- 523
		340, -- 524
		126, -- 525
		162, -- 526
		{ -- 527
			bucket = LP_BUCKET.BACKDROP, -- 528
			anchorX = 0.5, -- 529
			anchorY = 0, -- 530
			color = rgba(154, 174, 192, 255), -- 531
			opacity = 0.95, -- 532
			sortBias = 0.14 -- 533
		} -- 533
	) -- 533
	scene:addFogBand( -- 538
		ox - 160, -- 538
		ox + 1780, -- 538
		-30, -- 538
		148, -- 538
		250, -- 538
		rgba(28, 42, 48, 255), -- 538
		0.62, -- 538
		0.06, -- 538
		{bucket = LP_BUCKET.BACKDROP} -- 538
	) -- 538
	scene:flush(bgDraw, bgGlow, ctx.dioramaBg) -- 542
	local lampPulse = 0.84 + 0.16 * math.sin(self.animTime * 2.3) -- 545
	local lampPt = projectWorld3D( -- 546
		towerX - 4, -- 546
		146, -- 546
		330, -- 546
		cam, -- 546
		self.proj -- 546
	) -- 546
	fillRadialGlow( -- 547
		bgGlow, -- 548
		lampPt.x, -- 549
		lampPt.y, -- 550
		42 * lampPulse, -- 551
		42 * lampPulse, -- 552
		Color( -- 553
			246, -- 553
			208, -- 553
			134, -- 553
			math.floor(115 * lampPulse + 0.5) -- 553
		), -- 553
		Color(232, 176, 86, 0), -- 554
		16 -- 555
	) -- 555
	bgDraw:drawRect( -- 557
		Rect(lampPt.x - 3.5, lampPt.y - 5.5, 7, 11), -- 557
		Color(255, 232, 174, 240) -- 557
	) -- 557
	bgGlow:drawDot( -- 558
		Vec2(lampPt.x, lampPt.y), -- 558
		3.4, -- 558
		Color(255, 246, 218, 250) -- 558
	) -- 558
	return true -- 560
end -- 450
function ForestCreekScene.prototype.drawWorld(self, fgDraw, fgGlow, _worldArt, ctx) -- 563
	local p = ctx.p -- 569
	local cam = ctx.cam -- 570
	local ox = p.ox -- 571
	local scene = __TS__New(LowpolyScene, cam, self.proj, FOREST_CREEK_LIGHT) -- 572
	scene:addBox({ -- 575
		x0 = ox - 40, -- 576
		x1 = ox + 1190, -- 577
		y0 = -52, -- 578
		y1 = 0, -- 579
		z0 = -26, -- 580
		z1 = 92, -- 581
		material = MAT_MOSS_GROUND, -- 582
		bucket = LP_BUCKET.MIDGROUND, -- 583
		highlightTopEdge = true, -- 584
		edgeWidth = 0.7 -- 585
	}) -- 585
	scene:addBox({ -- 588
		x0 = ox + 1180, -- 589
		x1 = ox + 1620, -- 590
		y0 = -14, -- 591
		y1 = 0, -- 592
		z0 = -10, -- 593
		z1 = 24, -- 594
		material = MING_MATERIALS.mingStoneStep, -- 595
		bucket = LP_BUCKET.WALK_DECK, -- 596
		highlightTopEdge = true, -- 597
		edgeWidth = 0.9 -- 598
	}) -- 598
	scene:addWavingQuad3D( -- 601
		vec3(ox + 1170, -6, -44), -- 602
		vec3(ox + 1640, -6, -44), -- 603
		vec3(ox + 1640, -2, -10), -- 604
		vec3(ox + 1170, -2, -10), -- 605
		MAT_CREEK_WATER, -- 606
		{ -- 607
			ampX = 3.4, -- 607
			ampY = 1.4, -- 607
			phase = self.ripplePhase, -- 607
			freqU = 5.2, -- 607
			freqV = 3.1, -- 607
			pin = "none" -- 607
		}, -- 607
		{bucket = LP_BUCKET.WALK_DECK, sortBias = 0.08, subdivX = 6, subdivY = 3} -- 608
	) -- 608
	scene:addWavingQuad3D( -- 610
		vec3(ox + 1170, -2, 24), -- 611
		vec3(ox + 1660, -2, 24), -- 612
		vec3(ox + 1660, 4, 196), -- 613
		vec3(ox + 1170, 4, 196), -- 614
		MAT_CREEK_WATER, -- 615
		{ -- 616
			ampX = 4.2, -- 616
			ampY = 1.6, -- 616
			phase = self.ripplePhase * 0.88 + 1.2, -- 616
			freqU = 6.4, -- 616
			freqV = 3.6, -- 616
			pin = "none" -- 616
		}, -- 616
		{bucket = LP_BUCKET.MIDGROUND, sortBias = 0.04, subdivX = 6, subdivY = 4} -- 617
	) -- 617
	local midTrunks = { -- 621
		150, -- 621
		415, -- 621
		650, -- 621
		910, -- 621
		1255 -- 621
	} -- 621
	local i = 0 -- 622
	do -- 622
		i = 0 -- 623
		while i < #midTrunks do -- 623
			local tx = ox + midTrunks[i + 1] -- 624
			local tz = 42 + i % 2 * 18 -- 625
			local useB = i % 2 == 0 -- 626
			local framePath = useB and "assets/art/diorama_cutouts.clip|pine_gnarled_b" or "assets/art/diorama_cutouts.clip|pine_gnarled_a" -- 627
			local treeH = 228 + i % 2 * 24 -- 630
			local treeW = useB and treeH * (308 / 364) or treeH * (400 / 310) -- 631
			scene:addCutout3D( -- 632
				framePath, -- 632
				tx, -- 632
				-8, -- 632
				tz, -- 632
				treeW, -- 632
				treeH, -- 632
				{ -- 632
					bucket = LP_BUCKET.MIDGROUND, -- 633
					facing = i % 2 == 0 and 1 or -1, -- 634
					anchorX = 0.5, -- 635
					anchorY = 0, -- 636
					color = rgba(142, 164, 168, 255), -- 637
					opacity = 0.96, -- 638
					sortBias = 0.06 -- 639
				} -- 639
			) -- 639
			i = i + 1 -- 623
		end -- 623
	end -- 623
	do -- 623
		i = 0 -- 644
		while i < #p.room.stairs do -- 644
			local st = p.room.stairs[i + 1] -- 645
			scene:addBox({ -- 646
				x0 = st.x0, -- 647
				x1 = st.x1, -- 648
				y0 = 0, -- 649
				y1 = st.y1, -- 650
				z0 = -14, -- 651
				z1 = 42, -- 652
				material = i == 1 and MAT_ROOT_ARCH or MING_MATERIALS.mingStoneStep, -- 653
				bucket = LP_BUCKET.WALK_DECK, -- 654
				highlightTopEdge = true, -- 655
				edgeWidth = 0.9 -- 656
			}) -- 656
			i = i + 1 -- 644
		end -- 644
	end -- 644
	scene:addCutout3D( -- 662
		"assets/art/diorama_cutouts.clip|root_archway", -- 663
		ox + 348, -- 664
		-4, -- 665
		18, -- 666
		148, -- 667
		100, -- 668
		{ -- 669
			bucket = LP_BUCKET.MIDGROUND, -- 670
			anchorX = 0.5, -- 671
			anchorY = 0, -- 672
			color = rgba(176, 194, 186, 255), -- 673
			opacity = 0.98, -- 674
			sortBias = 0.14 -- 675
		} -- 675
	) -- 675
	scene:addBox({ -- 679
		x0 = ox + 690, -- 680
		x1 = ox + 810, -- 681
		y0 = -10, -- 682
		y1 = 5, -- 683
		z0 = 26, -- 684
		z1 = 60, -- 685
		material = MAT_CANAL_STONE, -- 686
		bucket = LP_BUCKET.MIDGROUND, -- 687
		highlightTopEdge = true, -- 688
		edgeWidth = 0.9 -- 689
	}) -- 689
	scene:addQuad3D( -- 691
		vec3(ox + 706, 5, 28), -- 692
		vec3(ox + 742, 5, 28), -- 693
		vec3(ox + 736, 20, 44), -- 694
		vec3(ox + 700, 18, 44), -- 695
		MAT_CANAL_STONE, -- 696
		{bucket = LP_BUCKET.MIDGROUND, sortBias = 0.22, edgeWidth = 1} -- 697
	) -- 697
	do -- 697
		i = 0 -- 701
		while i < #p.room.solids do -- 701
			local s = p.room.solids[i + 1] -- 702
			if s.passable == true then -- 703
				self:buildGrassCluster( -- 704
					scene, -- 704
					s.x, -- 704
					s.x + s.w, -- 704
					s.y, -- 704
					s.h, -- 704
					8 -- 704
				) -- 704
			elseif s.x >= ox + 1500 then -- 705
				scene:addBox({ -- 707
					x0 = s.x, -- 708
					x1 = s.x + s.w, -- 709
					y0 = s.y, -- 710
					y1 = s.y + s.h, -- 711
					z0 = 10, -- 712
					z1 = 72, -- 713
					material = MING_MATERIALS.mingBrickDark, -- 714
					bucket = LP_BUCKET.MIDGROUND, -- 715
					highlightTopEdge = true -- 716
				}) -- 716
			end -- 716
			i = i + 1 -- 701
		end -- 701
	end -- 701
	do -- 701
		i = 0 -- 722
		while i < #TWIG_OFFSETS do -- 722
			local tx = ox + TWIG_OFFSETS[i + 1] -- 723
			scene:addTri3D( -- 724
				vec3(tx - 12, 0.8, -5), -- 725
				vec3(tx + 12, 0.8, -3), -- 726
				vec3(tx + 3, 6.2, 2), -- 727
				MAT_TWIG, -- 728
				{bucket = LP_BUCKET.PROP, sortBias = 0.15, edgeWidth = 1} -- 729
			) -- 729
			scene:addTri3D( -- 731
				vec3(tx - 8, 0.8, 3), -- 732
				vec3(tx + 14, 0.8, 5), -- 733
				vec3(tx - 2, 5.2, -2), -- 734
				MAT_TWIG, -- 735
				{bucket = LP_BUCKET.PROP, sortBias = 0.16, edgeWidth = 0.9} -- 736
			) -- 736
			i = i + 1 -- 722
		end -- 722
	end -- 722
	scene:addContactShadow( -- 741
		p.player.x, -- 741
		p.player.y, -- 741
		14, -- 741
		10, -- 741
		0.8, -- 741
		{bucket = LP_BUCKET.PROP, sortBias = 0.45} -- 741
	) -- 741
	if p.room.story ~= nil and p.room.story.dog ~= nil then -- 742
		scene:addContactShadow( -- 743
			p.dogX, -- 743
			0, -- 743
			18, -- 743
			11, -- 743
			0.82, -- 743
			{bucket = LP_BUCKET.PROP, sortBias = 0.44} -- 743
		) -- 743
	end -- 743
	scene:flush(fgDraw, fgGlow, ctx.dioramaWorld) -- 746
	self:drawCreekWaterReflection(fgDraw, fgGlow, p, cam) -- 749
	do -- 749
		i = 0 -- 752
		while i < #self.splinters do -- 752
			local sp = self.splinters[i + 1] -- 753
			local a = clamp01(sp.life / sp.maxLife) -- 754
			local sx = cam:sx(sp.x) -- 755
			local sy = cam:sy(sp.y) -- 756
			fgDraw:drawSegment( -- 757
				Vec2(sx - sp.len, sy - 1), -- 757
				Vec2(sx + sp.len, sy + 2), -- 757
				1.3, -- 757
				Color( -- 757
					204, -- 757
					182, -- 757
					146, -- 757
					math.floor(235 * a + 0.5) -- 757
				) -- 757
			) -- 757
			i = i + 1 -- 752
		end -- 752
	end -- 752
	return true -- 760
end -- 563
function ForestCreekScene.prototype.buildGrassCluster(self, scene, x0, x1, y0, h, z) -- 763
	local count = math.max( -- 764
		7, -- 764
		math.floor((x1 - x0) / 10) -- 764
	) -- 764
	local span = (x1 - x0) / count -- 765
	local k = 0 -- 766
	do -- 766
		k = 0 -- 767
		while k < count do -- 767
			local bx = x0 + (k + 0.5) * span -- 768
			local lean = (k * 29 % 11 - 5) * 1.3 -- 769
			local sway = math.sin(self.animTime * 1.9 + bx * 0.06) * 2.8 + lean -- 770
			local tipH = h * (0.58 + k * 37 % 10 * 0.048) -- 771
			scene:addTri3D( -- 772
				vec3(bx - span * 0.42, y0, z), -- 773
				vec3(bx + span * 0.42, y0, z), -- 774
				vec3(bx + sway, y0 + tipH, z - 2), -- 775
				MAT_GRASS_BACK, -- 776
				{bucket = LP_BUCKET.PROP, sortBias = 0.1 + k * 0.005, edgeWidth = 0.45} -- 777
			) -- 777
			k = k + 1 -- 767
		end -- 767
	end -- 767
end -- 763
function ForestCreekScene.prototype.drawCreekWaterReflection(self, fgDraw, fgGlow, p, cam) -- 782
	local ox = p.ox -- 788
	if cam:sx(ox + 1230) > cam.viewW + 120 then -- 789
		return -- 790
	end -- 790
	local lampPulse = 0.84 + 0.16 * math.sin(self.animTime * 2.3) -- 792
	local reflCenterX = ox + 1438 -- 793
	local r = 0 -- 796
	do -- 796
		r = 0 -- 797
		while r < 10 do -- 797
			local z = r < 4 and -34 + r * 6 or 32 + (r - 4) * 24 -- 798
			local wx = ox + 1295 + r * 32 + math.sin(self.ripplePhase * 0.75 + r * 1.4) * 14 -- 799
			local pL = projectWorld3D( -- 800
				wx - 26, -- 800
				-3, -- 800
				z, -- 800
				cam, -- 800
				self.proj -- 800
			) -- 800
			local pR = projectWorld3D( -- 801
				wx + 26, -- 801
				-3, -- 801
				z, -- 801
				cam, -- 801
				self.proj -- 801
			) -- 801
			fgGlow:drawSegment( -- 802
				Vec2(pL.x, pL.y), -- 802
				Vec2(pR.x, pR.y), -- 802
				1.1, -- 802
				Color(146, 178, 198, 72) -- 802
			) -- 802
			r = r + 1 -- 797
		end -- 797
	end -- 797
	local bands = 9 -- 806
	do -- 806
		r = 0 -- 807
		while r < bands do -- 807
			local frac = r / (bands - 1) -- 808
			local z = -34 + frac * 22 -- 809
			local drift = math.sin(self.ripplePhase * (1.25 + frac * 0.4) + r * 1.35) * (6 + frac * 9) -- 810
			local halfW = (18 - frac * 8) * (0.75 + 0.25 * math.cos(self.ripplePhase * 1.7 + r)) -- 811
			local wy = -4.5 + frac * 2.5 -- 812
			local pL = projectWorld3D( -- 813
				reflCenterX + drift - halfW, -- 813
				wy, -- 813
				z, -- 813
				cam, -- 813
				self.proj -- 813
			) -- 813
			local pR = projectWorld3D( -- 814
				reflCenterX + drift + halfW, -- 814
				wy, -- 814
				z, -- 814
				cam, -- 814
				self.proj -- 814
			) -- 814
			local a = (0.42 + 0.5 * (1 - frac)) * lampPulse -- 815
			fgDraw:drawSegment( -- 816
				Vec2(pL.x, pL.y), -- 816
				Vec2(pR.x, pR.y), -- 816
				2.1 - frac * 0.7, -- 816
				Color( -- 816
					242, -- 816
					198, -- 816
					118, -- 816
					math.floor(190 * a + 0.5) -- 816
				) -- 816
			) -- 816
			fgGlow:drawSegment( -- 817
				Vec2(pL.x, pL.y), -- 817
				Vec2(pR.x, pR.y), -- 817
				3.6 - frac * 1.1, -- 817
				Color( -- 817
					248, -- 817
					214, -- 817
					140, -- 817
					math.floor(135 * a + 0.5) -- 817
				) -- 817
			) -- 817
			r = r + 1 -- 807
		end -- 807
	end -- 807
	local poolP = projectWorld3D( -- 820
		reflCenterX + 22, -- 820
		0, -- 820
		56, -- 820
		cam, -- 820
		self.proj -- 820
	) -- 820
	fillRadialGlow( -- 821
		fgGlow, -- 822
		poolP.x, -- 823
		poolP.y, -- 824
		58 * lampPulse, -- 825
		18 * lampPulse, -- 826
		Color( -- 827
			246, -- 827
			206, -- 827
			128, -- 827
			math.floor(92 * lampPulse + 0.5) -- 827
		), -- 827
		Color(232, 174, 88, 0), -- 828
		16 -- 829
	) -- 829
end -- 782
function ForestCreekScene.prototype.drawPropsOverlay(self, _fgDraw, _fgGlow, _worldArt, _ctx) -- 834
	return true -- 840
end -- 834
function ForestCreekScene.prototype.drawActorsOverlay(self, fgDraw, fgGlow, worldArt, ctx) -- 844
	local p = ctx.p -- 850
	local cam = ctx.cam -- 851
	local px = cam:sx(p.player.x) -- 854
	local pTopY = cam:sy(p.player.y + p.player.h) -- 855
	local fDir = p.player.facing >= 0 and 1 or -1 -- 856
	local shY = pTopY - cam:len(16.5) -- 857
	fgDraw:drawSegment( -- 858
		Vec2( -- 859
			px - fDir * cam:len(7.5), -- 859
			shY - cam:len(4) -- 859
		), -- 859
		Vec2( -- 860
			px - fDir * cam:len(5.5), -- 860
			shY + cam:len(3.5) -- 860
		), -- 860
		1.3, -- 861
		Color(196, 212, 220, 145) -- 862
	) -- 862
	fgDraw:drawSegment( -- 864
		Vec2( -- 865
			px - fDir * cam:len(5.5), -- 865
			shY + cam:len(3.5) -- 865
		), -- 865
		Vec2( -- 866
			px + fDir * cam:len(3.5), -- 866
			shY + cam:len(5.2) -- 866
		), -- 866
		1.2, -- 867
		Color(206, 220, 228, 135) -- 868
	) -- 868
	if self.xiaomanListenTimer > 0 then -- 872
		local k = smoothstep(0, 0.12, self.xiaomanListenTimer) * clamp01(self.xiaomanListenTimer / 0.52) -- 873
		local earX = px + self.xiaomanListenDir * cam:len(8) -- 874
		local earY = pTopY - cam:len(10) -- 875
		local r1 = cam:len(6.5 + (1 - k) * 8) -- 876
		local r2 = cam:len(11.5 + (1 - k) * 11) -- 877
		local startAng = self.xiaomanListenDir > 0 and -34 or 146 -- 878
		local endAng = self.xiaomanListenDir > 0 and 34 or 214 -- 879
		fgDraw:drawArc( -- 880
			Vec2(earX, earY), -- 880
			r1, -- 880
			startAng, -- 880
			endAng, -- 880
			1.3, -- 880
			Color( -- 880
				224, -- 880
				218, -- 880
				198, -- 880
				math.floor(185 * k + 0.5) -- 880
			) -- 880
		) -- 880
		fgGlow:drawArc( -- 881
			Vec2(earX, earY), -- 881
			r2, -- 881
			startAng, -- 881
			endAng, -- 881
			1.1, -- 881
			Color( -- 881
				204, -- 881
				218, -- 881
				224, -- 881
				math.floor(135 * k + 0.5) -- 881
			) -- 881
		) -- 881
	end -- 881
	if p.room.story ~= nil and p.room.story.dog ~= nil then -- 885
		local alert = p.dogState == "ear" or p.dogState == "chase" -- 886
		local f = p.dogState == "chase" and (p.player.x >= p.dogX and 1 or -1) or p.dogDir -- 887
		local headX = cam:sx(p.dogX + f * 11) -- 888
		local headY = cam:sy(23.5) -- 889
		local earH = cam:len(alert and 7.6 or 4.8) -- 890
		local earCol = alert and Color(224, 222, 212, 220) or Color(176, 194, 202, 170) -- 891
		fgDraw:drawPolygon( -- 892
			{ -- 892
				Vec2(headX - f * 3.4, headY), -- 893
				Vec2(headX - f * 0.8, headY + earH), -- 894
				Vec2(headX + f * 2.4, headY + 0.8) -- 895
			}, -- 895
			Color(38, 36, 34, 235), -- 896
			1.1, -- 896
			earCol -- 896
		) -- 896
		if alert then -- 897
			local waveR = cam:len(8 + self.animTime * 20 % 13) -- 898
			fgGlow:drawArc( -- 899
				Vec2(headX, headY + earH * 0.75), -- 899
				waveR, -- 899
				42, -- 899
				138, -- 899
				1.2, -- 899
				Color(226, 208, 174, 145) -- 899
			) -- 899
		end -- 899
	end -- 899
	if ctx.paused then -- 904
		local pX = cam.viewW * (0.78 + self.creekReveal * 0.24) -- 905
		worldArt:tryPlace( -- 906
			"pine", -- 906
			"fe04_pause_creek_branch", -- 906
			pX, -- 906
			cam.viewH * 0.42, -- 906
			cam.viewW * 0.48, -- 906
			cam.viewH * 0.62, -- 906
			{ -- 906
				color = Color(14, 20, 22, 255), -- 907
				opacity = 0.9 * (1 - self.creekReveal * 0.7), -- 908
				layer = 5300 -- 909
			} -- 909
		) -- 909
	end -- 909
end -- 844
function ForestCreekScene.prototype.drawForegroundOverlay(self, uiDraw, _uiInkDraw, uiArt, _uiGlow, ctx) -- 920
	local p = ctx.p -- 927
	local cam = ctx.cam -- 928
	local ox = p.ox -- 929
	local inv = 1 / math.max(0.25, ctx.uiScale) -- 930
	local i = 0 -- 933
	do -- 933
		i = 0 -- 934
		while i < #p.room.solids do -- 934
			do -- 934
				local s = p.room.solids[i + 1] -- 935
				if s.passable ~= true then -- 936
					goto __continue67 -- 937
				end -- 937
				local blades = math.max( -- 939
					7, -- 939
					math.floor(s.w / 10) -- 939
				) -- 939
				local span = s.w / blades -- 940
				local k = 0 -- 941
				do -- 941
					k = 0 -- 942
					while k < blades do -- 942
						local bx = s.x + (k + 0.5) * span -- 943
						local lean = (k * 23 % 9 - 4) * 1.6 -- 944
						local sway = math.sin(self.animTime * 2.1 + bx * 0.06) * 2.6 + lean -- 945
						local tipH = math.min(18, s.h * (0.48 + k * 19 % 7 * 0.048)) -- 946
						local pL = projectWorld3D( -- 947
							bx - span * 0.36, -- 947
							s.y - 2, -- 947
							-18, -- 947
							cam, -- 947
							self.proj -- 947
						) -- 947
						local pR = projectWorld3D( -- 948
							bx + span * 0.36, -- 948
							s.y - 2, -- 948
							-18, -- 948
							cam, -- 948
							self.proj -- 948
						) -- 948
						local pT = projectWorld3D( -- 949
							bx + sway, -- 949
							s.y + tipH, -- 949
							-20, -- 949
							cam, -- 949
							self.proj -- 949
						) -- 949
						drawUiTri( -- 950
							uiDraw, -- 950
							pL, -- 950
							pR, -- 950
							pT, -- 950
							Color(11, 18, 17, 232), -- 950
							Color(14, 22, 20, 232), -- 950
							Color(32, 50, 44, 218), -- 950
							inv -- 950
						) -- 950
						k = k + 1 -- 942
					end -- 942
				end -- 942
			end -- 942
			::__continue67:: -- 942
			i = i + 1 -- 934
		end -- 934
	end -- 934
	local nearCreek = smoothstep(ox + 1060, ox + 1240, p.player.x) -- 956
	if nearCreek > 0.02 then -- 957
		local uw = ctx.uiW -- 958
		local uh = ctx.uiH -- 959
		local partShift = self.creekReveal * uw * 0.4 -- 960
		local liftShift = self.creekReveal * uh * 0.18 -- 961
		local boughOp = clamp01(nearCreek * (1 - self.creekReveal * 0.34)) -- 962
		local sway = math.sin(self.animTime * 1.45) * 6 -- 963
		local boughTint = Color(34, 52, 50, 255) -- 964
		uiArt:tryPlacePath( -- 967
			"assets/art/diorama_cutouts.clip|fg_pine_bough", -- 968
			"forest_fg_bough_right_main", -- 969
			uw * 0.78 + partShift + sway * 0.5, -- 970
			uh * 0.78 + liftShift, -- 971
			uw * 0.56, -- 972
			uh * 0.46, -- 973
			{ -- 974
				anchorX = 0.5, -- 975
				anchorY = 0.5, -- 976
				facing = -1, -- 977
				angle = 4 + math.sin(self.animTime * 1.2) * 1.4, -- 978
				color = boughTint, -- 979
				opacity = 0.96 * boughOp, -- 980
				smooth = true, -- 981
				layer = 0 -- 982
			} -- 982
		) -- 982
		uiArt:tryPlacePath( -- 985
			"assets/art/diorama_cutouts.clip|fg_pine_bough", -- 986
			"forest_fg_bough_right_sub", -- 987
			uw * 0.94 + partShift * 0.85 + sway * 0.3, -- 988
			uh * 0.66 + liftShift * 0.8, -- 989
			uw * 0.42, -- 990
			uh * 0.34, -- 991
			{ -- 992
				anchorX = 0.5, -- 993
				anchorY = 0.5, -- 994
				facing = -1, -- 995
				angle = -8, -- 996
				color = Color(24, 38, 38, 255), -- 997
				opacity = 0.9 * boughOp, -- 998
				smooth = true, -- 999
				layer = 0 -- 1000
			} -- 1000
		) -- 1000
		local lShift = self.creekReveal * uw * 0.24 -- 1004
		uiArt:tryPlacePath( -- 1005
			"assets/art/diorama_cutouts.clip|fg_pine_bough", -- 1006
			"forest_fg_bough_left", -- 1007
			uw * 0.16 - lShift - sway * 0.4, -- 1008
			uh * 0.82 + liftShift * 0.55, -- 1009
			uw * 0.44, -- 1010
			uh * 0.36, -- 1011
			{ -- 1012
				anchorX = 0.5, -- 1013
				anchorY = 0.5, -- 1014
				facing = 1, -- 1015
				angle = -6 - math.sin(self.animTime * 1.1) * 1.2, -- 1016
				color = boughTint, -- 1017
				opacity = 0.88 * boughOp, -- 1018
				smooth = true, -- 1019
				layer = 0 -- 1020
			} -- 1020
		) -- 1020
	end -- 1020
	return false -- 1025
end -- 920
return ____exports -- 920
