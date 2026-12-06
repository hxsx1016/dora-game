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
		if inp.settings.muted and not self.audio:isAllMuted() then -- 154
			inp.settings.muted = false -- 156
			saveControlSettings(inp.settings) -- 157
		end -- 157
	end -- 153
	self.menus.onAssistSettingsChanged = function(____, inp) -- 160
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 161
	end -- 160
	self.menus.onControlSettingsChanged = function(____, inp, rowId) -- 163
		if rowId == "modeLock" then -- 163
			if inp:isModeLocked() then -- 163
				self:showToast( -- 166
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换", -- 166
					2.2 -- 166
				) -- 166
			else -- 166
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2) -- 168
			end -- 168
		elseif rowId == "modeSelect" then -- 168
			self:showToast( -- 171
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁", -- 171
				2.4 -- 171
			) -- 171
		end -- 171
	end -- 163
	local additive = BlendFunc("SrcAlpha", "One") -- 175
	self.bgDraw = DrawNode() -- 177
	self.bgDraw.order = 10 -- 178
	self.bgDraw:addTo(self.layerRoot) -- 179
	self.escortTowerDraw = DrawNode() -- 182
	self.escortTowerDraw.order = 13 -- 183
	self.escortTowerDraw:addTo(self.layerRoot) -- 184
	self.bgGlow = DrawNode() -- 186
	self.bgGlow.order = 15 -- 187
	self.bgGlow.blendFunc = additive -- 188
	self.bgGlow:addTo(self.layerRoot) -- 189
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 191
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 192
	self.groundDraw = DrawNode() -- 194
	self.groundDraw.order = 20 -- 195
	self.groundDraw:addTo(self.layerRoot) -- 196
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 197
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 198
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 199
	self.worldOverlayDraw = DrawNode() -- 200
	self.worldOverlayDraw.order = 33 -- 201
	self.worldOverlayDraw:addTo(self.layerRoot) -- 202
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 203
	self.fgDraw = DrawNode() -- 205
	self.fgDraw.order = 30 -- 206
	self.fgDraw:addTo(self.layerRoot) -- 207
	self.fgGlow = DrawNode() -- 209
	self.fgGlow.order = 35 -- 210
	self.fgGlow.blendFunc = additive -- 211
	self.fgGlow:addTo(self.layerRoot) -- 212
	self.uiLayer = Node() -- 216
	self.uiLayer.order = 52 -- 217
	self.uiLayer:addTo(parent) -- 218
	self.uiDraw = DrawNode() -- 220
	self.uiDraw.order = 0 -- 221
	self.uiDraw:addTo(self.uiLayer) -- 222
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 224
	self.uiInkDraw = DrawNode() -- 226
	self.uiInkDraw.order = 4 -- 227
	self.uiInkDraw:addTo(self.uiLayer) -- 228
	self.uiGlow = DrawNode() -- 230
	self.uiGlow.order = 6 -- 231
	self.uiGlow.blendFunc = additive -- 232
	self.uiGlow:addTo(self.uiLayer) -- 233
	self.uiMask = DrawNode() -- 235
	self.uiMask.order = 8 -- 236
	self.uiMask:addTo(self.uiLayer) -- 237
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 239
	self.bandRoot = Node() -- 242
	self.bandRoot.order = 51 -- 243
	self.bandRoot.visible = false -- 244
	self.bandRoot:addTo(parent) -- 245
	self.bandDraw = DrawNode() -- 246
	self.bandDraw.order = 0 -- 247
	self.bandDraw:addTo(self.bandRoot) -- 248
	self.bandArt = __TS__New(AssetSlotHost, self.bandRoot, 2) -- 249
	self.bandInk = DrawNode() -- 250
	self.bandInk.order = 4 -- 251
	self.bandInk:addTo(self.bandRoot) -- 252
	self.bandGlow = DrawNode() -- 253
	self.bandGlow.order = 6 -- 254
	self.bandGlow.blendFunc = additive -- 255
	self.bandGlow:addTo(self.bandRoot) -- 256
	self.bandTexts = __TS__New(TextPool, self.bandRoot, 10, { -- 257
		xs = 24, -- 257
		sm = 10, -- 257
		md = 8, -- 257
		lg = 2, -- 257
		seal = 4, -- 257
		sealLg = 2 -- 257
	}) -- 257
	self.roguelikeUi = __TS__New( -- 261
		RoguelikeUiPlugin, -- 261
		self.contract, -- 262
		function() return self.hud.talentSelected end, -- 263
		function(idx) -- 264
			self.hud.talentSelected = idx -- 265
		end -- 264
	) -- 264
	self.hud.roguelikeUiHandled = true -- 268
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 269
		w, -- 270
		h, -- 270
		count, -- 270
		touchMode, -- 270
		safeTop -- 270
	) end -- 270
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 284
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 285
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 286
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 287
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 288
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 289
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 290
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 291
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 292
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 293
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 294
end -- 134
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 298
	local i = 0 -- 299
	do -- 299
		i = 0 -- 300
		while i < #self.plugins do -- 300
			if self.plugins[i + 1].id == plugin.id then -- 300
				self.plugins[i + 1] = plugin -- 302
				self:syncRuntimeHooks() -- 303
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 303
					plugin:onBindPlay( -- 305
						self.boundPlay, -- 305
						self.contract:peekSnapshot(self.boundPlay) -- 305
					) -- 305
				end -- 305
				return -- 307
			end -- 307
			i = i + 1 -- 300
		end -- 300
	end -- 300
	local ____self_plugins_0 = self.plugins -- 300
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 310
	self:syncRuntimeHooks() -- 311
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 311
		plugin:onBindPlay( -- 313
			self.boundPlay, -- 313
			self.contract:peekSnapshot(self.boundPlay) -- 313
		) -- 313
	end -- 313
end -- 298
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 318
	local w = 0 -- 319
	local i = 0 -- 320
	do -- 320
		i = 0 -- 321
		while i < #self.plugins do -- 321
			if self.plugins[i + 1].id ~= id then -- 321
				self.plugins[w + 1] = self.plugins[i + 1] -- 323
				w = w + 1 -- 324
			end -- 324
			i = i + 1 -- 321
		end -- 321
	end -- 321
	__TS__ArraySetLength(self.plugins, w) -- 321
	self:syncRuntimeHooks() -- 328
end -- 318
function WatchFrontend.prototype.getPlugin(self, id) -- 332
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 332
		return self.roguelikeUi -- 334
	end -- 334
	local i = 0 -- 336
	do -- 336
		i = 0 -- 337
		while i < #self.plugins do -- 337
			if self.plugins[i + 1].id == id then -- 337
				return self.plugins[i + 1] -- 339
			end -- 339
			i = i + 1 -- 337
		end -- 337
	end -- 337
	return nil -- 342
end -- 332
function WatchFrontend.prototype.getPlugins(self) -- 345
	return self.plugins -- 346
end -- 345
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 350
	local pl = self:getPlugin("fe-02-reload-wheel") -- 351
	if pl == nil or pl.getState == nil then -- 351
		return nil -- 353
	end -- 353
	local st = pl:getState() -- 355
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 356
end -- 350
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 359
	local pl = self:getPlugin("fe-02-craft-bench") -- 360
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 361
end -- 359
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 364
	local pl = self:getPlugin("fe-02-craft-bench") -- 365
	local ____temp_1 -- 366
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 366
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 366
	else -- 366
		____temp_1 = false -- 366
	end -- 366
	return ____temp_1 -- 366
end -- 364
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 369
	local pl = self:getPlugin("fe-02-craft-bench") -- 370
	local ____temp_2 -- 371
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 371
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 371
	else -- 371
		____temp_2 = false -- 371
	end -- 371
	return ____temp_2 -- 371
end -- 369
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 379
	local g = _G -- 380
	local ____temp_3 -- 381
	if g.package ~= nil then -- 381
		____temp_3 = g.package.loaded -- 381
	else -- 381
		____temp_3 = nil -- 381
	end -- 381
	local loaded = ____temp_3 -- 381
	if loaded == nil then -- 381
		return -- 383
	end -- 383
	local rawFe = loaded["watch.fe"] -- 385
	if rawFe ~= nil and type(rawFe) == "table" then -- 385
		local watchFe = rawFe -- 387
		if watchFe.contract ~= self.contract then -- 387
			watchFe.contract = self.contract -- 389
			watchFe.audio = self.audio -- 390
			watchFe.soundscape = self.soundscape -- 391
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 392
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 393
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 394
		end -- 394
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 396
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 397
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 398
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 399
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 400
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 401
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 402
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 403
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 404
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 405
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 406
		watchFe.roguelikeUi = self.roguelikeUi -- 407
	end -- 407
