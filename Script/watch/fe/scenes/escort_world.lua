-- [ts]: escort_world.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 20
local Color = ____Dora.Color -- 20
local Rect = ____Dora.Rect -- 20
local Vec2 = ____Dora.Vec2 -- 20
local ____depth = require("Script.watch.depth") -- 22
local LANE_DEPTH = ____depth.LANE_DEPTH -- 22
local ____occlusion = require("Script.watch.fe.occlusion") -- 25
local depthOrder = ____occlusion.depthOrder -- 25
local ____second_half_assets = require("Script.watch.fe.scenes.second_half_assets") -- 27
local ensureSecondHalfAssetsRegistered = ____second_half_assets.ensureSecondHalfAssetsRegistered -- 27
local ____theme = require("Script.watch.fe.theme") -- 28
local PALETTE = ____theme.PALETTE -- 29
local fillGradQuad = ____theme.fillGradQuad -- 30
local fillRadialGlow = ____theme.fillRadialGlow -- 31
local fillVGradRect = ____theme.fillVGradRect -- 32
local toColor = ____theme.toColor -- 33
local function clamp01(v) -- 36
	return math.max( -- 37
		0, -- 37
		math.min(1, v) -- 37
	) -- 37
end -- 36
function ____exports.isEscortWorldRoom(key) -- 40
	return key == "gatepath" or key == "north_road" or key == "escort1" or key == "escort2" or key == "escort3" or key == "escort4" or key == "escort5" -- 41
end -- 40
local TOWER_PROGRESSION = { -- 63
	gatepath = { -- 64
		scale = 0.24, -- 64
		screenXFrac = 0.85, -- 64
		screenYFrac = 0.72, -- 64
		beaconR = 18, -- 64
		dawnWarmth = 0.04 -- 64
	}, -- 64
	escort1 = { -- 65
		scale = 0.34, -- 65
		screenXFrac = 0.84, -- 65
		screenYFrac = 0.71, -- 65
		beaconR = 24, -- 65
		dawnWarmth = 0.08 -- 65
	}, -- 65
	escort2 = { -- 66
		scale = 0.44, -- 66
		screenXFrac = 0.82, -- 66
		screenYFrac = 0.74, -- 66
		beaconR = 28, -- 66
		dawnWarmth = 0.14 -- 66
	}, -- 66
	escort3 = { -- 67
		scale = 0.56, -- 67
		screenXFrac = 0.83, -- 67
		screenYFrac = 0.7, -- 67
		beaconR = 38, -- 67
		dawnWarmth = 0.24 -- 67
	}, -- 67
	escort4 = { -- 68
		scale = 0.72, -- 68
		screenXFrac = 0.84, -- 68
		screenYFrac = 0.68, -- 68
		beaconR = 48, -- 68
		dawnWarmth = 0.38 -- 68
	}, -- 68
	escort5 = { -- 69
		scale = 0.92, -- 69
		screenXFrac = 0.86, -- 69
		screenYFrac = 0.64, -- 69
		beaconR = 64, -- 69
		dawnWarmth = 0.62 -- 69
	} -- 69
} -- 69
____exports.EscortWorldRenderer = __TS__Class() -- 72
local EscortWorldRenderer = ____exports.EscortWorldRenderer -- 72
EscortWorldRenderer.name = "EscortWorldRenderer" -- 72
function EscortWorldRenderer.prototype.____constructor(self) -- 78
	self.carryBloomT = 0 -- 73
	self.gongSway = {} -- 74
	self.lastEnemyHitT = {} -- 75
	self.lastRoomKey = "" -- 76
	ensureSecondHalfAssetsRegistered() -- 79
end -- 78
function EscortWorldRenderer.prototype.reset(self) -- 82
	self.carryBloomT = 0 -- 83
	self.gongSway = {} -- 84
	self.lastEnemyHitT = {} -- 85
end -- 82
function EscortWorldRenderer.prototype.update(self, dt, p, carryStarted) -- 88
	if self.lastRoomKey ~= p.room.key then -- 89
		self.lastRoomKey = p.room.key -- 90
		self:reset() -- 91
	end -- 91
	if carryStarted then -- 93
		self.carryBloomT = 1.15 -- 94
	elseif self.carryBloomT > 0 then -- 95
		self.carryBloomT = math.max(0, self.carryBloomT - dt) -- 96
	end -- 96
	if p.room.key == "escort3" or p.room.key == "north_road" then -- 98
		do -- 98
			local i = 0 -- 99
			while i < #p.enemies do -- 99
				local en = p.enemies[i + 1] -- 100
				local prevHit = self.lastEnemyHitT[i] or 0 -- 101
				if en.hitT > prevHit + 0.05 then -- 102
					self.gongSway[i] = 1 -- 103
				end -- 103
				self.lastEnemyHitT[i] = en.hitT -- 105
				local cur = self.gongSway[i] or 0 -- 106
				if cur > 0 then -- 107
					self.gongSway[i] = math.max(0, cur - dt * 1.4) -- 108
				end -- 108
				i = i + 1 -- 99
			end -- 99
		end -- 99
	end -- 99
