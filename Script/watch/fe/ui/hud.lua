-- [ts]: hud.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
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
local ____theme = require("Script.watch.fe.theme") -- 21
local PALETTE = ____theme.PALETTE -- 22
local drawBlossomDot = ____theme.drawBlossomDot -- 23
local drawHairline = ____theme.drawHairline -- 24
local drawSilkKeycap = ____theme.drawSilkKeycap -- 25
local drawSilkVeil = ____theme.drawSilkVeil -- 26
local fillRadialGlow = ____theme.fillRadialGlow -- 27
local themeOf = ____theme.themeOf -- 28
local toColor = ____theme.toColor -- 29
local visualTextWidth = ____theme.visualTextWidth -- 30
____exports.HudRenderer = __TS__Class() -- 33
local HudRenderer = ____exports.HudRenderer -- 33
HudRenderer.name = "HudRenderer" -- 33
function HudRenderer.prototype.____constructor(self) -- 33
	self.ghostHp = 3 -- 35
	self.time = 0 -- 36
	self.talentSelected = 0 -- 38
	self.roguelikeUiHandled = false -- 40
	self.lastInteractPromptMode = "none" -- 45
end -- 33
function HudRenderer.prototype.reset(self, p) -- 47
	self.ghostHp = p ~= nil and p.hp or 3 -- 48
	self.talentSelected = 0 -- 49
	self.lastInteractPromptRect = nil -- 50
	self.lastInteractPromptMode = "none" -- 51
end -- 47
function HudRenderer.prototype.getChapterPauseRect(self, w, h, safe, touchOverlayVisible) -- 55
	if safe == nil then -- 55
		safe = ZERO_SAFE_INSETS -- 55
	end -- 55
	if touchOverlayVisible == nil then -- 55
		touchOverlayVisible = false -- 55
	end -- 55
	if touchOverlayVisible then -- 55
		return Rect(0, 0, 0, 0) -- 57
	end -- 57
	local rx = w - 32 - safe.right -- 59
	local cy = h - 44 - safe.top -- 60
	return Rect(rx - 202, cy - 22, 210, 44) -- 61
end -- 55
function HudRenderer.prototype.getInteractPromptHit(self) -- 64
	if self.lastInteractPromptRect == nil or self.lastInteractPromptMode == "none" then -- 64
		return nil -- 66
	end -- 66
	return {rect = self.lastInteractPromptRect, mode = self.lastInteractPromptMode} -- 68
end -- 64
function HudRenderer.prototype.update(self, dt, p) -- 71
	self.time = self.time + dt -- 72
	if self.ghostHp > p.hp then -- 72
		self.ghostHp = math.max(p.hp, self.ghostHp - dt * 1.45) -- 74
	else -- 74
		self.ghostHp = p.hp -- 76
	end -- 76
end -- 71
function HudRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, p, cam, vfx, letterboxFrac, uiScale, assistHintsEnabled, suppressReticle, inputMode, gamepadLayout, safe, retryHoldProgress, touchOverlayVisible, pointerUi, pointerInside, touchPauseAvoidUi) -- 80
	if assistHintsEnabled == nil then -- 80
		assistHintsEnabled = true -- 91
	end -- 91
	if suppressReticle == nil then -- 91
		suppressReticle = false -- 92
	end -- 92
	if inputMode == nil then -- 92
		inputMode = "kbm" -- 93
	end -- 93
	if gamepadLayout == nil then -- 93
		gamepadLayout = "xbox" -- 94
	end -- 94
	if safe == nil then -- 94
		safe = ZERO_SAFE_INSETS -- 95
	end -- 95
	if retryHoldProgress == nil then -- 95
		retryHoldProgress = 0 -- 96
	end -- 96
	if touchOverlayVisible == nil then -- 96
		touchOverlayVisible = false -- 97
	end -- 97
	if pointerInside == nil then -- 97
		pointerInside = false -- 99
	end -- 99
	local w = cam.viewW / uiScale -- 102
	local h = cam.viewH / uiScale -- 103
	local hudAlpha = math.max(0, 1 - letterboxFrac * 1.15) -- 104
	self.lastInteractPromptRect = nil -- 105
	self.lastInteractPromptMode = "none" -- 106
	if hudAlpha > 0.05 then -- 106
		if p.childMode then -- 106
			self:drawChildStatus( -- 110
				uiDraw, -- 110
				uiInkDraw, -- 110
				uiArt, -- 110
				texts, -- 110
				p, -- 110
				h, -- 110
				hudAlpha, -- 110
				assistHintsEnabled, -- 110
				inputMode, -- 110
				gamepadLayout, -- 110
				safe -- 110
			) -- 110
		else -- 110
			self:drawSoldierStatus( -- 112
				uiDraw, -- 112
				uiInkDraw, -- 112
				uiArt, -- 112
				texts, -- 112
				p, -- 112
				h, -- 112
				hudAlpha, -- 112
				assistHintsEnabled, -- 112
				inputMode, -- 112
				gamepadLayout, -- 112
				safe -- 112
			) -- 112
		end -- 112
		local effectivePauseAvoid = touchOverlayVisible and (touchPauseAvoidUi ~= nil and touchPauseAvoidUi or 208) or 0 -- 115
		self:drawChapterBadge( -- 118
			uiDraw, -- 118
			uiInkDraw, -- 118
			uiArt, -- 118
			texts, -- 118
			p, -- 118
			w, -- 118
			h, -- 118
			hudAlpha, -- 118
			inputMode, -- 118
			safe, -- 118
			touchOverlayVisible, -- 118
			pointerUi, -- 118
			pointerInside, -- 118
			effectivePauseAvoid -- 118
		) -- 118
		self:drawContextualObjective( -- 119
			uiDraw, -- 119
			uiInkDraw, -- 119
			uiArt, -- 119
			texts, -- 119
			p, -- 119
			w, -- 119
			h, -- 119
			hudAlpha, -- 119
			assistHintsEnabled, -- 119
			inputMode, -- 119
			gamepadLayout, -- 119
			safe -- 119
		) -- 119
		if assistHintsEnabled then -- 119
			local prompt = deriveWorldPrompt(p) -- 122
			if prompt ~= nil then -- 122
				local clickMode = prompt.keyTag == "E" and "tap" or ((prompt.keyTag == "按住 E" or prompt.keyTag == "松开再按住 E") and "hold" or "none") -- 124
				local adapted = { -- 127
					x = prompt.x, -- 128
					y = prompt.y, -- 129
					keyTag = getActiveTarget():adaptWorldKeyTag(prompt.keyTag, inputMode, gamepadLayout), -- 130
					label = prompt.label, -- 131
					urgent = prompt.urgent, -- 132
					progress = prompt.progress -- 133
				} -- 133
				self:drawWorldPrompts( -- 135
					uiDraw, -- 135
					uiInkDraw, -- 135
					uiArt, -- 135
					texts, -- 135
					{adapted}, -- 135
					cam, -- 135
					hudAlpha, -- 135
					uiScale, -- 135
					safe, -- 135
					clickMode, -- 135
					inputMode, -- 135
					pointerUi, -- 135
					pointerInside -- 135
				) -- 135
			end -- 135
		end -- 135
		if vfx.deflectFlash > 0.25 then -- 135
			local dx = cam:sx(vfx.deflectX) / uiScale -- 140
			local dy = cam:sy(vfx.deflectY) / uiScale + 34 + (1 - vfx.deflectFlash) * 16 -- 141
			texts:put( -- 142
				"sm", -- 142
				"掩体挡下", -- 142
				dx, -- 142
				dy, -- 142
				toColor(PALETTE.textBright), -- 142
				0.5, -- 142
				0.5, -- 142
				"Center", -- 142
				2, -- 142
				vfx.deflectFlash, -- 142
				0.1 -- 142
			) -- 142
		end -- 142
	end -- 142
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 147
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 148
	local canRetryNow = not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive -- 150
	if retryHoldProgress > 0.02 and canRetryNow then -- 150
		local cx = w * 0.5 -- 152
		local cy = h - 32 - safe.top -- 153
		local bw = 240 -- 154
		local isMaleRoguelike = p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() -- 155
		local holdKey = inputMode == "gamepad" and "BACK" or "R" -- 156
		local holdLabel = isMaleRoguelike and ("长按 " .. holdKey) .. " 重开本轮护送" or ("长按 " .. holdKey) .. " 重试检查点" -- 157
		drawSilkVeil( -- 158
			uiDraw, -- 158
			uiArt, -- 158
			"hud_retry_hold_veil", -- 158
			cx, -- 158
			cy, -- 158
			bw + 60, -- 158
			34, -- 158
			PALETTE.inkWarm, -- 158
			0.84, -- 158
			2 -- 158
		) -- 158
		texts:put( -- 159
			"xs", -- 159
			holdLabel, -- 159
			cx, -- 159
			cy + 7, -- 159
			toColor(PALETTE.amberCore), -- 159
			0.5, -- 159
			0.5, -- 159
			"Center", -- 159
			1, -- 159
			0.96, -- 159
			0.08 -- 159
		) -- 159
		local x0 = cx - bw * 0.44 -- 160
		local x1 = cx + bw * 0.44 -- 161
		uiInkDraw:drawSegment( -- 162
			Vec2(x0, cy - 8), -- 162
			Vec2(x1, cy - 8), -- 162
			1.4, -- 162
			toColor(PALETTE.silkDim, 120) -- 162
		) -- 162
		uiInkDraw:drawSegment( -- 163
			Vec2(x0, cy - 8), -- 163
			Vec2( -- 163
				x0 + (x1 - x0) * math.min(1, retryHoldProgress), -- 163
				cy - 8 -- 163
			), -- 163
			2.8, -- 163
			toColor(PALETTE.rouge, 235) -- 163
		) -- 163
	end -- 163
	if not suppressReticle then -- 163
		self:drawReticleOverlay( -- 167
			uiInkDraw, -- 167
			uiArt, -- 167
			uiGlow, -- 167
			p, -- 167
			cam, -- 167
			vfx, -- 167
			letterboxFrac, -- 167
			uiScale, -- 167
			inputMode == "touch" -- 167
		) -- 167
	end -- 167
