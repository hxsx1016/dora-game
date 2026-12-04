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
local App = ____Dora.App -- 14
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
--- 横屏触控叠加层缩放（物理 dp 感知）：
-- - 桌面 / Web 1x 逻辑像素保持 vp.uiScale 不变；
-- - 高 DPI 物理像素视口（安卓手机/平板/高密移动 Web）向 ~46–52dp 目标收敛（dpr * 0.72），
--   避免 6.1 寸 2400×1080 手机按钮缩到 ~31dp 或 11 寸平板按钮过大遮挡画面。
local function computeLandscapeOverlayScale(vp) -- 57
	local base = math.max(0.25, vp.uiScale) -- 58
	local dpr = 1 -- 59
	do -- 59
		local function ____catch() -- 59
			dpr = 1 -- 66
		end -- 66
		local ____try = pcall(function() -- 66
			local rawDpr = App.devicePixelRatio -- 61
			if type(rawDpr) == "number" and rawDpr > 1.05 then -- 61
				dpr = math.max( -- 63
					1, -- 63
					math.min(4, rawDpr) -- 63
				) -- 63
			end -- 63
		end) -- 63
		if not ____try then -- 63
			____catch() -- 63
		end -- 63
	end -- 63
	local viewMatchesBuffer = false -- 68
	do -- 68
		local function ____catch() -- 68
			viewMatchesBuffer = false -- 75
		end -- 75
		local ____try = pcall(function() -- 75
			local bufW = App.bufferSize.width -- 70
			if bufW > 0 and math.abs(vp.fullW - bufW) <= 8 then -- 70
				viewMatchesBuffer = true -- 72
			end -- 72
		end) -- 72
		if not ____try then -- 72
			____catch() -- 72
		end -- 72
	end -- 72
	if dpr > 1.05 and viewMatchesBuffer then -- 72
		local dpTarget = dpr * 0.72 -- 78
		local maxForHeight = math.max(base, vp.fullH / 460) -- 79
		local minForTablet = base * 0.78 -- 80
		return math.max( -- 81
			minForTablet, -- 81
			math.min(maxForHeight, dpTarget) -- 81
		) -- 81
	end -- 81
	return base -- 83
end -- 57
local function accentPalette(accent) -- 117
	if accent == "cyan" then -- 117
		return PALETTE.cyan -- 118
	end -- 118
	if accent == "amber" then -- 118
		return PALETTE.amber -- 119
	end -- 119
	if accent == "rouge" then -- 119
		return PALETTE.rouge -- 120
	end -- 120
	if accent == "emerald" then -- 120
		return PALETTE.emerald -- 121
	end -- 121
	return PALETTE.silkLine -- 122
end -- 117
local function accentCore(accent) -- 125
	if accent == "cyan" then -- 125
		return PALETTE.cyanCore -- 126
	end -- 126
	if accent == "amber" then -- 126
		return PALETTE.amberCore -- 127
	end -- 127
	if accent == "rouge" then -- 127
		return PALETTE.crimsonCore -- 128
	end -- 128
	if accent == "emerald" then -- 128
		return PALETTE.emerald -- 129
	end -- 129
	return PALETTE.textBright -- 130
end -- 125
local function drawRingArc(draw, cx, cy, r, startRad, sweepRad, thickness, color, segments) -- 133
	if segments == nil then -- 133
		segments = 28 -- 142
	end -- 142
	if r <= 1 or math.abs(sweepRad) <= 0.001 then -- 142
		return -- 144
	end -- 144
	local n = math.max( -- 145
		4, -- 145
		math.ceil(segments * math.min( -- 145
			1, -- 145
			math.abs(sweepRad) / TWO_PI -- 145
		)) -- 145
	) -- 145
	local prevX = cx + math.cos(startRad) * r -- 146
	local prevY = cy + math.sin(startRad) * r -- 147
	local i = 1 -- 148
	do -- 148
		i = 1 -- 149
		while i <= n do -- 149
			local a = startRad + sweepRad * i / n -- 150
			local nx = cx + math.cos(a) * r -- 151
			local ny = cy + math.sin(a) * r -- 152
			draw:drawSegment( -- 153
				Vec2(prevX, prevY), -- 153
				Vec2(nx, ny), -- 153
				thickness, -- 153
				color -- 153
			) -- 153
			prevX = nx -- 154
			prevY = ny -- 155
			i = i + 1 -- 149
		end -- 149
	end -- 149
end -- 133
local function fillCirclePoly(draw, cx, cy, r, fill, borderWidth, borderColor, segments) -- 159
	if borderWidth == nil then -- 159
		borderWidth = 0 -- 165
	end -- 165
	if segments == nil then -- 165
		segments = 26 -- 167
	end -- 167
	local pts = {} -- 169
	local i = 0 -- 170
	do -- 170
		i = 0 -- 171
		while i < segments do -- 171
			local a = TWO_PI * i / segments -- 172
			pts[#pts + 1] = Vec2( -- 173
				cx + math.cos(a) * r, -- 173
				cy + math.sin(a) * r -- 173
			) -- 173
			i = i + 1 -- 171
		end -- 171
	end -- 171
	if borderWidth > 0 and borderColor ~= nil then -- 171
		draw:drawPolygon(pts, fill, borderWidth, borderColor) -- 176
	else -- 176
		draw:drawPolygon(pts, fill) -- 178
	end -- 178
end -- 159
local function isNearLowLedgeForButton(p) -- 182
	if p.childMode then -- 182
		return false -- 183
	end -- 183
	local a = p.player -- 184
	local probeX = a.x + a.facing * 26 -- 185
	local i = 0 -- 186
	do -- 186
		i = 0 -- 187
		while i < #p.boxes do -- 187
			do -- 187
				local b = p.boxes[i + 1] -- 188
				if b.broken == true or b.hidden == true then -- 188
					goto __continue32 -- 189
				end -- 189
				local h = b.y1 - b.y0 -- 190
				if h >= 24 and h <= 62 and probeX >= b.x0 - 16 and probeX <= b.x1 + 16 and math.abs(a.y - b.y0) <= 14 then -- 190
					return true -- 193
				end -- 193
			end -- 193
			::__continue32:: -- 193
			i = i + 1 -- 187
		end -- 187
	end -- 187
	return false -- 196
end -- 182
local function isInLowArch(p) -- 199
	if p:isUnderLowCeiling() then -- 199
		return true -- 200
	end -- 200
	local arch = p.room.arch -- 201
	if arch.h <= 0 then -- 201
		return false -- 202
	end -- 202
	return p.player.x >= arch.x0 - 10 and p.player.x <= arch.x1 + 10 and p.player.y <= arch.y + arch.h -- 203
end -- 199
____exports.TouchControls = __TS__Class() -- 206
local TouchControls = ____exports.TouchControls -- 206
TouchControls.name = "TouchControls" -- 206
function TouchControls.prototype.____constructor(self, parent, portraitDelegate) -- 227
	self.portraitTalentCards = {} -- 217
	self.portraitModalPills = {} -- 218
	self.portraitCraftCards = {} -- 219
	self.lastScreen = "title" -- 222
	self.time = 0 -- 224
	self.hasDrawn = false -- 225
	self.portraitDelegate = portraitDelegate -- 228
	self.overlayRoot = Node() -- 230
	self.overlayRoot.order = 60 -- 231
	self.overlayRoot:addTo(parent) -- 232
	if portraitDelegate ~= nil then -- 232
		local deck = DrawNode() -- 235
		deck.order = 0 -- 236
		deck:addTo(self.overlayRoot) -- 237
		self.deckDraw = deck -- 238
	end -- 238
	self.padDraw = DrawNode() -- 241
	self.padDraw.order = 2 -- 242
	self.padDraw:addTo(self.overlayRoot) -- 243
	self.padArt = __TS__New(AssetSlotHost, self.overlayRoot, 3) -- 245
	self.padInkDraw = DrawNode() -- 247
	self.padInkDraw.order = 5 -- 248
	self.padInkDraw:addTo(self.overlayRoot) -- 249
	local additive = BlendFunc("SrcAlpha", "One") -- 251
	self.padGlow = DrawNode() -- 252
	self.padGlow.order = 7 -- 253
	self.padGlow.blendFunc = additive -- 254
	self.padGlow:addTo(self.overlayRoot) -- 255
	self.texts = __TS__New(TextPool, self.overlayRoot, 10, {xs = 24, sm = 12}) -- 258
end -- 227
function TouchControls.prototype.getAllocatedLabelCount(self) -- 261
	return self.texts.totalAllocated -- 262
end -- 261
function TouchControls.prototype.getTopRightStageAvoidUi(self) -- 269
	local ctx = self.lastContext -- 270
	if ctx == nil or not ctx.overlayActive or ctx.viewport.isPortrait then -- 270
		return 0 -- 272
	end -- 272
	local vp = ctx.viewport -- 274
	local ovScale = math.max(0.25, ctx.overlayScale) -- 275
	local uiScale = math.max(0.25, vp.uiScale) -- 276
	local stageRight = vp.stageX + vp.stageW -- 277
	local stageTop = vp.stageY + vp.stageH -- 278
	local hudBandMinY = stageTop - 92 * uiScale -- 279
	local maxAvoid = 0 -- 280
	local i = 0 -- 281
	do -- 281
		i = 0 -- 282
		while i < #ctx.buttons do -- 282
			do -- 282
				local btn = ctx.buttons[i + 1] -- 283
				if btn.id ~= "pause" and btn.id ~= "mute" and btn.id ~= "fullscreen" then -- 283
					goto __continue44 -- 285
				end -- 285
				local bx0 = (btn.rect ~= nil and btn.rect.x or btn.x - btn.r) * ovScale -- 287
				local by0 = (btn.rect ~= nil and btn.rect.y or btn.y - btn.r) * ovScale -- 288
				local by1 = (btn.rect ~= nil and btn.rect.y + btn.rect.height or btn.y + btn.r) * ovScale -- 289
				if by0 >= stageTop or by1 <= hudBandMinY then -- 289
					goto __continue44 -- 291
				end -- 291
				if bx0 < stageRight then -- 291
					local intrusionUi = (stageRight - bx0) / uiScale + 18 -- 294
					if intrusionUi > maxAvoid then -- 294
						maxAvoid = intrusionUi -- 296
					end -- 296
				end -- 296
			end -- 296
			::__continue44:: -- 296
			i = i + 1 -- 282
		end -- 282
	end -- 282
	return math.max( -- 300
		0, -- 300
		math.min( -- 300
			260, -- 300
			math.floor(maxAvoid + 0.5) -- 300
		) -- 300
	) -- 300
