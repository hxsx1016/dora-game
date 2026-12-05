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
____exports.WatchFrontend = __TS__Class() -- 59
local WatchFrontend = ____exports.WatchFrontend -- 59
WatchFrontend.name = "WatchFrontend" -- 59
function WatchFrontend.prototype.____constructor(self, parent) -- 131
	self.occlusion = __TS__New(DepthOcclusion) -- 60
	self.worldFacade = __TS__New(WorldFacadeRenderer) -- 61
	self.cam = __TS__New(CameraDirector) -- 85
	self.adapter = __TS__New(PlayAdapter) -- 86
	self.contract = __TS__New( -- 87
		DualRouteContract, -- 87
		function(p) return self:canPickStoryTalent(p) end -- 87
	) -- 87
	self.audio = __TS__New(AudioDirector) -- 88
	self.soundscape = __TS__New(SoundscapeDirector) -- 89
	self.stage = __TS__New(StageRenderer) -- 90
	self.escortWorld = __TS__New(EscortWorldRenderer) -- 91
	self.props = __TS__New(PropsRenderer) -- 92
	self.actors = __TS__New(ActorsRenderer) -- 93
	self.sceneFx = __TS__New(SceneFxSystem) -- 94
	self.atmosphereGrade = __TS__New(AtmosphereGradeSystem) -- 95
	self.vfx = __TS__New(VfxSystem) -- 96
	self.hud = __TS__New(HudRenderer) -- 97
	self.narrative = __TS__New(NarrativeRenderer) -- 98
	self.waypoints = __TS__New(WaypointOverlay) -- 99
	self.jitTip = __TS__New(JitTipCardRenderer) -- 100
	self.menus = __TS__New(MenuRenderer) -- 101
	self.plugins = {} -- 104
	self.screen = "title" -- 107
	self.time = 0 -- 108
	self.stageVp = computeStageViewport(1280, 720) -- 110
	self.fullscreenUi = false -- 112
	self.uiSafe = {left = 0, right = 0, top = 0, bottom = 0} -- 121
	self.stageTransformActive = true -- 123
	self.toastText = "" -- 124
	self.toastTimer = 0 -- 125
	self.tutorialDoneSel = 0 -- 126
	self.outsideMemory3dTimer = -1 -- 128
	self.outsideMemory3dDone = false -- 129
	self.layerRoot = Node() -- 132
	self.layerRoot.order = 5 -- 133
	self.layerRoot:addTo(parent) -- 134
	self.stageMatte = DrawNode() -- 135
	self.stageMatte.order = 50 -- 136
	self.stageMatte:addTo(parent) -- 137
	ensureSecondHalfAssetsRegistered() -- 138
	ensureDarkPixelAssetsRegistered() -- 139
	self.xiaoman3d = __TS__New(Xiaoman3DScene, self.layerRoot) -- 140
	self.layerRoot:onCleanup(function() -- 141
		self.atmosphereGrade:clearPostEffect() -- 142
	end) -- 141
	self.audio:attachHost(self.layerRoot) -- 145
	self.audio:prewarmUiAudio() -- 146
	self.menus.onUiSound = function(____, kind) -- 147
		self:playMenuUiSound(kind) -- 148
	end -- 147
	self.menus.onAudioSettingsChanged = function(____, inp) -- 150
		self.audio:applyUserVolumes(inp.settings) -- 151
	end -- 150
	self.menus.onAssistSettingsChanged = function(____, inp) -- 153
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 154
	end -- 153
	self.menus.onControlSettingsChanged = function(____, inp, rowId) -- 156
		if rowId == "modeLock" then -- 156
			if inp:isModeLocked() then -- 156
				self:showToast( -- 159
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换", -- 159
					2.2 -- 159
				) -- 159
			else -- 159
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2) -- 161
			end -- 161
		elseif rowId == "modeSelect" then -- 161
			self:showToast( -- 164
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁", -- 164
				2.4 -- 164
			) -- 164
		end -- 164
	end -- 156
	local additive = BlendFunc("SrcAlpha", "One") -- 168
	self.bgDraw = DrawNode() -- 170
	self.bgDraw.order = 10 -- 171
	self.bgDraw:addTo(self.layerRoot) -- 172
	self.escortTowerDraw = DrawNode() -- 175
	self.escortTowerDraw.order = 13 -- 176
	self.escortTowerDraw:addTo(self.layerRoot) -- 177
	self.bgGlow = DrawNode() -- 179
	self.bgGlow.order = 15 -- 180
	self.bgGlow.blendFunc = additive -- 181
	self.bgGlow:addTo(self.layerRoot) -- 182
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 184
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 185
	self.groundDraw = DrawNode() -- 187
	self.groundDraw.order = 20 -- 188
	self.groundDraw:addTo(self.layerRoot) -- 189
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 190
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 191
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 192
	self.worldOverlayDraw = DrawNode() -- 193
	self.worldOverlayDraw.order = 33 -- 194
	self.worldOverlayDraw:addTo(self.layerRoot) -- 195
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 196
	self.fgDraw = DrawNode() -- 198
	self.fgDraw.order = 30 -- 199
	self.fgDraw:addTo(self.layerRoot) -- 200
	self.fgGlow = DrawNode() -- 202
	self.fgGlow.order = 35 -- 203
	self.fgGlow.blendFunc = additive -- 204
	self.fgGlow:addTo(self.layerRoot) -- 205
	self.uiLayer = Node() -- 209
	self.uiLayer.order = 52 -- 210
	self.uiLayer:addTo(parent) -- 211
	self.uiDraw = DrawNode() -- 213
	self.uiDraw.order = 0 -- 214
	self.uiDraw:addTo(self.uiLayer) -- 215
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 217
	self.uiInkDraw = DrawNode() -- 219
	self.uiInkDraw.order = 4 -- 220
	self.uiInkDraw:addTo(self.uiLayer) -- 221
	self.uiGlow = DrawNode() -- 223
	self.uiGlow.order = 6 -- 224
	self.uiGlow.blendFunc = additive -- 225
	self.uiGlow:addTo(self.uiLayer) -- 226
	self.uiMask = DrawNode() -- 228
	self.uiMask.order = 8 -- 229
	self.uiMask:addTo(self.uiLayer) -- 230
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 232
	self.bandRoot = Node() -- 235
	self.bandRoot.order = 51 -- 236
	self.bandRoot.visible = false -- 237
	self.bandRoot:addTo(parent) -- 238
	self.bandDraw = DrawNode() -- 239
	self.bandDraw.order = 0 -- 240
	self.bandDraw:addTo(self.bandRoot) -- 241
	self.bandArt = __TS__New(AssetSlotHost, self.bandRoot, 2) -- 242
	self.bandInk = DrawNode() -- 243
	self.bandInk.order = 4 -- 244
	self.bandInk:addTo(self.bandRoot) -- 245
	self.bandGlow = DrawNode() -- 246
	self.bandGlow.order = 6 -- 247
	self.bandGlow.blendFunc = additive -- 248
	self.bandGlow:addTo(self.bandRoot) -- 249
	self.bandTexts = __TS__New(TextPool, self.bandRoot, 10, { -- 250
		xs = 24, -- 250
		sm = 10, -- 250
		md = 8, -- 250
		lg = 2, -- 250
		seal = 4, -- 250
		sealLg = 2 -- 250
	}) -- 250
	self.roguelikeUi = __TS__New( -- 254
		RoguelikeUiPlugin, -- 254
		self.contract, -- 255
		function() return self.hud.talentSelected end, -- 256
		function(idx) -- 257
			self.hud.talentSelected = idx -- 258
		end -- 257
	) -- 257
	self.hud.roguelikeUiHandled = true -- 261
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 262
		w, -- 263
		h, -- 263
		count, -- 263
		touchMode, -- 263
		safeTop -- 263
	) end -- 263
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 277
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 278
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 279
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 280
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 281
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 282
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 283
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 284
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 285
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 286
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 287
end -- 131
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 291
	local i = 0 -- 292
	do -- 292
		i = 0 -- 293
		while i < #self.plugins do -- 293
			if self.plugins[i + 1].id == plugin.id then -- 293
				self.plugins[i + 1] = plugin -- 295
				self:syncRuntimeHooks() -- 296
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 296
					plugin:onBindPlay( -- 298
						self.boundPlay, -- 298
						self.contract:peekSnapshot(self.boundPlay) -- 298
					) -- 298
				end -- 298
				return -- 300
			end -- 300
			i = i + 1 -- 293
		end -- 293
	end -- 293
	local ____self_plugins_0 = self.plugins -- 293
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 303
	self:syncRuntimeHooks() -- 304
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 304
		plugin:onBindPlay( -- 306
			self.boundPlay, -- 306
			self.contract:peekSnapshot(self.boundPlay) -- 306
		) -- 306
	end -- 306
