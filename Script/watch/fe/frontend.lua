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
function WatchFrontend.prototype.isMuseumExhibitOpen(self) -- 758
	local pl = self:getPlugin("fe-06-well-museum") -- 759
	return pl ~= nil and pl.isExhibitOpen ~= nil and pl:isExhibitOpen() -- 760
end -- 758
function WatchFrontend.prototype.closeMuseumExhibit(self) -- 763
	local pl = self:getPlugin("fe-06-well-museum") -- 764
	local ____opt_4 = pl and pl.closeExhibit -- 764
	if ____opt_4 ~= nil then -- 764
		____opt_4(pl) -- 765
	end -- 765
end -- 763
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 769
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self:isMuseumExhibitOpen() or self.narrative.letterbox >= 0.5 then -- 769
		return false -- 773
	end -- 773
	local useUiPtr = input.uiInside or input.uiPressed -- 775
	local ____useUiPtr_8 -- 776
	if useUiPtr then -- 776
		____useUiPtr_8 = input.uiInside -- 776
	else -- 776
		____useUiPtr_8 = input.inside -- 776
	end -- 776
	local inside = ____useUiPtr_8 -- 776
	local ____useUiPtr_9 -- 777
	if useUiPtr then -- 777
		____useUiPtr_9 = input.uiPressed -- 777
	else -- 777
		____useUiPtr_9 = input.fire.pressed -- 777
	end -- 777
	local pressed = ____useUiPtr_9 -- 777
	if not inside or not pressed then -- 777
		return false -- 779
	end -- 779
	local uiScale = math.max( -- 781
		0.25, -- 781
		math.min(w / 1280, h / 720) -- 781
	) -- 781
	local rawX = useUiPtr and input.uiX or input.mx -- 782
	local rawY = useUiPtr and input.uiY or input.my -- 783
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 784
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 785
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 786
	return rect.width > 0 and rect:containsPoint(pointer) -- 787
end -- 769
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 791
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 791
		return "none" -- 794
	end -- 794
	local hit = self.hud:getInteractPromptHit() -- 796
	if hit == nil then -- 796
		return "none" -- 798
	end -- 798
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 800
	local ____useUiPtr_10 -- 801
	if useUiPtr then -- 801
		____useUiPtr_10 = input.uiInside -- 801
	else -- 801
		____useUiPtr_10 = input.inside -- 801
	end -- 801
	local inside = ____useUiPtr_10 -- 801
	local ____useUiPtr_11 -- 802
	if useUiPtr then -- 802
		____useUiPtr_11 = input.uiPressed -- 802
	else -- 802
		____useUiPtr_11 = input.fire.pressed -- 802
	end -- 802
	local pressed = ____useUiPtr_11 -- 802
	local ____useUiPtr_12 -- 803
	if useUiPtr then -- 803
		____useUiPtr_12 = input.uiHeld -- 803
	else -- 803
		____useUiPtr_12 = input.fire.held -- 803
	end -- 803
	local held = ____useUiPtr_12 -- 803
	if not inside then -- 803
		return "none" -- 805
	end -- 805
	if hit.mode == "tap" and not pressed then -- 805
		return "none" -- 808
	end -- 808
	if hit.mode == "hold" and not held and not pressed then -- 808
		return "none" -- 811
	end -- 811
	local uiScale = math.max( -- 813
		0.25, -- 813
		math.min(w / 1280, h / 720) -- 813
	) -- 813
	local rawX = useUiPtr and input.uiX or input.mx -- 814
	local rawY = useUiPtr and input.uiY or input.my -- 815
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 816
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 817
end -- 791
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 820
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 821
end -- 820
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 825
	local offers = p:getStoryTalentOffers() -- 826
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 826
		return {} -- 828
	end -- 828
	local uiScale = math.max( -- 830
		0.25, -- 830
		math.min(w / 1280, h / 720) -- 830
	) -- 830
	return self.hud:talentCardRects( -- 831
		w / uiScale, -- 831
		h / uiScale, -- 831
		#offers, -- 831
		touchMode, -- 831
		self.stageVp.safeUi.top -- 831
	) -- 831
end -- 825
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 835
	if not p.escortFailed then -- 835
		return nil -- 837
	end -- 837
	local uiScale = math.max( -- 839
		0.25, -- 839
		math.min(w / 1280, h / 720) -- 839
	) -- 839
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 840
end -- 835
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 844
	if not p.escortFailed then -- 844
		return "" -- 846
	end -- 846
	if input.inputMode == "gamepad" and not input.uiPressed then -- 846
		return "" -- 849
	end -- 849
	local useUiPtr = input.uiInside or input.uiPressed -- 851
	local ____useUiPtr_13 -- 852
	if useUiPtr then -- 852
		____useUiPtr_13 = input.uiInside -- 852
	else -- 852
		____useUiPtr_13 = input.inside -- 852
	end -- 852
	local inside = ____useUiPtr_13 -- 852
	if not inside then -- 852
		return "" -- 854
	end -- 854
	local uiScale = math.max( -- 856
		0.25, -- 856
		math.min(w / 1280, h / 720) -- 856
	) -- 856
	local rawX = useUiPtr and input.uiX or input.mx -- 857
	local rawY = useUiPtr and input.uiY or input.my -- 858
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 859
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 860
	if btns.retry:containsPoint(pointer) then -- 860
		self.roguelikeUi.deathSelected = 0 -- 862
		return "retry" -- 863
	end -- 863
	if btns.title:containsPoint(pointer) then -- 863
		self.roguelikeUi.deathSelected = 1 -- 866
		return "title" -- 867
	end -- 867
	return "" -- 869
end -- 844
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 872
	if kind == "hover" then -- 872
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 874
	elseif kind == "confirm" then -- 874
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.ogg", 0.72, 0.05) -- 876
	elseif kind == "back" then -- 876
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 878
	elseif kind == "start" then -- 878
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.ogg", 0.82, 0.08) -- 880
	elseif kind == "pauseOpen" then -- 880
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 882
	elseif kind == "pauseClose" then -- 882
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.ogg", 0.66, 0.08) -- 884
	elseif kind == "toggle" then -- 884
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.ogg", 0.64, 0.04) -- 886
	end -- 886
