-- [ts]: world_facade.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 11
local Color = ____Dora.Color -- 11
local Rect = ____Dora.Rect -- 11
local Vec2 = ____Dora.Vec2 -- 11
local ____theme = require("Script.watch.fe.theme") -- 15
local fillRadialGlow = ____theme.fillRadialGlow -- 15
local fillVGradRect = ____theme.fillVGradRect -- 15
--- 第一幕无缝古城（city_night，0..7200）1:1 建筑立面序列
local CITY_NIGHT_FACADES = { -- 41
	{ -- 43
		id = "cn_house", -- 44
		clip = "assets/art/world_facades.clip|facade_prologue", -- 45
		worldX = 0, -- 46
		worldW = 640, -- 47
		worldH = 268, -- 48
		lanterns = {{dx = 452, dy = 142, radius = 66, warm = true}} -- 49
	}, -- 49
	{ -- 51
		id = "cn_courtyard", -- 52
		clip = "assets/art/world_facades.clip|facade_courtyard", -- 53
		worldX = 640, -- 54
		worldW = 320, -- 55
		worldH = 230, -- 56
		lanterns = {{dx = 158, dy = 118, radius = 52, warm = true}} -- 57
	}, -- 57
	{ -- 60
		id = "cn_market_west", -- 61
		clip = "assets/art/world_facades.clip|facade_street", -- 62
		worldX = 960, -- 63
		worldW = 600, -- 64
		worldH = 248, -- 65
		lanterns = {{dx = 72, dy = 108, radius = 46, warm = true}, {dx = 302, dy = 104, radius = 50, warm = true}, {dx = 554, dy = 108, radius = 46, warm = true}} -- 66
	}, -- 66
	{ -- 72
		id = "cn_drygoods", -- 73
		clip = "assets/art/world_facades.clip|facade_drygoods", -- 74
		worldX = 1560, -- 75
		worldW = 620, -- 76
		worldH = 268, -- 77
		lanterns = {{dx = 215, dy = 96, radius = 62, warm = true}, {dx = 575, dy = 112, radius = 54, warm = true}} -- 78
	}, -- 78
	{ -- 83
		id = "cn_market_east", -- 84
		clip = "assets/art/world_facades.clip|facade_street", -- 85
		worldX = 2180, -- 86
		worldW = 560, -- 87
		worldH = 244, -- 88
		facing = -1, -- 89
		tint = Color(230, 232, 240, 255), -- 90
		lanterns = {{dx = 278, dy = 102, radius = 46, warm = true}} -- 91
	}, -- 91
	{ -- 96
		id = "cn_archway", -- 97
		clip = "assets/art/world_facades.clip|facade_archway", -- 98
		worldX = 2740, -- 99
		worldW = 580, -- 100
		worldH = 286, -- 101
		lanterns = {{dx = 156, dy = 106, radius = 50, warm = true}, {dx = 424, dy = 106, radius = 50, warm = true}} -- 102
	}, -- 102
	{ -- 107
		id = "cn_checkpoint", -- 108
		clip = "assets/art/world_facades.clip|facade_checkpoint", -- 109
		worldX = 3320, -- 110
		worldW = 560, -- 111
		worldH = 258, -- 112
		lanterns = {{dx = 318, dy = 112, radius = 52, warm = true}, {dx = 528, dy = 104, radius = 44, warm = true}} -- 113
	}, -- 113
	{ -- 119
		id = "cn_granary_w", -- 120
		clip = "assets/art/world_facades.clip|facade_granary", -- 121
		worldX = 3880, -- 122
		worldW = 730, -- 123
		worldH = 268, -- 124
		lanterns = {{dx = 124, dy = 122, radius = 48, warm = true}, {dx = 454, dy = 112, radius = 52, warm = true}} -- 125
	}, -- 125
	{ -- 130
		id = "cn_granary_e", -- 131
		clip = "assets/art/world_facades.clip|facade_granary", -- 132
		worldX = 4610, -- 133
		worldW = 730, -- 134
		worldH = 268, -- 135
		facing = -1, -- 136
		tint = Color(238, 236, 232, 255), -- 137
		lanterns = {{dx = 266, dy = 112, radius = 52, warm = true}, {dx = 604, dy = 122, radius = 48, warm = true}} -- 138
	}, -- 138
	{ -- 144
		id = "cn_rampart", -- 145
		clip = "assets/art/world_facades.clip|facade_checkpoint", -- 146
		worldX = 5340, -- 147
		worldW = 540, -- 148
		worldH = 266, -- 149
		facing = -1, -- 150
		tint = Color(216, 210, 220, 255), -- 151
		lanterns = {{dx = 210, dy = 108, radius = 48, warm = true}} -- 152
	}, -- 152
	{ -- 154
		id = "cn_north_gate", -- 155
		clip = "assets/art/world_facades.clip|facade_gate", -- 156
		worldX = 5880, -- 157
		worldW = 960, -- 158
		worldH = 332, -- 159
		lanterns = {{dx = 82, dy = 254, radius = 92, warm = true}, {dx = 492, dy = 248, radius = 74, warm = true}} -- 160
	}, -- 160
	{ -- 165
		id = "cn_outside_peek", -- 166
		clip = "assets/art/world_facades.clip|facade_ridge", -- 167
		worldX = 6840, -- 168
		worldW = 540, -- 169
		worldH = 256 -- 170
	} -- 170
} -- 170
local CITY_NIGHT_INTERIORS = {{ -- 174
	id = "house", -- 175
	x0 = 0, -- 175
	x1 = 640, -- 175
	roofH = 112, -- 175
	eaveY = 174, -- 175
	label = "周家后屋" -- 175
}, { -- 176
	id = "granary", -- 176
	x0 = 3880, -- 176
	x1 = 5340, -- 176
	roofH = 118, -- 176
	eaveY = 168, -- 176
	label = "军粮棚" -- 176
}} -- 176
--- 第二幕男主线连续北山道（north_road，0..5600）1:1 建筑与山道立面序列
local NORTH_ROAD_FACADES = { -- 180
	{ -- 182
		id = "nr_out_1", -- 183
		clip = "assets/art/world_facades.clip|facade_ridge", -- 184
		worldX = -60, -- 185
		worldW = 680, -- 186
		worldH = 262 -- 187
	}, -- 187
	{ -- 189
		id = "nr_out_2", -- 190
		clip = "assets/art/world_facades.clip|facade_ridge", -- 191
		worldX = 620, -- 192
		worldW = 660, -- 193
		worldH = 258, -- 194
		facing = -1, -- 195
		tint = Color(235, 240, 248, 255) -- 196
	}, -- 196
	{ -- 198
		id = "nr_out_3", -- 199
		clip = "assets/art/world_facades.clip|facade_ridge", -- 200
		worldX = 1280, -- 201
		worldW = 640, -- 202
		worldH = 260 -- 203
	}, -- 203
	{ -- 206
		id = "nr_mid_l", -- 207
		clip = "assets/art/world_facades.clip|facade_ridge", -- 208
		worldX = 1920, -- 209
		worldW = 580, -- 210
		worldH = 254, -- 211
		facing = -1 -- 212
	}, -- 212
	{ -- 214
		id = "nr_shelter", -- 215
		clip = "assets/art/world_facades.clip|facade_shelter", -- 216
		worldX = 2500, -- 217
		worldW = 440, -- 218
		worldH = 238, -- 219
		lanterns = {{dx = 220, dy = 128, radius = 96, warm = true}} -- 220
	}, -- 220
	{ -- 222
		id = "nr_mid_r", -- 223
		clip = "assets/art/world_facades.clip|facade_ridge", -- 224
		worldX = 2940, -- 225
		worldW = 680, -- 226
		worldH = 260 -- 227
	}, -- 227
	{ -- 230
		id = "nr_cliff_1", -- 231
		clip = "assets/art/world_facades.clip|facade_ridge", -- 232
		worldX = 3620, -- 233
		worldW = 680, -- 234
		worldH = 268, -- 235
		facing = -1, -- 236
		tint = Color(242, 236, 230, 255) -- 237
	}, -- 237
	{ -- 239
		id = "nr_cliff_2", -- 240
		clip = "assets/art/world_facades.clip|facade_ridge", -- 241
		worldX = 4300, -- 242
		worldW = 680, -- 243
		worldH = 274, -- 244
		tint = Color(248, 238, 224, 255) -- 245
	}, -- 245
	{ -- 247
		id = "nr_cliff_3", -- 248
		clip = "assets/art/world_facades.clip|facade_ridge", -- 249
		worldX = 4980, -- 250
		worldW = 720, -- 251
		worldH = 282, -- 252
		facing = -1, -- 253
		tint = Color(255, 242, 224, 255) -- 254
	} -- 254
} -- 254
--- 室内与室外衔接门洞框（在世界空间绘制实木门框与门槛，消除建筑拼接硬边）
local CITY_NIGHT_THRESHOLDS = {{x = 640, h = 176, arch = false}, {x = 3880, h = 184, arch = false}, {x = 5340, h = 192, arch = true}} -- 259
____exports.WorldFacadeRenderer = __TS__Class() -- 265
local WorldFacadeRenderer = ____exports.WorldFacadeRenderer -- 265
WorldFacadeRenderer.name = "WorldFacadeRenderer" -- 265
function WorldFacadeRenderer.prototype.____constructor(self) -- 265
	self.roofAlphas = {house = 0, granary = 0.9} -- 267
