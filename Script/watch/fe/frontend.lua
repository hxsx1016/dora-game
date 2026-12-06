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
	self.boundPlay = p -- 502
	p.useEscortDeathSummary = true -- 503
	p:openTalentDraft() -- 504
	p.worldMapper = function(sx, sy) return self.cam:screenToWorld(sx, sy) end -- 505
	self.xiaoman3d:hide() -- 506
	self.cam.projection = nil -- 507
	self.cam:snap(p, w, h) -- 508
	self.adapter:reset(p) -- 509
	self.contract:resetForRoom(p) -- 510
	self.audio:stopRoomTransient() -- 511
	self.soundscape:resetForRoom(p) -- 512
	self.actors:reset(p) -- 513
	self.sceneFx:reset(p.room.key) -- 514
	self.atmosphereGrade:reset() -- 515
	self.outsideMemory3dTimer = -1 -- 516
	self.outsideMemory3dDone = false -- 517
	self.occlusion:reset() -- 518
	self.vfx:reset() -- 519
	self.hud:reset(p) -- 520
	self.waypoints:reset() -- 521
	self.jitTip:dismiss() -- 522
	self.narrative:onEnterRoom(p.room.key, preserveCarryOver) -- 523
	local initView = self.contract:peekSnapshot(p) -- 525
	if #self.plugins > 0 then -- 525
		local i = 0 -- 527
		do -- 527
			i = 0 -- 528
			while i < #self.plugins do -- 528
				local pl = self.plugins[i + 1] -- 529
				if pl.onBindPlay ~= nil then -- 529
					pl:onBindPlay(p, initView) -- 531
				end -- 531
				i = i + 1 -- 528
			end -- 528
		end -- 528
	end -- 528
	self.roguelikeUi:onBindPlay(p, initView) -- 535
end -- 498
function WatchFrontend.prototype.clearAll(self) -- 538
	self.bgDraw:clear() -- 539
	self.escortTowerDraw:clear() -- 540
	self.bgGlow:clear() -- 541
	self.groundDraw:clear() -- 542
	self.fgDraw:clear() -- 543
	self.worldOverlayDraw:clear() -- 544
	self.fgGlow:clear() -- 545
	self.uiDraw:clear() -- 546
	self.uiInkDraw:clear() -- 547
	self.uiGlow:clear() -- 548
	self.uiMask:clear() -- 549
	self.backdropArt:beginFrame() -- 550
	self.groundArt:beginFrame() -- 551
	self.dioramaBg:beginFrame() -- 552
	self.dioramaWorld:beginFrame() -- 553
	self.dioramaFg:beginFrame() -- 554
	self.worldArt:beginFrame() -- 555
	self.uiArt:beginFrame() -- 556
	self.texts:beginFrame() -- 557
end -- 538
function WatchFrontend.prototype.finishFrame(self) -- 560
	self.backdropArt:endFrame() -- 561
	self.groundArt:endFrame() -- 562
	self.dioramaBg:endFrame() -- 563
	self.dioramaWorld:endFrame() -- 564
	self.dioramaFg:endFrame() -- 565
	self.worldArt:endFrame() -- 566
	self.uiArt:endFrame() -- 567
	self.texts:endFrame() -- 568
end -- 560
function WatchFrontend.prototype.setStagePlacement(self, vp) -- 572
	self.stageVp = vp -- 573
	self.layerRoot.position = Vec2(vp.stageX, vp.stageY) -- 574
	self.stageTransformActive = true -- 575
	self:drawStageMatte(vp) -- 576
	self:applyStageUi() -- 577
end -- 572
function WatchFrontend.prototype.drawStageMatte(self, vp) -- 581
	self.stageMatte:clear() -- 582
	local sx = vp.stageX -- 583
	local sy = vp.stageY -- 584
	local sw = vp.stageW -- 585
	local sh = vp.stageH -- 586
	local rightX = sx + sw -- 587
	local topY = sy + sh -- 588
	if sx <= 0 and sy <= 0 and rightX >= vp.fullW and topY >= vp.fullH then -- 588
		return -- 590
	end -- 590
	local ink = toColor(PALETTE.inkVoid, 255) -- 592
	local line = toColor(PALETTE.silkDim, 92) -- 593
	if sx > 0 then -- 593
		self.stageMatte:drawRect( -- 595
			Rect(0, 0, sx, vp.fullH), -- 595
			ink -- 595
		) -- 595
	end -- 595
	if rightX < vp.fullW then -- 595
		self.stageMatte:drawRect( -- 598
			Rect(rightX, 0, vp.fullW - rightX, vp.fullH), -- 598
			ink -- 598
		) -- 598
	end -- 598
	if sy > 0 then -- 598
		self.stageMatte:drawRect( -- 601
			Rect(sx, 0, sw, sy), -- 601
			ink -- 601
		) -- 601
	end -- 601
	if topY < vp.fullH then -- 601
		self.stageMatte:drawRect( -- 604
			Rect(sx, topY, sw, vp.fullH - topY), -- 604
			ink -- 604
		) -- 604
	end -- 604
	if not vp.isPortrait then -- 604
		if sx > 0 or rightX < vp.fullW then -- 604
			self.stageMatte:drawSegment( -- 608
				Vec2(sx, sy), -- 608
				Vec2(sx, topY), -- 608
				1, -- 608
				line -- 608
			) -- 608
			self.stageMatte:drawSegment( -- 609
				Vec2(rightX, sy), -- 609
				Vec2(rightX, topY), -- 609
				1, -- 609
				line -- 609
			) -- 609
		end -- 609
		if sy > 0 or topY < vp.fullH then -- 609
			self.stageMatte:drawSegment( -- 612
				Vec2(sx, sy), -- 612
				Vec2(rightX, sy), -- 612
				1, -- 612
				line -- 612
			) -- 612
			self.stageMatte:drawSegment( -- 613
				Vec2(sx, topY), -- 613
				Vec2(rightX, topY), -- 613
				1, -- 613
				line -- 613
			) -- 613
		end -- 613
	end -- 613
end -- 581
function WatchFrontend.prototype.showToast(self, text, duration) -- 619
	if duration == nil then -- 619
		duration = 1.8 -- 619
	end -- 619
	self.toastText = text -- 620
	self.toastTimer = duration -- 621
end -- 619
function WatchFrontend.prototype.getToastText(self) -- 624
	return self.toastTimer > 0 and self.toastText or "" -- 625
end -- 624
function WatchFrontend.prototype.setSaveWarning(self, text) -- 629
	self.saveWarningText = text -- 630
end -- 629
function WatchFrontend.prototype.getSaveWarning(self) -- 633
	return self.saveWarningText -- 634
end -- 633
function WatchFrontend.prototype.drawSaveWarning(self, uiW) -- 637
	if self.saveWarningText == "" then -- 637
		return -- 639
	end -- 639
	local cx = uiW * 0.5 -- 641
	local cy = 128 + self.uiSafe.bottom * 0.6 -- 642
	local veilW = math.max( -- 643
		320, -- 643
		math.min( -- 643
			uiW - 48, -- 643
			visualTextWidth(self.saveWarningText, 16) + 72 -- 643
		) -- 643
	) -- 643
	drawSilkVeil( -- 644
		self.uiDraw, -- 644
		self.uiArt, -- 644
		"fe_save_warn_veil", -- 644
		cx, -- 644
		cy, -- 644
		veilW, -- 644
		34, -- 644
		PALETTE.inkWarm, -- 644
		0.88, -- 644
		8 -- 644
	) -- 644
	self.texts:put( -- 645
		"xs", -- 645
		self.saveWarningText, -- 645
		cx, -- 645
		cy, -- 645
		toColor(PALETTE.rouge), -- 645
		0.5, -- 645
		0.5, -- 645
		"Center", -- 645
		1.2, -- 645
		0.96, -- 645
		0.08 -- 645
	) -- 645