end -- 872
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 891
	self:syncRuntimeHooks() -- 892
	local safeDt = math.min( -- 893
		0.05, -- 893
		math.max(0, dt) -- 893
	) -- 893
	self.time = self.time + safeDt -- 894
	if self.toastTimer > 0 then -- 894
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 896
	end -- 896
	if self.screen == "title" and self.boundPlay ~= nil then -- 896
		self.audio:stopRoomTransient() -- 899
		self.boundPlay = nil -- 900
	end -- 900
	self.audio:update(safeDt) -- 902
	self.audio:noteFrameHealth(false) -- 903
	self.xiaoman3d:hide() -- 904
	self.atmosphereGrade:clearPostEffect() -- 905
	self.cam.projection = nil -- 906
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 907
	self:setVisible(true) -- 908
	self:clearAll() -- 909
	self.bandRoot.visible = false -- 910
	local fullscreenMenu = self:shouldUseFullscreenUi() -- 911
	local uiScale = 0 -- 912
	local menuW = w -- 913
	local menuH = h -- 914
	local menuSafe = self.stageVp.safeUi -- 915
	if fullscreenMenu then -- 915
		self:useFullscreenTransform(true) -- 917
		uiScale = math.max(0.25, self.stageVp.uiFullScale) -- 918
		menuW = self.stageVp.fullW -- 919
		menuH = self.stageVp.fullH -- 920
		menuSafe = self:fullscreenSafeInsets() -- 921
	else -- 921
		self:useStageTransform() -- 923
		uiScale = self:resizeInterface(w, h) -- 924
	end -- 924
	local act = self.menus:updateAndDrawScreen( -- 926
		dt, -- 927
		self.screen, -- 928
		input, -- 929
		self.stage, -- 930
		self.bgDraw, -- 931
		self.bgGlow, -- 932
		self.backdropArt, -- 933
		self.uiArt, -- 934
		self.uiDraw, -- 935
		self.uiInkDraw, -- 936
		self.uiGlow, -- 937
		self.texts, -- 938
		menuW, -- 939
		menuH, -- 940
		uiScale, -- 941
		menuSafe -- 942
	) -- 942
	if self.screen == "title" then -- 942
		self.sceneFx:drawTitleAtmosphere( -- 945
			self.bgGlow, -- 946
			self.fgGlow, -- 947
			self.backdropArt, -- 948
			self.worldArt, -- 949
			fullscreenMenu and self.stageVp.fullW or w, -- 950
			fullscreenMenu and self.stageVp.fullH or h, -- 951
			self.time -- 952
		) -- 952
	end -- 952
	self:drawToast(menuW / uiScale) -- 955
	self:finishFrame() -- 956
	return act -- 957