end -- 291
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 311
	local w = 0 -- 312
	local i = 0 -- 313
	do -- 313
		i = 0 -- 314
		while i < #self.plugins do -- 314
			if self.plugins[i + 1].id ~= id then -- 314
				self.plugins[w + 1] = self.plugins[i + 1] -- 316
				w = w + 1 -- 317
			end -- 317
			i = i + 1 -- 314
		end -- 314
	end -- 314
	__TS__ArraySetLength(self.plugins, w) -- 314
	self:syncRuntimeHooks() -- 321
end -- 311
function WatchFrontend.prototype.getPlugin(self, id) -- 325
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 325
		return self.roguelikeUi -- 327
	end -- 327
	local i = 0 -- 329
	do -- 329
		i = 0 -- 330
		while i < #self.plugins do -- 330
			if self.plugins[i + 1].id == id then -- 330
				return self.plugins[i + 1] -- 332
			end -- 332
			i = i + 1 -- 330
		end -- 330
	end -- 330
	return nil -- 335
end -- 325
function WatchFrontend.prototype.getPlugins(self) -- 338
	return self.plugins -- 339
end -- 338
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 343
	local pl = self:getPlugin("fe-02-reload-wheel") -- 344
	if pl == nil or pl.getState == nil then -- 344
		return nil -- 346
	end -- 346
	local st = pl:getState() -- 348
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 349
end -- 343
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 352
	local pl = self:getPlugin("fe-02-craft-bench") -- 353
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 354
end -- 352
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 357
	local pl = self:getPlugin("fe-02-craft-bench") -- 358
	local ____temp_1 -- 359
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 359
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 359
	else -- 359
		____temp_1 = false -- 359
	end -- 359
	return ____temp_1 -- 359
end -- 357
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 362
	local pl = self:getPlugin("fe-02-craft-bench") -- 363
	local ____temp_2 -- 364
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 364
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 364
	else -- 364
		____temp_2 = false -- 364
	end -- 364
	return ____temp_2 -- 364
end -- 362
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 372
	local g = _G -- 373
	local ____temp_3 -- 374
	if g.package ~= nil then -- 374
		____temp_3 = g.package.loaded -- 374
	else -- 374
		____temp_3 = nil -- 374
	end -- 374
	local loaded = ____temp_3 -- 374
	if loaded == nil then -- 374
		return -- 376
	end -- 376
	local rawFe = loaded["watch.fe"] -- 378
	if rawFe ~= nil and type(rawFe) == "table" then -- 378
		local watchFe = rawFe -- 380
		if watchFe.contract ~= self.contract then -- 380
			watchFe.contract = self.contract -- 382
			watchFe.audio = self.audio -- 383
			watchFe.soundscape = self.soundscape -- 384
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 385
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 386
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 387
		end -- 387
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 389
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 390
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 391
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 392
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 393
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 394
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 395
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 396
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 397
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 398
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 399
		watchFe.roguelikeUi = self.roguelikeUi -- 400
	end -- 400
end -- 372
function WatchFrontend.prototype.applyStageUi(self) -- 405
	local vp = self.stageVp -- 406
	local scale = math.max( -- 407
		0.25, -- 407
		math.min(vp.stageW / 1280, vp.stageH / 720) -- 407
	) -- 407
	self.uiLayer.position = Vec2(vp.stageX, vp.stageY) -- 408
	self.uiLayer.scaleX = scale -- 409
	self.uiLayer.scaleY = scale -- 410
	self.fullscreenUi = false -- 411
	self.uiSafe = vp.safeUi -- 412
end -- 405
function WatchFrontend.prototype.applyFullscreenUi(self) -- 416
	local vp = self.stageVp -- 417
	local scale = math.max(0.25, vp.uiFullScale) -- 418
	self.uiLayer.position = Vec2(0, 0) -- 419
	self.uiLayer.scaleX = scale -- 420
	self.uiLayer.scaleY = scale -- 421
	self.fullscreenUi = true -- 422
	self.uiSafe = self:fullscreenSafeInsets() -- 423
end -- 416
function WatchFrontend.prototype.fullscreenSafeInsets(self) -- 427
	local vp = self.stageVp -- 428
	local scale = math.max(0.25, vp.uiFullScale) -- 429
	return { -- 430
		left = math.min( -- 431
			160, -- 431
			math.max(0, vp.safe.left) / scale -- 431
		), -- 431
		right = math.min( -- 432
			160, -- 432
			math.max(0, vp.safe.right) / scale -- 432
		), -- 432
		top = math.min( -- 433
			160, -- 433
			math.max(0, vp.safe.top) / scale -- 433
		), -- 433
		bottom = math.min( -- 434
			160, -- 434
			math.max(0, vp.safe.bottom) / scale -- 434
		) -- 434
	} -- 434
end -- 427
function WatchFrontend.prototype.shouldUseFullscreenUi(self, pausedPlay) -- 439
	if pausedPlay == nil then -- 439
		pausedPlay = false -- 439
	end -- 439
	local vp = self.stageVp -- 440
	if not vp.isPortrait or not vp.portraitUi then -- 440
		return false -- 442
	end -- 442
	if self.screen ~= "play" then -- 442
		return true -- 445
	end -- 445
	return pausedPlay -- 447
end -- 439
function WatchFrontend.prototype.useStageTransform(self) -- 451
	if not self.stageTransformActive then -- 451
		self.stageTransformActive = true -- 453
		self.layerRoot.position = Vec2(self.stageVp.stageX, self.stageVp.stageY) -- 454
		self:drawStageMatte(self.stageVp) -- 455
	end -- 455
	self:applyStageUi() -- 457
end -- 451
function WatchFrontend.prototype.useFullscreenTransform(self, takeLayerRoot) -- 461
	self.stageTransformActive = false -- 462
	if takeLayerRoot then -- 462
		self.layerRoot.position = Vec2(0, 0) -- 464
		self.stageMatte:clear() -- 465
	end -- 465
	self:applyFullscreenUi() -- 467
end -- 461
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 470
	local scale = math.max( -- 471
		0.25, -- 471
		math.min(w / 1280, h / 720) -- 471
	) -- 471
	self.uiLayer.scaleX = scale -- 472
	self.uiLayer.scaleY = scale -- 473
	return scale -- 474
end -- 470
function WatchFrontend.prototype.setVisible(self, v) -- 478
	self.layerRoot.visible = v -- 479
	self.stageMatte.visible = v -- 480
	if not v then -- 480
		self.xiaoman3d:hide() -- 482
		self.cam.projection = nil -- 483
		self.texts:hideAll() -- 484
	end -- 484
end -- 478
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 489
	self:syncRuntimeHooks() -- 490
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 491
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 492
	self.boundPlay = p -- 493
	p.useEscortDeathSummary = true -- 494
	p:openTalentDraft() -- 495
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 496
	self.xiaoman3d:hide() -- 497
	self.cam.projection = nil -- 498
	self.cam:snap(p, w, h) -- 499
	self.adapter:reset(p) -- 500
	self.contract:resetForRoom(p) -- 501
	self.audio:stopRoomTransient() -- 502
	self.soundscape:resetForRoom(p) -- 503
	self.actors:reset(p) -- 504
	self.sceneFx:reset(p.room.key) -- 505
	self.atmosphereGrade:reset() -- 506
	self.outsideMemory3dTimer = -1 -- 507
	self.outsideMemory3dDone = false -- 508
	self.occlusion:reset() -- 509
	self.vfx:reset() -- 510
	self.hud:reset(p) -- 511
	self.waypoints:reset() -- 512
	self.jitTip:dismiss() -- 513
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 514
	local initView = self.contract:peekSnapshot(p) -- 516
	if #self.plugins > 0 then -- 516
		local i = 0 -- 518
		do -- 518
			i = 0 -- 519
			while i < #self.plugins do -- 519
				local pl = self.plugins[i + 1] -- 520
				if pl.onBindPlay ~= nil then -- 520
					pl:onBindPlay(p, initView) -- 522
				end -- 522
				i = i + 1 -- 519
			end -- 519
		end -- 519
	end -- 519
	self.roguelikeUi:onBindPlay(p, initView) -- 526
end -- 489
function WatchFrontend.prototype.clearAll(self) -- 529
	self.bgDraw:clear() -- 530
	self.escortTowerDraw:clear() -- 531
	self.bgGlow:clear() -- 532
	self.groundDraw:clear() -- 533
	self.fgDraw:clear() -- 534
	self.worldOverlayDraw:clear() -- 535
	self.fgGlow:clear() -- 536
	self.uiDraw:clear() -- 537
	self.uiInkDraw:clear() -- 538
	self.uiGlow:clear() -- 539
	self.uiMask:clear() -- 540
	self.backdropArt:beginFrame() -- 541
	self.groundArt:beginFrame() -- 542
	self.dioramaBg:beginFrame() -- 543
	self.dioramaWorld:beginFrame() -- 544
	self.dioramaFg:beginFrame() -- 545
	self.worldArt:beginFrame() -- 546
	self.uiArt:beginFrame() -- 547
	self.texts:beginFrame() -- 548
