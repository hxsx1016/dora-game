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
function HudRenderer.prototype.draw(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, p, cam, vfx, letterboxFrac, uiScale, assistHintsEnabled, suppressReticle, inputMode, gamepadLayout, safe, retryHoldProgress, touchOverlayVisible, pointerUi, pointerInside) -- 86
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
	local w = cam.viewW / uiScale -- 107
	local h = cam.viewH / uiScale -- 108
	local hudAlpha = math.max(0, 1 - letterboxFrac * 1.15) -- 109
	self.lastInteractPromptRect = nil -- 110
	self.lastInteractPromptMode = "none" -- 111
	self.activeWorldPrompt = false -- 112
	if hudAlpha > 0.05 then -- 112
		if p.childMode then -- 112
			self:drawChildStatus( -- 116
				uiDraw, -- 116
				uiInkDraw, -- 116
				uiArt, -- 116
				texts, -- 116
				p, -- 116
				h, -- 116
				hudAlpha, -- 116
				assistHintsEnabled, -- 116
				inputMode, -- 116
				gamepadLayout, -- 116
				safe -- 116
			) -- 116
		else -- 116
			self:drawSoldierStatus( -- 118
				uiDraw, -- 118
				uiInkDraw, -- 118
				uiArt, -- 118
				texts, -- 118
				p, -- 118
				h, -- 118
				hudAlpha, -- 118
				assistHintsEnabled, -- 118
				inputMode, -- 118
				gamepadLayout, -- 118
				safe -- 118
			) -- 118
		end -- 118
		self:drawChapterBadge( -- 121
			uiDraw, -- 121
			uiInkDraw, -- 121
			uiArt, -- 121
			texts, -- 121
			p, -- 121
			w, -- 121
			h, -- 121
			hudAlpha, -- 121
			inputMode, -- 121
			safe, -- 121
			touchOverlayVisible, -- 121
			pointerUi, -- 121
			pointerInside -- 121
		) -- 121
		self:drawContextualObjective( -- 122
			uiDraw, -- 122
			uiInkDraw, -- 122
			uiArt, -- 122
			texts, -- 122
			p, -- 122
			w, -- 122
			h, -- 122
			hudAlpha, -- 122
			assistHintsEnabled, -- 122
			inputMode, -- 122
			gamepadLayout, -- 122
			safe -- 122
		) -- 122
		if assistHintsEnabled then -- 122
			local prompt = deriveWorldPrompt(p) -- 125
			if prompt ~= nil then -- 125
				self.activeWorldPrompt = true -- 127
				local clickMode = prompt.keyTag == "E" and "tap" or ((prompt.keyTag == "按住 E" or prompt.keyTag == "松开再按住 E") and "hold" or "none") -- 128
				local adapted = { -- 131
					x = prompt.x, -- 132
					y = prompt.y, -- 133
					keyTag = getActiveTarget():adaptWorldKeyTag(prompt.keyTag, inputMode, gamepadLayout), -- 134
					label = prompt.label, -- 135
					urgent = prompt.urgent, -- 136
					progress = prompt.progress -- 137
				} -- 137
				self:drawWorldPrompts( -- 139
					uiDraw, -- 139
					uiInkDraw, -- 139
					uiArt, -- 139
					texts, -- 139
					{adapted}, -- 139
					cam, -- 139
					hudAlpha, -- 139
					uiScale, -- 139
					safe, -- 139
					clickMode, -- 139
					inputMode, -- 139
					pointerUi, -- 139
					pointerInside -- 139
				) -- 139
			end -- 139
		end -- 139
		if vfx.deflectFlash > 0.25 then -- 139
			local dx = cam:sx(vfx.deflectX) / uiScale -- 144
			local dy = cam:sy(vfx.deflectY) / uiScale + 34 + (1 - vfx.deflectFlash) * 16 -- 145
			texts:put( -- 146
				"sm", -- 146
				"掩体挡下", -- 146
				dx, -- 146
				dy, -- 146
				toColor(PALETTE.textBright), -- 146
				0.5, -- 146
				0.5, -- 146
				"Center", -- 146
				2, -- 146
				vfx.deflectFlash, -- 146
				0.1 -- 146
			) -- 146
		end -- 146
	end -- 146
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 151
	local inPrologueIntro = p.room.key == "prologue" and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 152
	local canRetryNow = not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive -- 154
	if retryHoldProgress > 0.02 and canRetryNow then -- 154
		local cx = w * 0.5 -- 156
		local cy = h - 32 - safe.top -- 157
		local bw = 240 -- 158
		local isMaleRoguelike = p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() -- 159
		local holdKey = inputMode == "gamepad" and "BACK" or "R" -- 160
		local holdLabel = isMaleRoguelike and ("长按 " .. holdKey) .. " 重开本轮护送" or ("长按 " .. holdKey) .. " 重试检查点" -- 161
		drawSilkVeil( -- 162
			uiDraw, -- 162
			uiArt, -- 162
			"hud_retry_hold_veil", -- 162
			cx, -- 162
			cy, -- 162
			bw + 60, -- 162
			34, -- 162
			PALETTE.inkWarm, -- 162
			0.84, -- 162
			2 -- 162
		) -- 162
		texts:put( -- 163
			"xs", -- 163
			holdLabel, -- 163
			cx, -- 163
			cy + 7, -- 163
			toColor(PALETTE.amberCore), -- 163
			0.5, -- 163
			0.5, -- 163
			"Center", -- 163
			1, -- 163
			0.96, -- 163
			0.08 -- 163
		) -- 163
		local x0 = cx - bw * 0.44 -- 164
		local x1 = cx + bw * 0.44 -- 165
		uiInkDraw:drawSegment( -- 166
			Vec2(x0, cy - 8), -- 166
			Vec2(x1, cy - 8), -- 166
			1.4, -- 166
			toColor(PALETTE.silkDim, 120) -- 166
		) -- 166
		uiInkDraw:drawSegment( -- 167
			Vec2(x0, cy - 8), -- 167
			Vec2( -- 167
				x0 + (x1 - x0) * math.min(1, retryHoldProgress), -- 167
				cy - 8 -- 167
			), -- 167
			2.8, -- 167
			toColor(PALETTE.rouge, 235) -- 167
		) -- 167
	end -- 167
	if not suppressReticle then -- 167
		self:drawReticleOverlay( -- 171
			uiInkDraw, -- 171
			uiArt, -- 171
			uiGlow, -- 171
			p, -- 171
			cam, -- 171
			vfx, -- 171
			letterboxFrac, -- 171
			uiScale, -- 171
			inputMode == "touch" -- 171
		) -- 171
	end -- 171
