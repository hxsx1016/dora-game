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
function WatchFrontend.prototype.____constructor(self, parent) -- 136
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
	self.saveWarningText = "" -- 130
	self.tutorialDoneSel = 0 -- 131
	self.outsideMemory3dTimer = -1 -- 133
	self.outsideMemory3dDone = false -- 134
	self.layerRoot = Node() -- 137
	self.layerRoot.order = 5 -- 138
	self.layerRoot:addTo(parent) -- 139
	self.stageMatte = DrawNode() -- 140
	self.stageMatte.order = 50 -- 141
	self.stageMatte:addTo(parent) -- 142
	ensureSecondHalfAssetsRegistered() -- 143
	ensureDarkPixelAssetsRegistered() -- 144
	self.xiaoman3d = __TS__New(Xiaoman3DScene, self.layerRoot) -- 145
	self.layerRoot:onCleanup(function() -- 146
		self.atmosphereGrade:clearPostEffect() -- 147
	end) -- 146
	self.audio:attachHost(self.layerRoot) -- 150
	self.audio:prewarmUiAudio() -- 151
	self.menus.onUiSound = function(____, kind) -- 152
		self:playMenuUiSound(kind) -- 153
	end -- 152
	self.menus.onAudioSettingsChanged = function(____, inp) -- 155
		self.audio:applyUserVolumes(inp.settings) -- 156
		if inp.settings.muted and not self.audio:isAllMuted() then -- 156
			inp.settings.muted = false -- 158
			saveControlSettings(inp.settings) -- 159
		end -- 159
	end -- 155
	self.menus.onAssistSettingsChanged = function(____, inp) -- 162
		self.contract:setAssistHintsEnabled(inp.settings.assistHints) -- 163
	end -- 162
	self.menus.onControlSettingsChanged = function(____, inp, rowId) -- 165
		if rowId == "modeLock" then -- 165
			if inp:isModeLocked() then -- 165
				self:showToast( -- 168
					("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 不再自动切换", -- 168
					2.2 -- 168
				) -- 168
			else -- 168
				self:showToast("已解除锁定 · 恢复自动切换操作模式", 2) -- 170
			end -- 170
		elseif rowId == "modeSelect" then -- 170
			self:showToast( -- 173
				("已锁定" .. inputModeLabelOf(inp.inputMode)) .. "模式 · 随时可在设置中解锁", -- 173
				2.4 -- 173
			) -- 173
		end -- 173
	end -- 165
	local additive = BlendFunc("SrcAlpha", "One") -- 177
	self.bgDraw = DrawNode() -- 179
	self.bgDraw.order = 10 -- 180
	self.bgDraw:addTo(self.layerRoot) -- 181
	self.escortTowerDraw = DrawNode() -- 184
	self.escortTowerDraw.order = 13 -- 185
	self.escortTowerDraw:addTo(self.layerRoot) -- 186
	self.bgGlow = DrawNode() -- 188
	self.bgGlow.order = 15 -- 189
	self.bgGlow.blendFunc = additive -- 190
	self.bgGlow:addTo(self.layerRoot) -- 191
	self.backdropArt = __TS__New(AssetSlotHost, self.layerRoot, 12) -- 193
	self.dioramaBg = __TS__New(DioramaLayerHost, self.layerRoot, 14) -- 194
	self.groundDraw = DrawNode() -- 196
	self.groundDraw.order = 20 -- 197
	self.groundDraw:addTo(self.layerRoot) -- 198
	self.groundArt = __TS__New(AssetSlotHost, self.layerRoot, 22) -- 199
	self.dioramaWorld = __TS__New(DioramaLayerHost, self.layerRoot, 28) -- 200
	self.worldArt = __TS__New(AssetSlotHost, self.layerRoot, 32) -- 201
	self.worldOverlayDraw = DrawNode() -- 202
	self.worldOverlayDraw.order = 33 -- 203
	self.worldOverlayDraw:addTo(self.layerRoot) -- 204
	self.dioramaFg = __TS__New(DioramaLayerHost, self.layerRoot, 34) -- 205
	self.fgDraw = DrawNode() -- 207
	self.fgDraw.order = 30 -- 208
	self.fgDraw:addTo(self.layerRoot) -- 209
	self.fgGlow = DrawNode() -- 211
	self.fgGlow.order = 35 -- 212
	self.fgGlow.blendFunc = additive -- 213
	self.fgGlow:addTo(self.layerRoot) -- 214
	self.uiLayer = Node() -- 218
	self.uiLayer.order = 52 -- 219
	self.uiLayer:addTo(parent) -- 220
	self.uiDraw = DrawNode() -- 222
	self.uiDraw.order = 0 -- 223
	self.uiDraw:addTo(self.uiLayer) -- 224
	self.uiArt = __TS__New(AssetSlotHost, self.uiLayer, 2) -- 226
	self.uiInkDraw = DrawNode() -- 228
	self.uiInkDraw.order = 4 -- 229
	self.uiInkDraw:addTo(self.uiLayer) -- 230
	self.uiGlow = DrawNode() -- 232
	self.uiGlow.order = 6 -- 233
	self.uiGlow.blendFunc = additive -- 234
	self.uiGlow:addTo(self.uiLayer) -- 235
	self.uiMask = DrawNode() -- 237
	self.uiMask.order = 8 -- 238
	self.uiMask:addTo(self.uiLayer) -- 239
	self.texts = __TS__New(TextPool, self.uiLayer, 10) -- 241
	self.bandRoot = Node() -- 244
	self.bandRoot.order = 51 -- 245
	self.bandRoot.visible = false -- 246
	self.bandRoot:addTo(parent) -- 247
	self.bandDraw = DrawNode() -- 248
	self.bandDraw.order = 0 -- 249
	self.bandDraw:addTo(self.bandRoot) -- 250
	self.bandArt = __TS__New(AssetSlotHost, self.bandRoot, 2) -- 251
	self.bandInk = DrawNode() -- 252
	self.bandInk.order = 4 -- 253
	self.bandInk:addTo(self.bandRoot) -- 254
	self.bandGlow = DrawNode() -- 255
	self.bandGlow.order = 6 -- 256
	self.bandGlow.blendFunc = additive -- 257
	self.bandGlow:addTo(self.bandRoot) -- 258
	self.bandTexts = __TS__New(TextPool, self.bandRoot, 10, { -- 259
		xs = 24, -- 259
		sm = 10, -- 259
		md = 8, -- 259
		lg = 2, -- 259
		seal = 4, -- 259
		sealLg = 2 -- 259
	}) -- 259
	self.roguelikeUi = __TS__New( -- 263
		RoguelikeUiPlugin, -- 263
		self.contract, -- 264
		function() return self.hud.talentSelected end, -- 265
		function(idx) -- 266
			self.hud.talentSelected = idx -- 267
		end -- 266
	) -- 266
	self.hud.roguelikeUiHandled = true -- 270
	self.hud.talentRectProvider = function(____, w, h, count, touchMode, safeTop) return self.roguelikeUi:getTalentCardRects( -- 271
		w, -- 272
		h, -- 272
		count, -- 272
		touchMode, -- 272
		safeTop -- 272
	) end -- 272
	self:registerPlugin(__TS__New(MingArtAuditPlugin)) -- 286
	self:registerPlugin(__TS__New(GateTransitionPlugin)) -- 287
	self:registerPlugin(__TS__New(LowpolyWorldPlugin)) -- 288
	self:registerPlugin(__TS__New(AfterimageArtifactPlugin)) -- 289
	self:registerPlugin(__TS__New(CarryPosePlugin)) -- 290
	self:registerPlugin(__TS__New(PrologueIntroPlugin)) -- 291
	self:registerPlugin(__TS__New(CuffShotsPlugin)) -- 292
	self:registerPlugin(__TS__New(TowerEndingsPlugin)) -- 293
	self:registerPlugin(__TS__New(WellMuseumPlugin, self.contract)) -- 294
	self:registerPlugin(__TS__New(ReloadWheelPlugin, self.contract)) -- 295
	self:registerPlugin(__TS__New(CraftBenchPlugin, self.contract)) -- 296
end -- 136
function WatchFrontend.prototype.registerPlugin(self, plugin) -- 300
	local i = 0 -- 301
	do -- 301
		i = 0 -- 302
		while i < #self.plugins do -- 302
			if self.plugins[i + 1].id == plugin.id then -- 302
				self.plugins[i + 1] = plugin -- 304
				self:syncRuntimeHooks() -- 305
				if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 305
					plugin:onBindPlay( -- 307
						self.boundPlay, -- 307
						self.contract:peekSnapshot(self.boundPlay) -- 307
					) -- 307
				end -- 307
				return -- 309
			end -- 309
			i = i + 1 -- 302
		end -- 302
	end -- 302
	local ____self_plugins_0 = self.plugins -- 302
	____self_plugins_0[#____self_plugins_0 + 1] = plugin -- 312
	self:syncRuntimeHooks() -- 313
	if self.boundPlay ~= nil and plugin.onBindPlay ~= nil then -- 313
		plugin:onBindPlay( -- 315
			self.boundPlay, -- 315
			self.contract:peekSnapshot(self.boundPlay) -- 315
		) -- 315
	end -- 315
end -- 300
function WatchFrontend.prototype.unregisterPlugin(self, id) -- 320
	local w = 0 -- 321
	local i = 0 -- 322
	do -- 322
		i = 0 -- 323
		while i < #self.plugins do -- 323
			if self.plugins[i + 1].id ~= id then -- 323
				self.plugins[w + 1] = self.plugins[i + 1] -- 325
				w = w + 1 -- 326
			end -- 326
			i = i + 1 -- 323
		end -- 323
	end -- 323
	__TS__ArraySetLength(self.plugins, w) -- 323
	self:syncRuntimeHooks() -- 330
end -- 320
function WatchFrontend.prototype.getPlugin(self, id) -- 334
	if self.roguelikeUi ~= nil and id == self.roguelikeUi.id then -- 334
		return self.roguelikeUi -- 336
	end -- 336
	local i = 0 -- 338
	do -- 338
		i = 0 -- 339
		while i < #self.plugins do -- 339
			if self.plugins[i + 1].id == id then -- 339
				return self.plugins[i + 1] -- 341
			end -- 341
			i = i + 1 -- 339
		end -- 339
	end -- 339
	return nil -- 344
end -- 334
function WatchFrontend.prototype.getPlugins(self) -- 347
	return self.plugins -- 348
end -- 347
function WatchFrontend.prototype.getReloadWheelLayout(self) -- 352
	local pl = self:getPlugin("fe-02-reload-wheel") -- 353
	if pl == nil or pl.getState == nil then -- 353
		return nil -- 355
	end -- 355
	local st = pl:getState() -- 357
	return {panelCenterX = st.panelCenterX, panelCenterY = st.panelCenterY, cellStep = st.cellStep} -- 358
end -- 352
function WatchFrontend.prototype.getCraftBenchSelectedIndex(self) -- 361
	local pl = self:getPlugin("fe-02-craft-bench") -- 362
	return pl ~= nil and pl.getSelectedIndex ~= nil and pl:getSelectedIndex() or 0 -- 363
end -- 361
function WatchFrontend.prototype.selectCraftBenchCardFromTouch(self, p, idx) -- 366
	local pl = self:getPlugin("fe-02-craft-bench") -- 367
	local ____temp_1 -- 368
	if pl ~= nil and pl.selectCardFromTouch ~= nil then -- 368
		____temp_1 = pl:selectCardFromTouch(p, idx) -- 368
	else -- 368
		____temp_1 = false -- 368
	end -- 368
	return ____temp_1 -- 368
end -- 366
function WatchFrontend.prototype.confirmCraftBenchFromTouch(self, p) -- 371
	local pl = self:getPlugin("fe-02-craft-bench") -- 372
	local ____temp_2 -- 373
	if pl ~= nil and pl.confirmSelectedFromTouch ~= nil then -- 373
		____temp_2 = pl:confirmSelectedFromTouch(p) -- 373
	else -- 373
		____temp_2 = false -- 373
	end -- 373
	return ____temp_2 -- 373
end -- 371
function WatchFrontend.prototype.syncRuntimeHooks(self) -- 381
	local g = _G -- 382
	local ____temp_3 -- 383
	if g.package ~= nil then -- 383
		____temp_3 = g.package.loaded -- 383
	else -- 383
		____temp_3 = nil -- 383
	end -- 383
	local loaded = ____temp_3 -- 383
	if loaded == nil then -- 383
		return -- 385
	end -- 385
	local rawFe = loaded["watch.fe"] -- 387
	if rawFe ~= nil and type(rawFe) == "table" then -- 387
		local watchFe = rawFe -- 389
		if watchFe.contract ~= self.contract then -- 389
			watchFe.contract = self.contract -- 391
			watchFe.audio = self.audio -- 392
			watchFe.soundscape = self.soundscape -- 393
			watchFe.registerPlugin = function(plugin) return self:registerPlugin(plugin) end -- 394
			watchFe.unregisterPlugin = function(id) return self:unregisterPlugin(id) end -- 395
			watchFe.getPlugin = function(id) return self:getPlugin(id) end -- 396
		end -- 396
		watchFe.mingAudit = self:getPlugin("fe03-ming-audit") -- 398
		watchFe.gateTransition = self:getPlugin("fe-01-gate-transition") -- 399
		watchFe.lowpolyWorld = self:getPlugin("fe-04-child-lowpoly") -- 400
		watchFe.afterimageArtifact = self:getPlugin("fe-06-afterimage-artifact") -- 401
		watchFe.carryPose = self:getPlugin("fe-02-carry-pose") -- 402
		watchFe.prologue = self:getPlugin("fe03-prologue-intro") -- 403
		watchFe.cuffShots = self:getPlugin("fe-01-cuff-shots") -- 404
		watchFe.towerEndings = self:getPlugin("fe-05-tower-endings") -- 405
		watchFe.wellMuseum = self:getPlugin("fe-06-well-museum") -- 406
		watchFe.reloadWheel = self:getPlugin("fe-02-reload-wheel") -- 407
		watchFe.craftBench = self:getPlugin("fe-02-craft-bench") -- 408
		watchFe.roguelikeUi = self.roguelikeUi -- 409
	end -- 409
end -- 381
function WatchFrontend.prototype.applyStageUi(self) -- 414
	local vp = self.stageVp -- 415
	local scale = math.max( -- 416
		0.25, -- 416
		math.min(vp.stageW / 1280, vp.stageH / 720) -- 416
	) -- 416
	self.uiLayer.position = Vec2(vp.stageX, vp.stageY) -- 417
	self.uiLayer.scaleX = scale -- 418
	self.uiLayer.scaleY = scale -- 419
	self.fullscreenUi = false -- 420
	self.uiSafe = vp.safeUi -- 421
end -- 414
function WatchFrontend.prototype.applyFullscreenUi(self) -- 425
	local vp = self.stageVp -- 426
	local scale = math.max(0.25, vp.uiFullScale) -- 427
	self.uiLayer.position = Vec2(0, 0) -- 428
	self.uiLayer.scaleX = scale -- 429
	self.uiLayer.scaleY = scale -- 430
	self.fullscreenUi = true -- 431
	self.uiSafe = self:fullscreenSafeInsets() -- 432
end -- 425
function WatchFrontend.prototype.fullscreenSafeInsets(self) -- 436
	local vp = self.stageVp -- 437
	local scale = math.max(0.25, vp.uiFullScale) -- 438
	return { -- 439
		left = math.min( -- 440
			160, -- 440
			math.max(0, vp.safe.left) / scale -- 440
		), -- 440
		right = math.min( -- 441
			160, -- 441
			math.max(0, vp.safe.right) / scale -- 441
		), -- 441
		top = math.min( -- 442
			160, -- 442
			math.max(0, vp.safe.top) / scale -- 442
		), -- 442
		bottom = math.min( -- 443
			160, -- 443
			math.max(0, vp.safe.bottom) / scale -- 443
		) -- 443
	} -- 443
end -- 436
function WatchFrontend.prototype.shouldUseFullscreenUi(self, pausedPlay) -- 448
	if pausedPlay == nil then -- 448
		pausedPlay = false -- 448
	end -- 448
	local vp = self.stageVp -- 449
	if not vp.isPortrait or not vp.portraitUi then -- 449
		return false -- 451
	end -- 451
	if self.screen ~= "play" then -- 451
		return true -- 454
	end -- 454
	return pausedPlay -- 456
end -- 448
function WatchFrontend.prototype.useStageTransform(self) -- 460
	if not self.stageTransformActive then -- 460
		self.stageTransformActive = true -- 462
		self.layerRoot.position = Vec2(self.stageVp.stageX, self.stageVp.stageY) -- 463
		self:drawStageMatte(self.stageVp) -- 464
	end -- 464
	self:applyStageUi() -- 466
end -- 460
function WatchFrontend.prototype.useFullscreenTransform(self, takeLayerRoot) -- 470
	self.stageTransformActive = false -- 471
	if takeLayerRoot then -- 471
		self.layerRoot.position = Vec2(0, 0) -- 473
		self.stageMatte:clear() -- 474
	end -- 474
	self:applyFullscreenUi() -- 476
end -- 470
function WatchFrontend.prototype.resizeInterface(self, w, h) -- 479
	local scale = math.max( -- 480
		0.25, -- 480
		math.min(w / 1280, h / 720) -- 480
	) -- 480
	self.uiLayer.scaleX = scale -- 481
	self.uiLayer.scaleY = scale -- 482
	return scale -- 483
end -- 479
function WatchFrontend.prototype.setVisible(self, v) -- 487
	self.layerRoot.visible = v -- 488
	self.stageMatte.visible = v -- 489
	if not v then -- 489
		self.xiaoman3d:hide() -- 491
		self.cam.projection = nil -- 492
		self.texts:hideAll() -- 493
	end -- 493
end -- 487
function WatchFrontend.prototype.bindPlay(self, p, w, h) -- 498
	self:syncRuntimeHooks() -- 499
	local prevRoomKey = self.boundPlay ~= nil and self.boundPlay.room.key or "" -- 500
	local preserveCarryOver = prevRoomKey ~= "" and prevRoomKey ~= p.room.key and p.run.source == "official" -- 501
	local seamless3DGateHandoff = prevRoomKey == "city_night" and p.room.key == "xiaoman_journey" -- 502
	self.boundPlay = p -- 503
	p.useEscortDeathSummary = true -- 504
	p:openTalentDraft() -- 505
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 506
	if not seamless3DGateHandoff then -- 506
		self.xiaoman3d:hide() -- 508
		self.cam.projection = nil -- 509
	end -- 509
	self.cam:snap(p, w, h) -- 511
	self.adapter:reset(p) -- 512
	self.contract:resetForRoom(p) -- 513
	self.audio:stopRoomTransient() -- 514
	self.soundscape:resetForRoom(p) -- 515
	self.actors:reset(p) -- 516
	self.sceneFx:reset(p.room.key) -- 517
	self.atmosphereGrade:reset() -- 518
	self.outsideMemory3dTimer = -1 -- 519
	self.outsideMemory3dDone = false -- 520
	self.occlusion:reset() -- 521
	self.vfx:reset() -- 522
	self.hud:reset(p) -- 523
	self.waypoints:reset() -- 524
	self.jitTip:dismiss() -- 525
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver, seamless3DGateHandoff) -- 526
	local initView = self.contract:peekSnapshot(p) -- 528
	if #self.plugins > 0 then -- 528
		local i = 0 -- 530
		do -- 530
			i = 0 -- 531
			while i < #self.plugins do -- 531
				local pl = self.plugins[i + 1] -- 532
				if pl.onBindPlay ~= nil then -- 532
					pl:onBindPlay(p, initView) -- 534
				end -- 534
				i = i + 1 -- 531
			end -- 531
		end -- 531
	end -- 531
	self.roguelikeUi:onBindPlay(p, initView) -- 538
end -- 498
function WatchFrontend.prototype.clearAll(self) -- 541
	self.bgDraw:clear() -- 542
	self.escortTowerDraw:clear() -- 543
	self.bgGlow:clear() -- 544
	self.groundDraw:clear() -- 545
	self.fgDraw:clear() -- 546
	self.worldOverlayDraw:clear() -- 547
	self.fgGlow:clear() -- 548
	self.uiDraw:clear() -- 549
	self.uiInkDraw:clear() -- 550
	self.uiGlow:clear() -- 551
	self.uiMask:clear() -- 552
	self.backdropArt:beginFrame() -- 553
	self.groundArt:beginFrame() -- 554
	self.dioramaBg:beginFrame() -- 555
	self.dioramaWorld:beginFrame() -- 556
	self.dioramaFg:beginFrame() -- 557
	self.worldArt:beginFrame() -- 558
	self.uiArt:beginFrame() -- 559
	self.texts:beginFrame() -- 560
end -- 541
function WatchFrontend.prototype.finishFrame(self) -- 563
	self.backdropArt:endFrame() -- 564
	self.groundArt:endFrame() -- 565
	self.dioramaBg:endFrame() -- 566
	self.dioramaWorld:endFrame() -- 567
	self.dioramaFg:endFrame() -- 568
	self.worldArt:endFrame() -- 569
	self.uiArt:endFrame() -- 570
	self.texts:endFrame() -- 571
end -- 563
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 575
	self.stageVp = vp -- 576
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 577
	self.stageTransformActive = true -- 578
	self:drawStageMatte(vp) -- 579
	self:applyStageUi() -- 580
end -- 575
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 584
	self.stageMatte:clear() -- 585
	local sx = vp.stageX -- 586
	local sy = vp.stageY -- 587
	local sw = vp.stageW -- 588
	local sh = vp.stageH -- 589
	local rightX = sx + sw -- 590
	local topY = sy + sh -- 591
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 591
		return -- 593
	end -- 593
	local ink = toColor(PALETTE.inkVoid, 255) -- 595
	local line = toColor(PALETTE.silkDim, 92) -- 596
	if sx > 0 then -- 596
		self.stageMatte:drawRect( -- 598
			Rect(0, 0, sx, vp.fullH), -- 598
			ink -- 598
		) -- 598
	end -- 598
	if rightX < vp.fullW then -- 598
		self.stageMatte:drawRect( -- 601
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 601
			ink -- 601
		) -- 601
	end -- 601
	if sy > 0 then -- 601
		self.stageMatte:drawRect( -- 604
			Rect(sx, 0, sw, sy), -- 604
			ink -- 604
		) -- 604
	end -- 604
	if topY < vp.fullH then -- 604
		self.stageMatte:drawRect( -- 607
			Rect(sx, topY, sw, vp.fullH - topY), -- 607
			ink -- 607
		) -- 607
	end -- 607
	if not vp.isPortrait then -- 607
		if sx > 0 or rightX < vp.fullW then -- 607
			self.stageMatte:drawSegment( -- 611
				Vec2(sx, sy), -- 611
				Vec2(sx, topY), -- 611
				1, -- 611
				line -- 611
			) -- 611
			self.stageMatte:drawSegment( -- 612
				Vec2(rightX, sy), -- 612
				Vec2(rightX, topY), -- 612
				1, -- 612
				line -- 612
			) -- 612
		end -- 612
		if sy > 0 or topY < vp.fullH then -- 612
			self.stageMatte:drawSegment( -- 615
				Vec2(sx, sy), -- 615
				Vec2(rightX, sy), -- 615
				1, -- 615
				line -- 615
			) -- 615
			self.stageMatte:drawSegment( -- 616
				Vec2(sx, topY), -- 616
				Vec2(rightX, topY), -- 616
				1, -- 616
				line -- 616
			) -- 616
		end -- 616
	end -- 616
end -- 584
function WatchFrontend.prototype.showToast(self, text, duration) -- 622
	if duration == nil then -- 622
		duration = 1.8 -- 622
	end -- 622
	self.toastText = text -- 623
	self.toastTimer = duration -- 624
end -- 622
function WatchFrontend.prototype.getToastText(self) -- 627
	return self.toastTimer > 0 and self.toastText or "" -- 628
end -- 627
function WatchFrontend.prototype.setSaveWarning(self, text) -- 632
	self.saveWarningText = text -- 633
end -- 632
function WatchFrontend.prototype.getSaveWarning(self) -- 636
	return self.saveWarningText -- 637
end -- 636
function WatchFrontend.prototype.drawSaveWarning(self, uiW) -- 640
	if self.saveWarningText == "" then -- 640
		return -- 642
	end -- 642
	local cx = uiW * 0.5 -- 644
	local cy = 128 + self.uiSafe.bottom * 0.6 -- 645
	local veilW = math.max( -- 646
		320, -- 646
		math.min( -- 646
			uiW - 48, -- 646
			visualTextWidth(self.saveWarningText, 16) + 72 -- 646
		) -- 646
	) -- 646
	drawSilkVeil( -- 647
		self.uiDraw, -- 647
		self.uiArt, -- 647
		"fe_save_warn_veil", -- 647
		cx, -- 647
		cy, -- 647
		veilW, -- 647
		34, -- 647
		PALETTE.inkWarm, -- 647
		0.88, -- 647
		8 -- 647
	) -- 647
	self.texts:put( -- 648
		"xs", -- 648
		self.saveWarningText, -- 648
		cx, -- 648
		cy, -- 648
		toColor(PALETTE.rouge), -- 648
		0.5, -- 648
		0.5, -- 648
		"Center", -- 648
		1.2, -- 648
		0.96, -- 648
		0.08 -- 648
	) -- 648
end -- 640
function WatchFrontend.prototype.drawToast(self, uiW) -- 651
	self:drawSaveWarning(uiW) -- 652
	if self.toastTimer <= 0 or self.toastText == "" then -- 652
		return -- 654
	end -- 654
	local alpha = math.min(1, self.toastTimer * 2.4) -- 656
	local cx = uiW * 0.5 -- 657
	local cy = 82 + self.uiSafe.bottom * 0.6 -- 658
	local veilW = math.max( -- 659
		340, -- 659
		math.min( -- 659
			uiW - 80, -- 659
			visualTextWidth(self.toastText, 18) + 84 -- 659
		) -- 659
	) -- 659
	drawSilkVeil( -- 660
		self.uiDraw, -- 660
		self.uiArt, -- 660
		"fe_toast_veil", -- 660
		cx, -- 660
		cy, -- 660
		veilW, -- 660
		40, -- 660
		PALETTE.inkWarm, -- 660
		0.88 * alpha, -- 660
		9 -- 660
	) -- 660
	self.texts:put( -- 661
		"sm", -- 661
		self.toastText, -- 661
		cx, -- 661
		cy, -- 661
		toColor(PALETTE.amberCore), -- 661
		0.5, -- 661
		0.5, -- 661
		"Center", -- 661
		1.4, -- 661
		0.96 * alpha, -- 661
		0.08 -- 661
	) -- 661
end -- 651
function WatchFrontend.prototype.renderPortraitBand(self, p, input, assistHintsEnabled, playing) -- 668
	local vp = self.stageVp -- 669
	local active = playing and vp.isPortrait and vp.portraitUi and not p.paused and self.narrative.letterbox < 0.55 -- 670
	if not active then -- 670
		self.bandRoot.visible = false -- 673
		return -- 674
	end -- 674
	local scale = math.max(0.25, vp.uiFullScale) -- 676
	local bandW = vp.fullW / scale -- 677
	local bandDesignH = math.max(24, (vp.infoBandY1 - vp.infoBandY0) / scale) -- 678
	local bandH = math.min(bandDesignH, PORTRAIT_BAND_DESIGN_H) -- 680
	local bandPx = bandH * scale -- 681
	local bandY0 = vp.infoBandY0 + math.max( -- 682
		0, -- 682
		math.floor((vp.infoBandY1 - vp.infoBandY0 - bandPx) * 0.5 + 0.5) -- 682
	) -- 682
	self.bandRoot.visible = true -- 683
	self.bandRoot.position = Vec2(0, bandY0) -- 684
	self.bandRoot.scaleX = scale -- 685
	self.bandRoot.scaleY = scale -- 686
	self.bandDraw:clear() -- 687
	self.bandInk:clear() -- 688
	self.bandGlow:clear() -- 689
	self.bandArt:beginFrame() -- 690
	self.bandTexts:beginFrame() -- 691
	local safe = {left = vp.safe.left / scale, right = vp.safe.right / scale, top = 0, bottom = 0} -- 692
	self.hud:draw( -- 698
		self.bandDraw, -- 699
		self.bandInk, -- 700
		self.bandArt, -- 701
		self.bandGlow, -- 702
		self.bandTexts, -- 703
		p, -- 704
		self.cam, -- 705
		self.vfx, -- 706
		self.narrative.letterbox, -- 707
		scale, -- 708
		assistHintsEnabled, -- 709
		true, -- 710
		input.inputMode, -- 711
		input.gamepadLayout, -- 712
		safe, -- 713
		input.retryHoldProgress, -- 714
		true, -- 715
		Vec2(0, 0), -- 716
		false, -- 717
		0, -- 718
		true, -- 719
		true, -- 720
		bandW, -- 721
		bandH -- 722
	) -- 722
	self.narrative:drawPortraitBandGuidance( -- 724
		self.bandDraw, -- 725
		self.bandInk, -- 726
		self.bandGlow, -- 727
		self.bandArt, -- 728
		self.bandTexts, -- 729
		p, -- 730
		bandW, -- 731
		bandH, -- 732
		assistHintsEnabled, -- 733
		input.inputMode, -- 734
		input.gamepadLayout, -- 735
		safe -- 736
	) -- 736
	self.narrative:drawPortraitBandDialogue( -- 738
		self.bandDraw, -- 739
		self.bandInk, -- 740
		self.bandGlow, -- 741
		self.bandArt, -- 742
		self.bandTexts, -- 743
		p, -- 744
		bandW, -- 745
		bandH, -- 746
		input.inputMode, -- 747
		input.gamepadLayout, -- 748
		safe -- 749
	) -- 749
	self.bandTexts:endFrame() -- 751
	self.bandArt:endFrame() -- 752
end -- 668
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 756
	local uiScale = math.max( -- 757
		0.25, -- 757
		math.min(w / 1280, h / 720) -- 757
	) -- 757
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 758
end -- 756
function WatchFrontend.prototype.isMuseumExhibitOpen(self) -- 761
	local pl = self:getPlugin("fe-06-well-museum") -- 762
	return pl ~= nil and pl.isExhibitOpen ~= nil and pl:isExhibitOpen() -- 763
end -- 761
function WatchFrontend.prototype.closeMuseumExhibit(self) -- 766
	local pl = self:getPlugin("fe-06-well-museum") -- 767
	local ____opt_4 = pl and pl.closeExhibit -- 767
	if ____opt_4 ~= nil then -- 767
		____opt_4(pl) -- 768
	end -- 768
end -- 766
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 772
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self:isMuseumExhibitOpen() or self.narrative.letterbox >= 0.5 then -- 772
		return false -- 776
	end -- 776
	local useUiPtr = input.uiInside or input.uiPressed -- 778
	local ____useUiPtr_8 -- 779
	if useUiPtr then -- 779
		____useUiPtr_8 = input.uiInside -- 779
	else -- 779
		____useUiPtr_8 = input.inside -- 779
	end -- 779
	local inside = ____useUiPtr_8 -- 779
	local ____useUiPtr_9 -- 780
	if useUiPtr then -- 780
		____useUiPtr_9 = input.uiPressed -- 780
	else -- 780
		____useUiPtr_9 = input.fire.pressed -- 780
	end -- 780
	local pressed = ____useUiPtr_9 -- 780
	if not inside or not pressed then -- 780
		return false -- 782
	end -- 782
	local uiScale = math.max( -- 784
		0.25, -- 784
		math.min(w / 1280, h / 720) -- 784
	) -- 784
	local rawX = useUiPtr and input.uiX or input.mx -- 785
	local rawY = useUiPtr and input.uiY or input.my -- 786
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 787
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 788
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 789
	return rect.width > 0 and rect:containsPoint(pointer) -- 790
end -- 772
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 794
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 794
		return "none" -- 797
	end -- 797
	local hit = self.hud:getInteractPromptHit() -- 799
	if hit == nil then -- 799
		return "none" -- 801
	end -- 801
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 803
	local ____useUiPtr_10 -- 804
	if useUiPtr then -- 804
		____useUiPtr_10 = input.uiInside -- 804
	else -- 804
		____useUiPtr_10 = input.inside -- 804
	end -- 804
	local inside = ____useUiPtr_10 -- 804
	local ____useUiPtr_11 -- 805
	if useUiPtr then -- 805
		____useUiPtr_11 = input.uiPressed -- 805
	else -- 805
		____useUiPtr_11 = input.fire.pressed -- 805
	end -- 805
	local pressed = ____useUiPtr_11 -- 805
	local ____useUiPtr_12 -- 806
	if useUiPtr then -- 806
		____useUiPtr_12 = input.uiHeld -- 806
	else -- 806
		____useUiPtr_12 = input.fire.held -- 806
	end -- 806
	local held = ____useUiPtr_12 -- 806
	if not inside then -- 806
		return "none" -- 808
	end -- 808
	if hit.mode == "tap" and not pressed then -- 808
		return "none" -- 811
	end -- 811
	if hit.mode == "hold" and not held and not pressed then -- 811
		return "none" -- 814
	end -- 814
	local uiScale = math.max( -- 816
		0.25, -- 816
		math.min(w / 1280, h / 720) -- 816
	) -- 816
	local rawX = useUiPtr and input.uiX or input.mx -- 817
	local rawY = useUiPtr and input.uiY or input.my -- 818
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 819
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 820
end -- 794
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 823
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 824
end -- 823
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 828
	local offers = p:getStoryTalentOffers() -- 829
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 829
		return {} -- 831
	end -- 831
	local uiScale = math.max( -- 833
		0.25, -- 833
		math.min(w / 1280, h / 720) -- 833
	) -- 833
	return self.hud:talentCardRects( -- 834
		w / uiScale, -- 834
		h / uiScale, -- 834
		#offers, -- 834
		touchMode, -- 834
		self.stageVp.safeUi.top -- 834
	) -- 834
end -- 828
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 838
	if not p.escortFailed then -- 838
		return nil -- 840
	end -- 840
	local uiScale = math.max( -- 842
		0.25, -- 842
		math.min(w / 1280, h / 720) -- 842
	) -- 842
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 843
end -- 838
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 847
	if not p.escortFailed then -- 847
		return "" -- 849
	end -- 849
	if input.inputMode == "gamepad" and not input.uiPressed then -- 849
		return "" -- 852
	end -- 852
	local useUiPtr = input.uiInside or input.uiPressed -- 854
	local ____useUiPtr_13 -- 855
	if useUiPtr then -- 855
		____useUiPtr_13 = input.uiInside -- 855
	else -- 855
		____useUiPtr_13 = input.inside -- 855
	end -- 855
	local inside = ____useUiPtr_13 -- 855
	if not inside then -- 855
		return "" -- 857
	end -- 857
	local uiScale = math.max( -- 859
		0.25, -- 859
		math.min(w / 1280, h / 720) -- 859
	) -- 859
	local rawX = useUiPtr and input.uiX or input.mx -- 860
	local rawY = useUiPtr and input.uiY or input.my -- 861
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 862
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 863
	if btns.retry:containsPoint(pointer) then -- 863
		self.roguelikeUi.deathSelected = 0 -- 865
		return "retry" -- 866
	end -- 866
	if btns.title:containsPoint(pointer) then -- 866
		self.roguelikeUi.deathSelected = 1 -- 869
		return "title" -- 870
	end -- 870
	return "" -- 872
end -- 847
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 875
	if kind == "hover" then -- 875
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 877
	elseif kind == "confirm" then -- 877
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.ogg", 0.72, 0.05) -- 879
	elseif kind == "back" then -- 879
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 881
	elseif kind == "start" then -- 881
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.ogg", 0.82, 0.08) -- 883
	elseif kind == "pauseOpen" then -- 883
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 885
	elseif kind == "pauseClose" then -- 885
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.ogg", 0.66, 0.08) -- 887
	elseif kind == "toggle" then -- 887
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.ogg", 0.64, 0.04) -- 889
	end -- 889
end -- 875
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 894
	self:syncRuntimeHooks() -- 895
	local safeDt = math.min( -- 896
		0.05, -- 896
		math.max(0, dt) -- 896
	) -- 896
	self.time = self.time + safeDt -- 897
	if self.toastTimer > 0 then -- 897
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 899
	end -- 899
	if self.screen == "title" and self.boundPlay ~= nil then -- 899
		self.audio:stopRoomTransient() -- 902
		self.boundPlay = nil -- 903
	end -- 903
	self.audio:update(safeDt) -- 905
	self.audio:noteFrameHealth(false) -- 906
	self.xiaoman3d:hide() -- 907
	self.atmosphereGrade:clearPostEffect() -- 908
	self.cam.projection = nil -- 909
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 910
	self:setVisible(true) -- 911
	self:clearAll() -- 912
	self.bandRoot.visible = false -- 913
	local fullscreenMenu = self:shouldUseFullscreenUi() -- 914
	local uiScale = 0 -- 915
	local menuW = w -- 916
	local menuH = h -- 917
	local menuSafe = self.stageVp.safeUi -- 918
	if fullscreenMenu then -- 918
		self:useFullscreenTransform(true) -- 920
		uiScale = math.max(0.25, self.stageVp.uiFullScale) -- 921
		menuW = self.stageVp.fullW -- 922
		menuH = self.stageVp.fullH -- 923
		menuSafe = self:fullscreenSafeInsets() -- 924
	else -- 924
		self:useStageTransform() -- 926
		uiScale = self:resizeInterface(w, h) -- 927
	end -- 927
	local act = self.menus:updateAndDrawScreen( -- 929
		dt, -- 930
		self.screen, -- 931
		input, -- 932
		self.stage, -- 933
		self.bgDraw, -- 934
		self.bgGlow, -- 935
		self.backdropArt, -- 936
		self.uiArt, -- 937
		self.uiDraw, -- 938
		self.uiInkDraw, -- 939
		self.uiGlow, -- 940
		self.texts, -- 941
		menuW, -- 942
		menuH, -- 943
		uiScale, -- 944
		menuSafe -- 945
	) -- 945
	if self.screen == "title" then -- 945
		self.sceneFx:drawTitleAtmosphere( -- 948
			self.bgGlow, -- 949
			self.fgGlow, -- 950
			self.backdropArt, -- 951
			self.worldArt, -- 952
			fullscreenMenu and self.stageVp.fullW or w, -- 953
			fullscreenMenu and self.stageVp.fullH or h, -- 954
			self.time -- 955
		) -- 955
	end -- 955
	self:drawToast(menuW / uiScale) -- 958
	self:finishFrame() -- 959
	return act -- 960
end -- 894
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 964
	local offers = p:getStoryTalentOffers() -- 965
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 965
		return false -- 967
	end -- 967
	if input.inputMode == "gamepad" and not input.uiPressed then -- 967
		return false -- 970
	end -- 970
	local useUiPtr = input.uiInside or input.uiPressed -- 972
	local ____useUiPtr_14 -- 973
	if useUiPtr then -- 973
		____useUiPtr_14 = input.uiInside -- 973
	else -- 973
		____useUiPtr_14 = input.inside -- 973
	end -- 973
	local inside = ____useUiPtr_14 -- 973
	if not inside then -- 973
		return false -- 975
	end -- 975
	local uiScale = math.max( -- 977
		0.25, -- 977
		math.min(w / 1280, h / 720) -- 977
	) -- 977
	local uiW = w / uiScale -- 978
	local uiH = h / uiScale -- 979
	local rawX = useUiPtr and input.uiX or input.mx -- 980
	local rawY = useUiPtr and input.uiY or input.my -- 981
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 982
	local boxes = self.hud:talentCardRects( -- 983
		uiW, -- 983
		uiH, -- 983
		#offers, -- 983
		input:isTouchMode(), -- 983
		self.stageVp.safeUi.top -- 983
	) -- 983
	local i = 0 -- 984
	do -- 984
		i = 0 -- 985
		while i < #boxes do -- 985
			if boxes[i + 1]:containsPoint(pointer) then -- 985
				return p:chooseTalent(i) -- 987
			end -- 987
			i = i + 1 -- 985
		end -- 985
	end -- 985
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 991
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 992
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 993
end -- 964
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 998
	self:syncRuntimeHooks() -- 999
	self:setVisible(true) -- 1000
	if self.boundPlay ~= p then -- 1000
		self:bindPlay(p, w, h) -- 1002
	end -- 1002
	local pauseFullscreen = p.paused and self:shouldUseFullscreenUi(true) -- 1005
	if not pauseFullscreen then -- 1005
		self:useStageTransform() -- 1007
	end -- 1007
	local safeDt = math.min( -- 1009
		0.05, -- 1009
		math.max(0.001, dt) -- 1009
	) -- 1009
	if self.toastTimer > 0 then -- 1009
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 1011
	end -- 1011
	self.audio:setPaused(p.paused) -- 1013
	self.audio:setCameraRef( -- 1014
		self.cam.x, -- 1014
		w / math.max(0.25, self.cam.ppu) -- 1014
	) -- 1014
	self.audio:update(safeDt) -- 1015
	self.audio:noteFrameHealth(p.paused) -- 1016
	local ev -- 1018
	local worldDt = 0 -- 1019
	local uiDt = 0 -- 1020
	if not p.paused then -- 1020
		ev = self.adapter:sample(p) -- 1024
		local ____ev_shotFired_15 -- 1025
		if ev.shotFired then -- 1025
			____ev_shotFired_15 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 1025
		else -- 1025
			____ev_shotFired_15 = nil -- 1025
		end -- 1025
		local shotMuzzle = ____ev_shotFired_15 -- 1025
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 1026
		self.audio:ingestEvents(ev, p) -- 1027
		if ev.playerHit then -- 1027
			input:vibrate(0.036) -- 1029
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 1029
			input:vibrate(0.024) -- 1031
		elseif ev.coverDeflect then -- 1031
			input:vibrate(0.018) -- 1033
		elseif ev.knockPulse then -- 1033
			input:vibrate(0.014) -- 1035
		end -- 1035
	else -- 1035
		ev = self.adapter:emptyFrame(p) -- 1039
		self.narrative.wipeT = 0 -- 1040
	end -- 1040
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 1043
	if not p.paused then -- 1043
		local clampedScale = math.max( -- 1045
			0, -- 1045
			math.min(2, view.timeScale) -- 1045
		) -- 1045
		uiDt = safeDt -- 1046
		worldDt = safeDt * clampedScale -- 1047
	end -- 1047
	local uiScale = self:resizeInterface(w, h) -- 1050
	local uiW = w / uiScale -- 1051
	local uiH = h / uiScale -- 1052
	local ctx = { -- 1054
		p = p, -- 1055
		view = view, -- 1056
		events = ev, -- 1057
		input = input, -- 1058
		cam = self.cam, -- 1059
		audio = self.audio, -- 1060
		assets = self.worldArt, -- 1061
		backdropArt = self.backdropArt, -- 1062
		worldArt = self.worldArt, -- 1063
		uiArt = self.uiArt, -- 1064
		uiMask = self.uiMask, -- 1065
		dioramaBg = self.dioramaBg, -- 1066
		dioramaWorld = self.dioramaWorld, -- 1067
		dioramaFg = self.dioramaFg, -- 1068
		texts = self.texts, -- 1069
		worldDt = worldDt, -- 1070
		uiDt = uiDt, -- 1071
		w = w, -- 1072
		h = h, -- 1073
		uiW = uiW, -- 1074
		uiH = uiH, -- 1075
		uiScale = uiScale, -- 1076
		safeUi = self.stageVp.safeUi, -- 1077
		paused = p.paused -- 1078
	} -- 1078
	local i = 0 -- 1082
	do -- 1082
		i = 0 -- 1083
		while i < #self.plugins do -- 1083
			local pl = self.plugins[i + 1] -- 1084
			if pl.update ~= nil then -- 1084
				pl:update(ctx) -- 1086
			end -- 1086
			i = i + 1 -- 1083
		end -- 1083
	end -- 1083
	self.roguelikeUi:update(ctx) -- 1089
	local reloadScale = view.reloadSession.active and math.max( -- 1092
		0.25, -- 1092
		math.min(1, view.timeScale) -- 1092
	) or 1 -- 1092
	local focusScale = math.max( -- 1093
		0.25, -- 1093
		math.min( -- 1093
			1, -- 1093
			self.roguelikeUi:getFocusScale() -- 1093
		) -- 1093
	) -- 1093
	self.audio:setWorldPlaySpeed(math.min(reloadScale, focusScale)) -- 1094
	if not p.paused then -- 1094
		self.time = self.time + worldDt -- 1097
		self.cam:update(worldDt, p, w, h) -- 1098
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 1099
		self.audio:setCameraRef( -- 1100
			self.cam.x, -- 1100
			w / math.max(0.25, self.cam.ppu) -- 1100
		) -- 1100
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 1101
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 1102
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 1103
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 1104
		if view.visualMode == "pixel" then -- 1104
			self.sceneFx:update(worldDt, p, self.cam) -- 1106
		end -- 1106
		self.vfx:update( -- 1108
			worldDt, -- 1108
			themeOf(p.room.key).ambient -- 1108
		) -- 1108
		self.hud:update(safeDt, p) -- 1109
		self.narrative:update( -- 1110
			safeDt, -- 1110
			p, -- 1110
			ev, -- 1110
			input.frameInteractPressed, -- 1110
			self.audio -- 1110
		) -- 1110
	else -- 1110
		self.cam:update(0, p, w, h) -- 1112
	end -- 1112
	self:clearAll() -- 1115
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 1117
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 1118
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 1119
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 1120
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 1121
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 1123
	if p.room.key == "outside" or p.room.key == "xiaoman_journey" then -- 1123
		local beatTriggered = __TS__ArraySome( -- 1125
			ev.storyBeats, -- 1125
			function(____, b) return b.beat == "red_cart_memory" end -- 1125
		) -- 1125
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 1125
			self.outsideMemory3dDone = true -- 1127
			self.outsideMemory3dTimer = 0 -- 1128
		end -- 1128
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 1128
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 1131
			if self.outsideMemory3dTimer >= 1.85 then -- 1131
				self.outsideMemory3dTimer = -1 -- 1133
			end -- 1133
		end -- 1133
	else -- 1133
		self.outsideMemory3dTimer = -1 -- 1137
		self.outsideMemory3dDone = false -- 1138
	end -- 1138
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 1140
		0, -- 1141
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 1141
	) or rawClothMem -- 1141
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 1144
	local ____temp_16 -- 1152
	if towerLive ~= nil then -- 1152
		____temp_16 = towerLive.active -- 1152
	else -- 1152
		____temp_16 = false -- 1152
	end -- 1152
	local ____temp_24 = {active = ____temp_16, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 1151
	local ____temp_17 -- 1158
	if gateDbg ~= nil then -- 1158
		____temp_17 = gateDbg.active -- 1158
	else -- 1158
		____temp_17 = false -- 1158
	end -- 1158
	local ____temp_19 = gateDbg ~= nil and gateDbg.morph or 0 -- 1159
	local ____temp_20 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 1160
	local ____temp_21 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 1161
	local ____temp_22 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 1162
	local ____temp_23 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 1163
	local ____temp_18 -- 1164
	if gateDbg ~= nil then -- 1164
		____temp_18 = gateDbg.behindGateSilent -- 1164
	else -- 1164
		____temp_18 = false -- 1164
	end -- 1164
	local camCue = {tower = ____temp_24, gate = { -- 1150
		active = ____temp_17, -- 1158
		morph = ____temp_19, -- 1159
		effectiveMorph = ____temp_20, -- 1160
		countTick = ____temp_21, -- 1161
		reunionPixelReturn = ____temp_22, -- 1162
		behindGateImpulse = ____temp_23, -- 1163
		behindGateSilent = ____temp_18 -- 1164
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 1164
	if use3D then -- 1164
		self.xiaoman3d:render( -- 1172
			p, -- 1172
			self.cam, -- 1172
			self.actors, -- 1172
			worldDt, -- 1172
			w, -- 1172
			h, -- 1172
			self.stageVp, -- 1172
			self.worldOverlayDraw, -- 1172
			camCue -- 1172
		) -- 1172
	else -- 1172
		self.xiaoman3d:hide() -- 1174
		self.cam.projection = nil -- 1175
		local backdropHandled = false -- 1178
		if view.visualMode == "pixel" and self.worldFacade:supports(p.room.key) then -- 1178
			backdropHandled = self.worldFacade:drawBackdrop( -- 1180
				self.bgDraw, -- 1180
				self.bgGlow, -- 1180
				self.backdropArt, -- 1180
				p, -- 1180
				self.cam, -- 1180
				self.time -- 1180
			) -- 1180
		end -- 1180
		if not backdropHandled then -- 1180
			do -- 1180
				i = 0 -- 1183
				while i < #self.plugins do -- 1183
					local pl = self.plugins[i + 1] -- 1184
					if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 1184
						backdropHandled = true -- 1186
					end -- 1186
					i = i + 1 -- 1183
				end -- 1183
			end -- 1183
		end -- 1183
		if not backdropHandled then -- 1183
			self.stage:drawBackdrop( -- 1191
				self.bgDraw, -- 1191
				self.bgGlow, -- 1191
				self.backdropArt, -- 1191
				p, -- 1191
				self.cam, -- 1191
				self.time -- 1191
			) -- 1191
		end -- 1191
		if view.visualMode == "pixel" then -- 1191
			self.escortWorld:drawBackdropOverlay( -- 1194
				self.bgDraw, -- 1194
				self.bgGlow, -- 1194
				self.backdropArt, -- 1194
				p, -- 1194
				self.cam, -- 1194
				self.time, -- 1194
				self.escortTowerDraw -- 1194
			) -- 1194
			self.sceneFx:drawBackdropFx( -- 1195
				self.bgDraw, -- 1195
				self.bgGlow, -- 1195
				self.backdropArt, -- 1195
				p, -- 1195
				self.cam -- 1195
			) -- 1195
		end -- 1195
		local worldHandled = false -- 1199
		do -- 1199
			i = 0 -- 1200
			while i < #self.plugins do -- 1200
				local pl = self.plugins[i + 1] -- 1201
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1201
					worldHandled = true -- 1203
				end -- 1203
				i = i + 1 -- 1200
			end -- 1200
		end -- 1200
		if not worldHandled then -- 1200
			self.stage:drawPlayableWorld( -- 1207
				self.groundDraw, -- 1208
				self.fgGlow, -- 1209
				self.worldArt, -- 1210
				p, -- 1211
				self.cam, -- 1212
				self.time, -- 1213
				self.occlusion, -- 1214
				worldDt, -- 1215
				self.groundArt, -- 1216
				self.fgDraw, -- 1217
				self.worldOverlayDraw -- 1218
			) -- 1218
		end -- 1218
		local propsHandled = false -- 1223
		do -- 1223
			i = 0 -- 1224
			while i < #self.plugins do -- 1224
				local pl = self.plugins[i + 1] -- 1225
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1225
					propsHandled = true -- 1227
				end -- 1227
				i = i + 1 -- 1224
			end -- 1224
		end -- 1224
		if not propsHandled then -- 1224
			self.props:drawAll( -- 1231
				self.fgDraw, -- 1231
				self.fgGlow, -- 1231
				self.worldArt, -- 1231
				p, -- 1231
				self.cam, -- 1231
				self.time, -- 1231
				self.occlusion, -- 1231
				worldDt, -- 1231
				self.groundArt -- 1231
			) -- 1231
		end -- 1231
		if view.visualMode == "pixel" then -- 1231
			self.escortWorld:drawWorldSetpieces( -- 1234
				self.fgDraw, -- 1234
				self.fgGlow, -- 1234
				self.worldArt, -- 1234
				p, -- 1234
				view, -- 1234
				self.cam, -- 1234
				self.time -- 1234
			) -- 1234
			self.sceneFx:drawWorldFx( -- 1235
				self.fgDraw, -- 1235
				self.fgGlow, -- 1235
				self.worldArt, -- 1235
				p, -- 1235
				self.cam -- 1235
			) -- 1235
		end -- 1235
		if view.visualMode ~= "museum" then -- 1235
			local pose -- 1240
			for ____, pl in ipairs(self.plugins) do -- 1241
				if pl.drawPartyPose ~= nil then -- 1241
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1243
					if pose ~= nil then -- 1243
						break -- 1244
					end -- 1244
				end -- 1244
			end -- 1244
			self.actors:drawAll( -- 1247
				self.worldOverlayDraw, -- 1247
				self.fgGlow, -- 1247
				self.worldArt, -- 1247
				p, -- 1247
				self.cam, -- 1247
				pose -- 1247
			) -- 1247
		end -- 1247
		do -- 1247
			i = 0 -- 1249
			while i < #self.plugins do -- 1249
				local pl = self.plugins[i + 1] -- 1250
				if pl.drawActorsOverlay ~= nil then -- 1250
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1252
				end -- 1252
				i = i + 1 -- 1249
			end -- 1249
		end -- 1249
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 1255
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 1258
		if view.visualMode == "pixel" then -- 1258
			self.worldFacade:drawInteriorCutaways( -- 1262
				self.worldOverlayDraw, -- 1262
				self.worldArt, -- 1262
				p, -- 1262
				self.cam, -- 1262
				worldDt -- 1262
			) -- 1262
			self.stage:drawForegroundFraming( -- 1263
				self.worldOverlayDraw, -- 1263
				w, -- 1263
				h, -- 1263
				p, -- 1263
				self.cam -- 1263
			) -- 1263
			self.escortWorld:drawForegroundFraming( -- 1264
				self.worldOverlayDraw, -- 1264
				self.fgGlow, -- 1264
				self.worldArt, -- 1264
				p, -- 1264
				self.cam, -- 1264
				self.time -- 1264
			) -- 1264
			self.sceneFx:drawForegroundWeather( -- 1265
				self.fgGlow, -- 1265
				p, -- 1265
				self.cam, -- 1265
				w, -- 1265
				h -- 1265
			) -- 1265
		end -- 1265
	end -- 1265
	self.atmosphereGrade:update( -- 1268
		worldDt, -- 1268
		p, -- 1268
		view, -- 1268
		use3D, -- 1268
		camCue -- 1268
	) -- 1268
	self.atmosphereGrade:drawOverlay( -- 1269
		self.worldOverlayDraw, -- 1269
		self.fgGlow, -- 1269
		p, -- 1269
		view, -- 1269
		w, -- 1269
		h, -- 1269
		use3D, -- 1269
		camCue -- 1269
	) -- 1269
	self.vfx:drawScreenVfx( -- 1270
		self.fgGlow, -- 1270
		w, -- 1270
		h, -- 1270
		p.room.key, -- 1270
		not use3D and view.visualMode ~= "pixel" -- 1270
	) -- 1270
	local action = {type = "none"} -- 1273
	if p.paused then -- 1273
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not ((p.room.key == "tower" or p.room.key == "xiaoman_journey") and p.phase == "tower-end") -- 1275
		if pauseFullscreen then -- 1275
			self:useFullscreenTransform(false) -- 1280
		end -- 1280
		local pauseScale = pauseFullscreen and math.max(0.25, self.stageVp.uiFullScale) or uiScale -- 1282
		local pauseW = pauseFullscreen and self.stageVp.uiFullW or uiW -- 1283
		local pauseH = pauseFullscreen and self.stageVp.uiFullH or uiH -- 1284
		local pauseSafe = pauseFullscreen and self:fullscreenSafeInsets() or self.stageVp.safeUi -- 1285
		action = self.menus:updateAndDrawPause( -- 1286
			safeDt, -- 1287
			input, -- 1288
			self.uiDraw, -- 1289
			self.uiInkDraw, -- 1290
			self.uiArt, -- 1291
			self.uiGlow, -- 1292
			self.texts, -- 1293
			pauseW, -- 1294
			pauseH, -- 1295
			pauseScale, -- 1296
			view.assistHintsEnabled, -- 1297
			function() -- 1298
				local next = self.contract:toggleAssistHints() -- 1299
				input.settings.assistHints = next -- 1300
				saveControlSettings(input.settings) -- 1301
			end, -- 1298
			pauseSafe, -- 1303
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1304
			view.roguelike.active, -- 1305
			function() -- 1306
				self.roguelikeUi:openLedger() -- 1307
			end, -- 1306
			canSaveCurrent, -- 1309
			p.room.key == "tutorial" -- 1310
		) -- 1310
	else -- 1310
		local cutsceneHandled = false -- 1314
		do -- 1314
			i = 0 -- 1315
			while i < #self.plugins do -- 1315
				local pl = self.plugins[i + 1] -- 1316
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1316
					self.uiDraw, -- 1318
					self.uiInkDraw, -- 1318
					self.uiArt, -- 1318
					self.uiGlow, -- 1318
					ctx -- 1318
				) then -- 1318
					cutsceneHandled = true -- 1319
				end -- 1319
				i = i + 1 -- 1315
			end -- 1315
		end -- 1315
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1323
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive() -- 1324
		if storyDlgActive and input.uiPressed then -- 1324
			p:advanceStoryDialog() -- 1326
			input.uiPressed = false -- 1327
			input.fire.pressed = false -- 1328
		end -- 1328
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1330
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1331
		local portraitBand = self.stageVp.isPortrait and self.stageVp.portraitUi -- 1332
		local bandActive = portraitBand and self.narrative.letterbox < 0.55 -- 1333
		if not cutsceneHandled and not roguelikeModal then -- 1333
			local ____touchOverlayVisible_25 -- 1335
			if touchOverlayVisible then -- 1335
				____touchOverlayVisible_25 = input:getTouchPauseAvoidUi() -- 1335
			else -- 1335
				____touchOverlayVisible_25 = 0 -- 1335
			end -- 1335
			local touchPauseAvoidUi = ____touchOverlayVisible_25 -- 1335
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1336
			local ____useHudPtr_26 -- 1337
			if useHudPtr then -- 1337
				____useHudPtr_26 = input.uiInside -- 1337
			else -- 1337
				____useHudPtr_26 = input.inside -- 1337
			end -- 1337
			local hudPtrInside = ____useHudPtr_26 -- 1337
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1338
			if not storyDlgActive then -- 1338
				self.hud:draw( -- 1340
					self.uiDraw, -- 1341
					self.uiInkDraw, -- 1342
					self.uiArt, -- 1343
					self.uiGlow, -- 1344
					self.texts, -- 1345
					p, -- 1346
					self.cam, -- 1347
					self.vfx, -- 1348
					self.narrative.letterbox, -- 1349
					uiScale, -- 1350
					view.assistHintsEnabled, -- 1351
					true, -- 1352
					input.inputMode, -- 1353
					input.gamepadLayout, -- 1354
					self.stageVp.safeUi, -- 1355
					input.retryHoldProgress, -- 1356
					touchOverlayVisible, -- 1357
					hudPtr, -- 1358
					hudPtrInside, -- 1359
					touchPauseAvoidUi, -- 1360
					not portraitBand -- 1360
				) -- 1360
			end -- 1360
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1360
				local wpAlpha = math.max( -- 1370
					0, -- 1370
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1370
				) -- 1370
				self.waypoints:draw( -- 1371
					safeDt, -- 1372
					self.uiDraw, -- 1373
					self.uiInkDraw, -- 1374
					self.uiArt, -- 1375
					self.uiGlow, -- 1376
					self.texts, -- 1377
					p, -- 1378
					self.cam, -- 1379
					guideState.waypoints, -- 1380
					uiW, -- 1381
					uiH, -- 1382
					uiScale, -- 1383
					input.inputMode, -- 1384
					self.stageVp.safeUi, -- 1385
					touchOverlayVisible, -- 1386
					self.hud:hasActiveWorldPrompt(), -- 1387
					wpAlpha, -- 1388
					self.hud:getActiveWorldPromptUiPos() -- 1389
				) -- 1389
			end -- 1389
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1392
			local savedBannerT = self.narrative.bannerT -- 1393
			if suppressBanner then -- 1393
				self.narrative.bannerT = 0 -- 1395
			end -- 1395
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1397
			self.narrative:draw( -- 1398
				self.uiDraw, -- 1399
				self.uiInkDraw, -- 1400
				self.uiGlow, -- 1401
				self.uiArt, -- 1402
				self.texts, -- 1403
				p, -- 1404
				uiW, -- 1405
				uiH, -- 1406
				view.assistHintsEnabled, -- 1407
				input.inputMode, -- 1408
				input.gamepadLayout, -- 1409
				self.stageVp.safeUi, -- 1410
				self.cam, -- 1411
				uiScale, -- 1412
				self.hud:getInteractPromptHit() ~= nil, -- 1413
				use3D, -- 1414
				hasRouteTrackTop, -- 1415
				guideState, -- 1416
				bandActive -- 1417
			) -- 1417
			if suppressBanner then -- 1417
				self.narrative.bannerT = savedBannerT -- 1420
			end -- 1420
		elseif cutsceneHandled then -- 1420
			if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1420
				self.waypoints:draw( -- 1425
					safeDt, -- 1426
					self.uiDraw, -- 1427
					self.uiInkDraw, -- 1428
					self.uiArt, -- 1429
					self.uiGlow, -- 1430
					self.texts, -- 1431
					p, -- 1432
					self.cam, -- 1433
					guideState.waypoints, -- 1434
					uiW, -- 1435
					uiH, -- 1436
					uiScale, -- 1437
					input.inputMode, -- 1438
					self.stageVp.safeUi, -- 1439
					touchOverlayVisible, -- 1440
					false, -- 1441
					0.96 -- 1442
				) -- 1442
				self.narrative:drawPrologueEscapeGuide( -- 1444
					self.uiDraw, -- 1445
					self.uiInkDraw, -- 1446
					self.uiGlow, -- 1447
					self.uiArt, -- 1448
					self.texts, -- 1449
					p, -- 1450
					uiW, -- 1451
					uiH, -- 1452
					input.inputMode, -- 1453
					input.gamepadLayout, -- 1454
					self.stageVp.safeUi, -- 1455
					guideState -- 1456
				) -- 1456
			end -- 1456
			self.narrative:drawCutsceneDialogue( -- 1460
				self.uiDraw, -- 1461
				self.uiInkDraw, -- 1462
				self.uiArt, -- 1463
				self.texts, -- 1464
				p, -- 1465
				uiW, -- 1466
				uiH, -- 1467
				self.stageVp.safeUi, -- 1468
				self.uiGlow -- 1469
			) -- 1469
		end -- 1469
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1473
		do -- 1473
			i = 0 -- 1474
			while i < #self.plugins do -- 1474
				local pl = self.plugins[i + 1] -- 1475
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1475
					self.uiDraw, -- 1477
					self.uiInkDraw, -- 1477
					self.uiArt, -- 1477
					self.uiGlow, -- 1477
					ctx -- 1477
				) then -- 1477
					suppressReticle = true -- 1478
				end -- 1478
				i = i + 1 -- 1474
			end -- 1474
		end -- 1474
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1474
			self.uiDraw, -- 1482
			self.uiInkDraw, -- 1482
			self.uiArt, -- 1482
			self.uiGlow, -- 1482
			ctx -- 1482
		) then -- 1482
			suppressReticle = true -- 1483
		end -- 1483
		local ____temp_30 = not suppressReticle -- 1485
		if ____temp_30 then -- 1485
			local ____temp_29 = p.room.key == "tutorial" -- 1485
			if ____temp_29 then -- 1485
				local ____opt_27 = p.tutorialGuide -- 1485
				____temp_29 = (____opt_27 and ____opt_27.completed) == true -- 1485
			end -- 1485
			____temp_30 = not ____temp_29 -- 1485
		end -- 1485
		if ____temp_30 then -- 1485
			self.hud:drawReticleOverlay( -- 1486
				self.uiInkDraw, -- 1487
				self.uiArt, -- 1488
				self.uiGlow, -- 1489
				p, -- 1490
				self.cam, -- 1491
				self.vfx, -- 1492
				self.narrative.letterbox, -- 1493
				uiScale, -- 1494
				input:isTouchMode() -- 1495
			) -- 1495
		end -- 1495
		if p.room.key == "tutorial" then -- 1495
			action = self:drawTutorialStageUi( -- 1501
				p, -- 1501
				input, -- 1501
				uiW, -- 1501
				uiH, -- 1501
				uiScale, -- 1501
				touchOverlayVisible -- 1501
			) -- 1501
		else -- 1501
			self:updateAndDrawJitTip( -- 1504
				p, -- 1505
				input, -- 1506
				uiDt, -- 1507
				uiW, -- 1508
				uiH, -- 1509
				uiScale, -- 1510
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1511
			) -- 1511
		end -- 1511
		if view.isRehearsal then -- 1511
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1517
			drawSilkVeil( -- 1518
				self.uiDraw, -- 1518
				self.uiArt, -- 1518
				"rehearsal_tag_veil", -- 1518
				uiW * 0.5, -- 1518
				uiH - 22 - self.stageVp.safeUi.top, -- 1518
				168, -- 1518
				26, -- 1518
				PALETTE.inkWarm, -- 1518
				0.74, -- 1518
				8 -- 1518
			) -- 1518
			self.texts:put( -- 1519
				"xs", -- 1519
				badgeText, -- 1519
				uiW * 0.5, -- 1519
				uiH - 22 - self.stageVp.safeUi.top, -- 1519
				toColor(PALETTE.amberCore), -- 1519
				0.5, -- 1519
				0.5, -- 1519
				"Center", -- 1519
				1.2, -- 1519
				0.92, -- 1519
				0.08 -- 1519
			) -- 1519
		end -- 1519
	end -- 1519
	self:renderPortraitBand(p, input, view.assistHintsEnabled, action.type == "none") -- 1523
	self:drawToast(pauseFullscreen and self.stageVp.uiFullW or uiW) -- 1524
	self:finishFrame() -- 1525
	return action -- 1526