end -- 379
function WatchFrontend.prototype.applyStageUi(self) -- 412
	local vp = self.stageVp -- 413
	local scale = math.max( -- 414
		0.25, -- 414
		math.min(vp.stageW / 1280, vp.stageH / 720) -- 414
	) -- 414
	self.uiLayer.position = Vec2(vp.stageX, vp.stageY) -- 415
	self.uiLayer.scaleX = scale -- 416
	self.uiLayer.scaleY = scale -- 417
	self.fullscreenUi = false -- 418
	self.uiSafe = vp.safeUi -- 419
end -- 412
function WatchFrontend.prototype.applyFullscreenUi(self) -- 423
	local vp = self.stageVp -- 424
	local scale = math.max(0.25, vp.uiFullScale) -- 425
	self.uiLayer.position = Vec2(0, 0) -- 426
	self.uiLayer.scaleX = scale -- 427
	self.uiLayer.scaleY = scale -- 428
	self.fullscreenUi = true -- 429
	self.uiSafe = self:fullscreenSafeInsets() -- 430
end -- 423
function WatchFrontend.prototype.fullscreenSafeInsets(self) -- 434
	local vp = self.stageVp -- 435
	local scale = math.max(0.25, vp.uiFullScale) -- 436
	return { -- 437
		left = math.min( -- 438
			160, -- 438
			math.max(0, vp.safe.left) / scale -- 438
		), -- 438
		right = math.min( -- 439
			160, -- 439
			math.max(0, vp.safe.right) / scale -- 439
		), -- 439
		top = math.min( -- 440
			160, -- 440
			math.max(0, vp.safe.top) / scale -- 440
		), -- 440
		bottom = math.min( -- 441
			160, -- 441
			math.max(0, vp.safe.bottom) / scale -- 441
		) -- 441
	} -- 441
end -- 434
function WatchFrontend.prototype.shouldUseFullscreenUi(self, pausedPlay) -- 446
	if pausedPlay == nil then -- 446
		pausedPlay = false -- 446
	end -- 446
	local vp = self.stageVp -- 447
	if not vp.isPortrait or not vp.portraitUi then -- 447
		return false -- 449
	end -- 449
	if self.screen ~= "play" then -- 449
		return true -- 452
	end -- 452
	return pausedPlay -- 454
end -- 446
function WatchFrontend.prototype.useStageTransform(self) -- 458
	if not self.stageTransformActive then -- 458
		self.stageTransformActive = true -- 460
		self.layerRoot.position = Vec2(self.stageVp.stageX, self.stageVp.stageY) -- 461
		self:drawStageMatte(self.stageVp) -- 462
	end -- 462
	self:applyStageUi() -- 464
end -- 458
function WatchFrontend.prototype.useFullscreenTransform(self, takeLayerRoot) -- 468
	self.stageTransformActive = false -- 469
	if takeLayerRoot then -- 469
		self.layerRoot.position = Vec2(0, 0) -- 471
		self.stageMatte:clear() -- 472
	end -- 472
	self:applyFullscreenUi() -- 474
end -- 468
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 477
	local scale = math.max( -- 478
		0.25, -- 478
		math.min(w / 1280, h / 720) -- 478
	) -- 478
	self.uiLayer.scaleX = scale -- 479
	self.uiLayer.scaleY = scale -- 480
	return scale -- 481
end -- 477
function WatchFrontend.prototype.setVisible(self, v) -- 485
	self.layerRoot.visible = v -- 486
	self.stageMatte.visible = v -- 487
	if not v then -- 487
		self.xiaoman3d:hide() -- 489
		self.cam.projection = nil -- 490
		self.texts:hideAll() -- 491
	end -- 491
end -- 485
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 496
	self:syncRuntimeHooks() -- 497
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 498
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 499
	self.boundPlay = p -- 500
	p.useEscortDeathSummary = true -- 501
	p:openTalentDraft() -- 502
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 503
	self.xiaoman3d:hide() -- 504
	self.cam.projection = nil -- 505
	self.cam:snap(p, w, h) -- 506
	self.adapter:reset(p) -- 507
	self.contract:resetForRoom(p) -- 508
	self.audio:stopRoomTransient() -- 509
	self.soundscape:resetForRoom(p) -- 510
	self.actors:reset(p) -- 511
	self.sceneFx:reset(p.room.key) -- 512
	self.atmosphereGrade:reset() -- 513
	self.outsideMemory3dTimer = -1 -- 514
	self.outsideMemory3dDone = false -- 515
	self.occlusion:reset() -- 516
	self.vfx:reset() -- 517
	self.hud:reset(p) -- 518
	self.waypoints:reset() -- 519
	self.jitTip:dismiss() -- 520
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 521
	local initView = self.contract:peekSnapshot(p) -- 523
	if #self.plugins > 0 then -- 523
		local i = 0 -- 525
		do -- 525
			i = 0 -- 526
			while i < #self.plugins do -- 526
				local pl = self.plugins[i + 1] -- 527
				if pl.onBindPlay ~= nil then -- 527
					pl:onBindPlay(p, initView) -- 529
				end -- 529
				i = i + 1 -- 526
			end -- 526
		end -- 526
	end -- 526
	self.roguelikeUi:onBindPlay(p, initView) -- 533
end -- 496
function WatchFrontend.prototype.clearAll(self) -- 536
	self.bgDraw:clear() -- 537
	self.escortTowerDraw:clear() -- 538
	self.bgGlow:clear() -- 539
	self.groundDraw:clear() -- 540
	self.fgDraw:clear() -- 541
	self.worldOverlayDraw:clear() -- 542
	self.fgGlow:clear() -- 543
	self.uiDraw:clear() -- 544
	self.uiInkDraw:clear() -- 545
	self.uiGlow:clear() -- 546
	self.uiMask:clear() -- 547
	self.backdropArt:beginFrame() -- 548
	self.groundArt:beginFrame() -- 549
	self.dioramaBg:beginFrame() -- 550
	self.dioramaWorld:beginFrame() -- 551
	self.dioramaFg:beginFrame() -- 552
	self.worldArt:beginFrame() -- 553
	self.uiArt:beginFrame() -- 554
	self.texts:beginFrame() -- 555
end -- 536
function WatchFrontend.prototype.finishFrame(self) -- 558
	self.backdropArt:endFrame() -- 559
	self.groundArt:endFrame() -- 560
	self.dioramaBg:endFrame() -- 561
	self.dioramaWorld:endFrame() -- 562
	self.dioramaFg:endFrame() -- 563
	self.worldArt:endFrame() -- 564
	self.uiArt:endFrame() -- 565
	self.texts:endFrame() -- 566
end -- 558
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 570
	self.stageVp = vp -- 571
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 572
	self.stageTransformActive = true -- 573
	self:drawStageMatte(vp) -- 574
	self:applyStageUi() -- 575
end -- 570
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 579
	self.stageMatte:clear() -- 580
	local sx = vp.stageX -- 581
	local sy = vp.stageY -- 582
	local sw = vp.stageW -- 583
	local sh = vp.stageH -- 584
	local rightX = sx + sw -- 585
	local topY = sy + sh -- 586
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 586
		return -- 588
	end -- 588
	local ink = toColor(PALETTE.inkVoid, 255) -- 590
	local line = toColor(PALETTE.silkDim, 92) -- 591
	if sx > 0 then -- 591
		self.stageMatte:drawRect( -- 593
			Rect(0, 0, sx, vp.fullH), -- 593
			ink -- 593
		) -- 593
	end -- 593
	if rightX < vp.fullW then -- 593
		self.stageMatte:drawRect( -- 596
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 596
			ink -- 596
		) -- 596
	end -- 596
	if sy > 0 then -- 596
		self.stageMatte:drawRect( -- 599
			Rect(sx, 0, sw, sy), -- 599
			ink -- 599
		) -- 599
	end -- 599
	if topY < vp.fullH then -- 599
		self.stageMatte:drawRect( -- 602
			Rect(sx, topY, sw, vp.fullH - topY), -- 602
			ink -- 602
		) -- 602
	end -- 602
	if not vp.isPortrait then -- 602
		if sx > 0 or rightX < vp.fullW then -- 602
			self.stageMatte:drawSegment( -- 606
				Vec2(sx, sy), -- 606
				Vec2(sx, topY), -- 606
				1, -- 606
				line -- 606
			) -- 606
			self.stageMatte:drawSegment( -- 607
				Vec2(rightX, sy), -- 607
				Vec2(rightX, topY), -- 607
				1, -- 607
				line -- 607
			) -- 607
		end -- 607
		if sy > 0 or topY < vp.fullH then -- 607
			self.stageMatte:drawSegment( -- 610
				Vec2(sx, sy), -- 610
				Vec2(rightX, sy), -- 610
				1, -- 610
				line -- 610
			) -- 610
			self.stageMatte:drawSegment( -- 611
				Vec2(sx, topY), -- 611
				Vec2(rightX, topY), -- 611
				1, -- 611
				line -- 611
			) -- 611
		end -- 611
	end -- 611
