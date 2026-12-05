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
	if not ctx.paused and ctx.worldDt > 0 then -- 288
		local dt = ctx.worldDt -- 289
		self.animTime = self.animTime + dt -- 290
		self.ripplePhase = self.ripplePhase + dt * 2.4 -- 292
		if self.xiaomanListenTimer > 0 then -- 294
			self.xiaomanListenTimer = math.max(0, self.xiaomanListenTimer - dt) -- 295
		end -- 295
		local movingFast = not p.player.crouch and (math.abs(p.player.vx) > 10 or not p.player.onGround) -- 299
		local i = 0 -- 300
		do -- 300
			i = 0 -- 301
			while i < #TWIG_OFFSETS do -- 301
				local tx = ox + TWIG_OFFSETS[i + 1] -- 302
				local lastSnapAt = self.twigTriggered[i] or -99 -- 303
				if movingFast and math.abs(p.player.x - tx) <= 18 and p.player.y <= 8 and self.animTime - lastSnapAt > 2.4 then -- 304
					self.twigTriggered[i] = self.animTime -- 305
					self:triggerTwigSnap(ctx, tx, p.dogX >= p.player.x and 1 or -1) -- 306
				end -- 306
				i = i + 1 -- 301
			end -- 301
		end -- 301
		if p.room.story ~= nil and p.room.story.dog ~= nil then -- 311
			if p.dogState == "ear" and self.prevDogState ~= "ear" then -- 312
				self.dogAlertCount = self.dogAlertCount + 1 -- 313
				self:triggerTwigSnap(ctx, p.player.x, p.dogX >= p.player.x and 1 or -1) -- 314
				ctx.audio:playOnce( -- 315
					(("fe04:forest:dog_alert:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(self.dogAlertCount), -- 316
					"sfx", -- 317
					CHILD_AUDIO_ROOT .. "dog_alert.ogg", -- 318
					0.82, -- 319
					"fe04:forest:dog_alert", -- 320
					p.ticks, -- 321
					-1, -- 322
					{pan = ctx.audio:panForWorldX(p.dogX)} -- 323
				) -- 323
			elseif p.dogState == "chase" and self.prevDogState ~= "chase" then -- 325
				self.dogAlertCount = self.dogAlertCount + 1 -- 326
				local chasePath = Content:exist("assets/audio/foley/dog_chase_bark.ogg") and "assets/audio/foley/dog_chase_bark.ogg" or CHILD_AUDIO_ROOT .. "dog_alert.ogg" -- 327
				ctx.audio:playOnce( -- 330
					(("fe04:forest:dog_chase:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(self.dogAlertCount), -- 331
					"sfx", -- 332
					chasePath, -- 333
					0.9, -- 334
					"fe04:forest:dog_chase", -- 335
					p.ticks, -- 336
					-1, -- 337
					{pan = ctx.audio:panForWorldX(p.dogX)} -- 338
				) -- 338
			end -- 338
			local dogDx = math.abs(p.dogX - self.prevDogX) -- 342
			if dogDx > 0.01 and (p.dogState == "patrol" or p.dogState == "chase" or p.dogState == "back") then -- 343
				self.dogStepAccum = self.dogStepAccum + dogDx -- 344
				local stepStride = p.dogState == "chase" and 28 or 42 -- 345
				if self.dogStepAccum >= stepStride then -- 346
					self.dogStepAccum = 0 -- 347
					local dist = math.abs(p.player.x - p.dogX) -- 348
					if dist < 420 then -- 349
						self.dogStepCount = self.dogStepCount + 1 -- 350
						local vol = 0.24 + 0.48 * clamp01(1 - dist / 420) -- 351
						ctx.audio:playOnce( -- 352
							(("fe04:forest:dog_step:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(self.dogStepCount), -- 353
							"sfx", -- 354
							CHILD_AUDIO_ROOT .. "dog_step.ogg", -- 355
							vol, -- 356
							"fe04:forest:dog_step", -- 357
							p.ticks, -- 358
							-1, -- 359
							{pan = ctx.audio:panForWorldX(p.dogX)} -- 360
						) -- 360
					end -- 360
				end -- 360
			end -- 360
			if p.dogState == "sniff" then -- 365
				local sniffDist = math.abs(p.player.x - p.dogX) -- 366
				local sniffVol = 0.24 + 0.36 * clamp01(1 - sniffDist / 360) -- 367
				ctx.audio:setSceneAmbience("fe04_dog_sniff", "sfx", CHILD_AUDIO_ROOT .. "dog_sniff_loop.ogg", sniffVol) -- 368
			else -- 368
				ctx.audio:stopSceneAmbience("fe04_dog_sniff", 0.2) -- 370
			end -- 370
			self.prevDogX = p.dogX -- 372
			self.prevDogState = p.dogState -- 373
		else -- 373
			ctx.audio:stopSceneAmbience("fe04_dog_sniff", 0.2) -- 375
		end -- 375
		local w = 0 -- 379
		do -- 379
			i = 0 -- 380
			while i < #self.splinters do -- 380
				local sp = self.splinters[i + 1] -- 381
				sp.life = sp.life - dt -- 382
				if sp.life > 0 then -- 383
					sp.vy = sp.vy - 320 * dt -- 384
					sp.x = sp.x + sp.vx * dt -- 385
					sp.y = sp.y + sp.vy * dt -- 386
					if sp.y < 0 then -- 387
						sp.y = 0 -- 388
						sp.vy = 0 -- 389
						sp.vx = sp.vx * 0.4 -- 390
					end -- 390
					self.splinters[w + 1] = sp -- 392
					w = w + 1 -- 393
				end -- 393
				i = i + 1 -- 380
			end -- 380
		end -- 380
		__TS__ArraySetLength(self.splinters, w) -- 396
		local creekApproach = smoothstep(ox + 1140, ox + 1410, p.player.x) -- 399
		local windVol = 0.34 * (1 - creekApproach * 0.42) -- 400
		self.creekWaterVol = 0.02 + 0.54 * creekApproach -- 401
		ctx.audio:playLoop( -- 402
			"fe04_forest_wind", -- 402
			"wind", -- 402
			CHILD_AUDIO_ROOT .. "forest_wind_loop.ogg", -- 402
			windVol, -- 402
			p.ticks -- 402
		) -- 402
		if creekApproach > 0.02 then -- 403
			ctx.audio:playLoop( -- 404
				"fe04_creek_water", -- 404
				"water", -- 404
				CHILD_AUDIO_ROOT .. "creek_loop.ogg", -- 404
				self.creekWaterVol, -- 404
				p.ticks -- 404
			) -- 404
		else -- 404
			ctx.audio:stopLoop("fe04_creek_water", 0.25) -- 406
		end -- 406
	end -- 406
	self.proj = { -- 410
		morph = 1, -- 411
		focal = 405, -- 412
		vpFracX = 0.54, -- 413
		vpFracY = 0.5, -- 414
		vpOffsetX = math.sin(self.animTime * 0.55) * 1.8, -- 415
		vpOffsetY = math.cos(self.animTime * 0.72) * 1.2, -- 416
		baseDepth = 0 -- 417
	} -- 417
end -- 277
function ForestCreekScene.prototype.triggerTwigSnap(self, ctx, worldX, listenDir) -- 421
	self.twigSnapCount = self.twigSnapCount + 1 -- 422
	self.xiaomanListenTimer = 0.52 -- 423
	self.xiaomanListenDir = listenDir >= 0 and 1 or -1 -- 424
	ctx.audio:playOnce( -- 425
		(("fe04:forest:twig:" .. tostring(ctx.events.roomSessionId)) .. ":") .. tostring(self.twigSnapCount), -- 426
		"sfx", -- 427
		CHILD_AUDIO_ROOT .. "twig_snap.ogg", -- 428
		0.84, -- 429
		"fe04:forest:twig_snap", -- 430
		ctx.p.ticks, -- 431
		-1, -- 432
		{pan = ctx.audio:panForWorldX(worldX)} -- 433
	) -- 433
	local i = 0 -- 435
	do -- 435
		i = 0 -- 436
		while i < 6 do -- 436
			local ang = (0.2 + self:rand() * 0.6) * math.pi -- 437
			local spd = 45 + self:rand() * 75 -- 438
			local ____self_splinters_0 = self.splinters -- 439
			____self_splinters_0[#____self_splinters_0 + 1] = { -- 439
				x = worldX + (self:rand() - 0.5) * 10, -- 440
				y = 2, -- 441
				vx = math.cos(ang) * spd * (self:rand() > 0.5 and 1 or -1), -- 442
				vy = math.sin(ang) * spd, -- 443
				len = 3.5 + self:rand() * 3.5, -- 444
				life = 0.38 + self:rand() * 0.22, -- 445
				maxLife = 0.6 -- 446
			} -- 446
			i = i + 1 -- 436
		end -- 436
	end -- 436
end -- 421
function ForestCreekScene.prototype.drawBackdrop(self, bgDraw, bgGlow, _backdropArt, ctx) -- 451
	local p = ctx.p -- 457
	local cam = ctx.cam -- 458
	local ox = p.ox -- 459
	local w = cam.viewW -- 460
	local h = cam.viewH -- 461
	local dawn = smoothstep(ox + 1120, ox + 1460, p.player.x) -- 464
	local skyTop = lerpRGBA( -- 465
		rgba(8, 14, 18, 255), -- 465
		rgba(16, 26, 38, 255), -- 465
		dawn -- 465
	) -- 465
	local skyMid = lerpRGBA( -- 466
		rgba(16, 28, 32, 255), -- 466
		rgba(32, 46, 62, 255), -- 466
		dawn -- 466
	) -- 466
	local skyHor = lerpRGBA( -- 467
		rgba(28, 44, 48, 255), -- 467
		rgba(62, 78, 94, 255), -- 467
		dawn -- 467
	) -- 467
	local splitY = h * 0.46 -- 468
	fillVGradRect( -- 469
		bgDraw, -- 469
		0, -- 469
		splitY, -- 469
		w, -- 469
		h - splitY, -- 469
		toColor(skyMid), -- 469
		toColor(skyTop) -- 469
	) -- 469
	fillVGradRect( -- 470
		bgDraw, -- 470
		0, -- 470
		0, -- 470
		w, -- 470
		splitY, -- 470
		toColor(skyHor), -- 470
		toColor(skyMid) -- 470
	) -- 470
	local scene = __TS__New(LowpolyScene, cam, self.proj, FOREST_CREEK_LIGHT) -- 472
	scene:addDistantRidge( -- 475
		{ -- 476
			{x = ox - 180, y = 128}, -- 477
			{x = ox + 220, y = 186}, -- 478
			{x = ox + 620, y = 152}, -- 479
			{x = ox + 1040, y = 204}, -- 480
			{x = ox + 1420, y = 168}, -- 481
			{x = ox + 1780, y = 196} -- 482
		}, -- 482
		-40, -- 484
		460, -- 485
		MING_MATERIALS.distantHill, -- 486
		{bucket = LP_BUCKET.BACKDROP} -- 487
	) -- 487
	local treeXs = { -- 491
		80, -- 491
		210, -- 491
		360, -- 491
		510, -- 491
		670, -- 491
		840, -- 491
		1010, -- 491
		1180, -- 491
		1290 -- 491
	} -- 491
	local i = 0 -- 492
	do -- 492
		i = 0 -- 493
		while i < #treeXs do -- 493
			local tx = ox + treeXs[i + 1] -- 494
			local tz = 185 + i % 3 * 42 -- 495
			local useB = i % 2 == 1 -- 496
			local framePath = useB and "assets/art/diorama_cutouts.clip|pine_gnarled_b" or "assets/art/diorama_cutouts.clip|pine_gnarled_a" -- 497
			local treeH = 215 + i % 3 * 26 -- 500
			local treeW = useB and treeH * (308 / 364) or treeH * (400 / 310) -- 501
			local depthDim = math.max(0.45, 1 - (tz - 170) / 360) -- 502
			scene:addCutout3D( -- 503
				framePath, -- 503
				tx, -- 503
				-12, -- 503
				tz, -- 503
				treeW, -- 503
				treeH, -- 503
				{ -- 503
					bucket = LP_BUCKET.BACKDROP, -- 504
					facing = i % 3 == 0 and -1 or 1, -- 505
					anchorX = 0.5, -- 506
					anchorY = 0, -- 507
					color = rgba( -- 508
						math.floor(92 * depthDim + 18 + 0.5), -- 509
						math.floor(118 * depthDim + 24 + 0.5), -- 510
						math.floor(124 * depthDim + 28 + 0.5), -- 511
						255 -- 512
					), -- 512
					opacity = 0.92, -- 514
					sortBias = 0.04 + i % 3 * 0.01 -- 515
				} -- 515
			) -- 515
			i = i + 1 -- 493
		end -- 493
	end -- 493
	local towerX = ox + 1525 -- 520
	scene:addCutout3D( -- 521
		"assets/art/diorama_cutouts.clip|north_tower_distant", -- 522
		towerX, -- 523
		34, -- 524
		340, -- 525
		126, -- 526
		162, -- 527
		{ -- 528
			bucket = LP_BUCKET.BACKDROP, -- 529
			anchorX = 0.5, -- 530
			anchorY = 0, -- 531
			color = rgba(154, 174, 192, 255), -- 532
			opacity = 0.95, -- 533
			sortBias = 0.14 -- 534
		} -- 534
	) -- 534
	scene:addFogBand( -- 539
		ox - 160, -- 539
		ox + 1780, -- 539
		-30, -- 539
		148, -- 539
		250, -- 539
		rgba(28, 42, 48, 255), -- 539
		0.62, -- 539
		0.06, -- 539
		{bucket = LP_BUCKET.BACKDROP} -- 539
	) -- 539
	scene:flush(bgDraw, bgGlow, ctx.dioramaBg) -- 543
	local lampPulse = 0.84 + 0.16 * math.sin(self.animTime * 2.3) -- 546
	local lampPt = projectWorld3D( -- 547
		towerX - 4, -- 547
		146, -- 547
		330, -- 547
		cam, -- 547
		self.proj -- 547
	) -- 547
	fillRadialGlow( -- 548
		bgGlow, -- 549
		lampPt.x, -- 550
		lampPt.y, -- 551
		42 * lampPulse, -- 552
		42 * lampPulse, -- 553
		Color( -- 554
			246, -- 554
			208, -- 554
			134, -- 554
			math.floor(115 * lampPulse + 0.5) -- 554
		), -- 554
		Color(232, 176, 86, 0), -- 555
		16 -- 556
	) -- 556
	bgDraw:drawRect( -- 558
		Rect(lampPt.x - 3.5, lampPt.y - 5.5, 7, 11), -- 558
		Color(255, 232, 174, 240) -- 558
	) -- 558
	bgGlow:drawDot( -- 559
		Vec2(lampPt.x, lampPt.y), -- 559
		3.4, -- 559
		Color(255, 246, 218, 250) -- 559
	) -- 559
	return true -- 561
end -- 451
function ForestCreekScene.prototype.drawWorld(self, fgDraw, fgGlow, _worldArt, ctx) -- 564
	local p = ctx.p -- 570
	local cam = ctx.cam -- 571
	local ox = p.ox -- 572
	local scene = __TS__New(LowpolyScene, cam, self.proj, FOREST_CREEK_LIGHT) -- 573
	scene:addBox({ -- 576
		x0 = ox - 40, -- 577
		x1 = ox + 1190, -- 578
		y0 = -52, -- 579
		y1 = 0, -- 580
		z0 = -26, -- 581
		z1 = 92, -- 582
		material = MAT_MOSS_GROUND, -- 583
		bucket = LP_BUCKET.MIDGROUND, -- 584
		highlightTopEdge = true, -- 585
		edgeWidth = 0.7 -- 586
	}) -- 586
	scene:addBox({ -- 589
		x0 = ox + 1180, -- 590
		x1 = ox + 1620, -- 591
		y0 = -14, -- 592
		y1 = 0, -- 593
		z0 = -10, -- 594
		z1 = 24, -- 595
		material = MING_MATERIALS.mingStoneStep, -- 596
		bucket = LP_BUCKET.WALK_DECK, -- 597
		highlightTopEdge = true, -- 598
		edgeWidth = 0.9 -- 599
	}) -- 599
	scene:addWavingQuad3D( -- 602
		vec3(ox + 1170, -6, -44), -- 603
		vec3(ox + 1640, -6, -44), -- 604
		vec3(ox + 1640, -2, -10), -- 605
		vec3(ox + 1170, -2, -10), -- 606
		MAT_CREEK_WATER, -- 607
		{ -- 608
			ampX = 3.4, -- 608
			ampY = 1.4, -- 608
			phase = self.ripplePhase, -- 608
			freqU = 5.2, -- 608
			freqV = 3.1, -- 608
			pin = "none" -- 608
		}, -- 608
		{bucket = LP_BUCKET.WALK_DECK, sortBias = 0.08, subdivX = 6, subdivY = 3} -- 609
	) -- 609
	scene:addWavingQuad3D( -- 611
		vec3(ox + 1170, -2, 24), -- 612
		vec3(ox + 1660, -2, 24), -- 613
		vec3(ox + 1660, 4, 196), -- 614
		vec3(ox + 1170, 4, 196), -- 615
		MAT_CREEK_WATER, -- 616
		{ -- 617
			ampX = 4.2, -- 617
			ampY = 1.6, -- 617
			phase = self.ripplePhase * 0.88 + 1.2, -- 617
			freqU = 6.4, -- 617
			freqV = 3.6, -- 617
			pin = "none" -- 617
		}, -- 617
		{bucket = LP_BUCKET.MIDGROUND, sortBias = 0.04, subdivX = 6, subdivY = 4} -- 618
	) -- 618
	local midTrunks = { -- 622
		150, -- 622
		415, -- 622
		650, -- 622
		910, -- 622
		1255 -- 622
	} -- 622
	local i = 0 -- 623
	do -- 623
		i = 0 -- 624
		while i < #midTrunks do -- 624
			local tx = ox + midTrunks[i + 1] -- 625
			local tz = 42 + i % 2 * 18 -- 626
			local useB = i % 2 == 0 -- 627
			local framePath = useB and "assets/art/diorama_cutouts.clip|pine_gnarled_b" or "assets/art/diorama_cutouts.clip|pine_gnarled_a" -- 628
			local treeH = 228 + i % 2 * 24 -- 631
			local treeW = useB and treeH * (308 / 364) or treeH * (400 / 310) -- 632
			scene:addCutout3D( -- 633
				framePath, -- 633
				tx, -- 633
				-8, -- 633
				tz, -- 633
				treeW, -- 633
				treeH, -- 633
				{ -- 633
					bucket = LP_BUCKET.MIDGROUND, -- 634
					facing = i % 2 == 0 and 1 or -1, -- 635
					anchorX = 0.5, -- 636
					anchorY = 0, -- 637
					color = rgba(142, 164, 168, 255), -- 638
					opacity = 0.96, -- 639
					sortBias = 0.06 -- 640
				} -- 640
			) -- 640
			i = i + 1 -- 624
		end -- 624
	end -- 624
	do -- 624
		i = 0 -- 645
		while i < #p.room.stairs do -- 645
			local st = p.room.stairs[i + 1] -- 646
			scene:addBox({ -- 647
				x0 = st.x0, -- 648
				x1 = st.x1, -- 649
				y0 = 0, -- 650
				y1 = st.y1, -- 651
				z0 = -14, -- 652
				z1 = 42, -- 653
				material = i == 1 and MAT_ROOT_ARCH or MING_MATERIALS.mingStoneStep, -- 654
				bucket = LP_BUCKET.WALK_DECK, -- 655
				highlightTopEdge = true, -- 656
				edgeWidth = 0.9 -- 657
			}) -- 657
			i = i + 1 -- 645
		end -- 645
	end -- 645
	scene:addCutout3D( -- 663
		"assets/art/diorama_cutouts.clip|root_archway", -- 664
		ox + 348, -- 665
		-4, -- 666
		18, -- 667
		148, -- 668
		100, -- 669
		{ -- 670
			bucket = LP_BUCKET.MIDGROUND, -- 671
			anchorX = 0.5, -- 672
			anchorY = 0, -- 673
			color = rgba(176, 194, 186, 255), -- 674
			opacity = 0.98, -- 675
			sortBias = 0.14 -- 676
		} -- 676
	) -- 676
	scene:addBox({ -- 680
		x0 = ox + 690, -- 681
		x1 = ox + 810, -- 682
		y0 = -10, -- 683
		y1 = 5, -- 684
		z0 = 26, -- 685
		z1 = 60, -- 686
		material = MAT_CANAL_STONE, -- 687
		bucket = LP_BUCKET.MIDGROUND, -- 688
		highlightTopEdge = true, -- 689
		edgeWidth = 0.9 -- 690
	}) -- 690
	scene:addQuad3D( -- 692
		vec3(ox + 706, 5, 28), -- 693
		vec3(ox + 742, 5, 28), -- 694
		vec3(ox + 736, 20, 44), -- 695
		vec3(ox + 700, 18, 44), -- 696
		MAT_CANAL_STONE, -- 697
		{bucket = LP_BUCKET.MIDGROUND, sortBias = 0.22, edgeWidth = 1} -- 698
	) -- 698
	do -- 698
		i = 0 -- 702
		while i < #FOREST_BUSH_ZONES do -- 702
			local bz = FOREST_BUSH_ZONES[i + 1] -- 703
			self:buildGrassCluster( -- 704
				scene, -- 704
				ox + bz.x0, -- 704
				ox + bz.x1, -- 704
				0, -- 704
				36, -- 704
				8 -- 704
			) -- 704
			i = i + 1 -- 702
		end -- 702
	end -- 702
	do -- 702
		i = 0 -- 706
		while i < #p.room.solids do -- 706
			local s = p.room.solids[i + 1] -- 707
			if s.x >= ox + 1500 then -- 708
				scene:addBox({ -- 710
					x0 = s.x, -- 711
					x1 = s.x + s.w, -- 712
					y0 = s.y, -- 713
					y1 = s.y + s.h, -- 714
					z0 = 10, -- 715
					z1 = 72, -- 716
					material = MING_MATERIALS.mingBrickDark, -- 717
					bucket = LP_BUCKET.MIDGROUND, -- 718
					highlightTopEdge = true -- 719
				}) -- 719
			end -- 719
			i = i + 1 -- 706
		end -- 706
	end -- 706
	do -- 706
		i = 0 -- 725
		while i < #TWIG_OFFSETS do -- 725
			local tx = ox + TWIG_OFFSETS[i + 1] -- 726
			scene:addTri3D( -- 727
				vec3(tx - 12, 0.8, -5), -- 728
				vec3(tx + 12, 0.8, -3), -- 729
				vec3(tx + 3, 6.2, 2), -- 730
				MAT_TWIG, -- 731
				{bucket = LP_BUCKET.PROP, sortBias = 0.15, edgeWidth = 1} -- 732
			) -- 732
			scene:addTri3D( -- 734
				vec3(tx - 8, 0.8, 3), -- 735
				vec3(tx + 14, 0.8, 5), -- 736
				vec3(tx - 2, 5.2, -2), -- 737
				MAT_TWIG, -- 738
				{bucket = LP_BUCKET.PROP, sortBias = 0.16, edgeWidth = 0.9} -- 739
			) -- 739
			i = i + 1 -- 725
		end -- 725
	end -- 725
	scene:addContactShadow( -- 744
		p.player.x, -- 744
		p.player.y, -- 744
		14, -- 744
		10, -- 744
		0.8, -- 744
		{bucket = LP_BUCKET.PROP, sortBias = 0.45} -- 744
	) -- 744
	if p.room.story ~= nil and p.room.story.dog ~= nil then -- 745
		scene:addContactShadow( -- 746
			p.dogX, -- 746
			0, -- 746
			18, -- 746
			11, -- 746
			0.82, -- 746
			{bucket = LP_BUCKET.PROP, sortBias = 0.44} -- 746
		) -- 746
	end -- 746
	scene:flush(fgDraw, fgGlow, ctx.dioramaWorld) -- 749
	self:drawCreekWaterReflection(fgDraw, fgGlow, p, cam) -- 752
	do -- 752
		i = 0 -- 755
		while i < #self.splinters do -- 755
			local sp = self.splinters[i + 1] -- 756
			local a = clamp01(sp.life / sp.maxLife) -- 757
			local sx = cam:sx(sp.x) -- 758
			local sy = cam:sy(sp.y) -- 759
			fgDraw:drawSegment( -- 760
				Vec2(sx - sp.len, sy - 1), -- 760
				Vec2(sx + sp.len, sy + 2), -- 760
				1.3, -- 760
				Color( -- 760
					204, -- 760
					182, -- 760
					146, -- 760
					math.floor(235 * a + 0.5) -- 760
				) -- 760
			) -- 760
			i = i + 1 -- 755
		end -- 755
	end -- 755
	return true -- 763
end -- 564
function ForestCreekScene.prototype.buildGrassCluster(self, scene, x0, x1, y0, h, z) -- 766
	local count = math.max( -- 767
		7, -- 767
		math.floor((x1 - x0) / 10) -- 767
	) -- 767
	local span = (x1 - x0) / count -- 768
	local k = 0 -- 769
	do -- 769
		k = 0 -- 770
		while k < count do -- 770
			local bx = x0 + (k + 0.5) * span -- 771
			local lean = (k * 29 % 11 - 5) * 1.3 -- 772
			local sway = math.sin(self.animTime * 1.9 + bx * 0.06) * 2.8 + lean -- 773
			local tipH = h * (0.58 + k * 37 % 10 * 0.048) -- 774
			scene:addTri3D( -- 775
				vec3(bx - span * 0.42, y0, z), -- 776
				vec3(bx + span * 0.42, y0, z), -- 777
				vec3(bx + sway, y0 + tipH, z - 2), -- 778
				MAT_GRASS_BACK, -- 779
				{bucket = LP_BUCKET.PROP, sortBias = 0.1 + k * 0.005, edgeWidth = 0.45} -- 780
			) -- 780
			k = k + 1 -- 770
		end -- 770
	end -- 770
end -- 766
function ForestCreekScene.prototype.drawCreekWaterReflection(self, fgDraw, fgGlow, p, cam) -- 785
	local ox = p.ox -- 791
	if cam:sx(ox + 1230) > cam.viewW + 120 then -- 792
		return -- 793
	end -- 793
	local lampPulse = 0.84 + 0.16 * math.sin(self.animTime * 2.3) -- 795
	local reflCenterX = ox + 1438 -- 796
	local r = 0 -- 799
	do -- 799
		r = 0 -- 800
		while r < 10 do -- 800
			local z = r < 4 and -34 + r * 6 or 32 + (r - 4) * 24 -- 801
			local wx = ox + 1295 + r * 32 + math.sin(self.ripplePhase * 0.75 + r * 1.4) * 14 -- 802
			local pL = projectWorld3D( -- 803
				wx - 26, -- 803
				-3, -- 803
				z, -- 803
				cam, -- 803
				self.proj -- 803
			) -- 803
			local pR = projectWorld3D( -- 804
				wx + 26, -- 804
				-3, -- 804
				z, -- 804
				cam, -- 804
				self.proj -- 804
			) -- 804
			fgGlow:drawSegment( -- 805
				Vec2(pL.x, pL.y), -- 805
				Vec2(pR.x, pR.y), -- 805
				1.1, -- 805
				Color(146, 178, 198, 72) -- 805
			) -- 805
			r = r + 1 -- 800
		end -- 800
	end -- 800
	local bands = 9 -- 809
	do -- 809
		r = 0 -- 810
		while r < bands do -- 810
			local frac = r / (bands - 1) -- 811
			local z = -34 + frac * 22 -- 812
			local drift = math.sin(self.ripplePhase * (1.25 + frac * 0.4) + r * 1.35) * (6 + frac * 9) -- 813
			local halfW = (18 - frac * 8) * (0.75 + 0.25 * math.cos(self.ripplePhase * 1.7 + r)) -- 814
			local wy = -4.5 + frac * 2.5 -- 815
			local pL = projectWorld3D( -- 816
				reflCenterX + drift - halfW, -- 816
				wy, -- 816
				z, -- 816
				cam, -- 816
				self.proj -- 816
			) -- 816
			local pR = projectWorld3D( -- 817
				reflCenterX + drift + halfW, -- 817
				wy, -- 817
				z, -- 817
				cam, -- 817
				self.proj -- 817
			) -- 817
			local a = (0.42 + 0.5 * (1 - frac)) * lampPulse -- 818
			fgDraw:drawSegment( -- 819
				Vec2(pL.x, pL.y), -- 819
				Vec2(pR.x, pR.y), -- 819
				2.1 - frac * 0.7, -- 819
				Color( -- 819
					242, -- 819
					198, -- 819
					118, -- 819
					math.floor(190 * a + 0.5) -- 819
				) -- 819
			) -- 819
			fgGlow:drawSegment( -- 820
				Vec2(pL.x, pL.y), -- 820
				Vec2(pR.x, pR.y), -- 820
				3.6 - frac * 1.1, -- 820
				Color( -- 820
					248, -- 820
					214, -- 820
					140, -- 820
					math.floor(135 * a + 0.5) -- 820
				) -- 820
			) -- 820
			r = r + 1 -- 810
		end -- 810
	end -- 810
	local poolP = projectWorld3D( -- 823
		reflCenterX + 22, -- 823
		0, -- 823
		56, -- 823
		cam, -- 823
		self.proj -- 823
	) -- 823
	fillRadialGlow( -- 824
		fgGlow, -- 825
		poolP.x, -- 826
		poolP.y, -- 827
		58 * lampPulse, -- 828
		18 * lampPulse, -- 829
		Color( -- 830
			246, -- 830
			206, -- 830
			128, -- 830
			math.floor(92 * lampPulse + 0.5) -- 830
		), -- 830
		Color(232, 174, 88, 0), -- 831
		16 -- 832
	) -- 832
end -- 785
function ForestCreekScene.prototype.drawPropsOverlay(self, _fgDraw, _fgGlow, _worldArt, _ctx) -- 837
	return true -- 843
end -- 837
function ForestCreekScene.prototype.drawActorsOverlay(self, fgDraw, fgGlow, worldArt, ctx) -- 847
	local p = ctx.p -- 853
	local cam = ctx.cam -- 854
	local px = cam:sx(p.player.x) -- 857
	local pTopY = cam:sy(p.player.y + p.player.h) -- 858
	local fDir = p.player.facing >= 0 and 1 or -1 -- 859
	local shY = pTopY - cam:len(16.5) -- 860
	fgDraw:drawSegment( -- 861
		Vec2( -- 862
			px - fDir * cam:len(7.5), -- 862
			shY - cam:len(4) -- 862
		), -- 862
		Vec2( -- 863
			px - fDir * cam:len(5.5), -- 863
			shY + cam:len(3.5) -- 863
		), -- 863
		1.3, -- 864
		Color(196, 212, 220, 145) -- 865
	) -- 865
	fgDraw:drawSegment( -- 867
		Vec2( -- 868
			px - fDir * cam:len(5.5), -- 868
			shY + cam:len(3.5) -- 868
		), -- 868
		Vec2( -- 869
			px + fDir * cam:len(3.5), -- 869
			shY + cam:len(5.2) -- 869
		), -- 869
		1.2, -- 870
		Color(206, 220, 228, 135) -- 871
	) -- 871
	if self.xiaomanListenTimer > 0 then -- 875
		local k = smoothstep(0, 0.12, self.xiaomanListenTimer) * clamp01(self.xiaomanListenTimer / 0.52) -- 876
		local earX = px + self.xiaomanListenDir * cam:len(8) -- 877
		local earY = pTopY - cam:len(10) -- 878
		local r1 = cam:len(6.5 + (1 - k) * 8) -- 879
		local r2 = cam:len(11.5 + (1 - k) * 11) -- 880
		local startAng = self.xiaomanListenDir > 0 and -34 or 146 -- 881
		local endAng = self.xiaomanListenDir > 0 and 34 or 214 -- 882
		fgDraw:drawArc( -- 883
			Vec2(earX, earY), -- 883
			r1, -- 883
			startAng, -- 883
			endAng, -- 883
			1.3, -- 883
			Color( -- 883
				224, -- 883
				218, -- 883
				198, -- 883
				math.floor(185 * k + 0.5) -- 883
			) -- 883
		) -- 883
		fgGlow:drawArc( -- 884
			Vec2(earX, earY), -- 884
			r2, -- 884
			startAng, -- 884
			endAng, -- 884
			1.1, -- 884
			Color( -- 884
				204, -- 884
				218, -- 884
				224, -- 884
				math.floor(135 * k + 0.5) -- 884
			) -- 884
		) -- 884
	end -- 884
	if p.room.story ~= nil and p.room.story.dog ~= nil then -- 888
		local alert = p.dogState == "ear" or p.dogState == "chase" -- 889
		local f = p.dogState == "chase" and (p.player.x >= p.dogX and 1 or -1) or p.dogDir -- 890
		local headX = cam:sx(p.dogX + f * 11) -- 891
		local headY = cam:sy(23.5) -- 892
		local earH = cam:len(alert and 7.6 or 4.8) -- 893
		local earCol = alert and Color(224, 222, 212, 220) or Color(176, 194, 202, 170) -- 894
		fgDraw:drawPolygon( -- 895
			{ -- 895
				Vec2(headX - f * 3.4, headY), -- 896
				Vec2(headX - f * 0.8, headY + earH), -- 897
				Vec2(headX + f * 2.4, headY + 0.8) -- 898
			}, -- 898
			Color(38, 36, 34, 235), -- 899
			1.1, -- 899
			earCol -- 899
		) -- 899
		if alert then -- 900
			local waveR = cam:len(8 + self.animTime * 20 % 13) -- 901
			fgGlow:drawArc( -- 902
				Vec2(headX, headY + earH * 0.75), -- 902
				waveR, -- 902
				42, -- 902
				138, -- 902
				1.2, -- 902
				Color(226, 208, 174, 145) -- 902
			) -- 902
		end -- 902
	end -- 902
	if ctx.paused then -- 907
		local pX = cam.viewW * (0.78 + self.creekReveal * 0.24) -- 908
		worldArt:tryPlace( -- 909
			"pine", -- 909
			"fe04_pause_creek_branch", -- 909
			pX, -- 909
			cam.viewH * 0.42, -- 909
			cam.viewW * 0.48, -- 909
			cam.viewH * 0.62, -- 909
			{ -- 909
				color = Color(14, 20, 22, 255), -- 910
				opacity = 0.9 * (1 - self.creekReveal * 0.7), -- 911
				layer = 5300 -- 912
			} -- 912
		) -- 912
	end -- 912
end -- 847
function ForestCreekScene.prototype.drawForegroundOverlay(self, uiDraw, _uiInkDraw, uiArt, _uiGlow, ctx) -- 923
	local p = ctx.p -- 930
	local cam = ctx.cam -- 931
	local ox = p.ox -- 932
	local inv = 1 / math.max(0.25, ctx.uiScale) -- 933
	local i = 0 -- 936
	do -- 936
		i = 0 -- 937
		while i < #FOREST_BUSH_ZONES do -- 937
			local bz = FOREST_BUSH_ZONES[i + 1] -- 938
			local bw = bz.x1 - bz.x0 -- 939
			local blades = math.max( -- 940
				7, -- 940
				math.floor(bw / 10) -- 940
			) -- 940
			local span = bw / blades -- 941
			local k = 0 -- 942
			do -- 942
				k = 0 -- 943
				while k < blades do -- 943
					local bx = ox + bz.x0 + (k + 0.5) * span -- 944
					local lean = (k * 23 % 9 - 4) * 1.6 -- 945
					local sway = math.sin(self.animTime * 2.1 + bx * 0.06) * 2.6 + lean -- 946
					local tipH = math.min(22, 28 * (0.48 + k * 19 % 7 * 0.048)) -- 947
					local pL = projectWorld3D( -- 948
						bx - span * 0.36, -- 948
						-2, -- 948
						-18, -- 948
						cam, -- 948
						self.proj -- 948
					) -- 948
					local pR = projectWorld3D( -- 949
						bx + span * 0.36, -- 949
						-2, -- 949
						-18, -- 949
						cam, -- 949
						self.proj -- 949
					) -- 949
					local pT = projectWorld3D( -- 950
						bx + sway, -- 950
						tipH, -- 950
						-20, -- 950
						cam, -- 950
						self.proj -- 950
					) -- 950
					drawUiTri( -- 951
						uiDraw, -- 951
						pL, -- 951
						pR, -- 951
						pT, -- 951
						Color(14, 26, 22, 232), -- 951
						Color(20, 36, 30, 232), -- 951
						Color(46, 78, 64, 224), -- 951
						inv -- 951
					) -- 951
					k = k + 1 -- 943
				end -- 943
			end -- 943
			i = i + 1 -- 937
		end -- 937
	end -- 937
	local nearCreek = smoothstep(ox + 1060, ox + 1240, p.player.x) -- 957
	if nearCreek > 0.02 then -- 958
		local uw = ctx.uiW -- 959
		local uh = ctx.uiH -- 960
		local partShift = self.creekReveal * uw * 0.4 -- 961
		local liftShift = self.creekReveal * uh * 0.18 -- 962
		local boughOp = clamp01(nearCreek * (1 - self.creekReveal * 0.34)) -- 963
		local sway = math.sin(self.animTime * 1.45) * 6 -- 964
		local boughTint = Color(34, 52, 50, 255) -- 965
		uiArt:tryPlacePath( -- 968
			"assets/art/diorama_cutouts.clip|fg_pine_bough", -- 969
			"forest_fg_bough_right_main", -- 970
			uw * 0.78 + partShift + sway * 0.5, -- 971
			uh * 0.78 + liftShift, -- 972
			uw * 0.56, -- 973
			uh * 0.46, -- 974
			{ -- 975
				anchorX = 0.5, -- 976
				anchorY = 0.5, -- 977
				facing = -1, -- 978
				angle = 4 + math.sin(self.animTime * 1.2) * 1.4, -- 979
				color = boughTint, -- 980
				opacity = 0.96 * boughOp, -- 981
				smooth = true, -- 982
				layer = 0 -- 983
			} -- 983
		) -- 983
		uiArt:tryPlacePath( -- 986
			"assets/art/diorama_cutouts.clip|fg_pine_bough", -- 987
			"forest_fg_bough_right_sub", -- 988
			uw * 0.94 + partShift * 0.85 + sway * 0.3, -- 989
			uh * 0.66 + liftShift * 0.8, -- 990
			uw * 0.42, -- 991
			uh * 0.34, -- 992
			{ -- 993
				anchorX = 0.5, -- 994
				anchorY = 0.5, -- 995
				facing = -1, -- 996
				angle = -8, -- 997
				color = Color(24, 38, 38, 255), -- 998
				opacity = 0.9 * boughOp, -- 999
				smooth = true, -- 1000
				layer = 0 -- 1001
			} -- 1001
		) -- 1001
		local lShift = self.creekReveal * uw * 0.24 -- 1005
		uiArt:tryPlacePath( -- 1006
			"assets/art/diorama_cutouts.clip|fg_pine_bough", -- 1007
			"forest_fg_bough_left", -- 1008
			uw * 0.16 - lShift - sway * 0.4, -- 1009
			uh * 0.82 + liftShift * 0.55, -- 1010
			uw * 0.44, -- 1011
			uh * 0.36, -- 1012
			{ -- 1013
				anchorX = 0.5, -- 1014
				anchorY = 0.5, -- 1015
				facing = 1, -- 1016
				angle = -6 - math.sin(self.animTime * 1.1) * 1.2, -- 1017
				color = boughTint, -- 1018
				opacity = 0.88 * boughOp, -- 1019
				smooth = true, -- 1020
				layer = 0 -- 1021
			} -- 1021
		) -- 1021
	end -- 1021
	return false -- 1026
end -- 923
return ____exports -- 923
