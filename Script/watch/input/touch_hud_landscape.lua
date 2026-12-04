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
local function accentPalette(accent) -- 79
	if accent == "cyan" then -- 79
		return PALETTE.cyan -- 80
	end -- 80
	if accent == "amber" then -- 80
		return PALETTE.amber -- 81
	end -- 81
	if accent == "rouge" then -- 81
		return PALETTE.rouge -- 82
	end -- 82
	if accent == "emerald" then -- 82
		return PALETTE.emerald -- 83
	end -- 83
	return PALETTE.silkLine -- 84
end -- 79
local function accentCore(accent) -- 87
	if accent == "cyan" then -- 87
		return PALETTE.cyanCore -- 88
	end -- 88
	if accent == "amber" then -- 88
		return PALETTE.amberCore -- 89
	end -- 89
	if accent == "rouge" then -- 89
		return PALETTE.crimsonCore -- 90
	end -- 90
	if accent == "emerald" then -- 90
		return PALETTE.emerald -- 91
	end -- 91
	return PALETTE.textBright -- 92
end -- 87
local function drawRingArc(draw, cx, cy, r, startRad, sweepRad, thickness, color, segments) -- 95
	if segments == nil then -- 95
		segments = 28 -- 104
	end -- 104
	if r <= 1 or math.abs(sweepRad) <= 0.001 then -- 104
		return -- 106
	end -- 106
	local n = math.max( -- 107
		4, -- 107
		math.ceil(segments * math.min( -- 107
			1, -- 107
			math.abs(sweepRad) / TWO_PI -- 107
		)) -- 107
	) -- 107
	local prevX = cx + math.cos(startRad) * r -- 108
	local prevY = cy + math.sin(startRad) * r -- 109
	local i = 1 -- 110
	do -- 110
		i = 1 -- 111
		while i <= n do -- 111
			local a = startRad + sweepRad * i / n -- 112
			local nx = cx + math.cos(a) * r -- 113
			local ny = cy + math.sin(a) * r -- 114
			draw:drawSegment( -- 115
				Vec2(prevX, prevY), -- 115
				Vec2(nx, ny), -- 115
				thickness, -- 115
				color -- 115
			) -- 115
			prevX = nx -- 116
			prevY = ny -- 117
			i = i + 1 -- 111
		end -- 111
	end -- 111
end -- 95
local function fillCirclePoly(draw, cx, cy, r, fill, borderWidth, borderColor, segments) -- 121
	if borderWidth == nil then -- 121
		borderWidth = 0 -- 127
	end -- 127
	if segments == nil then -- 127
		segments = 26 -- 129
	end -- 129
	local pts = {} -- 131
	local i = 0 -- 132
	do -- 132
		i = 0 -- 133
		while i < segments do -- 133
			local a = TWO_PI * i / segments -- 134
			pts[#pts + 1] = Vec2( -- 135
				cx + math.cos(a) * r, -- 135
				cy + math.sin(a) * r -- 135
			) -- 135
			i = i + 1 -- 133
		end -- 133
	end -- 133
	if borderWidth > 0 and borderColor ~= nil then -- 133
		draw:drawPolygon(pts, fill, borderWidth, borderColor) -- 138
	else -- 138
		draw:drawPolygon(pts, fill) -- 140
	end -- 140
end -- 121
local function isNearLowLedgeForButton(p) -- 144
	if p.childMode then -- 144
		return false -- 145
	end -- 145
	local a = p.player -- 146
	local probeX = a.x + a.facing * 26 -- 147
	local i = 0 -- 148
	do -- 148
		i = 0 -- 149
		while i < #p.boxes do -- 149
			do -- 149
				local b = p.boxes[i + 1] -- 150
				if b.broken == true or b.hidden == true then -- 150
					goto __continue24 -- 151
				end -- 151
				local h = b.y1 - b.y0 -- 152
				if h >= 24 and h <= 62 and probeX >= b.x0 - 16 and probeX <= b.x1 + 16 and math.abs(a.y - b.y0) <= 14 then -- 152
					return true -- 155
				end -- 155
			end -- 155
			::__continue24:: -- 155
			i = i + 1 -- 149
		end -- 149
	end -- 149
	return false -- 158
end -- 144
local function isInLowArch(p) -- 161
	if p:isUnderLowCeiling() then -- 161
		return true -- 162
	end -- 162
	local arch = p.room.arch -- 163
	if arch.h <= 0 then -- 163
		return false -- 164
	end -- 164
	return p.player.x >= arch.x0 - 10 and p.player.x <= arch.x1 + 10 and p.player.y <= arch.y + arch.h -- 165
end -- 161
____exports.TouchControls = __TS__Class() -- 168
local TouchControls = ____exports.TouchControls -- 168
TouchControls.name = "TouchControls" -- 168
function TouchControls.prototype.____constructor(self, parent, portraitDelegate) -- 189
	self.portraitTalentCards = {} -- 179
	self.portraitModalPills = {} -- 180
	self.portraitCraftCards = {} -- 181
	self.lastScreen = "title" -- 184
	self.time = 0 -- 186
	self.hasDrawn = false -- 187
	self.portraitDelegate = portraitDelegate -- 190
	self.overlayRoot = Node() -- 192
	self.overlayRoot.order = 60 -- 193
	self.overlayRoot:addTo(parent) -- 194
	if portraitDelegate ~= nil then -- 194
		local deck = DrawNode() -- 197
		deck.order = 0 -- 198
		deck:addTo(self.overlayRoot) -- 199
		self.deckDraw = deck -- 200
	end -- 200
	self.padDraw = DrawNode() -- 203
	self.padDraw.order = 2 -- 204
	self.padDraw:addTo(self.overlayRoot) -- 205
	self.padArt = __TS__New(AssetSlotHost, self.overlayRoot, 3) -- 207
	self.padInkDraw = DrawNode() -- 209
	self.padInkDraw.order = 5 -- 210
	self.padInkDraw:addTo(self.overlayRoot) -- 211
	local additive = BlendFunc("SrcAlpha", "One") -- 213
	self.padGlow = DrawNode() -- 214
	self.padGlow.order = 7 -- 215
	self.padGlow.blendFunc = additive -- 216
	self.padGlow:addTo(self.overlayRoot) -- 217
	self.texts = __TS__New(TextPool, self.overlayRoot, 10, {xs = 24, sm = 12}) -- 220
end -- 189
function TouchControls.prototype.getAllocatedLabelCount(self) -- 223
	return self.texts.totalAllocated -- 224