end -- 529
function WatchFrontend.prototype.finishFrame(self) -- 551
	self.backdropArt:endFrame() -- 552
	self.groundArt:endFrame() -- 553
	self.dioramaBg:endFrame() -- 554
	self.dioramaWorld:endFrame() -- 555
	self.dioramaFg:endFrame() -- 556
	self.worldArt:endFrame() -- 557
	self.uiArt:endFrame() -- 558
	self.texts:endFrame() -- 559
end -- 551
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 563
	self.stageVp = vp -- 564
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 565
	self.stageTransformActive = true -- 566
	self:drawStageMatte(vp) -- 567
	self:applyStageUi() -- 568
end -- 563
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 572
	self.stageMatte:clear() -- 573
	local sx = vp.stageX -- 574
	local sy = vp.stageY -- 575
	local sw = vp.stageW -- 576
	local sh = vp.stageH -- 577
	local rightX = sx + sw -- 578
	local topY = sy + sh -- 579
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 579
		return -- 581
	end -- 581
	local ink = toColor(PALETTE.inkVoid, 255) -- 583
	local line = toColor(PALETTE.silkDim, 92) -- 584
	if sx > 0 then -- 584
		self.stageMatte:drawRect( -- 586
			Rect(0, 0, sx, vp.fullH), -- 586
			ink -- 586
		) -- 586
	end -- 586
	if rightX < vp.fullW then -- 586
		self.stageMatte:drawRect( -- 589
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 589
			ink -- 589
		) -- 589
	end -- 589
	if sy > 0 then -- 589
		self.stageMatte:drawRect( -- 592
			Rect(sx, 0, sw, sy), -- 592
			ink -- 592
		) -- 592
	end -- 592
	if topY < vp.fullH then -- 592
		self.stageMatte:drawRect( -- 595
			Rect(sx, topY, sw, vp.fullH - topY), -- 595
			ink -- 595
		) -- 595
	end -- 595
	if not vp.isPortrait then -- 595
		if sx > 0 or rightX < vp.fullW then -- 595
			self.stageMatte:drawSegment( -- 599
				Vec2(sx, sy), -- 599
				Vec2(sx, topY), -- 599
				1, -- 599
				line -- 599
			) -- 599
			self.stageMatte:drawSegment( -- 600
				Vec2(rightX, sy), -- 600
				Vec2(rightX, topY), -- 600
				1, -- 600
				line -- 600
			) -- 600
		end -- 600
		if sy > 0 or topY < vp.fullH then -- 600
			self.stageMatte:drawSegment( -- 603
				Vec2(sx, sy), -- 603
				Vec2(rightX, sy), -- 603
				1, -- 603
				line -- 603
			) -- 603
			self.stageMatte:drawSegment( -- 604
				Vec2(sx, topY), -- 604
				Vec2(rightX, topY), -- 604
				1, -- 604
				line -- 604
			) -- 604
		end -- 604
	end -- 604
end -- 572
function WatchFrontend.prototype.showToast(self, text, duration) -- 610
	if duration == nil then -- 610
		duration = 1.8 -- 610
	end -- 610
	self.toastText = text -- 611
	self.toastTimer = duration -- 612
end -- 610
function WatchFrontend.prototype.getToastText(self) -- 615
	return self.toastTimer > 0 and self.toastText or "" -- 616
end -- 615
function WatchFrontend.prototype.drawToast(self, uiW) -- 619
	if self.toastTimer <= 0 or self.toastText == "" then -- 619
		return -- 621
	end -- 621
	local alpha = math.min(1, self.toastTimer * 2.4) -- 623
	local cx = uiW * 0.5 -- 624
	local cy = 82 + self.uiSafe.bottom * 0.6 -- 625
	local veilW = math.max( -- 626
		340, -- 626
		math.min( -- 626
			uiW - 80, -- 626
			visualTextWidth(self.toastText, 18) + 84 -- 626
		) -- 626
	) -- 626
	drawSilkVeil( -- 627
		self.uiDraw, -- 627
		self.uiArt, -- 627
		"fe_toast_veil", -- 627
		cx, -- 627
		cy, -- 627
		veilW, -- 627
		40, -- 627
		PALETTE.inkWarm, -- 627
		0.88 * alpha, -- 627
		9 -- 627
	) -- 627
	self.texts:put( -- 628
		"sm", -- 628
		self.toastText, -- 628
		cx, -- 628
		cy, -- 628
		toColor(PALETTE.amberCore), -- 628
		0.5, -- 628
		0.5, -- 628
		"Center", -- 628
		1.4, -- 628
		0.96 * alpha, -- 628
		0.08 -- 628
	) -- 628
end -- 619
function WatchFrontend.prototype.renderPortraitBand(self, p, input, assistHintsEnabled, playing) -- 635
	local vp = self.stageVp -- 636
	local active = playing and vp.isPortrait and vp.portraitUi and not p.paused and self.narrative.letterbox < 0.55 -- 637
	if not active then -- 637
		self.bandRoot.visible = false -- 640
		return -- 641
	end -- 641
	local scale = math.max(0.25, vp.uiFullScale) -- 643
	local bandW = vp.fullW / scale -- 644
	local bandDesignH = math.max(24, (vp.infoBandY1 - vp.infoBandY0) / scale) -- 645
	local bandH = math.min(bandDesignH, 236) -- 647
	local bandPx = bandH * scale -- 648
	local bandY0 = vp.infoBandY0 + math.max( -- 649
		0, -- 649
		math.floor((vp.infoBandY1 - vp.infoBandY0 - bandPx) * 0.5 + 0.5) -- 649
	) -- 649
	self.bandRoot.visible = true -- 650
	self.bandRoot.position = Vec2(0, bandY0) -- 651
	self.bandRoot.scaleX = scale -- 652
	self.bandRoot.scaleY = scale -- 653
	self.bandDraw:clear() -- 654
	self.bandInk:clear() -- 655
	self.bandGlow:clear() -- 656
	self.bandArt:beginFrame() -- 657
	self.bandTexts:beginFrame() -- 658
	local safe = {left = vp.safe.left / scale, right = vp.safe.right / scale, top = 0, bottom = 0} -- 659
	self.hud:draw( -- 665
		self.bandDraw, -- 666
		self.bandInk, -- 667
		self.bandArt, -- 668
		self.bandGlow, -- 669
		self.bandTexts, -- 670
		p, -- 671
		self.cam, -- 672
		self.vfx, -- 673
		self.narrative.letterbox, -- 674
		scale, -- 675
		assistHintsEnabled, -- 676
		true, -- 677
		input.inputMode, -- 678
		input.gamepadLayout, -- 679
		safe, -- 680
		input.retryHoldProgress, -- 681
		true, -- 682
		Vec2(0, 0), -- 683
		false, -- 684
		200, -- 685
		true, -- 686
		true, -- 687
		bandW, -- 688
		bandH -- 689
	) -- 689
	self.narrative:drawPortraitBandDialogue( -- 691
		self.bandDraw, -- 692
		self.bandInk, -- 693
		self.bandGlow, -- 694
		self.bandArt, -- 695
		self.bandTexts, -- 696
		p, -- 697
		bandW, -- 698
		bandH, -- 699
		input.inputMode, -- 700
		input.gamepadLayout, -- 701
		safe -- 702
	) -- 702
	self.bandTexts:endFrame() -- 704
	self.bandArt:endFrame() -- 705
end -- 635
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 709
	local uiScale = math.max( -- 710
		0.25, -- 710
		math.min(w / 1280, h / 720) -- 710
	) -- 710
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 711
end -- 709
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 715
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 715
		return false -- 718
	end -- 718
	local useUiPtr = input.uiInside or input.uiPressed -- 720
	local ____useUiPtr_4 -- 721
	if useUiPtr then -- 721
		____useUiPtr_4 = input.uiInside -- 721
	else -- 721
		____useUiPtr_4 = input.inside -- 721
	end -- 721
	local inside = ____useUiPtr_4 -- 721
	local ____useUiPtr_5 -- 722
	if useUiPtr then -- 722
		____useUiPtr_5 = input.uiPressed -- 722
	else -- 722
		____useUiPtr_5 = input.fire.pressed -- 722
	end -- 722
	local pressed = ____useUiPtr_5 -- 722
	if not inside or not pressed then -- 722
		return false -- 724
	end -- 724
	local uiScale = math.max( -- 726
		0.25, -- 726
		math.min(w / 1280, h / 720) -- 726
	) -- 726
	local rawX = useUiPtr and input.uiX or input.mx -- 727
	local rawY = useUiPtr and input.uiY or input.my -- 728
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 729
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 730
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 731
	return rect.width > 0 and rect:containsPoint(pointer) -- 732
