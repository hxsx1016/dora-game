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
local function accentPalette(accent) -- 78
	if accent == "cyan" then -- 79
		return PALETTE.cyan -- 79
	end -- 79
	if accent == "amber" then -- 80
		return PALETTE.amber -- 80
	end -- 80
	if accent == "rouge" then -- 81
		return PALETTE.rouge -- 81
	end -- 81
	if accent == "emerald" then -- 82
		return PALETTE.emerald -- 82
	end -- 82
	return PALETTE.silkLine -- 83
end -- 78
local function accentCore(accent) -- 86
	if accent == "cyan" then -- 87
		return PALETTE.cyanCore -- 87
	end -- 87
	if accent == "amber" then -- 88
		return PALETTE.amberCore -- 88
	end -- 88
	if accent == "rouge" then -- 89
		return PALETTE.crimsonCore -- 89
	end -- 89
	if accent == "emerald" then -- 90
		return PALETTE.emerald -- 90
	end -- 90
	return PALETTE.textBright -- 91
end -- 86
local function drawRingArc(draw, cx, cy, r, startRad, sweepRad, thickness, color, segments) -- 94
	if segments == nil then -- 103
		segments = 28 -- 103
	end -- 103
	if r <= 1 or math.abs(sweepRad) <= 0.001 then -- 105
		return -- 105
	end -- 105
	local n = math.max( -- 106
		4, -- 106
		math.ceil(segments * math.min( -- 106
			1, -- 106
			math.abs(sweepRad) / TWO_PI -- 106
		)) -- 106
	) -- 106
	local prevX = cx + math.cos(startRad) * r -- 107
	local prevY = cy + math.sin(startRad) * r -- 108
	local i = 1 -- 109
	do -- 109
		i = 1 -- 110
		while i <= n do -- 110
			local a = startRad + sweepRad * i / n -- 111
			local nx = cx + math.cos(a) * r -- 112
			local ny = cy + math.sin(a) * r -- 113
			draw:drawSegment( -- 114
				Vec2(prevX, prevY), -- 114
				Vec2(nx, ny), -- 114
				thickness, -- 114
				color -- 114
			) -- 114
			prevX = nx -- 115
			prevY = ny -- 116
			i = i + 1 -- 110
		end -- 110
	end -- 110
end -- 94
local function fillCirclePoly(draw, cx, cy, r, fill, borderWidth, borderColor, segments) -- 120
	if borderWidth == nil then -- 126
		borderWidth = 0 -- 126
	end -- 126
	if segments == nil then -- 128
		segments = 26 -- 128
	end -- 128
	local pts = {} -- 130
	local i = 0 -- 131
	do -- 131
		i = 0 -- 132
		while i < segments do -- 132
			local a = TWO_PI * i / segments -- 133
			pts[#pts + 1] = Vec2( -- 134
				cx + math.cos(a) * r, -- 134
				cy + math.sin(a) * r -- 134
			) -- 134
			i = i + 1 -- 132
		end -- 132
	end -- 132
	if borderWidth > 0 and borderColor ~= nil then -- 136
		draw:drawPolygon(pts, fill, borderWidth, borderColor) -- 137
	else -- 137
		draw:drawPolygon(pts, fill) -- 139
	end -- 139
end -- 120
local function isNearLowLedgeForButton(p) -- 143
	if p.childMode then -- 144
		return false -- 144
	end -- 144
	local a = p.player -- 145
	local probeX = a.x + a.facing * 26 -- 146
	local i = 0 -- 147
	do -- 147
		i = 0 -- 148
		while i < #p.boxes do -- 148
			do -- 148
				local b = p.boxes[i + 1] -- 149
				if b.broken == true or b.hidden == true then -- 150
					goto __continue24 -- 150
				end -- 150
				local h = b.y1 - b.y0 -- 151
				if h >= 24 and h <= 62 and probeX >= b.x0 - 16 and probeX <= b.x1 + 16 and math.abs(a.y - b.y0) <= 14 then -- 152
					return true -- 154
				end -- 154
			end -- 154
			::__continue24:: -- 154
			i = i + 1 -- 148
		end -- 148
	end -- 148
	return false -- 157
end -- 143
local function isInLowArch(p) -- 160
	if p:isUnderLowCeiling() then -- 161
		return true -- 161
	end -- 161
	local arch = p.room.arch -- 162
	if arch.h <= 0 then -- 163
		return false -- 163
	end -- 163
	return p.player.x >= arch.x0 - 10 and p.player.x <= arch.x1 + 10 and p.player.y <= arch.y + arch.h -- 164
end -- 160
____exports.TouchControls = __TS__Class() -- 167
local TouchControls = ____exports.TouchControls -- 167
TouchControls.name = "TouchControls" -- 167
function TouchControls.prototype.____constructor(self, parent, portraitDelegate) -- 188
	self.portraitTalentCards = {} -- 178
	self.portraitModalPills = {} -- 179
	self.portraitCraftCards = {} -- 180
	self.lastScreen = "title" -- 183
	self.time = 0 -- 185
	self.hasDrawn = false -- 186
	self.portraitDelegate = portraitDelegate -- 189
	self.overlayRoot = Node() -- 191
	self.overlayRoot.order = 60 -- 192
	self.overlayRoot:addTo(parent) -- 193
	if portraitDelegate ~= nil then -- 195
		local deck = DrawNode() -- 196
		deck.order = 0 -- 197
		deck:addTo(self.overlayRoot) -- 198
		self.deckDraw = deck -- 199
	end -- 199
	self.padDraw = DrawNode() -- 202
	self.padDraw.order = 2 -- 203
	self.padDraw:addTo(self.overlayRoot) -- 204
	self.padArt = __TS__New(AssetSlotHost, self.overlayRoot, 3) -- 206
	self.padInkDraw = DrawNode() -- 208
	self.padInkDraw.order = 5 -- 209
	self.padInkDraw:addTo(self.overlayRoot) -- 210
	local additive = BlendFunc("SrcAlpha", "One") -- 212
	self.padGlow = DrawNode() -- 213
	self.padGlow.order = 7 -- 214
	self.padGlow.blendFunc = additive -- 215
	self.padGlow:addTo(self.overlayRoot) -- 216
	self.texts = __TS__New(TextPool, self.overlayRoot, 10, {xs = 24, sm = 12}) -- 219
end -- 188
function TouchControls.prototype.getAllocatedLabelCount(self) -- 222
	return self.texts.totalAllocated -- 223
