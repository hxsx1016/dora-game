-- [ts]: props.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 9
local Color = ____Dora.Color -- 9
local Rect = ____Dora.Rect -- 9
local Vec2 = ____Dora.Vec2 -- 9
local ____rooms = require("Script.watch.rooms") -- 11
local PROLOGUE_FEATURES = ____rooms.PROLOGUE_FEATURES -- 11
local ____occlusion = require("Script.watch.fe.occlusion") -- 14
local depthOrder = ____occlusion.depthOrder -- 14
local occlusionTint = ____occlusion.occlusionTint -- 14
local ____theme = require("Script.watch.fe.theme") -- 15
local PALETTE = ____theme.PALETTE -- 16
local fillRadialGlow = ____theme.fillRadialGlow -- 17
local fillVGradRect = ____theme.fillVGradRect -- 18
local toColor = ____theme.toColor -- 19
local GRAVITY = 1000 -- 22
____exports.PropsRenderer = __TS__Class() -- 24
local PropsRenderer = ____exports.PropsRenderer -- 24
PropsRenderer.name = "PropsRenderer" -- 24
function PropsRenderer.prototype.____constructor(self) -- 24
end -- 24
function PropsRenderer.prototype.drawAll(self, fgDraw, fgGlow, assets, p, cam, time, occlusion, fadeDt) -- 25
	self:drawZones(fgDraw, assets, p, cam) -- 35
	self:drawMarks( -- 36
		fgDraw, -- 36
		fgGlow, -- 36
		assets, -- 36
		p, -- 36
		cam, -- 36
		time -- 36
	) -- 36
	self:drawCart( -- 37
		fgDraw, -- 37
		assets, -- 37
		p, -- 37
		cam, -- 37
		time, -- 37
		occlusion, -- 37
		fadeDt -- 37
	) -- 37
	self:drawBracedShield(fgDraw, assets, p, cam) -- 38
	self:drawCraftMaterials( -- 39
		fgDraw, -- 39
		fgGlow, -- 39
		assets, -- 39
		p, -- 39
		cam, -- 39
		time -- 39
	) -- 39
	if p.room.key == "prologue" then -- 39
		self:drawPrologueYard( -- 41
			fgDraw, -- 41
			fgGlow, -- 41
			assets, -- 41
			p, -- 41
			cam -- 41
		) -- 41
	end -- 41
	if p.phase == "prologue-give" and p.phaseTick >= 12 and p.phaseTick < 36 then -- 41
		local x = (p.player.x + p.partner.x) * 0.5 -- 44
		local y = p.partner.y + p.partner.h * 0.62 -- 45
		local depth = (p.player.depth + p.partner.depth) * 0.5 -- 46
		assets:tryPlace( -- 47
			"prop_compass", -- 47
			"handover", -- 47
			cam:sx(x), -- 47
			cam:sy(y, depth), -- 47
			cam:len(12), -- 47
			cam:len(12), -- 47
			{layer = p.room.depth == nil and 6 or depthOrder(depth, 6)} -- 48
		) -- 48
	end -- 48
	if p.room.key == "village" then -- 48
		self:drawVillageProps( -- 51
			fgDraw, -- 51
			fgGlow, -- 51
			assets, -- 51
			p, -- 51
			cam, -- 51
			time -- 51
		) -- 51
	end -- 51