end -- 80
function HudRenderer.prototype.talentCardRects(self, w, h, count, touchMode, safeTop) -- 172
	if touchMode == nil then -- 172
		touchMode = false -- 172
	end -- 172
	if safeTop == nil then -- 172
		safeTop = 0 -- 172
	end -- 172
	if self.talentRectProvider ~= nil then -- 172
		return self:talentRectProvider( -- 174
			w, -- 174
			h, -- 174
			count, -- 174
			touchMode, -- 174
			safeTop -- 174
		) -- 174
	end -- 174
	local out = {} -- 176
	if count <= 0 then -- 176
		return out -- 178
	end -- 178
	local cardW = touchMode and 212 or 204 -- 180
	local cardH = touchMode and 50 or 38 -- 181
	local gap = 14 -- 182
	local totalW = count * cardW + (count - 1) * gap -- 183
	local startX = (w - totalW) * 0.5 -- 184
	local y = h - (touchMode and 132 or 120) - safeTop -- 185
	local i = 0 -- 186
	do -- 186
		i = 0 -- 187
		while i < count do -- 187
			out[#out + 1] = Rect(startX + i * (cardW + gap), y, cardW, cardH) -- 188
			i = i + 1 -- 187
		end -- 187
	end -- 187
	return out -- 190
end -- 172
function HudRenderer.prototype.drawReticleOverlay(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, letterboxFrac, uiScale, touchMode) -- 194
	if touchMode == nil then -- 194
		touchMode = false -- 203
	end -- 203
	if not p.paused and letterboxFrac < 0.5 and not p.gripping and p.escort.state ~= "calming" and not p.gateNeedConfirm and p.phase ~= "prologue-give" then -- 203
		self:drawReticle( -- 207
			uiInkDraw, -- 207
			uiArt, -- 207
			uiGlow, -- 207
			p, -- 207
			cam, -- 207
			vfx, -- 207
			uiScale, -- 207
			touchMode -- 207
		) -- 207
	end -- 207
end -- 194
function HudRenderer.prototype.drawSoldierStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 211
	local bx = 28 + safe.left -- 224
	local by = h - 72 - safe.top -- 225
	local lowHp = p.hp <= 1 -- 226
	local segCount = math.max(1, p.maxHp) -- 228
	local segW = segCount >= 5 and 42 or 54 -- 229
	local segH = 9 -- 230
	local gap = segCount >= 5 and 6 or 8 -- 231
	local veilW = math.max(340, 124 + segCount * (segW + gap)) -- 232
	drawSilkVeil( -- 233
		uiDraw, -- 233
		uiArt, -- 233
		"hud_soldier_veil", -- 233
		bx + veilW * 0.44, -- 233
		by + 24, -- 233
		veilW, -- 233
		56, -- 233
		PALETTE.inkWash, -- 233
		0.62 * alpha, -- 233
		-1 -- 233
	) -- 233
	texts:put( -- 234
		"md", -- 234
		"戍", -- 234
		bx + 16, -- 234
		by + 25, -- 234
		toColor(lowHp and PALETTE.rouge or PALETTE.cyanCore), -- 234
		0.5, -- 234
		0.5, -- 234
		"Center", -- 234
		0, -- 234
		alpha, -- 234
		0.1 -- 234
	) -- 234
	uiInkDraw:drawSegment( -- 235
		Vec2(bx + 32, by + 9), -- 235
		Vec2(bx + 32, by + 40), -- 235
		0.8, -- 235
		toColor(PALETTE.silkDim, 130 * alpha) -- 235
	) -- 235
	texts:put( -- 236
		"xs", -- 236
		"周戍 · 体力", -- 236
		bx + 44, -- 236
		by + 36, -- 236
		toColor(PALETTE.textMid), -- 236
		0, -- 236
		0.5, -- 236
		"Left", -- 236
		1.4, -- 236
		alpha, -- 236
		0.08 -- 236
	) -- 236
	local barX = bx + 44 -- 238
	local barY = by + 16 -- 239
	local i = 0 -- 241
	do -- 241
		i = 0 -- 242
		while i < segCount do -- 242
			local sx = barX + i * (segW + gap) -- 243
			local scx = sx + segW * 0.5 -- 244
			if not uiArt:tryPlace( -- 244
				"ink_bamboo_slot", -- 245
				"hp_slot_" .. tostring(i), -- 245
				scx, -- 245
				barY, -- 245
				segW, -- 245
				segH, -- 245
				{ -- 245
					color = toColor(PALETTE.silkDim), -- 246
					opacity = 0.72 * alpha, -- 246
					layer = 1 -- 246
				} -- 246
			) then -- 246
				uiInkDraw:drawRect( -- 248
					Rect(sx, barY - 3, segW, 6), -- 248
					Color(0, 0, 0, 0), -- 248
					0.8, -- 248
					toColor(PALETTE.silkDim, 145 * alpha) -- 248
				) -- 248
			end -- 248
			if self.ghostHp > i and self.ghostHp > p.hp then -- 248
				local frac = math.min(1, self.ghostHp - i) -- 251
				uiInkDraw:drawRect( -- 252
					Rect(sx + 3, barY - 2, (segW - 6) * frac, 4), -- 252
					toColor(PALETTE.crimsonCore, 150 * alpha) -- 252
				) -- 252
			end -- 252
			if p.hp > i then -- 252
				local pulse = lowHp and 0.72 + 0.28 * math.sin(self.time * 7) or 1 -- 255
				local fillCol = lowHp and PALETTE.rouge or PALETTE.moonPale -- 256
				if not uiArt:tryPlace( -- 256
					"ink_bamboo_slip", -- 257
					"hp_fill_" .. tostring(i), -- 257
					scx, -- 257
					barY, -- 257
					segW, -- 257
					segH, -- 257
					{ -- 257
						color = toColor(fillCol), -- 258
						opacity = 0.94 * alpha * pulse, -- 258
						layer = 2 -- 258
					} -- 258
				) then -- 258
					uiInkDraw:drawRect( -- 260
						Rect(sx + 2, barY - 2.5, segW - 4, 5), -- 260
						toColor(fillCol, 230 * alpha * pulse) -- 260
					) -- 260
				end -- 260
			end -- 260
			i = i + 1 -- 242
		end -- 242
	end -- 242
	local covX = barX + segCount * (segW + gap) + 6 -- 265
	local hasAliveEnemy = false -- 266
	do -- 266
		i = 0 -- 267
		while i < #p.enemies do -- 267
			if p.enemies[i + 1].alive then -- 267
				hasAliveEnemy = true -- 269
				break -- 270
			end -- 270
			i = i + 1 -- 267
		end -- 267
	end -- 267
	if p.coverHug then -- 267
		if hasAliveEnemy and not p.coverBlocking then -- 267
			uiInkDraw:drawRect( -- 275
				Rect(covX, barY - 9, 72, 18), -- 275
				toColor(PALETTE.inkWarm, 185 * alpha), -- 275
				0.8, -- 275
				toColor(PALETTE.amber, 200 * alpha) -- 275
			) -- 275
			texts:put( -- 276
				"xs", -- 276
				"背向掩体", -- 276
				covX + 36, -- 276
				barY, -- 276
				toColor(PALETTE.amberCore), -- 276
				0.5, -- 276
				0.5, -- 276
				"Center", -- 276
				0.6, -- 276
				alpha, -- 276
				0 -- 276
			) -- 276
		else -- 276
			uiInkDraw:drawRect( -- 278
				Rect(covX, barY - 9, 54, 18), -- 278
				toColor(PALETTE.cyanDim, 165 * alpha), -- 278
				0.8, -- 278
				toColor(PALETTE.cyanCore, 180 * alpha) -- 278
			) -- 278
			texts:put( -- 279
				"xs", -- 279
				"掩体中", -- 279
				covX + 27, -- 279
				barY, -- 279
				toColor(PALETTE.textBright), -- 279
				0.5, -- 279
				0.5, -- 279
				"Center", -- 279
				0.6, -- 279
				alpha, -- 279
				0 -- 279
			) -- 279
		end -- 279
	elseif assistHintsEnabled and p.coverNear then -- 279
		uiInkDraw:drawRect( -- 282
			Rect(covX, barY - 9, 54, 18), -- 282
			Color( -- 282
				14, -- 282
				17, -- 282
				25, -- 282
				math.floor(150 * alpha + 0.5) -- 282
			), -- 282
			0.8, -- 282
			toColor(PALETTE.silkLine, 165 * alpha) -- 282
		) -- 282
		texts:put( -- 283
			"xs", -- 283
			"可贴靠", -- 283
			covX + 27, -- 283
			barY, -- 283
			toColor(PALETTE.textMid), -- 283
			0.5, -- 283
			0.5, -- 283
			"Center", -- 283
			0.6, -- 283
			alpha, -- 283
			0.08 -- 283
		) -- 283
	end -- 283
	local ____p_isCampaign_5 = p.isCampaign -- 286
	if ____p_isCampaign_5 then -- 286
		local ____opt_0 = p.room.campaign -- 286
		local ____temp_4 = (____opt_0 and ____opt_0.chapter) == "S" -- 286
		if not ____temp_4 then -- 286
			local ____opt_2 = p.room.campaign -- 286
			____temp_4 = (____opt_2 and ____opt_2.chapter) == "C" -- 286
		end -- 286
		____p_isCampaign_5 = ____temp_4 -- 286
	end -- 286
	local showCampaignFear = ____p_isCampaign_5 and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming") -- 286
	if p.room.key == "prologue" or p.room.key == "street" or p.room.key == "checkpoint" or showCampaignFear then -- 286
		local subY = by - 24 -- 289
		local frozen = p.escort.state == "frozen" -- 290
		local calming = p.escort.state == "calming" -- 291
		drawSilkVeil( -- 293
			uiDraw, -- 293
			uiArt, -- 293
			"hud_fear_veil", -- 293
			bx + 126, -- 293
			subY + 6, -- 293
			260, -- 293
			30, -- 293
			frozen and PALETTE.inkWarm or PALETTE.inkWash, -- 293
			0.64 * alpha, -- 293
			-1 -- 293
		) -- 293
		texts:put( -- 294
			"xs", -- 294
			"小满 · 惊惧", -- 294
			bx + 14, -- 294
			subY + 6, -- 294
			toColor(frozen and PALETTE.crimsonCore or PALETTE.textMid), -- 294
			0, -- 294
			0.5, -- 294
			"Left", -- 294
			1, -- 294
			alpha, -- 294
			0.08 -- 294
		) -- 294
		local k = 0 -- 296
		do -- 296
			k = 0 -- 297
			while k < FEAR_MAX do -- 297
				local dx = bx + 114 + k * 20 -- 298
				local dy = subY + 6 -- 299
				local lit = k < p.escort.fear -- 300
				local dc = frozen and PALETTE.rouge or PALETTE.amber -- 301
				uiArt:tryPlace( -- 302
					"ink_enso_fine", -- 302
					"fear_ring_" .. tostring(k), -- 302
					dx, -- 302
					dy, -- 302
					14, -- 302
					14, -- 302
					{ -- 302
						color = toColor(lit and dc or PALETTE.silkLine), -- 303
						opacity = (lit and 0.92 or 0.64) * alpha, -- 303
						layer = 2 -- 303
					} -- 303
				) -- 303
				if lit then -- 303
					drawBlossomDot( -- 306
						uiInkDraw, -- 306
						uiArt, -- 306
						"fear_dot_" .. tostring(k), -- 306
						dx, -- 306
						dy, -- 306
						10, -- 306
						dc, -- 306
						0.96 * alpha, -- 306
						3 -- 306
					) -- 306
				end -- 306
				k = k + 1 -- 297
			end -- 297
		end -- 297
		if frozen then -- 297
			local pulse = 0.65 + 0.35 * math.sin(self.time * 7) -- 311
			if assistHintsEnabled then -- 311
				local calmKey = getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) -- 313
				local keyW = math.max( -- 314
					22, -- 314
					visualTextWidth(calmKey, 15) + 10 -- 314
				) -- 314
				drawSilkKeycap( -- 315
					uiInkDraw, -- 315
					texts, -- 315
					bx + 170, -- 315
					subY - 5, -- 315
					keyW, -- 315
					22, -- 315
					calmKey, -- 315
					PALETTE.rouge, -- 315
					alpha * pulse, -- 315
					true -- 315
				) -- 315
				texts:put( -- 316
					"xs", -- 316
					"轻敲安抚", -- 316
					bx + 176 + keyW, -- 316
					subY + 6, -- 316
					toColor(PALETTE.crimsonCore), -- 316
					0, -- 316
					0.5, -- 316
					"Left", -- 316
					0.8, -- 316
					alpha * pulse, -- 316
					0.08 -- 316
				) -- 316
			else -- 316
				texts:put( -- 318
					"xs", -- 318
					"受惊停步", -- 318
					bx + 172, -- 318
					subY + 6, -- 318
					toColor(PALETTE.crimsonCore), -- 318
					0, -- 318
					0.5, -- 318
					"Left", -- 318
					0.8, -- 318
					alpha * pulse, -- 318
					0.08 -- 318
				) -- 318
			end -- 318
		elseif calming then -- 318
			texts:put( -- 321
				"xs", -- 321
				"轻敲安抚中", -- 321
				bx + 172, -- 321
				subY + 6, -- 321
				toColor(PALETTE.emerald), -- 321
				0, -- 321
				0.5, -- 321
				"Left", -- 321
				0.8, -- 321
				alpha, -- 321
				0.08 -- 321
			) -- 321
		end -- 321
	end -- 321
	if not self.roguelikeUiHandled then -- 321
		local ranks = p:getStoryTalentRanks() -- 326
		if ranks ~= nil then -- 326
			local parts = {} -- 328
			if ranks.vitality > 0 then -- 328
				parts[#parts + 1] = "厚甲" .. tostring(ranks.vitality) -- 329
			end -- 329
			if ranks.focus > 0 then -- 329
				parts[#parts + 1] = "凝神" .. tostring(ranks.focus) -- 330
			end -- 330
			if ranks.guard > 0 then -- 330
				parts[#parts + 1] = "护身" .. tostring(ranks.guard) -- 331
			end -- 331
			if ranks.salvage > 0 then -- 331
				parts[#parts + 1] = "拾料" .. tostring(ranks.salvage) -- 332
			end -- 332
			if #parts > 0 then -- 332
				local subY = by - 22 -- 334
				local txt = "本领 · " .. table.concat(parts, " · ") -- 335
				drawSilkVeil( -- 336
					uiDraw, -- 336
					uiArt, -- 336
					"hud_talent_ranks_veil", -- 336
					bx + 126, -- 336
					subY + 6, -- 336
					260, -- 336
					26, -- 336
					PALETTE.inkWash, -- 336
					0.56 * alpha, -- 336
					-1 -- 336
				) -- 336
				texts:put( -- 337
					"xs", -- 337
					txt, -- 337
					bx + 14, -- 337
					subY + 6, -- 337
					toColor(PALETTE.amberCore), -- 337
					0, -- 337
					0.5, -- 337
					"Left", -- 337
					0.8, -- 337
					alpha, -- 337
					0.08 -- 337
				) -- 337
			end -- 337
		elseif p.isCampaign and p.room.campaign ~= nil and (p.room.campaign.chapter == "S" or p.room.campaign.chapter == "C") then -- 337
			local inv = p.run.inventory -- 340
			local items = {} -- 341
			if inv.shield > 0 then -- 341
				items[#items + 1] = "残盾" .. tostring(inv.shield) -- 342
			end -- 342
			if inv.wedge > 0 then -- 342
				items[#items + 1] = "木楔" .. tostring(inv.wedge) -- 343
			end -- 343
			if inv.ammo > 0 then -- 343
				items[#items + 1] = "弹包" .. tostring(inv.ammo) -- 344
			end -- 344
			if inv.scrap > 0 then -- 344
				items[#items + 1] = "木料" .. tostring(inv.scrap) -- 345
			end -- 345
			local companionText = p.run.joined and "小满同行" or "小满等待" -- 346
			local summary = #items > 0 and (companionText .. " · ") .. table.concat(items, " ") or companionText -- 347
			local subY = by - 22 -- 348
			drawSilkVeil( -- 349
				uiDraw, -- 349
				uiArt, -- 349
				"hud_camp_veil", -- 349
				bx + 126, -- 349
				subY + 6, -- 349
				260, -- 349
				26, -- 349
				PALETTE.inkWash, -- 349
				0.54 * alpha, -- 349
				-1 -- 349
			) -- 349
			texts:put( -- 350
				"xs", -- 350
				summary, -- 350
				bx + 14, -- 350
				subY + 6, -- 350
				toColor(p.run.joined and PALETTE.cyanCore or PALETTE.amberCore), -- 350
				0, -- 350
				0.5, -- 350
				"Left", -- 350
				0.8, -- 350
				alpha, -- 350
				0.08 -- 350
			) -- 350
		end -- 350
	end -- 350
end -- 211
function HudRenderer.prototype.drawChildStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 355
	local bx = 28 + safe.left -- 368
	local by = h - 68 - safe.top -- 369
	local alert = p.scavChase or p.dogState == "chase" or p.dogState == "ear" or p.scavSee > 0 -- 370
	local leadCol = alert and PALETTE.rouge or (p.player.crouch and PALETTE.emerald or PALETTE.amberCore) -- 371
	drawSilkVeil( -- 373
		uiDraw, -- 373
		uiArt, -- 373
		"hud_child_veil", -- 373
		bx + 144, -- 373
		by + 22, -- 373
		316, -- 373
		48, -- 373
		alert and PALETTE.inkWarm or PALETTE.inkWash, -- 373
		0.58 * alpha, -- 373
		-1 -- 373
	) -- 373
	texts:put( -- 374
		"md", -- 374
		alert and "危" or "满", -- 374
		bx + 16, -- 374
		by + 22, -- 374
		toColor(leadCol), -- 374
		0.5, -- 374
		0.5, -- 374
		"Center", -- 374
		0, -- 374
		alpha, -- 374
		0.1 -- 374
	) -- 374
	uiInkDraw:drawSegment( -- 375
		Vec2(bx + 32, by + 7), -- 375
		Vec2(bx + 32, by + 37), -- 375
		0.8, -- 375
		toColor(PALETTE.silkDim, 130 * alpha) -- 375
	) -- 375
	texts:put( -- 376
		"xs", -- 376
		"小满 · 潜行", -- 376
		bx + 44, -- 376
		by + 33, -- 376
		toColor(PALETTE.amberCore), -- 376
		0, -- 376
		0.5, -- 376
		"Left", -- 376
		1.4, -- 376
		alpha, -- 376
		0.08 -- 376
	) -- 376
	local posture = assistHintsEnabled and "轻步前行 · 保持隐蔽" or "轻步前行" -- 378
	local col = PALETTE.textMid -- 379
	if alert then -- 379
		posture = (p.scavChase or p.dogState == "chase") and (assistHintsEnabled and "已被发现 · 速寻隐蔽" or "已被发现") or (assistHintsEnabled and "引起警觉 · 停步蹲伏" or "引起警觉") -- 381
		col = PALETTE.crimsonCore -- 384
	elseif p.player.crouch then -- 384
		posture = assistHintsEnabled and "低姿伏行 · 匿迹于影" or "低姿伏行" -- 386
		col = PALETTE.emerald -- 387
	elseif p.hasBottle then -- 387
		posture = assistHintsEnabled and getActiveTarget():adaptHintSentence(inputMode == "kbm" and "手持陶瓶 · 按住 [F] 或左键瞄投" or "手持陶瓶 · 按住 [F] 瞄投", inputMode, gamepadLayout) or "手持陶瓶" -- 389
		col = PALETTE.amberCore -- 396
	end -- 396
	texts:put( -- 398
		"xs", -- 398
		posture, -- 398
		bx + 44, -- 398
		by + 12, -- 398
		toColor(col), -- 398
		0, -- 398
		0.5, -- 398
		"Left", -- 398
		0.6, -- 398
		alpha, -- 398
		0.08 -- 398
	) -- 398
end -- 355
function HudRenderer.prototype.drawChapterBadge(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, inputMode, safe, touchOverlayVisible, pointerUi, pointerInside, pauseAvoidUi) -- 401
	if pointerInside == nil then -- 401
		pointerInside = false -- 414
	end -- 414
	if pauseAvoidUi == nil then -- 414
		pauseAvoidUi = 0 -- 415
	end -- 415
	local theme = themeOf(p.room.key) -- 417
	local rx = w - 32 - safe.right - pauseAvoidUi -- 418
	local cy = h - 44 - safe.top -- 419
	local pauseTip = inputMode == "gamepad" and "START 暂歇" or "Esc / 点击 暂歇" -- 420
	local box = self:getChapterPauseRect(w, h, safe, touchOverlayVisible) -- 421
	local hover = inputMode == "kbm" and not touchOverlayVisible and pointerInside and pointerUi ~= nil and box.width > 0 and box:containsPoint(pointerUi) -- 422
	drawSilkVeil( -- 425
		uiDraw, -- 425
		uiArt, -- 425
		"hud_chap_veil", -- 425
		rx - 82, -- 425
		cy, -- 425
		240, -- 425
		44, -- 425
		hover and PALETTE.inkWarm or PALETTE.inkWash, -- 425
		(hover and 0.72 or 0.44) * alpha, -- 425
		-1 -- 425
	) -- 425
	if hover then -- 425
		uiInkDraw:drawRect( -- 427
			box, -- 427
			Color(0, 0, 0, 0), -- 427
			0.9, -- 427
			toColor(PALETTE.amber, 175 * alpha) -- 427
		) -- 427
	end -- 427
	texts:put( -- 429
		"xs", -- 429
		(theme.numeralZh .. " · ") .. theme.titleZh, -- 429
		rx, -- 429
		touchOverlayVisible and cy or cy + 9, -- 429
		toColor(PALETTE.textBright), -- 429
		1, -- 429
		0.5, -- 429
		"Right", -- 429
		1.2, -- 429
		alpha, -- 429
		0.08 -- 429
	) -- 429
	if not touchOverlayVisible then -- 429
		texts:put( -- 431
			"xs", -- 431
			pauseTip, -- 431
			rx, -- 431
			cy - 11, -- 431
			toColor(hover and PALETTE.amberCore or PALETTE.textDim), -- 431
			1, -- 431
			0.5, -- 431
			"Right", -- 431
			1, -- 431
			(hover and 0.98 or 0.78) * alpha, -- 431
			0.08 -- 431
		) -- 431
	end -- 431
end -- 401
function HudRenderer.prototype.drawContextualObjective(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 435
	local touchMode = inputMode == "touch" -- 449
	local talentOffers = p:getStoryTalentOffers() -- 450
	if not self.roguelikeUiHandled and #talentOffers > 0 and not p.craftBench.active and not p.reloadOpen then -- 450
		local boxes = self:talentCardRects( -- 452
			w, -- 452
			h, -- 452
			#talentOffers, -- 452
			touchMode, -- 452
			safe.top -- 452
		) -- 452
		local cx = w * 0.5 -- 453
		local titleY = h - 54 - safe.top -- 454
		local talentHint = inputMode == "gamepad" and "护送本领三选一 · LB/RB 择项 · L3 确认或点选" or (touchMode and "护送本领三选一 · 轻触卡面习得" or "护送本领三选一 · 按 1 / 2 / 3 或点击习得") -- 455
		drawSilkVeil( -- 460
			uiDraw, -- 460
			uiArt, -- 460
			"hud_talent_head_veil", -- 460
			cx, -- 460
			titleY, -- 460
			410, -- 460
			26, -- 460
			PALETTE.inkWash, -- 460
			0.72 * alpha, -- 460
			-1 -- 460
		) -- 460
		drawHairline( -- 461
			uiInkDraw, -- 461
			uiArt, -- 461
			"hud_talent_head_line", -- 461
			cx, -- 461
			titleY + 13, -- 461
			330, -- 461
			PALETTE.amber, -- 461
			0.52 * alpha, -- 461
			true, -- 461
			2 -- 461
		) -- 461
		texts:put( -- 462
			"xs", -- 462
			talentHint, -- 462
			cx, -- 462
			titleY, -- 462
			toColor(PALETTE.amberCore), -- 462
			0.5, -- 462
			0.5, -- 462
			"Center", -- 462
			1.2, -- 462
			alpha, -- 462
			0.08 -- 462
		) -- 462
		local ti = 0 -- 464
		do -- 464
			ti = 0 -- 465
			while ti < #talentOffers do -- 465
				local box = boxes[ti + 1] -- 466
				local bx = box.x -- 467
				local by = box.y -- 468
				local bh = box.height -- 469
				local cy = by + bh * 0.5 -- 470
				local gpFocus = inputMode == "gamepad" and ti == self.talentSelected -- 471
				local borderCol = gpFocus and PALETTE.rouge or PALETTE.amber -- 472
				uiDraw:drawRect( -- 473
					box, -- 474
					toColor( -- 475
						gpFocus and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 475
						math.floor((gpFocus and 235 or 215) * alpha + 0.5) -- 475
					), -- 475
					gpFocus and 1.5 or 0.9, -- 476
					toColor( -- 477
						borderCol, -- 477
						math.floor((gpFocus and 235 or 185) * alpha + 0.5) -- 477
					) -- 477
				) -- 477
				if inputMode == "kbm" then -- 477
					drawSilkKeycap( -- 480
						uiInkDraw, -- 480
						texts, -- 480
						bx + 8, -- 480
						cy - 11, -- 480
						22, -- 480
						22, -- 480
						"" .. tostring(ti + 1), -- 480
						borderCol, -- 480
						alpha, -- 480
						true -- 480
					) -- 480
					texts:put( -- 481
						"xs", -- 481
						talentNames[talentOffers[ti + 1]], -- 481
						bx + 38, -- 481
						cy, -- 481
						toColor(PALETTE.textBright), -- 481
						0, -- 481
						0.5, -- 481
						"Left", -- 481
						0.6, -- 481
						alpha, -- 481
						0.08 -- 481
					) -- 481
				else -- 481
					drawBlossomDot( -- 483
						uiInkDraw, -- 483
						uiArt, -- 483
						"hud_talent_dot_" .. tostring(ti), -- 483
						bx + 18, -- 483
						cy, -- 483
						gpFocus and 12 or 8, -- 483
						borderCol, -- 483
						alpha, -- 483
						4 -- 483
					) -- 483
					texts:put( -- 484
						"xs", -- 484
						talentNames[talentOffers[ti + 1]], -- 484
						bx + 34, -- 484
						cy, -- 484
						toColor(PALETTE.textBright), -- 484
						0, -- 484
						0.5, -- 484
						"Left", -- 484
						0.6, -- 484
						alpha, -- 484
						0.08 -- 484
					) -- 484
				end -- 484
				ti = ti + 1 -- 465
			end -- 465
		end -- 465
	end -- 465
	if p.room.key == "gate" and p.room.story ~= nil and p.room.story.gate ~= nil then -- 465
		local g = p.room.story.gate -- 493
		if p.phase == "gate-wait" or p.phase == "gate-hand" then -- 493
			local bw = 400 -- 495
			local cx = w * 0.5 -- 496
			local by = h - 64 - safe.top -- 497
			local tied = p.phase == "gate-hand" -- 498
			local ratio = tied and 1 or math.max( -- 499
				0, -- 499
				math.min( -- 499
					1, -- 499
					p.handTicks / math.max(1, p.handNeedTicks) -- 499
				) -- 499
			) -- 499
			local holdInteractKey = getActiveTarget():adaptWorldKeyTag("按住 E", inputMode, gamepadLayout) -- 500
			local reholdInteractKey = getActiveTarget():adaptWorldKeyTag("松开再按住 E", inputMode, gamepadLayout) -- 501
			local label = tied and "我们走吧。" or (p.handTicks > 0 and (("牵起小满 · " .. tostring(p.handTicks)) .. " / ") .. tostring(p.handNeedTicks) or (p.handArmed and holdInteractKey .. " · 把手伸给她" or reholdInteractKey .. " · 把手伸给她")) -- 502
			drawSilkVeil( -- 506
				uiDraw, -- 506
				uiArt, -- 506
				"hud_hand_veil", -- 506
				cx, -- 506
				by + 18, -- 506
				bw + 90, -- 506
				48, -- 506
				PALETTE.inkWash, -- 506
				0.76 * alpha, -- 506
				-1 -- 506
			) -- 506
			drawHairline( -- 507
				uiInkDraw, -- 507
				uiArt, -- 507
				"hud_hand_top", -- 507
				cx, -- 507
				by + 39, -- 507
				bw - 20, -- 507
				PALETTE.amber, -- 507
				0.55 * alpha, -- 507
				false, -- 507
				2 -- 507
			) -- 507
			texts:put( -- 508
				"xs", -- 508
				label, -- 508
				cx, -- 508
				by + 26, -- 508
				toColor(PALETTE.textBright), -- 508
				0.5, -- 508
				0.5, -- 508
				"Center", -- 508
				1.8, -- 508
				alpha, -- 508
				0.08 -- 508
			) -- 508
			local pbw = bw - 80 -- 510
			local pbx = cx - pbw * 0.5 -- 511
			local pby = by + 9 -- 512
			uiInkDraw:drawSegment( -- 513
				Vec2(pbx, pby), -- 513
				Vec2(pbx + pbw, pby), -- 513
				1.4, -- 513
				toColor(PALETTE.silkDim, 115 * alpha) -- 513
			) -- 513
			if ratio > 0.002 then -- 513
				uiInkDraw:drawSegment( -- 515
					Vec2(pbx, pby), -- 515
					Vec2(pbx + pbw * ratio, pby), -- 515
					2.8, -- 515
					toColor(PALETTE.amber, 230 * alpha) -- 515
				) -- 515
				uiInkDraw:drawSegment( -- 516
					Vec2(pbx, pby), -- 516
					Vec2(pbx + pbw * ratio, pby), -- 516
					1, -- 516
					toColor(PALETTE.amberCore, 165 * alpha) -- 516
				) -- 516
			end -- 516
			uiArt:tryPlace( -- 518
				"ink_enso_fine", -- 518
				"hand_knock_1", -- 518
				pbx + pbw * 0.62, -- 518
				pby, -- 518
				11, -- 518
				11, -- 518
				{ -- 518
					color = toColor(PALETTE.amber), -- 519
					opacity = (p.knocks >= 1 and 0.9 or 0.45) * alpha, -- 519
					layer = 3 -- 519
				} -- 519
			) -- 519
			uiArt:tryPlace( -- 521
				"ink_enso_fine", -- 521
				"hand_knock_2", -- 521
				pbx + pbw * 0.72, -- 521
				pby, -- 521
				11, -- 521
				11, -- 521
				{ -- 521
					color = toColor(PALETTE.amber), -- 522
					opacity = (p.knocks >= 2 and 0.9 or 0.45) * alpha, -- 522
					layer = 3 -- 522
				} -- 522
			) -- 522
		end -- 522
		if p.phase == "gate-hold" or p.phase == "gate-idle" then -- 522
			local bw = 400 -- 526
			local cx = w * 0.5 -- 527
			local by = h - 64 - safe.top -- 528
			local ratio = math.max( -- 529
				0, -- 529
				math.min( -- 529
					1, -- 529
					p.gateTick / math.max(1, g.holdTicks) -- 529
				) -- 529
			) -- 529
			local secLeft = math.max(0, (g.holdTicks - p.gateTick) / 60) -- 530
			local secStr = __TS__NumberToFixed(secLeft, 1) -- 531
			drawSilkVeil( -- 533
				uiDraw, -- 533
				uiArt, -- 533
				"hud_gate_veil", -- 533
				cx, -- 533
				by + 18, -- 533
				bw + 90, -- 533
				48, -- 533
				PALETTE.inkWash, -- 533
				0.76 * alpha, -- 533
				-1 -- 533
			) -- 533
			drawHairline( -- 534
				uiInkDraw, -- 534
				uiArt, -- 534
				"hud_gate_top", -- 534
				cx, -- 534
				by + 39, -- 534
				bw - 20, -- 534
				PALETTE.rougeSoft, -- 534
				0.55 * alpha, -- 534
				false, -- 534
				2 -- 534
			) -- 534
			local idleNeedConfirmLabel = assistHintsEnabled and getActiveTarget():adaptHintSentence("绞盘待命 · 按 [E] 重新守门", inputMode, gamepadLayout) or "绞盘待命" -- 536
			local label = p.phase == "gate-idle" and (p.gateNeedConfirm and idleNeedConfirmLabel or "待小满就位 · 绞盘启") or ("城门死守 · 余 " .. secStr) .. " 秒" -- 539
			texts:put( -- 542
				"xs", -- 542
				label, -- 542
				cx, -- 542
				by + 26, -- 542
				toColor(PALETTE.textBright), -- 542
				0.5, -- 542
				0.5, -- 542
				"Center", -- 542
				1.8, -- 542
				alpha, -- 542
				0.08 -- 542
			) -- 542
			local pbw = bw - 80 -- 544
			local pbx = cx - pbw * 0.5 -- 545
			local pby = by + 9 -- 546
			uiInkDraw:drawSegment( -- 547
				Vec2(pbx, pby), -- 547
				Vec2(pbx + pbw, pby), -- 547
				1.4, -- 547
				toColor(PALETTE.silkDim, 115 * alpha) -- 547
			) -- 547
			if ratio > 0.002 then -- 547
				uiInkDraw:drawSegment( -- 549
					Vec2(pbx, pby), -- 549
					Vec2(pbx + pbw * ratio, pby), -- 549
					2.8, -- 549
					toColor(PALETTE.rouge, 230 * alpha) -- 549
				) -- 549
				uiInkDraw:drawSegment( -- 550
					Vec2(pbx, pby), -- 550
					Vec2(pbx + pbw * ratio, pby), -- 550
					1, -- 550
					toColor(PALETTE.crimsonCore, 165 * alpha) -- 550
				) -- 550
			end -- 550
			local waves = {0, 540 / 2700, 900 / 2700, 1500 / 2700} -- 552
			local k = 0 -- 553
			do -- 553
				k = 0 -- 554
				while k < #waves do -- 554
					local wx = pbx + pbw * waves[k + 1] -- 555
					local passed = p.gateSpawned > k -- 556
					if passed then -- 556
						drawBlossomDot( -- 558
							uiInkDraw, -- 558
							uiArt, -- 558
							"gate_wave_" .. tostring(k), -- 558
							wx, -- 558
							pby, -- 558
							10, -- 558
							PALETTE.moonPale, -- 558
							0.92 * alpha, -- 558
							3 -- 558
						) -- 558
					else -- 558
						uiArt:tryPlace( -- 560
							"ink_enso_fine", -- 560
							"gate_wave_" .. tostring(k), -- 560
							wx, -- 560
							pby, -- 560
							11, -- 560
							11, -- 560
							{ -- 560
								color = toColor(PALETTE.rouge), -- 561
								opacity = 0.84 * alpha, -- 561
								layer = 3 -- 561
							} -- 561
						) -- 561
					end -- 561
					k = k + 1 -- 554
				end -- 554
			end -- 554
		end -- 554
		return -- 566
	end -- 566
	if not assistHintsEnabled then -- 566
		return -- 570
	end -- 570
	if p.room.key == "checkpoint" or p.room.key == "outside" then -- 570
		local cx = w * 0.5 -- 573
		local by = h - 44 - safe.top -- 574
		local step1 = p.cartDocked -- 575
		local ____temp_6 -- 576
		if p.room.key == "checkpoint" then -- 576
			____temp_6 = p.gateOpen -- 576
		else -- 576
			____temp_6 = p.checkpoint >= p.room.arch.x1 -- 576
		end -- 576
		local step2 = ____temp_6 -- 576
		local t1 = p.room.key == "checkpoint" and "红布板车入窝" or "上层拉车让拱" -- 577
		local t2 = p.room.key == "checkpoint" and "双人汇合出口" or "蹲伏穿拱赴塔" -- 578
		drawSilkVeil( -- 580
			uiDraw, -- 580
			uiArt, -- 580
			"hud_obj_veil", -- 580
			cx, -- 580
			by, -- 580
			380, -- 580
			34, -- 580
			PALETTE.inkWash, -- 580
			0.58 * alpha, -- 580
			-1 -- 580
		) -- 580
		local x1 = cx - 134 -- 582
		if step1 then -- 582
			drawBlossomDot( -- 584
				uiInkDraw, -- 584
				uiArt, -- 584
				"obj_m1", -- 584
				x1, -- 584
				by, -- 584
				11, -- 584
				PALETTE.emerald, -- 584
				0.94 * alpha, -- 584
				3 -- 584
			) -- 584
		else -- 584
			uiArt:tryPlace( -- 586
				"ink_enso_fine", -- 586
				"obj_m1", -- 586
				x1, -- 586
				by, -- 586
				11, -- 586
				11, -- 586
				{ -- 586
					color = toColor(PALETTE.silkLine), -- 586
					opacity = 0.72 * alpha, -- 586
					layer = 3 -- 586
				} -- 586
			) -- 586
		end -- 586
		texts:put( -- 588
			"xs", -- 588
			t1, -- 588
			x1 + 13, -- 588
			by, -- 588
			toColor(step1 and PALETTE.emerald or PALETTE.textMid), -- 588
			0, -- 588
			0.5, -- 588
			"Left", -- 588
			1, -- 588
			alpha, -- 588
			0.08 -- 588
		) -- 588
		local x2 = cx + 18 -- 590
		if step2 then -- 590
			drawBlossomDot( -- 592
				uiInkDraw, -- 592
				uiArt, -- 592
				"obj_m2", -- 592
				x2, -- 592
				by, -- 592
				11, -- 592
				PALETTE.emerald, -- 592
				0.94 * alpha, -- 592
				3 -- 592
			) -- 592
		else -- 592
			uiArt:tryPlace( -- 594
				"ink_enso_fine", -- 594
				"obj_m2", -- 594
				x2, -- 594
				by, -- 594
				11, -- 594
				11, -- 594
				{ -- 594
					color = toColor(PALETTE.silkDim), -- 594
					opacity = 0.62 * alpha, -- 594
					layer = 3 -- 594
				} -- 594
			) -- 594
		end -- 594
		texts:put( -- 596
			"xs", -- 596
			t2, -- 596
			x2 + 13, -- 596
			by, -- 596
			toColor(step2 and PALETTE.emerald or PALETTE.textDim), -- 596
			0, -- 596
			0.5, -- 596
			"Left", -- 596
			1, -- 596
			alpha, -- 596
			0.08 -- 596
		) -- 596
	end -- 596
end -- 435
function HudRenderer.prototype.drawWorldPrompts(self, uiDraw, uiInkDraw, uiArt, texts, prompts, cam, alpha, uiScale, safe, clickMode, inputMode, pointerUi, pointerInside) -- 600
	if clickMode == nil then -- 600
		clickMode = "none" -- 610
	end -- 610
	if inputMode == nil then -- 610
		inputMode = "kbm" -- 611
	end -- 611
	if pointerInside == nil then -- 611
		pointerInside = false -- 613
	end -- 613
	local bob = math.sin(self.time * 3.4) * 2.8 -- 615
	local viewW = cam.viewW / uiScale -- 616
	local viewH = cam.viewH / uiScale -- 617
	local i = 0 -- 618
	do -- 618
		i = 0 -- 619
		while i < #prompts do -- 619
			local pr = prompts[i + 1] -- 620
			local keyW = math.max( -- 621
				24, -- 621
				visualTextWidth(pr.keyTag, 15) + 16 -- 621
			) -- 621
			local labelW = visualTextWidth(pr.label, 15) -- 622
			local pillW = keyW + labelW + 24 -- 623
			local padX = math.max(115, pillW * 0.5 + 24) -- 624
			local point = cam:worldToScreen(pr.x, pr.y) -- 625
			local sx = math.max( -- 626
				padX + safe.left, -- 626
				math.min(viewW - padX - safe.right, point.x / uiScale) -- 626
			) -- 626
			local sy = math.max( -- 627
				96 + safe.bottom, -- 627
				math.min(viewH - 110 - safe.top, point.y / uiScale + bob) -- 627
			) -- 627
			local px = sx - pillW * 0.5 -- 629
			local py = sy - 12 -- 630
			local pillRect = Rect(px - 10, py - 5, pillW + 20, 34) -- 631
			local hover = i == 0 and clickMode ~= "none" and inputMode == "kbm" and pointerInside and pointerUi ~= nil and pillRect:containsPoint(pointerUi) -- 632
			if i == 0 and clickMode ~= "none" then -- 632
				self.lastInteractPromptRect = pillRect -- 635
				self.lastInteractPromptMode = clickMode -- 636
			end -- 636
			local accent = hover and PALETTE.amberCore or (pr.urgent and PALETTE.rouge or PALETTE.silkLine) -- 638
			uiInkDraw:drawSegment( -- 640
				Vec2(sx, sy - 14), -- 640
				Vec2(sx, sy - 27), -- 640
				0.8, -- 640
				toColor(accent, 135 * alpha) -- 640
			) -- 640
			drawBlossomDot( -- 641
				uiInkDraw, -- 641
				uiArt, -- 641
				"wp_anchor_" .. tostring(i), -- 641
				sx, -- 641
				sy - 28, -- 641
				7, -- 641
				accent, -- 641
				0.85 * alpha, -- 641
				3 -- 641
			) -- 641
			drawSilkVeil( -- 643
				uiDraw, -- 643
				uiArt, -- 643
				"wp_bg_" .. tostring(i), -- 643
				sx, -- 643
				py + 12, -- 643
				pillW + 40, -- 643
				32, -- 643
				hover and PALETTE.inkWarm or PALETTE.inkWash, -- 643
				(hover and 0.9 or 0.78) * alpha, -- 643
				0 -- 643
			) -- 643
			if hover then -- 643
				uiInkDraw:drawRect( -- 645
					pillRect, -- 645
					Color(0, 0, 0, 0), -- 645
					1, -- 645
					toColor(PALETTE.amberCore, 210 * alpha) -- 645
				) -- 645
			end -- 645
			drawHairline( -- 647
				uiInkDraw, -- 647
				uiArt, -- 647
				"wp_line_" .. tostring(i), -- 647
				sx, -- 647
				py + 24, -- 647
				pillW + 4, -- 647
				accent, -- 647
				(hover and 0.78 or 0.45) * alpha, -- 647
				false, -- 647
				2 -- 647
			) -- 647
			drawSilkKeycap( -- 648
				uiInkDraw, -- 648
				texts, -- 648
				px + 2, -- 648
				py + 2, -- 648
				keyW, -- 648
				20, -- 648
				pr.keyTag, -- 648
				accent, -- 648
				alpha, -- 648
				pr.urgent or hover -- 648
			) -- 648
			texts:put( -- 649
				"xs", -- 649
				pr.label, -- 649
				px + keyW + 12, -- 649
				py + 12, -- 649
				toColor(hover and PALETTE.amberCore or PALETTE.textBright), -- 649
				0, -- 649
				0.5, -- 649
				"Left", -- 649
				0.8, -- 649
				alpha, -- 649
				0.08 -- 649
			) -- 649
			i = i + 1 -- 619
		end -- 619
	end -- 619
end -- 600
function HudRenderer.prototype.drawReticle(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, uiScale, touchMode) -- 653
	local mx = p.aimX / uiScale -- 663
	local my = p.aimY / uiScale -- 664
	if mx <= 0 and my <= 0 then -- 664
		return -- 666
	end -- 666
	if p.childMode then -- 666
		local aiming = p.room.key == "village" and p.hasBottle -- 670
		if touchMode and (not aiming or p.aimHold <= 0) then -- 670
			return -- 672
		end -- 672
		local col = aiming and PALETTE.amberCore or PALETTE.silkDim -- 674
		uiInkDraw:drawDot( -- 675
			Vec2(mx, my), -- 675
			aiming and 2 or 1.6, -- 675
			toColor(col, aiming and 215 or 120) -- 675
		) -- 675
		if aiming then -- 675
			local sz = p.aimHold > 0 and 32 or 24 -- 677
			uiArt:tryPlace( -- 678
				"ink_enso_fine", -- 678
				"reticle_child", -- 678
				mx, -- 678
				my, -- 678
				sz, -- 678
				sz, -- 678
				{ -- 678
					color = toColor(PALETTE.amberCore), -- 679
					opacity = 0.82, -- 679
					angle = self.time * 24, -- 679
					layer = 5 -- 679
				} -- 679
			) -- 679
		end -- 679
		return -- 682
	end -- 682
	local wAim = cam:screenToWorld(p.aimX, p.aimY) -- 685
	local onEnemy = false -- 686
	local i = 0 -- 687
	do -- 687
		i = 0 -- 688
		while i < #p.enemies do -- 688
			local e = p.enemies[i + 1] -- 689
			local ey = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 690
			if e.alive and math.abs(wAim.x - e.x) <= e.w * 0.85 and wAim.y >= ey - 6 and wAim.y <= ey + e.h + 6 then -- 690
				onEnemy = true -- 692
			end -- 692
			i = i + 1 -- 688
		end -- 688
	end -- 688
	local col = onEnemy and PALETTE.rouge or PALETTE.textBright -- 696
	local gap = (onEnemy and 5.5 or 7) + vfx.crosshairKick * 0.72 -- 697
	local arm = onEnemy and 8.5 or 9.5 -- 698
	local bg = Color(10, 12, 18, 160) -- 699
	uiInkDraw:drawSegment( -- 701
		Vec2(mx - gap - arm, my), -- 701
		Vec2(mx - gap, my), -- 701
		2.1, -- 701
		bg -- 701
	) -- 701
	uiInkDraw:drawSegment( -- 702
		Vec2(mx + gap, my), -- 702
		Vec2(mx + gap + arm, my), -- 702
		2.1, -- 702
		bg -- 702
	) -- 702
	uiInkDraw:drawSegment( -- 703
		Vec2(mx, my - gap - arm), -- 703
		Vec2(mx, my - gap), -- 703
		2.1, -- 703
		bg -- 703
	) -- 703
	uiInkDraw:drawSegment( -- 704
		Vec2(mx, my + gap), -- 704
		Vec2(mx, my + gap + arm), -- 704
		2.1, -- 704
		bg -- 704
	) -- 704
	uiInkDraw:drawSegment( -- 706
		Vec2(mx - gap - arm, my), -- 706
		Vec2(mx - gap, my), -- 706
		1.1, -- 706
		toColor(col, 230) -- 706
	) -- 706
	uiInkDraw:drawSegment( -- 707
		Vec2(mx + gap, my), -- 707
		Vec2(mx + gap + arm, my), -- 707
		1.1, -- 707
		toColor(col, 230) -- 707
	) -- 707
	uiInkDraw:drawSegment( -- 708
		Vec2(mx, my - gap - arm), -- 708
		Vec2(mx, my - gap), -- 708
		1.1, -- 708
		toColor(col, 230) -- 708
	) -- 708
	uiInkDraw:drawSegment( -- 709
		Vec2(mx, my + gap), -- 709
		Vec2(mx, my + gap + arm), -- 709
		1.1, -- 709
		toColor(col, 230) -- 709
	) -- 709
	uiInkDraw:drawDot( -- 710
		Vec2(mx, my), -- 710
		1.8, -- 710
		toColor(onEnemy and PALETTE.crimsonCore or PALETTE.textBright, 240) -- 710
	) -- 710
	if onEnemy then -- 710
		local sz = 30 + math.sin(self.time * 11) * 1.8 -- 713
		uiArt:tryPlace( -- 714
			"ink_enso_fine", -- 714
			"reticle_lock", -- 714
			mx, -- 714
			my, -- 714
			sz, -- 714
			sz, -- 714
			{ -- 714
				color = toColor(PALETTE.rouge), -- 715
				opacity = 0.88, -- 715
				angle = self.time * 38, -- 715
				layer = 5 -- 715
			} -- 715
		) -- 715
		fillRadialGlow( -- 717
			uiGlow, -- 717
			mx, -- 717
			my, -- 717
			16, -- 717
			16, -- 717
			toColor(PALETTE.rouge, 30), -- 717
			Color(182, 58, 56, 0), -- 717
			10 -- 717
		) -- 717
	end -- 717
end -- 653
return ____exports -- 653