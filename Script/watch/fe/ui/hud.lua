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
local ____escort = require("Script.watch.escort") -- 11
local FEAR_MAX = ____escort.FEAR_MAX -- 11
local ____platform = require("Script.watch.platform") -- 13
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS -- 13
local ____target = require("Script.watch.target") -- 14
local getActiveTarget = ____target.getActiveTarget -- 14
local ____adapter = require("Script.watch.fe.adapter") -- 15
local deriveWorldPrompt = ____adapter.deriveWorldPrompt -- 15
local ____theme = require("Script.watch.fe.theme") -- 20
local PALETTE = ____theme.PALETTE -- 21
local drawBlossomDot = ____theme.drawBlossomDot -- 22
local drawHairline = ____theme.drawHairline -- 23
local drawSilkKeycap = ____theme.drawSilkKeycap -- 24
local drawSilkVeil = ____theme.drawSilkVeil -- 25
local fillRadialGlow = ____theme.fillRadialGlow -- 26
local themeOf = ____theme.themeOf -- 27
local toColor = ____theme.toColor -- 28
local visualTextWidth = ____theme.visualTextWidth -- 29
____exports.HudRenderer = __TS__Class() -- 32
local HudRenderer = ____exports.HudRenderer -- 32
HudRenderer.name = "HudRenderer" -- 32
function HudRenderer.prototype.____constructor(self) -- 32
	self.ghostHp = 3 -- 34
	self.time = 0 -- 35
	self.talentSelected = 0 -- 37
	self.roguelikeUiHandled = false -- 39
	self.lastInteractPromptMode = "none" -- 44
	self.activeWorldPrompt = false -- 45
end -- 32
function HudRenderer.prototype.reset(self, p) -- 48
	self.ghostHp = p ~= nil and p.hp or 3 -- 49
	self.talentSelected = 0 -- 50
	self.lastInteractPromptRect = nil -- 51
	self.lastInteractPromptMode = "none" -- 52
	self.activeWorldPrompt = false -- 53
	self.activeWorldPromptUiPos = nil -- 54
end -- 48
function HudRenderer.prototype.hasActiveWorldPrompt(self) -- 57
	return self.activeWorldPrompt -- 58
end -- 57
function HudRenderer.prototype.getActiveWorldPromptUiPos(self) -- 61
	return self.activeWorldPromptUiPos -- 62
end -- 61
function HudRenderer.prototype.getChapterPauseRect(self, w, h, safe, touchOverlayVisible) -- 66
	if safe == nil then -- 66
		safe = ZERO_SAFE_INSETS -- 66
	end -- 66
	if touchOverlayVisible == nil then -- 66
		touchOverlayVisible = false -- 66
	end -- 66
	if touchOverlayVisible then -- 66
		return Rect(0, 0, 0, 0) -- 68
	end -- 68
	local rx = w - 32 - safe.right -- 70
	local cy = h - 44 - safe.top -- 71
	return Rect(rx - 202, cy - 22, 210, 44) -- 72
end -- 66
function HudRenderer.prototype.getInteractPromptHit(self) -- 75
	if self.lastInteractPromptRect == nil or self.lastInteractPromptMode == "none" then -- 75
		return nil -- 77
	end -- 77
	return {rect = self.lastInteractPromptRect, mode = self.lastInteractPromptMode} -- 79
end -- 75
function HudRenderer.prototype.update(self, dt, p) -- 82
	self.time = self.time + dt -- 83
	if self.ghostHp > p.hp then -- 83
		self.ghostHp = math.max(p.hp, self.ghostHp - dt * 1.45) -- 85
	else -- 85
		self.ghostHp = p.hp -- 87
	end -- 87