end -- 25
function PropsRenderer.prototype.drawPrologueYard(self, draw, glow, art, p, cam) -- 55
	local function progress(kind) -- 56
		return 1 - math.max(0, p.prologueFeatureUntil[kind] - p.ticks) / PROLOGUE_FEATURES[kind].duration -- 57
	end -- 56
	local niche = PROLOGUE_FEATURES.niche -- 60
	local nicheFace = 42 -- 61
	local nx = cam:sx(p.ox + niche.x) -- 62
	local ny = cam:sy(28, nicheFace) -- 63
	local n = cam:len(1) -- 64
	local nl = depthOrder(nicheFace, 0) -- 65
	local frameTint = Color(177, 170, 158, 255) -- 66
	draw:drawRect( -- 67
		Rect(nx - 18 * n, ny, 36 * n, 38 * n), -- 67
		Color(29, 33, 40, 255) -- 67
	) -- 67
	art:tryPlace( -- 68
		"wall", -- 68
		"yard_niche_masonry_left", -- 68
		nx - 24 * n, -- 68
		ny - 4 * n, -- 68
		9 * n, -- 68
		48 * n, -- 68
		{ -- 69
			layer = nl, -- 69
			color = Color(121, 130, 138, 255) -- 69
		} -- 69
	) -- 69
	art:tryPlace( -- 70
		"wall", -- 70
		"yard_niche_masonry_right", -- 70
		nx + 24 * n, -- 70
		ny - 4 * n, -- 70
		9 * n, -- 70
		48 * n, -- 70
		{ -- 71
			layer = nl, -- 71
			color = Color(121, 130, 138, 255) -- 71
		} -- 71
	) -- 71
	art:tryPlace( -- 72
		"fe_pillar_wood", -- 72
		"yard_niche_left", -- 72
		nx - 19 * n, -- 72
		ny, -- 72
		5 * n, -- 72
		39 * n, -- 72
		{layer = nl + 1, color = frameTint} -- 72
	) -- 72
	art:tryPlace( -- 73
		"fe_pillar_wood", -- 73
		"yard_niche_right", -- 73
		nx + 19 * n, -- 73
		ny, -- 73
		5 * n, -- 73
		39 * n, -- 73
		{layer = nl + 1, color = frameTint} -- 73
	) -- 73
	art:tryPlace( -- 74
		"fe_beam_wood", -- 74
		"yard_niche_sill", -- 74
		nx, -- 74
		ny - 2 * n, -- 74
		46 * n, -- 74
		6 * n, -- 74
		{layer = nl + 1, color = frameTint} -- 74
	) -- 74
	art:tryPlace( -- 75
		"fe_beam_wood", -- 75
		"yard_niche_lintel", -- 75
		nx, -- 75
		ny + 37 * n, -- 75
		46 * n, -- 75
		7 * n, -- 75
		{layer = nl + 1, color = frameTint} -- 75
	) -- 75
	local hub = Vec2(nx, ny + 20 * n) -- 77
	local spin = progress("niche") -- 78
	local turn = 0.25 + 4 * math.pi * (1 - (1 - spin) ^ 3) -- 79
	local bladeColors = { -- 80
		Color(173, 125, 94, 255), -- 80
		Color(131, 143, 143, 255), -- 80
		Color(167, 151, 116, 255), -- 80
		Color(139, 104, 89, 255) -- 80
	} -- 80
	do -- 80
		local i = 0 -- 81
		while i < 4 do -- 81
			local a = turn + i * math.pi * 0.5 -- 82
			local function point(r, angle) -- 83
				return Vec2( -- 83
					hub.x + math.cos(angle) * r * n, -- 83
					hub.y + math.sin(angle) * r * n -- 83
				) -- 83
			end -- 83
			local radius = i == 2 and 11 or 15 -- 84
			draw:drawPolygon( -- 85
				{ -- 85
					hub, -- 85
					point(radius, a), -- 85
					point(radius * 0.92, a + 0.95), -- 85
					point(5, a + 1.12) -- 85
				}, -- 85
				bladeColors[i + 1] -- 85
			) -- 85
			i = i + 1 -- 81
		end -- 81
	end -- 81
	draw:drawCircle( -- 87
		hub, -- 87
		1.4 * n, -- 87
		Color(215, 184, 131, 255) -- 87
	) -- 87
	local well = PROLOGUE_FEATURES.well -- 90
	local wx = cam:sx(p.ox + well.x) -- 91
	local wy = cam:sy(0, well.depth) -- 92
	local wl = depthOrder(well.depth, 1) -- 93
	local timberTint = Color(156, 147, 133, 255) -- 94
	art:tryPlace( -- 95
		"fe_pillar_wood", -- 95
		"yard_well_post_l", -- 95
		wx - 33 * n, -- 95
		wy, -- 95
		8 * n, -- 95
		73 * n, -- 95
		{layer = wl - 1, color = timberTint} -- 95
	) -- 95
	art:tryPlace( -- 96
		"fe_pillar_wood", -- 96
		"yard_well_post_r", -- 96
		wx + 33 * n, -- 96
		wy, -- 96
		8 * n, -- 96
		73 * n, -- 96
		{layer = wl - 1, color = timberTint} -- 96
	) -- 96
	art:tryPlace( -- 97
		"fe_beam_wood", -- 97
		"yard_well_beam", -- 97
		wx, -- 97
		wy + 69 * n, -- 97
		78 * n, -- 97
		9 * n, -- 97
		{layer = wl, color = timberTint} -- 97
	) -- 97
	art:tryPlace( -- 98
		"fe_well_rim", -- 98
		"yard_well_rim", -- 98
		wx, -- 98
		wy, -- 98
		65 * n, -- 98
		36 * n, -- 98
		{ -- 98
			layer = wl, -- 98
			color = Color(161, 170, 177, 255) -- 98
		} -- 98
	) -- 98
	local lift = progress("well") -- 100
	local travel = lift < 0.34 and math.sin(lift / 0.34 * math.pi * 0.5) or math.cos(math.max(0, lift - 0.48) / 0.52 * math.pi * 0.5) ^ 2 -- 101
	local bucketY = wy + (28 + 23 * travel) * n -- 103
	local bucketX = wx + math.sin(lift * math.pi * 4) * travel * 3 * n -- 104
	draw:drawSegment( -- 105
		Vec2(wx, wy + 74 * n), -- 105
		Vec2(bucketX, bucketY + 9 * n), -- 105
		n, -- 105
		Color(145, 120, 86, 255) -- 105
	) -- 105
	draw:drawPolygon( -- 106
		{ -- 106
			Vec2(bucketX - 7 * n, bucketY + 7 * n), -- 106
			Vec2(bucketX + 7 * n, bucketY + 7 * n), -- 106
			Vec2(bucketX + 5 * n, bucketY - 4 * n), -- 107
			Vec2(bucketX - 5 * n, bucketY - 4 * n) -- 107
		}, -- 107
		Color(102, 75, 52, 255), -- 108
		n, -- 108
		Color(59, 51, 46, 255) -- 108
	) -- 108
	draw:drawSegment( -- 109
		Vec2(bucketX - 6 * n, bucketY + 2 * n), -- 109
		Vec2(bucketX + 6 * n, bucketY + 2 * n), -- 109
		n, -- 109
		Color(147, 139, 125, 255) -- 109
	) -- 109
	draw:drawSegment( -- 110
		Vec2(bucketX + 1 * n, bucketY + 9 * n), -- 110
		Vec2(bucketX + 7 * n, bucketY + 3 * n), -- 110
		n, -- 110
		Color(129, 65, 56, 255) -- 110
	) -- 110
	if lift > 0.3 and lift < 1 then -- 110
		local ripple = (lift - 0.3) / 0.7 -- 112
		fillRadialGlow( -- 113
			glow, -- 113
			wx, -- 113
			wy + 22 * n, -- 113
			(4 + ripple * 16) * n, -- 113
			(1 + ripple * 4) * n, -- 113
			Color( -- 114
				151, -- 114
				173, -- 114
				188, -- 114
				math.floor(76 * (1 - ripple) + 0.5) -- 114
			), -- 114
			Color(108, 132, 146, 0), -- 114
			12 -- 114
		) -- 114
	end -- 114
