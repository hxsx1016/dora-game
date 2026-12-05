-- [ts]: touch_hud_landscape.ts
local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__New = ____lualib.__TS__New
local __TS__ArraySlice = ____lualib.__TS__ArraySlice
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf
local ____exports = {}
local ____talent_catalog = require("Script.watch.fe.ui.talent_catalog")
local drawTalentGlyph = ____talent_catalog.drawTalentGlyph
local resolveTalentVisual = ____talent_catalog.resolveTalentVisual
local ____Dora = require("Dora")
local App = ____Dora.App
local BlendFunc = ____Dora.BlendFunc
local Color = ____Dora.Color
local DrawNode = ____Dora.DrawNode
local Node = ____Dora.Node
local Rect = ____Dora.Rect
local Vec2 = ____Dora.Vec2
local ____run = require("Script.watch.run")
local TALENT_CATALOG = ____run.TALENT_CATALOG
local talentNames = ____run.talentNames
local ____craft = require("Script.watch.craft")
local CRAFT_RECIPES = ____craft.CRAFT_RECIPES
local missingMaterials = ____craft.missingMaterials
local ____aim_assist = require("Script.watch.input.aim_assist")
local collectAimTargets = ____aim_assist.collectAimTargets
local projectMuzzle = ____aim_assist.projectMuzzle
local ____touch_interact_meta = require("Script.watch.input.touch_interact_meta")
local deriveInteractActionMeta = ____touch_interact_meta.deriveInteractActionMeta
local ____adapter = require("Script.watch.fe.adapter")
local deriveWorldPrompt = ____adapter.deriveWorldPrompt
local ____assets = require("Script.watch.fe.assets")
local AssetSlotHost = ____assets.AssetSlotHost
local ____textpool = require("Script.watch.fe.ui.textpool")
local TextPool = ____textpool.TextPool
local ____play_prompts = require("Script.watch.fe.ui.play_prompts")
local isCutsceneBlockingPlay = ____play_prompts.isCutsceneBlockingPlay
local ____theme = require("Script.watch.fe.theme")
local PALETTE = ____theme.PALETTE
local drawBlossomDot = ____theme.drawBlossomDot
local drawDiamond = ____theme.drawDiamond
local drawHairline = ____theme.drawHairline
local drawSilkVeil = ____theme.drawSilkVeil
local fillRadialGlow = ____theme.fillRadialGlow
local toColor = ____theme.toColor
local visualTextWidth = ____theme.visualTextWidth
local TWO_PI = math.pi * 2
local HALF_PI = math.pi * 0.5
local STICK_BASE_R_LANDSCAPE = 64
--- 横屏触控叠加层缩放（物理 dp 感知）：
-- - 桌面 / Web 1x 逻辑像素保持 vp.uiScale 不变；
-- - 高 DPI 物理像素视口（安卓手机/平板/高密移动 Web）向 ~46–52dp 目标收敛（dpr * 0.72），
--   避免 6.1 寸 2400×1080 手机按钮缩到 ~31dp 或 11 寸平板按钮过大遮挡画面。
local function computeLandscapeOverlayScale(vp)
	local base = math.max(0.25, vp.uiScale)
	local dpr = 1
	do
		local function ____catch()
			dpr = 1
		end
		local ____try = pcall(function()
			local rawDpr = App.devicePixelRatio
			if type(rawDpr) == "number" and rawDpr > 1.05 then
				dpr = math.max(
					1,
					math.min(4, rawDpr)
				)
			end
		end)
		if not ____try then
			____catch()
		end
	end
	local viewMatchesBuffer = false
	do
		local function ____catch()
			viewMatchesBuffer = false
		end
		local ____try = pcall(function()
			local bufW = App.bufferSize.width
			if bufW > 0 and math.abs(vp.fullW - bufW) <= 8 then
				viewMatchesBuffer = true
			end
		end)
		if not ____try then
			____catch()
		end
	end
	if dpr > 1.05 and viewMatchesBuffer then
		local dpTarget = dpr * 0.72
		local maxForHeight = math.max(base, vp.fullH / 460)
		local minForTablet = base * 0.78
		return math.max(
			minForTablet,
			math.min(maxForHeight, dpTarget)
		)
	end
	return base
end
local function accentPalette(accent)
	if accent == "cyan" then
		return PALETTE.cyan
	end
	if accent == "amber" then
		return PALETTE.amber
	end
	if accent == "rouge" then
		return PALETTE.rouge
	end
	if accent == "emerald" then
		return PALETTE.emerald
	end
	return PALETTE.silkLine
end
local function accentCore(accent)
	if accent == "cyan" then
		return PALETTE.cyanCore
	end
	if accent == "amber" then
		return PALETTE.amberCore
	end
	if accent == "rouge" then
		return PALETTE.crimsonCore
	end
	if accent == "emerald" then
		return PALETTE.emerald
	end
	return PALETTE.textBright
end
local function drawRingArc(draw, cx, cy, r, startRad, sweepRad, thickness, color, segments)
	if segments == nil then
		segments = 28
	end
	if r <= 1 or math.abs(sweepRad) <= 0.001 then
		return
	end
	local n = math.max(
		4,
		math.ceil(segments * math.min(
			1,
			math.abs(sweepRad) / TWO_PI
		))
	)
	local prevX = cx + math.cos(startRad) * r
	local prevY = cy + math.sin(startRad) * r
	local i = 1
	do
		i = 1
		while i <= n do
			local a = startRad + sweepRad * i / n
			local nx = cx + math.cos(a) * r
			local ny = cy + math.sin(a) * r
			draw:drawSegment(
				Vec2(prevX, prevY),
				Vec2(nx, ny),
				thickness,
				color
			)
			prevX = nx
			prevY = ny
			i = i + 1
		end
	end
end
local function fillCirclePoly(draw, cx, cy, r, fill, borderWidth, borderColor, segments)
	if borderWidth == nil then
		borderWidth = 0
	end
	if segments == nil then
		segments = 26
	end
	local pts = {}
	local i = 0
	do
		i = 0
		while i < segments do
			local a = TWO_PI * i / segments
			pts[#pts + 1] = Vec2(
				cx + math.cos(a) * r,
				cy + math.sin(a) * r
			)
			i = i + 1
		end
	end
	if borderWidth > 0 and borderColor ~= nil then
		draw:drawPolygon(pts, fill, borderWidth, borderColor)
	else
		draw:drawPolygon(pts, fill)
	end
end
local function isNearLowLedgeForButton(p)
	if p.childMode then
		return false
	end
	local a = p.player
	local probeX = a.x + a.facing * 26
	local i = 0
	do
		i = 0
		while i < #p.boxes do
			do
				local b = p.boxes[i + 1]
				if b.broken == true or b.hidden == true then
					goto __continue32
				end
				local h = b.y1 - b.y0
				if h >= 24 and h <= 62 and probeX >= b.x0 - 16 and probeX <= b.x1 + 16 and math.abs(a.y - b.y0) <= 14 then
					return true
				end
			end
			::__continue32::
			i = i + 1
		end
	end
	return false
end
local function isInLowArch(p)
	if p:isUnderLowCeiling() then
		return true
	end
	local arch = p.room.arch
	if arch.h <= 0 then
		return false
	end
	return p.player.x >= arch.x0 - 10 and p.player.x <= arch.x1 + 10 and p.player.y <= arch.y + arch.h
end
____exports.TouchControls = __TS__Class()
local TouchControls = ____exports.TouchControls
TouchControls.name = "TouchControls"
function TouchControls.prototype.____constructor(self, parent, portraitDelegate)
	self.portraitTalentCards = {}
	self.portraitModalPills = {}
	self.portraitCraftCards = {}
	self.lastScreen = "title"
	self.time = 0
	self.hasDrawn = false
	self.portraitDelegate = portraitDelegate
	self.overlayRoot = Node()
	self.overlayRoot.order = 60
	self.overlayRoot:addTo(parent)
	if portraitDelegate ~= nil then
		local deck = DrawNode()
		deck.order = 0
		deck:addTo(self.overlayRoot)
		self.deckDraw = deck
	end
	self.padDraw = DrawNode()
	self.padDraw.order = 2
	self.padDraw:addTo(self.overlayRoot)
	self.padArt = __TS__New(AssetSlotHost, self.overlayRoot, 3)
	self.padInkDraw = DrawNode()
	self.padInkDraw.order = 5
	self.padInkDraw:addTo(self.overlayRoot)
	local additive = BlendFunc("SrcAlpha", "One")
	self.padGlow = DrawNode()
	self.padGlow.order = 7
	self.padGlow.blendFunc = additive
	self.padGlow:addTo(self.overlayRoot)
	self.texts = __TS__New(TextPool, self.overlayRoot, 10, {xs = 24, sm = 12})
