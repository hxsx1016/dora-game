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
	if touchMode == nil then -- 150
		touchMode = false -- 150
	end -- 150
	if safeTop == nil then -- 151
		safeTop = 0 -- 151
	end -- 151
	local out = {} -- 153
	if count <= 0 then -- 154
		return out -- 155
	end -- 155
	if expanded then -- 157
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
	if roomKey == "escort1" or roomKey == "s1-crossroad" then -- 186
		return "壹" -- 186
	end -- 186
	if roomKey == "escort2" or roomKey == "s2-drygoods" then -- 187
		return "贰" -- 187
	end -- 187
	if roomKey == "escort3" or roomKey == "s3-archway" then -- 188
		return "叁" -- 188
	end -- 188
	if roomKey == "escort4" or roomKey == "c1-yard" then -- 189
		return "肆" -- 189
	end -- 189
	if roomKey == "escort5" or roomKey == "c2-granary" then -- 190
		return "伍" -- 190
	end -- 190
	return "壹" -- 191
end -- 185
local function stageReadableName(roomKey) -- 194
	if roomKey == "escort1" then -- 195
		return "城外巷路 · 第一段" -- 195
	end -- 195
	if roomKey == "escort2" then -- 196
		return "粮棚取材 · 第二段" -- 196
	end -- 196
	if roomKey == "escort3" then -- 197
		return "山腰工台 · 第三段" -- 197
	end -- 197
	if roomKey == "escort4" then -- 198
		return "夜山窄道 · 第四段" -- 198
	end -- 198
	if roomKey == "escort5" then -- 199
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
function RoguelikeUiPlugin.prototype.isModalOverlayActive(self) -- 306
	return self.ledgerOpen or self.deathRecapT > 0.05 -- 307
end -- 306
function RoguelikeUiPlugin.prototype.isSuppressingRoomBanner(self) -- 311
	return self.ledgerOpen or self.deathRecapT > 0.05 or self.drawerState == "expanded" or self.drawerState == "sealing" or self.segmentBannerT > 0.05 -- 312
end -- 311
function RoguelikeUiPlugin.prototype.openLedger(self) -- 319
	self.ledgerOpen = true -- 320
	self.ledgerAnimT = 0 -- 321
end -- 319
function RoguelikeUiPlugin.prototype.closeLedger(self) -- 324
	self.ledgerOpen = false -- 325
end -- 324
function RoguelikeUiPlugin.prototype.toggleLedger(self) -- 328
	if self.ledgerOpen then -- 329
		self:closeLedger() -- 330
	else -- 330
		self:openLedger() -- 332
	end -- 332
end -- 328
function RoguelikeUiPlugin.prototype.setCompact(self, compact) -- 336
	self.manualCompact = compact -- 337
	if #self.lastOffers > 0 and self.sealAnim == nil then -- 338
		self.drawerState = compact and "compact" or "expanded" -- 339
		if not compact then -- 340
			self.expandAnimT = 0 -- 341
			self.staggerTime = 0 -- 342
		end -- 342
	end -- 342
end -- 336
function RoguelikeUiPlugin.prototype.triggerTestDeathRecap(self, roomKey, ranks, weapon) -- 348
	if weapon == nil then -- 348
		weapon = "standard_gun" -- 348
	end -- 348
	self:showDeathRecap(roomKey, ranks, weapon, 0) -- 349
end -- 348
function RoguelikeUiPlugin.prototype.showDeathRecap(self, roomKey, ranks, weapon, seed) -- 352
	local total = 0 -- 353
	local copy = {} -- 354
	for k in pairs(ranks) do -- 355
		if ranks[k] > 0 then -- 356
			copy[k] = ranks[k] -- 357
			total = total + ranks[k] -- 358
		end -- 358
	end -- 358
	self.deathRecapSnap = { -- 361
		roomKey = roomKey, -- 362
		stageName = stageReadableName(roomKey), -- 363
		ranks = copy, -- 364
		totalRanks = total, -- 365
		weaponId = weapon, -- 366
		seed = seed -- 367
	} -- 367
	self.deathRecapT = DEATH_RECAP_DURATION -- 369
end -- 352
function RoguelikeUiPlugin.prototype.triggerTestSegmentBanner(self, roomKey, nextKey) -- 373
	if nextKey == nil then -- 373
		nextKey = "" -- 373
	end -- 373
	self.segmentBannerHeadline = stageOrderNumeral(roomKey) .. "程告破" -- 374
	self.segmentBannerSub = nextKey ~= "" and "渐近北塔 · 前往" .. themeOf(nextKey).shortNameZh or "渐近北塔 · 筹策犹在" -- 375
	self.segmentBannerT = SEGMENT_BANNER_DURATION -- 376
end -- 373
function RoguelikeUiPlugin.prototype.getTalentCardRects(self, uiW, uiH, count, touchMode, safeTop) -- 380
	if touchMode == nil then -- 384
		touchMode = false -- 384
	end -- 384
	if safeTop == nil then -- 385
		safeTop = 0 -- 385
	end -- 385
	if not self:canPickTalent() then -- 387
		return {} -- 387
	end -- 387
	local useExpanded = self.drawerState ~= "compact" -- 388
	return ____exports.computeRoguelikeCardRects( -- 389
		uiW, -- 389
		uiH, -- 389
		count, -- 389
		useExpanded, -- 389
		touchMode, -- 389
		safeTop -- 389
	) -- 389
end -- 380
function RoguelikeUiPlugin.prototype.getLedgerButtonRect(self) -- 392
	return self.ledgerButtonBox -- 393
end -- 392
function RoguelikeUiPlugin.prototype.getExpandToggleRect(self) -- 396
	return self.expandToggleBox -- 397
end -- 396
function RoguelikeUiPlugin.prototype.getState(self) -- 400
	return { -- 401
		drawerState = self.drawerState, -- 402
		offers = __TS__ArraySlice(self.lastOffers), -- 403
		focusedSlot = self.focusedSlot, -- 404
		focusTimeScale = self.focusScale, -- 405
		ledgerOpen = self.ledgerOpen, -- 406
		sealingActive = self.drawerState == "sealing", -- 407
		absorbingActive = self.drawerState == "absorbing", -- 408
		segmentBannerActive = self.segmentBannerT > 0.01, -- 409
		deathRecapActive = self.deathRecapT > 0.01, -- 410
		deathRecapRoom = self.deathRecapSnap ~= nil and self.deathRecapSnap.roomKey or "", -- 411
		deathRecapCount = self.deathRecapSnap ~= nil and self.deathRecapSnap.totalRanks or 0, -- 412
		marchTitle = self.lastMarchTitle, -- 413
		suppliesShown = __TS__ArraySlice(self.lastSuppliesShown), -- 414
		activeGuardArc = self.lastGuardArcActive, -- 415
		activeReloadArc = self.lastReloadArcActive, -- 416
		activeCraftRing = self.lastCraftRingActive, -- 417
		lastCardBoxes = __TS__ArraySlice(self.lastCardBoxes), -- 418
		ledgerButtonBox = self.ledgerButtonBox, -- 419
		expandToggleBox = self.expandToggleBox -- 420
	} -- 420
end -- 400
function RoguelikeUiPlugin.prototype.onBindPlay(self, _p, view) -- 424
	self.deathRecapSnap = nil -- 425
	self.deathRecapT = 0 -- 426
	self.deathSelected = 0 -- 427
	local rg = view.roguelike -- 428
	self.manualCompact = false -- 429
	self.expandAnimT = 0 -- 430
	self.staggerTime = 0 -- 431
	self.idleSinceMove = 0 -- 432
	self.hoverSlot = -1 -- 433
	self.focusedSlot = 0 -- 434
	self.cardLiftT = {0, 0, 0} -- 435
	self.sealAnim = nil -- 436
	self.ledgerOpen = false -- 437
	self.ledgerAnimT = 0 -- 438
	self.pickupBounceMap = {} -- 439
	self.pickupShakeMap = {} -- 440
	self.pickupPops = {} -- 441
	self.crestPulseMap = {} -- 442
	self.hpBarPulseT = 0 -- 443
	self.xiaomanRippleT = 0 -- 444
	self.lastOffers = __TS__ArraySlice(rg.offers) -- 445
	self.lastRanks = {} -- 446
	for k in pairs(rg.ranks) do -- 447
		self.lastRanks[k] = rg.ranks[k] -- 448
	end -- 448
	self.drawerState = #rg.offers > 0 and "expanded" or "hidden" -- 450
	self.focusScale = 1 -- 451
	if self.contract ~= nil then -- 452
		self.contract:setFocusTimeScale(1) -- 453
	end -- 453
	self:resetInputEdges() -- 455