end -- 55
function PropsRenderer.prototype.drawBracedShield(self, fgDraw, assets, p, cam) -- 119
	local sh = p.bracedShield -- 120
	if sh == nil or sh.hp <= 0 then -- 120
		return -- 122
	end -- 122
	local cx = cam:sx(sh.x) -- 124
	local by = cam:sy(sh.y, p.player.depth) -- 125
	local w = math.max( -- 126
		8, -- 126
		cam:len(12) -- 126
	) -- 126
	local h = cam:len(sh.h) -- 127
	fgDraw:drawEllipse( -- 128
		Vec2(cx, by + 1), -- 128
		math.max(w * 0.9, h * 0.42), -- 128
		3.4, -- 128
		Color(8, 10, 14, 150) -- 128
	) -- 128
	if assets:tryPlacePath( -- 128
		"assets/art/props_ming.clip|braced_shield", -- 129
		"braced_shield_prop", -- 129
		cx, -- 129
		by, -- 129
		h * 0.95, -- 129
		h * 1.04, -- 129
		{ -- 129
			anchorX = 0.5, -- 130
			anchorY = 0, -- 131
			preserveAspect = true, -- 132
			color = sh.hp <= 1 and Color(218, 178, 154, 255) or Color(255, 255, 255, 255), -- 133
			layer = p.room.depth == nil and 3 or depthOrder(p.player.depth, 2) -- 134
		} -- 134
	) then -- 134
		return -- 136
	end -- 136
	fgDraw:drawSegment( -- 138
		Vec2(cx - w * 0.65, by), -- 138
		Vec2(cx - w * 0.15, by + h * 0.55), -- 138
		2.2, -- 138
		Color(84, 58, 38, 255) -- 138
	) -- 138
	fgDraw:drawRect( -- 139
		Rect(cx - w * 0.5, by + 2, w, h - 2), -- 139
		Color(104, 72, 46, 248), -- 139
		1.4, -- 139
		Color(172, 178, 184, 235) -- 139
	) -- 139
	fgDraw:drawCircle( -- 140
		Vec2(cx, by + h * 0.52), -- 140
		math.max( -- 140
			2.5, -- 140
			cam:len(4) -- 140
		), -- 140
		Color(148, 154, 160, 245) -- 140
	) -- 140