end -- 637
function WatchFrontend.prototype.drawToast(self, uiW) -- 648
	self:drawSaveWarning(uiW) -- 649
	if self.toastTimer <= 0 or self.toastText == "" then -- 649
		return -- 651
	end -- 651
	local alpha = math.min(1, self.toastTimer * 2.4) -- 653
	local cx = uiW * 0.5 -- 654
	local cy = 82 + self.uiSafe.bottom * 0.6 -- 655
	local veilW = math.max( -- 656
		340, -- 656
		math.min( -- 656
			uiW - 80, -- 656
			visualTextWidth(self.toastText, 18) + 84 -- 656
		) -- 656
	) -- 656
	drawSilkVeil( -- 657
		self.uiDraw, -- 657
		self.uiArt, -- 657
		"fe_toast_veil", -- 657
		cx, -- 657
		cy, -- 657
		veilW, -- 657
		40, -- 657
		PALETTE.inkWarm, -- 657
		0.88 * alpha, -- 657
		9 -- 657
	) -- 657
	self.texts:put( -- 658
		"sm", -- 658
		self.toastText, -- 658
		cx, -- 658
		cy, -- 658
		toColor(PALETTE.amberCore), -- 658
		0.5, -- 658
		0.5, -- 658
		"Center", -- 658
		1.4, -- 658
		0.96 * alpha, -- 658
		0.08 -- 658
	) -- 658
end -- 648
function WatchFrontend.prototype.renderPortraitBand(self, p, input, assistHintsEnabled, playing) -- 665
	local vp = self.stageVp -- 666
	local active = playing and vp.isPortrait and vp.portraitUi and not p.paused and self.narrative.letterbox < 0.55 -- 667
	if not active then -- 667
		self.bandRoot.visible = false -- 670
		return -- 671
	end -- 671
	local scale = math.max(0.25, vp.uiFullScale) -- 673
	local bandW = vp.fullW / scale -- 674
	local bandDesignH = math.max(24, (vp.infoBandY1 - vp.infoBandY0) / scale) -- 675
	local bandH = math.min(bandDesignH, PORTRAIT_BAND_DESIGN_H) -- 677
	local bandPx = bandH * scale -- 678
	local bandY0 = vp.infoBandY0 + math.max( -- 679
		0, -- 679
		math.floor((vp.infoBandY1 - vp.infoBandY0 - bandPx) * 0.5 + 0.5) -- 679
	) -- 679
	self.bandRoot.visible = true -- 680
	self.bandRoot.position = Vec2(0, bandY0) -- 681
	self.bandRoot.scaleX = scale -- 682
	self.bandRoot.scaleY = scale -- 683
	self.bandDraw:clear() -- 684
	self.bandInk:clear() -- 685
	self.bandGlow:clear() -- 686
	self.bandArt:beginFrame() -- 687
	self.bandTexts:beginFrame() -- 688
	local safe = {left = vp.safe.left / scale, right = vp.safe.right / scale, top = 0, bottom = 0} -- 689
	self.hud:draw( -- 695
		self.bandDraw, -- 696
		self.bandInk, -- 697
		self.bandArt, -- 698
		self.bandGlow, -- 699
		self.bandTexts, -- 700
		p, -- 701
		self.cam, -- 702
		self.vfx, -- 703
		self.narrative.letterbox, -- 704
		scale, -- 705
		assistHintsEnabled, -- 706
		true, -- 707
		input.inputMode, -- 708
		input.gamepadLayout, -- 709
		safe, -- 710
		input.retryHoldProgress, -- 711
		true, -- 712
		Vec2(0, 0), -- 713
		false, -- 714
		0, -- 715
		true, -- 716
		true, -- 717
		bandW, -- 718
		bandH -- 719
	) -- 719
	self.narrative:drawPortraitBandGuidance( -- 721
		self.bandDraw, -- 722
		self.bandInk, -- 723
		self.bandGlow, -- 724
		self.bandArt, -- 725
		self.bandTexts, -- 726
		p, -- 727
		bandW, -- 728
		bandH, -- 729
		assistHintsEnabled, -- 730
		input.inputMode, -- 731
		input.gamepadLayout, -- 732
		safe -- 733
	) -- 733
	self.narrative:drawPortraitBandDialogue( -- 735
		self.bandDraw, -- 736
		self.bandInk, -- 737
		self.bandGlow, -- 738
		self.bandArt, -- 739
		self.bandTexts, -- 740
		p, -- 741
		bandW, -- 742
		bandH, -- 743
		input.inputMode, -- 744
		input.gamepadLayout, -- 745
		safe -- 746
	) -- 746
	self.bandTexts:endFrame() -- 748
	self.bandArt:endFrame() -- 749
end -- 665
function WatchFrontend.prototype.getHudPauseRect(self, w, h, touchOverlayVisible) -- 753
	local uiScale = math.max( -- 754
		0.25, -- 754
		math.min(w / 1280, h / 720) -- 754
	) -- 754
	return self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 755
end -- 753
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 759
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 759
		return false -- 762
	end -- 762
	local useUiPtr = input.uiInside or input.uiPressed -- 764
	local ____useUiPtr_4 -- 765
	if useUiPtr then -- 765
		____useUiPtr_4 = input.uiInside -- 765
	else -- 765
		____useUiPtr_4 = input.inside -- 765
	end -- 765
	local inside = ____useUiPtr_4 -- 765
	local ____useUiPtr_5 -- 766
	if useUiPtr then -- 766
		____useUiPtr_5 = input.uiPressed -- 766
	else -- 766
		____useUiPtr_5 = input.fire.pressed -- 766
	end -- 766
	local pressed = ____useUiPtr_5 -- 766
	if not inside or not pressed then -- 766
		return false -- 768
	end -- 768
	local uiScale = math.max( -- 770
		0.25, -- 770
		math.min(w / 1280, h / 720) -- 770
	) -- 770
	local rawX = useUiPtr and input.uiX or input.mx -- 771
	local rawY = useUiPtr and input.uiY or input.my -- 772
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 773
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 774
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 775
	return rect.width > 0 and rect:containsPoint(pointer) -- 776
end -- 759
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 780
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 780
		return "none" -- 783
	end -- 783
	local hit = self.hud:getInteractPromptHit() -- 785
	if hit == nil then -- 785
		return "none" -- 787
	end -- 787
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 789
	local ____useUiPtr_6 -- 790
	if useUiPtr then -- 790
		____useUiPtr_6 = input.uiInside -- 790
	else -- 790
		____useUiPtr_6 = input.inside -- 790
	end -- 790
	local inside = ____useUiPtr_6 -- 790
	local ____useUiPtr_7 -- 791
	if useUiPtr then -- 791
		____useUiPtr_7 = input.uiPressed -- 791
	else -- 791
		____useUiPtr_7 = input.fire.pressed -- 791
	end -- 791
	local pressed = ____useUiPtr_7 -- 791
	local ____useUiPtr_8 -- 792
	if useUiPtr then -- 792
		____useUiPtr_8 = input.uiHeld -- 792
	else -- 792
		____useUiPtr_8 = input.fire.held -- 792
	end -- 792
	local held = ____useUiPtr_8 -- 792
	if not inside then -- 792
		return "none" -- 794
	end -- 794
	if hit.mode == "tap" and not pressed then -- 794
		return "none" -- 797
	end -- 797
	if hit.mode == "hold" and not held and not pressed then -- 797
		return "none" -- 800
	end -- 800
	local uiScale = math.max( -- 802
		0.25, -- 802
		math.min(w / 1280, h / 720) -- 802
	) -- 802
	local rawX = useUiPtr and input.uiX or input.mx -- 803
	local rawY = useUiPtr and input.uiY or input.my -- 804
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 805
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 806
end -- 780
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 809
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 810
end -- 809
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 814
	local offers = p:getStoryTalentOffers() -- 815
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 815
		return {} -- 817
	end -- 817
	local uiScale = math.max( -- 819
		0.25, -- 819
		math.min(w / 1280, h / 720) -- 819
	) -- 819
	return self.hud:talentCardRects( -- 820
		w / uiScale, -- 820
		h / uiScale, -- 820
		#offers, -- 820
		touchMode, -- 820
		self.stageVp.safeUi.top -- 820
	) -- 820
