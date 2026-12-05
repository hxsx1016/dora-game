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
	local leadCol = alert and PALETTE.rouge or (p.player.crouch and PALETTE.emerald or PALETTE.amberCore) -- 379
	drawSilkVeil( -- 381
		uiDraw, -- 381
		uiArt, -- 381
		"hud_child_veil", -- 381
		bx + 144, -- 381
		by + 22, -- 381
		316, -- 381
		48, -- 381
		alert and PALETTE.inkWarm or PALETTE.inkWash, -- 381
		0.58 * alpha, -- 381
		-1 -- 381
	) -- 381
	texts:put( -- 382
		"md", -- 382
		alert and "危" or "满", -- 382
		bx + 16, -- 382
		by + 22, -- 382
		toColor(leadCol), -- 382
		0.5, -- 382
		0.5, -- 382
		"Center", -- 382
		0, -- 382
		alpha, -- 382
		0.1 -- 382
	) -- 382
	uiInkDraw:drawSegment( -- 383
		Vec2(bx + 32, by + 7), -- 383
		Vec2(bx + 32, by + 37), -- 383
		0.8, -- 383
		toColor(PALETTE.silkDim, 130 * alpha) -- 383
	) -- 383
	texts:put( -- 384
		"xs", -- 384
		"小满 · 潜行", -- 384
		bx + 44, -- 384
		by + 33, -- 384
		toColor(PALETTE.amberCore), -- 384
		0, -- 384
		0.5, -- 384
		"Left", -- 384
		1.4, -- 384
		alpha, -- 384
		0.08 -- 384
	) -- 384
	local posture = assistHintsEnabled and "轻步前行 · 保持隐蔽" or "轻步前行" -- 386
	local col = PALETTE.textMid -- 387
	if alert then -- 387
		posture = (p.scavChase or p.dogState == "chase") and (assistHintsEnabled and "已被发现 · 速寻隐蔽" or "已被发现") or (assistHintsEnabled and "引起警觉 · 停步蹲伏" or "引起警觉") -- 389
		col = PALETTE.crimsonCore -- 392
	elseif p.player.crouch then -- 392
		posture = assistHintsEnabled and "低姿伏行 · 匿迹于影" or "低姿伏行" -- 394
		col = PALETTE.emerald -- 395
	elseif p.hasBottle then -- 395
		posture = assistHintsEnabled and getActiveTarget():adaptHintSentence(inputMode == "kbm" and "手持陶瓶 · 按住 [F] 或左键瞄投" or "手持陶瓶 · 按住 [F] 瞄投", inputMode, gamepadLayout) or "手持陶瓶" -- 397
		col = PALETTE.amberCore -- 404
	end -- 404
	texts:put( -- 406
		"xs", -- 406
		posture, -- 406
		bx + 44, -- 406
		by + 12, -- 406
		toColor(col), -- 406
		0, -- 406
		0.5, -- 406
		"Left", -- 406
		0.6, -- 406
		alpha, -- 406
		0.08 -- 406
	) -- 406
