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
local function accentPalette(accent) -- 74
	if accent == "cyan" then -- 74
		return PALETTE.cyan -- 75
	end -- 75
	if accent == "amber" then -- 75
		return PALETTE.amber -- 76
	end -- 76
	if accent == "rouge" then -- 76
		return PALETTE.rouge -- 77
	end -- 77
	if accent == "emerald" then -- 77
		return PALETTE.emerald -- 78
	end -- 78
	return PALETTE.silkLine -- 79
end -- 74
local function accentCore(accent) -- 82
	if accent == "cyan" then -- 82
		return PALETTE.cyanCore -- 83
	end -- 83
	if accent == "amber" then -- 83
		return PALETTE.amberCore -- 84
	end -- 84
	if accent == "rouge" then -- 84
		return PALETTE.crimsonCore -- 85
	end -- 85
	if accent == "emerald" then -- 85
		return PALETTE.emerald -- 86
	end -- 86
	return PALETTE.textBright -- 87
end -- 82
local function drawRingArc(draw, cx, cy, r, startRad, sweepRad, thickness, color, segments) -- 90
	if segments == nil then -- 90
		segments = 28 -- 99
	end -- 99
	if r <= 1 or math.abs(sweepRad) <= 0.001 then -- 99
		return -- 101
	end -- 101
	local n = math.max( -- 102
		4, -- 102
		math.ceil(segments * math.min( -- 102
			1, -- 102
			math.abs(sweepRad) / TWO_PI -- 102
		)) -- 102
	) -- 102
	local prevX = cx + math.cos(startRad) * r -- 103
	local prevY = cy + math.sin(startRad) * r -- 104
	local i = 1 -- 105
	do -- 105
		i = 1 -- 106
		while i <= n do -- 106
			local a = startRad + sweepRad * i / n -- 107
			local nx = cx + math.cos(a) * r -- 108
			local ny = cy + math.sin(a) * r -- 109
			draw:drawSegment( -- 110
				Vec2(prevX, prevY), -- 110
				Vec2(nx, ny), -- 110
				thickness, -- 110
				color -- 110
			) -- 110
			prevX = nx -- 111
			prevY = ny -- 112
			i = i + 1 -- 106
		end -- 106
	end -- 106
end -- 90
local function fillCirclePoly(draw, cx, cy, r, fill, borderWidth, borderColor, segments) -- 116
	if borderWidth == nil then -- 116
		borderWidth = 0 -- 122
	end -- 122
	if segments == nil then -- 122
		segments = 26 -- 124
	end -- 124
	local pts = {} -- 126
	local i = 0 -- 127
	do -- 127
		i = 0 -- 128
		while i < segments do -- 128
			local a = TWO_PI * i / segments -- 129
			pts[#pts + 1] = Vec2( -- 130
				cx + math.cos(a) * r, -- 130
				cy + math.sin(a) * r -- 130
			) -- 130
			i = i + 1 -- 128
		end -- 128
	end -- 128
	if borderWidth > 0 and borderColor ~= nil then -- 128
		draw:drawPolygon(pts, fill, borderWidth, borderColor) -- 133
	else -- 133
		draw:drawPolygon(pts, fill) -- 135
	end -- 135
end -- 116
local function isNearLowLedgeForButton(p) -- 139
	if p.childMode then -- 139
		return false -- 140
	end -- 140
	local a = p.player -- 141
	local probeX = a.x + a.facing * 26 -- 142
	local i = 0 -- 143
	do -- 143
		i = 0 -- 144
		while i < #p.boxes do -- 144
			do -- 144
				local b = p.boxes[i + 1] -- 145
				if b.broken == true or b.hidden == true then -- 145
					goto __continue24 -- 146
				end -- 146
				local h = b.y1 - b.y0 -- 147
				if h >= 24 and h <= 62 and probeX >= b.x0 - 16 and probeX <= b.x1 + 16 and math.abs(a.y - b.y0) <= 14 then -- 147
					return true -- 150
				end -- 150
			end -- 150
			::__continue24:: -- 150
			i = i + 1 -- 144
		end -- 144
	end -- 144
	return false -- 153
end -- 139
local function isInLowArch(p) -- 156
	local arch = p.room.arch -- 157
	if arch.h <= 0 then -- 157
		return false -- 158
	end -- 158
	return p.player.x >= arch.x0 - 10 and p.player.x <= arch.x1 + 10 and p.player.y <= arch.y + arch.h -- 159
end -- 156
____exports.TouchControls = __TS__Class() -- 162
local TouchControls = ____exports.TouchControls -- 162
TouchControls.name = "TouchControls" -- 162
function TouchControls.prototype.____constructor(self, parent, portraitDelegate) -- 179
	self.portraitTalentCards = {} -- 173
	self.lastScreen = "title" -- 174
	self.time = 0 -- 176
	self.hasDrawn = false -- 177
	self.portraitDelegate = portraitDelegate -- 180
	self.overlayRoot = Node() -- 182
	self.overlayRoot.order = 60 -- 183
	self.overlayRoot:addTo(parent) -- 184
	if portraitDelegate ~= nil then -- 184
		local deck = DrawNode() -- 187
		deck.order = 0 -- 188
		deck:addTo(self.overlayRoot) -- 189
		self.deckDraw = deck -- 190
	end -- 190
	self.padDraw = DrawNode() -- 193
	self.padDraw.order = 2 -- 194
	self.padDraw:addTo(self.overlayRoot) -- 195
	self.padArt = __TS__New(AssetSlotHost, self.overlayRoot, 3) -- 197
	self.padInkDraw = DrawNode() -- 199
	self.padInkDraw.order = 5 -- 200
	self.padInkDraw:addTo(self.overlayRoot) -- 201
	local additive = BlendFunc("SrcAlpha", "One") -- 203
	self.padGlow = DrawNode() -- 204
	self.padGlow.order = 7 -- 205
	self.padGlow.blendFunc = additive -- 206
	self.padGlow:addTo(self.overlayRoot) -- 207
	self.texts = __TS__New(TextPool, self.overlayRoot, 10, {xs = 24, sm = 12}) -- 210
