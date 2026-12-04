-- [ts]: touch_hud_landscape.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local ____exports = {} -- 1
local ____talent_catalog = require("Script.watch.fe.ui.talent_catalog") -- 1
local drawTalentGlyph = ____talent_catalog.drawTalentGlyph -- 1
local resolveTalentVisual = ____talent_catalog.resolveTalentVisual -- 1
local ____Dora = require("Dora") -- 14
local BlendFunc = ____Dora.BlendFunc -- 14
local Color = ____Dora.Color -- 14
local DrawNode = ____Dora.DrawNode -- 14
local Node = ____Dora.Node -- 14
local Rect = ____Dora.Rect -- 14
local Vec2 = ____Dora.Vec2 -- 14
local ____run = require("Script.watch.run") -- 16
local TALENT_CATALOG = ____run.TALENT_CATALOG -- 16
local talentNames = ____run.talentNames -- 16
local ____craft = require("Script.watch.craft") -- 17
local CRAFT_RECIPES = ____craft.CRAFT_RECIPES -- 17
local missingMaterials = ____craft.missingMaterials -- 17
local ____aim_assist = require("Script.watch.input.aim_assist") -- 18
local collectAimTargets = ____aim_assist.collectAimTargets -- 18
local projectMuzzle = ____aim_assist.projectMuzzle -- 18
local ____touch_interact_meta = require("Script.watch.input.touch_interact_meta") -- 26
local deriveInteractActionMeta = ____touch_interact_meta.deriveInteractActionMeta -- 26
local ____adapter = require("Script.watch.fe.adapter") -- 28
local deriveWorldPrompt = ____adapter.deriveWorldPrompt -- 28
local ____assets = require("Script.watch.fe.assets") -- 29
local AssetSlotHost = ____assets.AssetSlotHost -- 29
local ____textpool = require("Script.watch.fe.ui.textpool") -- 31
local TextPool = ____textpool.TextPool -- 31
local ____play_prompts = require("Script.watch.fe.ui.play_prompts") -- 33
local isCutsceneBlockingPlay = ____play_prompts.isCutsceneBlockingPlay -- 33
local ____theme = require("Script.watch.fe.theme") -- 35
local PALETTE = ____theme.PALETTE -- 36
local drawBlossomDot = ____theme.drawBlossomDot -- 38
local drawDiamond = ____theme.drawDiamond -- 39
local drawHairline = ____theme.drawHairline -- 40
local drawSilkVeil = ____theme.drawSilkVeil -- 41
local fillRadialGlow = ____theme.fillRadialGlow -- 42
local toColor = ____theme.toColor -- 43
local visualTextWidth = ____theme.visualTextWidth -- 44
local TWO_PI = math.pi * 2 -- 47
local HALF_PI = math.pi * 0.5 -- 48
local STICK_BASE_R_LANDSCAPE = 64 -- 49
local function accentPalette(accent) -- 82
	if accent == "cyan" then -- 82
		return PALETTE.cyan -- 83
	end -- 83
	if accent == "amber" then -- 83
		return PALETTE.amber -- 84
	end -- 84
	if accent == "rouge" then -- 84
		return PALETTE.rouge -- 85
	end -- 85
	if accent == "emerald" then -- 85
		return PALETTE.emerald -- 86
	end -- 86
	return PALETTE.silkLine -- 87
end -- 82
local function accentCore(accent) -- 90
	if accent == "cyan" then -- 90
		return PALETTE.cyanCore -- 91
	end -- 91
	if accent == "amber" then -- 91
		return PALETTE.amberCore -- 92
	end -- 92
	if accent == "rouge" then -- 92
		return PALETTE.crimsonCore -- 93
	end -- 93
	if accent == "emerald" then -- 93
		return PALETTE.emerald -- 94
	end -- 94
	return PALETTE.textBright -- 95
end -- 90
local function drawRingArc(draw, cx, cy, r, startRad, sweepRad, thickness, color, segments) -- 98
	if segments == nil then -- 98
		segments = 28 -- 107
	end -- 107
	if r <= 1 or math.abs(sweepRad) <= 0.001 then -- 107
		return -- 109
	end -- 109
	local n = math.max( -- 110
		4, -- 110
		math.ceil(segments * math.min( -- 110
			1, -- 110
			math.abs(sweepRad) / TWO_PI -- 110
		)) -- 110
	) -- 110
	local prevX = cx + math.cos(startRad) * r -- 111
	local prevY = cy + math.sin(startRad) * r -- 112
	local i = 1 -- 113
	do -- 113
		i = 1 -- 114
		while i <= n do -- 114
			local a = startRad + sweepRad * i / n -- 115
			local nx = cx + math.cos(a) * r -- 116
			local ny = cy + math.sin(a) * r -- 117
			draw:drawSegment( -- 118
				Vec2(prevX, prevY), -- 118
				Vec2(nx, ny), -- 118
				thickness, -- 118
				color -- 118
			) -- 118
			prevX = nx -- 119
			prevY = ny -- 120
			i = i + 1 -- 114
		end -- 114
	end -- 114
end -- 98
local function fillCirclePoly(draw, cx, cy, r, fill, borderWidth, borderColor, segments) -- 124
	if borderWidth == nil then -- 124
		borderWidth = 0 -- 130
	end -- 130
	if segments == nil then -- 130
		segments = 26 -- 132
	end -- 132
	local pts = {} -- 134
	local i = 0 -- 135
	do -- 135
		i = 0 -- 136
		while i < segments do -- 136
			local a = TWO_PI * i / segments -- 137
			pts[#pts + 1] = Vec2( -- 138
				cx + math.cos(a) * r, -- 138
				cy + math.sin(a) * r -- 138
			) -- 138
			i = i + 1 -- 136
		end -- 136
	end -- 136
	if borderWidth > 0 and borderColor ~= nil then -- 136
		draw:drawPolygon(pts, fill, borderWidth, borderColor) -- 141
	else -- 141
		draw:drawPolygon(pts, fill) -- 143
	end -- 143
end -- 124
local function isNearLowLedgeForButton(p) -- 147
	if p.childMode then -- 147
		return false -- 148
	end -- 148
	local a = p.player -- 149
	local probeX = a.x + a.facing * 26 -- 150
	local i = 0 -- 151
	do -- 151
		i = 0 -- 152
		while i < #p.boxes do -- 152
			do -- 152
				local b = p.boxes[i + 1] -- 153
				if b.broken == true or b.hidden == true then -- 153
					goto __continue24 -- 154
				end -- 154
				local h = b.y1 - b.y0 -- 155
				if h >= 24 and h <= 62 and probeX >= b.x0 - 16 and probeX <= b.x1 + 16 and math.abs(a.y - b.y0) <= 14 then -- 155
					return true -- 158
				end -- 158
			end -- 158
			::__continue24:: -- 158
			i = i + 1 -- 152
		end -- 152
	end -- 152
	return false -- 161
end -- 147
local function isInLowArch(p) -- 164
	if p:isUnderLowCeiling() then -- 164
		return true -- 165
	end -- 165
	local arch = p.room.arch -- 166
	if arch.h <= 0 then -- 166
		return false -- 167
	end -- 167
	return p.player.x >= arch.x0 - 10 and p.player.x <= arch.x1 + 10 and p.player.y <= arch.y + arch.h -- 168
end -- 164
____exports.TouchControls = __TS__Class() -- 171
local TouchControls = ____exports.TouchControls -- 171
TouchControls.name = "TouchControls" -- 171
function TouchControls.prototype.____constructor(self, parent, portraitDelegate) -- 192
	self.portraitTalentCards = {} -- 182
	self.portraitModalPills = {} -- 183
	self.portraitCraftCards = {} -- 184
	self.lastScreen = "title" -- 187
	self.time = 0 -- 189
	self.hasDrawn = false -- 190
	self.portraitDelegate = portraitDelegate -- 193
	self.overlayRoot = Node() -- 195
	self.overlayRoot.order = 60 -- 196
	self.overlayRoot:addTo(parent) -- 197
	if portraitDelegate ~= nil then -- 197
		local deck = DrawNode() -- 200
		deck.order = 0 -- 201
		deck:addTo(self.overlayRoot) -- 202
		self.deckDraw = deck -- 203
	end -- 203
	self.padDraw = DrawNode() -- 206
	self.padDraw.order = 2 -- 207
	self.padDraw:addTo(self.overlayRoot) -- 208
	self.padArt = __TS__New(AssetSlotHost, self.overlayRoot, 3) -- 210
	self.padInkDraw = DrawNode() -- 212
	self.padInkDraw.order = 5 -- 213
	self.padInkDraw:addTo(self.overlayRoot) -- 214
	local additive = BlendFunc("SrcAlpha", "One") -- 216
	self.padGlow = DrawNode() -- 217
	self.padGlow.order = 7 -- 218
	self.padGlow.blendFunc = additive -- 219
	self.padGlow:addTo(self.overlayRoot) -- 220
	self.texts = __TS__New(TextPool, self.overlayRoot, 10, {xs = 24, sm = 12}) -- 223
end -- 192
function TouchControls.prototype.getAllocatedLabelCount(self) -- 226
	return self.texts.totalAllocated -- 227
