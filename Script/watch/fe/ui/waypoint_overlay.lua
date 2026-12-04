-- [ts]: waypoint_overlay.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 12
local Color = ____Dora.Color -- 12
local Rect = ____Dora.Rect -- 12
local Vec2 = ____Dora.Vec2 -- 12
local ____objective_guide = require("Script.watch.fe.objective_guide") -- 15
local formatStepsDistance = ____objective_guide.formatStepsDistance -- 18
local ____theme = require("Script.watch.fe.theme") -- 20
local PALETTE = ____theme.PALETTE -- 21
local drawBlossomDot = ____theme.drawBlossomDot -- 23
local drawDiamond = ____theme.drawDiamond -- 24
local drawSilkVeil = ____theme.drawSilkVeil -- 25
local fillRadialGlow = ____theme.fillRadialGlow -- 26
local toColor = ____theme.toColor -- 27
local visualTextWidth = ____theme.visualTextWidth -- 28
local ____target_types = require("Script.watch.target_types") -- 32
local ZERO_SAFE_INSETS = ____target_types.ZERO_SAFE_INSETS -- 32
local function categoryColor(cat, urgent) -- 46
	if urgent or cat == "defend" then -- 46
		return PALETTE.rouge -- 47
	end -- 47
	if cat == "combat" then -- 47
		return PALETTE.crimsonCore -- 48
	end -- 48
	if cat == "interact" then -- 48
		return PALETTE.amberCore -- 49
	end -- 49
	if cat == "throw" then -- 49
		return PALETTE.amber -- 50
	end -- 50
	if cat == "companion" then -- 50
		return PALETTE.emerald -- 51
	end -- 51
	return PALETTE.cyanCore -- 52
end -- 46
local function categoryCoreColor(cat, urgent) -- 55
	if urgent or cat == "defend" or cat == "combat" then -- 55
		return PALETTE.crimsonCore -- 56
	end -- 56
	if cat == "interact" or cat == "throw" then -- 56
		return PALETTE.amberCore -- 57
	end -- 57
	if cat == "companion" then -- 57
		return PALETTE.emerald -- 58
	end -- 58
	return PALETTE.moonPale -- 59
end -- 55
local function depthHintText(dir, inputMode) -- 62
	if inputMode == "kbm" then -- 62
		return dir == "deeper" and "按 W 往里道" or "按 S 往近道" -- 64
	end -- 64
	if inputMode == "gamepad" then -- 64
		return dir == "deeper" and "摇杆上推 · 里道" or "摇杆下推 · 近道" -- 67
	end -- 67
	return dir == "deeper" and "摇杆上推 · 里道" or "摇杆下推 · 近道" -- 69
end -- 62
____exports.WaypointOverlay = __TS__Class() -- 72
local WaypointOverlay = ____exports.WaypointOverlay -- 72
WaypointOverlay.name = "WaypointOverlay" -- 72
function WaypointOverlay.prototype.____constructor(self) -- 72
	self.time = 0 -- 73
	self.debugItems = {} -- 74
end -- 72
function WaypointOverlay.prototype.reset(self) -- 76
	self.time = 0 -- 77
	self.debugItems = {} -- 78
end -- 76
function WaypointOverlay.prototype.getDebugWaypoints(self) -- 81
	return self.debugItems -- 82