end -- 179
function TouchControls.prototype.getAllocatedLabelCount(self) -- 213
	return self.texts.totalAllocated -- 214
end -- 213
function TouchControls.prototype.getLayoutSummary(self, router) -- 217
	local buttonIds = {} -- 227
	local zoneIds = {} -- 228
	if self.lastContext ~= nil then -- 228
		local i = 0 -- 230
		do -- 230
			i = 0 -- 231
			while i < #self.lastContext.buttons do -- 231
				buttonIds[#buttonIds + 1] = self.lastContext.buttons[i + 1].id -- 232
				i = i + 1 -- 231
			end -- 231
		end -- 231
		do -- 231
			i = 0 -- 234
			while i < #self.lastContext.rectZones do -- 234
				zoneIds[#zoneIds + 1] = self.lastContext.rectZones[i + 1].id -- 235
				i = i + 1 -- 234
			end -- 234
		end -- 234
	end -- 234
	local ____buttonIds_6 = buttonIds -- 239
	local ____zoneIds_7 = zoneIds -- 240
	local ____temp_0 -- 241
	if self.lastContext ~= nil then -- 241
		____temp_0 = self.lastContext.viewport.isPortrait -- 241
	else -- 241
		____temp_0 = false -- 241
	end -- 241
	local ____temp_1 -- 242
	if self.lastContext ~= nil then -- 242
		____temp_1 = self.lastContext.overlayActive -- 242
	else -- 242
		____temp_1 = false -- 242
	end -- 242
	local ____temp_2 -- 243
	if router ~= nil then -- 243
		____temp_2 = router.crouchToggled -- 243
	else -- 243
		____temp_2 = false -- 243
	end -- 243
	local ____temp_3 -- 244
	if router ~= nil then -- 244
		____temp_3 = router.slowToggled -- 244
	else -- 244
		____temp_3 = false -- 244
	end -- 244
	local ____temp_4 -- 245
	if router ~= nil then -- 245
		____temp_4 = router.coverToggled -- 245
	else -- 245
		____temp_4 = false -- 245
	end -- 245
	local ____temp_5 -- 246
	if router ~= nil then -- 246
		____temp_5 = router.cartGripLatched -- 246
	else -- 246
		____temp_5 = false -- 246
	end -- 246
	return { -- 238
		buttonIds = ____buttonIds_6, -- 239
		zoneIds = ____zoneIds_7, -- 240
		isPortrait = ____temp_0, -- 241
		overlayActive = ____temp_1, -- 242
		crouchToggled = ____temp_2, -- 243
		slowToggled = ____temp_3, -- 244
		coverToggled = ____temp_4, -- 245
		cartGripLatch = ____temp_5 -- 246
	} -- 246
end -- 217
function TouchControls.prototype.syncContext(self, params) -- 250
	self.time = self.time + math.min( -- 251
		0.05, -- 251
		math.max(0, params.dt) -- 251
	) -- 251
	self.portraitTalentCards = {} -- 252
	self.lastScreen = params.screen -- 253
	self.lastPlay = params.play -- 254
	local vp = params.viewport -- 256
	local p = params.play -- 257
	local router = params.router -- 258
	local pDel = self.portraitDelegate -- 259
	local isPortrait = pDel ~= nil and vp.isPortrait -- 260
	local overlayScale = isPortrait and math.max(1, vp.portraitScale) or vp.uiScale -- 261
	local ovW = vp.fullW / math.max(0.25, overlayScale) -- 262
	local ovH = vp.fullH / math.max(0.25, overlayScale) -- 263
	local deckHOv = vp.deckH / math.max(0.25, overlayScale) -- 264
	local safeL = vp.safe.left / math.max(0.25, overlayScale) -- 265
	local safeR = vp.safe.right / math.max(0.25, overlayScale) -- 266
	local safeT = vp.safe.top / math.max(0.25, overlayScale) -- 267
	local safeB = vp.safe.bottom / math.max(0.25, overlayScale) -- 268
	local overlayActive = params.overlayActive -- 270
	local sc = router.settings.touchScale -- 271
	local isPlayMode = params.mode == 1 and params.screen == "play" and p ~= nil -- 273
	local gameplayActive = isPlayMode -- 274
	local modal = not isPlayMode or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or params.ledgerOpen == true -- 275
	local cutsceneBlocking = isPlayMode and p ~= nil and isCutsceneBlockingPlay(p) -- 277
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 279
	local cart = p ~= nil and p.room.cart or nil -- 280
	local cartNearby = p ~= nil and cart ~= nil and not p.cartDocked and cart.bodyW > 0 and (p.gripping or p:cartHandleInReach()) -- 281
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed -- 283
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 284
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not p.gripping and not cutsceneBlocking and not modal and p.escort.state ~= "calming" -- 285
	local buttons = {} -- 288
	local rectZones = {} -- 289
	local pGeom = isPortrait and pDel ~= nil and pDel:computeStickGeom( -- 291
		vp, -- 292
		ovW, -- 292
		safeL, -- 292
		safeB, -- 292
		sc -- 292
	) or nil -- 292
	local stickMaxR = pGeom ~= nil and pGeom.stickMaxR or STICK_BASE_R_LANDSCAPE * sc -- 294
	local stickDefaultX = pGeom ~= nil and pGeom.stickDefaultX or safeL + 126 * sc -- 295
	local stickDefaultY = pGeom ~= nil and pGeom.stickDefaultY or safeB + 126 * sc -- 296
	local stickZoneMaxX = pGeom ~= nil and pGeom.stickZoneMaxX or ovW * 0.46 -- 297
	local stickZoneMaxY = pGeom ~= nil and pGeom.stickZoneMaxY or ovH - 110 -- 298
	local bottleCancelCenter = {x = ovW - safeR - 106 * sc, y = safeB + 124 * sc, r = 44 * sc} -- 300
	if overlayActive then -- 300
		if isPortrait and pDel ~= nil then -- 300
			pDel:pushTopButtons( -- 305
				buttons, -- 306
				vp, -- 306
				ovW, -- 306
				ovH, -- 306
				safeR, -- 306
				gameplayActive, -- 306
				p, -- 306
				params.isMuted, -- 307
				params.isFullscreen, -- 307
				params.canToggleFullscreen -- 307
			) -- 307
		elseif isPlayMode and not modal then -- 307
			local px = ovW - safeR - 112 -- 310
			local py = ovH - safeT - 66 -- 311
			buttons[#buttons + 1] = { -- 312
				id = "pause", -- 313
				x = px + 46, -- 314
				y = py + 21, -- 315
				r = 28, -- 316
				shape = "pill", -- 317
				rect = Rect(px, py, 94, 42), -- 318
				label = "暂歇", -- 319
				accent = "silk", -- 320
				active = false, -- 321
				highlighted = false, -- 322
				progress = 0, -- 323
				dimmed = false -- 324
			} -- 324
			if params.showWebTopPills then -- 324
				local mw = 58 -- 327
				local mx = px - mw - 10 -- 328
				buttons[#buttons + 1] = { -- 329
					id = "mute", -- 330
					x = mx + mw * 0.5, -- 331
					y = py + 21, -- 332
					r = 22, -- 333
					shape = "pill", -- 334
					rect = Rect(mx, py + 4, mw, 34), -- 335
					label = params.isMuted and "静音" or "有声", -- 336
					accent = params.isMuted and "rouge" or "cyan", -- 337
					active = params.isMuted, -- 338
					highlighted = false, -- 339
					progress = 0, -- 340
					dimmed = false -- 341
				} -- 341
				if params.canToggleFullscreen then -- 341
					local fw = 58 -- 344
					local fx = mx - fw - 8 -- 345
					buttons[#buttons + 1] = { -- 346
						id = "fullscreen", -- 347
						x = fx + fw * 0.5, -- 348
						y = py + 21, -- 349
						r = 22, -- 350
						shape = "pill", -- 351
						rect = Rect(fx, py + 4, fw, 34), -- 352
						label = params.isFullscreen and "窗口" or "全屏", -- 353
						accent = "silk", -- 354
						active = params.isFullscreen, -- 355
						highlighted = false, -- 356
						progress = 0, -- 357
						dimmed = false -- 358
					} -- 358
				end -- 358
			end -- 358
		end -- 358
	end -- 358
	if isPortrait and pDel ~= nil and overlayActive and params.screen ~= "splash" and (not gameplayActive or isPlayMode and p ~= nil and p.paused) then -- 358
		pDel:pushMenuNavButtons( -- 368
			buttons, -- 368
			vp, -- 368
			ovW, -- 368
			safeL, -- 368
			safeR, -- 368
			safeB -- 368
		) -- 368
	end -- 368
	local prompt -- 372
	if isPlayMode and p ~= nil and not p.paused and not p.reloadOpen and not p.craftBench.active and not cutsceneBlocking then -- 372
		local function addZone(id, b) -- 374
			rectZones[#rectZones + 1] = { -- 375
				id = id, -- 375
				rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 375
			} -- 375
		end -- 374
		if not p.escortFailed and not params.ledgerOpen and params.ledgerBox and params.ledgerBox.width > 0 then -- 374
			addZone("ledger:toggle", params.ledgerBox) -- 380
		end -- 380
		if params.escortDeathBoxes then -- 380
			addZone("escort:retry", params.escortDeathBoxes.retry) -- 383
			addZone("escort:title", params.escortDeathBoxes.title) -- 384
		end -- 384
		do -- 384
			local i = 0 -- 386
			while i < #params.storyTalentBoxes do -- 386
				addZone( -- 387
					"talent:" .. tostring(i), -- 387
					params.storyTalentBoxes[i + 1] -- 387
				) -- 387
				i = i + 1 -- 386
			end -- 386
		end -- 386
		if isPortrait and overlayActive and deckHOv >= 180 then -- 386
			local offers = p:getStoryTalentOffers() -- 390
			local count = math.min(#offers, #params.storyTalentBoxes) -- 391
			if count > 0 then -- 391
				local padX = math.max(12, safeL + 10) -- 393
				local gap = 8 -- 394
				local availW = ovW - padX * 2 -- 395
				local cardW = (availW - gap * (count - 1)) / count -- 396
				local cardH = 38 -- 397
				local cardY = deckHOv - cardH - 8 -- 398
				do -- 398
					local ti = 0 -- 399
					while ti < count do -- 399
						local r = Rect(padX + ti * (cardW + gap), cardY, cardW, cardH) -- 400
						rectZones[#rectZones + 1] = { -- 401
							id = "talent:" .. tostring(ti), -- 401
							rect = r -- 401
						} -- 401
						local ____self_portraitTalentCards_8 = self.portraitTalentCards -- 401
						____self_portraitTalentCards_8[#____self_portraitTalentCards_8 + 1] = {slot = ti, id = offers[ti + 1], rect = r} -- 402
						ti = ti + 1 -- 399
					end -- 399
				end -- 399
			end -- 399
		end -- 399
	end -- 399
	if isPlayMode and p ~= nil and not modal and not cutsceneBlocking then -- 399
		prompt = deriveWorldPrompt(p) -- 408
		if prompt ~= nil and (string.find(prompt.keyTag, "E", nil, true) or 0) - 1 >= 0 and params.cam ~= nil and params.assistHintsEnabled then -- 408
			local keyW = math.max( -- 411
				24, -- 411
				visualTextWidth(prompt.keyTag, 15) + 16 -- 411
			) -- 411
			local labelW = visualTextWidth(prompt.label, 15) -- 412
			local pillW = keyW + labelW + 24 -- 413
			local padX = math.max(115, pillW * 0.5 + 24) -- 414
			local point = params.cam:worldToScreen(prompt.x, prompt.y) -- 415
			local sxUi = math.max( -- 416
				padX + vp.safeUi.left, -- 416
				math.min(vp.uiW - padX - vp.safeUi.right, point.x / vp.uiScale) -- 416
			) -- 416
			local syUi = math.max( -- 417
				96 + vp.safeUi.bottom, -- 417
				math.min(vp.uiH - 110 - vp.safeUi.top, point.y / vp.uiScale) -- 417
			) -- 417
			local vx = vp.stageX + (sxUi - pillW * 0.5 - 12) * vp.uiScale -- 418
			local vy = vp.stageY + (syUi - 22) * vp.uiScale -- 419
			rectZones[#rectZones + 1] = { -- 420
				id = "worldPrompt", -- 421
				rect = Rect(vx / overlayScale, vy / overlayScale, (pillW + 24) * vp.uiScale / overlayScale, 44 * vp.uiScale / overlayScale) -- 422
			} -- 422
		end -- 422
	end -- 422
	if isPlayMode and p ~= nil and not p.paused and overlayActive and not isPortrait and p.room.key == "tower" and p.phase == "tower-end" and p:towerEndReady() then -- 422
		local cx = ovW * 0.5 -- 434
		local cy = safeB + 46 -- 435
		buttons[#buttons + 1] = { -- 436
			id = "nav_confirm", -- 437
			x = cx, -- 438
			y = cy, -- 439
			r = 26, -- 440
			shape = "pill", -- 441
			rect = Rect(cx - 88, cy - 22, 176, 44), -- 442
			label = "继续 · 归程", -- 443
			accent = "amber", -- 444
			active = false, -- 445
			highlighted = true, -- 446
			progress = 0, -- 447
			dimmed = false -- 448
		} -- 448
	end -- 448
	if overlayActive and gameplayActive and p ~= nil and not modal and not cutsceneBlocking then -- 448
		local interactMeta = deriveInteractActionMeta( -- 454
			p, -- 454
			prompt or deriveWorldPrompt(p), -- 454
			cartNearby, -- 454
			router.cartGripLatched -- 454
		) -- 454
		local nearLedge = isNearLowLedgeForButton(p) -- 455
		if isPortrait and pDel ~= nil and pGeom ~= nil then -- 455
			bottleCancelCenter = pDel:pushActionButtons( -- 458
				buttons, -- 459
				vp, -- 459
				ovW, -- 459
				safeR, -- 459
				safeB, -- 459
				pGeom, -- 459
				sc, -- 459
				p, -- 460
				isPlayMode, -- 460
				canBottleAim, -- 460
				nearLedge, -- 460
				interactMeta, -- 460
				router -- 460
			) -- 460
		else -- 460
			local rightX = ovW - safeR - 92 * sc -- 463
			local bottomY = safeB + 110 * sc -- 464
			bottleCancelCenter = {x = rightX - 186 * sc, y = bottomY + 126 * sc, r = 42 * sc} -- 465
			if not p.childMode then -- 465
				buttons[#buttons + 1] = { -- 468
					id = "fire", -- 469
					x = rightX, -- 470
					y = bottomY + 12 * sc, -- 471
					r = 45 * sc, -- 472
					label = router:getFireStickVisual().dragging and "松手射" or "开火", -- 473
					subLabel = "拖瞄", -- 474
					accent = "rouge", -- 475
					active = router:isButtonHeld("fire"), -- 476
					highlighted = p.reloadPendingEffect ~= "", -- 477
					progress = 0, -- 478
					dimmed = p.gripping -- 479
				} -- 479
				buttons[#buttons + 1] = { -- 481
					id = "jump", -- 482
					x = rightX - 116 * sc, -- 483
					y = bottomY - 8 * sc, -- 484
					r = 34 * sc, -- 485
					label = nearLedge and "翻越" or "翻滚", -- 486
					accent = "cyan", -- 487
					active = router:isButtonHeld("jump"), -- 488
					highlighted = nearLedge, -- 489
					progress = 0, -- 490
					dimmed = p.gripping -- 491
				} -- 491
				buttons[#buttons + 1] = { -- 493
					id = "cover", -- 494
					x = rightX - 120 * sc, -- 495
					y = bottomY + 94 * sc, -- 496
					r = 32 * sc, -- 497
					label = router.coverToggled and "离掩" or "掩体", -- 498
					accent = "cyan", -- 499
					active = router.coverToggled, -- 500
					highlighted = p.coverNear and not router.coverToggled, -- 501
					progress = 0, -- 502
					dimmed = not p.coverNear and not router.coverToggled -- 503
				} -- 503
				buttons[#buttons + 1] = { -- 505
					id = "interact", -- 506
					x = rightX - 10 * sc, -- 507
					y = bottomY + 122 * sc, -- 508
					r = 36 * sc, -- 509
					label = interactMeta.label, -- 510
					subLabel = interactMeta.subLabel, -- 511
					accent = interactMeta.urgent and "rouge" or "amber", -- 512
					active = router:isButtonHeld("interact"), -- 513
					highlighted = interactMeta.available, -- 514
					progress = interactMeta.progress, -- 515
					dimmed = not interactMeta.available -- 516
				} -- 516
				local ____temp_11 = isPlayMode and not peacefulRoom -- 518
				if ____temp_11 then -- 518
					local ____opt_9 = p.room.campaign -- 518
					____temp_11 = (____opt_9 and ____opt_9.reloadPuzzle) == true -- 518
				end -- 518
				if ____temp_11 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 518
					buttons[#buttons + 1] = { -- 520
						id = "flare", -- 521
						x = rightX - 208 * sc, -- 522
						y = bottomY + 18 * sc, -- 523
						r = 28 * sc, -- 524
						label = "换弹", -- 525
						accent = "amber", -- 526
						active = false, -- 527
						highlighted = false, -- 528
						progress = 0, -- 529
						dimmed = p.gripping -- 530
					} -- 530
				end -- 530
				if isPlayMode and p.archive.artifactOwned then -- 530
					local eq = p.equippedWeapon == "time_shuttler" -- 534
					buttons[#buttons + 1] = { -- 535
						id = "artifact", -- 536
						x = rightX - 112 * sc, -- 537
						y = bottomY + 184 * sc, -- 538
						r = 27 * sc, -- 539
						label = eq and "收器" or "穿梭", -- 540
						accent = "amber", -- 541
						active = eq, -- 542
						highlighted = eq, -- 543
						progress = 0, -- 544
						dimmed = false -- 545
					} -- 545
				end -- 545
			else -- 545
				buttons[#buttons + 1] = { -- 549
					id = "jump", -- 550
					x = rightX, -- 551
					y = bottomY + 12 * sc, -- 552
					r = 38 * sc, -- 553
					label = "跳跃", -- 554
					accent = "amber", -- 555
					active = router:isButtonHeld("jump"), -- 556
					highlighted = false, -- 557
					progress = 0, -- 558
					dimmed = p.gripping -- 559
				} -- 559
				buttons[#buttons + 1] = { -- 561
					id = "crouch", -- 562
					x = rightX - 106 * sc, -- 563
					y = bottomY - 6 * sc, -- 564
					r = 34 * sc, -- 565
					label = router.crouchToggled and "起身" or "蹲伏", -- 566
					accent = "emerald", -- 567
					active = router.crouchToggled or p.player.crouch, -- 568
					highlighted = p.scavChase and not p.player.crouch, -- 569
					progress = 0, -- 570
					dimmed = false -- 571
				} -- 571
				buttons[#buttons + 1] = { -- 573
					id = "cover", -- 574
					x = rightX - 196 * sc, -- 575
					y = bottomY - 16 * sc, -- 576
					r = 29 * sc, -- 577
					label = router.slowToggled and "常步" or "轻步", -- 578
					accent = "silk", -- 579
					active = router.slowToggled, -- 580
					highlighted = false, -- 581
					progress = 0, -- 582
					dimmed = false -- 583
				} -- 583
				buttons[#buttons + 1] = { -- 585
					id = "interact", -- 586
					x = rightX - 12 * sc, -- 587
					y = bottomY + 114 * sc, -- 588
					r = 36 * sc, -- 589
					label = interactMeta.label, -- 590
					subLabel = interactMeta.subLabel, -- 591
					accent = interactMeta.urgent and "rouge" or "amber", -- 592
					active = router:isButtonHeld("interact"), -- 593
					highlighted = interactMeta.available, -- 594
					progress = interactMeta.progress, -- 595
					dimmed = not interactMeta.available -- 596
				} -- 596
				if canBottleAim then -- 596
					buttons[#buttons + 1] = { -- 599
						id = "bottle", -- 600
						x = rightX - 114 * sc, -- 601
						y = bottomY + 98 * sc, -- 602
						r = 38 * sc, -- 603
						label = "投瓶", -- 604
						subLabel = "拖瞄", -- 605
						accent = "amber", -- 606
						active = router:isButtonHeld("bottle"), -- 607
						highlighted = true, -- 608
						progress = math.min(1, p.aimHold / 0.12), -- 609
						dimmed = false -- 610
					} -- 610
				end -- 610
			end -- 610
		end -- 610
	end -- 610
	local enemyTargets -- 618
	if params.enemyTargets ~= nil then -- 618
		enemyTargets = params.enemyTargets -- 620
	elseif canShoot and router.settings.aimAssist and p ~= nil then -- 620
		enemyTargets = collectAimTargets(p, params.cam, vp.stageW, vp.stageH) -- 622
	else -- 622
		enemyTargets = {} -- 624
	end -- 624
	local muzzle = p ~= nil and projectMuzzle(p, params.cam) or nil -- 627
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 628
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 629
	local ctx = { -- 631
		viewport = vp, -- 632
		overlayScale = overlayScale, -- 633
		overlayActive = overlayActive, -- 634
		allowAutoGameplayTouch = params.allowAutoGameplayTouch, -- 635
		allowMouseOnOverlay = params.allowMouseOnOverlay, -- 636
		modal = modal, -- 637
		gameplayActive = gameplayActive, -- 638
		cutsceneBlocking = cutsceneBlocking, -- 639
		childMode = p ~= nil and p.childMode, -- 640
		allowDepth = allowDepth, -- 641
		canShoot = canShoot, -- 642
		canBottleAim = canBottleAim, -- 643
		cartNearby = cartNearby, -- 644
		cartGripping = p ~= nil and p.gripping, -- 645
		cartUsesToggle = p ~= nil and p.room.key == "c2-granary", -- 646
		coverNear = p ~= nil and p.coverNear, -- 647
		playerRolling = p ~= nil and p.player.rollT > 0, -- 648
		inLowArch = p ~= nil and isInLowArch(p), -- 649
		inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end", -- 650
		playerFacing = p ~= nil and p.player.facing or 1, -- 651
		playerScreenX = playerScreenX, -- 652
		playerScreenY = playerScreenY, -- 653
		enemyTargets = enemyTargets, -- 654
		stickZoneMaxX = stickZoneMaxX, -- 655
		stickZoneMaxY = stickZoneMaxY, -- 656
		stickDefaultX = stickDefaultX, -- 657
		stickDefaultY = stickDefaultY, -- 658
		stickMaxR = stickMaxR, -- 659
		stickFixedOrigin = isPortrait, -- 660
		buttons = buttons, -- 661
		rectZones = rectZones, -- 662
		bottleCancelCenter = bottleCancelCenter -- 663
	} -- 663
	self.lastContext = ctx -- 666
	router:setFrameContext(ctx, params.dt) -- 667
	return ctx -- 668
end -- 250
function TouchControls.prototype.render(self, router) -- 671
	local ctx = self.lastContext -- 672
	local pDel = self.portraitDelegate -- 673
	local portraitVisible = pDel ~= nil and ctx ~= nil and ctx.viewport.isPortrait -- 674
	local visible = ctx ~= nil and (ctx.overlayActive or portraitVisible) -- 675
	if not visible then -- 675
		if not self.hasDrawn then -- 675
			return -- 679
		end -- 679
		local ____opt_16 = self.deckDraw -- 679
		if ____opt_16 ~= nil then -- 679
			____opt_16:clear() -- 681
		end -- 681
		self.padDraw:clear() -- 682
		self.padInkDraw:clear() -- 683
		self.padGlow:clear() -- 684
		self.padArt:beginFrame() -- 685
		self.padArt:endFrame() -- 686
		self.texts:hideAll() -- 687
		self.hasDrawn = false -- 688
		return -- 689
	end -- 689
	self.hasDrawn = true -- 692
	local ____opt_18 = self.deckDraw -- 692
	if ____opt_18 ~= nil then -- 692
		____opt_18:clear() -- 693
	end -- 693
	self.padDraw:clear() -- 694
	self.padInkDraw:clear() -- 695
	self.padGlow:clear() -- 696
	self.padArt:beginFrame() -- 697
	self.texts:beginFrame() -- 698
	local vp = ctx.viewport -- 700
	local sc = math.max(0.25, ctx.overlayScale) -- 701
	self.overlayRoot.scaleX = sc -- 702
	self.overlayRoot.scaleY = sc -- 703
	local ovW = vp.fullW / sc -- 705
	local ovH = vp.fullH / sc -- 706
	local baseAlpha = router.settings.touchOpacity -- 707
	if portraitVisible and pDel ~= nil and self.deckDraw ~= nil then -- 707
		pDel:drawFrame( -- 710
			self.deckDraw, -- 710
			self.padInkDraw, -- 710
			self.texts, -- 710
			ctx, -- 710
			self.lastPlay, -- 710
			ovW, -- 710
			ovH -- 710
		) -- 710
	end -- 710
	if not ctx.overlayActive then -- 710
		self.padArt:endFrame() -- 714
		self.texts:endFrame() -- 715
		return -- 716
	end -- 716
	if ctx.cutsceneBlocking and ctx.inTowerEnd and not ctx.modal then -- 716
		local rx = ovW * 0.5 -- 720
		local ry = portraitVisible and math.max(vp.safe.bottom / sc + 54, vp.deckH / sc * 0.5) or vp.safe.bottom / sc + 54 -- 721
		drawSilkVeil( -- 722
			self.padDraw, -- 722
			self.padArt, -- 722
			"touch_restart_veil", -- 722
			rx, -- 722
			ry, -- 722
			230, -- 722
			36, -- 722
			PALETTE.inkWash, -- 722
			0.78 * baseAlpha, -- 722
			1 -- 722
		) -- 722
		drawHairline( -- 723
			self.padInkDraw, -- 723
			self.padArt, -- 723
			"touch_restart_line", -- 723
			rx, -- 723
			ry + 16, -- 723
			180, -- 723
			PALETTE.amber, -- 723
			0.52 * baseAlpha, -- 723
			true, -- 723
			2 -- 723
		) -- 723
		self.texts:put( -- 724
			"xs", -- 724
			"轻触屏幕再次启程", -- 724
			rx, -- 724
			ry, -- 724
			toColor(PALETTE.amberCore), -- 724
			0.5, -- 724
			0.5, -- 724
			"Center", -- 724
			1.6, -- 724
			0.94, -- 724
			0.08 -- 724
		) -- 724
	end -- 724
	if ctx.gameplayActive and not ctx.modal and not ctx.cutsceneBlocking then -- 724
		self:drawStick(router, ctx, baseAlpha) -- 728
	end -- 728
	self:drawPortraitStoryTalentCards(baseAlpha) -- 731
	self:drawButtons(router, ctx, baseAlpha) -- 732
	local bottleDrag = router:getBottleDragVisual() -- 734
	if bottleDrag.active then -- 734
		local cx = bottleDrag.cancelX -- 736
		local cy = bottleDrag.cancelY -- 737
		local cr = bottleDrag.cancelR -- 738
		local hot = bottleDrag.cancelHover -- 739
		fillCirclePoly( -- 740
			self.padDraw, -- 741
			cx, -- 742
			cy, -- 743
			cr, -- 744
			toColor(hot and PALETTE.crimsonDeep or PALETTE.inkWash, hot and 225 or 175), -- 745
			0, -- 746
			nil, -- 747
			22 -- 748
		) -- 748
		drawRingArc( -- 750
			self.padInkDraw, -- 750
			cx, -- 750
			cy, -- 750
			cr, -- 750
			0, -- 750
			TWO_PI, -- 750
			hot and 2.2 or 1.3, -- 750
			toColor(hot and PALETTE.crimsonCore or PALETTE.rouge, hot and 245 or 185), -- 750
			22 -- 750
		) -- 750
		self.texts:put( -- 751
			"xs", -- 751
			hot and "松手取消" or "拖此取消", -- 751
			cx, -- 751
			cy, -- 751
			toColor(hot and PALETTE.crimsonCore or PALETTE.textBright), -- 751
			0.5, -- 751
			0.5, -- 751
			"Center", -- 751
			0.8, -- 751
			0.96, -- 751
			0.08 -- 751
		) -- 751
	end -- 751
	self.padArt:endFrame() -- 754
	self.texts:endFrame() -- 755
end -- 671
function TouchControls.prototype.drawStick(self, router, ctx, baseAlpha) -- 758
	local stick = router:getStickVisual() -- 759
	local stickAlpha = stick.active and math.min(1, baseAlpha + 0.16) or (ctx.viewport.isPortrait and math.min(0.95, baseAlpha * 0.92) or baseAlpha * 0.72) -- 760
	local ringCol = stick.active and PALETTE.textBright or PALETTE.silkDim -- 763
	fillCirclePoly( -- 765
		self.padDraw, -- 766
		stick.originX, -- 767
		stick.originY, -- 768
		stick.radius, -- 769
		toColor(PALETTE.inkWash, (stick.active and 118 or 78) * stickAlpha), -- 770
		0, -- 771
		nil, -- 772
		28 -- 773
	) -- 773
	drawRingArc( -- 775
		self.padInkDraw, -- 775
		stick.originX, -- 775
		stick.originY, -- 775
		stick.radius, -- 775
		0, -- 775
		TWO_PI, -- 775
		stick.active and 1.5 or 1, -- 775
		toColor(ringCol, 168 * stickAlpha), -- 775
		28 -- 775
	) -- 775
	if stick.allowDepth then -- 775
		local dOff = stick.radius - 10 -- 778
		self.padInkDraw:drawDot( -- 779
			Vec2(stick.originX, stick.originY + dOff), -- 779
			2.1, -- 779
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 779
		) -- 779
		self.padInkDraw:drawDot( -- 780
			Vec2(stick.originX, stick.originY - dOff), -- 780
			2.1, -- 780
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 780
		) -- 780
		self.padInkDraw:drawDot( -- 781
			Vec2(stick.originX - dOff, stick.originY), -- 781
			2.1, -- 781
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 781
		) -- 781
		self.padInkDraw:drawDot( -- 782
			Vec2(stick.originX + dOff, stick.originY), -- 782
			2.1, -- 782
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 782
		) -- 782
	elseif ctx.childMode then -- 782
		drawRingArc( -- 784
			self.padInkDraw, -- 785
			stick.originX, -- 786
			stick.originY, -- 787
			stick.radius * 0.56, -- 788
			0, -- 789
			TWO_PI, -- 790
			0.9, -- 791
			toColor(stick.slowZone and PALETTE.emerald or PALETTE.silkDim, (stick.slowZone and 210 or 95) * stickAlpha), -- 792
			20 -- 793
		) -- 793
	end -- 793
	local knobR = math.max(16, stick.radius * 0.36) -- 797
	local knobAccent = stick.slowZone and PALETTE.emerald or (ctx.childMode and PALETTE.amber or PALETTE.cyan) -- 798
	if stick.active then -- 798
		fillRadialGlow( -- 800
			self.padGlow, -- 800
			stick.knobX, -- 800
			stick.knobY, -- 800
			knobR * 1.45, -- 800
			knobR * 1.45, -- 800
			toColor(knobAccent, 48 * stickAlpha), -- 800
			Color(0, 0, 0, 0), -- 800
			12 -- 800
		) -- 800
	end -- 800
	fillCirclePoly( -- 802
		self.padDraw, -- 803
		stick.knobX, -- 804
		stick.knobY, -- 805
		knobR, -- 806
		toColor(PALETTE.panelBgDeep, (stick.active and 215 or 155) * stickAlpha), -- 807
		1.3, -- 808
		toColor(stick.active and knobAccent or PALETTE.silkLine, 210 * stickAlpha), -- 809
		22 -- 810
	) -- 810
	drawBlossomDot( -- 812
		self.padInkDraw, -- 812
		self.padArt, -- 812
		"touch_stick_dot", -- 812
		stick.knobX, -- 812
		stick.knobY, -- 812
		stick.active and 11 or 7, -- 812
		knobAccent, -- 812
		0.85 * stickAlpha, -- 812
		4 -- 812
	) -- 812
	if stick.slowZone then -- 812
		self.texts:put( -- 814
			"xs", -- 814
			"轻步", -- 814
			stick.originX, -- 814
			stick.originY + stick.radius + 14, -- 814
			toColor(PALETTE.emerald), -- 814
			0.5, -- 814
			0.5, -- 814
			"Center", -- 814
			1, -- 814
			0.9, -- 814
			0.08 -- 814
		) -- 814
	end -- 814
end -- 758
function TouchControls.prototype.drawButtons(self, router, ctx, baseAlpha) -- 818
	local bottleDrag = router:getBottleDragVisual() -- 819
	local fireStick = router:getFireStickVisual() -- 820
	local fontKind = ctx.viewport.isPortrait and "xs" or "sm" -- 821
	local i = 0 -- 823
	do -- 823
		i = 0 -- 824
		while i < #ctx.buttons do -- 824
			do -- 824
				local b = ctx.buttons[i + 1] -- 825
				local bAlpha = baseAlpha * (b.dimmed and 0.42 or ((b.active or b.highlighted) and 1 or 0.84)) -- 826
				if bottleDrag.active and b.id ~= "bottle" and b.shape ~= "pill" then -- 826
					bAlpha = bAlpha * 0.25 -- 828
				end -- 828
				local col = accentPalette(b.accent) -- 830
				local core = accentCore(b.accent) -- 831
				local breathe = b.highlighted and 0.86 + 0.14 * math.sin(self.time * 4.2) or 1 -- 832
				if b.shape == "pill" and b.rect ~= nil then -- 832
					local r = b.rect -- 835
					local fillCol = b.active and toColor(col, 110 * bAlpha) or toColor(PALETTE.inkWash, 175 * bAlpha) -- 836
					self.padDraw:drawRoundedRect( -- 839
						r, -- 840
						6, -- 841
						fillCol, -- 842
						b.active and 1.4 or 1, -- 843
						toColor((b.active or b.highlighted) and col or PALETTE.silkLine, 200 * bAlpha) -- 844
					) -- 844
					if b.id == "pause" and not ctx.viewport.isPortrait then -- 844
						local icX = r.x + 22 -- 847
						local icY = r.y + r.height * 0.5 -- 848
						drawRingArc( -- 849
							self.padInkDraw, -- 849
							icX, -- 849
							icY, -- 849
							9, -- 849
							0, -- 849
							TWO_PI, -- 849
							1, -- 849
							toColor(PALETTE.silkLine, 175 * bAlpha), -- 849
							16 -- 849
						) -- 849
						self.padInkDraw:drawSegment( -- 850
							Vec2(icX - 2.6, icY - 3.6), -- 850
							Vec2(icX - 2.6, icY + 3.6), -- 850
							1.5, -- 850
							toColor(PALETTE.textBright, 225 * bAlpha) -- 850
						) -- 850
						self.padInkDraw:drawSegment( -- 851
							Vec2(icX + 2.6, icY - 3.6), -- 851
							Vec2(icX + 2.6, icY + 3.6), -- 851
							1.5, -- 851
							toColor(PALETTE.textBright, 225 * bAlpha) -- 851
						) -- 851
						self.texts:put( -- 852
							"xs", -- 852
							b.label, -- 852
							r.x + r.width * 0.5 + 10, -- 852
							icY, -- 852
							toColor(PALETTE.textBright), -- 852
							0.5, -- 852
							0.5, -- 852
							"Center", -- 852
							1, -- 852
							0.94 * bAlpha, -- 852
							0.08 -- 852
						) -- 852
					else -- 852
						if b.toggle and b.active then -- 852
							drawDiamond( -- 855
								self.padInkDraw, -- 855
								r.x + 11, -- 855
								r.y + r.height * 0.5, -- 855
								3.8, -- 855
								3.8, -- 855
								toColor(col, 235) -- 855
							) -- 855
						end -- 855
						self.texts:put( -- 857
							"xs", -- 858
							b.label, -- 859
							r.x + r.width * 0.5 + (b.toggle and b.active and 4 or 0), -- 860
							r.y + r.height * 0.5, -- 861
							toColor(b.active and core or PALETTE.textBright), -- 862
							0.5, -- 863
							0.5, -- 864
							"Center", -- 865
							0.6, -- 866
							math.min(1, bAlpha + 0.08), -- 867
							0.08 -- 868
						) -- 868
					end -- 868
					goto __continue84 -- 871
				end -- 871
				if b.active or b.highlighted then -- 871
					fillRadialGlow( -- 875
						self.padGlow, -- 876
						b.x, -- 877
						b.y, -- 878
						b.r * 1.38, -- 879
						b.r * 1.38, -- 880
						toColor(col, (b.active and 64 or 36) * bAlpha * breathe), -- 881
						Color(col.r, col.g, col.b, 0), -- 882
						12 -- 883
					) -- 883
				end -- 883
				fillCirclePoly( -- 887
					self.padDraw, -- 888
					b.x, -- 889
					b.y, -- 890
					b.r, -- 891
					toColor(b.active and PALETTE.inkWarm or PALETTE.inkWash, (b.active and 195 or 142) * bAlpha), -- 892
					0, -- 893
					nil, -- 894
					24 -- 895
				) -- 895
				drawRingArc( -- 897
					self.padInkDraw, -- 898
					b.x, -- 899
					b.y, -- 900
					b.r, -- 901
					0, -- 902
					TWO_PI, -- 903
					b.active and 2 or (b.highlighted and 1.5 or 1.05), -- 904
					toColor((b.active or b.highlighted) and col or PALETTE.silkDim, (b.active and 235 or 185) * bAlpha), -- 905
					24 -- 906
				) -- 906
				drawRingArc( -- 908
					self.padInkDraw, -- 909
					b.x, -- 910
					b.y, -- 911
					b.r - 4.2, -- 912
					0, -- 913
					TWO_PI, -- 914
					0.7, -- 915
					toColor(PALETTE.silkLine, (b.active and 110 or 52) * bAlpha), -- 916
					20 -- 917
				) -- 917
				if b.progress > 0.02 then -- 917
					drawRingArc( -- 921
						self.padInkDraw, -- 922
						b.x, -- 923
						b.y, -- 924
						b.r + 4, -- 925
						HALF_PI, -- 926
						-TWO_PI * math.min(1, b.progress), -- 927
						2.6, -- 928
						toColor(PALETTE.amberCore, 240), -- 929
						28 -- 930
					) -- 930
				end -- 930
				local hasSub = b.subLabel ~= nil and b.subLabel ~= "" -- 934
				self.texts:put( -- 935
					fontKind, -- 936
					b.label, -- 937
					b.x, -- 938
					hasSub and b.y + 6 or b.y, -- 939
					toColor(b.active and core or (b.dimmed and PALETTE.textDim or PALETTE.textBright)), -- 940
					0.5, -- 941
					0.5, -- 942
					"Center", -- 943
					0.6, -- 944
					bAlpha, -- 945
					0.08 -- 946
				) -- 946
				if hasSub and b.subLabel ~= nil then -- 946
					self.texts:put( -- 949
						"xs", -- 950
						b.subLabel, -- 951
						b.x, -- 952
						b.y - (ctx.viewport.isPortrait and 11 or 14), -- 953
						toColor(b.active and core or PALETTE.textDim), -- 954
						0.5, -- 955
						0.5, -- 956
						"Center", -- 957
						0.4, -- 958
						bAlpha * 0.85, -- 959
						0.06 -- 960
					) -- 960
				end -- 960
				if b.id == "fire" and fireStick.active and fireStick.dragging then -- 960
					self.padInkDraw:drawSegment( -- 965
						Vec2(fireStick.originX, fireStick.originY), -- 965
						Vec2(fireStick.knobX, fireStick.knobY), -- 965
						1.4, -- 965
						toColor(PALETTE.rouge, 190) -- 965
					) -- 965
					fillCirclePoly( -- 966
						self.padDraw, -- 966
						fireStick.knobX, -- 966
						fireStick.knobY, -- 966
						12, -- 966
						toColor(PALETTE.rouge, 210), -- 966
						1.2, -- 966
						toColor(PALETTE.crimsonCore, 240), -- 966
						16 -- 966
					) -- 966
				end -- 966
			end -- 966
			::__continue84:: -- 966
			i = i + 1 -- 824
		end -- 824
	end -- 824
end -- 818
function TouchControls.prototype.drawPortraitStoryTalentCards(self, alpha) -- 971
	local i = 0 -- 972
	do -- 972
		i = 0 -- 973
		while i < #self.portraitTalentCards do -- 973
			local card = self.portraitTalentCards[i + 1] -- 974
			local meta = resolveTalentVisual(card.id) -- 975
			local r = card.rect -- 976
			local cy = r.y + r.height * 0.5 -- 977
			self.padDraw:drawRoundedRect( -- 978
				r, -- 979
				5, -- 980
				toColor( -- 981
					PALETTE.panelBgDeep, -- 981
					math.floor(228 * alpha + 0.5) -- 981
				), -- 981
				1.2, -- 982
				toColor( -- 983
					meta.accent, -- 983
					math.floor(215 * alpha + 0.5) -- 983
				) -- 983
			) -- 983
			drawTalentGlyph( -- 985
				self.padInkDraw, -- 985
				r.x + 17, -- 985
				cy, -- 985
				8.5, -- 985
				card.id, -- 985
				meta.accent, -- 985
				math.min(1, alpha + 0.1), -- 985
				meta.accentCore -- 985
			) -- 985
			self.texts:put( -- 986
				"xs", -- 987
				meta.title .. " · 落印", -- 988
				r.x + 31, -- 989
				cy, -- 990
				toColor(meta.accentCore), -- 991
				0, -- 992
				0.5, -- 993
				"Left", -- 994
				0.4, -- 995
				math.min(1, alpha + 0.12), -- 996
				0.08 -- 997
			) -- 997
			i = i + 1 -- 973
		end -- 973
	end -- 973
end -- 971
return ____exports -- 971