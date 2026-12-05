-- [ts]: frontend.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__New = ____lualib.__TS__New -- 1
local __TS__ArraySetLength = ____lualib.__TS__ArraySetLength -- 1
local __TS__ArraySome = ____lualib.__TS__ArraySome -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 12
local BlendFunc = ____Dora.BlendFunc -- 12
local Color = ____Dora.Color -- 12
local DrawNode = ____Dora.DrawNode -- 12
local Node = ____Dora.Node -- 12
local Rect = ____Dora.Rect -- 12
local Vec2 = ____Dora.Vec2 -- 12
local ____controls_config = require("Script.watch.controls_config") -- 15
local inputModeLabelOf = ____controls_config.inputModeLabelOf -- 15
local saveControlSettings = ____controls_config.saveControlSettings -- 15
local ____platform = require("Script.watch.platform") -- 16
local computeStageViewport = ____platform.computeStageViewport -- 16
local ____adapter = require("Script.watch.fe.adapter") -- 17
local PlayAdapter = ____adapter.PlayAdapter -- 17
local ____assets = require("Script.watch.fe.assets") -- 18
local AssetSlotHost = ____assets.AssetSlotHost -- 18
local ____audio = require("Script.watch.fe.audio") -- 19
local AudioDirector = ____audio.AudioDirector -- 19
local ____bgm = require("Script.watch.fe.bgm") -- 20
local SoundscapeDirector = ____bgm.SoundscapeDirector -- 20
local ____camera = require("Script.watch.fe.camera") -- 21
local CameraDirector = ____camera.CameraDirector -- 21
local ____contract = require("Script.watch.fe.contract") -- 22
local DualRouteContract = ____contract.DualRouteContract -- 22
local ____occlusion = require("Script.watch.fe.occlusion") -- 23
local DepthOcclusion = ____occlusion.DepthOcclusion -- 23
local ____stage = require("Script.watch.fe.renderer.stage") -- 25
local StageRenderer = ____stage.StageRenderer -- 25
local ____world_facade = require("Script.watch.fe.renderer.world_facade") -- 26
local WorldFacadeRenderer = ____world_facade.WorldFacadeRenderer -- 26
local ____props = require("Script.watch.fe.renderer.props") -- 27
local PropsRenderer = ____props.PropsRenderer -- 27
local ____actors = require("Script.watch.fe.renderer.actors") -- 28
local ActorsRenderer = ____actors.ActorsRenderer -- 28
local ____diorama_grid = require("Script.watch.fe.renderer.diorama_grid") -- 29
local DioramaLayerHost = ____diorama_grid.DioramaLayerHost -- 29
local ____scene_fx = require("Script.watch.fe.renderer.scene_fx") -- 30
local SceneFxSystem = ____scene_fx.SceneFxSystem -- 30
local ____atmosphere_grade = require("Script.watch.fe.renderer.atmosphere_grade") -- 31
local AtmosphereGradeSystem = ____atmosphere_grade.AtmosphereGradeSystem -- 31
local ____vfx = require("Script.watch.fe.renderer.vfx") -- 32
local VfxSystem = ____vfx.VfxSystem -- 32
local ____escort_world = require("Script.watch.fe.scenes.escort_world") -- 33
local EscortWorldRenderer = ____escort_world.EscortWorldRenderer -- 33
local ____second_half_assets = require("Script.watch.fe.scenes.second_half_assets") -- 34
local ensureSecondHalfAssetsRegistered = ____second_half_assets.ensureSecondHalfAssetsRegistered -- 34
local ____dark_pixel_assets = require("Script.watch.fe.scenes.dark_pixel_assets") -- 35
local ensureDarkPixelAssetsRegistered = ____dark_pixel_assets.ensureDarkPixelAssetsRegistered -- 35
local ____textpool = require("Script.watch.fe.ui.textpool") -- 36
local TextPool = ____textpool.TextPool -- 36
local ____hud = require("Script.watch.fe.ui.hud") -- 37
local HudRenderer = ____hud.HudRenderer -- 37
local ____narrative = require("Script.watch.fe.ui.narrative") -- 38
local NarrativeRenderer = ____narrative.NarrativeRenderer -- 38
local ____objective_guide = require("Script.watch.fe.objective_guide") -- 39
local resolveObjectiveGuide = ____objective_guide.resolveObjectiveGuide -- 39
local ____waypoint_overlay = require("Script.watch.fe.ui.waypoint_overlay") -- 40
local WaypointOverlay = ____waypoint_overlay.WaypointOverlay -- 40
local ____tutorial_book = require("Script.watch.fe.ui.tutorial_book") -- 41
local JitTipCardRenderer = ____tutorial_book.JitTipCardRenderer -- 41
local ____menus = require("Script.watch.fe.ui.menus") -- 42
local MenuRenderer = ____menus.MenuRenderer -- 42
local ____theme = require("Script.watch.fe.theme") -- 43
local PALETTE = ____theme.PALETTE -- 43
local drawFiligreeCorners = ____theme.drawFiligreeCorners -- 43
local drawHairline = ____theme.drawHairline -- 43
local drawSilkVeil = ____theme.drawSilkVeil -- 43
local fillRadialGlow = ____theme.fillRadialGlow -- 43
local themeOf = ____theme.themeOf -- 43
local toColor = ____theme.toColor -- 43
local visualTextWidth = ____theme.visualTextWidth -- 43
local ____ming_audit = require("Script.watch.fe.renderer.ming_audit") -- 44
local MingArtAuditPlugin = ____ming_audit.MingArtAuditPlugin -- 44
local ____gate_transition = require("Script.watch.fe.scenes.gate_transition") -- 45
local GateTransitionPlugin = ____gate_transition.GateTransitionPlugin -- 45
local ____xiaoman3d = require("Script.watch.fe.scenes.xiaoman3d") -- 46
local Xiaoman3DScene = ____xiaoman3d.Xiaoman3DScene -- 46
local ____lowpoly_world = require("Script.watch.fe.scenes.lowpoly_world") -- 48
local LowpolyWorldPlugin = ____lowpoly_world.LowpolyWorldPlugin -- 48
local ____afterimage_artifact = require("Script.watch.fe.renderer.afterimage_artifact") -- 49
local AfterimageArtifactPlugin = ____afterimage_artifact.AfterimageArtifactPlugin -- 49
local ____carry_pose = require("Script.watch.fe.renderer.carry_pose") -- 50
local CarryPosePlugin = ____carry_pose.CarryPosePlugin -- 50
local ____prologue_intro = require("Script.watch.fe.cutscenes.prologue_intro") -- 51
local PrologueIntroPlugin = ____prologue_intro.PrologueIntroPlugin -- 51
local ____cuff_shots = require("Script.watch.fe.cutscenes.cuff_shots") -- 52
local CuffShotsPlugin = ____cuff_shots.CuffShotsPlugin -- 52
local ____tower_endings = require("Script.watch.fe.cutscenes.tower_endings") -- 53
local TowerEndingsPlugin = ____tower_endings.TowerEndingsPlugin -- 53
local ____well_museum = require("Script.watch.fe.scenes.well_museum") -- 54
local WellMuseumPlugin = ____well_museum.WellMuseumPlugin -- 54
local ____reload_wheel = require("Script.watch.fe.ui.reload_wheel") -- 55
local ReloadWheelPlugin = ____reload_wheel.ReloadWheelPlugin -- 55
local ____craft_bench = require("Script.watch.fe.ui.craft_bench") -- 56
local CraftBenchPlugin = ____craft_bench.CraftBenchPlugin -- 56
local ____roguelike_ui = require("Script.watch.fe.ui.roguelike_ui") -- 57
local computeEscortDeathButtons = ____roguelike_ui.computeEscortDeathButtons -- 57
local RoguelikeUiPlugin = ____roguelike_ui.RoguelikeUiPlugin -- 57
--- 竖屏信息带内容设计高度上限（状态行 72 + 目标卡 40 + 对白面板 88 + 行距）；触控层胶囊定位依赖同一数值。
local PORTRAIT_BAND_DESIGN_H = 286 -- 60
____exports.WatchFrontend = __TS__Class() -- 62
local WatchFrontend = ____exports.WatchFrontend -- 62
WatchFrontend.name = "WatchFrontend" -- 62
function WatchFrontend.prototype.____constructor(self, parent) -- 134
	self.occlusion = __TS__New(DepthOcclusion) -- 63
	self.worldFacade = __TS__New(WorldFacadeRenderer) -- 64
	self.cam = __TS__New(CameraDirector) -- 88
	self.adapter = __TS__New(PlayAdapter) -- 89
	self.contract = __TS__New( -- 90
		DualRouteContract, -- 90
		function(p) return self:canPickStoryTalent(p) end -- 90
	) -- 90
	self.audio = __TS__New(AudioDirector) -- 91
	self.soundscape = __TS__New(SoundscapeDirector) -- 92
	self.stage = __TS__New(StageRenderer) -- 93
	self.escortWorld = __TS__New(EscortWorldRenderer) -- 94
	self.props = __TS__New(PropsRenderer) -- 95
	self.actors = __TS__New(ActorsRenderer) -- 96
	self.sceneFx = __TS__New(SceneFxSystem) -- 97
	self.atmosphereGrade = __TS__New(AtmosphereGradeSystem) -- 98
	self.vfx = __TS__New(VfxSystem) -- 99
	self.hud = __TS__New(HudRenderer) -- 100
	self.narrative = __TS__New(NarrativeRenderer) -- 101
	self.waypoints = __TS__New(WaypointOverlay) -- 102
	self.jitTip = __TS__New(JitTipCardRenderer) -- 103
	self.menus = __TS__New(MenuRenderer) -- 104
	self.plugins = {} -- 107
	self.screen = "title" -- 110
	self.time = 0 -- 111
	self.stageVp = computeStageViewport(1280, 720) -- 113
	self.fullscreenUi = false -- 115
	self.uiSafe = {left = 0, right = 0, top = 0, bottom = 0} -- 124
	self.stageTransformActive = true -- 126
	self.toastText = "" -- 127
	self.toastTimer = 0 -- 128
	self.tutorialDoneSel = 0 -- 129
	self.outsideMemory3dTimer = -1 -- 131
	self.outsideMemory3dDone = false -- 132
	self.layerRoot = Node() -- 135
	self.layerRoot.order = 5 -- 136
	self.layerRoot:addTo(parent) -- 137
	self.stageMatte = DrawNode() -- 138
	self.stageMatte.order = 50 -- 139
	self.stageMatte:addTo(parent) -- 140
	ensureSecondHalfAssetsRegistered() -- 141
	ensureDarkPixelAssetsRegistered() -- 142
	self.xiaoman3d = __TS__New(Xiaoman3DScene, self.layerRoot) -- 143
	self.layerRoot:onCleanup(function() -- 144
		self.atmosphereGrade:clearPostEffect() -- 145
	end) -- 144
	self.audio:attachHost(self.layerRoot) -- 148
	self.audio:prewarmUiAudio() -- 149
	self.menus.onUiSound = function(____, kind) -- 150
		self:playMenuUiSound(kind) -- 151
	end -- 150
	self.menus.onAudioSettingsChanged = function(____, inp) -- 153
		self.audio:applyUserVolumes(inp.settings) -- 154
	end -- 153
	self.menus.onAssistSettingsChanged = function(____, inp) -- 156
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 157
	end -- 156
	self.menus.onControlSettingsChanged = function(____, inp, rowId) -- 159
		if rowId == "modeLock" then -- 159
			if inp:isModeLocked() then -- 159
				self:showToast( -- 162
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换", -- 162
					2.2 -- 162
				) -- 162
			else -- 162
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2) -- 164
			end -- 164
		elseif rowId == "modeSelect" then -- 164
			self:showToast( -- 167
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁", -- 167
				2.4 -- 167
			) -- 167
		end -- 167
	end -- 159
	local additive = BlendFunc("SrcAlpha", "One") -- 171
	self.bgDraw = DrawNode() -- 173
	self.bgDraw.order = 10 -- 174
	self.bgDraw:addTo(self.layerRoot) -- 175
	self.escortTowerDraw = DrawNode() -- 178
	self.escortTowerDraw.order = 13 -- 179
	self.escortTowerDraw:addTo(self.layerRoot) -- 180
	self.bgGlow = DrawNode() -- 182
	self.bgGlow.order = 15 -- 183
	self.bgGlow.blendFunc = additive -- 184
	self.bgGlow:addTo(self.layerRoot) -- 185
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 187
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 188
	self.groundDraw = DrawNode() -- 190
	self.groundDraw.order = 20 -- 191
	self.groundDraw:addTo(self.layerRoot) -- 192
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 193
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 194
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 195
	self.worldOverlayDraw = DrawNode() -- 196
	self.worldOverlayDraw.order = 33 -- 197
	self.worldOverlayDraw:addTo(self.layerRoot) -- 198
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 199
	self.fgDraw = DrawNode() -- 201
	self.fgDraw.order = 30 -- 202
	self.fgDraw:addTo(self.layerRoot) -- 203
	self.fgGlow = DrawNode() -- 205
	self.fgGlow.order = 35 -- 206
	self.fgGlow.blendFunc = additive -- 207
	self.fgGlow:addTo(self.layerRoot) -- 208
	self.uiLayer = Node() -- 212
	self.uiLayer.order = 52 -- 213
	self.uiLayer:addTo(parent) -- 214
	self.uiDraw = DrawNode() -- 216
	self.uiDraw.order = 0 -- 217
	self.uiDraw:addTo(self.uiLayer) -- 218
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 220
	self.uiInkDraw = DrawNode() -- 222
	self.uiInkDraw.order = 4 -- 223
	self.uiInkDraw:addTo(self.uiLayer) -- 224
	self.uiGlow = DrawNode() -- 226
	self.uiGlow.order = 6 -- 227
	self.uiGlow.blendFunc = additive -- 228
	self.uiGlow:addTo(self.uiLayer) -- 229
	self.uiMask = DrawNode() -- 231
	self.uiMask.order = 8 -- 232
	self.uiMask:addTo(self.uiLayer) -- 233
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 235
	self.bandRoot = Node() -- 238
	self.bandRoot.order = 51 -- 239
	self.bandRoot.visible = false -- 240
	self.bandRoot:addTo(parent) -- 241
	self.bandDraw = DrawNode() -- 242
	self.bandDraw.order = 0 -- 243
	self.bandDraw:addTo(self.bandRoot) -- 244
	self.bandArt = __TS__New(AssetSlotHost, self.bandRoot, 2) -- 245
	self.bandInk = DrawNode() -- 246
	self.bandInk.order = 4 -- 247
	self.bandInk:addTo(self.bandRoot) -- 248
	self.bandGlow = DrawNode() -- 249
	self.bandGlow.order = 6 -- 250
	self.bandGlow.blendFunc = additive -- 251
	self.bandGlow:addTo(self.bandRoot) -- 252
	self.bandTexts = __TS__New(TextPool, self.bandRoot, 10, { -- 253
		xs = 24, -- 253
		sm = 10, -- 253
		md = 8, -- 253
		lg = 2, -- 253
		seal = 4, -- 253
		sealLg = 2 -- 253
	}) -- 253
	self.roguelikeUi = __TS__New( -- 257
		RoguelikeUiPlugin, -- 257
		self.contract, -- 258
		function() return self.hud.talentSelected end, -- 259
		function(idx) -- 260
			self.hud.talentSelected = idx -- 261
		end -- 260
	) -- 260
	self.hud.roguelikeUiHandled = true -- 264
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 265
		w, -- 266
		h, -- 266
		count, -- 266
		touchMode, -- 266
		safeTop -- 266
	) end -- 266
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 280
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 281
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 282
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 283
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 284
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 285
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 286
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 287
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 288
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 289
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 290
end -- 134
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 294
	local i = 0 -- 295
	do -- 295
		i = 0 -- 296
		while i < #self.plugins do -- 296
			if self.plugins[i + 1].id == plugin.id then -- 296
				self.plugins[i + 1] = plugin -- 298
				self:syncRuntimeHooks() -- 299
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 299
					plugin:onBindPlay( -- 301
						self.boundPlay, -- 301
						self.contract:peekSnapshot(self.boundPlay) -- 301
					) -- 301
				end -- 301
				return -- 303
			end -- 303
			i = i + 1 -- 296
		end -- 296
	end -- 296
	local ____self_plugins_0 = self.plugins -- 296
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 306
	self:syncRuntimeHooks() -- 307
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 307
		plugin:onBindPlay( -- 309
			self.boundPlay, -- 309
			self.contract:peekSnapshot(self.boundPlay) -- 309
		) -- 309
	end -- 309