end -- 269
function TouchControls.prototype.getLayoutSummary(self, router) -- 303
	local buttonIds = {} -- 313
	local zoneIds = {} -- 314
	if self.lastContext ~= nil then -- 314
		local i = 0 -- 316
		do -- 316
			i = 0 -- 317
			while i < #self.lastContext.buttons do -- 317
				buttonIds[#buttonIds + 1] = self.lastContext.buttons[i + 1].id -- 318
				i = i + 1 -- 317
			end -- 317
		end -- 317
		do -- 317
			i = 0 -- 320
			while i < #self.lastContext.rectZones do -- 320
				zoneIds[#zoneIds + 1] = self.lastContext.rectZones[i + 1].id -- 321
				i = i + 1 -- 320
			end -- 320
		end -- 320
	end -- 320
	local ____buttonIds_6 = buttonIds -- 325
	local ____zoneIds_7 = zoneIds -- 326
	local ____temp_0 -- 327
	if self.lastContext ~= nil then -- 327
		____temp_0 = self.lastContext.viewport.isPortrait -- 327
	else -- 327
		____temp_0 = false -- 327
	end -- 327
	local ____temp_1 -- 328
	if self.lastContext ~= nil then -- 328
		____temp_1 = self.lastContext.overlayActive -- 328
	else -- 328
		____temp_1 = false -- 328
	end -- 328
	local ____temp_2 -- 329
	if router ~= nil then -- 329
		____temp_2 = router.crouchToggled -- 329
	else -- 329
		____temp_2 = false -- 329
	end -- 329
	local ____temp_3 -- 330
	if router ~= nil then -- 330
		____temp_3 = router.slowToggled -- 330
	else -- 330
		____temp_3 = false -- 330
	end -- 330
	local ____temp_4 -- 331
	if router ~= nil then -- 331
		____temp_4 = router.coverToggled -- 331
	else -- 331
		____temp_4 = false -- 331
	end -- 331
	local ____temp_5 -- 332
	if router ~= nil then -- 332
		____temp_5 = router.cartGripLatched -- 332
	else -- 332
		____temp_5 = false -- 332
	end -- 332
	return { -- 324
		buttonIds = ____buttonIds_6, -- 325
		zoneIds = ____zoneIds_7, -- 326
		isPortrait = ____temp_0, -- 327
		overlayActive = ____temp_1, -- 328
		crouchToggled = ____temp_2, -- 329
		slowToggled = ____temp_3, -- 330
		coverToggled = ____temp_4, -- 331
		cartGripLatch = ____temp_5 -- 332
	} -- 332
end -- 303
function TouchControls.prototype.syncContext(self, params) -- 336
	self.time = self.time + math.min( -- 337
		0.05, -- 337
		math.max(0, params.dt) -- 337
	) -- 337
	self.portraitTalentCards = {} -- 338
	self.portraitModalPills = {} -- 339
	self.portraitCraftCards = {} -- 340
	self.portraitReloadPadVis = nil -- 341
	self.tacticalPill = nil -- 342
	self.lastScreen = params.screen -- 343
	self.lastPlay = params.play -- 344
	local vp = params.viewport -- 346
	local p = params.play -- 347
	local router = params.router -- 348
	local pDel = self.portraitDelegate -- 349
	local isPortrait = pDel ~= nil and vp.isPortrait -- 350
	local overlayScale = isPortrait and math.max(1, vp.portraitScale) or computeLandscapeOverlayScale(vp) -- 351
	local ovW = vp.fullW / math.max(0.25, overlayScale) -- 352
	local ovH = vp.fullH / math.max(0.25, overlayScale) -- 353
	local deckHOv = vp.deckH / math.max(0.25, overlayScale) -- 354
	local safeL = vp.safe.left / math.max(0.25, overlayScale) -- 355
	local safeR = vp.safe.right / math.max(0.25, overlayScale) -- 356
	local safeT = vp.safe.top / math.max(0.25, overlayScale) -- 357
	local safeB = vp.safe.bottom / math.max(0.25, overlayScale) -- 358
	local stageLeftOv = vp.stageX / math.max(0.25, overlayScale) -- 359
	local stageRightOv = (vp.stageX + vp.stageW) / math.max(0.25, overlayScale) -- 360
	local stageBotOv = vp.stageY / math.max(0.25, overlayScale) -- 361
	local stageTopOv = (vp.stageY + vp.stageH) / math.max(0.25, overlayScale) -- 362
	local leftMatteOv = stageLeftOv -- 363
	local rightMatteOv = ovW - stageRightOv -- 364
	local botMatteOv = stageBotOv -- 365
	local topMatteOv = ovH - stageTopOv -- 366
	local overlayActive = params.overlayActive -- 368
	local sc = router.settings.touchScale -- 369
	local isPlayMode = params.mode == 1 and params.screen == "play" and p ~= nil -- 371
	local gameplayActive = isPlayMode -- 372
	local modal = not isPlayMode or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or params.ledgerOpen == true -- 373
	local cutsceneBlocking = isPlayMode and p ~= nil and isCutsceneBlockingPlay(p) -- 375
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 377
	local cart = p ~= nil and p.room.cart or nil -- 378
	local cartNearby = p ~= nil and cart ~= nil and not p.cartDocked and cart.bodyW > 0 and (p.gripping or p:cartHandleInReach()) -- 379
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and p.room.key == "village" and p.hasBottle and not p.passed -- 381
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 382
	local gateWait = isPlayMode and p ~= nil and p.phase == "gate-wait" -- 383
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not gateWait and not p.gripping and not cutsceneBlocking and not modal and p.escort.state ~= "calming" -- 384
	local buttons = {} -- 387
	local rectZones = {} -- 388
	local pGeom = isPortrait and pDel ~= nil and pDel:computeStickGeom( -- 390
		vp, -- 391
		ovW, -- 391
		safeL, -- 391
		safeB, -- 391
		sc -- 391
	) or nil -- 391
	local stickMaxR = pGeom ~= nil and pGeom.stickMaxR or STICK_BASE_R_LANDSCAPE * sc -- 393
	local landStickX = leftMatteOv > 24 and math.max( -- 395
		safeL + 92 * sc, -- 396
		math.min(safeL + 126 * sc, leftMatteOv * 0.55 + 48 * sc) -- 396
	) or safeL + 126 * sc -- 396
	local landStickY = botMatteOv > 2 and math.max(safeB + 112 * sc, stageBotOv + 66 * sc) or safeB + 126 * sc -- 398
	local stickDefaultX = pGeom ~= nil and pGeom.stickDefaultX or landStickX -- 401
	local stickDefaultY = pGeom ~= nil and pGeom.stickDefaultY or landStickY -- 402
	local stickZoneMaxX = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxX or ovW * 0.46) -- 403
	local stickZoneMaxY = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxY or ovH - 110) -- 404
	local bottleCancelCenter = {x = ovW - safeR - 106 * sc, y = safeB + 124 * sc, r = 44 * sc} -- 406
	local fireCancelCenter = isPortrait and ({ -- 407
		x = ovW * 0.5, -- 408
		y = math.max(safeB + 40 * sc, deckHOv - 38 * sc), -- 408
		r = 34 * sc -- 408
	}) or ({x = ovW - safeR - 278 * sc, y = safeB + 236 * sc, r = 38 * sc}) -- 408
	if overlayActive then -- 408
		if isPortrait and pDel ~= nil then -- 408
			pDel:pushTopButtons( -- 414
				buttons, -- 415
				vp, -- 415
				ovW, -- 415
				ovH, -- 415
				safeR, -- 415
				gameplayActive, -- 415
				p, -- 415
				params.isMuted, -- 416
				params.isFullscreen, -- 416
				params.canToggleFullscreen -- 416
			) -- 416
		elseif isPlayMode and not modal then -- 416
			local px = rightMatteOv - safeR >= 100 and math.max(stageRightOv + 4, ovW - safeR - 102) or ovW - safeR - 112 -- 419
			local py = ovH - safeT - 66 -- 422
			if topMatteOv >= 64 then -- 422
				py = math.max( -- 425
					stageTopOv + 8, -- 425
					math.min( -- 425
						ovH - safeT - 48, -- 425
						stageTopOv + math.max(10, (topMatteOv - 42) * 0.35) -- 425
					) -- 425
				) -- 425
			elseif topMatteOv > 2 then -- 425
				py = stageTopOv - math.max(0, safeT - topMatteOv) - 58 -- 428
			end -- 428
			buttons[#buttons + 1] = { -- 430
				id = "pause", -- 431
				x = px + 46, -- 432
				y = py + 21, -- 433
				r = 28, -- 434
				shape = "pill", -- 435
				rect = Rect(px, py, 94, 42), -- 436
				label = "暂歇", -- 437
				accent = "silk", -- 438
				active = false, -- 439
				highlighted = false, -- 440
				progress = 0, -- 441
				dimmed = false -- 442
			} -- 442
			if params.showWebTopPills then -- 442
				local mw = 58 -- 445
				local mx = px - mw - 10 -- 446
				buttons[#buttons + 1] = { -- 447
					id = "mute", -- 448
					x = mx + mw * 0.5, -- 449
					y = py + 21, -- 450
					r = 22, -- 451
					shape = "pill", -- 452
					rect = Rect(mx, py + 4, mw, 34), -- 453
					label = params.isMuted and "静音" or "有声", -- 454
					accent = params.isMuted and "rouge" or "cyan", -- 455
					active = params.isMuted, -- 456
					highlighted = false, -- 457
					progress = 0, -- 458
					dimmed = false -- 459
				} -- 459
				if params.canToggleFullscreen then -- 459
					local fw = 58 -- 462
					local fx = mx - fw - 8 -- 463
					buttons[#buttons + 1] = { -- 464
						id = "fullscreen", -- 465
						x = fx + fw * 0.5, -- 466
						y = py + 21, -- 467
						r = 22, -- 468
						shape = "pill", -- 469
						rect = Rect(fx, py + 4, fw, 34), -- 470
						label = params.isFullscreen and "窗口" or "全屏", -- 471
						accent = "silk", -- 472
						active = params.isFullscreen, -- 473
						highlighted = false, -- 474
						progress = 0, -- 475
						dimmed = false -- 476
					} -- 476
				end -- 476
			end -- 476
		end -- 476
	end -- 476
	if isPortrait and pDel ~= nil and overlayActive and params.screen ~= "splash" and (not gameplayActive or isPlayMode and p ~= nil and p.paused) then -- 476
		pDel:pushMenuNavButtons( -- 486
			buttons, -- 486
			vp, -- 486
			ovW, -- 486
			safeL, -- 486
			safeR, -- 486
			safeB -- 486
		) -- 486
	end -- 486
	local prompt -- 490
	local portraitReloadPad -- 491
	if isPlayMode and p ~= nil and not p.paused and not cutsceneBlocking then -- 491
		local function addZone(id, b) -- 493
			rectZones[#rectZones + 1] = { -- 494
				id = id, -- 494
				rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 494
			} -- 494
		end -- 493
		if p.reloadOpen and isPortrait and overlayActive and deckHOv >= 168 then -- 493
			local wheel = params.reloadWheelLayout or ({panelCenterX = 940, panelCenterY = 374, cellStep = 66}) -- 501
			local padX = math.max(14, safeL + 12) -- 502
			local btnY = safeB + 32 -- 503
			local btnH = 38 -- 504
			local gridBot = btnY + btnH + 22 -- 505
			local gridTop = deckHOv - 20 -- 506
			local availH = math.max(108, gridTop - gridBot) -- 507
			local step = math.max( -- 508
				46, -- 508
				math.min( -- 508
					72, -- 508
					math.min((ovW - padX * 2 - 44) * 0.44, availH * 0.42) -- 508
				) -- 508
			) -- 508
			local cx = ovW * 0.5 -- 509
			local cy = gridBot + availH * 0.5 -- 510
			local padHalf = step + 34 -- 511
			local padRect = Rect(cx - padHalf, cy - padHalf, padHalf * 2, padHalf * 2) -- 512
			portraitReloadPad = { -- 513
				cx = cx, -- 514
				cy = cy, -- 515
				step = step, -- 516
				wheelCx = wheel.panelCenterX, -- 517
				wheelCy = wheel.panelCenterY, -- 518
				wheelStep = wheel.cellStep, -- 519
				rect = padRect -- 520
			} -- 520
			self.portraitReloadPadVis = { -- 522
				cx = cx, -- 522
				cy = cy, -- 522
				step = step, -- 522
				rect = padRect, -- 522
				path = __TS__ArraySlice(p.reloadPath) -- 522
			} -- 522
			local hasAmmo = p:canUseAmmoPack() -- 524
			local gap = 8 -- 525
			local availW = ovW - padX * 2 -- 526
			local count = hasAmmo and 3 or 2 -- 527
			local bw = (availW - gap * (count - 1)) / count -- 528
			local rReset = Rect(padX, btnY, bw, btnH) -- 529
			local rCancel = Rect(padX + bw + gap, btnY, bw, btnH) -- 530
			rectZones[#rectZones + 1] = {id = "reload:reset", rect = rReset} -- 531
			rectZones[#rectZones + 1] = {id = "reload:cancel", rect = rCancel} -- 532
			local ____self_portraitModalPills_8 = self.portraitModalPills -- 532
			____self_portraitModalPills_8[#____self_portraitModalPills_8 + 1] = { -- 533
				id = "reload:reset", -- 533
				rect = rReset, -- 533
				label = "重画", -- 533
				accent = "rouge", -- 533
				highlighted = #p.reloadPath > 1 -- 533
			} -- 533
			local ____self_portraitModalPills_9 = self.portraitModalPills -- 533
			____self_portraitModalPills_9[#____self_portraitModalPills_9 + 1] = { -- 534
				id = "reload:cancel", -- 534
				rect = rCancel, -- 534
				label = "收起盘面", -- 534
				accent = "silk", -- 534
				highlighted = false -- 534
			} -- 534
			if hasAmmo then -- 534
				local rAmmo = Rect(padX + (bw + gap) * 2, btnY, bw, btnH) -- 536
				rectZones[#rectZones + 1] = {id = "reload:ammo", rect = rAmmo} -- 537
				local ____self_portraitModalPills_10 = self.portraitModalPills -- 537
				____self_portraitModalPills_10[#____self_portraitModalPills_10 + 1] = { -- 538
					id = "reload:ammo", -- 538
					rect = rAmmo, -- 538
					label = "弹包 ×" .. tostring(p.run.inventory.ammo), -- 538
					accent = "amber", -- 538
					highlighted = true -- 538
				} -- 538
			end -- 538
		end -- 538
		if p.craftBench.active and isPortrait and overlayActive and deckHOv >= 168 then -- 538
			local padX = math.max(12, safeL + 10) -- 544
			local gap = 8 -- 545
			local availW = ovW - padX * 2 -- 546
			local btnY = safeB + 32 -- 547
			local btnH = 40 -- 548
			local selIdx = params.craftSelectedIdx or 0 -- 549
			local count = #CRAFT_RECIPES -- 550
			if count > 0 then -- 550
				local cardW = (availW - gap * (count - 1)) / count -- 552
				local cardY = btnY + btnH + 12 -- 553
				local cardH = math.max( -- 554
					76, -- 554
					math.min(138, deckHOv - cardY - 12) -- 554
				) -- 554
				local inv = p.run.inventory -- 555
				local ci = 0 -- 556
				do -- 556
					ci = 0 -- 557
					while ci < count do -- 557
						local rec = CRAFT_RECIPES[ci + 1] -- 558
						local r = Rect(padX + ci * (cardW + gap), cardY, cardW, cardH) -- 559
						rectZones[#rectZones + 1] = { -- 560
							id = "craft:card:" .. tostring(ci), -- 560
							rect = r -- 560
						} -- 560
						local crafted = p.run.story.craftedWeapon == rec.id -- 561
						local equipped = p.equippedWeapon == rec.id -- 562
						local miss = missingMaterials(inv, rec) -- 563
						local canCraft = not crafted and p.run.story.craftedWeapon == "" and #miss == 0 -- 564
						local costParts = {} -- 565
						if (rec.cost.wood or 0) > 0 then -- 565
							costParts[#costParts + 1] = (("木 " .. tostring(inv.wood)) .. "/") .. tostring(rec.cost.wood or 0) -- 566
						end -- 566
						if (rec.cost.bell or 0) > 0 then -- 566
							costParts[#costParts + 1] = (("铃 " .. tostring(inv.bell)) .. "/") .. tostring(rec.cost.bell or 0) -- 567
						end -- 567
						local ____self_portraitCraftCards_11 = self.portraitCraftCards -- 567
						____self_portraitCraftCards_11[#____self_portraitCraftCards_11 + 1] = { -- 568
							idx = ci, -- 569
							rect = r, -- 570
							title = rec.name, -- 571
							sub = rec.enhancedEffect == "light" and "增强 · 灯纹穿透" or "增强 · 铃纹回声", -- 572
							cost = table.concat(costParts, "  "), -- 573
							selected = ci == selIdx, -- 574
							canCraft = canCraft, -- 575
							crafted = crafted, -- 576
							equipped = equipped -- 577
						} -- 577
						ci = ci + 1 -- 557
					end -- 557
				end -- 557
				local selRec = CRAFT_RECIPES[math.max( -- 580
					0, -- 580
					math.min(count - 1, selIdx) -- 580
				) + 1] -- 580
				local selCrafted = p.run.story.craftedWeapon == selRec.id -- 581
				local selEquipped = p.equippedWeapon == selRec.id -- 582
				local selCanCraft = not selCrafted and p.run.story.craftedWeapon == "" and #missingMaterials(inv, selRec) == 0 -- 583
				local confirmW = availW * 0.62 -- 584
				local closeW = availW - confirmW - gap -- 585
				local rConf = Rect(padX, btnY, confirmW, btnH) -- 586
				local rClose = Rect(padX + confirmW + gap, btnY, closeW, btnH) -- 587
				rectZones[#rectZones + 1] = {id = "craft:confirm", rect = rConf} -- 588
				rectZones[#rectZones + 1] = {id = "craft:close", rect = rClose} -- 589
				local confLabel = selEquipped and "已佩此铳" or (selCrafted and "改佩 · " .. selRec.name or (selCanCraft and "确认打造 · " .. selRec.name or "材料不足")) -- 590
				local ____self_portraitModalPills_12 = self.portraitModalPills -- 590
				____self_portraitModalPills_12[#____self_portraitModalPills_12 + 1] = { -- 593
					id = "craft:confirm", -- 594
					rect = rConf, -- 595
					label = confLabel, -- 596
					accent = (selCanCraft or selCrafted and not selEquipped) and "amber" or "silk", -- 597
					highlighted = selCanCraft or selCrafted and not selEquipped -- 598
				} -- 598
				local ____self_portraitModalPills_13 = self.portraitModalPills -- 598
				____self_portraitModalPills_13[#____self_portraitModalPills_13 + 1] = { -- 600
					id = "craft:close", -- 601
					rect = rClose, -- 602
					label = "收起工台", -- 603
					accent = "silk", -- 604
					highlighted = false -- 605
				} -- 605
			end -- 605
		end -- 605
		if not p.reloadOpen and not p.craftBench.active then -- 605
			if not p.escortFailed and not params.ledgerOpen and params.ledgerBox and params.ledgerBox.width > 0 then -- 605
				addZone("ledger:toggle", params.ledgerBox) -- 613
			end -- 613
			if not p.escortFailed and not params.ledgerOpen and #p:getStoryTalentOffers() > 0 and params.talentToggleBox and params.talentToggleBox.width > 0 then -- 613
				addZone("talent:toggle", params.talentToggleBox) -- 617
			end -- 617
			if params.escortDeathBoxes then -- 617
				addZone("escort:retry", params.escortDeathBoxes.retry) -- 620
				addZone("escort:title", params.escortDeathBoxes.title) -- 621
			end -- 621
			do -- 621
				local i = 0 -- 623
				while i < #params.storyTalentBoxes do -- 623
					addZone( -- 624
						"talent:" .. tostring(i), -- 624
						params.storyTalentBoxes[i + 1] -- 624
					) -- 624
					i = i + 1 -- 623
				end -- 623
			end -- 623
			if isPortrait and overlayActive and deckHOv >= 160 then -- 623
				local padX = math.max(12, safeL + 10) -- 627
				local gap = 8 -- 628
				local availW = ovW - padX * 2 -- 629
				if params.ledgerOpen then -- 629
					local bw = math.min(240, availW) -- 631
					local bh = 44 -- 632
					local rClose = Rect( -- 633
						(ovW - bw) * 0.5, -- 633
						safeB + math.max(54, deckHOv * 0.42 - bh * 0.5), -- 633
						bw, -- 633
						bh -- 633
					) -- 633
					rectZones[#rectZones + 1] = {id = "ledger:close", rect = rClose} -- 634
					local ____self_portraitModalPills_14 = self.portraitModalPills -- 634
					____self_portraitModalPills_14[#____self_portraitModalPills_14 + 1] = { -- 635
						id = "ledger:close", -- 635
						rect = rClose, -- 635
						label = "合卷返回", -- 635
						accent = "rouge", -- 635
						highlighted = true -- 635
					} -- 635
				elseif p.escortFailed then -- 635
					local bw = (availW - gap) * 0.5 -- 637
					local bh = 46 -- 638
					local by = safeB + math.max(54, deckHOv * 0.42 - bh * 0.5) -- 639
					local rRetry = Rect(padX, by, bw, bh) -- 640
					local rTitle = Rect(padX + bw + gap, by, bw, bh) -- 641
					rectZones[#rectZones + 1] = {id = "escort:retry", rect = rRetry} -- 642
					rectZones[#rectZones + 1] = {id = "escort:title", rect = rTitle} -- 643
					local ____self_portraitModalPills_15 = self.portraitModalPills -- 643
					____self_portraitModalPills_15[#____self_portraitModalPills_15 + 1] = { -- 644
						id = "escort:retry", -- 644
						rect = rRetry, -- 644
						label = "重整再赴", -- 644
						accent = "amber", -- 644
						highlighted = true -- 644
					} -- 644
					local ____self_portraitModalPills_16 = self.portraitModalPills -- 644
					____self_portraitModalPills_16[#____self_portraitModalPills_16 + 1] = { -- 645
						id = "escort:title", -- 645
						rect = rTitle, -- 645
						label = "返回标题", -- 645
						accent = "silk", -- 645
						highlighted = false -- 645
					} -- 645
				elseif deckHOv >= 180 then -- 645
					local offers = p:getStoryTalentOffers() -- 647
					local count = math.min(#offers, #params.storyTalentBoxes) -- 648
					if count > 0 then -- 648
						local tall = p.talentModalActive -- 650
						local cardW = (availW - gap * (count - 1)) / count -- 651
						local togH = tall and 36 or 0 -- 652
						local cardH = tall and math.max( -- 653
							92, -- 653
							math.min(148, deckHOv - safeB - togH - 54) -- 653
						) or 48 -- 653
						local cardY = deckHOv - cardH - 10 -- 654
						do -- 654
							local ti = 0 -- 655
							while ti < count do -- 655
								local r = Rect(padX + ti * (cardW + gap), cardY, cardW, cardH) -- 656
								rectZones[#rectZones + 1] = { -- 657
									id = "talent:" .. tostring(ti), -- 657
									rect = r -- 657
								} -- 657
								local ____self_portraitTalentCards_17 = self.portraitTalentCards -- 657
								____self_portraitTalentCards_17[#____self_portraitTalentCards_17 + 1] = {slot = ti, id = offers[ti + 1], rect = r, tall = tall} -- 658
								ti = ti + 1 -- 655
							end -- 655
						end -- 655
						if tall then -- 655
							local tw = math.min(168, availW * 0.54) -- 661
							local rTog = Rect( -- 662
								(ovW - tw) * 0.5, -- 662
								math.max(safeB + 30, cardY - togH - 10), -- 662
								tw, -- 662
								togH -- 662
							) -- 662
							rectZones[#rectZones + 1] = {id = "talent:toggle", rect = rTog} -- 663
							local ____self_portraitModalPills_18 = self.portraitModalPills -- 663
							____self_portraitModalPills_18[#____self_portraitModalPills_18 + 1] = { -- 664
								id = "talent:toggle", -- 664
								rect = rTog, -- 664
								label = "收束看地形", -- 664
								accent = "silk", -- 664
								highlighted = false -- 664
							} -- 664
						end -- 664
					end -- 664
				end -- 664
			end -- 664
		end -- 664
	end -- 664
	if isPlayMode and p ~= nil and not modal and not cutsceneBlocking then -- 664
		prompt = deriveWorldPrompt(p) -- 672
		if prompt ~= nil and (string.find(prompt.keyTag, "E", nil, true) or 0) - 1 >= 0 and params.cam ~= nil and params.assistHintsEnabled then -- 672
			local keyW = math.max( -- 675
				24, -- 675
				visualTextWidth(prompt.keyTag, 15) + 16 -- 675
			) -- 675
			local labelW = visualTextWidth(prompt.label, 15) -- 676
			local pillW = keyW + labelW + 24 -- 677
			local padX = math.max(115, pillW * 0.5 + 24) -- 678
			local point = params.cam:worldToScreen(prompt.x, prompt.y) -- 679
			local sxUi = math.max( -- 680
				padX + vp.safeUi.left, -- 680
				math.min(vp.uiW - padX - vp.safeUi.right, point.x / vp.uiScale) -- 680
			) -- 680
			local syUi = math.max( -- 681
				96 + vp.safeUi.bottom, -- 681
				math.min(vp.uiH - 110 - vp.safeUi.top, point.y / vp.uiScale) -- 681
			) -- 681
			local vx = vp.stageX + (sxUi - pillW * 0.5 - 12) * vp.uiScale -- 682
			local vy = vp.stageY + (syUi - 22) * vp.uiScale -- 683
			rectZones[#rectZones + 1] = { -- 684
				id = "worldPrompt", -- 685
				rect = Rect(vx / overlayScale, vy / overlayScale, (pillW + 24) * vp.uiScale / overlayScale, 44 * vp.uiScale / overlayScale) -- 686
			} -- 686
		end -- 686
	end -- 686
	if isPlayMode and p ~= nil and not p.paused and not modal and params.modeLocked == true and not overlayActive and params.hudPauseBox ~= nil and params.hudPauseBox.width > 0 then -- 686
		local b = params.hudPauseBox -- 698
		rectZones[#rectZones + 1] = { -- 699
			id = "emergencyPause", -- 700
			rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 701
		} -- 701
	end -- 701
	if isPlayMode and p ~= nil and not p.paused and overlayActive and not isPortrait and p.room.key == "tower" and p.phase == "tower-end" and p:towerEndReady() then -- 701
		local cx = ovW * 0.5 -- 712
		local cy = botMatteOv - safeB >= 56 and safeB + (botMatteOv - safeB) * 0.5 or (botMatteOv > 2 and math.max(safeB + 46, stageBotOv + 46) or safeB + 46) -- 713
		buttons[#buttons + 1] = { -- 716
			id = "nav_confirm", -- 717
			x = cx, -- 718
			y = cy, -- 719
			r = 26, -- 720
			shape = "pill", -- 721
			rect = Rect(cx - 88, cy - 22, 176, 44), -- 722
			label = "继续 · 归程", -- 723
			accent = "amber", -- 724
			active = false, -- 725
			highlighted = true, -- 726
			progress = 0, -- 727
			dimmed = false -- 728
		} -- 728
	end -- 728
	if overlayActive and gameplayActive and p ~= nil and not modal and not cutsceneBlocking then -- 728
		local interactMeta = deriveInteractActionMeta( -- 734
			p, -- 734
			prompt or deriveWorldPrompt(p), -- 734
			cartNearby, -- 734
			router.cartGripLatched -- 734
		) -- 734
		local nearLedge = isNearLowLedgeForButton(p) -- 735
		if isPortrait and pDel ~= nil and pGeom ~= nil then -- 735
			bottleCancelCenter = pDel:pushActionButtons( -- 738
				buttons, -- 739
				vp, -- 739
				ovW, -- 739
				safeR, -- 739
				safeB, -- 739
				pGeom, -- 739
				sc, -- 739
				p, -- 740
				isPlayMode, -- 740
				canBottleAim, -- 740
				nearLedge, -- 740
				interactMeta, -- 740
				router -- 740
			) -- 740
			if not p.childMode and not peacefulRoom and not gateWait then -- 740
				local tac = p:getTacticalItemAction() -- 743
				if tac ~= nil then -- 743
					local u = pGeom.unitPortrait * sc -- 745
					local pw = math.floor(76 * u + 0.5) -- 746
					local ph = math.floor(32 * u + 0.5) -- 747
					local rightX = ovW - safeR - math.floor(64 * u + 0.5) -- 748
					local bottomY = math.max( -- 749
						safeB + math.floor(68 * u + 0.5), -- 749
						deckHOv * 0.36 -- 749
					) -- 749
					local tx = rightX - math.floor(166 * u + 0.5) -- 750
					local ty = bottomY + math.floor(56 * u + 0.5) -- 751
					local tr = Rect(tx - pw * 0.5, ty - ph * 0.5, pw, ph) -- 752
					rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr} -- 753
					self.tacticalPill = { -- 754
						rect = tr, -- 755
						label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""), -- 756
						accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber" -- 757
					} -- 757
				end -- 757
			end -- 757
		else -- 757
			local rightX = rightMatteOv > 24 and math.min( -- 762
				ovW - safeR - 72 * sc, -- 763
				math.max(ovW - safeR - 92 * sc, stageRightOv + rightMatteOv * 0.35) -- 763
			) or ovW - safeR - 92 * sc -- 763
			local bottomY = botMatteOv > 2 and math.max(safeB + 96 * sc, stageBotOv + 56 * sc) or safeB + 110 * sc -- 765
			bottleCancelCenter = {x = rightX - 186 * sc, y = bottomY + 126 * sc, r = 42 * sc} -- 768
			fireCancelCenter = {x = rightX - 196 * sc, y = bottomY + 136 * sc, r = 38 * sc} -- 769
			local fireVis = router:getFireStickVisual() -- 770
			local inLowCeiling = isInLowArch(p) -- 771
			if gateWait then -- 771
				local gateBtnY = botMatteOv - safeB >= 112 * sc and safeB + (botMatteOv - safeB) * 0.5 or (botMatteOv > 2 and math.max(safeB + 82 * sc, stageBotOv + 72 * sc) or safeB + 82 * sc) -- 774
				local ____temp_20 = ovW * 0.5 -- 779
				local ____temp_21 = 50 * sc -- 781
				local ____interactMeta_label_22 = interactMeta.label -- 782
				local ____temp_19 -- 783
				if interactMeta.subLabel ~= "" then -- 783
					____temp_19 = interactMeta.subLabel -- 783
				else -- 783
					____temp_19 = "按住不放" -- 783
				end -- 783
				buttons[#buttons + 1] = { -- 777
					id = "interact", -- 778
					x = ____temp_20, -- 779
					y = gateBtnY, -- 780
					r = ____temp_21, -- 781
					label = ____interactMeta_label_22, -- 782
					subLabel = ____temp_19, -- 783
					accent = "amber", -- 784
					active = router:isButtonHeld("interact"), -- 785
					highlighted = true, -- 786
					progress = interactMeta.progress, -- 787
					dimmed = false -- 788
				} -- 788
			elseif not p.childMode then -- 788
				if not peacefulRoom then -- 788
					buttons[#buttons + 1] = { -- 792
						id = "fire", -- 793
						x = rightX, -- 794
						y = bottomY + 12 * sc, -- 795
						r = 44 * sc, -- 796
						label = fireVis.dragging and (fireVis.cancelHover and "松手取消" or "松手射") or "开火", -- 797
						subLabel = fireVis.dragging and "" or "拖瞄", -- 798
						accent = "rouge", -- 799
						active = router:isButtonHeld("fire"), -- 800
						highlighted = p.reloadPendingEffect ~= "", -- 801
						progress = 0, -- 802
						dimmed = p.gripping -- 803
					} -- 803
				end -- 803
				if not peacefulRoom or p.phase ~= "tower-end" then -- 803
					buttons[#buttons + 1] = { -- 807
						id = "jump", -- 808
						x = peacefulRoom and rightX or rightX - 118 * sc, -- 809
						y = peacefulRoom and bottomY + 10 * sc or bottomY - 12 * sc, -- 810
						r = 33 * sc, -- 811
						label = nearLedge and "翻越" or (peacefulRoom and "跳跃" or "翻滚"), -- 812
						accent = "cyan", -- 813
						active = router:isButtonHeld("jump"), -- 814
						highlighted = nearLedge, -- 815
						progress = 0, -- 816
						dimmed = p.gripping -- 817
					} -- 817
				end -- 817
				if not peacefulRoom then -- 817
					buttons[#buttons + 1] = { -- 821
						id = "cover", -- 822
						x = rightX - 122 * sc, -- 823
						y = bottomY + 92 * sc, -- 824
						r = 31 * sc, -- 825
						label = router.coverToggled and "离掩" or "掩体", -- 826
						accent = "cyan", -- 827
						active = router.coverToggled, -- 828
						highlighted = p.coverNear and not router.coverToggled, -- 829
						progress = 0, -- 830
						dimmed = not p.coverNear and not router.coverToggled -- 831
					} -- 831
				end -- 831
				buttons[#buttons + 1] = { -- 834
					id = "interact", -- 835
					x = rightX - 8 * sc, -- 836
					y = bottomY + 126 * sc, -- 837
					r = 36 * sc, -- 838
					label = interactMeta.label, -- 839
					subLabel = interactMeta.subLabel, -- 840
					accent = interactMeta.urgent and "rouge" or "amber", -- 841
					active = router:isButtonHeld("interact"), -- 842
					highlighted = interactMeta.available, -- 843
					progress = interactMeta.progress, -- 844
					dimmed = not interactMeta.available -- 845
				} -- 845
				local ____temp_25 = isPlayMode and not peacefulRoom -- 847
				if ____temp_25 then -- 847
					local ____opt_23 = p.room.campaign -- 847
					____temp_25 = (____opt_23 and ____opt_23.reloadPuzzle) == true -- 847
				end -- 847
				if ____temp_25 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 847
					buttons[#buttons + 1] = { -- 849
						id = "flare", -- 850
						x = rightX - 208 * sc, -- 851
						y = bottomY + 10 * sc, -- 852
						r = 28 * sc, -- 853
						label = "换弹", -- 854
						accent = "amber", -- 855
						active = false, -- 856
						highlighted = false, -- 857
						progress = 0, -- 858
						dimmed = p.gripping -- 859
					} -- 859
				end -- 859
				if isPlayMode and p.archive.artifactOwned then -- 859
					local eq = p.equippedWeapon == "time_shuttler" -- 863
					local aw = 68 * sc -- 864
					local ah = 34 * sc -- 865
					local ax = rightX - 206 * sc -- 866
					local ay = bottomY + 92 * sc -- 867
					buttons[#buttons + 1] = { -- 868
						id = "artifact", -- 869
						x = ax, -- 870
						y = ay, -- 871
						r = 24 * sc, -- 872
						shape = "pill", -- 873
						rect = Rect(ax - aw * 0.5, ay - ah * 0.5, aw, ah), -- 874
						label = eq and "收器" or "穿梭", -- 875
						accent = "amber", -- 876
						active = eq, -- 877
						highlighted = eq, -- 878
						progress = 0, -- 879
						dimmed = false -- 880
					} -- 880
				end -- 880
				if isPlayMode and not peacefulRoom then -- 880
					local tac = p:getTacticalItemAction() -- 885
					if tac ~= nil then -- 885
						local tw = 86 * sc -- 887
						local th = 36 * sc -- 888
						local tx = rightX - 206 * sc -- 889
						local ty = bottomY + 138 * sc -- 890
						local tr = Rect(tx - tw * 0.5, ty - th * 0.5, tw, th) -- 891
						rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr} -- 892
						self.tacticalPill = { -- 893
							rect = tr, -- 894
							label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""), -- 895
							accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber" -- 896
						} -- 896
					end -- 896
				end -- 896
			else -- 896
				buttons[#buttons + 1] = { -- 901
					id = "jump", -- 902
					x = rightX, -- 903
					y = bottomY + 12 * sc, -- 904
					r = 38 * sc, -- 905
					label = "跳跃", -- 906
					accent = "amber", -- 907
					active = router:isButtonHeld("jump"), -- 908
					highlighted = false, -- 909
					progress = 0, -- 910
					dimmed = p.gripping or inLowCeiling -- 911
				} -- 911
				buttons[#buttons + 1] = { -- 913
					id = "crouch", -- 914
					x = rightX - 110 * sc, -- 915
					y = bottomY - 8 * sc, -- 916
					r = 34 * sc, -- 917
					label = router.crouchToggled and "起身" or "蹲伏", -- 918
					accent = "emerald", -- 919
					active = router.crouchToggled or p.player.crouch, -- 920
					highlighted = p.scavChase and not p.player.crouch or router.crouchToggled and not inLowCeiling, -- 921
					progress = 0, -- 922
					dimmed = false -- 923
				} -- 923
				buttons[#buttons + 1] = { -- 925
					id = "cover", -- 926
					x = rightX - 202 * sc, -- 927
					y = bottomY - 14 * sc, -- 928
					r = 29 * sc, -- 929
					label = router.slowToggled and "常步" or "轻步", -- 930
					accent = "silk", -- 931
					active = router.slowToggled, -- 932
					highlighted = false, -- 933
					progress = 0, -- 934
					dimmed = false -- 935
				} -- 935
				buttons[#buttons + 1] = { -- 937
					id = "interact", -- 938
					x = rightX - 10 * sc, -- 939
					y = bottomY + 118 * sc, -- 940
					r = 36 * sc, -- 941
					label = interactMeta.label, -- 942
					subLabel = interactMeta.subLabel, -- 943
					accent = interactMeta.urgent and "rouge" or "amber", -- 944
					active = router:isButtonHeld("interact"), -- 945
					highlighted = interactMeta.available, -- 946
					progress = interactMeta.progress, -- 947
					dimmed = not interactMeta.available -- 948
				} -- 948
				if canBottleAim then -- 948
					buttons[#buttons + 1] = { -- 951
						id = "bottle", -- 952
						x = rightX - 116 * sc, -- 953
						y = bottomY + 98 * sc, -- 954
						r = 38 * sc, -- 955
						label = "投瓶", -- 956
						subLabel = "拖瞄", -- 957
						accent = "amber", -- 958
						active = router:isButtonHeld("bottle"), -- 959
						highlighted = true, -- 960
						progress = math.min(1, p.aimHold / 0.12), -- 961
						dimmed = false -- 962
					} -- 962
				end -- 962
			end -- 962
		end -- 962
	end -- 962
	local enemyTargets -- 970
	if params.enemyTargets ~= nil then -- 970
		enemyTargets = params.enemyTargets -- 972
	elseif canShoot and router.settings.aimAssist and p ~= nil then -- 972
		enemyTargets = collectAimTargets(p, params.cam, vp.stageW, vp.stageH) -- 974
	else -- 974
		enemyTargets = {} -- 976
	end -- 976
	local muzzle = p ~= nil and projectMuzzle(p, params.cam) or nil -- 979
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 980
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 981
	local ctx = { -- 983
		viewport = vp, -- 984
		overlayScale = overlayScale, -- 985
		overlayActive = overlayActive, -- 986
		activeInputMode = params.activeInputMode or "touch", -- 987
		modeLocked = params.modeLocked == true, -- 988
		inMenuScreen = params.inMenuScreen == true, -- 989
		allowAutoGameplayTouch = params.allowAutoGameplayTouch, -- 990
		allowMouseOnOverlay = params.allowMouseOnOverlay, -- 991
		modal = modal, -- 992
		gameplayActive = gameplayActive, -- 993
		cutsceneBlocking = cutsceneBlocking, -- 994
		childMode = p ~= nil and p.childMode, -- 995
		allowDepth = allowDepth, -- 996
		canShoot = canShoot, -- 997
		canBottleAim = canBottleAim, -- 998
		cartNearby = cartNearby, -- 999
		cartGripping = p ~= nil and p.gripping, -- 1000
		cartUsesToggle = p ~= nil and p.room.key == "c2-granary", -- 1001
		coverNear = p ~= nil and p.coverNear, -- 1002
		playerRolling = p ~= nil and p.player.rollT > 0, -- 1003
		inLowArch = p ~= nil and isInLowArch(p), -- 1004
		inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end", -- 1005
		playerFacing = p ~= nil and p.player.facing or 1, -- 1006
		playerScreenX = playerScreenX, -- 1007
		playerScreenY = playerScreenY, -- 1008
		enemyTargets = enemyTargets, -- 1009
		stickZoneMaxX = stickZoneMaxX, -- 1010
		stickZoneMaxY = stickZoneMaxY, -- 1011
		stickDefaultX = stickDefaultX, -- 1012
		stickDefaultY = stickDefaultY, -- 1013
		stickMaxR = stickMaxR, -- 1014
		stickFixedOrigin = isPortrait, -- 1015
		buttons = buttons, -- 1016
		rectZones = rectZones, -- 1017
		bottleCancelCenter = bottleCancelCenter, -- 1018
		fireCancelCenter = fireCancelCenter, -- 1019
		portraitReloadPad = portraitReloadPad -- 1020
	} -- 1020
	self.lastContext = ctx -- 1023
	router:setFrameContext(ctx, params.dt) -- 1024
	return ctx -- 1025
end -- 336
function TouchControls.prototype.render(self, router) -- 1028
	local ctx = self.lastContext -- 1029
	local pDel = self.portraitDelegate -- 1030
	local portraitVisible = pDel ~= nil and ctx ~= nil and ctx.viewport.isPortrait -- 1031
	local visible = ctx ~= nil and (ctx.overlayActive or portraitVisible) -- 1032
	if not visible then -- 1032
		if not self.hasDrawn then -- 1032
			return -- 1036
		end -- 1036
		local ____opt_30 = self.deckDraw -- 1036
		if ____opt_30 ~= nil then -- 1036
			____opt_30:clear() -- 1038
		end -- 1038
		self.padDraw:clear() -- 1039
		self.padInkDraw:clear() -- 1040
		self.padGlow:clear() -- 1041
		self.padArt:beginFrame() -- 1042
		self.padArt:endFrame() -- 1043
		self.texts:hideAll() -- 1044
		self.hasDrawn = false -- 1045
		return -- 1046
	end -- 1046
	self.hasDrawn = true -- 1049
	local ____opt_32 = self.deckDraw -- 1049
	if ____opt_32 ~= nil then -- 1049
		____opt_32:clear() -- 1050
	end -- 1050
	self.padDraw:clear() -- 1051
	self.padInkDraw:clear() -- 1052
	self.padGlow:clear() -- 1053
	self.padArt:beginFrame() -- 1054
	self.texts:beginFrame() -- 1055
	local vp = ctx.viewport -- 1057
	local sc = math.max(0.25, ctx.overlayScale) -- 1058
	self.overlayRoot.scaleX = sc -- 1059
	self.overlayRoot.scaleY = sc -- 1060
	local ovW = vp.fullW / sc -- 1062
	local ovH = vp.fullH / sc -- 1063
	local baseAlpha = router.settings.touchOpacity -- 1064
	if portraitVisible and pDel ~= nil and self.deckDraw ~= nil then -- 1064
		pDel:drawFrame( -- 1067
			self.deckDraw, -- 1067
			self.padInkDraw, -- 1067
			self.texts, -- 1067
			ctx, -- 1067
			self.lastPlay, -- 1067
			ovW, -- 1067
			ovH -- 1067
		) -- 1067
	end -- 1067
	if not ctx.overlayActive then -- 1067
		self.padArt:endFrame() -- 1071
		self.texts:endFrame() -- 1072
		return -- 1073
	end -- 1073
	if portraitVisible and ctx.cutsceneBlocking and ctx.inTowerEnd and not ctx.modal and self.lastPlay ~= nil and self.lastPlay:towerEndReady() then -- 1073
		local rx = ovW * 0.5 -- 1079
		local ry = math.max(vp.safe.bottom / sc + 54, vp.deckH / sc * 0.5) -- 1080
		drawSilkVeil( -- 1081
			self.padDraw, -- 1081
			self.padArt, -- 1081
			"touch_restart_veil", -- 1081
			rx, -- 1081
			ry, -- 1081
			230, -- 1081
			36, -- 1081
			PALETTE.inkWash, -- 1081
			0.78 * baseAlpha, -- 1081
			1 -- 1081
		) -- 1081
		drawHairline( -- 1082
			self.padInkDraw, -- 1082
			self.padArt, -- 1082
			"touch_restart_line", -- 1082
			rx, -- 1082
			ry + 16, -- 1082
			180, -- 1082
			PALETTE.amber, -- 1082
			0.52 * baseAlpha, -- 1082
			true, -- 1082
			2 -- 1082
		) -- 1082
		self.texts:put( -- 1083
			"xs", -- 1083
			"轻触屏幕再次启程", -- 1083
			rx, -- 1083
			ry, -- 1083
			toColor(PALETTE.amberCore), -- 1083
			0.5, -- 1083
			0.5, -- 1083
			"Center", -- 1083
			1.6, -- 1083
			0.94, -- 1083
			0.08 -- 1083
		) -- 1083
	end -- 1083
	if ctx.gameplayActive and not ctx.modal and not ctx.cutsceneBlocking and ctx.stickZoneMaxX > 0 then -- 1083
		self:drawStick(router, ctx, baseAlpha) -- 1087
	end -- 1087
	self:drawPortraitStoryTalentCards(baseAlpha) -- 1090
	self:drawPortraitReloadPad(baseAlpha) -- 1091
	self:drawPortraitCraftCards(baseAlpha) -- 1092
	self:drawPortraitModalPills(baseAlpha) -- 1093
	self:drawTacticalPill(baseAlpha) -- 1094
	self:drawButtons(router, ctx, baseAlpha) -- 1095
	local bottleDrag = router:getBottleDragVisual() -- 1097
	local fireDrag = router:getFireStickVisual() -- 1098
	local showCancel = bottleDrag.active or fireDrag.dragging or fireDrag.stageAiming -- 1099
	if showCancel then -- 1099
		local cx = bottleDrag.active and bottleDrag.cancelX or fireDrag.cancelX -- 1101
		local cy = bottleDrag.active and bottleDrag.cancelY or fireDrag.cancelY -- 1102
		local cr = bottleDrag.active and bottleDrag.cancelR or fireDrag.cancelR -- 1103
		local ____bottleDrag_active_34 -- 1104
		if bottleDrag.active then -- 1104
			____bottleDrag_active_34 = bottleDrag.cancelHover -- 1104
		else -- 1104
			____bottleDrag_active_34 = fireDrag.cancelHover -- 1104
		end -- 1104
		local hot = ____bottleDrag_active_34 -- 1104
		fillCirclePoly( -- 1105
			self.padDraw, -- 1106
			cx, -- 1107
			cy, -- 1108
			cr, -- 1109
			toColor(hot and PALETTE.crimsonDeep or PALETTE.inkWash, hot and 225 or 175), -- 1110
			0, -- 1111
			nil, -- 1112
			22 -- 1113
		) -- 1113
		drawRingArc( -- 1115
			self.padInkDraw, -- 1115
			cx, -- 1115
			cy, -- 1115
			cr, -- 1115
			0, -- 1115
			TWO_PI, -- 1115
			hot and 2.2 or 1.3, -- 1115
			toColor(hot and PALETTE.crimsonCore or PALETTE.rouge, hot and 245 or 185), -- 1115
			22 -- 1115
		) -- 1115
		self.texts:put( -- 1116
			"xs", -- 1116
			hot and "松手取消" or "拖此取消", -- 1116
			cx, -- 1116
			cy, -- 1116
			toColor(hot and PALETTE.crimsonCore or PALETTE.textBright), -- 1116
			0.5, -- 1116
			0.5, -- 1116
			"Center", -- 1116
			0.8, -- 1116
			0.96, -- 1116
			0.08 -- 1116
		) -- 1116
	end -- 1116
	self.padArt:endFrame() -- 1119
	self.texts:endFrame() -- 1120
end -- 1028
function TouchControls.prototype.drawStick(self, router, ctx, baseAlpha) -- 1123
	local stick = router:getStickVisual() -- 1124
	local stickAlpha = stick.active and math.min(1, baseAlpha + 0.16) or (ctx.viewport.isPortrait and math.min(0.95, baseAlpha * 0.92) or baseAlpha * 0.72) -- 1125
	local ringCol = stick.active and PALETTE.textBright or PALETTE.silkDim -- 1128
	fillCirclePoly( -- 1130
		self.padDraw, -- 1131
		stick.originX, -- 1132
		stick.originY, -- 1133
		stick.radius, -- 1134
		toColor(PALETTE.inkWash, (stick.active and 118 or 78) * stickAlpha), -- 1135
		0, -- 1136
		nil, -- 1137
		28 -- 1138
	) -- 1138
	drawRingArc( -- 1140
		self.padInkDraw, -- 1140
		stick.originX, -- 1140
		stick.originY, -- 1140
		stick.radius, -- 1140
		0, -- 1140
		TWO_PI, -- 1140
		stick.active and 1.5 or 1, -- 1140
		toColor(ringCol, 168 * stickAlpha), -- 1140
		28 -- 1140
	) -- 1140
	if stick.allowDepth then -- 1140
		local dOff = stick.radius - 10 -- 1143
		self.padInkDraw:drawDot( -- 1144
			Vec2(stick.originX, stick.originY + dOff), -- 1144
			2.1, -- 1144
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 1144
		) -- 1144
		self.padInkDraw:drawDot( -- 1145
			Vec2(stick.originX, stick.originY - dOff), -- 1145
			2.1, -- 1145
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 1145
		) -- 1145
		self.padInkDraw:drawDot( -- 1146
			Vec2(stick.originX - dOff, stick.originY), -- 1146
			2.1, -- 1146
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 1146
		) -- 1146
		self.padInkDraw:drawDot( -- 1147
			Vec2(stick.originX + dOff, stick.originY), -- 1147
			2.1, -- 1147
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 1147
		) -- 1147
	end -- 1147
	if ctx.childMode then -- 1147
		drawRingArc( -- 1150
			self.padInkDraw, -- 1151
			stick.originX, -- 1152
			stick.originY, -- 1153
			stick.radius * 0.64, -- 1154
			0, -- 1155
			TWO_PI, -- 1156
			0.95, -- 1157
			toColor(stick.slowZone and PALETTE.emerald or PALETTE.silkDim, (stick.slowZone and 220 or 105) * stickAlpha), -- 1158
			20 -- 1159
		) -- 1159
	end -- 1159
	local knobR = math.max(16, stick.radius * 0.36) -- 1163
	local knobAccent = stick.slowZone and PALETTE.emerald or (ctx.childMode and PALETTE.amber or PALETTE.cyan) -- 1164
	if stick.active then -- 1164
		fillRadialGlow( -- 1166
			self.padGlow, -- 1166
			stick.knobX, -- 1166
			stick.knobY, -- 1166
			knobR * 1.45, -- 1166
			knobR * 1.45, -- 1166
			toColor(knobAccent, 48 * stickAlpha), -- 1166
			Color(0, 0, 0, 0), -- 1166
			12 -- 1166
		) -- 1166
	end -- 1166
	fillCirclePoly( -- 1168
		self.padDraw, -- 1169
		stick.knobX, -- 1170
		stick.knobY, -- 1171
		knobR, -- 1172
		toColor(PALETTE.panelBgDeep, (stick.active and 215 or 155) * stickAlpha), -- 1173
		1.3, -- 1174
		toColor(stick.active and knobAccent or PALETTE.silkLine, 210 * stickAlpha), -- 1175
		22 -- 1176
	) -- 1176
	drawBlossomDot( -- 1178
		self.padInkDraw, -- 1178
		self.padArt, -- 1178
		"touch_stick_dot", -- 1178
		stick.knobX, -- 1178
		stick.knobY, -- 1178
		stick.active and 11 or 7, -- 1178
		knobAccent, -- 1178
		0.85 * stickAlpha, -- 1178
		4 -- 1178
	) -- 1178
	if stick.slowZone then -- 1178
		self.texts:put( -- 1180
			"xs", -- 1180
			"轻步", -- 1180
			stick.originX, -- 1180
			stick.originY + stick.radius + 14, -- 1180
			toColor(PALETTE.emerald), -- 1180
			0.5, -- 1180
			0.5, -- 1180
			"Center", -- 1180
			1, -- 1180
			0.9, -- 1180
			0.08 -- 1180
		) -- 1180
	end -- 1180
end -- 1123
function TouchControls.prototype.drawButtons(self, router, ctx, baseAlpha) -- 1184
	local bottleDrag = router:getBottleDragVisual() -- 1185
	local fireStick = router:getFireStickVisual() -- 1186
	local fontKind = ctx.viewport.isPortrait and "xs" or "sm" -- 1187
	local i = 0 -- 1189
	do -- 1189
		i = 0 -- 1190
		while i < #ctx.buttons do -- 1190
			do -- 1190
				local b = ctx.buttons[i + 1] -- 1191
				local bAlpha = baseAlpha * (b.dimmed and 0.42 or ((b.active or b.highlighted) and 1 or 0.84)) -- 1192
				if bottleDrag.active and b.id ~= "bottle" and b.shape ~= "pill" then -- 1192
					bAlpha = bAlpha * 0.25 -- 1194
				end -- 1194
				local col = accentPalette(b.accent) -- 1196
				local core = accentCore(b.accent) -- 1197
				local breathe = b.highlighted and 0.86 + 0.14 * math.sin(self.time * 4.2) or 1 -- 1198
				if b.shape == "pill" and b.rect ~= nil then -- 1198
					local r = b.rect -- 1201
					local fillCol = b.active and toColor(col, 110 * bAlpha) or toColor(PALETTE.inkWash, 175 * bAlpha) -- 1202
					self.padDraw:drawRoundedRect( -- 1205
						r, -- 1206
						6, -- 1207
						fillCol, -- 1208
						b.active and 1.4 or 1, -- 1209
						toColor((b.active or b.highlighted) and col or PALETTE.silkLine, 200 * bAlpha) -- 1210
					) -- 1210
					if b.id == "pause" and not ctx.viewport.isPortrait then -- 1210
						local icX = r.x + 22 -- 1213
						local icY = r.y + r.height * 0.5 -- 1214
						drawRingArc( -- 1215
							self.padInkDraw, -- 1215
							icX, -- 1215
							icY, -- 1215
							9, -- 1215
							0, -- 1215
							TWO_PI, -- 1215
							1, -- 1215
							toColor(PALETTE.silkLine, 175 * bAlpha), -- 1215
							16 -- 1215
						) -- 1215
						self.padInkDraw:drawSegment( -- 1216
							Vec2(icX - 2.6, icY - 3.6), -- 1216
							Vec2(icX - 2.6, icY + 3.6), -- 1216
							1.5, -- 1216
							toColor(PALETTE.textBright, 225 * bAlpha) -- 1216
						) -- 1216
						self.padInkDraw:drawSegment( -- 1217
							Vec2(icX + 2.6, icY - 3.6), -- 1217
							Vec2(icX + 2.6, icY + 3.6), -- 1217
							1.5, -- 1217
							toColor(PALETTE.textBright, 225 * bAlpha) -- 1217
						) -- 1217
						self.texts:put( -- 1218
							"xs", -- 1218
							b.label, -- 1218
							r.x + r.width * 0.5 + 10, -- 1218
							icY, -- 1218
							toColor(PALETTE.textBright), -- 1218
							0.5, -- 1218
							0.5, -- 1218
							"Center", -- 1218
							1, -- 1218
							0.94 * bAlpha, -- 1218
							0.08 -- 1218
						) -- 1218
					else -- 1218
						if b.toggle and b.active then -- 1218
							drawDiamond( -- 1221
								self.padInkDraw, -- 1221
								r.x + 11, -- 1221
								r.y + r.height * 0.5, -- 1221
								3.8, -- 1221
								3.8, -- 1221
								toColor(col, 235) -- 1221
							) -- 1221
						end -- 1221
						self.texts:put( -- 1223
							"xs", -- 1224
							b.label, -- 1225
							r.x + r.width * 0.5 + (b.toggle and b.active and 4 or 0), -- 1226
							r.y + r.height * 0.5, -- 1227
							toColor(b.active and core or PALETTE.textBright), -- 1228
							0.5, -- 1229
							0.5, -- 1230
							"Center", -- 1231
							0.6, -- 1232
							math.min(1, bAlpha + 0.08), -- 1233
							0.08 -- 1234
						) -- 1234
					end -- 1234
					goto __continue126 -- 1237
				end -- 1237
				if b.active or b.highlighted then -- 1237
					fillRadialGlow( -- 1241
						self.padGlow, -- 1242
						b.x, -- 1243
						b.y, -- 1244
						b.r * 1.38, -- 1245
						b.r * 1.38, -- 1246
						toColor(col, (b.active and 64 or 36) * bAlpha * breathe), -- 1247
						Color(col.r, col.g, col.b, 0), -- 1248
						12 -- 1249
					) -- 1249
				end -- 1249
				fillCirclePoly( -- 1253
					self.padDraw, -- 1254
					b.x, -- 1255
					b.y, -- 1256
					b.r, -- 1257
					toColor(b.active and PALETTE.inkWarm or PALETTE.inkWash, (b.active and 195 or 142) * bAlpha), -- 1258
					0, -- 1259
					nil, -- 1260
					24 -- 1261
				) -- 1261
				drawRingArc( -- 1263
					self.padInkDraw, -- 1264
					b.x, -- 1265
					b.y, -- 1266
					b.r, -- 1267
					0, -- 1268
					TWO_PI, -- 1269
					b.active and 2 or (b.highlighted and 1.5 or 1.05), -- 1270
					toColor((b.active or b.highlighted) and col or PALETTE.silkDim, (b.active and 235 or 185) * bAlpha), -- 1271
					24 -- 1272
				) -- 1272
				drawRingArc( -- 1274
					self.padInkDraw, -- 1275
					b.x, -- 1276
					b.y, -- 1277
					b.r - 4.2, -- 1278
					0, -- 1279
					TWO_PI, -- 1280
					0.7, -- 1281
					toColor(PALETTE.silkLine, (b.active and 110 or 52) * bAlpha), -- 1282
					20 -- 1283
				) -- 1283
				if b.progress > 0.02 then -- 1283
					drawRingArc( -- 1287
						self.padInkDraw, -- 1288
						b.x, -- 1289
						b.y, -- 1290
						b.r + 4, -- 1291
						HALF_PI, -- 1292
						-TWO_PI * math.min(1, b.progress), -- 1293
						2.6, -- 1294
						toColor(PALETTE.amberCore, 240), -- 1295
						28 -- 1296
					) -- 1296
				end -- 1296
				local hasSub = b.subLabel ~= nil and b.subLabel ~= "" -- 1300
				self.texts:put( -- 1301
					fontKind, -- 1302
					b.label, -- 1303
					b.x, -- 1304
					hasSub and b.y + 6 or b.y, -- 1305
					toColor(b.active and core or (b.dimmed and PALETTE.textDim or PALETTE.textBright)), -- 1306
					0.5, -- 1307
					0.5, -- 1308
					"Center", -- 1309
					0.6, -- 1310
					bAlpha, -- 1311
					0.08 -- 1312
				) -- 1312
				if hasSub and b.subLabel ~= nil then -- 1312
					self.texts:put( -- 1315
						"xs", -- 1316
						b.subLabel, -- 1317
						b.x, -- 1318
						b.y - (ctx.viewport.isPortrait and 11 or 14), -- 1319
						toColor(b.active and core or PALETTE.textDim), -- 1320
						0.5, -- 1321
						0.5, -- 1322
						"Center", -- 1323
						0.4, -- 1324
						bAlpha * 0.85, -- 1325
						0.06 -- 1326
					) -- 1326
				end -- 1326
				if b.id == "fire" and fireStick.active and fireStick.dragging then -- 1326
					self.padInkDraw:drawSegment( -- 1331
						Vec2(fireStick.originX, fireStick.originY), -- 1331
						Vec2(fireStick.knobX, fireStick.knobY), -- 1331
						1.4, -- 1331
						toColor(PALETTE.rouge, 190) -- 1331
					) -- 1331
					fillCirclePoly( -- 1332
						self.padDraw, -- 1332
						fireStick.knobX, -- 1332
						fireStick.knobY, -- 1332
						12, -- 1332
						toColor(PALETTE.rouge, 210), -- 1332
						1.2, -- 1332
						toColor(PALETTE.crimsonCore, 240), -- 1332
						16 -- 1332
					) -- 1332
				end -- 1332
			end -- 1332
			::__continue126:: -- 1332
			i = i + 1 -- 1190
		end -- 1190
	end -- 1190
end -- 1184
function TouchControls.prototype.drawPortraitStoryTalentCards(self, alpha) -- 1337
	local i = 0 -- 1338
	do -- 1338
		i = 0 -- 1339
		while i < #self.portraitTalentCards do -- 1339
			local card = self.portraitTalentCards[i + 1] -- 1340
			local meta = resolveTalentVisual(card.id) -- 1341
			local catalog = TALENT_CATALOG[card.id] -- 1342
			local r = card.rect -- 1343
			local cx = r.x + r.width * 0.5 -- 1344
			local cy = r.y + r.height * 0.5 -- 1345
			self.padDraw:drawRoundedRect( -- 1346
				r, -- 1347
				6, -- 1348
				toColor( -- 1349
					PALETTE.panelBgDeep, -- 1349
					math.floor(236 * alpha + 0.5) -- 1349
				), -- 1349
				1.3, -- 1350
				toColor( -- 1351
					meta.accent, -- 1351
					math.floor(220 * alpha + 0.5) -- 1351
				) -- 1351
			) -- 1351
			if card.tall then -- 1351
				local topY = r.y + r.height - 20 -- 1354
				drawTalentGlyph( -- 1355
					self.padInkDraw, -- 1355
					r.x + 17, -- 1355
					topY, -- 1355
					8.5, -- 1355
					card.id, -- 1355
					meta.accent, -- 1355
					math.min(1, alpha + 0.1), -- 1355
					meta.accentCore -- 1355
				) -- 1355
				self.texts:put( -- 1356
					"xs", -- 1357
					(meta.title .. "·") .. meta.category, -- 1358
					r.x + 30, -- 1359
					topY, -- 1360
					toColor(PALETTE.textBright), -- 1361
					0, -- 1362
					0.5, -- 1363
					"Left", -- 1364
					0.4, -- 1365
					math.min(1, alpha + 0.14), -- 1366
					0.06 -- 1367
				) -- 1367
				local desc = catalog and catalog.shortDesc or (talentNames[card.id] or "行军备策") -- 1369
				self.texts:put( -- 1370
					"xs", -- 1371
					desc, -- 1372
					cx, -- 1373
					cy + 2, -- 1374
					toColor(meta.accentCore), -- 1375
					0.5, -- 1376
					0.5, -- 1377
					"Center", -- 1378
					0.2, -- 1379
					math.min(1, alpha + 0.1), -- 1380
					0.05 -- 1381
				) -- 1381
				self.texts:put( -- 1383
					"xs", -- 1384
					"轻触落印", -- 1385
					cx, -- 1386
					r.y + 16, -- 1387
					toColor(PALETTE.amberCore), -- 1388
					0.5, -- 1389
					0.5, -- 1390
					"Center", -- 1391
					0.6, -- 1392
					math.min(1, alpha + 0.12), -- 1393
					0.06 -- 1394
				) -- 1394
			else -- 1394
				drawTalentGlyph( -- 1397
					self.padInkDraw, -- 1397
					r.x + 17, -- 1397
					cy, -- 1397
					8.5, -- 1397
					card.id, -- 1397
					meta.accent, -- 1397
					math.min(1, alpha + 0.1), -- 1397
					meta.accentCore -- 1397
				) -- 1397
				self.texts:put( -- 1398
					"xs", -- 1399
					meta.title .. " · 落印", -- 1400
					r.x + 31, -- 1401
					cy, -- 1402
					toColor(meta.accentCore), -- 1403
					0, -- 1404
					0.5, -- 1405
					"Left", -- 1406
					0.4, -- 1407
					math.min(1, alpha + 0.12), -- 1408
					0.08 -- 1409
				) -- 1409
			end -- 1409
			i = i + 1 -- 1339
		end -- 1339
	end -- 1339
end -- 1337
function TouchControls.prototype.drawPortraitReloadPad(self, alpha) -- 1415
	local pad = self.portraitReloadPadVis -- 1416
	if pad == nil then -- 1416
		return -- 1417
	end -- 1417
	self.padDraw:drawRoundedRect( -- 1418
		pad.rect, -- 1419
		10, -- 1420
		toColor( -- 1421
			PALETTE.inkWash, -- 1421
			math.floor(218 * alpha + 0.5) -- 1421
		), -- 1421
		1.2, -- 1422
		toColor( -- 1423
			PALETTE.amberDim, -- 1423
			math.floor(190 * alpha + 0.5) -- 1423
		) -- 1423
	) -- 1423
	local function nodePos(idx) -- 1425
		local col = idx % 3 -- 1426
		local row = math.floor(idx / 3) -- 1427
		return {x = pad.cx + (col - 1) * pad.step, y = pad.cy + (row - 1) * pad.step} -- 1428
	end -- 1425
	local i = 0 -- 1430
	do -- 1430
		i = 0 -- 1431
		while i < 3 do -- 1431
			local hA = nodePos(i * 3) -- 1432
			local hB = nodePos(i * 3 + 2) -- 1433
			self.padInkDraw:drawSegment( -- 1434
				Vec2(hA.x, hA.y), -- 1434
				Vec2(hB.x, hB.y), -- 1434
				0.9, -- 1434
				toColor(PALETTE.silkDim, 110 * alpha) -- 1434
			) -- 1434
			local vA = nodePos(i) -- 1435
			local vB = nodePos(6 + i) -- 1436
			self.padInkDraw:drawSegment( -- 1437
				Vec2(vA.x, vA.y), -- 1437
				Vec2(vB.x, vB.y), -- 1437
				0.9, -- 1437
				toColor(PALETTE.silkDim, 110 * alpha) -- 1437
			) -- 1437
			i = i + 1 -- 1431
		end -- 1431
	end -- 1431
	do -- 1431
		i = 0 -- 1439
		while i < #pad.path - 1 do -- 1439
			local a = nodePos(pad.path[i + 1]) -- 1440
			local b = nodePos(pad.path[i + 1 + 1]) -- 1441
			self.padInkDraw:drawSegment( -- 1442
				Vec2(a.x, a.y), -- 1442
				Vec2(b.x, b.y), -- 1442
				3.4, -- 1442
				toColor(PALETTE.amberCore, 235 * alpha) -- 1442
			) -- 1442
			i = i + 1 -- 1439
		end -- 1439
	end -- 1439
	do -- 1439
		i = 0 -- 1444
		while i < 9 do -- 1444
			local pt = nodePos(i) -- 1445
			local inPath = __TS__ArrayIndexOf(pad.path, i) >= 0 -- 1446
			local isStart = i == 0 -- 1447
			local isTarget = i == 8 -- 1448
			local isBell = i == 4 -- 1449
			local isLamp = i == 2 -- 1450
			local r = (isStart or isTarget or isBell or isLamp) and 16 or 11 -- 1451
			local col = isBell and PALETTE.rouge or (isLamp and PALETTE.amberCore or (isTarget and PALETTE.cyanCore or PALETTE.textBright)) -- 1452
			fillCirclePoly( -- 1453
				self.padDraw, -- 1454
				pt.x, -- 1455
				pt.y, -- 1456
				r, -- 1457
				toColor(inPath and col or PALETTE.panelBgDeep, (inPath and 215 or 180) * alpha), -- 1458
				1.4, -- 1459
				toColor(col, (inPath and 245 or 170) * alpha), -- 1460
				16 -- 1461
			) -- 1461
			local tag = isStart and "起" or (isTarget and "终" or (isBell and "铃" or (isLamp and "灯" or ""))) -- 1463
			if tag ~= "" then -- 1463
				self.texts:put( -- 1465
					"xs", -- 1465
					tag, -- 1465
					pt.x, -- 1465
					pt.y, -- 1465
					toColor(inPath and PALETTE.inkVoid or col), -- 1465
					0.5, -- 1465
					0.5, -- 1465
					"Center", -- 1465
					0.4, -- 1465
					0.96, -- 1465
					0.06 -- 1465
				) -- 1465
			end -- 1465
			i = i + 1 -- 1444
		end -- 1444
	end -- 1444
end -- 1415
function TouchControls.prototype.drawPortraitCraftCards(self, alpha) -- 1470
	local i = 0 -- 1471
	do -- 1471
		i = 0 -- 1472
		while i < #self.portraitCraftCards do -- 1472
			local c = self.portraitCraftCards[i + 1] -- 1473
			local r = c.rect -- 1474
			local cx = r.x + r.width * 0.5 -- 1475
			local accent = c.selected and PALETTE.amberCore or (c.canCraft and PALETTE.cyan or PALETTE.silkDim) -- 1476
			self.padDraw:drawRoundedRect( -- 1477
				r, -- 1478
				6, -- 1479
				toColor( -- 1480
					c.selected and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 1480
					math.floor((c.selected and 242 or 216) * alpha + 0.5) -- 1480
				), -- 1480
				c.selected and 1.8 or 1, -- 1481
				toColor( -- 1482
					accent, -- 1482
					math.floor((c.selected and 240 or 165) * alpha + 0.5) -- 1482
				) -- 1482
			) -- 1482
			self.texts:put( -- 1484
				"xs", -- 1484
				c.title, -- 1484
				cx, -- 1484
				r.y + r.height - 18, -- 1484
				toColor(PALETTE.textBright), -- 1484
				0.5, -- 1484
				0.5, -- 1484
				"Center", -- 1484
				0.8, -- 1484
				0.96, -- 1484
				0.06 -- 1484
			) -- 1484
			self.texts:put( -- 1485
				"xs", -- 1485
				c.sub, -- 1485
				cx, -- 1485
				r.y + r.height * 0.5, -- 1485
				toColor(PALETTE.amberCore), -- 1485
				0.5, -- 1485
				0.5, -- 1485
				"Center", -- 1485
				0.4, -- 1485
				0.9, -- 1485
				0.05 -- 1485
			) -- 1485
			local foot = c.equipped and "已佩" or (c.crafted and "已制" or c.cost) -- 1486
			self.texts:put( -- 1487
				"xs", -- 1487
				foot, -- 1487
				cx, -- 1487
				r.y + 18, -- 1487
				toColor((c.canCraft or c.crafted) and PALETTE.emerald or PALETTE.rouge), -- 1487
				0.5, -- 1487
				0.5, -- 1487
				"Center", -- 1487
				0.4, -- 1487
				0.92, -- 1487
				0.05 -- 1487
			) -- 1487
			i = i + 1 -- 1472
		end -- 1472
	end -- 1472
end -- 1470
function TouchControls.prototype.drawPortraitModalPills(self, alpha) -- 1491
	local i = 0 -- 1492
	do -- 1492
		i = 0 -- 1493
		while i < #self.portraitModalPills do -- 1493
			local pill = self.portraitModalPills[i + 1] -- 1494
			local col = accentPalette(pill.accent) -- 1495
			local core = accentCore(pill.accent) -- 1496
			self.padDraw:drawRoundedRect( -- 1497
				pill.rect, -- 1498
				6, -- 1499
				toColor( -- 1500
					pill.highlighted and col or PALETTE.inkWash, -- 1500
					math.floor((pill.highlighted and 168 or 206) * alpha + 0.5) -- 1500
				), -- 1500
				pill.highlighted and 1.4 or 1, -- 1501
				toColor( -- 1502
					pill.highlighted and core or PALETTE.silkLine, -- 1502
					math.floor(220 * alpha + 0.5) -- 1502
				) -- 1502
			) -- 1502
			self.texts:put( -- 1504
				"xs", -- 1505
				pill.label, -- 1506
				pill.rect.x + pill.rect.width * 0.5, -- 1507
				pill.rect.y + pill.rect.height * 0.5, -- 1508
				toColor(pill.highlighted and PALETTE.textBright or PALETTE.textMid), -- 1509
				0.5, -- 1510
				0.5, -- 1511
				"Center", -- 1512
				0.8, -- 1513
				0.96, -- 1514
				0.06 -- 1515
			) -- 1515
			i = i + 1 -- 1493
		end -- 1493
	end -- 1493
end -- 1491
function TouchControls.prototype.drawTacticalPill(self, alpha) -- 1520
	local pill = self.tacticalPill -- 1521
	if pill == nil then -- 1521
		return -- 1522
	end -- 1522
	local col = accentPalette(pill.accent) -- 1523
	local core = accentCore(pill.accent) -- 1524
	self.padDraw:drawRoundedRect( -- 1525
		pill.rect, -- 1526
		7, -- 1527
		toColor( -- 1528
			col, -- 1528
			math.floor(145 * alpha + 0.5) -- 1528
		), -- 1528
		1.3, -- 1529
		toColor( -- 1530
			core, -- 1530
			math.floor(230 * alpha + 0.5) -- 1530
		) -- 1530
	) -- 1530
	self.texts:put( -- 1532
		"xs", -- 1533
		pill.label, -- 1534
		pill.rect.x + pill.rect.width * 0.5, -- 1535
		pill.rect.y + pill.rect.height * 0.5, -- 1536
		toColor(PALETTE.textBright), -- 1537
		0.5, -- 1538
		0.5, -- 1539
		"Center", -- 1540
		0.8, -- 1541
		math.min(1, alpha + 0.14), -- 1542
		0.06 -- 1543
	) -- 1543
end -- 1520
return ____exports -- 1520