end -- 86
function HudRenderer.prototype.talentCardRects(self, w, h, count, touchMode, safeTop) -- 176
	if touchMode == nil then -- 176
		touchMode = false -- 176
	end -- 176
	if safeTop == nil then -- 176
		safeTop = 0 -- 176
	end -- 176
	if self.talentRectProvider ~= nil then -- 176
		return self:talentRectProvider( -- 178
			w, -- 178
			h, -- 178
			count, -- 178
			touchMode, -- 178
			safeTop -- 178
		) -- 178
	end -- 178
	local out = {} -- 180
	if count <= 0 then -- 180
		return out -- 182
	end -- 182
	local cardW = touchMode and 212 or 204 -- 184
	local cardH = touchMode and 50 or 38 -- 185
	local gap = 14 -- 186
	local totalW = count * cardW + (count - 1) * gap -- 187
	local startX = (w - totalW) * 0.5 -- 188
	local y = h - (touchMode and 132 or 120) - safeTop -- 189
	local i = 0 -- 190
	do -- 190
		i = 0 -- 191
		while i < count do -- 191
			out[#out + 1] = Rect(startX + i * (cardW + gap), y, cardW, cardH) -- 192
			i = i + 1 -- 191
		end -- 191
	end -- 191
	return out -- 194
end -- 176
function HudRenderer.prototype.drawReticleOverlay(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, letterboxFrac, uiScale, touchMode) -- 198
	if touchMode == nil then -- 198
		touchMode = false -- 207
	end -- 207
	if not p.paused and letterboxFrac < 0.5 and not p.gripping and p.escort.state ~= "calming" and not p.gateNeedConfirm and p.phase ~= "prologue-give" then -- 207
		self:drawReticle( -- 211
			uiInkDraw, -- 211
			uiArt, -- 211
			uiGlow, -- 211
			p, -- 211
			cam, -- 211
			vfx, -- 211
			uiScale, -- 211
			touchMode -- 211
		) -- 211
	end -- 211
end -- 198
function HudRenderer.prototype.drawSoldierStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 215
	local bx = 28 + safe.left -- 228
	local by = h - 72 - safe.top -- 229
	local lowHp = p.hp <= 1 -- 230
	local segCount = math.max(1, p.maxHp) -- 232
	local segW = segCount >= 5 and 42 or 54 -- 233
	local segH = 9 -- 234
	local gap = segCount >= 5 and 6 or 8 -- 235
	local veilW = math.max(340, 124 + segCount * (segW + gap)) -- 236
	drawSilkVeil( -- 237
		uiDraw, -- 237
		uiArt, -- 237
		"hud_soldier_veil", -- 237
		bx + veilW * 0.44, -- 237
		by + 24, -- 237
		veilW, -- 237
		56, -- 237
		PALETTE.inkWash, -- 237
		0.62 * alpha, -- 237
		-1 -- 237
	) -- 237
	texts:put( -- 238
		"md", -- 238
		"戍", -- 238
		bx + 16, -- 238
		by + 25, -- 238
		toColor(lowHp and PALETTE.rouge or PALETTE.cyanCore), -- 238
		0.5, -- 238
		0.5, -- 238
		"Center", -- 238
		0, -- 238
		alpha, -- 238
		0.1 -- 238
	) -- 238
	uiInkDraw:drawSegment( -- 239
		Vec2(bx + 32, by + 9), -- 239
		Vec2(bx + 32, by + 40), -- 239
		0.8, -- 239
		toColor(PALETTE.silkDim, 130 * alpha) -- 239
	) -- 239
	texts:put( -- 240
		"xs", -- 240
		"周戍 · 体力", -- 240
		bx + 44, -- 240
		by + 36, -- 240
		toColor(PALETTE.textMid), -- 240
		0, -- 240
		0.5, -- 240
		"Left", -- 240
		1.4, -- 240
		alpha, -- 240
		0.08 -- 240
	) -- 240
	local barX = bx + 44 -- 242
	local barY = by + 16 -- 243
	local i = 0 -- 245
	do -- 245
		i = 0 -- 246
		while i < segCount do -- 246
			local sx = barX + i * (segW + gap) -- 247
			local scx = sx + segW * 0.5 -- 248
			if not uiArt:tryPlace( -- 248
				"ink_bamboo_slot", -- 249
				"hp_slot_" .. tostring(i), -- 249
				scx, -- 249
				barY, -- 249
				segW, -- 249
				segH, -- 249
				{ -- 249
					color = toColor(PALETTE.silkDim), -- 250
					opacity = 0.72 * alpha, -- 250
					layer = 1 -- 250
				} -- 250
			) then -- 250
				uiInkDraw:drawRect( -- 252
					Rect(sx, barY - 3, segW, 6), -- 252
					Color(0, 0, 0, 0), -- 252
					0.8, -- 252
					toColor(PALETTE.silkDim, 145 * alpha) -- 252
				) -- 252
			end -- 252
			if self.ghostHp > i and self.ghostHp > p.hp then -- 252
				local frac = math.min(1, self.ghostHp - i) -- 255
				uiInkDraw:drawRect( -- 256
					Rect(sx + 3, barY - 2, (segW - 6) * frac, 4), -- 256
					toColor(PALETTE.crimsonCore, 150 * alpha) -- 256
				) -- 256
			end -- 256
			if p.hp > i then -- 256
				local pulse = lowHp and 0.72 + 0.28 * math.sin(self.time * 7) or 1 -- 259
				local fillCol = lowHp and PALETTE.rouge or PALETTE.moonPale -- 260
				if not uiArt:tryPlace( -- 260
					"ink_bamboo_slip", -- 261
					"hp_fill_" .. tostring(i), -- 261
					scx, -- 261
					barY, -- 261
					segW, -- 261
					segH, -- 261
					{ -- 261
						color = toColor(fillCol), -- 262
						opacity = 0.94 * alpha * pulse, -- 262
						layer = 2 -- 262
					} -- 262
				) then -- 262
					uiInkDraw:drawRect( -- 264
						Rect(sx + 2, barY - 2.5, segW - 4, 5), -- 264
						toColor(fillCol, 230 * alpha * pulse) -- 264
					) -- 264
				end -- 264
			end -- 264
			i = i + 1 -- 246
		end -- 246
	end -- 246
	local covX = barX + segCount * (segW + gap) + 6 -- 269
	local hasAliveEnemy = false -- 270
	do -- 270
		i = 0 -- 271
		while i < #p.enemies do -- 271
			if p.enemies[i + 1].alive then -- 271
				hasAliveEnemy = true -- 273
				break -- 274
			end -- 274
			i = i + 1 -- 271
		end -- 271
	end -- 271
	if p.coverHug then -- 271
		if hasAliveEnemy and not p.coverBlocking then -- 271
			uiInkDraw:drawRect( -- 279
				Rect(covX, barY - 9, 72, 18), -- 279
				toColor(PALETTE.inkWarm, 185 * alpha), -- 279
				0.8, -- 279
				toColor(PALETTE.amber, 200 * alpha) -- 279
			) -- 279
			texts:put( -- 280
				"xs", -- 280
				"背向掩体", -- 280
				covX + 36, -- 280
				barY, -- 280
				toColor(PALETTE.amberCore), -- 280
				0.5, -- 280
				0.5, -- 280
				"Center", -- 280
				0.6, -- 280
				alpha, -- 280
				0 -- 280
			) -- 280
		else -- 280
			uiInkDraw:drawRect( -- 282
				Rect(covX, barY - 9, 54, 18), -- 282
				toColor(PALETTE.cyanDim, 165 * alpha), -- 282
				0.8, -- 282
				toColor(PALETTE.cyanCore, 180 * alpha) -- 282
			) -- 282
			texts:put( -- 283
				"xs", -- 283
				"掩体中", -- 283
				covX + 27, -- 283
				barY, -- 283
				toColor(PALETTE.textBright), -- 283
				0.5, -- 283
				0.5, -- 283
				"Center", -- 283
				0.6, -- 283
				alpha, -- 283
				0 -- 283
			) -- 283
		end -- 283
	elseif assistHintsEnabled and p.coverNear then -- 283
		uiInkDraw:drawRect( -- 286
			Rect(covX, barY - 9, 54, 18), -- 286
			Color( -- 286
				14, -- 286
				17, -- 286
				25, -- 286
				math.floor(150 * alpha + 0.5) -- 286
			), -- 286
			0.8, -- 286
			toColor(PALETTE.silkLine, 165 * alpha) -- 286
		) -- 286
		texts:put( -- 287
			"xs", -- 287
			"可贴靠", -- 287
			covX + 27, -- 287
			barY, -- 287
			toColor(PALETTE.textMid), -- 287
			0.5, -- 287
			0.5, -- 287
			"Center", -- 287
			0.6, -- 287
			alpha, -- 287
			0.08 -- 287
		) -- 287
	end -- 287
	local ____p_isCampaign_5 = p.isCampaign -- 290
	if ____p_isCampaign_5 then -- 290
		local ____opt_0 = p.room.campaign -- 290
		local ____temp_4 = (____opt_0 and ____opt_0.chapter) == "S" -- 290
		if not ____temp_4 then -- 290
			local ____opt_2 = p.room.campaign -- 290
			____temp_4 = (____opt_2 and ____opt_2.chapter) == "C" -- 290
		end -- 290
		____p_isCampaign_5 = ____temp_4 -- 290
	end -- 290
	local showCampaignFear = ____p_isCampaign_5 and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming") -- 290
	if p.room.key == "prologue" or p.room.key == "street" or p.room.key == "checkpoint" or showCampaignFear then -- 290
		local subY = by - 24 -- 293
		local frozen = p.escort.state == "frozen" -- 294
		local calming = p.escort.state == "calming" -- 295
		drawSilkVeil( -- 297
			uiDraw, -- 297
			uiArt, -- 297
			"hud_fear_veil", -- 297
			bx + 126, -- 297
			subY + 6, -- 297
			260, -- 297
			30, -- 297
			frozen and PALETTE.inkWarm or PALETTE.inkWash, -- 297
			0.64 * alpha, -- 297
			-1 -- 297
		) -- 297
		texts:put( -- 298
			"xs", -- 298
			"小满 · 惊惧", -- 298
			bx + 14, -- 298
			subY + 6, -- 298
			toColor(frozen and PALETTE.crimsonCore or PALETTE.textMid), -- 298
			0, -- 298
			0.5, -- 298
			"Left", -- 298
			1, -- 298
			alpha, -- 298
			0.08 -- 298
		) -- 298
		local k = 0 -- 300
		do -- 300
			k = 0 -- 301
			while k < FEAR_MAX do -- 301
				local dx = bx + 114 + k * 20 -- 302
				local dy = subY + 6 -- 303
				local lit = k < p.escort.fear -- 304
				local dc = frozen and PALETTE.rouge or PALETTE.amber -- 305
				uiArt:tryPlace( -- 306
					"ink_enso_fine", -- 306
					"fear_ring_" .. tostring(k), -- 306
					dx, -- 306
					dy, -- 306
					14, -- 306
					14, -- 306
					{ -- 306
						color = toColor(lit and dc or PALETTE.silkLine), -- 307
						opacity = (lit and 0.92 or 0.64) * alpha, -- 307
						layer = 2 -- 307
					} -- 307
				) -- 307
				if lit then -- 307
					drawBlossomDot( -- 310
						uiInkDraw, -- 310
						uiArt, -- 310
						"fear_dot_" .. tostring(k), -- 310
						dx, -- 310
						dy, -- 310
						10, -- 310
						dc, -- 310
						0.96 * alpha, -- 310
						3 -- 310
					) -- 310
				end -- 310
				k = k + 1 -- 301
			end -- 301
		end -- 301
		if frozen then -- 301
			local pulse = 0.65 + 0.35 * math.sin(self.time * 7) -- 315
			if assistHintsEnabled then -- 315
				local calmKey = getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) -- 317
				local keyW = math.max( -- 318
					22, -- 318
					visualTextWidth(calmKey, 15) + 10 -- 318
				) -- 318
				drawSilkKeycap( -- 319
					uiInkDraw, -- 319
					texts, -- 319
					bx + 170, -- 319
					subY - 5, -- 319
					keyW, -- 319
					22, -- 319
					calmKey, -- 319
					PALETTE.rouge, -- 319
					alpha * pulse, -- 319
					true -- 319
				) -- 319
				texts:put( -- 320
					"xs", -- 320
					"轻敲安抚", -- 320
					bx + 176 + keyW, -- 320
					subY + 6, -- 320
					toColor(PALETTE.crimsonCore), -- 320
					0, -- 320
					0.5, -- 320
					"Left", -- 320
					0.8, -- 320
					alpha * pulse, -- 320
					0.08 -- 320
				) -- 320
			else -- 320
				texts:put( -- 322
					"xs", -- 322
					"受惊停步", -- 322
					bx + 172, -- 322
					subY + 6, -- 322
					toColor(PALETTE.crimsonCore), -- 322
					0, -- 322
					0.5, -- 322
					"Left", -- 322
					0.8, -- 322
					alpha * pulse, -- 322
					0.08 -- 322
				) -- 322
			end -- 322
		elseif calming then -- 322
			texts:put( -- 325
				"xs", -- 325
				"轻敲安抚中", -- 325
				bx + 172, -- 325
				subY + 6, -- 325
				toColor(PALETTE.emerald), -- 325
				0, -- 325
				0.5, -- 325
				"Left", -- 325
				0.8, -- 325
				alpha, -- 325
				0.08 -- 325
			) -- 325
		end -- 325
	end -- 325
	if not self.roguelikeUiHandled then -- 325
		local ranks = p:getStoryTalentRanks() -- 330
		if ranks ~= nil then -- 330
			local parts = {} -- 332
			if ranks.vitality > 0 then -- 332
				parts[#parts + 1] = "厚甲" .. tostring(ranks.vitality) -- 333
			end -- 333
			if ranks.focus > 0 then -- 333
				parts[#parts + 1] = "凝神" .. tostring(ranks.focus) -- 334
			end -- 334
			if ranks.guard > 0 then -- 334
				parts[#parts + 1] = "护身" .. tostring(ranks.guard) -- 335
			end -- 335
			if ranks.salvage > 0 then -- 335
				parts[#parts + 1] = "拾料" .. tostring(ranks.salvage) -- 336
			end -- 336
			if #parts > 0 then -- 336
				local subY = by - 22 -- 338
				local txt = "本领 · " .. table.concat(parts, " · ") -- 339
				drawSilkVeil( -- 340
					uiDraw, -- 340
					uiArt, -- 340
					"hud_talent_ranks_veil", -- 340
					bx + 126, -- 340
					subY + 6, -- 340
					260, -- 340
					26, -- 340
					PALETTE.inkWash, -- 340
					0.56 * alpha, -- 340
					-1 -- 340
				) -- 340
				texts:put( -- 341
					"xs", -- 341
					txt, -- 341
					bx + 14, -- 341
					subY + 6, -- 341
					toColor(PALETTE.amberCore), -- 341
					0, -- 341
					0.5, -- 341
					"Left", -- 341
					0.8, -- 341
					alpha, -- 341
					0.08 -- 341
				) -- 341
			end -- 341
		elseif p.isCampaign and p.room.campaign ~= nil and (p.room.campaign.chapter == "S" or p.room.campaign.chapter == "C") then -- 341
			local inv = p.run.inventory -- 344
			local items = {} -- 345
			if inv.shield > 0 then -- 345
				items[#items + 1] = "残盾" .. tostring(inv.shield) -- 346
			end -- 346
			if inv.wedge > 0 then -- 346
				items[#items + 1] = "木楔" .. tostring(inv.wedge) -- 347
			end -- 347
			if inv.ammo > 0 then -- 347
				items[#items + 1] = "弹包" .. tostring(inv.ammo) -- 348
			end -- 348
			if inv.scrap > 0 then -- 348
				items[#items + 1] = "木料" .. tostring(inv.scrap) -- 349
			end -- 349
			local companionText = p.run.joined and "小满同行" or "小满等待" -- 350
			local summary = #items > 0 and (companionText .. " · ") .. table.concat(items, " ") or companionText -- 351
			local subY = by - 22 -- 352
			drawSilkVeil( -- 353
				uiDraw, -- 353
				uiArt, -- 353
				"hud_camp_veil", -- 353
				bx + 126, -- 353
				subY + 6, -- 353
				260, -- 353
				26, -- 353
				PALETTE.inkWash, -- 353
				0.54 * alpha, -- 353
				-1 -- 353
			) -- 353
			texts:put( -- 354
				"xs", -- 354
				summary, -- 354
				bx + 14, -- 354
				subY + 6, -- 354
				toColor(p.run.joined and PALETTE.cyanCore or PALETTE.amberCore), -- 354
				0, -- 354
				0.5, -- 354
				"Left", -- 354
				0.8, -- 354
				alpha, -- 354
				0.08 -- 354
			) -- 354
		end -- 354
	end -- 354
end -- 215
function HudRenderer.prototype.drawChildStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 359
	local bx = 28 + safe.left -- 372
	local by = h - 68 - safe.top -- 373
	local alert = p.scavChase or p.dogState == "chase" or p.dogState == "ear" or p.scavSee > 0 -- 374
	local leadCol = alert and PALETTE.rouge or (p.player.crouch and PALETTE.emerald or PALETTE.amberCore) -- 375
	drawSilkVeil( -- 377
		uiDraw, -- 377
		uiArt, -- 377
		"hud_child_veil", -- 377
		bx + 144, -- 377
		by + 22, -- 377
		316, -- 377
		48, -- 377
		alert and PALETTE.inkWarm or PALETTE.inkWash, -- 377
		0.58 * alpha, -- 377
		-1 -- 377
	) -- 377
	texts:put( -- 378
		"md", -- 378
		alert and "危" or "满", -- 378
		bx + 16, -- 378
		by + 22, -- 378
		toColor(leadCol), -- 378
		0.5, -- 378
		0.5, -- 378
		"Center", -- 378
		0, -- 378
		alpha, -- 378
		0.1 -- 378
	) -- 378
	uiInkDraw:drawSegment( -- 379
		Vec2(bx + 32, by + 7), -- 379
		Vec2(bx + 32, by + 37), -- 379
		0.8, -- 379
		toColor(PALETTE.silkDim, 130 * alpha) -- 379
	) -- 379
	texts:put( -- 380
		"xs", -- 380
		"小满 · 潜行", -- 380
		bx + 44, -- 380
		by + 33, -- 380
		toColor(PALETTE.amberCore), -- 380
		0, -- 380
		0.5, -- 380
		"Left", -- 380
		1.4, -- 380
		alpha, -- 380
		0.08 -- 380
	) -- 380
	local posture = assistHintsEnabled and "轻步前行 · 保持隐蔽" or "轻步前行" -- 382
	local col = PALETTE.textMid -- 383
	if alert then -- 383
		posture = (p.scavChase or p.dogState == "chase") and (assistHintsEnabled and "已被发现 · 速寻隐蔽" or "已被发现") or (assistHintsEnabled and "引起警觉 · 停步蹲伏" or "引起警觉") -- 385
		col = PALETTE.crimsonCore -- 388
	elseif p.player.crouch then -- 388
		posture = assistHintsEnabled and "低姿伏行 · 匿迹于影" or "低姿伏行" -- 390
		col = PALETTE.emerald -- 391
	elseif p.hasBottle then -- 391
		posture = assistHintsEnabled and getActiveTarget():adaptHintSentence(inputMode == "kbm" and "手持陶瓶 · 按住 [F] 或左键瞄投" or "手持陶瓶 · 按住 [F] 瞄投", inputMode, gamepadLayout) or "手持陶瓶" -- 393
		col = PALETTE.amberCore -- 400
	end -- 400
	texts:put( -- 402
		"xs", -- 402
		posture, -- 402
		bx + 44, -- 402
		by + 12, -- 402
		toColor(col), -- 402
		0, -- 402
		0.5, -- 402
		"Left", -- 402
		0.6, -- 402
		alpha, -- 402
		0.08 -- 402
	) -- 402
end -- 359
function HudRenderer.prototype.drawChapterBadge(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, inputMode, safe, touchOverlayVisible, pointerUi, pointerInside) -- 405
	if pointerInside == nil then -- 405
		pointerInside = false -- 418
	end -- 418
	local theme = themeOf(p.room.key) -- 420
	local rx = w - 32 - safe.right - (touchOverlayVisible and 208 or 0) -- 421
	local cy = h - 44 - safe.top -- 422
	local pauseTip = inputMode == "gamepad" and "START 暂歇" or "Esc / 点击 暂歇" -- 423
	local box = self:getChapterPauseRect(w, h, safe, touchOverlayVisible) -- 424
	local hover = inputMode == "kbm" and not touchOverlayVisible and pointerInside and pointerUi ~= nil and box.width > 0 and box:containsPoint(pointerUi) -- 425
	drawSilkVeil( -- 428
		uiDraw, -- 428
		uiArt, -- 428
		"hud_chap_veil", -- 428
		rx - 82, -- 428
		cy, -- 428
		240, -- 428
		44, -- 428
		hover and PALETTE.inkWarm or PALETTE.inkWash, -- 428
		(hover and 0.72 or 0.44) * alpha, -- 428
		-1 -- 428
	) -- 428
	if hover then -- 428
		uiInkDraw:drawRect( -- 430
			box, -- 430
			Color(0, 0, 0, 0), -- 430
			0.9, -- 430
			toColor(PALETTE.amber, 175 * alpha) -- 430
		) -- 430
	end -- 430
	texts:put( -- 432
		"xs", -- 432
		(theme.numeralZh .. " · ") .. theme.titleZh, -- 432
		rx, -- 432
		touchOverlayVisible and cy or cy + 9, -- 432
		toColor(PALETTE.textBright), -- 432
		1, -- 432
		0.5, -- 432
		"Right", -- 432
		1.2, -- 432
		alpha, -- 432
		0.08 -- 432
	) -- 432
	if not touchOverlayVisible then -- 432
		texts:put( -- 434
			"xs", -- 434
			pauseTip, -- 434
			rx, -- 434
			cy - 11, -- 434
			toColor(hover and PALETTE.amberCore or PALETTE.textDim), -- 434
			1, -- 434
			0.5, -- 434
			"Right", -- 434
			1, -- 434
			(hover and 0.98 or 0.78) * alpha, -- 434
			0.08 -- 434
		) -- 434
	end -- 434
end -- 405
function HudRenderer.prototype.drawContextualObjective(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 438
	local touchMode = inputMode == "touch" -- 452
	local talentOffers = p:getStoryTalentOffers() -- 453
	if not self.roguelikeUiHandled and #talentOffers > 0 and not p.craftBench.active and not p.reloadOpen then -- 453
		local boxes = self:talentCardRects( -- 455
			w, -- 455
			h, -- 455
			#talentOffers, -- 455
			touchMode, -- 455
			safe.top -- 455
		) -- 455
		local cx = w * 0.5 -- 456
		local titleY = h - 54 - safe.top -- 457
		local talentHint = inputMode == "gamepad" and "护送本领三选一 · LB/RB 择项 · L3 确认或点选" or (touchMode and "护送本领三选一 · 轻触卡面习得" or "护送本领三选一 · 按 1 / 2 / 3 或点击习得") -- 458
		drawSilkVeil( -- 463
			uiDraw, -- 463
			uiArt, -- 463
			"hud_talent_head_veil", -- 463
			cx, -- 463
			titleY, -- 463
			410, -- 463
			26, -- 463
			PALETTE.inkWash, -- 463
			0.72 * alpha, -- 463
			-1 -- 463
		) -- 463
		drawHairline( -- 464
			uiInkDraw, -- 464
			uiArt, -- 464
			"hud_talent_head_line", -- 464
			cx, -- 464
			titleY + 13, -- 464
			330, -- 464
			PALETTE.amber, -- 464
			0.52 * alpha, -- 464
			true, -- 464
			2 -- 464
		) -- 464
		texts:put( -- 465
			"xs", -- 465
			talentHint, -- 465
			cx, -- 465
			titleY, -- 465
			toColor(PALETTE.amberCore), -- 465
			0.5, -- 465
			0.5, -- 465
			"Center", -- 465
			1.2, -- 465
			alpha, -- 465
			0.08 -- 465
		) -- 465
		local ti = 0 -- 467
		do -- 467
			ti = 0 -- 468
			while ti < #talentOffers do -- 468
				local box = boxes[ti + 1] -- 469
				local bx = box.x -- 470
				local by = box.y -- 471
				local bh = box.height -- 472
				local cy = by + bh * 0.5 -- 473
				local gpFocus = inputMode == "gamepad" and ti == self.talentSelected -- 474
				local borderCol = gpFocus and PALETTE.rouge or PALETTE.amber -- 475
				uiDraw:drawRect( -- 476
					box, -- 477
					toColor( -- 478
						gpFocus and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 478
						math.floor((gpFocus and 235 or 215) * alpha + 0.5) -- 478
					), -- 478
					gpFocus and 1.5 or 0.9, -- 479
					toColor( -- 480
						borderCol, -- 480
						math.floor((gpFocus and 235 or 185) * alpha + 0.5) -- 480
					) -- 480
				) -- 480
				if inputMode == "kbm" then -- 480
					drawSilkKeycap( -- 483
						uiInkDraw, -- 483
						texts, -- 483
						bx + 8, -- 483
						cy - 11, -- 483
						22, -- 483
						22, -- 483
						"" .. tostring(ti + 1), -- 483
						borderCol, -- 483
						alpha, -- 483
						true -- 483
					) -- 483
					texts:put( -- 484
						"xs", -- 484
						talentNames[talentOffers[ti + 1]], -- 484
						bx + 38, -- 484
						cy, -- 484
						toColor(PALETTE.textBright), -- 484
						0, -- 484
						0.5, -- 484
						"Left", -- 484
						0.6, -- 484
						alpha, -- 484
						0.08 -- 484
					) -- 484
				else -- 484
					drawBlossomDot( -- 486
						uiInkDraw, -- 486
						uiArt, -- 486
						"hud_talent_dot_" .. tostring(ti), -- 486
						bx + 18, -- 486
						cy, -- 486
						gpFocus and 12 or 8, -- 486
						borderCol, -- 486
						alpha, -- 486
						4 -- 486
					) -- 486
					texts:put( -- 487
						"xs", -- 487
						talentNames[talentOffers[ti + 1]], -- 487
						bx + 34, -- 487
						cy, -- 487
						toColor(PALETTE.textBright), -- 487
						0, -- 487
						0.5, -- 487
						"Left", -- 487
						0.6, -- 487
						alpha, -- 487
						0.08 -- 487
					) -- 487
				end -- 487
				ti = ti + 1 -- 468
			end -- 468
		end -- 468
	end -- 468
	if p.room.key == "gate" and p.room.story ~= nil and p.room.story.gate ~= nil then -- 468
		local g = p.room.story.gate -- 496
		if p.phase == "gate-wait" or p.phase == "gate-hand" then -- 496
			local bw = 400 -- 498
			local cx = w * 0.5 -- 499
			local by = h - 64 - safe.top -- 500
			local tied = p.phase == "gate-hand" -- 501
			local ratio = tied and 1 or math.max( -- 502
				0, -- 502
				math.min( -- 502
					1, -- 502
					p.handTicks / math.max(1, p.handNeedTicks) -- 502
				) -- 502
			) -- 502
			local holdInteractKey = getActiveTarget():adaptWorldKeyTag("按住 E", inputMode, gamepadLayout) -- 503
			local reholdInteractKey = getActiveTarget():adaptWorldKeyTag("松开再按住 E", inputMode, gamepadLayout) -- 504
			local label = tied and "我们走吧。" or (p.handTicks > 0 and (("牵起小满 · " .. tostring(p.handTicks)) .. " / ") .. tostring(p.handNeedTicks) or (p.handArmed and holdInteractKey .. " · 把手伸给她" or reholdInteractKey .. " · 把手伸给她")) -- 505
			drawSilkVeil( -- 509
				uiDraw, -- 509
				uiArt, -- 509
				"hud_hand_veil", -- 509
				cx, -- 509
				by + 18, -- 509
				bw + 90, -- 509
				48, -- 509
				PALETTE.inkWash, -- 509
				0.76 * alpha, -- 509
				-1 -- 509
			) -- 509
			drawHairline( -- 510
				uiInkDraw, -- 510
				uiArt, -- 510
				"hud_hand_top", -- 510
				cx, -- 510
				by + 39, -- 510
				bw - 20, -- 510
				PALETTE.amber, -- 510
				0.55 * alpha, -- 510
				false, -- 510
				2 -- 510
			) -- 510
			texts:put( -- 511
				"xs", -- 511
				label, -- 511
				cx, -- 511
				by + 26, -- 511
				toColor(PALETTE.textBright), -- 511
				0.5, -- 511
				0.5, -- 511
				"Center", -- 511
				1.8, -- 511
				alpha, -- 511
				0.08 -- 511
			) -- 511
			local pbw = bw - 80 -- 513
			local pbx = cx - pbw * 0.5 -- 514
			local pby = by + 9 -- 515
			uiInkDraw:drawSegment( -- 516
				Vec2(pbx, pby), -- 516
				Vec2(pbx + pbw, pby), -- 516
				1.4, -- 516
				toColor(PALETTE.silkDim, 115 * alpha) -- 516
			) -- 516
			if ratio > 0.002 then -- 516
				uiInkDraw:drawSegment( -- 518
					Vec2(pbx, pby), -- 518
					Vec2(pbx + pbw * ratio, pby), -- 518
					2.8, -- 518
					toColor(PALETTE.amber, 230 * alpha) -- 518
				) -- 518
				uiInkDraw:drawSegment( -- 519
					Vec2(pbx, pby), -- 519
					Vec2(pbx + pbw * ratio, pby), -- 519
					1, -- 519
					toColor(PALETTE.amberCore, 165 * alpha) -- 519
				) -- 519
			end -- 519
			uiArt:tryPlace( -- 521
				"ink_enso_fine", -- 521
				"hand_knock_1", -- 521
				pbx + pbw * 0.62, -- 521
				pby, -- 521
				11, -- 521
				11, -- 521
				{ -- 521
					color = toColor(PALETTE.amber), -- 522
					opacity = (p.knocks >= 1 and 0.9 or 0.45) * alpha, -- 522
					layer = 3 -- 522
				} -- 522
			) -- 522
			uiArt:tryPlace( -- 524
				"ink_enso_fine", -- 524
				"hand_knock_2", -- 524
				pbx + pbw * 0.72, -- 524
				pby, -- 524
				11, -- 524
				11, -- 524
				{ -- 524
					color = toColor(PALETTE.amber), -- 525
					opacity = (p.knocks >= 2 and 0.9 or 0.45) * alpha, -- 525
					layer = 3 -- 525
				} -- 525
			) -- 525
		end -- 525
		if p.phase == "gate-hold" or p.phase == "gate-idle" then -- 525
			local bw = 400 -- 529
			local cx = w * 0.5 -- 530
			local by = h - 64 - safe.top -- 531
			local ratio = math.max( -- 532
				0, -- 532
				math.min( -- 532
					1, -- 532
					p.gateTick / math.max(1, g.holdTicks) -- 532
				) -- 532
			) -- 532
			local secLeft = math.max(0, (g.holdTicks - p.gateTick) / 60) -- 533
			local secStr = __TS__NumberToFixed(secLeft, 1) -- 534
			drawSilkVeil( -- 536
				uiDraw, -- 536
				uiArt, -- 536
				"hud_gate_veil", -- 536
				cx, -- 536
				by + 18, -- 536
				bw + 90, -- 536
				48, -- 536
				PALETTE.inkWash, -- 536
				0.76 * alpha, -- 536
				-1 -- 536
			) -- 536
			drawHairline( -- 537
				uiInkDraw, -- 537
				uiArt, -- 537
				"hud_gate_top", -- 537
				cx, -- 537
				by + 39, -- 537
				bw - 20, -- 537
				PALETTE.rougeSoft, -- 537
				0.55 * alpha, -- 537
				false, -- 537
				2 -- 537
			) -- 537
			local idleNeedConfirmLabel = assistHintsEnabled and getActiveTarget():adaptHintSentence("绞盘待命 · 按 [E] 重新守门", inputMode, gamepadLayout) or "绞盘待命" -- 539
			local label = p.phase == "gate-idle" and (p.gateNeedConfirm and idleNeedConfirmLabel or "待小满就位 · 绞盘启") or ("城门死守 · 余 " .. secStr) .. " 秒" -- 542
			texts:put( -- 545
				"xs", -- 545
				label, -- 545
				cx, -- 545
				by + 26, -- 545
				toColor(PALETTE.textBright), -- 545
				0.5, -- 545
				0.5, -- 545
				"Center", -- 545
				1.8, -- 545
				alpha, -- 545
				0.08 -- 545
			) -- 545
			local pbw = bw - 80 -- 547
			local pbx = cx - pbw * 0.5 -- 548
			local pby = by + 9 -- 549
			uiInkDraw:drawSegment( -- 550
				Vec2(pbx, pby), -- 550
				Vec2(pbx + pbw, pby), -- 550
				1.4, -- 550
				toColor(PALETTE.silkDim, 115 * alpha) -- 550
			) -- 550
			if ratio > 0.002 then -- 550
				uiInkDraw:drawSegment( -- 552
					Vec2(pbx, pby), -- 552
					Vec2(pbx + pbw * ratio, pby), -- 552
					2.8, -- 552
					toColor(PALETTE.rouge, 230 * alpha) -- 552
				) -- 552
				uiInkDraw:drawSegment( -- 553
					Vec2(pbx, pby), -- 553
					Vec2(pbx + pbw * ratio, pby), -- 553
					1, -- 553
					toColor(PALETTE.crimsonCore, 165 * alpha) -- 553
				) -- 553
			end -- 553
			local waves = {0, 540 / 2700, 900 / 2700, 1500 / 2700} -- 555
			local k = 0 -- 556
			do -- 556
				k = 0 -- 557
				while k < #waves do -- 557
					local wx = pbx + pbw * waves[k + 1] -- 558
					local passed = p.gateSpawned > k -- 559
					if passed then -- 559
						drawBlossomDot( -- 561
							uiInkDraw, -- 561
							uiArt, -- 561
							"gate_wave_" .. tostring(k), -- 561
							wx, -- 561
							pby, -- 561
							10, -- 561
							PALETTE.moonPale, -- 561
							0.92 * alpha, -- 561
							3 -- 561
						) -- 561
					else -- 561
						uiArt:tryPlace( -- 563
							"ink_enso_fine", -- 563
							"gate_wave_" .. tostring(k), -- 563
							wx, -- 563
							pby, -- 563
							11, -- 563
							11, -- 563
							{ -- 563
								color = toColor(PALETTE.rouge), -- 564
								opacity = 0.84 * alpha, -- 564
								layer = 3 -- 564
							} -- 564
						) -- 564
					end -- 564
					k = k + 1 -- 557
				end -- 557
			end -- 557
		end -- 557
		return -- 569
	end -- 569
end -- 438
function HudRenderer.prototype.drawWorldPrompts(self, uiDraw, uiInkDraw, uiArt, texts, prompts, cam, alpha, uiScale, safe, clickMode, inputMode, pointerUi, pointerInside) -- 574
	if clickMode == nil then -- 574
		clickMode = "none" -- 584
	end -- 584
	if inputMode == nil then -- 584
		inputMode = "kbm" -- 585
	end -- 585
	if pointerInside == nil then -- 585
		pointerInside = false -- 587
	end -- 587
	local bob = math.sin(self.time * 3.4) * 2.8 -- 589
	local viewW = cam.viewW / uiScale -- 590
	local viewH = cam.viewH / uiScale -- 591
	local i = 0 -- 592
	do -- 592
		i = 0 -- 593
		while i < #prompts do -- 593
			local pr = prompts[i + 1] -- 594
			local keyW = math.max( -- 595
				24, -- 595
				visualTextWidth(pr.keyTag, 15) + 16 -- 595
			) -- 595
			local labelW = visualTextWidth(pr.label, 15) -- 596
			local pillW = keyW + labelW + 24 -- 597
			local padX = math.max(115, pillW * 0.5 + 24) -- 598
			local point = cam:worldToScreen(pr.x, pr.y) -- 599
			local sx = math.max( -- 600
				padX + safe.left, -- 600
				math.min(viewW - padX - safe.right, point.x / uiScale) -- 600
			) -- 600
			local sy = math.max( -- 601
				96 + safe.bottom, -- 601
				math.min(viewH - 110 - safe.top, point.y / uiScale + bob) -- 601
			) -- 601
			local px = sx - pillW * 0.5 -- 603
			local py = sy - 12 -- 604
			local pillRect = Rect(px - 10, py - 5, pillW + 20, 34) -- 605
			local hover = i == 0 and clickMode ~= "none" and inputMode == "kbm" and pointerInside and pointerUi ~= nil and pillRect:containsPoint(pointerUi) -- 606
			if i == 0 and clickMode ~= "none" then -- 606
				self.lastInteractPromptRect = pillRect -- 609
				self.lastInteractPromptMode = clickMode -- 610
			end -- 610
			local accent = hover and PALETTE.amberCore or (pr.urgent and PALETTE.rouge or PALETTE.silkLine) -- 612
			uiInkDraw:drawSegment( -- 614
				Vec2(sx, sy - 14), -- 614
				Vec2(sx, sy - 27), -- 614
				0.8, -- 614
				toColor(accent, 135 * alpha) -- 614
			) -- 614
			drawBlossomDot( -- 615
				uiInkDraw, -- 615
				uiArt, -- 615
				"wp_anchor_" .. tostring(i), -- 615
				sx, -- 615
				sy - 28, -- 615
				7, -- 615
				accent, -- 615
				0.85 * alpha, -- 615
				3 -- 615
			) -- 615
			drawSilkVeil( -- 617
				uiDraw, -- 617
				uiArt, -- 617
				"wp_bg_" .. tostring(i), -- 617
				sx, -- 617
				py + 12, -- 617
				pillW + 40, -- 617
				32, -- 617
				hover and PALETTE.inkWarm or PALETTE.inkWash, -- 617
				(hover and 0.9 or 0.78) * alpha, -- 617
				0 -- 617
			) -- 617
			if hover then -- 617
				uiInkDraw:drawRect( -- 619
					pillRect, -- 619
					Color(0, 0, 0, 0), -- 619
					1, -- 619
					toColor(PALETTE.amberCore, 210 * alpha) -- 619
				) -- 619
			end -- 619
			drawHairline( -- 621
				uiInkDraw, -- 621
				uiArt, -- 621
				"wp_line_" .. tostring(i), -- 621
				sx, -- 621
				py + 24, -- 621
				pillW + 4, -- 621
				accent, -- 621
				(hover and 0.78 or 0.45) * alpha, -- 621
				false, -- 621
				2 -- 621
			) -- 621
			drawSilkKeycap( -- 622
				uiInkDraw, -- 622
				texts, -- 622
				px + 2, -- 622
				py + 2, -- 622
				keyW, -- 622
				20, -- 622
				pr.keyTag, -- 622
				accent, -- 622
				alpha, -- 622
				pr.urgent or hover -- 622
			) -- 622
			texts:put( -- 623
				"xs", -- 623
				pr.label, -- 623
				px + keyW + 12, -- 623
				py + 12, -- 623
				toColor(hover and PALETTE.amberCore or PALETTE.textBright), -- 623
				0, -- 623
				0.5, -- 623
				"Left", -- 623
				0.8, -- 623
				alpha, -- 623
				0.08 -- 623
			) -- 623
			i = i + 1 -- 593
		end -- 593
	end -- 593
end -- 574
function HudRenderer.prototype.drawReticle(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, uiScale, touchMode) -- 627
	local mx = p.aimX / uiScale -- 637
	local my = p.aimY / uiScale -- 638
	if mx <= 0 and my <= 0 then -- 638
		return -- 640
	end -- 640
	if p.childMode then -- 640
		local aiming = p.room.key == "village" and p.hasBottle -- 644
		if touchMode and (not aiming or p.aimHold <= 0) then -- 644
			return -- 646
		end -- 646
		local col = aiming and PALETTE.amberCore or PALETTE.silkDim -- 648
		uiInkDraw:drawDot( -- 649
			Vec2(mx, my), -- 649
			aiming and 2 or 1.6, -- 649
			toColor(col, aiming and 215 or 120) -- 649
		) -- 649
		if aiming then -- 649
			local sz = p.aimHold > 0 and 32 or 24 -- 651
			uiArt:tryPlace( -- 652
				"ink_enso_fine", -- 652
				"reticle_child", -- 652
				mx, -- 652
				my, -- 652
				sz, -- 652
				sz, -- 652
				{ -- 652
					color = toColor(PALETTE.amberCore), -- 653
					opacity = 0.82, -- 653
					angle = self.time * 24, -- 653
					layer = 5 -- 653
				} -- 653
			) -- 653
		end -- 653
		return -- 656
	end -- 656
	local wAim = cam:screenToWorld(p.aimX, p.aimY) -- 659
	local onEnemy = false -- 660
	local i = 0 -- 661
	do -- 661
		i = 0 -- 662
		while i < #p.enemies do -- 662
			local e = p.enemies[i + 1] -- 663
			local ey = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 664
			if e.alive and math.abs(wAim.x - e.x) <= e.w * 0.85 and wAim.y >= ey - 6 and wAim.y <= ey + e.h + 6 then -- 664
				onEnemy = true -- 666
			end -- 666
			i = i + 1 -- 662
		end -- 662
	end -- 662
	local col = onEnemy and PALETTE.rouge or PALETTE.textBright -- 670
	local gap = (onEnemy and 5.5 or 7) + vfx.crosshairKick * 0.72 -- 671
	local arm = onEnemy and 8.5 or 9.5 -- 672
	local bg = Color(10, 12, 18, 160) -- 673
	uiInkDraw:drawSegment( -- 675
		Vec2(mx - gap - arm, my), -- 675
		Vec2(mx - gap, my), -- 675
		2.1, -- 675
		bg -- 675
	) -- 675
	uiInkDraw:drawSegment( -- 676
		Vec2(mx + gap, my), -- 676
		Vec2(mx + gap + arm, my), -- 676
		2.1, -- 676
		bg -- 676
	) -- 676
	uiInkDraw:drawSegment( -- 677
		Vec2(mx, my - gap - arm), -- 677
		Vec2(mx, my - gap), -- 677
		2.1, -- 677
		bg -- 677
	) -- 677
	uiInkDraw:drawSegment( -- 678
		Vec2(mx, my + gap), -- 678
		Vec2(mx, my + gap + arm), -- 678
		2.1, -- 678
		bg -- 678
	) -- 678
	uiInkDraw:drawSegment( -- 680
		Vec2(mx - gap - arm, my), -- 680
		Vec2(mx - gap, my), -- 680
		1.1, -- 680
		toColor(col, 230) -- 680
	) -- 680
	uiInkDraw:drawSegment( -- 681
		Vec2(mx + gap, my), -- 681
		Vec2(mx + gap + arm, my), -- 681
		1.1, -- 681
		toColor(col, 230) -- 681
	) -- 681
	uiInkDraw:drawSegment( -- 682
		Vec2(mx, my - gap - arm), -- 682
		Vec2(mx, my - gap), -- 682
		1.1, -- 682
		toColor(col, 230) -- 682
	) -- 682
	uiInkDraw:drawSegment( -- 683
		Vec2(mx, my + gap), -- 683
		Vec2(mx, my + gap + arm), -- 683
		1.1, -- 683
		toColor(col, 230) -- 683
	) -- 683
	uiInkDraw:drawDot( -- 684
		Vec2(mx, my), -- 684
		1.8, -- 684
		toColor(onEnemy and PALETTE.crimsonCore or PALETTE.textBright, 240) -- 684
	) -- 684
	if onEnemy then -- 684
		local sz = 30 + math.sin(self.time * 11) * 1.8 -- 687
		uiArt:tryPlace( -- 688
			"ink_enso_fine", -- 688
			"reticle_lock", -- 688
			mx, -- 688
			my, -- 688
			sz, -- 688
			sz, -- 688
			{ -- 688
				color = toColor(PALETTE.rouge), -- 689
				opacity = 0.88, -- 689
				angle = self.time * 38, -- 689
				layer = 5 -- 689
			} -- 689
		) -- 689
		fillRadialGlow( -- 691
			uiGlow, -- 691
			mx, -- 691
			my, -- 691
			16, -- 691
			16, -- 691
			toColor(PALETTE.rouge, 30), -- 691
			Color(182, 58, 56, 0), -- 691
			10 -- 691
		) -- 691
	end -- 691
end -- 627
return ____exports -- 627