end -- 294
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 314
	local w = 0 -- 315
	local i = 0 -- 316
	do -- 316
		i = 0 -- 317
		while i < #self.plugins do -- 317
			if self.plugins[i + 1].id ~= id then -- 317
				self.plugins[w + 1] = self.plugins[i + 1] -- 319
				w = w + 1 -- 320
			end -- 320
			i = i + 1 -- 317
		end -- 317
	end -- 317
	__TS__ArraySetLength(self.plugins, w) -- 317
	self:syncRuntimeHooks() -- 324
end -- 314
function WatchFrontend.prototype.getPlugin(self, id) -- 328
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 328
		return self.roguelikeUi -- 330
	end -- 330
	local i = 0 -- 332
	do -- 332
		i = 0 -- 333
		while i < #self.plugins do -- 333
			if self.plugins[i + 1].id == id then -- 333
				return self.plugins[i + 1] -- 335
			end -- 335
			i = i + 1 -- 333
		end -- 333
	end -- 333
	return nil -- 338
end -- 328
function WatchFrontend.prototype.getPlugins(self) -- 341
	return self.plugins -- 342
end -- 341
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 346
	local pl = self:getPlugin("fe-02-reload-wheel") -- 347
	if pl == nil or pl.getState == nil then -- 347
		return nil -- 349
	end -- 349
	local st = pl:getState() -- 351
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 352
end -- 346
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 355
	local pl = self:getPlugin("fe-02-craft-bench") -- 356
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 357
end -- 355
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 360
	local pl = self:getPlugin("fe-02-craft-bench") -- 361
	local ____temp_1 -- 362
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 362
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 362
	else -- 362
		____temp_1 = false -- 362
	end -- 362
	return ____temp_1 -- 362
end -- 360
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 365
	local pl = self:getPlugin("fe-02-craft-bench") -- 366
	local ____temp_2 -- 367
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 367
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 367
	else -- 367
		____temp_2 = false -- 367
	end -- 367
	return ____temp_2 -- 367
end -- 365
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 375
	local g = _G -- 376
	local ____temp_3 -- 377
	if g.package ~= nil then -- 377
		____temp_3 = g.package.loaded -- 377
	else -- 377
		____temp_3 = nil -- 377
	end -- 377
	local loaded = ____temp_3 -- 377
	if loaded == nil then -- 377
		return -- 379
	end -- 379
	local rawFe = loaded["watch.fe"] -- 381
	if rawFe ~= nil and type(rawFe) == "table" then -- 381
		local watchFe = rawFe -- 383
		if watchFe.contract ~= self.contract then -- 383
			watchFe.contract = self.contract -- 385
			watchFe.audio = self.audio -- 386
			watchFe.soundscape = self.soundscape -- 387
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 388
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 389
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 390
		end -- 390
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 392
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 393
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 394
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 395
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 396
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 397
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 398
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 399
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 400
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 401
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 402
		watchFe.roguelikeUi = self.roguelikeUi -- 403
	end -- 403