end -- 579
function WatchFrontend.prototype.showToast(self, text, duration) -- 617
	if duration == nil then -- 617
		duration = 1.8 -- 617
	end -- 617
	self.toastText = text -- 618
	self.toastTimer = duration -- 619
end -- 617
function WatchFrontend.prototype.getToastText(self) -- 622
	return self.toastTimer > 0 and self.toastText or "" -- 623
end -- 622
function WatchFrontend.prototype.drawToast(self, uiW) -- 626
	if self.toastTimer <= 0 or self.toastText == "" then -- 626
		return -- 628
	end -- 628
	local alpha = math.min(1, self.toastTimer * 2.4) -- 630
	local cx = uiW * 0.5 -- 631
	local cy = 82 + self.uiSafe.bottom * 0.6 -- 632
	local veilW = math.max( -- 633
		340, -- 633
		math.min( -- 633
			uiW - 80, -- 633
			visualTextWidth(self.toastText, 18) + 84 -- 633
		) -- 633
	) -- 633
	drawSilkVeil( -- 634
		self.uiDraw, -- 634
		self.uiArt, -- 634
		"fe_toast_veil", -- 634
		cx, -- 634
		cy, -- 634
		veilW, -- 634
		40, -- 634
		PALETTE.inkWarm, -- 634
		0.88 * alpha, -- 634
		9 -- 634
	) -- 634
	self.texts:put( -- 635
		"sm", -- 635
		self.toastText, -- 635
		cx, -- 635
		cy, -- 635
		toColor(PALETTE.amberCore), -- 635
		0.5, -- 635
		0.5, -- 635
		"Center", -- 635
		1.4, -- 635
		0.96 * alpha, -- 635
		0.08 -- 635
	) -- 635
end -- 626
function WatchFrontend.prototype.renderPortraitBand(self, p, input, assistHintsEnabled, playing) -- 642
	local vp = self.stageVp -- 643
	local active = playing and vp.isPortrait and vp.portraitUi and not p.paused and self.narrative.letterbox < 0.55 -- 644
	if not active then -- 644
		self.bandRoot.visible = false -- 647
		return -- 648
	end -- 648
	local scale = math.max(0.25, vp.uiFullScale) -- 650
	local bandW = vp.fullW / scale -- 651
	local bandDesignH = math.max(24, (vp.infoBandY1 - vp.infoBandY0) / scale) -- 652
	local bandH = math.min(bandDesignH, PORTRAIT_BAND_DESIGN_H) -- 654
	local bandPx = bandH * scale -- 655
	local bandY0 = vp.infoBandY0 + math.max( -- 656
		0, -- 656
		math.floor((vp.infoBandY1 - vp.infoBandY0 - bandPx) * 0.5 + 0.5) -- 656
	) -- 656
	self.bandRoot.visible = true -- 657
	self.bandRoot.position = Vec2(0, bandY0) -- 658
	self.bandRoot.scaleX = scale -- 659
	self.bandRoot.scaleY = scale -- 660
	self.bandDraw:clear() -- 661
	self.bandInk:clear() -- 662
	self.bandGlow:clear() -- 663
	self.bandArt:beginFrame() -- 664
	self.bandTexts:beginFrame() -- 665
	local safe = {left = vp.safe.left / scale, right = vp.safe.right / scale, top = 0, bottom = 0} -- 666
	self.hud:draw( -- 672
		self.bandDraw, -- 673
		self.bandInk, -- 674
		self.bandArt, -- 675
		self.bandGlow, -- 676
		self.bandTexts, -- 677
		p, -- 678
		self.cam, -- 679
		self.vfx, -- 680
		self.narrative.letterbox, -- 681
		scale, -- 682
		assistHintsEnabled, -- 683
		true, -- 684
		input.inputMode, -- 685
		input.gamepadLayout, -- 686
		safe, -- 687
		input.retryHoldProgress, -- 688
		true, -- 689
		Vec2(0, 0), -- 690
		false, -- 691
		0, -- 692
		true, -- 693
		true, -- 694
		bandW, -- 695
		bandH -- 696
	) -- 696
	self.narrative:drawPortraitBandGuidance( -- 698
		self.bandDraw, -- 699
		self.bandInk, -- 700
		self.bandGlow, -- 701
		self.bandArt, -- 702
		self.bandTexts, -- 703
		p, -- 704
		bandW, -- 705
		bandH, -- 706
		assistHintsEnabled, -- 707
		input.inputMode, -- 708
		input.gamepadLayout, -- 709
		safe -- 710
	) -- 710
	self.narrative:drawPortraitBandDialogue( -- 712
		self.bandDraw, -- 713
		self.bandInk, -- 714
		self.bandGlow, -- 715
		self.bandArt, -- 716
		self.bandTexts, -- 717
		p, -- 718
		bandW, -- 719
		bandH, -- 720
		input.inputMode, -- 721
		input.gamepadLayout, -- 722
		safe -- 723
	) -- 723
	self.bandTexts:endFrame() -- 725
	self.bandArt:endFrame() -- 726
end -- 642
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 730
	local uiScale = math.max( -- 731
		0.25, -- 731
		math.min(w / 1280, h / 720) -- 731
	) -- 731
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 732
end -- 730
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 736
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 736
		return false -- 739
	end -- 739
	local useUiPtr = input.uiInside or input.uiPressed -- 741
	local ____useUiPtr_4 -- 742
	if useUiPtr then -- 742
		____useUiPtr_4 = input.uiInside -- 742
	else -- 742
		____useUiPtr_4 = input.inside -- 742
	end -- 742
	local inside = ____useUiPtr_4 -- 742
	local ____useUiPtr_5 -- 743
	if useUiPtr then -- 743
		____useUiPtr_5 = input.uiPressed -- 743
	else -- 743
		____useUiPtr_5 = input.fire.pressed -- 743
	end -- 743
	local pressed = ____useUiPtr_5 -- 743
	if not inside or not pressed then -- 743
		return false -- 745
	end -- 745
	local uiScale = math.max( -- 747
		0.25, -- 747
		math.min(w / 1280, h / 720) -- 747
	) -- 747
	local rawX = useUiPtr and input.uiX or input.mx -- 748
	local rawY = useUiPtr and input.uiY or input.my -- 749
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 750
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 751
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 752
	return rect.width > 0 and rect:containsPoint(pointer) -- 753
end -- 736
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 757
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 757
		return "none" -- 760
	end -- 760
	local hit = self.hud:getInteractPromptHit() -- 762
	if hit == nil then -- 762
		return "none" -- 764
	end -- 764
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 766
	local ____useUiPtr_6 -- 767
	if useUiPtr then -- 767
		____useUiPtr_6 = input.uiInside -- 767
	else -- 767
		____useUiPtr_6 = input.inside -- 767
	end -- 767
	local inside = ____useUiPtr_6 -- 767
	local ____useUiPtr_7 -- 768
	if useUiPtr then -- 768
		____useUiPtr_7 = input.uiPressed -- 768
	else -- 768
		____useUiPtr_7 = input.fire.pressed -- 768
	end -- 768
	local pressed = ____useUiPtr_7 -- 768
	local ____useUiPtr_8 -- 769
	if useUiPtr then -- 769
		____useUiPtr_8 = input.uiHeld -- 769
	else -- 769
		____useUiPtr_8 = input.fire.held -- 769
	end -- 769
	local held = ____useUiPtr_8 -- 769
	if not inside then -- 769
		return "none" -- 771
	end -- 771
	if hit.mode == "tap" and not pressed then -- 771
		return "none" -- 774
	end -- 774
	if hit.mode == "hold" and not held and not pressed then -- 774
		return "none" -- 777
	end -- 777
	local uiScale = math.max( -- 779
		0.25, -- 779
		math.min(w / 1280, h / 720) -- 779
	) -- 779
	local rawX = useUiPtr and input.uiX or input.mx -- 780
	local rawY = useUiPtr and input.uiY or input.my -- 781
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 782
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 783
end -- 757
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 786
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 787
end -- 786
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 791
	local offers = p:getStoryTalentOffers() -- 792
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 792
		return {} -- 794
	end -- 794
	local uiScale = math.max( -- 796
		0.25, -- 796
		math.min(w / 1280, h / 720) -- 796
	) -- 796
	return self.hud:talentCardRects( -- 797
		w / uiScale, -- 797
		h / uiScale, -- 797
		#offers, -- 797
		touchMode, -- 797
		self.stageVp.safeUi.top -- 797
	) -- 797
