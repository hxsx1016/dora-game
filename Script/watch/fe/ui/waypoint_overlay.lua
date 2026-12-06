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
function WaypointOverlay.prototype.draw(self, dt, uiDraw, uiInkDraw, uiArt, uiGlow, texts, p, cam, waypoints, uiW, uiH, uiScale, inputMode, safe, touchLandscape, worldPromptActive, alpha, worldPromptUiPos) -- 85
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
		self.time = self.time + math.min(0.05, dt) -- 106
	end -- 106
	self.debugItems = {} -- 108
	if #waypoints == 0 or alpha <= 0.02 then -- 108
		return -- 110
	end -- 110
	local safeMinX = 52 + safe.left -- 113
	local safeMaxX = math.max(safeMinX + 40, uiW - 52 - safe.right) -- 114
	local safeMinY = (touchLandscape and 142 or 102) + safe.bottom -- 115
	local safeMaxY = math.max(safeMinY + 40, uiH - 122 - safe.top) -- 116
	local cx = (safeMinX + safeMaxX) * 0.5 -- 117
	local cy = (safeMinY + safeMaxY) * 0.5 -- 118
	local offscreenPrimaryShown = false -- 120
	local offscreenUrgentShown = false -- 121
	local i = 0 -- 123
	do -- 123
		i = 0 -- 124
		while i < #waypoints do -- 124
			do -- 124
				local wp = waypoints[i + 1] -- 125
				local urgent = wp.urgent == true -- 126
				local proj = cam:worldToScreenEx(wp.worldX, wp.worldY, wp.depth) -- 127
				local sx = proj.x / uiScale -- 128
				local sy = proj.y / uiScale -- 129
				local insideView = proj.inFront and sx >= safeMinX and sx <= safeMaxX and sy >= safeMinY and sy <= safeMaxY -- 130
				local dxW = wp.worldX - p.player.x -- 134
				local dyW = wp.worldY - (p.player.y + p.player.h * 0.5) -- 135
				local dzW = p.room.depth ~= nil and wp.depth - p.player.depth or 0 -- 136
				local distWorld = math.sqrt(dxW * dxW + dyW * dyW * 0.4 + dzW * dzW) -- 137
				local distText = formatStepsDistance(distWorld) -- 138
				if not insideView then -- 138
					if not wp.primary and not urgent then -- 138
						goto __continue22 -- 143
					end -- 143
					if urgent then -- 143
						if offscreenUrgentShown and offscreenPrimaryShown then -- 143
							goto __continue22 -- 146
						end -- 146
						offscreenUrgentShown = true -- 147
					else -- 147
						if offscreenPrimaryShown then -- 147
							goto __continue22 -- 149
						end -- 149
						offscreenPrimaryShown = true -- 150
					end -- 150
					local dirX = proj.inFront and sx - cx or proj.dirX -- 152
					local dirY = proj.inFront and sy - cy or proj.dirY -- 153
					local edge = self:intersectSafeRect( -- 154
						cx, -- 154
						cy, -- 154
						dirX, -- 154
						dirY, -- 154
						safeMinX, -- 154
						safeMaxX, -- 154
						safeMinY, -- 154
						safeMaxY -- 154
					) -- 154
					self:drawOffscreenBeacon( -- 155
						uiDraw, -- 156
						uiInkDraw, -- 156
						uiArt, -- 156
						uiGlow, -- 156
						texts, -- 156
						wp, -- 157
						edge.x, -- 157
						edge.y, -- 157
						edge.angle, -- 157
						cx, -- 158
						cy, -- 158
						distText, -- 158
						alpha, -- 158
						i -- 158
					) -- 158
					local ____self_debugItems_0 = self.debugItems -- 158
					____self_debugItems_0[#____self_debugItems_0 + 1] = { -- 160
						id = wp.id, -- 161
						label = wp.label, -- 162
						category = wp.category, -- 163
						offscreen = true, -- 164
						screenX = edge.x, -- 165
						screenY = edge.y, -- 166
						angleRad = edge.angle, -- 167
						distanceText = distText, -- 168
						depthHint = "" -- 169
					} -- 169
					goto __continue22 -- 171
				end -- 171
				if wp.groundRingRadius ~= nil and wp.groundRingRadius > 0 then -- 171
					self:drawGroundRing( -- 176
						uiInkDraw, -- 176
						uiGlow, -- 176
						cam, -- 176
						wp, -- 176
						uiScale, -- 176
						alpha -- 176
					) -- 176
				end -- 176
				local depthHint = "" -- 180
				local depthTol = wp.depthAlignTolerance or 24 -- 181
				if p.room.depth ~= nil and depthTol > 0 and math.abs(dxW) <= 130 and math.abs(dzW) > depthTol then -- 181
					depthHint = dzW > 0 and "deeper" or "nearer" -- 183
				end -- 183
				local yieldR = wp.promptYieldRadius or 72 -- 186
				local ____temp_1 -- 187
				if worldPromptUiPos ~= nil then -- 187
					____temp_1 = math.abs(sx - worldPromptUiPos.x) <= 96 and math.abs(sy - worldPromptUiPos.y) <= 58 -- 188
				else -- 188
					____temp_1 = worldPromptActive and math.abs(dxW) <= yieldR -- 189
				end -- 189
				local overlapsPrompt = ____temp_1 -- 187
				local yieldToPrompt = worldPromptActive and yieldR > 0 and overlapsPrompt and depthHint == "" -- 190
				self:drawInViewBeacon( -- 191
					uiDraw, -- 192
					uiInkDraw, -- 192
					uiArt, -- 192
					uiGlow, -- 192
					texts, -- 192
					wp, -- 193
					sx, -- 193
					sy, -- 193
					uiW, -- 193
					uiH, -- 193
					safe, -- 193
					depthHint, -- 194
					inputMode, -- 194
					yieldToPrompt, -- 194
					alpha, -- 194
					i -- 194
				) -- 194
				local ____self_debugItems_2 = self.debugItems -- 194
				____self_debugItems_2[#____self_debugItems_2 + 1] = { -- 196
					id = wp.id, -- 197
					label = wp.label, -- 198
					category = wp.category, -- 199
					offscreen = false, -- 200
					screenX = sx, -- 201
					screenY = sy, -- 202
					angleRad = 0, -- 203
					distanceText = distText, -- 204
					depthHint = depthHint -- 205
				} -- 205
			end -- 205
			::__continue22:: -- 205
			i = i + 1 -- 124
		end -- 124
	end -- 124
