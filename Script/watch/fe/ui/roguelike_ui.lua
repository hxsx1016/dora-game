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
function RoguelikeUiPlugin.prototype.drawWorldOverlay(self, fgDraw, fgGlow, ctx) -- 878
	local p = ctx.p -- 883
	local rg = ctx.view.roguelike -- 884
	local cam = ctx.cam -- 885
	self.lastGuardArcActive = false -- 887
	self.lastReloadArcActive = false -- 888
	self.lastCraftRingActive = false -- 889
	if ctx.view.visualMode == "museum" then -- 889
		return -- 892
	end -- 892
	local bi = 0 -- 896
	do -- 896
		bi = 0 -- 897
		while bi < #p.boxes do -- 897
			do -- 897
				local b = p.boxes[bi + 1] -- 898
				if b.broken == true or b.hidden == true or b.id == nil then -- 898
					goto __continue147 -- 900
				end -- 900
				local ps = p.run.props[b.id] -- 902
				if ps == nil then -- 902
					goto __continue147 -- 904
				end -- 904
				local depth = b.depth ~= nil and (b.depth.min + b.depth.max) * 0.5 or 0 -- 906
				local p0 = cam:worldToScreen(b.x0, b.y0, depth) -- 907
				local p1 = cam:worldToScreen(b.x1, b.y1, depth) -- 908
				local x0 = p0.x -- 909
				local x1 = p1.x -- 910
				local y0 = p0.y -- 911
				local y1 = p1.y -- 912
				local bw = x1 - x0 -- 913
				local bh = y1 - y0 -- 914
				if bw <= 2 or bh <= 2 then -- 914
					goto __continue147 -- 916
				end -- 916
				if ps.wedge == true then -- 916
					local ww = math.max( -- 920
						6, -- 920
						cam:len(6.5) -- 920
					) -- 920
					local wh = math.max( -- 921
						7, -- 921
						cam:len(8) -- 921
					) -- 921
					fgDraw:drawPolygon( -- 922
						{ -- 922
							Vec2(x0 - ww * 0.7, y0), -- 923
							Vec2(x0 + ww * 0.45, y0), -- 924
							Vec2(x0 + ww * 0.2, y0 + wh), -- 925
							Vec2(x0 - ww * 0.25, y0 + wh * 0.55) -- 926
						}, -- 926
						toColor(PALETTE.emerald, 220), -- 927
						1.1, -- 927
						toColor(PALETTE.moonPale, 220) -- 927
					) -- 927
					fgDraw:drawPolygon( -- 928
						{ -- 928
							Vec2(x1 + ww * 0.7, y0), -- 929
							Vec2(x1 - ww * 0.45, y0), -- 930
							Vec2(x1 - ww * 0.2, y0 + wh), -- 931
							Vec2(x1 + ww * 0.25, y0 + wh * 0.55) -- 932
						}, -- 932
						toColor(PALETTE.emerald, 220), -- 933
						1.1, -- 933
						toColor(PALETTE.moonPale, 220) -- 933
					) -- 933
					fgDraw:drawSegment( -- 934
						Vec2(x0 + 2, y1 - 1), -- 934
						Vec2(x1 - 2, y1 - 1), -- 934
						1.6, -- 934
						toColor(PALETTE.emerald, 210) -- 934
					) -- 934
				end -- 934
				if ps.hp == 1 and not ps.broken then -- 934
					local mx = (x0 + x1) * 0.5 -- 938
					fgDraw:drawSegment( -- 939
						Vec2(mx - bw * 0.14, y1 - bh * 0.08), -- 939
						Vec2(mx + bw * 0.06, y0 + bh * 0.52), -- 939
						1.4, -- 939
						Color(14, 12, 16, 220) -- 939
					) -- 939
					fgDraw:drawSegment( -- 940
						Vec2(mx + bw * 0.06, y0 + bh * 0.52), -- 940
						Vec2(mx - bw * 0.08, y0 + bh * 0.14), -- 940
						1.3, -- 940
						Color(14, 12, 16, 220) -- 940
					) -- 940
					fgDraw:drawSegment( -- 941
						Vec2(mx + bw * 0.06, y0 + bh * 0.52), -- 941
						Vec2(mx + bw * 0.22, y0 + bh * 0.34), -- 941
						1, -- 941
						Color(214, 186, 146, 150) -- 941
					) -- 941
				end -- 941
			end -- 941
			::__continue147:: -- 941
			bi = bi + 1 -- 897
		end -- 897
	end -- 897
	if p.childMode or not p.player.alive then -- 897
		return -- 946
	end -- 946
	local pl = p.player -- 949
	local pCenter = cam:worldToScreen(pl.x, pl.y + pl.h * 0.56, pl.depth) -- 950
	local pHead = cam:worldToScreen(pl.x, pl.y + pl.h + 10, pl.depth) -- 951
	local px = pCenter.x -- 952
	local pyCenter = pCenter.y -- 953
	local headY = pHead.y -- 954
	local facing = pl.facing >= 0 and 1 or -1 -- 955
	local guardRank = rg.ranks.guard or 0 -- 958
	if rg.activeInvulnTicks > 0 and guardRank > 0 then -- 958
		self.lastGuardArcActive = true -- 960
		local frac = clamp( -- 961
			rg.activeInvulnTicks / math.max(1, rg.invulnTicksNow), -- 961
			0, -- 961
			1 -- 961
		) -- 961
		local arcR = math.max( -- 962
			18, -- 962
			cam:len(20) -- 962
		) -- 962
		local halfSpan = (0.35 + 0.85 * frac) * math.pi * 0.55 -- 963
		local baseAngle = facing > 0 and 0 or math.pi -- 964
		drawBrushArc( -- 965
			fgDraw, -- 966
			px + facing * cam:len(4), -- 967
			pyCenter, -- 968
			arcR, -- 969
			arcR * 1.18, -- 970
			baseAngle - halfSpan, -- 971
			baseAngle + halfSpan, -- 972
			2.4, -- 973
			toColor( -- 974
				PALETTE.emerald, -- 974
				math.floor(140 + 95 * frac + 0.5) -- 974
			), -- 974
			14 -- 975
		) -- 975
		drawBrushArc( -- 977
			fgGlow, -- 978
			px + facing * cam:len(4), -- 979
			pyCenter, -- 980
			arcR * 1.12, -- 981
			arcR * 1.28, -- 982
			baseAngle - halfSpan * 0.82, -- 983
			baseAngle + halfSpan * 0.82, -- 984
			1.3, -- 985
			toColor( -- 986
				PALETTE.moonPale, -- 986
				math.floor(90 * frac + 0.5) -- 986
			), -- 986
			12 -- 987
		) -- 987
	end -- 987
	if rg.activeReloadTicks > 0 and not ctx.view.reloadSession.active then -- 987
		self.lastReloadArcActive = true -- 993
		local totalRel = math.max(1, rg.reloadTicksNow) -- 994
		local prog = clamp(1 - rg.activeReloadTicks / totalRel, 0, 1) -- 995
		local rx = px + facing * cam:len(14) -- 996
		local ry = headY + cam:len(4) -- 997
		local rr = math.max( -- 998
			9, -- 998
			cam:len(10) -- 998
		) -- 998
		local hasReloadRank = (rg.ranks.focus or 0) > 0 -- 999
		local arcCol = hasReloadRank and PALETTE.amberCore or PALETTE.silkLine -- 1000
		drawBrushArc( -- 1001
			fgDraw, -- 1001
			rx, -- 1001
			ry, -- 1001
			rr, -- 1001
			rr, -- 1001
			math.pi * 0.15, -- 1001
			math.pi * 0.85, -- 1001
			1.4, -- 1001
			toColor(PALETTE.inkWash, 160), -- 1001
			10 -- 1001
		) -- 1001
		local endA = math.pi * 0.85 - math.pi * 0.7 * prog -- 1002
		drawBrushArc( -- 1003
			fgDraw, -- 1003
			rx, -- 1003
			ry, -- 1003
			rr, -- 1003
			rr, -- 1003
			endA, -- 1003
			math.pi * 0.85, -- 1003
			2.1, -- 1003
			toColor(arcCol, 230), -- 1003
			10 -- 1003
		) -- 1003
		if hasReloadRank then -- 1003
			local sparkX = rx + math.cos(endA) * rr -- 1005
			local sparkY = ry + math.sin(endA) * rr -- 1006
			fgGlow:drawDot( -- 1007
				Vec2(sparkX, sparkY), -- 1007
				2.8, -- 1007
				toColor(PALETTE.amberCore, 240) -- 1007
			) -- 1007
			fillRadialGlow( -- 1008
				fgGlow, -- 1008
				sparkX, -- 1008
				sparkY, -- 1008
				9, -- 1008
				9, -- 1008
				toColor(PALETTE.amber, 70), -- 1008
				Color(214, 186, 146, 0), -- 1008
				10 -- 1008
			) -- 1008
		end -- 1008
	end -- 1008
	if rg.activeCraftTicks > 0 then -- 1008
		self.lastCraftRingActive = true -- 1014
		local totalCraft = math.max(1, rg.craftTicksNow) -- 1015
		local prog = clamp(rg.activeCraftTicks / totalCraft, 0, 1) -- 1016
		local cx = px + facing * cam:len(12) -- 1017
		local cy = headY + cam:len(8) -- 1018
		local cr = math.max( -- 1019
			11, -- 1019
			cam:len(12) -- 1019
		) -- 1019
		drawBrushArc( -- 1020
			fgDraw, -- 1020
			cx, -- 1020
			cy, -- 1020
			cr, -- 1020
			cr, -- 1020
			0, -- 1020
			TWO_PI, -- 1020
			1.5, -- 1020
			Color(14, 17, 25, 160), -- 1020
			16 -- 1020
		) -- 1020
		drawBrushArc( -- 1021
			fgDraw, -- 1021
			cx, -- 1021
			cy, -- 1021
			cr, -- 1021
			cr, -- 1021
			math.pi * 0.5, -- 1021
			math.pi * 0.5 - TWO_PI * prog, -- 1021
			2.4, -- 1021
			toColor(PALETTE.amberCore, 240), -- 1021
			16 -- 1021
		) -- 1021
		local k = 0 -- 1022
		do -- 1022
			k = 0 -- 1023
			while k < 4 do -- 1023
				local ph = (self.animTime * 4.6 + k * 0.25) % 1 -- 1024
				local ang = k * 1.57 + ph * 1.4 -- 1025
				local sx = cx + math.cos(ang) * (cr + ph * 10) -- 1026
				local sy = cy + math.sin(ang) * (cr + ph * 8) - ph * 6 -- 1027
				fgDraw:drawSegment( -- 1028
					Vec2(sx - 2, sy), -- 1028
					Vec2(sx + 2, sy + 1.5), -- 1028
					1.3, -- 1028
					toColor( -- 1028
						PALETTE.amber, -- 1028
						math.floor(215 * (1 - ph) + 0.5) -- 1028
					) -- 1028
				) -- 1028
				k = k + 1 -- 1023
			end -- 1023
		end -- 1023
	end -- 1023
	if self.xiaomanRippleT > 0.01 and ctx.view.backCarry.active then -- 1023
		local p01 = 1 - self.xiaomanRippleT / 0.78 -- 1034
		local bx = px - facing * cam:len(8) -- 1035
		local by = cam:sy(pl.y + pl.h * 0.68, pl.depth) -- 1036
		local rr = cam:len(8) + easeOutCubic(p01) * cam:len(22) -- 1037
		local alpha = (1 - p01) * 0.85 -- 1038
		drawBrushArc( -- 1039
			fgGlow, -- 1039
			bx, -- 1039
			by, -- 1039
			rr, -- 1039
			rr, -- 1039
			0, -- 1039
			TWO_PI, -- 1039
			1.5, -- 1039
			toColor( -- 1039
				PALETTE.amberCore, -- 1039
				math.floor(180 * alpha + 0.5) -- 1039
			), -- 1039
			18 -- 1039
		) -- 1039
		fillRadialGlow( -- 1040
			fgGlow, -- 1040
			bx, -- 1040
			by, -- 1040
			rr * 0.8, -- 1040
			rr * 0.8, -- 1040
			toColor( -- 1040
				PALETTE.amber, -- 1040
				math.floor(48 * alpha + 0.5) -- 1040
			), -- 1040
			Color(214, 186, 146, 0), -- 1040
			12 -- 1040
		) -- 1040
	end -- 1040