end -- 222
function TouchControls.prototype.getLayoutSummary(self, router) -- 226
	local buttonIds = {} -- 236
	local zoneIds = {} -- 237
	if self.lastContext ~= nil then -- 238
		local i = 0 -- 239
		do -- 239
			i = 0 -- 240
			while i < #self.lastContext.buttons do -- 240
				buttonIds[#buttonIds + 1] = self.lastContext.buttons[i + 1].id -- 241
				i = i + 1 -- 240
			end -- 240
		end -- 240
		do -- 240
			i = 0 -- 243
			while i < #self.lastContext.rectZones do -- 243
				zoneIds[#zoneIds + 1] = self.lastContext.rectZones[i + 1].id -- 244
				i = i + 1 -- 243
			end -- 243
		end -- 243
	end -- 243
	local ____buttonIds_6 = buttonIds -- 248
	local ____zoneIds_7 = zoneIds -- 249
	local ____temp_0 -- 250
	if self.lastContext ~= nil then -- 250
		____temp_0 = self.lastContext.viewport.isPortrait -- 250
	else -- 250
		____temp_0 = false -- 250
	end -- 250
	local ____temp_1 -- 251
	if self.lastContext ~= nil then -- 251
		____temp_1 = self.lastContext.overlayActive -- 251
	else -- 251
		____temp_1 = false -- 251
	end -- 251
	local ____temp_2 -- 252
	if router ~= nil then -- 252
		____temp_2 = router.crouchToggled -- 252
	else -- 252
		____temp_2 = false -- 252
	end -- 252
	local ____temp_3 -- 253
	if router ~= nil then -- 253
		____temp_3 = router.slowToggled -- 253
	else -- 253
		____temp_3 = false -- 253
	end -- 253
	local ____temp_4 -- 254
	if router ~= nil then -- 254
		____temp_4 = router.coverToggled -- 254
	else -- 254
		____temp_4 = false -- 254
	end -- 254
	local ____temp_5 -- 255
	if router ~= nil then -- 255
		____temp_5 = router.cartGripLatched -- 255
	else -- 255
		____temp_5 = false -- 255
	end -- 255
	return { -- 247
		buttonIds = ____buttonIds_6, -- 248
		zoneIds = ____zoneIds_7, -- 249
		isPortrait = ____temp_0, -- 250
		overlayActive = ____temp_1, -- 251
		crouchToggled = ____temp_2, -- 252
		slowToggled = ____temp_3, -- 253
		coverToggled = ____temp_4, -- 254
		cartGripLatch = ____temp_5 -- 255
	} -- 255
end -- 226
function TouchControls.prototype.syncContext(self, params) -- 259
	self.time = self.time + math.min( -- 260
		0.05, -- 260
		math.max(0, params.dt) -- 260
	) -- 260
	self.portraitTalentCards = {} -- 261
	self.portraitModalPills = {} -- 262
	self.portraitCraftCards = {} -- 263
	self.portraitReloadPadVis = nil -- 264
	self.tacticalPill = nil -- 265
	self.lastScreen = params.screen -- 266
	self.lastPlay = params.play -- 267
	local vp = params.viewport -- 269
	local p = params.play -- 270
	local router = params.router -- 271
	local pDel = self.portraitDelegate -- 272
	local isPortrait = pDel ~= nil and vp.isPortrait -- 273
	local overlayScale = isPortrait and math.max(1, vp.portraitScale) or vp.uiScale -- 274
	local ovW = vp.fullW / math.max(0.25, overlayScale) -- 275
	local ovH = vp.fullH / math.max(0.25, overlayScale) -- 276
	local deckHOv = vp.deckH / math.max(0.25, overlayScale) -- 277
	local safeL = vp.safe.left / math.max(0.25, overlayScale) -- 278
	local safeR = vp.safe.right / math.max(0.25, overlayScale) -- 279
	local safeT = vp.safe.top / math.max(0.25, overlayScale) -- 280
	local safeB = vp.safe.bottom / math.max(0.25, overlayScale) -- 281
	local overlayActive = params.overlayActive -- 283
	local sc = router.settings.touchScale -- 284
	local isPlayMode = params.mode == 1 and params.screen == "play" and p ~= nil -- 286
	local gameplayActive = isPlayMode -- 287
	local modal = not isPlayMode or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or params.ledgerOpen == true -- 288
	local cutsceneBlocking = isPlayMode and p ~= nil and isCutsceneBlockingPlay(p) -- 290
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 292
	local cart = p ~= nil and p.room.cart or nil -- 293
	local cartNearby = p ~= nil and cart ~= nil and not p.cartDocked and cart.bodyW > 0 and (p.gripping or p:cartHandleInReach()) -- 294
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed -- 296
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 297
	local gateWait = isPlayMode and p ~= nil and p.phase == "gate-wait" -- 298
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not gateWait and not p.gripping and not cutsceneBlocking and not modal and p.escort.state ~= "calming" -- 299
	local buttons = {} -- 302
	local rectZones = {} -- 303
	local pGeom = isPortrait and pDel ~= nil and pDel:computeStickGeom( -- 305
		vp, -- 306
		ovW, -- 306
		safeL, -- 306
		safeB, -- 306
		sc -- 306
	) or nil -- 307
	local stickMaxR = pGeom ~= nil and pGeom.stickMaxR or STICK_BASE_R_LANDSCAPE * sc -- 308
	local stickDefaultX = pGeom ~= nil and pGeom.stickDefaultX or safeL + 126 * sc -- 309
	local stickDefaultY = pGeom ~= nil and pGeom.stickDefaultY or safeB + 126 * sc -- 310
	local stickZoneMaxX = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxX or ovW * 0.46) -- 311
	local stickZoneMaxY = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxY or ovH - 110) -- 312
	local bottleCancelCenter = {x = ovW - safeR - 106 * sc, y = safeB + 124 * sc, r = 44 * sc} -- 314
	local fireCancelCenter = isPortrait and ({ -- 315
		x = ovW * 0.5, -- 316
		y = math.max(safeB + 40 * sc, deckHOv - 38 * sc), -- 316
		r = 34 * sc -- 316
	}) or ({x = ovW - safeR - 278 * sc, y = safeB + 236 * sc, r = 38 * sc}) -- 317
	if overlayActive then -- 320
		if isPortrait and pDel ~= nil then -- 321
			pDel:pushTopButtons( -- 322
				buttons, -- 323
				vp, -- 323
				ovW, -- 323
				ovH, -- 323
				safeR, -- 323
				gameplayActive, -- 323
				p, -- 323
				params.isMuted, -- 324
				params.isFullscreen, -- 324
				params.canToggleFullscreen -- 324
			) -- 324
		elseif isPlayMode and not modal then -- 326
			local px = ovW - safeR - 112 -- 327
			local py = ovH - safeT - 66 -- 328
			buttons[#buttons + 1] = { -- 329
				id = "pause", -- 330
				x = px + 46, -- 331
				y = py + 21, -- 332
				r = 28, -- 333
				shape = "pill", -- 334
				rect = Rect(px, py, 94, 42), -- 335
				label = "暂歇", -- 336
				accent = "silk", -- 337
				active = false, -- 338
				highlighted = false, -- 339
				progress = 0, -- 340
				dimmed = false -- 341
			} -- 341
			if params.showWebTopPills then -- 343
				local mw = 58 -- 344
				local mx = px - mw - 10 -- 345
				buttons[#buttons + 1] = { -- 346
					id = "mute", -- 347
					x = mx + mw * 0.5, -- 348
					y = py + 21, -- 349
					r = 22, -- 350
					shape = "pill", -- 351
					rect = Rect(mx, py + 4, mw, 34), -- 352
					label = params.isMuted and "静音" or "有声", -- 353
					accent = params.isMuted and "rouge" or "cyan", -- 354
					active = params.isMuted, -- 355
					highlighted = false, -- 356
					progress = 0, -- 357
					dimmed = false -- 358
				} -- 358
				if params.canToggleFullscreen then -- 360
					local fw = 58 -- 361
					local fx = mx - fw - 8 -- 362
					buttons[#buttons + 1] = { -- 363
						id = "fullscreen", -- 364
						x = fx + fw * 0.5, -- 365
						y = py + 21, -- 366
						r = 22, -- 367
						shape = "pill", -- 368
						rect = Rect(fx, py + 4, fw, 34), -- 369
						label = params.isFullscreen and "窗口" or "全屏", -- 370
						accent = "silk", -- 371
						active = params.isFullscreen, -- 372
						highlighted = false, -- 373
						progress = 0, -- 374
						dimmed = false -- 375
					} -- 375
				end -- 375
			end -- 375
		end -- 375
	end -- 375
	if isPortrait and pDel ~= nil and overlayActive and params.screen ~= "splash" and (not gameplayActive or isPlayMode and p ~= nil and p.paused) then -- 383
		pDel:pushMenuNavButtons( -- 385
			buttons, -- 385
			vp, -- 385
			ovW, -- 385
			safeL, -- 385
			safeR, -- 385
			safeB -- 385
		) -- 385
	end -- 385
	local prompt -- 389
	local portraitReloadPad -- 390
	if isPlayMode and p ~= nil and not p.paused and not cutsceneBlocking then -- 391
		local function addZone(id, b) -- 392
			rectZones[#rectZones + 1] = { -- 393
				id = id, -- 393
				rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 393
			} -- 393
		end -- 392
		if p.reloadOpen and isPortrait and overlayActive and deckHOv >= 168 then -- 399
			local wheel = params.reloadWheelLayout or ({panelCenterX = 940, panelCenterY = 374, cellStep = 66}) -- 400
			local padX = math.max(14, safeL + 12) -- 401
			local btnY = safeB + 32 -- 402
			local btnH = 38 -- 403
			local gridBot = btnY + btnH + 22 -- 404
			local gridTop = deckHOv - 20 -- 405
			local availH = math.max(108, gridTop - gridBot) -- 406
			local step = math.max( -- 407
				46, -- 407
				math.min( -- 407
					72, -- 407
					math.min((ovW - padX * 2 - 44) * 0.44, availH * 0.42) -- 407
				) -- 407
			) -- 407
			local cx = ovW * 0.5 -- 408
			local cy = gridBot + availH * 0.5 -- 409
			local padHalf = step + 34 -- 410
			local padRect = Rect(cx - padHalf, cy - padHalf, padHalf * 2, padHalf * 2) -- 411
			portraitReloadPad = { -- 412
				cx = cx, -- 413
				cy = cy, -- 414
				step = step, -- 415
				wheelCx = wheel.panelCenterX, -- 416
				wheelCy = wheel.panelCenterY, -- 417
				wheelStep = wheel.cellStep, -- 418
				rect = padRect -- 419
			} -- 419
			self.portraitReloadPadVis = { -- 421
				cx = cx, -- 421
				cy = cy, -- 421
				step = step, -- 421
				rect = padRect, -- 421
				path = __TS__ArraySlice(p.reloadPath) -- 421
			} -- 421
			local hasAmmo = p:canUseAmmoPack() -- 423
			local gap = 8 -- 424
			local availW = ovW - padX * 2 -- 425
			local count = hasAmmo and 3 or 2 -- 426
			local bw = (availW - gap * (count - 1)) / count -- 427
			local rReset = Rect(padX, btnY, bw, btnH) -- 428
			local rCancel = Rect(padX + bw + gap, btnY, bw, btnH) -- 429
			rectZones[#rectZones + 1] = {id = "reload:reset", rect = rReset} -- 430
			rectZones[#rectZones + 1] = {id = "reload:cancel", rect = rCancel} -- 431
			local ____self_portraitModalPills_8 = self.portraitModalPills -- 432
			____self_portraitModalPills_8[#____self_portraitModalPills_8 + 1] = { -- 432
				id = "reload:reset", -- 432
				rect = rReset, -- 432
				label = "重画", -- 432
				accent = "rouge", -- 432
				highlighted = #p.reloadPath > 1 -- 432
			} -- 432
			local ____self_portraitModalPills_9 = self.portraitModalPills -- 433
			____self_portraitModalPills_9[#____self_portraitModalPills_9 + 1] = { -- 433
				id = "reload:cancel", -- 433
				rect = rCancel, -- 433
				label = "收起盘面", -- 433
				accent = "silk", -- 433
				highlighted = false -- 433
			} -- 433
			if hasAmmo then -- 434
				local rAmmo = Rect(padX + (bw + gap) * 2, btnY, bw, btnH) -- 435
				rectZones[#rectZones + 1] = {id = "reload:ammo", rect = rAmmo} -- 436
				local ____self_portraitModalPills_10 = self.portraitModalPills -- 437
				____self_portraitModalPills_10[#____self_portraitModalPills_10 + 1] = { -- 437
					id = "reload:ammo", -- 437
					rect = rAmmo, -- 437
					label = "弹包 ×" .. tostring(p.run.inventory.ammo), -- 437
					accent = "amber", -- 437
					highlighted = true -- 437
				} -- 437
			end -- 437
		end -- 437
		if p.craftBench.active and isPortrait and overlayActive and deckHOv >= 168 then -- 442
			local padX = math.max(12, safeL + 10) -- 443
			local gap = 8 -- 444
			local availW = ovW - padX * 2 -- 445
			local btnY = safeB + 32 -- 446
			local btnH = 40 -- 447
			local selIdx = params.craftSelectedIdx or 0 -- 448
			local count = #CRAFT_RECIPES -- 449
			if count > 0 then -- 450
				local cardW = (availW - gap * (count - 1)) / count -- 451
				local cardY = btnY + btnH + 12 -- 452
				local cardH = math.max( -- 453
					76, -- 453
					math.min(138, deckHOv - cardY - 12) -- 453
				) -- 453
				local inv = p.run.inventory -- 454
				local ci = 0 -- 455
				do -- 455
					ci = 0 -- 456
					while ci < count do -- 456
						local rec = CRAFT_RECIPES[ci + 1] -- 457
						local r = Rect(padX + ci * (cardW + gap), cardY, cardW, cardH) -- 458
						rectZones[#rectZones + 1] = { -- 459
							id = "craft:card:" .. tostring(ci), -- 459
							rect = r -- 459
						} -- 459
						local crafted = p.run.story.craftedWeapon == rec.id -- 460
						local equipped = p.equippedWeapon == rec.id -- 461
						local miss = missingMaterials(inv, rec) -- 462
						local canCraft = not crafted and p.run.story.craftedWeapon == "" and #miss == 0 -- 463
						local costParts = {} -- 464
						if (rec.cost.wood or 0) > 0 then -- 465
							costParts[#costParts + 1] = (("木 " .. tostring(inv.wood)) .. "/") .. tostring(rec.cost.wood or 0) -- 465
						end -- 465
						if (rec.cost.bell or 0) > 0 then -- 466
							costParts[#costParts + 1] = (("铃 " .. tostring(inv.bell)) .. "/") .. tostring(rec.cost.bell or 0) -- 466
						end -- 466
						local ____self_portraitCraftCards_11 = self.portraitCraftCards -- 467
						____self_portraitCraftCards_11[#____self_portraitCraftCards_11 + 1] = { -- 467
							idx = ci, -- 468
							rect = r, -- 469
							title = rec.name, -- 470
							sub = rec.enhancedEffect == "light" and "增强 · 灯纹穿透" or "增强 · 铃纹回声", -- 471
							cost = table.concat(costParts, "  "), -- 472
							selected = ci == selIdx, -- 473
							canCraft = canCraft, -- 474
							crafted = crafted, -- 475
							equipped = equipped -- 476
						} -- 476
						ci = ci + 1 -- 456
					end -- 456
				end -- 456
				local selRec = CRAFT_RECIPES[math.max( -- 479
					0, -- 479
					math.min(count - 1, selIdx) -- 479
				) + 1] -- 479
				local selCrafted = p.run.story.craftedWeapon == selRec.id -- 480
				local selEquipped = p.equippedWeapon == selRec.id -- 481
				local selCanCraft = not selCrafted and p.run.story.craftedWeapon == "" and #missingMaterials(inv, selRec) == 0 -- 482
				local confirmW = availW * 0.62 -- 483
				local closeW = availW - confirmW - gap -- 484
				local rConf = Rect(padX, btnY, confirmW, btnH) -- 485
				local rClose = Rect(padX + confirmW + gap, btnY, closeW, btnH) -- 486
				rectZones[#rectZones + 1] = {id = "craft:confirm", rect = rConf} -- 487
				rectZones[#rectZones + 1] = {id = "craft:close", rect = rClose} -- 488
				local confLabel = selEquipped and "已佩此铳" or (selCrafted and "改佩 · " .. selRec.name or (selCanCraft and "确认打造 · " .. selRec.name or "材料不足")) -- 489
				local ____self_portraitModalPills_12 = self.portraitModalPills -- 492
				____self_portraitModalPills_12[#____self_portraitModalPills_12 + 1] = { -- 492
					id = "craft:confirm", -- 493
					rect = rConf, -- 494
					label = confLabel, -- 495
					accent = (selCanCraft or selCrafted and not selEquipped) and "amber" or "silk", -- 496
					highlighted = selCanCraft or selCrafted and not selEquipped -- 497
				} -- 497
				local ____self_portraitModalPills_13 = self.portraitModalPills -- 499
				____self_portraitModalPills_13[#____self_portraitModalPills_13 + 1] = { -- 499
					id = "craft:close", -- 500
					rect = rClose, -- 501
					label = "收起工台", -- 502
					accent = "silk", -- 503
					highlighted = false -- 504
				} -- 504
			end -- 504
		end -- 504
		if not p.reloadOpen and not p.craftBench.active then -- 510
			if not p.escortFailed and not params.ledgerOpen and params.ledgerBox and params.ledgerBox.width > 0 then -- 511
				addZone("ledger:toggle", params.ledgerBox) -- 512
			end -- 512
			if not p.escortFailed and not params.ledgerOpen and #p:getStoryTalentOffers() > 0 and params.talentToggleBox and params.talentToggleBox.width > 0 then -- 514
				addZone("talent:toggle", params.talentToggleBox) -- 516
			end -- 516
			if params.escortDeathBoxes then -- 518
				addZone("escort:retry", params.escortDeathBoxes.retry) -- 519
				addZone("escort:title", params.escortDeathBoxes.title) -- 520
			end -- 520
			do -- 520
				local i = 0 -- 522
				while i < #params.storyTalentBoxes do -- 522
					addZone( -- 523
						"talent:" .. tostring(i), -- 523
						params.storyTalentBoxes[i + 1] -- 523
					) -- 523
					i = i + 1 -- 522
				end -- 522
			end -- 522
			if isPortrait and overlayActive and deckHOv >= 160 then -- 525
				local padX = math.max(12, safeL + 10) -- 526
				local gap = 8 -- 527
				local availW = ovW - padX * 2 -- 528
				if params.ledgerOpen then -- 529
					local bw = math.min(240, availW) -- 530
					local bh = 44 -- 531
					local rClose = Rect( -- 532
						(ovW - bw) * 0.5, -- 532
						safeB + math.max(54, deckHOv * 0.42 - bh * 0.5), -- 532
						bw, -- 532
						bh -- 532
					) -- 532
					rectZones[#rectZones + 1] = {id = "ledger:close", rect = rClose} -- 533
					local ____self_portraitModalPills_14 = self.portraitModalPills -- 534
					____self_portraitModalPills_14[#____self_portraitModalPills_14 + 1] = { -- 534
						id = "ledger:close", -- 534
						rect = rClose, -- 534
						label = "合卷返回", -- 534
						accent = "rouge", -- 534
						highlighted = true -- 534
					} -- 534
				elseif p.escortFailed then -- 535
					local bw = (availW - gap) * 0.5 -- 536
					local bh = 46 -- 537
					local by = safeB + math.max(54, deckHOv * 0.42 - bh * 0.5) -- 538
					local rRetry = Rect(padX, by, bw, bh) -- 539
					local rTitle = Rect(padX + bw + gap, by, bw, bh) -- 540
					rectZones[#rectZones + 1] = {id = "escort:retry", rect = rRetry} -- 541
					rectZones[#rectZones + 1] = {id = "escort:title", rect = rTitle} -- 542
					local ____self_portraitModalPills_15 = self.portraitModalPills -- 543
					____self_portraitModalPills_15[#____self_portraitModalPills_15 + 1] = { -- 543
						id = "escort:retry", -- 543
						rect = rRetry, -- 543
						label = "重整再赴", -- 543
						accent = "amber", -- 543
						highlighted = true -- 543
					} -- 543
					local ____self_portraitModalPills_16 = self.portraitModalPills -- 544
					____self_portraitModalPills_16[#____self_portraitModalPills_16 + 1] = { -- 544
						id = "escort:title", -- 544
						rect = rTitle, -- 544
						label = "返回标题", -- 544
						accent = "silk", -- 544
						highlighted = false -- 544
					} -- 544
				elseif deckHOv >= 180 then -- 545
					local offers = p:getStoryTalentOffers() -- 546
					local count = math.min(#offers, #params.storyTalentBoxes) -- 547
					if count > 0 then -- 548
						local tall = p.talentModalActive -- 549
						local cardW = (availW - gap * (count - 1)) / count -- 550
						local togH = tall and 36 or 0 -- 551
						local cardH = tall and math.max( -- 552
							92, -- 552
							math.min(148, deckHOv - safeB - togH - 54) -- 552
						) or 48 -- 552
						local cardY = deckHOv - cardH - 10 -- 553
						do -- 553
							local ti = 0 -- 554
							while ti < count do -- 554
								local r = Rect(padX + ti * (cardW + gap), cardY, cardW, cardH) -- 555
								rectZones[#rectZones + 1] = { -- 556
									id = "talent:" .. tostring(ti), -- 556
									rect = r -- 556
								} -- 556
								local ____self_portraitTalentCards_17 = self.portraitTalentCards -- 557
								____self_portraitTalentCards_17[#____self_portraitTalentCards_17 + 1] = {slot = ti, id = offers[ti + 1], rect = r, tall = tall} -- 557
								ti = ti + 1 -- 554
							end -- 554
						end -- 554
						if tall then -- 559
							local tw = math.min(168, availW * 0.54) -- 560
							local rTog = Rect( -- 561
								(ovW - tw) * 0.5, -- 561
								math.max(safeB + 30, cardY - togH - 10), -- 561
								tw, -- 561
								togH -- 561
							) -- 561
							rectZones[#rectZones + 1] = {id = "talent:toggle", rect = rTog} -- 562
							local ____self_portraitModalPills_18 = self.portraitModalPills -- 563
							____self_portraitModalPills_18[#____self_portraitModalPills_18 + 1] = { -- 563
								id = "talent:toggle", -- 563
								rect = rTog, -- 563
								label = "收束看地形", -- 563
								accent = "silk", -- 563
								highlighted = false -- 563
							} -- 563
						end -- 563
					end -- 563
				end -- 563
			end -- 563
		end -- 563
	end -- 563
	if isPlayMode and p ~= nil and not modal and not cutsceneBlocking then -- 570
		prompt = deriveWorldPrompt(p) -- 571
		if prompt ~= nil and (string.find(prompt.keyTag, "E", nil, true) or 0) - 1 >= 0 and params.cam ~= nil and params.assistHintsEnabled then -- 572
			local keyW = math.max( -- 574
				24, -- 574
				visualTextWidth(prompt.keyTag, 15) + 16 -- 574
			) -- 574
			local labelW = visualTextWidth(prompt.label, 15) -- 575
			local pillW = keyW + labelW + 24 -- 576
			local padX = math.max(115, pillW * 0.5 + 24) -- 577
			local point = params.cam:worldToScreen(prompt.x, prompt.y) -- 578
			local sxUi = math.max( -- 579
				padX + vp.safeUi.left, -- 579
				math.min(vp.uiW - padX - vp.safeUi.right, point.x / vp.uiScale) -- 579
			) -- 579
			local syUi = math.max( -- 580
				96 + vp.safeUi.bottom, -- 580
				math.min(vp.uiH - 110 - vp.safeUi.top, point.y / vp.uiScale) -- 580
			) -- 580
			local vx = vp.stageX + (sxUi - pillW * 0.5 - 12) * vp.uiScale -- 581
			local vy = vp.stageY + (syUi - 22) * vp.uiScale -- 582
			rectZones[#rectZones + 1] = { -- 583
				id = "worldPrompt", -- 584
				rect = Rect(vx / overlayScale, vy / overlayScale, (pillW + 24) * vp.uiScale / overlayScale, 44 * vp.uiScale / overlayScale) -- 585
			} -- 585
		end -- 585
	end -- 585
	if isPlayMode and p ~= nil and not p.paused and overlayActive and not isPortrait and p.room.key == "tower" and p.phase == "tower-end" and p:towerEndReady() then -- 595
		local cx = ovW * 0.5 -- 597
		local cy = safeB + 46 -- 598
		buttons[#buttons + 1] = { -- 599
			id = "nav_confirm", -- 600
			x = cx, -- 601
			y = cy, -- 602
			r = 26, -- 603
			shape = "pill", -- 604
			rect = Rect(cx - 88, cy - 22, 176, 44), -- 605
			label = "继续 · 归程", -- 606
			accent = "amber", -- 607
			active = false, -- 608
			highlighted = true, -- 609
			progress = 0, -- 610
			dimmed = false -- 611
		} -- 611
	end -- 611
	if overlayActive and gameplayActive and p ~= nil and not modal and not cutsceneBlocking then -- 616
		local interactMeta = deriveInteractActionMeta( -- 617
			p, -- 617
			prompt or deriveWorldPrompt(p), -- 617
			cartNearby, -- 617
			router.cartGripLatched -- 617
		) -- 617
		local nearLedge = isNearLowLedgeForButton(p) -- 618
		if isPortrait and pDel ~= nil and pGeom ~= nil then -- 620
			bottleCancelCenter = pDel:pushActionButtons( -- 621
				buttons, -- 622
				vp, -- 622
				ovW, -- 622
				safeR, -- 622
				safeB, -- 622
				pGeom, -- 622
				sc, -- 622
				p, -- 623
				isPlayMode, -- 623
				canBottleAim, -- 623
				nearLedge, -- 623
				interactMeta, -- 623
				router -- 623
			) -- 623
			if not p.childMode and not peacefulRoom and not gateWait then -- 625
				local tac = p:getTacticalItemAction() -- 626
				if tac ~= nil then -- 627
					local u = pGeom.unitPortrait * sc -- 628
					local pw = math.floor(76 * u + 0.5) -- 629
					local ph = math.floor(32 * u + 0.5) -- 630
					local rightX = ovW - safeR - math.floor(64 * u + 0.5) -- 631
					local bottomY = math.max( -- 632
						safeB + math.floor(68 * u + 0.5), -- 632
						deckHOv * 0.36 -- 632
					) -- 632
					local tx = rightX - math.floor(166 * u + 0.5) -- 633
					local ty = bottomY + math.floor(56 * u + 0.5) -- 634
					local tr = Rect(tx - pw * 0.5, ty - ph * 0.5, pw, ph) -- 635
					rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr} -- 636
					self.tacticalPill = { -- 637
						rect = tr, -- 638
						label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""), -- 639
						accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber" -- 640
					} -- 640
				end -- 640
			end -- 640
		else -- 640
			local rightX = ovW - safeR - 92 * sc -- 645
			local bottomY = safeB + 110 * sc -- 646
			bottleCancelCenter = {x = rightX - 186 * sc, y = bottomY + 126 * sc, r = 42 * sc} -- 647
			fireCancelCenter = {x = rightX - 196 * sc, y = bottomY + 136 * sc, r = 38 * sc} -- 648
			local fireVis = router:getFireStickVisual() -- 649
			local inLowCeiling = isInLowArch(p) -- 650
			if gateWait then -- 652
				local ____temp_20 = ovW * 0.5 -- 655
				local ____temp_21 = safeB + 82 * sc -- 656
				local ____temp_22 = 50 * sc -- 657
				local ____interactMeta_label_23 = interactMeta.label -- 658
				local ____temp_19 -- 659
				if interactMeta.subLabel ~= "" then -- 659
					____temp_19 = interactMeta.subLabel -- 659
				else -- 659
					____temp_19 = "按住不放" -- 659
				end -- 659
				buttons[#buttons + 1] = { -- 653
					id = "interact", -- 654
					x = ____temp_20, -- 655
					y = ____temp_21, -- 656
					r = ____temp_22, -- 657
					label = ____interactMeta_label_23, -- 658
					subLabel = ____temp_19, -- 659
					accent = "amber", -- 660
					active = router:isButtonHeld("interact"), -- 661
					highlighted = true, -- 662
					progress = interactMeta.progress, -- 663
					dimmed = false -- 664
				} -- 664
			elseif not p.childMode then -- 666
				if not peacefulRoom then -- 667
					buttons[#buttons + 1] = { -- 668
						id = "fire", -- 669
						x = rightX, -- 670
						y = bottomY + 12 * sc, -- 671
						r = 44 * sc, -- 672
						label = fireVis.dragging and (fireVis.cancelHover and "松手取消" or "松手射") or "开火", -- 673
						subLabel = fireVis.dragging and "" or "拖瞄", -- 674
						accent = "rouge", -- 675
						active = router:isButtonHeld("fire"), -- 676
						highlighted = p.reloadPendingEffect ~= "", -- 677
						progress = 0, -- 678
						dimmed = p.gripping -- 679
					} -- 679
				end -- 679
				if not peacefulRoom or p.phase ~= "tower-end" then -- 682
					buttons[#buttons + 1] = { -- 683
						id = "jump", -- 684
						x = peacefulRoom and rightX or rightX - 118 * sc, -- 685
						y = peacefulRoom and bottomY + 10 * sc or bottomY - 12 * sc, -- 686
						r = 33 * sc, -- 687
						label = nearLedge and "翻越" or (peacefulRoom and "跳跃" or "翻滚"), -- 688
						accent = "cyan", -- 689
						active = router:isButtonHeld("jump"), -- 690
						highlighted = nearLedge, -- 691
						progress = 0, -- 692
						dimmed = p.gripping -- 693
					} -- 693
				end -- 693
				if not peacefulRoom then -- 696
					buttons[#buttons + 1] = { -- 697
						id = "cover", -- 698
						x = rightX - 122 * sc, -- 699
						y = bottomY + 92 * sc, -- 700
						r = 31 * sc, -- 701
						label = router.coverToggled and "离掩" or "掩体", -- 702
						accent = "cyan", -- 703
						active = router.coverToggled, -- 704
						highlighted = p.coverNear and not router.coverToggled, -- 705
						progress = 0, -- 706
						dimmed = not p.coverNear and not router.coverToggled -- 707
					} -- 707
				end -- 707
				buttons[#buttons + 1] = { -- 710
					id = "interact", -- 711
					x = rightX - 8 * sc, -- 712
					y = bottomY + 126 * sc, -- 713
					r = 36 * sc, -- 714
					label = interactMeta.label, -- 715
					subLabel = interactMeta.subLabel, -- 716
					accent = interactMeta.urgent and "rouge" or "amber", -- 717
					active = router:isButtonHeld("interact"), -- 718
					highlighted = interactMeta.available, -- 719
					progress = interactMeta.progress, -- 720
					dimmed = not interactMeta.available -- 721
				} -- 721
				local ____temp_26 = isPlayMode and not peacefulRoom -- 723
				if ____temp_26 then -- 723
					local ____opt_24 = p.room.campaign -- 723
					____temp_26 = (____opt_24 and ____opt_24.reloadPuzzle) == true -- 723
				end -- 723
				if ____temp_26 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 723
					buttons[#buttons + 1] = { -- 725
						id = "flare", -- 726
						x = rightX - 208 * sc, -- 727
						y = bottomY + 10 * sc, -- 728
						r = 28 * sc, -- 729
						label = "换弹", -- 730
						accent = "amber", -- 731
						active = false, -- 732
						highlighted = false, -- 733
						progress = 0, -- 734
						dimmed = p.gripping -- 735
					} -- 735
				end -- 735
				if isPlayMode and p.archive.artifactOwned then -- 738
					local eq = p.equippedWeapon == "time_shuttler" -- 739
					local aw = 68 * sc -- 740
					local ah = 34 * sc -- 741
					local ax = rightX - 206 * sc -- 742
					local ay = bottomY + 92 * sc -- 743
					buttons[#buttons + 1] = { -- 744
						id = "artifact", -- 745
						x = ax, -- 746
						y = ay, -- 747
						r = 24 * sc, -- 748
						shape = "pill", -- 749
						rect = Rect(ax - aw * 0.5, ay - ah * 0.5, aw, ah), -- 750
						label = eq and "收器" or "穿梭", -- 751
						accent = "amber", -- 752
						active = eq, -- 753
						highlighted = eq, -- 754
						progress = 0, -- 755
						dimmed = false -- 756
					} -- 756
				end -- 756
				if isPlayMode and not peacefulRoom then -- 760
					local tac = p:getTacticalItemAction() -- 761
					if tac ~= nil then -- 762
						local tw = 86 * sc -- 763
						local th = 36 * sc -- 764
						local tx = rightX - 206 * sc -- 765
						local ty = bottomY + 138 * sc -- 766
						local tr = Rect(tx - tw * 0.5, ty - th * 0.5, tw, th) -- 767
						rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr} -- 768
						self.tacticalPill = { -- 769
							rect = tr, -- 770
							label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""), -- 771
							accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber" -- 772
						} -- 772
					end -- 772
				end -- 772
			else -- 772
				buttons[#buttons + 1] = { -- 777
					id = "jump", -- 778
					x = rightX, -- 779
					y = bottomY + 12 * sc, -- 780
					r = 38 * sc, -- 781
					label = "跳跃", -- 782
					accent = "amber", -- 783
					active = router:isButtonHeld("jump"), -- 784
					highlighted = false, -- 785
					progress = 0, -- 786
					dimmed = p.gripping or inLowCeiling -- 787
				} -- 787
				buttons[#buttons + 1] = { -- 789
					id = "crouch", -- 790
					x = rightX - 110 * sc, -- 791
					y = bottomY - 8 * sc, -- 792
					r = 34 * sc, -- 793
					label = router.crouchToggled and "起身" or "蹲伏", -- 794
					accent = "emerald", -- 795
					active = router.crouchToggled or p.player.crouch, -- 796
					highlighted = p.scavChase and not p.player.crouch or router.crouchToggled and not inLowCeiling, -- 797
					progress = 0, -- 798
					dimmed = false -- 799
				} -- 799
				buttons[#buttons + 1] = { -- 801
					id = "cover", -- 802
					x = rightX - 202 * sc, -- 803
					y = bottomY - 14 * sc, -- 804
					r = 29 * sc, -- 805
					label = router.slowToggled and "常步" or "轻步", -- 806
					accent = "silk", -- 807
					active = router.slowToggled, -- 808
					highlighted = false, -- 809
					progress = 0, -- 810
					dimmed = false -- 811
				} -- 811
				buttons[#buttons + 1] = { -- 813
					id = "interact", -- 814
					x = rightX - 10 * sc, -- 815
					y = bottomY + 118 * sc, -- 816
					r = 36 * sc, -- 817
					label = interactMeta.label, -- 818
					subLabel = interactMeta.subLabel, -- 819
					accent = interactMeta.urgent and "rouge" or "amber", -- 820
					active = router:isButtonHeld("interact"), -- 821
					highlighted = interactMeta.available, -- 822
					progress = interactMeta.progress, -- 823
					dimmed = not interactMeta.available -- 824
				} -- 824
				if canBottleAim then -- 826
					buttons[#buttons + 1] = { -- 827
						id = "bottle", -- 828
						x = rightX - 116 * sc, -- 829
						y = bottomY + 98 * sc, -- 830
						r = 38 * sc, -- 831
						label = "投瓶", -- 832
						subLabel = "拖瞄", -- 833
						accent = "amber", -- 834
						active = router:isButtonHeld("bottle"), -- 835
						highlighted = true, -- 836
						progress = math.min(1, p.aimHold / 0.12), -- 837
						dimmed = false -- 838
					} -- 838
				end -- 838
			end -- 838
		end -- 838
	end -- 838
	local enemyTargets -- 846
	if params.enemyTargets ~= nil then -- 847
		enemyTargets = params.enemyTargets -- 848
	elseif canShoot and router.settings.aimAssist and p ~= nil then -- 849
		enemyTargets = collectAimTargets(p, params.cam, vp.stageW, vp.stageH) -- 850
	else -- 850
		enemyTargets = {} -- 852
	end -- 852
	local muzzle = p ~= nil and projectMuzzle(p, params.cam) or nil -- 855
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 856
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 857
	local ctx = { -- 859
		viewport = vp, -- 860
		overlayScale = overlayScale, -- 861
		overlayActive = overlayActive, -- 862
		allowAutoGameplayTouch = params.allowAutoGameplayTouch, -- 863
		allowMouseOnOverlay = params.allowMouseOnOverlay, -- 864
		modal = modal, -- 865
		gameplayActive = gameplayActive, -- 866
		cutsceneBlocking = cutsceneBlocking, -- 867
		childMode = p ~= nil and p.childMode, -- 868
		allowDepth = allowDepth, -- 869
		canShoot = canShoot, -- 870
		canBottleAim = canBottleAim, -- 871
		cartNearby = cartNearby, -- 872
		cartGripping = p ~= nil and p.gripping, -- 873
		cartUsesToggle = p ~= nil and p.room.key == "c2-granary", -- 874
		coverNear = p ~= nil and p.coverNear, -- 875
		playerRolling = p ~= nil and p.player.rollT > 0, -- 876
		inLowArch = p ~= nil and isInLowArch(p), -- 877
		inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end", -- 878
		playerFacing = p ~= nil and p.player.facing or 1, -- 879
		playerScreenX = playerScreenX, -- 880
		playerScreenY = playerScreenY, -- 881
		enemyTargets = enemyTargets, -- 882
		stickZoneMaxX = stickZoneMaxX, -- 883
		stickZoneMaxY = stickZoneMaxY, -- 884
		stickDefaultX = stickDefaultX, -- 885
		stickDefaultY = stickDefaultY, -- 886
		stickMaxR = stickMaxR, -- 887
		stickFixedOrigin = isPortrait, -- 888
		buttons = buttons, -- 889
		rectZones = rectZones, -- 890
		bottleCancelCenter = bottleCancelCenter, -- 891
		fireCancelCenter = fireCancelCenter, -- 892
		portraitReloadPad = portraitReloadPad -- 893
	} -- 893
	self.lastContext = ctx -- 896
	router:setFrameContext(ctx, params.dt) -- 897
	return ctx -- 898
end -- 259
function TouchControls.prototype.render(self, router) -- 901
	local ctx = self.lastContext -- 902
	local pDel = self.portraitDelegate -- 903
	local portraitVisible = pDel ~= nil and ctx ~= nil and ctx.viewport.isPortrait -- 904
	local visible = ctx ~= nil and (ctx.overlayActive or portraitVisible) -- 905
	if not visible then -- 907
		if not self.hasDrawn then -- 908
			return -- 909
		end -- 909
		local ____opt_31 = self.deckDraw -- 911
		if ____opt_31 ~= nil then -- 911
			____opt_31:clear() -- 911
		end -- 911
		self.padDraw:clear() -- 912
		self.padInkDraw:clear() -- 913
		self.padGlow:clear() -- 914
		self.padArt:beginFrame() -- 915
		self.padArt:endFrame() -- 916
		self.texts:hideAll() -- 917
		self.hasDrawn = false -- 918
		return -- 919
	end -- 919
	self.hasDrawn = true -- 922
	local ____opt_33 = self.deckDraw -- 923
	if ____opt_33 ~= nil then -- 923
		____opt_33:clear() -- 923
	end -- 923
	self.padDraw:clear() -- 924
	self.padInkDraw:clear() -- 925
	self.padGlow:clear() -- 926
	self.padArt:beginFrame() -- 927
	self.texts:beginFrame() -- 928
	local vp = ctx.viewport -- 930
	local sc = math.max(0.25, ctx.overlayScale) -- 931
	self.overlayRoot.scaleX = sc -- 932
	self.overlayRoot.scaleY = sc -- 933
	local ovW = vp.fullW / sc -- 935
	local ovH = vp.fullH / sc -- 936
	local baseAlpha = router.settings.touchOpacity -- 937
	if portraitVisible and pDel ~= nil and self.deckDraw ~= nil then -- 939
		pDel:drawFrame( -- 940
			self.deckDraw, -- 940
			self.padInkDraw, -- 940
			self.texts, -- 940
			ctx, -- 940
			self.lastPlay, -- 940
			ovW, -- 940
			ovH -- 940
		) -- 940
	end -- 940
	if not ctx.overlayActive then -- 943
		self.padArt:endFrame() -- 944
		self.texts:endFrame() -- 945
		return -- 946
	end -- 946
	if portraitVisible and ctx.cutsceneBlocking and ctx.inTowerEnd and not ctx.modal and self.lastPlay ~= nil and self.lastPlay:towerEndReady() then -- 950
		local rx = ovW * 0.5 -- 952
		local ry = math.max(vp.safe.bottom / sc + 54, vp.deckH / sc * 0.5) -- 953
		drawSilkVeil( -- 954
			self.padDraw, -- 954
			self.padArt, -- 954
			"touch_restart_veil", -- 954
			rx, -- 954
			ry, -- 954
			230, -- 954
			36, -- 954
			PALETTE.inkWash, -- 954
			0.78 * baseAlpha, -- 954
			1 -- 954
		) -- 954
		drawHairline( -- 955
			self.padInkDraw, -- 955
			self.padArt, -- 955
			"touch_restart_line", -- 955
			rx, -- 955
			ry + 16, -- 955
			180, -- 955
			PALETTE.amber, -- 955
			0.52 * baseAlpha, -- 955
			true, -- 955
			2 -- 955
		) -- 955
		self.texts:put( -- 956
			"xs", -- 956
			"轻触屏幕再次启程", -- 956
			rx, -- 956
			ry, -- 956
			toColor(PALETTE.amberCore), -- 956
			0.5, -- 956
			0.5, -- 956
			"Center", -- 956
			1.6, -- 956
			0.94, -- 956
			0.08 -- 956
		) -- 956
	end -- 956
	if ctx.gameplayActive and not ctx.modal and not ctx.cutsceneBlocking and ctx.stickZoneMaxX > 0 then -- 959
		self:drawStick(router, ctx, baseAlpha) -- 960
	end -- 960
	self:drawPortraitStoryTalentCards(baseAlpha) -- 963
	self:drawPortraitReloadPad(baseAlpha) -- 964
	self:drawPortraitCraftCards(baseAlpha) -- 965
	self:drawPortraitModalPills(baseAlpha) -- 966
	self:drawTacticalPill(baseAlpha) -- 967
	self:drawButtons(router, ctx, baseAlpha) -- 968
	local bottleDrag = router:getBottleDragVisual() -- 970
	local fireDrag = router:getFireStickVisual() -- 971
	local showCancel = bottleDrag.active or fireDrag.dragging or fireDrag.stageAiming -- 972
	if showCancel then -- 973
		local cx = bottleDrag.active and bottleDrag.cancelX or fireDrag.cancelX -- 974
		local cy = bottleDrag.active and bottleDrag.cancelY or fireDrag.cancelY -- 975
		local cr = bottleDrag.active and bottleDrag.cancelR or fireDrag.cancelR -- 976
		local ____bottleDrag_active_35 -- 977
		if bottleDrag.active then -- 977
			____bottleDrag_active_35 = bottleDrag.cancelHover -- 977
		else -- 977
			____bottleDrag_active_35 = fireDrag.cancelHover -- 977
		end -- 977
		local hot = ____bottleDrag_active_35 -- 977
		fillCirclePoly( -- 978
			self.padDraw, -- 979
			cx, -- 980
			cy, -- 981
			cr, -- 982
			toColor(hot and PALETTE.crimsonDeep or PALETTE.inkWash, hot and 225 or 175), -- 983
			0, -- 984
			nil, -- 985
			22 -- 986
		) -- 986
		drawRingArc( -- 988
			self.padInkDraw, -- 988
			cx, -- 988
			cy, -- 988
			cr, -- 988
			0, -- 988
			TWO_PI, -- 988
			hot and 2.2 or 1.3, -- 988
			toColor(hot and PALETTE.crimsonCore or PALETTE.rouge, hot and 245 or 185), -- 988
			22 -- 988
		) -- 988
		self.texts:put( -- 989
			"xs", -- 989
			hot and "松手取消" or "拖此取消", -- 989
			cx, -- 989
			cy, -- 989
			toColor(hot and PALETTE.crimsonCore or PALETTE.textBright), -- 989
			0.5, -- 989
			0.5, -- 989
			"Center", -- 989
			0.8, -- 989
			0.96, -- 989
			0.08 -- 989
		) -- 989
	end -- 989
	self.padArt:endFrame() -- 992
	self.texts:endFrame() -- 993
end -- 901
function TouchControls.prototype.drawStick(self, router, ctx, baseAlpha) -- 996
	local stick = router:getStickVisual() -- 997
	local stickAlpha = stick.active and math.min(1, baseAlpha + 0.16) or (ctx.viewport.isPortrait and math.min(0.95, baseAlpha * 0.92) or baseAlpha * 0.72) -- 998
	local ringCol = stick.active and PALETTE.textBright or PALETTE.silkDim -- 1001
	fillCirclePoly( -- 1003
		self.padDraw, -- 1004
		stick.originX, -- 1005
		stick.originY, -- 1006
		stick.radius, -- 1007
		toColor(PALETTE.inkWash, (stick.active and 118 or 78) * stickAlpha), -- 1008
		0, -- 1009
		nil, -- 1010
		28 -- 1011
	) -- 1011
	drawRingArc( -- 1013
		self.padInkDraw, -- 1013
		stick.originX, -- 1013
		stick.originY, -- 1013
		stick.radius, -- 1013
		0, -- 1013
		TWO_PI, -- 1013
		stick.active and 1.5 or 1, -- 1013
		toColor(ringCol, 168 * stickAlpha), -- 1013
		28 -- 1013
	) -- 1013
	if stick.allowDepth then -- 1015
		local dOff = stick.radius - 10 -- 1016
		self.padInkDraw:drawDot( -- 1017
			Vec2(stick.originX, stick.originY + dOff), -- 1017
			2.1, -- 1017
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 1017
		) -- 1017
		self.padInkDraw:drawDot( -- 1018
			Vec2(stick.originX, stick.originY - dOff), -- 1018
			2.1, -- 1018
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 1018
		) -- 1018
		self.padInkDraw:drawDot( -- 1019
			Vec2(stick.originX - dOff, stick.originY), -- 1019
			2.1, -- 1019
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 1019
		) -- 1019
		self.padInkDraw:drawDot( -- 1020
			Vec2(stick.originX + dOff, stick.originY), -- 1020
			2.1, -- 1020
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 1020
		) -- 1020
	end -- 1020
	if ctx.childMode then -- 1022
		drawRingArc( -- 1023
			self.padInkDraw, -- 1024
			stick.originX, -- 1025
			stick.originY, -- 1026
			stick.radius * 0.64, -- 1027
			0, -- 1028
			TWO_PI, -- 1029
			0.95, -- 1030
			toColor(stick.slowZone and PALETTE.emerald or PALETTE.silkDim, (stick.slowZone and 220 or 105) * stickAlpha), -- 1031
			20 -- 1032
		) -- 1032
	end -- 1032
	local knobR = math.max(16, stick.radius * 0.36) -- 1036
	local knobAccent = stick.slowZone and PALETTE.emerald or (ctx.childMode and PALETTE.amber or PALETTE.cyan) -- 1037
	if stick.active then -- 1038
		fillRadialGlow( -- 1039
			self.padGlow, -- 1039
			stick.knobX, -- 1039
			stick.knobY, -- 1039
			knobR * 1.45, -- 1039
			knobR * 1.45, -- 1039
			toColor(knobAccent, 48 * stickAlpha), -- 1039
			Color(0, 0, 0, 0), -- 1039
			12 -- 1039
		) -- 1039
	end -- 1039
	fillCirclePoly( -- 1041
		self.padDraw, -- 1042
		stick.knobX, -- 1043
		stick.knobY, -- 1044
		knobR, -- 1045
		toColor(PALETTE.panelBgDeep, (stick.active and 215 or 155) * stickAlpha), -- 1046
		1.3, -- 1047
		toColor(stick.active and knobAccent or PALETTE.silkLine, 210 * stickAlpha), -- 1048
		22 -- 1049
	) -- 1049
	drawBlossomDot( -- 1051
		self.padInkDraw, -- 1051
		self.padArt, -- 1051
		"touch_stick_dot", -- 1051
		stick.knobX, -- 1051
		stick.knobY, -- 1051
		stick.active and 11 or 7, -- 1051
		knobAccent, -- 1051
		0.85 * stickAlpha, -- 1051
		4 -- 1051
	) -- 1051
	if stick.slowZone then -- 1052
		self.texts:put( -- 1053
			"xs", -- 1053
			"轻步", -- 1053
			stick.originX, -- 1053
			stick.originY + stick.radius + 14, -- 1053
			toColor(PALETTE.emerald), -- 1053
			0.5, -- 1053
			0.5, -- 1053
			"Center", -- 1053
			1, -- 1053
			0.9, -- 1053
			0.08 -- 1053
		) -- 1053
	end -- 1053
end -- 996
function TouchControls.prototype.drawButtons(self, router, ctx, baseAlpha) -- 1057
	local bottleDrag = router:getBottleDragVisual() -- 1058
	local fireStick = router:getFireStickVisual() -- 1059
	local fontKind = ctx.viewport.isPortrait and "xs" or "sm" -- 1060
	local i = 0 -- 1062
	do -- 1062
		i = 0 -- 1063
		while i < #ctx.buttons do -- 1063
			do -- 1063
				local b = ctx.buttons[i + 1] -- 1064
				local bAlpha = baseAlpha * (b.dimmed and 0.42 or ((b.active or b.highlighted) and 1 or 0.84)) -- 1065
				if bottleDrag.active and b.id ~= "bottle" and b.shape ~= "pill" then -- 1066
					bAlpha = bAlpha * 0.25 -- 1067
				end -- 1067
				local col = accentPalette(b.accent) -- 1069
				local core = accentCore(b.accent) -- 1070
				local breathe = b.highlighted and 0.86 + 0.14 * math.sin(self.time * 4.2) or 1 -- 1071
				if b.shape == "pill" and b.rect ~= nil then -- 1073
					local r = b.rect -- 1074
					local fillCol = b.active and toColor(col, 110 * bAlpha) or toColor(PALETTE.inkWash, 175 * bAlpha) -- 1075
					self.padDraw:drawRoundedRect( -- 1078
						r, -- 1079
						6, -- 1080
						fillCol, -- 1081
						b.active and 1.4 or 1, -- 1082
						toColor((b.active or b.highlighted) and col or PALETTE.silkLine, 200 * bAlpha) -- 1083
					) -- 1083
					if b.id == "pause" and not ctx.viewport.isPortrait then -- 1085
						local icX = r.x + 22 -- 1086
						local icY = r.y + r.height * 0.5 -- 1087
						drawRingArc( -- 1088
							self.padInkDraw, -- 1088
							icX, -- 1088
							icY, -- 1088
							9, -- 1088
							0, -- 1088
							TWO_PI, -- 1088
							1, -- 1088
							toColor(PALETTE.silkLine, 175 * bAlpha), -- 1088
							16 -- 1088
						) -- 1088
						self.padInkDraw:drawSegment( -- 1089
							Vec2(icX - 2.6, icY - 3.6), -- 1089
							Vec2(icX - 2.6, icY + 3.6), -- 1089
							1.5, -- 1089
							toColor(PALETTE.textBright, 225 * bAlpha) -- 1089
						) -- 1089
						self.padInkDraw:drawSegment( -- 1090
							Vec2(icX + 2.6, icY - 3.6), -- 1090
							Vec2(icX + 2.6, icY + 3.6), -- 1090
							1.5, -- 1090
							toColor(PALETTE.textBright, 225 * bAlpha) -- 1090
						) -- 1090
						self.texts:put( -- 1091
							"xs", -- 1091
							b.label, -- 1091
							r.x + r.width * 0.5 + 10, -- 1091
							icY, -- 1091
							toColor(PALETTE.textBright), -- 1091
							0.5, -- 1091
							0.5, -- 1091
							"Center", -- 1091
							1, -- 1091
							0.94 * bAlpha, -- 1091
							0.08 -- 1091
						) -- 1091
					else -- 1091
						if b.toggle and b.active then -- 1093
							drawDiamond( -- 1094
								self.padInkDraw, -- 1094
								r.x + 11, -- 1094
								r.y + r.height * 0.5, -- 1094
								3.8, -- 1094
								3.8, -- 1094
								toColor(col, 235) -- 1094
							) -- 1094
						end -- 1094
						self.texts:put( -- 1096
							"xs", -- 1097
							b.label, -- 1098
							r.x + r.width * 0.5 + (b.toggle and b.active and 4 or 0), -- 1099
							r.y + r.height * 0.5, -- 1100
							toColor(b.active and core or PALETTE.textBright), -- 1101
							0.5, -- 1102
							0.5, -- 1103
							"Center", -- 1104
							0.6, -- 1105
							math.min(1, bAlpha + 0.08), -- 1106
							0.08 -- 1107
						) -- 1107
					end -- 1107
					goto __continue107 -- 1110
				end -- 1110
				if b.active or b.highlighted then -- 1113
					fillRadialGlow( -- 1114
						self.padGlow, -- 1115
						b.x, -- 1116
						b.y, -- 1117
						b.r * 1.38, -- 1118
						b.r * 1.38, -- 1119
						toColor(col, (b.active and 64 or 36) * bAlpha * breathe), -- 1120
						Color(col.r, col.g, col.b, 0), -- 1121
						12 -- 1122
					) -- 1122
				end -- 1122
				fillCirclePoly( -- 1126
					self.padDraw, -- 1127
					b.x, -- 1128
					b.y, -- 1129
					b.r, -- 1130
					toColor(b.active and PALETTE.inkWarm or PALETTE.inkWash, (b.active and 195 or 142) * bAlpha), -- 1131
					0, -- 1132
					nil, -- 1133
					24 -- 1134
				) -- 1134
				drawRingArc( -- 1136
					self.padInkDraw, -- 1137
					b.x, -- 1138
					b.y, -- 1139
					b.r, -- 1140
					0, -- 1141
					TWO_PI, -- 1142
					b.active and 2 or (b.highlighted and 1.5 or 1.05), -- 1143
					toColor((b.active or b.highlighted) and col or PALETTE.silkDim, (b.active and 235 or 185) * bAlpha), -- 1144
					24 -- 1145
				) -- 1145
				drawRingArc( -- 1147
					self.padInkDraw, -- 1148
					b.x, -- 1149
					b.y, -- 1150
					b.r - 4.2, -- 1151
					0, -- 1152
					TWO_PI, -- 1153
					0.7, -- 1154
					toColor(PALETTE.silkLine, (b.active and 110 or 52) * bAlpha), -- 1155
					20 -- 1156
				) -- 1156
				if b.progress > 0.02 then -- 1159
					drawRingArc( -- 1160
						self.padInkDraw, -- 1161
						b.x, -- 1162
						b.y, -- 1163
						b.r + 4, -- 1164
						HALF_PI, -- 1165
						-TWO_PI * math.min(1, b.progress), -- 1166
						2.6, -- 1167
						toColor(PALETTE.amberCore, 240), -- 1168
						28 -- 1169
					) -- 1169
				end -- 1169
				local hasSub = b.subLabel ~= nil and b.subLabel ~= "" -- 1173
				self.texts:put( -- 1174
					fontKind, -- 1175
					b.label, -- 1176
					b.x, -- 1177
					hasSub and b.y + 6 or b.y, -- 1178
					toColor(b.active and core or (b.dimmed and PALETTE.textDim or PALETTE.textBright)), -- 1179
					0.5, -- 1180
					0.5, -- 1181
					"Center", -- 1182
					0.6, -- 1183
					bAlpha, -- 1184
					0.08 -- 1185
				) -- 1185
				if hasSub and b.subLabel ~= nil then -- 1187
					self.texts:put( -- 1188
						"xs", -- 1189
						b.subLabel, -- 1190
						b.x, -- 1191
						b.y - (ctx.viewport.isPortrait and 11 or 14), -- 1192
						toColor(b.active and core or PALETTE.textDim), -- 1193
						0.5, -- 1194
						0.5, -- 1195
						"Center", -- 1196
						0.4, -- 1197
						bAlpha * 0.85, -- 1198
						0.06 -- 1199
					) -- 1199
				end -- 1199
				if b.id == "fire" and fireStick.active and fireStick.dragging then -- 1203
					self.padInkDraw:drawSegment( -- 1204
						Vec2(fireStick.originX, fireStick.originY), -- 1204
						Vec2(fireStick.knobX, fireStick.knobY), -- 1204
						1.4, -- 1204
						toColor(PALETTE.rouge, 190) -- 1204
					) -- 1204
					fillCirclePoly( -- 1205
						self.padDraw, -- 1205
						fireStick.knobX, -- 1205
						fireStick.knobY, -- 1205
						12, -- 1205
						toColor(PALETTE.rouge, 210), -- 1205
						1.2, -- 1205
						toColor(PALETTE.crimsonCore, 240), -- 1205
						16 -- 1205
					) -- 1205
				end -- 1205
			end -- 1205
			::__continue107:: -- 1205
			i = i + 1 -- 1063
		end -- 1063
	end -- 1063
end -- 1057
function TouchControls.prototype.drawPortraitStoryTalentCards(self, alpha) -- 1210
	local i = 0 -- 1211
	do -- 1211
		i = 0 -- 1212
		while i < #self.portraitTalentCards do -- 1212
			local card = self.portraitTalentCards[i + 1] -- 1213
			local meta = resolveTalentVisual(card.id) -- 1214
			local catalog = TALENT_CATALOG[card.id] -- 1215
			local r = card.rect -- 1216
			local cx = r.x + r.width * 0.5 -- 1217
			local cy = r.y + r.height * 0.5 -- 1218
			self.padDraw:drawRoundedRect( -- 1219
				r, -- 1220
				6, -- 1221
				toColor( -- 1222
					PALETTE.panelBgDeep, -- 1222
					math.floor(236 * alpha + 0.5) -- 1222
				), -- 1222
				1.3, -- 1223
				toColor( -- 1224
					meta.accent, -- 1224
					math.floor(220 * alpha + 0.5) -- 1224
				) -- 1224
			) -- 1224
			if card.tall then -- 1226
				local topY = r.y + r.height - 20 -- 1227
				drawTalentGlyph( -- 1228
					self.padInkDraw, -- 1228
					r.x + 17, -- 1228
					topY, -- 1228
					8.5, -- 1228
					card.id, -- 1228
					meta.accent, -- 1228
					math.min(1, alpha + 0.1), -- 1228
					meta.accentCore -- 1228
				) -- 1228
				self.texts:put( -- 1229
					"xs", -- 1230
					(meta.title .. "·") .. meta.category, -- 1231
					r.x + 30, -- 1232
					topY, -- 1233
					toColor(PALETTE.textBright), -- 1234
					0, -- 1235
					0.5, -- 1236
					"Left", -- 1237
					0.4, -- 1238
					math.min(1, alpha + 0.14), -- 1239
					0.06 -- 1240
				) -- 1240
				local desc = catalog and catalog.shortDesc or (talentNames[card.id] or "行军备策") -- 1242
				self.texts:put( -- 1243
					"xs", -- 1244
					desc, -- 1245
					cx, -- 1246
					cy + 2, -- 1247
					toColor(meta.accentCore), -- 1248
					0.5, -- 1249
					0.5, -- 1250
					"Center", -- 1251
					0.2, -- 1252
					math.min(1, alpha + 0.1), -- 1253
					0.05 -- 1254
				) -- 1254
				self.texts:put( -- 1256
					"xs", -- 1257
					"轻触落印", -- 1258
					cx, -- 1259
					r.y + 16, -- 1260
					toColor(PALETTE.amberCore), -- 1261
					0.5, -- 1262
					0.5, -- 1263
					"Center", -- 1264
					0.6, -- 1265
					math.min(1, alpha + 0.12), -- 1266
					0.06 -- 1267
				) -- 1267
			else -- 1267
				drawTalentGlyph( -- 1270
					self.padInkDraw, -- 1270
					r.x + 17, -- 1270
					cy, -- 1270
					8.5, -- 1270
					card.id, -- 1270
					meta.accent, -- 1270
					math.min(1, alpha + 0.1), -- 1270
					meta.accentCore -- 1270
				) -- 1270
				self.texts:put( -- 1271
					"xs", -- 1272
					meta.title .. " · 落印", -- 1273
					r.x + 31, -- 1274
					cy, -- 1275
					toColor(meta.accentCore), -- 1276
					0, -- 1277
					0.5, -- 1278
					"Left", -- 1279
					0.4, -- 1280
					math.min(1, alpha + 0.12), -- 1281
					0.08 -- 1282
				) -- 1282
			end -- 1282
			i = i + 1 -- 1212
		end -- 1212
	end -- 1212
end -- 1210
function TouchControls.prototype.drawPortraitReloadPad(self, alpha) -- 1288
	local pad = self.portraitReloadPadVis -- 1289
	if pad == nil then -- 1290
		return -- 1290
	end -- 1290
	self.padDraw:drawRoundedRect( -- 1291
		pad.rect, -- 1292
		10, -- 1293
		toColor( -- 1294
			PALETTE.inkWash, -- 1294
			math.floor(218 * alpha + 0.5) -- 1294
		), -- 1294
		1.2, -- 1295
		toColor( -- 1296
			PALETTE.amberDim, -- 1296
			math.floor(190 * alpha + 0.5) -- 1296
		) -- 1296
	) -- 1296
	local function nodePos(idx) -- 1298
		local col = idx % 3 -- 1299
		local row = math.floor(idx / 3) -- 1300
		return {x = pad.cx + (col - 1) * pad.step, y = pad.cy + (row - 1) * pad.step} -- 1301
	end -- 1298
	local i = 0 -- 1303
	do -- 1303
		i = 0 -- 1304
		while i < 3 do -- 1304
			local hA = nodePos(i * 3) -- 1305
			local hB = nodePos(i * 3 + 2) -- 1306
			self.padInkDraw:drawSegment( -- 1307
				Vec2(hA.x, hA.y), -- 1307
				Vec2(hB.x, hB.y), -- 1307
				0.9, -- 1307
				toColor(PALETTE.silkDim, 110 * alpha) -- 1307
			) -- 1307
			local vA = nodePos(i) -- 1308
			local vB = nodePos(6 + i) -- 1309
			self.padInkDraw:drawSegment( -- 1310
				Vec2(vA.x, vA.y), -- 1310
				Vec2(vB.x, vB.y), -- 1310
				0.9, -- 1310
				toColor(PALETTE.silkDim, 110 * alpha) -- 1310
			) -- 1310
			i = i + 1 -- 1304
		end -- 1304
	end -- 1304
	do -- 1304
		i = 0 -- 1312
		while i < #pad.path - 1 do -- 1312
			local a = nodePos(pad.path[i + 1]) -- 1313
			local b = nodePos(pad.path[i + 1 + 1]) -- 1314
			self.padInkDraw:drawSegment( -- 1315
				Vec2(a.x, a.y), -- 1315
				Vec2(b.x, b.y), -- 1315
				3.4, -- 1315
				toColor(PALETTE.amberCore, 235 * alpha) -- 1315
			) -- 1315
			i = i + 1 -- 1312
		end -- 1312
	end -- 1312
	do -- 1312
		i = 0 -- 1317
		while i < 9 do -- 1317
			local pt = nodePos(i) -- 1318
			local inPath = __TS__ArrayIndexOf(pad.path, i) >= 0 -- 1319
			local isStart = i == 0 -- 1320
			local isTarget = i == 8 -- 1321
			local isBell = i == 4 -- 1322
			local isLamp = i == 2 -- 1323
			local r = (isStart or isTarget or isBell or isLamp) and 16 or 11 -- 1324
			local col = isBell and PALETTE.rouge or (isLamp and PALETTE.amberCore or (isTarget and PALETTE.cyanCore or PALETTE.textBright)) -- 1325
			fillCirclePoly( -- 1326
				self.padDraw, -- 1327
				pt.x, -- 1328
				pt.y, -- 1329
				r, -- 1330
				toColor(inPath and col or PALETTE.panelBgDeep, (inPath and 215 or 180) * alpha), -- 1331
				1.4, -- 1332
				toColor(col, (inPath and 245 or 170) * alpha), -- 1333
				16 -- 1334
			) -- 1334
			local tag = isStart and "起" or (isTarget and "终" or (isBell and "铃" or (isLamp and "灯" or ""))) -- 1336
			if tag ~= "" then -- 1337
				self.texts:put( -- 1338
					"xs", -- 1338
					tag, -- 1338
					pt.x, -- 1338
					pt.y, -- 1338
					toColor(inPath and PALETTE.inkVoid or col), -- 1338
					0.5, -- 1338
					0.5, -- 1338
					"Center", -- 1338
					0.4, -- 1338
					0.96, -- 1338
					0.06 -- 1338
				) -- 1338
			end -- 1338
			i = i + 1 -- 1317
		end -- 1317
	end -- 1317
end -- 1288
function TouchControls.prototype.drawPortraitCraftCards(self, alpha) -- 1343
	local i = 0 -- 1344
	do -- 1344
		i = 0 -- 1345
		while i < #self.portraitCraftCards do -- 1345
			local c = self.portraitCraftCards[i + 1] -- 1346
			local r = c.rect -- 1347
			local cx = r.x + r.width * 0.5 -- 1348
			local accent = c.selected and PALETTE.amberCore or (c.canCraft and PALETTE.cyan or PALETTE.silkDim) -- 1349
			self.padDraw:drawRoundedRect( -- 1350
				r, -- 1351
				6, -- 1352
				toColor( -- 1353
					c.selected and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 1353
					math.floor((c.selected and 242 or 216) * alpha + 0.5) -- 1353
				), -- 1353
				c.selected and 1.8 or 1, -- 1354
				toColor( -- 1355
					accent, -- 1355
					math.floor((c.selected and 240 or 165) * alpha + 0.5) -- 1355
				) -- 1355
			) -- 1355
			self.texts:put( -- 1357
				"xs", -- 1357
				c.title, -- 1357
				cx, -- 1357
				r.y + r.height - 18, -- 1357
				toColor(PALETTE.textBright), -- 1357
				0.5, -- 1357
				0.5, -- 1357
				"Center", -- 1357
				0.8, -- 1357
				0.96, -- 1357
				0.06 -- 1357
			) -- 1357
			self.texts:put( -- 1358
				"xs", -- 1358
				c.sub, -- 1358
				cx, -- 1358
				r.y + r.height * 0.5, -- 1358
				toColor(PALETTE.amberCore), -- 1358
				0.5, -- 1358
				0.5, -- 1358
				"Center", -- 1358
				0.4, -- 1358
				0.9, -- 1358
				0.05 -- 1358
			) -- 1358
			local foot = c.equipped and "已佩" or (c.crafted and "已制" or c.cost) -- 1359
			self.texts:put( -- 1360
				"xs", -- 1360
				foot, -- 1360
				cx, -- 1360
				r.y + 18, -- 1360
				toColor((c.canCraft or c.crafted) and PALETTE.emerald or PALETTE.rouge), -- 1360
				0.5, -- 1360
				0.5, -- 1360
				"Center", -- 1360
				0.4, -- 1360
				0.92, -- 1360
				0.05 -- 1360
			) -- 1360
			i = i + 1 -- 1345
		end -- 1345
	end -- 1345
end -- 1343
function TouchControls.prototype.drawPortraitModalPills(self, alpha) -- 1364
	local i = 0 -- 1365
	do -- 1365
		i = 0 -- 1366
		while i < #self.portraitModalPills do -- 1366
			local pill = self.portraitModalPills[i + 1] -- 1367
			local col = accentPalette(pill.accent) -- 1368
			local core = accentCore(pill.accent) -- 1369
			self.padDraw:drawRoundedRect( -- 1370
				pill.rect, -- 1371
				6, -- 1372
				toColor( -- 1373
					pill.highlighted and col or PALETTE.inkWash, -- 1373
					math.floor((pill.highlighted and 168 or 206) * alpha + 0.5) -- 1373
				), -- 1373
				pill.highlighted and 1.4 or 1, -- 1374
				toColor( -- 1375
					pill.highlighted and core or PALETTE.silkLine, -- 1375
					math.floor(220 * alpha + 0.5) -- 1375
				) -- 1375
			) -- 1375
			self.texts:put( -- 1377
				"xs", -- 1378
				pill.label, -- 1379
				pill.rect.x + pill.rect.width * 0.5, -- 1380
				pill.rect.y + pill.rect.height * 0.5, -- 1381
				toColor(pill.highlighted and PALETTE.textBright or PALETTE.textMid), -- 1382
				0.5, -- 1383
				0.5, -- 1384
				"Center", -- 1385
				0.8, -- 1386
				0.96, -- 1387
				0.06 -- 1388
			) -- 1388
			i = i + 1 -- 1366
		end -- 1366
	end -- 1366
end -- 1364
function TouchControls.prototype.drawTacticalPill(self, alpha) -- 1393
	local pill = self.tacticalPill -- 1394
	if pill == nil then -- 1395
		return -- 1395
	end -- 1395
	local col = accentPalette(pill.accent) -- 1396
	local core = accentCore(pill.accent) -- 1397
	self.padDraw:drawRoundedRect( -- 1398
		pill.rect, -- 1399
		7, -- 1400
		toColor( -- 1401
			col, -- 1401
			math.floor(145 * alpha + 0.5) -- 1401
		), -- 1401
		1.3, -- 1402
		toColor( -- 1403
			core, -- 1403
			math.floor(230 * alpha + 0.5) -- 1403
		) -- 1403
	) -- 1403
	self.texts:put( -- 1405
		"xs", -- 1406
		pill.label, -- 1407
		pill.rect.x + pill.rect.width * 0.5, -- 1408
		pill.rect.y + pill.rect.height * 0.5, -- 1409
		toColor(PALETTE.textBright), -- 1410
		0.5, -- 1411
		0.5, -- 1412
		"Center", -- 1413
		0.8, -- 1414
		math.min(1, alpha + 0.14), -- 1415
		0.06 -- 1416
	) -- 1416
end -- 1393
return ____exports -- 1393
