-- [ts]: roguelike_ui.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__ArraySlice = ____lualib.__TS__ArraySlice -- 1
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 17
local Color = ____Dora.Color -- 17
local Rect = ____Dora.Rect -- 17
local Vec2 = ____Dora.Vec2 -- 17
local ____run = require("Script.watch.run") -- 19
local mmss = ____run.mmss -- 19
local ____platform = require("Script.watch.platform") -- 22
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS -- 22
local ____target = require("Script.watch.target") -- 31
local getActiveTarget = ____target.getActiveTarget -- 31
local ____reload_wheel = require("Script.watch.fe.ui.reload_wheel") -- 32
local RELOAD_GRID = ____reload_wheel.RELOAD_GRID -- 32
local drawReloadPatternGlyph = ____reload_wheel.drawReloadPatternGlyph -- 32
local ____talent_catalog = require("Script.watch.fe.ui.talent_catalog") -- 33
local PICKUP_ORDER = ____talent_catalog.PICKUP_ORDER -- 34
local deriveMarchTitle = ____talent_catalog.deriveMarchTitle -- 36
local drawBrushArc = ____talent_catalog.drawBrushArc -- 37
local drawPickupGlyph = ____talent_catalog.drawPickupGlyph -- 38
local drawTalentGlyph = ____talent_catalog.drawTalentGlyph -- 39
local pickupMetaOf = ____talent_catalog.pickupMetaOf -- 40
local rankChinese = ____talent_catalog.rankChinese -- 41
local resolveTalentVisual = ____talent_catalog.resolveTalentVisual -- 42
local weaponMetaOf = ____talent_catalog.weaponMetaOf -- 43
local ____theme = require("Script.watch.fe.theme") -- 45
local PALETTE = ____theme.PALETTE -- 46
local drawBlossomDot = ____theme.drawBlossomDot -- 48
local drawDiamond = ____theme.drawDiamond -- 49
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 50
local drawHairline = ____theme.drawHairline -- 51
local drawLoneSeal = ____theme.drawLoneSeal -- 52
local drawMistCurve = ____theme.drawMistCurve -- 53
local drawSilkKeycap = ____theme.drawSilkKeycap -- 54
local drawSilkRibbon = ____theme.drawSilkRibbon -- 55
local drawSilkVeil = ____theme.drawSilkVeil -- 56
local fillRadialGlow = ____theme.fillRadialGlow -- 58
local fillVGradRect = ____theme.fillVGradRect -- 59
local themeOf = ____theme.themeOf -- 60
local toChineseUpper = ____theme.toChineseUpper -- 61
local toColor = ____theme.toColor -- 62
local SEAL_DURATION = 0.24 -- 119
local ABSORB_DURATION = 0.32 -- 120
local SEGMENT_BANNER_DURATION = 1.45 -- 121
local DEATH_RECAP_DURATION = 1.85 -- 122
local AUTO_REEXPAND_IDLE_SEC = 1.25 -- 123
local EXPANDED_FOCUS_SCALE = 0.25 -- 124
local TWO_PI = math.pi * 2 -- 125
local function clamp(v, lo, hi) -- 127
	return v < lo and lo or (v > hi and hi or v) -- 128
end -- 127
local function easeOutCubic(t) -- 131
	local u = 1 - clamp(t, 0, 1) -- 132
	return 1 - u * u * u -- 133
end -- 131
local function easeInOutQuad(t) -- 136
	local x = clamp(t, 0, 1) -- 137
	return x < 0.5 and 2 * x * x or 1 - (-2 * x + 2) ^ 2 * 0.5 -- 138