end -- 791
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 801
	if not p.escortFailed then -- 801
		return nil -- 803
	end -- 803
	local uiScale = math.max( -- 805
		0.25, -- 805
		math.min(w / 1280, h / 720) -- 805
	) -- 805
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 806
end -- 801
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 810
	if not p.escortFailed then -- 810
		return "" -- 812
	end -- 812
	if input.inputMode == "gamepad" and not input.uiPressed then -- 812
		return "" -- 815
	end -- 815
	local useUiPtr = input.uiInside or input.uiPressed -- 817
	local ____useUiPtr_9 -- 818
	if useUiPtr then -- 818
		____useUiPtr_9 = input.uiInside -- 818
	else -- 818
		____useUiPtr_9 = input.inside -- 818
	end -- 818
	local inside = ____useUiPtr_9 -- 818
	if not inside then -- 818
		return "" -- 820
	end -- 820
	local uiScale = math.max( -- 822
		0.25, -- 822
		math.min(w / 1280, h / 720) -- 822
	) -- 822
	local rawX = useUiPtr and input.uiX or input.mx -- 823
	local rawY = useUiPtr and input.uiY or input.my -- 824
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 825
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 826
	if btns.retry:containsPoint(pointer) then -- 826
		self.roguelikeUi.deathSelected = 0 -- 828
		return "retry" -- 829
	end -- 829
	if btns.title:containsPoint(pointer) then -- 829
		self.roguelikeUi.deathSelected = 1 -- 832
		return "title" -- 833
	end -- 833
	return "" -- 835
end -- 810
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 838
	if kind == "hover" then -- 838
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 840
	elseif kind == "confirm" then -- 840
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.ogg", 0.72, 0.05) -- 842
	elseif kind == "back" then -- 842
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 844
	elseif kind == "start" then -- 844
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.ogg", 0.82, 0.08) -- 846
	elseif kind == "pauseOpen" then -- 846
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 848
	elseif kind == "pauseClose" then -- 848
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.ogg", 0.66, 0.08) -- 850
	elseif kind == "toggle" then -- 850
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.ogg", 0.64, 0.04) -- 852
	end -- 852
end -- 838
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 857
	self:syncRuntimeHooks() -- 858
	local safeDt = math.min( -- 859
		0.05, -- 859
		math.max(0, dt) -- 859
	) -- 859
	self.time = self.time + safeDt -- 860
	if self.toastTimer > 0 then -- 860
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 862
	end -- 862
	if self.screen == "title" and self.boundPlay ~= nil then -- 862
		self.audio:stopRoomTransient() -- 865
		self.boundPlay = nil -- 866
	end -- 866
	self.audio:update(safeDt) -- 868
	self.audio:noteFrameHealth(false) -- 869
	self.xiaoman3d:hide() -- 870
	self.atmosphereGrade:clearPostEffect() -- 871
	self.cam.projection = nil -- 872
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 873
	self:setVisible(true) -- 874
	self:clearAll() -- 875
	self.bandRoot.visible = false -- 876
	local fullscreenMenu = self:shouldUseFullscreenUi() -- 877
	local uiScale = 0 -- 878
	local menuW = w -- 879
	local menuH = h -- 880
	local menuSafe = self.stageVp.safeUi -- 881
	if fullscreenMenu then -- 881
		self:useFullscreenTransform(true) -- 883
		uiScale = math.max(0.25, self.stageVp.uiFullScale) -- 884
		menuW = self.stageVp.fullW -- 885
		menuH = self.stageVp.fullH -- 886
		menuSafe = self:fullscreenSafeInsets() -- 887
	else -- 887
		self:useStageTransform() -- 889
		uiScale = self:resizeInterface(w, h) -- 890
	end -- 890
	local act = self.menus:updateAndDrawScreen( -- 892
		dt, -- 893
		self.screen, -- 894
		input, -- 895
		self.stage, -- 896
		self.bgDraw, -- 897
		self.bgGlow, -- 898
		self.backdropArt, -- 899
		self.uiArt, -- 900
		self.uiDraw, -- 901
		self.uiInkDraw, -- 902
		self.uiGlow, -- 903
		self.texts, -- 904
		menuW, -- 905
		menuH, -- 906
		uiScale, -- 907
		menuSafe -- 908
	) -- 908
	if self.screen == "title" then -- 908
		self.sceneFx:drawTitleAtmosphere( -- 911
			self.bgGlow, -- 912
			self.fgGlow, -- 913
			self.backdropArt, -- 914
			self.worldArt, -- 915
			fullscreenMenu and self.stageVp.fullW or w, -- 916
			fullscreenMenu and self.stageVp.fullH or h, -- 917
			self.time -- 918
		) -- 918
	end -- 918
	self:drawToast(menuW / uiScale) -- 921
	self:finishFrame() -- 922
	return act -- 923