end -- 82
function HudRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, p, cam, vfx, letterboxFrac, uiScale, assistHintsEnabled, suppressReticle, inputMode, gamepadLayout, safe, retryHoldProgress, touchOverlayVisible, pointerUi, pointerInside, touchPauseAvoidUi, screenHud, skipWorldOverlays, overrideW, overrideH) -- 91
	if assistHintsEnabled == nil then -- 91
		assistHintsEnabled = true -- 102
	end -- 102
	if suppressReticle == nil then -- 102
		suppressReticle = false -- 103
	end -- 103
	if inputMode == nil then -- 103
		inputMode = "kbm" -- 104
	end -- 104
	if gamepadLayout == nil then -- 104
		gamepadLayout = "xbox" -- 105
	end -- 105
	if safe == nil then -- 105
		safe = ZERO_SAFE_INSETS -- 106
	end -- 106
	if retryHoldProgress == nil then -- 106
		retryHoldProgress = 0 -- 107
	end -- 107
	if touchOverlayVisible == nil then -- 107
		touchOverlayVisible = false -- 108
	end -- 108
	if pointerInside == nil then -- 108
		pointerInside = false -- 110
	end -- 110
	if screenHud == nil then -- 110
		screenHud = true -- 113
	end -- 113
	if skipWorldOverlays == nil then -- 113
		skipWorldOverlays = false -- 115
	end -- 115
	if overrideW == nil then -- 115
		overrideW = 0 -- 117
	end -- 117
	if overrideH == nil then -- 117
		overrideH = 0 -- 118
	end -- 118
	local w = overrideW > 0 and overrideW or cam.viewW / uiScale -- 120
	local h = overrideH > 0 and overrideH or cam.viewH / uiScale -- 121
	local isPortraitBand = overrideW > 0 -- 122
	local hudAlpha = math.max(0, 1 - letterboxFrac * 1.15) -- 123
	if not skipWorldOverlays then -- 123
		self.lastInteractPromptRect = nil -- 125
		self.lastInteractPromptMode = "none" -- 126
		self.activeWorldPrompt = false -- 127
		self.activeWorldPromptUiPos = nil -- 128
	end -- 128
	if screenHud and hudAlpha > 0.05 then -- 128
		if p.childMode then -- 128
			self:drawChildStatus( -- 133
				uiDraw, -- 133
				uiInkDraw, -- 133
				uiArt, -- 133
				texts, -- 133
				p, -- 133
				h, -- 133
				hudAlpha, -- 133
				assistHintsEnabled, -- 133
				inputMode, -- 133
				gamepadLayout, -- 133
				safe -- 133
			) -- 133
		else -- 133
			self:drawSoldierStatus( -- 135
				uiDraw, -- 135
				uiInkDraw, -- 135
				uiArt, -- 135
				texts, -- 135
				p, -- 135
				h, -- 135
				hudAlpha, -- 135
				assistHintsEnabled, -- 135
				inputMode, -- 135
				gamepadLayout, -- 135
				safe -- 135
			) -- 135
		end -- 135
		local effectivePauseAvoid = touchOverlayVisible and not isPortraitBand and (touchPauseAvoidUi ~= nil and touchPauseAvoidUi or 208) or 0 -- 138
		self:drawChapterBadge( -- 141
			uiDraw, -- 141
			uiInkDraw, -- 141
			uiArt, -- 141
			texts, -- 141
			p, -- 141
			w, -- 141
			h, -- 141
			hudAlpha, -- 141
			inputMode, -- 141
			safe, -- 141
			touchOverlayVisible, -- 141
			pointerUi, -- 141
			pointerInside, -- 141
			effectivePauseAvoid, -- 141
			isPortraitBand -- 141
		) -- 141
		self:drawContextualObjective( -- 142
			uiDraw, -- 142
			uiInkDraw, -- 142
			uiArt, -- 142
			texts, -- 142
			p, -- 142
			w, -- 142
			h, -- 142
			hudAlpha, -- 142
			assistHintsEnabled, -- 142
			inputMode, -- 142
			gamepadLayout, -- 142
			safe -- 142
		) -- 142
	end -- 142
	if not skipWorldOverlays and hudAlpha > 0.05 then -- 142
		if assistHintsEnabled then -- 142
			local prompt = deriveWorldPrompt(p) -- 147
			if prompt ~= nil then -- 147
				self.activeWorldPrompt = true -- 149
				local clickMode = prompt.keyTag == "E" and "tap" or ((prompt.keyTag == "按住 E" or prompt.keyTag == "松开再按住 E") and "hold" or "none") -- 150
				local adapted = { -- 153
					x = prompt.x, -- 154
					y = prompt.y, -- 155
					depth = prompt.depth, -- 156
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
			local dp = cam:worldToScreen(vfx.deflectX, vfx.deflectY, vfx.deflectDepth) -- 167
			local dx = dp.x / uiScale -- 168
			local dy = dp.y / uiScale + 34 + (1 - vfx.deflectFlash) * 16 -- 169
			texts:put( -- 170
				"sm", -- 170
				"掩体挡下", -- 170
				dx, -- 170
				dy, -- 170
				toColor(PALETTE.textBright), -- 170
				0.5, -- 170
				0.5, -- 170
				"Center", -- 170
				2, -- 170
				vfx.deflectFlash, -- 170
				0.1 -- 170
			) -- 170
		end -- 170
		if vfx.grazeFlash > 0.2 then -- 170
			local gp = cam:worldToScreen(p.player.x, p.player.y + p.player.h + 18, p.player.depth) -- 173
			texts:put( -- 174
				"sm", -- 174
				"身法避弹", -- 174
				gp.x / uiScale, -- 174
				gp.y / uiScale + (1 - vfx.grazeFlash) * 18, -- 174
				toColor(PALETTE.cyanCore), -- 174
				0.5, -- 174
				0.5, -- 174
				"Center", -- 174
				1.8, -- 174
				vfx.grazeFlash, -- 174
				0.1 -- 174
			) -- 174
		end -- 174
	end -- 174
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 179
	local inPrologueIntro = (p.room.key == "prologue" or p.room.key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 180
	local canRetryNow = not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive and not p:isStoryDialogActive() -- 182
	if screenHud and retryHoldProgress > 0.02 and canRetryNow then -- 182
		local cx = w * 0.5 -- 184
		local cy = h - 32 - safe.top -- 185
		local bw = 240 -- 186
		local isMaleRoguelike = p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() -- 187
		local holdKey = inputMode == "gamepad" and "BACK" or "R" -- 188
		local holdLabel = isMaleRoguelike and ("长按 " .. holdKey) .. " 重开本轮护送" or ("长按 " .. holdKey) .. " 重试检查点" -- 189
		drawSilkVeil( -- 190
			uiDraw, -- 190
			uiArt, -- 190
			"hud_retry_hold_veil", -- 190
			cx, -- 190
			cy, -- 190
			bw + 60, -- 190
			34, -- 190
			PALETTE.inkWarm, -- 190
			0.84, -- 190
			2 -- 190
		) -- 190
		texts:put( -- 191
			"xs", -- 191
			holdLabel, -- 191
			cx, -- 191
			cy + 7, -- 191
			toColor(PALETTE.amberCore), -- 191
			0.5, -- 191
			0.5, -- 191
			"Center", -- 191
			1, -- 191
			0.96, -- 191
			0.08 -- 191
		) -- 191
		local x0 = cx - bw * 0.44 -- 192
		local x1 = cx + bw * 0.44 -- 193
		uiInkDraw:drawSegment( -- 194
			Vec2(x0, cy - 8), -- 194
			Vec2(x1, cy - 8), -- 194
			1.4, -- 194
			toColor(PALETTE.silkDim, 120) -- 194
		) -- 194
		uiInkDraw:drawSegment( -- 195
			Vec2(x0, cy - 8), -- 195
			Vec2( -- 195
				x0 + (x1 - x0) * math.min(1, retryHoldProgress), -- 195
				cy - 8 -- 195
			), -- 195
			2.8, -- 195
			toColor(PALETTE.rouge, 235) -- 195
		) -- 195
	end -- 195
	if not skipWorldOverlays and not suppressReticle then -- 195
		self:drawReticleOverlay( -- 199
			uiInkDraw, -- 199
			uiArt, -- 199
			uiGlow, -- 199
			p, -- 199
			cam, -- 199
			vfx, -- 199
			letterboxFrac, -- 199
			uiScale, -- 199
			inputMode == "touch" -- 199
		) -- 199
	end -- 199
end -- 91
function HudRenderer.prototype.talentCardRects(self, w, h, count, touchMode, safeTop) -- 204
	if touchMode == nil then -- 204
		touchMode = false -- 204
	end -- 204
	if safeTop == nil then -- 204
		safeTop = 0 -- 204
	end -- 204
	if self.talentRectProvider ~= nil then -- 204
		return self:talentRectProvider( -- 206
			w, -- 206
			h, -- 206
			count, -- 206
			touchMode, -- 206
			safeTop -- 206
		) -- 206
	end -- 206
	local out = {} -- 208
	if count <= 0 then -- 208
		return out -- 210
	end -- 210
	local cardW = touchMode and 212 or 204 -- 212
	local cardH = touchMode and 50 or 38 -- 213
	local gap = 14 -- 214
	local totalW = count * cardW + (count - 1) * gap -- 215
	local startX = (w - totalW) * 0.5 -- 216
	local y = h - (touchMode and 132 or 120) - safeTop -- 217
	local i = 0 -- 218
	do -- 218
		i = 0 -- 219
		while i < count do -- 219
			out[#out + 1] = Rect(startX + i * (cardW + gap), y, cardW, cardH) -- 220
			i = i + 1 -- 219
		end -- 219
	end -- 219
	return out -- 222
end -- 204
function HudRenderer.prototype.drawReticleOverlay(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, letterboxFrac, uiScale, touchMode) -- 226
	if touchMode == nil then -- 226
		touchMode = false -- 235
	end -- 235
	if not p.paused and letterboxFrac < 0.5 and not p.gripping and p.escort.state ~= "calming" and not p.gateNeedConfirm and p.phase ~= "prologue-give" then -- 235
		self:drawReticle( -- 239
			uiInkDraw, -- 239
			uiArt, -- 239
			uiGlow, -- 239
			p, -- 239
			cam, -- 239
			vfx, -- 239
			uiScale, -- 239
			touchMode -- 239
		) -- 239
	end -- 239
end -- 226
function HudRenderer.prototype.drawSoldierStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 243
	local bx = 28 + safe.left -- 256
	local by = h - 72 - safe.top -- 257
	local lowHp = p.hp <= 1 -- 258
	local segCount = math.max(1, p.maxHp) -- 260
	local segW = segCount >= 5 and 42 or 54 -- 261
	local segH = 9 -- 262
	local gap = segCount >= 5 and 6 or 8 -- 263
	local veilW = math.max(340, 124 + segCount * (segW + gap)) -- 264
	drawSilkVeil( -- 265
		uiDraw, -- 265
		uiArt, -- 265
		"hud_soldier_veil", -- 265
		bx + veilW * 0.44, -- 265
		by + 24, -- 265
		veilW, -- 265
		56, -- 265
		PALETTE.inkWash, -- 265
		0.62 * alpha, -- 265
		-1 -- 265
	) -- 265
	texts:put( -- 266
		"md", -- 266
		"戍", -- 266
		bx + 16, -- 266
		by + 25, -- 266
		toColor(lowHp and PALETTE.rouge or PALETTE.cyanCore), -- 266
		0.5, -- 266
		0.5, -- 266
		"Center", -- 266
		0, -- 266
		alpha, -- 266
		0.1 -- 266
	) -- 266
	uiInkDraw:drawSegment( -- 267
		Vec2(bx + 32, by + 9), -- 267
		Vec2(bx + 32, by + 40), -- 267
		0.8, -- 267
		toColor(PALETTE.silkDim, 130 * alpha) -- 267
	) -- 267
	texts:put( -- 268
		"xs", -- 268
		"周戍 · 体力", -- 268
		bx + 44, -- 268
		by + 36, -- 268
		toColor(PALETTE.textMid), -- 268
		0, -- 268
		0.5, -- 268
		"Left", -- 268
		1.4, -- 268
		alpha, -- 268
		0.08 -- 268
	) -- 268
	local barX = bx + 44 -- 270
	local barY = by + 16 -- 271
	local i = 0 -- 273
	do -- 273
		i = 0 -- 274
		while i < segCount do -- 274
			local sx = barX + i * (segW + gap) -- 275
			local scx = sx + segW * 0.5 -- 276
			if not uiArt:tryPlace( -- 276
				"ink_bamboo_slot", -- 277
				"hp_slot_" .. tostring(i), -- 277
				scx, -- 277
				barY, -- 277
				segW, -- 277
				segH, -- 277
				{ -- 277
					color = toColor(PALETTE.silkDim), -- 278
					opacity = 0.72 * alpha, -- 278
					layer = 1 -- 278
				} -- 278
			) then -- 278
				uiInkDraw:drawRect( -- 280
					Rect(sx, barY - 3, segW, 6), -- 280
					Color(0, 0, 0, 0), -- 280
					0.8, -- 280
					toColor(PALETTE.silkDim, 145 * alpha) -- 280
				) -- 280
			end -- 280
			if self.ghostHp > i and self.ghostHp > p.hp then -- 280
				local frac = math.min(1, self.ghostHp - i) -- 283
				uiInkDraw:drawRect( -- 284
					Rect(sx + 3, barY - 2, (segW - 6) * frac, 4), -- 284
					toColor(PALETTE.crimsonCore, 150 * alpha) -- 284
				) -- 284
			end -- 284
			if p.hp > i then -- 284
				local pulse = lowHp and 0.72 + 0.28 * math.sin(self.time * 7) or 1 -- 287
				local fillCol = lowHp and PALETTE.rouge or PALETTE.moonPale -- 288
				if not uiArt:tryPlace( -- 288
					"ink_bamboo_slip", -- 289
					"hp_fill_" .. tostring(i), -- 289
					scx, -- 289
					barY, -- 289
					segW, -- 289
					segH, -- 289
					{ -- 289
						color = toColor(fillCol), -- 290
						opacity = 0.94 * alpha * pulse, -- 290
						layer = 2 -- 290
					} -- 290
				) then -- 290
					uiInkDraw:drawRect( -- 292
						Rect(sx + 2, barY - 2.5, segW - 4, 5), -- 292
						toColor(fillCol, 230 * alpha * pulse) -- 292
					) -- 292
				end -- 292
			end -- 292
			i = i + 1 -- 274
		end -- 274
	end -- 274
	if p.room.key == "city_night" and segCount >= 4 then -- 274
		local threshIdx = math.ceil(segCount * 0.8) -- 299
		local markX = barX + threshIdx * (segW + gap) - gap * 0.5 -- 300
		local safeNow = p.hp >= threshIdx -- 301
		local markCol = safeNow and PALETTE.amberCore or PALETTE.rouge -- 302
		local markPulse = safeNow and 0.85 or 0.65 + 0.35 * math.sin(self.time * 8) -- 303
		uiInkDraw:drawSegment( -- 304
			Vec2(markX, barY - 8), -- 304
			Vec2(markX, barY + 8), -- 304
			1.8, -- 304
			toColor(markCol, 235 * alpha * markPulse) -- 304
		) -- 304
		texts:put( -- 305
			"xs", -- 305
			safeNow and "80% 同行线" or "重伤将独行", -- 305
			markX, -- 305
			barY - 14, -- 305
			toColor(markCol), -- 305
			0.5, -- 305
			0.5, -- 305
			"Center", -- 305
			0.4, -- 305
			0.88 * alpha * markPulse, -- 305
			0.06 -- 305
		) -- 305
	end -- 305
	local covX = barX + segCount * (segW + gap) + 6 -- 308
	local hasAliveEnemy = false -- 309
	do -- 309
		i = 0 -- 310
		while i < #p.enemies do -- 310
			if p.enemies[i + 1].alive then -- 310
				hasAliveEnemy = true -- 312
				break -- 313
			end -- 313
			i = i + 1 -- 310
		end -- 310
	end -- 310
	if p.coverHug then -- 310
		if hasAliveEnemy and not p.coverBlocking then -- 310
			uiInkDraw:drawRect( -- 318
				Rect(covX, barY - 9, 72, 18), -- 318
				toColor(PALETTE.inkWarm, 185 * alpha), -- 318
				0.8, -- 318
				toColor(PALETTE.amber, 200 * alpha) -- 318
			) -- 318
			texts:put( -- 319
				"xs", -- 319
				"背向掩体", -- 319
				covX + 36, -- 319
				barY, -- 319
				toColor(PALETTE.amberCore), -- 319
				0.5, -- 319
				0.5, -- 319
				"Center", -- 319
				0.6, -- 319
				alpha, -- 319
				0 -- 319
			) -- 319
		else -- 319
			uiInkDraw:drawRect( -- 321
				Rect(covX, barY - 9, 54, 18), -- 321
				toColor(PALETTE.cyanDim, 165 * alpha), -- 321
				0.8, -- 321
				toColor(PALETTE.cyanCore, 180 * alpha) -- 321
			) -- 321
			texts:put( -- 322
				"xs", -- 322
				"掩体中", -- 322
				covX + 27, -- 322
				barY, -- 322
				toColor(PALETTE.textBright), -- 322
				0.5, -- 322
				0.5, -- 322
				"Center", -- 322
				0.6, -- 322
				alpha, -- 322
				0 -- 322
			) -- 322
		end -- 322
	elseif assistHintsEnabled and p.coverNear then -- 322
		uiInkDraw:drawRect( -- 325
			Rect(covX, barY - 9, 54, 18), -- 325
			Color( -- 325
				14, -- 325
				17, -- 325
				25, -- 325
				math.floor(150 * alpha + 0.5) -- 325
			), -- 325
			0.8, -- 325
			toColor(PALETTE.silkLine, 165 * alpha) -- 325
		) -- 325
		texts:put( -- 326
			"xs", -- 326
			"可贴靠", -- 326
			covX + 27, -- 326
			barY, -- 326
			toColor(PALETTE.textMid), -- 326
			0.5, -- 326
			0.5, -- 326
			"Center", -- 326
			0.6, -- 326
			alpha, -- 326
			0.08 -- 326
		) -- 326
	end -- 326
	local ____p_isCampaign_5 = p.isCampaign -- 329
	if ____p_isCampaign_5 then -- 329
		local ____opt_0 = p.room.campaign -- 329
		local ____temp_4 = (____opt_0 and ____opt_0.chapter) == "S" -- 329
		if not ____temp_4 then -- 329
			local ____opt_2 = p.room.campaign -- 329
			____temp_4 = (____opt_2 and ____opt_2.chapter) == "C" -- 329
		end -- 329
		____p_isCampaign_5 = ____temp_4 -- 329
	end -- 329
	local showCampaignFear = (____p_isCampaign_5 or p:isCityExplore()) and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming") -- 329
	if p.room.key == "prologue" or p.room.key == "street" or p.room.key == "checkpoint" or showCampaignFear then -- 329
		local subY = by - 24 -- 332
		local frozen = p.escort.state == "frozen" -- 333
		local calming = p.escort.state == "calming" -- 334
		drawSilkVeil( -- 336
			uiDraw, -- 336
			uiArt, -- 336
			"hud_fear_veil", -- 336
			bx + 126, -- 336
			subY + 6, -- 336
			260, -- 336
			30, -- 336
			frozen and PALETTE.inkWarm or PALETTE.inkWash, -- 336
			0.64 * alpha, -- 336
			-1 -- 336
		) -- 336
		texts:put( -- 337
			"xs", -- 337
			"小满 · 惊惧", -- 337
			bx + 14, -- 337
			subY + 6, -- 337
			toColor(frozen and PALETTE.crimsonCore or PALETTE.textMid), -- 337
			0, -- 337
			0.5, -- 337
			"Left", -- 337
			1, -- 337
			alpha, -- 337
			0.08 -- 337
		) -- 337
		local k = 0 -- 339
		do -- 339
			k = 0 -- 340
			while k < FEAR_MAX do -- 340
				local dx = bx + 114 + k * 20 -- 341
				local dy = subY + 6 -- 342
				local lit = k < p.escort.fear -- 343
				local dc = frozen and PALETTE.rouge or PALETTE.amber -- 344
				uiArt:tryPlace( -- 345
					"ink_enso_fine", -- 345
					"fear_ring_" .. tostring(k), -- 345
					dx, -- 345
					dy, -- 345
					14, -- 345
					14, -- 345
					{ -- 345
						color = toColor(lit and dc or PALETTE.silkLine), -- 346
						opacity = (lit and 0.92 or 0.64) * alpha, -- 346
						layer = 2 -- 346
					} -- 346
				) -- 346
				if lit then -- 346
					drawBlossomDot( -- 349
						uiInkDraw, -- 349
						uiArt, -- 349
						"fear_dot_" .. tostring(k), -- 349
						dx, -- 349
						dy, -- 349
						10, -- 349
						dc, -- 349
						0.96 * alpha, -- 349
						3 -- 349
					) -- 349
				end -- 349
				k = k + 1 -- 340
			end -- 340
		end -- 340
		if frozen then -- 340
			local pulse = 0.65 + 0.35 * math.sin(self.time * 7) -- 354
			if assistHintsEnabled then -- 354
				local calmKey = getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) -- 356
				local keyW = math.max( -- 357
					22, -- 357
					visualTextWidth(calmKey, 15) + 10 -- 357
				) -- 357
				drawSilkKeycap( -- 358
					uiInkDraw, -- 358
					texts, -- 358
					bx + 170, -- 358
					subY - 5, -- 358
					keyW, -- 358
					22, -- 358
					calmKey, -- 358
					PALETTE.rouge, -- 358
					alpha * pulse, -- 358
					true -- 358
				) -- 358
				texts:put( -- 359
					"xs", -- 359
					"轻敲安抚", -- 359
					bx + 176 + keyW, -- 359
					subY + 6, -- 359
					toColor(PALETTE.crimsonCore), -- 359
					0, -- 359
					0.5, -- 359
					"Left", -- 359
					0.8, -- 359
					alpha * pulse, -- 359
					0.08 -- 359
				) -- 359
			else -- 359
				texts:put( -- 361
					"xs", -- 361
					"受惊停步", -- 361
					bx + 172, -- 361
					subY + 6, -- 361
					toColor(PALETTE.crimsonCore), -- 361
					0, -- 361
					0.5, -- 361
					"Left", -- 361
					0.8, -- 361
					alpha * pulse, -- 361
					0.08 -- 361
				) -- 361
			end -- 361
		elseif calming then -- 361
			texts:put( -- 364
				"xs", -- 364
				"轻敲安抚中", -- 364
				bx + 172, -- 364
				subY + 6, -- 364
				toColor(PALETTE.emerald), -- 364
				0, -- 364
				0.5, -- 364
				"Left", -- 364
				0.8, -- 364
				alpha, -- 364
				0.08 -- 364
			) -- 364
		end -- 364
	end -- 364
	if not self.roguelikeUiHandled then -- 364
		local ranks = p:getStoryTalentRanks() -- 369
		if ranks ~= nil then -- 369
			local parts = {} -- 371
			if ranks.vitality > 0 then -- 371
				parts[#parts + 1] = "厚甲" .. tostring(ranks.vitality) -- 372
			end -- 372
			if ranks.focus > 0 then -- 372
				parts[#parts + 1] = "凝神" .. tostring(ranks.focus) -- 373
			end -- 373
			if ranks.guard > 0 then -- 373
				parts[#parts + 1] = "护身" .. tostring(ranks.guard) -- 374
			end -- 374
			if ranks.salvage > 0 then -- 374
				parts[#parts + 1] = "拾料" .. tostring(ranks.salvage) -- 375
			end -- 375
			if #parts > 0 then -- 375
				local subY = by - 22 -- 377
				local txt = "本领 · " .. table.concat(parts, " · ") -- 378
				drawSilkVeil( -- 379
					uiDraw, -- 379
					uiArt, -- 379
					"hud_talent_ranks_veil", -- 379
					bx + 126, -- 379
					subY + 6, -- 379
					260, -- 379
					26, -- 379
					PALETTE.inkWash, -- 379
					0.56 * alpha, -- 379
					-1 -- 379
				) -- 379
				texts:put( -- 380
					"xs", -- 380
					txt, -- 380
					bx + 14, -- 380
					subY + 6, -- 380
					toColor(PALETTE.amberCore), -- 380
					0, -- 380
					0.5, -- 380
					"Left", -- 380
					0.8, -- 380
					alpha, -- 380
					0.08 -- 380
				) -- 380
			end -- 380
		elseif p.isCampaign and p.room.campaign ~= nil and (p.room.campaign.chapter == "S" or p.room.campaign.chapter == "C") then -- 380
			local inv = p.run.inventory -- 383
			local items = {} -- 384
			if inv.shield > 0 then -- 384
				items[#items + 1] = "残盾" .. tostring(inv.shield) -- 385
			end -- 385
			if inv.wedge > 0 then -- 385
				items[#items + 1] = "木楔" .. tostring(inv.wedge) -- 386
			end -- 386
			if inv.ammo > 0 then -- 386
				items[#items + 1] = "弹包" .. tostring(inv.ammo) -- 387
			end -- 387
			if inv.scrap > 0 then -- 387
				items[#items + 1] = "木料" .. tostring(inv.scrap) -- 388
			end -- 388
			local companionText = p.run.joined and "小满同行" or "小满等待" -- 389
			local summary = #items > 0 and (companionText .. " · ") .. table.concat(items, " ") or companionText -- 390
			local subY = by - 22 -- 391
			drawSilkVeil( -- 392
				uiDraw, -- 392
				uiArt, -- 392
				"hud_camp_veil", -- 392
				bx + 126, -- 392
				subY + 6, -- 392
				260, -- 392
				26, -- 392
				PALETTE.inkWash, -- 392
				0.54 * alpha, -- 392
				-1 -- 392
			) -- 392
			texts:put( -- 393
				"xs", -- 393
				summary, -- 393
				bx + 14, -- 393
				subY + 6, -- 393
				toColor(p.run.joined and PALETTE.cyanCore or PALETTE.amberCore), -- 393
				0, -- 393
				0.5, -- 393
				"Left", -- 393
				0.8, -- 393
				alpha, -- 393
				0.08 -- 393
			) -- 393
		end -- 393
	end -- 393
end -- 243
function HudRenderer.prototype.drawChildStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 398
	local bx = 28 + safe.left -- 411
	local by = h - 68 - safe.top -- 412
	local alert = p.scavChase or p.dogState == "chase" or p.dogState == "ear" or p.scavSee > 0 -- 413
	local hiddenInBrush = p.inBrushCover and not alert -- 414
	local leadCol = alert and PALETTE.rouge or ((p.player.crouch or hiddenInBrush) and PALETTE.emerald or PALETTE.amberCore) -- 415
	drawSilkVeil( -- 417
		uiDraw, -- 417
		uiArt, -- 417
		"hud_child_veil", -- 417
		bx + 144, -- 417
		by + 22, -- 417
		316, -- 417
		48, -- 417
		alert and PALETTE.inkWarm or PALETTE.inkWash, -- 417
		0.58 * alpha, -- 417
		-1 -- 417
	) -- 417
	texts:put( -- 418
		"md", -- 418
		alert and "危" or (hiddenInBrush and "隐" or "满"), -- 418
		bx + 16, -- 418
		by + 22, -- 418
		toColor(leadCol), -- 418
		0.5, -- 418
		0.5, -- 418
		"Center", -- 418
		0, -- 418
		alpha, -- 418
		0.1 -- 418
	) -- 418
	uiInkDraw:drawSegment( -- 419
		Vec2(bx + 32, by + 7), -- 419
		Vec2(bx + 32, by + 37), -- 419
		0.8, -- 419
		toColor(PALETTE.silkDim, 130 * alpha) -- 419
	) -- 419
	texts:put( -- 420
		"xs", -- 420
		"小满 · 潜行", -- 420
		bx + 44, -- 420
		by + 33, -- 420
		toColor(PALETTE.amberCore), -- 420
		0, -- 420
		0.5, -- 420
		"Left", -- 420
		1.4, -- 420
		alpha, -- 420
		0.08 -- 420
	) -- 420
	local posture = assistHintsEnabled and "轻步前行 · 保持隐蔽" or "轻步前行" -- 422
	local col = PALETTE.textMid -- 423
	if alert then -- 423
		posture = (p.scavChase or p.dogState == "chase") and (assistHintsEnabled and "已被发现 · 速寻隐蔽" or "已被发现") or (assistHintsEnabled and "引起警觉 · 停步蹲伏" or "引起警觉") -- 425
		col = PALETTE.crimsonCore -- 428
	elseif hiddenInBrush then -- 428
		posture = assistHintsEnabled and "草丛隐蔽 · 猎犬难察" or "草丛隐蔽" -- 430
		col = PALETTE.emerald -- 431
	elseif p.player.crouch then -- 431
		posture = assistHintsEnabled and "低姿伏行 · 匿迹于影" or "低姿伏行" -- 433
		col = PALETTE.emerald -- 434
	elseif p.hasBottle then -- 434
		posture = assistHintsEnabled and getActiveTarget():adaptHintSentence(inputMode == "kbm" and "手持陶瓶 · 按住 [F] 或左键瞄投" or "手持陶瓶 · 按住 [F] 瞄投", inputMode, gamepadLayout) or "手持陶瓶" -- 436
		col = PALETTE.amberCore -- 443
	end -- 443
	texts:put( -- 445
		"xs", -- 445
		posture, -- 445
		bx + 44, -- 445
		by + 12, -- 445
		toColor(col), -- 445
		0, -- 445
		0.5, -- 445
		"Left", -- 445
		0.6, -- 445
		alpha, -- 445
		0.08 -- 445
	) -- 445
end -- 398
function HudRenderer.prototype.drawChapterBadge(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, inputMode, safe, touchOverlayVisible, pointerUi, pointerInside, pauseAvoidUi, isPortraitBand) -- 448
	if pointerInside == nil then -- 448
		pointerInside = false -- 461
	end -- 461
	if pauseAvoidUi == nil then -- 461
		pauseAvoidUi = 0 -- 462
	end -- 462
	if isPortraitBand == nil then -- 462
		isPortraitBand = false -- 463
	end -- 463
	local theme = themeOf(p.room.key) -- 465
	if isPortraitBand then -- 465
		local rx = w - 20 - safe.right -- 468
		local cy = h - 62 - safe.top -- 469
		drawSilkVeil( -- 470
			uiDraw, -- 470
			uiArt, -- 470
			"hud_chap_veil", -- 470
			rx - 70, -- 470
			cy, -- 470
			176, -- 470
			26, -- 470
			PALETTE.inkWash, -- 470
			0.48 * alpha, -- 470
			-1 -- 470
		) -- 470
		texts:put( -- 471
			"xs", -- 471
			(theme.numeralZh .. " · ") .. theme.titleZh, -- 471
			rx, -- 471
			cy, -- 471
			toColor(PALETTE.textBright), -- 471
			1, -- 471
			0.5, -- 471
			"Right", -- 471
			1, -- 471
			alpha, -- 471
			0.08 -- 471
		) -- 471
		return -- 472
	end -- 472
	local rx = w - 32 - safe.right - pauseAvoidUi -- 474
	local cy = h - 44 - safe.top -- 475
	local pauseTip = inputMode == "gamepad" and "START 暂歇" or "Esc / 点击 暂歇" -- 476
	local box = self:getChapterPauseRect(w, h, safe, touchOverlayVisible) -- 477
	local hover = inputMode == "kbm" and not touchOverlayVisible and pointerInside and pointerUi ~= nil and box.width > 0 and box:containsPoint(pointerUi) -- 478
	drawSilkVeil( -- 481
		uiDraw, -- 481
		uiArt, -- 481
		"hud_chap_veil", -- 481
		rx - 82, -- 481
		cy, -- 481
		240, -- 481
		44, -- 481
		hover and PALETTE.inkWarm or PALETTE.inkWash, -- 481
		(hover and 0.72 or 0.44) * alpha, -- 481
		-1 -- 481
	) -- 481
	if hover then -- 481
		uiInkDraw:drawRect( -- 483
			box, -- 483
			Color(0, 0, 0, 0), -- 483
			0.9, -- 483
			toColor(PALETTE.amber, 175 * alpha) -- 483
		) -- 483
	end -- 483
	texts:put( -- 485
		"xs", -- 485
		(theme.numeralZh .. " · ") .. theme.titleZh, -- 485
		rx, -- 485
		touchOverlayVisible and cy or cy + 9, -- 485
		toColor(PALETTE.textBright), -- 485
		1, -- 485
		0.5, -- 485
		"Right", -- 485
		1.2, -- 485
		alpha, -- 485
		0.08 -- 485
	) -- 485
	if not touchOverlayVisible then -- 485
		texts:put( -- 487
			"xs", -- 487
			pauseTip, -- 487
			rx, -- 487
			cy - 11, -- 487
			toColor(hover and PALETTE.amberCore or PALETTE.textDim), -- 487
			1, -- 487
			0.5, -- 487
			"Right", -- 487
			1, -- 487
			(hover and 0.98 or 0.78) * alpha, -- 487
			0.08 -- 487
		) -- 487
	end -- 487
end -- 448
function HudRenderer.prototype.drawContextualObjective(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 491
	local touchMode = inputMode == "touch" -- 505
	local talentOffers = p:getStoryTalentOffers() -- 506
	if not self.roguelikeUiHandled and #talentOffers > 0 and not p.craftBench.active and not p.reloadOpen then -- 506
		local boxes = self:talentCardRects( -- 508
			w, -- 508
			h, -- 508
			#talentOffers, -- 508
			touchMode, -- 508
			safe.top -- 508
		) -- 508
		local cx = w * 0.5 -- 509
		local titleY = h - 54 - safe.top -- 510
		local talentHint = inputMode == "gamepad" and "护送本领三选一 · LB/RB 择项 · L3 确认或点选" or (touchMode and "护送本领三选一 · 轻触卡面习得" or "护送本领三选一 · 按 1 / 2 / 3 或点击习得") -- 511
		drawSilkVeil( -- 516
			uiDraw, -- 516
			uiArt, -- 516
			"hud_talent_head_veil", -- 516
			cx, -- 516
			titleY, -- 516
			410, -- 516
			26, -- 516
			PALETTE.inkWash, -- 516
			0.72 * alpha, -- 516
			-1 -- 516
		) -- 516
		drawHairline( -- 517
			uiInkDraw, -- 517
			uiArt, -- 517
			"hud_talent_head_line", -- 517
			cx, -- 517
			titleY + 13, -- 517
			330, -- 517
			PALETTE.amber, -- 517
			0.52 * alpha, -- 517
			true, -- 517
			2 -- 517
		) -- 517
		texts:put( -- 518
			"xs", -- 518
			talentHint, -- 518
			cx, -- 518
			titleY, -- 518
			toColor(PALETTE.amberCore), -- 518
			0.5, -- 518
			0.5, -- 518
			"Center", -- 518
			1.2, -- 518
			alpha, -- 518
			0.08 -- 518
		) -- 518
		local ti = 0 -- 520
		do -- 520
			ti = 0 -- 521
			while ti < #talentOffers do -- 521
				local box = boxes[ti + 1] -- 522
				local bx = box.x -- 523
				local by = box.y -- 524
				local bh = box.height -- 525
				local cy = by + bh * 0.5 -- 526
				local gpFocus = inputMode == "gamepad" and ti == self.talentSelected -- 527
				local borderCol = gpFocus and PALETTE.rouge or PALETTE.amber -- 528
				uiDraw:drawRect( -- 529
					box, -- 530
					toColor( -- 531
						gpFocus and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 531
						math.floor((gpFocus and 235 or 215) * alpha + 0.5) -- 531
					), -- 531
					gpFocus and 1.5 or 0.9, -- 532
					toColor( -- 533
						borderCol, -- 533
						math.floor((gpFocus and 235 or 185) * alpha + 0.5) -- 533
					) -- 533
				) -- 533
				if inputMode == "kbm" then -- 533
					drawSilkKeycap( -- 536
						uiInkDraw, -- 536
						texts, -- 536
						bx + 8, -- 536
						cy - 11, -- 536
						22, -- 536
						22, -- 536
						"" .. tostring(ti + 1), -- 536
						borderCol, -- 536
						alpha, -- 536
						true -- 536
					) -- 536
					texts:put( -- 537
						"xs", -- 537
						talentNames[talentOffers[ti + 1]], -- 537
						bx + 38, -- 537
						cy, -- 537
						toColor(PALETTE.textBright), -- 537
						0, -- 537
						0.5, -- 537
						"Left", -- 537
						0.6, -- 537
						alpha, -- 537
						0.08 -- 537
					) -- 537
				else -- 537
					drawBlossomDot( -- 539
						uiInkDraw, -- 539
						uiArt, -- 539
						"hud_talent_dot_" .. tostring(ti), -- 539
						bx + 18, -- 539
						cy, -- 539
						gpFocus and 12 or 8, -- 539
						borderCol, -- 539
						alpha, -- 539
						4 -- 539
					) -- 539
					texts:put( -- 540
						"xs", -- 540
						talentNames[talentOffers[ti + 1]], -- 540
						bx + 34, -- 540
						cy, -- 540
						toColor(PALETTE.textBright), -- 540
						0, -- 540
						0.5, -- 540
						"Left", -- 540
						0.6, -- 540
						alpha, -- 540
						0.08 -- 540
					) -- 540
				end -- 540
				ti = ti + 1 -- 521
			end -- 521
		end -- 521
	end -- 521
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and p.room.story ~= nil and p.room.story.gate ~= nil then -- 521
		local g = p.room.story.gate -- 550
		if p.phase == "gate-wait" or p.phase == "gate-hand" then -- 550
			local bw = 400 -- 552
			local cx = w * 0.5 -- 553
			local by = h - 64 - safe.top -- 554
			local tied = p.phase == "gate-hand" -- 555
			local ratio = tied and 1 or math.max( -- 556
				0, -- 556
				math.min( -- 556
					1, -- 556
					p.handTicks / math.max(1, p.handNeedTicks) -- 556
				) -- 556
			) -- 556
			local holdInteractKey = getActiveTarget():adaptWorldKeyTag("按住 E", inputMode, gamepadLayout) -- 557
			local reholdInteractKey = getActiveTarget():adaptWorldKeyTag("松开再按住 E", inputMode, gamepadLayout) -- 558
			local label = tied and "我们走吧。" or (p.handTicks > 0 and (("牵起小满 · " .. tostring(p.handTicks)) .. " / ") .. tostring(p.handNeedTicks) or (p.handArmed and holdInteractKey .. " · 把手伸给她" or reholdInteractKey .. " · 把手伸给她")) -- 559
			drawSilkVeil( -- 563
				uiDraw, -- 563
				uiArt, -- 563
				"hud_hand_veil", -- 563
				cx, -- 563
				by + 18, -- 563
				bw + 90, -- 563
				48, -- 563
				PALETTE.inkWash, -- 563
				0.76 * alpha, -- 563
				-1 -- 563
			) -- 563
			drawHairline( -- 564
				uiInkDraw, -- 564
				uiArt, -- 564
				"hud_hand_top", -- 564
				cx, -- 564
				by + 39, -- 564
				bw - 20, -- 564
				PALETTE.amber, -- 564
				0.55 * alpha, -- 564
				false, -- 564
				2 -- 564
			) -- 564
			texts:put( -- 565
				"xs", -- 565
				label, -- 565
				cx, -- 565
				by + 26, -- 565
				toColor(PALETTE.textBright), -- 565
				0.5, -- 565
				0.5, -- 565
				"Center", -- 565
				1.8, -- 565
				alpha, -- 565
				0.08 -- 565
			) -- 565
			local pbw = bw - 80 -- 567
			local pbx = cx - pbw * 0.5 -- 568
			local pby = by + 9 -- 569
			uiInkDraw:drawSegment( -- 570
				Vec2(pbx, pby), -- 570
				Vec2(pbx + pbw, pby), -- 570
				1.4, -- 570
				toColor(PALETTE.silkDim, 115 * alpha) -- 570
			) -- 570
			if ratio > 0.002 then -- 570
				uiInkDraw:drawSegment( -- 572
					Vec2(pbx, pby), -- 572
					Vec2(pbx + pbw * ratio, pby), -- 572
					2.8, -- 572
					toColor(PALETTE.amber, 230 * alpha) -- 572
				) -- 572
				uiInkDraw:drawSegment( -- 573
					Vec2(pbx, pby), -- 573
					Vec2(pbx + pbw * ratio, pby), -- 573
					1, -- 573
					toColor(PALETTE.amberCore, 165 * alpha) -- 573
				) -- 573
			end -- 573
			uiArt:tryPlace( -- 575
				"ink_enso_fine", -- 575
				"hand_knock_1", -- 575
				pbx + pbw * 0.62, -- 575
				pby, -- 575
				11, -- 575
				11, -- 575
				{ -- 575
					color = toColor(PALETTE.amber), -- 576
					opacity = (p.knocks >= 1 and 0.9 or 0.45) * alpha, -- 576
					layer = 3 -- 576
				} -- 576
			) -- 576
			uiArt:tryPlace( -- 578
				"ink_enso_fine", -- 578
				"hand_knock_2", -- 578
				pbx + pbw * 0.72, -- 578
				pby, -- 578
				11, -- 578
				11, -- 578
				{ -- 578
					color = toColor(PALETTE.amber), -- 579
					opacity = (p.knocks >= 2 and 0.9 or 0.45) * alpha, -- 579
					layer = 3 -- 579
				} -- 579
			) -- 579
		end -- 579
		if p.phase == "gate-hold" or p.phase == "gate-idle" then -- 579
			local bw = 400 -- 583
			local cx = w * 0.5 -- 584
			local by = h - 64 - safe.top -- 585
			local ratio = math.max( -- 586
				0, -- 586
				math.min( -- 586
					1, -- 586
					p.gateTick / math.max(1, g.holdTicks) -- 586
				) -- 586
			) -- 586
			local secLeft = math.max(0, (g.holdTicks - p.gateTick) / 60) -- 587
			local secStr = __TS__NumberToFixed(secLeft, 1) -- 588
			drawSilkVeil( -- 590
				uiDraw, -- 590
				uiArt, -- 590
				"hud_gate_veil", -- 590
				cx, -- 590
				by + 18, -- 590
				bw + 90, -- 590
				48, -- 590
				PALETTE.inkWash, -- 590
				0.76 * alpha, -- 590
				-1 -- 590
			) -- 590
			drawHairline( -- 591
				uiInkDraw, -- 591
				uiArt, -- 591
				"hud_gate_top", -- 591
				cx, -- 591
				by + 39, -- 591
				bw - 20, -- 591
				PALETTE.rougeSoft, -- 591
				0.55 * alpha, -- 591
				false, -- 591
				2 -- 591
			) -- 591
			local idleNeedConfirmLabel = assistHintsEnabled and getActiveTarget():adaptHintSentence( -- 593
				p:isNearGateWinchZone() and "绞盘待命 · 按 [E] 重新守门" or "回左侧绞盘 · 按 [E] 重新守门", -- 595
				inputMode, -- 596
				gamepadLayout -- 597
			) or (p:isNearGateWinchZone() and "绞盘待命" or "回左侧绞盘") -- 597
			local idleReadyLabel = p:isGatePartnerReady() and (p:isNearGateWinchZone() and (assistHintsEnabled and getActiveTarget():adaptHintSentence("小满已就位 · 走入中道或按 [E] 启守", inputMode, gamepadLayout) or "小满已就位 · 绞盘启守") or "小满已就位 · 速回左侧绞盘") or "待小满就位 · 守在左侧绞盘" -- 600
			local label = p.phase == "gate-idle" and (p.gateNeedConfirm and idleNeedConfirmLabel or idleReadyLabel) or ("城门死守 · 余 " .. secStr) .. " 秒" -- 607
			texts:put( -- 610
				"xs", -- 610
				label, -- 610
				cx, -- 610
				by + 26, -- 610
				toColor(PALETTE.textBright), -- 610
				0.5, -- 610
				0.5, -- 610
				"Center", -- 610
				1.8, -- 610
				alpha, -- 610
				0.08 -- 610
			) -- 610
			local pbw = bw - 80 -- 612
			local pbx = cx - pbw * 0.5 -- 613
			local pby = by + 9 -- 614
			uiInkDraw:drawSegment( -- 615
				Vec2(pbx, pby), -- 615
				Vec2(pbx + pbw, pby), -- 615
				1.4, -- 615
				toColor(PALETTE.silkDim, 115 * alpha) -- 615
			) -- 615
			if ratio > 0.002 then -- 615
				uiInkDraw:drawSegment( -- 617
					Vec2(pbx, pby), -- 617
					Vec2(pbx + pbw * ratio, pby), -- 617
					2.8, -- 617
					toColor(PALETTE.rouge, 230 * alpha) -- 617
				) -- 617
				uiInkDraw:drawSegment( -- 618
					Vec2(pbx, pby), -- 618
					Vec2(pbx + pbw * ratio, pby), -- 618
					1, -- 618
					toColor(PALETTE.crimsonCore, 165 * alpha) -- 618
				) -- 618
			end -- 618
			local waves = {0, 540 / 2700, 900 / 2700, 1500 / 2700} -- 620
			local k = 0 -- 621
			do -- 621
				k = 0 -- 622
				while k < #waves do -- 622
					local wx = pbx + pbw * waves[k + 1] -- 623
					local passed = p.gateSpawned > k -- 624
					if passed then -- 624
						drawBlossomDot( -- 626
							uiInkDraw, -- 626
							uiArt, -- 626
							"gate_wave_" .. tostring(k), -- 626
							wx, -- 626
							pby, -- 626
							10, -- 626
							PALETTE.moonPale, -- 626
							0.92 * alpha, -- 626
							3 -- 626
						) -- 626
					else -- 626
						uiArt:tryPlace( -- 628
							"ink_enso_fine", -- 628
							"gate_wave_" .. tostring(k), -- 628
							wx, -- 628
							pby, -- 628
							11, -- 628
							11, -- 628
							{ -- 628
								color = toColor(PALETTE.rouge), -- 629
								opacity = 0.84 * alpha, -- 629
								layer = 3 -- 629
							} -- 629
						) -- 629
					end -- 629
					k = k + 1 -- 622
				end -- 622
			end -- 622
		end -- 622
		return -- 634
	end -- 634
end -- 491
function HudRenderer.prototype.drawWorldPrompts(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, prompts, cam, alpha, uiScale, safe, clickMode, inputMode, pointerUi, pointerInside) -- 639
	if clickMode == nil then -- 639
		clickMode = "none" -- 650
	end -- 650
	if inputMode == nil then -- 650
		inputMode = "kbm" -- 651
	end -- 651
	if pointerInside == nil then -- 651
		pointerInside = false -- 653
	end -- 653
	local bob = math.sin(self.time * 3.4) * 2.8 -- 655
	local viewW = cam.viewW / uiScale -- 656
	local viewH = cam.viewH / uiScale -- 657
	local i = 0 -- 658
	do -- 658
		i = 0 -- 659
		while i < #prompts do -- 659
			local pr = prompts[i + 1] -- 660
			local keyW = math.max( -- 661
				24, -- 661
				visualTextWidth(pr.keyTag, 15) + 16 -- 661
			) -- 661
			local labelW = visualTextWidth(pr.label, 15) -- 662
			local pillW = keyW + labelW + 24 -- 663
			local padX = math.max(115, pillW * 0.5 + 24) -- 664
			local point = cam:worldToScreen(pr.x, pr.y, pr.depth or 0) -- 665
			local sx = math.max( -- 666
				padX + safe.left, -- 666
				math.min(viewW - padX - safe.right, point.x / uiScale) -- 666
			) -- 666
			local sy = math.max( -- 667
				96 + safe.bottom, -- 667
				math.min(viewH - 110 - safe.top, point.y / uiScale + bob) -- 667
			) -- 667
			if i == 0 then -- 667
				self.activeWorldPromptUiPos = {x = sx, y = sy} -- 669
			end -- 669
			local px = sx - pillW * 0.5 -- 672
			local py = sy - 12 -- 673
			local pillRect = Rect(px - 10, py - 5, pillW + 20, 34) -- 674
			local hover = i == 0 and clickMode ~= "none" and inputMode == "kbm" and pointerInside and pointerUi ~= nil and pillRect:containsPoint(pointerUi) -- 675
			if i == 0 and clickMode ~= "none" then -- 675
				self.lastInteractPromptRect = pillRect -- 678
				self.lastInteractPromptMode = clickMode -- 679
			end -- 679
			local accent = hover and PALETTE.amberCore or (pr.urgent and PALETTE.rouge or PALETTE.silkLine) -- 681
			uiInkDraw:drawSegment( -- 683
				Vec2(sx, sy - 14), -- 683
				Vec2(sx, sy - 27), -- 683
				0.8, -- 683
				toColor(accent, 135 * alpha) -- 683
			) -- 683
			drawBlossomDot( -- 684
				uiInkDraw, -- 684
				uiArt, -- 684
				"wp_anchor_" .. tostring(i), -- 684
				sx, -- 684
				sy - 28, -- 684
				7, -- 684
				accent, -- 684
				0.85 * alpha, -- 684
				3 -- 684
			) -- 684
			drawSilkVeil( -- 686
				uiDraw, -- 686
				uiArt, -- 686
				"wp_bg_" .. tostring(i), -- 686
				sx, -- 686
				py + 12, -- 686
				pillW + 40, -- 686
				32, -- 686
				hover and PALETTE.inkWarm or PALETTE.inkWash, -- 686
				(hover and 0.9 or 0.78) * alpha, -- 686
				0 -- 686
			) -- 686
			if hover then -- 686
				uiInkDraw:drawRect( -- 688
					pillRect, -- 688
					Color(0, 0, 0, 0), -- 688
					1, -- 688
					toColor(PALETTE.amberCore, 210 * alpha) -- 688
				) -- 688
			end -- 688
			drawHairline( -- 690
				uiInkDraw, -- 690
				uiArt, -- 690
				"wp_line_" .. tostring(i), -- 690
				sx, -- 690
				py + 24, -- 690
				pillW + 4, -- 690
				accent, -- 690
				(hover and 0.78 or 0.45) * alpha, -- 690
				false, -- 690
				2 -- 690
			) -- 690
			drawSilkKeycap( -- 691
				uiInkDraw, -- 691
				texts, -- 691
				px + 2, -- 691
				py + 2, -- 691
				keyW, -- 691
				20, -- 691
				pr.keyTag, -- 691
				accent, -- 691
				alpha, -- 691
				pr.urgent or hover -- 691
			) -- 691
			texts:put( -- 692
				"xs", -- 692
				pr.label, -- 692
				px + keyW + 12, -- 692
				py + 12, -- 692
				toColor(hover and PALETTE.amberCore or PALETTE.textBright), -- 692
				0, -- 692
				0.5, -- 692
				"Left", -- 692
				0.8, -- 692
				alpha, -- 692
				0.08 -- 692
			) -- 692
			local isHoldPrompt = i == 0 and clickMode == "hold" or pr.progress ~= nil and pr.progress > 0.005 -- 695
			if isHoldPrompt then -- 695
				local barW = pillW + 8 -- 697
				local barH = 4 -- 698
				local barX = sx - barW * 0.5 -- 699
				local barY = py - 5 -- 700
				local prog = math.max( -- 701
					0, -- 701
					math.min(1, pr.progress or 0) -- 701
				) -- 701
				uiDraw:drawRect( -- 702
					Rect(barX, barY, barW, barH), -- 702
					Color( -- 702
						14, -- 702
						18, -- 702
						26, -- 702
						math.floor(215 * alpha + 0.5) -- 702
					), -- 702
					0.7, -- 702
					toColor(PALETTE.amber, 145 * alpha) -- 702
				) -- 702
				if prog > 0.005 then -- 702
					local fillW = math.max(4, barW * prog) -- 704
					uiDraw:drawRect( -- 705
						Rect(barX, barY, fillW, barH), -- 705
						toColor(PALETTE.amberCore, 245 * alpha) -- 705
					) -- 705
					fillRadialGlow( -- 706
						uiGlow, -- 707
						barX + fillW, -- 708
						barY + barH * 0.5, -- 709
						18, -- 710
						8, -- 711
						toColor(PALETTE.amberCore, 135 * alpha), -- 712
						Color(PALETTE.amberCore.r, PALETTE.amberCore.g, PALETTE.amberCore.b, 0), -- 713
						10 -- 714
					) -- 714
				end -- 714
			end -- 714
			i = i + 1 -- 659
		end -- 659
	end -- 659
end -- 639
function HudRenderer.prototype.drawReticle(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, uiScale, touchMode) -- 721
	local mx = p.aimX / uiScale -- 731
	local my = p.aimY / uiScale -- 732
	if mx <= 0 and my <= 0 then -- 732
		return -- 734
	end -- 734
	if p.childMode then -- 734
		local aiming = p.room.key == "village" and p.hasBottle -- 738
		if touchMode and (not aiming or p.aimHold <= 0) then -- 738
			return -- 740
		end -- 740
		local col = aiming and PALETTE.amberCore or PALETTE.silkDim -- 742
		uiInkDraw:drawDot( -- 743
			Vec2(mx, my), -- 743
			aiming and 2 or 1.6, -- 743
			toColor(col, aiming and 215 or 120) -- 743
		) -- 743
		if aiming then -- 743
			local sz = p.aimHold > 0 and 32 or 24 -- 745
			uiArt:tryPlace( -- 746
				"ink_enso_fine", -- 746
				"reticle_child", -- 746
				mx, -- 746
				my, -- 746
				sz, -- 746
				sz, -- 746
				{ -- 746
					color = toColor(PALETTE.amberCore), -- 747
					opacity = 0.82, -- 747
					angle = self.time * 24, -- 747
					layer = 5 -- 747
				} -- 747
			) -- 747
		end -- 747
		return -- 750
	end -- 750
	local onEnemy = false -- 753
	local onKeg = false -- 754
	local i = 0 -- 755
	do -- 755
		i = 0 -- 756
		while i < #p.enemies do -- 756
			do -- 756
				local e = p.enemies[i + 1] -- 757
				if not e.alive then -- 757
					goto __continue105 -- 758
				end -- 758
				local foot = cam:worldToScreenEx(e.x, e.y, e.depth or 0) -- 759
				local head = cam:worldToScreenEx(e.x, e.y + e.h, e.depth or 0) -- 760
				if not foot.inFront or not head.inFront then -- 760
					goto __continue105 -- 761
				end -- 761
				local halfH = math.max( -- 762
					18, -- 762
					math.abs(head.y - foot.y) * 0.56 -- 762
				) -- 762
				local halfW = math.max(16, halfH * 0.52) -- 763
				local cy = (foot.y + head.y) * 0.5 -- 764
				if math.abs(p.aimX - foot.x) <= halfW and math.abs(p.aimY - cy) <= halfH then -- 764
					onEnemy = true -- 766
					break -- 767
				end -- 767
			end -- 767
			::__continue105:: -- 767
			i = i + 1 -- 756
		end -- 756
	end -- 756
	if not onEnemy and p.kegs ~= nil then -- 756
		for ____, kg in ipairs(p.kegs) do -- 771
			do -- 771
				if kg.exploded then -- 771
					goto __continue110 -- 772
				end -- 772
				local kp = cam:worldToScreenEx(kg.x, kg.y + 18, kg.depth) -- 773
				if kp.inFront and math.abs(p.aimX - kp.x) <= 26 and math.abs(p.aimY - kp.y) <= 26 then -- 773
					onEnemy = true -- 775
					onKeg = true -- 776
					break -- 777
				end -- 777
			end -- 777
			::__continue110:: -- 777
		end -- 777
	end -- 777
	local ____ = onKeg -- 777
	local col = onEnemy and PALETTE.rouge or PALETTE.textBright -- 783
	local gap = (onEnemy and 5.5 or 7) + vfx.crosshairKick * 0.72 -- 784
	local arm = onEnemy and 8.5 or 9.5 -- 785
	local bg = Color(10, 12, 18, 160) -- 786
	uiInkDraw:drawSegment( -- 788
		Vec2(mx - gap - arm, my), -- 788
		Vec2(mx - gap, my), -- 788
		2.1, -- 788
		bg -- 788
	) -- 788
	uiInkDraw:drawSegment( -- 789
		Vec2(mx + gap, my), -- 789
		Vec2(mx + gap + arm, my), -- 789
		2.1, -- 789
		bg -- 789
	) -- 789
	uiInkDraw:drawSegment( -- 790
		Vec2(mx, my - gap - arm), -- 790
		Vec2(mx, my - gap), -- 790
		2.1, -- 790
		bg -- 790
	) -- 790
	uiInkDraw:drawSegment( -- 791
		Vec2(mx, my + gap), -- 791
		Vec2(mx, my + gap + arm), -- 791
		2.1, -- 791
		bg -- 791
	) -- 791
	uiInkDraw:drawSegment( -- 793
		Vec2(mx - gap - arm, my), -- 793
		Vec2(mx - gap, my), -- 793
		1.1, -- 793
		toColor(col, 230) -- 793
	) -- 793
	uiInkDraw:drawSegment( -- 794
		Vec2(mx + gap, my), -- 794
		Vec2(mx + gap + arm, my), -- 794
		1.1, -- 794
		toColor(col, 230) -- 794
	) -- 794
	uiInkDraw:drawSegment( -- 795
		Vec2(mx, my - gap - arm), -- 795
		Vec2(mx, my - gap), -- 795
		1.1, -- 795
		toColor(col, 230) -- 795
	) -- 795
	uiInkDraw:drawSegment( -- 796
		Vec2(mx, my + gap), -- 796
		Vec2(mx, my + gap + arm), -- 796
		1.1, -- 796
		toColor(col, 230) -- 796
	) -- 796
	uiInkDraw:drawDot( -- 797
		Vec2(mx, my), -- 797
		1.8, -- 797
		toColor(onEnemy and PALETTE.crimsonCore or PALETTE.textBright, 240) -- 797
	) -- 797
	if onEnemy then -- 797
		local sz = 30 + math.sin(self.time * 11) * 1.8 -- 800
		uiArt:tryPlace( -- 801
			"ink_enso_fine", -- 801
			"reticle_lock", -- 801
			mx, -- 801
			my, -- 801
			sz, -- 801
			sz, -- 801
			{ -- 801
				color = toColor(PALETTE.rouge), -- 802
				opacity = 0.88, -- 802
				angle = self.time * 38, -- 802
				layer = 5 -- 802
			} -- 802
		) -- 802
		fillRadialGlow( -- 804
			uiGlow, -- 804
			mx, -- 804
			my, -- 804
			16, -- 804
			16, -- 804
			toColor(PALETTE.rouge, 30), -- 804
			Color(182, 58, 56, 0), -- 804
			10 -- 804
		) -- 804
	end -- 804
end -- 721
return ____exports -- 721