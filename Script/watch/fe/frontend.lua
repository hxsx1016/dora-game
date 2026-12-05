-- [ts]: frontend.ts
local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__New = ____lualib.__TS__New
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength
local __TS__ArraySome = ____lualib.__TS__ArraySome
local ____exports = {}
local ____Dora = require("Dora")
local BlendFunc = ____Dora.BlendFunc
local Color = ____Dora.Color
local DrawNode = ____Dora.DrawNode
local Node = ____Dora.Node
local Rect = ____Dora.Rect
local Vec2 = ____Dora.Vec2
local ____controls_config = require("Script.watch.controls_config")
local inputModeLabelOf = ____controls_config.inputModeLabelOf
local saveControlSettings = ____controls_config.saveControlSettings
local ____platform = require("Script.watch.platform")
local computeStageViewport = ____platform.computeStageViewport
local ____adapter = require("Script.watch.fe.adapter")
local PlayAdapter = ____adapter.PlayAdapter
local ____assets = require("Script.watch.fe.assets")
local AssetSlotHost = ____assets.AssetSlotHost
local ____audio = require("Script.watch.fe.audio")
local AudioDirector = ____audio.AudioDirector
local ____bgm = require("Script.watch.fe.bgm")
local SoundscapeDirector = ____bgm.SoundscapeDirector
local ____camera = require("Script.watch.fe.camera")
local CameraDirector = ____camera.CameraDirector
local ____contract = require("Script.watch.fe.contract")
local DualRouteContract = ____contract.DualRouteContract
local ____occlusion = require("Script.watch.fe.occlusion")
local DepthOcclusion = ____occlusion.DepthOcclusion
local ____stage = require("Script.watch.fe.renderer.stage")
local StageRenderer = ____stage.StageRenderer
local ____world_facade = require("Script.watch.fe.renderer.world_facade")
local WorldFacadeRenderer = ____world_facade.WorldFacadeRenderer
local ____props = require("Script.watch.fe.renderer.props")
local PropsRenderer = ____props.PropsRenderer
local ____actors = require("Script.watch.fe.renderer.actors")
local ActorsRenderer = ____actors.ActorsRenderer
local ____diorama_grid = require("Script.watch.fe.renderer.diorama_grid")
local DioramaLayerHost = ____diorama_grid.DioramaLayerHost
local ____scene_fx = require("Script.watch.fe.renderer.scene_fx")
local SceneFxSystem = ____scene_fx.SceneFxSystem
local ____atmosphere_grade = require("Script.watch.fe.renderer.atmosphere_grade")
local AtmosphereGradeSystem = ____atmosphere_grade.AtmosphereGradeSystem
local ____vfx = require("Script.watch.fe.renderer.vfx")
local VfxSystem = ____vfx.VfxSystem
local ____escort_world = require("Script.watch.fe.scenes.escort_world")
local EscortWorldRenderer = ____escort_world.EscortWorldRenderer
local ____second_half_assets = require("Script.watch.fe.scenes.second_half_assets")
local ensureSecondHalfAssetsRegistered = ____second_half_assets.ensureSecondHalfAssetsRegistered
local ____dark_pixel_assets = require("Script.watch.fe.scenes.dark_pixel_assets")
local ensureDarkPixelAssetsRegistered = ____dark_pixel_assets.ensureDarkPixelAssetsRegistered
local ____textpool = require("Script.watch.fe.ui.textpool")
local TextPool = ____textpool.TextPool
local ____hud = require("Script.watch.fe.ui.hud")
local HudRenderer = ____hud.HudRenderer
local ____narrative = require("Script.watch.fe.ui.narrative")
local NarrativeRenderer = ____narrative.NarrativeRenderer
local ____objective_guide = require("Script.watch.fe.objective_guide")
local resolveObjectiveGuide = ____objective_guide.resolveObjectiveGuide
local ____waypoint_overlay = require("Script.watch.fe.ui.waypoint_overlay")
local WaypointOverlay = ____waypoint_overlay.WaypointOverlay
local ____tutorial_book = require("Script.watch.fe.ui.tutorial_book")
local JitTipCardRenderer = ____tutorial_book.JitTipCardRenderer
local computeJitTipCloseRect = ____tutorial_book.computeJitTipCloseRect
local ____menus = require("Script.watch.fe.ui.menus")
local MenuRenderer = ____menus.MenuRenderer
local ____theme = require("Script.watch.fe.theme")
local PALETTE = ____theme.PALETTE
local drawFiligreeCorners = ____theme.drawFiligreeCorners
local drawHairline = ____theme.drawHairline
local drawSilkVeil = ____theme.drawSilkVeil
local fillRadialGlow = ____theme.fillRadialGlow
local themeOf = ____theme.themeOf
local toColor = ____theme.toColor
local visualTextWidth = ____theme.visualTextWidth
local ____ming_audit = require("Script.watch.fe.renderer.ming_audit")
local MingArtAuditPlugin = ____ming_audit.MingArtAuditPlugin
local ____gate_transition = require("Script.watch.fe.scenes.gate_transition")
local GateTransitionPlugin = ____gate_transition.GateTransitionPlugin
local ____xiaoman3d = require("Script.watch.fe.scenes.xiaoman3d")
local Xiaoman3DScene = ____xiaoman3d.Xiaoman3DScene
local ____lowpoly_world = require("Script.watch.fe.scenes.lowpoly_world")
local LowpolyWorldPlugin = ____lowpoly_world.LowpolyWorldPlugin
local ____afterimage_artifact = require("Script.watch.fe.renderer.afterimage_artifact")
local AfterimageArtifactPlugin = ____afterimage_artifact.AfterimageArtifactPlugin
local ____carry_pose = require("Script.watch.fe.renderer.carry_pose")
local CarryPosePlugin = ____carry_pose.CarryPosePlugin
local ____prologue_intro = require("Script.watch.fe.cutscenes.prologue_intro")
local PrologueIntroPlugin = ____prologue_intro.PrologueIntroPlugin
local ____cuff_shots = require("Script.watch.fe.cutscenes.cuff_shots")
local CuffShotsPlugin = ____cuff_shots.CuffShotsPlugin
local ____tower_endings = require("Script.watch.fe.cutscenes.tower_endings")
local TowerEndingsPlugin = ____tower_endings.TowerEndingsPlugin
local ____well_museum = require("Script.watch.fe.scenes.well_museum")
local WellMuseumPlugin = ____well_museum.WellMuseumPlugin
local ____reload_wheel = require("Script.watch.fe.ui.reload_wheel")
local ReloadWheelPlugin = ____reload_wheel.ReloadWheelPlugin
local ____craft_bench = require("Script.watch.fe.ui.craft_bench")
local CraftBenchPlugin = ____craft_bench.CraftBenchPlugin
local ____roguelike_ui = require("Script.watch.fe.ui.roguelike_ui")
local computeEscortDeathButtons = ____roguelike_ui.computeEscortDeathButtons
local RoguelikeUiPlugin = ____roguelike_ui.RoguelikeUiPlugin
____exports.WatchFrontend = __TS__Class()
local WatchFrontend = ____exports.WatchFrontend
WatchFrontend.name = "WatchFrontend"
function WatchFrontend.prototype.____constructor(self, parent)
	self.occlusion = __TS__New(DepthOcclusion)
	self.worldFacade = __TS__New(WorldFacadeRenderer)
	self.cam = __TS__New(CameraDirector)
	self.adapter = __TS__New(PlayAdapter)
	self.contract = __TS__New(
		DualRouteContract,
		function(p) return self:canPickStoryTalent(p) end
	)
	self.audio = __TS__New(AudioDirector)
	self.soundscape = __TS__New(SoundscapeDirector)
	self.stage = __TS__New(StageRenderer)
	self.escortWorld = __TS__New(EscortWorldRenderer)
	self.props = __TS__New(PropsRenderer)
	self.actors = __TS__New(ActorsRenderer)
	self.sceneFx = __TS__New(SceneFxSystem)
	self.atmosphereGrade = __TS__New(AtmosphereGradeSystem)
	self.vfx = __TS__New(VfxSystem)
	self.hud = __TS__New(HudRenderer)
	self.narrative = __TS__New(NarrativeRenderer)
	self.waypoints = __TS__New(WaypointOverlay)
	self.jitTip = __TS__New(JitTipCardRenderer)
	self.menus = __TS__New(MenuRenderer)
	self.plugins = {}
	self.screen = "title"
	self.time = 0
	self.stageVp = computeStageViewport(1280, 720)
	self.toastText = ""
	self.toastTimer = 0
	self.tutorialDoneSel = 0
	self.outsideMemory3dTimer = -1
	self.outsideMemory3dDone = false
	self.layerRoot = Node()
	self.layerRoot.order = 5
	self.layerRoot:addTo(parent)
	self.stageMatte = DrawNode()
	self.stageMatte.order = 50
	self.stageMatte:addTo(parent)
	ensureSecondHalfAssetsRegistered()
	ensureDarkPixelAssetsRegistered()
	self.xiaoman3d = __TS__New(Xiaoman3DScene, self.layerRoot)
	self.layerRoot:onCleanup(function()
		self.atmosphereGrade:clearPostEffect()
	end)
	self.audio:attachHost(self.layerRoot)
	self.audio:prewarmUiAudio()
	self.menus.onUiSound = function(____, kind)
		self:playMenuUiSound(kind)
	end
	self.menus.onAudioSettingsChanged = function(____, inp)
		self.audio:applyUserVolumes(inp.settings)
	end
	self.menus.onAssistSettingsChanged = function(____, inp)
		self.contract:setAssistHintsEnabled(inp.settings.assistHints)
	end
	self.menus.onControlSettingsChanged = function(____, inp, rowId)
		if rowId == "modeLock" then
			if inp:isModeLocked() then
				self:showToast(
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换",
					2.2
				)
			else
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2)
			end
		elseif rowId == "modeSelect" then
			self:showToast(
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁",
				2.4
			)
		end
	end
	local additive = BlendFunc("SrcAlpha", "One")
	self.bgDraw = DrawNode()
	self.bgDraw.order = 10
	self.bgDraw:addTo(self.layerRoot)
	self.escortTowerDraw = DrawNode()
	self.escortTowerDraw.order = 13
	self.escortTowerDraw:addTo(self.layerRoot)
	self.bgGlow = DrawNode()
	self.bgGlow.order = 15
	self.bgGlow.blendFunc = additive
	self.bgGlow:addTo(self.layerRoot)
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12)
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14)
	self.groundDraw = DrawNode()
	self.groundDraw.order = 20
	self.groundDraw:addTo(self.layerRoot)
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22)
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28)
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32)
	self.worldOverlayDraw = DrawNode()
	self.worldOverlayDraw.order = 33
	self.worldOverlayDraw:addTo(self.layerRoot)
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34)
	self.fgDraw = DrawNode()
	self.fgDraw.order = 30
	self.fgDraw:addTo(self.layerRoot)
	self.fgGlow = DrawNode()
	self.fgGlow.order = 35
	self.fgGlow.blendFunc = additive
	self.fgGlow:addTo(self.layerRoot)
	self.uiLayer = Node()
	self.uiLayer.order = 40
	self.uiLayer:addTo(self.layerRoot)
	self.uiDraw = DrawNode()
	self.uiDraw.order = 0
	self.uiDraw:addTo(self.uiLayer)
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2)
	self.uiInkDraw = DrawNode()
	self.uiInkDraw.order = 4
	self.uiInkDraw:addTo(self.uiLayer)
	self.uiGlow = DrawNode()
	self.uiGlow.order = 6
	self.uiGlow.blendFunc = additive
	self.uiGlow:addTo(self.uiLayer)
	self.uiMask = DrawNode()
	self.uiMask.order = 8
	self.uiMask:addTo(self.uiLayer)
	self.texts = __TS__New(TextPool, self.uiLayer, 10)
	self.roguelikeUi = __TS__New(
		RoguelikeUiPlugin,
		self.contract,
		function() return self.hud.talentSelected end,
		function(idx)
			self.hud.talentSelected = idx
		end
	)
	self.hud.roguelikeUiHandled = true
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects(
		w,
		h,
		count,
		touchMode,
		safeTop
	) end
	self:registerPlugin(__TS__New(MingArtAuditPlugin))
	self:registerPlugin(__TS__New(GateTransitionPlugin))
	self:registerPlugin(__TS__New(LowpolyWorldPlugin))
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin))
	self:registerPlugin(__TS__New(CarryPosePlugin))
	self:registerPlugin(__TS__New(PrologueIntroPlugin))
	self:registerPlugin(__TS__New(CuffShotsPlugin))
	self:registerPlugin(__TS__New(TowerEndingsPlugin))
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract))
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract))
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract))
end
function WatchFrontend.prototype.registerPlugin(self, plugin)
	local i = 0
	do
		i = 0
		while i < #self.plugins do
			if self.plugins[i + 1].id == plugin.id then
				self.plugins[i + 1] = plugin
				self:syncRuntimeHooks()
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then
					plugin:onBindPlay(
						self.boundPlay,
						self.contract:peekSnapshot(self.boundPlay)
					)
				end
				return
			end
			i = i + 1
		end
	end
	local ____self_plugins_0 = self.plugins
	____self_plugins_0[#____self_plugins_0 + 1] = plugin
	self:syncRuntimeHooks()
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then
		plugin:onBindPlay(
			self.boundPlay,
			self.contract:peekSnapshot(self.boundPlay)
		)
	end
end
function WatchFrontend.prototype.unregisterPlugin(self, id)
	local w = 0
	local i = 0
	do
		i = 0
		while i < #self.plugins do
			if self.plugins[i + 1].id ~= id then
				self.plugins[w + 1] = self.plugins[i + 1]
				w = w + 1
			end
			i = i + 1
		end
	end
	__TS__ArraySetLength(self.plugins, w)
	self:syncRuntimeHooks()
end
function WatchFrontend.prototype.getPlugin(self, id)
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then
		return self.roguelikeUi
	end
	local i = 0
	do
		i = 0
		while i < #self.plugins do
			if self.plugins[i + 1].id == id then
				return self.plugins[i + 1]
			end
			i = i + 1
		end
	end
	return nil
end
function WatchFrontend.prototype.getPlugins(self)
	return self.plugins
end
function WatchFrontend.prototype.getReloadWheelLayout(self)
	local pl = self:getPlugin("fe-02-reload-wheel")
	if pl == nil or pl.getState == nil then
		return nil
	end
	local st = pl:getState()
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep}
end
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self)
	local pl = self:getPlugin("fe-02-craft-bench")
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0
end
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx)
	local pl = self:getPlugin("fe-02-craft-bench")
	local ____temp_1
	if pl ~= nil and pl.selectCardFromTouch ~= nil then
		____temp_1 = pl:selectCardFromTouch(p, idx)
	else
		____temp_1 = false
	end
	return ____temp_1
