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
function HudRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, p, cam, vfx, letterboxFrac, uiScale, assistHintsEnabled, suppressReticle, inputMode, gamepadLayout, safe, retryHoldProgress, touchOverlayVisible, pointerUi, pointerInside, touchPauseAvoidUi) -- 86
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
	local w = cam.viewW / uiScale -- 108
	local h = cam.viewH / uiScale -- 109
	local hudAlpha = math.max(0, 1 - letterboxFrac * 1.15) -- 110
	self.lastInteractPromptRect = nil -- 111
	self.lastInteractPromptMode = "none" -- 112
	self.activeWorldPrompt = false -- 113
	if hudAlpha > 0.05 then -- 113
		if p.childMode then -- 113
			self:drawChildStatus( -- 117
				uiDraw, -- 117
				uiInkDraw, -- 117
				uiArt, -- 117
				texts, -- 117
				p, -- 117
				h, -- 117
				hudAlpha, -- 117
				assistHintsEnabled, -- 117
				inputMode, -- 117
				gamepadLayout, -- 117
				safe -- 117
			) -- 117
		else -- 117
			self:drawSoldierStatus( -- 119
				uiDraw, -- 119
				uiInkDraw, -- 119
				uiArt, -- 119
				texts, -- 119
				p, -- 119
				h, -- 119
				hudAlpha, -- 119
				assistHintsEnabled, -- 119
				inputMode, -- 119
				gamepadLayout, -- 119
				safe -- 119
			) -- 119
		end -- 119
		local effectivePauseAvoid = touchOverlayVisible and (touchPauseAvoidUi ~= nil and touchPauseAvoidUi or 208) or 0 -- 122
		self:drawChapterBadge( -- 125
			uiDraw, -- 125
			uiInkDraw, -- 125
			uiArt, -- 125
			texts, -- 125
			p, -- 125
			w, -- 125
			h, -- 125
			hudAlpha, -- 125
			inputMode, -- 125
			safe, -- 125
			touchOverlayVisible, -- 125
			pointerUi, -- 125
			pointerInside, -- 125
			effectivePauseAvoid -- 125
		) -- 125
		self:drawContextualObjective( -- 126
			uiDraw, -- 126
			uiInkDraw, -- 126
			uiArt, -- 126
			texts, -- 126
			p, -- 126
			w, -- 126
			h, -- 126
			hudAlpha, -- 126
			assistHintsEnabled, -- 126
			inputMode, -- 126
			gamepadLayout, -- 126
			safe -- 126
		) -- 126
		if assistHintsEnabled then -- 126
			local prompt = deriveWorldPrompt(p) -- 129
			if prompt ~= nil then -- 129
				self.activeWorldPrompt = true -- 131
				local clickMode = prompt.keyTag == "E" and "tap" or ((prompt.keyTag == "按住 E" or prompt.keyTag == "松开再按住 E") and "hold" or "none") -- 132
				local adapted = { -- 135
					x = prompt.x, -- 136
					y = prompt.y, -- 137
					keyTag = getActiveTarget():adaptWorldKeyTag(prompt.keyTag, inputMode, gamepadLayout), -- 138
					label = prompt.label, -- 139
					urgent = prompt.urgent, -- 140
					progress = prompt.progress -- 141
				} -- 141
				self:drawWorldPrompts( -- 143
					uiDraw, -- 143
					uiInkDraw, -- 143
					uiArt, -- 143
					uiGlow, -- 143
					texts, -- 143
					{adapted}, -- 143
					cam, -- 143
					hudAlpha, -- 143
					uiScale, -- 143
					safe, -- 143
					clickMode, -- 143
					inputMode, -- 143
					pointerUi, -- 143
					pointerInside -- 143
				) -- 143
			end -- 143
		end -- 143
		if vfx.deflectFlash > 0.25 then -- 143
			local dx = cam:sx(vfx.deflectX) / uiScale -- 148
			local dy = cam:sy(vfx.deflectY) / uiScale + 34 + (1 - vfx.deflectFlash) * 16 -- 149
			texts:put( -- 150
				"sm", -- 150
				"掩体挡下", -- 150
				dx, -- 150
				dy, -- 150
				toColor(PALETTE.textBright), -- 150
				0.5, -- 150
				0.5, -- 150
				"Center", -- 150
				2, -- 150
				vfx.deflectFlash, -- 150
				0.1 -- 150
			) -- 150
		end -- 150
	end -- 150
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 155
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 156
	local canRetryNow = not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive -- 158
	if retryHoldProgress > 0.02 and canRetryNow then -- 158
		local cx = w * 0.5 -- 160
		local cy = h - 32 - safe.top -- 161
		local bw = 240 -- 162
		local isMaleRoguelike = p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() -- 163
		local holdKey = inputMode == "gamepad" and "BACK" or "R" -- 164
		local holdLabel = isMaleRoguelike and ("长按 " .. holdKey) .. " 重开本轮护送" or ("长按 " .. holdKey) .. " 重试检查点" -- 165
		drawSilkVeil( -- 166
			uiDraw, -- 166
			uiArt, -- 166
			"hud_retry_hold_veil", -- 166
			cx, -- 166
			cy, -- 166
			bw + 60, -- 166
			34, -- 166
			PALETTE.inkWarm, -- 166
			0.84, -- 166
			2 -- 166
		) -- 166
		texts:put( -- 167
			"xs", -- 167
			holdLabel, -- 167
			cx, -- 167
			cy + 7, -- 167
			toColor(PALETTE.amberCore), -- 167
			0.5, -- 167
			0.5, -- 167
			"Center", -- 167
			1, -- 167
			0.96, -- 167
			0.08 -- 167
		) -- 167
		local x0 = cx - bw * 0.44 -- 168
		local x1 = cx + bw * 0.44 -- 169
		uiInkDraw:drawSegment( -- 170
			Vec2(x0, cy - 8), -- 170
			Vec2(x1, cy - 8), -- 170
			1.4, -- 170
			toColor(PALETTE.silkDim, 120) -- 170
		) -- 170
		uiInkDraw:drawSegment( -- 171
			Vec2(x0, cy - 8), -- 171
			Vec2( -- 171
				x0 + (x1 - x0) * math.min(1, retryHoldProgress), -- 171
				cy - 8 -- 171
			), -- 171
			2.8, -- 171
			toColor(PALETTE.rouge, 235) -- 171
		) -- 171
	end -- 171
	if not suppressReticle then -- 171
		self:drawReticleOverlay( -- 175
			uiInkDraw, -- 175
			uiArt, -- 175
			uiGlow, -- 175
			p, -- 175
			cam, -- 175
			vfx, -- 175
			letterboxFrac, -- 175
			uiScale, -- 175
			inputMode == "touch" -- 175
		) -- 175
	end -- 175