end -- 119
function PropsRenderer.prototype.drawCraftMaterials(self, fgDraw, fgGlow, assets, p, cam, time) -- 143
	for ____, pickup in ipairs(p.pickups) do -- 151
		do -- 151
			local kind = pickup.kind -- 153
			if pickup.id == "" or p.run.taken[pickup.id] then -- 153
				goto __continue17 -- 155
			end -- 155
			local clipName = "" -- 157
			local glowCol = PALETTE.amber -- 158
			if kind == "wood" then -- 158
				clipName = "pickup_wood" -- 160
				glowCol = PALETTE.amber -- 161
			elseif kind == "bell" then -- 161
				clipName = "pickup_bell" -- 163
				glowCol = PALETTE.amberCore -- 164
			elseif kind == "scrap" then -- 164
				clipName = "pickup_scrap" -- 166
				glowCol = PALETTE.amber -- 167
			elseif kind == "wedge" then -- 167
				clipName = "pickup_wedge" -- 169
				glowCol = PALETTE.emerald -- 170
			elseif kind == "ammo" then -- 170
				clipName = "pickup_ammo" -- 172
				glowCol = PALETTE.cyan -- 173
			elseif kind == "shield" then -- 173
				clipName = "pickup_shield" -- 175
				glowCol = PALETTE.cyan -- 176
			elseif kind == "pass" then -- 176
				clipName = "pickup_pass" -- 178
				glowCol = PALETTE.amberCore -- 179
			elseif kind == "quickbelt" then -- 179
				clipName = "pickup_quickbelt" -- 181
				glowCol = PALETTE.amberCore -- 182
			else -- 182
				goto __continue17 -- 184
			end -- 184
			local depth = pickup.depth or 0 -- 186
			local sx = cam:sx(pickup.x) -- 187
			local groundY = cam:sy(pickup.y, depth) -- 188
			local bob = math.sin(time * 3.1 + pickup.x * 0.03) * cam:len(2.4) -- 189
			local sy = cam:sy(pickup.y + 11, depth) + bob -- 190
			local iconSize = cam:len(20) -- 191
			fgDraw:drawEllipse( -- 192
				Vec2(sx, groundY + 1), -- 192
				cam:len(9.5), -- 192
				2.6, -- 192
				Color(10, 10, 14, 130) -- 192
			) -- 192
			fillRadialGlow( -- 193
				fgGlow, -- 193
				sx, -- 193
				sy, -- 193
				cam:len(14), -- 193
				cam:len(12), -- 193
				toColor(glowCol, 42), -- 193
				Color(glowCol.r, glowCol.g, glowCol.b, 0), -- 193
				10 -- 193
			) -- 193
			assets:tryPlacePath( -- 194
				"assets/art/props_ming.clip|" .. clipName, -- 195
				"pickup_" .. pickup.id, -- 196
				sx, -- 197
				sy, -- 198
				iconSize, -- 199
				iconSize, -- 200
				{ -- 201
					anchorX = 0.5, -- 202
					anchorY = 0.5, -- 203
					preserveAspect = true, -- 204
					layer = p.room.depth == nil and 3 or depthOrder(depth, 1) -- 205
				} -- 205
			) -- 205
		end -- 205
		::__continue17:: -- 205
	end -- 205
end -- 143
function PropsRenderer.prototype.drawZones(self, fgDraw, assets, p, cam) -- 211
	local i = 0 -- 217
	do -- 217
		i = 0 -- 218
		while i < #p.room.zones do -- 218
			local z = p.room.zones[i + 1] -- 219
			local x0 = cam:sx(z.x0) -- 220
			local x1 = cam:sx(z.x1) -- 221
			local y0 = cam:sy(z.y) -- 222
			local zw = x1 - x0 -- 223
			if z.tint == 1 then -- 223
				local road = p.room.depth -- 226
				local front = cam:sy(z.y, road and road.min or -3) -- 227
				local back = cam:sy(z.y, road and road.max or 1) -- 228
				fgDraw:drawRect( -- 229
					Rect(x0, front, zw, back - front), -- 229
					Color(50, 35, 29, 48) -- 229
				) -- 229
			elseif z.tint == 2 then -- 229
				if not assets:tryPlace( -- 229
					"fe_ground_soft", -- 231
					"zone_soft_" .. tostring(i), -- 231
					(x0 + x1) * 0.5, -- 231
					y0 - cam:len(4), -- 231
					zw, -- 231
					cam:len(14), -- 231
					{layer = 1} -- 231
				) then -- 231
					fgDraw:drawRect( -- 232
						Rect(x0, y0 - 4, zw, 8), -- 232
						Color(74, 58, 44, 220) -- 232
					) -- 232
				end -- 232
			elseif z.tint == 3 then -- 232
				if not assets:tryPlace( -- 232
					"fe_ground_brick", -- 235
					"zone_brick_" .. tostring(i), -- 235
					(x0 + x1) * 0.5, -- 235
					y0 - cam:len(4), -- 235
					zw, -- 235
					cam:len(14), -- 235
					{layer = 1} -- 235
				) then -- 235
					fgDraw:drawRect( -- 236
						Rect(x0, y0 - 4, zw, 9), -- 236
						Color(118, 122, 130, 235) -- 236
					) -- 236
				end -- 236
			end -- 236
			i = i + 1 -- 218
		end -- 218
	end -- 218