end -- 715
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 736
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 736
		return "none" -- 739
	end -- 739
	local hit = self.hud:getInteractPromptHit() -- 741
	if hit == nil then -- 741
		return "none" -- 743
	end -- 743
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 745
	local ____useUiPtr_6 -- 746
	if useUiPtr then -- 746
		____useUiPtr_6 = input.uiInside -- 746
	else -- 746
		____useUiPtr_6 = input.inside -- 746
	end -- 746
	local inside = ____useUiPtr_6 -- 746
	local ____useUiPtr_7 -- 747
	if useUiPtr then -- 747
		____useUiPtr_7 = input.uiPressed -- 747
	else -- 747
		____useUiPtr_7 = input.fire.pressed -- 747
	end -- 747
	local pressed = ____useUiPtr_7 -- 747
	local ____useUiPtr_8 -- 748
	if useUiPtr then -- 748
		____useUiPtr_8 = input.uiHeld -- 748
	else -- 748
		____useUiPtr_8 = input.fire.held -- 748
	end -- 748
	local held = ____useUiPtr_8 -- 748
	if not inside then -- 748
		return "none" -- 750
	end -- 750
	if hit.mode == "tap" and not pressed then -- 750
		return "none" -- 753
	end -- 753
	if hit.mode == "hold" and not held and not pressed then -- 753
		return "none" -- 756
	end -- 756
	local uiScale = math.max( -- 758
		0.25, -- 758
		math.min(w / 1280, h / 720) -- 758
	) -- 758
	local rawX = useUiPtr and input.uiX or input.mx -- 759
	local rawY = useUiPtr and input.uiY or input.my -- 760
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 761
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 762
end -- 736
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 765
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 766
end -- 765
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 770
	local offers = p:getStoryTalentOffers() -- 771
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 771
		return {} -- 773
	end -- 773
	local uiScale = math.max( -- 775
		0.25, -- 775
		math.min(w / 1280, h / 720) -- 775
	) -- 775
	return self.hud:talentCardRects( -- 776
		w / uiScale, -- 776
		h / uiScale, -- 776
		#offers, -- 776
		touchMode, -- 776
		self.stageVp.safeUi.top -- 776
	) -- 776
end -- 770
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 780
	if not p.escortFailed then -- 780
		return nil -- 782
	end -- 782
	local uiScale = math.max( -- 784
		0.25, -- 784
		math.min(w / 1280, h / 720) -- 784
	) -- 784
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 785
end -- 780
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 789
	if not p.escortFailed then -- 789
		return "" -- 791
	end -- 791
	if input.inputMode == "gamepad" and not input.uiPressed then -- 791
		return "" -- 794
	end -- 794
	local useUiPtr = input.uiInside or input.uiPressed -- 796
	local ____useUiPtr_9 -- 797
	if useUiPtr then -- 797
		____useUiPtr_9 = input.uiInside -- 797
	else -- 797
		____useUiPtr_9 = input.inside -- 797
	end -- 797
	local inside = ____useUiPtr_9 -- 797
	if not inside then -- 797
		return "" -- 799
	end -- 799
	local uiScale = math.max( -- 801
		0.25, -- 801
		math.min(w / 1280, h / 720) -- 801
	) -- 801
	local rawX = useUiPtr and input.uiX or input.mx -- 802
	local rawY = useUiPtr and input.uiY or input.my -- 803
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 804
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 805
	if btns.retry:containsPoint(pointer) then -- 805
		self.roguelikeUi.deathSelected = 0 -- 807
		return "retry" -- 808
	end -- 808
	if btns.title:containsPoint(pointer) then -- 808
		self.roguelikeUi.deathSelected = 1 -- 811
		return "title" -- 812
	end -- 812
	return "" -- 814
end -- 789
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 817
	if kind == "hover" then -- 817
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.wav", 0.5, 0.045) -- 819
	elseif kind == "confirm" then -- 819
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.wav", 0.72, 0.05) -- 821
	elseif kind == "back" then -- 821
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.wav", 0.66, 0.05) -- 823
	elseif kind == "start" then -- 823
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.wav", 0.82, 0.08) -- 825
	elseif kind == "pauseOpen" then -- 825
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.wav", 0.68, 0.08) -- 827
	elseif kind == "pauseClose" then -- 827
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.wav", 0.66, 0.08) -- 829
	elseif kind == "toggle" then -- 829
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.wav", 0.64, 0.04) -- 831
	end -- 831
end -- 817
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 836
	self:syncRuntimeHooks() -- 837
	local safeDt = math.min( -- 838
		0.05, -- 838
		math.max(0, dt) -- 838
	) -- 838
	self.time = self.time + safeDt -- 839
	if self.toastTimer > 0 then -- 839
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 841
	end -- 841
	if self.screen == "title" and self.boundPlay ~= nil then -- 841
		self.audio:stopRoomTransient() -- 844
		self.boundPlay = nil -- 845
	end -- 845
	self.audio:update(safeDt) -- 847
	self.xiaoman3d:hide() -- 848
	self.atmosphereGrade:clearPostEffect() -- 849
	self.cam.projection = nil -- 850
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 851
	self:setVisible(true) -- 852
	self:clearAll() -- 853
	self.bandRoot.visible = false -- 854
	local fullscreenMenu = self:shouldUseFullscreenUi() -- 855
	local uiScale = 0 -- 856
	local menuW = w -- 857
	local menuH = h -- 858
	local menuSafe = self.stageVp.safeUi -- 859
	if fullscreenMenu then -- 859
		self:useFullscreenTransform(true) -- 861
		uiScale = math.max(0.25, self.stageVp.uiFullScale) -- 862
		menuW = self.stageVp.fullW -- 863
		menuH = self.stageVp.fullH -- 864
		menuSafe = self:fullscreenSafeInsets() -- 865
	else -- 865
		self:useStageTransform() -- 867
		uiScale = self:resizeInterface(w, h) -- 868
	end -- 868
	local act = self.menus:updateAndDrawScreen( -- 870
		dt, -- 871
		self.screen, -- 872
		input, -- 873
		self.stage, -- 874
		self.bgDraw, -- 875
		self.bgGlow, -- 876
		self.backdropArt, -- 877
		self.uiArt, -- 878
		self.uiDraw, -- 879
		self.uiInkDraw, -- 880
		self.uiGlow, -- 881
		self.texts, -- 882
		menuW, -- 883
		menuH, -- 884
		uiScale, -- 885
		menuSafe -- 886
	) -- 886
	if self.screen == "title" then -- 886
		self.sceneFx:drawTitleAtmosphere( -- 889
			self.bgGlow, -- 890
			self.fgGlow, -- 891
			self.backdropArt, -- 892
			self.worldArt, -- 893
			fullscreenMenu and self.stageVp.fullW or w, -- 894
			fullscreenMenu and self.stageVp.fullH or h, -- 895
			self.time -- 896
		) -- 896
	end -- 896
	self:drawToast(menuW / uiScale) -- 899
	self:finishFrame() -- 900
	return act -- 901
