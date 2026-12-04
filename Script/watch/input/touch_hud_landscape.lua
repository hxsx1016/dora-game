-- [ts]: touch_hud_landscape.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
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
local ____aim_assist = require("Script.watch.input.aim_assist") -- 17
local collectAimTargets = ____aim_assist.collectAimTargets -- 17
local projectMuzzle = ____aim_assist.projectMuzzle -- 17
local ____touch_interact_meta = require("Script.watch.input.touch_interact_meta") -- 25
local deriveInteractActionMeta = ____touch_interact_meta.deriveInteractActionMeta -- 25
local ____adapter = require("Script.watch.fe.adapter") -- 27
local deriveWorldPrompt = ____adapter.deriveWorldPrompt -- 27
local ____assets = require("Script.watch.fe.assets") -- 28
local AssetSlotHost = ____assets.AssetSlotHost -- 28
local ____textpool = require("Script.watch.fe.ui.textpool") -- 30
local TextPool = ____textpool.TextPool -- 30
local ____play_prompts = require("Script.watch.fe.ui.play_prompts") -- 32
local isCutsceneBlockingPlay = ____play_prompts.isCutsceneBlockingPlay -- 32
local ____theme = require("Script.watch.fe.theme") -- 34
local PALETTE = ____theme.PALETTE -- 35
local drawBlossomDot = ____theme.drawBlossomDot -- 37
local drawDiamond = ____theme.drawDiamond -- 38
local drawHairline = ____theme.drawHairline -- 39
local drawSilkVeil = ____theme.drawSilkVeil -- 40
local fillRadialGlow = ____theme.fillRadialGlow -- 41
local toColor = ____theme.toColor -- 42
local visualTextWidth = ____theme.visualTextWidth -- 43
local TWO_PI = math.pi * 2 -- 46
local HALF_PI = math.pi * 0.5 -- 47
local STICK_BASE_R_LANDSCAPE = 64 -- 48
local function accentPalette(accent) -- 75
	if accent == "cyan" then -- 76
		return PALETTE.cyan -- 76
	end -- 76
	if accent == "amber" then -- 77
		return PALETTE.amber -- 77
	end -- 77
	if accent == "rouge" then -- 78
		return PALETTE.rouge -- 78
	end -- 78
	if accent == "emerald" then -- 79
		return PALETTE.emerald -- 79
	end -- 79
	return PALETTE.silkLine -- 80
end -- 75
local function accentCore(accent) -- 83
	if accent == "cyan" then -- 84
		return PALETTE.cyanCore -- 84
	end -- 84
	if accent == "amber" then -- 85
		return PALETTE.amberCore -- 85
	end -- 85
	if accent == "rouge" then -- 86
		return PALETTE.crimsonCore -- 86
	end -- 86
	if accent == "emerald" then -- 87
		return PALETTE.emerald -- 87
	end -- 87
	return PALETTE.textBright -- 88
end -- 83
local function drawRingArc(draw, cx, cy, r, startRad, sweepRad, thickness, color, segments) -- 91
	if segments == nil then -- 100
		segments = 28 -- 100
	end -- 100
	if r <= 1 or math.abs(sweepRad) <= 0.001 then -- 102
		return -- 102
	end -- 102
	local n = math.max( -- 103
		4, -- 103
		math.ceil(segments * math.min( -- 103
			1, -- 103
			math.abs(sweepRad) / TWO_PI -- 103
		)) -- 103
	) -- 103
	local prevX = cx + math.cos(startRad) * r -- 104
	local prevY = cy + math.sin(startRad) * r -- 105
	local i = 1 -- 106
	do -- 106
		i = 1 -- 107
		while i <= n do -- 107
			local a = startRad + sweepRad * i / n -- 108
			local nx = cx + math.cos(a) * r -- 109
			local ny = cy + math.sin(a) * r -- 110
			draw:drawSegment( -- 111
				Vec2(prevX, prevY), -- 111
				Vec2(nx, ny), -- 111
				thickness, -- 111
				color -- 111
			) -- 111
			prevX = nx -- 112
			prevY = ny -- 113
			i = i + 1 -- 107
		end -- 107
	end -- 107
end -- 91
local function fillCirclePoly(draw, cx, cy, r, fill, borderWidth, borderColor, segments) -- 117
	if borderWidth == nil then -- 123
		borderWidth = 0 -- 123
	end -- 123
	if segments == nil then -- 125
		segments = 26 -- 125
	end -- 125
	local pts = {} -- 127
	local i = 0 -- 128
	do -- 128
		i = 0 -- 129
		while i < segments do -- 129
			local a = TWO_PI * i / segments -- 130
			pts[#pts + 1] = Vec2( -- 131
				cx + math.cos(a) * r, -- 131
				cy + math.sin(a) * r -- 131
			) -- 131
			i = i + 1 -- 129
		end -- 129
	end -- 129
	if borderWidth > 0 and borderColor ~= nil then -- 133
		draw:drawPolygon(pts, fill, borderWidth, borderColor) -- 134
	else -- 134
		draw:drawPolygon(pts, fill) -- 136
	end -- 136
end -- 117
local function isNearLowLedgeForButton(p) -- 140
	if p.childMode then -- 141
		return false -- 141
	end -- 141
	local a = p.player -- 142
	local probeX = a.x + a.facing * 26 -- 143
	local i = 0 -- 144
	do -- 144
		i = 0 -- 145
		while i < #p.boxes do -- 145
			do -- 145
				local b = p.boxes[i + 1] -- 146
				if b.broken == true or b.hidden == true then -- 147
					goto __continue24 -- 147
				end -- 147
				local h = b.y1 - b.y0 -- 148
				if h >= 24 and h <= 62 and probeX >= b.x0 - 16 and probeX <= b.x1 + 16 and math.abs(a.y - b.y0) <= 14 then -- 149
					return true -- 151
				end -- 151
			end -- 151
			::__continue24:: -- 151
			i = i + 1 -- 145
		end -- 145
	end -- 145
	return false -- 154
end -- 140
local function isInLowArch(p) -- 157
	if p:isUnderLowCeiling() then -- 158
		return true -- 158
	end -- 158
	local arch = p.room.arch -- 159
	if arch.h <= 0 then -- 160
		return false -- 160
	end -- 160
	return p.player.x >= arch.x0 - 10 and p.player.x <= arch.x1 + 10 and p.player.y <= arch.y + arch.h -- 161