end -- 375
function WatchFrontend.prototype.applyStageUi(self) -- 408
	local vp = self.stageVp -- 409
	local scale = math.max( -- 410
		0.25, -- 410
		math.min(vp.stageW / 1280, vp.stageH / 720) -- 410
	) -- 410
	self.uiLayer.position = Vec2(vp.stageX, vp.stageY) -- 411
	self.uiLayer.scaleX = scale -- 412
	self.uiLayer.scaleY = scale -- 413
	self.fullscreenUi = false -- 414
	self.uiSafe = vp.safeUi -- 415
end -- 408
function WatchFrontend.prototype.applyFullscreenUi(self) -- 419
	local vp = self.stageVp -- 420
	local scale = math.max(0.25, vp.uiFullScale) -- 421
	self.uiLayer.position = Vec2(0, 0) -- 422
	self.uiLayer.scaleX = scale -- 423
	self.uiLayer.scaleY = scale -- 424
	self.fullscreenUi = true -- 425
	self.uiSafe = self:fullscreenSafeInsets() -- 426
end -- 419
function WatchFrontend.prototype.fullscreenSafeInsets(self) -- 430
	local vp = self.stageVp -- 431
	local scale = math.max(0.25, vp.uiFullScale) -- 432
	return { -- 433
		left = math.min( -- 434
			160, -- 434
			math.max(0, vp.safe.left) / scale -- 434
		), -- 434
		right = math.min( -- 435
			160, -- 435
			math.max(0, vp.safe.right) / scale -- 435
		), -- 435
		top = math.min( -- 436
			160, -- 436
			math.max(0, vp.safe.top) / scale -- 436
		), -- 436
		bottom = math.min( -- 437
			160, -- 437
			math.max(0, vp.safe.bottom) / scale -- 437
		) -- 437
	} -- 437
end -- 430
function WatchFrontend.prototype.shouldUseFullscreenUi(self, pausedPlay) -- 442
	if pausedPlay == nil then -- 442
		pausedPlay = false -- 442
	end -- 442
	local vp = self.stageVp -- 443
	if not vp.isPortrait or not vp.portraitUi then -- 443
		return false -- 445
	end -- 445
	if self.screen ~= "play" then -- 445
		return true -- 448
	end -- 448
	return pausedPlay -- 450
end -- 442
function WatchFrontend.prototype.useStageTransform(self) -- 454
	if not self.stageTransformActive then -- 454
		self.stageTransformActive = true -- 456
		self.layerRoot.position = Vec2(self.stageVp.stageX, self.stageVp.stageY) -- 457
		self:drawStageMatte(self.stageVp) -- 458
	end -- 458
	self:applyStageUi() -- 460
end -- 454
function WatchFrontend.prototype.useFullscreenTransform(self, takeLayerRoot) -- 464
	self.stageTransformActive = false -- 465
	if takeLayerRoot then -- 465
		self.layerRoot.position = Vec2(0, 0) -- 467
		self.stageMatte:clear() -- 468
	end -- 468
	self:applyFullscreenUi() -- 470
end -- 464
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 473
	local scale = math.max( -- 474
		0.25, -- 474
		math.min(w / 1280, h / 720) -- 474
	) -- 474
	self.uiLayer.scaleX = scale -- 475
	self.uiLayer.scaleY = scale -- 476
	return scale -- 477
end -- 473
function WatchFrontend.prototype.setVisible(self, v) -- 481
	self.layerRoot.visible = v -- 482
	self.stageMatte.visible = v -- 483
	if not v then -- 483
		self.xiaoman3d:hide() -- 485
		self.cam.projection = nil -- 486
		self.texts:hideAll() -- 487
	end -- 487
end -- 481
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 492
	self:syncRuntimeHooks() -- 493
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 494
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 495
	self.boundPlay = p -- 496
	p.useEscortDeathSummary = true -- 497
	p:openTalentDraft() -- 498
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 499
	self.xiaoman3d:hide() -- 500
	self.cam.projection = nil -- 501
	self.cam:snap(p, w, h) -- 502
	self.adapter:reset(p) -- 503
	self.contract:resetForRoom(p) -- 504
	self.audio:stopRoomTransient() -- 505
	self.soundscape:resetForRoom(p) -- 506
	self.actors:reset(p) -- 507
	self.sceneFx:reset(p.room.key) -- 508
	self.atmosphereGrade:reset() -- 509
	self.outsideMemory3dTimer = -1 -- 510
	self.outsideMemory3dDone = false -- 511
	self.occlusion:reset() -- 512
	self.vfx:reset() -- 513
	self.hud:reset(p) -- 514
	self.waypoints:reset() -- 515
	self.jitTip:dismiss() -- 516
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 517
	local initView = self.contract:peekSnapshot(p) -- 519
	if #self.plugins > 0 then -- 519
		local i = 0 -- 521
		do -- 521
			i = 0 -- 522
			while i < #self.plugins do -- 522
				local pl = self.plugins[i + 1] -- 523
				if pl.onBindPlay ~= nil then -- 523
					pl:onBindPlay(p, initView) -- 525
				end -- 525
				i = i + 1 -- 522
			end -- 522
		end -- 522
	end -- 522
	self.roguelikeUi:onBindPlay(p, initView) -- 529
end -- 492
function WatchFrontend.prototype.clearAll(self) -- 532
	self.bgDraw:clear() -- 533
	self.escortTowerDraw:clear() -- 534
	self.bgGlow:clear() -- 535
	self.groundDraw:clear() -- 536
	self.fgDraw:clear() -- 537
	self.worldOverlayDraw:clear() -- 538
	self.fgGlow:clear() -- 539
	self.uiDraw:clear() -- 540
	self.uiInkDraw:clear() -- 541
	self.uiGlow:clear() -- 542
	self.uiMask:clear() -- 543
	self.backdropArt:beginFrame() -- 544
	self.groundArt:beginFrame() -- 545
	self.dioramaBg:beginFrame() -- 546
	self.dioramaWorld:beginFrame() -- 547
	self.dioramaFg:beginFrame() -- 548
	self.worldArt:beginFrame() -- 549
	self.uiArt:beginFrame() -- 550
	self.texts:beginFrame() -- 551
end -- 532
function WatchFrontend.prototype.finishFrame(self) -- 554
	self.backdropArt:endFrame() -- 555
	self.groundArt:endFrame() -- 556
	self.dioramaBg:endFrame() -- 557
	self.dioramaWorld:endFrame() -- 558
	self.dioramaFg:endFrame() -- 559
	self.worldArt:endFrame() -- 560
	self.uiArt:endFrame() -- 561
	self.texts:endFrame() -- 562
end -- 554
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 566
	self.stageVp = vp -- 567
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 568
	self.stageTransformActive = true -- 569
	self:drawStageMatte(vp) -- 570
	self:applyStageUi() -- 571
end -- 566
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 575
	self.stageMatte:clear() -- 576
	local sx = vp.stageX -- 577
	local sy = vp.stageY -- 578
	local sw = vp.stageW -- 579
	local sh = vp.stageH -- 580
	local rightX = sx + sw -- 581
	local topY = sy + sh -- 582
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 582
		return -- 584
	end -- 584
	local ink = toColor(PALETTE.inkVoid, 255) -- 586
	local line = toColor(PALETTE.silkDim, 92) -- 587
	if sx > 0 then -- 587
		self.stageMatte:drawRect( -- 589
			Rect(0, 0, sx, vp.fullH), -- 589
			ink -- 589
		) -- 589
	end -- 589
	if rightX < vp.fullW then -- 589
		self.stageMatte:drawRect( -- 592
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 592
			ink -- 592
		) -- 592
	end -- 592
	if sy > 0 then -- 592
		self.stageMatte:drawRect( -- 595
			Rect(sx, 0, sw, sy), -- 595
			ink -- 595
		) -- 595
	end -- 595
	if topY < vp.fullH then -- 595
		self.stageMatte:drawRect( -- 598
			Rect(sx, topY, sw, vp.fullH - topY), -- 598
			ink -- 598
		) -- 598
	end -- 598
	if not vp.isPortrait then -- 598
		if sx > 0 or rightX < vp.fullW then -- 598
			self.stageMatte:drawSegment( -- 602
				Vec2(sx, sy), -- 602
				Vec2(sx, topY), -- 602
				1, -- 602
				line -- 602
			) -- 602
			self.stageMatte:drawSegment( -- 603
				Vec2(rightX, sy), -- 603
				Vec2(rightX, topY), -- 603
				1, -- 603
				line -- 603
			) -- 603
		end -- 603
		if sy > 0 or topY < vp.fullH then -- 603
			self.stageMatte:drawSegment( -- 606
				Vec2(sx, sy), -- 606
				Vec2(rightX, sy), -- 606
				1, -- 606
				line -- 606
			) -- 606
			self.stageMatte:drawSegment( -- 607
				Vec2(sx, topY), -- 607
				Vec2(rightX, topY), -- 607
				1, -- 607
				line -- 607
			) -- 607
		end -- 607
	end -- 607
end -- 575
function WatchFrontend.prototype.showToast(self, text, duration) -- 613
	if duration == nil then -- 613
		duration = 1.8 -- 613
	end -- 613
	self.toastText = text -- 614
	self.toastTimer = duration -- 615
end -- 613
function WatchFrontend.prototype.getToastText(self) -- 618
	return self.toastTimer > 0 and self.toastText or "" -- 619