end -- 857
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 927
	local offers = p:getStoryTalentOffers() -- 928
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 928
		return false -- 930
	end -- 930
	if input.inputMode == "gamepad" and not input.uiPressed then -- 930
		return false -- 933
	end -- 933
	local useUiPtr = input.uiInside or input.uiPressed -- 935
	local ____useUiPtr_10 -- 936
	if useUiPtr then -- 936
		____useUiPtr_10 = input.uiInside -- 936
	else -- 936
		____useUiPtr_10 = input.inside -- 936
	end -- 936
	local inside = ____useUiPtr_10 -- 936
	if not inside then -- 936
		return false -- 938
	end -- 938
	local uiScale = math.max( -- 940
		0.25, -- 940
		math.min(w / 1280, h / 720) -- 940
	) -- 940
	local uiW = w / uiScale -- 941
	local uiH = h / uiScale -- 942
	local rawX = useUiPtr and input.uiX or input.mx -- 943
	local rawY = useUiPtr and input.uiY or input.my -- 944
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 945
	local boxes = self.hud:talentCardRects( -- 946
		uiW, -- 946
		uiH, -- 946
		#offers, -- 946
		input:isTouchMode(), -- 946
		self.stageVp.safeUi.top -- 946
	) -- 946
	local i = 0 -- 947
	do -- 947
		i = 0 -- 948
		while i < #boxes do -- 948
			if boxes[i + 1]:containsPoint(pointer) then -- 948
				return p:chooseTalent(i) -- 950
			end -- 950
			i = i + 1 -- 948
		end -- 948
	end -- 948
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 954
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 955
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 956
end -- 927
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 961
	self:syncRuntimeHooks() -- 962
	self:setVisible(true) -- 963
	if self.boundPlay ~= p then -- 963
		self:bindPlay(p, w, h) -- 965
	end -- 965
	local pauseFullscreen = p.paused and self:shouldUseFullscreenUi(true) -- 968
	if not pauseFullscreen then -- 968
		self:useStageTransform() -- 970
	end -- 970
	local safeDt = math.min( -- 972
		0.05, -- 972
		math.max(0.001, dt) -- 972
	) -- 972
	if self.toastTimer > 0 then -- 972
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 974
	end -- 974
	self.audio:setPaused(p.paused) -- 976
	self.audio:setCameraRef( -- 977
		self.cam.x, -- 977
		w / math.max(0.25, self.cam.ppu) -- 977
	) -- 977
	self.audio:update(safeDt) -- 978
	self.audio:noteFrameHealth(p.paused) -- 979
	local ev -- 981
	local worldDt = 0 -- 982
	local uiDt = 0 -- 983
	if not p.paused then -- 983
		ev = self.adapter:sample(p) -- 987
		local ____ev_shotFired_11 -- 988
		if ev.shotFired then -- 988
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 988
		else -- 988
			____ev_shotFired_11 = nil -- 988
		end -- 988
		local shotMuzzle = ____ev_shotFired_11 -- 988
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 989
		self.audio:ingestEvents(ev, p) -- 990
		if ev.playerHit then -- 990
			input:vibrate(0.036) -- 992
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 992
			input:vibrate(0.024) -- 994
		elseif ev.coverDeflect then -- 994
			input:vibrate(0.018) -- 996
		elseif ev.knockPulse then -- 996
			input:vibrate(0.014) -- 998
		end -- 998
	else -- 998
		ev = self.adapter:emptyFrame(p) -- 1002
		self.narrative.wipeT = 0 -- 1003
	end -- 1003
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 1006
	if not p.paused then -- 1006
		local clampedScale = math.max( -- 1008
			0, -- 1008
			math.min(2, view.timeScale) -- 1008
		) -- 1008
		uiDt = safeDt -- 1009
		worldDt = safeDt * clampedScale -- 1010
	end -- 1010
	local uiScale = self:resizeInterface(w, h) -- 1013
	local uiW = w / uiScale -- 1014
	local uiH = h / uiScale -- 1015
	local ctx = { -- 1017
		p = p, -- 1018
		view = view, -- 1019
		events = ev, -- 1020
		input = input, -- 1021
		cam = self.cam, -- 1022
		audio = self.audio, -- 1023
		assets = self.worldArt, -- 1024
		backdropArt = self.backdropArt, -- 1025
		worldArt = self.worldArt, -- 1026
		uiArt = self.uiArt, -- 1027
		uiMask = self.uiMask, -- 1028
		dioramaBg = self.dioramaBg, -- 1029
		dioramaWorld = self.dioramaWorld, -- 1030
		dioramaFg = self.dioramaFg, -- 1031
		texts = self.texts, -- 1032
		worldDt = worldDt, -- 1033
		uiDt = uiDt, -- 1034
		w = w, -- 1035
		h = h, -- 1036
		uiW = uiW, -- 1037
		uiH = uiH, -- 1038
		uiScale = uiScale, -- 1039
		safeUi = self.stageVp.safeUi, -- 1040
		paused = p.paused -- 1041
	} -- 1041
	local i = 0 -- 1045
	do -- 1045
		i = 0 -- 1046
		while i < #self.plugins do -- 1046
			local pl = self.plugins[i + 1] -- 1047
			if pl.update ~= nil then -- 1047
				pl:update(ctx) -- 1049
			end -- 1049
			i = i + 1 -- 1046
		end -- 1046
	end -- 1046
	self.roguelikeUi:update(ctx) -- 1052
	local reloadScale = view.reloadSession.active and math.max( -- 1055
		0.25, -- 1055
		math.min(1, view.timeScale) -- 1055
	) or 1 -- 1055
	local focusScale = math.max( -- 1056
		0.25, -- 1056
		math.min( -- 1056
			1, -- 1056
			self.roguelikeUi:getFocusScale() -- 1056
		) -- 1056
	) -- 1056
	self.audio:setWorldPlaySpeed(math.min(reloadScale, focusScale)) -- 1057
	if not p.paused then -- 1057
		self.time = self.time + worldDt -- 1060
		self.cam:update(worldDt, p, w, h) -- 1061
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 1062
		self.audio:setCameraRef( -- 1063
			self.cam.x, -- 1063
			w / math.max(0.25, self.cam.ppu) -- 1063
		) -- 1063
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 1064
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 1065
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 1066
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 1067
		if view.visualMode == "pixel" then -- 1067
			self.sceneFx:update(worldDt, p, self.cam) -- 1069
		end -- 1069
		self.vfx:update( -- 1071
			worldDt, -- 1071
			themeOf(p.room.key).ambient -- 1071
		) -- 1071
		self.hud:update(safeDt, p) -- 1072
		self.narrative:update( -- 1073
			safeDt, -- 1073
			p, -- 1073
			ev, -- 1073
			input.frameInteractPressed, -- 1073
			self.audio -- 1073
		) -- 1073
	else -- 1073
		self.cam:update(0, p, w, h) -- 1075
	end -- 1075
	self:clearAll() -- 1078
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 1080
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 1081
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 1082
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 1083
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 1084
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 1086
	if p.room.key == "outside" then -- 1086
		local beatTriggered = __TS__ArraySome( -- 1088
			ev.storyBeats, -- 1088
			function(____, b) return b.beat == "red_cart_memory" end -- 1088
		) -- 1088
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 1088
			self.outsideMemory3dDone = true -- 1090
			self.outsideMemory3dTimer = 0 -- 1091
		end -- 1091
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 1091
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 1094
			if self.outsideMemory3dTimer >= 1.85 then -- 1094
				self.outsideMemory3dTimer = -1 -- 1096
			end -- 1096
		end -- 1096
	else -- 1096
		self.outsideMemory3dTimer = -1 -- 1100
		self.outsideMemory3dDone = false -- 1101
	end -- 1101
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 1103
		0, -- 1104
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 1104
	) or rawClothMem -- 1104
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 1107
	local ____temp_12 -- 1115
	if towerLive ~= nil then -- 1115
		____temp_12 = towerLive.active -- 1115
	else -- 1115
		____temp_12 = false -- 1115
	end -- 1115
	local ____temp_20 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 1114
	local ____temp_13 -- 1121
	if gateDbg ~= nil then -- 1121
		____temp_13 = gateDbg.active -- 1121
	else -- 1121
		____temp_13 = false -- 1121
	end -- 1121
	local ____temp_15 = gateDbg ~= nil and gateDbg.morph or 0 -- 1122
	local ____temp_16 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 1123
	local ____temp_17 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 1124
	local ____temp_18 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 1125
	local ____temp_19 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 1126
	local ____temp_14 -- 1127
	if gateDbg ~= nil then -- 1127
		____temp_14 = gateDbg.behindGateSilent -- 1127
	else -- 1127
		____temp_14 = false -- 1127
	end -- 1127
	local camCue = {tower = ____temp_20, gate = { -- 1113
		active = ____temp_13, -- 1121
		morph = ____temp_15, -- 1122
		effectiveMorph = ____temp_16, -- 1123
		countTick = ____temp_17, -- 1124
		reunionPixelReturn = ____temp_18, -- 1125
		behindGateImpulse = ____temp_19, -- 1126
		behindGateSilent = ____temp_14 -- 1127
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 1127
	if use3D then -- 1127
		self.xiaoman3d:render( -- 1135
			p, -- 1135
			self.cam, -- 1135
			self.actors, -- 1135
			worldDt, -- 1135
			w, -- 1135
			h, -- 1135
			self.stageVp, -- 1135
			self.worldOverlayDraw, -- 1135
			camCue -- 1135
		) -- 1135
	else -- 1135
		self.xiaoman3d:hide() -- 1137
		self.cam.projection = nil -- 1138
		local backdropHandled = false -- 1141
		if view.visualMode == "pixel" and self.worldFacade:supports(p.room.key) then -- 1141
			backdropHandled = self.worldFacade:drawBackdrop( -- 1143
				self.bgDraw, -- 1143
				self.bgGlow, -- 1143
				self.backdropArt, -- 1143
				p, -- 1143
				self.cam, -- 1143
				self.time -- 1143
			) -- 1143
		end -- 1143
		if not backdropHandled then -- 1143
			do -- 1143
				i = 0 -- 1146
				while i < #self.plugins do -- 1146
					local pl = self.plugins[i + 1] -- 1147
					if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 1147
						backdropHandled = true -- 1149
					end -- 1149
					i = i + 1 -- 1146
				end -- 1146
			end -- 1146
		end -- 1146
		if not backdropHandled then -- 1146
			self.stage:drawBackdrop( -- 1154
				self.bgDraw, -- 1154
				self.bgGlow, -- 1154
				self.backdropArt, -- 1154
				p, -- 1154
				self.cam, -- 1154
				self.time -- 1154
			) -- 1154
		end -- 1154
		if view.visualMode == "pixel" then -- 1154
			self.escortWorld:drawBackdropOverlay( -- 1157
				self.bgDraw, -- 1157
				self.bgGlow, -- 1157
				self.backdropArt, -- 1157
				p, -- 1157
				self.cam, -- 1157
				self.time, -- 1157
				self.escortTowerDraw -- 1157
			) -- 1157
			self.sceneFx:drawBackdropFx( -- 1158
				self.bgDraw, -- 1158
				self.bgGlow, -- 1158
				self.backdropArt, -- 1158
				p, -- 1158
				self.cam -- 1158
			) -- 1158
		end -- 1158
		local worldHandled = false -- 1162
		do -- 1162
			i = 0 -- 1163
			while i < #self.plugins do -- 1163
				local pl = self.plugins[i + 1] -- 1164
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1164
					worldHandled = true -- 1166
				end -- 1166
				i = i + 1 -- 1163
			end -- 1163
		end -- 1163
		if not worldHandled then -- 1163
			self.stage:drawPlayableWorld( -- 1170
				self.groundDraw, -- 1171
				self.fgGlow, -- 1172
				self.worldArt, -- 1173
				p, -- 1174
				self.cam, -- 1175
				self.time, -- 1176
				self.occlusion, -- 1177
				worldDt, -- 1178
				self.groundArt, -- 1179
				self.fgDraw, -- 1180
				self.worldOverlayDraw -- 1181
			) -- 1181
		end -- 1181
		local propsHandled = false -- 1186
		do -- 1186
			i = 0 -- 1187
			while i < #self.plugins do -- 1187
				local pl = self.plugins[i + 1] -- 1188
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1188
					propsHandled = true -- 1190
				end -- 1190
				i = i + 1 -- 1187
			end -- 1187
		end -- 1187
		if not propsHandled then -- 1187
			self.props:drawAll( -- 1194
				self.fgDraw, -- 1194
				self.fgGlow, -- 1194
				self.worldArt, -- 1194
				p, -- 1194
				self.cam, -- 1194
				self.time, -- 1194
				self.occlusion, -- 1194
				worldDt, -- 1194
				self.groundArt -- 1194
			) -- 1194
		end -- 1194
		if view.visualMode == "pixel" then -- 1194
			self.escortWorld:drawWorldSetpieces( -- 1197
				self.fgDraw, -- 1197
				self.fgGlow, -- 1197
				self.worldArt, -- 1197
				p, -- 1197
				view, -- 1197
				self.cam, -- 1197
				self.time -- 1197
			) -- 1197
			self.sceneFx:drawWorldFx( -- 1198
				self.fgDraw, -- 1198
				self.fgGlow, -- 1198
				self.worldArt, -- 1198
				p, -- 1198
				self.cam -- 1198
			) -- 1198
		end -- 1198
		if view.visualMode ~= "museum" then -- 1198
			local pose -- 1203
			for ____, pl in ipairs(self.plugins) do -- 1204
				if pl.drawPartyPose ~= nil then -- 1204
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1206
					if pose ~= nil then -- 1206
						break -- 1207
					end -- 1207
				end -- 1207
			end -- 1207
			self.actors:drawAll( -- 1210
				self.worldOverlayDraw, -- 1210
				self.fgGlow, -- 1210
				self.worldArt, -- 1210
				p, -- 1210
				self.cam, -- 1210
				pose -- 1210
			) -- 1210
		end -- 1210
		do -- 1210
			i = 0 -- 1212
			while i < #self.plugins do -- 1212
				local pl = self.plugins[i + 1] -- 1213
				if pl.drawActorsOverlay ~= nil then -- 1213
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1215
				end -- 1215
				i = i + 1 -- 1212
			end -- 1212
		end -- 1212
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 1218
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 1221
		if view.visualMode == "pixel" then -- 1221
			self.worldFacade:drawInteriorCutaways( -- 1225
				self.worldOverlayDraw, -- 1225
				self.worldArt, -- 1225
				p, -- 1225
				self.cam, -- 1225
				worldDt -- 1225
			) -- 1225
			self.stage:drawForegroundFraming( -- 1226
				self.worldOverlayDraw, -- 1226
				w, -- 1226
				h, -- 1226
				p, -- 1226
				self.cam -- 1226
			) -- 1226
			self.escortWorld:drawForegroundFraming( -- 1227
				self.worldOverlayDraw, -- 1227
				self.fgGlow, -- 1227
				self.worldArt, -- 1227
				p, -- 1227
				self.cam, -- 1227
				self.time -- 1227
			) -- 1227
			self.sceneFx:drawForegroundWeather( -- 1228
				self.fgGlow, -- 1228
				p, -- 1228
				self.cam, -- 1228
				w, -- 1228
				h -- 1228
			) -- 1228
		end -- 1228
	end -- 1228
	self.atmosphereGrade:update( -- 1231
		worldDt, -- 1231
		p, -- 1231
		view, -- 1231
		use3D, -- 1231
		camCue -- 1231
	) -- 1231
	self.atmosphereGrade:drawOverlay( -- 1232
		self.worldOverlayDraw, -- 1232
		self.fgGlow, -- 1232
		p, -- 1232
		view, -- 1232
		w, -- 1232
		h, -- 1232
		use3D, -- 1232
		camCue -- 1232
	) -- 1232
	self.vfx:drawScreenVfx( -- 1233
		self.fgGlow, -- 1233
		w, -- 1233
		h, -- 1233
		p.room.key, -- 1233
		not use3D and view.visualMode ~= "pixel" -- 1233
	) -- 1233
	local action = {type = "none"} -- 1236
	if p.paused then -- 1236
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 1238
		if pauseFullscreen then -- 1238
			self:useFullscreenTransform(false) -- 1243
		end -- 1243
		local pauseScale = pauseFullscreen and math.max(0.25, self.stageVp.uiFullScale) or uiScale -- 1245
		local pauseW = pauseFullscreen and self.stageVp.uiFullW or uiW -- 1246
		local pauseH = pauseFullscreen and self.stageVp.uiFullH or uiH -- 1247
		local pauseSafe = pauseFullscreen and self:fullscreenSafeInsets() or self.stageVp.safeUi -- 1248
		action = self.menus:updateAndDrawPause( -- 1249
			safeDt, -- 1250
			input, -- 1251
			self.uiDraw, -- 1252
			self.uiInkDraw, -- 1253
			self.uiArt, -- 1254
			self.uiGlow, -- 1255
			self.texts, -- 1256
			pauseW, -- 1257
			pauseH, -- 1258
			pauseScale, -- 1259
			view.assistHintsEnabled, -- 1260
			function() -- 1261
				local next = self.contract:toggleAssistHints() -- 1262
				input.settings.assistHints = next -- 1263
				saveControlSettings(input.settings) -- 1264
			end, -- 1261
			pauseSafe, -- 1266
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1267
			view.roguelike.active, -- 1268
			function() -- 1269
				self.roguelikeUi:openLedger() -- 1270
			end, -- 1269
			canSaveCurrent, -- 1272
			p.room.key == "tutorial" -- 1273
		) -- 1273
	else -- 1273
		local cutsceneHandled = false -- 1277
		do -- 1277
			i = 0 -- 1278
			while i < #self.plugins do -- 1278
				local pl = self.plugins[i + 1] -- 1279
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1279
					self.uiDraw, -- 1281
					self.uiInkDraw, -- 1281
					self.uiArt, -- 1281
					self.uiGlow, -- 1281
					ctx -- 1281
				) then -- 1281
					cutsceneHandled = true -- 1282
				end -- 1282
				i = i + 1 -- 1278
			end -- 1278
		end -- 1278
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1286
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive() -- 1287
		if storyDlgActive and input.uiPressed then -- 1287
			p:advanceStoryDialog() -- 1289
			input.uiPressed = false -- 1290
			input.fire.pressed = false -- 1291
		end -- 1291
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1293
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1294
		local portraitBand = self.stageVp.isPortrait and self.stageVp.portraitUi -- 1295
		local bandActive = portraitBand and self.narrative.letterbox < 0.55 -- 1296
		if not cutsceneHandled and not roguelikeModal then -- 1296
			local ____touchOverlayVisible_21 -- 1298
			if touchOverlayVisible then -- 1298
				____touchOverlayVisible_21 = input:getTouchPauseAvoidUi() -- 1298
			else -- 1298
				____touchOverlayVisible_21 = 0 -- 1298
			end -- 1298
			local touchPauseAvoidUi = ____touchOverlayVisible_21 -- 1298
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1299
			local ____useHudPtr_22 -- 1300
			if useHudPtr then -- 1300
				____useHudPtr_22 = input.uiInside -- 1300
			else -- 1300
				____useHudPtr_22 = input.inside -- 1300
			end -- 1300
			local hudPtrInside = ____useHudPtr_22 -- 1300
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1301
			if not storyDlgActive then -- 1301
				self.hud:draw( -- 1303
					self.uiDraw, -- 1304
					self.uiInkDraw, -- 1305
					self.uiArt, -- 1306
					self.uiGlow, -- 1307
					self.texts, -- 1308
					p, -- 1309
					self.cam, -- 1310
					self.vfx, -- 1311
					self.narrative.letterbox, -- 1312
					uiScale, -- 1313
					view.assistHintsEnabled, -- 1314
					true, -- 1315
					input.inputMode, -- 1316
					input.gamepadLayout, -- 1317
					self.stageVp.safeUi, -- 1318
					input.retryHoldProgress, -- 1319
					touchOverlayVisible, -- 1320
					hudPtr, -- 1321
					hudPtrInside, -- 1322
					touchPauseAvoidUi, -- 1323
					not portraitBand -- 1323
				) -- 1323
			end -- 1323
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1323
				local wpAlpha = math.max( -- 1333
					0, -- 1333
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1333
				) -- 1333
				self.waypoints:draw( -- 1334
					safeDt, -- 1335
					self.uiDraw, -- 1336
					self.uiInkDraw, -- 1337
					self.uiArt, -- 1338
					self.uiGlow, -- 1339
					self.texts, -- 1340
					p, -- 1341
					self.cam, -- 1342
					guideState.waypoints, -- 1343
					uiW, -- 1344
					uiH, -- 1345
					uiScale, -- 1346
					input.inputMode, -- 1347
					self.stageVp.safeUi, -- 1348
					touchOverlayVisible, -- 1349
					self.hud:hasActiveWorldPrompt(), -- 1350
					wpAlpha, -- 1351
					self.hud:getActiveWorldPromptUiPos() -- 1352
				) -- 1352
			end -- 1352
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1355
			local savedBannerT = self.narrative.bannerT -- 1356
			if suppressBanner then -- 1356
				self.narrative.bannerT = 0 -- 1358
			end -- 1358
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1360
			self.narrative:draw( -- 1361
				self.uiDraw, -- 1362
				self.uiInkDraw, -- 1363
				self.uiGlow, -- 1364
				self.uiArt, -- 1365
				self.texts, -- 1366
				p, -- 1367
				uiW, -- 1368
				uiH, -- 1369
				view.assistHintsEnabled, -- 1370
				input.inputMode, -- 1371
				input.gamepadLayout, -- 1372
				self.stageVp.safeUi, -- 1373
				self.cam, -- 1374
				uiScale, -- 1375
				self.hud:getInteractPromptHit() ~= nil, -- 1376
				use3D, -- 1377
				hasRouteTrackTop, -- 1378
				guideState, -- 1379
				bandActive -- 1380
			) -- 1380
			if suppressBanner then -- 1380
				self.narrative.bannerT = savedBannerT -- 1383
			end -- 1383
		elseif cutsceneHandled then -- 1383
			if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1383
				self.waypoints:draw( -- 1388
					safeDt, -- 1389
					self.uiDraw, -- 1390
					self.uiInkDraw, -- 1391
					self.uiArt, -- 1392
					self.uiGlow, -- 1393
					self.texts, -- 1394
					p, -- 1395
					self.cam, -- 1396
					guideState.waypoints, -- 1397
					uiW, -- 1398
					uiH, -- 1399
					uiScale, -- 1400
					input.inputMode, -- 1401
					self.stageVp.safeUi, -- 1402
					touchOverlayVisible, -- 1403
					false, -- 1404
					0.96 -- 1405
				) -- 1405
				self.narrative:drawPrologueEscapeGuide( -- 1407
					self.uiDraw, -- 1408
					self.uiInkDraw, -- 1409
					self.uiGlow, -- 1410
					self.uiArt, -- 1411
					self.texts, -- 1412
					p, -- 1413
					uiW, -- 1414
					uiH, -- 1415
					input.inputMode, -- 1416
					input.gamepadLayout, -- 1417
					self.stageVp.safeUi, -- 1418
					guideState -- 1419
				) -- 1419
			end -- 1419
			self.narrative:drawCutsceneDialogue( -- 1423
				self.uiDraw, -- 1424
				self.uiInkDraw, -- 1425
				self.uiArt, -- 1426
				self.texts, -- 1427
				p, -- 1428
				uiW, -- 1429
				uiH, -- 1430
				self.stageVp.safeUi, -- 1431
				self.uiGlow -- 1432
			) -- 1432
		end -- 1432
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1436
		do -- 1436
			i = 0 -- 1437
			while i < #self.plugins do -- 1437
				local pl = self.plugins[i + 1] -- 1438
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1438
					self.uiDraw, -- 1440
					self.uiInkDraw, -- 1440
					self.uiArt, -- 1440
					self.uiGlow, -- 1440
					ctx -- 1440
				) then -- 1440
					suppressReticle = true -- 1441
				end -- 1441
				i = i + 1 -- 1437
			end -- 1437
		end -- 1437
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1437
			self.uiDraw, -- 1445
			self.uiInkDraw, -- 1445
			self.uiArt, -- 1445
			self.uiGlow, -- 1445
			ctx -- 1445
		) then -- 1445
			suppressReticle = true -- 1446
		end -- 1446
		local ____temp_26 = not suppressReticle -- 1448
		if ____temp_26 then -- 1448
			local ____temp_25 = p.room.key == "tutorial" -- 1448
			if ____temp_25 then -- 1448
				local ____opt_23 = p.tutorialGuide -- 1448
				____temp_25 = (____opt_23 and ____opt_23.completed) == true -- 1448
			end -- 1448
			____temp_26 = not ____temp_25 -- 1448
		end -- 1448
		if ____temp_26 then -- 1448
			self.hud:drawReticleOverlay( -- 1449
				self.uiInkDraw, -- 1450
				self.uiArt, -- 1451
				self.uiGlow, -- 1452
				p, -- 1453
				self.cam, -- 1454
				self.vfx, -- 1455
				self.narrative.letterbox, -- 1456
				uiScale, -- 1457
				input:isTouchMode() -- 1458
			) -- 1458
		end -- 1458
		if p.room.key == "tutorial" then -- 1458
			action = self:drawTutorialStageUi( -- 1464
				p, -- 1464
				input, -- 1464
				uiW, -- 1464
				uiH, -- 1464
				uiScale, -- 1464
				touchOverlayVisible -- 1464
			) -- 1464
		else -- 1464
			self:updateAndDrawJitTip( -- 1467
				p, -- 1468
				input, -- 1469
				uiDt, -- 1470
				uiW, -- 1471
				uiH, -- 1472
				uiScale, -- 1473
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1474
			) -- 1474
		end -- 1474
		if view.isRehearsal then -- 1474
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1480
			drawSilkVeil( -- 1481
				self.uiDraw, -- 1481
				self.uiArt, -- 1481
				"rehearsal_tag_veil", -- 1481
				uiW * 0.5, -- 1481
				uiH - 22 - self.stageVp.safeUi.top, -- 1481
				168, -- 1481
				26, -- 1481
				PALETTE.inkWarm, -- 1481
				0.74, -- 1481
				8 -- 1481
			) -- 1481
			self.texts:put( -- 1482
				"xs", -- 1482
				badgeText, -- 1482
				uiW * 0.5, -- 1482
				uiH - 22 - self.stageVp.safeUi.top, -- 1482
				toColor(PALETTE.amberCore), -- 1482
				0.5, -- 1482
				0.5, -- 1482
				"Center", -- 1482
				1.2, -- 1482
				0.92, -- 1482
				0.08 -- 1482
			) -- 1482
		end -- 1482
	end -- 1482
	self:renderPortraitBand(p, input, view.assistHintsEnabled, action.type == "none") -- 1486
	self:drawToast(pauseFullscreen and self.stageVp.uiFullW or uiW) -- 1487
	self:finishFrame() -- 1488
	return action -- 1489
