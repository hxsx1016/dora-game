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
local function accentPalette(accent) -- 121
	if accent == "cyan" then -- 121
		return PALETTE.cyan -- 122
	end -- 122
	if accent == "amber" then -- 122
		return PALETTE.amber -- 123
	end -- 123
	if accent == "rouge" then -- 123
		return PALETTE.rouge -- 124
	end -- 124
	if accent == "emerald" then -- 124
		return PALETTE.emerald -- 125
	end -- 125
	return PALETTE.silkLine -- 126
end -- 121
local function accentCore(accent) -- 129
	if accent == "cyan" then -- 129
		return PALETTE.cyanCore -- 130
	end -- 130
	if accent == "amber" then -- 130
		return PALETTE.amberCore -- 131
	end -- 131
	if accent == "rouge" then -- 131
		return PALETTE.crimsonCore -- 132
	end -- 132
	if accent == "emerald" then -- 132
		return PALETTE.emerald -- 133
	end -- 133
	return PALETTE.textBright -- 134
end -- 129
local function drawRingArc(draw, cx, cy, r, startRad, sweepRad, thickness, color, segments) -- 137
	if segments == nil then -- 137
		segments = 28 -- 146
	end -- 146
	if r <= 1 or math.abs(sweepRad) <= 0.001 then -- 146
		return -- 148
	end -- 148
	local n = math.max( -- 149
		4, -- 149
		math.ceil(segments * math.min( -- 149
			1, -- 149
			math.abs(sweepRad) / TWO_PI -- 149
		)) -- 149
	) -- 149
	local prevX = cx + math.cos(startRad) * r -- 150
	local prevY = cy + math.sin(startRad) * r -- 151
	local i = 1 -- 152
	do -- 152
		i = 1 -- 153
		while i <= n do -- 153
			local a = startRad + sweepRad * i / n -- 154
			local nx = cx + math.cos(a) * r -- 155
			local ny = cy + math.sin(a) * r -- 156
			draw:drawSegment( -- 157
				Vec2(prevX, prevY), -- 157
				Vec2(nx, ny), -- 157
				thickness, -- 157
				color -- 157
			) -- 157
			prevX = nx -- 158
			prevY = ny -- 159
			i = i + 1 -- 153
		end -- 153
	end -- 153
end -- 137
local function fillCirclePoly(draw, cx, cy, r, fill, borderWidth, borderColor, segments) -- 163
	if borderWidth == nil then -- 163
		borderWidth = 0 -- 169
	end -- 169
	if segments == nil then -- 169
		segments = 26 -- 171
	end -- 171
	local pts = {} -- 173
	local i = 0 -- 174
	do -- 174
		i = 0 -- 175
		while i < segments do -- 175
			local a = TWO_PI * i / segments -- 176
			pts[#pts + 1] = Vec2( -- 177
				cx + math.cos(a) * r, -- 177
				cy + math.sin(a) * r -- 177
			) -- 177
			i = i + 1 -- 175
		end -- 175
	end -- 175
	if borderWidth > 0 and borderColor ~= nil then -- 175
		draw:drawPolygon(pts, fill, borderWidth, borderColor) -- 180
	else -- 180
		draw:drawPolygon(pts, fill) -- 182
	end -- 182
end -- 163
local function isNearLowLedgeForButton(p) -- 186
	if p.childMode then -- 186
		return false -- 187
	end -- 187
	local a = p.player -- 188
	local probeX = a.x + a.facing * 26 -- 189
	local i = 0 -- 190
	do -- 190
		i = 0 -- 191
		while i < #p.boxes do -- 191
			do -- 191
				local b = p.boxes[i + 1] -- 192
				if b.broken == true or b.hidden == true then -- 192
					goto __continue32 -- 193
				end -- 193
				local h = b.y1 - b.y0 -- 194
				if h >= 24 and h <= 62 and probeX >= b.x0 - 16 and probeX <= b.x1 + 16 and math.abs(a.y - b.y0) <= 14 then -- 194
					return true -- 197
				end -- 197
			end -- 197
			::__continue32:: -- 197
			i = i + 1 -- 191
		end -- 191
	end -- 191
	return false -- 200
end -- 186
local function isInLowArch(p) -- 203
	if p:isUnderLowCeiling() then -- 203
		return true -- 204
	end -- 204
	local arch = p.room.arch -- 205
	if arch.h <= 0 then -- 205
		return false -- 206
	end -- 206
	return p.player.x >= arch.x0 - 10 and p.player.x <= arch.x1 + 10 and p.player.y <= arch.y + arch.h -- 207
end -- 203
____exports.TouchControls = __TS__Class() -- 210
local TouchControls = ____exports.TouchControls -- 210
TouchControls.name = "TouchControls" -- 210
function TouchControls.prototype.____constructor(self, parent, portraitDelegate) -- 231
	self.portraitTalentCards = {} -- 221
	self.portraitModalPills = {} -- 222
	self.portraitCraftCards = {} -- 223
	self.lastScreen = "title" -- 226
	self.time = 0 -- 228
	self.hasDrawn = false -- 229
	self.portraitDelegate = portraitDelegate -- 232
	self.overlayRoot = Node() -- 234
	self.overlayRoot.order = 60 -- 235
	self.overlayRoot:addTo(parent) -- 236
	if portraitDelegate ~= nil then -- 236
		local deck = DrawNode() -- 239
		deck.order = 0 -- 240
		deck:addTo(self.overlayRoot) -- 241
		self.deckDraw = deck -- 242
	end -- 242
	self.padDraw = DrawNode() -- 245
	self.padDraw.order = 2 -- 246
	self.padDraw:addTo(self.overlayRoot) -- 247
	self.padArt = __TS__New(AssetSlotHost, self.overlayRoot, 3) -- 249
	self.padInkDraw = DrawNode() -- 251
	self.padInkDraw.order = 5 -- 252
	self.padInkDraw:addTo(self.overlayRoot) -- 253
	local additive = BlendFunc("SrcAlpha", "One") -- 255
	self.padGlow = DrawNode() -- 256
	self.padGlow.order = 7 -- 257
	self.padGlow.blendFunc = additive -- 258
	self.padGlow:addTo(self.overlayRoot) -- 259
	self.texts = __TS__New(TextPool, self.overlayRoot, 10, {xs = 24, sm = 12}) -- 262
end -- 231
function TouchControls.prototype.getAllocatedLabelCount(self) -- 265
	return self.texts.totalAllocated -- 266
end -- 265
function TouchControls.prototype.getTopRightStageAvoidUi(self) -- 273
	local ctx = self.lastContext -- 274
	if ctx == nil or not ctx.overlayActive or ctx.viewport.isPortrait then -- 274
		return 0 -- 276
	end -- 276
	local vp = ctx.viewport -- 278
	local ovScale = math.max(0.25, ctx.overlayScale) -- 279
	local uiScale = math.max(0.25, vp.uiScale) -- 280
	local stageRight = vp.stageX + vp.stageW -- 281
	local stageTop = vp.stageY + vp.stageH -- 282
	local hudBandMinY = stageTop - 92 * uiScale -- 283
	local maxAvoid = 0 -- 284
	local i = 0 -- 285
	do -- 285
		i = 0 -- 286
		while i < #ctx.buttons do -- 286
			do -- 286
				local btn = ctx.buttons[i + 1] -- 287
				if btn.id ~= "pause" and btn.id ~= "mute" and btn.id ~= "fullscreen" then -- 287
					goto __continue44 -- 289
				end -- 289
				local bx0 = (btn.rect ~= nil and btn.rect.x or btn.x - btn.r) * ovScale -- 291
				local by0 = (btn.rect ~= nil and btn.rect.y or btn.y - btn.r) * ovScale -- 292
				local by1 = (btn.rect ~= nil and btn.rect.y + btn.rect.height or btn.y + btn.r) * ovScale -- 293
				if by0 >= stageTop or by1 <= hudBandMinY then -- 293
					goto __continue44 -- 295
				end -- 295
				if bx0 < stageRight then -- 295
					local intrusionUi = (stageRight - bx0) / uiScale + 18 -- 298
					if intrusionUi > maxAvoid then -- 298
						maxAvoid = intrusionUi -- 300
					end -- 300
				end -- 300
			end -- 300
			::__continue44:: -- 300
			i = i + 1 -- 286
		end -- 286
	end -- 286
	return math.max( -- 304
		0, -- 304
		math.min( -- 304
			260, -- 304
			math.floor(maxAvoid + 0.5) -- 304
		) -- 304
	) -- 304