end -- 891
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 961
	local offers = p:getStoryTalentOffers() -- 962
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 962
		return false -- 964
	end -- 964
	if input.inputMode == "gamepad" and not input.uiPressed then -- 964
		return false -- 967
	end -- 967
	local useUiPtr = input.uiInside or input.uiPressed -- 969
	local ____useUiPtr_14 -- 970
	if useUiPtr then -- 970
		____useUiPtr_14 = input.uiInside -- 970
	else -- 970
		____useUiPtr_14 = input.inside -- 970
	end -- 970
	local inside = ____useUiPtr_14 -- 970
	if not inside then -- 970
		return false -- 972
	end -- 972
	local uiScale = math.max( -- 974
		0.25, -- 974
		math.min(w / 1280, h / 720) -- 974
	) -- 974
	local uiW = w / uiScale -- 975
	local uiH = h / uiScale -- 976
	local rawX = useUiPtr and input.uiX or input.mx -- 977
	local rawY = useUiPtr and input.uiY or input.my -- 978
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 979
	local boxes = self.hud:talentCardRects( -- 980
		uiW, -- 980
		uiH, -- 980
		#offers, -- 980
		input:isTouchMode(), -- 980
		self.stageVp.safeUi.top -- 980
	) -- 980
	local i = 0 -- 981
	do -- 981
		i = 0 -- 982
		while i < #boxes do -- 982
			if boxes[i + 1]:containsPoint(pointer) then -- 982
				return p:chooseTalent(i) -- 984
			end -- 984
			i = i + 1 -- 982
		end -- 982
	end -- 982
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 988
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 989
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 990
end -- 961
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 995
	self:syncRuntimeHooks() -- 996
	self:setVisible(true) -- 997
	if self.boundPlay ~= p then -- 997
		self:bindPlay(p, w, h) -- 999
	end -- 999
	local pauseFullscreen = p.paused and self:shouldUseFullscreenUi(true) -- 1002
	if not pauseFullscreen then -- 1002
		self:useStageTransform() -- 1004
	end -- 1004
	local safeDt = math.min( -- 1006
		0.05, -- 1006
		math.max(0.001, dt) -- 1006
	) -- 1006
	if self.toastTimer > 0 then -- 1006
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 1008
	end -- 1008
	self.audio:setPaused(p.paused) -- 1010
	self.audio:setCameraRef( -- 1011
		self.cam.x, -- 1011
		w / math.max(0.25, self.cam.ppu) -- 1011
	) -- 1011
	self.audio:update(safeDt) -- 1012
	self.audio:noteFrameHealth(p.paused) -- 1013
	local ev -- 1015
	local worldDt = 0 -- 1016
	local uiDt = 0 -- 1017
	if not p.paused then -- 1017
		ev = self.adapter:sample(p) -- 1021
		local ____ev_shotFired_15 -- 1022
		if ev.shotFired then -- 1022
			____ev_shotFired_15 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 1022
		else -- 1022
			____ev_shotFired_15 = nil -- 1022
		end -- 1022
		local shotMuzzle = ____ev_shotFired_15 -- 1022
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 1023
		self.audio:ingestEvents(ev, p) -- 1024
		if ev.playerHit then -- 1024
			input:vibrate(0.036) -- 1026
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 1026
			input:vibrate(0.024) -- 1028
		elseif ev.coverDeflect then -- 1028
			input:vibrate(0.018) -- 1030
		elseif ev.knockPulse then -- 1030
			input:vibrate(0.014) -- 1032
		end -- 1032
	else -- 1032
		ev = self.adapter:emptyFrame(p) -- 1036
		self.narrative.wipeT = 0 -- 1037
	end -- 1037
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 1040
	if not p.paused then -- 1040
		local clampedScale = math.max( -- 1042
			0, -- 1042
			math.min(2, view.timeScale) -- 1042
		) -- 1042
		uiDt = safeDt -- 1043
		worldDt = safeDt * clampedScale -- 1044
	end -- 1044
	local uiScale = self:resizeInterface(w, h) -- 1047
	local uiW = w / uiScale -- 1048
	local uiH = h / uiScale -- 1049
	local ctx = { -- 1051
		p = p, -- 1052
		view = view, -- 1053
		events = ev, -- 1054
		input = input, -- 1055
		cam = self.cam, -- 1056
		audio = self.audio, -- 1057
		assets = self.worldArt, -- 1058
		backdropArt = self.backdropArt, -- 1059
		worldArt = self.worldArt, -- 1060
		uiArt = self.uiArt, -- 1061
		uiMask = self.uiMask, -- 1062
		dioramaBg = self.dioramaBg, -- 1063
		dioramaWorld = self.dioramaWorld, -- 1064
		dioramaFg = self.dioramaFg, -- 1065
		texts = self.texts, -- 1066
		worldDt = worldDt, -- 1067
		uiDt = uiDt, -- 1068
		w = w, -- 1069
		h = h, -- 1070
		uiW = uiW, -- 1071
		uiH = uiH, -- 1072
		uiScale = uiScale, -- 1073
		safeUi = self.stageVp.safeUi, -- 1074
		paused = p.paused -- 1075
	} -- 1075
	local i = 0 -- 1079
	do -- 1079
		i = 0 -- 1080
		while i < #self.plugins do -- 1080
			local pl = self.plugins[i + 1] -- 1081
			if pl.update ~= nil then -- 1081
				pl:update(ctx) -- 1083
			end -- 1083
			i = i + 1 -- 1080
		end -- 1080
	end -- 1080
	self.roguelikeUi:update(ctx) -- 1086
	local reloadScale = view.reloadSession.active and math.max( -- 1089
		0.25, -- 1089
		math.min(1, view.timeScale) -- 1089
	) or 1 -- 1089
	local focusScale = math.max( -- 1090
		0.25, -- 1090
		math.min( -- 1090
			1, -- 1090
			self.roguelikeUi:getFocusScale() -- 1090
		) -- 1090
	) -- 1090
	self.audio:setWorldPlaySpeed(math.min(reloadScale, focusScale)) -- 1091
	if not p.paused then -- 1091
		self.time = self.time + worldDt -- 1094
		self.cam:update(worldDt, p, w, h) -- 1095
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 1096
		self.audio:setCameraRef( -- 1097
			self.cam.x, -- 1097
			w / math.max(0.25, self.cam.ppu) -- 1097
		) -- 1097
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 1098
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 1099
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 1100
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 1101
		if view.visualMode == "pixel" then -- 1101
			self.sceneFx:update(worldDt, p, self.cam) -- 1103
		end -- 1103
		self.vfx:update( -- 1105
			worldDt, -- 1105
			themeOf(p.room.key).ambient -- 1105
		) -- 1105
		self.hud:update(safeDt, p) -- 1106
		self.narrative:update( -- 1107
			safeDt, -- 1107
			p, -- 1107
			ev, -- 1107
			input.frameInteractPressed, -- 1107
			self.audio -- 1107
		) -- 1107
	else -- 1107
		self.cam:update(0, p, w, h) -- 1109
	end -- 1109
	self:clearAll() -- 1112
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 1114
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 1115
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 1116
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 1117
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 1118
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 1120
	if p.room.key == "outside" then -- 1120
		local beatTriggered = __TS__ArraySome( -- 1122
			ev.storyBeats, -- 1122
			function(____, b) return b.beat == "red_cart_memory" end -- 1122
		) -- 1122
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 1122
			self.outsideMemory3dDone = true -- 1124
			self.outsideMemory3dTimer = 0 -- 1125
		end -- 1125
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 1125
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 1128
			if self.outsideMemory3dTimer >= 1.85 then -- 1128
				self.outsideMemory3dTimer = -1 -- 1130
			end -- 1130
		end -- 1130
	else -- 1130
		self.outsideMemory3dTimer = -1 -- 1134
		self.outsideMemory3dDone = false -- 1135
	end -- 1135
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 1137
		0, -- 1138
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 1138
	) or rawClothMem -- 1138
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 1141
	local ____temp_16 -- 1149
	if towerLive ~= nil then -- 1149
		____temp_16 = towerLive.active -- 1149
	else -- 1149
		____temp_16 = false -- 1149
	end -- 1149
	local ____temp_24 = {active = ____temp_16, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 1148
	local ____temp_17 -- 1155
	if gateDbg ~= nil then -- 1155
		____temp_17 = gateDbg.active -- 1155
	else -- 1155
		____temp_17 = false -- 1155
	end -- 1155
	local ____temp_19 = gateDbg ~= nil and gateDbg.morph or 0 -- 1156
	local ____temp_20 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 1157
	local ____temp_21 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 1158
	local ____temp_22 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 1159
	local ____temp_23 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 1160
	local ____temp_18 -- 1161
	if gateDbg ~= nil then -- 1161
		____temp_18 = gateDbg.behindGateSilent -- 1161
	else -- 1161
		____temp_18 = false -- 1161
	end -- 1161
	local camCue = {tower = ____temp_24, gate = { -- 1147
		active = ____temp_17, -- 1155
		morph = ____temp_19, -- 1156
		effectiveMorph = ____temp_20, -- 1157
		countTick = ____temp_21, -- 1158
		reunionPixelReturn = ____temp_22, -- 1159
		behindGateImpulse = ____temp_23, -- 1160
		behindGateSilent = ____temp_18 -- 1161
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 1161
	if use3D then -- 1161
		self.xiaoman3d:render( -- 1169
			p, -- 1169
			self.cam, -- 1169
			self.actors, -- 1169
			worldDt, -- 1169
			w, -- 1169
			h, -- 1169
			self.stageVp, -- 1169
			self.worldOverlayDraw, -- 1169
			camCue -- 1169
		) -- 1169
	else -- 1169
		self.xiaoman3d:hide() -- 1171
		self.cam.projection = nil -- 1172
		local backdropHandled = false -- 1175
		if view.visualMode == "pixel" and self.worldFacade:supports(p.room.key) then -- 1175
			backdropHandled = self.worldFacade:drawBackdrop( -- 1177
				self.bgDraw, -- 1177
				self.bgGlow, -- 1177
				self.backdropArt, -- 1177
				p, -- 1177
				self.cam, -- 1177
				self.time -- 1177
			) -- 1177
		end -- 1177
		if not backdropHandled then -- 1177
			do -- 1177
				i = 0 -- 1180
				while i < #self.plugins do -- 1180
					local pl = self.plugins[i + 1] -- 1181
					if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 1181
						backdropHandled = true -- 1183
					end -- 1183
					i = i + 1 -- 1180
				end -- 1180
			end -- 1180
		end -- 1180
		if not backdropHandled then -- 1180
			self.stage:drawBackdrop( -- 1188
				self.bgDraw, -- 1188
				self.bgGlow, -- 1188
				self.backdropArt, -- 1188
				p, -- 1188
				self.cam, -- 1188
				self.time -- 1188
			) -- 1188
		end -- 1188
		if view.visualMode == "pixel" then -- 1188
			self.escortWorld:drawBackdropOverlay( -- 1191
				self.bgDraw, -- 1191
				self.bgGlow, -- 1191
				self.backdropArt, -- 1191
				p, -- 1191
				self.cam, -- 1191
				self.time, -- 1191
				self.escortTowerDraw -- 1191
			) -- 1191
			self.sceneFx:drawBackdropFx( -- 1192
				self.bgDraw, -- 1192
				self.bgGlow, -- 1192
				self.backdropArt, -- 1192
				p, -- 1192
				self.cam -- 1192
			) -- 1192
		end -- 1192
		local worldHandled = false -- 1196
		do -- 1196
			i = 0 -- 1197
			while i < #self.plugins do -- 1197
				local pl = self.plugins[i + 1] -- 1198
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1198
					worldHandled = true -- 1200
				end -- 1200
				i = i + 1 -- 1197
			end -- 1197
		end -- 1197
		if not worldHandled then -- 1197
			self.stage:drawPlayableWorld( -- 1204
				self.groundDraw, -- 1205
				self.fgGlow, -- 1206
				self.worldArt, -- 1207
				p, -- 1208
				self.cam, -- 1209
				self.time, -- 1210
				self.occlusion, -- 1211
				worldDt, -- 1212
				self.groundArt, -- 1213
				self.fgDraw, -- 1214
				self.worldOverlayDraw -- 1215
			) -- 1215
		end -- 1215
		local propsHandled = false -- 1220
		do -- 1220
			i = 0 -- 1221
			while i < #self.plugins do -- 1221
				local pl = self.plugins[i + 1] -- 1222
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1222
					propsHandled = true -- 1224
				end -- 1224
				i = i + 1 -- 1221
			end -- 1221
		end -- 1221
		if not propsHandled then -- 1221
			self.props:drawAll( -- 1228
				self.fgDraw, -- 1228
				self.fgGlow, -- 1228
				self.worldArt, -- 1228
				p, -- 1228
				self.cam, -- 1228
				self.time, -- 1228
				self.occlusion, -- 1228
				worldDt, -- 1228
				self.groundArt -- 1228
			) -- 1228
		end -- 1228
		if view.visualMode == "pixel" then -- 1228
			self.escortWorld:drawWorldSetpieces( -- 1231
				self.fgDraw, -- 1231
				self.fgGlow, -- 1231
				self.worldArt, -- 1231
				p, -- 1231
				view, -- 1231
				self.cam, -- 1231
				self.time -- 1231
			) -- 1231
			self.sceneFx:drawWorldFx( -- 1232
				self.fgDraw, -- 1232
				self.fgGlow, -- 1232
				self.worldArt, -- 1232
				p, -- 1232
				self.cam -- 1232
			) -- 1232
		end -- 1232
		if view.visualMode ~= "museum" then -- 1232
			local pose -- 1237
			for ____, pl in ipairs(self.plugins) do -- 1238
				if pl.drawPartyPose ~= nil then -- 1238
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1240
					if pose ~= nil then -- 1240
						break -- 1241
					end -- 1241
				end -- 1241
			end -- 1241
			self.actors:drawAll( -- 1244
				self.worldOverlayDraw, -- 1244
				self.fgGlow, -- 1244
				self.worldArt, -- 1244
				p, -- 1244
				self.cam, -- 1244
				pose -- 1244
			) -- 1244
		end -- 1244
		do -- 1244
			i = 0 -- 1246
			while i < #self.plugins do -- 1246
				local pl = self.plugins[i + 1] -- 1247
				if pl.drawActorsOverlay ~= nil then -- 1247
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1249
				end -- 1249
				i = i + 1 -- 1246
			end -- 1246
		end -- 1246
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 1252
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 1255
		if view.visualMode == "pixel" then -- 1255
			self.worldFacade:drawInteriorCutaways( -- 1259
				self.worldOverlayDraw, -- 1259
				self.worldArt, -- 1259
				p, -- 1259
				self.cam, -- 1259
				worldDt -- 1259
			) -- 1259
			self.stage:drawForegroundFraming( -- 1260
				self.worldOverlayDraw, -- 1260
				w, -- 1260
				h, -- 1260
				p, -- 1260
				self.cam -- 1260
			) -- 1260
			self.escortWorld:drawForegroundFraming( -- 1261
				self.worldOverlayDraw, -- 1261
				self.fgGlow, -- 1261
				self.worldArt, -- 1261
				p, -- 1261
				self.cam, -- 1261
				self.time -- 1261
			) -- 1261
			self.sceneFx:drawForegroundWeather( -- 1262
				self.fgGlow, -- 1262
				p, -- 1262
				self.cam, -- 1262
				w, -- 1262
				h -- 1262
			) -- 1262
		end -- 1262
	end -- 1262
	self.atmosphereGrade:update( -- 1265
		worldDt, -- 1265
		p, -- 1265
		view, -- 1265
		use3D, -- 1265
		camCue -- 1265
	) -- 1265
	self.atmosphereGrade:drawOverlay( -- 1266
		self.worldOverlayDraw, -- 1266
		self.fgGlow, -- 1266
		p, -- 1266
		view, -- 1266
		w, -- 1266
		h, -- 1266
		use3D, -- 1266
		camCue -- 1266
	) -- 1266
	self.vfx:drawScreenVfx( -- 1267
		self.fgGlow, -- 1267
		w, -- 1267
		h, -- 1267
		p.room.key, -- 1267
		not use3D and view.visualMode ~= "pixel" -- 1267
	) -- 1267
	local action = {type = "none"} -- 1270
	if p.paused then -- 1270
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not (p.room.key == "tower" and p.phase == "tower-end") -- 1272
		if pauseFullscreen then -- 1272
			self:useFullscreenTransform(false) -- 1277
		end -- 1277
		local pauseScale = pauseFullscreen and math.max(0.25, self.stageVp.uiFullScale) or uiScale -- 1279
		local pauseW = pauseFullscreen and self.stageVp.uiFullW or uiW -- 1280
		local pauseH = pauseFullscreen and self.stageVp.uiFullH or uiH -- 1281
		local pauseSafe = pauseFullscreen and self:fullscreenSafeInsets() or self.stageVp.safeUi -- 1282
		action = self.menus:updateAndDrawPause( -- 1283
			safeDt, -- 1284
			input, -- 1285
			self.uiDraw, -- 1286
			self.uiInkDraw, -- 1287
			self.uiArt, -- 1288
			self.uiGlow, -- 1289
			self.texts, -- 1290
			pauseW, -- 1291
			pauseH, -- 1292
			pauseScale, -- 1293
			view.assistHintsEnabled, -- 1294
			function() -- 1295
				local next = self.contract:toggleAssistHints() -- 1296
				input.settings.assistHints = next -- 1297
				saveControlSettings(input.settings) -- 1298
			end, -- 1295
			pauseSafe, -- 1300
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1301
			view.roguelike.active, -- 1302
			function() -- 1303
				self.roguelikeUi:openLedger() -- 1304
			end, -- 1303
			canSaveCurrent, -- 1306
			p.room.key == "tutorial" -- 1307
		) -- 1307
	else -- 1307
		local cutsceneHandled = false -- 1311
		do -- 1311
			i = 0 -- 1312
			while i < #self.plugins do -- 1312
				local pl = self.plugins[i + 1] -- 1313
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1313
					self.uiDraw, -- 1315
					self.uiInkDraw, -- 1315
					self.uiArt, -- 1315
					self.uiGlow, -- 1315
					ctx -- 1315
				) then -- 1315
					cutsceneHandled = true -- 1316
				end -- 1316
				i = i + 1 -- 1312
			end -- 1312
		end -- 1312
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1320
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive() -- 1321
		if storyDlgActive and input.uiPressed then -- 1321
			p:advanceStoryDialog() -- 1323
			input.uiPressed = false -- 1324
			input.fire.pressed = false -- 1325
		end -- 1325
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1327
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1328
		local portraitBand = self.stageVp.isPortrait and self.stageVp.portraitUi -- 1329
		local bandActive = portraitBand and self.narrative.letterbox < 0.55 -- 1330
		if not cutsceneHandled and not roguelikeModal then -- 1330
			local ____touchOverlayVisible_25 -- 1332
			if touchOverlayVisible then -- 1332
				____touchOverlayVisible_25 = input:getTouchPauseAvoidUi() -- 1332
			else -- 1332
				____touchOverlayVisible_25 = 0 -- 1332
			end -- 1332
			local touchPauseAvoidUi = ____touchOverlayVisible_25 -- 1332
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1333
			local ____useHudPtr_26 -- 1334
			if useHudPtr then -- 1334
				____useHudPtr_26 = input.uiInside -- 1334
			else -- 1334
				____useHudPtr_26 = input.inside -- 1334
			end -- 1334
			local hudPtrInside = ____useHudPtr_26 -- 1334
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1335
			if not storyDlgActive then -- 1335
				self.hud:draw( -- 1337
					self.uiDraw, -- 1338
					self.uiInkDraw, -- 1339
					self.uiArt, -- 1340
					self.uiGlow, -- 1341
					self.texts, -- 1342
					p, -- 1343
					self.cam, -- 1344
					self.vfx, -- 1345
					self.narrative.letterbox, -- 1346
					uiScale, -- 1347
					view.assistHintsEnabled, -- 1348
					true, -- 1349
					input.inputMode, -- 1350
					input.gamepadLayout, -- 1351
					self.stageVp.safeUi, -- 1352
					input.retryHoldProgress, -- 1353
					touchOverlayVisible, -- 1354
					hudPtr, -- 1355
					hudPtrInside, -- 1356
					touchPauseAvoidUi, -- 1357
					not portraitBand -- 1357
				) -- 1357
			end -- 1357
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1357
				local wpAlpha = math.max( -- 1367
					0, -- 1367
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1367
				) -- 1367
				self.waypoints:draw( -- 1368
					safeDt, -- 1369
					self.uiDraw, -- 1370
					self.uiInkDraw, -- 1371
					self.uiArt, -- 1372
					self.uiGlow, -- 1373
					self.texts, -- 1374
					p, -- 1375
					self.cam, -- 1376
					guideState.waypoints, -- 1377
					uiW, -- 1378
					uiH, -- 1379
					uiScale, -- 1380
					input.inputMode, -- 1381
					self.stageVp.safeUi, -- 1382
					touchOverlayVisible, -- 1383
					self.hud:hasActiveWorldPrompt(), -- 1384
					wpAlpha, -- 1385
					self.hud:getActiveWorldPromptUiPos() -- 1386
				) -- 1386
			end -- 1386
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1389
			local savedBannerT = self.narrative.bannerT -- 1390
			if suppressBanner then -- 1390
				self.narrative.bannerT = 0 -- 1392
			end -- 1392
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1394
			self.narrative:draw( -- 1395
				self.uiDraw, -- 1396
				self.uiInkDraw, -- 1397
				self.uiGlow, -- 1398
				self.uiArt, -- 1399
				self.texts, -- 1400
				p, -- 1401
				uiW, -- 1402
				uiH, -- 1403
				view.assistHintsEnabled, -- 1404
				input.inputMode, -- 1405
				input.gamepadLayout, -- 1406
				self.stageVp.safeUi, -- 1407
				self.cam, -- 1408
				uiScale, -- 1409
				self.hud:getInteractPromptHit() ~= nil, -- 1410
				use3D, -- 1411
				hasRouteTrackTop, -- 1412
				guideState, -- 1413
				bandActive -- 1414
			) -- 1414
			if suppressBanner then -- 1414
				self.narrative.bannerT = savedBannerT -- 1417
			end -- 1417
		elseif cutsceneHandled then -- 1417
			if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1417
				self.waypoints:draw( -- 1422
					safeDt, -- 1423
					self.uiDraw, -- 1424
					self.uiInkDraw, -- 1425
					self.uiArt, -- 1426
					self.uiGlow, -- 1427
					self.texts, -- 1428
					p, -- 1429
					self.cam, -- 1430
					guideState.waypoints, -- 1431
					uiW, -- 1432
					uiH, -- 1433
					uiScale, -- 1434
					input.inputMode, -- 1435
					self.stageVp.safeUi, -- 1436
					touchOverlayVisible, -- 1437
					false, -- 1438
					0.96 -- 1439
				) -- 1439
				self.narrative:drawPrologueEscapeGuide( -- 1441
					self.uiDraw, -- 1442
					self.uiInkDraw, -- 1443
					self.uiGlow, -- 1444
					self.uiArt, -- 1445
					self.texts, -- 1446
					p, -- 1447
					uiW, -- 1448
					uiH, -- 1449
					input.inputMode, -- 1450
					input.gamepadLayout, -- 1451
					self.stageVp.safeUi, -- 1452
					guideState -- 1453
				) -- 1453
			end -- 1453
			self.narrative:drawCutsceneDialogue( -- 1457
				self.uiDraw, -- 1458
				self.uiInkDraw, -- 1459
				self.uiArt, -- 1460
				self.texts, -- 1461
				p, -- 1462
				uiW, -- 1463
				uiH, -- 1464
				self.stageVp.safeUi, -- 1465
				self.uiGlow -- 1466
			) -- 1466
		end -- 1466
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1470
		do -- 1470
			i = 0 -- 1471
			while i < #self.plugins do -- 1471
				local pl = self.plugins[i + 1] -- 1472
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1472
					self.uiDraw, -- 1474
					self.uiInkDraw, -- 1474
					self.uiArt, -- 1474
					self.uiGlow, -- 1474
					ctx -- 1474
				) then -- 1474
					suppressReticle = true -- 1475
				end -- 1475
				i = i + 1 -- 1471
			end -- 1471
		end -- 1471
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1471
			self.uiDraw, -- 1479
			self.uiInkDraw, -- 1479
			self.uiArt, -- 1479
			self.uiGlow, -- 1479
			ctx -- 1479
		) then -- 1479
			suppressReticle = true -- 1480
		end -- 1480
		local ____temp_30 = not suppressReticle -- 1482
		if ____temp_30 then -- 1482
			local ____temp_29 = p.room.key == "tutorial" -- 1482
			if ____temp_29 then -- 1482
				local ____opt_27 = p.tutorialGuide -- 1482
				____temp_29 = (____opt_27 and ____opt_27.completed) == true -- 1482
			end -- 1482
			____temp_30 = not ____temp_29 -- 1482
		end -- 1482
		if ____temp_30 then -- 1482
			self.hud:drawReticleOverlay( -- 1483
				self.uiInkDraw, -- 1484
				self.uiArt, -- 1485
				self.uiGlow, -- 1486
				p, -- 1487
				self.cam, -- 1488
				self.vfx, -- 1489
				self.narrative.letterbox, -- 1490
				uiScale, -- 1491
				input:isTouchMode() -- 1492
			) -- 1492
		end -- 1492
		if p.room.key == "tutorial" then -- 1492
			action = self:drawTutorialStageUi( -- 1498
				p, -- 1498
				input, -- 1498
				uiW, -- 1498
				uiH, -- 1498
				uiScale, -- 1498
				touchOverlayVisible -- 1498
			) -- 1498
		else -- 1498
			self:updateAndDrawJitTip( -- 1501
				p, -- 1502
				input, -- 1503
				uiDt, -- 1504
				uiW, -- 1505
				uiH, -- 1506
				uiScale, -- 1507
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1508
			) -- 1508
		end -- 1508
		if view.isRehearsal then -- 1508
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1514
			drawSilkVeil( -- 1515
				self.uiDraw, -- 1515
				self.uiArt, -- 1515
				"rehearsal_tag_veil", -- 1515
				uiW * 0.5, -- 1515
				uiH - 22 - self.stageVp.safeUi.top, -- 1515
				168, -- 1515
				26, -- 1515
				PALETTE.inkWarm, -- 1515
				0.74, -- 1515
				8 -- 1515
			) -- 1515
			self.texts:put( -- 1516
				"xs", -- 1516
				badgeText, -- 1516
				uiW * 0.5, -- 1516
				uiH - 22 - self.stageVp.safeUi.top, -- 1516
				toColor(PALETTE.amberCore), -- 1516
				0.5, -- 1516
				0.5, -- 1516
				"Center", -- 1516
				1.2, -- 1516
				0.92, -- 1516
				0.08 -- 1516
			) -- 1516
		end -- 1516
	end -- 1516
	self:renderPortraitBand(p, input, view.assistHintsEnabled, action.type == "none") -- 1520
	self:drawToast(pauseFullscreen and self.stageVp.uiFullW or uiW) -- 1521
	self:finishFrame() -- 1522
	return action -- 1523