end -- 363
function HudRenderer.prototype.drawChapterBadge(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, inputMode, safe, touchOverlayVisible, pointerUi, pointerInside, pauseAvoidUi) -- 409
	if pointerInside == nil then -- 409
		pointerInside = false -- 422
	end -- 422
	if pauseAvoidUi == nil then -- 422
		pauseAvoidUi = 0 -- 423
	end -- 423
	local theme = themeOf(p.room.key) -- 425
	local rx = w - 32 - safe.right - pauseAvoidUi -- 426
	local cy = h - 44 - safe.top -- 427
	local pauseTip = inputMode == "gamepad" and "START 暂歇" or "Esc / 点击 暂歇" -- 428
	local box = self:getChapterPauseRect(w, h, safe, touchOverlayVisible) -- 429
	local hover = inputMode == "kbm" and not touchOverlayVisible and pointerInside and pointerUi ~= nil and box.width > 0 and box:containsPoint(pointerUi) -- 430
	drawSilkVeil( -- 433
		uiDraw, -- 433
		uiArt, -- 433
		"hud_chap_veil", -- 433
		rx - 82, -- 433
		cy, -- 433
		240, -- 433
		44, -- 433
		hover and PALETTE.inkWarm or PALETTE.inkWash, -- 433
		(hover and 0.72 or 0.44) * alpha, -- 433
		-1 -- 433
	) -- 433
	if hover then -- 433
		uiInkDraw:drawRect( -- 435
			box, -- 435
			Color(0, 0, 0, 0), -- 435
			0.9, -- 435
			toColor(PALETTE.amber, 175 * alpha) -- 435
		) -- 435
	end -- 435
	texts:put( -- 437
		"xs", -- 437
		(theme.numeralZh .. " · ") .. theme.titleZh, -- 437
		rx, -- 437
		touchOverlayVisible and cy or cy + 9, -- 437
		toColor(PALETTE.textBright), -- 437
		1, -- 437
		0.5, -- 437
		"Right", -- 437
		1.2, -- 437
		alpha, -- 437
		0.08 -- 437
	) -- 437
	if not touchOverlayVisible then -- 437
		texts:put( -- 439
			"xs", -- 439
			pauseTip, -- 439
			rx, -- 439
			cy - 11, -- 439
			toColor(hover and PALETTE.amberCore or PALETTE.textDim), -- 439
			1, -- 439
			0.5, -- 439
			"Right", -- 439
			1, -- 439
			(hover and 0.98 or 0.78) * alpha, -- 439
			0.08 -- 439
		) -- 439
	end -- 439