end -- 273
function TouchControls.prototype.getLayoutSummary(self, router) -- 307
	local buttonIds = {} -- 317
	local zoneIds = {} -- 318
	if self.lastContext ~= nil then -- 318
		local i = 0 -- 320
		do -- 320
			i = 0 -- 321
			while i < #self.lastContext.buttons do -- 321
				buttonIds[#buttonIds + 1] = self.lastContext.buttons[i + 1].id -- 322
				i = i + 1 -- 321
			end -- 321
		end -- 321
		do -- 321
			i = 0 -- 324
			while i < #self.lastContext.rectZones do -- 324
				zoneIds[#zoneIds + 1] = self.lastContext.rectZones[i + 1].id -- 325
				i = i + 1 -- 324
			end -- 324
		end -- 324
	end -- 324
	local ____buttonIds_6 = buttonIds -- 329
	local ____zoneIds_7 = zoneIds -- 330
	local ____temp_0 -- 331
	if self.lastContext ~= nil then -- 331
		____temp_0 = self.lastContext.viewport.isPortrait -- 331
	else -- 331
		____temp_0 = false -- 331
	end -- 331
	local ____temp_1 -- 332
	if self.lastContext ~= nil then -- 332
		____temp_1 = self.lastContext.overlayActive -- 332
	else -- 332
		____temp_1 = false -- 332
	end -- 332
	local ____temp_2 -- 333
	if router ~= nil then -- 333
		____temp_2 = router.crouchToggled -- 333
	else -- 333
		____temp_2 = false -- 333
	end -- 333
	local ____temp_3 -- 334
	if router ~= nil then -- 334
		____temp_3 = router.slowToggled -- 334
	else -- 334
		____temp_3 = false -- 334
	end -- 334
	local ____temp_4 -- 335
	if router ~= nil then -- 335
		____temp_4 = router.coverToggled -- 335
	else -- 335
		____temp_4 = false -- 335
	end -- 335
	local ____temp_5 -- 336
	if router ~= nil then -- 336
		____temp_5 = router.cartGripLatched -- 336
	else -- 336
		____temp_5 = false -- 336
	end -- 336
	return { -- 328
		buttonIds = ____buttonIds_6, -- 329
		zoneIds = ____zoneIds_7, -- 330
		isPortrait = ____temp_0, -- 331
		overlayActive = ____temp_1, -- 332
		crouchToggled = ____temp_2, -- 333
		slowToggled = ____temp_3, -- 334
		coverToggled = ____temp_4, -- 335
		cartGripLatch = ____temp_5 -- 336
	} -- 336
end -- 307
function TouchControls.prototype.syncContext(self, params) -- 340
	self.time = self.time + math.min( -- 341
		0.05, -- 341
		math.max(0, params.dt) -- 341
	) -- 341
	self.portraitTalentCards = {} -- 342
	self.portraitModalPills = {} -- 343
	self.portraitCraftCards = {} -- 344
	self.portraitReloadPadVis = nil -- 345
	self.tacticalPill = nil -- 346
	self.lastScreen = params.screen -- 347
	self.lastPlay = params.play -- 348
	local vp = params.viewport -- 350
	local p = params.play -- 351
	local router = params.router -- 352
	local pDel = self.portraitDelegate -- 353
	local isPortrait = pDel ~= nil and vp.isPortrait -- 354
	local overlayScale = isPortrait and math.max(1, vp.portraitScale) or computeLandscapeOverlayScale(vp) -- 355
	local ovW = vp.fullW / math.max(0.25, overlayScale) -- 356
	local ovH = vp.fullH / math.max(0.25, overlayScale) -- 357
	local controlDeckTopPx = vp.portraitUi and vp.controlDeckTop > 0 and vp.controlDeckTop or vp.deckH -- 358
	local deckHOv = controlDeckTopPx / math.max(0.25, overlayScale) -- 359
	local safeL = vp.safe.left / math.max(0.25, overlayScale) -- 360
	local safeR = vp.safe.right / math.max(0.25, overlayScale) -- 361
	local safeT = vp.safe.top / math.max(0.25, overlayScale) -- 362
	local safeB = vp.safe.bottom / math.max(0.25, overlayScale) -- 363
	local stageLeftOv = vp.stageX / math.max(0.25, overlayScale) -- 364
	local stageRightOv = (vp.stageX + vp.stageW) / math.max(0.25, overlayScale) -- 365
	local stageBotOv = vp.stageY / math.max(0.25, overlayScale) -- 366
	local stageTopOv = (vp.stageY + vp.stageH) / math.max(0.25, overlayScale) -- 367
	local leftMatteOv = stageLeftOv -- 368
	local rightMatteOv = ovW - stageRightOv -- 369
	local botMatteOv = stageBotOv -- 370
	local topMatteOv = ovH - stageTopOv -- 371
	local overlayActive = params.overlayActive -- 373
	local sc = router.settings.touchScale -- 374
	local isPlayMode = params.mode == 1 and params.screen == "play" and p ~= nil -- 376
	local gameplayActive = isPlayMode -- 377
	local ____temp_10 = not isPlayMode or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or params.ledgerOpen == true -- 378
	if not ____temp_10 then -- 378
		local ____opt_8 = p.tutorialGuide -- 378
		____temp_10 = (____opt_8 and ____opt_8.completed) == true -- 378
	end -- 378
	local modal = ____temp_10 or p:isStoryDialogActive() -- 378
	local cutsceneBlocking = isPlayMode and p ~= nil and isCutsceneBlockingPlay(p) -- 381
	local allowDepth = p ~= nil and p.room.depth ~= nil -- 383
	local cart = p ~= nil and p.room.cart or nil -- 384
	local cartNearby = p ~= nil and cart ~= nil and not p.cartDocked and cart.bodyW > 0 and (p.gripping or p:cartHandleInReach()) -- 385
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and (p.room.key == "village" or p.room.key == "tutorial") and p.hasBottle and not p.passed -- 387
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower") -- 388
	local gateWait = isPlayMode and p ~= nil and p.phase == "gate-wait" -- 389
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not gateWait and not p.gripping and not cutsceneBlocking and not modal and p.escort.state ~= "calming" -- 390
	local buttons = {} -- 393
	local rectZones = {} -- 394
	local pGeom = isPortrait and pDel ~= nil and pDel:computeStickGeom( -- 396
		vp, -- 397
		ovW, -- 397
		safeL, -- 397
		safeB, -- 397
		sc -- 397
	) or nil -- 397
	local stickMaxR = pGeom ~= nil and pGeom.stickMaxR or STICK_BASE_R_LANDSCAPE * sc -- 399
	local landStickX = leftMatteOv > 24 and math.max( -- 401
		safeL + 92 * sc, -- 402
		math.min(safeL + 126 * sc, leftMatteOv * 0.55 + 48 * sc) -- 402
	) or safeL + 126 * sc -- 402
	local landStickY = botMatteOv > 2 and math.max(safeB + 112 * sc, stageBotOv + 66 * sc) or safeB + 126 * sc -- 404
	local stickDefaultX = pGeom ~= nil and pGeom.stickDefaultX or landStickX -- 407
	local stickDefaultY = pGeom ~= nil and pGeom.stickDefaultY or landStickY -- 408
	local stickZoneMaxX = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxX or ovW * 0.46) -- 409
	local stickZoneMaxY = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxY or ovH - 110) -- 410
	local bottleCancelCenter = {x = ovW - safeR - 106 * sc, y = safeB + 124 * sc, r = 44 * sc} -- 412
	local fireCancelCenter = isPortrait and ({ -- 413
		x = ovW * 0.5, -- 414
		y = math.max(safeB + 40 * sc, deckHOv - 38 * sc), -- 414
		r = 34 * sc -- 414
	}) or ({x = ovW - safeR - 278 * sc, y = safeB + 236 * sc, r = 38 * sc}) -- 414
	if overlayActive then -- 414
		if isPortrait and pDel ~= nil then -- 414
			pDel:pushTopButtons( -- 420
				buttons, -- 421
				vp, -- 421
				ovW, -- 421
				ovH, -- 421
				safeR, -- 421
				gameplayActive, -- 421
				p, -- 421
				params.isMuted, -- 422
				params.isFullscreen, -- 422
				params.canToggleFullscreen -- 422
			) -- 422
		elseif isPlayMode and not modal then -- 422
			local px = rightMatteOv - safeR >= 100 and math.max(stageRightOv + 4, ovW - safeR - 102) or ovW - safeR - 112 -- 425
			local py = ovH - safeT - 66 -- 428
			if topMatteOv >= 64 then -- 428
				py = math.max( -- 431
					stageTopOv + 8, -- 431
					math.min( -- 431
						ovH - safeT - 48, -- 431
						stageTopOv + math.max(10, (topMatteOv - 42) * 0.35) -- 431
					) -- 431
				) -- 431
			elseif topMatteOv > 2 then -- 431
				py = stageTopOv - math.max(0, safeT - topMatteOv) - 58 -- 434
			end -- 434
			buttons[#buttons + 1] = { -- 436
				id = "pause", -- 437
				x = px + 46, -- 438
				y = py + 21, -- 439
				r = 28, -- 440
				shape = "pill", -- 441
				rect = Rect(px, py, 94, 42), -- 442
				label = "暂歇", -- 443
				accent = "silk", -- 444
				active = false, -- 445
				highlighted = false, -- 446
				progress = 0, -- 447
				dimmed = false -- 448
			} -- 448
			if params.showWebTopPills then -- 448
				local mw = 58 -- 451
				local mx = px - mw - 10 -- 452
				buttons[#buttons + 1] = { -- 453
					id = "mute", -- 454
					x = mx + mw * 0.5, -- 455
					y = py + 21, -- 456
					r = 22, -- 457
					shape = "pill", -- 458
					rect = Rect(mx, py + 4, mw, 34), -- 459
					label = params.isMuted and "静音" or "有声", -- 460
					accent = params.isMuted and "rouge" or "cyan", -- 461
					active = params.isMuted, -- 462
					highlighted = false, -- 463
					progress = 0, -- 464
					dimmed = false -- 465
				} -- 465
				if params.canToggleFullscreen then -- 465
					local fw = 58 -- 468
					local fx = mx - fw - 8 -- 469
					buttons[#buttons + 1] = { -- 470
						id = "fullscreen", -- 471
						x = fx + fw * 0.5, -- 472
						y = py + 21, -- 473
						r = 22, -- 474
						shape = "pill", -- 475
						rect = Rect(fx, py + 4, fw, 34), -- 476
						label = params.isFullscreen and "窗口" or "全屏", -- 477
						accent = "silk", -- 478
						active = params.isFullscreen, -- 479
						highlighted = false, -- 480
						progress = 0, -- 481
						dimmed = false -- 482
					} -- 482
				end -- 482
			end -- 482
		end -- 482
	end -- 482
	if isPortrait and pDel ~= nil and overlayActive and params.screen ~= "splash" and (not gameplayActive or isPlayMode and p ~= nil and p.paused) then -- 482
		pDel:pushMenuNavButtons( -- 492
			buttons, -- 492
			vp, -- 492
			ovW, -- 492
			safeL, -- 492
			safeR, -- 492
			safeB -- 492
		) -- 492
	end -- 492
	local prompt -- 496
	local portraitReloadPad -- 497
	if isPlayMode and p ~= nil and not p.paused and not cutsceneBlocking then -- 497
		local function addZone(id, b) -- 499
			rectZones[#rectZones + 1] = { -- 500
				id = id, -- 500
				rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 500
			} -- 500
		end -- 499
		if overlayActive then -- 499
			local quick = params.tutorialQuick -- 507
			if quick ~= nil then -- 507
				addZone("tutorial:reset", quick.reset) -- 509
				addZone("tutorial:skip", quick.skip) -- 510
			end -- 510
			if params.jitTipClose ~= nil then -- 510
				addZone("jit:dismiss", params.jitTipClose) -- 513
			end -- 513
		end -- 513
		if p.reloadOpen and isPortrait and overlayActive and deckHOv >= 168 then -- 513
			local wheel = params.reloadWheelLayout or ({panelCenterX = 940, panelCenterY = 374, cellStep = 66}) -- 519
			local padX = math.max(14, safeL + 12) -- 520
			local btnY = safeB + 32 -- 521
			local btnH = 38 -- 522
			local gridBot = btnY + btnH + 22 -- 523
			local gridTop = deckHOv - 20 -- 524
			local availH = math.max(108, gridTop - gridBot) -- 525
			local step = math.max( -- 526
				46, -- 526
				math.min( -- 526
					72, -- 526
					math.min((ovW - padX * 2 - 44) * 0.44, availH * 0.42) -- 526
				) -- 526
			) -- 526
			local cx = ovW * 0.5 -- 527
			local cy = gridBot + availH * 0.5 -- 528
			local padHalf = step + 34 -- 529
			local padRect = Rect(cx - padHalf, cy - padHalf, padHalf * 2, padHalf * 2) -- 530
			portraitReloadPad = { -- 531
				cx = cx, -- 532
				cy = cy, -- 533
				step = step, -- 534
				wheelCx = wheel.panelCenterX, -- 535
				wheelCy = wheel.panelCenterY, -- 536
				wheelStep = wheel.cellStep, -- 537
				rect = padRect -- 538
			} -- 538
			self.portraitReloadPadVis = { -- 540
				cx = cx, -- 540
				cy = cy, -- 540
				step = step, -- 540
				rect = padRect, -- 540
				path = __TS__ArraySlice(p.reloadPath) -- 540
			} -- 540
			local hasAmmo = p:canUseAmmoPack() -- 542
			local gap = 8 -- 543
			local availW = ovW - padX * 2 -- 544
			local count = hasAmmo and 3 or 2 -- 545
			local bw = (availW - gap * (count - 1)) / count -- 546
			local rReset = Rect(padX, btnY, bw, btnH) -- 547
			local rCancel = Rect(padX + bw + gap, btnY, bw, btnH) -- 548
			rectZones[#rectZones + 1] = {id = "reload:reset", rect = rReset} -- 549
			rectZones[#rectZones + 1] = {id = "reload:cancel", rect = rCancel} -- 550
			local ____self_portraitModalPills_11 = self.portraitModalPills -- 550
			____self_portraitModalPills_11[#____self_portraitModalPills_11 + 1] = { -- 551
				id = "reload:reset", -- 551
				rect = rReset, -- 551
				label = "重画", -- 551
				accent = "rouge", -- 551
				highlighted = #p.reloadPath > 1 -- 551
			} -- 551
			local ____self_portraitModalPills_12 = self.portraitModalPills -- 551
			____self_portraitModalPills_12[#____self_portraitModalPills_12 + 1] = { -- 552
				id = "reload:cancel", -- 552
				rect = rCancel, -- 552
				label = "收起盘面", -- 552
				accent = "silk", -- 552
				highlighted = false -- 552
			} -- 552
			if hasAmmo then -- 552
				local rAmmo = Rect(padX + (bw + gap) * 2, btnY, bw, btnH) -- 554
				rectZones[#rectZones + 1] = {id = "reload:ammo", rect = rAmmo} -- 555
				local ____self_portraitModalPills_13 = self.portraitModalPills -- 555
				____self_portraitModalPills_13[#____self_portraitModalPills_13 + 1] = { -- 556
					id = "reload:ammo", -- 556
					rect = rAmmo, -- 556
					label = "弹包 ×" .. tostring(p.run.inventory.ammo), -- 556
					accent = "amber", -- 556
					highlighted = true -- 556
				} -- 556
			end -- 556
		end -- 556
		if p.craftBench.active and isPortrait and overlayActive and deckHOv >= 168 then -- 556
			local padX = math.max(12, safeL + 10) -- 562
			local gap = 8 -- 563
			local availW = ovW - padX * 2 -- 564
			local btnY = safeB + 32 -- 565
			local btnH = 40 -- 566
			local selIdx = params.craftSelectedIdx or 0 -- 567
			local count = #CRAFT_RECIPES -- 568
			if count > 0 then -- 568
				local cardW = (availW - gap * (count - 1)) / count -- 570
				local cardY = btnY + btnH + 12 -- 571
				local cardH = math.max( -- 572
					76, -- 572
					math.min(138, deckHOv - cardY - 12) -- 572
				) -- 572
				local inv = p.run.inventory -- 573
				local ci = 0 -- 574
				do -- 574
					ci = 0 -- 575
					while ci < count do -- 575
						local rec = CRAFT_RECIPES[ci + 1] -- 576
						local r = Rect(padX + ci * (cardW + gap), cardY, cardW, cardH) -- 577
						rectZones[#rectZones + 1] = { -- 578
							id = "craft:card:" .. tostring(ci), -- 578
							rect = r -- 578
						} -- 578
						local crafted = p.run.story.craftedWeapon == rec.id -- 579
						local equipped = p.equippedWeapon == rec.id -- 580
						local miss = missingMaterials(inv, rec) -- 581
						local canCraft = not crafted and p.run.story.craftedWeapon == "" and #miss == 0 -- 582
						local costParts = {} -- 583
						if (rec.cost.wood or 0) > 0 then -- 583
							costParts[#costParts + 1] = (("木 " .. tostring(inv.wood)) .. "/") .. tostring(rec.cost.wood or 0) -- 584
						end -- 584
						if (rec.cost.bell or 0) > 0 then -- 584
							costParts[#costParts + 1] = (("铃 " .. tostring(inv.bell)) .. "/") .. tostring(rec.cost.bell or 0) -- 585
						end -- 585
						local ____self_portraitCraftCards_14 = self.portraitCraftCards -- 585
						____self_portraitCraftCards_14[#____self_portraitCraftCards_14 + 1] = { -- 586
							idx = ci, -- 587
							rect = r, -- 588
							title = rec.name, -- 589
							sub = rec.enhancedEffect == "light" and "增强 · 灯纹穿透" or "增强 · 铃纹回声", -- 590
							cost = table.concat(costParts, "  "), -- 591
							selected = ci == selIdx, -- 592
							canCraft = canCraft, -- 593
							crafted = crafted, -- 594
							equipped = equipped -- 595
						} -- 595
						ci = ci + 1 -- 575
					end -- 575
				end -- 575
				local selRec = CRAFT_RECIPES[math.max( -- 598
					0, -- 598
					math.min(count - 1, selIdx) -- 598
				) + 1] -- 598
				local selCrafted = p.run.story.craftedWeapon == selRec.id -- 599
				local selEquipped = p.equippedWeapon == selRec.id -- 600
				local selCanCraft = not selCrafted and p.run.story.craftedWeapon == "" and #missingMaterials(inv, selRec) == 0 -- 601
				local confirmW = availW * 0.62 -- 602
				local closeW = availW - confirmW - gap -- 603
				local rConf = Rect(padX, btnY, confirmW, btnH) -- 604
				local rClose = Rect(padX + confirmW + gap, btnY, closeW, btnH) -- 605
				rectZones[#rectZones + 1] = {id = "craft:confirm", rect = rConf} -- 606
				rectZones[#rectZones + 1] = {id = "craft:close", rect = rClose} -- 607
				local confLabel = selEquipped and "已佩此铳" or (selCrafted and "改佩 · " .. selRec.name or (selCanCraft and "确认打造 · " .. selRec.name or "材料不足")) -- 608
				local ____self_portraitModalPills_15 = self.portraitModalPills -- 608
				____self_portraitModalPills_15[#____self_portraitModalPills_15 + 1] = { -- 611
					id = "craft:confirm", -- 612
					rect = rConf, -- 613
					label = confLabel, -- 614
					accent = (selCanCraft or selCrafted and not selEquipped) and "amber" or "silk", -- 615
					highlighted = selCanCraft or selCrafted and not selEquipped -- 616
				} -- 616
				local ____self_portraitModalPills_16 = self.portraitModalPills -- 616
				____self_portraitModalPills_16[#____self_portraitModalPills_16 + 1] = { -- 618
					id = "craft:close", -- 619
					rect = rClose, -- 620
					label = "收起工台", -- 621
					accent = "silk", -- 622
					highlighted = false -- 623
				} -- 623
			end -- 623
		end -- 623
		if not p.reloadOpen and not p.craftBench.active then -- 623
			if not p.escortFailed and not params.ledgerOpen and params.ledgerBox and params.ledgerBox.width > 0 then -- 623
				addZone("ledger:toggle", params.ledgerBox) -- 631
			end -- 631
			if not p.escortFailed and not params.ledgerOpen and #p:getStoryTalentOffers() > 0 and params.talentToggleBox and params.talentToggleBox.width > 0 then -- 631
				addZone("talent:toggle", params.talentToggleBox) -- 635
			end -- 635
			if params.escortDeathBoxes then -- 635
				addZone("escort:retry", params.escortDeathBoxes.retry) -- 638
				addZone("escort:title", params.escortDeathBoxes.title) -- 639
			end -- 639
			do -- 639
				local i = 0 -- 641
				while i < #params.storyTalentBoxes do -- 641
					addZone( -- 642
						"talent:" .. tostring(i), -- 642
						params.storyTalentBoxes[i + 1] -- 642
					) -- 642
					i = i + 1 -- 641
				end -- 641
			end -- 641
			if isPortrait and overlayActive and deckHOv >= 160 then -- 641
				local padX = math.max(12, safeL + 10) -- 645
				local gap = 8 -- 646
				local availW = ovW - padX * 2 -- 647
				if params.ledgerOpen then -- 647
					local bw = math.min(240, availW) -- 649
					local bh = 44 -- 650
					local rClose = Rect( -- 651
						(ovW - bw) * 0.5, -- 651
						safeB + math.max(54, deckHOv * 0.42 - bh * 0.5), -- 651
						bw, -- 651
						bh -- 651
					) -- 651
					rectZones[#rectZones + 1] = {id = "ledger:close", rect = rClose} -- 652
					local ____self_portraitModalPills_17 = self.portraitModalPills -- 652
					____self_portraitModalPills_17[#____self_portraitModalPills_17 + 1] = { -- 653
						id = "ledger:close", -- 653
						rect = rClose, -- 653
						label = "合卷返回", -- 653
						accent = "rouge", -- 653
						highlighted = true -- 653
					} -- 653
				elseif p.escortFailed then -- 653
					local bw = (availW - gap) * 0.5 -- 655
					local bh = 46 -- 656
					local by = safeB + math.max(54, deckHOv * 0.42 - bh * 0.5) -- 657
					local rRetry = Rect(padX, by, bw, bh) -- 658
					local rTitle = Rect(padX + bw + gap, by, bw, bh) -- 659
					rectZones[#rectZones + 1] = {id = "escort:retry", rect = rRetry} -- 660
					rectZones[#rectZones + 1] = {id = "escort:title", rect = rTitle} -- 661
					local ____self_portraitModalPills_18 = self.portraitModalPills -- 661
					____self_portraitModalPills_18[#____self_portraitModalPills_18 + 1] = { -- 662
						id = "escort:retry", -- 662
						rect = rRetry, -- 662
						label = "重整再赴", -- 662
						accent = "amber", -- 662
						highlighted = true -- 662
					} -- 662
					local ____self_portraitModalPills_19 = self.portraitModalPills -- 662
					____self_portraitModalPills_19[#____self_portraitModalPills_19 + 1] = { -- 663
						id = "escort:title", -- 663
						rect = rTitle, -- 663
						label = "返回标题", -- 663
						accent = "silk", -- 663
						highlighted = false -- 663
					} -- 663
				elseif deckHOv >= 180 then -- 663
					local offers = p:getStoryTalentOffers() -- 665
					local count = math.min(#offers, #params.storyTalentBoxes) -- 666
					if count > 0 then -- 666
						local tall = p.talentModalActive -- 668
						local cardW = (availW - gap * (count - 1)) / count -- 669
						local togH = tall and 36 or 0 -- 670
						local cardH = tall and math.max( -- 671
							92, -- 671
							math.min(148, deckHOv - safeB - togH - 54) -- 671
						) or 48 -- 671
						local cardY = deckHOv - cardH - 10 -- 672
						do -- 672
							local ti = 0 -- 673
							while ti < count do -- 673
								local r = Rect(padX + ti * (cardW + gap), cardY, cardW, cardH) -- 674
								rectZones[#rectZones + 1] = { -- 675
									id = "talent:" .. tostring(ti), -- 675
									rect = r -- 675
								} -- 675
								local ____self_portraitTalentCards_20 = self.portraitTalentCards -- 675
								____self_portraitTalentCards_20[#____self_portraitTalentCards_20 + 1] = {slot = ti, id = offers[ti + 1], rect = r, tall = tall} -- 676
								ti = ti + 1 -- 673
							end -- 673
						end -- 673
						if tall then -- 673
							local tw = math.min(168, availW * 0.54) -- 679
							local rTog = Rect( -- 680
								(ovW - tw) * 0.5, -- 680
								math.max(safeB + 30, cardY - togH - 10), -- 680
								tw, -- 680
								togH -- 680
							) -- 680
							rectZones[#rectZones + 1] = {id = "talent:toggle", rect = rTog} -- 681
							local ____self_portraitModalPills_21 = self.portraitModalPills -- 681
							____self_portraitModalPills_21[#____self_portraitModalPills_21 + 1] = { -- 682
								id = "talent:toggle", -- 682
								rect = rTog, -- 682
								label = "收束看地形", -- 682
								accent = "silk", -- 682
								highlighted = false -- 682
							} -- 682
						end -- 682
					end -- 682
				end -- 682
			end -- 682
		end -- 682
	end -- 682
	if isPlayMode and p ~= nil and not modal and not cutsceneBlocking then -- 682
		prompt = deriveWorldPrompt(p) -- 690
		if prompt ~= nil and (string.find(prompt.keyTag, "E", nil, true) or 0) - 1 >= 0 and params.cam ~= nil and params.assistHintsEnabled then -- 690
			local keyW = math.max( -- 693
				24, -- 693
				visualTextWidth(prompt.keyTag, 15) + 16 -- 693
			) -- 693
			local labelW = visualTextWidth(prompt.label, 15) -- 694
			local pillW = keyW + labelW + 24 -- 695
			local padX = math.max(115, pillW * 0.5 + 24) -- 696
			local point = params.cam:worldToScreen(prompt.x, prompt.y) -- 697
			local sxUi = math.max( -- 698
				padX + vp.safeUi.left, -- 698
				math.min(vp.uiW - padX - vp.safeUi.right, point.x / vp.uiScale) -- 698
			) -- 698
			local syUi = math.max( -- 699
				96 + vp.safeUi.bottom, -- 699
				math.min(vp.uiH - 110 - vp.safeUi.top, point.y / vp.uiScale) -- 699
			) -- 699
			local vx = vp.stageX + (sxUi - pillW * 0.5 - 12) * vp.uiScale -- 700
			local vy = vp.stageY + (syUi - 22) * vp.uiScale -- 701
			rectZones[#rectZones + 1] = { -- 702
				id = "worldPrompt", -- 703
				rect = Rect(vx / overlayScale, vy / overlayScale, (pillW + 24) * vp.uiScale / overlayScale, 44 * vp.uiScale / overlayScale) -- 704
			} -- 704
		end -- 704
	end -- 704
	if isPlayMode and p ~= nil and not p.paused and not modal and params.modeLocked == true and not overlayActive and params.hudPauseBox ~= nil and params.hudPauseBox.width > 0 then -- 704
		local b = params.hudPauseBox -- 716
		rectZones[#rectZones + 1] = { -- 717
			id = "emergencyPause", -- 718
			rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale) -- 719
		} -- 719
	end -- 719
	if isPlayMode and p ~= nil and not p.paused and overlayActive and not isPortrait and p.room.key == "tower" and p.phase == "tower-end" and p:towerEndReady() then -- 719
		local cx = ovW * 0.5 -- 730
		local cy = botMatteOv - safeB >= 56 and safeB + (botMatteOv - safeB) * 0.5 or (botMatteOv > 2 and math.max(safeB + 46, stageBotOv + 46) or safeB + 46) -- 731
		buttons[#buttons + 1] = { -- 734
			id = "nav_confirm", -- 735
			x = cx, -- 736
			y = cy, -- 737
			r = 26, -- 738
			shape = "pill", -- 739
			rect = Rect(cx - 88, cy - 22, 176, 44), -- 740
			label = "继续 · 归程", -- 741
			accent = "amber", -- 742
			active = false, -- 743
			highlighted = true, -- 744
			progress = 0, -- 745
			dimmed = false -- 746
		} -- 746
	end -- 746
	if overlayActive and gameplayActive and p ~= nil and not modal and not cutsceneBlocking then -- 746
		local interactMeta = deriveInteractActionMeta( -- 752
			p, -- 752
			prompt or deriveWorldPrompt(p), -- 752
			cartNearby, -- 752
			router.cartGripLatched -- 752
		) -- 752
		local nearLedge = isNearLowLedgeForButton(p) -- 753
		if isPortrait and pDel ~= nil and pGeom ~= nil then -- 753
			bottleCancelCenter = pDel:pushActionButtons( -- 756
				buttons, -- 757
				vp, -- 757
				ovW, -- 757
				safeR, -- 757
				safeB, -- 757
				pGeom, -- 757
				sc, -- 757
				p, -- 758
				isPlayMode, -- 758
				canBottleAim, -- 758
				nearLedge, -- 758
				interactMeta, -- 758
				router -- 758
			) -- 758
			if not p.childMode and not peacefulRoom and not gateWait then -- 758
				local tac = p:getTacticalItemAction() -- 761
				if tac ~= nil then -- 761
					local u = pGeom.unitPortrait * sc -- 763
					local pw = math.floor(76 * u + 0.5) -- 764
					local ph = math.floor(32 * u + 0.5) -- 765
					local rightX = ovW - safeR - math.floor(64 * u + 0.5) -- 766
					local bottomY = math.max( -- 767
						safeB + math.floor(68 * u + 0.5), -- 767
						deckHOv * 0.36 -- 767
					) -- 767
					local tx = rightX - math.floor(166 * u + 0.5) -- 768
					local ty = bottomY + math.floor(56 * u + 0.5) -- 769
					local tr = Rect(tx - pw * 0.5, ty - ph * 0.5, pw, ph) -- 770
					rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr} -- 771
					self.tacticalPill = { -- 772
						rect = tr, -- 773
						label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""), -- 774
						accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber" -- 775
					} -- 775
				end -- 775
			end -- 775
		else -- 775
			local rightX = rightMatteOv > 24 and math.min( -- 780
				ovW - safeR - 72 * sc, -- 781
				math.max(ovW - safeR - 92 * sc, stageRightOv + rightMatteOv * 0.35) -- 781
			) or ovW - safeR - 92 * sc -- 781
			local bottomY = botMatteOv > 2 and math.max(safeB + 96 * sc, stageBotOv + 56 * sc) or safeB + 110 * sc -- 783
			bottleCancelCenter = {x = rightX - 186 * sc, y = bottomY + 126 * sc, r = 42 * sc} -- 786
			fireCancelCenter = {x = rightX - 196 * sc, y = bottomY + 136 * sc, r = 38 * sc} -- 787
			local fireVis = router:getFireStickVisual() -- 788
			local inLowCeiling = isInLowArch(p) -- 789
			if gateWait then -- 789
				local gateBtnY = botMatteOv - safeB >= 112 * sc and safeB + (botMatteOv - safeB) * 0.5 or (botMatteOv > 2 and math.max(safeB + 82 * sc, stageBotOv + 72 * sc) or safeB + 82 * sc) -- 792
				local ____temp_23 = ovW * 0.5 -- 797
				local ____temp_24 = 50 * sc -- 799
				local ____interactMeta_label_25 = interactMeta.label -- 800
				local ____temp_22 -- 801
				if interactMeta.subLabel ~= "" then -- 801
					____temp_22 = interactMeta.subLabel -- 801
				else -- 801
					____temp_22 = "按住不放" -- 801
				end -- 801
				buttons[#buttons + 1] = { -- 795
					id = "interact", -- 796
					x = ____temp_23, -- 797
					y = gateBtnY, -- 798
					r = ____temp_24, -- 799
					label = ____interactMeta_label_25, -- 800
					subLabel = ____temp_22, -- 801
					accent = "amber", -- 802
					active = router:isButtonHeld("interact"), -- 803
					highlighted = true, -- 804
					progress = interactMeta.progress, -- 805
					dimmed = false -- 806
				} -- 806
			elseif not p.childMode then -- 806
				if not peacefulRoom then -- 806
					buttons[#buttons + 1] = { -- 810
						id = "fire", -- 811
						x = rightX, -- 812
						y = bottomY + 12 * sc, -- 813
						r = 44 * sc, -- 814
						label = fireVis.dragging and (fireVis.cancelHover and "松手取消" or "松手射") or "开火", -- 815
						subLabel = fireVis.dragging and "" or "拖瞄", -- 816
						accent = "rouge", -- 817
						active = router:isButtonHeld("fire"), -- 818
						highlighted = p.reloadPendingEffect ~= "", -- 819
						progress = 0, -- 820
						dimmed = p.gripping -- 821
					} -- 821
				end -- 821
				if not peacefulRoom or p.phase ~= "tower-end" then -- 821
					buttons[#buttons + 1] = { -- 825
						id = "jump", -- 826
						x = peacefulRoom and rightX or rightX - 118 * sc, -- 827
						y = peacefulRoom and bottomY + 10 * sc or bottomY - 12 * sc, -- 828
						r = 33 * sc, -- 829
						label = nearLedge and "翻越" or (peacefulRoom and "跳跃" or "翻滚"), -- 830
						accent = "cyan", -- 831
						active = router:isButtonHeld("jump"), -- 832
						highlighted = nearLedge, -- 833
						progress = 0, -- 834
						dimmed = p.gripping -- 835
					} -- 835
				end -- 835
				if not peacefulRoom then -- 835
					buttons[#buttons + 1] = { -- 839
						id = "cover", -- 840
						x = rightX - 122 * sc, -- 841
						y = bottomY + 92 * sc, -- 842
						r = 31 * sc, -- 843
						label = router.coverToggled and "离掩" or "掩体", -- 844
						accent = "cyan", -- 845
						active = router.coverToggled, -- 846
						highlighted = p.coverNear and not router.coverToggled, -- 847
						progress = 0, -- 848
						dimmed = not p.coverNear and not router.coverToggled -- 849
					} -- 849
				end -- 849
				buttons[#buttons + 1] = { -- 852
					id = "interact", -- 853
					x = rightX - 8 * sc, -- 854
					y = bottomY + 126 * sc, -- 855
					r = 36 * sc, -- 856
					label = interactMeta.label, -- 857
					subLabel = interactMeta.subLabel, -- 858
					accent = interactMeta.urgent and "rouge" or "amber", -- 859
					active = router:isButtonHeld("interact"), -- 860
					highlighted = interactMeta.available, -- 861
					progress = interactMeta.progress, -- 862
					dimmed = not interactMeta.available -- 863
				} -- 863
				local ____temp_28 = isPlayMode and not peacefulRoom -- 865
				if ____temp_28 then -- 865
					local ____opt_26 = p.room.campaign -- 865
					____temp_28 = (____opt_26 and ____opt_26.reloadPuzzle) == true -- 865
				end -- 865
				if ____temp_28 and p.reloadPendingEffect == "" and not p.reloadOpen then -- 865
					buttons[#buttons + 1] = { -- 867
						id = "flare", -- 868
						x = rightX - 208 * sc, -- 869
						y = bottomY + 10 * sc, -- 870
						r = 28 * sc, -- 871
						label = "换弹", -- 872
						accent = "amber", -- 873
						active = false, -- 874
						highlighted = false, -- 875
						progress = 0, -- 876
						dimmed = p.gripping -- 877
					} -- 877
				end -- 877
				if isPlayMode and p.archive.artifactOwned then -- 877
					local eq = p.equippedWeapon == "time_shuttler" -- 881
					local aw = 68 * sc -- 882
					local ah = 34 * sc -- 883
					local ax = rightX - 206 * sc -- 884
					local ay = bottomY + 92 * sc -- 885
					buttons[#buttons + 1] = { -- 886
						id = "artifact", -- 887
						x = ax, -- 888
						y = ay, -- 889
						r = 24 * sc, -- 890
						shape = "pill", -- 891
						rect = Rect(ax - aw * 0.5, ay - ah * 0.5, aw, ah), -- 892
						label = eq and "收器" or "穿梭", -- 893
						accent = "amber", -- 894
						active = eq, -- 895
						highlighted = eq, -- 896
						progress = 0, -- 897
						dimmed = false -- 898
					} -- 898
				end -- 898
				if isPlayMode and not peacefulRoom then -- 898
					local tac = p:getTacticalItemAction() -- 903
					if tac ~= nil then -- 903
						local tw = 86 * sc -- 905
						local th = 36 * sc -- 906
						local tx = rightX - 206 * sc -- 907
						local ty = bottomY + 138 * sc -- 908
						local tr = Rect(tx - tw * 0.5, ty - th * 0.5, tw, th) -- 909
						rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr} -- 910
						self.tacticalPill = { -- 911
							rect = tr, -- 912
							label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""), -- 913
							accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber" -- 914
						} -- 914
					end -- 914
				end -- 914
			else -- 914
				buttons[#buttons + 1] = { -- 919
					id = "jump", -- 920
					x = rightX, -- 921
					y = bottomY + 12 * sc, -- 922
					r = 38 * sc, -- 923
					label = "跳跃", -- 924
					accent = "amber", -- 925
					active = router:isButtonHeld("jump"), -- 926
					highlighted = false, -- 927
					progress = 0, -- 928
					dimmed = p.gripping or inLowCeiling -- 929
				} -- 929
				buttons[#buttons + 1] = { -- 931
					id = "crouch", -- 932
					x = rightX - 110 * sc, -- 933
					y = bottomY - 8 * sc, -- 934
					r = 34 * sc, -- 935
					label = router.crouchToggled and "起身" or "蹲伏", -- 936
					accent = "emerald", -- 937
					active = router.crouchToggled or p.player.crouch, -- 938
					highlighted = p.scavChase and not p.player.crouch or router.crouchToggled and not inLowCeiling, -- 939
					progress = 0, -- 940
					dimmed = false -- 941
				} -- 941
				buttons[#buttons + 1] = { -- 943
					id = "cover", -- 944
					x = rightX - 202 * sc, -- 945
					y = bottomY - 14 * sc, -- 946
					r = 29 * sc, -- 947
					label = router.slowToggled and "常步" or "轻步", -- 948
					accent = "silk", -- 949
					active = router.slowToggled, -- 950
					highlighted = false, -- 951
					progress = 0, -- 952
					dimmed = false -- 953
				} -- 953
				buttons[#buttons + 1] = { -- 955
					id = "interact", -- 956
					x = rightX - 10 * sc, -- 957
					y = bottomY + 118 * sc, -- 958
					r = 36 * sc, -- 959
					label = interactMeta.label, -- 960
					subLabel = interactMeta.subLabel, -- 961
					accent = interactMeta.urgent and "rouge" or "amber", -- 962
					active = router:isButtonHeld("interact"), -- 963
					highlighted = interactMeta.available, -- 964
					progress = interactMeta.progress, -- 965
					dimmed = not interactMeta.available -- 966
				} -- 966
				if canBottleAim then -- 966
					buttons[#buttons + 1] = { -- 969
						id = "bottle", -- 970
						x = rightX - 116 * sc, -- 971
						y = bottomY + 98 * sc, -- 972
						r = 38 * sc, -- 973
						label = "投瓶", -- 974
						subLabel = "拖瞄", -- 975
						accent = "amber", -- 976
						active = router:isButtonHeld("bottle"), -- 977
						highlighted = true, -- 978
						progress = math.min(1, p.aimHold / 0.12), -- 979
						dimmed = false -- 980
					} -- 980
				end -- 980
			end -- 980
		end -- 980
	end -- 980
	local enemyTargets -- 988
	if params.enemyTargets ~= nil then -- 988
		enemyTargets = params.enemyTargets -- 990
	elseif canShoot and router.settings.aimAssist and p ~= nil then -- 990
		enemyTargets = collectAimTargets(p, params.cam, vp.stageW, vp.stageH) -- 992
	else -- 992
		enemyTargets = {} -- 994
	end -- 994
	local muzzle = p ~= nil and projectMuzzle(p, params.cam) or nil -- 997
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5 -- 998
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38 -- 999
	local ctx = { -- 1001
		viewport = vp, -- 1002
		overlayScale = overlayScale, -- 1003
		overlayActive = overlayActive, -- 1004
		activeInputMode = params.activeInputMode or "touch", -- 1005
		modeLocked = params.modeLocked == true, -- 1006
		inMenuScreen = params.inMenuScreen == true, -- 1007
		allowAutoGameplayTouch = params.allowAutoGameplayTouch, -- 1008
		allowMouseOnOverlay = params.allowMouseOnOverlay, -- 1009
		modal = modal, -- 1010
		gameplayActive = gameplayActive, -- 1011
		cutsceneBlocking = cutsceneBlocking, -- 1012
		childMode = p ~= nil and p.childMode, -- 1013
		allowDepth = allowDepth, -- 1014
		canShoot = canShoot, -- 1015
		canBottleAim = canBottleAim, -- 1016
		cartNearby = cartNearby, -- 1017
		cartGripping = p ~= nil and p.gripping, -- 1018
		cartUsesToggle = p ~= nil and p.room.key == "c2-granary", -- 1019
		coverNear = p ~= nil and p.coverNear, -- 1020
		playerRolling = p ~= nil and p.player.rollT > 0, -- 1021
		inLowArch = p ~= nil and isInLowArch(p), -- 1022
		inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end", -- 1023
		playerFacing = p ~= nil and p.player.facing or 1, -- 1024
		playerScreenX = playerScreenX, -- 1025
		playerScreenY = playerScreenY, -- 1026
		enemyTargets = enemyTargets, -- 1027
		stickZoneMaxX = stickZoneMaxX, -- 1028
		stickZoneMaxY = stickZoneMaxY, -- 1029
		stickDefaultX = stickDefaultX, -- 1030
		stickDefaultY = stickDefaultY, -- 1031
		stickMaxR = stickMaxR, -- 1032
		stickFixedOrigin = isPortrait, -- 1033
		buttons = buttons, -- 1034
		rectZones = rectZones, -- 1035
		bottleCancelCenter = bottleCancelCenter, -- 1036
		fireCancelCenter = fireCancelCenter, -- 1037
		portraitReloadPad = portraitReloadPad -- 1038
	} -- 1038
	self.lastContext = ctx -- 1041
	router:setFrameContext(ctx, params.dt) -- 1042
	return ctx -- 1043
end -- 340
function TouchControls.prototype.render(self, router) -- 1046
	local ctx = self.lastContext -- 1047
	local pDel = self.portraitDelegate -- 1048
	local portraitVisible = pDel ~= nil and ctx ~= nil and ctx.viewport.isPortrait -- 1049
	local visible = ctx ~= nil and (ctx.overlayActive or portraitVisible) -- 1050
	if not visible then -- 1050
		if not self.hasDrawn then -- 1050
			return -- 1054
		end -- 1054
		local ____opt_33 = self.deckDraw -- 1054
		if ____opt_33 ~= nil then -- 1054
			____opt_33:clear() -- 1056
		end -- 1056
		self.padDraw:clear() -- 1057
		self.padInkDraw:clear() -- 1058
		self.padGlow:clear() -- 1059
		self.padArt:beginFrame() -- 1060
		self.padArt:endFrame() -- 1061
		self.texts:hideAll() -- 1062
		self.hasDrawn = false -- 1063
		return -- 1064
	end -- 1064
	self.hasDrawn = true -- 1067
	local ____opt_35 = self.deckDraw -- 1067
	if ____opt_35 ~= nil then -- 1067
		____opt_35:clear() -- 1068
	end -- 1068
	self.padDraw:clear() -- 1069
	self.padInkDraw:clear() -- 1070
	self.padGlow:clear() -- 1071
	self.padArt:beginFrame() -- 1072
	self.texts:beginFrame() -- 1073
	local vp = ctx.viewport -- 1075
	local sc = math.max(0.25, ctx.overlayScale) -- 1076
	self.overlayRoot.scaleX = sc -- 1077
	self.overlayRoot.scaleY = sc -- 1078
	local ovW = vp.fullW / sc -- 1080
	local ovH = vp.fullH / sc -- 1081
	local baseAlpha = router.settings.touchOpacity -- 1082
	if portraitVisible and pDel ~= nil and self.deckDraw ~= nil then -- 1082
		pDel:drawFrame( -- 1085
			self.deckDraw, -- 1085
			self.padInkDraw, -- 1085
			self.texts, -- 1085
			ctx, -- 1085
			self.lastPlay, -- 1085
			ovW, -- 1085
			ovH -- 1085
		) -- 1085
	end -- 1085
	if not ctx.overlayActive then -- 1085
		self.padArt:endFrame() -- 1089
		self.texts:endFrame() -- 1090
		return -- 1091
	end -- 1091
	if portraitVisible and ctx.cutsceneBlocking and ctx.inTowerEnd and not ctx.modal and self.lastPlay ~= nil and self.lastPlay:towerEndReady() then -- 1091
		local deckTopPx = vp.portraitUi and vp.controlDeckTop > 0 and vp.controlDeckTop or vp.deckH -- 1097
		local rx = ovW * 0.5 -- 1098
		local ry = math.max(vp.safe.bottom / sc + 54, deckTopPx / sc * 0.5) -- 1099
		drawSilkVeil( -- 1100
			self.padDraw, -- 1100
			self.padArt, -- 1100
			"touch_restart_veil", -- 1100
			rx, -- 1100
			ry, -- 1100
			230, -- 1100
			36, -- 1100
			PALETTE.inkWash, -- 1100
			0.78 * baseAlpha, -- 1100
			1 -- 1100
		) -- 1100
		drawHairline( -- 1101
			self.padInkDraw, -- 1101
			self.padArt, -- 1101
			"touch_restart_line", -- 1101
			rx, -- 1101
			ry + 16, -- 1101
			180, -- 1101
			PALETTE.amber, -- 1101
			0.52 * baseAlpha, -- 1101
			true, -- 1101
			2 -- 1101
		) -- 1101
		self.texts:put( -- 1102
			"xs", -- 1102
			"轻触屏幕再次启程", -- 1102
			rx, -- 1102
			ry, -- 1102
			toColor(PALETTE.amberCore), -- 1102
			0.5, -- 1102
			0.5, -- 1102
			"Center", -- 1102
			1.6, -- 1102
			0.94, -- 1102
			0.08 -- 1102
		) -- 1102
	end -- 1102
	if ctx.gameplayActive and not ctx.modal and not ctx.cutsceneBlocking and ctx.stickZoneMaxX > 0 then -- 1102
		self:drawStick(router, ctx, baseAlpha) -- 1106
	end -- 1106
	self:drawPortraitStoryTalentCards(baseAlpha) -- 1109
	self:drawPortraitReloadPad(baseAlpha) -- 1110
	self:drawPortraitCraftCards(baseAlpha) -- 1111
	self:drawPortraitModalPills(baseAlpha) -- 1112
	self:drawTacticalPill(baseAlpha) -- 1113
	self:drawButtons(router, ctx, baseAlpha) -- 1114
	local bottleDrag = router:getBottleDragVisual() -- 1116
	local fireDrag = router:getFireStickVisual() -- 1117
	local showCancel = bottleDrag.active or fireDrag.dragging or fireDrag.stageAiming -- 1118
	if showCancel then -- 1118
		local cx = bottleDrag.active and bottleDrag.cancelX or fireDrag.cancelX -- 1120
		local cy = bottleDrag.active and bottleDrag.cancelY or fireDrag.cancelY -- 1121
		local cr = bottleDrag.active and bottleDrag.cancelR or fireDrag.cancelR -- 1122
		local ____bottleDrag_active_37 -- 1123
		if bottleDrag.active then -- 1123
			____bottleDrag_active_37 = bottleDrag.cancelHover -- 1123
		else -- 1123
			____bottleDrag_active_37 = fireDrag.cancelHover -- 1123
		end -- 1123
		local hot = ____bottleDrag_active_37 -- 1123
		fillCirclePoly( -- 1124
			self.padDraw, -- 1125
			cx, -- 1126
			cy, -- 1127
			cr, -- 1128
			toColor(hot and PALETTE.crimsonDeep or PALETTE.inkWash, hot and 225 or 175), -- 1129
			0, -- 1130
			nil, -- 1131
			22 -- 1132
		) -- 1132
		drawRingArc( -- 1134
			self.padInkDraw, -- 1134
			cx, -- 1134
			cy, -- 1134
			cr, -- 1134
			0, -- 1134
			TWO_PI, -- 1134
			hot and 2.2 or 1.3, -- 1134
			toColor(hot and PALETTE.crimsonCore or PALETTE.rouge, hot and 245 or 185), -- 1134
			22 -- 1134
		) -- 1134
		self.texts:put( -- 1135
			"xs", -- 1135
			hot and "松手取消" or "拖此取消", -- 1135
			cx, -- 1135
			cy, -- 1135
			toColor(hot and PALETTE.crimsonCore or PALETTE.textBright), -- 1135
			0.5, -- 1135
			0.5, -- 1135
			"Center", -- 1135
			0.8, -- 1135
			0.96, -- 1135
			0.08 -- 1135
		) -- 1135
	end -- 1135
	self.padArt:endFrame() -- 1138
	self.texts:endFrame() -- 1139
end -- 1046
function TouchControls.prototype.drawStick(self, router, ctx, baseAlpha) -- 1142
	local stick = router:getStickVisual() -- 1143
	local stickAlpha = stick.active and math.min(1, baseAlpha + 0.16) or (ctx.viewport.isPortrait and math.min(0.95, baseAlpha * 0.92) or baseAlpha * 0.72) -- 1144
	local ringCol = stick.active and PALETTE.textBright or PALETTE.silkDim -- 1147
	fillCirclePoly( -- 1149
		self.padDraw, -- 1150
		stick.originX, -- 1151
		stick.originY, -- 1152
		stick.radius, -- 1153
		toColor(PALETTE.inkWash, (stick.active and 118 or 78) * stickAlpha), -- 1154
		0, -- 1155
		nil, -- 1156
		28 -- 1157
	) -- 1157
	drawRingArc( -- 1159
		self.padInkDraw, -- 1159
		stick.originX, -- 1159
		stick.originY, -- 1159
		stick.radius, -- 1159
		0, -- 1159
		TWO_PI, -- 1159
		stick.active and 1.5 or 1, -- 1159
		toColor(ringCol, 168 * stickAlpha), -- 1159
		28 -- 1159
	) -- 1159
	if stick.allowDepth then -- 1159
		local dOff = stick.radius - 10 -- 1162
		self.padInkDraw:drawDot( -- 1163
			Vec2(stick.originX, stick.originY + dOff), -- 1163
			2.1, -- 1163
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 1163
		) -- 1163
		self.padInkDraw:drawDot( -- 1164
			Vec2(stick.originX, stick.originY - dOff), -- 1164
			2.1, -- 1164
			toColor(PALETTE.cyan, 155 * stickAlpha) -- 1164
		) -- 1164
		self.padInkDraw:drawDot( -- 1165
			Vec2(stick.originX - dOff, stick.originY), -- 1165
			2.1, -- 1165
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 1165
		) -- 1165
		self.padInkDraw:drawDot( -- 1166
			Vec2(stick.originX + dOff, stick.originY), -- 1166
			2.1, -- 1166
			toColor(PALETTE.silkLine, 145 * stickAlpha) -- 1166
		) -- 1166
	end -- 1166
	if ctx.childMode then -- 1166
		drawRingArc( -- 1169
			self.padInkDraw, -- 1170
			stick.originX, -- 1171
			stick.originY, -- 1172
			stick.radius * 0.64, -- 1173
			0, -- 1174
			TWO_PI, -- 1175
			0.95, -- 1176
			toColor(stick.slowZone and PALETTE.emerald or PALETTE.silkDim, (stick.slowZone and 220 or 105) * stickAlpha), -- 1177
			20 -- 1178
		) -- 1178
	end -- 1178
	local knobR = math.max(16, stick.radius * 0.36) -- 1182
	local knobAccent = stick.slowZone and PALETTE.emerald or (ctx.childMode and PALETTE.amber or PALETTE.cyan) -- 1183
	if stick.active then -- 1183
		fillRadialGlow( -- 1185
			self.padGlow, -- 1185
			stick.knobX, -- 1185
			stick.knobY, -- 1185
			knobR * 1.45, -- 1185
			knobR * 1.45, -- 1185
			toColor(knobAccent, 48 * stickAlpha), -- 1185
			Color(0, 0, 0, 0), -- 1185
			12 -- 1185
		) -- 1185
	end -- 1185
	fillCirclePoly( -- 1187
		self.padDraw, -- 1188
		stick.knobX, -- 1189
		stick.knobY, -- 1190
		knobR, -- 1191
		toColor(PALETTE.panelBgDeep, (stick.active and 215 or 155) * stickAlpha), -- 1192
		1.3, -- 1193
		toColor(stick.active and knobAccent or PALETTE.silkLine, 210 * stickAlpha), -- 1194
		22 -- 1195
	) -- 1195
	drawBlossomDot( -- 1197
		self.padInkDraw, -- 1197
		self.padArt, -- 1197
		"touch_stick_dot", -- 1197
		stick.knobX, -- 1197
		stick.knobY, -- 1197
		stick.active and 11 or 7, -- 1197
		knobAccent, -- 1197
		0.85 * stickAlpha, -- 1197
		4 -- 1197
	) -- 1197
	if stick.slowZone then -- 1197
		self.texts:put( -- 1199
			"xs", -- 1199
			"轻步", -- 1199
			stick.originX, -- 1199
			stick.originY + stick.radius + 14, -- 1199
			toColor(PALETTE.emerald), -- 1199
			0.5, -- 1199
			0.5, -- 1199
			"Center", -- 1199
			1, -- 1199
			0.9, -- 1199
			0.08 -- 1199
		) -- 1199
	end -- 1199
end -- 1142
function TouchControls.prototype.drawButtons(self, router, ctx, baseAlpha) -- 1203
	local bottleDrag = router:getBottleDragVisual() -- 1204
	local fireStick = router:getFireStickVisual() -- 1205
	local fontKind = ctx.viewport.isPortrait and "xs" or "sm" -- 1206
	local i = 0 -- 1208
	do -- 1208
		i = 0 -- 1209
		while i < #ctx.buttons do -- 1209
			do -- 1209
				local b = ctx.buttons[i + 1] -- 1210
				local bAlpha = baseAlpha * (b.dimmed and 0.42 or ((b.active or b.highlighted) and 1 or 0.84)) -- 1211
				if bottleDrag.active and b.id ~= "bottle" and b.shape ~= "pill" then -- 1211
					bAlpha = bAlpha * 0.25 -- 1213
				end -- 1213
				local col = accentPalette(b.accent) -- 1215
				local core = accentCore(b.accent) -- 1216
				local breathe = b.highlighted and 0.86 + 0.14 * math.sin(self.time * 4.2) or 1 -- 1217
				if b.shape == "pill" and b.rect ~= nil then -- 1217
					local r = b.rect -- 1220
					local fillCol = b.active and toColor(col, 110 * bAlpha) or toColor(PALETTE.inkWash, 175 * bAlpha) -- 1221
					self.padDraw:drawRoundedRect( -- 1224
						r, -- 1225
						6, -- 1226
						fillCol, -- 1227
						b.active and 1.4 or 1, -- 1228
						toColor((b.active or b.highlighted) and col or PALETTE.silkLine, 200 * bAlpha) -- 1229
					) -- 1229
					if b.id == "pause" and not ctx.viewport.isPortrait then -- 1229
						local icX = r.x + 22 -- 1232
						local icY = r.y + r.height * 0.5 -- 1233
						drawRingArc( -- 1234
							self.padInkDraw, -- 1234
							icX, -- 1234
							icY, -- 1234
							9, -- 1234
							0, -- 1234
							TWO_PI, -- 1234
							1, -- 1234
							toColor(PALETTE.silkLine, 175 * bAlpha), -- 1234
							16 -- 1234
						) -- 1234
						self.padInkDraw:drawSegment( -- 1235
							Vec2(icX - 2.6, icY - 3.6), -- 1235
							Vec2(icX - 2.6, icY + 3.6), -- 1235
							1.5, -- 1235
							toColor(PALETTE.textBright, 225 * bAlpha) -- 1235
						) -- 1235
						self.padInkDraw:drawSegment( -- 1236
							Vec2(icX + 2.6, icY - 3.6), -- 1236
							Vec2(icX + 2.6, icY + 3.6), -- 1236
							1.5, -- 1236
							toColor(PALETTE.textBright, 225 * bAlpha) -- 1236
						) -- 1236
						self.texts:put( -- 1237
							"xs", -- 1237
							b.label, -- 1237
							r.x + r.width * 0.5 + 10, -- 1237
							icY, -- 1237
							toColor(PALETTE.textBright), -- 1237
							0.5, -- 1237
							0.5, -- 1237
							"Center", -- 1237
							1, -- 1237
							0.94 * bAlpha, -- 1237
							0.08 -- 1237
						) -- 1237
					else -- 1237
						if b.toggle and b.active then -- 1237
							drawDiamond( -- 1240
								self.padInkDraw, -- 1240
								r.x + 11, -- 1240
								r.y + r.height * 0.5, -- 1240
								3.8, -- 1240
								3.8, -- 1240
								toColor(col, 235) -- 1240
							) -- 1240
						end -- 1240
						self.texts:put( -- 1242
							"xs", -- 1243
							b.label, -- 1244
							r.x + r.width * 0.5 + (b.toggle and b.active and 4 or 0), -- 1245
							r.y + r.height * 0.5, -- 1246
							toColor(b.active and core or PALETTE.textBright), -- 1247
							0.5, -- 1248
							0.5, -- 1249
							"Center", -- 1250
							0.6, -- 1251
							math.min(1, bAlpha + 0.08), -- 1252
							0.08 -- 1253
						) -- 1253
					end -- 1253
					goto __continue129 -- 1256
				end -- 1256
				if b.active or b.highlighted then -- 1256
					fillRadialGlow( -- 1260
						self.padGlow, -- 1261
						b.x, -- 1262
						b.y, -- 1263
						b.r * 1.38, -- 1264
						b.r * 1.38, -- 1265
						toColor(col, (b.active and 64 or 36) * bAlpha * breathe), -- 1266
						Color(col.r, col.g, col.b, 0), -- 1267
						12 -- 1268
					) -- 1268
				end -- 1268
				fillCirclePoly( -- 1272
					self.padDraw, -- 1273
					b.x, -- 1274
					b.y, -- 1275
					b.r, -- 1276
					toColor(b.active and PALETTE.inkWarm or PALETTE.inkWash, (b.active and 195 or 142) * bAlpha), -- 1277
					0, -- 1278
					nil, -- 1279
					24 -- 1280
				) -- 1280
				drawRingArc( -- 1282
					self.padInkDraw, -- 1283
					b.x, -- 1284
					b.y, -- 1285
					b.r, -- 1286
					0, -- 1287
					TWO_PI, -- 1288
					b.active and 2 or (b.highlighted and 1.5 or 1.05), -- 1289
					toColor((b.active or b.highlighted) and col or PALETTE.silkDim, (b.active and 235 or 185) * bAlpha), -- 1290
					24 -- 1291
				) -- 1291
				drawRingArc( -- 1293
					self.padInkDraw, -- 1294
					b.x, -- 1295
					b.y, -- 1296
					b.r - 4.2, -- 1297
					0, -- 1298
					TWO_PI, -- 1299
					0.7, -- 1300
					toColor(PALETTE.silkLine, (b.active and 110 or 52) * bAlpha), -- 1301
					20 -- 1302
				) -- 1302
				if b.progress > 0.02 then -- 1302
					drawRingArc( -- 1306
						self.padInkDraw, -- 1307
						b.x, -- 1308
						b.y, -- 1309
						b.r + 4, -- 1310
						HALF_PI, -- 1311
						-TWO_PI * math.min(1, b.progress), -- 1312
						2.6, -- 1313
						toColor(PALETTE.amberCore, 240), -- 1314
						28 -- 1315
					) -- 1315
				end -- 1315
				local hasSub = b.subLabel ~= nil and b.subLabel ~= "" -- 1319
				self.texts:put( -- 1320
					fontKind, -- 1321
					b.label, -- 1322
					b.x, -- 1323
					hasSub and b.y + 6 or b.y, -- 1324
					toColor(b.active and core or (b.dimmed and PALETTE.textDim or PALETTE.textBright)), -- 1325
					0.5, -- 1326
					0.5, -- 1327
					"Center", -- 1328
					0.6, -- 1329
					bAlpha, -- 1330
					0.08 -- 1331
				) -- 1331
				if hasSub and b.subLabel ~= nil then -- 1331
					self.texts:put( -- 1334
						"xs", -- 1335
						b.subLabel, -- 1336
						b.x, -- 1337
						b.y - (ctx.viewport.isPortrait and 11 or 14), -- 1338
						toColor(b.active and core or PALETTE.textDim), -- 1339
						0.5, -- 1340
						0.5, -- 1341
						"Center", -- 1342
						0.4, -- 1343
						bAlpha * 0.85, -- 1344
						0.06 -- 1345
					) -- 1345
				end -- 1345
				if b.id == "fire" and fireStick.active and fireStick.dragging then -- 1345
					self.padInkDraw:drawSegment( -- 1350
						Vec2(fireStick.originX, fireStick.originY), -- 1350
						Vec2(fireStick.knobX, fireStick.knobY), -- 1350
						1.4, -- 1350
						toColor(PALETTE.rouge, 190) -- 1350
					) -- 1350
					fillCirclePoly( -- 1351
						self.padDraw, -- 1351
						fireStick.knobX, -- 1351
						fireStick.knobY, -- 1351
						12, -- 1351
						toColor(PALETTE.rouge, 210), -- 1351
						1.2, -- 1351
						toColor(PALETTE.crimsonCore, 240), -- 1351
						16 -- 1351
					) -- 1351
				end -- 1351
			end -- 1351
			::__continue129:: -- 1351
			i = i + 1 -- 1209
		end -- 1209
	end -- 1209
end -- 1203
function TouchControls.prototype.drawPortraitStoryTalentCards(self, alpha) -- 1356
	local i = 0 -- 1357
	do -- 1357
		i = 0 -- 1358
		while i < #self.portraitTalentCards do -- 1358
			local card = self.portraitTalentCards[i + 1] -- 1359
			local meta = resolveTalentVisual(card.id) -- 1360
			local catalog = TALENT_CATALOG[card.id] -- 1361
			local r = card.rect -- 1362
			local cx = r.x + r.width * 0.5 -- 1363
			local cy = r.y + r.height * 0.5 -- 1364
			self.padDraw:drawRoundedRect( -- 1365
				r, -- 1366
				6, -- 1367
				toColor( -- 1368
					PALETTE.panelBgDeep, -- 1368
					math.floor(236 * alpha + 0.5) -- 1368
				), -- 1368
				1.3, -- 1369
				toColor( -- 1370
					meta.accent, -- 1370
					math.floor(220 * alpha + 0.5) -- 1370
				) -- 1370
			) -- 1370
			if card.tall then -- 1370
				local topY = r.y + r.height - 20 -- 1373
				drawTalentGlyph( -- 1374
					self.padInkDraw, -- 1374
					r.x + 17, -- 1374
					topY, -- 1374
					8.5, -- 1374
					card.id, -- 1374
					meta.accent, -- 1374
					math.min(1, alpha + 0.1), -- 1374
					meta.accentCore -- 1374
				) -- 1374
				self.texts:put( -- 1375
					"xs", -- 1376
					(meta.title .. "·") .. meta.category, -- 1377
					r.x + 30, -- 1378
					topY, -- 1379
					toColor(PALETTE.textBright), -- 1380
					0, -- 1381
					0.5, -- 1382
					"Left", -- 1383
					0.4, -- 1384
					math.min(1, alpha + 0.14), -- 1385
					0.06 -- 1386
				) -- 1386
				local desc = catalog and catalog.shortDesc or (talentNames[card.id] or "行军备策") -- 1388
				self.texts:put( -- 1389
					"xs", -- 1390
					desc, -- 1391
					cx, -- 1392
					cy + 2, -- 1393
					toColor(meta.accentCore), -- 1394
					0.5, -- 1395
					0.5, -- 1396
					"Center", -- 1397
					0.2, -- 1398
					math.min(1, alpha + 0.1), -- 1399
					0.05 -- 1400
				) -- 1400
				self.texts:put( -- 1402
					"xs", -- 1403
					"轻触落印", -- 1404
					cx, -- 1405
					r.y + 16, -- 1406
					toColor(PALETTE.amberCore), -- 1407
					0.5, -- 1408
					0.5, -- 1409
					"Center", -- 1410
					0.6, -- 1411
					math.min(1, alpha + 0.12), -- 1412
					0.06 -- 1413
				) -- 1413
			else -- 1413
				drawTalentGlyph( -- 1416
					self.padInkDraw, -- 1416
					r.x + 17, -- 1416
					cy, -- 1416
					8.5, -- 1416
					card.id, -- 1416
					meta.accent, -- 1416
					math.min(1, alpha + 0.1), -- 1416
					meta.accentCore -- 1416
				) -- 1416
				self.texts:put( -- 1417
					"xs", -- 1418
					meta.title .. " · 落印", -- 1419
					r.x + 31, -- 1420
					cy, -- 1421
					toColor(meta.accentCore), -- 1422
					0, -- 1423
					0.5, -- 1424
					"Left", -- 1425
					0.4, -- 1426
					math.min(1, alpha + 0.12), -- 1427
					0.08 -- 1428
				) -- 1428
			end -- 1428
			i = i + 1 -- 1358
		end -- 1358
	end -- 1358
end -- 1356
function TouchControls.prototype.drawPortraitReloadPad(self, alpha) -- 1434
	local pad = self.portraitReloadPadVis -- 1435
	if pad == nil then -- 1435
		return -- 1436
	end -- 1436
	self.padDraw:drawRoundedRect( -- 1437
		pad.rect, -- 1438
		10, -- 1439
		toColor( -- 1440
			PALETTE.inkWash, -- 1440
			math.floor(218 * alpha + 0.5) -- 1440
		), -- 1440
		1.2, -- 1441
		toColor( -- 1442
			PALETTE.amberDim, -- 1442
			math.floor(190 * alpha + 0.5) -- 1442
		) -- 1442
	) -- 1442
	local function nodePos(idx) -- 1444
		local col = idx % 3 -- 1445
		local row = math.floor(idx / 3) -- 1446
		return {x = pad.cx + (col - 1) * pad.step, y = pad.cy + (row - 1) * pad.step} -- 1447
	end -- 1444
	local i = 0 -- 1449
	do -- 1449
		i = 0 -- 1450
		while i < 3 do -- 1450
			local hA = nodePos(i * 3) -- 1451
			local hB = nodePos(i * 3 + 2) -- 1452
			self.padInkDraw:drawSegment( -- 1453
				Vec2(hA.x, hA.y), -- 1453
				Vec2(hB.x, hB.y), -- 1453
				0.9, -- 1453
				toColor(PALETTE.silkDim, 110 * alpha) -- 1453
			) -- 1453
			local vA = nodePos(i) -- 1454
			local vB = nodePos(6 + i) -- 1455
			self.padInkDraw:drawSegment( -- 1456
				Vec2(vA.x, vA.y), -- 1456
				Vec2(vB.x, vB.y), -- 1456
				0.9, -- 1456
				toColor(PALETTE.silkDim, 110 * alpha) -- 1456
			) -- 1456
			i = i + 1 -- 1450
		end -- 1450
	end -- 1450
	do -- 1450
		i = 0 -- 1458
		while i < #pad.path - 1 do -- 1458
			local a = nodePos(pad.path[i + 1]) -- 1459
			local b = nodePos(pad.path[i + 1 + 1]) -- 1460
			self.padInkDraw:drawSegment( -- 1461
				Vec2(a.x, a.y), -- 1461
				Vec2(b.x, b.y), -- 1461
				3.4, -- 1461
				toColor(PALETTE.amberCore, 235 * alpha) -- 1461
			) -- 1461
			i = i + 1 -- 1458
		end -- 1458
	end -- 1458
	do -- 1458
		i = 0 -- 1463
		while i < 9 do -- 1463
			local pt = nodePos(i) -- 1464
			local inPath = __TS__ArrayIndexOf(pad.path, i) >= 0 -- 1465
			local isStart = i == 0 -- 1466
			local isTarget = i == 8 -- 1467
			local isBell = i == 4 -- 1468
			local isLamp = i == 2 -- 1469
			local r = (isStart or isTarget or isBell or isLamp) and 16 or 11 -- 1470
			local col = isBell and PALETTE.rouge or (isLamp and PALETTE.amberCore or (isTarget and PALETTE.cyanCore or PALETTE.textBright)) -- 1471
			fillCirclePoly( -- 1472
				self.padDraw, -- 1473
				pt.x, -- 1474
				pt.y, -- 1475
				r, -- 1476
				toColor(inPath and col or PALETTE.panelBgDeep, (inPath and 215 or 180) * alpha), -- 1477
				1.4, -- 1478
				toColor(col, (inPath and 245 or 170) * alpha), -- 1479
				16 -- 1480
			) -- 1480
			local tag = isStart and "起" or (isTarget and "终" or (isBell and "铃" or (isLamp and "灯" or ""))) -- 1482
			if tag ~= "" then -- 1482
				self.texts:put( -- 1484
					"xs", -- 1484
					tag, -- 1484
					pt.x, -- 1484
					pt.y, -- 1484
					toColor(inPath and PALETTE.inkVoid or col), -- 1484
					0.5, -- 1484
					0.5, -- 1484
					"Center", -- 1484
					0.4, -- 1484
					0.96, -- 1484
					0.06 -- 1484
				) -- 1484
			end -- 1484
			i = i + 1 -- 1463
		end -- 1463
	end -- 1463
end -- 1434
function TouchControls.prototype.drawPortraitCraftCards(self, alpha) -- 1489
	local i = 0 -- 1490
	do -- 1490
		i = 0 -- 1491
		while i < #self.portraitCraftCards do -- 1491
			local c = self.portraitCraftCards[i + 1] -- 1492
			local r = c.rect -- 1493
			local cx = r.x + r.width * 0.5 -- 1494
			local accent = c.selected and PALETTE.amberCore or (c.canCraft and PALETTE.cyan or PALETTE.silkDim) -- 1495
			self.padDraw:drawRoundedRect( -- 1496
				r, -- 1497
				6, -- 1498
				toColor( -- 1499
					c.selected and PALETTE.inkWarm or PALETTE.panelBgDeep, -- 1499
					math.floor((c.selected and 242 or 216) * alpha + 0.5) -- 1499
				), -- 1499
				c.selected and 1.8 or 1, -- 1500
				toColor( -- 1501
					accent, -- 1501
					math.floor((c.selected and 240 or 165) * alpha + 0.5) -- 1501
				) -- 1501
			) -- 1501
			self.texts:put( -- 1503
				"xs", -- 1503
				c.title, -- 1503
				cx, -- 1503
				r.y + r.height - 18, -- 1503
				toColor(PALETTE.textBright), -- 1503
				0.5, -- 1503
				0.5, -- 1503
				"Center", -- 1503
				0.8, -- 1503
				0.96, -- 1503
				0.06 -- 1503
			) -- 1503
			self.texts:put( -- 1504
				"xs", -- 1504
				c.sub, -- 1504
				cx, -- 1504
				r.y + r.height * 0.5, -- 1504
				toColor(PALETTE.amberCore), -- 1504
				0.5, -- 1504
				0.5, -- 1504
				"Center", -- 1504
				0.4, -- 1504
				0.9, -- 1504
				0.05 -- 1504
			) -- 1504
			local foot = c.equipped and "已佩" or (c.crafted and "已制" or c.cost) -- 1505
			self.texts:put( -- 1506
				"xs", -- 1506
				foot, -- 1506
				cx, -- 1506
				r.y + 18, -- 1506
				toColor((c.canCraft or c.crafted) and PALETTE.emerald or PALETTE.rouge), -- 1506
				0.5, -- 1506
				0.5, -- 1506
				"Center", -- 1506
				0.4, -- 1506
				0.92, -- 1506
				0.05 -- 1506
			) -- 1506
			i = i + 1 -- 1491
		end -- 1491
	end -- 1491
end -- 1489
function TouchControls.prototype.drawPortraitModalPills(self, alpha) -- 1510
	local i = 0 -- 1511
	do -- 1511
		i = 0 -- 1512
		while i < #self.portraitModalPills do -- 1512
			local pill = self.portraitModalPills[i + 1] -- 1513
			local col = accentPalette(pill.accent) -- 1514
			local core = accentCore(pill.accent) -- 1515
			self.padDraw:drawRoundedRect( -- 1516
				pill.rect, -- 1517
				6, -- 1518
				toColor( -- 1519
					pill.highlighted and col or PALETTE.inkWash, -- 1519
					math.floor((pill.highlighted and 168 or 206) * alpha + 0.5) -- 1519
				), -- 1519
				pill.highlighted and 1.4 or 1, -- 1520
				toColor( -- 1521
					pill.highlighted and core or PALETTE.silkLine, -- 1521
					math.floor(220 * alpha + 0.5) -- 1521
				) -- 1521
			) -- 1521
			self.texts:put( -- 1523
				"xs", -- 1524
				pill.label, -- 1525
				pill.rect.x + pill.rect.width * 0.5, -- 1526
				pill.rect.y + pill.rect.height * 0.5, -- 1527
				toColor(pill.highlighted and PALETTE.textBright or PALETTE.textMid), -- 1528
				0.5, -- 1529
				0.5, -- 1530
				"Center", -- 1531
				0.8, -- 1532
				0.96, -- 1533
				0.06 -- 1534
			) -- 1534
			i = i + 1 -- 1512
		end -- 1512
	end -- 1512
end -- 1510
function TouchControls.prototype.drawTacticalPill(self, alpha) -- 1539
	local pill = self.tacticalPill -- 1540
	if pill == nil then -- 1540
		return -- 1541
	end -- 1541
	local col = accentPalette(pill.accent) -- 1542
	local core = accentCore(pill.accent) -- 1543
	self.padDraw:drawRoundedRect( -- 1544
		pill.rect, -- 1545
		7, -- 1546
		toColor( -- 1547
			col, -- 1547
			math.floor(145 * alpha + 0.5) -- 1547
		), -- 1547
		1.3, -- 1548
		toColor( -- 1549
			core, -- 1549
			math.floor(230 * alpha + 0.5) -- 1549
		) -- 1549
	) -- 1549
	self.texts:put( -- 1551
		"xs", -- 1552
		pill.label, -- 1553
		pill.rect.x + pill.rect.width * 0.5, -- 1554
		pill.rect.y + pill.rect.height * 0.5, -- 1555
		toColor(PALETTE.textBright), -- 1556
		0.5, -- 1557
		0.5, -- 1558
		"Center", -- 1559
		0.8, -- 1560
		math.min(1, alpha + 0.14), -- 1561
		0.06 -- 1562
	) -- 1562
end -- 1539
return ____exports -- 1539