end
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p)
	local pl = self:getPlugin("fe-02-craft-bench")
	local ____temp_2
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then
		____temp_2 = pl:confirmSelectedFromTouch(p)
	else
		____temp_2 = false
	end
	return ____temp_2
end
function WatchFrontend.prototype.syncRuntimeHooks(self)
	local g = _G
	local ____temp_3
	if g.package ~= nil then
		____temp_3 = g.package.loaded
	else
		____temp_3 = nil
	end
	local loaded = ____temp_3
	if loaded == nil then
		return
	end
	local rawFe = loaded["watch.fe"]
	if rawFe ~= nil and type(rawFe) == "table" then
		local watchFe = rawFe
		if watchFe.contract ~= self.contract then
			watchFe.contract = self.contract
			watchFe.audio = self.audio
			watchFe.soundscape = self.soundscape
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end
			watchFe.getPlugin = function(id) return self:getPlugin(id) end
		end
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit")
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition")
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly")
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact")
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose")
		watchFe.prologue = self:getPlugin("fe03-prologue-intro")
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots")
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings")
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum")
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel")
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench")
		watchFe.roguelikeUi = self.roguelikeUi
	end
end
function WatchFrontend.prototype.resizeInterface(self, w, h)
	local scale = math.max(
		0.25,
		math.min(w / 1280, h / 720)
	)
	self.uiLayer.scaleX = scale
	self.uiLayer.scaleY = scale
	return scale