end -- 814
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 824
	if not p.escortFailed then -- 824
		return nil -- 826
	end -- 826
	local uiScale = math.max( -- 828
		0.25, -- 828
		math.min(w / 1280, h / 720) -- 828
	) -- 828
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 829
end -- 824
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 833
	if not p.escortFailed then -- 833
		return "" -- 835
	end -- 835
	if input.inputMode == "gamepad" and not input.uiPressed then -- 835
		return "" -- 838
	end -- 838
	local useUiPtr = input.uiInside or input.uiPressed -- 840
	local ____useUiPtr_9 -- 841
	if useUiPtr then -- 841
		____useUiPtr_9 = input.uiInside -- 841
	else -- 841
		____useUiPtr_9 = input.inside -- 841
	end -- 841
	local inside = ____useUiPtr_9 -- 841
	if not inside then -- 841
		return "" -- 843
	end -- 843
	local uiScale = math.max( -- 845
		0.25, -- 845
		math.min(w / 1280, h / 720) -- 845
	) -- 845
	local rawX = useUiPtr and input.uiX or input.mx -- 846
	local rawY = useUiPtr and input.uiY or input.my -- 847
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 848
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 849
	if btns.retry:containsPoint(pointer) then -- 849
		self.roguelikeUi.deathSelected = 0 -- 851
		return "retry" -- 852
	end -- 852
	if btns.title:containsPoint(pointer) then -- 852
		self.roguelikeUi.deathSelected = 1 -- 855
		return "title" -- 856
	end -- 856
	return "" -- 858
end -- 833
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 861
	if kind == "hover" then -- 861
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 863
	elseif kind == "confirm" then -- 863
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.ogg", 0.72, 0.05) -- 865
	elseif kind == "back" then -- 865
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 867
	elseif kind == "start" then -- 867
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.ogg", 0.82, 0.08) -- 869
	elseif kind == "pauseOpen" then -- 869
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 871
	elseif kind == "pauseClose" then -- 871
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.ogg", 0.66, 0.08) -- 873
	elseif kind == "toggle" then -- 873
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.ogg", 0.64, 0.04) -- 875
	end -- 875
end -- 861
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 880
	self:syncRuntimeHooks() -- 881
	local safeDt = math.min( -- 882
		0.05, -- 882
		math.max(0, dt) -- 882
	) -- 882
	self.time = self.time + safeDt -- 883
	if self.toastTimer > 0 then -- 883
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 885
	end -- 885
	if self.screen == "title" and self.boundPlay ~= nil then -- 885
		self.audio:stopRoomTransient() -- 888
		self.boundPlay = nil -- 889
	end -- 889
	self.audio:update(safeDt) -- 891
	self.audio:noteFrameHealth(false) -- 892
	self.xiaoman3d:hide() -- 893
	self.atmosphereGrade:clearPostEffect() -- 894
	self.cam.projection = nil -- 895
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 896
	self:setVisible(true) -- 897
	self:clearAll() -- 898
	self.bandRoot.visible = false -- 899
	local fullscreenMenu = self:shouldUseFullscreenUi() -- 900
	local uiScale = 0 -- 901
	local menuW = w -- 902
	local menuH = h -- 903
	local menuSafe = self.stageVp.safeUi -- 904
	if fullscreenMenu then -- 904
		self:useFullscreenTransform(true) -- 906
		uiScale = math.max(0.25, self.stageVp.uiFullScale) -- 907
		menuW = self.stageVp.fullW -- 908
		menuH = self.stageVp.fullH -- 909
		menuSafe = self:fullscreenSafeInsets() -- 910
	else -- 910
		self:useStageTransform() -- 912
		uiScale = self:resizeInterface(w, h) -- 913
	end -- 913
	local act = self.menus:updateAndDrawScreen( -- 915
		dt, -- 916
		self.screen, -- 917
		input, -- 918
		self.stage, -- 919
		self.bgDraw, -- 920
		self.bgGlow, -- 921
		self.backdropArt, -- 922
		self.uiArt, -- 923
		self.uiDraw, -- 924
		self.uiInkDraw, -- 925
		self.uiGlow, -- 926
		self.texts, -- 927
		menuW, -- 928
		menuH, -- 929
		uiScale, -- 930
		menuSafe -- 931
	) -- 931
	if self.screen == "title" then -- 931
		self.sceneFx:drawTitleAtmosphere( -- 934
			self.bgGlow, -- 935
			self.fgGlow, -- 936
			self.backdropArt, -- 937
			self.worldArt, -- 938
			fullscreenMenu and self.stageVp.fullW or w, -- 939
			fullscreenMenu and self.stageVp.fullH or h, -- 940
			self.time -- 941
		) -- 941
	end -- 941
	self:drawToast(menuW / uiScale) -- 944
	self:finishFrame() -- 945
	return act -- 946