end -- 81
function WaypointOverlay.prototype.draw(self, dt, uiDraw, uiInkDraw, uiArt, uiGlow, texts, p, cam, waypoints, uiW, uiH, uiScale, inputMode, safe, touchLandscape, worldPromptActive, alpha) -- 85
	if safe == nil then -- 85
		safe = ZERO_SAFE_INSETS -- 99
	end -- 99
	if touchLandscape == nil then -- 99
		touchLandscape = false -- 100
	end -- 100
	if worldPromptActive == nil then -- 100
		worldPromptActive = false -- 101
	end -- 101
	if alpha == nil then -- 101
		alpha = 1 -- 102
	end -- 102
	if not p.paused and dt > 0 then -- 102
		self.time = self.time + math.min(0.05, dt) -- 105
	end -- 105
	self.debugItems = {} -- 107
	if #waypoints == 0 or alpha <= 0.02 then -- 107
		return -- 109
	end -- 109
	local safeMinX = 52 + safe.left -- 112
	local safeMaxX = math.max(safeMinX + 40, uiW - 52 - safe.right) -- 113
	local safeMinY = (touchLandscape and 142 or 102) + safe.bottom -- 114
	local safeMaxY = math.max(safeMinY + 40, uiH - 122 - safe.top) -- 115
	local cx = (safeMinX + safeMaxX) * 0.5 -- 116
	local cy = (safeMinY + safeMaxY) * 0.5 -- 117
	local offscreenPrimaryShown = false -- 119
	local offscreenUrgentShown = false -- 120
	local i = 0 -- 122
	do -- 122
		i = 0 -- 123
		while i < #waypoints do -- 123
			do -- 123
				local wp = waypoints[i + 1] -- 124
				local urgent = wp.urgent == true -- 125
				local proj = cam:worldToScreenEx(wp.worldX, wp.worldY, wp.depth) -- 126
				local sx = proj.x / uiScale -- 127
				local sy = proj.y / uiScale -- 128
				local insideView = proj.inFront and sx >= safeMinX and sx <= safeMaxX and sy >= safeMinY and sy <= safeMaxY -- 129
				local dxW = wp.worldX - p.player.x -- 133
				local dyW = wp.worldY - (p.player.y + p.player.h * 0.5) -- 134
				local dzW = p.room.depth ~= nil and wp.depth - p.player.depth or 0 -- 135
				local distWorld = math.sqrt(dxW * dxW + dyW * dyW * 0.4 + dzW * dzW) -- 136
				local distText = formatStepsDistance(distWorld) -- 137
				if not insideView then -- 137
					if not wp.primary and not urgent then -- 137
						goto __continue22 -- 142
					end -- 142
					if urgent then -- 142
						if offscreenUrgentShown and offscreenPrimaryShown then -- 142
							goto __continue22 -- 145
						end -- 145
						offscreenUrgentShown = true -- 146
					else -- 146
						if offscreenPrimaryShown then -- 146
							goto __continue22 -- 148
						end -- 148
						offscreenPrimaryShown = true -- 149
					end -- 149
					local dirX = proj.inFront and sx - cx or proj.dirX -- 151
					local dirY = proj.inFront and sy - cy or proj.dirY -- 152
					local edge = self:intersectSafeRect( -- 153
						cx, -- 153
						cy, -- 153
						dirX, -- 153
						dirY, -- 153
						safeMinX, -- 153
						safeMaxX, -- 153
						safeMinY, -- 153
						safeMaxY -- 153
					) -- 153
					self:drawOffscreenBeacon( -- 154
						uiDraw, -- 155
						uiInkDraw, -- 155
						uiArt, -- 155
						uiGlow, -- 155
						texts, -- 155
						wp, -- 156
						edge.x, -- 156
						edge.y, -- 156
						edge.angle, -- 156
						cx, -- 157
						cy, -- 157
						distText, -- 157
						alpha, -- 157
						i -- 157
					) -- 157
					local ____self_debugItems_0 = self.debugItems -- 157
					____self_debugItems_0[#____self_debugItems_0 + 1] = { -- 159
						id = wp.id, -- 160
						label = wp.label, -- 161
						category = wp.category, -- 162
						offscreen = true, -- 163
						screenX = edge.x, -- 164
						screenY = edge.y, -- 165
						angleRad = edge.angle, -- 166
						distanceText = distText, -- 167
						depthHint = "" -- 168
					} -- 168
					goto __continue22 -- 170
				end -- 170
				if wp.groundRingRadius ~= nil and wp.groundRingRadius > 0 then -- 170
					self:drawGroundRing( -- 175
						uiInkDraw, -- 175
						uiGlow, -- 175
						cam, -- 175
						wp, -- 175
						uiScale, -- 175
						alpha -- 175
					) -- 175
				end -- 175
				local depthHint = "" -- 179
				local depthTol = wp.depthAlignTolerance or 24 -- 180
				if p.room.depth ~= nil and depthTol > 0 and math.abs(dxW) <= 130 and math.abs(dzW) > depthTol then -- 180
					depthHint = dzW > 0 and "deeper" or "nearer" -- 182
				end -- 182
				local yieldR = wp.promptYieldRadius or 72 -- 185
				local yieldToPrompt = worldPromptActive and yieldR > 0 and math.abs(dxW) <= yieldR and depthHint == "" -- 186
				self:drawInViewBeacon( -- 187
					uiDraw, -- 188
					uiInkDraw, -- 188
					uiArt, -- 188
					uiGlow, -- 188
					texts, -- 188
					wp, -- 189
					sx, -- 189
					sy, -- 189
					uiW, -- 189
					uiH, -- 189
					safe, -- 189
					depthHint, -- 190
					inputMode, -- 190
					yieldToPrompt, -- 190
					alpha, -- 190
					i -- 190
				) -- 190
				local ____self_debugItems_1 = self.debugItems -- 190
				____self_debugItems_1[#____self_debugItems_1 + 1] = { -- 192
					id = wp.id, -- 193
					label = wp.label, -- 194
					category = wp.category, -- 195
					offscreen = false, -- 196
					screenX = sx, -- 197
					screenY = sy, -- 198
					angleRad = 0, -- 199
					distanceText = distText, -- 200
					depthHint = depthHint -- 201
				} -- 201
			end -- 201
			::__continue22:: -- 201
			i = i + 1 -- 123
		end -- 123
	end -- 123