end -- 211
function PropsRenderer.prototype.drawMarks(self, fgDraw, fgGlow, assets, p, cam, time) -- 242
	for ____, m in ipairs(p.room.marks) do -- 250
		do -- 250
			if m.kind ~= 6 then -- 250
				goto __continue38 -- 252
			end -- 252
			local mx = cam:sx(m.x) -- 254
			local my = cam:sy(m.y) -- 255
			local hookY = my + cam:len(52) -- 256
			local armX = mx + cam:len(13) -- 257
			local lampY = hookY - cam:len(12) -- 258
			local wood = Color(82, 58, 40, 245) -- 259
			local joint = math.max( -- 260
				1, -- 260
				cam:len(2) -- 260
			) -- 260
			fgDraw:drawSegment( -- 261
				Vec2(mx, my), -- 261
				Vec2(mx, hookY), -- 261
				joint, -- 261
				wood -- 261
			) -- 261
			fgDraw:drawSegment( -- 262
				Vec2(mx, hookY), -- 262
				Vec2(armX, hookY), -- 262
				joint, -- 262
				wood -- 262
			) -- 262
			fgDraw:drawSegment( -- 263
				Vec2( -- 263
					mx, -- 263
					hookY - cam:len(7) -- 263
				), -- 263
				Vec2(armX - joint, hookY), -- 263
				joint * 0.7, -- 263
				wood -- 263
			) -- 263
			if not assets:tryPlace( -- 263
				"prop_lantern", -- 264
				"path_lamp_" .. tostring(m.x), -- 264
				armX, -- 264
				lampY, -- 264
				cam:len(16), -- 264
				cam:len(20), -- 264
				{layer = 1} -- 264
			) then -- 264
				fgDraw:drawRect( -- 265
					Rect( -- 265
						armX - cam:len(4), -- 265
						lampY - cam:len(7), -- 265
						cam:len(8), -- 265
						cam:len(14) -- 265
					), -- 265
					Color(192, 136, 64, 240), -- 266
					1.4, -- 266
					wood -- 266
				) -- 266
			end -- 266
			local flame = 0.91 + math.sin(time * 3.1) * 0.09 -- 268
			fillRadialGlow( -- 269
				fgGlow, -- 269
				armX, -- 269
				lampY, -- 269
				cam:len(23), -- 269
				cam:len(27), -- 269
				Color(239, 182, 106, 46 * flame), -- 269
				Color(231, 164, 91, 0), -- 270
				16 -- 270
			) -- 270
		end -- 270
		::__continue38:: -- 270
	end -- 270