end -- 998
function WatchFrontend.prototype.getTutorialQuickBoxesUi(self, uiW, uiH, touchOverlayVisible) -- 1531
	local safe = self.stageVp.safeUi -- 1532
	local btnW = 78 -- 1533
	local btnH = 26 -- 1534
	local gap = 8 -- 1535
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1536
	local rightEdge = uiW - 32 - safe.right -- 1537
	return { -- 1538
		skip = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH), -- 1539
		reset = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1540
	} -- 1540
end -- 1531
function WatchFrontend.prototype.getTutorialQuickBoxes(self, w, h, touchOverlayVisible) -- 1545
	local uiScale = math.max( -- 1546
		0.25, -- 1546
		math.min(w / 1280, h / 720) -- 1546
	) -- 1546
	return self:getTutorialQuickBoxesUi(w / uiScale, h / uiScale, touchOverlayVisible) -- 1547
end -- 1545
function WatchFrontend.prototype.getJitTipCloseRect(self, w, h) -- 1551
	local kind = self.jitTip.activeKind -- 1552
	if kind == nil then -- 1552
		return nil -- 1554
	end -- 1554
	local uiScale = math.max( -- 1556
		0.25, -- 1556
		math.min(w / 1280, h / 720) -- 1556
	) -- 1556
	return computeJitTipCloseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, kind) -- 1557
