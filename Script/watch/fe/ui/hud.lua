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
function HudRenderer.prototype.reset(self, p) -- 49
	self.ghostHp = p ~= nil and p.hp or 3 -- 50
	self.talentSelected = 0 -- 51
	self.lastInteractPromptRect = nil -- 52
	self.lastInteractPromptMode = "none" -- 53
	self.activeWorldPrompt = false -- 54
	self.activeWorldPromptUiPos = nil -- 55
end -- 49
function HudRenderer.prototype.hasActiveWorldPrompt(self) -- 58
	return self.activeWorldPrompt -- 59
end -- 58
function HudRenderer.prototype.getActiveWorldPromptUiPos(self) -- 62
	return self.activeWorldPromptUiPos -- 63
end -- 62
function HudRenderer.prototype.getChapterPauseRect(self, w, h, safe, touchOverlayVisible) -- 67
	if safe == nil then -- 67
		safe = ZERO_SAFE_INSETS -- 67
	end -- 67
	if touchOverlayVisible == nil then -- 67
		touchOverlayVisible = false -- 67
	end -- 67
	if touchOverlayVisible then -- 67
		return Rect(0, 0, 0, 0) -- 69
	end -- 69
	local rx = w - 32 - safe.right -- 71
	local cy = h - 44 - safe.top -- 72
	return Rect(rx - 202, cy - 22, 210, 44) -- 73
end -- 67
function HudRenderer.prototype.getInteractPromptHit(self) -- 76
	if self.lastInteractPromptRect == nil or self.lastInteractPromptMode == "none" then -- 76
		return nil -- 78
	end -- 78
	return {rect = self.lastInteractPromptRect, mode = self.lastInteractPromptMode} -- 80
end -- 76
function HudRenderer.prototype.update(self, dt, p) -- 83
	self.time = self.time + dt -- 84
	if self.ghostHp > p.hp then -- 84
		self.ghostHp = math.max(p.hp, self.ghostHp - dt * 1.45) -- 86
	else -- 86
		self.ghostHp = p.hp -- 88
	end -- 88