end
function WatchFrontend.prototype.setVisible(self, v)
	self.layerRoot.visible = v
	self.stageMatte.visible = v
	if not v then
		self.xiaoman3d:hide()
		self.cam.projection = nil
		self.texts:hideAll()
	end
end
function WatchFrontend.prototype.bindPlay(self, p, w, h)
	self:syncRuntimeHooks()
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or ""
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official"
	self.boundPlay = p
	p.useEscortDeathSummary = true
	p:openTalentDraft()
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end
	self.xiaoman3d:hide()
	self.cam.projection = nil
	self.cam:snap(p, w, h)
	self.adapter:reset(p)
	self.contract:resetForRoom(p)
	self.audio:stopRoomTransient()
	self.soundscape:resetForRoom(p)
	self.actors:reset(p)
	self.sceneFx:reset(p.room.key)
	self.atmosphereGrade:reset()
	self.outsideMemory3dTimer = -1
	self.outsideMemory3dDone = false
	self.occlusion:reset()
	self.vfx:reset()
	self.hud:reset(p)
	self.waypoints:reset()
	self.jitTip:dismiss()
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver)
	local initView = self.contract:peekSnapshot(p)
	if #self.plugins > 0 then
		local i = 0
		do
			i = 0
			while i < #self.plugins do
				local pl = self.plugins[i + 1]
				if pl.onBindPlay ~= nil then
					pl:onBindPlay(p, initView)
				end
				i = i + 1
			end
		end
	end
	self.roguelikeUi:onBindPlay(p, initView)
end
function WatchFrontend.prototype.clearAll(self)
	self.bgDraw:clear()
	self.escortTowerDraw:clear()
	self.bgGlow:clear()
	self.groundDraw:clear()
	self.fgDraw:clear()
	self.worldOverlayDraw:clear()
	self.fgGlow:clear()
	self.uiDraw:clear()
	self.uiInkDraw:clear()
	self.uiGlow:clear()
	self.uiMask:clear()
	self.backdropArt:beginFrame()
	self.groundArt:beginFrame()
	self.dioramaBg:beginFrame()
	self.dioramaWorld:beginFrame()
	self.dioramaFg:beginFrame()
	self.worldArt:beginFrame()
	self.uiArt:beginFrame()
	self.texts:beginFrame()
end
function WatchFrontend.prototype.finishFrame(self)
	self.backdropArt:endFrame()
	self.groundArt:endFrame()
	self.dioramaBg:endFrame()
	self.dioramaWorld:endFrame()
	self.dioramaFg:endFrame()
	self.worldArt:endFrame()
	self.uiArt:endFrame()
	self.texts:endFrame()
end
function WatchFrontend.prototype.setStagePlacement(self, vp)
	self.stageVp = vp
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY)
	self:drawStageMatte(vp)
end
function WatchFrontend.prototype.drawStageMatte(self, vp)
	self.stageMatte:clear()
	local sx = vp.stageX
	local sy = vp.stageY
	local sw = vp.stageW
	local sh = vp.stageH
	local rightX = sx + sw
	local topY = sy + sh
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then
		return
	end
	local ink = toColor(PALETTE.inkVoid, 255)
	local line = toColor(PALETTE.silkDim, 92)
	if sx > 0 then
		self.stageMatte:drawRect(
			Rect(0, 0, sx, vp.fullH),
			ink
		)
	end
	if rightX < vp.fullW then
		self.stageMatte:drawRect(
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH),
			ink
		)
	end
	if sy > 0 then
		self.stageMatte:drawRect(
			Rect(sx, 0, sw, sy),
			ink
		)
	end
	if topY < vp.fullH then
		self.stageMatte:drawRect(
			Rect(sx, topY, sw, vp.fullH - topY),
			ink
		)
	end
	if not vp.isPortrait then
		if sx > 0 or rightX < vp.fullW then
			self.stageMatte:drawSegment(
				Vec2(sx, sy),
				Vec2(sx, topY),
				1,
				line
			)
			self.stageMatte:drawSegment(
				Vec2(rightX, sy),
				Vec2(rightX, topY),
				1,
				line
			)
		end
		if sy > 0 or topY < vp.fullH then
			self.stageMatte:drawSegment(
				Vec2(sx, sy),
				Vec2(rightX, sy),
				1,
				line
			)
			self.stageMatte:drawSegment(
				Vec2(sx, topY),
				Vec2(rightX, topY),
				1,
				line
			)
		end
	end
