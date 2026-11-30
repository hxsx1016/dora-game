-- [ts]: hud.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter -- 1
local __TS__NumberToFixed = ____lualib.__TS__NumberToFixed -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 8
local Color = ____Dora.Color -- 8
local Rect = ____Dora.Rect -- 8
local Vec2 = ____Dora.Vec2 -- 8
local ____run = require("Script.watch.run") -- 10
local talentNames = ____run.talentNames -- 10
local ____depth = require("Script.watch.depth") -- 11
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 11
local ____escort = require("Script.watch.escort") -- 12
local FEAR_MAX = ____escort.FEAR_MAX -- 12
local ____platform = require("Script.watch.platform") -- 14
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS -- 14
local ____target = require("Script.watch.target") -- 15
local getActiveTarget = ____target.getActiveTarget -- 15
local ____adapter = require("Script.watch.fe.adapter") -- 16
local deriveWorldPrompt = ____adapter.deriveWorldPrompt -- 16
local nearestReadyInteraction = ____adapter.nearestReadyInteraction -- 16
local worldInteractionPoints = ____adapter.worldInteractionPoints -- 16
local ____theme = require("Script.watch.fe.theme") -- 21
local PALETTE = ____theme.PALETTE -- 22
local drawBlossomDot = ____theme.drawBlossomDot -- 23
local drawInteractionDiamond = ____theme.drawInteractionDiamond -- 24
local drawHairline = ____theme.drawHairline -- 25
local drawSilkKeycap = ____theme.drawSilkKeycap -- 26
local drawSilkVeil = ____theme.drawSilkVeil -- 27
local fillRadialGlow = ____theme.fillRadialGlow -- 28
local themeOf = ____theme.themeOf -- 29
local toColor = ____theme.toColor -- 30
local visualTextWidth = ____theme.visualTextWidth -- 31
____exports.HudRenderer = __TS__Class() -- 34
local HudRenderer = ____exports.HudRenderer -- 34
HudRenderer.name = "HudRenderer" -- 34
function HudRenderer.prototype.____constructor(self) -- 34
	self.ghostHp = 3 -- 36
	self.time = 0 -- 37
	self.talentSelected = 0 -- 39
	self.roguelikeUiHandled = false -- 41
end -- 34
function HudRenderer.prototype.reset(self, p) -- 45
	self.ghostHp = p ~= nil and p.hp or 3 -- 46
	self.talentSelected = 0 -- 47
end -- 45
function HudRenderer.prototype.update(self, dt, p) -- 50
	self.time = self.time + dt -- 51
	if self.ghostHp > p.hp then -- 51
		self.ghostHp = math.max(p.hp, self.ghostHp - dt * 1.45) -- 53
	else -- 53
		self.ghostHp = p.hp -- 55
	end -- 55