end -- 1551
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1560
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1568
	local ____useUiPtr_31 -- 1569
	if useUiPtr then -- 1569
		____useUiPtr_31 = input.uiInside -- 1569
	else -- 1569
		____useUiPtr_31 = input.inside -- 1569
	end -- 1569
	local ptrInside = ____useUiPtr_31 -- 1569
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1570
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1571
	local ____opt_32 = p.tutorialGuide -- 1571
	if (____opt_32 and ____opt_32.completed) == true then -- 1571
		local dlgW = math.min(580, uiW - 96) -- 1575
		local dlgH = 264 -- 1576
		local dlgX = (uiW - dlgW) * 0.5 -- 1577
		local dlgY = (uiH - dlgH) * 0.5 -- 1578
		local btnW = 204 -- 1579
		local btnH = 42 -- 1580
		local btnGap = 28 -- 1581
		local btnY = dlgY + 34 -- 1582
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1583
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1584
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1585
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1586
		if input.navLeft or input.navPrevTab then -- 1586
			self.tutorialDoneSel = 0 -- 1589
		elseif input.navRight or input.navNextTab then -- 1589
			self.tutorialDoneSel = 1 -- 1591
		elseif hit0 then -- 1591
			self.tutorialDoneSel = 0 -- 1593
		elseif hit1 then -- 1593
			self.tutorialDoneSel = 1 -- 1595
		end -- 1595
		self.uiDraw:drawRect( -- 1598
			Rect(0, 0, uiW, uiH), -- 1598
			Color(7, 10, 16, 178) -- 1598
		) -- 1598
		self.uiDraw:drawRect( -- 1599
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1599
			Color(14, 18, 28, 246) -- 1599
		) -- 1599
		drawFiligreeCorners( -- 1600
			self.uiInkDraw, -- 1600
			self.uiArt, -- 1600
			"tut_done_frame", -- 1600
			dlgX, -- 1600
			dlgY, -- 1600
			dlgW, -- 1600
			dlgH, -- 1600
			PALETTE.amberCore, -- 1600
			0.88, -- 1600
			28, -- 1600
			true, -- 1600
			5 -- 1600
		) -- 1600
		self.texts:put( -- 1601
			"lg", -- 1601
			"初演成器 · 准备启程", -- 1601
			uiW * 0.5, -- 1601
			dlgY + dlgH - 42, -- 1601
			toColor(PALETTE.textBright), -- 1601
			0.5, -- 1601
			0.5, -- 1601
			"Center", -- 1601
			3, -- 1601
			0.98, -- 1601
			0.1 -- 1601
		) -- 1601
		drawHairline( -- 1602
			self.uiInkDraw, -- 1602
			self.uiArt, -- 1602
			"tut_done_div", -- 1602
			uiW * 0.5, -- 1602
			dlgY + dlgH - 70, -- 1602
			dlgW - 88, -- 1602
			PALETTE.silkDim, -- 1602
			0.58, -- 1602
			true, -- 1602
			4 -- 1602
		) -- 1602
		self.texts:put( -- 1603
			"sm", -- 1603
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1603
			uiW * 0.5, -- 1603
			dlgY + dlgH - 106, -- 1603
			toColor(PALETTE.amberCore), -- 1603
			0.5, -- 1603
			0.5, -- 1603
			"Center", -- 1603
			0.8, -- 1603
			0.96, -- 1603
			0.08 -- 1603
		) -- 1603
		self.texts:put( -- 1604
			"xs", -- 1604
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1604
			uiW * 0.5, -- 1604
			dlgY + dlgH - 134, -- 1604
			toColor(PALETTE.textMid), -- 1604
			0.5, -- 1604
			0.5, -- 1604
			"Center", -- 1604
			0.4, -- 1604
			0.9, -- 1604
			0.08 -- 1604
		) -- 1604
		local function drawBtn(box, label, selected, primary) -- 1606
			if selected and primary then -- 1606
				fillRadialGlow( -- 1608
					self.uiGlow, -- 1608
					box.x + box.width * 0.5, -- 1608
					box.y + box.height * 0.5, -- 1608
					box.width * 0.55, -- 1608
					28, -- 1608
					toColor(PALETTE.rouge, 54), -- 1608
					Color(182, 58, 56, 0), -- 1608
					12 -- 1608
				) -- 1608
			end -- 1608
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1610
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1613
			self.uiInkDraw:drawRect( -- 1614
				box, -- 1614
				fill, -- 1614
				selected and 1.3 or 0.9, -- 1614
				toColor(bd, selected and 238 or 145) -- 1614
			) -- 1614
			self.texts:put( -- 1615
				"sm", -- 1615
				label, -- 1615
				box.x + box.width * 0.5, -- 1615
				box.y + box.height * 0.5, -- 1615
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1615
				0.5, -- 1615
				0.5, -- 1615
				"Center", -- 1615
				1.4, -- 1615
				selected and 1 or 0.86, -- 1615
				0.08 -- 1615
			) -- 1615
		end -- 1606
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1617
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1618
		if input.navBack or input.uiRightPressed then -- 1618
			self:playMenuUiSound("back") -- 1621
			return {type = "toTitle"} -- 1622
		end -- 1622
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1622
			input.fire.pressed = false -- 1625
			input.uiPressed = false -- 1626
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1627
			self:playMenuUiSound(goStart and "start" or "back") -- 1628
			return {type = goStart and "start" or "toTitle"} -- 1629
		end -- 1629
		return {type = "none"} -- 1631
	end -- 1631
	local quickBoxes = self:getTutorialQuickBoxesUi(uiW, uiH, touchOverlayVisible) -- 1635
	local skipBox = quickBoxes.skip -- 1636
	local resetBox = quickBoxes.reset -- 1637
	local topY = skipBox.y + skipBox.height * 0.5 -- 1638
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1639
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1640
	self.uiDraw:drawRect( -- 1642
		resetBox, -- 1642
		Color(14, 18, 28, resetHover and 228 or 178), -- 1642
		0.9, -- 1642
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1642
	) -- 1642
	self.texts:put( -- 1643
		"xs", -- 1643
		"重练本节", -- 1643
		resetBox.x + resetBox.width * 0.5, -- 1643
		topY, -- 1643
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1643
		0.5, -- 1643
		0.5, -- 1643
		"Center", -- 1643
		0.4, -- 1643
		0.94, -- 1643
		0.08 -- 1643
	) -- 1643
	self.uiDraw:drawRect( -- 1645
		skipBox, -- 1645
		Color(24, 18, 22, skipHover and 232 or 184), -- 1645
		0.9, -- 1645
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1645
	) -- 1645
	self.texts:put( -- 1646
		"xs", -- 1646
		"跳过本节", -- 1646
		skipBox.x + skipBox.width * 0.5, -- 1646
		topY, -- 1646
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1646
		0.5, -- 1646
		0.5, -- 1646
		"Center", -- 1646
		0.4, -- 1646
		0.96, -- 1646
		0.08 -- 1646
	) -- 1646
	if input.inputMode == "gamepad" then -- 1646
		self.texts:put( -- 1648
			"xs", -- 1648
			"START 暂歇可重练 / 跳过", -- 1648
			resetBox.x - 12, -- 1648
			topY, -- 1648
			toColor(PALETTE.textDim), -- 1648
			1, -- 1648
			0.5, -- 1648
			"Right", -- 1648
			0.3, -- 1648
			0.84, -- 1648
			0.06 -- 1648
		) -- 1648
	end -- 1648
	if clicked and resetHover then -- 1648
		input.fire.pressed = false -- 1652
		input.fire.held = false -- 1653
		input.uiPressed = false -- 1654
		self:playMenuUiSound("toggle") -- 1655
		return {type = "tutorialResetStep"} -- 1656
	end -- 1656
	if clicked and skipHover then -- 1656
		input.fire.pressed = false -- 1659
		input.fire.held = false -- 1660
		input.uiPressed = false -- 1661
		self:playMenuUiSound("confirm") -- 1662
		return {type = "tutorialSkipStep"} -- 1663
	end -- 1663
	return {type = "none"} -- 1665