end -- 242
function PropsRenderer.prototype.drawCart(self, fgDraw, assets, p, cam, time, occlusion, fadeDt) -- 274
	local c = p.room.cart -- 283
	if c.bodyW <= 0 then -- 283
		return -- 285
	end -- 285
	local depth = c.depth or 0 -- 287
	local raised = p.room.depth ~= nil -- 288
	local lo = math.min(c.startX, c.endX) -- 291
	local hi = math.max(c.startX, c.endX) -- 292
	if hi - lo > 4 then -- 292
		local rx0 = cam:sx(lo) -- 294
		local rx1 = cam:sx(hi) -- 295
		local ry = cam:sy(c.baseY, depth) -- 296
		fgDraw:drawSegment( -- 297
			Vec2(rx0, ry + 1), -- 297
			Vec2(rx1, ry + 1), -- 297
			1.2, -- 297
			Color(86, 65, 47, 150) -- 297
		) -- 297
		local dockX = cam:sx(c.endX) -- 298
		local width = cam:len(24) -- 299
		local lip = cam:len(3) -- 300
		fgDraw:drawRect( -- 301
			Rect(dockX - width * 0.5, ry, width, lip), -- 301
			Color(51, 37, 26, 230) -- 301
		) -- 301
		fgDraw:drawRect( -- 302
			Rect(dockX + width * 0.5 - lip, ry, lip, lip * 2), -- 302
			Color(107, 77, 51, 230) -- 302
		) -- 302
	end -- 302
	local axleX = p.cartAxle -- 305
	local cx = cam:sx(axleX) -- 306
	local baseY = cam:sy(c.baseY, depth) -- 307
	local bw = cam:len(c.bodyW) -- 308
	local bh = cam:len(c.bodyH) -- 309
	local wr = cam:len(c.wheelR) -- 310
	local x0 = cx - bw * 0.5 -- 312
	local x1 = cx + bw * 0.5 -- 313
	local bodyY0 = baseY + wr * 1.05 -- 314
	local bodyY1 = bodyY0 + bh -- 315
	local artWidth = c.bodyW * 1.36 -- 318
	local artHeight = (c.wheelR * 2 + c.bodyH) * 0.88 -- 319
	local opacity = raised and occlusion:update("cart", { -- 320
		x0 = axleX - artWidth * 0.5, -- 321
		x1 = axleX + artWidth * 0.5, -- 321
		y0 = c.baseY, -- 322
		y1 = c.baseY + artHeight, -- 322
		depth = {min = depth, max = depth + 8}, -- 323
		passThrough = true -- 323
	}, p, fadeDt) or 1 -- 323
	fgDraw:drawEllipse( -- 325
		Vec2(cx, baseY + 2), -- 325
		bw * 0.62, -- 325
		5, -- 325
		Color(4, 6, 10, 150 * opacity) -- 325
	) -- 325
	local painted = assets:tryPlace( -- 327
		"prop_cart", -- 327
		"cart", -- 327
		cx, -- 327
		baseY, -- 327
		cam:len(artWidth), -- 327
		cam:len(artHeight), -- 327
		{ -- 327
			layer = raised and depthOrder(depth, 2) or 2, -- 328
			opacity = opacity, -- 328
			color = occlusionTint(opacity) -- 328
		} -- 328
	) -- 328
	if not painted then -- 328
		fillVGradRect( -- 332
			fgDraw, -- 332
			x0, -- 332
			bodyY0, -- 332
			bw, -- 332
			bh, -- 332
			Color(48, 32, 28, 255), -- 332
			toColor(PALETTE.cartWood) -- 332
		) -- 332
		fgDraw:drawRect( -- 333
			Rect(x0, bodyY0, bw, bh), -- 333
			Color(0, 0, 0, 0), -- 333
			1.6, -- 333
			toColor(PALETTE.cartMetal, 220) -- 333
		) -- 333
		fgDraw:drawSegment( -- 335
			Vec2(x0 + bw * 0.33, bodyY0), -- 335
			Vec2(x0 + bw * 0.33, bodyY1), -- 335
			1.4, -- 335
			toColor(PALETTE.cartMetal, 180) -- 335
		) -- 335
		fgDraw:drawSegment( -- 336
			Vec2(x0 + bw * 0.67, bodyY0), -- 336
			Vec2(x0 + bw * 0.67, bodyY1), -- 336
			1.4, -- 336
			toColor(PALETTE.cartMetal, 180) -- 336
		) -- 336
		fgDraw:drawSegment( -- 337
			Vec2(x0 - 2, bodyY1), -- 337
			Vec2(x1 + 2, bodyY1), -- 337
			2.2, -- 337
			toColor(PALETTE.rimSilver, 220) -- 337
		) -- 337
		local wheelSpin = -(axleX - c.startX) / math.max(1, c.wheelR) -- 340
		local wxA = x0 + bw * 0.24 -- 341
		local wxB = x1 - bw * 0.24 -- 342
		local wy = baseY + wr -- 343
		self:drawWheel( -- 344
			fgDraw, -- 344
			wxA, -- 344
			wy, -- 344
			wr, -- 344
			wheelSpin -- 344
		) -- 344
		self:drawWheel( -- 345
			fgDraw, -- 345
			wxB, -- 345
			wy, -- 345
			wr, -- 345
			wheelSpin -- 345
		) -- 345
	end -- 345
	local hx = cam:sx(axleX + c.handleOffset) -- 349
	local hTop = bodyY1 + cam:len(7) -- 350
	local edge = painted and (c.handleOffset < 0 and cx - cam:len(artWidth * 0.42) or cx + cam:len(artWidth * 0.42)) or (c.handleOffset < 0 and x0 or x1) -- 351
	local handleSpan = math.abs(hx - edge) -- 354
	if not painted or handleSpan > cam:len(4) then -- 354
		fgDraw:drawSegment( -- 356
			Vec2(edge, bodyY0 + bh * 0.52), -- 356
			Vec2( -- 356
				hx, -- 356
				hTop - cam:len(4) -- 356
			), -- 356
			math.max( -- 357
				1.8, -- 357
				cam:len(2.4) -- 357
			), -- 357
			toColor(PALETTE.cartWood, 245 * opacity) -- 357
		) -- 357
		fgDraw:drawSegment( -- 358
			Vec2( -- 358
				hx, -- 358
				hTop - cam:len(5.5) -- 358
			), -- 358
			Vec2(hx, hTop), -- 358
			math.max( -- 359
				2.2, -- 359
				cam:len(3.2) -- 359
			), -- 359
			Color(126, 91, 61, 245 * opacity) -- 359
		) -- 359
	end -- 359
	if painted then -- 359
		return -- 363
	end -- 363
