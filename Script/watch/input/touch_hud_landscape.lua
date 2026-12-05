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
	local ____temp_10 = not isPlayMode or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or params.ledgerOpen == true -- 373
	if not ____temp_10 then -- 373
		local ____opt_8 = p.tutorialGuide -- 373
		____temp_10 = (____opt_8 and ____opt_8.completed) == true -- 373
	end -- 373
	local modal = ____temp_10 -- 373
	local cutsceneBlocking = isPlayMode and p ~= nil and isCutsceneBlockingPlay(p) -- 376
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 378
	local cart = p ~= nil and p.room.cart or nil -- 379
	local cartNearby = p ~= nil and cart ~= nil and not p.cartDocked and cart.bodyW > 0 and (p.gripping or p:cartHandleInReach()) -- 380
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and (p.room.key == "village" or p.room.key == "tutorial") and p.hasBottle and not p.passed -- 382
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 383
	local gateWait = isPlayMode and p ~= nil and p.phase == "gate-wait" -- 384
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not gateWait and not p.gripping and not cutsceneBlocking and not modal and p.escort.state ~= "calming" -- 385
	local buttons = {} -- 388
	local rectZones = {} -- 389
	local pGeom = isPortrait and pDel ~= nil and pDel:computeStickGeom( -- 391
		vp, -- 392
		ovW, -- 392
		safeL, -- 392
		safeB, -- 392
		sc -- 392
	) or nil -- 392
	local stickMaxR = pGeom ~= nil and pGeom.stickMaxR or STICK_BASE_R_LANDSCAPE * sc -- 394
	local landStickX = leftMatteOv > 24 and math.max( -- 396
		safeL + 92 * sc, -- 397
		math.min(safeL + 126 * sc, leftMatteOv * 0.55 + 48 * sc) -- 397
	) or safeL + 126 * sc -- 397
	local landStickY = botMatteOv > 2 and math.max(safeB + 112 * sc, stageBotOv + 66 * sc) or safeB + 126 * sc -- 399
	local stickDefaultX = pGeom ~= nil and pGeom.stickDefaultX or landStickX -- 402
	local stickDefaultY = pGeom ~= nil and pGeom.stickDefaultY or landStickY -- 403
	local stickZoneMaxX = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxX or ovW * 0.46) -- 404
	local stickZoneMaxY = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxY or ovH - 110) -- 405
	local bottleCancelCenter = {x = ovW - safeR - 106 * sc, y = safeB + 124 * sc, r = 44 * sc} -- 407
	local fireCancelCenter = isPortrait and ({ -- 408
		x = ovW * 0.5, -- 409
		y = math.max(safeB + 40 * sc, deckHOv - 38 * sc), -- 409
		r = 34 * sc -- 409
	}) or ({x = ovW - safeR - 278 * sc, y = safeB + 236 * sc, r = 38 * sc}) -- 409
	if overlayActive then -- 409
		if isPortrait and pDel ~= nil then -- 409
			pDel:pushTopButtons( -- 415
				buttons, -- 416
				vp, -- 416
				ovW, -- 416
				ovH, -- 416
				safeR, -- 416
				gameplayActive, -- 416
				p, -- 416
				params.isMuted, -- 417
				params.isFullscreen, -- 417
				params.canToggleFullscreen -- 417
			) -- 417
		elseif isPlayMode and not modal then -- 417
			local px = rightMatteOv - safeR >= 100 and math.max(stageRightOv + 4, ovW - safeR - 102) or ovW - safeR - 112 -- 420
			local py = ovH - safeT - 66 -- 423
			if topMatteOv >= 64 then -- 423
				py = math.max( -- 426
					stageTopOv + 8, -- 426
					math.min( -- 426
						ovH - safeT - 48, -- 426
						stageTopOv + math.max(10, (topMatteOv - 42) * 0.35) -- 426
					) -- 426
				) -- 426
			elseif topMatteOv > 2 then -- 426
				py = stageTopOv - math.max(0, safeT - topMatteOv) - 58 -- 429
			end -- 429
			buttons[#buttons + 1] = { -- 431
				id = "pause", -- 432
				x = px + 46, -- 433
				y = py + 21, -- 434
				r = 28, -- 435
				shape = "pill", -- 436
				rect = Rect(px, py, 94, 42), -- 437
				label = "暂歇", -- 438
				accent = "silk", -- 439
				active = false, -- 440
				highlighted = false, -- 441
				progress = 0, -- 442
				dimmed = false -- 443
			} -- 443
			if params.showWebTopPills then -- 443
				local mw = 58 -- 446
				local mx = px - mw - 10 -- 447
				buttons[#buttons + 1] = { -- 448
					id = "mute", -- 449
					x = mx + mw * 0.5, -- 450
					y = py + 21, -- 451
					r = 22, -- 452
					shape = "pill", -- 453
					rect = Rect(mx, py + 4, mw, 34), -- 454
					label = params.isMuted and "静音" or "有声", -- 455
					accent = params.isMuted and "rouge" or "cyan", -- 456
					active = params.isMuted, -- 457
					highlighted = false, -- 458
					progress = 0, -- 459
					dimmed = false -- 460
				} -- 460
				if params.canToggleFullscreen then -- 460
					local fw = 58 -- 463
					local fx = mx - fw - 8 -- 464
					buttons[#buttons + 1] = { -- 465
						id = "fullscreen", -- 466
						x = fx + fw * 0.5, -- 467
						y = py + 21, -- 468
						r = 22, -- 469
						shape = "pill", -- 470
						rect = Rect(fx, py + 4, fw, 34), -- 471
						label = params.isFullscreen and "窗口" or "全屏", -- 472
						accent = "silk", -- 473
						active = params.isFullscreen, -- 474
						highlighted = false, -- 475
						progress = 0, -- 476
						dimmed = false -- 477
					} -- 477
				end -- 477
			end -- 477
		end -- 477
	end -- 477
	if isPortrait and pDel ~= nil and overlayActive and params.screen ~= "splash" and (not gameplayActive or isPlayMode and p ~= nil and p.paused) then -- 477
		pDel:pushMenuNavButtons( -- 487
			buttons, -- 487
			vp, -- 487
			ovW, -- 487
			safeL, -- 487
			safeR, -- 487
			safeB -- 487
		) -- 487
	end -- 487
	local prompt -- 491
	local portraitReloadPad -- 492
	if isPlayMode and p ~= nil and not p.paused and not cutsceneBlocking then -- 492
		local function addZone(id, b) -- 494
			rectZones[#rectZones + 1] = { -- 495
				id = id, -- 495
				rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 495
			} -- 495
		end -- 494
		if p.reloadOpen and isPortrait and overlayActive and deckHOv >= 168 then -- 494
			local wheel = params.reloadWheelLayout or ({panelCenterX = 940, panelCenterY = 374, cellStep = 66}) -- 502
			local padX = math.max(14, safeL + 12) -- 503
			local btnY = safeB + 32 -- 504
			local btnH = 38 -- 505
			local gridBot = btnY + btnH + 22 -- 506
			local gridTop = deckHOv - 20 -- 507
			local availH = math.max(108, gridTop - gridBot) -- 508
			local step = math.max( -- 509
				46, -- 509
				math.min( -- 509
					72, -- 509
					math.min((ovW - padX * 2 - 44) * 0.44, availH * 0.42) -- 509
				) -- 509
			) -- 509
			local cx = ovW * 0.5 -- 510
			local cy = gridBot + availH * 0.5 -- 511
			local padHalf = step + 34 -- 512
			local padRect = Rect(cx - padHalf, cy - padHalf, padHalf * 2, padHalf * 2) -- 513
			portraitReloadPad = { -- 514
				cx = cx, -- 515
				cy = cy, -- 516
				step = step, -- 517
				wheelCx = wheel.panelCenterX, -- 518
				wheelCy = wheel.panelCenterY, -- 519
				wheelStep = wheel.cellStep, -- 520
				rect = padRect -- 521
			} -- 521
			self.portraitReloadPadVis = { -- 523
				cx = cx, -- 523
				cy = cy, -- 523
				step = step, -- 523
				rect = padRect, -- 523
				path = __TS__ArraySlice(p.reloadPath) -- 523
			} -- 523
			local hasAmmo = p:canUseAmmoPack() -- 525
			local gap = 8 -- 526
			local availW = ovW - padX * 2 -- 527
			local count = hasAmmo and 3 or 2 -- 528
			local bw = (availW - gap * (count - 1)) / count -- 529
			local rReset = Rect(padX, btnY, bw, btnH) -- 530
			local rCancel = Rect(padX + bw + gap, btnY, bw, btnH) -- 531
			rectZones[#rectZones + 1] = {id = "reload:reset", rect = rReset} -- 532
			rectZones[#rectZones + 1] = {id = "reload:cancel", rect = rCancel} -- 533
			local ____self_portraitModalPills_11 = self.portraitModalPills -- 533
			____self_portraitModalPills_11[#____self_portraitModalPills_11 + 1] = { -- 534
				id = "reload:reset", -- 534
				rect = rReset, -- 534
				label = "重画", -- 534
				accent = "rouge", -- 534
				highlighted = #p.reloadPath > 1 -- 534
			} -- 534
			local ____self_portraitModalPills_12 = self.portraitModalPills -- 534
			____self_portraitModalPills_12[#____self_portraitModalPills_12 + 1] = { -- 535
				id = "reload:cancel", -- 535
				rect = rCancel, -- 535
				label = "收起盘面", -- 535
				accent = "silk", -- 535
				highlighted = false -- 535
			} -- 535
			if hasAmmo then -- 535
				local rAmmo = Rect(padX + (bw + gap) * 2, btnY, bw, btnH) -- 537
				rectZones[#rectZones + 1] = {id = "reload:ammo", rect = rAmmo} -- 538
				local ____self_portraitModalPills_13 = self.portraitModalPills -- 538
				____self_portraitModalPills_13[#____self_portraitModalPills_13 + 1] = { -- 539
					id = "reload:ammo", -- 539
					rect = rAmmo, -- 539
					label = "弹包 ×" .. tostring(p.run.inventory.ammo), -- 539
					accent = "amber", -- 539
					highlighted = true -- 539
				} -- 539
			end -- 539
		end -- 539
		if p.craftBench.active and isPortrait and overlayActive and deckHOv >= 168 then -- 539
			local padX = math.max(12, safeL + 10) -- 545
			local gap = 8 -- 546
			local availW = ovW - padX * 2 -- 547
			local btnY = safeB + 32 -- 548
			local btnH = 40 -- 549
			local selIdx = params.craftSelectedIdx or 0 -- 550
			local count = #CRAFT_RECIPES -- 551
			if count > 0 then -- 551
				local cardW = (availW - gap * (count - 1)) / count -- 553
				local cardY = btnY + btnH + 12 -- 554
				local cardH = math.max( -- 555
					76, -- 555
					math.min(138, deckHOv - cardY - 12) -- 555
				) -- 555
				local inv = p.run.inventory -- 556
				local ci = 0 -- 557
				do -- 557
					ci = 0 -- 558
					while ci < count do -- 558
						local rec = CRAFT_RECIPES[ci + 1] -- 559
						local r = Rect(padX + ci * (cardW + gap), cardY, cardW, cardH) -- 560
						rectZones[#rectZones + 1] = { -- 561
							id = "craft:card:" .. tostring(ci), -- 561
							rect = r -- 561
						} -- 561
						local crafted = p.run.story.craftedWeapon == rec.id -- 562
						local equipped = p.equippedWeapon == rec.id -- 563
						local miss = missingMaterials(inv, rec) -- 564
						local canCraft = not crafted and p.run.story.craftedWeapon == "" and #miss == 0 -- 565
						local costParts = {} -- 566
						if (rec.cost.wood or 0) > 0 then -- 566
							costParts[#costParts + 1] = (("木 " .. tostring(inv.wood)) .. "/") .. tostring(rec.cost.wood or 0) -- 567
						end -- 567
						if (rec.cost.bell or 0) > 0 then -- 567
							costParts[#costParts + 1] = (("铃 " .. tostring(inv.bell)) .. "/") .. tostring(rec.cost.bell or 0) -- 568
						end -- 568
						local ____self_portraitCraftCards_14 = self.portraitCraftCards -- 568
						____self_portraitCraftCards_14[#____self_portraitCraftCards_14 + 1] = { -- 569
							idx = ci, -- 570
							rect = r, -- 571
							title = rec.name, -- 572
							sub = rec.enhancedEffect == "light" and "增强 · 灯纹穿透" or "增强 · 铃纹回声", -- 573
							cost = table.concat(costParts, "  "), -- 574
							selected = ci == selIdx, -- 575
							canCraft = canCraft, -- 576
							crafted = crafted, -- 577
							equipped = equipped -- 578
						} -- 578
						ci = ci + 1 -- 558
					end -- 558
				end -- 558
				local selRec = CRAFT_RECIPES[math.max( -- 581
					0, -- 581
					math.min(count - 1, selIdx) -- 581
				) + 1] -- 581
				local selCrafted = p.run.story.craftedWeapon == selRec.id -- 582
				local selEquipped = p.equippedWeapon == selRec.id -- 583
				local selCanCraft = not selCrafted and p.run.story.craftedWeapon == "" and #missingMaterials(inv, selRec) == 0 -- 584
				local confirmW = availW * 0.62 -- 585
				local closeW = availW - confirmW - gap -- 586
				local rConf = Rect(padX, btnY, confirmW, btnH) -- 587
				local rClose = Rect(padX + confirmW + gap, btnY, closeW, btnH) -- 588
				rectZones[#rectZones + 1] = {id = "craft:confirm", rect = rConf} -- 589
				rectZones[#rectZones + 1] = {id = "craft:close", rect = rClose} -- 590
				local confLabel = selEquipped and "已佩此铳" or (selCrafted and "改佩 · " .. selRec.name or (selCanCraft and "确认打造 · " .. selRec.name or "材料不足")) -- 591
				local ____self_portraitModalPills_15 = self.portraitModalPills -- 591
				____self_portraitModalPills_15[#____self_portraitModalPills_15 + 1] = { -- 594
					id = "craft:confirm", -- 595
					rect = rConf, -- 596
					label = confLabel, -- 597
					accent = (selCanCraft or selCrafted and not selEquipped) and "amber" or "silk", -- 598
					highlighted = selCanCraft or selCrafted and not selEquipped -- 599
				} -- 599
				local ____self_portraitModalPills_16 = self.portraitModalPills -- 599
				____self_portraitModalPills_16[#____self_portraitModalPills_16 + 1] = { -- 601
					id = "craft:close", -- 602
					rect = rClose, -- 603
					label = "收起工台", -- 604
					accent = "silk", -- 605
					highlighted = false -- 606
				} -- 606
			end -- 606
		end -- 606
		if not p.reloadOpen and not p.craftBench.active then -- 606
			if not p.escortFailed and not params.ledgerOpen and params.ledgerBox and params.ledgerBox.width > 0 then -- 606
				addZone("ledger:toggle", params.ledgerBox) -- 614
			end -- 614
			if not p.escortFailed and not params.ledgerOpen and #p:getStoryTalentOffers() > 0 and params.talentToggleBox and params.talentToggleBox.width > 0 then -- 614
				addZone("talent:toggle", params.talentToggleBox) -- 618
			end -- 618
			if params.escortDeathBoxes then -- 618
				addZone("escort:retry", params.escortDeathBoxes.retry) -- 621
				addZone("escort:title", params.escortDeathBoxes.title) -- 622
			end -- 622
			do -- 622
				local i = 0 -- 624
				while i < #params.storyTalentBoxes do -- 624
					addZone( -- 625
						"talent:" .. tostring(i), -- 625
						params.storyTalentBoxes[i + 1] -- 625
					) -- 625
					i = i + 1 -- 624
				end -- 624
			end -- 624
			if isPortrait and overlayActive and deckHOv >= 160 then -- 624
				local padX = math.max(12, safeL + 10) -- 628
				local gap = 8 -- 629
				local availW = ovW - padX * 2 -- 630
				if params.ledgerOpen then -- 630
					local bw = math.min(240, availW) -- 632
					local bh = 44 -- 633
					local rClose = Rect( -- 634
						(ovW - bw) * 0.5, -- 634
						safeB + math.max(54, deckHOv * 0.42 - bh * 0.5), -- 634
						bw, -- 634
						bh -- 634
					) -- 634
					rectZones[#rectZones + 1] = {id = "ledger:close", rect = rClose} -- 635
					local ____self_portraitModalPills_17 = self.portraitModalPills -- 635
					____self_portraitModalPills_17[#____self_portraitModalPills_17 + 1] = { -- 636
						id = "ledger:close", -- 636
						rect = rClose, -- 636
						label = "合卷返回", -- 636
						accent = "rouge", -- 636
						highlighted = true -- 636
					} -- 636
				elseif p.escortFailed then -- 636
					local bw = (availW - gap) * 0.5 -- 638
					local bh = 46 -- 639
					local by = safeB + math.max(54, deckHOv * 0.42 - bh * 0.5) -- 640
					local rRetry = Rect(padX, by, bw, bh) -- 641
					local rTitle = Rect(padX + bw + gap, by, bw, bh) -- 642
					rectZones[#rectZones + 1] = {id = "escort:retry", rect = rRetry} -- 643
					rectZones[#rectZones + 1] = {id = "escort:title", rect = rTitle} -- 644
					local ____self_portraitModalPills_18 = self.portraitModalPills -- 644
					____self_portraitModalPills_18[#____self_portraitModalPills_18 + 1] = { -- 645
						id = "escort:retry", -- 645
						rect = rRetry, -- 645
						label = "重整再赴", -- 645
						accent = "amber", -- 645
						highlighted = true -- 645
					} -- 645
					local ____self_portraitModalPills_19 = self.portraitModalPills -- 645
					____self_portraitModalPills_19[#____self_portraitModalPills_19 + 1] = { -- 646
						id = "escort:title", -- 646
						rect = rTitle, -- 646
						label = "返回标题", -- 646
						accent = "silk", -- 646
						highlighted = false -- 646
					} -- 646
				elseif deckHOv >= 180 then -- 646
					local offers = p:getStoryTalentOffers() -- 648
					local count = math.min(#offers, #params.storyTalentBoxes) -- 649
					if count > 0 then -- 649
						local tall = p.talentModalActive -- 651
						local cardW = (availW - gap * (count - 1)) / count -- 652
						local togH = tall and 36 or 0 -- 653
						local cardH = tall and math.max( -- 654
							92, -- 654
							math.min(148, deckHOv - safeB - togH - 54) -- 654
						) or 48 -- 654
						local cardY = deckHOv - cardH - 10 -- 655
						do -- 655
							local ti = 0 -- 656
							while ti < count do -- 656
								local r = Rect(padX + ti * (cardW + gap), cardY, cardW, cardH) -- 657
								rectZones[#rectZones + 1] = { -- 658
									id = "talent:" .. tostring(ti), -- 658
									rect = r -- 658
								} -- 658
								local ____self_portraitTalentCards_20 = self.portraitTalentCards -- 658
								____self_portraitTalentCards_20[#____self_portraitTalentCards_20 + 1] = {slot = ti, id = offers[ti + 1], rect = r, tall = tall} -- 659
								ti = ti + 1 -- 656
							end -- 656
						end -- 656
						if tall then -- 656
							local tw = math.min(168, availW * 0.54) -- 662
							local rTog = Rect( -- 663
								(ovW - tw) * 0.5, -- 663
								math.max(safeB + 30, cardY - togH - 10), -- 663
								tw, -- 663
								togH -- 663
							) -- 663
							rectZones[#rectZones + 1] = {id = "talent:toggle", rect = rTog} -- 664
							local ____self_portraitModalPills_21 = self.portraitModalPills -- 664
							____self_portraitModalPills_21[#____self_portraitModalPills_21 + 1] = { -- 665
								id = "talent:toggle", -- 665
								rect = rTog, -- 665
								label = "收束看地形", -- 665
								accent = "silk", -- 665
								highlighted = false -- 665
							} -- 665
						end -- 665
					end -- 665
				end -- 665
			end -- 665
		end -- 665
	end -- 665
	if isPlayMode and p ~= nil and not modal and not cutsceneBlocking then -- 665
		prompt = deriveWorldPrompt(p) -- 673
		if prompt ~= nil and (string.find(prompt.keyTag, "E", nil, true) or 0) - 1 >= 0 and params.cam ~= nil and params.assistHintsEnabled then -- 673
			local keyW = math.max( -- 676
				24, -- 676
				visualTextWidth(prompt.keyTag, 15) + 16 -- 676
			) -- 676
			local labelW = visualTextWidth(prompt.label, 15) -- 677
			local pillW = keyW + labelW + 24 -- 678
			local padX = math.max(115, pillW * 0.5 + 24) -- 679
			local point = params.cam:worldToScreen(prompt.x, prompt.y) -- 680
			local sxUi = math.max( -- 681
				padX + vp.safeUi.left, -- 681
				math.min(vp.uiW - padX - vp.safeUi.right, point.x / vp.uiScale) -- 681
			) -- 681
			local syUi = math.max( -- 682
				96 + vp.safeUi.bottom, -- 682
				math.min(vp.uiH - 110 - vp.safeUi.top, point.y / vp.uiScale) -- 682
			) -- 682
			local vx = vp.stageX + (sxUi - pillW * 0.5 - 12) * vp.uiScale -- 683
			local vy = vp.stageY + (syUi - 22) * vp.uiScale -- 684
			rectZones[#rectZones + 1] = { -- 685
				id = "worldPrompt", -- 686
				rect = Rect(vx / overlayScale, vy / overlayScale, (pillW + 24) * vp.uiScale / overlayScale, 44 * vp.uiScale / overlayScale) -- 687
			} -- 687
		end -- 687
	end -- 687
	if isPlayMode and p ~= nil and not p.paused and not modal and params.modeLocked == true and not overlayActive and params.hudPauseBox ~= nil and params.hudPauseBox.width > 0 then -- 687
		local b = params.hudPauseBox -- 699
		rectZones[#rectZones + 1] = { -- 700
			id = "emergencyPause", -- 701
			rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 702
		} -- 702
	end -- 702
	if isPlayMode and p ~= nil and not p.paused and overlayActive and not isPortrait and p.room.key == "tower" and p.phase == "tower-end" and p:towerEndReady() then -- 702
		local cx = ovW * 0.5 -- 713
		local cy = botMatteOv - safeB >= 56 and safeB + (botMatteOv - safeB) * 0.5 or (botMatteOv > 2 and math.max(safeB + 46, stageBotOv + 46) or safeB + 46) -- 714
		buttons[#buttons + 1] = { -- 717
			id = "nav_confirm", -- 718
			x = cx, -- 719
			y = cy, -- 720
			r = 26, -- 721
			shape = "pill", -- 722
			rect = Rect(cx - 88, cy - 22, 176, 44), -- 723
			label = "继续 · 归程", -- 724
			accent = "amber", -- 725
			active = false, -- 726
			highlighted = true, -- 727
			progress = 0, -- 728
			dimmed = false -- 729
		} -- 729
	end -- 729
	if overlayActive and gameplayActive and p ~= nil and not modal and not cutsceneBlocking then -- 729
		local interactMeta = deriveInteractActionMeta( -- 735
			p, -- 735
			prompt or deriveWorldPrompt(p), -- 735
			cartNearby, -- 735
			router.cartGripLatched -- 735
		) -- 735
		local nearLedge = isNearLowLedgeForButton(p) -- 736
		if isPortrait and pDel ~= nil and pGeom ~= nil then -- 736
			bottleCancelCenter = pDel:pushActionButtons( -- 739
				buttons, -- 740
				vp, -- 740
				ovW, -- 740
				safeR, -- 740
				safeB, -- 740
				pGeom, -- 740
				sc, -- 740
				p, -- 741
				isPlayMode, -- 741
				canBottleAim, -- 741
				nearLedge, -- 741
				interactMeta, -- 741
				router -- 741
			) -- 741
			if not p.childMode and not peacefulRoom and not gateWait then -- 741
				local tac = p:getTacticalItemAction() -- 744
				if tac ~= nil then -- 744
					local u = pGeom.unitPortrait * sc -- 746
					local pw = math.floor(76 * u + 0.5) -- 747
					local ph = math.floor(32 * u + 0.5) -- 748
					local rightX = ovW - safeR - math.floor(64 * u + 0.5) -- 749
					local bottomY = math.max( -- 750
						safeB + math.floor(68 * u + 0.5), -- 750
						deckHOv * 0.36 -- 750
					) -- 750
					local tx = rightX - math.floor(166 * u + 0.5) -- 751
					local ty = bottomY + math.floor(56 * u + 0.5) -- 752
					local tr = Rect(tx - pw * 0.5, ty - ph * 0.5, pw, ph) -- 753
					rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr} -- 754
					self.tacticalPill = { -- 755
						rect = tr, -- 756
						label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""), -- 757
						accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber" -- 758
					} -- 758
				end -- 758
			end -- 758
		else -- 758
			local rightX = rightMatteOv > 24 and math.min( -- 763
				ovW - safeR - 72 * sc, -- 764
				math.max(ovW - safeR - 92 * sc, stageRightOv + rightMatteOv * 0.35) -- 764
			) or ovW - safeR - 92 * sc -- 764
			local bottomY = botMatteOv > 2 and math.max(safeB + 96 * sc, stageBotOv + 56 * sc) or safeB + 110 * sc -- 766
			bottleCancelCenter = {x = rightX - 186 * sc, y = bottomY + 126 * sc, r = 42 * sc} -- 769
			fireCancelCenter = {x = rightX - 196 * sc, y = bottomY + 136 * sc, r = 38 * sc} -- 770
			local fireVis = router:getFireStickVisual() -- 771
			local inLowCeiling = isInLowArch(p) -- 772
			if gateWait then -- 772
				local gateBtnY = botMatteOv - safeB >= 112 * sc and safeB + (botMatteOv - safeB) * 0.5 or (botMatteOv > 2 and math.max(safeB + 82 * sc, stageBotOv + 72 * sc) or safeB + 82 * sc) -- 775
				local ____temp_23 = ovW * 0.5 -- 780
				local ____temp_24 = 50 * sc -- 782
				local ____interactMeta_label_25 = interactMeta.label -- 783
				local ____temp_22 -- 784
				if interactMeta.subLabel ~= "" then -- 784
					____temp_22 = interactMeta.subLabel -- 784
				else -- 784
					____temp_22 = "按住不放" -- 784
				end -- 784
				buttons[#buttons + 1] = { -- 778
					id = "interact", -- 779
					x = ____temp_23, -- 780
					y = gateBtnY, -- 781
					r = ____temp_24, -- 782
					label = ____interactMeta_label_25, -- 783
					subLabel = ____temp_22, -- 784
					accent = "amber", -- 785
					active = router:isButtonHeld("interact"), -- 786
					highlighted = true, -- 787
					progress = interactMeta.progress, -- 788
					dimmed = false -- 789
				} -- 789
			elseif not p.childMode then -- 789
				if not peacefulRoom then -- 789
					buttons[#buttons + 1] = { -- 793
						id = "fire", -- 794
						x = rightX, -- 795
						y = bottomY + 12 * sc, -- 796
						r = 44 * sc, -- 797
						label = fireVis.dragging and (fireVis.cancelHover and "松手取消" or "松手射") or "开火", -- 798
						subLabel = fireVis.dragging and "" or "拖瞄", -- 799
						accent = "rouge", -- 800
						active = router:isButtonHeld("fire"), -- 801
						highlighted = p.reloadPendingEffect ~= "", -- 802
						progress = 0, -- 803
						dimmed = p.gripping -- 804
					} -- 804
				end -- 804
				if not peacefulRoom or p.phase ~= "tower-end" then -- 804
					buttons[#buttons + 1] = { -- 808
						id = "jump", -- 809
						x = peacefulRoom and rightX or rightX - 118 * sc, -- 810
						y = peacefulRoom and bottomY + 10 * sc or bottomY - 12 * sc, -- 811
						r = 33 * sc, -- 812
						label = nearLedge and "翻越" or (peacefulRoom and "跳跃" or "翻滚"), -- 813
						accent = "cyan", -- 814
						active = router:isButtonHeld("jump"), -- 815
						highlighted = nearLedge, -- 816
						progress = 0, -- 817
						dimmed = p.gripping -- 818
					} -- 818
				end -- 818
				if not peacefulRoom then -- 818
					buttons[#buttons + 1] = { -- 822
						id = "cover", -- 823
						x = rightX - 122 * sc, -- 824
						y = bottomY + 92 * sc, -- 825
						r = 31 * sc, -- 826
						label = router.coverToggled and "离掩" or "掩体", -- 827
						accent = "cyan", -- 828
						active = router.coverToggled, -- 829
						highlighted = p.coverNear and not router.coverToggled, -- 830
						progress = 0, -- 831
						dimmed = not p.coverNear and not router.coverToggled -- 832
					} -- 832
				end -- 832
				buttons[#buttons + 1] = { -- 835
					id = "interact", -- 836
					x = rightX - 8 * sc, -- 837
					y = bottomY + 126 * sc, -- 838
					r = 36 * sc, -- 839
					label = interactMeta.label, -- 840
					subLabel = interactMeta.subLabel, -- 841
					accent = interactMeta.urgent and "rouge" or "amber", -- 842
					active = router:isButtonHeld("interact"), -- 843
					highlighted = interactMeta.available, -- 844
					progress = interactMeta.progress, -- 845
					dimmed = not interactMeta.available -- 846
				} -- 846
				local ____temp_28 = isPlayMode and not peacefulRoom -- 848
				if ____temp_28 then -- 848
					local ____opt_26 = p.room.campaign -- 848
					____temp_28 = (____opt_26 and ____opt_26.reloadPuzzle) == true -- 848
				end -- 848
				if ____temp_28 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 848
					buttons[#buttons + 1] = { -- 850
						id = "flare", -- 851
						x = rightX - 208 * sc, -- 852
						y = bottomY + 10 * sc, -- 853
						r = 28 * sc, -- 854
						label = "换弹", -- 855
						accent = "amber", -- 856
						active = false, -- 857
						highlighted = false, -- 858
						progress = 0, -- 859
						dimmed = p.gripping -- 860
					} -- 860
				end -- 860
				if isPlayMode and p.archive.artifactOwned then -- 860
					local eq = p.equippedWeapon == "time_shuttler" -- 864
					local aw = 68 * sc -- 865
					local ah = 34 * sc -- 866
					local ax = rightX - 206 * sc -- 867
					local ay = bottomY + 92 * sc -- 868
					buttons[#buttons + 1] = { -- 869
						id = "artifact", -- 870
						x = ax, -- 871
						y = ay, -- 872
						r = 24 * sc, -- 873
						shape = "pill", -- 874
						rect = Rect(ax - aw * 0.5, ay - ah * 0.5, aw, ah), -- 875
						label = eq and "收器" or "穿梭", -- 876
						accent = "amber", -- 877
						active = eq, -- 878
						highlighted = eq, -- 879
						progress = 0, -- 880
						dimmed = false -- 881
					} -- 881
				end -- 881
				if isPlayMode and not peacefulRoom then -- 881
					local tac = p:getTacticalItemAction() -- 886
					if tac ~= nil then -- 886
						local tw = 86 * sc -- 888
						local th = 36 * sc -- 889
						local tx = rightX - 206 * sc -- 890
						local ty = bottomY + 138 * sc -- 891
						local tr = Rect(tx - tw * 0.5, ty - th * 0.5, tw, th) -- 892
						rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr} -- 893
						self.tacticalPill = { -- 894
							rect = tr, -- 895
							label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""), -- 896
							accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber" -- 897
						} -- 897
					end -- 897
				end -- 897
			else -- 897
				buttons[#buttons + 1] = { -- 902
					id = "jump", -- 903
					x = rightX, -- 904
					y = bottomY + 12 * sc, -- 905
					r = 38 * sc, -- 906
					label = "跳跃", -- 907
					accent = "amber", -- 908
					active = router:isButtonHeld("jump"), -- 909
					highlighted = false, -- 910
					progress = 0, -- 911
					dimmed = p.gripping or inLowCeiling -- 912
				} -- 912
				buttons[#buttons + 1] = { -- 914
					id = "crouch", -- 915
					x = rightX - 110 * sc, -- 916
					y = bottomY - 8 * sc, -- 917
					r = 34 * sc, -- 918
					label = router.crouchToggled and "起身" or "蹲伏", -- 919
					accent = "emerald", -- 920
					active = router.crouchToggled or p.player.crouch, -- 921
					highlighted = p.scavChase and not p.player.crouch or router.crouchToggled and not inLowCeiling, -- 922
					progress = 0, -- 923
					dimmed = false -- 924
				} -- 924
				buttons[#buttons + 1] = { -- 926
					id = "cover", -- 927
					x = rightX - 202 * sc, -- 928
					y = bottomY - 14 * sc, -- 929
					r = 29 * sc, -- 930
					label = router.slowToggled and "常步" or "轻步", -- 931
					accent = "silk", -- 932
					active = router.slowToggled, -- 933
					highlighted = false, -- 934
					progress = 0, -- 935
					dimmed = false -- 936
				} -- 936
				buttons[#buttons + 1] = { -- 938
					id = "interact", -- 939
					x = rightX - 10 * sc, -- 940
					y = bottomY + 118 * sc, -- 941
					r = 36 * sc, -- 942
					label = interactMeta.label, -- 943
					subLabel = interactMeta.subLabel, -- 944
					accent = interactMeta.urgent and "rouge" or "amber", -- 945
					active = router:isButtonHeld("interact"), -- 946
					highlighted = interactMeta.available, -- 947
					progress = interactMeta.progress, -- 948
					dimmed = not interactMeta.available -- 949
				} -- 949
				if canBottleAim then -- 949
					buttons[#buttons + 1] = { -- 952
						id = "bottle", -- 953
						x = rightX - 116 * sc, -- 954
						y = bottomY + 98 * sc, -- 955
						r = 38 * sc, -- 956
						label = "投瓶", -- 957
						subLabel = "拖瞄", -- 958
						accent = "amber", -- 959
						active = router:isButtonHeld("bottle"), -- 960
						highlighted = true, -- 961
						progress = math.min(1, p.aimHold / 0.12), -- 962
						dimmed = false -- 963
					} -- 963
				end -- 963
			end -- 963
		end -- 963
	end -- 963
	local enemyTargets -- 971
	if params.enemyTargets ~= nil then -- 971
		enemyTargets = params.enemyTargets -- 973
	elseif canShoot and router.settings.aimAssist and p ~= nil then -- 973
		enemyTargets = collectAimTargets(p, params.cam, vp.stageW, vp.stageH) -- 975
	else -- 975
		enemyTargets = {} -- 977
	end -- 977
	local muzzle = p ~= nil and projectMuzzle(p, params.cam) or nil -- 980
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 981
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 982
	local ctx = { -- 984
		viewport = vp, -- 985
		overlayScale = overlayScale, -- 986
		overlayActive = overlayActive, -- 987
		activeInputMode = params.activeInputMode or "touch", -- 988
		modeLocked = params.modeLocked == true, -- 989
		inMenuScreen = params.inMenuScreen == true, -- 990
		allowAutoGameplayTouch = params.allowAutoGameplayTouch, -- 991
		allowMouseOnOverlay = params.allowMouseOnOverlay, -- 992
		modal = modal, -- 993
		gameplayActive = gameplayActive, -- 994
		cutsceneBlocking = cutsceneBlocking, -- 995
		childMode = p ~= nil and p.childMode, -- 996
		allowDepth = allowDepth, -- 997
		canShoot = canShoot, -- 998
		canBottleAim = canBottleAim, -- 999
		cartNearby = cartNearby, -- 1000
		cartGripping = p ~= nil and p.gripping, -- 1001
		cartUsesToggle = p ~= nil and p.room.key == "c2-granary", -- 1002
		coverNear = p ~= nil and p.coverNear, -- 1003
		playerRolling = p ~= nil and p.player.rollT > 0, -- 1004
		inLowArch = p ~= nil and isInLowArch(p), -- 1005
		inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end", -- 1006
		playerFacing = p ~= nil and p.player.facing or 1, -- 1007
		playerScreenX = playerScreenX, -- 1008
		playerScreenY = playerScreenY, -- 1009
		enemyTargets = enemyTargets, -- 1010
		stickZoneMaxX = stickZoneMaxX, -- 1011
		stickZoneMaxY = stickZoneMaxY, -- 1012
		stickDefaultX = stickDefaultX, -- 1013
		stickDefaultY = stickDefaultY, -- 1014
		stickMaxR = stickMaxR, -- 1015
		stickFixedOrigin = isPortrait, -- 1016
		buttons = buttons, -- 1017
		rectZones = rectZones, -- 1018
		bottleCancelCenter = bottleCancelCenter, -- 1019
		fireCancelCenter = fireCancelCenter, -- 1020
		portraitReloadPad = portraitReloadPad -- 1021
	} -- 1021
	self.lastContext = ctx -- 1024
	router:setFrameContext(ctx, params.dt) -- 1025
	return ctx -- 1026
end -- 336
function TouchControls.prototype.render(self, router) -- 1029
	local ctx = self.lastContext -- 1030
	local pDel = self.portraitDelegate -- 1031
	local portraitVisible = pDel ~= nil and ctx ~= nil and ctx.viewport.isPortrait -- 1032
	local visible = ctx ~= nil and (ctx.overlayActive or portraitVisible) -- 1033
	if not visible then -- 1033
		if not self.hasDrawn then -- 1033
			return -- 1037
		end -- 1037
		local ____opt_33 = self.deckDraw -- 1037
		if ____opt_33 ~= nil then -- 1037
			____opt_33:clear() -- 1039
		end -- 1039
		self.padDraw:clear() -- 1040
		self.padInkDraw:clear() -- 1041
		self.padGlow:clear() -- 1042
		self.padArt:beginFrame() -- 1043
		self.padArt:endFrame() -- 1044
		self.texts:hideAll() -- 1045
		self.hasDrawn = false -- 1046
		return -- 1047
	end -- 1047
	self.hasDrawn = true -- 1050
	local ____opt_35 = self.deckDraw -- 1050
	if ____opt_35 ~= nil then -- 1050
		____opt_35:clear() -- 1051
	end -- 1051
	self.padDraw:clear() -- 1052
	self.padInkDraw:clear() -- 1053
	self.padGlow:clear() -- 1054
	self.padArt:beginFrame() -- 1055
	self.texts:beginFrame() -- 1056
	local vp = ctx.viewport -- 1058
	local sc = math.max(0.25, ctx.overlayScale) -- 1059
	self.overlayRoot.scaleX = sc -- 1060
	self.overlayRoot.scaleY = sc -- 1061
	local ovW = vp.fullW / sc -- 1063
	local ovH = vp.fullH / sc -- 1064
	local baseAlpha = router.settings.touchOpacity -- 1065
	if portraitVisible and pDel ~= nil and self.deckDraw ~= nil then -- 1065
		pDel:drawFrame( -- 1068
			self.deckDraw, -- 1068
			self.padInkDraw, -- 1068
			self.texts, -- 1068
			ctx, -- 1068
			self.lastPlay, -- 1068
			ovW, -- 1068
			ovH -- 1068
		) -- 1068
	end -- 1068
	if not ctx.overlayActive then -- 1068
		self.padArt:endFrame() -- 1072
		self.texts:endFrame() -- 1073
		return -- 1074
	end -- 1074
	if portraitVisible and ctx.cutsceneBlocking and ctx.inTowerEnd and not ctx.modal and self.lastPlay ~= nil and self.lastPlay:towerEndReady() then -- 1074
		local rx = ovW * 0.5 -- 1080
		local ry = math.max(vp.safe.bottom / sc + 54, vp.deckH / sc * 0.5) -- 1081
		drawSilkVeil( -- 1082
			self.padDraw, -- 1082
			self.padArt, -- 1082
			"touch_restart_veil", -- 1082
			rx, -- 1082
			ry, -- 1082
			230, -- 1082
			36, -- 1082
			PALETTE.inkWash, -- 1082
			0.78 * baseAlpha, -- 1082
			1 -- 1082
		) -- 1082
		drawHairline( -- 1083
			self.padInkDraw, -- 1083
			self.padArt, -- 1083
			"touch_restart_line", -- 1083
			rx, -- 1083
			ry + 16, -- 1083
			180, -- 1083
			PALETTE.amber, -- 1083
			0.52 * baseAlpha, -- 1083
			true, -- 1083
			2 -- 1083
		) -- 1083
		self.texts:put( -- 1084
			"xs", -- 1084
			"轻触屏幕再次启程", -- 1084
			rx, -- 1084
			ry, -- 1084
			toColor(PALETTE.amberCore), -- 1084
			0.5, -- 1084
			0.5, -- 1084
			"Center", -- 1084
			1.6, -- 1084
			0.94, -- 1084
			0.08 -- 1084
		) -- 1084
	end -- 1084
	if ctx.gameplayActive and not ctx.modal and not ctx.cutsceneBlocking and ctx.stickZoneMaxX > 0 then -- 1084
		self:drawStick(router, ctx, baseAlpha) -- 1088
	end -- 1088
	self:drawPortraitStoryTalentCards(baseAlpha) -- 1091
	self:drawPortraitReloadPad(baseAlpha) -- 1092
	self:drawPortraitCraftCards(baseAlpha) -- 1093
	self:drawPortraitModalPills(baseAlpha) -- 1094
	self:drawTacticalPill(baseAlpha) -- 1095
	self:drawButtons(router, ctx, baseAlpha) -- 1096
	local bottleDrag = router:getBottleDragVisual() -- 1098
	local fireDrag = router:getFireStickVisual() -- 1099
	local showCancel = bottleDrag.active or fireDrag.dragging or fireDrag.stageAiming -- 1100
	if showCancel then -- 1100
		local cx = bottleDrag.active and bottleDrag.cancelX or fireDrag.cancelX -- 1102
		local cy = bottleDrag.active and bottleDrag.cancelY or fireDrag.cancelY -- 1103
		local cr = bottleDrag.active and bottleDrag.cancelR or fireDrag.cancelR -- 1104
		local ____bottleDrag_active_37 -- 1105
		if bottleDrag.active then -- 1105
			____bottleDrag_active_37 = bottleDrag.cancelHover -- 1105
		else -- 1105
			____bottleDrag_active_37 = fireDrag.cancelHover -- 1105
		end -- 1105
		local hot = ____bottleDrag_active_37 -- 1105
		fillCirclePoly( -- 1106
			self.padDraw, -- 1107
			cx, -- 1108
			cy, -- 1109
			cr, -- 1110
			toColor(hot and PALETTE.crimsonDeep or PALETTE.inkWash, hot and 225 or 175), -- 1111
			0, -- 1112
			nil, -- 1113
			22 -- 1114
		) -- 1114
		drawRingArc( -- 1116
			self.padInkDraw, -- 1116
			cx, -- 1116
			cy, -- 1116
			cr, -- 1116
			0, -- 1116
			TWO_PI, -- 1116
			hot and 2.2 or 1.3, -- 1116
			toColor(hot and PALETTE.crimsonCore or PALETTE.rouge, hot and 245 or 185), -- 1116
			22 -- 1116
		) -- 1116
		self.texts:put( -- 1117
			"xs", -- 1117
			hot and "松手取消" or "拖此取消", -- 1117
			cx, -- 1117
			cy, -- 1117
			toColor(hot and PALETTE.crimsonCore or PALETTE.textBright), -- 1117
			0.5, -- 1117
			0.5, -- 1117
			"Center", -- 1117
			0.8, -- 1117
			0.96, -- 1117
			0.08 -- 1117
		) -- 1117
	end -- 1117
	self.padArt:endFrame() -- 1120
	self.texts:endFrame() -- 1121
end -- 1029
function TouchControls.prototype.drawStick(self, router, ctx, baseAlpha) -- 1124
	local stick = router:getStickVisual() -- 1125
	local stickAlpha = stick.active and math.min(1, baseAlpha + 0.16) or (ctx.viewport.isPortrait and math.min(0.95, baseAlpha * 0.92) or baseAlpha * 0.72) -- 1126
	local ringCol = stick.active and PALETTE.textBright or PALETTE.silkDim -- 1129
	fillCirclePoly( -- 1131
		self.padDraw, -- 1132
		stick.originX, -- 1133
		stick.originY, -- 1134
		stick.radius, -- 1135
		toColor(PALETTE.inkWash, (stick.active and 118 or 78) * stickAlpha), -- 1136
		0, -- 1137
		nil, -- 1138
		28 -- 1139
	) -- 1139
	drawRingArc( -- 1141
		self.padInkDraw, -- 1141
		stick.originX, -- 1141
		stick.originY, -- 1141
		stick.radius, -- 1141
		0, -- 1141
		TWO_PI, -- 1141
		stick.active and 1.5 or 1, -- 1141
		toColor(ringCol, 168 * stickAlpha), -- 1141
		28 -- 1141
	) -- 1141
	if stick.allowDepth then -- 1141
		local dOff = stick.radius - 10 -- 1144
		self.padInkDraw:drawDot( -- 1145
			Vec2(stick.originX, stick.originY + dOff), -- 1145
			2.1, -- 1145
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 1145
		) -- 1145
		self.padInkDraw:drawDot( -- 1146
			Vec2(stick.originX, stick.originY - dOff), -- 1146
			2.1, -- 1146
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 1146
		) -- 1146
		self.padInkDraw:drawDot( -- 1147
			Vec2(stick.originX - dOff, stick.originY), -- 1147
			2.1, -- 1147
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 1147
		) -- 1147
		self.padInkDraw:drawDot( -- 1148
			Vec2(stick.originX + dOff, stick.originY), -- 1148
			2.1, -- 1148
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 1148
		) -- 1148
	end -- 1148
	if ctx.childMode then -- 1148
		drawRingArc( -- 1151
			self.padInkDraw, -- 1152
			stick.originX, -- 1153
			stick.originY, -- 1154
			stick.radius * 0.64, -- 1155
			0, -- 1156
			TWO_PI, -- 1157
			0.95, -- 1158
			toColor(stick.slowZone and PALETTE.emerald or PALETTE.silkDim, (stick.slowZone and 220 or 105) * stickAlpha), -- 1159
			20 -- 1160
		) -- 1160
	end -- 1160
	local knobR = math.max(16, stick.radius * 0.36) -- 1164
	local knobAccent = stick.slowZone and PALETTE.emerald or (ctx.childMode and PALETTE.amber or PALETTE.cyan) -- 1165
	if stick.active then -- 1165
		fillRadialGlow( -- 1167
			self.padGlow, -- 1167
			stick.knobX, -- 1167
			stick.knobY, -- 1167
			knobR * 1.45, -- 1167
			knobR * 1.45, -- 1167
			toColor(knobAccent, 48 * stickAlpha), -- 1167
			Color(0, 0, 0, 0), -- 1167
			12 -- 1167
		) -- 1167
	end -- 1167
	fillCirclePoly( -- 1169
		self.padDraw, -- 1170
		stick.knobX, -- 1171
		stick.knobY, -- 1172
		knobR, -- 1173
		toColor(PALETTE.panelBgDeep, (stick.active and 215 or 155) * stickAlpha), -- 1174
		1.3, -- 1175
		toColor(stick.active and knobAccent or PALETTE.silkLine, 210 * stickAlpha), -- 1176
		22 -- 1177
	) -- 1177
	drawBlossomDot( -- 1179
		self.padInkDraw, -- 1179
		self.padArt, -- 1179
		"touch_stick_dot", -- 1179
		stick.knobX, -- 1179
		stick.knobY, -- 1179
		stick.active and 11 or 7, -- 1179
		knobAccent, -- 1179
		0.85 * stickAlpha, -- 1179
		4 -- 1179
	) -- 1179
	if stick.slowZone then -- 1179
		self.texts:put( -- 1181
			"xs", -- 1181
			"轻步", -- 1181
			stick.originX, -- 1181
			stick.originY + stick.radius + 14, -- 1181
			toColor(PALETTE.emerald), -- 1181
			0.5, -- 1181
			0.5, -- 1181
			"Center", -- 1181
			1, -- 1181
			0.9, -- 1181
			0.08 -- 1181
		) -- 1181
	end -- 1181
end -- 1124
function TouchControls.prototype.drawButtons(self, router, ctx, baseAlpha) -- 1185
	local bottleDrag = router:getBottleDragVisual() -- 1186
	local fireStick = router:getFireStickVisual() -- 1187
	local fontKind = ctx.viewport.isPortrait and "xs" or "sm" -- 1188
	local i = 0 -- 1190
	do -- 1190
		i = 0 -- 1191
		while i < #ctx.buttons do -- 1191
			do -- 1191
				local b = ctx.buttons[i + 1] -- 1192
				local bAlpha = baseAlpha * (b.dimmed and 0.42 or ((b.active or b.highlighted) and 1 or 0.84)) -- 1193
				if bottleDrag.active and b.id ~= "bottle" and b.shape ~= "pill" then -- 1193
					bAlpha = bAlpha * 0.25 -- 1195
				end -- 1195
				local col = accentPalette(b.accent) -- 1197
				local core = accentCore(b.accent) -- 1198
				local breathe = b.highlighted and 0.86 + 0.14 * math.sin(self.time * 4.2) or 1 -- 1199
				if b.shape == "pill" and b.rect ~= nil then -- 1199
					local r = b.rect -- 1202
					local fillCol = b.active and toColor(col, 110 * bAlpha) or toColor(PALETTE.inkWash, 175 * bAlpha) -- 1203
					self.padDraw:drawRoundedRect( -- 1206
						r, -- 1207
						6, -- 1208
						fillCol, -- 1209
						b.active and 1.4 or 1, -- 1210
						toColor((b.active or b.highlighted) and col or PALETTE.silkLine, 200 * bAlpha) -- 1211
					) -- 1211
					if b.id == "pause" and not ctx.viewport.isPortrait then -- 1211
						local icX = r.x + 22 -- 1214
						local icY = r.y + r.height * 0.5 -- 1215
						drawRingArc( -- 1216
							self.padInkDraw, -- 1216
							icX, -- 1216
							icY, -- 1216
							9, -- 1216
							0, -- 1216
							TWO_PI, -- 1216
							1, -- 1216
							toColor(PALETTE.silkLine, 175 * bAlpha), -- 1216
							16 -- 1216
						) -- 1216
						self.padInkDraw:drawSegment( -- 1217
							Vec2(icX - 2.6, icY - 3.6), -- 1217
							Vec2(icX - 2.6, icY + 3.6), -- 1217
							1.5, -- 1217
							toColor(PALETTE.textBright, 225 * bAlpha) -- 1217
						) -- 1217
						self.padInkDraw:drawSegment( -- 1218
							Vec2(icX + 2.6, icY - 3.6), -- 1218
							Vec2(icX + 2.6, icY + 3.6), -- 1218
							1.5, -- 1218
							toColor(PALETTE.textBright, 225 * bAlpha) -- 1218
						) -- 1218
						self.texts:put( -- 1219
							"xs", -- 1219
							b.label, -- 1219
							r.x + r.width * 0.5 + 10, -- 1219
							icY, -- 1219
							toColor(PALETTE.textBright), -- 1219
							0.5, -- 1219
							0.5, -- 1219
							"Center", -- 1219
							1, -- 1219
							0.94 * bAlpha, -- 1219
							0.08 -- 1219
						) -- 1219
					else -- 1219
						if b.toggle and b.active then -- 1219
							drawDiamond( -- 1222
								self.padInkDraw, -- 1222
								r.x + 11, -- 1222
								r.y + r.height * 0.5, -- 1222
								3.8, -- 1222
								3.8, -- 1222
								toColor(col, 235) -- 1222
							) -- 1222
						end -- 1222
						self.texts:put( -- 1224
							"xs", -- 1225
							b.label, -- 1226
							r.x + r.width * 0.5 + (b.toggle and b.active and 4 or 0), -- 1227
							r.y + r.height * 0.5, -- 1228
							toColor(b.active and core or PALETTE.textBright), -- 1229
							0.5, -- 1230
							0.5, -- 1231
							"Center", -- 1232
							0.6, -- 1233
							math.min(1, bAlpha + 0.08), -- 1234
							0.08 -- 1235
						) -- 1235
					end -- 1235
					goto __continue126 -- 1238
				end -- 1238
				if b.active or b.highlighted then -- 1238
					fillRadialGlow( -- 1242
						self.padGlow, -- 1243
						b.x, -- 1244
						b.y, -- 1245
						b.r * 1.38, -- 1246
						b.r * 1.38, -- 1247
						toColor(col, (b.active and 64 or 36) * bAlpha * breathe), -- 1248
						Color(col.r, col.g, col.b, 0), -- 1249
						12 -- 1250
					) -- 1250
				end -- 1250
				fillCirclePoly( -- 1254
					self.padDraw, -- 1255
					b.x, -- 1256
					b.y, -- 1257
					b.r, -- 1258
					toColor(b.active and PALETTE.inkWarm or PALETTE.inkWash, (b.active and 195 or 142) * bAlpha), -- 1259
					0, -- 1260
					nil, -- 1261
					24 -- 1262
				) -- 1262
				drawRingArc( -- 1264
					self.padInkDraw, -- 1265
					b.x, -- 1266
					b.y, -- 1267
					b.r, -- 1268
					0, -- 1269
					TWO_PI, -- 1270
					b.active and 2 or (b.highlighted and 1.5 or 1.05), -- 1271
					toColor((b.active or b.highlighted) and col or PALETTE.silkDim, (b.active and 235 or 185) * bAlpha), -- 1272
					24 -- 1273
				) -- 1273
				drawRingArc( -- 1275
					self.padInkDraw, -- 1276
					b.x, -- 1277
					b.y, -- 1278
					b.r - 4.2, -- 1279
					0, -- 1280
					TWO_PI, -- 1281
					0.7, -- 1282
					toColor(PALETTE.silkLine, (b.active and 110 or 52) * bAlpha), -- 1283
					20 -- 1284
				) -- 1284
				if b.progress > 0.02 then -- 1284
					drawRingArc( -- 1288
						self.padInkDraw, -- 1289
						b.x, -- 1290
						b.y, -- 1291
						b.r + 4, -- 1292
						HALF_PI, -- 1293
						-TWO_PI * math.min(1, b.progress), -- 1294
						2.6, -- 1295
						toColor(PALETTE.amberCore, 240), -- 1296
						28 -- 1297
					) -- 1297
				end -- 1297
				local hasSub = b.subLabel ~= nil and b.subLabel ~= "" -- 1301
				self.texts:put( -- 1302
					fontKind, -- 1303
					b.label, -- 1304
					b.x, -- 1305
					hasSub and b.y + 6 or b.y, -- 1306
					toColor(b.active and core or (b.dimmed and PALETTE.textDim or PALETTE.textBright)), -- 1307
					0.5, -- 1308
					0.5, -- 1309
					"Center", -- 1310
					0.6, -- 1311
					bAlpha, -- 1312
					0.08 -- 1313
				) -- 1313
				if hasSub and b.subLabel ~= nil then -- 1313
					self.texts:put( -- 1316
						"xs", -- 1317
						b.subLabel, -- 1318
						b.x, -- 1319
						b.y - (ctx.viewport.isPortrait and 11 or 14), -- 1320
						toColor(b.active and core or PALETTE.textDim), -- 1321
						0.5, -- 1322
						0.5, -- 1323
						"Center", -- 1324
						0.4, -- 1325
						bAlpha * 0.85, -- 1326
						0.06 -- 1327
					) -- 1327
				end -- 1327
				if b.id == "fire" and fireStick.active and fireStick.dragging then -- 1327
					self.padInkDraw:drawSegment( -- 1332
						Vec2(fireStick.originX, fireStick.originY), -- 1332
						Vec2(fireStick.knobX, fireStick.knobY), -- 1332
						1.4, -- 1332
						toColor(PALETTE.rouge, 190) -- 1332
					) -- 1332
					fillCirclePoly( -- 1333
						self.padDraw, -- 1333
						fireStick.knobX, -- 1333
						fireStick.knobY, -- 1333
						12, -- 1333
						toColor(PALETTE.rouge, 210), -- 1333
						1.2, -- 1333
						toColor(PALETTE.crimsonCore, 240), -- 1333
						16 -- 1333
					) -- 1333
				end -- 1333
			end -- 1333
			::__continue126:: -- 1333
			i = i + 1 -- 1191
		end -- 1191
	end -- 1191
end -- 1185
function TouchControls.prototype.drawPortraitStoryTalentCards(self, alpha) -- 1338
	local i = 0 -- 1339
	do -- 1339
		i = 0 -- 1340
		while i < #self.portraitTalentCards do -- 1340
			local card = self.portraitTalentCards[i + 1] -- 1341
			local meta = resolveTalentVisual(card.id) -- 1342
			local catalog = TALENT_CATALOG[card.id] -- 1343
			local r = card.rect -- 1344
			local cx = r.x + r.width * 0.5 -- 1345
			local cy = r.y + r.height * 0.5 -- 1346
			self.padDraw:drawRoundedRect( -- 1347
				r, -- 1348
				6, -- 1349
				toColor( -- 1350
					PALETTE.panelBgDeep, -- 1350
					math.floor(236 * alpha + 0.5) -- 1350
				), -- 1350
				1.3, -- 1351
				toColor( -- 1352
					meta.accent, -- 1352
					math.floor(220 * alpha + 0.5) -- 1352
				) -- 1352
			) -- 1352
			if card.tall then -- 1352
				local topY = r.y + r.height - 20 -- 1355
				drawTalentGlyph( -- 1356
					self.padInkDraw, -- 1356
					r.x + 17, -- 1356
					topY, -- 1356
					8.5, -- 1356
					card.id, -- 1356
					meta.accent, -- 1356
					math.min(1, alpha + 0.1), -- 1356
					meta.accentCore -- 1356
				) -- 1356
				self.texts:put( -- 1357
					"xs", -- 1358
					(meta.title .. "·") .. meta.category, -- 1359
					r.x + 30, -- 1360
					topY, -- 1361
					toColor(PALETTE.textBright), -- 1362
					0, -- 1363
					0.5, -- 1364
					"Left", -- 1365
					0.4, -- 1366
					math.min(1, alpha + 0.14), -- 1367
					0.06 -- 1368
				) -- 1368
				local desc = catalog and catalog.shortDesc or (talentNames[card.id] or "行军备策") -- 1370
				self.texts:put( -- 1371
					"xs", -- 1372
					desc, -- 1373
					cx, -- 1374
					cy + 2, -- 1375
					toColor(meta.accentCore), -- 1376
					0.5, -- 1377
					0.5, -- 1378
					"Center", -- 1379
					0.2, -- 1380
					math.min(1, alpha + 0.1), -- 1381
					0.05 -- 1382
				) -- 1382
				self.texts:put( -- 1384
					"xs", -- 1385
					"轻触落印", -- 1386
					cx, -- 1387
					r.y + 16, -- 1388
					toColor(PALETTE.amberCore), -- 1389
					0.5, -- 1390
					0.5, -- 1391
					"Center", -- 1392
					0.6, -- 1393
					math.min(1, alpha + 0.12), -- 1394
					0.06 -- 1395
				) -- 1395
			else -- 1395
				drawTalentGlyph( -- 1398
					self.padInkDraw, -- 1398
					r.x + 17, -- 1398
					cy, -- 1398
					8.5, -- 1398
					card.id, -- 1398
					meta.accent, -- 1398
					math.min(1, alpha + 0.1), -- 1398
					meta.accentCore -- 1398
				) -- 1398
				self.texts:put( -- 1399
					"xs", -- 1400
					meta.title .. " · 落印", -- 1401
					r.x + 31, -- 1402
					cy, -- 1403
					toColor(meta.accentCore), -- 1404
					0, -- 1405
					0.5, -- 1406
					"Left", -- 1407
					0.4, -- 1408
					math.min(1, alpha + 0.12), -- 1409
					0.08 -- 1410
				) -- 1410
			end -- 1410
			i = i + 1 -- 1340
		end -- 1340
	end -- 1340
end -- 1338
function TouchControls.prototype.drawPortraitReloadPad(self, alpha) -- 1416
	local pad = self.portraitReloadPadVis -- 1417
	if pad == nil then -- 1417
		return -- 1418
	end -- 1418
	self.padDraw:drawRoundedRect( -- 1419
		pad.rect, -- 1420
		10, -- 1421
		toColor( -- 1422
			PALETTE.inkWash, -- 1422
			math.floor(218 * alpha + 0.5) -- 1422
		), -- 1422
		1.2, -- 1423
		toColor( -- 1424
			PALETTE.amberDim, -- 1424
			math.floor(190 * alpha + 0.5) -- 1424
		) -- 1424
	) -- 1424
	local function nodePos(idx) -- 1426
		local col = idx % 3 -- 1427
		local row = math.floor(idx / 3) -- 1428
		return {x = pad.cx + (col - 1) * pad.step, y = pad.cy + (row - 1) * pad.step} -- 1429
	end -- 1426
	local i = 0 -- 1431
	do -- 1431
		i = 0 -- 1432
		while i < 3 do -- 1432
			local hA = nodePos(i * 3) -- 1433
			local hB = nodePos(i * 3 + 2) -- 1434
			self.padInkDraw:drawSegment( -- 1435
				Vec2(hA.x, hA.y), -- 1435
				Vec2(hB.x, hB.y), -- 1435
				0.9, -- 1435
				toColor(PALETTE.silkDim, 110 * alpha) -- 1435
			) -- 1435
			local vA = nodePos(i) -- 1436
			local vB = nodePos(6 + i) -- 1437
			self.padInkDraw:drawSegment( -- 1438
				Vec2(vA.x, vA.y), -- 1438
				Vec2(vB.x, vB.y), -- 1438
				0.9, -- 1438
				toColor(PALETTE.silkDim, 110 * alpha) -- 1438
			) -- 1438
			i = i + 1 -- 1432
		end -- 1432
	end -- 1432
	do -- 1432
		i = 0 -- 1440
		while i < #pad.path - 1 do -- 1440
			local a = nodePos(pad.path[i + 1]) -- 1441
			local b = nodePos(pad.path[i + 1 + 1]) -- 1442
			self.padInkDraw:drawSegment( -- 1443
				Vec2(a.x, a.y), -- 1443
				Vec2(b.x, b.y), -- 1443
				3.4, -- 1443
				toColor(PALETTE.amberCore, 235 * alpha) -- 1443
			) -- 1443
			i = i + 1 -- 1440
		end -- 1440
	end -- 1440
	do -- 1440
		i = 0 -- 1445
		while i < 9 do -- 1445
			local pt = nodePos(i) -- 1446
			local inPath = __TS__ArrayIndexOf(pad.path, i) >= 0 -- 1447
			local isStart = i == 0 -- 1448
			local isTarget = i == 8 -- 1449
			local isBell = i == 4 -- 1450
			local isLamp = i == 2 -- 1451
			local r = (isStart or isTarget or isBell or isLamp) and 16 or 11 -- 1452
			local col = isBell and PALETTE.rouge or (isLamp and PALETTE.amberCore or (isTarget and PALETTE.cyanCore or PALETTE.textBright)) -- 1453
			fillCirclePoly( -- 1454
				self.padDraw, -- 1455
				pt.x, -- 1456
				pt.y, -- 1457
				r, -- 1458
				toColor(inPath and col or PALETTE.panelBgDeep, (inPath and 215 or 180) * alpha), -- 1459
				1.4, -- 1460
				toColor(col, (inPath and 245 or 170) * alpha), -- 1461
				16 -- 1462
			) -- 1462
			local tag = isStart and "起" or (isTarget and "终" or (isBell and "铃" or (isLamp and "灯" or ""))) -- 1464
			if tag ~= "" then -- 1464
				self.texts:put( -- 1466
					"xs", -- 1466
					tag, -- 1466
					pt.x, -- 1466
					pt.y, -- 1466
					toColor(inPath and PALETTE.inkVoid or col), -- 1466
					0.5, -- 1466
					0.5, -- 1466
					"Center", -- 1466
					0.4, -- 1466
					0.96, -- 1466
					0.06 -- 1466
				) -- 1466
			end -- 1466
			i = i + 1 -- 1445
		end -- 1445
	end -- 1445
end -- 1416
function TouchControls.prototype.drawPortraitCraftCards(self, alpha) -- 1471
	local i = 0 -- 1472
	do -- 1472
		i = 0 -- 1473
		while i < #self.portraitCraftCards do -- 1473
			local c = self.portraitCraftCards[i + 1] -- 1474
			local r = c.rect -- 1475
			local cx = r.x + r.width * 0.5 -- 1476
			local accent = c.selected and PALETTE.amberCore or (c.canCraft and PALETTE.cyan or PALETTE.silkDim) -- 1477
			self.padDraw:drawRoundedRect( -- 1478
				r, -- 1479
				6, -- 1480
				toColor( -- 1481
					c.selected and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 1481
					math.floor((c.selected and 242 or 216) * alpha + 0.5) -- 1481
				), -- 1481
				c.selected and 1.8 or 1, -- 1482
				toColor( -- 1483
					accent, -- 1483
					math.floor((c.selected and 240 or 165) * alpha + 0.5) -- 1483
				) -- 1483
			) -- 1483
			self.texts:put( -- 1485
				"xs", -- 1485
				c.title, -- 1485
				cx, -- 1485
				r.y + r.height - 18, -- 1485
				toColor(PALETTE.textBright), -- 1485
				0.5, -- 1485
				0.5, -- 1485
				"Center", -- 1485
				0.8, -- 1485
				0.96, -- 1485
				0.06 -- 1485
			) -- 1485
			self.texts:put( -- 1486
				"xs", -- 1486
				c.sub, -- 1486
				cx, -- 1486
				r.y + r.height * 0.5, -- 1486
				toColor(PALETTE.amberCore), -- 1486
				0.5, -- 1486
				0.5, -- 1486
				"Center", -- 1486
				0.4, -- 1486
				0.9, -- 1486
				0.05 -- 1486
			) -- 1486
			local foot = c.equipped and "已佩" or (c.crafted and "已制" or c.cost) -- 1487
			self.texts:put( -- 1488
				"xs", -- 1488
				foot, -- 1488
				cx, -- 1488
				r.y + 18, -- 1488
				toColor((c.canCraft or c.crafted) and PALETTE.emerald or PALETTE.rouge), -- 1488
				0.5, -- 1488
				0.5, -- 1488
				"Center", -- 1488
				0.4, -- 1488
				0.92, -- 1488
				0.05 -- 1488
			) -- 1488
			i = i + 1 -- 1473
		end -- 1473
	end -- 1473
end -- 1471
function TouchControls.prototype.drawPortraitModalPills(self, alpha) -- 1492
	local i = 0 -- 1493
	do -- 1493
		i = 0 -- 1494
		while i < #self.portraitModalPills do -- 1494
			local pill = self.portraitModalPills[i + 1] -- 1495
			local col = accentPalette(pill.accent) -- 1496
			local core = accentCore(pill.accent) -- 1497
			self.padDraw:drawRoundedRect( -- 1498
				pill.rect, -- 1499
				6, -- 1500
				toColor( -- 1501
					pill.highlighted and col or PALETTE.inkWash, -- 1501
					math.floor((pill.highlighted and 168 or 206) * alpha + 0.5) -- 1501
				), -- 1501
				pill.highlighted and 1.4 or 1, -- 1502
				toColor( -- 1503
					pill.highlighted and core or PALETTE.silkLine, -- 1503
					math.floor(220 * alpha + 0.5) -- 1503
				) -- 1503
			) -- 1503
			self.texts:put( -- 1505
				"xs", -- 1506
				pill.label, -- 1507
				pill.rect.x + pill.rect.width * 0.5, -- 1508
				pill.rect.y + pill.rect.height * 0.5, -- 1509
				toColor(pill.highlighted and PALETTE.textBright or PALETTE.textMid), -- 1510
				0.5, -- 1511
				0.5, -- 1512
				"Center", -- 1513
				0.8, -- 1514
				0.96, -- 1515
				0.06 -- 1516
			) -- 1516
			i = i + 1 -- 1494
		end -- 1494
	end -- 1494
end -- 1492
function TouchControls.prototype.drawTacticalPill(self, alpha) -- 1521
	local pill = self.tacticalPill -- 1522
	if pill == nil then -- 1522
		return -- 1523
	end -- 1523
	local col = accentPalette(pill.accent) -- 1524
	local core = accentCore(pill.accent) -- 1525
	self.padDraw:drawRoundedRect( -- 1526
		pill.rect, -- 1527
		7, -- 1528
		toColor( -- 1529
			col, -- 1529
			math.floor(145 * alpha + 0.5) -- 1529
		), -- 1529
		1.3, -- 1530
		toColor( -- 1531
			core, -- 1531
			math.floor(230 * alpha + 0.5) -- 1531
		) -- 1531
	) -- 1531
	self.texts:put( -- 1533
		"xs", -- 1534
		pill.label, -- 1535
		pill.rect.x + pill.rect.width * 0.5, -- 1536
		pill.rect.y + pill.rect.height * 0.5, -- 1537
		toColor(PALETTE.textBright), -- 1538
		0.5, -- 1539
		0.5, -- 1540
		"Center", -- 1541
		0.8, -- 1542
		math.min(1, alpha + 0.14), -- 1543
		0.06 -- 1544
	) -- 1544
end -- 1521
return ____exports -- 1521