end -- 424
function RoguelikeUiPlugin.prototype.resetInputEdges(self) -- 459
end -- 459
function RoguelikeUiPlugin.prototype.startSealAnimation(self, talentId, ctx) -- 463
	local pickedSlot = __TS__ArrayIndexOf(self.lastOffers, talentId) -- 464
	if pickedSlot < 0 then -- 465
		pickedSlot = clamp( -- 466
			self.focusedSlot, -- 466
			0, -- 466
			math.max(0, #self.lastOffers - 1) -- 466
		) -- 466
	end -- 466
	local boxes = #self.lastCardBoxes > 0 and __TS__ArraySlice(self.lastCardBoxes) or ____exports.computeRoguelikeCardRects( -- 468
		ctx.uiW, -- 471
		ctx.uiH, -- 472
		math.max(1, #self.lastOffers), -- 473
		self.drawerState ~= "compact", -- 474
		ctx.input:isTouchMode(), -- 475
		(ctx.safeUi or ZERO_SAFE_INSETS).top -- 476
	) -- 476
	local pickedBox = boxes[pickedSlot + 1] or Rect(ctx.uiW * 0.5 - 100, ctx.uiH * 0.5 - 60, 200, 120) -- 478
	local meta = resolveTalentVisual(talentId, ctx.view.roguelike) -- 479
	self.sealAnim = { -- 480
		talentId = talentId, -- 481
		pickedSlot = pickedSlot, -- 482
		pickedBox = pickedBox, -- 483
		allBoxes = boxes, -- 484
		allOffers = __TS__ArraySlice(self.lastOffers), -- 485
		elapsed = 0, -- 486
		sealDuration = SEAL_DURATION, -- 487
		absorbDuration = ABSORB_DURATION, -- 488
		targetKind = meta.absorbTarget, -- 489
		fromExpanded = self.drawerState ~= "compact", -- 490
		arrivedPulsed = false -- 491
	} -- 491
	self.drawerState = "sealing" -- 493
	self.hoverSlot = -1 -- 494
	ctx.input:vibrate(0.024) -- 495
	if ctx.view.backCarry.active then -- 496
		self.xiaomanRippleT = 0.78 -- 497
	end -- 497
end -- 463
function RoguelikeUiPlugin.prototype.detectPickedTalentFromRankDiff(self, nowRanks) -- 501
	for k in pairs(nowRanks) do -- 502
		if (nowRanks[k] or 0) > (self.lastRanks[k] or 0) then -- 503
			return k -- 504
		end -- 504
	end -- 504
	return self.lastOffers[clamp( -- 507
		self.focusedSlot, -- 507
		0, -- 507
		math.max(0, #self.lastOffers - 1) -- 507
	) + 1] or "" -- 507
end -- 501
function RoguelikeUiPlugin.prototype.update(self, ctx) -- 510
	local rg = ctx.view.roguelike -- 511
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 512
	local touchMode = ctx.input:isTouchMode() -- 513
	self.lastUiW = ctx.uiW -- 514
	self.lastUiH = ctx.uiH -- 515
	self.lastTouchMode = touchMode -- 516
	self.lastSafeTop = safe.top -- 517
	self.lastMarchTitle = deriveMarchTitle(rg).title -- 518
	if ctx.paused then -- 521
		self:resetInputEdges() -- 522
		return -- 523
	end -- 523
	local udt = math.max(0, ctx.uiDt) -- 526
	self.animTime = self.animTime + udt -- 527
	if ctx.events.segmentDone and ctx.events.segmentKey ~= "" then -- 530
		self.segmentBannerHeadline = stageOrderNumeral(ctx.events.segmentKey) .. "程告破" -- 531
		self.segmentBannerSub = ctx.events.segmentNext ~= "" and "渐近北塔 · 前往" .. themeOf(ctx.events.segmentNext).shortNameZh or "渐近北塔 · 筹策犹在" -- 532
		self.segmentBannerT = SEGMENT_BANNER_DURATION -- 535
	end -- 535
	local summary = ctx.p.escortSummary -- 538
	if ctx.p.escortFailed and summary and self.deathRecapSnap == nil then -- 539
		self:showDeathRecap(summary.roomKey, summary.ranks, summary.equippedWeapon, summary.seed) -- 540
		self:closeLedger() -- 541
	end -- 541
	local fallen = ctx.events.fallenBuild -- 543
	if ctx.events.campaignFailedReset and fallen ~= nil then -- 544
		self:showDeathRecap(ctx.events.campaignFailedRoom, fallen.ranks, fallen.weaponId, fallen.seed) -- 545
		self:closeLedger() -- 546
	end -- 546
	if ctx.events.pickupTaken and ctx.events.pickupKind ~= "" then -- 549
		self.pickupBounceMap[ctx.events.pickupKind] = 0.52 -- 550
		local ____self_pickupPops_0 = self.pickupPops -- 551
		____self_pickupPops_0[#____self_pickupPops_0 + 1] = {kind = ctx.events.pickupKind, timer = 0.72, maxTimer = 0.72} -- 551
		if #self.pickupPops > 6 then -- 552
			table.remove(self.pickupPops, 1) -- 553
		end -- 553
	end -- 553
	if ctx.events.pickupRejected and ctx.events.pickupRejectedKind ~= "" then -- 556
		self.pickupShakeMap[ctx.events.pickupRejectedKind] = 0.42 -- 557
	end -- 557
	if self.segmentBannerT > 0 then -- 561
		self.segmentBannerT = math.max(0, self.segmentBannerT - udt) -- 562
	end -- 562
	if self.hpBarPulseT > 0 then -- 564
		self.hpBarPulseT = math.max(0, self.hpBarPulseT - udt) -- 565
	end -- 565
	if self.xiaomanRippleT > 0 then -- 567
		self.xiaomanRippleT = math.max(0, self.xiaomanRippleT - udt) -- 568
	end -- 568
	for k in pairs(self.crestPulseMap) do -- 570
		if self.crestPulseMap[k] > 0 then -- 571
			self.crestPulseMap[k] = math.max(0, self.crestPulseMap[k] - udt) -- 572
		end -- 572
	end -- 572
	for k in pairs(self.pickupBounceMap) do -- 575
		if self.pickupBounceMap[k] > 0 then -- 576
			self.pickupBounceMap[k] = math.max(0, self.pickupBounceMap[k] - udt) -- 577
		end -- 577
	end -- 577
	for k in pairs(self.pickupShakeMap) do -- 580
		if self.pickupShakeMap[k] > 0 then -- 581
			self.pickupShakeMap[k] = math.max(0, self.pickupShakeMap[k] - udt) -- 582
		end -- 582
	end -- 582
	local pi = 0 -- 585
	local pw = 0 -- 586
	do -- 586
		pi = 0 -- 587
		while pi < #self.pickupPops do -- 587
			local pop = self.pickupPops[pi + 1] -- 588
			pop.timer = pop.timer - udt -- 589
			if pop.timer > 0 then -- 590
				self.pickupPops[pw + 1] = pop -- 591
				pw = pw + 1 -- 592
			end -- 592
			pi = pi + 1 -- 587
		end -- 587
	end -- 587
	__TS__ArraySetLength(self.pickupPops, pw) -- 595
	if self.deathRecapT > 0 then -- 598
		local elapsedRecap = DEATH_RECAP_DURATION - self.deathRecapT -- 599
		local wantSkip = elapsedRecap > 0.25 and (math.abs(ctx.input.moveX) > 0.2 or ctx.input.uiPressed or ctx.input.fire.pressed or ctx.input.interact.pressed or ctx.input.navConfirm) -- 600
		self.deathRecapT = math.max(ctx.p.escortFailed and 0.5 or 0, self.deathRecapT - udt * (wantSkip and 4.2 or 1)) -- 607
	end -- 607
	local hadOffers = #self.lastOffers > 0 -- 611
	local hasOffers = #rg.offers > 0 -- 612
	if ctx.events.talentPicked and ctx.events.talentPickedId ~= "" then -- 613
		self:startSealAnimation(ctx.events.talentPickedId, ctx) -- 614
	elseif hadOffers and not hasOffers and self.sealAnim == nil then -- 615
		local diffId = self:detectPickedTalentFromRankDiff(rg.ranks) -- 616
		if diffId ~= "" then -- 617
			self:startSealAnimation(diffId, ctx) -- 618
		end -- 618
	elseif not hadOffers and hasOffers then -- 620
		self.sealAnim = nil -- 622
		self.drawerState = "expanded" -- 623
		self.manualCompact = false -- 624
		self.expandAnimT = 0 -- 625
		self.staggerTime = 0 -- 626
		self.idleSinceMove = 0 -- 627
		self.hoverSlot = -1 -- 628
		self.cardLiftT = {} -- 629
		local ci = 0 -- 630
		do -- 630
			ci = 0 -- 631
			while ci < #rg.offers do -- 631
				local ____self_cardLiftT_1 = self.cardLiftT -- 632
				____self_cardLiftT_1[#____self_cardLiftT_1 + 1] = 0 -- 632
				ci = ci + 1 -- 631
			end -- 631
		end -- 631
		ctx.audio:playUi("ui:talent_appear", "assets/audio/ui/talent_appear.ogg", 0.68, 0.25) -- 634
	end -- 634
	if self.sealAnim ~= nil then -- 638
		local ____self_sealAnim_2, ____elapsed_3 = self.sealAnim, "elapsed" -- 639
		____self_sealAnim_2[____elapsed_3] = ____self_sealAnim_2[____elapsed_3] + udt -- 639
		local totalDur = self.sealAnim.sealDuration + self.sealAnim.absorbDuration -- 640
		if self.sealAnim.elapsed < self.sealAnim.sealDuration then -- 641
			self.drawerState = "sealing" -- 642
		elseif self.sealAnim.elapsed < totalDur then -- 643
			self.drawerState = "absorbing" -- 644
		else -- 644
			if not self.sealAnim.arrivedPulsed then -- 646
				self.sealAnim.arrivedPulsed = true -- 647
				self.crestPulseMap[self.sealAnim.talentId] = 0.72 -- 648
				if self.sealAnim.targetKind == "hp" then -- 649
					self.hpBarPulseT = 0.7 -- 650
				end -- 650
			end -- 650
			self.sealAnim = nil -- 653
			self.drawerState = hasOffers and (self.manualCompact and "compact" or "expanded") or "hidden" -- 654
		end -- 654
	elseif not hasOffers then -- 656
		self.drawerState = "hidden" -- 657
	end -- 657
	local modalBlocking = ctx.p.escortFailed or ctx.view.reloadSession.active or ctx.view.craftBench.active -- 661
	self:processLedgerAndCardInputs(ctx, rg, modalBlocking) -- 662
	if self.sealAnim == nil and hasOffers then -- 664
		local movingOrActing = math.abs(ctx.input.moveX) > 0.15 or math.abs(ctx.input.moveY) > 0.15 or ctx.input.jump.pressed or ctx.input.fire.pressed and self.hoverSlot < 0 or modalBlocking -- 665
		if self.drawerState == "expanded" then -- 670
			self.expandAnimT = math.min(1, self.expandAnimT + udt / 0.22) -- 671
			self.staggerTime = self.staggerTime + udt -- 672
			if movingOrActing then -- 673
				self.drawerState = "compact" -- 674
				self.idleSinceMove = 0 -- 675
			end -- 675
		elseif self.drawerState == "compact" then -- 677
			if movingOrActing or ctx.input.fire.held or self.ledgerOpen or self.deathRecapT > 0.05 then -- 678
				self.idleSinceMove = 0 -- 679
			elseif not self.manualCompact then -- 680
				self.idleSinceMove = self.idleSinceMove + udt -- 681
				if self.idleSinceMove >= AUTO_REEXPAND_IDLE_SEC then -- 682
					self.drawerState = "expanded" -- 683
					self.expandAnimT = 0 -- 684
					self.staggerTime = 0 -- 685
					self.idleSinceMove = 0 -- 686
				end -- 686
			end -- 686
		end -- 686
	end -- 686
	while #self.cardLiftT < #rg.offers do -- 693
		local ____self_cardLiftT_4 = self.cardLiftT -- 694
		____self_cardLiftT_4[#____self_cardLiftT_4 + 1] = 0 -- 694
	end -- 694
	local li = 0 -- 696
	do -- 696
		li = 0 -- 697
		while li < #rg.offers do -- 697
			local isHot = ctx.input.inputMode == "gamepad" and li == self.focusedSlot or ctx.input.inputMode ~= "gamepad" and li == self.hoverSlot -- 698
			local target = isHot and 1 or 0 -- 700
			local ____self_cardLiftT_5, ____temp_6 = self.cardLiftT, li + 1 -- 701
			____self_cardLiftT_5[____temp_6] = ____self_cardLiftT_5[____temp_6] + (target - self.cardLiftT[li + 1]) * math.min(1, udt * 14) -- 701
			li = li + 1 -- 697
		end -- 697
	end -- 697
	local wantSlowFocus = not modalBlocking and self.deathRecapT <= 0.05 and (self.ledgerOpen or self.drawerState == "expanded" and hasOffers) -- 705
	local targetScale = wantSlowFocus and EXPANDED_FOCUS_SCALE or 1 -- 708
	local speed = wantSlowFocus and 5.2 or 6 -- 709
	if self.focusScale < targetScale then -- 710
		self.focusScale = math.min(targetScale, self.focusScale + udt * speed) -- 711
	elseif self.focusScale > targetScale then -- 712
		self.focusScale = math.max(targetScale, self.focusScale - udt * speed) -- 713
	end -- 713
	if self.contract ~= nil then -- 715
		self.contract:setFocusTimeScale(self.focusScale) -- 716
	end -- 716
	if not ctx.view.reloadSession.active then -- 718
		ctx.audio:setWorldPlaySpeed(math.max( -- 719
			0.25, -- 719
			math.min(1, self.focusScale) -- 719
		)) -- 719
	end -- 719
	if self.ledgerOpen then -- 722
		self.ledgerAnimT = math.min(1, self.ledgerAnimT + udt / 0.2) -- 723
	end -- 723
	self.lastOffers = __TS__ArraySlice(rg.offers) -- 727
	self.lastRanks = {} -- 728
	for k in pairs(rg.ranks) do -- 729
		self.lastRanks[k] = rg.ranks[k] -- 730
	end -- 730
	if hasOffers then -- 732
		self.lastCardBoxes = self:getTalentCardRects( -- 733
			ctx.uiW, -- 733
			ctx.uiH, -- 733
			#rg.offers, -- 733
			touchMode, -- 733
			safe.top -- 733
		) -- 733
	else -- 733
		self.lastCardBoxes = {} -- 735
	end -- 735
end -- 510
function RoguelikeUiPlugin.prototype.processLedgerAndCardInputs(self, ctx, rg, modalBlocking) -- 739
	local touchMode = ctx.input:isTouchMode() -- 744
	local useUiPtr = ctx.input.uiInside or ctx.input.uiPressed or ctx.input.uiHeld -- 745
	local ptrX = (useUiPtr and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 746
	local ptrY = (useUiPtr and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 747
	local ____useUiPtr_7 -- 748
	if useUiPtr then -- 748
		____useUiPtr_7 = ctx.input.uiInside -- 748
	else -- 748
		____useUiPtr_7 = ctx.input.inside -- 748
	end -- 748
	local inside = ____useUiPtr_7 -- 748
	local ptr = Vec2(ptrX, ptrY) -- 749
	local leftClick = ctx.input.uiPressed or not touchMode and ctx.input.inputMode == "kbm" and ctx.input.fire.pressed -- 751
	local vPressed = ctx.input.ledgerTogglePressed -- 752
	local escPressed = ctx.input.pause.pressed -- 753
	local backPressed = ctx.input.craftCancel or ctx.input.navBack or not touchMode and ctx.input.uiRightPressed -- 754
	if ctx.input.touchZoneTap == "ledger:toggle" and rg.active and not modalBlocking then -- 757
		ctx.input.touchZoneTap = "" -- 758
		self:toggleLedgerWithSound(ctx) -- 759
		return -- 760
	end -- 760
	if ctx.input.touchZoneTap == "talent:toggle" and #rg.offers > 0 and not modalBlocking then -- 764
		ctx.input.touchZoneTap = "" -- 765
		local nextCompact = self.drawerState == "expanded" -- 766
		self:setCompact(nextCompact) -- 767
		ctx.p.talentModalActive = not nextCompact -- 768
		ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045) -- 769
		return -- 770
	end -- 770
	if vPressed and rg.active and not modalBlocking then -- 774
		self:toggleLedgerWithSound(ctx) -- 775
		return -- 776
	end -- 776
	if self.ledgerOpen then -- 779
		if modalBlocking or escPressed or backPressed then -- 780
			self.ledgerOpen = false -- 781
			ctx.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 782
			return -- 783
		end -- 783
		if leftClick and inside then -- 785
			if self.ledgerCloseBox:containsPoint(ptr) or not self.ledgerPanelBox:containsPoint(ptr) then -- 786
				self.ledgerOpen = false -- 787
				ctx.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 788
			end -- 788
		end -- 788
		return -- 791
	end -- 791
	if rg.active and not modalBlocking and leftClick and inside and self.ledgerButtonBox.width > 0 and self.ledgerButtonBox:containsPoint(ptr) then -- 795
		self:toggleLedgerWithSound(ctx) -- 797
		return -- 798
	end -- 798
	if #rg.offers > 0 and not modalBlocking and leftClick and inside and self.expandToggleBox.width > 0 and self.expandToggleBox:containsPoint(ptr) then -- 802
		local nextCompact = self.drawerState == "expanded" -- 804
		self:setCompact(nextCompact) -- 805
		ctx.p.talentModalActive = not nextCompact -- 806
		ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045) -- 807
		return -- 808
	end -- 808
	if #rg.offers > 0 and not modalBlocking and self.sealAnim == nil then -- 812
		if ctx.input.inputMode == "gamepad" then -- 813
			local hudSel = self.getHudSelected ~= nil and self.getHudSelected() or self.focusedSlot -- 814
			local clamped = clamp(hudSel, 0, #rg.offers - 1) -- 815
			if clamped ~= self.focusedSlot then -- 816
				self.focusedSlot = clamped -- 817
				ctx.audio:playUi("ui:talent_hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045) -- 818
			end -- 818
			self.hoverSlot = -1 -- 820
		elseif not touchMode and inside then -- 821
			local boxes = self:getTalentCardRects( -- 822
				ctx.uiW, -- 822
				ctx.uiH, -- 822
				#rg.offers, -- 822
				false, -- 822
				(ctx.safeUi or ZERO_SAFE_INSETS).top -- 822
			) -- 822
			local hit = -1 -- 823
			local i = 0 -- 824
			do -- 824
				i = 0 -- 825
				while i < #boxes do -- 825
					if boxes[i + 1]:containsPoint(ptr) then -- 826
						hit = i -- 827
						break -- 828
					end -- 828
					i = i + 1 -- 825
				end -- 825
			end -- 825
			if hit ~= self.hoverSlot then -- 831
				self.hoverSlot = hit -- 832
				if hit >= 0 then -- 833
					self.focusedSlot = hit -- 834
					if self.setHudSelected ~= nil then -- 835
						self.setHudSelected(hit) -- 836
					end -- 836
					ctx.audio:playUi("ui:talent_hover", "assets/audio/ui/menu_hover.ogg", 0.44, 0.045) -- 838
				end -- 838
			end -- 838
		else -- 838
			self.hoverSlot = -1 -- 842
		end -- 842
	else -- 842
		self.hoverSlot = -1 -- 845
	end -- 845
end -- 739
function RoguelikeUiPlugin.prototype.toggleLedgerWithSound(self, ctx) -- 849
	if self.ledgerOpen then -- 850
		self.ledgerOpen = false -- 851
		ctx.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08) -- 852
	else -- 852
		self.ledgerOpen = true -- 854
		self.ledgerAnimT = 0 -- 855
		ctx.audio:playUi("ui:ledger_open", "assets/audio/ui/pause_open.ogg", 0.56, 0.08) -- 856
	end -- 856
end -- 849
function RoguelikeUiPlugin.prototype.drawActorsOverlay(self, fgDraw, fgGlow, _worldArt, ctx) -- 862
	local p = ctx.p -- 868
	local rg = ctx.view.roguelike -- 869
	local cam = ctx.cam -- 870
	self.lastGuardArcActive = false -- 872
	self.lastReloadArcActive = false -- 873
	self.lastCraftRingActive = false -- 874
	if ctx.view.visualMode == "museum" then -- 876
		return -- 877
	end -- 877
	local bi = 0 -- 881
	do -- 881
		bi = 0 -- 882
		while bi < #p.boxes do -- 882
			do -- 882
				local b = p.boxes[bi + 1] -- 883
				if b.broken == true or b.hidden == true or b.id == nil then -- 884
					goto __continue146 -- 885
				end -- 885
				local ps = p.run.props[b.id] -- 887
				if ps == nil then -- 888
					goto __continue146 -- 889
				end -- 889
				local depth = b.depth ~= nil and (b.depth.min + b.depth.max) * 0.5 or 0 -- 891
				local x0 = cam:sx(b.x0) -- 892
				local x1 = cam:sx(b.x1) -- 893
				local y0 = cam:sy(b.y0, depth) -- 894
				local y1 = cam:sy(b.y1, depth) -- 895
				local bw = x1 - x0 -- 896
				local bh = y1 - y0 -- 897
				if bw <= 2 or bh <= 2 then -- 898
					goto __continue146 -- 899
				end -- 899
				if ps.wedge == true then -- 901
					local ww = math.max( -- 903
						6, -- 903
						cam:len(6.5) -- 903
					) -- 903
					local wh = math.max( -- 904
						7, -- 904
						cam:len(8) -- 904
					) -- 904
					fgDraw:drawPolygon( -- 905
						{ -- 905
							Vec2(x0 - ww * 0.7, y0), -- 906
							Vec2(x0 + ww * 0.45, y0), -- 907
							Vec2(x0 + ww * 0.2, y0 + wh), -- 908
							Vec2(x0 - ww * 0.25, y0 + wh * 0.55) -- 909
						}, -- 909
						toColor(PALETTE.emerald, 220), -- 910
						1.1, -- 910
						toColor(PALETTE.moonPale, 220) -- 910
					) -- 910
					fgDraw:drawPolygon( -- 911
						{ -- 911
							Vec2(x1 + ww * 0.7, y0), -- 912
							Vec2(x1 - ww * 0.45, y0), -- 913
							Vec2(x1 - ww * 0.2, y0 + wh), -- 914
							Vec2(x1 + ww * 0.25, y0 + wh * 0.55) -- 915
						}, -- 915
						toColor(PALETTE.emerald, 220), -- 916
						1.1, -- 916
						toColor(PALETTE.moonPale, 220) -- 916
					) -- 916
					fgDraw:drawSegment( -- 917
						Vec2(x0 + 2, y1 - 1), -- 917
						Vec2(x1 - 2, y1 - 1), -- 917
						1.6, -- 917
						toColor(PALETTE.emerald, 210) -- 917
					) -- 917
				end -- 917
				if ps.hp == 1 and not ps.broken then -- 919
					local mx = (x0 + x1) * 0.5 -- 921
					fgDraw:drawSegment( -- 922
						Vec2(mx - bw * 0.14, y1 - bh * 0.08), -- 922
						Vec2(mx + bw * 0.06, y0 + bh * 0.52), -- 922
						1.4, -- 922
						Color(14, 12, 16, 220) -- 922
					) -- 922
					fgDraw:drawSegment( -- 923
						Vec2(mx + bw * 0.06, y0 + bh * 0.52), -- 923
						Vec2(mx - bw * 0.08, y0 + bh * 0.14), -- 923
						1.3, -- 923
						Color(14, 12, 16, 220) -- 923
					) -- 923
					fgDraw:drawSegment( -- 924
						Vec2(mx + bw * 0.06, y0 + bh * 0.52), -- 924
						Vec2(mx + bw * 0.22, y0 + bh * 0.34), -- 924
						1, -- 924
						Color(214, 186, 146, 150) -- 924
					) -- 924
				end -- 924
			end -- 924
			::__continue146:: -- 924
			bi = bi + 1 -- 882
		end -- 882
	end -- 882
	if p.childMode or not p.player.alive then -- 928
		return -- 929
	end -- 929
	local pl = p.player -- 932
	local px = cam:sx(pl.x) -- 933
	local pyCenter = cam:sy(pl.y + pl.h * 0.56, pl.depth) -- 934
	local headY = cam:sy(pl.y + pl.h + 10, pl.depth) -- 935
	local facing = pl.facing >= 0 and 1 or -1 -- 936
	local guardRank = rg.ranks.guard or 0 -- 939
	if rg.activeInvulnTicks > 0 and guardRank > 0 then -- 940
		self.lastGuardArcActive = true -- 941
		local frac = clamp( -- 942
			rg.activeInvulnTicks / math.max(1, rg.invulnTicksNow), -- 942
			0, -- 942
			1 -- 942
		) -- 942
		local arcR = math.max( -- 943
			18, -- 943
			cam:len(20) -- 943
		) -- 943
		local halfSpan = (0.35 + 0.85 * frac) * math.pi * 0.55 -- 944
		local baseAngle = facing > 0 and 0 or math.pi -- 945
		drawBrushArc( -- 946
			fgDraw, -- 947
			px + facing * cam:len(4), -- 948
			pyCenter, -- 949
			arcR, -- 950
			arcR * 1.18, -- 951
			baseAngle - halfSpan, -- 952
			baseAngle + halfSpan, -- 953
			2.4, -- 954
			toColor( -- 955
				PALETTE.emerald, -- 955
				math.floor(140 + 95 * frac + 0.5) -- 955
			), -- 955
			14 -- 956
		) -- 956
		drawBrushArc( -- 958
			fgGlow, -- 959
			px + facing * cam:len(4), -- 960
			pyCenter, -- 961
			arcR * 1.12, -- 962
			arcR * 1.28, -- 963
			baseAngle - halfSpan * 0.82, -- 964
			baseAngle + halfSpan * 0.82, -- 965
			1.3, -- 966
			toColor( -- 967
				PALETTE.moonPale, -- 967
				math.floor(90 * frac + 0.5) -- 967
			), -- 967
			12 -- 968
		) -- 968
	end -- 968
	if rg.activeReloadTicks > 0 and not ctx.view.reloadSession.active then -- 973
		self.lastReloadArcActive = true -- 974
		local totalRel = math.max(1, rg.reloadTicksNow) -- 975
		local prog = clamp(1 - rg.activeReloadTicks / totalRel, 0, 1) -- 976
		local rx = px + facing * cam:len(14) -- 977
		local ry = headY + cam:len(4) -- 978
		local rr = math.max( -- 979
			9, -- 979
			cam:len(10) -- 979
		) -- 979
		local hasReloadRank = (rg.ranks.focus or 0) > 0 -- 980
		local arcCol = hasReloadRank and PALETTE.amberCore or PALETTE.silkLine -- 981
		drawBrushArc( -- 982
			fgDraw, -- 982
			rx, -- 982
			ry, -- 982
			rr, -- 982
			rr, -- 982
			math.pi * 0.15, -- 982
			math.pi * 0.85, -- 982
			1.4, -- 982
			toColor(PALETTE.inkWash, 160), -- 982
			10 -- 982
		) -- 982
		local endA = math.pi * 0.85 - math.pi * 0.7 * prog -- 983
		drawBrushArc( -- 984
			fgDraw, -- 984
			rx, -- 984
			ry, -- 984
			rr, -- 984
			rr, -- 984
			endA, -- 984
			math.pi * 0.85, -- 984
			2.1, -- 984
			toColor(arcCol, 230), -- 984
			10 -- 984
		) -- 984
		if hasReloadRank then -- 985
			local sparkX = rx + math.cos(endA) * rr -- 986
			local sparkY = ry + math.sin(endA) * rr -- 987
			fgGlow:drawDot( -- 988
				Vec2(sparkX, sparkY), -- 988
				2.8, -- 988
				toColor(PALETTE.amberCore, 240) -- 988
			) -- 988
			fillRadialGlow( -- 989
				fgGlow, -- 989
				sparkX, -- 989
				sparkY, -- 989
				9, -- 989
				9, -- 989
				toColor(PALETTE.amber, 70), -- 989
				Color(214, 186, 146, 0), -- 989
				10 -- 989
			) -- 989
		end -- 989
	end -- 989
	if rg.activeCraftTicks > 0 then -- 994
		self.lastCraftRingActive = true -- 995
		local totalCraft = math.max(1, rg.craftTicksNow) -- 996
		local prog = clamp(rg.activeCraftTicks / totalCraft, 0, 1) -- 997
		local cx = px + facing * cam:len(12) -- 998
		local cy = headY + cam:len(8) -- 999
		local cr = math.max( -- 1000
			11, -- 1000
			cam:len(12) -- 1000
		) -- 1000
		drawBrushArc( -- 1001
			fgDraw, -- 1001
			cx, -- 1001
			cy, -- 1001
			cr, -- 1001
			cr, -- 1001
			0, -- 1001
			TWO_PI, -- 1001
			1.5, -- 1001
			Color(14, 17, 25, 160), -- 1001
			16 -- 1001
		) -- 1001
		drawBrushArc( -- 1002
			fgDraw, -- 1002
			cx, -- 1002
			cy, -- 1002
			cr, -- 1002
			cr, -- 1002
			math.pi * 0.5, -- 1002
			math.pi * 0.5 - TWO_PI * prog, -- 1002
			2.4, -- 1002
			toColor(PALETTE.amberCore, 240), -- 1002
			16 -- 1002
		) -- 1002
		local k = 0 -- 1003
		do -- 1003
			k = 0 -- 1004
			while k < 4 do -- 1004
				local ph = (self.animTime * 4.6 + k * 0.25) % 1 -- 1005
				local ang = k * 1.57 + ph * 1.4 -- 1006
				local sx = cx + math.cos(ang) * (cr + ph * 10) -- 1007
				local sy = cy + math.sin(ang) * (cr + ph * 8) - ph * 6 -- 1008
				fgDraw:drawSegment( -- 1009
					Vec2(sx - 2, sy), -- 1009
					Vec2(sx + 2, sy + 1.5), -- 1009
					1.3, -- 1009
					toColor( -- 1009
						PALETTE.amber, -- 1009
						math.floor(215 * (1 - ph) + 0.5) -- 1009
					) -- 1009
				) -- 1009
				k = k + 1 -- 1004
			end -- 1004
		end -- 1004
	end -- 1004
	if self.xiaomanRippleT > 0.01 and ctx.view.backCarry.active then -- 1014
		local p01 = 1 - self.xiaomanRippleT / 0.78 -- 1015
		local bx = px - facing * cam:len(8) -- 1016
		local by = cam:sy(pl.y + pl.h * 0.68, pl.depth) -- 1017
		local rr = cam:len(8) + easeOutCubic(p01) * cam:len(22) -- 1018
		local alpha = (1 - p01) * 0.85 -- 1019
		drawBrushArc( -- 1020
			fgGlow, -- 1020
			bx, -- 1020
			by, -- 1020
			rr, -- 1020
			rr, -- 1020
			0, -- 1020
			TWO_PI, -- 1020
			1.5, -- 1020
			toColor( -- 1020
				PALETTE.amberCore, -- 1020
				math.floor(180 * alpha + 0.5) -- 1020
			), -- 1020
			18 -- 1020
		) -- 1020
		fillRadialGlow( -- 1021
			fgGlow, -- 1021
			bx, -- 1021
			by, -- 1021
			rr * 0.8, -- 1021
			rr * 0.8, -- 1021
			toColor( -- 1021
				PALETTE.amber, -- 1021
				math.floor(48 * alpha + 0.5) -- 1021
			), -- 1021
			Color(214, 186, 146, 0), -- 1021
			12 -- 1021
		) -- 1021
	end -- 1021
end -- 862
function RoguelikeUiPlugin.prototype.drawFullSpeedUi(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx) -- 1027
	local rg = ctx.view.roguelike -- 1034
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 1035
	local modalBlocking = ctx.p.escortFailed or ctx.view.reloadSession.active or ctx.view.craftBench.active -- 1036
	if rg.active and not modalBlocking and not self.ledgerOpen and self.deathRecapT <= 0.15 then -- 1039
		if rg.showRouteTrack and #rg.stages > 0 then -- 1040
			self:drawNorthwardTrack( -- 1041
				uiDraw, -- 1041
				uiInkDraw, -- 1041
				uiArt, -- 1041
				uiGlow, -- 1041
				ctx, -- 1041
				rg.stages, -- 1041
				safe -- 1041
			) -- 1041
		end -- 1041
		self:drawCrestAndSatchelHud( -- 1043
			uiDraw, -- 1043
			uiInkDraw, -- 1043
			uiArt, -- 1043
			uiGlow, -- 1043
			ctx, -- 1043
			rg, -- 1043
			safe -- 1043
		) -- 1043
	else -- 1043
		self.ledgerButtonBox = Rect(0, 0, 0, 0) -- 1045
	end -- 1045
	if not modalBlocking and not self.ledgerOpen and self.deathRecapT <= 0.15 then -- 1049
		if self.sealAnim ~= nil then -- 1050
			self:drawSealAndAbsorb( -- 1051
				uiDraw, -- 1051
				uiInkDraw, -- 1051
				uiArt, -- 1051
				uiGlow, -- 1051
				ctx, -- 1051
				rg, -- 1051
				self.sealAnim -- 1051
			) -- 1051
		elseif #rg.offers > 0 then -- 1052
			if self.drawerState == "expanded" then -- 1053
				self:drawExpandedTalentCards( -- 1054
					uiDraw, -- 1054
					uiInkDraw, -- 1054
					uiArt, -- 1054
					uiGlow, -- 1054
					ctx, -- 1054
					rg, -- 1054
					safe -- 1054
				) -- 1054
			elseif self.drawerState == "compact" then -- 1055
				self:drawCompactTalentTallies( -- 1056
					uiDraw, -- 1056
					uiInkDraw, -- 1056
					uiArt, -- 1056
					ctx, -- 1056
					rg, -- 1056
					safe -- 1056
				) -- 1056
			end -- 1056
		else -- 1056
			self.expandToggleBox = Rect(0, 0, 0, 0) -- 1059
		end -- 1059
	else -- 1059
		self.expandToggleBox = Rect(0, 0, 0, 0) -- 1062
	end -- 1062
	if self.segmentBannerT > 0.01 then -- 1066
		self:drawSegmentClearRibbon( -- 1067
			uiDraw, -- 1067
			uiInkDraw, -- 1067
			uiArt, -- 1067
			uiGlow, -- 1067
			ctx, -- 1067
			safe -- 1067
		) -- 1067
	end -- 1067
	if self.deathRecapT > 0.01 and self.deathRecapSnap ~= nil then -- 1071
		self:drawDeathRecapOverlay( -- 1072
			uiDraw, -- 1072
			uiInkDraw, -- 1072
			uiArt, -- 1072
			uiGlow, -- 1072
			ctx, -- 1072
			self.deathRecapSnap -- 1072
		) -- 1072
	end -- 1072
	if self.ledgerOpen and rg.active and not modalBlocking then -- 1076
		self:drawBuildLedger( -- 1077
			uiDraw, -- 1077
			uiInkDraw, -- 1077
			uiArt, -- 1077
			uiGlow, -- 1077
			ctx, -- 1077
			rg, -- 1077
			safe -- 1077
		) -- 1077
		return true -- 1078
	end -- 1078
	return self.drawerState == "expanded" and self.hoverSlot >= 0 -- 1081
end -- 1027
function RoguelikeUiPlugin.prototype.drawNorthwardTrack(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, stages, safe) -- 1086
	local cx = ctx.uiW * 0.5 -- 1095
	local y = ctx.uiH - (ctx.view.isRehearsal and 50 or 24) - safe.top -- 1096
	local spanW = math.min(360, ctx.uiW * 0.34) -- 1097
	local x0 = cx - spanW * 0.5 -- 1098
	local step = #stages > 1 and spanW / (#stages - 1) or 0 -- 1099
	drawSilkVeil( -- 1101
		uiDraw, -- 1101
		uiArt, -- 1101
		"rg_track_veil", -- 1101
		cx, -- 1101
		y, -- 1101
		spanW + 108, -- 1101
		28, -- 1101
		PALETTE.inkWash, -- 1101
		0.56, -- 1101
		-1 -- 1101
	) -- 1101
	uiInkDraw:drawSegment( -- 1102
		Vec2(x0, y + 3), -- 1102
		Vec2(x0 + spanW, y + 3), -- 1102
		0.9, -- 1102
		toColor(PALETTE.silkDim, 130) -- 1102
	) -- 1102
	local curIdx = 0 -- 1105
	local i = 0 -- 1106
	do -- 1106
		i = 0 -- 1107
		while i < #stages do -- 1107
			if stages[i + 1].current then -- 1108
				curIdx = i -- 1109
				break -- 1110
			end -- 1110
			i = i + 1 -- 1107
		end -- 1107
	end -- 1107
	if curIdx > 0 then -- 1113
		uiInkDraw:drawSegment( -- 1114
			Vec2(x0, y + 3), -- 1114
			Vec2(x0 + step * curIdx, y + 3), -- 1114
			1.4, -- 1114
			toColor(PALETTE.moonPale, 195) -- 1114
		) -- 1114
	end -- 1114
	do -- 1114
		i = 0 -- 1117
		while i < #stages do -- 1117
			local st = stages[i + 1] -- 1118
			local nx = x0 + step * i -- 1119
			local ny = y + 3 -- 1120
			if st.current then -- 1121
				local breathe = 0.82 + 0.18 * math.sin(self.animTime * 4.2) -- 1122
				fillRadialGlow( -- 1123
					uiGlow, -- 1123
					nx, -- 1123
					ny, -- 1123
					14, -- 1123
					14, -- 1123
					toColor(PALETTE.rouge, 46 * breathe), -- 1123
					Color(182, 58, 56, 0), -- 1123
					10 -- 1123
				) -- 1123
				drawBlossomDot( -- 1124
					uiInkDraw, -- 1124
					uiArt, -- 1124
					"rg_st_cur_" .. tostring(i), -- 1124
					nx, -- 1124
					ny, -- 1124
					13, -- 1124
					PALETTE.rouge, -- 1124
					0.96, -- 1124
					4 -- 1124
				) -- 1124
			elseif st.cleared then -- 1125
				drawDiamond( -- 1126
					uiInkDraw, -- 1126
					nx, -- 1126
					ny, -- 1126
					4.2, -- 1126
					4.2, -- 1126
					toColor(PALETTE.moonPale, 225), -- 1126
					0.8, -- 1126
					toColor(PALETTE.cyan, 180) -- 1126
				) -- 1126
			elseif st.isBench or st.isFinal then -- 1127
				fillRadialGlow( -- 1128
					uiGlow, -- 1128
					nx, -- 1128
					ny, -- 1128
					10, -- 1128
					10, -- 1128
					toColor(PALETTE.amber, 26), -- 1128
					Color(214, 186, 146, 0), -- 1128
					8 -- 1128
				) -- 1128
				drawDiamond( -- 1129
					uiInkDraw, -- 1129
					nx, -- 1129
					ny, -- 1129
					4, -- 1129
					4, -- 1129
					Color(20, 22, 30, 210), -- 1129
					1.1, -- 1129
					toColor(PALETTE.amberCore, 215) -- 1129
				) -- 1129
			else -- 1129
				drawDiamond( -- 1131
					uiInkDraw, -- 1131
					nx, -- 1131
					ny, -- 1131
					3.3, -- 1131
					3.3, -- 1131
					Color(16, 19, 27, 210), -- 1131
					0.9, -- 1131
					toColor(PALETTE.silkDim, 155) -- 1131
				) -- 1131
			end -- 1131
			local labelCol = st.current and PALETTE.textBright or ((st.isBench or st.isFinal) and PALETTE.amberCore or (st.cleared and PALETTE.textMid or PALETTE.textDim)) -- 1133
			ctx.texts:put( -- 1136
				"xs", -- 1137
				st.label, -- 1138
				nx, -- 1139
				ny - 14, -- 1140
				toColor(labelCol), -- 1141
				0.5, -- 1142
				0.5, -- 1143
				"Center", -- 1144
				0.4, -- 1145
				st.current and 0.96 or 0.72, -- 1146
				0.08 -- 1147
			) -- 1147
			i = i + 1 -- 1117
		end -- 1117
	end -- 1117
end -- 1086
function RoguelikeUiPlugin.prototype.drawCrestAndSatchelHud(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe) -- 1154
	local bx = 28 + safe.left -- 1163
	local hpBaseY = ctx.uiH - 72 - safe.top -- 1164
	local p = ctx.p -- 1165
	if self.hpBarPulseT > 0.01 then -- 1168
		local pA = clamp(self.hpBarPulseT / 0.7, 0, 1) -- 1169
		fillRadialGlow( -- 1170
			uiGlow, -- 1170
			bx + 130, -- 1170
			hpBaseY + 16, -- 1170
			140, -- 1170
			28, -- 1170
			toColor(PALETTE.moonPale, 44 * pA), -- 1170
			Color(232, 236, 234, 0), -- 1170
			12 -- 1170
		) -- 1170
	end -- 1170
	local ____p_isCampaign_13 = p.isCampaign -- 1174
	if ____p_isCampaign_13 then -- 1174
		local ____opt_8 = p.room.campaign -- 1175
		local ____temp_12 = (____opt_8 and ____opt_8.chapter) == "S" -- 1175
		if not ____temp_12 then -- 1175
			local ____opt_10 = p.room.campaign -- 1175
			____temp_12 = (____opt_10 and ____opt_10.chapter) == "C" -- 1175
		end -- 1175
		____p_isCampaign_13 = ____temp_12 -- 1174
	end -- 1174
	local fearVisible = ____p_isCampaign_13 and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming") -- 1174
	local row1Y = hpBaseY - (fearVisible and 52 or 24) -- 1177
	local learnedIds = {} -- 1180
	local baseOrder = { -- 1181
		"vitality", -- 1181
		"guard", -- 1181
		"stride", -- 1181
		"focus", -- 1181
		"push_force", -- 1181
		"echo_wide", -- 1181
		"lantern_pierce", -- 1181
		"salvage" -- 1181
	} -- 1181
	local i = 0 -- 1182
	do -- 1182
		i = 0 -- 1183
		while i < #baseOrder do -- 1183
			if (rg.ranks[baseOrder[i + 1]] or 0) > 0 then -- 1184
				learnedIds[#learnedIds + 1] = baseOrder[i + 1] -- 1185
			end -- 1185
			i = i + 1 -- 1183
		end -- 1183
	end -- 1183
	for k in pairs(rg.ranks) do -- 1188
		if (rg.ranks[k] or 0) > 0 and __TS__ArrayIndexOf(learnedIds, k) < 0 then -- 1189
			learnedIds[#learnedIds + 1] = k -- 1190
		end -- 1190
	end -- 1190
	local cursorX = bx -- 1195
	local badgeH = 26 -- 1196
	local rowCenterY = row1Y + 6 -- 1197
	do -- 1197
		i = 0 -- 1198
		while i < #learnedIds do -- 1198
			local tid = learnedIds[i + 1] -- 1199
			local rank = rg.ranks[tid] or 1 -- 1200
			local meta = resolveTalentVisual(tid, rg) -- 1201
			local badgeW = 62 -- 1202
			local pulse = self.crestPulseMap[tid] or 0 -- 1203
			local activeNow = tid == "guard" and rg.activeInvulnTicks > 0 or tid == "focus" and rg.activeReloadTicks > 0 or tid == "salvage" and rg.activeCraftTicks > 0 -- 1204
			local glowBoost = math.max( -- 1207
				pulse, -- 1207
				activeNow and 0.55 + 0.35 * math.sin(self.animTime * 8) or 0 -- 1207
			) -- 1207
			if glowBoost > 0.02 then -- 1209
				fillRadialGlow( -- 1210
					uiGlow, -- 1210
					cursorX + badgeW * 0.5, -- 1210
					rowCenterY, -- 1210
					badgeW * 0.72, -- 1210
					20, -- 1210
					toColor(meta.accentCore, 46 * glowBoost), -- 1210
					Color(meta.accent.r, meta.accent.g, meta.accent.b, 0), -- 1210
					10 -- 1210
				) -- 1210
			end -- 1210
			uiDraw:drawRoundedRect( -- 1212
				Rect(cursorX, rowCenterY - badgeH * 0.5, badgeW, badgeH), -- 1213
				4, -- 1214
				toColor(activeNow and PALETTE.inkWarm or PALETTE.inkWash, activeNow and 225 or 196), -- 1215
				(activeNow or pulse > 0.05) and 1.3 or 0.85, -- 1216
				toColor((activeNow or pulse > 0.05) and meta.accentCore or meta.accent, activeNow and 235 or 168) -- 1217
			) -- 1217
			drawTalentGlyph( -- 1219
				uiInkDraw, -- 1219
				cursorX + 15, -- 1219
				rowCenterY, -- 1219
				8.2, -- 1219
				tid, -- 1219
				meta.accent, -- 1219
				0.96, -- 1219
				meta.accentCore -- 1219
			) -- 1219
			ctx.texts:put( -- 1220
				"xs", -- 1221
				rankChinese(rank), -- 1222
				cursorX + 41, -- 1223
				rowCenterY, -- 1224
				toColor(meta.accentCore), -- 1225
				0.5, -- 1226
				0.5, -- 1227
				"Center", -- 1228
				0, -- 1229
				0.96, -- 1230
				0.08 -- 1231
			) -- 1231
			if tid == "guard" and rg.activeInvulnTicks > 0 then -- 1234
				local frac = clamp( -- 1235
					rg.activeInvulnTicks / math.max(1, rg.invulnTicksNow), -- 1235
					0, -- 1235
					1 -- 1235
				) -- 1235
				uiInkDraw:drawSegment( -- 1236
					Vec2(cursorX + 4, rowCenterY - badgeH * 0.5 + 2), -- 1237
					Vec2(cursorX + 4 + (badgeW - 8) * frac, rowCenterY - badgeH * 0.5 + 2), -- 1238
					2, -- 1239
					toColor(PALETTE.emerald, 240) -- 1240
				) -- 1240
			end -- 1240
			cursorX = cursorX + (badgeW + 6) -- 1243
			i = i + 1 -- 1198
		end -- 1198
	end -- 1198
	local ledgerTouch = ctx.input:isTouchMode() -- 1247
	local ledgerLabel = ctx.input.inputMode == "kbm" and "札记 V" or "札记" -- 1248
	local ledgerW = ctx.input.inputMode == "kbm" and 64 or (ledgerTouch and 76 or 48) -- 1249
	local ledgerH = ledgerTouch and math.max(badgeH, 36) or badgeH -- 1250
	local ledgerRect = Rect(cursorX, rowCenterY - ledgerH * 0.5, ledgerW, ledgerH) -- 1251
	self.ledgerButtonBox = ledgerRect -- 1252
	local ptrX = (ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale -- 1253
	local ptrY = (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale -- 1254
	local ledgerHover = not ctx.input:isTouchMode() and (ctx.input.uiInside or ctx.input.inside) and ledgerRect:containsPoint(Vec2(ptrX, ptrY)) -- 1255
	uiDraw:drawRoundedRect( -- 1256
		ledgerRect, -- 1257
		4, -- 1258
		toColor(ledgerHover and PALETTE.rougeSoft or PALETTE.inkWash, ledgerHover and 205 or 176), -- 1259
		0.9, -- 1260
		toColor(ledgerHover and PALETTE.amberCore or PALETTE.silkDim, ledgerHover and 225 or 155) -- 1261
	) -- 1261
	ctx.texts:put( -- 1263
		"xs", -- 1264
		ledgerLabel, -- 1265
		ledgerRect.x + ledgerRect.width * 0.5, -- 1266
		rowCenterY, -- 1267
		toColor(ledgerHover and PALETTE.textBright or PALETTE.amberCore), -- 1268
		0.5, -- 1269
		0.5, -- 1270
		"Center", -- 1271
		0.6, -- 1272
		0.92, -- 1273
		0.08 -- 1274
	) -- 1274
	local touchLandscape = ctx.input:shouldShowTouchControls() and ctx.uiW > ctx.uiH -- 1280
	local row2Y = touchLandscape and rowCenterY - 30 or 28 + safe.bottom -- 1281
	local wMeta = weaponMetaOf(rg.equippedWeapon) -- 1282
	local shownItems = {} -- 1283
	local shownKinds = {} -- 1284
	do -- 1284
		i = 0 -- 1285
		while i < #PICKUP_ORDER do -- 1285
			local k = PICKUP_ORDER[i + 1] -- 1286
			local cnt = rg.supplies[k] or 0 -- 1287
			if cnt > 0 then -- 1288
				shownItems[#shownItems + 1] = {kind = k, count = cnt} -- 1289
				shownKinds[#shownKinds + 1] = k -- 1290
			end -- 1290
			i = i + 1 -- 1285
		end -- 1285
	end -- 1285
	self.lastSuppliesShown = shownKinds -- 1293
	if touchLandscape and self.drawerState == "expanded" then -- 1294
		return -- 1295
	end -- 1295
	local woodCnt = rg.supplies.wood or 0 -- 1298
	local bellCnt = rg.supplies.bell or 0 -- 1299
	local craftReady = (rg.roomKey == "escort2" or rg.roomKey == "escort3") and (woodCnt >= 2 or woodCnt >= 1 and bellCnt >= 1) and rg.equippedWeapon == "standard_gun" -- 1300
	local sx = bx -- 1305
	local weaponW = 86 -- 1306
	local pillH = 24 -- 1307
	if not touchLandscape then -- 1308
		local stripW = weaponW + 6 + #shownItems * 59 + (craftReady and 68 or 0) + 28 -- 1309
		drawSilkVeil( -- 1310
			uiDraw, -- 1310
			uiArt, -- 1310
			"rg_satchel_veil", -- 1310
			bx + stripW * 0.45, -- 1310
			row2Y, -- 1310
			stripW + 32, -- 1310
			34, -- 1310
			PALETTE.inkWash, -- 1310
			0.56, -- 1310
			-1 -- 1310
		) -- 1310
	end -- 1310
	uiDraw:drawRoundedRect( -- 1312
		Rect(sx, row2Y - pillH * 0.5, weaponW, pillH), -- 1313
		4, -- 1314
		toColor(PALETTE.inkWash, 185), -- 1315
		0.85, -- 1316
		toColor(wMeta.accent, 160) -- 1317
	) -- 1317
	drawReloadPatternGlyph( -- 1319
		uiInkDraw, -- 1319
		sx + 14, -- 1319
		row2Y, -- 1319
		7.2, -- 1319
		wMeta.effect, -- 1319
		wMeta.accent, -- 1319
		0.94 -- 1319
	) -- 1319
	ctx.texts:put( -- 1320
		"xs", -- 1320
		wMeta.shortName, -- 1320
		sx + 26, -- 1320
		row2Y, -- 1320
		toColor(wMeta.accent), -- 1320
		0, -- 1320
		0.5, -- 1320
		"Left", -- 1320
		0.5, -- 1320
		0.94, -- 1320
		0.08 -- 1320
	) -- 1320
	sx = sx + (weaponW + 6) -- 1321
	do -- 1321
		i = 0 -- 1323
		while i < #shownItems do -- 1323
			local it = shownItems[i + 1] -- 1324
			local pm = pickupMetaOf(it.kind) -- 1325
			local bounce = self.pickupBounceMap[it.kind] or 0 -- 1326
			local shake = self.pickupShakeMap[it.kind] or 0 -- 1327
			local shakeX = shake > 0 and math.sin(self.animTime * 56) * 3.2 * (shake / 0.42) or 0 -- 1328
			local liftY = bounce > 0 and math.sin(bounce / 0.52 * math.pi) * 5 or 0 -- 1329
			local itemW = 54 -- 1330
			local rx = sx + shakeX -- 1331
			local ry = row2Y + liftY -- 1332
			local isHot = bounce > 0.02 or craftReady and (it.kind == "wood" or it.kind == "bell") -- 1333
			local bdCol = shake > 0.02 and PALETTE.rouge or (isHot and PALETTE.amberCore or pm.accent) -- 1334
			if isHot then -- 1336
				local ga = bounce > 0.02 and 48 * (bounce / 0.52) or 24 + 12 * math.sin(self.animTime * 4.5) -- 1337
				fillRadialGlow( -- 1338
					uiGlow, -- 1338
					rx + itemW * 0.5, -- 1338
					ry, -- 1338
					34, -- 1338
					16, -- 1338
					toColor(PALETTE.amberCore, ga), -- 1338
					Color(214, 186, 146, 0), -- 1338
					10 -- 1338
				) -- 1338
			end -- 1338
			uiDraw:drawRoundedRect( -- 1340
				Rect(rx, ry - pillH * 0.5, itemW, pillH), -- 1341
				4, -- 1342
				toColor(shake > 0.02 and PALETTE.inkWarm or PALETTE.inkWash, 192), -- 1343
				(isHot or shake > 0.02) and 1.2 or 0.8, -- 1344
				toColor(bdCol, (isHot or shake > 0.02) and 225 or 148) -- 1345
			) -- 1345
			drawPickupGlyph( -- 1347
				uiInkDraw, -- 1347
				rx + 14, -- 1347
				ry, -- 1347
				7.2, -- 1347
				it.kind, -- 1347
				0.96 -- 1347
			) -- 1347
			ctx.texts:put( -- 1348
				"xs", -- 1349
				"×" .. tostring(it.count), -- 1350
				rx + 37, -- 1351
				ry, -- 1352
				toColor(pm.accentCore), -- 1353
				0.5, -- 1354
				0.5, -- 1355
				"Center", -- 1356
				0, -- 1357
				0.96, -- 1358
				0.08 -- 1359
			) -- 1359
			local popIdx = 0 -- 1362
			do -- 1362
				popIdx = 0 -- 1363
				while popIdx < #self.pickupPops do -- 1363
					local pop = self.pickupPops[popIdx + 1] -- 1364
					if pop.kind == it.kind then -- 1365
						local prog = 1 - pop.timer / pop.maxTimer -- 1366
						ctx.texts:put( -- 1367
							"xs", -- 1368
							"+1", -- 1369
							rx + itemW * 0.5, -- 1370
							ry + 16 + prog * 14, -- 1371
							toColor(PALETTE.amberCore), -- 1372
							0.5, -- 1373
							0.5, -- 1374
							"Center", -- 1375
							0, -- 1376
							1 - prog, -- 1377
							0.08 -- 1378
						) -- 1378
						break -- 1380
					end -- 1380
					popIdx = popIdx + 1 -- 1363
				end -- 1363
			end -- 1363
			sx = sx + (itemW + 5) -- 1383
			i = i + 1 -- 1323
		end -- 1323
	end -- 1323
	if craftReady then -- 1386
		local breathe = 0.72 + 0.28 * math.sin(self.animTime * 4.2) -- 1387
		uiDraw:drawRoundedRect( -- 1388
			Rect(sx, row2Y - pillH * 0.5, 62, pillH), -- 1388
			4, -- 1388
			toColor(PALETTE.inkWarm, 185), -- 1388
			0.95, -- 1388
			toColor(PALETTE.amberCore, 210 * breathe) -- 1388
		) -- 1388
		ctx.texts:put( -- 1389
			"xs", -- 1389
			"足改制", -- 1389
			sx + 31, -- 1389
			row2Y, -- 1389
			toColor(PALETTE.amberCore), -- 1389
			0.5, -- 1389
			0.5, -- 1389
			"Center", -- 1389
			0.6, -- 1389
			0.94 * breathe, -- 1389
			0.08 -- 1389
		) -- 1389
	end -- 1389
end -- 1154
function RoguelikeUiPlugin.prototype.drawExpandedTalentCards(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe) -- 1395
	local offers = rg.offers -- 1404
	local touchMode = ctx.input:isTouchMode() -- 1405
	local mode = ctx.input.inputMode -- 1406
	local boxes = ____exports.computeRoguelikeCardRects( -- 1407
		ctx.uiW, -- 1407
		ctx.uiH, -- 1407
		#offers, -- 1407
		true, -- 1407
		touchMode, -- 1407
		safe.top -- 1407
	) -- 1407
	self.lastCardBoxes = boxes -- 1408
	local appear = easeOutCubic(self.expandAnimT) -- 1409
	local slowFrac = clamp((1 - self.focusScale) / (1 - EXPANDED_FOCUS_SCALE), 0, 1) -- 1410
	fillVGradRect( -- 1413
		uiDraw, -- 1414
		0, -- 1415
		ctx.uiH * 0.36, -- 1416
		ctx.uiW, -- 1417
		ctx.uiH * 0.64, -- 1418
		Color(9, 12, 19, 0), -- 1419
		Color( -- 1420
			9, -- 1420
			12, -- 1420
			19, -- 1420
			math.floor((138 + 42 * slowFrac) * appear + 0.5) -- 1420
		) -- 1420
	) -- 1420
	local firstBox = boxes[1] -- 1424
	local headY = firstBox.y + firstBox.height + 28 -- 1425
	local cx = ctx.uiW * 0.5 -- 1426
	drawSilkVeil( -- 1427
		uiDraw, -- 1427
		uiArt, -- 1427
		"rg_exp_head_veil", -- 1427
		cx, -- 1427
		headY, -- 1427
		440, -- 1427
		30, -- 1427
		PALETTE.inkWash, -- 1427
		0.78 * appear, -- 1427
		-1 -- 1427
	) -- 1427
	drawHairline( -- 1428
		uiInkDraw, -- 1428
		uiArt, -- 1428
		"rg_exp_head_line", -- 1428
		cx, -- 1428
		headY + 15, -- 1428
		360, -- 1428
		PALETTE.amber, -- 1428
		0.54 * appear, -- 1428
		true, -- 1428
		2 -- 1428
	) -- 1428
	local headText = mode == "gamepad" and ("途中整备 · 择一军筹（LB/RB 择项 · " .. getActiveTarget():keyTagFor("confirm", "gamepad", ctx.input.gamepadLayout)) .. " / L3 落印）" or (touchMode and "途中整备 · 择一军筹 · 轻触卡面直接落印" or "途中整备 · 择一军筹 · 按 1 / 2 / 3 或点击落印") -- 1429
	ctx.texts:put( -- 1434
		"xs", -- 1434
		headText, -- 1434
		cx, -- 1434
		headY, -- 1434
		toColor(PALETTE.amberCore), -- 1434
		0.5, -- 1434
		0.5, -- 1434
		"Center", -- 1434
		1, -- 1434
		0.96 * appear, -- 1434
		0.08 -- 1434
	) -- 1434
	local lastBox = boxes[#boxes] -- 1437
	local togW = touchMode and 76 or 54 -- 1438
	local togH = touchMode and 34 or 24 -- 1439
	local togX = math.min(ctx.uiW - togW - 18 - safe.right, lastBox.x + lastBox.width - togW) -- 1440
	local togRect = Rect(togX, headY - togH * 0.5, togW, togH) -- 1441
	self.expandToggleBox = togRect -- 1442
	local expPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1443
	local expTogHot = not touchMode and (ctx.input.uiInside or ctx.input.inside) and togRect:containsPoint(expPtr) -- 1444
	uiDraw:drawRoundedRect( -- 1445
		togRect, -- 1445
		5, -- 1445
		toColor(expTogHot and PALETTE.inkWarm or PALETTE.inkWash, (expTogHot and 225 or 185) * appear), -- 1445
		expTogHot and 1.15 or 0.85, -- 1445
		toColor(expTogHot and PALETTE.amberCore or PALETTE.silkDim, (expTogHot and 225 or 165) * appear) -- 1445
	) -- 1445
	ctx.texts:put( -- 1446
		"xs", -- 1446
		"收束", -- 1446
		togRect.x + togW * 0.5, -- 1446
		headY, -- 1446
		toColor(expTogHot and PALETTE.amberCore or PALETTE.textMid), -- 1446
		0.5, -- 1446
		0.5, -- 1446
		"Center", -- 1446
		0.6, -- 1446
		(expTogHot and 0.98 or 0.88) * appear, -- 1446
		0.08 -- 1446
	) -- 1446
	local i = 0 -- 1449
	do -- 1449
		i = 0 -- 1450
		while i < #offers do -- 1450
			do -- 1450
				local tid = offers[i + 1] -- 1451
				local baseBox = boxes[i + 1] -- 1452
				local cardStagger = easeOutCubic(clamp((self.staggerTime - i * 0.055) / 0.24, 0, 1)) -- 1453
				local alpha = cardStagger * appear -- 1454
				if alpha <= 0.01 then -- 1455
					goto __continue211 -- 1456
				end -- 1456
				local lift = (self.cardLiftT[i + 1] or 0) * 10 -- 1458
				local slideY = (1 - cardStagger) * -22 -- 1459
				local x = baseBox.x -- 1460
				local y = baseBox.y + slideY + lift -- 1461
				local w = baseBox.width -- 1462
				local h = baseBox.height -- 1463
				local isHot = mode == "gamepad" and i == self.focusedSlot or mode ~= "gamepad" and i == self.hoverSlot -- 1464
				self:drawSingleTalentCard( -- 1466
					uiDraw, -- 1466
					uiInkDraw, -- 1466
					uiArt, -- 1466
					uiGlow, -- 1466
					ctx, -- 1466
					rg, -- 1466
					tid, -- 1466
					i, -- 1466
					x, -- 1466
					y, -- 1466
					w, -- 1466
					h, -- 1466
					isHot, -- 1466
					alpha, -- 1466
					mode -- 1466
				) -- 1466
			end -- 1466
			::__continue211:: -- 1466
			i = i + 1 -- 1450
		end -- 1450
	end -- 1450
end -- 1395
function RoguelikeUiPlugin.prototype.drawSingleTalentCard(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, tid, slotIdx, x, y, w, h, isHot, alpha, mode) -- 1470
	local meta = resolveTalentVisual(tid, rg) -- 1487
	local curRank = rg.ranks[tid] or 0 -- 1488
	local cx = x + w * 0.5 -- 1489
	local cy = y + h * 0.5 -- 1490
	local accent = isHot and PALETTE.rouge or meta.accent -- 1491
	uiArt:tryPlace( -- 1494
		"ink_frame_mask", -- 1494
		"rg_card_sh_" .. tostring(slotIdx), -- 1494
		cx, -- 1494
		cy - 4, -- 1494
		w + 26, -- 1494
		h + 24, -- 1494
		{ -- 1494
			color = toColor(PALETTE.voidDark), -- 1495
			opacity = 0.72 * alpha, -- 1495
			layer = -1 -- 1495
		} -- 1495
	) -- 1495
	if isHot then -- 1497
		local breathe = 0.86 + 0.14 * math.sin(self.animTime * 4) -- 1498
		fillRadialGlow( -- 1499
			uiGlow, -- 1499
			cx, -- 1499
			cy, -- 1499
			w * 0.74, -- 1499
			h * 0.64, -- 1499
			toColor(PALETTE.rouge, 34 * breathe * alpha), -- 1499
			Color(182, 58, 56, 0), -- 1499
			14 -- 1499
		) -- 1499
	end -- 1499
	local bgCol = isHot and Color( -- 1503
		28, -- 1503
		22, -- 1503
		27, -- 1503
		math.floor(244 * alpha + 0.5) -- 1503
	) or Color( -- 1503
		15, -- 1503
		18, -- 1503
		26, -- 1503
		math.floor(234 * alpha + 0.5) -- 1503
	) -- 1503
	local bdCol = toColor(isHot and PALETTE.rouge or meta.accent, (isHot and 235 or 155) * alpha) -- 1504
	uiDraw:drawRoundedRect( -- 1505
		Rect(x, y, w, h), -- 1505
		5, -- 1505
		bgCol, -- 1505
		isHot and 1.55 or 0.95, -- 1505
		bdCol -- 1505
	) -- 1505
	uiDraw:drawRect( -- 1507
		Rect(x + 5, y + 5, w - 10, h - 10), -- 1507
		Color(0, 0, 0, 0), -- 1507
		0.65, -- 1507
		toColor(isHot and PALETTE.amberCore or PALETTE.silkDim, (isHot and 115 or 68) * alpha) -- 1507
	) -- 1507
	drawFiligreeCorners( -- 1509
		uiInkDraw, -- 1509
		uiArt, -- 1509
		"rg_card_cn_" .. tostring(slotIdx), -- 1509
		x + 2, -- 1509
		y + 2, -- 1509
		w - 4, -- 1509
		h - 4, -- 1509
		accent, -- 1509
		(isHot and 0.94 or 0.62) * alpha, -- 1509
		22, -- 1509
		false, -- 1509
		3 -- 1509
	) -- 1509
	local topY = y + h - 22 -- 1512
	ctx.texts:put( -- 1513
		"xs", -- 1513
		meta.category, -- 1513
		x + 16, -- 1513
		topY, -- 1513
		toColor(meta.accentCore), -- 1513
		0, -- 1513
		0.5, -- 1513
		"Left", -- 1513
		1.2, -- 1513
		0.88 * alpha, -- 1513
		0.08 -- 1513
	) -- 1513
	local maxPips = math.max(curRank + 1, 3) -- 1516
	local pipStartX = x + w - 16 - (maxPips - 1) * 12 -- 1517
	local k = 0 -- 1518
	do -- 1518
		k = 0 -- 1519
		while k < maxPips do -- 1519
			local px = pipStartX + k * 12 -- 1520
			if k < curRank then -- 1521
				drawDiamond( -- 1522
					uiInkDraw, -- 1522
					px, -- 1522
					topY, -- 1522
					4, -- 1522
					4, -- 1522
					toColor(meta.accentCore, 230 * alpha) -- 1522
				) -- 1522
			elseif k == curRank then -- 1523
				drawDiamond( -- 1524
					uiInkDraw, -- 1524
					px, -- 1524
					topY, -- 1524
					4.4, -- 1524
					4.4, -- 1524
					toColor(isHot and PALETTE.rouge or PALETTE.amber, 220 * alpha), -- 1524
					1, -- 1524
					toColor(PALETTE.textBright, 220 * alpha) -- 1524
				) -- 1524
			else -- 1524
				drawDiamond( -- 1526
					uiInkDraw, -- 1526
					px, -- 1526
					topY, -- 1526
					3.2, -- 1526
					3.2, -- 1526
					Color(0, 0, 0, 0), -- 1526
					0.85, -- 1526
					toColor(PALETTE.silkDim, 130 * alpha) -- 1526
				) -- 1526
			end -- 1526
			k = k + 1 -- 1519
		end -- 1519
	end -- 1519
	drawHairline( -- 1530
		uiInkDraw, -- 1530
		uiArt, -- 1530
		"rg_card_hl_" .. tostring(slotIdx), -- 1530
		cx, -- 1530
		topY - 14, -- 1530
		w - 28, -- 1530
		accent, -- 1530
		0.45 * alpha, -- 1530
		false, -- 1530
		2 -- 1530
	) -- 1530
	local iconY = y + h - 76 -- 1533
	uiArt:tryPlace( -- 1534
		"ink_enso_fine", -- 1534
		"rg_card_enso_" .. tostring(slotIdx), -- 1534
		cx, -- 1534
		iconY, -- 1534
		62, -- 1534
		62, -- 1534
		{ -- 1534
			color = toColor(isHot and PALETTE.amberCore or meta.accent), -- 1535
			opacity = (isHot and 0.64 or 0.36) * alpha, -- 1535
			angle = self.animTime * (isHot and 16 or 6), -- 1535
			layer = 2 -- 1535
		} -- 1535
	) -- 1535
	fillRadialGlow( -- 1537
		uiGlow, -- 1537
		cx, -- 1537
		iconY, -- 1537
		34, -- 1537
		34, -- 1537
		toColor(meta.accent, (isHot and 42 or 20) * alpha), -- 1537
		Color(meta.accent.r, meta.accent.g, meta.accent.b, 0), -- 1537
		12 -- 1537
	) -- 1537
	drawTalentGlyph( -- 1538
		uiInkDraw, -- 1538
		cx, -- 1538
		iconY, -- 1538
		22, -- 1538
		tid, -- 1538
		isHot and meta.accentCore or meta.accent, -- 1538
		alpha, -- 1538
		isHot and PALETTE.textBright or meta.accentCore -- 1538
	) -- 1538
	local titleY = y + 114 -- 1541
	ctx.texts:put( -- 1542
		"md", -- 1543
		meta.title, -- 1544
		cx, -- 1545
		titleY, -- 1546
		toColor(isHot and PALETTE.textBright or meta.accentCore), -- 1547
		0.5, -- 1548
		0.5, -- 1549
		"Center", -- 1550
		5, -- 1551
		0.98 * alpha, -- 1552
		0.1 -- 1553
	) -- 1553
	ctx.texts:put( -- 1557
		"xs", -- 1558
		meta:shortEffect(rg, curRank), -- 1559
		cx, -- 1560
		titleY - 26, -- 1561
		toColor(isHot and PALETTE.amberCore or PALETTE.textBright), -- 1562
		0.5, -- 1563
		0.5, -- 1564
		"Center", -- 1565
		0.6, -- 1566
		0.96 * alpha, -- 1567
		0.08 -- 1568
	) -- 1568
	ctx.texts:put( -- 1570
		"xs", -- 1571
		meta:subEffect(rg, curRank), -- 1572
		cx, -- 1573
		titleY - 46, -- 1574
		toColor(PALETTE.textMid), -- 1575
		0.5, -- 1576
		0.5, -- 1577
		"Center", -- 1578
		0.4, -- 1579
		0.86 * alpha, -- 1580
		0.08 -- 1581
	) -- 1581
	local whisperAlpha = (isHot and 0.9 or (mode == "touch" and 0.62 or 0.36)) * alpha -- 1585
	ctx.texts:put( -- 1586
		"xs", -- 1587
		meta.whisper, -- 1588
		cx, -- 1589
		y + 44, -- 1590
		toColor(isHot and PALETTE.amberCore or PALETTE.textDim), -- 1591
		0.5, -- 1592
		0.5, -- 1593
		"Center", -- 1594
		0.2, -- 1595
		whisperAlpha, -- 1596
		0.06 -- 1597
	) -- 1597
	local footY = y + 18 -- 1601
	if isHot then -- 1602
		drawSilkRibbon( -- 1603
			uiDraw, -- 1603
			uiArt, -- 1603
			"rg_card_rib_" .. tostring(slotIdx), -- 1603
			cx, -- 1603
			footY, -- 1603
			w - 18, -- 1603
			24, -- 1603
			PALETTE.rougeSoft, -- 1603
			0.56 * alpha, -- 1603
			1 -- 1603
		) -- 1603
	end -- 1603
	if mode == "kbm" then -- 1605
		drawSilkKeycap( -- 1606
			uiInkDraw, -- 1606
			ctx.texts, -- 1606
			cx - 42, -- 1606
			footY - 10, -- 1606
			22, -- 1606
			20, -- 1606
			"" .. tostring(slotIdx + 1), -- 1606
			accent, -- 1606
			alpha, -- 1606
			isHot -- 1606
		) -- 1606
		ctx.texts:put( -- 1607
			"xs", -- 1607
			isHot and "落印习得" or "习得", -- 1607
			cx - 12, -- 1607
			footY, -- 1607
			toColor(isHot and PALETTE.textBright or PALETTE.textMid), -- 1607
			0, -- 1607
			0.5, -- 1607
			"Left", -- 1607
			1, -- 1607
			0.94 * alpha, -- 1607
			0.08 -- 1607
		) -- 1607
	elseif mode == "gamepad" then -- 1608
		local label = isHot and "◆ L3 落印 ◆" or ("第" .. rankChinese(slotIdx + 1)) .. "筹" -- 1609
		ctx.texts:put( -- 1610
			"xs", -- 1610
			label, -- 1610
			cx, -- 1610
			footY, -- 1610
			toColor(isHot and PALETTE.amberCore or PALETTE.textDim), -- 1610
			0.5, -- 1610
			0.5, -- 1610
			"Center", -- 1610
			1, -- 1610
			0.94 * alpha, -- 1610
			0.08 -- 1610
		) -- 1610
	else -- 1610
		ctx.texts:put( -- 1612
			"xs", -- 1612
			"轻触落印", -- 1612
			cx, -- 1612
			footY, -- 1612
			toColor(PALETTE.amberCore), -- 1612
			0.5, -- 1612
			0.5, -- 1612
			"Center", -- 1612
			1.2, -- 1612
			0.95 * alpha, -- 1612
			0.08 -- 1612
		) -- 1612
	end -- 1612
end -- 1470
function RoguelikeUiPlugin.prototype.drawCompactTalentTallies(self, uiDraw, uiInkDraw, uiArt, ctx, rg, safe) -- 1618
	local offers = rg.offers -- 1626
	local touchMode = ctx.input:isTouchMode() -- 1627
	local mode = ctx.input.inputMode -- 1628
	local boxes = ____exports.computeRoguelikeCardRects( -- 1629
		ctx.uiW, -- 1629
		ctx.uiH, -- 1629
		#offers, -- 1629
		false, -- 1629
		touchMode, -- 1629
		safe.top -- 1629
	) -- 1629
	self.lastCardBoxes = boxes -- 1630
	local i = 0 -- 1632
	do -- 1632
		i = 0 -- 1633
		while i < #offers do -- 1633
			local tid = offers[i + 1] -- 1634
			local box = boxes[i + 1] -- 1635
			local meta = resolveTalentVisual(tid, rg) -- 1636
			local isHot = mode == "gamepad" and i == self.focusedSlot or mode ~= "gamepad" and i == self.hoverSlot -- 1637
			local cy = box.y + box.height * 0.5 -- 1639
			local bdCol = isHot and PALETTE.rouge or meta.accent -- 1640
			uiDraw:drawRoundedRect( -- 1642
				box, -- 1643
				4, -- 1644
				toColor(isHot and PALETTE.inkWarm or PALETTE.panelBgDeep, isHot and 236 or 210), -- 1645
				isHot and 1.4 or 0.9, -- 1646
				toColor(bdCol, isHot and 235 or 178) -- 1647
			) -- 1647
			drawTalentGlyph( -- 1649
				uiInkDraw, -- 1649
				box.x + 20, -- 1649
				cy, -- 1649
				10.5, -- 1649
				tid, -- 1649
				meta.accent, -- 1649
				0.96, -- 1649
				meta.accentCore -- 1649
			) -- 1649
			if mode == "kbm" then -- 1650
				drawSilkKeycap( -- 1651
					uiInkDraw, -- 1651
					ctx.texts, -- 1651
					box.x + 36, -- 1651
					cy - 10, -- 1651
					20, -- 1651
					20, -- 1651
					"" .. tostring(i + 1), -- 1651
					bdCol, -- 1651
					0.95, -- 1651
					isHot -- 1651
				) -- 1651
				ctx.texts:put( -- 1652
					"xs", -- 1652
					meta.title, -- 1652
					box.x + 62, -- 1652
					cy + 7, -- 1652
					toColor(PALETTE.textBright), -- 1652
					0, -- 1652
					0.5, -- 1652
					"Left", -- 1652
					0.8, -- 1652
					0.96, -- 1652
					0.08 -- 1652
				) -- 1652
				ctx.texts:put( -- 1653
					"xs", -- 1653
					meta:shortEffect(rg, rg.ranks[tid] or 0), -- 1653
					box.x + 62, -- 1653
					cy - 8, -- 1653
					toColor(meta.accentCore), -- 1653
					0, -- 1653
					0.5, -- 1653
					"Left", -- 1653
					0.2, -- 1653
					0.82, -- 1653
					0.06 -- 1653
				) -- 1653
			else -- 1653
				drawBlossomDot( -- 1655
					uiInkDraw, -- 1655
					uiArt, -- 1655
					"rg_cmp_dot_" .. tostring(i), -- 1655
					box.x + 38, -- 1655
					cy, -- 1655
					isHot and 11 or 7, -- 1655
					bdCol, -- 1655
					0.95, -- 1655
					4 -- 1655
				) -- 1655
				ctx.texts:put( -- 1656
					"xs", -- 1656
					(meta.title .. " · ") .. meta.category, -- 1656
					box.x + 50, -- 1656
					cy + 7, -- 1656
					toColor(PALETTE.textBright), -- 1656
					0, -- 1656
					0.5, -- 1656
					"Left", -- 1656
					0.6, -- 1656
					0.96, -- 1656
					0.08 -- 1656
				) -- 1656
				ctx.texts:put( -- 1657
					"xs", -- 1657
					meta:shortEffect(rg, rg.ranks[tid] or 0), -- 1657
					box.x + 50, -- 1657
					cy - 8, -- 1657
					toColor(meta.accentCore), -- 1657
					0, -- 1657
					0.5, -- 1657
					"Left", -- 1657
					0.2, -- 1657
					0.82, -- 1657
					0.06 -- 1657
				) -- 1657
			end -- 1657
			i = i + 1 -- 1633
		end -- 1633
	end -- 1633
	local last = boxes[#boxes] -- 1662
	local cTogW = touchMode and 76 or 50 -- 1663
	local cTogH = touchMode and 36 or 26 -- 1664
	local togRect = Rect( -- 1665
		math.min(ctx.uiW - cTogW - 10 - safe.right, last.x + last.width + 8), -- 1665
		last.y + (last.height - cTogH) * 0.5, -- 1665
		cTogW, -- 1665
		cTogH -- 1665
	) -- 1665
	self.expandToggleBox = togRect -- 1666
	local cmpPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1667
	local cmpTogHot = not touchMode and (ctx.input.uiInside or ctx.input.inside) and togRect:containsPoint(cmpPtr) -- 1668
	uiDraw:drawRoundedRect( -- 1669
		togRect, -- 1669
		5, -- 1669
		toColor(cmpTogHot and PALETTE.rougeSoft or PALETTE.inkWash, cmpTogHot and 225 or 190), -- 1669
		cmpTogHot and 1.2 or 0.9, -- 1669
		toColor(cmpTogHot and PALETTE.amberCore or PALETTE.amber, cmpTogHot and 235 or 175) -- 1669
	) -- 1669
	ctx.texts:put( -- 1670
		"xs", -- 1670
		"展开", -- 1670
		togRect.x + cTogW * 0.5, -- 1670
		togRect.y + cTogH * 0.5, -- 1670
		toColor(cmpTogHot and PALETTE.textBright or PALETTE.amberCore), -- 1670
		0.5, -- 1670
		0.5, -- 1670
		"Center", -- 1670
		0.6, -- 1670
		cmpTogHot and 0.98 or 0.92, -- 1670
		0.08 -- 1670
	) -- 1670
end -- 1618
function RoguelikeUiPlugin.prototype.drawSealAndAbsorb(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, anim) -- 1675
	local meta = resolveTalentVisual(anim.talentId, rg) -- 1684
	local pb = anim.pickedBox -- 1685
	local pcx = pb.x + pb.width * 0.5 -- 1686
	local pcy = pb.y + pb.height * 0.5 -- 1687
	if anim.elapsed < anim.sealDuration then -- 1689
		local t = clamp(anim.elapsed / anim.sealDuration, 0, 1) -- 1690
		local i = 0 -- 1692
		do -- 1692
			i = 0 -- 1693
			while i < #anim.allBoxes do -- 1693
				do -- 1693
					if i == anim.pickedSlot then -- 1694
						goto __continue232 -- 1695
					end -- 1695
					local ob = anim.allBoxes[i + 1] -- 1697
					local dir = i < anim.pickedSlot and -1 or 1 -- 1698
					local drift = dir * easeOutCubic(t) * 26 -- 1699
					local oa = (1 - t) * 0.55 -- 1700
					uiDraw:drawRoundedRect( -- 1701
						Rect( -- 1701
							ob.x + drift, -- 1701
							ob.y - easeOutCubic(t) * 8, -- 1701
							ob.width, -- 1701
							ob.height -- 1701
						), -- 1701
						5, -- 1701
						Color( -- 1701
							15, -- 1701
							18, -- 1701
							26, -- 1701
							math.floor(180 * oa + 0.5) -- 1701
						), -- 1701
						0.8, -- 1701
						toColor(PALETTE.silkDim, 110 * oa) -- 1701
					) -- 1701
				end -- 1701
				::__continue232:: -- 1701
				i = i + 1 -- 1693
			end -- 1693
		end -- 1693
		local pop = 1 + (1 - easeOutCubic(t)) * 0.04 -- 1705
		local sw = pb.width * pop -- 1706
		local sh = pb.height * pop -- 1707
		local sx = pcx - sw * 0.5 -- 1708
		local sy = pcy - sh * 0.5 -- 1709
		fillRadialGlow( -- 1710
			uiGlow, -- 1710
			pcx, -- 1710
			pcy, -- 1710
			sw * 0.72, -- 1710
			sh * 0.62, -- 1710
			toColor(PALETTE.rouge, 56 * (1 - t * 0.4)), -- 1710
			Color(182, 58, 56, 0), -- 1710
			14 -- 1710
		) -- 1710
		uiDraw:drawRoundedRect( -- 1711
			Rect(sx, sy, sw, sh), -- 1711
			5, -- 1711
			Color(34, 22, 27, 245), -- 1711
			1.8, -- 1711
			toColor(PALETTE.rouge, 245) -- 1711
		) -- 1711
		drawTalentGlyph( -- 1712
			uiInkDraw, -- 1712
			pcx, -- 1712
			pcy + (anim.fromExpanded and 24 or 0), -- 1712
			anim.fromExpanded and 22 or 12, -- 1712
			anim.talentId, -- 1712
			meta.accentCore, -- 1712
			0.96, -- 1712
			PALETTE.textBright -- 1712
		) -- 1712
		ctx.texts:put( -- 1713
			"md", -- 1713
			meta.title, -- 1713
			pcx, -- 1713
			pcy - (anim.fromExpanded and 22 or 0), -- 1713
			toColor(PALETTE.textBright), -- 1713
			0.5, -- 1713
			0.5, -- 1713
			"Center", -- 1713
			4, -- 1713
			0.98, -- 1713
			0.1 -- 1713
		) -- 1713
		local slam = 1 + (1 - t) ^ 2 * 0.55 -- 1716
		drawLoneSeal( -- 1717
			uiInkDraw, -- 1718
			uiArt, -- 1719
			ctx.texts, -- 1720
			"rg_pick_seal", -- 1721
			pcx + (anim.fromExpanded and pb.width * 0.26 or pb.width * 0.34), -- 1722
			pcy - (anim.fromExpanded and pb.height * 0.22 or 0), -- 1723
			26 * slam, -- 1724
			50 * slam, -- 1725
			"契", -- 1726
			"印", -- 1727
			PALETTE.sealRedBright, -- 1728
			PALETTE.sealText, -- 1729
			0.96, -- 1730
			6 -- 1731
		) -- 1731
		return -- 1733
	end -- 1733
	local t = clamp( -- 1737
		(anim.elapsed - anim.sealDuration) / math.max(0.01, anim.absorbDuration), -- 1737
		0, -- 1737
		1 -- 1737
	) -- 1737
	local dest = self:computeAbsorbTargetUi(ctx, rg, anim.targetKind) -- 1738
	local ctrlX = (pcx + dest.x) * 0.5 -- 1739
	local ctrlY = math.max(pcy, dest.y) + 76 -- 1740
	local headT = easeInOutQuad(t) -- 1743
	local samples = 10 -- 1744
	local s = 0 -- 1745
	local prevPt -- 1746
	do -- 1746
		s = 0 -- 1747
		while s <= samples do -- 1747
			local u = math.max(0, headT - (samples - s) * 0.032) -- 1748
			local inv = 1 - u -- 1749
			local bx = inv * inv * pcx + 2 * inv * u * ctrlX + u * u * dest.x -- 1750
			local by = inv * inv * pcy + 2 * inv * u * ctrlY + u * u * dest.y -- 1751
			local pt = Vec2(bx, by) -- 1752
			if prevPt ~= nil then -- 1753
				local segA = s / samples * (1 - t * 0.35) -- 1754
				uiGlow:drawSegment( -- 1755
					prevPt, -- 1755
					pt, -- 1755
					1.6 + s / samples * 2.4, -- 1755
					toColor( -- 1755
						meta.accentCore, -- 1755
						math.floor(210 * segA + 0.5) -- 1755
					) -- 1755
				) -- 1755
			end -- 1755
			if s % 2 == 1 then -- 1757
				uiGlow:drawDot( -- 1758
					pt, -- 1758
					2 + s / samples * 2.2, -- 1758
					toColor( -- 1758
						PALETTE.amberCore, -- 1758
						math.floor(180 * (s / samples) * (1 - t * 0.3) + 0.5) -- 1758
					) -- 1758
				) -- 1758
			end -- 1758
			prevPt = pt -- 1760
			s = s + 1 -- 1747
		end -- 1747
	end -- 1747
	local invH = 1 - headT -- 1762
	local hx = invH * invH * pcx + 2 * invH * headT * ctrlX + headT * headT * dest.x -- 1763
	local hy = invH * invH * pcy + 2 * invH * headT * ctrlY + headT * headT * dest.y -- 1764
	fillRadialGlow( -- 1765
		uiGlow, -- 1765
		hx, -- 1765
		hy, -- 1765
		22, -- 1765
		22, -- 1765
		toColor(meta.accentCore, 96 * (1 - t * 0.3)), -- 1765
		Color(meta.accent.r, meta.accent.g, meta.accent.b, 0), -- 1765
		12 -- 1765
	) -- 1765
	drawDiamond( -- 1766
		uiInkDraw, -- 1766
		hx, -- 1766
		hy, -- 1766
		5.5, -- 1766
		5.5, -- 1766
		toColor(PALETTE.textBright, 240) -- 1766
	) -- 1766
end -- 1675
function RoguelikeUiPlugin.prototype.computeAbsorbTargetUi(self, ctx, rg, target) -- 1769
	local safe = ctx.safeUi or ZERO_SAFE_INSETS -- 1770
	local bx = 28 + safe.left -- 1771
	local hpY = ctx.uiH - 56 - safe.top -- 1772
	if target == "hp" then -- 1773
		return { -- 1774
			x = bx + 44 + math.min(5, rg.maxHp) * 52, -- 1774
			y = hpY -- 1774
		} -- 1774
	end -- 1774
	if target == "gun" then -- 1776
		local p = ctx.p -- 1777
		return { -- 1778
			x = clamp( -- 1779
				ctx.cam:sx(p.player.x + p.player.facing * 14) / ctx.uiScale, -- 1779
				80, -- 1779
				ctx.uiW - 80 -- 1779
			), -- 1779
			y = clamp( -- 1780
				ctx.cam:sy(p.player.y + p.player.h * 0.62, p.player.depth) / ctx.uiScale, -- 1780
				80, -- 1780
				ctx.uiH - 80 -- 1780
			) -- 1780
		} -- 1780
	end -- 1780
	if target == "shoulder" then -- 1783
		local p = ctx.p -- 1784
		return { -- 1785
			x = clamp( -- 1786
				ctx.cam:sx(p.player.x) / ctx.uiScale, -- 1786
				80, -- 1786
				ctx.uiW - 80 -- 1786
			), -- 1786
			y = clamp( -- 1787
				ctx.cam:sy(p.player.y + p.player.h * 0.72, p.player.depth) / ctx.uiScale, -- 1787
				80, -- 1787
				ctx.uiH - 80 -- 1787
			) -- 1787
		} -- 1787
	end -- 1787
	if target == "satchel" then -- 1790
		return {x = bx + 86, y = hpY - 68} -- 1791
	end -- 1791
	return {x = bx + 64, y = hpY - 36} -- 1793
end -- 1769
function RoguelikeUiPlugin.prototype.drawSegmentClearRibbon(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, safe) -- 1798
	local elapsed = SEGMENT_BANNER_DURATION - self.segmentBannerT -- 1806
	local fadeIn = clamp(elapsed / 0.24, 0, 1) -- 1807
	local fadeOut = clamp(self.segmentBannerT / 0.36, 0, 1) -- 1808
	local alpha = easeOutCubic(fadeIn) * fadeOut -- 1809
	if alpha <= 0.01 then -- 1810
		return -- 1811
	end -- 1811
	local cx = ctx.uiW * 0.5 -- 1813
	local cy = ctx.uiH - 134 - safe.top -- 1814
	drawSilkVeil( -- 1815
		uiDraw, -- 1815
		uiArt, -- 1815
		"rg_seg_veil", -- 1815
		cx, -- 1815
		cy, -- 1815
		460, -- 1815
		74, -- 1815
		PALETTE.inkWash, -- 1815
		0.78 * alpha, -- 1815
		2 -- 1815
	) -- 1815
	drawMistCurve( -- 1816
		uiArt, -- 1816
		"rg_seg_mist", -- 1816
		cx, -- 1816
		cy, -- 1816
		420, -- 1816
		66, -- 1816
		PALETTE.amber, -- 1816
		0.24 * alpha, -- 1816
		2 -- 1816
	) -- 1816
	drawHairline( -- 1817
		uiInkDraw, -- 1817
		uiArt, -- 1817
		"rg_seg_top", -- 1817
		cx, -- 1817
		cy + 32, -- 1817
		320, -- 1817
		PALETTE.amberCore, -- 1817
		0.58 * alpha, -- 1817
		true, -- 1817
		4 -- 1817
	) -- 1817
	drawHairline( -- 1818
		uiInkDraw, -- 1818
		uiArt, -- 1818
		"rg_seg_bot", -- 1818
		cx, -- 1818
		cy - 32, -- 1818
		280, -- 1818
		PALETTE.silkDim, -- 1818
		0.44 * alpha, -- 1818
		false, -- 1818
		4 -- 1818
	) -- 1818
	fillRadialGlow( -- 1819
		uiGlow, -- 1819
		cx, -- 1819
		cy + 6, -- 1819
		130, -- 1819
		34, -- 1819
		toColor(PALETTE.amber, 26 * alpha), -- 1819
		Color(214, 186, 146, 0), -- 1819
		12 -- 1819
	) -- 1819
	ctx.texts:put( -- 1821
		"banner", -- 1821
		self.segmentBannerHeadline, -- 1821
		cx, -- 1821
		cy + 9, -- 1821
		toColor(PALETTE.textBright), -- 1821
		0.5, -- 1821
		0.5, -- 1821
		"Center", -- 1821
		8, -- 1821
		0.96 * alpha, -- 1821
		0.12 -- 1821
	) -- 1821
	ctx.texts:put( -- 1822
		"xs", -- 1822
		self.segmentBannerSub, -- 1822
		cx, -- 1822
		cy - 18, -- 1822
		toColor(PALETTE.amberCore), -- 1822
		0.5, -- 1822
		0.5, -- 1822
		"Center", -- 1822
		1.6, -- 1822
		0.92 * alpha, -- 1822
		0.08 -- 1822
	) -- 1822
end -- 1798
function RoguelikeUiPlugin.prototype.drawDeathRecapOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, snap) -- 1827
	local elapsed = DEATH_RECAP_DURATION - self.deathRecapT -- 1835
	local fadeIn = clamp(elapsed / 0.26, 0, 1) -- 1836
	local fadeOut = clamp(self.deathRecapT / 0.44, 0, 1) -- 1837
	local alpha = easeOutCubic(fadeIn) * fadeOut -- 1838
	if alpha <= 0.01 then -- 1839
		return -- 1840
	end -- 1840
	local cx = ctx.uiW * 0.5 -- 1842
	local cy = ctx.uiH * 0.52 -- 1843
	uiDraw:drawRect( -- 1846
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1846
		Color( -- 1846
			8, -- 1846
			10, -- 1846
			16, -- 1846
			math.floor(168 * alpha + 0.5) -- 1846
		) -- 1846
	) -- 1846
	drawMistCurve( -- 1847
		uiArt, -- 1847
		"rg_recap_mist", -- 1847
		cx, -- 1847
		cy, -- 1847
		640, -- 1847
		140, -- 1847
		PALETTE.rougeSoft, -- 1847
		0.24 * alpha, -- 1847
		1 -- 1847
	) -- 1847
	fillRadialGlow( -- 1848
		uiGlow, -- 1848
		cx, -- 1848
		cy + 20, -- 1848
		220, -- 1848
		110, -- 1848
		toColor(PALETTE.rouge, 26 * alpha), -- 1848
		Color(182, 58, 56, 0), -- 1848
		14 -- 1848
	) -- 1848
	ctx.texts:put( -- 1851
		"banner", -- 1851
		"折筹重整", -- 1851
		cx, -- 1851
		cy + 88, -- 1851
		toColor(PALETTE.textBright), -- 1851
		0.5, -- 1851
		0.5, -- 1851
		"Center", -- 1851
		10, -- 1851
		0.96 * alpha, -- 1851
		0.12 -- 1851
	) -- 1851
	drawHairline( -- 1852
		uiInkDraw, -- 1852
		uiArt, -- 1852
		"rg_recap_line", -- 1852
		cx, -- 1852
		cy + 48, -- 1852
		360, -- 1852
		PALETTE.rouge, -- 1852
		0.62 * alpha, -- 1852
		true, -- 1852
		3 -- 1852
	) -- 1852
	local scatterT = clamp((elapsed - 0.22) / 1.15, 0, 1) -- 1855
	local ids = {} -- 1856
	for k in pairs(snap.ranks) do -- 1857
		if snap.ranks[k] > 0 then -- 1858
			ids[#ids + 1] = k -- 1859
		end -- 1859
	end -- 1859
	if #ids > 0 then -- 1862
		local step = 76 -- 1863
		local startX = cx - (#ids - 1) * step * 0.5 -- 1864
		local i = 0 -- 1865
		do -- 1865
			i = 0 -- 1866
			while i < #ids do -- 1866
				local tid = ids[i + 1] -- 1867
				local meta = resolveTalentVisual(tid) -- 1868
				local dir = #ids == 1 and 0 or i - (#ids - 1) * 0.5 -- 1869
				local dx = dir * easeOutCubic(scatterT) * 28 -- 1870
				local dy = easeOutCubic(scatterT) * 24 -- 1871
				local chipA = alpha * (1 - scatterT * 0.85) -- 1872
				local ix = startX + i * step + dx -- 1873
				local iy = cy + 6 + dy -- 1874
				uiDraw:drawRoundedRect( -- 1875
					Rect(ix - 24, iy - 18, 48, 36), -- 1875
					4, -- 1875
					toColor(PALETTE.inkWash, 180 * chipA), -- 1875
					0.9, -- 1875
					toColor(meta.accent, 150 * chipA) -- 1875
				) -- 1875
				drawTalentGlyph( -- 1876
					uiInkDraw, -- 1876
					ix, -- 1876
					iy, -- 1876
					12, -- 1876
					tid, -- 1876
					meta.accent, -- 1876
					chipA, -- 1876
					meta.accentCore -- 1876
				) -- 1876
				if scatterT > 0.08 then -- 1878
					uiGlow:drawDot( -- 1879
						Vec2(ix + dir * 10, iy + 14 + scatterT * 14), -- 1879
						2, -- 1879
						toColor(PALETTE.silkDim, 140 * chipA) -- 1879
					) -- 1879
					uiGlow:drawDot( -- 1880
						Vec2(ix - dir * 8, iy + 8 + scatterT * 20), -- 1880
						1.6, -- 1880
						toColor(PALETTE.rouge, 130 * chipA) -- 1880
					) -- 1880
				end -- 1880
				i = i + 1 -- 1866
			end -- 1866
		end -- 1866
	end -- 1866
	local countText = snap.totalRanks > 0 and ("曾习" .. toChineseUpper(snap.totalRanks)) .. "筹" or "尚未择筹" -- 1885
	local summary = ((((("止步于「" .. snap.stageName) .. "」 · ") .. countText) .. " · ") .. weaponMetaOf(snap.weaponId).name) .. " · 筹散人安，重整再护" -- 1886
	ctx.texts:put( -- 1887
		"sm", -- 1887
		summary, -- 1887
		cx, -- 1887
		cy - 48, -- 1887
		toColor(PALETTE.amberCore), -- 1887
		0.5, -- 1887
		0.5, -- 1887
		"Center", -- 1887
		1, -- 1887
		0.94 * alpha, -- 1887
		0.08 -- 1887
	) -- 1887
	ctx.texts:put( -- 1888
		"xs", -- 1888
		"新一轮护送将自城外巷路再启", -- 1888
		cx, -- 1888
		cy - 82, -- 1888
		toColor(PALETTE.textDim), -- 1888
		0.5, -- 1888
		0.5, -- 1888
		"Center", -- 1888
		1.2, -- 1888
		0.78 * alpha, -- 1888
		0.06 -- 1888
	) -- 1888
	if ctx.p.escortFailed then -- 1889
		local btns = ____exports.computeEscortDeathButtons(ctx.uiW, ctx.uiH) -- 1890
		local boxes = {btns.retry, btns.title} -- 1891
		local dPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1892
		local dInside = not ctx.input:isTouchMode() and ctx.input.inputMode == "kbm" and (ctx.input.uiInside or ctx.input.inside) -- 1893
		local moved = math.abs(ctx.input.uiDx) + math.abs(ctx.input.uiDy) >= ctx.uiScale -- 1894
		do -- 1894
			local i = 0 -- 1895
			while i < #boxes do -- 1895
				local box = boxes[i + 1] -- 1896
				local hovered = dInside and box:containsPoint(dPtr) -- 1897
				if hovered and moved and self.deathSelected ~= i then -- 1898
					self.deathSelected = i -- 1899
					ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.44, 0.045) -- 1900
				end -- 1900
				local active = i == self.deathSelected or hovered -- 1902
				local color = active and PALETTE.amberCore or PALETTE.silkLine -- 1903
				uiDraw:drawRoundedRect( -- 1904
					box, -- 1904
					4, -- 1904
					toColor(active and PALETTE.inkWarm or PALETTE.inkWash, active and 236 or 210), -- 1904
					active and 1.45 or 1, -- 1904
					toColor(color) -- 1904
				) -- 1904
				ctx.texts:put( -- 1905
					"sm", -- 1905
					i == 0 and "重整再赴" or "返回标题", -- 1905
					box.x + box.width / 2, -- 1905
					box.y + box.height / 2, -- 1906
					toColor(active and PALETTE.textBright or color), -- 1906
					0.5, -- 1906
					0.5, -- 1906
					"Center" -- 1906
				) -- 1906
				i = i + 1 -- 1895
			end -- 1895
		end -- 1895
	end -- 1895
end -- 1827
function RoguelikeUiPlugin.prototype.drawBuildLedger(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe) -- 1913
	local appear = easeOutCubic(self.ledgerAnimT) -- 1922
	local cx = ctx.uiW * 0.5 -- 1923
	local pageW = math.min(ctx.uiW - 96 - safe.left - safe.right, 880) -- 1924
	local pageH = math.min(ctx.uiH - 116 - safe.top - safe.bottom, 504) -- 1925
	local px = cx - pageW * 0.5 -- 1926
	local py = (ctx.uiH - pageH) * 0.5 + (1 - appear) * -14 -- 1927
	local midY = py + pageH * 0.5 -- 1928
	self.ledgerPanelBox = Rect(px, py, pageW, pageH) -- 1929
	uiDraw:drawRect( -- 1932
		Rect(0, 0, ctx.uiW, ctx.uiH), -- 1932
		Color( -- 1932
			7, -- 1932
			9, -- 1932
			15, -- 1932
			math.floor(188 * appear + 0.5) -- 1932
		) -- 1932
	) -- 1932
	uiArt:tryPlace( -- 1933
		"ink_frame_mask", -- 1933
		"rg_led_sh", -- 1933
		cx, -- 1933
		midY - 6, -- 1933
		pageW + 52, -- 1933
		pageH + 46, -- 1933
		{ -- 1933
			color = toColor(PALETTE.voidDark), -- 1934
			opacity = 0.84 * appear, -- 1934
			layer = -1 -- 1934
		} -- 1934
	) -- 1934
	if not uiArt:tryPlace( -- 1936
		"ink_song_paper", -- 1936
		"rg_led_paper", -- 1936
		cx, -- 1936
		midY, -- 1936
		pageW, -- 1936
		pageH, -- 1936
		{opacity = 0.98 * appear, layer = 1} -- 1936
	) then -- 1936
		uiDraw:drawRect( -- 1937
			Rect(px, py, pageW, pageH), -- 1937
			toColor(PALETTE.xuanPaper, 248 * appear), -- 1937
			1, -- 1937
			toColor(PALETTE.silkDim, 180 * appear) -- 1937
		) -- 1937
	end -- 1937
	fillRadialGlow( -- 1939
		uiGlow, -- 1939
		cx, -- 1939
		midY + 36, -- 1939
		260, -- 1939
		140, -- 1939
		Color( -- 1939
			236, -- 1939
			224, -- 1939
			202, -- 1939
			math.floor(16 * appear + 0.5) -- 1939
		), -- 1939
		Color(236, 224, 202, 0), -- 1939
		14 -- 1939
	) -- 1939
	local inX = px + 36 -- 1942
	local inY = py + 28 -- 1943
	local inW = pageW - 72 -- 1944
	local inH = pageH - 56 -- 1945
	local redSilk = toColor(PALETTE.rouge, 118 * appear) -- 1946
	local redFaint = toColor(PALETTE.rouge, 56 * appear) -- 1947
	uiInkDraw:drawRect( -- 1948
		Rect(inX, inY, inW, inH), -- 1948
		Color(0, 0, 0, 0), -- 1948
		0.95, -- 1948
		redSilk -- 1948
	) -- 1948
	uiInkDraw:drawRect( -- 1949
		Rect(inX + 4, inY + 4, inW - 8, inH - 8), -- 1949
		Color(0, 0, 0, 0), -- 1949
		0.55, -- 1949
		redFaint -- 1949
	) -- 1949
	local headY = inY + inH - 26 -- 1952
	local routeZh = rg.routeTag == "drygoods" and " · 布行暗渡" or (rg.routeTag == "outer" and " · 外檐强行" or "") -- 1953
	ctx.texts:put( -- 1954
		"lg", -- 1954
		"行军札记", -- 1954
		inX + 18, -- 1954
		headY, -- 1954
		toColor(PALETTE.xuanInk), -- 1954
		0, -- 1954
		0.5, -- 1954
		"Left", -- 1954
		3, -- 1954
		0.96 * appear, -- 1954
		0 -- 1954
	) -- 1954
	local metaInfo = ((("筹号 " .. tostring(rg.seed)) .. "  ·  用时 ") .. mmss(rg.ticks)) .. routeZh -- 1955
	ctx.texts:put( -- 1956
		"xs", -- 1956
		metaInfo, -- 1956
		inX + 158, -- 1956
		headY - 2, -- 1956
		toColor(PALETTE.xuanInkSub), -- 1956
		0, -- 1956
		0.5, -- 1956
		"Left", -- 1956
		1, -- 1956
		0.88 * appear, -- 1956
		0 -- 1956
	) -- 1956
	local ledgerCloseTouch = ctx.input:isTouchMode() -- 1959
	local closeW = ledgerCloseTouch and 104 or 76 -- 1960
	local closeH = ledgerCloseTouch and 38 or 26 -- 1961
	local closeRect = Rect(inX + inW - closeW - 14, headY - closeH * 0.5, closeW, closeH) -- 1962
	self.ledgerCloseBox = closeRect -- 1963
	local ledPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale) -- 1964
	local closeHot = not ctx.input:isTouchMode() and (ctx.input.uiInside or ctx.input.inside) and closeRect:containsPoint(ledPtr) -- 1965
	uiInkDraw:drawRect( -- 1966
		closeRect, -- 1966
		Color( -- 1966
			168, -- 1966
			46, -- 1966
			44, -- 1966
			math.floor((closeHot and 64 or 28) * appear + 0.5) -- 1966
		), -- 1966
		closeHot and 1.3 or 0.9, -- 1966
		toColor(PALETTE.rouge, (closeHot and 235 or 185) * appear) -- 1966
	) -- 1966
	ctx.texts:put( -- 1967
		"xs", -- 1967
		"合卷", -- 1967
		closeRect.x + closeW * 0.5, -- 1967
		headY, -- 1967
		toColor(PALETTE.rouge), -- 1967
		0.5, -- 1967
		0.5, -- 1967
		"Center", -- 1967
		1.4, -- 1967
		(closeHot and 1 or 0.92) * appear, -- 1967
		0 -- 1967
	) -- 1967
	uiInkDraw:drawSegment( -- 1968
		Vec2(inX + 12, headY - 20), -- 1968
		Vec2(inX + inW - 12, headY - 20), -- 1968
		0.85, -- 1968
		redSilk -- 1968
	) -- 1968
	local foldX = inX + inW * 0.48 -- 1971
	uiInkDraw:drawSegment( -- 1972
		Vec2(foldX - 3, inY + 12), -- 1972
		Vec2(foldX - 3, headY - 26), -- 1972
		0.65, -- 1972
		redFaint -- 1972
	) -- 1972
	uiInkDraw:drawSegment( -- 1973
		Vec2(foldX + 3, inY + 12), -- 1973
		Vec2(foldX + 3, headY - 26), -- 1973
		0.65, -- 1973
		redFaint -- 1973
	) -- 1973
	local leftX = inX + 18 -- 1976
	local leftW = foldX - leftX - 18 -- 1977
	local secTopY = headY - 40 -- 1978
	ctx.texts:put( -- 1979
		"sm", -- 1979
		"此行舆图与兵备", -- 1979
		leftX, -- 1979
		secTopY, -- 1979
		toColor(PALETTE.rouge), -- 1979
		0, -- 1979
		0.5, -- 1979
		"Left", -- 1979
		1.6, -- 1979
		0.92 * appear, -- 1979
		0 -- 1979
	) -- 1979
	local stY = secTopY - 34 -- 1982
	local stages = rg.stages -- 1983
	if #stages > 0 then -- 1984
		local sx0 = leftX + 14 -- 1985
		local sx1 = leftX + leftW - 14 -- 1986
		local step = #stages > 1 and (sx1 - sx0) / (#stages - 1) or 0 -- 1987
		uiInkDraw:drawSegment( -- 1988
			Vec2(sx0, stY), -- 1988
			Vec2(sx1, stY), -- 1988
			0.9, -- 1988
			toColor(PALETTE.xuanInkSub, 130 * appear) -- 1988
		) -- 1988
		local si = 0 -- 1989
		do -- 1989
			si = 0 -- 1990
			while si < #stages do -- 1990
				local st = stages[si + 1] -- 1991
				local nx = sx0 + si * step -- 1992
				if st.current then -- 1993
					drawDiamond( -- 1994
						uiInkDraw, -- 1994
						nx, -- 1994
						stY, -- 1994
						5.5, -- 1994
						5.5, -- 1994
						toColor(PALETTE.rouge, 235 * appear) -- 1994
					) -- 1994
				elseif st.cleared then -- 1995
					drawDiamond( -- 1996
						uiInkDraw, -- 1996
						nx, -- 1996
						stY, -- 1996
						4.5, -- 1996
						4.5, -- 1996
						toColor(PALETTE.xuanInk, 210 * appear) -- 1996
					) -- 1996
				else -- 1996
					drawDiamond( -- 1998
						uiInkDraw, -- 1998
						nx, -- 1998
						stY, -- 1998
						4, -- 1998
						4, -- 1998
						Color(232, 227, 216, 255), -- 1998
						0.9, -- 1998
						toColor(PALETTE.xuanInkSub, 150 * appear) -- 1998
					) -- 1998
				end -- 1998
				ctx.texts:put( -- 2000
					"xs", -- 2000
					st.label, -- 2000
					nx, -- 2000
					stY - 18, -- 2000
					toColor(st.current and PALETTE.rouge or PALETTE.xuanInk), -- 2000
					0.5, -- 2000
					0.5, -- 2000
					"Center", -- 2000
					0.2, -- 2000
					(st.current and 0.98 or 0.78) * appear, -- 2000
					0 -- 2000
				) -- 2000
				si = si + 1 -- 1990
			end -- 1990
		end -- 1990
	end -- 1990
	local gunBoxY = stY - 142 -- 2005
	local gunBoxH = 104 -- 2006
	local wMeta = weaponMetaOf(rg.equippedWeapon) -- 2007
	uiInkDraw:drawRect( -- 2008
		Rect(leftX, gunBoxY, leftW, gunBoxH), -- 2008
		Color( -- 2008
			32, -- 2008
			30, -- 2008
			32, -- 2008
			math.floor(14 * appear + 0.5) -- 2008
		), -- 2008
		0.85, -- 2008
		redFaint -- 2008
	) -- 2008
	ctx.texts:put( -- 2009
		"sm", -- 2009
		wMeta.name, -- 2009
		leftX + 12, -- 2009
		gunBoxY + gunBoxH - 20, -- 2009
		toColor(PALETTE.xuanInk), -- 2009
		0, -- 2009
		0.5, -- 2009
		"Left", -- 2009
		1.2, -- 2009
		0.96 * appear, -- 2009
		0 -- 2009
	) -- 2009
	ctx.texts:put( -- 2010
		"xs", -- 2010
		(((("装填 " .. tostring(rg.reloadTicksNow)) .. " 拍  ·  体力 ") .. tostring(rg.hp)) .. "/") .. tostring(rg.maxHp), -- 2010
		leftX + 12, -- 2010
		gunBoxY + gunBoxH - 44, -- 2010
		toColor(PALETTE.xuanInkSub), -- 2010
		0, -- 2010
		0.5, -- 2010
		"Left", -- 2010
		0.4, -- 2010
		0.88 * appear, -- 2010
		0 -- 2010
	) -- 2010
	ctx.texts:put( -- 2011
		"xs", -- 2011
		wMeta.desc, -- 2011
		leftX + 12, -- 2011
		gunBoxY + 26, -- 2011
		toColor(PALETTE.xuanInkSub), -- 2011
		0, -- 2011
		0.5, -- 2011
		"Left", -- 2011
		0.2, -- 2011
		0.82 * appear, -- 2011
		0 -- 2011
	) -- 2011
	local gridCx = leftX + leftW - 44 -- 2014
	local gridCy = gunBoxY + gunBoxH * 0.5 -- 2015
	local gStep = 22 -- 2016
	local gi = 0 -- 2017
	do -- 2017
		gi = 0 -- 2018
		while gi < #RELOAD_GRID do -- 2018
			local node = RELOAD_GRID[gi + 1] -- 2019
			local gx = gridCx + (node.col - 1) * gStep -- 2020
			local gy = gridCy + (node.row - 1) * gStep -- 2021
			local isEnhanced = wMeta.effect == "light" and node.kind == "lamp" or wMeta.effect == "echo" and node.kind == "bell" -- 2022
			if node.kind == "lamp" or node.kind == "bell" then -- 2024
				drawReloadPatternGlyph( -- 2025
					uiInkDraw, -- 2026
					gx, -- 2027
					gy, -- 2028
					isEnhanced and 8 or 6.2, -- 2029
					node.kind == "lamp" and "light" or "echo", -- 2030
					isEnhanced and PALETTE.rouge or PALETTE.xuanInkSub, -- 2031
					(isEnhanced and 0.96 or 0.55) * appear -- 2032
				) -- 2032
			else -- 2032
				uiInkDraw:drawDot( -- 2035
					Vec2(gx, gy), -- 2035
					(node.kind == "start" or node.kind == "target") and 3 or 2, -- 2035
					toColor(PALETTE.xuanInkSub, 150 * appear) -- 2035
				) -- 2035
			end -- 2035
			gi = gi + 1 -- 2018
		end -- 2018
	end -- 2018
	local invTitleY = gunBoxY - 22 -- 2040
	ctx.texts:put( -- 2041
		"xs", -- 2041
		"随身战备清点", -- 2041
		leftX, -- 2041
		invTitleY, -- 2041
		toColor(PALETTE.rouge), -- 2041
		0, -- 2041
		0.5, -- 2041
		"Left", -- 2041
		1.2, -- 2041
		0.88 * appear, -- 2041
		0 -- 2041
	) -- 2041
	local drawnInv = 0 -- 2042
	local ii = 0 -- 2043
	do -- 2043
		ii = 0 -- 2044
		while ii < #PICKUP_ORDER do -- 2044
			do -- 2044
				local k = PICKUP_ORDER[ii + 1] -- 2045
				local cnt = rg.supplies[k] or 0 -- 2046
				if cnt <= 0 then -- 2047
					goto __continue271 -- 2048
				end -- 2048
				local col = drawnInv % 2 -- 2050
				local row = math.floor(drawnInv / 2) -- 2051
				if row >= 3 then -- 2052
					break -- 2053
				end -- 2053
				local ix = leftX + col * (leftW * 0.5) -- 2055
				local iy = invTitleY - 26 - row * 28 -- 2056
				local pm = pickupMetaOf(k) -- 2057
				drawPickupGlyph( -- 2058
					uiInkDraw, -- 2058
					ix + 10, -- 2058
					iy, -- 2058
					7.2, -- 2058
					k, -- 2058
					0.92 * appear, -- 2058
					PALETTE.xuanInk -- 2058
				) -- 2058
				ctx.texts:put( -- 2059
					"xs", -- 2059
					(pm.name .. " ×") .. tostring(cnt), -- 2059
					ix + 24, -- 2059
					iy, -- 2059
					toColor(PALETTE.xuanInk), -- 2059
					0, -- 2059
					0.5, -- 2059
					"Left", -- 2059
					0.4, -- 2059
					0.9 * appear, -- 2059
					0 -- 2059
				) -- 2059
				drawnInv = drawnInv + 1 -- 2060
			end -- 2060
			::__continue271:: -- 2060
			ii = ii + 1 -- 2044
		end -- 2044
	end -- 2044
	if drawnInv == 0 then -- 2062
		ctx.texts:put( -- 2063
			"xs", -- 2063
			"行囊尚空，沿途可拾筹材与战备。", -- 2063
			leftX, -- 2063
			invTitleY - 28, -- 2063
			toColor(PALETTE.xuanInkSub), -- 2063
			0, -- 2063
			0.5, -- 2063
			"Left", -- 2063
			0.6, -- 2063
			0.78 * appear, -- 2063
			0 -- 2063
		) -- 2063
	end -- 2063
	local rightX = foldX + 20 -- 2067
	local rightW = inX + inW - rightX - 18 -- 2068
	ctx.texts:put( -- 2069
		"sm", -- 2069
		"已习本领谱", -- 2069
		rightX, -- 2069
		secTopY, -- 2069
		toColor(PALETTE.rouge), -- 2069
		0, -- 2069
		0.5, -- 2069
		"Left", -- 2069
		1.6, -- 2069
		0.92 * appear, -- 2069
		0 -- 2069
	) -- 2069
	local learned = {} -- 2071
	for k in pairs(rg.ranks) do -- 2072
		if (rg.ranks[k] or 0) > 0 then -- 2073
			learned[#learned + 1] = k -- 2074
		end -- 2074
	end -- 2074
	if #learned == 0 then -- 2077
		ctx.texts:put( -- 2078
			"sm", -- 2078
			"尚未择筹 · 途中整备可习军筹", -- 2078
			rightX, -- 2078
			secTopY - 56, -- 2078
			toColor(PALETTE.xuanInkSub), -- 2078
			0, -- 2078
			0.5, -- 2078
			"Left", -- 2078
			0.8, -- 2078
			0.82 * appear, -- 2078
			0 -- 2078
		) -- 2078
	else -- 2078
		local li = 0 -- 2080
		do -- 2080
			li = 0 -- 2081
			while li < #learned and li < 5 do -- 2081
				local tid = learned[li + 1] -- 2082
				local rank = rg.ranks[tid] or 1 -- 2083
				local meta = resolveTalentVisual(tid, rg) -- 2084
				local rowY = secTopY - 46 - li * 56 -- 2085
				uiInkDraw:drawRect( -- 2086
					Rect(rightX, rowY - 22, rightW, 46), -- 2086
					Color( -- 2086
						32, -- 2086
						30, -- 2086
						32, -- 2086
						math.floor(12 * appear + 0.5) -- 2086
					), -- 2086
					0.75, -- 2086
					redFaint -- 2086
				) -- 2086
				drawTalentGlyph( -- 2087
					uiInkDraw, -- 2087
					rightX + 24, -- 2087
					rowY + 1, -- 2087
					13, -- 2087
					tid, -- 2087
					PALETTE.xuanInk, -- 2087
					0.92 * appear, -- 2087
					PALETTE.rouge -- 2087
				) -- 2087
				ctx.texts:put( -- 2088
					"sm", -- 2088
					((meta.title .. " · ") .. rankChinese(rank)) .. "阶", -- 2088
					rightX + 48, -- 2088
					rowY + 10, -- 2088
					toColor(PALETTE.xuanInk), -- 2088
					0, -- 2088
					0.5, -- 2088
					"Left", -- 2088
					1, -- 2088
					0.96 * appear, -- 2088
					0 -- 2088
				) -- 2088
				ctx.texts:put( -- 2089
					"xs", -- 2089
					meta:ledgerLine(rg, rank), -- 2089
					rightX + 48, -- 2089
					rowY - 10, -- 2089
					toColor(PALETTE.xuanInkSub), -- 2089
					0, -- 2089
					0.5, -- 2089
					"Left", -- 2089
					0.4, -- 2089
					0.88 * appear, -- 2089
					0 -- 2089
				) -- 2089
				li = li + 1 -- 2081
			end -- 2081
		end -- 2081
	end -- 2081
	local march = deriveMarchTitle(rg) -- 2094
	local footY = inY + 46 -- 2095
	uiInkDraw:drawSegment( -- 2096
		Vec2(rightX, footY + 36), -- 2096
		Vec2(rightX + rightW, footY + 36), -- 2096
		0.7, -- 2096
		redFaint -- 2096
	) -- 2096
	ctx.texts:put( -- 2097
		"xs", -- 2097
		"此行雅号", -- 2097
		rightX, -- 2097
		footY + 20, -- 2097
		toColor(PALETTE.xuanInkSub), -- 2097
		0, -- 2097
		0.5, -- 2097
		"Left", -- 2097
		1.4, -- 2097
		0.82 * appear, -- 2097
		0 -- 2097
	) -- 2097
	ctx.texts:put( -- 2098
		"md", -- 2098
		("「" .. march.title) .. "」", -- 2098
		rightX - 4, -- 2098
		footY - 2, -- 2098
		toColor(PALETTE.xuanInk), -- 2098
		0, -- 2098
		0.5, -- 2098
		"Left", -- 2098
		2.2, -- 2098
		0.96 * appear, -- 2098
		0 -- 2098
	) -- 2098
	ctx.texts:put( -- 2099
		"xs", -- 2099
		march.subtitle, -- 2099
		rightX + 4, -- 2099
		footY - 24, -- 2099
		toColor(PALETTE.xuanInkSub), -- 2099
		0, -- 2099
		0.5, -- 2099
		"Left", -- 2099
		0.8, -- 2099
		0.86 * appear, -- 2099
		0 -- 2099
	) -- 2099
	drawLoneSeal( -- 2100
		uiInkDraw, -- 2101
		uiArt, -- 2102
		ctx.texts, -- 2103
		"rg_ledger_seal", -- 2104
		rightX + rightW - 22, -- 2105
		footY + 2, -- 2106
		24, -- 2107
		46, -- 2108
		march.sealTop, -- 2109
		march.sealBot, -- 2110
		PALETTE.sealRed, -- 2111
		PALETTE.sealText, -- 2112
		0.94 * appear, -- 2113
		5 -- 2114
	) -- 2114
end -- 1913
return ____exports -- 1913
