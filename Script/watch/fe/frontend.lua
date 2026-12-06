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
function WatchFrontend.prototype.tryClickHudPause(self, p, input, w, h) -- 762
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 762
		return false -- 765
	end -- 765
	local useUiPtr = input.uiInside or input.uiPressed -- 767
	local ____useUiPtr_4 -- 768
	if useUiPtr then -- 768
		____useUiPtr_4 = input.uiInside -- 768
	else -- 768
		____useUiPtr_4 = input.inside -- 768
	end -- 768
	local inside = ____useUiPtr_4 -- 768
	local ____useUiPtr_5 -- 769
	if useUiPtr then -- 769
		____useUiPtr_5 = input.uiPressed -- 769
	else -- 769
		____useUiPtr_5 = input.fire.pressed -- 769
	end -- 769
	local pressed = ____useUiPtr_5 -- 769
	if not inside or not pressed then -- 769
		return false -- 771
	end -- 771
	local uiScale = math.max( -- 773
		0.25, -- 773
		math.min(w / 1280, h / 720) -- 773
	) -- 773
	local rawX = useUiPtr and input.uiX or input.mx -- 774
	local rawY = useUiPtr and input.uiY or input.my -- 775
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 776
	local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 777
	local rect = self.hud:getChapterPauseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, touchOverlayVisible) -- 778
	return rect.width > 0 and rect:containsPoint(pointer) -- 779
end -- 762
function WatchFrontend.prototype.tryClickWorldPrompt(self, p, input, w, h) -- 783
	if not input:isKbmMode() or p.paused or p.escortFailed or p.craftBench.active or p.reloadOpen or p.talentModalActive or self.roguelikeUi:isLedgerOpen() or self.narrative.letterbox >= 0.5 then -- 783
		return "none" -- 786
	end -- 786
	local hit = self.hud:getInteractPromptHit() -- 788
	if hit == nil then -- 788
		return "none" -- 790
	end -- 790
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 792
	local ____useUiPtr_6 -- 793
	if useUiPtr then -- 793
		____useUiPtr_6 = input.uiInside -- 793
	else -- 793
		____useUiPtr_6 = input.inside -- 793
	end -- 793
	local inside = ____useUiPtr_6 -- 793
	local ____useUiPtr_7 -- 794
	if useUiPtr then -- 794
		____useUiPtr_7 = input.uiPressed -- 794
	else -- 794
		____useUiPtr_7 = input.fire.pressed -- 794
	end -- 794
	local pressed = ____useUiPtr_7 -- 794
	local ____useUiPtr_8 -- 795
	if useUiPtr then -- 795
		____useUiPtr_8 = input.uiHeld -- 795
	else -- 795
		____useUiPtr_8 = input.fire.held -- 795
	end -- 795
	local held = ____useUiPtr_8 -- 795
	if not inside then -- 795
		return "none" -- 797
	end -- 797
	if hit.mode == "tap" and not pressed then -- 797
		return "none" -- 800
	end -- 800
	if hit.mode == "hold" and not held and not pressed then -- 800
		return "none" -- 803
	end -- 803
	local uiScale = math.max( -- 805
		0.25, -- 805
		math.min(w / 1280, h / 720) -- 805
	) -- 805
	local rawX = useUiPtr and input.uiX or input.mx -- 806
	local rawY = useUiPtr and input.uiY or input.my -- 807
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 808
	return hit.rect:containsPoint(pointer) and hit.mode or "none" -- 809
end -- 783
function WatchFrontend.prototype.canPickStoryTalent(self, p) -- 812
	return not p.escortFailed and not p.paused and not p.craftBench.active and not p.reloadOpen and self.roguelikeUi:canPickTalent() -- 813
end -- 812
function WatchFrontend.prototype.getStoryTalentBoxes(self, p, w, h, touchMode) -- 817
	local offers = p:getStoryTalentOffers() -- 818
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 818
		return {} -- 820
	end -- 820
	local uiScale = math.max( -- 822
		0.25, -- 822
		math.min(w / 1280, h / 720) -- 822
	) -- 822
	return self.hud:talentCardRects( -- 823
		w / uiScale, -- 823
		h / uiScale, -- 823
		#offers, -- 823
		touchMode, -- 823
		self.stageVp.safeUi.top -- 823
	) -- 823
end -- 817
function WatchFrontend.prototype.getEscortDeathBoxes(self, p, w, h) -- 827
	if not p.escortFailed then -- 827
		return nil -- 829
	end -- 829
	local uiScale = math.max( -- 831
		0.25, -- 831
		math.min(w / 1280, h / 720) -- 831
	) -- 831
	return computeEscortDeathButtons(w / uiScale, h / uiScale) -- 832
end -- 827
function WatchFrontend.prototype.tryPickEscortDeathAtPointer(self, p, input, w, h) -- 836
	if not p.escortFailed then -- 836
		return "" -- 838
	end -- 838
	if input.inputMode == "gamepad" and not input.uiPressed then -- 838
		return "" -- 841
	end -- 841
	local useUiPtr = input.uiInside or input.uiPressed -- 843
	local ____useUiPtr_9 -- 844
	if useUiPtr then -- 844
		____useUiPtr_9 = input.uiInside -- 844
	else -- 844
		____useUiPtr_9 = input.inside -- 844
	end -- 844
	local inside = ____useUiPtr_9 -- 844
	if not inside then -- 844
		return "" -- 846
	end -- 846
	local uiScale = math.max( -- 848
		0.25, -- 848
		math.min(w / 1280, h / 720) -- 848
	) -- 848
	local rawX = useUiPtr and input.uiX or input.mx -- 849
	local rawY = useUiPtr and input.uiY or input.my -- 850
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 851
	local btns = computeEscortDeathButtons(w / uiScale, h / uiScale) -- 852
	if btns.retry:containsPoint(pointer) then -- 852
		self.roguelikeUi.deathSelected = 0 -- 854
		return "retry" -- 855
	end -- 855
	if btns.title:containsPoint(pointer) then -- 855
		self.roguelikeUi.deathSelected = 1 -- 858
		return "title" -- 859
	end -- 859
	return "" -- 861
end -- 836
function WatchFrontend.prototype.playMenuUiSound(self, kind) -- 864
	if kind == "hover" then -- 864
		self.audio:playUi("ui:hover", "assets/audio/ui/menu_hover.ogg", 0.5, 0.045) -- 866
	elseif kind == "confirm" then -- 866
		self.audio:playUi("ui:confirm", "assets/audio/ui/menu_confirm.ogg", 0.72, 0.05) -- 868
	elseif kind == "back" then -- 868
		self.audio:playUi("ui:back", "assets/audio/ui/menu_back.ogg", 0.66, 0.05) -- 870
	elseif kind == "start" then -- 870
		self.audio:playUi("ui:start", "assets/audio/ui/game_start.ogg", 0.82, 0.08) -- 872
	elseif kind == "pauseOpen" then -- 872
		self.audio:playUi("ui:pause_open", "assets/audio/ui/pause_open.ogg", 0.68, 0.08) -- 874
	elseif kind == "pauseClose" then -- 874
		self.audio:playUi("ui:pause_close", "assets/audio/ui/pause_close.ogg", 0.66, 0.08) -- 876
	elseif kind == "toggle" then -- 876
		self.audio:playUi("ui:toggle", "assets/audio/ui/setting_toggle.ogg", 0.64, 0.04) -- 878
	end -- 878
