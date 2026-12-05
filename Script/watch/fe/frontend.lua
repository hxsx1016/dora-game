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
local computeJitTipCloseRect = ____tutorial_book.computeJitTipCloseRect -- 41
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
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 836
	elseif kind == "confirm" then -- 836
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.ogg", 0.72, 0.05) -- 838
	elseif kind == "back" then -- 838
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 840
	elseif kind == "start" then -- 840
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.ogg", 0.82, 0.08) -- 842
	elseif kind == "pauseOpen" then -- 842
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 844
	elseif kind == "pauseClose" then -- 844
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.ogg", 0.66, 0.08) -- 846
	elseif kind == "toggle" then -- 846
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.ogg", 0.64, 0.04) -- 848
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
	self.audio:noteFrameHealth(false) -- 865
	self.xiaoman3d:hide() -- 866
	self.atmosphereGrade:clearPostEffect() -- 867
	self.cam.projection = nil -- 868
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 869
	self:setVisible(true) -- 870
	self:clearAll() -- 871
	self.bandRoot.visible = false -- 872
	local fullscreenMenu = self:shouldUseFullscreenUi() -- 873
	local uiScale = 0 -- 874
	local menuW = w -- 875
	local menuH = h -- 876
	local menuSafe = self.stageVp.safeUi -- 877
	if fullscreenMenu then -- 877
		self:useFullscreenTransform(true) -- 879
		uiScale = math.max(0.25, self.stageVp.uiFullScale) -- 880
		menuW = self.stageVp.fullW -- 881
		menuH = self.stageVp.fullH -- 882
		menuSafe = self:fullscreenSafeInsets() -- 883
	else -- 883
		self:useStageTransform() -- 885
		uiScale = self:resizeInterface(w, h) -- 886
	end -- 886
	local act = self.menus:updateAndDrawScreen( -- 888
		dt, -- 889
		self.screen, -- 890
		input, -- 891
		self.stage, -- 892
		self.bgDraw, -- 893
		self.bgGlow, -- 894
		self.backdropArt, -- 895
		self.uiArt, -- 896
		self.uiDraw, -- 897
		self.uiInkDraw, -- 898
		self.uiGlow, -- 899
		self.texts, -- 900
		menuW, -- 901
		menuH, -- 902
		uiScale, -- 903
		menuSafe -- 904
	) -- 904
	if self.screen == "title" then -- 904
		self.sceneFx:drawTitleAtmosphere( -- 907
			self.bgGlow, -- 908
			self.fgGlow, -- 909
			self.backdropArt, -- 910
			self.worldArt, -- 911
			fullscreenMenu and self.stageVp.fullW or w, -- 912
			fullscreenMenu and self.stageVp.fullH or h, -- 913
			self.time -- 914
		) -- 914
	end -- 914
	self:drawToast(menuW / uiScale) -- 917
	self:finishFrame() -- 918
	return act -- 919