end -- 274
function PropsRenderer.prototype.drawWheel(self, draw, cx, cy, r, spin) -- 367
	draw:drawCircle( -- 368
		Vec2(cx, cy), -- 368
		r, -- 368
		Color(24, 28, 36, 255) -- 368
	) -- 368
	draw:drawRing( -- 369
		Vec2(cx, cy), -- 369
		r * 0.72, -- 369
		r, -- 369
		Color(0, 0, 0, 0), -- 369
		1.6, -- 369
		toColor(PALETTE.cartMetal) -- 369
	) -- 369
	local k = 0 -- 370
	do -- 370
		k = 0 -- 371
		while k < 4 do -- 371
			local a = spin + k * math.pi / 4 -- 372
			draw:drawSegment( -- 373
				Vec2( -- 374
					cx - math.cos(a) * r * 0.72, -- 374
					cy - math.sin(a) * r * 0.72 -- 374
				), -- 374
				Vec2( -- 375
					cx + math.cos(a) * r * 0.72, -- 375
					cy + math.sin(a) * r * 0.72 -- 375
				), -- 375
				1.2, -- 376
				toColor(PALETTE.steelLight, 190) -- 377
			) -- 377
			k = k + 1 -- 371
		end -- 371
	end -- 371
	draw:drawDot( -- 380
		Vec2(cx, cy), -- 380
		math.max(2.2, r * 0.18), -- 380
		toColor(PALETTE.rimSilver) -- 380
	) -- 380