end -- 86
function HudRenderer.prototype.talentCardRects(self, w, h, count, touchMode, safeTop) -- 180
	if touchMode == nil then -- 180
		touchMode = false -- 180
	end -- 180
	if safeTop == nil then -- 180
		safeTop = 0 -- 180
	end -- 180
	if self.talentRectProvider ~= nil then -- 180
		return self:talentRectProvider( -- 182
			w, -- 182
			h, -- 182
			count, -- 182
			touchMode, -- 182
			safeTop -- 182
		) -- 182
	end -- 182
	local out = {} -- 184
	if count <= 0 then -- 184
		return out -- 186
	end -- 186
	local cardW = touchMode and 212 or 204 -- 188
	local cardH = touchMode and 50 or 38 -- 189
	local gap = 14 -- 190
	local totalW = count * cardW + (count - 1) * gap -- 191
	local startX = (w - totalW) * 0.5 -- 192
	local y = h - (touchMode and 132 or 120) - safeTop -- 193
	local i = 0 -- 194
	do -- 194
		i = 0 -- 195
		while i < count do -- 195
			out[#out + 1] = Rect(startX + i * (cardW + gap), y, cardW, cardH) -- 196
			i = i + 1 -- 195
		end -- 195
	end -- 195
	return out -- 198
end -- 180
function HudRenderer.prototype.drawReticleOverlay(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, letterboxFrac, uiScale, touchMode) -- 202
	if touchMode == nil then -- 202
		touchMode = false -- 211
	end -- 211
	if not p.paused and letterboxFrac < 0.5 and not p.gripping and p.escort.state ~= "calming" and not p.gateNeedConfirm and p.phase ~= "prologue-give" then -- 211
		self:drawReticle( -- 215
			uiInkDraw, -- 215
			uiArt, -- 215
			uiGlow, -- 215
			p, -- 215
			cam, -- 215
			vfx, -- 215
			uiScale, -- 215
			touchMode -- 215
		) -- 215
	end -- 215
end -- 202
function HudRenderer.prototype.drawSoldierStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 219
	local bx = 28 + safe.left -- 232
	local by = h - 72 - safe.top -- 233
	local lowHp = p.hp <= 1 -- 234
	local segCount = math.max(1, p.maxHp) -- 236
	local segW = segCount >= 5 and 42 or 54 -- 237
	local segH = 9 -- 238
	local gap = segCount >= 5 and 6 or 8 -- 239
	local veilW = math.max(340, 124 + segCount * (segW + gap)) -- 240
	drawSilkVeil( -- 241
		uiDraw, -- 241
		uiArt, -- 241
		"hud_soldier_veil", -- 241
		bx + veilW * 0.44, -- 241
		by + 24, -- 241
		veilW, -- 241
		56, -- 241
		PALETTE.inkWash, -- 241
		0.62 * alpha, -- 241
		-1 -- 241
	) -- 241
	texts:put( -- 242
		"md", -- 242
		"戍", -- 242
		bx + 16, -- 242
		by + 25, -- 242
		toColor(lowHp and PALETTE.rouge or PALETTE.cyanCore), -- 242
		0.5, -- 242
		0.5, -- 242
		"Center", -- 242
		0, -- 242
		alpha, -- 242
		0.1 -- 242
	) -- 242
	uiInkDraw:drawSegment( -- 243
		Vec2(bx + 32, by + 9), -- 243
		Vec2(bx + 32, by + 40), -- 243
		0.8, -- 243
		toColor(PALETTE.silkDim, 130 * alpha) -- 243
	) -- 243
	texts:put( -- 244
		"xs", -- 244
		"周戍 · 体力", -- 244
		bx + 44, -- 244
		by + 36, -- 244
		toColor(PALETTE.textMid), -- 244
		0, -- 244
		0.5, -- 244
		"Left", -- 244
		1.4, -- 244
		alpha, -- 244
		0.08 -- 244
	) -- 244
	local barX = bx + 44 -- 246
	local barY = by + 16 -- 247
	local i = 0 -- 249
	do -- 249
		i = 0 -- 250
		while i < segCount do -- 250
			local sx = barX + i * (segW + gap) -- 251
			local scx = sx + segW * 0.5 -- 252
			if not uiArt:tryPlace( -- 252
				"ink_bamboo_slot", -- 253
				"hp_slot_" .. tostring(i), -- 253
				scx, -- 253
				barY, -- 253
				segW, -- 253
				segH, -- 253
				{ -- 253
					color = toColor(PALETTE.silkDim), -- 254
					opacity = 0.72 * alpha, -- 254
					layer = 1 -- 254
				} -- 254
			) then -- 254
				uiInkDraw:drawRect( -- 256
					Rect(sx, barY - 3, segW, 6), -- 256
					Color(0, 0, 0, 0), -- 256
					0.8, -- 256
					toColor(PALETTE.silkDim, 145 * alpha) -- 256
				) -- 256
			end -- 256
			if self.ghostHp > i and self.ghostHp > p.hp then -- 256
				local frac = math.min(1, self.ghostHp - i) -- 259
				uiInkDraw:drawRect( -- 260
					Rect(sx + 3, barY - 2, (segW - 6) * frac, 4), -- 260
					toColor(PALETTE.crimsonCore, 150 * alpha) -- 260
				) -- 260
			end -- 260
			if p.hp > i then -- 260
				local pulse = lowHp and 0.72 + 0.28 * math.sin(self.time * 7) or 1 -- 263
				local fillCol = lowHp and PALETTE.rouge or PALETTE.moonPale -- 264
				if not uiArt:tryPlace( -- 264
					"ink_bamboo_slip", -- 265
					"hp_fill_" .. tostring(i), -- 265
					scx, -- 265
					barY, -- 265
					segW, -- 265
					segH, -- 265
					{ -- 265
						color = toColor(fillCol), -- 266
						opacity = 0.94 * alpha * pulse, -- 266
						layer = 2 -- 266
					} -- 266
				) then -- 266
					uiInkDraw:drawRect( -- 268
						Rect(sx + 2, barY - 2.5, segW - 4, 5), -- 268
						toColor(fillCol, 230 * alpha * pulse) -- 268
					) -- 268
				end -- 268
			end -- 268
			i = i + 1 -- 250
		end -- 250
	end -- 250
	local covX = barX + segCount * (segW + gap) + 6 -- 273
	local hasAliveEnemy = false -- 274
	do -- 274
		i = 0 -- 275
		while i < #p.enemies do -- 275
			if p.enemies[i + 1].alive then -- 275
				hasAliveEnemy = true -- 277
				break -- 278
			end -- 278
			i = i + 1 -- 275
		end -- 275
	end -- 275
	if p.coverHug then -- 275
		if hasAliveEnemy and not p.coverBlocking then -- 275
			uiInkDraw:drawRect( -- 283
				Rect(covX, barY - 9, 72, 18), -- 283
				toColor(PALETTE.inkWarm, 185 * alpha), -- 283
				0.8, -- 283
				toColor(PALETTE.amber, 200 * alpha) -- 283
			) -- 283
			texts:put( -- 284
				"xs", -- 284
				"背向掩体", -- 284
				covX + 36, -- 284
				barY, -- 284
				toColor(PALETTE.amberCore), -- 284
				0.5, -- 284
				0.5, -- 284
				"Center", -- 284
				0.6, -- 284
				alpha, -- 284
				0 -- 284
			) -- 284
		else -- 284
			uiInkDraw:drawRect( -- 286
				Rect(covX, barY - 9, 54, 18), -- 286
				toColor(PALETTE.cyanDim, 165 * alpha), -- 286
				0.8, -- 286
				toColor(PALETTE.cyanCore, 180 * alpha) -- 286
			) -- 286
			texts:put( -- 287
				"xs", -- 287
				"掩体中", -- 287
				covX + 27, -- 287
				barY, -- 287
				toColor(PALETTE.textBright), -- 287
				0.5, -- 287
				0.5, -- 287
				"Center", -- 287
				0.6, -- 287
				alpha, -- 287
				0 -- 287
			) -- 287
		end -- 287
	elseif assistHintsEnabled and p.coverNear then -- 287
		uiInkDraw:drawRect( -- 290
			Rect(covX, barY - 9, 54, 18), -- 290
			Color( -- 290
				14, -- 290
				17, -- 290
				25, -- 290
				math.floor(150 * alpha + 0.5) -- 290
			), -- 290
			0.8, -- 290
			toColor(PALETTE.silkLine, 165 * alpha) -- 290
		) -- 290
		texts:put( -- 291
			"xs", -- 291
			"可贴靠", -- 291
			covX + 27, -- 291
			barY, -- 291
			toColor(PALETTE.textMid), -- 291
			0.5, -- 291
			0.5, -- 291
			"Center", -- 291
			0.6, -- 291
			alpha, -- 291
			0.08 -- 291
		) -- 291
	end -- 291
	local ____p_isCampaign_5 = p.isCampaign -- 294
	if ____p_isCampaign_5 then -- 294
		local ____opt_0 = p.room.campaign -- 294
		local ____temp_4 = (____opt_0 and ____opt_0.chapter) == "S" -- 294
		if not ____temp_4 then -- 294
			local ____opt_2 = p.room.campaign -- 294
			____temp_4 = (____opt_2 and ____opt_2.chapter) == "C" -- 294
		end -- 294
		____p_isCampaign_5 = ____temp_4 -- 294
	end -- 294
	local showCampaignFear = ____p_isCampaign_5 and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming") -- 294
	if p.room.key == "prologue" or p.room.key == "street" or p.room.key == "checkpoint" or showCampaignFear then -- 294
		local subY = by - 24 -- 297
		local frozen = p.escort.state == "frozen" -- 298
		local calming = p.escort.state == "calming" -- 299
		drawSilkVeil( -- 301
			uiDraw, -- 301
			uiArt, -- 301
			"hud_fear_veil", -- 301
			bx + 126, -- 301
			subY + 6, -- 301
			260, -- 301
			30, -- 301
			frozen and PALETTE.inkWarm or PALETTE.inkWash, -- 301
			0.64 * alpha, -- 301
			-1 -- 301
		) -- 301
		texts:put( -- 302
			"xs", -- 302
			"小满 · 惊惧", -- 302
			bx + 14, -- 302
			subY + 6, -- 302
			toColor(frozen and PALETTE.crimsonCore or PALETTE.textMid), -- 302
			0, -- 302
			0.5, -- 302
			"Left", -- 302
			1, -- 302
			alpha, -- 302
			0.08 -- 302
		) -- 302
		local k = 0 -- 304
		do -- 304
			k = 0 -- 305
			while k < FEAR_MAX do -- 305
				local dx = bx + 114 + k * 20 -- 306
				local dy = subY + 6 -- 307
				local lit = k < p.escort.fear -- 308
				local dc = frozen and PALETTE.rouge or PALETTE.amber -- 309
				uiArt:tryPlace( -- 310
					"ink_enso_fine", -- 310
					"fear_ring_" .. tostring(k), -- 310
					dx, -- 310
					dy, -- 310
					14, -- 310
					14, -- 310
					{ -- 310
						color = toColor(lit and dc or PALETTE.silkLine), -- 311
						opacity = (lit and 0.92 or 0.64) * alpha, -- 311
						layer = 2 -- 311
					} -- 311
				) -- 311
				if lit then -- 311
					drawBlossomDot( -- 314
						uiInkDraw, -- 314
						uiArt, -- 314
						"fear_dot_" .. tostring(k), -- 314
						dx, -- 314
						dy, -- 314
						10, -- 314
						dc, -- 314
						0.96 * alpha, -- 314
						3 -- 314
					) -- 314
				end -- 314
				k = k + 1 -- 305
			end -- 305
		end -- 305
		if frozen then -- 305
			local pulse = 0.65 + 0.35 * math.sin(self.time * 7) -- 319
			if assistHintsEnabled then -- 319
				local calmKey = getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) -- 321
				local keyW = math.max( -- 322
					22, -- 322
					visualTextWidth(calmKey, 15) + 10 -- 322
				) -- 322
				drawSilkKeycap( -- 323
					uiInkDraw, -- 323
					texts, -- 323
					bx + 170, -- 323
					subY - 5, -- 323
					keyW, -- 323
					22, -- 323
					calmKey, -- 323
					PALETTE.rouge, -- 323
					alpha * pulse, -- 323
					true -- 323
				) -- 323
				texts:put( -- 324
					"xs", -- 324
					"轻敲安抚", -- 324
					bx + 176 + keyW, -- 324
					subY + 6, -- 324
					toColor(PALETTE.crimsonCore), -- 324
					0, -- 324
					0.5, -- 324
					"Left", -- 324
					0.8, -- 324
					alpha * pulse, -- 324
					0.08 -- 324
				) -- 324
			else -- 324
				texts:put( -- 326
					"xs", -- 326
					"受惊停步", -- 326
					bx + 172, -- 326
					subY + 6, -- 326
					toColor(PALETTE.crimsonCore), -- 326
					0, -- 326
					0.5, -- 326
					"Left", -- 326
					0.8, -- 326
					alpha * pulse, -- 326
					0.08 -- 326
				) -- 326
			end -- 326
		elseif calming then -- 326
			texts:put( -- 329
				"xs", -- 329
				"轻敲安抚中", -- 329
				bx + 172, -- 329
				subY + 6, -- 329
				toColor(PALETTE.emerald), -- 329
				0, -- 329
				0.5, -- 329
				"Left", -- 329
				0.8, -- 329
				alpha, -- 329
				0.08 -- 329
			) -- 329
		end -- 329
	end -- 329
	if not self.roguelikeUiHandled then -- 329
		local ranks = p:getStoryTalentRanks() -- 334
		if ranks ~= nil then -- 334
			local parts = {} -- 336
			if ranks.vitality > 0 then -- 336
				parts[#parts + 1] = "厚甲" .. tostring(ranks.vitality) -- 337
			end -- 337
			if ranks.focus > 0 then -- 337
				parts[#parts + 1] = "凝神" .. tostring(ranks.focus) -- 338
			end -- 338
			if ranks.guard > 0 then -- 338
				parts[#parts + 1] = "护身" .. tostring(ranks.guard) -- 339
			end -- 339
			if ranks.salvage > 0 then -- 339
				parts[#parts + 1] = "拾料" .. tostring(ranks.salvage) -- 340
			end -- 340
			if #parts > 0 then -- 340
				local subY = by - 22 -- 342
				local txt = "本领 · " .. table.concat(parts, " · ") -- 343
				drawSilkVeil( -- 344
					uiDraw, -- 344
					uiArt, -- 344
					"hud_talent_ranks_veil", -- 344
					bx + 126, -- 344
					subY + 6, -- 344
					260, -- 344
					26, -- 344
					PALETTE.inkWash, -- 344
					0.56 * alpha, -- 344
					-1 -- 344
				) -- 344
				texts:put( -- 345
					"xs", -- 345
					txt, -- 345
					bx + 14, -- 345
					subY + 6, -- 345
					toColor(PALETTE.amberCore), -- 345
					0, -- 345
					0.5, -- 345
					"Left", -- 345
					0.8, -- 345
					alpha, -- 345
					0.08 -- 345
				) -- 345
			end -- 345
		elseif p.isCampaign and p.room.campaign ~= nil and (p.room.campaign.chapter == "S" or p.room.campaign.chapter == "C") then -- 345
			local inv = p.run.inventory -- 348
			local items = {} -- 349
			if inv.shield > 0 then -- 349
				items[#items + 1] = "残盾" .. tostring(inv.shield) -- 350
			end -- 350
			if inv.wedge > 0 then -- 350
				items[#items + 1] = "木楔" .. tostring(inv.wedge) -- 351
			end -- 351
			if inv.ammo > 0 then -- 351
				items[#items + 1] = "弹包" .. tostring(inv.ammo) -- 352
			end -- 352
			if inv.scrap > 0 then -- 352
				items[#items + 1] = "木料" .. tostring(inv.scrap) -- 353
			end -- 353
			local companionText = p.run.joined and "小满同行" or "小满等待" -- 354
			local summary = #items > 0 and (companionText .. " · ") .. table.concat(items, " ") or companionText -- 355
			local subY = by - 22 -- 356
			drawSilkVeil( -- 357
				uiDraw, -- 357
				uiArt, -- 357
				"hud_camp_veil", -- 357
				bx + 126, -- 357
				subY + 6, -- 357
				260, -- 357
				26, -- 357
				PALETTE.inkWash, -- 357
				0.54 * alpha, -- 357
				-1 -- 357
			) -- 357
			texts:put( -- 358
				"xs", -- 358
				summary, -- 358
				bx + 14, -- 358
				subY + 6, -- 358
				toColor(p.run.joined and PALETTE.cyanCore or PALETTE.amberCore), -- 358
				0, -- 358
				0.5, -- 358
				"Left", -- 358
				0.8, -- 358
				alpha, -- 358
				0.08 -- 358
			) -- 358
		end -- 358
	end -- 358
end -- 219
function HudRenderer.prototype.drawChildStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 363
	local bx = 28 + safe.left -- 376
	local by = h - 68 - safe.top -- 377
	local alert = p.scavChase or p.dogState == "chase" or p.dogState == "ear" or p.scavSee > 0 -- 378
	local hiddenInBrush = p.inBrushCover and not alert -- 379
	local leadCol = alert and PALETTE.rouge or ((p.player.crouch or hiddenInBrush) and PALETTE.emerald or PALETTE.amberCore) -- 380
	drawSilkVeil( -- 382
		uiDraw, -- 382
		uiArt, -- 382
		"hud_child_veil", -- 382
		bx + 144, -- 382
		by + 22, -- 382
		316, -- 382
		48, -- 382
		alert and PALETTE.inkWarm or PALETTE.inkWash, -- 382
		0.58 * alpha, -- 382
		-1 -- 382
	) -- 382
	texts:put( -- 383
		"md", -- 383
		alert and "危" or (hiddenInBrush and "隐" or "满"), -- 383
		bx + 16, -- 383
		by + 22, -- 383
		toColor(leadCol), -- 383
		0.5, -- 383
		0.5, -- 383
		"Center", -- 383
		0, -- 383
		alpha, -- 383
		0.1 -- 383
	) -- 383
	uiInkDraw:drawSegment( -- 384
		Vec2(bx + 32, by + 7), -- 384
		Vec2(bx + 32, by + 37), -- 384
		0.8, -- 384
		toColor(PALETTE.silkDim, 130 * alpha) -- 384
	) -- 384
	texts:put( -- 385
		"xs", -- 385
		"小满 · 潜行", -- 385
		bx + 44, -- 385
		by + 33, -- 385
		toColor(PALETTE.amberCore), -- 385
		0, -- 385
		0.5, -- 385
		"Left", -- 385
		1.4, -- 385
		alpha, -- 385
		0.08 -- 385
	) -- 385
	local posture = assistHintsEnabled and "轻步前行 · 保持隐蔽" or "轻步前行" -- 387
	local col = PALETTE.textMid -- 388
	if alert then -- 388
		posture = (p.scavChase or p.dogState == "chase") and (assistHintsEnabled and "已被发现 · 速寻隐蔽" or "已被发现") or (assistHintsEnabled and "引起警觉 · 停步蹲伏" or "引起警觉") -- 390
		col = PALETTE.crimsonCore -- 393
	elseif hiddenInBrush then -- 393
		posture = assistHintsEnabled and "草丛隐蔽 · 猎犬难察" or "草丛隐蔽" -- 395
		col = PALETTE.emerald -- 396
	elseif p.player.crouch then -- 396
		posture = assistHintsEnabled and "低姿伏行 · 匿迹于影" or "低姿伏行" -- 398
		col = PALETTE.emerald -- 399
	elseif p.hasBottle then -- 399
		posture = assistHintsEnabled and getActiveTarget():adaptHintSentence(inputMode == "kbm" and "手持陶瓶 · 按住 [F] 或左键瞄投" or "手持陶瓶 · 按住 [F] 瞄投", inputMode, gamepadLayout) or "手持陶瓶" -- 401
		col = PALETTE.amberCore -- 408
	end -- 408
	texts:put( -- 410
		"xs", -- 410
		posture, -- 410
		bx + 44, -- 410
		by + 12, -- 410
		toColor(col), -- 410
		0, -- 410
		0.5, -- 410
		"Left", -- 410
		0.6, -- 410
		alpha, -- 410
		0.08 -- 410
	) -- 410
end -- 363
function HudRenderer.prototype.drawChapterBadge(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, inputMode, safe, touchOverlayVisible, pointerUi, pointerInside, pauseAvoidUi) -- 413
	if pointerInside == nil then -- 413
		pointerInside = false -- 426
	end -- 426
	if pauseAvoidUi == nil then -- 426
		pauseAvoidUi = 0 -- 427
	end -- 427
	local theme = themeOf(p.room.key) -- 429
	local rx = w - 32 - safe.right - pauseAvoidUi -- 430
	local cy = h - 44 - safe.top -- 431
	local pauseTip = inputMode == "gamepad" and "START 暂歇" or "Esc / 点击 暂歇" -- 432
	local box = self:getChapterPauseRect(w, h, safe, touchOverlayVisible) -- 433
	local hover = inputMode == "kbm" and not touchOverlayVisible and pointerInside and pointerUi ~= nil and box.width > 0 and box:containsPoint(pointerUi) -- 434
	drawSilkVeil( -- 437
		uiDraw, -- 437
		uiArt, -- 437
		"hud_chap_veil", -- 437
		rx - 82, -- 437
		cy, -- 437
		240, -- 437
		44, -- 437
		hover and PALETTE.inkWarm or PALETTE.inkWash, -- 437
		(hover and 0.72 or 0.44) * alpha, -- 437
		-1 -- 437
	) -- 437
	if hover then -- 437
		uiInkDraw:drawRect( -- 439
			box, -- 439
			Color(0, 0, 0, 0), -- 439
			0.9, -- 439
			toColor(PALETTE.amber, 175 * alpha) -- 439
		) -- 439
	end -- 439
	texts:put( -- 441
		"xs", -- 441
		(theme.numeralZh .. " · ") .. theme.titleZh, -- 441
		rx, -- 441
		touchOverlayVisible and cy or cy + 9, -- 441
		toColor(PALETTE.textBright), -- 441
		1, -- 441
		0.5, -- 441
		"Right", -- 441
		1.2, -- 441
		alpha, -- 441
		0.08 -- 441
	) -- 441
	if not touchOverlayVisible then -- 441
		texts:put( -- 443
			"xs", -- 443
			pauseTip, -- 443
			rx, -- 443
			cy - 11, -- 443
			toColor(hover and PALETTE.amberCore or PALETTE.textDim), -- 443
			1, -- 443
			0.5, -- 443
			"Right", -- 443
			1, -- 443
			(hover and 0.98 or 0.78) * alpha, -- 443
			0.08 -- 443
		) -- 443
	end -- 443
end -- 413
function HudRenderer.prototype.drawContextualObjective(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 447
	local touchMode = inputMode == "touch" -- 461
	local talentOffers = p:getStoryTalentOffers() -- 462
	if not self.roguelikeUiHandled and #talentOffers > 0 and not p.craftBench.active and not p.reloadOpen then -- 462
		local boxes = self:talentCardRects( -- 464
			w, -- 464
			h, -- 464
			#talentOffers, -- 464
			touchMode, -- 464
			safe.top -- 464
		) -- 464
		local cx = w * 0.5 -- 465
		local titleY = h - 54 - safe.top -- 466
		local talentHint = inputMode == "gamepad" and "护送本领三选一 · LB/RB 择项 · L3 确认或点选" or (touchMode and "护送本领三选一 · 轻触卡面习得" or "护送本领三选一 · 按 1 / 2 / 3 或点击习得") -- 467
		drawSilkVeil( -- 472
			uiDraw, -- 472
			uiArt, -- 472
			"hud_talent_head_veil", -- 472
			cx, -- 472
			titleY, -- 472
			410, -- 472
			26, -- 472
			PALETTE.inkWash, -- 472
			0.72 * alpha, -- 472
			-1 -- 472
		) -- 472
		drawHairline( -- 473
			uiInkDraw, -- 473
			uiArt, -- 473
			"hud_talent_head_line", -- 473
			cx, -- 473
			titleY + 13, -- 473
			330, -- 473
			PALETTE.amber, -- 473
			0.52 * alpha, -- 473
			true, -- 473
			2 -- 473
		) -- 473
		texts:put( -- 474
			"xs", -- 474
			talentHint, -- 474
			cx, -- 474
			titleY, -- 474
			toColor(PALETTE.amberCore), -- 474
			0.5, -- 474
			0.5, -- 474
			"Center", -- 474
			1.2, -- 474
			alpha, -- 474
			0.08 -- 474
		) -- 474
		local ti = 0 -- 476
		do -- 476
			ti = 0 -- 477
			while ti < #talentOffers do -- 477
				local box = boxes[ti + 1] -- 478
				local bx = box.x -- 479
				local by = box.y -- 480
				local bh = box.height -- 481
				local cy = by + bh * 0.5 -- 482
				local gpFocus = inputMode == "gamepad" and ti == self.talentSelected -- 483
				local borderCol = gpFocus and PALETTE.rouge or PALETTE.amber -- 484
				uiDraw:drawRect( -- 485
					box, -- 486
					toColor( -- 487
						gpFocus and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 487
						math.floor((gpFocus and 235 or 215) * alpha + 0.5) -- 487
					), -- 487
					gpFocus and 1.5 or 0.9, -- 488
					toColor( -- 489
						borderCol, -- 489
						math.floor((gpFocus and 235 or 185) * alpha + 0.5) -- 489
					) -- 489
				) -- 489
				if inputMode == "kbm" then -- 489
					drawSilkKeycap( -- 492
						uiInkDraw, -- 492
						texts, -- 492
						bx + 8, -- 492
						cy - 11, -- 492
						22, -- 492
						22, -- 492
						"" .. tostring(ti + 1), -- 492
						borderCol, -- 492
						alpha, -- 492
						true -- 492
					) -- 492
					texts:put( -- 493
						"xs", -- 493
						talentNames[talentOffers[ti + 1]], -- 493
						bx + 38, -- 493
						cy, -- 493
						toColor(PALETTE.textBright), -- 493
						0, -- 493
						0.5, -- 493
						"Left", -- 493
						0.6, -- 493
						alpha, -- 493
						0.08 -- 493
					) -- 493
				else -- 493
					drawBlossomDot( -- 495
						uiInkDraw, -- 495
						uiArt, -- 495
						"hud_talent_dot_" .. tostring(ti), -- 495
						bx + 18, -- 495
						cy, -- 495
						gpFocus and 12 or 8, -- 495
						borderCol, -- 495
						alpha, -- 495
						4 -- 495
					) -- 495
					texts:put( -- 496
						"xs", -- 496
						talentNames[talentOffers[ti + 1]], -- 496
						bx + 34, -- 496
						cy, -- 496
						toColor(PALETTE.textBright), -- 496
						0, -- 496
						0.5, -- 496
						"Left", -- 496
						0.6, -- 496
						alpha, -- 496
						0.08 -- 496
					) -- 496
				end -- 496
				ti = ti + 1 -- 477
			end -- 477
		end -- 477
	end -- 477
	if p.room.key == "gate" and p.room.story ~= nil and p.room.story.gate ~= nil then -- 477
		local g = p.room.story.gate -- 505
		if p.phase == "gate-wait" or p.phase == "gate-hand" then -- 505
			local bw = 400 -- 507
			local cx = w * 0.5 -- 508
			local by = h - 64 - safe.top -- 509
			local tied = p.phase == "gate-hand" -- 510
			local ratio = tied and 1 or math.max( -- 511
				0, -- 511
				math.min( -- 511
					1, -- 511
					p.handTicks / math.max(1, p.handNeedTicks) -- 511
				) -- 511
			) -- 511
			local holdInteractKey = getActiveTarget():adaptWorldKeyTag("按住 E", inputMode, gamepadLayout) -- 512
			local reholdInteractKey = getActiveTarget():adaptWorldKeyTag("松开再按住 E", inputMode, gamepadLayout) -- 513
			local label = tied and "我们走吧。" or (p.handTicks > 0 and (("牵起小满 · " .. tostring(p.handTicks)) .. " / ") .. tostring(p.handNeedTicks) or (p.handArmed and holdInteractKey .. " · 把手伸给她" or reholdInteractKey .. " · 把手伸给她")) -- 514
			drawSilkVeil( -- 518
				uiDraw, -- 518
				uiArt, -- 518
				"hud_hand_veil", -- 518
				cx, -- 518
				by + 18, -- 518
				bw + 90, -- 518
				48, -- 518
				PALETTE.inkWash, -- 518
				0.76 * alpha, -- 518
				-1 -- 518
			) -- 518
			drawHairline( -- 519
				uiInkDraw, -- 519
				uiArt, -- 519
				"hud_hand_top", -- 519
				cx, -- 519
				by + 39, -- 519
				bw - 20, -- 519
				PALETTE.amber, -- 519
				0.55 * alpha, -- 519
				false, -- 519
				2 -- 519
			) -- 519
			texts:put( -- 520
				"xs", -- 520
				label, -- 520
				cx, -- 520
				by + 26, -- 520
				toColor(PALETTE.textBright), -- 520
				0.5, -- 520
				0.5, -- 520
				"Center", -- 520
				1.8, -- 520
				alpha, -- 520
				0.08 -- 520
			) -- 520
			local pbw = bw - 80 -- 522
			local pbx = cx - pbw * 0.5 -- 523
			local pby = by + 9 -- 524
			uiInkDraw:drawSegment( -- 525
				Vec2(pbx, pby), -- 525
				Vec2(pbx + pbw, pby), -- 525
				1.4, -- 525
				toColor(PALETTE.silkDim, 115 * alpha) -- 525
			) -- 525
			if ratio > 0.002 then -- 525
				uiInkDraw:drawSegment( -- 527
					Vec2(pbx, pby), -- 527
					Vec2(pbx + pbw * ratio, pby), -- 527
					2.8, -- 527
					toColor(PALETTE.amber, 230 * alpha) -- 527
				) -- 527
				uiInkDraw:drawSegment( -- 528
					Vec2(pbx, pby), -- 528
					Vec2(pbx + pbw * ratio, pby), -- 528
					1, -- 528
					toColor(PALETTE.amberCore, 165 * alpha) -- 528
				) -- 528
			end -- 528
			uiArt:tryPlace( -- 530
				"ink_enso_fine", -- 530
				"hand_knock_1", -- 530
				pbx + pbw * 0.62, -- 530
				pby, -- 530
				11, -- 530
				11, -- 530
				{ -- 530
					color = toColor(PALETTE.amber), -- 531
					opacity = (p.knocks >= 1 and 0.9 or 0.45) * alpha, -- 531
					layer = 3 -- 531
				} -- 531
			) -- 531
			uiArt:tryPlace( -- 533
				"ink_enso_fine", -- 533
				"hand_knock_2", -- 533
				pbx + pbw * 0.72, -- 533
				pby, -- 533
				11, -- 533
				11, -- 533
				{ -- 533
					color = toColor(PALETTE.amber), -- 534
					opacity = (p.knocks >= 2 and 0.9 or 0.45) * alpha, -- 534
					layer = 3 -- 534
				} -- 534
			) -- 534
		end -- 534
		if p.phase == "gate-hold" or p.phase == "gate-idle" then -- 534
			local bw = 400 -- 538
			local cx = w * 0.5 -- 539
			local by = h - 64 - safe.top -- 540
			local ratio = math.max( -- 541
				0, -- 541
				math.min( -- 541
					1, -- 541
					p.gateTick / math.max(1, g.holdTicks) -- 541
				) -- 541
			) -- 541
			local secLeft = math.max(0, (g.holdTicks - p.gateTick) / 60) -- 542
			local secStr = __TS__NumberToFixed(secLeft, 1) -- 543
			drawSilkVeil( -- 545
				uiDraw, -- 545
				uiArt, -- 545
				"hud_gate_veil", -- 545
				cx, -- 545
				by + 18, -- 545
				bw + 90, -- 545
				48, -- 545
				PALETTE.inkWash, -- 545
				0.76 * alpha, -- 545
				-1 -- 545
			) -- 545
			drawHairline( -- 546
				uiInkDraw, -- 546
				uiArt, -- 546
				"hud_gate_top", -- 546
				cx, -- 546
				by + 39, -- 546
				bw - 20, -- 546
				PALETTE.rougeSoft, -- 546
				0.55 * alpha, -- 546
				false, -- 546
				2 -- 546
			) -- 546
			local idleNeedConfirmLabel = assistHintsEnabled and getActiveTarget():adaptHintSentence( -- 548
				p:isNearGateWinchZone() and "绞盘待命 · 按 [E] 重新守门" or "回左侧绞盘 · 按 [E] 重新守门", -- 550
				inputMode, -- 551
				gamepadLayout -- 552
			) or (p:isNearGateWinchZone() and "绞盘待命" or "回左侧绞盘") -- 552
			local idleReadyLabel = p:isGatePartnerReady() and (p:isNearGateWinchZone() and (assistHintsEnabled and getActiveTarget():adaptHintSentence("小满已就位 · 走入中道或按 [E] 启守", inputMode, gamepadLayout) or "小满已就位 · 绞盘启守") or "小满已就位 · 速回左侧绞盘") or "待小满就位 · 守在左侧绞盘" -- 555
			local label = p.phase == "gate-idle" and (p.gateNeedConfirm and idleNeedConfirmLabel or idleReadyLabel) or ("城门死守 · 余 " .. secStr) .. " 秒" -- 562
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
					toColor(PALETTE.rouge, 230 * alpha) -- 572
				) -- 572
				uiInkDraw:drawSegment( -- 573
					Vec2(pbx, pby), -- 573
					Vec2(pbx + pbw * ratio, pby), -- 573
					1, -- 573
					toColor(PALETTE.crimsonCore, 165 * alpha) -- 573
				) -- 573
			end -- 573
			local waves = {0, 540 / 2700, 900 / 2700, 1500 / 2700} -- 575
			local k = 0 -- 576
			do -- 576
				k = 0 -- 577
				while k < #waves do -- 577
					local wx = pbx + pbw * waves[k + 1] -- 578
					local passed = p.gateSpawned > k -- 579
					if passed then -- 579
						drawBlossomDot( -- 581
							uiInkDraw, -- 581
							uiArt, -- 581
							"gate_wave_" .. tostring(k), -- 581
							wx, -- 581
							pby, -- 581
							10, -- 581
							PALETTE.moonPale, -- 581
							0.92 * alpha, -- 581
							3 -- 581
						) -- 581
					else -- 581
						uiArt:tryPlace( -- 583
							"ink_enso_fine", -- 583
							"gate_wave_" .. tostring(k), -- 583
							wx, -- 583
							pby, -- 583
							11, -- 583
							11, -- 583
							{ -- 583
								color = toColor(PALETTE.rouge), -- 584
								opacity = 0.84 * alpha, -- 584
								layer = 3 -- 584
							} -- 584
						) -- 584
					end -- 584
					k = k + 1 -- 577
				end -- 577
			end -- 577
		end -- 577
		return -- 589
	end -- 589
end -- 447
function HudRenderer.prototype.drawWorldPrompts(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, prompts, cam, alpha, uiScale, safe, clickMode, inputMode, pointerUi, pointerInside) -- 594
	if clickMode == nil then -- 594
		clickMode = "none" -- 605
	end -- 605
	if inputMode == nil then -- 605
		inputMode = "kbm" -- 606
	end -- 606
	if pointerInside == nil then -- 606
		pointerInside = false -- 608
	end -- 608
	local bob = math.sin(self.time * 3.4) * 2.8 -- 610
	local viewW = cam.viewW / uiScale -- 611
	local viewH = cam.viewH / uiScale -- 612
	local i = 0 -- 613
	do -- 613
		i = 0 -- 614
		while i < #prompts do -- 614
			local pr = prompts[i + 1] -- 615
			local keyW = math.max( -- 616
				24, -- 616
				visualTextWidth(pr.keyTag, 15) + 16 -- 616
			) -- 616
			local labelW = visualTextWidth(pr.label, 15) -- 617
			local pillW = keyW + labelW + 24 -- 618
			local padX = math.max(115, pillW * 0.5 + 24) -- 619
			local point = cam:worldToScreen(pr.x, pr.y) -- 620
			local sx = math.max( -- 621
				padX + safe.left, -- 621
				math.min(viewW - padX - safe.right, point.x / uiScale) -- 621
			) -- 621
			local sy = math.max( -- 622
				96 + safe.bottom, -- 622
				math.min(viewH - 110 - safe.top, point.y / uiScale + bob) -- 622
			) -- 622
			local px = sx - pillW * 0.5 -- 624
			local py = sy - 12 -- 625
			local pillRect = Rect(px - 10, py - 5, pillW + 20, 34) -- 626
			local hover = i == 0 and clickMode ~= "none" and inputMode == "kbm" and pointerInside and pointerUi ~= nil and pillRect:containsPoint(pointerUi) -- 627
			if i == 0 and clickMode ~= "none" then -- 627
				self.lastInteractPromptRect = pillRect -- 630
				self.lastInteractPromptMode = clickMode -- 631
			end -- 631
			local accent = hover and PALETTE.amberCore or (pr.urgent and PALETTE.rouge or PALETTE.silkLine) -- 633
			uiInkDraw:drawSegment( -- 635
				Vec2(sx, sy - 14), -- 635
				Vec2(sx, sy - 27), -- 635
				0.8, -- 635
				toColor(accent, 135 * alpha) -- 635
			) -- 635
			drawBlossomDot( -- 636
				uiInkDraw, -- 636
				uiArt, -- 636
				"wp_anchor_" .. tostring(i), -- 636
				sx, -- 636
				sy - 28, -- 636
				7, -- 636
				accent, -- 636
				0.85 * alpha, -- 636
				3 -- 636
			) -- 636
			drawSilkVeil( -- 638
				uiDraw, -- 638
				uiArt, -- 638
				"wp_bg_" .. tostring(i), -- 638
				sx, -- 638
				py + 12, -- 638
				pillW + 40, -- 638
				32, -- 638
				hover and PALETTE.inkWarm or PALETTE.inkWash, -- 638
				(hover and 0.9 or 0.78) * alpha, -- 638
				0 -- 638
			) -- 638
			if hover then -- 638
				uiInkDraw:drawRect( -- 640
					pillRect, -- 640
					Color(0, 0, 0, 0), -- 640
					1, -- 640
					toColor(PALETTE.amberCore, 210 * alpha) -- 640
				) -- 640
			end -- 640
			drawHairline( -- 642
				uiInkDraw, -- 642
				uiArt, -- 642
				"wp_line_" .. tostring(i), -- 642
				sx, -- 642
				py + 24, -- 642
				pillW + 4, -- 642
				accent, -- 642
				(hover and 0.78 or 0.45) * alpha, -- 642
				false, -- 642
				2 -- 642
			) -- 642
			drawSilkKeycap( -- 643
				uiInkDraw, -- 643
				texts, -- 643
				px + 2, -- 643
				py + 2, -- 643
				keyW, -- 643
				20, -- 643
				pr.keyTag, -- 643
				accent, -- 643
				alpha, -- 643
				pr.urgent or hover -- 643
			) -- 643
			texts:put( -- 644
				"xs", -- 644
				pr.label, -- 644
				px + keyW + 12, -- 644
				py + 12, -- 644
				toColor(hover and PALETTE.amberCore or PALETTE.textBright), -- 644
				0, -- 644
				0.5, -- 644
				"Left", -- 644
				0.8, -- 644
				alpha, -- 644
				0.08 -- 644
			) -- 644
			local isHoldPrompt = i == 0 and clickMode == "hold" or pr.progress ~= nil and pr.progress > 0.005 -- 647
			if isHoldPrompt then -- 647
				local barW = pillW + 8 -- 649
				local barH = 4 -- 650
				local barX = sx - barW * 0.5 -- 651
				local barY = py - 5 -- 652
				local prog = math.max( -- 653
					0, -- 653
					math.min(1, pr.progress or 0) -- 653
				) -- 653
				uiDraw:drawRect( -- 654
					Rect(barX, barY, barW, barH), -- 654
					Color( -- 654
						14, -- 654
						18, -- 654
						26, -- 654
						math.floor(215 * alpha + 0.5) -- 654
					), -- 654
					0.7, -- 654
					toColor(PALETTE.amber, 145 * alpha) -- 654
				) -- 654
				if prog > 0.005 then -- 654
					local fillW = math.max(4, barW * prog) -- 656
					uiDraw:drawRect( -- 657
						Rect(barX, barY, fillW, barH), -- 657
						toColor(PALETTE.amberCore, 245 * alpha) -- 657
					) -- 657
					fillRadialGlow( -- 658
						uiGlow, -- 659
						barX + fillW, -- 660
						barY + barH * 0.5, -- 661
						18, -- 662
						8, -- 663
						toColor(PALETTE.amberCore, 135 * alpha), -- 664
						Color(PALETTE.amberCore.r, PALETTE.amberCore.g, PALETTE.amberCore.b, 0), -- 665
						10 -- 666
					) -- 666
				end -- 666
			end -- 666
			i = i + 1 -- 614
		end -- 614
	end -- 614
end -- 594
function HudRenderer.prototype.drawReticle(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, uiScale, touchMode) -- 673
	local mx = p.aimX / uiScale -- 683
	local my = p.aimY / uiScale -- 684
	if mx <= 0 and my <= 0 then -- 684
		return -- 686
	end -- 686
	if p.childMode then -- 686
		local aiming = p.room.key == "village" and p.hasBottle -- 690
		if touchMode and (not aiming or p.aimHold <= 0) then -- 690
			return -- 692
		end -- 692
		local col = aiming and PALETTE.amberCore or PALETTE.silkDim -- 694
		uiInkDraw:drawDot( -- 695
			Vec2(mx, my), -- 695
			aiming and 2 or 1.6, -- 695
			toColor(col, aiming and 215 or 120) -- 695
		) -- 695
		if aiming then -- 695
			local sz = p.aimHold > 0 and 32 or 24 -- 697
			uiArt:tryPlace( -- 698
				"ink_enso_fine", -- 698
				"reticle_child", -- 698
				mx, -- 698
				my, -- 698
				sz, -- 698
				sz, -- 698
				{ -- 698
					color = toColor(PALETTE.amberCore), -- 699
					opacity = 0.82, -- 699
					angle = self.time * 24, -- 699
					layer = 5 -- 699
				} -- 699
			) -- 699
		end -- 699
		return -- 702
	end -- 702
	local wAim = cam:screenToWorld(p.aimX, p.aimY) -- 705
	local onEnemy = false -- 706
	local i = 0 -- 707
	do -- 707
		i = 0 -- 708
		while i < #p.enemies do -- 708
			local e = p.enemies[i + 1] -- 709
			local ey = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 710
			if e.alive and math.abs(wAim.x - e.x) <= e.w * 0.85 and wAim.y >= ey - 6 and wAim.y <= ey + e.h + 6 then -- 710
				onEnemy = true -- 712
			end -- 712
			i = i + 1 -- 708
		end -- 708
	end -- 708
	local col = onEnemy and PALETTE.rouge or PALETTE.textBright -- 716
	local gap = (onEnemy and 5.5 or 7) + vfx.crosshairKick * 0.72 -- 717
	local arm = onEnemy and 8.5 or 9.5 -- 718
	local bg = Color(10, 12, 18, 160) -- 719
	uiInkDraw:drawSegment( -- 721
		Vec2(mx - gap - arm, my), -- 721
		Vec2(mx - gap, my), -- 721
		2.1, -- 721
		bg -- 721
	) -- 721
	uiInkDraw:drawSegment( -- 722
		Vec2(mx + gap, my), -- 722
		Vec2(mx + gap + arm, my), -- 722
		2.1, -- 722
		bg -- 722
	) -- 722
	uiInkDraw:drawSegment( -- 723
		Vec2(mx, my - gap - arm), -- 723
		Vec2(mx, my - gap), -- 723
		2.1, -- 723
		bg -- 723
	) -- 723
	uiInkDraw:drawSegment( -- 724
		Vec2(mx, my + gap), -- 724
		Vec2(mx, my + gap + arm), -- 724
		2.1, -- 724
		bg -- 724
	) -- 724
	uiInkDraw:drawSegment( -- 726
		Vec2(mx - gap - arm, my), -- 726
		Vec2(mx - gap, my), -- 726
		1.1, -- 726
		toColor(col, 230) -- 726
	) -- 726
	uiInkDraw:drawSegment( -- 727
		Vec2(mx + gap, my), -- 727
		Vec2(mx + gap + arm, my), -- 727
		1.1, -- 727
		toColor(col, 230) -- 727
	) -- 727
	uiInkDraw:drawSegment( -- 728
		Vec2(mx, my - gap - arm), -- 728
		Vec2(mx, my - gap), -- 728
		1.1, -- 728
		toColor(col, 230) -- 728
	) -- 728
	uiInkDraw:drawSegment( -- 729
		Vec2(mx, my + gap), -- 729
		Vec2(mx, my + gap + arm), -- 729
		1.1, -- 729
		toColor(col, 230) -- 729
	) -- 729
	uiInkDraw:drawDot( -- 730
		Vec2(mx, my), -- 730
		1.8, -- 730
		toColor(onEnemy and PALETTE.crimsonCore or PALETTE.textBright, 240) -- 730
	) -- 730
	if onEnemy then -- 730
		local sz = 30 + math.sin(self.time * 11) * 1.8 -- 733
		uiArt:tryPlace( -- 734
			"ink_enso_fine", -- 734
			"reticle_lock", -- 734
			mx, -- 734
			my, -- 734
			sz, -- 734
			sz, -- 734
			{ -- 734
				color = toColor(PALETTE.rouge), -- 735
				opacity = 0.88, -- 735
				angle = self.time * 38, -- 735
				layer = 5 -- 735
			} -- 735
		) -- 735
		fillRadialGlow( -- 737
			uiGlow, -- 737
			mx, -- 737
			my, -- 737
			16, -- 737
			16, -- 737
			toColor(PALETTE.rouge, 30), -- 737
			Color(182, 58, 56, 0), -- 737
			10 -- 737
		) -- 737
	end -- 737
end -- 673
return ____exports -- 673