end -- 853
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 923
	local offers = p:getStoryTalentOffers() -- 924
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 924
		return false -- 926
	end -- 926
	if input.inputMode == "gamepad" and not input.uiPressed then -- 926
		return false -- 929
	end -- 929
	local useUiPtr = input.uiInside or input.uiPressed -- 931
	local ____useUiPtr_10 -- 932
	if useUiPtr then -- 932
		____useUiPtr_10 = input.uiInside -- 932
	else -- 932
		____useUiPtr_10 = input.inside -- 932
	end -- 932
	local inside = ____useUiPtr_10 -- 932
	if not inside then -- 932
		return false -- 934
	end -- 934
	local uiScale = math.max( -- 936
		0.25, -- 936
		math.min(w / 1280, h / 720) -- 936
	) -- 936
	local uiW = w / uiScale -- 937
	local uiH = h / uiScale -- 938
	local rawX = useUiPtr and input.uiX or input.mx -- 939
	local rawY = useUiPtr and input.uiY or input.my -- 940
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 941
	local boxes = self.hud:talentCardRects( -- 942
		uiW, -- 942
		uiH, -- 942
		#offers, -- 942
		input:isTouchMode(), -- 942
		self.stageVp.safeUi.top -- 942
	) -- 942
	local i = 0 -- 943
	do -- 943
		i = 0 -- 944
		while i < #boxes do -- 944
			if boxes[i + 1]:containsPoint(pointer) then -- 944
				return p:chooseTalent(i) -- 946
			end -- 946
			i = i + 1 -- 944
		end -- 944
	end -- 944
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 950
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 951
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 952
end -- 923
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 957
	self:syncRuntimeHooks() -- 958
	self:setVisible(true) -- 959
	if self.boundPlay ~= p then -- 959
		self:bindPlay(p, w, h) -- 961
	end -- 961
	local pauseFullscreen = p.paused and self:shouldUseFullscreenUi(true) -- 964
	if not pauseFullscreen then -- 964
		self:useStageTransform() -- 966
	end -- 966
	local safeDt = math.min( -- 968
		0.05, -- 968
		math.max(0.001, dt) -- 968
	) -- 968
	if self.toastTimer > 0 then -- 968
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 970
	end -- 970
	self.audio:setPaused(p.paused) -- 972
	self.audio:setCameraRef( -- 973
		self.cam.x, -- 973
		w / math.max(0.25, self.cam.ppu) -- 973
	) -- 973
	self.audio:update(safeDt) -- 974
	self.audio:noteFrameHealth(p.paused) -- 975
	local ev -- 977
	local worldDt = 0 -- 978
	local uiDt = 0 -- 979
	if not p.paused then -- 979
		ev = self.adapter:sample(p) -- 983
		local ____ev_shotFired_11 -- 984
		if ev.shotFired then -- 984
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 984
		else -- 984
			____ev_shotFired_11 = nil -- 984
		end -- 984
		local shotMuzzle = ____ev_shotFired_11 -- 984
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 985
		self.audio:ingestEvents(ev, p) -- 986
		if ev.playerHit then -- 986
			input:vibrate(0.036) -- 988
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 988
			input:vibrate(0.024) -- 990
		elseif ev.coverDeflect then -- 990
			input:vibrate(0.018) -- 992
		elseif ev.knockPulse then -- 992
			input:vibrate(0.014) -- 994
		end -- 994
	else -- 994
		ev = self.adapter:emptyFrame(p) -- 998
		self.narrative.wipeT = 0 -- 999
	end -- 999
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 1002
	if not p.paused then -- 1002
		local clampedScale = math.max( -- 1004
			0, -- 1004
			math.min(2, view.timeScale) -- 1004
		) -- 1004
		uiDt = safeDt -- 1005
		worldDt = safeDt * clampedScale -- 1006
	end -- 1006
	local uiScale = self:resizeInterface(w, h) -- 1009
	local uiW = w / uiScale -- 1010
	local uiH = h / uiScale -- 1011
	local ctx = { -- 1013
		p = p, -- 1014
		view = view, -- 1015
		events = ev, -- 1016
		input = input, -- 1017
		cam = self.cam, -- 1018
		audio = self.audio, -- 1019
		assets = self.worldArt, -- 1020
		backdropArt = self.backdropArt, -- 1021
		worldArt = self.worldArt, -- 1022
		uiArt = self.uiArt, -- 1023
		uiMask = self.uiMask, -- 1024
		dioramaBg = self.dioramaBg, -- 1025
		dioramaWorld = self.dioramaWorld, -- 1026
		dioramaFg = self.dioramaFg, -- 1027
		texts = self.texts, -- 1028
		worldDt = worldDt, -- 1029
		uiDt = uiDt, -- 1030
		w = w, -- 1031
		h = h, -- 1032
		uiW = uiW, -- 1033
		uiH = uiH, -- 1034
		uiScale = uiScale, -- 1035
		safeUi = self.stageVp.safeUi, -- 1036
		paused = p.paused -- 1037
	} -- 1037
	local i = 0 -- 1041
	do -- 1041
		i = 0 -- 1042
		while i < #self.plugins do -- 1042
			local pl = self.plugins[i + 1] -- 1043
			if pl.update ~= nil then -- 1043
				pl:update(ctx) -- 1045
			end -- 1045
			i = i + 1 -- 1042
		end -- 1042
	end -- 1042
	self.roguelikeUi:update(ctx) -- 1048
	if not p.paused then -- 1048
		self.time = self.time + worldDt -- 1051
		self.cam:update(worldDt, p, w, h) -- 1052
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 1053
		self.audio:setCameraRef( -- 1054
			self.cam.x, -- 1054
			w / math.max(0.25, self.cam.ppu) -- 1054
		) -- 1054
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 1055
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 1056
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 1057
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 1058
		if view.visualMode == "pixel" then -- 1058
			self.sceneFx:update(worldDt, p, self.cam) -- 1060
		end -- 1060
		self.vfx:update( -- 1062
			worldDt, -- 1062
			themeOf(p.room.key).ambient -- 1062
		) -- 1062
		self.hud:update(safeDt, p) -- 1063
		self.narrative:update( -- 1064
			safeDt, -- 1064
			p, -- 1064
			ev, -- 1064
			input.frameInteractPressed, -- 1064
			self.audio -- 1064
		) -- 1064
	else -- 1064
		self.cam:update(0, p, w, h) -- 1066
	end -- 1066
	self:clearAll() -- 1069
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 1071
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 1072
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 1073
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 1074
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 1075
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 1077
	if p.room.key == "outside" then -- 1077
		local beatTriggered = __TS__ArraySome( -- 1079
			ev.storyBeats, -- 1079
			function(____, b) return b.beat == "red_cart_memory" end -- 1079
		) -- 1079
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 1079
			self.outsideMemory3dDone = true -- 1081
			self.outsideMemory3dTimer = 0 -- 1082
		end -- 1082
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 1082
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 1085
			if self.outsideMemory3dTimer >= 1.85 then -- 1085
				self.outsideMemory3dTimer = -1 -- 1087
			end -- 1087
		end -- 1087
	else -- 1087
		self.outsideMemory3dTimer = -1 -- 1091
		self.outsideMemory3dDone = false -- 1092
	end -- 1092
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 1094
		0, -- 1095
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 1095
	) or rawClothMem -- 1095
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 1098
	local ____temp_12 -- 1106
	if towerLive ~= nil then -- 1106
		____temp_12 = towerLive.active -- 1106
	else -- 1106
		____temp_12 = false -- 1106
	end -- 1106
	local ____temp_20 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 1105
	local ____temp_13 -- 1112
	if gateDbg ~= nil then -- 1112
		____temp_13 = gateDbg.active -- 1112
	else -- 1112
		____temp_13 = false -- 1112
	end -- 1112
	local ____temp_15 = gateDbg ~= nil and gateDbg.morph or 0 -- 1113
	local ____temp_16 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 1114
	local ____temp_17 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 1115
	local ____temp_18 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 1116
	local ____temp_19 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 1117
	local ____temp_14 -- 1118
	if gateDbg ~= nil then -- 1118
		____temp_14 = gateDbg.behindGateSilent -- 1118
	else -- 1118
		____temp_14 = false -- 1118
	end -- 1118
	local camCue = {tower = ____temp_20, gate = { -- 1104
		active = ____temp_13, -- 1112
		morph = ____temp_15, -- 1113
		effectiveMorph = ____temp_16, -- 1114
		countTick = ____temp_17, -- 1115
		reunionPixelReturn = ____temp_18, -- 1116
		behindGateImpulse = ____temp_19, -- 1117
		behindGateSilent = ____temp_14 -- 1118
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 1118
	if use3D then -- 1118
		self.xiaoman3d:render( -- 1126
			p, -- 1126
			self.cam, -- 1126
			self.actors, -- 1126
			worldDt, -- 1126
			w, -- 1126
			h, -- 1126
			self.stageVp, -- 1126
			self.worldOverlayDraw, -- 1126
			camCue -- 1126
		) -- 1126
	else -- 1126
		self.xiaoman3d:hide() -- 1128
		self.cam.projection = nil -- 1129
		local backdropHandled = false -- 1132
		if view.visualMode == "pixel" and self.worldFacade:supports(p.room.key) then -- 1132
			backdropHandled = self.worldFacade:drawBackdrop( -- 1134
				self.bgDraw, -- 1134
				self.bgGlow, -- 1134
				self.backdropArt, -- 1134
				p, -- 1134
				self.cam, -- 1134
				self.time -- 1134
			) -- 1134
		end -- 1134
		if not backdropHandled then -- 1134
			do -- 1134
				i = 0 -- 1137
				while i < #self.plugins do -- 1137
					local pl = self.plugins[i + 1] -- 1138
					if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 1138
						backdropHandled = true -- 1140
					end -- 1140
					i = i + 1 -- 1137
				end -- 1137
			end -- 1137
		end -- 1137
		if not backdropHandled then -- 1137
			self.stage:drawBackdrop( -- 1145
				self.bgDraw, -- 1145
				self.bgGlow, -- 1145
				self.backdropArt, -- 1145
				p, -- 1145
				self.cam, -- 1145
				self.time -- 1145
			) -- 1145
		end -- 1145
		if view.visualMode == "pixel" then -- 1145
			self.escortWorld:drawBackdropOverlay( -- 1148
				self.bgDraw, -- 1148
				self.bgGlow, -- 1148
				self.backdropArt, -- 1148
				p, -- 1148
				self.cam, -- 1148
				self.time, -- 1148
				self.escortTowerDraw -- 1148
			) -- 1148
			self.sceneFx:drawBackdropFx( -- 1149
				self.bgDraw, -- 1149
				self.bgGlow, -- 1149
				self.backdropArt, -- 1149
				p, -- 1149
				self.cam -- 1149
			) -- 1149
		end -- 1149
		local worldHandled = false -- 1153
		do -- 1153
			i = 0 -- 1154
			while i < #self.plugins do -- 1154
				local pl = self.plugins[i + 1] -- 1155
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1155
					worldHandled = true -- 1157
				end -- 1157
				i = i + 1 -- 1154
			end -- 1154
		end -- 1154
		if not worldHandled then -- 1154
			self.stage:drawPlayableWorld( -- 1161
				self.groundDraw, -- 1162
				self.fgGlow, -- 1163
				self.worldArt, -- 1164
				p, -- 1165
				self.cam, -- 1166
				self.time, -- 1167
				self.occlusion, -- 1168
				worldDt, -- 1169
				self.groundArt, -- 1170
				self.fgDraw, -- 1171
				self.worldOverlayDraw -- 1172
			) -- 1172
		end -- 1172
		local propsHandled = false -- 1177
		do -- 1177
			i = 0 -- 1178
			while i < #self.plugins do -- 1178
				local pl = self.plugins[i + 1] -- 1179
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1179
					propsHandled = true -- 1181
				end -- 1181
				i = i + 1 -- 1178
			end -- 1178
		end -- 1178
		if not propsHandled then -- 1178
			self.props:drawAll( -- 1185
				self.fgDraw, -- 1185
				self.fgGlow, -- 1185
				self.worldArt, -- 1185
				p, -- 1185
				self.cam, -- 1185
				self.time, -- 1185
				self.occlusion, -- 1185
				worldDt, -- 1185
				self.groundArt -- 1185
			) -- 1185
		end -- 1185
		if view.visualMode == "pixel" then -- 1185
			self.escortWorld:drawWorldSetpieces( -- 1188
				self.fgDraw, -- 1188
				self.fgGlow, -- 1188
				self.worldArt, -- 1188
				p, -- 1188
				view, -- 1188
				self.cam, -- 1188
				self.time -- 1188
			) -- 1188
			self.sceneFx:drawWorldFx( -- 1189
				self.fgDraw, -- 1189
				self.fgGlow, -- 1189
				self.worldArt, -- 1189
				p, -- 1189
				self.cam -- 1189
			) -- 1189
		end -- 1189
		if view.visualMode ~= "museum" then -- 1189
			local pose -- 1194
			for ____, pl in ipairs(self.plugins) do -- 1195
				if pl.drawPartyPose ~= nil then -- 1195
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1197
					if pose ~= nil then -- 1197
						break -- 1198
					end -- 1198
				end -- 1198
			end -- 1198
			self.actors:drawAll( -- 1201
				self.worldOverlayDraw, -- 1201
				self.fgGlow, -- 1201
				self.worldArt, -- 1201
				p, -- 1201
				self.cam, -- 1201
				pose -- 1201
			) -- 1201
		end -- 1201
		do -- 1201
			i = 0 -- 1203
			while i < #self.plugins do -- 1203
				local pl = self.plugins[i + 1] -- 1204
				if pl.drawActorsOverlay ~= nil then -- 1204
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1206
				end -- 1206
				i = i + 1 -- 1203
			end -- 1203
		end -- 1203
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 1209
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 1212
		if view.visualMode == "pixel" then -- 1212
			self.worldFacade:drawInteriorCutaways( -- 1216
				self.worldOverlayDraw, -- 1216
				self.worldArt, -- 1216
				p, -- 1216
				self.cam, -- 1216
				worldDt -- 1216
			) -- 1216
			self.stage:drawForegroundFraming( -- 1217
				self.worldOverlayDraw, -- 1217
				w, -- 1217
				h, -- 1217
				p, -- 1217
				self.cam -- 1217
			) -- 1217
			self.escortWorld:drawForegroundFraming( -- 1218
				self.worldOverlayDraw, -- 1218
				self.fgGlow, -- 1218
				self.worldArt, -- 1218
				p, -- 1218
				self.cam, -- 1218
				self.time -- 1218
			) -- 1218
			self.sceneFx:drawForegroundWeather( -- 1219
				self.fgGlow, -- 1219
				p, -- 1219
				self.cam, -- 1219
				w, -- 1219
				h -- 1219
			) -- 1219
		end -- 1219
	end -- 1219
	self.atmosphereGrade:update( -- 1222
		worldDt, -- 1222
		p, -- 1222
		view, -- 1222
		use3D, -- 1222
		camCue -- 1222
	) -- 1222
	self.atmosphereGrade:drawOverlay( -- 1223
		self.worldOverlayDraw, -- 1223
		self.fgGlow, -- 1223
		p, -- 1223
		view, -- 1223
		w, -- 1223
		h, -- 1223
		use3D, -- 1223
		camCue -- 1223
	) -- 1223
	self.vfx:drawScreenVfx( -- 1224
		self.fgGlow, -- 1224
		w, -- 1224
		h, -- 1224
		p.room.key, -- 1224
		not use3D and view.visualMode ~= "pixel" -- 1224
	) -- 1224
	local action = {type = "none"} -- 1227
	if p.paused then -- 1227
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 1229
		if pauseFullscreen then -- 1229
			self:useFullscreenTransform(false) -- 1234
		end -- 1234
		local pauseScale = pauseFullscreen and math.max(0.25, self.stageVp.uiFullScale) or uiScale -- 1236
		local pauseW = pauseFullscreen and self.stageVp.uiFullW or uiW -- 1237
		local pauseH = pauseFullscreen and self.stageVp.uiFullH or uiH -- 1238
		local pauseSafe = pauseFullscreen and self:fullscreenSafeInsets() or self.stageVp.safeUi -- 1239
		action = self.menus:updateAndDrawPause( -- 1240
			safeDt, -- 1241
			input, -- 1242
			self.uiDraw, -- 1243
			self.uiInkDraw, -- 1244
			self.uiArt, -- 1245
			self.uiGlow, -- 1246
			self.texts, -- 1247
			pauseW, -- 1248
			pauseH, -- 1249
			pauseScale, -- 1250
			view.assistHintsEnabled, -- 1251
			function() -- 1252
				local next = self.contract:toggleAssistHints() -- 1253
				input.settings.assistHints = next -- 1254
				saveControlSettings(input.settings) -- 1255
			end, -- 1252
			pauseSafe, -- 1257
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1258
			view.roguelike.active, -- 1259
			function() -- 1260
				self.roguelikeUi:openLedger() -- 1261
			end, -- 1260
			canSaveCurrent, -- 1263
			p.room.key == "tutorial" -- 1264
		) -- 1264
	else -- 1264
		local cutsceneHandled = false -- 1268
		do -- 1268
			i = 0 -- 1269
			while i < #self.plugins do -- 1269
				local pl = self.plugins[i + 1] -- 1270
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1270
					self.uiDraw, -- 1272
					self.uiInkDraw, -- 1272
					self.uiArt, -- 1272
					self.uiGlow, -- 1272
					ctx -- 1272
				) then -- 1272
					cutsceneHandled = true -- 1273
				end -- 1273
				i = i + 1 -- 1269
			end -- 1269
		end -- 1269
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1277
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive() -- 1278
		if storyDlgActive and input.uiPressed then -- 1278
			p:advanceStoryDialog() -- 1280
			input.uiPressed = false -- 1281
			input.fire.pressed = false -- 1282
		end -- 1282
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1284
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1285
		local portraitBand = self.stageVp.isPortrait and self.stageVp.portraitUi -- 1286
		local bandActive = portraitBand and self.narrative.letterbox < 0.55 -- 1287
		if not cutsceneHandled and not roguelikeModal then -- 1287
			local ____touchOverlayVisible_21 -- 1289
			if touchOverlayVisible then -- 1289
				____touchOverlayVisible_21 = input:getTouchPauseAvoidUi() -- 1289
			else -- 1289
				____touchOverlayVisible_21 = 0 -- 1289
			end -- 1289
			local touchPauseAvoidUi = ____touchOverlayVisible_21 -- 1289
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1290
			local ____useHudPtr_22 -- 1291
			if useHudPtr then -- 1291
				____useHudPtr_22 = input.uiInside -- 1291
			else -- 1291
				____useHudPtr_22 = input.inside -- 1291
			end -- 1291
			local hudPtrInside = ____useHudPtr_22 -- 1291
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1292
			if not storyDlgActive then -- 1292
				self.hud:draw( -- 1294
					self.uiDraw, -- 1295
					self.uiInkDraw, -- 1296
					self.uiArt, -- 1297
					self.uiGlow, -- 1298
					self.texts, -- 1299
					p, -- 1300
					self.cam, -- 1301
					self.vfx, -- 1302
					self.narrative.letterbox, -- 1303
					uiScale, -- 1304
					view.assistHintsEnabled, -- 1305
					true, -- 1306
					input.inputMode, -- 1307
					input.gamepadLayout, -- 1308
					self.stageVp.safeUi, -- 1309
					input.retryHoldProgress, -- 1310
					touchOverlayVisible, -- 1311
					hudPtr, -- 1312
					hudPtrInside, -- 1313
					touchPauseAvoidUi, -- 1314
					not portraitBand -- 1314
				) -- 1314
			end -- 1314
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1314
				local wpAlpha = math.max( -- 1324
					0, -- 1324
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1324
				) -- 1324
				self.waypoints:draw( -- 1325
					safeDt, -- 1326
					self.uiDraw, -- 1327
					self.uiInkDraw, -- 1328
					self.uiArt, -- 1329
					self.uiGlow, -- 1330
					self.texts, -- 1331
					p, -- 1332
					self.cam, -- 1333
					guideState.waypoints, -- 1334
					uiW, -- 1335
					uiH, -- 1336
					uiScale, -- 1337
					input.inputMode, -- 1338
					self.stageVp.safeUi, -- 1339
					touchOverlayVisible, -- 1340
					self.hud:hasActiveWorldPrompt(), -- 1341
					wpAlpha -- 1342
				) -- 1342
			end -- 1342
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1345
			local savedBannerT = self.narrative.bannerT -- 1346
			if suppressBanner then -- 1346
				self.narrative.bannerT = 0 -- 1348
			end -- 1348
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1350
			self.narrative:draw( -- 1351
				self.uiDraw, -- 1352
				self.uiInkDraw, -- 1353
				self.uiGlow, -- 1354
				self.uiArt, -- 1355
				self.texts, -- 1356
				p, -- 1357
				uiW, -- 1358
				uiH, -- 1359
				view.assistHintsEnabled, -- 1360
				input.inputMode, -- 1361
				input.gamepadLayout, -- 1362
				self.stageVp.safeUi, -- 1363
				self.cam, -- 1364
				uiScale, -- 1365
				self.hud:getInteractPromptHit() ~= nil, -- 1366
				use3D, -- 1367
				hasRouteTrackTop, -- 1368
				guideState, -- 1369
				bandActive -- 1370
			) -- 1370
			if suppressBanner then -- 1370
				self.narrative.bannerT = savedBannerT -- 1373
			end -- 1373
		elseif cutsceneHandled then -- 1373
			if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1373
				self.waypoints:draw( -- 1378
					safeDt, -- 1379
					self.uiDraw, -- 1380
					self.uiInkDraw, -- 1381
					self.uiArt, -- 1382
					self.uiGlow, -- 1383
					self.texts, -- 1384
					p, -- 1385
					self.cam, -- 1386
					guideState.waypoints, -- 1387
					uiW, -- 1388
					uiH, -- 1389
					uiScale, -- 1390
					input.inputMode, -- 1391
					self.stageVp.safeUi, -- 1392
					touchOverlayVisible, -- 1393
					false, -- 1394
					0.96 -- 1395
				) -- 1395
				self.narrative:drawPrologueEscapeGuide( -- 1397
					self.uiDraw, -- 1398
					self.uiInkDraw, -- 1399
					self.uiGlow, -- 1400
					self.uiArt, -- 1401
					self.texts, -- 1402
					p, -- 1403
					uiW, -- 1404
					uiH, -- 1405
					input.inputMode, -- 1406
					input.gamepadLayout, -- 1407
					self.stageVp.safeUi, -- 1408
					guideState -- 1409
				) -- 1409
			end -- 1409
			self.narrative:drawCutsceneDialogue( -- 1413
				self.uiDraw, -- 1414
				self.uiInkDraw, -- 1415
				self.uiArt, -- 1416
				self.texts, -- 1417
				p, -- 1418
				uiW, -- 1419
				uiH, -- 1420
				self.stageVp.safeUi, -- 1421
				self.uiGlow -- 1422
			) -- 1422
		end -- 1422
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1426
		do -- 1426
			i = 0 -- 1427
			while i < #self.plugins do -- 1427
				local pl = self.plugins[i + 1] -- 1428
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1428
					self.uiDraw, -- 1430
					self.uiInkDraw, -- 1430
					self.uiArt, -- 1430
					self.uiGlow, -- 1430
					ctx -- 1430
				) then -- 1430
					suppressReticle = true -- 1431
				end -- 1431
				i = i + 1 -- 1427
			end -- 1427
		end -- 1427
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1427
			self.uiDraw, -- 1435
			self.uiInkDraw, -- 1435
			self.uiArt, -- 1435
			self.uiGlow, -- 1435
			ctx -- 1435
		) then -- 1435
			suppressReticle = true -- 1436
		end -- 1436
		local ____temp_26 = not suppressReticle -- 1438
		if ____temp_26 then -- 1438
			local ____temp_25 = p.room.key == "tutorial" -- 1438
			if ____temp_25 then -- 1438
				local ____opt_23 = p.tutorialGuide -- 1438
				____temp_25 = (____opt_23 and ____opt_23.completed) == true -- 1438
			end -- 1438
			____temp_26 = not ____temp_25 -- 1438
		end -- 1438
		if ____temp_26 then -- 1438
			self.hud:drawReticleOverlay( -- 1439
				self.uiInkDraw, -- 1440
				self.uiArt, -- 1441
				self.uiGlow, -- 1442
				p, -- 1443
				self.cam, -- 1444
				self.vfx, -- 1445
				self.narrative.letterbox, -- 1446
				uiScale, -- 1447
				input:isTouchMode() -- 1448
			) -- 1448
		end -- 1448
		if p.room.key == "tutorial" then -- 1448
			action = self:drawTutorialStageUi( -- 1454
				p, -- 1454
				input, -- 1454
				uiW, -- 1454
				uiH, -- 1454
				uiScale, -- 1454
				touchOverlayVisible -- 1454
			) -- 1454
		else -- 1454
			self:updateAndDrawJitTip( -- 1457
				p, -- 1458
				input, -- 1459
				uiDt, -- 1460
				uiW, -- 1461
				uiH, -- 1462
				uiScale, -- 1463
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1464
			) -- 1464
		end -- 1464
		if view.isRehearsal then -- 1464
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1470
			drawSilkVeil( -- 1471
				self.uiDraw, -- 1471
				self.uiArt, -- 1471
				"rehearsal_tag_veil", -- 1471
				uiW * 0.5, -- 1471
				uiH - 22 - self.stageVp.safeUi.top, -- 1471
				168, -- 1471
				26, -- 1471
				PALETTE.inkWarm, -- 1471
				0.74, -- 1471
				8 -- 1471
			) -- 1471
			self.texts:put( -- 1472
				"xs", -- 1472
				badgeText, -- 1472
				uiW * 0.5, -- 1472
				uiH - 22 - self.stageVp.safeUi.top, -- 1472
				toColor(PALETTE.amberCore), -- 1472
				0.5, -- 1472
				0.5, -- 1472
				"Center", -- 1472
				1.2, -- 1472
				0.92, -- 1472
				0.08 -- 1472
			) -- 1472
		end -- 1472
	end -- 1472
	self:renderPortraitBand(p, input, view.assistHintsEnabled, action.type == "none") -- 1476
	self:drawToast(pauseFullscreen and self.stageVp.uiFullW or uiW) -- 1477
	self:finishFrame() -- 1478
	return action -- 1479