end -- 618
function WatchFrontend.prototype.drawToast(self, uiW) -- 622
	if self.toastTimer <= 0 or self.toastText == "" then -- 622
		return -- 624
	end -- 624
	local alpha = math.min(1, self.toastTimer * 2.4) -- 626
	local cx = uiW * 0.5 -- 627
	local cy = 82 + self.uiSafe.bottom * 0.6 -- 628
	local veilW = math.max( -- 629
		340, -- 629
		math.min( -- 629
			uiW - 80, -- 629
			visualTextWidth(self.toastText, 18) + 84 -- 629
		) -- 629
	) -- 629
	drawSilkVeil( -- 630
		self.uiDraw, -- 630
		self.uiArt, -- 630
		"fe_toast_veil", -- 630
		cx, -- 630
		cy, -- 630
		veilW, -- 630
		40, -- 630
		PALETTE.inkWarm, -- 630
		0.88 * alpha, -- 630
		9 -- 630
	) -- 630
	self.texts:put( -- 631
		"sm", -- 631
		self.toastText, -- 631
		cx, -- 631
		cy, -- 631
		toColor(PALETTE.amberCore), -- 631
		0.5, -- 631
		0.5, -- 631
		"Center", -- 631
		1.4, -- 631
		0.96 * alpha, -- 631
		0.08 -- 631
	) -- 631
end -- 622
function WatchFrontend.prototype.renderPortraitBand(self, p, input, assistHintsEnabled, playing) -- 638
	local vp = self.stageVp -- 639
	local active = playing and vp.isPortrait and vp.portraitUi and not p.paused and self.narrative.letterbox < 0.55 -- 640
	if not active then -- 640
		self.bandRoot.visible = false -- 643
		return -- 644
	end -- 644
	local scale = math.max(0.25, vp.uiFullScale) -- 646
	local bandW = vp.fullW / scale -- 647
	local bandDesignH = math.max(24, (vp.infoBandY1 - vp.infoBandY0) / scale) -- 648
	local bandH = math.min(bandDesignH, PORTRAIT_BAND_DESIGN_H) -- 650
	local bandPx = bandH * scale -- 651
	local bandY0 = vp.infoBandY0 + math.max( -- 652
		0, -- 652
		math.floor((vp.infoBandY1 - vp.infoBandY0 - bandPx) * 0.5 + 0.5) -- 652
	) -- 652
	self.bandRoot.visible = true -- 653
	self.bandRoot.position = Vec2(0, bandY0) -- 654
	self.bandRoot.scaleX = scale -- 655
	self.bandRoot.scaleY = scale -- 656
	self.bandDraw:clear() -- 657
	self.bandInk:clear() -- 658
	self.bandGlow:clear() -- 659
	self.bandArt:beginFrame() -- 660
	self.bandTexts:beginFrame() -- 661
	local safe = {left = vp.safe.left / scale, right = vp.safe.right / scale, top = 0, bottom = 0} -- 662
	self.hud:draw( -- 668
		self.bandDraw, -- 669
		self.bandInk, -- 670
		self.bandArt, -- 671
		self.bandGlow, -- 672
		self.bandTexts, -- 673
		p, -- 674
		self.cam, -- 675
		self.vfx, -- 676
		self.narrative.letterbox, -- 677
		scale, -- 678
		assistHintsEnabled, -- 679
		true, -- 680
		input.inputMode, -- 681
		input.gamepadLayout, -- 682
		safe, -- 683
		input.retryHoldProgress, -- 684
		true, -- 685
		Vec2(0, 0), -- 686
		false, -- 687
		200, -- 688
		true, -- 689
		true, -- 690
		bandW, -- 691
		bandH -- 692
	) -- 692
	self.narrative:drawPortraitBandGuidance( -- 694
		self.bandDraw, -- 695
		self.bandInk, -- 696
		self.bandGlow, -- 697
		self.bandArt, -- 698
		self.bandTexts, -- 699
		p, -- 700
		bandW, -- 701
		bandH, -- 702
		assistHintsEnabled, -- 703
		input.inputMode, -- 704
		input.gamepadLayout, -- 705
		safe -- 706
	) -- 706
	self.narrative:drawPortraitBandDialogue( -- 708
		self.bandDraw, -- 709
		self.bandInk, -- 710
		self.bandGlow, -- 711
		self.bandArt, -- 712
		self.bandTexts, -- 713
		p, -- 714
		bandW, -- 715
		bandH, -- 716
		input.inputMode, -- 717
		input.gamepadLayout, -- 718
		safe -- 719
	) -- 719
	self.bandTexts:endFrame() -- 721
	self.bandArt:endFrame() -- 722
end -- 638
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 726
	local uiScale = math.max( -- 727
		0.25, -- 727
		math.min(w / 1280, h / 720) -- 727
	) -- 727
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 728
end -- 726
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 732
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 732
		return false -- 735
	end -- 735
	local useUiPtr = input.uiInside or input.uiPressed -- 737
	local ____useUiPtr_4 -- 738
	if useUiPtr then -- 738
		____useUiPtr_4 = input.uiInside -- 738
	else -- 738
		____useUiPtr_4 = input.inside -- 738
	end -- 738
	local inside = ____useUiPtr_4 -- 738
	local ____useUiPtr_5 -- 739
	if useUiPtr then -- 739
		____useUiPtr_5 = input.uiPressed -- 739
	else -- 739
		____useUiPtr_5 = input.fire.pressed -- 739
	end -- 739
	local pressed = ____useUiPtr_5 -- 739
	if not inside or not pressed then -- 739
		return false -- 741
	end -- 741
	local uiScale = math.max( -- 743
		0.25, -- 743
		math.min(w / 1280, h / 720) -- 743
	) -- 743
	local rawX = useUiPtr and input.uiX or input.mx -- 744
	local rawY = useUiPtr and input.uiY or input.my -- 745
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 746
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 747
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 748
	return rect.width > 0 and rect:containsPoint(pointer) -- 749
end -- 732
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 753
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 753
		return "none" -- 756
	end -- 756
	local hit = self.hud:getInteractPromptHit() -- 758
	if hit == nil then -- 758
		return "none" -- 760
	end -- 760
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 762
	local ____useUiPtr_6 -- 763
	if useUiPtr then -- 763
		____useUiPtr_6 = input.uiInside -- 763
	else -- 763
		____useUiPtr_6 = input.inside -- 763
	end -- 763
	local inside = ____useUiPtr_6 -- 763
	local ____useUiPtr_7 -- 764
	if useUiPtr then -- 764
		____useUiPtr_7 = input.uiPressed -- 764
	else -- 764
		____useUiPtr_7 = input.fire.pressed -- 764
	end -- 764
	local pressed = ____useUiPtr_7 -- 764
	local ____useUiPtr_8 -- 765
	if useUiPtr then -- 765
		____useUiPtr_8 = input.uiHeld -- 765
	else -- 765
		____useUiPtr_8 = input.fire.held -- 765
	end -- 765
	local held = ____useUiPtr_8 -- 765
	if not inside then -- 765
		return "none" -- 767
	end -- 767
	if hit.mode == "tap" and not pressed then -- 767
		return "none" -- 770
	end -- 770
	if hit.mode == "hold" and not held and not pressed then -- 770
		return "none" -- 773
	end -- 773
	local uiScale = math.max( -- 775
		0.25, -- 775
		math.min(w / 1280, h / 720) -- 775
	) -- 775
	local rawX = useUiPtr and input.uiX or input.mx -- 776
	local rawY = useUiPtr and input.uiY or input.my -- 777
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 778
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 779
end -- 753
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 782
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 783
end -- 782
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 787
	local offers = p:getStoryTalentOffers() -- 788
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 788
		return {} -- 790
	end -- 790
	local uiScale = math.max( -- 792
		0.25, -- 792
		math.min(w / 1280, h / 720) -- 792
	) -- 792
	return self.hud:talentCardRects( -- 793
		w / uiScale, -- 793
		h / uiScale, -- 793
		#offers, -- 793
		touchMode, -- 793
		self.stageVp.safeUi.top -- 793
	) -- 793
end -- 787
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 797
	if not p.escortFailed then -- 797
		return nil -- 799
	end -- 799
	local uiScale = math.max( -- 801
		0.25, -- 801
		math.min(w / 1280, h / 720) -- 801
	) -- 801
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 802
end -- 797
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 806
	if not p.escortFailed then -- 806
		return "" -- 808
	end -- 808
	if input.inputMode == "gamepad" and not input.uiPressed then -- 808
		return "" -- 811
	end -- 811
	local useUiPtr = input.uiInside or input.uiPressed -- 813
	local ____useUiPtr_9 -- 814
	if useUiPtr then -- 814
		____useUiPtr_9 = input.uiInside -- 814
	else -- 814
		____useUiPtr_9 = input.inside -- 814
	end -- 814
	local inside = ____useUiPtr_9 -- 814
	if not inside then -- 814
		return "" -- 816
	end -- 816
	local uiScale = math.max( -- 818
		0.25, -- 818
		math.min(w / 1280, h / 720) -- 818
	) -- 818
	local rawX = useUiPtr and input.uiX or input.mx -- 819
	local rawY = useUiPtr and input.uiY or input.my -- 820
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 821
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 822
	if btns.retry:containsPoint(pointer) then -- 822
		self.roguelikeUi.deathSelected = 0 -- 824
		return "retry" -- 825
	end -- 825
	if btns.title:containsPoint(pointer) then -- 825
		self.roguelikeUi.deathSelected = 1 -- 828
		return "title" -- 829
	end -- 829
	return "" -- 831
end -- 806
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 834
	if kind == "hover" then -- 834
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 836
	elseif kind == "confirm" then -- 836
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 838
	elseif kind == "back" then -- 838
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 840
	elseif kind == "start" then -- 840
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 842
	elseif kind == "pauseOpen" then -- 842
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 844
	elseif kind == "pauseClose" then -- 844
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 846
	elseif kind == "toggle" then -- 846
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 848
	end -- 848