end -- 961
function WatchFrontend.prototype.getTutorialQuickBoxesUi(self, uiW, uiH, touchOverlayVisible) -- 1494
	local safe = self.stageVp.safeUi -- 1495
	local btnW = 78 -- 1496
	local btnH = 26 -- 1497
	local gap = 8 -- 1498
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1499
	local rightEdge = uiW - 32 - safe.right -- 1500
	return { -- 1501
		skip = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH), -- 1502
		reset = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1503
	} -- 1503
end -- 1494
function WatchFrontend.prototype.getTutorialQuickBoxes(self, w, h, touchOverlayVisible) -- 1508
	local uiScale = math.max( -- 1509
		0.25, -- 1509
		math.min(w / 1280, h / 720) -- 1509
	) -- 1509
	return self:getTutorialQuickBoxesUi(w / uiScale, h / uiScale, touchOverlayVisible) -- 1510
end -- 1508
function WatchFrontend.prototype.getJitTipCloseRect(self, w, h) -- 1514
	local kind = self.jitTip.activeKind -- 1515
	if kind == nil then -- 1515
		return nil -- 1517
	end -- 1517
	local uiScale = math.max( -- 1519
		0.25, -- 1519
		math.min(w / 1280, h / 720) -- 1519
	) -- 1519
	return computeJitTipCloseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, kind) -- 1520