end -- 957
function WatchFrontend.prototype.getTutorialQuickBoxes(self, uiW, uiH, touchOverlayVisible) -- 1484
	local safe = self.stageVp.safeUi -- 1485
	local btnW = 78 -- 1486
	local btnH = 26 -- 1487
	local gap = 8 -- 1488
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1489
	local rightEdge = uiW - 32 - safe.right -- 1490
	return { -- 1491
		skip = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH), -- 1492
		reset = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1493
	} -- 1493
end -- 1484
function WatchFrontend.prototype.getJitTipCloseRect(self, uiW, uiH) -- 1498
	local kind = self.jitTip.activeKind -- 1499
	if kind == nil then -- 1499
		return nil -- 1501
	end -- 1501
	return computeJitTipCloseRect(uiW, uiH, self.stageVp.safeUi, kind) -- 1503
end -- 1498
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1506
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1514
	local ____useUiPtr_27 -- 1515
	if useUiPtr then -- 1515
		____useUiPtr_27 = input.uiInside -- 1515
	else -- 1515
		____useUiPtr_27 = input.inside -- 1515
	end -- 1515
	local ptrInside = ____useUiPtr_27 -- 1515
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1516
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1517
	local ____opt_28 = p.tutorialGuide -- 1517
	if (____opt_28 and ____opt_28.completed) == true then -- 1517
		local dlgW = math.min(580, uiW - 96) -- 1521
		local dlgH = 264 -- 1522
		local dlgX = (uiW - dlgW) * 0.5 -- 1523
		local dlgY = (uiH - dlgH) * 0.5 -- 1524
		local btnW = 204 -- 1525
		local btnH = 42 -- 1526
		local btnGap = 28 -- 1527
		local btnY = dlgY + 34 -- 1528
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1529
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1530
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1531
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1532
		if input.navLeft or input.navPrevTab then -- 1532
			self.tutorialDoneSel = 0 -- 1535
		elseif input.navRight or input.navNextTab then -- 1535
			self.tutorialDoneSel = 1 -- 1537
		elseif hit0 then -- 1537
			self.tutorialDoneSel = 0 -- 1539
		elseif hit1 then -- 1539
			self.tutorialDoneSel = 1 -- 1541
		end -- 1541
		self.uiDraw:drawRect( -- 1544
			Rect(0, 0, uiW, uiH), -- 1544
			Color(7, 10, 16, 178) -- 1544
		) -- 1544
		self.uiDraw:drawRect( -- 1545
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1545
			Color(14, 18, 28, 246) -- 1545
		) -- 1545
		drawFiligreeCorners( -- 1546
			self.uiInkDraw, -- 1546
			self.uiArt, -- 1546
			"tut_done_frame", -- 1546
			dlgX, -- 1546
			dlgY, -- 1546
			dlgW, -- 1546
			dlgH, -- 1546
			PALETTE.amberCore, -- 1546
			0.88, -- 1546
			28, -- 1546
			true, -- 1546
			5 -- 1546
		) -- 1546
		self.texts:put( -- 1547
			"lg", -- 1547
			"初演成器 · 准备启程", -- 1547
			uiW * 0.5, -- 1547
			dlgY + dlgH - 42, -- 1547
			toColor(PALETTE.textBright), -- 1547
			0.5, -- 1547
			0.5, -- 1547
			"Center", -- 1547
			3, -- 1547
			0.98, -- 1547
			0.1 -- 1547
		) -- 1547
		drawHairline( -- 1548
			self.uiInkDraw, -- 1548
			self.uiArt, -- 1548
			"tut_done_div", -- 1548
			uiW * 0.5, -- 1548
			dlgY + dlgH - 70, -- 1548
			dlgW - 88, -- 1548
			PALETTE.silkDim, -- 1548
			0.58, -- 1548
			true, -- 1548
			4 -- 1548
		) -- 1548
		self.texts:put( -- 1549
			"sm", -- 1549
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1549
			uiW * 0.5, -- 1549
			dlgY + dlgH - 106, -- 1549
			toColor(PALETTE.amberCore), -- 1549
			0.5, -- 1549
			0.5, -- 1549
			"Center", -- 1549
			0.8, -- 1549
			0.96, -- 1549
			0.08 -- 1549
		) -- 1549
		self.texts:put( -- 1550
			"xs", -- 1550
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1550
			uiW * 0.5, -- 1550
			dlgY + dlgH - 134, -- 1550
			toColor(PALETTE.textMid), -- 1550
			0.5, -- 1550
			0.5, -- 1550
			"Center", -- 1550
			0.4, -- 1550
			0.9, -- 1550
			0.08 -- 1550
		) -- 1550
		local function drawBtn(box, label, selected, primary) -- 1552
			if selected and primary then -- 1552
				fillRadialGlow( -- 1554
					self.uiGlow, -- 1554
					box.x + box.width * 0.5, -- 1554
					box.y + box.height * 0.5, -- 1554
					box.width * 0.55, -- 1554
					28, -- 1554
					toColor(PALETTE.rouge, 54), -- 1554
					Color(182, 58, 56, 0), -- 1554
					12 -- 1554
				) -- 1554
			end -- 1554
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1556
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1559
			self.uiInkDraw:drawRect( -- 1560
				box, -- 1560
				fill, -- 1560
				selected and 1.3 or 0.9, -- 1560
				toColor(bd, selected and 238 or 145) -- 1560
			) -- 1560
			self.texts:put( -- 1561
				"sm", -- 1561
				label, -- 1561
				box.x + box.width * 0.5, -- 1561
				box.y + box.height * 0.5, -- 1561
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1561
				0.5, -- 1561
				0.5, -- 1561
				"Center", -- 1561
				1.4, -- 1561
				selected and 1 or 0.86, -- 1561
				0.08 -- 1561
			) -- 1561
		end -- 1552
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1563
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1564
		if input.navBack or input.uiRightPressed then -- 1564
			self:playMenuUiSound("back") -- 1567
			return {type = "toTitle"} -- 1568
		end -- 1568
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1568
			input.fire.pressed = false -- 1571
			input.uiPressed = false -- 1572
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1573
			self:playMenuUiSound(goStart and "start" or "back") -- 1574
			return {type = goStart and "start" or "toTitle"} -- 1575
		end -- 1575
		return {type = "none"} -- 1577
	end -- 1577
	local quickBoxes = self:getTutorialQuickBoxes(uiW, uiH, touchOverlayVisible) -- 1581
	local skipBox = quickBoxes.skip -- 1582
	local resetBox = quickBoxes.reset -- 1583
	local topY = skipBox.y + skipBox.height * 0.5 -- 1584
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1585
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1586
	self.uiDraw:drawRect( -- 1588
		resetBox, -- 1588
		Color(14, 18, 28, resetHover and 228 or 178), -- 1588
		0.9, -- 1588
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1588
	) -- 1588
	self.texts:put( -- 1589
		"xs", -- 1589
		"重练本节", -- 1589
		resetBox.x + resetBox.width * 0.5, -- 1589
		topY, -- 1589
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1589
		0.5, -- 1589
		0.5, -- 1589
		"Center", -- 1589
		0.4, -- 1589
		0.94, -- 1589
		0.08 -- 1589
	) -- 1589
	self.uiDraw:drawRect( -- 1591
		skipBox, -- 1591
		Color(24, 18, 22, skipHover and 232 or 184), -- 1591
		0.9, -- 1591
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1591
	) -- 1591
	self.texts:put( -- 1592
		"xs", -- 1592
		"跳过本节", -- 1592
		skipBox.x + skipBox.width * 0.5, -- 1592
		topY, -- 1592
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1592
		0.5, -- 1592
		0.5, -- 1592
		"Center", -- 1592
		0.4, -- 1592
		0.96, -- 1592
		0.08 -- 1592
	) -- 1592
	if input.inputMode == "gamepad" then -- 1592
		self.texts:put( -- 1594
			"xs", -- 1594
			"START 暂歇可重练 / 跳过", -- 1594
			resetBox.x - 12, -- 1594
			topY, -- 1594
			toColor(PALETTE.textDim), -- 1594
			1, -- 1594
			0.5, -- 1594
			"Right", -- 1594
			0.3, -- 1594
			0.84, -- 1594
			0.06 -- 1594
		) -- 1594
	end -- 1594
	if clicked and resetHover then -- 1594
		input.fire.pressed = false -- 1598
		input.fire.held = false -- 1599
		input.uiPressed = false -- 1600
		self:playMenuUiSound("toggle") -- 1601
		return {type = "tutorialResetStep"} -- 1602
	end -- 1602
	if clicked and skipHover then -- 1602
		input.fire.pressed = false -- 1605
		input.fire.held = false -- 1606
		input.uiPressed = false -- 1607
		self:playMenuUiSound("confirm") -- 1608
		return {type = "tutorialSkipStep"} -- 1609
	end -- 1609
	return {type = "none"} -- 1611