end -- 995
function WatchFrontend.prototype.getTutorialQuickBoxesUi(self, uiW, uiH, touchOverlayVisible) -- 1528
	local safe = self.stageVp.safeUi -- 1529
	local btnW = 78 -- 1530
	local btnH = 26 -- 1531
	local gap = 8 -- 1532
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1533
	local rightEdge = uiW - 32 - safe.right -- 1534
	return { -- 1535
		skip = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH), -- 1536
		reset = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1537
	} -- 1537
end -- 1528
function WatchFrontend.prototype.getTutorialQuickBoxes(self, w, h, touchOverlayVisible) -- 1542
	local uiScale = math.max( -- 1543
		0.25, -- 1543
		math.min(w / 1280, h / 720) -- 1543
	) -- 1543
	return self:getTutorialQuickBoxesUi(w / uiScale, h / uiScale, touchOverlayVisible) -- 1544
end -- 1542
function WatchFrontend.prototype.getJitTipCloseRect(self, w, h) -- 1548
	local kind = self.jitTip.activeKind -- 1549
	if kind == nil then -- 1549
		return nil -- 1551
	end -- 1551
	local uiScale = math.max( -- 1553
		0.25, -- 1553
		math.min(w / 1280, h / 720) -- 1553
	) -- 1553
	return computeJitTipCloseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, kind) -- 1554