end -- 834
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 853
	self:syncRuntimeHooks() -- 854
	local safeDt = math.min( -- 855
		0.05, -- 855
		math.max(0, dt) -- 855
	) -- 855
	self.time = self.time + safeDt -- 856
	if self.toastTimer > 0 then -- 856
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 858
	end -- 858
	if self.screen == "title" and self.boundPlay ~= nil then -- 858
		self.audio:stopRoomTransient() -- 861
		self.boundPlay = nil -- 862
	end -- 862
	self.audio:update(safeDt) -- 864
	self.xiaoman3d:hide() -- 865
	self.atmosphereGrade:clearPostEffect() -- 866
	self.cam.projection = nil -- 867
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 868
	self:setVisible(true) -- 869
	self:clearAll() -- 870
	self.bandRoot.visible = false -- 871
	local fullscreenMenu = self:shouldUseFullscreenUi() -- 872
	local uiScale = 0 -- 873
	local menuW = w -- 874
	local menuH = h -- 875
	local menuSafe = self.stageVp.safeUi -- 876
	if fullscreenMenu then -- 876
		self:useFullscreenTransform(true) -- 878
		uiScale = math.max(0.25, self.stageVp.uiFullScale) -- 879
		menuW = self.stageVp.fullW -- 880
		menuH = self.stageVp.fullH -- 881
		menuSafe = self:fullscreenSafeInsets() -- 882
	else -- 882
		self:useStageTransform() -- 884
		uiScale = self:resizeInterface(w, h) -- 885
	end -- 885
	local act = self.menus:updateAndDrawScreen( -- 887
		dt, -- 888
		self.screen, -- 889
		input, -- 890
		self.stage, -- 891
		self.bgDraw, -- 892
		self.bgGlow, -- 893
		self.backdropArt, -- 894
		self.uiArt, -- 895
		self.uiDraw, -- 896
		self.uiInkDraw, -- 897
		self.uiGlow, -- 898
		self.texts, -- 899
		menuW, -- 900
		menuH, -- 901
		uiScale, -- 902
		menuSafe -- 903
	) -- 903
	if self.screen == "title" then -- 903
		self.sceneFx:drawTitleAtmosphere( -- 906
			self.bgGlow, -- 907
			self.fgGlow, -- 908
			self.backdropArt, -- 909
			self.worldArt, -- 910
			fullscreenMenu and self.stageVp.fullW or w, -- 911
			fullscreenMenu and self.stageVp.fullH or h, -- 912
			self.time -- 913
		) -- 913
	end -- 913
	self:drawToast(menuW / uiScale) -- 916
	self:finishFrame() -- 917
	return act -- 918