end
function TouchControls.prototype.getAllocatedLabelCount(self)
	return self.texts.totalAllocated
end
function TouchControls.prototype.getTopRightStageAvoidUi(self)
	local ctx = self.lastContext
	if ctx == nil or not ctx.overlayActive or ctx.viewport.isPortrait then
		return 0
	end
	local vp = ctx.viewport
	local ovScale = math.max(0.25, ctx.overlayScale)
	local uiScale = math.max(0.25, vp.uiScale)
	local stageRight = vp.stageX + vp.stageW
	local stageTop = vp.stageY + vp.stageH
	local hudBandMinY = stageTop - 92 * uiScale
	local maxAvoid = 0
	local i = 0
	do
		i = 0
		while i < #ctx.buttons do
			do
				local btn = ctx.buttons[i + 1]
				if btn.id ~= "pause" and btn.id ~= "mute" and btn.id ~= "fullscreen" then
					goto __continue44
				end
				local bx0 = (btn.rect ~= nil and btn.rect.x or btn.x - btn.r) * ovScale
				local by0 = (btn.rect ~= nil and btn.rect.y or btn.y - btn.r) * ovScale
				local by1 = (btn.rect ~= nil and btn.rect.y + btn.rect.height or btn.y + btn.r) * ovScale
				if by0 >= stageTop or by1 <= hudBandMinY then
					goto __continue44
				end
				if bx0 < stageRight then
					local intrusionUi = (stageRight - bx0) / uiScale + 18
					if intrusionUi > maxAvoid then
						maxAvoid = intrusionUi
					end
				end
			end
			::__continue44::
			i = i + 1
		end
	end
	return math.max(
		0,
		math.min(
			260,
			math.floor(maxAvoid + 0.5)
		)
	)