end -- 409
function HudRenderer.prototype.drawContextualObjective(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 443
	local touchMode = inputMode == "touch" -- 457
	local talentOffers = p:getStoryTalentOffers() -- 458
	if not self.roguelikeUiHandled and #talentOffers > 0 and not p.craftBench.active and not p.reloadOpen then -- 458
		local boxes = self:talentCardRects( -- 460
			w, -- 460
			h, -- 460
			#talentOffers, -- 460
			touchMode, -- 460
			safe.top -- 460
		) -- 460
		local cx = w * 0.5 -- 461
		local titleY = h - 54 - safe.top -- 462
		local talentHint = inputMode == "gamepad" and "护送本领三选一 · LB/RB 择项 · L3 确认或点选" or (touchMode and "护送本领三选一 · 轻触卡面习得" or "护送本领三选一 · 按 1 / 2 / 3 或点击习得") -- 463
		drawSilkVeil( -- 468
			uiDraw, -- 468
			uiArt, -- 468
			"hud_talent_head_veil", -- 468
			cx, -- 468
			titleY, -- 468
			410, -- 468
			26, -- 468
			PALETTE.inkWash, -- 468
			0.72 * alpha, -- 468
			-1 -- 468
		) -- 468
		drawHairline( -- 469
			uiInkDraw, -- 469
			uiArt, -- 469
			"hud_talent_head_line", -- 469
			cx, -- 469
			titleY + 13, -- 469
			330, -- 469
			PALETTE.amber, -- 469
			0.52 * alpha, -- 469
			true, -- 469
			2 -- 469
		) -- 469
		texts:put( -- 470
			"xs", -- 470
			talentHint, -- 470
			cx, -- 470
			titleY, -- 470
			toColor(PALETTE.amberCore), -- 470
			0.5, -- 470
			0.5, -- 470
			"Center", -- 470
			1.2, -- 470
			alpha, -- 470
			0.08 -- 470
		) -- 470
		local ti = 0 -- 472
		do -- 472
			ti = 0 -- 473
			while ti < #talentOffers do -- 473
				local box = boxes[ti + 1] -- 474
				local bx = box.x -- 475
				local by = box.y -- 476
				local bh = box.height -- 477
				local cy = by + bh * 0.5 -- 478
				local gpFocus = inputMode == "gamepad" and ti == self.talentSelected -- 479
				local borderCol = gpFocus and PALETTE.rouge or PALETTE.amber -- 480
				uiDraw:drawRect( -- 481
					box, -- 482
					toColor( -- 483
						gpFocus and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 483
						math.floor((gpFocus and 235 or 215) * alpha + 0.5) -- 483
					), -- 483
					gpFocus and 1.5 or 0.9, -- 484
					toColor( -- 485
						borderCol, -- 485
						math.floor((gpFocus and 235 or 185) * alpha + 0.5) -- 485
					) -- 485
				) -- 485
				if inputMode == "kbm" then -- 485
					drawSilkKeycap( -- 488
						uiInkDraw, -- 488
						texts, -- 488
						bx + 8, -- 488
						cy - 11, -- 488
						22, -- 488
						22, -- 488
						"" .. tostring(ti + 1), -- 488
						borderCol, -- 488
						alpha, -- 488
						true -- 488
					) -- 488
					texts:put( -- 489
						"xs", -- 489
						talentNames[talentOffers[ti + 1]], -- 489
						bx + 38, -- 489
						cy, -- 489
						toColor(PALETTE.textBright), -- 489
						0, -- 489
						0.5, -- 489
						"Left", -- 489
						0.6, -- 489
						alpha, -- 489
						0.08 -- 489
					) -- 489
				else -- 489
					drawBlossomDot( -- 491
						uiInkDraw, -- 491
						uiArt, -- 491
						"hud_talent_dot_" .. tostring(ti), -- 491
						bx + 18, -- 491
						cy, -- 491
						gpFocus and 12 or 8, -- 491
						borderCol, -- 491
						alpha, -- 491
						4 -- 491
					) -- 491
					texts:put( -- 492
						"xs", -- 492
						talentNames[talentOffers[ti + 1]], -- 492
						bx + 34, -- 492
						cy, -- 492
						toColor(PALETTE.textBright), -- 492
						0, -- 492
						0.5, -- 492
						"Left", -- 492
						0.6, -- 492
						alpha, -- 492
						0.08 -- 492
					) -- 492
				end -- 492
				ti = ti + 1 -- 473
			end -- 473
		end -- 473
	end -- 473
	if p.room.key == "gate" and p.room.story ~= nil and p.room.story.gate ~= nil then -- 473
		local g = p.room.story.gate -- 501
		if p.phase == "gate-wait" or p.phase == "gate-hand" then -- 501
			local bw = 400 -- 503
			local cx = w * 0.5 -- 504
			local by = h - 64 - safe.top -- 505
			local tied = p.phase == "gate-hand" -- 506
			local ratio = tied and 1 or math.max( -- 507
				0, -- 507
				math.min( -- 507
					1, -- 507
					p.handTicks / math.max(1, p.handNeedTicks) -- 507
				) -- 507
			) -- 507
			local holdInteractKey = getActiveTarget():adaptWorldKeyTag("按住 E", inputMode, gamepadLayout) -- 508
			local reholdInteractKey = getActiveTarget():adaptWorldKeyTag("松开再按住 E", inputMode, gamepadLayout) -- 509
			local label = tied and "我们走吧。" or (p.handTicks > 0 and (("牵起小满 · " .. tostring(p.handTicks)) .. " / ") .. tostring(p.handNeedTicks) or (p.handArmed and holdInteractKey .. " · 把手伸给她" or reholdInteractKey .. " · 把手伸给她")) -- 510
			drawSilkVeil( -- 514
				uiDraw, -- 514
				uiArt, -- 514
				"hud_hand_veil", -- 514
				cx, -- 514
				by + 18, -- 514
				bw + 90, -- 514
				48, -- 514
				PALETTE.inkWash, -- 514
				0.76 * alpha, -- 514
				-1 -- 514
			) -- 514
			drawHairline( -- 515
				uiInkDraw, -- 515
				uiArt, -- 515
				"hud_hand_top", -- 515
				cx, -- 515
				by + 39, -- 515
				bw - 20, -- 515
				PALETTE.amber, -- 515
				0.55 * alpha, -- 515
				false, -- 515
				2 -- 515
			) -- 515
			texts:put( -- 516
				"xs", -- 516
				label, -- 516
				cx, -- 516
				by + 26, -- 516
				toColor(PALETTE.textBright), -- 516
				0.5, -- 516
				0.5, -- 516
				"Center", -- 516
				1.8, -- 516
				alpha, -- 516
				0.08 -- 516
			) -- 516
			local pbw = bw - 80 -- 518
			local pbx = cx - pbw * 0.5 -- 519
			local pby = by + 9 -- 520
			uiInkDraw:drawSegment( -- 521
				Vec2(pbx, pby), -- 521
				Vec2(pbx + pbw, pby), -- 521
				1.4, -- 521
				toColor(PALETTE.silkDim, 115 * alpha) -- 521
			) -- 521
			if ratio > 0.002 then -- 521
				uiInkDraw:drawSegment( -- 523
					Vec2(pbx, pby), -- 523
					Vec2(pbx + pbw * ratio, pby), -- 523
					2.8, -- 523
					toColor(PALETTE.amber, 230 * alpha) -- 523
				) -- 523
				uiInkDraw:drawSegment( -- 524
					Vec2(pbx, pby), -- 524
					Vec2(pbx + pbw * ratio, pby), -- 524
					1, -- 524
					toColor(PALETTE.amberCore, 165 * alpha) -- 524
				) -- 524
			end -- 524
			uiArt:tryPlace( -- 526
				"ink_enso_fine", -- 526
				"hand_knock_1", -- 526
				pbx + pbw * 0.62, -- 526
				pby, -- 526
				11, -- 526
				11, -- 526
				{ -- 526
					color = toColor(PALETTE.amber), -- 527
					opacity = (p.knocks >= 1 and 0.9 or 0.45) * alpha, -- 527
					layer = 3 -- 527
				} -- 527
			) -- 527
			uiArt:tryPlace( -- 529
				"ink_enso_fine", -- 529
				"hand_knock_2", -- 529
				pbx + pbw * 0.72, -- 529
				pby, -- 529
				11, -- 529
				11, -- 529
				{ -- 529
					color = toColor(PALETTE.amber), -- 530
					opacity = (p.knocks >= 2 and 0.9 or 0.45) * alpha, -- 530
					layer = 3 -- 530
				} -- 530
			) -- 530
		end -- 530
		if p.phase == "gate-hold" or p.phase == "gate-idle" then -- 530
			local bw = 400 -- 534
			local cx = w * 0.5 -- 535
			local by = h - 64 - safe.top -- 536
			local ratio = math.max( -- 537
				0, -- 537
				math.min( -- 537
					1, -- 537
					p.gateTick / math.max(1, g.holdTicks) -- 537
				) -- 537
			) -- 537
			local secLeft = math.max(0, (g.holdTicks - p.gateTick) / 60) -- 538
			local secStr = __TS__NumberToFixed(secLeft, 1) -- 539
			drawSilkVeil( -- 541
				uiDraw, -- 541
				uiArt, -- 541
				"hud_gate_veil", -- 541
				cx, -- 541
				by + 18, -- 541
				bw + 90, -- 541
				48, -- 541
				PALETTE.inkWash, -- 541
				0.76 * alpha, -- 541
				-1 -- 541
			) -- 541
			drawHairline( -- 542
				uiInkDraw, -- 542
				uiArt, -- 542
				"hud_gate_top", -- 542
				cx, -- 542
				by + 39, -- 542
				bw - 20, -- 542
				PALETTE.rougeSoft, -- 542
				0.55 * alpha, -- 542
				false, -- 542
				2 -- 542
			) -- 542
			local idleNeedConfirmLabel = assistHintsEnabled and getActiveTarget():adaptHintSentence( -- 544
				p:isNearGateWinchZone() and "绞盘待命 · 按 [E] 重新守门" or "回左侧绞盘 · 按 [E] 重新守门", -- 546
				inputMode, -- 547
				gamepadLayout -- 548
			) or (p:isNearGateWinchZone() and "绞盘待命" or "回左侧绞盘") -- 548
			local idleReadyLabel = p:isGatePartnerReady() and (p:isNearGateWinchZone() and (assistHintsEnabled and getActiveTarget():adaptHintSentence("小满已就位 · 走入中道或按 [E] 启守", inputMode, gamepadLayout) or "小满已就位 · 绞盘启守") or "小满已就位 · 速回左侧绞盘") or "待小满就位 · 守在左侧绞盘" -- 551
			local label = p.phase == "gate-idle" and (p.gateNeedConfirm and idleNeedConfirmLabel or idleReadyLabel) or ("城门死守 · 余 " .. secStr) .. " 秒" -- 558
			texts:put( -- 561
				"xs", -- 561
				label, -- 561
				cx, -- 561
				by + 26, -- 561
				toColor(PALETTE.textBright), -- 561
				0.5, -- 561
				0.5, -- 561
				"Center", -- 561
				1.8, -- 561
				alpha, -- 561
				0.08 -- 561
			) -- 561
			local pbw = bw - 80 -- 563
			local pbx = cx - pbw * 0.5 -- 564
			local pby = by + 9 -- 565
			uiInkDraw:drawSegment( -- 566
				Vec2(pbx, pby), -- 566
				Vec2(pbx + pbw, pby), -- 566
				1.4, -- 566
				toColor(PALETTE.silkDim, 115 * alpha) -- 566
			) -- 566
			if ratio > 0.002 then -- 566
				uiInkDraw:drawSegment( -- 568
					Vec2(pbx, pby), -- 568
					Vec2(pbx + pbw * ratio, pby), -- 568
					2.8, -- 568
					toColor(PALETTE.rouge, 230 * alpha) -- 568
				) -- 568
				uiInkDraw:drawSegment( -- 569
					Vec2(pbx, pby), -- 569
					Vec2(pbx + pbw * ratio, pby), -- 569
					1, -- 569
					toColor(PALETTE.crimsonCore, 165 * alpha) -- 569
				) -- 569
			end -- 569
			local waves = {0, 540 / 2700, 900 / 2700, 1500 / 2700} -- 571
			local k = 0 -- 572
			do -- 572
				k = 0 -- 573
				while k < #waves do -- 573
					local wx = pbx + pbw * waves[k + 1] -- 574
					local passed = p.gateSpawned > k -- 575
					if passed then -- 575
						drawBlossomDot( -- 577
							uiInkDraw, -- 577
							uiArt, -- 577
							"gate_wave_" .. tostring(k), -- 577
							wx, -- 577
							pby, -- 577
							10, -- 577
							PALETTE.moonPale, -- 577
							0.92 * alpha, -- 577
							3 -- 577
						) -- 577
					else -- 577
						uiArt:tryPlace( -- 579
							"ink_enso_fine", -- 579
							"gate_wave_" .. tostring(k), -- 579
							wx, -- 579
							pby, -- 579
							11, -- 579
							11, -- 579
							{ -- 579
								color = toColor(PALETTE.rouge), -- 580
								opacity = 0.84 * alpha, -- 580
								layer = 3 -- 580
							} -- 580
						) -- 580
					end -- 580
					k = k + 1 -- 573
				end -- 573
			end -- 573
		end -- 573
		return -- 585
	end -- 585
end -- 443
function HudRenderer.prototype.drawWorldPrompts(self, uiDraw, uiInkDraw, uiArt, texts, prompts, cam, alpha, uiScale, safe, clickMode, inputMode, pointerUi, pointerInside) -- 590
	if clickMode == nil then -- 590
		clickMode = "none" -- 600
	end -- 600
	if inputMode == nil then -- 600
		inputMode = "kbm" -- 601
	end -- 601
	if pointerInside == nil then -- 601
		pointerInside = false -- 603
	end -- 603
	local bob = math.sin(self.time * 3.4) * 2.8 -- 605
	local viewW = cam.viewW / uiScale -- 606
	local viewH = cam.viewH / uiScale -- 607
	local i = 0 -- 608
	do -- 608
		i = 0 -- 609
		while i < #prompts do -- 609
			local pr = prompts[i + 1] -- 610
			local keyW = math.max( -- 611
				24, -- 611
				visualTextWidth(pr.keyTag, 15) + 16 -- 611
			) -- 611
			local labelW = visualTextWidth(pr.label, 15) -- 612
			local pillW = keyW + labelW + 24 -- 613
			local padX = math.max(115, pillW * 0.5 + 24) -- 614
			local point = cam:worldToScreen(pr.x, pr.y) -- 615
			local sx = math.max( -- 616
				padX + safe.left, -- 616
				math.min(viewW - padX - safe.right, point.x / uiScale) -- 616
			) -- 616
			local sy = math.max( -- 617
				96 + safe.bottom, -- 617
				math.min(viewH - 110 - safe.top, point.y / uiScale + bob) -- 617
			) -- 617
			local px = sx - pillW * 0.5 -- 619
			local py = sy - 12 -- 620
			local pillRect = Rect(px - 10, py - 5, pillW + 20, 34) -- 621
			local hover = i == 0 and clickMode ~= "none" and inputMode == "kbm" and pointerInside and pointerUi ~= nil and pillRect:containsPoint(pointerUi) -- 622
			if i == 0 and clickMode ~= "none" then -- 622
				self.lastInteractPromptRect = pillRect -- 625
				self.lastInteractPromptMode = clickMode -- 626
			end -- 626
			local accent = hover and PALETTE.amberCore or (pr.urgent and PALETTE.rouge or PALETTE.silkLine) -- 628
			uiInkDraw:drawSegment( -- 630
				Vec2(sx, sy - 14), -- 630
				Vec2(sx, sy - 27), -- 630
				0.8, -- 630
				toColor(accent, 135 * alpha) -- 630
			) -- 630
			drawBlossomDot( -- 631
				uiInkDraw, -- 631
				uiArt, -- 631
				"wp_anchor_" .. tostring(i), -- 631
				sx, -- 631
				sy - 28, -- 631
				7, -- 631
				accent, -- 631
				0.85 * alpha, -- 631
				3 -- 631
			) -- 631
			drawSilkVeil( -- 633
				uiDraw, -- 633
				uiArt, -- 633
				"wp_bg_" .. tostring(i), -- 633
				sx, -- 633
				py + 12, -- 633
				pillW + 40, -- 633
				32, -- 633
				hover and PALETTE.inkWarm or PALETTE.inkWash, -- 633
				(hover and 0.9 or 0.78) * alpha, -- 633
				0 -- 633
			) -- 633
			if hover then -- 633
				uiInkDraw:drawRect( -- 635
					pillRect, -- 635
					Color(0, 0, 0, 0), -- 635
					1, -- 635
					toColor(PALETTE.amberCore, 210 * alpha) -- 635
				) -- 635
			end -- 635
			drawHairline( -- 637
				uiInkDraw, -- 637
				uiArt, -- 637
				"wp_line_" .. tostring(i), -- 637
				sx, -- 637
				py + 24, -- 637
				pillW + 4, -- 637
				accent, -- 637
				(hover and 0.78 or 0.45) * alpha, -- 637
				false, -- 637
				2 -- 637
			) -- 637
			drawSilkKeycap( -- 638
				uiInkDraw, -- 638
				texts, -- 638
				px + 2, -- 638
				py + 2, -- 638
				keyW, -- 638
				20, -- 638
				pr.keyTag, -- 638
				accent, -- 638
				alpha, -- 638
				pr.urgent or hover -- 638
			) -- 638
			texts:put( -- 639
				"xs", -- 639
				pr.label, -- 639
				px + keyW + 12, -- 639
				py + 12, -- 639
				toColor(hover and PALETTE.amberCore or PALETTE.textBright), -- 639
				0, -- 639
				0.5, -- 639
				"Left", -- 639
				0.8, -- 639
				alpha, -- 639
				0.08 -- 639
			) -- 639
			i = i + 1 -- 609
		end -- 609
	end -- 609
end -- 590
function HudRenderer.prototype.drawReticle(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, uiScale, touchMode) -- 643
	local mx = p.aimX / uiScale -- 653
	local my = p.aimY / uiScale -- 654
	if mx <= 0 and my <= 0 then -- 654
		return -- 656
	end -- 656
	if p.childMode then -- 656
		local aiming = p.room.key == "village" and p.hasBottle -- 660
		if touchMode and (not aiming or p.aimHold <= 0) then -- 660
			return -- 662
		end -- 662
		local col = aiming and PALETTE.amberCore or PALETTE.silkDim -- 664
		uiInkDraw:drawDot( -- 665
			Vec2(mx, my), -- 665
			aiming and 2 or 1.6, -- 665
			toColor(col, aiming and 215 or 120) -- 665
		) -- 665
		if aiming then -- 665
			local sz = p.aimHold > 0 and 32 or 24 -- 667
			uiArt:tryPlace( -- 668
				"ink_enso_fine", -- 668
				"reticle_child", -- 668
				mx, -- 668
				my, -- 668
				sz, -- 668
				sz, -- 668
				{ -- 668
					color = toColor(PALETTE.amberCore), -- 669
					opacity = 0.82, -- 669
					angle = self.time * 24, -- 669
					layer = 5 -- 669
				} -- 669
			) -- 669
		end -- 669
		return -- 672
	end -- 672
	local wAim = cam:screenToWorld(p.aimX, p.aimY) -- 675
	local onEnemy = false -- 676
	local i = 0 -- 677
	do -- 677
		i = 0 -- 678
		while i < #p.enemies do -- 678
			local e = p.enemies[i + 1] -- 679
			local ey = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 680
			if e.alive and math.abs(wAim.x - e.x) <= e.w * 0.85 and wAim.y >= ey - 6 and wAim.y <= ey + e.h + 6 then -- 680
				onEnemy = true -- 682
			end -- 682
			i = i + 1 -- 678
		end -- 678
	end -- 678
	local col = onEnemy and PALETTE.rouge or PALETTE.textBright -- 686
	local gap = (onEnemy and 5.5 or 7) + vfx.crosshairKick * 0.72 -- 687
	local arm = onEnemy and 8.5 or 9.5 -- 688
	local bg = Color(10, 12, 18, 160) -- 689
	uiInkDraw:drawSegment( -- 691
		Vec2(mx - gap - arm, my), -- 691
		Vec2(mx - gap, my), -- 691
		2.1, -- 691
		bg -- 691
	) -- 691
	uiInkDraw:drawSegment( -- 692
		Vec2(mx + gap, my), -- 692
		Vec2(mx + gap + arm, my), -- 692
		2.1, -- 692
		bg -- 692
	) -- 692
	uiInkDraw:drawSegment( -- 693
		Vec2(mx, my - gap - arm), -- 693
		Vec2(mx, my - gap), -- 693
		2.1, -- 693
		bg -- 693
	) -- 693
	uiInkDraw:drawSegment( -- 694
		Vec2(mx, my + gap), -- 694
		Vec2(mx, my + gap + arm), -- 694
		2.1, -- 694
		bg -- 694
	) -- 694
	uiInkDraw:drawSegment( -- 696
		Vec2(mx - gap - arm, my), -- 696
		Vec2(mx - gap, my), -- 696
		1.1, -- 696
		toColor(col, 230) -- 696
	) -- 696
	uiInkDraw:drawSegment( -- 697
		Vec2(mx + gap, my), -- 697
		Vec2(mx + gap + arm, my), -- 697
		1.1, -- 697
		toColor(col, 230) -- 697
	) -- 697
	uiInkDraw:drawSegment( -- 698
		Vec2(mx, my - gap - arm), -- 698
		Vec2(mx, my - gap), -- 698
		1.1, -- 698
		toColor(col, 230) -- 698
	) -- 698
	uiInkDraw:drawSegment( -- 699
		Vec2(mx, my + gap), -- 699
		Vec2(mx, my + gap + arm), -- 699
		1.1, -- 699
		toColor(col, 230) -- 699
	) -- 699
	uiInkDraw:drawDot( -- 700
		Vec2(mx, my), -- 700
		1.8, -- 700
		toColor(onEnemy and PALETTE.crimsonCore or PALETTE.textBright, 240) -- 700
	) -- 700
	if onEnemy then -- 700
		local sz = 30 + math.sin(self.time * 11) * 1.8 -- 703
		uiArt:tryPlace( -- 704
			"ink_enso_fine", -- 704
			"reticle_lock", -- 704
			mx, -- 704
			my, -- 704
			sz, -- 704
			sz, -- 704
			{ -- 704
				color = toColor(PALETTE.rouge), -- 705
				opacity = 0.88, -- 705
				angle = self.time * 38, -- 705
				layer = 5 -- 705
			} -- 705
		) -- 705
		fillRadialGlow( -- 707
			uiGlow, -- 707
			mx, -- 707
			my, -- 707
			16, -- 707
			16, -- 707
			toColor(PALETTE.rouge, 30), -- 707
			Color(182, 58, 56, 0), -- 707
			10 -- 707
		) -- 707
	end -- 707
end -- 643
return ____exports -- 643