end -- 265
function WorldFacadeRenderer.prototype.supports(self, roomKey) -- 272
	return roomKey == "city_night" or roomKey == "north_road" -- 273
end -- 272
function WorldFacadeRenderer.prototype.drawBackdrop(self, bgDraw, bgGlow, backdropArt, p, cam, time) -- 277
	local key = p.room.key -- 285
	if not self:supports(key) then -- 286
		return false -- 287
	end -- 287
	local w = cam.viewW -- 289
	local h = cam.viewH -- 290
	local span = math.max(1, p.room.maxX - p.room.minX) -- 291
	local prog = math.max( -- 292
		0, -- 292
		math.min(1, (cam.x - p.room.minX) / span) -- 292
	) -- 292
	local backRoadY = cam:sy(0, p.room.depth ~= nil and p.room.depth.max or 0) -- 293
	local isDawn = key == "north_road" and math.max(0, (prog - 0.55) / 0.45) or 0 -- 296
	local skyTop = Color( -- 297
		math.floor(8 + isDawn * 20 + 0.5), -- 298
		math.floor(13 + isDawn * 22 + 0.5), -- 299
		math.floor(24 + isDawn * 26 + 0.5), -- 300
		255 -- 301
	) -- 301
	local skyMid = Color( -- 303
		math.floor(17 + isDawn * 48 + 0.5), -- 304
		math.floor(26 + isDawn * 36 + 0.5), -- 305
		math.floor(44 + isDawn * 28 + 0.5), -- 306
		255 -- 307
	) -- 307
	local skyHorizon = Color( -- 309
		math.floor(26 + isDawn * 76 + 0.5), -- 310
		math.floor(35 + isDawn * 50 + 0.5), -- 311
		math.floor(52 + isDawn * 24 + 0.5), -- 312
		255 -- 313
	) -- 313
	local splitY = math.max(backRoadY + 12, h * 0.46) -- 315
	fillVGradRect( -- 316
		bgDraw, -- 316
		0, -- 316
		splitY, -- 316
		w, -- 316
		h - splitY, -- 316
		skyMid, -- 316
		skyTop -- 316
	) -- 316
	fillVGradRect( -- 317
		bgDraw, -- 317
		0, -- 317
		0, -- 317
		w, -- 317
		splitY, -- 317
		skyHorizon, -- 317
		skyMid -- 317
	) -- 317
	local fireStrength = key == "city_night" and 0.55 + 0.35 * (1 - prog) + (prog > 0.72 and 0.38 or 0) or math.max(0.08, 0.42 * (1 - prog)) -- 320
	local firePulse = 0.88 + 0.12 * math.sin(time * 2.3) -- 323
	fillRadialGlow( -- 324
		bgGlow, -- 325
		w * (key == "city_night" and prog > 0.72 and 0.22 or 0.14), -- 326
		backRoadY + h * 0.18, -- 327
		w * 0.36, -- 328
		h * 0.3, -- 329
		Color( -- 330
			178, -- 330
			66, -- 330
			36, -- 330
			math.floor(42 * fireStrength * firePulse + 0.5) -- 330
		), -- 330
		Color(120, 32, 18, 0), -- 331
		16 -- 332
	) -- 332
	local moonX = w * (0.34 - prog * 0.12) -- 336
	local moonY = h * (0.78 + isDawn * 0.06) -- 337
	local moonR = math.max(18, h * 0.04) -- 338
	local moonAlpha = math.floor(215 * (1 - isDawn * 0.45) + 0.5) -- 339
	fillRadialGlow( -- 340
		bgGlow, -- 341
		moonX, -- 342
		moonY, -- 343
		moonR * 4.8, -- 344
		moonR * 4.8, -- 345
		Color( -- 346
			148, -- 346
			178, -- 346
			212, -- 346
			math.floor(30 * (1 - isDawn * 0.4) + 0.5) -- 346
		), -- 346
		Color(18, 30, 52, 0), -- 347
		16 -- 348
	) -- 348
	bgDraw:drawCircle( -- 350
		Vec2(moonX, moonY), -- 350
		moonR, -- 350
		Color(224, 234, 244, moonAlpha) -- 350
	) -- 350
	local towerScale = key == "north_road" and 0.78 + prog * 0.72 or 0.46 + prog * 0.36 -- 353
	local towerSx = w * (key == "north_road" and 0.86 - prog * 0.1 or 0.88 - prog * 0.06) -- 356
	local towerSy = backRoadY + h * (key == "north_road" and 0.18 or 0.24) -- 357
	local tw = 116 * towerScale -- 358
	local th = 148 * towerScale -- 359
	backdropArt:tryPlacePath( -- 360
		"assets/art/diorama_cutouts.clip|north_tower_distant", -- 361
		"wf_distant_tower", -- 362
		towerSx, -- 363
		towerSy, -- 364
		tw, -- 365
		th, -- 366
		{ -- 367
			anchorX = 0.5, -- 368
			anchorY = 0, -- 369
			preserveAspect = true, -- 370
			opacity = key == "north_road" and 0.82 or 0.56, -- 371
			layer = 0 -- 372
		} -- 372
	) -- 372
	local lampX = towerSx + tw * 0.02 -- 376
	local lampY = towerSy + th * 0.72 -- 377
	local lampPulse = 0.82 + 0.18 * math.sin(time * 2.8) -- 378
	fillRadialGlow( -- 379
		bgGlow, -- 380
		lampX, -- 381
		lampY, -- 382
		18 * towerScale, -- 383
		18 * towerScale, -- 384
		Color( -- 385
			248, -- 385
			198, -- 385
			114, -- 385
			math.floor(92 * lampPulse + 0.5) -- 385
		), -- 385
		Color(248, 180, 90, 0), -- 386
		10 -- 387
	) -- 387
	bgDraw:drawRect( -- 389
		Rect(lampX - 2 * towerScale, lampY - 2.5 * towerScale, 4 * towerScale, 5 * towerScale), -- 390
		Color(255, 226, 158, 235) -- 391
	) -- 391
	local list = key == "city_night" and CITY_NIGHT_FACADES or NORTH_ROAD_FACADES -- 395
	local halfViewWorld = w * 0.5 / math.max(0.1, cam.ppu) + 280 -- 396
	local visLeft = cam.x - halfViewWorld -- 397
	local visRight = cam.x + halfViewWorld -- 398
	local baseY = backRoadY - cam:len(6) -- 399
	local i = 0 -- 401
	do -- 401
		i = 0 -- 402
		while i < #list do -- 402
			do -- 402
				local seg = list[i + 1] -- 403
				if seg.worldX + seg.worldW < visLeft or seg.worldX > visRight then -- 404
					goto __continue7 -- 405
				end -- 405
				local sx = cam:sx(seg.worldX) -- 407
				local sw = cam:len(seg.worldW + 2) -- 408
				local sh = cam:len(seg.worldH) -- 409
				local anchorX = seg.facing == -1 and 1 or 0 -- 410
				backdropArt:tryPlacePath( -- 411
					seg.clip, -- 412
					seg.id, -- 413
					sx, -- 414
					baseY, -- 415
					sw, -- 416
					sh, -- 417
					{ -- 418
						anchorX = anchorX, -- 419
						anchorY = 0, -- 420
						preserveAspect = false, -- 421
						facing = seg.facing or 1, -- 422
						color = seg.tint, -- 423
						opacity = 1, -- 424
						layer = 2 -- 425
					} -- 425
				) -- 425
				if seg.lanterns ~= nil then -- 429
					local li = 0 -- 430
					do -- 430
						li = 0 -- 431
						while li < #seg.lanterns do -- 431
							local lt = seg.lanterns[li + 1] -- 432
							local lx = cam:sx(seg.worldX + lt.dx) -- 433
							local ly = baseY + cam:len(lt.dy) -- 434
							local r = cam:len(lt.radius) -- 435
							local fl = 0.86 + 0.14 * math.sin(time * 3.1 + seg.worldX * 0.02 + li * 1.9) -- 436
							fillRadialGlow( -- 437
								bgGlow, -- 438
								lx, -- 439
								ly, -- 440
								r, -- 441
								r, -- 442
								Color( -- 443
									238, -- 443
									158, -- 443
									72, -- 443
									math.floor(44 * fl + 0.5) -- 443
								), -- 443
								Color(238, 128, 42, 0), -- 444
								12 -- 445
							) -- 445
							li = li + 1 -- 431
						end -- 431
					end -- 431
				end -- 431
			end -- 431
			::__continue7:: -- 431
			i = i + 1 -- 402
		end -- 402
	end -- 402
	if key == "city_night" then -- 452
		local ti = 0 -- 453
		do -- 453
			ti = 0 -- 454
			while ti < #CITY_NIGHT_THRESHOLDS do -- 454
				do -- 454
					local thd = CITY_NIGHT_THRESHOLDS[ti + 1] -- 455
					if thd.x + 80 < visLeft or thd.x - 80 > visRight then -- 456
						goto __continue14 -- 457
					end -- 457
					local tx = cam:sx(thd.x) -- 459
					local pw = cam:len(16) -- 460
					local ph = cam:len(thd.h) -- 461
					bgDraw:drawRect( -- 463
						Rect(tx - pw * 0.5, baseY, pw, ph), -- 463
						Color(32, 22, 16, 250), -- 463
						1, -- 463
						Color(10, 8, 8, 255) -- 463
					) -- 463
					bgDraw:drawRect( -- 464
						Rect( -- 464
							tx - pw * 1.4, -- 464
							baseY + ph - cam:len(14), -- 464
							pw * 2.8, -- 464
							cam:len(14) -- 464
						), -- 464
						Color(40, 26, 18, 250), -- 464
						1, -- 464
						Color(12, 9, 8, 255) -- 464
					) -- 464
				end -- 464
				::__continue14:: -- 464
				ti = ti + 1 -- 454
			end -- 454
		end -- 454
	end -- 454
	fillVGradRect( -- 469
		bgGlow, -- 469
		0, -- 469
		backRoadY - 4, -- 469
		w, -- 469
		h * 0.1, -- 469
		Color(38, 48, 66, 26), -- 469
		Color(38, 48, 66, 0) -- 469
	) -- 469
	return true -- 470