end -- 85
function WaypointOverlay.prototype.intersectSafeRect(self, cx, cy, rawDx, rawDy, minX, maxX, minY, maxY) -- 206
	local dx = rawDx -- 212
	local dy = rawDy -- 213
	local len = math.sqrt(dx * dx + dy * dy) -- 214
	if len < 0.0001 then -- 214
		dx = 1 -- 216
		dy = 0 -- 217
	else -- 217
		dx = dx / len -- 219
		dy = dy / len -- 220
	end -- 220
	local tMin = 1000000000 -- 222
	if dx > 0.0001 then -- 222
		local t = (maxX - cx) / dx -- 224
		if t > 0 and t < tMin then -- 224
			tMin = t -- 225
		end -- 225
	elseif dx < -0.0001 then -- 225
		local t = (minX - cx) / dx -- 227
		if t > 0 and t < tMin then -- 227
			tMin = t -- 228
		end -- 228
	end -- 228
	if dy > 0.0001 then -- 228
		local t = (maxY - cy) / dy -- 231
		if t > 0 and t < tMin then -- 231
			tMin = t -- 232
		end -- 232
	elseif dy < -0.0001 then -- 232
		local t = (minY - cy) / dy -- 234
		if t > 0 and t < tMin then -- 234
			tMin = t -- 235
		end -- 235
	end -- 235
	if tMin >= 100000000 then -- 235
		tMin = 0 -- 237
	end -- 237
	local ex = math.max( -- 238
		minX, -- 238
		math.min(maxX, cx + dx * tMin) -- 238
	) -- 238
	local ey = math.max( -- 239
		minY, -- 239
		math.min(maxY, cy + dy * tMin) -- 239
	) -- 239
	return { -- 240
		x = ex, -- 240
		y = ey, -- 240
		angle = math.atan(dy, dx) -- 240
	} -- 240