end -- 226
function TouchControls.prototype.getLayoutSummary(self, router) -- 230
	local buttonIds = {} -- 240
	local zoneIds = {} -- 241
	if self.lastContext ~= nil then -- 241
		local i = 0 -- 243
		do -- 243
			i = 0 -- 244
			while i < #self.lastContext.buttons do -- 244
				buttonIds[#buttonIds + 1] = self.lastContext.buttons[i + 1].id -- 245
				i = i + 1 -- 244
			end -- 244
		end -- 244
		do -- 244
			i = 0 -- 247
			while i < #self.lastContext.rectZones do -- 247
				zoneIds[#zoneIds + 1] = self.lastContext.rectZones[i + 1].id -- 248
				i = i + 1 -- 247
			end -- 247
		end -- 247
	end -- 247
	local ____buttonIds_6 = buttonIds -- 252
	local ____zoneIds_7 = zoneIds -- 253
	local ____temp_0 -- 254
	if self.lastContext ~= nil then -- 254
		____temp_0 = self.lastContext.viewport.isPortrait -- 254
	else -- 254
		____temp_0 = false -- 254
	end -- 254
	local ____temp_1 -- 255
	if self.lastContext ~= nil then -- 255
		____temp_1 = self.lastContext.overlayActive -- 255
	else -- 255
		____temp_1 = false -- 255
	end -- 255
	local ____temp_2 -- 256
	if router ~= nil then -- 256
		____temp_2 = router.crouchToggled -- 256
	else -- 256
		____temp_2 = false -- 256
	end -- 256
	local ____temp_3 -- 257
	if router ~= nil then -- 257
		____temp_3 = router.slowToggled -- 257
	else -- 257
		____temp_3 = false -- 257
	end -- 257
	local ____temp_4 -- 258
	if router ~= nil then -- 258
		____temp_4 = router.coverToggled -- 258
	else -- 258
		____temp_4 = false -- 258
	end -- 258
	local ____temp_5 -- 259
	if router ~= nil then -- 259
		____temp_5 = router.cartGripLatched -- 259
	else -- 259
		____temp_5 = false -- 259
	end -- 259
	return { -- 251
		buttonIds = ____buttonIds_6, -- 252
		zoneIds = ____zoneIds_7, -- 253
		isPortrait = ____temp_0, -- 254
		overlayActive = ____temp_1, -- 255
		crouchToggled = ____temp_2, -- 256
		slowToggled = ____temp_3, -- 257
		coverToggled = ____temp_4, -- 258
		cartGripLatch = ____temp_5 -- 259
	} -- 259
end -- 230
function TouchControls.prototype.syncContext(self, params) -- 263
	self.time = self.time + math.min( -- 264
		0.05, -- 264
		math.max(0, params.dt) -- 264
	) -- 264
	self.portraitTalentCards = {} -- 265
	self.portraitModalPills = {} -- 266
	self.portraitCraftCards = {} -- 267
	self.portraitReloadPadVis = nil -- 268
	self.tacticalPill = nil -- 269
	self.lastScreen = params.screen -- 270
	self.lastPlay = params.play -- 271
	local vp = params.viewport -- 273
	local p = params.play -- 274
	local router = params.router -- 275
	local pDel = self.portraitDelegate -- 276
	local isPortrait = pDel ~= nil and vp.isPortrait -- 277
	local overlayScale = isPortrait and math.max(1, vp.portraitScale) or vp.uiScale -- 278
	local ovW = vp.fullW / math.max(0.25, overlayScale) -- 279
	local ovH = vp.fullH / math.max(0.25, overlayScale) -- 280
	local deckHOv = vp.deckH / math.max(0.25, overlayScale) -- 281
	local safeL = vp.safe.left / math.max(0.25, overlayScale) -- 282
	local safeR = vp.safe.right / math.max(0.25, overlayScale) -- 283
	local safeT = vp.safe.top / math.max(0.25, overlayScale) -- 284
	local safeB = vp.safe.bottom / math.max(0.25, overlayScale) -- 285
	local overlayActive = params.overlayActive -- 287
	local sc = router.settings.touchScale -- 288
	local isPlayMode = params.mode == 1 and params.screen == "play" and p ~= nil -- 290
	local gameplayActive = isPlayMode -- 291
	local modal = not isPlayMode or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or params.ledgerOpen == true -- 292
	local cutsceneBlocking = isPlayMode and p ~= nil and isCutsceneBlockingPlay(p) -- 294
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 296
	local cart = p ~= nil and p.room.cart or nil -- 297
	local cartNearby = p ~= nil and cart ~= nil and not p.cartDocked and cart.bodyW > 0 and (p.gripping or p:cartHandleInReach()) -- 298
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed -- 300
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 301
	local gateWait = isPlayMode and p ~= nil and p.phase == "gate-wait" -- 302
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not gateWait and not p.gripping and not cutsceneBlocking and not modal and p.escort.state ~= "calming" -- 303
	local buttons = {} -- 306
	local rectZones = {} -- 307
	local pGeom = isPortrait and pDel ~= nil and pDel:computeStickGeom( -- 309
		vp, -- 310
		ovW, -- 310
		safeL, -- 310
		safeB, -- 310
		sc -- 310
	) or nil -- 310
	local stickMaxR = pGeom ~= nil and pGeom.stickMaxR or STICK_BASE_R_LANDSCAPE * sc -- 312
	local stickDefaultX = pGeom ~= nil and pGeom.stickDefaultX or safeL + 126 * sc -- 313
	local stickDefaultY = pGeom ~= nil and pGeom.stickDefaultY or safeB + 126 * sc -- 314
	local stickZoneMaxX = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxX or ovW * 0.46) -- 315
	local stickZoneMaxY = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxY or ovH - 110) -- 316
	local bottleCancelCenter = {x = ovW - safeR - 106 * sc, y = safeB + 124 * sc, r = 44 * sc} -- 318
	local fireCancelCenter = isPortrait and ({ -- 319
		x = ovW * 0.5, -- 320
		y = math.max(safeB + 40 * sc, deckHOv - 38 * sc), -- 320
		r = 34 * sc -- 320
	}) or ({x = ovW - safeR - 278 * sc, y = safeB + 236 * sc, r = 38 * sc}) -- 320
	if overlayActive then -- 320
		if isPortrait and pDel ~= nil then -- 320
			pDel:pushTopButtons( -- 326
				buttons, -- 327
				vp, -- 327
				ovW, -- 327
				ovH, -- 327
				safeR, -- 327
				gameplayActive, -- 327
				p, -- 327
				params.isMuted, -- 328
				params.isFullscreen, -- 328
				params.canToggleFullscreen -- 328
			) -- 328
		elseif isPlayMode and not modal then -- 328
			local px = ovW - safeR - 112 -- 331
			local py = ovH - safeT - 66 -- 332
			buttons[#buttons + 1] = { -- 333
				id = "pause", -- 334
				x = px + 46, -- 335
				y = py + 21, -- 336
				r = 28, -- 337
				shape = "pill", -- 338
				rect = Rect(px, py, 94, 42), -- 339
				label = "暂歇", -- 340
				accent = "silk", -- 341
				active = false, -- 342
				highlighted = false, -- 343
				progress = 0, -- 344
				dimmed = false -- 345
			} -- 345
			if params.showWebTopPills then -- 345
				local mw = 58 -- 348
				local mx = px - mw - 10 -- 349
				buttons[#buttons + 1] = { -- 350
					id = "mute", -- 351
					x = mx + mw * 0.5, -- 352
					y = py + 21, -- 353
					r = 22, -- 354
					shape = "pill", -- 355
					rect = Rect(mx, py + 4, mw, 34), -- 356
					label = params.isMuted and "静音" or "有声", -- 357
					accent = params.isMuted and "rouge" or "cyan", -- 358
					active = params.isMuted, -- 359
					highlighted = false, -- 360
					progress = 0, -- 361
					dimmed = false -- 362
				} -- 362
				if params.canToggleFullscreen then -- 362
					local fw = 58 -- 365
					local fx = mx - fw - 8 -- 366
					buttons[#buttons + 1] = { -- 367
						id = "fullscreen", -- 368
						x = fx + fw * 0.5, -- 369
						y = py + 21, -- 370
						r = 22, -- 371
						shape = "pill", -- 372
						rect = Rect(fx, py + 4, fw, 34), -- 373
						label = params.isFullscreen and "窗口" or "全屏", -- 374
						accent = "silk", -- 375
						active = params.isFullscreen, -- 376
						highlighted = false, -- 377
						progress = 0, -- 378
						dimmed = false -- 379
					} -- 379
				end -- 379
			end -- 379
		end -- 379
	end -- 379
	if isPortrait and pDel ~= nil and overlayActive and params.screen ~= "splash" and (not gameplayActive or isPlayMode and p ~= nil and p.paused) then -- 379
		pDel:pushMenuNavButtons( -- 389
			buttons, -- 389
			vp, -- 389
			ovW, -- 389
			safeL, -- 389
			safeR, -- 389
			safeB -- 389
		) -- 389
	end -- 389
	local prompt -- 393
	local portraitReloadPad -- 394
	if isPlayMode and p ~= nil and not p.paused and not cutsceneBlocking then -- 394
		local function addZone(id, b) -- 396
			rectZones[#rectZones + 1] = { -- 397
				id = id, -- 397
				rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 397
			} -- 397
		end -- 396
		if p.reloadOpen and isPortrait and overlayActive and deckHOv >= 168 then -- 396
			local wheel = params.reloadWheelLayout or ({panelCenterX = 940, panelCenterY = 374, cellStep = 66}) -- 404
			local padX = math.max(14, safeL + 12) -- 405
			local btnY = safeB + 32 -- 406
			local btnH = 38 -- 407
			local gridBot = btnY + btnH + 22 -- 408
			local gridTop = deckHOv - 20 -- 409
			local availH = math.max(108, gridTop - gridBot) -- 410
			local step = math.max( -- 411
				46, -- 411
				math.min( -- 411
					72, -- 411
					math.min((ovW - padX * 2 - 44) * 0.44, availH * 0.42) -- 411
				) -- 411
			) -- 411
			local cx = ovW * 0.5 -- 412
			local cy = gridBot + availH * 0.5 -- 413
			local padHalf = step + 34 -- 414
			local padRect = Rect(cx - padHalf, cy - padHalf, padHalf * 2, padHalf * 2) -- 415
			portraitReloadPad = { -- 416
				cx = cx, -- 417
				cy = cy, -- 418
				step = step, -- 419
				wheelCx = wheel.panelCenterX, -- 420
				wheelCy = wheel.panelCenterY, -- 421
				wheelStep = wheel.cellStep, -- 422
				rect = padRect -- 423
			} -- 423
			self.portraitReloadPadVis = { -- 425
				cx = cx, -- 425
				cy = cy, -- 425
				step = step, -- 425
				rect = padRect, -- 425
				path = __TS__ArraySlice(p.reloadPath) -- 425
			} -- 425
			local hasAmmo = p:canUseAmmoPack() -- 427
			local gap = 8 -- 428
			local availW = ovW - padX * 2 -- 429
			local count = hasAmmo and 3 or 2 -- 430
			local bw = (availW - gap * (count - 1)) / count -- 431
			local rReset = Rect(padX, btnY, bw, btnH) -- 432
			local rCancel = Rect(padX + bw + gap, btnY, bw, btnH) -- 433
			rectZones[#rectZones + 1] = {id = "reload:reset", rect = rReset} -- 434
			rectZones[#rectZones + 1] = {id = "reload:cancel", rect = rCancel} -- 435
			local ____self_portraitModalPills_8 = self.portraitModalPills -- 435
			____self_portraitModalPills_8[#____self_portraitModalPills_8 + 1] = { -- 436
				id = "reload:reset", -- 436
				rect = rReset, -- 436
				label = "重画", -- 436
				accent = "rouge", -- 436
				highlighted = #p.reloadPath > 1 -- 436
			} -- 436
			local ____self_portraitModalPills_9 = self.portraitModalPills -- 436
			____self_portraitModalPills_9[#____self_portraitModalPills_9 + 1] = { -- 437
				id = "reload:cancel", -- 437
				rect = rCancel, -- 437
				label = "收起盘面", -- 437
				accent = "silk", -- 437
				highlighted = false -- 437
			} -- 437
			if hasAmmo then -- 437
				local rAmmo = Rect(padX + (bw + gap) * 2, btnY, bw, btnH) -- 439
				rectZones[#rectZones + 1] = {id = "reload:ammo", rect = rAmmo} -- 440
				local ____self_portraitModalPills_10 = self.portraitModalPills -- 440
				____self_portraitModalPills_10[#____self_portraitModalPills_10 + 1] = { -- 441
					id = "reload:ammo", -- 441
					rect = rAmmo, -- 441
					label = "弹包 ×" .. tostring(p.run.inventory.ammo), -- 441
					accent = "amber", -- 441
					highlighted = true -- 441
				} -- 441
			end -- 441
		end -- 441
		if p.craftBench.active and isPortrait and overlayActive and deckHOv >= 168 then -- 441
			local padX = math.max(12, safeL + 10) -- 447
			local gap = 8 -- 448
			local availW = ovW - padX * 2 -- 449
			local btnY = safeB + 32 -- 450
			local btnH = 40 -- 451
			local selIdx = params.craftSelectedIdx or 0 -- 452
			local count = #CRAFT_RECIPES -- 453
			if count > 0 then -- 453
				local cardW = (availW - gap * (count - 1)) / count -- 455
				local cardY = btnY + btnH + 12 -- 456
				local cardH = math.max( -- 457
					76, -- 457
					math.min(138, deckHOv - cardY - 12) -- 457
				) -- 457
				local inv = p.run.inventory -- 458
				local ci = 0 -- 459
				do -- 459
					ci = 0 -- 460
					while ci < count do -- 460
						local rec = CRAFT_RECIPES[ci + 1] -- 461
						local r = Rect(padX + ci * (cardW + gap), cardY, cardW, cardH) -- 462
						rectZones[#rectZones + 1] = { -- 463
							id = "craft:card:" .. tostring(ci), -- 463
							rect = r -- 463
						} -- 463
						local crafted = p.run.story.craftedWeapon == rec.id -- 464
						local equipped = p.equippedWeapon == rec.id -- 465
						local miss = missingMaterials(inv, rec) -- 466
						local canCraft = not crafted and p.run.story.craftedWeapon == "" and #miss == 0 -- 467
						local costParts = {} -- 468
						if (rec.cost.wood or 0) > 0 then -- 468
							costParts[#costParts + 1] = (("木 " .. tostring(inv.wood)) .. "/") .. tostring(rec.cost.wood or 0) -- 469
						end -- 469
						if (rec.cost.bell or 0) > 0 then -- 469
							costParts[#costParts + 1] = (("铃 " .. tostring(inv.bell)) .. "/") .. tostring(rec.cost.bell or 0) -- 470
						end -- 470
						local ____self_portraitCraftCards_11 = self.portraitCraftCards -- 470
						____self_portraitCraftCards_11[#____self_portraitCraftCards_11 + 1] = { -- 471
							idx = ci, -- 472
							rect = r, -- 473
							title = rec.name, -- 474
							sub = rec.enhancedEffect == "light" and "增强 · 灯纹穿透" or "增强 · 铃纹回声", -- 475
							cost = table.concat(costParts, "  "), -- 476
							selected = ci == selIdx, -- 477
							canCraft = canCraft, -- 478
							crafted = crafted, -- 479
							equipped = equipped -- 480
						} -- 480
						ci = ci + 1 -- 460
					end -- 460
				end -- 460
				local selRec = CRAFT_RECIPES[math.max( -- 483
					0, -- 483
					math.min(count - 1, selIdx) -- 483
				) + 1] -- 483
				local selCrafted = p.run.story.craftedWeapon == selRec.id -- 484
				local selEquipped = p.equippedWeapon == selRec.id -- 485
				local selCanCraft = not selCrafted and p.run.story.craftedWeapon == "" and #missingMaterials(inv, selRec) == 0 -- 486
				local confirmW = availW * 0.62 -- 487
				local closeW = availW - confirmW - gap -- 488
				local rConf = Rect(padX, btnY, confirmW, btnH) -- 489
				local rClose = Rect(padX + confirmW + gap, btnY, closeW, btnH) -- 490
				rectZones[#rectZones + 1] = {id = "craft:confirm", rect = rConf} -- 491
				rectZones[#rectZones + 1] = {id = "craft:close", rect = rClose} -- 492
				local confLabel = selEquipped and "已佩此铳" or (selCrafted and "改佩 · " .. selRec.name or (selCanCraft and "确认打造 · " .. selRec.name or "材料不足")) -- 493
				local ____self_portraitModalPills_12 = self.portraitModalPills -- 493
				____self_portraitModalPills_12[#____self_portraitModalPills_12 + 1] = { -- 496
					id = "craft:confirm", -- 497
					rect = rConf, -- 498
					label = confLabel, -- 499
					accent = (selCanCraft or selCrafted and not selEquipped) and "amber" or "silk", -- 500
					highlighted = selCanCraft or selCrafted and not selEquipped -- 501
				} -- 501
				local ____self_portraitModalPills_13 = self.portraitModalPills -- 501
				____self_portraitModalPills_13[#____self_portraitModalPills_13 + 1] = { -- 503
					id = "craft:close", -- 504
					rect = rClose, -- 505
					label = "收起工台", -- 506
					accent = "silk", -- 507
					highlighted = false -- 508
				} -- 508
			end -- 508
		end -- 508
		if not p.reloadOpen and not p.craftBench.active then -- 508
			if not p.escortFailed and not params.ledgerOpen and params.ledgerBox and params.ledgerBox.width > 0 then -- 508
				addZone("ledger:toggle", params.ledgerBox) -- 516
			end -- 516
			if not p.escortFailed and not params.ledgerOpen and #p:getStoryTalentOffers() > 0 and params.talentToggleBox and params.talentToggleBox.width > 0 then -- 516
				addZone("talent:toggle", params.talentToggleBox) -- 520
			end -- 520
			if params.escortDeathBoxes then -- 520
				addZone("escort:retry", params.escortDeathBoxes.retry) -- 523
				addZone("escort:title", params.escortDeathBoxes.title) -- 524
			end -- 524
			do -- 524
				local i = 0 -- 526
				while i < #params.storyTalentBoxes do -- 526
					addZone( -- 527
						"talent:" .. tostring(i), -- 527
						params.storyTalentBoxes[i + 1] -- 527
					) -- 527
					i = i + 1 -- 526
				end -- 526
			end -- 526
			if isPortrait and overlayActive and deckHOv >= 160 then -- 526
				local padX = math.max(12, safeL + 10) -- 530
				local gap = 8 -- 531
				local availW = ovW - padX * 2 -- 532
				if params.ledgerOpen then -- 532
					local bw = math.min(240, availW) -- 534
					local bh = 44 -- 535
					local rClose = Rect( -- 536
						(ovW - bw) * 0.5, -- 536
						safeB + math.max(54, deckHOv * 0.42 - bh * 0.5), -- 536
						bw, -- 536
						bh -- 536
					) -- 536
					rectZones[#rectZones + 1] = {id = "ledger:close", rect = rClose} -- 537
					local ____self_portraitModalPills_14 = self.portraitModalPills -- 537
					____self_portraitModalPills_14[#____self_portraitModalPills_14 + 1] = { -- 538
						id = "ledger:close", -- 538
						rect = rClose, -- 538
						label = "合卷返回", -- 538
						accent = "rouge", -- 538
						highlighted = true -- 538
					} -- 538
				elseif p.escortFailed then -- 538
					local bw = (availW - gap) * 0.5 -- 540
					local bh = 46 -- 541
					local by = safeB + math.max(54, deckHOv * 0.42 - bh * 0.5) -- 542
					local rRetry = Rect(padX, by, bw, bh) -- 543
					local rTitle = Rect(padX + bw + gap, by, bw, bh) -- 544
					rectZones[#rectZones + 1] = {id = "escort:retry", rect = rRetry} -- 545
					rectZones[#rectZones + 1] = {id = "escort:title", rect = rTitle} -- 546
					local ____self_portraitModalPills_15 = self.portraitModalPills -- 546
					____self_portraitModalPills_15[#____self_portraitModalPills_15 + 1] = { -- 547
						id = "escort:retry", -- 547
						rect = rRetry, -- 547
						label = "重整再赴", -- 547
						accent = "amber", -- 547
						highlighted = true -- 547
					} -- 547
					local ____self_portraitModalPills_16 = self.portraitModalPills -- 547
					____self_portraitModalPills_16[#____self_portraitModalPills_16 + 1] = { -- 548
						id = "escort:title", -- 548
						rect = rTitle, -- 548
						label = "返回标题", -- 548
						accent = "silk", -- 548
						highlighted = false -- 548
					} -- 548
				elseif deckHOv >= 180 then -- 548
					local offers = p:getStoryTalentOffers() -- 550
					local count = math.min(#offers, #params.storyTalentBoxes) -- 551
					if count > 0 then -- 551
						local tall = p.talentModalActive -- 553
						local cardW = (availW - gap * (count - 1)) / count -- 554
						local togH = tall and 36 or 0 -- 555
						local cardH = tall and math.max( -- 556
							92, -- 556
							math.min(148, deckHOv - safeB - togH - 54) -- 556
						) or 48 -- 556
						local cardY = deckHOv - cardH - 10 -- 557
						do -- 557
							local ti = 0 -- 558
							while ti < count do -- 558
								local r = Rect(padX + ti * (cardW + gap), cardY, cardW, cardH) -- 559
								rectZones[#rectZones + 1] = { -- 560
									id = "talent:" .. tostring(ti), -- 560
									rect = r -- 560
								} -- 560
								local ____self_portraitTalentCards_17 = self.portraitTalentCards -- 560
								____self_portraitTalentCards_17[#____self_portraitTalentCards_17 + 1] = {slot = ti, id = offers[ti + 1], rect = r, tall = tall} -- 561
								ti = ti + 1 -- 558
							end -- 558
						end -- 558
						if tall then -- 558
							local tw = math.min(168, availW * 0.54) -- 564
							local rTog = Rect( -- 565
								(ovW - tw) * 0.5, -- 565
								math.max(safeB + 30, cardY - togH - 10), -- 565
								tw, -- 565
								togH -- 565
							) -- 565
							rectZones[#rectZones + 1] = {id = "talent:toggle", rect = rTog} -- 566
							local ____self_portraitModalPills_18 = self.portraitModalPills -- 566
							____self_portraitModalPills_18[#____self_portraitModalPills_18 + 1] = { -- 567
								id = "talent:toggle", -- 567
								rect = rTog, -- 567
								label = "收束看地形", -- 567
								accent = "silk", -- 567
								highlighted = false -- 567
							} -- 567
						end -- 567
					end -- 567
				end -- 567
			end -- 567
		end -- 567
	end -- 567
	if isPlayMode and p ~= nil and not modal and not cutsceneBlocking then -- 567
		prompt = deriveWorldPrompt(p) -- 575
		if prompt ~= nil and (string.find(prompt.keyTag, "E", nil, true) or 0) - 1 >= 0 and params.cam ~= nil and params.assistHintsEnabled then -- 575
			local keyW = math.max( -- 578
				24, -- 578
				visualTextWidth(prompt.keyTag, 15) + 16 -- 578
			) -- 578
			local labelW = visualTextWidth(prompt.label, 15) -- 579
			local pillW = keyW + labelW + 24 -- 580
			local padX = math.max(115, pillW * 0.5 + 24) -- 581
			local point = params.cam:worldToScreen(prompt.x, prompt.y) -- 582
			local sxUi = math.max( -- 583
				padX + vp.safeUi.left, -- 583
				math.min(vp.uiW - padX - vp.safeUi.right, point.x / vp.uiScale) -- 583
			) -- 583
			local syUi = math.max( -- 584
				96 + vp.safeUi.bottom, -- 584
				math.min(vp.uiH - 110 - vp.safeUi.top, point.y / vp.uiScale) -- 584
			) -- 584
			local vx = vp.stageX + (sxUi - pillW * 0.5 - 12) * vp.uiScale -- 585
			local vy = vp.stageY + (syUi - 22) * vp.uiScale -- 586
			rectZones[#rectZones + 1] = { -- 587
				id = "worldPrompt", -- 588
				rect = Rect(vx / overlayScale, vy / overlayScale, (pillW + 24) * vp.uiScale / overlayScale, 44 * vp.uiScale / overlayScale) -- 589
			} -- 589
		end -- 589
	end -- 589
	if isPlayMode and p ~= nil and not p.paused and not modal and params.modeLocked == true and not overlayActive and params.hudPauseBox ~= nil and params.hudPauseBox.width > 0 then -- 589
		local b = params.hudPauseBox -- 601
		rectZones[#rectZones + 1] = { -- 602
			id = "emergencyPause", -- 603
			rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 604
		} -- 604
	end -- 604
	if isPlayMode and p ~= nil and not p.paused and overlayActive and not isPortrait and p.room.key == "tower" and p.phase == "tower-end" and p:towerEndReady() then -- 604
		local cx = ovW * 0.5 -- 615
		local cy = safeB + 46 -- 616
		buttons[#buttons + 1] = { -- 617
			id = "nav_confirm", -- 618
			x = cx, -- 619
			y = cy, -- 620
			r = 26, -- 621
			shape = "pill", -- 622
			rect = Rect(cx - 88, cy - 22, 176, 44), -- 623
			label = "继续 · 归程", -- 624
			accent = "amber", -- 625
			active = false, -- 626
			highlighted = true, -- 627
			progress = 0, -- 628
			dimmed = false -- 629
		} -- 629
	end -- 629
	if overlayActive and gameplayActive and p ~= nil and not modal and not cutsceneBlocking then -- 629
		local interactMeta = deriveInteractActionMeta( -- 635
			p, -- 635
			prompt or deriveWorldPrompt(p), -- 635
			cartNearby, -- 635
			router.cartGripLatched -- 635
		) -- 635
		local nearLedge = isNearLowLedgeForButton(p) -- 636
		if isPortrait and pDel ~= nil and pGeom ~= nil then -- 636
			bottleCancelCenter = pDel:pushActionButtons( -- 639
				buttons, -- 640
				vp, -- 640
				ovW, -- 640
				safeR, -- 640
				safeB, -- 640
				pGeom, -- 640
				sc, -- 640
				p, -- 641
				isPlayMode, -- 641
				canBottleAim, -- 641
				nearLedge, -- 641
				interactMeta, -- 641
				router -- 641
			) -- 641
			if not p.childMode and not peacefulRoom and not gateWait then -- 641
				local tac = p:getTacticalItemAction() -- 644
				if tac ~= nil then -- 644
					local u = pGeom.unitPortrait * sc -- 646
					local pw = math.floor(76 * u + 0.5) -- 647
					local ph = math.floor(32 * u + 0.5) -- 648
					local rightX = ovW - safeR - math.floor(64 * u + 0.5) -- 649
					local bottomY = math.max( -- 650
						safeB + math.floor(68 * u + 0.5), -- 650
						deckHOv * 0.36 -- 650
					) -- 650
					local tx = rightX - math.floor(166 * u + 0.5) -- 651
					local ty = bottomY + math.floor(56 * u + 0.5) -- 652
					local tr = Rect(tx - pw * 0.5, ty - ph * 0.5, pw, ph) -- 653
					rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr} -- 654
					self.tacticalPill = { -- 655
						rect = tr, -- 656
						label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""), -- 657
						accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber" -- 658
					} -- 658
				end -- 658
			end -- 658
		else -- 658
			local rightX = ovW - safeR - 92 * sc -- 663
			local bottomY = safeB + 110 * sc -- 664
			bottleCancelCenter = {x = rightX - 186 * sc, y = bottomY + 126 * sc, r = 42 * sc} -- 665
			fireCancelCenter = {x = rightX - 196 * sc, y = bottomY + 136 * sc, r = 38 * sc} -- 666
			local fireVis = router:getFireStickVisual() -- 667
			local inLowCeiling = isInLowArch(p) -- 668
			if gateWait then -- 668
				local ____temp_20 = ovW * 0.5 -- 673
				local ____temp_21 = safeB + 82 * sc -- 674
				local ____temp_22 = 50 * sc -- 675
				local ____interactMeta_label_23 = interactMeta.label -- 676
				local ____temp_19 -- 677
				if interactMeta.subLabel ~= "" then -- 677
					____temp_19 = interactMeta.subLabel -- 677
				else -- 677
					____temp_19 = "按住不放" -- 677
				end -- 677
				buttons[#buttons + 1] = { -- 671
					id = "interact", -- 672
					x = ____temp_20, -- 673
					y = ____temp_21, -- 674
					r = ____temp_22, -- 675
					label = ____interactMeta_label_23, -- 676
					subLabel = ____temp_19, -- 677
					accent = "amber", -- 678
					active = router:isButtonHeld("interact"), -- 679
					highlighted = true, -- 680
					progress = interactMeta.progress, -- 681
					dimmed = false -- 682
				} -- 682
			elseif not p.childMode then -- 682
				if not peacefulRoom then -- 682
					buttons[#buttons + 1] = { -- 686
						id = "fire", -- 687
						x = rightX, -- 688
						y = bottomY + 12 * sc, -- 689
						r = 44 * sc, -- 690
						label = fireVis.dragging and (fireVis.cancelHover and "松手取消" or "松手射") or "开火", -- 691
						subLabel = fireVis.dragging and "" or "拖瞄", -- 692
						accent = "rouge", -- 693
						active = router:isButtonHeld("fire"), -- 694
						highlighted = p.reloadPendingEffect ~= "", -- 695
						progress = 0, -- 696
						dimmed = p.gripping -- 697
					} -- 697
				end -- 697
				if not peacefulRoom or p.phase ~= "tower-end" then -- 697
					buttons[#buttons + 1] = { -- 701
						id = "jump", -- 702
						x = peacefulRoom and rightX or rightX - 118 * sc, -- 703
						y = peacefulRoom and bottomY + 10 * sc or bottomY - 12 * sc, -- 704
						r = 33 * sc, -- 705
						label = nearLedge and "翻越" or (peacefulRoom and "跳跃" or "翻滚"), -- 706
						accent = "cyan", -- 707
						active = router:isButtonHeld("jump"), -- 708
						highlighted = nearLedge, -- 709
						progress = 0, -- 710
						dimmed = p.gripping -- 711
					} -- 711
				end -- 711
				if not peacefulRoom then -- 711
					buttons[#buttons + 1] = { -- 715
						id = "cover", -- 716
						x = rightX - 122 * sc, -- 717
						y = bottomY + 92 * sc, -- 718
						r = 31 * sc, -- 719
						label = router.coverToggled and "离掩" or "掩体", -- 720
						accent = "cyan", -- 721
						active = router.coverToggled, -- 722
						highlighted = p.coverNear and not router.coverToggled, -- 723
						progress = 0, -- 724
						dimmed = not p.coverNear and not router.coverToggled -- 725
					} -- 725
				end -- 725
				buttons[#buttons + 1] = { -- 728
					id = "interact", -- 729
					x = rightX - 8 * sc, -- 730
					y = bottomY + 126 * sc, -- 731
					r = 36 * sc, -- 732
					label = interactMeta.label, -- 733
					subLabel = interactMeta.subLabel, -- 734
					accent = interactMeta.urgent and "rouge" or "amber", -- 735
					active = router:isButtonHeld("interact"), -- 736
					highlighted = interactMeta.available, -- 737
					progress = interactMeta.progress, -- 738
					dimmed = not interactMeta.available -- 739
				} -- 739
				local ____temp_26 = isPlayMode and not peacefulRoom -- 741
				if ____temp_26 then -- 741
					local ____opt_24 = p.room.campaign -- 741
					____temp_26 = (____opt_24 and ____opt_24.reloadPuzzle) == true -- 741
				end -- 741
				if ____temp_26 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 741
					buttons[#buttons + 1] = { -- 743
						id = "flare", -- 744
						x = rightX - 208 * sc, -- 745
						y = bottomY + 10 * sc, -- 746
						r = 28 * sc, -- 747
						label = "换弹", -- 748
						accent = "amber", -- 749
						active = false, -- 750
						highlighted = false, -- 751
						progress = 0, -- 752
						dimmed = p.gripping -- 753
					} -- 753
				end -- 753
				if isPlayMode and p.archive.artifactOwned then -- 753
					local eq = p.equippedWeapon == "time_shuttler" -- 757
					local aw = 68 * sc -- 758
					local ah = 34 * sc -- 759
					local ax = rightX - 206 * sc -- 760
					local ay = bottomY + 92 * sc -- 761
					buttons[#buttons + 1] = { -- 762
						id = "artifact", -- 763
						x = ax, -- 764
						y = ay, -- 765
						r = 24 * sc, -- 766
						shape = "pill", -- 767
						rect = Rect(ax - aw * 0.5, ay - ah * 0.5, aw, ah), -- 768
						label = eq and "收器" or "穿梭", -- 769
						accent = "amber", -- 770
						active = eq, -- 771
						highlighted = eq, -- 772
						progress = 0, -- 773
						dimmed = false -- 774
					} -- 774
				end -- 774
				if isPlayMode and not peacefulRoom then -- 774
					local tac = p:getTacticalItemAction() -- 779
					if tac ~= nil then -- 779
						local tw = 86 * sc -- 781
						local th = 36 * sc -- 782
						local tx = rightX - 206 * sc -- 783
						local ty = bottomY + 138 * sc -- 784
						local tr = Rect(tx - tw * 0.5, ty - th * 0.5, tw, th) -- 785
						rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr} -- 786
						self.tacticalPill = { -- 787
							rect = tr, -- 788
							label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""), -- 789
							accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber" -- 790
						} -- 790
					end -- 790
				end -- 790
			else -- 790
				buttons[#buttons + 1] = { -- 795
					id = "jump", -- 796
					x = rightX, -- 797
					y = bottomY + 12 * sc, -- 798
					r = 38 * sc, -- 799
					label = "跳跃", -- 800
					accent = "amber", -- 801
					active = router:isButtonHeld("jump"), -- 802
					highlighted = false, -- 803
					progress = 0, -- 804
					dimmed = p.gripping or inLowCeiling -- 805
				} -- 805
				buttons[#buttons + 1] = { -- 807
					id = "crouch", -- 808
					x = rightX - 110 * sc, -- 809
					y = bottomY - 8 * sc, -- 810
					r = 34 * sc, -- 811
					label = router.crouchToggled and "起身" or "蹲伏", -- 812
					accent = "emerald", -- 813
					active = router.crouchToggled or p.player.crouch, -- 814
					highlighted = p.scavChase and not p.player.crouch or router.crouchToggled and not inLowCeiling, -- 815
					progress = 0, -- 816
					dimmed = false -- 817
				} -- 817
				buttons[#buttons + 1] = { -- 819
					id = "cover", -- 820
					x = rightX - 202 * sc, -- 821
					y = bottomY - 14 * sc, -- 822
					r = 29 * sc, -- 823
					label = router.slowToggled and "常步" or "轻步", -- 824
					accent = "silk", -- 825
					active = router.slowToggled, -- 826
					highlighted = false, -- 827
					progress = 0, -- 828
					dimmed = false -- 829
				} -- 829
				buttons[#buttons + 1] = { -- 831
					id = "interact", -- 832
					x = rightX - 10 * sc, -- 833
					y = bottomY + 118 * sc, -- 834
					r = 36 * sc, -- 835
					label = interactMeta.label, -- 836
					subLabel = interactMeta.subLabel, -- 837
					accent = interactMeta.urgent and "rouge" or "amber", -- 838
					active = router:isButtonHeld("interact"), -- 839
					highlighted = interactMeta.available, -- 840
					progress = interactMeta.progress, -- 841
					dimmed = not interactMeta.available -- 842
				} -- 842
				if canBottleAim then -- 842
					buttons[#buttons + 1] = { -- 845
						id = "bottle", -- 846
						x = rightX - 116 * sc, -- 847
						y = bottomY + 98 * sc, -- 848
						r = 38 * sc, -- 849
						label = "投瓶", -- 850
						subLabel = "拖瞄", -- 851
						accent = "amber", -- 852
						active = router:isButtonHeld("bottle"), -- 853
						highlighted = true, -- 854
						progress = math.min(1, p.aimHold / 0.12), -- 855
						dimmed = false -- 856
					} -- 856
				end -- 856
			end -- 856
		end -- 856
	end -- 856
	local enemyTargets -- 864
	if params.enemyTargets ~= nil then -- 864
		enemyTargets = params.enemyTargets -- 866
	elseif canShoot and router.settings.aimAssist and p ~= nil then -- 866
		enemyTargets = collectAimTargets(p, params.cam, vp.stageW, vp.stageH) -- 868
	else -- 868
		enemyTargets = {} -- 870
	end -- 870
	local muzzle = p ~= nil and projectMuzzle(p, params.cam) or nil -- 873
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 874
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 875
	local ctx = { -- 877
		viewport = vp, -- 878
		overlayScale = overlayScale, -- 879
		overlayActive = overlayActive, -- 880
		activeInputMode = params.activeInputMode or "touch", -- 881
		modeLocked = params.modeLocked == true, -- 882
		inMenuScreen = params.inMenuScreen == true, -- 883
		allowAutoGameplayTouch = params.allowAutoGameplayTouch, -- 884
		allowMouseOnOverlay = params.allowMouseOnOverlay, -- 885
		modal = modal, -- 886
		gameplayActive = gameplayActive, -- 887
		cutsceneBlocking = cutsceneBlocking, -- 888
		childMode = p ~= nil and p.childMode, -- 889
		allowDepth = allowDepth, -- 890
		canShoot = canShoot, -- 891
		canBottleAim = canBottleAim, -- 892
		cartNearby = cartNearby, -- 893
		cartGripping = p ~= nil and p.gripping, -- 894
		cartUsesToggle = p ~= nil and p.room.key == "c2-granary", -- 895
		coverNear = p ~= nil and p.coverNear, -- 896
		playerRolling = p ~= nil and p.player.rollT > 0, -- 897
		inLowArch = p ~= nil and isInLowArch(p), -- 898
		inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end", -- 899
		playerFacing = p ~= nil and p.player.facing or 1, -- 900
		playerScreenX = playerScreenX, -- 901
		playerScreenY = playerScreenY, -- 902
		enemyTargets = enemyTargets, -- 903
		stickZoneMaxX = stickZoneMaxX, -- 904
		stickZoneMaxY = stickZoneMaxY, -- 905
		stickDefaultX = stickDefaultX, -- 906
		stickDefaultY = stickDefaultY, -- 907
		stickMaxR = stickMaxR, -- 908
		stickFixedOrigin = isPortrait, -- 909
		buttons = buttons, -- 910
		rectZones = rectZones, -- 911
		bottleCancelCenter = bottleCancelCenter, -- 912
		fireCancelCenter = fireCancelCenter, -- 913
		portraitReloadPad = portraitReloadPad -- 914
	} -- 914
	self.lastContext = ctx -- 917
	router:setFrameContext(ctx, params.dt) -- 918
	return ctx -- 919
end -- 263
function TouchControls.prototype.render(self, router) -- 922
	local ctx = self.lastContext -- 923
	local pDel = self.portraitDelegate -- 924
	local portraitVisible = pDel ~= nil and ctx ~= nil and ctx.viewport.isPortrait -- 925
	local visible = ctx ~= nil and (ctx.overlayActive or portraitVisible) -- 926
	if not visible then -- 926
		if not self.hasDrawn then -- 926
			return -- 930
		end -- 930
		local ____opt_31 = self.deckDraw -- 930
		if ____opt_31 ~= nil then -- 930
			____opt_31:clear() -- 932
		end -- 932
		self.padDraw:clear() -- 933
		self.padInkDraw:clear() -- 934
		self.padGlow:clear() -- 935
		self.padArt:beginFrame() -- 936
		self.padArt:endFrame() -- 937
		self.texts:hideAll() -- 938
		self.hasDrawn = false -- 939
		return -- 940
	end -- 940
	self.hasDrawn = true -- 943
	local ____opt_33 = self.deckDraw -- 943
	if ____opt_33 ~= nil then -- 943
		____opt_33:clear() -- 944
	end -- 944
	self.padDraw:clear() -- 945
	self.padInkDraw:clear() -- 946
	self.padGlow:clear() -- 947
	self.padArt:beginFrame() -- 948
	self.texts:beginFrame() -- 949
	local vp = ctx.viewport -- 951
	local sc = math.max(0.25, ctx.overlayScale) -- 952
	self.overlayRoot.scaleX = sc -- 953
	self.overlayRoot.scaleY = sc -- 954
	local ovW = vp.fullW / sc -- 956
	local ovH = vp.fullH / sc -- 957
	local baseAlpha = router.settings.touchOpacity -- 958
	if portraitVisible and pDel ~= nil and self.deckDraw ~= nil then -- 958
		pDel:drawFrame( -- 961
			self.deckDraw, -- 961
			self.padInkDraw, -- 961
			self.texts, -- 961
			ctx, -- 961
			self.lastPlay, -- 961
			ovW, -- 961
			ovH -- 961
		) -- 961
	end -- 961
	if not ctx.overlayActive then -- 961
		self.padArt:endFrame() -- 965
		self.texts:endFrame() -- 966
		return -- 967
	end -- 967
	if portraitVisible and ctx.cutsceneBlocking and ctx.inTowerEnd and not ctx.modal and self.lastPlay ~= nil and self.lastPlay:towerEndReady() then -- 967
		local rx = ovW * 0.5 -- 973
		local ry = math.max(vp.safe.bottom / sc + 54, vp.deckH / sc * 0.5) -- 974
		drawSilkVeil( -- 975
			self.padDraw, -- 975
			self.padArt, -- 975
			"touch_restart_veil", -- 975
			rx, -- 975
			ry, -- 975
			230, -- 975
			36, -- 975
			PALETTE.inkWash, -- 975
			0.78 * baseAlpha, -- 975
			1 -- 975
		) -- 975
		drawHairline( -- 976
			self.padInkDraw, -- 976
			self.padArt, -- 976
			"touch_restart_line", -- 976
			rx, -- 976
			ry + 16, -- 976
			180, -- 976
			PALETTE.amber, -- 976
			0.52 * baseAlpha, -- 976
			true, -- 976
			2 -- 976
		) -- 976
		self.texts:put( -- 977
			"xs", -- 977
			"轻触屏幕再次启程", -- 977
			rx, -- 977
			ry, -- 977
			toColor(PALETTE.amberCore), -- 977
			0.5, -- 977
			0.5, -- 977
			"Center", -- 977
			1.6, -- 977
			0.94, -- 977
			0.08 -- 977
		) -- 977
	end -- 977
	if ctx.gameplayActive and not ctx.modal and not ctx.cutsceneBlocking and ctx.stickZoneMaxX > 0 then -- 977
		self:drawStick(router, ctx, baseAlpha) -- 981
	end -- 981
	self:drawPortraitStoryTalentCards(baseAlpha) -- 984
	self:drawPortraitReloadPad(baseAlpha) -- 985
	self:drawPortraitCraftCards(baseAlpha) -- 986
	self:drawPortraitModalPills(baseAlpha) -- 987
	self:drawTacticalPill(baseAlpha) -- 988
	self:drawButtons(router, ctx, baseAlpha) -- 989
	local bottleDrag = router:getBottleDragVisual() -- 991
	local fireDrag = router:getFireStickVisual() -- 992
	local showCancel = bottleDrag.active or fireDrag.dragging or fireDrag.stageAiming -- 993
	if showCancel then -- 993
		local cx = bottleDrag.active and bottleDrag.cancelX or fireDrag.cancelX -- 995
		local cy = bottleDrag.active and bottleDrag.cancelY or fireDrag.cancelY -- 996
		local cr = bottleDrag.active and bottleDrag.cancelR or fireDrag.cancelR -- 997
		local ____bottleDrag_active_35 -- 998
		if bottleDrag.active then -- 998
			____bottleDrag_active_35 = bottleDrag.cancelHover -- 998
		else -- 998
			____bottleDrag_active_35 = fireDrag.cancelHover -- 998
		end -- 998
		local hot = ____bottleDrag_active_35 -- 998
		fillCirclePoly( -- 999
			self.padDraw, -- 1000
			cx, -- 1001
			cy, -- 1002
			cr, -- 1003
			toColor(hot and PALETTE.crimsonDeep or PALETTE.inkWash, hot and 225 or 175), -- 1004
			0, -- 1005
			nil, -- 1006
			22 -- 1007
		) -- 1007
		drawRingArc( -- 1009
			self.padInkDraw, -- 1009
			cx, -- 1009
			cy, -- 1009
			cr, -- 1009
			0, -- 1009
			TWO_PI, -- 1009
			hot and 2.2 or 1.3, -- 1009
			toColor(hot and PALETTE.crimsonCore or PALETTE.rouge, hot and 245 or 185), -- 1009
			22 -- 1009
		) -- 1009
		self.texts:put( -- 1010
			"xs", -- 1010
			hot and "松手取消" or "拖此取消", -- 1010
			cx, -- 1010
			cy, -- 1010
			toColor(hot and PALETTE.crimsonCore or PALETTE.textBright), -- 1010
			0.5, -- 1010
			0.5, -- 1010
			"Center", -- 1010
			0.8, -- 1010
			0.96, -- 1010
			0.08 -- 1010
		) -- 1010
	end -- 1010
	self.padArt:endFrame() -- 1013
	self.texts:endFrame() -- 1014
end -- 922
function TouchControls.prototype.drawStick(self, router, ctx, baseAlpha) -- 1017
	local stick = router:getStickVisual() -- 1018
	local stickAlpha = stick.active and math.min(1, baseAlpha + 0.16) or (ctx.viewport.isPortrait and math.min(0.95, baseAlpha * 0.92) or baseAlpha * 0.72) -- 1019
	local ringCol = stick.active and PALETTE.textBright or PALETTE.silkDim -- 1022
	fillCirclePoly( -- 1024
		self.padDraw, -- 1025
		stick.originX, -- 1026
		stick.originY, -- 1027
		stick.radius, -- 1028
		toColor(PALETTE.inkWash, (stick.active and 118 or 78) * stickAlpha), -- 1029
		0, -- 1030
		nil, -- 1031
		28 -- 1032
	) -- 1032
	drawRingArc( -- 1034
		self.padInkDraw, -- 1034
		stick.originX, -- 1034
		stick.originY, -- 1034
		stick.radius, -- 1034
		0, -- 1034
		TWO_PI, -- 1034
		stick.active and 1.5 or 1, -- 1034
		toColor(ringCol, 168 * stickAlpha), -- 1034
		28 -- 1034
	) -- 1034
	if stick.allowDepth then -- 1034
		local dOff = stick.radius - 10 -- 1037
		self.padInkDraw:drawDot( -- 1038
			Vec2(stick.originX, stick.originY + dOff), -- 1038
			2.1, -- 1038
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 1038
		) -- 1038
		self.padInkDraw:drawDot( -- 1039
			Vec2(stick.originX, stick.originY - dOff), -- 1039
			2.1, -- 1039
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 1039
		) -- 1039
		self.padInkDraw:drawDot( -- 1040
			Vec2(stick.originX - dOff, stick.originY), -- 1040
			2.1, -- 1040
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 1040
		) -- 1040
		self.padInkDraw:drawDot( -- 1041
			Vec2(stick.originX + dOff, stick.originY), -- 1041
			2.1, -- 1041
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 1041
		) -- 1041
	end -- 1041
	if ctx.childMode then -- 1041
		drawRingArc( -- 1044
			self.padInkDraw, -- 1045
			stick.originX, -- 1046
			stick.originY, -- 1047
			stick.radius * 0.64, -- 1048
			0, -- 1049
			TWO_PI, -- 1050
			0.95, -- 1051
			toColor(stick.slowZone and PALETTE.emerald or PALETTE.silkDim, (stick.slowZone and 220 or 105) * stickAlpha), -- 1052
			20 -- 1053
		) -- 1053
	end -- 1053
	local knobR = math.max(16, stick.radius * 0.36) -- 1057
	local knobAccent = stick.slowZone and PALETTE.emerald or (ctx.childMode and PALETTE.amber or PALETTE.cyan) -- 1058
	if stick.active then -- 1058
		fillRadialGlow( -- 1060
			self.padGlow, -- 1060
			stick.knobX, -- 1060
			stick.knobY, -- 1060
			knobR * 1.45, -- 1060
			knobR * 1.45, -- 1060
			toColor(knobAccent, 48 * stickAlpha), -- 1060
			Color(0, 0, 0, 0), -- 1060
			12 -- 1060
		) -- 1060
	end -- 1060
	fillCirclePoly( -- 1062
		self.padDraw, -- 1063
		stick.knobX, -- 1064
		stick.knobY, -- 1065
		knobR, -- 1066
		toColor(PALETTE.panelBgDeep, (stick.active and 215 or 155) * stickAlpha), -- 1067
		1.3, -- 1068
		toColor(stick.active and knobAccent or PALETTE.silkLine, 210 * stickAlpha), -- 1069
		22 -- 1070
	) -- 1070
	drawBlossomDot( -- 1072
		self.padInkDraw, -- 1072
		self.padArt, -- 1072
		"touch_stick_dot", -- 1072
		stick.knobX, -- 1072
		stick.knobY, -- 1072
		stick.active and 11 or 7, -- 1072
		knobAccent, -- 1072
		0.85 * stickAlpha, -- 1072
		4 -- 1072
	) -- 1072
	if stick.slowZone then -- 1072
		self.texts:put( -- 1074
			"xs", -- 1074
			"轻步", -- 1074
			stick.originX, -- 1074
			stick.originY + stick.radius + 14, -- 1074
			toColor(PALETTE.emerald), -- 1074
			0.5, -- 1074
			0.5, -- 1074
			"Center", -- 1074
			1, -- 1074
			0.9, -- 1074
			0.08 -- 1074
		) -- 1074
	end -- 1074
end -- 1017
function TouchControls.prototype.drawButtons(self, router, ctx, baseAlpha) -- 1078
	local bottleDrag = router:getBottleDragVisual() -- 1079
	local fireStick = router:getFireStickVisual() -- 1080
	local fontKind = ctx.viewport.isPortrait and "xs" or "sm" -- 1081
	local i = 0 -- 1083
	do -- 1083
		i = 0 -- 1084
		while i < #ctx.buttons do -- 1084
			do -- 1084
				local b = ctx.buttons[i + 1] -- 1085
				local bAlpha = baseAlpha * (b.dimmed and 0.42 or ((b.active or b.highlighted) and 1 or 0.84)) -- 1086
				if bottleDrag.active and b.id ~= "bottle" and b.shape ~= "pill" then -- 1086
					bAlpha = bAlpha * 0.25 -- 1088
				end -- 1088
				local col = accentPalette(b.accent) -- 1090
				local core = accentCore(b.accent) -- 1091
				local breathe = b.highlighted and 0.86 + 0.14 * math.sin(self.time * 4.2) or 1 -- 1092
				if b.shape == "pill" and b.rect ~= nil then -- 1092
					local r = b.rect -- 1095
					local fillCol = b.active and toColor(col, 110 * bAlpha) or toColor(PALETTE.inkWash, 175 * bAlpha) -- 1096
					self.padDraw:drawRoundedRect( -- 1099
						r, -- 1100
						6, -- 1101
						fillCol, -- 1102
						b.active and 1.4 or 1, -- 1103
						toColor((b.active or b.highlighted) and col or PALETTE.silkLine, 200 * bAlpha) -- 1104
					) -- 1104
					if b.id == "pause" and not ctx.viewport.isPortrait then -- 1104
						local icX = r.x + 22 -- 1107
						local icY = r.y + r.height * 0.5 -- 1108
						drawRingArc( -- 1109
							self.padInkDraw, -- 1109
							icX, -- 1109
							icY, -- 1109
							9, -- 1109
							0, -- 1109
							TWO_PI, -- 1109
							1, -- 1109
							toColor(PALETTE.silkLine, 175 * bAlpha), -- 1109
							16 -- 1109
						) -- 1109
						self.padInkDraw:drawSegment( -- 1110
							Vec2(icX - 2.6, icY - 3.6), -- 1110
							Vec2(icX - 2.6, icY + 3.6), -- 1110
							1.5, -- 1110
							toColor(PALETTE.textBright, 225 * bAlpha) -- 1110
						) -- 1110
						self.padInkDraw:drawSegment( -- 1111
							Vec2(icX + 2.6, icY - 3.6), -- 1111
							Vec2(icX + 2.6, icY + 3.6), -- 1111
							1.5, -- 1111
							toColor(PALETTE.textBright, 225 * bAlpha) -- 1111
						) -- 1111
						self.texts:put( -- 1112
							"xs", -- 1112
							b.label, -- 1112
							r.x + r.width * 0.5 + 10, -- 1112
							icY, -- 1112
							toColor(PALETTE.textBright), -- 1112
							0.5, -- 1112
							0.5, -- 1112
							"Center", -- 1112
							1, -- 1112
							0.94 * bAlpha, -- 1112
							0.08 -- 1112
						) -- 1112
					else -- 1112
						if b.toggle and b.active then -- 1112
							drawDiamond( -- 1115
								self.padInkDraw, -- 1115
								r.x + 11, -- 1115
								r.y + r.height * 0.5, -- 1115
								3.8, -- 1115
								3.8, -- 1115
								toColor(col, 235) -- 1115
							) -- 1115
						end -- 1115
						self.texts:put( -- 1117
							"xs", -- 1118
							b.label, -- 1119
							r.x + r.width * 0.5 + (b.toggle and b.active and 4 or 0), -- 1120
							r.y + r.height * 0.5, -- 1121
							toColor(b.active and core or PALETTE.textBright), -- 1122
							0.5, -- 1123
							0.5, -- 1124
							"Center", -- 1125
							0.6, -- 1126
							math.min(1, bAlpha + 0.08), -- 1127
							0.08 -- 1128
						) -- 1128
					end -- 1128
					goto __continue108 -- 1131
				end -- 1131
				if b.active or b.highlighted then -- 1131
					fillRadialGlow( -- 1135
						self.padGlow, -- 1136
						b.x, -- 1137
						b.y, -- 1138
						b.r * 1.38, -- 1139
						b.r * 1.38, -- 1140
						toColor(col, (b.active and 64 or 36) * bAlpha * breathe), -- 1141
						Color(col.r, col.g, col.b, 0), -- 1142
						12 -- 1143
					) -- 1143
				end -- 1143
				fillCirclePoly( -- 1147
					self.padDraw, -- 1148
					b.x, -- 1149
					b.y, -- 1150
					b.r, -- 1151
					toColor(b.active and PALETTE.inkWarm or PALETTE.inkWash, (b.active and 195 or 142) * bAlpha), -- 1152
					0, -- 1153
					nil, -- 1154
					24 -- 1155
				) -- 1155
				drawRingArc( -- 1157
					self.padInkDraw, -- 1158
					b.x, -- 1159
					b.y, -- 1160
					b.r, -- 1161
					0, -- 1162
					TWO_PI, -- 1163
					b.active and 2 or (b.highlighted and 1.5 or 1.05), -- 1164
					toColor((b.active or b.highlighted) and col or PALETTE.silkDim, (b.active and 235 or 185) * bAlpha), -- 1165
					24 -- 1166
				) -- 1166
				drawRingArc( -- 1168
					self.padInkDraw, -- 1169
					b.x, -- 1170
					b.y, -- 1171
					b.r - 4.2, -- 1172
					0, -- 1173
					TWO_PI, -- 1174
					0.7, -- 1175
					toColor(PALETTE.silkLine, (b.active and 110 or 52) * bAlpha), -- 1176
					20 -- 1177
				) -- 1177
				if b.progress > 0.02 then -- 1177
					drawRingArc( -- 1181
						self.padInkDraw, -- 1182
						b.x, -- 1183
						b.y, -- 1184
						b.r + 4, -- 1185
						HALF_PI, -- 1186
						-TWO_PI * math.min(1, b.progress), -- 1187
						2.6, -- 1188
						toColor(PALETTE.amberCore, 240), -- 1189
						28 -- 1190
					) -- 1190
				end -- 1190
				local hasSub = b.subLabel ~= nil and b.subLabel ~= "" -- 1194
				self.texts:put( -- 1195
					fontKind, -- 1196
					b.label, -- 1197
					b.x, -- 1198
					hasSub and b.y + 6 or b.y, -- 1199
					toColor(b.active and core or (b.dimmed and PALETTE.textDim or PALETTE.textBright)), -- 1200
					0.5, -- 1201
					0.5, -- 1202
					"Center", -- 1203
					0.6, -- 1204
					bAlpha, -- 1205
					0.08 -- 1206
				) -- 1206
				if hasSub and b.subLabel ~= nil then -- 1206
					self.texts:put( -- 1209
						"xs", -- 1210
						b.subLabel, -- 1211
						b.x, -- 1212
						b.y - (ctx.viewport.isPortrait and 11 or 14), -- 1213
						toColor(b.active and core or PALETTE.textDim), -- 1214
						0.5, -- 1215
						0.5, -- 1216
						"Center", -- 1217
						0.4, -- 1218
						bAlpha * 0.85, -- 1219
						0.06 -- 1220
					) -- 1220
				end -- 1220
				if b.id == "fire" and fireStick.active and fireStick.dragging then -- 1220
					self.padInkDraw:drawSegment( -- 1225
						Vec2(fireStick.originX, fireStick.originY), -- 1225
						Vec2(fireStick.knobX, fireStick.knobY), -- 1225
						1.4, -- 1225
						toColor(PALETTE.rouge, 190) -- 1225
					) -- 1225
					fillCirclePoly( -- 1226
						self.padDraw, -- 1226
						fireStick.knobX, -- 1226
						fireStick.knobY, -- 1226
						12, -- 1226
						toColor(PALETTE.rouge, 210), -- 1226
						1.2, -- 1226
						toColor(PALETTE.crimsonCore, 240), -- 1226
						16 -- 1226
					) -- 1226
				end -- 1226
			end -- 1226
			::__continue108:: -- 1226
			i = i + 1 -- 1084
		end -- 1084
	end -- 1084
end -- 1078
function TouchControls.prototype.drawPortraitStoryTalentCards(self, alpha) -- 1231
	local i = 0 -- 1232
	do -- 1232
		i = 0 -- 1233
		while i < #self.portraitTalentCards do -- 1233
			local card = self.portraitTalentCards[i + 1] -- 1234
			local meta = resolveTalentVisual(card.id) -- 1235
			local catalog = TALENT_CATALOG[card.id] -- 1236
			local r = card.rect -- 1237
			local cx = r.x + r.width * 0.5 -- 1238
			local cy = r.y + r.height * 0.5 -- 1239
			self.padDraw:drawRoundedRect( -- 1240
				r, -- 1241
				6, -- 1242
				toColor( -- 1243
					PALETTE.panelBgDeep, -- 1243
					math.floor(236 * alpha + 0.5) -- 1243
				), -- 1243
				1.3, -- 1244
				toColor( -- 1245
					meta.accent, -- 1245
					math.floor(220 * alpha + 0.5) -- 1245
				) -- 1245
			) -- 1245
			if card.tall then -- 1245
				local topY = r.y + r.height - 20 -- 1248
				drawTalentGlyph( -- 1249
					self.padInkDraw, -- 1249
					r.x + 17, -- 1249
					topY, -- 1249
					8.5, -- 1249
					card.id, -- 1249
					meta.accent, -- 1249
					math.min(1, alpha + 0.1), -- 1249
					meta.accentCore -- 1249
				) -- 1249
				self.texts:put( -- 1250
					"xs", -- 1251
					(meta.title .. "·") .. meta.category, -- 1252
					r.x + 30, -- 1253
					topY, -- 1254
					toColor(PALETTE.textBright), -- 1255
					0, -- 1256
					0.5, -- 1257
					"Left", -- 1258
					0.4, -- 1259
					math.min(1, alpha + 0.14), -- 1260
					0.06 -- 1261
				) -- 1261
				local desc = catalog and catalog.shortDesc or (talentNames[card.id] or "行军备策") -- 1263
				self.texts:put( -- 1264
					"xs", -- 1265
					desc, -- 1266
					cx, -- 1267
					cy + 2, -- 1268
					toColor(meta.accentCore), -- 1269
					0.5, -- 1270
					0.5, -- 1271
					"Center", -- 1272
					0.2, -- 1273
					math.min(1, alpha + 0.1), -- 1274
					0.05 -- 1275
				) -- 1275
				self.texts:put( -- 1277
					"xs", -- 1278
					"轻触落印", -- 1279
					cx, -- 1280
					r.y + 16, -- 1281
					toColor(PALETTE.amberCore), -- 1282
					0.5, -- 1283
					0.5, -- 1284
					"Center", -- 1285
					0.6, -- 1286
					math.min(1, alpha + 0.12), -- 1287
					0.06 -- 1288
				) -- 1288
			else -- 1288
				drawTalentGlyph( -- 1291
					self.padInkDraw, -- 1291
					r.x + 17, -- 1291
					cy, -- 1291
					8.5, -- 1291
					card.id, -- 1291
					meta.accent, -- 1291
					math.min(1, alpha + 0.1), -- 1291
					meta.accentCore -- 1291
				) -- 1291
				self.texts:put( -- 1292
					"xs", -- 1293
					meta.title .. " · 落印", -- 1294
					r.x + 31, -- 1295
					cy, -- 1296
					toColor(meta.accentCore), -- 1297
					0, -- 1298
					0.5, -- 1299
					"Left", -- 1300
					0.4, -- 1301
					math.min(1, alpha + 0.12), -- 1302
					0.08 -- 1303
				) -- 1303
			end -- 1303
			i = i + 1 -- 1233
		end -- 1233
	end -- 1233
end -- 1231
function TouchControls.prototype.drawPortraitReloadPad(self, alpha) -- 1309
	local pad = self.portraitReloadPadVis -- 1310
	if pad == nil then -- 1310
		return -- 1311
	end -- 1311
	self.padDraw:drawRoundedRect( -- 1312
		pad.rect, -- 1313
		10, -- 1314
		toColor( -- 1315
			PALETTE.inkWash, -- 1315
			math.floor(218 * alpha + 0.5) -- 1315
		), -- 1315
		1.2, -- 1316
		toColor( -- 1317
			PALETTE.amberDim, -- 1317
			math.floor(190 * alpha + 0.5) -- 1317
		) -- 1317
	) -- 1317
	local function nodePos(idx) -- 1319
		local col = idx % 3 -- 1320
		local row = math.floor(idx / 3) -- 1321
		return {x = pad.cx + (col - 1) * pad.step, y = pad.cy + (row - 1) * pad.step} -- 1322
	end -- 1319
	local i = 0 -- 1324
	do -- 1324
		i = 0 -- 1325
		while i < 3 do -- 1325
			local hA = nodePos(i * 3) -- 1326
			local hB = nodePos(i * 3 + 2) -- 1327
			self.padInkDraw:drawSegment( -- 1328
				Vec2(hA.x, hA.y), -- 1328
				Vec2(hB.x, hB.y), -- 1328
				0.9, -- 1328
				toColor(PALETTE.silkDim, 110 * alpha) -- 1328
			) -- 1328
			local vA = nodePos(i) -- 1329
			local vB = nodePos(6 + i) -- 1330
			self.padInkDraw:drawSegment( -- 1331
				Vec2(vA.x, vA.y), -- 1331
				Vec2(vB.x, vB.y), -- 1331
				0.9, -- 1331
				toColor(PALETTE.silkDim, 110 * alpha) -- 1331
			) -- 1331
			i = i + 1 -- 1325
		end -- 1325
	end -- 1325
	do -- 1325
		i = 0 -- 1333
		while i < #pad.path - 1 do -- 1333
			local a = nodePos(pad.path[i + 1]) -- 1334
			local b = nodePos(pad.path[i + 1 + 1]) -- 1335
			self.padInkDraw:drawSegment( -- 1336
				Vec2(a.x, a.y), -- 1336
				Vec2(b.x, b.y), -- 1336
				3.4, -- 1336
				toColor(PALETTE.amberCore, 235 * alpha) -- 1336
			) -- 1336
			i = i + 1 -- 1333
		end -- 1333
	end -- 1333
	do -- 1333
		i = 0 -- 1338
		while i < 9 do -- 1338
			local pt = nodePos(i) -- 1339
			local inPath = __TS__ArrayIndexOf(pad.path, i) >= 0 -- 1340
			local isStart = i == 0 -- 1341
			local isTarget = i == 8 -- 1342
			local isBell = i == 4 -- 1343
			local isLamp = i == 2 -- 1344
			local r = (isStart or isTarget or isBell or isLamp) and 16 or 11 -- 1345
			local col = isBell and PALETTE.rouge or (isLamp and PALETTE.amberCore or (isTarget and PALETTE.cyanCore or PALETTE.textBright)) -- 1346
			fillCirclePoly( -- 1347
				self.padDraw, -- 1348
				pt.x, -- 1349
				pt.y, -- 1350
				r, -- 1351
				toColor(inPath and col or PALETTE.panelBgDeep, (inPath and 215 or 180) * alpha), -- 1352
				1.4, -- 1353
				toColor(col, (inPath and 245 or 170) * alpha), -- 1354
				16 -- 1355
			) -- 1355
			local tag = isStart and "起" or (isTarget and "终" or (isBell and "铃" or (isLamp and "灯" or ""))) -- 1357
			if tag ~= "" then -- 1357
				self.texts:put( -- 1359
					"xs", -- 1359
					tag, -- 1359
					pt.x, -- 1359
					pt.y, -- 1359
					toColor(inPath and PALETTE.inkVoid or col), -- 1359
					0.5, -- 1359
					0.5, -- 1359
					"Center", -- 1359
					0.4, -- 1359
					0.96, -- 1359
					0.06 -- 1359
				) -- 1359
			end -- 1359
			i = i + 1 -- 1338
		end -- 1338
	end -- 1338
end -- 1309
function TouchControls.prototype.drawPortraitCraftCards(self, alpha) -- 1364
	local i = 0 -- 1365
	do -- 1365
		i = 0 -- 1366
		while i < #self.portraitCraftCards do -- 1366
			local c = self.portraitCraftCards[i + 1] -- 1367
			local r = c.rect -- 1368
			local cx = r.x + r.width * 0.5 -- 1369
			local accent = c.selected and PALETTE.amberCore or (c.canCraft and PALETTE.cyan or PALETTE.silkDim) -- 1370
			self.padDraw:drawRoundedRect( -- 1371
				r, -- 1372
				6, -- 1373
				toColor( -- 1374
					c.selected and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 1374
					math.floor((c.selected and 242 or 216) * alpha + 0.5) -- 1374
				), -- 1374
				c.selected and 1.8 or 1, -- 1375
				toColor( -- 1376
					accent, -- 1376
					math.floor((c.selected and 240 or 165) * alpha + 0.5) -- 1376
				) -- 1376
			) -- 1376
			self.texts:put( -- 1378
				"xs", -- 1378
				c.title, -- 1378
				cx, -- 1378
				r.y + r.height - 18, -- 1378
				toColor(PALETTE.textBright), -- 1378
				0.5, -- 1378
				0.5, -- 1378
				"Center", -- 1378
				0.8, -- 1378
				0.96, -- 1378
				0.06 -- 1378
			) -- 1378
			self.texts:put( -- 1379
				"xs", -- 1379
				c.sub, -- 1379
				cx, -- 1379
				r.y + r.height * 0.5, -- 1379
				toColor(PALETTE.amberCore), -- 1379
				0.5, -- 1379
				0.5, -- 1379
				"Center", -- 1379
				0.4, -- 1379
				0.9, -- 1379
				0.05 -- 1379
			) -- 1379
			local foot = c.equipped and "已佩" or (c.crafted and "已制" or c.cost) -- 1380
			self.texts:put( -- 1381
				"xs", -- 1381
				foot, -- 1381
				cx, -- 1381
				r.y + 18, -- 1381
				toColor((c.canCraft or c.crafted) and PALETTE.emerald or PALETTE.rouge), -- 1381
				0.5, -- 1381
				0.5, -- 1381
				"Center", -- 1381
				0.4, -- 1381
				0.92, -- 1381
				0.05 -- 1381
			) -- 1381
			i = i + 1 -- 1366
		end -- 1366
	end -- 1366
end -- 1364
function TouchControls.prototype.drawPortraitModalPills(self, alpha) -- 1385
	local i = 0 -- 1386
	do -- 1386
		i = 0 -- 1387
		while i < #self.portraitModalPills do -- 1387
			local pill = self.portraitModalPills[i + 1] -- 1388
			local col = accentPalette(pill.accent) -- 1389
			local core = accentCore(pill.accent) -- 1390
			self.padDraw:drawRoundedRect( -- 1391
				pill.rect, -- 1392
				6, -- 1393
				toColor( -- 1394
					pill.highlighted and col or PALETTE.inkWash, -- 1394
					math.floor((pill.highlighted and 168 or 206) * alpha + 0.5) -- 1394
				), -- 1394
				pill.highlighted and 1.4 or 1, -- 1395
				toColor( -- 1396
					pill.highlighted and core or PALETTE.silkLine, -- 1396
					math.floor(220 * alpha + 0.5) -- 1396
				) -- 1396
			) -- 1396
			self.texts:put( -- 1398
				"xs", -- 1399
				pill.label, -- 1400
				pill.rect.x + pill.rect.width * 0.5, -- 1401
				pill.rect.y + pill.rect.height * 0.5, -- 1402
				toColor(pill.highlighted and PALETTE.textBright or PALETTE.textMid), -- 1403
				0.5, -- 1404
				0.5, -- 1405
				"Center", -- 1406
				0.8, -- 1407
				0.96, -- 1408
				0.06 -- 1409
			) -- 1409
			i = i + 1 -- 1387
		end -- 1387
	end -- 1387
end -- 1385
function TouchControls.prototype.drawTacticalPill(self, alpha) -- 1414
	local pill = self.tacticalPill -- 1415
	if pill == nil then -- 1415
		return -- 1416
	end -- 1416
	local col = accentPalette(pill.accent) -- 1417
	local core = accentCore(pill.accent) -- 1418
	self.padDraw:drawRoundedRect( -- 1419
		pill.rect, -- 1420
		7, -- 1421
		toColor( -- 1422
			col, -- 1422
			math.floor(145 * alpha + 0.5) -- 1422
		), -- 1422
		1.3, -- 1423
		toColor( -- 1424
			core, -- 1424
			math.floor(230 * alpha + 0.5) -- 1424
		) -- 1424
	) -- 1424
	self.texts:put( -- 1426
		"xs", -- 1427
		pill.label, -- 1428
		pill.rect.x + pill.rect.width * 0.5, -- 1429
		pill.rect.y + pill.rect.height * 0.5, -- 1430
		toColor(PALETTE.textBright), -- 1431
		0.5, -- 1432
		0.5, -- 1433
		"Center", -- 1434
		0.8, -- 1435
		math.min(1, alpha + 0.14), -- 1436
		0.06 -- 1437
	) -- 1437
end -- 1414
return ____exports -- 1414