end -- 1514
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1523
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1531
	local ____useUiPtr_27 -- 1532
	if useUiPtr then -- 1532
		____useUiPtr_27 = input.uiInside -- 1532
	else -- 1532
		____useUiPtr_27 = input.inside -- 1532
	end -- 1532
	local ptrInside = ____useUiPtr_27 -- 1532
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1533
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1534
	local ____opt_28 = p.tutorialGuide -- 1534
	if (____opt_28 and ____opt_28.completed) == true then -- 1534
		local dlgW = math.min(580, uiW - 96) -- 1538
		local dlgH = 264 -- 1539
		local dlgX = (uiW - dlgW) * 0.5 -- 1540
		local dlgY = (uiH - dlgH) * 0.5 -- 1541
		local btnW = 204 -- 1542
		local btnH = 42 -- 1543
		local btnGap = 28 -- 1544
		local btnY = dlgY + 34 -- 1545
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1546
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1547
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1548
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1549
		if input.navLeft or input.navPrevTab then -- 1549
			self.tutorialDoneSel = 0 -- 1552
		elseif input.navRight or input.navNextTab then -- 1552
			self.tutorialDoneSel = 1 -- 1554
		elseif hit0 then -- 1554
			self.tutorialDoneSel = 0 -- 1556
		elseif hit1 then -- 1556
			self.tutorialDoneSel = 1 -- 1558
		end -- 1558
		self.uiDraw:drawRect( -- 1561
			Rect(0, 0, uiW, uiH), -- 1561
			Color(7, 10, 16, 178) -- 1561
		) -- 1561
		self.uiDraw:drawRect( -- 1562
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1562
			Color(14, 18, 28, 246) -- 1562
		) -- 1562
		drawFiligreeCorners( -- 1563
			self.uiInkDraw, -- 1563
			self.uiArt, -- 1563
			"tut_done_frame", -- 1563
			dlgX, -- 1563
			dlgY, -- 1563
			dlgW, -- 1563
			dlgH, -- 1563
			PALETTE.amberCore, -- 1563
			0.88, -- 1563
			28, -- 1563
			true, -- 1563
			5 -- 1563
		) -- 1563
		self.texts:put( -- 1564
			"lg", -- 1564
			"初演成器 · 准备启程", -- 1564
			uiW * 0.5, -- 1564
			dlgY + dlgH - 42, -- 1564
			toColor(PALETTE.textBright), -- 1564
			0.5, -- 1564
			0.5, -- 1564
			"Center", -- 1564
			3, -- 1564
			0.98, -- 1564
			0.1 -- 1564
		) -- 1564
		drawHairline( -- 1565
			self.uiInkDraw, -- 1565
			self.uiArt, -- 1565
			"tut_done_div", -- 1565
			uiW * 0.5, -- 1565
			dlgY + dlgH - 70, -- 1565
			dlgW - 88, -- 1565
			PALETTE.silkDim, -- 1565
			0.58, -- 1565
			true, -- 1565
			4 -- 1565
		) -- 1565
		self.texts:put( -- 1566
			"sm", -- 1566
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1566
			uiW * 0.5, -- 1566
			dlgY + dlgH - 106, -- 1566
			toColor(PALETTE.amberCore), -- 1566
			0.5, -- 1566
			0.5, -- 1566
			"Center", -- 1566
			0.8, -- 1566
			0.96, -- 1566
			0.08 -- 1566
		) -- 1566
		self.texts:put( -- 1567
			"xs", -- 1567
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1567
			uiW * 0.5, -- 1567
			dlgY + dlgH - 134, -- 1567
			toColor(PALETTE.textMid), -- 1567
			0.5, -- 1567
			0.5, -- 1567
			"Center", -- 1567
			0.4, -- 1567
			0.9, -- 1567
			0.08 -- 1567
		) -- 1567
		local function drawBtn(box, label, selected, primary) -- 1569
			if selected and primary then -- 1569
				fillRadialGlow( -- 1571
					self.uiGlow, -- 1571
					box.x + box.width * 0.5, -- 1571
					box.y + box.height * 0.5, -- 1571
					box.width * 0.55, -- 1571
					28, -- 1571
					toColor(PALETTE.rouge, 54), -- 1571
					Color(182, 58, 56, 0), -- 1571
					12 -- 1571
				) -- 1571
			end -- 1571
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1573
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1576
			self.uiInkDraw:drawRect( -- 1577
				box, -- 1577
				fill, -- 1577
				selected and 1.3 or 0.9, -- 1577
				toColor(bd, selected and 238 or 145) -- 1577
			) -- 1577
			self.texts:put( -- 1578
				"sm", -- 1578
				label, -- 1578
				box.x + box.width * 0.5, -- 1578
				box.y + box.height * 0.5, -- 1578
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1578
				0.5, -- 1578
				0.5, -- 1578
				"Center", -- 1578
				1.4, -- 1578
				selected and 1 or 0.86, -- 1578
				0.08 -- 1578
			) -- 1578
		end -- 1569
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1580
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1581
		if input.navBack or input.uiRightPressed then -- 1581
			self:playMenuUiSound("back") -- 1584
			return {type = "toTitle"} -- 1585
		end -- 1585
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1585
			input.fire.pressed = false -- 1588
			input.uiPressed = false -- 1589
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1590
			self:playMenuUiSound(goStart and "start" or "back") -- 1591
			return {type = goStart and "start" or "toTitle"} -- 1592
		end -- 1592
		return {type = "none"} -- 1594
	end -- 1594
	local quickBoxes = self:getTutorialQuickBoxesUi(uiW, uiH, touchOverlayVisible) -- 1598
	local skipBox = quickBoxes.skip -- 1599
	local resetBox = quickBoxes.reset -- 1600
	local topY = skipBox.y + skipBox.height * 0.5 -- 1601
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1602
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1603
	self.uiDraw:drawRect( -- 1605
		resetBox, -- 1605
		Color(14, 18, 28, resetHover and 228 or 178), -- 1605
		0.9, -- 1605
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1605
	) -- 1605
	self.texts:put( -- 1606
		"xs", -- 1606
		"重练本节", -- 1606
		resetBox.x + resetBox.width * 0.5, -- 1606
		topY, -- 1606
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1606
		0.5, -- 1606
		0.5, -- 1606
		"Center", -- 1606
		0.4, -- 1606
		0.94, -- 1606
		0.08 -- 1606
	) -- 1606
	self.uiDraw:drawRect( -- 1608
		skipBox, -- 1608
		Color(24, 18, 22, skipHover and 232 or 184), -- 1608
		0.9, -- 1608
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1608
	) -- 1608
	self.texts:put( -- 1609
		"xs", -- 1609
		"跳过本节", -- 1609
		skipBox.x + skipBox.width * 0.5, -- 1609
		topY, -- 1609
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1609
		0.5, -- 1609
		0.5, -- 1609
		"Center", -- 1609
		0.4, -- 1609
		0.96, -- 1609
		0.08 -- 1609
	) -- 1609
	if input.inputMode == "gamepad" then -- 1609
		self.texts:put( -- 1611
			"xs", -- 1611
			"START 暂歇可重练 / 跳过", -- 1611
			resetBox.x - 12, -- 1611
			topY, -- 1611
			toColor(PALETTE.textDim), -- 1611
			1, -- 1611
			0.5, -- 1611
			"Right", -- 1611
			0.3, -- 1611
			0.84, -- 1611
			0.06 -- 1611
		) -- 1611
	end -- 1611
	if clicked and resetHover then -- 1611
		input.fire.pressed = false -- 1615
		input.fire.held = false -- 1616
		input.uiPressed = false -- 1617
		self:playMenuUiSound("toggle") -- 1618
		return {type = "tutorialResetStep"} -- 1619
	end -- 1619
	if clicked and skipHover then -- 1619
		input.fire.pressed = false -- 1622
		input.fire.held = false -- 1623
		input.uiPressed = false -- 1624
		self:playMenuUiSound("confirm") -- 1625
		return {type = "tutorialSkipStep"} -- 1626
	end -- 1626
	return {type = "none"} -- 1628
