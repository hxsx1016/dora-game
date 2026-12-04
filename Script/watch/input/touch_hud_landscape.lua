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
	local ____temp_10 = not isPlayMode or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or params.ledgerOpen == true -- 292
	if not ____temp_10 then -- 292
		local ____opt_8 = p.tutorialGuide -- 292
		____temp_10 = (____opt_8 and ____opt_8.completed) == true -- 292
	end -- 292
	local modal = ____temp_10 -- 292
	local cutsceneBlocking = isPlayMode and p ~= nil and isCutsceneBlockingPlay(p) -- 295
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 297
	local cart = p ~= nil and p.room.cart or nil -- 298
	local cartNearby = p ~= nil and cart ~= nil and not p.cartDocked and cart.bodyW > 0 and (p.gripping or p:cartHandleInReach()) -- 299
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and (p.room.key == "village" or p.room.key == "tutorial") and p.hasBottle and not p.passed -- 301
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 302
	local gateWait = isPlayMode and p ~= nil and p.phase == "gate-wait" -- 303
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not gateWait and not p.gripping and not cutsceneBlocking and not modal and p.escort.state ~= "calming" -- 304
	local buttons = {} -- 307
	local rectZones = {} -- 308
	local pGeom = isPortrait and pDel ~= nil and pDel:computeStickGeom( -- 310
		vp, -- 311
		ovW, -- 311
		safeL, -- 311
		safeB, -- 311
		sc -- 311
	) or nil -- 311
	local stickMaxR = pGeom ~= nil and pGeom.stickMaxR or STICK_BASE_R_LANDSCAPE * sc -- 313
	local stickDefaultX = pGeom ~= nil and pGeom.stickDefaultX or safeL + 126 * sc -- 314
	local stickDefaultY = pGeom ~= nil and pGeom.stickDefaultY or safeB + 126 * sc -- 315
	local stickZoneMaxX = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxX or ovW * 0.46) -- 316
	local stickZoneMaxY = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxY or ovH - 110) -- 317
	local bottleCancelCenter = {x = ovW - safeR - 106 * sc, y = safeB + 124 * sc, r = 44 * sc} -- 319
	local fireCancelCenter = isPortrait and ({ -- 320
		x = ovW * 0.5, -- 321
		y = math.max(safeB + 40 * sc, deckHOv - 38 * sc), -- 321
		r = 34 * sc -- 321
	}) or ({x = ovW - safeR - 278 * sc, y = safeB + 236 * sc, r = 38 * sc}) -- 321
	if overlayActive then -- 321
		if isPortrait and pDel ~= nil then -- 321
			pDel:pushTopButtons( -- 327
				buttons, -- 328
				vp, -- 328
				ovW, -- 328
				ovH, -- 328
				safeR, -- 328
				gameplayActive, -- 328
				p, -- 328
				params.isMuted, -- 329
				params.isFullscreen, -- 329
				params.canToggleFullscreen -- 329
			) -- 329
		elseif isPlayMode and not modal then -- 329
			local px = ovW - safeR - 112 -- 332
			local py = ovH - safeT - 66 -- 333
			buttons[#buttons + 1] = { -- 334
				id = "pause", -- 335
				x = px + 46, -- 336
				y = py + 21, -- 337
				r = 28, -- 338
				shape = "pill", -- 339
				rect = Rect(px, py, 94, 42), -- 340
				label = "暂歇", -- 341
				accent = "silk", -- 342
				active = false, -- 343
				highlighted = false, -- 344
				progress = 0, -- 345
				dimmed = false -- 346
			} -- 346
			if params.showWebTopPills then -- 346
				local mw = 58 -- 349
				local mx = px - mw - 10 -- 350
				buttons[#buttons + 1] = { -- 351
					id = "mute", -- 352
					x = mx + mw * 0.5, -- 353
					y = py + 21, -- 354
					r = 22, -- 355
					shape = "pill", -- 356
					rect = Rect(mx, py + 4, mw, 34), -- 357
					label = params.isMuted and "静音" or "有声", -- 358
					accent = params.isMuted and "rouge" or "cyan", -- 359
					active = params.isMuted, -- 360
					highlighted = false, -- 361
					progress = 0, -- 362
					dimmed = false -- 363
				} -- 363
				if params.canToggleFullscreen then -- 363
					local fw = 58 -- 366
					local fx = mx - fw - 8 -- 367
					buttons[#buttons + 1] = { -- 368
						id = "fullscreen", -- 369
						x = fx + fw * 0.5, -- 370
						y = py + 21, -- 371
						r = 22, -- 372
						shape = "pill", -- 373
						rect = Rect(fx, py + 4, fw, 34), -- 374
						label = params.isFullscreen and "窗口" or "全屏", -- 375
						accent = "silk", -- 376
						active = params.isFullscreen, -- 377
						highlighted = false, -- 378
						progress = 0, -- 379
						dimmed = false -- 380
					} -- 380
				end -- 380
			end -- 380
		end -- 380
	end -- 380
	if isPortrait and pDel ~= nil and overlayActive and params.screen ~= "splash" and (not gameplayActive or isPlayMode and p ~= nil and p.paused) then -- 380
		pDel:pushMenuNavButtons( -- 390
			buttons, -- 390
			vp, -- 390
			ovW, -- 390
			safeL, -- 390
			safeR, -- 390
			safeB -- 390
		) -- 390
	end -- 390
	local prompt -- 394
	local portraitReloadPad -- 395
	if isPlayMode and p ~= nil and not p.paused and not cutsceneBlocking then -- 395
		local function addZone(id, b) -- 397
			rectZones[#rectZones + 1] = { -- 398
				id = id, -- 398
				rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 398
			} -- 398
		end -- 397
		if p.reloadOpen and isPortrait and overlayActive and deckHOv >= 168 then -- 397
			local wheel = params.reloadWheelLayout or ({panelCenterX = 940, panelCenterY = 374, cellStep = 66}) -- 405
			local padX = math.max(14, safeL + 12) -- 406
			local btnY = safeB + 32 -- 407
			local btnH = 38 -- 408
			local gridBot = btnY + btnH + 22 -- 409
			local gridTop = deckHOv - 20 -- 410
			local availH = math.max(108, gridTop - gridBot) -- 411
			local step = math.max( -- 412
				46, -- 412
				math.min( -- 412
					72, -- 412
					math.min((ovW - padX * 2 - 44) * 0.44, availH * 0.42) -- 412
				) -- 412
			) -- 412
			local cx = ovW * 0.5 -- 413
			local cy = gridBot + availH * 0.5 -- 414
			local padHalf = step + 34 -- 415
			local padRect = Rect(cx - padHalf, cy - padHalf, padHalf * 2, padHalf * 2) -- 416
			portraitReloadPad = { -- 417
				cx = cx, -- 418
				cy = cy, -- 419
				step = step, -- 420
				wheelCx = wheel.panelCenterX, -- 421
				wheelCy = wheel.panelCenterY, -- 422
				wheelStep = wheel.cellStep, -- 423
				rect = padRect -- 424
			} -- 424
			self.portraitReloadPadVis = { -- 426
				cx = cx, -- 426
				cy = cy, -- 426
				step = step, -- 426
				rect = padRect, -- 426
				path = __TS__ArraySlice(p.reloadPath) -- 426
			} -- 426
			local hasAmmo = p:canUseAmmoPack() -- 428
			local gap = 8 -- 429
			local availW = ovW - padX * 2 -- 430
			local count = hasAmmo and 3 or 2 -- 431
			local bw = (availW - gap * (count - 1)) / count -- 432
			local rReset = Rect(padX, btnY, bw, btnH) -- 433
			local rCancel = Rect(padX + bw + gap, btnY, bw, btnH) -- 434
			rectZones[#rectZones + 1] = {id = "reload:reset", rect = rReset} -- 435
			rectZones[#rectZones + 1] = {id = "reload:cancel", rect = rCancel} -- 436
			local ____self_portraitModalPills_11 = self.portraitModalPills -- 436
			____self_portraitModalPills_11[#____self_portraitModalPills_11 + 1] = { -- 437
				id = "reload:reset", -- 437
				rect = rReset, -- 437
				label = "重画", -- 437
				accent = "rouge", -- 437
				highlighted = #p.reloadPath > 1 -- 437
			} -- 437
			local ____self_portraitModalPills_12 = self.portraitModalPills -- 437
			____self_portraitModalPills_12[#____self_portraitModalPills_12 + 1] = { -- 438
				id = "reload:cancel", -- 438
				rect = rCancel, -- 438
				label = "收起盘面", -- 438
				accent = "silk", -- 438
				highlighted = false -- 438
			} -- 438
			if hasAmmo then -- 438
				local rAmmo = Rect(padX + (bw + gap) * 2, btnY, bw, btnH) -- 440
				rectZones[#rectZones + 1] = {id = "reload:ammo", rect = rAmmo} -- 441
				local ____self_portraitModalPills_13 = self.portraitModalPills -- 441
				____self_portraitModalPills_13[#____self_portraitModalPills_13 + 1] = { -- 442
					id = "reload:ammo", -- 442
					rect = rAmmo, -- 442
					label = "弹包 ×" .. tostring(p.run.inventory.ammo), -- 442
					accent = "amber", -- 442
					highlighted = true -- 442
				} -- 442
			end -- 442
		end -- 442
		if p.craftBench.active and isPortrait and overlayActive and deckHOv >= 168 then -- 442
			local padX = math.max(12, safeL + 10) -- 448
			local gap = 8 -- 449
			local availW = ovW - padX * 2 -- 450
			local btnY = safeB + 32 -- 451
			local btnH = 40 -- 452
			local selIdx = params.craftSelectedIdx or 0 -- 453
			local count = #CRAFT_RECIPES -- 454
			if count > 0 then -- 454
				local cardW = (availW - gap * (count - 1)) / count -- 456
				local cardY = btnY + btnH + 12 -- 457
				local cardH = math.max( -- 458
					76, -- 458
					math.min(138, deckHOv - cardY - 12) -- 458
				) -- 458
				local inv = p.run.inventory -- 459
				local ci = 0 -- 460
				do -- 460
					ci = 0 -- 461
					while ci < count do -- 461
						local rec = CRAFT_RECIPES[ci + 1] -- 462
						local r = Rect(padX + ci * (cardW + gap), cardY, cardW, cardH) -- 463
						rectZones[#rectZones + 1] = { -- 464
							id = "craft:card:" .. tostring(ci), -- 464
							rect = r -- 464
						} -- 464
						local crafted = p.run.story.craftedWeapon == rec.id -- 465
						local equipped = p.equippedWeapon == rec.id -- 466
						local miss = missingMaterials(inv, rec) -- 467
						local canCraft = not crafted and p.run.story.craftedWeapon == "" and #miss == 0 -- 468
						local costParts = {} -- 469
						if (rec.cost.wood or 0) > 0 then -- 469
							costParts[#costParts + 1] = (("木 " .. tostring(inv.wood)) .. "/") .. tostring(rec.cost.wood or 0) -- 470
						end -- 470
						if (rec.cost.bell or 0) > 0 then -- 470
							costParts[#costParts + 1] = (("铃 " .. tostring(inv.bell)) .. "/") .. tostring(rec.cost.bell or 0) -- 471
						end -- 471
						local ____self_portraitCraftCards_14 = self.portraitCraftCards -- 471
						____self_portraitCraftCards_14[#____self_portraitCraftCards_14 + 1] = { -- 472
							idx = ci, -- 473
							rect = r, -- 474
							title = rec.name, -- 475
							sub = rec.enhancedEffect == "light" and "增强 · 灯纹穿透" or "增强 · 铃纹回声", -- 476
							cost = table.concat(costParts, "  "), -- 477
							selected = ci == selIdx, -- 478
							canCraft = canCraft, -- 479
							crafted = crafted, -- 480
							equipped = equipped -- 481
						} -- 481
						ci = ci + 1 -- 461
					end -- 461
				end -- 461
				local selRec = CRAFT_RECIPES[math.max( -- 484
					0, -- 484
					math.min(count - 1, selIdx) -- 484
				) + 1] -- 484
				local selCrafted = p.run.story.craftedWeapon == selRec.id -- 485
				local selEquipped = p.equippedWeapon == selRec.id -- 486
				local selCanCraft = not selCrafted and p.run.story.craftedWeapon == "" and #missingMaterials(inv, selRec) == 0 -- 487
				local confirmW = availW * 0.62 -- 488
				local closeW = availW - confirmW - gap -- 489
				local rConf = Rect(padX, btnY, confirmW, btnH) -- 490
				local rClose = Rect(padX + confirmW + gap, btnY, closeW, btnH) -- 491
				rectZones[#rectZones + 1] = {id = "craft:confirm", rect = rConf} -- 492
				rectZones[#rectZones + 1] = {id = "craft:close", rect = rClose} -- 493
				local confLabel = selEquipped and "已佩此铳" or (selCrafted and "改佩 · " .. selRec.name or (selCanCraft and "确认打造 · " .. selRec.name or "材料不足")) -- 494
				local ____self_portraitModalPills_15 = self.portraitModalPills -- 494
				____self_portraitModalPills_15[#____self_portraitModalPills_15 + 1] = { -- 497
					id = "craft:confirm", -- 498
					rect = rConf, -- 499
					label = confLabel, -- 500
					accent = (selCanCraft or selCrafted and not selEquipped) and "amber" or "silk", -- 501
					highlighted = selCanCraft or selCrafted and not selEquipped -- 502
				} -- 502
				local ____self_portraitModalPills_16 = self.portraitModalPills -- 502
				____self_portraitModalPills_16[#____self_portraitModalPills_16 + 1] = { -- 504
					id = "craft:close", -- 505
					rect = rClose, -- 506
					label = "收起工台", -- 507
					accent = "silk", -- 508
					highlighted = false -- 509
				} -- 509
			end -- 509
		end -- 509
		if not p.reloadOpen and not p.craftBench.active then -- 509
			if not p.escortFailed and not params.ledgerOpen and params.ledgerBox and params.ledgerBox.width > 0 then -- 509
				addZone("ledger:toggle", params.ledgerBox) -- 517
			end -- 517
			if not p.escortFailed and not params.ledgerOpen and #p:getStoryTalentOffers() > 0 and params.talentToggleBox and params.talentToggleBox.width > 0 then -- 517
				addZone("talent:toggle", params.talentToggleBox) -- 521
			end -- 521
			if params.escortDeathBoxes then -- 521
				addZone("escort:retry", params.escortDeathBoxes.retry) -- 524
				addZone("escort:title", params.escortDeathBoxes.title) -- 525
			end -- 525
			do -- 525
				local i = 0 -- 527
				while i < #params.storyTalentBoxes do -- 527
					addZone( -- 528
						"talent:" .. tostring(i), -- 528
						params.storyTalentBoxes[i + 1] -- 528
					) -- 528
					i = i + 1 -- 527
				end -- 527
			end -- 527
			if isPortrait and overlayActive and deckHOv >= 160 then -- 527
				local padX = math.max(12, safeL + 10) -- 531
				local gap = 8 -- 532
				local availW = ovW - padX * 2 -- 533
				if params.ledgerOpen then -- 533
					local bw = math.min(240, availW) -- 535
					local bh = 44 -- 536
					local rClose = Rect( -- 537
						(ovW - bw) * 0.5, -- 537
						safeB + math.max(54, deckHOv * 0.42 - bh * 0.5), -- 537
						bw, -- 537
						bh -- 537
					) -- 537
					rectZones[#rectZones + 1] = {id = "ledger:close", rect = rClose} -- 538
					local ____self_portraitModalPills_17 = self.portraitModalPills -- 538
					____self_portraitModalPills_17[#____self_portraitModalPills_17 + 1] = { -- 539
						id = "ledger:close", -- 539
						rect = rClose, -- 539
						label = "合卷返回", -- 539
						accent = "rouge", -- 539
						highlighted = true -- 539
					} -- 539
				elseif p.escortFailed then -- 539
					local bw = (availW - gap) * 0.5 -- 541
					local bh = 46 -- 542
					local by = safeB + math.max(54, deckHOv * 0.42 - bh * 0.5) -- 543
					local rRetry = Rect(padX, by, bw, bh) -- 544
					local rTitle = Rect(padX + bw + gap, by, bw, bh) -- 545
					rectZones[#rectZones + 1] = {id = "escort:retry", rect = rRetry} -- 546
					rectZones[#rectZones + 1] = {id = "escort:title", rect = rTitle} -- 547
					local ____self_portraitModalPills_18 = self.portraitModalPills -- 547
					____self_portraitModalPills_18[#____self_portraitModalPills_18 + 1] = { -- 548
						id = "escort:retry", -- 548
						rect = rRetry, -- 548
						label = "重整再赴", -- 548
						accent = "amber", -- 548
						highlighted = true -- 548
					} -- 548
					local ____self_portraitModalPills_19 = self.portraitModalPills -- 548
					____self_portraitModalPills_19[#____self_portraitModalPills_19 + 1] = { -- 549
						id = "escort:title", -- 549
						rect = rTitle, -- 549
						label = "返回标题", -- 549
						accent = "silk", -- 549
						highlighted = false -- 549
					} -- 549
				elseif deckHOv >= 180 then -- 549
					local offers = p:getStoryTalentOffers() -- 551
					local count = math.min(#offers, #params.storyTalentBoxes) -- 552
					if count > 0 then -- 552
						local tall = p.talentModalActive -- 554
						local cardW = (availW - gap * (count - 1)) / count -- 555
						local togH = tall and 36 or 0 -- 556
						local cardH = tall and math.max( -- 557
							92, -- 557
							math.min(148, deckHOv - safeB - togH - 54) -- 557
						) or 48 -- 557
						local cardY = deckHOv - cardH - 10 -- 558
						do -- 558
							local ti = 0 -- 559
							while ti < count do -- 559
								local r = Rect(padX + ti * (cardW + gap), cardY, cardW, cardH) -- 560
								rectZones[#rectZones + 1] = { -- 561
									id = "talent:" .. tostring(ti), -- 561
									rect = r -- 561
								} -- 561
								local ____self_portraitTalentCards_20 = self.portraitTalentCards -- 561
								____self_portraitTalentCards_20[#____self_portraitTalentCards_20 + 1] = {slot = ti, id = offers[ti + 1], rect = r, tall = tall} -- 562
								ti = ti + 1 -- 559
							end -- 559
						end -- 559
						if tall then -- 559
							local tw = math.min(168, availW * 0.54) -- 565
							local rTog = Rect( -- 566
								(ovW - tw) * 0.5, -- 566
								math.max(safeB + 30, cardY - togH - 10), -- 566
								tw, -- 566
								togH -- 566
							) -- 566
							rectZones[#rectZones + 1] = {id = "talent:toggle", rect = rTog} -- 567
							local ____self_portraitModalPills_21 = self.portraitModalPills -- 567
							____self_portraitModalPills_21[#____self_portraitModalPills_21 + 1] = { -- 568
								id = "talent:toggle", -- 568
								rect = rTog, -- 568
								label = "收束看地形", -- 568
								accent = "silk", -- 568
								highlighted = false -- 568
							} -- 568
						end -- 568
					end -- 568
				end -- 568
			end -- 568
		end -- 568
	end -- 568
	if isPlayMode and p ~= nil and not modal and not cutsceneBlocking then -- 568
		prompt = deriveWorldPrompt(p) -- 576
		if prompt ~= nil and (string.find(prompt.keyTag, "E", nil, true) or 0) - 1 >= 0 and params.cam ~= nil and params.assistHintsEnabled then -- 576
			local keyW = math.max( -- 579
				24, -- 579
				visualTextWidth(prompt.keyTag, 15) + 16 -- 579
			) -- 579
			local labelW = visualTextWidth(prompt.label, 15) -- 580
			local pillW = keyW + labelW + 24 -- 581
			local padX = math.max(115, pillW * 0.5 + 24) -- 582
			local point = params.cam:worldToScreen(prompt.x, prompt.y) -- 583
			local sxUi = math.max( -- 584
				padX + vp.safeUi.left, -- 584
				math.min(vp.uiW - padX - vp.safeUi.right, point.x / vp.uiScale) -- 584
			) -- 584
			local syUi = math.max( -- 585
				96 + vp.safeUi.bottom, -- 585
				math.min(vp.uiH - 110 - vp.safeUi.top, point.y / vp.uiScale) -- 585
			) -- 585
			local vx = vp.stageX + (sxUi - pillW * 0.5 - 12) * vp.uiScale -- 586
			local vy = vp.stageY + (syUi - 22) * vp.uiScale -- 587
			rectZones[#rectZones + 1] = { -- 588
				id = "worldPrompt", -- 589
				rect = Rect(vx / overlayScale, vy / overlayScale, (pillW + 24) * vp.uiScale / overlayScale, 44 * vp.uiScale / overlayScale) -- 590
			} -- 590
		end -- 590
	end -- 590
	if isPlayMode and p ~= nil and not p.paused and not modal and params.modeLocked == true and not overlayActive and params.hudPauseBox ~= nil and params.hudPauseBox.width > 0 then -- 590
		local b = params.hudPauseBox -- 602
		rectZones[#rectZones + 1] = { -- 603
			id = "emergencyPause", -- 604
			rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 605
		} -- 605
	end -- 605
	if isPlayMode and p ~= nil and not p.paused and overlayActive and not isPortrait and p.room.key == "tower" and p.phase == "tower-end" and p:towerEndReady() then -- 605
		local cx = ovW * 0.5 -- 616
		local cy = safeB + 46 -- 617
		buttons[#buttons + 1] = { -- 618
			id = "nav_confirm", -- 619
			x = cx, -- 620
			y = cy, -- 621
			r = 26, -- 622
			shape = "pill", -- 623
			rect = Rect(cx - 88, cy - 22, 176, 44), -- 624
			label = "继续 · 归程", -- 625
			accent = "amber", -- 626
			active = false, -- 627
			highlighted = true, -- 628
			progress = 0, -- 629
			dimmed = false -- 630
		} -- 630
	end -- 630
	if overlayActive and gameplayActive and p ~= nil and not modal and not cutsceneBlocking then -- 630
		local interactMeta = deriveInteractActionMeta( -- 636
			p, -- 636
			prompt or deriveWorldPrompt(p), -- 636
			cartNearby, -- 636
			router.cartGripLatched -- 636
		) -- 636
		local nearLedge = isNearLowLedgeForButton(p) -- 637
		if isPortrait and pDel ~= nil and pGeom ~= nil then -- 637
			bottleCancelCenter = pDel:pushActionButtons( -- 640
				buttons, -- 641
				vp, -- 641
				ovW, -- 641
				safeR, -- 641
				safeB, -- 641
				pGeom, -- 641
				sc, -- 641
				p, -- 642
				isPlayMode, -- 642
				canBottleAim, -- 642
				nearLedge, -- 642
				interactMeta, -- 642
				router -- 642
			) -- 642
			if not p.childMode and not peacefulRoom and not gateWait then -- 642
				local tac = p:getTacticalItemAction() -- 645
				if tac ~= nil then -- 645
					local u = pGeom.unitPortrait * sc -- 647
					local pw = math.floor(76 * u + 0.5) -- 648
					local ph = math.floor(32 * u + 0.5) -- 649
					local rightX = ovW - safeR - math.floor(64 * u + 0.5) -- 650
					local bottomY = math.max( -- 651
						safeB + math.floor(68 * u + 0.5), -- 651
						deckHOv * 0.36 -- 651
					) -- 651
					local tx = rightX - math.floor(166 * u + 0.5) -- 652
					local ty = bottomY + math.floor(56 * u + 0.5) -- 653
					local tr = Rect(tx - pw * 0.5, ty - ph * 0.5, pw, ph) -- 654
					rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr} -- 655
					self.tacticalPill = { -- 656
						rect = tr, -- 657
						label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""), -- 658
						accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber" -- 659
					} -- 659
				end -- 659
			end -- 659
		else -- 659
			local rightX = ovW - safeR - 92 * sc -- 664
			local bottomY = safeB + 110 * sc -- 665
			bottleCancelCenter = {x = rightX - 186 * sc, y = bottomY + 126 * sc, r = 42 * sc} -- 666
			fireCancelCenter = {x = rightX - 196 * sc, y = bottomY + 136 * sc, r = 38 * sc} -- 667
			local fireVis = router:getFireStickVisual() -- 668
			local inLowCeiling = isInLowArch(p) -- 669
			if gateWait then -- 669
				local ____temp_23 = ovW * 0.5 -- 674
				local ____temp_24 = safeB + 82 * sc -- 675
				local ____temp_25 = 50 * sc -- 676
				local ____interactMeta_label_26 = interactMeta.label -- 677
				local ____temp_22 -- 678
				if interactMeta.subLabel ~= "" then -- 678
					____temp_22 = interactMeta.subLabel -- 678
				else -- 678
					____temp_22 = "按住不放" -- 678
				end -- 678
				buttons[#buttons + 1] = { -- 672
					id = "interact", -- 673
					x = ____temp_23, -- 674
					y = ____temp_24, -- 675
					r = ____temp_25, -- 676
					label = ____interactMeta_label_26, -- 677
					subLabel = ____temp_22, -- 678
					accent = "amber", -- 679
					active = router:isButtonHeld("interact"), -- 680
					highlighted = true, -- 681
					progress = interactMeta.progress, -- 682
					dimmed = false -- 683
				} -- 683
			elseif not p.childMode then -- 683
				if not peacefulRoom then -- 683
					buttons[#buttons + 1] = { -- 687
						id = "fire", -- 688
						x = rightX, -- 689
						y = bottomY + 12 * sc, -- 690
						r = 44 * sc, -- 691
						label = fireVis.dragging and (fireVis.cancelHover and "松手取消" or "松手射") or "开火", -- 692
						subLabel = fireVis.dragging and "" or "拖瞄", -- 693
						accent = "rouge", -- 694
						active = router:isButtonHeld("fire"), -- 695
						highlighted = p.reloadPendingEffect ~= "", -- 696
						progress = 0, -- 697
						dimmed = p.gripping -- 698
					} -- 698
				end -- 698
				if not peacefulRoom or p.phase ~= "tower-end" then -- 698
					buttons[#buttons + 1] = { -- 702
						id = "jump", -- 703
						x = peacefulRoom and rightX or rightX - 118 * sc, -- 704
						y = peacefulRoom and bottomY + 10 * sc or bottomY - 12 * sc, -- 705
						r = 33 * sc, -- 706
						label = nearLedge and "翻越" or (peacefulRoom and "跳跃" or "翻滚"), -- 707
						accent = "cyan", -- 708
						active = router:isButtonHeld("jump"), -- 709
						highlighted = nearLedge, -- 710
						progress = 0, -- 711
						dimmed = p.gripping -- 712
					} -- 712
				end -- 712
				if not peacefulRoom then -- 712
					buttons[#buttons + 1] = { -- 716
						id = "cover", -- 717
						x = rightX - 122 * sc, -- 718
						y = bottomY + 92 * sc, -- 719
						r = 31 * sc, -- 720
						label = router.coverToggled and "离掩" or "掩体", -- 721
						accent = "cyan", -- 722
						active = router.coverToggled, -- 723
						highlighted = p.coverNear and not router.coverToggled, -- 724
						progress = 0, -- 725
						dimmed = not p.coverNear and not router.coverToggled -- 726
					} -- 726
				end -- 726
				buttons[#buttons + 1] = { -- 729
					id = "interact", -- 730
					x = rightX - 8 * sc, -- 731
					y = bottomY + 126 * sc, -- 732
					r = 36 * sc, -- 733
					label = interactMeta.label, -- 734
					subLabel = interactMeta.subLabel, -- 735
					accent = interactMeta.urgent and "rouge" or "amber", -- 736
					active = router:isButtonHeld("interact"), -- 737
					highlighted = interactMeta.available, -- 738
					progress = interactMeta.progress, -- 739
					dimmed = not interactMeta.available -- 740
				} -- 740
				local ____temp_29 = isPlayMode and not peacefulRoom -- 742
				if ____temp_29 then -- 742
					local ____opt_27 = p.room.campaign -- 742
					____temp_29 = (____opt_27 and ____opt_27.reloadPuzzle) == true -- 742
				end -- 742
				if ____temp_29 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 742
					buttons[#buttons + 1] = { -- 744
						id = "flare", -- 745
						x = rightX - 208 * sc, -- 746
						y = bottomY + 10 * sc, -- 747
						r = 28 * sc, -- 748
						label = "换弹", -- 749
						accent = "amber", -- 750
						active = false, -- 751
						highlighted = false, -- 752
						progress = 0, -- 753
						dimmed = p.gripping -- 754
					} -- 754
				end -- 754
				if isPlayMode and p.archive.artifactOwned then -- 754
					local eq = p.equippedWeapon == "time_shuttler" -- 758
					local aw = 68 * sc -- 759
					local ah = 34 * sc -- 760
					local ax = rightX - 206 * sc -- 761
					local ay = bottomY + 92 * sc -- 762
					buttons[#buttons + 1] = { -- 763
						id = "artifact", -- 764
						x = ax, -- 765
						y = ay, -- 766
						r = 24 * sc, -- 767
						shape = "pill", -- 768
						rect = Rect(ax - aw * 0.5, ay - ah * 0.5, aw, ah), -- 769
						label = eq and "收器" or "穿梭", -- 770
						accent = "amber", -- 771
						active = eq, -- 772
						highlighted = eq, -- 773
						progress = 0, -- 774
						dimmed = false -- 775
					} -- 775
				end -- 775
				if isPlayMode and not peacefulRoom then -- 775
					local tac = p:getTacticalItemAction() -- 780
					if tac ~= nil then -- 780
						local tw = 86 * sc -- 782
						local th = 36 * sc -- 783
						local tx = rightX - 206 * sc -- 784
						local ty = bottomY + 138 * sc -- 785
						local tr = Rect(tx - tw * 0.5, ty - th * 0.5, tw, th) -- 786
						rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr} -- 787
						self.tacticalPill = { -- 788
							rect = tr, -- 789
							label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""), -- 790
							accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber" -- 791
						} -- 791
					end -- 791
				end -- 791
			else -- 791
				buttons[#buttons + 1] = { -- 796
					id = "jump", -- 797
					x = rightX, -- 798
					y = bottomY + 12 * sc, -- 799
					r = 38 * sc, -- 800
					label = "跳跃", -- 801
					accent = "amber", -- 802
					active = router:isButtonHeld("jump"), -- 803
					highlighted = false, -- 804
					progress = 0, -- 805
					dimmed = p.gripping or inLowCeiling -- 806
				} -- 806
				buttons[#buttons + 1] = { -- 808
					id = "crouch", -- 809
					x = rightX - 110 * sc, -- 810
					y = bottomY - 8 * sc, -- 811
					r = 34 * sc, -- 812
					label = router.crouchToggled and "起身" or "蹲伏", -- 813
					accent = "emerald", -- 814
					active = router.crouchToggled or p.player.crouch, -- 815
					highlighted = p.scavChase and not p.player.crouch or router.crouchToggled and not inLowCeiling, -- 816
					progress = 0, -- 817
					dimmed = false -- 818
				} -- 818
				buttons[#buttons + 1] = { -- 820
					id = "cover", -- 821
					x = rightX - 202 * sc, -- 822
					y = bottomY - 14 * sc, -- 823
					r = 29 * sc, -- 824
					label = router.slowToggled and "常步" or "轻步", -- 825
					accent = "silk", -- 826
					active = router.slowToggled, -- 827
					highlighted = false, -- 828
					progress = 0, -- 829
					dimmed = false -- 830
				} -- 830
				buttons[#buttons + 1] = { -- 832
					id = "interact", -- 833
					x = rightX - 10 * sc, -- 834
					y = bottomY + 118 * sc, -- 835
					r = 36 * sc, -- 836
					label = interactMeta.label, -- 837
					subLabel = interactMeta.subLabel, -- 838
					accent = interactMeta.urgent and "rouge" or "amber", -- 839
					active = router:isButtonHeld("interact"), -- 840
					highlighted = interactMeta.available, -- 841
					progress = interactMeta.progress, -- 842
					dimmed = not interactMeta.available -- 843
				} -- 843
				if canBottleAim then -- 843
					buttons[#buttons + 1] = { -- 846
						id = "bottle", -- 847
						x = rightX - 116 * sc, -- 848
						y = bottomY + 98 * sc, -- 849
						r = 38 * sc, -- 850
						label = "投瓶", -- 851
						subLabel = "拖瞄", -- 852
						accent = "amber", -- 853
						active = router:isButtonHeld("bottle"), -- 854
						highlighted = true, -- 855
						progress = math.min(1, p.aimHold / 0.12), -- 856
						dimmed = false -- 857
					} -- 857
				end -- 857
			end -- 857
		end -- 857
	end -- 857
	local enemyTargets -- 865
	if params.enemyTargets ~= nil then -- 865
		enemyTargets = params.enemyTargets -- 867
	elseif canShoot and router.settings.aimAssist and p ~= nil then -- 867
		enemyTargets = collectAimTargets(p, params.cam, vp.stageW, vp.stageH) -- 869
	else -- 869
		enemyTargets = {} -- 871
	end -- 871
	local muzzle = p ~= nil and projectMuzzle(p, params.cam) or nil -- 874
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 875
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 876
	local ctx = { -- 878
		viewport = vp, -- 879
		overlayScale = overlayScale, -- 880
		overlayActive = overlayActive, -- 881
		activeInputMode = params.activeInputMode or "touch", -- 882
		modeLocked = params.modeLocked == true, -- 883
		inMenuScreen = params.inMenuScreen == true, -- 884
		allowAutoGameplayTouch = params.allowAutoGameplayTouch, -- 885
		allowMouseOnOverlay = params.allowMouseOnOverlay, -- 886
		modal = modal, -- 887
		gameplayActive = gameplayActive, -- 888
		cutsceneBlocking = cutsceneBlocking, -- 889
		childMode = p ~= nil and p.childMode, -- 890
		allowDepth = allowDepth, -- 891
		canShoot = canShoot, -- 892
		canBottleAim = canBottleAim, -- 893
		cartNearby = cartNearby, -- 894
		cartGripping = p ~= nil and p.gripping, -- 895
		cartUsesToggle = p ~= nil and p.room.key == "c2-granary", -- 896
		coverNear = p ~= nil and p.coverNear, -- 897
		playerRolling = p ~= nil and p.player.rollT > 0, -- 898
		inLowArch = p ~= nil and isInLowArch(p), -- 899
		inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end", -- 900
		playerFacing = p ~= nil and p.player.facing or 1, -- 901
		playerScreenX = playerScreenX, -- 902
		playerScreenY = playerScreenY, -- 903
		enemyTargets = enemyTargets, -- 904
		stickZoneMaxX = stickZoneMaxX, -- 905
		stickZoneMaxY = stickZoneMaxY, -- 906
		stickDefaultX = stickDefaultX, -- 907
		stickDefaultY = stickDefaultY, -- 908
		stickMaxR = stickMaxR, -- 909
		stickFixedOrigin = isPortrait, -- 910
		buttons = buttons, -- 911
		rectZones = rectZones, -- 912
		bottleCancelCenter = bottleCancelCenter, -- 913
		fireCancelCenter = fireCancelCenter, -- 914
		portraitReloadPad = portraitReloadPad -- 915
	} -- 915
	self.lastContext = ctx -- 918
	router:setFrameContext(ctx, params.dt) -- 919
	return ctx -- 920
end -- 263
function TouchControls.prototype.render(self, router) -- 923
	local ctx = self.lastContext -- 924
	local pDel = self.portraitDelegate -- 925
	local portraitVisible = pDel ~= nil and ctx ~= nil and ctx.viewport.isPortrait -- 926
	local visible = ctx ~= nil and (ctx.overlayActive or portraitVisible) -- 927
	if not visible then -- 927
		if not self.hasDrawn then -- 927
			return -- 931
		end -- 931
		local ____opt_34 = self.deckDraw -- 931
		if ____opt_34 ~= nil then -- 931
			____opt_34:clear() -- 933
		end -- 933
		self.padDraw:clear() -- 934
		self.padInkDraw:clear() -- 935
		self.padGlow:clear() -- 936
		self.padArt:beginFrame() -- 937
		self.padArt:endFrame() -- 938
		self.texts:hideAll() -- 939
		self.hasDrawn = false -- 940
		return -- 941
	end -- 941
	self.hasDrawn = true -- 944
	local ____opt_36 = self.deckDraw -- 944
	if ____opt_36 ~= nil then -- 944
		____opt_36:clear() -- 945
	end -- 945
	self.padDraw:clear() -- 946
	self.padInkDraw:clear() -- 947
	self.padGlow:clear() -- 948
	self.padArt:beginFrame() -- 949
	self.texts:beginFrame() -- 950
	local vp = ctx.viewport -- 952
	local sc = math.max(0.25, ctx.overlayScale) -- 953
	self.overlayRoot.scaleX = sc -- 954
	self.overlayRoot.scaleY = sc -- 955
	local ovW = vp.fullW / sc -- 957
	local ovH = vp.fullH / sc -- 958
	local baseAlpha = router.settings.touchOpacity -- 959
	if portraitVisible and pDel ~= nil and self.deckDraw ~= nil then -- 959
		pDel:drawFrame( -- 962
			self.deckDraw, -- 962
			self.padInkDraw, -- 962
			self.texts, -- 962
			ctx, -- 962
			self.lastPlay, -- 962
			ovW, -- 962
			ovH -- 962
		) -- 962
	end -- 962
	if not ctx.overlayActive then -- 962
		self.padArt:endFrame() -- 966
		self.texts:endFrame() -- 967
		return -- 968
	end -- 968
	if portraitVisible and ctx.cutsceneBlocking and ctx.inTowerEnd and not ctx.modal and self.lastPlay ~= nil and self.lastPlay:towerEndReady() then -- 968
		local rx = ovW * 0.5 -- 974
		local ry = math.max(vp.safe.bottom / sc + 54, vp.deckH / sc * 0.5) -- 975
		drawSilkVeil( -- 976
			self.padDraw, -- 976
			self.padArt, -- 976
			"touch_restart_veil", -- 976
			rx, -- 976
			ry, -- 976
			230, -- 976
			36, -- 976
			PALETTE.inkWash, -- 976
			0.78 * baseAlpha, -- 976
			1 -- 976
		) -- 976
		drawHairline( -- 977
			self.padInkDraw, -- 977
			self.padArt, -- 977
			"touch_restart_line", -- 977
			rx, -- 977
			ry + 16, -- 977
			180, -- 977
			PALETTE.amber, -- 977
			0.52 * baseAlpha, -- 977
			true, -- 977
			2 -- 977
		) -- 977
		self.texts:put( -- 978
			"xs", -- 978
			"轻触屏幕再次启程", -- 978
			rx, -- 978
			ry, -- 978
			toColor(PALETTE.amberCore), -- 978
			0.5, -- 978
			0.5, -- 978
			"Center", -- 978
			1.6, -- 978
			0.94, -- 978
			0.08 -- 978
		) -- 978
	end -- 978
	if ctx.gameplayActive and not ctx.modal and not ctx.cutsceneBlocking and ctx.stickZoneMaxX > 0 then -- 978
		self:drawStick(router, ctx, baseAlpha) -- 982
	end -- 982
	self:drawPortraitStoryTalentCards(baseAlpha) -- 985
	self:drawPortraitReloadPad(baseAlpha) -- 986
	self:drawPortraitCraftCards(baseAlpha) -- 987
	self:drawPortraitModalPills(baseAlpha) -- 988
	self:drawTacticalPill(baseAlpha) -- 989
	self:drawButtons(router, ctx, baseAlpha) -- 990
	local bottleDrag = router:getBottleDragVisual() -- 992
	local fireDrag = router:getFireStickVisual() -- 993
	local showCancel = bottleDrag.active or fireDrag.dragging or fireDrag.stageAiming -- 994
	if showCancel then -- 994
		local cx = bottleDrag.active and bottleDrag.cancelX or fireDrag.cancelX -- 996
		local cy = bottleDrag.active and bottleDrag.cancelY or fireDrag.cancelY -- 997
		local cr = bottleDrag.active and bottleDrag.cancelR or fireDrag.cancelR -- 998
		local ____bottleDrag_active_38 -- 999
		if bottleDrag.active then -- 999
			____bottleDrag_active_38 = bottleDrag.cancelHover -- 999
		else -- 999
			____bottleDrag_active_38 = fireDrag.cancelHover -- 999
		end -- 999
		local hot = ____bottleDrag_active_38 -- 999
		fillCirclePoly( -- 1000
			self.padDraw, -- 1001
			cx, -- 1002
			cy, -- 1003
			cr, -- 1004
			toColor(hot and PALETTE.crimsonDeep or PALETTE.inkWash, hot and 225 or 175), -- 1005
			0, -- 1006
			nil, -- 1007
			22 -- 1008
		) -- 1008
		drawRingArc( -- 1010
			self.padInkDraw, -- 1010
			cx, -- 1010
			cy, -- 1010
			cr, -- 1010
			0, -- 1010
			TWO_PI, -- 1010
			hot and 2.2 or 1.3, -- 1010
			toColor(hot and PALETTE.crimsonCore or PALETTE.rouge, hot and 245 or 185), -- 1010
			22 -- 1010
		) -- 1010
		self.texts:put( -- 1011
			"xs", -- 1011
			hot and "松手取消" or "拖此取消", -- 1011
			cx, -- 1011
			cy, -- 1011
			toColor(hot and PALETTE.crimsonCore or PALETTE.textBright), -- 1011
			0.5, -- 1011
			0.5, -- 1011
			"Center", -- 1011
			0.8, -- 1011
			0.96, -- 1011
			0.08 -- 1011
		) -- 1011
	end -- 1011
	self.padArt:endFrame() -- 1014
	self.texts:endFrame() -- 1015
end -- 923
function TouchControls.prototype.drawStick(self, router, ctx, baseAlpha) -- 1018
	local stick = router:getStickVisual() -- 1019
	local stickAlpha = stick.active and math.min(1, baseAlpha + 0.16) or (ctx.viewport.isPortrait and math.min(0.95, baseAlpha * 0.92) or baseAlpha * 0.72) -- 1020
	local ringCol = stick.active and PALETTE.textBright or PALETTE.silkDim -- 1023
	fillCirclePoly( -- 1025
		self.padDraw, -- 1026
		stick.originX, -- 1027
		stick.originY, -- 1028
		stick.radius, -- 1029
		toColor(PALETTE.inkWash, (stick.active and 118 or 78) * stickAlpha), -- 1030
		0, -- 1031
		nil, -- 1032
		28 -- 1033
	) -- 1033
	drawRingArc( -- 1035
		self.padInkDraw, -- 1035
		stick.originX, -- 1035
		stick.originY, -- 1035
		stick.radius, -- 1035
		0, -- 1035
		TWO_PI, -- 1035
		stick.active and 1.5 or 1, -- 1035
		toColor(ringCol, 168 * stickAlpha), -- 1035
		28 -- 1035
	) -- 1035
	if stick.allowDepth then -- 1035
		local dOff = stick.radius - 10 -- 1038
		self.padInkDraw:drawDot( -- 1039
			Vec2(stick.originX, stick.originY + dOff), -- 1039
			2.1, -- 1039
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 1039
		) -- 1039
		self.padInkDraw:drawDot( -- 1040
			Vec2(stick.originX, stick.originY - dOff), -- 1040
			2.1, -- 1040
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 1040
		) -- 1040
		self.padInkDraw:drawDot( -- 1041
			Vec2(stick.originX - dOff, stick.originY), -- 1041
			2.1, -- 1041
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 1041
		) -- 1041
		self.padInkDraw:drawDot( -- 1042
			Vec2(stick.originX + dOff, stick.originY), -- 1042
			2.1, -- 1042
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 1042
		) -- 1042
	end -- 1042
	if ctx.childMode then -- 1042
		drawRingArc( -- 1045
			self.padInkDraw, -- 1046
			stick.originX, -- 1047
			stick.originY, -- 1048
			stick.radius * 0.64, -- 1049
			0, -- 1050
			TWO_PI, -- 1051
			0.95, -- 1052
			toColor(stick.slowZone and PALETTE.emerald or PALETTE.silkDim, (stick.slowZone and 220 or 105) * stickAlpha), -- 1053
			20 -- 1054
		) -- 1054
	end -- 1054
	local knobR = math.max(16, stick.radius * 0.36) -- 1058
	local knobAccent = stick.slowZone and PALETTE.emerald or (ctx.childMode and PALETTE.amber or PALETTE.cyan) -- 1059
	if stick.active then -- 1059
		fillRadialGlow( -- 1061
			self.padGlow, -- 1061
			stick.knobX, -- 1061
			stick.knobY, -- 1061
			knobR * 1.45, -- 1061
			knobR * 1.45, -- 1061
			toColor(knobAccent, 48 * stickAlpha), -- 1061
			Color(0, 0, 0, 0), -- 1061
			12 -- 1061
		) -- 1061
	end -- 1061
	fillCirclePoly( -- 1063
		self.padDraw, -- 1064
		stick.knobX, -- 1065
		stick.knobY, -- 1066
		knobR, -- 1067
		toColor(PALETTE.panelBgDeep, (stick.active and 215 or 155) * stickAlpha), -- 1068
		1.3, -- 1069
		toColor(stick.active and knobAccent or PALETTE.silkLine, 210 * stickAlpha), -- 1070
		22 -- 1071
	) -- 1071
	drawBlossomDot( -- 1073
		self.padInkDraw, -- 1073
		self.padArt, -- 1073
		"touch_stick_dot", -- 1073
		stick.knobX, -- 1073
		stick.knobY, -- 1073
		stick.active and 11 or 7, -- 1073
		knobAccent, -- 1073
		0.85 * stickAlpha, -- 1073
		4 -- 1073
	) -- 1073
	if stick.slowZone then -- 1073
		self.texts:put( -- 1075
			"xs", -- 1075
			"轻步", -- 1075
			stick.originX, -- 1075
			stick.originY + stick.radius + 14, -- 1075
			toColor(PALETTE.emerald), -- 1075
			0.5, -- 1075
			0.5, -- 1075
			"Center", -- 1075
			1, -- 1075
			0.9, -- 1075
			0.08 -- 1075
		) -- 1075
	end -- 1075
end -- 1018
function TouchControls.prototype.drawButtons(self, router, ctx, baseAlpha) -- 1079
	local bottleDrag = router:getBottleDragVisual() -- 1080
	local fireStick = router:getFireStickVisual() -- 1081
	local fontKind = ctx.viewport.isPortrait and "xs" or "sm" -- 1082
	local i = 0 -- 1084
	do -- 1084
		i = 0 -- 1085
		while i < #ctx.buttons do -- 1085
			do -- 1085
				local b = ctx.buttons[i + 1] -- 1086
				local bAlpha = baseAlpha * (b.dimmed and 0.42 or ((b.active or b.highlighted) and 1 or 0.84)) -- 1087
				if bottleDrag.active and b.id ~= "bottle" and b.shape ~= "pill" then -- 1087
					bAlpha = bAlpha * 0.25 -- 1089
				end -- 1089
				local col = accentPalette(b.accent) -- 1091
				local core = accentCore(b.accent) -- 1092
				local breathe = b.highlighted and 0.86 + 0.14 * math.sin(self.time * 4.2) or 1 -- 1093
				if b.shape == "pill" and b.rect ~= nil then -- 1093
					local r = b.rect -- 1096
					local fillCol = b.active and toColor(col, 110 * bAlpha) or toColor(PALETTE.inkWash, 175 * bAlpha) -- 1097
					self.padDraw:drawRoundedRect( -- 1100
						r, -- 1101
						6, -- 1102
						fillCol, -- 1103
						b.active and 1.4 or 1, -- 1104
						toColor((b.active or b.highlighted) and col or PALETTE.silkLine, 200 * bAlpha) -- 1105
					) -- 1105
					if b.id == "pause" and not ctx.viewport.isPortrait then -- 1105
						local icX = r.x + 22 -- 1108
						local icY = r.y + r.height * 0.5 -- 1109
						drawRingArc( -- 1110
							self.padInkDraw, -- 1110
							icX, -- 1110
							icY, -- 1110
							9, -- 1110
							0, -- 1110
							TWO_PI, -- 1110
							1, -- 1110
							toColor(PALETTE.silkLine, 175 * bAlpha), -- 1110
							16 -- 1110
						) -- 1110
						self.padInkDraw:drawSegment( -- 1111
							Vec2(icX - 2.6, icY - 3.6), -- 1111
							Vec2(icX - 2.6, icY + 3.6), -- 1111
							1.5, -- 1111
							toColor(PALETTE.textBright, 225 * bAlpha) -- 1111
						) -- 1111
						self.padInkDraw:drawSegment( -- 1112
							Vec2(icX + 2.6, icY - 3.6), -- 1112
							Vec2(icX + 2.6, icY + 3.6), -- 1112
							1.5, -- 1112
							toColor(PALETTE.textBright, 225 * bAlpha) -- 1112
						) -- 1112
						self.texts:put( -- 1113
							"xs", -- 1113
							b.label, -- 1113
							r.x + r.width * 0.5 + 10, -- 1113
							icY, -- 1113
							toColor(PALETTE.textBright), -- 1113
							0.5, -- 1113
							0.5, -- 1113
							"Center", -- 1113
							1, -- 1113
							0.94 * bAlpha, -- 1113
							0.08 -- 1113
						) -- 1113
					else -- 1113
						if b.toggle and b.active then -- 1113
							drawDiamond( -- 1116
								self.padInkDraw, -- 1116
								r.x + 11, -- 1116
								r.y + r.height * 0.5, -- 1116
								3.8, -- 1116
								3.8, -- 1116
								toColor(col, 235) -- 1116
							) -- 1116
						end -- 1116
						self.texts:put( -- 1118
							"xs", -- 1119
							b.label, -- 1120
							r.x + r.width * 0.5 + (b.toggle and b.active and 4 or 0), -- 1121
							r.y + r.height * 0.5, -- 1122
							toColor(b.active and core or PALETTE.textBright), -- 1123
							0.5, -- 1124
							0.5, -- 1125
							"Center", -- 1126
							0.6, -- 1127
							math.min(1, bAlpha + 0.08), -- 1128
							0.08 -- 1129
						) -- 1129
					end -- 1129
					goto __continue108 -- 1132
				end -- 1132
				if b.active or b.highlighted then -- 1132
					fillRadialGlow( -- 1136
						self.padGlow, -- 1137
						b.x, -- 1138
						b.y, -- 1139
						b.r * 1.38, -- 1140
						b.r * 1.38, -- 1141
						toColor(col, (b.active and 64 or 36) * bAlpha * breathe), -- 1142
						Color(col.r, col.g, col.b, 0), -- 1143
						12 -- 1144
					) -- 1144
				end -- 1144
				fillCirclePoly( -- 1148
					self.padDraw, -- 1149
					b.x, -- 1150
					b.y, -- 1151
					b.r, -- 1152
					toColor(b.active and PALETTE.inkWarm or PALETTE.inkWash, (b.active and 195 or 142) * bAlpha), -- 1153
					0, -- 1154
					nil, -- 1155
					24 -- 1156
				) -- 1156
				drawRingArc( -- 1158
					self.padInkDraw, -- 1159
					b.x, -- 1160
					b.y, -- 1161
					b.r, -- 1162
					0, -- 1163
					TWO_PI, -- 1164
					b.active and 2 or (b.highlighted and 1.5 or 1.05), -- 1165
					toColor((b.active or b.highlighted) and col or PALETTE.silkDim, (b.active and 235 or 185) * bAlpha), -- 1166
					24 -- 1167
				) -- 1167
				drawRingArc( -- 1169
					self.padInkDraw, -- 1170
					b.x, -- 1171
					b.y, -- 1172
					b.r - 4.2, -- 1173
					0, -- 1174
					TWO_PI, -- 1175
					0.7, -- 1176
					toColor(PALETTE.silkLine, (b.active and 110 or 52) * bAlpha), -- 1177
					20 -- 1178
				) -- 1178
				if b.progress > 0.02 then -- 1178
					drawRingArc( -- 1182
						self.padInkDraw, -- 1183
						b.x, -- 1184
						b.y, -- 1185
						b.r + 4, -- 1186
						HALF_PI, -- 1187
						-TWO_PI * math.min(1, b.progress), -- 1188
						2.6, -- 1189
						toColor(PALETTE.amberCore, 240), -- 1190
						28 -- 1191
					) -- 1191
				end -- 1191
				local hasSub = b.subLabel ~= nil and b.subLabel ~= "" -- 1195
				self.texts:put( -- 1196
					fontKind, -- 1197
					b.label, -- 1198
					b.x, -- 1199
					hasSub and b.y + 6 or b.y, -- 1200
					toColor(b.active and core or (b.dimmed and PALETTE.textDim or PALETTE.textBright)), -- 1201
					0.5, -- 1202
					0.5, -- 1203
					"Center", -- 1204
					0.6, -- 1205
					bAlpha, -- 1206
					0.08 -- 1207
				) -- 1207
				if hasSub and b.subLabel ~= nil then -- 1207
					self.texts:put( -- 1210
						"xs", -- 1211
						b.subLabel, -- 1212
						b.x, -- 1213
						b.y - (ctx.viewport.isPortrait and 11 or 14), -- 1214
						toColor(b.active and core or PALETTE.textDim), -- 1215
						0.5, -- 1216
						0.5, -- 1217
						"Center", -- 1218
						0.4, -- 1219
						bAlpha * 0.85, -- 1220
						0.06 -- 1221
					) -- 1221
				end -- 1221
				if b.id == "fire" and fireStick.active and fireStick.dragging then -- 1221
					self.padInkDraw:drawSegment( -- 1226
						Vec2(fireStick.originX, fireStick.originY), -- 1226
						Vec2(fireStick.knobX, fireStick.knobY), -- 1226
						1.4, -- 1226
						toColor(PALETTE.rouge, 190) -- 1226
					) -- 1226
					fillCirclePoly( -- 1227
						self.padDraw, -- 1227
						fireStick.knobX, -- 1227
						fireStick.knobY, -- 1227
						12, -- 1227
						toColor(PALETTE.rouge, 210), -- 1227
						1.2, -- 1227
						toColor(PALETTE.crimsonCore, 240), -- 1227
						16 -- 1227
					) -- 1227
				end -- 1227
			end -- 1227
			::__continue108:: -- 1227
			i = i + 1 -- 1085
		end -- 1085
	end -- 1085
end -- 1079
function TouchControls.prototype.drawPortraitStoryTalentCards(self, alpha) -- 1232
	local i = 0 -- 1233
	do -- 1233
		i = 0 -- 1234
		while i < #self.portraitTalentCards do -- 1234
			local card = self.portraitTalentCards[i + 1] -- 1235
			local meta = resolveTalentVisual(card.id) -- 1236
			local catalog = TALENT_CATALOG[card.id] -- 1237
			local r = card.rect -- 1238
			local cx = r.x + r.width * 0.5 -- 1239
			local cy = r.y + r.height * 0.5 -- 1240
			self.padDraw:drawRoundedRect( -- 1241
				r, -- 1242
				6, -- 1243
				toColor( -- 1244
					PALETTE.panelBgDeep, -- 1244
					math.floor(236 * alpha + 0.5) -- 1244
				), -- 1244
				1.3, -- 1245
				toColor( -- 1246
					meta.accent, -- 1246
					math.floor(220 * alpha + 0.5) -- 1246
				) -- 1246
			) -- 1246
			if card.tall then -- 1246
				local topY = r.y + r.height - 20 -- 1249
				drawTalentGlyph( -- 1250
					self.padInkDraw, -- 1250
					r.x + 17, -- 1250
					topY, -- 1250
					8.5, -- 1250
					card.id, -- 1250
					meta.accent, -- 1250
					math.min(1, alpha + 0.1), -- 1250
					meta.accentCore -- 1250
				) -- 1250
				self.texts:put( -- 1251
					"xs", -- 1252
					(meta.title .. "·") .. meta.category, -- 1253
					r.x + 30, -- 1254
					topY, -- 1255
					toColor(PALETTE.textBright), -- 1256
					0, -- 1257
					0.5, -- 1258
					"Left", -- 1259
					0.4, -- 1260
					math.min(1, alpha + 0.14), -- 1261
					0.06 -- 1262
				) -- 1262
				local desc = catalog and catalog.shortDesc or (talentNames[card.id] or "行军备策") -- 1264
				self.texts:put( -- 1265
					"xs", -- 1266
					desc, -- 1267
					cx, -- 1268
					cy + 2, -- 1269
					toColor(meta.accentCore), -- 1270
					0.5, -- 1271
					0.5, -- 1272
					"Center", -- 1273
					0.2, -- 1274
					math.min(1, alpha + 0.1), -- 1275
					0.05 -- 1276
				) -- 1276
				self.texts:put( -- 1278
					"xs", -- 1279
					"轻触落印", -- 1280
					cx, -- 1281
					r.y + 16, -- 1282
					toColor(PALETTE.amberCore), -- 1283
					0.5, -- 1284
					0.5, -- 1285
					"Center", -- 1286
					0.6, -- 1287
					math.min(1, alpha + 0.12), -- 1288
					0.06 -- 1289
				) -- 1289
			else -- 1289
				drawTalentGlyph( -- 1292
					self.padInkDraw, -- 1292
					r.x + 17, -- 1292
					cy, -- 1292
					8.5, -- 1292
					card.id, -- 1292
					meta.accent, -- 1292
					math.min(1, alpha + 0.1), -- 1292
					meta.accentCore -- 1292
				) -- 1292
				self.texts:put( -- 1293
					"xs", -- 1294
					meta.title .. " · 落印", -- 1295
					r.x + 31, -- 1296
					cy, -- 1297
					toColor(meta.accentCore), -- 1298
					0, -- 1299
					0.5, -- 1300
					"Left", -- 1301
					0.4, -- 1302
					math.min(1, alpha + 0.12), -- 1303
					0.08 -- 1304
				) -- 1304
			end -- 1304
			i = i + 1 -- 1234
		end -- 1234
	end -- 1234
end -- 1232
function TouchControls.prototype.drawPortraitReloadPad(self, alpha) -- 1310
	local pad = self.portraitReloadPadVis -- 1311
	if pad == nil then -- 1311
		return -- 1312
	end -- 1312
	self.padDraw:drawRoundedRect( -- 1313
		pad.rect, -- 1314
		10, -- 1315
		toColor( -- 1316
			PALETTE.inkWash, -- 1316
			math.floor(218 * alpha + 0.5) -- 1316
		), -- 1316
		1.2, -- 1317
		toColor( -- 1318
			PALETTE.amberDim, -- 1318
			math.floor(190 * alpha + 0.5) -- 1318
		) -- 1318
	) -- 1318
	local function nodePos(idx) -- 1320
		local col = idx % 3 -- 1321
		local row = math.floor(idx / 3) -- 1322
		return {x = pad.cx + (col - 1) * pad.step, y = pad.cy + (row - 1) * pad.step} -- 1323
	end -- 1320
	local i = 0 -- 1325
	do -- 1325
		i = 0 -- 1326
		while i < 3 do -- 1326
			local hA = nodePos(i * 3) -- 1327
			local hB = nodePos(i * 3 + 2) -- 1328
			self.padInkDraw:drawSegment( -- 1329
				Vec2(hA.x, hA.y), -- 1329
				Vec2(hB.x, hB.y), -- 1329
				0.9, -- 1329
				toColor(PALETTE.silkDim, 110 * alpha) -- 1329
			) -- 1329
			local vA = nodePos(i) -- 1330
			local vB = nodePos(6 + i) -- 1331
			self.padInkDraw:drawSegment( -- 1332
				Vec2(vA.x, vA.y), -- 1332
				Vec2(vB.x, vB.y), -- 1332
				0.9, -- 1332
				toColor(PALETTE.silkDim, 110 * alpha) -- 1332
			) -- 1332
			i = i + 1 -- 1326
		end -- 1326
	end -- 1326
	do -- 1326
		i = 0 -- 1334
		while i < #pad.path - 1 do -- 1334
			local a = nodePos(pad.path[i + 1]) -- 1335
			local b = nodePos(pad.path[i + 1 + 1]) -- 1336
			self.padInkDraw:drawSegment( -- 1337
				Vec2(a.x, a.y), -- 1337
				Vec2(b.x, b.y), -- 1337
				3.4, -- 1337
				toColor(PALETTE.amberCore, 235 * alpha) -- 1337
			) -- 1337
			i = i + 1 -- 1334
		end -- 1334
	end -- 1334
	do -- 1334
		i = 0 -- 1339
		while i < 9 do -- 1339
			local pt = nodePos(i) -- 1340
			local inPath = __TS__ArrayIndexOf(pad.path, i) >= 0 -- 1341
			local isStart = i == 0 -- 1342
			local isTarget = i == 8 -- 1343
			local isBell = i == 4 -- 1344
			local isLamp = i == 2 -- 1345
			local r = (isStart or isTarget or isBell or isLamp) and 16 or 11 -- 1346
			local col = isBell and PALETTE.rouge or (isLamp and PALETTE.amberCore or (isTarget and PALETTE.cyanCore or PALETTE.textBright)) -- 1347
			fillCirclePoly( -- 1348
				self.padDraw, -- 1349
				pt.x, -- 1350
				pt.y, -- 1351
				r, -- 1352
				toColor(inPath and col or PALETTE.panelBgDeep, (inPath and 215 or 180) * alpha), -- 1353
				1.4, -- 1354
				toColor(col, (inPath and 245 or 170) * alpha), -- 1355
				16 -- 1356
			) -- 1356
			local tag = isStart and "起" or (isTarget and "终" or (isBell and "铃" or (isLamp and "灯" or ""))) -- 1358
			if tag ~= "" then -- 1358
				self.texts:put( -- 1360
					"xs", -- 1360
					tag, -- 1360
					pt.x, -- 1360
					pt.y, -- 1360
					toColor(inPath and PALETTE.inkVoid or col), -- 1360
					0.5, -- 1360
					0.5, -- 1360
					"Center", -- 1360
					0.4, -- 1360
					0.96, -- 1360
					0.06 -- 1360
				) -- 1360
			end -- 1360
			i = i + 1 -- 1339
		end -- 1339
	end -- 1339
end -- 1310
function TouchControls.prototype.drawPortraitCraftCards(self, alpha) -- 1365
	local i = 0 -- 1366
	do -- 1366
		i = 0 -- 1367
		while i < #self.portraitCraftCards do -- 1367
			local c = self.portraitCraftCards[i + 1] -- 1368
			local r = c.rect -- 1369
			local cx = r.x + r.width * 0.5 -- 1370
			local accent = c.selected and PALETTE.amberCore or (c.canCraft and PALETTE.cyan or PALETTE.silkDim) -- 1371
			self.padDraw:drawRoundedRect( -- 1372
				r, -- 1373
				6, -- 1374
				toColor( -- 1375
					c.selected and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 1375
					math.floor((c.selected and 242 or 216) * alpha + 0.5) -- 1375
				), -- 1375
				c.selected and 1.8 or 1, -- 1376
				toColor( -- 1377
					accent, -- 1377
					math.floor((c.selected and 240 or 165) * alpha + 0.5) -- 1377
				) -- 1377
			) -- 1377
			self.texts:put( -- 1379
				"xs", -- 1379
				c.title, -- 1379
				cx, -- 1379
				r.y + r.height - 18, -- 1379
				toColor(PALETTE.textBright), -- 1379
				0.5, -- 1379
				0.5, -- 1379
				"Center", -- 1379
				0.8, -- 1379
				0.96, -- 1379
				0.06 -- 1379
			) -- 1379
			self.texts:put( -- 1380
				"xs", -- 1380
				c.sub, -- 1380
				cx, -- 1380
				r.y + r.height * 0.5, -- 1380
				toColor(PALETTE.amberCore), -- 1380
				0.5, -- 1380
				0.5, -- 1380
				"Center", -- 1380
				0.4, -- 1380
				0.9, -- 1380
				0.05 -- 1380
			) -- 1380
			local foot = c.equipped and "已佩" or (c.crafted and "已制" or c.cost) -- 1381
			self.texts:put( -- 1382
				"xs", -- 1382
				foot, -- 1382
				cx, -- 1382
				r.y + 18, -- 1382
				toColor((c.canCraft or c.crafted) and PALETTE.emerald or PALETTE.rouge), -- 1382
				0.5, -- 1382
				0.5, -- 1382
				"Center", -- 1382
				0.4, -- 1382
				0.92, -- 1382
				0.05 -- 1382
			) -- 1382
			i = i + 1 -- 1367
		end -- 1367
	end -- 1367
end -- 1365
function TouchControls.prototype.drawPortraitModalPills(self, alpha) -- 1386
	local i = 0 -- 1387
	do -- 1387
		i = 0 -- 1388
		while i < #self.portraitModalPills do -- 1388
			local pill = self.portraitModalPills[i + 1] -- 1389
			local col = accentPalette(pill.accent) -- 1390
			local core = accentCore(pill.accent) -- 1391
			self.padDraw:drawRoundedRect( -- 1392
				pill.rect, -- 1393
				6, -- 1394
				toColor( -- 1395
					pill.highlighted and col or PALETTE.inkWash, -- 1395
					math.floor((pill.highlighted and 168 or 206) * alpha + 0.5) -- 1395
				), -- 1395
				pill.highlighted and 1.4 or 1, -- 1396
				toColor( -- 1397
					pill.highlighted and core or PALETTE.silkLine, -- 1397
					math.floor(220 * alpha + 0.5) -- 1397
				) -- 1397
			) -- 1397
			self.texts:put( -- 1399
				"xs", -- 1400
				pill.label, -- 1401
				pill.rect.x + pill.rect.width * 0.5, -- 1402
				pill.rect.y + pill.rect.height * 0.5, -- 1403
				toColor(pill.highlighted and PALETTE.textBright or PALETTE.textMid), -- 1404
				0.5, -- 1405
				0.5, -- 1406
				"Center", -- 1407
				0.8, -- 1408
				0.96, -- 1409
				0.06 -- 1410
			) -- 1410
			i = i + 1 -- 1388
		end -- 1388
	end -- 1388
end -- 1386
function TouchControls.prototype.drawTacticalPill(self, alpha) -- 1415
	local pill = self.tacticalPill -- 1416
	if pill == nil then -- 1416
		return -- 1417
	end -- 1417
	local col = accentPalette(pill.accent) -- 1418
	local core = accentCore(pill.accent) -- 1419
	self.padDraw:drawRoundedRect( -- 1420
		pill.rect, -- 1421
		7, -- 1422
		toColor( -- 1423
			col, -- 1423
			math.floor(145 * alpha + 0.5) -- 1423
		), -- 1423
		1.3, -- 1424
		toColor( -- 1425
			core, -- 1425
			math.floor(230 * alpha + 0.5) -- 1425
		) -- 1425
	) -- 1425
	self.texts:put( -- 1427
		"xs", -- 1428
		pill.label, -- 1429
		pill.rect.x + pill.rect.width * 0.5, -- 1430
		pill.rect.y + pill.rect.height * 0.5, -- 1431
		toColor(PALETTE.textBright), -- 1432
		0.5, -- 1433
		0.5, -- 1434
		"Center", -- 1435
		0.8, -- 1436
		math.min(1, alpha + 0.14), -- 1437
		0.06 -- 1438
	) -- 1438
end -- 1415
return ____exports -- 1415