end -- 85
function WaypointOverlay.prototype.intersectSafeRect(self, cx, cy, rawDx, rawDy, minX, maxX, minY, maxY) -- 210
	local dx = rawDx -- 216
	local dy = rawDy -- 217
	local len = math.sqrt(dx * dx + dy * dy) -- 218
	if len < 0.0001 then -- 218
		dx = 1 -- 220
		dy = 0 -- 221
	else -- 221
		dx = dx / len -- 223
		dy = dy / len -- 224
	end -- 224
	local tMin = 1000000000 -- 226
	if dx > 0.0001 then -- 226
		local t = (maxX - cx) / dx -- 228
		if t > 0 and t < tMin then -- 228
			tMin = t -- 229
		end -- 229
	elseif dx < -0.0001 then -- 229
		local t = (minX - cx) / dx -- 231
		if t > 0 and t < tMin then -- 231
			tMin = t -- 232
		end -- 232
	end -- 232
	if dy > 0.0001 then -- 232
		local t = (maxY - cy) / dy -- 235
		if t > 0 and t < tMin then -- 235
			tMin = t -- 236
		end -- 236
	elseif dy < -0.0001 then -- 236
		local t = (minY - cy) / dy -- 238
		if t > 0 and t < tMin then -- 238
			tMin = t -- 239
		end -- 239
	end -- 239
	if tMin >= 100000000 then -- 239
		tMin = 0 -- 241
	end -- 241
	local ex = math.max( -- 242
		minX, -- 242
		math.min(maxX, cx + dx * tMin) -- 242
	) -- 242
	local ey = math.max( -- 243
		minY, -- 243
		math.min(maxY, cy + dy * tMin) -- 243
	) -- 243
	return { -- 244
		x = ex, -- 244
		y = ey, -- 244
		angle = math.atan(dy, dx) -- 244
	} -- 244