end -- 880
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 950
	local offers = p:getStoryTalentOffers() -- 951
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 951
		return false -- 953
	end -- 953
	if input.inputMode == "gamepad" and not input.uiPressed then -- 953
		return false -- 956
	end -- 956
	local useUiPtr = input.uiInside or input.uiPressed -- 958
	local ____useUiPtr_10 -- 959
	if useUiPtr then -- 959
		____useUiPtr_10 = input.uiInside -- 959
	else -- 959
		____useUiPtr_10 = input.inside -- 959
	end -- 959
	local inside = ____useUiPtr_10 -- 959
	if not inside then -- 959
		return false -- 961
	end -- 961
	local uiScale = math.max( -- 963
		0.25, -- 963
		math.min(w / 1280, h / 720) -- 963
	) -- 963
	local uiW = w / uiScale -- 964
	local uiH = h / uiScale -- 965
	local rawX = useUiPtr and input.uiX or input.mx -- 966
	local rawY = useUiPtr and input.uiY or input.my -- 967
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 968
	local boxes = self.hud:talentCardRects( -- 969
		uiW, -- 969
		uiH, -- 969
		#offers, -- 969
		input:isTouchMode(), -- 969
		self.stageVp.safeUi.top -- 969
	) -- 969
	local i = 0 -- 970
	do -- 970
		i = 0 -- 971
		while i < #boxes do -- 971
			if boxes[i + 1]:containsPoint(pointer) then -- 971
				return p:chooseTalent(i) -- 973
			end -- 973
			i = i + 1 -- 971
		end -- 971
	end -- 971
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 977
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 978
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 979
end -- 950
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 984
	self:syncRuntimeHooks() -- 985
	self:setVisible(true) -- 986
	if self.boundPlay ~= p then -- 986
		self:bindPlay(p, w, h) -- 988
	end -- 988
	local pauseFullscreen = p.paused and self:shouldUseFullscreenUi(true) -- 991
	if not pauseFullscreen then -- 991
		self:useStageTransform() -- 993
	end -- 993
	local safeDt = math.min( -- 995
		0.05, -- 995
		math.max(0.001, dt) -- 995
	) -- 995
	if self.toastTimer > 0 then -- 995
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 997
	end -- 997
	self.audio:setPaused(p.paused) -- 999
	self.audio:setCameraRef( -- 1000
		self.cam.x, -- 1000
		w / math.max(0.25, self.cam.ppu) -- 1000
	) -- 1000
	self.audio:update(safeDt) -- 1001
	self.audio:noteFrameHealth(p.paused) -- 1002
	local ev -- 1004
	local worldDt = 0 -- 1005
	local uiDt = 0 -- 1006
	if not p.paused then -- 1006
		ev = self.adapter:sample(p) -- 1010
		local ____ev_shotFired_11 -- 1011
		if ev.shotFired then -- 1011
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 1011
		else -- 1011
			____ev_shotFired_11 = nil -- 1011
		end -- 1011
		local shotMuzzle = ____ev_shotFired_11 -- 1011
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 1012
		self.audio:ingestEvents(ev, p) -- 1013
		if ev.playerHit then -- 1013
			input:vibrate(0.036) -- 1015
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 1015
			input:vibrate(0.024) -- 1017
		elseif ev.coverDeflect then -- 1017
			input:vibrate(0.018) -- 1019
		elseif ev.knockPulse then -- 1019
			input:vibrate(0.014) -- 1021
		end -- 1021
	else -- 1021
		ev = self.adapter:emptyFrame(p) -- 1025
		self.narrative.wipeT = 0 -- 1026
	end -- 1026
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 1029
	if not p.paused then -- 1029
		local clampedScale = math.max( -- 1031
			0, -- 1031
			math.min(2, view.timeScale) -- 1031
		) -- 1031
		uiDt = safeDt -- 1032
		worldDt = safeDt * clampedScale -- 1033
	end -- 1033
	local uiScale = self:resizeInterface(w, h) -- 1036
	local uiW = w / uiScale -- 1037
	local uiH = h / uiScale -- 1038
	local ctx = { -- 1040
		p = p, -- 1041
		view = view, -- 1042
		events = ev, -- 1043
		input = input, -- 1044
		cam = self.cam, -- 1045
		audio = self.audio, -- 1046
		assets = self.worldArt, -- 1047
		backdropArt = self.backdropArt, -- 1048
		worldArt = self.worldArt, -- 1049
		uiArt = self.uiArt, -- 1050
		uiMask = self.uiMask, -- 1051
		dioramaBg = self.dioramaBg, -- 1052
		dioramaWorld = self.dioramaWorld, -- 1053
		dioramaFg = self.dioramaFg, -- 1054
		texts = self.texts, -- 1055
		worldDt = worldDt, -- 1056
		uiDt = uiDt, -- 1057
		w = w, -- 1058
		h = h, -- 1059
		uiW = uiW, -- 1060
		uiH = uiH, -- 1061
		uiScale = uiScale, -- 1062
		safeUi = self.stageVp.safeUi, -- 1063
		paused = p.paused -- 1064
	} -- 1064
	local i = 0 -- 1068
	do -- 1068
		i = 0 -- 1069
		while i < #self.plugins do -- 1069
			local pl = self.plugins[i + 1] -- 1070
			if pl.update ~= nil then -- 1070
				pl:update(ctx) -- 1072
			end -- 1072
			i = i + 1 -- 1069
		end -- 1069
	end -- 1069
	self.roguelikeUi:update(ctx) -- 1075
	local reloadScale = view.reloadSession.active and math.max( -- 1078
		0.25, -- 1078
		math.min(1, view.timeScale) -- 1078
	) or 1 -- 1078
	local focusScale = math.max( -- 1079
		0.25, -- 1079
		math.min( -- 1079
			1, -- 1079
			self.roguelikeUi:getFocusScale() -- 1079
		) -- 1079
	) -- 1079
	self.audio:setWorldPlaySpeed(math.min(reloadScale, focusScale)) -- 1080
	if not p.paused then -- 1080
		self.time = self.time + worldDt -- 1083
		self.cam:update(worldDt, p, w, h) -- 1084
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 1085
		self.audio:setCameraRef( -- 1086
			self.cam.x, -- 1086
			w / math.max(0.25, self.cam.ppu) -- 1086
		) -- 1086
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 1087
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 1088
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 1089
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 1090
		if view.visualMode == "pixel" then -- 1090
			self.sceneFx:update(worldDt, p, self.cam) -- 1092
		end -- 1092
		self.vfx:update( -- 1094
			worldDt, -- 1094
			themeOf(p.room.key).ambient -- 1094
		) -- 1094
		self.hud:update(safeDt, p) -- 1095
		self.narrative:update( -- 1096
			safeDt, -- 1096
			p, -- 1096
			ev, -- 1096
			input.frameInteractPressed, -- 1096
			self.audio -- 1096
		) -- 1096
	else -- 1096
		self.cam:update(0, p, w, h) -- 1098
	end -- 1098
	self:clearAll() -- 1101
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 1103
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 1104
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 1105
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 1106
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 1107
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 1109
	if p.room.key == "outside" then -- 1109
		local beatTriggered = __TS__ArraySome( -- 1111
			ev.storyBeats, -- 1111
			function(____, b) return b.beat == "red_cart_memory" end -- 1111
		) -- 1111
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 1111
			self.outsideMemory3dDone = true -- 1113
			self.outsideMemory3dTimer = 0 -- 1114
		end -- 1114
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 1114
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 1117
			if self.outsideMemory3dTimer >= 1.85 then -- 1117
				self.outsideMemory3dTimer = -1 -- 1119
			end -- 1119
		end -- 1119
	else -- 1119
		self.outsideMemory3dTimer = -1 -- 1123
		self.outsideMemory3dDone = false -- 1124
	end -- 1124
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 1126
		0, -- 1127
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 1127
	) or rawClothMem -- 1127
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 1130
	local ____temp_12 -- 1138
	if towerLive ~= nil then -- 1138
		____temp_12 = towerLive.active -- 1138
	else -- 1138
		____temp_12 = false -- 1138
	end -- 1138
	local ____temp_20 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 1137
	local ____temp_13 -- 1144
	if gateDbg ~= nil then -- 1144
		____temp_13 = gateDbg.active -- 1144
	else -- 1144
		____temp_13 = false -- 1144
	end -- 1144
	local ____temp_15 = gateDbg ~= nil and gateDbg.morph or 0 -- 1145
	local ____temp_16 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 1146
	local ____temp_17 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 1147
	local ____temp_18 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 1148
	local ____temp_19 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 1149
	local ____temp_14 -- 1150
	if gateDbg ~= nil then -- 1150
		____temp_14 = gateDbg.behindGateSilent -- 1150
	else -- 1150
		____temp_14 = false -- 1150
	end -- 1150
	local camCue = {tower = ____temp_20, gate = { -- 1136
		active = ____temp_13, -- 1144
		morph = ____temp_15, -- 1145
		effectiveMorph = ____temp_16, -- 1146
		countTick = ____temp_17, -- 1147
		reunionPixelReturn = ____temp_18, -- 1148
		behindGateImpulse = ____temp_19, -- 1149
		behindGateSilent = ____temp_14 -- 1150
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 1150
	if use3D then -- 1150
		self.xiaoman3d:render( -- 1158
			p, -- 1158
			self.cam, -- 1158
			self.actors, -- 1158
			worldDt, -- 1158
			w, -- 1158
			h, -- 1158
			self.stageVp, -- 1158
			self.worldOverlayDraw, -- 1158
			camCue -- 1158
		) -- 1158
	else -- 1158
		self.xiaoman3d:hide() -- 1160
		self.cam.projection = nil -- 1161
		local backdropHandled = false -- 1164
		if view.visualMode == "pixel" and self.worldFacade:supports(p.room.key) then -- 1164
			backdropHandled = self.worldFacade:drawBackdrop( -- 1166
				self.bgDraw, -- 1166
				self.bgGlow, -- 1166
				self.backdropArt, -- 1166
				p, -- 1166
				self.cam, -- 1166
				self.time -- 1166
			) -- 1166
		end -- 1166
		if not backdropHandled then -- 1166
			do -- 1166
				i = 0 -- 1169
				while i < #self.plugins do -- 1169
					local pl = self.plugins[i + 1] -- 1170
					if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 1170
						backdropHandled = true -- 1172
					end -- 1172
					i = i + 1 -- 1169
				end -- 1169
			end -- 1169
		end -- 1169
		if not backdropHandled then -- 1169
			self.stage:drawBackdrop( -- 1177
				self.bgDraw, -- 1177
				self.bgGlow, -- 1177
				self.backdropArt, -- 1177
				p, -- 1177
				self.cam, -- 1177
				self.time -- 1177
			) -- 1177
		end -- 1177
		if view.visualMode == "pixel" then -- 1177
			self.escortWorld:drawBackdropOverlay( -- 1180
				self.bgDraw, -- 1180
				self.bgGlow, -- 1180
				self.backdropArt, -- 1180
				p, -- 1180
				self.cam, -- 1180
				self.time, -- 1180
				self.escortTowerDraw -- 1180
			) -- 1180
			self.sceneFx:drawBackdropFx( -- 1181
				self.bgDraw, -- 1181
				self.bgGlow, -- 1181
				self.backdropArt, -- 1181
				p, -- 1181
				self.cam -- 1181
			) -- 1181
		end -- 1181
		local worldHandled = false -- 1185
		do -- 1185
			i = 0 -- 1186
			while i < #self.plugins do -- 1186
				local pl = self.plugins[i + 1] -- 1187
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1187
					worldHandled = true -- 1189
				end -- 1189
				i = i + 1 -- 1186
			end -- 1186
		end -- 1186
		if not worldHandled then -- 1186
			self.stage:drawPlayableWorld( -- 1193
				self.groundDraw, -- 1194
				self.fgGlow, -- 1195
				self.worldArt, -- 1196
				p, -- 1197
				self.cam, -- 1198
				self.time, -- 1199
				self.occlusion, -- 1200
				worldDt, -- 1201
				self.groundArt, -- 1202
				self.fgDraw, -- 1203
				self.worldOverlayDraw -- 1204
			) -- 1204
		end -- 1204
		local propsHandled = false -- 1209
		do -- 1209
			i = 0 -- 1210
			while i < #self.plugins do -- 1210
				local pl = self.plugins[i + 1] -- 1211
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1211
					propsHandled = true -- 1213
				end -- 1213
				i = i + 1 -- 1210
			end -- 1210
		end -- 1210
		if not propsHandled then -- 1210
			self.props:drawAll( -- 1217
				self.fgDraw, -- 1217
				self.fgGlow, -- 1217
				self.worldArt, -- 1217
				p, -- 1217
				self.cam, -- 1217
				self.time, -- 1217
				self.occlusion, -- 1217
				worldDt, -- 1217
				self.groundArt -- 1217
			) -- 1217
		end -- 1217
		if view.visualMode == "pixel" then -- 1217
			self.escortWorld:drawWorldSetpieces( -- 1220
				self.fgDraw, -- 1220
				self.fgGlow, -- 1220
				self.worldArt, -- 1220
				p, -- 1220
				view, -- 1220
				self.cam, -- 1220
				self.time -- 1220
			) -- 1220
			self.sceneFx:drawWorldFx( -- 1221
				self.fgDraw, -- 1221
				self.fgGlow, -- 1221
				self.worldArt, -- 1221
				p, -- 1221
				self.cam -- 1221
			) -- 1221
		end -- 1221
		if view.visualMode ~= "museum" then -- 1221
			local pose -- 1226
			for ____, pl in ipairs(self.plugins) do -- 1227
				if pl.drawPartyPose ~= nil then -- 1227
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1229
					if pose ~= nil then -- 1229
						break -- 1230
					end -- 1230
				end -- 1230
			end -- 1230
			self.actors:drawAll( -- 1233
				self.worldOverlayDraw, -- 1233
				self.fgGlow, -- 1233
				self.worldArt, -- 1233
				p, -- 1233
				self.cam, -- 1233
				pose -- 1233
			) -- 1233
		end -- 1233
		do -- 1233
			i = 0 -- 1235
			while i < #self.plugins do -- 1235
				local pl = self.plugins[i + 1] -- 1236
				if pl.drawActorsOverlay ~= nil then -- 1236
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1238
				end -- 1238
				i = i + 1 -- 1235
			end -- 1235
		end -- 1235
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 1241
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 1244
		if view.visualMode == "pixel" then -- 1244
			self.worldFacade:drawInteriorCutaways( -- 1248
				self.worldOverlayDraw, -- 1248
				self.worldArt, -- 1248
				p, -- 1248
				self.cam, -- 1248
				worldDt -- 1248
			) -- 1248
			self.stage:drawForegroundFraming( -- 1249
				self.worldOverlayDraw, -- 1249
				w, -- 1249
				h, -- 1249
				p, -- 1249
				self.cam -- 1249
			) -- 1249
			self.escortWorld:drawForegroundFraming( -- 1250
				self.worldOverlayDraw, -- 1250
				self.fgGlow, -- 1250
				self.worldArt, -- 1250
				p, -- 1250
				self.cam, -- 1250
				self.time -- 1250
			) -- 1250
			self.sceneFx:drawForegroundWeather( -- 1251
				self.fgGlow, -- 1251
				p, -- 1251
				self.cam, -- 1251
				w, -- 1251
				h -- 1251
			) -- 1251
		end -- 1251
	end -- 1251
	self.atmosphereGrade:update( -- 1254
		worldDt, -- 1254
		p, -- 1254
		view, -- 1254
		use3D, -- 1254
		camCue -- 1254
	) -- 1254
	self.atmosphereGrade:drawOverlay( -- 1255
		self.worldOverlayDraw, -- 1255
		self.fgGlow, -- 1255
		p, -- 1255
		view, -- 1255
		w, -- 1255
		h, -- 1255
		use3D, -- 1255
		camCue -- 1255
	) -- 1255
	self.vfx:drawScreenVfx( -- 1256
		self.fgGlow, -- 1256
		w, -- 1256
		h, -- 1256
		p.room.key, -- 1256
		not use3D and view.visualMode ~= "pixel" -- 1256
	) -- 1256
	local action = {type = "none"} -- 1259
	if p.paused then -- 1259
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 1261
		if pauseFullscreen then -- 1261
			self:useFullscreenTransform(false) -- 1266
		end -- 1266
		local pauseScale = pauseFullscreen and math.max(0.25, self.stageVp.uiFullScale) or uiScale -- 1268
		local pauseW = pauseFullscreen and self.stageVp.uiFullW or uiW -- 1269
		local pauseH = pauseFullscreen and self.stageVp.uiFullH or uiH -- 1270
		local pauseSafe = pauseFullscreen and self:fullscreenSafeInsets() or self.stageVp.safeUi -- 1271
		action = self.menus:updateAndDrawPause( -- 1272
			safeDt, -- 1273
			input, -- 1274
			self.uiDraw, -- 1275
			self.uiInkDraw, -- 1276
			self.uiArt, -- 1277
			self.uiGlow, -- 1278
			self.texts, -- 1279
			pauseW, -- 1280
			pauseH, -- 1281
			pauseScale, -- 1282
			view.assistHintsEnabled, -- 1283
			function() -- 1284
				local next = self.contract:toggleAssistHints() -- 1285
				input.settings.assistHints = next -- 1286
				saveControlSettings(input.settings) -- 1287
			end, -- 1284
			pauseSafe, -- 1289
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1290
			view.roguelike.active, -- 1291
			function() -- 1292
				self.roguelikeUi:openLedger() -- 1293
			end, -- 1292
			canSaveCurrent, -- 1295
			p.room.key == "tutorial" -- 1296
		) -- 1296
	else -- 1296
		local cutsceneHandled = false -- 1300
		do -- 1300
			i = 0 -- 1301
			while i < #self.plugins do -- 1301
				local pl = self.plugins[i + 1] -- 1302
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1302
					self.uiDraw, -- 1304
					self.uiInkDraw, -- 1304
					self.uiArt, -- 1304
					self.uiGlow, -- 1304
					ctx -- 1304
				) then -- 1304
					cutsceneHandled = true -- 1305
				end -- 1305
				i = i + 1 -- 1301
			end -- 1301
		end -- 1301
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1309
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive() -- 1310
		if storyDlgActive and input.uiPressed then -- 1310
			p:advanceStoryDialog() -- 1312
			input.uiPressed = false -- 1313
			input.fire.pressed = false -- 1314
		end -- 1314
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1316
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1317
		local portraitBand = self.stageVp.isPortrait and self.stageVp.portraitUi -- 1318
		local bandActive = portraitBand and self.narrative.letterbox < 0.55 -- 1319
		if not cutsceneHandled and not roguelikeModal then -- 1319
			local ____touchOverlayVisible_21 -- 1321
			if touchOverlayVisible then -- 1321
				____touchOverlayVisible_21 = input:getTouchPauseAvoidUi() -- 1321
			else -- 1321
				____touchOverlayVisible_21 = 0 -- 1321
			end -- 1321
			local touchPauseAvoidUi = ____touchOverlayVisible_21 -- 1321
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1322
			local ____useHudPtr_22 -- 1323
			if useHudPtr then -- 1323
				____useHudPtr_22 = input.uiInside -- 1323
			else -- 1323
				____useHudPtr_22 = input.inside -- 1323
			end -- 1323
			local hudPtrInside = ____useHudPtr_22 -- 1323
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1324
			if not storyDlgActive then -- 1324
				self.hud:draw( -- 1326
					self.uiDraw, -- 1327
					self.uiInkDraw, -- 1328
					self.uiArt, -- 1329
					self.uiGlow, -- 1330
					self.texts, -- 1331
					p, -- 1332
					self.cam, -- 1333
					self.vfx, -- 1334
					self.narrative.letterbox, -- 1335
					uiScale, -- 1336
					view.assistHintsEnabled, -- 1337
					true, -- 1338
					input.inputMode, -- 1339
					input.gamepadLayout, -- 1340
					self.stageVp.safeUi, -- 1341
					input.retryHoldProgress, -- 1342
					touchOverlayVisible, -- 1343
					hudPtr, -- 1344
					hudPtrInside, -- 1345
					touchPauseAvoidUi, -- 1346
					not portraitBand -- 1346
				) -- 1346
			end -- 1346
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1346
				local wpAlpha = math.max( -- 1356
					0, -- 1356
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1356
				) -- 1356
				self.waypoints:draw( -- 1357
					safeDt, -- 1358
					self.uiDraw, -- 1359
					self.uiInkDraw, -- 1360
					self.uiArt, -- 1361
					self.uiGlow, -- 1362
					self.texts, -- 1363
					p, -- 1364
					self.cam, -- 1365
					guideState.waypoints, -- 1366
					uiW, -- 1367
					uiH, -- 1368
					uiScale, -- 1369
					input.inputMode, -- 1370
					self.stageVp.safeUi, -- 1371
					touchOverlayVisible, -- 1372
					self.hud:hasActiveWorldPrompt(), -- 1373
					wpAlpha, -- 1374
					self.hud:getActiveWorldPromptUiPos() -- 1375
				) -- 1375
			end -- 1375
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1378
			local savedBannerT = self.narrative.bannerT -- 1379
			if suppressBanner then -- 1379
				self.narrative.bannerT = 0 -- 1381
			end -- 1381
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1383
			self.narrative:draw( -- 1384
				self.uiDraw, -- 1385
				self.uiInkDraw, -- 1386
				self.uiGlow, -- 1387
				self.uiArt, -- 1388
				self.texts, -- 1389
				p, -- 1390
				uiW, -- 1391
				uiH, -- 1392
				view.assistHintsEnabled, -- 1393
				input.inputMode, -- 1394
				input.gamepadLayout, -- 1395
				self.stageVp.safeUi, -- 1396
				self.cam, -- 1397
				uiScale, -- 1398
				self.hud:getInteractPromptHit() ~= nil, -- 1399
				use3D, -- 1400
				hasRouteTrackTop, -- 1401
				guideState, -- 1402
				bandActive -- 1403
			) -- 1403
			if suppressBanner then -- 1403
				self.narrative.bannerT = savedBannerT -- 1406
			end -- 1406
		elseif cutsceneHandled then -- 1406
			if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1406
				self.waypoints:draw( -- 1411
					safeDt, -- 1412
					self.uiDraw, -- 1413
					self.uiInkDraw, -- 1414
					self.uiArt, -- 1415
					self.uiGlow, -- 1416
					self.texts, -- 1417
					p, -- 1418
					self.cam, -- 1419
					guideState.waypoints, -- 1420
					uiW, -- 1421
					uiH, -- 1422
					uiScale, -- 1423
					input.inputMode, -- 1424
					self.stageVp.safeUi, -- 1425
					touchOverlayVisible, -- 1426
					false, -- 1427
					0.96 -- 1428
				) -- 1428
				self.narrative:drawPrologueEscapeGuide( -- 1430
					self.uiDraw, -- 1431
					self.uiInkDraw, -- 1432
					self.uiGlow, -- 1433
					self.uiArt, -- 1434
					self.texts, -- 1435
					p, -- 1436
					uiW, -- 1437
					uiH, -- 1438
					input.inputMode, -- 1439
					input.gamepadLayout, -- 1440
					self.stageVp.safeUi, -- 1441
					guideState -- 1442
				) -- 1442
			end -- 1442
			self.narrative:drawCutsceneDialogue( -- 1446
				self.uiDraw, -- 1447
				self.uiInkDraw, -- 1448
				self.uiArt, -- 1449
				self.texts, -- 1450
				p, -- 1451
				uiW, -- 1452
				uiH, -- 1453
				self.stageVp.safeUi, -- 1454
				self.uiGlow -- 1455
			) -- 1455
		end -- 1455
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1459
		do -- 1459
			i = 0 -- 1460
			while i < #self.plugins do -- 1460
				local pl = self.plugins[i + 1] -- 1461
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1461
					self.uiDraw, -- 1463
					self.uiInkDraw, -- 1463
					self.uiArt, -- 1463
					self.uiGlow, -- 1463
					ctx -- 1463
				) then -- 1463
					suppressReticle = true -- 1464
				end -- 1464
				i = i + 1 -- 1460
			end -- 1460
		end -- 1460
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1460
			self.uiDraw, -- 1468
			self.uiInkDraw, -- 1468
			self.uiArt, -- 1468
			self.uiGlow, -- 1468
			ctx -- 1468
		) then -- 1468
			suppressReticle = true -- 1469
		end -- 1469
		local ____temp_26 = not suppressReticle -- 1471
		if ____temp_26 then -- 1471
			local ____temp_25 = p.room.key == "tutorial" -- 1471
			if ____temp_25 then -- 1471
				local ____opt_23 = p.tutorialGuide -- 1471
				____temp_25 = (____opt_23 and ____opt_23.completed) == true -- 1471
			end -- 1471
			____temp_26 = not ____temp_25 -- 1471
		end -- 1471
		if ____temp_26 then -- 1471
			self.hud:drawReticleOverlay( -- 1472
				self.uiInkDraw, -- 1473
				self.uiArt, -- 1474
				self.uiGlow, -- 1475
				p, -- 1476
				self.cam, -- 1477
				self.vfx, -- 1478
				self.narrative.letterbox, -- 1479
				uiScale, -- 1480
				input:isTouchMode() -- 1481
			) -- 1481
		end -- 1481
		if p.room.key == "tutorial" then -- 1481
			action = self:drawTutorialStageUi( -- 1487
				p, -- 1487
				input, -- 1487
				uiW, -- 1487
				uiH, -- 1487
				uiScale, -- 1487
				touchOverlayVisible -- 1487
			) -- 1487
		else -- 1487
			self:updateAndDrawJitTip( -- 1490
				p, -- 1491
				input, -- 1492
				uiDt, -- 1493
				uiW, -- 1494
				uiH, -- 1495
				uiScale, -- 1496
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1497
			) -- 1497
		end -- 1497
		if view.isRehearsal then -- 1497
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1503
			drawSilkVeil( -- 1504
				self.uiDraw, -- 1504
				self.uiArt, -- 1504
				"rehearsal_tag_veil", -- 1504
				uiW * 0.5, -- 1504
				uiH - 22 - self.stageVp.safeUi.top, -- 1504
				168, -- 1504
				26, -- 1504
				PALETTE.inkWarm, -- 1504
				0.74, -- 1504
				8 -- 1504
			) -- 1504
			self.texts:put( -- 1505
				"xs", -- 1505
				badgeText, -- 1505
				uiW * 0.5, -- 1505
				uiH - 22 - self.stageVp.safeUi.top, -- 1505
				toColor(PALETTE.amberCore), -- 1505
				0.5, -- 1505
				0.5, -- 1505
				"Center", -- 1505
				1.2, -- 1505
				0.92, -- 1505
				0.08 -- 1505
			) -- 1505
		end -- 1505
	end -- 1505
	self:renderPortraitBand(p, input, view.assistHintsEnabled, action.type == "none") -- 1509
	self:drawToast(pauseFullscreen and self.stageVp.uiFullW or uiW) -- 1510
	self:finishFrame() -- 1511
	return action -- 1512