end
function WatchFrontend.prototype.showToast(self, text, duration)
	if duration == nil then
		duration = 1.8
	end
	self.toastText = text
	self.toastTimer = duration
end
function WatchFrontend.prototype.getToastText(self)
	return self.toastTimer > 0 and self.toastText or ""
end
function WatchFrontend.prototype.drawToast(self, uiW)
	if self.toastTimer <= 0 or self.toastText == "" then
		return
	end
	local alpha = math.min(1, self.toastTimer * 2.4)
	local cx = uiW * 0.5
	local cy = 82 + self.stageVp.safeUi.bottom * 0.6
	local veilW = math.max(
		340,
		math.min(
			uiW - 80,
			visualTextWidth(self.toastText, 18) + 84
		)
	)
	drawSilkVeil(
		self.uiDraw,
		self.uiArt,
		"fe_toast_veil",
		cx,
		cy,
		veilW,
		40,
		PALETTE.inkWarm,
		0.88 * alpha,
		9
	)
	self.texts:put(
		"sm",
		self.toastText,
		cx,
		cy,
		toColor(PALETTE.amberCore),
		0.5,
		0.5,
		"Center",
		1.4,
		0.96 * alpha,
		0.08
	)
end
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible)
	local uiScale = math.max(
		0.25,
		math.min(w / 1280, h / 720)
	)
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible)
end
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h)
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then
		return false
	end
	local useUiPtr = input.uiInside or input.uiPressed
	local ____useUiPtr_4
	if useUiPtr then
		____useUiPtr_4 = input.uiInside
	else
		____useUiPtr_4 = input.inside
	end
	local inside = ____useUiPtr_4
	local ____useUiPtr_5
	if useUiPtr then
		____useUiPtr_5 = input.uiPressed
	else
		____useUiPtr_5 = input.fire.pressed
	end
	local pressed = ____useUiPtr_5
	if not inside or not pressed then
		return false
	end
	local uiScale = math.max(
		0.25,
		math.min(w / 1280, h / 720)
	)
	local rawX = useUiPtr and input.uiX or input.mx
	local rawY = useUiPtr and input.uiY or input.my
	local pointer = Vec2(rawX / uiScale, rawY / uiScale)
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible)
	return rect.width > 0 and rect:containsPoint(pointer)
end
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h)
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then
		return "none"
	end
	local hit = self.hud:getInteractPromptHit()
	if hit == nil then
		return "none"
	end
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld
	local ____useUiPtr_6
	if useUiPtr then
		____useUiPtr_6 = input.uiInside
	else
		____useUiPtr_6 = input.inside
	end
	local inside = ____useUiPtr_6
	local ____useUiPtr_7
	if useUiPtr then
		____useUiPtr_7 = input.uiPressed
	else
		____useUiPtr_7 = input.fire.pressed
	end
	local pressed = ____useUiPtr_7
	local ____useUiPtr_8
	if useUiPtr then
		____useUiPtr_8 = input.uiHeld
	else
		____useUiPtr_8 = input.fire.held
	end
	local held = ____useUiPtr_8
	if not inside then
		return "none"
	end
	if hit.mode == "tap" and not pressed then
		return "none"
	end
	if hit.mode == "hold" and not held and not pressed then
		return "none"
	end
	local uiScale = math.max(
		0.25,
		math.min(w / 1280, h / 720)
	)
	local rawX = useUiPtr and input.uiX or input.mx
	local rawY = useUiPtr and input.uiY or input.my
	local pointer = Vec2(rawX / uiScale, rawY / uiScale)
	return hit.rect:containsPoint(pointer) and hit.mode or "none"
end
function WatchFrontend.prototype.canPickStoryTalent(self, p)
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent()
end
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode)
	local offers = p:getStoryTalentOffers()
	if not self:canPickStoryTalent(p) or #offers == 0 then
		return {}
	end
	local uiScale = math.max(
		0.25,
		math.min(w / 1280, h / 720)
	)
	return self.hud:talentCardRects(
		w / uiScale,
		h / uiScale,
		#offers,
		touchMode,
		self.stageVp.safeUi.top
	)
end
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h)
	if not p.escortFailed then
		return nil
	end
	local uiScale = math.max(
		0.25,
		math.min(w / 1280, h / 720)
	)
	return computeEscortDeathButtons(w / uiScale, h / uiScale)
end
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h)
	if not p.escortFailed then
		return ""
	end
	if input.inputMode == "gamepad" and not input.uiPressed then
		return ""
	end
	local useUiPtr = input.uiInside or input.uiPressed
	local ____useUiPtr_9
	if useUiPtr then
		____useUiPtr_9 = input.uiInside
	else
		____useUiPtr_9 = input.inside
	end
	local inside = ____useUiPtr_9
	if not inside then
		return ""
	end
	local uiScale = math.max(
		0.25,
		math.min(w / 1280, h / 720)
	)
	local rawX = useUiPtr and input.uiX or input.mx
	local rawY = useUiPtr and input.uiY or input.my
	local pointer = Vec2(rawX / uiScale, rawY / uiScale)
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale)
	if btns.retry:containsPoint(pointer) then
		self.roguelikeUi.deathSelected = 0
		return "retry"
	end
	if btns.title:containsPoint(pointer) then
		self.roguelikeUi.deathSelected = 1
		return "title"
	end
	return ""
end
function WatchFrontend.prototype.playMenuUiSound(self, kind)
	if kind == "hover" then
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045)
	elseif kind == "confirm" then
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05)
	elseif kind == "back" then
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05)
	elseif kind == "start" then
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08)
	elseif kind == "pauseOpen" then
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08)
	elseif kind == "pauseClose" then
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08)
	elseif kind == "toggle" then
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04)
	end
end
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h)
	self:syncRuntimeHooks()
	local safeDt = math.min(
		0.05,
		math.max(0, dt)
	)
	self.time = self.time + safeDt
	if self.toastTimer > 0 then
		self.toastTimer = math.max(0, self.toastTimer - safeDt)
	end
	if self.screen == "title" and self.boundPlay ~= nil then
		self.audio:stopRoomTransient()
		self.boundPlay = nil
	end
	self.audio:update(safeDt)
	self.xiaoman3d:hide()
	self.atmosphereGrade:clearPostEffect()
	self.cam.projection = nil
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding)
	self:setVisible(true)
	self:clearAll()
	local uiScale = self:resizeInterface(w, h)
	local act = self.menus:updateAndDrawScreen(
		dt,
		self.screen,
		input,
		self.stage,
		self.bgDraw,
		self.bgGlow,
		self.backdropArt,
		self.uiArt,
		self.uiDraw,
		self.uiInkDraw,
		self.uiGlow,
		self.texts,
		w,
		h,
		uiScale,
		self.stageVp.safeUi
	)
	if self.screen == "title" then
		self.sceneFx:drawTitleAtmosphere(
			self.bgGlow,
			self.fgGlow,
			self.backdropArt,
			self.worldArt,
			w,
			h,
			self.time
		)
	end
	self:drawToast(w / uiScale)
	self:finishFrame()
	return act
