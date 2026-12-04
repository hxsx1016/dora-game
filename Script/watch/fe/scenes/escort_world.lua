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
	return key == "gatepath" or key == "escort1" or key == "escort2" or key == "escort3" or key == "escort4" or key == "escort5" -- 41
end -- 40
local TOWER_PROGRESSION = { -- 62
	gatepath = { -- 63
		scale = 0.24, -- 63
		screenXFrac = 0.85, -- 63
		screenYFrac = 0.72, -- 63
		beaconR = 18, -- 63
		dawnWarmth = 0.04 -- 63
	}, -- 63
	escort1 = { -- 64
		scale = 0.34, -- 64
		screenXFrac = 0.84, -- 64
		screenYFrac = 0.71, -- 64
		beaconR = 24, -- 64
		dawnWarmth = 0.08 -- 64
	}, -- 64
	escort2 = { -- 65
		scale = 0.44, -- 65
		screenXFrac = 0.82, -- 65
		screenYFrac = 0.74, -- 65
		beaconR = 28, -- 65
		dawnWarmth = 0.14 -- 65
	}, -- 65
	escort3 = { -- 66
		scale = 0.56, -- 66
		screenXFrac = 0.83, -- 66
		screenYFrac = 0.7, -- 66
		beaconR = 38, -- 66
		dawnWarmth = 0.24 -- 66
	}, -- 66
	escort4 = { -- 67
		scale = 0.72, -- 67
		screenXFrac = 0.84, -- 67
		screenYFrac = 0.68, -- 67
		beaconR = 48, -- 67
		dawnWarmth = 0.38 -- 67
	}, -- 67
	escort5 = { -- 68
		scale = 0.92, -- 68
		screenXFrac = 0.86, -- 68
		screenYFrac = 0.64, -- 68
		beaconR = 64, -- 68
		dawnWarmth = 0.62 -- 68
	} -- 68
} -- 68
____exports.EscortWorldRenderer = __TS__Class() -- 71
local EscortWorldRenderer = ____exports.EscortWorldRenderer -- 71
EscortWorldRenderer.name = "EscortWorldRenderer" -- 71
function EscortWorldRenderer.prototype.____constructor(self) -- 77
	self.carryBloomT = 0 -- 72
	self.gongSway = {} -- 73
	self.lastEnemyHitT = {} -- 74
	self.lastRoomKey = "" -- 75
	ensureSecondHalfAssetsRegistered() -- 78
end -- 77
function EscortWorldRenderer.prototype.reset(self) -- 81
	self.carryBloomT = 0 -- 82
	self.gongSway = {} -- 83
	self.lastEnemyHitT = {} -- 84
end -- 81
function EscortWorldRenderer.prototype.update(self, dt, p, carryStarted) -- 87
	if self.lastRoomKey ~= p.room.key then -- 87
		self.lastRoomKey = p.room.key -- 89
		self:reset() -- 90
	end -- 90
	if carryStarted then -- 90
		self.carryBloomT = 1.15 -- 93
	elseif self.carryBloomT > 0 then -- 93
		self.carryBloomT = math.max(0, self.carryBloomT - dt) -- 95
	end -- 95
	if p.room.key == "escort3" then -- 95
		do -- 95
			local i = 0 -- 98
			while i < #p.enemies do -- 98
				local en = p.enemies[i + 1] -- 99
				local prevHit = self.lastEnemyHitT[i] or 0 -- 100
				if en.hitT > prevHit + 0.05 then -- 100
					self.gongSway[i] = 1 -- 102
				end -- 102
				self.lastEnemyHitT[i] = en.hitT -- 104
				local cur = self.gongSway[i] or 0 -- 105
				if cur > 0 then -- 105
					self.gongSway[i] = math.max(0, cur - dt * 1.4) -- 107
				end -- 107
				i = i + 1 -- 98
			end -- 98
		end -- 98
	end -- 98
