-- [ts]: roguelike_ui.ts
local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ArraySlice = ____lualib.__TS__ArraySlice
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength
local ____exports = {}
local ____Dora = require("Dora")
local Color = ____Dora.Color
local Rect = ____Dora.Rect
local Vec2 = ____Dora.Vec2
local ____run = require("Script.watch.run")
local mmss = ____run.mmss
local ____platform = require("Script.watch.platform")
local ZERO_SAFE_INSETS = ____platform.ZERO_SAFE_INSETS
local ____target = require("Script.watch.target")
local getActiveTarget = ____target.getActiveTarget
local ____reload_wheel = require("Script.watch.fe.ui.reload_wheel")
local RELOAD_GRID = ____reload_wheel.RELOAD_GRID
local drawReloadPatternGlyph = ____reload_wheel.drawReloadPatternGlyph
local ____talent_catalog = require("Script.watch.fe.ui.talent_catalog")
local PICKUP_ORDER = ____talent_catalog.PICKUP_ORDER
local deriveMarchTitle = ____talent_catalog.deriveMarchTitle
local drawBrushArc = ____talent_catalog.drawBrushArc
local drawPickupGlyph = ____talent_catalog.drawPickupGlyph
local drawTalentGlyph = ____talent_catalog.drawTalentGlyph
local pickupMetaOf = ____talent_catalog.pickupMetaOf
local rankChinese = ____talent_catalog.rankChinese
local resolveTalentVisual = ____talent_catalog.resolveTalentVisual
local weaponMetaOf = ____talent_catalog.weaponMetaOf
local ____theme = require("Script.watch.fe.theme")
local PALETTE = ____theme.PALETTE
local drawBlossomDot = ____theme.drawBlossomDot
local drawDiamond = ____theme.drawDiamond
local drawFiligreeCorners = ____theme.drawFiligreeCorners
local drawHairline = ____theme.drawHairline
local drawLoneSeal = ____theme.drawLoneSeal
local drawMistCurve = ____theme.drawMistCurve
local drawSilkKeycap = ____theme.drawSilkKeycap
local drawSilkRibbon = ____theme.drawSilkRibbon
local drawSilkVeil = ____theme.drawSilkVeil
local fillRadialGlow = ____theme.fillRadialGlow
local fillVGradRect = ____theme.fillVGradRect
local themeOf = ____theme.themeOf
local toChineseUpper = ____theme.toChineseUpper
local toColor = ____theme.toColor
local SEAL_DURATION = 0.24
local ABSORB_DURATION = 0.32
local SEGMENT_BANNER_DURATION = 1.45
local DEATH_RECAP_DURATION = 1.85
local AUTO_REEXPAND_IDLE_SEC = 1.25
local EXPANDED_FOCUS_SCALE = 0.25
local TWO_PI = math.pi * 2
local function clamp(v, lo, hi)
	return v < lo and lo or (v > hi and hi or v)
end
local function easeOutCubic(t)
	local u = 1 - clamp(t, 0, 1)
	return 1 - u * u * u
end
local function easeInOutQuad(t)
	local x = clamp(t, 0, 1)
	return x < 0.5 and 2 * x * x or 1 - (-2 * x + 2) ^ 2 * 0.5
