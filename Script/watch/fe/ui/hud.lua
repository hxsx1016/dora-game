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
	local isPortraitBand = overrideW > 0 -- 117
	local hudAlpha = math.max(0, 1 - letterboxFrac * 1.15) -- 118
	if not skipWorldOverlays then -- 118
		self.lastInteractPromptRect = nil -- 120
		self.lastInteractPromptMode = "none" -- 121
		self.activeWorldPrompt = false -- 122
	end -- 122
	if screenHud and hudAlpha > 0.05 then -- 122
		if p.childMode then -- 122
			self:drawChildStatus( -- 127
				uiDraw, -- 127
				uiInkDraw, -- 127
				uiArt, -- 127
				texts, -- 127
				p, -- 127
				h, -- 127
				hudAlpha, -- 127
				assistHintsEnabled, -- 127
				inputMode, -- 127
				gamepadLayout, -- 127
				safe -- 127
			) -- 127
		else -- 127
			self:drawSoldierStatus( -- 129
				uiDraw, -- 129
				uiInkDraw, -- 129
				uiArt, -- 129
				texts, -- 129
				p, -- 129
				h, -- 129
				hudAlpha, -- 129
				assistHintsEnabled, -- 129
				inputMode, -- 129
				gamepadLayout, -- 129
				safe -- 129
			) -- 129
		end -- 129
		local effectivePauseAvoid = touchOverlayVisible and not isPortraitBand and (touchPauseAvoidUi ~= nil and touchPauseAvoidUi or 208) or 0 -- 132
		self:drawChapterBadge( -- 135
			uiDraw, -- 135
			uiInkDraw, -- 135
			uiArt, -- 135
			texts, -- 135
			p, -- 135
			w, -- 135
			h, -- 135
			hudAlpha, -- 135
			inputMode, -- 135
			safe, -- 135
			touchOverlayVisible, -- 135
			pointerUi, -- 135
			pointerInside, -- 135
			effectivePauseAvoid, -- 135
			isPortraitBand -- 135
		) -- 135
		self:drawContextualObjective( -- 136
			uiDraw, -- 136
			uiInkDraw, -- 136
			uiArt, -- 136
			texts, -- 136
			p, -- 136
			w, -- 136
			h, -- 136
			hudAlpha, -- 136
			assistHintsEnabled, -- 136
			inputMode, -- 136
			gamepadLayout, -- 136
			safe -- 136
		) -- 136
	end -- 136
	if not skipWorldOverlays and hudAlpha > 0.05 then -- 136
		if assistHintsEnabled then -- 136
			local prompt = deriveWorldPrompt(p) -- 141
			if prompt ~= nil then -- 141
				self.activeWorldPrompt = true -- 143
				local clickMode = prompt.keyTag == "E" and "tap" or ((prompt.keyTag == "按住 E" or prompt.keyTag == "松开再按住 E") and "hold" or "none") -- 144
				local adapted = { -- 147
					x = prompt.x, -- 148
					y = prompt.y, -- 149
					keyTag = getActiveTarget():adaptWorldKeyTag(prompt.keyTag, inputMode, gamepadLayout), -- 150
					label = prompt.label, -- 151
					urgent = prompt.urgent, -- 152
					progress = prompt.progress -- 153
				} -- 153
				self:drawWorldPrompts( -- 155
					uiDraw, -- 155
					uiInkDraw, -- 155
					uiArt, -- 155
					uiGlow, -- 155
					texts, -- 155
					{adapted}, -- 155
					cam, -- 155
					hudAlpha, -- 155
					uiScale, -- 155
					safe, -- 155
					clickMode, -- 155
					inputMode, -- 155
					pointerUi, -- 155
					pointerInside -- 155
				) -- 155
			end -- 155
		end -- 155
		if vfx.deflectFlash > 0.25 then -- 155
			local dx = cam:sx(vfx.deflectX) / uiScale -- 160
			local dy = cam:sy(vfx.deflectY) / uiScale + 34 + (1 - vfx.deflectFlash) * 16 -- 161
			texts:put( -- 162
				"sm", -- 162
				"掩体挡下", -- 162
				dx, -- 162
				dy, -- 162
				toColor(PALETTE.textBright), -- 162
				0.5, -- 162
				0.5, -- 162
				"Center", -- 162
				2, -- 162
				vfx.deflectFlash, -- 162
				0.1 -- 162
			) -- 162
		end -- 162
	end -- 162
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 167
	local inPrologueIntro = (p.room.key == "prologue" or p.room.key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 168
	local canRetryNow = not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() -- 170
	if screenHud and retryHoldProgress > 0.02 and canRetryNow then -- 170
		local cx = w * 0.5 -- 172
		local cy = h - 32 - safe.top -- 173
		local bw = 240 -- 174
		local isMaleRoguelike = p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() -- 175
		local holdKey = inputMode == "gamepad" and "BACK" or "R" -- 176
		local holdLabel = isMaleRoguelike and ("长按 " .. holdKey) .. " 重开本轮护送" or ("长按 " .. holdKey) .. " 重试检查点" -- 177
		drawSilkVeil( -- 178
			uiDraw, -- 178
			uiArt, -- 178
			"hud_retry_hold_veil", -- 178
			cx, -- 178
			cy, -- 178
			bw + 60, -- 178
			34, -- 178
			PALETTE.inkWarm, -- 178
			0.84, -- 178
			2 -- 178
		) -- 178
		texts:put( -- 179
			"xs", -- 179
			holdLabel, -- 179
			cx, -- 179
			cy + 7, -- 179
			toColor(PALETTE.amberCore), -- 179
			0.5, -- 179
			0.5, -- 179
			"Center", -- 179
			1, -- 179
			0.96, -- 179
			0.08 -- 179
		) -- 179
		local x0 = cx - bw * 0.44 -- 180
		local x1 = cx + bw * 0.44 -- 181
		uiInkDraw:drawSegment( -- 182
			Vec2(x0, cy - 8), -- 182
			Vec2(x1, cy - 8), -- 182
			1.4, -- 182
			toColor(PALETTE.silkDim, 120) -- 182
		) -- 182
		uiInkDraw:drawSegment( -- 183
			Vec2(x0, cy - 8), -- 183
			Vec2( -- 183
				x0 + (x1 - x0) * math.min(1, retryHoldProgress), -- 183
				cy - 8 -- 183
			), -- 183
			2.8, -- 183
			toColor(PALETTE.rouge, 235) -- 183
		) -- 183
	end -- 183
	if not skipWorldOverlays and not suppressReticle then -- 183
		self:drawReticleOverlay( -- 187
			uiInkDraw, -- 187
			uiArt, -- 187
			uiGlow, -- 187
			p, -- 187
			cam, -- 187
			vfx, -- 187
			letterboxFrac, -- 187
			uiScale, -- 187
			inputMode == "touch" -- 187
		) -- 187
	end -- 187
end -- 86
function HudRenderer.prototype.talentCardRects(self, w, h, count, touchMode, safeTop) -- 192
	if touchMode == nil then -- 192
		touchMode = false -- 192
	end -- 192
	if safeTop == nil then -- 192
		safeTop = 0 -- 192
	end -- 192
	if self.talentRectProvider ~= nil then -- 192
		return self:talentRectProvider( -- 194
			w, -- 194
			h, -- 194
			count, -- 194
			touchMode, -- 194
			safeTop -- 194
		) -- 194
	end -- 194
	local out = {} -- 196
	if count <= 0 then -- 196
		return out -- 198
	end -- 198
	local cardW = touchMode and 212 or 204 -- 200
	local cardH = touchMode and 50 or 38 -- 201
	local gap = 14 -- 202
	local totalW = count * cardW + (count - 1) * gap -- 203
	local startX = (w - totalW) * 0.5 -- 204
	local y = h - (touchMode and 132 or 120) - safeTop -- 205
	local i = 0 -- 206
	do -- 206
		i = 0 -- 207
		while i < count do -- 207
			out[#out + 1] = Rect(startX + i * (cardW + gap), y, cardW, cardH) -- 208
			i = i + 1 -- 207
		end -- 207
	end -- 207
	return out -- 210
end -- 192
function HudRenderer.prototype.drawReticleOverlay(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, letterboxFrac, uiScale, touchMode) -- 214
	if touchMode == nil then -- 214
		touchMode = false -- 223
	end -- 223
	if not p.paused and letterboxFrac < 0.5 and not p.gripping and p.escort.state ~= "calming" and not p.gateNeedConfirm and p.phase ~= "prologue-give" then -- 223
		self:drawReticle( -- 227
			uiInkDraw, -- 227
			uiArt, -- 227
			uiGlow, -- 227
			p, -- 227
			cam, -- 227
			vfx, -- 227
			uiScale, -- 227
			touchMode -- 227
		) -- 227
	end -- 227
end -- 214
function HudRenderer.prototype.drawSoldierStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 231
	local bx = 28 + safe.left -- 244
	local by = h - 72 - safe.top -- 245
	local lowHp = p.hp <= 1 -- 246
	local segCount = math.max(1, p.maxHp) -- 248
	local segW = segCount >= 5 and 42 or 54 -- 249
	local segH = 9 -- 250
	local gap = segCount >= 5 and 6 or 8 -- 251
	local veilW = math.max(340, 124 + segCount * (segW + gap)) -- 252
	drawSilkVeil( -- 253
		uiDraw, -- 253
		uiArt, -- 253
		"hud_soldier_veil", -- 253
		bx + veilW * 0.44, -- 253
		by + 24, -- 253
		veilW, -- 253
		56, -- 253
		PALETTE.inkWash, -- 253
		0.62 * alpha, -- 253
		-1 -- 253
	) -- 253
	texts:put( -- 254
		"md", -- 254
		"戍", -- 254
		bx + 16, -- 254
		by + 25, -- 254
		toColor(lowHp and PALETTE.rouge or PALETTE.cyanCore), -- 254
		0.5, -- 254
		0.5, -- 254
		"Center", -- 254
		0, -- 254
		alpha, -- 254
		0.1 -- 254
	) -- 254
	uiInkDraw:drawSegment( -- 255
		Vec2(bx + 32, by + 9), -- 255
		Vec2(bx + 32, by + 40), -- 255
		0.8, -- 255
		toColor(PALETTE.silkDim, 130 * alpha) -- 255
	) -- 255
	texts:put( -- 256
		"xs", -- 256
		"周戍 · 体力", -- 256
		bx + 44, -- 256
		by + 36, -- 256
		toColor(PALETTE.textMid), -- 256
		0, -- 256
		0.5, -- 256
		"Left", -- 256
		1.4, -- 256
		alpha, -- 256
		0.08 -- 256
	) -- 256
	local barX = bx + 44 -- 258
	local barY = by + 16 -- 259
	local i = 0 -- 261
	do -- 261
		i = 0 -- 262
		while i < segCount do -- 262
			local sx = barX + i * (segW + gap) -- 263
			local scx = sx + segW * 0.5 -- 264
			if not uiArt:tryPlace( -- 264
				"ink_bamboo_slot", -- 265
				"hp_slot_" .. tostring(i), -- 265
				scx, -- 265
				barY, -- 265
				segW, -- 265
				segH, -- 265
				{ -- 265
					color = toColor(PALETTE.silkDim), -- 266
					opacity = 0.72 * alpha, -- 266
					layer = 1 -- 266
				} -- 266
			) then -- 266
				uiInkDraw:drawRect( -- 268
					Rect(sx, barY - 3, segW, 6), -- 268
					Color(0, 0, 0, 0), -- 268
					0.8, -- 268
					toColor(PALETTE.silkDim, 145 * alpha) -- 268
				) -- 268
			end -- 268
			if self.ghostHp > i and self.ghostHp > p.hp then -- 268
				local frac = math.min(1, self.ghostHp - i) -- 271
				uiInkDraw:drawRect( -- 272
					Rect(sx + 3, barY - 2, (segW - 6) * frac, 4), -- 272
					toColor(PALETTE.crimsonCore, 150 * alpha) -- 272
				) -- 272
			end -- 272
			if p.hp > i then -- 272
				local pulse = lowHp and 0.72 + 0.28 * math.sin(self.time * 7) or 1 -- 275
				local fillCol = lowHp and PALETTE.rouge or PALETTE.moonPale -- 276
				if not uiArt:tryPlace( -- 276
					"ink_bamboo_slip", -- 277
					"hp_fill_" .. tostring(i), -- 277
					scx, -- 277
					barY, -- 277
					segW, -- 277
					segH, -- 277
					{ -- 277
						color = toColor(fillCol), -- 278
						opacity = 0.94 * alpha * pulse, -- 278
						layer = 2 -- 278
					} -- 278
				) then -- 278
					uiInkDraw:drawRect( -- 280
						Rect(sx + 2, barY - 2.5, segW - 4, 5), -- 280
						toColor(fillCol, 230 * alpha * pulse) -- 280
					) -- 280
				end -- 280
			end -- 280
			i = i + 1 -- 262
		end -- 262
	end -- 262
	local covX = barX + segCount * (segW + gap) + 6 -- 285
	local hasAliveEnemy = false -- 286
	do -- 286
		i = 0 -- 287
		while i < #p.enemies do -- 287
			if p.enemies[i + 1].alive then -- 287
				hasAliveEnemy = true -- 289
				break -- 290
			end -- 290
			i = i + 1 -- 287
		end -- 287
	end -- 287
	if p.coverHug then -- 287
		if hasAliveEnemy and not p.coverBlocking then -- 287
			uiInkDraw:drawRect( -- 295
				Rect(covX, barY - 9, 72, 18), -- 295
				toColor(PALETTE.inkWarm, 185 * alpha), -- 295
				0.8, -- 295
				toColor(PALETTE.amber, 200 * alpha) -- 295
			) -- 295
			texts:put( -- 296
				"xs", -- 296
				"背向掩体", -- 296
				covX + 36, -- 296
				barY, -- 296
				toColor(PALETTE.amberCore), -- 296
				0.5, -- 296
				0.5, -- 296
				"Center", -- 296
				0.6, -- 296
				alpha, -- 296
				0 -- 296
			) -- 296
		else -- 296
			uiInkDraw:drawRect( -- 298
				Rect(covX, barY - 9, 54, 18), -- 298
				toColor(PALETTE.cyanDim, 165 * alpha), -- 298
				0.8, -- 298
				toColor(PALETTE.cyanCore, 180 * alpha) -- 298
			) -- 298
			texts:put( -- 299
				"xs", -- 299
				"掩体中", -- 299
				covX + 27, -- 299
				barY, -- 299
				toColor(PALETTE.textBright), -- 299
				0.5, -- 299
				0.5, -- 299
				"Center", -- 299
				0.6, -- 299
				alpha, -- 299
				0 -- 299
			) -- 299
		end -- 299
	elseif assistHintsEnabled and p.coverNear then -- 299
		uiInkDraw:drawRect( -- 302
			Rect(covX, barY - 9, 54, 18), -- 302
			Color( -- 302
				14, -- 302
				17, -- 302
				25, -- 302
				math.floor(150 * alpha + 0.5) -- 302
			), -- 302
			0.8, -- 302
			toColor(PALETTE.silkLine, 165 * alpha) -- 302
		) -- 302
		texts:put( -- 303
			"xs", -- 303
			"可贴靠", -- 303
			covX + 27, -- 303
			barY, -- 303
			toColor(PALETTE.textMid), -- 303
			0.5, -- 303
			0.5, -- 303
			"Center", -- 303
			0.6, -- 303
			alpha, -- 303
			0.08 -- 303
		) -- 303
	end -- 303
	local ____p_isCampaign_5 = p.isCampaign -- 306
	if ____p_isCampaign_5 then -- 306
		local ____opt_0 = p.room.campaign -- 306
		local ____temp_4 = (____opt_0 and ____opt_0.chapter) == "S" -- 306
		if not ____temp_4 then -- 306
			local ____opt_2 = p.room.campaign -- 306
			____temp_4 = (____opt_2 and ____opt_2.chapter) == "C" -- 306
		end -- 306
		____p_isCampaign_5 = ____temp_4 -- 306
	end -- 306
	local showCampaignFear = (____p_isCampaign_5 or p:isCityExplore()) and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming") -- 306
	if p.room.key == "prologue" or p.room.key == "street" or p.room.key == "checkpoint" or showCampaignFear then -- 306
		local subY = by - 24 -- 309
		local frozen = p.escort.state == "frozen" -- 310
		local calming = p.escort.state == "calming" -- 311
		drawSilkVeil( -- 313
			uiDraw, -- 313
			uiArt, -- 313
			"hud_fear_veil", -- 313
			bx + 126, -- 313
			subY + 6, -- 313
			260, -- 313
			30, -- 313
			frozen and PALETTE.inkWarm or PALETTE.inkWash, -- 313
			0.64 * alpha, -- 313
			-1 -- 313
		) -- 313
		texts:put( -- 314
			"xs", -- 314
			"小满 · 惊惧", -- 314
			bx + 14, -- 314
			subY + 6, -- 314
			toColor(frozen and PALETTE.crimsonCore or PALETTE.textMid), -- 314
			0, -- 314
			0.5, -- 314
			"Left", -- 314
			1, -- 314
			alpha, -- 314
			0.08 -- 314
		) -- 314
		local k = 0 -- 316
		do -- 316
			k = 0 -- 317
			while k < FEAR_MAX do -- 317
				local dx = bx + 114 + k * 20 -- 318
				local dy = subY + 6 -- 319
				local lit = k < p.escort.fear -- 320
				local dc = frozen and PALETTE.rouge or PALETTE.amber -- 321
				uiArt:tryPlace( -- 322
					"ink_enso_fine", -- 322
					"fear_ring_" .. tostring(k), -- 322
					dx, -- 322
					dy, -- 322
					14, -- 322
					14, -- 322
					{ -- 322
						color = toColor(lit and dc or PALETTE.silkLine), -- 323
						opacity = (lit and 0.92 or 0.64) * alpha, -- 323
						layer = 2 -- 323
					} -- 323
				) -- 323
				if lit then -- 323
					drawBlossomDot( -- 326
						uiInkDraw, -- 326
						uiArt, -- 326
						"fear_dot_" .. tostring(k), -- 326
						dx, -- 326
						dy, -- 326
						10, -- 326
						dc, -- 326
						0.96 * alpha, -- 326
						3 -- 326
					) -- 326
				end -- 326
				k = k + 1 -- 317
			end -- 317
		end -- 317
		if frozen then -- 317
			local pulse = 0.65 + 0.35 * math.sin(self.time * 7) -- 331
			if assistHintsEnabled then -- 331
				local calmKey = getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) -- 333
				local keyW = math.max( -- 334
					22, -- 334
					visualTextWidth(calmKey, 15) + 10 -- 334
				) -- 334
				drawSilkKeycap( -- 335
					uiInkDraw, -- 335
					texts, -- 335
					bx + 170, -- 335
					subY - 5, -- 335
					keyW, -- 335
					22, -- 335
					calmKey, -- 335
					PALETTE.rouge, -- 335
					alpha * pulse, -- 335
					true -- 335
				) -- 335
				texts:put( -- 336
					"xs", -- 336
					"轻敲安抚", -- 336
					bx + 176 + keyW, -- 336
					subY + 6, -- 336
					toColor(PALETTE.crimsonCore), -- 336
					0, -- 336
					0.5, -- 336
					"Left", -- 336
					0.8, -- 336
					alpha * pulse, -- 336
					0.08 -- 336
				) -- 336
			else -- 336
				texts:put( -- 338
					"xs", -- 338
					"受惊停步", -- 338
					bx + 172, -- 338
					subY + 6, -- 338
					toColor(PALETTE.crimsonCore), -- 338
					0, -- 338
					0.5, -- 338
					"Left", -- 338
					0.8, -- 338
					alpha * pulse, -- 338
					0.08 -- 338
				) -- 338
			end -- 338
		elseif calming then -- 338
			texts:put( -- 341
				"xs", -- 341
				"轻敲安抚中", -- 341
				bx + 172, -- 341
				subY + 6, -- 341
				toColor(PALETTE.emerald), -- 341
				0, -- 341
				0.5, -- 341
				"Left", -- 341
				0.8, -- 341
				alpha, -- 341
				0.08 -- 341
			) -- 341
		end -- 341
	end -- 341
	if not self.roguelikeUiHandled then -- 341
		local ranks = p:getStoryTalentRanks() -- 346
		if ranks ~= nil then -- 346
			local parts = {} -- 348
			if ranks.vitality > 0 then -- 348
				parts[#parts + 1] = "厚甲" .. tostring(ranks.vitality) -- 349
			end -- 349
			if ranks.focus > 0 then -- 349
				parts[#parts + 1] = "凝神" .. tostring(ranks.focus) -- 350
			end -- 350
			if ranks.guard > 0 then -- 350
				parts[#parts + 1] = "护身" .. tostring(ranks.guard) -- 351
			end -- 351
			if ranks.salvage > 0 then -- 351
				parts[#parts + 1] = "拾料" .. tostring(ranks.salvage) -- 352
			end -- 352
			if #parts > 0 then -- 352
				local subY = by - 22 -- 354
				local txt = "本领 · " .. table.concat(parts, " · ") -- 355
				drawSilkVeil( -- 356
					uiDraw, -- 356
					uiArt, -- 356
					"hud_talent_ranks_veil", -- 356
					bx + 126, -- 356
					subY + 6, -- 356
					260, -- 356
					26, -- 356
					PALETTE.inkWash, -- 356
					0.56 * alpha, -- 356
					-1 -- 356
				) -- 356
				texts:put( -- 357
					"xs", -- 357
					txt, -- 357
					bx + 14, -- 357
					subY + 6, -- 357
					toColor(PALETTE.amberCore), -- 357
					0, -- 357
					0.5, -- 357
					"Left", -- 357
					0.8, -- 357
					alpha, -- 357
					0.08 -- 357
				) -- 357
			end -- 357
		elseif p.isCampaign and p.room.campaign ~= nil and (p.room.campaign.chapter == "S" or p.room.campaign.chapter == "C") then -- 357
			local inv = p.run.inventory -- 360
			local items = {} -- 361
			if inv.shield > 0 then -- 361
				items[#items + 1] = "残盾" .. tostring(inv.shield) -- 362
			end -- 362
			if inv.wedge > 0 then -- 362
				items[#items + 1] = "木楔" .. tostring(inv.wedge) -- 363
			end -- 363
			if inv.ammo > 0 then -- 363
				items[#items + 1] = "弹包" .. tostring(inv.ammo) -- 364
			end -- 364
			if inv.scrap > 0 then -- 364
				items[#items + 1] = "木料" .. tostring(inv.scrap) -- 365
			end -- 365
			local companionText = p.run.joined and "小满同行" or "小满等待" -- 366
			local summary = #items > 0 and (companionText .. " · ") .. table.concat(items, " ") or companionText -- 367
			local subY = by - 22 -- 368
			drawSilkVeil( -- 369
				uiDraw, -- 369
				uiArt, -- 369
				"hud_camp_veil", -- 369
				bx + 126, -- 369
				subY + 6, -- 369
				260, -- 369
				26, -- 369
				PALETTE.inkWash, -- 369
				0.54 * alpha, -- 369
				-1 -- 369
			) -- 369
			texts:put( -- 370
				"xs", -- 370
				summary, -- 370
				bx + 14, -- 370
				subY + 6, -- 370
				toColor(p.run.joined and PALETTE.cyanCore or PALETTE.amberCore), -- 370
				0, -- 370
				0.5, -- 370
				"Left", -- 370
				0.8, -- 370
				alpha, -- 370
				0.08 -- 370
			) -- 370
		end -- 370
	end -- 370
end -- 231
function HudRenderer.prototype.drawChildStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 375
	local bx = 28 + safe.left -- 388
	local by = h - 68 - safe.top -- 389
	local alert = p.scavChase or p.dogState == "chase" or p.dogState == "ear" or p.scavSee > 0 -- 390
	local hiddenInBrush = p.inBrushCover and not alert -- 391
	local leadCol = alert and PALETTE.rouge or ((p.player.crouch or hiddenInBrush) and PALETTE.emerald or PALETTE.amberCore) -- 392
	drawSilkVeil( -- 394
		uiDraw, -- 394
		uiArt, -- 394
		"hud_child_veil", -- 394
		bx + 144, -- 394
		by + 22, -- 394
		316, -- 394
		48, -- 394
		alert and PALETTE.inkWarm or PALETTE.inkWash, -- 394
		0.58 * alpha, -- 394
		-1 -- 394
	) -- 394
	texts:put( -- 395
		"md", -- 395
		alert and "危" or (hiddenInBrush and "隐" or "满"), -- 395
		bx + 16, -- 395
		by + 22, -- 395
		toColor(leadCol), -- 395
		0.5, -- 395
		0.5, -- 395
		"Center", -- 395
		0, -- 395
		alpha, -- 395
		0.1 -- 395
	) -- 395
	uiInkDraw:drawSegment( -- 396
		Vec2(bx + 32, by + 7), -- 396
		Vec2(bx + 32, by + 37), -- 396
		0.8, -- 396
		toColor(PALETTE.silkDim, 130 * alpha) -- 396
	) -- 396
	texts:put( -- 397
		"xs", -- 397
		"小满 · 潜行", -- 397
		bx + 44, -- 397
		by + 33, -- 397
		toColor(PALETTE.amberCore), -- 397
		0, -- 397
		0.5, -- 397
		"Left", -- 397
		1.4, -- 397
		alpha, -- 397
		0.08 -- 397
	) -- 397
	local posture = assistHintsEnabled and "轻步前行 · 保持隐蔽" or "轻步前行" -- 399
	local col = PALETTE.textMid -- 400
	if alert then -- 400
		posture = (p.scavChase or p.dogState == "chase") and (assistHintsEnabled and "已被发现 · 速寻隐蔽" or "已被发现") or (assistHintsEnabled and "引起警觉 · 停步蹲伏" or "引起警觉") -- 402
		col = PALETTE.crimsonCore -- 405
	elseif hiddenInBrush then -- 405
		posture = assistHintsEnabled and "草丛隐蔽 · 猎犬难察" or "草丛隐蔽" -- 407
		col = PALETTE.emerald -- 408
	elseif p.player.crouch then -- 408
		posture = assistHintsEnabled and "低姿伏行 · 匿迹于影" or "低姿伏行" -- 410
		col = PALETTE.emerald -- 411
	elseif p.hasBottle then -- 411
		posture = assistHintsEnabled and getActiveTarget():adaptHintSentence(inputMode == "kbm" and "手持陶瓶 · 按住 [F] 或左键瞄投" or "手持陶瓶 · 按住 [F] 瞄投", inputMode, gamepadLayout) or "手持陶瓶" -- 413
		col = PALETTE.amberCore -- 420
	end -- 420
	texts:put( -- 422
		"xs", -- 422
		posture, -- 422
		bx + 44, -- 422
		by + 12, -- 422
		toColor(col), -- 422
		0, -- 422
		0.5, -- 422
		"Left", -- 422
		0.6, -- 422
		alpha, -- 422
		0.08 -- 422
	) -- 422
end -- 375
function HudRenderer.prototype.drawChapterBadge(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, inputMode, safe, touchOverlayVisible, pointerUi, pointerInside, pauseAvoidUi, isPortraitBand) -- 425
	if pointerInside == nil then -- 425
		pointerInside = false -- 438
	end -- 438
	if pauseAvoidUi == nil then -- 438
		pauseAvoidUi = 0 -- 439
	end -- 439
	if isPortraitBand == nil then -- 439
		isPortraitBand = false -- 440
	end -- 440
	local theme = themeOf(p.room.key) -- 442
	if isPortraitBand then -- 442
		local rx = w - 20 - safe.right -- 445
		local cy = h - 62 - safe.top -- 446
		drawSilkVeil( -- 447
			uiDraw, -- 447
			uiArt, -- 447
			"hud_chap_veil", -- 447
			rx - 70, -- 447
			cy, -- 447
			176, -- 447
			26, -- 447
			PALETTE.inkWash, -- 447
			0.48 * alpha, -- 447
			-1 -- 447
		) -- 447
		texts:put( -- 448
			"xs", -- 448
			(theme.numeralZh .. " · ") .. theme.titleZh, -- 448
			rx, -- 448
			cy, -- 448
			toColor(PALETTE.textBright), -- 448
			1, -- 448
			0.5, -- 448
			"Right", -- 448
			1, -- 448
			alpha, -- 448
			0.08 -- 448
		) -- 448
		return -- 449
	end -- 449
	local rx = w - 32 - safe.right - pauseAvoidUi -- 451
	local cy = h - 44 - safe.top -- 452
	local pauseTip = inputMode == "gamepad" and "START 暂歇" or "Esc / 点击 暂歇" -- 453
	local box = self:getChapterPauseRect(w, h, safe, touchOverlayVisible) -- 454
	local hover = inputMode == "kbm" and not touchOverlayVisible and pointerInside and pointerUi ~= nil and box.width > 0 and box:containsPoint(pointerUi) -- 455
	drawSilkVeil( -- 458
		uiDraw, -- 458
		uiArt, -- 458
		"hud_chap_veil", -- 458
		rx - 82, -- 458
		cy, -- 458
		240, -- 458
		44, -- 458
		hover and PALETTE.inkWarm or PALETTE.inkWash, -- 458
		(hover and 0.72 or 0.44) * alpha, -- 458
		-1 -- 458
	) -- 458
	if hover then -- 458
		uiInkDraw:drawRect( -- 460
			box, -- 460
			Color(0, 0, 0, 0), -- 460
			0.9, -- 460
			toColor(PALETTE.amber, 175 * alpha) -- 460
		) -- 460
	end -- 460
	texts:put( -- 462
		"xs", -- 462
		(theme.numeralZh .. " · ") .. theme.titleZh, -- 462
		rx, -- 462
		touchOverlayVisible and cy or cy + 9, -- 462
		toColor(PALETTE.textBright), -- 462
		1, -- 462
		0.5, -- 462
		"Right", -- 462
		1.2, -- 462
		alpha, -- 462
		0.08 -- 462
	) -- 462
	if not touchOverlayVisible then -- 462
		texts:put( -- 464
			"xs", -- 464
			pauseTip, -- 464
			rx, -- 464
			cy - 11, -- 464
			toColor(hover and PALETTE.amberCore or PALETTE.textDim), -- 464
			1, -- 464
			0.5, -- 464
			"Right", -- 464
			1, -- 464
			(hover and 0.98 or 0.78) * alpha, -- 464
			0.08 -- 464
		) -- 464
	end -- 464
end -- 425
function HudRenderer.prototype.drawContextualObjective(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 468
	local touchMode = inputMode == "touch" -- 482
	local talentOffers = p:getStoryTalentOffers() -- 483
	if not self.roguelikeUiHandled and #talentOffers > 0 and not p.craftBench.active and not p.reloadOpen then -- 483
		local boxes = self:talentCardRects( -- 485
			w, -- 485
			h, -- 485
			#talentOffers, -- 485
			touchMode, -- 485
			safe.top -- 485
		) -- 485
		local cx = w * 0.5 -- 486
		local titleY = h - 54 - safe.top -- 487
		local talentHint = inputMode == "gamepad" and "护送本领三选一 · LB/RB 择项 · L3 确认或点选" or (touchMode and "护送本领三选一 · 轻触卡面习得" or "护送本领三选一 · 按 1 / 2 / 3 或点击习得") -- 488
		drawSilkVeil( -- 493
			uiDraw, -- 493
			uiArt, -- 493
			"hud_talent_head_veil", -- 493
			cx, -- 493
			titleY, -- 493
			410, -- 493
			26, -- 493
			PALETTE.inkWash, -- 493
			0.72 * alpha, -- 493
			-1 -- 493
		) -- 493
		drawHairline( -- 494
			uiInkDraw, -- 494
			uiArt, -- 494
			"hud_talent_head_line", -- 494
			cx, -- 494
			titleY + 13, -- 494
			330, -- 494
			PALETTE.amber, -- 494
			0.52 * alpha, -- 494
			true, -- 494
			2 -- 494
		) -- 494
		texts:put( -- 495
			"xs", -- 495
			talentHint, -- 495
			cx, -- 495
			titleY, -- 495
			toColor(PALETTE.amberCore), -- 495
			0.5, -- 495
			0.5, -- 495
			"Center", -- 495
			1.2, -- 495
			alpha, -- 495
			0.08 -- 495
		) -- 495
		local ti = 0 -- 497
		do -- 497
			ti = 0 -- 498
			while ti < #talentOffers do -- 498
				local box = boxes[ti + 1] -- 499
				local bx = box.x -- 500
				local by = box.y -- 501
				local bh = box.height -- 502
				local cy = by + bh * 0.5 -- 503
				local gpFocus = inputMode == "gamepad" and ti == self.talentSelected -- 504
				local borderCol = gpFocus and PALETTE.rouge or PALETTE.amber -- 505
				uiDraw:drawRect( -- 506
					box, -- 507
					toColor( -- 508
						gpFocus and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 508
						math.floor((gpFocus and 235 or 215) * alpha + 0.5) -- 508
					), -- 508
					gpFocus and 1.5 or 0.9, -- 509
					toColor( -- 510
						borderCol, -- 510
						math.floor((gpFocus and 235 or 185) * alpha + 0.5) -- 510
					) -- 510
				) -- 510
				if inputMode == "kbm" then -- 510
					drawSilkKeycap( -- 513
						uiInkDraw, -- 513
						texts, -- 513
						bx + 8, -- 513
						cy - 11, -- 513
						22, -- 513
						22, -- 513
						"" .. tostring(ti + 1), -- 513
						borderCol, -- 513
						alpha, -- 513
						true -- 513
					) -- 513
					texts:put( -- 514
						"xs", -- 514
						talentNames[talentOffers[ti + 1]], -- 514
						bx + 38, -- 514
						cy, -- 514
						toColor(PALETTE.textBright), -- 514
						0, -- 514
						0.5, -- 514
						"Left", -- 514
						0.6, -- 514
						alpha, -- 514
						0.08 -- 514
					) -- 514
				else -- 514
					drawBlossomDot( -- 516
						uiInkDraw, -- 516
						uiArt, -- 516
						"hud_talent_dot_" .. tostring(ti), -- 516
						bx + 18, -- 516
						cy, -- 516
						gpFocus and 12 or 8, -- 516
						borderCol, -- 516
						alpha, -- 516
						4 -- 516
					) -- 516
					texts:put( -- 517
						"xs", -- 517
						talentNames[talentOffers[ti + 1]], -- 517
						bx + 34, -- 517
						cy, -- 517
						toColor(PALETTE.textBright), -- 517
						0, -- 517
						0.5, -- 517
						"Left", -- 517
						0.6, -- 517
						alpha, -- 517
						0.08 -- 517
					) -- 517
				end -- 517
				ti = ti + 1 -- 498
			end -- 498
		end -- 498
	end -- 498
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and p.room.story ~= nil and p.room.story.gate ~= nil then -- 498
		local g = p.room.story.gate -- 527
		if p.phase == "gate-wait" or p.phase == "gate-hand" then -- 527
			local bw = 400 -- 529
			local cx = w * 0.5 -- 530
			local by = h - 64 - safe.top -- 531
			local tied = p.phase == "gate-hand" -- 532
			local ratio = tied and 1 or math.max( -- 533
				0, -- 533
				math.min( -- 533
					1, -- 533
					p.handTicks / math.max(1, p.handNeedTicks) -- 533
				) -- 533
			) -- 533
			local holdInteractKey = getActiveTarget():adaptWorldKeyTag("按住 E", inputMode, gamepadLayout) -- 534
			local reholdInteractKey = getActiveTarget():adaptWorldKeyTag("松开再按住 E", inputMode, gamepadLayout) -- 535
			local label = tied and "我们走吧。" or (p.handTicks > 0 and (("牵起小满 · " .. tostring(p.handTicks)) .. " / ") .. tostring(p.handNeedTicks) or (p.handArmed and holdInteractKey .. " · 把手伸给她" or reholdInteractKey .. " · 把手伸给她")) -- 536
			drawSilkVeil( -- 540
				uiDraw, -- 540
				uiArt, -- 540
				"hud_hand_veil", -- 540
				cx, -- 540
				by + 18, -- 540
				bw + 90, -- 540
				48, -- 540
				PALETTE.inkWash, -- 540
				0.76 * alpha, -- 540
				-1 -- 540
			) -- 540
			drawHairline( -- 541
				uiInkDraw, -- 541
				uiArt, -- 541
				"hud_hand_top", -- 541
				cx, -- 541
				by + 39, -- 541
				bw - 20, -- 541
				PALETTE.amber, -- 541
				0.55 * alpha, -- 541
				false, -- 541
				2 -- 541
			) -- 541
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
					toColor(PALETTE.amber, 230 * alpha) -- 549
				) -- 549
				uiInkDraw:drawSegment( -- 550
					Vec2(pbx, pby), -- 550
					Vec2(pbx + pbw * ratio, pby), -- 550
					1, -- 550
					toColor(PALETTE.amberCore, 165 * alpha) -- 550
				) -- 550
			end -- 550
			uiArt:tryPlace( -- 552
				"ink_enso_fine", -- 552
				"hand_knock_1", -- 552
				pbx + pbw * 0.62, -- 552
				pby, -- 552
				11, -- 552
				11, -- 552
				{ -- 552
					color = toColor(PALETTE.amber), -- 553
					opacity = (p.knocks >= 1 and 0.9 or 0.45) * alpha, -- 553
					layer = 3 -- 553
				} -- 553
			) -- 553
			uiArt:tryPlace( -- 555
				"ink_enso_fine", -- 555
				"hand_knock_2", -- 555
				pbx + pbw * 0.72, -- 555
				pby, -- 555
				11, -- 555
				11, -- 555
				{ -- 555
					color = toColor(PALETTE.amber), -- 556
					opacity = (p.knocks >= 2 and 0.9 or 0.45) * alpha, -- 556
					layer = 3 -- 556
				} -- 556
			) -- 556
		end -- 556
		if p.phase == "gate-hold" or p.phase == "gate-idle" then -- 556
			local bw = 400 -- 560
			local cx = w * 0.5 -- 561
			local by = h - 64 - safe.top -- 562
			local ratio = math.max( -- 563
				0, -- 563
				math.min( -- 563
					1, -- 563
					p.gateTick / math.max(1, g.holdTicks) -- 563
				) -- 563
			) -- 563
			local secLeft = math.max(0, (g.holdTicks - p.gateTick) / 60) -- 564
			local secStr = __TS__NumberToFixed(secLeft, 1) -- 565
			drawSilkVeil( -- 567
				uiDraw, -- 567
				uiArt, -- 567
				"hud_gate_veil", -- 567
				cx, -- 567
				by + 18, -- 567
				bw + 90, -- 567
				48, -- 567
				PALETTE.inkWash, -- 567
				0.76 * alpha, -- 567
				-1 -- 567
			) -- 567
			drawHairline( -- 568
				uiInkDraw, -- 568
				uiArt, -- 568
				"hud_gate_top", -- 568
				cx, -- 568
				by + 39, -- 568
				bw - 20, -- 568
				PALETTE.rougeSoft, -- 568
				0.55 * alpha, -- 568
				false, -- 568
				2 -- 568
			) -- 568
			local idleNeedConfirmLabel = assistHintsEnabled and getActiveTarget():adaptHintSentence( -- 570
				p:isNearGateWinchZone() and "绞盘待命 · 按 [E] 重新守门" or "回左侧绞盘 · 按 [E] 重新守门", -- 572
				inputMode, -- 573
				gamepadLayout -- 574
			) or (p:isNearGateWinchZone() and "绞盘待命" or "回左侧绞盘") -- 574
			local idleReadyLabel = p:isGatePartnerReady() and (p:isNearGateWinchZone() and (assistHintsEnabled and getActiveTarget():adaptHintSentence("小满已就位 · 走入中道或按 [E] 启守", inputMode, gamepadLayout) or "小满已就位 · 绞盘启守") or "小满已就位 · 速回左侧绞盘") or "待小满就位 · 守在左侧绞盘" -- 577
			local label = p.phase == "gate-idle" and (p.gateNeedConfirm and idleNeedConfirmLabel or idleReadyLabel) or ("城门死守 · 余 " .. secStr) .. " 秒" -- 584
			texts:put( -- 587
				"xs", -- 587
				label, -- 587
				cx, -- 587
				by + 26, -- 587
				toColor(PALETTE.textBright), -- 587
				0.5, -- 587
				0.5, -- 587
				"Center", -- 587
				1.8, -- 587
				alpha, -- 587
				0.08 -- 587
			) -- 587
			local pbw = bw - 80 -- 589
			local pbx = cx - pbw * 0.5 -- 590
			local pby = by + 9 -- 591
			uiInkDraw:drawSegment( -- 592
				Vec2(pbx, pby), -- 592
				Vec2(pbx + pbw, pby), -- 592
				1.4, -- 592
				toColor(PALETTE.silkDim, 115 * alpha) -- 592
			) -- 592
			if ratio > 0.002 then -- 592
				uiInkDraw:drawSegment( -- 594
					Vec2(pbx, pby), -- 594
					Vec2(pbx + pbw * ratio, pby), -- 594
					2.8, -- 594
					toColor(PALETTE.rouge, 230 * alpha) -- 594
				) -- 594
				uiInkDraw:drawSegment( -- 595
					Vec2(pbx, pby), -- 595
					Vec2(pbx + pbw * ratio, pby), -- 595
					1, -- 595
					toColor(PALETTE.crimsonCore, 165 * alpha) -- 595
				) -- 595
			end -- 595
			local waves = {0, 540 / 2700, 900 / 2700, 1500 / 2700} -- 597
			local k = 0 -- 598
			do -- 598
				k = 0 -- 599
				while k < #waves do -- 599
					local wx = pbx + pbw * waves[k + 1] -- 600
					local passed = p.gateSpawned > k -- 601
					if passed then -- 601
						drawBlossomDot( -- 603
							uiInkDraw, -- 603
							uiArt, -- 603
							"gate_wave_" .. tostring(k), -- 603
							wx, -- 603
							pby, -- 603
							10, -- 603
							PALETTE.moonPale, -- 603
							0.92 * alpha, -- 603
							3 -- 603
						) -- 603
					else -- 603
						uiArt:tryPlace( -- 605
							"ink_enso_fine", -- 605
							"gate_wave_" .. tostring(k), -- 605
							wx, -- 605
							pby, -- 605
							11, -- 605
							11, -- 605
							{ -- 605
								color = toColor(PALETTE.rouge), -- 606
								opacity = 0.84 * alpha, -- 606
								layer = 3 -- 606
							} -- 606
						) -- 606
					end -- 606
					k = k + 1 -- 599
				end -- 599
			end -- 599
		end -- 599
		return -- 611
	end -- 611
end -- 468
function HudRenderer.prototype.drawWorldPrompts(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, prompts, cam, alpha, uiScale, safe, clickMode, inputMode, pointerUi, pointerInside) -- 616
	if clickMode == nil then -- 616
		clickMode = "none" -- 627
	end -- 627
	if inputMode == nil then -- 627
		inputMode = "kbm" -- 628
	end -- 628
	if pointerInside == nil then -- 628
		pointerInside = false -- 630
	end -- 630
	local bob = math.sin(self.time * 3.4) * 2.8 -- 632
	local viewW = cam.viewW / uiScale -- 633
	local viewH = cam.viewH / uiScale -- 634
	local i = 0 -- 635
	do -- 635
		i = 0 -- 636
		while i < #prompts do -- 636
			local pr = prompts[i + 1] -- 637
			local keyW = math.max( -- 638
				24, -- 638
				visualTextWidth(pr.keyTag, 15) + 16 -- 638
			) -- 638
			local labelW = visualTextWidth(pr.label, 15) -- 639
			local pillW = keyW + labelW + 24 -- 640
			local padX = math.max(115, pillW * 0.5 + 24) -- 641
			local point = cam:worldToScreen(pr.x, pr.y) -- 642
			local sx = math.max( -- 643
				padX + safe.left, -- 643
				math.min(viewW - padX - safe.right, point.x / uiScale) -- 643
			) -- 643
			local sy = math.max( -- 644
				96 + safe.bottom, -- 644
				math.min(viewH - 110 - safe.top, point.y / uiScale + bob) -- 644
			) -- 644
			local px = sx - pillW * 0.5 -- 646
			local py = sy - 12 -- 647
			local pillRect = Rect(px - 10, py - 5, pillW + 20, 34) -- 648
			local hover = i == 0 and clickMode ~= "none" and inputMode == "kbm" and pointerInside and pointerUi ~= nil and pillRect:containsPoint(pointerUi) -- 649
			if i == 0 and clickMode ~= "none" then -- 649
				self.lastInteractPromptRect = pillRect -- 652
				self.lastInteractPromptMode = clickMode -- 653
			end -- 653
			local accent = hover and PALETTE.amberCore or (pr.urgent and PALETTE.rouge or PALETTE.silkLine) -- 655
			uiInkDraw:drawSegment( -- 657
				Vec2(sx, sy - 14), -- 657
				Vec2(sx, sy - 27), -- 657
				0.8, -- 657
				toColor(accent, 135 * alpha) -- 657
			) -- 657
			drawBlossomDot( -- 658
				uiInkDraw, -- 658
				uiArt, -- 658
				"wp_anchor_" .. tostring(i), -- 658
				sx, -- 658
				sy - 28, -- 658
				7, -- 658
				accent, -- 658
				0.85 * alpha, -- 658
				3 -- 658
			) -- 658
			drawSilkVeil( -- 660
				uiDraw, -- 660
				uiArt, -- 660
				"wp_bg_" .. tostring(i), -- 660
				sx, -- 660
				py + 12, -- 660
				pillW + 40, -- 660
				32, -- 660
				hover and PALETTE.inkWarm or PALETTE.inkWash, -- 660
				(hover and 0.9 or 0.78) * alpha, -- 660
				0 -- 660
			) -- 660
			if hover then -- 660
				uiInkDraw:drawRect( -- 662
					pillRect, -- 662
					Color(0, 0, 0, 0), -- 662
					1, -- 662
					toColor(PALETTE.amberCore, 210 * alpha) -- 662
				) -- 662
			end -- 662
			drawHairline( -- 664
				uiInkDraw, -- 664
				uiArt, -- 664
				"wp_line_" .. tostring(i), -- 664
				sx, -- 664
				py + 24, -- 664
				pillW + 4, -- 664
				accent, -- 664
				(hover and 0.78 or 0.45) * alpha, -- 664
				false, -- 664
				2 -- 664
			) -- 664
			drawSilkKeycap( -- 665
				uiInkDraw, -- 665
				texts, -- 665
				px + 2, -- 665
				py + 2, -- 665
				keyW, -- 665
				20, -- 665
				pr.keyTag, -- 665
				accent, -- 665
				alpha, -- 665
				pr.urgent or hover -- 665
			) -- 665
			texts:put( -- 666
				"xs", -- 666
				pr.label, -- 666
				px + keyW + 12, -- 666
				py + 12, -- 666
				toColor(hover and PALETTE.amberCore or PALETTE.textBright), -- 666
				0, -- 666
				0.5, -- 666
				"Left", -- 666
				0.8, -- 666
				alpha, -- 666
				0.08 -- 666
			) -- 666
			local isHoldPrompt = i == 0 and clickMode == "hold" or pr.progress ~= nil and pr.progress > 0.005 -- 669
			if isHoldPrompt then -- 669
				local barW = pillW + 8 -- 671
				local barH = 4 -- 672
				local barX = sx - barW * 0.5 -- 673
				local barY = py - 5 -- 674
				local prog = math.max( -- 675
					0, -- 675
					math.min(1, pr.progress or 0) -- 675
				) -- 675
				uiDraw:drawRect( -- 676
					Rect(barX, barY, barW, barH), -- 676
					Color( -- 676
						14, -- 676
						18, -- 676
						26, -- 676
						math.floor(215 * alpha + 0.5) -- 676
					), -- 676
					0.7, -- 676
					toColor(PALETTE.amber, 145 * alpha) -- 676
				) -- 676
				if prog > 0.005 then -- 676
					local fillW = math.max(4, barW * prog) -- 678
					uiDraw:drawRect( -- 679
						Rect(barX, barY, fillW, barH), -- 679
						toColor(PALETTE.amberCore, 245 * alpha) -- 679
					) -- 679
					fillRadialGlow( -- 680
						uiGlow, -- 681
						barX + fillW, -- 682
						barY + barH * 0.5, -- 683
						18, -- 684
						8, -- 685
						toColor(PALETTE.amberCore, 135 * alpha), -- 686
						Color(PALETTE.amberCore.r, PALETTE.amberCore.g, PALETTE.amberCore.b, 0), -- 687
						10 -- 688
					) -- 688
				end -- 688
			end -- 688
			i = i + 1 -- 636
		end -- 636
	end -- 636
end -- 616
function HudRenderer.prototype.drawReticle(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, uiScale, touchMode) -- 695
	local mx = p.aimX / uiScale -- 705
	local my = p.aimY / uiScale -- 706
	if mx <= 0 and my <= 0 then -- 706
		return -- 708
	end -- 708
	if p.childMode then -- 708
		local aiming = p.room.key == "village" and p.hasBottle -- 712
		if touchMode and (not aiming or p.aimHold <= 0) then -- 712
			return -- 714
		end -- 714
		local col = aiming and PALETTE.amberCore or PALETTE.silkDim -- 716
		uiInkDraw:drawDot( -- 717
			Vec2(mx, my), -- 717
			aiming and 2 or 1.6, -- 717
			toColor(col, aiming and 215 or 120) -- 717
		) -- 717
		if aiming then -- 717
			local sz = p.aimHold > 0 and 32 or 24 -- 719
			uiArt:tryPlace( -- 720
				"ink_enso_fine", -- 720
				"reticle_child", -- 720
				mx, -- 720
				my, -- 720
				sz, -- 720
				sz, -- 720
				{ -- 720
					color = toColor(PALETTE.amberCore), -- 721
					opacity = 0.82, -- 721
					angle = self.time * 24, -- 721
					layer = 5 -- 721
				} -- 721
			) -- 721
		end -- 721
		return -- 724
	end -- 724
	local wAim = cam:screenToWorld(p.aimX, p.aimY) -- 727
	local onEnemy = false -- 728
	local i = 0 -- 729
	do -- 729
		i = 0 -- 730
		while i < #p.enemies do -- 730
			local e = p.enemies[i + 1] -- 731
			local ey = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 732
			if e.alive and math.abs(wAim.x - e.x) <= e.w * 0.85 and wAim.y >= ey - 6 and wAim.y <= ey + e.h + 6 then -- 732
				onEnemy = true -- 734
			end -- 734
			i = i + 1 -- 730
		end -- 730
	end -- 730
	local col = onEnemy and PALETTE.rouge or PALETTE.textBright -- 738
	local gap = (onEnemy and 5.5 or 7) + vfx.crosshairKick * 0.72 -- 739
	local arm = onEnemy and 8.5 or 9.5 -- 740
	local bg = Color(10, 12, 18, 160) -- 741
	uiInkDraw:drawSegment( -- 743
		Vec2(mx - gap - arm, my), -- 743
		Vec2(mx - gap, my), -- 743
		2.1, -- 743
		bg -- 743
	) -- 743
	uiInkDraw:drawSegment( -- 744
		Vec2(mx + gap, my), -- 744
		Vec2(mx + gap + arm, my), -- 744
		2.1, -- 744
		bg -- 744
	) -- 744
	uiInkDraw:drawSegment( -- 745
		Vec2(mx, my - gap - arm), -- 745
		Vec2(mx, my - gap), -- 745
		2.1, -- 745
		bg -- 745
	) -- 745
	uiInkDraw:drawSegment( -- 746
		Vec2(mx, my + gap), -- 746
		Vec2(mx, my + gap + arm), -- 746
		2.1, -- 746
		bg -- 746
	) -- 746
	uiInkDraw:drawSegment( -- 748
		Vec2(mx - gap - arm, my), -- 748
		Vec2(mx - gap, my), -- 748
		1.1, -- 748
		toColor(col, 230) -- 748
	) -- 748
	uiInkDraw:drawSegment( -- 749
		Vec2(mx + gap, my), -- 749
		Vec2(mx + gap + arm, my), -- 749
		1.1, -- 749
		toColor(col, 230) -- 749
	) -- 749
	uiInkDraw:drawSegment( -- 750
		Vec2(mx, my - gap - arm), -- 750
		Vec2(mx, my - gap), -- 750
		1.1, -- 750
		toColor(col, 230) -- 750
	) -- 750
	uiInkDraw:drawSegment( -- 751
		Vec2(mx, my + gap), -- 751
		Vec2(mx, my + gap + arm), -- 751
		1.1, -- 751
		toColor(col, 230) -- 751
	) -- 751
	uiInkDraw:drawDot( -- 752
		Vec2(mx, my), -- 752
		1.8, -- 752
		toColor(onEnemy and PALETTE.crimsonCore or PALETTE.textBright, 240) -- 752
	) -- 752
	if onEnemy then -- 752
		local sz = 30 + math.sin(self.time * 11) * 1.8 -- 755
		uiArt:tryPlace( -- 756
			"ink_enso_fine", -- 756
			"reticle_lock", -- 756
			mx, -- 756
			my, -- 756
			sz, -- 756
			sz, -- 756
			{ -- 756
				color = toColor(PALETTE.rouge), -- 757
				opacity = 0.88, -- 757
				angle = self.time * 38, -- 757
				layer = 5 -- 757
			} -- 757
		) -- 757
		fillRadialGlow( -- 759
			uiGlow, -- 759
			mx, -- 759
			my, -- 759
			16, -- 759
			16, -- 759
			toColor(PALETTE.rouge, 30), -- 759
			Color(182, 58, 56, 0), -- 759
			10 -- 759
		) -- 759
	end -- 759
end -- 695
return ____exports -- 695