end -- 87
function EscortWorldRenderer.prototype.drawBackdropOverlay(self, bgDraw, bgGlow, backdropArt, p, cam, time, towerDraw) -- 114
	if towerDraw == nil then -- 114
		towerDraw = bgDraw -- 121
	end -- 121
	local key = p.room.key -- 123
	if not ____exports.isEscortWorldRoom(key) then -- 123
		return -- 125
	end -- 125
	local w = cam.viewW -- 127
	local h = cam.viewH -- 128
	local spec = TOWER_PROGRESSION[key] or TOWER_PROGRESSION.escort1 -- 129
	local dynamicDawn = spec.dawnWarmth -- 132
	if key == "escort5" and #p.enemies > 0 then -- 132
		local dead = 0 -- 134
		do -- 134
			local i = 0 -- 135
			while i < #p.enemies do -- 135
				if not p.enemies[i + 1].alive then -- 135
					dead = dead + 1 -- 137
				end -- 137
				i = i + 1 -- 135
			end -- 135
		end -- 135
		local progress = clamp01(dead / #p.enemies) -- 140
		dynamicDawn = 0.34 + progress * 0.62 -- 141
	end -- 141
	if key == "gatepath" or key == "escort1" then -- 141
		local emberPulse = 0.84 + 0.16 * math.sin(time * 2.4) -- 146
		fillRadialGlow( -- 147
			bgGlow, -- 147
			w * 0.14, -- 147
			h * 0.34, -- 147
			w * 0.34, -- 147
			h * 0.38, -- 147
			Color( -- 148
				168, -- 148
				62, -- 148
				34, -- 148
				math.floor(38 * emberPulse + 0.5) -- 148
			), -- 148
			Color(168, 62, 34, 0), -- 148
			16 -- 148
		) -- 148
	end -- 148
	if dynamicDawn > 0.1 then -- 148
		local dawnA = math.floor(62 * dynamicDawn + 0.5) -- 153
		fillVGradRect( -- 154
			bgGlow, -- 154
			0, -- 154
			h * 0.44, -- 154
			w, -- 154
			h * 0.32, -- 154
			Color( -- 155
				186, -- 155
				152, -- 155
				112, -- 155
				math.floor(dawnA * 0.85 + 0.5) -- 155
			), -- 155
			Color(74, 92, 124, 0) -- 156
		) -- 156
		fillRadialGlow( -- 157
			bgGlow, -- 157
			w * spec.screenXFrac, -- 157
			h * (spec.screenYFrac - 0.04), -- 157
			w * 0.34, -- 158
			h * 0.24, -- 158
			Color( -- 159
				232, -- 159
				186, -- 159
				126, -- 159
				math.floor(52 * dynamicDawn + 0.5) -- 159
			), -- 159
			Color(232, 186, 126, 0), -- 160
			18 -- 160
		) -- 160
	end -- 160
	local paintedTowerSources = {{path = "assets/art/bg_escort_ridge.png", px = 568, py = 51}, {path = "assets/art/forest.png", px = 538, py = 99}, {path = "assets/art/tower.png", px = 433, py = 132}} -- 164
	local paintedWindow -- 169
	do -- 169
		local si = 0 -- 170
		while si < #paintedTowerSources do -- 170
			local src = paintedTowerSources[si + 1] -- 171
			local sp = backdropArt:currentSprite("ming_fallback_scene", src.path) or backdropArt:currentSprite("scene", src.path) -- 172
			if sp ~= nil and sp.visible and sp.opacity > 0 then -- 172
				local x = sp.x + (src.px / 640 - sp.anchor.x) * sp.width * sp.scaleX -- 176
				local y = sp.y + (1 - src.py / 360 - sp.anchor.y) * sp.height * sp.scaleY -- 177
				if x >= 0 and x <= w and y >= 0 and y <= h then -- 177
					paintedWindow = Vec2(x, y) -- 179
					break -- 180
				end -- 180
			end -- 180
			si = si + 1 -- 170
		end -- 170
	end -- 170
	self:drawDistantNorthTower( -- 184
		towerDraw, -- 184
		bgGlow, -- 184
		w, -- 184
		h, -- 184
		cam.x, -- 184
		time, -- 184
		spec, -- 184
		dynamicDawn, -- 184
		key == "escort2", -- 184
		paintedWindow -- 184
	) -- 184
	local px = math.max(0.5, h / 720) -- 187
	local mistWrap = w + 460 * px -- 188
	local mistShift = (time * 12 * px + cam.x * 0.16 * px) % mistWrap - 230 * px -- 189
	local mistCol = key == "escort3" and PALETTE.amberDim or PALETTE.jadeMist -- 190
	local mistOp = key == "escort4" and 0.24 or 0.17 -- 191
	backdropArt:tryPlace( -- 192
		"ink_mist_curve", -- 192
		"escort_mist_a", -- 192
		mistShift, -- 192
		h * 0.34, -- 192
		620 * px, -- 192
		120 * px, -- 192
		{ -- 192
			color = toColor(mistCol), -- 193
			opacity = mistOp, -- 193
			layer = 5 -- 193
		} -- 193
	) -- 193
	backdropArt:tryPlace( -- 195
		"ink_mist_curve", -- 195
		"escort_mist_b", -- 195
		(mistShift + w * 0.55) % mistWrap - 230 * px, -- 195
		h * 0.46, -- 195
		540 * px, -- 195
		100 * px, -- 195
		{ -- 195
			color = toColor(PALETTE.inkMist), -- 196
			opacity = mistOp * 0.85, -- 196
			layer = 5, -- 196
			facing = -1 -- 196
		} -- 196
	) -- 196
	local backRoadY = cam:sy(0, p.room.depth ~= nil and p.room.depth.max or 0) -- 200
	if key == "escort1" then -- 200
		self:drawEscort1AlleySilhouettes(backdropArt, w, backRoadY, cam) -- 202
	elseif key == "escort2" then -- 202
		self:drawEscort2GranaryRafters( -- 204
			backdropArt, -- 204
			bgGlow, -- 204
			w, -- 204
			h, -- 204
			backRoadY, -- 204
			cam, -- 204
			time -- 204
		) -- 204
	elseif key == "escort3" then -- 204
		self:drawEscort3MountainShelterBg( -- 206
			backdropArt, -- 206
			bgGlow, -- 206
			w, -- 206
			h, -- 206
			backRoadY, -- 206
			cam, -- 206
			time -- 206
		) -- 206
	elseif key == "escort4" then -- 206
		self:drawEscort4CliffGorge( -- 208
			backdropArt, -- 208
			bgGlow, -- 208
			w, -- 208
			h, -- 208
			backRoadY, -- 208
			cam, -- 208
			time -- 208
		) -- 208
	elseif key == "escort5" then -- 208
		self:drawEscort5TowerApproachBg( -- 210
			backdropArt, -- 210
			bgGlow, -- 210
			w, -- 210
			h, -- 210
			backRoadY, -- 210
			cam, -- 210
			time, -- 210
			dynamicDawn -- 210
		) -- 210
	end -- 210
end -- 114
function EscortWorldRenderer.prototype.drawWorldSetpieces(self, fgDraw, fgGlow, worldArt, p, view, cam, time) -- 215
	local key = p.room.key -- 224
	if not ____exports.isEscortWorldRoom(key) then -- 224
		return -- 226
	end -- 226
	local ox = p.ox -- 228
	if key == "gatepath" then -- 228
		self:drawGatepathSetpieces( -- 231
			fgDraw, -- 231
			fgGlow, -- 231
			worldArt, -- 231
			p, -- 231
			view, -- 231
			cam, -- 231
			time, -- 231
			ox -- 231
		) -- 231
		return -- 232
	end -- 232
	if key == "escort1" then -- 232
		self:drawEscort1Setpieces( -- 235
			fgDraw, -- 235
			fgGlow, -- 235
			worldArt, -- 235
			p, -- 235
			cam, -- 235
			time, -- 235
			ox -- 235
		) -- 235
		return -- 236
	end -- 236
	if key == "escort2" then -- 236
		self:drawEscort2Setpieces( -- 239
			fgDraw, -- 239
			fgGlow, -- 239
			worldArt, -- 239
			p, -- 239
			cam, -- 239
			time, -- 239
			ox -- 239
		) -- 239
		return -- 240
	end -- 240
	if key == "escort3" then -- 240
		self:drawEscort3WorkbenchSanctuary( -- 243
			fgDraw, -- 243
			fgGlow, -- 243
			worldArt, -- 243
			p, -- 243
			view, -- 243
			cam, -- 243
			time, -- 243
			ox -- 243
		) -- 243
		return -- 244
	end -- 244
	if key == "escort4" then -- 244
		self:drawEscort4Setpieces( -- 247
			fgDraw, -- 247
			fgGlow, -- 247
			worldArt, -- 247
			p, -- 247
			cam, -- 247
			time, -- 247
			ox -- 247
		) -- 247
		return -- 248
	end -- 248
	if key == "escort5" then -- 248
		self:drawEscort5Setpieces( -- 251
			fgDraw, -- 251
			fgGlow, -- 251
			worldArt, -- 251
			p, -- 251
			cam, -- 251
			time, -- 251
			ox -- 251
		) -- 251
	end -- 251
end -- 215
function EscortWorldRenderer.prototype.drawForegroundFraming(self, fgDraw, _fgGlow, worldArt, p, cam, time) -- 256
	local key = p.room.key -- 264
	if not ____exports.isEscortWorldRoom(key) then -- 264
		return -- 266
	end -- 266
	local w = cam.viewW -- 268
	local h = cam.viewH -- 269
	local px = math.max(0.5, h / 720) -- 270
	local parallaxX = cam.x * 1.26 * px -- 271
	local sway = math.sin(time * 1.6) * 4 * px -- 272
	if key == "escort2" then -- 272
		local tileW = 140 * px -- 276
		local cols = math.ceil(w / tileW) + 2 -- 277
		local offset = parallaxX * 0.18 % tileW -- 278
		do -- 278
			local c = 0 -- 279
			while c < cols do -- 279
				worldArt:tryPlace( -- 280
					"fe_beam_wood", -- 280
					"escort2_fg_top_" .. tostring(c), -- 280
					c * tileW - offset, -- 280
					h - 24 * px, -- 280
					tileW + 2 * px, -- 280
					26 * px, -- 280
					{ -- 280
						layer = 5200, -- 281
						color = Color(96, 86, 80, 255), -- 281
						opacity = 0.92 -- 281
					} -- 281
				) -- 281
				c = c + 1 -- 279
			end -- 279
		end -- 279
	elseif key == "escort3" or key == "escort4" or key == "escort5" then -- 279
		worldArt:tryPlace( -- 286
			"grass_low", -- 286
			"escort_fg_bush_l", -- 286
			78 * px + sway * 0.4, -- 286
			-4 * px, -- 286
			190 * px, -- 286
			48 * px, -- 286
			{ -- 286
				color = Color(24, 34, 42, 255), -- 287
				opacity = 0.82, -- 287
				layer = 5200 -- 287
			} -- 287
		) -- 287
		worldArt:tryPlace( -- 289
			"grass_low", -- 289
			"escort_fg_bush_r", -- 289
			w - 82 * px - sway * 0.35, -- 289
			-4 * px, -- 289
			198 * px, -- 289
			52 * px, -- 289
			{ -- 289
				color = Color(24, 34, 42, 255), -- 290
				opacity = 0.82, -- 290
				layer = 5200, -- 290
				facing = -1 -- 290
			} -- 290
		) -- 290
	end -- 290
	local stride = 280 * px -- 295
	local startSlot = math.floor((parallaxX - 200 * px) / stride) -- 296
	do -- 296
		local s = startSlot -- 297
		while s <= startSlot + 6 do -- 297
			do -- 297
				local sx = s * stride - parallaxX + w * 0.5 -- 298
				if sx < -140 * px or sx > w + 140 * px then -- 298
					goto __continue47 -- 300
				end -- 300
				local hSeed = math.abs(math.sin(s * 12.9898) * 43758.5453) % 1 -- 302
				local rockH = (18 + hSeed * 14) * px -- 303
				local rockW = (68 + hSeed * 36) * px -- 304
				worldArt:tryPlace( -- 305
					"dp_fg_rock", -- 305
					"escort_fg_rock_" .. tostring(s - startSlot), -- 305
					sx, -- 305
					-2 * px, -- 305
					rockW, -- 305
					rockH, -- 305
					{layer = 5190, opacity = 0.88, facing = s % 2 == 0 and 1 or -1} -- 305
				) -- 305
			end -- 305
			::__continue47:: -- 305
			s = s + 1 -- 297
		end -- 297
	end -- 297
end -- 256
function EscortWorldRenderer.prototype.drawDistantNorthTower(self, bgDraw, bgGlow, w, h, camX, time, spec, dawnWarmth, behindWindow, paintedWindow) -- 315
	local px = math.max(0.5, h / 720) -- 327
	local s = spec.scale * px -- 328
	local tx = w * spec.screenXFrac - camX * 0.045 * px -- 329
	local ty = h * spec.screenYFrac -- 330
	local pulse = 0.86 + 0.14 * math.sin(time * 2.5) -- 331
	local alphaMul = behindWindow and 0.62 or 1 -- 332
	local topW = 34 * s -- 334
	local bodyH = 62 * s -- 335
	if paintedWindow == nil then -- 335
		local ridgeW = 190 * s + 95 * px -- 338
		local ridgeH = 44 * s + 22 * px -- 339
		local ridgeCol = Color( -- 340
			math.floor(20 + dawnWarmth * 16 + 0.5), -- 341
			math.floor(26 + dawnWarmth * 14 + 0.5), -- 342
			math.floor(38 + dawnWarmth * 8 + 0.5), -- 343
			math.floor(188 * alphaMul + 0.5) -- 344
		) -- 344
		bgDraw:drawPolygon( -- 346
			{ -- 346
				Vec2(tx - ridgeW, ty - ridgeH), -- 347
				Vec2(tx + ridgeW * 0.72, ty - ridgeH), -- 348
				Vec2(tx + ridgeW * 0.16, ty + 6 * s), -- 349
				Vec2(tx - ridgeW * 0.32, ty + 2 * s) -- 350
			}, -- 350
			ridgeCol -- 351
		) -- 351
		local baseW = 44 * s -- 354
		local towerCol = Color( -- 355
			math.floor(24 + dawnWarmth * 14 + 0.5), -- 356
			math.floor(30 + dawnWarmth * 12 + 0.5), -- 357
			math.floor(42 + dawnWarmth * 8 + 0.5), -- 358
			math.floor(225 * alphaMul + 0.5) -- 359
		) -- 359
		local rimCol = Color( -- 361
			138, -- 361
			148, -- 361
			166, -- 361
			math.floor(68 * alphaMul + 0.5) -- 361
		) -- 361
		bgDraw:drawPolygon( -- 362
			{ -- 362
				Vec2(tx - baseW * 0.5, ty - 4 * s), -- 363
				Vec2(tx + baseW * 0.5, ty - 4 * s), -- 364
				Vec2(tx + topW * 0.5, ty + bodyH), -- 365
				Vec2(tx - topW * 0.5, ty + bodyH) -- 366
			}, -- 366
			towerCol, -- 367
			0.8, -- 367
			rimCol -- 367
		) -- 367
		local pavH = 18 * s -- 370
		local eaveY = ty + bodyH + pavH -- 371
		local eaveW = 54 * s -- 372
		bgDraw:drawRect( -- 373
			Rect(tx - topW * 0.38, ty + bodyH, 3 * s, pavH), -- 373
			towerCol -- 373
		) -- 373
		bgDraw:drawRect( -- 374
			Rect(tx + topW * 0.38 - 3 * s, ty + bodyH, 3 * s, pavH), -- 374
			towerCol -- 374
		) -- 374
		bgDraw:drawPolygon( -- 375
			{ -- 375
				Vec2(tx - eaveW * 0.54, eaveY - 2 * s), -- 376
				Vec2(tx + eaveW * 0.54, eaveY - 2 * s), -- 377
				Vec2(tx + eaveW * 0.24, eaveY + 13 * s), -- 378
				Vec2(tx - eaveW * 0.24, eaveY + 13 * s) -- 379
			}, -- 379
			Color( -- 380
				18, -- 380
				22, -- 380
				32, -- 380
				math.floor(238 * alphaMul + 0.5) -- 380
			), -- 380
			0.8, -- 380
			rimCol -- 380
		) -- 380
	end -- 380
	local lampX = paintedWindow and paintedWindow.x or tx - topW * 0.14 -- 384
	local lampY = paintedWindow and paintedWindow.y or ty + bodyH * 0.64 -- 385
	local glowR = spec.beaconR * pulse * px -- 386
	fillRadialGlow( -- 387
		bgGlow, -- 387
		lampX, -- 387
		lampY, -- 387
		glowR * 1.35, -- 387
		glowR, -- 387
		Color( -- 388
			255, -- 388
			206, -- 388
			122, -- 388
			math.floor(92 * pulse * alphaMul + 0.5) -- 388
		), -- 388
		Color(255, 178, 86, 0), -- 389
		16 -- 389
	) -- 389
	fillRadialGlow( -- 390
		bgGlow, -- 390
		lampX, -- 390
		lampY, -- 390
		glowR * 0.48, -- 390
		glowR * 0.42, -- 390
		Color( -- 391
			255, -- 391
			238, -- 391
			184, -- 391
			math.floor(176 * pulse * alphaMul + 0.5) -- 391
		), -- 391
		Color(255, 204, 118, 0), -- 392
		12 -- 392
	) -- 392
	bgGlow:drawDot( -- 393
		Vec2(lampX, lampY), -- 393
		math.max(1.8, 3.6 * s), -- 393
		Color( -- 393
			255, -- 393
			246, -- 393
			212, -- 393
			math.floor(248 * alphaMul + 0.5) -- 393
		) -- 393
	) -- 393
end -- 315
function EscortWorldRenderer.prototype.drawEscort1AlleySilhouettes(self, backdropArt, w, backRoadY, cam) -- 398
	local shift = cam.x * 0.34 -- 399
	local houses = {{x = 160, w = 158, h = 140, slot = "dp_ruin_house_a"}, {x = 470, w = 146, h = 132, slot = "dp_ruin_house_b"}, {x = 800, w = 154, h = 136, slot = "dp_ruin_house_a"}, {x = 1120, w = 142, h = 128, slot = "dp_ruin_house_b"}} -- 400
	do -- 400
		local i = 0 -- 406
		while i < #houses do -- 406
			local hs = houses[i + 1] -- 407
			local sx = ((hs.x - shift) % (w + 340) + (w + 340)) % (w + 340) - 170 -- 408
			backdropArt:tryPlace( -- 409
				hs.slot, -- 409
				"e1_mid_house_" .. tostring(i), -- 409
				sx, -- 409
				backRoadY - cam:len(4), -- 409
				cam:len(hs.w * 0.82), -- 409
				cam:len(hs.h * 0.82), -- 409
				{layer = 3, opacity = 0.72, facing = i % 2 == 0 and 1 or -1} -- 409
			) -- 409
			i = i + 1 -- 406
		end -- 406
	end -- 406
end -- 398
function EscortWorldRenderer.prototype.drawEscort2GranaryRafters(self, backdropArt, bgGlow, w, h, backRoadY, cam, time) -- 415
	local shift = cam.x * 0.38 -- 424
	local span = 290 -- 425
	local first = math.floor((shift - 180) / span) -- 426
	local pillarH = math.max(120, h - backRoadY + 12) -- 427
	do -- 427
		local k = first -- 428
		while k <= first + 6 do -- 428
			local bx = k * span - shift -- 429
			backdropArt:tryPlace( -- 431
				"dp_granary_pillar", -- 431
				"e2_mid_pillar_" .. tostring(k - first), -- 431
				bx, -- 431
				backRoadY - cam:len(2), -- 431
				cam:len(26), -- 431
				pillarH, -- 431
				{layer = 3, opacity = 0.76} -- 431
			) -- 431
			if math.abs(k) % 2 == 0 then -- 431
				local topX = bx + span * 0.44 -- 436
				local pulse = 0.86 + 0.14 * math.sin(time * 1.1 + k) -- 437
				local midA = math.floor(28 * pulse + 0.5) -- 438
				local topA = math.floor(12 * pulse + 0.5) -- 439
				fillGradQuad( -- 440
					bgGlow, -- 441
					topX - 20, -- 442
					h + 10, -- 442
					Color(168, 194, 224, topA), -- 442
					topX + 36, -- 443
					h + 10, -- 443
					Color(168, 194, 224, topA), -- 443
					topX + 94, -- 444
					h * 0.48, -- 444
					Color(176, 202, 232, midA), -- 444
					topX + 8, -- 445
					h * 0.48, -- 445
					Color(176, 202, 232, midA) -- 445
				) -- 445
				fillGradQuad( -- 447
					bgGlow, -- 448
					topX + 8, -- 449
					h * 0.48, -- 449
					Color(176, 202, 232, midA), -- 449
					topX + 94, -- 450
					h * 0.48, -- 450
					Color(176, 202, 232, midA), -- 450
					topX + 136, -- 451
					backRoadY, -- 451
					Color(168, 194, 224, 0), -- 451
					topX + 30, -- 452
					backRoadY, -- 452
					Color(168, 194, 224, 0) -- 452
				) -- 452
				do -- 452
					local d = 0 -- 454
					while d < 4 do -- 454
						local phase = (time * 0.18 + d * 0.27 + k * 0.31) % 1 -- 455
						local dx = topX + 12 + phase * 76 + math.sin(time * 1.4 + d) * 8 -- 456
						local dy = h * (0.9 - phase * 0.64) -- 457
						bgGlow:drawDot( -- 458
							Vec2(dx, dy), -- 458
							1.5, -- 458
							Color( -- 458
								214, -- 458
								222, -- 458
								232, -- 458
								math.floor(58 * math.sin(phase * math.pi) + 0.5) -- 458
							) -- 458
						) -- 458
						d = d + 1 -- 454
					end -- 454
				end -- 454
			end -- 454
			k = k + 1 -- 428
		end -- 428
	end -- 428
end -- 415
function EscortWorldRenderer.prototype.drawEscort3MountainShelterBg(self, backdropArt, bgGlow, w, h, backRoadY, cam, time) -- 464
	local cliffX = 240 - cam.x * 0.26 -- 473
	backdropArt:tryPlace( -- 474
		"dp_cliff_rock", -- 474
		"e3_mid_cliff", -- 474
		cliffX, -- 474
		backRoadY - cam:len(6), -- 474
		cam:len(220), -- 474
		cam:len(165), -- 474
		{layer = 3, opacity = 0.72} -- 474
	) -- 474
	local warmPulse = 0.9 + 0.1 * math.sin(time * 2.1) -- 477
	fillRadialGlow( -- 478
		bgGlow, -- 478
		w * 0.5, -- 478
		backRoadY + cam:len(54), -- 478
		w * 0.26, -- 478
		h * 0.24, -- 478
		Color( -- 479
			224, -- 479
			164, -- 479
			88, -- 479
			math.floor(30 * warmPulse + 0.5) -- 479
		), -- 479
		Color(224, 164, 88, 0), -- 479
		16 -- 479
	) -- 479
end -- 464
function EscortWorldRenderer.prototype.drawEscort4CliffGorge(self, backdropArt, bgGlow, w, h, backRoadY, cam, time) -- 482
	local shift = cam.x * 0.3 -- 491
	do -- 491
		local i = 0 -- 492
		while i < 4 do -- 492
			local px = ((i * 380 - shift) % (w + 420) + (w + 420)) % (w + 420) - 210 -- 493
			backdropArt:tryPlace( -- 494
				"dp_cliff_rock", -- 494
				"e4_mid_cliff_" .. tostring(i), -- 494
				px, -- 494
				backRoadY - cam:len(6), -- 494
				cam:len(176), -- 494
				cam:len(132 + i % 2 * 26), -- 494
				{layer = 3, opacity = 0.68, facing = i % 2 == 0 and 1 or -1} -- 494
			) -- 494
			i = i + 1 -- 492
		end -- 492
	end -- 492
	local cloudX = time * 22 % (w + 420) - 210 -- 498
	backdropArt:tryPlace( -- 499
		"ink_mist_curve", -- 499
		"e4_wind_cloud", -- 499
		cloudX, -- 499
		h * 0.8, -- 499
		320, -- 499
		52, -- 499
		{ -- 499
			color = Color(142, 164, 192, 255), -- 500
			opacity = 0.18, -- 500
			layer = 4 -- 500
		} -- 500
	) -- 500
end -- 482
function EscortWorldRenderer.prototype.drawEscort5TowerApproachBg(self, backdropArt, bgGlow, w, h, backRoadY, cam, time, dawnWarmth) -- 504
	local glowPulse = 0.88 + 0.12 * math.sin(time * 1.8) -- 514
	fillRadialGlow( -- 515
		bgGlow, -- 515
		w * 0.78, -- 515
		h * 0.48, -- 515
		w * 0.42, -- 515
		h * 0.3, -- 515
		Color( -- 516
			228, -- 516
			184, -- 516
			132, -- 516
			math.floor(44 * dawnWarmth * glowPulse + 0.5) -- 516
		), -- 516
		Color(228, 184, 132, 0), -- 517
		18 -- 517
	) -- 517
	local shift = cam.x * 0.26 -- 518
	backdropArt:tryPlace( -- 519
		"dp_cliff_rock", -- 519
		"e5_mid_ridge_l", -- 519
		180 - shift % 140, -- 519
		backRoadY - cam:len(6), -- 519
		cam:len(185), -- 519
		cam:len(118), -- 519
		{layer = 3, opacity = 0.64} -- 519
	) -- 519
	backdropArt:tryPlace( -- 522
		"pine", -- 522
		"e5_mid_pine_r", -- 522
		w * 0.62 - shift % 180 * 0.3, -- 522
		backRoadY - cam:len(4), -- 522
		cam:len(108), -- 522
		cam:len(96), -- 522
		{layer = 3, opacity = 0.56} -- 522
	) -- 522
end -- 504
function EscortWorldRenderer.prototype.drawGatepathSetpieces(self, fgDraw, fgGlow, worldArt, p, view, cam, time, ox) -- 529
	local backDepth = p.room.depth ~= nil and p.room.depth.max or 0 -- 539
	local backY = cam:sy(0, backDepth) -- 540
	local backLayer = p.room.depth ~= nil and depthOrder(backDepth, -2) or 1 -- 541
	worldArt:tryPlace( -- 543
		"sh_stele_banner", -- 543
		"gp_banner_start", -- 543
		cam:sx(ox + 108), -- 543
		backY, -- 543
		cam:len(64), -- 543
		cam:len(70), -- 543
		{layer = backLayer, opacity = 0.9} -- 543
	) -- 543
	worldArt:tryPlace( -- 546
		"sh_stele_banner", -- 546
		"gp_stele_mid", -- 546
		cam:sx(ox + 520), -- 546
		backY, -- 546
		cam:len(52), -- 546
		cam:len(58), -- 546
		{layer = backLayer, opacity = 0.84, facing = -1} -- 546
	) -- 546
	local stepTopY = cam:sy(48, backDepth) -- 550
	local lampX = cam:sx(ox + 912) -- 551
	local poleH = cam:len(56) -- 552
	fgDraw:drawSegment( -- 553
		Vec2(lampX, stepTopY), -- 553
		Vec2(lampX, stepTopY + poleH), -- 553
		math.max( -- 553
			1.8, -- 553
			cam:len(2.4) -- 553
		), -- 553
		Color(74, 54, 38, 240) -- 553
	) -- 553
	fgDraw:drawSegment( -- 554
		Vec2(lampX, stepTopY + poleH), -- 554
		Vec2( -- 554
			lampX - cam:len(14), -- 554
			stepTopY + poleH -- 554
		), -- 554
		math.max( -- 554
			1.5, -- 554
			cam:len(2) -- 554
		), -- 554
		Color(74, 54, 38, 240) -- 554
	) -- 554
	worldArt:tryPlace( -- 555
		"prop_lantern", -- 555
		"gp_top_lantern", -- 555
		lampX - cam:len(14), -- 555
		stepTopY + poleH - cam:len(14), -- 555
		cam:len(18), -- 555
		cam:len(22), -- 555
		{layer = backLayer + 2} -- 555
	) -- 555
	local flame = 0.88 + 0.12 * math.sin(time * 3.1) -- 558
	fillRadialGlow( -- 559
		fgGlow, -- 559
		lampX - cam:len(14), -- 559
		stepTopY + poleH - cam:len(14), -- 559
		cam:len(54), -- 559
		cam:len(48), -- 559
		Color( -- 560
			246, -- 560
			192, -- 560
			114, -- 560
			math.floor(72 * flame + 0.5) -- 560
		), -- 560
		Color(246, 192, 114, 0), -- 560
		16 -- 560
	) -- 560
	if self.carryBloomT > 0 or view.backCarry.mounting then -- 560
		local k = self.carryBloomT > 0 and clamp01(self.carryBloomT / 1.15) or 0.72 -- 564
		local bx = cam:sx(p.player.x) -- 565
		local by = cam:sy(p.player.y + 42, p.player.depth) -- 566
		fillRadialGlow( -- 567
			fgGlow, -- 567
			bx, -- 567
			by, -- 567
			cam:len(96), -- 567
			cam:len(72), -- 567
			Color( -- 568
				244, -- 568
				206, -- 568
				142, -- 568
				math.floor(62 * k + 0.5) -- 568
			), -- 568
			Color(244, 206, 142, 0), -- 568
			18 -- 568
		) -- 568
	end -- 568
end -- 529
function EscortWorldRenderer.prototype.drawEscort1Setpieces(self, _fgDraw, fgGlow, worldArt, _p, cam, time, ox) -- 572
	local backDepth = LANE_DEPTH.upper + 14 -- 581
	local backY = cam:sy(0, backDepth) -- 582
	local backLayer = depthOrder(backDepth, -2) -- 583
	worldArt:tryPlace( -- 585
		"sh_stele_banner", -- 585
		"e1_banner_a", -- 585
		cam:sx(ox + 150), -- 585
		backY, -- 585
		cam:len(64), -- 585
		cam:len(72), -- 585
		{layer = backLayer, opacity = 0.9} -- 585
	) -- 585
	worldArt:tryPlace( -- 588
		"sh_stele_banner", -- 588
		"e1_banner_b", -- 588
		cam:sx(ox + 1245), -- 588
		backY, -- 588
		cam:len(60), -- 588
		cam:len(66), -- 588
		{layer = backLayer, opacity = 0.88, facing = -1} -- 588
	) -- 588
end -- 572
function EscortWorldRenderer.prototype.drawEscort2Setpieces(self, _fgDraw, fgGlow, worldArt, p, cam, time, ox) -- 594
	local backDepth = LANE_DEPTH.upper + 14 -- 603
	local backY = cam:sy(0, backDepth) -- 604
	local backLayer = depthOrder(backDepth, -2) -- 605
	local sackSpots = {195, 480, 1020, 1310} -- 607
	do -- 607
		local i = 0 -- 608
		while i < #sackSpots do -- 608
			local sx = cam:sx(ox + sackSpots[i + 1]) -- 609
			worldArt:tryPlace( -- 610
				"sh_grain_sacks", -- 610
				"e2_bg_sack_" .. tostring(i), -- 610
				sx, -- 610
				backY, -- 610
				cam:len(72), -- 610
				cam:len(44), -- 610
				{ -- 610
					layer = backLayer, -- 611
					opacity = 0.78, -- 612
					facing = i % 2 == 0 and 1 or -1, -- 613
					color = Color(172, 168, 162, 255) -- 614
				} -- 614
			) -- 614
			i = i + 1 -- 608
		end -- 608
	end -- 608
	local postX = cam:sx(ox + 888) -- 618
	local postBaseY = cam:sy(0, -44) -- 619
	local postLayer = depthOrder(-44, 0) -- 620
	worldArt:tryPlace( -- 621
		"dp_shadow_contact", -- 621
		"e2_right_post_sh", -- 621
		postX, -- 621
		postBaseY + 1, -- 621
		cam:len(28), -- 621
		cam:len(9), -- 621
		{layer = postLayer - 1, opacity = 0.75} -- 621
	) -- 621
	worldArt:tryPlace( -- 624
		"fe_pillar_wood", -- 624
		"e2_right_post", -- 624
		postX, -- 624
		postBaseY, -- 624
		cam:len(22), -- 624
		cam:len(64), -- 624
		{layer = postLayer} -- 624
	) -- 624
	for ____, pk in ipairs(p.pickups) do -- 629
		do -- 629
			if pk.id == "" or p.run.taken[pk.id] then -- 629
				goto __continue71 -- 631
			end -- 631
			local px = cam:sx(pk.x) -- 633
			local py = cam:sy(pk.y + 10, pk.depth or 0) -- 634
			local pulse = 0.78 + 0.22 * math.sin(time * 3 + pk.x * 0.02) -- 635
			local col = pk.kind == "bell" and Color( -- 636
				238, -- 636
				204, -- 636
				136, -- 636
				math.floor(78 * pulse + 0.5) -- 636
			) or Color( -- 636
				224, -- 636
				168, -- 636
				92, -- 636
				math.floor(72 * pulse + 0.5) -- 636
			) -- 636
			fillRadialGlow( -- 637
				fgGlow, -- 637
				px, -- 637
				py, -- 637
				cam:len(22), -- 637
				cam:len(18), -- 637
				col, -- 637
				Color(224, 168, 92, 0), -- 637
				12 -- 637
			) -- 637
		end -- 637
		::__continue71:: -- 637
	end -- 637
end -- 594
function EscortWorldRenderer.prototype.drawEscort3WorkbenchSanctuary(self, _fgDraw, fgGlow, worldArt, p, view, cam, time, ox) -- 641
	local pulse = 0.88 + 0.12 * math.sin(time * 2.6) -- 651
	local benchCx = cam:sx(ox + 620) -- 653
	local benchDepth = -12 -- 654
	local benchBaseY = cam:sy(0, benchDepth) -- 655
	local benchLayer = depthOrder(benchDepth, 2) -- 656
	fillRadialGlow( -- 659
		fgGlow, -- 659
		benchCx, -- 659
		benchBaseY + cam:len(42), -- 659
		cam:len(168), -- 659
		cam:len(112), -- 659
		Color( -- 660
			246, -- 660
			184, -- 660
			96, -- 660
			math.floor(76 * pulse + 0.5) -- 660
		), -- 660
		Color(246, 168, 74, 0), -- 660
		20 -- 660
	) -- 660
	fillRadialGlow( -- 661
		fgGlow, -- 661
		benchCx - cam:len(22), -- 661
		benchBaseY + cam:len(68), -- 661
		cam:len(58), -- 661
		cam:len(48), -- 661
		Color( -- 662
			255, -- 662
			224, -- 662
			152, -- 662
			math.floor(115 * pulse + 0.5) -- 662
		), -- 662
		Color(255, 198, 108, 0), -- 662
		14 -- 662
	) -- 662
	worldArt:tryPlace( -- 665
		"dp_shadow_contact", -- 665
		"e3_sanctuary_bench_sh", -- 665
		benchCx, -- 665
		benchBaseY + cam:len(6), -- 665
		cam:len(136), -- 665
		cam:len(26), -- 665
		{layer = benchLayer - 1, opacity = 0.84} -- 665
	) -- 665
	worldArt:tryPlace( -- 668
		"sh_craft_workbench", -- 668
		"e3_sanctuary_bench", -- 668
		benchCx, -- 668
		benchBaseY - cam:len(2), -- 668
		cam:len(136), -- 668
		cam:len(110), -- 668
		{layer = benchLayer} -- 668
	) -- 668
	local matX = cam:sx(ox + 516) -- 673
	local matDepth = LANE_DEPTH.upper -- 674
	local matY = cam:sy(0, matDepth) -- 675
	worldArt:tryPlace( -- 676
		"sh_straw_mat", -- 676
		"e3_xiaoman_mat", -- 676
		matX, -- 676
		matY - cam:len(2), -- 676
		cam:len(64), -- 676
		cam:len(26), -- 676
		{layer = depthOrder(matDepth, 0)} -- 676
	) -- 676
	if view.backCarry.atBench or view.craftBench.active then -- 676
		fillRadialGlow( -- 680
			fgGlow, -- 680
			matX, -- 680
			matY + cam:len(22), -- 680
			cam:len(42), -- 680
			cam:len(34), -- 680
			Color( -- 681
				252, -- 681
				212, -- 681
				138, -- 681
				math.floor(68 * pulse + 0.5) -- 681
			), -- 681
			Color(252, 212, 138, 0), -- 681
			14 -- 681
		) -- 681
	end -- 681
	worldArt:tryPlace( -- 685
		"sh_stele_banner", -- 685
		"e3_entry_stele", -- 685
		cam:sx(ox + 235), -- 685
		cam:sy(0, LANE_DEPTH.upper + 14), -- 685
		cam:len(58), -- 685
		cam:len(66), -- 685
		{ -- 685
			layer = depthOrder(LANE_DEPTH.upper + 14, -1), -- 686
			opacity = 0.86 -- 686
		} -- 686
	) -- 686
	do -- 686
		local i = 0 -- 690
		while i < #p.enemies do -- 690
			do -- 690
				local en = p.enemies[i + 1] -- 691
				if en.kind ~= "target" then -- 691
					goto __continue77 -- 693
				end -- 693
				local tx = cam:sx(en.x) -- 695
				local ty = cam:sy(en.y, en.depth or 0) -- 696
				local swayK = self.gongSway[i] or 0 -- 697
				if swayK > 0.05 then -- 697
					local ringR = cam:len(18 + (1 - swayK) * 44) -- 699
					fgGlow:drawRing( -- 700
						Vec2( -- 700
							tx, -- 700
							ty + cam:len(32) -- 700
						), -- 700
						math.max(1, ringR - 1.5), -- 700
						ringR, -- 700
						Color(0, 0, 0, 0), -- 701
						1.4, -- 701
						toColor( -- 701
							PALETTE.amber, -- 701
							math.floor(190 * swayK + 0.5) -- 701
						) -- 701
					) -- 701
				end -- 701
			end -- 701
			::__continue77:: -- 701
			i = i + 1 -- 690
		end -- 690
	end -- 690
end -- 641
function EscortWorldRenderer.prototype.drawEscort4Setpieces(self, fgDraw, fgGlow, worldArt, p, cam, time, ox) -- 706
	local backDepth = LANE_DEPTH.upper + 16 -- 715
	local backY = cam:sy(0, backDepth) -- 716
	local backLayer = depthOrder(backDepth, -2) -- 717
	worldArt:tryPlace( -- 719
		"sh_stele_banner", -- 719
		"e4_stele_a", -- 719
		cam:sx(ox + 210), -- 719
		backY, -- 719
		cam:len(58), -- 719
		cam:len(66), -- 719
		{layer = backLayer, opacity = 0.9} -- 719
	) -- 719
	worldArt:tryPlace( -- 722
		"sh_stele_banner", -- 722
		"e4_stele_b", -- 722
		cam:sx(ox + 990), -- 722
		backY, -- 722
		cam:len(56), -- 722
		cam:len(64), -- 722
		{layer = backLayer, opacity = 0.88, facing = -1} -- 722
	) -- 722
	local pineXs = {310, 740, 1210} -- 726
	do -- 726
		local i = 0 -- 727
		while i < #pineXs do -- 727
			worldArt:tryPlace( -- 728
				"pine", -- 728
				"e4_cliff_pine_" .. tostring(i), -- 728
				cam:sx(ox + pineXs[i + 1]), -- 728
				backY - cam:len(4), -- 728
				cam:len(112), -- 728
				cam:len(98), -- 728
				{ -- 728
					layer = backLayer - 1, -- 729
					opacity = 0.72, -- 729
					facing = i % 2 == 0 and 1 or -1, -- 729
					color = Color(138, 152, 168, 255) -- 729
				} -- 729
			) -- 729
			i = i + 1 -- 727
		end -- 727
	end -- 727
	do -- 727
		local i = 0 -- 733
		while i < #p.enemies do -- 733
			do -- 733
				local en = p.enemies[i + 1] -- 734
				if not en.alive or en.kind ~= "gunner" then -- 734
					goto __continue84 -- 736
				end -- 736
				local gx = cam:sx(en.x - 10) -- 738
				local gy = cam:sy(en.y + en.h * 0.62, en.depth or 0) -- 739
				local ember = 0.72 + 0.28 * math.sin(time * 7.5 + i * 2.1) -- 740
				fgGlow:drawDot( -- 741
					Vec2(gx, gy), -- 741
					2.3, -- 741
					Color( -- 741
						255, -- 741
						134, -- 741
						62, -- 741
						math.floor(215 * ember + 0.5) -- 741
					) -- 741
				) -- 741
				fillRadialGlow( -- 742
					fgGlow, -- 742
					gx, -- 742
					gy, -- 742
					14, -- 742
					14, -- 742
					Color( -- 742
						242, -- 742
						108, -- 742
						46, -- 742
						math.floor(64 * ember + 0.5) -- 742
					), -- 742
					Color(242, 108, 46, 0), -- 742
					10 -- 742
				) -- 742
			end -- 742
			::__continue84:: -- 742
			i = i + 1 -- 733
		end -- 733
	end -- 733
	fgDraw:drawSegment( -- 745
		Vec2( -- 745
			cam:sx(ox + 500), -- 745
			backY + cam:len(4) -- 745
		), -- 745
		Vec2( -- 745
			cam:sx(ox + 900), -- 745
			backY + cam:len(4) -- 745
		), -- 745
		1, -- 745
		Color(110, 124, 142, 48) -- 745
	) -- 745
end -- 706
function EscortWorldRenderer.prototype.drawEscort5Setpieces(self, fgDraw, fgGlow, worldArt, _p, cam, time, ox) -- 748
	local backDepth = LANE_DEPTH.upper + 16 -- 757
	local backY = cam:sy(0, backDepth) -- 758
	local backLayer = depthOrder(backDepth, -2) -- 759
	worldArt:tryPlace( -- 761
		"sh_stele_banner", -- 761
		"e5_stele_a", -- 761
		cam:sx(ox + 215), -- 761
		backY, -- 761
		cam:len(62), -- 761
		cam:len(70), -- 761
		{layer = backLayer, opacity = 0.92} -- 761
	) -- 761
	worldArt:tryPlace( -- 764
		"pine", -- 764
		"e5_pine_a", -- 764
		cam:sx(ox + 640), -- 764
		backY - cam:len(4), -- 764
		cam:len(118), -- 764
		cam:len(102), -- 764
		{ -- 764
			layer = backLayer - 1, -- 765
			opacity = 0.78, -- 765
			color = Color(156, 168, 182, 255) -- 765
		} -- 765
	) -- 765
	local lx = cam:sx(ox + 1315) -- 768
	local poleTop = backY + cam:len(68) -- 769
	local flame = 0.88 + 0.12 * math.sin(time * 2.9) -- 770
	fgDraw:drawSegment( -- 771
		Vec2(lx, backY), -- 771
		Vec2(lx, poleTop), -- 771
		math.max( -- 771
			1.8, -- 771
			cam:len(2.4) -- 771
		), -- 771
		Color(76, 56, 40, 240) -- 771
	) -- 771
	fgDraw:drawSegment( -- 772
		Vec2(lx, poleTop), -- 772
		Vec2( -- 772
			lx - cam:len(15), -- 772
			poleTop -- 772
		), -- 772
		math.max( -- 772
			1.6, -- 772
			cam:len(2) -- 772
		), -- 772
		Color(76, 56, 40, 240) -- 772
	) -- 772
	worldArt:tryPlace( -- 773
		"prop_lantern", -- 773
		"e5_approach_lamp", -- 773
		lx - cam:len(15), -- 773
		poleTop - cam:len(14), -- 773
		cam:len(20), -- 773
		cam:len(24), -- 773
		{layer = backLayer + 2} -- 773
	) -- 773
	fillRadialGlow( -- 776
		fgGlow, -- 776
		lx - cam:len(15), -- 776
		poleTop - cam:len(14), -- 776
		cam:len(74), -- 776
		cam:len(62), -- 776
		Color( -- 777
			255, -- 777
			206, -- 777
			128, -- 777
			math.floor(92 * flame + 0.5) -- 777
		), -- 777
		Color(255, 182, 88, 0), -- 777
		16 -- 777
	) -- 777
end -- 748
return ____exports -- 748