end -- 853
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 922
	local offers = p:getStoryTalentOffers() -- 923
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 923
		return false -- 925
	end -- 925
	if input.inputMode == "gamepad" and not input.uiPressed then -- 925
		return false -- 928
	end -- 928
	local useUiPtr = input.uiInside or input.uiPressed -- 930
	local ____useUiPtr_10 -- 931
	if useUiPtr then -- 931
		____useUiPtr_10 = input.uiInside -- 931
	else -- 931
		____useUiPtr_10 = input.inside -- 931
	end -- 931
	local inside = ____useUiPtr_10 -- 931
	if not inside then -- 931
		return false -- 933
	end -- 933
	local uiScale = math.max( -- 935
		0.25, -- 935
		math.min(w / 1280, h / 720) -- 935
	) -- 935
	local uiW = w / uiScale -- 936
	local uiH = h / uiScale -- 937
	local rawX = useUiPtr and input.uiX or input.mx -- 938
	local rawY = useUiPtr and input.uiY or input.my -- 939
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 940
	local boxes = self.hud:talentCardRects( -- 941
		uiW, -- 941
		uiH, -- 941
		#offers, -- 941
		input:isTouchMode(), -- 941
		self.stageVp.safeUi.top -- 941
	) -- 941
	local i = 0 -- 942
	do -- 942
		i = 0 -- 943
		while i < #boxes do -- 943
			if boxes[i + 1]:containsPoint(pointer) then -- 943
				return p:chooseTalent(i) -- 945
			end -- 945
			i = i + 1 -- 943
		end -- 943
	end -- 943
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 949
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 950
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 951
end -- 922
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 956
	self:syncRuntimeHooks() -- 957
	self:setVisible(true) -- 958
	if self.boundPlay ~= p then -- 958
		self:bindPlay(p, w, h) -- 960
	end -- 960
	local pauseFullscreen = p.paused and self:shouldUseFullscreenUi(true) -- 963
	if not pauseFullscreen then -- 963
		self:useStageTransform() -- 965
	end -- 965
	local safeDt = math.min( -- 967
		0.05, -- 967
		math.max(0.001, dt) -- 967
	) -- 967
	if self.toastTimer > 0 then -- 967
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 969
	end -- 969
	self.audio:setPaused(p.paused) -- 971
	self.audio:setCameraRef( -- 972
		self.cam.x, -- 972
		w / math.max(0.25, self.cam.ppu) -- 972
	) -- 972
	self.audio:update(safeDt) -- 973
	local ev -- 975
	local worldDt = 0 -- 976
	local uiDt = 0 -- 977
	if not p.paused then -- 977
		ev = self.adapter:sample(p) -- 981
		local ____ev_shotFired_11 -- 982
		if ev.shotFired then -- 982
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 982
		else -- 982
			____ev_shotFired_11 = nil -- 982
		end -- 982
		local shotMuzzle = ____ev_shotFired_11 -- 982
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 983
		self.audio:ingestEvents(ev, p) -- 984
		if ev.playerHit then -- 984
			input:vibrate(0.036) -- 986
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 986
			input:vibrate(0.024) -- 988
		elseif ev.coverDeflect then -- 988
			input:vibrate(0.018) -- 990
		elseif ev.knockPulse then -- 990
			input:vibrate(0.014) -- 992
		end -- 992
	else -- 992
		ev = self.adapter:emptyFrame(p) -- 996
		self.narrative.wipeT = 0 -- 997
	end -- 997
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 1000
	if not p.paused then -- 1000
		local clampedScale = math.max( -- 1002
			0, -- 1002
			math.min(2, view.timeScale) -- 1002
		) -- 1002
		uiDt = safeDt -- 1003
		worldDt = safeDt * clampedScale -- 1004
	end -- 1004
	local uiScale = self:resizeInterface(w, h) -- 1007
	local uiW = w / uiScale -- 1008
	local uiH = h / uiScale -- 1009
	local ctx = { -- 1011
		p = p, -- 1012
		view = view, -- 1013
		events = ev, -- 1014
		input = input, -- 1015
		cam = self.cam, -- 1016
		audio = self.audio, -- 1017
		assets = self.worldArt, -- 1018
		backdropArt = self.backdropArt, -- 1019
		worldArt = self.worldArt, -- 1020
		uiArt = self.uiArt, -- 1021
		uiMask = self.uiMask, -- 1022
		dioramaBg = self.dioramaBg, -- 1023
		dioramaWorld = self.dioramaWorld, -- 1024
		dioramaFg = self.dioramaFg, -- 1025
		texts = self.texts, -- 1026
		worldDt = worldDt, -- 1027
		uiDt = uiDt, -- 1028
		w = w, -- 1029
		h = h, -- 1030
		uiW = uiW, -- 1031
		uiH = uiH, -- 1032
		uiScale = uiScale, -- 1033
		safeUi = self.stageVp.safeUi, -- 1034
		paused = p.paused -- 1035
	} -- 1035
	local i = 0 -- 1039
	do -- 1039
		i = 0 -- 1040
		while i < #self.plugins do -- 1040
			local pl = self.plugins[i + 1] -- 1041
			if pl.update ~= nil then -- 1041
				pl:update(ctx) -- 1043
			end -- 1043
			i = i + 1 -- 1040
		end -- 1040
	end -- 1040
	self.roguelikeUi:update(ctx) -- 1046
	if not p.paused then -- 1046
		self.time = self.time + worldDt -- 1049
		self.cam:update(worldDt, p, w, h) -- 1050
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 1051
		self.audio:setCameraRef( -- 1052
			self.cam.x, -- 1052
			w / math.max(0.25, self.cam.ppu) -- 1052
		) -- 1052
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 1053
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 1054
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 1055
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 1056
		if view.visualMode == "pixel" then -- 1056
			self.sceneFx:update(worldDt, p, self.cam) -- 1058
		end -- 1058
		self.vfx:update( -- 1060
			worldDt, -- 1060
			themeOf(p.room.key).ambient -- 1060
		) -- 1060
		self.hud:update(safeDt, p) -- 1061
		self.narrative:update( -- 1062
			safeDt, -- 1062
			p, -- 1062
			ev, -- 1062
			input.frameInteractPressed, -- 1062
			self.audio -- 1062
		) -- 1062
	else -- 1062
		self.cam:update(0, p, w, h) -- 1064
	end -- 1064
	self:clearAll() -- 1067
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 1069
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 1070
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 1071
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 1072
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 1073
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 1075
	if p.room.key == "outside" then -- 1075
		local beatTriggered = __TS__ArraySome( -- 1077
			ev.storyBeats, -- 1077
			function(____, b) return b.beat == "red_cart_memory" end -- 1077
		) -- 1077
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 1077
			self.outsideMemory3dDone = true -- 1079
			self.outsideMemory3dTimer = 0 -- 1080
		end -- 1080
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 1080
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 1083
			if self.outsideMemory3dTimer >= 1.85 then -- 1083
				self.outsideMemory3dTimer = -1 -- 1085
			end -- 1085
		end -- 1085
	else -- 1085
		self.outsideMemory3dTimer = -1 -- 1089
		self.outsideMemory3dDone = false -- 1090
	end -- 1090
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 1092
		0, -- 1093
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 1093
	) or rawClothMem -- 1093
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 1096
	local ____temp_12 -- 1104
	if towerLive ~= nil then -- 1104
		____temp_12 = towerLive.active -- 1104
	else -- 1104
		____temp_12 = false -- 1104
	end -- 1104
	local ____temp_20 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 1103
	local ____temp_13 -- 1110
	if gateDbg ~= nil then -- 1110
		____temp_13 = gateDbg.active -- 1110
	else -- 1110
		____temp_13 = false -- 1110
	end -- 1110
	local ____temp_15 = gateDbg ~= nil and gateDbg.morph or 0 -- 1111
	local ____temp_16 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 1112
	local ____temp_17 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 1113
	local ____temp_18 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 1114
	local ____temp_19 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 1115
	local ____temp_14 -- 1116
	if gateDbg ~= nil then -- 1116
		____temp_14 = gateDbg.behindGateSilent -- 1116
	else -- 1116
		____temp_14 = false -- 1116
	end -- 1116
	local camCue = {tower = ____temp_20, gate = { -- 1102
		active = ____temp_13, -- 1110
		morph = ____temp_15, -- 1111
		effectiveMorph = ____temp_16, -- 1112
		countTick = ____temp_17, -- 1113
		reunionPixelReturn = ____temp_18, -- 1114
		behindGateImpulse = ____temp_19, -- 1115
		behindGateSilent = ____temp_14 -- 1116
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 1116
	if use3D then -- 1116
		self.xiaoman3d:render( -- 1124
			p, -- 1124
			self.cam, -- 1124
			self.actors, -- 1124
			worldDt, -- 1124
			w, -- 1124
			h, -- 1124
			self.stageVp, -- 1124
			self.worldOverlayDraw, -- 1124
			camCue -- 1124
		) -- 1124
	else -- 1124
		self.xiaoman3d:hide() -- 1126
		self.cam.projection = nil -- 1127
		local backdropHandled = false -- 1130
		if view.visualMode == "pixel" and self.worldFacade:supports(p.room.key) then -- 1130
			backdropHandled = self.worldFacade:drawBackdrop( -- 1132
				self.bgDraw, -- 1132
				self.bgGlow, -- 1132
				self.backdropArt, -- 1132
				p, -- 1132
				self.cam, -- 1132
				self.time -- 1132
			) -- 1132
		end -- 1132
		if not backdropHandled then -- 1132
			do -- 1132
				i = 0 -- 1135
				while i < #self.plugins do -- 1135
					local pl = self.plugins[i + 1] -- 1136
					if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 1136
						backdropHandled = true -- 1138
					end -- 1138
					i = i + 1 -- 1135
				end -- 1135
			end -- 1135
		end -- 1135
		if not backdropHandled then -- 1135
			self.stage:drawBackdrop( -- 1143
				self.bgDraw, -- 1143
				self.bgGlow, -- 1143
				self.backdropArt, -- 1143
				p, -- 1143
				self.cam, -- 1143
				self.time -- 1143
			) -- 1143
		end -- 1143
		if view.visualMode == "pixel" then -- 1143
			self.escortWorld:drawBackdropOverlay( -- 1146
				self.bgDraw, -- 1146
				self.bgGlow, -- 1146
				self.backdropArt, -- 1146
				p, -- 1146
				self.cam, -- 1146
				self.time, -- 1146
				self.escortTowerDraw -- 1146
			) -- 1146
			self.sceneFx:drawBackdropFx( -- 1147
				self.bgDraw, -- 1147
				self.bgGlow, -- 1147
				self.backdropArt, -- 1147
				p, -- 1147
				self.cam -- 1147
			) -- 1147
		end -- 1147
		local worldHandled = false -- 1151
		do -- 1151
			i = 0 -- 1152
			while i < #self.plugins do -- 1152
				local pl = self.plugins[i + 1] -- 1153
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1153
					worldHandled = true -- 1155
				end -- 1155
				i = i + 1 -- 1152
			end -- 1152
		end -- 1152
		if not worldHandled then -- 1152
			self.stage:drawPlayableWorld( -- 1159
				self.groundDraw, -- 1160
				self.fgGlow, -- 1161
				self.worldArt, -- 1162
				p, -- 1163
				self.cam, -- 1164
				self.time, -- 1165
				self.occlusion, -- 1166
				worldDt, -- 1167
				self.groundArt, -- 1168
				self.fgDraw, -- 1169
				self.worldOverlayDraw -- 1170
			) -- 1170
		end -- 1170
		local propsHandled = false -- 1175
		do -- 1175
			i = 0 -- 1176
			while i < #self.plugins do -- 1176
				local pl = self.plugins[i + 1] -- 1177
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1177
					propsHandled = true -- 1179
				end -- 1179
				i = i + 1 -- 1176
			end -- 1176
		end -- 1176
		if not propsHandled then -- 1176
			self.props:drawAll( -- 1183
				self.fgDraw, -- 1183
				self.fgGlow, -- 1183
				self.worldArt, -- 1183
				p, -- 1183
				self.cam, -- 1183
				self.time, -- 1183
				self.occlusion, -- 1183
				worldDt, -- 1183
				self.groundArt -- 1183
			) -- 1183
		end -- 1183
		if view.visualMode == "pixel" then -- 1183
			self.escortWorld:drawWorldSetpieces( -- 1186
				self.fgDraw, -- 1186
				self.fgGlow, -- 1186
				self.worldArt, -- 1186
				p, -- 1186
				view, -- 1186
				self.cam, -- 1186
				self.time -- 1186
			) -- 1186
			self.sceneFx:drawWorldFx( -- 1187
				self.fgDraw, -- 1187
				self.fgGlow, -- 1187
				self.worldArt, -- 1187
				p, -- 1187
				self.cam -- 1187
			) -- 1187
		end -- 1187
		if view.visualMode ~= "museum" then -- 1187
			local pose -- 1192
			for ____, pl in ipairs(self.plugins) do -- 1193
				if pl.drawPartyPose ~= nil then -- 1193
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1195
					if pose ~= nil then -- 1195
						break -- 1196
					end -- 1196
				end -- 1196
			end -- 1196
			self.actors:drawAll( -- 1199
				self.worldOverlayDraw, -- 1199
				self.fgGlow, -- 1199
				self.worldArt, -- 1199
				p, -- 1199
				self.cam, -- 1199
				pose -- 1199
			) -- 1199
		end -- 1199
		do -- 1199
			i = 0 -- 1201
			while i < #self.plugins do -- 1201
				local pl = self.plugins[i + 1] -- 1202
				if pl.drawActorsOverlay ~= nil then -- 1202
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1204
				end -- 1204
				i = i + 1 -- 1201
			end -- 1201
		end -- 1201
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 1207
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 1210
		if view.visualMode == "pixel" then -- 1210
			self.worldFacade:drawInteriorCutaways( -- 1214
				self.worldOverlayDraw, -- 1214
				self.worldArt, -- 1214
				p, -- 1214
				self.cam, -- 1214
				worldDt -- 1214
			) -- 1214
			self.stage:drawForegroundFraming( -- 1215
				self.worldOverlayDraw, -- 1215
				w, -- 1215
				h, -- 1215
				p, -- 1215
				self.cam -- 1215
			) -- 1215
			self.escortWorld:drawForegroundFraming( -- 1216
				self.worldOverlayDraw, -- 1216
				self.fgGlow, -- 1216
				self.worldArt, -- 1216
				p, -- 1216
				self.cam, -- 1216
				self.time -- 1216
			) -- 1216
			self.sceneFx:drawForegroundWeather( -- 1217
				self.fgGlow, -- 1217
				p, -- 1217
				self.cam, -- 1217
				w, -- 1217
				h -- 1217
			) -- 1217
		end -- 1217
	end -- 1217
	self.atmosphereGrade:update( -- 1220
		worldDt, -- 1220
		p, -- 1220
		view, -- 1220
		use3D, -- 1220
		camCue -- 1220
	) -- 1220
	self.atmosphereGrade:drawOverlay( -- 1221
		self.worldOverlayDraw, -- 1221
		self.fgGlow, -- 1221
		p, -- 1221
		view, -- 1221
		w, -- 1221
		h, -- 1221
		use3D, -- 1221
		camCue -- 1221
	) -- 1221
	self.vfx:drawScreenVfx( -- 1222
		self.fgGlow, -- 1222
		w, -- 1222
		h, -- 1222
		p.room.key, -- 1222
		not use3D and view.visualMode ~= "pixel" -- 1222
	) -- 1222
	local action = {type = "none"} -- 1225
	if p.paused then -- 1225
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 1227
		if pauseFullscreen then -- 1227
			self:useFullscreenTransform(false) -- 1232
		end -- 1232
		local pauseScale = pauseFullscreen and math.max(0.25, self.stageVp.uiFullScale) or uiScale -- 1234
		local pauseW = pauseFullscreen and self.stageVp.uiFullW or uiW -- 1235
		local pauseH = pauseFullscreen and self.stageVp.uiFullH or uiH -- 1236
		local pauseSafe = pauseFullscreen and self:fullscreenSafeInsets() or self.stageVp.safeUi -- 1237
		action = self.menus:updateAndDrawPause( -- 1238
			safeDt, -- 1239
			input, -- 1240
			self.uiDraw, -- 1241
			self.uiInkDraw, -- 1242
			self.uiArt, -- 1243
			self.uiGlow, -- 1244
			self.texts, -- 1245
			pauseW, -- 1246
			pauseH, -- 1247
			pauseScale, -- 1248
			view.assistHintsEnabled, -- 1249
			function() -- 1250
				local next = self.contract:toggleAssistHints() -- 1251
				input.settings.assistHints = next -- 1252
				saveControlSettings(input.settings) -- 1253
			end, -- 1250
			pauseSafe, -- 1255
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1256
			view.roguelike.active, -- 1257
			function() -- 1258
				self.roguelikeUi:openLedger() -- 1259
			end, -- 1258
			canSaveCurrent, -- 1261
			p.room.key == "tutorial" -- 1262
		) -- 1262
	else -- 1262
		local cutsceneHandled = false -- 1266
		do -- 1266
			i = 0 -- 1267
			while i < #self.plugins do -- 1267
				local pl = self.plugins[i + 1] -- 1268
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1268
					self.uiDraw, -- 1270
					self.uiInkDraw, -- 1270
					self.uiArt, -- 1270
					self.uiGlow, -- 1270
					ctx -- 1270
				) then -- 1270
					cutsceneHandled = true -- 1271
				end -- 1271
				i = i + 1 -- 1267
			end -- 1267
		end -- 1267
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1275
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive() -- 1276
		if storyDlgActive and input.uiPressed then -- 1276
			p:advanceStoryDialog() -- 1278
			input.uiPressed = false -- 1279
			input.fire.pressed = false -- 1280
		end -- 1280
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1282
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1283
		local portraitBand = self.stageVp.isPortrait and self.stageVp.portraitUi -- 1284
		local bandActive = portraitBand and self.narrative.letterbox < 0.55 -- 1285
		if not cutsceneHandled and not roguelikeModal then -- 1285
			local ____touchOverlayVisible_21 -- 1287
			if touchOverlayVisible then -- 1287
				____touchOverlayVisible_21 = input:getTouchPauseAvoidUi() -- 1287
			else -- 1287
				____touchOverlayVisible_21 = 0 -- 1287
			end -- 1287
			local touchPauseAvoidUi = ____touchOverlayVisible_21 -- 1287
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1288
			local ____useHudPtr_22 -- 1289
			if useHudPtr then -- 1289
				____useHudPtr_22 = input.uiInside -- 1289
			else -- 1289
				____useHudPtr_22 = input.inside -- 1289
			end -- 1289
			local hudPtrInside = ____useHudPtr_22 -- 1289
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1290
			if not storyDlgActive then -- 1290
				self.hud:draw( -- 1292
					self.uiDraw, -- 1293
					self.uiInkDraw, -- 1294
					self.uiArt, -- 1295
					self.uiGlow, -- 1296
					self.texts, -- 1297
					p, -- 1298
					self.cam, -- 1299
					self.vfx, -- 1300
					self.narrative.letterbox, -- 1301
					uiScale, -- 1302
					view.assistHintsEnabled, -- 1303
					true, -- 1304
					input.inputMode, -- 1305
					input.gamepadLayout, -- 1306
					self.stageVp.safeUi, -- 1307
					input.retryHoldProgress, -- 1308
					touchOverlayVisible, -- 1309
					hudPtr, -- 1310
					hudPtrInside, -- 1311
					touchPauseAvoidUi, -- 1312
					not portraitBand -- 1312
				) -- 1312
			end -- 1312
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1312
				local wpAlpha = math.max( -- 1322
					0, -- 1322
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1322
				) -- 1322
				self.waypoints:draw( -- 1323
					safeDt, -- 1324
					self.uiDraw, -- 1325
					self.uiInkDraw, -- 1326
					self.uiArt, -- 1327
					self.uiGlow, -- 1328
					self.texts, -- 1329
					p, -- 1330
					self.cam, -- 1331
					guideState.waypoints, -- 1332
					uiW, -- 1333
					uiH, -- 1334
					uiScale, -- 1335
					input.inputMode, -- 1336
					self.stageVp.safeUi, -- 1337
					touchOverlayVisible, -- 1338
					self.hud:hasActiveWorldPrompt(), -- 1339
					wpAlpha -- 1340
				) -- 1340
			end -- 1340
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1343
			local savedBannerT = self.narrative.bannerT -- 1344
			if suppressBanner then -- 1344
				self.narrative.bannerT = 0 -- 1346
			end -- 1346
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1348
			self.narrative:draw( -- 1349
				self.uiDraw, -- 1350
				self.uiInkDraw, -- 1351
				self.uiGlow, -- 1352
				self.uiArt, -- 1353
				self.texts, -- 1354
				p, -- 1355
				uiW, -- 1356
				uiH, -- 1357
				view.assistHintsEnabled, -- 1358
				input.inputMode, -- 1359
				input.gamepadLayout, -- 1360
				self.stageVp.safeUi, -- 1361
				self.cam, -- 1362
				uiScale, -- 1363
				self.hud:getInteractPromptHit() ~= nil, -- 1364
				use3D, -- 1365
				hasRouteTrackTop, -- 1366
				guideState, -- 1367
				bandActive -- 1368
			) -- 1368
			if suppressBanner then -- 1368
				self.narrative.bannerT = savedBannerT -- 1371
			end -- 1371
		elseif cutsceneHandled then -- 1371
			if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1371
				self.waypoints:draw( -- 1376
					safeDt, -- 1377
					self.uiDraw, -- 1378
					self.uiInkDraw, -- 1379
					self.uiArt, -- 1380
					self.uiGlow, -- 1381
					self.texts, -- 1382
					p, -- 1383
					self.cam, -- 1384
					guideState.waypoints, -- 1385
					uiW, -- 1386
					uiH, -- 1387
					uiScale, -- 1388
					input.inputMode, -- 1389
					self.stageVp.safeUi, -- 1390
					touchOverlayVisible, -- 1391
					false, -- 1392
					0.96 -- 1393
				) -- 1393
				self.narrative:drawPrologueEscapeGuide( -- 1395
					self.uiDraw, -- 1396
					self.uiInkDraw, -- 1397
					self.uiGlow, -- 1398
					self.uiArt, -- 1399
					self.texts, -- 1400
					p, -- 1401
					uiW, -- 1402
					uiH, -- 1403
					input.inputMode, -- 1404
					input.gamepadLayout, -- 1405
					self.stageVp.safeUi, -- 1406
					guideState -- 1407
				) -- 1407
			end -- 1407
			self.narrative:drawCutsceneDialogue( -- 1411
				self.uiDraw, -- 1412
				self.uiInkDraw, -- 1413
				self.uiArt, -- 1414
				self.texts, -- 1415
				p, -- 1416
				uiW, -- 1417
				uiH, -- 1418
				self.stageVp.safeUi, -- 1419
				self.uiGlow -- 1420
			) -- 1420
		end -- 1420
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1424
		do -- 1424
			i = 0 -- 1425
			while i < #self.plugins do -- 1425
				local pl = self.plugins[i + 1] -- 1426
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1426
					self.uiDraw, -- 1428
					self.uiInkDraw, -- 1428
					self.uiArt, -- 1428
					self.uiGlow, -- 1428
					ctx -- 1428
				) then -- 1428
					suppressReticle = true -- 1429
				end -- 1429
				i = i + 1 -- 1425
			end -- 1425
		end -- 1425
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1425
			self.uiDraw, -- 1433
			self.uiInkDraw, -- 1433
			self.uiArt, -- 1433
			self.uiGlow, -- 1433
			ctx -- 1433
		) then -- 1433
			suppressReticle = true -- 1434
		end -- 1434
		local ____temp_26 = not suppressReticle -- 1436
		if ____temp_26 then -- 1436
			local ____temp_25 = p.room.key == "tutorial" -- 1436
			if ____temp_25 then -- 1436
				local ____opt_23 = p.tutorialGuide -- 1436
				____temp_25 = (____opt_23 and ____opt_23.completed) == true -- 1436
			end -- 1436
			____temp_26 = not ____temp_25 -- 1436
		end -- 1436
		if ____temp_26 then -- 1436
			self.hud:drawReticleOverlay( -- 1437
				self.uiInkDraw, -- 1438
				self.uiArt, -- 1439
				self.uiGlow, -- 1440
				p, -- 1441
				self.cam, -- 1442
				self.vfx, -- 1443
				self.narrative.letterbox, -- 1444
				uiScale, -- 1445
				input:isTouchMode() -- 1446
			) -- 1446
		end -- 1446
		if p.room.key == "tutorial" then -- 1446
			action = self:drawTutorialStageUi( -- 1452
				p, -- 1452
				input, -- 1452
				uiW, -- 1452
				uiH, -- 1452
				uiScale, -- 1452
				touchOverlayVisible -- 1452
			) -- 1452
		else -- 1452
			self:updateAndDrawJitTip( -- 1455
				p, -- 1456
				input, -- 1457
				uiDt, -- 1458
				uiW, -- 1459
				uiH, -- 1460
				uiScale, -- 1461
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1462
			) -- 1462
		end -- 1462
		if view.isRehearsal then -- 1462
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1468
			drawSilkVeil( -- 1469
				self.uiDraw, -- 1469
				self.uiArt, -- 1469
				"rehearsal_tag_veil", -- 1469
				uiW * 0.5, -- 1469
				uiH - 22 - self.stageVp.safeUi.top, -- 1469
				168, -- 1469
				26, -- 1469
				PALETTE.inkWarm, -- 1469
				0.74, -- 1469
				8 -- 1469
			) -- 1469
			self.texts:put( -- 1470
				"xs", -- 1470
				badgeText, -- 1470
				uiW * 0.5, -- 1470
				uiH - 22 - self.stageVp.safeUi.top, -- 1470
				toColor(PALETTE.amberCore), -- 1470
				0.5, -- 1470
				0.5, -- 1470
				"Center", -- 1470
				1.2, -- 1470
				0.92, -- 1470
				0.08 -- 1470
			) -- 1470
		end -- 1470
	end -- 1470
	self:renderPortraitBand(p, input, view.assistHintsEnabled, action.type == "none") -- 1474
	self:drawToast(pauseFullscreen and self.stageVp.uiFullW or uiW) -- 1475
	self:finishFrame() -- 1476
	return action -- 1477