end -- 836
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 905
	local offers = p:getStoryTalentOffers() -- 906
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 906
		return false -- 908
	end -- 908
	if input.inputMode == "gamepad" and not input.uiPressed then -- 908
		return false -- 911
	end -- 911
	local useUiPtr = input.uiInside or input.uiPressed -- 913
	local ____useUiPtr_10 -- 914
	if useUiPtr then -- 914
		____useUiPtr_10 = input.uiInside -- 914
	else -- 914
		____useUiPtr_10 = input.inside -- 914
	end -- 914
	local inside = ____useUiPtr_10 -- 914
	if not inside then -- 914
		return false -- 916
	end -- 916
	local uiScale = math.max( -- 918
		0.25, -- 918
		math.min(w / 1280, h / 720) -- 918
	) -- 918
	local uiW = w / uiScale -- 919
	local uiH = h / uiScale -- 920
	local rawX = useUiPtr and input.uiX or input.mx -- 921
	local rawY = useUiPtr and input.uiY or input.my -- 922
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 923
	local boxes = self.hud:talentCardRects( -- 924
		uiW, -- 924
		uiH, -- 924
		#offers, -- 924
		input:isTouchMode(), -- 924
		self.stageVp.safeUi.top -- 924
	) -- 924
	local i = 0 -- 925
	do -- 925
		i = 0 -- 926
		while i < #boxes do -- 926
			if boxes[i + 1]:containsPoint(pointer) then -- 926
				return p:chooseTalent(i) -- 928
			end -- 928
			i = i + 1 -- 926
		end -- 926
	end -- 926
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 932
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 933
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 934
end -- 905
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 939
	self:syncRuntimeHooks() -- 940
	self:setVisible(true) -- 941
	if self.boundPlay ~= p then -- 941
		self:bindPlay(p, w, h) -- 943
	end -- 943
	local pauseFullscreen = p.paused and self:shouldUseFullscreenUi(true) -- 946
	if not pauseFullscreen then -- 946
		self:useStageTransform() -- 948
	end -- 948
	local safeDt = math.min( -- 950
		0.05, -- 950
		math.max(0.001, dt) -- 950
	) -- 950
	if self.toastTimer > 0 then -- 950
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 952
	end -- 952
	self.audio:setPaused(p.paused) -- 954
	self.audio:setCameraRef( -- 955
		self.cam.x, -- 955
		w / math.max(0.25, self.cam.ppu) -- 955
	) -- 955
	self.audio:update(safeDt) -- 956
	local ev -- 958
	local worldDt = 0 -- 959
	local uiDt = 0 -- 960
	if not p.paused then -- 960
		ev = self.adapter:sample(p) -- 964
		local ____ev_shotFired_11 -- 965
		if ev.shotFired then -- 965
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 965
		else -- 965
			____ev_shotFired_11 = nil -- 965
		end -- 965
		local shotMuzzle = ____ev_shotFired_11 -- 965
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 966
		self.audio:ingestEvents(ev, p) -- 967
		if ev.playerHit then -- 967
			input:vibrate(0.036) -- 969
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 969
			input:vibrate(0.024) -- 971
		elseif ev.coverDeflect then -- 971
			input:vibrate(0.018) -- 973
		elseif ev.knockPulse then -- 973
			input:vibrate(0.014) -- 975
		end -- 975
	else -- 975
		ev = self.adapter:emptyFrame(p) -- 979
		self.narrative.wipeT = 0 -- 980
	end -- 980
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 983
	if not p.paused then -- 983
		local clampedScale = math.max( -- 985
			0, -- 985
			math.min(2, view.timeScale) -- 985
		) -- 985
		uiDt = safeDt -- 986
		worldDt = safeDt * clampedScale -- 987
	end -- 987
	local uiScale = self:resizeInterface(w, h) -- 990
	local uiW = w / uiScale -- 991
	local uiH = h / uiScale -- 992
	local ctx = { -- 994
		p = p, -- 995
		view = view, -- 996
		events = ev, -- 997
		input = input, -- 998
		cam = self.cam, -- 999
		audio = self.audio, -- 1000
		assets = self.worldArt, -- 1001
		backdropArt = self.backdropArt, -- 1002
		worldArt = self.worldArt, -- 1003
		uiArt = self.uiArt, -- 1004
		uiMask = self.uiMask, -- 1005
		dioramaBg = self.dioramaBg, -- 1006
		dioramaWorld = self.dioramaWorld, -- 1007
		dioramaFg = self.dioramaFg, -- 1008
		texts = self.texts, -- 1009
		worldDt = worldDt, -- 1010
		uiDt = uiDt, -- 1011
		w = w, -- 1012
		h = h, -- 1013
		uiW = uiW, -- 1014
		uiH = uiH, -- 1015
		uiScale = uiScale, -- 1016
		safeUi = self.stageVp.safeUi, -- 1017
		paused = p.paused -- 1018
	} -- 1018
	local i = 0 -- 1022
	do -- 1022
		i = 0 -- 1023
		while i < #self.plugins do -- 1023
			local pl = self.plugins[i + 1] -- 1024
			if pl.update ~= nil then -- 1024
				pl:update(ctx) -- 1026
			end -- 1026
			i = i + 1 -- 1023
		end -- 1023
	end -- 1023
	self.roguelikeUi:update(ctx) -- 1029
	if not p.paused then -- 1029
		self.time = self.time + worldDt -- 1032
		self.cam:update(worldDt, p, w, h) -- 1033
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 1034
		self.audio:setCameraRef( -- 1035
			self.cam.x, -- 1035
			w / math.max(0.25, self.cam.ppu) -- 1035
		) -- 1035
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 1036
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 1037
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 1038
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 1039
		if view.visualMode == "pixel" then -- 1039
			self.sceneFx:update(worldDt, p, self.cam) -- 1041
		end -- 1041
		self.vfx:update( -- 1043
			worldDt, -- 1043
			themeOf(p.room.key).ambient -- 1043
		) -- 1043
		self.hud:update(safeDt, p) -- 1044
		self.narrative:update( -- 1045
			safeDt, -- 1045
			p, -- 1045
			ev, -- 1045
			input.frameInteractPressed, -- 1045
			self.audio -- 1045
		) -- 1045
	else -- 1045
		self.cam:update(0, p, w, h) -- 1047
	end -- 1047
	self:clearAll() -- 1050
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 1052
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 1053
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 1054
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 1055
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 1056
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 1058
	if p.room.key == "outside" then -- 1058
		local beatTriggered = __TS__ArraySome( -- 1060
			ev.storyBeats, -- 1060
			function(____, b) return b.beat == "red_cart_memory" end -- 1060
		) -- 1060
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 1060
			self.outsideMemory3dDone = true -- 1062
			self.outsideMemory3dTimer = 0 -- 1063
		end -- 1063
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 1063
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 1066
			if self.outsideMemory3dTimer >= 1.85 then -- 1066
				self.outsideMemory3dTimer = -1 -- 1068
			end -- 1068
		end -- 1068
	else -- 1068
		self.outsideMemory3dTimer = -1 -- 1072
		self.outsideMemory3dDone = false -- 1073
	end -- 1073
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 1075
		0, -- 1076
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 1076
	) or rawClothMem -- 1076
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 1079
	local ____temp_12 -- 1087
	if towerLive ~= nil then -- 1087
		____temp_12 = towerLive.active -- 1087
	else -- 1087
		____temp_12 = false -- 1087
	end -- 1087
	local ____temp_20 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 1086
	local ____temp_13 -- 1093
	if gateDbg ~= nil then -- 1093
		____temp_13 = gateDbg.active -- 1093
	else -- 1093
		____temp_13 = false -- 1093
	end -- 1093
	local ____temp_15 = gateDbg ~= nil and gateDbg.morph or 0 -- 1094
	local ____temp_16 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 1095
	local ____temp_17 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 1096
	local ____temp_18 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 1097
	local ____temp_19 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 1098
	local ____temp_14 -- 1099
	if gateDbg ~= nil then -- 1099
		____temp_14 = gateDbg.behindGateSilent -- 1099
	else -- 1099
		____temp_14 = false -- 1099
	end -- 1099
	local camCue = {tower = ____temp_20, gate = { -- 1085
		active = ____temp_13, -- 1093
		morph = ____temp_15, -- 1094
		effectiveMorph = ____temp_16, -- 1095
		countTick = ____temp_17, -- 1096
		reunionPixelReturn = ____temp_18, -- 1097
		behindGateImpulse = ____temp_19, -- 1098
		behindGateSilent = ____temp_14 -- 1099
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 1099
	if use3D then -- 1099
		self.xiaoman3d:render( -- 1107
			p, -- 1107
			self.cam, -- 1107
			self.actors, -- 1107
			worldDt, -- 1107
			w, -- 1107
			h, -- 1107
			self.stageVp, -- 1107
			self.worldOverlayDraw, -- 1107
			camCue -- 1107
		) -- 1107
	else -- 1107
		self.xiaoman3d:hide() -- 1109
		self.cam.projection = nil -- 1110
		local backdropHandled = false -- 1113
		if view.visualMode == "pixel" and self.worldFacade:supports(p.room.key) then -- 1113
			backdropHandled = self.worldFacade:drawBackdrop( -- 1115
				self.bgDraw, -- 1115
				self.bgGlow, -- 1115
				self.backdropArt, -- 1115
				p, -- 1115
				self.cam, -- 1115
				self.time -- 1115
			) -- 1115
		end -- 1115
		if not backdropHandled then -- 1115
			do -- 1115
				i = 0 -- 1118
				while i < #self.plugins do -- 1118
					local pl = self.plugins[i + 1] -- 1119
					if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 1119
						backdropHandled = true -- 1121
					end -- 1121
					i = i + 1 -- 1118
				end -- 1118
			end -- 1118
		end -- 1118
		if not backdropHandled then -- 1118
			self.stage:drawBackdrop( -- 1126
				self.bgDraw, -- 1126
				self.bgGlow, -- 1126
				self.backdropArt, -- 1126
				p, -- 1126
				self.cam, -- 1126
				self.time -- 1126
			) -- 1126
		end -- 1126
		if view.visualMode == "pixel" then -- 1126
			self.escortWorld:drawBackdropOverlay( -- 1129
				self.bgDraw, -- 1129
				self.bgGlow, -- 1129
				self.backdropArt, -- 1129
				p, -- 1129
				self.cam, -- 1129
				self.time, -- 1129
				self.escortTowerDraw -- 1129
			) -- 1129
			self.sceneFx:drawBackdropFx( -- 1130
				self.bgDraw, -- 1130
				self.bgGlow, -- 1130
				self.backdropArt, -- 1130
				p, -- 1130
				self.cam -- 1130
			) -- 1130
		end -- 1130
		local worldHandled = false -- 1134
		do -- 1134
			i = 0 -- 1135
			while i < #self.plugins do -- 1135
				local pl = self.plugins[i + 1] -- 1136
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1136
					worldHandled = true -- 1138
				end -- 1138
				i = i + 1 -- 1135
			end -- 1135
		end -- 1135
		if not worldHandled then -- 1135
			self.stage:drawPlayableWorld( -- 1142
				self.groundDraw, -- 1143
				self.fgGlow, -- 1144
				self.worldArt, -- 1145
				p, -- 1146
				self.cam, -- 1147
				self.time, -- 1148
				self.occlusion, -- 1149
				worldDt, -- 1150
				self.groundArt, -- 1151
				self.fgDraw, -- 1152
				self.worldOverlayDraw -- 1153
			) -- 1153
		end -- 1153
		local propsHandled = false -- 1158
		do -- 1158
			i = 0 -- 1159
			while i < #self.plugins do -- 1159
				local pl = self.plugins[i + 1] -- 1160
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1160
					propsHandled = true -- 1162
				end -- 1162
				i = i + 1 -- 1159
			end -- 1159
		end -- 1159
		if not propsHandled then -- 1159
			self.props:drawAll( -- 1166
				self.fgDraw, -- 1166
				self.fgGlow, -- 1166
				self.worldArt, -- 1166
				p, -- 1166
				self.cam, -- 1166
				self.time, -- 1166
				self.occlusion, -- 1166
				worldDt, -- 1166
				self.groundArt -- 1166
			) -- 1166
		end -- 1166
		if view.visualMode == "pixel" then -- 1166
			self.escortWorld:drawWorldSetpieces( -- 1169
				self.fgDraw, -- 1169
				self.fgGlow, -- 1169
				self.worldArt, -- 1169
				p, -- 1169
				view, -- 1169
				self.cam, -- 1169
				self.time -- 1169
			) -- 1169
			self.sceneFx:drawWorldFx( -- 1170
				self.fgDraw, -- 1170
				self.fgGlow, -- 1170
				self.worldArt, -- 1170
				p, -- 1170
				self.cam -- 1170
			) -- 1170
		end -- 1170
		if view.visualMode ~= "museum" then -- 1170
			local pose -- 1175
			for ____, pl in ipairs(self.plugins) do -- 1176
				if pl.drawPartyPose ~= nil then -- 1176
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1178
					if pose ~= nil then -- 1178
						break -- 1179
					end -- 1179
				end -- 1179
			end -- 1179
			self.actors:drawAll( -- 1182
				self.worldOverlayDraw, -- 1182
				self.fgGlow, -- 1182
				self.worldArt, -- 1182
				p, -- 1182
				self.cam, -- 1182
				pose -- 1182
			) -- 1182
		end -- 1182
		do -- 1182
			i = 0 -- 1184
			while i < #self.plugins do -- 1184
				local pl = self.plugins[i + 1] -- 1185
				if pl.drawActorsOverlay ~= nil then -- 1185
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1187
				end -- 1187
				i = i + 1 -- 1184
			end -- 1184
		end -- 1184
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 1190
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 1193
		if view.visualMode == "pixel" then -- 1193
			self.worldFacade:drawInteriorCutaways( -- 1197
				self.worldOverlayDraw, -- 1197
				self.worldArt, -- 1197
				p, -- 1197
				self.cam, -- 1197
				worldDt -- 1197
			) -- 1197
			self.stage:drawForegroundFraming( -- 1198
				self.worldOverlayDraw, -- 1198
				w, -- 1198
				h, -- 1198
				p, -- 1198
				self.cam -- 1198
			) -- 1198
			self.escortWorld:drawForegroundFraming( -- 1199
				self.worldOverlayDraw, -- 1199
				self.fgGlow, -- 1199
				self.worldArt, -- 1199
				p, -- 1199
				self.cam, -- 1199
				self.time -- 1199
			) -- 1199
			self.sceneFx:drawForegroundWeather( -- 1200
				self.fgGlow, -- 1200
				p, -- 1200
				self.cam, -- 1200
				w, -- 1200
				h -- 1200
			) -- 1200
		end -- 1200
	end -- 1200
	self.atmosphereGrade:update( -- 1203
		worldDt, -- 1203
		p, -- 1203
		view, -- 1203
		use3D, -- 1203
		camCue -- 1203
	) -- 1203
	self.atmosphereGrade:drawOverlay( -- 1204
		self.worldOverlayDraw, -- 1204
		self.fgGlow, -- 1204
		p, -- 1204
		view, -- 1204
		w, -- 1204
		h, -- 1204
		use3D, -- 1204
		camCue -- 1204
	) -- 1204
	self.vfx:drawScreenVfx( -- 1205
		self.fgGlow, -- 1205
		w, -- 1205
		h, -- 1205
		p.room.key, -- 1205
		not use3D and view.visualMode ~= "pixel" -- 1205
	) -- 1205
	local action = {type = "none"} -- 1208
	if p.paused then -- 1208
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 1210
		if pauseFullscreen then -- 1210
			self:useFullscreenTransform(false) -- 1215
		end -- 1215
		local pauseScale = pauseFullscreen and math.max(0.25, self.stageVp.uiFullScale) or uiScale -- 1217
		local pauseW = pauseFullscreen and self.stageVp.uiFullW or uiW -- 1218
		local pauseH = pauseFullscreen and self.stageVp.uiFullH or uiH -- 1219
		local pauseSafe = pauseFullscreen and self:fullscreenSafeInsets() or self.stageVp.safeUi -- 1220
		action = self.menus:updateAndDrawPause( -- 1221
			safeDt, -- 1222
			input, -- 1223
			self.uiDraw, -- 1224
			self.uiInkDraw, -- 1225
			self.uiArt, -- 1226
			self.uiGlow, -- 1227
			self.texts, -- 1228
			pauseW, -- 1229
			pauseH, -- 1230
			pauseScale, -- 1231
			view.assistHintsEnabled, -- 1232
			function() -- 1233
				local next = self.contract:toggleAssistHints() -- 1234
				input.settings.assistHints = next -- 1235
				saveControlSettings(input.settings) -- 1236
			end, -- 1233
			pauseSafe, -- 1238
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1239
			view.roguelike.active, -- 1240
			function() -- 1241
				self.roguelikeUi:openLedger() -- 1242
			end, -- 1241
			canSaveCurrent, -- 1244
			p.room.key == "tutorial" -- 1245
		) -- 1245
	else -- 1245
		local cutsceneHandled = false -- 1249
		do -- 1249
			i = 0 -- 1250
			while i < #self.plugins do -- 1250
				local pl = self.plugins[i + 1] -- 1251
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1251
					self.uiDraw, -- 1253
					self.uiInkDraw, -- 1253
					self.uiArt, -- 1253
					self.uiGlow, -- 1253
					ctx -- 1253
				) then -- 1253
					cutsceneHandled = true -- 1254
				end -- 1254
				i = i + 1 -- 1250
			end -- 1250
		end -- 1250
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1258
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive() -- 1259
		if storyDlgActive and input.uiPressed then -- 1259
			p:advanceStoryDialog() -- 1261
			input.uiPressed = false -- 1262
			input.fire.pressed = false -- 1263
		end -- 1263
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1265
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1266
		local portraitBand = self.stageVp.isPortrait and self.stageVp.portraitUi -- 1267
		local bandActive = portraitBand and self.narrative.letterbox < 0.55 -- 1268
		if not cutsceneHandled and not roguelikeModal then -- 1268
			local ____touchOverlayVisible_21 -- 1270
			if touchOverlayVisible then -- 1270
				____touchOverlayVisible_21 = input:getTouchPauseAvoidUi() -- 1270
			else -- 1270
				____touchOverlayVisible_21 = 0 -- 1270
			end -- 1270
			local touchPauseAvoidUi = ____touchOverlayVisible_21 -- 1270
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1271
			local ____useHudPtr_22 -- 1272
			if useHudPtr then -- 1272
				____useHudPtr_22 = input.uiInside -- 1272
			else -- 1272
				____useHudPtr_22 = input.inside -- 1272
			end -- 1272
			local hudPtrInside = ____useHudPtr_22 -- 1272
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1273
			if not storyDlgActive then -- 1273
				self.hud:draw( -- 1275
					self.uiDraw, -- 1276
					self.uiInkDraw, -- 1277
					self.uiArt, -- 1278
					self.uiGlow, -- 1279
					self.texts, -- 1280
					p, -- 1281
					self.cam, -- 1282
					self.vfx, -- 1283
					self.narrative.letterbox, -- 1284
					uiScale, -- 1285
					view.assistHintsEnabled, -- 1286
					true, -- 1287
					input.inputMode, -- 1288
					input.gamepadLayout, -- 1289
					self.stageVp.safeUi, -- 1290
					input.retryHoldProgress, -- 1291
					touchOverlayVisible, -- 1292
					hudPtr, -- 1293
					hudPtrInside, -- 1294
					touchPauseAvoidUi, -- 1295
					not portraitBand -- 1295
				) -- 1295
			end -- 1295
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1295
				local wpAlpha = math.max( -- 1305
					0, -- 1305
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1305
				) -- 1305
				self.waypoints:draw( -- 1306
					safeDt, -- 1307
					self.uiDraw, -- 1308
					self.uiInkDraw, -- 1309
					self.uiArt, -- 1310
					self.uiGlow, -- 1311
					self.texts, -- 1312
					p, -- 1313
					self.cam, -- 1314
					guideState.waypoints, -- 1315
					uiW, -- 1316
					uiH, -- 1317
					uiScale, -- 1318
					input.inputMode, -- 1319
					self.stageVp.safeUi, -- 1320
					touchOverlayVisible, -- 1321
					self.hud:hasActiveWorldPrompt(), -- 1322
					wpAlpha -- 1323
				) -- 1323
			end -- 1323
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1326
			local savedBannerT = self.narrative.bannerT -- 1327
			if suppressBanner then -- 1327
				self.narrative.bannerT = 0 -- 1329
			end -- 1329
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1331
			self.narrative:draw( -- 1332
				self.uiDraw, -- 1333
				self.uiInkDraw, -- 1334
				self.uiGlow, -- 1335
				self.uiArt, -- 1336
				self.texts, -- 1337
				p, -- 1338
				uiW, -- 1339
				uiH, -- 1340
				view.assistHintsEnabled, -- 1341
				input.inputMode, -- 1342
				input.gamepadLayout, -- 1343
				self.stageVp.safeUi, -- 1344
				self.cam, -- 1345
				uiScale, -- 1346
				self.hud:getInteractPromptHit() ~= nil, -- 1347
				use3D, -- 1348
				hasRouteTrackTop, -- 1349
				guideState, -- 1350
				bandActive -- 1351
			) -- 1351
			if suppressBanner then -- 1351
				self.narrative.bannerT = savedBannerT -- 1354
			end -- 1354
		elseif cutsceneHandled then -- 1354
			if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1354
				self.waypoints:draw( -- 1359
					safeDt, -- 1360
					self.uiDraw, -- 1361
					self.uiInkDraw, -- 1362
					self.uiArt, -- 1363
					self.uiGlow, -- 1364
					self.texts, -- 1365
					p, -- 1366
					self.cam, -- 1367
					guideState.waypoints, -- 1368
					uiW, -- 1369
					uiH, -- 1370
					uiScale, -- 1371
					input.inputMode, -- 1372
					self.stageVp.safeUi, -- 1373
					touchOverlayVisible, -- 1374
					false, -- 1375
					0.96 -- 1376
				) -- 1376
				self.narrative:drawPrologueEscapeGuide( -- 1378
					self.uiDraw, -- 1379
					self.uiInkDraw, -- 1380
					self.uiGlow, -- 1381
					self.uiArt, -- 1382
					self.texts, -- 1383
					p, -- 1384
					uiW, -- 1385
					uiH, -- 1386
					input.inputMode, -- 1387
					input.gamepadLayout, -- 1388
					self.stageVp.safeUi, -- 1389
					guideState -- 1390
				) -- 1390
			end -- 1390
			self.narrative:drawCutsceneDialogue( -- 1394
				self.uiDraw, -- 1395
				self.uiInkDraw, -- 1396
				self.uiArt, -- 1397
				self.texts, -- 1398
				p, -- 1399
				uiW, -- 1400
				uiH, -- 1401
				self.stageVp.safeUi, -- 1402
				self.uiGlow -- 1403
			) -- 1403
		end -- 1403
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1407
		do -- 1407
			i = 0 -- 1408
			while i < #self.plugins do -- 1408
				local pl = self.plugins[i + 1] -- 1409
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1409
					self.uiDraw, -- 1411
					self.uiInkDraw, -- 1411
					self.uiArt, -- 1411
					self.uiGlow, -- 1411
					ctx -- 1411
				) then -- 1411
					suppressReticle = true -- 1412
				end -- 1412
				i = i + 1 -- 1408
			end -- 1408
		end -- 1408
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1408
			self.uiDraw, -- 1416
			self.uiInkDraw, -- 1416
			self.uiArt, -- 1416
			self.uiGlow, -- 1416
			ctx -- 1416
		) then -- 1416
			suppressReticle = true -- 1417
		end -- 1417
		local ____temp_26 = not suppressReticle -- 1419
		if ____temp_26 then -- 1419
			local ____temp_25 = p.room.key == "tutorial" -- 1419
			if ____temp_25 then -- 1419
				local ____opt_23 = p.tutorialGuide -- 1419
				____temp_25 = (____opt_23 and ____opt_23.completed) == true -- 1419
			end -- 1419
			____temp_26 = not ____temp_25 -- 1419
		end -- 1419
		if ____temp_26 then -- 1419
			self.hud:drawReticleOverlay( -- 1420
				self.uiInkDraw, -- 1421
				self.uiArt, -- 1422
				self.uiGlow, -- 1423
				p, -- 1424
				self.cam, -- 1425
				self.vfx, -- 1426
				self.narrative.letterbox, -- 1427
				uiScale, -- 1428
				input:isTouchMode() -- 1429
			) -- 1429
		end -- 1429
		if p.room.key == "tutorial" then -- 1429
			action = self:drawTutorialStageUi( -- 1435
				p, -- 1435
				input, -- 1435
				uiW, -- 1435
				uiH, -- 1435
				uiScale, -- 1435
				touchOverlayVisible -- 1435
			) -- 1435
		else -- 1435
			self:updateAndDrawJitTip( -- 1438
				p, -- 1439
				input, -- 1440
				uiDt, -- 1441
				uiW, -- 1442
				uiH, -- 1443
				uiScale, -- 1444
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1445
			) -- 1445
		end -- 1445
		if view.isRehearsal then -- 1445
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1451
			drawSilkVeil( -- 1452
				self.uiDraw, -- 1452
				self.uiArt, -- 1452
				"rehearsal_tag_veil", -- 1452
				uiW * 0.5, -- 1452
				uiH - 22 - self.stageVp.safeUi.top, -- 1452
				168, -- 1452
				26, -- 1452
				PALETTE.inkWarm, -- 1452
				0.74, -- 1452
				8 -- 1452
			) -- 1452
			self.texts:put( -- 1453
				"xs", -- 1453
				badgeText, -- 1453
				uiW * 0.5, -- 1453
				uiH - 22 - self.stageVp.safeUi.top, -- 1453
				toColor(PALETTE.amberCore), -- 1453
				0.5, -- 1453
				0.5, -- 1453
				"Center", -- 1453
				1.2, -- 1453
				0.92, -- 1453
				0.08 -- 1453
			) -- 1453
		end -- 1453
	end -- 1453
	self:renderPortraitBand(p, input, view.assistHintsEnabled, action.type == "none") -- 1457
	self:drawToast(pauseFullscreen and self.stageVp.uiFullW or uiW) -- 1458
	self:finishFrame() -- 1459
	return action -- 1460