end -- 210
function WaypointOverlay.prototype.drawGroundRing(self, uiInkDraw, uiGlow, cam, wp, uiScale, alpha) -- 247
	local radius = wp.groundRingRadius or 30 -- 255
	local gy = wp.groundY or 0 -- 256
	local center = cam:worldToScreenEx(wp.worldX, gy + 2, wp.depth) -- 257
	if not center.inFront then -- 257
		return -- 258
	end -- 258
	local edgeX = cam:worldToScreenEx(wp.worldX + radius, gy + 2, wp.depth) -- 259
	local cx = center.x / uiScale -- 260
	local cy = center.y / uiScale -- 261
	local rx = math.max( -- 262
		14, -- 262
		math.min( -- 262
			96, -- 262
			math.abs(edgeX.x - center.x) / uiScale -- 262
		) -- 262
	) -- 262
	local ry = math.max(6, rx * 0.34) -- 263
	local urgent = wp.urgent == true -- 265
	local pulse = 0.72 + 0.28 * math.sin(self.time * (urgent and 6.4 or 3.2)) -- 266
	local col = categoryColor(wp.category, urgent) -- 267
	fillRadialGlow( -- 269
		uiGlow, -- 270
		cx, -- 270
		cy, -- 270
		rx * 1.18, -- 270
		ry * 1.25, -- 270
		toColor(col, 46 * pulse * alpha), -- 271
		Color(col.r, col.g, col.b, 0), -- 272
		16 -- 273
	) -- 273
	local segs = 20 -- 276
	local step = math.pi * 2 / segs -- 277
	local isDashed = wp.category == "throw" -- 278
	local k = 0 -- 279
	do -- 279
		k = 0 -- 280
		while k < segs do -- 280
			do -- 280
				if isDashed and k % 2 == 1 then -- 280
					goto __continue46 -- 281
				end -- 281
				local a0 = k * step -- 282
				local a1 = (k + 1) * step -- 283
				uiInkDraw:drawSegment( -- 284
					Vec2( -- 285
						cx + math.cos(a0) * rx, -- 285
						cy + math.sin(a0) * ry -- 285
					), -- 285
					Vec2( -- 286
						cx + math.cos(a1) * rx, -- 286
						cy + math.sin(a1) * ry -- 286
					), -- 286
					urgent and 1.8 or 1.3, -- 287
					toColor(col, (145 + 65 * pulse) * alpha) -- 288
				) -- 288
			end -- 288
			::__continue46:: -- 288
			k = k + 1 -- 280
		end -- 280
	end -- 280
	local wave = self.time * (urgent and 1.15 or 0.65) % 1 -- 292
	local wrx = rx * (0.95 + wave * 0.42) -- 293
	local wry = ry * (0.95 + wave * 0.42) -- 294
	local wAlpha = (1 - wave) * 0.55 * alpha -- 295
	if wAlpha > 0.04 then -- 295
		do -- 295
			k = 0 -- 297
			while k < segs do -- 297
				local a0 = k * step -- 298
				local a1 = (k + 1) * step -- 299
				uiInkDraw:drawSegment( -- 300
					Vec2( -- 301
						cx + math.cos(a0) * wrx, -- 301
						cy + math.sin(a0) * wry -- 301
					), -- 301
					Vec2( -- 302
						cx + math.cos(a1) * wrx, -- 302
						cy + math.sin(a1) * wry -- 302
					), -- 302
					1, -- 303
					toColor(col, 165 * wAlpha) -- 304
				) -- 304
				k = k + 2 -- 297
			end -- 297
		end -- 297
	end -- 297