end -- 984
function WatchFrontend.prototype.getTutorialQuickBoxesUi(self, uiW, uiH, touchOverlayVisible) -- 1517
	local safe = self.stageVp.safeUi -- 1518
	local btnW = 78 -- 1519
	local btnH = 26 -- 1520
	local gap = 8 -- 1521
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1522
	local rightEdge = uiW - 32 - safe.right -- 1523
	return { -- 1524
		skip = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH), -- 1525
		reset = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1526
	} -- 1526
end -- 1517
function WatchFrontend.prototype.getTutorialQuickBoxes(self, w, h, touchOverlayVisible) -- 1531
	local uiScale = math.max( -- 1532
		0.25, -- 1532
		math.min(w / 1280, h / 720) -- 1532
	) -- 1532
	return self:getTutorialQuickBoxesUi(w / uiScale, h / uiScale, touchOverlayVisible) -- 1533
end -- 1531
function WatchFrontend.prototype.getJitTipCloseRect(self, w, h) -- 1537
	local kind = self.jitTip.activeKind -- 1538
	if kind == nil then -- 1538
		return nil -- 1540
	end -- 1540
	local uiScale = math.max( -- 1542
		0.25, -- 1542
		math.min(w / 1280, h / 720) -- 1542
	) -- 1542
	return computeJitTipCloseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, kind) -- 1543