end -- 1548
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1557
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1565
	local ____useUiPtr_31 -- 1566
	if useUiPtr then -- 1566
		____useUiPtr_31 = input.uiInside -- 1566
	else -- 1566
		____useUiPtr_31 = input.inside -- 1566
	end -- 1566
	local ptrInside = ____useUiPtr_31 -- 1566
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1567
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1568
	local ____opt_32 = p.tutorialGuide -- 1568
	if (____opt_32 and ____opt_32.completed) == true then -- 1568
		local dlgW = math.min(580, uiW - 96) -- 1572
		local dlgH = 264 -- 1573
		local dlgX = (uiW - dlgW) * 0.5 -- 1574
		local dlgY = (uiH - dlgH) * 0.5 -- 1575
		local btnW = 204 -- 1576
		local btnH = 42 -- 1577
		local btnGap = 28 -- 1578
		local btnY = dlgY + 34 -- 1579
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1580
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1581
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1582
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1583
		if input.navLeft or input.navPrevTab then -- 1583
			self.tutorialDoneSel = 0 -- 1586
		elseif input.navRight or input.navNextTab then -- 1586
			self.tutorialDoneSel = 1 -- 1588
		elseif hit0 then -- 1588
			self.tutorialDoneSel = 0 -- 1590
		elseif hit1 then -- 1590
			self.tutorialDoneSel = 1 -- 1592
		end -- 1592
		self.uiDraw:drawRect( -- 1595
			Rect(0, 0, uiW, uiH), -- 1595
			Color(7, 10, 16, 178) -- 1595
		) -- 1595
		self.uiDraw:drawRect( -- 1596
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1596
			Color(14, 18, 28, 246) -- 1596
		) -- 1596
		drawFiligreeCorners( -- 1597
			self.uiInkDraw, -- 1597
			self.uiArt, -- 1597
			"tut_done_frame", -- 1597
			dlgX, -- 1597
			dlgY, -- 1597
			dlgW, -- 1597
			dlgH, -- 1597
			PALETTE.amberCore, -- 1597
			0.88, -- 1597
			28, -- 1597
			true, -- 1597
			5 -- 1597
		) -- 1597
		self.texts:put( -- 1598
			"lg", -- 1598
			"初演成器 · 准备启程", -- 1598
			uiW * 0.5, -- 1598
			dlgY + dlgH - 42, -- 1598
			toColor(PALETTE.textBright), -- 1598
			0.5, -- 1598
			0.5, -- 1598
			"Center", -- 1598
			3, -- 1598
			0.98, -- 1598
			0.1 -- 1598
		) -- 1598
		drawHairline( -- 1599
			self.uiInkDraw, -- 1599
			self.uiArt, -- 1599
			"tut_done_div", -- 1599
			uiW * 0.5, -- 1599
			dlgY + dlgH - 70, -- 1599
			dlgW - 88, -- 1599
			PALETTE.silkDim, -- 1599
			0.58, -- 1599
			true, -- 1599
			4 -- 1599
		) -- 1599
		self.texts:put( -- 1600
			"sm", -- 1600
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1600
			uiW * 0.5, -- 1600
			dlgY + dlgH - 106, -- 1600
			toColor(PALETTE.amberCore), -- 1600
			0.5, -- 1600
			0.5, -- 1600
			"Center", -- 1600
			0.8, -- 1600
			0.96, -- 1600
			0.08 -- 1600
		) -- 1600
		self.texts:put( -- 1601
			"xs", -- 1601
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1601
			uiW * 0.5, -- 1601
			dlgY + dlgH - 134, -- 1601
			toColor(PALETTE.textMid), -- 1601
			0.5, -- 1601
			0.5, -- 1601
			"Center", -- 1601
			0.4, -- 1601
			0.9, -- 1601
			0.08 -- 1601
		) -- 1601
		local function drawBtn(box, label, selected, primary) -- 1603
			if selected and primary then -- 1603
				fillRadialGlow( -- 1605
					self.uiGlow, -- 1605
					box.x + box.width * 0.5, -- 1605
					box.y + box.height * 0.5, -- 1605
					box.width * 0.55, -- 1605
					28, -- 1605
					toColor(PALETTE.rouge, 54), -- 1605
					Color(182, 58, 56, 0), -- 1605
					12 -- 1605
				) -- 1605
			end -- 1605
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1607
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1610
			self.uiInkDraw:drawRect( -- 1611
				box, -- 1611
				fill, -- 1611
				selected and 1.3 or 0.9, -- 1611
				toColor(bd, selected and 238 or 145) -- 1611
			) -- 1611
			self.texts:put( -- 1612
				"sm", -- 1612
				label, -- 1612
				box.x + box.width * 0.5, -- 1612
				box.y + box.height * 0.5, -- 1612
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1612
				0.5, -- 1612
				0.5, -- 1612
				"Center", -- 1612
				1.4, -- 1612
				selected and 1 or 0.86, -- 1612
				0.08 -- 1612
			) -- 1612
		end -- 1603
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1614
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1615
		if input.navBack or input.uiRightPressed then -- 1615
			self:playMenuUiSound("back") -- 1618
			return {type = "toTitle"} -- 1619
		end -- 1619
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1619
			input.fire.pressed = false -- 1622
			input.uiPressed = false -- 1623
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1624
			self:playMenuUiSound(goStart and "start" or "back") -- 1625
			return {type = goStart and "start" or "toTitle"} -- 1626
		end -- 1626
		return {type = "none"} -- 1628
	end -- 1628
	local quickBoxes = self:getTutorialQuickBoxesUi(uiW, uiH, touchOverlayVisible) -- 1632
	local skipBox = quickBoxes.skip -- 1633
	local resetBox = quickBoxes.reset -- 1634
	local topY = skipBox.y + skipBox.height * 0.5 -- 1635
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1636
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1637
	self.uiDraw:drawRect( -- 1639
		resetBox, -- 1639
		Color(14, 18, 28, resetHover and 228 or 178), -- 1639
		0.9, -- 1639
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1639
	) -- 1639
	self.texts:put( -- 1640
		"xs", -- 1640
		"重练本节", -- 1640
		resetBox.x + resetBox.width * 0.5, -- 1640
		topY, -- 1640
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1640
		0.5, -- 1640
		0.5, -- 1640
		"Center", -- 1640
		0.4, -- 1640
		0.94, -- 1640
		0.08 -- 1640
	) -- 1640
	self.uiDraw:drawRect( -- 1642
		skipBox, -- 1642
		Color(24, 18, 22, skipHover and 232 or 184), -- 1642
		0.9, -- 1642
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1642
	) -- 1642
	self.texts:put( -- 1643
		"xs", -- 1643
		"跳过本节", -- 1643
		skipBox.x + skipBox.width * 0.5, -- 1643
		topY, -- 1643
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1643
		0.5, -- 1643
		0.5, -- 1643
		"Center", -- 1643
		0.4, -- 1643
		0.96, -- 1643
		0.08 -- 1643
	) -- 1643
	if input.inputMode == "gamepad" then -- 1643
		self.texts:put( -- 1645
			"xs", -- 1645
			"START 暂歇可重练 / 跳过", -- 1645
			resetBox.x - 12, -- 1645
			topY, -- 1645
			toColor(PALETTE.textDim), -- 1645
			1, -- 1645
			0.5, -- 1645
			"Right", -- 1645
			0.3, -- 1645
			0.84, -- 1645
			0.06 -- 1645
		) -- 1645
	end -- 1645
	if clicked and resetHover then -- 1645
		input.fire.pressed = false -- 1649
		input.fire.held = false -- 1650
		input.uiPressed = false -- 1651
		self:playMenuUiSound("toggle") -- 1652
		return {type = "tutorialResetStep"} -- 1653
	end -- 1653
	if clicked and skipHover then -- 1653
		input.fire.pressed = false -- 1656
		input.fire.held = false -- 1657
		input.uiPressed = false -- 1658
		self:playMenuUiSound("confirm") -- 1659
		return {type = "tutorialSkipStep"} -- 1660
	end -- 1660
	return {type = "none"} -- 1662