end -- 247
function WaypointOverlay.prototype.drawInViewBeacon(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, wp, sx, sy, uiW, uiH, safe, depthHint, inputMode, yieldToPrompt, alpha, slotIdx) -- 310
	local urgent = wp.urgent == true -- 328
	local speed = urgent and 6.2 or 3.2 -- 329
	local pulse = 0.72 + 0.28 * math.sin(self.time * speed + slotIdx * 0.9) -- 330
	local bob = math.sin(self.time * (urgent and 5.2 or 2.8) + slotIdx) * (wp.primary and 3.5 or 2.2) -- 331
	local col = categoryColor(wp.category, urgent) -- 332
	local coreCol = categoryCoreColor(wp.category, urgent) -- 333
	local a = ((wp.primary or urgent) and 1 or 0.78) * alpha -- 334
	if yieldToPrompt then -- 334
		fillRadialGlow( -- 338
			uiGlow, -- 338
			sx, -- 338
			sy, -- 338
			14, -- 338
			14, -- 338
			toColor(col, 72 * pulse * a), -- 338
			Color(col.r, col.g, col.b, 0), -- 338
			10 -- 338
		) -- 338
		drawDiamond( -- 339
			uiInkDraw, -- 339
			sx, -- 339
			sy, -- 339
			5.5, -- 339
			5.5, -- 339
			toColor(coreCol, 220 * a), -- 339
			1, -- 339
			toColor(col, 235 * a) -- 339
		) -- 339
		return -- 340
	end -- 340
	local beaconY = math.min(uiH - 96 - safe.top, sy + 18 + bob) -- 343
	local scale = (wp.primary or urgent) and 1 or 0.8 -- 344
	uiInkDraw:drawSegment( -- 347
		Vec2(sx, sy + 2), -- 347
		Vec2(sx, beaconY - 10 * scale), -- 347
		0.9, -- 347
		toColor(col, 150 * a) -- 347
	) -- 347
	drawBlossomDot( -- 348
		uiInkDraw, -- 348
		uiArt, -- 348
		"wp_tip_" .. tostring(slotIdx), -- 348
		sx, -- 348
		sy + 1, -- 348
		6 * scale, -- 348
		col, -- 348
		0.85 * a, -- 348
		4 -- 348
	) -- 348
	fillRadialGlow( -- 351
		uiGlow, -- 352
		sx, -- 352
		beaconY, -- 352
		20 * scale, -- 352
		20 * scale, -- 352
		toColor(col, (urgent and 95 or 64) * pulse * a), -- 353
		Color(col.r, col.g, col.b, 0), -- 354
		12 -- 355
	) -- 355
	if wp.category == "combat" then -- 355
		local r = 8.5 * scale -- 360
		uiInkDraw:drawPolygon( -- 361
			{ -- 362
				Vec2(sx - r, beaconY + r * 0.7), -- 362
				Vec2(sx + r, beaconY + r * 0.7), -- 362
				Vec2(sx, beaconY - r * 0.95) -- 362
			}, -- 362
			Color( -- 363
				18, -- 363
				12, -- 363
				16, -- 363
				math.floor(210 * a + 0.5) -- 363
			), -- 363
			1.35, -- 364
			toColor(col, 235 * a) -- 365
		) -- 365
		uiInkDraw:drawPolygon( -- 367
			{ -- 368
				Vec2(sx - r * 0.45, beaconY + r * 0.42), -- 368
				Vec2(sx + r * 0.45, beaconY + r * 0.42), -- 368
				Vec2(sx, beaconY - r * 0.35) -- 368
			}, -- 368
			toColor(coreCol, 235 * a) -- 369
		) -- 369
	else -- 369
		local outerR = (10.5 + (urgent and 1.8 * pulse or 0.8 * pulse)) * scale -- 372
		local innerR = 4.6 * scale -- 373
		drawDiamond( -- 374
			uiInkDraw, -- 374
			sx, -- 374
			beaconY, -- 374
			outerR, -- 374
			outerR, -- 374
			Color( -- 374
				14, -- 374
				18, -- 374
				26, -- 374
				math.floor(205 * a + 0.5) -- 374
			), -- 374
			urgent and 1.5 or 1.2, -- 374
			toColor(col, 235 * a) -- 374
		) -- 374
		drawDiamond( -- 375
			uiInkDraw, -- 375
			sx, -- 375
			beaconY, -- 375
			innerR, -- 375
			innerR, -- 375
			toColor(coreCol, 240 * a) -- 375
		) -- 375
		if wp.primary or urgent then -- 375
			local haloR = outerR + 3.5 + (1 - pulse) * 3 -- 377
			drawDiamond( -- 378
				uiInkDraw, -- 378
				sx, -- 378
				beaconY, -- 378
				haloR, -- 378
				haloR, -- 378
				Color(0, 0, 0, 0), -- 378
				0.75, -- 378
				toColor(col, 110 * pulse * a) -- 378
			) -- 378
		end -- 378
	end -- 378
	if wp.label ~= "" and (wp.primary or urgent or wp.category ~= "combat") then -- 378
		local tw = visualTextWidth(wp.label, 14) -- 384
		local pillW = math.max(54, tw + 22) -- 385
		local lx = math.max( -- 386
			safe.left + pillW * 0.5 + 12, -- 386
			math.min(uiW - safe.right - pillW * 0.5 - 12, sx) -- 386
		) -- 386
		local ly = math.min(uiH - 76 - safe.top, beaconY + 21 * scale) -- 387
		drawSilkVeil( -- 388
			uiDraw, -- 388
			uiArt, -- 388
			"wp_lbl_" .. tostring(slotIdx), -- 388
			lx, -- 388
			ly, -- 388
			pillW + 18, -- 388
			22, -- 388
			urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 388
			0.78 * a, -- 388
			1 -- 388
		) -- 388
		uiInkDraw:drawSegment( -- 389
			Vec2(lx - pillW * 0.42, ly - 9), -- 389
			Vec2(lx + pillW * 0.42, ly - 9), -- 389
			0.7, -- 389
			toColor(col, 115 * a) -- 389
		) -- 389
		texts:put( -- 390
			"xs", -- 390
			wp.label, -- 390
			lx, -- 390
			ly, -- 390
			toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 390
			0.5, -- 390
			0.5, -- 390
			"Center", -- 390
			0.5, -- 390
			0.96 * a, -- 390
			0.08 -- 390
		) -- 390
	end -- 390
	if depthHint ~= "" then -- 390
		local hint = depthHintText(depthHint, inputMode) -- 395
		local hw = visualTextWidth(hint, 14) -- 396
		local pillW = hw + 34 -- 397
		local hx = math.max( -- 398
			safe.left + pillW * 0.5 + 12, -- 398
			math.min(uiW - safe.right - pillW * 0.5 - 12, sx) -- 398
		) -- 398
		local hy = math.max(safe.bottom + 84, beaconY - 26) -- 399
		uiDraw:drawRect( -- 400
			Rect(hx - pillW * 0.5, hy - 11, pillW, 22), -- 400
			Color( -- 400
				14, -- 400
				18, -- 400
				26, -- 400
				math.floor(226 * a + 0.5) -- 400
			), -- 400
			1, -- 400
			toColor(PALETTE.amberCore, 210 * a) -- 400
		) -- 400
		local ax = hx - pillW * 0.5 + 12 -- 402
		if depthHint == "deeper" then -- 402
			uiInkDraw:drawPolygon( -- 404
				{ -- 404
					Vec2(ax, hy + 5), -- 404
					Vec2(ax - 5, hy - 4), -- 404
					Vec2(ax + 5, hy - 4) -- 404
				}, -- 404
				toColor(PALETTE.amberCore, 240 * a) -- 404
			) -- 404
		else -- 404
			uiInkDraw:drawPolygon( -- 406
				{ -- 406
					Vec2(ax, hy - 5), -- 406
					Vec2(ax - 5, hy + 4), -- 406
					Vec2(ax + 5, hy + 4) -- 406
				}, -- 406
				toColor(PALETTE.amberCore, 240 * a) -- 406
			) -- 406
		end -- 406
		texts:put( -- 408
			"xs", -- 408
			hint, -- 408
			ax + 10, -- 408
			hy, -- 408
			toColor(PALETTE.amberCore), -- 408
			0, -- 408
			0.5, -- 408
			"Left", -- 408
			0.4, -- 408
			0.98 * a, -- 408
			0.08 -- 408
		) -- 408
	end -- 408
