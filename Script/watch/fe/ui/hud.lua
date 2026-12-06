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
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 174
	local inPrologueIntro = (p.room.key == "prologue" or p.room.key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 175
	local canRetryNow = not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() -- 177
	if screenHud and retryHoldProgress > 0.02 and canRetryNow then -- 177
		local cx = w * 0.5 -- 179
		local cy = h - 32 - safe.top -- 180
		local bw = 240 -- 181
		local isMaleRoguelike = p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() -- 182
		local holdKey = inputMode == "gamepad" and "BACK" or "R" -- 183
		local holdLabel = isMaleRoguelike and ("长按 " .. holdKey) .. " 重开本轮护送" or ("长按 " .. holdKey) .. " 重试检查点" -- 184
		drawSilkVeil( -- 185
			uiDraw, -- 185
			uiArt, -- 185
			"hud_retry_hold_veil", -- 185
			cx, -- 185
			cy, -- 185
			bw + 60, -- 185
			34, -- 185
			PALETTE.inkWarm, -- 185
			0.84, -- 185
			2 -- 185
		) -- 185
		texts:put( -- 186
			"xs", -- 186
			holdLabel, -- 186
			cx, -- 186
			cy + 7, -- 186
			toColor(PALETTE.amberCore), -- 186
			0.5, -- 186
			0.5, -- 186
			"Center", -- 186
			1, -- 186
			0.96, -- 186
			0.08 -- 186
		) -- 186
		local x0 = cx - bw * 0.44 -- 187
		local x1 = cx + bw * 0.44 -- 188
		uiInkDraw:drawSegment( -- 189
			Vec2(x0, cy - 8), -- 189
			Vec2(x1, cy - 8), -- 189
			1.4, -- 189
			toColor(PALETTE.silkDim, 120) -- 189
		) -- 189
		uiInkDraw:drawSegment( -- 190
			Vec2(x0, cy - 8), -- 190
			Vec2( -- 190
				x0 + (x1 - x0) * math.min(1, retryHoldProgress), -- 190
				cy - 8 -- 190
			), -- 190
			2.8, -- 190
			toColor(PALETTE.rouge, 235) -- 190
		) -- 190
	end -- 190
	if not skipWorldOverlays and not suppressReticle then -- 190
		self:drawReticleOverlay( -- 194
			uiInkDraw, -- 194
			uiArt, -- 194
			uiGlow, -- 194
			p, -- 194
			cam, -- 194
			vfx, -- 194
			letterboxFrac, -- 194
			uiScale, -- 194
			inputMode == "touch" -- 194
		) -- 194
	end -- 194
end -- 92
function HudRenderer.prototype.talentCardRects(self, w, h, count, touchMode, safeTop) -- 199
	if touchMode == nil then -- 199
		touchMode = false -- 199
	end -- 199
	if safeTop == nil then -- 199
		safeTop = 0 -- 199
	end -- 199
	if self.talentRectProvider ~= nil then -- 199
		return self:talentRectProvider( -- 201
			w, -- 201
			h, -- 201
			count, -- 201
			touchMode, -- 201
			safeTop -- 201
		) -- 201
	end -- 201
	local out = {} -- 203
	if count <= 0 then -- 203
		return out -- 205
	end -- 205
	local cardW = touchMode and 212 or 204 -- 207
	local cardH = touchMode and 50 or 38 -- 208
	local gap = 14 -- 209
	local totalW = count * cardW + (count - 1) * gap -- 210
	local startX = (w - totalW) * 0.5 -- 211
	local y = h - (touchMode and 132 or 120) - safeTop -- 212
	local i = 0 -- 213
	do -- 213
		i = 0 -- 214
		while i < count do -- 214
			out[#out + 1] = Rect(startX + i * (cardW + gap), y, cardW, cardH) -- 215
			i = i + 1 -- 214
		end -- 214
	end -- 214
	return out -- 217
end -- 199
function HudRenderer.prototype.drawReticleOverlay(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, letterboxFrac, uiScale, touchMode) -- 221
	if touchMode == nil then -- 221
		touchMode = false -- 230
	end -- 230
	if not p.paused and letterboxFrac < 0.5 and not p.gripping and p.escort.state ~= "calming" and not p.gateNeedConfirm and p.phase ~= "prologue-give" then -- 230
		self:drawReticle( -- 234
			uiInkDraw, -- 234
			uiArt, -- 234
			uiGlow, -- 234
			p, -- 234
			cam, -- 234
			vfx, -- 234
			uiScale, -- 234
			touchMode -- 234
		) -- 234
	end -- 234
end -- 221
function HudRenderer.prototype.drawSoldierStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 238
	local bx = 28 + safe.left -- 251
	local by = h - 72 - safe.top -- 252
	local lowHp = p.hp <= 1 -- 253
	local segCount = math.max(1, p.maxHp) -- 255
	local segW = segCount >= 5 and 42 or 54 -- 256
	local segH = 9 -- 257
	local gap = segCount >= 5 and 6 or 8 -- 258
	local veilW = math.max(340, 124 + segCount * (segW + gap)) -- 259
	drawSilkVeil( -- 260
		uiDraw, -- 260
		uiArt, -- 260
		"hud_soldier_veil", -- 260
		bx + veilW * 0.44, -- 260
		by + 24, -- 260
		veilW, -- 260
		56, -- 260
		PALETTE.inkWash, -- 260
		0.62 * alpha, -- 260
		-1 -- 260
	) -- 260
	texts:put( -- 261
		"md", -- 261
		"戍", -- 261
		bx + 16, -- 261
		by + 25, -- 261
		toColor(lowHp and PALETTE.rouge or PALETTE.cyanCore), -- 261
		0.5, -- 261
		0.5, -- 261
		"Center", -- 261
		0, -- 261
		alpha, -- 261
		0.1 -- 261
	) -- 261
	uiInkDraw:drawSegment( -- 262
		Vec2(bx + 32, by + 9), -- 262
		Vec2(bx + 32, by + 40), -- 262
		0.8, -- 262
		toColor(PALETTE.silkDim, 130 * alpha) -- 262
	) -- 262
	texts:put( -- 263
		"xs", -- 263
		"周戍 · 体力", -- 263
		bx + 44, -- 263
		by + 36, -- 263
		toColor(PALETTE.textMid), -- 263
		0, -- 263
		0.5, -- 263
		"Left", -- 263
		1.4, -- 263
		alpha, -- 263
		0.08 -- 263
	) -- 263
	local barX = bx + 44 -- 265
	local barY = by + 16 -- 266
	local i = 0 -- 268
	do -- 268
		i = 0 -- 269
		while i < segCount do -- 269
			local sx = barX + i * (segW + gap) -- 270
			local scx = sx + segW * 0.5 -- 271
			if not uiArt:tryPlace( -- 271
				"ink_bamboo_slot", -- 272
				"hp_slot_" .. tostring(i), -- 272
				scx, -- 272
				barY, -- 272
				segW, -- 272
				segH, -- 272
				{ -- 272
					color = toColor(PALETTE.silkDim), -- 273
					opacity = 0.72 * alpha, -- 273
					layer = 1 -- 273
				} -- 273
			) then -- 273
				uiInkDraw:drawRect( -- 275
					Rect(sx, barY - 3, segW, 6), -- 275
					Color(0, 0, 0, 0), -- 275
					0.8, -- 275
					toColor(PALETTE.silkDim, 145 * alpha) -- 275
				) -- 275
			end -- 275
			if self.ghostHp > i and self.ghostHp > p.hp then -- 275
				local frac = math.min(1, self.ghostHp - i) -- 278
				uiInkDraw:drawRect( -- 279
					Rect(sx + 3, barY - 2, (segW - 6) * frac, 4), -- 279
					toColor(PALETTE.crimsonCore, 150 * alpha) -- 279
				) -- 279
			end -- 279
			if p.hp > i then -- 279
				local pulse = lowHp and 0.72 + 0.28 * math.sin(self.time * 7) or 1 -- 282
				local fillCol = lowHp and PALETTE.rouge or PALETTE.moonPale -- 283
				if not uiArt:tryPlace( -- 283
					"ink_bamboo_slip", -- 284
					"hp_fill_" .. tostring(i), -- 284
					scx, -- 284
					barY, -- 284
					segW, -- 284
					segH, -- 284
					{ -- 284
						color = toColor(fillCol), -- 285
						opacity = 0.94 * alpha * pulse, -- 285
						layer = 2 -- 285
					} -- 285
				) then -- 285
					uiInkDraw:drawRect( -- 287
						Rect(sx + 2, barY - 2.5, segW - 4, 5), -- 287
						toColor(fillCol, 230 * alpha * pulse) -- 287
					) -- 287
				end -- 287
			end -- 287
			i = i + 1 -- 269
		end -- 269
	end -- 269
	local covX = barX + segCount * (segW + gap) + 6 -- 292
	local hasAliveEnemy = false -- 293
	do -- 293
		i = 0 -- 294
		while i < #p.enemies do -- 294
			if p.enemies[i + 1].alive then -- 294
				hasAliveEnemy = true -- 296
				break -- 297
			end -- 297
			i = i + 1 -- 294
		end -- 294
	end -- 294
	if p.coverHug then -- 294
		if hasAliveEnemy and not p.coverBlocking then -- 294
			uiInkDraw:drawRect( -- 302
				Rect(covX, barY - 9, 72, 18), -- 302
				toColor(PALETTE.inkWarm, 185 * alpha), -- 302
				0.8, -- 302
				toColor(PALETTE.amber, 200 * alpha) -- 302
			) -- 302
			texts:put( -- 303
				"xs", -- 303
				"背向掩体", -- 303
				covX + 36, -- 303
				barY, -- 303
				toColor(PALETTE.amberCore), -- 303
				0.5, -- 303
				0.5, -- 303
				"Center", -- 303
				0.6, -- 303
				alpha, -- 303
				0 -- 303
			) -- 303
		else -- 303
			uiInkDraw:drawRect( -- 305
				Rect(covX, barY - 9, 54, 18), -- 305
				toColor(PALETTE.cyanDim, 165 * alpha), -- 305
				0.8, -- 305
				toColor(PALETTE.cyanCore, 180 * alpha) -- 305
			) -- 305
			texts:put( -- 306
				"xs", -- 306
				"掩体中", -- 306
				covX + 27, -- 306
				barY, -- 306
				toColor(PALETTE.textBright), -- 306
				0.5, -- 306
				0.5, -- 306
				"Center", -- 306
				0.6, -- 306
				alpha, -- 306
				0 -- 306
			) -- 306
		end -- 306
	elseif assistHintsEnabled and p.coverNear then -- 306
		uiInkDraw:drawRect( -- 309
			Rect(covX, barY - 9, 54, 18), -- 309
			Color( -- 309
				14, -- 309
				17, -- 309
				25, -- 309
				math.floor(150 * alpha + 0.5) -- 309
			), -- 309
			0.8, -- 309
			toColor(PALETTE.silkLine, 165 * alpha) -- 309
		) -- 309
		texts:put( -- 310
			"xs", -- 310
			"可贴靠", -- 310
			covX + 27, -- 310
			barY, -- 310
			toColor(PALETTE.textMid), -- 310
			0.5, -- 310
			0.5, -- 310
			"Center", -- 310
			0.6, -- 310
			alpha, -- 310
			0.08 -- 310
		) -- 310
	end -- 310
	local ____p_isCampaign_5 = p.isCampaign -- 313
	if ____p_isCampaign_5 then -- 313
		local ____opt_0 = p.room.campaign -- 313
		local ____temp_4 = (____opt_0 and ____opt_0.chapter) == "S" -- 313
		if not ____temp_4 then -- 313
			local ____opt_2 = p.room.campaign -- 313
			____temp_4 = (____opt_2 and ____opt_2.chapter) == "C" -- 313
		end -- 313
		____p_isCampaign_5 = ____temp_4 -- 313
	end -- 313
	local showCampaignFear = (____p_isCampaign_5 or p:isCityExplore()) and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming") -- 313
	if p.room.key == "prologue" or p.room.key == "street" or p.room.key == "checkpoint" or showCampaignFear then -- 313
		local subY = by - 24 -- 316
		local frozen = p.escort.state == "frozen" -- 317
		local calming = p.escort.state == "calming" -- 318
		drawSilkVeil( -- 320
			uiDraw, -- 320
			uiArt, -- 320
			"hud_fear_veil", -- 320
			bx + 126, -- 320
			subY + 6, -- 320
			260, -- 320
			30, -- 320
			frozen and PALETTE.inkWarm or PALETTE.inkWash, -- 320
			0.64 * alpha, -- 320
			-1 -- 320
		) -- 320
		texts:put( -- 321
			"xs", -- 321
			"小满 · 惊惧", -- 321
			bx + 14, -- 321
			subY + 6, -- 321
			toColor(frozen and PALETTE.crimsonCore or PALETTE.textMid), -- 321
			0, -- 321
			0.5, -- 321
			"Left", -- 321
			1, -- 321
			alpha, -- 321
			0.08 -- 321
		) -- 321
		local k = 0 -- 323
		do -- 323
			k = 0 -- 324
			while k < FEAR_MAX do -- 324
				local dx = bx + 114 + k * 20 -- 325
				local dy = subY + 6 -- 326
				local lit = k < p.escort.fear -- 327
				local dc = frozen and PALETTE.rouge or PALETTE.amber -- 328
				uiArt:tryPlace( -- 329
					"ink_enso_fine", -- 329
					"fear_ring_" .. tostring(k), -- 329
					dx, -- 329
					dy, -- 329
					14, -- 329
					14, -- 329
					{ -- 329
						color = toColor(lit and dc or PALETTE.silkLine), -- 330
						opacity = (lit and 0.92 or 0.64) * alpha, -- 330
						layer = 2 -- 330
					} -- 330
				) -- 330
				if lit then -- 330
					drawBlossomDot( -- 333
						uiInkDraw, -- 333
						uiArt, -- 333
						"fear_dot_" .. tostring(k), -- 333
						dx, -- 333
						dy, -- 333
						10, -- 333
						dc, -- 333
						0.96 * alpha, -- 333
						3 -- 333
					) -- 333
				end -- 333
				k = k + 1 -- 324
			end -- 324
		end -- 324
		if frozen then -- 324
			local pulse = 0.65 + 0.35 * math.sin(self.time * 7) -- 338
			if assistHintsEnabled then -- 338
				local calmKey = getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) -- 340
				local keyW = math.max( -- 341
					22, -- 341
					visualTextWidth(calmKey, 15) + 10 -- 341
				) -- 341
				drawSilkKeycap( -- 342
					uiInkDraw, -- 342
					texts, -- 342
					bx + 170, -- 342
					subY - 5, -- 342
					keyW, -- 342
					22, -- 342
					calmKey, -- 342
					PALETTE.rouge, -- 342
					alpha * pulse, -- 342
					true -- 342
				) -- 342
				texts:put( -- 343
					"xs", -- 343
					"轻敲安抚", -- 343
					bx + 176 + keyW, -- 343
					subY + 6, -- 343
					toColor(PALETTE.crimsonCore), -- 343
					0, -- 343
					0.5, -- 343
					"Left", -- 343
					0.8, -- 343
					alpha * pulse, -- 343
					0.08 -- 343
				) -- 343
			else -- 343
				texts:put( -- 345
					"xs", -- 345
					"受惊停步", -- 345
					bx + 172, -- 345
					subY + 6, -- 345
					toColor(PALETTE.crimsonCore), -- 345
					0, -- 345
					0.5, -- 345
					"Left", -- 345
					0.8, -- 345
					alpha * pulse, -- 345
					0.08 -- 345
				) -- 345
			end -- 345
		elseif calming then -- 345
			texts:put( -- 348
				"xs", -- 348
				"轻敲安抚中", -- 348
				bx + 172, -- 348
				subY + 6, -- 348
				toColor(PALETTE.emerald), -- 348
				0, -- 348
				0.5, -- 348
				"Left", -- 348
				0.8, -- 348
				alpha, -- 348
				0.08 -- 348
			) -- 348
		end -- 348
	end -- 348
	if not self.roguelikeUiHandled then -- 348
		local ranks = p:getStoryTalentRanks() -- 353
		if ranks ~= nil then -- 353
			local parts = {} -- 355
			if ranks.vitality > 0 then -- 355
				parts[#parts + 1] = "厚甲" .. tostring(ranks.vitality) -- 356
			end -- 356
			if ranks.focus > 0 then -- 356
				parts[#parts + 1] = "凝神" .. tostring(ranks.focus) -- 357
			end -- 357
			if ranks.guard > 0 then -- 357
				parts[#parts + 1] = "护身" .. tostring(ranks.guard) -- 358
			end -- 358
			if ranks.salvage > 0 then -- 358
				parts[#parts + 1] = "拾料" .. tostring(ranks.salvage) -- 359
			end -- 359
			if #parts > 0 then -- 359
				local subY = by - 22 -- 361
				local txt = "本领 · " .. table.concat(parts, " · ") -- 362
				drawSilkVeil( -- 363
					uiDraw, -- 363
					uiArt, -- 363
					"hud_talent_ranks_veil", -- 363
					bx + 126, -- 363
					subY + 6, -- 363
					260, -- 363
					26, -- 363
					PALETTE.inkWash, -- 363
					0.56 * alpha, -- 363
					-1 -- 363
				) -- 363
				texts:put( -- 364
					"xs", -- 364
					txt, -- 364
					bx + 14, -- 364
					subY + 6, -- 364
					toColor(PALETTE.amberCore), -- 364
					0, -- 364
					0.5, -- 364
					"Left", -- 364
					0.8, -- 364
					alpha, -- 364
					0.08 -- 364
				) -- 364
			end -- 364
		elseif p.isCampaign and p.room.campaign ~= nil and (p.room.campaign.chapter == "S" or p.room.campaign.chapter == "C") then -- 364
			local inv = p.run.inventory -- 367
			local items = {} -- 368
			if inv.shield > 0 then -- 368
				items[#items + 1] = "残盾" .. tostring(inv.shield) -- 369
			end -- 369
			if inv.wedge > 0 then -- 369
				items[#items + 1] = "木楔" .. tostring(inv.wedge) -- 370
			end -- 370
			if inv.ammo > 0 then -- 370
				items[#items + 1] = "弹包" .. tostring(inv.ammo) -- 371
			end -- 371
			if inv.scrap > 0 then -- 371
				items[#items + 1] = "木料" .. tostring(inv.scrap) -- 372
			end -- 372
			local companionText = p.run.joined and "小满同行" or "小满等待" -- 373
			local summary = #items > 0 and (companionText .. " · ") .. table.concat(items, " ") or companionText -- 374
			local subY = by - 22 -- 375
			drawSilkVeil( -- 376
				uiDraw, -- 376
				uiArt, -- 376
				"hud_camp_veil", -- 376
				bx + 126, -- 376
				subY + 6, -- 376
				260, -- 376
				26, -- 376
				PALETTE.inkWash, -- 376
				0.54 * alpha, -- 376
				-1 -- 376
			) -- 376
			texts:put( -- 377
				"xs", -- 377
				summary, -- 377
				bx + 14, -- 377
				subY + 6, -- 377
				toColor(p.run.joined and PALETTE.cyanCore or PALETTE.amberCore), -- 377
				0, -- 377
				0.5, -- 377
				"Left", -- 377
				0.8, -- 377
				alpha, -- 377
				0.08 -- 377
			) -- 377
		end -- 377
	end -- 377
end -- 238
function HudRenderer.prototype.drawChildStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 382
	local bx = 28 + safe.left -- 395
	local by = h - 68 - safe.top -- 396
	local alert = p.scavChase or p.dogState == "chase" or p.dogState == "ear" or p.scavSee > 0 -- 397
	local hiddenInBrush = p.inBrushCover and not alert -- 398
	local leadCol = alert and PALETTE.rouge or ((p.player.crouch or hiddenInBrush) and PALETTE.emerald or PALETTE.amberCore) -- 399
	drawSilkVeil( -- 401
		uiDraw, -- 401
		uiArt, -- 401
		"hud_child_veil", -- 401
		bx + 144, -- 401
		by + 22, -- 401
		316, -- 401
		48, -- 401
		alert and PALETTE.inkWarm or PALETTE.inkWash, -- 401
		0.58 * alpha, -- 401
		-1 -- 401
	) -- 401
	texts:put( -- 402
		"md", -- 402
		alert and "危" or (hiddenInBrush and "隐" or "满"), -- 402
		bx + 16, -- 402
		by + 22, -- 402
		toColor(leadCol), -- 402
		0.5, -- 402
		0.5, -- 402
		"Center", -- 402
		0, -- 402
		alpha, -- 402
		0.1 -- 402
	) -- 402
	uiInkDraw:drawSegment( -- 403
		Vec2(bx + 32, by + 7), -- 403
		Vec2(bx + 32, by + 37), -- 403
		0.8, -- 403
		toColor(PALETTE.silkDim, 130 * alpha) -- 403
	) -- 403
	texts:put( -- 404
		"xs", -- 404
		"小满 · 潜行", -- 404
		bx + 44, -- 404
		by + 33, -- 404
		toColor(PALETTE.amberCore), -- 404
		0, -- 404
		0.5, -- 404
		"Left", -- 404
		1.4, -- 404
		alpha, -- 404
		0.08 -- 404
	) -- 404
	local posture = assistHintsEnabled and "轻步前行 · 保持隐蔽" or "轻步前行" -- 406
	local col = PALETTE.textMid -- 407
	if alert then -- 407
		posture = (p.scavChase or p.dogState == "chase") and (assistHintsEnabled and "已被发现 · 速寻隐蔽" or "已被发现") or (assistHintsEnabled and "引起警觉 · 停步蹲伏" or "引起警觉") -- 409
		col = PALETTE.crimsonCore -- 412
	elseif hiddenInBrush then -- 412
		posture = assistHintsEnabled and "草丛隐蔽 · 猎犬难察" or "草丛隐蔽" -- 414
		col = PALETTE.emerald -- 415
	elseif p.player.crouch then -- 415
		posture = assistHintsEnabled and "低姿伏行 · 匿迹于影" or "低姿伏行" -- 417
		col = PALETTE.emerald -- 418
	elseif p.hasBottle then -- 418
		posture = assistHintsEnabled and getActiveTarget():adaptHintSentence(inputMode == "kbm" and "手持陶瓶 · 按住 [F] 或左键瞄投" or "手持陶瓶 · 按住 [F] 瞄投", inputMode, gamepadLayout) or "手持陶瓶" -- 420
		col = PALETTE.amberCore -- 427
	end -- 427
	texts:put( -- 429
		"xs", -- 429
		posture, -- 429
		bx + 44, -- 429
		by + 12, -- 429
		toColor(col), -- 429
		0, -- 429
		0.5, -- 429
		"Left", -- 429
		0.6, -- 429
		alpha, -- 429
		0.08 -- 429
	) -- 429
end -- 382
function HudRenderer.prototype.drawChapterBadge(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, inputMode, safe, touchOverlayVisible, pointerUi, pointerInside, pauseAvoidUi, isPortraitBand) -- 432
	if pointerInside == nil then -- 432
		pointerInside = false -- 445
	end -- 445
	if pauseAvoidUi == nil then -- 445
		pauseAvoidUi = 0 -- 446
	end -- 446
	if isPortraitBand == nil then -- 446
		isPortraitBand = false -- 447
	end -- 447
	local theme = themeOf(p.room.key) -- 449
	if isPortraitBand then -- 449
		local rx = w - 20 - safe.right -- 452
		local cy = h - 62 - safe.top -- 453
		drawSilkVeil( -- 454
			uiDraw, -- 454
			uiArt, -- 454
			"hud_chap_veil", -- 454
			rx - 70, -- 454
			cy, -- 454
			176, -- 454
			26, -- 454
			PALETTE.inkWash, -- 454
			0.48 * alpha, -- 454
			-1 -- 454
		) -- 454
		texts:put( -- 455
			"xs", -- 455
			(theme.numeralZh .. " · ") .. theme.titleZh, -- 455
			rx, -- 455
			cy, -- 455
			toColor(PALETTE.textBright), -- 455
			1, -- 455
			0.5, -- 455
			"Right", -- 455
			1, -- 455
			alpha, -- 455
			0.08 -- 455
		) -- 455
		return -- 456
	end -- 456
	local rx = w - 32 - safe.right - pauseAvoidUi -- 458
	local cy = h - 44 - safe.top -- 459
	local pauseTip = inputMode == "gamepad" and "START 暂歇" or "Esc / 点击 暂歇" -- 460
	local box = self:getChapterPauseRect(w, h, safe, touchOverlayVisible) -- 461
	local hover = inputMode == "kbm" and not touchOverlayVisible and pointerInside and pointerUi ~= nil and box.width > 0 and box:containsPoint(pointerUi) -- 462
	drawSilkVeil( -- 465
		uiDraw, -- 465
		uiArt, -- 465
		"hud_chap_veil", -- 465
		rx - 82, -- 465
		cy, -- 465
		240, -- 465
		44, -- 465
		hover and PALETTE.inkWarm or PALETTE.inkWash, -- 465
		(hover and 0.72 or 0.44) * alpha, -- 465
		-1 -- 465
	) -- 465
	if hover then -- 465
		uiInkDraw:drawRect( -- 467
			box, -- 467
			Color(0, 0, 0, 0), -- 467
			0.9, -- 467
			toColor(PALETTE.amber, 175 * alpha) -- 467
		) -- 467
	end -- 467
	texts:put( -- 469
		"xs", -- 469
		(theme.numeralZh .. " · ") .. theme.titleZh, -- 469
		rx, -- 469
		touchOverlayVisible and cy or cy + 9, -- 469
		toColor(PALETTE.textBright), -- 469
		1, -- 469
		0.5, -- 469
		"Right", -- 469
		1.2, -- 469
		alpha, -- 469
		0.08 -- 469
	) -- 469
	if not touchOverlayVisible then -- 469
		texts:put( -- 471
			"xs", -- 471
			pauseTip, -- 471
			rx, -- 471
			cy - 11, -- 471
			toColor(hover and PALETTE.amberCore or PALETTE.textDim), -- 471
			1, -- 471
			0.5, -- 471
			"Right", -- 471
			1, -- 471
			(hover and 0.98 or 0.78) * alpha, -- 471
			0.08 -- 471
		) -- 471
	end -- 471
end -- 432
function HudRenderer.prototype.drawContextualObjective(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 475
	local touchMode = inputMode == "touch" -- 489
	local talentOffers = p:getStoryTalentOffers() -- 490
	if not self.roguelikeUiHandled and #talentOffers > 0 and not p.craftBench.active and not p.reloadOpen then -- 490
		local boxes = self:talentCardRects( -- 492
			w, -- 492
			h, -- 492
			#talentOffers, -- 492
			touchMode, -- 492
			safe.top -- 492
		) -- 492
		local cx = w * 0.5 -- 493
		local titleY = h - 54 - safe.top -- 494
		local talentHint = inputMode == "gamepad" and "护送本领三选一 · LB/RB 择项 · L3 确认或点选" or (touchMode and "护送本领三选一 · 轻触卡面习得" or "护送本领三选一 · 按 1 / 2 / 3 或点击习得") -- 495
		drawSilkVeil( -- 500
			uiDraw, -- 500
			uiArt, -- 500
			"hud_talent_head_veil", -- 500
			cx, -- 500
			titleY, -- 500
			410, -- 500
			26, -- 500
			PALETTE.inkWash, -- 500
			0.72 * alpha, -- 500
			-1 -- 500
		) -- 500
		drawHairline( -- 501
			uiInkDraw, -- 501
			uiArt, -- 501
			"hud_talent_head_line", -- 501
			cx, -- 501
			titleY + 13, -- 501
			330, -- 501
			PALETTE.amber, -- 501
			0.52 * alpha, -- 501
			true, -- 501
			2 -- 501
		) -- 501
		texts:put( -- 502
			"xs", -- 502
			talentHint, -- 502
			cx, -- 502
			titleY, -- 502
			toColor(PALETTE.amberCore), -- 502
			0.5, -- 502
			0.5, -- 502
			"Center", -- 502
			1.2, -- 502
			alpha, -- 502
			0.08 -- 502
		) -- 502
		local ti = 0 -- 504
		do -- 504
			ti = 0 -- 505
			while ti < #talentOffers do -- 505
				local box = boxes[ti + 1] -- 506
				local bx = box.x -- 507
				local by = box.y -- 508
				local bh = box.height -- 509
				local cy = by + bh * 0.5 -- 510
				local gpFocus = inputMode == "gamepad" and ti == self.talentSelected -- 511
				local borderCol = gpFocus and PALETTE.rouge or PALETTE.amber -- 512
				uiDraw:drawRect( -- 513
					box, -- 514
					toColor( -- 515
						gpFocus and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 515
						math.floor((gpFocus and 235 or 215) * alpha + 0.5) -- 515
					), -- 515
					gpFocus and 1.5 or 0.9, -- 516
					toColor( -- 517
						borderCol, -- 517
						math.floor((gpFocus and 235 or 185) * alpha + 0.5) -- 517
					) -- 517
				) -- 517
				if inputMode == "kbm" then -- 517
					drawSilkKeycap( -- 520
						uiInkDraw, -- 520
						texts, -- 520
						bx + 8, -- 520
						cy - 11, -- 520
						22, -- 520
						22, -- 520
						"" .. tostring(ti + 1), -- 520
						borderCol, -- 520
						alpha, -- 520
						true -- 520
					) -- 520
					texts:put( -- 521
						"xs", -- 521
						talentNames[talentOffers[ti + 1]], -- 521
						bx + 38, -- 521
						cy, -- 521
						toColor(PALETTE.textBright), -- 521
						0, -- 521
						0.5, -- 521
						"Left", -- 521
						0.6, -- 521
						alpha, -- 521
						0.08 -- 521
					) -- 521
				else -- 521
					drawBlossomDot( -- 523
						uiInkDraw, -- 523
						uiArt, -- 523
						"hud_talent_dot_" .. tostring(ti), -- 523
						bx + 18, -- 523
						cy, -- 523
						gpFocus and 12 or 8, -- 523
						borderCol, -- 523
						alpha, -- 523
						4 -- 523
					) -- 523
					texts:put( -- 524
						"xs", -- 524
						talentNames[talentOffers[ti + 1]], -- 524
						bx + 34, -- 524
						cy, -- 524
						toColor(PALETTE.textBright), -- 524
						0, -- 524
						0.5, -- 524
						"Left", -- 524
						0.6, -- 524
						alpha, -- 524
						0.08 -- 524
					) -- 524
				end -- 524
				ti = ti + 1 -- 505
			end -- 505
		end -- 505
	end -- 505
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and p.room.story ~= nil and p.room.story.gate ~= nil then -- 505
		local g = p.room.story.gate -- 534
		if p.phase == "gate-wait" or p.phase == "gate-hand" then -- 534
			local bw = 400 -- 536
			local cx = w * 0.5 -- 537
			local by = h - 64 - safe.top -- 538
			local tied = p.phase == "gate-hand" -- 539
			local ratio = tied and 1 or math.max( -- 540
				0, -- 540
				math.min( -- 540
					1, -- 540
					p.handTicks / math.max(1, p.handNeedTicks) -- 540
				) -- 540
			) -- 540
			local holdInteractKey = getActiveTarget():adaptWorldKeyTag("按住 E", inputMode, gamepadLayout) -- 541
			local reholdInteractKey = getActiveTarget():adaptWorldKeyTag("松开再按住 E", inputMode, gamepadLayout) -- 542
			local label = tied and "我们走吧。" or (p.handTicks > 0 and (("牵起小满 · " .. tostring(p.handTicks)) .. " / ") .. tostring(p.handNeedTicks) or (p.handArmed and holdInteractKey .. " · 把手伸给她" or reholdInteractKey .. " · 把手伸给她")) -- 543
			drawSilkVeil( -- 547
				uiDraw, -- 547
				uiArt, -- 547
				"hud_hand_veil", -- 547
				cx, -- 547
				by + 18, -- 547
				bw + 90, -- 547
				48, -- 547
				PALETTE.inkWash, -- 547
				0.76 * alpha, -- 547
				-1 -- 547
			) -- 547
			drawHairline( -- 548
				uiInkDraw, -- 548
				uiArt, -- 548
				"hud_hand_top", -- 548
				cx, -- 548
				by + 39, -- 548
				bw - 20, -- 548
				PALETTE.amber, -- 548
				0.55 * alpha, -- 548
				false, -- 548
				2 -- 548
			) -- 548
			texts:put( -- 549
				"xs", -- 549
				label, -- 549
				cx, -- 549
				by + 26, -- 549
				toColor(PALETTE.textBright), -- 549
				0.5, -- 549
				0.5, -- 549
				"Center", -- 549
				1.8, -- 549
				alpha, -- 549
				0.08 -- 549
			) -- 549
			local pbw = bw - 80 -- 551
			local pbx = cx - pbw * 0.5 -- 552
			local pby = by + 9 -- 553
			uiInkDraw:drawSegment( -- 554
				Vec2(pbx, pby), -- 554
				Vec2(pbx + pbw, pby), -- 554
				1.4, -- 554
				toColor(PALETTE.silkDim, 115 * alpha) -- 554
			) -- 554
			if ratio > 0.002 then -- 554
				uiInkDraw:drawSegment( -- 556
					Vec2(pbx, pby), -- 556
					Vec2(pbx + pbw * ratio, pby), -- 556
					2.8, -- 556
					toColor(PALETTE.amber, 230 * alpha) -- 556
				) -- 556
				uiInkDraw:drawSegment( -- 557
					Vec2(pbx, pby), -- 557
					Vec2(pbx + pbw * ratio, pby), -- 557
					1, -- 557
					toColor(PALETTE.amberCore, 165 * alpha) -- 557
				) -- 557
			end -- 557
			uiArt:tryPlace( -- 559
				"ink_enso_fine", -- 559
				"hand_knock_1", -- 559
				pbx + pbw * 0.62, -- 559
				pby, -- 559
				11, -- 559
				11, -- 559
				{ -- 559
					color = toColor(PALETTE.amber), -- 560
					opacity = (p.knocks >= 1 and 0.9 or 0.45) * alpha, -- 560
					layer = 3 -- 560
				} -- 560
			) -- 560
			uiArt:tryPlace( -- 562
				"ink_enso_fine", -- 562
				"hand_knock_2", -- 562
				pbx + pbw * 0.72, -- 562
				pby, -- 562
				11, -- 562
				11, -- 562
				{ -- 562
					color = toColor(PALETTE.amber), -- 563
					opacity = (p.knocks >= 2 and 0.9 or 0.45) * alpha, -- 563
					layer = 3 -- 563
				} -- 563
			) -- 563
		end -- 563
		if p.phase == "gate-hold" or p.phase == "gate-idle" then -- 563
			local bw = 400 -- 567
			local cx = w * 0.5 -- 568
			local by = h - 64 - safe.top -- 569
			local ratio = math.max( -- 570
				0, -- 570
				math.min( -- 570
					1, -- 570
					p.gateTick / math.max(1, g.holdTicks) -- 570
				) -- 570
			) -- 570
			local secLeft = math.max(0, (g.holdTicks - p.gateTick) / 60) -- 571
			local secStr = __TS__NumberToFixed(secLeft, 1) -- 572
			drawSilkVeil( -- 574
				uiDraw, -- 574
				uiArt, -- 574
				"hud_gate_veil", -- 574
				cx, -- 574
				by + 18, -- 574
				bw + 90, -- 574
				48, -- 574
				PALETTE.inkWash, -- 574
				0.76 * alpha, -- 574
				-1 -- 574
			) -- 574
			drawHairline( -- 575
				uiInkDraw, -- 575
				uiArt, -- 575
				"hud_gate_top", -- 575
				cx, -- 575
				by + 39, -- 575
				bw - 20, -- 575
				PALETTE.rougeSoft, -- 575
				0.55 * alpha, -- 575
				false, -- 575
				2 -- 575
			) -- 575
			local idleNeedConfirmLabel = assistHintsEnabled and getActiveTarget():adaptHintSentence( -- 577
				p:isNearGateWinchZone() and "绞盘待命 · 按 [E] 重新守门" or "回左侧绞盘 · 按 [E] 重新守门", -- 579
				inputMode, -- 580
				gamepadLayout -- 581
			) or (p:isNearGateWinchZone() and "绞盘待命" or "回左侧绞盘") -- 581
			local idleReadyLabel = p:isGatePartnerReady() and (p:isNearGateWinchZone() and (assistHintsEnabled and getActiveTarget():adaptHintSentence("小满已就位 · 走入中道或按 [E] 启守", inputMode, gamepadLayout) or "小满已就位 · 绞盘启守") or "小满已就位 · 速回左侧绞盘") or "待小满就位 · 守在左侧绞盘" -- 584
			local label = p.phase == "gate-idle" and (p.gateNeedConfirm and idleNeedConfirmLabel or idleReadyLabel) or ("城门死守 · 余 " .. secStr) .. " 秒" -- 591
			texts:put( -- 594
				"xs", -- 594
				label, -- 594
				cx, -- 594
				by + 26, -- 594
				toColor(PALETTE.textBright), -- 594
				0.5, -- 594
				0.5, -- 594
				"Center", -- 594
				1.8, -- 594
				alpha, -- 594
				0.08 -- 594
			) -- 594
			local pbw = bw - 80 -- 596
			local pbx = cx - pbw * 0.5 -- 597
			local pby = by + 9 -- 598
			uiInkDraw:drawSegment( -- 599
				Vec2(pbx, pby), -- 599
				Vec2(pbx + pbw, pby), -- 599
				1.4, -- 599
				toColor(PALETTE.silkDim, 115 * alpha) -- 599
			) -- 599
			if ratio > 0.002 then -- 599
				uiInkDraw:drawSegment( -- 601
					Vec2(pbx, pby), -- 601
					Vec2(pbx + pbw * ratio, pby), -- 601
					2.8, -- 601
					toColor(PALETTE.rouge, 230 * alpha) -- 601
				) -- 601
				uiInkDraw:drawSegment( -- 602
					Vec2(pbx, pby), -- 602
					Vec2(pbx + pbw * ratio, pby), -- 602
					1, -- 602
					toColor(PALETTE.crimsonCore, 165 * alpha) -- 602
				) -- 602
			end -- 602
			local waves = {0, 540 / 2700, 900 / 2700, 1500 / 2700} -- 604
			local k = 0 -- 605
			do -- 605
				k = 0 -- 606
				while k < #waves do -- 606
					local wx = pbx + pbw * waves[k + 1] -- 607
					local passed = p.gateSpawned > k -- 608
					if passed then -- 608
						drawBlossomDot( -- 610
							uiInkDraw, -- 610
							uiArt, -- 610
							"gate_wave_" .. tostring(k), -- 610
							wx, -- 610
							pby, -- 610
							10, -- 610
							PALETTE.moonPale, -- 610
							0.92 * alpha, -- 610
							3 -- 610
						) -- 610
					else -- 610
						uiArt:tryPlace( -- 612
							"ink_enso_fine", -- 612
							"gate_wave_" .. tostring(k), -- 612
							wx, -- 612
							pby, -- 612
							11, -- 612
							11, -- 612
							{ -- 612
								color = toColor(PALETTE.rouge), -- 613
								opacity = 0.84 * alpha, -- 613
								layer = 3 -- 613
							} -- 613
						) -- 613
					end -- 613
					k = k + 1 -- 606
				end -- 606
			end -- 606
		end -- 606
		return -- 618
	end -- 618
end -- 475
function HudRenderer.prototype.drawWorldPrompts(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, prompts, cam, alpha, uiScale, safe, clickMode, inputMode, pointerUi, pointerInside) -- 623
	if clickMode == nil then -- 623
		clickMode = "none" -- 634
	end -- 634
	if inputMode == nil then -- 634
		inputMode = "kbm" -- 635
	end -- 635
	if pointerInside == nil then -- 635
		pointerInside = false -- 637
	end -- 637
	local bob = math.sin(self.time * 3.4) * 2.8 -- 639
	local viewW = cam.viewW / uiScale -- 640
	local viewH = cam.viewH / uiScale -- 641
	local i = 0 -- 642
	do -- 642
		i = 0 -- 643
		while i < #prompts do -- 643
			local pr = prompts[i + 1] -- 644
			local keyW = math.max( -- 645
				24, -- 645
				visualTextWidth(pr.keyTag, 15) + 16 -- 645
			) -- 645
			local labelW = visualTextWidth(pr.label, 15) -- 646
			local pillW = keyW + labelW + 24 -- 647
			local padX = math.max(115, pillW * 0.5 + 24) -- 648
			local point = cam:worldToScreen(pr.x, pr.y) -- 649
			local sx = math.max( -- 650
				padX + safe.left, -- 650
				math.min(viewW - padX - safe.right, point.x / uiScale) -- 650
			) -- 650
			local sy = math.max( -- 651
				96 + safe.bottom, -- 651
				math.min(viewH - 110 - safe.top, point.y / uiScale + bob) -- 651
			) -- 651
			if i == 0 then -- 651
				self.activeWorldPromptUiPos = {x = sx, y = sy} -- 653
			end -- 653
			local px = sx - pillW * 0.5 -- 656
			local py = sy - 12 -- 657
			local pillRect = Rect(px - 10, py - 5, pillW + 20, 34) -- 658
			local hover = i == 0 and clickMode ~= "none" and inputMode == "kbm" and pointerInside and pointerUi ~= nil and pillRect:containsPoint(pointerUi) -- 659
			if i == 0 and clickMode ~= "none" then -- 659
				self.lastInteractPromptRect = pillRect -- 662
				self.lastInteractPromptMode = clickMode -- 663
			end -- 663
			local accent = hover and PALETTE.amberCore or (pr.urgent and PALETTE.rouge or PALETTE.silkLine) -- 665
			uiInkDraw:drawSegment( -- 667
				Vec2(sx, sy - 14), -- 667
				Vec2(sx, sy - 27), -- 667
				0.8, -- 667
				toColor(accent, 135 * alpha) -- 667
			) -- 667
			drawBlossomDot( -- 668
				uiInkDraw, -- 668
				uiArt, -- 668
				"wp_anchor_" .. tostring(i), -- 668
				sx, -- 668
				sy - 28, -- 668
				7, -- 668
				accent, -- 668
				0.85 * alpha, -- 668
				3 -- 668
			) -- 668
			drawSilkVeil( -- 670
				uiDraw, -- 670
				uiArt, -- 670
				"wp_bg_" .. tostring(i), -- 670
				sx, -- 670
				py + 12, -- 670
				pillW + 40, -- 670
				32, -- 670
				hover and PALETTE.inkWarm or PALETTE.inkWash, -- 670
				(hover and 0.9 or 0.78) * alpha, -- 670
				0 -- 670
			) -- 670
			if hover then -- 670
				uiInkDraw:drawRect( -- 672
					pillRect, -- 672
					Color(0, 0, 0, 0), -- 672
					1, -- 672
					toColor(PALETTE.amberCore, 210 * alpha) -- 672
				) -- 672
			end -- 672
			drawHairline( -- 674
				uiInkDraw, -- 674
				uiArt, -- 674
				"wp_line_" .. tostring(i), -- 674
				sx, -- 674
				py + 24, -- 674
				pillW + 4, -- 674
				accent, -- 674
				(hover and 0.78 or 0.45) * alpha, -- 674
				false, -- 674
				2 -- 674
			) -- 674
			drawSilkKeycap( -- 675
				uiInkDraw, -- 675
				texts, -- 675
				px + 2, -- 675
				py + 2, -- 675
				keyW, -- 675
				20, -- 675
				pr.keyTag, -- 675
				accent, -- 675
				alpha, -- 675
				pr.urgent or hover -- 675
			) -- 675
			texts:put( -- 676
				"xs", -- 676
				pr.label, -- 676
				px + keyW + 12, -- 676
				py + 12, -- 676
				toColor(hover and PALETTE.amberCore or PALETTE.textBright), -- 676
				0, -- 676
				0.5, -- 676
				"Left", -- 676
				0.8, -- 676
				alpha, -- 676
				0.08 -- 676
			) -- 676
			local isHoldPrompt = i == 0 and clickMode == "hold" or pr.progress ~= nil and pr.progress > 0.005 -- 679
			if isHoldPrompt then -- 679
				local barW = pillW + 8 -- 681
				local barH = 4 -- 682
				local barX = sx - barW * 0.5 -- 683
				local barY = py - 5 -- 684
				local prog = math.max( -- 685
					0, -- 685
					math.min(1, pr.progress or 0) -- 685
				) -- 685
				uiDraw:drawRect( -- 686
					Rect(barX, barY, barW, barH), -- 686
					Color( -- 686
						14, -- 686
						18, -- 686
						26, -- 686
						math.floor(215 * alpha + 0.5) -- 686
					), -- 686
					0.7, -- 686
					toColor(PALETTE.amber, 145 * alpha) -- 686
				) -- 686
				if prog > 0.005 then -- 686
					local fillW = math.max(4, barW * prog) -- 688
					uiDraw:drawRect( -- 689
						Rect(barX, barY, fillW, barH), -- 689
						toColor(PALETTE.amberCore, 245 * alpha) -- 689
					) -- 689
					fillRadialGlow( -- 690
						uiGlow, -- 691
						barX + fillW, -- 692
						barY + barH * 0.5, -- 693
						18, -- 694
						8, -- 695
						toColor(PALETTE.amberCore, 135 * alpha), -- 696
						Color(PALETTE.amberCore.r, PALETTE.amberCore.g, PALETTE.amberCore.b, 0), -- 697
						10 -- 698
					) -- 698
				end -- 698
			end -- 698
			i = i + 1 -- 643
		end -- 643
	end -- 643
end -- 623
function HudRenderer.prototype.drawReticle(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, uiScale, touchMode) -- 705
	local mx = p.aimX / uiScale -- 715
	local my = p.aimY / uiScale -- 716
	if mx <= 0 and my <= 0 then -- 716
		return -- 718
	end -- 718
	if p.childMode then -- 718
		local aiming = p.room.key == "village" and p.hasBottle -- 722
		if touchMode and (not aiming or p.aimHold <= 0) then -- 722
			return -- 724
		end -- 724
		local col = aiming and PALETTE.amberCore or PALETTE.silkDim -- 726
		uiInkDraw:drawDot( -- 727
			Vec2(mx, my), -- 727
			aiming and 2 or 1.6, -- 727
			toColor(col, aiming and 215 or 120) -- 727
		) -- 727
		if aiming then -- 727
			local sz = p.aimHold > 0 and 32 or 24 -- 729
			uiArt:tryPlace( -- 730
				"ink_enso_fine", -- 730
				"reticle_child", -- 730
				mx, -- 730
				my, -- 730
				sz, -- 730
				sz, -- 730
				{ -- 730
					color = toColor(PALETTE.amberCore), -- 731
					opacity = 0.82, -- 731
					angle = self.time * 24, -- 731
					layer = 5 -- 731
				} -- 731
			) -- 731
		end -- 731
		return -- 734
	end -- 734
	local wAim = cam:screenToWorld(p.aimX, p.aimY) -- 737
	local onEnemy = false -- 738
	local i = 0 -- 739
	do -- 739
		i = 0 -- 740
		while i < #p.enemies do -- 740
			local e = p.enemies[i + 1] -- 741
			local ey = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 742
			if e.alive and math.abs(wAim.x - e.x) <= e.w * 0.85 and wAim.y >= ey - 6 and wAim.y <= ey + e.h + 6 then -- 742
				onEnemy = true -- 744
			end -- 744
			i = i + 1 -- 740
		end -- 740
	end -- 740
	local col = onEnemy and PALETTE.rouge or PALETTE.textBright -- 748
	local gap = (onEnemy and 5.5 or 7) + vfx.crosshairKick * 0.72 -- 749
	local arm = onEnemy and 8.5 or 9.5 -- 750
	local bg = Color(10, 12, 18, 160) -- 751
	uiInkDraw:drawSegment( -- 753
		Vec2(mx - gap - arm, my), -- 753
		Vec2(mx - gap, my), -- 753
		2.1, -- 753
		bg -- 753
	) -- 753
	uiInkDraw:drawSegment( -- 754
		Vec2(mx + gap, my), -- 754
		Vec2(mx + gap + arm, my), -- 754
		2.1, -- 754
		bg -- 754
	) -- 754
	uiInkDraw:drawSegment( -- 755
		Vec2(mx, my - gap - arm), -- 755
		Vec2(mx, my - gap), -- 755
		2.1, -- 755
		bg -- 755
	) -- 755
	uiInkDraw:drawSegment( -- 756
		Vec2(mx, my + gap), -- 756
		Vec2(mx, my + gap + arm), -- 756
		2.1, -- 756
		bg -- 756
	) -- 756
	uiInkDraw:drawSegment( -- 758
		Vec2(mx - gap - arm, my), -- 758
		Vec2(mx - gap, my), -- 758
		1.1, -- 758
		toColor(col, 230) -- 758
	) -- 758
	uiInkDraw:drawSegment( -- 759
		Vec2(mx + gap, my), -- 759
		Vec2(mx + gap + arm, my), -- 759
		1.1, -- 759
		toColor(col, 230) -- 759
	) -- 759
	uiInkDraw:drawSegment( -- 760
		Vec2(mx, my - gap - arm), -- 760
		Vec2(mx, my - gap), -- 760
		1.1, -- 760
		toColor(col, 230) -- 760
	) -- 760
	uiInkDraw:drawSegment( -- 761
		Vec2(mx, my + gap), -- 761
		Vec2(mx, my + gap + arm), -- 761
		1.1, -- 761
		toColor(col, 230) -- 761
	) -- 761
	uiInkDraw:drawDot( -- 762
		Vec2(mx, my), -- 762
		1.8, -- 762
		toColor(onEnemy and PALETTE.crimsonCore or PALETTE.textBright, 240) -- 762
	) -- 762
	if onEnemy then -- 762
		local sz = 30 + math.sin(self.time * 11) * 1.8 -- 765
		uiArt:tryPlace( -- 766
			"ink_enso_fine", -- 766
			"reticle_lock", -- 766
			mx, -- 766
			my, -- 766
			sz, -- 766
			sz, -- 766
			{ -- 766
				color = toColor(PALETTE.rouge), -- 767
				opacity = 0.88, -- 767
				angle = self.time * 38, -- 767
				layer = 5 -- 767
			} -- 767
		) -- 767
		fillRadialGlow( -- 769
			uiGlow, -- 769
			mx, -- 769
			my, -- 769
			16, -- 769
			16, -- 769
			toColor(PALETTE.rouge, 30), -- 769
			Color(182, 58, 56, 0), -- 769
			10 -- 769
		) -- 769
	end -- 769
end -- 705
return ____exports -- 705