end -- 206
function WaypointOverlay.prototype.drawGroundRing(self, uiInkDraw, uiGlow, cam, wp, uiScale, alpha) -- 243
	local radius = wp.groundRingRadius or 30 -- 251
	local gy = wp.groundY or 0 -- 252
	local center = cam:worldToScreenEx(wp.worldX, gy + 2, wp.depth) -- 253
	if not center.inFront then -- 253
		return -- 254
	end -- 254
	local edgeX = cam:worldToScreenEx(wp.worldX + radius, gy + 2, wp.depth) -- 255
	local cx = center.x / uiScale -- 256
	local cy = center.y / uiScale -- 257
	local rx = math.max( -- 258
		14, -- 258
		math.min( -- 258
			96, -- 258
			math.abs(edgeX.x - center.x) / uiScale -- 258
		) -- 258
	) -- 258
	local ry = math.max(6, rx * 0.34) -- 259
	local urgent = wp.urgent == true -- 261
	local pulse = 0.72 + 0.28 * math.sin(self.time * (urgent and 6.4 or 3.2)) -- 262
	local col = categoryColor(wp.category, urgent) -- 263
	fillRadialGlow( -- 265
		uiGlow, -- 266
		cx, -- 266
		cy, -- 266
		rx * 1.18, -- 266
		ry * 1.25, -- 266
		toColor(col, 46 * pulse * alpha), -- 267
		Color(col.r, col.g, col.b, 0), -- 268
		16 -- 269
	) -- 269
	local segs = 20 -- 272
	local step = math.pi * 2 / segs -- 273
	local isDashed = wp.category == "throw" -- 274
	local k = 0 -- 275
	do -- 275
		k = 0 -- 276
		while k < segs do -- 276
			do -- 276
				if isDashed and k % 2 == 1 then -- 276
					goto __continue46 -- 277
				end -- 277
				local a0 = k * step -- 278
				local a1 = (k + 1) * step -- 279
				uiInkDraw:drawSegment( -- 280
					Vec2( -- 281
						cx + math.cos(a0) * rx, -- 281
						cy + math.sin(a0) * ry -- 281
					), -- 281
					Vec2( -- 282
						cx + math.cos(a1) * rx, -- 282
						cy + math.sin(a1) * ry -- 282
					), -- 282
					urgent and 1.8 or 1.3, -- 283
					toColor(col, (145 + 65 * pulse) * alpha) -- 284
				) -- 284
			end -- 284
			::__continue46:: -- 284
			k = k + 1 -- 276
		end -- 276
	end -- 276
	local wave = self.time * (urgent and 1.15 or 0.65) % 1 -- 288
	local wrx = rx * (0.95 + wave * 0.42) -- 289
	local wry = ry * (0.95 + wave * 0.42) -- 290
	local wAlpha = (1 - wave) * 0.55 * alpha -- 291
	if wAlpha > 0.04 then -- 291
		do -- 291
			k = 0 -- 293
			while k < segs do -- 293
				local a0 = k * step -- 294
				local a1 = (k + 1) * step -- 295
				uiInkDraw:drawSegment( -- 296
					Vec2( -- 297
						cx + math.cos(a0) * wrx, -- 297
						cy + math.sin(a0) * wry -- 297
					), -- 297
					Vec2( -- 298
						cx + math.cos(a1) * wrx, -- 298
						cy + math.sin(a1) * wry -- 298
					), -- 298
					1, -- 299
					toColor(col, 165 * wAlpha) -- 300
				) -- 300
				k = k + 2 -- 293
			end -- 293
		end -- 293
	end -- 293