end -- 864
function WatchFrontend.prototype.renderMenu(self, dt, input, w, h) -- 883
	self:syncRuntimeHooks() -- 884
	local safeDt = math.min( -- 885
		0.05, -- 885
		math.max(0, dt) -- 885
	) -- 885
	self.time = self.time + safeDt -- 886
	if self.toastTimer > 0 then -- 886
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 888
	end -- 888
	if self.screen == "title" and self.boundPlay ~= nil then -- 888
		self.audio:stopRoomTransient() -- 891
		self.boundPlay = nil -- 892
	end -- 892
	self.audio:update(safeDt) -- 894
	self.audio:noteFrameHealth(false) -- 895
	self.xiaoman3d:hide() -- 896
	self.atmosphereGrade:clearPostEffect() -- 897
	self.cam.projection = nil -- 898
	self.soundscape:updateMenu(self.screen, self.audio, self.menus.epilogueEnding) -- 899
	self:setVisible(true) -- 900
	self:clearAll() -- 901
	self.bandRoot.visible = false -- 902
	local fullscreenMenu = self:shouldUseFullscreenUi() -- 903
	local uiScale = 0 -- 904
	local menuW = w -- 905
	local menuH = h -- 906
	local menuSafe = self.stageVp.safeUi -- 907
	if fullscreenMenu then -- 907
		self:useFullscreenTransform(true) -- 909
		uiScale = math.max(0.25, self.stageVp.uiFullScale) -- 910
		menuW = self.stageVp.fullW -- 911
		menuH = self.stageVp.fullH -- 912
		menuSafe = self:fullscreenSafeInsets() -- 913
	else -- 913
		self:useStageTransform() -- 915
		uiScale = self:resizeInterface(w, h) -- 916
	end -- 916
	local act = self.menus:updateAndDrawScreen( -- 918
		dt, -- 919
		self.screen, -- 920
		input, -- 921
		self.stage, -- 922
		self.bgDraw, -- 923
		self.bgGlow, -- 924
		self.backdropArt, -- 925
		self.uiArt, -- 926
		self.uiDraw, -- 927
		self.uiInkDraw, -- 928
		self.uiGlow, -- 929
		self.texts, -- 930
		menuW, -- 931
		menuH, -- 932
		uiScale, -- 933
		menuSafe -- 934
	) -- 934
	if self.screen == "title" then -- 934
		self.sceneFx:drawTitleAtmosphere( -- 937
			self.bgGlow, -- 938
			self.fgGlow, -- 939
			self.backdropArt, -- 940
			self.worldArt, -- 941
			fullscreenMenu and self.stageVp.fullW or w, -- 942
			fullscreenMenu and self.stageVp.fullH or h, -- 943
			self.time -- 944
		) -- 944
	end -- 944
	self:drawToast(menuW / uiScale) -- 947
	self:finishFrame() -- 948
	return act -- 949
end -- 883
function WatchFrontend.prototype.tryPickTalentAtPointer(self, p, input, w, h) -- 953
	local offers = p:getStoryTalentOffers() -- 954
	if not self:canPickStoryTalent(p) or #offers == 0 then -- 954
		return false -- 956
	end -- 956
	if input.inputMode == "gamepad" and not input.uiPressed then -- 956
		return false -- 959
	end -- 959
	local useUiPtr = input.uiInside or input.uiPressed -- 961
	local ____useUiPtr_10 -- 962
	if useUiPtr then -- 962
		____useUiPtr_10 = input.uiInside -- 962
	else -- 962
		____useUiPtr_10 = input.inside -- 962
	end -- 962
	local inside = ____useUiPtr_10 -- 962
	if not inside then -- 962
		return false -- 964
	end -- 964
	local uiScale = math.max( -- 966
		0.25, -- 966
		math.min(w / 1280, h / 720) -- 966
	) -- 966
	local uiW = w / uiScale -- 967
	local uiH = h / uiScale -- 968
	local rawX = useUiPtr and input.uiX or input.mx -- 969
	local rawY = useUiPtr and input.uiY or input.my -- 970
	local pointer = Vec2(rawX / uiScale, rawY / uiScale) -- 971
	local boxes = self.hud:talentCardRects( -- 972
		uiW, -- 972
		uiH, -- 972
		#offers, -- 972
		input:isTouchMode(), -- 972
		self.stageVp.safeUi.top -- 972
	) -- 972
	local i = 0 -- 973
	do -- 973
		i = 0 -- 974
		while i < #boxes do -- 974
			if boxes[i + 1]:containsPoint(pointer) then -- 974
				return p:chooseTalent(i) -- 976
			end -- 976
			i = i + 1 -- 974
		end -- 974
	end -- 974
	local ledger = self.roguelikeUi:getLedgerButtonRect() -- 980
	local toggle = self.roguelikeUi:getExpandToggleRect() -- 981
	return ledger.width > 0 and ledger:containsPoint(pointer) or toggle.width > 0 and toggle:containsPoint(pointer) -- 982