end -- 223
function TouchControls.prototype.getLayoutSummary(self, router) -- 227
	local buttonIds = {} -- 237
	local zoneIds = {} -- 238
	if self.lastContext ~= nil then -- 238
		local i = 0 -- 240
		do -- 240
			i = 0 -- 241
			while i < #self.lastContext.buttons do -- 241
				buttonIds[#buttonIds + 1] = self.lastContext.buttons[i + 1].id -- 242
				i = i + 1 -- 241
			end -- 241
		end -- 241
		do -- 241
			i = 0 -- 244
			while i < #self.lastContext.rectZones do -- 244
				zoneIds[#zoneIds + 1] = self.lastContext.rectZones[i + 1].id -- 245
				i = i + 1 -- 244
			end -- 244
		end -- 244
	end -- 244
	local ____buttonIds_6 = buttonIds -- 249
	local ____zoneIds_7 = zoneIds -- 250
	local ____temp_0 -- 251
	if self.lastContext ~= nil then -- 251
		____temp_0 = self.lastContext.viewport.isPortrait -- 251
	else -- 251
		____temp_0 = false -- 251
	end -- 251
	local ____temp_1 -- 252
	if self.lastContext ~= nil then -- 252
		____temp_1 = self.lastContext.overlayActive -- 252
	else -- 252
		____temp_1 = false -- 252
	end -- 252
	local ____temp_2 -- 253
	if router ~= nil then -- 253
		____temp_2 = router.crouchToggled -- 253
	else -- 253
		____temp_2 = false -- 253
	end -- 253
	local ____temp_3 -- 254
	if router ~= nil then -- 254
		____temp_3 = router.slowToggled -- 254
	else -- 254
		____temp_3 = false -- 254
	end -- 254
	local ____temp_4 -- 255
	if router ~= nil then -- 255
		____temp_4 = router.coverToggled -- 255
	else -- 255
		____temp_4 = false -- 255
	end -- 255
	local ____temp_5 -- 256
	if router ~= nil then -- 256
		____temp_5 = router.cartGripLatched -- 256
	else -- 256
		____temp_5 = false -- 256
	end -- 256
	return { -- 248
		buttonIds = ____buttonIds_6, -- 249
		zoneIds = ____zoneIds_7, -- 250
		isPortrait = ____temp_0, -- 251
		overlayActive = ____temp_1, -- 252
		crouchToggled = ____temp_2, -- 253
		slowToggled = ____temp_3, -- 254
		coverToggled = ____temp_4, -- 255
		cartGripLatch = ____temp_5 -- 256
	} -- 256
end -- 227
function TouchControls.prototype.syncContext(self, params) -- 260
	self.time = self.time + math.min( -- 261
		0.05, -- 261
		math.max(0, params.dt) -- 261
	) -- 261
	self.portraitTalentCards = {} -- 262
	self.portraitModalPills = {} -- 263
	self.portraitCraftCards = {} -- 264
	self.portraitReloadPadVis = nil -- 265
	self.tacticalPill = nil -- 266
	self.lastScreen = params.screen -- 267
	self.lastPlay = params.play -- 268
	local vp = params.viewport -- 270
	local p = params.play -- 271
	local router = params.router -- 272
	local pDel = self.portraitDelegate -- 273
	local isPortrait = pDel ~= nil and vp.isPortrait -- 274
	local overlayScale = isPortrait and math.max(1, vp.portraitScale) or vp.uiScale -- 275
	local ovW = vp.fullW / math.max(0.25, overlayScale) -- 276
	local ovH = vp.fullH / math.max(0.25, overlayScale) -- 277
	local deckHOv = vp.deckH / math.max(0.25, overlayScale) -- 278
	local safeL = vp.safe.left / math.max(0.25, overlayScale) -- 279
	local safeR = vp.safe.right / math.max(0.25, overlayScale) -- 280
	local safeT = vp.safe.top / math.max(0.25, overlayScale) -- 281
	local safeB = vp.safe.bottom / math.max(0.25, overlayScale) -- 282
	local overlayActive = params.overlayActive -- 284
	local sc = router.settings.touchScale -- 285
	local isPlayMode = params.mode == 1 and params.screen == "play" and p ~= nil -- 287
	local gameplayActive = isPlayMode -- 288
	local modal = not isPlayMode or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or params.ledgerOpen == true -- 289
	local cutsceneBlocking = isPlayMode and p ~= nil and isCutsceneBlockingPlay(p) -- 291
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 293
	local cart = p ~= nil and p.room.cart or nil -- 294
	local cartNearby = p ~= nil and cart ~= nil and not p.cartDocked and cart.bodyW > 0 and (p.gripping or p:cartHandleInReach()) -- 295
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed -- 297
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 298
	local gateWait = isPlayMode and p ~= nil and p.phase == "gate-wait" -- 299
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not gateWait and not p.gripping and not cutsceneBlocking and not modal and p.escort.state ~= "calming" -- 300
	local buttons = {} -- 303
	local rectZones = {} -- 304
	local pGeom = isPortrait and pDel ~= nil and pDel:computeStickGeom( -- 306
		vp, -- 307
		ovW, -- 307
		safeL, -- 307
		safeB, -- 307
		sc -- 307
	) or nil -- 307
	local stickMaxR = pGeom ~= nil and pGeom.stickMaxR or STICK_BASE_R_LANDSCAPE * sc -- 309
	local stickDefaultX = pGeom ~= nil and pGeom.stickDefaultX or safeL + 126 * sc -- 310
	local stickDefaultY = pGeom ~= nil and pGeom.stickDefaultY or safeB + 126 * sc -- 311
	local stickZoneMaxX = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxX or ovW * 0.46) -- 312
	local stickZoneMaxY = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxY or ovH - 110) -- 313
	local bottleCancelCenter = {x = ovW - safeR - 106 * sc, y = safeB + 124 * sc, r = 44 * sc} -- 315
	local fireCancelCenter = isPortrait and ({ -- 316
		x = ovW * 0.5, -- 317
		y = math.max(safeB + 40 * sc, deckHOv - 38 * sc), -- 317
		r = 34 * sc -- 317
	}) or ({x = ovW - safeR - 278 * sc, y = safeB + 236 * sc, r = 38 * sc}) -- 317
	if overlayActive then -- 317
		if isPortrait and pDel ~= nil then -- 317
			pDel:pushTopButtons( -- 323
				buttons, -- 324
				vp, -- 324
				ovW, -- 324
				ovH, -- 324
				safeR, -- 324
				gameplayActive, -- 324
				p, -- 324
				params.isMuted, -- 325
				params.isFullscreen, -- 325
				params.canToggleFullscreen -- 325
			) -- 325
		elseif isPlayMode and not modal then -- 325
			local px = ovW - safeR - 112 -- 328
			local py = ovH - safeT - 66 -- 329
			buttons[#buttons + 1] = { -- 330
				id = "pause", -- 331
				x = px + 46, -- 332
				y = py + 21, -- 333
				r = 28, -- 334
				shape = "pill", -- 335
				rect = Rect(px, py, 94, 42), -- 336
				label = "暂歇", -- 337
				accent = "silk", -- 338
				active = false, -- 339
				highlighted = false, -- 340
				progress = 0, -- 341
				dimmed = false -- 342
			} -- 342
			if params.showWebTopPills then -- 342
				local mw = 58 -- 345
				local mx = px - mw - 10 -- 346
				buttons[#buttons + 1] = { -- 347
					id = "mute", -- 348
					x = mx + mw * 0.5, -- 349
					y = py + 21, -- 350
					r = 22, -- 351
					shape = "pill", -- 352
					rect = Rect(mx, py + 4, mw, 34), -- 353
					label = params.isMuted and "静音" or "有声", -- 354
					accent = params.isMuted and "rouge" or "cyan", -- 355
					active = params.isMuted, -- 356
					highlighted = false, -- 357
					progress = 0, -- 358
					dimmed = false -- 359
				} -- 359
				if params.canToggleFullscreen then -- 359
					local fw = 58 -- 362
					local fx = mx - fw - 8 -- 363
					buttons[#buttons + 1] = { -- 364
						id = "fullscreen", -- 365
						x = fx + fw * 0.5, -- 366
						y = py + 21, -- 367
						r = 22, -- 368
						shape = "pill", -- 369
						rect = Rect(fx, py + 4, fw, 34), -- 370
						label = params.isFullscreen and "窗口" or "全屏", -- 371
						accent = "silk", -- 372
						active = params.isFullscreen, -- 373
						highlighted = false, -- 374
						progress = 0, -- 375
						dimmed = false -- 376
					} -- 376
				end -- 376
			end -- 376
		end -- 376
	end -- 376
	if isPortrait and pDel ~= nil and overlayActive and params.screen ~= "splash" and (not gameplayActive or isPlayMode and p ~= nil and p.paused) then -- 376
		pDel:pushMenuNavButtons( -- 386
			buttons, -- 386
			vp, -- 386
			ovW, -- 386
			safeL, -- 386
			safeR, -- 386
			safeB -- 386
		) -- 386
	end -- 386
	local prompt -- 390
	local portraitReloadPad -- 391
	if isPlayMode and p ~= nil and not p.paused and not cutsceneBlocking then -- 391
		local function addZone(id, b) -- 393
			rectZones[#rectZones + 1] = { -- 394
				id = id, -- 394
				rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 394
			} -- 394
		end -- 393
		if p.reloadOpen and isPortrait and overlayActive and deckHOv >= 168 then -- 393
			local wheel = params.reloadWheelLayout or ({panelCenterX = 940, panelCenterY = 374, cellStep = 66}) -- 401
			local padX = math.max(14, safeL + 12) -- 402
			local btnY = safeB + 32 -- 403
			local btnH = 38 -- 404
			local gridBot = btnY + btnH + 22 -- 405
			local gridTop = deckHOv - 20 -- 406
			local availH = math.max(108, gridTop - gridBot) -- 407
			local step = math.max( -- 408
				46, -- 408
				math.min( -- 408
					72, -- 408
					math.min((ovW - padX * 2 - 44) * 0.44, availH * 0.42) -- 408
				) -- 408
			) -- 408
			local cx = ovW * 0.5 -- 409
			local cy = gridBot + availH * 0.5 -- 410
			local padHalf = step + 34 -- 411
			local padRect = Rect(cx - padHalf, cy - padHalf, padHalf * 2, padHalf * 2) -- 412
			portraitReloadPad = { -- 413
				cx = cx, -- 414
				cy = cy, -- 415
				step = step, -- 416
				wheelCx = wheel.panelCenterX, -- 417
				wheelCy = wheel.panelCenterY, -- 418
				wheelStep = wheel.cellStep, -- 419
				rect = padRect -- 420
			} -- 420
			self.portraitReloadPadVis = { -- 422
				cx = cx, -- 422
				cy = cy, -- 422
				step = step, -- 422
				rect = padRect, -- 422
				path = __TS__ArraySlice(p.reloadPath) -- 422
			} -- 422
			local hasAmmo = p:canUseAmmoPack() -- 424
			local gap = 8 -- 425
			local availW = ovW - padX * 2 -- 426
			local count = hasAmmo and 3 or 2 -- 427
			local bw = (availW - gap * (count - 1)) / count -- 428
			local rReset = Rect(padX, btnY, bw, btnH) -- 429
			local rCancel = Rect(padX + bw + gap, btnY, bw, btnH) -- 430
			rectZones[#rectZones + 1] = {id = "reload:reset", rect = rReset} -- 431
			rectZones[#rectZones + 1] = {id = "reload:cancel", rect = rCancel} -- 432
			local ____self_portraitModalPills_8 = self.portraitModalPills -- 432
			____self_portraitModalPills_8[#____self_portraitModalPills_8 + 1] = { -- 433
				id = "reload:reset", -- 433
				rect = rReset, -- 433
				label = "重画", -- 433
				accent = "rouge", -- 433
				highlighted = #p.reloadPath > 1 -- 433
			} -- 433
			local ____self_portraitModalPills_9 = self.portraitModalPills -- 433
			____self_portraitModalPills_9[#____self_portraitModalPills_9 + 1] = { -- 434
				id = "reload:cancel", -- 434
				rect = rCancel, -- 434
				label = "收起盘面", -- 434
				accent = "silk", -- 434
				highlighted = false -- 434
			} -- 434
			if hasAmmo then -- 434
				local rAmmo = Rect(padX + (bw + gap) * 2, btnY, bw, btnH) -- 436
				rectZones[#rectZones + 1] = {id = "reload:ammo", rect = rAmmo} -- 437
				local ____self_portraitModalPills_10 = self.portraitModalPills -- 437
				____self_portraitModalPills_10[#____self_portraitModalPills_10 + 1] = { -- 438
					id = "reload:ammo", -- 438
					rect = rAmmo, -- 438
					label = "弹包 ×" .. tostring(p.run.inventory.ammo), -- 438
					accent = "amber", -- 438
					highlighted = true -- 438
				} -- 438
			end -- 438
		end -- 438
		if p.craftBench.active and isPortrait and overlayActive and deckHOv >= 168 then -- 438
			local padX = math.max(12, safeL + 10) -- 444
			local gap = 8 -- 445
			local availW = ovW - padX * 2 -- 446
			local btnY = safeB + 32 -- 447
			local btnH = 40 -- 448
			local selIdx = params.craftSelectedIdx or 0 -- 449
			local count = #CRAFT_RECIPES -- 450
			if count > 0 then -- 450
				local cardW = (availW - gap * (count - 1)) / count -- 452
				local cardY = btnY + btnH + 12 -- 453
				local cardH = math.max( -- 454
					76, -- 454
					math.min(138, deckHOv - cardY - 12) -- 454
				) -- 454
				local inv = p.run.inventory -- 455
				local ci = 0 -- 456
				do -- 456
					ci = 0 -- 457
					while ci < count do -- 457
						local rec = CRAFT_RECIPES[ci + 1] -- 458
						local r = Rect(padX + ci * (cardW + gap), cardY, cardW, cardH) -- 459
						rectZones[#rectZones + 1] = { -- 460
							id = "craft:card:" .. tostring(ci), -- 460
							rect = r -- 460
						} -- 460
						local crafted = p.run.story.craftedWeapon == rec.id -- 461
						local equipped = p.equippedWeapon == rec.id -- 462
						local miss = missingMaterials(inv, rec) -- 463
						local canCraft = not crafted and p.run.story.craftedWeapon == "" and #miss == 0 -- 464
						local costParts = {} -- 465
						if (rec.cost.wood or 0) > 0 then -- 465
							costParts[#costParts + 1] = (("木 " .. tostring(inv.wood)) .. "/") .. tostring(rec.cost.wood or 0) -- 466
						end -- 466
						if (rec.cost.bell or 0) > 0 then -- 466
							costParts[#costParts + 1] = (("铃 " .. tostring(inv.bell)) .. "/") .. tostring(rec.cost.bell or 0) -- 467
						end -- 467
						local ____self_portraitCraftCards_11 = self.portraitCraftCards -- 467
						____self_portraitCraftCards_11[#____self_portraitCraftCards_11 + 1] = { -- 468
							idx = ci, -- 469
							rect = r, -- 470
							title = rec.name, -- 471
							sub = rec.enhancedEffect == "light" and "增强 · 灯纹穿透" or "增强 · 铃纹回声", -- 472
							cost = table.concat(costParts, "  "), -- 473
							selected = ci == selIdx, -- 474
							canCraft = canCraft, -- 475
							crafted = crafted, -- 476
							equipped = equipped -- 477
						} -- 477
						ci = ci + 1 -- 457
					end -- 457
				end -- 457
				local selRec = CRAFT_RECIPES[math.max( -- 480
					0, -- 480
					math.min(count - 1, selIdx) -- 480
				) + 1] -- 480
				local selCrafted = p.run.story.craftedWeapon == selRec.id -- 481
				local selEquipped = p.equippedWeapon == selRec.id -- 482
				local selCanCraft = not selCrafted and p.run.story.craftedWeapon == "" and #missingMaterials(inv, selRec) == 0 -- 483
				local confirmW = availW * 0.62 -- 484
				local closeW = availW - confirmW - gap -- 485
				local rConf = Rect(padX, btnY, confirmW, btnH) -- 486
				local rClose = Rect(padX + confirmW + gap, btnY, closeW, btnH) -- 487
				rectZones[#rectZones + 1] = {id = "craft:confirm", rect = rConf} -- 488
				rectZones[#rectZones + 1] = {id = "craft:close", rect = rClose} -- 489
				local confLabel = selEquipped and "已佩此铳" or (selCrafted and "改佩 · " .. selRec.name or (selCanCraft and "确认打造 · " .. selRec.name or "材料不足")) -- 490
				local ____self_portraitModalPills_12 = self.portraitModalPills -- 490
				____self_portraitModalPills_12[#____self_portraitModalPills_12 + 1] = { -- 493
					id = "craft:confirm", -- 494
					rect = rConf, -- 495
					label = confLabel, -- 496
					accent = (selCanCraft or selCrafted and not selEquipped) and "amber" or "silk", -- 497
					highlighted = selCanCraft or selCrafted and not selEquipped -- 498
				} -- 498
				local ____self_portraitModalPills_13 = self.portraitModalPills -- 498
				____self_portraitModalPills_13[#____self_portraitModalPills_13 + 1] = { -- 500
					id = "craft:close", -- 501
					rect = rClose, -- 502
					label = "收起工台", -- 503
					accent = "silk", -- 504
					highlighted = false -- 505
				} -- 505
			end -- 505
		end -- 505
		if not p.reloadOpen and not p.craftBench.active then -- 505
			if not p.escortFailed and not params.ledgerOpen and params.ledgerBox and params.ledgerBox.width > 0 then -- 505
				addZone("ledger:toggle", params.ledgerBox) -- 513
			end -- 513
			if not p.escortFailed and not params.ledgerOpen and #p:getStoryTalentOffers() > 0 and params.talentToggleBox and params.talentToggleBox.width > 0 then -- 513
				addZone("talent:toggle", params.talentToggleBox) -- 517
			end -- 517
			if params.escortDeathBoxes then -- 517
				addZone("escort:retry", params.escortDeathBoxes.retry) -- 520
				addZone("escort:title", params.escortDeathBoxes.title) -- 521
			end -- 521
			do -- 521
				local i = 0 -- 523
				while i < #params.storyTalentBoxes do -- 523
					addZone( -- 524
						"talent:" .. tostring(i), -- 524
						params.storyTalentBoxes[i + 1] -- 524
					) -- 524
					i = i + 1 -- 523
				end -- 523
			end -- 523
			if isPortrait and overlayActive and deckHOv >= 160 then -- 523
				local padX = math.max(12, safeL + 10) -- 527
				local gap = 8 -- 528
				local availW = ovW - padX * 2 -- 529
				if params.ledgerOpen then -- 529
					local bw = math.min(240, availW) -- 531
					local bh = 44 -- 532
					local rClose = Rect( -- 533
						(ovW - bw) * 0.5, -- 533
						safeB + math.max(54, deckHOv * 0.42 - bh * 0.5), -- 533
						bw, -- 533
						bh -- 533
					) -- 533
					rectZones[#rectZones + 1] = {id = "ledger:close", rect = rClose} -- 534
					local ____self_portraitModalPills_14 = self.portraitModalPills -- 534
					____self_portraitModalPills_14[#____self_portraitModalPills_14 + 1] = { -- 535
						id = "ledger:close", -- 535
						rect = rClose, -- 535
						label = "合卷返回", -- 535
						accent = "rouge", -- 535
						highlighted = true -- 535
					} -- 535
				elseif p.escortFailed then -- 535
					local bw = (availW - gap) * 0.5 -- 537
					local bh = 46 -- 538
					local by = safeB + math.max(54, deckHOv * 0.42 - bh * 0.5) -- 539
					local rRetry = Rect(padX, by, bw, bh) -- 540
					local rTitle = Rect(padX + bw + gap, by, bw, bh) -- 541
					rectZones[#rectZones + 1] = {id = "escort:retry", rect = rRetry} -- 542
					rectZones[#rectZones + 1] = {id = "escort:title", rect = rTitle} -- 543
					local ____self_portraitModalPills_15 = self.portraitModalPills -- 543
					____self_portraitModalPills_15[#____self_portraitModalPills_15 + 1] = { -- 544
						id = "escort:retry", -- 544
						rect = rRetry, -- 544
						label = "重整再赴", -- 544
						accent = "amber", -- 544
						highlighted = true -- 544
					} -- 544
					local ____self_portraitModalPills_16 = self.portraitModalPills -- 544
					____self_portraitModalPills_16[#____self_portraitModalPills_16 + 1] = { -- 545
						id = "escort:title", -- 545
						rect = rTitle, -- 545
						label = "返回标题", -- 545
						accent = "silk", -- 545
						highlighted = false -- 545
					} -- 545
				elseif deckHOv >= 180 then -- 545
					local offers = p:getStoryTalentOffers() -- 547
					local count = math.min(#offers, #params.storyTalentBoxes) -- 548
					if count > 0 then -- 548
						local tall = p.talentModalActive -- 550
						local cardW = (availW - gap * (count - 1)) / count -- 551
						local togH = tall and 36 or 0 -- 552
						local cardH = tall and math.max( -- 553
							92, -- 553
							math.min(148, deckHOv - safeB - togH - 54) -- 553
						) or 48 -- 553
						local cardY = deckHOv - cardH - 10 -- 554
						do -- 554
							local ti = 0 -- 555
							while ti < count do -- 555
								local r = Rect(padX + ti * (cardW + gap), cardY, cardW, cardH) -- 556
								rectZones[#rectZones + 1] = { -- 557
									id = "talent:" .. tostring(ti), -- 557
									rect = r -- 557
								} -- 557
								local ____self_portraitTalentCards_17 = self.portraitTalentCards -- 557
								____self_portraitTalentCards_17[#____self_portraitTalentCards_17 + 1] = {slot = ti, id = offers[ti + 1], rect = r, tall = tall} -- 558
								ti = ti + 1 -- 555
							end -- 555
						end -- 555
						if tall then -- 555
							local tw = math.min(168, availW * 0.54) -- 561
							local rTog = Rect( -- 562
								(ovW - tw) * 0.5, -- 562
								math.max(safeB + 30, cardY - togH - 10), -- 562
								tw, -- 562
								togH -- 562
							) -- 562
							rectZones[#rectZones + 1] = {id = "talent:toggle", rect = rTog} -- 563
							local ____self_portraitModalPills_18 = self.portraitModalPills -- 563
							____self_portraitModalPills_18[#____self_portraitModalPills_18 + 1] = { -- 564
								id = "talent:toggle", -- 564
								rect = rTog, -- 564
								label = "收束看地形", -- 564
								accent = "silk", -- 564
								highlighted = false -- 564
							} -- 564
						end -- 564
					end -- 564
				end -- 564
			end -- 564
		end -- 564
	end -- 564
	if isPlayMode and p ~= nil and not modal and not cutsceneBlocking then -- 564
		prompt = deriveWorldPrompt(p) -- 572
		if prompt ~= nil and (string.find(prompt.keyTag, "E", nil, true) or 0) - 1 >= 0 and params.cam ~= nil and params.assistHintsEnabled then -- 572
			local keyW = math.max( -- 575
				24, -- 575
				visualTextWidth(prompt.keyTag, 15) + 16 -- 575
			) -- 575
			local labelW = visualTextWidth(prompt.label, 15) -- 576
			local pillW = keyW + labelW + 24 -- 577
			local padX = math.max(115, pillW * 0.5 + 24) -- 578
			local point = params.cam:worldToScreen(prompt.x, prompt.y) -- 579
			local sxUi = math.max( -- 580
				padX + vp.safeUi.left, -- 580
				math.min(vp.uiW - padX - vp.safeUi.right, point.x / vp.uiScale) -- 580
			) -- 580
			local syUi = math.max( -- 581
				96 + vp.safeUi.bottom, -- 581
				math.min(vp.uiH - 110 - vp.safeUi.top, point.y / vp.uiScale) -- 581
			) -- 581
			local vx = vp.stageX + (sxUi - pillW * 0.5 - 12) * vp.uiScale -- 582
			local vy = vp.stageY + (syUi - 22) * vp.uiScale -- 583
			rectZones[#rectZones + 1] = { -- 584
				id = "worldPrompt", -- 585
				rect = Rect(vx / overlayScale, vy / overlayScale, (pillW + 24) * vp.uiScale / overlayScale, 44 * vp.uiScale / overlayScale) -- 586
			} -- 586
		end -- 586
	end -- 586
	if isPlayMode and p ~= nil and not p.paused and overlayActive and not isPortrait and p.room.key == "tower" and p.phase == "tower-end" and p:towerEndReady() then -- 586
		local cx = ovW * 0.5 -- 598
		local cy = safeB + 46 -- 599
		buttons[#buttons + 1] = { -- 600
			id = "nav_confirm", -- 601
			x = cx, -- 602
			y = cy, -- 603
			r = 26, -- 604
			shape = "pill", -- 605
			rect = Rect(cx - 88, cy - 22, 176, 44), -- 606
			label = "继续 · 归程", -- 607
			accent = "amber", -- 608
			active = false, -- 609
			highlighted = true, -- 610
			progress = 0, -- 611
			dimmed = false -- 612
		} -- 612
	end -- 612
	if overlayActive and gameplayActive and p ~= nil and not modal and not cutsceneBlocking then -- 612
		local interactMeta = deriveInteractActionMeta( -- 618
			p, -- 618
			prompt or deriveWorldPrompt(p), -- 618
			cartNearby, -- 618
			router.cartGripLatched -- 618
		) -- 618
		local nearLedge = isNearLowLedgeForButton(p) -- 619
		if isPortrait and pDel ~= nil and pGeom ~= nil then -- 619
			bottleCancelCenter = pDel:pushActionButtons( -- 622
				buttons, -- 623
				vp, -- 623
				ovW, -- 623
				safeR, -- 623
				safeB, -- 623
				pGeom, -- 623
				sc, -- 623
				p, -- 624
				isPlayMode, -- 624
				canBottleAim, -- 624
				nearLedge, -- 624
				interactMeta, -- 624
				router -- 624
			) -- 624
			if not p.childMode and not peacefulRoom and not gateWait then -- 624
				local tac = p:getTacticalItemAction() -- 627
				if tac ~= nil then -- 627
					local u = pGeom.unitPortrait * sc -- 629
					local pw = math.floor(76 * u + 0.5) -- 630
					local ph = math.floor(32 * u + 0.5) -- 631
					local rightX = ovW - safeR - math.floor(64 * u + 0.5) -- 632
					local bottomY = math.max( -- 633
						safeB + math.floor(68 * u + 0.5), -- 633
						deckHOv * 0.36 -- 633
					) -- 633
					local tx = rightX - math.floor(166 * u + 0.5) -- 634
					local ty = bottomY + math.floor(56 * u + 0.5) -- 635
					local tr = Rect(tx - pw * 0.5, ty - ph * 0.5, pw, ph) -- 636
					rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr} -- 637
					self.tacticalPill = { -- 638
						rect = tr, -- 639
						label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""), -- 640
						accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber" -- 641
					} -- 641
				end -- 641
			end -- 641
		else -- 641
			local rightX = ovW - safeR - 92 * sc -- 646
			local bottomY = safeB + 110 * sc -- 647
			bottleCancelCenter = {x = rightX - 186 * sc, y = bottomY + 126 * sc, r = 42 * sc} -- 648
			fireCancelCenter = {x = rightX - 196 * sc, y = bottomY + 136 * sc, r = 38 * sc} -- 649
			local fireVis = router:getFireStickVisual() -- 650
			local inLowCeiling = isInLowArch(p) -- 651
			if gateWait then -- 651
				local ____temp_20 = ovW * 0.5 -- 656
				local ____temp_21 = safeB + 82 * sc -- 657
				local ____temp_22 = 50 * sc -- 658
				local ____interactMeta_label_23 = interactMeta.label -- 659
				local ____temp_19 -- 660
				if interactMeta.subLabel ~= "" then -- 660
					____temp_19 = interactMeta.subLabel -- 660
				else -- 660
					____temp_19 = "按住不放" -- 660
				end -- 660
				buttons[#buttons + 1] = { -- 654
					id = "interact", -- 655
					x = ____temp_20, -- 656
					y = ____temp_21, -- 657
					r = ____temp_22, -- 658
					label = ____interactMeta_label_23, -- 659
					subLabel = ____temp_19, -- 660
					accent = "amber", -- 661
					active = router:isButtonHeld("interact"), -- 662
					highlighted = true, -- 663
					progress = interactMeta.progress, -- 664
					dimmed = false -- 665
				} -- 665
			elseif not p.childMode then -- 665
				if not peacefulRoom then -- 665
					buttons[#buttons + 1] = { -- 669
						id = "fire", -- 670
						x = rightX, -- 671
						y = bottomY + 12 * sc, -- 672
						r = 44 * sc, -- 673
						label = fireVis.dragging and (fireVis.cancelHover and "松手取消" or "松手射") or "开火", -- 674
						subLabel = fireVis.dragging and "" or "拖瞄", -- 675
						accent = "rouge", -- 676
						active = router:isButtonHeld("fire"), -- 677
						highlighted = p.reloadPendingEffect ~= "", -- 678
						progress = 0, -- 679
						dimmed = p.gripping -- 680
					} -- 680
				end -- 680
				if not peacefulRoom or p.phase ~= "tower-end" then -- 680
					buttons[#buttons + 1] = { -- 684
						id = "jump", -- 685
						x = peacefulRoom and rightX or rightX - 118 * sc, -- 686
						y = peacefulRoom and bottomY + 10 * sc or bottomY - 12 * sc, -- 687
						r = 33 * sc, -- 688
						label = nearLedge and "翻越" or (peacefulRoom and "跳跃" or "翻滚"), -- 689
						accent = "cyan", -- 690
						active = router:isButtonHeld("jump"), -- 691
						highlighted = nearLedge, -- 692
						progress = 0, -- 693
						dimmed = p.gripping -- 694
					} -- 694
				end -- 694
				if not peacefulRoom then -- 694
					buttons[#buttons + 1] = { -- 698
						id = "cover", -- 699
						x = rightX - 122 * sc, -- 700
						y = bottomY + 92 * sc, -- 701
						r = 31 * sc, -- 702
						label = router.coverToggled and "离掩" or "掩体", -- 703
						accent = "cyan", -- 704
						active = router.coverToggled, -- 705
						highlighted = p.coverNear and not router.coverToggled, -- 706
						progress = 0, -- 707
						dimmed = not p.coverNear and not router.coverToggled -- 708
					} -- 708
				end -- 708
				buttons[#buttons + 1] = { -- 711
					id = "interact", -- 712
					x = rightX - 8 * sc, -- 713
					y = bottomY + 126 * sc, -- 714
					r = 36 * sc, -- 715
					label = interactMeta.label, -- 716
					subLabel = interactMeta.subLabel, -- 717
					accent = interactMeta.urgent and "rouge" or "amber", -- 718
					active = router:isButtonHeld("interact"), -- 719
					highlighted = interactMeta.available, -- 720
					progress = interactMeta.progress, -- 721
					dimmed = not interactMeta.available -- 722
				} -- 722
				local ____temp_26 = isPlayMode and not peacefulRoom -- 724
				if ____temp_26 then -- 724
					local ____opt_24 = p.room.campaign -- 724
					____temp_26 = (____opt_24 and ____opt_24.reloadPuzzle) == true -- 724
				end -- 724
				if ____temp_26 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 724
					buttons[#buttons + 1] = { -- 726
						id = "flare", -- 727
						x = rightX - 208 * sc, -- 728
						y = bottomY + 10 * sc, -- 729
						r = 28 * sc, -- 730
						label = "换弹", -- 731
						accent = "amber", -- 732
						active = false, -- 733
						highlighted = false, -- 734
						progress = 0, -- 735
						dimmed = p.gripping -- 736
					} -- 736
				end -- 736
				if isPlayMode and p.archive.artifactOwned then -- 736
					local eq = p.equippedWeapon == "time_shuttler" -- 740
					local aw = 68 * sc -- 741
					local ah = 34 * sc -- 742
					local ax = rightX - 206 * sc -- 743
					local ay = bottomY + 92 * sc -- 744
					buttons[#buttons + 1] = { -- 745
						id = "artifact", -- 746
						x = ax, -- 747
						y = ay, -- 748
						r = 24 * sc, -- 749
						shape = "pill", -- 750
						rect = Rect(ax - aw * 0.5, ay - ah * 0.5, aw, ah), -- 751
						label = eq and "收器" or "穿梭", -- 752
						accent = "amber", -- 753
						active = eq, -- 754
						highlighted = eq, -- 755
						progress = 0, -- 756
						dimmed = false -- 757
					} -- 757
				end -- 757
				if isPlayMode and not peacefulRoom then -- 757
					local tac = p:getTacticalItemAction() -- 762
					if tac ~= nil then -- 762
						local tw = 86 * sc -- 764
						local th = 36 * sc -- 765
						local tx = rightX - 206 * sc -- 766
						local ty = bottomY + 138 * sc -- 767
						local tr = Rect(tx - tw * 0.5, ty - th * 0.5, tw, th) -- 768
						rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr} -- 769
						self.tacticalPill = { -- 770
							rect = tr, -- 771
							label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""), -- 772
							accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber" -- 773
						} -- 773
					end -- 773
				end -- 773
			else -- 773
				buttons[#buttons + 1] = { -- 778
					id = "jump", -- 779
					x = rightX, -- 780
					y = bottomY + 12 * sc, -- 781
					r = 38 * sc, -- 782
					label = "跳跃", -- 783
					accent = "amber", -- 784
					active = router:isButtonHeld("jump"), -- 785
					highlighted = false, -- 786
					progress = 0, -- 787
					dimmed = p.gripping or inLowCeiling -- 788
				} -- 788
				buttons[#buttons + 1] = { -- 790
					id = "crouch", -- 791
					x = rightX - 110 * sc, -- 792
					y = bottomY - 8 * sc, -- 793
					r = 34 * sc, -- 794
					label = router.crouchToggled and "起身" or "蹲伏", -- 795
					accent = "emerald", -- 796
					active = router.crouchToggled or p.player.crouch, -- 797
					highlighted = p.scavChase and not p.player.crouch or router.crouchToggled and not inLowCeiling, -- 798
					progress = 0, -- 799
					dimmed = false -- 800
				} -- 800
				buttons[#buttons + 1] = { -- 802
					id = "cover", -- 803
					x = rightX - 202 * sc, -- 804
					y = bottomY - 14 * sc, -- 805
					r = 29 * sc, -- 806
					label = router.slowToggled and "常步" or "轻步", -- 807
					accent = "silk", -- 808
					active = router.slowToggled, -- 809
					highlighted = false, -- 810
					progress = 0, -- 811
					dimmed = false -- 812
				} -- 812
				buttons[#buttons + 1] = { -- 814
					id = "interact", -- 815
					x = rightX - 10 * sc, -- 816
					y = bottomY + 118 * sc, -- 817
					r = 36 * sc, -- 818
					label = interactMeta.label, -- 819
					subLabel = interactMeta.subLabel, -- 820
					accent = interactMeta.urgent and "rouge" or "amber", -- 821
					active = router:isButtonHeld("interact"), -- 822
					highlighted = interactMeta.available, -- 823
					progress = interactMeta.progress, -- 824
					dimmed = not interactMeta.available -- 825
				} -- 825
				if canBottleAim then -- 825
					buttons[#buttons + 1] = { -- 828
						id = "bottle", -- 829
						x = rightX - 116 * sc, -- 830
						y = bottomY + 98 * sc, -- 831
						r = 38 * sc, -- 832
						label = "投瓶", -- 833
						subLabel = "拖瞄", -- 834
						accent = "amber", -- 835
						active = router:isButtonHeld("bottle"), -- 836
						highlighted = true, -- 837
						progress = math.min(1, p.aimHold / 0.12), -- 838
						dimmed = false -- 839
					} -- 839
				end -- 839
			end -- 839
		end -- 839
	end -- 839
	local enemyTargets -- 847
	if params.enemyTargets ~= nil then -- 847
		enemyTargets = params.enemyTargets -- 849
	elseif canShoot and router.settings.aimAssist and p ~= nil then -- 849
		enemyTargets = collectAimTargets(p, params.cam, vp.stageW, vp.stageH) -- 851
	else -- 851
		enemyTargets = {} -- 853
	end -- 853
	local muzzle = p ~= nil and projectMuzzle(p, params.cam) or nil -- 856
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 857
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 858
	local ctx = { -- 860
		viewport = vp, -- 861
		overlayScale = overlayScale, -- 862
		overlayActive = overlayActive, -- 863
		activeInputMode = params.activeInputMode or "touch", -- 864
		allowAutoGameplayTouch = params.allowAutoGameplayTouch, -- 865
		allowMouseOnOverlay = params.allowMouseOnOverlay, -- 866
		modal = modal, -- 867
		gameplayActive = gameplayActive, -- 868
		cutsceneBlocking = cutsceneBlocking, -- 869
		childMode = p ~= nil and p.childMode, -- 870
		allowDepth = allowDepth, -- 871
		canShoot = canShoot, -- 872
		canBottleAim = canBottleAim, -- 873
		cartNearby = cartNearby, -- 874
		cartGripping = p ~= nil and p.gripping, -- 875
		cartUsesToggle = p ~= nil and p.room.key == "c2-granary", -- 876
		coverNear = p ~= nil and p.coverNear, -- 877
		playerRolling = p ~= nil and p.player.rollT > 0, -- 878
		inLowArch = p ~= nil and isInLowArch(p), -- 879
		inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end", -- 880
		playerFacing = p ~= nil and p.player.facing or 1, -- 881
		playerScreenX = playerScreenX, -- 882
		playerScreenY = playerScreenY, -- 883
		enemyTargets = enemyTargets, -- 884
		stickZoneMaxX = stickZoneMaxX, -- 885
		stickZoneMaxY = stickZoneMaxY, -- 886
		stickDefaultX = stickDefaultX, -- 887
		stickDefaultY = stickDefaultY, -- 888
		stickMaxR = stickMaxR, -- 889
		stickFixedOrigin = isPortrait, -- 890
		buttons = buttons, -- 891
		rectZones = rectZones, -- 892
		bottleCancelCenter = bottleCancelCenter, -- 893
		fireCancelCenter = fireCancelCenter, -- 894
		portraitReloadPad = portraitReloadPad -- 895
	} -- 895
	self.lastContext = ctx -- 898
	router:setFrameContext(ctx, params.dt) -- 899
	return ctx -- 900
end -- 260
function TouchControls.prototype.render(self, router) -- 903
	local ctx = self.lastContext -- 904
	local pDel = self.portraitDelegate -- 905
	local portraitVisible = pDel ~= nil and ctx ~= nil and ctx.viewport.isPortrait -- 906
	local visible = ctx ~= nil and (ctx.overlayActive or portraitVisible) -- 907
	if not visible then -- 907
		if not self.hasDrawn then -- 907
			return -- 911
		end -- 911
		local ____opt_31 = self.deckDraw -- 911
		if ____opt_31 ~= nil then -- 911
			____opt_31:clear() -- 913
		end -- 913
		self.padDraw:clear() -- 914
		self.padInkDraw:clear() -- 915
		self.padGlow:clear() -- 916
		self.padArt:beginFrame() -- 917
		self.padArt:endFrame() -- 918
		self.texts:hideAll() -- 919
		self.hasDrawn = false -- 920
		return -- 921
	end -- 921
	self.hasDrawn = true -- 924
	local ____opt_33 = self.deckDraw -- 924
	if ____opt_33 ~= nil then -- 924
		____opt_33:clear() -- 925
	end -- 925
	self.padDraw:clear() -- 926
	self.padInkDraw:clear() -- 927
	self.padGlow:clear() -- 928
	self.padArt:beginFrame() -- 929
	self.texts:beginFrame() -- 930
	local vp = ctx.viewport -- 932
	local sc = math.max(0.25, ctx.overlayScale) -- 933
	self.overlayRoot.scaleX = sc -- 934
	self.overlayRoot.scaleY = sc -- 935
	local ovW = vp.fullW / sc -- 937
	local ovH = vp.fullH / sc -- 938
	local baseAlpha = router.settings.touchOpacity -- 939
	if portraitVisible and pDel ~= nil and self.deckDraw ~= nil then -- 939
		pDel:drawFrame( -- 942
			self.deckDraw, -- 942
			self.padInkDraw, -- 942
			self.texts, -- 942
			ctx, -- 942
			self.lastPlay, -- 942
			ovW, -- 942
			ovH -- 942
		) -- 942
	end -- 942
	if not ctx.overlayActive then -- 942
		self.padArt:endFrame() -- 946
		self.texts:endFrame() -- 947
		return -- 948
	end -- 948
	if portraitVisible and ctx.cutsceneBlocking and ctx.inTowerEnd and not ctx.modal and self.lastPlay ~= nil and self.lastPlay:towerEndReady() then -- 948
		local rx = ovW * 0.5 -- 954
		local ry = math.max(vp.safe.bottom / sc + 54, vp.deckH / sc * 0.5) -- 955
		drawSilkVeil( -- 956
			self.padDraw, -- 956
			self.padArt, -- 956
			"touch_restart_veil", -- 956
			rx, -- 956
			ry, -- 956
			230, -- 956
			36, -- 956
			PALETTE.inkWash, -- 956
			0.78 * baseAlpha, -- 956
			1 -- 956
		) -- 956
		drawHairline( -- 957
			self.padInkDraw, -- 957
			self.padArt, -- 957
			"touch_restart_line", -- 957
			rx, -- 957
			ry + 16, -- 957
			180, -- 957
			PALETTE.amber, -- 957
			0.52 * baseAlpha, -- 957
			true, -- 957
			2 -- 957
		) -- 957
		self.texts:put( -- 958
			"xs", -- 958
			"轻触屏幕再次启程", -- 958
			rx, -- 958
			ry, -- 958
			toColor(PALETTE.amberCore), -- 958
			0.5, -- 958
			0.5, -- 958
			"Center", -- 958
			1.6, -- 958
			0.94, -- 958
			0.08 -- 958
		) -- 958
	end -- 958
	if ctx.gameplayActive and not ctx.modal and not ctx.cutsceneBlocking and ctx.stickZoneMaxX > 0 then -- 958
		self:drawStick(router, ctx, baseAlpha) -- 962
	end -- 962
	self:drawPortraitStoryTalentCards(baseAlpha) -- 965
	self:drawPortraitReloadPad(baseAlpha) -- 966
	self:drawPortraitCraftCards(baseAlpha) -- 967
	self:drawPortraitModalPills(baseAlpha) -- 968
	self:drawTacticalPill(baseAlpha) -- 969
	self:drawButtons(router, ctx, baseAlpha) -- 970
	local bottleDrag = router:getBottleDragVisual() -- 972
	local fireDrag = router:getFireStickVisual() -- 973
	local showCancel = bottleDrag.active or fireDrag.dragging or fireDrag.stageAiming -- 974
	if showCancel then -- 974
		local cx = bottleDrag.active and bottleDrag.cancelX or fireDrag.cancelX -- 976
		local cy = bottleDrag.active and bottleDrag.cancelY or fireDrag.cancelY -- 977
		local cr = bottleDrag.active and bottleDrag.cancelR or fireDrag.cancelR -- 978
		local ____bottleDrag_active_35 -- 979
		if bottleDrag.active then -- 979
			____bottleDrag_active_35 = bottleDrag.cancelHover -- 979
		else -- 979
			____bottleDrag_active_35 = fireDrag.cancelHover -- 979
		end -- 979
		local hot = ____bottleDrag_active_35 -- 979
		fillCirclePoly( -- 980
			self.padDraw, -- 981
			cx, -- 982
			cy, -- 983
			cr, -- 984
			toColor(hot and PALETTE.crimsonDeep or PALETTE.inkWash, hot and 225 or 175), -- 985
			0, -- 986
			nil, -- 987
			22 -- 988
		) -- 988
		drawRingArc( -- 990
			self.padInkDraw, -- 990
			cx, -- 990
			cy, -- 990
			cr, -- 990
			0, -- 990
			TWO_PI, -- 990
			hot and 2.2 or 1.3, -- 990
			toColor(hot and PALETTE.crimsonCore or PALETTE.rouge, hot and 245 or 185), -- 990
			22 -- 990
		) -- 990
		self.texts:put( -- 991
			"xs", -- 991
			hot and "松手取消" or "拖此取消", -- 991
			cx, -- 991
			cy, -- 991
			toColor(hot and PALETTE.crimsonCore or PALETTE.textBright), -- 991
			0.5, -- 991
			0.5, -- 991
			"Center", -- 991
			0.8, -- 991
			0.96, -- 991
			0.08 -- 991
		) -- 991
	end -- 991
	self.padArt:endFrame() -- 994
	self.texts:endFrame() -- 995
end -- 903
function TouchControls.prototype.drawStick(self, router, ctx, baseAlpha) -- 998
	local stick = router:getStickVisual() -- 999
	local stickAlpha = stick.active and math.min(1, baseAlpha + 0.16) or (ctx.viewport.isPortrait and math.min(0.95, baseAlpha * 0.92) or baseAlpha * 0.72) -- 1000
	local ringCol = stick.active and PALETTE.textBright or PALETTE.silkDim -- 1003
	fillCirclePoly( -- 1005
		self.padDraw, -- 1006
		stick.originX, -- 1007
		stick.originY, -- 1008
		stick.radius, -- 1009
		toColor(PALETTE.inkWash, (stick.active and 118 or 78) * stickAlpha), -- 1010
		0, -- 1011
		nil, -- 1012
		28 -- 1013
	) -- 1013
	drawRingArc( -- 1015
		self.padInkDraw, -- 1015
		stick.originX, -- 1015
		stick.originY, -- 1015
		stick.radius, -- 1015
		0, -- 1015
		TWO_PI, -- 1015
		stick.active and 1.5 or 1, -- 1015
		toColor(ringCol, 168 * stickAlpha), -- 1015
		28 -- 1015
	) -- 1015
	if stick.allowDepth then -- 1015
		local dOff = stick.radius - 10 -- 1018
		self.padInkDraw:drawDot( -- 1019
			Vec2(stick.originX, stick.originY + dOff), -- 1019
			2.1, -- 1019
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 1019
		) -- 1019
		self.padInkDraw:drawDot( -- 1020
			Vec2(stick.originX, stick.originY - dOff), -- 1020
			2.1, -- 1020
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 1020
		) -- 1020
		self.padInkDraw:drawDot( -- 1021
			Vec2(stick.originX - dOff, stick.originY), -- 1021
			2.1, -- 1021
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 1021
		) -- 1021
		self.padInkDraw:drawDot( -- 1022
			Vec2(stick.originX + dOff, stick.originY), -- 1022
			2.1, -- 1022
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 1022
		) -- 1022
	end -- 1022
	if ctx.childMode then -- 1022
		drawRingArc( -- 1025
			self.padInkDraw, -- 1026
			stick.originX, -- 1027
			stick.originY, -- 1028
			stick.radius * 0.64, -- 1029
			0, -- 1030
			TWO_PI, -- 1031
			0.95, -- 1032
			toColor(stick.slowZone and PALETTE.emerald or PALETTE.silkDim, (stick.slowZone and 220 or 105) * stickAlpha), -- 1033
			20 -- 1034
		) -- 1034
	end -- 1034
	local knobR = math.max(16, stick.radius * 0.36) -- 1038
	local knobAccent = stick.slowZone and PALETTE.emerald or (ctx.childMode and PALETTE.amber or PALETTE.cyan) -- 1039
	if stick.active then -- 1039
		fillRadialGlow( -- 1041
			self.padGlow, -- 1041
			stick.knobX, -- 1041
			stick.knobY, -- 1041
			knobR * 1.45, -- 1041
			knobR * 1.45, -- 1041
			toColor(knobAccent, 48 * stickAlpha), -- 1041
			Color(0, 0, 0, 0), -- 1041
			12 -- 1041
		) -- 1041
	end -- 1041
	fillCirclePoly( -- 1043
		self.padDraw, -- 1044
		stick.knobX, -- 1045
		stick.knobY, -- 1046
		knobR, -- 1047
		toColor(PALETTE.panelBgDeep, (stick.active and 215 or 155) * stickAlpha), -- 1048
		1.3, -- 1049
		toColor(stick.active and knobAccent or PALETTE.silkLine, 210 * stickAlpha), -- 1050
		22 -- 1051
	) -- 1051
	drawBlossomDot( -- 1053
		self.padInkDraw, -- 1053
		self.padArt, -- 1053
		"touch_stick_dot", -- 1053
		stick.knobX, -- 1053
		stick.knobY, -- 1053
		stick.active and 11 or 7, -- 1053
		knobAccent, -- 1053
		0.85 * stickAlpha, -- 1053
		4 -- 1053
	) -- 1053
	if stick.slowZone then -- 1053
		self.texts:put( -- 1055
			"xs", -- 1055
			"轻步", -- 1055
			stick.originX, -- 1055
			stick.originY + stick.radius + 14, -- 1055
			toColor(PALETTE.emerald), -- 1055
			0.5, -- 1055
			0.5, -- 1055
			"Center", -- 1055
			1, -- 1055
			0.9, -- 1055
			0.08 -- 1055
		) -- 1055
	end -- 1055
end -- 998
function TouchControls.prototype.drawButtons(self, router, ctx, baseAlpha) -- 1059
	local bottleDrag = router:getBottleDragVisual() -- 1060
	local fireStick = router:getFireStickVisual() -- 1061
	local fontKind = ctx.viewport.isPortrait and "xs" or "sm" -- 1062
	local i = 0 -- 1064
	do -- 1064
		i = 0 -- 1065
		while i < #ctx.buttons do -- 1065
			do -- 1065
				local b = ctx.buttons[i + 1] -- 1066
				local bAlpha = baseAlpha * (b.dimmed and 0.42 or ((b.active or b.highlighted) and 1 or 0.84)) -- 1067
				if bottleDrag.active and b.id ~= "bottle" and b.shape ~= "pill" then -- 1067
					bAlpha = bAlpha * 0.25 -- 1069
				end -- 1069
				local col = accentPalette(b.accent) -- 1071
				local core = accentCore(b.accent) -- 1072
				local breathe = b.highlighted and 0.86 + 0.14 * math.sin(self.time * 4.2) or 1 -- 1073
				if b.shape == "pill" and b.rect ~= nil then -- 1073
					local r = b.rect -- 1076
					local fillCol = b.active and toColor(col, 110 * bAlpha) or toColor(PALETTE.inkWash, 175 * bAlpha) -- 1077
					self.padDraw:drawRoundedRect( -- 1080
						r, -- 1081
						6, -- 1082
						fillCol, -- 1083
						b.active and 1.4 or 1, -- 1084
						toColor((b.active or b.highlighted) and col or PALETTE.silkLine, 200 * bAlpha) -- 1085
					) -- 1085
					if b.id == "pause" and not ctx.viewport.isPortrait then -- 1085
						local icX = r.x + 22 -- 1088
						local icY = r.y + r.height * 0.5 -- 1089
						drawRingArc( -- 1090
							self.padInkDraw, -- 1090
							icX, -- 1090
							icY, -- 1090
							9, -- 1090
							0, -- 1090
							TWO_PI, -- 1090
							1, -- 1090
							toColor(PALETTE.silkLine, 175 * bAlpha), -- 1090
							16 -- 1090
						) -- 1090
						self.padInkDraw:drawSegment( -- 1091
							Vec2(icX - 2.6, icY - 3.6), -- 1091
							Vec2(icX - 2.6, icY + 3.6), -- 1091
							1.5, -- 1091
							toColor(PALETTE.textBright, 225 * bAlpha) -- 1091
						) -- 1091
						self.padInkDraw:drawSegment( -- 1092
							Vec2(icX + 2.6, icY - 3.6), -- 1092
							Vec2(icX + 2.6, icY + 3.6), -- 1092
							1.5, -- 1092
							toColor(PALETTE.textBright, 225 * bAlpha) -- 1092
						) -- 1092
						self.texts:put( -- 1093
							"xs", -- 1093
							b.label, -- 1093
							r.x + r.width * 0.5 + 10, -- 1093
							icY, -- 1093
							toColor(PALETTE.textBright), -- 1093
							0.5, -- 1093
							0.5, -- 1093
							"Center", -- 1093
							1, -- 1093
							0.94 * bAlpha, -- 1093
							0.08 -- 1093
						) -- 1093
					else -- 1093
						if b.toggle and b.active then -- 1093
							drawDiamond( -- 1096
								self.padInkDraw, -- 1096
								r.x + 11, -- 1096
								r.y + r.height * 0.5, -- 1096
								3.8, -- 1096
								3.8, -- 1096
								toColor(col, 235) -- 1096
							) -- 1096
						end -- 1096
						self.texts:put( -- 1098
							"xs", -- 1099
							b.label, -- 1100
							r.x + r.width * 0.5 + (b.toggle and b.active and 4 or 0), -- 1101
							r.y + r.height * 0.5, -- 1102
							toColor(b.active and core or PALETTE.textBright), -- 1103
							0.5, -- 1104
							0.5, -- 1105
							"Center", -- 1106
							0.6, -- 1107
							math.min(1, bAlpha + 0.08), -- 1108
							0.08 -- 1109
						) -- 1109
					end -- 1109
					goto __continue107 -- 1112
				end -- 1112
				if b.active or b.highlighted then -- 1112
					fillRadialGlow( -- 1116
						self.padGlow, -- 1117
						b.x, -- 1118
						b.y, -- 1119
						b.r * 1.38, -- 1120
						b.r * 1.38, -- 1121
						toColor(col, (b.active and 64 or 36) * bAlpha * breathe), -- 1122
						Color(col.r, col.g, col.b, 0), -- 1123
						12 -- 1124
					) -- 1124
				end -- 1124
				fillCirclePoly( -- 1128
					self.padDraw, -- 1129
					b.x, -- 1130
					b.y, -- 1131
					b.r, -- 1132
					toColor(b.active and PALETTE.inkWarm or PALETTE.inkWash, (b.active and 195 or 142) * bAlpha), -- 1133
					0, -- 1134
					nil, -- 1135
					24 -- 1136
				) -- 1136
				drawRingArc( -- 1138
					self.padInkDraw, -- 1139
					b.x, -- 1140
					b.y, -- 1141
					b.r, -- 1142
					0, -- 1143
					TWO_PI, -- 1144
					b.active and 2 or (b.highlighted and 1.5 or 1.05), -- 1145
					toColor((b.active or b.highlighted) and col or PALETTE.silkDim, (b.active and 235 or 185) * bAlpha), -- 1146
					24 -- 1147
				) -- 1147
				drawRingArc( -- 1149
					self.padInkDraw, -- 1150
					b.x, -- 1151
					b.y, -- 1152
					b.r - 4.2, -- 1153
					0, -- 1154
					TWO_PI, -- 1155
					0.7, -- 1156
					toColor(PALETTE.silkLine, (b.active and 110 or 52) * bAlpha), -- 1157
					20 -- 1158
				) -- 1158
				if b.progress > 0.02 then -- 1158
					drawRingArc( -- 1162
						self.padInkDraw, -- 1163
						b.x, -- 1164
						b.y, -- 1165
						b.r + 4, -- 1166
						HALF_PI, -- 1167
						-TWO_PI * math.min(1, b.progress), -- 1168
						2.6, -- 1169
						toColor(PALETTE.amberCore, 240), -- 1170
						28 -- 1171
					) -- 1171
				end -- 1171
				local hasSub = b.subLabel ~= nil and b.subLabel ~= "" -- 1175
				self.texts:put( -- 1176
					fontKind, -- 1177
					b.label, -- 1178
					b.x, -- 1179
					hasSub and b.y + 6 or b.y, -- 1180
					toColor(b.active and core or (b.dimmed and PALETTE.textDim or PALETTE.textBright)), -- 1181
					0.5, -- 1182
					0.5, -- 1183
					"Center", -- 1184
					0.6, -- 1185
					bAlpha, -- 1186
					0.08 -- 1187
				) -- 1187
				if hasSub and b.subLabel ~= nil then -- 1187
					self.texts:put( -- 1190
						"xs", -- 1191
						b.subLabel, -- 1192
						b.x, -- 1193
						b.y - (ctx.viewport.isPortrait and 11 or 14), -- 1194
						toColor(b.active and core or PALETTE.textDim), -- 1195
						0.5, -- 1196
						0.5, -- 1197
						"Center", -- 1198
						0.4, -- 1199
						bAlpha * 0.85, -- 1200
						0.06 -- 1201
					) -- 1201
				end -- 1201
				if b.id == "fire" and fireStick.active and fireStick.dragging then -- 1201
					self.padInkDraw:drawSegment( -- 1206
						Vec2(fireStick.originX, fireStick.originY), -- 1206
						Vec2(fireStick.knobX, fireStick.knobY), -- 1206
						1.4, -- 1206
						toColor(PALETTE.rouge, 190) -- 1206
					) -- 1206
					fillCirclePoly( -- 1207
						self.padDraw, -- 1207
						fireStick.knobX, -- 1207
						fireStick.knobY, -- 1207
						12, -- 1207
						toColor(PALETTE.rouge, 210), -- 1207
						1.2, -- 1207
						toColor(PALETTE.crimsonCore, 240), -- 1207
						16 -- 1207
					) -- 1207
				end -- 1207
			end -- 1207
			::__continue107:: -- 1207
			i = i + 1 -- 1065
		end -- 1065
	end -- 1065
end -- 1059
function TouchControls.prototype.drawPortraitStoryTalentCards(self, alpha) -- 1212
	local i = 0 -- 1213
	do -- 1213
		i = 0 -- 1214
		while i < #self.portraitTalentCards do -- 1214
			local card = self.portraitTalentCards[i + 1] -- 1215
			local meta = resolveTalentVisual(card.id) -- 1216
			local catalog = TALENT_CATALOG[card.id] -- 1217
			local r = card.rect -- 1218
			local cx = r.x + r.width * 0.5 -- 1219
			local cy = r.y + r.height * 0.5 -- 1220
			self.padDraw:drawRoundedRect( -- 1221
				r, -- 1222
				6, -- 1223
				toColor( -- 1224
					PALETTE.panelBgDeep, -- 1224
					math.floor(236 * alpha + 0.5) -- 1224
				), -- 1224
				1.3, -- 1225
				toColor( -- 1226
					meta.accent, -- 1226
					math.floor(220 * alpha + 0.5) -- 1226
				) -- 1226
			) -- 1226
			if card.tall then -- 1226
				local topY = r.y + r.height - 20 -- 1229
				drawTalentGlyph( -- 1230
					self.padInkDraw, -- 1230
					r.x + 17, -- 1230
					topY, -- 1230
					8.5, -- 1230
					card.id, -- 1230
					meta.accent, -- 1230
					math.min(1, alpha + 0.1), -- 1230
					meta.accentCore -- 1230
				) -- 1230
				self.texts:put( -- 1231
					"xs", -- 1232
					(meta.title .. "·") .. meta.category, -- 1233
					r.x + 30, -- 1234
					topY, -- 1235
					toColor(PALETTE.textBright), -- 1236
					0, -- 1237
					0.5, -- 1238
					"Left", -- 1239
					0.4, -- 1240
					math.min(1, alpha + 0.14), -- 1241
					0.06 -- 1242
				) -- 1242
				local desc = catalog and catalog.shortDesc or (talentNames[card.id] or "行军备策") -- 1244
				self.texts:put( -- 1245
					"xs", -- 1246
					desc, -- 1247
					cx, -- 1248
					cy + 2, -- 1249
					toColor(meta.accentCore), -- 1250
					0.5, -- 1251
					0.5, -- 1252
					"Center", -- 1253
					0.2, -- 1254
					math.min(1, alpha + 0.1), -- 1255
					0.05 -- 1256
				) -- 1256
				self.texts:put( -- 1258
					"xs", -- 1259
					"轻触落印", -- 1260
					cx, -- 1261
					r.y + 16, -- 1262
					toColor(PALETTE.amberCore), -- 1263
					0.5, -- 1264
					0.5, -- 1265
					"Center", -- 1266
					0.6, -- 1267
					math.min(1, alpha + 0.12), -- 1268
					0.06 -- 1269
				) -- 1269
			else -- 1269
				drawTalentGlyph( -- 1272
					self.padInkDraw, -- 1272
					r.x + 17, -- 1272
					cy, -- 1272
					8.5, -- 1272
					card.id, -- 1272
					meta.accent, -- 1272
					math.min(1, alpha + 0.1), -- 1272
					meta.accentCore -- 1272
				) -- 1272
				self.texts:put( -- 1273
					"xs", -- 1274
					meta.title .. " · 落印", -- 1275
					r.x + 31, -- 1276
					cy, -- 1277
					toColor(meta.accentCore), -- 1278
					0, -- 1279
					0.5, -- 1280
					"Left", -- 1281
					0.4, -- 1282
					math.min(1, alpha + 0.12), -- 1283
					0.08 -- 1284
				) -- 1284
			end -- 1284
			i = i + 1 -- 1214
		end -- 1214
	end -- 1214
end -- 1212
function TouchControls.prototype.drawPortraitReloadPad(self, alpha) -- 1290
	local pad = self.portraitReloadPadVis -- 1291
	if pad == nil then -- 1291
		return -- 1292
	end -- 1292
	self.padDraw:drawRoundedRect( -- 1293
		pad.rect, -- 1294
		10, -- 1295
		toColor( -- 1296
			PALETTE.inkWash, -- 1296
			math.floor(218 * alpha + 0.5) -- 1296
		), -- 1296
		1.2, -- 1297
		toColor( -- 1298
			PALETTE.amberDim, -- 1298
			math.floor(190 * alpha + 0.5) -- 1298
		) -- 1298
	) -- 1298
	local function nodePos(idx) -- 1300
		local col = idx % 3 -- 1301
		local row = math.floor(idx / 3) -- 1302
		return {x = pad.cx + (col - 1) * pad.step, y = pad.cy + (row - 1) * pad.step} -- 1303
	end -- 1300
	local i = 0 -- 1305
	do -- 1305
		i = 0 -- 1306
		while i < 3 do -- 1306
			local hA = nodePos(i * 3) -- 1307
			local hB = nodePos(i * 3 + 2) -- 1308
			self.padInkDraw:drawSegment( -- 1309
				Vec2(hA.x, hA.y), -- 1309
				Vec2(hB.x, hB.y), -- 1309
				0.9, -- 1309
				toColor(PALETTE.silkDim, 110 * alpha) -- 1309
			) -- 1309
			local vA = nodePos(i) -- 1310
			local vB = nodePos(6 + i) -- 1311
			self.padInkDraw:drawSegment( -- 1312
				Vec2(vA.x, vA.y), -- 1312
				Vec2(vB.x, vB.y), -- 1312
				0.9, -- 1312
				toColor(PALETTE.silkDim, 110 * alpha) -- 1312
			) -- 1312
			i = i + 1 -- 1306
		end -- 1306
	end -- 1306
	do -- 1306
		i = 0 -- 1314
		while i < #pad.path - 1 do -- 1314
			local a = nodePos(pad.path[i + 1]) -- 1315
			local b = nodePos(pad.path[i + 1 + 1]) -- 1316
			self.padInkDraw:drawSegment( -- 1317
				Vec2(a.x, a.y), -- 1317
				Vec2(b.x, b.y), -- 1317
				3.4, -- 1317
				toColor(PALETTE.amberCore, 235 * alpha) -- 1317
			) -- 1317
			i = i + 1 -- 1314
		end -- 1314
	end -- 1314
	do -- 1314
		i = 0 -- 1319
		while i < 9 do -- 1319
			local pt = nodePos(i) -- 1320
			local inPath = __TS__ArrayIndexOf(pad.path, i) >= 0 -- 1321
			local isStart = i == 0 -- 1322
			local isTarget = i == 8 -- 1323
			local isBell = i == 4 -- 1324
			local isLamp = i == 2 -- 1325
			local r = (isStart or isTarget or isBell or isLamp) and 16 or 11 -- 1326
			local col = isBell and PALETTE.rouge or (isLamp and PALETTE.amberCore or (isTarget and PALETTE.cyanCore or PALETTE.textBright)) -- 1327
			fillCirclePoly( -- 1328
				self.padDraw, -- 1329
				pt.x, -- 1330
				pt.y, -- 1331
				r, -- 1332
				toColor(inPath and col or PALETTE.panelBgDeep, (inPath and 215 or 180) * alpha), -- 1333
				1.4, -- 1334
				toColor(col, (inPath and 245 or 170) * alpha), -- 1335
				16 -- 1336
			) -- 1336
			local tag = isStart and "起" or (isTarget and "终" or (isBell and "铃" or (isLamp and "灯" or ""))) -- 1338
			if tag ~= "" then -- 1338
				self.texts:put( -- 1340
					"xs", -- 1340
					tag, -- 1340
					pt.x, -- 1340
					pt.y, -- 1340
					toColor(inPath and PALETTE.inkVoid or col), -- 1340
					0.5, -- 1340
					0.5, -- 1340
					"Center", -- 1340
					0.4, -- 1340
					0.96, -- 1340
					0.06 -- 1340
				) -- 1340
			end -- 1340
			i = i + 1 -- 1319
		end -- 1319
	end -- 1319
end -- 1290
function TouchControls.prototype.drawPortraitCraftCards(self, alpha) -- 1345
	local i = 0 -- 1346
	do -- 1346
		i = 0 -- 1347
		while i < #self.portraitCraftCards do -- 1347
			local c = self.portraitCraftCards[i + 1] -- 1348
			local r = c.rect -- 1349
			local cx = r.x + r.width * 0.5 -- 1350
			local accent = c.selected and PALETTE.amberCore or (c.canCraft and PALETTE.cyan or PALETTE.silkDim) -- 1351
			self.padDraw:drawRoundedRect( -- 1352
				r, -- 1353
				6, -- 1354
				toColor( -- 1355
					c.selected and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 1355
					math.floor((c.selected and 242 or 216) * alpha + 0.5) -- 1355
				), -- 1355
				c.selected and 1.8 or 1, -- 1356
				toColor( -- 1357
					accent, -- 1357
					math.floor((c.selected and 240 or 165) * alpha + 0.5) -- 1357
				) -- 1357
			) -- 1357
			self.texts:put( -- 1359
				"xs", -- 1359
				c.title, -- 1359
				cx, -- 1359
				r.y + r.height - 18, -- 1359
				toColor(PALETTE.textBright), -- 1359
				0.5, -- 1359
				0.5, -- 1359
				"Center", -- 1359
				0.8, -- 1359
				0.96, -- 1359
				0.06 -- 1359
			) -- 1359
			self.texts:put( -- 1360
				"xs", -- 1360
				c.sub, -- 1360
				cx, -- 1360
				r.y + r.height * 0.5, -- 1360
				toColor(PALETTE.amberCore), -- 1360
				0.5, -- 1360
				0.5, -- 1360
				"Center", -- 1360
				0.4, -- 1360
				0.9, -- 1360
				0.05 -- 1360
			) -- 1360
			local foot = c.equipped and "已佩" or (c.crafted and "已制" or c.cost) -- 1361
			self.texts:put( -- 1362
				"xs", -- 1362
				foot, -- 1362
				cx, -- 1362
				r.y + 18, -- 1362
				toColor((c.canCraft or c.crafted) and PALETTE.emerald or PALETTE.rouge), -- 1362
				0.5, -- 1362
				0.5, -- 1362
				"Center", -- 1362
				0.4, -- 1362
				0.92, -- 1362
				0.05 -- 1362
			) -- 1362
			i = i + 1 -- 1347
		end -- 1347
	end -- 1347
end -- 1345
function TouchControls.prototype.drawPortraitModalPills(self, alpha) -- 1366
	local i = 0 -- 1367
	do -- 1367
		i = 0 -- 1368
		while i < #self.portraitModalPills do -- 1368
			local pill = self.portraitModalPills[i + 1] -- 1369
			local col = accentPalette(pill.accent) -- 1370
			local core = accentCore(pill.accent) -- 1371
			self.padDraw:drawRoundedRect( -- 1372
				pill.rect, -- 1373
				6, -- 1374
				toColor( -- 1375
					pill.highlighted and col or PALETTE.inkWash, -- 1375
					math.floor((pill.highlighted and 168 or 206) * alpha + 0.5) -- 1375
				), -- 1375
				pill.highlighted and 1.4 or 1, -- 1376
				toColor( -- 1377
					pill.highlighted and core or PALETTE.silkLine, -- 1377
					math.floor(220 * alpha + 0.5) -- 1377
				) -- 1377
			) -- 1377
			self.texts:put( -- 1379
				"xs", -- 1380
				pill.label, -- 1381
				pill.rect.x + pill.rect.width * 0.5, -- 1382
				pill.rect.y + pill.rect.height * 0.5, -- 1383
				toColor(pill.highlighted and PALETTE.textBright or PALETTE.textMid), -- 1384
				0.5, -- 1385
				0.5, -- 1386
				"Center", -- 1387
				0.8, -- 1388
				0.96, -- 1389
				0.06 -- 1390
			) -- 1390
			i = i + 1 -- 1368
		end -- 1368
	end -- 1368
end -- 1366
function TouchControls.prototype.drawTacticalPill(self, alpha) -- 1395
	local pill = self.tacticalPill -- 1396
	if pill == nil then -- 1396
		return -- 1397
	end -- 1397
	local col = accentPalette(pill.accent) -- 1398
	local core = accentCore(pill.accent) -- 1399
	self.padDraw:drawRoundedRect( -- 1400
		pill.rect, -- 1401
		7, -- 1402
		toColor( -- 1403
			col, -- 1403
			math.floor(145 * alpha + 0.5) -- 1403
		), -- 1403
		1.3, -- 1404
		toColor( -- 1405
			core, -- 1405
			math.floor(230 * alpha + 0.5) -- 1405
		) -- 1405
	) -- 1405
	self.texts:put( -- 1407
		"xs", -- 1408
		pill.label, -- 1409
		pill.rect.x + pill.rect.width * 0.5, -- 1410
		pill.rect.y + pill.rect.height * 0.5, -- 1411
		toColor(PALETTE.textBright), -- 1412
		0.5, -- 1413
		0.5, -- 1414
		"Center", -- 1415
		0.8, -- 1416
		math.min(1, alpha + 0.14), -- 1417
		0.06 -- 1418
	) -- 1418
end -- 1395
return ____exports -- 1395
