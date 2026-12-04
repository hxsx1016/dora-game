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
	if overlayActive then -- 306
		if isPortrait and pDel ~= nil then -- 307
			pDel:pushTopButtons( -- 308
				buttons, -- 309
				vp, -- 309
				ovW, -- 309
				ovH, -- 309
				safeR, -- 309
				gameplayActive, -- 309
				p, -- 309
				params.isMuted, -- 310
				params.isFullscreen, -- 310
				params.canToggleFullscreen -- 310
			) -- 310
		elseif isPlayMode and not modal then -- 312
			local px = ovW - safeR - 112 -- 313
			local py = ovH - safeT - 66 -- 314
			buttons[#buttons + 1] = { -- 315
				id = "pause", -- 316
				x = px + 46, -- 317
				y = py + 21, -- 318
				r = 28, -- 319
				shape = "pill", -- 320
				rect = Rect(px, py, 94, 42), -- 321
				label = "暂歇", -- 322
				accent = "silk", -- 323
				active = false, -- 324
				highlighted = false, -- 325
				progress = 0, -- 326
				dimmed = false -- 327
			} -- 327
			if params.showWebTopPills then -- 329
				local mw = 58 -- 330
				local mx = px - mw - 10 -- 331
				buttons[#buttons + 1] = { -- 332
					id = "mute", -- 333
					x = mx + mw * 0.5, -- 334
					y = py + 21, -- 335
					r = 22, -- 336
					shape = "pill", -- 337
					rect = Rect(mx, py + 4, mw, 34), -- 338
					label = params.isMuted and "静音" or "有声", -- 339
					accent = params.isMuted and "rouge" or "cyan", -- 340
					active = params.isMuted, -- 341
					highlighted = false, -- 342
					progress = 0, -- 343
					dimmed = false -- 344
				} -- 344
				if params.canToggleFullscreen then -- 346
					local fw = 58 -- 347
					local fx = mx - fw - 8 -- 348
					buttons[#buttons + 1] = { -- 349
						id = "fullscreen", -- 350
						x = fx + fw * 0.5, -- 351
						y = py + 21, -- 352
						r = 22, -- 353
						shape = "pill", -- 354
						rect = Rect(fx, py + 4, fw, 34), -- 355
						label = params.isFullscreen and "窗口" or "全屏", -- 356
						accent = "silk", -- 357
						active = params.isFullscreen, -- 358
						highlighted = false, -- 359
						progress = 0, -- 360
						dimmed = false -- 361
					} -- 361
				end -- 361
			end -- 361
		end -- 361
	end -- 361
	if isPortrait and pDel ~= nil and overlayActive and params.screen ~= "splash" and (not gameplayActive or isPlayMode and p ~= nil and p.paused) then -- 369
		pDel:pushMenuNavButtons( -- 371
			buttons, -- 371
			vp, -- 371
			ovW, -- 371
			safeL, -- 371
			safeR, -- 371
			safeB -- 371
		) -- 371
	end -- 371
	local prompt -- 375
	if isPlayMode and p ~= nil and not p.paused and not p.reloadOpen and not p.craftBench.active and not cutsceneBlocking then -- 376
		local function addZone(id, b) -- 377
			rectZones[#rectZones + 1] = { -- 378
				id = id, -- 378
				rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 378
			} -- 378
		end -- 377
		if not p.escortFailed and not params.ledgerOpen and params.ledgerBox and params.ledgerBox.width > 0 then -- 382
			addZone("ledger:toggle", params.ledgerBox) -- 383
		end -- 383
		if not p.escortFailed and not params.ledgerOpen and #p:getStoryTalentOffers() > 0 and params.talentToggleBox and params.talentToggleBox.width > 0 then -- 385
			addZone("talent:toggle", params.talentToggleBox) -- 387
		end -- 387
		if params.escortDeathBoxes then -- 389
			addZone("escort:retry", params.escortDeathBoxes.retry) -- 390
			addZone("escort:title", params.escortDeathBoxes.title) -- 391
		end -- 391
		do -- 391
			local i = 0 -- 393
			while i < #params.storyTalentBoxes do -- 393
				addZone( -- 394
					"talent:" .. tostring(i), -- 394
					params.storyTalentBoxes[i + 1] -- 394
				) -- 394
				i = i + 1 -- 393
			end -- 393
		end -- 393
		if isPortrait and overlayActive and deckHOv >= 180 then -- 396
			local offers = p:getStoryTalentOffers() -- 397
			local count = math.min(#offers, #params.storyTalentBoxes) -- 398
			if count > 0 then -- 399
				local padX = math.max(12, safeL + 10) -- 400
				local gap = 8 -- 401
				local availW = ovW - padX * 2 -- 402
				local cardW = (availW - gap * (count - 1)) / count -- 403
				local cardH = 38 -- 404
				local cardY = deckHOv - cardH - 8 -- 405
				do -- 405
					local ti = 0 -- 406
					while ti < count do -- 406
						local r = Rect(padX + ti * (cardW + gap), cardY, cardW, cardH) -- 407
						rectZones[#rectZones + 1] = { -- 408
							id = "talent:" .. tostring(ti), -- 408
							rect = r -- 408
						} -- 408
						local ____self_portraitTalentCards_8 = self.portraitTalentCards -- 409
						____self_portraitTalentCards_8[#____self_portraitTalentCards_8 + 1] = {slot = ti, id = offers[ti + 1], rect = r} -- 409
						ti = ti + 1 -- 406
					end -- 406
				end -- 406
			end -- 406
		end -- 406
	end -- 406
	if isPlayMode and p ~= nil and not modal and not cutsceneBlocking then -- 414
		prompt = deriveWorldPrompt(p) -- 415
		if prompt ~= nil and (string.find(prompt.keyTag, "E", nil, true) or 0) - 1 >= 0 and params.cam ~= nil and params.assistHintsEnabled then -- 416
			local keyW = math.max( -- 418
				24, -- 418
				visualTextWidth(prompt.keyTag, 15) + 16 -- 418
			) -- 418
			local labelW = visualTextWidth(prompt.label, 15) -- 419
			local pillW = keyW + labelW + 24 -- 420
			local padX = math.max(115, pillW * 0.5 + 24) -- 421
			local point = params.cam:worldToScreen(prompt.x, prompt.y) -- 422
			local sxUi = math.max( -- 423
				padX + vp.safeUi.left, -- 423
				math.min(vp.uiW - padX - vp.safeUi.right, point.x / vp.uiScale) -- 423
			) -- 423
			local syUi = math.max( -- 424
				96 + vp.safeUi.bottom, -- 424
				math.min(vp.uiH - 110 - vp.safeUi.top, point.y / vp.uiScale) -- 424
			) -- 424
			local vx = vp.stageX + (sxUi - pillW * 0.5 - 12) * vp.uiScale -- 425
			local vy = vp.stageY + (syUi - 22) * vp.uiScale -- 426
			rectZones[#rectZones + 1] = { -- 427
				id = "worldPrompt", -- 428
				rect = Rect(vx / overlayScale, vy / overlayScale, (pillW + 24) * vp.uiScale / overlayScale, 44 * vp.uiScale / overlayScale) -- 429
			} -- 429
		end -- 429
	end -- 429
	if isPlayMode and p ~= nil and not p.paused and overlayActive and not isPortrait and p.room.key == "tower" and p.phase == "tower-end" and p:towerEndReady() then -- 439
		local cx = ovW * 0.5 -- 441
		local cy = safeB + 46 -- 442
		buttons[#buttons + 1] = { -- 443
			id = "nav_confirm", -- 444
			x = cx, -- 445
			y = cy, -- 446
			r = 26, -- 447
			shape = "pill", -- 448
			rect = Rect(cx - 88, cy - 22, 176, 44), -- 449
			label = "继续 · 归程", -- 450
			accent = "amber", -- 451
			active = false, -- 452
			highlighted = true, -- 453
			progress = 0, -- 454
			dimmed = false -- 455
		} -- 455
	end -- 455
	if overlayActive and gameplayActive and p ~= nil and not modal and not cutsceneBlocking then -- 460
		local interactMeta = deriveInteractActionMeta( -- 461
			p, -- 461
			prompt or deriveWorldPrompt(p), -- 461
			cartNearby, -- 461
			router.cartGripLatched -- 461
		) -- 461
		local nearLedge = isNearLowLedgeForButton(p) -- 462
		if isPortrait and pDel ~= nil and pGeom ~= nil then -- 464
			bottleCancelCenter = pDel:pushActionButtons( -- 465
				buttons, -- 466
				vp, -- 466
				ovW, -- 466
				safeR, -- 466
				safeB, -- 466
				pGeom, -- 466
				sc, -- 466
				p, -- 467
				isPlayMode, -- 467
				canBottleAim, -- 467
				nearLedge, -- 467
				interactMeta, -- 467
				router -- 467
			) -- 467
		else -- 467
			local rightX = ovW - safeR - 92 * sc -- 470
			local bottomY = safeB + 110 * sc -- 471
			bottleCancelCenter = {x = rightX - 186 * sc, y = bottomY + 126 * sc, r = 42 * sc} -- 472
			if gateWait then -- 474
				local ____temp_10 = ovW * 0.5 -- 477
				local ____temp_11 = safeB + 82 * sc -- 478
				local ____temp_12 = 50 * sc -- 479
				local ____interactMeta_label_13 = interactMeta.label -- 480
				local ____temp_9 -- 481
				if interactMeta.subLabel ~= "" then -- 481
					____temp_9 = interactMeta.subLabel -- 481
				else -- 481
					____temp_9 = "按住不放" -- 481
				end -- 481
				buttons[#buttons + 1] = { -- 475
					id = "interact", -- 476
					x = ____temp_10, -- 477
					y = ____temp_11, -- 478
					r = ____temp_12, -- 479
					label = ____interactMeta_label_13, -- 480
					subLabel = ____temp_9, -- 481
					accent = "amber", -- 482
					active = router:isButtonHeld("interact"), -- 483
					highlighted = true, -- 484
					progress = interactMeta.progress, -- 485
					dimmed = false -- 486
				} -- 486
			elseif not p.childMode then -- 488
				if not peacefulRoom then -- 489
					buttons[#buttons + 1] = { -- 490
						id = "fire", -- 491
						x = rightX, -- 492
						y = bottomY + 12 * sc, -- 493
						r = 45 * sc, -- 494
						label = router:getFireStickVisual().dragging and "松手射" or "开火", -- 495
						subLabel = "拖瞄", -- 496
						accent = "rouge", -- 497
						active = router:isButtonHeld("fire"), -- 498
						highlighted = p.reloadPendingEffect ~= "", -- 499
						progress = 0, -- 500
						dimmed = p.gripping -- 501
					} -- 501
				end -- 501
				if not peacefulRoom or p.phase ~= "tower-end" then -- 504
					buttons[#buttons + 1] = { -- 505
						id = "jump", -- 506
						x = peacefulRoom and rightX or rightX - 116 * sc, -- 507
						y = peacefulRoom and bottomY + 10 * sc or bottomY - 8 * sc, -- 508
						r = 34 * sc, -- 509
						label = nearLedge and "翻越" or (peacefulRoom and "跳跃" or "翻滚"), -- 510
						accent = "cyan", -- 511
						active = router:isButtonHeld("jump"), -- 512
						highlighted = nearLedge, -- 513
						progress = 0, -- 514
						dimmed = p.gripping -- 515
					} -- 515
				end -- 515
				if not peacefulRoom then -- 518
					buttons[#buttons + 1] = { -- 519
						id = "cover", -- 520
						x = rightX - 120 * sc, -- 521
						y = bottomY + 94 * sc, -- 522
						r = 32 * sc, -- 523
						label = router.coverToggled and "离掩" or "掩体", -- 524
						accent = "cyan", -- 525
						active = router.coverToggled, -- 526
						highlighted = p.coverNear and not router.coverToggled, -- 527
						progress = 0, -- 528
						dimmed = not p.coverNear and not router.coverToggled -- 529
					} -- 529
				end -- 529
				buttons[#buttons + 1] = { -- 532
					id = "interact", -- 533
					x = rightX - 10 * sc, -- 534
					y = bottomY + 122 * sc, -- 535
					r = 36 * sc, -- 536
					label = interactMeta.label, -- 537
					subLabel = interactMeta.subLabel, -- 538
					accent = interactMeta.urgent and "rouge" or "amber", -- 539
					active = router:isButtonHeld("interact"), -- 540
					highlighted = interactMeta.available, -- 541
					progress = interactMeta.progress, -- 542
					dimmed = not interactMeta.available -- 543
				} -- 543
				local ____temp_16 = isPlayMode and not peacefulRoom -- 545
				if ____temp_16 then -- 545
					local ____opt_14 = p.room.campaign -- 545
					____temp_16 = (____opt_14 and ____opt_14.reloadPuzzle) == true -- 545
				end -- 545
				if ____temp_16 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 545
					buttons[#buttons + 1] = { -- 547
						id = "flare", -- 548
						x = rightX - 208 * sc, -- 549
						y = bottomY + 18 * sc, -- 550
						r = 28 * sc, -- 551
						label = "换弹", -- 552
						accent = "amber", -- 553
						active = false, -- 554
						highlighted = false, -- 555
						progress = 0, -- 556
						dimmed = p.gripping -- 557
					} -- 557
				end -- 557
				if isPlayMode and p.archive.artifactOwned then -- 560
					local eq = p.equippedWeapon == "time_shuttler" -- 561
					buttons[#buttons + 1] = { -- 562
						id = "artifact", -- 563
						x = rightX - 112 * sc, -- 564
						y = bottomY + 184 * sc, -- 565
						r = 27 * sc, -- 566
						label = eq and "收器" or "穿梭", -- 567
						accent = "amber", -- 568
						active = eq, -- 569
						highlighted = eq, -- 570
						progress = 0, -- 571
						dimmed = false -- 572
					} -- 572
				end -- 572
			else -- 572
				buttons[#buttons + 1] = { -- 576
					id = "jump", -- 577
					x = rightX, -- 578
					y = bottomY + 12 * sc, -- 579
					r = 38 * sc, -- 580
					label = "跳跃", -- 581
					accent = "amber", -- 582
					active = router:isButtonHeld("jump"), -- 583
					highlighted = false, -- 584
					progress = 0, -- 585
					dimmed = p.gripping -- 586
				} -- 586
				buttons[#buttons + 1] = { -- 588
					id = "crouch", -- 589
					x = rightX - 106 * sc, -- 590
					y = bottomY - 6 * sc, -- 591
					r = 34 * sc, -- 592
					label = router.crouchToggled and "起身" or "蹲伏", -- 593
					accent = "emerald", -- 594
					active = router.crouchToggled or p.player.crouch, -- 595
					highlighted = p.scavChase and not p.player.crouch, -- 596
					progress = 0, -- 597
					dimmed = false -- 598
				} -- 598
				buttons[#buttons + 1] = { -- 600
					id = "cover", -- 601
					x = rightX - 196 * sc, -- 602
					y = bottomY - 16 * sc, -- 603
					r = 29 * sc, -- 604
					label = router.slowToggled and "常步" or "轻步", -- 605
					accent = "silk", -- 606
					active = router.slowToggled, -- 607
					highlighted = false, -- 608
					progress = 0, -- 609
					dimmed = false -- 610
				} -- 610
				buttons[#buttons + 1] = { -- 612
					id = "interact", -- 613
					x = rightX - 12 * sc, -- 614
					y = bottomY + 114 * sc, -- 615
					r = 36 * sc, -- 616
					label = interactMeta.label, -- 617
					subLabel = interactMeta.subLabel, -- 618
					accent = interactMeta.urgent and "rouge" or "amber", -- 619
					active = router:isButtonHeld("interact"), -- 620
					highlighted = interactMeta.available, -- 621
					progress = interactMeta.progress, -- 622
					dimmed = not interactMeta.available -- 623
				} -- 623
				if canBottleAim then -- 625
					buttons[#buttons + 1] = { -- 626
						id = "bottle", -- 627
						x = rightX - 114 * sc, -- 628
						y = bottomY + 98 * sc, -- 629
						r = 38 * sc, -- 630
						label = "投瓶", -- 631
						subLabel = "拖瞄", -- 632
						accent = "amber", -- 633
						active = router:isButtonHeld("bottle"), -- 634
						highlighted = true, -- 635
						progress = math.min(1, p.aimHold / 0.12), -- 636
						dimmed = false -- 637
					} -- 637
				end -- 637
			end -- 637
		end -- 637
	end -- 637
	local enemyTargets -- 645
	if params.enemyTargets ~= nil then -- 646
		enemyTargets = params.enemyTargets -- 647
	elseif canShoot and router.settings.aimAssist and p ~= nil then -- 648
		enemyTargets = collectAimTargets(p, params.cam, vp.stageW, vp.stageH) -- 649
	else -- 649
		enemyTargets = {} -- 651
	end -- 651
	local muzzle = p ~= nil and projectMuzzle(p, params.cam) or nil -- 654
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 655
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 656
	local ctx = { -- 658
		viewport = vp, -- 659
		overlayScale = overlayScale, -- 660
		overlayActive = overlayActive, -- 661
		allowAutoGameplayTouch = params.allowAutoGameplayTouch, -- 662
		allowMouseOnOverlay = params.allowMouseOnOverlay, -- 663
		modal = modal, -- 664
		gameplayActive = gameplayActive, -- 665
		cutsceneBlocking = cutsceneBlocking, -- 666
		childMode = p ~= nil and p.childMode, -- 667
		allowDepth = allowDepth, -- 668
		canShoot = canShoot, -- 669
		canBottleAim = canBottleAim, -- 670
		cartNearby = cartNearby, -- 671
		cartGripping = p ~= nil and p.gripping, -- 672
		cartUsesToggle = p ~= nil and p.room.key == "c2-granary", -- 673
		coverNear = p ~= nil and p.coverNear, -- 674
		playerRolling = p ~= nil and p.player.rollT > 0, -- 675
		inLowArch = p ~= nil and isInLowArch(p), -- 676
		inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end", -- 677
		playerFacing = p ~= nil and p.player.facing or 1, -- 678
		playerScreenX = playerScreenX, -- 679
		playerScreenY = playerScreenY, -- 680
		enemyTargets = enemyTargets, -- 681
		stickZoneMaxX = stickZoneMaxX, -- 682
		stickZoneMaxY = stickZoneMaxY, -- 683
		stickDefaultX = stickDefaultX, -- 684
		stickDefaultY = stickDefaultY, -- 685
		stickMaxR = stickMaxR, -- 686
		stickFixedOrigin = isPortrait, -- 687
		buttons = buttons, -- 688
		rectZones = rectZones, -- 689
		bottleCancelCenter = bottleCancelCenter -- 690
	} -- 690
	self.lastContext = ctx -- 693
	router:setFrameContext(ctx, params.dt) -- 694
	return ctx -- 695
end -- 252
function TouchControls.prototype.render(self, router) -- 698
	local ctx = self.lastContext -- 699
	local pDel = self.portraitDelegate -- 700
	local portraitVisible = pDel ~= nil and ctx ~= nil and ctx.viewport.isPortrait -- 701
	local visible = ctx ~= nil and (ctx.overlayActive or portraitVisible) -- 702
	if not visible then -- 704
		if not self.hasDrawn then -- 705
			return -- 706
		end -- 706
		local ____opt_21 = self.deckDraw -- 708
		if ____opt_21 ~= nil then -- 708
			____opt_21:clear() -- 708
		end -- 708
		self.padDraw:clear() -- 709
		self.padInkDraw:clear() -- 710
		self.padGlow:clear() -- 711
		self.padArt:beginFrame() -- 712
		self.padArt:endFrame() -- 713
		self.texts:hideAll() -- 714
		self.hasDrawn = false -- 715
		return -- 716
	end -- 716
	self.hasDrawn = true -- 719
	local ____opt_23 = self.deckDraw -- 720
	if ____opt_23 ~= nil then -- 720
		____opt_23:clear() -- 720
	end -- 720
	self.padDraw:clear() -- 721
	self.padInkDraw:clear() -- 722
	self.padGlow:clear() -- 723
	self.padArt:beginFrame() -- 724
	self.texts:beginFrame() -- 725
	local vp = ctx.viewport -- 727
	local sc = math.max(0.25, ctx.overlayScale) -- 728
	self.overlayRoot.scaleX = sc -- 729
	self.overlayRoot.scaleY = sc -- 730
	local ovW = vp.fullW / sc -- 732
	local ovH = vp.fullH / sc -- 733
	local baseAlpha = router.settings.touchOpacity -- 734
	if portraitVisible and pDel ~= nil and self.deckDraw ~= nil then -- 736
		pDel:drawFrame( -- 737
			self.deckDraw, -- 737
			self.padInkDraw, -- 737
			self.texts, -- 737
			ctx, -- 737
			self.lastPlay, -- 737
			ovW, -- 737
			ovH -- 737
		) -- 737
	end -- 737
	if not ctx.overlayActive then -- 740
		self.padArt:endFrame() -- 741
		self.texts:endFrame() -- 742
		return -- 743
	end -- 743
	if portraitVisible and ctx.cutsceneBlocking and ctx.inTowerEnd and not ctx.modal and self.lastPlay ~= nil and self.lastPlay:towerEndReady() then -- 747
		local rx = ovW * 0.5 -- 749
		local ry = math.max(vp.safe.bottom / sc + 54, vp.deckH / sc * 0.5) -- 750
		drawSilkVeil( -- 751
			self.padDraw, -- 751
			self.padArt, -- 751
			"touch_restart_veil", -- 751
			rx, -- 751
			ry, -- 751
			230, -- 751
			36, -- 751
			PALETTE.inkWash, -- 751
			0.78 * baseAlpha, -- 751
			1 -- 751
		) -- 751
		drawHairline( -- 752
			self.padInkDraw, -- 752
			self.padArt, -- 752
			"touch_restart_line", -- 752
			rx, -- 752
			ry + 16, -- 752
			180, -- 752
			PALETTE.amber, -- 752
			0.52 * baseAlpha, -- 752
			true, -- 752
			2 -- 752
		) -- 752
		self.texts:put( -- 753
			"xs", -- 753
			"轻触屏幕再次启程", -- 753
			rx, -- 753
			ry, -- 753
			toColor(PALETTE.amberCore), -- 753
			0.5, -- 753
			0.5, -- 753
			"Center", -- 753
			1.6, -- 753
			0.94, -- 753
			0.08 -- 753
		) -- 753
	end -- 753
	if ctx.gameplayActive and not ctx.modal and not ctx.cutsceneBlocking and ctx.stickZoneMaxX > 0 then -- 756
		self:drawStick(router, ctx, baseAlpha) -- 757
	end -- 757
	self:drawPortraitStoryTalentCards(baseAlpha) -- 760
	self:drawButtons(router, ctx, baseAlpha) -- 761
	local bottleDrag = router:getBottleDragVisual() -- 763
	if bottleDrag.active then -- 764
		local cx = bottleDrag.cancelX -- 765
		local cy = bottleDrag.cancelY -- 766
		local cr = bottleDrag.cancelR -- 767
		local hot = bottleDrag.cancelHover -- 768
		fillCirclePoly( -- 769
			self.padDraw, -- 770
			cx, -- 771
			cy, -- 772
			cr, -- 773
			toColor(hot and PALETTE.crimsonDeep or PALETTE.inkWash, hot and 225 or 175), -- 774
			0, -- 775
			nil, -- 776
			22 -- 777
		) -- 777
		drawRingArc( -- 779
			self.padInkDraw, -- 779
			cx, -- 779
			cy, -- 779
			cr, -- 779
			0, -- 779
			TWO_PI, -- 779
			hot and 2.2 or 1.3, -- 779
			toColor(hot and PALETTE.crimsonCore or PALETTE.rouge, hot and 245 or 185), -- 779
			22 -- 779
		) -- 779
		self.texts:put( -- 780
			"xs", -- 780
			hot and "松手取消" or "拖此取消", -- 780
			cx, -- 780
			cy, -- 780
			toColor(hot and PALETTE.crimsonCore or PALETTE.textBright), -- 780
			0.5, -- 780
			0.5, -- 780
			"Center", -- 780
			0.8, -- 780
			0.96, -- 780
			0.08 -- 780
		) -- 780
	end -- 780
	self.padArt:endFrame() -- 783
	self.texts:endFrame() -- 784
end -- 698
function TouchControls.prototype.drawStick(self, router, ctx, baseAlpha) -- 787
	local stick = router:getStickVisual() -- 788
	local stickAlpha = stick.active and math.min(1, baseAlpha + 0.16) or (ctx.viewport.isPortrait and math.min(0.95, baseAlpha * 0.92) or baseAlpha * 0.72) -- 789
	local ringCol = stick.active and PALETTE.textBright or PALETTE.silkDim -- 792
	fillCirclePoly( -- 794
		self.padDraw, -- 795
		stick.originX, -- 796
		stick.originY, -- 797
		stick.radius, -- 798
		toColor(PALETTE.inkWash, (stick.active and 118 or 78) * stickAlpha), -- 799
		0, -- 800
		nil, -- 801
		28 -- 802
	) -- 802
	drawRingArc( -- 804
		self.padInkDraw, -- 804
		stick.originX, -- 804
		stick.originY, -- 804
		stick.radius, -- 804
		0, -- 804
		TWO_PI, -- 804
		stick.active and 1.5 or 1, -- 804
		toColor(ringCol, 168 * stickAlpha), -- 804
		28 -- 804
	) -- 804
	if stick.allowDepth then -- 806
		local dOff = stick.radius - 10 -- 807
		self.padInkDraw:drawDot( -- 808
			Vec2(stick.originX, stick.originY + dOff), -- 808
			2.1, -- 808
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 808
		) -- 808
		self.padInkDraw:drawDot( -- 809
			Vec2(stick.originX, stick.originY - dOff), -- 809
			2.1, -- 809
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 809
		) -- 809
		self.padInkDraw:drawDot( -- 810
			Vec2(stick.originX - dOff, stick.originY), -- 810
			2.1, -- 810
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 810
		) -- 810
		self.padInkDraw:drawDot( -- 811
			Vec2(stick.originX + dOff, stick.originY), -- 811
			2.1, -- 811
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 811
		) -- 811
	elseif ctx.childMode then -- 812
		drawRingArc( -- 813
			self.padInkDraw, -- 814
			stick.originX, -- 815
			stick.originY, -- 816
			stick.radius * 0.56, -- 817
			0, -- 818
			TWO_PI, -- 819
			0.9, -- 820
			toColor(stick.slowZone and PALETTE.emerald or PALETTE.silkDim, (stick.slowZone and 210 or 95) * stickAlpha), -- 821
			20 -- 822
		) -- 822
	end -- 822
	local knobR = math.max(16, stick.radius * 0.36) -- 826
	local knobAccent = stick.slowZone and PALETTE.emerald or (ctx.childMode and PALETTE.amber or PALETTE.cyan) -- 827
	if stick.active then -- 828
		fillRadialGlow( -- 829
			self.padGlow, -- 829
			stick.knobX, -- 829
			stick.knobY, -- 829
			knobR * 1.45, -- 829
			knobR * 1.45, -- 829
			toColor(knobAccent, 48 * stickAlpha), -- 829
			Color(0, 0, 0, 0), -- 829
			12 -- 829
		) -- 829
	end -- 829
	fillCirclePoly( -- 831
		self.padDraw, -- 832
		stick.knobX, -- 833
		stick.knobY, -- 834
		knobR, -- 835
		toColor(PALETTE.panelBgDeep, (stick.active and 215 or 155) * stickAlpha), -- 836
		1.3, -- 837
		toColor(stick.active and knobAccent or PALETTE.silkLine, 210 * stickAlpha), -- 838
		22 -- 839
	) -- 839
	drawBlossomDot( -- 841
		self.padInkDraw, -- 841
		self.padArt, -- 841
		"touch_stick_dot", -- 841
		stick.knobX, -- 841
		stick.knobY, -- 841
		stick.active and 11 or 7, -- 841
		knobAccent, -- 841
		0.85 * stickAlpha, -- 841
		4 -- 841
	) -- 841
	if stick.slowZone then -- 842
		self.texts:put( -- 843
			"xs", -- 843
			"轻步", -- 843
			stick.originX, -- 843
			stick.originY + stick.radius + 14, -- 843
			toColor(PALETTE.emerald), -- 843
			0.5, -- 843
			0.5, -- 843
			"Center", -- 843
			1, -- 843
			0.9, -- 843
			0.08 -- 843
		) -- 843
	end -- 843
end -- 787
function TouchControls.prototype.drawButtons(self, router, ctx, baseAlpha) -- 847
	local bottleDrag = router:getBottleDragVisual() -- 848
	local fireStick = router:getFireStickVisual() -- 849
	local fontKind = ctx.viewport.isPortrait and "xs" or "sm" -- 850
	local i = 0 -- 852
	do -- 852
		i = 0 -- 853
		while i < #ctx.buttons do -- 853
			do -- 853
				local b = ctx.buttons[i + 1] -- 854
				local bAlpha = baseAlpha * (b.dimmed and 0.42 or ((b.active or b.highlighted) and 1 or 0.84)) -- 855
				if bottleDrag.active and b.id ~= "bottle" and b.shape ~= "pill" then -- 856
					bAlpha = bAlpha * 0.25 -- 857
				end -- 857
				local col = accentPalette(b.accent) -- 859
				local core = accentCore(b.accent) -- 860
				local breathe = b.highlighted and 0.86 + 0.14 * math.sin(self.time * 4.2) or 1 -- 861
				if b.shape == "pill" and b.rect ~= nil then -- 863
					local r = b.rect -- 864
					local fillCol = b.active and toColor(col, 110 * bAlpha) or toColor(PALETTE.inkWash, 175 * bAlpha) -- 865
					self.padDraw:drawRoundedRect( -- 868
						r, -- 869
						6, -- 870
						fillCol, -- 871
						b.active and 1.4 or 1, -- 872
						toColor((b.active or b.highlighted) and col or PALETTE.silkLine, 200 * bAlpha) -- 873
					) -- 873
					if b.id == "pause" and not ctx.viewport.isPortrait then -- 875
						local icX = r.x + 22 -- 876
						local icY = r.y + r.height * 0.5 -- 877
						drawRingArc( -- 878
							self.padInkDraw, -- 878
							icX, -- 878
							icY, -- 878
							9, -- 878
							0, -- 878
							TWO_PI, -- 878
							1, -- 878
							toColor(PALETTE.silkLine, 175 * bAlpha), -- 878
							16 -- 878
						) -- 878
						self.padInkDraw:drawSegment( -- 879
							Vec2(icX - 2.6, icY - 3.6), -- 879
							Vec2(icX - 2.6, icY + 3.6), -- 879
							1.5, -- 879
							toColor(PALETTE.textBright, 225 * bAlpha) -- 879
						) -- 879
						self.padInkDraw:drawSegment( -- 880
							Vec2(icX + 2.6, icY - 3.6), -- 880
							Vec2(icX + 2.6, icY + 3.6), -- 880
							1.5, -- 880
							toColor(PALETTE.textBright, 225 * bAlpha) -- 880
						) -- 880
						self.texts:put( -- 881
							"xs", -- 881
							b.label, -- 881
							r.x + r.width * 0.5 + 10, -- 881
							icY, -- 881
							toColor(PALETTE.textBright), -- 881
							0.5, -- 881
							0.5, -- 881
							"Center", -- 881
							1, -- 881
							0.94 * bAlpha, -- 881
							0.08 -- 881
						) -- 881
					else -- 881
						if b.toggle and b.active then -- 883
							drawDiamond( -- 884
								self.padInkDraw, -- 884
								r.x + 11, -- 884
								r.y + r.height * 0.5, -- 884
								3.8, -- 884
								3.8, -- 884
								toColor(col, 235) -- 884
							) -- 884
						end -- 884
						self.texts:put( -- 886
							"xs", -- 887
							b.label, -- 888
							r.x + r.width * 0.5 + (b.toggle and b.active and 4 or 0), -- 889
							r.y + r.height * 0.5, -- 890
							toColor(b.active and core or PALETTE.textBright), -- 891
							0.5, -- 892
							0.5, -- 893
							"Center", -- 894
							0.6, -- 895
							math.min(1, bAlpha + 0.08), -- 896
							0.08 -- 897
						) -- 897
					end -- 897
					goto __continue90 -- 900
				end -- 900
				if b.active or b.highlighted then -- 903
					fillRadialGlow( -- 904
						self.padGlow, -- 905
						b.x, -- 906
						b.y, -- 907
						b.r * 1.38, -- 908
						b.r * 1.38, -- 909
						toColor(col, (b.active and 64 or 36) * bAlpha * breathe), -- 910
						Color(col.r, col.g, col.b, 0), -- 911
						12 -- 912
					) -- 912
				end -- 912
				fillCirclePoly( -- 916
					self.padDraw, -- 917
					b.x, -- 918
					b.y, -- 919
					b.r, -- 920
					toColor(b.active and PALETTE.inkWarm or PALETTE.inkWash, (b.active and 195 or 142) * bAlpha), -- 921
					0, -- 922
					nil, -- 923
					24 -- 924
				) -- 924
				drawRingArc( -- 926
					self.padInkDraw, -- 927
					b.x, -- 928
					b.y, -- 929
					b.r, -- 930
					0, -- 931
					TWO_PI, -- 932
					b.active and 2 or (b.highlighted and 1.5 or 1.05), -- 933
					toColor((b.active or b.highlighted) and col or PALETTE.silkDim, (b.active and 235 or 185) * bAlpha), -- 934
					24 -- 935
				) -- 935
				drawRingArc( -- 937
					self.padInkDraw, -- 938
					b.x, -- 939
					b.y, -- 940
					b.r - 4.2, -- 941
					0, -- 942
					TWO_PI, -- 943
					0.7, -- 944
					toColor(PALETTE.silkLine, (b.active and 110 or 52) * bAlpha), -- 945
					20 -- 946
				) -- 946
				if b.progress > 0.02 then -- 949
					drawRingArc( -- 950
						self.padInkDraw, -- 951
						b.x, -- 952
						b.y, -- 953
						b.r + 4, -- 954
						HALF_PI, -- 955
						-TWO_PI * math.min(1, b.progress), -- 956
						2.6, -- 957
						toColor(PALETTE.amberCore, 240), -- 958
						28 -- 959
					) -- 959
				end -- 959
				local hasSub = b.subLabel ~= nil and b.subLabel ~= "" -- 963
				self.texts:put( -- 964
					fontKind, -- 965
					b.label, -- 966
					b.x, -- 967
					hasSub and b.y + 6 or b.y, -- 968
					toColor(b.active and core or (b.dimmed and PALETTE.textDim or PALETTE.textBright)), -- 969
					0.5, -- 970
					0.5, -- 971
					"Center", -- 972
					0.6, -- 973
					bAlpha, -- 974
					0.08 -- 975
				) -- 975
				if hasSub and b.subLabel ~= nil then -- 977
					self.texts:put( -- 978
						"xs", -- 979
						b.subLabel, -- 980
						b.x, -- 981
						b.y - (ctx.viewport.isPortrait and 11 or 14), -- 982
						toColor(b.active and core or PALETTE.textDim), -- 983
						0.5, -- 984
						0.5, -- 985
						"Center", -- 986
						0.4, -- 987
						bAlpha * 0.85, -- 988
						0.06 -- 989
					) -- 989
				end -- 989
				if b.id == "fire" and fireStick.active and fireStick.dragging then -- 993
					self.padInkDraw:drawSegment( -- 994
						Vec2(fireStick.originX, fireStick.originY), -- 994
						Vec2(fireStick.knobX, fireStick.knobY), -- 994
						1.4, -- 994
						toColor(PALETTE.rouge, 190) -- 994
					) -- 994
					fillCirclePoly( -- 995
						self.padDraw, -- 995
						fireStick.knobX, -- 995
						fireStick.knobY, -- 995
						12, -- 995
						toColor(PALETTE.rouge, 210), -- 995
						1.2, -- 995
						toColor(PALETTE.crimsonCore, 240), -- 995
						16 -- 995
					) -- 995
				end -- 995
			end -- 995
			::__continue90:: -- 995
			i = i + 1 -- 853
		end -- 853
	end -- 853
end -- 847
function TouchControls.prototype.drawPortraitStoryTalentCards(self, alpha) -- 1000
	local i = 0 -- 1001
	do -- 1001
		i = 0 -- 1002
		while i < #self.portraitTalentCards do -- 1002
			local card = self.portraitTalentCards[i + 1] -- 1003
			local meta = resolveTalentVisual(card.id) -- 1004
			local r = card.rect -- 1005
			local cy = r.y + r.height * 0.5 -- 1006
			self.padDraw:drawRoundedRect( -- 1007
				r, -- 1008
				5, -- 1009
				toColor( -- 1010
					PALETTE.panelBgDeep, -- 1010
					math.floor(228 * alpha + 0.5) -- 1010
				), -- 1010
				1.2, -- 1011
				toColor( -- 1012
					meta.accent, -- 1012
					math.floor(215 * alpha + 0.5) -- 1012
				) -- 1012
			) -- 1012
			drawTalentGlyph( -- 1014
				self.padInkDraw, -- 1014
				r.x + 17, -- 1014
				cy, -- 1014
				8.5, -- 1014
				card.id, -- 1014
				meta.accent, -- 1014
				math.min(1, alpha + 0.1), -- 1014
				meta.accentCore -- 1014
			) -- 1014
			self.texts:put( -- 1015
				"xs", -- 1016
				meta.title .. " · 落印", -- 1017
				r.x + 31, -- 1018
				cy, -- 1019
				toColor(meta.accentCore), -- 1020
				0, -- 1021
				0.5, -- 1022
				"Left", -- 1023
				0.4, -- 1024
				math.min(1, alpha + 0.12), -- 1025
				0.08 -- 1026
			) -- 1026
			i = i + 1 -- 1002
		end -- 1002
	end -- 1002
end -- 1000
return ____exports -- 1000