end -- 50
function HudRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, p, cam, vfx, letterboxFrac, uiScale, assistHintsEnabled, suppressReticle, inputMode, gamepadLayout, safe, retryHoldProgress, touchOverlayVisible, discovery) -- 59
	if assistHintsEnabled == nil then -- 59
		assistHintsEnabled = false -- 70
	end -- 70
	if suppressReticle == nil then -- 70
		suppressReticle = false -- 71
	end -- 71
	if inputMode == nil then -- 71
		inputMode = "kbm" -- 72
	end -- 72
	if gamepadLayout == nil then -- 72
		gamepadLayout = "xbox" -- 73
	end -- 73
	if safe == nil then -- 73
		safe = ZERO_SAFE_INSETS -- 74
	end -- 74
	if retryHoldProgress == nil then -- 74
		retryHoldProgress = 0 -- 75
	end -- 75
	if touchOverlayVisible == nil then -- 75
		touchOverlayVisible = false -- 76
	end -- 76
	local w = cam.viewW / uiScale -- 79
	local h = cam.viewH / uiScale -- 80
	local hudAlpha = math.max(0, 1 - letterboxFrac * 1.15) -- 81
	if hudAlpha > 0.05 then -- 81
		if p.childMode then -- 81
			self:drawChildStatus( -- 85
				uiDraw, -- 85
				uiInkDraw, -- 85
				uiArt, -- 85
				texts, -- 85
				p, -- 85
				h, -- 85
				hudAlpha, -- 85
				assistHintsEnabled, -- 85
				inputMode, -- 85
				gamepadLayout, -- 85
				safe -- 85
			) -- 85
		else -- 85
			self:drawSoldierStatus( -- 87
				uiDraw, -- 87
				uiInkDraw, -- 87
				uiArt, -- 87
				texts, -- 87
				p, -- 87
				h, -- 87
				hudAlpha, -- 87
				assistHintsEnabled, -- 87
				inputMode, -- 87
				gamepadLayout, -- 87
				safe -- 87
			) -- 87
		end -- 87
		self:drawChapterBadge( -- 90
			uiDraw, -- 90
			uiArt, -- 90
			texts, -- 90
			p, -- 90
			w, -- 90
			h, -- 90
			hudAlpha, -- 90
			inputMode, -- 90
			safe, -- 90
			touchOverlayVisible -- 90
		) -- 90
		self:drawContextualObjective( -- 91
			uiDraw, -- 91
			uiInkDraw, -- 91
			uiArt, -- 91
			texts, -- 91
			p, -- 91
			w, -- 91
			h, -- 91
			hudAlpha, -- 91
			assistHintsEnabled, -- 91
			inputMode, -- 91
			gamepadLayout, -- 91
			safe -- 91
		) -- 91
		local points = worldInteractionPoints(p) -- 93
		if discovery ~= nil and not p.reloadOpen and not p.craftBench.active and p.wantRoom == "" and p.caughtT <= 0 then -- 93
			points[#points + 1] = discovery -- 94
		end -- 94
		local visible = __TS__ArrayFilter( -- 95
			points, -- 95
			function(____, pr) -- 95
				local pt = cam:worldToScreen(pr.x, pr.y, pr.depth) -- 96
				return pt.x >= 14 and pt.x <= cam.viewW - 14 and pt.y >= 14 and pt.y <= cam.viewH - 14 -- 97
			end -- 95
		) -- 95
		local ready = nearestReadyInteraction(p, visible) -- 99
		for ____, pr in ipairs(visible) do -- 100
			local pt = cam:worldToScreen(pr.x, pr.y, pr.depth) -- 101
			drawInteractionDiamond( -- 102
				uiInkDraw, -- 102
				pt.x / uiScale, -- 102
				pt.y / uiScale, -- 102
				pr.ready, -- 102
				hudAlpha -- 102
			) -- 102
		end -- 102
		if ready ~= nil or assistHintsEnabled then -- 102
			local prompt = ready or deriveWorldPrompt(p) -- 105
			if prompt ~= nil then -- 105
				local adapted = { -- 107
					x = prompt.x, -- 108
					y = prompt.y, -- 109
					keyTag = getActiveTarget():adaptWorldKeyTag(prompt.keyTag, inputMode, gamepadLayout), -- 110
					label = prompt.label, -- 111
					urgent = prompt.urgent, -- 112
					progress = prompt.progress -- 113
				} -- 113
				self:drawWorldPrompts( -- 115
					uiDraw, -- 115
					uiInkDraw, -- 115
					uiArt, -- 115
					texts, -- 115
					{adapted}, -- 115
					cam, -- 115
					hudAlpha, -- 115
					uiScale, -- 115
					safe, -- 115
					ready -- 115
				) -- 115
			end -- 115
		end -- 115
		if vfx.deflectFlash > 0.25 then -- 115
			local dx = cam:sx(vfx.deflectX) / uiScale -- 120
			local dy = cam:sy(vfx.deflectY) / uiScale + 34 + (1 - vfx.deflectFlash) * 16 -- 121
			texts:put( -- 122
				"sm", -- 122
				"掩体挡下", -- 122
				dx, -- 122
				dy, -- 122
				toColor(PALETTE.textBright), -- 122
				0.5, -- 122
				0.5, -- 122
				"Center", -- 122
				2, -- 122
				vfx.deflectFlash, -- 122
				0.1 -- 122
			) -- 122
		end -- 122
	end -- 122
	if retryHoldProgress > 0.02 then -- 122
		local cx = w * 0.5 -- 128
		local cy = h - 32 - safe.top -- 129
		local bw = 220 -- 130
		drawSilkVeil( -- 131
			uiDraw, -- 131
			uiArt, -- 131
			"hud_retry_hold_veil", -- 131
			cx, -- 131
			cy, -- 131
			bw + 60, -- 131
			34, -- 131
			PALETTE.inkWarm, -- 131
			0.84, -- 131
			2 -- 131
		) -- 131
		texts:put( -- 132
			"xs", -- 132
			"长按 BACK 重试检查点", -- 132
			cx, -- 132
			cy + 7, -- 132
			toColor(PALETTE.amberCore), -- 132
			0.5, -- 132
			0.5, -- 132
			"Center", -- 132
			1, -- 132
			0.96, -- 132
			0.08 -- 132
		) -- 132
		local x0 = cx - bw * 0.44 -- 133
		local x1 = cx + bw * 0.44 -- 134
		uiInkDraw:drawSegment( -- 135
			Vec2(x0, cy - 8), -- 135
			Vec2(x1, cy - 8), -- 135
			1.4, -- 135
			toColor(PALETTE.silkDim, 120) -- 135
		) -- 135
		uiInkDraw:drawSegment( -- 136
			Vec2(x0, cy - 8), -- 136
			Vec2( -- 136
				x0 + (x1 - x0) * math.min(1, retryHoldProgress), -- 136
				cy - 8 -- 136
			), -- 136
			2.8, -- 136
			toColor(PALETTE.rouge, 235) -- 136
		) -- 136
	end -- 136
	if not suppressReticle then -- 136
		self:drawReticleOverlay( -- 140
			uiInkDraw, -- 140
			uiArt, -- 140
			uiGlow, -- 140
			p, -- 140
			cam, -- 140
			vfx, -- 140
			letterboxFrac, -- 140
			uiScale, -- 140
			inputMode == "touch" -- 140
		) -- 140
	end -- 140
end -- 59
function HudRenderer.prototype.talentCardRects(self, w, h, count, touchMode, safeTop) -- 145
	if touchMode == nil then -- 145
		touchMode = false -- 145
	end -- 145
	if safeTop == nil then -- 145
		safeTop = 0 -- 145
	end -- 145
	if self.talentRectProvider ~= nil then -- 145
		return self:talentRectProvider( -- 147
			w, -- 147
			h, -- 147
			count, -- 147
			touchMode, -- 147
			safeTop -- 147
		) -- 147
	end -- 147
	local out = {} -- 149
	if count <= 0 then -- 149
		return out -- 151
	end -- 151
	local cardW = touchMode and 212 or 204 -- 153
	local cardH = touchMode and 50 or 38 -- 154
	local gap = 14 -- 155
	local totalW = count * cardW + (count - 1) * gap -- 156
	local startX = (w - totalW) * 0.5 -- 157
	local y = h - (touchMode and 132 or 120) - safeTop -- 158
	local i = 0 -- 159
	do -- 159
		i = 0 -- 160
		while i < count do -- 160
			out[#out + 1] = Rect(startX + i * (cardW + gap), y, cardW, cardH) -- 161
			i = i + 1 -- 160
		end -- 160
	end -- 160
	return out -- 163
end -- 145
function HudRenderer.prototype.drawReticleOverlay(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, letterboxFrac, uiScale, touchMode) -- 167
	if touchMode == nil then -- 167
		touchMode = false -- 176
	end -- 176
	if not p.paused and letterboxFrac < 0.5 and not p.gripping and p.escort.state ~= "calming" and not p.gateNeedConfirm and p.phase ~= "prologue-give" then -- 176
		self:drawReticle( -- 180
			uiInkDraw, -- 180
			uiArt, -- 180
			uiGlow, -- 180
			p, -- 180
			cam, -- 180
			vfx, -- 180
			uiScale, -- 180
			touchMode -- 180
		) -- 180
	end -- 180
end -- 167
function HudRenderer.prototype.drawSoldierStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 184
	local bx = 28 + safe.left -- 197
	local by = h - 72 - safe.top -- 198
	local lowHp = p.hp <= 1 -- 199
	local segCount = math.max(1, p.maxHp) -- 201
	local segW = segCount >= 5 and 42 or 54 -- 202
	local segH = 9 -- 203
	local gap = segCount >= 5 and 6 or 8 -- 204
	local veilW = math.max(340, 124 + segCount * (segW + gap)) -- 205
	drawSilkVeil( -- 206
		uiDraw, -- 206
		uiArt, -- 206
		"hud_soldier_veil", -- 206
		bx + veilW * 0.44, -- 206
		by + 24, -- 206
		veilW, -- 206
		56, -- 206
		PALETTE.inkWash, -- 206
		0.62 * alpha, -- 206
		-1 -- 206
	) -- 206
	texts:put( -- 207
		"md", -- 207
		"戍", -- 207
		bx + 16, -- 207
		by + 25, -- 207
		toColor(lowHp and PALETTE.rouge or PALETTE.cyanCore), -- 207
		0.5, -- 207
		0.5, -- 207
		"Center", -- 207
		0, -- 207
		alpha, -- 207
		0.1 -- 207
	) -- 207
	uiInkDraw:drawSegment( -- 208
		Vec2(bx + 32, by + 9), -- 208
		Vec2(bx + 32, by + 40), -- 208
		0.8, -- 208
		toColor(PALETTE.silkDim, 130 * alpha) -- 208
	) -- 208
	texts:put( -- 209
		"xs", -- 209
		"周戍 · 体力", -- 209
		bx + 44, -- 209
		by + 36, -- 209
		toColor(PALETTE.textMid), -- 209
		0, -- 209
		0.5, -- 209
		"Left", -- 209
		1.4, -- 209
		alpha, -- 209
		0.08 -- 209
	) -- 209
	local barX = bx + 44 -- 211
	local barY = by + 16 -- 212
	local i = 0 -- 214
	do -- 214
		i = 0 -- 215
		while i < segCount do -- 215
			local sx = barX + i * (segW + gap) -- 216
			local scx = sx + segW * 0.5 -- 217
			if not uiArt:tryPlace( -- 217
				"ink_bamboo_slot", -- 218
				"hp_slot_" .. tostring(i), -- 218
				scx, -- 218
				barY, -- 218
				segW, -- 218
				segH, -- 218
				{ -- 218
					color = toColor(PALETTE.silkDim), -- 219
					opacity = 0.72 * alpha, -- 219
					layer = 1 -- 219
				} -- 219
			) then -- 219
				uiInkDraw:drawRect( -- 221
					Rect(sx, barY - 3, segW, 6), -- 221
					Color(0, 0, 0, 0), -- 221
					0.8, -- 221
					toColor(PALETTE.silkDim, 145 * alpha) -- 221
				) -- 221
			end -- 221
			if self.ghostHp > i and self.ghostHp > p.hp then -- 221
				local frac = math.min(1, self.ghostHp - i) -- 224
				uiInkDraw:drawRect( -- 225
					Rect(sx + 3, barY - 2, (segW - 6) * frac, 4), -- 225
					toColor(PALETTE.crimsonCore, 150 * alpha) -- 225
				) -- 225
			end -- 225
			if p.hp > i then -- 225
				local pulse = lowHp and 0.72 + 0.28 * math.sin(self.time * 7) or 1 -- 228
				local fillCol = lowHp and PALETTE.rouge or PALETTE.moonPale -- 229
				if not uiArt:tryPlace( -- 229
					"ink_bamboo_slip", -- 230
					"hp_fill_" .. tostring(i), -- 230
					scx, -- 230
					barY, -- 230
					segW, -- 230
					segH, -- 230
					{ -- 230
						color = toColor(fillCol), -- 231
						opacity = 0.94 * alpha * pulse, -- 231
						layer = 2 -- 231
					} -- 231
				) then -- 231
					uiInkDraw:drawRect( -- 233
						Rect(sx + 2, barY - 2.5, segW - 4, 5), -- 233
						toColor(fillCol, 230 * alpha * pulse) -- 233
					) -- 233
				end -- 233
			end -- 233
			i = i + 1 -- 215
		end -- 215
	end -- 215
	local covX = barX + segCount * (segW + gap) + 6 -- 238
	local hasAliveEnemy = false -- 239
	do -- 239
		i = 0 -- 240
		while i < #p.enemies do -- 240
			if p.enemies[i + 1].alive then -- 240
				hasAliveEnemy = true -- 242
				break -- 243
			end -- 243
			i = i + 1 -- 240
		end -- 240
	end -- 240
	if p.coverHug then -- 240
		if hasAliveEnemy and not p.coverBlocking then -- 240
			uiInkDraw:drawRect( -- 248
				Rect(covX, barY - 9, 72, 18), -- 248
				toColor(PALETTE.inkWarm, 185 * alpha), -- 248
				0.8, -- 248
				toColor(PALETTE.amber, 200 * alpha) -- 248
			) -- 248
			texts:put( -- 249
				"xs", -- 249
				"背向掩体", -- 249
				covX + 36, -- 249
				barY, -- 249
				toColor(PALETTE.amberCore), -- 249
				0.5, -- 249
				0.5, -- 249
				"Center", -- 249
				0.6, -- 249
				alpha, -- 249
				0 -- 249
			) -- 249
		else -- 249
			uiInkDraw:drawRect( -- 251
				Rect(covX, barY - 9, 54, 18), -- 251
				toColor(PALETTE.cyanDim, 165 * alpha), -- 251
				0.8, -- 251
				toColor(PALETTE.cyanCore, 180 * alpha) -- 251
			) -- 251
			texts:put( -- 252
				"xs", -- 252
				"掩体中", -- 252
				covX + 27, -- 252
				barY, -- 252
				toColor(PALETTE.textBright), -- 252
				0.5, -- 252
				0.5, -- 252
				"Center", -- 252
				0.6, -- 252
				alpha, -- 252
				0 -- 252
			) -- 252
		end -- 252
	elseif assistHintsEnabled and p.coverNear then -- 252
		uiInkDraw:drawRect( -- 255
			Rect(covX, barY - 9, 54, 18), -- 255
			Color( -- 255
				14, -- 255
				17, -- 255
				25, -- 255
				math.floor(150 * alpha + 0.5) -- 255
			), -- 255
			0.8, -- 255
			toColor(PALETTE.silkLine, 165 * alpha) -- 255
		) -- 255
		texts:put( -- 256
			"xs", -- 256
			"可贴靠", -- 256
			covX + 27, -- 256
			barY, -- 256
			toColor(PALETTE.textMid), -- 256
			0.5, -- 256
			0.5, -- 256
			"Center", -- 256
			0.6, -- 256
			alpha, -- 256
			0.08 -- 256
		) -- 256
	end -- 256
	local ____p_isCampaign_5 = p.isCampaign -- 259
	if ____p_isCampaign_5 then -- 259
		local ____opt_0 = p.room.campaign -- 259
		local ____temp_4 = (____opt_0 and ____opt_0.chapter) == "S" -- 259
		if not ____temp_4 then -- 259
			local ____opt_2 = p.room.campaign -- 259
			____temp_4 = (____opt_2 and ____opt_2.chapter) == "C" -- 259
		end -- 259
		____p_isCampaign_5 = ____temp_4 -- 259
	end -- 259
	local showCampaignFear = ____p_isCampaign_5 and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming") -- 259
	if p.room.key == "prologue" or p.room.key == "street" or p.room.key == "checkpoint" or showCampaignFear then -- 259
		local subY = by - 24 -- 262
		local frozen = p.escort.state == "frozen" -- 263
		local calming = p.escort.state == "calming" -- 264
		drawSilkVeil( -- 266
			uiDraw, -- 266
			uiArt, -- 266
			"hud_fear_veil", -- 266
			bx + 126, -- 266
			subY + 6, -- 266
			260, -- 266
			30, -- 266
			frozen and PALETTE.inkWarm or PALETTE.inkWash, -- 266
			0.64 * alpha, -- 266
			-1 -- 266
		) -- 266
		texts:put( -- 267
			"xs", -- 267
			"小满 · 惊惧", -- 267
			bx + 14, -- 267
			subY + 6, -- 267
			toColor(frozen and PALETTE.crimsonCore or PALETTE.textMid), -- 267
			0, -- 267
			0.5, -- 267
			"Left", -- 267
			1, -- 267
			alpha, -- 267
			0.08 -- 267
		) -- 267
		local k = 0 -- 269
		do -- 269
			k = 0 -- 270
			while k < FEAR_MAX do -- 270
				local dx = bx + 114 + k * 20 -- 271
				local dy = subY + 6 -- 272
				local lit = k < p.escort.fear -- 273
				local dc = frozen and PALETTE.rouge or PALETTE.amber -- 274
				uiArt:tryPlace( -- 275
					"ink_enso_fine", -- 275
					"fear_ring_" .. tostring(k), -- 275
					dx, -- 275
					dy, -- 275
					14, -- 275
					14, -- 275
					{ -- 275
						color = toColor(lit and dc or PALETTE.silkLine), -- 276
						opacity = (lit and 0.92 or 0.64) * alpha, -- 276
						layer = 2 -- 276
					} -- 276
				) -- 276
				if lit then -- 276
					drawBlossomDot( -- 279
						uiInkDraw, -- 279
						uiArt, -- 279
						"fear_dot_" .. tostring(k), -- 279
						dx, -- 279
						dy, -- 279
						10, -- 279
						dc, -- 279
						0.96 * alpha, -- 279
						3 -- 279
					) -- 279
				end -- 279
				k = k + 1 -- 270
			end -- 270
		end -- 270
		if frozen then -- 270
			local pulse = 0.65 + 0.35 * math.sin(self.time * 7) -- 284
			if assistHintsEnabled then -- 284
				local calmKey = getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) -- 286
				local keyW = math.max( -- 287
					22, -- 287
					visualTextWidth(calmKey, 15) + 10 -- 287
				) -- 287
				drawSilkKeycap( -- 288
					uiInkDraw, -- 288
					texts, -- 288
					bx + 170, -- 288
					subY - 5, -- 288
					keyW, -- 288
					22, -- 288
					calmKey, -- 288
					PALETTE.rouge, -- 288
					alpha * pulse, -- 288
					true -- 288
				) -- 288
				texts:put( -- 289
					"xs", -- 289
					"轻敲安抚", -- 289
					bx + 176 + keyW, -- 289
					subY + 6, -- 289
					toColor(PALETTE.crimsonCore), -- 289
					0, -- 289
					0.5, -- 289
					"Left", -- 289
					0.8, -- 289
					alpha * pulse, -- 289
					0.08 -- 289
				) -- 289
			else -- 289
				texts:put( -- 291
					"xs", -- 291
					"受惊停步", -- 291
					bx + 172, -- 291
					subY + 6, -- 291
					toColor(PALETTE.crimsonCore), -- 291
					0, -- 291
					0.5, -- 291
					"Left", -- 291
					0.8, -- 291
					alpha * pulse, -- 291
					0.08 -- 291
				) -- 291
			end -- 291
		elseif calming then -- 291
			texts:put( -- 294
				"xs", -- 294
				"轻敲安抚中", -- 294
				bx + 172, -- 294
				subY + 6, -- 294
				toColor(PALETTE.emerald), -- 294
				0, -- 294
				0.5, -- 294
				"Left", -- 294
				0.8, -- 294
				alpha, -- 294
				0.08 -- 294
			) -- 294
		end -- 294
	end -- 294
	if not self.roguelikeUiHandled then -- 294
		local ranks = p:getStoryTalentRanks() -- 299
		if ranks ~= nil then -- 299
			local parts = {} -- 301
			if ranks.vitality > 0 then -- 301
				parts[#parts + 1] = "厚甲" .. tostring(ranks.vitality) -- 302
			end -- 302
			if ranks.focus > 0 then -- 302
				parts[#parts + 1] = "凝神" .. tostring(ranks.focus) -- 303
			end -- 303
			if ranks.guard > 0 then -- 303
				parts[#parts + 1] = "护身" .. tostring(ranks.guard) -- 304
			end -- 304
			if ranks.salvage > 0 then -- 304
				parts[#parts + 1] = "拾料" .. tostring(ranks.salvage) -- 305
			end -- 305
			if #parts > 0 then -- 305
				local subY = by - 22 -- 307
				local txt = "本领 · " .. table.concat(parts, " · ") -- 308
				drawSilkVeil( -- 309
					uiDraw, -- 309
					uiArt, -- 309
					"hud_talent_ranks_veil", -- 309
					bx + 126, -- 309
					subY + 6, -- 309
					260, -- 309
					26, -- 309
					PALETTE.inkWash, -- 309
					0.56 * alpha, -- 309
					-1 -- 309
				) -- 309
				texts:put( -- 310
					"xs", -- 310
					txt, -- 310
					bx + 14, -- 310
					subY + 6, -- 310
					toColor(PALETTE.amberCore), -- 310
					0, -- 310
					0.5, -- 310
					"Left", -- 310
					0.8, -- 310
					alpha, -- 310
					0.08 -- 310
				) -- 310
			end -- 310
		elseif p.isCampaign and p.room.campaign ~= nil and (p.room.campaign.chapter == "S" or p.room.campaign.chapter == "C") then -- 310
			local inv = p.run.inventory -- 313
			local items = {} -- 314
			if inv.shield > 0 then -- 314
				items[#items + 1] = "残盾" .. tostring(inv.shield) -- 315
			end -- 315
			if inv.wedge > 0 then -- 315
				items[#items + 1] = "木楔" .. tostring(inv.wedge) -- 316
			end -- 316
			if inv.ammo > 0 then -- 316
				items[#items + 1] = "弹包" .. tostring(inv.ammo) -- 317
			end -- 317
			if inv.scrap > 0 then -- 317
				items[#items + 1] = "木料" .. tostring(inv.scrap) -- 318
			end -- 318
			local companionText = p.run.joined and "小满同行" or "小满等待" -- 319
			local summary = #items > 0 and (companionText .. " · ") .. table.concat(items, " ") or companionText -- 320
			local subY = by - 22 -- 321
			drawSilkVeil( -- 322
				uiDraw, -- 322
				uiArt, -- 322
				"hud_camp_veil", -- 322
				bx + 126, -- 322
				subY + 6, -- 322
				260, -- 322
				26, -- 322
				PALETTE.inkWash, -- 322
				0.54 * alpha, -- 322
				-1 -- 322
			) -- 322
			texts:put( -- 323
				"xs", -- 323
				summary, -- 323
				bx + 14, -- 323
				subY + 6, -- 323
				toColor(p.run.joined and PALETTE.cyanCore or PALETTE.amberCore), -- 323
				0, -- 323
				0.5, -- 323
				"Left", -- 323
				0.8, -- 323
				alpha, -- 323
				0.08 -- 323
			) -- 323
		end -- 323
	end -- 323
end -- 184
function HudRenderer.prototype.drawChildStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 328
	local bx = 28 + safe.left -- 341
	local by = h - 68 - safe.top -- 342
	local alert = p.scavChase or p.dogState == "chase" or p.dogState == "ear" or p.scavSee > 0 -- 343
	local leadCol = alert and PALETTE.rouge or (p.player.crouch and PALETTE.emerald or PALETTE.amberCore) -- 344
	drawSilkVeil( -- 346
		uiDraw, -- 346
		uiArt, -- 346
		"hud_child_veil", -- 346
		bx + 144, -- 346
		by + 22, -- 346
		316, -- 346
		48, -- 346
		alert and PALETTE.inkWarm or PALETTE.inkWash, -- 346
		0.58 * alpha, -- 346
		-1 -- 346
	) -- 346
	texts:put( -- 347
		"md", -- 347
		alert and "危" or "满", -- 347
		bx + 16, -- 347
		by + 22, -- 347
		toColor(leadCol), -- 347
		0.5, -- 347
		0.5, -- 347
		"Center", -- 347
		0, -- 347
		alpha, -- 347
		0.1 -- 347
	) -- 347
	uiInkDraw:drawSegment( -- 348
		Vec2(bx + 32, by + 7), -- 348
		Vec2(bx + 32, by + 37), -- 348
		0.8, -- 348
		toColor(PALETTE.silkDim, 130 * alpha) -- 348
	) -- 348
	texts:put( -- 349
		"xs", -- 349
		"小满 · 潜行", -- 349
		bx + 44, -- 349
		by + 33, -- 349
		toColor(PALETTE.amberCore), -- 349
		0, -- 349
		0.5, -- 349
		"Left", -- 349
		1.4, -- 349
		alpha, -- 349
		0.08 -- 349
	) -- 349
	local posture = assistHintsEnabled and "轻步前行 · 保持隐蔽" or "轻步前行" -- 351
	local col = PALETTE.textMid -- 352
	if alert then -- 352
		posture = (p.scavChase or p.dogState == "chase") and (assistHintsEnabled and "已被发现 · 速寻隐蔽" or "已被发现") or (assistHintsEnabled and "引起警觉 · 停步蹲伏" or "引起警觉") -- 354
		col = PALETTE.crimsonCore -- 357
	elseif p.player.crouch then -- 357
		posture = assistHintsEnabled and "低姿伏行 · 匿迹于影" or "低姿伏行" -- 359
		col = PALETTE.emerald -- 360
	elseif p.hasBottle then -- 360
		posture = assistHintsEnabled and getActiveTarget():adaptHintSentence("手持陶瓶 · 按住 [F] 瞄投", inputMode, gamepadLayout) or "手持陶瓶" -- 362
		col = PALETTE.amberCore -- 365
	end -- 365
	texts:put( -- 367
		"xs", -- 367
		posture, -- 367
		bx + 44, -- 367
		by + 12, -- 367
		toColor(col), -- 367
		0, -- 367
		0.5, -- 367
		"Left", -- 367
		0.6, -- 367
		alpha, -- 367
		0.08 -- 367
	) -- 367
end -- 328
function HudRenderer.prototype.drawChapterBadge(self, uiDraw, uiArt, texts, p, w, h, alpha, inputMode, safe, touchOverlayVisible) -- 370
	local theme = themeOf(p.room.key) -- 382
	local rx = w - 32 - safe.right - (touchOverlayVisible and 208 or 0) -- 383
	local cy = h - 44 - safe.top -- 384
	local pauseTip = inputMode == "gamepad" and "START 暂歇" or "Esc 暂歇" -- 385
	drawSilkVeil( -- 387
		uiDraw, -- 387
		uiArt, -- 387
		"hud_chap_veil", -- 387
		rx - 82, -- 387
		cy, -- 387
		240, -- 387
		44, -- 387
		PALETTE.inkWash, -- 387
		0.44 * alpha, -- 387
		-1 -- 387
	) -- 387
	texts:put( -- 388
		"xs", -- 388
		(theme.numeralZh .. " · ") .. theme.titleZh, -- 388
		rx, -- 388
		touchOverlayVisible and cy or cy + 9, -- 388
		toColor(PALETTE.textBright), -- 388
		1, -- 388
		0.5, -- 388
		"Right", -- 388
		1.2, -- 388
		alpha, -- 388
		0.08 -- 388
	) -- 388
	if not touchOverlayVisible then -- 388
		texts:put( -- 390
			"xs", -- 390
			pauseTip, -- 390
			rx, -- 390
			cy - 11, -- 390
			toColor(PALETTE.textDim), -- 390
			1, -- 390
			0.5, -- 390
			"Right", -- 390
			1, -- 390
			0.78 * alpha, -- 390
			0.08 -- 390
		) -- 390
	end -- 390
end -- 370
function HudRenderer.prototype.drawContextualObjective(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 394
	local touchMode = inputMode == "touch" -- 408
	local talentOffers = p:getStoryTalentOffers() -- 409
	if not self.roguelikeUiHandled and #talentOffers > 0 and not p.craftBench.active and not p.reloadOpen then -- 409
		local boxes = self:talentCardRects( -- 411
			w, -- 411
			h, -- 411
			#talentOffers, -- 411
			touchMode, -- 411
			safe.top -- 411
		) -- 411
		local cx = w * 0.5 -- 412
		local titleY = h - 54 - safe.top -- 413
		local talentHint = inputMode == "gamepad" and "护送本领三选一 · LB/RB 择项 · L3 确认或点选" or (touchMode and "护送本领三选一 · 轻触卡面习得" or "护送本领三选一 · 按 1 / 2 / 3 或点击习得") -- 414
		drawSilkVeil( -- 419
			uiDraw, -- 419
			uiArt, -- 419
			"hud_talent_head_veil", -- 419
			cx, -- 419
			titleY, -- 419
			410, -- 419
			26, -- 419
			PALETTE.inkWash, -- 419
			0.72 * alpha, -- 419
			-1 -- 419
		) -- 419
		drawHairline( -- 420
			uiInkDraw, -- 420
			uiArt, -- 420
			"hud_talent_head_line", -- 420
			cx, -- 420
			titleY + 13, -- 420
			330, -- 420
			PALETTE.amber, -- 420
			0.52 * alpha, -- 420
			true, -- 420
			2 -- 420
		) -- 420
		texts:put( -- 421
			"xs", -- 421
			talentHint, -- 421
			cx, -- 421
			titleY, -- 421
			toColor(PALETTE.amberCore), -- 421
			0.5, -- 421
			0.5, -- 421
			"Center", -- 421
			1.2, -- 421
			alpha, -- 421
			0.08 -- 421
		) -- 421
		local ti = 0 -- 423
		do -- 423
			ti = 0 -- 424
			while ti < #talentOffers do -- 424
				local box = boxes[ti + 1] -- 425
				local bx = box.x -- 426
				local by = box.y -- 427
				local bh = box.height -- 428
				local cy = by + bh * 0.5 -- 429
				local gpFocus = inputMode == "gamepad" and ti == self.talentSelected -- 430
				local borderCol = gpFocus and PALETTE.rouge or PALETTE.amber -- 431
				uiDraw:drawRect( -- 432
					box, -- 433
					toColor( -- 434
						gpFocus and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 434
						math.floor((gpFocus and 235 or 215) * alpha + 0.5) -- 434
					), -- 434
					gpFocus and 1.5 or 0.9, -- 435
					toColor( -- 436
						borderCol, -- 436
						math.floor((gpFocus and 235 or 185) * alpha + 0.5) -- 436
					) -- 436
				) -- 436
				if inputMode == "kbm" then -- 436
					drawSilkKeycap( -- 439
						uiInkDraw, -- 439
						texts, -- 439
						bx + 8, -- 439
						cy - 11, -- 439
						22, -- 439
						22, -- 439
						"" .. tostring(ti + 1), -- 439
						borderCol, -- 439
						alpha, -- 439
						true -- 439
					) -- 439
					texts:put( -- 440
						"xs", -- 440
						talentNames[talentOffers[ti + 1]], -- 440
						bx + 38, -- 440
						cy, -- 440
						toColor(PALETTE.textBright), -- 440
						0, -- 440
						0.5, -- 440
						"Left", -- 440
						0.6, -- 440
						alpha, -- 440
						0.08 -- 440
					) -- 440
				else -- 440
					drawBlossomDot( -- 442
						uiInkDraw, -- 442
						uiArt, -- 442
						"hud_talent_dot_" .. tostring(ti), -- 442
						bx + 18, -- 442
						cy, -- 442
						gpFocus and 12 or 8, -- 442
						borderCol, -- 442
						alpha, -- 442
						4 -- 442
					) -- 442
					texts:put( -- 443
						"xs", -- 443
						talentNames[talentOffers[ti + 1]], -- 443
						bx + 34, -- 443
						cy, -- 443
						toColor(PALETTE.textBright), -- 443
						0, -- 443
						0.5, -- 443
						"Left", -- 443
						0.6, -- 443
						alpha, -- 443
						0.08 -- 443
					) -- 443
				end -- 443
				ti = ti + 1 -- 424
			end -- 424
		end -- 424
	end -- 424
	if p.room.key == "gate" and p.room.story ~= nil and p.room.story.gate ~= nil then -- 424
		local g = p.room.story.gate -- 452
		if p.phase == "gate-wait" or p.phase == "gate-hand" then -- 452
			local bw = 400 -- 454
			local cx = w * 0.5 -- 455
			local by = h - 64 - safe.top -- 456
			local tied = p.phase == "gate-hand" -- 457
			local ratio = tied and 1 or math.max( -- 458
				0, -- 458
				math.min( -- 458
					1, -- 458
					p.handTicks / math.max(1, p.handNeedTicks) -- 458
				) -- 458
			) -- 458
			local holdInteractKey = getActiveTarget():adaptWorldKeyTag("按住 E", inputMode, gamepadLayout) -- 459
			local reholdInteractKey = getActiveTarget():adaptWorldKeyTag("松开再按住 E", inputMode, gamepadLayout) -- 460
			local label = tied and "我们走吧。" or (p.handTicks > 0 and (("牵起小满 · " .. tostring(p.handTicks)) .. " / ") .. tostring(p.handNeedTicks) or (p.handArmed and holdInteractKey .. " · 把手伸给她" or reholdInteractKey .. " · 把手伸给她")) -- 461
			drawSilkVeil( -- 465
				uiDraw, -- 465
				uiArt, -- 465
				"hud_hand_veil", -- 465
				cx, -- 465
				by + 18, -- 465
				bw + 90, -- 465
				48, -- 465
				PALETTE.inkWash, -- 465
				0.76 * alpha, -- 465
				-1 -- 465
			) -- 465
			drawHairline( -- 466
				uiInkDraw, -- 466
				uiArt, -- 466
				"hud_hand_top", -- 466
				cx, -- 466
				by + 39, -- 466
				bw - 20, -- 466
				PALETTE.amber, -- 466
				0.55 * alpha, -- 466
				false, -- 466
				2 -- 466
			) -- 466
			texts:put( -- 467
				"xs", -- 467
				label, -- 467
				cx, -- 467
				by + 26, -- 467
				toColor(PALETTE.textBright), -- 467
				0.5, -- 467
				0.5, -- 467
				"Center", -- 467
				1.8, -- 467
				alpha, -- 467
				0.08 -- 467
			) -- 467
			local pbw = bw - 80 -- 469
			local pbx = cx - pbw * 0.5 -- 470
			local pby = by + 9 -- 471
			uiInkDraw:drawSegment( -- 472
				Vec2(pbx, pby), -- 472
				Vec2(pbx + pbw, pby), -- 472
				1.4, -- 472
				toColor(PALETTE.silkDim, 115 * alpha) -- 472
			) -- 472
			if ratio > 0.002 then -- 472
				uiInkDraw:drawSegment( -- 474
					Vec2(pbx, pby), -- 474
					Vec2(pbx + pbw * ratio, pby), -- 474
					2.8, -- 474
					toColor(PALETTE.amber, 230 * alpha) -- 474
				) -- 474
				uiInkDraw:drawSegment( -- 475
					Vec2(pbx, pby), -- 475
					Vec2(pbx + pbw * ratio, pby), -- 475
					1, -- 475
					toColor(PALETTE.amberCore, 165 * alpha) -- 475
				) -- 475
			end -- 475
			uiArt:tryPlace( -- 477
				"ink_enso_fine", -- 477
				"hand_knock_1", -- 477
				pbx + pbw * 0.62, -- 477
				pby, -- 477
				11, -- 477
				11, -- 477
				{ -- 477
					color = toColor(PALETTE.amber), -- 478
					opacity = (p.knocks >= 1 and 0.9 or 0.45) * alpha, -- 478
					layer = 3 -- 478
				} -- 478
			) -- 478
			uiArt:tryPlace( -- 480
				"ink_enso_fine", -- 480
				"hand_knock_2", -- 480
				pbx + pbw * 0.72, -- 480
				pby, -- 480
				11, -- 480
				11, -- 480
				{ -- 480
					color = toColor(PALETTE.amber), -- 481
					opacity = (p.knocks >= 2 and 0.9 or 0.45) * alpha, -- 481
					layer = 3 -- 481
				} -- 481
			) -- 481
		end -- 481
		if p.phase == "gate-hold" or p.phase == "gate-idle" then -- 481
			local bw = 400 -- 485
			local cx = w * 0.5 -- 486
			local by = h - 64 - safe.top -- 487
			local ratio = math.max( -- 488
				0, -- 488
				math.min( -- 488
					1, -- 488
					p.gateTick / math.max(1, g.holdTicks) -- 488
				) -- 488
			) -- 488
			local secLeft = math.max(0, (g.holdTicks - p.gateTick) / 60) -- 489
			local secStr = __TS__NumberToFixed(secLeft, 1) -- 490
			drawSilkVeil( -- 492
				uiDraw, -- 492
				uiArt, -- 492
				"hud_gate_veil", -- 492
				cx, -- 492
				by + 18, -- 492
				bw + 90, -- 492
				48, -- 492
				PALETTE.inkWash, -- 492
				0.76 * alpha, -- 492
				-1 -- 492
			) -- 492
			drawHairline( -- 493
				uiInkDraw, -- 493
				uiArt, -- 493
				"hud_gate_top", -- 493
				cx, -- 493
				by + 39, -- 493
				bw - 20, -- 493
				PALETTE.rougeSoft, -- 493
				0.55 * alpha, -- 493
				false, -- 493
				2 -- 493
			) -- 493
			local idleNeedConfirmLabel = assistHintsEnabled and getActiveTarget():adaptHintSentence("绞盘待命 · 按 [E] 重新守门", inputMode, gamepadLayout) or "绞盘待命" -- 495
			local label = p.phase == "gate-idle" and (p.gateNeedConfirm and idleNeedConfirmLabel or "待小满就位 · 绞盘启") or ("城门死守 · 余 " .. secStr) .. " 秒" -- 498
			texts:put( -- 501
				"xs", -- 501
				label, -- 501
				cx, -- 501
				by + 26, -- 501
				toColor(PALETTE.textBright), -- 501
				0.5, -- 501
				0.5, -- 501
				"Center", -- 501
				1.8, -- 501
				alpha, -- 501
				0.08 -- 501
			) -- 501
			local pbw = bw - 80 -- 503
			local pbx = cx - pbw * 0.5 -- 504
			local pby = by + 9 -- 505
			uiInkDraw:drawSegment( -- 506
				Vec2(pbx, pby), -- 506
				Vec2(pbx + pbw, pby), -- 506
				1.4, -- 506
				toColor(PALETTE.silkDim, 115 * alpha) -- 506
			) -- 506
			if ratio > 0.002 then -- 506
				uiInkDraw:drawSegment( -- 508
					Vec2(pbx, pby), -- 508
					Vec2(pbx + pbw * ratio, pby), -- 508
					2.8, -- 508
					toColor(PALETTE.rouge, 230 * alpha) -- 508
				) -- 508
				uiInkDraw:drawSegment( -- 509
					Vec2(pbx, pby), -- 509
					Vec2(pbx + pbw * ratio, pby), -- 509
					1, -- 509
					toColor(PALETTE.crimsonCore, 165 * alpha) -- 509
				) -- 509
			end -- 509
			local waves = {0, 540 / 2700, 900 / 2700, 1500 / 2700} -- 511
			local k = 0 -- 512
			do -- 512
				k = 0 -- 513
				while k < #waves do -- 513
					local wx = pbx + pbw * waves[k + 1] -- 514
					local passed = p.gateSpawned > k -- 515
					if passed then -- 515
						drawBlossomDot( -- 517
							uiInkDraw, -- 517
							uiArt, -- 517
							"gate_wave_" .. tostring(k), -- 517
							wx, -- 517
							pby, -- 517
							10, -- 517
							PALETTE.moonPale, -- 517
							0.92 * alpha, -- 517
							3 -- 517
						) -- 517
					else -- 517
						uiArt:tryPlace( -- 519
							"ink_enso_fine", -- 519
							"gate_wave_" .. tostring(k), -- 519
							wx, -- 519
							pby, -- 519
							11, -- 519
							11, -- 519
							{ -- 519
								color = toColor(PALETTE.rouge), -- 520
								opacity = 0.84 * alpha, -- 520
								layer = 3 -- 520
							} -- 520
						) -- 520
					end -- 520
					k = k + 1 -- 513
				end -- 513
			end -- 513
		end -- 513
		return -- 525
	end -- 525
	if not assistHintsEnabled then -- 525
		return -- 529
	end -- 529
	if p.room.key == "checkpoint" or p.room.key == "outside" then -- 529
		local cx = w * 0.5 -- 532
		local by = h - 44 - safe.top -- 533
		local step1 = p.cartDocked -- 534
		local ____temp_6 -- 535
		if p.room.key == "checkpoint" then -- 535
			____temp_6 = p.gateOpen -- 535
		else -- 535
			____temp_6 = p.checkpoint >= p.room.arch.x1 -- 535
		end -- 535
		local step2 = ____temp_6 -- 535
		local t1 = p.room.key == "checkpoint" and "红布板车入窝" or "上层拉车让拱" -- 536
		local t2 = p.room.key == "checkpoint" and "双人汇合出口" or "蹲伏穿拱赴塔" -- 537
		drawSilkVeil( -- 539
			uiDraw, -- 539
			uiArt, -- 539
			"hud_obj_veil", -- 539
			cx, -- 539
			by, -- 539
			380, -- 539
			34, -- 539
			PALETTE.inkWash, -- 539
			0.58 * alpha, -- 539
			-1 -- 539
		) -- 539
		local x1 = cx - 134 -- 541
		if step1 then -- 541
			drawBlossomDot( -- 543
				uiInkDraw, -- 543
				uiArt, -- 543
				"obj_m1", -- 543
				x1, -- 543
				by, -- 543
				11, -- 543
				PALETTE.emerald, -- 543
				0.94 * alpha, -- 543
				3 -- 543
			) -- 543
		else -- 543
			uiArt:tryPlace( -- 545
				"ink_enso_fine", -- 545
				"obj_m1", -- 545
				x1, -- 545
				by, -- 545
				11, -- 545
				11, -- 545
				{ -- 545
					color = toColor(PALETTE.silkLine), -- 545
					opacity = 0.72 * alpha, -- 545
					layer = 3 -- 545
				} -- 545
			) -- 545
		end -- 545
		texts:put( -- 547
			"xs", -- 547
			t1, -- 547
			x1 + 13, -- 547
			by, -- 547
			toColor(step1 and PALETTE.emerald or PALETTE.textMid), -- 547
			0, -- 547
			0.5, -- 547
			"Left", -- 547
			1, -- 547
			alpha, -- 547
			0.08 -- 547
		) -- 547
		local x2 = cx + 18 -- 549
		if step2 then -- 549
			drawBlossomDot( -- 551
				uiInkDraw, -- 551
				uiArt, -- 551
				"obj_m2", -- 551
				x2, -- 551
				by, -- 551
				11, -- 551
				PALETTE.emerald, -- 551
				0.94 * alpha, -- 551
				3 -- 551
			) -- 551
		else -- 551
			uiArt:tryPlace( -- 553
				"ink_enso_fine", -- 553
				"obj_m2", -- 553
				x2, -- 553
				by, -- 553
				11, -- 553
				11, -- 553
				{ -- 553
					color = toColor(PALETTE.silkDim), -- 553
					opacity = 0.62 * alpha, -- 553
					layer = 3 -- 553
				} -- 553
			) -- 553
		end -- 553
		texts:put( -- 555
			"xs", -- 555
			t2, -- 555
			x2 + 13, -- 555
			by, -- 555
			toColor(step2 and PALETTE.emerald or PALETTE.textDim), -- 555
			0, -- 555
			0.5, -- 555
			"Left", -- 555
			1, -- 555
			alpha, -- 555
			0.08 -- 555
		) -- 555
	end -- 555
end -- 394
function HudRenderer.prototype.drawWorldPrompts(self, uiDraw, uiInkDraw, uiArt, texts, prompts, cam, alpha, uiScale, safe, marked) -- 559
	local bob = math.sin(self.time * 3.4) * 2.8 -- 571
	local viewW = cam.viewW / uiScale -- 572
	local viewH = cam.viewH / uiScale -- 573
	local i = 0 -- 574
	do -- 574
		i = 0 -- 575
		while i < #prompts do -- 575
			local pr = prompts[i + 1] -- 576
			local keyW = math.max( -- 577
				24, -- 577
				visualTextWidth(pr.keyTag, 15) + 16 -- 577
			) -- 577
			local labelW = visualTextWidth(pr.label, 15) -- 578
			local pillW = keyW + labelW + 24 -- 579
			local padX = math.max(115, pillW * 0.5 + 24) -- 580
			local point = cam:worldToScreen(pr.x, pr.y, marked and marked.depth) -- 581
			local sx = math.max( -- 582
				padX + safe.left, -- 582
				math.min(viewW - padX - safe.right, point.x / uiScale) -- 582
			) -- 582
			local markerY = point.y / uiScale -- 583
			local above = marked == nil or markerY + 32 < viewH - 100 - safe.top -- 584
			local sy = math.max( -- 585
				96 + safe.bottom, -- 585
				math.min(viewH - 90 - safe.top, markerY + bob + (marked == nil and 0 or (above and 28 or -32))) -- 585
			) -- 585
			local accent = pr.urgent and PALETTE.rouge or PALETTE.silkLine -- 587
			if marked == nil then -- 587
				uiInkDraw:drawSegment( -- 590
					Vec2(sx, sy - 14), -- 590
					Vec2(sx, sy - 27), -- 590
					0.8, -- 590
					toColor(accent, 135 * alpha) -- 590
				) -- 590
				drawBlossomDot( -- 591
					uiInkDraw, -- 591
					uiArt, -- 591
					"wp_anchor_" .. tostring(i), -- 591
					sx, -- 591
					sy - 28, -- 591
					7, -- 591
					accent, -- 591
					0.85 * alpha, -- 591
					3 -- 591
				) -- 591
			end -- 591
			local px = sx - pillW * 0.5 -- 594
			local py = sy - 12 -- 595
			drawSilkVeil( -- 597
				uiDraw, -- 597
				uiArt, -- 597
				"wp_bg_" .. tostring(i), -- 597
				sx, -- 597
				py + 12, -- 597
				pillW + 40, -- 597
				32, -- 597
				PALETTE.inkWash, -- 597
				0.78 * alpha, -- 597
				0 -- 597
			) -- 597
			drawHairline( -- 598
				uiInkDraw, -- 598
				uiArt, -- 598
				"wp_line_" .. tostring(i), -- 598
				sx, -- 598
				py + 24, -- 598
				pillW + 4, -- 598
				accent, -- 598
				0.45 * alpha, -- 598
				false, -- 598
				2 -- 598
			) -- 598
			drawSilkKeycap( -- 599
				uiInkDraw, -- 599
				texts, -- 599
				px + 2, -- 599
				py + 2, -- 599
				keyW, -- 599
				20, -- 599
				pr.keyTag, -- 599
				accent, -- 599
				alpha, -- 599
				pr.urgent -- 599
			) -- 599
			texts:put( -- 600
				"xs", -- 600
				pr.label, -- 600
				px + keyW + 12, -- 600
				py + 12, -- 600
				toColor(PALETTE.textBright), -- 600
				0, -- 600
				0.5, -- 600
				"Left", -- 600
				0.8, -- 600
				alpha, -- 600
				0.08 -- 600
			) -- 600
			if pr.progress ~= nil and pr.progress > 0 then -- 600
				local start = sx - pillW * 0.42 -- 602
				uiInkDraw:drawSegment( -- 603
					Vec2(start, py - 3), -- 603
					Vec2( -- 603
						start + pillW * 0.84 * math.min(1, pr.progress), -- 603
						py - 3 -- 603
					), -- 603
					1.1, -- 604
					toColor(PALETTE.amberCore, 224 * alpha) -- 604
				) -- 604
			end -- 604
			i = i + 1 -- 575
		end -- 575
	end -- 575
end -- 559
function HudRenderer.prototype.drawReticle(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, uiScale, touchMode) -- 609
	local mx = p.aimX / uiScale -- 619
	local my = p.aimY / uiScale -- 620
	if mx <= 0 and my <= 0 then -- 620
		return -- 622
	end -- 622
	if p.childMode then -- 622
		local aiming = p.room.key == "village" and p.hasBottle -- 626
		if touchMode and (not aiming or p.aimHold <= 0) then -- 626
			return -- 628
		end -- 628
		local col = aiming and PALETTE.amberCore or PALETTE.silkDim -- 630
		uiInkDraw:drawDot( -- 631
			Vec2(mx, my), -- 631
			aiming and 2 or 1.6, -- 631
			toColor(col, aiming and 215 or 120) -- 631
		) -- 631
		if aiming then -- 631
			local sz = p.aimHold > 0 and 32 or 24 -- 633
			uiArt:tryPlace( -- 634
				"ink_enso_fine", -- 634
				"reticle_child", -- 634
				mx, -- 634
				my, -- 634
				sz, -- 634
				sz, -- 634
				{ -- 634
					color = toColor(PALETTE.amberCore), -- 635
					opacity = 0.82, -- 635
					angle = self.time * 24, -- 635
					layer = 5 -- 635
				} -- 635
			) -- 635
		end -- 635
		return -- 638
	end -- 638
	local wAim = cam:screenToWorld(p.aimX, p.aimY) -- 641
	local onEnemy = false -- 642
	local i = 0 -- 643
	do -- 643
		i = 0 -- 644
		while i < #p.enemies do -- 644
			local e = p.enemies[i + 1] -- 645
			local ey = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 646
			if e.alive and math.abs(wAim.x - e.x) <= e.w * 0.85 and wAim.y >= ey - 6 and wAim.y <= ey + e.h + 6 then -- 646
				onEnemy = true -- 648
			end -- 648
			i = i + 1 -- 644
		end -- 644
	end -- 644
	local col = onEnemy and PALETTE.rouge or PALETTE.textBright -- 652
	local gap = (onEnemy and 5.5 or 7) + vfx.crosshairKick * 0.72 -- 653
	local arm = onEnemy and 8.5 or 9.5 -- 654
	local bg = Color(10, 12, 18, 160) -- 655
	uiInkDraw:drawSegment( -- 657
		Vec2(mx - gap - arm, my), -- 657
		Vec2(mx - gap, my), -- 657
		2.1, -- 657
		bg -- 657
	) -- 657
	uiInkDraw:drawSegment( -- 658
		Vec2(mx + gap, my), -- 658
		Vec2(mx + gap + arm, my), -- 658
		2.1, -- 658
		bg -- 658
	) -- 658
	uiInkDraw:drawSegment( -- 659
		Vec2(mx, my - gap - arm), -- 659
		Vec2(mx, my - gap), -- 659
		2.1, -- 659
		bg -- 659
	) -- 659
	uiInkDraw:drawSegment( -- 660
		Vec2(mx, my + gap), -- 660
		Vec2(mx, my + gap + arm), -- 660
		2.1, -- 660
		bg -- 660
	) -- 660
	uiInkDraw:drawSegment( -- 662
		Vec2(mx - gap - arm, my), -- 662
		Vec2(mx - gap, my), -- 662
		1.1, -- 662
		toColor(col, 230) -- 662
	) -- 662
	uiInkDraw:drawSegment( -- 663
		Vec2(mx + gap, my), -- 663
		Vec2(mx + gap + arm, my), -- 663
		1.1, -- 663
		toColor(col, 230) -- 663
	) -- 663
	uiInkDraw:drawSegment( -- 664
		Vec2(mx, my - gap - arm), -- 664
		Vec2(mx, my - gap), -- 664
		1.1, -- 664
		toColor(col, 230) -- 664
	) -- 664
	uiInkDraw:drawSegment( -- 665
		Vec2(mx, my + gap), -- 665
		Vec2(mx, my + gap + arm), -- 665
		1.1, -- 665
		toColor(col, 230) -- 665
	) -- 665
	uiInkDraw:drawDot( -- 666
		Vec2(mx, my), -- 666
		1.8, -- 666
		toColor(onEnemy and PALETTE.crimsonCore or PALETTE.textBright, 240) -- 666
	) -- 666
	if onEnemy then -- 666
		local sz = 30 + math.sin(self.time * 11) * 1.8 -- 669
		uiArt:tryPlace( -- 670
			"ink_enso_fine", -- 670
			"reticle_lock", -- 670
			mx, -- 670
			my, -- 670
			sz, -- 670
			sz, -- 670
			{ -- 670
				color = toColor(PALETTE.rouge), -- 671
				opacity = 0.88, -- 671
				angle = self.time * 38, -- 671
				layer = 5 -- 671
			} -- 671
		) -- 671
		fillRadialGlow( -- 673
			uiGlow, -- 673
			mx, -- 673
			my, -- 673
			16, -- 673
			16, -- 673
			toColor(PALETTE.rouge, 30), -- 673
			Color(182, 58, 56, 0), -- 673
			10 -- 673
		) -- 673
	end -- 673
end -- 609
return ____exports -- 609