end -- 1537
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1546
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1554
	local ____useUiPtr_27 -- 1555
	if useUiPtr then -- 1555
		____useUiPtr_27 = input.uiInside -- 1555
	else -- 1555
		____useUiPtr_27 = input.inside -- 1555
	end -- 1555
	local ptrInside = ____useUiPtr_27 -- 1555
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1556
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1557
	local ____opt_28 = p.tutorialGuide -- 1557
	if (____opt_28 and ____opt_28.completed) == true then -- 1557
		local dlgW = math.min(580, uiW - 96) -- 1561
		local dlgH = 264 -- 1562
		local dlgX = (uiW - dlgW) * 0.5 -- 1563
		local dlgY = (uiH - dlgH) * 0.5 -- 1564
		local btnW = 204 -- 1565
		local btnH = 42 -- 1566
		local btnGap = 28 -- 1567
		local btnY = dlgY + 34 -- 1568
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1569
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1570
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1571
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1572
		if input.navLeft or input.navPrevTab then -- 1572
			self.tutorialDoneSel = 0 -- 1575
		elseif input.navRight or input.navNextTab then -- 1575
			self.tutorialDoneSel = 1 -- 1577
		elseif hit0 then -- 1577
			self.tutorialDoneSel = 0 -- 1579
		elseif hit1 then -- 1579
			self.tutorialDoneSel = 1 -- 1581
		end -- 1581
		self.uiDraw:drawRect( -- 1584
			Rect(0, 0, uiW, uiH), -- 1584
			Color(7, 10, 16, 178) -- 1584
		) -- 1584
		self.uiDraw:drawRect( -- 1585
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1585
			Color(14, 18, 28, 246) -- 1585
		) -- 1585
		drawFiligreeCorners( -- 1586
			self.uiInkDraw, -- 1586
			self.uiArt, -- 1586
			"tut_done_frame", -- 1586
			dlgX, -- 1586
			dlgY, -- 1586
			dlgW, -- 1586
			dlgH, -- 1586
			PALETTE.amberCore, -- 1586
			0.88, -- 1586
			28, -- 1586
			true, -- 1586
			5 -- 1586
		) -- 1586
		self.texts:put( -- 1587
			"lg", -- 1587
			"初演成器 · 准备启程", -- 1587
			uiW * 0.5, -- 1587
			dlgY + dlgH - 42, -- 1587
			toColor(PALETTE.textBright), -- 1587
			0.5, -- 1587
			0.5, -- 1587
			"Center", -- 1587
			3, -- 1587
			0.98, -- 1587
			0.1 -- 1587
		) -- 1587
		drawHairline( -- 1588
			self.uiInkDraw, -- 1588
			self.uiArt, -- 1588
			"tut_done_div", -- 1588
			uiW * 0.5, -- 1588
			dlgY + dlgH - 70, -- 1588
			dlgW - 88, -- 1588
			PALETTE.silkDim, -- 1588
			0.58, -- 1588
			true, -- 1588
			4 -- 1588
		) -- 1588
		self.texts:put( -- 1589
			"sm", -- 1589
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1589
			uiW * 0.5, -- 1589
			dlgY + dlgH - 106, -- 1589
			toColor(PALETTE.amberCore), -- 1589
			0.5, -- 1589
			0.5, -- 1589
			"Center", -- 1589
			0.8, -- 1589
			0.96, -- 1589
			0.08 -- 1589
		) -- 1589
		self.texts:put( -- 1590
			"xs", -- 1590
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1590
			uiW * 0.5, -- 1590
			dlgY + dlgH - 134, -- 1590
			toColor(PALETTE.textMid), -- 1590
			0.5, -- 1590
			0.5, -- 1590
			"Center", -- 1590
			0.4, -- 1590
			0.9, -- 1590
			0.08 -- 1590
		) -- 1590
		local function drawBtn(box, label, selected, primary) -- 1592
			if selected and primary then -- 1592
				fillRadialGlow( -- 1594
					self.uiGlow, -- 1594
					box.x + box.width * 0.5, -- 1594
					box.y + box.height * 0.5, -- 1594
					box.width * 0.55, -- 1594
					28, -- 1594
					toColor(PALETTE.rouge, 54), -- 1594
					Color(182, 58, 56, 0), -- 1594
					12 -- 1594
				) -- 1594
			end -- 1594
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1596
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1599
			self.uiInkDraw:drawRect( -- 1600
				box, -- 1600
				fill, -- 1600
				selected and 1.3 or 0.9, -- 1600
				toColor(bd, selected and 238 or 145) -- 1600
			) -- 1600
			self.texts:put( -- 1601
				"sm", -- 1601
				label, -- 1601
				box.x + box.width * 0.5, -- 1601
				box.y + box.height * 0.5, -- 1601
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1601
				0.5, -- 1601
				0.5, -- 1601
				"Center", -- 1601
				1.4, -- 1601
				selected and 1 or 0.86, -- 1601
				0.08 -- 1601
			) -- 1601
		end -- 1592
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1603
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1604
		if input.navBack or input.uiRightPressed then -- 1604
			self:playMenuUiSound("back") -- 1607
			return {type = "toTitle"} -- 1608
		end -- 1608
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1608
			input.fire.pressed = false -- 1611
			input.uiPressed = false -- 1612
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1613
			self:playMenuUiSound(goStart and "start" or "back") -- 1614
			return {type = goStart and "start" or "toTitle"} -- 1615
		end -- 1615
		return {type = "none"} -- 1617
	end -- 1617
	local quickBoxes = self:getTutorialQuickBoxesUi(uiW, uiH, touchOverlayVisible) -- 1621
	local skipBox = quickBoxes.skip -- 1622
	local resetBox = quickBoxes.reset -- 1623
	local topY = skipBox.y + skipBox.height * 0.5 -- 1624
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1625
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1626
	self.uiDraw:drawRect( -- 1628
		resetBox, -- 1628
		Color(14, 18, 28, resetHover and 228 or 178), -- 1628
		0.9, -- 1628
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1628
	) -- 1628
	self.texts:put( -- 1629
		"xs", -- 1629
		"重练本节", -- 1629
		resetBox.x + resetBox.width * 0.5, -- 1629
		topY, -- 1629
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1629
		0.5, -- 1629
		0.5, -- 1629
		"Center", -- 1629
		0.4, -- 1629
		0.94, -- 1629
		0.08 -- 1629
	) -- 1629
	self.uiDraw:drawRect( -- 1631
		skipBox, -- 1631
		Color(24, 18, 22, skipHover and 232 or 184), -- 1631
		0.9, -- 1631
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1631
	) -- 1631
	self.texts:put( -- 1632
		"xs", -- 1632
		"跳过本节", -- 1632
		skipBox.x + skipBox.width * 0.5, -- 1632
		topY, -- 1632
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1632
		0.5, -- 1632
		0.5, -- 1632
		"Center", -- 1632
		0.4, -- 1632
		0.96, -- 1632
		0.08 -- 1632
	) -- 1632
	if input.inputMode == "gamepad" then -- 1632
		self.texts:put( -- 1634
			"xs", -- 1634
			"START 暂歇可重练 / 跳过", -- 1634
			resetBox.x - 12, -- 1634
			topY, -- 1634
			toColor(PALETTE.textDim), -- 1634
			1, -- 1634
			0.5, -- 1634
			"Right", -- 1634
			0.3, -- 1634
			0.84, -- 1634
			0.06 -- 1634
		) -- 1634
	end -- 1634
	if clicked and resetHover then -- 1634
		input.fire.pressed = false -- 1638
		input.fire.held = false -- 1639
		input.uiPressed = false -- 1640
		self:playMenuUiSound("toggle") -- 1641
		return {type = "tutorialResetStep"} -- 1642
	end -- 1642
	if clicked and skipHover then -- 1642
		input.fire.pressed = false -- 1645
		input.fire.held = false -- 1646
		input.uiPressed = false -- 1647
		self:playMenuUiSound("confirm") -- 1648
		return {type = "tutorialSkipStep"} -- 1649
	end -- 1649
	return {type = "none"} -- 1651