end -- 277
function WorldFacadeRenderer.prototype.drawInteriorCutaways(self, overlayDraw, worldArt, p, cam, dt) -- 478
	if p.room.key ~= "city_night" then -- 485
		return -- 486
	end -- 486
	local px = p.player.x -- 488
	local backRoadY = cam:sy(0, p.room.depth ~= nil and p.room.depth.max or 0) -- 489
	local halfViewWorld = cam.viewW * 0.5 / math.max(0.1, cam.ppu) + 220 -- 490
	local visLeft = cam.x - halfViewWorld -- 491
	local visRight = cam.x + halfViewWorld -- 492
	local i = 0 -- 494
	do -- 494
		i = 0 -- 495
		while i < #CITY_NIGHT_INTERIORS do -- 495
			do -- 495
				local z = CITY_NIGHT_INTERIORS[i + 1] -- 496
				local inside = px >= z.x0 - 20 and px <= z.x1 + 18 -- 497
				local target = inside and 0 or 0.88 -- 498
				local cur = self.roofAlphas[z.id] or target -- 499
				local next = cur + (target - cur) * math.min(1, dt * 4.2) -- 500
				self.roofAlphas[z.id] = next -- 501
				if next <= 0.02 or z.x1 < visLeft or z.x0 > visRight then -- 503
					goto __continue19 -- 504
				end -- 504
				local sx0 = cam:sx(z.x0) -- 506
				local sw = cam:len(z.x1 - z.x0) -- 507
				local roofBottomY = backRoadY + cam:len(z.eaveY) -- 508
				local roofH = cam:len(z.roofH) -- 509
				overlayDraw:drawRect( -- 512
					Rect( -- 513
						sx0, -- 513
						backRoadY - cam:len(6), -- 513
						sw, -- 513
						cam:len(z.eaveY + 8) -- 513
					), -- 513
					Color( -- 514
						12, -- 514
						16, -- 514
						26, -- 514
						math.floor(115 * next + 0.5) -- 514
					) -- 514
				) -- 514
				worldArt:tryPlacePath( -- 517
					"assets/art/world_facades.clip|facade_cutaway_roof", -- 518
					"wf_roof_" .. z.id, -- 519
					sx0, -- 520
					roofBottomY, -- 521
					sw, -- 522
					roofH, -- 523
					{ -- 524
						anchorX = 0, -- 525
						anchorY = 0, -- 526
						preserveAspect = false, -- 527
						opacity = next, -- 528
						layer = 22 -- 529
					} -- 529
				) -- 529
			end -- 529
			::__continue19:: -- 529
			i = i + 1 -- 495
		end -- 495
	end -- 495
end -- 478
return ____exports -- 478