end -- 1506
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1615
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1615
		input.settings.reloadTipSeen = true -- 1626
		saveControlSettings(input.settings) -- 1627
		if self.jitTip.activeKind == "reload" then -- 1627
			self.jitTip:dismiss() -- 1629
		end -- 1629
	end -- 1629
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1629
		input.settings.craftTipSeen = true -- 1633
		saveControlSettings(input.settings) -- 1634
		if self.jitTip.activeKind == "craft" then -- 1634
			self.jitTip:dismiss() -- 1636
		end -- 1636
	end -- 1636
	if not input.settings.assistHints then -- 1636
		self.jitTip:dismiss() -- 1641
		return -- 1642
	end -- 1642
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1642
		return -- 1646
	end -- 1646
	if self.jitTip.activeKind == nil then -- 1646
		local ____opt_30 = p.room.campaign -- 1646
		if (____opt_30 and ____opt_30.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1646
			self.jitTip:show("reload") -- 1651
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1651
			self.jitTip:show("craft") -- 1653
		end -- 1653
	end -- 1653
	local kind = self.jitTip.activeKind -- 1657
	if kind == nil then -- 1657
		return -- 1658
	end -- 1658
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1660
	local ____useUiPtr_32 -- 1661
	if useUiPtr then -- 1661
		____useUiPtr_32 = input.uiInside -- 1661
	else -- 1661
		____useUiPtr_32 = input.inside -- 1661
	end -- 1661
	local ptrInside = ____useUiPtr_32 -- 1661
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1662
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1663
	local res = self.jitTip:updateAndDraw( -- 1665
		{ -- 1666
			dt = uiDt, -- 1667
			inside = ptrInside, -- 1668
			pointer = ptr, -- 1669
			click = clicked, -- 1670
			mode = input.inputMode, -- 1671
			layout = input.settings.gamepadLayout, -- 1672
			safe = self.stageVp.safeUi -- 1673
		}, -- 1673
		self.uiDraw, -- 1675
		self.uiInkDraw, -- 1676
		self.uiArt, -- 1677
		self.uiGlow, -- 1678
		self.texts, -- 1679
		uiW, -- 1680
		uiH, -- 1681
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1682
	) -- 1682
	if res == "dismissed" then -- 1682
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1682
			input.settings.reloadTipSeen = true -- 1687
			saveControlSettings(input.settings) -- 1688
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1688
			input.settings.craftTipSeen = true -- 1690
			saveControlSettings(input.settings) -- 1691
		end -- 1691
		if clicked then -- 1691
			input.fire.pressed = false -- 1694
			input.uiPressed = false -- 1695
		end -- 1695
	elseif res == "consumed" and clicked then -- 1695
		input.fire.pressed = false -- 1698
		input.uiPressed = false -- 1699
	end -- 1699
end -- 1615
return ____exports -- 1615