end -- 939
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1464
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1472
	local ____useUiPtr_27 -- 1473
	if useUiPtr then -- 1473
		____useUiPtr_27 = input.uiInside -- 1473
	else -- 1473
		____useUiPtr_27 = input.inside -- 1473
	end -- 1473
	local ptrInside = ____useUiPtr_27 -- 1473
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1474
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1475
	local ____opt_28 = p.tutorialGuide -- 1475
	if (____opt_28 and ____opt_28.completed) == true then -- 1475
		local dlgW = math.min(580, uiW - 96) -- 1479
		local dlgH = 264 -- 1480
		local dlgX = (uiW - dlgW) * 0.5 -- 1481
		local dlgY = (uiH - dlgH) * 0.5 -- 1482
		local btnW = 204 -- 1483
		local btnH = 42 -- 1484
		local btnGap = 28 -- 1485
		local btnY = dlgY + 34 -- 1486
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1487
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1488
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1489
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1490
		if input.navLeft or input.navPrevTab then -- 1490
			self.tutorialDoneSel = 0 -- 1493
		elseif input.navRight or input.navNextTab then -- 1493
			self.tutorialDoneSel = 1 -- 1495
		elseif hit0 then -- 1495
			self.tutorialDoneSel = 0 -- 1497
		elseif hit1 then -- 1497
			self.tutorialDoneSel = 1 -- 1499
		end -- 1499
		self.uiDraw:drawRect( -- 1502
			Rect(0, 0, uiW, uiH), -- 1502
			Color(7, 10, 16, 178) -- 1502
		) -- 1502
		self.uiDraw:drawRect( -- 1503
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1503
			Color(14, 18, 28, 246) -- 1503
		) -- 1503
		drawFiligreeCorners( -- 1504
			self.uiInkDraw, -- 1504
			self.uiArt, -- 1504
			"tut_done_frame", -- 1504
			dlgX, -- 1504
			dlgY, -- 1504
			dlgW, -- 1504
			dlgH, -- 1504
			PALETTE.amberCore, -- 1504
			0.88, -- 1504
			28, -- 1504
			true, -- 1504
			5 -- 1504
		) -- 1504
		self.texts:put( -- 1505
			"lg", -- 1505
			"初演成器 · 准备启程", -- 1505
			uiW * 0.5, -- 1505
			dlgY + dlgH - 42, -- 1505
			toColor(PALETTE.textBright), -- 1505
			0.5, -- 1505
			0.5, -- 1505
			"Center", -- 1505
			3, -- 1505
			0.98, -- 1505
			0.1 -- 1505
		) -- 1505
		drawHairline( -- 1506
			self.uiInkDraw, -- 1506
			self.uiArt, -- 1506
			"tut_done_div", -- 1506
			uiW * 0.5, -- 1506
			dlgY + dlgH - 70, -- 1506
			dlgW - 88, -- 1506
			PALETTE.silkDim, -- 1506
			0.58, -- 1506
			true, -- 1506
			4 -- 1506
		) -- 1506
		self.texts:put( -- 1507
			"sm", -- 1507
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1507
			uiW * 0.5, -- 1507
			dlgY + dlgH - 106, -- 1507
			toColor(PALETTE.amberCore), -- 1507
			0.5, -- 1507
			0.5, -- 1507
			"Center", -- 1507
			0.8, -- 1507
			0.96, -- 1507
			0.08 -- 1507
		) -- 1507
		self.texts:put( -- 1508
			"xs", -- 1508
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1508
			uiW * 0.5, -- 1508
			dlgY + dlgH - 134, -- 1508
			toColor(PALETTE.textMid), -- 1508
			0.5, -- 1508
			0.5, -- 1508
			"Center", -- 1508
			0.4, -- 1508
			0.9, -- 1508
			0.08 -- 1508
		) -- 1508
		local function drawBtn(box, label, selected, primary) -- 1510
			if selected and primary then -- 1510
				fillRadialGlow( -- 1512
					self.uiGlow, -- 1512
					box.x + box.width * 0.5, -- 1512
					box.y + box.height * 0.5, -- 1512
					box.width * 0.55, -- 1512
					28, -- 1512
					toColor(PALETTE.rouge, 54), -- 1512
					Color(182, 58, 56, 0), -- 1512
					12 -- 1512
				) -- 1512
			end -- 1512
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1514
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1517
			self.uiInkDraw:drawRect( -- 1518
				box, -- 1518
				fill, -- 1518
				selected and 1.3 or 0.9, -- 1518
				toColor(bd, selected and 238 or 145) -- 1518
			) -- 1518
			self.texts:put( -- 1519
				"sm", -- 1519
				label, -- 1519
				box.x + box.width * 0.5, -- 1519
				box.y + box.height * 0.5, -- 1519
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1519
				0.5, -- 1519
				0.5, -- 1519
				"Center", -- 1519
				1.4, -- 1519
				selected and 1 or 0.86, -- 1519
				0.08 -- 1519
			) -- 1519
		end -- 1510
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1521
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1522
		if input.navBack or input.uiRightPressed then -- 1522
			self:playMenuUiSound("back") -- 1525
			return {type = "toTitle"} -- 1526
		end -- 1526
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1526
			input.fire.pressed = false -- 1529
			input.uiPressed = false -- 1530
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1531
			self:playMenuUiSound(goStart and "start" or "back") -- 1532
			return {type = goStart and "start" or "toTitle"} -- 1533
		end -- 1533
		return {type = "none"} -- 1535
	end -- 1535
	local safe = self.stageVp.safeUi -- 1539
	local btnW = 78 -- 1540
	local btnH = 26 -- 1541
	local gap = 8 -- 1542
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1543
	local rightEdge = uiW - 32 - safe.right -- 1544
	local skipBox = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH) -- 1545
	local resetBox = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1546
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1547
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1548
	self.uiDraw:drawRect( -- 1550
		resetBox, -- 1550
		Color(14, 18, 28, resetHover and 228 or 178), -- 1550
		0.9, -- 1550
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1550
	) -- 1550
	self.texts:put( -- 1551
		"xs", -- 1551
		"重练本节", -- 1551
		resetBox.x + btnW * 0.5, -- 1551
		topY, -- 1551
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1551
		0.5, -- 1551
		0.5, -- 1551
		"Center", -- 1551
		0.4, -- 1551
		0.94, -- 1551
		0.08 -- 1551
	) -- 1551
	self.uiDraw:drawRect( -- 1553
		skipBox, -- 1553
		Color(24, 18, 22, skipHover and 232 or 184), -- 1553
		0.9, -- 1553
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1553
	) -- 1553
	self.texts:put( -- 1554
		"xs", -- 1554
		"跳过本节", -- 1554
		skipBox.x + btnW * 0.5, -- 1554
		topY, -- 1554
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1554
		0.5, -- 1554
		0.5, -- 1554
		"Center", -- 1554
		0.4, -- 1554
		0.96, -- 1554
		0.08 -- 1554
	) -- 1554
	if clicked and resetHover then -- 1554
		input.fire.pressed = false -- 1557
		input.fire.held = false -- 1558
		input.uiPressed = false -- 1559
		self:playMenuUiSound("toggle") -- 1560
		return {type = "tutorialResetStep"} -- 1561
	end -- 1561
	if clicked and skipHover then -- 1561
		input.fire.pressed = false -- 1564
		input.fire.held = false -- 1565
		input.uiPressed = false -- 1566
		self:playMenuUiSound("confirm") -- 1567
		return {type = "tutorialSkipStep"} -- 1568
	end -- 1568
	return {type = "none"} -- 1570