end
--- 计算三选一筹签卡的 UI 坐标矩形（展卷态与收束态单一布局真源，
-- 同时服务于渲染、鼠标点击、触屏直点热区与 verify-story-roguelike.lua 回归校验）。
function ____exports.computeRoguelikeCardRects(uiW, uiH, count, expanded, touchMode, safeTop)
	if touchMode == nil then
		touchMode = false
	end
	if safeTop == nil then
		safeTop = 0
	end
	local out = {}
	if count <= 0 then
		return out
	end
	if expanded then
		local cardW = touchMode and 220 or 210
		local cardH = touchMode and 248 or 244
		local gap = math.min(
			18,
			math.max(
				10,
				(uiW - 80 - count * cardW) / math.max(1, count - 1)
			)
		)
		local actualW = math.min(cardW, (uiW - 64 - gap * (count - 1)) / count)
		local totalW = count * actualW + (count - 1) * gap
		local startX = (uiW - totalW) * 0.5
		local y = math.max(138, uiH - 122 - safeTop - cardH)
		local i = 0
		do
			i = 0
			while i < count do
				out[#out + 1] = Rect(startX + i * (actualW + gap), y, actualW, cardH)
				i = i + 1
			end
		end
		return out
	end
	local cardW = touchMode and 202 or 188
	local cardH = touchMode and 48 or 40
	local gap = 12
	local totalW = count * cardW + (count - 1) * gap
	local startX = (uiW - totalW) * 0.5
	local y = uiH - (touchMode and 116 or 106) - safeTop
	local i = 0
	do
		i = 0
		while i < count do
			out[#out + 1] = Rect(startX + i * (cardW + gap), y, cardW, cardH)
			i = i + 1
		end
	end
	return out
end
local function stageOrderNumeral(roomKey)
	if roomKey == "escort1" or roomKey == "s1-crossroad" then
		return "壹"
	end
	if roomKey == "escort2" or roomKey == "s2-drygoods" then
		return "贰"
	end
	if roomKey == "escort3" or roomKey == "s3-archway" then
		return "叁"
	end
	if roomKey == "escort4" or roomKey == "c1-yard" then
		return "肆"
	end
	if roomKey == "escort5" or roomKey == "c2-granary" then
		return "伍"
	end
	return "壹"
end
local function stageReadableName(roomKey)
	if roomKey == "escort1" then
		return "城外巷路 · 第一段"
	end
	if roomKey == "escort2" then
		return "粮棚取材 · 第二段"
	end
	if roomKey == "escort3" then
		return "山腰工台 · 第三段"
	end
	if roomKey == "escort4" then
		return "夜山窄道 · 第四段"
	end
	if roomKey == "escort5" then
		return "塔前山道 · 第五段"
	end
	return themeOf(roomKey).titleZh
end
function ____exports.computeEscortDeathButtons(uiW, uiH)
	local cx = uiW * 0.5
	local panelH = math.min(
		390,
		math.max(320, uiH - 170)
	)
	local py = (uiH - panelH) * 0.5
	local btnW = 216
	local btnH = 44
	local btnY = py + 34
	local gap = 28
	return {
		retry = Rect(cx - btnW - gap * 0.5, btnY, btnW, btnH),
		title = Rect(cx + gap * 0.5, btnY, btnW, btnH)
	}
end
____exports.RoguelikeUiPlugin = __TS__Class()
local RoguelikeUiPlugin = ____exports.RoguelikeUiPlugin
RoguelikeUiPlugin.name = "RoguelikeUiPlugin"
function RoguelikeUiPlugin.prototype.____constructor(self, contract, getHudSelected, setHudSelected)
	self.id = "fe-roguelike-ui"
	self.drawerState = "hidden"
	self.manualCompact = false
	self.expandAnimT = 0
	self.staggerTime = 0
	self.idleSinceMove = 0
	self.hoverSlot = -1
	self.focusedSlot = 0
	self.cardLiftT = {0, 0, 0}
	self.focusScale = 1
	self.animTime = 0
	self.lastOffers = {}
	self.lastRanks = {}
	self.lastCardBoxes = {}
	self.lastUiW = 1280
	self.lastUiH = 720
	self.lastTouchMode = false
	self.lastSafeTop = 0
	self.expandToggleBox = Rect(0, 0, 0, 0)
	self.ledgerButtonBox = Rect(0, 0, 0, 0)
	self.ledgerCloseBox = Rect(0, 0, 0, 0)
	self.ledgerPanelBox = Rect(0, 0, 0, 0)
	self.crestPulseMap = {}
	self.hpBarPulseT = 0
	self.xiaomanRippleT = 0
	self.ledgerOpen = false
	self.ledgerAnimT = 0
	self.pickupBounceMap = {}
	self.pickupShakeMap = {}
	self.pickupPops = {}
	self.lastSuppliesShown = {}
	self.segmentBannerT = 0
	self.segmentBannerHeadline = ""
	self.segmentBannerSub = ""
	self.deathSelected = 0
	self.deathRecapT = 0
	self.lastMarchTitle = "初启北行"
	self.lastGuardArcActive = false
	self.lastReloadArcActive = false
	self.lastCraftRingActive = false
	self.contract = contract
	self.getHudSelected = getHudSelected
	self.setHudSelected = setHudSelected
end
function RoguelikeUiPlugin.prototype.canPickTalent(self)
	return not self.ledgerOpen and self.deathRecapT <= 0.15 and (self.drawerState == "expanded" or self.drawerState == "compact")
end
function RoguelikeUiPlugin.prototype.isExpanded(self)
	return self.drawerState == "expanded"
end
function RoguelikeUiPlugin.prototype.isLedgerOpen(self)
	return self.ledgerOpen
end
function RoguelikeUiPlugin.prototype.isModalOverlayActive(self)
	return self.ledgerOpen or self.deathRecapT > 0.05
end
function RoguelikeUiPlugin.prototype.isSuppressingRoomBanner(self)
	return self.ledgerOpen or self.deathRecapT > 0.05 or self.drawerState == "expanded" or self.drawerState == "sealing" or self.segmentBannerT > 0.05
end
function RoguelikeUiPlugin.prototype.openLedger(self)
	self.ledgerOpen = true
	self.ledgerAnimT = 0
end
function RoguelikeUiPlugin.prototype.closeLedger(self)
	self.ledgerOpen = false
end
function RoguelikeUiPlugin.prototype.toggleLedger(self)
	if self.ledgerOpen then
		self:closeLedger()
	else
		self:openLedger()
	end
end
function RoguelikeUiPlugin.prototype.setCompact(self, compact)
	self.manualCompact = compact
	if #self.lastOffers > 0 and self.sealAnim == nil then
		self.drawerState = compact and "compact" or "expanded"
		if not compact then
			self.expandAnimT = 0
			self.staggerTime = 0
		end
	end
end
function RoguelikeUiPlugin.prototype.triggerTestDeathRecap(self, roomKey, ranks, weapon)
	if weapon == nil then
		weapon = "standard_gun"
	end
	self:showDeathRecap(roomKey, ranks, weapon, 0)
end
function RoguelikeUiPlugin.prototype.showDeathRecap(self, roomKey, ranks, weapon, seed)
	local total = 0
	local copy = {}
	for k in pairs(ranks) do
		if ranks[k] > 0 then
			copy[k] = ranks[k]
			total = total + ranks[k]
		end
	end
	self.deathRecapSnap = {
		roomKey = roomKey,
		stageName = stageReadableName(roomKey),
		ranks = copy,
		totalRanks = total,
		weaponId = weapon,
		seed = seed
	}
	self.deathRecapT = DEATH_RECAP_DURATION
end
function RoguelikeUiPlugin.prototype.triggerTestSegmentBanner(self, roomKey, nextKey)
	if nextKey == nil then
		nextKey = ""
	end
	self.segmentBannerHeadline = stageOrderNumeral(roomKey) .. "程告破"
	self.segmentBannerSub = nextKey ~= "" and "渐近北塔 · 前往" .. themeOf(nextKey).shortNameZh or "渐近北塔 · 筹策犹在"
	self.segmentBannerT = SEGMENT_BANNER_DURATION
end
function RoguelikeUiPlugin.prototype.getTalentCardRects(self, uiW, uiH, count, touchMode, safeTop)
	if touchMode == nil then
		touchMode = false
	end
	if safeTop == nil then
		safeTop = 0
	end
	if not self:canPickTalent() then
		return {}
	end
	local useExpanded = self.drawerState ~= "compact"
	return ____exports.computeRoguelikeCardRects(
		uiW,
		uiH,
		count,
		useExpanded,
		touchMode,
		safeTop
	)
end
function RoguelikeUiPlugin.prototype.getLedgerButtonRect(self)
	return self.ledgerButtonBox
end
function RoguelikeUiPlugin.prototype.getExpandToggleRect(self)
	return self.expandToggleBox
end
function RoguelikeUiPlugin.prototype.getState(self)
	return {
		drawerState = self.drawerState,
		offers = __TS__ArraySlice(self.lastOffers),
		focusedSlot = self.focusedSlot,
		focusTimeScale = self.focusScale,
		ledgerOpen = self.ledgerOpen,
		sealingActive = self.drawerState == "sealing",
		absorbingActive = self.drawerState == "absorbing",
		segmentBannerActive = self.segmentBannerT > 0.01,
		deathRecapActive = self.deathRecapT > 0.01,
		deathRecapRoom = self.deathRecapSnap ~= nil and self.deathRecapSnap.roomKey or "",
		deathRecapCount = self.deathRecapSnap ~= nil and self.deathRecapSnap.totalRanks or 0,
		marchTitle = self.lastMarchTitle,
		suppliesShown = __TS__ArraySlice(self.lastSuppliesShown),
		activeGuardArc = self.lastGuardArcActive,
		activeReloadArc = self.lastReloadArcActive,
		activeCraftRing = self.lastCraftRingActive,
		lastCardBoxes = __TS__ArraySlice(self.lastCardBoxes),
		ledgerButtonBox = self.ledgerButtonBox,
		expandToggleBox = self.expandToggleBox
	}
end
function RoguelikeUiPlugin.prototype.onBindPlay(self, _p, view)
	self.deathRecapSnap = nil
	self.deathRecapT = 0
	self.deathSelected = 0
	local rg = view.roguelike
	self.manualCompact = false
	self.expandAnimT = 0
	self.staggerTime = 0
	self.idleSinceMove = 0
	self.hoverSlot = -1
	self.focusedSlot = 0
	self.cardLiftT = {0, 0, 0}
	self.sealAnim = nil
	self.ledgerOpen = false
	self.ledgerAnimT = 0
	self.pickupBounceMap = {}
	self.pickupShakeMap = {}
	self.pickupPops = {}
	self.crestPulseMap = {}
	self.hpBarPulseT = 0
	self.xiaomanRippleT = 0
	self.lastOffers = __TS__ArraySlice(rg.offers)
	self.lastRanks = {}
	for k in pairs(rg.ranks) do
		self.lastRanks[k] = rg.ranks[k]
	end
	self.drawerState = #rg.offers > 0 and "expanded" or "hidden"
	self.focusScale = 1
	if self.contract ~= nil then
		self.contract:setFocusTimeScale(1)
	end
	self:resetInputEdges()
end
function RoguelikeUiPlugin.prototype.resetInputEdges(self)
end
function RoguelikeUiPlugin.prototype.startSealAnimation(self, talentId, ctx)
	local pickedSlot = __TS__ArrayIndexOf(self.lastOffers, talentId)
	if pickedSlot < 0 then
		pickedSlot = clamp(
			self.focusedSlot,
			0,
			math.max(0, #self.lastOffers - 1)
		)
	end
	local boxes = #self.lastCardBoxes > 0 and __TS__ArraySlice(self.lastCardBoxes) or ____exports.computeRoguelikeCardRects(
		ctx.uiW,
		ctx.uiH,
		math.max(1, #self.lastOffers),
		self.drawerState ~= "compact",
		ctx.input:isTouchMode(),
		(ctx.safeUi or ZERO_SAFE_INSETS).top
	)
	local pickedBox = boxes[pickedSlot + 1] or Rect(ctx.uiW * 0.5 - 100, ctx.uiH * 0.5 - 60, 200, 120)
	local meta = resolveTalentVisual(talentId, ctx.view.roguelike)
	self.sealAnim = {
		talentId = talentId,
		pickedSlot = pickedSlot,
		pickedBox = pickedBox,
		allBoxes = boxes,
		allOffers = __TS__ArraySlice(self.lastOffers),
		elapsed = 0,
		sealDuration = SEAL_DURATION,
		absorbDuration = ABSORB_DURATION,
		targetKind = meta.absorbTarget,
		fromExpanded = self.drawerState ~= "compact",
		arrivedPulsed = false
	}
	self.drawerState = "sealing"
	self.hoverSlot = -1
	ctx.input:vibrate(0.024)
	if ctx.view.backCarry.active then
		self.xiaomanRippleT = 0.78
	end
end
function RoguelikeUiPlugin.prototype.detectPickedTalentFromRankDiff(self, nowRanks)
	for k in pairs(nowRanks) do
		if (nowRanks[k] or 0) > (self.lastRanks[k] or 0) then
			return k
		end
	end
	return self.lastOffers[clamp(
		self.focusedSlot,
		0,
		math.max(0, #self.lastOffers - 1)
	) + 1] or ""
end
function RoguelikeUiPlugin.prototype.update(self, ctx)
	local rg = ctx.view.roguelike
	local safe = ctx.safeUi or ZERO_SAFE_INSETS
	local touchMode = ctx.input:isTouchMode()
	self.lastUiW = ctx.uiW
	self.lastUiH = ctx.uiH
	self.lastTouchMode = touchMode
	self.lastSafeTop = safe.top
	self.lastMarchTitle = deriveMarchTitle(rg).title
	if ctx.paused then
		self:resetInputEdges()
		return
	end
	local udt = math.max(0, ctx.uiDt)
	self.animTime = self.animTime + udt
	if ctx.events.segmentDone and ctx.events.segmentKey ~= "" then
		self.segmentBannerHeadline = stageOrderNumeral(ctx.events.segmentKey) .. "程告破"
		self.segmentBannerSub = ctx.events.segmentNext ~= "" and "渐近北塔 · 前往" .. themeOf(ctx.events.segmentNext).shortNameZh or "渐近北塔 · 筹策犹在"
		self.segmentBannerT = SEGMENT_BANNER_DURATION
	end
	local summary = ctx.p.escortSummary
	if ctx.p.escortFailed and summary and self.deathRecapSnap == nil then
		self:showDeathRecap(summary.roomKey, summary.ranks, summary.equippedWeapon, summary.seed)
		self:closeLedger()
	end
	local fallen = ctx.events.fallenBuild
	if ctx.events.campaignFailedReset and fallen ~= nil then
		self:showDeathRecap(ctx.events.campaignFailedRoom, fallen.ranks, fallen.weaponId, fallen.seed)
		self:closeLedger()
	end
	if ctx.events.pickupTaken and ctx.events.pickupKind ~= "" then
		self.pickupBounceMap[ctx.events.pickupKind] = 0.52
		local ____self_pickupPops_0 = self.pickupPops
		____self_pickupPops_0[#____self_pickupPops_0 + 1] = {kind = ctx.events.pickupKind, timer = 0.72, maxTimer = 0.72}
		if #self.pickupPops > 6 then
			table.remove(self.pickupPops, 1)
		end
	end
	if ctx.events.pickupRejected and ctx.events.pickupRejectedKind ~= "" then
		self.pickupShakeMap[ctx.events.pickupRejectedKind] = 0.42
	end
	if self.segmentBannerT > 0 then
		self.segmentBannerT = math.max(0, self.segmentBannerT - udt)
	end
	if self.hpBarPulseT > 0 then
		self.hpBarPulseT = math.max(0, self.hpBarPulseT - udt)
	end
	if self.xiaomanRippleT > 0 then
		self.xiaomanRippleT = math.max(0, self.xiaomanRippleT - udt)
	end
	for k in pairs(self.crestPulseMap) do
		if self.crestPulseMap[k] > 0 then
			self.crestPulseMap[k] = math.max(0, self.crestPulseMap[k] - udt)
		end
	end
	for k in pairs(self.pickupBounceMap) do
		if self.pickupBounceMap[k] > 0 then
			self.pickupBounceMap[k] = math.max(0, self.pickupBounceMap[k] - udt)
		end
	end
	for k in pairs(self.pickupShakeMap) do
		if self.pickupShakeMap[k] > 0 then
			self.pickupShakeMap[k] = math.max(0, self.pickupShakeMap[k] - udt)
		end
	end
	local pi = 0
	local pw = 0
	do
		pi = 0
		while pi < #self.pickupPops do
			local pop = self.pickupPops[pi + 1]
			pop.timer = pop.timer - udt
			if pop.timer > 0 then
				self.pickupPops[pw + 1] = pop
				pw = pw + 1
			end
			pi = pi + 1
		end
	end
	__TS__ArraySetLength(self.pickupPops, pw)
	if self.deathRecapT > 0 then
		local elapsedRecap = DEATH_RECAP_DURATION - self.deathRecapT
		local wantSkip = elapsedRecap > 0.25 and (math.abs(ctx.input.moveX) > 0.2 or ctx.input.uiPressed or ctx.input.fire.pressed or ctx.input.interact.pressed or ctx.input.navConfirm)
		self.deathRecapT = math.max(ctx.p.escortFailed and 0.5 or 0, self.deathRecapT - udt * (wantSkip and 4.2 or 1))
	end
	local hadOffers = #self.lastOffers > 0
	local hasOffers = #rg.offers > 0
	if ctx.events.talentPicked and ctx.events.talentPickedId ~= "" then
		self:startSealAnimation(ctx.events.talentPickedId, ctx)
	elseif hadOffers and not hasOffers and self.sealAnim == nil then
		local diffId = self:detectPickedTalentFromRankDiff(rg.ranks)
		if diffId ~= "" then
			self:startSealAnimation(diffId, ctx)
		end
	elseif not hadOffers and hasOffers then
		self.sealAnim = nil
		self.drawerState = "expanded"
		self.manualCompact = false
		self.expandAnimT = 0
		self.staggerTime = 0
		self.idleSinceMove = 0
		self.hoverSlot = -1
		self.cardLiftT = {}
		local ci = 0
		do
			ci = 0
			while ci < #rg.offers do
				local ____self_cardLiftT_1 = self.cardLiftT
				____self_cardLiftT_1[#____self_cardLiftT_1 + 1] = 0
				ci = ci + 1
			end
		end
		ctx.audio:playUi("ui:talent_appear", "assets/audio/ui/talent_appear.ogg", 0.68, 0.25)
	end
	if self.sealAnim ~= nil then
		local ____self_sealAnim_2, ____elapsed_3 = self.sealAnim, "elapsed"
		____self_sealAnim_2[____elapsed_3] = ____self_sealAnim_2[____elapsed_3] + udt
		local totalDur = self.sealAnim.sealDuration + self.sealAnim.absorbDuration
		if self.sealAnim.elapsed < self.sealAnim.sealDuration then
			self.drawerState = "sealing"
		elseif self.sealAnim.elapsed < totalDur then
			self.drawerState = "absorbing"
		else
			if not self.sealAnim.arrivedPulsed then
				self.sealAnim.arrivedPulsed = true
				self.crestPulseMap[self.sealAnim.talentId] = 0.72
				if self.sealAnim.targetKind == "hp" then
					self.hpBarPulseT = 0.7
				end
			end
			self.sealAnim = nil
			self.drawerState = hasOffers and (self.manualCompact and "compact" or "expanded") or "hidden"
		end
	elseif not hasOffers then
		self.drawerState = "hidden"
	end
	local modalBlocking = ctx.p.escortFailed or ctx.view.reloadSession.active or ctx.view.craftBench.active
	self:processLedgerAndCardInputs(ctx, rg, modalBlocking)
	if self.sealAnim == nil and hasOffers then
		local movingOrActing = math.abs(ctx.input.moveX) > 0.15 or math.abs(ctx.input.moveY) > 0.15 or ctx.input.jump.pressed or ctx.input.fire.pressed and self.hoverSlot < 0 or modalBlocking
		if self.drawerState == "expanded" then
			self.expandAnimT = math.min(1, self.expandAnimT + udt / 0.22)
			self.staggerTime = self.staggerTime + udt
			if movingOrActing then
				self.drawerState = "compact"
				ctx.p.talentModalActive = false
				self.idleSinceMove = 0
			end
		elseif self.drawerState == "compact" then
			if movingOrActing or ctx.input.fire.held or self.ledgerOpen or self.deathRecapT > 0.05 then
				self.idleSinceMove = 0
			elseif not self.manualCompact then
				self.idleSinceMove = self.idleSinceMove + udt
				if self.idleSinceMove >= AUTO_REEXPAND_IDLE_SEC then
					self.drawerState = "expanded"
					ctx.p.talentModalActive = true
					self.expandAnimT = 0
					self.staggerTime = 0
					self.idleSinceMove = 0
				end
			end
		end
	end
	while #self.cardLiftT < #rg.offers do
		local ____self_cardLiftT_4 = self.cardLiftT
		____self_cardLiftT_4[#____self_cardLiftT_4 + 1] = 0
	end
	local li = 0
	do
		li = 0
		while li < #rg.offers do
			local isHot = ctx.input.inputMode == "gamepad" and li == self.focusedSlot or ctx.input.inputMode ~= "gamepad" and li == self.hoverSlot
			local target = isHot and 1 or 0
			local ____self_cardLiftT_5, ____temp_6 = self.cardLiftT, li + 1
			____self_cardLiftT_5[____temp_6] = ____self_cardLiftT_5[____temp_6] + (target - self.cardLiftT[li + 1]) * math.min(1, udt * 14)
			li = li + 1
		end
	end
	local wantSlowFocus = not modalBlocking and self.deathRecapT <= 0.05 and (self.ledgerOpen or self.drawerState == "expanded" and hasOffers)
	local targetScale = wantSlowFocus and EXPANDED_FOCUS_SCALE or 1
	local speed = wantSlowFocus and 5.2 or 6
	if self.focusScale < targetScale then
		self.focusScale = math.min(targetScale, self.focusScale + udt * speed)
	elseif self.focusScale > targetScale then
		self.focusScale = math.max(targetScale, self.focusScale - udt * speed)
	end
	if self.contract ~= nil then
		self.contract:setFocusTimeScale(self.focusScale)
	end
	if not ctx.view.reloadSession.active then
		ctx.audio:setWorldPlaySpeed(math.max(
			0.25,
			math.min(1, self.focusScale)
		))
	end
	if self.ledgerOpen then
		self.ledgerAnimT = math.min(1, self.ledgerAnimT + udt / 0.2)
	end
	self.lastOffers = __TS__ArraySlice(rg.offers)
	self.lastRanks = {}
	for k in pairs(rg.ranks) do
		self.lastRanks[k] = rg.ranks[k]
	end
	if hasOffers then
		self.lastCardBoxes = self:getTalentCardRects(
			ctx.uiW,
			ctx.uiH,
			#rg.offers,
			touchMode,
			safe.top
		)
	else
		self.lastCardBoxes = {}
	end
end
function RoguelikeUiPlugin.prototype.processLedgerAndCardInputs(self, ctx, rg, modalBlocking)
	local touchMode = ctx.input:isTouchMode()
	local useUiPtr = ctx.input.uiInside or ctx.input.uiPressed or ctx.input.uiHeld
	local ptrX = (useUiPtr and ctx.input.uiX or ctx.input.mx) / ctx.uiScale
	local ptrY = (useUiPtr and ctx.input.uiY or ctx.input.my) / ctx.uiScale
	local ____useUiPtr_7
	if useUiPtr then
		____useUiPtr_7 = ctx.input.uiInside
	else
		____useUiPtr_7 = ctx.input.inside
	end
	local inside = ____useUiPtr_7
	local ptr = Vec2(ptrX, ptrY)
	local leftClick = ctx.input.uiPressed or not touchMode and ctx.input.inputMode == "kbm" and ctx.input.fire.pressed
	local vPressed = ctx.input.ledgerTogglePressed
	local escPressed = ctx.input.pause.pressed
	local backPressed = ctx.input.craftCancel or ctx.input.navBack or not touchMode and ctx.input.uiRightPressed
	if ctx.input.touchZoneTap == "ledger:toggle" and rg.active and not modalBlocking then
		ctx.input.touchZoneTap = ""
		self:toggleLedgerWithSound(ctx)
		return
	end
	if ctx.input.talentToggle and #rg.offers > 0 and not modalBlocking then
		ctx.input.talentToggle = false
		local nextCompact = self.drawerState == "expanded"
		self:setCompact(nextCompact)
		ctx.p.talentModalActive = not nextCompact
		ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.45, 0.045)
		return
	end
	if ctx.input.touchZoneTap == "talent:toggle" and #rg.offers > 0 and not modalBlocking then
		ctx.input.touchZoneTap = ""
		local nextCompact = self.drawerState == "expanded"
		self:setCompact(nextCompact)
		ctx.p.talentModalActive = not nextCompact
		ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045)
		return
	end
	if vPressed and rg.active and not modalBlocking then
		self:toggleLedgerWithSound(ctx)
		return
	end
	if self.ledgerOpen then
		if modalBlocking or escPressed or backPressed then
			self.ledgerOpen = false
			ctx.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08)
			return
		end
		if leftClick and inside then
			if self.ledgerCloseBox:containsPoint(ptr) or not self.ledgerPanelBox:containsPoint(ptr) then
				self.ledgerOpen = false
				ctx.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08)
			end
		end
		return
	end
	if rg.active and not modalBlocking and leftClick and inside and self.ledgerButtonBox.width > 0 and self.ledgerButtonBox:containsPoint(ptr) then
		self:toggleLedgerWithSound(ctx)
		return
	end
	if #rg.offers > 0 and not modalBlocking and leftClick and inside and self.expandToggleBox.width > 0 and self.expandToggleBox:containsPoint(ptr) then
		local nextCompact = self.drawerState == "expanded"
		self:setCompact(nextCompact)
		ctx.p.talentModalActive = not nextCompact
		ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045)
		return
	end
	if #rg.offers > 0 and not modalBlocking and self.sealAnim == nil then
		if ctx.input.inputMode == "gamepad" then
			local hudSel = self.getHudSelected ~= nil and self.getHudSelected() or self.focusedSlot
			local clamped = clamp(hudSel, 0, #rg.offers - 1)
			if clamped ~= self.focusedSlot then
				self.focusedSlot = clamped
				ctx.audio:playUi("ui:talent_hover", "assets/audio/ui/menu_hover.ogg", 0.45, 0.045)
			end
			self.hoverSlot = -1
		elseif not touchMode and inside then
			local boxes = self:getTalentCardRects(
				ctx.uiW,
				ctx.uiH,
				#rg.offers,
				false,
				(ctx.safeUi or ZERO_SAFE_INSETS).top
			)
			local hit = -1
			local i = 0
			do
				i = 0
				while i < #boxes do
					if boxes[i + 1]:containsPoint(ptr) then
						hit = i
						break
					end
					i = i + 1
				end
			end
			if hit ~= self.hoverSlot then
				self.hoverSlot = hit
				if hit >= 0 then
					self.focusedSlot = hit
					if self.setHudSelected ~= nil then
						self.setHudSelected(hit)
					end
					ctx.audio:playUi("ui:talent_hover", "assets/audio/ui/menu_hover.ogg", 0.44, 0.045)
				end
			end
		else
			self.hoverSlot = -1
		end
	else
		self.hoverSlot = -1
	end
end
function RoguelikeUiPlugin.prototype.toggleLedgerWithSound(self, ctx)
	if self.ledgerOpen then
		self.ledgerOpen = false
		ctx.audio:playUi("ui:ledger_close", "assets/audio/ui/pause_close.ogg", 0.54, 0.08)
	else
		self.ledgerOpen = true
		self.ledgerAnimT = 0
		ctx.audio:playUi("ui:ledger_open", "assets/audio/ui/pause_open.ogg", 0.56, 0.08)
	end
end
function RoguelikeUiPlugin.prototype.drawActorsOverlay(self, fgDraw, fgGlow, _worldArt, ctx)
	local p = ctx.p
	local rg = ctx.view.roguelike
	local cam = ctx.cam
	self.lastGuardArcActive = false
	self.lastReloadArcActive = false
	self.lastCraftRingActive = false
	if ctx.view.visualMode == "museum" then
		return
	end
	local bi = 0
	do
		bi = 0
		while bi < #p.boxes do
			do
				local b = p.boxes[bi + 1]
				if b.broken == true or b.hidden == true or b.id == nil then
					goto __continue147
				end
				local ps = p.run.props[b.id]
				if ps == nil then
					goto __continue147
				end
				local depth = b.depth ~= nil and (b.depth.min + b.depth.max) * 0.5 or 0
				local x0 = cam:sx(b.x0)
				local x1 = cam:sx(b.x1)
				local y0 = cam:sy(b.y0, depth)
				local y1 = cam:sy(b.y1, depth)
				local bw = x1 - x0
				local bh = y1 - y0
				if bw <= 2 or bh <= 2 then
					goto __continue147
				end
				if ps.wedge == true then
					local ww = math.max(
						6,
						cam:len(6.5)
					)
					local wh = math.max(
						7,
						cam:len(8)
					)
					fgDraw:drawPolygon(
						{
							Vec2(x0 - ww * 0.7, y0),
							Vec2(x0 + ww * 0.45, y0),
							Vec2(x0 + ww * 0.2, y0 + wh),
							Vec2(x0 - ww * 0.25, y0 + wh * 0.55)
						},
						toColor(PALETTE.emerald, 220),
						1.1,
						toColor(PALETTE.moonPale, 220)
					)
					fgDraw:drawPolygon(
						{
							Vec2(x1 + ww * 0.7, y0),
							Vec2(x1 - ww * 0.45, y0),
							Vec2(x1 - ww * 0.2, y0 + wh),
							Vec2(x1 + ww * 0.25, y0 + wh * 0.55)
						},
						toColor(PALETTE.emerald, 220),
						1.1,
						toColor(PALETTE.moonPale, 220)
					)
					fgDraw:drawSegment(
						Vec2(x0 + 2, y1 - 1),
						Vec2(x1 - 2, y1 - 1),
						1.6,
						toColor(PALETTE.emerald, 210)
					)
				end
				if ps.hp == 1 and not ps.broken then
					local mx = (x0 + x1) * 0.5
					fgDraw:drawSegment(
						Vec2(mx - bw * 0.14, y1 - bh * 0.08),
						Vec2(mx + bw * 0.06, y0 + bh * 0.52),
						1.4,
						Color(14, 12, 16, 220)
					)
					fgDraw:drawSegment(
						Vec2(mx + bw * 0.06, y0 + bh * 0.52),
						Vec2(mx - bw * 0.08, y0 + bh * 0.14),
						1.3,
						Color(14, 12, 16, 220)
					)
					fgDraw:drawSegment(
						Vec2(mx + bw * 0.06, y0 + bh * 0.52),
						Vec2(mx + bw * 0.22, y0 + bh * 0.34),
						1,
						Color(214, 186, 146, 150)
					)
				end
			end
			::__continue147::
			bi = bi + 1
		end
	end
	if p.childMode or not p.player.alive then
		return
	end
	local pl = p.player
	local px = cam:sx(pl.x)
	local pyCenter = cam:sy(pl.y + pl.h * 0.56, pl.depth)
	local headY = cam:sy(pl.y + pl.h + 10, pl.depth)
	local facing = pl.facing >= 0 and 1 or -1
	local guardRank = rg.ranks.guard or 0
	if rg.activeInvulnTicks > 0 and guardRank > 0 then
		self.lastGuardArcActive = true
		local frac = clamp(
			rg.activeInvulnTicks / math.max(1, rg.invulnTicksNow),
			0,
			1
		)
		local arcR = math.max(
			18,
			cam:len(20)
		)
		local halfSpan = (0.35 + 0.85 * frac) * math.pi * 0.55
		local baseAngle = facing > 0 and 0 or math.pi
		drawBrushArc(
			fgDraw,
			px + facing * cam:len(4),
			pyCenter,
			arcR,
			arcR * 1.18,
			baseAngle - halfSpan,
			baseAngle + halfSpan,
			2.4,
			toColor(
				PALETTE.emerald,
				math.floor(140 + 95 * frac + 0.5)
			),
			14
		)
		drawBrushArc(
			fgGlow,
			px + facing * cam:len(4),
			pyCenter,
			arcR * 1.12,
			arcR * 1.28,
			baseAngle - halfSpan * 0.82,
			baseAngle + halfSpan * 0.82,
			1.3,
			toColor(
				PALETTE.moonPale,
				math.floor(90 * frac + 0.5)
			),
			12
		)
	end
	if rg.activeReloadTicks > 0 and not ctx.view.reloadSession.active then
		self.lastReloadArcActive = true
		local totalRel = math.max(1, rg.reloadTicksNow)
		local prog = clamp(1 - rg.activeReloadTicks / totalRel, 0, 1)
		local rx = px + facing * cam:len(14)
		local ry = headY + cam:len(4)
		local rr = math.max(
			9,
			cam:len(10)
		)
		local hasReloadRank = (rg.ranks.focus or 0) > 0
		local arcCol = hasReloadRank and PALETTE.amberCore or PALETTE.silkLine
		drawBrushArc(
			fgDraw,
			rx,
			ry,
			rr,
			rr,
			math.pi * 0.15,
			math.pi * 0.85,
			1.4,
			toColor(PALETTE.inkWash, 160),
			10
		)
		local endA = math.pi * 0.85 - math.pi * 0.7 * prog
		drawBrushArc(
			fgDraw,
			rx,
			ry,
			rr,
			rr,
			endA,
			math.pi * 0.85,
			2.1,
			toColor(arcCol, 230),
			10
		)
		if hasReloadRank then
			local sparkX = rx + math.cos(endA) * rr
			local sparkY = ry + math.sin(endA) * rr
			fgGlow:drawDot(
				Vec2(sparkX, sparkY),
				2.8,
				toColor(PALETTE.amberCore, 240)
			)
			fillRadialGlow(
				fgGlow,
				sparkX,
				sparkY,
				9,
				9,
				toColor(PALETTE.amber, 70),
				Color(214, 186, 146, 0),
				10
			)
		end
	end
	if rg.activeCraftTicks > 0 then
		self.lastCraftRingActive = true
		local totalCraft = math.max(1, rg.craftTicksNow)
		local prog = clamp(rg.activeCraftTicks / totalCraft, 0, 1)
		local cx = px + facing * cam:len(12)
		local cy = headY + cam:len(8)
		local cr = math.max(
			11,
			cam:len(12)
		)
		drawBrushArc(
			fgDraw,
			cx,
			cy,
			cr,
			cr,
			0,
			TWO_PI,
			1.5,
			Color(14, 17, 25, 160),
			16
		)
		drawBrushArc(
			fgDraw,
			cx,
			cy,
			cr,
			cr,
			math.pi * 0.5,
			math.pi * 0.5 - TWO_PI * prog,
			2.4,
			toColor(PALETTE.amberCore, 240),
			16
		)
		local k = 0
		do
			k = 0
			while k < 4 do
				local ph = (self.animTime * 4.6 + k * 0.25) % 1
				local ang = k * 1.57 + ph * 1.4
				local sx = cx + math.cos(ang) * (cr + ph * 10)
				local sy = cy + math.sin(ang) * (cr + ph * 8) - ph * 6
				fgDraw:drawSegment(
					Vec2(sx - 2, sy),
					Vec2(sx + 2, sy + 1.5),
					1.3,
					toColor(
						PALETTE.amber,
						math.floor(215 * (1 - ph) + 0.5)
					)
				)
				k = k + 1
			end
		end
	end
	if self.xiaomanRippleT > 0.01 and ctx.view.backCarry.active then
		local p01 = 1 - self.xiaomanRippleT / 0.78
		local bx = px - facing * cam:len(8)
		local by = cam:sy(pl.y + pl.h * 0.68, pl.depth)
		local rr = cam:len(8) + easeOutCubic(p01) * cam:len(22)
		local alpha = (1 - p01) * 0.85
		drawBrushArc(
			fgGlow,
			bx,
			by,
			rr,
			rr,
			0,
			TWO_PI,
			1.5,
			toColor(
				PALETTE.amberCore,
				math.floor(180 * alpha + 0.5)
			),
			18
		)
		fillRadialGlow(
			fgGlow,
			bx,
			by,
			rr * 0.8,
			rr * 0.8,
			toColor(
				PALETTE.amber,
				math.floor(48 * alpha + 0.5)
			),
			Color(214, 186, 146, 0),
			12
		)
	end
end
function RoguelikeUiPlugin.prototype.drawFullSpeedUi(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx)
	local rg = ctx.view.roguelike
	local safe = ctx.safeUi or ZERO_SAFE_INSETS
	local modalBlocking = ctx.p.escortFailed or ctx.view.reloadSession.active or ctx.view.craftBench.active
	if rg.active and not modalBlocking and not self.ledgerOpen and self.deathRecapT <= 0.15 then
		if rg.showRouteTrack and #rg.stages > 0 then
			self:drawNorthwardTrack(
				uiDraw,
				uiInkDraw,
				uiArt,
				uiGlow,
				ctx,
				rg.stages,
				safe
			)
		end
		self:drawCrestAndSatchelHud(
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			ctx,
			rg,
			safe
		)
	else
		self.ledgerButtonBox = Rect(0, 0, 0, 0)
	end
	if not modalBlocking and not self.ledgerOpen and self.deathRecapT <= 0.15 then
		if self.sealAnim ~= nil then
			self:drawSealAndAbsorb(
				uiDraw,
				uiInkDraw,
				uiArt,
				uiGlow,
				ctx,
				rg,
				self.sealAnim
			)
		elseif #rg.offers > 0 then
			if self.drawerState == "expanded" then
				self:drawExpandedTalentCards(
					uiDraw,
					uiInkDraw,
					uiArt,
					uiGlow,
					ctx,
					rg,
					safe
				)
			elseif self.drawerState == "compact" then
				self:drawCompactTalentTallies(
					uiDraw,
					uiInkDraw,
					uiArt,
					ctx,
					rg,
					safe
				)
			end
		else
			self.expandToggleBox = Rect(0, 0, 0, 0)
		end
	else
		self.expandToggleBox = Rect(0, 0, 0, 0)
	end
	if self.segmentBannerT > 0.01 then
		self:drawSegmentClearRibbon(
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			ctx,
			safe
		)
	end
	if self.deathRecapT > 0.01 and self.deathRecapSnap ~= nil then
		self:drawDeathRecapOverlay(
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			ctx,
			self.deathRecapSnap
		)
	end
	if self.ledgerOpen and rg.active and not modalBlocking then
		self:drawBuildLedger(
			uiDraw,
			uiInkDraw,
			uiArt,
			uiGlow,
			ctx,
			rg,
			safe
		)
		return true
	end
	return self.drawerState == "expanded" and self.hoverSlot >= 0
end
function RoguelikeUiPlugin.prototype.drawNorthwardTrack(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, stages, safe)
	local cx = ctx.uiW * 0.5
	local y = ctx.uiH - (ctx.view.isRehearsal and 50 or 24) - safe.top
	local spanW = math.min(360, ctx.uiW * 0.34)
	local x0 = cx - spanW * 0.5
	local step = #stages > 1 and spanW / (#stages - 1) or 0
	drawSilkVeil(
		uiDraw,
		uiArt,
		"rg_track_veil",
		cx,
		y,
		spanW + 108,
		28,
		PALETTE.inkWash,
		0.56,
		-1
	)
	uiInkDraw:drawSegment(
		Vec2(x0, y + 3),
		Vec2(x0 + spanW, y + 3),
		0.9,
		toColor(PALETTE.silkDim, 130)
	)
	local curIdx = 0
	local i = 0
	do
		i = 0
		while i < #stages do
			if stages[i + 1].current then
				curIdx = i
				break
			end
			i = i + 1
		end
	end
	if curIdx > 0 then
		uiInkDraw:drawSegment(
			Vec2(x0, y + 3),
			Vec2(x0 + step * curIdx, y + 3),
			1.4,
			toColor(PALETTE.moonPale, 195)
		)
	end
	do
		i = 0
		while i < #stages do
			local st = stages[i + 1]
			local nx = x0 + step * i
			local ny = y + 3
			if st.current then
				local breathe = 0.82 + 0.18 * math.sin(self.animTime * 4.2)
				fillRadialGlow(
					uiGlow,
					nx,
					ny,
					14,
					14,
					toColor(PALETTE.rouge, 46 * breathe),
					Color(182, 58, 56, 0),
					10
				)
				drawBlossomDot(
					uiInkDraw,
					uiArt,
					"rg_st_cur_" .. tostring(i),
					nx,
					ny,
					13,
					PALETTE.rouge,
					0.96,
					4
				)
			elseif st.cleared then
				drawDiamond(
					uiInkDraw,
					nx,
					ny,
					4.2,
					4.2,
					toColor(PALETTE.moonPale, 225),
					0.8,
					toColor(PALETTE.cyan, 180)
				)
			elseif st.isBench or st.isFinal then
				fillRadialGlow(
					uiGlow,
					nx,
					ny,
					10,
					10,
					toColor(PALETTE.amber, 26),
					Color(214, 186, 146, 0),
					8
				)
				drawDiamond(
					uiInkDraw,
					nx,
					ny,
					4,
					4,
					Color(20, 22, 30, 210),
					1.1,
					toColor(PALETTE.amberCore, 215)
				)
			else
				drawDiamond(
					uiInkDraw,
					nx,
					ny,
					3.3,
					3.3,
					Color(16, 19, 27, 210),
					0.9,
					toColor(PALETTE.silkDim, 155)
				)
			end
			local labelCol = st.current and PALETTE.textBright or ((st.isBench or st.isFinal) and PALETTE.amberCore or (st.cleared and PALETTE.textMid or PALETTE.textDim))
			ctx.texts:put(
				"xs",
				st.label,
				nx,
				ny - 14,
				toColor(labelCol),
				0.5,
				0.5,
				"Center",
				0.4,
				st.current and 0.96 or 0.72,
				0.08
			)
			i = i + 1
		end
	end
end
function RoguelikeUiPlugin.prototype.drawCrestAndSatchelHud(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe)
	local bx = 28 + safe.left
	local hpBaseY = ctx.uiH - 72 - safe.top
	local p = ctx.p
	if self.hpBarPulseT > 0.01 then
		local pA = clamp(self.hpBarPulseT / 0.7, 0, 1)
		fillRadialGlow(
			uiGlow,
			bx + 130,
			hpBaseY + 16,
			140,
			28,
			toColor(PALETTE.moonPale, 44 * pA),
			Color(232, 236, 234, 0),
			12
		)
	end
	local ____p_isCampaign_13 = p.isCampaign
	if ____p_isCampaign_13 then
		local ____opt_8 = p.room.campaign
		local ____temp_12 = (____opt_8 and ____opt_8.chapter) == "S"
		if not ____temp_12 then
			local ____opt_10 = p.room.campaign
			____temp_12 = (____opt_10 and ____opt_10.chapter) == "C"
		end
		____p_isCampaign_13 = ____temp_12
	end
	local fearVisible = ____p_isCampaign_13 and (p.escort.fear > 0 or p.escort.state == "frozen" or p.escort.state == "calming")
	local row1Y = hpBaseY - (fearVisible and 52 or 24)
	local learnedIds = {}
	local baseOrder = {
		"vitality",
		"guard",
		"stride",
		"focus",
		"push_force",
		"echo_wide",
		"lantern_pierce",
		"salvage"
	}
	local i = 0
	do
		i = 0
		while i < #baseOrder do
			if (rg.ranks[baseOrder[i + 1]] or 0) > 0 then
				learnedIds[#learnedIds + 1] = baseOrder[i + 1]
			end
			i = i + 1
		end
	end
	for k in pairs(rg.ranks) do
		if (rg.ranks[k] or 0) > 0 and __TS__ArrayIndexOf(learnedIds, k) < 0 then
			learnedIds[#learnedIds + 1] = k
		end
	end
	local cursorX = bx
	local badgeH = 26
	local rowCenterY = row1Y + 6
	do
		i = 0
		while i < #learnedIds do
			local tid = learnedIds[i + 1]
			local rank = rg.ranks[tid] or 1
			local meta = resolveTalentVisual(tid, rg)
			local badgeW = 62
			local pulse = self.crestPulseMap[tid] or 0
			local activeNow = tid == "guard" and rg.activeInvulnTicks > 0 or tid == "focus" and rg.activeReloadTicks > 0 or tid == "salvage" and rg.activeCraftTicks > 0
			local glowBoost = math.max(
				pulse,
				activeNow and 0.55 + 0.35 * math.sin(self.animTime * 8) or 0
			)
			if glowBoost > 0.02 then
				fillRadialGlow(
					uiGlow,
					cursorX + badgeW * 0.5,
					rowCenterY,
					badgeW * 0.72,
					20,
					toColor(meta.accentCore, 46 * glowBoost),
					Color(meta.accent.r, meta.accent.g, meta.accent.b, 0),
					10
				)
			end
			uiDraw:drawRoundedRect(
				Rect(cursorX, rowCenterY - badgeH * 0.5, badgeW, badgeH),
				4,
				toColor(activeNow and PALETTE.inkWarm or PALETTE.inkWash, activeNow and 225 or 196),
				(activeNow or pulse > 0.05) and 1.3 or 0.85,
				toColor((activeNow or pulse > 0.05) and meta.accentCore or meta.accent, activeNow and 235 or 168)
			)
			drawTalentGlyph(
				uiInkDraw,
				cursorX + 15,
				rowCenterY,
				8.2,
				tid,
				meta.accent,
				0.96,
				meta.accentCore
			)
			ctx.texts:put(
				"xs",
				rankChinese(rank),
				cursorX + 41,
				rowCenterY,
				toColor(meta.accentCore),
				0.5,
				0.5,
				"Center",
				0,
				0.96,
				0.08
			)
			if tid == "guard" and rg.activeInvulnTicks > 0 then
				local frac = clamp(
					rg.activeInvulnTicks / math.max(1, rg.invulnTicksNow),
					0,
					1
				)
				uiInkDraw:drawSegment(
					Vec2(cursorX + 4, rowCenterY - badgeH * 0.5 + 2),
					Vec2(cursorX + 4 + (badgeW - 8) * frac, rowCenterY - badgeH * 0.5 + 2),
					2,
					toColor(PALETTE.emerald, 240)
				)
			end
			cursorX = cursorX + (badgeW + 6)
			i = i + 1
		end
	end
	local ledgerTouch = ctx.input:isTouchMode()
	local ledgerLabel = ctx.input.inputMode == "kbm" and "札记 V" or "札记"
	local ledgerW = ctx.input.inputMode == "kbm" and 64 or (ledgerTouch and 76 or 48)
	local ledgerH = ledgerTouch and math.max(badgeH, 36) or badgeH
	local ledgerRect = Rect(cursorX, rowCenterY - ledgerH * 0.5, ledgerW, ledgerH)
	self.ledgerButtonBox = ledgerRect
	local ptrX = (ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale
	local ptrY = (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale
	local ledgerHover = not ctx.input:isTouchMode() and (ctx.input.uiInside or ctx.input.inside) and ledgerRect:containsPoint(Vec2(ptrX, ptrY))
	uiDraw:drawRoundedRect(
		ledgerRect,
		4,
		toColor(ledgerHover and PALETTE.rougeSoft or PALETTE.inkWash, ledgerHover and 205 or 176),
		0.9,
		toColor(ledgerHover and PALETTE.amberCore or PALETTE.silkDim, ledgerHover and 225 or 155)
	)
	ctx.texts:put(
		"xs",
		ledgerLabel,
		ledgerRect.x + ledgerRect.width * 0.5,
		rowCenterY,
		toColor(ledgerHover and PALETTE.textBright or PALETTE.amberCore),
		0.5,
		0.5,
		"Center",
		0.6,
		0.92,
		0.08
	)
	local touchLandscape = ctx.input:shouldShowTouchControls() and ctx.uiW > ctx.uiH
	local row2Y = touchLandscape and rowCenterY - 30 or 28 + safe.bottom
	local wMeta = weaponMetaOf(rg.equippedWeapon)
	local shownItems = {}
	local shownKinds = {}
	do
		i = 0
		while i < #PICKUP_ORDER do
			local k = PICKUP_ORDER[i + 1]
			local cnt = rg.supplies[k] or 0
			if cnt > 0 then
				shownItems[#shownItems + 1] = {kind = k, count = cnt}
				shownKinds[#shownKinds + 1] = k
			end
			i = i + 1
		end
	end
	self.lastSuppliesShown = shownKinds
	if touchLandscape and self.drawerState == "expanded" then
		return
	end
	local woodCnt = rg.supplies.wood or 0
	local bellCnt = rg.supplies.bell or 0
	local craftReady = (rg.roomKey == "escort2" or rg.roomKey == "escort3") and (woodCnt >= 2 or woodCnt >= 1 and bellCnt >= 1) and rg.equippedWeapon == "standard_gun"
	local sx = bx
	local weaponW = 86
	local pillH = 24
	if not touchLandscape then
		local stripW = weaponW + 6 + #shownItems * 59 + (craftReady and 68 or 0) + 28
		drawSilkVeil(
			uiDraw,
			uiArt,
			"rg_satchel_veil",
			bx + stripW * 0.45,
			row2Y,
			stripW + 32,
			34,
			PALETTE.inkWash,
			0.56,
			-1
		)
	end
	uiDraw:drawRoundedRect(
		Rect(sx, row2Y - pillH * 0.5, weaponW, pillH),
		4,
		toColor(PALETTE.inkWash, 185),
		0.85,
		toColor(wMeta.accent, 160)
	)
	drawReloadPatternGlyph(
		uiInkDraw,
		sx + 14,
		row2Y,
		7.2,
		wMeta.effect,
		wMeta.accent,
		0.94
	)
	ctx.texts:put(
		"xs",
		wMeta.shortName,
		sx + 26,
		row2Y,
		toColor(wMeta.accent),
		0,
		0.5,
		"Left",
		0.5,
		0.94,
		0.08
	)
	sx = sx + (weaponW + 6)
	do
		i = 0
		while i < #shownItems do
			local it = shownItems[i + 1]
			local pm = pickupMetaOf(it.kind)
			local bounce = self.pickupBounceMap[it.kind] or 0
			local shake = self.pickupShakeMap[it.kind] or 0
			local shakeX = shake > 0 and math.sin(self.animTime * 56) * 3.2 * (shake / 0.42) or 0
			local liftY = bounce > 0 and math.sin(bounce / 0.52 * math.pi) * 5 or 0
			local itemW = 54
			local rx = sx + shakeX
			local ry = row2Y + liftY
			local isHot = bounce > 0.02 or craftReady and (it.kind == "wood" or it.kind == "bell")
			local bdCol = shake > 0.02 and PALETTE.rouge or (isHot and PALETTE.amberCore or pm.accent)
			if isHot then
				local ga = bounce > 0.02 and 48 * (bounce / 0.52) or 24 + 12 * math.sin(self.animTime * 4.5)
				fillRadialGlow(
					uiGlow,
					rx + itemW * 0.5,
					ry,
					34,
					16,
					toColor(PALETTE.amberCore, ga),
					Color(214, 186, 146, 0),
					10
				)
			end
			uiDraw:drawRoundedRect(
				Rect(rx, ry - pillH * 0.5, itemW, pillH),
				4,
				toColor(shake > 0.02 and PALETTE.inkWarm or PALETTE.inkWash, 192),
				(isHot or shake > 0.02) and 1.2 or 0.8,
				toColor(bdCol, (isHot or shake > 0.02) and 225 or 148)
			)
			drawPickupGlyph(
				uiInkDraw,
				rx + 14,
				ry,
				7.2,
				it.kind,
				0.96
			)
			ctx.texts:put(
				"xs",
				"×" .. tostring(it.count),
				rx + 37,
				ry,
				toColor(pm.accentCore),
				0.5,
				0.5,
				"Center",
				0,
				0.96,
				0.08
			)
			local popIdx = 0
			do
				popIdx = 0
				while popIdx < #self.pickupPops do
					local pop = self.pickupPops[popIdx + 1]
					if pop.kind == it.kind then
						local prog = 1 - pop.timer / pop.maxTimer
						ctx.texts:put(
							"xs",
							"+1",
							rx + itemW * 0.5,
							ry + 16 + prog * 14,
							toColor(PALETTE.amberCore),
							0.5,
							0.5,
							"Center",
							0,
							1 - prog,
							0.08
						)
						break
					end
					popIdx = popIdx + 1
				end
			end
			sx = sx + (itemW + 5)
			i = i + 1
		end
	end
	if craftReady then
		local breathe = 0.72 + 0.28 * math.sin(self.animTime * 4.2)
		uiDraw:drawRoundedRect(
			Rect(sx, row2Y - pillH * 0.5, 62, pillH),
			4,
			toColor(PALETTE.inkWarm, 185),
			0.95,
			toColor(PALETTE.amberCore, 210 * breathe)
		)
		ctx.texts:put(
			"xs",
			"足改制",
			sx + 31,
			row2Y,
			toColor(PALETTE.amberCore),
			0.5,
			0.5,
			"Center",
			0.6,
			0.94 * breathe,
			0.08
		)
	end
end
function RoguelikeUiPlugin.prototype.drawExpandedTalentCards(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe)
	local offers = rg.offers
	local touchMode = ctx.input:isTouchMode()
	local mode = ctx.input.inputMode
	local boxes = ____exports.computeRoguelikeCardRects(
		ctx.uiW,
		ctx.uiH,
		#offers,
		true,
		touchMode,
		safe.top
	)
	self.lastCardBoxes = boxes
	local appear = easeOutCubic(self.expandAnimT)
	local slowFrac = clamp((1 - self.focusScale) / (1 - EXPANDED_FOCUS_SCALE), 0, 1)
	fillVGradRect(
		uiDraw,
		0,
		ctx.uiH * 0.36,
		ctx.uiW,
		ctx.uiH * 0.64,
		Color(9, 12, 19, 0),
		Color(
			9,
			12,
			19,
			math.floor((138 + 42 * slowFrac) * appear + 0.5)
		)
	)
	local firstBox = boxes[1]
	local headY = firstBox.y + firstBox.height + 28
	local cx = ctx.uiW * 0.5
	drawSilkVeil(
		uiDraw,
		uiArt,
		"rg_exp_head_veil",
		cx,
		headY,
		440,
		30,
		PALETTE.inkWash,
		0.78 * appear,
		-1
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"rg_exp_head_line",
		cx,
		headY + 15,
		360,
		PALETTE.amber,
		0.54 * appear,
		true,
		2
	)
	local headText = mode == "gamepad" and ("途中整备 · 择一军筹（LB/RB 择项 · " .. getActiveTarget():keyTagFor("confirm", "gamepad", ctx.input.gamepadLayout)) .. " / L3 落印）" or (touchMode and "途中整备 · 择一军筹 · 轻触卡面直接落印" or "途中整备 · 择一军筹 · 按 1 / 2 / 3 或点击落印")
	ctx.texts:put(
		"xs",
		headText,
		cx,
		headY,
		toColor(PALETTE.amberCore),
		0.5,
		0.5,
		"Center",
		1,
		0.96 * appear,
		0.08
	)
	local lastBox = boxes[#boxes]
	local togW = touchMode and 76 or 54
	local togH = touchMode and 34 or 24
	local togX = math.min(ctx.uiW - togW - 18 - safe.right, lastBox.x + lastBox.width - togW)
	local togRect = Rect(togX, headY - togH * 0.5, togW, togH)
	self.expandToggleBox = togRect
	local expPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale)
	local expTogHot = not touchMode and (ctx.input.uiInside or ctx.input.inside) and togRect:containsPoint(expPtr)
	uiDraw:drawRoundedRect(
		togRect,
		5,
		toColor(expTogHot and PALETTE.inkWarm or PALETTE.inkWash, (expTogHot and 225 or 185) * appear),
		expTogHot and 1.15 or 0.85,
		toColor(expTogHot and PALETTE.amberCore or PALETTE.silkDim, (expTogHot and 225 or 165) * appear)
	)
	ctx.texts:put(
		"xs",
		"收束",
		togRect.x + togW * 0.5,
		headY,
		toColor(expTogHot and PALETTE.amberCore or PALETTE.textMid),
		0.5,
		0.5,
		"Center",
		0.6,
		(expTogHot and 0.98 or 0.88) * appear,
		0.08
	)
	local i = 0
	do
		i = 0
		while i < #offers do
			do
				local tid = offers[i + 1]
				local baseBox = boxes[i + 1]
				local cardStagger = easeOutCubic(clamp((self.staggerTime - i * 0.055) / 0.24, 0, 1))
				local alpha = cardStagger * appear
				if alpha <= 0.01 then
					goto __continue212
				end
				local lift = (self.cardLiftT[i + 1] or 0) * 10
				local slideY = (1 - cardStagger) * -22
				local x = baseBox.x
				local y = baseBox.y + slideY + lift
				local w = baseBox.width
				local h = baseBox.height
				local isHot = mode == "gamepad" and i == self.focusedSlot or mode ~= "gamepad" and i == self.hoverSlot
				self:drawSingleTalentCard(
					uiDraw,
					uiInkDraw,
					uiArt,
					uiGlow,
					ctx,
					rg,
					tid,
					i,
					x,
					y,
					w,
					h,
					isHot,
					alpha,
					mode
				)
			end
			::__continue212::
			i = i + 1
		end
	end
end
function RoguelikeUiPlugin.prototype.drawSingleTalentCard(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, tid, slotIdx, x, y, w, h, isHot, alpha, mode)
	local meta = resolveTalentVisual(tid, rg)
	local curRank = rg.ranks[tid] or 0
	local cx = x + w * 0.5
	local cy = y + h * 0.5
	local accent = isHot and PALETTE.rouge or meta.accent
	uiArt:tryPlace(
		"ink_frame_mask",
		"rg_card_sh_" .. tostring(slotIdx),
		cx,
		cy - 4,
		w + 26,
		h + 24,
		{
			color = toColor(PALETTE.voidDark),
			opacity = 0.72 * alpha,
			layer = -1
		}
	)
	if isHot then
		local breathe = 0.86 + 0.14 * math.sin(self.animTime * 4)
		fillRadialGlow(
			uiGlow,
			cx,
			cy,
			w * 0.74,
			h * 0.64,
			toColor(PALETTE.rouge, 34 * breathe * alpha),
			Color(182, 58, 56, 0),
			14
		)
	end
	local bgCol = isHot and Color(
		28,
		22,
		27,
		math.floor(244 * alpha + 0.5)
	) or Color(
		15,
		18,
		26,
		math.floor(234 * alpha + 0.5)
	)
	local bdCol = toColor(isHot and PALETTE.rouge or meta.accent, (isHot and 235 or 155) * alpha)
	uiDraw:drawRoundedRect(
		Rect(x, y, w, h),
		5,
		bgCol,
		isHot and 1.55 or 0.95,
		bdCol
	)
	uiDraw:drawRect(
		Rect(x + 5, y + 5, w - 10, h - 10),
		Color(0, 0, 0, 0),
		0.65,
		toColor(isHot and PALETTE.amberCore or PALETTE.silkDim, (isHot and 115 or 68) * alpha)
	)
	drawFiligreeCorners(
		uiInkDraw,
		uiArt,
		"rg_card_cn_" .. tostring(slotIdx),
		x + 2,
		y + 2,
		w - 4,
		h - 4,
		accent,
		(isHot and 0.94 or 0.62) * alpha,
		22,
		false,
		3
	)
	local topY = y + h - 22
	ctx.texts:put(
		"xs",
		meta.category,
		x + 16,
		topY,
		toColor(meta.accentCore),
		0,
		0.5,
		"Left",
		1.2,
		0.88 * alpha,
		0.08
	)
	local maxPips = math.max(curRank + 1, 3)
	local pipStartX = x + w - 16 - (maxPips - 1) * 12
	local k = 0
	do
		k = 0
		while k < maxPips do
			local px = pipStartX + k * 12
			if k < curRank then
				drawDiamond(
					uiInkDraw,
					px,
					topY,
					4,
					4,
					toColor(meta.accentCore, 230 * alpha)
				)
			elseif k == curRank then
				drawDiamond(
					uiInkDraw,
					px,
					topY,
					4.4,
					4.4,
					toColor(isHot and PALETTE.rouge or PALETTE.amber, 220 * alpha),
					1,
					toColor(PALETTE.textBright, 220 * alpha)
				)
			else
				drawDiamond(
					uiInkDraw,
					px,
					topY,
					3.2,
					3.2,
					Color(0, 0, 0, 0),
					0.85,
					toColor(PALETTE.silkDim, 130 * alpha)
				)
			end
			k = k + 1
		end
	end
	drawHairline(
		uiInkDraw,
		uiArt,
		"rg_card_hl_" .. tostring(slotIdx),
		cx,
		topY - 14,
		w - 28,
		accent,
		0.45 * alpha,
		false,
		2
	)
	local iconY = y + h - 76
	uiArt:tryPlace(
		"ink_enso_fine",
		"rg_card_enso_" .. tostring(slotIdx),
		cx,
		iconY,
		62,
		62,
		{
			color = toColor(isHot and PALETTE.amberCore or meta.accent),
			opacity = (isHot and 0.64 or 0.36) * alpha,
			angle = self.animTime * (isHot and 16 or 6),
			layer = 2
		}
	)
	fillRadialGlow(
		uiGlow,
		cx,
		iconY,
		34,
		34,
		toColor(meta.accent, (isHot and 42 or 20) * alpha),
		Color(meta.accent.r, meta.accent.g, meta.accent.b, 0),
		12
	)
	drawTalentGlyph(
		uiInkDraw,
		cx,
		iconY,
		22,
		tid,
		isHot and meta.accentCore or meta.accent,
		alpha,
		isHot and PALETTE.textBright or meta.accentCore
	)
	local titleY = y + 114
	ctx.texts:put(
		"md",
		meta.title,
		cx,
		titleY,
		toColor(isHot and PALETTE.textBright or meta.accentCore),
		0.5,
		0.5,
		"Center",
		5,
		0.98 * alpha,
		0.1
	)
	ctx.texts:put(
		"xs",
		meta:shortEffect(rg, curRank),
		cx,
		titleY - 26,
		toColor(isHot and PALETTE.amberCore or PALETTE.textBright),
		0.5,
		0.5,
		"Center",
		0.6,
		0.96 * alpha,
		0.08
	)
	ctx.texts:put(
		"xs",
		meta:subEffect(rg, curRank),
		cx,
		titleY - 46,
		toColor(PALETTE.textMid),
		0.5,
		0.5,
		"Center",
		0.4,
		0.86 * alpha,
		0.08
	)
	local whisperAlpha = (isHot and 0.9 or (mode == "touch" and 0.62 or 0.36)) * alpha
	ctx.texts:put(
		"xs",
		meta.whisper,
		cx,
		y + 44,
		toColor(isHot and PALETTE.amberCore or PALETTE.textDim),
		0.5,
		0.5,
		"Center",
		0.2,
		whisperAlpha,
		0.06
	)
	local footY = y + 18
	if isHot then
		drawSilkRibbon(
			uiDraw,
			uiArt,
			"rg_card_rib_" .. tostring(slotIdx),
			cx,
			footY,
			w - 18,
			24,
			PALETTE.rougeSoft,
			0.56 * alpha,
			1
		)
	end
	if mode == "kbm" then
		drawSilkKeycap(
			uiInkDraw,
			ctx.texts,
			cx - 42,
			footY - 10,
			22,
			20,
			"" .. tostring(slotIdx + 1),
			accent,
			alpha,
			isHot
		)
		ctx.texts:put(
			"xs",
			isHot and "落印习得" or "习得",
			cx - 12,
			footY,
			toColor(isHot and PALETTE.textBright or PALETTE.textMid),
			0,
			0.5,
			"Left",
			1,
			0.94 * alpha,
			0.08
		)
	elseif mode == "gamepad" then
		local label = isHot and "◆ L3 落印 ◆" or ("第" .. rankChinese(slotIdx + 1)) .. "筹"
		ctx.texts:put(
			"xs",
			label,
			cx,
			footY,
			toColor(isHot and PALETTE.amberCore or PALETTE.textDim),
			0.5,
			0.5,
			"Center",
			1,
			0.94 * alpha,
			0.08
		)
	else
		ctx.texts:put(
			"xs",
			"轻触落印",
			cx,
			footY,
			toColor(PALETTE.amberCore),
			0.5,
			0.5,
			"Center",
			1.2,
			0.95 * alpha,
			0.08
		)
	end
end
function RoguelikeUiPlugin.prototype.drawCompactTalentTallies(self, uiDraw, uiInkDraw, uiArt, ctx, rg, safe)
	local offers = rg.offers
	local touchMode = ctx.input:isTouchMode()
	local mode = ctx.input.inputMode
	local boxes = ____exports.computeRoguelikeCardRects(
		ctx.uiW,
		ctx.uiH,
		#offers,
		false,
		touchMode,
		safe.top
	)
	self.lastCardBoxes = boxes
	local i = 0
	do
		i = 0
		while i < #offers do
			local tid = offers[i + 1]
			local box = boxes[i + 1]
			local meta = resolveTalentVisual(tid, rg)
			local isHot = mode == "gamepad" and i == self.focusedSlot or mode ~= "gamepad" and i == self.hoverSlot
			local cy = box.y + box.height * 0.5
			local bdCol = isHot and PALETTE.rouge or meta.accent
			uiDraw:drawRoundedRect(
				box,
				4,
				toColor(isHot and PALETTE.inkWarm or PALETTE.panelBgDeep, isHot and 236 or 210),
				isHot and 1.4 or 0.9,
				toColor(bdCol, isHot and 235 or 178)
			)
			drawTalentGlyph(
				uiInkDraw,
				box.x + 20,
				cy,
				10.5,
				tid,
				meta.accent,
				0.96,
				meta.accentCore
			)
			if mode == "kbm" then
				drawSilkKeycap(
					uiInkDraw,
					ctx.texts,
					box.x + 36,
					cy - 10,
					20,
					20,
					"" .. tostring(i + 1),
					bdCol,
					0.95,
					isHot
				)
				ctx.texts:put(
					"xs",
					meta.title,
					box.x + 62,
					cy + 7,
					toColor(PALETTE.textBright),
					0,
					0.5,
					"Left",
					0.8,
					0.96,
					0.08
				)
				ctx.texts:put(
					"xs",
					meta:shortEffect(rg, rg.ranks[tid] or 0),
					box.x + 62,
					cy - 8,
					toColor(meta.accentCore),
					0,
					0.5,
					"Left",
					0.2,
					0.82,
					0.06
				)
			else
				drawBlossomDot(
					uiInkDraw,
					uiArt,
					"rg_cmp_dot_" .. tostring(i),
					box.x + 38,
					cy,
					isHot and 11 or 7,
					bdCol,
					0.95,
					4
				)
				ctx.texts:put(
					"xs",
					(meta.title .. " · ") .. meta.category,
					box.x + 50,
					cy + 7,
					toColor(PALETTE.textBright),
					0,
					0.5,
					"Left",
					0.6,
					0.96,
					0.08
				)
				ctx.texts:put(
					"xs",
					meta:shortEffect(rg, rg.ranks[tid] or 0),
					box.x + 50,
					cy - 8,
					toColor(meta.accentCore),
					0,
					0.5,
					"Left",
					0.2,
					0.82,
					0.06
				)
			end
			i = i + 1
		end
	end
	local last = boxes[#boxes]
	local cTogW = touchMode and 76 or 50
	local cTogH = touchMode and 36 or 26
	local togRect = Rect(
		math.min(ctx.uiW - cTogW - 10 - safe.right, last.x + last.width + 8),
		last.y + (last.height - cTogH) * 0.5,
		cTogW,
		cTogH
	)
	self.expandToggleBox = togRect
	local cmpPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale)
	local cmpTogHot = not touchMode and (ctx.input.uiInside or ctx.input.inside) and togRect:containsPoint(cmpPtr)
	uiDraw:drawRoundedRect(
		togRect,
		5,
		toColor(cmpTogHot and PALETTE.rougeSoft or PALETTE.inkWash, cmpTogHot and 225 or 190),
		cmpTogHot and 1.2 or 0.9,
		toColor(cmpTogHot and PALETTE.amberCore or PALETTE.amber, cmpTogHot and 235 or 175)
	)
	ctx.texts:put(
		"xs",
		"展开",
		togRect.x + cTogW * 0.5,
		togRect.y + cTogH * 0.5,
		toColor(cmpTogHot and PALETTE.textBright or PALETTE.amberCore),
		0.5,
		0.5,
		"Center",
		0.6,
		cmpTogHot and 0.98 or 0.92,
		0.08
	)
end
function RoguelikeUiPlugin.prototype.drawSealAndAbsorb(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, anim)
	local meta = resolveTalentVisual(anim.talentId, rg)
	local pb = anim.pickedBox
	local pcx = pb.x + pb.width * 0.5
	local pcy = pb.y + pb.height * 0.5
	if anim.elapsed < anim.sealDuration then
		local t = clamp(anim.elapsed / anim.sealDuration, 0, 1)
		local i = 0
		do
			i = 0
			while i < #anim.allBoxes do
				do
					if i == anim.pickedSlot then
						goto __continue233
					end
					local ob = anim.allBoxes[i + 1]
					local dir = i < anim.pickedSlot and -1 or 1
					local drift = dir * easeOutCubic(t) * 26
					local oa = (1 - t) * 0.55
					uiDraw:drawRoundedRect(
						Rect(
							ob.x + drift,
							ob.y - easeOutCubic(t) * 8,
							ob.width,
							ob.height
						),
						5,
						Color(
							15,
							18,
							26,
							math.floor(180 * oa + 0.5)
						),
						0.8,
						toColor(PALETTE.silkDim, 110 * oa)
					)
				end
				::__continue233::
				i = i + 1
			end
		end
		local pop = 1 + (1 - easeOutCubic(t)) * 0.04
		local sw = pb.width * pop
		local sh = pb.height * pop
		local sx = pcx - sw * 0.5
		local sy = pcy - sh * 0.5
		fillRadialGlow(
			uiGlow,
			pcx,
			pcy,
			sw * 0.72,
			sh * 0.62,
			toColor(PALETTE.rouge, 56 * (1 - t * 0.4)),
			Color(182, 58, 56, 0),
			14
		)
		uiDraw:drawRoundedRect(
			Rect(sx, sy, sw, sh),
			5,
			Color(34, 22, 27, 245),
			1.8,
			toColor(PALETTE.rouge, 245)
		)
		drawTalentGlyph(
			uiInkDraw,
			pcx,
			pcy + (anim.fromExpanded and 24 or 0),
			anim.fromExpanded and 22 or 12,
			anim.talentId,
			meta.accentCore,
			0.96,
			PALETTE.textBright
		)
		ctx.texts:put(
			"md",
			meta.title,
			pcx,
			pcy - (anim.fromExpanded and 22 or 0),
			toColor(PALETTE.textBright),
			0.5,
			0.5,
			"Center",
			4,
			0.98,
			0.1
		)
		local slam = 1 + (1 - t) ^ 2 * 0.55
		drawLoneSeal(
			uiInkDraw,
			uiArt,
			ctx.texts,
			"rg_pick_seal",
			pcx + (anim.fromExpanded and pb.width * 0.26 or pb.width * 0.34),
			pcy - (anim.fromExpanded and pb.height * 0.22 or 0),
			26 * slam,
			50 * slam,
			"契",
			"印",
			PALETTE.sealRedBright,
			PALETTE.sealText,
			0.96,
			6
		)
		return
	end
	local t = clamp(
		(anim.elapsed - anim.sealDuration) / math.max(0.01, anim.absorbDuration),
		0,
		1
	)
	local dest = self:computeAbsorbTargetUi(ctx, rg, anim.targetKind)
	local ctrlX = (pcx + dest.x) * 0.5
	local ctrlY = math.max(pcy, dest.y) + 76
	local headT = easeInOutQuad(t)
	local samples = 10
	local s = 0
	local prevPt
	do
		s = 0
		while s <= samples do
			local u = math.max(0, headT - (samples - s) * 0.032)
			local inv = 1 - u
			local bx = inv * inv * pcx + 2 * inv * u * ctrlX + u * u * dest.x
			local by = inv * inv * pcy + 2 * inv * u * ctrlY + u * u * dest.y
			local pt = Vec2(bx, by)
			if prevPt ~= nil then
				local segA = s / samples * (1 - t * 0.35)
				uiGlow:drawSegment(
					prevPt,
					pt,
					1.6 + s / samples * 2.4,
					toColor(
						meta.accentCore,
						math.floor(210 * segA + 0.5)
					)
				)
			end
			if s % 2 == 1 then
				uiGlow:drawDot(
					pt,
					2 + s / samples * 2.2,
					toColor(
						PALETTE.amberCore,
						math.floor(180 * (s / samples) * (1 - t * 0.3) + 0.5)
					)
				)
			end
			prevPt = pt
			s = s + 1
		end
	end
	local invH = 1 - headT
	local hx = invH * invH * pcx + 2 * invH * headT * ctrlX + headT * headT * dest.x
	local hy = invH * invH * pcy + 2 * invH * headT * ctrlY + headT * headT * dest.y
	fillRadialGlow(
		uiGlow,
		hx,
		hy,
		22,
		22,
		toColor(meta.accentCore, 96 * (1 - t * 0.3)),
		Color(meta.accent.r, meta.accent.g, meta.accent.b, 0),
		12
	)
	drawDiamond(
		uiInkDraw,
		hx,
		hy,
		5.5,
		5.5,
		toColor(PALETTE.textBright, 240)
	)
end
function RoguelikeUiPlugin.prototype.computeAbsorbTargetUi(self, ctx, rg, target)
	local safe = ctx.safeUi or ZERO_SAFE_INSETS
	local bx = 28 + safe.left
	local hpY = ctx.uiH - 56 - safe.top
	if target == "hp" then
		return {
			x = bx + 44 + math.min(5, rg.maxHp) * 52,
			y = hpY
		}
	end
	if target == "gun" then
		local p = ctx.p
		return {
			x = clamp(
				ctx.cam:sx(p.player.x + p.player.facing * 14) / ctx.uiScale,
				80,
				ctx.uiW - 80
			),
			y = clamp(
				ctx.cam:sy(p.player.y + p.player.h * 0.62, p.player.depth) / ctx.uiScale,
				80,
				ctx.uiH - 80
			)
		}
	end
	if target == "shoulder" then
		local p = ctx.p
		return {
			x = clamp(
				ctx.cam:sx(p.player.x) / ctx.uiScale,
				80,
				ctx.uiW - 80
			),
			y = clamp(
				ctx.cam:sy(p.player.y + p.player.h * 0.72, p.player.depth) / ctx.uiScale,
				80,
				ctx.uiH - 80
			)
		}
	end
	if target == "satchel" then
		return {x = bx + 86, y = hpY - 68}
	end
	return {x = bx + 64, y = hpY - 36}
end
function RoguelikeUiPlugin.prototype.drawSegmentClearRibbon(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, safe)
	local elapsed = SEGMENT_BANNER_DURATION - self.segmentBannerT
	local fadeIn = clamp(elapsed / 0.24, 0, 1)
	local fadeOut = clamp(self.segmentBannerT / 0.36, 0, 1)
	local alpha = easeOutCubic(fadeIn) * fadeOut
	if alpha <= 0.01 then
		return
	end
	local cx = ctx.uiW * 0.5
	local cy = ctx.uiH - 134 - safe.top
	drawSilkVeil(
		uiDraw,
		uiArt,
		"rg_seg_veil",
		cx,
		cy,
		460,
		74,
		PALETTE.inkWash,
		0.78 * alpha,
		2
	)
	drawMistCurve(
		uiArt,
		"rg_seg_mist",
		cx,
		cy,
		420,
		66,
		PALETTE.amber,
		0.24 * alpha,
		2
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"rg_seg_top",
		cx,
		cy + 32,
		320,
		PALETTE.amberCore,
		0.58 * alpha,
		true,
		4
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"rg_seg_bot",
		cx,
		cy - 32,
		280,
		PALETTE.silkDim,
		0.44 * alpha,
		false,
		4
	)
	fillRadialGlow(
		uiGlow,
		cx,
		cy + 6,
		130,
		34,
		toColor(PALETTE.amber, 26 * alpha),
		Color(214, 186, 146, 0),
		12
	)
	ctx.texts:put(
		"banner",
		self.segmentBannerHeadline,
		cx,
		cy + 9,
		toColor(PALETTE.textBright),
		0.5,
		0.5,
		"Center",
		8,
		0.96 * alpha,
		0.12
	)
	ctx.texts:put(
		"xs",
		self.segmentBannerSub,
		cx,
		cy - 18,
		toColor(PALETTE.amberCore),
		0.5,
		0.5,
		"Center",
		1.6,
		0.92 * alpha,
		0.08
	)
end
function RoguelikeUiPlugin.prototype.drawDeathRecapOverlay(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, snap)
	local elapsed = DEATH_RECAP_DURATION - self.deathRecapT
	local fadeIn = clamp(elapsed / 0.26, 0, 1)
	local fadeOut = clamp(self.deathRecapT / 0.44, 0, 1)
	local alpha = easeOutCubic(fadeIn) * fadeOut
	if alpha <= 0.01 then
		return
	end
	local cx = ctx.uiW * 0.5
	local cy = ctx.uiH * 0.52
	uiDraw:drawRect(
		Rect(0, 0, ctx.uiW, ctx.uiH),
		Color(
			8,
			10,
			16,
			math.floor(168 * alpha + 0.5)
		)
	)
	drawMistCurve(
		uiArt,
		"rg_recap_mist",
		cx,
		cy,
		640,
		140,
		PALETTE.rougeSoft,
		0.24 * alpha,
		1
	)
	fillRadialGlow(
		uiGlow,
		cx,
		cy + 20,
		220,
		110,
		toColor(PALETTE.rouge, 26 * alpha),
		Color(182, 58, 56, 0),
		14
	)
	ctx.texts:put(
		"banner",
		"折筹重整",
		cx,
		cy + 88,
		toColor(PALETTE.textBright),
		0.5,
		0.5,
		"Center",
		10,
		0.96 * alpha,
		0.12
	)
	drawHairline(
		uiInkDraw,
		uiArt,
		"rg_recap_line",
		cx,
		cy + 48,
		360,
		PALETTE.rouge,
		0.62 * alpha,
		true,
		3
	)
	local scatterT = clamp((elapsed - 0.22) / 1.15, 0, 1)
	local ids = {}
	for k in pairs(snap.ranks) do
		if snap.ranks[k] > 0 then
			ids[#ids + 1] = k
		end
	end
	if #ids > 0 then
		local step = 76
		local startX = cx - (#ids - 1) * step * 0.5
		local i = 0
		do
			i = 0
			while i < #ids do
				local tid = ids[i + 1]
				local meta = resolveTalentVisual(tid)
				local dir = #ids == 1 and 0 or i - (#ids - 1) * 0.5
				local dx = dir * easeOutCubic(scatterT) * 28
				local dy = easeOutCubic(scatterT) * 24
				local chipA = alpha * (1 - scatterT * 0.85)
				local ix = startX + i * step + dx
				local iy = cy + 6 + dy
				uiDraw:drawRoundedRect(
					Rect(ix - 24, iy - 18, 48, 36),
					4,
					toColor(PALETTE.inkWash, 180 * chipA),
					0.9,
					toColor(meta.accent, 150 * chipA)
				)
				drawTalentGlyph(
					uiInkDraw,
					ix,
					iy,
					12,
					tid,
					meta.accent,
					chipA,
					meta.accentCore
				)
				if scatterT > 0.08 then
					uiGlow:drawDot(
						Vec2(ix + dir * 10, iy + 14 + scatterT * 14),
						2,
						toColor(PALETTE.silkDim, 140 * chipA)
					)
					uiGlow:drawDot(
						Vec2(ix - dir * 8, iy + 8 + scatterT * 20),
						1.6,
						toColor(PALETTE.rouge, 130 * chipA)
					)
				end
				i = i + 1
			end
		end
	end
	local countText = snap.totalRanks > 0 and ("曾习" .. toChineseUpper(snap.totalRanks)) .. "筹" or "尚未择筹"
	local summary = ((((("止步于「" .. snap.stageName) .. "」 · ") .. countText) .. " · ") .. weaponMetaOf(snap.weaponId).name) .. " · 筹散人安，重整再护"
	ctx.texts:put(
		"sm",
		summary,
		cx,
		cy - 48,
		toColor(PALETTE.amberCore),
		0.5,
		0.5,
		"Center",
		1,
		0.94 * alpha,
		0.08
	)
	ctx.texts:put(
		"xs",
		"新一轮护送将自城外巷路再启",
		cx,
		cy - 82,
		toColor(PALETTE.textDim),
		0.5,
		0.5,
		"Center",
		1.2,
		0.78 * alpha,
		0.06
	)
	if ctx.p.escortFailed then
		local btns = ____exports.computeEscortDeathButtons(ctx.uiW, ctx.uiH)
		local boxes = {btns.retry, btns.title}
		local dPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale)
		local dInside = not ctx.input:isTouchMode() and ctx.input.inputMode == "kbm" and (ctx.input.uiInside or ctx.input.inside)
		local moved = math.abs(ctx.input.uiDx) + math.abs(ctx.input.uiDy) >= ctx.uiScale
		do
			local i = 0
			while i < #boxes do
				local box = boxes[i + 1]
				local hovered = dInside and box:containsPoint(dPtr)
				if hovered and moved and self.deathSelected ~= i then
					self.deathSelected = i
					ctx.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.44, 0.045)
				end
				local active = i == self.deathSelected or hovered
				local color = active and PALETTE.amberCore or PALETTE.silkLine
				uiDraw:drawRoundedRect(
					box,
					4,
					toColor(active and PALETTE.inkWarm or PALETTE.inkWash, active and 236 or 210),
					active and 1.45 or 1,
					toColor(color)
				)
				ctx.texts:put(
					"sm",
					i == 0 and "重整再赴" or "返回标题",
					box.x + box.width / 2,
					box.y + box.height / 2,
					toColor(active and PALETTE.textBright or color),
					0.5,
					0.5,
					"Center"
				)
				i = i + 1
			end
		end
	end
end
function RoguelikeUiPlugin.prototype.drawBuildLedger(self, uiDraw, uiInkDraw, uiArt, uiGlow, ctx, rg, safe)
	local appear = easeOutCubic(self.ledgerAnimT)
	local cx = ctx.uiW * 0.5
	local pageW = math.min(ctx.uiW - 96 - safe.left - safe.right, 880)
	local pageH = math.min(ctx.uiH - 116 - safe.top - safe.bottom, 504)
	local px = cx - pageW * 0.5
	local py = (ctx.uiH - pageH) * 0.5 + (1 - appear) * -14
	local midY = py + pageH * 0.5
	self.ledgerPanelBox = Rect(px, py, pageW, pageH)
	uiDraw:drawRect(
		Rect(0, 0, ctx.uiW, ctx.uiH),
		Color(
			7,
			9,
			15,
			math.floor(188 * appear + 0.5)
		)
	)
	uiArt:tryPlace(
		"ink_frame_mask",
		"rg_led_sh",
		cx,
		midY - 6,
		pageW + 52,
		pageH + 46,
		{
			color = toColor(PALETTE.voidDark),
			opacity = 0.84 * appear,
			layer = -1
		}
	)
	if not uiArt:tryPlace(
		"ink_song_paper",
		"rg_led_paper",
		cx,
		midY,
		pageW,
		pageH,
		{opacity = 0.98 * appear, layer = 1}
	) then
		uiDraw:drawRect(
			Rect(px, py, pageW, pageH),
			toColor(PALETTE.xuanPaper, 248 * appear),
			1,
			toColor(PALETTE.silkDim, 180 * appear)
		)
	end
	fillRadialGlow(
		uiGlow,
		cx,
		midY + 36,
		260,
		140,
		Color(
			236,
			224,
			202,
			math.floor(16 * appear + 0.5)
		),
		Color(236, 224, 202, 0),
		14
	)
	local inX = px + 36
	local inY = py + 28
	local inW = pageW - 72
	local inH = pageH - 56
	local redSilk = toColor(PALETTE.rouge, 118 * appear)
	local redFaint = toColor(PALETTE.rouge, 56 * appear)
	uiInkDraw:drawRect(
		Rect(inX, inY, inW, inH),
		Color(0, 0, 0, 0),
		0.95,
		redSilk
	)
	uiInkDraw:drawRect(
		Rect(inX + 4, inY + 4, inW - 8, inH - 8),
		Color(0, 0, 0, 0),
		0.55,
		redFaint
	)
	local headY = inY + inH - 26
	local routeZh = rg.routeTag == "drygoods" and " · 布行暗渡" or (rg.routeTag == "outer" and " · 外檐强行" or "")
	ctx.texts:put(
		"lg",
		"行军札记",
		inX + 18,
		headY,
		toColor(PALETTE.xuanInk),
		0,
		0.5,
		"Left",
		3,
		0.96 * appear,
		0
	)
	local metaInfo = ((("筹号 " .. tostring(rg.seed)) .. "  ·  用时 ") .. mmss(rg.ticks)) .. routeZh
	ctx.texts:put(
		"xs",
		metaInfo,
		inX + 158,
		headY - 2,
		toColor(PALETTE.xuanInkSub),
		0,
		0.5,
		"Left",
		1,
		0.88 * appear,
		0
	)
	local ledgerCloseTouch = ctx.input:isTouchMode()
	local closeW = ledgerCloseTouch and 104 or 76
	local closeH = ledgerCloseTouch and 38 or 26
	local closeRect = Rect(inX + inW - closeW - 14, headY - closeH * 0.5, closeW, closeH)
	self.ledgerCloseBox = closeRect
	local ledPtr = Vec2((ctx.input.uiInside and ctx.input.uiX or ctx.input.mx) / ctx.uiScale, (ctx.input.uiInside and ctx.input.uiY or ctx.input.my) / ctx.uiScale)
	local closeHot = not ctx.input:isTouchMode() and (ctx.input.uiInside or ctx.input.inside) and closeRect:containsPoint(ledPtr)
	uiInkDraw:drawRect(
		closeRect,
		Color(
			168,
			46,
			44,
			math.floor((closeHot and 64 or 28) * appear + 0.5)
		),
		closeHot and 1.3 or 0.9,
		toColor(PALETTE.rouge, (closeHot and 235 or 185) * appear)
	)
	ctx.texts:put(
		"xs",
		"合卷",
		closeRect.x + closeW * 0.5,
		headY,
		toColor(PALETTE.rouge),
		0.5,
		0.5,
		"Center",
		1.4,
		(closeHot and 1 or 0.92) * appear,
		0
	)
	uiInkDraw:drawSegment(
		Vec2(inX + 12, headY - 20),
		Vec2(inX + inW - 12, headY - 20),
		0.85,
		redSilk
	)
	local foldX = inX + inW * 0.48
	uiInkDraw:drawSegment(
		Vec2(foldX - 3, inY + 12),
		Vec2(foldX - 3, headY - 26),
		0.65,
		redFaint
	)
	uiInkDraw:drawSegment(
		Vec2(foldX + 3, inY + 12),
		Vec2(foldX + 3, headY - 26),
		0.65,
		redFaint
	)
	local leftX = inX + 18
	local leftW = foldX - leftX - 18
	local secTopY = headY - 40
	ctx.texts:put(
		"sm",
		"此行舆图与兵备",
		leftX,
		secTopY,
		toColor(PALETTE.rouge),
		0,
		0.5,
		"Left",
		1.6,
		0.92 * appear,
		0
	)
	local stY = secTopY - 34
	local stages = rg.stages
	if #stages > 0 then
		local sx0 = leftX + 14
		local sx1 = leftX + leftW - 14
		local step = #stages > 1 and (sx1 - sx0) / (#stages - 1) or 0
		uiInkDraw:drawSegment(
			Vec2(sx0, stY),
			Vec2(sx1, stY),
			0.9,
			toColor(PALETTE.xuanInkSub, 130 * appear)
		)
		local si = 0
		do
			si = 0
			while si < #stages do
				local st = stages[si + 1]
				local nx = sx0 + si * step
				if st.current then
					drawDiamond(
						uiInkDraw,
						nx,
						stY,
						5.5,
						5.5,
						toColor(PALETTE.rouge, 235 * appear)
					)
				elseif st.cleared then
					drawDiamond(
						uiInkDraw,
						nx,
						stY,
						4.5,
						4.5,
						toColor(PALETTE.xuanInk, 210 * appear)
					)
				else
					drawDiamond(
						uiInkDraw,
						nx,
						stY,
						4,
						4,
						Color(232, 227, 216, 255),
						0.9,
						toColor(PALETTE.xuanInkSub, 150 * appear)
					)
				end
				ctx.texts:put(
					"xs",
					st.label,
					nx,
					stY - 18,
					toColor(st.current and PALETTE.rouge or PALETTE.xuanInk),
					0.5,
					0.5,
					"Center",
					0.2,
					(st.current and 0.98 or 0.78) * appear,
					0
				)
				si = si + 1
			end
		end
	end
	local gunBoxY = stY - 142
	local gunBoxH = 104
	local wMeta = weaponMetaOf(rg.equippedWeapon)
	uiInkDraw:drawRect(
		Rect(leftX, gunBoxY, leftW, gunBoxH),
		Color(
			32,
			30,
			32,
			math.floor(14 * appear + 0.5)
		),
		0.85,
		redFaint
	)
	ctx.texts:put(
		"sm",
		wMeta.name,
		leftX + 12,
		gunBoxY + gunBoxH - 20,
		toColor(PALETTE.xuanInk),
		0,
		0.5,
		"Left",
		1.2,
		0.96 * appear,
		0
	)
	ctx.texts:put(
		"xs",
		(((("装填 " .. tostring(rg.reloadTicksNow)) .. " 拍  ·  体力 ") .. tostring(rg.hp)) .. "/") .. tostring(rg.maxHp),
		leftX + 12,
		gunBoxY + gunBoxH - 44,
		toColor(PALETTE.xuanInkSub),
		0,
		0.5,
		"Left",
		0.4,
		0.88 * appear,
		0
	)
	ctx.texts:put(
		"xs",
		wMeta.desc,
		leftX + 12,
		gunBoxY + 26,
		toColor(PALETTE.xuanInkSub),
		0,
		0.5,
		"Left",
		0.2,
		0.82 * appear,
		0
	)
	local gridCx = leftX + leftW - 44
	local gridCy = gunBoxY + gunBoxH * 0.5
	local gStep = 22
	local gi = 0
	do
		gi = 0
		while gi < #RELOAD_GRID do
			local node = RELOAD_GRID[gi + 1]
			local gx = gridCx + (node.col - 1) * gStep
			local gy = gridCy + (node.row - 1) * gStep
			local isEnhanced = wMeta.effect == "light" and node.kind == "lamp" or wMeta.effect == "echo" and node.kind == "bell"
			if node.kind == "lamp" or node.kind == "bell" then
				drawReloadPatternGlyph(
					uiInkDraw,
					gx,
					gy,
					isEnhanced and 8 or 6.2,
					node.kind == "lamp" and "light" or "echo",
					isEnhanced and PALETTE.rouge or PALETTE.xuanInkSub,
					(isEnhanced and 0.96 or 0.55) * appear
				)
			else
				uiInkDraw:drawDot(
					Vec2(gx, gy),
					(node.kind == "start" or node.kind == "target") and 3 or 2,
					toColor(PALETTE.xuanInkSub, 150 * appear)
				)
			end
			gi = gi + 1
		end
	end
	local invTitleY = gunBoxY - 22
	ctx.texts:put(
		"xs",
		"随身战备清点",
		leftX,
		invTitleY,
		toColor(PALETTE.rouge),
		0,
		0.5,
		"Left",
		1.2,
		0.88 * appear,
		0
	)
	local drawnInv = 0
	local ii = 0
	do
		ii = 0
		while ii < #PICKUP_ORDER do
			do
				local k = PICKUP_ORDER[ii + 1]
				local cnt = rg.supplies[k] or 0
				if cnt <= 0 then
					goto __continue272
				end
				local col = drawnInv % 2
				local row = math.floor(drawnInv / 2)
				if row >= 3 then
					break
				end
				local ix = leftX + col * (leftW * 0.5)
				local iy = invTitleY - 26 - row * 28
				local pm = pickupMetaOf(k)
				drawPickupGlyph(
					uiInkDraw,
					ix + 10,
					iy,
					7.2,
					k,
					0.92 * appear,
					PALETTE.xuanInk
				)
				ctx.texts:put(
					"xs",
					(pm.name .. " ×") .. tostring(cnt),
					ix + 24,
					iy,
					toColor(PALETTE.xuanInk),
					0,
					0.5,
					"Left",
					0.4,
					0.9 * appear,
					0
				)
				drawnInv = drawnInv + 1
			end
			::__continue272::
			ii = ii + 1
		end
	end
	if drawnInv == 0 then
		ctx.texts:put(
			"xs",
			"行囊尚空，沿途可拾筹材与战备。",
			leftX,
			invTitleY - 28,
			toColor(PALETTE.xuanInkSub),
			0,
			0.5,
			"Left",
			0.6,
			0.78 * appear,
			0
		)
	end
	local rightX = foldX + 20
	local rightW = inX + inW - rightX - 18
	ctx.texts:put(
		"sm",
		"已习本领谱",
		rightX,
		secTopY,
		toColor(PALETTE.rouge),
		0,
		0.5,
		"Left",
		1.6,
		0.92 * appear,
		0
	)
	local learned = {}
	for k in pairs(rg.ranks) do
		if (rg.ranks[k] or 0) > 0 then
			learned[#learned + 1] = k
		end
	end
	if #learned == 0 then
		ctx.texts:put(
			"sm",
			"尚未择筹 · 途中整备可习军筹",
			rightX,
			secTopY - 56,
			toColor(PALETTE.xuanInkSub),
			0,
			0.5,
			"Left",
			0.8,
			0.82 * appear,
			0
		)
	else
		local li = 0
		do
			li = 0
			while li < #learned and li < 5 do
				local tid = learned[li + 1]
				local rank = rg.ranks[tid] or 1
				local meta = resolveTalentVisual(tid, rg)
				local rowY = secTopY - 46 - li * 56
				uiInkDraw:drawRect(
					Rect(rightX, rowY - 22, rightW, 46),
					Color(
						32,
						30,
						32,
						math.floor(12 * appear + 0.5)
					),
					0.75,
					redFaint
				)
				drawTalentGlyph(
					uiInkDraw,
					rightX + 24,
					rowY + 1,
					13,
					tid,
					PALETTE.xuanInk,
					0.92 * appear,
					PALETTE.rouge
				)
				ctx.texts:put(
					"sm",
					((meta.title .. " · ") .. rankChinese(rank)) .. "阶",
					rightX + 48,
					rowY + 10,
					toColor(PALETTE.xuanInk),
					0,
					0.5,
					"Left",
					1,
					0.96 * appear,
					0
				)
				ctx.texts:put(
					"xs",
					meta:ledgerLine(rg, rank),
					rightX + 48,
					rowY - 10,
					toColor(PALETTE.xuanInkSub),
					0,
					0.5,
					"Left",
					0.4,
					0.88 * appear,
					0
				)
				li = li + 1
			end
		end
	end
	local march = deriveMarchTitle(rg)
	local footY = inY + 46
	uiInkDraw:drawSegment(
		Vec2(rightX, footY + 36),
		Vec2(rightX + rightW, footY + 36),
		0.7,
		redFaint
	)
	ctx.texts:put(
		"xs",
		"此行雅号",
		rightX,
		footY + 20,
		toColor(PALETTE.xuanInkSub),
		0,
		0.5,
		"Left",
		1.4,
		0.82 * appear,
		0
	)
	ctx.texts:put(
		"md",
		("「" .. march.title) .. "」",
		rightX - 4,
		footY - 2,
		toColor(PALETTE.xuanInk),
		0,
		0.5,
		"Left",
		2.2,
		0.96 * appear,
		0
	)
	ctx.texts:put(
		"xs",
		march.subtitle,
		rightX + 4,
		footY - 24,
		toColor(PALETTE.xuanInkSub),
		0,
		0.5,
		"Left",
		0.8,
		0.86 * appear,
		0
	)
	drawLoneSeal(
		uiInkDraw,
		uiArt,
		ctx.texts,
		"rg_ledger_seal",
		rightX + rightW - 22,
		footY + 2,
		24,
		46,
		march.sealTop,
		march.sealBot,
		PALETTE.sealRed,
		PALETTE.sealText,
		0.94 * appear,
		5
	)
end
return ____exports
