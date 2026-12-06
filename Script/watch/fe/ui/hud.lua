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
	self.activeWorldPrompt = false -- 46
end -- 33
function HudRenderer.prototype.reset(self, p) -- 48
	self.ghostHp = p ~= nil and p.hp or 3 -- 49
	self.talentSelected = 0 -- 50
	self.lastInteractPromptRect = nil -- 51
	self.lastInteractPromptMode = "none" -- 52
	self.activeWorldPrompt = false -- 53
end -- 48
function HudRenderer.prototype.hasActiveWorldPrompt(self) -- 56
	return self.activeWorldPrompt -- 57
end -- 56
function HudRenderer.prototype.getChapterPauseRect(self, w, h, safe, touchOverlayVisible) -- 61
	if safe == nil then -- 61
		safe = ZERO_SAFE_INSETS -- 61
	end -- 61
	if touchOverlayVisible == nil then -- 61
		touchOverlayVisible = false -- 61
	end -- 61
	if touchOverlayVisible then -- 61
		return Rect(0, 0, 0, 0) -- 63
	end -- 63
	local rx = w - 32 - safe.right -- 65
	local cy = h - 44 - safe.top -- 66
	return Rect(rx - 202, cy - 22, 210, 44) -- 67
end -- 61
function HudRenderer.prototype.getInteractPromptHit(self) -- 70
	if self.lastInteractPromptRect == nil or self.lastInteractPromptMode == "none" then -- 70
		return nil -- 72
	end -- 72
	return {rect = self.lastInteractPromptRect, mode = self.lastInteractPromptMode} -- 74
end -- 70
function HudRenderer.prototype.update(self, dt, p) -- 77
	self.time = self.time + dt -- 78
	if self.ghostHp > p.hp then -- 78
		self.ghostHp = math.max(p.hp, self.ghostHp - dt * 1.45) -- 80
	else -- 80
		self.ghostHp = p.hp -- 82
	end -- 82