end -- 136
--- 计算三选一筹签卡的 UI 坐标矩形（展卷态与收束态单一布局真源，
-- 同时服务于渲染、鼠标点击、触屏直点热区与 verify-story-roguelike.lua 回归校验）。
function ____exports.computeRoguelikeCardRects(uiW, uiH, count, expanded, touchMode, safeTop) -- 145
	if touchMode == nil then -- 145
		touchMode = false -- 150
	end -- 150
	if safeTop == nil then -- 150
		safeTop = 0 -- 151
	end -- 151
	local out = {} -- 153
	if count <= 0 then -- 153
		return out -- 155
	end -- 155
	if expanded then -- 155
		local cardW = touchMode and 220 or 210 -- 158
		local cardH = touchMode and 248 or 244 -- 159
		local gap = math.min( -- 160
			18, -- 160
			math.max( -- 160
				10, -- 160
				(uiW - 80 - count * cardW) / math.max(1, count - 1) -- 160
			) -- 160
		) -- 160
		local actualW = math.min(cardW, (uiW - 64 - gap * (count - 1)) / count) -- 161
		local totalW = count * actualW + (count - 1) * gap -- 162
		local startX = (uiW - totalW) * 0.5 -- 163
		local y = math.max(138, uiH - 122 - safeTop - cardH) -- 165
		local i = 0 -- 166
		do -- 166
			i = 0 -- 167
			while i < count do -- 167
				out[#out + 1] = Rect(startX + i * (actualW + gap), y, actualW, cardH) -- 168
				i = i + 1 -- 167
			end -- 167
		end -- 167
		return out -- 170
	end -- 170
	local cardW = touchMode and 202 or 188 -- 172
	local cardH = touchMode and 48 or 40 -- 173
	local gap = 12 -- 174
	local totalW = count * cardW + (count - 1) * gap -- 175
	local startX = (uiW - totalW) * 0.5 -- 176
	local y = uiH - (touchMode and 116 or 106) - safeTop -- 177
	local i = 0 -- 178
	do -- 178
		i = 0 -- 179
		while i < count do -- 179
			out[#out + 1] = Rect(startX + i * (cardW + gap), y, cardW, cardH) -- 180
			i = i + 1 -- 179
		end -- 179
	end -- 179
	return out -- 182
end -- 145
local function stageOrderNumeral(roomKey) -- 185
	if roomKey == "escort1" or roomKey == "s1-crossroad" then -- 185
		return "壹" -- 186
	end -- 186
	if roomKey == "escort2" or roomKey == "s2-drygoods" then -- 186
		return "贰" -- 187
	end -- 187
	if roomKey == "escort3" or roomKey == "s3-archway" then -- 187
		return "叁" -- 188
	end -- 188
	if roomKey == "escort4" or roomKey == "c1-yard" then -- 188
		return "肆" -- 189
	end -- 189
	if roomKey == "escort5" or roomKey == "c2-granary" then -- 189
		return "伍" -- 190
	end -- 190
	return "壹" -- 191
end -- 185
local function stageReadableName(roomKey) -- 194
	if roomKey == "escort1" then -- 194
		return "城外巷路 · 第一段" -- 195
	end -- 195
	if roomKey == "escort2" then -- 195
		return "粮棚取材 · 第二段" -- 196
	end -- 196
	if roomKey == "escort3" then -- 196
		return "山腰工台 · 第三段" -- 197
	end -- 197
	if roomKey == "escort4" then -- 197
		return "夜山窄道 · 第四段" -- 198
	end -- 198
	if roomKey == "escort5" then -- 198
		return "塔前山道 · 第五段" -- 199
	end -- 199
	return themeOf(roomKey).titleZh -- 200
end -- 194
function ____exports.computeEscortDeathButtons(uiW, uiH) -- 203
	local cx = uiW * 0.5 -- 207
	local panelH = math.min( -- 208
		390, -- 208
		math.max(320, uiH - 170) -- 208
	) -- 208
	local py = (uiH - panelH) * 0.5 -- 209
	local btnW = 216 -- 210
	local btnH = 44 -- 211
	local btnY = py + 34 -- 212
	local gap = 28 -- 213
	return { -- 214
		retry = Rect(cx - btnW - gap * 0.5, btnY, btnW, btnH), -- 215
		title = Rect(cx + gap * 0.5, btnY, btnW, btnH) -- 216
	} -- 216
end -- 203
____exports.RoguelikeUiPlugin = __TS__Class() -- 220
local RoguelikeUiPlugin = ____exports.RoguelikeUiPlugin -- 220
RoguelikeUiPlugin.name = "RoguelikeUiPlugin" -- 220
function RoguelikeUiPlugin.prototype.____constructor(self, contract, getHudSelected, setHudSelected) -- 282
	self.id = "fe-roguelike-ui" -- 221
	self.drawerState = "hidden" -- 228
	self.manualCompact = false -- 229
	self.expandAnimT = 0 -- 230
	self.staggerTime = 0 -- 231
	self.idleSinceMove = 0 -- 232
	self.hoverSlot = -1 -- 233
	self.focusedSlot = 0 -- 234
	self.cardLiftT = {0, 0, 0} -- 235
	self.focusScale = 1 -- 236
	self.animTime = 0 -- 237
	self.lastOffers = {} -- 240
	self.lastRanks = {} -- 241
	self.lastCardBoxes = {} -- 242
	self.lastUiW = 1280 -- 243
	self.lastUiH = 720 -- 244
	self.lastTouchMode = false -- 245
	self.lastSafeTop = 0 -- 246
	self.expandToggleBox = Rect(0, 0, 0, 0) -- 247
	self.ledgerButtonBox = Rect(0, 0, 0, 0) -- 248
	self.ledgerCloseBox = Rect(0, 0, 0, 0) -- 249
	self.ledgerPanelBox = Rect(0, 0, 0, 0) -- 250
	self.crestPulseMap = {} -- 254
	self.hpBarPulseT = 0 -- 255
	self.xiaomanRippleT = 0 -- 256
	self.ledgerOpen = false -- 259
	self.ledgerAnimT = 0 -- 260
	self.pickupBounceMap = {} -- 263
	self.pickupShakeMap = {} -- 264
	self.pickupPops = {} -- 265
	self.lastSuppliesShown = {} -- 266
	self.segmentBannerT = 0 -- 269
	self.segmentBannerHeadline = "" -- 270
	self.segmentBannerSub = "" -- 271
	self.deathSelected = 0 -- 272
	self.deathRecapT = 0 -- 273
	self.lastMarchTitle = "初启北行" -- 277
	self.lastGuardArcActive = false -- 278
	self.lastReloadArcActive = false -- 279
	self.lastCraftRingActive = false -- 280
	self.contract = contract -- 287
	self.getHudSelected = getHudSelected -- 288
	self.setHudSelected = setHudSelected -- 289
end -- 282
function RoguelikeUiPlugin.prototype.canPickTalent(self) -- 292
	return not self.ledgerOpen and self.deathRecapT <= 0.15 and (self.drawerState == "expanded" or self.drawerState == "compact") -- 293
end -- 292
function RoguelikeUiPlugin.prototype.isExpanded(self) -- 297
	return self.drawerState == "expanded" -- 298
end -- 297
function RoguelikeUiPlugin.prototype.isLedgerOpen(self) -- 301
	return self.ledgerOpen -- 302
end -- 301
function RoguelikeUiPlugin.prototype.getFocusScale(self) -- 306
	return self.focusScale -- 307
end -- 306
function RoguelikeUiPlugin.prototype.isModalOverlayActive(self) -- 311
	return self.ledgerOpen or self.deathRecapT > 0.05 -- 312
end -- 311
function RoguelikeUiPlugin.prototype.isSuppressingRoomBanner(self) -- 316
	return self.ledgerOpen or self.deathRecapT > 0.05 or self.drawerState == "expanded" or self.drawerState == "sealing" or self.segmentBannerT > 0.05 -- 317
end -- 316
function RoguelikeUiPlugin.prototype.openLedger(self) -- 324
	self.ledgerOpen = true -- 325
	self.ledgerAnimT = 0 -- 326
end -- 324
function RoguelikeUiPlugin.prototype.closeLedger(self) -- 329
	self.ledgerOpen = false -- 330
end -- 329
function RoguelikeUiPlugin.prototype.toggleLedger(self) -- 333
	if self.ledgerOpen then -- 333
		self:closeLedger() -- 335
	else -- 335
		self:openLedger() -- 337
	end -- 337
end -- 333
function RoguelikeUiPlugin.prototype.setCompact(self, compact) -- 341
	self.manualCompact = compact -- 342
	if #self.lastOffers > 0 and self.sealAnim == nil then -- 342
		self.drawerState = compact and "compact" or "expanded" -- 344
		if not compact then -- 344
			self.expandAnimT = 0 -- 346
			self.staggerTime = 0 -- 347
		end -- 347
	end -- 347
end -- 341
function RoguelikeUiPlugin.prototype.triggerTestDeathRecap(self, roomKey, ranks, weapon) -- 353
	if weapon == nil then -- 353
		weapon = "standard_gun" -- 353
	end -- 353
	self:showDeathRecap(roomKey, ranks, weapon, 0) -- 354
end -- 353
function RoguelikeUiPlugin.prototype.showDeathRecap(self, roomKey, ranks, weapon, seed) -- 357
	local total = 0 -- 358
	local copy = {} -- 359
	for k in pairs(ranks) do -- 360
		if ranks[k] > 0 then -- 360
			copy[k] = ranks[k] -- 362
			total = total + ranks[k] -- 363
		end -- 363
	end -- 363
	self.deathRecapSnap = { -- 366
		roomKey = roomKey, -- 367
		stageName = stageReadableName(roomKey), -- 368
		ranks = copy, -- 369
		totalRanks = total, -- 370
		weaponId = weapon, -- 371
		seed = seed -- 372
	} -- 372
	self.deathRecapT = DEATH_RECAP_DURATION -- 374
end -- 357
function RoguelikeUiPlugin.prototype.triggerTestSegmentBanner(self, roomKey, nextKey) -- 378
	if nextKey == nil then -- 378
		nextKey = "" -- 378
	end -- 378
	self.segmentBannerHeadline = stageOrderNumeral(roomKey) .. "程告破" -- 379
	self.segmentBannerSub = nextKey ~= "" and "渐近北塔 · 前往" .. themeOf(nextKey).shortNameZh or "渐近北塔 · 筹策犹在" -- 380
	self.segmentBannerT = SEGMENT_BANNER_DURATION -- 381
end -- 378
function RoguelikeUiPlugin.prototype.getTalentCardRects(self, uiW, uiH, count, touchMode, safeTop) -- 385
	if touchMode == nil then -- 385
		touchMode = false -- 389
	end -- 389
	if safeTop == nil then -- 389
		safeTop = 0 -- 390
	end -- 390
	if not self:canPickTalent() then -- 390
		return {} -- 392
	end -- 392
	local useExpanded = self.drawerState ~= "compact" -- 393
	return ____exports.computeRoguelikeCardRects( -- 394
		uiW, -- 394
		uiH, -- 394
		count, -- 394
		useExpanded, -- 394
		touchMode, -- 394
		safeTop -- 394
	) -- 394
end -- 385
function RoguelikeUiPlugin.prototype.getLedgerButtonRect(self) -- 397
	return self.ledgerButtonBox -- 398
end -- 397
function RoguelikeUiPlugin.prototype.getExpandToggleRect(self) -- 401
	return self.expandToggleBox -- 402
end -- 401
function RoguelikeUiPlugin.prototype.getState(self) -- 405
	return { -- 406
		drawerState = self.drawerState, -- 407
		offers = __TS__ArraySlice(self.lastOffers), -- 408
		focusedSlot = self.focusedSlot, -- 409
		focusTimeScale = self.focusScale, -- 410
		ledgerOpen = self.ledgerOpen, -- 411
		sealingActive = self.drawerState == "sealing", -- 412
		absorbingActive = self.drawerState == "absorbing", -- 413
		segmentBannerActive = self.segmentBannerT > 0.01, -- 414
		deathRecapActive = self.deathRecapT > 0.01, -- 415
		deathRecapRoom = self.deathRecapSnap ~= nil and self.deathRecapSnap.roomKey or "", -- 416
		deathRecapCount = self.deathRecapSnap ~= nil and self.deathRecapSnap.totalRanks or 0, -- 417
		marchTitle = self.lastMarchTitle, -- 418
		suppliesShown = __TS__ArraySlice(self.lastSuppliesShown), -- 419
		activeGuardArc = self.lastGuardArcActive, -- 420
		activeReloadArc = self.lastReloadArcActive, -- 421
		activeCraftRing = self.lastCraftRingActive, -- 422
		lastCardBoxes = __TS__ArraySlice(self.lastCardBoxes), -- 423
		ledgerButtonBox = self.ledgerButtonBox, -- 424
		expandToggleBox = self.expandToggleBox -- 425
	} -- 425
end -- 405
function RoguelikeUiPlugin.prototype.onBindPlay(self, _p, view) -- 429
	self.deathRecapSnap = nil -- 430
	self.deathRecapT = 0 -- 431
	self.deathSelected = 0 -- 432
	local rg = view.roguelike -- 433
	self.manualCompact = false -- 434
	self.expandAnimT = 0 -- 435
	self.staggerTime = 0 -- 436
	self.idleSinceMove = 0 -- 437
	self.hoverSlot = -1 -- 438
	self.focusedSlot = 0 -- 439
	self.cardLiftT = {0, 0, 0} -- 440
	self.sealAnim = nil -- 441
	self.ledgerOpen = false -- 442
	self.ledgerAnimT = 0 -- 443
	self.pickupBounceMap = {} -- 444
	self.pickupShakeMap = {} -- 445
	self.pickupPops = {} -- 446
	self.crestPulseMap = {} -- 447
	self.hpBarPulseT = 0 -- 448
	self.xiaomanRippleT = 0 -- 449
	self.lastOffers = __TS__ArraySlice(rg.offers) -- 450
	self.lastRanks = {} -- 451
	for k in pairs(rg.ranks) do -- 452
		self.lastRanks[k] = rg.ranks[k] -- 453
	end -- 453
	self.drawerState = #rg.offers > 0 and "expanded" or "hidden" -- 455
	self.focusScale = 1 -- 456
	if self.contract ~= nil then -- 456
		self.contract:setFocusTimeScale(1) -- 458
	end -- 458
	self:resetInputEdges() -- 460
end -- 429
function RoguelikeUiPlugin.prototype.resetInputEdges(self) -- 464
end -- 464
function RoguelikeUiPlugin.prototype.startSealAnimation(self, talentId, ctx) -- 468
	local pickedSlot = __TS__ArrayIndexOf(self.lastOffers, talentId) -- 469
	if pickedSlot < 0 then -- 469
		pickedSlot = clamp( -- 471
			self.focusedSlot, -- 471
			0, -- 471
			math.max(0, #self.lastOffers - 1) -- 471
		) -- 471
	end -- 471
	local boxes = #self.lastCardBoxes > 0 and __TS__ArraySlice(self.lastCardBoxes) or ____exports.computeRoguelikeCardRects( -- 473
		ctx.uiW, -- 476
		ctx.uiH, -- 477
		math.max(1, #self.lastOffers), -- 478
		self.drawerState ~= "compact", -- 479
		ctx.input:isTouchMode(), -- 480
		(ctx.safeUi or ZERO_SAFE_INSETS).top -- 481
	) -- 481
	local pickedBox = boxes[pickedSlot + 1] or Rect(ctx.uiW * 0.5 - 100, ctx.uiH * 0.5 - 60, 200, 120) -- 483
	local meta = resolveTalentVisual(talentId, ctx.view.roguelike) -- 484
	self.sealAnim = { -- 485
		talentId = talentId, -- 486
		pickedSlot = pickedSlot, -- 487
		pickedBox = pickedBox, -- 488
		allBoxes = boxes, -- 489
		allOffers = __TS__ArraySlice(self.lastOffers), -- 490
		elapsed = 0, -- 491
		sealDuration = SEAL_DURATION, -- 492
		absorbDuration = ABSORB_DURATION, -- 493
		targetKind = meta.absorbTarget, -- 494
		fromExpanded = self.drawerState ~= "compact", -- 495
		arrivedPulsed = false -- 496
	} -- 496
	self.drawerState = "sealing" -- 498
	self.hoverSlot = -1 -- 499
	ctx.input:vibrate(0.024) -- 500
	if ctx.view.backCarry.active then -- 500
		self.xiaomanRippleT = 0.78 -- 502
	end -- 502
end -- 468
function RoguelikeUiPlugin.prototype.detectPickedTalentFromRankDiff(self, nowRanks) -- 506
	for k in pairs(nowRanks) do -- 507
		if (nowRanks[k] or 0) > (self.lastRanks[k] or 0) then -- 507
			return k -- 509
		end -- 509
	end -- 509
	return self.lastOffers[clamp( -- 512
		self.focusedSlot, -- 512
		0, -- 512
		math.max(0, #self.lastOffers - 1) -- 512
	) + 1] or "" -- 512
end -- 506
function RoguelikeUiPlugin.prototype.update(self, ctx) -- 515
	local rg = ctx.view.roguelike -- 516
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 517
	local touchMode = ctx.input:isTouchMode() -- 518
	self.lastUiW = ctx.uiW -- 519
	self.lastUiH = ctx.uiH -- 520
	self.lastTouchMode = touchMode -- 521
	self.lastSafeTop = safe.top -- 522
	self.lastMarchTitle = deriveMarchTitle(rg).title -- 523
	if ctx.paused then -- 523
		self:resetInputEdges() -- 527
		return -- 528
	end -- 528
	local udt = math.max(0, ctx.uiDt) -- 531
	self.animTime = self.animTime + udt -- 532
	if ctx.events.segmentDone and ctx.events.segmentKey ~= "" then -- 532
		self.segmentBannerHeadline = stageOrderNumeral(ctx.events.segmentKey) .. "程告破" -- 536
		self.segmentBannerSub = ctx.events.segmentNext ~= "" and "渐近北塔 · 前往" .. themeOf(ctx.events.segmentNext).shortNameZh or "渐近北塔 · 筹策犹在" -- 537
		self.segmentBannerT = SEGMENT_BANNER_DURATION -- 540
	end -- 540
	local summary = ctx.p.escortSummary -- 543
	if ctx.p.escortFailed and summary and self.deathRecapSnap == nil then -- 543
		self:showDeathRecap(summary.roomKey, summary.ranks, summary.equippedWeapon, summary.seed) -- 545
		self:closeLedger() -- 546
	end -- 546
	local fallen = ctx.events.fallenBuild -- 548
	if ctx.events.campaignFailedReset and fallen ~= nil then -- 548
		self:showDeathRecap(ctx.events.campaignFailedRoom, fallen.ranks, fallen.weaponId, fallen.seed) -- 550
		self:closeLedger() -- 551
	end -- 551
	if ctx.events.pickupTaken and ctx.events.pickupKind ~= "" then -- 551
		self.pickupBounceMap[ctx.events.pickupKind] = 0.52 -- 555
		local ____self_pickupPops_0 = self.pickupPops -- 555
		____self_pickupPops_0[#____self_pickupPops_0 + 1] = {kind = ctx.events.pickupKind, timer = 0.72, maxTimer = 0.72} -- 556
		if #self.pickupPops > 6 then -- 556
			table.remove(self.pickupPops, 1) -- 558
		end -- 558
	end -- 558
	if ctx.events.pickupRejected and ctx.events.pickupRejectedKind ~= "" then -- 558
		self.pickupShakeMap[ctx.events.pickupRejectedKind] = 0.42 -- 562
	end -- 562
	if self.segmentBannerT > 0 then -- 562
		self.segmentBannerT = math.max(0, self.segmentBannerT - udt) -- 567
	end -- 567
	if self.hpBarPulseT > 0 then -- 567
		self.hpBarPulseT = math.max(0, self.hpBarPulseT - udt) -- 570
	end -- 570
	if self.xiaomanRippleT > 0 then -- 570
		self.xiaomanRippleT = math.max(0, self.xiaomanRippleT - udt) -- 573
	end -- 573
	for k in pairs(self.crestPulseMap) do -- 575
		if self.crestPulseMap[k] > 0 then -- 575
			self.crestPulseMap[k] = math.max(0, self.crestPulseMap[k] - udt) -- 577
		end -- 577
	end -- 577
	for k in pairs(self.pickupBounceMap) do -- 580
		if self.pickupBounceMap[k] > 0 then -- 580
			self.pickupBounceMap[k] = math.max(0, self.pickupBounceMap[k] - udt) -- 582
		end -- 582
	end -- 582
	for k in pairs(self.pickupShakeMap) do -- 585
		if self.pickupShakeMap[k] > 0 then -- 585
			self.pickupShakeMap[k] = math.max(0, self.pickupShakeMap[k] - udt) -- 587
		end -- 587
	end -- 587
	local pi = 0 -- 590
	local pw = 0 -- 591
	do -- 591
		pi = 0 -- 592
		while pi < #self.pickupPops do -- 592
			local pop = self.pickupPops[pi + 1] -- 593
			pop.timer = pop.timer - udt -- 594
			if pop.timer > 0 then -- 594
				self.pickupPops[pw + 1] = pop -- 596
				pw = pw + 1 -- 597
			end -- 597
			pi = pi + 1 -- 592
		end -- 592
	end -- 592
	__TS__ArraySetLength(self.pickupPops, pw) -- 592
	if self.deathRecapT > 0 then -- 592
		local elapsedRecap = DEATH_RECAP_DURATION - self.deathRecapT -- 604
		local wantSkip = elapsedRecap > 0.25 and (math.abs(ctx.input.moveX) > 0.2 or ctx.input.uiPressed or ctx.input.fire.pressed or ctx.input.interact.pressed or ctx.input.navConfirm) -- 605
		self.deathRecapT = math.max(ctx.p.escortFailed and 0.5 or 0, self.deathRecapT - udt * (wantSkip and 4.2 or 1)) -- 612
	end -- 612
	local hadOffers = #self.lastOffers > 0 -- 616
	local hasOffers = #rg.offers > 0 -- 617
	if ctx.events.talentPicked and ctx.events.talentPickedId ~= "" then -- 617
		self:startSealAnimation(ctx.events.talentPickedId, ctx) -- 619
	elseif hadOffers and not hasOffers and self.sealAnim == nil then -- 619
		local diffId = self:detectPickedTalentFromRankDiff(rg.ranks) -- 621
		if diffId ~= "" then -- 621
			self:startSealAnimation(diffId, ctx) -- 623
		end -- 623
	elseif not hadOffers and hasOffers then -- 623
		self.sealAnim = nil -- 627
		self.drawerState = "expanded" -- 628
		self.manualCompact = false -- 629
		self.expandAnimT = 0 -- 630
		self.staggerTime = 0 -- 631
		self.idleSinceMove = 0 -- 632
		self.hoverSlot = -1 -- 633
		self.cardLiftT = {} -- 634
		local ci = 0 -- 635
		do -- 635
			ci = 0 -- 636
			while ci < #rg.offers do -- 636
				local ____self_cardLiftT_1 = self.cardLiftT -- 636
				____self_cardLiftT_1[#____self_cardLiftT_1 + 1] = 0 -- 637
				ci = ci + 1 -- 636
			end -- 636
		end -- 636
		ctx.audio:playUi("ui:talent_appear", "assets/audio/ui/talent_appear.ogg", 0.68, 0.25) -- 639
	end -- 639
	if self.sealAnim ~= nil then -- 639
		local ____self_sealAnim_2, ____elapsed_3 = self.sealAnim, "elapsed" -- 639
		____self_sealAnim_2[____elapsed_3] = ____self_sealAnim_2[____elapsed_3] + udt -- 644
		local totalDur = self.sealAnim.sealDuration + self.sealAnim.absorbDuration -- 645
		if self.sealAnim.elapsed < self.sealAnim.sealDuration then -- 645
			self.drawerState = "sealing" -- 647
		elseif self.sealAnim.elapsed < totalDur then -- 647
			self.drawerState = "absorbing" -- 649
		else -- 649
			if not self.sealAnim.arrivedPulsed then -- 649
				self.sealAnim.arrivedPulsed = true -- 652
				self.crestPulseMap[self.sealAnim.talentId] = 0.72 -- 653
				if self.sealAnim.targetKind == "hp" then -- 653
					self.hpBarPulseT = 0.7 -- 655
				end -- 655
			end -- 655
			self.sealAnim = nil -- 658
			self.drawerState = hasOffers and (self.manualCompact and "compact" or "expanded") or "hidden" -- 659
		end -- 659
	elseif not hasOffers then -- 659
		self.drawerState = "hidden" -- 662
	end -- 662
	local modalBlocking = ctx.p.escortFailed or ctx.view.reloadSession.active or ctx.view.craftBench.active -- 666
	self:processLedgerAndCardInputs(ctx, rg, modalBlocking) -- 667
	if self.sealAnim == nil and hasOffers then -- 667
		local gpBrowsingModal = ctx.p.talentModalActive and ctx.input.inputMode == "gamepad" -- 671
		local movingOrActing = not gpBrowsingModal and (math.abs(ctx.input.moveX) > 0.15 or math.abs(ctx.input.moveY) > 0.15) or not gpBrowsingModal and ctx.input.jump.pressed or ctx.input.fire.pressed and self.hoverSlot < 0 or modalBlocking -- 672
		if self.drawerState == "expanded" then -- 672
			self.expandAnimT = math.min(1, self.expandAnimT + udt / 0.22) -- 677
			self.staggerTime = self.staggerTime + udt -- 678
			if movingOrActing then -- 678
				self.drawerState = "compact" -- 680
				ctx.p.talentModalActive = false -- 682
				self.idleSinceMove = 0 -- 683
			end -- 683
		elseif self.drawerState == "compact" then -- 683
			if movingOrActing or ctx.input.fire.held or self.ledgerOpen or self.deathRecapT > 0.05 then -- 683
				self.idleSinceMove = 0 -- 687
			elseif not self.manualCompact then -- 687
				self.idleSinceMove = self.idleSinceMove + udt -- 689
				if self.idleSinceMove >= AUTO_REEXPAND_IDLE_SEC then -- 689
					self.drawerState = "expanded" -- 691
					ctx.p.talentModalActive = true -- 692
					self.expandAnimT = 0 -- 693
					self.staggerTime = 0 -- 694
					self.idleSinceMove = 0 -- 695
				end -- 695
			end -- 695
		end -- 695
	end -- 695
	while #self.cardLiftT < #rg.offers do -- 695
		local ____self_cardLiftT_4 = self.cardLiftT -- 695
		____self_cardLiftT_4[#____self_cardLiftT_4 + 1] = 0 -- 703
	end -- 703
	local li = 0 -- 705
	do -- 705
		li = 0 -- 706
		while li < #rg.offers do -- 706
			local isHot = ctx.input.inputMode == "gamepad" and li == self.focusedSlot or ctx.input.inputMode ~= "gamepad" and li == self.hoverSlot -- 707
			local target = isHot and 1 or 0 -- 709
			local ____self_cardLiftT_5, ____temp_6 = self.cardLiftT, li + 1 -- 709
			____self_cardLiftT_5[____temp_6] = ____self_cardLiftT_5[____temp_6] + (target - self.cardLiftT[li + 1]) * math.min(1, udt * 14) -- 710
			li = li + 1 -- 706
		end -- 706
	end -- 706
	local wantSlowFocus = not modalBlocking and self.deathRecapT <= 0.05 and (self.ledgerOpen or self.drawerState == "expanded" and hasOffers) -- 714
	local targetScale = wantSlowFocus and EXPANDED_FOCUS_SCALE or 1 -- 717
	local speed = wantSlowFocus and 5.2 or 6 -- 718
	if self.focusScale < targetScale then -- 718
		self.focusScale = math.min(targetScale, self.focusScale + udt * speed) -- 720
	elseif self.focusScale > targetScale then -- 720
		self.focusScale = math.max(targetScale, self.focusScale - udt * speed) -- 722
	end -- 722
	if self.contract ~= nil then -- 722
		self.contract:setFocusTimeScale(self.focusScale) -- 725
	end -- 725
	if self.ledgerOpen then -- 725
		self.ledgerAnimT = math.min(1, self.ledgerAnimT + udt / 0.2) -- 729
	end -- 729
	self.lastOffers = __TS__ArraySlice(rg.offers) -- 733
	self.lastRanks = {} -- 734
	for k in pairs(rg.ranks) do -- 735
		self.lastRanks[k] = rg.ranks[k] -- 736
	end -- 736
	if hasOffers then -- 736
		self.lastCardBoxes = self:getTalentCardRects( -- 739
			ctx.uiW, -- 739
			ctx.uiH, -- 739
			#rg.offers, -- 739
			touchMode, -- 739
			safe.top -- 739
		) -- 739
	else -- 739
		self.lastCardBoxes = {} -- 741
	end -- 741
end -- 515
function RoguelikeUiPlugin.prototype.processLedgerAndCardInputs(self, ctx, rg, modalBlocking) -- 745
	local touchMode = ctx.input:isTouchMode() -- 750
	local useUiPtr = ctx.input.uiInside or ctx.input.uiPressed or ctx.input.uiHeld -- 751
	local ptrX = (useUiPtr and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 752
	local ptrY = (useUiPtr and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 753
	local ____useUiPtr_7 -- 754
	if useUiPtr then -- 754
		____useUiPtr_7 = ctx.input.uiInside -- 754
	else -- 754
		____useUiPtr_7 = ctx.input.inside -- 754
	end -- 754
	local inside = ____useUiPtr_7 -- 754
	local ptr = Vec2(ptrX, ptrY) -- 755
	local leftClick = ctx.input.uiPressed or not touchMode and ctx.input.inputMode == "kbm" and ctx.input.fire.pressed -- 757
	local vPressed = ctx.input.ledgerTogglePressed -- 758
	local escPressed = ctx.input.pause.pressed -- 759
	local backPressed = ctx.input.craftCancel or ctx.input.navBack or not touchMode and ctx.input.uiRightPressed -- 760
	if ctx.input.touchZoneTap == "ledger:toggle" and rg.active and not modalBlocking then -- 760
		ctx.input.touchZoneTap = "" -- 764
		self:toggleLedgerWithSound(ctx) -- 765
		return -- 766
	end -- 766
	if ctx.input.talentToggle and #rg.offers > 0 and not modalBlocking and not self.ledgerOpen then -- 766
		ctx.input.talentToggle = false -- 771
		local nextCompact = self.drawerState == "expanded" -- 772
		self:setCompact(nextCompact) -- 773
		ctx.p.talentModalActive = not nextCompact -- 774
		ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045) -- 775
		return -- 776
	end -- 776
	if ctx.input.touchZoneTap == "talent:toggle" and #rg.offers > 0 and not modalBlocking then -- 776
		ctx.input.touchZoneTap = "" -- 781
		local nextCompact = self.drawerState == "expanded" -- 782
		self:setCompact(nextCompact) -- 783
		ctx.p.talentModalActive = not nextCompact -- 784
		ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045) -- 785
		return -- 786
	end -- 786
	if vPressed and rg.active and not modalBlocking then -- 786
		self:toggleLedgerWithSound(ctx) -- 791
		return -- 792
	end -- 792
	if self.ledgerOpen then -- 792
		if modalBlocking or escPressed or backPressed then -- 792
			self.ledgerOpen = false -- 797
			ctx.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 798
			return -- 799
		end -- 799
		if leftClick and inside then -- 799
			if self.ledgerCloseBox:containsPoint(ptr) or not self.ledgerPanelBox:containsPoint(ptr) then -- 799
				self.ledgerOpen = false -- 803
				ctx.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 804
			end -- 804
		end -- 804
		return -- 807
	end -- 807
	if rg.active and not modalBlocking and leftClick and inside and self.ledgerButtonBox.width > 0 and self.ledgerButtonBox:containsPoint(ptr) then -- 807
		self:toggleLedgerWithSound(ctx) -- 813
		return -- 814
	end -- 814
	if #rg.offers > 0 and not modalBlocking and leftClick and inside and self.expandToggleBox.width > 0 and self.expandToggleBox:containsPoint(ptr) then -- 814
		local nextCompact = self.drawerState == "expanded" -- 820
		self:setCompact(nextCompact) -- 821
		ctx.p.talentModalActive = not nextCompact -- 822
		ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045) -- 823
		return -- 824
	end -- 824
	if #rg.offers > 0 and not modalBlocking and self.sealAnim == nil then -- 824
		if ctx.input.inputMode == "gamepad" then -- 824
			local hudSel = self.getHudSelected ~= nil and self.getHudSelected() or self.focusedSlot -- 830
			local clamped = clamp(hudSel, 0, #rg.offers - 1) -- 831
			if clamped ~= self.focusedSlot then -- 831
				self.focusedSlot = clamped -- 833
				ctx.audio:playUi("ui:talent_hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045) -- 834
			end -- 834
			self.hoverSlot = -1 -- 836
		elseif not touchMode and inside then -- 836
			local boxes = self:getTalentCardRects( -- 838
				ctx.uiW, -- 838
				ctx.uiH, -- 838
				#rg.offers, -- 838
				false, -- 838
				(ctx.safeUi or ZERO_SAFE_INSETS).top -- 838
			) -- 838
			local hit = -1 -- 839
			local i = 0 -- 840
			do -- 840
				i = 0 -- 841
				while i < #boxes do -- 841
					if boxes[i + 1]:containsPoint(ptr) then -- 841
						hit = i -- 843
						break -- 844
					end -- 844
					i = i + 1 -- 841
				end -- 841
			end -- 841
			if hit ~= self.hoverSlot then -- 841
				self.hoverSlot = hit -- 848
				if hit >= 0 then -- 848
					self.focusedSlot = hit -- 850
					if self.setHudSelected ~= nil then -- 850
						self.setHudSelected(hit) -- 852
					end -- 852
					ctx.audio:playUi("ui:talent_hover", "assets/audio/ui/menu_hover.ogg", 0.44, 0.045) -- 854
				end -- 854
			end -- 854
		else -- 854
			self.hoverSlot = -1 -- 858
		end -- 858
	else -- 858
		self.hoverSlot = -1 -- 861
	end -- 861
end -- 745
function RoguelikeUiPlugin.prototype.toggleLedgerWithSound(self, ctx) -- 865
	if self.ledgerOpen then -- 865
		self.ledgerOpen = false -- 867
		ctx.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 868
	else -- 868
		self.ledgerOpen = true -- 870
		self.ledgerAnimT = 0 -- 871
		ctx.audio:playUi("ui:ledger_open", "assets/audio/ui/pause_open.ogg", 0.56, 0.08) -- 872
	end -- 872
end -- 865
function RoguelikeUiPlugin.prototype.drawActorsOverlay(self, fgDraw, fgGlow, _worldArt, ctx) -- 878
	local p = ctx.p -- 884
	local rg = ctx.view.roguelike -- 885
	local cam = ctx.cam -- 886
	self.lastGuardArcActive = false -- 888
	self.lastReloadArcActive = false -- 889
	self.lastCraftRingActive = false -- 890
	if ctx.view.visualMode == "museum" then -- 890
		return -- 893
	end -- 893
	local bi = 0 -- 897
	do -- 897
		bi = 0 -- 898
		while bi < #p.boxes do -- 898
			do -- 898
				local b = p.boxes[bi + 1] -- 899
				if b.broken == true or b.hidden == true or b.id == nil then -- 899
					goto __continue147 -- 901
				end -- 901
				local ps = p.run.props[b.id] -- 903
				if ps == nil then -- 903
					goto __continue147 -- 905
				end -- 905
				local depth = b.depth ~= nil and (b.depth.min + b.depth.max) * 0.5 or 0 -- 907
				local x0 = cam:sx(b.x0) -- 908
				local x1 = cam:sx(b.x1) -- 909
				local y0 = cam:sy(b.y0, depth) -- 910
				local y1 = cam:sy(b.y1, depth) -- 911
				local bw = x1 - x0 -- 912
				local bh = y1 - y0 -- 913
				if bw <= 2 or bh <= 2 then -- 913
					goto __continue147 -- 915
				end -- 915
				if ps.wedge == true then -- 915
					local ww = math.max( -- 919
						6, -- 919
						cam:len(6.5) -- 919
					) -- 919
					local wh = math.max( -- 920
						7, -- 920
						cam:len(8) -- 920
					) -- 920
					fgDraw:drawPolygon( -- 921
						{ -- 921
							Vec2(x0 - ww * 0.7, y0), -- 922
							Vec2(x0 + ww * 0.45, y0), -- 923
							Vec2(x0 + ww * 0.2, y0 + wh), -- 924
							Vec2(x0 - ww * 0.25, y0 + wh * 0.55) -- 925
						}, -- 925
						toColor(PALETTE.emerald, 220), -- 926
						1.1, -- 926
						toColor(PALETTE.moonPale, 220) -- 926
					) -- 926
					fgDraw:drawPolygon( -- 927
						{ -- 927
							Vec2(x1 + ww * 0.7, y0), -- 928
							Vec2(x1 - ww * 0.45, y0), -- 929
							Vec2(x1 - ww * 0.2, y0 + wh), -- 930
							Vec2(x1 + ww * 0.25, y0 + wh * 0.55) -- 931
						}, -- 931
						toColor(PALETTE.emerald, 220), -- 932
						1.1, -- 932
						toColor(PALETTE.moonPale, 220) -- 932
					) -- 932
					fgDraw:drawSegment( -- 933
						Vec2(x0 + 2, y1 - 1), -- 933
						Vec2(x1 - 2, y1 - 1), -- 933
						1.6, -- 933
						toColor(PALETTE.emerald, 210) -- 933
					) -- 933
				end -- 933
				if ps.hp == 1 and not ps.broken then -- 933
					local mx = (x0 + x1) * 0.5 -- 937
					fgDraw:drawSegment( -- 938
						Vec2(mx - bw * 0.14, y1 - bh * 0.08), -- 938
						Vec2(mx + bw * 0.06, y0 + bh * 0.52), -- 938
						1.4, -- 938
						Color(14, 12, 16, 220) -- 938
					) -- 938
					fgDraw:drawSegment( -- 939
						Vec2(mx + bw * 0.06, y0 + bh * 0.52), -- 939
						Vec2(mx - bw * 0.08, y0 + bh * 0.14), -- 939
						1.3, -- 939
						Color(14, 12, 16, 220) -- 939
					) -- 939
					fgDraw:drawSegment( -- 940
						Vec2(mx + bw * 0.06, y0 + bh * 0.52), -- 940
						Vec2(mx + bw * 0.22, y0 + bh * 0.34), -- 940
						1, -- 940
						Color(214, 186, 146, 150) -- 940
					) -- 940
				end -- 940
			end -- 940
			::__continue147:: -- 940
			bi = bi + 1 -- 898
		end -- 898
	end -- 898
	if p.childMode or not p.player.alive then -- 898
		return -- 945
	end -- 945
	local pl = p.player -- 948
	local px = cam:sx(pl.x) -- 949
	local pyCenter = cam:sy(pl.y + pl.h * 0.56, pl.depth) -- 950
	local headY = cam:sy(pl.y + pl.h + 10, pl.depth) -- 951
	local facing = pl.facing >= 0 and 1 or -1 -- 952
	local guardRank = rg.ranks.guard or 0 -- 955
	if rg.activeInvulnTicks > 0 and guardRank > 0 then -- 955
		self.lastGuardArcActive = true -- 957
		local frac = clamp( -- 958
			rg.activeInvulnTicks / math.max(1, rg.invulnTicksNow), -- 958
			0, -- 958
			1 -- 958
		) -- 958
		local arcR = math.max( -- 959
			18, -- 959
			cam:len(20) -- 959
		) -- 959
		local halfSpan = (0.35 + 0.85 * frac) * math.pi * 0.55 -- 960
		local baseAngle = facing > 0 and 0 or math.pi -- 961
		drawBrushArc( -- 962
			fgDraw, -- 963
			px + facing * cam:len(4), -- 964
			pyCenter, -- 965
			arcR, -- 966
			arcR * 1.18, -- 967
			baseAngle - halfSpan, -- 968
			baseAngle + halfSpan, -- 969
			2.4, -- 970
			toColor( -- 971
				PALETTE.emerald, -- 971
				math.floor(140 + 95 * frac + 0.5) -- 971
			), -- 971
			14 -- 972
		) -- 972
		drawBrushArc( -- 974
			fgGlow, -- 975
			px + facing * cam:len(4), -- 976
			pyCenter, -- 977
			arcR * 1.12, -- 978
			arcR * 1.28, -- 979
			baseAngle - halfSpan * 0.82, -- 980
			baseAngle + halfSpan * 0.82, -- 981
			1.3, -- 982
			toColor( -- 983
				PALETTE.moonPale, -- 983
				math.floor(90 * frac + 0.5) -- 983
			), -- 983
			12 -- 984
		) -- 984
	end -- 984
	if rg.activeReloadTicks > 0 and not ctx.view.reloadSession.active then -- 984
		self.lastReloadArcActive = true -- 990
		local totalRel = math.max(1, rg.reloadTicksNow) -- 991
		local prog = clamp(1 - rg.activeReloadTicks / totalRel, 0, 1) -- 992
		local rx = px + facing * cam:len(14) -- 993
		local ry = headY + cam:len(4) -- 994
		local rr = math.max( -- 995
			9, -- 995
			cam:len(10) -- 995
		) -- 995
		local hasReloadRank = (rg.ranks.focus or 0) > 0 -- 996
		local arcCol = hasReloadRank and PALETTE.amberCore or PALETTE.silkLine -- 997
		drawBrushArc( -- 998
			fgDraw, -- 998
			rx, -- 998
			ry, -- 998
			rr, -- 998
			rr, -- 998
			math.pi * 0.15, -- 998
			math.pi * 0.85, -- 998
			1.4, -- 998
			toColor(PALETTE.inkWash, 160), -- 998
			10 -- 998
		) -- 998
		local endA = math.pi * 0.85 - math.pi * 0.7 * prog -- 999
		drawBrushArc( -- 1000
			fgDraw, -- 1000
			rx, -- 1000
			ry, -- 1000
			rr, -- 1000
			rr, -- 1000
			endA, -- 1000
			math.pi * 0.85, -- 1000
			2.1, -- 1000
			toColor(arcCol, 230), -- 1000
			10 -- 1000
		) -- 1000
		if hasReloadRank then -- 1000
			local sparkX = rx + math.cos(endA) * rr -- 1002
			local sparkY = ry + math.sin(endA) * rr -- 1003
			fgGlow:drawDot( -- 1004
				Vec2(sparkX, sparkY), -- 1004
				2.8, -- 1004
				toColor(PALETTE.amberCore, 240) -- 1004
			) -- 1004
			fillRadialGlow( -- 1005
				fgGlow, -- 1005
				sparkX, -- 1005
				sparkY, -- 1005
				9, -- 1005
				9, -- 1005
				toColor(PALETTE.amber, 70), -- 1005
				Color(214, 186, 146, 0), -- 1005
				10 -- 1005
			) -- 1005
		end -- 1005
	end -- 1005
	if rg.activeCraftTicks > 0 then -- 1005
		self.lastCraftRingActive = true -- 1011
		local totalCraft = math.max(1, rg.craftTicksNow) -- 1012
		local prog = clamp(rg.activeCraftTicks / totalCraft, 0, 1) -- 1013
		local cx = px + facing * cam:len(12) -- 1014
		local cy = headY + cam:len(8) -- 1015
		local cr = math.max( -- 1016
			11, -- 1016
			cam:len(12) -- 1016
		) -- 1016
		drawBrushArc( -- 1017
			fgDraw, -- 1017
			cx, -- 1017
			cy, -- 1017
			cr, -- 1017
			cr, -- 1017
			0, -- 1017
			TWO_PI, -- 1017
			1.5, -- 1017
			Color(14, 17, 25, 160), -- 1017
			16 -- 1017
		) -- 1017
		drawBrushArc( -- 1018
			fgDraw, -- 1018
			cx, -- 1018
			cy, -- 1018
			cr, -- 1018
			cr, -- 1018
			math.pi * 0.5, -- 1018
			math.pi * 0.5 - TWO_PI * prog, -- 1018
			2.4, -- 1018
			toColor(PALETTE.amberCore, 240), -- 1018
			16 -- 1018
		) -- 1018
		local k = 0 -- 1019
		do -- 1019
			k = 0 -- 1020
			while k < 4 do -- 1020
				local ph = (self.animTime * 4.6 + k * 0.25) % 1 -- 1021
				local ang = k * 1.57 + ph * 1.4 -- 1022
				local sx = cx + math.cos(ang) * (cr + ph * 10) -- 1023
				local sy = cy + math.sin(ang) * (cr + ph * 8) - ph * 6 -- 1024
				fgDraw:drawSegment( -- 1025
					Vec2(sx - 2, sy), -- 1025
					Vec2(sx + 2, sy + 1.5), -- 1025
					1.3, -- 1025
					toColor( -- 1025
						PALETTE.amber, -- 1025
						math.floor(215 * (1 - ph) + 0.5) -- 1025
					) -- 1025
				) -- 1025
				k = k + 1 -- 1020
			end -- 1020
		end -- 1020
	end -- 1020
	if self.xiaomanRippleT > 0.01 and ctx.view.backCarry.active then -- 1020
		local p01 = 1 - self.xiaomanRippleT / 0.78 -- 1031
		local bx = px - facing * cam:len(8) -- 1032
		local by = cam:sy(pl.y + pl.h * 0.68, pl.depth) -- 1033
		local rr = cam:len(8) + easeOutCubic(p01) * cam:len(22) -- 1034
		local alpha = (1 - p01) * 0.85 -- 1035
		drawBrushArc( -- 1036
			fgGlow, -- 1036
			bx, -- 1036
			by, -- 1036
			rr, -- 1036
			rr, -- 1036
			0, -- 1036
			TWO_PI, -- 1036
			1.5, -- 1036
			toColor( -- 1036
				PALETTE.amberCore, -- 1036
				math.floor(180 * alpha + 0.5) -- 1036
			), -- 1036
			18 -- 1036
		) -- 1036
		fillRadialGlow( -- 1037
			fgGlow, -- 1037
			bx, -- 1037
			by, -- 1037
			rr * 0.8, -- 1037
			rr * 0.8, -- 1037
			toColor( -- 1037
				PALETTE.amber, -- 1037
				math.floor(48 * alpha + 0.5) -- 1037
			), -- 1037
			Color(214, 186, 146, 0), -- 1037
			12 -- 1037
		) -- 1037
	end -- 1037
end -- 878
function RoguelikeUiPlugin.prototype.drawFullSpeedUi(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1043
	local rg = ctx.view.roguelike -- 1050
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 1051
	local modalBlocking = ctx.p.escortFailed or ctx.view.reloadSession.active or ctx.view.craftBench.active -- 1052
	if rg.active and not modalBlocking and not self.ledgerOpen and self.deathRecapT <= 0.15 then -- 1052
		if rg.showRouteTrack and #rg.stages > 0 then -- 1052
			self:drawNorthwardTrack( -- 1057
				uiDraw, -- 1057
				uiInkDraw, -- 1057
				uiArt, -- 1057
				uiGlow, -- 1057
				ctx, -- 1057
				rg.stages, -- 1057
				safe -- 1057
			) -- 1057
		end -- 1057
		self:drawCrestAndSatchelHud( -- 1059
			uiDraw, -- 1059
			uiInkDraw, -- 1059
			uiArt, -- 1059
			uiGlow, -- 1059
			ctx, -- 1059
			rg, -- 1059
			safe -- 1059
		) -- 1059
	else -- 1059
		self.ledgerButtonBox = Rect(0, 0, 0, 0) -- 1061
	end -- 1061
	if not modalBlocking and not self.ledgerOpen and self.deathRecapT <= 0.15 then -- 1061
		if self.sealAnim ~= nil then -- 1061
			self:drawSealAndAbsorb( -- 1067
				uiDraw, -- 1067
				uiInkDraw, -- 1067
				uiArt, -- 1067
				uiGlow, -- 1067
				ctx, -- 1067
				rg, -- 1067
				self.sealAnim -- 1067
			) -- 1067
		elseif #rg.offers > 0 then -- 1067
			if self.drawerState == "expanded" then -- 1067
				self:drawExpandedTalentCards( -- 1070
					uiDraw, -- 1070
					uiInkDraw, -- 1070
					uiArt, -- 1070
					uiGlow, -- 1070
					ctx, -- 1070
					rg, -- 1070
					safe -- 1070
				) -- 1070
			elseif self.drawerState == "compact" then -- 1070
				self:drawCompactTalentTallies( -- 1072
					uiDraw, -- 1072
					uiInkDraw, -- 1072
					uiArt, -- 1072
					ctx, -- 1072
					rg, -- 1072
					safe -- 1072
				) -- 1072
			end -- 1072
		else -- 1072
			self.expandToggleBox = Rect(0, 0, 0, 0) -- 1075
		end -- 1075
	else -- 1075
		self.expandToggleBox = Rect(0, 0, 0, 0) -- 1078
	end -- 1078
	if self.segmentBannerT > 0.01 then -- 1078
		self:drawSegmentClearRibbon( -- 1083
			uiDraw, -- 1083
			uiInkDraw, -- 1083
			uiArt, -- 1083
			uiGlow, -- 1083
			ctx, -- 1083
			safe -- 1083
		) -- 1083
	end -- 1083
	if self.deathRecapT > 0.01 and self.deathRecapSnap ~= nil then -- 1083
		self:drawDeathRecapOverlay( -- 1088
			uiDraw, -- 1088
			uiInkDraw, -- 1088
			uiArt, -- 1088
			uiGlow, -- 1088
			ctx, -- 1088
			self.deathRecapSnap -- 1088
		) -- 1088
	end -- 1088
	if self.ledgerOpen and rg.active and not modalBlocking then -- 1088
		self:drawBuildLedger( -- 1093
			uiDraw, -- 1093
			uiInkDraw, -- 1093
			uiArt, -- 1093
			uiGlow, -- 1093
			ctx, -- 1093
			rg, -- 1093
			safe -- 1093
		) -- 1093
		return true -- 1094
	end -- 1094
	return self.drawerState == "expanded" and self.hoverSlot >= 0 -- 1097
end -- 1043
function RoguelikeUiPlugin.prototype.drawNorthwardTrack(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, stages, safe) -- 1102
	local cx = ctx.uiW * 0.5 -- 1111
	local y = ctx.uiH - (ctx.view.isRehearsal and 50 or 24) - safe.top -- 1112
	local spanW = math.min(360, ctx.uiW * 0.34) -- 1113
	local x0 = cx - spanW * 0.5 -- 1114
	local step = #stages > 1 and spanW / (#stages - 1) or 0 -- 1115
	drawSilkVeil( -- 1117
		uiDraw, -- 1117
		uiArt, -- 1117
		"rg_track_veil", -- 1117
		cx, -- 1117
		y, -- 1117
		spanW + 108, -- 1117
		28, -- 1117
		PALETTE.inkWash, -- 1117
		0.56, -- 1117
		-1 -- 1117
	) -- 1117
	uiInkDraw:drawSegment( -- 1118
		Vec2(x0, y + 3), -- 1118
		Vec2(x0 + spanW, y + 3), -- 1118
		0.9, -- 1118
		toColor(PALETTE.silkDim, 130) -- 1118
	) -- 1118
	local curIdx = 0 -- 1121
	local i = 0 -- 1122
	do -- 1122
		i = 0 -- 1123
		while i < #stages do -- 1123
			if stages[i + 1].current then -- 1123
				curIdx = i -- 1125
				break -- 1126
			end -- 1126
			i = i + 1 -- 1123
		end -- 1123
	end -- 1123
	if curIdx > 0 then -- 1123
		uiInkDraw:drawSegment( -- 1130
			Vec2(x0, y + 3), -- 1130
			Vec2(x0 + step * curIdx, y + 3), -- 1130
			1.4, -- 1130
			toColor(PALETTE.moonPale, 195) -- 1130
		) -- 1130
	end -- 1130
	do -- 1130
		i = 0 -- 1133
		while i < #stages do -- 1133
			local st = stages[i + 1] -- 1134
			local nx = x0 + step * i -- 1135
			local ny = y + 3 -- 1136
			if st.current then -- 1136
				local breathe = 0.82 + 0.18 * math.sin(self.animTime * 4.2) -- 1138
				fillRadialGlow( -- 1139
					uiGlow, -- 1139
					nx, -- 1139
					ny, -- 1139
					14, -- 1139
					14, -- 1139
					toColor(PALETTE.rouge, 46 * breathe), -- 1139
					Color(182, 58, 56, 0), -- 1139
					10 -- 1139
				) -- 1139
				drawBlossomDot( -- 1140
					uiInkDraw, -- 1140
					uiArt, -- 1140
					"rg_st_cur_" .. tostring(i), -- 1140
					nx, -- 1140
					ny, -- 1140
					13, -- 1140
					PALETTE.rouge, -- 1140
					0.96, -- 1140
					4 -- 1140
				) -- 1140
			elseif st.cleared then -- 1140
				drawDiamond( -- 1142
					uiInkDraw, -- 1142
					nx, -- 1142
					ny, -- 1142
					4.2, -- 1142
					4.2, -- 1142
					toColor(PALETTE.moonPale, 225), -- 1142
					0.8, -- 1142
					toColor(PALETTE.cyan, 180) -- 1142
				) -- 1142
			elseif st.isBench or st.isFinal then -- 1142
				fillRadialGlow( -- 1144
					uiGlow, -- 1144
					nx, -- 1144
					ny, -- 1144
					10, -- 1144
					10, -- 1144
					toColor(PALETTE.amber, 26), -- 1144
					Color(214, 186, 146, 0), -- 1144
					8 -- 1144
				) -- 1144
				drawDiamond( -- 1145
					uiInkDraw, -- 1145
					nx, -- 1145
					ny, -- 1145
					4, -- 1145
					4, -- 1145
					Color(20, 22, 30, 210), -- 1145
					1.1, -- 1145
					toColor(PALETTE.amberCore, 215) -- 1145
				) -- 1145
			else -- 1145
				drawDiamond( -- 1147
					uiInkDraw, -- 1147
					nx, -- 1147
					ny, -- 1147
					3.3, -- 1147
					3.3, -- 1147
					Color(16, 19, 27, 210), -- 1147
					0.9, -- 1147
					toColor(PALETTE.silkDim, 155) -- 1147
				) -- 1147
			end -- 1147
			local labelCol = st.current and PALETTE.textBright or ((st.isBench or st.isFinal) and PALETTE.amberCore or (st.cleared and PALETTE.textMid or PALETTE.textDim)) -- 1149
			ctx.texts:put( -- 1152
				"xs", -- 1153
				st.label, -- 1154
				nx, -- 1155
				ny - 14, -- 1156
				toColor(labelCol), -- 1157
				0.5, -- 1158
				0.5, -- 1159
				"Center", -- 1160
				0.4, -- 1161
				st.current and 0.96 or 0.72, -- 1162
				0.08 -- 1163
			) -- 1163
			i = i + 1 -- 1133
		end -- 1133
	end -- 1133
end -- 1102
function RoguelikeUiPlugin.prototype.drawCrestAndSatchelHud(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe) -- 1170
	local bx = 28 + safe.left -- 1179
	local hpBaseY = ctx.uiH - 72 - safe.top -- 1180
	local p = ctx.p -- 1181
	if self.hpBarPulseT > 0.01 then -- 1181
		local pA = clamp(self.hpBarPulseT / 0.7, 0, 1) -- 1185
		fillRadialGlow( -- 1186
			uiGlow, -- 1186
			bx + 130, -- 1186
			hpBaseY + 16, -- 1186
			140, -- 1186
			28, -- 1186
			toColor(PALETTE.moonPale, 44 * pA), -- 1186
			Color(232, 236, 234, 0), -- 1186
			12 -- 1186
		) -- 1186
	end -- 1186
	local ____p_isCampaign_13 = p.isCampaign -- 1190
	if ____p_isCampaign_13 then -- 1190
		local ____opt_8 = p.room.campaign -- 1190
		local ____temp_12 = (____opt_8 and ____opt_8.chapter) == "S" -- 1191
		if not ____temp_12 then -- 1191
			local ____opt_10 = p.room.campaign -- 1191
			____temp_12 = (____opt_10 and ____opt_10.chapter) == "C" -- 1191
		end -- 1191
		____p_isCampaign_13 = ____temp_12 -- 1190
	end -- 1190
	local fearVisible = ____p_isCampaign_13 and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming") -- 1190
	local row1Y = hpBaseY - (fearVisible and 52 or 24) -- 1193
	local learnedIds = {} -- 1196
	local baseOrder = { -- 1197
		"vitality", -- 1197
		"guard", -- 1197
		"stride", -- 1197
		"focus", -- 1197
		"push_force", -- 1197
		"echo_wide", -- 1197
		"lantern_pierce", -- 1197
		"salvage" -- 1197
	} -- 1197
	local i = 0 -- 1198
	do -- 1198
		i = 0 -- 1199
		while i < #baseOrder do -- 1199
			if (rg.ranks[baseOrder[i + 1]] or 0) > 0 then -- 1199
				learnedIds[#learnedIds + 1] = baseOrder[i + 1] -- 1201
			end -- 1201
			i = i + 1 -- 1199
		end -- 1199
	end -- 1199
	for k in pairs(rg.ranks) do -- 1204
		if (rg.ranks[k] or 0) > 0 and __TS__ArrayIndexOf(learnedIds, k) < 0 then -- 1204
			learnedIds[#learnedIds + 1] = k -- 1206
		end -- 1206
	end -- 1206
	local cursorX = bx -- 1211
	local badgeH = 26 -- 1212
	local rowCenterY = row1Y + 6 -- 1213
	do -- 1213
		i = 0 -- 1214
		while i < #learnedIds do -- 1214
			local tid = learnedIds[i + 1] -- 1215
			local rank = rg.ranks[tid] or 1 -- 1216
			local meta = resolveTalentVisual(tid, rg) -- 1217
			local badgeW = 62 -- 1218
			local pulse = self.crestPulseMap[tid] or 0 -- 1219
			local activeNow = tid == "guard" and rg.activeInvulnTicks > 0 or tid == "focus" and rg.activeReloadTicks > 0 or tid == "salvage" and rg.activeCraftTicks > 0 -- 1220
			local glowBoost = math.max( -- 1223
				pulse, -- 1223
				activeNow and 0.55 + 0.35 * math.sin(self.animTime * 8) or 0 -- 1223
			) -- 1223
			if glowBoost > 0.02 then -- 1223
				fillRadialGlow( -- 1226
					uiGlow, -- 1226
					cursorX + badgeW * 0.5, -- 1226
					rowCenterY, -- 1226
					badgeW * 0.72, -- 1226
					20, -- 1226
					toColor(meta.accentCore, 46 * glowBoost), -- 1226
					Color(meta.accent.r, meta.accent.g, meta.accent.b, 0), -- 1226
					10 -- 1226
				) -- 1226
			end -- 1226
			uiDraw:drawRoundedRect( -- 1228
				Rect(cursorX, rowCenterY - badgeH * 0.5, badgeW, badgeH), -- 1229
				4, -- 1230
				toColor(activeNow and PALETTE.inkWarm or PALETTE.inkWash, activeNow and 225 or 196), -- 1231
				(activeNow or pulse > 0.05) and 1.3 or 0.85, -- 1232
				toColor((activeNow or pulse > 0.05) and meta.accentCore or meta.accent, activeNow and 235 or 168) -- 1233
			) -- 1233
			drawTalentGlyph( -- 1235
				uiInkDraw, -- 1235
				cursorX + 15, -- 1235
				rowCenterY, -- 1235
				8.2, -- 1235
				tid, -- 1235
				meta.accent, -- 1235
				0.96, -- 1235
				meta.accentCore -- 1235
			) -- 1235
			ctx.texts:put( -- 1236
				"xs", -- 1237
				rankChinese(rank), -- 1238
				cursorX + 41, -- 1239
				rowCenterY, -- 1240
				toColor(meta.accentCore), -- 1241
				0.5, -- 1242
				0.5, -- 1243
				"Center", -- 1244
				0, -- 1245
				0.96, -- 1246
				0.08 -- 1247
			) -- 1247
			if tid == "guard" and rg.activeInvulnTicks > 0 then -- 1247
				local frac = clamp( -- 1251
					rg.activeInvulnTicks / math.max(1, rg.invulnTicksNow), -- 1251
					0, -- 1251
					1 -- 1251
				) -- 1251
				uiInkDraw:drawSegment( -- 1252
					Vec2(cursorX + 4, rowCenterY - badgeH * 0.5 + 2), -- 1253
					Vec2(cursorX + 4 + (badgeW - 8) * frac, rowCenterY - badgeH * 0.5 + 2), -- 1254
					2, -- 1255
					toColor(PALETTE.emerald, 240) -- 1256
				) -- 1256
			end -- 1256
			cursorX = cursorX + (badgeW + 6) -- 1259
			i = i + 1 -- 1214
		end -- 1214
	end -- 1214
	local ledgerTouch = ctx.input:isTouchMode() -- 1263
	local ledgerLabel = ctx.input.inputMode == "kbm" and "札记 V" or "札记" -- 1264
	local ledgerW = ctx.input.inputMode == "kbm" and 64 or (ledgerTouch and 76 or 48) -- 1265
	local ledgerH = ledgerTouch and math.max(badgeH, 36) or badgeH -- 1266
	local ledgerRect = Rect(cursorX, rowCenterY - ledgerH * 0.5, ledgerW, ledgerH) -- 1267
	self.ledgerButtonBox = ledgerRect -- 1268
	local ptrX = (ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 1269
	local ptrY = (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 1270
	local ledgerHover = not ctx.input:isTouchMode() and (ctx.input.uiInside or ctx.input.inside) and ledgerRect:containsPoint(Vec2(ptrX, ptrY)) -- 1271
	uiDraw:drawRoundedRect( -- 1272
		ledgerRect, -- 1273
		4, -- 1274
		toColor(ledgerHover and PALETTE.rougeSoft or PALETTE.inkWash, ledgerHover and 205 or 176), -- 1275
		0.9, -- 1276
		toColor(ledgerHover and PALETTE.amberCore or PALETTE.silkDim, ledgerHover and 225 or 155) -- 1277
	) -- 1277
	ctx.texts:put( -- 1279
		"xs", -- 1280
		ledgerLabel, -- 1281
		ledgerRect.x + ledgerRect.width * 0.5, -- 1282
		rowCenterY, -- 1283
		toColor(ledgerHover and PALETTE.textBright or PALETTE.amberCore), -- 1284
		0.5, -- 1285
		0.5, -- 1286
		"Center", -- 1287
		0.6, -- 1288
		0.92, -- 1289
		0.08 -- 1290
	) -- 1290
	local touchLandscape = ctx.input:shouldShowTouchControls() and ctx.uiW > ctx.uiH -- 1296
	local row2Y = touchLandscape and rowCenterY - 30 or 28 + safe.bottom -- 1297
	local wMeta = weaponMetaOf(rg.equippedWeapon) -- 1298
	local shownItems = {} -- 1299
	local shownKinds = {} -- 1300
	do -- 1300
		i = 0 -- 1301
		while i < #PICKUP_ORDER do -- 1301
			local k = PICKUP_ORDER[i + 1] -- 1302
			local cnt = rg.supplies[k] or 0 -- 1303
			if cnt > 0 then -- 1303
				shownItems[#shownItems + 1] = {kind = k, count = cnt} -- 1305
				shownKinds[#shownKinds + 1] = k -- 1306
			end -- 1306
			i = i + 1 -- 1301
		end -- 1301
	end -- 1301
	self.lastSuppliesShown = shownKinds -- 1309
	if touchLandscape and self.drawerState == "expanded" then -- 1309
		return -- 1311
	end -- 1311
	local woodCnt = rg.supplies.wood or 0 -- 1314
	local bellCnt = rg.supplies.bell or 0 -- 1315
	local craftReady = (rg.roomKey == "escort2" or rg.roomKey == "escort3") and (woodCnt >= 2 or woodCnt >= 1 and bellCnt >= 1) and rg.equippedWeapon == "standard_gun" -- 1316
	local sx = bx -- 1321
	local weaponW = 86 -- 1322
	local pillH = 24 -- 1323
	if not touchLandscape then -- 1323
		local stripW = weaponW + 6 + #shownItems * 59 + (craftReady and 68 or 0) + 28 -- 1325
		drawSilkVeil( -- 1326
			uiDraw, -- 1326
			uiArt, -- 1326
			"rg_satchel_veil", -- 1326
			bx + stripW * 0.45, -- 1326
			row2Y, -- 1326
			stripW + 32, -- 1326
			34, -- 1326
			PALETTE.inkWash, -- 1326
			0.56, -- 1326
			-1 -- 1326
		) -- 1326
	end -- 1326
	uiDraw:drawRoundedRect( -- 1328
		Rect(sx, row2Y - pillH * 0.5, weaponW, pillH), -- 1329
		4, -- 1330
		toColor(PALETTE.inkWash, 185), -- 1331
		0.85, -- 1332
		toColor(wMeta.accent, 160) -- 1333
	) -- 1333
	drawReloadPatternGlyph( -- 1335
		uiInkDraw, -- 1335
		sx + 14, -- 1335
		row2Y, -- 1335
		7.2, -- 1335
		wMeta.effect, -- 1335
		wMeta.accent, -- 1335
		0.94 -- 1335
	) -- 1335
	ctx.texts:put( -- 1336
		"xs", -- 1336
		wMeta.shortName, -- 1336
		sx + 26, -- 1336
		row2Y, -- 1336
		toColor(wMeta.accent), -- 1336
		0, -- 1336
		0.5, -- 1336
		"Left", -- 1336
		0.5, -- 1336
		0.94, -- 1336
		0.08 -- 1336
	) -- 1336
	sx = sx + (weaponW + 6) -- 1337
	do -- 1337
		i = 0 -- 1339
		while i < #shownItems do -- 1339
			local it = shownItems[i + 1] -- 1340
			local pm = pickupMetaOf(it.kind) -- 1341
			local bounce = self.pickupBounceMap[it.kind] or 0 -- 1342
			local shake = self.pickupShakeMap[it.kind] or 0 -- 1343
			local shakeX = shake > 0 and math.sin(self.animTime * 56) * 3.2 * (shake / 0.42) or 0 -- 1344
			local liftY = bounce > 0 and math.sin(bounce / 0.52 * math.pi) * 5 or 0 -- 1345
			local itemW = 54 -- 1346
			local rx = sx + shakeX -- 1347
			local ry = row2Y + liftY -- 1348
			local isHot = bounce > 0.02 or craftReady and (it.kind == "wood" or it.kind == "bell") -- 1349
			local bdCol = shake > 0.02 and PALETTE.rouge or (isHot and PALETTE.amberCore or pm.accent) -- 1350
			if isHot then -- 1350
				local ga = bounce > 0.02 and 48 * (bounce / 0.52) or 24 + 12 * math.sin(self.animTime * 4.5) -- 1353
				fillRadialGlow( -- 1354
					uiGlow, -- 1354
					rx + itemW * 0.5, -- 1354
					ry, -- 1354
					34, -- 1354
					16, -- 1354
					toColor(PALETTE.amberCore, ga), -- 1354
					Color(214, 186, 146, 0), -- 1354
					10 -- 1354
				) -- 1354
			end -- 1354
			uiDraw:drawRoundedRect( -- 1356
				Rect(rx, ry - pillH * 0.5, itemW, pillH), -- 1357
				4, -- 1358
				toColor(shake > 0.02 and PALETTE.inkWarm or PALETTE.inkWash, 192), -- 1359
				(isHot or shake > 0.02) and 1.2 or 0.8, -- 1360
				toColor(bdCol, (isHot or shake > 0.02) and 225 or 148) -- 1361
			) -- 1361
			drawPickupGlyph( -- 1363
				uiInkDraw, -- 1363
				rx + 14, -- 1363
				ry, -- 1363
				7.2, -- 1363
				it.kind, -- 1363
				0.96 -- 1363
			) -- 1363
			ctx.texts:put( -- 1364
				"xs", -- 1365
				"×" .. tostring(it.count), -- 1366
				rx + 37, -- 1367
				ry, -- 1368
				toColor(pm.accentCore), -- 1369
				0.5, -- 1370
				0.5, -- 1371
				"Center", -- 1372
				0, -- 1373
				0.96, -- 1374
				0.08 -- 1375
			) -- 1375
			local popIdx = 0 -- 1378
			do -- 1378
				popIdx = 0 -- 1379
				while popIdx < #self.pickupPops do -- 1379
					local pop = self.pickupPops[popIdx + 1] -- 1380
					if pop.kind == it.kind then -- 1380
						local prog = 1 - pop.timer / pop.maxTimer -- 1382
						ctx.texts:put( -- 1383
							"xs", -- 1384
							"+1", -- 1385
							rx + itemW * 0.5, -- 1386
							ry + 16 + prog * 14, -- 1387
							toColor(PALETTE.amberCore), -- 1388
							0.5, -- 1389
							0.5, -- 1390
							"Center", -- 1391
							0, -- 1392
							1 - prog, -- 1393
							0.08 -- 1394
						) -- 1394
						break -- 1396
					end -- 1396
					popIdx = popIdx + 1 -- 1379
				end -- 1379
			end -- 1379
			sx = sx + (itemW + 5) -- 1399
			i = i + 1 -- 1339
		end -- 1339
	end -- 1339
	if craftReady then -- 1339
		local breathe = 0.72 + 0.28 * math.sin(self.animTime * 4.2) -- 1403
		uiDraw:drawRoundedRect( -- 1404
			Rect(sx, row2Y - pillH * 0.5, 62, pillH), -- 1404
			4, -- 1404
			toColor(PALETTE.inkWarm, 185), -- 1404
			0.95, -- 1404
			toColor(PALETTE.amberCore, 210 * breathe) -- 1404
		) -- 1404
		ctx.texts:put( -- 1405
			"xs", -- 1405
			"足改制", -- 1405
			sx + 31, -- 1405
			row2Y, -- 1405
			toColor(PALETTE.amberCore), -- 1405
			0.5, -- 1405
			0.5, -- 1405
			"Center", -- 1405
			0.6, -- 1405
			0.94 * breathe, -- 1405
			0.08 -- 1405
		) -- 1405
	end -- 1405
end -- 1170
function RoguelikeUiPlugin.prototype.drawExpandedTalentCards(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe) -- 1411
	local offers = rg.offers -- 1420
	local touchMode = ctx.input:isTouchMode() -- 1421
	local mode = ctx.input.inputMode -- 1422
	local boxes = ____exports.computeRoguelikeCardRects( -- 1423
		ctx.uiW, -- 1423
		ctx.uiH, -- 1423
		#offers, -- 1423
		true, -- 1423
		touchMode, -- 1423
		safe.top -- 1423
	) -- 1423
	self.lastCardBoxes = boxes -- 1424
	local appear = easeOutCubic(self.expandAnimT) -- 1425
	local slowFrac = clamp((1 - self.focusScale) / (1 - EXPANDED_FOCUS_SCALE), 0, 1) -- 1426
	fillVGradRect( -- 1429
		uiDraw, -- 1430
		0, -- 1431
		ctx.uiH * 0.36, -- 1432
		ctx.uiW, -- 1433
		ctx.uiH * 0.64, -- 1434
		Color(9, 12, 19, 0), -- 1435
		Color( -- 1436
			9, -- 1436
			12, -- 1436
			19, -- 1436
			math.floor((138 + 42 * slowFrac) * appear + 0.5) -- 1436
		) -- 1436
	) -- 1436
	local firstBox = boxes[1] -- 1440
	local headY = firstBox.y + firstBox.height + 28 -- 1441
	local cx = ctx.uiW * 0.5 -- 1442
	drawSilkVeil( -- 1443
		uiDraw, -- 1443
		uiArt, -- 1443
		"rg_exp_head_veil", -- 1443
		cx, -- 1443
		headY, -- 1443
		440, -- 1443
		30, -- 1443
		PALETTE.inkWash, -- 1443
		0.78 * appear, -- 1443
		-1 -- 1443
	) -- 1443
	drawHairline( -- 1444
		uiInkDraw, -- 1444
		uiArt, -- 1444
		"rg_exp_head_line", -- 1444
		cx, -- 1444
		headY + 15, -- 1444
		360, -- 1444
		PALETTE.amber, -- 1444
		0.54 * appear, -- 1444
		true, -- 1444
		2 -- 1444
	) -- 1444
	local headText = mode == "gamepad" and ("途中整备 · 择一军筹（LB/RB 择项 · " .. getActiveTarget():keyTagFor("confirm", "gamepad", ctx.input.gamepadLayout)) .. " / L3 落印）" or (touchMode and "途中整备 · 择一军筹 · 轻触卡面直接落印" or "途中整备 · 择一军筹 · 按 1 / 2 / 3 或点击落印") -- 1445
	ctx.texts:put( -- 1450
		"xs", -- 1450
		headText, -- 1450
		cx, -- 1450
		headY, -- 1450
		toColor(PALETTE.amberCore), -- 1450
		0.5, -- 1450
		0.5, -- 1450
		"Center", -- 1450
		1, -- 1450
		0.96 * appear, -- 1450
		0.08 -- 1450
	) -- 1450
	local lastBox = boxes[#boxes] -- 1453
	local togW = touchMode and 76 or 54 -- 1454
	local togH = touchMode and 34 or 24 -- 1455
	local togX = math.min(ctx.uiW - togW - 18 - safe.right, lastBox.x + lastBox.width - togW) -- 1456
	local togRect = Rect(togX, headY - togH * 0.5, togW, togH) -- 1457
	self.expandToggleBox = togRect -- 1458
	local expPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1459
	local expTogHot = not touchMode and (ctx.input.uiInside or ctx.input.inside) and togRect:containsPoint(expPtr) -- 1460
	uiDraw:drawRoundedRect( -- 1461
		togRect, -- 1461
		5, -- 1461
		toColor(expTogHot and PALETTE.inkWarm or PALETTE.inkWash, (expTogHot and 225 or 185) * appear), -- 1461
		expTogHot and 1.15 or 0.85, -- 1461
		toColor(expTogHot and PALETTE.amberCore or PALETTE.silkDim, (expTogHot and 225 or 165) * appear) -- 1461
	) -- 1461
	ctx.texts:put( -- 1462
		"xs", -- 1462
		"收束", -- 1462
		togRect.x + togW * 0.5, -- 1462
		headY, -- 1462
		toColor(expTogHot and PALETTE.amberCore or PALETTE.textMid), -- 1462
		0.5, -- 1462
		0.5, -- 1462
		"Center", -- 1462
		0.6, -- 1462
		(expTogHot and 0.98 or 0.88) * appear, -- 1462
		0.08 -- 1462
	) -- 1462
	local i = 0 -- 1465
	do -- 1465
		i = 0 -- 1466
		while i < #offers do -- 1466
			do -- 1466
				local tid = offers[i + 1] -- 1467
				local baseBox = boxes[i + 1] -- 1468
				local cardStagger = easeOutCubic(clamp((self.staggerTime - i * 0.055) / 0.24, 0, 1)) -- 1469
				local alpha = cardStagger * appear -- 1470
				if alpha <= 0.01 then -- 1470
					goto __continue212 -- 1472
				end -- 1472
				local lift = (self.cardLiftT[i + 1] or 0) * 10 -- 1474
				local slideY = (1 - cardStagger) * -22 -- 1475
				local x = baseBox.x -- 1476
				local y = baseBox.y + slideY + lift -- 1477
				local w = baseBox.width -- 1478
				local h = baseBox.height -- 1479
				local isHot = mode == "gamepad" and i == self.focusedSlot or mode ~= "gamepad" and i == self.hoverSlot -- 1480
				self:drawSingleTalentCard( -- 1482
					uiDraw, -- 1482
					uiInkDraw, -- 1482
					uiArt, -- 1482
					uiGlow, -- 1482
					ctx, -- 1482
					rg, -- 1482
					tid, -- 1482
					i, -- 1482
					x, -- 1482
					y, -- 1482
					w, -- 1482
					h, -- 1482
					isHot, -- 1482
					alpha, -- 1482
					mode -- 1482
				) -- 1482
			end -- 1482
			::__continue212:: -- 1482
			i = i + 1 -- 1466
		end -- 1466
	end -- 1466
end -- 1411
function RoguelikeUiPlugin.prototype.drawSingleTalentCard(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, tid, slotIdx, x, y, w, h, isHot, alpha, mode) -- 1486
	local meta = resolveTalentVisual(tid, rg) -- 1503
	local curRank = rg.ranks[tid] or 0 -- 1504
	local cx = x + w * 0.5 -- 1505
	local cy = y + h * 0.5 -- 1506
	local accent = isHot and PALETTE.rouge or meta.accent -- 1507
	uiArt:tryPlace( -- 1510
		"ink_frame_mask", -- 1510
		"rg_card_sh_" .. tostring(slotIdx), -- 1510
		cx, -- 1510
		cy - 4, -- 1510
		w + 26, -- 1510
		h + 24, -- 1510
		{ -- 1510
			color = toColor(PALETTE.voidDark), -- 1511
			opacity = 0.72 * alpha, -- 1511
			layer = -1 -- 1511
		} -- 1511
	) -- 1511
	if isHot then -- 1511
		local breathe = 0.86 + 0.14 * math.sin(self.animTime * 4) -- 1514
		fillRadialGlow( -- 1515
			uiGlow, -- 1515
			cx, -- 1515
			cy, -- 1515
			w * 0.74, -- 1515
			h * 0.64, -- 1515
			toColor(PALETTE.rouge, 34 * breathe * alpha), -- 1515
			Color(182, 58, 56, 0), -- 1515
			14 -- 1515
		) -- 1515
	end -- 1515
	local bgCol = isHot and Color( -- 1519
		28, -- 1519
		22, -- 1519
		27, -- 1519
		math.floor(244 * alpha + 0.5) -- 1519
	) or Color( -- 1519
		15, -- 1519
		18, -- 1519
		26, -- 1519
		math.floor(234 * alpha + 0.5) -- 1519
	) -- 1519
	local bdCol = toColor(isHot and PALETTE.rouge or meta.accent, (isHot and 235 or 155) * alpha) -- 1520
	uiDraw:drawRoundedRect( -- 1521
		Rect(x, y, w, h), -- 1521
		5, -- 1521
		bgCol, -- 1521
		isHot and 1.55 or 0.95, -- 1521
		bdCol -- 1521
	) -- 1521
	uiDraw:drawRect( -- 1523
		Rect(x + 5, y + 5, w - 10, h - 10), -- 1523
		Color(0, 0, 0, 0), -- 1523
		0.65, -- 1523
		toColor(isHot and PALETTE.amberCore or PALETTE.silkDim, (isHot and 115 or 68) * alpha) -- 1523
	) -- 1523
	drawFiligreeCorners( -- 1525
		uiInkDraw, -- 1525
		uiArt, -- 1525
		"rg_card_cn_" .. tostring(slotIdx), -- 1525
		x + 2, -- 1525
		y + 2, -- 1525
		w - 4, -- 1525
		h - 4, -- 1525
		accent, -- 1525
		(isHot and 0.94 or 0.62) * alpha, -- 1525
		22, -- 1525
		false, -- 1525
		3 -- 1525
	) -- 1525
	local topY = y + h - 22 -- 1528
	ctx.texts:put( -- 1529
		"xs", -- 1529
		meta.category, -- 1529
		x + 16, -- 1529
		topY, -- 1529
		toColor(meta.accentCore), -- 1529
		0, -- 1529
		0.5, -- 1529
		"Left", -- 1529
		1.2, -- 1529
		0.88 * alpha, -- 1529
		0.08 -- 1529
	) -- 1529
	local maxPips = math.max(curRank + 1, 3) -- 1532
	local pipStartX = x + w - 16 - (maxPips - 1) * 12 -- 1533
	local k = 0 -- 1534
	do -- 1534
		k = 0 -- 1535
		while k < maxPips do -- 1535
			local px = pipStartX + k * 12 -- 1536
			if k < curRank then -- 1536
				drawDiamond( -- 1538
					uiInkDraw, -- 1538
					px, -- 1538
					topY, -- 1538
					4, -- 1538
					4, -- 1538
					toColor(meta.accentCore, 230 * alpha) -- 1538
				) -- 1538
			elseif k == curRank then -- 1538
				drawDiamond( -- 1540
					uiInkDraw, -- 1540
					px, -- 1540
					topY, -- 1540
					4.4, -- 1540
					4.4, -- 1540
					toColor(isHot and PALETTE.rouge or PALETTE.amber, 220 * alpha), -- 1540
					1, -- 1540
					toColor(PALETTE.textBright, 220 * alpha) -- 1540
				) -- 1540
			else -- 1540
				drawDiamond( -- 1542
					uiInkDraw, -- 1542
					px, -- 1542
					topY, -- 1542
					3.2, -- 1542
					3.2, -- 1542
					Color(0, 0, 0, 0), -- 1542
					0.85, -- 1542
					toColor(PALETTE.silkDim, 130 * alpha) -- 1542
				) -- 1542
			end -- 1542
			k = k + 1 -- 1535
		end -- 1535
	end -- 1535
	drawHairline( -- 1546
		uiInkDraw, -- 1546
		uiArt, -- 1546
		"rg_card_hl_" .. tostring(slotIdx), -- 1546
		cx, -- 1546
		topY - 14, -- 1546
		w - 28, -- 1546
		accent, -- 1546
		0.45 * alpha, -- 1546
		false, -- 1546
		2 -- 1546
	) -- 1546
	local iconY = y + h - 76 -- 1549
	uiArt:tryPlace( -- 1550
		"ink_enso_fine", -- 1550
		"rg_card_enso_" .. tostring(slotIdx), -- 1550
		cx, -- 1550
		iconY, -- 1550
		62, -- 1550
		62, -- 1550
		{ -- 1550
			color = toColor(isHot and PALETTE.amberCore or meta.accent), -- 1551
			opacity = (isHot and 0.64 or 0.36) * alpha, -- 1551
			angle = self.animTime * (isHot and 16 or 6), -- 1551
			layer = 2 -- 1551
		} -- 1551
	) -- 1551
	fillRadialGlow( -- 1553
		uiGlow, -- 1553
		cx, -- 1553
		iconY, -- 1553
		34, -- 1553
		34, -- 1553
		toColor(meta.accent, (isHot and 42 or 20) * alpha), -- 1553
		Color(meta.accent.r, meta.accent.g, meta.accent.b, 0), -- 1553
		12 -- 1553
	) -- 1553
	drawTalentGlyph( -- 1554
		uiInkDraw, -- 1554
		cx, -- 1554
		iconY, -- 1554
		22, -- 1554
		tid, -- 1554
		isHot and meta.accentCore or meta.accent, -- 1554
		alpha, -- 1554
		isHot and PALETTE.textBright or meta.accentCore -- 1554
	) -- 1554
	local titleY = y + 114 -- 1557
	ctx.texts:put( -- 1558
		"md", -- 1559
		meta.title, -- 1560
		cx, -- 1561
		titleY, -- 1562
		toColor(isHot and PALETTE.textBright or meta.accentCore), -- 1563
		0.5, -- 1564
		0.5, -- 1565
		"Center", -- 1566
		5, -- 1567
		0.98 * alpha, -- 1568
		0.1 -- 1569
	) -- 1569
	ctx.texts:put( -- 1573
		"xs", -- 1574
		meta:shortEffect(rg, curRank), -- 1575
		cx, -- 1576
		titleY - 26, -- 1577
		toColor(isHot and PALETTE.amberCore or PALETTE.textBright), -- 1578
		0.5, -- 1579
		0.5, -- 1580
		"Center", -- 1581
		0.6, -- 1582
		0.96 * alpha, -- 1583
		0.08 -- 1584
	) -- 1584
	ctx.texts:put( -- 1586
		"xs", -- 1587
		meta:subEffect(rg, curRank), -- 1588
		cx, -- 1589
		titleY - 46, -- 1590
		toColor(PALETTE.textMid), -- 1591
		0.5, -- 1592
		0.5, -- 1593
		"Center", -- 1594
		0.4, -- 1595
		0.86 * alpha, -- 1596
		0.08 -- 1597
	) -- 1597
	local whisperAlpha = (isHot and 0.9 or (mode == "touch" and 0.62 or 0.36)) * alpha -- 1601
	ctx.texts:put( -- 1602
		"xs", -- 1603
		meta.whisper, -- 1604
		cx, -- 1605
		y + 44, -- 1606
		toColor(isHot and PALETTE.amberCore or PALETTE.textDim), -- 1607
		0.5, -- 1608
		0.5, -- 1609
		"Center", -- 1610
		0.2, -- 1611
		whisperAlpha, -- 1612
		0.06 -- 1613
	) -- 1613
	local footY = y + 18 -- 1617
	if isHot then -- 1617
		drawSilkRibbon( -- 1619
			uiDraw, -- 1619
			uiArt, -- 1619
			"rg_card_rib_" .. tostring(slotIdx), -- 1619
			cx, -- 1619
			footY, -- 1619
			w - 18, -- 1619
			24, -- 1619
			PALETTE.rougeSoft, -- 1619
			0.56 * alpha, -- 1619
			1 -- 1619
		) -- 1619
	end -- 1619
	if mode == "kbm" then -- 1619
		drawSilkKeycap( -- 1622
			uiInkDraw, -- 1622
			ctx.texts, -- 1622
			cx - 42, -- 1622
			footY - 10, -- 1622
			22, -- 1622
			20, -- 1622
			"" .. tostring(slotIdx + 1), -- 1622
			accent, -- 1622
			alpha, -- 1622
			isHot -- 1622
		) -- 1622
		ctx.texts:put( -- 1623
			"xs", -- 1623
			isHot and "落印习得" or "习得", -- 1623
			cx - 12, -- 1623
			footY, -- 1623
			toColor(isHot and PALETTE.textBright or PALETTE.textMid), -- 1623
			0, -- 1623
			0.5, -- 1623
			"Left", -- 1623
			1, -- 1623
			0.94 * alpha, -- 1623
			0.08 -- 1623
		) -- 1623
	elseif mode == "gamepad" then -- 1623
		local label = isHot and "◆ L3 落印 ◆" or ("第" .. rankChinese(slotIdx + 1)) .. "筹" -- 1625
		ctx.texts:put( -- 1626
			"xs", -- 1626
			label, -- 1626
			cx, -- 1626
			footY, -- 1626
			toColor(isHot and PALETTE.amberCore or PALETTE.textDim), -- 1626
			0.5, -- 1626
			0.5, -- 1626
			"Center", -- 1626
			1, -- 1626
			0.94 * alpha, -- 1626
			0.08 -- 1626
		) -- 1626
	else -- 1626
		ctx.texts:put( -- 1628
			"xs", -- 1628
			"轻触落印", -- 1628
			cx, -- 1628
			footY, -- 1628
			toColor(PALETTE.amberCore), -- 1628
			0.5, -- 1628
			0.5, -- 1628
			"Center", -- 1628
			1.2, -- 1628
			0.95 * alpha, -- 1628
			0.08 -- 1628
		) -- 1628
	end -- 1628
end -- 1486
function RoguelikeUiPlugin.prototype.drawCompactTalentTallies(self, uiDraw, uiInkDraw, uiArt, ctx, rg, safe) -- 1634
	local offers = rg.offers -- 1642
	local touchMode = ctx.input:isTouchMode() -- 1643
	local mode = ctx.input.inputMode -- 1644
	local boxes = ____exports.computeRoguelikeCardRects( -- 1645
		ctx.uiW, -- 1645
		ctx.uiH, -- 1645
		#offers, -- 1645
		false, -- 1645
		touchMode, -- 1645
		safe.top -- 1645
	) -- 1645
	self.lastCardBoxes = boxes -- 1646
	local i = 0 -- 1648
	do -- 1648
		i = 0 -- 1649
		while i < #offers do -- 1649
			local tid = offers[i + 1] -- 1650
			local box = boxes[i + 1] -- 1651
			local meta = resolveTalentVisual(tid, rg) -- 1652
			local isHot = mode == "gamepad" and i == self.focusedSlot or mode ~= "gamepad" and i == self.hoverSlot -- 1653
			local cy = box.y + box.height * 0.5 -- 1655
			local bdCol = isHot and PALETTE.rouge or meta.accent -- 1656
			uiDraw:drawRoundedRect( -- 1658
				box, -- 1659
				4, -- 1660
				toColor(isHot and PALETTE.inkWarm or PALETTE.panelBgDeep, isHot and 236 or 210), -- 1661
				isHot and 1.4 or 0.9, -- 1662
				toColor(bdCol, isHot and 235 or 178) -- 1663
			) -- 1663
			drawTalentGlyph( -- 1665
				uiInkDraw, -- 1665
				box.x + 20, -- 1665
				cy, -- 1665
				10.5, -- 1665
				tid, -- 1665
				meta.accent, -- 1665
				0.96, -- 1665
				meta.accentCore -- 1665
			) -- 1665
			if mode == "kbm" then -- 1665
				drawSilkKeycap( -- 1667
					uiInkDraw, -- 1667
					ctx.texts, -- 1667
					box.x + 36, -- 1667
					cy - 10, -- 1667
					20, -- 1667
					20, -- 1667
					"" .. tostring(i + 1), -- 1667
					bdCol, -- 1667
					0.95, -- 1667
					isHot -- 1667
				) -- 1667
				ctx.texts:put( -- 1668
					"xs", -- 1668
					meta.title, -- 1668
					box.x + 62, -- 1668
					cy + 7, -- 1668
					toColor(PALETTE.textBright), -- 1668
					0, -- 1668
					0.5, -- 1668
					"Left", -- 1668
					0.8, -- 1668
					0.96, -- 1668
					0.08 -- 1668
				) -- 1668
				ctx.texts:put( -- 1669
					"xs", -- 1669
					meta:shortEffect(rg, rg.ranks[tid] or 0), -- 1669
					box.x + 62, -- 1669
					cy - 8, -- 1669
					toColor(meta.accentCore), -- 1669
					0, -- 1669
					0.5, -- 1669
					"Left", -- 1669
					0.2, -- 1669
					0.82, -- 1669
					0.06 -- 1669
				) -- 1669
			else -- 1669
				drawBlossomDot( -- 1671
					uiInkDraw, -- 1671
					uiArt, -- 1671
					"rg_cmp_dot_" .. tostring(i), -- 1671
					box.x + 38, -- 1671
					cy, -- 1671
					isHot and 11 or 7, -- 1671
					bdCol, -- 1671
					0.95, -- 1671
					4 -- 1671
				) -- 1671
				ctx.texts:put( -- 1672
					"xs", -- 1672
					(meta.title .. " · ") .. meta.category, -- 1672
					box.x + 50, -- 1672
					cy + 7, -- 1672
					toColor(PALETTE.textBright), -- 1672
					0, -- 1672
					0.5, -- 1672
					"Left", -- 1672
					0.6, -- 1672
					0.96, -- 1672
					0.08 -- 1672
				) -- 1672
				ctx.texts:put( -- 1673
					"xs", -- 1673
					meta:shortEffect(rg, rg.ranks[tid] or 0), -- 1673
					box.x + 50, -- 1673
					cy - 8, -- 1673
					toColor(meta.accentCore), -- 1673
					0, -- 1673
					0.5, -- 1673
					"Left", -- 1673
					0.2, -- 1673
					0.82, -- 1673
					0.06 -- 1673
				) -- 1673
			end -- 1673
			i = i + 1 -- 1649
		end -- 1649
	end -- 1649
	local last = boxes[#boxes] -- 1678
	local cTogW = touchMode and 76 or 50 -- 1679
	local cTogH = touchMode and 36 or 26 -- 1680
	local togRect = Rect( -- 1681
		math.min(ctx.uiW - cTogW - 10 - safe.right, last.x + last.width + 8), -- 1681
		last.y + (last.height - cTogH) * 0.5, -- 1681
		cTogW, -- 1681
		cTogH -- 1681
	) -- 1681
	self.expandToggleBox = togRect -- 1682
	local cmpPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1683
	local cmpTogHot = not touchMode and (ctx.input.uiInside or ctx.input.inside) and togRect:containsPoint(cmpPtr) -- 1684
	uiDraw:drawRoundedRect( -- 1685
		togRect, -- 1685
		5, -- 1685
		toColor(cmpTogHot and PALETTE.rougeSoft or PALETTE.inkWash, cmpTogHot and 225 or 190), -- 1685
		cmpTogHot and 1.2 or 0.9, -- 1685
		toColor(cmpTogHot and PALETTE.amberCore or PALETTE.amber, cmpTogHot and 235 or 175) -- 1685
	) -- 1685
	ctx.texts:put( -- 1686
		"xs", -- 1686
		"展开", -- 1686
		togRect.x + cTogW * 0.5, -- 1686
		togRect.y + cTogH * 0.5, -- 1686
		toColor(cmpTogHot and PALETTE.textBright or PALETTE.amberCore), -- 1686
		0.5, -- 1686
		0.5, -- 1686
		"Center", -- 1686
		0.6, -- 1686
		cmpTogHot and 0.98 or 0.92, -- 1686
		0.08 -- 1686
	) -- 1686
end -- 1634
function RoguelikeUiPlugin.prototype.drawSealAndAbsorb(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, anim) -- 1691
	local meta = resolveTalentVisual(anim.talentId, rg) -- 1700
	local pb = anim.pickedBox -- 1701
	local pcx = pb.x + pb.width * 0.5 -- 1702
	local pcy = pb.y + pb.height * 0.5 -- 1703
	if anim.elapsed < anim.sealDuration then -- 1703
		local t = clamp(anim.elapsed / anim.sealDuration, 0, 1) -- 1706
		local i = 0 -- 1708
		do -- 1708
			i = 0 -- 1709
			while i < #anim.allBoxes do -- 1709
				do -- 1709
					if i == anim.pickedSlot then -- 1709
						goto __continue233 -- 1711
					end -- 1711
					local ob = anim.allBoxes[i + 1] -- 1713
					local dir = i < anim.pickedSlot and -1 or 1 -- 1714
					local drift = dir * easeOutCubic(t) * 26 -- 1715
					local oa = (1 - t) * 0.55 -- 1716
					uiDraw:drawRoundedRect( -- 1717
						Rect( -- 1717
							ob.x + drift, -- 1717
							ob.y - easeOutCubic(t) * 8, -- 1717
							ob.width, -- 1717
							ob.height -- 1717
						), -- 1717
						5, -- 1717
						Color( -- 1717
							15, -- 1717
							18, -- 1717
							26, -- 1717
							math.floor(180 * oa + 0.5) -- 1717
						), -- 1717
						0.8, -- 1717
						toColor(PALETTE.silkDim, 110 * oa) -- 1717
					) -- 1717
				end -- 1717
				::__continue233:: -- 1717
				i = i + 1 -- 1709
			end -- 1709
		end -- 1709
		local pop = 1 + (1 - easeOutCubic(t)) * 0.04 -- 1721
		local sw = pb.width * pop -- 1722
		local sh = pb.height * pop -- 1723
		local sx = pcx - sw * 0.5 -- 1724
		local sy = pcy - sh * 0.5 -- 1725
		fillRadialGlow( -- 1726
			uiGlow, -- 1726
			pcx, -- 1726
			pcy, -- 1726
			sw * 0.72, -- 1726
			sh * 0.62, -- 1726
			toColor(PALETTE.rouge, 56 * (1 - t * 0.4)), -- 1726
			Color(182, 58, 56, 0), -- 1726
			14 -- 1726
		) -- 1726
		uiDraw:drawRoundedRect( -- 1727
			Rect(sx, sy, sw, sh), -- 1727
			5, -- 1727
			Color(34, 22, 27, 245), -- 1727
			1.8, -- 1727
			toColor(PALETTE.rouge, 245) -- 1727
		) -- 1727
		drawTalentGlyph( -- 1728
			uiInkDraw, -- 1728
			pcx, -- 1728
			pcy + (anim.fromExpanded and 24 or 0), -- 1728
			anim.fromExpanded and 22 or 12, -- 1728
			anim.talentId, -- 1728
			meta.accentCore, -- 1728
			0.96, -- 1728
			PALETTE.textBright -- 1728
		) -- 1728
		ctx.texts:put( -- 1729
			"md", -- 1729
			meta.title, -- 1729
			pcx, -- 1729
			pcy - (anim.fromExpanded and 22 or 0), -- 1729
			toColor(PALETTE.textBright), -- 1729
			0.5, -- 1729
			0.5, -- 1729
			"Center", -- 1729
			4, -- 1729
			0.98, -- 1729
			0.1 -- 1729
		) -- 1729
		local slam = 1 + (1 - t) ^ 2 * 0.55 -- 1732
		drawLoneSeal( -- 1733
			uiInkDraw, -- 1734
			uiArt, -- 1735
			ctx.texts, -- 1736
			"rg_pick_seal", -- 1737
			pcx + (anim.fromExpanded and pb.width * 0.26 or pb.width * 0.34), -- 1738
			pcy - (anim.fromExpanded and pb.height * 0.22 or 0), -- 1739
			26 * slam, -- 1740
			50 * slam, -- 1741
			"契", -- 1742
			"印", -- 1743
			PALETTE.sealRedBright, -- 1744
			PALETTE.sealText, -- 1745
			0.96, -- 1746
			6 -- 1747
		) -- 1747
		return -- 1749
	end -- 1749
	local t = clamp( -- 1753
		(anim.elapsed - anim.sealDuration) / math.max(0.01, anim.absorbDuration), -- 1753
		0, -- 1753
		1 -- 1753
	) -- 1753
	local dest = self:computeAbsorbTargetUi(ctx, rg, anim.targetKind) -- 1754
	local ctrlX = (pcx + dest.x) * 0.5 -- 1755
	local ctrlY = math.max(pcy, dest.y) + 76 -- 1756
	local headT = easeInOutQuad(t) -- 1759
	local samples = 10 -- 1760
	local s = 0 -- 1761
	local prevPt -- 1762
	do -- 1762
		s = 0 -- 1763
		while s <= samples do -- 1763
			local u = math.max(0, headT - (samples - s) * 0.032) -- 1764
			local inv = 1 - u -- 1765
			local bx = inv * inv * pcx + 2 * inv * u * ctrlX + u * u * dest.x -- 1766
			local by = inv * inv * pcy + 2 * inv * u * ctrlY + u * u * dest.y -- 1767
			local pt = Vec2(bx, by) -- 1768
			if prevPt ~= nil then -- 1768
				local segA = s / samples * (1 - t * 0.35) -- 1770
				uiGlow:drawSegment( -- 1771
					prevPt, -- 1771
					pt, -- 1771
					1.6 + s / samples * 2.4, -- 1771
					toColor( -- 1771
						meta.accentCore, -- 1771
						math.floor(210 * segA + 0.5) -- 1771
					) -- 1771
				) -- 1771
			end -- 1771
			if s % 2 == 1 then -- 1771
				uiGlow:drawDot( -- 1774
					pt, -- 1774
					2 + s / samples * 2.2, -- 1774
					toColor( -- 1774
						PALETTE.amberCore, -- 1774
						math.floor(180 * (s / samples) * (1 - t * 0.3) + 0.5) -- 1774
					) -- 1774
				) -- 1774
			end -- 1774
			prevPt = pt -- 1776
			s = s + 1 -- 1763
		end -- 1763
	end -- 1763
	local invH = 1 - headT -- 1778
	local hx = invH * invH * pcx + 2 * invH * headT * ctrlX + headT * headT * dest.x -- 1779
	local hy = invH * invH * pcy + 2 * invH * headT * ctrlY + headT * headT * dest.y -- 1780
	fillRadialGlow( -- 1781
		uiGlow, -- 1781
		hx, -- 1781
		hy, -- 1781
		22, -- 1781
		22, -- 1781
		toColor(meta.accentCore, 96 * (1 - t * 0.3)), -- 1781
		Color(meta.accent.r, meta.accent.g, meta.accent.b, 0), -- 1781
		12 -- 1781
	) -- 1781
	drawDiamond( -- 1782
		uiInkDraw, -- 1782
		hx, -- 1782
		hy, -- 1782
		5.5, -- 1782
		5.5, -- 1782
		toColor(PALETTE.textBright, 240) -- 1782
	) -- 1782
end -- 1691
function RoguelikeUiPlugin.prototype.computeAbsorbTargetUi(self, ctx, rg, target) -- 1785
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 1786
	local bx = 28 + safe.left -- 1787
	local hpY = ctx.uiH - 56 - safe.top -- 1788
	if target == "hp" then -- 1788
		return { -- 1790
			x = bx + 44 + math.min(5, rg.maxHp) * 52, -- 1790
			y = hpY -- 1790
		} -- 1790
	end -- 1790
	if target == "gun" then -- 1790
		local p = ctx.p -- 1793
		return { -- 1794
			x = clamp( -- 1795
				ctx.cam:sx(p.player.x + p.player.facing * 14) / ctx.uiScale, -- 1795
				80, -- 1795
				ctx.uiW - 80 -- 1795
			), -- 1795
			y = clamp( -- 1796
				ctx.cam:sy(p.player.y + p.player.h * 0.62, p.player.depth) / ctx.uiScale, -- 1796
				80, -- 1796
				ctx.uiH - 80 -- 1796
			) -- 1796
		} -- 1796
	end -- 1796
	if target == "shoulder" then -- 1796
		local p = ctx.p -- 1800
		return { -- 1801
			x = clamp( -- 1802
				ctx.cam:sx(p.player.x) / ctx.uiScale, -- 1802
				80, -- 1802
				ctx.uiW - 80 -- 1802
			), -- 1802
			y = clamp( -- 1803
				ctx.cam:sy(p.player.y + p.player.h * 0.72, p.player.depth) / ctx.uiScale, -- 1803
				80, -- 1803
				ctx.uiH - 80 -- 1803
			) -- 1803
		} -- 1803
	end -- 1803
	if target == "satchel" then -- 1803
		return {x = bx + 86, y = hpY - 68} -- 1807
	end -- 1807
	return {x = bx + 64, y = hpY - 36} -- 1809
end -- 1785
function RoguelikeUiPlugin.prototype.drawSegmentClearRibbon(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, safe) -- 1814
	local elapsed = SEGMENT_BANNER_DURATION - self.segmentBannerT -- 1822
	local fadeIn = clamp(elapsed / 0.24, 0, 1) -- 1823
	local fadeOut = clamp(self.segmentBannerT / 0.36, 0, 1) -- 1824
	local alpha = easeOutCubic(fadeIn) * fadeOut -- 1825
	if alpha <= 0.01 then -- 1825
		return -- 1827
	end -- 1827
	local cx = ctx.uiW * 0.5 -- 1829
	local cy = ctx.uiH - 134 - safe.top -- 1830
	drawSilkVeil( -- 1831
		uiDraw, -- 1831
		uiArt, -- 1831
		"rg_seg_veil", -- 1831
		cx, -- 1831
		cy, -- 1831
		460, -- 1831
		74, -- 1831
		PALETTE.inkWash, -- 1831
		0.78 * alpha, -- 1831
		2 -- 1831
	) -- 1831
	drawMistCurve( -- 1832
		uiArt, -- 1832
		"rg_seg_mist", -- 1832
		cx, -- 1832
		cy, -- 1832
		420, -- 1832
		66, -- 1832
		PALETTE.amber, -- 1832
		0.24 * alpha, -- 1832
		2 -- 1832
	) -- 1832
	drawHairline( -- 1833
		uiInkDraw, -- 1833
		uiArt, -- 1833
		"rg_seg_top", -- 1833
		cx, -- 1833
		cy + 32, -- 1833
		320, -- 1833
		PALETTE.amberCore, -- 1833
		0.58 * alpha, -- 1833
		true, -- 1833
		4 -- 1833
	) -- 1833
	drawHairline( -- 1834
		uiInkDraw, -- 1834
		uiArt, -- 1834
		"rg_seg_bot", -- 1834
		cx, -- 1834
		cy - 32, -- 1834
		280, -- 1834
		PALETTE.silkDim, -- 1834
		0.44 * alpha, -- 1834
		false, -- 1834
		4 -- 1834
	) -- 1834
	fillRadialGlow( -- 1835
		uiGlow, -- 1835
		cx, -- 1835
		cy + 6, -- 1835
		130, -- 1835
		34, -- 1835
		toColor(PALETTE.amber, 26 * alpha), -- 1835
		Color(214, 186, 146, 0), -- 1835
		12 -- 1835
	) -- 1835
	ctx.texts:put( -- 1837
		"banner", -- 1837
		self.segmentBannerHeadline, -- 1837
		cx, -- 1837
		cy + 9, -- 1837
		toColor(PALETTE.textBright), -- 1837
		0.5, -- 1837
		0.5, -- 1837
		"Center", -- 1837
		8, -- 1837
		0.96 * alpha, -- 1837
		0.12 -- 1837
	) -- 1837
	ctx.texts:put( -- 1838
		"xs", -- 1838
		self.segmentBannerSub, -- 1838
		cx, -- 1838
		cy - 18, -- 1838
		toColor(PALETTE.amberCore), -- 1838
		0.5, -- 1838
		0.5, -- 1838
		"Center", -- 1838
		1.6, -- 1838
		0.92 * alpha, -- 1838
		0.08 -- 1838
	) -- 1838
end -- 1814
function RoguelikeUiPlugin.prototype.drawDeathRecapOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, snap) -- 1843
	local elapsed = DEATH_RECAP_DURATION - self.deathRecapT -- 1851
	local fadeIn = clamp(elapsed / 0.26, 0, 1) -- 1852
	local fadeOut = clamp(self.deathRecapT / 0.44, 0, 1) -- 1853
	local alpha = easeOutCubic(fadeIn) * fadeOut -- 1854
	if alpha <= 0.01 then -- 1854
		return -- 1856
	end -- 1856
	local cx = ctx.uiW * 0.5 -- 1858
	local cy = ctx.uiH * 0.52 -- 1859
	uiDraw:drawRect( -- 1862
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1862
		Color( -- 1862
			8, -- 1862
			10, -- 1862
			16, -- 1862
			math.floor(168 * alpha + 0.5) -- 1862
		) -- 1862
	) -- 1862
	drawMistCurve( -- 1863
		uiArt, -- 1863
		"rg_recap_mist", -- 1863
		cx, -- 1863
		cy, -- 1863
		640, -- 1863
		140, -- 1863
		PALETTE.rougeSoft, -- 1863
		0.24 * alpha, -- 1863
		1 -- 1863
	) -- 1863
	fillRadialGlow( -- 1864
		uiGlow, -- 1864
		cx, -- 1864
		cy + 20, -- 1864
		220, -- 1864
		110, -- 1864
		toColor(PALETTE.rouge, 26 * alpha), -- 1864
		Color(182, 58, 56, 0), -- 1864
		14 -- 1864
	) -- 1864
	ctx.texts:put( -- 1867
		"banner", -- 1867
		"折筹重整", -- 1867
		cx, -- 1867
		cy + 88, -- 1867
		toColor(PALETTE.textBright), -- 1867
		0.5, -- 1867
		0.5, -- 1867
		"Center", -- 1867
		10, -- 1867
		0.96 * alpha, -- 1867
		0.12 -- 1867
	) -- 1867
	drawHairline( -- 1868
		uiInkDraw, -- 1868
		uiArt, -- 1868
		"rg_recap_line", -- 1868
		cx, -- 1868
		cy + 48, -- 1868
		360, -- 1868
		PALETTE.rouge, -- 1868
		0.62 * alpha, -- 1868
		true, -- 1868
		3 -- 1868
	) -- 1868
	local scatterT = clamp((elapsed - 0.22) / 1.15, 0, 1) -- 1871
	local ids = {} -- 1872
	for k in pairs(snap.ranks) do -- 1873
		if snap.ranks[k] > 0 then -- 1873
			ids[#ids + 1] = k -- 1875
		end -- 1875
	end -- 1875
	if #ids > 0 then -- 1875
		local step = 76 -- 1879
		local startX = cx - (#ids - 1) * step * 0.5 -- 1880
		local i = 0 -- 1881
		do -- 1881
			i = 0 -- 1882
			while i < #ids do -- 1882
				local tid = ids[i + 1] -- 1883
				local meta = resolveTalentVisual(tid) -- 1884
				local dir = #ids == 1 and 0 or i - (#ids - 1) * 0.5 -- 1885
				local dx = dir * easeOutCubic(scatterT) * 28 -- 1886
				local dy = easeOutCubic(scatterT) * 24 -- 1887
				local chipA = alpha * (1 - scatterT * 0.85) -- 1888
				local ix = startX + i * step + dx -- 1889
				local iy = cy + 6 + dy -- 1890
				uiDraw:drawRoundedRect( -- 1891
					Rect(ix - 24, iy - 18, 48, 36), -- 1891
					4, -- 1891
					toColor(PALETTE.inkWash, 180 * chipA), -- 1891
					0.9, -- 1891
					toColor(meta.accent, 150 * chipA) -- 1891
				) -- 1891
				drawTalentGlyph( -- 1892
					uiInkDraw, -- 1892
					ix, -- 1892
					iy, -- 1892
					12, -- 1892
					tid, -- 1892
					meta.accent, -- 1892
					chipA, -- 1892
					meta.accentCore -- 1892
				) -- 1892
				if scatterT > 0.08 then -- 1892
					uiGlow:drawDot( -- 1895
						Vec2(ix + dir * 10, iy + 14 + scatterT * 14), -- 1895
						2, -- 1895
						toColor(PALETTE.silkDim, 140 * chipA) -- 1895
					) -- 1895
					uiGlow:drawDot( -- 1896
						Vec2(ix - dir * 8, iy + 8 + scatterT * 20), -- 1896
						1.6, -- 1896
						toColor(PALETTE.rouge, 130 * chipA) -- 1896
					) -- 1896
				end -- 1896
				i = i + 1 -- 1882
			end -- 1882
		end -- 1882
	end -- 1882
	local countText = snap.totalRanks > 0 and ("曾习" .. toChineseUpper(snap.totalRanks)) .. "筹" or "尚未择筹" -- 1901
	local summary = ((((("止步于「" .. snap.stageName) .. "」 · ") .. countText) .. " · ") .. weaponMetaOf(snap.weaponId).name) .. " · 筹散人安，重整再护" -- 1902
	ctx.texts:put( -- 1903
		"sm", -- 1903
		summary, -- 1903
		cx, -- 1903
		cy - 48, -- 1903
		toColor(PALETTE.amberCore), -- 1903
		0.5, -- 1903
		0.5, -- 1903
		"Center", -- 1903
		1, -- 1903
		0.94 * alpha, -- 1903
		0.08 -- 1903
	) -- 1903
	ctx.texts:put( -- 1904
		"xs", -- 1904
		"新一轮护送将自城外巷路再启", -- 1904
		cx, -- 1904
		cy - 82, -- 1904
		toColor(PALETTE.textDim), -- 1904
		0.5, -- 1904
		0.5, -- 1904
		"Center", -- 1904
		1.2, -- 1904
		0.78 * alpha, -- 1904
		0.06 -- 1904
	) -- 1904
	if ctx.p.escortFailed then -- 1904
		local btns = ____exports.computeEscortDeathButtons(ctx.uiW, ctx.uiH) -- 1906
		local boxes = {btns.retry, btns.title} -- 1907
		local dPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1908
		local dInside = not ctx.input:isTouchMode() and ctx.input.inputMode == "kbm" and (ctx.input.uiInside or ctx.input.inside) -- 1909
		local moved = math.abs(ctx.input.uiDx) + math.abs(ctx.input.uiDy) >= ctx.uiScale -- 1910
		do -- 1910
			local i = 0 -- 1911
			while i < #boxes do -- 1911
				local box = boxes[i + 1] -- 1912
				local hovered = dInside and box:containsPoint(dPtr) -- 1913
				if hovered and moved and self.deathSelected ~= i then -- 1913
					self.deathSelected = i -- 1915
					ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.44, 0.045) -- 1916
				end -- 1916
				local active = i == self.deathSelected or hovered -- 1918
				local color = active and PALETTE.amberCore or PALETTE.silkLine -- 1919
				uiDraw:drawRoundedRect( -- 1920
					box, -- 1920
					4, -- 1920
					toColor(active and PALETTE.inkWarm or PALETTE.inkWash, active and 236 or 210), -- 1920
					active and 1.45 or 1, -- 1920
					toColor(color) -- 1920
				) -- 1920
				ctx.texts:put( -- 1921
					"sm", -- 1921
					i == 0 and "重整再赴" or "返回标题", -- 1921
					box.x + box.width / 2, -- 1921
					box.y + box.height / 2, -- 1922
					toColor(active and PALETTE.textBright or color), -- 1922
					0.5, -- 1922
					0.5, -- 1922
					"Center" -- 1922
				) -- 1922
				i = i + 1 -- 1911
			end -- 1911
		end -- 1911
	end -- 1911
end -- 1843
function RoguelikeUiPlugin.prototype.drawBuildLedger(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe) -- 1929
	local appear = easeOutCubic(self.ledgerAnimT) -- 1938
	local cx = ctx.uiW * 0.5 -- 1939
	local pageW = math.min(ctx.uiW - 96 - safe.left - safe.right, 880) -- 1940
	local pageH = math.min(ctx.uiH - 116 - safe.top - safe.bottom, 504) -- 1941
	local px = cx - pageW * 0.5 -- 1942
	local py = (ctx.uiH - pageH) * 0.5 + (1 - appear) * -14 -- 1943
	local midY = py + pageH * 0.5 -- 1944
	self.ledgerPanelBox = Rect(px, py, pageW, pageH) -- 1945
	uiDraw:drawRect( -- 1948
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1948
		Color( -- 1948
			7, -- 1948
			9, -- 1948
			15, -- 1948
			math.floor(188 * appear + 0.5) -- 1948
		) -- 1948
	) -- 1948
	uiArt:tryPlace( -- 1949
		"ink_frame_mask", -- 1949
		"rg_led_sh", -- 1949
		cx, -- 1949
		midY - 6, -- 1949
		pageW + 52, -- 1949
		pageH + 46, -- 1949
		{ -- 1949
			color = toColor(PALETTE.voidDark), -- 1950
			opacity = 0.84 * appear, -- 1950
			layer = -1 -- 1950
		} -- 1950
	) -- 1950
	if not uiArt:tryPlace( -- 1950
		"ink_song_paper", -- 1952
		"rg_led_paper", -- 1952
		cx, -- 1952
		midY, -- 1952
		pageW, -- 1952
		pageH, -- 1952
		{opacity = 0.98 * appear, layer = 1} -- 1952
	) then -- 1952
		uiDraw:drawRect( -- 1953
			Rect(px, py, pageW, pageH), -- 1953
			toColor(PALETTE.xuanPaper, 248 * appear), -- 1953
			1, -- 1953
			toColor(PALETTE.silkDim, 180 * appear) -- 1953
		) -- 1953
	end -- 1953
	fillRadialGlow( -- 1955
		uiGlow, -- 1955
		cx, -- 1955
		midY + 36, -- 1955
		260, -- 1955
		140, -- 1955
		Color( -- 1955
			236, -- 1955
			224, -- 1955
			202, -- 1955
			math.floor(16 * appear + 0.5) -- 1955
		), -- 1955
		Color(236, 224, 202, 0), -- 1955
		14 -- 1955
	) -- 1955
	local inX = px + 36 -- 1958
	local inY = py + 28 -- 1959
	local inW = pageW - 72 -- 1960
	local inH = pageH - 56 -- 1961
	local redSilk = toColor(PALETTE.rouge, 118 * appear) -- 1962
	local redFaint = toColor(PALETTE.rouge, 56 * appear) -- 1963
	uiInkDraw:drawRect( -- 1964
		Rect(inX, inY, inW, inH), -- 1964
		Color(0, 0, 0, 0), -- 1964
		0.95, -- 1964
		redSilk -- 1964
	) -- 1964
	uiInkDraw:drawRect( -- 1965
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 1965
		Color(0, 0, 0, 0), -- 1965
		0.55, -- 1965
		redFaint -- 1965
	) -- 1965
	local headY = inY + inH - 26 -- 1968
	local routeZh = rg.routeTag == "drygoods" and " · 布行暗渡" or (rg.routeTag == "outer" and " · 外檐强行" or "") -- 1969
	ctx.texts:put( -- 1970
		"lg", -- 1970
		"行军札记", -- 1970
		inX + 18, -- 1970
		headY, -- 1970
		toColor(PALETTE.xuanInk), -- 1970
		0, -- 1970
		0.5, -- 1970
		"Left", -- 1970
		3, -- 1970
		0.96 * appear, -- 1970
		0 -- 1970
	) -- 1970
	local metaInfo = ((("筹号 " .. tostring(rg.seed)) .. "  ·  用时 ") .. mmss(rg.ticks)) .. routeZh -- 1971
	ctx.texts:put( -- 1972
		"xs", -- 1972
		metaInfo, -- 1972
		inX + 158, -- 1972
		headY - 2, -- 1972
		toColor(PALETTE.xuanInkSub), -- 1972
		0, -- 1972
		0.5, -- 1972
		"Left", -- 1972
		1, -- 1972
		0.88 * appear, -- 1972
		0 -- 1972
	) -- 1972
	local ledgerCloseTouch = ctx.input:isTouchMode() -- 1975
	local closeW = ledgerCloseTouch and 104 or 76 -- 1976
	local closeH = ledgerCloseTouch and 38 or 26 -- 1977
	local closeRect = Rect(inX + inW - closeW - 14, headY - closeH * 0.5, closeW, closeH) -- 1978
	self.ledgerCloseBox = closeRect -- 1979
	local ledPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1980
	local closeHot = not ctx.input:isTouchMode() and (ctx.input.uiInside or ctx.input.inside) and closeRect:containsPoint(ledPtr) -- 1981
	uiInkDraw:drawRect( -- 1982
		closeRect, -- 1982
		Color( -- 1982
			168, -- 1982
			46, -- 1982
			44, -- 1982
			math.floor((closeHot and 64 or 28) * appear + 0.5) -- 1982
		), -- 1982
		closeHot and 1.3 or 0.9, -- 1982
		toColor(PALETTE.rouge, (closeHot and 235 or 185) * appear) -- 1982
	) -- 1982
	ctx.texts:put( -- 1983
		"xs", -- 1983
		"合卷", -- 1983
		closeRect.x + closeW * 0.5, -- 1983
		headY, -- 1983
		toColor(PALETTE.rouge), -- 1983
		0.5, -- 1983
		0.5, -- 1983
		"Center", -- 1983
		1.4, -- 1983
		(closeHot and 1 or 0.92) * appear, -- 1983
		0 -- 1983
	) -- 1983
	uiInkDraw:drawSegment( -- 1984
		Vec2(inX + 12, headY - 20), -- 1984
		Vec2(inX + inW - 12, headY - 20), -- 1984
		0.85, -- 1984
		redSilk -- 1984
	) -- 1984
	local foldX = inX + inW * 0.48 -- 1987
	uiInkDraw:drawSegment( -- 1988
		Vec2(foldX - 3, inY + 12), -- 1988
		Vec2(foldX - 3, headY - 26), -- 1988
		0.65, -- 1988
		redFaint -- 1988
	) -- 1988
	uiInkDraw:drawSegment( -- 1989
		Vec2(foldX + 3, inY + 12), -- 1989
		Vec2(foldX + 3, headY - 26), -- 1989
		0.65, -- 1989
		redFaint -- 1989
	) -- 1989
	local leftX = inX + 18 -- 1992
	local leftW = foldX - leftX - 18 -- 1993
	local secTopY = headY - 40 -- 1994
	ctx.texts:put( -- 1995
		"sm", -- 1995
		"此行舆图与兵备", -- 1995
		leftX, -- 1995
		secTopY, -- 1995
		toColor(PALETTE.rouge), -- 1995
		0, -- 1995
		0.5, -- 1995
		"Left", -- 1995
		1.6, -- 1995
		0.92 * appear, -- 1995
		0 -- 1995
	) -- 1995
	local stY = secTopY - 34 -- 1998
	local stages = rg.stages -- 1999
	if #stages > 0 then -- 1999
		local sx0 = leftX + 14 -- 2001
		local sx1 = leftX + leftW - 14 -- 2002
		local step = #stages > 1 and (sx1 - sx0) / (#stages - 1) or 0 -- 2003
		uiInkDraw:drawSegment( -- 2004
			Vec2(sx0, stY), -- 2004
			Vec2(sx1, stY), -- 2004
			0.9, -- 2004
			toColor(PALETTE.xuanInkSub, 130 * appear) -- 2004
		) -- 2004
		local si = 0 -- 2005
		do -- 2005
			si = 0 -- 2006
			while si < #stages do -- 2006
				local st = stages[si + 1] -- 2007
				local nx = sx0 + si * step -- 2008
				if st.current then -- 2008
					drawDiamond( -- 2010
						uiInkDraw, -- 2010
						nx, -- 2010
						stY, -- 2010
						5.5, -- 2010
						5.5, -- 2010
						toColor(PALETTE.rouge, 235 * appear) -- 2010
					) -- 2010
				elseif st.cleared then -- 2010
					drawDiamond( -- 2012
						uiInkDraw, -- 2012
						nx, -- 2012
						stY, -- 2012
						4.5, -- 2012
						4.5, -- 2012
						toColor(PALETTE.xuanInk, 210 * appear) -- 2012
					) -- 2012
				else -- 2012
					drawDiamond( -- 2014
						uiInkDraw, -- 2014
						nx, -- 2014
						stY, -- 2014
						4, -- 2014
						4, -- 2014
						Color(232, 227, 216, 255), -- 2014
						0.9, -- 2014
						toColor(PALETTE.xuanInkSub, 150 * appear) -- 2014
					) -- 2014
				end -- 2014
				ctx.texts:put( -- 2016
					"xs", -- 2016
					st.label, -- 2016
					nx, -- 2016
					stY - 18, -- 2016
					toColor(st.current and PALETTE.rouge or PALETTE.xuanInk), -- 2016
					0.5, -- 2016
					0.5, -- 2016
					"Center", -- 2016
					0.2, -- 2016
					(st.current and 0.98 or 0.78) * appear, -- 2016
					0 -- 2016
				) -- 2016
				si = si + 1 -- 2006
			end -- 2006
		end -- 2006
	end -- 2006
	local gunBoxY = stY - 142 -- 2021
	local gunBoxH = 104 -- 2022
	local wMeta = weaponMetaOf(rg.equippedWeapon) -- 2023
	uiInkDraw:drawRect( -- 2024
		Rect(leftX, gunBoxY, leftW, gunBoxH), -- 2024
		Color( -- 2024
			32, -- 2024
			30, -- 2024
			32, -- 2024
			math.floor(14 * appear + 0.5) -- 2024
		), -- 2024
		0.85, -- 2024
		redFaint -- 2024
	) -- 2024
	ctx.texts:put( -- 2025
		"sm", -- 2025
		wMeta.name, -- 2025
		leftX + 12, -- 2025
		gunBoxY + gunBoxH - 20, -- 2025
		toColor(PALETTE.xuanInk), -- 2025
		0, -- 2025
		0.5, -- 2025
		"Left", -- 2025
		1.2, -- 2025
		0.96 * appear, -- 2025
		0 -- 2025
	) -- 2025
	ctx.texts:put( -- 2026
		"xs", -- 2026
		(((("装填 " .. tostring(rg.reloadTicksNow)) .. " 拍  ·  体力 ") .. tostring(rg.hp)) .. "/") .. tostring(rg.maxHp), -- 2026
		leftX + 12, -- 2026
		gunBoxY + gunBoxH - 44, -- 2026
		toColor(PALETTE.xuanInkSub), -- 2026
		0, -- 2026
		0.5, -- 2026
		"Left", -- 2026
		0.4, -- 2026
		0.88 * appear, -- 2026
		0 -- 2026
	) -- 2026
	ctx.texts:put( -- 2027
		"xs", -- 2027
		wMeta.desc, -- 2027
		leftX + 12, -- 2027
		gunBoxY + 26, -- 2027
		toColor(PALETTE.xuanInkSub), -- 2027
		0, -- 2027
		0.5, -- 2027
		"Left", -- 2027
		0.2, -- 2027
		0.82 * appear, -- 2027
		0 -- 2027
	) -- 2027
	local gridCx = leftX + leftW - 44 -- 2030
	local gridCy = gunBoxY + gunBoxH * 0.5 -- 2031
	local gStep = 22 -- 2032
	local gi = 0 -- 2033
	do -- 2033
		gi = 0 -- 2034
		while gi < #RELOAD_GRID do -- 2034
			local node = RELOAD_GRID[gi + 1] -- 2035
			local gx = gridCx + (node.col - 1) * gStep -- 2036
			local gy = gridCy + (node.row - 1) * gStep -- 2037
			local isEnhanced = wMeta.effect == "light" and node.kind == "lamp" or wMeta.effect == "echo" and node.kind == "bell" -- 2038
			if node.kind == "lamp" or node.kind == "bell" then -- 2038
				drawReloadPatternGlyph( -- 2041
					uiInkDraw, -- 2042
					gx, -- 2043
					gy, -- 2044
					isEnhanced and 8 or 6.2, -- 2045
					node.kind == "lamp" and "light" or "echo", -- 2046
					isEnhanced and PALETTE.rouge or PALETTE.xuanInkSub, -- 2047
					(isEnhanced and 0.96 or 0.55) * appear -- 2048
				) -- 2048
			else -- 2048
				uiInkDraw:drawDot( -- 2051
					Vec2(gx, gy), -- 2051
					(node.kind == "start" or node.kind == "target") and 3 or 2, -- 2051
					toColor(PALETTE.xuanInkSub, 150 * appear) -- 2051
				) -- 2051
			end -- 2051
			gi = gi + 1 -- 2034
		end -- 2034
	end -- 2034
	local invTitleY = gunBoxY - 22 -- 2056
	ctx.texts:put( -- 2057
		"xs", -- 2057
		"随身战备清点", -- 2057
		leftX, -- 2057
		invTitleY, -- 2057
		toColor(PALETTE.rouge), -- 2057
		0, -- 2057
		0.5, -- 2057
		"Left", -- 2057
		1.2, -- 2057
		0.88 * appear, -- 2057
		0 -- 2057
	) -- 2057
	local drawnInv = 0 -- 2058
	local ii = 0 -- 2059
	do -- 2059
		ii = 0 -- 2060
		while ii < #PICKUP_ORDER do -- 2060
			do -- 2060
				local k = PICKUP_ORDER[ii + 1] -- 2061
				local cnt = rg.supplies[k] or 0 -- 2062
				if cnt <= 0 then -- 2062
					goto __continue272 -- 2064
				end -- 2064
				local col = drawnInv % 2 -- 2066
				local row = math.floor(drawnInv / 2) -- 2067
				if row >= 3 then -- 2067
					break -- 2069
				end -- 2069
				local ix = leftX + col * (leftW * 0.5) -- 2071
				local iy = invTitleY - 26 - row * 28 -- 2072
				local pm = pickupMetaOf(k) -- 2073
				drawPickupGlyph( -- 2074
					uiInkDraw, -- 2074
					ix + 10, -- 2074
					iy, -- 2074
					7.2, -- 2074
					k, -- 2074
					0.92 * appear, -- 2074
					PALETTE.xuanInk -- 2074
				) -- 2074
				ctx.texts:put( -- 2075
					"xs", -- 2075
					(pm.name .. " ×") .. tostring(cnt), -- 2075
					ix + 24, -- 2075
					iy, -- 2075
					toColor(PALETTE.xuanInk), -- 2075
					0, -- 2075
					0.5, -- 2075
					"Left", -- 2075
					0.4, -- 2075
					0.9 * appear, -- 2075
					0 -- 2075
				) -- 2075
				drawnInv = drawnInv + 1 -- 2076
			end -- 2076
			::__continue272:: -- 2076
			ii = ii + 1 -- 2060
		end -- 2060
	end -- 2060
	if drawnInv == 0 then -- 2060
		ctx.texts:put( -- 2079
			"xs", -- 2079
			"行囊尚空，沿途可拾筹材与战备。", -- 2079
			leftX, -- 2079
			invTitleY - 28, -- 2079
			toColor(PALETTE.xuanInkSub), -- 2079
			0, -- 2079
			0.5, -- 2079
			"Left", -- 2079
			0.6, -- 2079
			0.78 * appear, -- 2079
			0 -- 2079
		) -- 2079
	end -- 2079
	local rightX = foldX + 20 -- 2083
	local rightW = inX + inW - rightX - 18 -- 2084
	ctx.texts:put( -- 2085
		"sm", -- 2085
		"已习本领谱", -- 2085
		rightX, -- 2085
		secTopY, -- 2085
		toColor(PALETTE.rouge), -- 2085
		0, -- 2085
		0.5, -- 2085
		"Left", -- 2085
		1.6, -- 2085
		0.92 * appear, -- 2085
		0 -- 2085
	) -- 2085
	local learned = {} -- 2087
	for k in pairs(rg.ranks) do -- 2088
		if (rg.ranks[k] or 0) > 0 then -- 2088
			learned[#learned + 1] = k -- 2090
		end -- 2090
	end -- 2090
	if #learned == 0 then -- 2090
		ctx.texts:put( -- 2094
			"sm", -- 2094
			"尚未择筹 · 途中整备可习军筹", -- 2094
			rightX, -- 2094
			secTopY - 56, -- 2094
			toColor(PALETTE.xuanInkSub), -- 2094
			0, -- 2094
			0.5, -- 2094
			"Left", -- 2094
			0.8, -- 2094
			0.82 * appear, -- 2094
			0 -- 2094
		) -- 2094
	else -- 2094
		local li = 0 -- 2096
		do -- 2096
			li = 0 -- 2097
			while li < #learned and li < 5 do -- 2097
				local tid = learned[li + 1] -- 2098
				local rank = rg.ranks[tid] or 1 -- 2099
				local meta = resolveTalentVisual(tid, rg) -- 2100
				local rowY = secTopY - 46 - li * 56 -- 2101
				uiInkDraw:drawRect( -- 2102
					Rect(rightX, rowY - 22, rightW, 46), -- 2102
					Color( -- 2102
						32, -- 2102
						30, -- 2102
						32, -- 2102
						math.floor(12 * appear + 0.5) -- 2102
					), -- 2102
					0.75, -- 2102
					redFaint -- 2102
				) -- 2102
				drawTalentGlyph( -- 2103
					uiInkDraw, -- 2103
					rightX + 24, -- 2103
					rowY + 1, -- 2103
					13, -- 2103
					tid, -- 2103
					PALETTE.xuanInk, -- 2103
					0.92 * appear, -- 2103
					PALETTE.rouge -- 2103
				) -- 2103
				ctx.texts:put( -- 2104
					"sm", -- 2104
					((meta.title .. " · ") .. rankChinese(rank)) .. "阶", -- 2104
					rightX + 48, -- 2104
					rowY + 10, -- 2104
					toColor(PALETTE.xuanInk), -- 2104
					0, -- 2104
					0.5, -- 2104
					"Left", -- 2104
					1, -- 2104
					0.96 * appear, -- 2104
					0 -- 2104
				) -- 2104
				ctx.texts:put( -- 2105
					"xs", -- 2105
					meta:ledgerLine(rg, rank), -- 2105
					rightX + 48, -- 2105
					rowY - 10, -- 2105
					toColor(PALETTE.xuanInkSub), -- 2105
					0, -- 2105
					0.5, -- 2105
					"Left", -- 2105
					0.4, -- 2105
					0.88 * appear, -- 2105
					0 -- 2105
				) -- 2105
				li = li + 1 -- 2097
			end -- 2097
		end -- 2097
	end -- 2097
	local march = deriveMarchTitle(rg) -- 2110
	local footY = inY + 46 -- 2111
	uiInkDraw:drawSegment( -- 2112
		Vec2(rightX, footY + 36), -- 2112
		Vec2(rightX + rightW, footY + 36), -- 2112
		0.7, -- 2112
		redFaint -- 2112
	) -- 2112
	ctx.texts:put( -- 2113
		"xs", -- 2113
		"此行雅号", -- 2113
		rightX, -- 2113
		footY + 20, -- 2113
		toColor(PALETTE.xuanInkSub), -- 2113
		0, -- 2113
		0.5, -- 2113
		"Left", -- 2113
		1.4, -- 2113
		0.82 * appear, -- 2113
		0 -- 2113
	) -- 2113
	ctx.texts:put( -- 2114
		"md", -- 2114
		("「" .. march.title) .. "」", -- 2114
		rightX - 4, -- 2114
		footY - 2, -- 2114
		toColor(PALETTE.xuanInk), -- 2114
		0, -- 2114
		0.5, -- 2114
		"Left", -- 2114
		2.2, -- 2114
		0.96 * appear, -- 2114
		0 -- 2114
	) -- 2114
	ctx.texts:put( -- 2115
		"xs", -- 2115
		march.subtitle, -- 2115
		rightX + 4, -- 2115
		footY - 24, -- 2115
		toColor(PALETTE.xuanInkSub), -- 2115
		0, -- 2115
		0.5, -- 2115
		"Left", -- 2115
		0.8, -- 2115
		0.86 * appear, -- 2115
		0 -- 2115
	) -- 2115
	drawLoneSeal( -- 2116
		uiInkDraw, -- 2117
		uiArt, -- 2118
		ctx.texts, -- 2119
		"rg_ledger_seal", -- 2120
		rightX + rightW - 22, -- 2121
		footY + 2, -- 2122
		24, -- 2123
		46, -- 2124
		march.sealTop, -- 2125
		march.sealBot, -- 2126
		PALETTE.sealRed, -- 2127
		PALETTE.sealText, -- 2128
		0.94 * appear, -- 2129
		5 -- 2130
	) -- 2130
end -- 1929
return ____exports -- 1929