end -- 367
function PropsRenderer.prototype.drawVillageProps(self, fgDraw, fgGlow, assets, p, cam, time) -- 383
	local bottle = p.room.bottle -- 392
	if bottle ~= nil then -- 392
		local bx0 = cam:sx(bottle.x - 16) -- 394
		local bx1 = cam:sx(bottle.x + 16) -- 395
		local by0 = cam:sy(0) -- 396
		local by1 = cam:sy(52) -- 397
		if not assets:tryPlacePath( -- 397
			"assets/art/props_ming.clip|bottle_rack", -- 398
			"village_bottle_rack", -- 398
			cam:sx(bottle.x), -- 398
			by0, -- 398
			cam:len(44), -- 398
			by1 - by0, -- 398
			{anchorX = 0.5, anchorY = 0, preserveAspect = true, layer = 2} -- 398
		) then -- 398
			local beam = cam:len(3.2) -- 404
			local side = Color(78, 57, 41, 255) -- 405
			fgDraw:drawRect( -- 406
				Rect(bx0, by0, beam, by1 - by0), -- 406
				side -- 406
			) -- 406
			fgDraw:drawRect( -- 407
				Rect(bx1 - beam, by0, beam, by1 - by0), -- 407
				side -- 407
			) -- 407
			for ____, shelfY in ipairs({by0 + (by1 - by0) * 0.46, by1 - beam}) do -- 408
				fgDraw:drawRect( -- 409
					Rect(bx0 - beam * 0.25, shelfY, bx1 - bx0 + beam * 0.5, beam), -- 409
					Color(106, 78, 56, 255), -- 410
					1, -- 410
					Color(56, 42, 34, 240) -- 410
				) -- 410
			end -- 410
		end -- 410
		if not p.hasBottle and p.bottleFly == nil and p.bottleLandT <= 0 then -- 410
			self:drawBottleSprite( -- 414
				fgDraw, -- 414
				assets, -- 414
				"bottle_shelf", -- 414
				cam:sx(bottle.x), -- 414
				cam:sy(56), -- 414
				cam.ppu, -- 414
				0 -- 414
			) -- 414
		end -- 414
	end -- 414
	local arch = p.room.arch -- 418
	local tx0 = cam:sx(arch.x0 - 4) -- 419
	local tx1 = cam:sx(arch.x1 + 4) -- 420
	local ty0 = cam:sy(arch.y) -- 421
	local tyBot = cam:sy(arch.y + arch.h) -- 422
	local tyTop = cam:sy(arch.y + arch.h + 6) -- 423
	fillVGradRect( -- 424
		fgDraw, -- 424
		tx0 + 6, -- 424
		ty0, -- 424
		tx1 - tx0 - 12, -- 424
		tyBot - ty0, -- 424
		Color(9, 10, 15, 165), -- 425
		Color(9, 10, 15, 100) -- 425
	) -- 425
	if not assets:tryPlace( -- 425
		"prop_table", -- 426
		"village_table", -- 426
		(tx0 + tx1) * 0.5, -- 426
		ty0, -- 426
		tx1 - tx0, -- 427
		tyTop - ty0, -- 427
		{layer = 6} -- 427
	) then -- 427
		fgDraw:drawRect( -- 428
			Rect(tx0, tyBot, tx1 - tx0, tyTop - tyBot), -- 428
			toColor(PALETTE.cartWood) -- 428
		) -- 428
		fgDraw:drawRect( -- 429
			Rect(tx0 + 2, ty0, 7, tyBot - ty0), -- 429
			toColor(PALETTE.cartWood) -- 429
		) -- 429
		fgDraw:drawRect( -- 430
			Rect(tx1 - 9, ty0, 7, tyBot - ty0), -- 430
			toColor(PALETTE.cartWood) -- 430
		) -- 430
	end -- 430
	if p.hasBottle and p.aimHold <= 0 then -- 430
		local pl = p.player -- 435
		self:drawBottleSprite( -- 436
			fgDraw, -- 436
			assets, -- 436
			"bottle_held", -- 436
			cam:sx(pl.x + pl.facing * 10), -- 436
			cam:sy(pl.y + pl.h * 0.52), -- 436
			cam.ppu, -- 436
			pl.facing * 0.2 -- 436
		) -- 436
	end -- 436
	if p.bottleFly ~= nil then -- 436
		self:drawBottleSprite( -- 439
			fgDraw, -- 439
			assets, -- 439
			"bottle_air", -- 439
			cam:sx(p.bottleFly.x), -- 439
			cam:sy(p.bottleFly.y), -- 439
			cam.ppu, -- 439
			time * 14 -- 439
		) -- 439
	end -- 439
	if p.hasBottle and p.aimHold > 0 then -- 439
		local pl = p.player -- 444
		local endX = p.bottleAimX -- 445
		local endY = p.bottleAimY -- 446
		if endX < 0 then -- 446
			local wAim = cam:screenToWorld(p.aimX, p.aimY) -- 448
			endX = wAim.x -- 449
			endY = 0 -- 450
		end -- 450
		local dir = endX >= pl.x and 1 or -1 -- 452
		local x0 = pl.x + dir * 10 -- 453
		local y0 = pl.y + pl.h * 0.7 -- 454
		local T = 0.62 -- 455
		local vx = (endX - x0) / T -- 456
		local vy = (endY - y0 + 0.5 * GRAVITY * T * T) / T -- 457
		local isBrick = p.room.brickX ~= nil and math.abs(endX - p.room.brickX) <= 34 -- 459
		local isSoft = p.room.softX ~= nil and math.abs(endX - p.room.softX) <= 34 -- 460
		local arcCol = isBrick and PALETTE.amber or (isSoft and PALETTE.textDim or PALETTE.emerald) -- 461
		local activeAim = p.aimHold > 0.01 -- 462
		local steps = 18 -- 464
		local k = 1 -- 465
		do -- 465
			k = 1 -- 466
			while k <= steps do -- 466
				local tt = k / steps * T -- 467
				local wx = x0 + vx * tt -- 468
				local wy = y0 + vy * tt - 0.5 * GRAVITY * tt * tt -- 469
				local sx = cam:sx(wx) -- 470
				local sy = cam:sy(wy) -- 471
				local alpha = (activeAim and 225 or 135) * (0.45 + 0.55 * (k / steps)) -- 472
				fgGlow:drawDot( -- 473
					Vec2(sx, sy), -- 473
					activeAim and 3.2 or 2.2, -- 473
					toColor(arcCol, alpha) -- 473
				) -- 473
				k = k + 1 -- 466
			end -- 466
		end -- 466
		local lx = cam:sx(endX) -- 476
		local ly = cam:sy(endY + 2) -- 477
		local pulse = 0.85 + 0.15 * math.sin(time * 6) -- 478
		fgGlow:drawRing( -- 479
			Vec2(lx, ly), -- 479
			8, -- 479
			11, -- 479
			Color(0, 0, 0, 0), -- 479
			1.6, -- 479
			toColor(arcCol, activeAim and 245 or 165) -- 479
		) -- 479
		if isBrick then -- 479
			fgGlow:drawRing( -- 481
				Vec2(lx, ly), -- 481
				28 * pulse, -- 481
				30 * pulse, -- 481
				Color(0, 0, 0, 0), -- 481
				1.2, -- 481
				toColor(PALETTE.amber, activeAim and 175 or 95) -- 481
			) -- 481
			fillRadialGlow( -- 482
				fgGlow, -- 482
				lx, -- 482
				ly, -- 482
				36, -- 482
				14, -- 482
				Color(242, 188, 96, activeAim and 95 or 48), -- 482
				Color(242, 188, 96, 0), -- 482
				14 -- 482
			) -- 482
		end -- 482
	end -- 482
end -- 383
function PropsRenderer.prototype.drawBottleSprite(self, fgDraw, assets, id, cx, cy, ppu, tilt) -- 487
	local height = math.max(10, ppu * 10.5) -- 494
	if not assets:tryPlace( -- 494
		"prop_bottle", -- 495
		id, -- 495
		cx, -- 495
		cy, -- 495
		height, -- 495
		height, -- 495
		{angle = tilt * 180 / math.pi, layer = 6} -- 495
	) then -- 495
		local dx = math.sin(tilt) * height * 0.4 -- 498
		local dy = math.cos(tilt) * height * 0.5 -- 499
		fgDraw:drawSegment( -- 500
			Vec2(cx - dx, cy - dy), -- 500
			Vec2(cx + dx, cy + dy), -- 500
			height * 0.32, -- 500
			toColor(PALETTE.amber, 225) -- 501
		) -- 501
	end -- 501
end -- 487
return ____exports -- 487