end -- 956
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1481
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1489
	local ____useUiPtr_27 -- 1490
	if useUiPtr then -- 1490
		____useUiPtr_27 = input.uiInside -- 1490
	else -- 1490
		____useUiPtr_27 = input.inside -- 1490
	end -- 1490
	local ptrInside = ____useUiPtr_27 -- 1490
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1491
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1492
	local ____opt_28 = p.tutorialGuide -- 1492
	if (____opt_28 and ____opt_28.completed) == true then -- 1492
		local dlgW = math.min(580, uiW - 96) -- 1496
		local dlgH = 264 -- 1497
		local dlgX = (uiW - dlgW) * 0.5 -- 1498
		local dlgY = (uiH - dlgH) * 0.5 -- 1499
		local btnW = 204 -- 1500
		local btnH = 42 -- 1501
		local btnGap = 28 -- 1502
		local btnY = dlgY + 34 -- 1503
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1504
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1505
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1506
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1507
		if input.navLeft or input.navPrevTab then -- 1507
			self.tutorialDoneSel = 0 -- 1510
		elseif input.navRight or input.navNextTab then -- 1510
			self.tutorialDoneSel = 1 -- 1512
		elseif hit0 then -- 1512
			self.tutorialDoneSel = 0 -- 1514
		elseif hit1 then -- 1514
			self.tutorialDoneSel = 1 -- 1516
		end -- 1516
		self.uiDraw:drawRect( -- 1519
			Rect(0, 0, uiW, uiH), -- 1519
			Color(7, 10, 16, 178) -- 1519
		) -- 1519
		self.uiDraw:drawRect( -- 1520
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1520
			Color(14, 18, 28, 246) -- 1520
		) -- 1520
		drawFiligreeCorners( -- 1521
			self.uiInkDraw, -- 1521
			self.uiArt, -- 1521
			"tut_done_frame", -- 1521
			dlgX, -- 1521
			dlgY, -- 1521
			dlgW, -- 1521
			dlgH, -- 1521
			PALETTE.amberCore, -- 1521
			0.88, -- 1521
			28, -- 1521
			true, -- 1521
			5 -- 1521
		) -- 1521
		self.texts:put( -- 1522
			"lg", -- 1522
			"初演成器 · 准备启程", -- 1522
			uiW * 0.5, -- 1522
			dlgY + dlgH - 42, -- 1522
			toColor(PALETTE.textBright), -- 1522
			0.5, -- 1522
			0.5, -- 1522
			"Center", -- 1522
			3, -- 1522
			0.98, -- 1522
			0.1 -- 1522
		) -- 1522
		drawHairline( -- 1523
			self.uiInkDraw, -- 1523
			self.uiArt, -- 1523
			"tut_done_div", -- 1523
			uiW * 0.5, -- 1523
			dlgY + dlgH - 70, -- 1523
			dlgW - 88, -- 1523
			PALETTE.silkDim, -- 1523
			0.58, -- 1523
			true, -- 1523
			4 -- 1523
		) -- 1523
		self.texts:put( -- 1524
			"sm", -- 1524
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1524
			uiW * 0.5, -- 1524
			dlgY + dlgH - 106, -- 1524
			toColor(PALETTE.amberCore), -- 1524
			0.5, -- 1524
			0.5, -- 1524
			"Center", -- 1524
			0.8, -- 1524
			0.96, -- 1524
			0.08 -- 1524
		) -- 1524
		self.texts:put( -- 1525
			"xs", -- 1525
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1525
			uiW * 0.5, -- 1525
			dlgY + dlgH - 134, -- 1525
			toColor(PALETTE.textMid), -- 1525
			0.5, -- 1525
			0.5, -- 1525
			"Center", -- 1525
			0.4, -- 1525
			0.9, -- 1525
			0.08 -- 1525
		) -- 1525
		local function drawBtn(box, label, selected, primary) -- 1527
			if selected and primary then -- 1527
				fillRadialGlow( -- 1529
					self.uiGlow, -- 1529
					box.x + box.width * 0.5, -- 1529
					box.y + box.height * 0.5, -- 1529
					box.width * 0.55, -- 1529
					28, -- 1529
					toColor(PALETTE.rouge, 54), -- 1529
					Color(182, 58, 56, 0), -- 1529
					12 -- 1529
				) -- 1529
			end -- 1529
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1531
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1534
			self.uiInkDraw:drawRect( -- 1535
				box, -- 1535
				fill, -- 1535
				selected and 1.3 or 0.9, -- 1535
				toColor(bd, selected and 238 or 145) -- 1535
			) -- 1535
			self.texts:put( -- 1536
				"sm", -- 1536
				label, -- 1536
				box.x + box.width * 0.5, -- 1536
				box.y + box.height * 0.5, -- 1536
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1536
				0.5, -- 1536
				0.5, -- 1536
				"Center", -- 1536
				1.4, -- 1536
				selected and 1 or 0.86, -- 1536
				0.08 -- 1536
			) -- 1536
		end -- 1527
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1538
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1539
		if input.navBack or input.uiRightPressed then -- 1539
			self:playMenuUiSound("back") -- 1542
			return {type = "toTitle"} -- 1543
		end -- 1543
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1543
			input.fire.pressed = false -- 1546
			input.uiPressed = false -- 1547
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1548
			self:playMenuUiSound(goStart and "start" or "back") -- 1549
			return {type = goStart and "start" or "toTitle"} -- 1550
		end -- 1550
		return {type = "none"} -- 1552
	end -- 1552
	local safe = self.stageVp.safeUi -- 1556
	local btnW = 78 -- 1557
	local btnH = 26 -- 1558
	local gap = 8 -- 1559
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1560
	local rightEdge = uiW - 32 - safe.right -- 1561
	local skipBox = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH) -- 1562
	local resetBox = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1563
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1564
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1565
	self.uiDraw:drawRect( -- 1567
		resetBox, -- 1567
		Color(14, 18, 28, resetHover and 228 or 178), -- 1567
		0.9, -- 1567
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1567
	) -- 1567
	self.texts:put( -- 1568
		"xs", -- 1568
		"重练本节", -- 1568
		resetBox.x + btnW * 0.5, -- 1568
		topY, -- 1568
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1568
		0.5, -- 1568
		0.5, -- 1568
		"Center", -- 1568
		0.4, -- 1568
		0.94, -- 1568
		0.08 -- 1568
	) -- 1568
	self.uiDraw:drawRect( -- 1570
		skipBox, -- 1570
		Color(24, 18, 22, skipHover and 232 or 184), -- 1570
		0.9, -- 1570
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1570
	) -- 1570
	self.texts:put( -- 1571
		"xs", -- 1571
		"跳过本节", -- 1571
		skipBox.x + btnW * 0.5, -- 1571
		topY, -- 1571
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1571
		0.5, -- 1571
		0.5, -- 1571
		"Center", -- 1571
		0.4, -- 1571
		0.96, -- 1571
		0.08 -- 1571
	) -- 1571
	if clicked and resetHover then -- 1571
		input.fire.pressed = false -- 1574
		input.fire.held = false -- 1575
		input.uiPressed = false -- 1576
		self:playMenuUiSound("toggle") -- 1577
		return {type = "tutorialResetStep"} -- 1578
	end -- 1578
	if clicked and skipHover then -- 1578
		input.fire.pressed = false -- 1581
		input.fire.held = false -- 1582
		input.uiPressed = false -- 1583
		self:playMenuUiSound("confirm") -- 1584
		return {type = "tutorialSkipStep"} -- 1585
	end -- 1585
	return {type = "none"} -- 1587