end
function TouchControls.prototype.getLayoutSummary(self, router)
	local buttonIds = {}
	local zoneIds = {}
	if self.lastContext ~= nil then
		local i = 0
		do
			i = 0
			while i < #self.lastContext.buttons do
				buttonIds[#buttonIds + 1] = self.lastContext.buttons[i + 1].id
				i = i + 1
			end
		end
		do
			i = 0
			while i < #self.lastContext.rectZones do
				zoneIds[#zoneIds + 1] = self.lastContext.rectZones[i + 1].id
				i = i + 1
			end
		end
	end
	local ____buttonIds_6 = buttonIds
	local ____zoneIds_7 = zoneIds
	local ____temp_0
	if self.lastContext ~= nil then
		____temp_0 = self.lastContext.viewport.isPortrait
	else
		____temp_0 = false
	end
	local ____temp_1
	if self.lastContext ~= nil then
		____temp_1 = self.lastContext.overlayActive
	else
		____temp_1 = false
	end
	local ____temp_2
	if router ~= nil then
		____temp_2 = router.crouchToggled
	else
		____temp_2 = false
	end
	local ____temp_3
	if router ~= nil then
		____temp_3 = router.slowToggled
	else
		____temp_3 = false
	end
	local ____temp_4
	if router ~= nil then
		____temp_4 = router.coverToggled
	else
		____temp_4 = false
	end
	local ____temp_5
	if router ~= nil then
		____temp_5 = router.cartGripLatched
	else
		____temp_5 = false
	end
	return {
		buttonIds = ____buttonIds_6,
		zoneIds = ____zoneIds_7,
		isPortrait = ____temp_0,
		overlayActive = ____temp_1,
		crouchToggled = ____temp_2,
		slowToggled = ____temp_3,
		coverToggled = ____temp_4,
		cartGripLatch = ____temp_5
	}
end
function TouchControls.prototype.syncContext(self, params)
	self.time = self.time + math.min(
		0.05,
		math.max(0, params.dt)
	)
	self.portraitTalentCards = {}
	self.portraitModalPills = {}
	self.portraitCraftCards = {}
	self.portraitReloadPadVis = nil
	self.tacticalPill = nil
	self.lastScreen = params.screen
	self.lastPlay = params.play
	local vp = params.viewport
	local p = params.play
	local router = params.router
	local pDel = self.portraitDelegate
	local isPortrait = pDel ~= nil and vp.isPortrait
	local overlayScale = isPortrait and math.max(1, vp.portraitScale) or computeLandscapeOverlayScale(vp)
	local ovW = vp.fullW / math.max(0.25, overlayScale)
	local ovH = vp.fullH / math.max(0.25, overlayScale)
	local deckHOv = vp.deckH / math.max(0.25, overlayScale)
	local safeL = vp.safe.left / math.max(0.25, overlayScale)
	local safeR = vp.safe.right / math.max(0.25, overlayScale)
	local safeT = vp.safe.top / math.max(0.25, overlayScale)
	local safeB = vp.safe.bottom / math.max(0.25, overlayScale)
	local stageLeftOv = vp.stageX / math.max(0.25, overlayScale)
	local stageRightOv = (vp.stageX + vp.stageW) / math.max(0.25, overlayScale)
	local stageBotOv = vp.stageY / math.max(0.25, overlayScale)
	local stageTopOv = (vp.stageY + vp.stageH) / math.max(0.25, overlayScale)
	local leftMatteOv = stageLeftOv
	local rightMatteOv = ovW - stageRightOv
	local botMatteOv = stageBotOv
	local topMatteOv = ovH - stageTopOv
	local overlayActive = params.overlayActive
	local sc = router.settings.touchScale
	local isPlayMode = params.mode == 1 and params.screen == "play" and p ~= nil
	local gameplayActive = isPlayMode
	local ____temp_10 = not isPlayMode or p == nil or p.paused or p.reloadOpen or p.craftBench.active or p.escortFailed or p.talentModalActive or params.ledgerOpen == true
	if not ____temp_10 then
		local ____opt_8 = p.tutorialGuide
		____temp_10 = (____opt_8 and ____opt_8.completed) == true
	end
	local modal = ____temp_10
	local cutsceneBlocking = isPlayMode and p ~= nil and isCutsceneBlockingPlay(p)
	local allowDepth = p ~= nil and p.room.depth ~= nil
	local cart = p ~= nil and p.room.cart or nil
	local cartNearby = p ~= nil and cart ~= nil and not p.cartDocked and cart.bodyW > 0 and (p.gripping or p:cartHandleInReach())
	local canBottleAim = isPlayMode and p ~= nil and p.childMode and (p.room.key == "village" or p.room.key == "tutorial") and p.hasBottle and not p.passed
	local peacefulRoom = p ~= nil and (p.room.key == "museum" or p.room.key == "tower")
	local gateWait = isPlayMode and p ~= nil and p.phase == "gate-wait"
	local canShoot = gameplayActive and p ~= nil and not p.childMode and not peacefulRoom and not gateWait and not p.gripping and not cutsceneBlocking and not modal and p.escort.state ~= "calming"
	local buttons = {}
	local rectZones = {}
	local pGeom = isPortrait and pDel ~= nil and pDel:computeStickGeom(
		vp,
		ovW,
		safeL,
		safeB,
		sc
	) or nil
	local stickMaxR = pGeom ~= nil and pGeom.stickMaxR or STICK_BASE_R_LANDSCAPE * sc
	local landStickX = leftMatteOv > 24 and math.max(
		safeL + 92 * sc,
		math.min(safeL + 126 * sc, leftMatteOv * 0.55 + 48 * sc)
	) or safeL + 126 * sc
	local landStickY = botMatteOv > 2 and math.max(safeB + 112 * sc, stageBotOv + 66 * sc) or safeB + 126 * sc
	local stickDefaultX = pGeom ~= nil and pGeom.stickDefaultX or landStickX
	local stickDefaultY = pGeom ~= nil and pGeom.stickDefaultY or landStickY
	local stickZoneMaxX = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxX or ovW * 0.46)
	local stickZoneMaxY = gateWait and 0 or (pGeom ~= nil and pGeom.stickZoneMaxY or ovH - 110)
	local bottleCancelCenter = {x = ovW - safeR - 106 * sc, y = safeB + 124 * sc, r = 44 * sc}
	local fireCancelCenter = isPortrait and ({
		x = ovW * 0.5,
		y = math.max(safeB + 40 * sc, deckHOv - 38 * sc),
		r = 34 * sc
	}) or ({x = ovW - safeR - 278 * sc, y = safeB + 236 * sc, r = 38 * sc})
	if overlayActive then
		if isPortrait and pDel ~= nil then
			pDel:pushTopButtons(
				buttons,
				vp,
				ovW,
				ovH,
				safeR,
				gameplayActive,
				p,
				params.isMuted,
				params.isFullscreen,
				params.canToggleFullscreen
			)
		elseif isPlayMode and not modal then
			local px = rightMatteOv - safeR >= 100 and math.max(stageRightOv + 4, ovW - safeR - 102) or ovW - safeR - 112
			local py = ovH - safeT - 66
			if topMatteOv >= 64 then
				py = math.max(
					stageTopOv + 8,
					math.min(
						ovH - safeT - 48,
						stageTopOv + math.max(10, (topMatteOv - 42) * 0.35)
					)
				)
			elseif topMatteOv > 2 then
				py = stageTopOv - math.max(0, safeT - topMatteOv) - 58
			end
			buttons[#buttons + 1] = {
				id = "pause",
				x = px + 46,
				y = py + 21,
				r = 28,
				shape = "pill",
				rect = Rect(px, py, 94, 42),
				label = "暂歇",
				accent = "silk",
				active = false,
				highlighted = false,
				progress = 0,
				dimmed = false
			}
			if params.showWebTopPills then
				local mw = 58
				local mx = px - mw - 10
				buttons[#buttons + 1] = {
					id = "mute",
					x = mx + mw * 0.5,
					y = py + 21,
					r = 22,
					shape = "pill",
					rect = Rect(mx, py + 4, mw, 34),
					label = params.isMuted and "静音" or "有声",
					accent = params.isMuted and "rouge" or "cyan",
					active = params.isMuted,
					highlighted = false,
					progress = 0,
					dimmed = false
				}
				if params.canToggleFullscreen then
					local fw = 58
					local fx = mx - fw - 8
					buttons[#buttons + 1] = {
						id = "fullscreen",
						x = fx + fw * 0.5,
						y = py + 21,
						r = 22,
						shape = "pill",
						rect = Rect(fx, py + 4, fw, 34),
						label = params.isFullscreen and "窗口" or "全屏",
						accent = "silk",
						active = params.isFullscreen,
						highlighted = false,
						progress = 0,
						dimmed = false
					}
				end
			end
		end
	end
	if isPortrait and pDel ~= nil and overlayActive and params.screen ~= "splash" and (not gameplayActive or isPlayMode and p ~= nil and p.paused) then
		pDel:pushMenuNavButtons(
			buttons,
			vp,
			ovW,
			safeL,
			safeR,
			safeB
		)
	end
	local prompt
	local portraitReloadPad
	if isPlayMode and p ~= nil and not p.paused and not cutsceneBlocking then
		local function addZone(id, b)
			rectZones[#rectZones + 1] = {
				id = id,
				rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale)
			}
		end
		if overlayActive then
			local quick = params.tutorialQuick
			if quick ~= nil then
				addZone("tutorial:reset", quick.reset)
				addZone("tutorial:skip", quick.skip)
			end
			if params.jitTipClose ~= nil then
				addZone("jit:dismiss", params.jitTipClose)
			end
		end
		if p.reloadOpen and isPortrait and overlayActive and deckHOv >= 168 then
			local wheel = params.reloadWheelLayout or ({panelCenterX = 940, panelCenterY = 374, cellStep = 66})
			local padX = math.max(14, safeL + 12)
			local btnY = safeB + 32
			local btnH = 38
			local gridBot = btnY + btnH + 22
			local gridTop = deckHOv - 20
			local availH = math.max(108, gridTop - gridBot)
			local step = math.max(
				46,
				math.min(
					72,
					math.min((ovW - padX * 2 - 44) * 0.44, availH * 0.42)
				)
			)
			local cx = ovW * 0.5
			local cy = gridBot + availH * 0.5
			local padHalf = step + 34
			local padRect = Rect(cx - padHalf, cy - padHalf, padHalf * 2, padHalf * 2)
			portraitReloadPad = {
				cx = cx,
				cy = cy,
				step = step,
				wheelCx = wheel.panelCenterX,
				wheelCy = wheel.panelCenterY,
				wheelStep = wheel.cellStep,
				rect = padRect
			}
			self.portraitReloadPadVis = {
				cx = cx,
				cy = cy,
				step = step,
				rect = padRect,
				path = __TS__ArraySlice(p.reloadPath)
			}
			local hasAmmo = p:canUseAmmoPack()
			local gap = 8
			local availW = ovW - padX * 2
			local count = hasAmmo and 3 or 2
			local bw = (availW - gap * (count - 1)) / count
			local rReset = Rect(padX, btnY, bw, btnH)
			local rCancel = Rect(padX + bw + gap, btnY, bw, btnH)
			rectZones[#rectZones + 1] = {id = "reload:reset", rect = rReset}
			rectZones[#rectZones + 1] = {id = "reload:cancel", rect = rCancel}
			local ____self_portraitModalPills_11 = self.portraitModalPills
			____self_portraitModalPills_11[#____self_portraitModalPills_11 + 1] = {
				id = "reload:reset",
				rect = rReset,
				label = "重画",
				accent = "rouge",
				highlighted = #p.reloadPath > 1
			}
			local ____self_portraitModalPills_12 = self.portraitModalPills
			____self_portraitModalPills_12[#____self_portraitModalPills_12 + 1] = {
				id = "reload:cancel",
				rect = rCancel,
				label = "收起盘面",
				accent = "silk",
				highlighted = false
			}
			if hasAmmo then
				local rAmmo = Rect(padX + (bw + gap) * 2, btnY, bw, btnH)
				rectZones[#rectZones + 1] = {id = "reload:ammo", rect = rAmmo}
				local ____self_portraitModalPills_13 = self.portraitModalPills
				____self_portraitModalPills_13[#____self_portraitModalPills_13 + 1] = {
					id = "reload:ammo",
					rect = rAmmo,
					label = "弹包 ×" .. tostring(p.run.inventory.ammo),
					accent = "amber",
					highlighted = true
				}
			end
		end
		if p.craftBench.active and isPortrait and overlayActive and deckHOv >= 168 then
			local padX = math.max(12, safeL + 10)
			local gap = 8
			local availW = ovW - padX * 2
			local btnY = safeB + 32
			local btnH = 40
			local selIdx = params.craftSelectedIdx or 0
			local count = #CRAFT_RECIPES
			if count > 0 then
				local cardW = (availW - gap * (count - 1)) / count
				local cardY = btnY + btnH + 12
				local cardH = math.max(
					76,
					math.min(138, deckHOv - cardY - 12)
				)
				local inv = p.run.inventory
				local ci = 0
				do
					ci = 0
					while ci < count do
						local rec = CRAFT_RECIPES[ci + 1]
						local r = Rect(padX + ci * (cardW + gap), cardY, cardW, cardH)
						rectZones[#rectZones + 1] = {
							id = "craft:card:" .. tostring(ci),
							rect = r
						}
						local crafted = p.run.story.craftedWeapon == rec.id
						local equipped = p.equippedWeapon == rec.id
						local miss = missingMaterials(inv, rec)
						local canCraft = not crafted and p.run.story.craftedWeapon == "" and #miss == 0
						local costParts = {}
						if (rec.cost.wood or 0) > 0 then
							costParts[#costParts + 1] = (("木 " .. tostring(inv.wood)) .. "/") .. tostring(rec.cost.wood or 0)
						end
						if (rec.cost.bell or 0) > 0 then
							costParts[#costParts + 1] = (("铃 " .. tostring(inv.bell)) .. "/") .. tostring(rec.cost.bell or 0)
						end
						local ____self_portraitCraftCards_14 = self.portraitCraftCards
						____self_portraitCraftCards_14[#____self_portraitCraftCards_14 + 1] = {
							idx = ci,
							rect = r,
							title = rec.name,
							sub = rec.enhancedEffect == "light" and "增强 · 灯纹穿透" or "增强 · 铃纹回声",
							cost = table.concat(costParts, "  "),
							selected = ci == selIdx,
							canCraft = canCraft,
							crafted = crafted,
							equipped = equipped
						}
						ci = ci + 1
					end
				end
				local selRec = CRAFT_RECIPES[math.max(
					0,
					math.min(count - 1, selIdx)
				) + 1]
				local selCrafted = p.run.story.craftedWeapon == selRec.id
				local selEquipped = p.equippedWeapon == selRec.id
				local selCanCraft = not selCrafted and p.run.story.craftedWeapon == "" and #missingMaterials(inv, selRec) == 0
				local confirmW = availW * 0.62
				local closeW = availW - confirmW - gap
				local rConf = Rect(padX, btnY, confirmW, btnH)
				local rClose = Rect(padX + confirmW + gap, btnY, closeW, btnH)
				rectZones[#rectZones + 1] = {id = "craft:confirm", rect = rConf}
				rectZones[#rectZones + 1] = {id = "craft:close", rect = rClose}
				local confLabel = selEquipped and "已佩此铳" or (selCrafted and "改佩 · " .. selRec.name or (selCanCraft and "确认打造 · " .. selRec.name or "材料不足"))
				local ____self_portraitModalPills_15 = self.portraitModalPills
				____self_portraitModalPills_15[#____self_portraitModalPills_15 + 1] = {
					id = "craft:confirm",
					rect = rConf,
					label = confLabel,
					accent = (selCanCraft or selCrafted and not selEquipped) and "amber" or "silk",
					highlighted = selCanCraft or selCrafted and not selEquipped
				}
				local ____self_portraitModalPills_16 = self.portraitModalPills
				____self_portraitModalPills_16[#____self_portraitModalPills_16 + 1] = {
					id = "craft:close",
					rect = rClose,
					label = "收起工台",
					accent = "silk",
					highlighted = false
				}
			end
		end
		if not p.reloadOpen and not p.craftBench.active then
			if not p.escortFailed and not params.ledgerOpen and params.ledgerBox and params.ledgerBox.width > 0 then
				addZone("ledger:toggle", params.ledgerBox)
			end
			if not p.escortFailed and not params.ledgerOpen and #p:getStoryTalentOffers() > 0 and params.talentToggleBox and params.talentToggleBox.width > 0 then
				addZone("talent:toggle", params.talentToggleBox)
			end
			if params.escortDeathBoxes then
				addZone("escort:retry", params.escortDeathBoxes.retry)
				addZone("escort:title", params.escortDeathBoxes.title)
			end
			do
				local i = 0
				while i < #params.storyTalentBoxes do
					addZone(
						"talent:" .. tostring(i),
						params.storyTalentBoxes[i + 1]
					)
					i = i + 1
				end
			end
			if isPortrait and overlayActive and deckHOv >= 160 then
				local padX = math.max(12, safeL + 10)
				local gap = 8
				local availW = ovW - padX * 2
				if params.ledgerOpen then
					local bw = math.min(240, availW)
					local bh = 44
					local rClose = Rect(
						(ovW - bw) * 0.5,
						safeB + math.max(54, deckHOv * 0.42 - bh * 0.5),
						bw,
						bh
					)
					rectZones[#rectZones + 1] = {id = "ledger:close", rect = rClose}
					local ____self_portraitModalPills_17 = self.portraitModalPills
					____self_portraitModalPills_17[#____self_portraitModalPills_17 + 1] = {
						id = "ledger:close",
						rect = rClose,
						label = "合卷返回",
						accent = "rouge",
						highlighted = true
					}
				elseif p.escortFailed then
					local bw = (availW - gap) * 0.5
					local bh = 46
					local by = safeB + math.max(54, deckHOv * 0.42 - bh * 0.5)
					local rRetry = Rect(padX, by, bw, bh)
					local rTitle = Rect(padX + bw + gap, by, bw, bh)
					rectZones[#rectZones + 1] = {id = "escort:retry", rect = rRetry}
					rectZones[#rectZones + 1] = {id = "escort:title", rect = rTitle}
					local ____self_portraitModalPills_18 = self.portraitModalPills
					____self_portraitModalPills_18[#____self_portraitModalPills_18 + 1] = {
						id = "escort:retry",
						rect = rRetry,
						label = "重整再赴",
						accent = "amber",
						highlighted = true
					}
					local ____self_portraitModalPills_19 = self.portraitModalPills
					____self_portraitModalPills_19[#____self_portraitModalPills_19 + 1] = {
						id = "escort:title",
						rect = rTitle,
						label = "返回标题",
						accent = "silk",
						highlighted = false
					}
				elseif deckHOv >= 180 then
					local offers = p:getStoryTalentOffers()
					local count = math.min(#offers, #params.storyTalentBoxes)
					if count > 0 then
						local tall = p.talentModalActive
						local cardW = (availW - gap * (count - 1)) / count
						local togH = tall and 36 or 0
						local cardH = tall and math.max(
							92,
							math.min(148, deckHOv - safeB - togH - 54)
						) or 48
						local cardY = deckHOv - cardH - 10
						do
							local ti = 0
							while ti < count do
								local r = Rect(padX + ti * (cardW + gap), cardY, cardW, cardH)
								rectZones[#rectZones + 1] = {
									id = "talent:" .. tostring(ti),
									rect = r
								}
								local ____self_portraitTalentCards_20 = self.portraitTalentCards
								____self_portraitTalentCards_20[#____self_portraitTalentCards_20 + 1] = {slot = ti, id = offers[ti + 1], rect = r, tall = tall}
								ti = ti + 1
							end
						end
						if tall then
							local tw = math.min(168, availW * 0.54)
							local rTog = Rect(
								(ovW - tw) * 0.5,
								math.max(safeB + 30, cardY - togH - 10),
								tw,
								togH
							)
							rectZones[#rectZones + 1] = {id = "talent:toggle", rect = rTog}
							local ____self_portraitModalPills_21 = self.portraitModalPills
							____self_portraitModalPills_21[#____self_portraitModalPills_21 + 1] = {
								id = "talent:toggle",
								rect = rTog,
								label = "收束看地形",
								accent = "silk",
								highlighted = false
							}
						end
					end
				end
			end
		end
	end
	if isPlayMode and p ~= nil and not modal and not cutsceneBlocking then
		prompt = deriveWorldPrompt(p)
		if prompt ~= nil and (string.find(prompt.keyTag, "E", nil, true) or 0) - 1 >= 0 and params.cam ~= nil and params.assistHintsEnabled then
			local keyW = math.max(
				24,
				visualTextWidth(prompt.keyTag, 15) + 16
			)
			local labelW = visualTextWidth(prompt.label, 15)
			local pillW = keyW + labelW + 24
			local padX = math.max(115, pillW * 0.5 + 24)
			local point = params.cam:worldToScreen(prompt.x, prompt.y)
			local sxUi = math.max(
				padX + vp.safeUi.left,
				math.min(vp.uiW - padX - vp.safeUi.right, point.x / vp.uiScale)
			)
			local syUi = math.max(
				96 + vp.safeUi.bottom,
				math.min(vp.uiH - 110 - vp.safeUi.top, point.y / vp.uiScale)
			)
			local vx = vp.stageX + (sxUi - pillW * 0.5 - 12) * vp.uiScale
			local vy = vp.stageY + (syUi - 22) * vp.uiScale
			rectZones[#rectZones + 1] = {
				id = "worldPrompt",
				rect = Rect(vx / overlayScale, vy / overlayScale, (pillW + 24) * vp.uiScale / overlayScale, 44 * vp.uiScale / overlayScale)
			}
		end
	end
	if isPlayMode and p ~= nil and not p.paused and not modal and params.modeLocked == true and not overlayActive and params.hudPauseBox ~= nil and params.hudPauseBox.width > 0 then
		local b = params.hudPauseBox
		rectZones[#rectZones + 1] = {
			id = "emergencyPause",
			rect = Rect((vp.stageX + b.x * vp.uiScale) / overlayScale, (vp.stageY + b.y * vp.uiScale) / overlayScale, b.width * vp.uiScale / overlayScale, b.height * vp.uiScale / overlayScale)
		}
	end
	if isPlayMode and p ~= nil and not p.paused and overlayActive and not isPortrait and p.room.key == "tower" and p.phase == "tower-end" and p:towerEndReady() then
		local cx = ovW * 0.5
		local cy = botMatteOv - safeB >= 56 and safeB + (botMatteOv - safeB) * 0.5 or (botMatteOv > 2 and math.max(safeB + 46, stageBotOv + 46) or safeB + 46)
		buttons[#buttons + 1] = {
			id = "nav_confirm",
			x = cx,
			y = cy,
			r = 26,
			shape = "pill",
			rect = Rect(cx - 88, cy - 22, 176, 44),
			label = "继续 · 归程",
			accent = "amber",
			active = false,
			highlighted = true,
			progress = 0,
			dimmed = false
		}
	end
	if overlayActive and gameplayActive and p ~= nil and not modal and not cutsceneBlocking then
		local interactMeta = deriveInteractActionMeta(
			p,
			prompt or deriveWorldPrompt(p),
			cartNearby,
			router.cartGripLatched
		)
		local nearLedge = isNearLowLedgeForButton(p)
		if isPortrait and pDel ~= nil and pGeom ~= nil then
			bottleCancelCenter = pDel:pushActionButtons(
				buttons,
				vp,
				ovW,
				safeR,
				safeB,
				pGeom,
				sc,
				p,
				isPlayMode,
				canBottleAim,
				nearLedge,
				interactMeta,
				router
			)
			if not p.childMode and not peacefulRoom and not gateWait then
				local tac = p:getTacticalItemAction()
				if tac ~= nil then
					local u = pGeom.unitPortrait * sc
					local pw = math.floor(76 * u + 0.5)
					local ph = math.floor(32 * u + 0.5)
					local rightX = ovW - safeR - math.floor(64 * u + 0.5)
					local bottomY = math.max(
						safeB + math.floor(68 * u + 0.5),
						deckHOv * 0.36
					)
					local tx = rightX - math.floor(166 * u + 0.5)
					local ty = bottomY + math.floor(56 * u + 0.5)
					local tr = Rect(tx - pw * 0.5, ty - ph * 0.5, pw, ph)
					rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr}
					self.tacticalPill = {
						rect = tr,
						label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""),
						accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber"
					}
				end
			end
		else
			local rightX = rightMatteOv > 24 and math.min(
				ovW - safeR - 72 * sc,
				math.max(ovW - safeR - 92 * sc, stageRightOv + rightMatteOv * 0.35)
			) or ovW - safeR - 92 * sc
			local bottomY = botMatteOv > 2 and math.max(safeB + 96 * sc, stageBotOv + 56 * sc) or safeB + 110 * sc
			bottleCancelCenter = {x = rightX - 186 * sc, y = bottomY + 126 * sc, r = 42 * sc}
			fireCancelCenter = {x = rightX - 196 * sc, y = bottomY + 136 * sc, r = 38 * sc}
			local fireVis = router:getFireStickVisual()
			local inLowCeiling = isInLowArch(p)
			if gateWait then
				local gateBtnY = botMatteOv - safeB >= 112 * sc and safeB + (botMatteOv - safeB) * 0.5 or (botMatteOv > 2 and math.max(safeB + 82 * sc, stageBotOv + 72 * sc) or safeB + 82 * sc)
				local ____temp_23 = ovW * 0.5
				local ____temp_24 = 50 * sc
				local ____interactMeta_label_25 = interactMeta.label
				local ____temp_22
				if interactMeta.subLabel ~= "" then
					____temp_22 = interactMeta.subLabel
				else
					____temp_22 = "按住不放"
				end
				buttons[#buttons + 1] = {
					id = "interact",
					x = ____temp_23,
					y = gateBtnY,
					r = ____temp_24,
					label = ____interactMeta_label_25,
					subLabel = ____temp_22,
					accent = "amber",
					active = router:isButtonHeld("interact"),
					highlighted = true,
					progress = interactMeta.progress,
					dimmed = false
				}
			elseif not p.childMode then
				if not peacefulRoom then
					buttons[#buttons + 1] = {
						id = "fire",
						x = rightX,
						y = bottomY + 12 * sc,
						r = 44 * sc,
						label = fireVis.dragging and (fireVis.cancelHover and "松手取消" or "松手射") or "开火",
						subLabel = fireVis.dragging and "" or "拖瞄",
						accent = "rouge",
						active = router:isButtonHeld("fire"),
						highlighted = p.reloadPendingEffect ~= "",
						progress = 0,
						dimmed = p.gripping
					}
				end
				if not peacefulRoom or p.phase ~= "tower-end" then
					buttons[#buttons + 1] = {
						id = "jump",
						x = peacefulRoom and rightX or rightX - 118 * sc,
						y = peacefulRoom and bottomY + 10 * sc or bottomY - 12 * sc,
						r = 33 * sc,
						label = nearLedge and "翻越" or (peacefulRoom and "跳跃" or "翻滚"),
						accent = "cyan",
						active = router:isButtonHeld("jump"),
						highlighted = nearLedge,
						progress = 0,
						dimmed = p.gripping
					}
				end
				if not peacefulRoom then
					buttons[#buttons + 1] = {
						id = "cover",
						x = rightX - 122 * sc,
						y = bottomY + 92 * sc,
						r = 31 * sc,
						label = router.coverToggled and "离掩" or "掩体",
						accent = "cyan",
						active = router.coverToggled,
						highlighted = p.coverNear and not router.coverToggled,
						progress = 0,
						dimmed = not p.coverNear and not router.coverToggled
					}
				end
				buttons[#buttons + 1] = {
					id = "interact",
					x = rightX - 8 * sc,
					y = bottomY + 126 * sc,
					r = 36 * sc,
					label = interactMeta.label,
					subLabel = interactMeta.subLabel,
					accent = interactMeta.urgent and "rouge" or "amber",
					active = router:isButtonHeld("interact"),
					highlighted = interactMeta.available,
					progress = interactMeta.progress,
					dimmed = not interactMeta.available
				}
				local ____temp_28 = isPlayMode and not peacefulRoom
				if ____temp_28 then
					local ____opt_26 = p.room.campaign
					____temp_28 = (____opt_26 and ____opt_26.reloadPuzzle) == true
				end
				if ____temp_28 and p.reloadPendingEffect == "" and not p.reloadOpen then
					buttons[#buttons + 1] = {
						id = "flare",
						x = rightX - 208 * sc,
						y = bottomY + 10 * sc,
						r = 28 * sc,
						label = "换弹",
						accent = "amber",
						active = false,
						highlighted = false,
						progress = 0,
						dimmed = p.gripping
					}
				end
				if isPlayMode and p.archive.artifactOwned then
					local eq = p.equippedWeapon == "time_shuttler"
					local aw = 68 * sc
					local ah = 34 * sc
					local ax = rightX - 206 * sc
					local ay = bottomY + 92 * sc
					buttons[#buttons + 1] = {
						id = "artifact",
						x = ax,
						y = ay,
						r = 24 * sc,
						shape = "pill",
						rect = Rect(ax - aw * 0.5, ay - ah * 0.5, aw, ah),
						label = eq and "收器" or "穿梭",
						accent = "amber",
						active = eq,
						highlighted = eq,
						progress = 0,
						dimmed = false
					}
				end
				if isPlayMode and not peacefulRoom then
					local tac = p:getTacticalItemAction()
					if tac ~= nil then
						local tw = 86 * sc
						local th = 36 * sc
						local tx = rightX - 206 * sc
						local ty = bottomY + 138 * sc
						local tr = Rect(tx - tw * 0.5, ty - th * 0.5, tw, th)
						rectZones[#rectZones + 1] = {id = "tactical:use", rect = tr}
						self.tacticalPill = {
							rect = tr,
							label = tac.label .. (tac.count > 0 and "×" .. tostring(tac.count) or ""),
							accent = (tac.kind == "ammo" or tac.kind == "shield") and "rouge" or "amber"
						}
					end
				end
			else
				buttons[#buttons + 1] = {
					id = "jump",
					x = rightX,
					y = bottomY + 12 * sc,
					r = 38 * sc,
					label = "跳跃",
					accent = "amber",
					active = router:isButtonHeld("jump"),
					highlighted = false,
					progress = 0,
					dimmed = p.gripping or inLowCeiling
				}
				buttons[#buttons + 1] = {
					id = "crouch",
					x = rightX - 110 * sc,
					y = bottomY - 8 * sc,
					r = 34 * sc,
					label = router.crouchToggled and "起身" or "蹲伏",
					accent = "emerald",
					active = router.crouchToggled or p.player.crouch,
					highlighted = p.scavChase and not p.player.crouch or router.crouchToggled and not inLowCeiling,
					progress = 0,
					dimmed = false
				}
				buttons[#buttons + 1] = {
					id = "cover",
					x = rightX - 202 * sc,
					y = bottomY - 14 * sc,
					r = 29 * sc,
					label = router.slowToggled and "常步" or "轻步",
					accent = "silk",
					active = router.slowToggled,
					highlighted = false,
					progress = 0,
					dimmed = false
				}
				buttons[#buttons + 1] = {
					id = "interact",
					x = rightX - 10 * sc,
					y = bottomY + 118 * sc,
					r = 36 * sc,
					label = interactMeta.label,
					subLabel = interactMeta.subLabel,
					accent = interactMeta.urgent and "rouge" or "amber",
					active = router:isButtonHeld("interact"),
					highlighted = interactMeta.available,
					progress = interactMeta.progress,
					dimmed = not interactMeta.available
				}
				if canBottleAim then
					buttons[#buttons + 1] = {
						id = "bottle",
						x = rightX - 116 * sc,
						y = bottomY + 98 * sc,
						r = 38 * sc,
						label = "投瓶",
						subLabel = "拖瞄",
						accent = "amber",
						active = router:isButtonHeld("bottle"),
						highlighted = true,
						progress = math.min(1, p.aimHold / 0.12),
						dimmed = false
					}
				end
			end
		end
	end
	local enemyTargets
	if params.enemyTargets ~= nil then
		enemyTargets = params.enemyTargets
	elseif canShoot and router.settings.aimAssist and p ~= nil then
		enemyTargets = collectAimTargets(p, params.cam, vp.stageW, vp.stageH)
	else
		enemyTargets = {}
	end
	local muzzle = p ~= nil and projectMuzzle(p, params.cam) or nil
	local playerScreenX = muzzle and muzzle.x or vp.stageW * 0.5
	local playerScreenY = muzzle and muzzle.y or vp.stageH * 0.38
	local ctx = {
		viewport = vp,
		overlayScale = overlayScale,
		overlayActive = overlayActive,
		activeInputMode = params.activeInputMode or "touch",
		modeLocked = params.modeLocked == true,
		inMenuScreen = params.inMenuScreen == true,
		allowAutoGameplayTouch = params.allowAutoGameplayTouch,
		allowMouseOnOverlay = params.allowMouseOnOverlay,
		modal = modal,
		gameplayActive = gameplayActive,
		cutsceneBlocking = cutsceneBlocking,
		childMode = p ~= nil and p.childMode,
		allowDepth = allowDepth,
		canShoot = canShoot,
		canBottleAim = canBottleAim,
		cartNearby = cartNearby,
		cartGripping = p ~= nil and p.gripping,
		cartUsesToggle = p ~= nil and p.room.key == "c2-granary",
		coverNear = p ~= nil and p.coverNear,
		playerRolling = p ~= nil and p.player.rollT > 0,
		inLowArch = p ~= nil and isInLowArch(p),
		inTowerEnd = isPlayMode and p ~= nil and p.room.key == "tower" and p.phase == "tower-end",
		playerFacing = p ~= nil and p.player.facing or 1,
		playerScreenX = playerScreenX,
		playerScreenY = playerScreenY,
		enemyTargets = enemyTargets,
		stickZoneMaxX = stickZoneMaxX,
		stickZoneMaxY = stickZoneMaxY,
		stickDefaultX = stickDefaultX,
		stickDefaultY = stickDefaultY,
		stickMaxR = stickMaxR,
		stickFixedOrigin = isPortrait,
		buttons = buttons,
		rectZones = rectZones,
		bottleCancelCenter = bottleCancelCenter,
		fireCancelCenter = fireCancelCenter,
		portraitReloadPad = portraitReloadPad
	}
	self.lastContext = ctx
	router:setFrameContext(ctx, params.dt)
	return ctx
end
function TouchControls.prototype.render(self, router)
	local ctx = self.lastContext
	local pDel = self.portraitDelegate
	local portraitVisible = pDel ~= nil and ctx ~= nil and ctx.viewport.isPortrait
	local visible = ctx ~= nil and (ctx.overlayActive or portraitVisible)
	if not visible then
		if not self.hasDrawn then
			return
		end
		local ____opt_33 = self.deckDraw
		if ____opt_33 ~= nil then
			____opt_33:clear()
		end
		self.padDraw:clear()
		self.padInkDraw:clear()
		self.padGlow:clear()
		self.padArt:beginFrame()
		self.padArt:endFrame()
		self.texts:hideAll()
		self.hasDrawn = false
		return
	end
	self.hasDrawn = true
	local ____opt_35 = self.deckDraw
	if ____opt_35 ~= nil then
		____opt_35:clear()
	end
	self.padDraw:clear()
	self.padInkDraw:clear()
	self.padGlow:clear()
	self.padArt:beginFrame()
	self.texts:beginFrame()
	local vp = ctx.viewport
	local sc = math.max(0.25, ctx.overlayScale)
	self.overlayRoot.scaleX = sc
	self.overlayRoot.scaleY = sc
	local ovW = vp.fullW / sc
	local ovH = vp.fullH / sc
	local baseAlpha = router.settings.touchOpacity
	if portraitVisible and pDel ~= nil and self.deckDraw ~= nil then
		pDel:drawFrame(
			self.deckDraw,
			self.padInkDraw,
			self.texts,
			ctx,
			self.lastPlay,
			ovW,
			ovH
		)
	end
	if not ctx.overlayActive then
		self.padArt:endFrame()
		self.texts:endFrame()
		return
	end
	if portraitVisible and ctx.cutsceneBlocking and ctx.inTowerEnd and not ctx.modal and self.lastPlay ~= nil and self.lastPlay:towerEndReady() then
		local rx = ovW * 0.5
		local ry = math.max(vp.safe.bottom / sc + 54, vp.deckH / sc * 0.5)
		drawSilkVeil(
			self.padDraw,
			self.padArt,
			"touch_restart_veil",
			rx,
			ry,
			230,
			36,
			PALETTE.inkWash,
			0.78 * baseAlpha,
			1
		)
		drawHairline(
			self.padInkDraw,
			self.padArt,
			"touch_restart_line",
			rx,
			ry + 16,
			180,
			PALETTE.amber,
			0.52 * baseAlpha,
			true,
			2
		)
		self.texts:put(
			"xs",
			"轻触屏幕再次启程",
			rx,
			ry,
			toColor(PALETTE.amberCore),
			0.5,
			0.5,
			"Center",
			1.6,
			0.94,
			0.08
		)
	end
	if ctx.gameplayActive and not ctx.modal and not ctx.cutsceneBlocking and ctx.stickZoneMaxX > 0 then
		self:drawStick(router, ctx, baseAlpha)
	end
	self:drawPortraitStoryTalentCards(baseAlpha)
	self:drawPortraitReloadPad(baseAlpha)
	self:drawPortraitCraftCards(baseAlpha)
	self:drawPortraitModalPills(baseAlpha)
	self:drawTacticalPill(baseAlpha)
	self:drawButtons(router, ctx, baseAlpha)
	local bottleDrag = router:getBottleDragVisual()
	local fireDrag = router:getFireStickVisual()
	local showCancel = bottleDrag.active or fireDrag.dragging or fireDrag.stageAiming
	if showCancel then
		local cx = bottleDrag.active and bottleDrag.cancelX or fireDrag.cancelX
		local cy = bottleDrag.active and bottleDrag.cancelY or fireDrag.cancelY
		local cr = bottleDrag.active and bottleDrag.cancelR or fireDrag.cancelR
		local ____bottleDrag_active_37
		if bottleDrag.active then
			____bottleDrag_active_37 = bottleDrag.cancelHover
		else
			____bottleDrag_active_37 = fireDrag.cancelHover
		end
		local hot = ____bottleDrag_active_37
		fillCirclePoly(
			self.padDraw,
			cx,
			cy,
			cr,
			toColor(hot and PALETTE.crimsonDeep or PALETTE.inkWash, hot and 225 or 175),
			0,
			nil,
			22
		)
		drawRingArc(
			self.padInkDraw,
			cx,
			cy,
			cr,
			0,
			TWO_PI,
			hot and 2.2 or 1.3,
			toColor(hot and PALETTE.crimsonCore or PALETTE.rouge, hot and 245 or 185),
			22
		)
		self.texts:put(
			"xs",
			hot and "松手取消" or "拖此取消",
			cx,
			cy,
			toColor(hot and PALETTE.crimsonCore or PALETTE.textBright),
			0.5,
			0.5,
			"Center",
			0.8,
			0.96,
			0.08
		)
	end
	self.padArt:endFrame()
	self.texts:endFrame()
end
function TouchControls.prototype.drawStick(self, router, ctx, baseAlpha)
	local stick = router:getStickVisual()
	local stickAlpha = stick.active and math.min(1, baseAlpha + 0.16) or (ctx.viewport.isPortrait and math.min(0.95, baseAlpha * 0.92) or baseAlpha * 0.72)
	local ringCol = stick.active and PALETTE.textBright or PALETTE.silkDim
	fillCirclePoly(
		self.padDraw,
		stick.originX,
		stick.originY,
		stick.radius,
		toColor(PALETTE.inkWash, (stick.active and 118 or 78) * stickAlpha),
		0,
		nil,
		28
	)
	drawRingArc(
		self.padInkDraw,
		stick.originX,
		stick.originY,
		stick.radius,
		0,
		TWO_PI,
		stick.active and 1.5 or 1,
		toColor(ringCol, 168 * stickAlpha),
		28
	)
	if stick.allowDepth then
		local dOff = stick.radius - 10
		self.padInkDraw:drawDot(
			Vec2(stick.originX, stick.originY + dOff),
			2.1,
			toColor(PALETTE.cyan, 155 * stickAlpha)
		)
		self.padInkDraw:drawDot(
			Vec2(stick.originX, stick.originY - dOff),
			2.1,
			toColor(PALETTE.cyan, 155 * stickAlpha)
		)
		self.padInkDraw:drawDot(
			Vec2(stick.originX - dOff, stick.originY),
			2.1,
			toColor(PALETTE.silkLine, 145 * stickAlpha)
		)
		self.padInkDraw:drawDot(
			Vec2(stick.originX + dOff, stick.originY),
			2.1,
			toColor(PALETTE.silkLine, 145 * stickAlpha)
		)
	end
	if ctx.childMode then
		drawRingArc(
			self.padInkDraw,
			stick.originX,
			stick.originY,
			stick.radius * 0.64,
			0,
			TWO_PI,
			0.95,
			toColor(stick.slowZone and PALETTE.emerald or PALETTE.silkDim, (stick.slowZone and 220 or 105) * stickAlpha),
			20
		)
	end
	local knobR = math.max(16, stick.radius * 0.36)
	local knobAccent = stick.slowZone and PALETTE.emerald or (ctx.childMode and PALETTE.amber or PALETTE.cyan)
	if stick.active then
		fillRadialGlow(
			self.padGlow,
			stick.knobX,
			stick.knobY,
			knobR * 1.45,
			knobR * 1.45,
			toColor(knobAccent, 48 * stickAlpha),
			Color(0, 0, 0, 0),
			12
		)
	end
	fillCirclePoly(
		self.padDraw,
		stick.knobX,
		stick.knobY,
		knobR,
		toColor(PALETTE.panelBgDeep, (stick.active and 215 or 155) * stickAlpha),
		1.3,
		toColor(stick.active and knobAccent or PALETTE.silkLine, 210 * stickAlpha),
		22
	)
	drawBlossomDot(
		self.padInkDraw,
		self.padArt,
		"touch_stick_dot",
		stick.knobX,
		stick.knobY,
		stick.active and 11 or 7,
		knobAccent,
		0.85 * stickAlpha,
		4
	)
	if stick.slowZone then
		self.texts:put(
			"xs",
			"轻步",
			stick.originX,
			stick.originY + stick.radius + 14,
			toColor(PALETTE.emerald),
			0.5,
			0.5,
			"Center",
			1,
			0.9,
			0.08
		)
	end
end
function TouchControls.prototype.drawButtons(self, router, ctx, baseAlpha)
	local bottleDrag = router:getBottleDragVisual()
	local fireStick = router:getFireStickVisual()
	local fontKind = ctx.viewport.isPortrait and "xs" or "sm"
	local i = 0
	do
		i = 0
		while i < #ctx.buttons do
			do
				local b = ctx.buttons[i + 1]
				local bAlpha = baseAlpha * (b.dimmed and 0.42 or ((b.active or b.highlighted) and 1 or 0.84))
				if bottleDrag.active and b.id ~= "bottle" and b.shape ~= "pill" then
					bAlpha = bAlpha * 0.25
				end
				local col = accentPalette(b.accent)
				local core = accentCore(b.accent)
				local breathe = b.highlighted and 0.86 + 0.14 * math.sin(self.time * 4.2) or 1
				if b.shape == "pill" and b.rect ~= nil then
					local r = b.rect
					local fillCol = b.active and toColor(col, 110 * bAlpha) or toColor(PALETTE.inkWash, 175 * bAlpha)
					self.padDraw:drawRoundedRect(
						r,
						6,
						fillCol,
						b.active and 1.4 or 1,
						toColor((b.active or b.highlighted) and col or PALETTE.silkLine, 200 * bAlpha)
					)
					if b.id == "pause" and not ctx.viewport.isPortrait then
						local icX = r.x + 22
						local icY = r.y + r.height * 0.5
						drawRingArc(
							self.padInkDraw,
							icX,
							icY,
							9,
							0,
							TWO_PI,
							1,
							toColor(PALETTE.silkLine, 175 * bAlpha),
							16
						)
						self.padInkDraw:drawSegment(
							Vec2(icX - 2.6, icY - 3.6),
							Vec2(icX - 2.6, icY + 3.6),
							1.5,
							toColor(PALETTE.textBright, 225 * bAlpha)
						)
						self.padInkDraw:drawSegment(
							Vec2(icX + 2.6, icY - 3.6),
							Vec2(icX + 2.6, icY + 3.6),
							1.5,
							toColor(PALETTE.textBright, 225 * bAlpha)
						)
						self.texts:put(
							"xs",
							b.label,
							r.x + r.width * 0.5 + 10,
							icY,
							toColor(PALETTE.textBright),
							0.5,
							0.5,
							"Center",
							1,
							0.94 * bAlpha,
							0.08
						)
					else
						if b.toggle and b.active then
							drawDiamond(
								self.padInkDraw,
								r.x + 11,
								r.y + r.height * 0.5,
								3.8,
								3.8,
								toColor(col, 235)
							)
						end
						self.texts:put(
							"xs",
							b.label,
							r.x + r.width * 0.5 + (b.toggle and b.active and 4 or 0),
							r.y + r.height * 0.5,
							toColor(b.active and core or PALETTE.textBright),
							0.5,
							0.5,
							"Center",
							0.6,
							math.min(1, bAlpha + 0.08),
							0.08
						)
					end
					goto __continue129
				end
				if b.active or b.highlighted then
					fillRadialGlow(
						self.padGlow,
						b.x,
						b.y,
						b.r * 1.38,
						b.r * 1.38,
						toColor(col, (b.active and 64 or 36) * bAlpha * breathe),
						Color(col.r, col.g, col.b, 0),
						12
					)
				end
				fillCirclePoly(
					self.padDraw,
					b.x,
					b.y,
					b.r,
					toColor(b.active and PALETTE.inkWarm or PALETTE.inkWash, (b.active and 195 or 142) * bAlpha),
					0,
					nil,
					24
				)
				drawRingArc(
					self.padInkDraw,
					b.x,
					b.y,
					b.r,
					0,
					TWO_PI,
					b.active and 2 or (b.highlighted and 1.5 or 1.05),
					toColor((b.active or b.highlighted) and col or PALETTE.silkDim, (b.active and 235 or 185) * bAlpha),
					24
				)
				drawRingArc(
					self.padInkDraw,
					b.x,
					b.y,
					b.r - 4.2,
					0,
					TWO_PI,
					0.7,
					toColor(PALETTE.silkLine, (b.active and 110 or 52) * bAlpha),
					20
				)
				if b.progress > 0.02 then
					drawRingArc(
						self.padInkDraw,
						b.x,
						b.y,
						b.r + 4,
						HALF_PI,
						-TWO_PI * math.min(1, b.progress),
						2.6,
						toColor(PALETTE.amberCore, 240),
						28
					)
				end
				local hasSub = b.subLabel ~= nil and b.subLabel ~= ""
				self.texts:put(
					fontKind,
					b.label,
					b.x,
					hasSub and b.y + 6 or b.y,
					toColor(b.active and core or (b.dimmed and PALETTE.textDim or PALETTE.textBright)),
					0.5,
					0.5,
					"Center",
					0.6,
					bAlpha,
					0.08
				)
				if hasSub and b.subLabel ~= nil then
					self.texts:put(
						"xs",
						b.subLabel,
						b.x,
						b.y - (ctx.viewport.isPortrait and 11 or 14),
						toColor(b.active and core or PALETTE.textDim),
						0.5,
						0.5,
						"Center",
						0.4,
						bAlpha * 0.85,
						0.06
					)
				end
				if b.id == "fire" and fireStick.active and fireStick.dragging then
					self.padInkDraw:drawSegment(
						Vec2(fireStick.originX, fireStick.originY),
						Vec2(fireStick.knobX, fireStick.knobY),
						1.4,
						toColor(PALETTE.rouge, 190)
					)
					fillCirclePoly(
						self.padDraw,
						fireStick.knobX,
						fireStick.knobY,
						12,
						toColor(PALETTE.rouge, 210),
						1.2,
						toColor(PALETTE.crimsonCore, 240),
						16
					)
				end
			end
			::__continue129::
			i = i + 1
		end
	end
end
function TouchControls.prototype.drawPortraitStoryTalentCards(self, alpha)
	local i = 0
	do
		i = 0
		while i < #self.portraitTalentCards do
			local card = self.portraitTalentCards[i + 1]
			local meta = resolveTalentVisual(card.id)
			local catalog = TALENT_CATALOG[card.id]
			local r = card.rect
			local cx = r.x + r.width * 0.5
			local cy = r.y + r.height * 0.5
			self.padDraw:drawRoundedRect(
				r,
				6,
				toColor(
					PALETTE.panelBgDeep,
					math.floor(236 * alpha + 0.5)
				),
				1.3,
				toColor(
					meta.accent,
					math.floor(220 * alpha + 0.5)
				)
			)
			if card.tall then
				local topY = r.y + r.height - 20
				drawTalentGlyph(
					self.padInkDraw,
					r.x + 17,
					topY,
					8.5,
					card.id,
					meta.accent,
					math.min(1, alpha + 0.1),
					meta.accentCore
				)
				self.texts:put(
					"xs",
					(meta.title .. "·") .. meta.category,
					r.x + 30,
					topY,
					toColor(PALETTE.textBright),
					0,
					0.5,
					"Left",
					0.4,
					math.min(1, alpha + 0.14),
					0.06
				)
				local desc = catalog and catalog.shortDesc or (talentNames[card.id] or "行军备策")
				self.texts:put(
					"xs",
					desc,
					cx,
					cy + 2,
					toColor(meta.accentCore),
					0.5,
					0.5,
					"Center",
					0.2,
					math.min(1, alpha + 0.1),
					0.05
				)
				self.texts:put(
					"xs",
					"轻触落印",
					cx,
					r.y + 16,
					toColor(PALETTE.amberCore),
					0.5,
					0.5,
					"Center",
					0.6,
					math.min(1, alpha + 0.12),
					0.06
				)
			else
				drawTalentGlyph(
					self.padInkDraw,
					r.x + 17,
					cy,
					8.5,
					card.id,
					meta.accent,
					math.min(1, alpha + 0.1),
					meta.accentCore
				)
				self.texts:put(
					"xs",
					meta.title .. " · 落印",
					r.x + 31,
					cy,
					toColor(meta.accentCore),
					0,
					0.5,
					"Left",
					0.4,
					math.min(1, alpha + 0.12),
					0.08
				)
			end
			i = i + 1
		end
	end
end
function TouchControls.prototype.drawPortraitReloadPad(self, alpha)
	local pad = self.portraitReloadPadVis
	if pad == nil then
		return
	end
	self.padDraw:drawRoundedRect(
		pad.rect,
		10,
		toColor(
			PALETTE.inkWash,
			math.floor(218 * alpha + 0.5)
		),
		1.2,
		toColor(
			PALETTE.amberDim,
			math.floor(190 * alpha + 0.5)
		)
	)
	local function nodePos(idx)
		local col = idx % 3
		local row = math.floor(idx / 3)
		return {x = pad.cx + (col - 1) * pad.step, y = pad.cy + (row - 1) * pad.step}
	end
	local i = 0
	do
		i = 0
		while i < 3 do
			local hA = nodePos(i * 3)
			local hB = nodePos(i * 3 + 2)
			self.padInkDraw:drawSegment(
				Vec2(hA.x, hA.y),
				Vec2(hB.x, hB.y),
				0.9,
				toColor(PALETTE.silkDim, 110 * alpha)
			)
			local vA = nodePos(i)
			local vB = nodePos(6 + i)
			self.padInkDraw:drawSegment(
				Vec2(vA.x, vA.y),
				Vec2(vB.x, vB.y),
				0.9,
				toColor(PALETTE.silkDim, 110 * alpha)
			)
			i = i + 1
		end
	end
	do
		i = 0
		while i < #pad.path - 1 do
			local a = nodePos(pad.path[i + 1])
			local b = nodePos(pad.path[i + 1 + 1])
			self.padInkDraw:drawSegment(
				Vec2(a.x, a.y),
				Vec2(b.x, b.y),
				3.4,
				toColor(PALETTE.amberCore, 235 * alpha)
			)
			i = i + 1
		end
	end
	do
		i = 0
		while i < 9 do
			local pt = nodePos(i)
			local inPath = __TS__ArrayIndexOf(pad.path, i) >= 0
			local isStart = i == 0
			local isTarget = i == 8
			local isBell = i == 4
			local isLamp = i == 2
			local r = (isStart or isTarget or isBell or isLamp) and 16 or 11
			local col = isBell and PALETTE.rouge or (isLamp and PALETTE.amberCore or (isTarget and PALETTE.cyanCore or PALETTE.textBright))
			fillCirclePoly(
				self.padDraw,
				pt.x,
				pt.y,
				r,
				toColor(inPath and col or PALETTE.panelBgDeep, (inPath and 215 or 180) * alpha),
				1.4,
				toColor(col, (inPath and 245 or 170) * alpha),
				16
			)
			local tag = isStart and "起" or (isTarget and "终" or (isBell and "铃" or (isLamp and "灯" or "")))
			if tag ~= "" then
				self.texts:put(
					"xs",
					tag,
					pt.x,
					pt.y,
					toColor(inPath and PALETTE.inkVoid or col),
					0.5,
					0.5,
					"Center",
					0.4,
					0.96,
					0.06
				)
			end
			i = i + 1
		end
	end
end
function TouchControls.prototype.drawPortraitCraftCards(self, alpha)
	local i = 0
	do
		i = 0
		while i < #self.portraitCraftCards do
			local c = self.portraitCraftCards[i + 1]
			local r = c.rect
			local cx = r.x + r.width * 0.5
			local accent = c.selected and PALETTE.amberCore or (c.canCraft and PALETTE.cyan or PALETTE.silkDim)
			self.padDraw:drawRoundedRect(
				r,
				6,
				toColor(
					c.selected and PALETTE.inkWarm or PALETTE.panelBgDeep,
					math.floor((c.selected and 242 or 216) * alpha + 0.5)
				),
				c.selected and 1.8 or 1,
				toColor(
					accent,
					math.floor((c.selected and 240 or 165) * alpha + 0.5)
				)
			)
			self.texts:put(
				"xs",
				c.title,
				cx,
				r.y + r.height - 18,
				toColor(PALETTE.textBright),
				0.5,
				0.5,
				"Center",
				0.8,
				0.96,
				0.06
			)
			self.texts:put(
				"xs",
				c.sub,
				cx,
				r.y + r.height * 0.5,
				toColor(PALETTE.amberCore),
				0.5,
				0.5,
				"Center",
				0.4,
				0.9,
				0.05
			)
			local foot = c.equipped and "已佩" or (c.crafted and "已制" or c.cost)
			self.texts:put(
				"xs",
				foot,
				cx,
				r.y + 18,
				toColor((c.canCraft or c.crafted) and PALETTE.emerald or PALETTE.rouge),
				0.5,
				0.5,
				"Center",
				0.4,
				0.92,
				0.05
			)
			i = i + 1
		end
	end
end
function TouchControls.prototype.drawPortraitModalPills(self, alpha)
	local i = 0
	do
		i = 0
		while i < #self.portraitModalPills do
			local pill = self.portraitModalPills[i + 1]
			local col = accentPalette(pill.accent)
			local core = accentCore(pill.accent)
			self.padDraw:drawRoundedRect(
				pill.rect,
				6,
				toColor(
					pill.highlighted and col or PALETTE.inkWash,
					math.floor((pill.highlighted and 168 or 206) * alpha + 0.5)
				),
				pill.highlighted and 1.4 or 1,
				toColor(
					pill.highlighted and core or PALETTE.silkLine,
					math.floor(220 * alpha + 0.5)
				)
			)
			self.texts:put(
				"xs",
				pill.label,
				pill.rect.x + pill.rect.width * 0.5,
				pill.rect.y + pill.rect.height * 0.5,
				toColor(pill.highlighted and PALETTE.textBright or PALETTE.textMid),
				0.5,
				0.5,
				"Center",
				0.8,
				0.96,
				0.06
			)
			i = i + 1
		end
	end
end
function TouchControls.prototype.drawTacticalPill(self, alpha)
	local pill = self.tacticalPill
	if pill == nil then
		return
	end
	local col = accentPalette(pill.accent)
	local core = accentCore(pill.accent)
	self.padDraw:drawRoundedRect(
		pill.rect,
		7,
		toColor(
			col,
			math.floor(145 * alpha + 0.5)
		),
		1.3,
		toColor(
			core,
			math.floor(230 * alpha + 0.5)
		)
	)
	self.texts:put(
		"xs",
		pill.label,
		pill.rect.x + pill.rect.width * 0.5,
		pill.rect.y + pill.rect.height * 0.5,
		toColor(PALETTE.textBright),
		0.5,
		0.5,
		"Center",
		0.8,
		math.min(1, alpha + 0.14),
		0.06
	)
end
return ____exports