end
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h)
	local offers = p:getStoryTalentOffers()
	if not self:canPickStoryTalent(p) or #offers == 0 then
		return false
	end
	if input.inputMode == "gamepad" and not input.uiPressed then
		return false
	end
	local useUiPtr = input.uiInside or input.uiPressed
	local ____useUiPtr_10
	if useUiPtr then
		____useUiPtr_10 = input.uiInside
	else
		____useUiPtr_10 = input.inside
	end
	local inside = ____useUiPtr_10
	if not inside then
		return false
	end
	local uiScale = math.max(
		0.25,
		math.min(w / 1280, h / 720)
	)
	local uiW = w / uiScale
	local uiH = h / uiScale
	local rawX = useUiPtr and input.uiX or input.mx
	local rawY = useUiPtr and input.uiY or input.my
	local pointer = Vec2(rawX / uiScale, rawY / uiScale)
	local boxes = self.hud:talentCardRects(
		uiW,
		uiH,
		#offers,
		input:isTouchMode(),
		self.stageVp.safeUi.top
	)
	local i = 0
	do
		i = 0
		while i < #boxes do
			if boxes[i + 1]:containsPoint(pointer) then
				return p:chooseTalent(i)
			end
			i = i + 1
		end
	end
	local ledger = self.roguelikeUi:getLedgerButtonRect()
	local toggle = self.roguelikeUi:getExpandToggleRect()
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer)
end
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h)
	self:syncRuntimeHooks()
	self:setVisible(true)
	if self.boundPlay ~= p then
		self:bindPlay(p, w, h)
	end
	local safeDt = math.min(
		0.05,
		math.max(0.001, dt)
	)
	if self.toastTimer > 0 then
		self.toastTimer = math.max(0, self.toastTimer - safeDt)
	end
	self.audio:setPaused(p.paused)
	self.audio:setCameraRef(
		self.cam.x,
		w / math.max(0.25, self.cam.ppu)
	)
	self.audio:update(safeDt)
	local ev
	local worldDt = 0
	local uiDt = 0
	if not p.paused then
		ev = self.adapter:sample(p)
		local ____ev_shotFired_11
		if ev.shotFired then
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace)
		else
			____ev_shotFired_11 = nil
		end
		local shotMuzzle = ____ev_shotFired_11
		self.vfx:ingest(ev, p, self.cam, shotMuzzle)
		self.audio:ingestEvents(ev, p)
		if ev.playerHit then
			input:vibrate(0.036)
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then
			input:vibrate(0.024)
		elseif ev.coverDeflect then
			input:vibrate(0.018)
		elseif ev.knockPulse then
			input:vibrate(0.014)
		end
	else
		ev = self.adapter:emptyFrame(p)
		self.narrative.wipeT = 0
	end
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev)
	if not p.paused then
		local clampedScale = math.max(
			0,
			math.min(2, view.timeScale)
		)
		uiDt = safeDt
		worldDt = safeDt * clampedScale
	end
	local uiScale = self:resizeInterface(w, h)
	local uiW = w / uiScale
	local uiH = h / uiScale
	local ctx = {
		p = p,
		view = view,
		events = ev,
		input = input,
		cam = self.cam,
		audio = self.audio,
		assets = self.worldArt,
		backdropArt = self.backdropArt,
		worldArt = self.worldArt,
		uiArt = self.uiArt,
		uiMask = self.uiMask,
		dioramaBg = self.dioramaBg,
		dioramaWorld = self.dioramaWorld,
		dioramaFg = self.dioramaFg,
		texts = self.texts,
		worldDt = worldDt,
		uiDt = uiDt,
		w = w,
		h = h,
		uiW = uiW,
		uiH = uiH,
		uiScale = uiScale,
		safeUi = self.stageVp.safeUi,
		paused = p.paused
	}
	local i = 0
	do
		i = 0
		while i < #self.plugins do
			local pl = self.plugins[i + 1]
			if pl.update ~= nil then
				pl:update(ctx)
			end
			i = i + 1
		end
	end
	self.roguelikeUi:update(ctx)
	if not p.paused then
		self.time = self.time + worldDt
		self.cam:update(worldDt, p, w, h)
		self.escortWorld:update(worldDt, p, ev.carryStarted)
		self.audio:setCameraRef(
			self.cam.x,
			w / math.max(0.25, self.cam.ppu)
		)
		self.soundscape:updatePlay(worldDt, p, view, self.audio)
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt
		self.actors:update(actorDt, p, self.cam, ev.playerHit)
		self.vfx:ingestFootsteps(self.actors:drainFootsteps())
		if view.visualMode == "pixel" then
			self.sceneFx:update(worldDt, p, self.cam)
		end
		self.vfx:update(
			worldDt,
			themeOf(p.room.key).ambient
		)
		self.hud:update(safeDt, p)
		self.narrative:update(
			safeDt,
			p,
			ev,
			input.frameInteractPressed,
			self.audio
		)
	else
		self.cam:update(0, p, w, h)
	end
	self:clearAll()
	local gatePl = self:getPlugin("fe-01-gate-transition")
	local lpPl = self:getPlugin("fe-04-lowpoly-world")
	local towerPl = self:getPlugin("fe-05-tower-endings")
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0
	if p.room.key == "outside" then
		local beatTriggered = __TS__ArraySome(
			ev.storyBeats,
			function(____, b) return b.beat == "red_cart_memory" end
		)
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then
			self.outsideMemory3dDone = true
			self.outsideMemory3dTimer = 0
		end
		if not p.paused and self.outsideMemory3dTimer >= 0 then
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt
			if self.outsideMemory3dTimer >= 1.85 then
				self.outsideMemory3dTimer = -1
			end
		end
	else
		self.outsideMemory3dTimer = -1
		self.outsideMemory3dDone = false
	end
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max(
		0,
		math.min(1, self.outsideMemory3dTimer / 1.85)
	) or rawClothMem
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0)
	local ____temp_12
	if towerLive ~= nil then
		____temp_12 = towerLive.active
	else
		____temp_12 = false
	end
	local ____temp_20 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0}
	local ____temp_13
	if gateDbg ~= nil then
		____temp_13 = gateDbg.active
	else
		____temp_13 = false
	end
	local ____temp_15 = gateDbg ~= nil and gateDbg.morph or 0
	local ____temp_16 = gateDbg ~= nil and gateDbg.effectiveMorph or 0
	local ____temp_17 = gateDbg ~= nil and gateDbg.countTick or p.countTick
	local ____temp_18 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0
	local ____temp_19 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0
	local ____temp_14
	if gateDbg ~= nil then
		____temp_14 = gateDbg.behindGateSilent
	else
		____temp_14 = false
	end
	local camCue = {tower = ____temp_20, gate = {
		active = ____temp_13,
		morph = ____temp_15,
		effectiveMorph = ____temp_16,
		countTick = ____temp_17,
		reunionPixelReturn = ____temp_18,
		behindGateImpulse = ____temp_19,
		behindGateSilent = ____temp_14
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}}
	if use3D then
		self.xiaoman3d:render(
			p,
			self.cam,
			self.actors,
			worldDt,
			w,
			h,
			self.stageVp,
			self.worldOverlayDraw,
			camCue
		)
	else
		self.xiaoman3d:hide()
		self.cam.projection = nil
		local backdropHandled = false
		if view.visualMode == "pixel" and self.worldFacade:supports(p.room.key) then
			backdropHandled = self.worldFacade:drawBackdrop(
				self.bgDraw,
				self.bgGlow,
				self.backdropArt,
				p,
				self.cam,
				self.time
			)
		end
		if not backdropHandled then
			do
				i = 0
				while i < #self.plugins do
					local pl = self.plugins[i + 1]
					if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then
						backdropHandled = true
					end
					i = i + 1
				end
			end
		end
		if not backdropHandled then
			self.stage:drawBackdrop(
				self.bgDraw,
				self.bgGlow,
				self.backdropArt,
				p,
				self.cam,
				self.time
			)
		end
		if view.visualMode == "pixel" then
			self.escortWorld:drawBackdropOverlay(
				self.bgDraw,
				self.bgGlow,
				self.backdropArt,
				p,
				self.cam,
				self.time,
				self.escortTowerDraw
			)
			self.sceneFx:drawBackdropFx(
				self.bgDraw,
				self.bgGlow,
				self.backdropArt,
				p,
				self.cam
			)
		end
		local worldHandled = false
		do
			i = 0
			while i < #self.plugins do
				local pl = self.plugins[i + 1]
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then
					worldHandled = true
				end
				i = i + 1
			end
		end
		if not worldHandled then
			self.stage:drawPlayableWorld(
				self.groundDraw,
				self.fgGlow,
				self.worldArt,
				p,
				self.cam,
				self.time,
				self.occlusion,
				worldDt,
				self.groundArt,
				self.fgDraw,
				self.worldOverlayDraw
			)
		end
		local propsHandled = false
		do
			i = 0
			while i < #self.plugins do
				local pl = self.plugins[i + 1]
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then
					propsHandled = true
				end
				i = i + 1
			end
		end
		if not propsHandled then
			self.props:drawAll(
				self.fgDraw,
				self.fgGlow,
				self.worldArt,
				p,
				self.cam,
				self.time,
				self.occlusion,
				worldDt,
				self.groundArt
			)
		end
		if view.visualMode == "pixel" then
			self.escortWorld:drawWorldSetpieces(
				self.fgDraw,
				self.fgGlow,
				self.worldArt,
				p,
				view,
				self.cam,
				self.time
			)
			self.sceneFx:drawWorldFx(
				self.fgDraw,
				self.fgGlow,
				self.worldArt,
				p,
				self.cam
			)
		end
		if view.visualMode ~= "museum" then
			local pose
			for ____, pl in ipairs(self.plugins) do
				if pl.drawPartyPose ~= nil then
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx)
					if pose ~= nil then
						break
					end
				end
			end
			self.actors:drawAll(
				self.worldOverlayDraw,
				self.fgGlow,
				self.worldArt,
				p,
				self.cam,
				pose
			)
		end
		do
			i = 0
			while i < #self.plugins do
				local pl = self.plugins[i + 1]
				if pl.drawActorsOverlay ~= nil then
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx)
				end
				i = i + 1
			end
		end
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx)
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil)
		if view.visualMode == "pixel" then
			self.worldFacade:drawInteriorCutaways(
				self.worldOverlayDraw,
				self.worldArt,
				p,
				self.cam,
				worldDt
			)
			self.stage:drawForegroundFraming(
				self.worldOverlayDraw,
				w,
				h,
				p,
				self.cam
			)
			self.escortWorld:drawForegroundFraming(
				self.worldOverlayDraw,
				self.fgGlow,
				self.worldArt,
				p,
				self.cam,
				self.time
			)
			self.sceneFx:drawForegroundWeather(
				self.fgGlow,
				p,
				self.cam,
				w,
				h
			)
		end
	end
	self.atmosphereGrade:update(
		worldDt,
		p,
		view,
		use3D,
		camCue
	)
	self.atmosphereGrade:drawOverlay(
		self.worldOverlayDraw,
		self.fgGlow,
		p,
		view,
		w,
		h,
		use3D,
		camCue
	)
	self.vfx:drawScreenVfx(
		self.fgGlow,
		w,
		h,
		p.room.key,
		not use3D and view.visualMode ~= "pixel"
	)
	local action = {type = "none"}
	if p.paused then
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end")
		action = self.menus:updateAndDrawPause(
			safeDt,
			input,
			self.uiDraw,
			self.uiInkDraw,
			self.uiArt,
			self.uiGlow,
			self.texts,
			uiW,
			uiH,
			uiScale,
			view.assistHintsEnabled,
			function()
				local next = self.contract:toggleAssistHints()
				input.settings.assistHints = next
				saveControlSettings(input.settings)
			end,
			self.stageVp.safeUi,
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(),
			view.roguelike.active,
			function()
				self.roguelikeUi:openLedger()
			end,
			canSaveCurrent,
			p.room.key == "tutorial"
		)
	else
		local cutsceneHandled = false
		do
			i = 0
			while i < #self.plugins do
				local pl = self.plugins[i + 1]
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay(
					self.uiDraw,
					self.uiInkDraw,
					self.uiArt,
					self.uiGlow,
					ctx
				) then
					cutsceneHandled = true
				end
				i = i + 1
			end
		end
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive()
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive()
		if storyDlgActive and input.uiPressed then
			p:advanceStoryDialog()
			input.uiPressed = false
			input.fire.pressed = false
		end
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled)
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait
		if not cutsceneHandled and not roguelikeModal then
			local ____touchOverlayVisible_21
			if touchOverlayVisible then
				____touchOverlayVisible_21 = input:getTouchPauseAvoidUi()
			else
				____touchOverlayVisible_21 = 0
			end
			local touchPauseAvoidUi = ____touchOverlayVisible_21
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld
			local ____useHudPtr_22
			if useHudPtr then
				____useHudPtr_22 = input.uiInside
			else
				____useHudPtr_22 = input.inside
			end
			local hudPtrInside = ____useHudPtr_22
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale)
			if not storyDlgActive then
				self.hud:draw(
					self.uiDraw,
					self.uiInkDraw,
					self.uiArt,
					self.uiGlow,
					self.texts,
					p,
					self.cam,
					self.vfx,
					self.narrative.letterbox,
					uiScale,
					view.assistHintsEnabled,
					true,
					input.inputMode,
					input.gamepadLayout,
					self.stageVp.safeUi,
					input.retryHoldProgress,
					touchOverlayVisible,
					hudPtr,
					hudPtrInside,
					touchPauseAvoidUi
				)
			end
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then
				local wpAlpha = math.max(
					0,
					math.min(1, 1 - self.narrative.letterbox * 2.1)
				)
				self.waypoints:draw(
					safeDt,
					self.uiDraw,
					self.uiInkDraw,
					self.uiArt,
					self.uiGlow,
					self.texts,
					p,
					self.cam,
					guideState.waypoints,
					uiW,
					uiH,
					uiScale,
					input.inputMode,
					self.stageVp.safeUi,
					touchOverlayVisible,
					self.hud:hasActiveWorldPrompt(),
					wpAlpha
				)
			end
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner()
			local savedBannerT = self.narrative.bannerT
			if suppressBanner then
				self.narrative.bannerT = 0
			end
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0
			self.narrative:draw(
				self.uiDraw,
				self.uiInkDraw,
				self.uiGlow,
				self.uiArt,
				self.texts,
				p,
				uiW,
				uiH,
				view.assistHintsEnabled,
				input.inputMode,
				input.gamepadLayout,
				self.stageVp.safeUi,
				self.cam,
				uiScale,
				self.hud:getInteractPromptHit() ~= nil,
				use3D,
				hasRouteTrackTop,
				guideState
			)
			if suppressBanner then
				self.narrative.bannerT = savedBannerT
			end
		elseif cutsceneHandled then
			if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" and view.assistHintsEnabled then
				self.waypoints:draw(
					safeDt,
					self.uiDraw,
					self.uiInkDraw,
					self.uiArt,
					self.uiGlow,
					self.texts,
					p,
					self.cam,
					guideState.waypoints,
					uiW,
					uiH,
					uiScale,
					input.inputMode,
					self.stageVp.safeUi,
					touchOverlayVisible,
					false,
					0.96
				)
				self.narrative:drawPrologueEscapeGuide(
					self.uiDraw,
					self.uiInkDraw,
					self.uiGlow,
					self.uiArt,
					self.texts,
					p,
					uiW,
					uiH,
					input.inputMode,
					input.gamepadLayout,
					self.stageVp.safeUi,
					guideState
				)
			end
			self.narrative:drawCutsceneDialogue(
				self.uiDraw,
				self.uiInkDraw,
				self.uiArt,
				self.texts,
				p,
				uiW,
				uiH,
				self.stageVp.safeUi,
				self.uiGlow
			)
		end
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active
		do
			i = 0
			while i < #self.plugins do
				local pl = self.plugins[i + 1]
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi(
					self.uiDraw,
					self.uiInkDraw,
					self.uiArt,
					self.uiGlow,
					ctx
				) then
					suppressReticle = true
				end
				i = i + 1
			end
		end
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi(
			self.uiDraw,
			self.uiInkDraw,
			self.uiArt,
			self.uiGlow,
			ctx
		) then
			suppressReticle = true
		end
		local ____temp_26 = not suppressReticle
		if ____temp_26 then
			local ____temp_25 = p.room.key == "tutorial"
			if ____temp_25 then
				local ____opt_23 = p.tutorialGuide
				____temp_25 = (____opt_23 and ____opt_23.completed) == true
			end
			____temp_26 = not ____temp_25
		end
		if ____temp_26 then
			self.hud:drawReticleOverlay(
				self.uiInkDraw,
				self.uiArt,
				self.uiGlow,
				p,
				self.cam,
				self.vfx,
				self.narrative.letterbox,
				uiScale,
				input:isTouchMode()
			)
		end
		if p.room.key == "tutorial" then
			action = self:drawTutorialStageUi(
				p,
				input,
				uiW,
				uiH,
				uiScale,
				touchOverlayVisible
			)
		else
			self:updateAndDrawJitTip(
				p,
				input,
				uiDt,
				uiW,
				uiH,
				uiScale,
				cutsceneHandled or roguelikeModal or view.isRehearsal
			)
		end
		if view.isRehearsal then
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式"
			drawSilkVeil(
				self.uiDraw,
				self.uiArt,
				"rehearsal_tag_veil",
				uiW * 0.5,
				uiH - 22 - self.stageVp.safeUi.top,
				168,
				26,
				PALETTE.inkWarm,
				0.74,
				8
			)
			self.texts:put(
				"xs",
				badgeText,
				uiW * 0.5,
				uiH - 22 - self.stageVp.safeUi.top,
				toColor(PALETTE.amberCore),
				0.5,
				0.5,
				"Center",
				1.2,
				0.92,
				0.08
			)
		end
	end
	self:drawToast(uiW)
	self:finishFrame()
	return action