end -- 1523
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1632
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1632
		input.settings.reloadTipSeen = true -- 1643
		saveControlSettings(input.settings) -- 1644
		if self.jitTip.activeKind == "reload" then -- 1644
			self.jitTip:dismiss() -- 1646
		end -- 1646
	end -- 1646
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1646
		input.settings.craftTipSeen = true -- 1650
		saveControlSettings(input.settings) -- 1651
		if self.jitTip.activeKind == "craft" then -- 1651
			self.jitTip:dismiss() -- 1653
		end -- 1653
	end -- 1653
	if not input.settings.assistHints then -- 1653
		self.jitTip:dismiss() -- 1658
		return -- 1659
	end -- 1659
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1659
		return -- 1663
	end -- 1663
	if self.jitTip.activeKind == nil then -- 1663
		local ____opt_30 = p.room.campaign -- 1663
		if (____opt_30 and ____opt_30.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1663
			self.jitTip:show("reload") -- 1668
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1668
			self.jitTip:show("craft") -- 1670
		end -- 1670
	end -- 1670
	local kind = self.jitTip.activeKind -- 1674
	if kind == nil then -- 1674
		return -- 1675
	end -- 1675
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1677
	local ____useUiPtr_32 -- 1678
	if useUiPtr then -- 1678
		____useUiPtr_32 = input.uiInside -- 1678
	else -- 1678
		____useUiPtr_32 = input.inside -- 1678
	end -- 1678
	local ptrInside = ____useUiPtr_32 -- 1678
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1679
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1680
	local res = self.jitTip:updateAndDraw( -- 1682
		{ -- 1683
			dt = uiDt, -- 1684
			inside = ptrInside, -- 1685
			pointer = ptr, -- 1686
			click = clicked, -- 1687
			mode = input.inputMode, -- 1688
			layout = input.settings.gamepadLayout, -- 1689
			safe = self.stageVp.safeUi -- 1690
		}, -- 1690
		self.uiDraw, -- 1692
		self.uiInkDraw, -- 1693
		self.uiArt, -- 1694
		self.uiGlow, -- 1695
		self.texts, -- 1696
		uiW, -- 1697
		uiH, -- 1698
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1699
	) -- 1699
	if res == "dismissed" then -- 1699
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1699
			input.settings.reloadTipSeen = true -- 1704
			saveControlSettings(input.settings) -- 1705
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1705
			input.settings.craftTipSeen = true -- 1707
			saveControlSettings(input.settings) -- 1708
		end -- 1708
		if clicked then -- 1708
			input.fire.pressed = false -- 1711
			input.uiPressed = false -- 1712
		end -- 1712
	elseif res == "consumed" and clicked then -- 1712
		input.fire.pressed = false -- 1715
		input.uiPressed = false -- 1716
	end -- 1716
end -- 1632
return ____exports -- 1632