end -- 1481
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1591
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1591
		input.settings.reloadTipSeen = true -- 1602
		saveControlSettings(input.settings) -- 1603
		if self.jitTip.activeKind == "reload" then -- 1603
			self.jitTip:dismiss() -- 1605
		end -- 1605
	end -- 1605
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1605
		input.settings.craftTipSeen = true -- 1609
		saveControlSettings(input.settings) -- 1610
		if self.jitTip.activeKind == "craft" then -- 1610
			self.jitTip:dismiss() -- 1612
		end -- 1612
	end -- 1612
	if not input.settings.assistHints then -- 1612
		self.jitTip:dismiss() -- 1617
		return -- 1618
	end -- 1618
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1618
		return -- 1622
	end -- 1622
	if self.jitTip.activeKind == nil then -- 1622
		local ____opt_30 = p.room.campaign -- 1622
		if (____opt_30 and ____opt_30.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1622
			self.jitTip:show("reload") -- 1627
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1627
			self.jitTip:show("craft") -- 1629
		end -- 1629
	end -- 1629
	local kind = self.jitTip.activeKind -- 1633
	if kind == nil then -- 1633
		return -- 1634
	end -- 1634
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1636
	local ____useUiPtr_32 -- 1637
	if useUiPtr then -- 1637
		____useUiPtr_32 = input.uiInside -- 1637
	else -- 1637
		____useUiPtr_32 = input.inside -- 1637
	end -- 1637
	local ptrInside = ____useUiPtr_32 -- 1637
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1638
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1639
	local res = self.jitTip:updateAndDraw( -- 1641
		{ -- 1642
			dt = uiDt, -- 1643
			inside = ptrInside, -- 1644
			pointer = ptr, -- 1645
			click = clicked, -- 1646
			mode = input.inputMode, -- 1647
			layout = input.settings.gamepadLayout, -- 1648
			safe = self.stageVp.safeUi -- 1649
		}, -- 1649
		self.uiDraw, -- 1651
		self.uiInkDraw, -- 1652
		self.uiArt, -- 1653
		self.uiGlow, -- 1654
		self.texts, -- 1655
		uiW, -- 1656
		uiH, -- 1657
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1658
	) -- 1658
	if res == "dismissed" then -- 1658
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1658
			input.settings.reloadTipSeen = true -- 1663
			saveControlSettings(input.settings) -- 1664
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1664
			input.settings.craftTipSeen = true -- 1666
			saveControlSettings(input.settings) -- 1667
		end -- 1667
		if clicked then -- 1667
			input.fire.pressed = false -- 1670
			input.uiPressed = false -- 1671
		end -- 1671
	elseif res == "consumed" and clicked then -- 1671
		input.fire.pressed = false -- 1674
		input.uiPressed = false -- 1675
	end -- 1675
end -- 1591
return ____exports -- 1591