end
function WatchFrontend.prototype.getTutorialQuickBoxes(self, uiW, uiH, touchOverlayVisible)
	local safe = self.stageVp.safeUi
	local btnW = 78
	local btnH = 26
	local gap = 8
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top
	local rightEdge = uiW - 32 - safe.right
	return {
		skip = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH),
		reset = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH)
	}
end
function WatchFrontend.prototype.getJitTipCloseRect(self, uiW, uiH)
	local kind = self.jitTip.activeKind
	if kind == nil then
		return nil
	end
	return computeJitTipCloseRect(uiW, uiH, self.stageVp.safeUi, kind)
end
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible)
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld
	local ____useUiPtr_27
	if useUiPtr then
		____useUiPtr_27 = input.uiInside
	else
		____useUiPtr_27 = input.inside
	end
	local ptrInside = ____useUiPtr_27
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale)
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed
	local ____opt_28 = p.tutorialGuide
	if (____opt_28 and ____opt_28.completed) == true then
		local dlgW = math.min(580, uiW - 96)
		local dlgH = 264
		local dlgX = (uiW - dlgW) * 0.5
		local dlgY = (uiH - dlgH) * 0.5
		local btnW = 204
		local btnH = 42
		local btnGap = 28
		local btnY = dlgY + 34
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH)
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH)
		local hit0 = ptrInside and btn0:containsPoint(ptr)
		local hit1 = ptrInside and btn1:containsPoint(ptr)
		if input.navLeft or input.navPrevTab then
			self.tutorialDoneSel = 0
		elseif input.navRight or input.navNextTab then
			self.tutorialDoneSel = 1
		elseif hit0 then
			self.tutorialDoneSel = 0
		elseif hit1 then
			self.tutorialDoneSel = 1
		end
		self.uiDraw:drawRect(
			Rect(0, 0, uiW, uiH),
			Color(7, 10, 16, 178)
		)
		self.uiDraw:drawRect(
			Rect(dlgX, dlgY, dlgW, dlgH),
			Color(14, 18, 28, 246)
		)
		drawFiligreeCorners(
			self.uiInkDraw,
			self.uiArt,
			"tut_done_frame",
			dlgX,
			dlgY,
			dlgW,
			dlgH,
			PALETTE.amberCore,
			0.88,
			28,
			true,
			5
		)
		self.texts:put(
			"lg",
			"初演成器 · 准备启程",
			uiW * 0.5,
			dlgY + dlgH - 42,
			toColor(PALETTE.textBright),
			0.5,
			0.5,
			"Center",
			3,
			0.98,
			0.1
		)
		drawHairline(
			self.uiInkDraw,
			self.uiArt,
			"tut_done_div",
			uiW * 0.5,
			dlgY + dlgH - 70,
			dlgW - 88,
			PALETTE.silkDim,
			0.58,
			true,
			4
		)
		self.texts:put(
			"sm",
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶",
			uiW * 0.5,
			dlgY + dlgH - 106,
			toColor(PALETTE.amberCore),
			0.5,
			0.5,
			"Center",
			0.8,
			0.96,
			0.08
		)
		self.texts:put(
			"xs",
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教",
			uiW * 0.5,
			dlgY + dlgH - 134,
			toColor(PALETTE.textMid),
			0.5,
			0.5,
			"Center",
			0.4,
			0.9,
			0.08
		)
		local function drawBtn(box, label, selected, primary)
			if selected and primary then
				fillRadialGlow(
					self.uiGlow,
					box.x + box.width * 0.5,
					box.y + box.height * 0.5,
					box.width * 0.55,
					28,
					toColor(PALETTE.rouge, 54),
					Color(182, 58, 56, 0),
					12
				)
			end
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178)
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim
			self.uiInkDraw:drawRect(
				box,
				fill,
				selected and 1.3 or 0.9,
				toColor(bd, selected and 238 or 145)
			)
			self.texts:put(
				"sm",
				label,
				box.x + box.width * 0.5,
				box.y + box.height * 0.5,
				toColor(selected and PALETTE.textBright or PALETTE.textMid),
				0.5,
				0.5,
				"Center",
				1.4,
				selected and 1 or 0.86,
				0.08
			)
		end
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true)
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false)
		if input.navBack or input.uiRightPressed then
			self:playMenuUiSound("back")
			return {type = "toTitle"}
		end
		if clicked and (hit0 or hit1) or input.navConfirm then
			input.fire.pressed = false
			input.uiPressed = false
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0
			self:playMenuUiSound(goStart and "start" or "back")
			return {type = goStart and "start" or "toTitle"}
		end
		return {type = "none"}
	end
	local quickBoxes = self:getTutorialQuickBoxes(uiW, uiH, touchOverlayVisible)
	local skipBox = quickBoxes.skip
	local resetBox = quickBoxes.reset
	local topY = skipBox.y + skipBox.height * 0.5
	local skipHover = ptrInside and skipBox:containsPoint(ptr)
	local resetHover = ptrInside and resetBox:containsPoint(ptr)
	self.uiDraw:drawRect(
		resetBox,
		Color(14, 18, 28, resetHover and 228 or 178),
		0.9,
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140)
	)
	self.texts:put(
		"xs",
		"重练本节",
		resetBox.x + resetBox.width * 0.5,
		topY,
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid),
		0.5,
		0.5,
		"Center",
		0.4,
		0.94,
		0.08
	)
	self.uiDraw:drawRect(
		skipBox,
		Color(24, 18, 22, skipHover and 232 or 184),
		0.9,
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165)
	)
	self.texts:put(
		"xs",
		"跳过本节",
		skipBox.x + skipBox.width * 0.5,
		topY,
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright),
		0.5,
		0.5,
		"Center",
		0.4,
		0.96,
		0.08
	)
	if input.inputMode == "gamepad" then
		self.texts:put(
			"xs",
			"START 暂歇可重练 / 跳过",
			resetBox.x - 12,
			topY,
			toColor(PALETTE.textDim),
			1,
			0.5,
			"Right",
			0.3,
			0.84,
			0.06
		)
	end
	if clicked and resetHover then
		input.fire.pressed = false
		input.fire.held = false
		input.uiPressed = false
		self:playMenuUiSound("toggle")
		return {type = "tutorialResetStep"}
	end
	if clicked and skipHover then
		input.fire.pressed = false
		input.fire.held = false
		input.uiPressed = false
		self:playMenuUiSound("confirm")
		return {type = "tutorialSkipStep"}
	end
	return {type = "none"}