end -- 1546
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1655
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1655
		input.settings.reloadTipSeen = true -- 1666
		saveControlSettings(input.settings) -- 1667
		if self.jitTip.activeKind == "reload" then -- 1667
			self.jitTip:dismiss() -- 1669
		end -- 1669
	end -- 1669
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1669
		input.settings.craftTipSeen = true -- 1673
		saveControlSettings(input.settings) -- 1674
		if self.jitTip.activeKind == "craft" then -- 1674
			self.jitTip:dismiss() -- 1676
		end -- 1676
	end -- 1676
	if not input.settings.assistHints then -- 1676
		self.jitTip:dismiss() -- 1681
		return -- 1682
	end -- 1682
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1682
		return -- 1686
	end -- 1686
	if self.jitTip.activeKind == nil then -- 1686
		local ____opt_30 = p.room.campaign -- 1686
		if (____opt_30 and ____opt_30.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1686
			self.jitTip:show("reload") -- 1691
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1691
			self.jitTip:show("craft") -- 1693
		end -- 1693
	end -- 1693
	local kind = self.jitTip.activeKind -- 1697
	if kind == nil then -- 1697
		return -- 1698
	end -- 1698
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1700
	local ____useUiPtr_32 -- 1701
	if useUiPtr then -- 1701
		____useUiPtr_32 = input.uiInside -- 1701
	else -- 1701
		____useUiPtr_32 = input.inside -- 1701
	end -- 1701
	local ptrInside = ____useUiPtr_32 -- 1701
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1702
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1703
	local res = self.jitTip:updateAndDraw( -- 1705
		{ -- 1706
			dt = uiDt, -- 1707
			inside = ptrInside, -- 1708
			pointer = ptr, -- 1709
			click = clicked, -- 1710
			mode = input.inputMode, -- 1711
			layout = input.settings.gamepadLayout, -- 1712
			safe = self.stageVp.safeUi -- 1713
		}, -- 1713
		self.uiDraw, -- 1715
		self.uiInkDraw, -- 1716
		self.uiArt, -- 1717
		self.uiGlow, -- 1718
		self.texts, -- 1719
		uiW, -- 1720
		uiH, -- 1721
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1722
	) -- 1722
	if res == "dismissed" then -- 1722
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1722
			input.settings.reloadTipSeen = true -- 1727
			saveControlSettings(input.settings) -- 1728
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1728
			input.settings.craftTipSeen = true -- 1730
			saveControlSettings(input.settings) -- 1731
		end -- 1731
		if clicked then -- 1731
			input.fire.pressed = false -- 1734
			input.uiPressed = false -- 1735
		end -- 1735
	elseif res == "consumed" and clicked then -- 1735
		input.fire.pressed = false -- 1738
		input.uiPressed = false -- 1739
	end -- 1739
end -- 1655
return ____exports -- 1655