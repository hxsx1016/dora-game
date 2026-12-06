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
	local hudAlpha = math.max(0, 1 - letterboxFrac * 1.15) -- 123
	self.lastInteractPromptRect = nil -- 124
	self.lastInteractPromptMode = "none" -- 125
	self.activeWorldPrompt = false -- 126
	self.activeWorldPromptUiPos = nil -- 127
	if screenHud and hudAlpha > 0.05 then -- 127
		if p.childMode then -- 127
			self:drawChildStatus( -- 131
				uiDraw, -- 131
				uiInkDraw, -- 131
				uiArt, -- 131
				texts, -- 131
				p, -- 131
				h, -- 131
				hudAlpha, -- 131
				assistHintsEnabled, -- 131
				inputMode, -- 131
				gamepadLayout, -- 131
				safe -- 131
			) -- 131
		else -- 131
			self:drawSoldierStatus( -- 133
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
		end -- 133
		local effectivePauseAvoid = touchOverlayVisible and (touchPauseAvoidUi ~= nil and touchPauseAvoidUi or 208) or 0 -- 136
		self:drawChapterBadge( -- 139
			uiDraw, -- 139
			uiInkDraw, -- 139
			uiArt, -- 139
			texts, -- 139
			p, -- 139
			w, -- 139
			h, -- 139
			hudAlpha, -- 139
			inputMode, -- 139
			safe, -- 139
			touchOverlayVisible, -- 139
			pointerUi, -- 139
			pointerInside, -- 139
			effectivePauseAvoid -- 139
		) -- 139
		self:drawContextualObjective( -- 140
			uiDraw, -- 140
			uiInkDraw, -- 140
			uiArt, -- 140
			texts, -- 140
			p, -- 140
			w, -- 140
			h, -- 140
			hudAlpha, -- 140
			assistHintsEnabled, -- 140
			inputMode, -- 140
			gamepadLayout, -- 140
			safe -- 140
		) -- 140
		if not skipWorldOverlays and assistHintsEnabled then -- 140
			local prompt = deriveWorldPrompt(p) -- 143
			if prompt ~= nil then -- 143
				self.activeWorldPrompt = true -- 145
				local clickMode = prompt.keyTag == "E" and "tap" or ((prompt.keyTag == "按住 E" or prompt.keyTag == "松开再按住 E") and "hold" or "none") -- 146
				local adapted = { -- 149
					x = prompt.x, -- 150
					y = prompt.y, -- 151
					keyTag = getActiveTarget():adaptWorldKeyTag(prompt.keyTag, inputMode, gamepadLayout), -- 152
					label = prompt.label, -- 153
					urgent = prompt.urgent, -- 154
					progress = prompt.progress -- 155
				} -- 155
				self:drawWorldPrompts( -- 157
					uiDraw, -- 157
					uiInkDraw, -- 157
					uiArt, -- 157
					uiGlow, -- 157
					texts, -- 157
					{adapted}, -- 157
					cam, -- 157
					hudAlpha, -- 157
					uiScale, -- 157
					safe, -- 157
					clickMode, -- 157
					inputMode, -- 157
					pointerUi, -- 157
					pointerInside -- 157
				) -- 157
			end -- 157
		end -- 157
		if not skipWorldOverlays and vfx.deflectFlash > 0.25 then -- 157
			local dx = cam:sx(vfx.deflectX) / uiScale -- 162
			local dy = cam:sy(vfx.deflectY) / uiScale + 34 + (1 - vfx.deflectFlash) * 16 -- 163
			texts:put( -- 164
				"sm", -- 164
				"掩体挡下", -- 164
				dx, -- 164
				dy, -- 164
				toColor(PALETTE.textBright), -- 164
				0.5, -- 164
				0.5, -- 164
				"Center", -- 164
				2, -- 164
				vfx.deflectFlash, -- 164
				0.1 -- 164
			) -- 164
		end -- 164
	end -- 164
	local inTowerEnding = p.room.key == "tower" and p.phase ~= "tower-wait" -- 169
	local inPrologueIntro = (p.room.key == "prologue" or p.room.key == "city_night") and (p.phase == "prologue-wake" or p.phase == "prologue-shadow" or p.phase == "prologue-escape" or p.phase == "prologue-hide") -- 170
	local canRetryNow = not inTowerEnding and not inPrologueIntro and not p.craftBench.active and not p.reloadOpen and not p.escortFailed and not p.talentModalActive -- 172
	if screenHud and retryHoldProgress > 0.02 and canRetryNow then -- 172
		local cx = w * 0.5 -- 174
		local cy = h - 32 - safe.top -- 175
		local bw = 240 -- 176
		local isMaleRoguelike = p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom() -- 177
		local holdKey = inputMode == "gamepad" and "BACK" or "R" -- 178
		local holdLabel = isMaleRoguelike and ("长按 " .. holdKey) .. " 重开本轮护送" or ("长按 " .. holdKey) .. " 重试检查点" -- 179
		drawSilkVeil( -- 180
			uiDraw, -- 180
			uiArt, -- 180
			"hud_retry_hold_veil", -- 180
			cx, -- 180
			cy, -- 180
			bw + 60, -- 180
			34, -- 180
			PALETTE.inkWarm, -- 180
			0.84, -- 180
			2 -- 180
		) -- 180
		texts:put( -- 181
			"xs", -- 181
			holdLabel, -- 181
			cx, -- 181
			cy + 7, -- 181
			toColor(PALETTE.amberCore), -- 181
			0.5, -- 181
			0.5, -- 181
			"Center", -- 181
			1, -- 181
			0.96, -- 181
			0.08 -- 181
		) -- 181
		local x0 = cx - bw * 0.44 -- 182
		local x1 = cx + bw * 0.44 -- 183
		uiInkDraw:drawSegment( -- 184
			Vec2(x0, cy - 8), -- 184
			Vec2(x1, cy - 8), -- 184
			1.4, -- 184
			toColor(PALETTE.silkDim, 120) -- 184
		) -- 184
		uiInkDraw:drawSegment( -- 185
			Vec2(x0, cy - 8), -- 185
			Vec2( -- 185
				x0 + (x1 - x0) * math.min(1, retryHoldProgress), -- 185
				cy - 8 -- 185
			), -- 185
			2.8, -- 185
			toColor(PALETTE.rouge, 235) -- 185
		) -- 185
	end -- 185
	if not screenHud and not skipWorldOverlays and not suppressReticle then -- 185
		self:drawReticleOverlay( -- 189
			uiInkDraw, -- 189
			uiArt, -- 189
			uiGlow, -- 189
			p, -- 189
			cam, -- 189
			vfx, -- 189
			letterboxFrac, -- 189
			uiScale, -- 189
			inputMode == "touch" -- 189
		) -- 189
	end -- 189
end -- 92
function HudRenderer.prototype.talentCardRects(self, w, h, count, touchMode, safeTop) -- 194
	if touchMode == nil then -- 194
		touchMode = false -- 194
	end -- 194
	if safeTop == nil then -- 194
		safeTop = 0 -- 194
	end -- 194
	if self.talentRectProvider ~= nil then -- 194
		return self:talentRectProvider( -- 196
			w, -- 196
			h, -- 196
			count, -- 196
			touchMode, -- 196
			safeTop -- 196
		) -- 196
	end -- 196
	local out = {} -- 198
	if count <= 0 then -- 198
		return out -- 200
	end -- 200
	local cardW = touchMode and 212 or 204 -- 202
	local cardH = touchMode and 50 or 38 -- 203
	local gap = 14 -- 204
	local totalW = count * cardW + (count - 1) * gap -- 205
	local startX = (w - totalW) * 0.5 -- 206
	local y = h - (touchMode and 132 or 120) - safeTop -- 207
	local i = 0 -- 208
	do -- 208
		i = 0 -- 209
		while i < count do -- 209
			out[#out + 1] = Rect(startX + i * (cardW + gap), y, cardW, cardH) -- 210
			i = i + 1 -- 209
		end -- 209
	end -- 209
	return out -- 212
end -- 194
function HudRenderer.prototype.drawReticleOverlay(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, letterboxFrac, uiScale, touchMode) -- 216
	if touchMode == nil then -- 216
		touchMode = false -- 225
	end -- 225
	if not p.paused and letterboxFrac < 0.5 and not p.gripping and p.escort.state ~= "calming" and not p.gateNeedConfirm and p.phase ~= "prologue-give" then -- 225
		self:drawReticle( -- 229
			uiInkDraw, -- 229
			uiArt, -- 229
			uiGlow, -- 229
			p, -- 229
			cam, -- 229
			vfx, -- 229
			uiScale, -- 229
			touchMode -- 229
		) -- 229
	end -- 229
end -- 216
function HudRenderer.prototype.drawSoldierStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 233
	local bx = 28 + safe.left -- 246
	local by = h - 72 - safe.top -- 247
	local lowHp = p.hp <= 1 -- 248
	local segCount = math.max(1, p.maxHp) -- 250
	local segW = segCount >= 5 and 42 or 54 -- 251
	local segH = 9 -- 252
	local gap = segCount >= 5 and 6 or 8 -- 253
	local veilW = math.max(340, 124 + segCount * (segW + gap)) -- 254
	drawSilkVeil( -- 255
		uiDraw, -- 255
		uiArt, -- 255
		"hud_soldier_veil", -- 255
		bx + veilW * 0.44, -- 255
		by + 24, -- 255
		veilW, -- 255
		56, -- 255
		PALETTE.inkWash, -- 255
		0.62 * alpha, -- 255
		-1 -- 255
	) -- 255
	texts:put( -- 256
		"md", -- 256
		"戍", -- 256
		bx + 16, -- 256
		by + 25, -- 256
		toColor(lowHp and PALETTE.rouge or PALETTE.cyanCore), -- 256
		0.5, -- 256
		0.5, -- 256
		"Center", -- 256
		0, -- 256
		alpha, -- 256
		0.1 -- 256
	) -- 256
	uiInkDraw:drawSegment( -- 257
		Vec2(bx + 32, by + 9), -- 257
		Vec2(bx + 32, by + 40), -- 257
		0.8, -- 257
		toColor(PALETTE.silkDim, 130 * alpha) -- 257
	) -- 257
	texts:put( -- 258
		"xs", -- 258
		"周戍 · 体力", -- 258
		bx + 44, -- 258
		by + 36, -- 258
		toColor(PALETTE.textMid), -- 258
		0, -- 258
		0.5, -- 258
		"Left", -- 258
		1.4, -- 258
		alpha, -- 258
		0.08 -- 258
	) -- 258
	local barX = bx + 44 -- 260
	local barY = by + 16 -- 261
	local i = 0 -- 263
	do -- 263
		i = 0 -- 264
		while i < segCount do -- 264
			local sx = barX + i * (segW + gap) -- 265
			local scx = sx + segW * 0.5 -- 266
			if not uiArt:tryPlace( -- 266
				"ink_bamboo_slot", -- 267
				"hp_slot_" .. tostring(i), -- 267
				scx, -- 267
				barY, -- 267
				segW, -- 267
				segH, -- 267
				{ -- 267
					color = toColor(PALETTE.silkDim), -- 268
					opacity = 0.72 * alpha, -- 268
					layer = 1 -- 268
				} -- 268
			) then -- 268
				uiInkDraw:drawRect( -- 270
					Rect(sx, barY - 3, segW, 6), -- 270
					Color(0, 0, 0, 0), -- 270
					0.8, -- 270
					toColor(PALETTE.silkDim, 145 * alpha) -- 270
				) -- 270
			end -- 270
			if self.ghostHp > i and self.ghostHp > p.hp then -- 270
				local frac = math.min(1, self.ghostHp - i) -- 273
				uiInkDraw:drawRect( -- 274
					Rect(sx + 3, barY - 2, (segW - 6) * frac, 4), -- 274
					toColor(PALETTE.crimsonCore, 150 * alpha) -- 274
				) -- 274
			end -- 274
			if p.hp > i then -- 274
				local pulse = lowHp and 0.72 + 0.28 * math.sin(self.time * 7) or 1 -- 277
				local fillCol = lowHp and PALETTE.rouge or PALETTE.moonPale -- 278
				if not uiArt:tryPlace( -- 278
					"ink_bamboo_slip", -- 279
					"hp_fill_" .. tostring(i), -- 279
					scx, -- 279
					barY, -- 279
					segW, -- 279
					segH, -- 279
					{ -- 279
						color = toColor(fillCol), -- 280
						opacity = 0.94 * alpha * pulse, -- 280
						layer = 2 -- 280
					} -- 280
				) then -- 280
					uiInkDraw:drawRect( -- 282
						Rect(sx + 2, barY - 2.5, segW - 4, 5), -- 282
						toColor(fillCol, 230 * alpha * pulse) -- 282
					) -- 282
				end -- 282
			end -- 282
			i = i + 1 -- 264
		end -- 264
	end -- 264
	local covX = barX + segCount * (segW + gap) + 6 -- 287
	local hasAliveEnemy = false -- 288
	do -- 288
		i = 0 -- 289
		while i < #p.enemies do -- 289
			if p.enemies[i + 1].alive then -- 289
				hasAliveEnemy = true -- 291
				break -- 292
			end -- 292
			i = i + 1 -- 289
		end -- 289
	end -- 289
	if p.coverHug then -- 289
		if hasAliveEnemy and not p.coverBlocking then -- 289
			uiInkDraw:drawRect( -- 297
				Rect(covX, barY - 9, 72, 18), -- 297
				toColor(PALETTE.inkWarm, 185 * alpha), -- 297
				0.8, -- 297
				toColor(PALETTE.amber, 200 * alpha) -- 297
			) -- 297
			texts:put( -- 298
				"xs", -- 298
				"背向掩体", -- 298
				covX + 36, -- 298
				barY, -- 298
				toColor(PALETTE.amberCore), -- 298
				0.5, -- 298
				0.5, -- 298
				"Center", -- 298
				0.6, -- 298
				alpha, -- 298
				0 -- 298
			) -- 298
		else -- 298
			uiInkDraw:drawRect( -- 300
				Rect(covX, barY - 9, 54, 18), -- 300
				toColor(PALETTE.cyanDim, 165 * alpha), -- 300
				0.8, -- 300
				toColor(PALETTE.cyanCore, 180 * alpha) -- 300
			) -- 300
			texts:put( -- 301
				"xs", -- 301
				"掩体中", -- 301
				covX + 27, -- 301
				barY, -- 301
				toColor(PALETTE.textBright), -- 301
				0.5, -- 301
				0.5, -- 301
				"Center", -- 301
				0.6, -- 301
				alpha, -- 301
				0 -- 301
			) -- 301
		end -- 301
	elseif assistHintsEnabled and p.coverNear then -- 301
		uiInkDraw:drawRect( -- 304
			Rect(covX, barY - 9, 54, 18), -- 304
			Color( -- 304
				14, -- 304
				17, -- 304
				25, -- 304
				math.floor(150 * alpha + 0.5) -- 304
			), -- 304
			0.8, -- 304
			toColor(PALETTE.silkLine, 165 * alpha) -- 304
		) -- 304
		texts:put( -- 305
			"xs", -- 305
			"可贴靠", -- 305
			covX + 27, -- 305
			barY, -- 305
			toColor(PALETTE.textMid), -- 305
			0.5, -- 305
			0.5, -- 305
			"Center", -- 305
			0.6, -- 305
			alpha, -- 305
			0.08 -- 305
		) -- 305
	end -- 305
	local ____p_isCampaign_5 = p.isCampaign -- 308
	if ____p_isCampaign_5 then -- 308
		local ____opt_0 = p.room.campaign -- 308
		local ____temp_4 = (____opt_0 and ____opt_0.chapter) == "S" -- 308
		if not ____temp_4 then -- 308
			local ____opt_2 = p.room.campaign -- 308
			____temp_4 = (____opt_2 and ____opt_2.chapter) == "C" -- 308
		end -- 308
		____p_isCampaign_5 = ____temp_4 -- 308
	end -- 308
	local showCampaignFear = (____p_isCampaign_5 or p:isCityExplore()) and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming") -- 308
	if p.room.key == "prologue" or p.room.key == "street" or p.room.key == "checkpoint" or showCampaignFear then -- 308
		local subY = by - 24 -- 311
		local frozen = p.escort.state == "frozen" -- 312
		local calming = p.escort.state == "calming" -- 313
		drawSilkVeil( -- 315
			uiDraw, -- 315
			uiArt, -- 315
			"hud_fear_veil", -- 315
			bx + 126, -- 315
			subY + 6, -- 315
			260, -- 315
			30, -- 315
			frozen and PALETTE.inkWarm or PALETTE.inkWash, -- 315
			0.64 * alpha, -- 315
			-1 -- 315
		) -- 315
		texts:put( -- 316
			"xs", -- 316
			"小满 · 惊惧", -- 316
			bx + 14, -- 316
			subY + 6, -- 316
			toColor(frozen and PALETTE.crimsonCore or PALETTE.textMid), -- 316
			0, -- 316
			0.5, -- 316
			"Left", -- 316
			1, -- 316
			alpha, -- 316
			0.08 -- 316
		) -- 316
		local k = 0 -- 318
		do -- 318
			k = 0 -- 319
			while k < FEAR_MAX do -- 319
				local dx = bx + 114 + k * 20 -- 320
				local dy = subY + 6 -- 321
				local lit = k < p.escort.fear -- 322
				local dc = frozen and PALETTE.rouge or PALETTE.amber -- 323
				uiArt:tryPlace( -- 324
					"ink_enso_fine", -- 324
					"fear_ring_" .. tostring(k), -- 324
					dx, -- 324
					dy, -- 324
					14, -- 324
					14, -- 324
					{ -- 324
						color = toColor(lit and dc or PALETTE.silkLine), -- 325
						opacity = (lit and 0.92 or 0.64) * alpha, -- 325
						layer = 2 -- 325
					} -- 325
				) -- 325
				if lit then -- 325
					drawBlossomDot( -- 328
						uiInkDraw, -- 328
						uiArt, -- 328
						"fear_dot_" .. tostring(k), -- 328
						dx, -- 328
						dy, -- 328
						10, -- 328
						dc, -- 328
						0.96 * alpha, -- 328
						3 -- 328
					) -- 328
				end -- 328
				k = k + 1 -- 319
			end -- 319
		end -- 319
		if frozen then -- 319
			local pulse = 0.65 + 0.35 * math.sin(self.time * 7) -- 333
			if assistHintsEnabled then -- 333
				local calmKey = getActiveTarget():adaptWorldKeyTag("E", inputMode, gamepadLayout) -- 335
				local keyW = math.max( -- 336
					22, -- 336
					visualTextWidth(calmKey, 15) + 10 -- 336
				) -- 336
				drawSilkKeycap( -- 337
					uiInkDraw, -- 337
					texts, -- 337
					bx + 170, -- 337
					subY - 5, -- 337
					keyW, -- 337
					22, -- 337
					calmKey, -- 337
					PALETTE.rouge, -- 337
					alpha * pulse, -- 337
					true -- 337
				) -- 337
				texts:put( -- 338
					"xs", -- 338
					"轻敲安抚", -- 338
					bx + 176 + keyW, -- 338
					subY + 6, -- 338
					toColor(PALETTE.crimsonCore), -- 338
					0, -- 338
					0.5, -- 338
					"Left", -- 338
					0.8, -- 338
					alpha * pulse, -- 338
					0.08 -- 338
				) -- 338
			else -- 338
				texts:put( -- 340
					"xs", -- 340
					"受惊停步", -- 340
					bx + 172, -- 340
					subY + 6, -- 340
					toColor(PALETTE.crimsonCore), -- 340
					0, -- 340
					0.5, -- 340
					"Left", -- 340
					0.8, -- 340
					alpha * pulse, -- 340
					0.08 -- 340
				) -- 340
			end -- 340
		elseif calming then -- 340
			texts:put( -- 343
				"xs", -- 343
				"轻敲安抚中", -- 343
				bx + 172, -- 343
				subY + 6, -- 343
				toColor(PALETTE.emerald), -- 343
				0, -- 343
				0.5, -- 343
				"Left", -- 343
				0.8, -- 343
				alpha, -- 343
				0.08 -- 343
			) -- 343
		end -- 343
	end -- 343
	if not self.roguelikeUiHandled then -- 343
		local ranks = p:getStoryTalentRanks() -- 348
		if ranks ~= nil then -- 348
			local parts = {} -- 350
			if ranks.vitality > 0 then -- 350
				parts[#parts + 1] = "厚甲" .. tostring(ranks.vitality) -- 351
			end -- 351
			if ranks.focus > 0 then -- 351
				parts[#parts + 1] = "凝神" .. tostring(ranks.focus) -- 352
			end -- 352
			if ranks.guard > 0 then -- 352
				parts[#parts + 1] = "护身" .. tostring(ranks.guard) -- 353
			end -- 353
			if ranks.salvage > 0 then -- 353
				parts[#parts + 1] = "拾料" .. tostring(ranks.salvage) -- 354
			end -- 354
			if #parts > 0 then -- 354
				local subY = by - 22 -- 356
				local txt = "本领 · " .. table.concat(parts, " · ") -- 357
				drawSilkVeil( -- 358
					uiDraw, -- 358
					uiArt, -- 358
					"hud_talent_ranks_veil", -- 358
					bx + 126, -- 358
					subY + 6, -- 358
					260, -- 358
					26, -- 358
					PALETTE.inkWash, -- 358
					0.56 * alpha, -- 358
					-1 -- 358
				) -- 358
				texts:put( -- 359
					"xs", -- 359
					txt, -- 359
					bx + 14, -- 359
					subY + 6, -- 359
					toColor(PALETTE.amberCore), -- 359
					0, -- 359
					0.5, -- 359
					"Left", -- 359
					0.8, -- 359
					alpha, -- 359
					0.08 -- 359
				) -- 359
			end -- 359
		elseif p.isCampaign and p.room.campaign ~= nil and (p.room.campaign.chapter == "S" or p.room.campaign.chapter == "C") then -- 359
			local inv = p.run.inventory -- 362
			local items = {} -- 363
			if inv.shield > 0 then -- 363
				items[#items + 1] = "残盾" .. tostring(inv.shield) -- 364
			end -- 364
			if inv.wedge > 0 then -- 364
				items[#items + 1] = "木楔" .. tostring(inv.wedge) -- 365
			end -- 365
			if inv.ammo > 0 then -- 365
				items[#items + 1] = "弹包" .. tostring(inv.ammo) -- 366
			end -- 366
			if inv.scrap > 0 then -- 366
				items[#items + 1] = "木料" .. tostring(inv.scrap) -- 367
			end -- 367
			local companionText = p.run.joined and "小满同行" or "小满等待" -- 368
			local summary = #items > 0 and (companionText .. " · ") .. table.concat(items, " ") or companionText -- 369
			local subY = by - 22 -- 370
			drawSilkVeil( -- 371
				uiDraw, -- 371
				uiArt, -- 371
				"hud_camp_veil", -- 371
				bx + 126, -- 371
				subY + 6, -- 371
				260, -- 371
				26, -- 371
				PALETTE.inkWash, -- 371
				0.54 * alpha, -- 371
				-1 -- 371
			) -- 371
			texts:put( -- 372
				"xs", -- 372
				summary, -- 372
				bx + 14, -- 372
				subY + 6, -- 372
				toColor(p.run.joined and PALETTE.cyanCore or PALETTE.amberCore), -- 372
				0, -- 372
				0.5, -- 372
				"Left", -- 372
				0.8, -- 372
				alpha, -- 372
				0.08 -- 372
			) -- 372
		end -- 372
	end -- 372
end -- 233
function HudRenderer.prototype.drawChildStatus(self, uiDraw, uiInkDraw, uiArt, texts, p, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 377
	local bx = 28 + safe.left -- 390
	local by = h - 68 - safe.top -- 391
	local alert = p.scavChase or p.dogState == "chase" or p.dogState == "ear" or p.scavSee > 0 -- 392
	local hiddenInBrush = p.inBrushCover and not alert -- 393
	local leadCol = alert and PALETTE.rouge or ((p.player.crouch or hiddenInBrush) and PALETTE.emerald or PALETTE.amberCore) -- 394
	drawSilkVeil( -- 396
		uiDraw, -- 396
		uiArt, -- 396
		"hud_child_veil", -- 396
		bx + 144, -- 396
		by + 22, -- 396
		316, -- 396
		48, -- 396
		alert and PALETTE.inkWarm or PALETTE.inkWash, -- 396
		0.58 * alpha, -- 396
		-1 -- 396
	) -- 396
	texts:put( -- 397
		"md", -- 397
		alert and "危" or (hiddenInBrush and "隐" or "满"), -- 397
		bx + 16, -- 397
		by + 22, -- 397
		toColor(leadCol), -- 397
		0.5, -- 397
		0.5, -- 397
		"Center", -- 397
		0, -- 397
		alpha, -- 397
		0.1 -- 397
	) -- 397
	uiInkDraw:drawSegment( -- 398
		Vec2(bx + 32, by + 7), -- 398
		Vec2(bx + 32, by + 37), -- 398
		0.8, -- 398
		toColor(PALETTE.silkDim, 130 * alpha) -- 398
	) -- 398
	texts:put( -- 399
		"xs", -- 399
		"小满 · 潜行", -- 399
		bx + 44, -- 399
		by + 33, -- 399
		toColor(PALETTE.amberCore), -- 399
		0, -- 399
		0.5, -- 399
		"Left", -- 399
		1.4, -- 399
		alpha, -- 399
		0.08 -- 399
	) -- 399
	local posture = assistHintsEnabled and "轻步前行 · 保持隐蔽" or "轻步前行" -- 401
	local col = PALETTE.textMid -- 402
	if alert then -- 402
		posture = (p.scavChase or p.dogState == "chase") and (assistHintsEnabled and "已被发现 · 速寻隐蔽" or "已被发现") or (assistHintsEnabled and "引起警觉 · 停步蹲伏" or "引起警觉") -- 404
		col = PALETTE.crimsonCore -- 407
	elseif hiddenInBrush then -- 407
		posture = assistHintsEnabled and "草丛隐蔽 · 猎犬难察" or "草丛隐蔽" -- 409
		col = PALETTE.emerald -- 410
	elseif p.player.crouch then -- 410
		posture = assistHintsEnabled and "低姿伏行 · 匿迹于影" or "低姿伏行" -- 412
		col = PALETTE.emerald -- 413
	elseif p.hasBottle then -- 413
		posture = assistHintsEnabled and getActiveTarget():adaptHintSentence(inputMode == "kbm" and "手持陶瓶 · 按住 [F] 或左键瞄投" or "手持陶瓶 · 按住 [F] 瞄投", inputMode, gamepadLayout) or "手持陶瓶" -- 415
		col = PALETTE.amberCore -- 422
	end -- 422
	texts:put( -- 424
		"xs", -- 424
		posture, -- 424
		bx + 44, -- 424
		by + 12, -- 424
		toColor(col), -- 424
		0, -- 424
		0.5, -- 424
		"Left", -- 424
		0.6, -- 424
		alpha, -- 424
		0.08 -- 424
	) -- 424
end -- 377
function HudRenderer.prototype.drawChapterBadge(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, inputMode, safe, touchOverlayVisible, pointerUi, pointerInside, pauseAvoidUi) -- 427
	if pointerInside == nil then -- 427
		pointerInside = false -- 440
	end -- 440
	if pauseAvoidUi == nil then -- 440
		pauseAvoidUi = 0 -- 441
	end -- 441
	local theme = themeOf(p.room.key) -- 443
	local rx = w - 32 - safe.right - pauseAvoidUi -- 444
	local cy = h - 44 - safe.top -- 445
	local pauseTip = inputMode == "gamepad" and "START 暂歇" or "Esc / 点击 暂歇" -- 446
	local box = self:getChapterPauseRect(w, h, safe, touchOverlayVisible) -- 447
	local hover = inputMode == "kbm" and not touchOverlayVisible and pointerInside and pointerUi ~= nil and box.width > 0 and box:containsPoint(pointerUi) -- 448
	drawSilkVeil( -- 451
		uiDraw, -- 451
		uiArt, -- 451
		"hud_chap_veil", -- 451
		rx - 82, -- 451
		cy, -- 451
		240, -- 451
		44, -- 451
		hover and PALETTE.inkWarm or PALETTE.inkWash, -- 451
		(hover and 0.72 or 0.44) * alpha, -- 451
		-1 -- 451
	) -- 451
	if hover then -- 451
		uiInkDraw:drawRect( -- 453
			box, -- 453
			Color(0, 0, 0, 0), -- 453
			0.9, -- 453
			toColor(PALETTE.amber, 175 * alpha) -- 453
		) -- 453
	end -- 453
	texts:put( -- 455
		"xs", -- 455
		(theme.numeralZh .. " · ") .. theme.titleZh, -- 455
		rx, -- 455
		touchOverlayVisible and cy or cy + 9, -- 455
		toColor(PALETTE.textBright), -- 455
		1, -- 455
		0.5, -- 455
		"Right", -- 455
		1.2, -- 455
		alpha, -- 455
		0.08 -- 455
	) -- 455
	if not touchOverlayVisible then -- 455
		texts:put( -- 457
			"xs", -- 457
			pauseTip, -- 457
			rx, -- 457
			cy - 11, -- 457
			toColor(hover and PALETTE.amberCore or PALETTE.textDim), -- 457
			1, -- 457
			0.5, -- 457
			"Right", -- 457
			1, -- 457
			(hover and 0.98 or 0.78) * alpha, -- 457
			0.08 -- 457
		) -- 457
	end -- 457
end -- 427
function HudRenderer.prototype.drawContextualObjective(self, uiDraw, uiInkDraw, uiArt, texts, p, w, h, alpha, assistHintsEnabled, inputMode, gamepadLayout, safe) -- 461
	local touchMode = inputMode == "touch" -- 475
	local talentOffers = p:getStoryTalentOffers() -- 476
	if not self.roguelikeUiHandled and #talentOffers > 0 and not p.craftBench.active and not p.reloadOpen then -- 476
		local boxes = self:talentCardRects( -- 478
			w, -- 478
			h, -- 478
			#talentOffers, -- 478
			touchMode, -- 478
			safe.top -- 478
		) -- 478
		local cx = w * 0.5 -- 479
		local titleY = h - 54 - safe.top -- 480
		local talentHint = inputMode == "gamepad" and "护送本领三选一 · LB/RB 择项 · L3 确认或点选" or (touchMode and "护送本领三选一 · 轻触卡面习得" or "护送本领三选一 · 按 1 / 2 / 3 或点击习得") -- 481
		drawSilkVeil( -- 486
			uiDraw, -- 486
			uiArt, -- 486
			"hud_talent_head_veil", -- 486
			cx, -- 486
			titleY, -- 486
			410, -- 486
			26, -- 486
			PALETTE.inkWash, -- 486
			0.72 * alpha, -- 486
			-1 -- 486
		) -- 486
		drawHairline( -- 487
			uiInkDraw, -- 487
			uiArt, -- 487
			"hud_talent_head_line", -- 487
			cx, -- 487
			titleY + 13, -- 487
			330, -- 487
			PALETTE.amber, -- 487
			0.52 * alpha, -- 487
			true, -- 487
			2 -- 487
		) -- 487
		texts:put( -- 488
			"xs", -- 488
			talentHint, -- 488
			cx, -- 488
			titleY, -- 488
			toColor(PALETTE.amberCore), -- 488
			0.5, -- 488
			0.5, -- 488
			"Center", -- 488
			1.2, -- 488
			alpha, -- 488
			0.08 -- 488
		) -- 488
		local ti = 0 -- 490
		do -- 490
			ti = 0 -- 491
			while ti < #talentOffers do -- 491
				local box = boxes[ti + 1] -- 492
				local bx = box.x -- 493
				local by = box.y -- 494
				local bh = box.height -- 495
				local cy = by + bh * 0.5 -- 496
				local gpFocus = inputMode == "gamepad" and ti == self.talentSelected -- 497
				local borderCol = gpFocus and PALETTE.rouge or PALETTE.amber -- 498
				uiDraw:drawRect( -- 499
					box, -- 500
					toColor( -- 501
						gpFocus and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 501
						math.floor((gpFocus and 235 or 215) * alpha + 0.5) -- 501
					), -- 501
					gpFocus and 1.5 or 0.9, -- 502
					toColor( -- 503
						borderCol, -- 503
						math.floor((gpFocus and 235 or 185) * alpha + 0.5) -- 503
					) -- 503
				) -- 503
				if inputMode == "kbm" then -- 503
					drawSilkKeycap( -- 506
						uiInkDraw, -- 506
						texts, -- 506
						bx + 8, -- 506
						cy - 11, -- 506
						22, -- 506
						22, -- 506
						"" .. tostring(ti + 1), -- 506
						borderCol, -- 506
						alpha, -- 506
						true -- 506
					) -- 506
					texts:put( -- 507
						"xs", -- 507
						talentNames[talentOffers[ti + 1]], -- 507
						bx + 38, -- 507
						cy, -- 507
						toColor(PALETTE.textBright), -- 507
						0, -- 507
						0.5, -- 507
						"Left", -- 507
						0.6, -- 507
						alpha, -- 507
						0.08 -- 507
					) -- 507
				else -- 507
					drawBlossomDot( -- 509
						uiInkDraw, -- 509
						uiArt, -- 509
						"hud_talent_dot_" .. tostring(ti), -- 509
						bx + 18, -- 509
						cy, -- 509
						gpFocus and 12 or 8, -- 509
						borderCol, -- 509
						alpha, -- 509
						4 -- 509
					) -- 509
					texts:put( -- 510
						"xs", -- 510
						talentNames[talentOffers[ti + 1]], -- 510
						bx + 34, -- 510
						cy, -- 510
						toColor(PALETTE.textBright), -- 510
						0, -- 510
						0.5, -- 510
						"Left", -- 510
						0.6, -- 510
						alpha, -- 510
						0.08 -- 510
					) -- 510
				end -- 510
				ti = ti + 1 -- 491
			end -- 491
		end -- 491
	end -- 491
	if (p.room.key == "gate" or p.room.key == "city_night" and (string.find(p.phase, "gate-", nil, true) or 0) - 1 == 0) and p.room.story ~= nil and p.room.story.gate ~= nil then -- 491
		local g = p.room.story.gate -- 520
		if p.phase == "gate-wait" or p.phase == "gate-hand" then -- 520
			local bw = 400 -- 522
			local cx = w * 0.5 -- 523
			local by = h - 64 - safe.top -- 524
			local tied = p.phase == "gate-hand" -- 525
			local ratio = tied and 1 or math.max( -- 526
				0, -- 526
				math.min( -- 526
					1, -- 526
					p.handTicks / math.max(1, p.handNeedTicks) -- 526
				) -- 526
			) -- 526
			local holdInteractKey = getActiveTarget():adaptWorldKeyTag("按住 E", inputMode, gamepadLayout) -- 527
			local reholdInteractKey = getActiveTarget():adaptWorldKeyTag("松开再按住 E", inputMode, gamepadLayout) -- 528
			local label = tied and "我们走吧。" or (p.handTicks > 0 and (("牵起小满 · " .. tostring(p.handTicks)) .. " / ") .. tostring(p.handNeedTicks) or (p.handArmed and holdInteractKey .. " · 把手伸给她" or reholdInteractKey .. " · 把手伸给她")) -- 529
			drawSilkVeil( -- 533
				uiDraw, -- 533
				uiArt, -- 533
				"hud_hand_veil", -- 533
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
				"hud_hand_top", -- 534
				cx, -- 534
				by + 39, -- 534
				bw - 20, -- 534
				PALETTE.amber, -- 534
				0.55 * alpha, -- 534
				false, -- 534
				2 -- 534
			) -- 534
			texts:put( -- 535
				"xs", -- 535
				label, -- 535
				cx, -- 535
				by + 26, -- 535
				toColor(PALETTE.textBright), -- 535
				0.5, -- 535
				0.5, -- 535
				"Center", -- 535
				1.8, -- 535
				alpha, -- 535
				0.08 -- 535
			) -- 535
			local pbw = bw - 80 -- 537
			local pbx = cx - pbw * 0.5 -- 538
			local pby = by + 9 -- 539
			uiInkDraw:drawSegment( -- 540
				Vec2(pbx, pby), -- 540
				Vec2(pbx + pbw, pby), -- 540
				1.4, -- 540
				toColor(PALETTE.silkDim, 115 * alpha) -- 540
			) -- 540
			if ratio > 0.002 then -- 540
				uiInkDraw:drawSegment( -- 542
					Vec2(pbx, pby), -- 542
					Vec2(pbx + pbw * ratio, pby), -- 542
					2.8, -- 542
					toColor(PALETTE.amber, 230 * alpha) -- 542
				) -- 542
				uiInkDraw:drawSegment( -- 543
					Vec2(pbx, pby), -- 543
					Vec2(pbx + pbw * ratio, pby), -- 543
					1, -- 543
					toColor(PALETTE.amberCore, 165 * alpha) -- 543
				) -- 543
			end -- 543
			uiArt:tryPlace( -- 545
				"ink_enso_fine", -- 545
				"hand_knock_1", -- 545
				pbx + pbw * 0.62, -- 545
				pby, -- 545
				11, -- 545
				11, -- 545
				{ -- 545
					color = toColor(PALETTE.amber), -- 546
					opacity = (p.knocks >= 1 and 0.9 or 0.45) * alpha, -- 546
					layer = 3 -- 546
				} -- 546
			) -- 546
			uiArt:tryPlace( -- 548
				"ink_enso_fine", -- 548
				"hand_knock_2", -- 548
				pbx + pbw * 0.72, -- 548
				pby, -- 548
				11, -- 548
				11, -- 548
				{ -- 548
					color = toColor(PALETTE.amber), -- 549
					opacity = (p.knocks >= 2 and 0.9 or 0.45) * alpha, -- 549
					layer = 3 -- 549
				} -- 549
			) -- 549
		end -- 549
		if p.phase == "gate-hold" or p.phase == "gate-idle" then -- 549
			local bw = 400 -- 553
			local cx = w * 0.5 -- 554
			local by = h - 64 - safe.top -- 555
			local ratio = math.max( -- 556
				0, -- 556
				math.min( -- 556
					1, -- 556
					p.gateTick / math.max(1, g.holdTicks) -- 556
				) -- 556
			) -- 556
			local secLeft = math.max(0, (g.holdTicks - p.gateTick) / 60) -- 557
			local secStr = __TS__NumberToFixed(secLeft, 1) -- 558
			drawSilkVeil( -- 560
				uiDraw, -- 560
				uiArt, -- 560
				"hud_gate_veil", -- 560
				cx, -- 560
				by + 18, -- 560
				bw + 90, -- 560
				48, -- 560
				PALETTE.inkWash, -- 560
				0.76 * alpha, -- 560
				-1 -- 560
			) -- 560
			drawHairline( -- 561
				uiInkDraw, -- 561
				uiArt, -- 561
				"hud_gate_top", -- 561
				cx, -- 561
				by + 39, -- 561
				bw - 20, -- 561
				PALETTE.rougeSoft, -- 561
				0.55 * alpha, -- 561
				false, -- 561
				2 -- 561
			) -- 561
			local idleNeedConfirmLabel = assistHintsEnabled and getActiveTarget():adaptHintSentence( -- 563
				p:isNearGateWinchZone() and "绞盘待命 · 按 [E] 重新守门" or "回左侧绞盘 · 按 [E] 重新守门", -- 565
				inputMode, -- 566
				gamepadLayout -- 567
			) or (p:isNearGateWinchZone() and "绞盘待命" or "回左侧绞盘") -- 567
			local idleReadyLabel = p:isGatePartnerReady() and (p:isNearGateWinchZone() and (assistHintsEnabled and getActiveTarget():adaptHintSentence("小满已就位 · 走入中道或按 [E] 启守", inputMode, gamepadLayout) or "小满已就位 · 绞盘启守") or "小满已就位 · 速回左侧绞盘") or "待小满就位 · 守在左侧绞盘" -- 570
			local label = p.phase == "gate-idle" and (p.gateNeedConfirm and idleNeedConfirmLabel or idleReadyLabel) or ("城门死守 · 余 " .. secStr) .. " 秒" -- 577
			texts:put( -- 580
				"xs", -- 580
				label, -- 580
				cx, -- 580
				by + 26, -- 580
				toColor(PALETTE.textBright), -- 580
				0.5, -- 580
				0.5, -- 580
				"Center", -- 580
				1.8, -- 580
				alpha, -- 580
				0.08 -- 580
			) -- 580
			local pbw = bw - 80 -- 582
			local pbx = cx - pbw * 0.5 -- 583
			local pby = by + 9 -- 584
			uiInkDraw:drawSegment( -- 585
				Vec2(pbx, pby), -- 585
				Vec2(pbx + pbw, pby), -- 585
				1.4, -- 585
				toColor(PALETTE.silkDim, 115 * alpha) -- 585
			) -- 585
			if ratio > 0.002 then -- 585
				uiInkDraw:drawSegment( -- 587
					Vec2(pbx, pby), -- 587
					Vec2(pbx + pbw * ratio, pby), -- 587
					2.8, -- 587
					toColor(PALETTE.rouge, 230 * alpha) -- 587
				) -- 587
				uiInkDraw:drawSegment( -- 588
					Vec2(pbx, pby), -- 588
					Vec2(pbx + pbw * ratio, pby), -- 588
					1, -- 588
					toColor(PALETTE.crimsonCore, 165 * alpha) -- 588
				) -- 588
			end -- 588
			local waves = {0, 540 / 2700, 900 / 2700, 1500 / 2700} -- 590
			local k = 0 -- 591
			do -- 591
				k = 0 -- 592
				while k < #waves do -- 592
					local wx = pbx + pbw * waves[k + 1] -- 593
					local passed = p.gateSpawned > k -- 594
					if passed then -- 594
						drawBlossomDot( -- 596
							uiInkDraw, -- 596
							uiArt, -- 596
							"gate_wave_" .. tostring(k), -- 596
							wx, -- 596
							pby, -- 596
							10, -- 596
							PALETTE.moonPale, -- 596
							0.92 * alpha, -- 596
							3 -- 596
						) -- 596
					else -- 596
						uiArt:tryPlace( -- 598
							"ink_enso_fine", -- 598
							"gate_wave_" .. tostring(k), -- 598
							wx, -- 598
							pby, -- 598
							11, -- 598
							11, -- 598
							{ -- 598
								color = toColor(PALETTE.rouge), -- 599
								opacity = 0.84 * alpha, -- 599
								layer = 3 -- 599
							} -- 599
						) -- 599
					end -- 599
					k = k + 1 -- 592
				end -- 592
			end -- 592
		end -- 592
		return -- 604
	end -- 604
end -- 461
function HudRenderer.prototype.drawWorldPrompts(self, uiDraw, uiInkDraw, uiArt, uiGlow, texts, prompts, cam, alpha, uiScale, safe, clickMode, inputMode, pointerUi, pointerInside) -- 609
	if clickMode == nil then -- 609
		clickMode = "none" -- 620
	end -- 620
	if inputMode == nil then -- 620
		inputMode = "kbm" -- 621
	end -- 621
	if pointerInside == nil then -- 621
		pointerInside = false -- 623
	end -- 623
	local bob = math.sin(self.time * 3.4) * 2.8 -- 625
	local viewW = cam.viewW / uiScale -- 626
	local viewH = cam.viewH / uiScale -- 627
	local i = 0 -- 628
	do -- 628
		i = 0 -- 629
		while i < #prompts do -- 629
			local pr = prompts[i + 1] -- 630
			local keyW = math.max( -- 631
				24, -- 631
				visualTextWidth(pr.keyTag, 15) + 16 -- 631
			) -- 631
			local labelW = visualTextWidth(pr.label, 15) -- 632
			local pillW = keyW + labelW + 24 -- 633
			local padX = math.max(115, pillW * 0.5 + 24) -- 634
			local point = cam:worldToScreen(pr.x, pr.y) -- 635
			local sx = math.max( -- 636
				padX + safe.left, -- 636
				math.min(viewW - padX - safe.right, point.x / uiScale) -- 636
			) -- 636
			local sy = math.max( -- 637
				96 + safe.bottom, -- 637
				math.min(viewH - 110 - safe.top, point.y / uiScale + bob) -- 637
			) -- 637
			if i == 0 then -- 637
				self.activeWorldPromptUiPos = {x = sx, y = sy} -- 639
			end -- 639
			local px = sx - pillW * 0.5 -- 642
			local py = sy - 12 -- 643
			local pillRect = Rect(px - 10, py - 5, pillW + 20, 34) -- 644
			local hover = i == 0 and clickMode ~= "none" and inputMode == "kbm" and pointerInside and pointerUi ~= nil and pillRect:containsPoint(pointerUi) -- 645
			if i == 0 and clickMode ~= "none" then -- 645
				self.lastInteractPromptRect = pillRect -- 648
				self.lastInteractPromptMode = clickMode -- 649
			end -- 649
			local accent = hover and PALETTE.amberCore or (pr.urgent and PALETTE.rouge or PALETTE.silkLine) -- 651
			uiInkDraw:drawSegment( -- 653
				Vec2(sx, sy - 14), -- 653
				Vec2(sx, sy - 27), -- 653
				0.8, -- 653
				toColor(accent, 135 * alpha) -- 653
			) -- 653
			drawBlossomDot( -- 654
				uiInkDraw, -- 654
				uiArt, -- 654
				"wp_anchor_" .. tostring(i), -- 654
				sx, -- 654
				sy - 28, -- 654
				7, -- 654
				accent, -- 654
				0.85 * alpha, -- 654
				3 -- 654
			) -- 654
			drawSilkVeil( -- 656
				uiDraw, -- 656
				uiArt, -- 656
				"wp_bg_" .. tostring(i), -- 656
				sx, -- 656
				py + 12, -- 656
				pillW + 40, -- 656
				32, -- 656
				hover and PALETTE.inkWarm or PALETTE.inkWash, -- 656
				(hover and 0.9 or 0.78) * alpha, -- 656
				0 -- 656
			) -- 656
			if hover then -- 656
				uiInkDraw:drawRect( -- 658
					pillRect, -- 658
					Color(0, 0, 0, 0), -- 658
					1, -- 658
					toColor(PALETTE.amberCore, 210 * alpha) -- 658
				) -- 658
			end -- 658
			drawHairline( -- 660
				uiInkDraw, -- 660
				uiArt, -- 660
				"wp_line_" .. tostring(i), -- 660
				sx, -- 660
				py + 24, -- 660
				pillW + 4, -- 660
				accent, -- 660
				(hover and 0.78 or 0.45) * alpha, -- 660
				false, -- 660
				2 -- 660
			) -- 660
			drawSilkKeycap( -- 661
				uiInkDraw, -- 661
				texts, -- 661
				px + 2, -- 661
				py + 2, -- 661
				keyW, -- 661
				20, -- 661
				pr.keyTag, -- 661
				accent, -- 661
				alpha, -- 661
				pr.urgent or hover -- 661
			) -- 661
			texts:put( -- 662
				"xs", -- 662
				pr.label, -- 662
				px + keyW + 12, -- 662
				py + 12, -- 662
				toColor(hover and PALETTE.amberCore or PALETTE.textBright), -- 662
				0, -- 662
				0.5, -- 662
				"Left", -- 662
				0.8, -- 662
				alpha, -- 662
				0.08 -- 662
			) -- 662
			local isHoldPrompt = i == 0 and clickMode == "hold" or pr.progress ~= nil and pr.progress > 0.005 -- 665
			if isHoldPrompt then -- 665
				local barW = pillW + 8 -- 667
				local barH = 4 -- 668
				local barX = sx - barW * 0.5 -- 669
				local barY = py - 5 -- 670
				local prog = math.max( -- 671
					0, -- 671
					math.min(1, pr.progress or 0) -- 671
				) -- 671
				uiDraw:drawRect( -- 672
					Rect(barX, barY, barW, barH), -- 672
					Color( -- 672
						14, -- 672
						18, -- 672
						26, -- 672
						math.floor(215 * alpha + 0.5) -- 672
					), -- 672
					0.7, -- 672
					toColor(PALETTE.amber, 145 * alpha) -- 672
				) -- 672
				if prog > 0.005 then -- 672
					local fillW = math.max(4, barW * prog) -- 674
					uiDraw:drawRect( -- 675
						Rect(barX, barY, fillW, barH), -- 675
						toColor(PALETTE.amberCore, 245 * alpha) -- 675
					) -- 675
					fillRadialGlow( -- 676
						uiGlow, -- 677
						barX + fillW, -- 678
						barY + barH * 0.5, -- 679
						18, -- 680
						8, -- 681
						toColor(PALETTE.amberCore, 135 * alpha), -- 682
						Color(PALETTE.amberCore.r, PALETTE.amberCore.g, PALETTE.amberCore.b, 0), -- 683
						10 -- 684
					) -- 684
				end -- 684
			end -- 684
			i = i + 1 -- 629
		end -- 629
	end -- 629
end -- 609
function HudRenderer.prototype.drawReticle(self, uiInkDraw, uiArt, uiGlow, p, cam, vfx, uiScale, touchMode) -- 691
	local mx = p.aimX / uiScale -- 701
	local my = p.aimY / uiScale -- 702
	if mx <= 0 and my <= 0 then -- 702
		return -- 704
	end -- 704
	if p.childMode then -- 704
		local aiming = p.room.key == "village" and p.hasBottle -- 708
		if touchMode and (not aiming or p.aimHold <= 0) then -- 708
			return -- 710
		end -- 710
		local col = aiming and PALETTE.amberCore or PALETTE.silkDim -- 712
		uiInkDraw:drawDot( -- 713
			Vec2(mx, my), -- 713
			aiming and 2 or 1.6, -- 713
			toColor(col, aiming and 215 or 120) -- 713
		) -- 713
		if aiming then -- 713
			local sz = p.aimHold > 0 and 32 or 24 -- 715
			uiArt:tryPlace( -- 716
				"ink_enso_fine", -- 716
				"reticle_child", -- 716
				mx, -- 716
				my, -- 716
				sz, -- 716
				sz, -- 716
				{ -- 716
					color = toColor(PALETTE.amberCore), -- 717
					opacity = 0.82, -- 717
					angle = self.time * 24, -- 717
					layer = 5 -- 717
				} -- 717
			) -- 717
		end -- 717
		return -- 720
	end -- 720
	local wAim = cam:screenToWorld(p.aimX, p.aimY) -- 723
	local onEnemy = false -- 724
	local i = 0 -- 725
	do -- 725
		i = 0 -- 726
		while i < #p.enemies do -- 726
			local e = p.enemies[i + 1] -- 727
			local ey = e.y + (e.depth or 0) * DEPTH_Y_SCALE -- 728
			if e.alive and math.abs(wAim.x - e.x) <= e.w * 0.85 and wAim.y >= ey - 6 and wAim.y <= ey + e.h + 6 then -- 728
				onEnemy = true -- 730
			end -- 730
			i = i + 1 -- 726
		end -- 726
	end -- 726
	local col = onEnemy and PALETTE.rouge or PALETTE.textBright -- 734
	local gap = (onEnemy and 5.5 or 7) + vfx.crosshairKick * 0.72 -- 735
	local arm = onEnemy and 8.5 or 9.5 -- 736
	local bg = Color(10, 12, 18, 160) -- 737
	uiInkDraw:drawSegment( -- 739
		Vec2(mx - gap - arm, my), -- 739
		Vec2(mx - gap, my), -- 739
		2.1, -- 739
		bg -- 739
	) -- 739
	uiInkDraw:drawSegment( -- 740
		Vec2(mx + gap, my), -- 740
		Vec2(mx + gap + arm, my), -- 740
		2.1, -- 740
		bg -- 740
	) -- 740
	uiInkDraw:drawSegment( -- 741
		Vec2(mx, my - gap - arm), -- 741
		Vec2(mx, my - gap), -- 741
		2.1, -- 741
		bg -- 741
	) -- 741
	uiInkDraw:drawSegment( -- 742
		Vec2(mx, my + gap), -- 742
		Vec2(mx, my + gap + arm), -- 742
		2.1, -- 742
		bg -- 742
	) -- 742
	uiInkDraw:drawSegment( -- 744
		Vec2(mx - gap - arm, my), -- 744
		Vec2(mx - gap, my), -- 744
		1.1, -- 744
		toColor(col, 230) -- 744
	) -- 744
	uiInkDraw:drawSegment( -- 745
		Vec2(mx + gap, my), -- 745
		Vec2(mx + gap + arm, my), -- 745
		1.1, -- 745
		toColor(col, 230) -- 745
	) -- 745
	uiInkDraw:drawSegment( -- 746
		Vec2(mx, my - gap - arm), -- 746
		Vec2(mx, my - gap), -- 746
		1.1, -- 746
		toColor(col, 230) -- 746
	) -- 746
	uiInkDraw:drawSegment( -- 747
		Vec2(mx, my + gap), -- 747
		Vec2(mx, my + gap + arm), -- 747
		1.1, -- 747
		toColor(col, 230) -- 747
	) -- 747
	uiInkDraw:drawDot( -- 748
		Vec2(mx, my), -- 748
		1.8, -- 748
		toColor(onEnemy and PALETTE.crimsonCore or PALETTE.textBright, 240) -- 748
	) -- 748
	if onEnemy then -- 748
		local sz = 30 + math.sin(self.time * 11) * 1.8 -- 751
		uiArt:tryPlace( -- 752
			"ink_enso_fine", -- 752
			"reticle_lock", -- 752
			mx, -- 752
			my, -- 752
			sz, -- 752
			sz, -- 752
			{ -- 752
				color = toColor(PALETTE.rouge), -- 753
				opacity = 0.88, -- 753
				angle = self.time * 38, -- 753
				layer = 5 -- 753
			} -- 753
		) -- 753
		fillRadialGlow( -- 755
			uiGlow, -- 755
			mx, -- 755
			my, -- 755
			16, -- 755
			16, -- 755
			toColor(PALETTE.rouge, 30), -- 755
			Color(182, 58, 56, 0), -- 755
			10 -- 755
		) -- 755
	end -- 755
end -- 691
return ____exports -- 691