end -- 1464
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1574
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1574
		input.settings.reloadTipSeen = true -- 1585
		saveControlSettings(input.settings) -- 1586
		if self.jitTip.activeKind == "reload" then -- 1586
			self.jitTip:dismiss() -- 1588
		end -- 1588
	end -- 1588
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1588
		input.settings.craftTipSeen = true -- 1592
		saveControlSettings(input.settings) -- 1593
		if self.jitTip.activeKind == "craft" then -- 1593
			self.jitTip:dismiss() -- 1595
		end -- 1595
	end -- 1595
	if not input.settings.assistHints then -- 1595
		self.jitTip:dismiss() -- 1600
		return -- 1601
	end -- 1601
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1601
		return -- 1605
	end -- 1605
	if self.jitTip.activeKind == nil then -- 1605
		local ____opt_30 = p.room.campaign -- 1605
		if (____opt_30 and ____opt_30.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1605
			self.jitTip:show("reload") -- 1610
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1610
			self.jitTip:show("craft") -- 1612
		end -- 1612
	end -- 1612
	local kind = self.jitTip.activeKind -- 1616
	if kind == nil then -- 1616
		return -- 1617
	end -- 1617
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1619
	local ____useUiPtr_32 -- 1620
	if useUiPtr then -- 1620
		____useUiPtr_32 = input.uiInside -- 1620
	else -- 1620
		____useUiPtr_32 = input.inside -- 1620
	end -- 1620
	local ptrInside = ____useUiPtr_32 -- 1620
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1621
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1622
	local res = self.jitTip:updateAndDraw( -- 1624
		{ -- 1625
			dt = uiDt, -- 1626
			inside = ptrInside, -- 1627
			pointer = ptr, -- 1628
			click = clicked, -- 1629
			mode = input.inputMode, -- 1630
			layout = input.settings.gamepadLayout, -- 1631
			safe = self.stageVp.safeUi -- 1632
		}, -- 1632
		self.uiDraw, -- 1634
		self.uiInkDraw, -- 1635
		self.uiArt, -- 1636
		self.uiGlow, -- 1637
		self.texts, -- 1638
		uiW, -- 1639
		uiH, -- 1640
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1641
	) -- 1641
	if res == "dismissed" then -- 1641
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1641
			input.settings.reloadTipSeen = true -- 1646
			saveControlSettings(input.settings) -- 1647
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1647
			input.settings.craftTipSeen = true -- 1649
			saveControlSettings(input.settings) -- 1650
		end -- 1650
		if clicked then -- 1650
			input.fire.pressed = false -- 1653
			input.uiPressed = false -- 1654
		end -- 1654
	elseif res == "consumed" and clicked then -- 1654
		input.fire.pressed = false -- 1657
		input.uiPressed = false -- 1658
	end -- 1658
end -- 1574
return ____exports -- 1574