end -- 83
function HudRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, p, cam, vfx, letterboxFrac, uiScale, assistHintsEnabled, suppressReticle, inputMode, gamepadLayout, safe, retryHoldProgress, touchOverlayVisible, pointerUi, pointerInside, touchPauseAvoidUi, screenHud, skipWorldOverlays, overrideW, overrideH) -- 92
	if assistHintsEnabled == nil then -- 92
		assistHintsEnabled = true -- 103
	end -- 103
	if suppressReticle == nil then -- 103
		suppressReticle = false -- 104
	end -- 104
	if inputMode == nil then -- 104
		inputMode = "kbm" -- 105
	end -- 105
	if gamepadLayout == nil then -- 105
		gamepadLayout = "xbox" -- 106
	end -- 106
	if safe == nil then -- 106
		safe = ZERO_SAFE_INSETS -- 107
	end -- 107
	if retryHoldProgress == nil then -- 107
		retryHoldProgress = 0 -- 108
	end -- 108
	if touchOverlayVisible == nil then -- 108
		touchOverlayVisible = false -- 109
	end -- 109
	if pointerInside == nil then -- 109
		pointerInside = false -- 111
	end -- 111
	if screenHud == nil then -- 111
		screenHud = true -- 114
	end -- 114
	if skipWorldOverlays == nil then -- 114
		skipWorldOverlays = false -- 116
	end -- 116
	if overrideW == nil then -- 116
		overrideW = 0 -- 118
	end -- 118
	if overrideH == nil then -- 118
		overrideH = 0 -- 119
	end -- 119
	local w = overrideW > 0 and overrideW or cam.viewW / uiScale -- 121
	local h = overrideH > 0 and overrideH or cam.viewH / uiScale -- 122
	local isPortraitBand = overrideW > 0 -- 123
	local hudAlpha = math.max(0, 1 - letterboxFrac * 1.15) -- 124
	if not skipWorldOverlays then -- 124
		self.lastInteractPromptRect = nil -- 126
		self.lastInteractPromptMode = "none" -- 127
		self.activeWorldPrompt = false -- 128
		self.activeWorldPromptUiPos = nil -- 129
	end -- 129
	if screenHud and hudAlpha > 0.05 then -- 129
		if p.childMode then -- 129
			self:drawChildStatus( -- 134
				uiDraw, -- 134
				uiInkDraw, -- 134
				uiArt, -- 134
				texts, -- 134
				p, -- 134
				h, -- 134
				hudAlpha, -- 134
				assistHintsEnabled, -- 134
				inputMode, -- 134
				gamepadLayout, -- 134
				safe -- 134
			) -- 134
		else -- 134
			self:drawSoldierStatus( -- 136
				uiDraw, -- 136
				uiInkDraw, -- 136
				uiArt, -- 136
				texts, -- 136
				p, -- 136
				h, -- 136
				hudAlpha, -- 136
				assistHintsEnabled, -- 136
				inputMode, -- 136
				gamepadLayout, -- 136
				safe -- 136
			) -- 136
		end -- 136
		local effectivePauseAvoid = touchOverlayVisible and not isPortraitBand and (touchPauseAvoidUi ~= nil and touchPauseAvoidUi or 208) or 0 -- 139
		self:drawChapterBadge( -- 142
			uiDraw, -- 142
			uiInkDraw, -- 142
			uiArt, -- 142
			texts, -- 142
			p, -- 142
			w, -- 142
			h, -- 142
			hudAlpha, -- 142
			inputMode, -- 142
			safe, -- 142
			touchOverlayVisible, -- 142
			pointerUi, -- 142
			pointerInside, -- 142
			effectivePauseAvoid, -- 142
			isPortraitBand -- 142
		) -- 142
		self:drawContextualObjective( -- 143
			uiDraw, -- 143
			uiInkDraw, -- 143
			uiArt, -- 143
			texts, -- 143
			p, -- 143
			w, -- 143
			h, -- 143
			hudAlpha, -- 143
			assistHintsEnabled, -- 143
			inputMode, -- 143
			gamepadLayout, -- 143
			safe -- 143
		) -- 143
	end -- 143
	if not skipWorldOverlays and hudAlpha > 0.05 then -- 143
		if assistHintsEnabled then -- 143
			local prompt = deriveWorldPrompt(p) -- 148
			if prompt ~= nil then -- 148
				self.activeWorldPrompt = true -- 150
				local clickMode = prompt.keyTag == "E" and "tap" or ((prompt.keyTag == "按住 E" or prompt.keyTag == "松开再按住 E") and "hold" or "none") -- 151
				local adapted = { -- 154
					x = prompt.x, -- 155
					y = prompt.y, -- 156
					keyTag = getActiveTarget():adaptWorldKeyTag(prompt.keyTag, inputMode, gamepadLayout), -- 157
					label = prompt.label, -- 158
					urgent = prompt.urgent, -- 159
					progress = prompt.progress -- 160
				} -- 160
				self:drawWorldPrompts( -- 162
					uiDraw, -- 162
					uiInkDraw, -- 162
					uiArt, -- 162
					uiGlow, -- 162
					texts, -- 162
					{adapted}, -- 162
					cam, -- 162
					hudAlpha, -- 162
					uiScale, -- 162
					safe, -- 162
					clickMode, -- 162
					inputMode, -- 162
					pointerUi, -- 162
					pointerInside -- 162
				) -- 162
			end -- 162
		end -- 162
		if vfx.deflectFlash > 0.25 then -- 162
			local dx = cam:sx(vfx.deflectX) / uiScale -- 167
			local dy = cam:sy(vfx.deflectY) / uiScale + 34 + (1 - vfx.deflectFlash) * 16 -- 168
			texts:put( -- 169
				"sm", -- 169
				"掩体挡下", -- 169
				dx, -- 169
				dy, -- 169
				toColor(PALETTE.textBright), -- 169
				0.5, -- 169
				0.5, -- 169
				"Center", -- 169
				2, -- 169
				vfx.deflectFlash, -- 169
				0.1 -- 169
			) -- 169
		end -- 169
	end -- 169
	local inTowerEnding = (p.room.key == "tower" or p.room.key == "xiaoman_journey") and (string.find(p.phase, "tower-", nil, true) or 0) - 1 == 0 and p.phase ~= "tower-wait" -- 174
	local inPrologueIntro = (p.room.key == "prologue" or p.room.key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 176
	local canRetryNow = not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() -- 178
	if screenHud and retryHoldProgress > 0.02 and canRetryNow then -- 178
		local cx = w * 0.5 -- 180
		local cy = h - 32 - safe.top -- 181
		local bw = 240 -- 182
		local isMaleRoguelike = p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() -- 183
		local holdKey = inputMode == "gamepad" and "BACK" or "R" -- 184
		local holdLabel = isMaleRoguelike and ("长按 " .. holdKey) .. " 重开本轮护送" or ("长按 " .. holdKey) .. " 重试检查点" -- 185
		drawSilkVeil( -- 186
			uiDraw, -- 186
			uiArt, -- 186
			"hud_retry_hold_veil", -- 186
			cx, -- 186
			cy, -- 186
			bw + 60, -- 186
			34, -- 186
			PALETTE.inkWarm, -- 186
			0.84, -- 186
			2 -- 186
		) -- 186
		texts:put( -- 187
			"xs", -- 187
			holdLabel, -- 187
			cx, -- 187
			cy + 7, -- 187
			toColor(PALETTE.amberCore), -- 187
			0.5, -- 187
			0.5, -- 187
			"Center", -- 187
			1, -- 187
			0.96, -- 187
			0.08 -- 187
		) -- 187
		local x0 = cx - bw * 0.44 -- 188
		local x1 = cx + bw * 0.44 -- 189
		uiInkDraw:drawSegment( -- 190
			Vec2(x0, cy - 8), -- 190
			Vec2(x1, cy - 8), -- 190
			1.4, -- 190
			toColor(PALETTE.silkDim, 120) -- 190
		) -- 190
		uiInkDraw:drawSegment( -- 191
			Vec2(x0, cy - 8), -- 191
			Vec2( -- 191
				x0 + (x1 - x0) * math.min(1, retryHoldProgress), -- 191
				cy - 8 -- 191
			), -- 191
			2.8, -- 191
			toColor(PALETTE.rouge, 235) -- 191
		) -- 191
	end -- 191
	if not skipWorldOverlays and not suppressReticle then -- 191
		self:drawReticleOverlay( -- 195
			uiInkDraw, -- 195
			uiArt, -- 195
			uiGlow, -- 195
			p, -- 195
			cam, -- 195
			vfx, -- 195
			letterboxFrac, -- 195
			uiScale, -- 195
			inputMode == "touch" -- 195
		) -- 195
	end -- 195
end -- 92
function HudRenderer.prototype.talentCardRects(self, w, h, count, touchMode, safeTop) -- 200
	if touchMode == nil then -- 200
		touchMode = false -- 200
	end -- 200
	if safeTop == nil then -- 200
		safeTop = 0 -- 200
	end -- 200
	if self.talentRectProvider ~= nil then -- 200
		return self:talentRectProvider( -- 202
			w, -- 202
			h, -- 202
			count, -- 202
			touchMode, -- 202
			safeTop -- 202
		) -- 202
	end -- 202
	local out = {} -- 204
	if count <= 0 then -- 204
		return out -- 206
	end -- 206
	local cardW = touchMode and 212 or 204 -- 208
	local cardH = touchMode and 50 or 38 -- 209
	local gap = 14 -- 210
	local totalW = count * cardW + (count - 1) * gap -- 211
	local startX = (w - totalW) * 0.5 -- 212
	local y = h - (touchMode and 132 or 120) - safeTop -- 213
	local i = 0 -- 214
	do -- 214
		i = 0 -- 215
		while i < count do -- 215
			out[#out + 1] = Rect(startX + i * (cardW + gap), y, cardW, cardH) -- 216
			i = i + 1 -- 215
		end -- 215
	end -- 215
	return out -- 218
end -- 200
function HudRenderer.prototype.drawReticleOverlay(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, letterboxFrac, uiScale, touchMode) -- 222
	if touchMode == nil then -- 222
		touchMode = false -- 231
	end -- 231
	if not p.paused and letterboxFrac < 0.5 and not p.gripping and p.escort.state ~= "calming" and not p.gateNeedConfirm and p.phase ~= "prologue-give" then -- 231
		self:drawReticle( -- 235
			uiInkDraw, -- 235
			uiArt, -- 235
			uiGlow, -- 235
			p, -- 235
			cam, -- 235
			vfx, -- 235
			uiScale, -- 235
			touchMode -- 235
		) -- 235
	end -- 235
end -- 222
function HudRenderer.prototype.drawSoldierStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 239
	local bx = 28 + safe.left -- 252
	local by = h - 72 - safe.top -- 253
	local lowHp = p.hp <= 1 -- 254
	local segCount = math.max(1, p.maxHp) -- 256
	local segW = segCount >= 5 and 42 or 54 -- 257
	local segH = 9 -- 258
	local gap = segCount >= 5 and 6 or 8 -- 259
	local veilW = math.max(340, 124 + segCount * (segW + gap)) -- 260
	drawSilkVeil( -- 261
		uiDraw, -- 261
		uiArt, -- 261
		"hud_soldier_veil", -- 261
		bx + veilW * 0.44, -- 261
		by + 24, -- 261
		veilW, -- 261
		56, -- 261
		PALETTE.inkWash, -- 261
		0.62 * alpha, -- 261
		-1 -- 261
	) -- 261
	texts:put( -- 262
		"md", -- 262
		"戍", -- 262
		bx + 16, -- 262
		by + 25, -- 262
		toColor(lowHp and PALETTE.rouge or PALETTE.cyanCore), -- 262
		0.5, -- 262
		0.5, -- 262
		"Center", -- 262
		0, -- 262
		alpha, -- 262
		0.1 -- 262
	) -- 262
	uiInkDraw:drawSegment( -- 263
		Vec2(bx + 32, by + 9), -- 263
		Vec2(bx + 32, by + 40), -- 263
		0.8, -- 263
		toColor(PALETTE.silkDim, 130 * alpha) -- 263
	) -- 263
	texts:put( -- 264
		"xs", -- 264
		"周戍 · 体力", -- 264
		bx + 44, -- 264
		by + 36, -- 264
		toColor(PALETTE.textMid), -- 264
		0, -- 264
		0.5, -- 264
		"Left", -- 264
		1.4, -- 264
		alpha, -- 264
		0.08 -- 264
	) -- 264
	local barX = bx + 44 -- 266
	local barY = by + 16 -- 267
	local i = 0 -- 269
	do -- 269
		i = 0 -- 270
		while i < segCount do -- 270
			local sx = barX + i * (segW + gap) -- 271
			local scx = sx + segW * 0.5 -- 272
			if not uiArt:tryPlace( -- 272
				"ink_bamboo_slot", -- 273
				"hp_slot_" .. tostring(i), -- 273
				scx, -- 273
				barY, -- 273
				segW, -- 273
				segH, -- 273
				{ -- 273
					color = toColor(PALETTE.silkDim), -- 274
					opacity = 0.72 * alpha, -- 274
					layer = 1 -- 274
				} -- 274
			) then -- 274
				uiInkDraw:drawRect( -- 276
					Rect(sx, barY - 3, segW, 6), -- 276
					Color(0, 0, 0, 0), -- 276
					0.8, -- 276
					toColor(PALETTE.silkDim, 145 * alpha) -- 276
				) -- 276
			end -- 276
			if self.ghostHp > i and self.ghostHp > p.hp then -- 276
				local frac = math.min(1, self.ghostHp - i) -- 279
				uiInkDraw:drawRect( -- 280
					Rect(sx + 3, barY - 2, (segW - 6) * frac, 4), -- 280
					toColor(PALETTE.crimsonCore, 150 * alpha) -- 280
				) -- 280
			end -- 280
			if p.hp > i then -- 280
				local pulse = lowHp and 0.72 + 0.28 * math.sin(self.time * 7) or 1 -- 283
				local fillCol = lowHp and PALETTE.rouge or PALETTE.moonPale -- 284
				if not uiArt:tryPlace( -- 284
					"ink_bamboo_slip", -- 285
					"hp_fill_" .. tostring(i), -- 285
					scx, -- 285
					barY, -- 285
					segW, -- 285
					segH, -- 285
					{ -- 285
						color = toColor(fillCol), -- 286
						opacity = 0.94 * alpha * pulse, -- 286
						layer = 2 -- 286
					} -- 286
				) then -- 286
					uiInkDraw:drawRect( -- 288
						Rect(sx + 2, barY - 2.5, segW - 4, 5), -- 288
						toColor(fillCol, 230 * alpha * pulse) -- 288
					) -- 288
				end -- 288
			end -- 288
			i = i + 1 -- 270
		end -- 270
	end -- 270
	local covX = barX + segCount * (segW + gap) + 6 -- 293
	local hasAliveEnemy = false -- 294
	do -- 294
		i = 0 -- 295
		while i < #p.enemies do -- 295
			if p.enemies[i + 1].alive then -- 295
				hasAliveEnemy = true -- 297
				break -- 298
			end -- 298
			i = i + 1 -- 295
		end -- 295
	end -- 295
	if p.coverHug then -- 295
		if hasAliveEnemy and not p.coverBlocking then -- 295
			uiInkDraw:drawRect( -- 303
				Rect(covX, barY - 9, 72, 18), -- 303
				toColor(PALETTE.inkWarm, 185 * alpha), -- 303
				0.8, -- 303
				toColor(PALETTE.amber, 200 * alpha) -- 303
			) -- 303
			texts:put( -- 304
				"xs", -- 304
				"背向掩体", -- 304
				covX + 36, -- 304
				barY, -- 304
				toColor(PALETTE.amberCore), -- 304
				0.5, -- 304
				0.5, -- 304
				"Center", -- 304
				0.6, -- 304
				alpha, -- 304
				0 -- 304
			) -- 304
		else -- 304
			uiInkDraw:drawRect( -- 306
				Rect(covX, barY - 9, 54, 18), -- 306
				toColor(PALETTE.cyanDim, 165 * alpha), -- 306
				0.8, -- 306
				toColor(PALETTE.cyanCore, 180 * alpha) -- 306
			) -- 306
			texts:put( -- 307
				"xs", -- 307
				"掩体中", -- 307
				covX + 27, -- 307
				barY, -- 307
				toColor(PALETTE.textBright), -- 307
				0.5, -- 307
				0.5, -- 307
				"Center", -- 307
				0.6, -- 307
				alpha, -- 307
				0 -- 307
			) -- 307
		end -- 307
	elseif assistHintsEnabled and p.coverNear then -- 307
		uiInkDraw:drawRect( -- 310
			Rect(covX, barY - 9, 54, 18), -- 310
			Color( -- 310
				14, -- 310
				17, -- 310
				25, -- 310
				math.floor(150 * alpha + 0.5) -- 310
			), -- 310
			0.8, -- 310
			toColor(PALETTE.silkLine, 165 * alpha) -- 310
		) -- 310
		texts:put( -- 311
			"xs", -- 311
			"可贴靠", -- 311
			covX + 27, -- 311
			barY, -- 311
			toColor(PALETTE.textMid), -- 311
			0.5, -- 311
			0.5, -- 311
			"Center", -- 311
			0.6, -- 311
			alpha, -- 311
			0.08 -- 311
		) -- 311
	end -- 311
	local ____p_isCampaign_5 = p.isCampaign -- 314
	if ____p_isCampaign_5 then -- 314
		local ____opt_0 = p.room.campaign -- 314
		local ____temp_4 = (____opt_0 and ____opt_0.chapter) == "S" -- 314
		if not ____temp_4 then -- 314
			local ____opt_2 = p.room.campaign -- 314
			____temp_4 = (____opt_2 and ____opt_2.chapter) == "C" -- 314
		end -- 314
		____p_isCampaign_5 = ____temp_4 -- 314
	end -- 314
	local showCampaignFear = (____p_isCampaign_5 or p:isCityExplore()) and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming") -- 314
	if p.room.key == "prologue" or p.room.key == "street" or p.room.key == "checkpoint" or showCampaignFear then -- 314
		local subY = by - 24 -- 317
		local frozen = p.escort.state == "frozen" -- 318
		local calming = p.escort.state == "calming" -- 319
		drawSilkVeil( -- 321
			uiDraw, -- 321
			uiArt, -- 321
			"hud_fear_veil", -- 321
			bx + 126, -- 321
			subY + 6, -- 321
			260, -- 321
			30, -- 321
			frozen and PALETTE.inkWarm or PALETTE.inkWash, -- 321
			0.64 * alpha, -- 321
			-1 -- 321
		) -- 321
		texts:put( -- 322
			"xs", -- 322
			"小满 · 惊惧", -- 322
			bx + 14, -- 322
			subY + 6, -- 322
			toColor(frozen and PALETTE.crimsonCore or PALETTE.textMid), -- 322
			0, -- 322
			0.5, -- 322
			"Left", -- 322
			1, -- 322
			alpha, -- 322
			0.08 -- 322
		) -- 322
		local k = 0 -- 324
		do -- 324
			k = 0 -- 325
			while k < FEAR_MAX do -- 325
				local dx = bx + 114 + k * 20 -- 326
				local dy = subY + 6 -- 327
				local lit = k < p.escort.fear -- 328
				local dc = frozen and PALETTE.rouge or PALETTE.amber -- 329
				uiArt:tryPlace( -- 330
					"ink_enso_fine", -- 330
					"fear_ring_" .. tostring(k), -- 330
					dx, -- 330
					dy, -- 330
					14, -- 330
					14, -- 330
					{ -- 330
						color = toColor(lit and dc or PALETTE.silkLine), -- 331
						opacity = (lit and 0.92 or 0.64) * alpha, -- 331
						layer = 2 -- 331
					} -- 331
				) -- 331
				if lit then -- 331
					drawBlossomDot( -- 334
						uiInkDraw, -- 334
						uiArt, -- 334
						"fear_dot_" .. tostring(k), -- 334
						dx, -- 334
						dy, -- 334
						10, -- 334
						dc, -- 334
						0.96 * alpha, -- 334
						3 -- 334
					) -- 334
				end -- 334
				k = k + 1 -- 325
			end -- 325
		end -- 325
		if frozen then -- 325
			local pulse = 0.65 + 0.35 * math.sin(self.time * 7) -- 339
			if assistHintsEnabled then -- 339
				local calmKey = getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) -- 341
				local keyW = math.max( -- 342
					22, -- 342
					visualTextWidth(calmKey, 15) + 10 -- 342
				) -- 342
				drawSilkKeycap( -- 343
					uiInkDraw, -- 343
					texts, -- 343
					bx + 170, -- 343
					subY - 5, -- 343
					keyW, -- 343
					22, -- 343
					calmKey, -- 343
					PALETTE.rouge, -- 343
					alpha * pulse, -- 343
					true -- 343
				) -- 343
				texts:put( -- 344
					"xs", -- 344
					"轻敲安抚", -- 344
					bx + 176 + keyW, -- 344
					subY + 6, -- 344
					toColor(PALETTE.crimsonCore), -- 344
					0, -- 344
					0.5, -- 344
					"Left", -- 344
					0.8, -- 344
					alpha * pulse, -- 344
					0.08 -- 344
				) -- 344
			else -- 344
				texts:put( -- 346
					"xs", -- 346
					"受惊停步", -- 346
					bx + 172, -- 346
					subY + 6, -- 346
					toColor(PALETTE.crimsonCore), -- 346
					0, -- 346
					0.5, -- 346
					"Left", -- 346
					0.8, -- 346
					alpha * pulse, -- 346
					0.08 -- 346
				) -- 346
			end -- 346
		elseif calming then -- 346
			texts:put( -- 349
				"xs", -- 349
				"轻敲安抚中", -- 349
				bx + 172, -- 349
				subY + 6, -- 349
				toColor(PALETTE.emerald), -- 349
				0, -- 349
				0.5, -- 349
				"Left", -- 349
				0.8, -- 349
				alpha, -- 349
				0.08 -- 349
			) -- 349
		end -- 349
	end -- 349
	if not self.roguelikeUiHandled then -- 349
		local ranks = p:getStoryTalentRanks() -- 354
		if ranks ~= nil then -- 354
			local parts = {} -- 356
			if ranks.vitality > 0 then -- 356
				parts[#parts + 1] = "厚甲" .. tostring(ranks.vitality) -- 357
			end -- 357
			if ranks.focus > 0 then -- 357
				parts[#parts + 1] = "凝神" .. tostring(ranks.focus) -- 358
			end -- 358
			if ranks.guard > 0 then -- 358
				parts[#parts + 1] = "护身" .. tostring(ranks.guard) -- 359
			end -- 359
			if ranks.salvage > 0 then -- 359
				parts[#parts + 1] = "拾料" .. tostring(ranks.salvage) -- 360
			end -- 360
			if #parts > 0 then -- 360
				local subY = by - 22 -- 362
				local txt = "本领 · " .. table.concat(parts, " · ") -- 363
				drawSilkVeil( -- 364
					uiDraw, -- 364
					uiArt, -- 364
					"hud_talent_ranks_veil", -- 364
					bx + 126, -- 364
					subY + 6, -- 364
					260, -- 364
					26, -- 364
					PALETTE.inkWash, -- 364
					0.56 * alpha, -- 364
					-1 -- 364
				) -- 364
				texts:put( -- 365
					"xs", -- 365
					txt, -- 365
					bx + 14, -- 365
					subY + 6, -- 365
					toColor(PALETTE.amberCore), -- 365
					0, -- 365
					0.5, -- 365
					"Left", -- 365
					0.8, -- 365
					alpha, -- 365
					0.08 -- 365
				) -- 365
			end -- 365
		elseif p.isCampaign and p.room.campaign ~= nil and (p.room.campaign.chapter == "S" or p.room.campaign.chapter == "C") then -- 365
			local inv = p.run.inventory -- 368
			local items = {} -- 369
			if inv.shield > 0 then -- 369
				items[#items + 1] = "残盾" .. tostring(inv.shield) -- 370
			end -- 370
			if inv.wedge > 0 then -- 370
				items[#items + 1] = "木楔" .. tostring(inv.wedge) -- 371
			end -- 371
			if inv.ammo > 0 then -- 371
				items[#items + 1] = "弹包" .. tostring(inv.ammo) -- 372
			end -- 372
			if inv.scrap > 0 then -- 372
				items[#items + 1] = "木料" .. tostring(inv.scrap) -- 373
			end -- 373
			local companionText = p.run.joined and "小满同行" or "小满等待" -- 374
			local summary = #items > 0 and (companionText .. " · ") .. table.concat(items, " ") or companionText -- 375
			local subY = by - 22 -- 376
			drawSilkVeil( -- 377
				uiDraw, -- 377
				uiArt, -- 377
				"hud_camp_veil", -- 377
				bx + 126, -- 377
				subY + 6, -- 377
				260, -- 377
				26, -- 377
				PALETTE.inkWash, -- 377
				0.54 * alpha, -- 377
				-1 -- 377
			) -- 377
			texts:put( -- 378
				"xs", -- 378
				summary, -- 378
				bx + 14, -- 378
				subY + 6, -- 378
				toColor(p.run.joined and PALETTE.cyanCore or PALETTE.amberCore), -- 378
				0, -- 378
				0.5, -- 378
				"Left", -- 378
				0.8, -- 378
				alpha, -- 378
				0.08 -- 378
			) -- 378
		end -- 378
	end -- 378
end -- 239
function HudRenderer.prototype.drawChildStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 383
	local bx = 28 + safe.left -- 396
	local by = h - 68 - safe.top -- 397
	local alert = p.scavChase or p.dogState == "chase" or p.dogState == "ear" or p.scavSee > 0 -- 398
	local hiddenInBrush = p.inBrushCover and not alert -- 399
	local leadCol = alert and PALETTE.rouge or ((p.player.crouch or hiddenInBrush) and PALETTE.emerald or PALETTE.amberCore) -- 400
	drawSilkVeil( -- 402
		uiDraw, -- 402
		uiArt, -- 402
		"hud_child_veil", -- 402
		bx + 144, -- 402
		by + 22, -- 402
		316, -- 402
		48, -- 402
		alert and PALETTE.inkWarm or PALETTE.inkWash, -- 402
		0.58 * alpha, -- 402
		-1 -- 402
	) -- 402
	texts:put( -- 403
		"md", -- 403
		alert and "危" or (hiddenInBrush and "隐" or "满"), -- 403
		bx + 16, -- 403
		by + 22, -- 403
		toColor(leadCol), -- 403
		0.5, -- 403
		0.5, -- 403
		"Center", -- 403
		0, -- 403
		alpha, -- 403
		0.1 -- 403
	) -- 403
	uiInkDraw:drawSegment( -- 404
		Vec2(bx + 32, by + 7), -- 404
		Vec2(bx + 32, by + 37), -- 404
		0.8, -- 404
		toColor(PALETTE.silkDim, 130 * alpha) -- 404
	) -- 404
	texts:put( -- 405
		"xs", -- 405
		"小满 · 潜行", -- 405
		bx + 44, -- 405
		by + 33, -- 405
		toColor(PALETTE.amberCore), -- 405
		0, -- 405
		0.5, -- 405
		"Left", -- 405
		1.4, -- 405
		alpha, -- 405
		0.08 -- 405
	) -- 405
	local posture = assistHintsEnabled and "轻步前行 · 保持隐蔽" or "轻步前行" -- 407
	local col = PALETTE.textMid -- 408
	if alert then -- 408
		posture = (p.scavChase or p.dogState == "chase") and (assistHintsEnabled and "已被发现 · 速寻隐蔽" or "已被发现") or (assistHintsEnabled and "引起警觉 · 停步蹲伏" or "引起警觉") -- 410
		col = PALETTE.crimsonCore -- 413
	elseif hiddenInBrush then -- 413
		posture = assistHintsEnabled and "草丛隐蔽 · 猎犬难察" or "草丛隐蔽" -- 415
		col = PALETTE.emerald -- 416
	elseif p.player.crouch then -- 416
		posture = assistHintsEnabled and "低姿伏行 · 匿迹于影" or "低姿伏行" -- 418
		col = PALETTE.emerald -- 419
	elseif p.hasBottle then -- 419
		posture = assistHintsEnabled and getActiveTarget():adaptHintSentence(inputMode == "kbm" and "手持陶瓶 · 按住 [F] 或左键瞄投" or "手持陶瓶 · 按住 [F] 瞄投", inputMode, gamepadLayout) or "手持陶瓶" -- 421
		col = PALETTE.amberCore -- 428
	end -- 428
	texts:put( -- 430
		"xs", -- 430
		posture, -- 430
		bx + 44, -- 430
		by + 12, -- 430
		toColor(col), -- 430
		0, -- 430
		0.5, -- 430
		"Left", -- 430
		0.6, -- 430
		alpha, -- 430
		0.08 -- 430
	) -- 430
end -- 383
function HudRenderer.prototype.drawChapterBadge(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, inputMode, safe, touchOverlayVisible, pointerUi, pointerInside, pauseAvoidUi, isPortraitBand) -- 433
	if pointerInside == nil then -- 433
		pointerInside = false -- 446
	end -- 446
	if pauseAvoidUi == nil then -- 446
		pauseAvoidUi = 0 -- 447
	end -- 447
	if isPortraitBand == nil then -- 447
		isPortraitBand = false -- 448
	end -- 448
	local theme = themeOf(p.room.key) -- 450
	if isPortraitBand then -- 450
		local rx = w - 20 - safe.right -- 453
		local cy = h - 62 - safe.top -- 454
		drawSilkVeil( -- 455
			uiDraw, -- 455
			uiArt, -- 455
			"hud_chap_veil", -- 455
			rx - 70, -- 455
			cy, -- 455
			176, -- 455
			26, -- 455
			PALETTE.inkWash, -- 455
			0.48 * alpha, -- 455
			-1 -- 455
		) -- 455
		texts:put( -- 456
			"xs", -- 456
			(theme.numeralZh .. " · ") .. theme.titleZh, -- 456
			rx, -- 456
			cy, -- 456
			toColor(PALETTE.textBright), -- 456
			1, -- 456
			0.5, -- 456
			"Right", -- 456
			1, -- 456
			alpha, -- 456
			0.08 -- 456
		) -- 456
		return -- 457
	end -- 457
	local rx = w - 32 - safe.right - pauseAvoidUi -- 459
	local cy = h - 44 - safe.top -- 460
	local pauseTip = inputMode == "gamepad" and "START 暂歇" or "Esc / 点击 暂歇" -- 461
	local box = self:getChapterPauseRect(w, h, safe, touchOverlayVisible) -- 462
	local hover = inputMode == "kbm" and not touchOverlayVisible and pointerInside and pointerUi ~= nil and box.width > 0 and box:containsPoint(pointerUi) -- 463
	drawSilkVeil( -- 466
		uiDraw, -- 466
		uiArt, -- 466
		"hud_chap_veil", -- 466
		rx - 82, -- 466
		cy, -- 466
		240, -- 466
		44, -- 466
		hover and PALETTE.inkWarm or PALETTE.inkWash, -- 466
		(hover and 0.72 or 0.44) * alpha, -- 466
		-1 -- 466
	) -- 466
	if hover then -- 466
		uiInkDraw:drawRect( -- 468
			box, -- 468
			Color(0, 0, 0, 0), -- 468
			0.9, -- 468
			toColor(PALETTE.amber, 175 * alpha) -- 468
		) -- 468
	end -- 468
	texts:put( -- 470
		"xs", -- 470
		(theme.numeralZh .. " · ") .. theme.titleZh, -- 470
		rx, -- 470
		touchOverlayVisible and cy or cy + 9, -- 470
		toColor(PALETTE.textBright), -- 470
		1, -- 470
		0.5, -- 470
		"Right", -- 470
		1.2, -- 470
		alpha, -- 470
		0.08 -- 470
	) -- 470
	if not touchOverlayVisible then -- 470
		texts:put( -- 472
			"xs", -- 472
			pauseTip, -- 472
			rx, -- 472
			cy - 11, -- 472
			toColor(hover and PALETTE.amberCore or PALETTE.textDim), -- 472
			1, -- 472
			0.5, -- 472
			"Right", -- 472
			1, -- 472
			(hover and 0.98 or 0.78) * alpha, -- 472
			0.08 -- 472
		) -- 472
	end -- 472
end -- 433
function HudRenderer.prototype.drawContextualObjective(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 476
	local touchMode = inputMode == "touch" -- 490
	local talentOffers = p:getStoryTalentOffers() -- 491
	if not self.roguelikeUiHandled and #talentOffers > 0 and not p.craftBench.active and not p.reloadOpen then -- 491
		local boxes = self:talentCardRects( -- 493
			w, -- 493
			h, -- 493
			#talentOffers, -- 493
			touchMode, -- 493
			safe.top -- 493
		) -- 493
		local cx = w * 0.5 -- 494
		local titleY = h - 54 - safe.top -- 495
		local talentHint = inputMode == "gamepad" and "护送本领三选一 · LB/RB 择项 · L3 确认或点选" or (touchMode and "护送本领三选一 · 轻触卡面习得" or "护送本领三选一 · 按 1 / 2 / 3 或点击习得") -- 496
		drawSilkVeil( -- 501
			uiDraw, -- 501
			uiArt, -- 501
			"hud_talent_head_veil", -- 501
			cx, -- 501
			titleY, -- 501
			410, -- 501
			26, -- 501
			PALETTE.inkWash, -- 501
			0.72 * alpha, -- 501
			-1 -- 501
		) -- 501
		drawHairline( -- 502
			uiInkDraw, -- 502
			uiArt, -- 502
			"hud_talent_head_line", -- 502
			cx, -- 502
			titleY + 13, -- 502
			330, -- 502
			PALETTE.amber, -- 502
			0.52 * alpha, -- 502
			true, -- 502
			2 -- 502
		) -- 502
		texts:put( -- 503
			"xs", -- 503
			talentHint, -- 503
			cx, -- 503
			titleY, -- 503
			toColor(PALETTE.amberCore), -- 503
			0.5, -- 503
			0.5, -- 503
			"Center", -- 503
			1.2, -- 503
			alpha, -- 503
			0.08 -- 503
		) -- 503
		local ti = 0 -- 505
		do -- 505
			ti = 0 -- 506
			while ti < #talentOffers do -- 506
				local box = boxes[ti + 1] -- 507
				local bx = box.x -- 508
				local by = box.y -- 509
				local bh = box.height -- 510
				local cy = by + bh * 0.5 -- 511
				local gpFocus = inputMode == "gamepad" and ti == self.talentSelected -- 512
				local borderCol = gpFocus and PALETTE.rouge or PALETTE.amber -- 513
				uiDraw:drawRect( -- 514
					box, -- 515
					toColor( -- 516
						gpFocus and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 516
						math.floor((gpFocus and 235 or 215) * alpha + 0.5) -- 516
					), -- 516
					gpFocus and 1.5 or 0.9, -- 517
					toColor( -- 518
						borderCol, -- 518
						math.floor((gpFocus and 235 or 185) * alpha + 0.5) -- 518
					) -- 518
				) -- 518
				if inputMode == "kbm" then -- 518
					drawSilkKeycap( -- 521
						uiInkDraw, -- 521
						texts, -- 521
						bx + 8, -- 521
						cy - 11, -- 521
						22, -- 521
						22, -- 521
						"" .. tostring(ti + 1), -- 521
						borderCol, -- 521
						alpha, -- 521
						true -- 521
					) -- 521
					texts:put( -- 522
						"xs", -- 522
						talentNames[talentOffers[ti + 1]], -- 522
						bx + 38, -- 522
						cy, -- 522
						toColor(PALETTE.textBright), -- 522
						0, -- 522
						0.5, -- 522
						"Left", -- 522
						0.6, -- 522
						alpha, -- 522
						0.08 -- 522
					) -- 522
				else -- 522
					drawBlossomDot( -- 524
						uiInkDraw, -- 524
						uiArt, -- 524
						"hud_talent_dot_" .. tostring(ti), -- 524
						bx + 18, -- 524
						cy, -- 524
						gpFocus and 12 or 8, -- 524
						borderCol, -- 524
						alpha, -- 524
						4 -- 524
					) -- 524
					texts:put( -- 525
						"xs", -- 525
						talentNames[talentOffers[ti + 1]], -- 525
						bx + 34, -- 525
						cy, -- 525
						toColor(PALETTE.textBright), -- 525
						0, -- 525
						0.5, -- 525
						"Left", -- 525
						0.6, -- 525
						alpha, -- 525
						0.08 -- 525
					) -- 525
				end -- 525
				ti = ti + 1 -- 506
			end -- 506
		end -- 506
	end -- 506
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and p.room.story ~= nil and p.room.story.gate ~= nil then -- 506
		local g = p.room.story.gate -- 535
		if p.phase == "gate-wait" or p.phase == "gate-hand" then -- 535
			local bw = 400 -- 537
			local cx = w * 0.5 -- 538
			local by = h - 64 - safe.top -- 539
			local tied = p.phase == "gate-hand" -- 540
			local ratio = tied and 1 or math.max( -- 541
				0, -- 541
				math.min( -- 541
					1, -- 541
					p.handTicks / math.max(1, p.handNeedTicks) -- 541
				) -- 541
			) -- 541
			local holdInteractKey = getActiveTarget():adaptWorldKeyTag("按住 E", inputMode, gamepadLayout) -- 542
			local reholdInteractKey = getActiveTarget():adaptWorldKeyTag("松开再按住 E", inputMode, gamepadLayout) -- 543
			local label = tied and "我们走吧。" or (p.handTicks > 0 and (("牵起小满 · " .. tostring(p.handTicks)) .. " / ") .. tostring(p.handNeedTicks) or (p.handArmed and holdInteractKey .. " · 把手伸给她" or reholdInteractKey .. " · 把手伸给她")) -- 544
			drawSilkVeil( -- 548
				uiDraw, -- 548
				uiArt, -- 548
				"hud_hand_veil", -- 548
				cx, -- 548
				by + 18, -- 548
				bw + 90, -- 548
				48, -- 548
				PALETTE.inkWash, -- 548
				0.76 * alpha, -- 548
				-1 -- 548
			) -- 548
			drawHairline( -- 549
				uiInkDraw, -- 549
				uiArt, -- 549
				"hud_hand_top", -- 549
				cx, -- 549
				by + 39, -- 549
				bw - 20, -- 549
				PALETTE.amber, -- 549
				0.55 * alpha, -- 549
				false, -- 549
				2 -- 549
			) -- 549
			texts:put( -- 550
				"xs", -- 550
				label, -- 550
				cx, -- 550
				by + 26, -- 550
				toColor(PALETTE.textBright), -- 550
				0.5, -- 550
				0.5, -- 550
				"Center", -- 550
				1.8, -- 550
				alpha, -- 550
				0.08 -- 550
			) -- 550
			local pbw = bw - 80 -- 552
			local pbx = cx - pbw * 0.5 -- 553
			local pby = by + 9 -- 554
			uiInkDraw:drawSegment( -- 555
				Vec2(pbx, pby), -- 555
				Vec2(pbx + pbw, pby), -- 555
				1.4, -- 555
				toColor(PALETTE.silkDim, 115 * alpha) -- 555
			) -- 555
			if ratio > 0.002 then -- 555
				uiInkDraw:drawSegment( -- 557
					Vec2(pbx, pby), -- 557
					Vec2(pbx + pbw * ratio, pby), -- 557
					2.8, -- 557
					toColor(PALETTE.amber, 230 * alpha) -- 557
				) -- 557
				uiInkDraw:drawSegment( -- 558
					Vec2(pbx, pby), -- 558
					Vec2(pbx + pbw * ratio, pby), -- 558
					1, -- 558
					toColor(PALETTE.amberCore, 165 * alpha) -- 558
				) -- 558
			end -- 558
			uiArt:tryPlace( -- 560
				"ink_enso_fine", -- 560
				"hand_knock_1", -- 560
				pbx + pbw * 0.62, -- 560
				pby, -- 560
				11, -- 560
				11, -- 560
				{ -- 560
					color = toColor(PALETTE.amber), -- 561
					opacity = (p.knocks >= 1 and 0.9 or 0.45) * alpha, -- 561
					layer = 3 -- 561
				} -- 561
			) -- 561
			uiArt:tryPlace( -- 563
				"ink_enso_fine", -- 563
				"hand_knock_2", -- 563
				pbx + pbw * 0.72, -- 563
				pby, -- 563
				11, -- 563
				11, -- 563
				{ -- 563
					color = toColor(PALETTE.amber), -- 564
					opacity = (p.knocks >= 2 and 0.9 or 0.45) * alpha, -- 564
					layer = 3 -- 564
				} -- 564
			) -- 564
		end -- 564
		if p.phase == "gate-hold" or p.phase == "gate-idle" then -- 564
			local bw = 400 -- 568
			local cx = w * 0.5 -- 569
			local by = h - 64 - safe.top -- 570
			local ratio = math.max( -- 571
				0, -- 571
				math.min( -- 571
					1, -- 571
					p.gateTick / math.max(1, g.holdTicks) -- 571
				) -- 571
			) -- 571
			local secLeft = math.max(0, (g.holdTicks - p.gateTick) / 60) -- 572
			local secStr = __TS__NumberToFixed(secLeft, 1) -- 573
			drawSilkVeil( -- 575
				uiDraw, -- 575
				uiArt, -- 575
				"hud_gate_veil", -- 575
				cx, -- 575
				by + 18, -- 575
				bw + 90, -- 575
				48, -- 575
				PALETTE.inkWash, -- 575
				0.76 * alpha, -- 575
				-1 -- 575
			) -- 575
			drawHairline( -- 576
				uiInkDraw, -- 576
				uiArt, -- 576
				"hud_gate_top", -- 576
				cx, -- 576
				by + 39, -- 576
				bw - 20, -- 576
				PALETTE.rougeSoft, -- 576
				0.55 * alpha, -- 576
				false, -- 576
				2 -- 576
			) -- 576
			local idleNeedConfirmLabel = assistHintsEnabled and getActiveTarget():adaptHintSentence( -- 578
				p:isNearGateWinchZone() and "绞盘待命 · 按 [E] 重新守门" or "回左侧绞盘 · 按 [E] 重新守门", -- 580
				inputMode, -- 581
				gamepadLayout -- 582
			) or (p:isNearGateWinchZone() and "绞盘待命" or "回左侧绞盘") -- 582
			local idleReadyLabel = p:isGatePartnerReady() and (p:isNearGateWinchZone() and (assistHintsEnabled and getActiveTarget():adaptHintSentence("小满已就位 · 走入中道或按 [E] 启守", inputMode, gamepadLayout) or "小满已就位 · 绞盘启守") or "小满已就位 · 速回左侧绞盘") or "待小满就位 · 守在左侧绞盘" -- 585
			local label = p.phase == "gate-idle" and (p.gateNeedConfirm and idleNeedConfirmLabel or idleReadyLabel) or ("城门死守 · 余 " .. secStr) .. " 秒" -- 592
			texts:put( -- 595
				"xs", -- 595
				label, -- 595
				cx, -- 595
				by + 26, -- 595
				toColor(PALETTE.textBright), -- 595
				0.5, -- 595
				0.5, -- 595
				"Center", -- 595
				1.8, -- 595
				alpha, -- 595
				0.08 -- 595
			) -- 595
			local pbw = bw - 80 -- 597
			local pbx = cx - pbw * 0.5 -- 598
			local pby = by + 9 -- 599
			uiInkDraw:drawSegment( -- 600
				Vec2(pbx, pby), -- 600
				Vec2(pbx + pbw, pby), -- 600
				1.4, -- 600
				toColor(PALETTE.silkDim, 115 * alpha) -- 600
			) -- 600
			if ratio > 0.002 then -- 600
				uiInkDraw:drawSegment( -- 602
					Vec2(pbx, pby), -- 602
					Vec2(pbx + pbw * ratio, pby), -- 602
					2.8, -- 602
					toColor(PALETTE.rouge, 230 * alpha) -- 602
				) -- 602
				uiInkDraw:drawSegment( -- 603
					Vec2(pbx, pby), -- 603
					Vec2(pbx + pbw * ratio, pby), -- 603
					1, -- 603
					toColor(PALETTE.crimsonCore, 165 * alpha) -- 603
				) -- 603
			end -- 603
			local waves = {0, 540 / 2700, 900 / 2700, 1500 / 2700} -- 605
			local k = 0 -- 606
			do -- 606
				k = 0 -- 607
				while k < #waves do -- 607
					local wx = pbx + pbw * waves[k + 1] -- 608
					local passed = p.gateSpawned > k -- 609
					if passed then -- 609
						drawBlossomDot( -- 611
							uiInkDraw, -- 611
							uiArt, -- 611
							"gate_wave_" .. tostring(k), -- 611
							wx, -- 611
							pby, -- 611
							10, -- 611
							PALETTE.moonPale, -- 611
							0.92 * alpha, -- 611
							3 -- 611
						) -- 611
					else -- 611
						uiArt:tryPlace( -- 613
							"ink_enso_fine", -- 613
							"gate_wave_" .. tostring(k), -- 613
							wx, -- 613
							pby, -- 613
							11, -- 613
							11, -- 613
							{ -- 613
								color = toColor(PALETTE.rouge), -- 614
								opacity = 0.84 * alpha, -- 614
								layer = 3 -- 614
							} -- 614
						) -- 614
					end -- 614
					k = k + 1 -- 607
				end -- 607
			end -- 607
		end -- 607
		return -- 619
	end -- 619
end -- 476
function HudRenderer.prototype.drawWorldPrompts(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, prompts, cam, alpha, uiScale, safe, clickMode, inputMode, pointerUi, pointerInside) -- 624
	if clickMode == nil then -- 624
		clickMode = "none" -- 635
	end -- 635
	if inputMode == nil then -- 635
		inputMode = "kbm" -- 636
	end -- 636
	if pointerInside == nil then -- 636
		pointerInside = false -- 638
	end -- 638
	local bob = math.sin(self.time * 3.4) * 2.8 -- 640
	local viewW = cam.viewW / uiScale -- 641
	local viewH = cam.viewH / uiScale -- 642
	local i = 0 -- 643
	do -- 643
		i = 0 -- 644
		while i < #prompts do -- 644
			local pr = prompts[i + 1] -- 645
			local keyW = math.max( -- 646
				24, -- 646
				visualTextWidth(pr.keyTag, 15) + 16 -- 646
			) -- 646
			local labelW = visualTextWidth(pr.label, 15) -- 647
			local pillW = keyW + labelW + 24 -- 648
			local padX = math.max(115, pillW * 0.5 + 24) -- 649
			local point = cam:worldToScreen(pr.x, pr.y) -- 650
			local sx = math.max( -- 651
				padX + safe.left, -- 651
				math.min(viewW - padX - safe.right, point.x / uiScale) -- 651
			) -- 651
			local sy = math.max( -- 652
				96 + safe.bottom, -- 652
				math.min(viewH - 110 - safe.top, point.y / uiScale + bob) -- 652
			) -- 652
			if i == 0 then -- 652
				self.activeWorldPromptUiPos = {x = sx, y = sy} -- 654
			end -- 654
			local px = sx - pillW * 0.5 -- 657
			local py = sy - 12 -- 658
			local pillRect = Rect(px - 10, py - 5, pillW + 20, 34) -- 659
			local hover = i == 0 and clickMode ~= "none" and inputMode == "kbm" and pointerInside and pointerUi ~= nil and pillRect:containsPoint(pointerUi) -- 660
			if i == 0 and clickMode ~= "none" then -- 660
				self.lastInteractPromptRect = pillRect -- 663
				self.lastInteractPromptMode = clickMode -- 664
			end -- 664
			local accent = hover and PALETTE.amberCore or (pr.urgent and PALETTE.rouge or PALETTE.silkLine) -- 666
			uiInkDraw:drawSegment( -- 668
				Vec2(sx, sy - 14), -- 668
				Vec2(sx, sy - 27), -- 668
				0.8, -- 668
				toColor(accent, 135 * alpha) -- 668
			) -- 668
			drawBlossomDot( -- 669
				uiInkDraw, -- 669
				uiArt, -- 669
				"wp_anchor_" .. tostring(i), -- 669
				sx, -- 669
				sy - 28, -- 669
				7, -- 669
				accent, -- 669
				0.85 * alpha, -- 669
				3 -- 669
			) -- 669
			drawSilkVeil( -- 671
				uiDraw, -- 671
				uiArt, -- 671
				"wp_bg_" .. tostring(i), -- 671
				sx, -- 671
				py + 12, -- 671
				pillW + 40, -- 671
				32, -- 671
				hover and PALETTE.inkWarm or PALETTE.inkWash, -- 671
				(hover and 0.9 or 0.78) * alpha, -- 671
				0 -- 671
			) -- 671
			if hover then -- 671
				uiInkDraw:drawRect( -- 673
					pillRect, -- 673
					Color(0, 0, 0, 0), -- 673
					1, -- 673
					toColor(PALETTE.amberCore, 210 * alpha) -- 673
				) -- 673
			end -- 673
			drawHairline( -- 675
				uiInkDraw, -- 675
				uiArt, -- 675
				"wp_line_" .. tostring(i), -- 675
				sx, -- 675
				py + 24, -- 675
				pillW + 4, -- 675
				accent, -- 675
				(hover and 0.78 or 0.45) * alpha, -- 675
				false, -- 675
				2 -- 675
			) -- 675
			drawSilkKeycap( -- 676
				uiInkDraw, -- 676
				texts, -- 676
				px + 2, -- 676
				py + 2, -- 676
				keyW, -- 676
				20, -- 676
				pr.keyTag, -- 676
				accent, -- 676
				alpha, -- 676
				pr.urgent or hover -- 676
			) -- 676
			texts:put( -- 677
				"xs", -- 677
				pr.label, -- 677
				px + keyW + 12, -- 677
				py + 12, -- 677
				toColor(hover and PALETTE.amberCore or PALETTE.textBright), -- 677
				0, -- 677
				0.5, -- 677
				"Left", -- 677
				0.8, -- 677
				alpha, -- 677
				0.08 -- 677
			) -- 677
			local isHoldPrompt = i == 0 and clickMode == "hold" or pr.progress ~= nil and pr.progress > 0.005 -- 680
			if isHoldPrompt then -- 680
				local barW = pillW + 8 -- 682
				local barH = 4 -- 683
				local barX = sx - barW * 0.5 -- 684
				local barY = py - 5 -- 685
				local prog = math.max( -- 686
					0, -- 686
					math.min(1, pr.progress or 0) -- 686
				) -- 686
				uiDraw:drawRect( -- 687
					Rect(barX, barY, barW, barH), -- 687
					Color( -- 687
						14, -- 687
						18, -- 687
						26, -- 687
						math.floor(215 * alpha + 0.5) -- 687
					), -- 687
					0.7, -- 687
					toColor(PALETTE.amber, 145 * alpha) -- 687
				) -- 687
				if prog > 0.005 then -- 687
					local fillW = math.max(4, barW * prog) -- 689
					uiDraw:drawRect( -- 690
						Rect(barX, barY, fillW, barH), -- 690
						toColor(PALETTE.amberCore, 245 * alpha) -- 690
					) -- 690
					fillRadialGlow( -- 691
						uiGlow, -- 692
						barX + fillW, -- 693
						barY + barH * 0.5, -- 694
						18, -- 695
						8, -- 696
						toColor(PALETTE.amberCore, 135 * alpha), -- 697
						Color(PALETTE.amberCore.r, PALETTE.amberCore.g, PALETTE.amberCore.b, 0), -- 698
						10 -- 699
					) -- 699
				end -- 699
			end -- 699
			i = i + 1 -- 644
		end -- 644
	end -- 644
end -- 624
function HudRenderer.prototype.drawReticle(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, uiScale, touchMode) -- 706
	local mx = p.aimX / uiScale -- 716
	local my = p.aimY / uiScale -- 717
	if mx <= 0 and my <= 0 then -- 717
		return -- 719
	end -- 719
	if p.childMode then -- 719
		local aiming = (p.room.key == "village" or p.room.key == "xiaoman_journey") and p.hasBottle -- 723
		if touchMode and (not aiming or p.aimHold <= 0) then -- 723
			return -- 725
		end -- 725
		local col = aiming and PALETTE.amberCore or PALETTE.silkDim -- 727
		uiInkDraw:drawDot( -- 728
			Vec2(mx, my), -- 728
			aiming and 2 or 1.6, -- 728
			toColor(col, aiming and 215 or 120) -- 728
		) -- 728
		if aiming then -- 728
			local sz = p.aimHold > 0 and 32 or 24 -- 730
			uiArt:tryPlace( -- 731
				"ink_enso_fine", -- 731
				"reticle_child", -- 731
				mx, -- 731
				my, -- 731
				sz, -- 731
				sz, -- 731
				{ -- 731
					color = toColor(PALETTE.amberCore), -- 732
					opacity = 0.82, -- 732
					angle = self.time * 24, -- 732
					layer = 5 -- 732
				} -- 732
			) -- 732
		end -- 732
		return -- 735
	end -- 735
	local wAim = cam:screenToWorld(p.aimX, p.aimY) -- 738
	local onEnemy = false -- 739
	local i = 0 -- 740
	do -- 740
		i = 0 -- 741
		while i < #p.enemies do -- 741
			local e = p.enemies[i + 1] -- 742
			local ey = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 743
			if e.alive and math.abs(wAim.x - e.x) <= e.w * 0.85 and wAim.y >= ey - 6 and wAim.y <= ey + e.h + 6 then -- 743
				onEnemy = true -- 745
			end -- 745
			i = i + 1 -- 741
		end -- 741
	end -- 741
	local col = onEnemy and PALETTE.rouge or PALETTE.textBright -- 749
	local gap = (onEnemy and 5.5 or 7) + vfx.crosshairKick * 0.72 -- 750
	local arm = onEnemy and 8.5 or 9.5 -- 751
	local bg = Color(10, 12, 18, 160) -- 752
	uiInkDraw:drawSegment( -- 754
		Vec2(mx - gap - arm, my), -- 754
		Vec2(mx - gap, my), -- 754
		2.1, -- 754
		bg -- 754
	) -- 754
	uiInkDraw:drawSegment( -- 755
		Vec2(mx + gap, my), -- 755
		Vec2(mx + gap + arm, my), -- 755
		2.1, -- 755
		bg -- 755
	) -- 755
	uiInkDraw:drawSegment( -- 756
		Vec2(mx, my - gap - arm), -- 756
		Vec2(mx, my - gap), -- 756
		2.1, -- 756
		bg -- 756
	) -- 756
	uiInkDraw:drawSegment( -- 757
		Vec2(mx, my + gap), -- 757
		Vec2(mx, my + gap + arm), -- 757
		2.1, -- 757
		bg -- 757
	) -- 757
	uiInkDraw:drawSegment( -- 759
		Vec2(mx - gap - arm, my), -- 759
		Vec2(mx - gap, my), -- 759
		1.1, -- 759
		toColor(col, 230) -- 759
	) -- 759
	uiInkDraw:drawSegment( -- 760
		Vec2(mx + gap, my), -- 760
		Vec2(mx + gap + arm, my), -- 760
		1.1, -- 760
		toColor(col, 230) -- 760
	) -- 760
	uiInkDraw:drawSegment( -- 761
		Vec2(mx, my - gap - arm), -- 761
		Vec2(mx, my - gap), -- 761
		1.1, -- 761
		toColor(col, 230) -- 761
	) -- 761
	uiInkDraw:drawSegment( -- 762
		Vec2(mx, my + gap), -- 762
		Vec2(mx, my + gap + arm), -- 762
		1.1, -- 762
		toColor(col, 230) -- 762
	) -- 762
	uiInkDraw:drawDot( -- 763
		Vec2(mx, my), -- 763
		1.8, -- 763
		toColor(onEnemy and PALETTE.crimsonCore or PALETTE.textBright, 240) -- 763
	) -- 763
	if onEnemy then -- 763
		local sz = 30 + math.sin(self.time * 11) * 1.8 -- 766
		uiArt:tryPlace( -- 767
			"ink_enso_fine", -- 767
			"reticle_lock", -- 767
			mx, -- 767
			my, -- 767
			sz, -- 767
			sz, -- 767
			{ -- 767
				color = toColor(PALETTE.rouge), -- 768
				opacity = 0.88, -- 768
				angle = self.time * 38, -- 768
				layer = 5 -- 768
			} -- 768
		) -- 768
		fillRadialGlow( -- 770
			uiGlow, -- 770
			mx, -- 770
			my, -- 770
			16, -- 770
			16, -- 770
			toColor(PALETTE.rouge, 30), -- 770
			Color(182, 58, 56, 0), -- 770
			10 -- 770
		) -- 770
	end -- 770
end -- 706
return ____exports -- 706