end -- 157
____exports.TouchControls = __TS__Class() -- 164
local TouchControls = ____exports.TouchControls -- 164
TouchControls.name = "TouchControls" -- 164
function TouchControls.prototype.____constructor(self, parent, portraitDelegate) -- 181
	self.portraitTalentCards = {} -- 175
	self.lastScreen = "title" -- 176
	self.time = 0 -- 178
	self.hasDrawn = false -- 179
	self.portraitDelegate = portraitDelegate -- 182
	self.overlayRoot = Node() -- 184
	self.overlayRoot.order = 60 -- 185
	self.overlayRoot:addTo(parent) -- 186
	if portraitDelegate ~= nil then -- 188
		local deck = DrawNode() -- 189
		deck.order = 0 -- 190
		deck:addTo(self.overlayRoot) -- 191
		self.deckDraw = deck -- 192
	end -- 192
	self.padDraw = DrawNode() -- 195
	self.padDraw.order = 2 -- 196
	self.padDraw:addTo(self.overlayRoot) -- 197
	self.padArt = __TS__New(AssetSlotHost, self.overlayRoot, 3) -- 199
	self.padInkDraw = DrawNode() -- 201
	self.padInkDraw.order = 5 -- 202
	self.padInkDraw:addTo(self.overlayRoot) -- 203
	local additive = BlendFunc("SrcAlpha", "One") -- 205
	self.padGlow = DrawNode() -- 206
	self.padGlow.order = 7 -- 207
	self.padGlow.blendFunc = additive -- 208
	self.padGlow:addTo(self.overlayRoot) -- 209
	self.texts = __TS__New(TextPool, self.overlayRoot, 10, {xs = 24, sm = 12}) -- 212
end -- 181
function TouchControls.prototype.getAllocatedLabelCount(self) -- 215
	return self.texts.totalAllocated -- 216