end -- 1557
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1666
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1666
		input.settings.reloadTipSeen = true -- 1677
		saveControlSettings(input.settings) -- 1678
		if self.jitTip.activeKind == "reload" then -- 1678
			self.jitTip:dismiss() -- 1680
		end -- 1680
	end -- 1680
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1680
		input.settings.craftTipSeen = true -- 1684
		saveControlSettings(input.settings) -- 1685
		if self.jitTip.activeKind == "craft" then -- 1685
			self.jitTip:dismiss() -- 1687
		end -- 1687
	end -- 1687
	if not input.settings.assistHints then -- 1687
		self.jitTip:dismiss() -- 1692
		return -- 1693
	end -- 1693
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1693
		return -- 1697
	end -- 1697
	if self.jitTip.activeKind == nil then -- 1697
		local ____opt_34 = p.room.campaign -- 1697
		if (____opt_34 and ____opt_34.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1697
			self.jitTip:show("reload") -- 1702
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1702
			self.jitTip:show("craft") -- 1704
		end -- 1704
	end -- 1704
	local kind = self.jitTip.activeKind -- 1708
	if kind == nil then -- 1708
		return -- 1709
	end -- 1709
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1711
	local ____useUiPtr_36 -- 1712
	if useUiPtr then -- 1712
		____useUiPtr_36 = input.uiInside -- 1712
	else -- 1712
		____useUiPtr_36 = input.inside -- 1712
	end -- 1712
	local ptrInside = ____useUiPtr_36 -- 1712
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1713
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1714
	local res = self.jitTip:updateAndDraw( -- 1716
		{ -- 1717
			dt = uiDt, -- 1718
			inside = ptrInside, -- 1719
			pointer = ptr, -- 1720
			click = clicked, -- 1721
			mode = input.inputMode, -- 1722
			layout = input.settings.gamepadLayout, -- 1723
			safe = self.stageVp.safeUi -- 1724
		}, -- 1724
		self.uiDraw, -- 1726
		self.uiInkDraw, -- 1727
		self.uiArt, -- 1728
		self.uiGlow, -- 1729
		self.texts, -- 1730
		uiW, -- 1731
		uiH, -- 1732
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1733
	) -- 1733
	if res == "dismissed" then -- 1733
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1733
			input.settings.reloadTipSeen = true -- 1738
			saveControlSettings(input.settings) -- 1739
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1739
			input.settings.craftTipSeen = true -- 1741
			saveControlSettings(input.settings) -- 1742
		end -- 1742
		if clicked then -- 1742
			input.fire.pressed = false -- 1745
			input.uiPressed = false -- 1746
		end -- 1746
	elseif res == "consumed" and clicked then -- 1746
		input.fire.pressed = false -- 1749
		input.uiPressed = false -- 1750
	end -- 1750
end -- 1666
return ____exports -- 1666