end -- 243
function WaypointOverlay.prototype.drawInViewBeacon(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, wp, sx, sy, uiW, uiH, safe, depthHint, inputMode, yieldToPrompt, alpha, slotIdx) -- 306
	local urgent = wp.urgent == true -- 324
	local speed = urgent and 6.2 or 3.2 -- 325
	local pulse = 0.72 + 0.28 * math.sin(self.time * speed + slotIdx * 0.9) -- 326
	local bob = math.sin(self.time * (urgent and 5.2 or 2.8) + slotIdx) * (wp.primary and 3.5 or 2.2) -- 327
	local col = categoryColor(wp.category, urgent) -- 328
	local coreCol = categoryCoreColor(wp.category, urgent) -- 329
	local a = ((wp.primary or urgent) and 1 or 0.78) * alpha -- 330
	if yieldToPrompt then -- 330
		fillRadialGlow( -- 334
			uiGlow, -- 334
			sx, -- 334
			sy, -- 334
			14, -- 334
			14, -- 334
			toColor(col, 72 * pulse * a), -- 334
			Color(col.r, col.g, col.b, 0), -- 334
			10 -- 334
		) -- 334
		drawDiamond( -- 335
			uiInkDraw, -- 335
			sx, -- 335
			sy, -- 335
			5.5, -- 335
			5.5, -- 335
			toColor(coreCol, 220 * a), -- 335
			1, -- 335
			toColor(col, 235 * a) -- 335
		) -- 335
		return -- 336
	end -- 336
	local beaconY = math.min(uiH - 96 - safe.top, sy + 18 + bob) -- 339
	local scale = (wp.primary or urgent) and 1 or 0.8 -- 340
	uiInkDraw:drawSegment( -- 343
		Vec2(sx, sy + 2), -- 343
		Vec2(sx, beaconY - 10 * scale), -- 343
		0.9, -- 343
		toColor(col, 150 * a) -- 343
	) -- 343
	drawBlossomDot( -- 344
		uiInkDraw, -- 344
		uiArt, -- 344
		"wp_tip_" .. tostring(slotIdx), -- 344
		sx, -- 344
		sy + 1, -- 344
		6 * scale, -- 344
		col, -- 344
		0.85 * a, -- 344
		4 -- 344
	) -- 344
	fillRadialGlow( -- 347
		uiGlow, -- 348
		sx, -- 348
		beaconY, -- 348
		20 * scale, -- 348
		20 * scale, -- 348
		toColor(col, (urgent and 95 or 64) * pulse * a), -- 349
		Color(col.r, col.g, col.b, 0), -- 350
		12 -- 351
	) -- 351
	if wp.category == "combat" then -- 351
		local r = 8.5 * scale -- 356
		uiInkDraw:drawPolygon( -- 357
			{ -- 358
				Vec2(sx - r, beaconY + r * 0.7), -- 358
				Vec2(sx + r, beaconY + r * 0.7), -- 358
				Vec2(sx, beaconY - r * 0.95) -- 358
			}, -- 358
			Color( -- 359
				18, -- 359
				12, -- 359
				16, -- 359
				math.floor(210 * a + 0.5) -- 359
			), -- 359
			1.35, -- 360
			toColor(col, 235 * a) -- 361
		) -- 361
		uiInkDraw:drawPolygon( -- 363
			{ -- 364
				Vec2(sx - r * 0.45, beaconY + r * 0.42), -- 364
				Vec2(sx + r * 0.45, beaconY + r * 0.42), -- 364
				Vec2(sx, beaconY - r * 0.35) -- 364
			}, -- 364
			toColor(coreCol, 235 * a) -- 365
		) -- 365
	else -- 365
		local outerR = (10.5 + (urgent and 1.8 * pulse or 0.8 * pulse)) * scale -- 368
		local innerR = 4.6 * scale -- 369
		drawDiamond( -- 370
			uiInkDraw, -- 370
			sx, -- 370
			beaconY, -- 370
			outerR, -- 370
			outerR, -- 370
			Color( -- 370
				14, -- 370
				18, -- 370
				26, -- 370
				math.floor(205 * a + 0.5) -- 370
			), -- 370
			urgent and 1.5 or 1.2, -- 370
			toColor(col, 235 * a) -- 370
		) -- 370
		drawDiamond( -- 371
			uiInkDraw, -- 371
			sx, -- 371
			beaconY, -- 371
			innerR, -- 371
			innerR, -- 371
			toColor(coreCol, 240 * a) -- 371
		) -- 371
		if wp.primary or urgent then -- 371
			local haloR = outerR + 3.5 + (1 - pulse) * 3 -- 373
			drawDiamond( -- 374
				uiInkDraw, -- 374
				sx, -- 374
				beaconY, -- 374
				haloR, -- 374
				haloR, -- 374
				Color(0, 0, 0, 0), -- 374
				0.75, -- 374
				toColor(col, 110 * pulse * a) -- 374
			) -- 374
		end -- 374
	end -- 374
	if wp.label ~= "" and (wp.primary or urgent or wp.category ~= "combat") then -- 374
		local tw = visualTextWidth(wp.label, 14) -- 380
		local pillW = math.max(54, tw + 22) -- 381
		local lx = math.max( -- 382
			safe.left + pillW * 0.5 + 12, -- 382
			math.min(uiW - safe.right - pillW * 0.5 - 12, sx) -- 382
		) -- 382
		local ly = math.min(uiH - 76 - safe.top, beaconY + 21 * scale) -- 383
		drawSilkVeil( -- 384
			uiDraw, -- 384
			uiArt, -- 384
			"wp_lbl_" .. tostring(slotIdx), -- 384
			lx, -- 384
			ly, -- 384
			pillW + 18, -- 384
			22, -- 384
			urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 384
			0.78 * a, -- 384
			1 -- 384
		) -- 384
		uiInkDraw:drawSegment( -- 385
			Vec2(lx - pillW * 0.42, ly - 9), -- 385
			Vec2(lx + pillW * 0.42, ly - 9), -- 385
			0.7, -- 385
			toColor(col, 115 * a) -- 385
		) -- 385
		texts:put( -- 386
			"xs", -- 386
			wp.label, -- 386
			lx, -- 386
			ly, -- 386
			toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 386
			0.5, -- 386
			0.5, -- 386
			"Center", -- 386
			0.5, -- 386
			0.96 * a, -- 386
			0.08 -- 386
		) -- 386
	end -- 386
	if depthHint ~= "" then -- 386
		local hint = depthHintText(depthHint, inputMode) -- 391
		local hw = visualTextWidth(hint, 14) -- 392
		local pillW = hw + 34 -- 393
		local hx = math.max( -- 394
			safe.left + pillW * 0.5 + 12, -- 394
			math.min(uiW - safe.right - pillW * 0.5 - 12, sx) -- 394
		) -- 394
		local hy = math.max(safe.bottom + 84, beaconY - 26) -- 395
		uiDraw:drawRect( -- 396
			Rect(hx - pillW * 0.5, hy - 11, pillW, 22), -- 396
			Color( -- 396
				14, -- 396
				18, -- 396
				26, -- 396
				math.floor(226 * a + 0.5) -- 396
			), -- 396
			1, -- 396
			toColor(PALETTE.amberCore, 210 * a) -- 396
		) -- 396
		local ax = hx - pillW * 0.5 + 12 -- 398
		if depthHint == "deeper" then -- 398
			uiInkDraw:drawPolygon( -- 400
				{ -- 400
					Vec2(ax, hy + 5), -- 400
					Vec2(ax - 5, hy - 4), -- 400
					Vec2(ax + 5, hy - 4) -- 400
				}, -- 400
				toColor(PALETTE.amberCore, 240 * a) -- 400
			) -- 400
		else -- 400
			uiInkDraw:drawPolygon( -- 402
				{ -- 402
					Vec2(ax, hy - 5), -- 402
					Vec2(ax - 5, hy + 4), -- 402
					Vec2(ax + 5, hy + 4) -- 402
				}, -- 402
				toColor(PALETTE.amberCore, 240 * a) -- 402
			) -- 402
		end -- 402
		texts:put( -- 404
			"xs", -- 404
			hint, -- 404
			ax + 10, -- 404
			hy, -- 404
			toColor(PALETTE.amberCore), -- 404
			0, -- 404
			0.5, -- 404
			"Left", -- 404
			0.4, -- 404
			0.98 * a, -- 404
			0.08 -- 404
		) -- 404
	end -- 404