end
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked)
	if p.reloadOpen and not input.settings.reloadTipSeen then
		input.settings.reloadTipSeen = true
		saveControlSettings(input.settings)
		if self.jitTip.activeKind == "reload" then
			self.jitTip:dismiss()
		end
	end
	if p.craftBench.active and not input.settings.craftTipSeen then
		input.settings.craftTipSeen = true
		saveControlSettings(input.settings)
		if self.jitTip.activeKind == "craft" then
			self.jitTip:dismiss()
		end
	end
	if not input.settings.assistHints then
		self.jitTip:dismiss()
		return
	end
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then
		return
	end
	if self.jitTip.activeKind == nil then
		local ____opt_30 = p.room.campaign
		if (____opt_30 and ____opt_30.reloadPuzzle) == true and not input.settings.reloadTipSeen then
			self.jitTip:show("reload")
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then
			self.jitTip:show("craft")
		end
	end
	local kind = self.jitTip.activeKind
	if kind == nil then
		return
	end
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld
	local ____useUiPtr_32
	if useUiPtr then
		____useUiPtr_32 = input.uiInside
	else
		____useUiPtr_32 = input.inside
	end
	local ptrInside = ____useUiPtr_32
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale)
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed
	local res = self.jitTip:updateAndDraw(
		{
			dt = uiDt,
			inside = ptrInside,
			pointer = ptr,
			click = clicked,
			mode = input.inputMode,
			layout = input.settings.gamepadLayout,
			safe = self.stageVp.safeUi
		},
		self.uiDraw,
		self.uiInkDraw,
		self.uiArt,
		self.uiGlow,
		self.texts,
		uiW,
		uiH,
		function(soundKind) return self:playMenuUiSound(soundKind) end
	)
	if res == "dismissed" then
		if kind == "reload" and not input.settings.reloadTipSeen then
			input.settings.reloadTipSeen = true
			saveControlSettings(input.settings)
		elseif kind == "craft" and not input.settings.craftTipSeen then
			input.settings.craftTipSeen = true
			saveControlSettings(input.settings)
		end
		if clicked then
			input.fire.pressed = false
			input.uiPressed = false
		end
	elseif res == "consumed" and clicked then
		input.fire.pressed = false
		input.uiPressed = false
	end
end
return ____exports
