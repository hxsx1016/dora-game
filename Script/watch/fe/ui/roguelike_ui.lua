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
		local movingOrActing = math.abs(ctx.input.moveX) > 0.15 or math.abs(ctx.input.moveY) > 0.15 or ctx.input.jump.pressed or ctx.input.fire.pressed and self.hoverSlot < 0 or modalBlocking -- 670
		if self.drawerState == "expanded" then -- 670
			self.expandAnimT = math.min(1, self.expandAnimT + udt / 0.22) -- 676
			self.staggerTime = self.staggerTime + udt -- 677
			if movingOrActing then -- 677
				self.drawerState = "compact" -- 679
				ctx.p.talentModalActive = false -- 681
				self.idleSinceMove = 0 -- 682
			end -- 682
		elseif self.drawerState == "compact" then -- 682
			if movingOrActing or ctx.input.fire.held or self.ledgerOpen or self.deathRecapT > 0.05 then -- 682
				self.idleSinceMove = 0 -- 686
			elseif not self.manualCompact then -- 686
				self.idleSinceMove = self.idleSinceMove + udt -- 688
				if self.idleSinceMove >= AUTO_REEXPAND_IDLE_SEC then -- 688
					self.drawerState = "expanded" -- 690
					ctx.p.talentModalActive = true -- 691
					self.expandAnimT = 0 -- 692
					self.staggerTime = 0 -- 693
					self.idleSinceMove = 0 -- 694
				end -- 694
			end -- 694
		end -- 694
	end -- 694
	while #self.cardLiftT < #rg.offers do -- 694
		local ____self_cardLiftT_4 = self.cardLiftT -- 694
		____self_cardLiftT_4[#____self_cardLiftT_4 + 1] = 0 -- 702
	end -- 702
	local li = 0 -- 704
	do -- 704
		li = 0 -- 705
		while li < #rg.offers do -- 705
			local isHot = ctx.input.inputMode == "gamepad" and li == self.focusedSlot or ctx.input.inputMode ~= "gamepad" and li == self.hoverSlot -- 706
			local target = isHot and 1 or 0 -- 708
			local ____self_cardLiftT_5, ____temp_6 = self.cardLiftT, li + 1 -- 708
			____self_cardLiftT_5[____temp_6] = ____self_cardLiftT_5[____temp_6] + (target - self.cardLiftT[li + 1]) * math.min(1, udt * 14) -- 709
			li = li + 1 -- 705
		end -- 705
	end -- 705
	local wantSlowFocus = not modalBlocking and self.deathRecapT <= 0.05 and (self.ledgerOpen or self.drawerState == "expanded" and hasOffers) -- 713
	local targetScale = wantSlowFocus and EXPANDED_FOCUS_SCALE or 1 -- 716
	local speed = wantSlowFocus and 5.2 or 6 -- 717
	if self.focusScale < targetScale then -- 717
		self.focusScale = math.min(targetScale, self.focusScale + udt * speed) -- 719
	elseif self.focusScale > targetScale then -- 719
		self.focusScale = math.max(targetScale, self.focusScale - udt * speed) -- 721
	end -- 721
	if self.contract ~= nil then -- 721
		self.contract:setFocusTimeScale(self.focusScale) -- 724
	end -- 724
	if self.ledgerOpen then -- 724
		self.ledgerAnimT = math.min(1, self.ledgerAnimT + udt / 0.2) -- 728
	end -- 728
	self.lastOffers = __TS__ArraySlice(rg.offers) -- 732
	self.lastRanks = {} -- 733
	for k in pairs(rg.ranks) do -- 734
		self.lastRanks[k] = rg.ranks[k] -- 735
	end -- 735
	if hasOffers then -- 735
		self.lastCardBoxes = self:getTalentCardRects( -- 738
			ctx.uiW, -- 738
			ctx.uiH, -- 738
			#rg.offers, -- 738
			touchMode, -- 738
			safe.top -- 738
		) -- 738
	else -- 738
		self.lastCardBoxes = {} -- 740
	end -- 740
end -- 515
function RoguelikeUiPlugin.prototype.processLedgerAndCardInputs(self, ctx, rg, modalBlocking) -- 744
	local touchMode = ctx.input:isTouchMode() -- 749
	local useUiPtr = ctx.input.uiInside or ctx.input.uiPressed or ctx.input.uiHeld -- 750
	local ptrX = (useUiPtr and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 751
	local ptrY = (useUiPtr and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 752
	local ____useUiPtr_7 -- 753
	if useUiPtr then -- 753
		____useUiPtr_7 = ctx.input.uiInside -- 753
	else -- 753
		____useUiPtr_7 = ctx.input.inside -- 753
	end -- 753
	local inside = ____useUiPtr_7 -- 753
	local ptr = Vec2(ptrX, ptrY) -- 754
	local leftClick = ctx.input.uiPressed or not touchMode and ctx.input.inputMode == "kbm" and ctx.input.fire.pressed -- 756
	local vPressed = ctx.input.ledgerTogglePressed -- 757
	local escPressed = ctx.input.pause.pressed -- 758
	local backPressed = ctx.input.craftCancel or ctx.input.navBack or not touchMode and ctx.input.uiRightPressed -- 759
	if ctx.input.touchZoneTap == "ledger:toggle" and rg.active and not modalBlocking then -- 759
		ctx.input.touchZoneTap = "" -- 763
		self:toggleLedgerWithSound(ctx) -- 764
		return -- 765
	end -- 765
	if ctx.input.talentToggle and #rg.offers > 0 and not modalBlocking then -- 765
		ctx.input.talentToggle = false -- 770
		local nextCompact = self.drawerState == "expanded" -- 771
		self:setCompact(nextCompact) -- 772
		ctx.p.talentModalActive = not nextCompact -- 773
		ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045) -- 774
		return -- 775
	end -- 775
	if ctx.input.touchZoneTap == "talent:toggle" and #rg.offers > 0 and not modalBlocking then -- 775
		ctx.input.touchZoneTap = "" -- 780
		local nextCompact = self.drawerState == "expanded" -- 781
		self:setCompact(nextCompact) -- 782
		ctx.p.talentModalActive = not nextCompact -- 783
		ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045) -- 784
		return -- 785
	end -- 785
	if vPressed and rg.active and not modalBlocking then -- 785
		self:toggleLedgerWithSound(ctx) -- 790
		return -- 791
	end -- 791
	if self.ledgerOpen then -- 791
		if modalBlocking or escPressed or backPressed then -- 791
			self.ledgerOpen = false -- 796
			ctx.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 797
			return -- 798
		end -- 798
		if leftClick and inside then -- 798
			if self.ledgerCloseBox:containsPoint(ptr) or not self.ledgerPanelBox:containsPoint(ptr) then -- 798
				self.ledgerOpen = false -- 802
				ctx.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 803
			end -- 803
		end -- 803
		return -- 806
	end -- 806
	if rg.active and not modalBlocking and leftClick and inside and self.ledgerButtonBox.width > 0 and self.ledgerButtonBox:containsPoint(ptr) then -- 806
		self:toggleLedgerWithSound(ctx) -- 812
		return -- 813
	end -- 813
	if #rg.offers > 0 and not modalBlocking and leftClick and inside and self.expandToggleBox.width > 0 and self.expandToggleBox:containsPoint(ptr) then -- 813
		local nextCompact = self.drawerState == "expanded" -- 819
		self:setCompact(nextCompact) -- 820
		ctx.p.talentModalActive = not nextCompact -- 821
		ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045) -- 822
		return -- 823
	end -- 823
	if #rg.offers > 0 and not modalBlocking and self.sealAnim == nil then -- 823
		if ctx.input.inputMode == "gamepad" then -- 823
			local hudSel = self.getHudSelected ~= nil and self.getHudSelected() or self.focusedSlot -- 829
			local clamped = clamp(hudSel, 0, #rg.offers - 1) -- 830
			if clamped ~= self.focusedSlot then -- 830
				self.focusedSlot = clamped -- 832
				ctx.audio:playUi("ui:talent_hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045) -- 833
			end -- 833
			self.hoverSlot = -1 -- 835
		elseif not touchMode and inside then -- 835
			local boxes = self:getTalentCardRects( -- 837
				ctx.uiW, -- 837
				ctx.uiH, -- 837
				#rg.offers, -- 837
				false, -- 837
				(ctx.safeUi or ZERO_SAFE_INSETS).top -- 837
			) -- 837
			local hit = -1 -- 838
			local i = 0 -- 839
			do -- 839
				i = 0 -- 840
				while i < #boxes do -- 840
					if boxes[i + 1]:containsPoint(ptr) then -- 840
						hit = i -- 842
						break -- 843
					end -- 843
					i = i + 1 -- 840
				end -- 840
			end -- 840
			if hit ~= self.hoverSlot then -- 840
				self.hoverSlot = hit -- 847
				if hit >= 0 then -- 847
					self.focusedSlot = hit -- 849
					if self.setHudSelected ~= nil then -- 849
						self.setHudSelected(hit) -- 851
					end -- 851
					ctx.audio:playUi("ui:talent_hover", "assets/audio/ui/menu_hover.ogg", 0.44, 0.045) -- 853
				end -- 853
			end -- 853
		else -- 853
			self.hoverSlot = -1 -- 857
		end -- 857
	else -- 857
		self.hoverSlot = -1 -- 860
	end -- 860
end -- 744
function RoguelikeUiPlugin.prototype.toggleLedgerWithSound(self, ctx) -- 864
	if self.ledgerOpen then -- 864
		self.ledgerOpen = false -- 866
		ctx.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 867
	else -- 867
		self.ledgerOpen = true -- 869
		self.ledgerAnimT = 0 -- 870
		ctx.audio:playUi("ui:ledger_open", "assets/audio/ui/pause_open.ogg", 0.56, 0.08) -- 871
	end -- 871
end -- 864
function RoguelikeUiPlugin.prototype.drawActorsOverlay(self, fgDraw, fgGlow, _worldArt, ctx) -- 877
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
				local x0 = cam:sx(b.x0) -- 907
				local x1 = cam:sx(b.x1) -- 908
				local y0 = cam:sy(b.y0, depth) -- 909
				local y1 = cam:sy(b.y1, depth) -- 910
				local bw = x1 - x0 -- 911
				local bh = y1 - y0 -- 912
				if bw <= 2 or bh <= 2 then -- 912
					goto __continue147 -- 914
				end -- 914
				if ps.wedge == true then -- 914
					local ww = math.max( -- 918
						6, -- 918
						cam:len(6.5) -- 918
					) -- 918
					local wh = math.max( -- 919
						7, -- 919
						cam:len(8) -- 919
					) -- 919
					fgDraw:drawPolygon( -- 920
						{ -- 920
							Vec2(x0 - ww * 0.7, y0), -- 921
							Vec2(x0 + ww * 0.45, y0), -- 922
							Vec2(x0 + ww * 0.2, y0 + wh), -- 923
							Vec2(x0 - ww * 0.25, y0 + wh * 0.55) -- 924
						}, -- 924
						toColor(PALETTE.emerald, 220), -- 925
						1.1, -- 925
						toColor(PALETTE.moonPale, 220) -- 925
					) -- 925
					fgDraw:drawPolygon( -- 926
						{ -- 926
							Vec2(x1 + ww * 0.7, y0), -- 927
							Vec2(x1 - ww * 0.45, y0), -- 928
							Vec2(x1 - ww * 0.2, y0 + wh), -- 929
							Vec2(x1 + ww * 0.25, y0 + wh * 0.55) -- 930
						}, -- 930
						toColor(PALETTE.emerald, 220), -- 931
						1.1, -- 931
						toColor(PALETTE.moonPale, 220) -- 931
					) -- 931
					fgDraw:drawSegment( -- 932
						Vec2(x0 + 2, y1 - 1), -- 932
						Vec2(x1 - 2, y1 - 1), -- 932
						1.6, -- 932
						toColor(PALETTE.emerald, 210) -- 932
					) -- 932
				end -- 932
				if ps.hp == 1 and not ps.broken then -- 932
					local mx = (x0 + x1) * 0.5 -- 936
					fgDraw:drawSegment( -- 937
						Vec2(mx - bw * 0.14, y1 - bh * 0.08), -- 937
						Vec2(mx + bw * 0.06, y0 + bh * 0.52), -- 937
						1.4, -- 937
						Color(14, 12, 16, 220) -- 937
					) -- 937
					fgDraw:drawSegment( -- 938
						Vec2(mx + bw * 0.06, y0 + bh * 0.52), -- 938
						Vec2(mx - bw * 0.08, y0 + bh * 0.14), -- 938
						1.3, -- 938
						Color(14, 12, 16, 220) -- 938
					) -- 938
					fgDraw:drawSegment( -- 939
						Vec2(mx + bw * 0.06, y0 + bh * 0.52), -- 939
						Vec2(mx + bw * 0.22, y0 + bh * 0.34), -- 939
						1, -- 939
						Color(214, 186, 146, 150) -- 939
					) -- 939
				end -- 939
			end -- 939
			::__continue147:: -- 939
			bi = bi + 1 -- 897
		end -- 897
	end -- 897
	if p.childMode or not p.player.alive then -- 897
		return -- 944
	end -- 944
	local pl = p.player -- 947
	local px = cam:sx(pl.x) -- 948
	local pyCenter = cam:sy(pl.y + pl.h * 0.56, pl.depth) -- 949
	local headY = cam:sy(pl.y + pl.h + 10, pl.depth) -- 950
	local facing = pl.facing >= 0 and 1 or -1 -- 951
	local guardRank = rg.ranks.guard or 0 -- 954
	if rg.activeInvulnTicks > 0 and guardRank > 0 then -- 954
		self.lastGuardArcActive = true -- 956
		local frac = clamp( -- 957
			rg.activeInvulnTicks / math.max(1, rg.invulnTicksNow), -- 957
			0, -- 957
			1 -- 957
		) -- 957
		local arcR = math.max( -- 958
			18, -- 958
			cam:len(20) -- 958
		) -- 958
		local halfSpan = (0.35 + 0.85 * frac) * math.pi * 0.55 -- 959
		local baseAngle = facing > 0 and 0 or math.pi -- 960
		drawBrushArc( -- 961
			fgDraw, -- 962
			px + facing * cam:len(4), -- 963
			pyCenter, -- 964
			arcR, -- 965
			arcR * 1.18, -- 966
			baseAngle - halfSpan, -- 967
			baseAngle + halfSpan, -- 968
			2.4, -- 969
			toColor( -- 970
				PALETTE.emerald, -- 970
				math.floor(140 + 95 * frac + 0.5) -- 970
			), -- 970
			14 -- 971
		) -- 971
		drawBrushArc( -- 973
			fgGlow, -- 974
			px + facing * cam:len(4), -- 975
			pyCenter, -- 976
			arcR * 1.12, -- 977
			arcR * 1.28, -- 978
			baseAngle - halfSpan * 0.82, -- 979
			baseAngle + halfSpan * 0.82, -- 980
			1.3, -- 981
			toColor( -- 982
				PALETTE.moonPale, -- 982
				math.floor(90 * frac + 0.5) -- 982
			), -- 982
			12 -- 983
		) -- 983
	end -- 983
	if rg.activeReloadTicks > 0 and not ctx.view.reloadSession.active then -- 983
		self.lastReloadArcActive = true -- 989
		local totalRel = math.max(1, rg.reloadTicksNow) -- 990
		local prog = clamp(1 - rg.activeReloadTicks / totalRel, 0, 1) -- 991
		local rx = px + facing * cam:len(14) -- 992
		local ry = headY + cam:len(4) -- 993
		local rr = math.max( -- 994
			9, -- 994
			cam:len(10) -- 994
		) -- 994
		local hasReloadRank = (rg.ranks.focus or 0) > 0 -- 995
		local arcCol = hasReloadRank and PALETTE.amberCore or PALETTE.silkLine -- 996
		drawBrushArc( -- 997
			fgDraw, -- 997
			rx, -- 997
			ry, -- 997
			rr, -- 997
			rr, -- 997
			math.pi * 0.15, -- 997
			math.pi * 0.85, -- 997
			1.4, -- 997
			toColor(PALETTE.inkWash, 160), -- 997
			10 -- 997
		) -- 997
		local endA = math.pi * 0.85 - math.pi * 0.7 * prog -- 998
		drawBrushArc( -- 999
			fgDraw, -- 999
			rx, -- 999
			ry, -- 999
			rr, -- 999
			rr, -- 999
			endA, -- 999
			math.pi * 0.85, -- 999
			2.1, -- 999
			toColor(arcCol, 230), -- 999
			10 -- 999
		) -- 999
		if hasReloadRank then -- 999
			local sparkX = rx + math.cos(endA) * rr -- 1001
			local sparkY = ry + math.sin(endA) * rr -- 1002
			fgGlow:drawDot( -- 1003
				Vec2(sparkX, sparkY), -- 1003
				2.8, -- 1003
				toColor(PALETTE.amberCore, 240) -- 1003
			) -- 1003
			fillRadialGlow( -- 1004
				fgGlow, -- 1004
				sparkX, -- 1004
				sparkY, -- 1004
				9, -- 1004
				9, -- 1004
				toColor(PALETTE.amber, 70), -- 1004
				Color(214, 186, 146, 0), -- 1004
				10 -- 1004
			) -- 1004
		end -- 1004
	end -- 1004
	if rg.activeCraftTicks > 0 then -- 1004
		self.lastCraftRingActive = true -- 1010
		local totalCraft = math.max(1, rg.craftTicksNow) -- 1011
		local prog = clamp(rg.activeCraftTicks / totalCraft, 0, 1) -- 1012
		local cx = px + facing * cam:len(12) -- 1013
		local cy = headY + cam:len(8) -- 1014
		local cr = math.max( -- 1015
			11, -- 1015
			cam:len(12) -- 1015
		) -- 1015
		drawBrushArc( -- 1016
			fgDraw, -- 1016
			cx, -- 1016
			cy, -- 1016
			cr, -- 1016
			cr, -- 1016
			0, -- 1016
			TWO_PI, -- 1016
			1.5, -- 1016
			Color(14, 17, 25, 160), -- 1016
			16 -- 1016
		) -- 1016
		drawBrushArc( -- 1017
			fgDraw, -- 1017
			cx, -- 1017
			cy, -- 1017
			cr, -- 1017
			cr, -- 1017
			math.pi * 0.5, -- 1017
			math.pi * 0.5 - TWO_PI * prog, -- 1017
			2.4, -- 1017
			toColor(PALETTE.amberCore, 240), -- 1017
			16 -- 1017
		) -- 1017
		local k = 0 -- 1018
		do -- 1018
			k = 0 -- 1019
			while k < 4 do -- 1019
				local ph = (self.animTime * 4.6 + k * 0.25) % 1 -- 1020
				local ang = k * 1.57 + ph * 1.4 -- 1021
				local sx = cx + math.cos(ang) * (cr + ph * 10) -- 1022
				local sy = cy + math.sin(ang) * (cr + ph * 8) - ph * 6 -- 1023
				fgDraw:drawSegment( -- 1024
					Vec2(sx - 2, sy), -- 1024
					Vec2(sx + 2, sy + 1.5), -- 1024
					1.3, -- 1024
					toColor( -- 1024
						PALETTE.amber, -- 1024
						math.floor(215 * (1 - ph) + 0.5) -- 1024
					) -- 1024
				) -- 1024
				k = k + 1 -- 1019
			end -- 1019
		end -- 1019
	end -- 1019
	if self.xiaomanRippleT > 0.01 and ctx.view.backCarry.active then -- 1019
		local p01 = 1 - self.xiaomanRippleT / 0.78 -- 1030
		local bx = px - facing * cam:len(8) -- 1031
		local by = cam:sy(pl.y + pl.h * 0.68, pl.depth) -- 1032
		local rr = cam:len(8) + easeOutCubic(p01) * cam:len(22) -- 1033
		local alpha = (1 - p01) * 0.85 -- 1034
		drawBrushArc( -- 1035
			fgGlow, -- 1035
			bx, -- 1035
			by, -- 1035
			rr, -- 1035
			rr, -- 1035
			0, -- 1035
			TWO_PI, -- 1035
			1.5, -- 1035
			toColor( -- 1035
				PALETTE.amberCore, -- 1035
				math.floor(180 * alpha + 0.5) -- 1035
			), -- 1035
			18 -- 1035
		) -- 1035
		fillRadialGlow( -- 1036
			fgGlow, -- 1036
			bx, -- 1036
			by, -- 1036
			rr * 0.8, -- 1036
			rr * 0.8, -- 1036
			toColor( -- 1036
				PALETTE.amber, -- 1036
				math.floor(48 * alpha + 0.5) -- 1036
			), -- 1036
			Color(214, 186, 146, 0), -- 1036
			12 -- 1036
		) -- 1036
	end -- 1036
end -- 877
function RoguelikeUiPlugin.prototype.drawFullSpeedUi(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1042
	local rg = ctx.view.roguelike -- 1049
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 1050
	local modalBlocking = ctx.p.escortFailed or ctx.view.reloadSession.active or ctx.view.craftBench.active -- 1051
	if rg.active and not modalBlocking and not self.ledgerOpen and self.deathRecapT <= 0.15 then -- 1051
		if rg.showRouteTrack and #rg.stages > 0 then -- 1051
			self:drawNorthwardTrack( -- 1056
				uiDraw, -- 1056
				uiInkDraw, -- 1056
				uiArt, -- 1056
				uiGlow, -- 1056
				ctx, -- 1056
				rg.stages, -- 1056
				safe -- 1056
			) -- 1056
		end -- 1056
		self:drawCrestAndSatchelHud( -- 1058
			uiDraw, -- 1058
			uiInkDraw, -- 1058
			uiArt, -- 1058
			uiGlow, -- 1058
			ctx, -- 1058
			rg, -- 1058
			safe -- 1058
		) -- 1058
	else -- 1058
		self.ledgerButtonBox = Rect(0, 0, 0, 0) -- 1060
	end -- 1060
	if not modalBlocking and not self.ledgerOpen and self.deathRecapT <= 0.15 then -- 1060
		if self.sealAnim ~= nil then -- 1060
			self:drawSealAndAbsorb( -- 1066
				uiDraw, -- 1066
				uiInkDraw, -- 1066
				uiArt, -- 1066
				uiGlow, -- 1066
				ctx, -- 1066
				rg, -- 1066
				self.sealAnim -- 1066
			) -- 1066
		elseif #rg.offers > 0 then -- 1066
			if self.drawerState == "expanded" then -- 1066
				self:drawExpandedTalentCards( -- 1069
					uiDraw, -- 1069
					uiInkDraw, -- 1069
					uiArt, -- 1069
					uiGlow, -- 1069
					ctx, -- 1069
					rg, -- 1069
					safe -- 1069
				) -- 1069
			elseif self.drawerState == "compact" then -- 1069
				self:drawCompactTalentTallies( -- 1071
					uiDraw, -- 1071
					uiInkDraw, -- 1071
					uiArt, -- 1071
					ctx, -- 1071
					rg, -- 1071
					safe -- 1071
				) -- 1071
			end -- 1071
		else -- 1071
			self.expandToggleBox = Rect(0, 0, 0, 0) -- 1074
		end -- 1074
	else -- 1074
		self.expandToggleBox = Rect(0, 0, 0, 0) -- 1077
	end -- 1077
	if self.segmentBannerT > 0.01 then -- 1077
		self:drawSegmentClearRibbon( -- 1082
			uiDraw, -- 1082
			uiInkDraw, -- 1082
			uiArt, -- 1082
			uiGlow, -- 1082
			ctx, -- 1082
			safe -- 1082
		) -- 1082
	end -- 1082
	if self.deathRecapT > 0.01 and self.deathRecapSnap ~= nil then -- 1082
		self:drawDeathRecapOverlay( -- 1087
			uiDraw, -- 1087
			uiInkDraw, -- 1087
			uiArt, -- 1087
			uiGlow, -- 1087
			ctx, -- 1087
			self.deathRecapSnap -- 1087
		) -- 1087
	end -- 1087
	if self.ledgerOpen and rg.active and not modalBlocking then -- 1087
		self:drawBuildLedger( -- 1092
			uiDraw, -- 1092
			uiInkDraw, -- 1092
			uiArt, -- 1092
			uiGlow, -- 1092
			ctx, -- 1092
			rg, -- 1092
			safe -- 1092
		) -- 1092
		return true -- 1093
	end -- 1093
	return self.drawerState == "expanded" and self.hoverSlot >= 0 -- 1096
end -- 1042
function RoguelikeUiPlugin.prototype.drawNorthwardTrack(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, stages, safe) -- 1101
	local cx = ctx.uiW * 0.5 -- 1110
	local y = ctx.uiH - (ctx.view.isRehearsal and 50 or 24) - safe.top -- 1111
	local spanW = math.min(360, ctx.uiW * 0.34) -- 1112
	local x0 = cx - spanW * 0.5 -- 1113
	local step = #stages > 1 and spanW / (#stages - 1) or 0 -- 1114
	drawSilkVeil( -- 1116
		uiDraw, -- 1116
		uiArt, -- 1116
		"rg_track_veil", -- 1116
		cx, -- 1116
		y, -- 1116
		spanW + 108, -- 1116
		28, -- 1116
		PALETTE.inkWash, -- 1116
		0.56, -- 1116
		-1 -- 1116
	) -- 1116
	uiInkDraw:drawSegment( -- 1117
		Vec2(x0, y + 3), -- 1117
		Vec2(x0 + spanW, y + 3), -- 1117
		0.9, -- 1117
		toColor(PALETTE.silkDim, 130) -- 1117
	) -- 1117
	local curIdx = 0 -- 1120
	local i = 0 -- 1121
	do -- 1121
		i = 0 -- 1122
		while i < #stages do -- 1122
			if stages[i + 1].current then -- 1122
				curIdx = i -- 1124
				break -- 1125
			end -- 1125
			i = i + 1 -- 1122
		end -- 1122
	end -- 1122
	if curIdx > 0 then -- 1122
		uiInkDraw:drawSegment( -- 1129
			Vec2(x0, y + 3), -- 1129
			Vec2(x0 + step * curIdx, y + 3), -- 1129
			1.4, -- 1129
			toColor(PALETTE.moonPale, 195) -- 1129
		) -- 1129
	end -- 1129
	do -- 1129
		i = 0 -- 1132
		while i < #stages do -- 1132
			local st = stages[i + 1] -- 1133
			local nx = x0 + step * i -- 1134
			local ny = y + 3 -- 1135
			if st.current then -- 1135
				local breathe = 0.82 + 0.18 * math.sin(self.animTime * 4.2) -- 1137
				fillRadialGlow( -- 1138
					uiGlow, -- 1138
					nx, -- 1138
					ny, -- 1138
					14, -- 1138
					14, -- 1138
					toColor(PALETTE.rouge, 46 * breathe), -- 1138
					Color(182, 58, 56, 0), -- 1138
					10 -- 1138
				) -- 1138
				drawBlossomDot( -- 1139
					uiInkDraw, -- 1139
					uiArt, -- 1139
					"rg_st_cur_" .. tostring(i), -- 1139
					nx, -- 1139
					ny, -- 1139
					13, -- 1139
					PALETTE.rouge, -- 1139
					0.96, -- 1139
					4 -- 1139
				) -- 1139
			elseif st.cleared then -- 1139
				drawDiamond( -- 1141
					uiInkDraw, -- 1141
					nx, -- 1141
					ny, -- 1141
					4.2, -- 1141
					4.2, -- 1141
					toColor(PALETTE.moonPale, 225), -- 1141
					0.8, -- 1141
					toColor(PALETTE.cyan, 180) -- 1141
				) -- 1141
			elseif st.isBench or st.isFinal then -- 1141
				fillRadialGlow( -- 1143
					uiGlow, -- 1143
					nx, -- 1143
					ny, -- 1143
					10, -- 1143
					10, -- 1143
					toColor(PALETTE.amber, 26), -- 1143
					Color(214, 186, 146, 0), -- 1143
					8 -- 1143
				) -- 1143
				drawDiamond( -- 1144
					uiInkDraw, -- 1144
					nx, -- 1144
					ny, -- 1144
					4, -- 1144
					4, -- 1144
					Color(20, 22, 30, 210), -- 1144
					1.1, -- 1144
					toColor(PALETTE.amberCore, 215) -- 1144
				) -- 1144
			else -- 1144
				drawDiamond( -- 1146
					uiInkDraw, -- 1146
					nx, -- 1146
					ny, -- 1146
					3.3, -- 1146
					3.3, -- 1146
					Color(16, 19, 27, 210), -- 1146
					0.9, -- 1146
					toColor(PALETTE.silkDim, 155) -- 1146
				) -- 1146
			end -- 1146
			local labelCol = st.current and PALETTE.textBright or ((st.isBench or st.isFinal) and PALETTE.amberCore or (st.cleared and PALETTE.textMid or PALETTE.textDim)) -- 1148
			ctx.texts:put( -- 1151
				"xs", -- 1152
				st.label, -- 1153
				nx, -- 1154
				ny - 14, -- 1155
				toColor(labelCol), -- 1156
				0.5, -- 1157
				0.5, -- 1158
				"Center", -- 1159
				0.4, -- 1160
				st.current and 0.96 or 0.72, -- 1161
				0.08 -- 1162
			) -- 1162
			i = i + 1 -- 1132
		end -- 1132
	end -- 1132
end -- 1101
function RoguelikeUiPlugin.prototype.drawCrestAndSatchelHud(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe) -- 1169
	local bx = 28 + safe.left -- 1178
	local hpBaseY = ctx.uiH - 72 - safe.top -- 1179
	local p = ctx.p -- 1180
	if self.hpBarPulseT > 0.01 then -- 1180
		local pA = clamp(self.hpBarPulseT / 0.7, 0, 1) -- 1184
		fillRadialGlow( -- 1185
			uiGlow, -- 1185
			bx + 130, -- 1185
			hpBaseY + 16, -- 1185
			140, -- 1185
			28, -- 1185
			toColor(PALETTE.moonPale, 44 * pA), -- 1185
			Color(232, 236, 234, 0), -- 1185
			12 -- 1185
		) -- 1185
	end -- 1185
	local ____p_isCampaign_13 = p.isCampaign -- 1189
	if ____p_isCampaign_13 then -- 1189
		local ____opt_8 = p.room.campaign -- 1189
		local ____temp_12 = (____opt_8 and ____opt_8.chapter) == "S" -- 1190
		if not ____temp_12 then -- 1190
			local ____opt_10 = p.room.campaign -- 1190
			____temp_12 = (____opt_10 and ____opt_10.chapter) == "C" -- 1190
		end -- 1190
		____p_isCampaign_13 = ____temp_12 -- 1189
	end -- 1189
	local fearVisible = ____p_isCampaign_13 and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming") -- 1189
	local row1Y = hpBaseY - (fearVisible and 52 or 24) -- 1192
	local learnedIds = {} -- 1195
	local baseOrder = { -- 1196
		"vitality", -- 1196
		"guard", -- 1196
		"stride", -- 1196
		"focus", -- 1196
		"push_force", -- 1196
		"echo_wide", -- 1196
		"lantern_pierce", -- 1196
		"salvage" -- 1196
	} -- 1196
	local i = 0 -- 1197
	do -- 1197
		i = 0 -- 1198
		while i < #baseOrder do -- 1198
			if (rg.ranks[baseOrder[i + 1]] or 0) > 0 then -- 1198
				learnedIds[#learnedIds + 1] = baseOrder[i + 1] -- 1200
			end -- 1200
			i = i + 1 -- 1198
		end -- 1198
	end -- 1198
	for k in pairs(rg.ranks) do -- 1203
		if (rg.ranks[k] or 0) > 0 and __TS__ArrayIndexOf(learnedIds, k) < 0 then -- 1203
			learnedIds[#learnedIds + 1] = k -- 1205
		end -- 1205
	end -- 1205
	local cursorX = bx -- 1210
	local badgeH = 26 -- 1211
	local rowCenterY = row1Y + 6 -- 1212
	do -- 1212
		i = 0 -- 1213
		while i < #learnedIds do -- 1213
			local tid = learnedIds[i + 1] -- 1214
			local rank = rg.ranks[tid] or 1 -- 1215
			local meta = resolveTalentVisual(tid, rg) -- 1216
			local badgeW = 62 -- 1217
			local pulse = self.crestPulseMap[tid] or 0 -- 1218
			local activeNow = tid == "guard" and rg.activeInvulnTicks > 0 or tid == "focus" and rg.activeReloadTicks > 0 or tid == "salvage" and rg.activeCraftTicks > 0 -- 1219
			local glowBoost = math.max( -- 1222
				pulse, -- 1222
				activeNow and 0.55 + 0.35 * math.sin(self.animTime * 8) or 0 -- 1222
			) -- 1222
			if glowBoost > 0.02 then -- 1222
				fillRadialGlow( -- 1225
					uiGlow, -- 1225
					cursorX + badgeW * 0.5, -- 1225
					rowCenterY, -- 1225
					badgeW * 0.72, -- 1225
					20, -- 1225
					toColor(meta.accentCore, 46 * glowBoost), -- 1225
					Color(meta.accent.r, meta.accent.g, meta.accent.b, 0), -- 1225
					10 -- 1225
				) -- 1225
			end -- 1225
			uiDraw:drawRoundedRect( -- 1227
				Rect(cursorX, rowCenterY - badgeH * 0.5, badgeW, badgeH), -- 1228
				4, -- 1229
				toColor(activeNow and PALETTE.inkWarm or PALETTE.inkWash, activeNow and 225 or 196), -- 1230
				(activeNow or pulse > 0.05) and 1.3 or 0.85, -- 1231
				toColor((activeNow or pulse > 0.05) and meta.accentCore or meta.accent, activeNow and 235 or 168) -- 1232
			) -- 1232
			drawTalentGlyph( -- 1234
				uiInkDraw, -- 1234
				cursorX + 15, -- 1234
				rowCenterY, -- 1234
				8.2, -- 1234
				tid, -- 1234
				meta.accent, -- 1234
				0.96, -- 1234
				meta.accentCore -- 1234
			) -- 1234
			ctx.texts:put( -- 1235
				"xs", -- 1236
				rankChinese(rank), -- 1237
				cursorX + 41, -- 1238
				rowCenterY, -- 1239
				toColor(meta.accentCore), -- 1240
				0.5, -- 1241
				0.5, -- 1242
				"Center", -- 1243
				0, -- 1244
				0.96, -- 1245
				0.08 -- 1246
			) -- 1246
			if tid == "guard" and rg.activeInvulnTicks > 0 then -- 1246
				local frac = clamp( -- 1250
					rg.activeInvulnTicks / math.max(1, rg.invulnTicksNow), -- 1250
					0, -- 1250
					1 -- 1250
				) -- 1250
				uiInkDraw:drawSegment( -- 1251
					Vec2(cursorX + 4, rowCenterY - badgeH * 0.5 + 2), -- 1252
					Vec2(cursorX + 4 + (badgeW - 8) * frac, rowCenterY - badgeH * 0.5 + 2), -- 1253
					2, -- 1254
					toColor(PALETTE.emerald, 240) -- 1255
				) -- 1255
			end -- 1255
			cursorX = cursorX + (badgeW + 6) -- 1258
			i = i + 1 -- 1213
		end -- 1213
	end -- 1213
	local ledgerTouch = ctx.input:isTouchMode() -- 1262
	local ledgerLabel = ctx.input.inputMode == "kbm" and "札记 V" or "札记" -- 1263
	local ledgerW = ctx.input.inputMode == "kbm" and 64 or (ledgerTouch and 76 or 48) -- 1264
	local ledgerH = ledgerTouch and math.max(badgeH, 36) or badgeH -- 1265
	local ledgerRect = Rect(cursorX, rowCenterY - ledgerH * 0.5, ledgerW, ledgerH) -- 1266
	self.ledgerButtonBox = ledgerRect -- 1267
	local ptrX = (ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 1268
	local ptrY = (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 1269
	local ledgerHover = not ctx.input:isTouchMode() and (ctx.input.uiInside or ctx.input.inside) and ledgerRect:containsPoint(Vec2(ptrX, ptrY)) -- 1270
	uiDraw:drawRoundedRect( -- 1271
		ledgerRect, -- 1272
		4, -- 1273
		toColor(ledgerHover and PALETTE.rougeSoft or PALETTE.inkWash, ledgerHover and 205 or 176), -- 1274
		0.9, -- 1275
		toColor(ledgerHover and PALETTE.amberCore or PALETTE.silkDim, ledgerHover and 225 or 155) -- 1276
	) -- 1276
	ctx.texts:put( -- 1278
		"xs", -- 1279
		ledgerLabel, -- 1280
		ledgerRect.x + ledgerRect.width * 0.5, -- 1281
		rowCenterY, -- 1282
		toColor(ledgerHover and PALETTE.textBright or PALETTE.amberCore), -- 1283
		0.5, -- 1284
		0.5, -- 1285
		"Center", -- 1286
		0.6, -- 1287
		0.92, -- 1288
		0.08 -- 1289
	) -- 1289
	local touchLandscape = ctx.input:shouldShowTouchControls() and ctx.uiW > ctx.uiH -- 1295
	local row2Y = touchLandscape and rowCenterY - 30 or 28 + safe.bottom -- 1296
	local wMeta = weaponMetaOf(rg.equippedWeapon) -- 1297
	local shownItems = {} -- 1298
	local shownKinds = {} -- 1299
	do -- 1299
		i = 0 -- 1300
		while i < #PICKUP_ORDER do -- 1300
			local k = PICKUP_ORDER[i + 1] -- 1301
			local cnt = rg.supplies[k] or 0 -- 1302
			if cnt > 0 then -- 1302
				shownItems[#shownItems + 1] = {kind = k, count = cnt} -- 1304
				shownKinds[#shownKinds + 1] = k -- 1305
			end -- 1305
			i = i + 1 -- 1300
		end -- 1300
	end -- 1300
	self.lastSuppliesShown = shownKinds -- 1308
	if touchLandscape and self.drawerState == "expanded" then -- 1308
		return -- 1310
	end -- 1310
	local woodCnt = rg.supplies.wood or 0 -- 1313
	local bellCnt = rg.supplies.bell or 0 -- 1314
	local craftReady = (rg.roomKey == "escort2" or rg.roomKey == "escort3") and (woodCnt >= 2 or woodCnt >= 1 and bellCnt >= 1) and rg.equippedWeapon == "standard_gun" -- 1315
	local sx = bx -- 1320
	local weaponW = 86 -- 1321
	local pillH = 24 -- 1322
	if not touchLandscape then -- 1322
		local stripW = weaponW + 6 + #shownItems * 59 + (craftReady and 68 or 0) + 28 -- 1324
		drawSilkVeil( -- 1325
			uiDraw, -- 1325
			uiArt, -- 1325
			"rg_satchel_veil", -- 1325
			bx + stripW * 0.45, -- 1325
			row2Y, -- 1325
			stripW + 32, -- 1325
			34, -- 1325
			PALETTE.inkWash, -- 1325
			0.56, -- 1325
			-1 -- 1325
		) -- 1325
	end -- 1325
	uiDraw:drawRoundedRect( -- 1327
		Rect(sx, row2Y - pillH * 0.5, weaponW, pillH), -- 1328
		4, -- 1329
		toColor(PALETTE.inkWash, 185), -- 1330
		0.85, -- 1331
		toColor(wMeta.accent, 160) -- 1332
	) -- 1332
	drawReloadPatternGlyph( -- 1334
		uiInkDraw, -- 1334
		sx + 14, -- 1334
		row2Y, -- 1334
		7.2, -- 1334
		wMeta.effect, -- 1334
		wMeta.accent, -- 1334
		0.94 -- 1334
	) -- 1334
	ctx.texts:put( -- 1335
		"xs", -- 1335
		wMeta.shortName, -- 1335
		sx + 26, -- 1335
		row2Y, -- 1335
		toColor(wMeta.accent), -- 1335
		0, -- 1335
		0.5, -- 1335
		"Left", -- 1335
		0.5, -- 1335
		0.94, -- 1335
		0.08 -- 1335
	) -- 1335
	sx = sx + (weaponW + 6) -- 1336
	do -- 1336
		i = 0 -- 1338
		while i < #shownItems do -- 1338
			local it = shownItems[i + 1] -- 1339
			local pm = pickupMetaOf(it.kind) -- 1340
			local bounce = self.pickupBounceMap[it.kind] or 0 -- 1341
			local shake = self.pickupShakeMap[it.kind] or 0 -- 1342
			local shakeX = shake > 0 and math.sin(self.animTime * 56) * 3.2 * (shake / 0.42) or 0 -- 1343
			local liftY = bounce > 0 and math.sin(bounce / 0.52 * math.pi) * 5 or 0 -- 1344
			local itemW = 54 -- 1345
			local rx = sx + shakeX -- 1346
			local ry = row2Y + liftY -- 1347
			local isHot = bounce > 0.02 or craftReady and (it.kind == "wood" or it.kind == "bell") -- 1348
			local bdCol = shake > 0.02 and PALETTE.rouge or (isHot and PALETTE.amberCore or pm.accent) -- 1349
			if isHot then -- 1349
				local ga = bounce > 0.02 and 48 * (bounce / 0.52) or 24 + 12 * math.sin(self.animTime * 4.5) -- 1352
				fillRadialGlow( -- 1353
					uiGlow, -- 1353
					rx + itemW * 0.5, -- 1353
					ry, -- 1353
					34, -- 1353
					16, -- 1353
					toColor(PALETTE.amberCore, ga), -- 1353
					Color(214, 186, 146, 0), -- 1353
					10 -- 1353
				) -- 1353
			end -- 1353
			uiDraw:drawRoundedRect( -- 1355
				Rect(rx, ry - pillH * 0.5, itemW, pillH), -- 1356
				4, -- 1357
				toColor(shake > 0.02 and PALETTE.inkWarm or PALETTE.inkWash, 192), -- 1358
				(isHot or shake > 0.02) and 1.2 or 0.8, -- 1359
				toColor(bdCol, (isHot or shake > 0.02) and 225 or 148) -- 1360
			) -- 1360
			drawPickupGlyph( -- 1362
				uiInkDraw, -- 1362
				rx + 14, -- 1362
				ry, -- 1362
				7.2, -- 1362
				it.kind, -- 1362
				0.96 -- 1362
			) -- 1362
			ctx.texts:put( -- 1363
				"xs", -- 1364
				"×" .. tostring(it.count), -- 1365
				rx + 37, -- 1366
				ry, -- 1367
				toColor(pm.accentCore), -- 1368
				0.5, -- 1369
				0.5, -- 1370
				"Center", -- 1371
				0, -- 1372
				0.96, -- 1373
				0.08 -- 1374
			) -- 1374
			local popIdx = 0 -- 1377
			do -- 1377
				popIdx = 0 -- 1378
				while popIdx < #self.pickupPops do -- 1378
					local pop = self.pickupPops[popIdx + 1] -- 1379
					if pop.kind == it.kind then -- 1379
						local prog = 1 - pop.timer / pop.maxTimer -- 1381
						ctx.texts:put( -- 1382
							"xs", -- 1383
							"+1", -- 1384
							rx + itemW * 0.5, -- 1385
							ry + 16 + prog * 14, -- 1386
							toColor(PALETTE.amberCore), -- 1387
							0.5, -- 1388
							0.5, -- 1389
							"Center", -- 1390
							0, -- 1391
							1 - prog, -- 1392
							0.08 -- 1393
						) -- 1393
						break -- 1395
					end -- 1395
					popIdx = popIdx + 1 -- 1378
				end -- 1378
			end -- 1378
			sx = sx + (itemW + 5) -- 1398
			i = i + 1 -- 1338
		end -- 1338
	end -- 1338
	if craftReady then -- 1338
		local breathe = 0.72 + 0.28 * math.sin(self.animTime * 4.2) -- 1402
		uiDraw:drawRoundedRect( -- 1403
			Rect(sx, row2Y - pillH * 0.5, 62, pillH), -- 1403
			4, -- 1403
			toColor(PALETTE.inkWarm, 185), -- 1403
			0.95, -- 1403
			toColor(PALETTE.amberCore, 210 * breathe) -- 1403
		) -- 1403
		ctx.texts:put( -- 1404
			"xs", -- 1404
			"足改制", -- 1404
			sx + 31, -- 1404
			row2Y, -- 1404
			toColor(PALETTE.amberCore), -- 1404
			0.5, -- 1404
			0.5, -- 1404
			"Center", -- 1404
			0.6, -- 1404
			0.94 * breathe, -- 1404
			0.08 -- 1404
		) -- 1404
	end -- 1404
end -- 1169
function RoguelikeUiPlugin.prototype.drawExpandedTalentCards(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe) -- 1410
	local offers = rg.offers -- 1419
	local touchMode = ctx.input:isTouchMode() -- 1420
	local mode = ctx.input.inputMode -- 1421
	local boxes = ____exports.computeRoguelikeCardRects( -- 1422
		ctx.uiW, -- 1422
		ctx.uiH, -- 1422
		#offers, -- 1422
		true, -- 1422
		touchMode, -- 1422
		safe.top -- 1422
	) -- 1422
	self.lastCardBoxes = boxes -- 1423
	local appear = easeOutCubic(self.expandAnimT) -- 1424
	local slowFrac = clamp((1 - self.focusScale) / (1 - EXPANDED_FOCUS_SCALE), 0, 1) -- 1425
	fillVGradRect( -- 1428
		uiDraw, -- 1429
		0, -- 1430
		ctx.uiH * 0.36, -- 1431
		ctx.uiW, -- 1432
		ctx.uiH * 0.64, -- 1433
		Color(9, 12, 19, 0), -- 1434
		Color( -- 1435
			9, -- 1435
			12, -- 1435
			19, -- 1435
			math.floor((138 + 42 * slowFrac) * appear + 0.5) -- 1435
		) -- 1435
	) -- 1435
	local firstBox = boxes[1] -- 1439
	local headY = firstBox.y + firstBox.height + 28 -- 1440
	local cx = ctx.uiW * 0.5 -- 1441
	drawSilkVeil( -- 1442
		uiDraw, -- 1442
		uiArt, -- 1442
		"rg_exp_head_veil", -- 1442
		cx, -- 1442
		headY, -- 1442
		440, -- 1442
		30, -- 1442
		PALETTE.inkWash, -- 1442
		0.78 * appear, -- 1442
		-1 -- 1442
	) -- 1442
	drawHairline( -- 1443
		uiInkDraw, -- 1443
		uiArt, -- 1443
		"rg_exp_head_line", -- 1443
		cx, -- 1443
		headY + 15, -- 1443
		360, -- 1443
		PALETTE.amber, -- 1443
		0.54 * appear, -- 1443
		true, -- 1443
		2 -- 1443
	) -- 1443
	local headText = mode == "gamepad" and ("途中整备 · 择一军筹（LB/RB 择项 · " .. getActiveTarget():keyTagFor("confirm", "gamepad", ctx.input.gamepadLayout)) .. " / L3 落印）" or (touchMode and "途中整备 · 择一军筹 · 轻触卡面直接落印" or "途中整备 · 择一军筹 · 按 1 / 2 / 3 或点击落印") -- 1444
	ctx.texts:put( -- 1449
		"xs", -- 1449
		headText, -- 1449
		cx, -- 1449
		headY, -- 1449
		toColor(PALETTE.amberCore), -- 1449
		0.5, -- 1449
		0.5, -- 1449
		"Center", -- 1449
		1, -- 1449
		0.96 * appear, -- 1449
		0.08 -- 1449
	) -- 1449
	local lastBox = boxes[#boxes] -- 1452
	local togW = touchMode and 76 or 54 -- 1453
	local togH = touchMode and 34 or 24 -- 1454
	local togX = math.min(ctx.uiW - togW - 18 - safe.right, lastBox.x + lastBox.width - togW) -- 1455
	local togRect = Rect(togX, headY - togH * 0.5, togW, togH) -- 1456
	self.expandToggleBox = togRect -- 1457
	local expPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1458
	local expTogHot = not touchMode and (ctx.input.uiInside or ctx.input.inside) and togRect:containsPoint(expPtr) -- 1459
	uiDraw:drawRoundedRect( -- 1460
		togRect, -- 1460
		5, -- 1460
		toColor(expTogHot and PALETTE.inkWarm or PALETTE.inkWash, (expTogHot and 225 or 185) * appear), -- 1460
		expTogHot and 1.15 or 0.85, -- 1460
		toColor(expTogHot and PALETTE.amberCore or PALETTE.silkDim, (expTogHot and 225 or 165) * appear) -- 1460
	) -- 1460
	ctx.texts:put( -- 1461
		"xs", -- 1461
		"收束", -- 1461
		togRect.x + togW * 0.5, -- 1461
		headY, -- 1461
		toColor(expTogHot and PALETTE.amberCore or PALETTE.textMid), -- 1461
		0.5, -- 1461
		0.5, -- 1461
		"Center", -- 1461
		0.6, -- 1461
		(expTogHot and 0.98 or 0.88) * appear, -- 1461
		0.08 -- 1461
	) -- 1461
	local i = 0 -- 1464
	do -- 1464
		i = 0 -- 1465
		while i < #offers do -- 1465
			do -- 1465
				local tid = offers[i + 1] -- 1466
				local baseBox = boxes[i + 1] -- 1467
				local cardStagger = easeOutCubic(clamp((self.staggerTime - i * 0.055) / 0.24, 0, 1)) -- 1468
				local alpha = cardStagger * appear -- 1469
				if alpha <= 0.01 then -- 1469
					goto __continue212 -- 1471
				end -- 1471
				local lift = (self.cardLiftT[i + 1] or 0) * 10 -- 1473
				local slideY = (1 - cardStagger) * -22 -- 1474
				local x = baseBox.x -- 1475
				local y = baseBox.y + slideY + lift -- 1476
				local w = baseBox.width -- 1477
				local h = baseBox.height -- 1478
				local isHot = mode == "gamepad" and i == self.focusedSlot or mode ~= "gamepad" and i == self.hoverSlot -- 1479
				self:drawSingleTalentCard( -- 1481
					uiDraw, -- 1481
					uiInkDraw, -- 1481
					uiArt, -- 1481
					uiGlow, -- 1481
					ctx, -- 1481
					rg, -- 1481
					tid, -- 1481
					i, -- 1481
					x, -- 1481
					y, -- 1481
					w, -- 1481
					h, -- 1481
					isHot, -- 1481
					alpha, -- 1481
					mode -- 1481
				) -- 1481
			end -- 1481
			::__continue212:: -- 1481
			i = i + 1 -- 1465
		end -- 1465
	end -- 1465
end -- 1410
function RoguelikeUiPlugin.prototype.drawSingleTalentCard(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, tid, slotIdx, x, y, w, h, isHot, alpha, mode) -- 1485
	local meta = resolveTalentVisual(tid, rg) -- 1502
	local curRank = rg.ranks[tid] or 0 -- 1503
	local cx = x + w * 0.5 -- 1504
	local cy = y + h * 0.5 -- 1505
	local accent = isHot and PALETTE.rouge or meta.accent -- 1506
	uiArt:tryPlace( -- 1509
		"ink_frame_mask", -- 1509
		"rg_card_sh_" .. tostring(slotIdx), -- 1509
		cx, -- 1509
		cy - 4, -- 1509
		w + 26, -- 1509
		h + 24, -- 1509
		{ -- 1509
			color = toColor(PALETTE.voidDark), -- 1510
			opacity = 0.72 * alpha, -- 1510
			layer = -1 -- 1510
		} -- 1510
	) -- 1510
	if isHot then -- 1510
		local breathe = 0.86 + 0.14 * math.sin(self.animTime * 4) -- 1513
		fillRadialGlow( -- 1514
			uiGlow, -- 1514
			cx, -- 1514
			cy, -- 1514
			w * 0.74, -- 1514
			h * 0.64, -- 1514
			toColor(PALETTE.rouge, 34 * breathe * alpha), -- 1514
			Color(182, 58, 56, 0), -- 1514
			14 -- 1514
		) -- 1514
	end -- 1514
	local bgCol = isHot and Color( -- 1518
		28, -- 1518
		22, -- 1518
		27, -- 1518
		math.floor(244 * alpha + 0.5) -- 1518
	) or Color( -- 1518
		15, -- 1518
		18, -- 1518
		26, -- 1518
		math.floor(234 * alpha + 0.5) -- 1518
	) -- 1518
	local bdCol = toColor(isHot and PALETTE.rouge or meta.accent, (isHot and 235 or 155) * alpha) -- 1519
	uiDraw:drawRoundedRect( -- 1520
		Rect(x, y, w, h), -- 1520
		5, -- 1520
		bgCol, -- 1520
		isHot and 1.55 or 0.95, -- 1520
		bdCol -- 1520
	) -- 1520
	uiDraw:drawRect( -- 1522
		Rect(x + 5, y + 5, w - 10, h - 10), -- 1522
		Color(0, 0, 0, 0), -- 1522
		0.65, -- 1522
		toColor(isHot and PALETTE.amberCore or PALETTE.silkDim, (isHot and 115 or 68) * alpha) -- 1522
	) -- 1522
	drawFiligreeCorners( -- 1524
		uiInkDraw, -- 1524
		uiArt, -- 1524
		"rg_card_cn_" .. tostring(slotIdx), -- 1524
		x + 2, -- 1524
		y + 2, -- 1524
		w - 4, -- 1524
		h - 4, -- 1524
		accent, -- 1524
		(isHot and 0.94 or 0.62) * alpha, -- 1524
		22, -- 1524
		false, -- 1524
		3 -- 1524
	) -- 1524
	local topY = y + h - 22 -- 1527
	ctx.texts:put( -- 1528
		"xs", -- 1528
		meta.category, -- 1528
		x + 16, -- 1528
		topY, -- 1528
		toColor(meta.accentCore), -- 1528
		0, -- 1528
		0.5, -- 1528
		"Left", -- 1528
		1.2, -- 1528
		0.88 * alpha, -- 1528
		0.08 -- 1528
	) -- 1528
	local maxPips = math.max(curRank + 1, 3) -- 1531
	local pipStartX = x + w - 16 - (maxPips - 1) * 12 -- 1532
	local k = 0 -- 1533
	do -- 1533
		k = 0 -- 1534
		while k < maxPips do -- 1534
			local px = pipStartX + k * 12 -- 1535
			if k < curRank then -- 1535
				drawDiamond( -- 1537
					uiInkDraw, -- 1537
					px, -- 1537
					topY, -- 1537
					4, -- 1537
					4, -- 1537
					toColor(meta.accentCore, 230 * alpha) -- 1537
				) -- 1537
			elseif k == curRank then -- 1537
				drawDiamond( -- 1539
					uiInkDraw, -- 1539
					px, -- 1539
					topY, -- 1539
					4.4, -- 1539
					4.4, -- 1539
					toColor(isHot and PALETTE.rouge or PALETTE.amber, 220 * alpha), -- 1539
					1, -- 1539
					toColor(PALETTE.textBright, 220 * alpha) -- 1539
				) -- 1539
			else -- 1539
				drawDiamond( -- 1541
					uiInkDraw, -- 1541
					px, -- 1541
					topY, -- 1541
					3.2, -- 1541
					3.2, -- 1541
					Color(0, 0, 0, 0), -- 1541
					0.85, -- 1541
					toColor(PALETTE.silkDim, 130 * alpha) -- 1541
				) -- 1541
			end -- 1541
			k = k + 1 -- 1534
		end -- 1534
	end -- 1534
	drawHairline( -- 1545
		uiInkDraw, -- 1545
		uiArt, -- 1545
		"rg_card_hl_" .. tostring(slotIdx), -- 1545
		cx, -- 1545
		topY - 14, -- 1545
		w - 28, -- 1545
		accent, -- 1545
		0.45 * alpha, -- 1545
		false, -- 1545
		2 -- 1545
	) -- 1545
	local iconY = y + h - 76 -- 1548
	uiArt:tryPlace( -- 1549
		"ink_enso_fine", -- 1549
		"rg_card_enso_" .. tostring(slotIdx), -- 1549
		cx, -- 1549
		iconY, -- 1549
		62, -- 1549
		62, -- 1549
		{ -- 1549
			color = toColor(isHot and PALETTE.amberCore or meta.accent), -- 1550
			opacity = (isHot and 0.64 or 0.36) * alpha, -- 1550
			angle = self.animTime * (isHot and 16 or 6), -- 1550
			layer = 2 -- 1550
		} -- 1550
	) -- 1550
	fillRadialGlow( -- 1552
		uiGlow, -- 1552
		cx, -- 1552
		iconY, -- 1552
		34, -- 1552
		34, -- 1552
		toColor(meta.accent, (isHot and 42 or 20) * alpha), -- 1552
		Color(meta.accent.r, meta.accent.g, meta.accent.b, 0), -- 1552
		12 -- 1552
	) -- 1552
	drawTalentGlyph( -- 1553
		uiInkDraw, -- 1553
		cx, -- 1553
		iconY, -- 1553
		22, -- 1553
		tid, -- 1553
		isHot and meta.accentCore or meta.accent, -- 1553
		alpha, -- 1553
		isHot and PALETTE.textBright or meta.accentCore -- 1553
	) -- 1553
	local titleY = y + 114 -- 1556
	ctx.texts:put( -- 1557
		"md", -- 1558
		meta.title, -- 1559
		cx, -- 1560
		titleY, -- 1561
		toColor(isHot and PALETTE.textBright or meta.accentCore), -- 1562
		0.5, -- 1563
		0.5, -- 1564
		"Center", -- 1565
		5, -- 1566
		0.98 * alpha, -- 1567
		0.1 -- 1568
	) -- 1568
	ctx.texts:put( -- 1572
		"xs", -- 1573
		meta:shortEffect(rg, curRank), -- 1574
		cx, -- 1575
		titleY - 26, -- 1576
		toColor(isHot and PALETTE.amberCore or PALETTE.textBright), -- 1577
		0.5, -- 1578
		0.5, -- 1579
		"Center", -- 1580
		0.6, -- 1581
		0.96 * alpha, -- 1582
		0.08 -- 1583
	) -- 1583
	ctx.texts:put( -- 1585
		"xs", -- 1586
		meta:subEffect(rg, curRank), -- 1587
		cx, -- 1588
		titleY - 46, -- 1589
		toColor(PALETTE.textMid), -- 1590
		0.5, -- 1591
		0.5, -- 1592
		"Center", -- 1593
		0.4, -- 1594
		0.86 * alpha, -- 1595
		0.08 -- 1596
	) -- 1596
	local whisperAlpha = (isHot and 0.9 or (mode == "touch" and 0.62 or 0.36)) * alpha -- 1600
	ctx.texts:put( -- 1601
		"xs", -- 1602
		meta.whisper, -- 1603
		cx, -- 1604
		y + 44, -- 1605
		toColor(isHot and PALETTE.amberCore or PALETTE.textDim), -- 1606
		0.5, -- 1607
		0.5, -- 1608
		"Center", -- 1609
		0.2, -- 1610
		whisperAlpha, -- 1611
		0.06 -- 1612
	) -- 1612
	local footY = y + 18 -- 1616
	if isHot then -- 1616
		drawSilkRibbon( -- 1618
			uiDraw, -- 1618
			uiArt, -- 1618
			"rg_card_rib_" .. tostring(slotIdx), -- 1618
			cx, -- 1618
			footY, -- 1618
			w - 18, -- 1618
			24, -- 1618
			PALETTE.rougeSoft, -- 1618
			0.56 * alpha, -- 1618
			1 -- 1618
		) -- 1618
	end -- 1618
	if mode == "kbm" then -- 1618
		drawSilkKeycap( -- 1621
			uiInkDraw, -- 1621
			ctx.texts, -- 1621
			cx - 42, -- 1621
			footY - 10, -- 1621
			22, -- 1621
			20, -- 1621
			"" .. tostring(slotIdx + 1), -- 1621
			accent, -- 1621
			alpha, -- 1621
			isHot -- 1621
		) -- 1621
		ctx.texts:put( -- 1622
			"xs", -- 1622
			isHot and "落印习得" or "习得", -- 1622
			cx - 12, -- 1622
			footY, -- 1622
			toColor(isHot and PALETTE.textBright or PALETTE.textMid), -- 1622
			0, -- 1622
			0.5, -- 1622
			"Left", -- 1622
			1, -- 1622
			0.94 * alpha, -- 1622
			0.08 -- 1622
		) -- 1622
	elseif mode == "gamepad" then -- 1622
		local label = isHot and "◆ L3 落印 ◆" or ("第" .. rankChinese(slotIdx + 1)) .. "筹" -- 1624
		ctx.texts:put( -- 1625
			"xs", -- 1625
			label, -- 1625
			cx, -- 1625
			footY, -- 1625
			toColor(isHot and PALETTE.amberCore or PALETTE.textDim), -- 1625
			0.5, -- 1625
			0.5, -- 1625
			"Center", -- 1625
			1, -- 1625
			0.94 * alpha, -- 1625
			0.08 -- 1625
		) -- 1625
	else -- 1625
		ctx.texts:put( -- 1627
			"xs", -- 1627
			"轻触落印", -- 1627
			cx, -- 1627
			footY, -- 1627
			toColor(PALETTE.amberCore), -- 1627
			0.5, -- 1627
			0.5, -- 1627
			"Center", -- 1627
			1.2, -- 1627
			0.95 * alpha, -- 1627
			0.08 -- 1627
		) -- 1627
	end -- 1627
end -- 1485
function RoguelikeUiPlugin.prototype.drawCompactTalentTallies(self, uiDraw, uiInkDraw, uiArt, ctx, rg, safe) -- 1633
	local offers = rg.offers -- 1641
	local touchMode = ctx.input:isTouchMode() -- 1642
	local mode = ctx.input.inputMode -- 1643
	local boxes = ____exports.computeRoguelikeCardRects( -- 1644
		ctx.uiW, -- 1644
		ctx.uiH, -- 1644
		#offers, -- 1644
		false, -- 1644
		touchMode, -- 1644
		safe.top -- 1644
	) -- 1644
	self.lastCardBoxes = boxes -- 1645
	local i = 0 -- 1647
	do -- 1647
		i = 0 -- 1648
		while i < #offers do -- 1648
			local tid = offers[i + 1] -- 1649
			local box = boxes[i + 1] -- 1650
			local meta = resolveTalentVisual(tid, rg) -- 1651
			local isHot = mode == "gamepad" and i == self.focusedSlot or mode ~= "gamepad" and i == self.hoverSlot -- 1652
			local cy = box.y + box.height * 0.5 -- 1654
			local bdCol = isHot and PALETTE.rouge or meta.accent -- 1655
			uiDraw:drawRoundedRect( -- 1657
				box, -- 1658
				4, -- 1659
				toColor(isHot and PALETTE.inkWarm or PALETTE.panelBgDeep, isHot and 236 or 210), -- 1660
				isHot and 1.4 or 0.9, -- 1661
				toColor(bdCol, isHot and 235 or 178) -- 1662
			) -- 1662
			drawTalentGlyph( -- 1664
				uiInkDraw, -- 1664
				box.x + 20, -- 1664
				cy, -- 1664
				10.5, -- 1664
				tid, -- 1664
				meta.accent, -- 1664
				0.96, -- 1664
				meta.accentCore -- 1664
			) -- 1664
			if mode == "kbm" then -- 1664
				drawSilkKeycap( -- 1666
					uiInkDraw, -- 1666
					ctx.texts, -- 1666
					box.x + 36, -- 1666
					cy - 10, -- 1666
					20, -- 1666
					20, -- 1666
					"" .. tostring(i + 1), -- 1666
					bdCol, -- 1666
					0.95, -- 1666
					isHot -- 1666
				) -- 1666
				ctx.texts:put( -- 1667
					"xs", -- 1667
					meta.title, -- 1667
					box.x + 62, -- 1667
					cy + 7, -- 1667
					toColor(PALETTE.textBright), -- 1667
					0, -- 1667
					0.5, -- 1667
					"Left", -- 1667
					0.8, -- 1667
					0.96, -- 1667
					0.08 -- 1667
				) -- 1667
				ctx.texts:put( -- 1668
					"xs", -- 1668
					meta:shortEffect(rg, rg.ranks[tid] or 0), -- 1668
					box.x + 62, -- 1668
					cy - 8, -- 1668
					toColor(meta.accentCore), -- 1668
					0, -- 1668
					0.5, -- 1668
					"Left", -- 1668
					0.2, -- 1668
					0.82, -- 1668
					0.06 -- 1668
				) -- 1668
			else -- 1668
				drawBlossomDot( -- 1670
					uiInkDraw, -- 1670
					uiArt, -- 1670
					"rg_cmp_dot_" .. tostring(i), -- 1670
					box.x + 38, -- 1670
					cy, -- 1670
					isHot and 11 or 7, -- 1670
					bdCol, -- 1670
					0.95, -- 1670
					4 -- 1670
				) -- 1670
				ctx.texts:put( -- 1671
					"xs", -- 1671
					(meta.title .. " · ") .. meta.category, -- 1671
					box.x + 50, -- 1671
					cy + 7, -- 1671
					toColor(PALETTE.textBright), -- 1671
					0, -- 1671
					0.5, -- 1671
					"Left", -- 1671
					0.6, -- 1671
					0.96, -- 1671
					0.08 -- 1671
				) -- 1671
				ctx.texts:put( -- 1672
					"xs", -- 1672
					meta:shortEffect(rg, rg.ranks[tid] or 0), -- 1672
					box.x + 50, -- 1672
					cy - 8, -- 1672
					toColor(meta.accentCore), -- 1672
					0, -- 1672
					0.5, -- 1672
					"Left", -- 1672
					0.2, -- 1672
					0.82, -- 1672
					0.06 -- 1672
				) -- 1672
			end -- 1672
			i = i + 1 -- 1648
		end -- 1648
	end -- 1648
	local last = boxes[#boxes] -- 1677
	local cTogW = touchMode and 76 or 50 -- 1678
	local cTogH = touchMode and 36 or 26 -- 1679
	local togRect = Rect( -- 1680
		math.min(ctx.uiW - cTogW - 10 - safe.right, last.x + last.width + 8), -- 1680
		last.y + (last.height - cTogH) * 0.5, -- 1680
		cTogW, -- 1680
		cTogH -- 1680
	) -- 1680
	self.expandToggleBox = togRect -- 1681
	local cmpPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1682
	local cmpTogHot = not touchMode and (ctx.input.uiInside or ctx.input.inside) and togRect:containsPoint(cmpPtr) -- 1683
	uiDraw:drawRoundedRect( -- 1684
		togRect, -- 1684
		5, -- 1684
		toColor(cmpTogHot and PALETTE.rougeSoft or PALETTE.inkWash, cmpTogHot and 225 or 190), -- 1684
		cmpTogHot and 1.2 or 0.9, -- 1684
		toColor(cmpTogHot and PALETTE.amberCore or PALETTE.amber, cmpTogHot and 235 or 175) -- 1684
	) -- 1684
	ctx.texts:put( -- 1685
		"xs", -- 1685
		"展开", -- 1685
		togRect.x + cTogW * 0.5, -- 1685
		togRect.y + cTogH * 0.5, -- 1685
		toColor(cmpTogHot and PALETTE.textBright or PALETTE.amberCore), -- 1685
		0.5, -- 1685
		0.5, -- 1685
		"Center", -- 1685
		0.6, -- 1685
		cmpTogHot and 0.98 or 0.92, -- 1685
		0.08 -- 1685
	) -- 1685
end -- 1633
function RoguelikeUiPlugin.prototype.drawSealAndAbsorb(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, anim) -- 1690
	local meta = resolveTalentVisual(anim.talentId, rg) -- 1699
	local pb = anim.pickedBox -- 1700
	local pcx = pb.x + pb.width * 0.5 -- 1701
	local pcy = pb.y + pb.height * 0.5 -- 1702
	if anim.elapsed < anim.sealDuration then -- 1702
		local t = clamp(anim.elapsed / anim.sealDuration, 0, 1) -- 1705
		local i = 0 -- 1707
		do -- 1707
			i = 0 -- 1708
			while i < #anim.allBoxes do -- 1708
				do -- 1708
					if i == anim.pickedSlot then -- 1708
						goto __continue233 -- 1710
					end -- 1710
					local ob = anim.allBoxes[i + 1] -- 1712
					local dir = i < anim.pickedSlot and -1 or 1 -- 1713
					local drift = dir * easeOutCubic(t) * 26 -- 1714
					local oa = (1 - t) * 0.55 -- 1715
					uiDraw:drawRoundedRect( -- 1716
						Rect( -- 1716
							ob.x + drift, -- 1716
							ob.y - easeOutCubic(t) * 8, -- 1716
							ob.width, -- 1716
							ob.height -- 1716
						), -- 1716
						5, -- 1716
						Color( -- 1716
							15, -- 1716
							18, -- 1716
							26, -- 1716
							math.floor(180 * oa + 0.5) -- 1716
						), -- 1716
						0.8, -- 1716
						toColor(PALETTE.silkDim, 110 * oa) -- 1716
					) -- 1716
				end -- 1716
				::__continue233:: -- 1716
				i = i + 1 -- 1708
			end -- 1708
		end -- 1708
		local pop = 1 + (1 - easeOutCubic(t)) * 0.04 -- 1720
		local sw = pb.width * pop -- 1721
		local sh = pb.height * pop -- 1722
		local sx = pcx - sw * 0.5 -- 1723
		local sy = pcy - sh * 0.5 -- 1724
		fillRadialGlow( -- 1725
			uiGlow, -- 1725
			pcx, -- 1725
			pcy, -- 1725
			sw * 0.72, -- 1725
			sh * 0.62, -- 1725
			toColor(PALETTE.rouge, 56 * (1 - t * 0.4)), -- 1725
			Color(182, 58, 56, 0), -- 1725
			14 -- 1725
		) -- 1725
		uiDraw:drawRoundedRect( -- 1726
			Rect(sx, sy, sw, sh), -- 1726
			5, -- 1726
			Color(34, 22, 27, 245), -- 1726
			1.8, -- 1726
			toColor(PALETTE.rouge, 245) -- 1726
		) -- 1726
		drawTalentGlyph( -- 1727
			uiInkDraw, -- 1727
			pcx, -- 1727
			pcy + (anim.fromExpanded and 24 or 0), -- 1727
			anim.fromExpanded and 22 or 12, -- 1727
			anim.talentId, -- 1727
			meta.accentCore, -- 1727
			0.96, -- 1727
			PALETTE.textBright -- 1727
		) -- 1727
		ctx.texts:put( -- 1728
			"md", -- 1728
			meta.title, -- 1728
			pcx, -- 1728
			pcy - (anim.fromExpanded and 22 or 0), -- 1728
			toColor(PALETTE.textBright), -- 1728
			0.5, -- 1728
			0.5, -- 1728
			"Center", -- 1728
			4, -- 1728
			0.98, -- 1728
			0.1 -- 1728
		) -- 1728
		local slam = 1 + (1 - t) ^ 2 * 0.55 -- 1731
		drawLoneSeal( -- 1732
			uiInkDraw, -- 1733
			uiArt, -- 1734
			ctx.texts, -- 1735
			"rg_pick_seal", -- 1736
			pcx + (anim.fromExpanded and pb.width * 0.26 or pb.width * 0.34), -- 1737
			pcy - (anim.fromExpanded and pb.height * 0.22 or 0), -- 1738
			26 * slam, -- 1739
			50 * slam, -- 1740
			"契", -- 1741
			"印", -- 1742
			PALETTE.sealRedBright, -- 1743
			PALETTE.sealText, -- 1744
			0.96, -- 1745
			6 -- 1746
		) -- 1746
		return -- 1748
	end -- 1748
	local t = clamp( -- 1752
		(anim.elapsed - anim.sealDuration) / math.max(0.01, anim.absorbDuration), -- 1752
		0, -- 1752
		1 -- 1752
	) -- 1752
	local dest = self:computeAbsorbTargetUi(ctx, rg, anim.targetKind) -- 1753
	local ctrlX = (pcx + dest.x) * 0.5 -- 1754
	local ctrlY = math.max(pcy, dest.y) + 76 -- 1755
	local headT = easeInOutQuad(t) -- 1758
	local samples = 10 -- 1759
	local s = 0 -- 1760
	local prevPt -- 1761
	do -- 1761
		s = 0 -- 1762
		while s <= samples do -- 1762
			local u = math.max(0, headT - (samples - s) * 0.032) -- 1763
			local inv = 1 - u -- 1764
			local bx = inv * inv * pcx + 2 * inv * u * ctrlX + u * u * dest.x -- 1765
			local by = inv * inv * pcy + 2 * inv * u * ctrlY + u * u * dest.y -- 1766
			local pt = Vec2(bx, by) -- 1767
			if prevPt ~= nil then -- 1767
				local segA = s / samples * (1 - t * 0.35) -- 1769
				uiGlow:drawSegment( -- 1770
					prevPt, -- 1770
					pt, -- 1770
					1.6 + s / samples * 2.4, -- 1770
					toColor( -- 1770
						meta.accentCore, -- 1770
						math.floor(210 * segA + 0.5) -- 1770
					) -- 1770
				) -- 1770
			end -- 1770
			if s % 2 == 1 then -- 1770
				uiGlow:drawDot( -- 1773
					pt, -- 1773
					2 + s / samples * 2.2, -- 1773
					toColor( -- 1773
						PALETTE.amberCore, -- 1773
						math.floor(180 * (s / samples) * (1 - t * 0.3) + 0.5) -- 1773
					) -- 1773
				) -- 1773
			end -- 1773
			prevPt = pt -- 1775
			s = s + 1 -- 1762
		end -- 1762
	end -- 1762
	local invH = 1 - headT -- 1777
	local hx = invH * invH * pcx + 2 * invH * headT * ctrlX + headT * headT * dest.x -- 1778
	local hy = invH * invH * pcy + 2 * invH * headT * ctrlY + headT * headT * dest.y -- 1779
	fillRadialGlow( -- 1780
		uiGlow, -- 1780
		hx, -- 1780
		hy, -- 1780
		22, -- 1780
		22, -- 1780
		toColor(meta.accentCore, 96 * (1 - t * 0.3)), -- 1780
		Color(meta.accent.r, meta.accent.g, meta.accent.b, 0), -- 1780
		12 -- 1780
	) -- 1780
	drawDiamond( -- 1781
		uiInkDraw, -- 1781
		hx, -- 1781
		hy, -- 1781
		5.5, -- 1781
		5.5, -- 1781
		toColor(PALETTE.textBright, 240) -- 1781
	) -- 1781
end -- 1690
function RoguelikeUiPlugin.prototype.computeAbsorbTargetUi(self, ctx, rg, target) -- 1784
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 1785
	local bx = 28 + safe.left -- 1786
	local hpY = ctx.uiH - 56 - safe.top -- 1787
	if target == "hp" then -- 1787
		return { -- 1789
			x = bx + 44 + math.min(5, rg.maxHp) * 52, -- 1789
			y = hpY -- 1789
		} -- 1789
	end -- 1789
	if target == "gun" then -- 1789
		local p = ctx.p -- 1792
		return { -- 1793
			x = clamp( -- 1794
				ctx.cam:sx(p.player.x + p.player.facing * 14) / ctx.uiScale, -- 1794
				80, -- 1794
				ctx.uiW - 80 -- 1794
			), -- 1794
			y = clamp( -- 1795
				ctx.cam:sy(p.player.y + p.player.h * 0.62, p.player.depth) / ctx.uiScale, -- 1795
				80, -- 1795
				ctx.uiH - 80 -- 1795
			) -- 1795
		} -- 1795
	end -- 1795
	if target == "shoulder" then -- 1795
		local p = ctx.p -- 1799
		return { -- 1800
			x = clamp( -- 1801
				ctx.cam:sx(p.player.x) / ctx.uiScale, -- 1801
				80, -- 1801
				ctx.uiW - 80 -- 1801
			), -- 1801
			y = clamp( -- 1802
				ctx.cam:sy(p.player.y + p.player.h * 0.72, p.player.depth) / ctx.uiScale, -- 1802
				80, -- 1802
				ctx.uiH - 80 -- 1802
			) -- 1802
		} -- 1802
	end -- 1802
	if target == "satchel" then -- 1802
		return {x = bx + 86, y = hpY - 68} -- 1806
	end -- 1806
	return {x = bx + 64, y = hpY - 36} -- 1808
end -- 1784
function RoguelikeUiPlugin.prototype.drawSegmentClearRibbon(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, safe) -- 1813
	local elapsed = SEGMENT_BANNER_DURATION - self.segmentBannerT -- 1821
	local fadeIn = clamp(elapsed / 0.24, 0, 1) -- 1822
	local fadeOut = clamp(self.segmentBannerT / 0.36, 0, 1) -- 1823
	local alpha = easeOutCubic(fadeIn) * fadeOut -- 1824
	if alpha <= 0.01 then -- 1824
		return -- 1826
	end -- 1826
	local cx = ctx.uiW * 0.5 -- 1828
	local cy = ctx.uiH - 134 - safe.top -- 1829
	drawSilkVeil( -- 1830
		uiDraw, -- 1830
		uiArt, -- 1830
		"rg_seg_veil", -- 1830
		cx, -- 1830
		cy, -- 1830
		460, -- 1830
		74, -- 1830
		PALETTE.inkWash, -- 1830
		0.78 * alpha, -- 1830
		2 -- 1830
	) -- 1830
	drawMistCurve( -- 1831
		uiArt, -- 1831
		"rg_seg_mist", -- 1831
		cx, -- 1831
		cy, -- 1831
		420, -- 1831
		66, -- 1831
		PALETTE.amber, -- 1831
		0.24 * alpha, -- 1831
		2 -- 1831
	) -- 1831
	drawHairline( -- 1832
		uiInkDraw, -- 1832
		uiArt, -- 1832
		"rg_seg_top", -- 1832
		cx, -- 1832
		cy + 32, -- 1832
		320, -- 1832
		PALETTE.amberCore, -- 1832
		0.58 * alpha, -- 1832
		true, -- 1832
		4 -- 1832
	) -- 1832
	drawHairline( -- 1833
		uiInkDraw, -- 1833
		uiArt, -- 1833
		"rg_seg_bot", -- 1833
		cx, -- 1833
		cy - 32, -- 1833
		280, -- 1833
		PALETTE.silkDim, -- 1833
		0.44 * alpha, -- 1833
		false, -- 1833
		4 -- 1833
	) -- 1833
	fillRadialGlow( -- 1834
		uiGlow, -- 1834
		cx, -- 1834
		cy + 6, -- 1834
		130, -- 1834
		34, -- 1834
		toColor(PALETTE.amber, 26 * alpha), -- 1834
		Color(214, 186, 146, 0), -- 1834
		12 -- 1834
	) -- 1834
	ctx.texts:put( -- 1836
		"banner", -- 1836
		self.segmentBannerHeadline, -- 1836
		cx, -- 1836
		cy + 9, -- 1836
		toColor(PALETTE.textBright), -- 1836
		0.5, -- 1836
		0.5, -- 1836
		"Center", -- 1836
		8, -- 1836
		0.96 * alpha, -- 1836
		0.12 -- 1836
	) -- 1836
	ctx.texts:put( -- 1837
		"xs", -- 1837
		self.segmentBannerSub, -- 1837
		cx, -- 1837
		cy - 18, -- 1837
		toColor(PALETTE.amberCore), -- 1837
		0.5, -- 1837
		0.5, -- 1837
		"Center", -- 1837
		1.6, -- 1837
		0.92 * alpha, -- 1837
		0.08 -- 1837
	) -- 1837
end -- 1813
function RoguelikeUiPlugin.prototype.drawDeathRecapOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, snap) -- 1842
	local elapsed = DEATH_RECAP_DURATION - self.deathRecapT -- 1850
	local fadeIn = clamp(elapsed / 0.26, 0, 1) -- 1851
	local fadeOut = clamp(self.deathRecapT / 0.44, 0, 1) -- 1852
	local alpha = easeOutCubic(fadeIn) * fadeOut -- 1853
	if alpha <= 0.01 then -- 1853
		return -- 1855
	end -- 1855
	local cx = ctx.uiW * 0.5 -- 1857
	local cy = ctx.uiH * 0.52 -- 1858
	uiDraw:drawRect( -- 1861
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1861
		Color( -- 1861
			8, -- 1861
			10, -- 1861
			16, -- 1861
			math.floor(168 * alpha + 0.5) -- 1861
		) -- 1861
	) -- 1861
	drawMistCurve( -- 1862
		uiArt, -- 1862
		"rg_recap_mist", -- 1862
		cx, -- 1862
		cy, -- 1862
		640, -- 1862
		140, -- 1862
		PALETTE.rougeSoft, -- 1862
		0.24 * alpha, -- 1862
		1 -- 1862
	) -- 1862
	fillRadialGlow( -- 1863
		uiGlow, -- 1863
		cx, -- 1863
		cy + 20, -- 1863
		220, -- 1863
		110, -- 1863
		toColor(PALETTE.rouge, 26 * alpha), -- 1863
		Color(182, 58, 56, 0), -- 1863
		14 -- 1863
	) -- 1863
	ctx.texts:put( -- 1866
		"banner", -- 1866
		"折筹重整", -- 1866
		cx, -- 1866
		cy + 88, -- 1866
		toColor(PALETTE.textBright), -- 1866
		0.5, -- 1866
		0.5, -- 1866
		"Center", -- 1866
		10, -- 1866
		0.96 * alpha, -- 1866
		0.12 -- 1866
	) -- 1866
	drawHairline( -- 1867
		uiInkDraw, -- 1867
		uiArt, -- 1867
		"rg_recap_line", -- 1867
		cx, -- 1867
		cy + 48, -- 1867
		360, -- 1867
		PALETTE.rouge, -- 1867
		0.62 * alpha, -- 1867
		true, -- 1867
		3 -- 1867
	) -- 1867
	local scatterT = clamp((elapsed - 0.22) / 1.15, 0, 1) -- 1870
	local ids = {} -- 1871
	for k in pairs(snap.ranks) do -- 1872
		if snap.ranks[k] > 0 then -- 1872
			ids[#ids + 1] = k -- 1874
		end -- 1874
	end -- 1874
	if #ids > 0 then -- 1874
		local step = 76 -- 1878
		local startX = cx - (#ids - 1) * step * 0.5 -- 1879
		local i = 0 -- 1880
		do -- 1880
			i = 0 -- 1881
			while i < #ids do -- 1881
				local tid = ids[i + 1] -- 1882
				local meta = resolveTalentVisual(tid) -- 1883
				local dir = #ids == 1 and 0 or i - (#ids - 1) * 0.5 -- 1884
				local dx = dir * easeOutCubic(scatterT) * 28 -- 1885
				local dy = easeOutCubic(scatterT) * 24 -- 1886
				local chipA = alpha * (1 - scatterT * 0.85) -- 1887
				local ix = startX + i * step + dx -- 1888
				local iy = cy + 6 + dy -- 1889
				uiDraw:drawRoundedRect( -- 1890
					Rect(ix - 24, iy - 18, 48, 36), -- 1890
					4, -- 1890
					toColor(PALETTE.inkWash, 180 * chipA), -- 1890
					0.9, -- 1890
					toColor(meta.accent, 150 * chipA) -- 1890
				) -- 1890
				drawTalentGlyph( -- 1891
					uiInkDraw, -- 1891
					ix, -- 1891
					iy, -- 1891
					12, -- 1891
					tid, -- 1891
					meta.accent, -- 1891
					chipA, -- 1891
					meta.accentCore -- 1891
				) -- 1891
				if scatterT > 0.08 then -- 1891
					uiGlow:drawDot( -- 1894
						Vec2(ix + dir * 10, iy + 14 + scatterT * 14), -- 1894
						2, -- 1894
						toColor(PALETTE.silkDim, 140 * chipA) -- 1894
					) -- 1894
					uiGlow:drawDot( -- 1895
						Vec2(ix - dir * 8, iy + 8 + scatterT * 20), -- 1895
						1.6, -- 1895
						toColor(PALETTE.rouge, 130 * chipA) -- 1895
					) -- 1895
				end -- 1895
				i = i + 1 -- 1881
			end -- 1881
		end -- 1881
	end -- 1881
	local countText = snap.totalRanks > 0 and ("曾习" .. toChineseUpper(snap.totalRanks)) .. "筹" or "尚未择筹" -- 1900
	local summary = ((((("止步于「" .. snap.stageName) .. "」 · ") .. countText) .. " · ") .. weaponMetaOf(snap.weaponId).name) .. " · 筹散人安，重整再护" -- 1901
	ctx.texts:put( -- 1902
		"sm", -- 1902
		summary, -- 1902
		cx, -- 1902
		cy - 48, -- 1902
		toColor(PALETTE.amberCore), -- 1902
		0.5, -- 1902
		0.5, -- 1902
		"Center", -- 1902
		1, -- 1902
		0.94 * alpha, -- 1902
		0.08 -- 1902
	) -- 1902
	ctx.texts:put( -- 1903
		"xs", -- 1903
		"新一轮护送将自城外巷路再启", -- 1903
		cx, -- 1903
		cy - 82, -- 1903
		toColor(PALETTE.textDim), -- 1903
		0.5, -- 1903
		0.5, -- 1903
		"Center", -- 1903
		1.2, -- 1903
		0.78 * alpha, -- 1903
		0.06 -- 1903
	) -- 1903
	if ctx.p.escortFailed then -- 1903
		local btns = ____exports.computeEscortDeathButtons(ctx.uiW, ctx.uiH) -- 1905
		local boxes = {btns.retry, btns.title} -- 1906
		local dPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1907
		local dInside = not ctx.input:isTouchMode() and ctx.input.inputMode == "kbm" and (ctx.input.uiInside or ctx.input.inside) -- 1908
		local moved = math.abs(ctx.input.uiDx) + math.abs(ctx.input.uiDy) >= ctx.uiScale -- 1909
		do -- 1909
			local i = 0 -- 1910
			while i < #boxes do -- 1910
				local box = boxes[i + 1] -- 1911
				local hovered = dInside and box:containsPoint(dPtr) -- 1912
				if hovered and moved and self.deathSelected ~= i then -- 1912
					self.deathSelected = i -- 1914
					ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.44, 0.045) -- 1915
				end -- 1915
				local active = i == self.deathSelected or hovered -- 1917
				local color = active and PALETTE.amberCore or PALETTE.silkLine -- 1918
				uiDraw:drawRoundedRect( -- 1919
					box, -- 1919
					4, -- 1919
					toColor(active and PALETTE.inkWarm or PALETTE.inkWash, active and 236 or 210), -- 1919
					active and 1.45 or 1, -- 1919
					toColor(color) -- 1919
				) -- 1919
				ctx.texts:put( -- 1920
					"sm", -- 1920
					i == 0 and "重整再赴" or "返回标题", -- 1920
					box.x + box.width / 2, -- 1920
					box.y + box.height / 2, -- 1921
					toColor(active and PALETTE.textBright or color), -- 1921
					0.5, -- 1921
					0.5, -- 1921
					"Center" -- 1921
				) -- 1921
				i = i + 1 -- 1910
			end -- 1910
		end -- 1910
	end -- 1910
end -- 1842
function RoguelikeUiPlugin.prototype.drawBuildLedger(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe) -- 1928
	local appear = easeOutCubic(self.ledgerAnimT) -- 1937
	local cx = ctx.uiW * 0.5 -- 1938
	local pageW = math.min(ctx.uiW - 96 - safe.left - safe.right, 880) -- 1939
	local pageH = math.min(ctx.uiH - 116 - safe.top - safe.bottom, 504) -- 1940
	local px = cx - pageW * 0.5 -- 1941
	local py = (ctx.uiH - pageH) * 0.5 + (1 - appear) * -14 -- 1942
	local midY = py + pageH * 0.5 -- 1943
	self.ledgerPanelBox = Rect(px, py, pageW, pageH) -- 1944
	uiDraw:drawRect( -- 1947
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1947
		Color( -- 1947
			7, -- 1947
			9, -- 1947
			15, -- 1947
			math.floor(188 * appear + 0.5) -- 1947
		) -- 1947
	) -- 1947
	uiArt:tryPlace( -- 1948
		"ink_frame_mask", -- 1948
		"rg_led_sh", -- 1948
		cx, -- 1948
		midY - 6, -- 1948
		pageW + 52, -- 1948
		pageH + 46, -- 1948
		{ -- 1948
			color = toColor(PALETTE.voidDark), -- 1949
			opacity = 0.84 * appear, -- 1949
			layer = -1 -- 1949
		} -- 1949
	) -- 1949
	if not uiArt:tryPlace( -- 1949
		"ink_song_paper", -- 1951
		"rg_led_paper", -- 1951
		cx, -- 1951
		midY, -- 1951
		pageW, -- 1951
		pageH, -- 1951
		{opacity = 0.98 * appear, layer = 1} -- 1951
	) then -- 1951
		uiDraw:drawRect( -- 1952
			Rect(px, py, pageW, pageH), -- 1952
			toColor(PALETTE.xuanPaper, 248 * appear), -- 1952
			1, -- 1952
			toColor(PALETTE.silkDim, 180 * appear) -- 1952
		) -- 1952
	end -- 1952
	fillRadialGlow( -- 1954
		uiGlow, -- 1954
		cx, -- 1954
		midY + 36, -- 1954
		260, -- 1954
		140, -- 1954
		Color( -- 1954
			236, -- 1954
			224, -- 1954
			202, -- 1954
			math.floor(16 * appear + 0.5) -- 1954
		), -- 1954
		Color(236, 224, 202, 0), -- 1954
		14 -- 1954
	) -- 1954
	local inX = px + 36 -- 1957
	local inY = py + 28 -- 1958
	local inW = pageW - 72 -- 1959
	local inH = pageH - 56 -- 1960
	local redSilk = toColor(PALETTE.rouge, 118 * appear) -- 1961
	local redFaint = toColor(PALETTE.rouge, 56 * appear) -- 1962
	uiInkDraw:drawRect( -- 1963
		Rect(inX, inY, inW, inH), -- 1963
		Color(0, 0, 0, 0), -- 1963
		0.95, -- 1963
		redSilk -- 1963
	) -- 1963
	uiInkDraw:drawRect( -- 1964
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 1964
		Color(0, 0, 0, 0), -- 1964
		0.55, -- 1964
		redFaint -- 1964
	) -- 1964
	local headY = inY + inH - 26 -- 1967
	local routeZh = rg.routeTag == "drygoods" and " · 布行暗渡" or (rg.routeTag == "outer" and " · 外檐强行" or "") -- 1968
	ctx.texts:put( -- 1969
		"lg", -- 1969
		"行军札记", -- 1969
		inX + 18, -- 1969
		headY, -- 1969
		toColor(PALETTE.xuanInk), -- 1969
		0, -- 1969
		0.5, -- 1969
		"Left", -- 1969
		3, -- 1969
		0.96 * appear, -- 1969
		0 -- 1969
	) -- 1969
	local metaInfo = ((("筹号 " .. tostring(rg.seed)) .. "  ·  用时 ") .. mmss(rg.ticks)) .. routeZh -- 1970
	ctx.texts:put( -- 1971
		"xs", -- 1971
		metaInfo, -- 1971
		inX + 158, -- 1971
		headY - 2, -- 1971
		toColor(PALETTE.xuanInkSub), -- 1971
		0, -- 1971
		0.5, -- 1971
		"Left", -- 1971
		1, -- 1971
		0.88 * appear, -- 1971
		0 -- 1971
	) -- 1971
	local ledgerCloseTouch = ctx.input:isTouchMode() -- 1974
	local closeW = ledgerCloseTouch and 104 or 76 -- 1975
	local closeH = ledgerCloseTouch and 38 or 26 -- 1976
	local closeRect = Rect(inX + inW - closeW - 14, headY - closeH * 0.5, closeW, closeH) -- 1977
	self.ledgerCloseBox = closeRect -- 1978
	local ledPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1979
	local closeHot = not ctx.input:isTouchMode() and (ctx.input.uiInside or ctx.input.inside) and closeRect:containsPoint(ledPtr) -- 1980
	uiInkDraw:drawRect( -- 1981
		closeRect, -- 1981
		Color( -- 1981
			168, -- 1981
			46, -- 1981
			44, -- 1981
			math.floor((closeHot and 64 or 28) * appear + 0.5) -- 1981
		), -- 1981
		closeHot and 1.3 or 0.9, -- 1981
		toColor(PALETTE.rouge, (closeHot and 235 or 185) * appear) -- 1981
	) -- 1981
	ctx.texts:put( -- 1982
		"xs", -- 1982
		"合卷", -- 1982
		closeRect.x + closeW * 0.5, -- 1982
		headY, -- 1982
		toColor(PALETTE.rouge), -- 1982
		0.5, -- 1982
		0.5, -- 1982
		"Center", -- 1982
		1.4, -- 1982
		(closeHot and 1 or 0.92) * appear, -- 1982
		0 -- 1982
	) -- 1982
	uiInkDraw:drawSegment( -- 1983
		Vec2(inX + 12, headY - 20), -- 1983
		Vec2(inX + inW - 12, headY - 20), -- 1983
		0.85, -- 1983
		redSilk -- 1983
	) -- 1983
	local foldX = inX + inW * 0.48 -- 1986
	uiInkDraw:drawSegment( -- 1987
		Vec2(foldX - 3, inY + 12), -- 1987
		Vec2(foldX - 3, headY - 26), -- 1987
		0.65, -- 1987
		redFaint -- 1987
	) -- 1987
	uiInkDraw:drawSegment( -- 1988
		Vec2(foldX + 3, inY + 12), -- 1988
		Vec2(foldX + 3, headY - 26), -- 1988
		0.65, -- 1988
		redFaint -- 1988
	) -- 1988
	local leftX = inX + 18 -- 1991
	local leftW = foldX - leftX - 18 -- 1992
	local secTopY = headY - 40 -- 1993
	ctx.texts:put( -- 1994
		"sm", -- 1994
		"此行舆图与兵备", -- 1994
		leftX, -- 1994
		secTopY, -- 1994
		toColor(PALETTE.rouge), -- 1994
		0, -- 1994
		0.5, -- 1994
		"Left", -- 1994
		1.6, -- 1994
		0.92 * appear, -- 1994
		0 -- 1994
	) -- 1994
	local stY = secTopY - 34 -- 1997
	local stages = rg.stages -- 1998
	if #stages > 0 then -- 1998
		local sx0 = leftX + 14 -- 2000
		local sx1 = leftX + leftW - 14 -- 2001
		local step = #stages > 1 and (sx1 - sx0) / (#stages - 1) or 0 -- 2002
		uiInkDraw:drawSegment( -- 2003
			Vec2(sx0, stY), -- 2003
			Vec2(sx1, stY), -- 2003
			0.9, -- 2003
			toColor(PALETTE.xuanInkSub, 130 * appear) -- 2003
		) -- 2003
		local si = 0 -- 2004
		do -- 2004
			si = 0 -- 2005
			while si < #stages do -- 2005
				local st = stages[si + 1] -- 2006
				local nx = sx0 + si * step -- 2007
				if st.current then -- 2007
					drawDiamond( -- 2009
						uiInkDraw, -- 2009
						nx, -- 2009
						stY, -- 2009
						5.5, -- 2009
						5.5, -- 2009
						toColor(PALETTE.rouge, 235 * appear) -- 2009
					) -- 2009
				elseif st.cleared then -- 2009
					drawDiamond( -- 2011
						uiInkDraw, -- 2011
						nx, -- 2011
						stY, -- 2011
						4.5, -- 2011
						4.5, -- 2011
						toColor(PALETTE.xuanInk, 210 * appear) -- 2011
					) -- 2011
				else -- 2011
					drawDiamond( -- 2013
						uiInkDraw, -- 2013
						nx, -- 2013
						stY, -- 2013
						4, -- 2013
						4, -- 2013
						Color(232, 227, 216, 255), -- 2013
						0.9, -- 2013
						toColor(PALETTE.xuanInkSub, 150 * appear) -- 2013
					) -- 2013
				end -- 2013
				ctx.texts:put( -- 2015
					"xs", -- 2015
					st.label, -- 2015
					nx, -- 2015
					stY - 18, -- 2015
					toColor(st.current and PALETTE.rouge or PALETTE.xuanInk), -- 2015
					0.5, -- 2015
					0.5, -- 2015
					"Center", -- 2015
					0.2, -- 2015
					(st.current and 0.98 or 0.78) * appear, -- 2015
					0 -- 2015
				) -- 2015
				si = si + 1 -- 2005
			end -- 2005
		end -- 2005
	end -- 2005
	local gunBoxY = stY - 142 -- 2020
	local gunBoxH = 104 -- 2021
	local wMeta = weaponMetaOf(rg.equippedWeapon) -- 2022
	uiInkDraw:drawRect( -- 2023
		Rect(leftX, gunBoxY, leftW, gunBoxH), -- 2023
		Color( -- 2023
			32, -- 2023
			30, -- 2023
			32, -- 2023
			math.floor(14 * appear + 0.5) -- 2023
		), -- 2023
		0.85, -- 2023
		redFaint -- 2023
	) -- 2023
	ctx.texts:put( -- 2024
		"sm", -- 2024
		wMeta.name, -- 2024
		leftX + 12, -- 2024
		gunBoxY + gunBoxH - 20, -- 2024
		toColor(PALETTE.xuanInk), -- 2024
		0, -- 2024
		0.5, -- 2024
		"Left", -- 2024
		1.2, -- 2024
		0.96 * appear, -- 2024
		0 -- 2024
	) -- 2024
	ctx.texts:put( -- 2025
		"xs", -- 2025
		(((("装填 " .. tostring(rg.reloadTicksNow)) .. " 拍  ·  体力 ") .. tostring(rg.hp)) .. "/") .. tostring(rg.maxHp), -- 2025
		leftX + 12, -- 2025
		gunBoxY + gunBoxH - 44, -- 2025
		toColor(PALETTE.xuanInkSub), -- 2025
		0, -- 2025
		0.5, -- 2025
		"Left", -- 2025
		0.4, -- 2025
		0.88 * appear, -- 2025
		0 -- 2025
	) -- 2025
	ctx.texts:put( -- 2026
		"xs", -- 2026
		wMeta.desc, -- 2026
		leftX + 12, -- 2026
		gunBoxY + 26, -- 2026
		toColor(PALETTE.xuanInkSub), -- 2026
		0, -- 2026
		0.5, -- 2026
		"Left", -- 2026
		0.2, -- 2026
		0.82 * appear, -- 2026
		0 -- 2026
	) -- 2026
	local gridCx = leftX + leftW - 44 -- 2029
	local gridCy = gunBoxY + gunBoxH * 0.5 -- 2030
	local gStep = 22 -- 2031
	local gi = 0 -- 2032
	do -- 2032
		gi = 0 -- 2033
		while gi < #RELOAD_GRID do -- 2033
			local node = RELOAD_GRID[gi + 1] -- 2034
			local gx = gridCx + (node.col - 1) * gStep -- 2035
			local gy = gridCy + (node.row - 1) * gStep -- 2036
			local isEnhanced = wMeta.effect == "light" and node.kind == "lamp" or wMeta.effect == "echo" and node.kind == "bell" -- 2037
			if node.kind == "lamp" or node.kind == "bell" then -- 2037
				drawReloadPatternGlyph( -- 2040
					uiInkDraw, -- 2041
					gx, -- 2042
					gy, -- 2043
					isEnhanced and 8 or 6.2, -- 2044
					node.kind == "lamp" and "light" or "echo", -- 2045
					isEnhanced and PALETTE.rouge or PALETTE.xuanInkSub, -- 2046
					(isEnhanced and 0.96 or 0.55) * appear -- 2047
				) -- 2047
			else -- 2047
				uiInkDraw:drawDot( -- 2050
					Vec2(gx, gy), -- 2050
					(node.kind == "start" or node.kind == "target") and 3 or 2, -- 2050
					toColor(PALETTE.xuanInkSub, 150 * appear) -- 2050
				) -- 2050
			end -- 2050
			gi = gi + 1 -- 2033
		end -- 2033
	end -- 2033
	local invTitleY = gunBoxY - 22 -- 2055
	ctx.texts:put( -- 2056
		"xs", -- 2056
		"随身战备清点", -- 2056
		leftX, -- 2056
		invTitleY, -- 2056
		toColor(PALETTE.rouge), -- 2056
		0, -- 2056
		0.5, -- 2056
		"Left", -- 2056
		1.2, -- 2056
		0.88 * appear, -- 2056
		0 -- 2056
	) -- 2056
	local drawnInv = 0 -- 2057
	local ii = 0 -- 2058
	do -- 2058
		ii = 0 -- 2059
		while ii < #PICKUP_ORDER do -- 2059
			do -- 2059
				local k = PICKUP_ORDER[ii + 1] -- 2060
				local cnt = rg.supplies[k] or 0 -- 2061
				if cnt <= 0 then -- 2061
					goto __continue272 -- 2063
				end -- 2063
				local col = drawnInv % 2 -- 2065
				local row = math.floor(drawnInv / 2) -- 2066
				if row >= 3 then -- 2066
					break -- 2068
				end -- 2068
				local ix = leftX + col * (leftW * 0.5) -- 2070
				local iy = invTitleY - 26 - row * 28 -- 2071
				local pm = pickupMetaOf(k) -- 2072
				drawPickupGlyph( -- 2073
					uiInkDraw, -- 2073
					ix + 10, -- 2073
					iy, -- 2073
					7.2, -- 2073
					k, -- 2073
					0.92 * appear, -- 2073
					PALETTE.xuanInk -- 2073
				) -- 2073
				ctx.texts:put( -- 2074
					"xs", -- 2074
					(pm.name .. " ×") .. tostring(cnt), -- 2074
					ix + 24, -- 2074
					iy, -- 2074
					toColor(PALETTE.xuanInk), -- 2074
					0, -- 2074
					0.5, -- 2074
					"Left", -- 2074
					0.4, -- 2074
					0.9 * appear, -- 2074
					0 -- 2074
				) -- 2074
				drawnInv = drawnInv + 1 -- 2075
			end -- 2075
			::__continue272:: -- 2075
			ii = ii + 1 -- 2059
		end -- 2059
	end -- 2059
	if drawnInv == 0 then -- 2059
		ctx.texts:put( -- 2078
			"xs", -- 2078
			"行囊尚空，沿途可拾筹材与战备。", -- 2078
			leftX, -- 2078
			invTitleY - 28, -- 2078
			toColor(PALETTE.xuanInkSub), -- 2078
			0, -- 2078
			0.5, -- 2078
			"Left", -- 2078
			0.6, -- 2078
			0.78 * appear, -- 2078
			0 -- 2078
		) -- 2078
	end -- 2078
	local rightX = foldX + 20 -- 2082
	local rightW = inX + inW - rightX - 18 -- 2083
	ctx.texts:put( -- 2084
		"sm", -- 2084
		"已习本领谱", -- 2084
		rightX, -- 2084
		secTopY, -- 2084
		toColor(PALETTE.rouge), -- 2084
		0, -- 2084
		0.5, -- 2084
		"Left", -- 2084
		1.6, -- 2084
		0.92 * appear, -- 2084
		0 -- 2084
	) -- 2084
	local learned = {} -- 2086
	for k in pairs(rg.ranks) do -- 2087
		if (rg.ranks[k] or 0) > 0 then -- 2087
			learned[#learned + 1] = k -- 2089
		end -- 2089
	end -- 2089
	if #learned == 0 then -- 2089
		ctx.texts:put( -- 2093
			"sm", -- 2093
			"尚未择筹 · 途中整备可习军筹", -- 2093
			rightX, -- 2093
			secTopY - 56, -- 2093
			toColor(PALETTE.xuanInkSub), -- 2093
			0, -- 2093
			0.5, -- 2093
			"Left", -- 2093
			0.8, -- 2093
			0.82 * appear, -- 2093
			0 -- 2093
		) -- 2093
	else -- 2093
		local li = 0 -- 2095
		do -- 2095
			li = 0 -- 2096
			while li < #learned and li < 5 do -- 2096
				local tid = learned[li + 1] -- 2097
				local rank = rg.ranks[tid] or 1 -- 2098
				local meta = resolveTalentVisual(tid, rg) -- 2099
				local rowY = secTopY - 46 - li * 56 -- 2100
				uiInkDraw:drawRect( -- 2101
					Rect(rightX, rowY - 22, rightW, 46), -- 2101
					Color( -- 2101
						32, -- 2101
						30, -- 2101
						32, -- 2101
						math.floor(12 * appear + 0.5) -- 2101
					), -- 2101
					0.75, -- 2101
					redFaint -- 2101
				) -- 2101
				drawTalentGlyph( -- 2102
					uiInkDraw, -- 2102
					rightX + 24, -- 2102
					rowY + 1, -- 2102
					13, -- 2102
					tid, -- 2102
					PALETTE.xuanInk, -- 2102
					0.92 * appear, -- 2102
					PALETTE.rouge -- 2102
				) -- 2102
				ctx.texts:put( -- 2103
					"sm", -- 2103
					((meta.title .. " · ") .. rankChinese(rank)) .. "阶", -- 2103
					rightX + 48, -- 2103
					rowY + 10, -- 2103
					toColor(PALETTE.xuanInk), -- 2103
					0, -- 2103
					0.5, -- 2103
					"Left", -- 2103
					1, -- 2103
					0.96 * appear, -- 2103
					0 -- 2103
				) -- 2103
				ctx.texts:put( -- 2104
					"xs", -- 2104
					meta:ledgerLine(rg, rank), -- 2104
					rightX + 48, -- 2104
					rowY - 10, -- 2104
					toColor(PALETTE.xuanInkSub), -- 2104
					0, -- 2104
					0.5, -- 2104
					"Left", -- 2104
					0.4, -- 2104
					0.88 * appear, -- 2104
					0 -- 2104
				) -- 2104
				li = li + 1 -- 2096
			end -- 2096
		end -- 2096
	end -- 2096
	local march = deriveMarchTitle(rg) -- 2109
	local footY = inY + 46 -- 2110
	uiInkDraw:drawSegment( -- 2111
		Vec2(rightX, footY + 36), -- 2111
		Vec2(rightX + rightW, footY + 36), -- 2111
		0.7, -- 2111
		redFaint -- 2111
	) -- 2111
	ctx.texts:put( -- 2112
		"xs", -- 2112
		"此行雅号", -- 2112
		rightX, -- 2112
		footY + 20, -- 2112
		toColor(PALETTE.xuanInkSub), -- 2112
		0, -- 2112
		0.5, -- 2112
		"Left", -- 2112
		1.4, -- 2112
		0.82 * appear, -- 2112
		0 -- 2112
	) -- 2112
	ctx.texts:put( -- 2113
		"md", -- 2113
		("「" .. march.title) .. "」", -- 2113
		rightX - 4, -- 2113
		footY - 2, -- 2113
		toColor(PALETTE.xuanInk), -- 2113
		0, -- 2113
		0.5, -- 2113
		"Left", -- 2113
		2.2, -- 2113
		0.96 * appear, -- 2113
		0 -- 2113
	) -- 2113
	ctx.texts:put( -- 2114
		"xs", -- 2114
		march.subtitle, -- 2114
		rightX + 4, -- 2114
		footY - 24, -- 2114
		toColor(PALETTE.xuanInkSub), -- 2114
		0, -- 2114
		0.5, -- 2114
		"Left", -- 2114
		0.8, -- 2114
		0.86 * appear, -- 2114
		0 -- 2114
	) -- 2114
	drawLoneSeal( -- 2115
		uiInkDraw, -- 2116
		uiArt, -- 2117
		ctx.texts, -- 2118
		"rg_ledger_seal", -- 2119
		rightX + rightW - 22, -- 2120
		footY + 2, -- 2121
		24, -- 2122
		46, -- 2123
		march.sealTop, -- 2124
		march.sealBot, -- 2125
		PALETTE.sealRed, -- 2126
		PALETTE.sealText, -- 2127
		0.94 * appear, -- 2128
		5 -- 2129
	) -- 2129
end -- 1928
return ____exports -- 1928