end -- 306
function WaypointOverlay.prototype.drawOffscreenBeacon(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, wp, ex, ey, angle, cx, cy, distText, alpha, slotIdx) -- 408
	local urgent = wp.urgent == true -- 424
	local pulse = 0.7 + 0.3 * math.sin(self.time * (urgent and 6.8 or 3.6) + slotIdx) -- 425
	local col = categoryColor(wp.category, urgent) -- 426
	local coreCol = categoryCoreColor(wp.category, urgent) -- 427
	local cosA = math.cos(angle) -- 428
	local sinA = math.sin(angle) -- 429
	local perpX = -sinA -- 430
	local perpY = cosA -- 431
	fillRadialGlow( -- 434
		uiGlow, -- 435
		ex, -- 435
		ey, -- 435
		26, -- 435
		26, -- 435
		toColor(col, (urgent and 105 or 72) * pulse * alpha), -- 436
		Color(col.r, col.g, col.b, 0), -- 437
		14 -- 438
	) -- 438
	drawDiamond( -- 440
		uiDraw, -- 440
		ex, -- 440
		ey, -- 440
		16, -- 440
		16, -- 440
		Color( -- 440
			13, -- 440
			17, -- 440
			25, -- 440
			math.floor(228 * alpha + 0.5) -- 440
		), -- 440
		1.4, -- 440
		toColor(col, 238 * alpha) -- 440
	) -- 440
	drawDiamond( -- 441
		uiInkDraw, -- 441
		ex, -- 441
		ey, -- 441
		11.5, -- 441
		11.5, -- 441
		Color(0, 0, 0, 0), -- 441
		0.75, -- 441
		toColor(col, 130 * alpha) -- 441
	) -- 441
	drawDiamond( -- 442
		uiInkDraw, -- 442
		ex, -- 442
		ey, -- 442
		4.5, -- 442
		4.5, -- 442
		toColor(coreCol, 245 * alpha) -- 442
	) -- 442
	local tipShift = 20 + math.sin(self.time * (urgent and 7.5 or 4.2)) * 3.2 -- 445
	local tipX = ex + cosA * (tipShift + 8) -- 446
	local tipY = ey + sinA * (tipShift + 8) -- 447
	local baseX = ex + cosA * (tipShift - 2) -- 448
	local baseY = ey + sinA * (tipShift - 2) -- 449
	local notchX = ex + cosA * (tipShift + 1.5) -- 450
	local notchY = ey + sinA * (tipShift + 1.5) -- 451
	local wingL = Vec2(baseX + perpX * 8.5, baseY + perpY * 8.5) -- 452
	local wingR = Vec2(baseX - perpX * 8.5, baseY - perpY * 8.5) -- 453
	uiInkDraw:drawPolygon( -- 454
		{ -- 455
			Vec2(tipX, tipY), -- 455
			wingL, -- 455
			Vec2(notchX, notchY), -- 455
			wingR -- 455
		}, -- 455
		toColor(col, 242 * alpha), -- 456
		0.8, -- 457
		toColor(coreCol, 210 * alpha) -- 458
	) -- 458
	local toCenterX = cx - ex -- 462
	local toCenterY = cy - ey -- 463
	local horizontalEdge = math.abs(toCenterX) >= math.abs(toCenterY) * 0.75 -- 464
	local line1W = visualTextWidth(wp.label, 14) -- 465
	local line2W = visualTextWidth(distText, 13) -- 466
	local boxW = math.max( -- 467
		66, -- 467
		math.max(line1W, line2W) + 20 -- 467
	) -- 467
	local boxH = 38 -- 468
	local lx = ex -- 470
	local ly = ey -- 471
	if horizontalEdge then -- 471
		local signX = toCenterX >= 0 and 1 or -1 -- 473
		lx = ex + signX * (22 + boxW * 0.5) -- 474
		ly = ey -- 475
	else -- 475
		local signY = toCenterY >= 0 and 1 or -1 -- 477
		lx = ex -- 478
		ly = ey + signY * (24 + boxH * 0.5) -- 479
	end -- 479
	drawSilkVeil( -- 482
		uiDraw, -- 482
		uiArt, -- 482
		"wp_off_bg_" .. tostring(slotIdx), -- 482
		lx, -- 482
		ly, -- 482
		boxW + 16, -- 482
		boxH, -- 482
		urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 482
		0.84 * alpha, -- 482
		1 -- 482
	) -- 482
	uiInkDraw:drawRect( -- 483
		Rect(lx - boxW * 0.5, ly - boxH * 0.5, boxW, boxH), -- 483
		Color(0, 0, 0, 0), -- 483
		0.75, -- 483
		toColor(col, 145 * alpha) -- 483
	) -- 483
	texts:put( -- 484
		"xs", -- 484
		wp.label, -- 484
		lx, -- 484
		ly + 8, -- 484
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 484
		0.5, -- 484
		0.5, -- 484
		"Center", -- 484
		0.4, -- 484
		0.98 * alpha, -- 484
		0.08 -- 484
	) -- 484
	texts:put( -- 485
		"xs", -- 485
		distText, -- 485
		lx, -- 485
		ly - 9, -- 485
		toColor(urgent and PALETTE.amberCore or col), -- 485
		0.5, -- 485
		0.5, -- 485
		"Center", -- 485
		0.3, -- 485
		0.9 * alpha, -- 485
		0.08 -- 485
	) -- 485
end -- 408
return ____exports -- 408