end -- 1560
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1669
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1669
		input.settings.reloadTipSeen = true -- 1680
		saveControlSettings(input.settings) -- 1681
		if self.jitTip.activeKind == "reload" then -- 1681
			self.jitTip:dismiss() -- 1683
		end -- 1683
	end -- 1683
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1683
		input.settings.craftTipSeen = true -- 1687
		saveControlSettings(input.settings) -- 1688
		if self.jitTip.activeKind == "craft" then -- 1688
			self.jitTip:dismiss() -- 1690
		end -- 1690
	end -- 1690
	if not input.settings.assistHints then -- 1690
		self.jitTip:dismiss() -- 1695
		return -- 1696
	end -- 1696
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1696
		return -- 1700
	end -- 1700
	if self.jitTip.activeKind == nil then -- 1700
		local ____opt_34 = p.room.campaign -- 1700
		if (____opt_34 and ____opt_34.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1700
			self.jitTip:show("reload") -- 1705
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1705
			self.jitTip:show("craft") -- 1707
		end -- 1707
	end -- 1707
	local kind = self.jitTip.activeKind -- 1711
	if kind == nil then -- 1711
		return -- 1712
	end -- 1712
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1714
	local ____useUiPtr_36 -- 1715
	if useUiPtr then -- 1715
		____useUiPtr_36 = input.uiInside -- 1715
	else -- 1715
		____useUiPtr_36 = input.inside -- 1715
	end -- 1715
	local ptrInside = ____useUiPtr_36 -- 1715
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1716
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1717
	local res = self.jitTip:updateAndDraw( -- 1719
		{ -- 1720
			dt = uiDt, -- 1721
			inside = ptrInside, -- 1722
			pointer = ptr, -- 1723
			click = clicked, -- 1724
			mode = input.inputMode, -- 1725
			layout = input.settings.gamepadLayout, -- 1726
			safe = self.stageVp.safeUi -- 1727
		}, -- 1727
		self.uiDraw, -- 1729
		self.uiInkDraw, -- 1730
		self.uiArt, -- 1731
		self.uiGlow, -- 1732
		self.texts, -- 1733
		uiW, -- 1734
		uiH, -- 1735
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1736
	) -- 1736
	if res == "dismissed" then -- 1736
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1736
			input.settings.reloadTipSeen = true -- 1741
			saveControlSettings(input.settings) -- 1742
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1742
			input.settings.craftTipSeen = true -- 1744
			saveControlSettings(input.settings) -- 1745
		end -- 1745
		if clicked then -- 1745
			input.fire.pressed = false -- 1748
			input.uiPressed = false -- 1749
		end -- 1749
	elseif res == "consumed" and clicked then -- 1749
		input.fire.pressed = false -- 1752
		input.uiPressed = false -- 1753
	end -- 1753
end -- 1669
return ____exports -- 1669