end -- 953
function WatchFrontend.prototype.renderPlay(self, dt, p, input, w, h) -- 987
	self:syncRuntimeHooks() -- 988
	self:setVisible(true) -- 989
	if self.boundPlay ~= p then -- 989
		self:bindPlay(p, w, h) -- 991
	end -- 991
	local pauseFullscreen = p.paused and self:shouldUseFullscreenUi(true) -- 994
	if not pauseFullscreen then -- 994
		self:useStageTransform() -- 996
	end -- 996
	local safeDt = math.min( -- 998
		0.05, -- 998
		math.max(0.001, dt) -- 998
	) -- 998
	if self.toastTimer > 0 then -- 998
		self.toastTimer = math.max(0, self.toastTimer - safeDt) -- 1000
	end -- 1000
	self.audio:setPaused(p.paused) -- 1002
	self.audio:setCameraRef( -- 1003
		self.cam.x, -- 1003
		w / math.max(0.25, self.cam.ppu) -- 1003
	) -- 1003
	self.audio:update(safeDt) -- 1004
	self.audio:noteFrameHealth(p.paused) -- 1005
	local ev -- 1007
	local worldDt = 0 -- 1008
	local uiDt = 0 -- 1009
	if not p.paused then -- 1009
		ev = self.adapter:sample(p) -- 1013
		local ____ev_shotFired_11 -- 1014
		if ev.shotFired then -- 1014
			____ev_shotFired_11 = self.actors:previewShotMuzzle(p, ev.shotTrace) -- 1014
		else -- 1014
			____ev_shotFired_11 = nil -- 1014
		end -- 1014
		local shotMuzzle = ____ev_shotFired_11 -- 1014
		self.vfx:ingest(ev, p, self.cam, shotMuzzle) -- 1015
		self.audio:ingestEvents(ev, p) -- 1016
		if ev.playerHit then -- 1016
			input:vibrate(0.036) -- 1018
		elseif ev.reloadSolved or ev.benchCrafted or ev.handJustTied or ev.cartJustDocked then -- 1018
			input:vibrate(0.024) -- 1020
		elseif ev.coverDeflect then -- 1020
			input:vibrate(0.018) -- 1022
		elseif ev.knockPulse then -- 1022
			input:vibrate(0.014) -- 1024
		end -- 1024
	else -- 1024
		ev = self.adapter:emptyFrame(p) -- 1028
		self.narrative.wipeT = 0 -- 1029
	end -- 1029
	local view = self.contract:sample(p, p.paused and 0 or safeDt, input, ev) -- 1032
	if not p.paused then -- 1032
		local clampedScale = math.max( -- 1034
			0, -- 1034
			math.min(2, view.timeScale) -- 1034
		) -- 1034
		uiDt = safeDt -- 1035
		worldDt = safeDt * clampedScale -- 1036
	end -- 1036
	local uiScale = self:resizeInterface(w, h) -- 1039
	local uiW = w / uiScale -- 1040
	local uiH = h / uiScale -- 1041
	local ctx = { -- 1043
		p = p, -- 1044
		view = view, -- 1045
		events = ev, -- 1046
		input = input, -- 1047
		cam = self.cam, -- 1048
		audio = self.audio, -- 1049
		assets = self.worldArt, -- 1050
		backdropArt = self.backdropArt, -- 1051
		worldArt = self.worldArt, -- 1052
		uiArt = self.uiArt, -- 1053
		uiMask = self.uiMask, -- 1054
		dioramaBg = self.dioramaBg, -- 1055
		dioramaWorld = self.dioramaWorld, -- 1056
		dioramaFg = self.dioramaFg, -- 1057
		texts = self.texts, -- 1058
		worldDt = worldDt, -- 1059
		uiDt = uiDt, -- 1060
		w = w, -- 1061
		h = h, -- 1062
		uiW = uiW, -- 1063
		uiH = uiH, -- 1064
		uiScale = uiScale, -- 1065
		safeUi = self.stageVp.safeUi, -- 1066
		paused = p.paused -- 1067
	} -- 1067
	local i = 0 -- 1071
	do -- 1071
		i = 0 -- 1072
		while i < #self.plugins do -- 1072
			local pl = self.plugins[i + 1] -- 1073
			if pl.update ~= nil then -- 1073
				pl:update(ctx) -- 1075
			end -- 1075
			i = i + 1 -- 1072
		end -- 1072
	end -- 1072
	self.roguelikeUi:update(ctx) -- 1078
	local reloadScale = view.reloadSession.active and math.max( -- 1081
		0.25, -- 1081
		math.min(1, view.timeScale) -- 1081
	) or 1 -- 1081
	local focusScale = math.max( -- 1082
		0.25, -- 1082
		math.min( -- 1082
			1, -- 1082
			self.roguelikeUi:getFocusScale() -- 1082
		) -- 1082
	) -- 1082
	self.audio:setWorldPlaySpeed(math.min(reloadScale, focusScale)) -- 1083
	if not p.paused then -- 1083
		self.time = self.time + worldDt -- 1086
		self.cam:update(worldDt, p, w, h) -- 1087
		self.escortWorld:update(worldDt, p, ev.carryStarted) -- 1088
		self.audio:setCameraRef( -- 1089
			self.cam.x, -- 1089
			w / math.max(0.25, self.cam.ppu) -- 1089
		) -- 1089
		self.soundscape:updatePlay(worldDt, p, view, self.audio) -- 1090
		local actorDt = self.vfx:isHitstopped() and 0 or worldDt -- 1091
		self.actors:update(actorDt, p, self.cam, ev.playerHit) -- 1092
		self.vfx:ingestFootsteps(self.actors:drainFootsteps()) -- 1093
		if view.visualMode == "pixel" then -- 1093
			self.sceneFx:update(worldDt, p, self.cam) -- 1095
		end -- 1095
		self.vfx:update( -- 1097
			worldDt, -- 1097
			themeOf(p.room.key).ambient -- 1097
		) -- 1097
		self.hud:update(safeDt, p) -- 1098
		self.narrative:update( -- 1099
			safeDt, -- 1099
			p, -- 1099
			ev, -- 1099
			input.frameInteractPressed, -- 1099
			self.audio -- 1099
		) -- 1099
	else -- 1099
		self.cam:update(0, p, w, h) -- 1101
	end -- 1101
	self:clearAll() -- 1104
	local gatePl = self:getPlugin("fe-01-gate-transition") -- 1106
	local lpPl = self:getPlugin("fe-04-lowpoly-world") -- 1107
	local towerPl = self:getPlugin("fe-05-tower-endings") -- 1108
	local gateDbg = gatePl ~= nil and gatePl:getDebugState() or nil -- 1109
	local towerLive = towerPl ~= nil and towerPl:getLiveState() or nil -- 1110
	local rawClothMem = lpPl ~= nil and lpPl:getOutsideMemoryProgress() or 0 -- 1112
	if p.room.key == "outside" or p.room.key == "xiaoman_journey" then -- 1112
		local beatTriggered = __TS__ArraySome( -- 1114
			ev.storyBeats, -- 1114
			function(____, b) return b.beat == "red_cart_memory" end -- 1114
		) -- 1114
		if not self.outsideMemory3dDone and (rawClothMem > 0.001 or beatTriggered) then -- 1114
			self.outsideMemory3dDone = true -- 1116
			self.outsideMemory3dTimer = 0 -- 1117
		end -- 1117
		if not p.paused and self.outsideMemory3dTimer >= 0 then -- 1117
			self.outsideMemory3dTimer = self.outsideMemory3dTimer + worldDt -- 1120
			if self.outsideMemory3dTimer >= 1.85 then -- 1120
				self.outsideMemory3dTimer = -1 -- 1122
			end -- 1122
		end -- 1122
	else -- 1122
		self.outsideMemory3dTimer = -1 -- 1126
		self.outsideMemory3dDone = false -- 1127
	end -- 1127
	local clothMemory3dT = self.outsideMemory3dTimer >= 0 and math.max( -- 1129
		0, -- 1130
		math.min(1, self.outsideMemory3dTimer / 1.85) -- 1130
	) or rawClothMem -- 1130
	local use3D = self.xiaoman3d:supports(p, view.visualMode, view, gateDbg ~= nil and gateDbg.reunionPixelReturn or 0) -- 1133
	local ____temp_12 -- 1141
	if towerLive ~= nil then -- 1141
		____temp_12 = towerLive.active -- 1141
	else -- 1141
		____temp_12 = false -- 1141
	end -- 1141
	local ____temp_20 = {active = ____temp_12, seqElapsed = towerLive ~= nil and towerLive.seqElapsed or 0, doorOpenFrac = 0, knockFlash = 0} -- 1140
	local ____temp_13 -- 1147
	if gateDbg ~= nil then -- 1147
		____temp_13 = gateDbg.active -- 1147
	else -- 1147
		____temp_13 = false -- 1147
	end -- 1147
	local ____temp_15 = gateDbg ~= nil and gateDbg.morph or 0 -- 1148
	local ____temp_16 = gateDbg ~= nil and gateDbg.effectiveMorph or 0 -- 1149
	local ____temp_17 = gateDbg ~= nil and gateDbg.countTick or p.countTick -- 1150
	local ____temp_18 = gateDbg ~= nil and gateDbg.reunionPixelReturn or 0 -- 1151
	local ____temp_19 = gateDbg ~= nil and gateDbg.behindGateImpulse or 0 -- 1152
	local ____temp_14 -- 1153
	if gateDbg ~= nil then -- 1153
		____temp_14 = gateDbg.behindGateSilent -- 1153
	else -- 1153
		____temp_14 = false -- 1153
	end -- 1153
	local camCue = {tower = ____temp_20, gate = { -- 1139
		active = ____temp_13, -- 1147
		morph = ____temp_15, -- 1148
		effectiveMorph = ____temp_16, -- 1149
		countTick = ____temp_17, -- 1150
		reunionPixelReturn = ____temp_18, -- 1151
		behindGateImpulse = ____temp_19, -- 1152
		behindGateSilent = ____temp_14 -- 1153
	}, outside = {clothMemoryT = clothMemory3dT, latchOpenT = 0}} -- 1153
	if use3D then -- 1153
		self.xiaoman3d:render( -- 1161
			p, -- 1161
			self.cam, -- 1161
			self.actors, -- 1161
			worldDt, -- 1161
			w, -- 1161
			h, -- 1161
			self.stageVp, -- 1161
			self.worldOverlayDraw, -- 1161
			camCue -- 1161
		) -- 1161
	else -- 1161
		self.xiaoman3d:hide() -- 1163
		self.cam.projection = nil -- 1164
		local backdropHandled = false -- 1167
		if view.visualMode == "pixel" and self.worldFacade:supports(p.room.key) then -- 1167
			backdropHandled = self.worldFacade:drawBackdrop( -- 1169
				self.bgDraw, -- 1169
				self.bgGlow, -- 1169
				self.backdropArt, -- 1169
				p, -- 1169
				self.cam, -- 1169
				self.time -- 1169
			) -- 1169
		end -- 1169
		if not backdropHandled then -- 1169
			do -- 1169
				i = 0 -- 1172
				while i < #self.plugins do -- 1172
					local pl = self.plugins[i + 1] -- 1173
					if pl.drawBackdrop ~= nil and pl:drawBackdrop(self.bgDraw, self.bgGlow, self.backdropArt, ctx) then -- 1173
						backdropHandled = true -- 1175
					end -- 1175
					i = i + 1 -- 1172
				end -- 1172
			end -- 1172
		end -- 1172
		if not backdropHandled then -- 1172
			self.stage:drawBackdrop( -- 1180
				self.bgDraw, -- 1180
				self.bgGlow, -- 1180
				self.backdropArt, -- 1180
				p, -- 1180
				self.cam, -- 1180
				self.time -- 1180
			) -- 1180
		end -- 1180
		if view.visualMode == "pixel" then -- 1180
			self.escortWorld:drawBackdropOverlay( -- 1183
				self.bgDraw, -- 1183
				self.bgGlow, -- 1183
				self.backdropArt, -- 1183
				p, -- 1183
				self.cam, -- 1183
				self.time, -- 1183
				self.escortTowerDraw -- 1183
			) -- 1183
			self.sceneFx:drawBackdropFx( -- 1184
				self.bgDraw, -- 1184
				self.bgGlow, -- 1184
				self.backdropArt, -- 1184
				p, -- 1184
				self.cam -- 1184
			) -- 1184
		end -- 1184
		local worldHandled = false -- 1188
		do -- 1188
			i = 0 -- 1189
			while i < #self.plugins do -- 1189
				local pl = self.plugins[i + 1] -- 1190
				if pl.drawWorld ~= nil and pl:drawWorld(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1190
					worldHandled = true -- 1192
				end -- 1192
				i = i + 1 -- 1189
			end -- 1189
		end -- 1189
		if not worldHandled then -- 1189
			self.stage:drawPlayableWorld( -- 1196
				self.groundDraw, -- 1197
				self.fgGlow, -- 1198
				self.worldArt, -- 1199
				p, -- 1200
				self.cam, -- 1201
				self.time, -- 1202
				self.occlusion, -- 1203
				worldDt, -- 1204
				self.groundArt, -- 1205
				self.fgDraw, -- 1206
				self.worldOverlayDraw -- 1207
			) -- 1207
		end -- 1207
		local propsHandled = false -- 1212
		do -- 1212
			i = 0 -- 1213
			while i < #self.plugins do -- 1213
				local pl = self.plugins[i + 1] -- 1214
				if pl.drawPropsOverlay ~= nil and pl:drawPropsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) then -- 1214
					propsHandled = true -- 1216
				end -- 1216
				i = i + 1 -- 1213
			end -- 1213
		end -- 1213
		if not propsHandled then -- 1213
			self.props:drawAll( -- 1220
				self.fgDraw, -- 1220
				self.fgGlow, -- 1220
				self.worldArt, -- 1220
				p, -- 1220
				self.cam, -- 1220
				self.time, -- 1220
				self.occlusion, -- 1220
				worldDt, -- 1220
				self.groundArt -- 1220
			) -- 1220
		end -- 1220
		if view.visualMode == "pixel" then -- 1220
			self.escortWorld:drawWorldSetpieces( -- 1223
				self.fgDraw, -- 1223
				self.fgGlow, -- 1223
				self.worldArt, -- 1223
				p, -- 1223
				view, -- 1223
				self.cam, -- 1223
				self.time -- 1223
			) -- 1223
			self.sceneFx:drawWorldFx( -- 1224
				self.fgDraw, -- 1224
				self.fgGlow, -- 1224
				self.worldArt, -- 1224
				p, -- 1224
				self.cam -- 1224
			) -- 1224
		end -- 1224
		if view.visualMode ~= "museum" then -- 1224
			local pose -- 1229
			for ____, pl in ipairs(self.plugins) do -- 1230
				if pl.drawPartyPose ~= nil then -- 1230
					pose = pl:drawPartyPose(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1232
					if pose ~= nil then -- 1232
						break -- 1233
					end -- 1233
				end -- 1233
			end -- 1233
			self.actors:drawAll( -- 1236
				self.worldOverlayDraw, -- 1236
				self.fgGlow, -- 1236
				self.worldArt, -- 1236
				p, -- 1236
				self.cam, -- 1236
				pose -- 1236
			) -- 1236
		end -- 1236
		do -- 1236
			i = 0 -- 1238
			while i < #self.plugins do -- 1238
				local pl = self.plugins[i + 1] -- 1239
				if pl.drawActorsOverlay ~= nil then -- 1239
					pl:drawActorsOverlay(self.fgDraw, self.fgGlow, self.worldArt, ctx) -- 1241
				end -- 1241
				i = i + 1 -- 1238
			end -- 1238
		end -- 1238
		self.roguelikeUi:drawActorsOverlay(self.worldOverlayDraw, self.fgGlow, self.worldArt, ctx) -- 1244
		self.vfx:drawWorldVfx(self.fgGlow, self.worldArt, self.cam, p.room.depth ~= nil) -- 1247
		if view.visualMode == "pixel" then -- 1247
			self.worldFacade:drawInteriorCutaways( -- 1251
				self.worldOverlayDraw, -- 1251
				self.worldArt, -- 1251
				p, -- 1251
				self.cam, -- 1251
				worldDt -- 1251
			) -- 1251
			self.stage:drawForegroundFraming( -- 1252
				self.worldOverlayDraw, -- 1252
				w, -- 1252
				h, -- 1252
				p, -- 1252
				self.cam -- 1252
			) -- 1252
			self.escortWorld:drawForegroundFraming( -- 1253
				self.worldOverlayDraw, -- 1253
				self.fgGlow, -- 1253
				self.worldArt, -- 1253
				p, -- 1253
				self.cam, -- 1253
				self.time -- 1253
			) -- 1253
			self.sceneFx:drawForegroundWeather( -- 1254
				self.fgGlow, -- 1254
				p, -- 1254
				self.cam, -- 1254
				w, -- 1254
				h -- 1254
			) -- 1254
		end -- 1254
	end -- 1254
	self.atmosphereGrade:update( -- 1257
		worldDt, -- 1257
		p, -- 1257
		view, -- 1257
		use3D, -- 1257
		camCue -- 1257
	) -- 1257
	self.atmosphereGrade:drawOverlay( -- 1258
		self.worldOverlayDraw, -- 1258
		self.fgGlow, -- 1258
		p, -- 1258
		view, -- 1258
		w, -- 1258
		h, -- 1258
		use3D, -- 1258
		camCue -- 1258
	) -- 1258
	self.vfx:drawScreenVfx( -- 1259
		self.fgGlow, -- 1259
		w, -- 1259
		h, -- 1259
		p.room.key, -- 1259
		not use3D and view.visualMode ~= "pixel" -- 1259
	) -- 1259
	local action = {type = "none"} -- 1262
	if p.paused then -- 1262
		local canSaveCurrent = p.run.source == "official" and not p.run.finished and p.room.key ~= "museum" and not ((p.room.key == "tower" or p.room.key == "xiaoman_journey") and p.phase == "tower-end") -- 1264
		if pauseFullscreen then -- 1264
			self:useFullscreenTransform(false) -- 1269
		end -- 1269
		local pauseScale = pauseFullscreen and math.max(0.25, self.stageVp.uiFullScale) or uiScale -- 1271
		local pauseW = pauseFullscreen and self.stageVp.uiFullW or uiW -- 1272
		local pauseH = pauseFullscreen and self.stageVp.uiFullH or uiH -- 1273
		local pauseSafe = pauseFullscreen and self:fullscreenSafeInsets() or self.stageVp.safeUi -- 1274
		action = self.menus:updateAndDrawPause( -- 1275
			safeDt, -- 1276
			input, -- 1277
			self.uiDraw, -- 1278
			self.uiInkDraw, -- 1279
			self.uiArt, -- 1280
			self.uiGlow, -- 1281
			self.texts, -- 1282
			pauseW, -- 1283
			pauseH, -- 1284
			pauseScale, -- 1285
			view.assistHintsEnabled, -- 1286
			function() -- 1287
				local next = self.contract:toggleAssistHints() -- 1288
				input.settings.assistHints = next -- 1289
				saveControlSettings(input.settings) -- 1290
			end, -- 1287
			pauseSafe, -- 1292
			p.run.source == "official" and p.storyRoute == "soldier" and p:isEscortRoom(), -- 1293
			view.roguelike.active, -- 1294
			function() -- 1295
				self.roguelikeUi:openLedger() -- 1296
			end, -- 1295
			canSaveCurrent, -- 1298
			p.room.key == "tutorial" -- 1299
		) -- 1299
	else -- 1299
		local cutsceneHandled = false -- 1303
		do -- 1303
			i = 0 -- 1304
			while i < #self.plugins do -- 1304
				local pl = self.plugins[i + 1] -- 1305
				if pl.drawCutsceneOverlay ~= nil and pl:drawCutsceneOverlay( -- 1305
					self.uiDraw, -- 1307
					self.uiInkDraw, -- 1307
					self.uiArt, -- 1307
					self.uiGlow, -- 1307
					ctx -- 1307
				) then -- 1307
					cutsceneHandled = true -- 1308
				end -- 1308
				i = i + 1 -- 1304
			end -- 1304
		end -- 1304
		local roguelikeModal = not cutsceneHandled and self.roguelikeUi:isModalOverlayActive() -- 1312
		local storyDlgActive = not cutsceneHandled and p:isStoryDialogActive() -- 1313
		if storyDlgActive and input.uiPressed then -- 1313
			p:advanceStoryDialog() -- 1315
			input.uiPressed = false -- 1316
			input.fire.pressed = false -- 1317
		end -- 1317
		local guideState = resolveObjectiveGuide(p, view.assistHintsEnabled) -- 1319
		local touchOverlayVisible = input:shouldShowTouchControls() and not self.stageVp.isPortrait -- 1320
		local portraitBand = self.stageVp.isPortrait and self.stageVp.portraitUi -- 1321
		local bandActive = portraitBand and self.narrative.letterbox < 0.55 -- 1322
		if not cutsceneHandled and not roguelikeModal then -- 1322
			local ____touchOverlayVisible_21 -- 1324
			if touchOverlayVisible then -- 1324
				____touchOverlayVisible_21 = input:getTouchPauseAvoidUi() -- 1324
			else -- 1324
				____touchOverlayVisible_21 = 0 -- 1324
			end -- 1324
			local touchPauseAvoidUi = ____touchOverlayVisible_21 -- 1324
			local useHudPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1325
			local ____useHudPtr_22 -- 1326
			if useHudPtr then -- 1326
				____useHudPtr_22 = input.uiInside -- 1326
			else -- 1326
				____useHudPtr_22 = input.inside -- 1326
			end -- 1326
			local hudPtrInside = ____useHudPtr_22 -- 1326
			local hudPtr = Vec2((useHudPtr and input.uiX or input.mx) / uiScale, (useHudPtr and input.uiY or input.my) / uiScale) -- 1327
			if not storyDlgActive then -- 1327
				self.hud:draw( -- 1329
					self.uiDraw, -- 1330
					self.uiInkDraw, -- 1331
					self.uiArt, -- 1332
					self.uiGlow, -- 1333
					self.texts, -- 1334
					p, -- 1335
					self.cam, -- 1336
					self.vfx, -- 1337
					self.narrative.letterbox, -- 1338
					uiScale, -- 1339
					view.assistHintsEnabled, -- 1340
					true, -- 1341
					input.inputMode, -- 1342
					input.gamepadLayout, -- 1343
					self.stageVp.safeUi, -- 1344
					input.retryHoldProgress, -- 1345
					touchOverlayVisible, -- 1346
					hudPtr, -- 1347
					hudPtrInside, -- 1348
					touchPauseAvoidUi, -- 1349
					not portraitBand -- 1349
				) -- 1349
			end -- 1349
			if not storyDlgActive and view.assistHintsEnabled and not view.reloadSession.active and not view.craftBench.active and self.narrative.letterbox < 0.45 and #guideState.waypoints > 0 then -- 1349
				local wpAlpha = math.max( -- 1359
					0, -- 1359
					math.min(1, 1 - self.narrative.letterbox * 2.1) -- 1359
				) -- 1359
				self.waypoints:draw( -- 1360
					safeDt, -- 1361
					self.uiDraw, -- 1362
					self.uiInkDraw, -- 1363
					self.uiArt, -- 1364
					self.uiGlow, -- 1365
					self.texts, -- 1366
					p, -- 1367
					self.cam, -- 1368
					guideState.waypoints, -- 1369
					uiW, -- 1370
					uiH, -- 1371
					uiScale, -- 1372
					input.inputMode, -- 1373
					self.stageVp.safeUi, -- 1374
					touchOverlayVisible, -- 1375
					self.hud:hasActiveWorldPrompt(), -- 1376
					wpAlpha, -- 1377
					self.hud:getActiveWorldPromptUiPos() -- 1378
				) -- 1378
			end -- 1378
			local suppressBanner = self.roguelikeUi:isSuppressingRoomBanner() -- 1381
			local savedBannerT = self.narrative.bannerT -- 1382
			if suppressBanner then -- 1382
				self.narrative.bannerT = 0 -- 1384
			end -- 1384
			local hasRouteTrackTop = view.roguelike.active and view.roguelike.showRouteTrack and #view.roguelike.stages > 0 -- 1386
			self.narrative:draw( -- 1387
				self.uiDraw, -- 1388
				self.uiInkDraw, -- 1389
				self.uiGlow, -- 1390
				self.uiArt, -- 1391
				self.texts, -- 1392
				p, -- 1393
				uiW, -- 1394
				uiH, -- 1395
				view.assistHintsEnabled, -- 1396
				input.inputMode, -- 1397
				input.gamepadLayout, -- 1398
				self.stageVp.safeUi, -- 1399
				self.cam, -- 1400
				uiScale, -- 1401
				self.hud:getInteractPromptHit() ~= nil, -- 1402
				use3D, -- 1403
				hasRouteTrackTop, -- 1404
				guideState, -- 1405
				bandActive -- 1406
			) -- 1406
			if suppressBanner then -- 1406
				self.narrative.bannerT = savedBannerT -- 1409
			end -- 1409
		elseif cutsceneHandled then -- 1409
			if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-escape" and view.assistHintsEnabled then -- 1409
				self.waypoints:draw( -- 1414
					safeDt, -- 1415
					self.uiDraw, -- 1416
					self.uiInkDraw, -- 1417
					self.uiArt, -- 1418
					self.uiGlow, -- 1419
					self.texts, -- 1420
					p, -- 1421
					self.cam, -- 1422
					guideState.waypoints, -- 1423
					uiW, -- 1424
					uiH, -- 1425
					uiScale, -- 1426
					input.inputMode, -- 1427
					self.stageVp.safeUi, -- 1428
					touchOverlayVisible, -- 1429
					false, -- 1430
					0.96 -- 1431
				) -- 1431
				self.narrative:drawPrologueEscapeGuide( -- 1433
					self.uiDraw, -- 1434
					self.uiInkDraw, -- 1435
					self.uiGlow, -- 1436
					self.uiArt, -- 1437
					self.texts, -- 1438
					p, -- 1439
					uiW, -- 1440
					uiH, -- 1441
					input.inputMode, -- 1442
					input.gamepadLayout, -- 1443
					self.stageVp.safeUi, -- 1444
					guideState -- 1445
				) -- 1445
			end -- 1445
			self.narrative:drawCutsceneDialogue( -- 1449
				self.uiDraw, -- 1450
				self.uiInkDraw, -- 1451
				self.uiArt, -- 1452
				self.texts, -- 1453
				p, -- 1454
				uiW, -- 1455
				uiH, -- 1456
				self.stageVp.safeUi, -- 1457
				self.uiGlow -- 1458
			) -- 1458
		end -- 1458
		local suppressReticle = cutsceneHandled or roguelikeModal or view.reloadSession.active or view.craftBench.active -- 1462
		do -- 1462
			i = 0 -- 1463
			while i < #self.plugins do -- 1463
				local pl = self.plugins[i + 1] -- 1464
				if pl.drawFullSpeedUi ~= nil and pl:drawFullSpeedUi( -- 1464
					self.uiDraw, -- 1466
					self.uiInkDraw, -- 1466
					self.uiArt, -- 1466
					self.uiGlow, -- 1466
					ctx -- 1466
				) then -- 1466
					suppressReticle = true -- 1467
				end -- 1467
				i = i + 1 -- 1463
			end -- 1463
		end -- 1463
		if not cutsceneHandled and self.roguelikeUi:drawFullSpeedUi( -- 1463
			self.uiDraw, -- 1471
			self.uiInkDraw, -- 1471
			self.uiArt, -- 1471
			self.uiGlow, -- 1471
			ctx -- 1471
		) then -- 1471
			suppressReticle = true -- 1472
		end -- 1472
		local ____temp_26 = not suppressReticle -- 1474
		if ____temp_26 then -- 1474
			local ____temp_25 = p.room.key == "tutorial" -- 1474
			if ____temp_25 then -- 1474
				local ____opt_23 = p.tutorialGuide -- 1474
				____temp_25 = (____opt_23 and ____opt_23.completed) == true -- 1474
			end -- 1474
			____temp_26 = not ____temp_25 -- 1474
		end -- 1474
		if ____temp_26 then -- 1474
			self.hud:drawReticleOverlay( -- 1475
				self.uiInkDraw, -- 1476
				self.uiArt, -- 1477
				self.uiGlow, -- 1478
				p, -- 1479
				self.cam, -- 1480
				self.vfx, -- 1481
				self.narrative.letterbox, -- 1482
				uiScale, -- 1483
				input:isTouchMode() -- 1484
			) -- 1484
		end -- 1484
		if p.room.key == "tutorial" then -- 1484
			action = self:drawTutorialStageUi( -- 1490
				p, -- 1490
				input, -- 1490
				uiW, -- 1490
				uiH, -- 1490
				uiScale, -- 1490
				touchOverlayVisible -- 1490
			) -- 1490
		else -- 1490
			self:updateAndDrawJitTip( -- 1493
				p, -- 1494
				input, -- 1495
				uiDt, -- 1496
				uiW, -- 1497
				uiH, -- 1498
				uiScale, -- 1499
				cutsceneHandled or roguelikeModal or view.isRehearsal -- 1500
			) -- 1500
		end -- 1500
		if view.isRehearsal then -- 1500
			local badgeText = view.rehearsalTag ~= "" and "排演 · " .. view.rehearsalTag or "排演模式" -- 1506
			drawSilkVeil( -- 1507
				self.uiDraw, -- 1507
				self.uiArt, -- 1507
				"rehearsal_tag_veil", -- 1507
				uiW * 0.5, -- 1507
				uiH - 22 - self.stageVp.safeUi.top, -- 1507
				168, -- 1507
				26, -- 1507
				PALETTE.inkWarm, -- 1507
				0.74, -- 1507
				8 -- 1507
			) -- 1507
			self.texts:put( -- 1508
				"xs", -- 1508
				badgeText, -- 1508
				uiW * 0.5, -- 1508
				uiH - 22 - self.stageVp.safeUi.top, -- 1508
				toColor(PALETTE.amberCore), -- 1508
				0.5, -- 1508
				0.5, -- 1508
				"Center", -- 1508
				1.2, -- 1508
				0.92, -- 1508
				0.08 -- 1508
			) -- 1508
		end -- 1508
	end -- 1508
	self:renderPortraitBand(p, input, view.assistHintsEnabled, action.type == "none") -- 1512
	self:drawToast(pauseFullscreen and self.stageVp.uiFullW or uiW) -- 1513
	self:finishFrame() -- 1514
	return action -- 1515
end -- 987
function WatchFrontend.prototype.getTutorialQuickBoxesUi(self, uiW, uiH, touchOverlayVisible) -- 1520
	local safe = self.stageVp.safeUi -- 1521
	local btnW = 78 -- 1522
	local btnH = 26 -- 1523
	local gap = 8 -- 1524
	local topY = uiH - (touchOverlayVisible and 98 or 88) - safe.top -- 1525
	local rightEdge = uiW - 32 - safe.right -- 1526
	return { -- 1527
		skip = Rect(rightEdge - btnW, topY - btnH * 0.5, btnW, btnH), -- 1528
		reset = Rect(rightEdge - btnW * 2 - gap, topY - btnH * 0.5, btnW, btnH) -- 1529
	} -- 1529
end -- 1520
function WatchFrontend.prototype.getTutorialQuickBoxes(self, w, h, touchOverlayVisible) -- 1534
	local uiScale = math.max( -- 1535
		0.25, -- 1535
		math.min(w / 1280, h / 720) -- 1535
	) -- 1535
	return self:getTutorialQuickBoxesUi(w / uiScale, h / uiScale, touchOverlayVisible) -- 1536
end -- 1534
function WatchFrontend.prototype.getJitTipCloseRect(self, w, h) -- 1540
	local kind = self.jitTip.activeKind -- 1541
	if kind == nil then -- 1541
		return nil -- 1543
	end -- 1543
	local uiScale = math.max( -- 1545
		0.25, -- 1545
		math.min(w / 1280, h / 720) -- 1545
	) -- 1545
	return computeJitTipCloseRect(w / uiScale, h / uiScale, self.stageVp.safeUi, kind) -- 1546
end -- 1540
function WatchFrontend.prototype.drawTutorialStageUi(self, p, input, uiW, uiH, uiScale, touchOverlayVisible) -- 1549
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1557
	local ____useUiPtr_27 -- 1558
	if useUiPtr then -- 1558
		____useUiPtr_27 = input.uiInside -- 1558
	else -- 1558
		____useUiPtr_27 = input.inside -- 1558
	end -- 1558
	local ptrInside = ____useUiPtr_27 -- 1558
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1559
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1560
	local ____opt_28 = p.tutorialGuide -- 1560
	if (____opt_28 and ____opt_28.completed) == true then -- 1560
		local dlgW = math.min(580, uiW - 96) -- 1564
		local dlgH = 264 -- 1565
		local dlgX = (uiW - dlgW) * 0.5 -- 1566
		local dlgY = (uiH - dlgH) * 0.5 -- 1567
		local btnW = 204 -- 1568
		local btnH = 42 -- 1569
		local btnGap = 28 -- 1570
		local btnY = dlgY + 34 -- 1571
		local btn0 = Rect(uiW * 0.5 - btnW - btnGap * 0.5, btnY, btnW, btnH) -- 1572
		local btn1 = Rect(uiW * 0.5 + btnGap * 0.5, btnY, btnW, btnH) -- 1573
		local hit0 = ptrInside and btn0:containsPoint(ptr) -- 1574
		local hit1 = ptrInside and btn1:containsPoint(ptr) -- 1575
		if input.navLeft or input.navPrevTab then -- 1575
			self.tutorialDoneSel = 0 -- 1578
		elseif input.navRight or input.navNextTab then -- 1578
			self.tutorialDoneSel = 1 -- 1580
		elseif hit0 then -- 1580
			self.tutorialDoneSel = 0 -- 1582
		elseif hit1 then -- 1582
			self.tutorialDoneSel = 1 -- 1584
		end -- 1584
		self.uiDraw:drawRect( -- 1587
			Rect(0, 0, uiW, uiH), -- 1587
			Color(7, 10, 16, 178) -- 1587
		) -- 1587
		self.uiDraw:drawRect( -- 1588
			Rect(dlgX, dlgY, dlgW, dlgH), -- 1588
			Color(14, 18, 28, 246) -- 1588
		) -- 1588
		drawFiligreeCorners( -- 1589
			self.uiInkDraw, -- 1589
			self.uiArt, -- 1589
			"tut_done_frame", -- 1589
			dlgX, -- 1589
			dlgY, -- 1589
			dlgW, -- 1589
			dlgH, -- 1589
			PALETTE.amberCore, -- 1589
			0.88, -- 1589
			28, -- 1589
			true, -- 1589
			5 -- 1589
		) -- 1589
		self.texts:put( -- 1590
			"lg", -- 1590
			"初演成器 · 准备启程", -- 1590
			uiW * 0.5, -- 1590
			dlgY + dlgH - 42, -- 1590
			toColor(PALETTE.textBright), -- 1590
			0.5, -- 1590
			0.5, -- 1590
			"Center", -- 1590
			3, -- 1590
			0.98, -- 1590
			0.1 -- 1590
		) -- 1590
		drawHairline( -- 1591
			self.uiInkDraw, -- 1591
			self.uiArt, -- 1591
			"tut_done_div", -- 1591
			uiW * 0.5, -- 1591
			dlgY + dlgH - 70, -- 1591
			dlgW - 88, -- 1591
			PALETTE.silkDim, -- 1591
			0.58, -- 1591
			true, -- 1591
			4 -- 1591
		) -- 1591
		self.texts:put( -- 1592
			"sm", -- 1592
			"已掌握切道绕障、掩体射击、推车安抚与潜行投瓶", -- 1592
			uiW * 0.5, -- 1592
			dlgY + dlgH - 106, -- 1592
			toColor(PALETTE.amberCore), -- 1592
			0.5, -- 1592
			0.5, -- 1592
			"Center", -- 1592
			0.8, -- 1592
			0.96, -- 1592
			0.08 -- 1592
		) -- 1592
		self.texts:put( -- 1593
			"xs", -- 1593
			"暂歇可随时开关「游戏辅助」或重看图解 · 进阶招式将在局内随遇随教", -- 1593
			uiW * 0.5, -- 1593
			dlgY + dlgH - 134, -- 1593
			toColor(PALETTE.textMid), -- 1593
			0.5, -- 1593
			0.5, -- 1593
			"Center", -- 1593
			0.4, -- 1593
			0.9, -- 1593
			0.08 -- 1593
		) -- 1593
		local function drawBtn(box, label, selected, primary) -- 1595
			if selected and primary then -- 1595
				fillRadialGlow( -- 1597
					self.uiGlow, -- 1597
					box.x + box.width * 0.5, -- 1597
					box.y + box.height * 0.5, -- 1597
					box.width * 0.55, -- 1597
					28, -- 1597
					toColor(PALETTE.rouge, 54), -- 1597
					Color(182, 58, 56, 0), -- 1597
					12 -- 1597
				) -- 1597
			end -- 1597
			local fill = selected and (primary and toColor(PALETTE.rougeSoft, 215) or Color(30, 38, 54, 224)) or Color(18, 22, 32, 178) -- 1599
			local bd = selected and (primary and PALETTE.rouge or PALETTE.amberCore) or PALETTE.silkDim -- 1602
			self.uiInkDraw:drawRect( -- 1603
				box, -- 1603
				fill, -- 1603
				selected and 1.3 or 0.9, -- 1603
				toColor(bd, selected and 238 or 145) -- 1603
			) -- 1603
			self.texts:put( -- 1604
				"sm", -- 1604
				label, -- 1604
				box.x + box.width * 0.5, -- 1604
				box.y + box.height * 0.5, -- 1604
				toColor(selected and PALETTE.textBright or PALETTE.textMid), -- 1604
				0.5, -- 1604
				0.5, -- 1604
				"Center", -- 1604
				1.4, -- 1604
				selected and 1 or 0.86, -- 1604
				0.08 -- 1604
			) -- 1604
		end -- 1595
		drawBtn(btn0, "即刻启程（开始正篇）", self.tutorialDoneSel == 0, true) -- 1606
		drawBtn(btn1, "返回标题", self.tutorialDoneSel == 1, false) -- 1607
		if input.navBack or input.uiRightPressed then -- 1607
			self:playMenuUiSound("back") -- 1610
			return {type = "toTitle"} -- 1611
		end -- 1611
		if clicked and (hit0 or hit1) or input.navConfirm then -- 1611
			input.fire.pressed = false -- 1614
			input.uiPressed = false -- 1615
			local goStart = hit0 or not hit1 and self.tutorialDoneSel == 0 -- 1616
			self:playMenuUiSound(goStart and "start" or "back") -- 1617
			return {type = goStart and "start" or "toTitle"} -- 1618
		end -- 1618
		return {type = "none"} -- 1620
	end -- 1620
	local quickBoxes = self:getTutorialQuickBoxesUi(uiW, uiH, touchOverlayVisible) -- 1624
	local skipBox = quickBoxes.skip -- 1625
	local resetBox = quickBoxes.reset -- 1626
	local topY = skipBox.y + skipBox.height * 0.5 -- 1627
	local skipHover = ptrInside and skipBox:containsPoint(ptr) -- 1628
	local resetHover = ptrInside and resetBox:containsPoint(ptr) -- 1629
	self.uiDraw:drawRect( -- 1631
		resetBox, -- 1631
		Color(14, 18, 28, resetHover and 228 or 178), -- 1631
		0.9, -- 1631
		toColor(resetHover and PALETTE.cyanCore or PALETTE.silkDim, resetHover and 225 or 140) -- 1631
	) -- 1631
	self.texts:put( -- 1632
		"xs", -- 1632
		"重练本节", -- 1632
		resetBox.x + resetBox.width * 0.5, -- 1632
		topY, -- 1632
		toColor(resetHover and PALETTE.cyanCore or PALETTE.textMid), -- 1632
		0.5, -- 1632
		0.5, -- 1632
		"Center", -- 1632
		0.4, -- 1632
		0.94, -- 1632
		0.08 -- 1632
	) -- 1632
	self.uiDraw:drawRect( -- 1634
		skipBox, -- 1634
		Color(24, 18, 22, skipHover and 232 or 184), -- 1634
		0.9, -- 1634
		toColor(skipHover and PALETTE.amberCore or PALETTE.rougeSoft, skipHover and 235 or 165) -- 1634
	) -- 1634
	self.texts:put( -- 1635
		"xs", -- 1635
		"跳过本节", -- 1635
		skipBox.x + skipBox.width * 0.5, -- 1635
		topY, -- 1635
		toColor(skipHover and PALETTE.amberCore or PALETTE.textBright), -- 1635
		0.5, -- 1635
		0.5, -- 1635
		"Center", -- 1635
		0.4, -- 1635
		0.96, -- 1635
		0.08 -- 1635
	) -- 1635
	if input.inputMode == "gamepad" then -- 1635
		self.texts:put( -- 1637
			"xs", -- 1637
			"START 暂歇可重练 / 跳过", -- 1637
			resetBox.x - 12, -- 1637
			topY, -- 1637
			toColor(PALETTE.textDim), -- 1637
			1, -- 1637
			0.5, -- 1637
			"Right", -- 1637
			0.3, -- 1637
			0.84, -- 1637
			0.06 -- 1637
		) -- 1637
	end -- 1637
	if clicked and resetHover then -- 1637
		input.fire.pressed = false -- 1641
		input.fire.held = false -- 1642
		input.uiPressed = false -- 1643
		self:playMenuUiSound("toggle") -- 1644
		return {type = "tutorialResetStep"} -- 1645
	end -- 1645
	if clicked and skipHover then -- 1645
		input.fire.pressed = false -- 1648
		input.fire.held = false -- 1649
		input.uiPressed = false -- 1650
		self:playMenuUiSound("confirm") -- 1651
		return {type = "tutorialSkipStep"} -- 1652
	end -- 1652
	return {type = "none"} -- 1654
end -- 1549
function WatchFrontend.prototype.updateAndDrawJitTip(self, p, input, uiDt, uiW, uiH, uiScale, blocked) -- 1658
	if p.reloadOpen and not input.settings.reloadTipSeen then -- 1658
		input.settings.reloadTipSeen = true -- 1669
		saveControlSettings(input.settings) -- 1670
		if self.jitTip.activeKind == "reload" then -- 1670
			self.jitTip:dismiss() -- 1672
		end -- 1672
	end -- 1672
	if p.craftBench.active and not input.settings.craftTipSeen then -- 1672
		input.settings.craftTipSeen = true -- 1676
		saveControlSettings(input.settings) -- 1677
		if self.jitTip.activeKind == "craft" then -- 1677
			self.jitTip:dismiss() -- 1679
		end -- 1679
	end -- 1679
	if not input.settings.assistHints then -- 1679
		self.jitTip:dismiss() -- 1684
		return -- 1685
	end -- 1685
	if blocked or p.paused or p.escortFailed or p.reloadOpen or p.craftBench.active or p.talentModalActive or #p:getStoryTalentOffers() > 0 then -- 1685
		return -- 1689
	end -- 1689
	if self.jitTip.activeKind == nil then -- 1689
		local ____opt_30 = p.room.campaign -- 1689
		if (____opt_30 and ____opt_30.reloadPuzzle) == true and not input.settings.reloadTipSeen then -- 1689
			self.jitTip:show("reload") -- 1694
		elseif p.room.key == "escort3" and p.player.x >= p.room.minX + 120 and not input.settings.craftTipSeen then -- 1694
			self.jitTip:show("craft") -- 1696
		end -- 1696
	end -- 1696
	local kind = self.jitTip.activeKind -- 1700
	if kind == nil then -- 1700
		return -- 1701
	end -- 1701
	local useUiPtr = input.uiInside or input.uiPressed or input.uiHeld -- 1703
	local ____useUiPtr_32 -- 1704
	if useUiPtr then -- 1704
		____useUiPtr_32 = input.uiInside -- 1704
	else -- 1704
		____useUiPtr_32 = input.inside -- 1704
	end -- 1704
	local ptrInside = ____useUiPtr_32 -- 1704
	local ptr = Vec2((useUiPtr and input.uiX or input.mx) / uiScale, (useUiPtr and input.uiY or input.my) / uiScale) -- 1705
	local clicked = input.uiPressed or input.inputMode ~= "gamepad" and input.fire.pressed -- 1706
	local res = self.jitTip:updateAndDraw( -- 1708
		{ -- 1709
			dt = uiDt, -- 1710
			inside = ptrInside, -- 1711
			pointer = ptr, -- 1712
			click = clicked, -- 1713
			mode = input.inputMode, -- 1714
			layout = input.settings.gamepadLayout, -- 1715
			safe = self.stageVp.safeUi -- 1716
		}, -- 1716
		self.uiDraw, -- 1718
		self.uiInkDraw, -- 1719
		self.uiArt, -- 1720
		self.uiGlow, -- 1721
		self.texts, -- 1722
		uiW, -- 1723
		uiH, -- 1724
		function(soundKind) return self:playMenuUiSound(soundKind) end -- 1725
	) -- 1725
	if res == "dismissed" then -- 1725
		if kind == "reload" and not input.settings.reloadTipSeen then -- 1725
			input.settings.reloadTipSeen = true -- 1730
			saveControlSettings(input.settings) -- 1731
		elseif kind == "craft" and not input.settings.craftTipSeen then -- 1731
			input.settings.craftTipSeen = true -- 1733
			saveControlSettings(input.settings) -- 1734
		end -- 1734
		if clicked then -- 1734
			input.fire.pressed = false -- 1737
			input.uiPressed = false -- 1738
		end -- 1738
	elseif res == "consumed" and clicked then -- 1738
		input.fire.pressed = false -- 1741
		input.uiPressed = false -- 1742
	end -- 1742
end -- 1658
return ____exports -- 1658