end -- 878
function RoguelikeUiPlugin.prototype.drawFullSpeedUi(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1046
	local rg = ctx.view.roguelike -- 1053
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 1054
	local modalBlocking = ctx.p.escortFailed or ctx.view.reloadSession.active or ctx.view.craftBench.active -- 1055
	if rg.active and not modalBlocking and not self.ledgerOpen and self.deathRecapT <= 0.15 then -- 1055
		if rg.showRouteTrack and #rg.stages > 0 then -- 1055
			self:drawNorthwardTrack( -- 1060
				uiDraw, -- 1060
				uiInkDraw, -- 1060
				uiArt, -- 1060
				uiGlow, -- 1060
				ctx, -- 1060
				rg.stages, -- 1060
				safe -- 1060
			) -- 1060
		end -- 1060
		self:drawCrestAndSatchelHud( -- 1062
			uiDraw, -- 1062
			uiInkDraw, -- 1062
			uiArt, -- 1062
			uiGlow, -- 1062
			ctx, -- 1062
			rg, -- 1062
			safe -- 1062
		) -- 1062
	else -- 1062
		self.ledgerButtonBox = Rect(0, 0, 0, 0) -- 1064
	end -- 1064
	if not modalBlocking and not self.ledgerOpen and self.deathRecapT <= 0.15 then -- 1064
		if self.sealAnim ~= nil then -- 1064
			self:drawSealAndAbsorb( -- 1070
				uiDraw, -- 1070
				uiInkDraw, -- 1070
				uiArt, -- 1070
				uiGlow, -- 1070
				ctx, -- 1070
				rg, -- 1070
				self.sealAnim -- 1070
			) -- 1070
		elseif #rg.offers > 0 then -- 1070
			if self.drawerState == "expanded" then -- 1070
				self:drawExpandedTalentCards( -- 1073
					uiDraw, -- 1073
					uiInkDraw, -- 1073
					uiArt, -- 1073
					uiGlow, -- 1073
					ctx, -- 1073
					rg, -- 1073
					safe -- 1073
				) -- 1073
			elseif self.drawerState == "compact" then -- 1073
				self:drawCompactTalentTallies( -- 1075
					uiDraw, -- 1075
					uiInkDraw, -- 1075
					uiArt, -- 1075
					ctx, -- 1075
					rg, -- 1075
					safe -- 1075
				) -- 1075
			end -- 1075
		else -- 1075
			self.expandToggleBox = Rect(0, 0, 0, 0) -- 1078
		end -- 1078
	else -- 1078
		self.expandToggleBox = Rect(0, 0, 0, 0) -- 1081
	end -- 1081
	if self.segmentBannerT > 0.01 then -- 1081
		self:drawSegmentClearRibbon( -- 1086
			uiDraw, -- 1086
			uiInkDraw, -- 1086
			uiArt, -- 1086
			uiGlow, -- 1086
			ctx, -- 1086
			safe -- 1086
		) -- 1086
	end -- 1086
	if self.deathRecapT > 0.01 and self.deathRecapSnap ~= nil then -- 1086
		self:drawDeathRecapOverlay( -- 1091
			uiDraw, -- 1091
			uiInkDraw, -- 1091
			uiArt, -- 1091
			uiGlow, -- 1091
			ctx, -- 1091
			self.deathRecapSnap -- 1091
		) -- 1091
	end -- 1091
	if self.ledgerOpen and rg.active and not modalBlocking then -- 1091
		self:drawBuildLedger( -- 1096
			uiDraw, -- 1096
			uiInkDraw, -- 1096
			uiArt, -- 1096
			uiGlow, -- 1096
			ctx, -- 1096
			rg, -- 1096
			safe -- 1096
		) -- 1096
		return true -- 1097
	end -- 1097
	return self.drawerState == "expanded" and self.hoverSlot >= 0 -- 1100
end -- 1046
function RoguelikeUiPlugin.prototype.drawNorthwardTrack(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, stages, safe) -- 1105
	local cx = ctx.uiW * 0.5 -- 1114
	local y = ctx.uiH - (ctx.view.isRehearsal and 50 or 24) - safe.top -- 1115
	local spanW = math.min(360, ctx.uiW * 0.34) -- 1116
	local x0 = cx - spanW * 0.5 -- 1117
	local step = #stages > 1 and spanW / (#stages - 1) or 0 -- 1118
	drawSilkVeil( -- 1120
		uiDraw, -- 1120
		uiArt, -- 1120
		"rg_track_veil", -- 1120
		cx, -- 1120
		y, -- 1120
		spanW + 108, -- 1120
		28, -- 1120
		PALETTE.inkWash, -- 1120
		0.56, -- 1120
		-1 -- 1120
	) -- 1120
	uiInkDraw:drawSegment( -- 1121
		Vec2(x0, y + 3), -- 1121
		Vec2(x0 + spanW, y + 3), -- 1121
		0.9, -- 1121
		toColor(PALETTE.silkDim, 130) -- 1121
	) -- 1121
	local curIdx = 0 -- 1124
	local i = 0 -- 1125
	do -- 1125
		i = 0 -- 1126
		while i < #stages do -- 1126
			if stages[i + 1].current then -- 1126
				curIdx = i -- 1128
				break -- 1129
			end -- 1129
			i = i + 1 -- 1126
		end -- 1126
	end -- 1126
	if curIdx > 0 then -- 1126
		uiInkDraw:drawSegment( -- 1133
			Vec2(x0, y + 3), -- 1133
			Vec2(x0 + step * curIdx, y + 3), -- 1133
			1.4, -- 1133
			toColor(PALETTE.moonPale, 195) -- 1133
		) -- 1133
	end -- 1133
	do -- 1133
		i = 0 -- 1136
		while i < #stages do -- 1136
			local st = stages[i + 1] -- 1137
			local nx = x0 + step * i -- 1138
			local ny = y + 3 -- 1139
			if st.current then -- 1139
				local breathe = 0.82 + 0.18 * math.sin(self.animTime * 4.2) -- 1141
				fillRadialGlow( -- 1142
					uiGlow, -- 1142
					nx, -- 1142
					ny, -- 1142
					14, -- 1142
					14, -- 1142
					toColor(PALETTE.rouge, 46 * breathe), -- 1142
					Color(182, 58, 56, 0), -- 1142
					10 -- 1142
				) -- 1142
				drawBlossomDot( -- 1143
					uiInkDraw, -- 1143
					uiArt, -- 1143
					"rg_st_cur_" .. tostring(i), -- 1143
					nx, -- 1143
					ny, -- 1143
					13, -- 1143
					PALETTE.rouge, -- 1143
					0.96, -- 1143
					4 -- 1143
				) -- 1143
			elseif st.cleared then -- 1143
				drawDiamond( -- 1145
					uiInkDraw, -- 1145
					nx, -- 1145
					ny, -- 1145
					4.2, -- 1145
					4.2, -- 1145
					toColor(PALETTE.moonPale, 225), -- 1145
					0.8, -- 1145
					toColor(PALETTE.cyan, 180) -- 1145
				) -- 1145
			elseif st.isBench or st.isFinal then -- 1145
				fillRadialGlow( -- 1147
					uiGlow, -- 1147
					nx, -- 1147
					ny, -- 1147
					10, -- 1147
					10, -- 1147
					toColor(PALETTE.amber, 26), -- 1147
					Color(214, 186, 146, 0), -- 1147
					8 -- 1147
				) -- 1147
				drawDiamond( -- 1148
					uiInkDraw, -- 1148
					nx, -- 1148
					ny, -- 1148
					4, -- 1148
					4, -- 1148
					Color(20, 22, 30, 210), -- 1148
					1.1, -- 1148
					toColor(PALETTE.amberCore, 215) -- 1148
				) -- 1148
			else -- 1148
				drawDiamond( -- 1150
					uiInkDraw, -- 1150
					nx, -- 1150
					ny, -- 1150
					3.3, -- 1150
					3.3, -- 1150
					Color(16, 19, 27, 210), -- 1150
					0.9, -- 1150
					toColor(PALETTE.silkDim, 155) -- 1150
				) -- 1150
			end -- 1150
			local labelCol = st.current and PALETTE.textBright or ((st.isBench or st.isFinal) and PALETTE.amberCore or (st.cleared and PALETTE.textMid or PALETTE.textDim)) -- 1152
			ctx.texts:put( -- 1155
				"xs", -- 1156
				st.label, -- 1157
				nx, -- 1158
				ny - 14, -- 1159
				toColor(labelCol), -- 1160
				0.5, -- 1161
				0.5, -- 1162
				"Center", -- 1163
				0.4, -- 1164
				st.current and 0.96 or 0.72, -- 1165
				0.08 -- 1166
			) -- 1166
			i = i + 1 -- 1136
		end -- 1136
	end -- 1136
end -- 1105
function RoguelikeUiPlugin.prototype.drawCrestAndSatchelHud(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe) -- 1173
	local bx = 28 + safe.left -- 1182
	local hpBaseY = ctx.uiH - 72 - safe.top -- 1183
	local p = ctx.p -- 1184
	if self.hpBarPulseT > 0.01 then -- 1184
		local pA = clamp(self.hpBarPulseT / 0.7, 0, 1) -- 1188
		fillRadialGlow( -- 1189
			uiGlow, -- 1189
			bx + 130, -- 1189
			hpBaseY + 16, -- 1189
			140, -- 1189
			28, -- 1189
			toColor(PALETTE.moonPale, 44 * pA), -- 1189
			Color(232, 236, 234, 0), -- 1189
			12 -- 1189
		) -- 1189
	end -- 1189
	local ____p_isCampaign_13 = p.isCampaign -- 1193
	if ____p_isCampaign_13 then -- 1193
		local ____opt_8 = p.room.campaign -- 1193
		local ____temp_12 = (____opt_8 and ____opt_8.chapter) == "S" -- 1194
		if not ____temp_12 then -- 1194
			local ____opt_10 = p.room.campaign -- 1194
			____temp_12 = (____opt_10 and ____opt_10.chapter) == "C" -- 1194
		end -- 1194
		____p_isCampaign_13 = ____temp_12 -- 1193
	end -- 1193
	local fearVisible = ____p_isCampaign_13 and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming") -- 1193
	local row1Y = hpBaseY - (fearVisible and 52 or 24) -- 1196
	local learnedIds = {} -- 1199
	local baseOrder = { -- 1200
		"vitality", -- 1200
		"guard", -- 1200
		"stride", -- 1200
		"focus", -- 1200
		"push_force", -- 1200
		"echo_wide", -- 1200
		"lantern_pierce", -- 1200
		"salvage" -- 1200
	} -- 1200
	local i = 0 -- 1201
	do -- 1201
		i = 0 -- 1202
		while i < #baseOrder do -- 1202
			if (rg.ranks[baseOrder[i + 1]] or 0) > 0 then -- 1202
				learnedIds[#learnedIds + 1] = baseOrder[i + 1] -- 1204
			end -- 1204
			i = i + 1 -- 1202
		end -- 1202
	end -- 1202
	for k in pairs(rg.ranks) do -- 1207
		if (rg.ranks[k] or 0) > 0 and __TS__ArrayIndexOf(learnedIds, k) < 0 then -- 1207
			learnedIds[#learnedIds + 1] = k -- 1209
		end -- 1209
	end -- 1209
	local cursorX = bx -- 1214
	local badgeH = 26 -- 1215
	local rowCenterY = row1Y + 6 -- 1216
	do -- 1216
		i = 0 -- 1217
		while i < #learnedIds do -- 1217
			local tid = learnedIds[i + 1] -- 1218
			local rank = rg.ranks[tid] or 1 -- 1219
			local meta = resolveTalentVisual(tid, rg) -- 1220
			local badgeW = 62 -- 1221
			local pulse = self.crestPulseMap[tid] or 0 -- 1222
			local activeNow = tid == "guard" and rg.activeInvulnTicks > 0 or tid == "focus" and rg.activeReloadTicks > 0 or tid == "salvage" and rg.activeCraftTicks > 0 -- 1223
			local glowBoost = math.max( -- 1226
				pulse, -- 1226
				activeNow and 0.55 + 0.35 * math.sin(self.animTime * 8) or 0 -- 1226
			) -- 1226
			if glowBoost > 0.02 then -- 1226
				fillRadialGlow( -- 1229
					uiGlow, -- 1229
					cursorX + badgeW * 0.5, -- 1229
					rowCenterY, -- 1229
					badgeW * 0.72, -- 1229
					20, -- 1229
					toColor(meta.accentCore, 46 * glowBoost), -- 1229
					Color(meta.accent.r, meta.accent.g, meta.accent.b, 0), -- 1229
					10 -- 1229
				) -- 1229
			end -- 1229
			uiDraw:drawRoundedRect( -- 1231
				Rect(cursorX, rowCenterY - badgeH * 0.5, badgeW, badgeH), -- 1232
				4, -- 1233
				toColor(activeNow and PALETTE.inkWarm or PALETTE.inkWash, activeNow and 225 or 196), -- 1234
				(activeNow or pulse > 0.05) and 1.3 or 0.85, -- 1235
				toColor((activeNow or pulse > 0.05) and meta.accentCore or meta.accent, activeNow and 235 or 168) -- 1236
			) -- 1236
			drawTalentGlyph( -- 1238
				uiInkDraw, -- 1238
				cursorX + 15, -- 1238
				rowCenterY, -- 1238
				8.2, -- 1238
				tid, -- 1238
				meta.accent, -- 1238
				0.96, -- 1238
				meta.accentCore -- 1238
			) -- 1238
			ctx.texts:put( -- 1239
				"xs", -- 1240
				rankChinese(rank), -- 1241
				cursorX + 41, -- 1242
				rowCenterY, -- 1243
				toColor(meta.accentCore), -- 1244
				0.5, -- 1245
				0.5, -- 1246
				"Center", -- 1247
				0, -- 1248
				0.96, -- 1249
				0.08 -- 1250
			) -- 1250
			if tid == "guard" and rg.activeInvulnTicks > 0 then -- 1250
				local frac = clamp( -- 1254
					rg.activeInvulnTicks / math.max(1, rg.invulnTicksNow), -- 1254
					0, -- 1254
					1 -- 1254
				) -- 1254
				uiInkDraw:drawSegment( -- 1255
					Vec2(cursorX + 4, rowCenterY - badgeH * 0.5 + 2), -- 1256
					Vec2(cursorX + 4 + (badgeW - 8) * frac, rowCenterY - badgeH * 0.5 + 2), -- 1257
					2, -- 1258
					toColor(PALETTE.emerald, 240) -- 1259
				) -- 1259
			end -- 1259
			cursorX = cursorX + (badgeW + 6) -- 1262
			i = i + 1 -- 1217
		end -- 1217
	end -- 1217
	local ledgerTouch = ctx.input:isTouchMode() -- 1266
	local ledgerLabel = ctx.input.inputMode == "kbm" and "札记 V" or "札记" -- 1267
	local ledgerW = ctx.input.inputMode == "kbm" and 64 or (ledgerTouch and 76 or 48) -- 1268
	local ledgerH = ledgerTouch and math.max(badgeH, 36) or badgeH -- 1269
	local ledgerRect = Rect(cursorX, rowCenterY - ledgerH * 0.5, ledgerW, ledgerH) -- 1270
	self.ledgerButtonBox = ledgerRect -- 1271
	local ptrX = (ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 1272
	local ptrY = (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 1273
	local ledgerHover = not ctx.input:isTouchMode() and (ctx.input.uiInside or ctx.input.inside) and ledgerRect:containsPoint(Vec2(ptrX, ptrY)) -- 1274
	uiDraw:drawRoundedRect( -- 1275
		ledgerRect, -- 1276
		4, -- 1277
		toColor(ledgerHover and PALETTE.rougeSoft or PALETTE.inkWash, ledgerHover and 205 or 176), -- 1278
		0.9, -- 1279
		toColor(ledgerHover and PALETTE.amberCore or PALETTE.silkDim, ledgerHover and 225 or 155) -- 1280
	) -- 1280
	ctx.texts:put( -- 1282
		"xs", -- 1283
		ledgerLabel, -- 1284
		ledgerRect.x + ledgerRect.width * 0.5, -- 1285
		rowCenterY, -- 1286
		toColor(ledgerHover and PALETTE.textBright or PALETTE.amberCore), -- 1287
		0.5, -- 1288
		0.5, -- 1289
		"Center", -- 1290
		0.6, -- 1291
		0.92, -- 1292
		0.08 -- 1293
	) -- 1293
	local touchLandscape = ctx.input:shouldShowTouchControls() and ctx.uiW > ctx.uiH -- 1299
	local row2Y = touchLandscape and rowCenterY - 30 or 28 + safe.bottom -- 1300
	local wMeta = weaponMetaOf(rg.equippedWeapon) -- 1301
	local shownItems = {} -- 1302
	local shownKinds = {} -- 1303
	do -- 1303
		i = 0 -- 1304
		while i < #PICKUP_ORDER do -- 1304
			local k = PICKUP_ORDER[i + 1] -- 1305
			local cnt = rg.supplies[k] or 0 -- 1306
			if cnt > 0 then -- 1306
				shownItems[#shownItems + 1] = {kind = k, count = cnt} -- 1308
				shownKinds[#shownKinds + 1] = k -- 1309
			end -- 1309
			i = i + 1 -- 1304
		end -- 1304
	end -- 1304
	self.lastSuppliesShown = shownKinds -- 1312
	if touchLandscape and self.drawerState == "expanded" then -- 1312
		return -- 1314
	end -- 1314
	local woodCnt = rg.supplies.wood or 0 -- 1317
	local bellCnt = rg.supplies.bell or 0 -- 1318
	local craftReady = (rg.roomKey == "escort2" or rg.roomKey == "escort3") and (woodCnt >= 2 or woodCnt >= 1 and bellCnt >= 1) and rg.equippedWeapon == "standard_gun" -- 1319
	local sx = bx -- 1324
	local weaponW = 86 -- 1325
	local pillH = 24 -- 1326
	if not touchLandscape then -- 1326
		local stripW = weaponW + 6 + #shownItems * 59 + (craftReady and 68 or 0) + 28 -- 1328
		drawSilkVeil( -- 1329
			uiDraw, -- 1329
			uiArt, -- 1329
			"rg_satchel_veil", -- 1329
			bx + stripW * 0.45, -- 1329
			row2Y, -- 1329
			stripW + 32, -- 1329
			34, -- 1329
			PALETTE.inkWash, -- 1329
			0.56, -- 1329
			-1 -- 1329
		) -- 1329
	end -- 1329
	uiDraw:drawRoundedRect( -- 1331
		Rect(sx, row2Y - pillH * 0.5, weaponW, pillH), -- 1332
		4, -- 1333
		toColor(PALETTE.inkWash, 185), -- 1334
		0.85, -- 1335
		toColor(wMeta.accent, 160) -- 1336
	) -- 1336
	drawReloadPatternGlyph( -- 1338
		uiInkDraw, -- 1338
		sx + 14, -- 1338
		row2Y, -- 1338
		7.2, -- 1338
		wMeta.effect, -- 1338
		wMeta.accent, -- 1338
		0.94 -- 1338
	) -- 1338
	ctx.texts:put( -- 1339
		"xs", -- 1339
		wMeta.shortName, -- 1339
		sx + 26, -- 1339
		row2Y, -- 1339
		toColor(wMeta.accent), -- 1339
		0, -- 1339
		0.5, -- 1339
		"Left", -- 1339
		0.5, -- 1339
		0.94, -- 1339
		0.08 -- 1339
	) -- 1339
	sx = sx + (weaponW + 6) -- 1340
	do -- 1340
		i = 0 -- 1342
		while i < #shownItems do -- 1342
			local it = shownItems[i + 1] -- 1343
			local pm = pickupMetaOf(it.kind) -- 1344
			local bounce = self.pickupBounceMap[it.kind] or 0 -- 1345
			local shake = self.pickupShakeMap[it.kind] or 0 -- 1346
			local shakeX = shake > 0 and math.sin(self.animTime * 56) * 3.2 * (shake / 0.42) or 0 -- 1347
			local liftY = bounce > 0 and math.sin(bounce / 0.52 * math.pi) * 5 or 0 -- 1348
			local itemW = 54 -- 1349
			local rx = sx + shakeX -- 1350
			local ry = row2Y + liftY -- 1351
			local isHot = bounce > 0.02 or craftReady and (it.kind == "wood" or it.kind == "bell") -- 1352
			local bdCol = shake > 0.02 and PALETTE.rouge or (isHot and PALETTE.amberCore or pm.accent) -- 1353
			if isHot then -- 1353
				local ga = bounce > 0.02 and 48 * (bounce / 0.52) or 24 + 12 * math.sin(self.animTime * 4.5) -- 1356
				fillRadialGlow( -- 1357
					uiGlow, -- 1357
					rx + itemW * 0.5, -- 1357
					ry, -- 1357
					34, -- 1357
					16, -- 1357
					toColor(PALETTE.amberCore, ga), -- 1357
					Color(214, 186, 146, 0), -- 1357
					10 -- 1357
				) -- 1357
			end -- 1357
			uiDraw:drawRoundedRect( -- 1359
				Rect(rx, ry - pillH * 0.5, itemW, pillH), -- 1360
				4, -- 1361
				toColor(shake > 0.02 and PALETTE.inkWarm or PALETTE.inkWash, 192), -- 1362
				(isHot or shake > 0.02) and 1.2 or 0.8, -- 1363
				toColor(bdCol, (isHot or shake > 0.02) and 225 or 148) -- 1364
			) -- 1364
			drawPickupGlyph( -- 1366
				uiInkDraw, -- 1366
				rx + 14, -- 1366
				ry, -- 1366
				7.2, -- 1366
				it.kind, -- 1366
				0.96 -- 1366
			) -- 1366
			ctx.texts:put( -- 1367
				"xs", -- 1368
				"×" .. tostring(it.count), -- 1369
				rx + 37, -- 1370
				ry, -- 1371
				toColor(pm.accentCore), -- 1372
				0.5, -- 1373
				0.5, -- 1374
				"Center", -- 1375
				0, -- 1376
				0.96, -- 1377
				0.08 -- 1378
			) -- 1378
			local popIdx = 0 -- 1381
			do -- 1381
				popIdx = 0 -- 1382
				while popIdx < #self.pickupPops do -- 1382
					local pop = self.pickupPops[popIdx + 1] -- 1383
					if pop.kind == it.kind then -- 1383
						local prog = 1 - pop.timer / pop.maxTimer -- 1385
						ctx.texts:put( -- 1386
							"xs", -- 1387
							"+1", -- 1388
							rx + itemW * 0.5, -- 1389
							ry + 16 + prog * 14, -- 1390
							toColor(PALETTE.amberCore), -- 1391
							0.5, -- 1392
							0.5, -- 1393
							"Center", -- 1394
							0, -- 1395
							1 - prog, -- 1396
							0.08 -- 1397
						) -- 1397
						break -- 1399
					end -- 1399
					popIdx = popIdx + 1 -- 1382
				end -- 1382
			end -- 1382
			sx = sx + (itemW + 5) -- 1402
			i = i + 1 -- 1342
		end -- 1342
	end -- 1342
	if craftReady then -- 1342
		local breathe = 0.72 + 0.28 * math.sin(self.animTime * 4.2) -- 1406
		uiDraw:drawRoundedRect( -- 1407
			Rect(sx, row2Y - pillH * 0.5, 62, pillH), -- 1407
			4, -- 1407
			toColor(PALETTE.inkWarm, 185), -- 1407
			0.95, -- 1407
			toColor(PALETTE.amberCore, 210 * breathe) -- 1407
		) -- 1407
		ctx.texts:put( -- 1408
			"xs", -- 1408
			"足改制", -- 1408
			sx + 31, -- 1408
			row2Y, -- 1408
			toColor(PALETTE.amberCore), -- 1408
			0.5, -- 1408
			0.5, -- 1408
			"Center", -- 1408
			0.6, -- 1408
			0.94 * breathe, -- 1408
			0.08 -- 1408
		) -- 1408
	end -- 1408
end -- 1173
function RoguelikeUiPlugin.prototype.drawExpandedTalentCards(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe) -- 1414
	local offers = rg.offers -- 1423
	local touchMode = ctx.input:isTouchMode() -- 1424
	local mode = ctx.input.inputMode -- 1425
	local boxes = ____exports.computeRoguelikeCardRects( -- 1426
		ctx.uiW, -- 1426
		ctx.uiH, -- 1426
		#offers, -- 1426
		true, -- 1426
		touchMode, -- 1426
		safe.top -- 1426
	) -- 1426
	self.lastCardBoxes = boxes -- 1427
	local appear = easeOutCubic(self.expandAnimT) -- 1428
	local slowFrac = clamp((1 - self.focusScale) / (1 - EXPANDED_FOCUS_SCALE), 0, 1) -- 1429
	fillVGradRect( -- 1432
		uiDraw, -- 1433
		0, -- 1434
		ctx.uiH * 0.36, -- 1435
		ctx.uiW, -- 1436
		ctx.uiH * 0.64, -- 1437
		Color(9, 12, 19, 0), -- 1438
		Color( -- 1439
			9, -- 1439
			12, -- 1439
			19, -- 1439
			math.floor((138 + 42 * slowFrac) * appear + 0.5) -- 1439
		) -- 1439
	) -- 1439
	local firstBox = boxes[1] -- 1443
	local headY = firstBox.y + firstBox.height + 28 -- 1444
	local cx = ctx.uiW * 0.5 -- 1445
	drawSilkVeil( -- 1446
		uiDraw, -- 1446
		uiArt, -- 1446
		"rg_exp_head_veil", -- 1446
		cx, -- 1446
		headY, -- 1446
		440, -- 1446
		30, -- 1446
		PALETTE.inkWash, -- 1446
		0.78 * appear, -- 1446
		-1 -- 1446
	) -- 1446
	drawHairline( -- 1447
		uiInkDraw, -- 1447
		uiArt, -- 1447
		"rg_exp_head_line", -- 1447
		cx, -- 1447
		headY + 15, -- 1447
		360, -- 1447
		PALETTE.amber, -- 1447
		0.54 * appear, -- 1447
		true, -- 1447
		2 -- 1447
	) -- 1447
	local headText = mode == "gamepad" and ("途中整备 · 择一军筹（LB/RB 择项 · " .. getActiveTarget():keyTagFor("confirm", "gamepad", ctx.input.gamepadLayout)) .. " / L3 落印）" or (touchMode and "途中整备 · 择一军筹 · 轻触卡面直接落印" or "途中整备 · 择一军筹 · 按 1 / 2 / 3 或点击落印") -- 1448
	ctx.texts:put( -- 1453
		"xs", -- 1453
		headText, -- 1453
		cx, -- 1453
		headY, -- 1453
		toColor(PALETTE.amberCore), -- 1453
		0.5, -- 1453
		0.5, -- 1453
		"Center", -- 1453
		1, -- 1453
		0.96 * appear, -- 1453
		0.08 -- 1453
	) -- 1453
	local lastBox = boxes[#boxes] -- 1456
	local togW = touchMode and 76 or 54 -- 1457
	local togH = touchMode and 34 or 24 -- 1458
	local togX = math.min(ctx.uiW - togW - 18 - safe.right, lastBox.x + lastBox.width - togW) -- 1459
	local togRect = Rect(togX, headY - togH * 0.5, togW, togH) -- 1460
	self.expandToggleBox = togRect -- 1461
	local expPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1462
	local expTogHot = not touchMode and (ctx.input.uiInside or ctx.input.inside) and togRect:containsPoint(expPtr) -- 1463
	uiDraw:drawRoundedRect( -- 1464
		togRect, -- 1464
		5, -- 1464
		toColor(expTogHot and PALETTE.inkWarm or PALETTE.inkWash, (expTogHot and 225 or 185) * appear), -- 1464
		expTogHot and 1.15 or 0.85, -- 1464
		toColor(expTogHot and PALETTE.amberCore or PALETTE.silkDim, (expTogHot and 225 or 165) * appear) -- 1464
	) -- 1464
	ctx.texts:put( -- 1465
		"xs", -- 1465
		"收束", -- 1465
		togRect.x + togW * 0.5, -- 1465
		headY, -- 1465
		toColor(expTogHot and PALETTE.amberCore or PALETTE.textMid), -- 1465
		0.5, -- 1465
		0.5, -- 1465
		"Center", -- 1465
		0.6, -- 1465
		(expTogHot and 0.98 or 0.88) * appear, -- 1465
		0.08 -- 1465
	) -- 1465
	local i = 0 -- 1468
	do -- 1468
		i = 0 -- 1469
		while i < #offers do -- 1469
			do -- 1469
				local tid = offers[i + 1] -- 1470
				local baseBox = boxes[i + 1] -- 1471
				local cardStagger = easeOutCubic(clamp((self.staggerTime - i * 0.055) / 0.24, 0, 1)) -- 1472
				local alpha = cardStagger * appear -- 1473
				if alpha <= 0.01 then -- 1473
					goto __continue212 -- 1475
				end -- 1475
				local lift = (self.cardLiftT[i + 1] or 0) * 10 -- 1477
				local slideY = (1 - cardStagger) * -22 -- 1478
				local x = baseBox.x -- 1479
				local y = baseBox.y + slideY + lift -- 1480
				local w = baseBox.width -- 1481
				local h = baseBox.height -- 1482
				local isHot = mode == "gamepad" and i == self.focusedSlot or mode ~= "gamepad" and i == self.hoverSlot -- 1483
				self:drawSingleTalentCard( -- 1485
					uiDraw, -- 1485
					uiInkDraw, -- 1485
					uiArt, -- 1485
					uiGlow, -- 1485
					ctx, -- 1485
					rg, -- 1485
					tid, -- 1485
					i, -- 1485
					x, -- 1485
					y, -- 1485
					w, -- 1485
					h, -- 1485
					isHot, -- 1485
					alpha, -- 1485
					mode -- 1485
				) -- 1485
			end -- 1485
			::__continue212:: -- 1485
			i = i + 1 -- 1469
		end -- 1469
	end -- 1469
end -- 1414
function RoguelikeUiPlugin.prototype.drawSingleTalentCard(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, tid, slotIdx, x, y, w, h, isHot, alpha, mode) -- 1489
	local meta = resolveTalentVisual(tid, rg) -- 1506
	local curRank = rg.ranks[tid] or 0 -- 1507
	local cx = x + w * 0.5 -- 1508
	local cy = y + h * 0.5 -- 1509
	local accent = isHot and PALETTE.rouge or meta.accent -- 1510
	uiArt:tryPlace( -- 1513
		"ink_frame_mask", -- 1513
		"rg_card_sh_" .. tostring(slotIdx), -- 1513
		cx, -- 1513
		cy - 4, -- 1513
		w + 26, -- 1513
		h + 24, -- 1513
		{ -- 1513
			color = toColor(PALETTE.voidDark), -- 1514
			opacity = 0.72 * alpha, -- 1514
			layer = -1 -- 1514
		} -- 1514
	) -- 1514
	if isHot then -- 1514
		local breathe = 0.86 + 0.14 * math.sin(self.animTime * 4) -- 1517
		fillRadialGlow( -- 1518
			uiGlow, -- 1518
			cx, -- 1518
			cy, -- 1518
			w * 0.74, -- 1518
			h * 0.64, -- 1518
			toColor(PALETTE.rouge, 34 * breathe * alpha), -- 1518
			Color(182, 58, 56, 0), -- 1518
			14 -- 1518
		) -- 1518
	end -- 1518
	local bgCol = isHot and Color( -- 1522
		28, -- 1522
		22, -- 1522
		27, -- 1522
		math.floor(244 * alpha + 0.5) -- 1522
	) or Color( -- 1522
		15, -- 1522
		18, -- 1522
		26, -- 1522
		math.floor(234 * alpha + 0.5) -- 1522
	) -- 1522
	local bdCol = toColor(isHot and PALETTE.rouge or meta.accent, (isHot and 235 or 155) * alpha) -- 1523
	uiDraw:drawRoundedRect( -- 1524
		Rect(x, y, w, h), -- 1524
		5, -- 1524
		bgCol, -- 1524
		isHot and 1.55 or 0.95, -- 1524
		bdCol -- 1524
	) -- 1524
	uiDraw:drawRect( -- 1526
		Rect(x + 5, y + 5, w - 10, h - 10), -- 1526
		Color(0, 0, 0, 0), -- 1526
		0.65, -- 1526
		toColor(isHot and PALETTE.amberCore or PALETTE.silkDim, (isHot and 115 or 68) * alpha) -- 1526
	) -- 1526
	drawFiligreeCorners( -- 1528
		uiInkDraw, -- 1528
		uiArt, -- 1528
		"rg_card_cn_" .. tostring(slotIdx), -- 1528
		x + 2, -- 1528
		y + 2, -- 1528
		w - 4, -- 1528
		h - 4, -- 1528
		accent, -- 1528
		(isHot and 0.94 or 0.62) * alpha, -- 1528
		22, -- 1528
		false, -- 1528
		3 -- 1528
	) -- 1528
	local topY = y + h - 22 -- 1531
	ctx.texts:put( -- 1532
		"xs", -- 1532
		meta.category, -- 1532
		x + 16, -- 1532
		topY, -- 1532
		toColor(meta.accentCore), -- 1532
		0, -- 1532
		0.5, -- 1532
		"Left", -- 1532
		1.2, -- 1532
		0.88 * alpha, -- 1532
		0.08 -- 1532
	) -- 1532
	local maxPips = math.max(curRank + 1, 3) -- 1535
	local pipStartX = x + w - 16 - (maxPips - 1) * 12 -- 1536
	local k = 0 -- 1537
	do -- 1537
		k = 0 -- 1538
		while k < maxPips do -- 1538
			local px = pipStartX + k * 12 -- 1539
			if k < curRank then -- 1539
				drawDiamond( -- 1541
					uiInkDraw, -- 1541
					px, -- 1541
					topY, -- 1541
					4, -- 1541
					4, -- 1541
					toColor(meta.accentCore, 230 * alpha) -- 1541
				) -- 1541
			elseif k == curRank then -- 1541
				drawDiamond( -- 1543
					uiInkDraw, -- 1543
					px, -- 1543
					topY, -- 1543
					4.4, -- 1543
					4.4, -- 1543
					toColor(isHot and PALETTE.rouge or PALETTE.amber, 220 * alpha), -- 1543
					1, -- 1543
					toColor(PALETTE.textBright, 220 * alpha) -- 1543
				) -- 1543
			else -- 1543
				drawDiamond( -- 1545
					uiInkDraw, -- 1545
					px, -- 1545
					topY, -- 1545
					3.2, -- 1545
					3.2, -- 1545
					Color(0, 0, 0, 0), -- 1545
					0.85, -- 1545
					toColor(PALETTE.silkDim, 130 * alpha) -- 1545
				) -- 1545
			end -- 1545
			k = k + 1 -- 1538
		end -- 1538
	end -- 1538
	drawHairline( -- 1549
		uiInkDraw, -- 1549
		uiArt, -- 1549
		"rg_card_hl_" .. tostring(slotIdx), -- 1549
		cx, -- 1549
		topY - 14, -- 1549
		w - 28, -- 1549
		accent, -- 1549
		0.45 * alpha, -- 1549
		false, -- 1549
		2 -- 1549
	) -- 1549
	local iconY = y + h - 76 -- 1552
	uiArt:tryPlace( -- 1553
		"ink_enso_fine", -- 1553
		"rg_card_enso_" .. tostring(slotIdx), -- 1553
		cx, -- 1553
		iconY, -- 1553
		62, -- 1553
		62, -- 1553
		{ -- 1553
			color = toColor(isHot and PALETTE.amberCore or meta.accent), -- 1554
			opacity = (isHot and 0.64 or 0.36) * alpha, -- 1554
			angle = self.animTime * (isHot and 16 or 6), -- 1554
			layer = 2 -- 1554
		} -- 1554
	) -- 1554
	fillRadialGlow( -- 1556
		uiGlow, -- 1556
		cx, -- 1556
		iconY, -- 1556
		34, -- 1556
		34, -- 1556
		toColor(meta.accent, (isHot and 42 or 20) * alpha), -- 1556
		Color(meta.accent.r, meta.accent.g, meta.accent.b, 0), -- 1556
		12 -- 1556
	) -- 1556
	drawTalentGlyph( -- 1557
		uiInkDraw, -- 1557
		cx, -- 1557
		iconY, -- 1557
		22, -- 1557
		tid, -- 1557
		isHot and meta.accentCore or meta.accent, -- 1557
		alpha, -- 1557
		isHot and PALETTE.textBright or meta.accentCore -- 1557
	) -- 1557
	local titleY = y + 114 -- 1560
	ctx.texts:put( -- 1561
		"md", -- 1562
		meta.title, -- 1563
		cx, -- 1564
		titleY, -- 1565
		toColor(isHot and PALETTE.textBright or meta.accentCore), -- 1566
		0.5, -- 1567
		0.5, -- 1568
		"Center", -- 1569
		5, -- 1570
		0.98 * alpha, -- 1571
		0.1 -- 1572
	) -- 1572
	ctx.texts:put( -- 1576
		"xs", -- 1577
		meta:shortEffect(rg, curRank), -- 1578
		cx, -- 1579
		titleY - 26, -- 1580
		toColor(isHot and PALETTE.amberCore or PALETTE.textBright), -- 1581
		0.5, -- 1582
		0.5, -- 1583
		"Center", -- 1584
		0.6, -- 1585
		0.96 * alpha, -- 1586
		0.08 -- 1587
	) -- 1587
	ctx.texts:put( -- 1589
		"xs", -- 1590
		meta:subEffect(rg, curRank), -- 1591
		cx, -- 1592
		titleY - 46, -- 1593
		toColor(PALETTE.textMid), -- 1594
		0.5, -- 1595
		0.5, -- 1596
		"Center", -- 1597
		0.4, -- 1598
		0.86 * alpha, -- 1599
		0.08 -- 1600
	) -- 1600
	local whisperAlpha = (isHot and 0.9 or (mode == "touch" and 0.62 or 0.36)) * alpha -- 1604
	ctx.texts:put( -- 1605
		"xs", -- 1606
		meta.whisper, -- 1607
		cx, -- 1608
		y + 44, -- 1609
		toColor(isHot and PALETTE.amberCore or PALETTE.textDim), -- 1610
		0.5, -- 1611
		0.5, -- 1612
		"Center", -- 1613
		0.2, -- 1614
		whisperAlpha, -- 1615
		0.06 -- 1616
	) -- 1616
	local footY = y + 18 -- 1620
	if isHot then -- 1620
		drawSilkRibbon( -- 1622
			uiDraw, -- 1622
			uiArt, -- 1622
			"rg_card_rib_" .. tostring(slotIdx), -- 1622
			cx, -- 1622
			footY, -- 1622
			w - 18, -- 1622
			24, -- 1622
			PALETTE.rougeSoft, -- 1622
			0.56 * alpha, -- 1622
			1 -- 1622
		) -- 1622
	end -- 1622
	if mode == "kbm" then -- 1622
		drawSilkKeycap( -- 1625
			uiInkDraw, -- 1625
			ctx.texts, -- 1625
			cx - 42, -- 1625
			footY - 10, -- 1625
			22, -- 1625
			20, -- 1625
			"" .. tostring(slotIdx + 1), -- 1625
			accent, -- 1625
			alpha, -- 1625
			isHot -- 1625
		) -- 1625
		ctx.texts:put( -- 1626
			"xs", -- 1626
			isHot and "落印习得" or "习得", -- 1626
			cx - 12, -- 1626
			footY, -- 1626
			toColor(isHot and PALETTE.textBright or PALETTE.textMid), -- 1626
			0, -- 1626
			0.5, -- 1626
			"Left", -- 1626
			1, -- 1626
			0.94 * alpha, -- 1626
			0.08 -- 1626
		) -- 1626
	elseif mode == "gamepad" then -- 1626
		local label = isHot and "◆ L3 落印 ◆" or ("第" .. rankChinese(slotIdx + 1)) .. "筹" -- 1628
		ctx.texts:put( -- 1629
			"xs", -- 1629
			label, -- 1629
			cx, -- 1629
			footY, -- 1629
			toColor(isHot and PALETTE.amberCore or PALETTE.textDim), -- 1629
			0.5, -- 1629
			0.5, -- 1629
			"Center", -- 1629
			1, -- 1629
			0.94 * alpha, -- 1629
			0.08 -- 1629
		) -- 1629
	else -- 1629
		ctx.texts:put( -- 1631
			"xs", -- 1631
			"轻触落印", -- 1631
			cx, -- 1631
			footY, -- 1631
			toColor(PALETTE.amberCore), -- 1631
			0.5, -- 1631
			0.5, -- 1631
			"Center", -- 1631
			1.2, -- 1631
			0.95 * alpha, -- 1631
			0.08 -- 1631
		) -- 1631
	end -- 1631
end -- 1489
function RoguelikeUiPlugin.prototype.drawCompactTalentTallies(self, uiDraw, uiInkDraw, uiArt, ctx, rg, safe) -- 1637
	local offers = rg.offers -- 1645
	local touchMode = ctx.input:isTouchMode() -- 1646
	local mode = ctx.input.inputMode -- 1647
	local boxes = ____exports.computeRoguelikeCardRects( -- 1648
		ctx.uiW, -- 1648
		ctx.uiH, -- 1648
		#offers, -- 1648
		false, -- 1648
		touchMode, -- 1648
		safe.top -- 1648
	) -- 1648
	self.lastCardBoxes = boxes -- 1649
	local i = 0 -- 1651
	do -- 1651
		i = 0 -- 1652
		while i < #offers do -- 1652
			local tid = offers[i + 1] -- 1653
			local box = boxes[i + 1] -- 1654
			local meta = resolveTalentVisual(tid, rg) -- 1655
			local isHot = mode == "gamepad" and i == self.focusedSlot or mode ~= "gamepad" and i == self.hoverSlot -- 1656
			local cy = box.y + box.height * 0.5 -- 1658
			local bdCol = isHot and PALETTE.rouge or meta.accent -- 1659
			uiDraw:drawRoundedRect( -- 1661
				box, -- 1662
				4, -- 1663
				toColor(isHot and PALETTE.inkWarm or PALETTE.panelBgDeep, isHot and 236 or 210), -- 1664
				isHot and 1.4 or 0.9, -- 1665
				toColor(bdCol, isHot and 235 or 178) -- 1666
			) -- 1666
			drawTalentGlyph( -- 1668
				uiInkDraw, -- 1668
				box.x + 20, -- 1668
				cy, -- 1668
				10.5, -- 1668
				tid, -- 1668
				meta.accent, -- 1668
				0.96, -- 1668
				meta.accentCore -- 1668
			) -- 1668
			if mode == "kbm" then -- 1668
				drawSilkKeycap( -- 1670
					uiInkDraw, -- 1670
					ctx.texts, -- 1670
					box.x + 36, -- 1670
					cy - 10, -- 1670
					20, -- 1670
					20, -- 1670
					"" .. tostring(i + 1), -- 1670
					bdCol, -- 1670
					0.95, -- 1670
					isHot -- 1670
				) -- 1670
				ctx.texts:put( -- 1671
					"xs", -- 1671
					meta.title, -- 1671
					box.x + 62, -- 1671
					cy + 7, -- 1671
					toColor(PALETTE.textBright), -- 1671
					0, -- 1671
					0.5, -- 1671
					"Left", -- 1671
					0.8, -- 1671
					0.96, -- 1671
					0.08 -- 1671
				) -- 1671
				ctx.texts:put( -- 1672
					"xs", -- 1672
					meta:shortEffect(rg, rg.ranks[tid] or 0), -- 1672
					box.x + 62, -- 1672
					cy - 8, -- 1672
					toColor(meta.accentCore), -- 1672
					0, -- 1672
					0.5, -- 1672
					"Left", -- 1672
					0.2, -- 1672
					0.82, -- 1672
					0.06 -- 1672
				) -- 1672
			else -- 1672
				drawBlossomDot( -- 1674
					uiInkDraw, -- 1674
					uiArt, -- 1674
					"rg_cmp_dot_" .. tostring(i), -- 1674
					box.x + 38, -- 1674
					cy, -- 1674
					isHot and 11 or 7, -- 1674
					bdCol, -- 1674
					0.95, -- 1674
					4 -- 1674
				) -- 1674
				ctx.texts:put( -- 1675
					"xs", -- 1675
					(meta.title .. " · ") .. meta.category, -- 1675
					box.x + 50, -- 1675
					cy + 7, -- 1675
					toColor(PALETTE.textBright), -- 1675
					0, -- 1675
					0.5, -- 1675
					"Left", -- 1675
					0.6, -- 1675
					0.96, -- 1675
					0.08 -- 1675
				) -- 1675
				ctx.texts:put( -- 1676
					"xs", -- 1676
					meta:shortEffect(rg, rg.ranks[tid] or 0), -- 1676
					box.x + 50, -- 1676
					cy - 8, -- 1676
					toColor(meta.accentCore), -- 1676
					0, -- 1676
					0.5, -- 1676
					"Left", -- 1676
					0.2, -- 1676
					0.82, -- 1676
					0.06 -- 1676
				) -- 1676
			end -- 1676
			i = i + 1 -- 1652
		end -- 1652
	end -- 1652
	local last = boxes[#boxes] -- 1681
	local cTogW = touchMode and 76 or 50 -- 1682
	local cTogH = touchMode and 36 or 26 -- 1683
	local togRect = Rect( -- 1684
		math.min(ctx.uiW - cTogW - 10 - safe.right, last.x + last.width + 8), -- 1684
		last.y + (last.height - cTogH) * 0.5, -- 1684
		cTogW, -- 1684
		cTogH -- 1684
	) -- 1684
	self.expandToggleBox = togRect -- 1685
	local cmpPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1686
	local cmpTogHot = not touchMode and (ctx.input.uiInside or ctx.input.inside) and togRect:containsPoint(cmpPtr) -- 1687
	uiDraw:drawRoundedRect( -- 1688
		togRect, -- 1688
		5, -- 1688
		toColor(cmpTogHot and PALETTE.rougeSoft or PALETTE.inkWash, cmpTogHot and 225 or 190), -- 1688
		cmpTogHot and 1.2 or 0.9, -- 1688
		toColor(cmpTogHot and PALETTE.amberCore or PALETTE.amber, cmpTogHot and 235 or 175) -- 1688
	) -- 1688
	ctx.texts:put( -- 1689
		"xs", -- 1689
		"展开", -- 1689
		togRect.x + cTogW * 0.5, -- 1689
		togRect.y + cTogH * 0.5, -- 1689
		toColor(cmpTogHot and PALETTE.textBright or PALETTE.amberCore), -- 1689
		0.5, -- 1689
		0.5, -- 1689
		"Center", -- 1689
		0.6, -- 1689
		cmpTogHot and 0.98 or 0.92, -- 1689
		0.08 -- 1689
	) -- 1689
end -- 1637
function RoguelikeUiPlugin.prototype.drawSealAndAbsorb(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, anim) -- 1694
	local meta = resolveTalentVisual(anim.talentId, rg) -- 1703
	local pb = anim.pickedBox -- 1704
	local pcx = pb.x + pb.width * 0.5 -- 1705
	local pcy = pb.y + pb.height * 0.5 -- 1706
	if anim.elapsed < anim.sealDuration then -- 1706
		local t = clamp(anim.elapsed / anim.sealDuration, 0, 1) -- 1709
		local i = 0 -- 1711
		do -- 1711
			i = 0 -- 1712
			while i < #anim.allBoxes do -- 1712
				do -- 1712
					if i == anim.pickedSlot then -- 1712
						goto __continue233 -- 1714
					end -- 1714
					local ob = anim.allBoxes[i + 1] -- 1716
					local dir = i < anim.pickedSlot and -1 or 1 -- 1717
					local drift = dir * easeOutCubic(t) * 26 -- 1718
					local oa = (1 - t) * 0.55 -- 1719
					uiDraw:drawRoundedRect( -- 1720
						Rect( -- 1720
							ob.x + drift, -- 1720
							ob.y - easeOutCubic(t) * 8, -- 1720
							ob.width, -- 1720
							ob.height -- 1720
						), -- 1720
						5, -- 1720
						Color( -- 1720
							15, -- 1720
							18, -- 1720
							26, -- 1720
							math.floor(180 * oa + 0.5) -- 1720
						), -- 1720
						0.8, -- 1720
						toColor(PALETTE.silkDim, 110 * oa) -- 1720
					) -- 1720
				end -- 1720
				::__continue233:: -- 1720
				i = i + 1 -- 1712
			end -- 1712
		end -- 1712
		local pop = 1 + (1 - easeOutCubic(t)) * 0.04 -- 1724
		local sw = pb.width * pop -- 1725
		local sh = pb.height * pop -- 1726
		local sx = pcx - sw * 0.5 -- 1727
		local sy = pcy - sh * 0.5 -- 1728
		fillRadialGlow( -- 1729
			uiGlow, -- 1729
			pcx, -- 1729
			pcy, -- 1729
			sw * 0.72, -- 1729
			sh * 0.62, -- 1729
			toColor(PALETTE.rouge, 56 * (1 - t * 0.4)), -- 1729
			Color(182, 58, 56, 0), -- 1729
			14 -- 1729
		) -- 1729
		uiDraw:drawRoundedRect( -- 1730
			Rect(sx, sy, sw, sh), -- 1730
			5, -- 1730
			Color(34, 22, 27, 245), -- 1730
			1.8, -- 1730
			toColor(PALETTE.rouge, 245) -- 1730
		) -- 1730
		drawTalentGlyph( -- 1731
			uiInkDraw, -- 1731
			pcx, -- 1731
			pcy + (anim.fromExpanded and 24 or 0), -- 1731
			anim.fromExpanded and 22 or 12, -- 1731
			anim.talentId, -- 1731
			meta.accentCore, -- 1731
			0.96, -- 1731
			PALETTE.textBright -- 1731
		) -- 1731
		ctx.texts:put( -- 1732
			"md", -- 1732
			meta.title, -- 1732
			pcx, -- 1732
			pcy - (anim.fromExpanded and 22 or 0), -- 1732
			toColor(PALETTE.textBright), -- 1732
			0.5, -- 1732
			0.5, -- 1732
			"Center", -- 1732
			4, -- 1732
			0.98, -- 1732
			0.1 -- 1732
		) -- 1732
		local slam = 1 + (1 - t) ^ 2 * 0.55 -- 1735
		drawLoneSeal( -- 1736
			uiInkDraw, -- 1737
			uiArt, -- 1738
			ctx.texts, -- 1739
			"rg_pick_seal", -- 1740
			pcx + (anim.fromExpanded and pb.width * 0.26 or pb.width * 0.34), -- 1741
			pcy - (anim.fromExpanded and pb.height * 0.22 or 0), -- 1742
			26 * slam, -- 1743
			50 * slam, -- 1744
			"契", -- 1745
			"印", -- 1746
			PALETTE.sealRedBright, -- 1747
			PALETTE.sealText, -- 1748
			0.96, -- 1749
			6 -- 1750
		) -- 1750
		return -- 1752
	end -- 1752
	local t = clamp( -- 1756
		(anim.elapsed - anim.sealDuration) / math.max(0.01, anim.absorbDuration), -- 1756
		0, -- 1756
		1 -- 1756
	) -- 1756
	local dest = self:computeAbsorbTargetUi(ctx, rg, anim.targetKind) -- 1757
	local ctrlX = (pcx + dest.x) * 0.5 -- 1758
	local ctrlY = math.max(pcy, dest.y) + 76 -- 1759
	local headT = easeInOutQuad(t) -- 1762
	local samples = 10 -- 1763
	local s = 0 -- 1764
	local prevPt -- 1765
	do -- 1765
		s = 0 -- 1766
		while s <= samples do -- 1766
			local u = math.max(0, headT - (samples - s) * 0.032) -- 1767
			local inv = 1 - u -- 1768
			local bx = inv * inv * pcx + 2 * inv * u * ctrlX + u * u * dest.x -- 1769
			local by = inv * inv * pcy + 2 * inv * u * ctrlY + u * u * dest.y -- 1770
			local pt = Vec2(bx, by) -- 1771
			if prevPt ~= nil then -- 1771
				local segA = s / samples * (1 - t * 0.35) -- 1773
				uiGlow:drawSegment( -- 1774
					prevPt, -- 1774
					pt, -- 1774
					1.6 + s / samples * 2.4, -- 1774
					toColor( -- 1774
						meta.accentCore, -- 1774
						math.floor(210 * segA + 0.5) -- 1774
					) -- 1774
				) -- 1774
			end -- 1774
			if s % 2 == 1 then -- 1774
				uiGlow:drawDot( -- 1777
					pt, -- 1777
					2 + s / samples * 2.2, -- 1777
					toColor( -- 1777
						PALETTE.amberCore, -- 1777
						math.floor(180 * (s / samples) * (1 - t * 0.3) + 0.5) -- 1777
					) -- 1777
				) -- 1777
			end -- 1777
			prevPt = pt -- 1779
			s = s + 1 -- 1766
		end -- 1766
	end -- 1766
	local invH = 1 - headT -- 1781
	local hx = invH * invH * pcx + 2 * invH * headT * ctrlX + headT * headT * dest.x -- 1782
	local hy = invH * invH * pcy + 2 * invH * headT * ctrlY + headT * headT * dest.y -- 1783
	fillRadialGlow( -- 1784
		uiGlow, -- 1784
		hx, -- 1784
		hy, -- 1784
		22, -- 1784
		22, -- 1784
		toColor(meta.accentCore, 96 * (1 - t * 0.3)), -- 1784
		Color(meta.accent.r, meta.accent.g, meta.accent.b, 0), -- 1784
		12 -- 1784
	) -- 1784
	drawDiamond( -- 1785
		uiInkDraw, -- 1785
		hx, -- 1785
		hy, -- 1785
		5.5, -- 1785
		5.5, -- 1785
		toColor(PALETTE.textBright, 240) -- 1785
	) -- 1785
end -- 1694
function RoguelikeUiPlugin.prototype.computeAbsorbTargetUi(self, ctx, rg, target) -- 1788
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 1789
	local bx = 28 + safe.left -- 1790
	local hpY = ctx.uiH - 56 - safe.top -- 1791
	if target == "hp" then -- 1791
		return { -- 1793
			x = bx + 44 + math.min(5, rg.maxHp) * 52, -- 1793
			y = hpY -- 1793
		} -- 1793
	end -- 1793
	if target == "gun" then -- 1793
		local p = ctx.p -- 1796
		return { -- 1797
			x = clamp( -- 1798
				ctx.cam:sx(p.player.x + p.player.facing * 14) / ctx.uiScale, -- 1798
				80, -- 1798
				ctx.uiW - 80 -- 1798
			), -- 1798
			y = clamp( -- 1799
				ctx.cam:sy(p.player.y + p.player.h * 0.62, p.player.depth) / ctx.uiScale, -- 1799
				80, -- 1799
				ctx.uiH - 80 -- 1799
			) -- 1799
		} -- 1799
	end -- 1799
	if target == "shoulder" then -- 1799
		local p = ctx.p -- 1803
		return { -- 1804
			x = clamp( -- 1805
				ctx.cam:sx(p.player.x) / ctx.uiScale, -- 1805
				80, -- 1805
				ctx.uiW - 80 -- 1805
			), -- 1805
			y = clamp( -- 1806
				ctx.cam:sy(p.player.y + p.player.h * 0.72, p.player.depth) / ctx.uiScale, -- 1806
				80, -- 1806
				ctx.uiH - 80 -- 1806
			) -- 1806
		} -- 1806
	end -- 1806
	if target == "satchel" then -- 1806
		return {x = bx + 86, y = hpY - 68} -- 1810
	end -- 1810
	return {x = bx + 64, y = hpY - 36} -- 1812
end -- 1788
function RoguelikeUiPlugin.prototype.drawSegmentClearRibbon(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, safe) -- 1817
	local elapsed = SEGMENT_BANNER_DURATION - self.segmentBannerT -- 1825
	local fadeIn = clamp(elapsed / 0.24, 0, 1) -- 1826
	local fadeOut = clamp(self.segmentBannerT / 0.36, 0, 1) -- 1827
	local alpha = easeOutCubic(fadeIn) * fadeOut -- 1828
	if alpha <= 0.01 then -- 1828
		return -- 1830
	end -- 1830
	local cx = ctx.uiW * 0.5 -- 1832
	local cy = ctx.uiH - 134 - safe.top -- 1833
	drawSilkVeil( -- 1834
		uiDraw, -- 1834
		uiArt, -- 1834
		"rg_seg_veil", -- 1834
		cx, -- 1834
		cy, -- 1834
		460, -- 1834
		74, -- 1834
		PALETTE.inkWash, -- 1834
		0.78 * alpha, -- 1834
		2 -- 1834
	) -- 1834
	drawMistCurve( -- 1835
		uiArt, -- 1835
		"rg_seg_mist", -- 1835
		cx, -- 1835
		cy, -- 1835
		420, -- 1835
		66, -- 1835
		PALETTE.amber, -- 1835
		0.24 * alpha, -- 1835
		2 -- 1835
	) -- 1835
	drawHairline( -- 1836
		uiInkDraw, -- 1836
		uiArt, -- 1836
		"rg_seg_top", -- 1836
		cx, -- 1836
		cy + 32, -- 1836
		320, -- 1836
		PALETTE.amberCore, -- 1836
		0.58 * alpha, -- 1836
		true, -- 1836
		4 -- 1836
	) -- 1836
	drawHairline( -- 1837
		uiInkDraw, -- 1837
		uiArt, -- 1837
		"rg_seg_bot", -- 1837
		cx, -- 1837
		cy - 32, -- 1837
		280, -- 1837
		PALETTE.silkDim, -- 1837
		0.44 * alpha, -- 1837
		false, -- 1837
		4 -- 1837
	) -- 1837
	fillRadialGlow( -- 1838
		uiGlow, -- 1838
		cx, -- 1838
		cy + 6, -- 1838
		130, -- 1838
		34, -- 1838
		toColor(PALETTE.amber, 26 * alpha), -- 1838
		Color(214, 186, 146, 0), -- 1838
		12 -- 1838
	) -- 1838
	ctx.texts:put( -- 1840
		"banner", -- 1840
		self.segmentBannerHeadline, -- 1840
		cx, -- 1840
		cy + 9, -- 1840
		toColor(PALETTE.textBright), -- 1840
		0.5, -- 1840
		0.5, -- 1840
		"Center", -- 1840
		8, -- 1840
		0.96 * alpha, -- 1840
		0.12 -- 1840
	) -- 1840
	ctx.texts:put( -- 1841
		"xs", -- 1841
		self.segmentBannerSub, -- 1841
		cx, -- 1841
		cy - 18, -- 1841
		toColor(PALETTE.amberCore), -- 1841
		0.5, -- 1841
		0.5, -- 1841
		"Center", -- 1841
		1.6, -- 1841
		0.92 * alpha, -- 1841
		0.08 -- 1841
	) -- 1841
end -- 1817
function RoguelikeUiPlugin.prototype.drawDeathRecapOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, snap) -- 1846
	local elapsed = DEATH_RECAP_DURATION - self.deathRecapT -- 1854
	local fadeIn = clamp(elapsed / 0.26, 0, 1) -- 1855
	local fadeOut = clamp(self.deathRecapT / 0.44, 0, 1) -- 1856
	local alpha = easeOutCubic(fadeIn) * fadeOut -- 1857
	if alpha <= 0.01 then -- 1857
		return -- 1859
	end -- 1859
	local cx = ctx.uiW * 0.5 -- 1861
	local cy = ctx.uiH * 0.52 -- 1862
	uiDraw:drawRect( -- 1865
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1865
		Color( -- 1865
			8, -- 1865
			10, -- 1865
			16, -- 1865
			math.floor(168 * alpha + 0.5) -- 1865
		) -- 1865
	) -- 1865
	drawMistCurve( -- 1866
		uiArt, -- 1866
		"rg_recap_mist", -- 1866
		cx, -- 1866
		cy, -- 1866
		640, -- 1866
		140, -- 1866
		PALETTE.rougeSoft, -- 1866
		0.24 * alpha, -- 1866
		1 -- 1866
	) -- 1866
	fillRadialGlow( -- 1867
		uiGlow, -- 1867
		cx, -- 1867
		cy + 20, -- 1867
		220, -- 1867
		110, -- 1867
		toColor(PALETTE.rouge, 26 * alpha), -- 1867
		Color(182, 58, 56, 0), -- 1867
		14 -- 1867
	) -- 1867
	ctx.texts:put( -- 1870
		"banner", -- 1870
		"折筹重整", -- 1870
		cx, -- 1870
		cy + 88, -- 1870
		toColor(PALETTE.textBright), -- 1870
		0.5, -- 1870
		0.5, -- 1870
		"Center", -- 1870
		10, -- 1870
		0.96 * alpha, -- 1870
		0.12 -- 1870
	) -- 1870
	drawHairline( -- 1871
		uiInkDraw, -- 1871
		uiArt, -- 1871
		"rg_recap_line", -- 1871
		cx, -- 1871
		cy + 48, -- 1871
		360, -- 1871
		PALETTE.rouge, -- 1871
		0.62 * alpha, -- 1871
		true, -- 1871
		3 -- 1871
	) -- 1871
	local scatterT = clamp((elapsed - 0.22) / 1.15, 0, 1) -- 1874
	local ids = {} -- 1875
	for k in pairs(snap.ranks) do -- 1876
		if snap.ranks[k] > 0 then -- 1876
			ids[#ids + 1] = k -- 1878
		end -- 1878
	end -- 1878
	if #ids > 0 then -- 1878
		local step = 76 -- 1882
		local startX = cx - (#ids - 1) * step * 0.5 -- 1883
		local i = 0 -- 1884
		do -- 1884
			i = 0 -- 1885
			while i < #ids do -- 1885
				local tid = ids[i + 1] -- 1886
				local meta = resolveTalentVisual(tid) -- 1887
				local dir = #ids == 1 and 0 or i - (#ids - 1) * 0.5 -- 1888
				local dx = dir * easeOutCubic(scatterT) * 28 -- 1889
				local dy = easeOutCubic(scatterT) * 24 -- 1890
				local chipA = alpha * (1 - scatterT * 0.85) -- 1891
				local ix = startX + i * step + dx -- 1892
				local iy = cy + 6 + dy -- 1893
				uiDraw:drawRoundedRect( -- 1894
					Rect(ix - 24, iy - 18, 48, 36), -- 1894
					4, -- 1894
					toColor(PALETTE.inkWash, 180 * chipA), -- 1894
					0.9, -- 1894
					toColor(meta.accent, 150 * chipA) -- 1894
				) -- 1894
				drawTalentGlyph( -- 1895
					uiInkDraw, -- 1895
					ix, -- 1895
					iy, -- 1895
					12, -- 1895
					tid, -- 1895
					meta.accent, -- 1895
					chipA, -- 1895
					meta.accentCore -- 1895
				) -- 1895
				if scatterT > 0.08 then -- 1895
					uiGlow:drawDot( -- 1898
						Vec2(ix + dir * 10, iy + 14 + scatterT * 14), -- 1898
						2, -- 1898
						toColor(PALETTE.silkDim, 140 * chipA) -- 1898
					) -- 1898
					uiGlow:drawDot( -- 1899
						Vec2(ix - dir * 8, iy + 8 + scatterT * 20), -- 1899
						1.6, -- 1899
						toColor(PALETTE.rouge, 130 * chipA) -- 1899
					) -- 1899
				end -- 1899
				i = i + 1 -- 1885
			end -- 1885
		end -- 1885
	end -- 1885
	local countText = snap.totalRanks > 0 and ("曾习" .. toChineseUpper(snap.totalRanks)) .. "筹" or "尚未择筹" -- 1904
	local summary = ((((("止步于「" .. snap.stageName) .. "」 · ") .. countText) .. " · ") .. weaponMetaOf(snap.weaponId).name) .. " · 筹散人安，重整再护" -- 1905
	ctx.texts:put( -- 1906
		"sm", -- 1906
		summary, -- 1906
		cx, -- 1906
		cy - 48, -- 1906
		toColor(PALETTE.amberCore), -- 1906
		0.5, -- 1906
		0.5, -- 1906
		"Center", -- 1906
		1, -- 1906
		0.94 * alpha, -- 1906
		0.08 -- 1906
	) -- 1906
	ctx.texts:put( -- 1907
		"xs", -- 1907
		"新一轮护送将自城外巷路再启", -- 1907
		cx, -- 1907
		cy - 82, -- 1907
		toColor(PALETTE.textDim), -- 1907
		0.5, -- 1907
		0.5, -- 1907
		"Center", -- 1907
		1.2, -- 1907
		0.78 * alpha, -- 1907
		0.06 -- 1907
	) -- 1907
	if ctx.p.escortFailed then -- 1907
		local btns = ____exports.computeEscortDeathButtons(ctx.uiW, ctx.uiH) -- 1909
		local boxes = {btns.retry, btns.title} -- 1910
		local dPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1911
		local dInside = not ctx.input:isTouchMode() and ctx.input.inputMode == "kbm" and (ctx.input.uiInside or ctx.input.inside) -- 1912
		local moved = math.abs(ctx.input.uiDx) + math.abs(ctx.input.uiDy) >= ctx.uiScale -- 1913
		do -- 1913
			local i = 0 -- 1914
			while i < #boxes do -- 1914
				local box = boxes[i + 1] -- 1915
				local hovered = dInside and box:containsPoint(dPtr) -- 1916
				if hovered and moved and self.deathSelected ~= i then -- 1916
					self.deathSelected = i -- 1918
					ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.44, 0.045) -- 1919
				end -- 1919
				local active = i == self.deathSelected or hovered -- 1921
				local color = active and PALETTE.amberCore or PALETTE.silkLine -- 1922
				uiDraw:drawRoundedRect( -- 1923
					box, -- 1923
					4, -- 1923
					toColor(active and PALETTE.inkWarm or PALETTE.inkWash, active and 236 or 210), -- 1923
					active and 1.45 or 1, -- 1923
					toColor(color) -- 1923
				) -- 1923
				ctx.texts:put( -- 1924
					"sm", -- 1924
					i == 0 and "重整再赴" or "返回标题", -- 1924
					box.x + box.width / 2, -- 1924
					box.y + box.height / 2, -- 1925
					toColor(active and PALETTE.textBright or color), -- 1925
					0.5, -- 1925
					0.5, -- 1925
					"Center" -- 1925
				) -- 1925
				i = i + 1 -- 1914
			end -- 1914
		end -- 1914
	end -- 1914
end -- 1846
function RoguelikeUiPlugin.prototype.drawBuildLedger(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe) -- 1932
	local appear = easeOutCubic(self.ledgerAnimT) -- 1941
	local cx = ctx.uiW * 0.5 -- 1942
	local pageW = math.min(ctx.uiW - 96 - safe.left - safe.right, 880) -- 1943
	local pageH = math.min(ctx.uiH - 116 - safe.top - safe.bottom, 504) -- 1944
	local px = cx - pageW * 0.5 -- 1945
	local py = (ctx.uiH - pageH) * 0.5 + (1 - appear) * -14 -- 1946
	local midY = py + pageH * 0.5 -- 1947
	self.ledgerPanelBox = Rect(px, py, pageW, pageH) -- 1948
	uiDraw:drawRect( -- 1951
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1951
		Color( -- 1951
			7, -- 1951
			9, -- 1951
			15, -- 1951
			math.floor(188 * appear + 0.5) -- 1951
		) -- 1951
	) -- 1951
	uiArt:tryPlace( -- 1952
		"ink_frame_mask", -- 1952
		"rg_led_sh", -- 1952
		cx, -- 1952
		midY - 6, -- 1952
		pageW + 52, -- 1952
		pageH + 46, -- 1952
		{ -- 1952
			color = toColor(PALETTE.voidDark), -- 1953
			opacity = 0.84 * appear, -- 1953
			layer = -1 -- 1953
		} -- 1953
	) -- 1953
	if not uiArt:tryPlace( -- 1953
		"ink_song_paper", -- 1955
		"rg_led_paper", -- 1955
		cx, -- 1955
		midY, -- 1955
		pageW, -- 1955
		pageH, -- 1955
		{opacity = 0.98 * appear, layer = 1} -- 1955
	) then -- 1955
		uiDraw:drawRect( -- 1956
			Rect(px, py, pageW, pageH), -- 1956
			toColor(PALETTE.xuanPaper, 248 * appear), -- 1956
			1, -- 1956
			toColor(PALETTE.silkDim, 180 * appear) -- 1956
		) -- 1956
	end -- 1956
	fillRadialGlow( -- 1958
		uiGlow, -- 1958
		cx, -- 1958
		midY + 36, -- 1958
		260, -- 1958
		140, -- 1958
		Color( -- 1958
			236, -- 1958
			224, -- 1958
			202, -- 1958
			math.floor(16 * appear + 0.5) -- 1958
		), -- 1958
		Color(236, 224, 202, 0), -- 1958
		14 -- 1958
	) -- 1958
	local inX = px + 36 -- 1961
	local inY = py + 28 -- 1962
	local inW = pageW - 72 -- 1963
	local inH = pageH - 56 -- 1964
	local redSilk = toColor(PALETTE.rouge, 118 * appear) -- 1965
	local redFaint = toColor(PALETTE.rouge, 56 * appear) -- 1966
	uiInkDraw:drawRect( -- 1967
		Rect(inX, inY, inW, inH), -- 1967
		Color(0, 0, 0, 0), -- 1967
		0.95, -- 1967
		redSilk -- 1967
	) -- 1967
	uiInkDraw:drawRect( -- 1968
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 1968
		Color(0, 0, 0, 0), -- 1968
		0.55, -- 1968
		redFaint -- 1968
	) -- 1968
	local headY = inY + inH - 26 -- 1971
	local routeZh = rg.routeTag == "drygoods" and " · 布行暗渡" or (rg.routeTag == "outer" and " · 外檐强行" or "") -- 1972
	ctx.texts:put( -- 1973
		"lg", -- 1973
		"行军札记", -- 1973
		inX + 18, -- 1973
		headY, -- 1973
		toColor(PALETTE.xuanInk), -- 1973
		0, -- 1973
		0.5, -- 1973
		"Left", -- 1973
		3, -- 1973
		0.96 * appear, -- 1973
		0 -- 1973
	) -- 1973
	local metaInfo = ((("筹号 " .. tostring(rg.seed)) .. "  ·  用时 ") .. mmss(rg.ticks)) .. routeZh -- 1974
	ctx.texts:put( -- 1975
		"xs", -- 1975
		metaInfo, -- 1975
		inX + 158, -- 1975
		headY - 2, -- 1975
		toColor(PALETTE.xuanInkSub), -- 1975
		0, -- 1975
		0.5, -- 1975
		"Left", -- 1975
		1, -- 1975
		0.88 * appear, -- 1975
		0 -- 1975
	) -- 1975
	local ledgerCloseTouch = ctx.input:isTouchMode() -- 1978
	local closeW = ledgerCloseTouch and 104 or 76 -- 1979
	local closeH = ledgerCloseTouch and 38 or 26 -- 1980
	local closeRect = Rect(inX + inW - closeW - 14, headY - closeH * 0.5, closeW, closeH) -- 1981
	self.ledgerCloseBox = closeRect -- 1982
	local ledPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1983
	local closeHot = not ctx.input:isTouchMode() and (ctx.input.uiInside or ctx.input.inside) and closeRect:containsPoint(ledPtr) -- 1984
	uiInkDraw:drawRect( -- 1985
		closeRect, -- 1985
		Color( -- 1985
			168, -- 1985
			46, -- 1985
			44, -- 1985
			math.floor((closeHot and 64 or 28) * appear + 0.5) -- 1985
		), -- 1985
		closeHot and 1.3 or 0.9, -- 1985
		toColor(PALETTE.rouge, (closeHot and 235 or 185) * appear) -- 1985
	) -- 1985
	ctx.texts:put( -- 1986
		"xs", -- 1986
		"合卷", -- 1986
		closeRect.x + closeW * 0.5, -- 1986
		headY, -- 1986
		toColor(PALETTE.rouge), -- 1986
		0.5, -- 1986
		0.5, -- 1986
		"Center", -- 1986
		1.4, -- 1986
		(closeHot and 1 or 0.92) * appear, -- 1986
		0 -- 1986
	) -- 1986
	uiInkDraw:drawSegment( -- 1987
		Vec2(inX + 12, headY - 20), -- 1987
		Vec2(inX + inW - 12, headY - 20), -- 1987
		0.85, -- 1987
		redSilk -- 1987
	) -- 1987
	local foldX = inX + inW * 0.48 -- 1990
	uiInkDraw:drawSegment( -- 1991
		Vec2(foldX - 3, inY + 12), -- 1991
		Vec2(foldX - 3, headY - 26), -- 1991
		0.65, -- 1991
		redFaint -- 1991
	) -- 1991
	uiInkDraw:drawSegment( -- 1992
		Vec2(foldX + 3, inY + 12), -- 1992
		Vec2(foldX + 3, headY - 26), -- 1992
		0.65, -- 1992
		redFaint -- 1992
	) -- 1992
	local leftX = inX + 18 -- 1995
	local leftW = foldX - leftX - 18 -- 1996
	local secTopY = headY - 40 -- 1997
	ctx.texts:put( -- 1998
		"sm", -- 1998
		"此行舆图与兵备", -- 1998
		leftX, -- 1998
		secTopY, -- 1998
		toColor(PALETTE.rouge), -- 1998
		0, -- 1998
		0.5, -- 1998
		"Left", -- 1998
		1.6, -- 1998
		0.92 * appear, -- 1998
		0 -- 1998
	) -- 1998
	local stY = secTopY - 34 -- 2001
	local stages = rg.stages -- 2002
	if #stages > 0 then -- 2002
		local sx0 = leftX + 14 -- 2004
		local sx1 = leftX + leftW - 14 -- 2005
		local step = #stages > 1 and (sx1 - sx0) / (#stages - 1) or 0 -- 2006
		uiInkDraw:drawSegment( -- 2007
			Vec2(sx0, stY), -- 2007
			Vec2(sx1, stY), -- 2007
			0.9, -- 2007
			toColor(PALETTE.xuanInkSub, 130 * appear) -- 2007
		) -- 2007
		local si = 0 -- 2008
		do -- 2008
			si = 0 -- 2009
			while si < #stages do -- 2009
				local st = stages[si + 1] -- 2010
				local nx = sx0 + si * step -- 2011
				if st.current then -- 2011
					drawDiamond( -- 2013
						uiInkDraw, -- 2013
						nx, -- 2013
						stY, -- 2013
						5.5, -- 2013
						5.5, -- 2013
						toColor(PALETTE.rouge, 235 * appear) -- 2013
					) -- 2013
				elseif st.cleared then -- 2013
					drawDiamond( -- 2015
						uiInkDraw, -- 2015
						nx, -- 2015
						stY, -- 2015
						4.5, -- 2015
						4.5, -- 2015
						toColor(PALETTE.xuanInk, 210 * appear) -- 2015
					) -- 2015
				else -- 2015
					drawDiamond( -- 2017
						uiInkDraw, -- 2017
						nx, -- 2017
						stY, -- 2017
						4, -- 2017
						4, -- 2017
						Color(232, 227, 216, 255), -- 2017
						0.9, -- 2017
						toColor(PALETTE.xuanInkSub, 150 * appear) -- 2017
					) -- 2017
				end -- 2017
				ctx.texts:put( -- 2019
					"xs", -- 2019
					st.label, -- 2019
					nx, -- 2019
					stY - 18, -- 2019
					toColor(st.current and PALETTE.rouge or PALETTE.xuanInk), -- 2019
					0.5, -- 2019
					0.5, -- 2019
					"Center", -- 2019
					0.2, -- 2019
					(st.current and 0.98 or 0.78) * appear, -- 2019
					0 -- 2019
				) -- 2019
				si = si + 1 -- 2009
			end -- 2009
		end -- 2009
	end -- 2009
	local gunBoxY = stY - 142 -- 2024
	local gunBoxH = 104 -- 2025
	local wMeta = weaponMetaOf(rg.equippedWeapon) -- 2026
	uiInkDraw:drawRect( -- 2027
		Rect(leftX, gunBoxY, leftW, gunBoxH), -- 2027
		Color( -- 2027
			32, -- 2027
			30, -- 2027
			32, -- 2027
			math.floor(14 * appear + 0.5) -- 2027
		), -- 2027
		0.85, -- 2027
		redFaint -- 2027
	) -- 2027
	ctx.texts:put( -- 2028
		"sm", -- 2028
		wMeta.name, -- 2028
		leftX + 12, -- 2028
		gunBoxY + gunBoxH - 20, -- 2028
		toColor(PALETTE.xuanInk), -- 2028
		0, -- 2028
		0.5, -- 2028
		"Left", -- 2028
		1.2, -- 2028
		0.96 * appear, -- 2028
		0 -- 2028
	) -- 2028
	ctx.texts:put( -- 2029
		"xs", -- 2029
		(((("装填 " .. tostring(rg.reloadTicksNow)) .. " 拍  ·  体力 ") .. tostring(rg.hp)) .. "/") .. tostring(rg.maxHp), -- 2029
		leftX + 12, -- 2029
		gunBoxY + gunBoxH - 44, -- 2029
		toColor(PALETTE.xuanInkSub), -- 2029
		0, -- 2029
		0.5, -- 2029
		"Left", -- 2029
		0.4, -- 2029
		0.88 * appear, -- 2029
		0 -- 2029
	) -- 2029
	ctx.texts:put( -- 2030
		"xs", -- 2030
		wMeta.desc, -- 2030
		leftX + 12, -- 2030
		gunBoxY + 26, -- 2030
		toColor(PALETTE.xuanInkSub), -- 2030
		0, -- 2030
		0.5, -- 2030
		"Left", -- 2030
		0.2, -- 2030
		0.82 * appear, -- 2030
		0 -- 2030
	) -- 2030
	local gridCx = leftX + leftW - 44 -- 2033
	local gridCy = gunBoxY + gunBoxH * 0.5 -- 2034
	local gStep = 22 -- 2035
	local gi = 0 -- 2036
	do -- 2036
		gi = 0 -- 2037
		while gi < #RELOAD_GRID do -- 2037
			local node = RELOAD_GRID[gi + 1] -- 2038
			local gx = gridCx + (node.col - 1) * gStep -- 2039
			local gy = gridCy + (node.row - 1) * gStep -- 2040
			local isEnhanced = wMeta.effect == "light" and node.kind == "lamp" or wMeta.effect == "echo" and node.kind == "bell" -- 2041
			if node.kind == "lamp" or node.kind == "bell" then -- 2041
				drawReloadPatternGlyph( -- 2044
					uiInkDraw, -- 2045
					gx, -- 2046
					gy, -- 2047
					isEnhanced and 8 or 6.2, -- 2048
					node.kind == "lamp" and "light" or "echo", -- 2049
					isEnhanced and PALETTE.rouge or PALETTE.xuanInkSub, -- 2050
					(isEnhanced and 0.96 or 0.55) * appear -- 2051
				) -- 2051
			else -- 2051
				uiInkDraw:drawDot( -- 2054
					Vec2(gx, gy), -- 2054
					(node.kind == "start" or node.kind == "target") and 3 or 2, -- 2054
					toColor(PALETTE.xuanInkSub, 150 * appear) -- 2054
				) -- 2054
			end -- 2054
			gi = gi + 1 -- 2037
		end -- 2037
	end -- 2037
	local invTitleY = gunBoxY - 22 -- 2059
	ctx.texts:put( -- 2060
		"xs", -- 2060
		"随身战备清点", -- 2060
		leftX, -- 2060
		invTitleY, -- 2060
		toColor(PALETTE.rouge), -- 2060
		0, -- 2060
		0.5, -- 2060
		"Left", -- 2060
		1.2, -- 2060
		0.88 * appear, -- 2060
		0 -- 2060
	) -- 2060
	local drawnInv = 0 -- 2061
	local ii = 0 -- 2062
	do -- 2062
		ii = 0 -- 2063
		while ii < #PICKUP_ORDER do -- 2063
			do -- 2063
				local k = PICKUP_ORDER[ii + 1] -- 2064
				local cnt = rg.supplies[k] or 0 -- 2065
				if cnt <= 0 then -- 2065
					goto __continue272 -- 2067
				end -- 2067
				local col = drawnInv % 2 -- 2069
				local row = math.floor(drawnInv / 2) -- 2070
				if row >= 3 then -- 2070
					break -- 2072
				end -- 2072
				local ix = leftX + col * (leftW * 0.5) -- 2074
				local iy = invTitleY - 26 - row * 28 -- 2075
				local pm = pickupMetaOf(k) -- 2076
				drawPickupGlyph( -- 2077
					uiInkDraw, -- 2077
					ix + 10, -- 2077
					iy, -- 2077
					7.2, -- 2077
					k, -- 2077
					0.92 * appear, -- 2077
					PALETTE.xuanInk -- 2077
				) -- 2077
				ctx.texts:put( -- 2078
					"xs", -- 2078
					(pm.name .. " ×") .. tostring(cnt), -- 2078
					ix + 24, -- 2078
					iy, -- 2078
					toColor(PALETTE.xuanInk), -- 2078
					0, -- 2078
					0.5, -- 2078
					"Left", -- 2078
					0.4, -- 2078
					0.9 * appear, -- 2078
					0 -- 2078
				) -- 2078
				drawnInv = drawnInv + 1 -- 2079
			end -- 2079
			::__continue272:: -- 2079
			ii = ii + 1 -- 2063
		end -- 2063
	end -- 2063
	if drawnInv == 0 then -- 2063
		ctx.texts:put( -- 2082
			"xs", -- 2082
			"行囊尚空，沿途可拾筹材与战备。", -- 2082
			leftX, -- 2082
			invTitleY - 28, -- 2082
			toColor(PALETTE.xuanInkSub), -- 2082
			0, -- 2082
			0.5, -- 2082
			"Left", -- 2082
			0.6, -- 2082
			0.78 * appear, -- 2082
			0 -- 2082
		) -- 2082
	end -- 2082
	local rightX = foldX + 20 -- 2086
	local rightW = inX + inW - rightX - 18 -- 2087
	ctx.texts:put( -- 2088
		"sm", -- 2088
		"已习本领谱", -- 2088
		rightX, -- 2088
		secTopY, -- 2088
		toColor(PALETTE.rouge), -- 2088
		0, -- 2088
		0.5, -- 2088
		"Left", -- 2088
		1.6, -- 2088
		0.92 * appear, -- 2088
		0 -- 2088
	) -- 2088
	local learned = {} -- 2090
	for k in pairs(rg.ranks) do -- 2091
		if (rg.ranks[k] or 0) > 0 then -- 2091
			learned[#learned + 1] = k -- 2093
		end -- 2093
	end -- 2093
	if #learned == 0 then -- 2093
		ctx.texts:put( -- 2097
			"sm", -- 2097
			"尚未择筹 · 途中整备可习军筹", -- 2097
			rightX, -- 2097
			secTopY - 56, -- 2097
			toColor(PALETTE.xuanInkSub), -- 2097
			0, -- 2097
			0.5, -- 2097
			"Left", -- 2097
			0.8, -- 2097
			0.82 * appear, -- 2097
			0 -- 2097
		) -- 2097
	else -- 2097
		local li = 0 -- 2099
		do -- 2099
			li = 0 -- 2100
			while li < #learned and li < 5 do -- 2100
				local tid = learned[li + 1] -- 2101
				local rank = rg.ranks[tid] or 1 -- 2102
				local meta = resolveTalentVisual(tid, rg) -- 2103
				local rowY = secTopY - 46 - li * 56 -- 2104
				uiInkDraw:drawRect( -- 2105
					Rect(rightX, rowY - 22, rightW, 46), -- 2105
					Color( -- 2105
						32, -- 2105
						30, -- 2105
						32, -- 2105
						math.floor(12 * appear + 0.5) -- 2105
					), -- 2105
					0.75, -- 2105
					redFaint -- 2105
				) -- 2105
				drawTalentGlyph( -- 2106
					uiInkDraw, -- 2106
					rightX + 24, -- 2106
					rowY + 1, -- 2106
					13, -- 2106
					tid, -- 2106
					PALETTE.xuanInk, -- 2106
					0.92 * appear, -- 2106
					PALETTE.rouge -- 2106
				) -- 2106
				ctx.texts:put( -- 2107
					"sm", -- 2107
					((meta.title .. " · ") .. rankChinese(rank)) .. "阶", -- 2107
					rightX + 48, -- 2107
					rowY + 10, -- 2107
					toColor(PALETTE.xuanInk), -- 2107
					0, -- 2107
					0.5, -- 2107
					"Left", -- 2107
					1, -- 2107
					0.96 * appear, -- 2107
					0 -- 2107
				) -- 2107
				ctx.texts:put( -- 2108
					"xs", -- 2108
					meta:ledgerLine(rg, rank), -- 2108
					rightX + 48, -- 2108
					rowY - 10, -- 2108
					toColor(PALETTE.xuanInkSub), -- 2108
					0, -- 2108
					0.5, -- 2108
					"Left", -- 2108
					0.4, -- 2108
					0.88 * appear, -- 2108
					0 -- 2108
				) -- 2108
				li = li + 1 -- 2100
			end -- 2100
		end -- 2100
	end -- 2100
	local march = deriveMarchTitle(rg) -- 2113
	local footY = inY + 46 -- 2114
	uiInkDraw:drawSegment( -- 2115
		Vec2(rightX, footY + 36), -- 2115
		Vec2(rightX + rightW, footY + 36), -- 2115
		0.7, -- 2115
		redFaint -- 2115
	) -- 2115
	ctx.texts:put( -- 2116
		"xs", -- 2116
		"此行雅号", -- 2116
		rightX, -- 2116
		footY + 20, -- 2116
		toColor(PALETTE.xuanInkSub), -- 2116
		0, -- 2116
		0.5, -- 2116
		"Left", -- 2116
		1.4, -- 2116
		0.82 * appear, -- 2116
		0 -- 2116
	) -- 2116
	ctx.texts:put( -- 2117
		"md", -- 2117
		("「" .. march.title) .. "」", -- 2117
		rightX - 4, -- 2117
		footY - 2, -- 2117
		toColor(PALETTE.xuanInk), -- 2117
		0, -- 2117
		0.5, -- 2117
		"Left", -- 2117
		2.2, -- 2117
		0.96 * appear, -- 2117
		0 -- 2117
	) -- 2117
	ctx.texts:put( -- 2118
		"xs", -- 2118
		march.subtitle, -- 2118
		rightX + 4, -- 2118
		footY - 24, -- 2118
		toColor(PALETTE.xuanInkSub), -- 2118
		0, -- 2118
		0.5, -- 2118
		"Left", -- 2118
		0.8, -- 2118
		0.86 * appear, -- 2118
		0 -- 2118
	) -- 2118
	drawLoneSeal( -- 2119
		uiInkDraw, -- 2120
		uiArt, -- 2121
		ctx.texts, -- 2122
		"rg_ledger_seal", -- 2123
		rightX + rightW - 22, -- 2124
		footY + 2, -- 2125
		24, -- 2126
		46, -- 2127
		march.sealTop, -- 2128
		march.sealBot, -- 2129
		PALETTE.sealRed, -- 2130
		PALETTE.sealText, -- 2131
		0.94 * appear, -- 2132
		5 -- 2133
	) -- 2133
end -- 1932
return ____exports -- 1932