end -- 215
function TouchControls.prototype.getLayoutSummary(self, router) -- 219
	local buttonIds = {} -- 229
	local zoneIds = {} -- 230
	if self.lastContext ~= nil then -- 231
		local i = 0 -- 232
		do -- 232
			i = 0 -- 233
			while i < #self.lastContext.buttons do -- 233
				buttonIds[#buttonIds + 1] = self.lastContext.buttons[i + 1].id -- 234
				i = i + 1 -- 233
			end -- 233
		end -- 233
		do -- 233
			i = 0 -- 236
			while i < #self.lastContext.rectZones do -- 236
				zoneIds[#zoneIds + 1] = self.lastContext.rectZones[i + 1].id -- 237
				i = i + 1 -- 236
			end -- 236
		end -- 236
	end -- 236
	local ____buttonIds_6 = buttonIds -- 241
	local ____zoneIds_7 = zoneIds -- 242
	local ____temp_0 -- 243
	if self.lastContext ~= nil then -- 243
		____temp_0 = self.lastContext.viewport.isPortrait -- 243
	else -- 243
		____temp_0 = false -- 243
	end -- 243
	local ____temp_1 -- 244
	if self.lastContext ~= nil then -- 244
		____temp_1 = self.lastContext.overlayActive -- 244
	else -- 244
		____temp_1 = false -- 244
	end -- 244
	local ____temp_2 -- 245
	if router ~= nil then -- 245
		____temp_2 = router.crouchToggled -- 245
	else -- 245
		____temp_2 = false -- 245
	end -- 245
	local ____temp_3 -- 246
	if router ~= nil then -- 246
		____temp_3 = router.slowToggled -- 246
	else -- 246
		____temp_3 = false -- 246
	end -- 246
	local ____temp_4 -- 247
	if router ~= nil then -- 247
		____temp_4 = router.coverToggled -- 247
	else -- 247
		____temp_4 = false -- 247
	end -- 247
	local ____temp_5 -- 248
	if router ~= nil then -- 248
		____temp_5 = router.cartGripLatched -- 248
	else -- 248
		____temp_5 = false -- 248
	end -- 248
	return { -- 240
		buttonIds = ____buttonIds_6, -- 241
		zoneIds = ____zoneIds_7, -- 242
		isPortrait = ____temp_0, -- 243
		overlayActive = ____temp_1, -- 244
		crouchToggled = ____temp_2, -- 245
		slowToggled = ____temp_3, -- 246
		coverToggled = ____temp_4, -- 247
		cartGripLatch = ____temp_5 -- 248
	} -- 248
end -- 219
function TouchControls.prototype.syncContext(self, params) -- 252
	self.time = self.time + math.min( -- 253
		0.05, -- 253
		math.max(0, params.dt) -- 253
	) -- 253
	self.portraitTalentCards = {} -- 254
	self.lastScreen = params.screen -- 255
	self.lastPlay = params.play -- 256
	local vp = params.viewport -- 258
	local p = params.play -- 259
	local router = params.router -- 260
	local pDel = self.portraitDelegate -- 261
	local isPortrait = pDel ~= nil and vp.isPortrait -- 262
	local overlayScale = isPortrait and math.max(1, vp.portraitScale) or vp.uiScale -- 263
	local ovW = vp.fullW / math.max(0.25, overlayScale) -- 264
	local ovH = vp.fullH / math.max(0.25, overlayScale) -- 265
	local deckHOv = vp.deckH / math.max(0.25, overlayScale) -- 266
	local safeL = vp.safe.left / math.max(0.25, overlayScale) -- 267
	local safeR = vp.safe.right / math.max(0.25, overlayScale) -- 268
	local safeT = vp.safe.top / math.max(0.25, overlayScale) -- 269
	local safeB = vp.safe.bottom / math.max(0.25, overlayScale) -- 270
	local overlayActive = params.overlayActive -- 272
	local sc = router.settings.touchScale -- 273
	local isPlayMode = params.mode == 1 and params.screen == "play" and p ~= nil -- 275
	local gameplayActive = isPlayMode -- 276
	local modal = not isPlayMode or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or params.ledgerOpen == true -- 277
	local cutsceneBlocking = isPlayMode and p ~= nil and isCutsceneBlockingPlay(p) -- 279
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 281
	local cart = p ~= nil and p.room.cart or nil -- 282
	local cartNearby = p ~= nil and cart ~= nil and not p.cartDocked and cart.bodyW > 0 and (p.gripping or p:cartHandleInReach()) -- 283
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed -- 285
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 286
	local gateWait = isPlayMode and p ~= nil and p.phase == "gate-wait" -- 287
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not gateWait and not p.gripping and not cutsceneBlocking and not modal and p.escort.state ~= "calming" -- 288
	local buttons = {} -- 291
	local rectZones = {} -- 292
	local pGeom = isPortrait and pDel ~= nil and pDel:computeStickGeom( -- 294
		vp, -- 295
		ovW, -- 295
		safeL, -- 295
		safeB, -- 295
		sc -- 295
	) or nil -- 296
	local stickMaxR = pGeom ~= nil and pGeom.stickMaxR or STICK_BASE_R_LANDSCAPE * sc -- 297
	local stickDefaultX = pGeom ~= nil and pGeom.stickDefaultX or safeL + 126 * sc -- 298
	local stickDefaultY = pGeom ~= nil and pGeom.stickDefaultY or safeB + 126 * sc -- 299
	local stickZoneMaxX = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxX or ovW * 0.46) -- 300
	local stickZoneMaxY = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxY or ovH - 110) -- 301
	local bottleCancelCenter = {x = ovW - safeR - 106 * sc, y = safeB + 124 * sc, r = 44 * sc} -- 303
	local fireCancelCenter = isPortrait and ({ -- 304
		x = ovW * 0.5, -- 305
		y = math.max(safeB + 40 * sc, deckHOv - 38 * sc), -- 305
		r = 34 * sc -- 305
	}) or ({x = ovW - safeR - 278 * sc, y = safeB + 236 * sc, r = 38 * sc}) -- 306
	if overlayActive then -- 309
		if isPortrait and pDel ~= nil then -- 310
			pDel:pushTopButtons( -- 311
				buttons, -- 312
				vp, -- 312
				ovW, -- 312
				ovH, -- 312
				safeR, -- 312
				gameplayActive, -- 312
				p, -- 312
				params.isMuted, -- 313
				params.isFullscreen, -- 313
				params.canToggleFullscreen -- 313
			) -- 313
		elseif isPlayMode and not modal then -- 315
			local px = ovW - safeR - 112 -- 316
			local py = ovH - safeT - 66 -- 317
			buttons[#buttons + 1] = { -- 318
				id = "pause", -- 319
				x = px + 46, -- 320
				y = py + 21, -- 321
				r = 28, -- 322
				shape = "pill", -- 323
				rect = Rect(px, py, 94, 42), -- 324
				label = "暂歇", -- 325
				accent = "silk", -- 326
				active = false, -- 327
				highlighted = false, -- 328
				progress = 0, -- 329
				dimmed = false -- 330
			} -- 330
			if params.showWebTopPills then -- 332
				local mw = 58 -- 333
				local mx = px - mw - 10 -- 334
				buttons[#buttons + 1] = { -- 335
					id = "mute", -- 336
					x = mx + mw * 0.5, -- 337
					y = py + 21, -- 338
					r = 22, -- 339
					shape = "pill", -- 340
					rect = Rect(mx, py + 4, mw, 34), -- 341
					label = params.isMuted and "静音" or "有声", -- 342
					accent = params.isMuted and "rouge" or "cyan", -- 343
					active = params.isMuted, -- 344
					highlighted = false, -- 345
					progress = 0, -- 346
					dimmed = false -- 347
				} -- 347
				if params.canToggleFullscreen then -- 349
					local fw = 58 -- 350
					local fx = mx - fw - 8 -- 351
					buttons[#buttons + 1] = { -- 352
						id = "fullscreen", -- 353
						x = fx + fw * 0.5, -- 354
						y = py + 21, -- 355
						r = 22, -- 356
						shape = "pill", -- 357
						rect = Rect(fx, py + 4, fw, 34), -- 358
						label = params.isFullscreen and "窗口" or "全屏", -- 359
						accent = "silk", -- 360
						active = params.isFullscreen, -- 361
						highlighted = false, -- 362
						progress = 0, -- 363
						dimmed = false -- 364
					} -- 364
				end -- 364
			end -- 364
		end -- 364
	end -- 364
	if isPortrait and pDel ~= nil and overlayActive and params.screen ~= "splash" and (not gameplayActive or isPlayMode and p ~= nil and p.paused) then -- 372
		pDel:pushMenuNavButtons( -- 374
			buttons, -- 374
			vp, -- 374
			ovW, -- 374
			safeL, -- 374
			safeR, -- 374
			safeB -- 374
		) -- 374
	end -- 374
	local prompt -- 378
	if isPlayMode and p ~= nil and not p.paused and not p.reloadOpen and not p.craftBench.active and not cutsceneBlocking then -- 379
		local function addZone(id, b) -- 380
			rectZones[#rectZones + 1] = { -- 381
				id = id, -- 381
				rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 381
			} -- 381
		end -- 380
		if not p.escortFailed and not params.ledgerOpen and params.ledgerBox and params.ledgerBox.width > 0 then -- 385
			addZone("ledger:toggle", params.ledgerBox) -- 386
		end -- 386
		if not p.escortFailed and not params.ledgerOpen and #p:getStoryTalentOffers() > 0 and params.talentToggleBox and params.talentToggleBox.width > 0 then -- 388
			addZone("talent:toggle", params.talentToggleBox) -- 390
		end -- 390
		if params.escortDeathBoxes then -- 392
			addZone("escort:retry", params.escortDeathBoxes.retry) -- 393
			addZone("escort:title", params.escortDeathBoxes.title) -- 394
		end -- 394
		do -- 394
			local i = 0 -- 396
			while i < #params.storyTalentBoxes do -- 396
				addZone( -- 397
					"talent:" .. tostring(i), -- 397
					params.storyTalentBoxes[i + 1] -- 397
				) -- 397
				i = i + 1 -- 396
			end -- 396
		end -- 396
		if isPortrait and overlayActive and deckHOv >= 180 then -- 399
			local offers = p:getStoryTalentOffers() -- 400
			local count = math.min(#offers, #params.storyTalentBoxes) -- 401
			if count > 0 then -- 402
				local padX = math.max(12, safeL + 10) -- 403
				local gap = 8 -- 404
				local availW = ovW - padX * 2 -- 405
				local cardW = (availW - gap * (count - 1)) / count -- 406
				local cardH = 38 -- 407
				local cardY = deckHOv - cardH - 8 -- 408
				do -- 408
					local ti = 0 -- 409
					while ti < count do -- 409
						local r = Rect(padX + ti * (cardW + gap), cardY, cardW, cardH) -- 410
						rectZones[#rectZones + 1] = { -- 411
							id = "talent:" .. tostring(ti), -- 411
							rect = r -- 411
						} -- 411
						local ____self_portraitTalentCards_8 = self.portraitTalentCards -- 412
						____self_portraitTalentCards_8[#____self_portraitTalentCards_8 + 1] = {slot = ti, id = offers[ti + 1], rect = r} -- 412
						ti = ti + 1 -- 409
					end -- 409
				end -- 409
			end -- 409
		end -- 409
	end -- 409
	if isPlayMode and p ~= nil and not modal and not cutsceneBlocking then -- 417
		prompt = deriveWorldPrompt(p) -- 418
		if prompt ~= nil and (string.find(prompt.keyTag, "E", nil, true) or 0) - 1 >= 0 and params.cam ~= nil and params.assistHintsEnabled then -- 419
			local keyW = math.max( -- 421
				24, -- 421
				visualTextWidth(prompt.keyTag, 15) + 16 -- 421
			) -- 421
			local labelW = visualTextWidth(prompt.label, 15) -- 422
			local pillW = keyW + labelW + 24 -- 423
			local padX = math.max(115, pillW * 0.5 + 24) -- 424
			local point = params.cam:worldToScreen(prompt.x, prompt.y) -- 425
			local sxUi = math.max( -- 426
				padX + vp.safeUi.left, -- 426
				math.min(vp.uiW - padX - vp.safeUi.right, point.x / vp.uiScale) -- 426
			) -- 426
			local syUi = math.max( -- 427
				96 + vp.safeUi.bottom, -- 427
				math.min(vp.uiH - 110 - vp.safeUi.top, point.y / vp.uiScale) -- 427
			) -- 427
			local vx = vp.stageX + (sxUi - pillW * 0.5 - 12) * vp.uiScale -- 428
			local vy = vp.stageY + (syUi - 22) * vp.uiScale -- 429
			rectZones[#rectZones + 1] = { -- 430
				id = "worldPrompt", -- 431
				rect = Rect(vx / overlayScale, vy / overlayScale, (pillW + 24) * vp.uiScale / overlayScale, 44 * vp.uiScale / overlayScale) -- 432
			} -- 432
		end -- 432
	end -- 432
	if isPlayMode and p ~= nil and not p.paused and overlayActive and not isPortrait and p.room.key == "tower" and p.phase == "tower-end" and p:towerEndReady() then -- 442
		local cx = ovW * 0.5 -- 444
		local cy = safeB + 46 -- 445
		buttons[#buttons + 1] = { -- 446
			id = "nav_confirm", -- 447
			x = cx, -- 448
			y = cy, -- 449
			r = 26, -- 450
			shape = "pill", -- 451
			rect = Rect(cx - 88, cy - 22, 176, 44), -- 452
			label = "继续 · 归程", -- 453
			accent = "amber", -- 454
			active = false, -- 455
			highlighted = true, -- 456
			progress = 0, -- 457
			dimmed = false -- 458
		} -- 458
	end -- 458
	if overlayActive and gameplayActive and p ~= nil and not modal and not cutsceneBlocking then -- 463
		local interactMeta = deriveInteractActionMeta( -- 464
			p, -- 464
			prompt or deriveWorldPrompt(p), -- 464
			cartNearby, -- 464
			router.cartGripLatched -- 464
		) -- 464
		local nearLedge = isNearLowLedgeForButton(p) -- 465
		if isPortrait and pDel ~= nil and pGeom ~= nil then -- 467
			bottleCancelCenter = pDel:pushActionButtons( -- 468
				buttons, -- 469
				vp, -- 469
				ovW, -- 469
				safeR, -- 469
				safeB, -- 469
				pGeom, -- 469
				sc, -- 469
				p, -- 470
				isPlayMode, -- 470
				canBottleAim, -- 470
				nearLedge, -- 470
				interactMeta, -- 470
				router -- 470
			) -- 470
		else -- 470
			local rightX = ovW - safeR - 92 * sc -- 473
			local bottomY = safeB + 110 * sc -- 474
			bottleCancelCenter = {x = rightX - 186 * sc, y = bottomY + 126 * sc, r = 42 * sc} -- 475
			fireCancelCenter = {x = rightX - 196 * sc, y = bottomY + 136 * sc, r = 38 * sc} -- 476
			local fireVis = router:getFireStickVisual() -- 477
			local inLowCeiling = isInLowArch(p) -- 478
			if gateWait then -- 480
				local ____temp_10 = ovW * 0.5 -- 483
				local ____temp_11 = safeB + 82 * sc -- 484
				local ____temp_12 = 50 * sc -- 485
				local ____interactMeta_label_13 = interactMeta.label -- 486
				local ____temp_9 -- 487
				if interactMeta.subLabel ~= "" then -- 487
					____temp_9 = interactMeta.subLabel -- 487
				else -- 487
					____temp_9 = "按住不放" -- 487
				end -- 487
				buttons[#buttons + 1] = { -- 481
					id = "interact", -- 482
					x = ____temp_10, -- 483
					y = ____temp_11, -- 484
					r = ____temp_12, -- 485
					label = ____interactMeta_label_13, -- 486
					subLabel = ____temp_9, -- 487
					accent = "amber", -- 488
					active = router:isButtonHeld("interact"), -- 489
					highlighted = true, -- 490
					progress = interactMeta.progress, -- 491
					dimmed = false -- 492
				} -- 492
			elseif not p.childMode then -- 494
				if not peacefulRoom then -- 495
					buttons[#buttons + 1] = { -- 496
						id = "fire", -- 497
						x = rightX, -- 498
						y = bottomY + 12 * sc, -- 499
						r = 44 * sc, -- 500
						label = fireVis.dragging and (fireVis.cancelHover and "松手取消" or "松手射") or "开火", -- 501
						subLabel = fireVis.dragging and "" or "拖瞄", -- 502
						accent = "rouge", -- 503
						active = router:isButtonHeld("fire"), -- 504
						highlighted = p.reloadPendingEffect ~= "", -- 505
						progress = 0, -- 506
						dimmed = p.gripping -- 507
					} -- 507
				end -- 507
				if not peacefulRoom or p.phase ~= "tower-end" then -- 510
					buttons[#buttons + 1] = { -- 511
						id = "jump", -- 512
						x = peacefulRoom and rightX or rightX - 118 * sc, -- 513
						y = peacefulRoom and bottomY + 10 * sc or bottomY - 12 * sc, -- 514
						r = 33 * sc, -- 515
						label = nearLedge and "翻越" or (peacefulRoom and "跳跃" or "翻滚"), -- 516
						accent = "cyan", -- 517
						active = router:isButtonHeld("jump"), -- 518
						highlighted = nearLedge, -- 519
						progress = 0, -- 520
						dimmed = p.gripping -- 521
					} -- 521
				end -- 521
				if not peacefulRoom then -- 524
					buttons[#buttons + 1] = { -- 525
						id = "cover", -- 526
						x = rightX - 122 * sc, -- 527
						y = bottomY + 92 * sc, -- 528
						r = 31 * sc, -- 529
						label = router.coverToggled and "离掩" or "掩体", -- 530
						accent = "cyan", -- 531
						active = router.coverToggled, -- 532
						highlighted = p.coverNear and not router.coverToggled, -- 533
						progress = 0, -- 534
						dimmed = not p.coverNear and not router.coverToggled -- 535
					} -- 535
				end -- 535
				buttons[#buttons + 1] = { -- 538
					id = "interact", -- 539
					x = rightX - 8 * sc, -- 540
					y = bottomY + 126 * sc, -- 541
					r = 36 * sc, -- 542
					label = interactMeta.label, -- 543
					subLabel = interactMeta.subLabel, -- 544
					accent = interactMeta.urgent and "rouge" or "amber", -- 545
					active = router:isButtonHeld("interact"), -- 546
					highlighted = interactMeta.available, -- 547
					progress = interactMeta.progress, -- 548
					dimmed = not interactMeta.available -- 549
				} -- 549
				local ____temp_16 = isPlayMode and not peacefulRoom -- 551
				if ____temp_16 then -- 551
					local ____opt_14 = p.room.campaign -- 551
					____temp_16 = (____opt_14 and ____opt_14.reloadPuzzle) == true -- 551
				end -- 551
				if ____temp_16 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 551
					buttons[#buttons + 1] = { -- 553
						id = "flare", -- 554
						x = rightX - 208 * sc, -- 555
						y = bottomY + 10 * sc, -- 556
						r = 28 * sc, -- 557
						label = "换弹", -- 558
						accent = "amber", -- 559
						active = false, -- 560
						highlighted = false, -- 561
						progress = 0, -- 562
						dimmed = p.gripping -- 563
					} -- 563
				end -- 563
				if isPlayMode and p.archive.artifactOwned then -- 566
					local eq = p.equippedWeapon == "time_shuttler" -- 567
					local aw = 68 * sc -- 568
					local ah = 34 * sc -- 569
					local ax = rightX - 206 * sc -- 570
					local ay = bottomY + 92 * sc -- 571
					buttons[#buttons + 1] = { -- 572
						id = "artifact", -- 573
						x = ax, -- 574
						y = ay, -- 575
						r = 24 * sc, -- 576
						shape = "pill", -- 577
						rect = Rect(ax - aw * 0.5, ay - ah * 0.5, aw, ah), -- 578
						label = eq and "收器" or "穿梭", -- 579
						accent = "amber", -- 580
						active = eq, -- 581
						highlighted = eq, -- 582
						progress = 0, -- 583
						dimmed = false -- 584
					} -- 584
				end -- 584
			else -- 584
				buttons[#buttons + 1] = { -- 588
					id = "jump", -- 589
					x = rightX, -- 590
					y = bottomY + 12 * sc, -- 591
					r = 38 * sc, -- 592
					label = "跳跃", -- 593
					accent = "amber", -- 594
					active = router:isButtonHeld("jump"), -- 595
					highlighted = false, -- 596
					progress = 0, -- 597
					dimmed = p.gripping or inLowCeiling -- 598
				} -- 598
				buttons[#buttons + 1] = { -- 600
					id = "crouch", -- 601
					x = rightX - 110 * sc, -- 602
					y = bottomY - 8 * sc, -- 603
					r = 34 * sc, -- 604
					label = router.crouchToggled and "起身" or "蹲伏", -- 605
					accent = "emerald", -- 606
					active = router.crouchToggled or p.player.crouch, -- 607
					highlighted = p.scavChase and not p.player.crouch or router.crouchToggled and not inLowCeiling, -- 608
					progress = 0, -- 609
					dimmed = false -- 610
				} -- 610
				buttons[#buttons + 1] = { -- 612
					id = "cover", -- 613
					x = rightX - 202 * sc, -- 614
					y = bottomY - 14 * sc, -- 615
					r = 29 * sc, -- 616
					label = router.slowToggled and "常步" or "轻步", -- 617
					accent = "silk", -- 618
					active = router.slowToggled, -- 619
					highlighted = false, -- 620
					progress = 0, -- 621
					dimmed = false -- 622
				} -- 622
				buttons[#buttons + 1] = { -- 624
					id = "interact", -- 625
					x = rightX - 10 * sc, -- 626
					y = bottomY + 118 * sc, -- 627
					r = 36 * sc, -- 628
					label = interactMeta.label, -- 629
					subLabel = interactMeta.subLabel, -- 630
					accent = interactMeta.urgent and "rouge" or "amber", -- 631
					active = router:isButtonHeld("interact"), -- 632
					highlighted = interactMeta.available, -- 633
					progress = interactMeta.progress, -- 634
					dimmed = not interactMeta.available -- 635
				} -- 635
				if canBottleAim then -- 637
					buttons[#buttons + 1] = { -- 638
						id = "bottle", -- 639
						x = rightX - 116 * sc, -- 640
						y = bottomY + 98 * sc, -- 641
						r = 38 * sc, -- 642
						label = "投瓶", -- 643
						subLabel = "拖瞄", -- 644
						accent = "amber", -- 645
						active = router:isButtonHeld("bottle"), -- 646
						highlighted = true, -- 647
						progress = math.min(1, p.aimHold / 0.12), -- 648
						dimmed = false -- 649
					} -- 649
				end -- 649
			end -- 649
		end -- 649
	end -- 649
	local enemyTargets -- 657
	if params.enemyTargets ~= nil then -- 658
		enemyTargets = params.enemyTargets -- 659
	elseif canShoot and router.settings.aimAssist and p ~= nil then -- 660
		enemyTargets = collectAimTargets(p, params.cam, vp.stageW, vp.stageH) -- 661
	else -- 661
		enemyTargets = {} -- 663
	end -- 663
	local muzzle = p ~= nil and projectMuzzle(p, params.cam) or nil -- 666
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 667
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 668
	local ctx = { -- 670
		viewport = vp, -- 671
		overlayScale = overlayScale, -- 672
		overlayActive = overlayActive, -- 673
		allowAutoGameplayTouch = params.allowAutoGameplayTouch, -- 674
		allowMouseOnOverlay = params.allowMouseOnOverlay, -- 675
		modal = modal, -- 676
		gameplayActive = gameplayActive, -- 677
		cutsceneBlocking = cutsceneBlocking, -- 678
		childMode = p ~= nil and p.childMode, -- 679
		allowDepth = allowDepth, -- 680
		canShoot = canShoot, -- 681
		canBottleAim = canBottleAim, -- 682
		cartNearby = cartNearby, -- 683
		cartGripping = p ~= nil and p.gripping, -- 684
		cartUsesToggle = p ~= nil and p.room.key == "c2-granary", -- 685
		coverNear = p ~= nil and p.coverNear, -- 686
		playerRolling = p ~= nil and p.player.rollT > 0, -- 687
		inLowArch = p ~= nil and isInLowArch(p), -- 688
		inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end", -- 689
		playerFacing = p ~= nil and p.player.facing or 1, -- 690
		playerScreenX = playerScreenX, -- 691
		playerScreenY = playerScreenY, -- 692
		enemyTargets = enemyTargets, -- 693
		stickZoneMaxX = stickZoneMaxX, -- 694
		stickZoneMaxY = stickZoneMaxY, -- 695
		stickDefaultX = stickDefaultX, -- 696
		stickDefaultY = stickDefaultY, -- 697
		stickMaxR = stickMaxR, -- 698
		stickFixedOrigin = isPortrait, -- 699
		buttons = buttons, -- 700
		rectZones = rectZones, -- 701
		bottleCancelCenter = bottleCancelCenter, -- 702
		fireCancelCenter = fireCancelCenter -- 703
	} -- 703
	self.lastContext = ctx -- 706
	router:setFrameContext(ctx, params.dt) -- 707
	return ctx -- 708
end -- 252
function TouchControls.prototype.render(self, router) -- 711
	local ctx = self.lastContext -- 712
	local pDel = self.portraitDelegate -- 713
	local portraitVisible = pDel ~= nil and ctx ~= nil and ctx.viewport.isPortrait -- 714
	local visible = ctx ~= nil and (ctx.overlayActive or portraitVisible) -- 715
	if not visible then -- 717
		if not self.hasDrawn then -- 718
			return -- 719
		end -- 719
		local ____opt_21 = self.deckDraw -- 721
		if ____opt_21 ~= nil then -- 721
			____opt_21:clear() -- 721
		end -- 721
		self.padDraw:clear() -- 722
		self.padInkDraw:clear() -- 723
		self.padGlow:clear() -- 724
		self.padArt:beginFrame() -- 725
		self.padArt:endFrame() -- 726
		self.texts:hideAll() -- 727
		self.hasDrawn = false -- 728
		return -- 729
	end -- 729
	self.hasDrawn = true -- 732
	local ____opt_23 = self.deckDraw -- 733
	if ____opt_23 ~= nil then -- 733
		____opt_23:clear() -- 733
	end -- 733
	self.padDraw:clear() -- 734
	self.padInkDraw:clear() -- 735
	self.padGlow:clear() -- 736
	self.padArt:beginFrame() -- 737
	self.texts:beginFrame() -- 738
	local vp = ctx.viewport -- 740
	local sc = math.max(0.25, ctx.overlayScale) -- 741
	self.overlayRoot.scaleX = sc -- 742
	self.overlayRoot.scaleY = sc -- 743
	local ovW = vp.fullW / sc -- 745
	local ovH = vp.fullH / sc -- 746
	local baseAlpha = router.settings.touchOpacity -- 747
	if portraitVisible and pDel ~= nil and self.deckDraw ~= nil then -- 749
		pDel:drawFrame( -- 750
			self.deckDraw, -- 750
			self.padInkDraw, -- 750
			self.texts, -- 750
			ctx, -- 750
			self.lastPlay, -- 750
			ovW, -- 750
			ovH -- 750
		) -- 750
	end -- 750
	if not ctx.overlayActive then -- 753
		self.padArt:endFrame() -- 754
		self.texts:endFrame() -- 755
		return -- 756
	end -- 756
	if portraitVisible and ctx.cutsceneBlocking and ctx.inTowerEnd and not ctx.modal and self.lastPlay ~= nil and self.lastPlay:towerEndReady() then -- 760
		local rx = ovW * 0.5 -- 762
		local ry = math.max(vp.safe.bottom / sc + 54, vp.deckH / sc * 0.5) -- 763
		drawSilkVeil( -- 764
			self.padDraw, -- 764
			self.padArt, -- 764
			"touch_restart_veil", -- 764
			rx, -- 764
			ry, -- 764
			230, -- 764
			36, -- 764
			PALETTE.inkWash, -- 764
			0.78 * baseAlpha, -- 764
			1 -- 764
		) -- 764
		drawHairline( -- 765
			self.padInkDraw, -- 765
			self.padArt, -- 765
			"touch_restart_line", -- 765
			rx, -- 765
			ry + 16, -- 765
			180, -- 765
			PALETTE.amber, -- 765
			0.52 * baseAlpha, -- 765
			true, -- 765
			2 -- 765
		) -- 765
		self.texts:put( -- 766
			"xs", -- 766
			"轻触屏幕再次启程", -- 766
			rx, -- 766
			ry, -- 766
			toColor(PALETTE.amberCore), -- 766
			0.5, -- 766
			0.5, -- 766
			"Center", -- 766
			1.6, -- 766
			0.94, -- 766
			0.08 -- 766
		) -- 766
	end -- 766
	if ctx.gameplayActive and not ctx.modal and not ctx.cutsceneBlocking and ctx.stickZoneMaxX > 0 then -- 769
		self:drawStick(router, ctx, baseAlpha) -- 770
	end -- 770
	self:drawPortraitStoryTalentCards(baseAlpha) -- 773
	self:drawButtons(router, ctx, baseAlpha) -- 774
	local bottleDrag = router:getBottleDragVisual() -- 776
	local fireDrag = router:getFireStickVisual() -- 777
	local showCancel = bottleDrag.active or fireDrag.dragging or fireDrag.stageAiming -- 778
	if showCancel then -- 779
		local cx = bottleDrag.active and bottleDrag.cancelX or fireDrag.cancelX -- 780
		local cy = bottleDrag.active and bottleDrag.cancelY or fireDrag.cancelY -- 781
		local cr = bottleDrag.active and bottleDrag.cancelR or fireDrag.cancelR -- 782
		local ____bottleDrag_active_25 -- 783
		if bottleDrag.active then -- 783
			____bottleDrag_active_25 = bottleDrag.cancelHover -- 783
		else -- 783
			____bottleDrag_active_25 = fireDrag.cancelHover -- 783
		end -- 783
		local hot = ____bottleDrag_active_25 -- 783
		fillCirclePoly( -- 784
			self.padDraw, -- 785
			cx, -- 786
			cy, -- 787
			cr, -- 788
			toColor(hot and PALETTE.crimsonDeep or PALETTE.inkWash, hot and 225 or 175), -- 789
			0, -- 790
			nil, -- 791
			22 -- 792
		) -- 792
		drawRingArc( -- 794
			self.padInkDraw, -- 794
			cx, -- 794
			cy, -- 794
			cr, -- 794
			0, -- 794
			TWO_PI, -- 794
			hot and 2.2 or 1.3, -- 794
			toColor(hot and PALETTE.crimsonCore or PALETTE.rouge, hot and 245 or 185), -- 794
			22 -- 794
		) -- 794
		self.texts:put( -- 795
			"xs", -- 795
			hot and "松手取消" or "拖此取消", -- 795
			cx, -- 795
			cy, -- 795
			toColor(hot and PALETTE.crimsonCore or PALETTE.textBright), -- 795
			0.5, -- 795
			0.5, -- 795
			"Center", -- 795
			0.8, -- 795
			0.96, -- 795
			0.08 -- 795
		) -- 795
	end -- 795
	self.padArt:endFrame() -- 798
	self.texts:endFrame() -- 799
end -- 711
function TouchControls.prototype.drawStick(self, router, ctx, baseAlpha) -- 802
	local stick = router:getStickVisual() -- 803
	local stickAlpha = stick.active and math.min(1, baseAlpha + 0.16) or (ctx.viewport.isPortrait and math.min(0.95, baseAlpha * 0.92) or baseAlpha * 0.72) -- 804
	local ringCol = stick.active and PALETTE.textBright or PALETTE.silkDim -- 807
	fillCirclePoly( -- 809
		self.padDraw, -- 810
		stick.originX, -- 811
		stick.originY, -- 812
		stick.radius, -- 813
		toColor(PALETTE.inkWash, (stick.active and 118 or 78) * stickAlpha), -- 814
		0, -- 815
		nil, -- 816
		28 -- 817
	) -- 817
	drawRingArc( -- 819
		self.padInkDraw, -- 819
		stick.originX, -- 819
		stick.originY, -- 819
		stick.radius, -- 819
		0, -- 819
		TWO_PI, -- 819
		stick.active and 1.5 or 1, -- 819
		toColor(ringCol, 168 * stickAlpha), -- 819
		28 -- 819
	) -- 819
	if stick.allowDepth then -- 821
		local dOff = stick.radius - 10 -- 822
		self.padInkDraw:drawDot( -- 823
			Vec2(stick.originX, stick.originY + dOff), -- 823
			2.1, -- 823
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 823
		) -- 823
		self.padInkDraw:drawDot( -- 824
			Vec2(stick.originX, stick.originY - dOff), -- 824
			2.1, -- 824
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 824
		) -- 824
		self.padInkDraw:drawDot( -- 825
			Vec2(stick.originX - dOff, stick.originY), -- 825
			2.1, -- 825
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 825
		) -- 825
		self.padInkDraw:drawDot( -- 826
			Vec2(stick.originX + dOff, stick.originY), -- 826
			2.1, -- 826
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 826
		) -- 826
	end -- 826
	if ctx.childMode then -- 828
		drawRingArc( -- 829
			self.padInkDraw, -- 830
			stick.originX, -- 831
			stick.originY, -- 832
			stick.radius * 0.64, -- 833
			0, -- 834
			TWO_PI, -- 835
			0.95, -- 836
			toColor(stick.slowZone and PALETTE.emerald or PALETTE.silkDim, (stick.slowZone and 220 or 105) * stickAlpha), -- 837
			20 -- 838
		) -- 838
	end -- 838
	local knobR = math.max(16, stick.radius * 0.36) -- 842
	local knobAccent = stick.slowZone and PALETTE.emerald or (ctx.childMode and PALETTE.amber or PALETTE.cyan) -- 843
	if stick.active then -- 844
		fillRadialGlow( -- 845
			self.padGlow, -- 845
			stick.knobX, -- 845
			stick.knobY, -- 845
			knobR * 1.45, -- 845
			knobR * 1.45, -- 845
			toColor(knobAccent, 48 * stickAlpha), -- 845
			Color(0, 0, 0, 0), -- 845
			12 -- 845
		) -- 845
	end -- 845
	fillCirclePoly( -- 847
		self.padDraw, -- 848
		stick.knobX, -- 849
		stick.knobY, -- 850
		knobR, -- 851
		toColor(PALETTE.panelBgDeep, (stick.active and 215 or 155) * stickAlpha), -- 852
		1.3, -- 853
		toColor(stick.active and knobAccent or PALETTE.silkLine, 210 * stickAlpha), -- 854
		22 -- 855
	) -- 855
	drawBlossomDot( -- 857
		self.padInkDraw, -- 857
		self.padArt, -- 857
		"touch_stick_dot", -- 857
		stick.knobX, -- 857
		stick.knobY, -- 857
		stick.active and 11 or 7, -- 857
		knobAccent, -- 857
		0.85 * stickAlpha, -- 857
		4 -- 857
	) -- 857
	if stick.slowZone then -- 858
		self.texts:put( -- 859
			"xs", -- 859
			"轻步", -- 859
			stick.originX, -- 859
			stick.originY + stick.radius + 14, -- 859
			toColor(PALETTE.emerald), -- 859
			0.5, -- 859
			0.5, -- 859
			"Center", -- 859
			1, -- 859
			0.9, -- 859
			0.08 -- 859
		) -- 859
	end -- 859
end -- 802
function TouchControls.prototype.drawButtons(self, router, ctx, baseAlpha) -- 863
	local bottleDrag = router:getBottleDragVisual() -- 864
	local fireStick = router:getFireStickVisual() -- 865
	local fontKind = ctx.viewport.isPortrait and "xs" or "sm" -- 866
	local i = 0 -- 868
	do -- 868
		i = 0 -- 869
		while i < #ctx.buttons do -- 869
			do -- 869
				local b = ctx.buttons[i + 1] -- 870
				local bAlpha = baseAlpha * (b.dimmed and 0.42 or ((b.active or b.highlighted) and 1 or 0.84)) -- 871
				if bottleDrag.active and b.id ~= "bottle" and b.shape ~= "pill" then -- 872
					bAlpha = bAlpha * 0.25 -- 873
				end -- 873
				local col = accentPalette(b.accent) -- 875
				local core = accentCore(b.accent) -- 876
				local breathe = b.highlighted and 0.86 + 0.14 * math.sin(self.time * 4.2) or 1 -- 877
				if b.shape == "pill" and b.rect ~= nil then -- 879
					local r = b.rect -- 880
					local fillCol = b.active and toColor(col, 110 * bAlpha) or toColor(PALETTE.inkWash, 175 * bAlpha) -- 881
					self.padDraw:drawRoundedRect( -- 884
						r, -- 885
						6, -- 886
						fillCol, -- 887
						b.active and 1.4 or 1, -- 888
						toColor((b.active or b.highlighted) and col or PALETTE.silkLine, 200 * bAlpha) -- 889
					) -- 889
					if b.id == "pause" and not ctx.viewport.isPortrait then -- 891
						local icX = r.x + 22 -- 892
						local icY = r.y + r.height * 0.5 -- 893
						drawRingArc( -- 894
							self.padInkDraw, -- 894
							icX, -- 894
							icY, -- 894
							9, -- 894
							0, -- 894
							TWO_PI, -- 894
							1, -- 894
							toColor(PALETTE.silkLine, 175 * bAlpha), -- 894
							16 -- 894
						) -- 894
						self.padInkDraw:drawSegment( -- 895
							Vec2(icX - 2.6, icY - 3.6), -- 895
							Vec2(icX - 2.6, icY + 3.6), -- 895
							1.5, -- 895
							toColor(PALETTE.textBright, 225 * bAlpha) -- 895
						) -- 895
						self.padInkDraw:drawSegment( -- 896
							Vec2(icX + 2.6, icY - 3.6), -- 896
							Vec2(icX + 2.6, icY + 3.6), -- 896
							1.5, -- 896
							toColor(PALETTE.textBright, 225 * bAlpha) -- 896
						) -- 896
						self.texts:put( -- 897
							"xs", -- 897
							b.label, -- 897
							r.x + r.width * 0.5 + 10, -- 897
							icY, -- 897
							toColor(PALETTE.textBright), -- 897
							0.5, -- 897
							0.5, -- 897
							"Center", -- 897
							1, -- 897
							0.94 * bAlpha, -- 897
							0.08 -- 897
						) -- 897
					else -- 897
						if b.toggle and b.active then -- 899
							drawDiamond( -- 900
								self.padInkDraw, -- 900
								r.x + 11, -- 900
								r.y + r.height * 0.5, -- 900
								3.8, -- 900
								3.8, -- 900
								toColor(col, 235) -- 900
							) -- 900
						end -- 900
						self.texts:put( -- 902
							"xs", -- 903
							b.label, -- 904
							r.x + r.width * 0.5 + (b.toggle and b.active and 4 or 0), -- 905
							r.y + r.height * 0.5, -- 906
							toColor(b.active and core or PALETTE.textBright), -- 907
							0.5, -- 908
							0.5, -- 909
							"Center", -- 910
							0.6, -- 911
							math.min(1, bAlpha + 0.08), -- 912
							0.08 -- 913
						) -- 913
					end -- 913
					goto __continue90 -- 916
				end -- 916
				if b.active or b.highlighted then -- 919
					fillRadialGlow( -- 920
						self.padGlow, -- 921
						b.x, -- 922
						b.y, -- 923
						b.r * 1.38, -- 924
						b.r * 1.38, -- 925
						toColor(col, (b.active and 64 or 36) * bAlpha * breathe), -- 926
						Color(col.r, col.g, col.b, 0), -- 927
						12 -- 928
					) -- 928
				end -- 928
				fillCirclePoly( -- 932
					self.padDraw, -- 933
					b.x, -- 934
					b.y, -- 935
					b.r, -- 936
					toColor(b.active and PALETTE.inkWarm or PALETTE.inkWash, (b.active and 195 or 142) * bAlpha), -- 937
					0, -- 938
					nil, -- 939
					24 -- 940
				) -- 940
				drawRingArc( -- 942
					self.padInkDraw, -- 943
					b.x, -- 944
					b.y, -- 945
					b.r, -- 946
					0, -- 947
					TWO_PI, -- 948
					b.active and 2 or (b.highlighted and 1.5 or 1.05), -- 949
					toColor((b.active or b.highlighted) and col or PALETTE.silkDim, (b.active and 235 or 185) * bAlpha), -- 950
					24 -- 951
				) -- 951
				drawRingArc( -- 953
					self.padInkDraw, -- 954
					b.x, -- 955
					b.y, -- 956
					b.r - 4.2, -- 957
					0, -- 958
					TWO_PI, -- 959
					0.7, -- 960
					toColor(PALETTE.silkLine, (b.active and 110 or 52) * bAlpha), -- 961
					20 -- 962
				) -- 962
				if b.progress > 0.02 then -- 965
					drawRingArc( -- 966
						self.padInkDraw, -- 967
						b.x, -- 968
						b.y, -- 969
						b.r + 4, -- 970
						HALF_PI, -- 971
						-TWO_PI * math.min(1, b.progress), -- 972
						2.6, -- 973
						toColor(PALETTE.amberCore, 240), -- 974
						28 -- 975
					) -- 975
				end -- 975
				local hasSub = b.subLabel ~= nil and b.subLabel ~= "" -- 979
				self.texts:put( -- 980
					fontKind, -- 981
					b.label, -- 982
					b.x, -- 983
					hasSub and b.y + 6 or b.y, -- 984
					toColor(b.active and core or (b.dimmed and PALETTE.textDim or PALETTE.textBright)), -- 985
					0.5, -- 986
					0.5, -- 987
					"Center", -- 988
					0.6, -- 989
					bAlpha, -- 990
					0.08 -- 991
				) -- 991
				if hasSub and b.subLabel ~= nil then -- 993
					self.texts:put( -- 994
						"xs", -- 995
						b.subLabel, -- 996
						b.x, -- 997
						b.y - (ctx.viewport.isPortrait and 11 or 14), -- 998
						toColor(b.active and core or PALETTE.textDim), -- 999
						0.5, -- 1000
						0.5, -- 1001
						"Center", -- 1002
						0.4, -- 1003
						bAlpha * 0.85, -- 1004
						0.06 -- 1005
					) -- 1005
				end -- 1005
				if b.id == "fire" and fireStick.active and fireStick.dragging then -- 1009
					self.padInkDraw:drawSegment( -- 1010
						Vec2(fireStick.originX, fireStick.originY), -- 1010
						Vec2(fireStick.knobX, fireStick.knobY), -- 1010
						1.4, -- 1010
						toColor(PALETTE.rouge, 190) -- 1010
					) -- 1010
					fillCirclePoly( -- 1011
						self.padDraw, -- 1011
						fireStick.knobX, -- 1011
						fireStick.knobY, -- 1011
						12, -- 1011
						toColor(PALETTE.rouge, 210), -- 1011
						1.2, -- 1011
						toColor(PALETTE.crimsonCore, 240), -- 1011
						16 -- 1011
					) -- 1011
				end -- 1011
			end -- 1011
			::__continue90:: -- 1011
			i = i + 1 -- 869
		end -- 869
	end -- 869
end -- 863
function TouchControls.prototype.drawPortraitStoryTalentCards(self, alpha) -- 1016
	local i = 0 -- 1017
	do -- 1017
		i = 0 -- 1018
		while i < #self.portraitTalentCards do -- 1018
			local card = self.portraitTalentCards[i + 1] -- 1019
			local meta = resolveTalentVisual(card.id) -- 1020
			local r = card.rect -- 1021
			local cy = r.y + r.height * 0.5 -- 1022
			self.padDraw:drawRoundedRect( -- 1023
				r, -- 1024
				5, -- 1025
				toColor( -- 1026
					PALETTE.panelBgDeep, -- 1026
					math.floor(228 * alpha + 0.5) -- 1026
				), -- 1026
				1.2, -- 1027
				toColor( -- 1028
					meta.accent, -- 1028
					math.floor(215 * alpha + 0.5) -- 1028
				) -- 1028
			) -- 1028
			drawTalentGlyph( -- 1030
				self.padInkDraw, -- 1030
				r.x + 17, -- 1030
				cy, -- 1030
				8.5, -- 1030
				card.id, -- 1030
				meta.accent, -- 1030
				math.min(1, alpha + 0.1), -- 1030
				meta.accentCore -- 1030
			) -- 1030
			self.texts:put( -- 1031
				"xs", -- 1032
				meta.title .. " · 落印", -- 1033
				r.x + 31, -- 1034
				cy, -- 1035
				toColor(meta.accentCore), -- 1036
				0, -- 1037
				0.5, -- 1038
				"Left", -- 1039
				0.4, -- 1040
				math.min(1, alpha + 0.12), -- 1041
				0.08 -- 1042
			) -- 1042
			i = i + 1 -- 1018
		end -- 1018
	end -- 1018
end -- 1016
return ____exports -- 1016