end -- 88
function EscortWorldRenderer.prototype.drawBackdropOverlay(self, bgDraw, bgGlow, backdropArt, p, cam, time, towerDraw) -- 115
	if towerDraw == nil then -- 122
		towerDraw = bgDraw -- 122
	end -- 122
	local key = p.room.key -- 124
	if not ____exports.isEscortWorldRoom(key) or key == "north_road" then -- 125
		return -- 126
	end -- 126
	local w = cam.viewW -- 128
	local h = cam.viewH -- 129
	local spec = TOWER_PROGRESSION[key] or TOWER_PROGRESSION.escort1 -- 130
	local dynamicDawn = spec.dawnWarmth -- 133
	if key == "escort5" and #p.enemies > 0 then -- 134
		local dead = 0 -- 135
		do -- 135
			local i = 0 -- 136
			while i < #p.enemies do -- 136
				if not p.enemies[i + 1].alive then -- 137
					dead = dead + 1 -- 138
				end -- 138
				i = i + 1 -- 136
			end -- 136
		end -- 136
		local progress = clamp01(dead / #p.enemies) -- 141
		dynamicDawn = 0.34 + progress * 0.62 -- 142
	end -- 142
	if key == "gatepath" or key == "escort1" then -- 145
		local emberPulse = 0.84 + 0.16 * math.sin(time * 2.4) -- 147
		fillRadialGlow( -- 148
			bgGlow, -- 148
			w * 0.14, -- 148
			h * 0.34, -- 148
			w * 0.34, -- 148
			h * 0.38, -- 148
			Color( -- 149
				168, -- 149
				62, -- 149
				34, -- 149
				math.floor(38 * emberPulse + 0.5) -- 149
			), -- 149
			Color(168, 62, 34, 0), -- 149
			16 -- 149
		) -- 149
	end -- 149
	if dynamicDawn > 0.1 then -- 152
		local dawnA = math.floor(62 * dynamicDawn + 0.5) -- 154
		fillVGradRect( -- 155
			bgGlow, -- 155
			0, -- 155
			h * 0.44, -- 155
			w, -- 155
			h * 0.32, -- 155
			Color( -- 156
				186, -- 156
				152, -- 156
				112, -- 156
				math.floor(dawnA * 0.85 + 0.5) -- 156
			), -- 156
			Color(74, 92, 124, 0) -- 157
		) -- 157
		fillRadialGlow( -- 158
			bgGlow, -- 158
			w * spec.screenXFrac, -- 158
			h * (spec.screenYFrac - 0.04), -- 158
			w * 0.34, -- 159
			h * 0.24, -- 159
			Color( -- 160
				232, -- 160
				186, -- 160
				126, -- 160
				math.floor(52 * dynamicDawn + 0.5) -- 160
			), -- 160
			Color(232, 186, 126, 0), -- 161
			18 -- 161
		) -- 161
	end -- 161
	local paintedTowerSources = {{path = "assets/art/bg_escort_ridge.png", px = 568, py = 51}, {path = "assets/art/forest.png", px = 538, py = 99}, {path = "assets/art/tower.png", px = 433, py = 132}} -- 165
	local paintedWindow -- 170
	do -- 170
		local si = 0 -- 171
		while si < #paintedTowerSources do -- 171
			local src = paintedTowerSources[si + 1] -- 172
			local sp = backdropArt:currentSprite("ming_fallback_scene", src.path) or backdropArt:currentSprite("scene", src.path) -- 173
			if sp ~= nil and sp.visible and sp.opacity > 0 then -- 175
				local x = sp.x + (src.px / 640 - sp.anchor.x) * sp.width * sp.scaleX -- 177
				local y = sp.y + (1 - src.py / 360 - sp.anchor.y) * sp.height * sp.scaleY -- 178
				if x >= 0 and x <= w and y >= 0 and y <= h then -- 179
					paintedWindow = Vec2(x, y) -- 180
					break -- 181
				end -- 181
			end -- 181
			si = si + 1 -- 171
		end -- 171
	end -- 171
	self:drawDistantNorthTower( -- 185
		towerDraw, -- 185
		bgGlow, -- 185
		w, -- 185
		h, -- 185
		cam.x, -- 185
		time, -- 185
		spec, -- 185
		dynamicDawn, -- 185
		key == "escort2", -- 185
		paintedWindow -- 185
	) -- 185
	local px = math.max(0.5, h / 720) -- 188
	local mistWrap = w + 460 * px -- 189
	local mistShift = (time * 12 * px + cam.x * 0.16 * px) % mistWrap - 230 * px -- 190
	local mistCol = key == "escort3" and PALETTE.amberDim or PALETTE.jadeMist -- 191
	local mistOp = key == "escort4" and 0.24 or 0.17 -- 192
	backdropArt:tryPlace( -- 193
		"ink_mist_curve", -- 193
		"escort_mist_a", -- 193
		mistShift, -- 193
		h * 0.34, -- 193
		620 * px, -- 193
		120 * px, -- 193
		{ -- 193
			color = toColor(mistCol), -- 194
			opacity = mistOp, -- 194
			layer = 5 -- 194
		} -- 194
	) -- 194
	backdropArt:tryPlace( -- 196
		"ink_mist_curve", -- 196
		"escort_mist_b", -- 196
		(mistShift + w * 0.55) % mistWrap - 230 * px, -- 196
		h * 0.46, -- 196
		540 * px, -- 196
		100 * px, -- 196
		{ -- 196
			color = toColor(PALETTE.inkMist), -- 197
			opacity = mistOp * 0.85, -- 197
			layer = 5, -- 197
			facing = -1 -- 197
		} -- 197
	) -- 197
	local backRoadY = cam:sy(0, p.room.depth ~= nil and p.room.depth.max or 0) -- 201
	if key == "escort1" then -- 202
		self:drawEscort1AlleySilhouettes(backdropArt, w, backRoadY, cam) -- 203
	elseif key == "escort2" then -- 204
		self:drawEscort2GranaryRafters( -- 205
			backdropArt, -- 205
			bgGlow, -- 205
			w, -- 205
			h, -- 205
			backRoadY, -- 205
			cam, -- 205
			time -- 205
		) -- 205
	elseif key == "escort3" then -- 206
		self:drawEscort3MountainShelterBg( -- 207
			backdropArt, -- 207
			bgGlow, -- 207
			w, -- 207
			h, -- 207
			backRoadY, -- 207
			cam, -- 207
			time -- 207
		) -- 207
	elseif key == "escort4" then -- 208
		self:drawEscort4CliffGorge( -- 209
			backdropArt, -- 209
			bgGlow, -- 209
			w, -- 209
			h, -- 209
			backRoadY, -- 209
			cam, -- 209
			time -- 209
		) -- 209
	elseif key == "escort5" then -- 210
		self:drawEscort5TowerApproachBg( -- 211
			backdropArt, -- 211
			bgGlow, -- 211
			w, -- 211
			h, -- 211
			backRoadY, -- 211
			cam, -- 211
			time, -- 211
			dynamicDawn -- 211
		) -- 211
	end -- 211
end -- 115
function EscortWorldRenderer.prototype.drawWorldSetpieces(self, fgDraw, fgGlow, worldArt, p, view, cam, time) -- 216
	local key = p.room.key -- 225
	if not ____exports.isEscortWorldRoom(key) then -- 226
		return -- 227
	end -- 227
	local ox = p.ox -- 229
	if key == "gatepath" then -- 231
		self:drawGatepathSetpieces( -- 232
			fgDraw, -- 232
			fgGlow, -- 232
			worldArt, -- 232
			p, -- 232
			view, -- 232
			cam, -- 232
			time, -- 232
			ox -- 232
		) -- 232
		return -- 233
	end -- 233
	if key == "escort1" then -- 235
		self:drawEscort1Setpieces( -- 236
			fgDraw, -- 236
			fgGlow, -- 236
			worldArt, -- 236
			p, -- 236
			cam, -- 236
			time, -- 236
			ox -- 236
		) -- 236
		return -- 237
	end -- 237
	if key == "escort2" then -- 239
		self:drawEscort2Setpieces( -- 240
			fgDraw, -- 240
			fgGlow, -- 240
			worldArt, -- 240
			p, -- 240
			cam, -- 240
			time, -- 240
			ox -- 240
		) -- 240
		return -- 241
	end -- 241
	if key == "north_road" then -- 243
		self:drawEscort3WorkbenchSanctuary( -- 244
			fgDraw, -- 244
			fgGlow, -- 244
			worldArt, -- 244
			p, -- 244
			view, -- 244
			cam, -- 244
			time, -- 244
			ox + 2000 -- 244
		) -- 244
		return -- 245
	end -- 245
	if key == "escort3" then -- 247
		self:drawEscort3WorkbenchSanctuary( -- 248
			fgDraw, -- 248
			fgGlow, -- 248
			worldArt, -- 248
			p, -- 248
			view, -- 248
			cam, -- 248
			time, -- 248
			ox -- 248
		) -- 248
		return -- 249
	end -- 249
	if key == "escort4" then -- 251
		self:drawEscort4Setpieces( -- 252
			fgDraw, -- 252
			fgGlow, -- 252
			worldArt, -- 252
			p, -- 252
			cam, -- 252
			time, -- 252
			ox -- 252
		) -- 252
		return -- 253
	end -- 253
	if key == "escort5" then -- 255
		self:drawEscort5Setpieces( -- 256
			fgDraw, -- 256
			fgGlow, -- 256
			worldArt, -- 256
			p, -- 256
			cam, -- 256
			time, -- 256
			ox -- 256
		) -- 256
	end -- 256
end -- 216
function EscortWorldRenderer.prototype.drawForegroundFraming(self, fgDraw, _fgGlow, worldArt, p, cam, time) -- 261
	local key = p.room.key -- 269
	if not ____exports.isEscortWorldRoom(key) then -- 270
		return -- 271
	end -- 271
	local w = cam.viewW -- 273
	local h = cam.viewH -- 274
	local px = math.max(0.5, h / 720) -- 275
	local parallaxX = cam.x * 1.26 * px -- 276
	local sway = math.sin(time * 1.6) * 4 * px -- 277
	if key == "escort2" then -- 280
		local tileW = 140 * px -- 281
		local cols = math.ceil(w / tileW) + 2 -- 282
		local offset = parallaxX * 0.18 % tileW -- 283
		do -- 283
			local c = 0 -- 284
			while c < cols do -- 284
				worldArt:tryPlace( -- 285
					"fe_beam_wood", -- 285
					"escort2_fg_top_" .. tostring(c), -- 285
					c * tileW - offset, -- 285
					h - 24 * px, -- 285
					tileW + 2 * px, -- 285
					26 * px, -- 285
					{ -- 285
						layer = 5200, -- 286
						color = Color(96, 86, 80, 255), -- 286
						opacity = 0.92 -- 286
					} -- 286
				) -- 286
				c = c + 1 -- 284
			end -- 284
		end -- 284
	elseif key == "escort3" or key == "escort4" or key == "escort5" or key == "north_road" then -- 289
		worldArt:tryPlace( -- 291
			"grass_low", -- 291
			"escort_fg_bush_l", -- 291
			78 * px + sway * 0.4, -- 291
			-4 * px, -- 291
			190 * px, -- 291
			48 * px, -- 291
			{ -- 291
				color = Color(24, 34, 42, 255), -- 292
				opacity = 0.82, -- 292
				layer = 5200 -- 292
			} -- 292
		) -- 292
		worldArt:tryPlace( -- 294
			"grass_low", -- 294
			"escort_fg_bush_r", -- 294
			w - 82 * px - sway * 0.35, -- 294
			-4 * px, -- 294
			198 * px, -- 294
			52 * px, -- 294
			{ -- 294
				color = Color(24, 34, 42, 255), -- 295
				opacity = 0.82, -- 295
				layer = 5200, -- 295
				facing = -1 -- 295
			} -- 295
		) -- 295
	end -- 295
	local stride = 280 * px -- 300
	local startSlot = math.floor((parallaxX - 200 * px) / stride) -- 301
	do -- 301
		local s = startSlot -- 302
		while s <= startSlot + 6 do -- 302
			do -- 302
				local sx = s * stride - parallaxX + w * 0.5 -- 303
				if sx < -140 * px or sx > w + 140 * px then -- 304
					goto __continue48 -- 305
				end -- 305
				local hSeed = math.abs(math.sin(s * 12.9898) * 43758.5453) % 1 -- 307
				local rockH = (18 + hSeed * 14) * px -- 308
				local rockW = (68 + hSeed * 36) * px -- 309
				worldArt:tryPlace( -- 310
					"dp_fg_rock", -- 310
					"escort_fg_rock_" .. tostring(s - startSlot), -- 310
					sx, -- 310
					-2 * px, -- 310
					rockW, -- 310
					rockH, -- 310
					{layer = 5190, opacity = 0.88, facing = s % 2 == 0 and 1 or -1} -- 310
				) -- 310
			end -- 310
			::__continue48:: -- 310
			s = s + 1 -- 302
		end -- 302
	end -- 302
end -- 261
function EscortWorldRenderer.prototype.drawDistantNorthTower(self, bgDraw, bgGlow, w, h, camX, time, spec, dawnWarmth, behindWindow, paintedWindow) -- 320
	local px = math.max(0.5, h / 720) -- 332
	local s = spec.scale * px -- 333
	local tx = w * spec.screenXFrac - camX * 0.045 * px -- 334
	local ty = h * spec.screenYFrac -- 335
	local pulse = 0.86 + 0.14 * math.sin(time * 2.5) -- 336
	local alphaMul = behindWindow and 0.62 or 1 -- 337
	local topW = 34 * s -- 339
	local bodyH = 62 * s -- 340
	if paintedWindow == nil then -- 341
		local ridgeW = 190 * s + 95 * px -- 343
		local ridgeH = 44 * s + 22 * px -- 344
		local ridgeCol = Color( -- 345
			math.floor(20 + dawnWarmth * 16 + 0.5), -- 346
			math.floor(26 + dawnWarmth * 14 + 0.5), -- 347
			math.floor(38 + dawnWarmth * 8 + 0.5), -- 348
			math.floor(188 * alphaMul + 0.5) -- 349
		) -- 349
		bgDraw:drawPolygon( -- 351
			{ -- 351
				Vec2(tx - ridgeW, ty - ridgeH), -- 352
				Vec2(tx + ridgeW * 0.72, ty - ridgeH), -- 353
				Vec2(tx + ridgeW * 0.16, ty + 6 * s), -- 354
				Vec2(tx - ridgeW * 0.32, ty + 2 * s) -- 355
			}, -- 355
			ridgeCol -- 356
		) -- 356
		local baseW = 44 * s -- 359
		local towerCol = Color( -- 360
			math.floor(24 + dawnWarmth * 14 + 0.5), -- 361
			math.floor(30 + dawnWarmth * 12 + 0.5), -- 362
			math.floor(42 + dawnWarmth * 8 + 0.5), -- 363
			math.floor(225 * alphaMul + 0.5) -- 364
		) -- 364
		local rimCol = Color( -- 366
			138, -- 366
			148, -- 366
			166, -- 366
			math.floor(68 * alphaMul + 0.5) -- 366
		) -- 366
		bgDraw:drawPolygon( -- 367
			{ -- 367
				Vec2(tx - baseW * 0.5, ty - 4 * s), -- 368
				Vec2(tx + baseW * 0.5, ty - 4 * s), -- 369
				Vec2(tx + topW * 0.5, ty + bodyH), -- 370
				Vec2(tx - topW * 0.5, ty + bodyH) -- 371
			}, -- 371
			towerCol, -- 372
			0.8, -- 372
			rimCol -- 372
		) -- 372
		local pavH = 18 * s -- 375
		local eaveY = ty + bodyH + pavH -- 376
		local eaveW = 54 * s -- 377
		bgDraw:drawRect( -- 378
			Rect(tx - topW * 0.38, ty + bodyH, 3 * s, pavH), -- 378
			towerCol -- 378
		) -- 378
		bgDraw:drawRect( -- 379
			Rect(tx + topW * 0.38 - 3 * s, ty + bodyH, 3 * s, pavH), -- 379
			towerCol -- 379
		) -- 379
		bgDraw:drawPolygon( -- 380
			{ -- 380
				Vec2(tx - eaveW * 0.54, eaveY - 2 * s), -- 381
				Vec2(tx + eaveW * 0.54, eaveY - 2 * s), -- 382
				Vec2(tx + eaveW * 0.24, eaveY + 13 * s), -- 383
				Vec2(tx - eaveW * 0.24, eaveY + 13 * s) -- 384
			}, -- 384
			Color( -- 385
				18, -- 385
				22, -- 385
				32, -- 385
				math.floor(238 * alphaMul + 0.5) -- 385
			), -- 385
			0.8, -- 385
			rimCol -- 385
		) -- 385
	end -- 385
	local lampX = paintedWindow and paintedWindow.x or tx - topW * 0.14 -- 389
	local lampY = paintedWindow and paintedWindow.y or ty + bodyH * 0.64 -- 390
	local glowR = spec.beaconR * pulse * px -- 391
	fillRadialGlow( -- 392
		bgGlow, -- 392
		lampX, -- 392
		lampY, -- 392
		glowR * 1.35, -- 392
		glowR, -- 392
		Color( -- 393
			255, -- 393
			206, -- 393
			122, -- 393
			math.floor(92 * pulse * alphaMul + 0.5) -- 393
		), -- 393
		Color(255, 178, 86, 0), -- 394
		16 -- 394
	) -- 394
	fillRadialGlow( -- 395
		bgGlow, -- 395
		lampX, -- 395
		lampY, -- 395
		glowR * 0.48, -- 395
		glowR * 0.42, -- 395
		Color( -- 396
			255, -- 396
			238, -- 396
			184, -- 396
			math.floor(176 * pulse * alphaMul + 0.5) -- 396
		), -- 396
		Color(255, 204, 118, 0), -- 397
		12 -- 397
	) -- 397
	bgGlow:drawDot( -- 398
		Vec2(lampX, lampY), -- 398
		math.max(1.8, 3.6 * s), -- 398
		Color( -- 398
			255, -- 398
			246, -- 398
			212, -- 398
			math.floor(248 * alphaMul + 0.5) -- 398
		) -- 398
	) -- 398
end -- 320
function EscortWorldRenderer.prototype.drawEscort1AlleySilhouettes(self, backdropArt, w, backRoadY, cam) -- 403
	local shift = cam.x * 0.34 -- 404
	local houses = {{x = 160, w = 158, h = 140, slot = "dp_ruin_house_a"}, {x = 470, w = 146, h = 132, slot = "dp_ruin_house_b"}, {x = 800, w = 154, h = 136, slot = "dp_ruin_house_a"}, {x = 1120, w = 142, h = 128, slot = "dp_ruin_house_b"}} -- 405
	do -- 405
		local i = 0 -- 411
		while i < #houses do -- 411
			local hs = houses[i + 1] -- 412
			local sx = ((hs.x - shift) % (w + 340) + (w + 340)) % (w + 340) - 170 -- 413
			backdropArt:tryPlace( -- 414
				hs.slot, -- 414
				"e1_mid_house_" .. tostring(i), -- 414
				sx, -- 414
				backRoadY - cam:len(4), -- 414
				cam:len(hs.w * 0.82), -- 414
				cam:len(hs.h * 0.82), -- 414
				{layer = 3, opacity = 0.72, facing = i % 2 == 0 and 1 or -1} -- 414
			) -- 414
			i = i + 1 -- 411
		end -- 411
	end -- 411
end -- 403
function EscortWorldRenderer.prototype.drawEscort2GranaryRafters(self, backdropArt, bgGlow, w, h, backRoadY, cam, time) -- 420
	local shift = cam.x * 0.38 -- 429
	local span = 290 -- 430
	local first = math.floor((shift - 180) / span) -- 431
	local pillarH = math.max(120, h - backRoadY + 12) -- 432
	do -- 432
		local k = first -- 433
		while k <= first + 6 do -- 433
			local bx = k * span - shift -- 434
			backdropArt:tryPlace( -- 436
				"dp_granary_pillar", -- 436
				"e2_mid_pillar_" .. tostring(k - first), -- 436
				bx, -- 436
				backRoadY - cam:len(2), -- 436
				cam:len(26), -- 436
				pillarH, -- 436
				{layer = 3, opacity = 0.76} -- 436
			) -- 436
			if math.abs(k) % 2 == 0 then -- 440
				local topX = bx + span * 0.44 -- 441
				local pulse = 0.86 + 0.14 * math.sin(time * 1.1 + k) -- 442
				local midA = math.floor(28 * pulse + 0.5) -- 443
				local topA = math.floor(12 * pulse + 0.5) -- 444
				fillGradQuad( -- 445
					bgGlow, -- 446
					topX - 20, -- 447
					h + 10, -- 447
					Color(168, 194, 224, topA), -- 447
					topX + 36, -- 448
					h + 10, -- 448
					Color(168, 194, 224, topA), -- 448
					topX + 94, -- 449
					h * 0.48, -- 449
					Color(176, 202, 232, midA), -- 449
					topX + 8, -- 450
					h * 0.48, -- 450
					Color(176, 202, 232, midA) -- 450
				) -- 450
				fillGradQuad( -- 452
					bgGlow, -- 453
					topX + 8, -- 454
					h * 0.48, -- 454
					Color(176, 202, 232, midA), -- 454
					topX + 94, -- 455
					h * 0.48, -- 455
					Color(176, 202, 232, midA), -- 455
					topX + 136, -- 456
					backRoadY, -- 456
					Color(168, 194, 224, 0), -- 456
					topX + 30, -- 457
					backRoadY, -- 457
					Color(168, 194, 224, 0) -- 457
				) -- 457
				do -- 457
					local d = 0 -- 459
					while d < 4 do -- 459
						local phase = (time * 0.18 + d * 0.27 + k * 0.31) % 1 -- 460
						local dx = topX + 12 + phase * 76 + math.sin(time * 1.4 + d) * 8 -- 461
						local dy = h * (0.9 - phase * 0.64) -- 462
						bgGlow:drawDot( -- 463
							Vec2(dx, dy), -- 463
							1.5, -- 463
							Color( -- 463
								214, -- 463
								222, -- 463
								232, -- 463
								math.floor(58 * math.sin(phase * math.pi) + 0.5) -- 463
							) -- 463
						) -- 463
						d = d + 1 -- 459
					end -- 459
				end -- 459
			end -- 459
			k = k + 1 -- 433
		end -- 433
	end -- 433
end -- 420
function EscortWorldRenderer.prototype.drawEscort3MountainShelterBg(self, backdropArt, bgGlow, w, h, backRoadY, cam, time) -- 469
	local cliffX = 240 - cam.x * 0.26 -- 478
	backdropArt:tryPlace( -- 479
		"dp_cliff_rock", -- 479
		"e3_mid_cliff", -- 479
		cliffX, -- 479
		backRoadY - cam:len(6), -- 479
		cam:len(220), -- 479
		cam:len(165), -- 479
		{layer = 3, opacity = 0.72} -- 479
	) -- 479
	local warmPulse = 0.9 + 0.1 * math.sin(time * 2.1) -- 482
	fillRadialGlow( -- 483
		bgGlow, -- 483
		w * 0.5, -- 483
		backRoadY + cam:len(54), -- 483
		w * 0.26, -- 483
		h * 0.24, -- 483
		Color( -- 484
			224, -- 484
			164, -- 484
			88, -- 484
			math.floor(30 * warmPulse + 0.5) -- 484
		), -- 484
		Color(224, 164, 88, 0), -- 484
		16 -- 484
	) -- 484
end -- 469
function EscortWorldRenderer.prototype.drawEscort4CliffGorge(self, backdropArt, bgGlow, w, h, backRoadY, cam, time) -- 487
	local shift = cam.x * 0.3 -- 496
	do -- 496
		local i = 0 -- 497
		while i < 4 do -- 497
			local px = ((i * 380 - shift) % (w + 420) + (w + 420)) % (w + 420) - 210 -- 498
			backdropArt:tryPlace( -- 499
				"dp_cliff_rock", -- 499
				"e4_mid_cliff_" .. tostring(i), -- 499
				px, -- 499
				backRoadY - cam:len(6), -- 499
				cam:len(176), -- 499
				cam:len(132 + i % 2 * 26), -- 499
				{layer = 3, opacity = 0.68, facing = i % 2 == 0 and 1 or -1} -- 499
			) -- 499
			i = i + 1 -- 497
		end -- 497
	end -- 497
	local cloudX = time * 22 % (w + 420) - 210 -- 503
	backdropArt:tryPlace( -- 504
		"ink_mist_curve", -- 504
		"e4_wind_cloud", -- 504
		cloudX, -- 504
		h * 0.8, -- 504
		320, -- 504
		52, -- 504
		{ -- 504
			color = Color(142, 164, 192, 255), -- 505
			opacity = 0.18, -- 505
			layer = 4 -- 505
		} -- 505
	) -- 505
end -- 487
function EscortWorldRenderer.prototype.drawEscort5TowerApproachBg(self, backdropArt, bgGlow, w, h, backRoadY, cam, time, dawnWarmth) -- 509
	local glowPulse = 0.88 + 0.12 * math.sin(time * 1.8) -- 519
	fillRadialGlow( -- 520
		bgGlow, -- 520
		w * 0.78, -- 520
		h * 0.48, -- 520
		w * 0.42, -- 520
		h * 0.3, -- 520
		Color( -- 521
			228, -- 521
			184, -- 521
			132, -- 521
			math.floor(44 * dawnWarmth * glowPulse + 0.5) -- 521
		), -- 521
		Color(228, 184, 132, 0), -- 522
		18 -- 522
	) -- 522
	local shift = cam.x * 0.26 -- 523
	backdropArt:tryPlace( -- 524
		"dp_cliff_rock", -- 524
		"e5_mid_ridge_l", -- 524
		180 - shift % 140, -- 524
		backRoadY - cam:len(6), -- 524
		cam:len(185), -- 524
		cam:len(118), -- 524
		{layer = 3, opacity = 0.64} -- 524
	) -- 524
	backdropArt:tryPlace( -- 527
		"pine", -- 527
		"e5_mid_pine_r", -- 527
		w * 0.62 - shift % 180 * 0.3, -- 527
		backRoadY - cam:len(4), -- 527
		cam:len(108), -- 527
		cam:len(96), -- 527
		{layer = 3, opacity = 0.56} -- 527
	) -- 527
end -- 509
function EscortWorldRenderer.prototype.drawGatepathSetpieces(self, fgDraw, fgGlow, worldArt, p, view, cam, time, ox) -- 534
	local backDepth = p.room.depth ~= nil and p.room.depth.max or 0 -- 544
	local backY = cam:sy(0, backDepth) -- 545
	local backLayer = p.room.depth ~= nil and depthOrder(backDepth, -2) or 1 -- 546
	worldArt:tryPlace( -- 548
		"sh_stele_banner", -- 548
		"gp_banner_start", -- 548
		cam:sx(ox + 108), -- 548
		backY, -- 548
		cam:len(64), -- 548
		cam:len(70), -- 548
		{layer = backLayer, opacity = 0.9} -- 548
	) -- 548
	worldArt:tryPlace( -- 551
		"sh_stele_banner", -- 551
		"gp_stele_mid", -- 551
		cam:sx(ox + 520), -- 551
		backY, -- 551
		cam:len(52), -- 551
		cam:len(58), -- 551
		{layer = backLayer, opacity = 0.84, facing = -1} -- 551
	) -- 551
	local stepTopY = cam:sy(48, backDepth) -- 555
	local lampX = cam:sx(ox + 912) -- 556
	local poleH = cam:len(56) -- 557
	fgDraw:drawSegment( -- 558
		Vec2(lampX, stepTopY), -- 558
		Vec2(lampX, stepTopY + poleH), -- 558
		math.max( -- 558
			1.8, -- 558
			cam:len(2.4) -- 558
		), -- 558
		Color(74, 54, 38, 240) -- 558
	) -- 558
	fgDraw:drawSegment( -- 559
		Vec2(lampX, stepTopY + poleH), -- 559
		Vec2( -- 559
			lampX - cam:len(14), -- 559
			stepTopY + poleH -- 559
		), -- 559
		math.max( -- 559
			1.5, -- 559
			cam:len(2) -- 559
		), -- 559
		Color(74, 54, 38, 240) -- 559
	) -- 559
	worldArt:tryPlace( -- 560
		"prop_lantern", -- 560
		"gp_top_lantern", -- 560
		lampX - cam:len(14), -- 560
		stepTopY + poleH - cam:len(14), -- 560
		cam:len(18), -- 560
		cam:len(22), -- 560
		{layer = backLayer + 2} -- 560
	) -- 560
	local flame = 0.88 + 0.12 * math.sin(time * 3.1) -- 563
	fillRadialGlow( -- 564
		fgGlow, -- 564
		lampX - cam:len(14), -- 564
		stepTopY + poleH - cam:len(14), -- 564
		cam:len(54), -- 564
		cam:len(48), -- 564
		Color( -- 565
			246, -- 565
			192, -- 565
			114, -- 565
			math.floor(72 * flame + 0.5) -- 565
		), -- 565
		Color(246, 192, 114, 0), -- 565
		16 -- 565
	) -- 565
	if self.carryBloomT > 0 or view.backCarry.mounting then -- 568
		local k = self.carryBloomT > 0 and clamp01(self.carryBloomT / 1.15) or 0.72 -- 569
		local bx = cam:sx(p.player.x) -- 570
		local by = cam:sy(p.player.y + 42, p.player.depth) -- 571
		fillRadialGlow( -- 572
			fgGlow, -- 572
			bx, -- 572
			by, -- 572
			cam:len(96), -- 572
			cam:len(72), -- 572
			Color( -- 573
				244, -- 573
				206, -- 573
				142, -- 573
				math.floor(62 * k + 0.5) -- 573
			), -- 573
			Color(244, 206, 142, 0), -- 573
			18 -- 573
		) -- 573
	end -- 573
end -- 534
function EscortWorldRenderer.prototype.drawEscort1Setpieces(self, _fgDraw, fgGlow, worldArt, _p, cam, time, ox) -- 577
	local backDepth = LANE_DEPTH.upper + 14 -- 586
	local backY = cam:sy(0, backDepth) -- 587
	local backLayer = depthOrder(backDepth, -2) -- 588
	worldArt:tryPlace( -- 590
		"sh_stele_banner", -- 590
		"e1_banner_a", -- 590
		cam:sx(ox + 150), -- 590
		backY, -- 590
		cam:len(64), -- 590
		cam:len(72), -- 590
		{layer = backLayer, opacity = 0.9} -- 590
	) -- 590
	worldArt:tryPlace( -- 593
		"sh_stele_banner", -- 593
		"e1_banner_b", -- 593
		cam:sx(ox + 1245), -- 593
		backY, -- 593
		cam:len(60), -- 593
		cam:len(66), -- 593
		{layer = backLayer, opacity = 0.88, facing = -1} -- 593
	) -- 593
end -- 577
function EscortWorldRenderer.prototype.drawEscort2Setpieces(self, _fgDraw, fgGlow, worldArt, p, cam, time, ox) -- 599
	local backDepth = LANE_DEPTH.upper + 14 -- 608
	local backY = cam:sy(0, backDepth) -- 609
	local backLayer = depthOrder(backDepth, -2) -- 610
	local sackSpots = {195, 480, 1020, 1310} -- 612
	do -- 612
		local i = 0 -- 613
		while i < #sackSpots do -- 613
			local sx = cam:sx(ox + sackSpots[i + 1]) -- 614
			worldArt:tryPlace( -- 615
				"sh_grain_sacks", -- 615
				"e2_bg_sack_" .. tostring(i), -- 615
				sx, -- 615
				backY, -- 615
				cam:len(72), -- 615
				cam:len(44), -- 615
				{ -- 615
					layer = backLayer, -- 616
					opacity = 0.78, -- 617
					facing = i % 2 == 0 and 1 or -1, -- 618
					color = Color(172, 168, 162, 255) -- 619
				} -- 619
			) -- 619
			i = i + 1 -- 613
		end -- 613
	end -- 613
	local postX = cam:sx(ox + 888) -- 623
	local postBaseY = cam:sy(0, -44) -- 624
	local postLayer = depthOrder(-44, 0) -- 625
	worldArt:tryPlace( -- 626
		"dp_shadow_contact", -- 626
		"e2_right_post_sh", -- 626
		postX, -- 626
		postBaseY + 1, -- 626
		cam:len(28), -- 626
		cam:len(9), -- 626
		{layer = postLayer - 1, opacity = 0.75} -- 626
	) -- 626
	worldArt:tryPlace( -- 629
		"fe_pillar_wood", -- 629
		"e2_right_post", -- 629
		postX, -- 629
		postBaseY, -- 629
		cam:len(22), -- 629
		cam:len(64), -- 629
		{layer = postLayer} -- 629
	) -- 629
	for ____, pk in ipairs(p.pickups) do -- 634
		do -- 634
			if pk.id == "" or p.run.taken[pk.id] then -- 635
				goto __continue72 -- 636
			end -- 636
			local px = cam:sx(pk.x) -- 638
			local py = cam:sy(pk.y + 10, pk.depth or 0) -- 639
			local pulse = 0.78 + 0.22 * math.sin(time * 3 + pk.x * 0.02) -- 640
			local col = pk.kind == "bell" and Color( -- 641
				238, -- 641
				204, -- 641
				136, -- 641
				math.floor(78 * pulse + 0.5) -- 641
			) or Color( -- 641
				224, -- 641
				168, -- 641
				92, -- 641
				math.floor(72 * pulse + 0.5) -- 641
			) -- 641
			fillRadialGlow( -- 642
				fgGlow, -- 642
				px, -- 642
				py, -- 642
				cam:len(22), -- 642
				cam:len(18), -- 642
				col, -- 642
				Color(224, 168, 92, 0), -- 642
				12 -- 642
			) -- 642
		end -- 642
		::__continue72:: -- 642
	end -- 642
end -- 599
function EscortWorldRenderer.prototype.drawEscort3WorkbenchSanctuary(self, _fgDraw, fgGlow, worldArt, p, view, cam, time, ox) -- 646
	local pulse = 0.88 + 0.12 * math.sin(time * 2.6) -- 656
	local benchCx = cam:sx(ox + 620) -- 658
	local benchDepth = -12 -- 659
	local benchBaseY = cam:sy(0, benchDepth) -- 660
	local benchLayer = depthOrder(benchDepth, 2) -- 661
	fillRadialGlow( -- 664
		fgGlow, -- 664
		benchCx, -- 664
		benchBaseY + cam:len(42), -- 664
		cam:len(168), -- 664
		cam:len(112), -- 664
		Color( -- 665
			246, -- 665
			184, -- 665
			96, -- 665
			math.floor(76 * pulse + 0.5) -- 665
		), -- 665
		Color(246, 168, 74, 0), -- 665
		20 -- 665
	) -- 665
	fillRadialGlow( -- 666
		fgGlow, -- 666
		benchCx - cam:len(22), -- 666
		benchBaseY + cam:len(68), -- 666
		cam:len(58), -- 666
		cam:len(48), -- 666
		Color( -- 667
			255, -- 667
			224, -- 667
			152, -- 667
			math.floor(115 * pulse + 0.5) -- 667
		), -- 667
		Color(255, 198, 108, 0), -- 667
		14 -- 667
	) -- 667
	worldArt:tryPlace( -- 670
		"dp_shadow_contact", -- 670
		"e3_sanctuary_bench_sh", -- 670
		benchCx, -- 670
		benchBaseY + cam:len(6), -- 670
		cam:len(136), -- 670
		cam:len(26), -- 670
		{layer = benchLayer - 1, opacity = 0.84} -- 670
	) -- 670
	worldArt:tryPlace( -- 673
		"sh_craft_workbench", -- 673
		"e3_sanctuary_bench", -- 673
		benchCx, -- 673
		benchBaseY - cam:len(2), -- 673
		cam:len(136), -- 673
		cam:len(110), -- 673
		{layer = benchLayer} -- 673
	) -- 673
	local matX = cam:sx(ox + 516) -- 678
	local matDepth = LANE_DEPTH.upper -- 679
	local matY = cam:sy(0, matDepth) -- 680
	worldArt:tryPlace( -- 681
		"sh_straw_mat", -- 681
		"e3_xiaoman_mat", -- 681
		matX, -- 681
		matY - cam:len(2), -- 681
		cam:len(64), -- 681
		cam:len(26), -- 681
		{layer = depthOrder(matDepth, 0)} -- 681
	) -- 681
	if view.backCarry.atBench or view.craftBench.active then -- 684
		fillRadialGlow( -- 685
			fgGlow, -- 685
			matX, -- 685
			matY + cam:len(22), -- 685
			cam:len(42), -- 685
			cam:len(34), -- 685
			Color( -- 686
				252, -- 686
				212, -- 686
				138, -- 686
				math.floor(68 * pulse + 0.5) -- 686
			), -- 686
			Color(252, 212, 138, 0), -- 686
			14 -- 686
		) -- 686
	end -- 686
	worldArt:tryPlace( -- 690
		"sh_stele_banner", -- 690
		"e3_entry_stele", -- 690
		cam:sx(ox + 235), -- 690
		cam:sy(0, LANE_DEPTH.upper + 14), -- 690
		cam:len(58), -- 690
		cam:len(66), -- 690
		{ -- 690
			layer = depthOrder(LANE_DEPTH.upper + 14, -1), -- 691
			opacity = 0.86 -- 691
		} -- 691
	) -- 691
	do -- 691
		local i = 0 -- 695
		while i < #p.enemies do -- 695
			do -- 695
				local en = p.enemies[i + 1] -- 696
				if en.kind ~= "target" then -- 697
					goto __continue78 -- 698
				end -- 698
				local tx = cam:sx(en.x) -- 700
				local ty = cam:sy(en.y, en.depth or 0) -- 701
				local swayK = self.gongSway[i] or 0 -- 702
				if swayK > 0.05 then -- 703
					local ringR = cam:len(18 + (1 - swayK) * 44) -- 704
					fgGlow:drawRing( -- 705
						Vec2( -- 705
							tx, -- 705
							ty + cam:len(32) -- 705
						), -- 705
						math.max(1, ringR - 1.5), -- 705
						ringR, -- 705
						Color(0, 0, 0, 0), -- 706
						1.4, -- 706
						toColor( -- 706
							PALETTE.amber, -- 706
							math.floor(190 * swayK + 0.5) -- 706
						) -- 706
					) -- 706
				end -- 706
			end -- 706
			::__continue78:: -- 706
			i = i + 1 -- 695
		end -- 695
	end -- 695
end -- 646
function EscortWorldRenderer.prototype.drawEscort4Setpieces(self, fgDraw, fgGlow, worldArt, p, cam, time, ox) -- 711
	local backDepth = LANE_DEPTH.upper + 16 -- 720
	local backY = cam:sy(0, backDepth) -- 721
	local backLayer = depthOrder(backDepth, -2) -- 722
	worldArt:tryPlace( -- 724
		"sh_stele_banner", -- 724
		"e4_stele_a", -- 724
		cam:sx(ox + 210), -- 724
		backY, -- 724
		cam:len(58), -- 724
		cam:len(66), -- 724
		{layer = backLayer, opacity = 0.9} -- 724
	) -- 724
	worldArt:tryPlace( -- 727
		"sh_stele_banner", -- 727
		"e4_stele_b", -- 727
		cam:sx(ox + 990), -- 727
		backY, -- 727
		cam:len(56), -- 727
		cam:len(64), -- 727
		{layer = backLayer, opacity = 0.88, facing = -1} -- 727
	) -- 727
	local pineXs = {310, 740, 1210} -- 731
	do -- 731
		local i = 0 -- 732
		while i < #pineXs do -- 732
			worldArt:tryPlace( -- 733
				"pine", -- 733
				"e4_cliff_pine_" .. tostring(i), -- 733
				cam:sx(ox + pineXs[i + 1]), -- 733
				backY - cam:len(4), -- 733
				cam:len(112), -- 733
				cam:len(98), -- 733
				{ -- 733
					layer = backLayer - 1, -- 734
					opacity = 0.72, -- 734
					facing = i % 2 == 0 and 1 or -1, -- 734
					color = Color(138, 152, 168, 255) -- 734
				} -- 734
			) -- 734
			i = i + 1 -- 732
		end -- 732
	end -- 732
	do -- 732
		local i = 0 -- 738
		while i < #p.enemies do -- 738
			do -- 738
				local en = p.enemies[i + 1] -- 739
				if not en.alive or en.kind ~= "gunner" then -- 740
					goto __continue85 -- 741
				end -- 741
				local gx = cam:sx(en.x - 10) -- 743
				local gy = cam:sy(en.y + en.h * 0.62, en.depth or 0) -- 744
				local ember = 0.72 + 0.28 * math.sin(time * 7.5 + i * 2.1) -- 745
				fgGlow:drawDot( -- 746
					Vec2(gx, gy), -- 746
					2.3, -- 746
					Color( -- 746
						255, -- 746
						134, -- 746
						62, -- 746
						math.floor(215 * ember + 0.5) -- 746
					) -- 746
				) -- 746
				fillRadialGlow( -- 747
					fgGlow, -- 747
					gx, -- 747
					gy, -- 747
					14, -- 747
					14, -- 747
					Color( -- 747
						242, -- 747
						108, -- 747
						46, -- 747
						math.floor(64 * ember + 0.5) -- 747
					), -- 747
					Color(242, 108, 46, 0), -- 747
					10 -- 747
				) -- 747
			end -- 747
			::__continue85:: -- 747
			i = i + 1 -- 738
		end -- 738
	end -- 738
	fgDraw:drawSegment( -- 750
		Vec2( -- 750
			cam:sx(ox + 500), -- 750
			backY + cam:len(4) -- 750
		), -- 750
		Vec2( -- 750
			cam:sx(ox + 900), -- 750
			backY + cam:len(4) -- 750
		), -- 750
		1, -- 750
		Color(110, 124, 142, 48) -- 750
	) -- 750
end -- 711
function EscortWorldRenderer.prototype.drawEscort5Setpieces(self, fgDraw, fgGlow, worldArt, _p, cam, time, ox) -- 753
	local backDepth = LANE_DEPTH.upper + 16 -- 762
	local backY = cam:sy(0, backDepth) -- 763
	local backLayer = depthOrder(backDepth, -2) -- 764
	worldArt:tryPlace( -- 766
		"sh_stele_banner", -- 766
		"e5_stele_a", -- 766
		cam:sx(ox + 215), -- 766
		backY, -- 766
		cam:len(62), -- 766
		cam:len(70), -- 766
		{layer = backLayer, opacity = 0.92} -- 766
	) -- 766
	worldArt:tryPlace( -- 769
		"pine", -- 769
		"e5_pine_a", -- 769
		cam:sx(ox + 640), -- 769
		backY - cam:len(4), -- 769
		cam:len(118), -- 769
		cam:len(102), -- 769
		{ -- 769
			layer = backLayer - 1, -- 770
			opacity = 0.78, -- 770
			color = Color(156, 168, 182, 255) -- 770
		} -- 770
	) -- 770
	local lx = cam:sx(ox + 1315) -- 773
	local poleTop = backY + cam:len(68) -- 774
	local flame = 0.88 + 0.12 * math.sin(time * 2.9) -- 775
	fgDraw:drawSegment( -- 776
		Vec2(lx, backY), -- 776
		Vec2(lx, poleTop), -- 776
		math.max( -- 776
			1.8, -- 776
			cam:len(2.4) -- 776
		), -- 776
		Color(76, 56, 40, 240) -- 776
	) -- 776
	fgDraw:drawSegment( -- 777
		Vec2(lx, poleTop), -- 777
		Vec2( -- 777
			lx - cam:len(15), -- 777
			poleTop -- 777
		), -- 777
		math.max( -- 777
			1.6, -- 777
			cam:len(2) -- 777
		), -- 777
		Color(76, 56, 40, 240) -- 777
	) -- 777
	worldArt:tryPlace( -- 778
		"prop_lantern", -- 778
		"e5_approach_lamp", -- 778
		lx - cam:len(15), -- 778
		poleTop - cam:len(14), -- 778
		cam:len(20), -- 778
		cam:len(24), -- 778
		{layer = backLayer + 2} -- 778
	) -- 778
	fillRadialGlow( -- 781
		fgGlow, -- 781
		lx - cam:len(15), -- 781
		poleTop - cam:len(14), -- 781
		cam:len(74), -- 781
		cam:len(62), -- 781
		Color( -- 782
			255, -- 782
			206, -- 782
			128, -- 782
			math.floor(92 * flame + 0.5) -- 782
		), -- 782
		Color(255, 182, 88, 0), -- 782
		16 -- 782
	) -- 782
end -- 753
return ____exports -- 753