end -- 77
function HudRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, p, cam, vfx, letterboxFrac, uiScale, assistHintsEnabled, suppressReticle, inputMode, gamepadLayout, safe, retryHoldProgress, touchOverlayVisible, pointerUi, pointerInside, touchPauseAvoidUi, screenHud, skipWorldOverlays, overrideW, overrideH) -- 86
	if assistHintsEnabled == nil then -- 86
		assistHintsEnabled = true -- 97
	end -- 97
	if suppressReticle == nil then -- 97
		suppressReticle = false -- 98
	end -- 98
	if inputMode == nil then -- 98
		inputMode = "kbm" -- 99
	end -- 99
	if gamepadLayout == nil then -- 99
		gamepadLayout = "xbox" -- 100
	end -- 100
	if safe == nil then -- 100
		safe = ZERO_SAFE_INSETS -- 101
	end -- 101
	if retryHoldProgress == nil then -- 101
		retryHoldProgress = 0 -- 102
	end -- 102
	if touchOverlayVisible == nil then -- 102
		touchOverlayVisible = false -- 103
	end -- 103
	if pointerInside == nil then -- 103
		pointerInside = false -- 105
	end -- 105
	if screenHud == nil then -- 105
		screenHud = true -- 108
	end -- 108
	if skipWorldOverlays == nil then -- 108
		skipWorldOverlays = false -- 110
	end -- 110
	if overrideW == nil then -- 110
		overrideW = 0 -- 112
	end -- 112
	if overrideH == nil then -- 112
		overrideH = 0 -- 113
	end -- 113
	local w = overrideW > 0 and overrideW or cam.viewW / uiScale -- 115
	local h = overrideH > 0 and overrideH or cam.viewH / uiScale -- 116
	local hudAlpha = math.max(0, 1 - letterboxFrac * 1.15) -- 117
	self.lastInteractPromptRect = nil -- 118
	self.lastInteractPromptMode = "none" -- 119
	self.activeWorldPrompt = false -- 120
	if screenHud and hudAlpha > 0.05 then -- 120
		if p.childMode then -- 120
			self:drawChildStatus( -- 124
				uiDraw, -- 124
				uiInkDraw, -- 124
				uiArt, -- 124
				texts, -- 124
				p, -- 124
				h, -- 124
				hudAlpha, -- 124
				assistHintsEnabled, -- 124
				inputMode, -- 124
				gamepadLayout, -- 124
				safe -- 124
			) -- 124
		else -- 124
			self:drawSoldierStatus( -- 126
				uiDraw, -- 126
				uiInkDraw, -- 126
				uiArt, -- 126
				texts, -- 126
				p, -- 126
				h, -- 126
				hudAlpha, -- 126
				assistHintsEnabled, -- 126
				inputMode, -- 126
				gamepadLayout, -- 126
				safe -- 126
			) -- 126
		end -- 126
		local effectivePauseAvoid = touchOverlayVisible and (touchPauseAvoidUi ~= nil and touchPauseAvoidUi or 208) or 0 -- 129
		self:drawChapterBadge( -- 132
			uiDraw, -- 132
			uiInkDraw, -- 132
			uiArt, -- 132
			texts, -- 132
			p, -- 132
			w, -- 132
			h, -- 132
			hudAlpha, -- 132
			inputMode, -- 132
			safe, -- 132
			touchOverlayVisible, -- 132
			pointerUi, -- 132
			pointerInside, -- 132
			effectivePauseAvoid -- 132
		) -- 132
		self:drawContextualObjective( -- 133
			uiDraw, -- 133
			uiInkDraw, -- 133
			uiArt, -- 133
			texts, -- 133
			p, -- 133
			w, -- 133
			h, -- 133
			hudAlpha, -- 133
			assistHintsEnabled, -- 133
			inputMode, -- 133
			gamepadLayout, -- 133
			safe -- 133
		) -- 133
		if not skipWorldOverlays and assistHintsEnabled then -- 133
			local prompt = deriveWorldPrompt(p) -- 136
			if prompt ~= nil then -- 136
				self.activeWorldPrompt = true -- 138
				local clickMode = prompt.keyTag == "E" and "tap" or ((prompt.keyTag == "按住 E" or prompt.keyTag == "松开再按住 E") and "hold" or "none") -- 139
				local adapted = { -- 142
					x = prompt.x, -- 143
					y = prompt.y, -- 144
					keyTag = getActiveTarget():adaptWorldKeyTag(prompt.keyTag, inputMode, gamepadLayout), -- 145
					label = prompt.label, -- 146
					urgent = prompt.urgent, -- 147
					progress = prompt.progress -- 148
				} -- 148
				self:drawWorldPrompts( -- 150
					uiDraw, -- 150
					uiInkDraw, -- 150
					uiArt, -- 150
					uiGlow, -- 150
					texts, -- 150
					{adapted}, -- 150
					cam, -- 150
					hudAlpha, -- 150
					uiScale, -- 150
					safe, -- 150
					clickMode, -- 150
					inputMode, -- 150
					pointerUi, -- 150
					pointerInside -- 150
				) -- 150
			end -- 150
		end -- 150
		if not skipWorldOverlays and vfx.deflectFlash > 0.25 then -- 150
			local dx = cam:sx(vfx.deflectX) / uiScale -- 155
			local dy = cam:sy(vfx.deflectY) / uiScale + 34 + (1 - vfx.deflectFlash) * 16 -- 156
			texts:put( -- 157
				"sm", -- 157
				"掩体挡下", -- 157
				dx, -- 157
				dy, -- 157
				toColor(PALETTE.textBright), -- 157
				0.5, -- 157
				0.5, -- 157
				"Center", -- 157
				2, -- 157
				vfx.deflectFlash, -- 157
				0.1 -- 157
			) -- 157
		end -- 157
	end -- 157
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 162
	local inPrologueIntro = (p.room.key == "prologue" or p.room.key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 163
	local canRetryNow = not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive -- 165
	if screenHud and retryHoldProgress > 0.02 and canRetryNow then -- 165
		local cx = w * 0.5 -- 167
		local cy = h - 32 - safe.top -- 168
		local bw = 240 -- 169
		local isMaleRoguelike = p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() -- 170
		local holdKey = inputMode == "gamepad" and "BACK" or "R" -- 171
		local holdLabel = isMaleRoguelike and ("长按 " .. holdKey) .. " 重开本轮护送" or ("长按 " .. holdKey) .. " 重试检查点" -- 172
		drawSilkVeil( -- 173
			uiDraw, -- 173
			uiArt, -- 173
			"hud_retry_hold_veil", -- 173
			cx, -- 173
			cy, -- 173
			bw + 60, -- 173
			34, -- 173
			PALETTE.inkWarm, -- 173
			0.84, -- 173
			2 -- 173
		) -- 173
		texts:put( -- 174
			"xs", -- 174
			holdLabel, -- 174
			cx, -- 174
			cy + 7, -- 174
			toColor(PALETTE.amberCore), -- 174
			0.5, -- 174
			0.5, -- 174
			"Center", -- 174
			1, -- 174
			0.96, -- 174
			0.08 -- 174
		) -- 174
		local x0 = cx - bw * 0.44 -- 175
		local x1 = cx + bw * 0.44 -- 176
		uiInkDraw:drawSegment( -- 177
			Vec2(x0, cy - 8), -- 177
			Vec2(x1, cy - 8), -- 177
			1.4, -- 177
			toColor(PALETTE.silkDim, 120) -- 177
		) -- 177
		uiInkDraw:drawSegment( -- 178
			Vec2(x0, cy - 8), -- 178
			Vec2( -- 178
				x0 + (x1 - x0) * math.min(1, retryHoldProgress), -- 178
				cy - 8 -- 178
			), -- 178
			2.8, -- 178
			toColor(PALETTE.rouge, 235) -- 178
		) -- 178
	end -- 178
	if not screenHud and not skipWorldOverlays and not suppressReticle then -- 178
		self:drawReticleOverlay( -- 182
			uiInkDraw, -- 182
			uiArt, -- 182
			uiGlow, -- 182
			p, -- 182
			cam, -- 182
			vfx, -- 182
			letterboxFrac, -- 182
			uiScale, -- 182
			inputMode == "touch" -- 182
		) -- 182
	end -- 182
end -- 86
function HudRenderer.prototype.talentCardRects(self, w, h, count, touchMode, safeTop) -- 187
	if touchMode == nil then -- 187
		touchMode = false -- 187
	end -- 187
	if safeTop == nil then -- 187
		safeTop = 0 -- 187
	end -- 187
	if self.talentRectProvider ~= nil then -- 187
		return self:talentRectProvider( -- 189
			w, -- 189
			h, -- 189
			count, -- 189
			touchMode, -- 189
			safeTop -- 189
		) -- 189
	end -- 189
	local out = {} -- 191
	if count <= 0 then -- 191
		return out -- 193
	end -- 193
	local cardW = touchMode and 212 or 204 -- 195
	local cardH = touchMode and 50 or 38 -- 196
	local gap = 14 -- 197
	local totalW = count * cardW + (count - 1) * gap -- 198
	local startX = (w - totalW) * 0.5 -- 199
	local y = h - (touchMode and 132 or 120) - safeTop -- 200
	local i = 0 -- 201
	do -- 201
		i = 0 -- 202
		while i < count do -- 202
			out[#out + 1] = Rect(startX + i * (cardW + gap), y, cardW, cardH) -- 203
			i = i + 1 -- 202
		end -- 202
	end -- 202
	return out -- 205
end -- 187
function HudRenderer.prototype.drawReticleOverlay(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, letterboxFrac, uiScale, touchMode) -- 209
	if touchMode == nil then -- 209
		touchMode = false -- 218
	end -- 218
	if not p.paused and letterboxFrac < 0.5 and not p.gripping and p.escort.state ~= "calming" and not p.gateNeedConfirm and p.phase ~= "prologue-give" then -- 218
		self:drawReticle( -- 222
			uiInkDraw, -- 222
			uiArt, -- 222
			uiGlow, -- 222
			p, -- 222
			cam, -- 222
			vfx, -- 222
			uiScale, -- 222
			touchMode -- 222
		) -- 222
	end -- 222
end -- 209
function HudRenderer.prototype.drawSoldierStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 226
	local bx = 28 + safe.left -- 239
	local by = h - 72 - safe.top -- 240
	local lowHp = p.hp <= 1 -- 241
	local segCount = math.max(1, p.maxHp) -- 243
	local segW = segCount >= 5 and 42 or 54 -- 244
	local segH = 9 -- 245
	local gap = segCount >= 5 and 6 or 8 -- 246
	local veilW = math.max(340, 124 + segCount * (segW + gap)) -- 247
	drawSilkVeil( -- 248
		uiDraw, -- 248
		uiArt, -- 248
		"hud_soldier_veil", -- 248
		bx + veilW * 0.44, -- 248
		by + 24, -- 248
		veilW, -- 248
		56, -- 248
		PALETTE.inkWash, -- 248
		0.62 * alpha, -- 248
		-1 -- 248
	) -- 248
	texts:put( -- 249
		"md", -- 249
		"戍", -- 249
		bx + 16, -- 249
		by + 25, -- 249
		toColor(lowHp and PALETTE.rouge or PALETTE.cyanCore), -- 249
		0.5, -- 249
		0.5, -- 249
		"Center", -- 249
		0, -- 249
		alpha, -- 249
		0.1 -- 249
	) -- 249
	uiInkDraw:drawSegment( -- 250
		Vec2(bx + 32, by + 9), -- 250
		Vec2(bx + 32, by + 40), -- 250
		0.8, -- 250
		toColor(PALETTE.silkDim, 130 * alpha) -- 250
	) -- 250
	texts:put( -- 251
		"xs", -- 251
		"周戍 · 体力", -- 251
		bx + 44, -- 251
		by + 36, -- 251
		toColor(PALETTE.textMid), -- 251
		0, -- 251
		0.5, -- 251
		"Left", -- 251
		1.4, -- 251
		alpha, -- 251
		0.08 -- 251
	) -- 251
	local barX = bx + 44 -- 253
	local barY = by + 16 -- 254
	local i = 0 -- 256
	do -- 256
		i = 0 -- 257
		while i < segCount do -- 257
			local sx = barX + i * (segW + gap) -- 258
			local scx = sx + segW * 0.5 -- 259
			if not uiArt:tryPlace( -- 259
				"ink_bamboo_slot", -- 260
				"hp_slot_" .. tostring(i), -- 260
				scx, -- 260
				barY, -- 260
				segW, -- 260
				segH, -- 260
				{ -- 260
					color = toColor(PALETTE.silkDim), -- 261
					opacity = 0.72 * alpha, -- 261
					layer = 1 -- 261
				} -- 261
			) then -- 261
				uiInkDraw:drawRect( -- 263
					Rect(sx, barY - 3, segW, 6), -- 263
					Color(0, 0, 0, 0), -- 263
					0.8, -- 263
					toColor(PALETTE.silkDim, 145 * alpha) -- 263
				) -- 263
			end -- 263
			if self.ghostHp > i and self.ghostHp > p.hp then -- 263
				local frac = math.min(1, self.ghostHp - i) -- 266
				uiInkDraw:drawRect( -- 267
					Rect(sx + 3, barY - 2, (segW - 6) * frac, 4), -- 267
					toColor(PALETTE.crimsonCore, 150 * alpha) -- 267
				) -- 267
			end -- 267
			if p.hp > i then -- 267
				local pulse = lowHp and 0.72 + 0.28 * math.sin(self.time * 7) or 1 -- 270
				local fillCol = lowHp and PALETTE.rouge or PALETTE.moonPale -- 271
				if not uiArt:tryPlace( -- 271
					"ink_bamboo_slip", -- 272
					"hp_fill_" .. tostring(i), -- 272
					scx, -- 272
					barY, -- 272
					segW, -- 272
					segH, -- 272
					{ -- 272
						color = toColor(fillCol), -- 273
						opacity = 0.94 * alpha * pulse, -- 273
						layer = 2 -- 273
					} -- 273
				) then -- 273
					uiInkDraw:drawRect( -- 275
						Rect(sx + 2, barY - 2.5, segW - 4, 5), -- 275
						toColor(fillCol, 230 * alpha * pulse) -- 275
					) -- 275
				end -- 275
			end -- 275
			i = i + 1 -- 257
		end -- 257
	end -- 257
	local covX = barX + segCount * (segW + gap) + 6 -- 280
	local hasAliveEnemy = false -- 281
	do -- 281
		i = 0 -- 282
		while i < #p.enemies do -- 282
			if p.enemies[i + 1].alive then -- 282
				hasAliveEnemy = true -- 284
				break -- 285
			end -- 285
			i = i + 1 -- 282
		end -- 282
	end -- 282
	if p.coverHug then -- 282
		if hasAliveEnemy and not p.coverBlocking then -- 282
			uiInkDraw:drawRect( -- 290
				Rect(covX, barY - 9, 72, 18), -- 290
				toColor(PALETTE.inkWarm, 185 * alpha), -- 290
				0.8, -- 290
				toColor(PALETTE.amber, 200 * alpha) -- 290
			) -- 290
			texts:put( -- 291
				"xs", -- 291
				"背向掩体", -- 291
				covX + 36, -- 291
				barY, -- 291
				toColor(PALETTE.amberCore), -- 291
				0.5, -- 291
				0.5, -- 291
				"Center", -- 291
				0.6, -- 291
				alpha, -- 291
				0 -- 291
			) -- 291
		else -- 291
			uiInkDraw:drawRect( -- 293
				Rect(covX, barY - 9, 54, 18), -- 293
				toColor(PALETTE.cyanDim, 165 * alpha), -- 293
				0.8, -- 293
				toColor(PALETTE.cyanCore, 180 * alpha) -- 293
			) -- 293
			texts:put( -- 294
				"xs", -- 294
				"掩体中", -- 294
				covX + 27, -- 294
				barY, -- 294
				toColor(PALETTE.textBright), -- 294
				0.5, -- 294
				0.5, -- 294
				"Center", -- 294
				0.6, -- 294
				alpha, -- 294
				0 -- 294
			) -- 294
		end -- 294
	elseif assistHintsEnabled and p.coverNear then -- 294
		uiInkDraw:drawRect( -- 297
			Rect(covX, barY - 9, 54, 18), -- 297
			Color( -- 297
				14, -- 297
				17, -- 297
				25, -- 297
				math.floor(150 * alpha + 0.5) -- 297
			), -- 297
			0.8, -- 297
			toColor(PALETTE.silkLine, 165 * alpha) -- 297
		) -- 297
		texts:put( -- 298
			"xs", -- 298
			"可贴靠", -- 298
			covX + 27, -- 298
			barY, -- 298
			toColor(PALETTE.textMid), -- 298
			0.5, -- 298
			0.5, -- 298
			"Center", -- 298
			0.6, -- 298
			alpha, -- 298
			0.08 -- 298
		) -- 298
	end -- 298
	local ____p_isCampaign_5 = p.isCampaign -- 301
	if ____p_isCampaign_5 then -- 301
		local ____opt_0 = p.room.campaign -- 301
		local ____temp_4 = (____opt_0 and ____opt_0.chapter) == "S" -- 301
		if not ____temp_4 then -- 301
			local ____opt_2 = p.room.campaign -- 301
			____temp_4 = (____opt_2 and ____opt_2.chapter) == "C" -- 301
		end -- 301
		____p_isCampaign_5 = ____temp_4 -- 301
	end -- 301
	local showCampaignFear = (____p_isCampaign_5 or p:isCityExplore()) and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming") -- 301
	if p.room.key == "prologue" or p.room.key == "street" or p.room.key == "checkpoint" or showCampaignFear then -- 301
		local subY = by - 24 -- 304
		local frozen = p.escort.state == "frozen" -- 305
		local calming = p.escort.state == "calming" -- 306
		drawSilkVeil( -- 308
			uiDraw, -- 308
			uiArt, -- 308
			"hud_fear_veil", -- 308
			bx + 126, -- 308
			subY + 6, -- 308
			260, -- 308
			30, -- 308
			frozen and PALETTE.inkWarm or PALETTE.inkWash, -- 308
			0.64 * alpha, -- 308
			-1 -- 308
		) -- 308
		texts:put( -- 309
			"xs", -- 309
			"小满 · 惊惧", -- 309
			bx + 14, -- 309
			subY + 6, -- 309
			toColor(frozen and PALETTE.crimsonCore or PALETTE.textMid), -- 309
			0, -- 309
			0.5, -- 309
			"Left", -- 309
			1, -- 309
			alpha, -- 309
			0.08 -- 309
		) -- 309
		local k = 0 -- 311
		do -- 311
			k = 0 -- 312
			while k < FEAR_MAX do -- 312
				local dx = bx + 114 + k * 20 -- 313
				local dy = subY + 6 -- 314
				local lit = k < p.escort.fear -- 315
				local dc = frozen and PALETTE.rouge or PALETTE.amber -- 316
				uiArt:tryPlace( -- 317
					"ink_enso_fine", -- 317
					"fear_ring_" .. tostring(k), -- 317
					dx, -- 317
					dy, -- 317
					14, -- 317
					14, -- 317
					{ -- 317
						color = toColor(lit and dc or PALETTE.silkLine), -- 318
						opacity = (lit and 0.92 or 0.64) * alpha, -- 318
						layer = 2 -- 318
					} -- 318
				) -- 318
				if lit then -- 318
					drawBlossomDot( -- 321
						uiInkDraw, -- 321
						uiArt, -- 321
						"fear_dot_" .. tostring(k), -- 321
						dx, -- 321
						dy, -- 321
						10, -- 321
						dc, -- 321
						0.96 * alpha, -- 321
						3 -- 321
					) -- 321
				end -- 321
				k = k + 1 -- 312
			end -- 312
		end -- 312
		if frozen then -- 312
			local pulse = 0.65 + 0.35 * math.sin(self.time * 7) -- 326
			if assistHintsEnabled then -- 326
				local calmKey = getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) -- 328
				local keyW = math.max( -- 329
					22, -- 329
					visualTextWidth(calmKey, 15) + 10 -- 329
				) -- 329
				drawSilkKeycap( -- 330
					uiInkDraw, -- 330
					texts, -- 330
					bx + 170, -- 330
					subY - 5, -- 330
					keyW, -- 330
					22, -- 330
					calmKey, -- 330
					PALETTE.rouge, -- 330
					alpha * pulse, -- 330
					true -- 330
				) -- 330
				texts:put( -- 331
					"xs", -- 331
					"轻敲安抚", -- 331
					bx + 176 + keyW, -- 331
					subY + 6, -- 331
					toColor(PALETTE.crimsonCore), -- 331
					0, -- 331
					0.5, -- 331
					"Left", -- 331
					0.8, -- 331
					alpha * pulse, -- 331
					0.08 -- 331
				) -- 331
			else -- 331
				texts:put( -- 333
					"xs", -- 333
					"受惊停步", -- 333
					bx + 172, -- 333
					subY + 6, -- 333
					toColor(PALETTE.crimsonCore), -- 333
					0, -- 333
					0.5, -- 333
					"Left", -- 333
					0.8, -- 333
					alpha * pulse, -- 333
					0.08 -- 333
				) -- 333
			end -- 333
		elseif calming then -- 333
			texts:put( -- 336
				"xs", -- 336
				"轻敲安抚中", -- 336
				bx + 172, -- 336
				subY + 6, -- 336
				toColor(PALETTE.emerald), -- 336
				0, -- 336
				0.5, -- 336
				"Left", -- 336
				0.8, -- 336
				alpha, -- 336
				0.08 -- 336
			) -- 336
		end -- 336
	end -- 336
	if not self.roguelikeUiHandled then -- 336
		local ranks = p:getStoryTalentRanks() -- 341
		if ranks ~= nil then -- 341
			local parts = {} -- 343
			if ranks.vitality > 0 then -- 343
				parts[#parts + 1] = "厚甲" .. tostring(ranks.vitality) -- 344
			end -- 344
			if ranks.focus > 0 then -- 344
				parts[#parts + 1] = "凝神" .. tostring(ranks.focus) -- 345
			end -- 345
			if ranks.guard > 0 then -- 345
				parts[#parts + 1] = "护身" .. tostring(ranks.guard) -- 346
			end -- 346
			if ranks.salvage > 0 then -- 346
				parts[#parts + 1] = "拾料" .. tostring(ranks.salvage) -- 347
			end -- 347
			if #parts > 0 then -- 347
				local subY = by - 22 -- 349
				local txt = "本领 · " .. table.concat(parts, " · ") -- 350
				drawSilkVeil( -- 351
					uiDraw, -- 351
					uiArt, -- 351
					"hud_talent_ranks_veil", -- 351
					bx + 126, -- 351
					subY + 6, -- 351
					260, -- 351
					26, -- 351
					PALETTE.inkWash, -- 351
					0.56 * alpha, -- 351
					-1 -- 351
				) -- 351
				texts:put( -- 352
					"xs", -- 352
					txt, -- 352
					bx + 14, -- 352
					subY + 6, -- 352
					toColor(PALETTE.amberCore), -- 352
					0, -- 352
					0.5, -- 352
					"Left", -- 352
					0.8, -- 352
					alpha, -- 352
					0.08 -- 352
				) -- 352
			end -- 352
		elseif p.isCampaign and p.room.campaign ~= nil and (p.room.campaign.chapter == "S" or p.room.campaign.chapter == "C") then -- 352
			local inv = p.run.inventory -- 355
			local items = {} -- 356
			if inv.shield > 0 then -- 356
				items[#items + 1] = "残盾" .. tostring(inv.shield) -- 357
			end -- 357
			if inv.wedge > 0 then -- 357
				items[#items + 1] = "木楔" .. tostring(inv.wedge) -- 358
			end -- 358
			if inv.ammo > 0 then -- 358
				items[#items + 1] = "弹包" .. tostring(inv.ammo) -- 359
			end -- 359
			if inv.scrap > 0 then -- 359
				items[#items + 1] = "木料" .. tostring(inv.scrap) -- 360
			end -- 360
			local companionText = p.run.joined and "小满同行" or "小满等待" -- 361
			local summary = #items > 0 and (companionText .. " · ") .. table.concat(items, " ") or companionText -- 362
			local subY = by - 22 -- 363
			drawSilkVeil( -- 364
				uiDraw, -- 364
				uiArt, -- 364
				"hud_camp_veil", -- 364
				bx + 126, -- 364
				subY + 6, -- 364
				260, -- 364
				26, -- 364
				PALETTE.inkWash, -- 364
				0.54 * alpha, -- 364
				-1 -- 364
			) -- 364
			texts:put( -- 365
				"xs", -- 365
				summary, -- 365
				bx + 14, -- 365
				subY + 6, -- 365
				toColor(p.run.joined and PALETTE.cyanCore or PALETTE.amberCore), -- 365
				0, -- 365
				0.5, -- 365
				"Left", -- 365
				0.8, -- 365
				alpha, -- 365
				0.08 -- 365
			) -- 365
		end -- 365
	end -- 365
end -- 226
function HudRenderer.prototype.drawChildStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 370
	local bx = 28 + safe.left -- 383
	local by = h - 68 - safe.top -- 384
	local alert = p.scavChase or p.dogState == "chase" or p.dogState == "ear" or p.scavSee > 0 -- 385
	local hiddenInBrush = p.inBrushCover and not alert -- 386
	local leadCol = alert and PALETTE.rouge or ((p.player.crouch or hiddenInBrush) and PALETTE.emerald or PALETTE.amberCore) -- 387
	drawSilkVeil( -- 389
		uiDraw, -- 389
		uiArt, -- 389
		"hud_child_veil", -- 389
		bx + 144, -- 389
		by + 22, -- 389
		316, -- 389
		48, -- 389
		alert and PALETTE.inkWarm or PALETTE.inkWash, -- 389
		0.58 * alpha, -- 389
		-1 -- 389
	) -- 389
	texts:put( -- 390
		"md", -- 390
		alert and "危" or (hiddenInBrush and "隐" or "满"), -- 390
		bx + 16, -- 390
		by + 22, -- 390
		toColor(leadCol), -- 390
		0.5, -- 390
		0.5, -- 390
		"Center", -- 390
		0, -- 390
		alpha, -- 390
		0.1 -- 390
	) -- 390
	uiInkDraw:drawSegment( -- 391
		Vec2(bx + 32, by + 7), -- 391
		Vec2(bx + 32, by + 37), -- 391
		0.8, -- 391
		toColor(PALETTE.silkDim, 130 * alpha) -- 391
	) -- 391
	texts:put( -- 392
		"xs", -- 392
		"小满 · 潜行", -- 392
		bx + 44, -- 392
		by + 33, -- 392
		toColor(PALETTE.amberCore), -- 392
		0, -- 392
		0.5, -- 392
		"Left", -- 392
		1.4, -- 392
		alpha, -- 392
		0.08 -- 392
	) -- 392
	local posture = assistHintsEnabled and "轻步前行 · 保持隐蔽" or "轻步前行" -- 394
	local col = PALETTE.textMid -- 395
	if alert then -- 395
		posture = (p.scavChase or p.dogState == "chase") and (assistHintsEnabled and "已被发现 · 速寻隐蔽" or "已被发现") or (assistHintsEnabled and "引起警觉 · 停步蹲伏" or "引起警觉") -- 397
		col = PALETTE.crimsonCore -- 400
	elseif hiddenInBrush then -- 400
		posture = assistHintsEnabled and "草丛隐蔽 · 猎犬难察" or "草丛隐蔽" -- 402
		col = PALETTE.emerald -- 403
	elseif p.player.crouch then -- 403
		posture = assistHintsEnabled and "低姿伏行 · 匿迹于影" or "低姿伏行" -- 405
		col = PALETTE.emerald -- 406
	elseif p.hasBottle then -- 406
		posture = assistHintsEnabled and getActiveTarget():adaptHintSentence(inputMode == "kbm" and "手持陶瓶 · 按住 [F] 或左键瞄投" or "手持陶瓶 · 按住 [F] 瞄投", inputMode, gamepadLayout) or "手持陶瓶" -- 408
		col = PALETTE.amberCore -- 415
	end -- 415
	texts:put( -- 417
		"xs", -- 417
		posture, -- 417
		bx + 44, -- 417
		by + 12, -- 417
		toColor(col), -- 417
		0, -- 417
		0.5, -- 417
		"Left", -- 417
		0.6, -- 417
		alpha, -- 417
		0.08 -- 417
	) -- 417
end -- 370
function HudRenderer.prototype.drawChapterBadge(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, inputMode, safe, touchOverlayVisible, pointerUi, pointerInside, pauseAvoidUi) -- 420
	if pointerInside == nil then -- 420
		pointerInside = false -- 433
	end -- 433
	if pauseAvoidUi == nil then -- 433
		pauseAvoidUi = 0 -- 434
	end -- 434
	local theme = themeOf(p.room.key) -- 436
	local rx = w - 32 - safe.right - pauseAvoidUi -- 437
	local cy = h - 44 - safe.top -- 438
	local pauseTip = inputMode == "gamepad" and "START 暂歇" or "Esc / 点击 暂歇" -- 439
	local box = self:getChapterPauseRect(w, h, safe, touchOverlayVisible) -- 440
	local hover = inputMode == "kbm" and not touchOverlayVisible and pointerInside and pointerUi ~= nil and box.width > 0 and box:containsPoint(pointerUi) -- 441
	drawSilkVeil( -- 444
		uiDraw, -- 444
		uiArt, -- 444
		"hud_chap_veil", -- 444
		rx - 82, -- 444
		cy, -- 444
		240, -- 444
		44, -- 444
		hover and PALETTE.inkWarm or PALETTE.inkWash, -- 444
		(hover and 0.72 or 0.44) * alpha, -- 444
		-1 -- 444
	) -- 444
	if hover then -- 444
		uiInkDraw:drawRect( -- 446
			box, -- 446
			Color(0, 0, 0, 0), -- 446
			0.9, -- 446
			toColor(PALETTE.amber, 175 * alpha) -- 446
		) -- 446
	end -- 446
	texts:put( -- 448
		"xs", -- 448
		(theme.numeralZh .. " · ") .. theme.titleZh, -- 448
		rx, -- 448
		touchOverlayVisible and cy or cy + 9, -- 448
		toColor(PALETTE.textBright), -- 448
		1, -- 448
		0.5, -- 448
		"Right", -- 448
		1.2, -- 448
		alpha, -- 448
		0.08 -- 448
	) -- 448
	if not touchOverlayVisible then -- 448
		texts:put( -- 450
			"xs", -- 450
			pauseTip, -- 450
			rx, -- 450
			cy - 11, -- 450
			toColor(hover and PALETTE.amberCore or PALETTE.textDim), -- 450
			1, -- 450
			0.5, -- 450
			"Right", -- 450
			1, -- 450
			(hover and 0.98 or 0.78) * alpha, -- 450
			0.08 -- 450
		) -- 450
	end -- 450
end -- 420
function HudRenderer.prototype.drawContextualObjective(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 454
	local touchMode = inputMode == "touch" -- 468
	local talentOffers = p:getStoryTalentOffers() -- 469
	if not self.roguelikeUiHandled and #talentOffers > 0 and not p.craftBench.active and not p.reloadOpen then -- 469
		local boxes = self:talentCardRects( -- 471
			w, -- 471
			h, -- 471
			#talentOffers, -- 471
			touchMode, -- 471
			safe.top -- 471
		) -- 471
		local cx = w * 0.5 -- 472
		local titleY = h - 54 - safe.top -- 473
		local talentHint = inputMode == "gamepad" and "护送本领三选一 · LB/RB 择项 · L3 确认或点选" or (touchMode and "护送本领三选一 · 轻触卡面习得" or "护送本领三选一 · 按 1 / 2 / 3 或点击习得") -- 474
		drawSilkVeil( -- 479
			uiDraw, -- 479
			uiArt, -- 479
			"hud_talent_head_veil", -- 479
			cx, -- 479
			titleY, -- 479
			410, -- 479
			26, -- 479
			PALETTE.inkWash, -- 479
			0.72 * alpha, -- 479
			-1 -- 479
		) -- 479
		drawHairline( -- 480
			uiInkDraw, -- 480
			uiArt, -- 480
			"hud_talent_head_line", -- 480
			cx, -- 480
			titleY + 13, -- 480
			330, -- 480
			PALETTE.amber, -- 480
			0.52 * alpha, -- 480
			true, -- 480
			2 -- 480
		) -- 480
		texts:put( -- 481
			"xs", -- 481
			talentHint, -- 481
			cx, -- 481
			titleY, -- 481
			toColor(PALETTE.amberCore), -- 481
			0.5, -- 481
			0.5, -- 481
			"Center", -- 481
			1.2, -- 481
			alpha, -- 481
			0.08 -- 481
		) -- 481
		local ti = 0 -- 483
		do -- 483
			ti = 0 -- 484
			while ti < #talentOffers do -- 484
				local box = boxes[ti + 1] -- 485
				local bx = box.x -- 486
				local by = box.y -- 487
				local bh = box.height -- 488
				local cy = by + bh * 0.5 -- 489
				local gpFocus = inputMode == "gamepad" and ti == self.talentSelected -- 490
				local borderCol = gpFocus and PALETTE.rouge or PALETTE.amber -- 491
				uiDraw:drawRect( -- 492
					box, -- 493
					toColor( -- 494
						gpFocus and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 494
						math.floor((gpFocus and 235 or 215) * alpha + 0.5) -- 494
					), -- 494
					gpFocus and 1.5 or 0.9, -- 495
					toColor( -- 496
						borderCol, -- 496
						math.floor((gpFocus and 235 or 185) * alpha + 0.5) -- 496
					) -- 496
				) -- 496
				if inputMode == "kbm" then -- 496
					drawSilkKeycap( -- 499
						uiInkDraw, -- 499
						texts, -- 499
						bx + 8, -- 499
						cy - 11, -- 499
						22, -- 499
						22, -- 499
						"" .. tostring(ti + 1), -- 499
						borderCol, -- 499
						alpha, -- 499
						true -- 499
					) -- 499
					texts:put( -- 500
						"xs", -- 500
						talentNames[talentOffers[ti + 1]], -- 500
						bx + 38, -- 500
						cy, -- 500
						toColor(PALETTE.textBright), -- 500
						0, -- 500
						0.5, -- 500
						"Left", -- 500
						0.6, -- 500
						alpha, -- 500
						0.08 -- 500
					) -- 500
				else -- 500
					drawBlossomDot( -- 502
						uiInkDraw, -- 502
						uiArt, -- 502
						"hud_talent_dot_" .. tostring(ti), -- 502
						bx + 18, -- 502
						cy, -- 502
						gpFocus and 12 or 8, -- 502
						borderCol, -- 502
						alpha, -- 502
						4 -- 502
					) -- 502
					texts:put( -- 503
						"xs", -- 503
						talentNames[talentOffers[ti + 1]], -- 503
						bx + 34, -- 503
						cy, -- 503
						toColor(PALETTE.textBright), -- 503
						0, -- 503
						0.5, -- 503
						"Left", -- 503
						0.6, -- 503
						alpha, -- 503
						0.08 -- 503
					) -- 503
				end -- 503
				ti = ti + 1 -- 484
			end -- 484
		end -- 484
	end -- 484
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and p.room.story ~= nil and p.room.story.gate ~= nil then -- 484
		local g = p.room.story.gate -- 513
		if p.phase == "gate-wait" or p.phase == "gate-hand" then -- 513
			local bw = 400 -- 515
			local cx = w * 0.5 -- 516
			local by = h - 64 - safe.top -- 517
			local tied = p.phase == "gate-hand" -- 518
			local ratio = tied and 1 or math.max( -- 519
				0, -- 519
				math.min( -- 519
					1, -- 519
					p.handTicks / math.max(1, p.handNeedTicks) -- 519
				) -- 519
			) -- 519
			local holdInteractKey = getActiveTarget():adaptWorldKeyTag("按住 E", inputMode, gamepadLayout) -- 520
			local reholdInteractKey = getActiveTarget():adaptWorldKeyTag("松开再按住 E", inputMode, gamepadLayout) -- 521
			local label = tied and "我们走吧。" or (p.handTicks > 0 and (("牵起小满 · " .. tostring(p.handTicks)) .. " / ") .. tostring(p.handNeedTicks) or (p.handArmed and holdInteractKey .. " · 把手伸给她" or reholdInteractKey .. " · 把手伸给她")) -- 522
			drawSilkVeil( -- 526
				uiDraw, -- 526
				uiArt, -- 526
				"hud_hand_veil", -- 526
				cx, -- 526
				by + 18, -- 526
				bw + 90, -- 526
				48, -- 526
				PALETTE.inkWash, -- 526
				0.76 * alpha, -- 526
				-1 -- 526
			) -- 526
			drawHairline( -- 527
				uiInkDraw, -- 527
				uiArt, -- 527
				"hud_hand_top", -- 527
				cx, -- 527
				by + 39, -- 527
				bw - 20, -- 527
				PALETTE.amber, -- 527
				0.55 * alpha, -- 527
				false, -- 527
				2 -- 527
			) -- 527
			texts:put( -- 528
				"xs", -- 528
				label, -- 528
				cx, -- 528
				by + 26, -- 528
				toColor(PALETTE.textBright), -- 528
				0.5, -- 528
				0.5, -- 528
				"Center", -- 528
				1.8, -- 528
				alpha, -- 528
				0.08 -- 528
			) -- 528
			local pbw = bw - 80 -- 530
			local pbx = cx - pbw * 0.5 -- 531
			local pby = by + 9 -- 532
			uiInkDraw:drawSegment( -- 533
				Vec2(pbx, pby), -- 533
				Vec2(pbx + pbw, pby), -- 533
				1.4, -- 533
				toColor(PALETTE.silkDim, 115 * alpha) -- 533
			) -- 533
			if ratio > 0.002 then -- 533
				uiInkDraw:drawSegment( -- 535
					Vec2(pbx, pby), -- 535
					Vec2(pbx + pbw * ratio, pby), -- 535
					2.8, -- 535
					toColor(PALETTE.amber, 230 * alpha) -- 535
				) -- 535
				uiInkDraw:drawSegment( -- 536
					Vec2(pbx, pby), -- 536
					Vec2(pbx + pbw * ratio, pby), -- 536
					1, -- 536
					toColor(PALETTE.amberCore, 165 * alpha) -- 536
				) -- 536
			end -- 536
			uiArt:tryPlace( -- 538
				"ink_enso_fine", -- 538
				"hand_knock_1", -- 538
				pbx + pbw * 0.62, -- 538
				pby, -- 538
				11, -- 538
				11, -- 538
				{ -- 538
					color = toColor(PALETTE.amber), -- 539
					opacity = (p.knocks >= 1 and 0.9 or 0.45) * alpha, -- 539
					layer = 3 -- 539
				} -- 539
			) -- 539
			uiArt:tryPlace( -- 541
				"ink_enso_fine", -- 541
				"hand_knock_2", -- 541
				pbx + pbw * 0.72, -- 541
				pby, -- 541
				11, -- 541
				11, -- 541
				{ -- 541
					color = toColor(PALETTE.amber), -- 542
					opacity = (p.knocks >= 2 and 0.9 or 0.45) * alpha, -- 542
					layer = 3 -- 542
				} -- 542
			) -- 542
		end -- 542
		if p.phase == "gate-hold" or p.phase == "gate-idle" then -- 542
			local bw = 400 -- 546
			local cx = w * 0.5 -- 547
			local by = h - 64 - safe.top -- 548
			local ratio = math.max( -- 549
				0, -- 549
				math.min( -- 549
					1, -- 549
					p.gateTick / math.max(1, g.holdTicks) -- 549
				) -- 549
			) -- 549
			local secLeft = math.max(0, (g.holdTicks - p.gateTick) / 60) -- 550
			local secStr = __TS__NumberToFixed(secLeft, 1) -- 551
			drawSilkVeil( -- 553
				uiDraw, -- 553
				uiArt, -- 553
				"hud_gate_veil", -- 553
				cx, -- 553
				by + 18, -- 553
				bw + 90, -- 553
				48, -- 553
				PALETTE.inkWash, -- 553
				0.76 * alpha, -- 553
				-1 -- 553
			) -- 553
			drawHairline( -- 554
				uiInkDraw, -- 554
				uiArt, -- 554
				"hud_gate_top", -- 554
				cx, -- 554
				by + 39, -- 554
				bw - 20, -- 554
				PALETTE.rougeSoft, -- 554
				0.55 * alpha, -- 554
				false, -- 554
				2 -- 554
			) -- 554
			local idleNeedConfirmLabel = assistHintsEnabled and getActiveTarget():adaptHintSentence( -- 556
				p:isNearGateWinchZone() and "绞盘待命 · 按 [E] 重新守门" or "回左侧绞盘 · 按 [E] 重新守门", -- 558
				inputMode, -- 559
				gamepadLayout -- 560
			) or (p:isNearGateWinchZone() and "绞盘待命" or "回左侧绞盘") -- 560
			local idleReadyLabel = p:isGatePartnerReady() and (p:isNearGateWinchZone() and (assistHintsEnabled and getActiveTarget():adaptHintSentence("小满已就位 · 走入中道或按 [E] 启守", inputMode, gamepadLayout) or "小满已就位 · 绞盘启守") or "小满已就位 · 速回左侧绞盘") or "待小满就位 · 守在左侧绞盘" -- 563
			local label = p.phase == "gate-idle" and (p.gateNeedConfirm and idleNeedConfirmLabel or idleReadyLabel) or ("城门死守 · 余 " .. secStr) .. " 秒" -- 570
			texts:put( -- 573
				"xs", -- 573
				label, -- 573
				cx, -- 573
				by + 26, -- 573
				toColor(PALETTE.textBright), -- 573
				0.5, -- 573
				0.5, -- 573
				"Center", -- 573
				1.8, -- 573
				alpha, -- 573
				0.08 -- 573
			) -- 573
			local pbw = bw - 80 -- 575
			local pbx = cx - pbw * 0.5 -- 576
			local pby = by + 9 -- 577
			uiInkDraw:drawSegment( -- 578
				Vec2(pbx, pby), -- 578
				Vec2(pbx + pbw, pby), -- 578
				1.4, -- 578
				toColor(PALETTE.silkDim, 115 * alpha) -- 578
			) -- 578
			if ratio > 0.002 then -- 578
				uiInkDraw:drawSegment( -- 580
					Vec2(pbx, pby), -- 580
					Vec2(pbx + pbw * ratio, pby), -- 580
					2.8, -- 580
					toColor(PALETTE.rouge, 230 * alpha) -- 580
				) -- 580
				uiInkDraw:drawSegment( -- 581
					Vec2(pbx, pby), -- 581
					Vec2(pbx + pbw * ratio, pby), -- 581
					1, -- 581
					toColor(PALETTE.crimsonCore, 165 * alpha) -- 581
				) -- 581
			end -- 581
			local waves = {0, 540 / 2700, 900 / 2700, 1500 / 2700} -- 583
			local k = 0 -- 584
			do -- 584
				k = 0 -- 585
				while k < #waves do -- 585
					local wx = pbx + pbw * waves[k + 1] -- 586
					local passed = p.gateSpawned > k -- 587
					if passed then -- 587
						drawBlossomDot( -- 589
							uiInkDraw, -- 589
							uiArt, -- 589
							"gate_wave_" .. tostring(k), -- 589
							wx, -- 589
							pby, -- 589
							10, -- 589
							PALETTE.moonPale, -- 589
							0.92 * alpha, -- 589
							3 -- 589
						) -- 589
					else -- 589
						uiArt:tryPlace( -- 591
							"ink_enso_fine", -- 591
							"gate_wave_" .. tostring(k), -- 591
							wx, -- 591
							pby, -- 591
							11, -- 591
							11, -- 591
							{ -- 591
								color = toColor(PALETTE.rouge), -- 592
								opacity = 0.84 * alpha, -- 592
								layer = 3 -- 592
							} -- 592
						) -- 592
					end -- 592
					k = k + 1 -- 585
				end -- 585
			end -- 585
		end -- 585
		return -- 597
	end -- 597
end -- 454
function HudRenderer.prototype.drawWorldPrompts(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, prompts, cam, alpha, uiScale, safe, clickMode, inputMode, pointerUi, pointerInside) -- 602
	if clickMode == nil then -- 602
		clickMode = "none" -- 613
	end -- 613
	if inputMode == nil then -- 613
		inputMode = "kbm" -- 614
	end -- 614
	if pointerInside == nil then -- 614
		pointerInside = false -- 616
	end -- 616
	local bob = math.sin(self.time * 3.4) * 2.8 -- 618
	local viewW = cam.viewW / uiScale -- 619
	local viewH = cam.viewH / uiScale -- 620
	local i = 0 -- 621
	do -- 621
		i = 0 -- 622
		while i < #prompts do -- 622
			local pr = prompts[i + 1] -- 623
			local keyW = math.max( -- 624
				24, -- 624
				visualTextWidth(pr.keyTag, 15) + 16 -- 624
			) -- 624
			local labelW = visualTextWidth(pr.label, 15) -- 625
			local pillW = keyW + labelW + 24 -- 626
			local padX = math.max(115, pillW * 0.5 + 24) -- 627
			local point = cam:worldToScreen(pr.x, pr.y) -- 628
			local sx = math.max( -- 629
				padX + safe.left, -- 629
				math.min(viewW - padX - safe.right, point.x / uiScale) -- 629
			) -- 629
			local sy = math.max( -- 630
				96 + safe.bottom, -- 630
				math.min(viewH - 110 - safe.top, point.y / uiScale + bob) -- 630
			) -- 630
			local px = sx - pillW * 0.5 -- 632
			local py = sy - 12 -- 633
			local pillRect = Rect(px - 10, py - 5, pillW + 20, 34) -- 634
			local hover = i == 0 and clickMode ~= "none" and inputMode == "kbm" and pointerInside and pointerUi ~= nil and pillRect:containsPoint(pointerUi) -- 635
			if i == 0 and clickMode ~= "none" then -- 635
				self.lastInteractPromptRect = pillRect -- 638
				self.lastInteractPromptMode = clickMode -- 639
			end -- 639
			local accent = hover and PALETTE.amberCore or (pr.urgent and PALETTE.rouge or PALETTE.silkLine) -- 641
			uiInkDraw:drawSegment( -- 643
				Vec2(sx, sy - 14), -- 643
				Vec2(sx, sy - 27), -- 643
				0.8, -- 643
				toColor(accent, 135 * alpha) -- 643
			) -- 643
			drawBlossomDot( -- 644
				uiInkDraw, -- 644
				uiArt, -- 644
				"wp_anchor_" .. tostring(i), -- 644
				sx, -- 644
				sy - 28, -- 644
				7, -- 644
				accent, -- 644
				0.85 * alpha, -- 644
				3 -- 644
			) -- 644
			drawSilkVeil( -- 646
				uiDraw, -- 646
				uiArt, -- 646
				"wp_bg_" .. tostring(i), -- 646
				sx, -- 646
				py + 12, -- 646
				pillW + 40, -- 646
				32, -- 646
				hover and PALETTE.inkWarm or PALETTE.inkWash, -- 646
				(hover and 0.9 or 0.78) * alpha, -- 646
				0 -- 646
			) -- 646
			if hover then -- 646
				uiInkDraw:drawRect( -- 648
					pillRect, -- 648
					Color(0, 0, 0, 0), -- 648
					1, -- 648
					toColor(PALETTE.amberCore, 210 * alpha) -- 648
				) -- 648
			end -- 648
			drawHairline( -- 650
				uiInkDraw, -- 650
				uiArt, -- 650
				"wp_line_" .. tostring(i), -- 650
				sx, -- 650
				py + 24, -- 650
				pillW + 4, -- 650
				accent, -- 650
				(hover and 0.78 or 0.45) * alpha, -- 650
				false, -- 650
				2 -- 650
			) -- 650
			drawSilkKeycap( -- 651
				uiInkDraw, -- 651
				texts, -- 651
				px + 2, -- 651
				py + 2, -- 651
				keyW, -- 651
				20, -- 651
				pr.keyTag, -- 651
				accent, -- 651
				alpha, -- 651
				pr.urgent or hover -- 651
			) -- 651
			texts:put( -- 652
				"xs", -- 652
				pr.label, -- 652
				px + keyW + 12, -- 652
				py + 12, -- 652
				toColor(hover and PALETTE.amberCore or PALETTE.textBright), -- 652
				0, -- 652
				0.5, -- 652
				"Left", -- 652
				0.8, -- 652
				alpha, -- 652
				0.08 -- 652
			) -- 652
			local isHoldPrompt = i == 0 and clickMode == "hold" or pr.progress ~= nil and pr.progress > 0.005 -- 655
			if isHoldPrompt then -- 655
				local barW = pillW + 8 -- 657
				local barH = 4 -- 658
				local barX = sx - barW * 0.5 -- 659
				local barY = py - 5 -- 660
				local prog = math.max( -- 661
					0, -- 661
					math.min(1, pr.progress or 0) -- 661
				) -- 661
				uiDraw:drawRect( -- 662
					Rect(barX, barY, barW, barH), -- 662
					Color( -- 662
						14, -- 662
						18, -- 662
						26, -- 662
						math.floor(215 * alpha + 0.5) -- 662
					), -- 662
					0.7, -- 662
					toColor(PALETTE.amber, 145 * alpha) -- 662
				) -- 662
				if prog > 0.005 then -- 662
					local fillW = math.max(4, barW * prog) -- 664
					uiDraw:drawRect( -- 665
						Rect(barX, barY, fillW, barH), -- 665
						toColor(PALETTE.amberCore, 245 * alpha) -- 665
					) -- 665
					fillRadialGlow( -- 666
						uiGlow, -- 667
						barX + fillW, -- 668
						barY + barH * 0.5, -- 669
						18, -- 670
						8, -- 671
						toColor(PALETTE.amberCore, 135 * alpha), -- 672
						Color(PALETTE.amberCore.r, PALETTE.amberCore.g, PALETTE.amberCore.b, 0), -- 673
						10 -- 674
					) -- 674
				end -- 674
			end -- 674
			i = i + 1 -- 622
		end -- 622
	end -- 622
end -- 602
function HudRenderer.prototype.drawReticle(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, uiScale, touchMode) -- 681
	local mx = p.aimX / uiScale -- 691
	local my = p.aimY / uiScale -- 692
	if mx <= 0 and my <= 0 then -- 692
		return -- 694
	end -- 694
	if p.childMode then -- 694
		local aiming = p.room.key == "village" and p.hasBottle -- 698
		if touchMode and (not aiming or p.aimHold <= 0) then -- 698
			return -- 700
		end -- 700
		local col = aiming and PALETTE.amberCore or PALETTE.silkDim -- 702
		uiInkDraw:drawDot( -- 703
			Vec2(mx, my), -- 703
			aiming and 2 or 1.6, -- 703
			toColor(col, aiming and 215 or 120) -- 703
		) -- 703
		if aiming then -- 703
			local sz = p.aimHold > 0 and 32 or 24 -- 705
			uiArt:tryPlace( -- 706
				"ink_enso_fine", -- 706
				"reticle_child", -- 706
				mx, -- 706
				my, -- 706
				sz, -- 706
				sz, -- 706
				{ -- 706
					color = toColor(PALETTE.amberCore), -- 707
					opacity = 0.82, -- 707
					angle = self.time * 24, -- 707
					layer = 5 -- 707
				} -- 707
			) -- 707
		end -- 707
		return -- 710
	end -- 710
	local wAim = cam:screenToWorld(p.aimX, p.aimY) -- 713
	local onEnemy = false -- 714
	local i = 0 -- 715
	do -- 715
		i = 0 -- 716
		while i < #p.enemies do -- 716
			local e = p.enemies[i + 1] -- 717
			local ey = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 718
			if e.alive and math.abs(wAim.x - e.x) <= e.w * 0.85 and wAim.y >= ey - 6 and wAim.y <= ey + e.h + 6 then -- 718
				onEnemy = true -- 720
			end -- 720
			i = i + 1 -- 716
		end -- 716
	end -- 716
	local col = onEnemy and PALETTE.rouge or PALETTE.textBright -- 724
	local gap = (onEnemy and 5.5 or 7) + vfx.crosshairKick * 0.72 -- 725
	local arm = onEnemy and 8.5 or 9.5 -- 726
	local bg = Color(10, 12, 18, 160) -- 727
	uiInkDraw:drawSegment( -- 729
		Vec2(mx - gap - arm, my), -- 729
		Vec2(mx - gap, my), -- 729
		2.1, -- 729
		bg -- 729
	) -- 729
	uiInkDraw:drawSegment( -- 730
		Vec2(mx + gap, my), -- 730
		Vec2(mx + gap + arm, my), -- 730
		2.1, -- 730
		bg -- 730
	) -- 730
	uiInkDraw:drawSegment( -- 731
		Vec2(mx, my - gap - arm), -- 731
		Vec2(mx, my - gap), -- 731
		2.1, -- 731
		bg -- 731
	) -- 731
	uiInkDraw:drawSegment( -- 732
		Vec2(mx, my + gap), -- 732
		Vec2(mx, my + gap + arm), -- 732
		2.1, -- 732
		bg -- 732
	) -- 732
	uiInkDraw:drawSegment( -- 734
		Vec2(mx - gap - arm, my), -- 734
		Vec2(mx - gap, my), -- 734
		1.1, -- 734
		toColor(col, 230) -- 734
	) -- 734
	uiInkDraw:drawSegment( -- 735
		Vec2(mx + gap, my), -- 735
		Vec2(mx + gap + arm, my), -- 735
		1.1, -- 735
		toColor(col, 230) -- 735
	) -- 735
	uiInkDraw:drawSegment( -- 736
		Vec2(mx, my - gap - arm), -- 736
		Vec2(mx, my - gap), -- 736
		1.1, -- 736
		toColor(col, 230) -- 736
	) -- 736
	uiInkDraw:drawSegment( -- 737
		Vec2(mx, my + gap), -- 737
		Vec2(mx, my + gap + arm), -- 737
		1.1, -- 737
		toColor(col, 230) -- 737
	) -- 737
	uiInkDraw:drawDot( -- 738
		Vec2(mx, my), -- 738
		1.8, -- 738
		toColor(onEnemy and PALETTE.crimsonCore or PALETTE.textBright, 240) -- 738
	) -- 738
	if onEnemy then -- 738
		local sz = 30 + math.sin(self.time * 11) * 1.8 -- 741
		uiArt:tryPlace( -- 742
			"ink_enso_fine", -- 742
			"reticle_lock", -- 742
			mx, -- 742
			my, -- 742
			sz, -- 742
			sz, -- 742
			{ -- 742
				color = toColor(PALETTE.rouge), -- 743
				opacity = 0.88, -- 743
				angle = self.time * 38, -- 743
				layer = 5 -- 743
			} -- 743
		) -- 743
		fillRadialGlow( -- 745
			uiGlow, -- 745
			mx, -- 745
			my, -- 745
			16, -- 745
			16, -- 745
			toColor(PALETTE.rouge, 30), -- 745
			Color(182, 58, 56, 0), -- 745
			10 -- 745
		) -- 745
	end -- 745
end -- 681
return ____exports -- 681