end -- 310
function WaypointOverlay.prototype.drawOffscreenBeacon(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, wp, ex, ey, angle, cx, cy, distText, alpha, slotIdx) -- 412
	local urgent = wp.urgent == true -- 428
	local pulse = 0.7 + 0.3 * math.sin(self.time * (urgent and 6.8 or 3.6) + slotIdx) -- 429
	local col = categoryColor(wp.category, urgent) -- 430
	local coreCol = categoryCoreColor(wp.category, urgent) -- 431
	local cosA = math.cos(angle) -- 432
	local sinA = math.sin(angle) -- 433
	local perpX = -sinA -- 434
	local perpY = cosA -- 435
	fillRadialGlow( -- 438
		uiGlow, -- 439
		ex, -- 439
		ey, -- 439
		26, -- 439
		26, -- 439
		toColor(col, (urgent and 105 or 72) * pulse * alpha), -- 440
		Color(col.r, col.g, col.b, 0), -- 441
		14 -- 442
	) -- 442
	drawDiamond( -- 444
		uiDraw, -- 444
		ex, -- 444
		ey, -- 444
		16, -- 444
		16, -- 444
		Color( -- 444
			13, -- 444
			17, -- 444
			25, -- 444
			math.floor(228 * alpha + 0.5) -- 444
		), -- 444
		1.4, -- 444
		toColor(col, 238 * alpha) -- 444
	) -- 444
	drawDiamond( -- 445
		uiInkDraw, -- 445
		ex, -- 445
		ey, -- 445
		11.5, -- 445
		11.5, -- 445
		Color(0, 0, 0, 0), -- 445
		0.75, -- 445
		toColor(col, 130 * alpha) -- 445
	) -- 445
	drawDiamond( -- 446
		uiInkDraw, -- 446
		ex, -- 446
		ey, -- 446
		4.5, -- 446
		4.5, -- 446
		toColor(coreCol, 245 * alpha) -- 446
	) -- 446
	local tipShift = 20 + math.sin(self.time * (urgent and 7.5 or 4.2)) * 3.2 -- 449
	local tipX = ex + cosA * (tipShift + 8) -- 450
	local tipY = ey + sinA * (tipShift + 8) -- 451
	local baseX = ex + cosA * (tipShift - 2) -- 452
	local baseY = ey + sinA * (tipShift - 2) -- 453
	local notchX = ex + cosA * (tipShift + 1.5) -- 454
	local notchY = ey + sinA * (tipShift + 1.5) -- 455
	local wingL = Vec2(baseX + perpX * 8.5, baseY + perpY * 8.5) -- 456
	local wingR = Vec2(baseX - perpX * 8.5, baseY - perpY * 8.5) -- 457
	uiInkDraw:drawPolygon( -- 458
		{ -- 459
			Vec2(tipX, tipY), -- 459
			wingL, -- 459
			Vec2(notchX, notchY), -- 459
			wingR -- 459
		}, -- 459
		toColor(col, 242 * alpha), -- 460
		0.8, -- 461
		toColor(coreCol, 210 * alpha) -- 462
	) -- 462
	local toCenterX = cx - ex -- 466
	local toCenterY = cy - ey -- 467
	local horizontalEdge = math.abs(toCenterX) >= math.abs(toCenterY) * 0.75 -- 468
	local line1W = visualTextWidth(wp.label, 14) -- 469
	local line2W = visualTextWidth(distText, 13) -- 470
	local boxW = math.max( -- 471
		66, -- 471
		math.max(line1W, line2W) + 20 -- 471
	) -- 471
	local boxH = 38 -- 472
	local lx = ex -- 474
	local ly = ey -- 475
	if horizontalEdge then -- 475
		local signX = toCenterX >= 0 and 1 or -1 -- 477
		lx = ex + signX * (22 + boxW * 0.5) -- 478
		ly = ey -- 479
	else -- 479
		local signY = toCenterY >= 0 and 1 or -1 -- 481
		lx = ex -- 482
		ly = ey + signY * (24 + boxH * 0.5) -- 483
	end -- 483
	drawSilkVeil( -- 486
		uiDraw, -- 486
		uiArt, -- 486
		"wp_off_bg_" .. tostring(slotIdx), -- 486
		lx, -- 486
		ly, -- 486
		boxW + 16, -- 486
		boxH, -- 486
		urgent and PALETTE.inkWarm or PALETTE.inkWash, -- 486
		0.84 * alpha, -- 486
		1 -- 486
	) -- 486
	uiInkDraw:drawRect( -- 487
		Rect(lx - boxW * 0.5, ly - boxH * 0.5, boxW, boxH), -- 487
		Color(0, 0, 0, 0), -- 487
		0.75, -- 487
		toColor(col, 145 * alpha) -- 487
	) -- 487
	texts:put( -- 488
		"xs", -- 488
		wp.label, -- 488
		lx, -- 488
		ly + 8, -- 488
		toColor(urgent and PALETTE.crimsonCore or PALETTE.textBright), -- 488
		0.5, -- 488
		0.5, -- 488
		"Center", -- 488
		0.4, -- 488
		0.98 * alpha, -- 488
		0.08 -- 488
	) -- 488
	texts:put( -- 489
		"xs", -- 489
		distText, -- 489
		lx, -- 489
		ly - 9, -- 489
		toColor(urgent and PALETTE.amberCore or col), -- 489
		0.5, -- 489
		0.5, -- 489
		"Center", -- 489
		0.3, -- 489
		0.9 * alpha, -- 489
		0.08 -- 489
	) -- 489
end -- 412
return ____exports -- 412